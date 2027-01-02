// The exact code of loader/maps.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Lists, loads, saves, renames and deletes spooner XML files for the menu.
.ifndef FROM_C_handle_spooner_file_request
	.section .text.handle_spooner_file_request,"ax",@progbits
	.globl handle_spooner_file_request
	.type handle_spooner_file_request,@function
handle_spooner_file_request:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov r15, rcx
	mov r14d, edx
	mov r12, rsi
	mov ebx, edi
	lea r13, [rsi + 16]
	je .L36585
	lea rsi, [rip + dest]
	mov rdi, r13
	mov edx, 88
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	jne .L365a3
	jmp .L365ae
.L36585:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + dest]
	mov rsi, r13
	mov ecx, 88
	call read_game_memory
	test eax, eax
	je .L365ae
.L365a3:
	mov r15d, 4294967291
	jmp .L36bbf
.L365ae:
	mov qword ptr [rbp - 48], r12
	movzx r12d, byte ptr [rip + spooner_file_kind]
	mov qword ptr [rbp - 72], r15
	mov r15d, 4294967274
	lea eax, [r12 - 6]
	cmp al, -5
	jb .L36bbf
	cmp r12b, 4
	mov eax, 35176
	mov ecx, 19752
	cmovae ecx, eax
	cmp r14d, ecx
	jne .L36bbf
	movzx eax, r12b
	lea rcx, [rip + data_a35e90]
	lea r14, [rip + spooner_folder_path]
	lea rdx, [rip + aDataLeonidaXml_2]
	mov esi, 96
	mov byte ptr [rip + maps_data_3866a2f], 0
	mov byte ptr [rip + maps_data_3866a0f], 0
	mov qword ptr [rbp - 80], 0
	mov qword ptr [rbp - 64], rax
	lea rax, [rax + 4*rax]
	mov rdi, r14
	mov rcx, qword ptr [rcx + 8*rax]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov r15, qword ptr [rip + mkdir_ptr]
	lea rdi, [rip + aDataLeonidaXml]
	mov esi, 511
	call r15
	lea rdi, [rip + aDataLeonidaXml_3]
	mov esi, 511
	call r15
	mov rdi, r14
	mov esi, 511
	call r15
	cmp ebx, 14
	jne .L36750
	mov rbx, r12
	cmp r12b, 3
	jne .L36682
	mov eax, dword ptr [rip + spooner_attachment_value]
	mov qword ptr [rbp - 80], rax
.L36682:
	lea rax, [rip + spooner_entry_ids]
	lea rcx, [rbp - 56]
	lea r8, [rbp - 52]
	xor esi, esi
	xor edx, edx
	xor r9d, r9d
	mov rdi, qword ptr [rbp - 64]
	mov qword ptr [rsp + 8], rax
	lea rax, [rip + dest]
	mov qword ptr [rsp], rax
	call list_xml_records
	test eax, eax
	jle .L367ec
	movzx edx, word ptr [rip + spooner_entry_count]
	lea rdi, [rip + aHelperReadSUEn]
	lea rsi, [rip + spooner_file_path]
	xor eax, eax
	xor r14d, r14d
	call log_printf
	cmp bl, 4
	jb .L36815
	mov edx, dword ptr [rip + spooner_skipped_count]
	mov r14, qword ptr [rbp - 72]
	test edx, edx
	je .L3670b
	lea rdi, [rip + aHelperSUEntrie]
	lea rsi, [rip + spooner_file_path]
	lea rcx, [rip + spooner_first_skipped_name]
	xor eax, eax
	call log_printf
.L3670b:
	lea rsi, [rip + dest]
	mov rdi, r13
	mov edx, 88
	mov dword ptr [r14], 35176
	call write_menu_memory
	mov r15d, 4294967291
	test eax, eax
	jne .L36bbf
	mov rdi, qword ptr [rbp - 48]
	lea rsi, [rip + spooner_parse_counts]
	mov edx, 15424
	add rdi, 19752
	jmp .L36b10
.L36750:
	cmp r12b, 4
	setb al
	cmp ebx, 15
	setne cl
	or cl, al
	jne .L36797
	mov rax, qword ptr [rbp - 48]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov r13, r12
	lea rax, [rax + 19752]
	je .L368de
	lea rsi, [rip + spooner_record_buffer]
	mov rdi, rax
	mov edx, 15424
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L368f8
.L36797:
	cmp ebx, 15
	jne .L36896
	mov rax, qword ptr [rbp - 48]
	mov r13, r12
	cmp r12b, 3
	ja .L3692a
	movzx edx, word ptr [rip + spooner_entry_count]
	cmp edx, 256
	ja .L365a3
	test edx, edx
	je .L3692a
	lea rdi, [rax + 104]
	shl edx, 3
	lea rsi, [rip + spooner_entry_ids]
	call read_menu_memory
	test eax, eax
	jne .L365a3
	jmp .L3692a
.L367ec:
	mov r15d, eax
	jne .L36bbf
.L367f5:
	lea rdi, [rip + aHelperSThatFil]
	lea rsi, [rip + spooner_folder_path]
	xor eax, eax
	call log_printf
	mov r15d, 4294967293
	jmp .L36bbf
.L36815:
	movzx r12d, word ptr [rip + spooner_entry_count]
	mov rbx, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 72]
	lea rsi, [rip + dest]
	mov rdi, r13
	mov edx, 88
	mov eax, r12d
	mov dword ptr [rip + spooner_attachment_value], ebx
	sub eax, ebx
	cmovb eax, r14d
	mov r14d, 256
	cmp eax, 256
	cmovb r14d, eax
	lea eax, [8*r14 + 104]
	mov dword ptr [rcx], eax
	call write_menu_memory
	mov r15d, 4294967291
	test eax, eax
	jne .L36bbf
	cmp ebx, r12d
	jae .L36b2e
	mov rdi, qword ptr [rbp - 48]
	mov eax, ebx
	lea rcx, [rip + spooner_entry_ids]
	shl r14d, 3
	lea rsi, [rcx + 8*rax]
	add rdi, 104
	jmp .L36b0d
.L36896:
	mov r13, r12
	cmp ebx, 19
	je .L36b36
	cmp ebx, 16
	jne .L3699f
	call delete_spooner_file
	cmp eax, -3
	je .L367f5
	mov r15d, eax
	test eax, eax
	jne .L3698c
	lea rdi, [rip + aHelperDeletedS]
	lea rsi, [rip + spooner_file_path]
	xor eax, eax
	call log_printf
	jmp .L3699f
.L368de:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + spooner_record_buffer]
	mov rsi, rax
	mov ecx, 15424
	call read_game_memory
.L368f8:
	test eax, eax
	jne .L365a3
	mov rdi, qword ptr [rbp - 64]
	call validate_spooner_record
	test eax, eax
	je .L3692a
	mov r15d, eax
	lea rdi, [rip + aHelperSTheMenu]
	lea rsi, [rip + spooner_folder_path]
	xor eax, eax
	call log_printf
	jmp .L36bbf
.L3692a:
	call save_spooner_file
	test eax, eax
	js .L36989
	lea rax, [rip + aHelperWrittenS]
	lea rdi, [rip + aHelperAlreadyS]
	lea rsi, [rip + spooner_file_path]
	cmove rdi, rax
	xor eax, eax
	call log_printf
	movabs rax, 31093567915781749
	cmp qword ptr [rip + buf], rax
	je .L3699f
	lea r14, [rip + buf]
	mov rdi, r14
	call qword ptr [rip + strlen_ptr]
	lea rdi, [rip + aDataLeonidaCon_15]
	mov rsi, r14
	mov edx, eax
	call write_file_atomically
	jmp .L3699f
.L36989:
	mov r15d, eax
.L3698c:
	cmp r15d, -3
	je .L36bbf
	test r15d, r15d
	jne .L36b9c
.L3699f:
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rip + maps_int_386ea50]
	lea r9, [rip + maps_int_3873010]
	lea rcx, [rbp - 56]
	lea r8, [rbp - 52]
	mov edx, 200
	vmovups xmmword ptr [rsp], xmm0
	mov rdi, qword ptr [rbp - 64]
	call list_xml_records
	mov r12d, eax
	test eax, eax
	js .L36b26
	mov r14d, dword ptr [rbp - 52]
	test r14d, r14d
	je .L369ff
	lea rdi, [rip + aHelperSDFileSS]
	lea rsi, [rip + spooner_folder_path]
	lea rcx, [rip + maps_int_3873010]
	mov edx, r14d
	xor eax, eax
	call log_printf
.L369ff:
	mov r15d, dword ptr [rbp - 56]
	cmp r15d, r12d
	jle .L36a23
	lea rdi, [rip + aHelperSDFilesT]
	lea rsi, [rip + spooner_folder_path]
	mov edx, r15d
	mov ecx, r12d
	xor eax, eax
	call log_printf
.L36a23:
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + aDataLeonidaCon_15]
	lea rsi, [rip + aRb]
	mov dword ptr [rip + maps_int_38669e0], 826753356
	mov dword ptr [rip + maps_int_38669e4], r12d
	mov dword ptr [rip + maps_int_38669e8], r14d
	mov dword ptr [rip + maps_int_38669ec], r15d
	vmovups ymmword ptr [rip + maps_data_3866a28], ymm0
	vmovups ymmword ptr [rip + dest], ymm0
	vmovups ymmword ptr [rip + buf], ymm0
	mov byte ptr [rip + spooner_file_kind], r13b
	vzeroupper
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L36ac2
	lea r14, [rbp - 112]
	vxorps xmm0, xmm0, xmm0
	mov esi, 1
	mov edx, 31
	mov rcx, rax
	mov r15, rax
	mov rdi, r14
	vmovups ymmword ptr [rbp - 112], ymm0
	vzeroupper
	call qword ptr [rip + fread_ptr]
	mov rdi, r15
	call qword ptr [rip + fclose_ptr]
	lea rdi, [rip + buf]
	mov rsi, r14
	call sanitize_display_name
.L36ac2:
	imul r14d, r12d, 88
	mov rcx, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 48]
	lea rsi, [rip + maps_int_38669e0]
	mov edx, 104
	lea eax, [r14 + 2152]
	mov dword ptr [rcx], eax
	call write_menu_memory
	mov r15d, 4294967291
	test eax, eax
	jne .L36bbf
	test r12d, r12d
	je .L36b2e
	mov rdi, qword ptr [rbp - 48]
	lea rsi, [rip + maps_int_386ea50]
	add rdi, 2152
.L36b0d:
	mov edx, r14d
.L36b10:
	call write_menu_memory
	xor ecx, ecx
	test eax, eax
	sete cl
	lea r15d, [rcx + 4*rcx - 5]
	jmp .L36bbf
.L36b26:
	mov r15d, r12d
	jmp .L36bbf
.L36b2e:
	xor r15d, r15d
	jmp .L36bbf
.L36b36:
	mov rax, qword ptr [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 112]
	mov edx, 32
	vmovups ymmword ptr [rbp - 112], ymm0
	lea rdi, [rax + 104]
	vzeroupper
	call read_menu_memory
	test eax, eax
	jne .L365a3
	lea rdi, [rbp - 112]
	mov byte ptr [rbp - 81], 0
	call rename_spooner_file
	mov r15d, eax
	cmp eax, -3
	je .L36bd1
	test r15d, r15d
	jne .L3698c
	lea rdi, [rip + aHelperRenamedS]
	lea rsi, [rip + spooner_file_path]
	lea rdx, [rbp - 112]
	xor eax, eax
	call log_printf
	jmp .L3698c
.L36b9c:
	mov ecx, r15d
	lea rdi, [rip + aHelperSOpUErrn]
	lea rsi, [rip + spooner_folder_path]
	lea r8, [rip + spooner_file_path]
	mov edx, ebx
	xor eax, eax
	neg ecx
	call log_printf
.L36bbf:
	mov eax, r15d
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L36bd1:
	lea rdi, [rip + aHelperSThatFil_0]
	lea rsi, [rip + spooner_folder_path]
	xor eax, eax
	call log_printf
	jmp .L3698c
	int3
	int3
	int3
	int3
	int3
	.size handle_spooner_file_request, . - handle_spooner_file_request
.endif

// Scans one XML category folder and builds its list or loads one record.
.ifndef FROM_C_list_xml_records
	.section .text.list_xml_records,"ax",@progbits
	.globl list_xml_records
	.type list_xml_records,@function
list_xml_records:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 424
	mov r15, rcx
	mov r14, rsi
	mov qword ptr [rbp - 96], r9
	mov qword ptr [rbp - 80], r8
	mov dword ptr [rbp - 84], edx
	mov dword ptr [rbp - 48], edi
	cmp edi, 3
	jne .L3ad5c
	mov edi, 1048577
	call qword ptr [rip + malloc_ptr]
	mov rbx, rax
	test rax, rax
	jne .L3ad63
	mov rax, qword ptr [rbp - 80]
	mov r14d, 4294967284
	mov dword ptr [rax], 0
	mov dword ptr [r15], 0
	jmp .L3b348
.L3ad5c:
	lea rbx, [rip + maps_data_387aaa0]
.L3ad63:
	mov eax, dword ptr [rbp - 48]
	lea rcx, [rip + data_a35e90]
	lea rdx, [rip + aSS]
	lea rdi, [rbp - 464]
	mov esi, 200
	lea rax, [rax + 4*rax]
	mov r8, qword ptr [rcx + 8*rax]
	lea rcx, [rip + aDataLeonidaXml]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rax, qword ptr [rbp - 80]
	mov qword ptr [rbp - 128], r15
	mov dword ptr [rax], 0
	mov rax, qword ptr [rbp - 96]
	mov dword ptr [r15], 0
	test rax, rax
	je .L3adb8
	mov byte ptr [rax], 0
.L3adb8:
	lea rdi, [rbp - 464]
	call qword ptr [rip + opendir_ptr]
	test rax, rax
	je .L3b327
	mov rdi, rax
	mov r15, rax
	mov qword ptr [rbp - 64], r14
	mov qword ptr [rbp - 72], rbx
	call qword ptr [rip + readdir_ptr]
	mov dword ptr [rbp - 44], 0
	test rax, rax
	je .L3b2ee
	mov rcx, qword ptr [rbp + 16]
	cmp dword ptr [rbp - 48], 3
	mov r14, rax
	lea rsi, [rip + aOver1Mb]
	lea rdx, [rip + aOver64Kb]
	lea r12, [rip + spooner_parse_counts]
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 56], r15
	lea rax, [rcx + 32]
	mov ecx, 65536
	mov qword ptr [rbp - 112], rax
	mov eax, 1048576
	cmove rdx, rsi
	cmove rcx, rax
	mov eax, 393216
	cmovbe rax, rcx
	lea rcx, [rip + aOver384Kb]
	cmovbe rcx, rdx
	xor ebx, ebx
	mov qword ptr [rbp - 136], rax
	mov qword ptr [rbp - 120], rcx
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3ae60:
	cmp ebx, 2000
	je .L3b2ee
	lea r13, [r14 + 8]
	mov r15, r12
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	cmp byte ptr [r14 + 8], 46
	mov r12, rax
	lea rcx, [r12 - 201]
	sete al
	cmp rcx, -196
	setb cl
	or cl, al
	jne .L3af70
	lea rdi, [r13 + r12 - 4]
	lea rsi, [rip + aXml]
	.byte 0x67,0xe8,0x4d,0x8b,0x03,0x00
	test eax, eax
	jne .L3af70
	lea r14, [rip + spooner_file_path]
	mov esi, 256
	lea rdx, [rip + aSS]
	lea rcx, [rbp - 464]
	mov r8, r13
	xor eax, eax
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r14
	mov r14, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 136]
	lea rdx, [rbp - 104]
	mov rsi, r14
	call read_text_file_limited
	test eax, eax
	je .L3af13
	lea r8, [rip + aNotReadable]
	cmp eax, -27
	jne .L3af38
	mov r8, qword ptr [rbp - 120]
	jmp .L3af38
.L3af13:
	mov rsi, qword ptr [rbp - 104]
	mov edx, dword ptr [rbp - 48]
	mov rdi, r14
	lea rcx, [rbp - 224]
	lea r8, [rip + xml_listing_text]
	call parse_spooner_xml
	mov r8, rax
	test rax, rax
	je .L3af96
.L3af38:
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 96]
	mov ecx, dword ptr [rsi]
	test rdi, rdi
	sete al
	test ecx, ecx
	lea edx, [rcx + 1]
	setne cl
	mov dword ptr [rsi], edx
	or cl, al
	jne .L3af70
	mov esi, 300
	lea rdx, [rip + aSS_0]
	mov rcx, r13
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	nop dword ptr [rax]
.L3af70:
	mov r12, r15
	mov r15, qword ptr [rbp - 56]
.L3af77:
	mov rdi, r15
	inc ebx
	vzeroupper
	call qword ptr [rip + readdir_ptr]
	mov r14, rax
	test rax, rax
	jne .L3ae60
	jmp .L3b2ee
.L3af96:
	cmp byte ptr [rbp - 224], 0
	je .L3affa
	cmp dword ptr [rbp - 48], 4
	jb .L3b03c
.L3afa9:
	movzx ecx, byte ptr [rip + spooner_file_path]
	mov r13, qword ptr [rip + strncmp_ptr]
	mov r12, r15
	mov eax, 2166136261
	test cl, cl
	je .L3b098
	mov r15, qword ptr [rbp - 56]
	lea rdx, [rip + maps_data_3872f11]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3afe0:
	movzx ecx, cl
	xor ecx, eax
	imul eax, ecx, 16777619
	movzx ecx, byte ptr [rdx]
	inc rdx
	test cl, cl
	jne .L3afe0
	jmp .L3b09c
.L3affa:
	add r12d, -4
	mov esi, 32
	lea rdi, [rbp - 256]
	lea rdx, [rip + aS_1]
	mov r8, r13
	xor eax, eax
	mov ecx, r12d
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rbp - 224]
	lea rsi, [rbp - 256]
	call sanitize_display_name
	cmp dword ptr [rbp - 48], 4
	jae .L3afa9
.L3b03c:
	movzx eax, word ptr [rbp - 144]
	mov r13, qword ptr [rip + strncmp_ptr]
	mov r12, r15
	test eax, eax
	je .L3b142
	mov r11, qword ptr [rbp - 64]
	mov r14d, dword ptr [rbp - 44]
	mov r15, qword ptr [rbp - 56]
	lea rdx, [rip + xml_listing_text]
	lea rcx, [rdx + 8*rax]
	mov eax, 2166136261
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3b080:
	movzx esi, byte ptr [rdx]
	inc rdx
	xor esi, eax
	imul eax, esi, 16777619
	cmp rdx, rcx
	jb .L3b080
	jmp .L3b1f3
.L3b098:
	mov r15, qword ptr [rbp - 56]
.L3b09c:
	mov rcx, qword ptr [rbp - 104]
	test rcx, rcx
	je .L3b0c5
	xor edx, edx
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3b0b0:
	movzx esi, byte ptr [r14 + rdx]
	inc rdx
	xor esi, eax
	imul eax, esi, 16777619
	cmp rcx, rdx
	jne .L3b0b0
.L3b0c5:
	mov ecx, dword ptr [rip + spooner_parse_counts]
	cmp eax, 1
	adc eax, 0
	mov dword ptr [rbp - 140], eax
	mov eax, 72
	cmp ecx, 72
	cmovb eax, ecx
	mov edx, eax
	test ecx, ecx
	je .L3b158
	mov r11, qword ptr [rbp - 64]
	mov r14d, dword ptr [rbp - 44]
	mov rsi, rdx
	xor r9d, r9d
	xor r8d, r8d
	shl rsi, 5
	lea rdi, [rsi + 2*rsi]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3b110:
	movzx esi, word ptr [r8 + r12 + 90]
	movzx r10d, word ptr [r8 + r12 + 92]
	add r10d, esi
	mov esi, r9d
	cmp r10d, 2049
	cmovb esi, r10d
	cmp r10d, r9d
	cmovbe esi, r9d
	add r8, 96
	mov r9d, esi
	cmp rdi, r8
	jne .L3b110
	jmp .L3b162
.L3b142:
	mov r11, qword ptr [rbp - 64]
	mov r14d, dword ptr [rbp - 44]
	mov r15, qword ptr [rbp - 56]
	mov eax, 2166136261
	jmp .L3b1f3
.L3b158:
	mov r11, qword ptr [rbp - 64]
	mov r14d, dword ptr [rbp - 44]
	xor esi, esi
.L3b162:
	shl eax, 5
	mov r8, r12
	lea eax, [rax + 2*rax]
	lea rdi, [rax + r12 + 32]
	mov eax, 2166136261
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3b180:
	movzx r9d, byte ptr [r8]
	inc r8
	xor r9d, eax
	imul eax, r9d, 16777619
	cmp r8, rdi
	jb .L3b180
	test esi, esi
	je .L3b1c6
	mov esi, esi
	lea rdi, [rip + maps_data_3874cc0]
	lea rsi, [r12 + 4*rsi + 6944]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L3b1b0:
	movzx r8d, byte ptr [rdi]
	inc rdi
	xor r8d, eax
	imul eax, r8d, 16777619
	cmp rdi, rsi
	jb .L3b1b0
.L3b1c6:
	test ecx, ecx
	je .L3b1f3
	lea rcx, [r12 + 4*rdx + 15136]
	lea rdx, [rip + maps_data_3876cc0]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L3b1e0:
	movzx esi, byte ptr [rdx]
	inc rdx
	xor esi, eax
	imul eax, esi, 16777619
	cmp rdx, rcx
	jb .L3b1e0
.L3b1f3:
	mov rcx, qword ptr [rbp - 128]
	mov dword ptr [rbp - 148], eax
	mov rsi, qword ptr [rbp + 16]
	inc dword ptr [rcx]
	test rsi, rsi
	je .L3b2a5
	movzx ecx, byte ptr [rbp - 141]
	cmp cl, byte ptr [rsi + 83]
	jne .L3af77
	mov rcx, qword ptr [rbp - 160]
	cmp rcx, qword ptr [rsi + 64]
	jne .L3af77
	movzx r14d, word ptr [rbp - 144]
	cmp r14w, word ptr [rsi + 80]
	jne .L3af77
	cmp eax, dword ptr [rsi + 76]
	jne .L3af77
	mov edx, 32
	lea rdi, [rbp - 224]
	call r13
	test eax, eax
	jne .L3af77
	mov rsi, qword ptr [rbp - 112]
	mov edx, 32
	lea rdi, [rbp - 192]
	call r13
	test eax, eax
	jne .L3af77
	cmp dword ptr [rbp - 48], 4
	jb .L3b35d
	mov rax, qword ptr [rbp + 16]
	mov eax, dword ptr [rax + 84]
	test eax, eax
	je .L3b3ab
	cmp eax, dword ptr [rbp - 140]
	jne .L3af77
	jmp .L3b3ab
.L3b2a5:
	cmp r14d, dword ptr [rbp - 84]
	jge .L3af77
	vmovups ymm0, ymmword ptr [rbp - 224]
	vmovups ymm1, ymmword ptr [rbp - 192]
	vmovups ymm2, ymmword ptr [rbp - 168]
	movsxd rax, r14d
	inc r14d
	imul rax, rax, 88
	mov dword ptr [rbp - 44], r14d
	vmovups ymmword ptr [r11 + rax + 56], ymm2
	vmovups ymmword ptr [r11 + rax + 32], ymm1
	vmovups ymmword ptr [r11 + rax], ymm0
	jmp .L3af77
.L3b2ee:
	mov rdi, r15
	call qword ptr [rip + closedir_ptr]
	cmp qword ptr [rbp + 16], 0
	mov rbx, qword ptr [rbp - 72]
	mov r14d, 0
	jne .L3b333
	mov r14d, dword ptr [rbp - 44]
	mov rdi, qword ptr [rbp - 64]
	lea rcx, [rip + compare_xml_list_entries]
	mov edx, 88
	movsxd rsi, r14d
	call qword ptr [rip + qsort_ptr]
	jmp .L3b333
.L3b327:
	call qword ptr [rip + __error_ptr]
	xor r14d, r14d
	sub r14d, dword ptr [rax]
.L3b333:
	lea rax, [rip + maps_data_387aaa0]
	cmp rbx, rax
	je .L3b348
	mov rdi, rbx
	call qword ptr [rip + free_ptr]
.L3b348:
	mov eax, r14d
	add rsp, 424
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L3b35d:
	vmovups ymm0, ymmword ptr [rbp - 224]
	vmovups ymm1, ymmword ptr [rbp - 192]
	vmovups ymm2, ymmword ptr [rbp - 168]
	cmp qword ptr [rbp + 24], 0
	mov rax, qword ptr [rbp + 16]
	vmovups ymmword ptr [rax + 56], ymm2
	vmovups ymmword ptr [rax + 32], ymm1
	vmovups ymmword ptr [rax], ymm0
	je .L3b3d5
	mov rdi, qword ptr [rbp + 24]
	shl r14d, 3
	lea rsi, [rip + xml_listing_text]
	mov rdx, r14
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	jmp .L3b3d5
.L3b3ab:
	vmovups ymm0, ymmword ptr [rbp - 224]
	vmovups ymm1, ymmword ptr [rbp - 192]
	vmovups ymm2, ymmword ptr [rbp - 168]
	mov rax, qword ptr [rbp + 16]
	vmovups ymmword ptr [rax + 56], ymm2
	vmovups ymmword ptr [rax + 32], ymm1
	vmovups ymmword ptr [rax], ymm0
.L3b3d5:
	mov rdi, qword ptr [rbp - 56]
	vzeroupper
	call qword ptr [rip + closedir_ptr]
	mov rbx, qword ptr [rbp - 72]
	mov r14d, 1
	jmp .L3b333
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size list_xml_records, . - list_xml_records
.endif

// Checks and clamps a spooner record and its attachments sent by the menu.
.ifndef FROM_C_validate_spooner_record
	.section .text.validate_spooner_record,"ax",@progbits
	.globl validate_spooner_record
	.type validate_spooner_record,@function
validate_spooner_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov r11d, dword ptr [rip + spooner_record_buffer]
	vxorps xmm0, xmm0, xmm0
	mov eax, 4294967274
	mov qword ptr [rbp - 112], 0
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 176], ymm0
	lea ecx, [r11 - 73]
	cmp ecx, -72
	jb .L3b889
	cmp edi, 5
	jne .L3b45b
	cmp byte ptr [rip + maps_byte_3876ebe], 2
	jne .L3b889
.L3b45b:
	lea r14, [rip + maps_data_3876ec8]
	lea rbx, [rip + spooner_record_buffer]
	xor r13d, r13d
	mov qword ptr [rbp - 56], r11
	mov dword ptr [rbp - 44], edi
	jmp .L3b490
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3b480:
	inc r13d
	add r14, 96
	cmp r13d, r11d
	je .L3b7dc
.L3b490:
	mov r13d, r13d
	lea rax, [r13 + 2*r13]
	mov qword ptr [rbp - 64], r13
	shl rax, 5
	vmovups xmm0, xmmword ptr [rax + rbx + 104]
	mov rcx, qword ptr [rax + rbx + 120]
	lea r15, [rax + rbx + 32]
	lea r12, [rax + rbx + 104]
	xor ebx, ebx
	mov qword ptr [rbp - 80], rcx
	vmovaps xmmword ptr [rbp - 96], xmm0
	mov byte ptr [rbp - 73], 0
	jmp .L3b4dd
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3b4d0:
	mov byte ptr [r14 + rbx], r13b
	inc rbx
	cmp rbx, 23
	je .L3b520
.L3b4dd:
	movsx r13d, byte ptr [rbp + rbx - 96]
	test r13d, r13d
	je .L3b525
	movzx edi, r13b
	vzeroupper
	call qword ptr [rip + isalnum_ptr]
	test eax, eax
	jne .L3b4d0
	mov edx, 4
	lea rdi, [rip + text_a83891]
	mov esi, r13d
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	jne .L3b4d0
	mov r13b, 95
	jmp .L3b4d0
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3b520:
	mov ebx, 23
.L3b525:
	mov ecx, 24
	mov eax, ebx
	xor esi, esi
	add r12, rax
	sub ecx, ebx
	movsxd rdx, ecx
	mov rdi, r12
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov word ptr [r15 + 70], 0
	mov r11, qword ptr [rbp - 56]
	mov edi, dword ptr [rbp - 44]
	mov r13, qword ptr [rbp - 64]
	lea rbx, [rip + spooner_record_buffer]
	movzx eax, byte ptr [r15 + 62]
	lea ecx, [rax - 4]
	cmp cl, -3
	jb .L3b884
	cmp qword ptr [r15], 0
	je .L3b884
	movzx ecx, byte ptr [r15 + 68]
	cmp cl, 2
	ja .L3b884
	cmp al, 1
	je .L3b59f
	test cl, cl
	jne .L3b884
	cmp dword ptr [rbx + 4*r13 + 15136], 0
	jne .L3b884
.L3b59f:
	movzx ecx, byte ptr [r15 + 63]
	test cl, cl
	js .L3b884
	mov edx, ecx
	and edx, 96
	cmp edx, 96
	je .L3b884
	test cl, 32
	je .L3b5ec
	cmp al, 2
	jne .L3b884
	mov edx, edi
	xor edx, 5
	or edx, r13d
	je .L3b884
	movsx edx, byte ptr [r15 + 66]
	cmp r11d, edx
	jbe .L3b884
	cmp r13d, edx
	je .L3b884
.L3b5ec:
	cmp cl, 64
	jb .L3b608
	movsx ecx, byte ptr [r15 + 66]
	cmp r11d, ecx
	jbe .L3b884
	cmp r13d, ecx
	je .L3b884
.L3b608:
	cmp al, 1
	jne .L3b710
	movzx r12d, byte ptr [r15 + 67]
	movzx ecx, word ptr [r15 + 60]
	mov esi, 0
	mov edx, r12d
	and edx, 1
	movzx r9d, cx
	add edx, edx
	mov r8d, r9d
	sub r8d, edx
	cmovb r8d, esi
	movzx esi, word ptr [r15 + 58]
	mov r10d, esi
	add r10d, r9d
	cmp r10d, 2048
	ja .L3b6a0
	cmp edx, r9d
	ja .L3b6a0
	jae .L3b66c
	cmp r8d, 3
	setb r9b
	and r8d, 3585
	cmp r8d, 1
	setne r8b
	or r8b, r9b
	jne .L3b6a0
.L3b66c:
	test r12b, 1
	je .L3b67c
	cmp dword ptr [rbx + 4*rsi + 6944], 0
	je .L3b6a0
.L3b67c:
	test r12b, r12b
	sete r8b
	cmp r12b, 11
	ja .L3b6a0
	or r8b, r12b
	test r8b, 1
	jne .L3b6ae
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3b6a0:
	xor ecx, ecx
	mov word ptr [r15 + 60], 0
	mov byte ptr [r15 + 67], 0
.L3b6ae:
	mov r8d, edx
	movzx r9d, cx
	or r8d, 1
	cmp r8d, r9d
	jae .L3b780
	mov edx, edx
	lea esi, [4*rsi]
	add rdx, 1737
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3b6e0:
	lea r8, [rsi + 4*rdx]
	cmp dword ptr [rbx + r8], 0
	je .L3b884
	lea r8, [rdx + 2]
	add rdx, -1734
	cmp rdx, r9
	mov rdx, r8
	jb .L3b6e0
	cmp al, 2
	je .L3b744
	jmp .L3b780
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3b710:
	mov byte ptr [r15 + 67], 0
	movzx ecx, word ptr [r15 + 60]
	cmp ecx, 250
	jbe .L3b731
.L3b722:
	xor ecx, ecx
	mov word ptr [r15 + 60], 0
	cmp al, 2
	je .L3b744
	jmp .L3b780
.L3b731:
	cmp al, 2
	jne .L3b722
	movzx edx, word ptr [r15 + 58]
	add edx, ecx
	cmp edx, 2049
	jae .L3b722
.L3b744:
	test cx, cx
	je .L3b780
	movzx edx, word ptr [r15 + 58]
	movzx eax, cx
	lea rcx, [rbx + 4*rdx + 6944]
	xor edx, edx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L3b760:
	cmp dword ptr [rcx + 4*rdx], 0
	je .L3b884
	inc rdx
	cmp eax, edx
	jne .L3b760
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3b780:
	mov eax, edi
	xor eax, 5
	or eax, r13d
	je .L3b7ce
	movzx ecx, byte ptr [r15 + 66]
	movsx eax, cl
	cmp r13d, eax
	je .L3b7ce
	cmp cl, -3
	jl .L3b7ce
	cmp r11d, eax
	jle .L3b7ce
	cmp byte ptr [r15 + 64], 6
	jb .L3b7ad
.L3b7a8:
	mov byte ptr [r15 + 64], 0
.L3b7ad:
	mov eax, dword ptr [r15 + 56]
	mov ecx, 4294966295
	add eax, ecx
	cmp ax, 64544
	ja .L3b480
	mov word ptr [r15 + 56], 100
	jmp .L3b480
.L3b7ce:
	mov byte ptr [r15 + 66], -1
	cmp byte ptr [r15 + 64], 6
	jae .L3b7a8
	jmp .L3b7ad
.L3b7dc:
	xor eax, eax
	jmp .L3b7ec
.L3b7e0:
	inc rax
	cmp rax, r11
	je .L3b89e
.L3b7ec:
	lea rdx, [rax + 2*rax]
	shl rdx, 5
	lea rcx, [rdx + rbx + 32]
	movzx edx, byte ptr [rdx + rbx + 95]
	test dl, 32
	jne .L3b823
	test dl, 64
	je .L3b858
	movsx rcx, byte ptr [rcx + 66]
	test rcx, rcx
	js .L3b884
	lea rcx, [rcx + 2*rcx]
	shl rcx, 5
	cmp byte ptr [rcx + rbx + 94], 2
	je .L3b858
	jmp .L3b884
.L3b823:
	movsx rcx, byte ptr [rcx + 66]
	test rcx, rcx
	js .L3b884
	test dl, 16
	jne .L3b884
	lea rdx, [rcx + 2*rcx]
	shl rdx, 5
	cmp byte ptr [rdx + rbx + 94], 2
	jne .L3b884
	movzx edx, byte ptr [rbp + rcx - 176]
	lea esi, [rdx + 1]
	mov byte ptr [rbp + rcx - 176], sil
	test dl, dl
	jne .L3b884
.L3b858:
	test eax, eax
	js .L3b7e0
	xor ecx, ecx
	mov edx, eax
.L3b860:
	cmp edx, r11d
	jge .L3b884
	cmp ecx, r11d
	jg .L3b884
	mov edx, edx
	inc ecx
	lea rdx, [rdx + 2*rdx]
	shl rdx, 5
	movsx edx, byte ptr [rdx + rbx + 98]
	test edx, edx
	jns .L3b860
	jmp .L3b7e0
.L3b884:
	mov eax, 4294967274
.L3b889:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L3b89e:
	mov eax, dword ptr [rip + spooner_attachment_index]
	mov ecx, 100
	cmp eax, 100
	cmovb ecx, eax
	xor eax, eax
	mov dword ptr [rip + spooner_attachment_index], ecx
	jmp .L3b889
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size validate_spooner_record, . - validate_spooner_record
.endif

// Writes the menu's record as a new XML file under a free name.
.ifndef FROM_C_save_spooner_file
	.section .text.save_spooner_file,"ax",@progbits
	.globl save_spooner_file
	.type save_spooner_file,@function
save_spooner_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 392
	movzx r12d, byte ptr [rip + spooner_file_kind]
	mov eax, 4294967274
	lea ecx, [r12 - 6]
	cmp cl, -5
	jae .L3b8fd
.L3b8eb:
	add rsp, 392
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L3b8fd:
	movzx ecx, word ptr [rip + spooner_entry_count]
	cmp ecx, 255
	ja .L3b8eb
	lea r14, [r12 + 4*r12]
	lea r15, [rip + data_a35e90]
	cmp dword ptr [r15 + 8*r14 + 32], ecx
	jl .L3b8eb
	cmp r12b, 3
	setb dl
	cmp r12, 5
	sete sil
	or sil, dl
	mov rdx, qword ptr [rip + spooner_owner_id]
	test rdx, rdx
	sete dil
	test sil, dil
	jne .L3b8eb
	cmp r12b, 4
	setae sil
	test ecx, ecx
	sete dil
	or dil, sil
	je .L3b983
.L3b956:
	cmp r12b, 4
	jb .L3b9b6
	cmp dword ptr [rip + spooner_record_buffer], ecx
	jne .L3b8eb
	cmp r12d, 5
	jne .L3b977
	cmp rdx, qword ptr [rip + maps_long_3876e80]
	jne .L3b8eb
.L3b977:
	mov dword ptr [rip + spooner_header_block], 0
	jmp .L3b9d5
.L3b983:
	mov esi, ecx
	xor edi, edi
	lea r8, [rip + spooner_entry_ids]
	jmp .L3b998
.L3b990:
	inc rdi
	cmp rdi, rsi
	jae .L3b956
.L3b998:
	cmp dword ptr [r8 + 8*rdi], 0
	jne .L3b990
	cmp r12d, 3
	jne .L3b8eb
	cmp dword ptr [r8 + 8*rdi + 4], 0
	jne .L3b990
	jmp .L3b8eb
.L3b9b6:
	cmp r12d, 1
	jne .L3b9c5
	mov byte ptr [rip + spooner_save_flag], 0
	jmp .L3b9f0
.L3b9c5:
	mov dword ptr [rip + spooner_header_block], 0
	cmp r12d, 2
	je .L3b9f0
.L3b9d5:
	lea eax, [r12 - 3]
	mov byte ptr [rip + spooner_save_flag], 0
	cmp al, 1
	ja .L3b9f0
	mov qword ptr [rip + spooner_owner_id], 0
.L3b9f0:
	vmovups ymm0, ymmword ptr [rip + dest]
	lea rbx, [rbp - 112]
	lea rdi, [rip + dest]
	mov rsi, rbx
	vmovups ymmword ptr [rbp - 112], ymm0
	mov byte ptr [rbp - 81], 0
	vzeroupper
	call sanitize_display_name
	vmovups ymm0, ymmword ptr [rip + buf]
	lea rdi, [rip + buf]
	mov rsi, rbx
	vmovups ymmword ptr [rbp - 112], ymm0
	mov byte ptr [rbp - 81], 0
	vzeroupper
	call sanitize_display_name
	cmp byte ptr [rip + buf], 0
	jne .L3ba54
	movabs rax, 31093567915781749
	mov qword ptr [rip + buf], rax
.L3ba54:
	cmp r12b, 4
	jb .L3bac2
	mov eax, dword ptr [rip + spooner_record_buffer]
	mov edx, 72
	cmp eax, 72
	cmovb edx, eax
	mov ecx, edx
	test eax, eax
	je .L3bb08
	mov rsi, rcx
	xor r10d, r10d
	lea r8, [rip + spooner_record_buffer]
	xor r9d, r9d
	shl rsi, 5
	lea rdi, [rsi + 2*rsi]
	nop dword ptr [rax]
.L3ba90:
	movzx esi, word ptr [r9 + r8 + 90]
	movzx r11d, word ptr [r9 + r8 + 92]
	add r11d, esi
	mov esi, r10d
	cmp r11d, 2049
	cmovb esi, r11d
	cmp r11d, r10d
	cmovbe esi, r10d
	add r9, 96
	mov r10d, esi
	cmp rdi, r9
	jne .L3ba90
	jmp .L3bb0a
.L3bac2:
	movzx ecx, word ptr [rip + spooner_entry_count]
	test ecx, ecx
	je .L3bbb5
	lea rax, [rip + spooner_entry_ids]
	mov edx, 2166136261
	lea rcx, [rax + 8*rcx]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3baf0:
	movzx esi, byte ptr [rax]
	inc rax
	xor esi, edx
	imul edx, esi, 16777619
	cmp rax, rcx
	jb .L3baf0
	jmp .L3bbba
.L3bb08:
	xor esi, esi
.L3bb0a:
	shl edx, 5
	lea rdi, [rip + spooner_record_buffer]
	lea edx, [rdx + 2*rdx]
	lea r8, [rdx + rdi + 32]
	mov edx, 2166136261
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3bb30:
	movzx r9d, byte ptr [rdi]
	inc rdi
	xor r9d, edx
	imul edx, r9d, 16777619
	cmp rdi, r8
	jb .L3bb30
	lea rdi, [rip + spooner_record_buffer]
	test esi, esi
	je .L3bb86
	mov esi, esi
	lea r8, [rip + maps_data_3878980]
	lea rsi, [rdi + 4*rsi + 6944]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3bb70:
	movzx r9d, byte ptr [r8]
	inc r8
	xor r9d, edx
	imul edx, r9d, 16777619
	cmp r8, rsi
	jb .L3bb70
.L3bb86:
	test eax, eax
	je .L3bbba
	lea rax, [rdi + 4*rcx + 15136]
	lea rcx, [rip + maps_data_387a980]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L3bba0:
	movzx esi, byte ptr [rcx]
	inc rcx
	xor esi, edx
	imul edx, esi, 16777619
	cmp rcx, rax
	jb .L3bba0
	jmp .L3bbba
.L3bbb5:
	mov edx, 2166136261
.L3bbba:
	mov dword ptr [rip + maps_int_3866a3c], edx
	mov dword ptr [rip + spooner_attachment_value], 0
	lea r14, [r15 + 8*r14]
	mov qword ptr [rbp - 72], r12
	vmovups ymm0, ymmword ptr [rip + maps_data_3866a28]
	vmovups ymm1, ymmword ptr [rip + dest]
	vmovups ymm2, ymmword ptr [rip + buf]
	cmp byte ptr [rip + dest], 0
	vmovups ymmword ptr [rbp - 152], ymm0
	vmovups ymmword ptr [rbp - 176], ymm2
	vmovups ymmword ptr [rbp - 208], ymm1
	je .L3bca6
	movzx edi, byte ptr [rip + spooner_file_kind]
	lea rax, [rip + maps_data_38eb880]
	lea r10, [rbp - 208]
	lea rcx, [rbp - 56]
	lea r8, [rbp - 52]
	xor esi, esi
	xor edx, edx
	xor r9d, r9d
	push rax
	push r10
	vzeroupper
	call list_xml_records
	add rsp, 16
	cmp eax, 1
	jne .L3bc9d
	mov eax, dword ptr [rbp - 136]
	cmp eax, dword ptr [rip + spooner_header_block]
	jne .L3bc9d
	movzx eax, byte ptr [rbp - 126]
	cmp al, byte ptr [rip + spooner_save_flag]
	jne .L3bc9d
	mov eax, 1
	cmp r12b, 3
	ja .L3b8eb
	movzx edx, word ptr [rip + spooner_entry_count]
	lea rdi, [rip + maps_data_38eb880]
	lea rsi, [rip + spooner_entry_ids]
	shl edx, 3
	call qword ptr [rip + memcmp_ptr]
	mov ecx, eax
	mov eax, 1
	test ecx, ecx
	je .L3b8eb
.L3bc9d:
	cmp byte ptr [rip + dest], 0
	jne .L3bce9
.L3bca6:
	movzx edi, byte ptr [rip + spooner_file_kind]
	sub rsp, 16
	lea r13, [rip + spooner_name_list]
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 56]
	lea r8, [rbp - 52]
	mov edx, 200
	xor r9d, r9d
	mov rsi, r13
	vmovups xmmword ptr [rsp], xmm0
	vzeroupper
	call list_xml_records
	add rsp, 16
	cmp byte ptr [rip + dest], 0
	je .L3bcf2
.L3bce9:
	mov r12, qword ptr [r14 + 24]
	jmp .L3bd9e
.L3bcf2:
	mov r12, qword ptr [r14 + 24]
	mov qword ptr [rbp - 64], r14
	mov r14, qword ptr [rip + strcmp_ptr]
	movsxd r15, eax
	mov r8d, 1
	lea rbx, [rbp - 112]
	mov dword ptr [rbp - 44], eax
	mov qword ptr [rbp - 80], r12
	jmp .L3bd40
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3bd20:
	lea rdi, [rip + dest]
	mov rsi, rbx
	call qword ptr [rip + strcpy_ptr]
.L3bd30:
	mov r8d, dword ptr [rbp - 48]
	inc r8d
	cmp byte ptr [rip + dest], 0
	jne .L3bd9a
.L3bd40:
	mov esi, 32
	mov rdi, rbx
	lea rdx, [rip + aSD]
	mov rcx, r12
	xor eax, eax
	mov dword ptr [rbp - 48], r8d
	call qword ptr [rip + snprintf_ptr]
	cmp dword ptr [rbp - 44], 0
	jle .L3bd20
	mov r12d, 1
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L3bd70:
	mov rdi, r13
	mov rsi, rbx
	call r14
	cmp r12, r15
	jge .L3bd89
	add r13, 88
	inc r12
	test eax, eax
	jne .L3bd70
.L3bd89:
	mov r12, qword ptr [rbp - 80]
	lea r13, [rip + spooner_name_list]
	test eax, eax
	jne .L3bd20
	jmp .L3bd30
.L3bd9a:
	mov r14, qword ptr [rbp - 64]
.L3bd9e:
	lea rbx, [rbp - 304]
	lea rsi, [rip + dest]
	mov rdx, r12
	mov rdi, rbx
	call make_safe_file_name
	lea r12, [rbp - 256]
	lea rsi, [rip + buf]
	lea rdx, [rip + aUnknown]
	mov rdi, r12
	call make_safe_file_name
	mov r14, qword ptr [r14]
	lea r15, [rip + spooner_file_path]
	lea rdx, [rip + aSSSBySXml]
	lea rcx, [rip + aDataLeonidaXml]
	mov esi, 256
	mov r9, rbx
	xor eax, eax
	mov rdi, r15
	mov r8, r14
	push 1
	push r12
	call qword ptr [rip + snprintf_ptr]
	add rsp, 16
	lea rsi, [rbp - 424]
	mov rdi, r15
	call qword ptr [rip + stat_ptr]
	test eax, eax
	je .L3be29
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	je .L3bea7
.L3be29:
	mov rbx, qword ptr [rip + stat_ptr]
	mov r13d, 2
	lea r15, [rip + spooner_file_path]
	lea r12, [rbp - 424]
	jmp .L3be59
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3be50:
	inc r13d
	cmp r13d, 100
	je .L3beb4
.L3be59:
	mov esi, 256
	mov rdi, r15
	lea rdx, [rip + aSSSBySDXml]
	lea rcx, [rip + aDataLeonidaXml]
	mov r8, r14
	lea r9, [rbp - 304]
	xor eax, eax
	push r13
	lea r10, [rbp - 256]
	push r10
	call qword ptr [rip + snprintf_ptr]
	add rsp, 16
	mov rdi, r15
	mov rsi, r12
	call rbx
	test eax, eax
	je .L3be50
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	jne .L3be50
.L3bea7:
	cmp byte ptr [rbp - 72], 4
	jb .L3bebe
	call build_spooner_xml
	jmp .L3bec3
.L3beb4:
	mov eax, 4294967279
	jmp .L3b8eb
.L3bebe:
	call write_xml_record_header
.L3bec3:
	lea rdi, [rip + spooner_file_path]
	lea rsi, [rip + xml_output_buffer]
	mov edx, eax
	call write_file_atomically
	jmp .L3b8eb
	int3
	int3
	int3
	.size save_spooner_file, . - save_spooner_file
.endif

// Finds the chosen XML record and removes its file.
.ifndef FROM_C_delete_spooner_file
	.section .text.delete_spooner_file,"ax",@progbits
	.globl delete_spooner_file
	.type delete_spooner_file,@function
delete_spooner_file:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movzx edi, byte ptr [rip + spooner_file_kind]
	lea rax, [rip + dest]
	xor ebx, ebx
	xor r9d, r9d
	lea rcx, [rbp - 16]
	lea r8, [rbp - 12]
	xor esi, esi
	xor edx, edx
	push 0
	push rax
	call list_xml_records
	add rsp, 16
	test eax, eax
	jle .L3bf32
	lea rdi, [rip + spooner_file_path]
	call qword ptr [rip + remove_ptr]
	test eax, eax
	je .L3bf3c
	call qword ptr [rip + __error_ptr]
	xor ebx, ebx
	sub ebx, dword ptr [rax]
	jmp .L3bf3c
.L3bf32:
	mov ecx, 4294967293
	cmove eax, ecx
	mov ebx, eax
.L3bf3c:
	mov eax, ebx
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
	.size delete_spooner_file, . - delete_spooner_file
.endif

// Gives a saved XML record a new name and file name.
.ifndef FROM_C_rename_spooner_file
	.section .text.rename_spooner_file,"ax",@progbits
	.globl rename_spooner_file
	.type rename_spooner_file,@function
rename_spooner_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1336
	vmovups ymm0, ymmword ptr [rip + maps_data_3866a28]
	vmovups ymm2, ymmword ptr [rip + dest]
	vmovups ymm1, ymmword ptr [rip + buf]
	movzx ebx, byte ptr [rip + spooner_file_kind]
	mov r14d, 4294967274
	lea eax, [rbx - 6]
	vmovups ymmword ptr [rbp - 344], ymm0
	vmovups ymmword ptr [rbp - 248], ymm0
	vmovups ymmword ptr [rbp - 368], ymm1
	vmovups ymmword ptr [rbp - 400], ymm2
	vmovups ymmword ptr [rbp - 272], ymm1
	vmovups ymmword ptr [rbp - 304], ymm2
	cmp al, -2
	jb .L3c07d
	cmp dword ptr [rip + spooner_attachment_value], 0
	je .L3c07d
	mov rsi, rdi
	lea rdi, [rbp - 128]
	vzeroupper
	call sanitize_display_name
	cmp byte ptr [rbp - 128], 0
	je .L3c07d
	lea rax, [rbp - 304]
	lea rcx, [rbp - 96]
	lea r8, [rbp - 92]
	mov edi, ebx
	xor esi, esi
	xor edx, edx
	xor r9d, r9d
	push 0
	push rax
	call list_xml_records
	add rsp, 16
	mov r14d, 4294967293
	cmp eax, 1
	jne .L3c07d
	mov ebx, dword ptr [rbp - 220]
	cmp ebx, dword ptr [rbp - 316]
	jne .L3c07d
	movzx edi, byte ptr [rip + spooner_file_kind]
	lea rsi, [rbp - 128]
	call is_xml_name_taken
	test eax, eax
	js .L3c07a
	mov r14d, 4294967279
	jne .L3c07d
	lea rdi, [rbp - 520]
	lea rsi, [rbp - 88]
	call hash_xml_file
	test eax, eax
	jne .L3c07a
	lea r12, [rip + spooner_file_path]
	lea rsi, [rip + xml_read_buffer]
	lea rdx, [rbp - 56]
	mov ecx, 393216
	mov rdi, r12
	call read_text_file_limited
	test eax, eax
	je .L3c095
.L3c07a:
	mov r14d, eax
.L3c07d:
	mov eax, r14d
	add rsp, 1336
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L3c095:
	mov r15, qword ptr [rbp - 56]
	movzx edx, byte ptr [rip + spooner_file_kind]
	lea rdi, [rip + xml_read_buffer]
	lea r8, [rip + maps_data_39b3890]
	lea rcx, [rbp - 216]
	mov rsi, r15
	call parse_spooner_xml
	mov r14d, 4294967274
	test rax, rax
	jne .L3c07d
	cmp byte ptr [rbp - 216], 0
	jne .L3c130
	mov rdi, r12
	mov esi, 47
	call qword ptr [rip + strrchr_ptr]
	lea r14, [rax + 1]
	test rax, rax
	cmove r14, r12
	mov rdi, r14
	call qword ptr [rip + strlen_ptr]
	lea r12, [rbp - 960]
	sub rax, 4
	mov ecx, 0
	lea rdx, [rip + aS_1]
	mov esi, 32
	mov r8, r14
	cmovae rcx, rax
	mov rdi, r12
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rbp - 216]
	mov rsi, r12
	call sanitize_display_name
.L3c130:
	lea rdi, [rip + spooner_parse_counts]
	call hash_spooner_record
	lea r12, [rip + xml_read_buffer]
	mov rsi, r15
	mov dword ptr [rbp - 140], eax
	mov rdi, r12
	call hash_path_and_bytes
	lea rdi, [rbp - 216]
	lea rsi, [rbp - 400]
	mov r14d, eax
	mov dword ptr [rbp - 132], eax
	call is_same_record_header
	cmp r14d, ebx
	mov r14d, 4294967226
	sete cl
	and cl, al
	cmp cl, 1
	jne .L3c07d
	movzx esi, byte ptr [rip + spooner_file_kind]
	lea rdx, [rbp - 48]
	lea rcx, [rbp - 72]
	mov rdi, r15
	call find_xml_name_attribute
	mov r14d, 4294967274
	test eax, eax
	je .L3c07d
	cmp eax, 1
	jne .L3c1ed
	mov rax, qword ptr [rbp - 48]
	lea rdi, [rbp - 1168]
	mov r14b, 34
	cmp byte ptr [rax + r12], 39
	jne .L3c207
	lea rax, [rbp - 128]
	mov r14, rdi
	mov esi, 39
	mov rdi, rax
	call qword ptr [rip + strchr_ptr]
	xor ecx, ecx
	test rax, rax
	mov rdi, r14
	sete cl
	lea r14d, [rcx + 4*rcx + 34]
	jmp .L3c207
.L3c1ed:
	lea rsi, [rip + aName_0]
	lea rdi, [rbp - 1168]
	call qword ptr [rip + stpcpy_ptr]
	mov rdi, rax
	mov r14b, 34
.L3c207:
	mov byte ptr [rdi], r14b
	inc rdi
	lea rsi, [rbp - 128]
	call xml_escape_text
	mov byte ptr [rax], r14b
	lea rsi, [rbp - 1168]
	mov rdi, rax
	mov r14d, 4294967269
	mov r13, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 56]
	sub rdi, rsi
	mov r8, r13
	sub r8, rcx
	lea r15, [r8 + rdi + 1]
	add r15, rdx
	cmp r15, 393216
	ja .L3c07d
	neg rsi
	sub rdx, rcx
	add r13, r12
	add r12, rcx
	lea r14, [rax + rsi + 1]
	inc rdx
	mov rsi, r12
	lea rdi, [r13 + r14]
	call qword ptr [rip + memmove_ptr]
	lea rsi, [rbp - 1168]
	mov rdi, r13
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	movzx eax, byte ptr [rip + spooner_file_kind]
	lea rcx, [rip + data_a35e90]
	lea rdx, [rip + aSS]
	lea rdi, [rbp - 1376]
	mov esi, 200
	lea rax, [rax + 4*rax]
	mov r8, qword ptr [rcx + 8*rax]
	lea rcx, [rip + aDataLeonidaXml]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov r14d, 4294967233
	cmp eax, 199
	ja .L3c07d
	lea r13, [rbp - 960]
	xor r12d, r12d
	mov qword ptr [rbp - 64], r15
.L3c2df:
	mov esi, 320
	mov rdi, r13
	lea rdx, [rip + aSRename08x02dT]
	lea rcx, [rbp - 1376]
	mov r8d, ebx
	mov r9d, r12d
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cmp eax, 319
	ja .L3c07d
	movzx edx, word ptr [rbp - 512]
	mov rdi, r13
	mov esi, 2561
	xor eax, eax
	and edx, 511
	call qword ptr [rip + open_ptr]
	test eax, eax
	jns .L3c359
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 17
	jne .L3c348
	lea eax, [r12 + 1]
	cmp r12d, 99
	mov r12d, eax
	jne .L3c2df
.L3c348:
	call qword ptr [rip + __error_ptr]
	xor r14d, r14d
	sub r14d, dword ptr [rax]
	jmp .L3c07d
.L3c359:
	lea rsi, [rip + aWb]
	mov edi, eax
	mov r15d, eax
	call qword ptr [rip + fdopen_ptr]
	test rax, rax
	je .L3c3ae
	movzx esi, word ptr [rbp - 512]
	mov edi, r15d
	mov rbx, rax
	and esi, 511
	call qword ptr [rip + fchmod_ptr]
	test eax, eax
	je .L3c3d5
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
.L3c396:
	lea rdi, [rbp - 960]
	call qword ptr [rip + unlink_ptr]
	mov r14d, 4294967291
	jmp .L3c07d
.L3c3ae:
	call qword ptr [rip + __error_ptr]
	xor r14d, r14d
	sub r14d, dword ptr [rax]
	mov edi, r15d
	call qword ptr [rip + close_ptr]
.L3c3c3:
	lea rdi, [rbp - 960]
	call qword ptr [rip + unlink_ptr]
	jmp .L3c07d
.L3c3d5:
	mov r15, qword ptr [rbp - 64]
	lea rdi, [rip + xml_read_buffer]
	mov esi, 1
	mov rcx, rbx
	mov rdx, r15
	call qword ptr [rip + fwrite_ptr]
	mov rdi, rbx
	mov r14, rax
	call qword ptr [rip + fclose_ptr]
	cmp r14, r15
	jne .L3c396
	test eax, eax
	jne .L3c396
	lea rdi, [rbp - 640]
	lea rsi, [rbp - 80]
	call hash_xml_file
	mov r14d, eax
	test eax, eax
	jne .L3c3c3
	mov r14d, 4294967226
	mov eax, dword ptr [rbp - 520]
	cmp eax, dword ptr [rbp - 640]
	jne .L3c3c3
	mov eax, dword ptr [rbp - 516]
	cmp eax, dword ptr [rbp - 636]
	jne .L3c3c3
	mov rax, qword ptr [rbp - 448]
	cmp rax, qword ptr [rbp - 568]
	jne .L3c3c3
	mov rax, qword ptr [rbp - 88]
	cmp rax, qword ptr [rbp - 80]
	jne .L3c3c3
	movzx edi, byte ptr [rip + spooner_file_kind]
	lea rsi, [rbp - 128]
	call is_xml_name_taken
	test eax, eax
	je .L3c495
	lea rdi, [rbp - 960]
	mov ebx, eax
	call qword ptr [rip + unlink_ptr]
	test ebx, ebx
	mov r14d, 4294967279
	cmovs r14d, ebx
	jmp .L3c07d
.L3c495:
	lea rsi, [rip + spooner_file_path]
	lea rdi, [rbp - 960]
	call qword ptr [rip + rename_ptr]
	test eax, eax
	je .L3c4be
	call qword ptr [rip + __error_ptr]
	xor r14d, r14d
	sub r14d, dword ptr [rax]
	jmp .L3c3c3
.L3c4be:
	xor r14d, r14d
	jmp .L3c07d
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size rename_spooner_file, . - rename_spooner_file
.endif

// Parses a spooner map or vehicle XML file and returns an error text on failure.
.ifndef FROM_C_parse_spooner_xml
	.section .text.parse_spooner_xml,"ax",@progbits
	.globl parse_spooner_xml
	.type parse_spooner_xml,@function
parse_spooner_xml:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1192
	mov r15, rcx
	mov r12d, edx
	mov rbx, rsi
	mov qword ptr [rbp - 48], rdi
	cmp edx, 4
	jb .L3ed58
	lea rdi, [rip + spooner_parse_counts]
	mov edx, 15424
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r15 + 56], ymm0
	vmovups ymmword ptr [r15], ymm0
	vmovups ymmword ptr [r15 + 32], ymm0
	mov byte ptr [r15 + 83], r12b
	mov byte ptr [rip + spooner_first_skipped_name], 0
	test rbx, rbx
	je .L3f761
	xor eax, eax
	cmp r12d, 5
	mov rdi, qword ptr [rbp - 48]
	mov r10, qword ptr [rip + __error_ptr]
	lea rcx, [rip + data_a35e90]
	lea rdx, [rbx - 4]
	mov dword ptr [rbp - 68], r12d
	mov qword ptr [rbp - 184], r15
	lea r13, [rip + spooner_parsed_records]
	lea r8, [rip + aBadOutfitBase]
	lea r11, [rip + aBadItemVariant]
	lea r9, [rip + aIsNotClosed]
	mov dword ptr [rbp - 96], 4294967295
	mov qword ptr [rbp - 232], 0
	mov qword ptr [rbp - 104], 0
	mov dword ptr [rbp - 112], 4294967295
	mov qword ptr [rbp - 128], 0
	mov qword ptr [rbp - 144], 0
	setne al
	sete byte ptr [rbp - 168]
	mov qword ptr [rbp - 272], rdx
	lea rdx, [rbx - 2]
	xor r14d, r14d
	neg eax
	mov dword ptr [rbp - 276], eax
	mov eax, r12d
	xor r12d, r12d
	lea rax, [rax + 4*rax]
	lea rsi, [rdi + 2]
	lea rax, [rcx + 8*rax]
	lea rcx, [r15 + 32]
	xor r15d, r15d
	mov qword ptr [rbp - 256], rcx
	lea rcx, [rdi + 4]
	mov qword ptr [rbp - 312], rax
	mov qword ptr [rbp - 264], rcx
.L3c6c0:
	mov dword ptr [rbp - 152], r15d
	mov r15, r12
	jmp .L3c6dc
	.byte 0x0f,0x1f,0x40,0x00
.L3c6d0:
	inc r15
	cmp r15, rbx
	jae .L3f71b
.L3c6dc:
	cmp byte ptr [rdi + r15], 60
	jne .L3c6d0
	mov rax, rbx
	sub rax, r15
	cmp rax, 4
	jae .L3c700
	cmp rax, 2
	jae .L3c70a
	jmp .L3c821
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L3c700:
	cmp dword ptr [rdi + r15], 757932348
	je .L3c771
.L3c70a:
	cmp word ptr [rdi + r15], 16188
	jne .L3c806
	lea rax, [r15 + 2]
	cmp rax, rbx
	jae .L3f713
	mov rax, -4
	mov rcx, rdx
	sub rax, r15
	sub rcx, r15
	add r15, rsi
	jmp .L3c74f
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L3c740:
	dec rax
	inc r15
	dec rcx
	je .L3f713
.L3c74f:
	cmp rcx, 2
	jb .L3c740
	cmp word ptr [r15], 15935
	jne .L3c740
	neg rax
	mov r15, rax
	cmp r15, rbx
	jb .L3c6dc
	jmp .L3f71b
.L3c771:
	lea rax, [r15 + 4]
	cmp rax, rbx
	jae .L3f707
	mov rcx, qword ptr [rbp - 272]
	mov rax, -7
	mov r9, r11
	mov r11, r8
	mov r8, r10
	mov r10, rsi
	mov r12, rdx
	sub rax, r15
	sub rcx, r15
	add r15, qword ptr [rbp - 264]
	jmp .L3c7bf
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L3c7b0:
	dec rax
	inc r15
	dec rcx
	je .L3f707
.L3c7bf:
	cmp rcx, 3
	jb .L3c7b0
	movzx edx, word ptr [r15]
	movzx esi, byte ptr [r15 + 2]
	xor edx, 11565
	xor esi, 62
	or si, dx
	jne .L3c7b0
	neg rax
	mov rsi, r10
	mov r10, r8
	mov r8, r11
	mov r11, r9
	mov rdx, r12
	lea r9, [rip + aIsNotClosed]
	mov r15, rax
	cmp r15, rbx
	jb .L3c6dc
	jmp .L3f71b
.L3c806:
	cmp word ptr [rdi + r15], 8508
	je .L4030e
	xor ecx, ecx
	cmp word ptr [rdi + r15], 12092
	sete cl
	jmp .L3c823
.L3c821:
	xor ecx, ecx
.L3c823:
	mov eax, ecx
	lea r11, [r15 + rax + 1]
	cmp r11, rbx
	jae .L40262
	mov qword ptr [rbp - 64], rbx
	add rdi, r11
	xor ebx, ebx
	mov dword ptr [rbp - 156], ecx
	mov qword ptr [rbp - 80], rsi
	mov qword ptr [rbp - 136], rdx
	mov qword ptr [rbp - 88], r11
	mov qword ptr [rbp - 56], rdi
	jmp .L3c876
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3c860:
	mov r11, qword ptr [rbp - 88]
	mov rdi, qword ptr [rbp - 56]
	lea rax, [r11 + rbx + 1]
	inc rbx
	cmp rax, qword ptr [rbp - 64]
	jae .L3c8b4
.L3c876:
	movzx r12d, byte ptr [rdi + rbx]
	mov edi, r12d
	vzeroupper
	call qword ptr [rip + isalnum_ptr]
	test eax, eax
	jne .L3c860
	movsx esi, r12b
	mov edx, 5
	lea rdi, [rip + maps_text_ab3998]
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	jne .L3c860
	mov r11, qword ptr [rbp - 88]
	mov rdi, qword ptr [rbp - 56]
	lea r12, [r11 + rbx]
	jmp .L3c8b8
.L3c8b4:
	mov r12, qword ptr [rbp - 64]
.L3c8b8:
	movzx r8d, byte ptr [rbp - 168]
	mov r10, qword ptr [rbp - 104]
	lea rdx, [rip + aAnEndTagDoesNo]
	test rbx, rbx
	je .L40262
	cmp dword ptr [rbp - 156], 0
	je .L3c98d
	mov rcx, qword ptr [rbp - 48]
	test r10d, r10d
	je .L40284
	movsxd rax, r10d
	cmp rbx, qword ptr [rbp + 8*rax - 920]
	jne .L40284
	dec rax
	mov rdx, rbx
	mov rsi, qword ptr [rbp + 8*rax - 784]
	add rsi, rcx
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L40317
	cmp r12, qword ptr [rbp - 64]
	jae .L3f7ac
	mov rax, qword ptr [rbp - 104]
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 80]
	mov r10, qword ptr [rip + __error_ptr]
	lea r8, [rip + aBadOutfitBase]
	lea r11, [rip + aBadItemVariant]
	mov r9d, 4294967295
	dec eax
	mov dword ptr [rbp - 156], eax
.L3c957:
	movzx ecx, byte ptr [rdi + r12]
	lea rax, [r9 + 9730]
	cmp cl, 63
	ja .L3ca2a
	mov edx, 1
	shlx rdx, rdx, rcx
	and rdx, rax
	je .L3ca2a
	inc r12
	cmp qword ptr [rbp - 64], r12
	jne .L3c957
	jmp .L3f7ac
.L3c98d:
	mov rdi, qword ptr [rbp - 48]
	cmp r10d, 14
	jg .L40320
	movsxd rax, r10d
	lea esi, [r10 + 1]
	mov qword ptr [rbp + 8*rax - 784], r11
	mov qword ptr [rbp - 192], rax
	mov qword ptr [rbp + 8*rax - 912], rbx
	mov dword ptr [rbp - 156], esi
	test r10d, r10d
	je .L3cb51
	mov edx, dword ptr [rbp - 68]
	mov ecx, esi
	xor ecx, 2
	mov eax, edx
	xor eax, 4
	or ecx, eax
	setne al
	cmp rbx, 9
	setne cl
	or cl, al
	jne .L3cd42
	mov rax, qword ptr [rdi + r11]
	movabs rcx, 7954884599046302800
	mov r9, qword ptr [rbp - 144]
	xor r15d, r15d
	lea rsi, [rip + spooner_current_record]
	vpxor xmm2, xmm2, xmm2
	xor rax, rcx
	movzx ecx, byte ptr [rdi + r11 + 8]
	xor rcx, 116
	or rcx, rax
	jne .L3cd33
	xor r11d, r11d
	jmp .L3cbbd
.L3ca2a:
	mov qword ptr [rbp - 240], r12
	cmp cl, 62
	jne .L3f7ac
	mov ecx, dword ptr [rbp - 96]
	cmp ecx, dword ptr [rbp - 104]
	jne .L3cc48
	cmp dword ptr [rbp - 112], 0
	js .L3cc48
	mov rdx, qword ptr [rbp - 232]
	mov rcx, rdx
	cmp r15, rdx
	jbe .L3ca89
	mov rcx, qword ptr [rbp - 232]
.L3ca66:
	movzx edx, byte ptr [rdi + rcx]
	cmp dl, 63
	ja .L3ca89
	mov esi, 1
	shlx rdx, rsi, rdx
	and rdx, rax
	je .L3ca89
	inc rcx
	cmp r15, rcx
	jne .L3ca66
	mov rcx, r15
.L3ca89:
	cmp r15, rcx
	jbe .L3cab3
.L3ca8e:
	movzx edx, byte ptr [rdi + r15 - 1]
	cmp dl, 63
	ja .L3cab3
	mov esi, 1
	shlx rdx, rsi, rdx
	and rdx, rax
	je .L3cab3
	dec r15
	cmp r15, rcx
	ja .L3ca8e
	mov r15, rcx
.L3cab3:
	sub r15, rcx
	add rdi, rcx
	lea rdx, [rbp - 576]
	mov rsi, r15
	call xml_decode_entities
	mov eax, dword ptr [rbp - 112]
	lea r15, [rax + 2*rax]
	cmp rbx, 17
	je .L3ce4b
	mov rsi, qword ptr [rbp - 80]
	mov r10, qword ptr [rip + __error_ptr]
	lea r8, [rip + aBadOutfitBase]
	lea r9, [rip + aIsNotClosed]
	cmp rbx, 12
	je .L3ce08
	vmovdqa xmm0, xmmword ptr [rip + maps_block_ab8380]
	mov rdi, qword ptr [rbp - 48]
	mov al, 1
	lea r11, [rip + aBadItemVariant]
	cmp rbx, 7
	jne .L3ceb5
	mov rcx, qword ptr [rbp - 56]
	mov edx, 1702326100
	mov r9d, 2034394213
	mov eax, dword ptr [rcx]
	mov ecx, dword ptr [rcx + 3]
	xor eax, edx
	xor ecx, r9d
	or ecx, eax
	je .L3dc7c
	mov dword ptr [rbp - 88], 0
	lea r9, [rip + aIsNotClosed]
	mov al, 1
	jmp .L3cebc
.L3cb51:
	mov rax, qword ptr [rbp - 312]
	mov r15, qword ptr [rax + 8]
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	cmp rbx, rax
	jne .L40329
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r15
	mov rdx, rbx
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L40329
	cmp dword ptr [rbp - 68], 5
	mov rdi, qword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 144]
	mov r10, qword ptr [rbp - 104]
	mov r11b, 1
	mov r15d, 1
	lea rsi, [rip + spooner_current_record]
	vpxor xmm2, xmm2, xmm2
	mov dword ptr [rbp - 152], 1
	jne .L3cd33
.L3cbbd:
	cmp r14d, 72
	mov eax, 72
	cmovl eax, r14d
	mov dword ptr [rbp - 112], eax
	cdqe
	lea rcx, [rax + 2*rax]
	mov rax, rcx
	shl rcx, 4
	shl rax, 5
	vmovdqu ymmword ptr [rcx + rsi + 16], ymm2
	vmovdqu ymmword ptr [rcx + rsi], ymm2
	vmovdqu ymmword ptr [rax + r13 + 64], ymm2
	vmovdqu ymmword ptr [rax + r13 + 32], ymm2
	vmovdqu ymmword ptr [rax + r13], ymm2
	mov word ptr [rax + r13 + 56], 100
	mov byte ptr [rax + r13 + 66], -1
	mov word ptr [rax + r13 + 58], r9w
	cmp r14d, 72
	jl .L3cc25
	add rcx, rsi
	lea rdx, [rip + aTooManyEntries]
	mov qword ptr [rcx + 40], rdx
.L3cc25:
	mov rbx, qword ptr [rbp - 64]
	inc r14d
	mov dword ptr [rbp - 196], r11d
	test r10d, r10d
	je .L3cdf4
	mov eax, r10d
	mov qword ptr [rbp - 128], rax
	jmp .L3d070
.L3cc48:
	lea r9, [rip + aIsNotClosed]
	cmp ecx, dword ptr [rbp - 104]
	jne .L3e5fa
	cmp dword ptr [rbp - 68], 4
	jne .L3e5fa
	cmp dword ptr [rbp - 104], 3
	jne .L3e5fa
	cmp qword ptr [rbp - 904], 15
	jne .L3e5fa
	mov rax, qword ptr [rbp - 776]
	movabs rdx, 7164775599194924370
	mov rcx, qword ptr [rdi + rax]
	mov rax, qword ptr [rdi + rax + 7]
	xor rcx, rdx
	movabs rdx, 8314896634966402403
	xor rax, rdx
	or rax, rcx
	jne .L3e5fa
	mov rax, qword ptr [rbp - 232]
	lea rdx, [rbp - 576]
	sub r15, rax
	add rdi, rax
	mov rsi, r15
	call xml_decode_entities
	cmp rbx, 1
	jne .L3e5d6
	mov rax, qword ptr [rbp - 56]
	movzx eax, byte ptr [rax]
	add al, -88
	cmp al, 2
	ja .L3e5d6
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 1216]
	call xml_parse_float
	test eax, eax
	je .L3e5d6
	mov rax, qword ptr [rbp - 56]
	vmovss xmm0, dword ptr [rbp - 1216]
	xor ecx, ecx
	lea rdx, [rip + spooner_parse_counts]
	movzx eax, byte ptr [rax]
	cmp al, 89
	setne cl
	inc ecx
	cmp al, 88
	mov eax, 0
	cmove ecx, eax
	vmovss dword ptr [rdx + 4*rcx + 16], xmm0
	jmp .L3e5d6
.L3cd33:
	cmp rbx, 10
	sete al
	xor r11d, r11d
	jmp .L3cfad
.L3cd42:
	mov ecx, esi
	mov eax, edx
	mov r9, qword ptr [rbp - 144]
	lea rsi, [rip + spooner_current_record]
	vpxor xmm2, xmm2, xmm2
	xor eax, 5
	xor ecx, 3
	or ecx, eax
	sete cl
	cmp rbx, 10
	sete al
	xor r15d, r15d
	and cl, al
	cmp cl, 1
	jne .L3cdec
	mov rax, qword ptr [rdi + r11]
	movabs rcx, 7308612546338255937
	xor rax, rcx
	movzx ecx, word ptr [rdi + r11 + 8]
	xor rcx, 29806
	or rcx, rax
	mov al, 1
	jne .L3cfaa
	cmp qword ptr [rbp - 904], 18
	jne .L3cfaa
	mov rax, qword ptr [rbp - 776]
	vmovdqa xmm1, xmmword ptr [rip + maps_block_ab8030]
	xor r15d, r15d
	mov r11b, 1
	movzx ecx, word ptr [rdi + rax + 16]
	vpxor xmm1, xmm1, xmmword ptr [rdi + rax]
	mov al, 1
	vmovd xmm0, ecx
	vpxor xmm0, xmm0, xmmword ptr [rip + maps_block_ab5900]
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	jne .L3cfad
	jmp .L3cbbd
.L3cdec:
	mov r11d, r8d
	jmp .L3cfad
.L3cdf4:
	add rax, r13
	mov qword ptr [rbp - 128], 0
	mov byte ptr [rax + 62], 2
	jmp .L3d070
.L3ce08:
	mov rdx, qword ptr [rbp - 56]
	vmovdqa xmm0, xmmword ptr [rip + maps_block_ab8380]
	movabs rcx, 7957695015158572370
	mov rdi, qword ptr [rbp - 48]
	lea r11, [rip + aBadItemVariant]
	mov rax, qword ptr [rdx]
	xor rax, rcx
	mov ecx, dword ptr [rdx + 8]
	xor rcx, 1885956211
	or rcx, rax
	mov al, 1
	mov dword ptr [rbp - 88], eax
	je .L3db7d
	mov al, 1
	jmp .L3cebc
.L3ce4b:
	mov rcx, qword ptr [rbp - 56]
	vmovdqa xmm1, xmmword ptr [rip + maps_block_ab9170]
	vmovd xmm2, dword ptr [rip + maps_int_aedbf0]
	mov rsi, qword ptr [rbp - 80]
	mov r10, qword ptr [rip + __error_ptr]
	lea r8, [rip + aBadOutfitBase]
	lea r9, [rip + aIsNotClosed]
	movzx eax, byte ptr [rcx + 16]
	vpxor xmm1, xmm1, xmmword ptr [rcx]
	vmovd xmm0, eax
	vpxor xmm0, xmm0, xmm2
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	je .L3dbf2
	vmovdqa xmm0, xmmword ptr [rip + maps_block_ab8380]
	mov rdi, qword ptr [rbp - 48]
	mov dword ptr [rbp - 88], 0
	xor eax, eax
	lea r11, [rip + aBadItemVariant]
	jmp .L3cebc
.L3ceb5:
	mov dword ptr [rbp - 88], 0
.L3cebc:
	mov rdx, qword ptr [rbp - 128]
	mov rcx, qword ptr [rbp - 104]
	mov qword ptr [rbp - 96], r15
	shl r15, 5
	add r15, r13
	add edx, 2
	cmp ecx, edx
	jne .L3cf34
	lea rcx, [rbx - 4]
	cmp rcx, 9
	ja .L3de28
	lea rdx, [rip + jpt_3CEF2]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	mov rax, qword ptr [rbp - 56]
	cmp dword ptr [rax], 1701869908
	jne .L3de28
	mov edx, 3
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 120]
	call xml_parse_unsigned
	mov rcx, qword ptr [rbp - 120]
	test rcx, rcx
	setne dl
	test al, dl
	je .L3e55b
	mov byte ptr [r15 + 62], cl
	jmp .L3e5d6
.L3cf34:
	cmp ecx, 2
	jl .L3e5fa
	mov rdx, qword ptr [rbp - 128]
	add edx, 3
	cmp dword ptr [rbp - 104], edx
	jne .L3e5fa
	mov rdx, qword ptr [rbp - 104]
	add edx, -2
	mov rcx, rdx
	mov rdx, qword ptr [rbp + 8*rdx - 912]
	cmp rdx, 10
	je .L3e119
	cmp rdx, 13
	je .L3dfec
	cmp rdx, 16
	jne .L3e5fa
	mov dword ptr [rbp - 88], eax
	mov rax, qword ptr [rbp + 8*rcx - 784]
	vmovdqa xmm0, xmmword ptr [rip + maps_block_ab6760]
	vpxor xmm0, xmm0, xmmword ptr [rdi + rax]
	vptest xmm0, xmm0
	jne .L3e5fa
	mov al, 1
	mov dword ptr [rbp - 104], eax
	jmp .L3e157
.L3cfaa:
	mov r11b, 1
.L3cfad:
	cmp dword ptr [rbp - 112], 0
	mov dword ptr [rbp - 196], r11d
	js .L3d06c
	mov rcx, qword ptr [rbp - 128]
	inc ecx
	cmp r10d, ecx
	setne dl
	xor al, 1
	or al, dl
	jne .L3cffb
	mov r8, qword ptr [rbp - 88]
	movabs rdx, 7308612546338255937
	mov rax, qword ptr [rdi + r8]
	xor rax, rdx
	movzx edx, word ptr [rdi + r8 + 8]
	xor rdx, 29806
	or rdx, rax
	je .L3d9e7
.L3cffb:
	cmp r10d, ecx
	setne al
	cmp rbx, 17
	setne cl
	or cl, al
	jne .L3d803
	mov rcx, qword ptr [rbp - 88]
	vmovdqa xmm1, xmmword ptr [rip + maps_block_ab74b0]
	movzx eax, byte ptr [rdi + rcx + 16]
	vpxor xmm1, xmm1, xmmword ptr [rdi + rcx]
	vmovd xmm0, eax
	vpxor xmm0, xmm0, xmmword ptr [rip + maps_block_ab9360]
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	jne .L3d06c
	mov eax, dword ptr [rbp - 112]
	mov r15d, 3
	lea rax, [rax + 2*rax]
	mov rcx, rax
	shl rax, 5
	shl rcx, 4
	mov word ptr [rax + r13 + 58], r9w
	mov word ptr [rax + r13 + 60], 0
	inc byte ptr [rcx + rsi + 27]
	mov byte ptr [rcx + rsi + 29], 1
.L3d06c:
	mov rbx, qword ptr [rbp - 64]
.L3d070:
	mov rax, qword ptr [rbp - 120]
	mov rsi, rbx
	lea rdx, [rbp - 240]
	lea rcx, [rbp - 176]
	lea r8, [rbp - 296]
	lea r9, [rbp - 576]
	mov qword ptr [rbp - 240], r12
	mov qword ptr [rbp - 288], rax
	lea rax, [rbp - 200]
	mov qword ptr [rsp], rax
	vzeroupper
	call xml_next_attribute
	test eax, eax
	jle .L3d6b4
	movsxd rax, dword ptr [rbp - 112]
	lea rdx, [rip + spooner_current_record]
	lea ecx, [r15 - 4]
	mov qword ptr [rbp - 248], 0
	mov dword ptr [rbp - 192], 0
	mov qword ptr [rbp - 88], 0
	lea r12, [rax + 2*rax]
	mov rax, r12
	shl r12, 4
	shl rax, 5
	add r12, rdx
	add rax, r13
	test ecx, 4294967293
	mov qword ptr [rbp - 304], rax
	sete byte ptr [rbp - 56]
	jmp .L3d16e
.L3d110:
	mov rax, qword ptr [r12 + 40]
	test rax, rax
	cmove rax, rdx
	mov qword ptr [r12 + 40], rax
.L3d121:
	mov rbx, qword ptr [rbp - 64]
.L3d125:
	lea rax, [rbp - 200]
	mov rsi, rbx
	lea rdx, [rbp - 240]
	lea rcx, [rbp - 176]
	lea r8, [rbp - 296]
	lea r9, [rbp - 576]
	mov qword ptr [rsp], rax
	call xml_next_attribute
	movzx edi, byte ptr [rbp - 168]
	mov rsi, qword ptr [rbp - 80]
	lea r9, [rip + aIsNotClosed]
	test eax, eax
	jle .L3d69d
.L3d16e:
	mov rax, qword ptr [rbp - 296]
	cmp r15d, 1
	mov rdi, qword ptr [rbp - 48]
	sete cl
	cmp rax, 4
	sete dl
	and dl, cl
	cmp dl, 1
	jne .L3d284
	mov rcx, qword ptr [rbp - 176]
	cmp dword ptr [rdi + rcx], 1701667182
	je .L3d345
.L3d1a6:
	cmp rax, 4
	sete cl
	and cl, byte ptr [rbp - 56]
	cmp cl, 1
	jne .L3d1c9
	mov rcx, qword ptr [rbp - 176]
	cmp dword ptr [rdi + rcx], 1752392040
	je .L3d4c4
.L3d1c9:
	cmp rax, 4
	mov esi, 1953390953
	sete cl
	cmp r15d, 5
	sete dl
	and dl, cl
	cmp dl, 1
	mov edx, 1769103734
	jne .L3d361
	mov rax, qword ptr [rbp - 176]
	cmp dword ptr [rdi + rax], 1702060386
	jne .L3d125
	mov rcx, qword ptr [rip + __error_ptr]
	lea rbx, [rbp - 577]
	.byte 0x66,0x90
.L3d210:
	movzx eax, byte ptr [rbx + 1]
	inc rbx
	cmp al, 32
	je .L3d210
	add al, -48
	lea rdx, [rip + aBadOutfitBase]
	cmp al, 9
	ja .L3d110
	call rcx
	mov dword ptr [rax], 0
	mov edx, 10
	cmp byte ptr [rbx], 48
	jne .L3d24e
	movzx eax, byte ptr [rbx + 1]
	mov ecx, 16
	and al, -33
	cmp al, 88
	cmove edx, ecx
.L3d24e:
	mov rdi, rbx
	lea rsi, [rbp - 1216]
	call qword ptr [rip + strtoull_ptr]
	mov rbx, rax
	mov rax, qword ptr [rbp - 1216]
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [rip + aBadOutfitBase]
.L3d273:
	movzx ecx, byte ptr [rax]
	cmp ecx, 32
	jne .L3d55f
	inc rax
	jmp .L3d273
.L3d284:
	cmp r15d, 1
	sete cl
	cmp rax, 6
	sete dl
	and dl, cl
	cmp dl, 1
	jne .L3d2c8
	mov rax, qword ptr [rbp - 176]
	mov edx, 1752462689
	mov ecx, dword ptr [rdi + rax]
	movzx eax, word ptr [rdi + rax + 4]
	xor ecx, edx
	xor eax, 29295
	or eax, ecx
	jne .L3d125
	mov rdi, qword ptr [rbp - 256]
	jmp .L3d34c
.L3d2c8:
	cmp r15d, 2
	sete cl
	cmp rax, 10
	sete dl
	and dl, cl
	cmp dl, 1
	jne .L3d415
	mov rax, qword ptr [rbp - 176]
	movabs rdx, 7521962955433407337
	mov rcx, qword ptr [rdi + rax]
	movzx eax, word ptr [rdi + rax + 8]
	xor rcx, rdx
	xor rax, 25701
	or rax, rcx
	jne .L3d125
	lea rdi, [rbp - 576]
	lea rsi, [rip + aTrue]
	.byte 0x67,0xe8,0xdf,0x66,0x03,0x00
	test eax, eax
	je .L3d5b5
	cmp byte ptr [rbp - 576], 49
	jne .L3d5f4
	cmp byte ptr [rbp - 575], 0
	sete bl
	jmp .L3d5f6
.L3d345:
	mov rdi, qword ptr [rbp - 184]
.L3d34c:
	lea rsi, [rbp - 576]
	call sanitize_display_name
.L3d358:
	mov rdi, qword ptr [rbp - 48]
	jmp .L3d125
.L3d361:
	cmp r15d, 6
	sete cl
	cmp rax, 7
	sete al
	and al, cl
	cmp al, 1
	jne .L3d125
	mov rax, qword ptr [rbp - 176]
	mov ecx, dword ptr [rdi + rax]
	mov eax, dword ptr [rdi + rax + 3]
	xor ecx, edx
	xor eax, esi
	or eax, ecx
	jne .L3d125
	mov rcx, qword ptr [rip + __error_ptr]
	lea rbx, [rbp - 577]
.L3d3a1:
	movzx eax, byte ptr [rbx + 1]
	inc rbx
	cmp al, 32
	je .L3d3a1
	add al, -48
	lea rdx, [rip + aBadItemVariant]
	cmp al, 9
	ja .L3d110
	call rcx
	mov dword ptr [rax], 0
	mov edx, 10
	cmp byte ptr [rbx], 48
	jne .L3d3df
	movzx eax, byte ptr [rbx + 1]
	mov ecx, 16
	and al, -33
	cmp al, 88
	cmove edx, ecx
.L3d3df:
	mov rdi, rbx
	lea rsi, [rbp - 1216]
	call qword ptr [rip + strtoull_ptr]
	mov rbx, rax
	mov rax, qword ptr [rbp - 1216]
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [rip + aBadItemVariant]
.L3d404:
	movzx ecx, byte ptr [rax]
	cmp ecx, 32
	jne .L3d5b9
	inc rax
	jmp .L3d404
.L3d415:
	cmp rax, 4
	sete cl
	cmp r15d, 3
	sete dl
	and dl, cl
	cmp dl, 1
	jne .L3d1a6
	mov rcx, qword ptr [rbp - 176]
	cmp dword ptr [rdi + rcx], 1852794222
	jne .L3d1a6
	mov rcx, qword ptr [rip + __error_ptr]
	lea rbx, [rbp - 577]
.L3d450:
	movzx eax, byte ptr [rbx + 1]
	inc rbx
	cmp al, 32
	je .L3d450
	add al, -48
	lea rdx, [rip + aBadNeon]
	cmp al, 9
	ja .L3d110
	call rcx
	mov dword ptr [rax], 0
	mov edx, 10
	cmp byte ptr [rbx], 48
	jne .L3d48e
	movzx eax, byte ptr [rbx + 1]
	mov ecx, 16
	and al, -33
	cmp al, 88
	cmove edx, ecx
.L3d48e:
	mov rdi, rbx
	lea rsi, [rbp - 1216]
	call qword ptr [rip + strtoull_ptr]
	mov rbx, rax
	mov rax, qword ptr [rbp - 1216]
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [rip + aBadNeon]
.L3d4b3:
	movzx ecx, byte ptr [rax]
	cmp ecx, 32
	jne .L3d658
	inc rax
	jmp .L3d4b3
.L3d4c4:
	lea rbx, [rbp - 577]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L3d4d0:
	movzx eax, byte ptr [rbx + 1]
	inc rbx
	cmp al, 32
	je .L3d4d0
	add al, -48
	cmp al, 9
	ja .L3d535
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], 0
	mov edx, 10
	cmp byte ptr [rbx], 48
	jne .L3d507
	movzx eax, byte ptr [rbx + 1]
	mov ecx, 16
	and al, -33
	cmp al, 88
	cmove edx, ecx
.L3d507:
	mov rdi, rbx
	lea rsi, [rbp - 1216]
	call qword ptr [rip + strtoull_ptr]
	mov rbx, rax
	mov rax, qword ptr [rbp - 1216]
	mov rdx, qword ptr [rip + __error_ptr]
.L3d528:
	movzx ecx, byte ptr [rax]
	cmp ecx, 32
	jne .L3d539
	inc rax
	jmp .L3d528
.L3d535:
	xor eax, eax
	jmp .L3d59d
.L3d539:
	test ecx, ecx
	jne .L3d597
	call rdx
	cmp dword ptr [rax], 0
	mov rax, rbx
	mov rdx, qword ptr [rbp - 88]
	sete cl
	shr rax, 32
	sete al
	and al, cl
	cmovne rdx, rbx
	mov qword ptr [rbp - 88], rdx
	jmp .L3d599
.L3d55f:
	test ecx, ecx
	jne .L3d110
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [rip + aBadOutfitBase]
	jne .L3d110
	mov rax, rbx
	shr rax, 32
	jne .L3d110
	mov qword ptr [rbp - 88], rbx
	jmp .L3d121
.L3d597:
	xor eax, eax
.L3d599:
	mov rdi, qword ptr [rbp - 48]
.L3d59d:
	cmp qword ptr [rbp - 88], 0
	setne cl
	and cl, al
	movzx eax, cl
	mov dword ptr [rbp - 192], eax
	jmp .L3d121
.L3d5b5:
	mov bl, 1
	jmp .L3d5f6
.L3d5b9:
	test ecx, ecx
	jne .L3d110
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [rip + aBadItemVariant]
	jne .L3d110
	mov rax, rbx
	shr rax, 32
	jne .L3d110
	mov qword ptr [rbp - 248], rbx
	jmp .L3d121
.L3d5f4:
	xor ebx, ebx
.L3d5f6:
	lea rax, [rip + strcasecmp]
	lea rdi, [rbp - 576]
	lea rsi, [rip + aFalse]
	call rax
	test eax, eax
	je .L3d629
	movzx eax, byte ptr [rbp - 576]
	xor al, 48
	or al, byte ptr [rbp - 575]
	sete al
	or al, bl
	cmp al, 1
	jne .L3d630
.L3d629:
	mov byte ptr [r12 + 21], bl
	jmp .L3d64f
.L3d630:
	mov rax, qword ptr [r12 + 40]
	lea rcx, [rip + aBadIsattached]
	test rax, rax
	cmove rax, rcx
	mov qword ptr [r12 + 40], rax
	xor eax, eax
	mov byte ptr [r12 + 21], al
.L3d64f:
	mov rbx, qword ptr [rbp - 64]
	jmp .L3d358
.L3d658:
	test ecx, ecx
	jne .L3d110
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [rip + aBadNeon]
	jne .L3d110
	cmp rbx, 256
	jae .L3d110
	mov rax, qword ptr [rbp - 304]
	mov qword ptr [rbp - 288], rbx
	mov byte ptr [rax + 65], bl
	jmp .L3d121
.L3d69d:
	cmp dword ptr [rbp - 192], 0
	mov byte ptr [rbp - 168], dil
	mov rdi, qword ptr [rbp - 48]
	sete cl
	jmp .L3d6d8
.L3d6b4:
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 80]
	mov cl, 1
	mov qword ptr [rbp - 88], 0
	mov qword ptr [rbp - 248], 0
	lea r9, [rip + aIsNotClosed]
.L3d6d8:
	mov rdx, qword ptr [rbp - 288]
	mov r12d, dword ptr [rbp - 112]
	mov r10, qword ptr [rip + __error_ptr]
	lea r8, [rip + aBadOutfitBase]
	lea r11, [rip + aBadItemVariant]
	mov qword ptr [rbp - 120], rdx
	mov rdx, qword ptr [rbp - 136]
	test eax, eax
	js .L40262
	cmp r15d, 4
	jne .L3d752
	cmp r12d, 72
	je .L3e3d8
	movsxd rax, r12d
	lea r15, [rip + spooner_current_record]
	lea rdx, [rax + 2*rax]
	mov rax, rdx
	shl rax, 4
	add rax, r15
	mov r15d, dword ptr [rbp - 152]
	test cl, cl
	je .L3d89d
	mov rcx, qword ptr [rax + 40]
	lea rdx, [rip + aAPartHasNoVali]
	jmp .L3d8c3
.L3d752:
	cmp r15d, 5
	jne .L3d7a5
	cmp r12d, 72
	je .L3d7a5
	movsxd rax, r12d
	lea r15, [rip + spooner_current_record]
	lea rax, [rax + 2*rax]
	mov rdx, rax
	shl rdx, 4
	cmp byte ptr [rdx + r15 + 28], 2
	lea rcx, [r15 + rdx]
	jb .L3d8da
	mov rax, qword ptr [rcx + 40]
	lea rdx, [rip + aTwoOutfitsInOn]
	test rax, rax
	cmove rax, rdx
	mov rdx, qword ptr [rbp - 136]
	mov qword ptr [rcx + 40], rax
	jmp .L3e3d8
.L3d7a5:
	cmp r15d, 6
	jne .L3e3d8
	mov r15d, dword ptr [rbp - 152]
	cmp r12d, 72
	je .L3e3df
	movsxd rax, r12d
	lea rax, [rax + 2*rax]
	mov rdx, rax
	shl rdx, 5
	movzx esi, word ptr [rdx + r13 + 60]
	test si, si
	je .L3dfc1
	shl rax, 4
	lea r12, [rip + spooner_current_record]
	add rax, r12
	test cl, cl
	je .L3db34
	mov rcx, qword ptr [rax + 40]
	lea rdx, [rip + aAnItemHasNoVal]
	jmp .L3dfb6
.L3d803:
	mov r8, qword ptr [rbp - 128]
	lea ecx, [r8 + 2]
	cmp r10d, ecx
	setne dl
	cmp rbx, 4
	setne sil
	sete al
	or sil, dl
	jne .L3d916
	mov rax, qword ptr [rbp - 88]
	cmp dword ptr [rdi + rax], 1953653072
	sete al
	test r10d, r10d
	setg cl
	and cl, al
	mov al, 1
	cmp cl, 1
	jne .L3da65
	lea ecx, [r10 - 1]
	mov rbx, qword ptr [rbp - 64]
	cmp qword ptr [rbp + 8*rcx - 912], 17
	jne .L3da69
	mov rcx, qword ptr [rbp + 8*rcx - 784]
	vmovdqa xmm1, xmmword ptr [rip + maps_block_ab74b0]
	movzx edx, byte ptr [rdi + rcx + 16]
	vpxor xmm1, xmm1, xmmword ptr [rdi + rcx]
	vmovd xmm0, edx
	vpxor xmm0, xmm0, xmmword ptr [rip + maps_block_ab9360]
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	jne .L3da69
	mov r15d, 4
	jmp .L3d070
.L3d89d:
	cmp byte ptr [rax + 27], 1
	ja .L3d8b8
	shl rdx, 5
	movzx ecx, word ptr [rdx + r13 + 60]
	cmp cx, 250
	jb .L3dcbd
.L3d8b8:
	mov rcx, qword ptr [rax + 40]
	lea rdx, [rip + aTooManyParts25]
.L3d8c3:
	test rcx, rcx
	cmove rcx, rdx
	mov rdx, qword ptr [rbp - 136]
	mov qword ptr [rax + 40], rcx
	jmp .L3e3df
.L3d8da:
	mov rdx, qword ptr [rbp - 144]
	mov r15d, dword ptr [rbp - 152]
	cmp edx, 2048
	jb .L3da33
	mov rax, qword ptr [rcx + 40]
	lea rdx, [rip + aTooManyPartsIt]
	test rax, rax
	cmove rax, rdx
	mov rdx, qword ptr [rbp - 136]
	mov qword ptr [rcx + 40], rax
	jmp .L3e3df
.L3d916:
	cmp r10d, ecx
	setne cl
	cmp rbx, 6
	mov rbx, qword ptr [rbp - 64]
	setne dl
	or dl, cl
	jne .L3da69
	mov rdx, qword ptr [rbp - 88]
	mov ecx, 1718908239
	mov eax, dword ptr [rdi + rdx]
	xor eax, ecx
	movzx ecx, word ptr [rdi + rdx + 4]
	xor ecx, 29801
	or ecx, eax
	sete al
	test r10d, r10d
	setg cl
	and cl, al
	cmp cl, 1
	jne .L3d070
	lea eax, [r10 - 1]
	cmp qword ptr [rbp + 8*rax - 912], 13
	jne .L3d070
	mov rax, qword ptr [rbp + 8*rax - 784]
	movabs rdx, 7309464731988026704
	movabs rsi, 8315168235865862255
	mov rcx, qword ptr [rdi + rax]
	mov rax, qword ptr [rdi + rax + 5]
	xor rcx, rdx
	xor rax, rsi
	or rax, rcx
	jne .L3d070
	mov eax, dword ptr [rbp - 112]
	lea rdx, [rip + spooner_current_record]
	mov r15d, 5
	lea rax, [rax + 2*rax]
	mov rcx, rax
	shl rax, 5
	shl rcx, 4
	inc byte ptr [rcx + rdx + 28]
	mov byte ptr [rcx + rdx + 29], 2
	mov rcx, qword ptr [rbp - 144]
	mov word ptr [rax + r13 + 58], cx
	mov word ptr [rax + r13 + 60], 0
	jmp .L3d070
.L3d9e7:
	mov eax, dword ptr [rbp - 112]
	mov rbx, qword ptr [rbp - 64]
	mov r15d, 2
	lea rax, [rax + 2*rax]
	shl rax, 4
	mov byte ptr [rax + rsi + 21], 0
	movzx ecx, byte ptr [rax + rsi + 22]
	inc cl
	mov byte ptr [rax + rsi + 22], cl
	cmp cl, 2
	jb .L3d070
	add rax, rsi
	lea rdx, [rip + aMultipleAttach]
	mov rcx, qword ptr [rax + 40]
	test rcx, rcx
	cmove rcx, rdx
	mov qword ptr [rax + 40], rcx
	jmp .L3d070
.L3da33:
	mov r12, qword ptr [rbp - 88]
	mov ecx, edx
	inc edx
	shl rax, 5
	mov qword ptr [rbp - 144], rdx
	lea rdx, [rip + spooner_parsed_ids]
	mov word ptr [rax + r13 + 60], 1
	mov dword ptr [rdx + 4*rcx], r12d
	mov rdx, qword ptr [rbp - 136]
	jmp .L3e3df
.L3da65:
	mov rbx, qword ptr [rbp - 64]
.L3da69:
	lea ecx, [r8 + 3]
	cmp r10d, ecx
	setne cl
	xor al, 1
	or al, cl
	mov rax, qword ptr [rbp - 88]
	jne .L3d070
	cmp dword ptr [rdi + rax], 1835365449
	sete al
	test r10d, r10d
	setg cl
	and cl, al
	cmp cl, 1
	jne .L3d070
	lea eax, [r10 - 1]
	cmp qword ptr [rbp + 8*rax - 912], 6
	jne .L3d070
	mov rax, qword ptr [rbp + 8*rax - 784]
	mov edx, 1718908239
	mov ecx, dword ptr [rdi + rax]
	movzx eax, word ptr [rdi + rax + 4]
	xor ecx, edx
	xor eax, 29801
	or eax, ecx
	jne .L3d070
	mov rax, qword ptr [rbp - 192]
	cmp qword ptr [rbp + 8*rax - 928], 13
	jne .L3e696
	mov rax, qword ptr [rbp - 192]
	mov rdi, qword ptr [rbp - 48]
	movabs rdx, 7309464731988026704
	movabs rsi, 8315168235865862255
	add rax, -2
	mov rax, qword ptr [rbp + 8*rax - 784]
	mov rcx, qword ptr [rdi + rax]
	mov rax, qword ptr [rdi + rax + 5]
	xor rcx, rdx
	xor rax, rsi
	or rax, rcx
	mov eax, 6
	cmove r15d, eax
	jmp .L3d06c
.L3db34:
	cmp si, 510
	ja .L3dfab
	cmp byte ptr [rax + 28], 2
	jae .L3dfab
	mov rcx, qword ptr [rbp - 144]
	add ecx, 4294965249
	cmp ecx, 4294965246
	ja .L3e389
	mov rcx, qword ptr [rax + 40]
	lea rdx, [rip + aTooManyPartsIt]
	test rcx, rcx
	cmove rcx, rdx
	mov qword ptr [rax + 40], rcx
	jmp .L3e3c6
.L3db7d:
	cmp dword ptr [rbp - 104], 2
	jl .L3dbde
	mov rcx, qword ptr [rbp - 128]
	add ecx, 3
	cmp dword ptr [rbp - 104], ecx
	jne .L3dbde
	mov rcx, qword ptr [rbp - 104]
	add ecx, -2
	cmp qword ptr [rbp + 8*rcx - 912], 13
	jne .L3dbde
	mov rcx, qword ptr [rbp + 8*rcx - 784]
	movabs r9, 7309464731988026704
	mov al, 1
	mov rdx, qword ptr [rdi + rcx]
	mov rcx, qword ptr [rdi + rcx + 5]
	xor rdx, r9
	movabs r9, 8315168235865862255
	xor rcx, r9
	lea r9, [rip + aIsNotClosed]
	or rcx, rdx
	je .L3cebc
.L3dbde:
	shl r15, 4
	lea rdx, [rip + spooner_current_record]
	lea rcx, [rip + aRelationshipMu]
	jmp .L3dc66
.L3dbf2:
	vmovdqa xmm0, xmmword ptr [rip + maps_block_ab8380]
	mov rcx, qword ptr [rbp - 104]
	mov rdi, qword ptr [rbp - 48]
	lea r11, [rip + aBadItemVariant]
	cmp ecx, 2
	jl .L3dc54
	mov rax, qword ptr [rbp - 128]
	add eax, 3
	cmp ecx, eax
	jne .L3dc54
	lea eax, [rcx - 2]
	cmp qword ptr [rbp + 8*rax - 912], 10
	jne .L3dc54
	mov rax, qword ptr [rbp + 8*rax - 784]
	movabs rdx, 7308612546338255937
	mov rcx, qword ptr [rdi + rax]
	movzx eax, word ptr [rdi + rax + 8]
	xor rcx, rdx
	xor rax, 29806
	or rax, rcx
	je .L3e688
.L3dc54:
	shl r15, 4
	lea rdx, [rip + spooner_current_record]
	lea rcx, [rip + aAttachedtotrai]
.L3dc66:
	mov rax, qword ptr [r15 + rdx + 40]
	test rax, rax
	cmove rax, rcx
	mov qword ptr [r15 + rdx + 40], rax
	jmp .L3e5fa
.L3dc7c:
	mov rax, qword ptr [rbp - 128]
	shl r15, 4
	lea rcx, [rip + spooner_current_record]
	add r15, rcx
	add eax, 2
	cmp dword ptr [rbp - 104], eax
	jne .L3dfd1
	movzx eax, byte ptr [r15 + 23]
	inc al
	mov byte ptr [r15 + 23], al
	cmp al, 2
	jb .L3e44e
	mov rax, qword ptr [r15 + 40]
	lea rcx, [rip + aMultipleTowedb]
	jmp .L3e57a
.L3dcbd:
	cmp dword ptr [rbp - 144], 2048
	jb .L3e20b
	mov rcx, qword ptr [rax + 40]
	lea rdx, [rip + aTooManyPartsIn]
	jmp .L3d8c3
	mov rax, qword ptr [rbp - 56]
	movabs rdx, 8314006017497395021
	mov rcx, qword ptr [rax]
	xor rcx, rdx
	movzx edx, byte ptr [rax + 8]
	xor rdx, 104
	or rdx, rcx
	je .L3e2d6
	mov rcx, qword ptr [rax]
	movabs rdx, 8021032318471729734
	xor rcx, rdx
	movzx edx, byte ptr [rax + 8]
	xor rdx, 115
	or rdx, rcx
	je .L3e4e9
	mov rcx, qword ptr [rax]
	movabs rdx, 7809920648223290185
	xor rcx, rdx
	movzx edx, byte ptr [rax + 8]
	xor rdx, 101
	or rdx, rcx
	jne .L3de28
	add r15, 63
	lea rdi, [rbp - 576]
	mov edx, 4
	mov ecx, 1
	mov rsi, r15
	call xml_parse_flag
	mov r10, qword ptr [rip + __error_ptr]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 48]
	lea r9, [rip + aIsNotClosed]
	lea r8, [rip + aBadOutfitBase]
	lea r11, [rip + aBadItemVariant]
	test eax, eax
	jne .L3e5fa
	mov rbx, qword ptr [rbp - 96]
	lea rdx, [rip + spooner_current_record]
	lea rcx, [rip + aBadIsvisible]
	jmp .L3e541
	mov rax, qword ptr [rbp - 56]
	movabs rcx, 7308604759679918408
	cmp qword ptr [rax], rcx
	jne .L3de28
	add r15, 72
	lea rsi, [rbp - 576]
	mov rdi, r15
	call copy_safe_short_name
	mov r10, qword ptr [rip + __error_ptr]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 48]
	lea r9, [rip + aIsNotClosed]
	lea r8, [rip + aBadOutfitBase]
	lea r11, [rip + aBadItemVariant]
	jmp .L3e5fa
	mov rax, qword ptr [rbp - 56]
	movabs rdx, 5218653173768089161
	movabs r9, 7308326720556788833
	mov rcx, qword ptr [rax]
	mov rax, qword ptr [rax + 5]
	xor rax, r9
	xor rcx, rdx
	lea r9, [rip + aIsNotClosed]
	or rax, rcx
	je .L3e301
.L3de28:
	cmp byte ptr [rbp - 88], 0
	je .L3de55
	mov rax, qword ptr [rbp - 56]
	movabs rdx, 7164780014570402633
	mov rcx, qword ptr [rax]
	xor rcx, rdx
	mov edx, dword ptr [rax + 8]
	xor rdx, 1701601897
	or rdx, rcx
	je .L3e1ae
.L3de55:
	cmp rbx, 5
	je .L3ded1
	cmp rbx, 16
	jne .L3deed
	mov rax, qword ptr [rbp - 56]
	vpxor xmm0, xmm0, xmmword ptr [rax]
	vptest xmm0, xmm0
	jne .L3deed
	add r15, 63
	lea rdi, [rbp - 576]
	mov edx, 2
	xor ecx, ecx
	mov rsi, r15
	call xml_parse_flag
	mov r10, qword ptr [rip + __error_ptr]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 48]
	lea r9, [rip + aIsNotClosed]
	lea r8, [rip + aBadOutfitBase]
	lea r11, [rip + aBadItemVariant]
	test eax, eax
	jne .L3e5fa
	mov rbx, qword ptr [rbp - 96]
	lea rdx, [rip + spooner_current_record]
	lea rcx, [rip + aBadIscollision]
	jmp .L3e541
.L3ded1:
	mov rax, qword ptr [rbp - 56]
	mov edx, 1818321747
	mov ecx, dword ptr [rax]
	movzx eax, byte ptr [rax + 4]
	xor ecx, edx
	xor eax, 101
	or eax, ecx
	je .L3e483
.L3deed:
	cmp byte ptr [rbp - 88], 0
	je .L3df1a
	mov rdx, qword ptr [rbp - 56]
	movabs rcx, 5510563615052230735
	mov rax, qword ptr [rdx]
	xor rax, rcx
	mov ecx, dword ptr [rdx + 8]
	xor rcx, 1818588773
	or rcx, rax
	je .L3e339
.L3df1a:
	cmp rbx, 11
	je .L3e245
	cmp rbx, 15
	jne .L3e5fa
	cmp dword ptr [rbp - 68], 5
	jne .L3e5fa
	mov rdx, qword ptr [rbp - 56]
	movabs rcx, 7947008797625642064
	mov rax, qword ptr [rdx]
	mov rbx, qword ptr [rdx + 7]
	movabs rdx, 7308324500362851950
	xor rax, rcx
	xor rbx, rdx
	or rbx, rax
	jne .L3e5fa
	cmp dword ptr [rbp - 112], 0
	jne .L3e5fa
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 1216]
	mov edx, 1
	xor ecx, ecx
	mov byte ptr [rbp - 1216], 0
	call xml_parse_flag
	test eax, eax
	je .L3e5d6
	movzx eax, byte ptr [rbp - 1216]
	mov dword ptr [rip + maps_int_38731a4], eax
	jmp .L3e5d6
.L3dfab:
	mov rcx, qword ptr [rax + 40]
	lea rdx, [rip + aTooManyItems25]
.L3dfb6:
	test rcx, rcx
	cmove rcx, rdx
	mov qword ptr [rax + 40], rcx
.L3dfc1:
	mov rdx, qword ptr [rbp - 136]
	mov rsi, qword ptr [rbp - 80]
	jmp .L3e3df
.L3dfd1:
	mov rax, qword ptr [r15 + 40]
	lea rcx, [rip + aTowedbyMustBeO]
	test rax, rax
	cmove rax, rcx
	mov qword ptr [r15 + 40], rax
	jmp .L3e5f3
.L3dfec:
	mov rdx, qword ptr [rbp + 8*rcx - 784]
	movabs r9, 7309464731988026704
	movabs rcx, 8315168235865862255
	mov rsi, qword ptr [rdi + rdx]
	mov rdx, qword ptr [rdi + rdx + 5]
	xor rsi, r9
	xor rdx, rcx
	lea r9, [rip + aIsNotClosed]
	or rdx, rsi
	mov rsi, qword ptr [rbp - 80]
	jne .L3e5fa
	mov byte ptr [rbp - 656], 0
	test al, al
	jne .L3e065
	mov rax, qword ptr [rbp - 56]
	vmovdqa xmm1, xmmword ptr [rip + maps_block_ab76a0]
	movzx ecx, byte ptr [rax + 16]
	vpxor xmm1, xmm1, xmmword ptr [rax]
	vmovd xmm0, ecx
	vpxor xmm0, xmm0, xmmword ptr [rip + maps_block_ab8370]
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	je .L3e8f9
.L3e065:
	cmp byte ptr [rbp - 88], 0
	je .L3e092
	mov rdx, qword ptr [rbp - 56]
	movabs rcx, 7957695015158572370
	mov rax, qword ptr [rdx]
	xor rax, rcx
	mov ecx, dword ptr [rdx + 8]
	xor rcx, 1885956211
	or rcx, rax
	je .L3ea7d
.L3e092:
	cmp rbx, 8
	je .L3e9f0
	cmp rbx, 9
	je .L3e946
	cmp rbx, 10
	jne .L3e5d6
	mov rdx, qword ptr [rbp - 56]
	movabs rcx, 7598807603940519489
	mov rax, qword ptr [rdx]
	xor rax, rcx
	movzx ecx, word ptr [rdx + 8]
	xor rcx, 25974
	or rcx, rax
	jne .L3e5d6
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 656]
	mov edx, 1
	xor ecx, ecx
	call xml_parse_flag
	test eax, eax
	je .L3ecd4
	mov rdx, qword ptr [rbp - 96]
	movzx eax, byte ptr [rbp - 656]
	lea rcx, [rip + spooner_current_record]
	shl rdx, 4
	mov byte ptr [rdx + rcx + 30], al
	jmp .L3e5d6
.L3e119:
	mov dword ptr [rbp - 88], eax
	mov rax, qword ptr [rbp + 8*rcx - 784]
	movabs r9, 7308612546338255937
	mov rdx, qword ptr [rdi + rax]
	movzx eax, word ptr [rdi + rax + 8]
	xor rdx, r9
	xor rax, 29806
	lea r9, [rip + aIsNotClosed]
	or rax, rdx
	jne .L3e5fa
	mov dword ptr [rbp - 104], 0
.L3e157:
	lea rax, [rbx - 1]
	cmp rax, 4
	ja .L3e7db
	lea rdx, [rip + jpt_3E173]
	movsxd rax, dword ptr [rdx + 4*rax]
	add rax, rdx
	jmp rax
	mov rax, qword ptr [rbp - 56]
	mov ebx, 2
	cmp byte ptr [rax], 90
	je .L3ead1
	mov rax, qword ptr [rbp - 56]
	xor ebx, ebx
	mov ecx, 1
	movzx eax, byte ptr [rax]
	cmp al, 88
	setne bl
	neg ebx
	cmp al, 89
	cmove ebx, ecx
	test ebx, ebx
	jns .L3ead1
	jmp .L3e880
.L3e1ae:
	add r15, 63
	lea rdi, [rbp - 576]
	mov edx, 8
	xor ecx, ecx
	mov rsi, r15
	call xml_parse_flag
	mov r10, qword ptr [rip + __error_ptr]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 48]
	lea r9, [rip + aIsNotClosed]
	lea r8, [rip + aBadOutfitBase]
	lea r11, [rip + aBadItemVariant]
	test eax, eax
	jne .L3e5fa
	mov rbx, qword ptr [rbp - 96]
	lea rdx, [rip + spooner_current_record]
	lea rcx, [rip + aBadIsinvincibl]
	jmp .L3e541
.L3e20b:
	mov rsi, qword ptr [rbp - 144]
	mov r12, qword ptr [rbp - 88]
	add rdx, r13
	inc ecx
	mov word ptr [rdx + 60], cx
	mov rdx, qword ptr [rbp - 136]
	mov eax, esi
	inc esi
	mov qword ptr [rbp - 144], rsi
	lea rsi, [rip + spooner_parsed_ids]
	mov dword ptr [rsi + 4*rax], r12d
	mov rsi, qword ptr [rbp - 80]
	jmp .L3e3df
.L3e245:
	cmp dword ptr [rbp - 68], 5
	jne .L3e5fa
	mov rdx, qword ptr [rbp - 56]
	movabs rcx, 7800641809736100944
	mov rax, qword ptr [rdx]
	mov rbx, qword ptr [rdx + 3]
	movabs rdx, 7018983629513713017
	xor rax, rcx
	xor rbx, rdx
	or rbx, rax
	jne .L3e5fa
	cmp dword ptr [rbp - 112], 0
	jne .L3e5fa
	mov edx, 100
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 120]
	call xml_parse_unsigned
	mov r10, qword ptr [rip + __error_ptr]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 48]
	lea r9, [rip + aIsNotClosed]
	lea r8, [rip + aBadOutfitBase]
	lea r11, [rip + aBadItemVariant]
	test eax, eax
	je .L3e5fa
	mov eax, dword ptr [rbp - 120]
	mov dword ptr [rip + maps_int_38731ac], eax
	jmp .L3e5fa
.L3e2d6:
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 120]
	mov rdx, -1
	call xml_parse_unsigned
	test eax, eax
	je .L3e59b
	mov rax, qword ptr [rbp - 120]
	mov qword ptr [r15], rax
	jmp .L3e5d6
.L3e301:
	mov edx, 4294967295
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 120]
	call xml_parse_unsigned
	test eax, eax
	je .L3e5af
	mov rcx, qword ptr [rbp - 96]
	mov eax, dword ptr [rbp - 120]
	lea r11, [rip + spooner_current_record]
	shl rcx, 4
	mov dword ptr [rcx + r11], eax
	jmp .L3e5d6
.L3e339:
	mov edx, 255
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 120]
	call xml_parse_unsigned
	mov r10, qword ptr [rip + __error_ptr]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 48]
	lea r9, [rip + aIsNotClosed]
	lea r8, [rip + aBadOutfitBase]
	lea r11, [rip + aBadItemVariant]
	test eax, eax
	je .L3e5fa
	movzx eax, byte ptr [rbp - 120]
	not al
	mov byte ptr [r15 + 69], al
	jmp .L3e5fa
.L3e389:
	mov r15, qword ptr [rbp - 144]
	mov r12, qword ptr [rbp - 88]
	lea r8, [rip + spooner_parsed_ids]
	add rdx, r13
	add esi, 2
	mov word ptr [rdx + 60], si
	mov ecx, r15d
	lea eax, [r15 + 1]
	add r15d, 2
	mov dword ptr [r8 + 4*rcx], r12d
	mov rcx, qword ptr [rbp - 248]
	mov qword ptr [rbp - 144], r15
	mov dword ptr [r8 + 4*rax], ecx
.L3e3c6:
	mov rdx, qword ptr [rbp - 136]
	mov rsi, qword ptr [rbp - 80]
	lea r8, [rip + aBadOutfitBase]
.L3e3d8:
	mov r15d, dword ptr [rbp - 152]
.L3e3df:
	cmp dword ptr [rbp - 200], 0
	mov r12, qword ptr [rbp - 240]
	mov ecx, dword ptr [rbp - 156]
	je .L3e43f
	cmp dword ptr [rbp - 112], 0
	js .L3e42b
	mov rcx, qword ptr [rbp - 104]
	cmp ecx, dword ptr [rbp - 128]
	jne .L3e42b
	cmp dword ptr [rbp - 68], 4
	mov qword ptr [rbp - 128], 0
	sete al
	test ecx, ecx
	setne cl
	or cl, al
	cmp cl, 1
	jne .L3e42b
	movzx eax, byte ptr [rbp - 196]
	dec eax
	mov dword ptr [rbp - 112], eax
.L3e42b:
	mov rcx, qword ptr [rbp - 104]
	mov eax, 2
	test ecx, ecx
	cmove r15d, eax
	jmp .L3e66a
.L3e43f:
	mov dword ptr [rbp - 96], ecx
	mov qword ptr [rbp - 232], r12
	jmp .L3e66a
.L3e44e:
	mov edx, 4294967295
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 120]
	call xml_parse_unsigned
	mov rcx, qword ptr [rbp - 120]
	test rcx, rcx
	setne dl
	test al, dl
	je .L3e56f
	mov byte ptr [r15 + 20], 3
	mov dword ptr [r15 + 4], ecx
	jmp .L3e5d6
.L3e483:
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 1216]
	call xml_parse_float
	test eax, eax
	je .L3e587
	vmovss xmm0, dword ptr [rbp - 1216]
	vucomiss xmm0, dword ptr [rip + maps_int_aee098]
	jb .L3e587
	vmovss xmm1, dword ptr [rip + int_aedae0]
	vucomiss xmm1, xmm0
	jb .L3e587
	vmovss xmm1, dword ptr [rip + int_aee210]
	vmovss xmm2, dword ptr [rip + int_aedd28]
	vfmadd213ss xmm0, xmm1, xmm2
	vcvttss2si eax, xmm0
	mov word ptr [r15 + 56], ax
	jmp .L3e5d6
.L3e4e9:
	add r15, 63
	lea rdi, [rbp - 576]
	mov edx, 1
	xor ecx, ecx
	mov rsi, r15
	call xml_parse_flag
	mov r10, qword ptr [rip + __error_ptr]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 48]
	lea r9, [rip + aIsNotClosed]
	lea r8, [rip + aBadOutfitBase]
	lea r11, [rip + aBadItemVariant]
	test eax, eax
	jne .L3e5fa
	mov rbx, qword ptr [rbp - 96]
	lea rdx, [rip + spooner_current_record]
	lea rcx, [rip + aBadFrozenpos]
.L3e541:
	shl rbx, 4
	mov rax, qword ptr [rbx + rdx + 40]
	test rax, rax
	cmove rax, rcx
	mov qword ptr [rbx + rdx + 40], rax
	jmp .L3e5fa
.L3e55b:
	mov rdx, qword ptr [rbp - 96]
	lea r11, [rip + spooner_current_record]
	lea rcx, [rip + aBadType1Ped2Ve]
	jmp .L3e5c1
.L3e56f:
	mov rax, qword ptr [r15 + 40]
	lea rcx, [rip + aBadTowedbyInit]
.L3e57a:
	test rax, rax
	cmove rax, rcx
	mov qword ptr [r15 + 40], rax
	jmp .L3e5d6
.L3e587:
	mov rdx, qword ptr [rbp - 96]
	lea r11, [rip + spooner_current_record]
	lea rcx, [rip + aScaleIsNot0110]
	jmp .L3e5c1
.L3e59b:
	mov rdx, qword ptr [rbp - 96]
	lea r11, [rip + spooner_current_record]
	lea rcx, [rip + aBadModelhash]
	jmp .L3e5c1
.L3e5af:
	mov rdx, qword ptr [rbp - 96]
	lea r11, [rip + spooner_current_record]
	lea rcx, [rip + aBadInitialhand]
.L3e5c1:
	shl rdx, 4
	mov rax, qword ptr [rdx + r11 + 40]
	test rax, rax
	cmove rax, rcx
	mov qword ptr [rdx + r11 + 40], rax
.L3e5d6:
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 80]
	mov r10, qword ptr [rip + __error_ptr]
	lea r8, [rip + aBadOutfitBase]
	lea r11, [rip + aBadItemVariant]
.L3e5f3:
	lea r9, [rip + aIsNotClosed]
.L3e5fa:
	mov ebx, dword ptr [rbp - 112]
	mov r15, qword ptr [rbp - 128]
	mov ecx, dword ptr [rbp - 156]
	mov eax, dword ptr [rbp - 276]
	mov dword ptr [rbp - 96], 4294967295
	test ebx, ebx
	mov edx, ebx
	setns byte ptr [rbp - 56]
	inc r12
	cmp ecx, r15d
	sete byte ptr [rbp - 88]
	test r15d, r15d
	cmovne edx, eax
	cmp dword ptr [rbp - 68], 4
	cmove edx, eax
	movzx eax, byte ptr [rbp - 88]
	test byte ptr [rbp - 56], al
	mov eax, 0
	cmovne r15d, eax
	cmovne ebx, edx
	mov rdx, qword ptr [rbp - 136]
	test ecx, ecx
	mov eax, 2
	mov qword ptr [rbp - 128], r15
	mov r15d, dword ptr [rbp - 152]
	mov dword ptr [rbp - 112], ebx
	mov rbx, qword ptr [rbp - 64]
	cmove r15d, eax
.L3e66a:
	cmp r12, rbx
	jae .L3f722
	mov eax, ecx
	mov qword ptr [rbp - 104], rax
	cmp r15d, 2
	jl .L3c6c0
	jmp .L3f722
.L3e688:
	mov dword ptr [rbp - 88], 0
	xor eax, eax
	jmp .L3cebc
.L3e696:
	mov rbx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 48]
	jmp .L3d070
	mov rax, qword ptr [rbp - 56]
	cmp dword ptr [rax], 1819045714
	je .L3eacc
	cmp byte ptr [rbp - 104], 0
	jne .L3e5d6
	mov rax, qword ptr [rbp - 56]
	cmp dword ptr [rax], 1701736258
	jne .L3e880
	lea rax, [rip + strcasecmp]
	lea rdi, [rbp - 576]
	lea rsi, [rip + aRoot]
	call rax
	neg eax
	lea rdi, [rbp - 576]
	lea rsi, [rip + aSkelHead]
	sbb ebx, ebx
	.byte 0x67,0xe8,0x04,0x53,0x03,0x00
	test eax, eax
	mov eax, 1
	lea rdi, [rbp - 576]
	lea rsi, [rip + aSkelSpine3]
	cmove ebx, eax
	.byte 0x67,0xe8,0xe6,0x52,0x03,0x00
	test eax, eax
	mov eax, 2
	lea rdi, [rbp - 576]
	lea rsi, [rip + aSkelLHand]
	cmove ebx, eax
	.byte 0x67,0xe8,0xc8,0x52,0x03,0x00
	test eax, eax
	mov eax, 3
	lea rdi, [rbp - 576]
	lea rsi, [rip + aSkelRHand]
	cmove ebx, eax
	.byte 0x67,0xe8,0xaa,0x52,0x03,0x00
	test eax, eax
	mov eax, 4
	lea rdi, [rbp - 576]
	lea rsi, [rip + aSkelPelvis]
	cmove ebx, eax
	.byte 0x67,0xe8,0x8c,0x52,0x03,0x00
	test eax, eax
	mov ecx, 5
	cmove ebx, ecx
	test ebx, ebx
	js .L3ecf5
	mov byte ptr [r15 + 64], bl
	jmp .L3e5d6
	mov rcx, qword ptr [rbp - 56]
	movzx eax, word ptr [rcx]
	movzx edx, byte ptr [rcx + 2]
	xor eax, 24921
	xor edx, 119
	or dx, ax
	jne .L3e880
	mov ebx, 5
	jmp .L3ead1
	mov rcx, qword ptr [rbp - 56]
	mov edx, 1668573520
	mov eax, dword ptr [rcx]
	movzx ecx, byte ptr [rcx + 4]
	xor eax, edx
	xor ecx, 104
	or ecx, eax
	jne .L3e880
	mov ebx, 3
	jmp .L3ead1
.L3e7db:
	cmp rbx, 10
	setne al
	or al, byte ptr [rbp - 104]
	je .L3e858
	cmp rbx, 22
	setne al
	or al, byte ptr [rbp - 104]
	jne .L3e880
	mov rax, qword ptr [rbp - 56]
	vmovdqa xmm0, xmmword ptr [rip + maps_block_ab8690]
	vmovdqa xmm1, xmmword ptr [rip + maps_block_ab5d50]
	vpxor xmm0, xmm0, xmmword ptr [rax + 6]
	vpxor xmm1, xmm1, xmmword ptr [rax]
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	jne .L3e880
	add r15, 63
	lea rdi, [rbp - 576]
	mov edx, 16
	xor ecx, ecx
	mov rsi, r15
	call xml_parse_flag
	test eax, eax
	jne .L3e5d6
	mov rsi, qword ptr [rbp - 96]
	lea rcx, [rip + spooner_current_record]
	lea rdx, [rip + aBadCollisionwh]
	jmp .L3eb1a
.L3e858:
	mov rcx, qword ptr [rbp - 56]
	movabs rdx, 7234303152486642753
	mov rax, qword ptr [rcx]
	xor rax, rdx
	movzx edx, word ptr [rcx + 8]
	xor rdx, 28500
	or rdx, rax
	je .L3eb4e
.L3e880:
	mov eax, dword ptr [rbp - 88]
	or al, byte ptr [rbp - 104]
	jne .L3e5d6
	mov rcx, qword ptr [rbp - 56]
	vmovdqa xmm1, xmmword ptr [rip + maps_block_ab9170]
	movzx eax, byte ptr [rcx + 16]
	vpxor xmm1, xmm1, xmmword ptr [rcx]
	vmovd xmm0, eax
	vpxor xmm0, xmm0, xmmword ptr [rip + maps_block_ab7cc0]
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	jne .L3e5d6
	mov rsi, qword ptr [rbp - 96]
	lea rdx, [rip + spooner_current_record]
	mov byte ptr [rbp - 1216], 0
	shl rsi, 4
	movzx eax, byte ptr [rsi + rdx + 25]
	lea rbx, [rdx + rsi]
	lea ecx, [rax + 1]
	mov byte ptr [rsi + rdx + 25], cl
	test al, al
	je .L3ebcc
	mov rax, qword ptr [rbx + 40]
	lea rcx, [rip + aMultipleAttach_0]
	jmp .L3eabc
.L3e8f9:
	mov rcx, qword ptr [rbp - 96]
	lea rax, [rip + spooner_current_record]
	shl rcx, 4
	cmp dword ptr [rcx + rax + 16], 0
	lea rbx, [rax + rcx]
	jne .L3eab1
	mov edx, 4294967295
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 120]
	call xml_parse_unsigned
	mov rcx, qword ptr [rbp - 120]
	test rcx, rcx
	setne dl
	test al, dl
	je .L3eab1
	mov dword ptr [rbx + 16], ecx
	jmp .L3e5d6
.L3e946:
	mov rdx, qword ptr [rbp - 56]
	movabs rcx, 7954883349379116609
	mov rax, qword ptr [rdx]
	xor rax, rcx
	movzx ecx, byte ptr [rdx + 8]
	xor rcx, 100
	or rcx, rax
	jne .L3e5d6
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 1216]
	call xml_parse_float
	test eax, eax
	je .L3eca9
	vmovss xmm0, dword ptr [rbp - 1216]
	vpxor xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jb .L3eca9
	vmovss xmm1, dword ptr [rip + int_aedae0]
	vucomiss xmm1, xmm0
	jb .L3eca9
	vmovss xmm1, dword ptr [rip + maps_int_aee094]
	vmovss xmm2, dword ptr [rip + maps_int_aedbec]
	mov cl, 2
	mov rdx, qword ptr [rbp - 96]
	vucomiss xmm1, xmm0
	seta al
	sub cl, al
	vucomiss xmm2, xmm0
	movzx eax, cl
	mov ecx, 0
	cmova eax, ecx
	shl rdx, 4
	lea rcx, [rip + spooner_current_record]
	mov byte ptr [rdx + rcx + 32], al
	jmp .L3e5d6
.L3e9f0:
	mov rcx, qword ptr [rbp - 56]
	movabs rax, 8386662673708314177
	cmp qword ptr [rcx], rax
	je .L3ebfd
	mov rcx, qword ptr [rbp - 56]
	movabs rax, 7308604759679918408
	add rax, 83234041
	cmp qword ptr [rcx], rax
	je .L3ec85
	mov rcx, qword ptr [rbp - 56]
	movabs rax, 8101816628706635329
	cmp qword ptr [rcx], rax
	jne .L3e5d6
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 656]
	mov edx, 1
	xor ecx, ecx
	call xml_parse_flag
	test eax, eax
	je .L3ed37
	mov rcx, qword ptr [rbp - 96]
	lea rax, [rip + spooner_current_record]
	shl rcx, 4
	cmp byte ptr [rbp - 656], 0
	sete byte ptr [rcx + rax + 31]
	jmp .L3e5d6
.L3ea7d:
	mov rsi, qword ptr [rbp - 96]
	lea rdx, [rip + spooner_current_record]
	shl rsi, 4
	movzx eax, byte ptr [rsi + rdx + 26]
	lea rbx, [rdx + rsi]
	lea ecx, [rax + 1]
	mov byte ptr [rsi + rdx + 26], cl
	test al, al
	je .L3ec21
	mov rax, qword ptr [rbx + 40]
	lea rcx, [rip + aMultipleRelati]
	jmp .L3eabc
.L3eab1:
	mov rax, qword ptr [rbx + 40]
	lea rcx, [rip + aDuplicateOrInv]
.L3eabc:
	test rax, rax
	cmove rax, rcx
	mov qword ptr [rbx + 40], rax
	jmp .L3e5d6
.L3eacc:
	mov ebx, 4
.L3ead1:
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 1216]
	call xml_parse_float
	test eax, eax
	je .L3eb08
	vmovss xmm0, dword ptr [rbp - 1216]
	mov eax, ebx
	sub eax, 3
	cmovb eax, ebx
	cmp byte ptr [rbp - 104], 0
	je .L3eb34
	lea rcx, [r15 + 20]
	add r15, 8
	jmp .L3eb3c
.L3eb08:
	mov rsi, qword ptr [rbp - 96]
	lea rcx, [rip + spooner_current_record]
	lea rdx, [rip + aACoordinateIsN]
.L3eb1a:
	shl rsi, 4
.L3eb1e:
	mov rax, qword ptr [rsi + rcx + 40]
	test rax, rax
	cmove rax, rdx
	mov qword ptr [rsi + rcx + 40], rax
	jmp .L3e5d6
.L3eb34:
	lea rcx, [r15 + 44]
	add r15, 32
.L3eb3c:
	cmp ebx, 3
	cmovae r15, rcx
	vmovss dword ptr [r15 + 4*rax], xmm0
	jmp .L3e5d6
.L3eb4e:
	lea rdi, [rbp - 576]
	lea rsi, [rip + aPlayer_0]
	.byte 0x67,0xe8,0x9e,0x4e,0x03,0x00
	test eax, eax
	je .L3ecc0
	lea rdi, [rbp - 576]
	lea rsi, [rip + aVehicle]
	.byte 0x67,0xe8,0x82,0x4e,0x03,0x00
	test eax, eax
	je .L3ed0c
	mov edx, 4294967295
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 120]
	call xml_parse_unsigned
	mov cl, 3
	test eax, eax
	jne .L3ed0e
	mov rsi, qword ptr [rbp - 96]
	mov eax, dword ptr [rbp - 120]
	lea rcx, [rip + spooner_current_record]
	lea rdx, [rip + aAttachedtoIsNo]
	shl rsi, 4
	mov byte ptr [rsi + rcx + 20], 0
	mov dword ptr [rsi + rcx + 4], eax
	jmp .L3eb1e
.L3ebcc:
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 1216]
	mov edx, 1
	xor ecx, ecx
	call xml_parse_flag
	test eax, eax
	je .L3ecc4
	movzx eax, byte ptr [rbp - 1216]
	mov byte ptr [rbx + 24], al
	jmp .L3e5d6
.L3ebfd:
	lea rdi, [rbp - 576]
	call parse_model_hash
	mov rdx, qword ptr [rbp - 96]
	lea rcx, [rip + spooner_current_record]
	shl rdx, 4
	mov dword ptr [rdx + rcx + 8], eax
	jmp .L3e5d6
.L3ec21:
	lea rdi, [rbp - 576]
	lea rsi, [rip + aDefault]
	.byte 0x67,0xe8,0xcb,0x4d,0x03,0x00
	test eax, eax
	je .L3eceb
	lea rdi, [rbp - 576]
	lea rsi, [rip + aAlly]
	.byte 0x67,0xe8,0xaf,0x4d,0x03,0x00
	test eax, eax
	je .L3ed2d
	lea rdi, [rbp - 576]
	lea rsi, [rip + aEnemy]
	.byte 0x67,0xe8,0x93,0x4d,0x03,0x00
	test eax, eax
	je .L3ed4e
	mov rax, qword ptr [rbx + 40]
	lea rcx, [rip + aRelationshipIs]
	jmp .L3eabc
.L3ec85:
	lea rdi, [rbp - 576]
	call parse_model_hash
	mov rdx, qword ptr [rbp - 96]
	lea rcx, [rip + spooner_current_record]
	shl rdx, 4
	mov dword ptr [rdx + rcx + 12], eax
	jmp .L3e5d6
.L3eca9:
	mov rsi, qword ptr [rbp - 96]
	lea rcx, [rip + spooner_current_record]
	lea rdx, [rip + aAnimblendIsNot]
	jmp .L3eb1a
.L3ecc0:
	mov cl, 1
	jmp .L3ed0e
.L3ecc4:
	mov rax, qword ptr [rbx + 40]
	lea rcx, [rip + aBadAttachedtot]
	jmp .L3eabc
.L3ecd4:
	mov rsi, qword ptr [rbp - 96]
	lea rcx, [rip + spooner_current_record]
	lea rdx, [rip + aBadAnimactive]
	jmp .L3eb1a
.L3eceb:
	mov byte ptr [r15 + 68], 0
	jmp .L3e5d6
.L3ecf5:
	mov rsi, qword ptr [rbp - 96]
	lea rcx, [rip + spooner_current_record]
	lea rdx, [rip + aUnknownBone]
	jmp .L3eb1a
.L3ed0c:
	mov cl, 2
.L3ed0e:
	mov rsi, qword ptr [rbp - 96]
	mov eax, dword ptr [rbp - 120]
	lea rdx, [rip + spooner_current_record]
	shl rsi, 4
	mov byte ptr [rsi + rdx + 20], cl
	mov dword ptr [rsi + rdx + 4], eax
	jmp .L3e5d6
.L3ed2d:
	mov byte ptr [r15 + 68], 1
	jmp .L3e5d6
.L3ed37:
	mov rsi, qword ptr [rbp - 96]
	lea rcx, [rip + spooner_current_record]
	lea rdx, [rip + aBadAnimloop]
	jmp .L3eb1a
.L3ed4e:
	mov byte ptr [r15 + 68], 2
	jmp .L3e5d6
.L3ed58:
	mov eax, r12d
	mov qword ptr [rbp - 64], rbx
	lea rcx, [rip + data_a35e90]
	mov r13, qword ptr [rip + strlen_ptr]
	mov qword ptr [rbp - 152], r8
	lea rbx, [rax + 4*rax]
	mov rdi, qword ptr [rcx + 8*rbx + 8]
	mov r14, qword ptr [rcx + 8*rbx + 16]
	mov qword ptr [rbp - 56], rdi
	call r13
	mov rdi, r14
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 168], r14
	call r13
	mov rdx, qword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 224], 0
	mov dword ptr [rbp - 68], r12d
	vmovups ymmword ptr [r15 + 56], ymm0
	vmovups ymmword ptr [r15 + 32], ymm0
	vmovups ymmword ptr [r15], ymm0
	mov byte ptr [r15 + 83], r12b
	test rdx, rdx
	je .L402b2
	mov r13, qword ptr [rbp - 88]
	mov rdi, qword ptr [rbp - 48]
	lea rcx, [rip + data_a35e90]
	inc rax
	xor r14d, r14d
	xor r8d, r8d
	mov qword ptr [rbp - 184], r15
	lea rcx, [rcx + 8*rbx]
	mov qword ptr [rbp - 112], rax
	mov rbx, rdx
	mov qword ptr [rbp - 96], rcx
	lea rcx, [r15 + 32]
	mov qword ptr [rbp - 256], rcx
	mov rsi, r13
	lea rax, [r13 + 2]
	lea rcx, [rdi + 4]
	inc rsi
	mov qword ptr [rbp - 104], rax
	mov qword ptr [rbp - 264], rcx
	mov qword ptr [rbp - 128], rsi
	lea rsi, [rdx - 4]
	mov qword ptr [rbp - 272], rsi
	jmp .L3ee54
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3ee40:
	mov rbx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 48]
.L3ee48:
	inc r14
	cmp r14, rbx
	jae .L4029e
.L3ee54:
	sub rbx, r14
	cmp rbx, 4
	jb .L3ee6b
	cmp dword ptr [rdi + r14], 757932348
	je .L3ef75
.L3ee6b:
	movzx r12d, byte ptr [rdi + r14]
	lea r15, [rdi + r14]
	test r8d, r8d
	je .L3ef20
	mov rdi, qword ptr [rbp - 168]
	vzeroupper
	call qword ptr [rip + strlen_ptr]
	cmp r12b, 60
	jne .L3eebd
	mov r13, rax
	inc rax
	cmp rbx, rax
	jbe .L3eebd
	mov rsi, qword ptr [rbp - 168]
	lea r12, [r15 + 1]
	mov rdx, r13
	mov rdi, r12
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L3efe7
.L3eebd:
	mov r8d, 1
	cmp rbx, 2
	jb .L3ee40
	cmp word ptr [r15], 12092
	mov r13, qword ptr [rbp - 88]
	jne .L3ee40
	cmp rbx, qword ptr [rbp - 104]
	jbe .L3ee40
	mov rsi, qword ptr [rbp - 56]
	add r15, 2
	mov rdx, r13
	mov rdi, r15
	call qword ptr [rip + memcmp_ptr]
	mov rbx, qword ptr [rbp - 64]
	test eax, eax
	je .L3f317
	mov rdi, qword ptr [rbp - 48]
	mov r8d, 1
	jmp .L3ee48
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3ef20:
	mov rdi, qword ptr [rbp - 56]
	vzeroupper
	call qword ptr [rip + strlen_ptr]
	xor r8d, r8d
	cmp r12b, 60
	jne .L3ee40
	lea rcx, [rax + 1]
	cmp rbx, rcx
	jbe .L3ee40
	mov rsi, qword ptr [rbp - 56]
	inc r15
	mov rdx, rax
	mov rbx, rax
	mov rdi, r15
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L3f284
	mov rbx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 48]
	xor r8d, r8d
	jmp .L3ee48
.L3ef75:
	mov rbx, qword ptr [rbp - 64]
	lea rax, [r14 + 4]
	cmp rax, rbx
	jae .L3f707
	mov rcx, qword ptr [rbp - 272]
	mov rax, -6
	sub rax, r14
	sub rcx, r14
	add r14, qword ptr [rbp - 264]
	jmp .L3efbf
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3efb0:
	dec rax
	inc r14
	dec rcx
	je .L3f707
.L3efbf:
	cmp rcx, 3
	jb .L3efb0
	movzx edx, word ptr [r14]
	movzx esi, byte ptr [r14 + 2]
	xor edx, 11565
	xor esi, 62
	or si, dx
	jne .L3efb0
	neg rax
	mov r14, rax
	jmp .L3ee48
.L3efe7:
	movzx eax, byte ptr [r12 + r13]
	test rax, rax
	je .L3eebd
	cmp al, 63
	ja .L3eebd
	mov ecx, 1
	movabs rdx, 4611826760210720257
	shlx rax, rcx, rax
	and rax, rdx
	je .L3eebd
	add r14, qword ptr [rbp - 112]
	mov rbx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 48]
	lea rax, [rbp - 224]
	lea rdx, [rbp - 784]
	lea rcx, [rbp - 912]
	lea r8, [rbp - 656]
	lea r9, [rbp - 1216]
	mov qword ptr [rsp], rax
	mov rsi, rbx
	mov qword ptr [rbp - 784], r14
	call xml_next_attribute
	xor r14d, r14d
	test eax, eax
	jle .L3f33a
	mov r13d, dword ptr [rbp - 68]
	xor r15d, r15d
	xor r12d, r12d
	jmp .L3f0aa
.L3f073:
	lea rax, [rbp - 224]
	mov rsi, rbx
	lea rdx, [rbp - 784]
	lea rcx, [rbp - 912]
	lea r8, [rbp - 656]
	lea r9, [rbp - 1216]
	mov qword ptr [rsp], rax
	call xml_next_attribute
	test eax, eax
	jle .L3f6be
.L3f0aa:
	mov rax, qword ptr [rbp - 656]
	mov rdi, qword ptr [rbp - 48]
	cmp rax, 7
	je .L3f161
	cmp rax, 4
	jne .L3f073
	mov rax, qword ptr [rbp - 912]
	cmp dword ptr [rdi + rax], 1752392040
	jne .L3f073
	mov qword ptr [rbp - 144], r15
	lea r15, [rbp - 1217]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3f0f0:
	movzx eax, byte ptr [r15 + 1]
	inc r15
	cmp al, 32
	je .L3f0f0
	add al, -48
	cmp al, 9
	ja .L3f788
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], 0
	mov edx, 10
	cmp byte ptr [r15], 48
	jne .L3f12e
	movzx eax, byte ptr [r15 + 1]
	mov ecx, 16
	and al, -33
	cmp al, 88
	cmove edx, ecx
.L3f12e:
	mov rdi, r15
	lea rsi, [rbp - 576]
	call qword ptr [rip + strtoull_ptr]
	mov r12, rax
	mov rax, qword ptr [rbp - 576]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3f150:
	movzx ecx, byte ptr [rax]
	cmp ecx, 32
	jne .L3f23a
	inc rax
	jmp .L3f150
.L3f161:
	mov rax, qword ptr [rbp - 912]
	mov edx, 1769103734
	mov ecx, dword ptr [rdi + rax]
	mov esi, dword ptr [rdi + rax + 3]
	mov eax, 1953390953
	xor esi, eax
	xor ecx, edx
	xor eax, eax
	or esi, ecx
	setne cl
	cmp r13d, 1
	jne .L3f073
	mov al, cl
	test eax, eax
	jne .L3f073
	lea r15, [rbp - 1217]
	nop
.L3f1a0:
	movzx eax, byte ptr [r15 + 1]
	inc r15
	cmp al, 32
	je .L3f1a0
	add al, -48
	cmp al, 9
	ja .L3f77c
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], 0
	mov edx, 10
	cmp byte ptr [r15], 48
	jne .L3f1de
	movzx eax, byte ptr [r15 + 1]
	mov ecx, 16
	and al, -33
	cmp al, 88
	cmove edx, ecx
.L3f1de:
	mov rdi, r15
	lea rsi, [rbp - 576]
	call qword ptr [rip + strtoull_ptr]
	mov r15, rax
	mov rax, qword ptr [rbp - 576]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3f200:
	movzx ecx, byte ptr [rax]
	cmp ecx, 32
	jne .L3f20d
	inc rax
	jmp .L3f200
.L3f20d:
	test ecx, ecx
	jne .L3f77c
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	jne .L3f77c
	mov rax, r15
	shr rax, 32
	jne .L3f77c
	mov rdi, qword ptr [rbp - 48]
	jmp .L3f073
.L3f23a:
	test ecx, ecx
	jne .L3f788
	cmp r13d, 3
	setne bl
	call qword ptr [rip + __error_ptr]
	mov rcx, r12
	mov rdi, qword ptr [rbp - 48]
	shr rcx, 32
	setne cl
	cmp dword ptr [rax], 0
	jne .L3f788
	and bl, cl
	jne .L3f788
	mov rbx, qword ptr [rbp - 64]
	mov r15, qword ptr [rbp - 144]
	mov r14d, 1
	jmp .L3f073
.L3f284:
	movzx eax, byte ptr [r15 + rbx]
	mov rdi, qword ptr [rbp - 48]
	mov r8d, 0
	test rax, rax
	je .L3f331
	mov rbx, qword ptr [rbp - 64]
	cmp al, 63
	ja .L3ee48
	mov ecx, 1
	movabs rdx, 4611826760210720257
	shlx rax, rcx, rax
	and rax, rdx
	je .L3ee48
	add r14, qword ptr [rbp - 128]
	lea rax, [rbp - 224]
	mov rsi, rbx
	lea rdx, [rbp - 784]
	lea rcx, [rbp - 912]
	lea r8, [rbp - 656]
	lea r9, [rbp - 1216]
	mov qword ptr [rsp], rax
	mov qword ptr [rbp - 784], r14
	call xml_next_attribute
	test eax, eax
	jle .L3f6d6
	mov rbx, qword ptr [rbp - 184]
	mov r14d, dword ptr [rbp - 68]
	jmp .L3f3fb
.L3f317:
	cmp byte ptr [r15 + r13], 62
	mov rdi, qword ptr [rbp - 48]
	mov r8d, 1
	jne .L3ee48
	jmp .L402ed
.L3f331:
	mov rbx, qword ptr [rbp - 64]
	jmp .L3ee48
.L3f33a:
	mov r13d, dword ptr [rbp - 68]
	xor r12d, r12d
	xor r15d, r15d
	test eax, eax
	jne .L40272
.L3f34c:
	cmp dword ptr [rbp - 224], 0
	mov rdi, qword ptr [rbp - 48]
	je .L40272
	test r14b, r14b
	je .L40272
	test r12, r12
	je .L40272
	mov rsi, qword ptr [rbp - 184]
	mov rcx, qword ptr [rbp - 96]
	movzx eax, word ptr [rsi + 80]
	cmp dword ptr [rcx + 32], eax
	jle .L4027b
	mov rdx, qword ptr [rbp - 152]
	mov rcx, r12
	shr rcx, 32
	cmp r13d, 3
	cmovne ecx, r15d
	mov dword ptr [rdx + 8*rax], r12d
	mov dword ptr [rdx + 8*rax + 4], ecx
	inc eax
	mov word ptr [rsi + 80], ax
	jmp .L3f6f2
.L3f3b0:
	mov rdi, rbx
.L3f3b3:
	lea rsi, [rbp - 1216]
	call sanitize_display_name
	mov rdi, qword ptr [rbp - 48]
.L3f3c3:
	mov rsi, qword ptr [rbp - 64]
	lea rax, [rbp - 224]
	lea rdx, [rbp - 784]
	lea rcx, [rbp - 912]
	lea r8, [rbp - 656]
	lea r9, [rbp - 1216]
	mov qword ptr [rsp], rax
	call xml_next_attribute
	test eax, eax
	jle .L3f6d2
.L3f3fb:
	mov rax, qword ptr [rbp - 656]
	mov rdi, qword ptr [rbp - 48]
	cmp rax, 6
	je .L3f57d
	cmp rax, 5
	je .L3f4c9
	cmp rax, 4
	jne .L3f3c3
	mov rax, qword ptr [rbp - 912]
	cmp dword ptr [rdi + rax], 1701667182
	je .L3f3b0
	xor ecx, ecx
	cmp dword ptr [rdi + rax], 1702060386
	setne dl
	cmp r14d, 1
	jne .L3f5d0
	mov cl, dl
	test ecx, ecx
	jne .L3f5d0
	lea r15, [rbp - 1217]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3f460:
	movzx eax, byte ptr [r15 + 1]
	inc r15
	cmp al, 32
	je .L3f460
	add al, -48
	cmp al, 9
	ja .L3f7a0
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], 0
	mov edx, 10
	cmp byte ptr [r15], 48
	jne .L3f49e
	movzx eax, byte ptr [r15 + 1]
	mov ecx, 16
	and al, -33
	cmp al, 88
	cmove edx, ecx
.L3f49e:
	mov rdi, r15
	lea rsi, [rbp - 576]
	call qword ptr [rip + strtoull_ptr]
	mov r15, rax
	mov rax, qword ptr [rbp - 576]
.L3f4b8:
	movzx ecx, byte ptr [rax]
	cmp ecx, 32
	jne .L3f65c
	inc rax
	jmp .L3f4b8
.L3f4c9:
	mov rax, qword ptr [rbp - 912]
	mov edx, 1701080941
	mov ecx, dword ptr [rdi + rax]
	movzx esi, byte ptr [rdi + rax + 4]
	xor eax, eax
	xor ecx, edx
	xor esi, 108
	or esi, ecx
	setne cl
	cmp r14d, 3
	je .L3f3c3
	mov al, cl
	test eax, eax
	jne .L3f3c3
	lea r15, [rbp - 1217]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3f510:
	movzx eax, byte ptr [r15 + 1]
	inc r15
	cmp al, 32
	je .L3f510
	add al, -48
	cmp al, 9
	ja .L3f794
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], 0
	mov edx, 10
	cmp byte ptr [r15], 48
	jne .L3f54e
	movzx eax, byte ptr [r15 + 1]
	mov ecx, 16
	and al, -33
	cmp al, 88
	cmove edx, ecx
.L3f54e:
	mov rdi, r15
	lea rsi, [rbp - 576]
	call qword ptr [rip + strtoull_ptr]
	mov r15, rax
	mov rax, qword ptr [rbp - 576]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3f570:
	movzx ecx, byte ptr [rax]
	cmp ecx, 32
	jne .L3f5ac
	inc rax
	jmp .L3f570
.L3f57d:
	mov rax, qword ptr [rbp - 912]
	mov edx, 1752462689
	mov ecx, dword ptr [rdi + rax]
	movzx eax, word ptr [rdi + rax + 4]
	xor ecx, edx
	xor eax, 29295
	or eax, ecx
	jne .L3f3c3
	mov rdi, qword ptr [rbp - 256]
	jmp .L3f3b3
.L3f5ac:
	test ecx, ecx
	jne .L3f794
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	mov rdi, qword ptr [rbp - 48]
	jne .L3f794
	mov qword ptr [rbx + 64], r15
	jmp .L3f3c3
.L3f5d0:
	xor ecx, ecx
	cmp dword ptr [rdi + rax], 1852794222
	setne al
	cmp r14d, 2
	jne .L3f3c3
	mov cl, al
	test ecx, ecx
	jne .L3f3c3
	lea r15, [rbp - 1217]
.L3f5f7:
	movzx eax, byte ptr [r15 + 1]
	inc r15
	cmp al, 32
	je .L3f5f7
	add al, -48
	cmp al, 9
	ja .L401c9
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], 0
	mov edx, 10
	cmp byte ptr [r15], 48
	jne .L3f635
	movzx eax, byte ptr [r15 + 1]
	mov ecx, 16
	and al, -33
	cmp al, 88
	cmove edx, ecx
.L3f635:
	mov rdi, r15
	lea rsi, [rbp - 576]
	call qword ptr [rip + strtoull_ptr]
	mov r15, rax
	mov rax, qword ptr [rbp - 576]
.L3f64f:
	movzx ecx, byte ptr [rax]
	cmp ecx, 32
	jne .L3f68d
	inc rax
	jmp .L3f64f
.L3f65c:
	test ecx, ecx
	jne .L3f7a0
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	mov rdi, qword ptr [rbp - 48]
	jne .L3f7a0
	mov rax, r15
	shr rax, 32
	jne .L3f7a0
	mov dword ptr [rbx + 72], r15d
	jmp .L3f3c3
.L3f68d:
	test ecx, ecx
	jne .L401c9
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	mov rdi, qword ptr [rbp - 48]
	jne .L401c9
	cmp r15, 256
	jae .L401c9
	mov byte ptr [rbx + 82], r15b
	jmp .L3f3c3
.L3f6be:
	test r14d, r14d
	setne r14b
	test eax, eax
	je .L3f34c
	jmp .L40272
.L3f6d2:
	mov rbx, qword ptr [rbp - 64]
.L3f6d6:
	mov rdi, qword ptr [rbp - 48]
	test eax, eax
	js .L40292
	mov r8d, dword ptr [rbp - 224]
	test r8d, r8d
	jne .L4029b
.L3f6f2:
	mov r14, qword ptr [rbp - 784]
	mov r8d, 1
	dec r14
	jmp .L3ee48
.L3f707:
	lea rax, [rip + aACommentIsNotC]
	jmp .L402d8
.L3f713:
	mov rax, r9
	jmp .L402d8
.L3f71b:
	mov r15d, dword ptr [rbp - 152]
.L3f722:
	mov r12d, dword ptr [rbp - 68]
	test r15d, r15d
	je .L3f761
	cmp r15d, 2
	jl .L402a9
	cmp r14d, 73
	jl .L3f7b8
	add r14d, -72
	vxorps xmm0, xmm0, xmm0
	lea r12, [rip + spooner_current_record]
	mov dword ptr [rip + spooner_skipped_count], r14d
	mov r14d, 72
	vmovaps xmmword ptr [rbp - 224], xmm0
	jmp .L3f7d4
.L3f761:
	cmp r12d, 4
.L3f765:
	lea rcx, [rip + aNoSpoonerplace]
	lea rax, [rip + aNoVehicle]
	cmove rax, rcx
	jmp .L402d8
.L3f77c:
	lea rax, [rip + aBadVariant]
	jmp .L402d8
.L3f788:
	lea rax, [rip + aBadHash]
	jmp .L402d8
.L3f794:
	lea rax, [rip + aBadModel]
	jmp .L402d8
.L3f7a0:
	lea rax, [rip + aBadBase]
	jmp .L402d8
.L3f7ac:
	lea rax, [rip + aAnEndTagIsNotU]
	jmp .L402d8
.L3f7b8:
	vxorps xmm0, xmm0, xmm0
	lea r12, [rip + spooner_current_record]
	vmovaps xmmword ptr [rbp - 224], xmm0
	test r14d, r14d
	jle .L4026b
.L3f7d4:
	vbroadcastss xmm0, dword ptr [rip + int_aee1b8]
	vmovss xmm1, dword ptr [rip + int_aedf60]
	vmovss xmm2, dword ptr [rip + int_aee1bc]
	vmovss xmm3, dword ptr [rip + int_aedadc]
	vmovss xmm4, dword ptr [rip + int_aedfc8]
	vmovss xmm5, dword ptr [rip + maps_int_aedb38]
	xor ecx, ecx
	cmp dword ptr [rbp - 68], 5
	movzx edx, byte ptr [rip + maps_byte_38e462a]
	mov esi, dword ptr [rip + maps_int_38e4620]
	mov eax, 253
	mov byte ptr [rbp - 64], dl
	mov dword ptr [rbp - 56], esi
	cmove eax, ecx
	mov dword ptr [rbp - 168], eax
	mov eax, r14d
	jmp .L3f83d
.L3f831:
	inc rcx
	cmp rcx, rax
	je .L3fe55
.L3f83d:
	lea rsi, [rcx + 2*rcx]
	mov r10, rsi
	shl r10, 5
	cmp qword ptr [r10 + r13], 0
	jne .L3f86e
	mov rdx, rsi
	lea r8, [rip + aNoModelhash]
	shl rdx, 4
	mov rdi, qword ptr [rdx + r12 + 40]
	test rdi, rdi
	cmove rdi, r8
	mov qword ptr [rdx + r12 + 40], rdi
.L3f86e:
	add r10, r13
	movzx r9d, byte ptr [r10 + 62]
	lea edx, [r9 - 4]
	cmp dl, -4
	ja .L3f89e
	mov rdx, rsi
	lea r8, [rip + aNoType]
	shl rdx, 4
	mov rdi, qword ptr [rdx + r12 + 40]
	test rdi, rdi
	cmove rdi, r8
	mov qword ptr [rdx + r12 + 40], rdi
.L3f89e:
	cmp dword ptr [rbp - 68], 5
	setne dil
	test rcx, rcx
	setne dl
	or dl, dil
	jne .L3f8e7
	cmp r9d, 2
	jne .L3f8cb
	cmp byte ptr [rbp - 64], 0
	mov r15, r12
	jne .L3f900
	cmp dword ptr [rbp - 56], 0
	mov r15, r12
	jne .L3f929
	jmp .L3f93f
.L3f8cb:
	mov rdi, qword ptr [rip + spooner_current_model]
	lea r8, [rip + aTheBuildSCarIs]
	test rdi, rdi
	cmove rdi, r8
	mov qword ptr [rip + spooner_current_model], rdi
.L3f8e7:
	mov rdi, rsi
	shl rdi, 4
	cmp byte ptr [rdi + r12 + 26], 0
	lea r15, [r12 + rdi]
	je .L3f91c
	cmp r9d, 1
	je .L3f93f
.L3f900:
	shl rsi, 4
	lea r8, [rip + aRelationshipIs_0]
	mov rdi, qword ptr [rsi + r12 + 40]
	test rdi, rdi
	cmove rdi, r8
	mov qword ptr [rsi + r12 + 40], rdi
.L3f91c:
	cmp r9d, 1
	je .L3f93f
	cmp dword ptr [r15 + 16], 0
	je .L3f93f
.L3f929:
	mov rsi, qword ptr [r15 + 40]
	lea rdi, [rip + aScenariopointt]
	test rsi, rsi
	cmove rsi, rdi
	mov qword ptr [r15 + 40], rsi
.L3f93f:
	cmp byte ptr [r10 + 68], 3
	jb .L3f95c
	mov rsi, qword ptr [r15 + 40]
	lea rdi, [rip + aBadRelationshi]
	test rsi, rsi
	cmove rsi, rdi
	mov qword ptr [r15 + 40], rsi
.L3f95c:
	movzx esi, byte ptr [r15 + 23]
	test sil, sil
	je .L3f983
	cmp byte ptr [r15 + 22], 0
	je .L3f983
	mov rdi, qword ptr [r15 + 40]
	lea r8, [rip + aTowedbyCannotB]
	test rdi, rdi
	cmove rdi, r8
	mov qword ptr [r15 + 40], rdi
.L3f983:
	cmp byte ptr [r15 + 25], 0
	je .L3f9a7
	cmp byte ptr [r15 + 22], 0
	jne .L3f9a7
	mov rdi, qword ptr [r15 + 40]
	lea r8, [rip + aAttachedtotrai_0]
	test rdi, rdi
	cmove rdi, r8
	mov qword ptr [r15 + 40], rdi
.L3f9a7:
	movzx r8d, byte ptr [r15 + 24]
	test r8b, r8b
	je .L3f9ce
	cmp byte ptr [r15 + 21], 0
	jne .L3f9ce
	mov rdi, qword ptr [r15 + 40]
	lea r11, [rip + aAttachedtotrai_1]
	test rdi, rdi
	cmove rdi, r11
	mov qword ptr [r15 + 40], rdi
.L3f9ce:
	test sil, sil
	je .L3f9f6
	cmp r9d, 2
	sete dil
	test dl, dil
	jne .L3f9fc
	mov rdi, qword ptr [r15 + 40]
	lea r11, [rip + aTowedbyIsOnlyV]
	test rdi, rdi
	cmove rdi, r11
	mov qword ptr [r15 + 40], rdi
.L3f9f6:
	cmp r9d, 2
	jne .L3fa0d
.L3f9fc:
	mov r11d, 1
	xor edi, edi
	lea rbx, [rip + aTooManyVehicle]
	jmp .L3fa2a
.L3fa0d:
	xor edi, edi
	cmp r9d, 1
	lea rbx, [rip + aTooManyObjects]
	mov byte ptr [r10 + 65], 0
	sete dil
	mov r11d, edi
	xor r11d, 3
.L3fa2a:
	mov qword ptr [rbp - 48], rbx
	movzx ebx, byte ptr [r15 + 29]
	cmp r11d, ebx
	jne .L3fa4e
	test dil, dil
	je .L3faa8
	cmp word ptr [r10 + 60], 2
	ja .L3fa5a
	mov word ptr [r10 + 60], 0
	jmp .L3fa5a
.L3fa4e:
	mov word ptr [r10 + 60], 0
	test dil, dil
	je .L3faa8
.L3fa5a:
	cmp byte ptr [r15 + 30], 0
	lea rdi, [rip + aTooManyPeds32]
	mov qword ptr [rbp - 48], rdi
	je .L3faa8
	cmp dword ptr [r15 + 8], 0
	lea rdi, [rip + aTooManyPeds32]
	mov qword ptr [rbp - 48], rdi
	je .L3faa8
	cmp byte ptr [r15 + 31], 0
	movzx r11d, byte ptr [r15 + 32]
	sete dil
	shl r11b, 2
	add dil, dil
	or r11b, dil
	lea rdi, [rip + aTooManyPeds32]
	inc r11b
	mov qword ptr [rbp - 48], rdi
	mov byte ptr [r10 + 67], r11b
.L3faa8:
	vmovss xmm6, dword ptr [r10 + 20]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm1, xmm6
	jb .L3fad8
	vmovss xmm6, dword ptr [r10 + 24]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm1, xmm6
	jb .L3fad8
	vmovss xmm6, dword ptr [r10 + 28]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm1, xmm6
	jae .L3faee
.L3fad8:
	mov rdi, qword ptr [r15 + 40]
	lea r11, [rip + aARotationIsNot]
	test rdi, rdi
	cmove rdi, r11
	mov qword ptr [r15 + 40], rdi
.L3faee:
	cmp byte ptr [r15 + 21], 0
	je .L3fbe4
	test dl, dl
	jne .L3fb02
.L3fafd:
	mov byte ptr [r15 + 20], 0
.L3fb02:
	test rcx, rcx
	movzx ebx, byte ptr [r15 + 20]
	sete dil
	cmp dword ptr [rbp - 68], 5
	setne r11b
	or r11b, dil
	jne .L3fb3a
	test ebx, ebx
	jne .L3fb42
	mov rsi, qword ptr [r15 + 40]
	lea rdi, [rip + aNotAttachedAVe]
	test rsi, rsi
	cmove rsi, rdi
	mov qword ptr [r15 + 40], rsi
	jmp .L3fbf9
.L3fb3a:
	test ebx, ebx
	je .L3fbf9
.L3fb42:
	vmovss xmm6, dword ptr [r10 + 32]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm5, xmm6
	jb .L3fb72
	vmovss xmm6, dword ptr [r10 + 36]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm5, xmm6
	jb .L3fb72
	vmovss xmm6, dword ptr [r10 + 40]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm5, xmm6
	jae .L3fb88
.L3fb72:
	mov rdx, qword ptr [r15 + 40]
	lea rdi, [rip + aAnAttachmentOf]
	test rdx, rdx
	cmove rdx, rdi
	mov qword ptr [r15 + 40], rdx
.L3fb88:
	vmovss xmm6, dword ptr [r10 + 44]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm1, xmm6
	jb .L3fbb8
	vmovss xmm6, dword ptr [r10 + 48]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm1, xmm6
	jb .L3fbb8
	vmovss xmm6, dword ptr [r10 + 52]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm1, xmm6
	jae .L3fbce
.L3fbb8:
	mov rdx, qword ptr [r15 + 40]
	lea rdi, [rip + aAnAttachmentRo]
	test rdx, rdx
	cmove rdx, rdi
	mov qword ptr [r15 + 40], rdx
.L3fbce:
	cmp ebx, 1
	je .L3fc4a
	cmp ebx, 2
	jne .L3fc69
	mov edx, dword ptr [rbp - 168]
	jmp .L3fc4c
.L3fbe4:
	test sil, sil
	setne dil
	test dl, dil
	je .L3fafd
	jmp .L3fb02
.L3fbf9:
	mov byte ptr [r10 + 64], 0
	and byte ptr [r10 + 63], -17
	test dl, dl
	je .L3fdca
	vmovss xmm6, dword ptr [r10 + 8]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm2, xmm6
	jb .L3fc2f
	vmovss xmm6, dword ptr [r10 + 12]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm2, xmm6
	jae .L3fe36
.L3fc2f:
	mov rdx, qword ptr [r15 + 40]
	lea rsi, [rip + aThePositionIsO]
	test rdx, rdx
	cmove rdx, rsi
	mov qword ptr [r15 + 40], rdx
	jmp .L3fdca
.L3fc4a:
	mov dl, -2
.L3fc4c:
	mov byte ptr [r10 + 66], dl
	cmp dl, -2
	jne .L3fd11
.L3fc59:
	mov dl, -2
	test r8b, r8b
	jne .L3fd3a
	jmp .L3fd50
.L3fc69:
	mov dl, -1
	mov byte ptr [r10 + 66], -1
	cmp ebx, 3
	jne .L3fd30
	xor edi, edi
	mov r11, r12
	xor ebx, ebx
	jmp .L3fc9c
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3fc90:
	inc rdi
	add r11, 48
	cmp rax, rdi
	je .L3fcb9
.L3fc9c:
	cmp rcx, rdi
	je .L3fc90
	mov r12d, dword ptr [r11]
	test r12d, r12d
	je .L3fc90
	cmp r12d, dword ptr [r15 + 4]
	jne .L3fc90
	inc ebx
	mov edx, edi
	mov byte ptr [r10 + 66], dil
	jmp .L3fc90
.L3fcb9:
	cmp dl, -1
	jne .L3fcd4
	mov rdi, qword ptr [r15 + 40]
	lea r11, [rip + aAttachedtoNoEn]
	test rdi, rdi
	cmove rdi, r11
	mov qword ptr [r15 + 40], rdi
.L3fcd4:
	cmp ebx, 2
	setge dil
	test sil, sil
	setne r11b
	and r11b, dil
	cmp r11b, 1
	jne .L3fd01
	mov rdi, qword ptr [r15 + 40]
	lea r11, [rip + aTowedbyInitial]
	test rdi, rdi
	cmove rdi, r11
	mov qword ptr [r15 + 40], rdi
.L3fd01:
	lea r12, [rip + spooner_current_record]
	cmp dl, -2
	je .L3fc59
.L3fd11:
	test dl, dl
	js .L3fd30
	movsx rdi, dl
	lea rdi, [rdi + 2*rdi]
	shl rdi, 5
	cmp byte ptr [rdi + r13 + 62], 1
	je .L3fd50
	mov byte ptr [r10 + 64], 0
	jmp .L3fd50
.L3fd30:
	mov byte ptr [r10 + 64], 0
	test r8b, r8b
	je .L3fd50
.L3fd3a:
	mov rdi, qword ptr [r15 + 40]
	lea r11, [rip + aAttachedtotrai_2]
	test rdi, rdi
	cmove rdi, r11
	mov qword ptr [r15 + 40], rdi
.L3fd50:
	cmp dword ptr [rbp - 68], 4
	jne .L3fd95
	test sil, sil
	je .L3fd95
	vmovss xmm6, dword ptr [r10 + 8]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm2, xmm6
	jb .L3fd7f
	vmovss xmm6, dword ptr [r10 + 12]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm2, xmm6
	jae .L3fe17
.L3fd7f:
	mov rdi, qword ptr [r15 + 40]
	lea r11, [rip + aTheTrailerPosi]
	test rdi, rdi
	cmove rdi, r11
	mov qword ptr [r15 + 40], rdi
.L3fd95:
	movsx rdx, dl
	cmp rcx, rdx
	jne .L3fdb4
	mov rdx, qword ptr [r15 + 40]
	lea rdi, [rip + aAttachedToItse]
	test rdx, rdx
	cmove rdx, rdi
	mov qword ptr [r15 + 40], rdx
.L3fdb4:
	test sil, sil
	je .L3fdc0
	or byte ptr [r10 + 63], 32
	jmp .L3fdca
.L3fdc0:
	test r8b, r8b
	je .L3fdca
	or byte ptr [r10 + 63], 64
.L3fdca:
	lea edx, [r9 - 1]
	cmp dl, 2
	ja .L3f831
	cmp qword ptr [r15 + 40], 0
	jne .L3f831
	shl r9d, 2
	mov edx, dword ptr [rbp + r9 - 224]
	lea esi, [rdx + 1]
	mov dword ptr [rbp + r9 - 224], esi
	lea rsi, [rip + maps_data_ab8570]
	cmp edx, dword ptr [r9 + rsi]
	jl .L3f831
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [r15 + 40], rdx
	jmp .L3f831
.L3fe17:
	vmovss xmm6, dword ptr [r10 + 16]
	vucomiss xmm6, xmm3
	jb .L3fd7f
	vucomiss xmm4, xmm6
	jae .L3fd95
	jmp .L3fd7f
.L3fe36:
	vmovss xmm6, dword ptr [r10 + 16]
	vucomiss xmm6, xmm3
	jb .L3fc2f
	vucomiss xmm4, xmm6
	jae .L3fdca
	jmp .L3fc2f
.L3fe55:
	vxorps xmm0, xmm0, xmm0
	xor edx, edx
	lea rcx, [rip + spooner_current_record]
	lea rsi, [rip + aAPlacementCann]
	lea rdi, [rip + aAttachedtotrai_3]
	lea r8, [rip + aTowedbyMustRef]
	mov r10, rax
	mov qword ptr [rbp - 592], 0
	vmovups ymmword ptr [rbp - 624], ymm0
	vmovups ymmword ptr [rbp - 656], ymm0
	jmp .L3fea5
.L3fe97:
	mov qword ptr [rdx + rcx + 40], r12
.L3fe9c:
	add rdx, 48
	dec r10
	je .L3ff21
.L3fea5:
	cmp qword ptr [rdx + rcx + 40], 0
	jne .L3fe9c
	movsx rbx, byte ptr [r13 + 2*rdx + 66]
	test rbx, rbx
	js .L3fe9c
	movzx r11d, byte ptr [r13 + 2*rdx + 63]
	mov r12, rsi
	mov r15d, r11d
	not r15b
	test r15b, 96
	je .L3fe97
	lea r15, [rbx + 2*rbx]
	shl r15, 5
	add r15, r13
	test r11b, 32
	jne .L3fef0
.L3fede:
	test r11b, 64
	je .L3fe9c
	cmp byte ptr [r15 + 62], 2
	mov r12, rdi
	jne .L3fe97
	jmp .L3fe9c
.L3fef0:
	cmp byte ptr [r15 + 62], 2
	mov r12, r8
	jne .L3fe97
	movzx r9d, byte ptr [rbp + rbx - 656]
	lea r12d, [r9 + 1]
	mov byte ptr [rbp + rbx - 656], r12b
	lea r12, [rip + aVehicleAlready]
	test r9b, r9b
	jne .L3fe97
	jmp .L3fede
.L3ff21:
	lea edx, [r14 + 1]
	xor esi, esi
	lea rdi, [rip + aAttachedToAnEn]
	lea r8, [rip + aAttachmentsMak]
	jmp .L3ff42
.L3ff37:
	inc esi
	cmp esi, r14d
	je .L3ffc6
.L3ff42:
	xor r9d, r9d
	jmp .L3ff58
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3ff50:
	inc r9
	cmp r9, rax
	je .L3ff37
.L3ff58:
	mov r10d, 4294967295
	mov r11, r9
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3ff70:
	lea r11, [r11 + 2*r11]
	shl r11, 5
	movsx r11, byte ptr [r11 + r13 + 66]
	test r11, r11
	js .L3ff50
	cmp r14d, r10d
	je .L3ffa0
	lea rbx, [r11 + 2*r11]
	inc r10d
	shl rbx, 4
	cmp qword ptr [rbx + rcx + 40], 0
	je .L3ff70
	jmp .L3ffa3
	nop dword ptr [rax]
.L3ffa0:
	mov r10d, edx
.L3ffa3:
	lea r11, [r9 + 2*r9]
	shl r11, 4
	cmp qword ptr [r11 + rcx + 40], 0
	jne .L3ff50
	add r11, rcx
	cmp r10d, r14d
	mov rbx, r8
	cmovl rbx, rdi
	mov qword ptr [r11 + 40], rbx
	jmp .L3ff50
.L3ffc6:
	mov bl, 1
.L3ffc8:
	cmp dword ptr [rbp - 68], 5
	mov rax, qword ptr [rip + spooner_current_model]
	sete dl
	test rax, rax
	setne cl
	test dl, cl
	jne .L402d8
	cmp dword ptr [rip + spooner_skipped_count], 0
	je .L40010
	lea rdi, [rip + spooner_first_skipped_name]
	lea rdx, [rip + aMoreThanDEntri]
	mov esi, 128
	mov ecx, 72
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
.L40010:
	test bl, bl
	je .L401d5
	mov r15d, r14d
	lea r13, [rip + maps_data_38e2af8]
	lea rbx, [rip + maps_data_38e4618]
	xor r14d, r14d
	mov qword ptr [rbp - 48], 0
	mov dword ptr [rbp - 64], 0
	mov qword ptr [rbp - 56], r15
	jmp .L40096
.L40041:
	cmp byte ptr [r13], 0
	mov r8, r13
	lea rax, [rip + aNoHashname]
	lea ecx, [r14 + 1]
	mov esi, 128
	lea rdi, [rip + spooner_first_skipped_name]
	lea rdx, [rip + aEntryDSS]
	cmove r8, rax
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
.L40076:
	mov dword ptr [rbp + 4*r14 - 1216], 4294967295
.L40082:
	inc r14
	add r13, 96
	add rbx, 48
	cmp r15, r14
	je .L401eb
.L40096:
	mov r9, qword ptr [rbx + 32]
	test r9, r9
	je .L400c0
	mov eax, dword ptr [rip + spooner_skipped_count]
	lea ecx, [rax + 1]
	mov dword ptr [rip + spooner_skipped_count], ecx
	test eax, eax
	je .L40041
	cmp dword ptr [rip + spooner_first_skipped_name], 1701998445
	jne .L40076
	jmp .L40041
.L400c0:
	vmovups ymm0, ymmword ptr [r13 - 72]
	vmovdqu ymm1, ymmword ptr [r13 - 40]
	vmovdqu ymm2, ymmword ptr [r13 - 8]
	mov edi, dword ptr [rbp - 64]
	mov edx, dword ptr [rbx + 8]
	lea rsi, [rip + spooner_parse_counts]
	movzx r12d, word ptr [r13 - 12]
	movsxd rax, edi
	mov dword ptr [rbp + 4*r14 - 1216], edi
	lea rcx, [rax + 2*rax]
	mov dword ptr [rsi + 4*rax + 15136], edx
	mov rax, qword ptr [rbp - 48]
	shl rcx, 5
	lea r8, [rcx + rsi + 32]
	vmovdqu ymmword ptr [rcx + rsi + 96], ymm2
	vmovdqu ymmword ptr [rcx + rsi + 64], ymm1
	vmovups ymmword ptr [rcx + rsi + 32], ymm0
	mov qword ptr [rbp - 168], r8
	movzx r15d, byte ptr [rcx + rsi + 99]
	lea ecx, [rax + r12]
	mov eax, eax
	add r15d, r15d
	and r15d, 2
	add ecx, r15d
	cmp ecx, 2049
	jb .L40145
	mov byte ptr [r8 + 67], 0
	jmp .L40167
.L40145:
	test r15b, r15b
	je .L40167
	mov rdx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rbx]
	mov r8d, dword ptr [rbx + 4]
	inc edx
	mov dword ptr [rsi + 4*rax + 6944], ecx
	mov dword ptr [rsi + 4*rdx + 6944], r8d
	jmp .L4016a
.L40167:
	xor r15d, r15d
.L4016a:
	inc edi
	lea rax, [rsi + 4*rax]
	mov ecx, r15d
	lea edx, [4*r12]
	mov dword ptr [rbp - 64], edi
	lea rdi, [rax + 4*rcx + 6944]
	movzx eax, word ptr [r13 - 14]
	lea rcx, [rip + spooner_parsed_ids]
	lea rsi, [rcx + 4*rax]
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 168]
	add r12d, r15d
	mov r15, qword ptr [rbp - 56]
	movzx edx, r12w
	mov word ptr [rax + 58], cx
	add ecx, edx
	mov word ptr [rax + 60], r12w
	mov qword ptr [rbp - 48], rcx
	jmp .L40082
.L401c9:
	lea rax, [rip + aBadNeon]
	jmp .L402d8
.L401d5:
	mov dword ptr [rip + spooner_parse_counts], 0
	lea rax, [rip + aNoValidEntry]
	jmp .L402d8
.L401eb:
	mov r9d, dword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 184]
	mov edi, dword ptr [rbp - 68]
	lea r8, [rip + spooner_parse_counts]
	mov dword ptr [rip + spooner_parse_counts], r9d
	test r9d, r9d
	jle .L4023e
	mov eax, r9d
	xor ecx, ecx
	shl rax, 5
	lea rax, [rax + 2*rax]
	jmp .L40224
.L4021b:
	add rcx, 96
	cmp rax, rcx
	je .L4023e
.L40224:
	movsx rdx, byte ptr [rcx + r8 + 98]
	test rdx, rdx
	js .L4021b
	movzx edx, byte ptr [rbp + 4*rdx - 1216]
	mov byte ptr [rcx + r8 + 98], dl
	jmp .L4021b
.L4023e:
	test r9d, r9d
	je .L40289
	mov eax, 0
	mov word ptr [rsi + 80], r9w
	cmp edi, 5
	jne .L40259
	mov rax, qword ptr [rip + maps_long_38731c0]
.L40259:
	mov qword ptr [rsi + 64], rax
	jmp .L40301
.L40262:
	lea rax, [rip + aATagIsNotUnder]
	jmp .L402d8
.L4026b:
	xor ebx, ebx
	jmp .L3ffc8
.L40272:
	lea rax, [rip + aAnEntryIsNotUn]
	jmp .L402d8
.L4027b:
	lea rax, [rip + aTooManyEntries_0]
	jmp .L402d8
.L40284:
	mov rax, rdx
	jmp .L402d8
.L40289:
	lea rax, [rip + aNoValidEntry]
	jmp .L402d8
.L40292:
	lea rax, [rip + aTheRootElement]
	jmp .L402d8
.L4029b:
	inc r8d
.L4029e:
	test r8d, r8d
	je .L402b2
	cmp r8d, 2
	jge .L402ed
.L402a9:
	lea rax, [rip + aTheRootElement_0]
	jmp .L402d8
.L402b2:
	mov edx, dword ptr [rbp - 68]
	lea rax, [rip + aNoVehicle]
	lea rcx, [rip + aNoFavorites]
	cmp edx, 2
	cmove rcx, rax
	cmp edx, 1
	lea rax, [rip + aNoOutfit]
	cmovne rax, rcx
.L402d8:
	add rsp, 1192
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L402ed:
	cmp dword ptr [rbp - 68], 3
	je .L40301
	mov rax, qword ptr [rbp - 184]
	cmp qword ptr [rax + 64], 0
	je .L40305
.L40301:
	xor eax, eax
	jmp .L402d8
.L40305:
	lea rax, [rip + aNoModel]
	jmp .L402d8
.L4030e:
	lea rax, [rip + aCdataDoctypeIs]
	jmp .L402d8
.L40317:
	lea rax, [rip + aAnEndTagDoesNo]
	jmp .L402d8
.L40320:
	lea rax, [rip + aNestedTooDeep]
	jmp .L402d8
.L40329:
	cmp dword ptr [rbp - 68], 4
	jmp .L3f765
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size parse_spooner_xml, . - parse_spooner_xml
.endif

// Hashes the current file path together with a buffer.
.ifndef FROM_C_hash_path_and_bytes
	.section .text.hash_path_and_bytes,"ax",@progbits
	.globl hash_path_and_bytes
	.type hash_path_and_bytes,@function
hash_path_and_bytes:
	movzx ecx, byte ptr [rip + spooner_file_path]
	mov eax, 2166136261
	test cl, cl
	je .L40375
	lea rdx, [rip + maps_data_3872f11]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L40360:
	movzx ecx, cl
	xor ecx, eax
	imul eax, ecx, 16777619
	movzx ecx, byte ptr [rdx]
	inc rdx
	test cl, cl
	jne .L40360
.L40375:
	test rsi, rsi
	je .L40394
	xor ecx, ecx
	.byte 0x0f,0x1f,0x40,0x00
.L40380:
	movzx edx, byte ptr [rdi + rcx]
	inc rcx
	xor edx, eax
	imul eax, edx, 16777619
	cmp rsi, rcx
	jne .L40380
.L40394:
	cmp eax, 1
	adc eax, 0
	ret
	int3
	int3
	int3
	int3
	int3
	.size hash_path_and_bytes, . - hash_path_and_bytes
.endif

// Computes a hash over a record's entries and string data.
.ifndef FROM_C_hash_spooner_record
	.section .text.hash_spooner_record,"ax",@progbits
	.globl hash_spooner_record
	.type hash_spooner_record,@function
hash_spooner_record:
	mov ecx, dword ptr [rdi]
	mov eax, 72
	cmp ecx, 72
	cmovb eax, ecx
	mov edx, eax
	test ecx, ecx
	je .L40402
	mov rsi, rdx
	xor r10d, r10d
	xor r9d, r9d
	shl rsi, 5
	lea r8, [rsi + 2*rsi]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L403d0:
	movzx esi, word ptr [rdi + r9 + 90]
	movzx r11d, word ptr [rdi + r9 + 92]
	add r11d, esi
	mov esi, r10d
	cmp r11d, 2049
	cmovb esi, r11d
	cmp r11d, r10d
	cmovbe esi, r10d
	add r9, 96
	mov r10d, esi
	cmp r8, r9
	jne .L403d0
	jmp .L40404
.L40402:
	xor esi, esi
.L40404:
	shl eax, 5
	mov r9, rdi
	lea eax, [rax + 2*rax]
	lea r8, [rdi + rax + 32]
	mov eax, 2166136261
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L40420:
	movzx r10d, byte ptr [r9]
	inc r9
	xor r10d, eax
	imul eax, r10d, 16777619
	cmp r9, r8
	jb .L40420
	test esi, esi
	je .L40466
	mov esi, esi
	lea r8, [rdi + 6944]
	lea rsi, [rdi + 4*rsi + 6944]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L40450:
	movzx r9d, byte ptr [r8]
	inc r8
	xor r9d, eax
	imul eax, r9d, 16777619
	cmp r8, rsi
	jb .L40450
.L40466:
	test ecx, ecx
	je .L40493
	lea rcx, [rdi + 4*rdx + 15136]
	add rdi, 15136
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L40480:
	movzx edx, byte ptr [rdi]
	inc rdi
	xor edx, eax
	imul eax, edx, 16777619
	cmp rdi, rcx
	jb .L40480
.L40493:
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
	.size hash_spooner_record, . - hash_spooner_record
.endif

// Compares the header fields and names of two records.
.ifndef FROM_C_is_same_record_header
	.section .text.is_same_record_header,"ax",@progbits
	.globl is_same_record_header
	.type is_same_record_header,@function
is_same_record_header:
	xor eax, eax
	movzx ecx, byte ptr [rdi + 83]
	cmp cl, byte ptr [rsi + 83]
	jne .L4050d
	mov rcx, qword ptr [rdi + 64]
	cmp rcx, qword ptr [rsi + 64]
	jne .L4050d
	movzx ecx, word ptr [rdi + 80]
	cmp cx, word ptr [rsi + 80]
	jne .L4050d
	mov ecx, dword ptr [rdi + 76]
	cmp ecx, dword ptr [rsi + 76]
	jne .L4050d
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov edx, 32
	mov r14, rdi
	mov rbx, rsi
	call qword ptr [rip + strncmp_ptr]
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .L40509
	mov rdi, r14
	mov rsi, rbx
	mov edx, 32
	add rdi, 32
	add rsi, 32
	call qword ptr [rip + strncmp_ptr]
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	sete al
.L40509:
	pop rbx
	pop r14
	pop rbp
.L4050d:
	ret
	int3
	int3
	.size is_same_record_header, . - is_same_record_header
.endif

// Sort callback ordering list entries by two names.
.ifndef FROM_C_compare_xml_list_entries
	.section .text.compare_xml_list_entries,"ax",@progbits
	.globl compare_xml_list_entries
	.type compare_xml_list_entries,@function
compare_xml_list_entries:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	.byte 0x67,0xe8,0xdd,0x34,0x03,0x00
	test eax, eax
	je .L4052c
	pop rbx
	pop r14
	pop rbp
	ret
.L4052c:
	add r14, 32
	add rbx, 32
	mov rdi, r14
	mov rsi, rbx
	pop rbx
	pop r14
	pop rbp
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
	int3
	int3
	.size compare_xml_list_entries, . - compare_xml_list_entries
.endif

// Builds the whole XML text of a spooner map or vehicle.
.ifndef FROM_C_build_spooner_xml
	.section .text.build_spooner_xml,"ax",@progbits
	.globl build_spooner_xml
	.type build_spooner_xml,@function
build_spooner_xml:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	movzx ecx, byte ptr [rip + spooner_file_kind]
	lea rax, [rip + aMap]
	lea rdx, [rip + aVehicleBuild]
	lea rsi, [rip + data_a35e90]
	lea rbx, [rip + xml_output_buffer]
	mov rdi, rbx
	cmp rcx, 4
	mov qword ptr [rbp - 48], rcx
	cmove rdx, rax
	lea rax, [rcx + 4*rcx]
	mov r8, qword ptr [rsi + 8*rax + 8]
	mov rcx, qword ptr [rsi + 8*rax]
	lea rsi, [rip + aXmlVersion10En_0]
	xor eax, eax
	mov qword ptr [rbp - 56], r8
	call qword ptr [rip + sprintf_ptr]
	mov r14, qword ptr [rip + stpcpy_ptr]
	movsxd rdi, eax
	lea r15, [rip + dest]
	lea r12, [rip + jpt_40BF4]
	lea r13, [rip + aLt]
	add rdi, rbx
	lea rbx, [rip + aGt]
	jmp .L40bde
	lea rsi, [rip + aQuot]
.L40bd5:
	call r14
	mov rdi, rax
	inc r15
.L40bde:
	movzx eax, byte ptr [r15]
	movzx eax, al
	lea ecx, [rax - 34]
	cmp ecx, 28
	ja .L40c09
	movsxd rcx, dword ptr [r12 + 4*rcx]
	add rcx, r12
	jmp rcx
	lea rsi, [rip + aAmp]
	jmp .L40bd5
	mov rsi, r13
	jmp .L40bd5
	mov rsi, rbx
	jmp .L40bd5
.L40c09:
	test eax, eax
	je .L40c21
	cmp al, 33
	mov ecx, 32
	cmovb eax, ecx
	inc r15
	mov byte ptr [rdi], al
	inc rdi
	jmp .L40bde
.L40c21:
	lea rsi, [rip + aAuthor]
	call qword ptr [rip + stpcpy_ptr]
	lea r15, [rip + buf]
	lea r12, [rip + jpt_40C72]
	lea r13, [rip + aLt]
	lea rbx, [rip + aGt]
	jmp .L40c5c
	mov rdi, rax
	lea rsi, [rip + aQuot]
.L40c56:
	call r14
	inc r15
.L40c5c:
	movzx ecx, byte ptr [r15]
	movzx ecx, cl
	lea edx, [rcx - 34]
	cmp edx, 28
	ja .L40c90
	movsxd rdx, dword ptr [r12 + 4*rdx]
	add rdx, r12
	jmp rdx
	mov rdi, rax
	lea rsi, [rip + aAmp]
	jmp .L40c56
	mov rdi, rax
	mov rsi, r13
	jmp .L40c56
	mov rdi, rax
	mov rsi, rbx
	jmp .L40c56
.L40c90:
	test ecx, ecx
	je .L40ca9
	cmp cl, 33
	mov edx, 32
	cmovb ecx, edx
	inc r15
	mov byte ptr [rax], cl
	inc rax
	jmp .L40c5c
.L40ca9:
	lea rsi, [rip + maps_text_a986ca]
	mov rdi, rax
	call qword ptr [rip + stpcpy_ptr]
	cmp dword ptr [rbp - 48], 4
	jne .L40d27
	vmovss xmm0, dword ptr [rip + maps_int_3876e70]
	vmovss xmm1, dword ptr [rip + maps_int_3876e74]
	vmovss xmm2, dword ptr [rip + maps_int_3876e78]
	lea rsi, [rip + aReferencecoord]
	mov rdi, rax
	mov rbx, rax
	mov al, 3
	vcvtss2sd xmm0, xmm0, xmm0
	vcvtss2sd xmm1, xmm1, xmm1
	vcvtss2sd xmm2, xmm2, xmm2
	call qword ptr [rip + sprintf_ptr]
	mov ecx, eax
	mov rax, rbx
	movsxd rcx, ecx
	add rax, rcx
	cmp dword ptr [rip + spooner_record_buffer], 0
	je .L40e1b
	lea r15, [rip + aPlacement]
	lea r12, [rip + maps_text_aa70f9]
	lea r13, [rip + aPlacement_0]
	jmp .L40d98
.L40d27:
	cmp dword ptr [rip + spooner_record_buffer], 0
	je .L40e05
	cmp dword ptr [rbp - 48], 5
	jne .L40d83
	lea rcx, [rip + maps_text_aa0dea]
	mov rdi, rax
	xor esi, esi
	mov edx, 5
	call write_xml_attachment
	lea rsi, [rip + aSpoonerattachm]
	mov rdi, rax
	call qword ptr [rip + stpcpy_ptr]
	lea r15, [rip + aAttachment]
	lea r12, [rip + maps_text_a8bd63]
	lea r13, [rip + aAttachment_0]
	cmp dword ptr [rip + spooner_record_buffer], 2
	jae .L40dc4
	jmp .L40e05
.L40d83:
	lea r15, [rip + aAttachment]
	lea r12, [rip + maps_text_a8bd63]
	lea r13, [rip + aAttachment_0]
.L40d98:
	mov rdi, rax
	mov rsi, r15
	call r14
	mov rdi, rax
	xor esi, esi
	mov rcx, r12
	mov rdx, qword ptr [rbp - 48]
	call write_xml_attachment
	mov rdi, rax
	mov rsi, r13
	call r14
	cmp dword ptr [rip + spooner_record_buffer], 2
	jb .L40e05
.L40dc4:
	mov ebx, 1
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L40dd0:
	mov rdi, rax
	mov rsi, r15
	call r14
	mov rdi, rax
	mov esi, ebx
	mov rcx, r12
	mov rdx, qword ptr [rbp - 48]
	call write_xml_attachment
	mov rdi, rax
	mov rsi, r13
	call r14
	lea ecx, [rbx + 1]
	cmp ecx, dword ptr [rip + spooner_record_buffer]
	jae .L40e05
	cmp ebx, 71
	mov ebx, ecx
	jb .L40dd0
.L40e05:
	cmp dword ptr [rbp - 48], 5
	jne .L40e1b
	lea rsi, [rip + aSpoonerattachm_0]
	mov rdi, rax
	call qword ptr [rip + stpcpy_ptr]
.L40e1b:
	mov rdx, qword ptr [rbp - 56]
	lea rsi, [rip + aS_2]
	mov rdi, rax
	mov rbx, rax
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	add eax, ebx
	lea rcx, [rip + xml_output_buffer]
	sub eax, ecx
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
	.size build_spooner_xml, . - build_spooner_xml
.endif

// Writes one entity and its properties as XML.
.ifndef FROM_C_write_xml_attachment
	.section .text.write_xml_attachment,"ax",@progbits
	.globl write_xml_attachment
	.type write_xml_attachment,@function
write_xml_attachment:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov eax, esi
	lea r13, [rip + spooner_record_buffer]
	mov r12, rcx
	mov dword ptr [rbp - 76], edx
	mov qword ptr [rbp - 72], rsi
	lea rsi, [rip + aSModelhash0x01]
	mov r15, rdi
	lea rbx, [rax + 2*rax]
	mov qword ptr [rbp - 88], rax
	mov rdx, r12
	mov r8, r12
	shl rbx, 5
	mov rcx, qword ptr [rbx + r13 + 32]
	movzx r9d, byte ptr [rbx + r13 + 94]
	lea rax, [rbx + r13 + 32]
	mov qword ptr [rbp - 56], rax
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	movsxd r14, eax
	add r14, r15
	cmp byte ptr [rbx + r13 + 104], 0
	je .L411e9
	lea rcx, [rbx + r13 + 104]
	lea rsi, [rip + aSHashname23sHa]
	mov rdi, r14
	mov rdx, r12
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	cdqe
	add r14, rax
.L411e9:
	mov rax, qword ptr [rbp - 72]
	mov rbx, qword ptr [rip + sprintf_ptr]
	lea rsi, [rip + aSInitialhandle]
	mov rdi, r14
	mov rdx, r12
	lea ecx, [rax + 1]
	xor eax, eax
	call rbx
	mov r10, rbx
	mov rbx, qword ptr [rbp - 56]
	movsxd r15, eax
	lea r13, [rip + aTrue]
	lea rcx, [rip + aFrozenpos]
	lea rax, [rip + aFalse]
	lea rsi, [rip + aSSSS]
	mov rdx, r12
	add r15, r14
	mov r8, r13
	mov r9, rcx
	mov r14, r10
	mov rdi, r15
	test byte ptr [rbx + 63], 1
	cmove r8, rax
	xor eax, eax
	call r10
	mov r10, r14
	movsxd r14, eax
	lea rcx, [rip + aIsvisible]
	lea r8, [rip + aFalse]
	lea rsi, [rip + aSSSS]
	mov rdx, r12
	add r14, r15
	test byte ptr [rbx + 63], 4
	mov r9, rcx
	mov rdi, r14
	cmove r8, r13
	xor eax, eax
	call r10
	movsxd r15, eax
	lea rcx, [rip + aIsinvincible]
	mov r8, r13
	lea rax, [rip + aFalse]
	lea rsi, [rip + aSSSS]
	mov rdx, r12
	add r15, r14
	test byte ptr [rbx + 63], 8
	mov r9, rcx
	mov rdi, r15
	cmove r8, rax
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	movsxd r14, eax
	mov r10, qword ptr [rip + sprintf_ptr]
	lea rax, [rip + aFalse]
	lea rcx, [rip + aIscollisionpro]
	lea rsi, [rip + aSSSS]
	mov rdx, r12
	add r14, r15
	test byte ptr [rbx + 63], 2
	mov r9, rcx
	mov r15, rbx
	mov rdi, r14
	cmove r13, rax
	xor eax, eax
	mov r8, r13
	call r10
	movsxd rbx, eax
	movzx eax, word ptr [r15 + 56]
	add rbx, r14
	cmp byte ptr [r15 + 62], 3
	setne cl
	cmp ax, 100
	sete dl
	test cl, dl
	jne .L4133d
	movzx eax, ax
	lea rsi, [rip + aSScale2fScale]
	mov rdi, rbx
	mov rdx, r12
	vcvtsi2sd xmm0, xmm15, eax
	vdivsd xmm0, xmm0, qword ptr [rip + long_aee9c8]
	mov al, 1
	call qword ptr [rip + sprintf_ptr]
	cdqe
	add rbx, rax
.L4133d:
	movzx eax, byte ptr [r15 + 69]
	mov r14, r12
	test al, al
	je .L41368
	not al
	lea rsi, [rip + aSOpacitylevelU]
	mov rdi, rbx
	mov rdx, r14
	movzx ecx, al
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	cdqe
	add rbx, rax
.L41368:
	mov eax, dword ptr [rbp - 76]
	mov rcx, qword ptr [rbp - 72]
	xor eax, 5
	or ecx, eax
	setne r12b
	jne .L413c3
	test byte ptr [rip + maps_byte_3876e64], 1
	lea rcx, [rip + aTrue]
	lea rax, [rip + aFalse]
	mov r9d, 100
	lea rsi, [rip + aSPlayerinvisib]
	mov rdi, rbx
	mov rdx, r14
	mov r8, r14
	cmove rcx, rax
	mov eax, dword ptr [rip + spooner_attachment_index]
	cmp eax, 100
	cmovb r9d, eax
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	cdqe
	add rbx, rax
.L413c3:
	movzx eax, byte ptr [r15 + 62]
	mov byte ptr [rbp - 41], r12b
	cmp al, 2
	jne .L4147d
	movzx ecx, byte ptr [r15 + 65]
	lea rsi, [rip + aSVehicleproper]
	mov rdi, rbx
	mov rdx, r14
	xor eax, eax
	mov r12, r14
	call qword ptr [rip + sprintf_ptr]
	movsxd r13, eax
	add r13, rbx
	cmp word ptr [r15 + 60], 0
	je .L41455
	lea rbx, [rip + aSPartHash0x08x]
	xor r14d, r14d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L41410:
	movzx eax, word ptr [r15 + 58]
	lea ecx, [r14 + rax]
	cmp ecx, 2048
	jae .L41455
	add rax, r14
	lea rcx, [rip + spooner_record_buffer]
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r12
	mov ecx, dword ptr [rcx + 4*rax + 6944]
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	movzx ecx, word ptr [r15 + 60]
	cdqe
	inc r14
	add r13, rax
	cmp r14d, ecx
	jb .L41410
.L41455:
	lea rsi, [rip + aSVehicleproper_0]
	mov rdi, r13
	mov rdx, r12
	xor eax, eax
	mov r14, r12
	call qword ptr [rip + sprintf_ptr]
	movsxd rbx, eax
	movzx eax, byte ptr [r15 + 62]
	movzx r12d, byte ptr [rbp - 41]
	add rbx, r13
.L4147d:
	mov qword ptr [rbp - 64], r14
	cmp al, 1
	jne .L416db
	cmp byte ptr [r15 + 68], 0
	jne .L414a9
	mov rcx, qword ptr [rbp - 88]
	lea rax, [rip + spooner_record_buffer]
	cmp dword ptr [rax + 4*rcx + 15136], 0
	je .L418a9
.L414a9:
	movzx eax, word ptr [r15 + 58]
	movzx edx, word ptr [r15 + 60]
	xor ecx, ecx
	mov r14d, 0
	mov r12, qword ptr [rbp - 64]
	lea rsi, [rip + aSPedproperties]
	mov rdi, rbx
	cmp eax, 2049
	cmovb r14d, eax
	add eax, edx
	cmp eax, 2049
	cmovae edx, ecx
	xor eax, eax
	mov dword ptr [rbp - 72], edx
	mov rdx, r12
	call qword ptr [rip + sprintf_ptr]
	mov rcx, qword ptr [rbp - 88]
	movsxd r13, eax
	lea rax, [rip + spooner_record_buffer]
	add r13, rbx
	mov ecx, dword ptr [rax + 4*rcx + 15136]
	test ecx, ecx
	je .L41520
	lea rsi, [rip + aSScenariopoint]
	mov rdi, r13
	mov rdx, r12
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	cdqe
	add r13, rax
.L41520:
	movzx eax, byte ptr [r15 + 68]
	cmp eax, 1
	je .L41538
	cmp eax, 2
	jne .L41553
	lea rsi, [rip + aSRelationshipE]
	jmp .L4153f
.L41538:
	lea rsi, [rip + aSRelationshipA]
.L4153f:
	mov rdx, qword ptr [rbp - 64]
	mov rdi, r13
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	cdqe
	add r13, rax
.L41553:
	test byte ptr [r15 + 67], 1
	lea rax, [rip + spooner_record_buffer]
	lea r12, [rax + 4*r14 + 6944]
	jne .L4157d
	mov r14, qword ptr [rbp - 64]
	mov ebx, dword ptr [rbp - 72]
	test ebx, ebx
	jg .L41624
	jmp .L416bb
.L4157d:
	mov r14, qword ptr [rbp - 64]
	mov eax, dword ptr [r12 + 4]
	mov r8d, dword ptr [r12]
	mov rbx, qword ptr [rip + sprintf_ptr]
	lea rsi, [rip + aSAnimactiveTru]
	mov rdi, r13
	mov dword ptr [rsp], eax
	mov rdx, r14
	mov rcx, r14
	mov r9, r14
	xor eax, eax
	call rbx
	mov qword ptr [rbp - 88], r12
	movsxd r12, eax
	movzx eax, byte ptr [r15 + 67]
	lea rcx, [rip + aTrue]
	lea rsi, [rip + maps_data_b05004]
	mov r8, r14
	add r12, r13
	mov rdi, r12
	movzx edx, al
	test al, 2
	lea rax, [rip + aFalse]
	cmove rcx, rax
	mov eax, 514
	bextr eax, edx, eax
	mov edx, 0
	cmp eax, 3
	cmove eax, edx
	mov rdx, r14
	movsxd r9, dword ptr [rsi + 4*rax]
	xor eax, eax
	add r9, rsi
	lea rsi, [rip + aSAnimloopSAnim]
	call rbx
	movsxd r13, eax
	mov ebx, dword ptr [rbp - 72]
	add r13, r12
	mov r12, qword ptr [rbp - 88]
	add ebx, -2
	add r12, 8
	test ebx, ebx
	jle .L416bb
.L41624:
	mov ecx, dword ptr [r12]
	lea rsi, [rip + aSOutfitBase0x0]
	mov rdi, r13
	mov rdx, r14
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	movsxd r15, eax
	add r15, r13
	cmp ebx, 3
	jb .L41693
	mov eax, ebx
	mov rbx, r14
	mov r13d, 2
	mov r14, r12
	mov qword ptr [rbp - 72], rax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L41660:
	mov ecx, dword ptr [r14 + 4*r13 - 4]
	mov r8d, dword ptr [r14 + 4*r13]
	mov rdi, r15
	lea rsi, [rip + aSItemHash0x08x]
	mov rdx, rbx
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	movsxd r12, eax
	add r13, 2
	add r12, r15
	mov r15, r12
	cmp r13, qword ptr [rbp - 72]
	jb .L41660
	jmp .L41699
.L41693:
	mov r12, r15
	mov rbx, r14
.L41699:
	lea rsi, [rip + aSOutfit]
	mov rdi, r12
	mov rdx, rbx
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	mov r15, qword ptr [rbp - 56]
	movsxd r13, eax
	mov r14, rbx
	add r13, r12
.L416bb:
	lea rsi, [rip + aSPedproperties_0]
	mov rdi, r13
	mov rdx, r14
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	movzx r12d, byte ptr [rbp - 41]
	movsxd rbx, eax
	add rbx, r13
.L416db:
	test r12b, r12b
	je .L41ae7
.L416e4:
	mov r13, qword ptr [rip + stpcpy_ptr]
	mov rdi, rbx
	mov rsi, r14
	call r13
	lea rsi, [rip + aPositionrotati]
	mov rdi, rax
	call r13
	vmovss xmm0, dword ptr [r15 + 8]
	mov rbx, qword ptr [rip + sprintf_ptr]
	lea r12, [rip + aS4fS]
	lea rcx, [rip + maps_text_a79b36]
	mov r14, rax
	mov rdi, rax
	mov al, 1
	mov rsi, r12
	mov rdx, rcx
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	movsxd r15, eax
	mov rax, qword ptr [rbp - 56]
	lea rcx, [rip + aY_0]
	mov rsi, r12
	add r15, r14
	mov rdx, rcx
	mov rdi, r15
	vmovss xmm0, dword ptr [rax + 12]
	mov al, 1
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	movsxd r14, eax
	mov rax, qword ptr [rbp - 56]
	lea rcx, [rip + aZ_4]
	mov rsi, r12
	add r14, r15
	mov rdx, rcx
	mov rdi, r14
	vmovss xmm0, dword ptr [rax + 16]
	mov al, 1
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	movsxd r15, eax
	mov rax, qword ptr [rbp - 56]
	lea rcx, [rip + aPitch]
	mov rsi, r12
	add r15, r14
	mov rdx, rcx
	mov rdi, r15
	vmovss xmm0, dword ptr [rax + 20]
	mov al, 1
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	movsxd r14, eax
	mov rax, qword ptr [rbp - 56]
	lea rcx, [rip + aRoll]
	mov rsi, r12
	add r14, r15
	mov rdx, rcx
	mov rdi, r14
	vmovss xmm0, dword ptr [rax + 24]
	mov al, 1
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	movsxd r15, eax
	mov rax, qword ptr [rbp - 56]
	lea rcx, [rip + aYaw]
	mov rsi, r12
	mov r12, r13
	add r15, r14
	mov rdx, rcx
	mov r14, rbx
	mov rdi, r15
	vmovss xmm0, dword ptr [rax + 28]
	mov al, 1
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	movsxd rdi, eax
	lea rsi, [rip + aPositionrotati_0]
	add rdi, r15
	mov r15, qword ptr [rbp - 56]
	call r13
	test byte ptr [r15 + 63], 32
	movsx ecx, byte ptr [r15 + 66]
	mov rbx, rax
	jne .L41870
	mov r13, qword ptr [rbp - 64]
	cmp cl, -1
	je .L4188a
	lea rsi, [rip + aSAttachmentIsa]
	mov rdi, rbx
	mov rcx, r13
	mov rdx, r13
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	cdqe
	add rbx, rax
	movzx eax, byte ptr [r15 + 66]
	cmp eax, 253
	je .L418e1
	cmp eax, 254
	jne .L418d7
	mov dword ptr [rbx + 3], 5391705
	mov dword ptr [rbx], 1497451600
	mov eax, 6
	jmp .L4190e
.L41870:
	mov rdx, qword ptr [rbp - 64]
	inc ecx
	lea rsi, [rip + aSTowedbyDTowed]
	mov rdi, rbx
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	jmp .L4189f
.L4188a:
	lea rsi, [rip + aSAttachmentIsa_0]
	mov rdi, rbx
	mov rdx, r13
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
.L4189f:
	cdqe
	add rbx, rax
	jmp .L41ae7
.L418a9:
	movzx eax, word ptr [r15 + 60]
	test eax, eax
	je .L418c5
	movzx ecx, word ptr [r15 + 58]
	add ecx, eax
	cmp ecx, 2048
	jbe .L414a9
.L418c5:
	mov r14, qword ptr [rbp - 64]
	test r12b, r12b
	je .L41ae7
	jmp .L416e4
.L418d7:
	cmp dword ptr [rbp - 76], 5
	jne .L418f5
	test al, al
	jne .L418f5
.L418e1:
	movabs rax, 19505625269028182
	mov qword ptr [rbx], rax
	mov eax, 7
	jmp .L4190e
.L418f5:
	movsx edx, al
	lea rsi, [rip + aD_0]
	mov rdi, rbx
	xor eax, eax
	inc edx
	call qword ptr [rip + sprintf_ptr]
	cdqe
.L4190e:
	add rbx, rax
	lea rsi, [rip + aAttachedto]
	mov rdi, rbx
	call qword ptr [rip + stpcpy_ptr]
	mov rcx, qword ptr [rbp - 56]
	mov r15, rax
	mov rbx, r13
	test byte ptr [rcx + 63], 64
	je .L4194a
	mov rdi, r15
	mov rsi, rbx
	call r12
	lea rsi, [rip + aAttachedtotrai_4]
	mov rdi, rax
	call r12
	mov r15, rax
.L4194a:
	mov rax, qword ptr [rbp - 56]
	lea rcx, [rip + spooner_record_buffer]
	movsx eax, byte ptr [rax + 66]
	cmp eax, -2
	jne .L4199a
.L4195e:
	mov r13, qword ptr [rbp - 56]
	xor ecx, ecx
	lea rdx, [rip + maps_data_b04fec]
	lea rsi, [rip + aSBoneSBone]
	mov rdi, r15
	mov eax, dword ptr [r13 + 64]
	cmp al, 6
	cmovae eax, ecx
	movzx eax, al
	movsxd rcx, dword ptr [rdx + 4*rax]
	xor eax, eax
	add rcx, rdx
	mov rdx, rbx
	call qword ptr [rip + sprintf_ptr]
	cdqe
	add r15, rax
	jmp .L419bb
.L4199a:
	test al, al
	js .L419b7
	cmp dword ptr [rip + spooner_record_buffer], eax
	jbe .L419b7
	mov eax, eax
	lea rax, [rax + 2*rax]
	shl rax, 5
	cmp byte ptr [rax + rcx + 94], 1
	je .L4195e
.L419b7:
	mov r13, qword ptr [rbp - 56]
.L419bb:
	test byte ptr [r13 + 63], 16
	lea rcx, [rip + aTrue]
	lea rax, [rip + aFalse]
	lea rsi, [rip + aSCollisionwhil]
	mov rdi, r15
	mov rdx, rbx
	mov r8, rbx
	cmove rcx, rax
	xor eax, eax
	call r14
	vmovss xmm0, dword ptr [r13 + 32]
	movsxd r12, eax
	mov rbx, r14
	lea r14, [rip + aS4fS]
	lea rcx, [rip + maps_text_a79b36]
	mov al, 1
	add r12, r15
	mov rsi, r14
	mov rdx, rcx
	mov rdi, r12
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	vmovss xmm0, dword ptr [r13 + 36]
	movsxd r15, eax
	lea rcx, [rip + aY_0]
	mov rsi, r14
	mov al, 1
	add r15, r12
	mov rdx, rcx
	mov rdi, r15
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	vmovss xmm0, dword ptr [r13 + 40]
	movsxd r12, eax
	lea rcx, [rip + aZ_4]
	mov rsi, r14
	mov al, 1
	add r12, r15
	mov rdx, rcx
	mov rdi, r12
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	vmovss xmm0, dword ptr [r13 + 44]
	movsxd r15, eax
	lea rcx, [rip + aPitch]
	mov rsi, r14
	mov al, 1
	add r15, r12
	mov rdx, rcx
	mov rdi, r15
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	vmovss xmm0, dword ptr [r13 + 48]
	movsxd r12, eax
	lea rcx, [rip + aRoll]
	mov rsi, r14
	mov al, 1
	add r12, r15
	mov rdx, rcx
	mov rdi, r12
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	vmovss xmm0, dword ptr [r13 + 52]
	movsxd r15, eax
	lea rcx, [rip + aYaw]
	mov rsi, r14
	mov al, 1
	add r15, r12
	mov rdx, rcx
	mov rdi, r15
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	mov rdx, qword ptr [rbp - 64]
	movsxd r14, eax
	lea rsi, [rip + aSAttachment]
	xor eax, eax
	add r14, r15
	mov rdi, r14
	call rbx
	movsxd rbx, eax
	add rbx, r14
.L41ae7:
	mov rax, rbx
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
	int3
	int3
	.size write_xml_attachment, . - write_xml_attachment
.endif

// Checks whether another XML file in a folder already uses a name.
.ifndef FROM_C_is_xml_name_taken
	.section .text.is_xml_name_taken,"ax",@progbits
	.globl is_xml_name_taken
	.type is_xml_name_taken,@function
is_xml_name_taken:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 600
	mov eax, edi
	lea rcx, [rip + data_a35e90]
	lea r14, [rbp - 384]
	mov r12, rsi
	mov dword ptr [rbp - 48], edi
	lea rdx, [rip + aSS]
	mov esi, 200
	xor ebx, ebx
	lea rax, [rax + 4*rax]
	mov rdi, r14
	mov r8, qword ptr [rcx + 8*rax]
	lea rcx, [rip + aDataLeonidaXml]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r14
	call qword ptr [rip + opendir_ptr]
	test rax, rax
	je .L41b85
	mov rdi, rax
	mov r15, rax
	mov qword ptr [rbp - 56], r12
	call qword ptr [rip + readdir_ptr]
	test rax, rax
	je .L41d64
	mov rbx, qword ptr [rip + strlen_ptr]
	mov r12, rax
	jmp .L41bc5
.L41b85:
	call qword ptr [rip + __error_ptr]
	sub ebx, dword ptr [rax]
	jmp .L41d6f
.L41b92:
	mov rsi, qword ptr [rbp - 56]
	lea rdi, [rbp - 144]
	.byte 0x67,0xe8,0x5d,0x1e,0x03,0x00
	test eax, eax
	je .L41d83
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L41bb0:
	mov rdi, r15
	call qword ptr [rip + readdir_ptr]
	mov r12, rax
	test rax, rax
	je .L41d64
.L41bc5:
	lea r13, [r12 + 8]
	mov rdi, r13
	call rbx
	cmp byte ptr [r12 + 8], 46
	mov r14, rax
	lea rcx, [r14 - 201]
	sete al
	cmp rcx, -196
	setb cl
	or cl, al
	jne .L41bb0
	lea rdi, [r13 + r14 - 4]
	lea rsi, [rip + aXml]
	.byte 0x67,0xe8,0xfe,0x1d,0x03,0x00
	test eax, eax
	jne .L41bb0
	lea r12, [rbp - 640]
	mov esi, 256
	lea rdx, [rip + aSS]
	lea rcx, [rbp - 384]
	mov r8, r13
	xor eax, eax
	mov rdi, r12
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r12
	lea rsi, [rip + spooner_file_path]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .L41bb0
	lea rdi, [rbp - 640]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L41c96
	mov esi, 1
	mov edx, 393217
	lea rdi, [rip + xml_read_buffer]
	mov rcx, rax
	mov rbx, rax
	call qword ptr [rip + fread_ptr]
	mov rcx, qword ptr [rip + __isthreaded_ptr]
	mov r12, rax
	cmp dword ptr [rcx], 0
	je .L41cb8
	mov rdi, rbx
	call qword ptr [rip + ferror_ptr]
	jmp .L41cc3
.L41c96:
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	mov rbx, qword ptr [rip + strlen_ptr]
	jne .L41bb0
	xor r12d, r12d
	lea rdi, [rip + xml_read_buffer]
	jmp .L41cf9
.L41cb8:
	mov eax, 262
	bextr eax, dword ptr [rbx + 16], eax
.L41cc3:
	mov rdi, rbx
	mov dword ptr [rbp - 44], eax
	call qword ptr [rip + fclose_ptr]
	mov rbx, qword ptr [rip + strlen_ptr]
	cmp r12, 393216
	ja .L41bb0
	cmp dword ptr [rbp - 44], 0
	jne .L41bb0
	lea rdi, [rip + xml_read_buffer]
	mov byte ptr [r12 + rdi], 0
.L41cf9:
	mov edx, dword ptr [rbp - 48]
	mov rsi, r12
	lea rcx, [rbp - 144]
	lea r8, [rip + maps_data_39b3890]
	call parse_spooner_xml
	test rax, rax
	jne .L41bb0
	cmp byte ptr [rbp - 144], 0
	jne .L41b92
	add r14d, -4
	lea r12, [rbp - 176]
	mov esi, 32
	lea rdx, [rip + aS_1]
	mov r8, r13
	xor eax, eax
	mov rdi, r12
	mov ecx, r14d
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rbp - 144]
	mov rsi, r12
	call sanitize_display_name
	jmp .L41b92
.L41d64:
	mov rdi, r15
	call qword ptr [rip + closedir_ptr]
	xor ebx, ebx
.L41d6f:
	mov eax, ebx
	add rsp, 600
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L41d83:
	mov rdi, r15
	call qword ptr [rip + closedir_ptr]
	mov ebx, 1
	jmp .L41d6f
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size is_xml_name_taken, . - is_xml_name_taken
.endif

// Stats the current XML file and hashes its content.
.ifndef FROM_C_hash_xml_file
	.section .text.hash_xml_file,"ax",@progbits
	.globl hash_xml_file
	.type hash_xml_file,@function
hash_xml_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 4232
	mov r14, rdi
	mov rbx, rsi
	lea rdi, [rip + spooner_file_path]
	mov rsi, r14
	call qword ptr [rip + lstat_ptr]
	test eax, eax
	je .L41de0
.L41dce:
	call qword ptr [rip + __error_ptr]
	mov rcx, rax
	xor eax, eax
	sub eax, dword ptr [rcx]
	jmp .L41edf
.L41de0:
	cmp word ptr [r14 + 8], 36863
	mov eax, 4294967274
	jg .L41edf
	lea rdi, [rip + spooner_file_path]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L41dce
	lea rdi, [rbp - 4272]
	mov esi, 1
	mov edx, 4096
	mov rcx, rax
	mov r15, rax
	mov qword ptr [rbp - 48], r14
	mov qword ptr [rbp - 56], rbx
	movabs r13, -3750763034362895579
	call qword ptr [rip + fread_ptr]
	test rax, rax
	je .L41e9f
	mov r14, qword ptr [rip + fread_ptr]
	movabs rbx, 1099511628211
	lea r12, [rbp - 4272]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L41e60:
	xor ecx, ecx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L41e70:
	movzx edx, byte ptr [rbp + rcx - 4272]
	inc rcx
	xor r13, rdx
	imul r13, rbx
	cmp rax, rcx
	jne .L41e70
	mov esi, 1
	mov edx, 4096
	mov rdi, r12
	mov rcx, r15
	call r14
	test rax, rax
	jne .L41e60
.L41e9f:
	mov rax, qword ptr [rip + __isthreaded_ptr]
	mov rbx, qword ptr [rbp - 56]
	mov r14, qword ptr [rbp - 48]
	cmp dword ptr [rax], 0
	je .L41ec1
	mov rdi, r15
	call qword ptr [rip + ferror_ptr]
	mov r12d, eax
	jmp .L41ecc
.L41ec1:
	mov eax, 262
	bextr r12d, dword ptr [r15 + 16], eax
.L41ecc:
	mov rdi, r15
	call qword ptr [rip + fclose_ptr]
	mov eax, 4294967291
	test r12d, r12d
	je .L41ef4
.L41edf:
	add rsp, 4232
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L41ef4:
	lea rdi, [rip + spooner_file_path]
	lea rsi, [rbp - 176]
	call qword ptr [rip + lstat_ptr]
	test eax, eax
	jne .L41dce
	cmp word ptr [rbp - 168], 36863
	mov eax, 4294967226
	jg .L41edf
	mov ecx, dword ptr [r14]
	cmp ecx, dword ptr [rbp - 176]
	jne .L41edf
	mov ecx, dword ptr [r14 + 4]
	cmp ecx, dword ptr [rbp - 172]
	jne .L41edf
	mov rcx, qword ptr [r14 + 72]
	cmp rcx, qword ptr [rbp - 104]
	jne .L41edf
	vmovups ymm0, ymmword ptr [rbp - 176]
	vmovups ymm1, ymmword ptr [rbp - 144]
	vmovups ymm2, ymmword ptr [rbp - 112]
	vmovups ymm3, ymmword ptr [rbp - 88]
	xor eax, eax
	vmovups ymmword ptr [r14 + 88], ymm3
	vmovups ymmword ptr [r14 + 64], ymm2
	vmovups ymmword ptr [r14 + 32], ymm1
	vmovups ymmword ptr [r14], ymm0
	mov qword ptr [rbx], r13
	jmp .L41edf
	int3
	int3
	int3
	int3
	.size hash_xml_file, . - hash_xml_file
.endif

// Lists, loads, saves, renames and deletes spooner XML files for the menu.
.ifndef FROM_C_handle_spooner_file_request_a3100
	.section .text.handle_spooner_file_request_a3100,"ax",@progbits
	.globl handle_spooner_file_request_a3100
	.type handle_spooner_file_request_a3100,@function
handle_spooner_file_request_a3100:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov r15, rcx
	mov r14d, edx
	mov r12, rsi
	mov ebx, edi
	lea r13, [rsi + 16]
	je .La3145
	lea rsi, [rip + block_463cf10]
	mov rdi, r13
	mov edx, 88
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .La3163
	jmp .La316e
.La3145:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + block_463cf10]
	mov rsi, r13
	mov ecx, 88
	call read_game_memory_81670
	test eax, eax
	je .La316e
.La3163:
	mov r15d, 4294967291
	jmp .La377f
.La316e:
	mov qword ptr [rbp - 48], r12
	movzx r12d, byte ptr [rip + spooner_file_kind_v1003]
	mov qword ptr [rbp - 72], r15
	mov r15d, 4294967274
	lea eax, [r12 - 6]
	cmp al, -5
	jb .La377f
	cmp r12b, 4
	mov eax, 35176
	mov ecx, 19752
	cmovae ecx, eax
	cmp r14d, ecx
	jne .La377f
	movzx eax, r12b
	lea rcx, [rip + data_a39360]
	lea r14, [rip + spooner_folder_path_v1003]
	lea rdx, [rip + aDataLeonidaXml_2]
	mov esi, 96
	mov byte ptr [rip + maps_data_463cf4f], 0
	mov byte ptr [rip + maps_data_463cf2f], 0
	mov qword ptr [rbp - 80], 0
	mov qword ptr [rbp - 64], rax
	lea rax, [rax + 4*rax]
	mov rdi, r14
	mov rcx, qword ptr [rcx + 8*rax]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov r15, qword ptr [rip + mkdir_ptr]
	lea rdi, [rip + aDataLeonidaXml]
	mov esi, 511
	call r15
	lea rdi, [rip + aDataLeonidaXml_3]
	mov esi, 511
	call r15
	mov rdi, r14
	mov esi, 511
	call r15
	cmp ebx, 14
	jne .La3310
	mov rbx, r12
	cmp r12b, 3
	jne .La3242
	mov eax, dword ptr [rip + spooner_attachment_value_v1003]
	mov qword ptr [rbp - 80], rax
.La3242:
	lea rax, [rip + spooner_entry_ids_v1003]
	lea rcx, [rbp - 56]
	lea r8, [rbp - 52]
	xor esi, esi
	xor edx, edx
	xor r9d, r9d
	mov rdi, qword ptr [rbp - 64]
	mov qword ptr [rsp + 8], rax
	lea rax, [rip + block_463cf10]
	mov qword ptr [rsp], rax
	call list_xml_records_a78c0
	test eax, eax
	jle .La33ac
	movzx edx, word ptr [rip + spooner_entry_count_v1003]
	lea rdi, [rip + aHelperReadSUEn]
	lea rsi, [rip + spooner_file_path_v1003]
	xor eax, eax
	xor r14d, r14d
	call log_printf_7eef0
	cmp bl, 4
	jb .La33d5
	mov edx, dword ptr [rip + spooner_skipped_count_v1003]
	mov r14, qword ptr [rbp - 72]
	test edx, edx
	je .La32cb
	lea rdi, [rip + aHelperSUEntrie]
	lea rsi, [rip + spooner_file_path_v1003]
	lea rcx, [rip + spooner_first_skipped_name_v1003]
	xor eax, eax
	call log_printf_7eef0
.La32cb:
	lea rsi, [rip + block_463cf10]
	mov rdi, r13
	mov edx, 88
	mov dword ptr [r14], 35176
	call write_menu_memory_947c0
	mov r15d, 4294967291
	test eax, eax
	jne .La377f
	mov rdi, qword ptr [rbp - 48]
	lea rsi, [rip + spooner_parse_counts_v1003]
	mov edx, 15424
	add rdi, 19752
	jmp .La36d0
.La3310:
	cmp r12b, 4
	setb al
	cmp ebx, 15
	setne cl
	or cl, al
	jne .La3357
	mov rax, qword ptr [rbp - 48]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov r13, r12
	lea rax, [rax + 19752]
	je .La349e
	lea rsi, [rip + spooner_record_buffer_v1003]
	mov rdi, rax
	mov edx, 15424
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .La34b8
.La3357:
	cmp ebx, 15
	jne .La3456
	mov rax, qword ptr [rbp - 48]
	mov r13, r12
	cmp r12b, 3
	ja .La34ea
	movzx edx, word ptr [rip + spooner_entry_count_v1003]
	cmp edx, 256
	ja .La3163
	test edx, edx
	je .La34ea
	lea rdi, [rax + 104]
	shl edx, 3
	lea rsi, [rip + spooner_entry_ids_v1003]
	call read_menu_memory_908c0
	test eax, eax
	jne .La3163
	jmp .La34ea
.La33ac:
	mov r15d, eax
	jne .La377f
.La33b5:
	lea rdi, [rip + aHelperSThatFil]
	lea rsi, [rip + spooner_folder_path_v1003]
	xor eax, eax
	call log_printf_7eef0
	mov r15d, 4294967293
	jmp .La377f
.La33d5:
	movzx r12d, word ptr [rip + spooner_entry_count_v1003]
	mov rbx, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 72]
	lea rsi, [rip + block_463cf10]
	mov rdi, r13
	mov edx, 88
	mov eax, r12d
	mov dword ptr [rip + spooner_attachment_value_v1003], ebx
	sub eax, ebx
	cmovb eax, r14d
	mov r14d, 256
	cmp eax, 256
	cmovb r14d, eax
	lea eax, [8*r14 + 104]
	mov dword ptr [rcx], eax
	call write_menu_memory_947c0
	mov r15d, 4294967291
	test eax, eax
	jne .La377f
	cmp ebx, r12d
	jae .La36ee
	mov rdi, qword ptr [rbp - 48]
	mov eax, ebx
	lea rcx, [rip + spooner_entry_ids_v1003]
	shl r14d, 3
	lea rsi, [rcx + 8*rax]
	add rdi, 104
	jmp .La36cd
.La3456:
	mov r13, r12
	cmp ebx, 19
	je .La36f6
	cmp ebx, 16
	jne .La355f
	call delete_spooner_file_a8aa0
	cmp eax, -3
	je .La33b5
	mov r15d, eax
	test eax, eax
	jne .La354c
	lea rdi, [rip + aHelperDeletedS]
	lea rsi, [rip + spooner_file_path_v1003]
	xor eax, eax
	call log_printf_7eef0
	jmp .La355f
.La349e:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + spooner_record_buffer_v1003]
	mov rsi, rax
	mov ecx, 15424
	call read_game_memory_81670
.La34b8:
	test eax, eax
	jne .La3163
	mov rdi, qword ptr [rbp - 64]
	call validate_spooner_record_a7fc0
	test eax, eax
	je .La34ea
	mov r15d, eax
	lea rdi, [rip + aHelperSTheMenu]
	lea rsi, [rip + spooner_folder_path_v1003]
	xor eax, eax
	call log_printf_7eef0
	jmp .La377f
.La34ea:
	call save_spooner_file_a8480
	test eax, eax
	js .La3549
	lea rax, [rip + aHelperWrittenS]
	lea rdi, [rip + aHelperAlreadyS]
	lea rsi, [rip + spooner_file_path_v1003]
	cmove rdi, rax
	xor eax, eax
	call log_printf_7eef0
	movabs rax, 31093567915781749
	cmp qword ptr [rip + block_463cf30], rax
	je .La355f
	lea r14, [rip + block_463cf30]
	mov rdi, r14
	call qword ptr [rip + strlen_ptr]
	lea rdi, [rip + aDataLeonidaCon_15]
	mov rsi, r14
	mov edx, eax
	call write_file_atomically_93410
	jmp .La355f
.La3549:
	mov r15d, eax
.La354c:
	cmp r15d, -3
	je .La377f
	test r15d, r15d
	jne .La375c
.La355f:
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rip + maps_int_4644f70]
	lea r9, [rip + maps_int_4649530]
	lea rcx, [rbp - 56]
	lea r8, [rbp - 52]
	mov edx, 200
	vmovups xmmword ptr [rsp], xmm0
	mov rdi, qword ptr [rbp - 64]
	call list_xml_records_a78c0
	mov r12d, eax
	test eax, eax
	js .La36e6
	mov r14d, dword ptr [rbp - 52]
	test r14d, r14d
	je .La35bf
	lea rdi, [rip + aHelperSDFileSS]
	lea rsi, [rip + spooner_folder_path_v1003]
	lea rcx, [rip + maps_int_4649530]
	mov edx, r14d
	xor eax, eax
	call log_printf_7eef0
.La35bf:
	mov r15d, dword ptr [rbp - 56]
	cmp r15d, r12d
	jle .La35e3
	lea rdi, [rip + aHelperSDFilesT]
	lea rsi, [rip + spooner_folder_path_v1003]
	mov edx, r15d
	mov ecx, r12d
	xor eax, eax
	call log_printf_7eef0
.La35e3:
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + aDataLeonidaCon_15]
	lea rsi, [rip + aRb]
	mov dword ptr [rip + maps_int_463cf00], 826753356
	mov dword ptr [rip + maps_int_463cf04], r12d
	mov dword ptr [rip + maps_int_463cf08], r14d
	mov dword ptr [rip + maps_int_463cf0c], r15d
	vmovups ymmword ptr [rip + maps_data_463cf48], ymm0
	vmovups ymmword ptr [rip + block_463cf10], ymm0
	vmovups ymmword ptr [rip + block_463cf30], ymm0
	mov byte ptr [rip + spooner_file_kind_v1003], r13b
	vzeroupper
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .La3682
	lea r14, [rbp - 112]
	vxorps xmm0, xmm0, xmm0
	mov esi, 1
	mov edx, 31
	mov rcx, rax
	mov r15, rax
	mov rdi, r14
	vmovups ymmword ptr [rbp - 112], ymm0
	vzeroupper
	call qword ptr [rip + fread_ptr]
	mov rdi, r15
	call qword ptr [rip + fclose_ptr]
	lea rdi, [rip + block_463cf30]
	mov rsi, r14
	call sanitize_display_name_a64e0
.La3682:
	imul r14d, r12d, 88
	mov rcx, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 48]
	lea rsi, [rip + maps_int_463cf00]
	mov edx, 104
	lea eax, [r14 + 2152]
	mov dword ptr [rcx], eax
	call write_menu_memory_947c0
	mov r15d, 4294967291
	test eax, eax
	jne .La377f
	test r12d, r12d
	je .La36ee
	mov rdi, qword ptr [rbp - 48]
	lea rsi, [rip + maps_int_4644f70]
	add rdi, 2152
.La36cd:
	mov edx, r14d
.La36d0:
	call write_menu_memory_947c0
	xor ecx, ecx
	test eax, eax
	sete cl
	lea r15d, [rcx + 4*rcx - 5]
	jmp .La377f
.La36e6:
	mov r15d, r12d
	jmp .La377f
.La36ee:
	xor r15d, r15d
	jmp .La377f
.La36f6:
	mov rax, qword ptr [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 112]
	mov edx, 32
	vmovups ymmword ptr [rbp - 112], ymm0
	lea rdi, [rax + 104]
	vzeroupper
	call read_menu_memory_908c0
	test eax, eax
	jne .La3163
	lea rdi, [rbp - 112]
	mov byte ptr [rbp - 81], 0
	call rename_spooner_file_a8b10
	mov r15d, eax
	cmp eax, -3
	je .La3791
	test r15d, r15d
	jne .La354c
	lea rdi, [rip + aHelperRenamedS]
	lea rsi, [rip + spooner_file_path_v1003]
	lea rdx, [rbp - 112]
	xor eax, eax
	call log_printf_7eef0
	jmp .La354c
.La375c:
	mov ecx, r15d
	lea rdi, [rip + aHelperSOpUErrn]
	lea rsi, [rip + spooner_folder_path_v1003]
	lea r8, [rip + spooner_file_path_v1003]
	mov edx, ebx
	xor eax, eax
	neg ecx
	call log_printf_7eef0
.La377f:
	mov eax, r15d
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La3791:
	lea rdi, [rip + aHelperSThatFil_0]
	lea rsi, [rip + spooner_folder_path_v1003]
	xor eax, eax
	call log_printf_7eef0
	jmp .La354c
	int3
	int3
	int3
	int3
	int3
	.size handle_spooner_file_request_a3100, . - handle_spooner_file_request_a3100
.endif

// Scans one XML category folder and builds its list or loads one record.
.ifndef FROM_C_list_xml_records_a78c0
	.section .text.list_xml_records_a78c0,"ax",@progbits
	.globl list_xml_records_a78c0
	.type list_xml_records_a78c0,@function
list_xml_records_a78c0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 424
	mov r15, rcx
	mov r14, rsi
	mov qword ptr [rbp - 96], r9
	mov qword ptr [rbp - 80], r8
	mov dword ptr [rbp - 84], edx
	mov dword ptr [rbp - 48], edi
	cmp edi, 3
	jne .La791c
	mov edi, 1048577
	call qword ptr [rip + malloc_ptr]
	mov rbx, rax
	test rax, rax
	jne .La7923
	mov rax, qword ptr [rbp - 80]
	mov r14d, 4294967284
	mov dword ptr [rax], 0
	mov dword ptr [r15], 0
	jmp .La7f08
.La791c:
	lea rbx, [rip + maps_data_4650fc0]
.La7923:
	mov eax, dword ptr [rbp - 48]
	lea rcx, [rip + data_a39360]
	lea rdx, [rip + aSS]
	lea rdi, [rbp - 464]
	mov esi, 200
	lea rax, [rax + 4*rax]
	mov r8, qword ptr [rcx + 8*rax]
	lea rcx, [rip + aDataLeonidaXml]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rax, qword ptr [rbp - 80]
	mov qword ptr [rbp - 128], r15
	mov dword ptr [rax], 0
	mov rax, qword ptr [rbp - 96]
	mov dword ptr [r15], 0
	test rax, rax
	je .La7978
	mov byte ptr [rax], 0
.La7978:
	lea rdi, [rbp - 464]
	call qword ptr [rip + opendir_ptr]
	test rax, rax
	je .La7ee7
	mov rdi, rax
	mov r15, rax
	mov qword ptr [rbp - 64], r14
	mov qword ptr [rbp - 72], rbx
	call qword ptr [rip + readdir_ptr]
	mov dword ptr [rbp - 44], 0
	test rax, rax
	je .La7eae
	mov rcx, qword ptr [rbp + 16]
	cmp dword ptr [rbp - 48], 3
	mov r14, rax
	lea rsi, [rip + aOver1Mb]
	lea rdx, [rip + aOver64Kb]
	lea r12, [rip + spooner_parse_counts_v1003]
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 56], r15
	lea rax, [rcx + 32]
	mov ecx, 65536
	mov qword ptr [rbp - 112], rax
	mov eax, 1048576
	cmove rdx, rsi
	cmove rcx, rax
	mov eax, 393216
	cmovbe rax, rcx
	lea rcx, [rip + aOver384Kb]
	cmovbe rcx, rdx
	xor ebx, ebx
	mov qword ptr [rbp - 136], rax
	mov qword ptr [rbp - 120], rcx
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La7a20:
	cmp ebx, 2000
	je .La7eae
	lea r13, [r14 + 8]
	mov r15, r12
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	cmp byte ptr [r14 + 8], 46
	mov r12, rax
	lea rcx, [r12 - 201]
	sete al
	cmp rcx, -196
	setb cl
	or cl, al
	jne .La7b30
	lea rdi, [r13 + r12 - 4]
	lea rsi, [rip + aXml]
	.byte 0x67,0xe8,0x8d,0xbf,0xfc,0xff
	test eax, eax
	jne .La7b30
	lea r14, [rip + spooner_file_path_v1003]
	mov esi, 256
	lea rdx, [rip + aSS]
	lea rcx, [rbp - 464]
	mov r8, r13
	xor eax, eax
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r14
	mov r14, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 136]
	lea rdx, [rbp - 104]
	mov rsi, r14
	call read_text_file_limited_a9090
	test eax, eax
	je .La7ad3
	lea r8, [rip + aNotReadable]
	cmp eax, -27
	jne .La7af8
	mov r8, qword ptr [rbp - 120]
	jmp .La7af8
.La7ad3:
	mov rsi, qword ptr [rbp - 104]
	mov edx, dword ptr [rbp - 48]
	mov rdi, r14
	lea rcx, [rbp - 224]
	lea r8, [rip + xml_listing_text_v1003]
	call parse_spooner_xml_a9150
	mov r8, rax
	test rax, rax
	je .La7b56
.La7af8:
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 96]
	mov ecx, dword ptr [rsi]
	test rdi, rdi
	sete al
	test ecx, ecx
	lea edx, [rcx + 1]
	setne cl
	mov dword ptr [rsi], edx
	or cl, al
	jne .La7b30
	mov esi, 300
	lea rdx, [rip + aSS_0]
	mov rcx, r13
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	nop dword ptr [rax]
.La7b30:
	mov r12, r15
	mov r15, qword ptr [rbp - 56]
.La7b37:
	mov rdi, r15
	inc ebx
	vzeroupper
	call qword ptr [rip + readdir_ptr]
	mov r14, rax
	test rax, rax
	jne .La7a20
	jmp .La7eae
.La7b56:
	cmp byte ptr [rbp - 224], 0
	je .La7bba
	cmp dword ptr [rbp - 48], 4
	jb .La7bfc
.La7b69:
	movzx ecx, byte ptr [rip + spooner_file_path_v1003]
	mov r13, qword ptr [rip + strncmp_ptr]
	mov r12, r15
	mov eax, 2166136261
	test cl, cl
	je .La7c58
	mov r15, qword ptr [rbp - 56]
	lea rdx, [rip + maps_data_4649431]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La7ba0:
	movzx ecx, cl
	xor ecx, eax
	imul eax, ecx, 16777619
	movzx ecx, byte ptr [rdx]
	inc rdx
	test cl, cl
	jne .La7ba0
	jmp .La7c5c
.La7bba:
	add r12d, -4
	mov esi, 32
	lea rdi, [rbp - 256]
	lea rdx, [rip + aS_1]
	mov r8, r13
	xor eax, eax
	mov ecx, r12d
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rbp - 224]
	lea rsi, [rbp - 256]
	call sanitize_display_name_a64e0
	cmp dword ptr [rbp - 48], 4
	jae .La7b69
.La7bfc:
	movzx eax, word ptr [rbp - 144]
	mov r13, qword ptr [rip + strncmp_ptr]
	mov r12, r15
	test eax, eax
	je .La7d02
	mov r11, qword ptr [rbp - 64]
	mov r14d, dword ptr [rbp - 44]
	mov r15, qword ptr [rbp - 56]
	lea rdx, [rip + xml_listing_text_v1003]
	lea rcx, [rdx + 8*rax]
	mov eax, 2166136261
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La7c40:
	movzx esi, byte ptr [rdx]
	inc rdx
	xor esi, eax
	imul eax, esi, 16777619
	cmp rdx, rcx
	jb .La7c40
	jmp .La7db3
.La7c58:
	mov r15, qword ptr [rbp - 56]
.La7c5c:
	mov rcx, qword ptr [rbp - 104]
	test rcx, rcx
	je .La7c85
	xor edx, edx
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La7c70:
	movzx esi, byte ptr [r14 + rdx]
	inc rdx
	xor esi, eax
	imul eax, esi, 16777619
	cmp rcx, rdx
	jne .La7c70
.La7c85:
	mov ecx, dword ptr [rip + spooner_parse_counts_v1003]
	cmp eax, 1
	adc eax, 0
	mov dword ptr [rbp - 140], eax
	mov eax, 72
	cmp ecx, 72
	cmovb eax, ecx
	mov edx, eax
	test ecx, ecx
	je .La7d18
	mov r11, qword ptr [rbp - 64]
	mov r14d, dword ptr [rbp - 44]
	mov rsi, rdx
	xor r9d, r9d
	xor r8d, r8d
	shl rsi, 5
	lea rdi, [rsi + 2*rsi]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La7cd0:
	movzx esi, word ptr [r8 + r12 + 90]
	movzx r10d, word ptr [r8 + r12 + 92]
	add r10d, esi
	mov esi, r9d
	cmp r10d, 2049
	cmovb esi, r10d
	cmp r10d, r9d
	cmovbe esi, r9d
	add r8, 96
	mov r9d, esi
	cmp rdi, r8
	jne .La7cd0
	jmp .La7d22
.La7d02:
	mov r11, qword ptr [rbp - 64]
	mov r14d, dword ptr [rbp - 44]
	mov r15, qword ptr [rbp - 56]
	mov eax, 2166136261
	jmp .La7db3
.La7d18:
	mov r11, qword ptr [rbp - 64]
	mov r14d, dword ptr [rbp - 44]
	xor esi, esi
.La7d22:
	shl eax, 5
	mov r8, r12
	lea eax, [rax + 2*rax]
	lea rdi, [rax + r12 + 32]
	mov eax, 2166136261
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La7d40:
	movzx r9d, byte ptr [r8]
	inc r8
	xor r9d, eax
	imul eax, r9d, 16777619
	cmp r8, rdi
	jb .La7d40
	test esi, esi
	je .La7d86
	mov esi, esi
	lea rdi, [rip + maps_data_464b1e0]
	lea rsi, [r12 + 4*rsi + 6944]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.La7d70:
	movzx r8d, byte ptr [rdi]
	inc rdi
	xor r8d, eax
	imul eax, r8d, 16777619
	cmp rdi, rsi
	jb .La7d70
.La7d86:
	test ecx, ecx
	je .La7db3
	lea rcx, [r12 + 4*rdx + 15136]
	lea rdx, [rip + maps_data_464d1e0]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.La7da0:
	movzx esi, byte ptr [rdx]
	inc rdx
	xor esi, eax
	imul eax, esi, 16777619
	cmp rdx, rcx
	jb .La7da0
.La7db3:
	mov rcx, qword ptr [rbp - 128]
	mov dword ptr [rbp - 148], eax
	mov rsi, qword ptr [rbp + 16]
	inc dword ptr [rcx]
	test rsi, rsi
	je .La7e65
	movzx ecx, byte ptr [rbp - 141]
	cmp cl, byte ptr [rsi + 83]
	jne .La7b37
	mov rcx, qword ptr [rbp - 160]
	cmp rcx, qword ptr [rsi + 64]
	jne .La7b37
	movzx r14d, word ptr [rbp - 144]
	cmp r14w, word ptr [rsi + 80]
	jne .La7b37
	cmp eax, dword ptr [rsi + 76]
	jne .La7b37
	mov edx, 32
	lea rdi, [rbp - 224]
	call r13
	test eax, eax
	jne .La7b37
	mov rsi, qword ptr [rbp - 112]
	mov edx, 32
	lea rdi, [rbp - 192]
	call r13
	test eax, eax
	jne .La7b37
	cmp dword ptr [rbp - 48], 4
	jb .La7f1d
	mov rax, qword ptr [rbp + 16]
	mov eax, dword ptr [rax + 84]
	test eax, eax
	je .La7f6b
	cmp eax, dword ptr [rbp - 140]
	jne .La7b37
	jmp .La7f6b
.La7e65:
	cmp r14d, dword ptr [rbp - 84]
	jge .La7b37
	vmovups ymm0, ymmword ptr [rbp - 224]
	vmovups ymm1, ymmword ptr [rbp - 192]
	vmovups ymm2, ymmword ptr [rbp - 168]
	movsxd rax, r14d
	inc r14d
	imul rax, rax, 88
	mov dword ptr [rbp - 44], r14d
	vmovups ymmword ptr [r11 + rax + 56], ymm2
	vmovups ymmword ptr [r11 + rax + 32], ymm1
	vmovups ymmword ptr [r11 + rax], ymm0
	jmp .La7b37
.La7eae:
	mov rdi, r15
	call qword ptr [rip + closedir_ptr]
	cmp qword ptr [rbp + 16], 0
	mov rbx, qword ptr [rbp - 72]
	mov r14d, 0
	jne .La7ef3
	mov r14d, dword ptr [rbp - 44]
	mov rdi, qword ptr [rbp - 64]
	lea rcx, [rip + compare_xml_list_entries_ad0d0]
	mov edx, 88
	movsxd rsi, r14d
	call qword ptr [rip + qsort_ptr]
	jmp .La7ef3
.La7ee7:
	call qword ptr [rip + __error_ptr]
	xor r14d, r14d
	sub r14d, dword ptr [rax]
.La7ef3:
	lea rax, [rip + maps_data_4650fc0]
	cmp rbx, rax
	je .La7f08
	mov rdi, rbx
	call qword ptr [rip + free_ptr]
.La7f08:
	mov eax, r14d
	add rsp, 424
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La7f1d:
	vmovups ymm0, ymmword ptr [rbp - 224]
	vmovups ymm1, ymmword ptr [rbp - 192]
	vmovups ymm2, ymmword ptr [rbp - 168]
	cmp qword ptr [rbp + 24], 0
	mov rax, qword ptr [rbp + 16]
	vmovups ymmword ptr [rax + 56], ymm2
	vmovups ymmword ptr [rax + 32], ymm1
	vmovups ymmword ptr [rax], ymm0
	je .La7f95
	mov rdi, qword ptr [rbp + 24]
	shl r14d, 3
	lea rsi, [rip + xml_listing_text_v1003]
	mov rdx, r14
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	jmp .La7f95
.La7f6b:
	vmovups ymm0, ymmword ptr [rbp - 224]
	vmovups ymm1, ymmword ptr [rbp - 192]
	vmovups ymm2, ymmword ptr [rbp - 168]
	mov rax, qword ptr [rbp + 16]
	vmovups ymmword ptr [rax + 56], ymm2
	vmovups ymmword ptr [rax + 32], ymm1
	vmovups ymmword ptr [rax], ymm0
.La7f95:
	mov rdi, qword ptr [rbp - 56]
	vzeroupper
	call qword ptr [rip + closedir_ptr]
	mov rbx, qword ptr [rbp - 72]
	mov r14d, 1
	jmp .La7ef3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size list_xml_records_a78c0, . - list_xml_records_a78c0
.endif

// Checks and clamps a spooner record and its attachments sent by the menu.
.ifndef FROM_C_validate_spooner_record_a7fc0
	.section .text.validate_spooner_record_a7fc0,"ax",@progbits
	.globl validate_spooner_record_a7fc0
	.type validate_spooner_record_a7fc0,@function
validate_spooner_record_a7fc0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov r11d, dword ptr [rip + spooner_record_buffer_v1003]
	vxorps xmm0, xmm0, xmm0
	mov eax, 4294967274
	mov qword ptr [rbp - 112], 0
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 176], ymm0
	lea ecx, [r11 - 73]
	cmp ecx, -72
	jb .La8449
	cmp edi, 5
	jne .La801b
	cmp byte ptr [rip + maps_byte_464d3de], 2
	jne .La8449
.La801b:
	lea r14, [rip + maps_data_464d3e8]
	lea rbx, [rip + spooner_record_buffer_v1003]
	xor r13d, r13d
	mov qword ptr [rbp - 56], r11
	mov dword ptr [rbp - 44], edi
	jmp .La8050
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La8040:
	inc r13d
	add r14, 96
	cmp r13d, r11d
	je .La839c
.La8050:
	mov r13d, r13d
	lea rax, [r13 + 2*r13]
	mov qword ptr [rbp - 64], r13
	shl rax, 5
	vmovups xmm0, xmmword ptr [rax + rbx + 104]
	mov rcx, qword ptr [rax + rbx + 120]
	lea r15, [rax + rbx + 32]
	lea r12, [rax + rbx + 104]
	xor ebx, ebx
	mov qword ptr [rbp - 80], rcx
	vmovaps xmmword ptr [rbp - 96], xmm0
	mov byte ptr [rbp - 73], 0
	jmp .La809d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La8090:
	mov byte ptr [r14 + rbx], r13b
	inc rbx
	cmp rbx, 23
	je .La80e0
.La809d:
	movsx r13d, byte ptr [rbp + rbx - 96]
	test r13d, r13d
	je .La80e5
	movzx edi, r13b
	vzeroupper
	call qword ptr [rip + isalnum_ptr]
	test eax, eax
	jne .La8090
	mov edx, 4
	lea rdi, [rip + text_a83891]
	mov esi, r13d
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	jne .La8090
	mov r13b, 95
	jmp .La8090
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La80e0:
	mov ebx, 23
.La80e5:
	mov ecx, 24
	mov eax, ebx
	xor esi, esi
	add r12, rax
	sub ecx, ebx
	movsxd rdx, ecx
	mov rdi, r12
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov word ptr [r15 + 70], 0
	mov r11, qword ptr [rbp - 56]
	mov edi, dword ptr [rbp - 44]
	mov r13, qword ptr [rbp - 64]
	lea rbx, [rip + spooner_record_buffer_v1003]
	movzx eax, byte ptr [r15 + 62]
	lea ecx, [rax - 4]
	cmp cl, -3
	jb .La8444
	cmp qword ptr [r15], 0
	je .La8444
	movzx ecx, byte ptr [r15 + 68]
	cmp cl, 2
	ja .La8444
	cmp al, 1
	je .La815f
	test cl, cl
	jne .La8444
	cmp dword ptr [rbx + 4*r13 + 15136], 0
	jne .La8444
.La815f:
	movzx ecx, byte ptr [r15 + 63]
	test cl, cl
	js .La8444
	mov edx, ecx
	and edx, 96
	cmp edx, 96
	je .La8444
	test cl, 32
	je .La81ac
	cmp al, 2
	jne .La8444
	mov edx, edi
	xor edx, 5
	or edx, r13d
	je .La8444
	movsx edx, byte ptr [r15 + 66]
	cmp r11d, edx
	jbe .La8444
	cmp r13d, edx
	je .La8444
.La81ac:
	cmp cl, 64
	jb .La81c8
	movsx ecx, byte ptr [r15 + 66]
	cmp r11d, ecx
	jbe .La8444
	cmp r13d, ecx
	je .La8444
.La81c8:
	cmp al, 1
	jne .La82d0
	movzx r12d, byte ptr [r15 + 67]
	movzx ecx, word ptr [r15 + 60]
	mov esi, 0
	mov edx, r12d
	and edx, 1
	movzx r9d, cx
	add edx, edx
	mov r8d, r9d
	sub r8d, edx
	cmovb r8d, esi
	movzx esi, word ptr [r15 + 58]
	mov r10d, esi
	add r10d, r9d
	cmp r10d, 2048
	ja .La8260
	cmp edx, r9d
	ja .La8260
	jae .La822c
	cmp r8d, 3
	setb r9b
	and r8d, 3585
	cmp r8d, 1
	setne r8b
	or r8b, r9b
	jne .La8260
.La822c:
	test r12b, 1
	je .La823c
	cmp dword ptr [rbx + 4*rsi + 6944], 0
	je .La8260
.La823c:
	test r12b, r12b
	sete r8b
	cmp r12b, 11
	ja .La8260
	or r8b, r12b
	test r8b, 1
	jne .La826e
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La8260:
	xor ecx, ecx
	mov word ptr [r15 + 60], 0
	mov byte ptr [r15 + 67], 0
.La826e:
	mov r8d, edx
	movzx r9d, cx
	or r8d, 1
	cmp r8d, r9d
	jae .La8340
	mov edx, edx
	lea esi, [4*rsi]
	add rdx, 1737
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La82a0:
	lea r8, [rsi + 4*rdx]
	cmp dword ptr [rbx + r8], 0
	je .La8444
	lea r8, [rdx + 2]
	add rdx, -1734
	cmp rdx, r9
	mov rdx, r8
	jb .La82a0
	cmp al, 2
	je .La8304
	jmp .La8340
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La82d0:
	mov byte ptr [r15 + 67], 0
	movzx ecx, word ptr [r15 + 60]
	cmp ecx, 250
	jbe .La82f1
.La82e2:
	xor ecx, ecx
	mov word ptr [r15 + 60], 0
	cmp al, 2
	je .La8304
	jmp .La8340
.La82f1:
	cmp al, 2
	jne .La82e2
	movzx edx, word ptr [r15 + 58]
	add edx, ecx
	cmp edx, 2049
	jae .La82e2
.La8304:
	test cx, cx
	je .La8340
	movzx edx, word ptr [r15 + 58]
	movzx eax, cx
	lea rcx, [rbx + 4*rdx + 6944]
	xor edx, edx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.La8320:
	cmp dword ptr [rcx + 4*rdx], 0
	je .La8444
	inc rdx
	cmp eax, edx
	jne .La8320
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La8340:
	mov eax, edi
	xor eax, 5
	or eax, r13d
	je .La838e
	movzx ecx, byte ptr [r15 + 66]
	movsx eax, cl
	cmp r13d, eax
	je .La838e
	cmp cl, -3
	jl .La838e
	cmp r11d, eax
	jle .La838e
	cmp byte ptr [r15 + 64], 6
	jb .La836d
.La8368:
	mov byte ptr [r15 + 64], 0
.La836d:
	mov eax, dword ptr [r15 + 56]
	mov ecx, 4294966295
	add eax, ecx
	cmp ax, 64544
	ja .La8040
	mov word ptr [r15 + 56], 100
	jmp .La8040
.La838e:
	mov byte ptr [r15 + 66], -1
	cmp byte ptr [r15 + 64], 6
	jae .La8368
	jmp .La836d
.La839c:
	xor eax, eax
	jmp .La83ac
.La83a0:
	inc rax
	cmp rax, r11
	je .La845e
.La83ac:
	lea rdx, [rax + 2*rax]
	shl rdx, 5
	lea rcx, [rdx + rbx + 32]
	movzx edx, byte ptr [rdx + rbx + 95]
	test dl, 32
	jne .La83e3
	test dl, 64
	je .La8418
	movsx rcx, byte ptr [rcx + 66]
	test rcx, rcx
	js .La8444
	lea rcx, [rcx + 2*rcx]
	shl rcx, 5
	cmp byte ptr [rcx + rbx + 94], 2
	je .La8418
	jmp .La8444
.La83e3:
	movsx rcx, byte ptr [rcx + 66]
	test rcx, rcx
	js .La8444
	test dl, 16
	jne .La8444
	lea rdx, [rcx + 2*rcx]
	shl rdx, 5
	cmp byte ptr [rdx + rbx + 94], 2
	jne .La8444
	movzx edx, byte ptr [rbp + rcx - 176]
	lea esi, [rdx + 1]
	mov byte ptr [rbp + rcx - 176], sil
	test dl, dl
	jne .La8444
.La8418:
	test eax, eax
	js .La83a0
	xor ecx, ecx
	mov edx, eax
.La8420:
	cmp edx, r11d
	jge .La8444
	cmp ecx, r11d
	jg .La8444
	mov edx, edx
	inc ecx
	lea rdx, [rdx + 2*rdx]
	shl rdx, 5
	movsx edx, byte ptr [rdx + rbx + 98]
	test edx, edx
	jns .La8420
	jmp .La83a0
.La8444:
	mov eax, 4294967274
.La8449:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.La845e:
	mov eax, dword ptr [rip + spooner_attachment_index_v1003]
	mov ecx, 100
	cmp eax, 100
	cmovb ecx, eax
	xor eax, eax
	mov dword ptr [rip + spooner_attachment_index_v1003], ecx
	jmp .La8449
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size validate_spooner_record_a7fc0, . - validate_spooner_record_a7fc0
.endif

// Writes the menu's record as a new XML file under a free name.
.ifndef FROM_C_save_spooner_file_a8480
	.section .text.save_spooner_file_a8480,"ax",@progbits
	.globl save_spooner_file_a8480
	.type save_spooner_file_a8480,@function
save_spooner_file_a8480:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 392
	movzx r12d, byte ptr [rip + spooner_file_kind_v1003]
	mov eax, 4294967274
	lea ecx, [r12 - 6]
	cmp cl, -5
	jae .La84bd
.La84ab:
	add rsp, 392
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La84bd:
	movzx ecx, word ptr [rip + spooner_entry_count_v1003]
	cmp ecx, 255
	ja .La84ab
	lea r14, [r12 + 4*r12]
	lea r15, [rip + data_a39360]
	cmp dword ptr [r15 + 8*r14 + 32], ecx
	jl .La84ab
	cmp r12b, 3
	setb dl
	cmp r12, 5
	sete sil
	or sil, dl
	mov rdx, qword ptr [rip + spooner_owner_id_v1003]
	test rdx, rdx
	sete dil
	test sil, dil
	jne .La84ab
	cmp r12b, 4
	setae sil
	test ecx, ecx
	sete dil
	or dil, sil
	je .La8543
.La8516:
	cmp r12b, 4
	jb .La8576
	cmp dword ptr [rip + spooner_record_buffer_v1003], ecx
	jne .La84ab
	cmp r12d, 5
	jne .La8537
	cmp rdx, qword ptr [rip + maps_long_464d3a0]
	jne .La84ab
.La8537:
	mov dword ptr [rip + spooner_header_block_v1003], 0
	jmp .La8595
.La8543:
	mov esi, ecx
	xor edi, edi
	lea r8, [rip + spooner_entry_ids_v1003]
	jmp .La8558
.La8550:
	inc rdi
	cmp rdi, rsi
	jae .La8516
.La8558:
	cmp dword ptr [r8 + 8*rdi], 0
	jne .La8550
	cmp r12d, 3
	jne .La84ab
	cmp dword ptr [r8 + 8*rdi + 4], 0
	jne .La8550
	jmp .La84ab
.La8576:
	cmp r12d, 1
	jne .La8585
	mov byte ptr [rip + spooner_save_flag_v1003], 0
	jmp .La85b0
.La8585:
	mov dword ptr [rip + spooner_header_block_v1003], 0
	cmp r12d, 2
	je .La85b0
.La8595:
	lea eax, [r12 - 3]
	mov byte ptr [rip + spooner_save_flag_v1003], 0
	cmp al, 1
	ja .La85b0
	mov qword ptr [rip + spooner_owner_id_v1003], 0
.La85b0:
	vmovups ymm0, ymmword ptr [rip + block_463cf10]
	lea rbx, [rbp - 112]
	lea rdi, [rip + block_463cf10]
	mov rsi, rbx
	vmovups ymmword ptr [rbp - 112], ymm0
	mov byte ptr [rbp - 81], 0
	vzeroupper
	call sanitize_display_name_a64e0
	vmovups ymm0, ymmword ptr [rip + block_463cf30]
	lea rdi, [rip + block_463cf30]
	mov rsi, rbx
	vmovups ymmword ptr [rbp - 112], ymm0
	mov byte ptr [rbp - 81], 0
	vzeroupper
	call sanitize_display_name_a64e0
	cmp byte ptr [rip + block_463cf30], 0
	jne .La8614
	movabs rax, 31093567915781749
	mov qword ptr [rip + block_463cf30], rax
.La8614:
	cmp r12b, 4
	jb .La8682
	mov eax, dword ptr [rip + spooner_record_buffer_v1003]
	mov edx, 72
	cmp eax, 72
	cmovb edx, eax
	mov ecx, edx
	test eax, eax
	je .La86c8
	mov rsi, rcx
	xor r10d, r10d
	lea r8, [rip + spooner_record_buffer_v1003]
	xor r9d, r9d
	shl rsi, 5
	lea rdi, [rsi + 2*rsi]
	nop dword ptr [rax]
.La8650:
	movzx esi, word ptr [r9 + r8 + 90]
	movzx r11d, word ptr [r9 + r8 + 92]
	add r11d, esi
	mov esi, r10d
	cmp r11d, 2049
	cmovb esi, r11d
	cmp r11d, r10d
	cmovbe esi, r10d
	add r9, 96
	mov r10d, esi
	cmp rdi, r9
	jne .La8650
	jmp .La86ca
.La8682:
	movzx ecx, word ptr [rip + spooner_entry_count_v1003]
	test ecx, ecx
	je .La8775
	lea rax, [rip + spooner_entry_ids_v1003]
	mov edx, 2166136261
	lea rcx, [rax + 8*rcx]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La86b0:
	movzx esi, byte ptr [rax]
	inc rax
	xor esi, edx
	imul edx, esi, 16777619
	cmp rax, rcx
	jb .La86b0
	jmp .La877a
.La86c8:
	xor esi, esi
.La86ca:
	shl edx, 5
	lea rdi, [rip + spooner_record_buffer_v1003]
	lea edx, [rdx + 2*rdx]
	lea r8, [rdx + rdi + 32]
	mov edx, 2166136261
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La86f0:
	movzx r9d, byte ptr [rdi]
	inc rdi
	xor r9d, edx
	imul edx, r9d, 16777619
	cmp rdi, r8
	jb .La86f0
	lea rdi, [rip + spooner_record_buffer_v1003]
	test esi, esi
	je .La8746
	mov esi, esi
	lea r8, [rip + maps_data_464eea0]
	lea rsi, [rdi + 4*rsi + 6944]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La8730:
	movzx r9d, byte ptr [r8]
	inc r8
	xor r9d, edx
	imul edx, r9d, 16777619
	cmp r8, rsi
	jb .La8730
.La8746:
	test eax, eax
	je .La877a
	lea rax, [rdi + 4*rcx + 15136]
	lea rcx, [rip + maps_data_4650ea0]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.La8760:
	movzx esi, byte ptr [rcx]
	inc rcx
	xor esi, edx
	imul edx, esi, 16777619
	cmp rcx, rax
	jb .La8760
	jmp .La877a
.La8775:
	mov edx, 2166136261
.La877a:
	mov dword ptr [rip + maps_int_463cf5c], edx
	mov dword ptr [rip + spooner_attachment_value_v1003], 0
	lea r14, [r15 + 8*r14]
	mov qword ptr [rbp - 72], r12
	vmovups ymm0, ymmword ptr [rip + maps_data_463cf48]
	vmovups ymm1, ymmword ptr [rip + block_463cf10]
	vmovups ymm2, ymmword ptr [rip + block_463cf30]
	cmp byte ptr [rip + block_463cf10], 0
	vmovups ymmword ptr [rbp - 152], ymm0
	vmovups ymmword ptr [rbp - 176], ymm2
	vmovups ymmword ptr [rbp - 208], ymm1
	je .La8866
	movzx edi, byte ptr [rip + spooner_file_kind_v1003]
	lea rax, [rip + maps_data_46c1da0]
	lea r10, [rbp - 208]
	lea rcx, [rbp - 56]
	lea r8, [rbp - 52]
	xor esi, esi
	xor edx, edx
	xor r9d, r9d
	push rax
	push r10
	vzeroupper
	call list_xml_records_a78c0
	add rsp, 16
	cmp eax, 1
	jne .La885d
	mov eax, dword ptr [rbp - 136]
	cmp eax, dword ptr [rip + spooner_header_block_v1003]
	jne .La885d
	movzx eax, byte ptr [rbp - 126]
	cmp al, byte ptr [rip + spooner_save_flag_v1003]
	jne .La885d
	mov eax, 1
	cmp r12b, 3
	ja .La84ab
	movzx edx, word ptr [rip + spooner_entry_count_v1003]
	lea rdi, [rip + maps_data_46c1da0]
	lea rsi, [rip + spooner_entry_ids_v1003]
	shl edx, 3
	call qword ptr [rip + memcmp_ptr]
	mov ecx, eax
	mov eax, 1
	test ecx, ecx
	je .La84ab
.La885d:
	cmp byte ptr [rip + block_463cf10], 0
	jne .La88a9
.La8866:
	movzx edi, byte ptr [rip + spooner_file_kind_v1003]
	sub rsp, 16
	lea r13, [rip + spooner_name_list_v1003]
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 56]
	lea r8, [rbp - 52]
	mov edx, 200
	xor r9d, r9d
	mov rsi, r13
	vmovups xmmword ptr [rsp], xmm0
	vzeroupper
	call list_xml_records_a78c0
	add rsp, 16
	cmp byte ptr [rip + block_463cf10], 0
	je .La88b2
.La88a9:
	mov r12, qword ptr [r14 + 24]
	jmp .La895e
.La88b2:
	mov r12, qword ptr [r14 + 24]
	mov qword ptr [rbp - 64], r14
	mov r14, qword ptr [rip + strcmp_ptr]
	movsxd r15, eax
	mov r8d, 1
	lea rbx, [rbp - 112]
	mov dword ptr [rbp - 44], eax
	mov qword ptr [rbp - 80], r12
	jmp .La8900
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La88e0:
	lea rdi, [rip + block_463cf10]
	mov rsi, rbx
	call qword ptr [rip + strcpy_ptr]
.La88f0:
	mov r8d, dword ptr [rbp - 48]
	inc r8d
	cmp byte ptr [rip + block_463cf10], 0
	jne .La895a
.La8900:
	mov esi, 32
	mov rdi, rbx
	lea rdx, [rip + aSD]
	mov rcx, r12
	xor eax, eax
	mov dword ptr [rbp - 48], r8d
	call qword ptr [rip + snprintf_ptr]
	cmp dword ptr [rbp - 44], 0
	jle .La88e0
	mov r12d, 1
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.La8930:
	mov rdi, r13
	mov rsi, rbx
	call r14
	cmp r12, r15
	jge .La8949
	add r13, 88
	inc r12
	test eax, eax
	jne .La8930
.La8949:
	mov r12, qword ptr [rbp - 80]
	lea r13, [rip + spooner_name_list_v1003]
	test eax, eax
	jne .La88e0
	jmp .La88f0
.La895a:
	mov r14, qword ptr [rbp - 64]
.La895e:
	lea rbx, [rbp - 304]
	lea rsi, [rip + block_463cf10]
	mov rdx, r12
	mov rdi, rbx
	call make_safe_file_name_a7700
	lea r12, [rbp - 256]
	lea rsi, [rip + block_463cf30]
	lea rdx, [rip + aUnknown]
	mov rdi, r12
	call make_safe_file_name_a7700
	mov r14, qword ptr [r14]
	lea r15, [rip + spooner_file_path_v1003]
	lea rdx, [rip + aSSSBySXml]
	lea rcx, [rip + aDataLeonidaXml]
	mov esi, 256
	mov r9, rbx
	xor eax, eax
	mov rdi, r15
	mov r8, r14
	push 1
	push r12
	call qword ptr [rip + snprintf_ptr]
	add rsp, 16
	lea rsi, [rbp - 424]
	mov rdi, r15
	call qword ptr [rip + stat_ptr]
	test eax, eax
	je .La89e9
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	je .La8a67
.La89e9:
	mov rbx, qword ptr [rip + stat_ptr]
	mov r13d, 2
	lea r15, [rip + spooner_file_path_v1003]
	lea r12, [rbp - 424]
	jmp .La8a19
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La8a10:
	inc r13d
	cmp r13d, 100
	je .La8a74
.La8a19:
	mov esi, 256
	mov rdi, r15
	lea rdx, [rip + aSSSBySDXml]
	lea rcx, [rip + aDataLeonidaXml]
	mov r8, r14
	lea r9, [rbp - 304]
	xor eax, eax
	push r13
	lea r10, [rbp - 256]
	push r10
	call qword ptr [rip + snprintf_ptr]
	add rsp, 16
	mov rdi, r15
	mov rsi, r12
	call rbx
	test eax, eax
	je .La8a10
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	jne .La8a10
.La8a67:
	cmp byte ptr [rbp - 72], 4
	jb .La8a7e
	call build_spooner_xml_ad700
	jmp .La8a83
.La8a74:
	mov eax, 4294967279
	jmp .La84ab
.La8a7e:
	call build_simple_record_xml
.La8a83:
	lea rdi, [rip + spooner_file_path_v1003]
	lea rsi, [rip + xml_output_buffer_v1003]
	mov edx, eax
	call write_file_atomically_93410
	jmp .La84ab
	int3
	int3
	int3
	.size save_spooner_file_a8480, . - save_spooner_file_a8480
.endif

// Finds the chosen XML record and removes its file.
.ifndef FROM_C_delete_spooner_file_a8aa0
	.section .text.delete_spooner_file_a8aa0,"ax",@progbits
	.globl delete_spooner_file_a8aa0
	.type delete_spooner_file_a8aa0,@function
delete_spooner_file_a8aa0:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movzx edi, byte ptr [rip + spooner_file_kind_v1003]
	lea rax, [rip + block_463cf10]
	xor ebx, ebx
	xor r9d, r9d
	lea rcx, [rbp - 16]
	lea r8, [rbp - 12]
	xor esi, esi
	xor edx, edx
	push 0
	push rax
	call list_xml_records_a78c0
	add rsp, 16
	test eax, eax
	jle .La8af2
	lea rdi, [rip + spooner_file_path_v1003]
	call qword ptr [rip + remove_ptr]
	test eax, eax
	je .La8afc
	call qword ptr [rip + __error_ptr]
	xor ebx, ebx
	sub ebx, dword ptr [rax]
	jmp .La8afc
.La8af2:
	mov ecx, 4294967293
	cmove eax, ecx
	mov ebx, eax
.La8afc:
	mov eax, ebx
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
	.size delete_spooner_file_a8aa0, . - delete_spooner_file_a8aa0
.endif

// Gives a saved XML record a new name and file name.
.ifndef FROM_C_rename_spooner_file_a8b10
	.section .text.rename_spooner_file_a8b10,"ax",@progbits
	.globl rename_spooner_file_a8b10
	.type rename_spooner_file_a8b10,@function
rename_spooner_file_a8b10:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1336
	vmovups ymm0, ymmword ptr [rip + maps_data_463cf48]
	vmovups ymm2, ymmword ptr [rip + block_463cf10]
	vmovups ymm1, ymmword ptr [rip + block_463cf30]
	movzx ebx, byte ptr [rip + spooner_file_kind_v1003]
	mov r14d, 4294967274
	lea eax, [rbx - 6]
	vmovups ymmword ptr [rbp - 344], ymm0
	vmovups ymmword ptr [rbp - 248], ymm0
	vmovups ymmword ptr [rbp - 368], ymm1
	vmovups ymmword ptr [rbp - 400], ymm2
	vmovups ymmword ptr [rbp - 272], ymm1
	vmovups ymmword ptr [rbp - 304], ymm2
	cmp al, -2
	jb .La8c3d
	cmp dword ptr [rip + spooner_attachment_value_v1003], 0
	je .La8c3d
	mov rsi, rdi
	lea rdi, [rbp - 128]
	vzeroupper
	call sanitize_display_name_a64e0
	cmp byte ptr [rbp - 128], 0
	je .La8c3d
	lea rax, [rbp - 304]
	lea rcx, [rbp - 96]
	lea r8, [rbp - 92]
	mov edi, ebx
	xor esi, esi
	xor edx, edx
	xor r9d, r9d
	push 0
	push rax
	call list_xml_records_a78c0
	add rsp, 16
	mov r14d, 4294967293
	cmp eax, 1
	jne .La8c3d
	mov ebx, dword ptr [rbp - 220]
	cmp ebx, dword ptr [rbp - 316]
	jne .La8c3d
	movzx edi, byte ptr [rip + spooner_file_kind_v1003]
	lea rsi, [rbp - 128]
	call is_xml_name_taken_ae6c0
	test eax, eax
	js .La8c3a
	mov r14d, 4294967279
	jne .La8c3d
	lea rdi, [rbp - 520]
	lea rsi, [rbp - 88]
	call hash_xml_file_ae960
	test eax, eax
	jne .La8c3a
	lea r12, [rip + spooner_file_path_v1003]
	lea rsi, [rip + xml_read_buffer_v1003]
	lea rdx, [rbp - 56]
	mov ecx, 393216
	mov rdi, r12
	call read_text_file_limited_a9090
	test eax, eax
	je .La8c55
.La8c3a:
	mov r14d, eax
.La8c3d:
	mov eax, r14d
	add rsp, 1336
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.La8c55:
	mov r15, qword ptr [rbp - 56]
	movzx edx, byte ptr [rip + spooner_file_kind_v1003]
	lea rdi, [rip + xml_read_buffer_v1003]
	lea r8, [rip + maps_data_4789db0]
	lea rcx, [rbp - 216]
	mov rsi, r15
	call parse_spooner_xml_a9150
	mov r14d, 4294967274
	test rax, rax
	jne .La8c3d
	cmp byte ptr [rbp - 216], 0
	jne .La8cf0
	mov rdi, r12
	mov esi, 47
	call qword ptr [rip + strrchr_ptr]
	lea r14, [rax + 1]
	test rax, rax
	cmove r14, r12
	mov rdi, r14
	call qword ptr [rip + strlen_ptr]
	lea r12, [rbp - 960]
	sub rax, 4
	mov ecx, 0
	lea rdx, [rip + aS_1]
	mov esi, 32
	mov r8, r14
	cmovae rcx, rax
	mov rdi, r12
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rbp - 216]
	mov rsi, r12
	call sanitize_display_name_a64e0
.La8cf0:
	lea rdi, [rip + spooner_parse_counts_v1003]
	call hash_spooner_record_acf60
	lea r12, [rip + xml_read_buffer_v1003]
	mov rsi, r15
	mov dword ptr [rbp - 140], eax
	mov rdi, r12
	call hash_path_and_bytes_acf00
	lea rdi, [rbp - 216]
	lea rsi, [rbp - 400]
	mov r14d, eax
	mov dword ptr [rbp - 132], eax
	call is_same_record_header_ad060
	cmp r14d, ebx
	mov r14d, 4294967226
	sete cl
	and cl, al
	cmp cl, 1
	jne .La8c3d
	movzx esi, byte ptr [rip + spooner_file_kind_v1003]
	lea rdx, [rbp - 48]
	lea rcx, [rbp - 72]
	mov rdi, r15
	call find_xml_name_attribute_aeb40
	mov r14d, 4294967274
	test eax, eax
	je .La8c3d
	cmp eax, 1
	jne .La8dad
	mov rax, qword ptr [rbp - 48]
	lea rdi, [rbp - 1168]
	mov r14b, 34
	cmp byte ptr [rax + r12], 39
	jne .La8dc7
	lea rax, [rbp - 128]
	mov r14, rdi
	mov esi, 39
	mov rdi, rax
	call qword ptr [rip + strchr_ptr]
	xor ecx, ecx
	test rax, rax
	mov rdi, r14
	sete cl
	lea r14d, [rcx + 4*rcx + 34]
	jmp .La8dc7
.La8dad:
	lea rsi, [rip + aName_0]
	lea rdi, [rbp - 1168]
	call qword ptr [rip + stpcpy_ptr]
	mov rdi, rax
	mov r14b, 34
.La8dc7:
	mov byte ptr [rdi], r14b
	inc rdi
	lea rsi, [rbp - 128]
	call xml_escape_text_a77e0
	mov byte ptr [rax], r14b
	lea rsi, [rbp - 1168]
	mov rdi, rax
	mov r14d, 4294967269
	mov r13, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 56]
	sub rdi, rsi
	mov r8, r13
	sub r8, rcx
	lea r15, [r8 + rdi + 1]
	add r15, rdx
	cmp r15, 393216
	ja .La8c3d
	neg rsi
	sub rdx, rcx
	add r13, r12
	add r12, rcx
	lea r14, [rax + rsi + 1]
	inc rdx
	mov rsi, r12
	lea rdi, [r13 + r14]
	call qword ptr [rip + memmove_ptr]
	lea rsi, [rbp - 1168]
	mov rdi, r13
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	movzx eax, byte ptr [rip + spooner_file_kind_v1003]
	lea rcx, [rip + data_a39360]
	lea rdx, [rip + aSS]
	lea rdi, [rbp - 1376]
	mov esi, 200
	lea rax, [rax + 4*rax]
	mov r8, qword ptr [rcx + 8*rax]
	lea rcx, [rip + aDataLeonidaXml]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov r14d, 4294967233
	cmp eax, 199
	ja .La8c3d
	lea r13, [rbp - 960]
	xor r12d, r12d
	mov qword ptr [rbp - 64], r15
.La8e9f:
	mov esi, 320
	mov rdi, r13
	lea rdx, [rip + aSRename08x02dT]
	lea rcx, [rbp - 1376]
	mov r8d, ebx
	mov r9d, r12d
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cmp eax, 319
	ja .La8c3d
	movzx edx, word ptr [rbp - 512]
	mov rdi, r13
	mov esi, 2561
	xor eax, eax
	and edx, 511
	call qword ptr [rip + open_ptr]
	test eax, eax
	jns .La8f19
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 17
	jne .La8f08
	lea eax, [r12 + 1]
	cmp r12d, 99
	mov r12d, eax
	jne .La8e9f
.La8f08:
	call qword ptr [rip + __error_ptr]
	xor r14d, r14d
	sub r14d, dword ptr [rax]
	jmp .La8c3d
.La8f19:
	lea rsi, [rip + aWb]
	mov edi, eax
	mov r15d, eax
	call qword ptr [rip + fdopen_ptr]
	test rax, rax
	je .La8f6e
	movzx esi, word ptr [rbp - 512]
	mov edi, r15d
	mov rbx, rax
	and esi, 511
	call qword ptr [rip + fchmod_ptr]
	test eax, eax
	je .La8f95
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
.La8f56:
	lea rdi, [rbp - 960]
	call qword ptr [rip + unlink_ptr]
	mov r14d, 4294967291
	jmp .La8c3d
.La8f6e:
	call qword ptr [rip + __error_ptr]
	xor r14d, r14d
	sub r14d, dword ptr [rax]
	mov edi, r15d
	call qword ptr [rip + close_ptr]
.La8f83:
	lea rdi, [rbp - 960]
	call qword ptr [rip + unlink_ptr]
	jmp .La8c3d
.La8f95:
	mov r15, qword ptr [rbp - 64]
	lea rdi, [rip + xml_read_buffer_v1003]
	mov esi, 1
	mov rcx, rbx
	mov rdx, r15
	call qword ptr [rip + fwrite_ptr]
	mov rdi, rbx
	mov r14, rax
	call qword ptr [rip + fclose_ptr]
	cmp r14, r15
	jne .La8f56
	test eax, eax
	jne .La8f56
	lea rdi, [rbp - 640]
	lea rsi, [rbp - 80]
	call hash_xml_file_ae960
	mov r14d, eax
	test eax, eax
	jne .La8f83
	mov r14d, 4294967226
	mov eax, dword ptr [rbp - 520]
	cmp eax, dword ptr [rbp - 640]
	jne .La8f83
	mov eax, dword ptr [rbp - 516]
	cmp eax, dword ptr [rbp - 636]
	jne .La8f83
	mov rax, qword ptr [rbp - 448]
	cmp rax, qword ptr [rbp - 568]
	jne .La8f83
	mov rax, qword ptr [rbp - 88]
	cmp rax, qword ptr [rbp - 80]
	jne .La8f83
	movzx edi, byte ptr [rip + spooner_file_kind_v1003]
	lea rsi, [rbp - 128]
	call is_xml_name_taken_ae6c0
	test eax, eax
	je .La9055
	lea rdi, [rbp - 960]
	mov ebx, eax
	call qword ptr [rip + unlink_ptr]
	test ebx, ebx
	mov r14d, 4294967279
	cmovs r14d, ebx
	jmp .La8c3d
.La9055:
	lea rsi, [rip + spooner_file_path_v1003]
	lea rdi, [rbp - 960]
	call qword ptr [rip + rename_ptr]
	test eax, eax
	je .La907e
	call qword ptr [rip + __error_ptr]
	xor r14d, r14d
	sub r14d, dword ptr [rax]
	jmp .La8f83
.La907e:
	xor r14d, r14d
	jmp .La8c3d
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size rename_spooner_file_a8b10, . - rename_spooner_file_a8b10
.endif

// Parses a spooner map or vehicle XML file and returns an error text on failure.
.ifndef FROM_C_parse_spooner_xml_a9150
	.section .text.parse_spooner_xml_a9150,"ax",@progbits
	.globl parse_spooner_xml_a9150
	.type parse_spooner_xml_a9150,@function
parse_spooner_xml_a9150:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1192
	mov r15, rcx
	mov r12d, edx
	mov rbx, rsi
	mov qword ptr [rbp - 48], rdi
	cmp edx, 4
	jb .Lab918
	lea rdi, [rip + spooner_parse_counts_v1003]
	mov edx, 15424
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r15 + 56], ymm0
	vmovups ymmword ptr [r15], ymm0
	vmovups ymmword ptr [r15 + 32], ymm0
	mov byte ptr [r15 + 83], r12b
	mov byte ptr [rip + spooner_first_skipped_name_v1003], 0
	test rbx, rbx
	je .Lac321
	xor eax, eax
	cmp r12d, 5
	mov rdi, qword ptr [rbp - 48]
	mov r10, qword ptr [rip + __error_ptr]
	lea rcx, [rip + data_a39360]
	lea rdx, [rbx - 4]
	mov dword ptr [rbp - 68], r12d
	mov qword ptr [rbp - 184], r15
	lea r13, [rip + spooner_parsed_records_v1003]
	lea r8, [rip + aBadOutfitBase]
	lea r11, [rip + aBadItemVariant]
	lea r9, [rip + aIsNotClosed]
	mov dword ptr [rbp - 96], 4294967295
	mov qword ptr [rbp - 232], 0
	mov qword ptr [rbp - 104], 0
	mov dword ptr [rbp - 112], 4294967295
	mov qword ptr [rbp - 128], 0
	mov qword ptr [rbp - 144], 0
	setne al
	sete byte ptr [rbp - 168]
	mov qword ptr [rbp - 272], rdx
	lea rdx, [rbx - 2]
	xor r14d, r14d
	neg eax
	mov dword ptr [rbp - 276], eax
	mov eax, r12d
	xor r12d, r12d
	lea rax, [rax + 4*rax]
	lea rsi, [rdi + 2]
	lea rax, [rcx + 8*rax]
	lea rcx, [r15 + 32]
	xor r15d, r15d
	mov qword ptr [rbp - 256], rcx
	lea rcx, [rdi + 4]
	mov qword ptr [rbp - 312], rax
	mov qword ptr [rbp - 264], rcx
.La9280:
	mov dword ptr [rbp - 152], r15d
	mov r15, r12
	jmp .La929c
	.byte 0x0f,0x1f,0x40,0x00
.La9290:
	inc r15
	cmp r15, rbx
	jae .Lac2db
.La929c:
	cmp byte ptr [rdi + r15], 60
	jne .La9290
	mov rax, rbx
	sub rax, r15
	cmp rax, 4
	jae .La92c0
	cmp rax, 2
	jae .La92ca
	jmp .La93e1
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.La92c0:
	cmp dword ptr [rdi + r15], 757932348
	je .La9331
.La92ca:
	cmp word ptr [rdi + r15], 16188
	jne .La93c6
	lea rax, [r15 + 2]
	cmp rax, rbx
	jae .Lac2d3
	mov rax, -4
	mov rcx, rdx
	sub rax, r15
	sub rcx, r15
	add r15, rsi
	jmp .La930f
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.La9300:
	dec rax
	inc r15
	dec rcx
	je .Lac2d3
.La930f:
	cmp rcx, 2
	jb .La9300
	cmp word ptr [r15], 15935
	jne .La9300
	neg rax
	mov r15, rax
	cmp r15, rbx
	jb .La929c
	jmp .Lac2db
.La9331:
	lea rax, [r15 + 4]
	cmp rax, rbx
	jae .Lac2c7
	mov rcx, qword ptr [rbp - 272]
	mov rax, -7
	mov r9, r11
	mov r11, r8
	mov r8, r10
	mov r10, rsi
	mov r12, rdx
	sub rax, r15
	sub rcx, r15
	add r15, qword ptr [rbp - 264]
	jmp .La937f
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.La9370:
	dec rax
	inc r15
	dec rcx
	je .Lac2c7
.La937f:
	cmp rcx, 3
	jb .La9370
	movzx edx, word ptr [r15]
	movzx esi, byte ptr [r15 + 2]
	xor edx, 11565
	xor esi, 62
	or si, dx
	jne .La9370
	neg rax
	mov rsi, r10
	mov r10, r8
	mov r8, r11
	mov r11, r9
	mov rdx, r12
	lea r9, [rip + aIsNotClosed]
	mov r15, rax
	cmp r15, rbx
	jb .La929c
	jmp .Lac2db
.La93c6:
	cmp word ptr [rdi + r15], 8508
	je .Lacece
	xor ecx, ecx
	cmp word ptr [rdi + r15], 12092
	sete cl
	jmp .La93e3
.La93e1:
	xor ecx, ecx
.La93e3:
	mov eax, ecx
	lea r11, [r15 + rax + 1]
	cmp r11, rbx
	jae .Lace22
	mov qword ptr [rbp - 64], rbx
	add rdi, r11
	xor ebx, ebx
	mov dword ptr [rbp - 156], ecx
	mov qword ptr [rbp - 80], rsi
	mov qword ptr [rbp - 136], rdx
	mov qword ptr [rbp - 88], r11
	mov qword ptr [rbp - 56], rdi
	jmp .La9436
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La9420:
	mov r11, qword ptr [rbp - 88]
	mov rdi, qword ptr [rbp - 56]
	lea rax, [r11 + rbx + 1]
	inc rbx
	cmp rax, qword ptr [rbp - 64]
	jae .La9474
.La9436:
	movzx r12d, byte ptr [rdi + rbx]
	mov edi, r12d
	vzeroupper
	call qword ptr [rip + isalnum_ptr]
	test eax, eax
	jne .La9420
	movsx esi, r12b
	mov edx, 5
	lea rdi, [rip + maps_text_ab3998]
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	jne .La9420
	mov r11, qword ptr [rbp - 88]
	mov rdi, qword ptr [rbp - 56]
	lea r12, [r11 + rbx]
	jmp .La9478
.La9474:
	mov r12, qword ptr [rbp - 64]
.La9478:
	movzx r8d, byte ptr [rbp - 168]
	mov r10, qword ptr [rbp - 104]
	lea rdx, [rip + aAnEndTagDoesNo]
	test rbx, rbx
	je .Lace22
	cmp dword ptr [rbp - 156], 0
	je .La954d
	mov rcx, qword ptr [rbp - 48]
	test r10d, r10d
	je .Lace44
	movsxd rax, r10d
	cmp rbx, qword ptr [rbp + 8*rax - 920]
	jne .Lace44
	dec rax
	mov rdx, rbx
	mov rsi, qword ptr [rbp + 8*rax - 784]
	add rsi, rcx
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .Laced7
	cmp r12, qword ptr [rbp - 64]
	jae .Lac36c
	mov rax, qword ptr [rbp - 104]
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 80]
	mov r10, qword ptr [rip + __error_ptr]
	lea r8, [rip + aBadOutfitBase]
	lea r11, [rip + aBadItemVariant]
	mov r9d, 4294967295
	dec eax
	mov dword ptr [rbp - 156], eax
.La9517:
	movzx ecx, byte ptr [rdi + r12]
	lea rax, [r9 + 9730]
	cmp cl, 63
	ja .La95ea
	mov edx, 1
	shlx rdx, rdx, rcx
	and rdx, rax
	je .La95ea
	inc r12
	cmp qword ptr [rbp - 64], r12
	jne .La9517
	jmp .Lac36c
.La954d:
	mov rdi, qword ptr [rbp - 48]
	cmp r10d, 14
	jg .Lacee0
	movsxd rax, r10d
	lea esi, [r10 + 1]
	mov qword ptr [rbp + 8*rax - 784], r11
	mov qword ptr [rbp - 192], rax
	mov qword ptr [rbp + 8*rax - 912], rbx
	mov dword ptr [rbp - 156], esi
	test r10d, r10d
	je .La9711
	mov edx, dword ptr [rbp - 68]
	mov ecx, esi
	xor ecx, 2
	mov eax, edx
	xor eax, 4
	or ecx, eax
	setne al
	cmp rbx, 9
	setne cl
	or cl, al
	jne .La9902
	mov rax, qword ptr [rdi + r11]
	movabs rcx, 7954884599046302800
	mov r9, qword ptr [rbp - 144]
	xor r15d, r15d
	lea rsi, [rip + spooner_current_record_v1003]
	vpxor xmm2, xmm2, xmm2
	xor rax, rcx
	movzx ecx, byte ptr [rdi + r11 + 8]
	xor rcx, 116
	or rcx, rax
	jne .La98f3
	xor r11d, r11d
	jmp .La977d
.La95ea:
	mov qword ptr [rbp - 240], r12
	cmp cl, 62
	jne .Lac36c
	mov ecx, dword ptr [rbp - 96]
	cmp ecx, dword ptr [rbp - 104]
	jne .La9808
	cmp dword ptr [rbp - 112], 0
	js .La9808
	mov rdx, qword ptr [rbp - 232]
	mov rcx, rdx
	cmp r15, rdx
	jbe .La9649
	mov rcx, qword ptr [rbp - 232]
.La9626:
	movzx edx, byte ptr [rdi + rcx]
	cmp dl, 63
	ja .La9649
	mov esi, 1
	shlx rdx, rsi, rdx
	and rdx, rax
	je .La9649
	inc rcx
	cmp r15, rcx
	jne .La9626
	mov rcx, r15
.La9649:
	cmp r15, rcx
	jbe .La9673
.La964e:
	movzx edx, byte ptr [rdi + r15 - 1]
	cmp dl, 63
	ja .La9673
	mov esi, 1
	shlx rdx, rsi, rdx
	and rdx, rax
	je .La9673
	dec r15
	cmp r15, rcx
	ja .La964e
	mov r15, rcx
.La9673:
	sub r15, rcx
	add rdi, rcx
	lea rdx, [rbp - 576]
	mov rsi, r15
	call xml_decode_entities_a73c0
	mov eax, dword ptr [rbp - 112]
	lea r15, [rax + 2*rax]
	cmp rbx, 17
	je .La9a0b
	mov rsi, qword ptr [rbp - 80]
	mov r10, qword ptr [rip + __error_ptr]
	lea r8, [rip + aBadOutfitBase]
	lea r9, [rip + aIsNotClosed]
	cmp rbx, 12
	je .La99c8
	vmovdqa xmm0, xmmword ptr [rip + maps_block_ab8380]
	mov rdi, qword ptr [rbp - 48]
	mov al, 1
	lea r11, [rip + aBadItemVariant]
	cmp rbx, 7
	jne .La9a75
	mov rcx, qword ptr [rbp - 56]
	mov edx, 1702326100
	mov r9d, 2034394213
	mov eax, dword ptr [rcx]
	mov ecx, dword ptr [rcx + 3]
	xor eax, edx
	xor ecx, r9d
	or ecx, eax
	je .Laa83c
	mov dword ptr [rbp - 88], 0
	lea r9, [rip + aIsNotClosed]
	mov al, 1
	jmp .La9a7c
.La9711:
	mov rax, qword ptr [rbp - 312]
	mov r15, qword ptr [rax + 8]
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	cmp rbx, rax
	jne .Lacee9
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r15
	mov rdx, rbx
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .Lacee9
	cmp dword ptr [rbp - 68], 5
	mov rdi, qword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 144]
	mov r10, qword ptr [rbp - 104]
	mov r11b, 1
	mov r15d, 1
	lea rsi, [rip + spooner_current_record_v1003]
	vpxor xmm2, xmm2, xmm2
	mov dword ptr [rbp - 152], 1
	jne .La98f3
.La977d:
	cmp r14d, 72
	mov eax, 72
	cmovl eax, r14d
	mov dword ptr [rbp - 112], eax
	cdqe
	lea rcx, [rax + 2*rax]
	mov rax, rcx
	shl rcx, 4
	shl rax, 5
	vmovdqu ymmword ptr [rcx + rsi + 16], ymm2
	vmovdqu ymmword ptr [rcx + rsi], ymm2
	vmovdqu ymmword ptr [rax + r13 + 64], ymm2
	vmovdqu ymmword ptr [rax + r13 + 32], ymm2
	vmovdqu ymmword ptr [rax + r13], ymm2
	mov word ptr [rax + r13 + 56], 100
	mov byte ptr [rax + r13 + 66], -1
	mov word ptr [rax + r13 + 58], r9w
	cmp r14d, 72
	jl .La97e5
	add rcx, rsi
	lea rdx, [rip + aTooManyEntries]
	mov qword ptr [rcx + 40], rdx
.La97e5:
	mov rbx, qword ptr [rbp - 64]
	inc r14d
	mov dword ptr [rbp - 196], r11d
	test r10d, r10d
	je .La99b4
	mov eax, r10d
	mov qword ptr [rbp - 128], rax
	jmp .La9c30
.La9808:
	lea r9, [rip + aIsNotClosed]
	cmp ecx, dword ptr [rbp - 104]
	jne .Lab1ba
	cmp dword ptr [rbp - 68], 4
	jne .Lab1ba
	cmp dword ptr [rbp - 104], 3
	jne .Lab1ba
	cmp qword ptr [rbp - 904], 15
	jne .Lab1ba
	mov rax, qword ptr [rbp - 776]
	movabs rdx, 7164775599194924370
	mov rcx, qword ptr [rdi + rax]
	mov rax, qword ptr [rdi + rax + 7]
	xor rcx, rdx
	movabs rdx, 8314896634966402403
	xor rax, rdx
	or rax, rcx
	jne .Lab1ba
	mov rax, qword ptr [rbp - 232]
	lea rdx, [rbp - 576]
	sub r15, rax
	add rdi, rax
	mov rsi, r15
	call xml_decode_entities_a73c0
	cmp rbx, 1
	jne .Lab196
	mov rax, qword ptr [rbp - 56]
	movzx eax, byte ptr [rax]
	add al, -88
	cmp al, 2
	ja .Lab196
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 1216]
	call xml_parse_float_ad530
	test eax, eax
	je .Lab196
	mov rax, qword ptr [rbp - 56]
	vmovss xmm0, dword ptr [rbp - 1216]
	xor ecx, ecx
	lea rdx, [rip + spooner_parse_counts_v1003]
	movzx eax, byte ptr [rax]
	cmp al, 89
	setne cl
	inc ecx
	cmp al, 88
	mov eax, 0
	cmove ecx, eax
	vmovss dword ptr [rdx + 4*rcx + 16], xmm0
	jmp .Lab196
.La98f3:
	cmp rbx, 10
	sete al
	xor r11d, r11d
	jmp .La9b6d
.La9902:
	mov ecx, esi
	mov eax, edx
	mov r9, qword ptr [rbp - 144]
	lea rsi, [rip + spooner_current_record_v1003]
	vpxor xmm2, xmm2, xmm2
	xor eax, 5
	xor ecx, 3
	or ecx, eax
	sete cl
	cmp rbx, 10
	sete al
	xor r15d, r15d
	and cl, al
	cmp cl, 1
	jne .La99ac
	mov rax, qword ptr [rdi + r11]
	movabs rcx, 7308612546338255937
	xor rax, rcx
	movzx ecx, word ptr [rdi + r11 + 8]
	xor rcx, 29806
	or rcx, rax
	mov al, 1
	jne .La9b6a
	cmp qword ptr [rbp - 904], 18
	jne .La9b6a
	mov rax, qword ptr [rbp - 776]
	vmovdqa xmm1, xmmword ptr [rip + maps_block_ab8030]
	xor r15d, r15d
	mov r11b, 1
	movzx ecx, word ptr [rdi + rax + 16]
	vpxor xmm1, xmm1, xmmword ptr [rdi + rax]
	mov al, 1
	vmovd xmm0, ecx
	vpxor xmm0, xmm0, xmmword ptr [rip + maps_block_ab5900]
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	jne .La9b6d
	jmp .La977d
.La99ac:
	mov r11d, r8d
	jmp .La9b6d
.La99b4:
	add rax, r13
	mov qword ptr [rbp - 128], 0
	mov byte ptr [rax + 62], 2
	jmp .La9c30
.La99c8:
	mov rdx, qword ptr [rbp - 56]
	vmovdqa xmm0, xmmword ptr [rip + maps_block_ab8380]
	movabs rcx, 7957695015158572370
	mov rdi, qword ptr [rbp - 48]
	lea r11, [rip + aBadItemVariant]
	mov rax, qword ptr [rdx]
	xor rax, rcx
	mov ecx, dword ptr [rdx + 8]
	xor rcx, 1885956211
	or rcx, rax
	mov al, 1
	mov dword ptr [rbp - 88], eax
	je .Laa73d
	mov al, 1
	jmp .La9a7c
.La9a0b:
	mov rcx, qword ptr [rbp - 56]
	vmovdqa xmm1, xmmword ptr [rip + maps_block_ab9170]
	vmovd xmm2, dword ptr [rip + maps_int_aedbf0]
	mov rsi, qword ptr [rbp - 80]
	mov r10, qword ptr [rip + __error_ptr]
	lea r8, [rip + aBadOutfitBase]
	lea r9, [rip + aIsNotClosed]
	movzx eax, byte ptr [rcx + 16]
	vpxor xmm1, xmm1, xmmword ptr [rcx]
	vmovd xmm0, eax
	vpxor xmm0, xmm0, xmm2
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	je .Laa7b2
	vmovdqa xmm0, xmmword ptr [rip + maps_block_ab8380]
	mov rdi, qword ptr [rbp - 48]
	mov dword ptr [rbp - 88], 0
	xor eax, eax
	lea r11, [rip + aBadItemVariant]
	jmp .La9a7c
.La9a75:
	mov dword ptr [rbp - 88], 0
.La9a7c:
	mov rdx, qword ptr [rbp - 128]
	mov rcx, qword ptr [rbp - 104]
	mov qword ptr [rbp - 96], r15
	shl r15, 5
	add r15, r13
	add edx, 2
	cmp ecx, edx
	jne .La9af4
	lea rcx, [rbx - 4]
	cmp rcx, 9
	ja .Laa9e8
	lea rdx, [rip + jpt_A9AB2]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	mov rax, qword ptr [rbp - 56]
	cmp dword ptr [rax], 1701869908
	jne .Laa9e8
	mov edx, 3
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 120]
	call xml_parse_unsigned_ad330
	mov rcx, qword ptr [rbp - 120]
	test rcx, rcx
	setne dl
	test al, dl
	je .Lab11b
	mov byte ptr [r15 + 62], cl
	jmp .Lab196
.La9af4:
	cmp ecx, 2
	jl .Lab1ba
	mov rdx, qword ptr [rbp - 128]
	add edx, 3
	cmp dword ptr [rbp - 104], edx
	jne .Lab1ba
	mov rdx, qword ptr [rbp - 104]
	add edx, -2
	mov rcx, rdx
	mov rdx, qword ptr [rbp + 8*rdx - 912]
	cmp rdx, 10
	je .Laacd9
	cmp rdx, 13
	je .Laabac
	cmp rdx, 16
	jne .Lab1ba
	mov dword ptr [rbp - 88], eax
	mov rax, qword ptr [rbp + 8*rcx - 784]
	vmovdqa xmm0, xmmword ptr [rip + maps_block_ab6760]
	vpxor xmm0, xmm0, xmmword ptr [rdi + rax]
	vptest xmm0, xmm0
	jne .Lab1ba
	mov al, 1
	mov dword ptr [rbp - 104], eax
	jmp .Laad17
.La9b6a:
	mov r11b, 1
.La9b6d:
	cmp dword ptr [rbp - 112], 0
	mov dword ptr [rbp - 196], r11d
	js .La9c2c
	mov rcx, qword ptr [rbp - 128]
	inc ecx
	cmp r10d, ecx
	setne dl
	xor al, 1
	or al, dl
	jne .La9bbb
	mov r8, qword ptr [rbp - 88]
	movabs rdx, 7308612546338255937
	mov rax, qword ptr [rdi + r8]
	xor rax, rdx
	movzx edx, word ptr [rdi + r8 + 8]
	xor rdx, 29806
	or rdx, rax
	je .Laa5a7
.La9bbb:
	cmp r10d, ecx
	setne al
	cmp rbx, 17
	setne cl
	or cl, al
	jne .Laa3c3
	mov rcx, qword ptr [rbp - 88]
	vmovdqa xmm1, xmmword ptr [rip + maps_block_ab74b0]
	movzx eax, byte ptr [rdi + rcx + 16]
	vpxor xmm1, xmm1, xmmword ptr [rdi + rcx]
	vmovd xmm0, eax
	vpxor xmm0, xmm0, xmmword ptr [rip + maps_block_ab9360]
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	jne .La9c2c
	mov eax, dword ptr [rbp - 112]
	mov r15d, 3
	lea rax, [rax + 2*rax]
	mov rcx, rax
	shl rax, 5
	shl rcx, 4
	mov word ptr [rax + r13 + 58], r9w
	mov word ptr [rax + r13 + 60], 0
	inc byte ptr [rcx + rsi + 27]
	mov byte ptr [rcx + rsi + 29], 1
.La9c2c:
	mov rbx, qword ptr [rbp - 64]
.La9c30:
	mov rax, qword ptr [rbp - 120]
	mov rsi, rbx
	lea rdx, [rbp - 240]
	lea rcx, [rbp - 176]
	lea r8, [rbp - 296]
	lea r9, [rbp - 576]
	mov qword ptr [rbp - 240], r12
	mov qword ptr [rbp - 288], rax
	lea rax, [rbp - 200]
	mov qword ptr [rsp], rax
	vzeroupper
	call xml_next_attribute_ad110
	test eax, eax
	jle .Laa274
	movsxd rax, dword ptr [rbp - 112]
	lea rdx, [rip + spooner_current_record_v1003]
	lea ecx, [r15 - 4]
	mov qword ptr [rbp - 248], 0
	mov dword ptr [rbp - 192], 0
	mov qword ptr [rbp - 88], 0
	lea r12, [rax + 2*rax]
	mov rax, r12
	shl r12, 4
	shl rax, 5
	add r12, rdx
	add rax, r13
	test ecx, 4294967293
	mov qword ptr [rbp - 304], rax
	sete byte ptr [rbp - 56]
	jmp .La9d2e
.La9cd0:
	mov rax, qword ptr [r12 + 40]
	test rax, rax
	cmove rax, rdx
	mov qword ptr [r12 + 40], rax
.La9ce1:
	mov rbx, qword ptr [rbp - 64]
.La9ce5:
	lea rax, [rbp - 200]
	mov rsi, rbx
	lea rdx, [rbp - 240]
	lea rcx, [rbp - 176]
	lea r8, [rbp - 296]
	lea r9, [rbp - 576]
	mov qword ptr [rsp], rax
	call xml_next_attribute_ad110
	movzx edi, byte ptr [rbp - 168]
	mov rsi, qword ptr [rbp - 80]
	lea r9, [rip + aIsNotClosed]
	test eax, eax
	jle .Laa25d
.La9d2e:
	mov rax, qword ptr [rbp - 296]
	cmp r15d, 1
	mov rdi, qword ptr [rbp - 48]
	sete cl
	cmp rax, 4
	sete dl
	and dl, cl
	cmp dl, 1
	jne .La9e44
	mov rcx, qword ptr [rbp - 176]
	cmp dword ptr [rdi + rcx], 1701667182
	je .La9f05
.La9d66:
	cmp rax, 4
	sete cl
	and cl, byte ptr [rbp - 56]
	cmp cl, 1
	jne .La9d89
	mov rcx, qword ptr [rbp - 176]
	cmp dword ptr [rdi + rcx], 1752392040
	je .Laa084
.La9d89:
	cmp rax, 4
	mov esi, 1953390953
	sete cl
	cmp r15d, 5
	sete dl
	and dl, cl
	cmp dl, 1
	mov edx, 1769103734
	jne .La9f21
	mov rax, qword ptr [rbp - 176]
	cmp dword ptr [rdi + rax], 1702060386
	jne .La9ce5
	mov rcx, qword ptr [rip + __error_ptr]
	lea rbx, [rbp - 577]
	.byte 0x66,0x90
.La9dd0:
	movzx eax, byte ptr [rbx + 1]
	inc rbx
	cmp al, 32
	je .La9dd0
	add al, -48
	lea rdx, [rip + aBadOutfitBase]
	cmp al, 9
	ja .La9cd0
	call rcx
	mov dword ptr [rax], 0
	mov edx, 10
	cmp byte ptr [rbx], 48
	jne .La9e0e
	movzx eax, byte ptr [rbx + 1]
	mov ecx, 16
	and al, -33
	cmp al, 88
	cmove edx, ecx
.La9e0e:
	mov rdi, rbx
	lea rsi, [rbp - 1216]
	call qword ptr [rip + strtoull_ptr]
	mov rbx, rax
	mov rax, qword ptr [rbp - 1216]
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [rip + aBadOutfitBase]
.La9e33:
	movzx ecx, byte ptr [rax]
	cmp ecx, 32
	jne .Laa11f
	inc rax
	jmp .La9e33
.La9e44:
	cmp r15d, 1
	sete cl
	cmp rax, 6
	sete dl
	and dl, cl
	cmp dl, 1
	jne .La9e88
	mov rax, qword ptr [rbp - 176]
	mov edx, 1752462689
	mov ecx, dword ptr [rdi + rax]
	movzx eax, word ptr [rdi + rax + 4]
	xor ecx, edx
	xor eax, 29295
	or eax, ecx
	jne .La9ce5
	mov rdi, qword ptr [rbp - 256]
	jmp .La9f0c
.La9e88:
	cmp r15d, 2
	sete cl
	cmp rax, 10
	sete dl
	and dl, cl
	cmp dl, 1
	jne .La9fd5
	mov rax, qword ptr [rbp - 176]
	movabs rdx, 7521962955433407337
	mov rcx, qword ptr [rdi + rax]
	movzx eax, word ptr [rdi + rax + 8]
	xor rcx, rdx
	xor rax, 25701
	or rax, rcx
	jne .La9ce5
	lea rdi, [rbp - 576]
	lea rsi, [rip + aTrue]
	.byte 0x67,0xe8,0x1f,0x9b,0xfc,0xff
	test eax, eax
	je .Laa175
	cmp byte ptr [rbp - 576], 49
	jne .Laa1b4
	cmp byte ptr [rbp - 575], 0
	sete bl
	jmp .Laa1b6
.La9f05:
	mov rdi, qword ptr [rbp - 184]
.La9f0c:
	lea rsi, [rbp - 576]
	call sanitize_display_name_a64e0
.La9f18:
	mov rdi, qword ptr [rbp - 48]
	jmp .La9ce5
.La9f21:
	cmp r15d, 6
	sete cl
	cmp rax, 7
	sete al
	and al, cl
	cmp al, 1
	jne .La9ce5
	mov rax, qword ptr [rbp - 176]
	mov ecx, dword ptr [rdi + rax]
	mov eax, dword ptr [rdi + rax + 3]
	xor ecx, edx
	xor eax, esi
	or eax, ecx
	jne .La9ce5
	mov rcx, qword ptr [rip + __error_ptr]
	lea rbx, [rbp - 577]
.La9f61:
	movzx eax, byte ptr [rbx + 1]
	inc rbx
	cmp al, 32
	je .La9f61
	add al, -48
	lea rdx, [rip + aBadItemVariant]
	cmp al, 9
	ja .La9cd0
	call rcx
	mov dword ptr [rax], 0
	mov edx, 10
	cmp byte ptr [rbx], 48
	jne .La9f9f
	movzx eax, byte ptr [rbx + 1]
	mov ecx, 16
	and al, -33
	cmp al, 88
	cmove edx, ecx
.La9f9f:
	mov rdi, rbx
	lea rsi, [rbp - 1216]
	call qword ptr [rip + strtoull_ptr]
	mov rbx, rax
	mov rax, qword ptr [rbp - 1216]
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [rip + aBadItemVariant]
.La9fc4:
	movzx ecx, byte ptr [rax]
	cmp ecx, 32
	jne .Laa179
	inc rax
	jmp .La9fc4
.La9fd5:
	cmp rax, 4
	sete cl
	cmp r15d, 3
	sete dl
	and dl, cl
	cmp dl, 1
	jne .La9d66
	mov rcx, qword ptr [rbp - 176]
	cmp dword ptr [rdi + rcx], 1852794222
	jne .La9d66
	mov rcx, qword ptr [rip + __error_ptr]
	lea rbx, [rbp - 577]
.Laa010:
	movzx eax, byte ptr [rbx + 1]
	inc rbx
	cmp al, 32
	je .Laa010
	add al, -48
	lea rdx, [rip + aBadNeon]
	cmp al, 9
	ja .La9cd0
	call rcx
	mov dword ptr [rax], 0
	mov edx, 10
	cmp byte ptr [rbx], 48
	jne .Laa04e
	movzx eax, byte ptr [rbx + 1]
	mov ecx, 16
	and al, -33
	cmp al, 88
	cmove edx, ecx
.Laa04e:
	mov rdi, rbx
	lea rsi, [rbp - 1216]
	call qword ptr [rip + strtoull_ptr]
	mov rbx, rax
	mov rax, qword ptr [rbp - 1216]
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [rip + aBadNeon]
.Laa073:
	movzx ecx, byte ptr [rax]
	cmp ecx, 32
	jne .Laa218
	inc rax
	jmp .Laa073
.Laa084:
	lea rbx, [rbp - 577]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Laa090:
	movzx eax, byte ptr [rbx + 1]
	inc rbx
	cmp al, 32
	je .Laa090
	add al, -48
	cmp al, 9
	ja .Laa0f5
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], 0
	mov edx, 10
	cmp byte ptr [rbx], 48
	jne .Laa0c7
	movzx eax, byte ptr [rbx + 1]
	mov ecx, 16
	and al, -33
	cmp al, 88
	cmove edx, ecx
.Laa0c7:
	mov rdi, rbx
	lea rsi, [rbp - 1216]
	call qword ptr [rip + strtoull_ptr]
	mov rbx, rax
	mov rax, qword ptr [rbp - 1216]
	mov rdx, qword ptr [rip + __error_ptr]
.Laa0e8:
	movzx ecx, byte ptr [rax]
	cmp ecx, 32
	jne .Laa0f9
	inc rax
	jmp .Laa0e8
.Laa0f5:
	xor eax, eax
	jmp .Laa15d
.Laa0f9:
	test ecx, ecx
	jne .Laa157
	call rdx
	cmp dword ptr [rax], 0
	mov rax, rbx
	mov rdx, qword ptr [rbp - 88]
	sete cl
	shr rax, 32
	sete al
	and al, cl
	cmovne rdx, rbx
	mov qword ptr [rbp - 88], rdx
	jmp .Laa159
.Laa11f:
	test ecx, ecx
	jne .La9cd0
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [rip + aBadOutfitBase]
	jne .La9cd0
	mov rax, rbx
	shr rax, 32
	jne .La9cd0
	mov qword ptr [rbp - 88], rbx
	jmp .La9ce1
.Laa157:
	xor eax, eax
.Laa159:
	mov rdi, qword ptr [rbp - 48]
.Laa15d:
	cmp qword ptr [rbp - 88], 0
	setne cl
	and cl, al
	movzx eax, cl
	mov dword ptr [rbp - 192], eax
	jmp .La9ce1
.Laa175:
	mov bl, 1
	jmp .Laa1b6
.Laa179:
	test ecx, ecx
	jne .La9cd0
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [rip + aBadItemVariant]
	jne .La9cd0
	mov rax, rbx
	shr rax, 32
	jne .La9cd0
	mov qword ptr [rbp - 248], rbx
	jmp .La9ce1
.Laa1b4:
	xor ebx, ebx
.Laa1b6:
	lea rax, [rip + strcasecmp]
	lea rdi, [rbp - 576]
	lea rsi, [rip + aFalse]
	call rax
	test eax, eax
	je .Laa1e9
	movzx eax, byte ptr [rbp - 576]
	xor al, 48
	or al, byte ptr [rbp - 575]
	sete al
	or al, bl
	cmp al, 1
	jne .Laa1f0
.Laa1e9:
	mov byte ptr [r12 + 21], bl
	jmp .Laa20f
.Laa1f0:
	mov rax, qword ptr [r12 + 40]
	lea rcx, [rip + aBadIsattached]
	test rax, rax
	cmove rax, rcx
	mov qword ptr [r12 + 40], rax
	xor eax, eax
	mov byte ptr [r12 + 21], al
.Laa20f:
	mov rbx, qword ptr [rbp - 64]
	jmp .La9f18
.Laa218:
	test ecx, ecx
	jne .La9cd0
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [rip + aBadNeon]
	jne .La9cd0
	cmp rbx, 256
	jae .La9cd0
	mov rax, qword ptr [rbp - 304]
	mov qword ptr [rbp - 288], rbx
	mov byte ptr [rax + 65], bl
	jmp .La9ce1
.Laa25d:
	cmp dword ptr [rbp - 192], 0
	mov byte ptr [rbp - 168], dil
	mov rdi, qword ptr [rbp - 48]
	sete cl
	jmp .Laa298
.Laa274:
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 80]
	mov cl, 1
	mov qword ptr [rbp - 88], 0
	mov qword ptr [rbp - 248], 0
	lea r9, [rip + aIsNotClosed]
.Laa298:
	mov rdx, qword ptr [rbp - 288]
	mov r12d, dword ptr [rbp - 112]
	mov r10, qword ptr [rip + __error_ptr]
	lea r8, [rip + aBadOutfitBase]
	lea r11, [rip + aBadItemVariant]
	mov qword ptr [rbp - 120], rdx
	mov rdx, qword ptr [rbp - 136]
	test eax, eax
	js .Lace22
	cmp r15d, 4
	jne .Laa312
	cmp r12d, 72
	je .Laaf98
	movsxd rax, r12d
	lea r15, [rip + spooner_current_record_v1003]
	lea rdx, [rax + 2*rax]
	mov rax, rdx
	shl rax, 4
	add rax, r15
	mov r15d, dword ptr [rbp - 152]
	test cl, cl
	je .Laa45d
	mov rcx, qword ptr [rax + 40]
	lea rdx, [rip + aAPartHasNoVali]
	jmp .Laa483
.Laa312:
	cmp r15d, 5
	jne .Laa365
	cmp r12d, 72
	je .Laa365
	movsxd rax, r12d
	lea r15, [rip + spooner_current_record_v1003]
	lea rax, [rax + 2*rax]
	mov rdx, rax
	shl rdx, 4
	cmp byte ptr [rdx + r15 + 28], 2
	lea rcx, [r15 + rdx]
	jb .Laa49a
	mov rax, qword ptr [rcx + 40]
	lea rdx, [rip + aTwoOutfitsInOn]
	test rax, rax
	cmove rax, rdx
	mov rdx, qword ptr [rbp - 136]
	mov qword ptr [rcx + 40], rax
	jmp .Laaf98
.Laa365:
	cmp r15d, 6
	jne .Laaf98
	mov r15d, dword ptr [rbp - 152]
	cmp r12d, 72
	je .Laaf9f
	movsxd rax, r12d
	lea rax, [rax + 2*rax]
	mov rdx, rax
	shl rdx, 5
	movzx esi, word ptr [rdx + r13 + 60]
	test si, si
	je .Laab81
	shl rax, 4
	lea r12, [rip + spooner_current_record_v1003]
	add rax, r12
	test cl, cl
	je .Laa6f4
	mov rcx, qword ptr [rax + 40]
	lea rdx, [rip + aAnItemHasNoVal]
	jmp .Laab76
.Laa3c3:
	mov r8, qword ptr [rbp - 128]
	lea ecx, [r8 + 2]
	cmp r10d, ecx
	setne dl
	cmp rbx, 4
	setne sil
	sete al
	or sil, dl
	jne .Laa4d6
	mov rax, qword ptr [rbp - 88]
	cmp dword ptr [rdi + rax], 1953653072
	sete al
	test r10d, r10d
	setg cl
	and cl, al
	mov al, 1
	cmp cl, 1
	jne .Laa625
	lea ecx, [r10 - 1]
	mov rbx, qword ptr [rbp - 64]
	cmp qword ptr [rbp + 8*rcx - 912], 17
	jne .Laa629
	mov rcx, qword ptr [rbp + 8*rcx - 784]
	vmovdqa xmm1, xmmword ptr [rip + maps_block_ab74b0]
	movzx edx, byte ptr [rdi + rcx + 16]
	vpxor xmm1, xmm1, xmmword ptr [rdi + rcx]
	vmovd xmm0, edx
	vpxor xmm0, xmm0, xmmword ptr [rip + maps_block_ab9360]
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	jne .Laa629
	mov r15d, 4
	jmp .La9c30
.Laa45d:
	cmp byte ptr [rax + 27], 1
	ja .Laa478
	shl rdx, 5
	movzx ecx, word ptr [rdx + r13 + 60]
	cmp cx, 250
	jb .Laa87d
.Laa478:
	mov rcx, qword ptr [rax + 40]
	lea rdx, [rip + aTooManyParts25]
.Laa483:
	test rcx, rcx
	cmove rcx, rdx
	mov rdx, qword ptr [rbp - 136]
	mov qword ptr [rax + 40], rcx
	jmp .Laaf9f
.Laa49a:
	mov rdx, qword ptr [rbp - 144]
	mov r15d, dword ptr [rbp - 152]
	cmp edx, 2048
	jb .Laa5f3
	mov rax, qword ptr [rcx + 40]
	lea rdx, [rip + aTooManyPartsIt]
	test rax, rax
	cmove rax, rdx
	mov rdx, qword ptr [rbp - 136]
	mov qword ptr [rcx + 40], rax
	jmp .Laaf9f
.Laa4d6:
	cmp r10d, ecx
	setne cl
	cmp rbx, 6
	mov rbx, qword ptr [rbp - 64]
	setne dl
	or dl, cl
	jne .Laa629
	mov rdx, qword ptr [rbp - 88]
	mov ecx, 1718908239
	mov eax, dword ptr [rdi + rdx]
	xor eax, ecx
	movzx ecx, word ptr [rdi + rdx + 4]
	xor ecx, 29801
	or ecx, eax
	sete al
	test r10d, r10d
	setg cl
	and cl, al
	cmp cl, 1
	jne .La9c30
	lea eax, [r10 - 1]
	cmp qword ptr [rbp + 8*rax - 912], 13
	jne .La9c30
	mov rax, qword ptr [rbp + 8*rax - 784]
	movabs rdx, 7309464731988026704
	movabs rsi, 8315168235865862255
	mov rcx, qword ptr [rdi + rax]
	mov rax, qword ptr [rdi + rax + 5]
	xor rcx, rdx
	xor rax, rsi
	or rax, rcx
	jne .La9c30
	mov eax, dword ptr [rbp - 112]
	lea rdx, [rip + spooner_current_record_v1003]
	mov r15d, 5
	lea rax, [rax + 2*rax]
	mov rcx, rax
	shl rax, 5
	shl rcx, 4
	inc byte ptr [rcx + rdx + 28]
	mov byte ptr [rcx + rdx + 29], 2
	mov rcx, qword ptr [rbp - 144]
	mov word ptr [rax + r13 + 58], cx
	mov word ptr [rax + r13 + 60], 0
	jmp .La9c30
.Laa5a7:
	mov eax, dword ptr [rbp - 112]
	mov rbx, qword ptr [rbp - 64]
	mov r15d, 2
	lea rax, [rax + 2*rax]
	shl rax, 4
	mov byte ptr [rax + rsi + 21], 0
	movzx ecx, byte ptr [rax + rsi + 22]
	inc cl
	mov byte ptr [rax + rsi + 22], cl
	cmp cl, 2
	jb .La9c30
	add rax, rsi
	lea rdx, [rip + aMultipleAttach]
	mov rcx, qword ptr [rax + 40]
	test rcx, rcx
	cmove rcx, rdx
	mov qword ptr [rax + 40], rcx
	jmp .La9c30
.Laa5f3:
	mov r12, qword ptr [rbp - 88]
	mov ecx, edx
	inc edx
	shl rax, 5
	mov qword ptr [rbp - 144], rdx
	lea rdx, [rip + spooner_parsed_ids_v1003]
	mov word ptr [rax + r13 + 60], 1
	mov dword ptr [rdx + 4*rcx], r12d
	mov rdx, qword ptr [rbp - 136]
	jmp .Laaf9f
.Laa625:
	mov rbx, qword ptr [rbp - 64]
.Laa629:
	lea ecx, [r8 + 3]
	cmp r10d, ecx
	setne cl
	xor al, 1
	or al, cl
	mov rax, qword ptr [rbp - 88]
	jne .La9c30
	cmp dword ptr [rdi + rax], 1835365449
	sete al
	test r10d, r10d
	setg cl
	and cl, al
	cmp cl, 1
	jne .La9c30
	lea eax, [r10 - 1]
	cmp qword ptr [rbp + 8*rax - 912], 6
	jne .La9c30
	mov rax, qword ptr [rbp + 8*rax - 784]
	mov edx, 1718908239
	mov ecx, dword ptr [rdi + rax]
	movzx eax, word ptr [rdi + rax + 4]
	xor ecx, edx
	xor eax, 29801
	or eax, ecx
	jne .La9c30
	mov rax, qword ptr [rbp - 192]
	cmp qword ptr [rbp + 8*rax - 928], 13
	jne .Lab256
	mov rax, qword ptr [rbp - 192]
	mov rdi, qword ptr [rbp - 48]
	movabs rdx, 7309464731988026704
	movabs rsi, 8315168235865862255
	add rax, -2
	mov rax, qword ptr [rbp + 8*rax - 784]
	mov rcx, qword ptr [rdi + rax]
	mov rax, qword ptr [rdi + rax + 5]
	xor rcx, rdx
	xor rax, rsi
	or rax, rcx
	mov eax, 6
	cmove r15d, eax
	jmp .La9c2c
.Laa6f4:
	cmp si, 510
	ja .Laab6b
	cmp byte ptr [rax + 28], 2
	jae .Laab6b
	mov rcx, qword ptr [rbp - 144]
	add ecx, 4294965249
	cmp ecx, 4294965246
	ja .Laaf49
	mov rcx, qword ptr [rax + 40]
	lea rdx, [rip + aTooManyPartsIt]
	test rcx, rcx
	cmove rcx, rdx
	mov qword ptr [rax + 40], rcx
	jmp .Laaf86
.Laa73d:
	cmp dword ptr [rbp - 104], 2
	jl .Laa79e
	mov rcx, qword ptr [rbp - 128]
	add ecx, 3
	cmp dword ptr [rbp - 104], ecx
	jne .Laa79e
	mov rcx, qword ptr [rbp - 104]
	add ecx, -2
	cmp qword ptr [rbp + 8*rcx - 912], 13
	jne .Laa79e
	mov rcx, qword ptr [rbp + 8*rcx - 784]
	movabs r9, 7309464731988026704
	mov al, 1
	mov rdx, qword ptr [rdi + rcx]
	mov rcx, qword ptr [rdi + rcx + 5]
	xor rdx, r9
	movabs r9, 8315168235865862255
	xor rcx, r9
	lea r9, [rip + aIsNotClosed]
	or rcx, rdx
	je .La9a7c
.Laa79e:
	shl r15, 4
	lea rdx, [rip + spooner_current_record_v1003]
	lea rcx, [rip + aRelationshipMu]
	jmp .Laa826
.Laa7b2:
	vmovdqa xmm0, xmmword ptr [rip + maps_block_ab8380]
	mov rcx, qword ptr [rbp - 104]
	mov rdi, qword ptr [rbp - 48]
	lea r11, [rip + aBadItemVariant]
	cmp ecx, 2
	jl .Laa814
	mov rax, qword ptr [rbp - 128]
	add eax, 3
	cmp ecx, eax
	jne .Laa814
	lea eax, [rcx - 2]
	cmp qword ptr [rbp + 8*rax - 912], 10
	jne .Laa814
	mov rax, qword ptr [rbp + 8*rax - 784]
	movabs rdx, 7308612546338255937
	mov rcx, qword ptr [rdi + rax]
	movzx eax, word ptr [rdi + rax + 8]
	xor rcx, rdx
	xor rax, 29806
	or rax, rcx
	je .Lab248
.Laa814:
	shl r15, 4
	lea rdx, [rip + spooner_current_record_v1003]
	lea rcx, [rip + aAttachedtotrai]
.Laa826:
	mov rax, qword ptr [r15 + rdx + 40]
	test rax, rax
	cmove rax, rcx
	mov qword ptr [r15 + rdx + 40], rax
	jmp .Lab1ba
.Laa83c:
	mov rax, qword ptr [rbp - 128]
	shl r15, 4
	lea rcx, [rip + spooner_current_record_v1003]
	add r15, rcx
	add eax, 2
	cmp dword ptr [rbp - 104], eax
	jne .Laab91
	movzx eax, byte ptr [r15 + 23]
	inc al
	mov byte ptr [r15 + 23], al
	cmp al, 2
	jb .Lab00e
	mov rax, qword ptr [r15 + 40]
	lea rcx, [rip + aMultipleTowedb]
	jmp .Lab13a
.Laa87d:
	cmp dword ptr [rbp - 144], 2048
	jb .Laadcb
	mov rcx, qword ptr [rax + 40]
	lea rdx, [rip + aTooManyPartsIn]
	jmp .Laa483
	mov rax, qword ptr [rbp - 56]
	movabs rdx, 8314006017497395021
	mov rcx, qword ptr [rax]
	xor rcx, rdx
	movzx edx, byte ptr [rax + 8]
	xor rdx, 104
	or rdx, rcx
	je .Laae96
	mov rcx, qword ptr [rax]
	movabs rdx, 8021032318471729734
	xor rcx, rdx
	movzx edx, byte ptr [rax + 8]
	xor rdx, 115
	or rdx, rcx
	je .Lab0a9
	mov rcx, qword ptr [rax]
	movabs rdx, 7809920648223290185
	xor rcx, rdx
	movzx edx, byte ptr [rax + 8]
	xor rdx, 101
	or rdx, rcx
	jne .Laa9e8
	add r15, 63
	lea rdi, [rbp - 576]
	mov edx, 4
	mov ecx, 1
	mov rsi, r15
	call xml_parse_flag_ad490
	mov r10, qword ptr [rip + __error_ptr]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 48]
	lea r9, [rip + aIsNotClosed]
	lea r8, [rip + aBadOutfitBase]
	lea r11, [rip + aBadItemVariant]
	test eax, eax
	jne .Lab1ba
	mov rbx, qword ptr [rbp - 96]
	lea rdx, [rip + spooner_current_record_v1003]
	lea rcx, [rip + aBadIsvisible]
	jmp .Lab101
	mov rax, qword ptr [rbp - 56]
	movabs rcx, 7308604759679918408
	cmp qword ptr [rax], rcx
	jne .Laa9e8
	add r15, 72
	lea rsi, [rbp - 576]
	mov rdi, r15
	call copy_safe_short_name_ad3f0
	mov r10, qword ptr [rip + __error_ptr]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 48]
	lea r9, [rip + aIsNotClosed]
	lea r8, [rip + aBadOutfitBase]
	lea r11, [rip + aBadItemVariant]
	jmp .Lab1ba
	mov rax, qword ptr [rbp - 56]
	movabs rdx, 5218653173768089161
	movabs r9, 7308326720556788833
	mov rcx, qword ptr [rax]
	mov rax, qword ptr [rax + 5]
	xor rax, r9
	xor rcx, rdx
	lea r9, [rip + aIsNotClosed]
	or rax, rcx
	je .Laaec1
.Laa9e8:
	cmp byte ptr [rbp - 88], 0
	je .Laaa15
	mov rax, qword ptr [rbp - 56]
	movabs rdx, 7164780014570402633
	mov rcx, qword ptr [rax]
	xor rcx, rdx
	mov edx, dword ptr [rax + 8]
	xor rdx, 1701601897
	or rdx, rcx
	je .Laad6e
.Laaa15:
	cmp rbx, 5
	je .Laaa91
	cmp rbx, 16
	jne .Laaaad
	mov rax, qword ptr [rbp - 56]
	vpxor xmm0, xmm0, xmmword ptr [rax]
	vptest xmm0, xmm0
	jne .Laaaad
	add r15, 63
	lea rdi, [rbp - 576]
	mov edx, 2
	xor ecx, ecx
	mov rsi, r15
	call xml_parse_flag_ad490
	mov r10, qword ptr [rip + __error_ptr]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 48]
	lea r9, [rip + aIsNotClosed]
	lea r8, [rip + aBadOutfitBase]
	lea r11, [rip + aBadItemVariant]
	test eax, eax
	jne .Lab1ba
	mov rbx, qword ptr [rbp - 96]
	lea rdx, [rip + spooner_current_record_v1003]
	lea rcx, [rip + aBadIscollision]
	jmp .Lab101
.Laaa91:
	mov rax, qword ptr [rbp - 56]
	mov edx, 1818321747
	mov ecx, dword ptr [rax]
	movzx eax, byte ptr [rax + 4]
	xor ecx, edx
	xor eax, 101
	or eax, ecx
	je .Lab043
.Laaaad:
	cmp byte ptr [rbp - 88], 0
	je .Laaada
	mov rdx, qword ptr [rbp - 56]
	movabs rcx, 5510563615052230735
	mov rax, qword ptr [rdx]
	xor rax, rcx
	mov ecx, dword ptr [rdx + 8]
	xor rcx, 1818588773
	or rcx, rax
	je .Laaef9
.Laaada:
	cmp rbx, 11
	je .Laae05
	cmp rbx, 15
	jne .Lab1ba
	cmp dword ptr [rbp - 68], 5
	jne .Lab1ba
	mov rdx, qword ptr [rbp - 56]
	movabs rcx, 7947008797625642064
	mov rax, qword ptr [rdx]
	mov rbx, qword ptr [rdx + 7]
	movabs rdx, 7308324500362851950
	xor rax, rcx
	xor rbx, rdx
	or rbx, rax
	jne .Lab1ba
	cmp dword ptr [rbp - 112], 0
	jne .Lab1ba
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 1216]
	mov edx, 1
	xor ecx, ecx
	mov byte ptr [rbp - 1216], 0
	call xml_parse_flag_ad490
	test eax, eax
	je .Lab196
	movzx eax, byte ptr [rbp - 1216]
	mov dword ptr [rip + maps_int_46496c4], eax
	jmp .Lab196
.Laab6b:
	mov rcx, qword ptr [rax + 40]
	lea rdx, [rip + aTooManyItems25]
.Laab76:
	test rcx, rcx
	cmove rcx, rdx
	mov qword ptr [rax + 40], rcx
.Laab81:
	mov rdx, qword ptr [rbp - 136]
	mov rsi, qword ptr [rbp - 80]
	jmp .Laaf9f
.Laab91:
	mov rax, qword ptr [r15 + 40]
	lea rcx, [rip + aTowedbyMustBeO]
	test rax, rax
	cmove rax, rcx
	mov qword ptr [r15 + 40], rax
	jmp .Lab1b3
.Laabac:
	mov rdx, qword ptr [rbp + 8*rcx - 784]
	movabs r9, 7309464731988026704
	movabs rcx, 8315168235865862255
	mov rsi, qword ptr [rdi + rdx]
	mov rdx, qword ptr [rdi + rdx + 5]
	xor rsi, r9
	xor rdx, rcx
	lea r9, [rip + aIsNotClosed]
	or rdx, rsi
	mov rsi, qword ptr [rbp - 80]
	jne .Lab1ba
	mov byte ptr [rbp - 656], 0
	test al, al
	jne .Laac25
	mov rax, qword ptr [rbp - 56]
	vmovdqa xmm1, xmmword ptr [rip + maps_block_ab76a0]
	movzx ecx, byte ptr [rax + 16]
	vpxor xmm1, xmm1, xmmword ptr [rax]
	vmovd xmm0, ecx
	vpxor xmm0, xmm0, xmmword ptr [rip + maps_block_ab8370]
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	je .Lab4b9
.Laac25:
	cmp byte ptr [rbp - 88], 0
	je .Laac52
	mov rdx, qword ptr [rbp - 56]
	movabs rcx, 7957695015158572370
	mov rax, qword ptr [rdx]
	xor rax, rcx
	mov ecx, dword ptr [rdx + 8]
	xor rcx, 1885956211
	or rcx, rax
	je .Lab63d
.Laac52:
	cmp rbx, 8
	je .Lab5b0
	cmp rbx, 9
	je .Lab506
	cmp rbx, 10
	jne .Lab196
	mov rdx, qword ptr [rbp - 56]
	movabs rcx, 7598807603940519489
	mov rax, qword ptr [rdx]
	xor rax, rcx
	movzx ecx, word ptr [rdx + 8]
	xor rcx, 25974
	or rcx, rax
	jne .Lab196
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 656]
	mov edx, 1
	xor ecx, ecx
	call xml_parse_flag_ad490
	test eax, eax
	je .Lab894
	mov rdx, qword ptr [rbp - 96]
	movzx eax, byte ptr [rbp - 656]
	lea rcx, [rip + spooner_current_record_v1003]
	shl rdx, 4
	mov byte ptr [rdx + rcx + 30], al
	jmp .Lab196
.Laacd9:
	mov dword ptr [rbp - 88], eax
	mov rax, qword ptr [rbp + 8*rcx - 784]
	movabs r9, 7308612546338255937
	mov rdx, qword ptr [rdi + rax]
	movzx eax, word ptr [rdi + rax + 8]
	xor rdx, r9
	xor rax, 29806
	lea r9, [rip + aIsNotClosed]
	or rax, rdx
	jne .Lab1ba
	mov dword ptr [rbp - 104], 0
.Laad17:
	lea rax, [rbx - 1]
	cmp rax, 4
	ja .Lab39b
	lea rdx, [rip + jpt_AAD33]
	movsxd rax, dword ptr [rdx + 4*rax]
	add rax, rdx
	jmp rax
	mov rax, qword ptr [rbp - 56]
	mov ebx, 2
	cmp byte ptr [rax], 90
	je .Lab691
	mov rax, qword ptr [rbp - 56]
	xor ebx, ebx
	mov ecx, 1
	movzx eax, byte ptr [rax]
	cmp al, 88
	setne bl
	neg ebx
	cmp al, 89
	cmove ebx, ecx
	test ebx, ebx
	jns .Lab691
	jmp .Lab440
.Laad6e:
	add r15, 63
	lea rdi, [rbp - 576]
	mov edx, 8
	xor ecx, ecx
	mov rsi, r15
	call xml_parse_flag_ad490
	mov r10, qword ptr [rip + __error_ptr]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 48]
	lea r9, [rip + aIsNotClosed]
	lea r8, [rip + aBadOutfitBase]
	lea r11, [rip + aBadItemVariant]
	test eax, eax
	jne .Lab1ba
	mov rbx, qword ptr [rbp - 96]
	lea rdx, [rip + spooner_current_record_v1003]
	lea rcx, [rip + aBadIsinvincibl]
	jmp .Lab101
.Laadcb:
	mov rsi, qword ptr [rbp - 144]
	mov r12, qword ptr [rbp - 88]
	add rdx, r13
	inc ecx
	mov word ptr [rdx + 60], cx
	mov rdx, qword ptr [rbp - 136]
	mov eax, esi
	inc esi
	mov qword ptr [rbp - 144], rsi
	lea rsi, [rip + spooner_parsed_ids_v1003]
	mov dword ptr [rsi + 4*rax], r12d
	mov rsi, qword ptr [rbp - 80]
	jmp .Laaf9f
.Laae05:
	cmp dword ptr [rbp - 68], 5
	jne .Lab1ba
	mov rdx, qword ptr [rbp - 56]
	movabs rcx, 7800641809736100944
	mov rax, qword ptr [rdx]
	mov rbx, qword ptr [rdx + 3]
	movabs rdx, 7018983629513713017
	xor rax, rcx
	xor rbx, rdx
	or rbx, rax
	jne .Lab1ba
	cmp dword ptr [rbp - 112], 0
	jne .Lab1ba
	mov edx, 100
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 120]
	call xml_parse_unsigned_ad330
	mov r10, qword ptr [rip + __error_ptr]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 48]
	lea r9, [rip + aIsNotClosed]
	lea r8, [rip + aBadOutfitBase]
	lea r11, [rip + aBadItemVariant]
	test eax, eax
	je .Lab1ba
	mov eax, dword ptr [rbp - 120]
	mov dword ptr [rip + maps_int_46496cc], eax
	jmp .Lab1ba
.Laae96:
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 120]
	mov rdx, -1
	call xml_parse_unsigned_ad330
	test eax, eax
	je .Lab15b
	mov rax, qword ptr [rbp - 120]
	mov qword ptr [r15], rax
	jmp .Lab196
.Laaec1:
	mov edx, 4294967295
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 120]
	call xml_parse_unsigned_ad330
	test eax, eax
	je .Lab16f
	mov rcx, qword ptr [rbp - 96]
	mov eax, dword ptr [rbp - 120]
	lea r11, [rip + spooner_current_record_v1003]
	shl rcx, 4
	mov dword ptr [rcx + r11], eax
	jmp .Lab196
.Laaef9:
	mov edx, 255
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 120]
	call xml_parse_unsigned_ad330
	mov r10, qword ptr [rip + __error_ptr]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 48]
	lea r9, [rip + aIsNotClosed]
	lea r8, [rip + aBadOutfitBase]
	lea r11, [rip + aBadItemVariant]
	test eax, eax
	je .Lab1ba
	movzx eax, byte ptr [rbp - 120]
	not al
	mov byte ptr [r15 + 69], al
	jmp .Lab1ba
.Laaf49:
	mov r15, qword ptr [rbp - 144]
	mov r12, qword ptr [rbp - 88]
	lea r8, [rip + spooner_parsed_ids_v1003]
	add rdx, r13
	add esi, 2
	mov word ptr [rdx + 60], si
	mov ecx, r15d
	lea eax, [r15 + 1]
	add r15d, 2
	mov dword ptr [r8 + 4*rcx], r12d
	mov rcx, qword ptr [rbp - 248]
	mov qword ptr [rbp - 144], r15
	mov dword ptr [r8 + 4*rax], ecx
.Laaf86:
	mov rdx, qword ptr [rbp - 136]
	mov rsi, qword ptr [rbp - 80]
	lea r8, [rip + aBadOutfitBase]
.Laaf98:
	mov r15d, dword ptr [rbp - 152]
.Laaf9f:
	cmp dword ptr [rbp - 200], 0
	mov r12, qword ptr [rbp - 240]
	mov ecx, dword ptr [rbp - 156]
	je .Laafff
	cmp dword ptr [rbp - 112], 0
	js .Laafeb
	mov rcx, qword ptr [rbp - 104]
	cmp ecx, dword ptr [rbp - 128]
	jne .Laafeb
	cmp dword ptr [rbp - 68], 4
	mov qword ptr [rbp - 128], 0
	sete al
	test ecx, ecx
	setne cl
	or cl, al
	cmp cl, 1
	jne .Laafeb
	movzx eax, byte ptr [rbp - 196]
	dec eax
	mov dword ptr [rbp - 112], eax
.Laafeb:
	mov rcx, qword ptr [rbp - 104]
	mov eax, 2
	test ecx, ecx
	cmove r15d, eax
	jmp .Lab22a
.Laafff:
	mov dword ptr [rbp - 96], ecx
	mov qword ptr [rbp - 232], r12
	jmp .Lab22a
.Lab00e:
	mov edx, 4294967295
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 120]
	call xml_parse_unsigned_ad330
	mov rcx, qword ptr [rbp - 120]
	test rcx, rcx
	setne dl
	test al, dl
	je .Lab12f
	mov byte ptr [r15 + 20], 3
	mov dword ptr [r15 + 4], ecx
	jmp .Lab196
.Lab043:
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 1216]
	call xml_parse_float_ad530
	test eax, eax
	je .Lab147
	vmovss xmm0, dword ptr [rbp - 1216]
	vucomiss xmm0, dword ptr [rip + maps_int_aee098]
	jb .Lab147
	vmovss xmm1, dword ptr [rip + int_aedae0]
	vucomiss xmm1, xmm0
	jb .Lab147
	vmovss xmm1, dword ptr [rip + int_aee210]
	vmovss xmm2, dword ptr [rip + int_aedd28]
	vfmadd213ss xmm0, xmm1, xmm2
	vcvttss2si eax, xmm0
	mov word ptr [r15 + 56], ax
	jmp .Lab196
.Lab0a9:
	add r15, 63
	lea rdi, [rbp - 576]
	mov edx, 1
	xor ecx, ecx
	mov rsi, r15
	call xml_parse_flag_ad490
	mov r10, qword ptr [rip + __error_ptr]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 48]
	lea r9, [rip + aIsNotClosed]
	lea r8, [rip + aBadOutfitBase]
	lea r11, [rip + aBadItemVariant]
	test eax, eax
	jne .Lab1ba
	mov rbx, qword ptr [rbp - 96]
	lea rdx, [rip + spooner_current_record_v1003]
	lea rcx, [rip + aBadFrozenpos]
.Lab101:
	shl rbx, 4
	mov rax, qword ptr [rbx + rdx + 40]
	test rax, rax
	cmove rax, rcx
	mov qword ptr [rbx + rdx + 40], rax
	jmp .Lab1ba
.Lab11b:
	mov rdx, qword ptr [rbp - 96]
	lea r11, [rip + spooner_current_record_v1003]
	lea rcx, [rip + aBadType1Ped2Ve]
	jmp .Lab181
.Lab12f:
	mov rax, qword ptr [r15 + 40]
	lea rcx, [rip + aBadTowedbyInit]
.Lab13a:
	test rax, rax
	cmove rax, rcx
	mov qword ptr [r15 + 40], rax
	jmp .Lab196
.Lab147:
	mov rdx, qword ptr [rbp - 96]
	lea r11, [rip + spooner_current_record_v1003]
	lea rcx, [rip + aScaleIsNot0110]
	jmp .Lab181
.Lab15b:
	mov rdx, qword ptr [rbp - 96]
	lea r11, [rip + spooner_current_record_v1003]
	lea rcx, [rip + aBadModelhash]
	jmp .Lab181
.Lab16f:
	mov rdx, qword ptr [rbp - 96]
	lea r11, [rip + spooner_current_record_v1003]
	lea rcx, [rip + aBadInitialhand]
.Lab181:
	shl rdx, 4
	mov rax, qword ptr [rdx + r11 + 40]
	test rax, rax
	cmove rax, rcx
	mov qword ptr [rdx + r11 + 40], rax
.Lab196:
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 80]
	mov r10, qword ptr [rip + __error_ptr]
	lea r8, [rip + aBadOutfitBase]
	lea r11, [rip + aBadItemVariant]
.Lab1b3:
	lea r9, [rip + aIsNotClosed]
.Lab1ba:
	mov ebx, dword ptr [rbp - 112]
	mov r15, qword ptr [rbp - 128]
	mov ecx, dword ptr [rbp - 156]
	mov eax, dword ptr [rbp - 276]
	mov dword ptr [rbp - 96], 4294967295
	test ebx, ebx
	mov edx, ebx
	setns byte ptr [rbp - 56]
	inc r12
	cmp ecx, r15d
	sete byte ptr [rbp - 88]
	test r15d, r15d
	cmovne edx, eax
	cmp dword ptr [rbp - 68], 4
	cmove edx, eax
	movzx eax, byte ptr [rbp - 88]
	test byte ptr [rbp - 56], al
	mov eax, 0
	cmovne r15d, eax
	cmovne ebx, edx
	mov rdx, qword ptr [rbp - 136]
	test ecx, ecx
	mov eax, 2
	mov qword ptr [rbp - 128], r15
	mov r15d, dword ptr [rbp - 152]
	mov dword ptr [rbp - 112], ebx
	mov rbx, qword ptr [rbp - 64]
	cmove r15d, eax
.Lab22a:
	cmp r12, rbx
	jae .Lac2e2
	mov eax, ecx
	mov qword ptr [rbp - 104], rax
	cmp r15d, 2
	jl .La9280
	jmp .Lac2e2
.Lab248:
	mov dword ptr [rbp - 88], 0
	xor eax, eax
	jmp .La9a7c
.Lab256:
	mov rbx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 48]
	jmp .La9c30
	mov rax, qword ptr [rbp - 56]
	cmp dword ptr [rax], 1819045714
	je .Lab68c
	cmp byte ptr [rbp - 104], 0
	jne .Lab196
	mov rax, qword ptr [rbp - 56]
	cmp dword ptr [rax], 1701736258
	jne .Lab440
	lea rax, [rip + strcasecmp]
	lea rdi, [rbp - 576]
	lea rsi, [rip + aRoot]
	call rax
	neg eax
	lea rdi, [rbp - 576]
	lea rsi, [rip + aSkelHead]
	sbb ebx, ebx
	.byte 0x67,0xe8,0x44,0x87,0xfc,0xff
	test eax, eax
	mov eax, 1
	lea rdi, [rbp - 576]
	lea rsi, [rip + aSkelSpine3]
	cmove ebx, eax
	.byte 0x67,0xe8,0x26,0x87,0xfc,0xff
	test eax, eax
	mov eax, 2
	lea rdi, [rbp - 576]
	lea rsi, [rip + aSkelLHand]
	cmove ebx, eax
	.byte 0x67,0xe8,0x08,0x87,0xfc,0xff
	test eax, eax
	mov eax, 3
	lea rdi, [rbp - 576]
	lea rsi, [rip + aSkelRHand]
	cmove ebx, eax
	.byte 0x67,0xe8,0xea,0x86,0xfc,0xff
	test eax, eax
	mov eax, 4
	lea rdi, [rbp - 576]
	lea rsi, [rip + aSkelPelvis]
	cmove ebx, eax
	.byte 0x67,0xe8,0xcc,0x86,0xfc,0xff
	test eax, eax
	mov ecx, 5
	cmove ebx, ecx
	test ebx, ebx
	js .Lab8b5
	mov byte ptr [r15 + 64], bl
	jmp .Lab196
	mov rcx, qword ptr [rbp - 56]
	movzx eax, word ptr [rcx]
	movzx edx, byte ptr [rcx + 2]
	xor eax, 24921
	xor edx, 119
	or dx, ax
	jne .Lab440
	mov ebx, 5
	jmp .Lab691
	mov rcx, qword ptr [rbp - 56]
	mov edx, 1668573520
	mov eax, dword ptr [rcx]
	movzx ecx, byte ptr [rcx + 4]
	xor eax, edx
	xor ecx, 104
	or ecx, eax
	jne .Lab440
	mov ebx, 3
	jmp .Lab691
.Lab39b:
	cmp rbx, 10
	setne al
	or al, byte ptr [rbp - 104]
	je .Lab418
	cmp rbx, 22
	setne al
	or al, byte ptr [rbp - 104]
	jne .Lab440
	mov rax, qword ptr [rbp - 56]
	vmovdqa xmm0, xmmword ptr [rip + maps_block_ab8690]
	vmovdqa xmm1, xmmword ptr [rip + maps_block_ab5d50]
	vpxor xmm0, xmm0, xmmword ptr [rax + 6]
	vpxor xmm1, xmm1, xmmword ptr [rax]
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	jne .Lab440
	add r15, 63
	lea rdi, [rbp - 576]
	mov edx, 16
	xor ecx, ecx
	mov rsi, r15
	call xml_parse_flag_ad490
	test eax, eax
	jne .Lab196
	mov rsi, qword ptr [rbp - 96]
	lea rcx, [rip + spooner_current_record_v1003]
	lea rdx, [rip + aBadCollisionwh]
	jmp .Lab6da
.Lab418:
	mov rcx, qword ptr [rbp - 56]
	movabs rdx, 7234303152486642753
	mov rax, qword ptr [rcx]
	xor rax, rdx
	movzx edx, word ptr [rcx + 8]
	xor rdx, 28500
	or rdx, rax
	je .Lab70e
.Lab440:
	mov eax, dword ptr [rbp - 88]
	or al, byte ptr [rbp - 104]
	jne .Lab196
	mov rcx, qword ptr [rbp - 56]
	vmovdqa xmm1, xmmword ptr [rip + maps_block_ab9170]
	movzx eax, byte ptr [rcx + 16]
	vpxor xmm1, xmm1, xmmword ptr [rcx]
	vmovd xmm0, eax
	vpxor xmm0, xmm0, xmmword ptr [rip + maps_block_ab7cc0]
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	jne .Lab196
	mov rsi, qword ptr [rbp - 96]
	lea rdx, [rip + spooner_current_record_v1003]
	mov byte ptr [rbp - 1216], 0
	shl rsi, 4
	movzx eax, byte ptr [rsi + rdx + 25]
	lea rbx, [rdx + rsi]
	lea ecx, [rax + 1]
	mov byte ptr [rsi + rdx + 25], cl
	test al, al
	je .Lab78c
	mov rax, qword ptr [rbx + 40]
	lea rcx, [rip + aMultipleAttach_0]
	jmp .Lab67c
.Lab4b9:
	mov rcx, qword ptr [rbp - 96]
	lea rax, [rip + spooner_current_record_v1003]
	shl rcx, 4
	cmp dword ptr [rcx + rax + 16], 0
	lea rbx, [rax + rcx]
	jne .Lab671
	mov edx, 4294967295
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 120]
	call xml_parse_unsigned_ad330
	mov rcx, qword ptr [rbp - 120]
	test rcx, rcx
	setne dl
	test al, dl
	je .Lab671
	mov dword ptr [rbx + 16], ecx
	jmp .Lab196
.Lab506:
	mov rdx, qword ptr [rbp - 56]
	movabs rcx, 7954883349379116609
	mov rax, qword ptr [rdx]
	xor rax, rcx
	movzx ecx, byte ptr [rdx + 8]
	xor rcx, 100
	or rcx, rax
	jne .Lab196
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 1216]
	call xml_parse_float_ad530
	test eax, eax
	je .Lab869
	vmovss xmm0, dword ptr [rbp - 1216]
	vpxor xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jb .Lab869
	vmovss xmm1, dword ptr [rip + int_aedae0]
	vucomiss xmm1, xmm0
	jb .Lab869
	vmovss xmm1, dword ptr [rip + maps_int_aee094]
	vmovss xmm2, dword ptr [rip + maps_int_aedbec]
	mov cl, 2
	mov rdx, qword ptr [rbp - 96]
	vucomiss xmm1, xmm0
	seta al
	sub cl, al
	vucomiss xmm2, xmm0
	movzx eax, cl
	mov ecx, 0
	cmova eax, ecx
	shl rdx, 4
	lea rcx, [rip + spooner_current_record_v1003]
	mov byte ptr [rdx + rcx + 32], al
	jmp .Lab196
.Lab5b0:
	mov rcx, qword ptr [rbp - 56]
	movabs rax, 8386662673708314177
	cmp qword ptr [rcx], rax
	je .Lab7bd
	mov rcx, qword ptr [rbp - 56]
	movabs rax, 7308604759679918408
	add rax, 83234041
	cmp qword ptr [rcx], rax
	je .Lab845
	mov rcx, qword ptr [rbp - 56]
	movabs rax, 8101816628706635329
	cmp qword ptr [rcx], rax
	jne .Lab196
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 656]
	mov edx, 1
	xor ecx, ecx
	call xml_parse_flag_ad490
	test eax, eax
	je .Lab8f7
	mov rcx, qword ptr [rbp - 96]
	lea rax, [rip + spooner_current_record_v1003]
	shl rcx, 4
	cmp byte ptr [rbp - 656], 0
	sete byte ptr [rcx + rax + 31]
	jmp .Lab196
.Lab63d:
	mov rsi, qword ptr [rbp - 96]
	lea rdx, [rip + spooner_current_record_v1003]
	shl rsi, 4
	movzx eax, byte ptr [rsi + rdx + 26]
	lea rbx, [rdx + rsi]
	lea ecx, [rax + 1]
	mov byte ptr [rsi + rdx + 26], cl
	test al, al
	je .Lab7e1
	mov rax, qword ptr [rbx + 40]
	lea rcx, [rip + aMultipleRelati]
	jmp .Lab67c
.Lab671:
	mov rax, qword ptr [rbx + 40]
	lea rcx, [rip + aDuplicateOrInv]
.Lab67c:
	test rax, rax
	cmove rax, rcx
	mov qword ptr [rbx + 40], rax
	jmp .Lab196
.Lab68c:
	mov ebx, 4
.Lab691:
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 1216]
	call xml_parse_float_ad530
	test eax, eax
	je .Lab6c8
	vmovss xmm0, dword ptr [rbp - 1216]
	mov eax, ebx
	sub eax, 3
	cmovb eax, ebx
	cmp byte ptr [rbp - 104], 0
	je .Lab6f4
	lea rcx, [r15 + 20]
	add r15, 8
	jmp .Lab6fc
.Lab6c8:
	mov rsi, qword ptr [rbp - 96]
	lea rcx, [rip + spooner_current_record_v1003]
	lea rdx, [rip + aACoordinateIsN]
.Lab6da:
	shl rsi, 4
.Lab6de:
	mov rax, qword ptr [rsi + rcx + 40]
	test rax, rax
	cmove rax, rdx
	mov qword ptr [rsi + rcx + 40], rax
	jmp .Lab196
.Lab6f4:
	lea rcx, [r15 + 44]
	add r15, 32
.Lab6fc:
	cmp ebx, 3
	cmovae r15, rcx
	vmovss dword ptr [r15 + 4*rax], xmm0
	jmp .Lab196
.Lab70e:
	lea rdi, [rbp - 576]
	lea rsi, [rip + aPlayer_0]
	.byte 0x67,0xe8,0xde,0x82,0xfc,0xff
	test eax, eax
	je .Lab880
	lea rdi, [rbp - 576]
	lea rsi, [rip + aVehicle]
	.byte 0x67,0xe8,0xc2,0x82,0xfc,0xff
	test eax, eax
	je .Lab8cc
	mov edx, 4294967295
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 120]
	call xml_parse_unsigned_ad330
	mov cl, 3
	test eax, eax
	jne .Lab8ce
	mov rsi, qword ptr [rbp - 96]
	mov eax, dword ptr [rbp - 120]
	lea rcx, [rip + spooner_current_record_v1003]
	lea rdx, [rip + aAttachedtoIsNo]
	shl rsi, 4
	mov byte ptr [rsi + rcx + 20], 0
	mov dword ptr [rsi + rcx + 4], eax
	jmp .Lab6de
.Lab78c:
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 1216]
	mov edx, 1
	xor ecx, ecx
	call xml_parse_flag_ad490
	test eax, eax
	je .Lab884
	movzx eax, byte ptr [rbp - 1216]
	mov byte ptr [rbx + 24], al
	jmp .Lab196
.Lab7bd:
	lea rdi, [rbp - 576]
	call parse_model_hash_ad600
	mov rdx, qword ptr [rbp - 96]
	lea rcx, [rip + spooner_current_record_v1003]
	shl rdx, 4
	mov dword ptr [rdx + rcx + 8], eax
	jmp .Lab196
.Lab7e1:
	lea rdi, [rbp - 576]
	lea rsi, [rip + aDefault]
	.byte 0x67,0xe8,0x0b,0x82,0xfc,0xff
	test eax, eax
	je .Lab8ab
	lea rdi, [rbp - 576]
	lea rsi, [rip + aAlly]
	.byte 0x67,0xe8,0xef,0x81,0xfc,0xff
	test eax, eax
	je .Lab8ed
	lea rdi, [rbp - 576]
	lea rsi, [rip + aEnemy]
	.byte 0x67,0xe8,0xd3,0x81,0xfc,0xff
	test eax, eax
	je .Lab90e
	mov rax, qword ptr [rbx + 40]
	lea rcx, [rip + aRelationshipIs]
	jmp .Lab67c
.Lab845:
	lea rdi, [rbp - 576]
	call parse_model_hash_ad600
	mov rdx, qword ptr [rbp - 96]
	lea rcx, [rip + spooner_current_record_v1003]
	shl rdx, 4
	mov dword ptr [rdx + rcx + 12], eax
	jmp .Lab196
.Lab869:
	mov rsi, qword ptr [rbp - 96]
	lea rcx, [rip + spooner_current_record_v1003]
	lea rdx, [rip + aAnimblendIsNot]
	jmp .Lab6da
.Lab880:
	mov cl, 1
	jmp .Lab8ce
.Lab884:
	mov rax, qword ptr [rbx + 40]
	lea rcx, [rip + aBadAttachedtot]
	jmp .Lab67c
.Lab894:
	mov rsi, qword ptr [rbp - 96]
	lea rcx, [rip + spooner_current_record_v1003]
	lea rdx, [rip + aBadAnimactive]
	jmp .Lab6da
.Lab8ab:
	mov byte ptr [r15 + 68], 0
	jmp .Lab196
.Lab8b5:
	mov rsi, qword ptr [rbp - 96]
	lea rcx, [rip + spooner_current_record_v1003]
	lea rdx, [rip + aUnknownBone]
	jmp .Lab6da
.Lab8cc:
	mov cl, 2
.Lab8ce:
	mov rsi, qword ptr [rbp - 96]
	mov eax, dword ptr [rbp - 120]
	lea rdx, [rip + spooner_current_record_v1003]
	shl rsi, 4
	mov byte ptr [rsi + rdx + 20], cl
	mov dword ptr [rsi + rdx + 4], eax
	jmp .Lab196
.Lab8ed:
	mov byte ptr [r15 + 68], 1
	jmp .Lab196
.Lab8f7:
	mov rsi, qword ptr [rbp - 96]
	lea rcx, [rip + spooner_current_record_v1003]
	lea rdx, [rip + aBadAnimloop]
	jmp .Lab6da
.Lab90e:
	mov byte ptr [r15 + 68], 2
	jmp .Lab196
.Lab918:
	mov eax, r12d
	mov qword ptr [rbp - 64], rbx
	lea rcx, [rip + data_a39360]
	mov r13, qword ptr [rip + strlen_ptr]
	mov qword ptr [rbp - 152], r8
	lea rbx, [rax + 4*rax]
	mov rdi, qword ptr [rcx + 8*rbx + 8]
	mov r14, qword ptr [rcx + 8*rbx + 16]
	mov qword ptr [rbp - 56], rdi
	call r13
	mov rdi, r14
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 168], r14
	call r13
	mov rdx, qword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 224], 0
	mov dword ptr [rbp - 68], r12d
	vmovups ymmword ptr [r15 + 56], ymm0
	vmovups ymmword ptr [r15 + 32], ymm0
	vmovups ymmword ptr [r15], ymm0
	mov byte ptr [r15 + 83], r12b
	test rdx, rdx
	je .Lace72
	mov r13, qword ptr [rbp - 88]
	mov rdi, qword ptr [rbp - 48]
	lea rcx, [rip + data_a39360]
	inc rax
	xor r14d, r14d
	xor r8d, r8d
	mov qword ptr [rbp - 184], r15
	lea rcx, [rcx + 8*rbx]
	mov qword ptr [rbp - 112], rax
	mov rbx, rdx
	mov qword ptr [rbp - 96], rcx
	lea rcx, [r15 + 32]
	mov qword ptr [rbp - 256], rcx
	mov rsi, r13
	lea rax, [r13 + 2]
	lea rcx, [rdi + 4]
	inc rsi
	mov qword ptr [rbp - 104], rax
	mov qword ptr [rbp - 264], rcx
	mov qword ptr [rbp - 128], rsi
	lea rsi, [rdx - 4]
	mov qword ptr [rbp - 272], rsi
	jmp .Laba14
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Laba00:
	mov rbx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 48]
.Laba08:
	inc r14
	cmp r14, rbx
	jae .Lace5e
.Laba14:
	sub rbx, r14
	cmp rbx, 4
	jb .Laba2b
	cmp dword ptr [rdi + r14], 757932348
	je .Labb35
.Laba2b:
	movzx r12d, byte ptr [rdi + r14]
	lea r15, [rdi + r14]
	test r8d, r8d
	je .Labae0
	mov rdi, qword ptr [rbp - 168]
	vzeroupper
	call qword ptr [rip + strlen_ptr]
	cmp r12b, 60
	jne .Laba7d
	mov r13, rax
	inc rax
	cmp rbx, rax
	jbe .Laba7d
	mov rsi, qword ptr [rbp - 168]
	lea r12, [r15 + 1]
	mov rdx, r13
	mov rdi, r12
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .Labba7
.Laba7d:
	mov r8d, 1
	cmp rbx, 2
	jb .Laba00
	cmp word ptr [r15], 12092
	mov r13, qword ptr [rbp - 88]
	jne .Laba00
	cmp rbx, qword ptr [rbp - 104]
	jbe .Laba00
	mov rsi, qword ptr [rbp - 56]
	add r15, 2
	mov rdx, r13
	mov rdi, r15
	call qword ptr [rip + memcmp_ptr]
	mov rbx, qword ptr [rbp - 64]
	test eax, eax
	je .Labed7
	mov rdi, qword ptr [rbp - 48]
	mov r8d, 1
	jmp .Laba08
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Labae0:
	mov rdi, qword ptr [rbp - 56]
	vzeroupper
	call qword ptr [rip + strlen_ptr]
	xor r8d, r8d
	cmp r12b, 60
	jne .Laba00
	lea rcx, [rax + 1]
	cmp rbx, rcx
	jbe .Laba00
	mov rsi, qword ptr [rbp - 56]
	inc r15
	mov rdx, rax
	mov rbx, rax
	mov rdi, r15
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .Labe44
	mov rbx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 48]
	xor r8d, r8d
	jmp .Laba08
.Labb35:
	mov rbx, qword ptr [rbp - 64]
	lea rax, [r14 + 4]
	cmp rax, rbx
	jae .Lac2c7
	mov rcx, qword ptr [rbp - 272]
	mov rax, -6
	sub rax, r14
	sub rcx, r14
	add r14, qword ptr [rbp - 264]
	jmp .Labb7f
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Labb70:
	dec rax
	inc r14
	dec rcx
	je .Lac2c7
.Labb7f:
	cmp rcx, 3
	jb .Labb70
	movzx edx, word ptr [r14]
	movzx esi, byte ptr [r14 + 2]
	xor edx, 11565
	xor esi, 62
	or si, dx
	jne .Labb70
	neg rax
	mov r14, rax
	jmp .Laba08
.Labba7:
	movzx eax, byte ptr [r12 + r13]
	test rax, rax
	je .Laba7d
	cmp al, 63
	ja .Laba7d
	mov ecx, 1
	movabs rdx, 4611826760210720257
	shlx rax, rcx, rax
	and rax, rdx
	je .Laba7d
	add r14, qword ptr [rbp - 112]
	mov rbx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 48]
	lea rax, [rbp - 224]
	lea rdx, [rbp - 784]
	lea rcx, [rbp - 912]
	lea r8, [rbp - 656]
	lea r9, [rbp - 1216]
	mov qword ptr [rsp], rax
	mov rsi, rbx
	mov qword ptr [rbp - 784], r14
	call xml_next_attribute_ad110
	xor r14d, r14d
	test eax, eax
	jle .Labefa
	mov r13d, dword ptr [rbp - 68]
	xor r15d, r15d
	xor r12d, r12d
	jmp .Labc6a
.Labc33:
	lea rax, [rbp - 224]
	mov rsi, rbx
	lea rdx, [rbp - 784]
	lea rcx, [rbp - 912]
	lea r8, [rbp - 656]
	lea r9, [rbp - 1216]
	mov qword ptr [rsp], rax
	call xml_next_attribute_ad110
	test eax, eax
	jle .Lac27e
.Labc6a:
	mov rax, qword ptr [rbp - 656]
	mov rdi, qword ptr [rbp - 48]
	cmp rax, 7
	je .Labd21
	cmp rax, 4
	jne .Labc33
	mov rax, qword ptr [rbp - 912]
	cmp dword ptr [rdi + rax], 1752392040
	jne .Labc33
	mov qword ptr [rbp - 144], r15
	lea r15, [rbp - 1217]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Labcb0:
	movzx eax, byte ptr [r15 + 1]
	inc r15
	cmp al, 32
	je .Labcb0
	add al, -48
	cmp al, 9
	ja .Lac348
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], 0
	mov edx, 10
	cmp byte ptr [r15], 48
	jne .Labcee
	movzx eax, byte ptr [r15 + 1]
	mov ecx, 16
	and al, -33
	cmp al, 88
	cmove edx, ecx
.Labcee:
	mov rdi, r15
	lea rsi, [rbp - 576]
	call qword ptr [rip + strtoull_ptr]
	mov r12, rax
	mov rax, qword ptr [rbp - 576]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Labd10:
	movzx ecx, byte ptr [rax]
	cmp ecx, 32
	jne .Labdfa
	inc rax
	jmp .Labd10
.Labd21:
	mov rax, qword ptr [rbp - 912]
	mov edx, 1769103734
	mov ecx, dword ptr [rdi + rax]
	mov esi, dword ptr [rdi + rax + 3]
	mov eax, 1953390953
	xor esi, eax
	xor ecx, edx
	xor eax, eax
	or esi, ecx
	setne cl
	cmp r13d, 1
	jne .Labc33
	mov al, cl
	test eax, eax
	jne .Labc33
	lea r15, [rbp - 1217]
	nop
.Labd60:
	movzx eax, byte ptr [r15 + 1]
	inc r15
	cmp al, 32
	je .Labd60
	add al, -48
	cmp al, 9
	ja .Lac33c
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], 0
	mov edx, 10
	cmp byte ptr [r15], 48
	jne .Labd9e
	movzx eax, byte ptr [r15 + 1]
	mov ecx, 16
	and al, -33
	cmp al, 88
	cmove edx, ecx
.Labd9e:
	mov rdi, r15
	lea rsi, [rbp - 576]
	call qword ptr [rip + strtoull_ptr]
	mov r15, rax
	mov rax, qword ptr [rbp - 576]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Labdc0:
	movzx ecx, byte ptr [rax]
	cmp ecx, 32
	jne .Labdcd
	inc rax
	jmp .Labdc0
.Labdcd:
	test ecx, ecx
	jne .Lac33c
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	jne .Lac33c
	mov rax, r15
	shr rax, 32
	jne .Lac33c
	mov rdi, qword ptr [rbp - 48]
	jmp .Labc33
.Labdfa:
	test ecx, ecx
	jne .Lac348
	cmp r13d, 3
	setne bl
	call qword ptr [rip + __error_ptr]
	mov rcx, r12
	mov rdi, qword ptr [rbp - 48]
	shr rcx, 32
	setne cl
	cmp dword ptr [rax], 0
	jne .Lac348
	and bl, cl
	jne .Lac348
	mov rbx, qword ptr [rbp - 64]
	mov r15, qword ptr [rbp - 144]
	mov r14d, 1
	jmp .Labc33
.Labe44:
	movzx eax, byte ptr [r15 + rbx]
	mov rdi, qword ptr [rbp - 48]
	mov r8d, 0
	test rax, rax
	je .Labef1
	mov rbx, qword ptr [rbp - 64]
	cmp al, 63
	ja .Laba08
	mov ecx, 1
	movabs rdx, 4611826760210720257
	shlx rax, rcx, rax
	and rax, rdx
	je .Laba08
	add r14, qword ptr [rbp - 128]
	lea rax, [rbp - 224]
	mov rsi, rbx
	lea rdx, [rbp - 784]
	lea rcx, [rbp - 912]
	lea r8, [rbp - 656]
	lea r9, [rbp - 1216]
	mov qword ptr [rsp], rax
	mov qword ptr [rbp - 784], r14
	call xml_next_attribute_ad110
	test eax, eax
	jle .Lac296
	mov rbx, qword ptr [rbp - 184]
	mov r14d, dword ptr [rbp - 68]
	jmp .Labfbb
.Labed7:
	cmp byte ptr [r15 + r13], 62
	mov rdi, qword ptr [rbp - 48]
	mov r8d, 1
	jne .Laba08
	jmp .Lacead
.Labef1:
	mov rbx, qword ptr [rbp - 64]
	jmp .Laba08
.Labefa:
	mov r13d, dword ptr [rbp - 68]
	xor r12d, r12d
	xor r15d, r15d
	test eax, eax
	jne .Lace32
.Labf0c:
	cmp dword ptr [rbp - 224], 0
	mov rdi, qword ptr [rbp - 48]
	je .Lace32
	test r14b, r14b
	je .Lace32
	test r12, r12
	je .Lace32
	mov rsi, qword ptr [rbp - 184]
	mov rcx, qword ptr [rbp - 96]
	movzx eax, word ptr [rsi + 80]
	cmp dword ptr [rcx + 32], eax
	jle .Lace3b
	mov rdx, qword ptr [rbp - 152]
	mov rcx, r12
	shr rcx, 32
	cmp r13d, 3
	cmovne ecx, r15d
	mov dword ptr [rdx + 8*rax], r12d
	mov dword ptr [rdx + 8*rax + 4], ecx
	inc eax
	mov word ptr [rsi + 80], ax
	jmp .Lac2b2
.Labf70:
	mov rdi, rbx
.Labf73:
	lea rsi, [rbp - 1216]
	call sanitize_display_name_a64e0
	mov rdi, qword ptr [rbp - 48]
.Labf83:
	mov rsi, qword ptr [rbp - 64]
	lea rax, [rbp - 224]
	lea rdx, [rbp - 784]
	lea rcx, [rbp - 912]
	lea r8, [rbp - 656]
	lea r9, [rbp - 1216]
	mov qword ptr [rsp], rax
	call xml_next_attribute_ad110
	test eax, eax
	jle .Lac292
.Labfbb:
	mov rax, qword ptr [rbp - 656]
	mov rdi, qword ptr [rbp - 48]
	cmp rax, 6
	je .Lac13d
	cmp rax, 5
	je .Lac089
	cmp rax, 4
	jne .Labf83
	mov rax, qword ptr [rbp - 912]
	cmp dword ptr [rdi + rax], 1701667182
	je .Labf70
	xor ecx, ecx
	cmp dword ptr [rdi + rax], 1702060386
	setne dl
	cmp r14d, 1
	jne .Lac190
	mov cl, dl
	test ecx, ecx
	jne .Lac190
	lea r15, [rbp - 1217]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lac020:
	movzx eax, byte ptr [r15 + 1]
	inc r15
	cmp al, 32
	je .Lac020
	add al, -48
	cmp al, 9
	ja .Lac360
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], 0
	mov edx, 10
	cmp byte ptr [r15], 48
	jne .Lac05e
	movzx eax, byte ptr [r15 + 1]
	mov ecx, 16
	and al, -33
	cmp al, 88
	cmove edx, ecx
.Lac05e:
	mov rdi, r15
	lea rsi, [rbp - 576]
	call qword ptr [rip + strtoull_ptr]
	mov r15, rax
	mov rax, qword ptr [rbp - 576]
.Lac078:
	movzx ecx, byte ptr [rax]
	cmp ecx, 32
	jne .Lac21c
	inc rax
	jmp .Lac078
.Lac089:
	mov rax, qword ptr [rbp - 912]
	mov edx, 1701080941
	mov ecx, dword ptr [rdi + rax]
	movzx esi, byte ptr [rdi + rax + 4]
	xor eax, eax
	xor ecx, edx
	xor esi, 108
	or esi, ecx
	setne cl
	cmp r14d, 3
	je .Labf83
	mov al, cl
	test eax, eax
	jne .Labf83
	lea r15, [rbp - 1217]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lac0d0:
	movzx eax, byte ptr [r15 + 1]
	inc r15
	cmp al, 32
	je .Lac0d0
	add al, -48
	cmp al, 9
	ja .Lac354
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], 0
	mov edx, 10
	cmp byte ptr [r15], 48
	jne .Lac10e
	movzx eax, byte ptr [r15 + 1]
	mov ecx, 16
	and al, -33
	cmp al, 88
	cmove edx, ecx
.Lac10e:
	mov rdi, r15
	lea rsi, [rbp - 576]
	call qword ptr [rip + strtoull_ptr]
	mov r15, rax
	mov rax, qword ptr [rbp - 576]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lac130:
	movzx ecx, byte ptr [rax]
	cmp ecx, 32
	jne .Lac16c
	inc rax
	jmp .Lac130
.Lac13d:
	mov rax, qword ptr [rbp - 912]
	mov edx, 1752462689
	mov ecx, dword ptr [rdi + rax]
	movzx eax, word ptr [rdi + rax + 4]
	xor ecx, edx
	xor eax, 29295
	or eax, ecx
	jne .Labf83
	mov rdi, qword ptr [rbp - 256]
	jmp .Labf73
.Lac16c:
	test ecx, ecx
	jne .Lac354
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	mov rdi, qword ptr [rbp - 48]
	jne .Lac354
	mov qword ptr [rbx + 64], r15
	jmp .Labf83
.Lac190:
	xor ecx, ecx
	cmp dword ptr [rdi + rax], 1852794222
	setne al
	cmp r14d, 2
	jne .Labf83
	mov cl, al
	test ecx, ecx
	jne .Labf83
	lea r15, [rbp - 1217]
.Lac1b7:
	movzx eax, byte ptr [r15 + 1]
	inc r15
	cmp al, 32
	je .Lac1b7
	add al, -48
	cmp al, 9
	ja .Lacd89
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], 0
	mov edx, 10
	cmp byte ptr [r15], 48
	jne .Lac1f5
	movzx eax, byte ptr [r15 + 1]
	mov ecx, 16
	and al, -33
	cmp al, 88
	cmove edx, ecx
.Lac1f5:
	mov rdi, r15
	lea rsi, [rbp - 576]
	call qword ptr [rip + strtoull_ptr]
	mov r15, rax
	mov rax, qword ptr [rbp - 576]
.Lac20f:
	movzx ecx, byte ptr [rax]
	cmp ecx, 32
	jne .Lac24d
	inc rax
	jmp .Lac20f
.Lac21c:
	test ecx, ecx
	jne .Lac360
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	mov rdi, qword ptr [rbp - 48]
	jne .Lac360
	mov rax, r15
	shr rax, 32
	jne .Lac360
	mov dword ptr [rbx + 72], r15d
	jmp .Labf83
.Lac24d:
	test ecx, ecx
	jne .Lacd89
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	mov rdi, qword ptr [rbp - 48]
	jne .Lacd89
	cmp r15, 256
	jae .Lacd89
	mov byte ptr [rbx + 82], r15b
	jmp .Labf83
.Lac27e:
	test r14d, r14d
	setne r14b
	test eax, eax
	je .Labf0c
	jmp .Lace32
.Lac292:
	mov rbx, qword ptr [rbp - 64]
.Lac296:
	mov rdi, qword ptr [rbp - 48]
	test eax, eax
	js .Lace52
	mov r8d, dword ptr [rbp - 224]
	test r8d, r8d
	jne .Lace5b
.Lac2b2:
	mov r14, qword ptr [rbp - 784]
	mov r8d, 1
	dec r14
	jmp .Laba08
.Lac2c7:
	lea rax, [rip + aACommentIsNotC]
	jmp .Lace98
.Lac2d3:
	mov rax, r9
	jmp .Lace98
.Lac2db:
	mov r15d, dword ptr [rbp - 152]
.Lac2e2:
	mov r12d, dword ptr [rbp - 68]
	test r15d, r15d
	je .Lac321
	cmp r15d, 2
	jl .Lace69
	cmp r14d, 73
	jl .Lac378
	add r14d, -72
	vxorps xmm0, xmm0, xmm0
	lea r12, [rip + spooner_current_record_v1003]
	mov dword ptr [rip + spooner_skipped_count_v1003], r14d
	mov r14d, 72
	vmovaps xmmword ptr [rbp - 224], xmm0
	jmp .Lac394
.Lac321:
	cmp r12d, 4
.Lac325:
	lea rcx, [rip + aNoSpoonerplace]
	lea rax, [rip + aNoVehicle]
	cmove rax, rcx
	jmp .Lace98
.Lac33c:
	lea rax, [rip + aBadVariant]
	jmp .Lace98
.Lac348:
	lea rax, [rip + aBadHash]
	jmp .Lace98
.Lac354:
	lea rax, [rip + aBadModel]
	jmp .Lace98
.Lac360:
	lea rax, [rip + aBadBase]
	jmp .Lace98
.Lac36c:
	lea rax, [rip + aAnEndTagIsNotU]
	jmp .Lace98
.Lac378:
	vxorps xmm0, xmm0, xmm0
	lea r12, [rip + spooner_current_record_v1003]
	vmovaps xmmword ptr [rbp - 224], xmm0
	test r14d, r14d
	jle .Lace2b
.Lac394:
	vbroadcastss xmm0, dword ptr [rip + int_aee1b8]
	vmovss xmm1, dword ptr [rip + int_aedf60]
	vmovss xmm2, dword ptr [rip + int_aee1bc]
	vmovss xmm3, dword ptr [rip + int_aedadc]
	vmovss xmm4, dword ptr [rip + int_aedfc8]
	vmovss xmm5, dword ptr [rip + maps_int_aedb38]
	xor ecx, ecx
	cmp dword ptr [rbp - 68], 5
	movzx edx, byte ptr [rip + maps_byte_46bab4a]
	mov esi, dword ptr [rip + maps_int_46bab40]
	mov eax, 253
	mov byte ptr [rbp - 64], dl
	mov dword ptr [rbp - 56], esi
	cmove eax, ecx
	mov dword ptr [rbp - 168], eax
	mov eax, r14d
	jmp .Lac3fd
.Lac3f1:
	inc rcx
	cmp rcx, rax
	je .Laca15
.Lac3fd:
	lea rsi, [rcx + 2*rcx]
	mov r10, rsi
	shl r10, 5
	cmp qword ptr [r10 + r13], 0
	jne .Lac42e
	mov rdx, rsi
	lea r8, [rip + aNoModelhash]
	shl rdx, 4
	mov rdi, qword ptr [rdx + r12 + 40]
	test rdi, rdi
	cmove rdi, r8
	mov qword ptr [rdx + r12 + 40], rdi
.Lac42e:
	add r10, r13
	movzx r9d, byte ptr [r10 + 62]
	lea edx, [r9 - 4]
	cmp dl, -4
	ja .Lac45e
	mov rdx, rsi
	lea r8, [rip + aNoType]
	shl rdx, 4
	mov rdi, qword ptr [rdx + r12 + 40]
	test rdi, rdi
	cmove rdi, r8
	mov qword ptr [rdx + r12 + 40], rdi
.Lac45e:
	cmp dword ptr [rbp - 68], 5
	setne dil
	test rcx, rcx
	setne dl
	or dl, dil
	jne .Lac4a7
	cmp r9d, 2
	jne .Lac48b
	cmp byte ptr [rbp - 64], 0
	mov r15, r12
	jne .Lac4c0
	cmp dword ptr [rbp - 56], 0
	mov r15, r12
	jne .Lac4e9
	jmp .Lac4ff
.Lac48b:
	mov rdi, qword ptr [rip + spooner_current_model_v1003]
	lea r8, [rip + aTheBuildSCarIs]
	test rdi, rdi
	cmove rdi, r8
	mov qword ptr [rip + spooner_current_model_v1003], rdi
.Lac4a7:
	mov rdi, rsi
	shl rdi, 4
	cmp byte ptr [rdi + r12 + 26], 0
	lea r15, [r12 + rdi]
	je .Lac4dc
	cmp r9d, 1
	je .Lac4ff
.Lac4c0:
	shl rsi, 4
	lea r8, [rip + aRelationshipIs_0]
	mov rdi, qword ptr [rsi + r12 + 40]
	test rdi, rdi
	cmove rdi, r8
	mov qword ptr [rsi + r12 + 40], rdi
.Lac4dc:
	cmp r9d, 1
	je .Lac4ff
	cmp dword ptr [r15 + 16], 0
	je .Lac4ff
.Lac4e9:
	mov rsi, qword ptr [r15 + 40]
	lea rdi, [rip + aScenariopointt]
	test rsi, rsi
	cmove rsi, rdi
	mov qword ptr [r15 + 40], rsi
.Lac4ff:
	cmp byte ptr [r10 + 68], 3
	jb .Lac51c
	mov rsi, qword ptr [r15 + 40]
	lea rdi, [rip + aBadRelationshi]
	test rsi, rsi
	cmove rsi, rdi
	mov qword ptr [r15 + 40], rsi
.Lac51c:
	movzx esi, byte ptr [r15 + 23]
	test sil, sil
	je .Lac543
	cmp byte ptr [r15 + 22], 0
	je .Lac543
	mov rdi, qword ptr [r15 + 40]
	lea r8, [rip + aTowedbyCannotB]
	test rdi, rdi
	cmove rdi, r8
	mov qword ptr [r15 + 40], rdi
.Lac543:
	cmp byte ptr [r15 + 25], 0
	je .Lac567
	cmp byte ptr [r15 + 22], 0
	jne .Lac567
	mov rdi, qword ptr [r15 + 40]
	lea r8, [rip + aAttachedtotrai_0]
	test rdi, rdi
	cmove rdi, r8
	mov qword ptr [r15 + 40], rdi
.Lac567:
	movzx r8d, byte ptr [r15 + 24]
	test r8b, r8b
	je .Lac58e
	cmp byte ptr [r15 + 21], 0
	jne .Lac58e
	mov rdi, qword ptr [r15 + 40]
	lea r11, [rip + aAttachedtotrai_1]
	test rdi, rdi
	cmove rdi, r11
	mov qword ptr [r15 + 40], rdi
.Lac58e:
	test sil, sil
	je .Lac5b6
	cmp r9d, 2
	sete dil
	test dl, dil
	jne .Lac5bc
	mov rdi, qword ptr [r15 + 40]
	lea r11, [rip + aTowedbyIsOnlyV]
	test rdi, rdi
	cmove rdi, r11
	mov qword ptr [r15 + 40], rdi
.Lac5b6:
	cmp r9d, 2
	jne .Lac5cd
.Lac5bc:
	mov r11d, 1
	xor edi, edi
	lea rbx, [rip + aTooManyVehicle]
	jmp .Lac5ea
.Lac5cd:
	xor edi, edi
	cmp r9d, 1
	lea rbx, [rip + aTooManyObjects]
	mov byte ptr [r10 + 65], 0
	sete dil
	mov r11d, edi
	xor r11d, 3
.Lac5ea:
	mov qword ptr [rbp - 48], rbx
	movzx ebx, byte ptr [r15 + 29]
	cmp r11d, ebx
	jne .Lac60e
	test dil, dil
	je .Lac668
	cmp word ptr [r10 + 60], 2
	ja .Lac61a
	mov word ptr [r10 + 60], 0
	jmp .Lac61a
.Lac60e:
	mov word ptr [r10 + 60], 0
	test dil, dil
	je .Lac668
.Lac61a:
	cmp byte ptr [r15 + 30], 0
	lea rdi, [rip + aTooManyPeds32]
	mov qword ptr [rbp - 48], rdi
	je .Lac668
	cmp dword ptr [r15 + 8], 0
	lea rdi, [rip + aTooManyPeds32]
	mov qword ptr [rbp - 48], rdi
	je .Lac668
	cmp byte ptr [r15 + 31], 0
	movzx r11d, byte ptr [r15 + 32]
	sete dil
	shl r11b, 2
	add dil, dil
	or r11b, dil
	lea rdi, [rip + aTooManyPeds32]
	inc r11b
	mov qword ptr [rbp - 48], rdi
	mov byte ptr [r10 + 67], r11b
.Lac668:
	vmovss xmm6, dword ptr [r10 + 20]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm1, xmm6
	jb .Lac698
	vmovss xmm6, dword ptr [r10 + 24]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm1, xmm6
	jb .Lac698
	vmovss xmm6, dword ptr [r10 + 28]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm1, xmm6
	jae .Lac6ae
.Lac698:
	mov rdi, qword ptr [r15 + 40]
	lea r11, [rip + aARotationIsNot]
	test rdi, rdi
	cmove rdi, r11
	mov qword ptr [r15 + 40], rdi
.Lac6ae:
	cmp byte ptr [r15 + 21], 0
	je .Lac7a4
	test dl, dl
	jne .Lac6c2
.Lac6bd:
	mov byte ptr [r15 + 20], 0
.Lac6c2:
	test rcx, rcx
	movzx ebx, byte ptr [r15 + 20]
	sete dil
	cmp dword ptr [rbp - 68], 5
	setne r11b
	or r11b, dil
	jne .Lac6fa
	test ebx, ebx
	jne .Lac702
	mov rsi, qword ptr [r15 + 40]
	lea rdi, [rip + aNotAttachedAVe]
	test rsi, rsi
	cmove rsi, rdi
	mov qword ptr [r15 + 40], rsi
	jmp .Lac7b9
.Lac6fa:
	test ebx, ebx
	je .Lac7b9
.Lac702:
	vmovss xmm6, dword ptr [r10 + 32]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm5, xmm6
	jb .Lac732
	vmovss xmm6, dword ptr [r10 + 36]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm5, xmm6
	jb .Lac732
	vmovss xmm6, dword ptr [r10 + 40]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm5, xmm6
	jae .Lac748
.Lac732:
	mov rdx, qword ptr [r15 + 40]
	lea rdi, [rip + aAnAttachmentOf]
	test rdx, rdx
	cmove rdx, rdi
	mov qword ptr [r15 + 40], rdx
.Lac748:
	vmovss xmm6, dword ptr [r10 + 44]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm1, xmm6
	jb .Lac778
	vmovss xmm6, dword ptr [r10 + 48]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm1, xmm6
	jb .Lac778
	vmovss xmm6, dword ptr [r10 + 52]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm1, xmm6
	jae .Lac78e
.Lac778:
	mov rdx, qword ptr [r15 + 40]
	lea rdi, [rip + aAnAttachmentRo]
	test rdx, rdx
	cmove rdx, rdi
	mov qword ptr [r15 + 40], rdx
.Lac78e:
	cmp ebx, 1
	je .Lac80a
	cmp ebx, 2
	jne .Lac829
	mov edx, dword ptr [rbp - 168]
	jmp .Lac80c
.Lac7a4:
	test sil, sil
	setne dil
	test dl, dil
	je .Lac6bd
	jmp .Lac6c2
.Lac7b9:
	mov byte ptr [r10 + 64], 0
	and byte ptr [r10 + 63], -17
	test dl, dl
	je .Lac98a
	vmovss xmm6, dword ptr [r10 + 8]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm2, xmm6
	jb .Lac7ef
	vmovss xmm6, dword ptr [r10 + 12]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm2, xmm6
	jae .Lac9f6
.Lac7ef:
	mov rdx, qword ptr [r15 + 40]
	lea rsi, [rip + aThePositionIsO]
	test rdx, rdx
	cmove rdx, rsi
	mov qword ptr [r15 + 40], rdx
	jmp .Lac98a
.Lac80a:
	mov dl, -2
.Lac80c:
	mov byte ptr [r10 + 66], dl
	cmp dl, -2
	jne .Lac8d1
.Lac819:
	mov dl, -2
	test r8b, r8b
	jne .Lac8fa
	jmp .Lac910
.Lac829:
	mov dl, -1
	mov byte ptr [r10 + 66], -1
	cmp ebx, 3
	jne .Lac8f0
	xor edi, edi
	mov r11, r12
	xor ebx, ebx
	jmp .Lac85c
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lac850:
	inc rdi
	add r11, 48
	cmp rax, rdi
	je .Lac879
.Lac85c:
	cmp rcx, rdi
	je .Lac850
	mov r12d, dword ptr [r11]
	test r12d, r12d
	je .Lac850
	cmp r12d, dword ptr [r15 + 4]
	jne .Lac850
	inc ebx
	mov edx, edi
	mov byte ptr [r10 + 66], dil
	jmp .Lac850
.Lac879:
	cmp dl, -1
	jne .Lac894
	mov rdi, qword ptr [r15 + 40]
	lea r11, [rip + aAttachedtoNoEn]
	test rdi, rdi
	cmove rdi, r11
	mov qword ptr [r15 + 40], rdi
.Lac894:
	cmp ebx, 2
	setge dil
	test sil, sil
	setne r11b
	and r11b, dil
	cmp r11b, 1
	jne .Lac8c1
	mov rdi, qword ptr [r15 + 40]
	lea r11, [rip + aTowedbyInitial]
	test rdi, rdi
	cmove rdi, r11
	mov qword ptr [r15 + 40], rdi
.Lac8c1:
	lea r12, [rip + spooner_current_record_v1003]
	cmp dl, -2
	je .Lac819
.Lac8d1:
	test dl, dl
	js .Lac8f0
	movsx rdi, dl
	lea rdi, [rdi + 2*rdi]
	shl rdi, 5
	cmp byte ptr [rdi + r13 + 62], 1
	je .Lac910
	mov byte ptr [r10 + 64], 0
	jmp .Lac910
.Lac8f0:
	mov byte ptr [r10 + 64], 0
	test r8b, r8b
	je .Lac910
.Lac8fa:
	mov rdi, qword ptr [r15 + 40]
	lea r11, [rip + aAttachedtotrai_2]
	test rdi, rdi
	cmove rdi, r11
	mov qword ptr [r15 + 40], rdi
.Lac910:
	cmp dword ptr [rbp - 68], 4
	jne .Lac955
	test sil, sil
	je .Lac955
	vmovss xmm6, dword ptr [r10 + 8]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm2, xmm6
	jb .Lac93f
	vmovss xmm6, dword ptr [r10 + 12]
	vandps xmm6, xmm6, xmm0
	vucomiss xmm2, xmm6
	jae .Lac9d7
.Lac93f:
	mov rdi, qword ptr [r15 + 40]
	lea r11, [rip + aTheTrailerPosi]
	test rdi, rdi
	cmove rdi, r11
	mov qword ptr [r15 + 40], rdi
.Lac955:
	movsx rdx, dl
	cmp rcx, rdx
	jne .Lac974
	mov rdx, qword ptr [r15 + 40]
	lea rdi, [rip + aAttachedToItse]
	test rdx, rdx
	cmove rdx, rdi
	mov qword ptr [r15 + 40], rdx
.Lac974:
	test sil, sil
	je .Lac980
	or byte ptr [r10 + 63], 32
	jmp .Lac98a
.Lac980:
	test r8b, r8b
	je .Lac98a
	or byte ptr [r10 + 63], 64
.Lac98a:
	lea edx, [r9 - 1]
	cmp dl, 2
	ja .Lac3f1
	cmp qword ptr [r15 + 40], 0
	jne .Lac3f1
	shl r9d, 2
	mov edx, dword ptr [rbp + r9 - 224]
	lea esi, [rdx + 1]
	mov dword ptr [rbp + r9 - 224], esi
	lea rsi, [rip + maps_data_ab8570]
	cmp edx, dword ptr [r9 + rsi]
	jl .Lac3f1
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [r15 + 40], rdx
	jmp .Lac3f1
.Lac9d7:
	vmovss xmm6, dword ptr [r10 + 16]
	vucomiss xmm6, xmm3
	jb .Lac93f
	vucomiss xmm4, xmm6
	jae .Lac955
	jmp .Lac93f
.Lac9f6:
	vmovss xmm6, dword ptr [r10 + 16]
	vucomiss xmm6, xmm3
	jb .Lac7ef
	vucomiss xmm4, xmm6
	jae .Lac98a
	jmp .Lac7ef
.Laca15:
	vxorps xmm0, xmm0, xmm0
	xor edx, edx
	lea rcx, [rip + spooner_current_record_v1003]
	lea rsi, [rip + aAPlacementCann]
	lea rdi, [rip + aAttachedtotrai_3]
	lea r8, [rip + aTowedbyMustRef]
	mov r10, rax
	mov qword ptr [rbp - 592], 0
	vmovups ymmword ptr [rbp - 624], ymm0
	vmovups ymmword ptr [rbp - 656], ymm0
	jmp .Laca65
.Laca57:
	mov qword ptr [rdx + rcx + 40], r12
.Laca5c:
	add rdx, 48
	dec r10
	je .Lacae1
.Laca65:
	cmp qword ptr [rdx + rcx + 40], 0
	jne .Laca5c
	movsx rbx, byte ptr [r13 + 2*rdx + 66]
	test rbx, rbx
	js .Laca5c
	movzx r11d, byte ptr [r13 + 2*rdx + 63]
	mov r12, rsi
	mov r15d, r11d
	not r15b
	test r15b, 96
	je .Laca57
	lea r15, [rbx + 2*rbx]
	shl r15, 5
	add r15, r13
	test r11b, 32
	jne .Lacab0
.Laca9e:
	test r11b, 64
	je .Laca5c
	cmp byte ptr [r15 + 62], 2
	mov r12, rdi
	jne .Laca57
	jmp .Laca5c
.Lacab0:
	cmp byte ptr [r15 + 62], 2
	mov r12, r8
	jne .Laca57
	movzx r9d, byte ptr [rbp + rbx - 656]
	lea r12d, [r9 + 1]
	mov byte ptr [rbp + rbx - 656], r12b
	lea r12, [rip + aVehicleAlready]
	test r9b, r9b
	jne .Laca57
	jmp .Laca9e
.Lacae1:
	lea edx, [r14 + 1]
	xor esi, esi
	lea rdi, [rip + aAttachedToAnEn]
	lea r8, [rip + aAttachmentsMak]
	jmp .Lacb02
.Lacaf7:
	inc esi
	cmp esi, r14d
	je .Lacb86
.Lacb02:
	xor r9d, r9d
	jmp .Lacb18
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lacb10:
	inc r9
	cmp r9, rax
	je .Lacaf7
.Lacb18:
	mov r10d, 4294967295
	mov r11, r9
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lacb30:
	lea r11, [r11 + 2*r11]
	shl r11, 5
	movsx r11, byte ptr [r11 + r13 + 66]
	test r11, r11
	js .Lacb10
	cmp r14d, r10d
	je .Lacb60
	lea rbx, [r11 + 2*r11]
	inc r10d
	shl rbx, 4
	cmp qword ptr [rbx + rcx + 40], 0
	je .Lacb30
	jmp .Lacb63
	nop dword ptr [rax]
.Lacb60:
	mov r10d, edx
.Lacb63:
	lea r11, [r9 + 2*r9]
	shl r11, 4
	cmp qword ptr [r11 + rcx + 40], 0
	jne .Lacb10
	add r11, rcx
	cmp r10d, r14d
	mov rbx, r8
	cmovl rbx, rdi
	mov qword ptr [r11 + 40], rbx
	jmp .Lacb10
.Lacb86:
	mov bl, 1
.Lacb88:
	cmp dword ptr [rbp - 68], 5
	mov rax, qword ptr [rip + spooner_current_model_v1003]
	sete dl
	test rax, rax
	setne cl
	test dl, cl
	jne .Lace98
	cmp dword ptr [rip + spooner_skipped_count_v1003], 0
	je .Lacbd0
	lea rdi, [rip + spooner_first_skipped_name_v1003]
	lea rdx, [rip + aMoreThanDEntri]
	mov esi, 128
	mov ecx, 72
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
.Lacbd0:
	test bl, bl
	je .Lacd95
	mov r15d, r14d
	lea r13, [rip + maps_data_46b9018]
	lea rbx, [rip + maps_data_46bab38]
	xor r14d, r14d
	mov qword ptr [rbp - 48], 0
	mov dword ptr [rbp - 64], 0
	mov qword ptr [rbp - 56], r15
	jmp .Lacc56
.Lacc01:
	cmp byte ptr [r13], 0
	mov r8, r13
	lea rax, [rip + aNoHashname]
	lea ecx, [r14 + 1]
	mov esi, 128
	lea rdi, [rip + spooner_first_skipped_name_v1003]
	lea rdx, [rip + aEntryDSS]
	cmove r8, rax
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
.Lacc36:
	mov dword ptr [rbp + 4*r14 - 1216], 4294967295
.Lacc42:
	inc r14
	add r13, 96
	add rbx, 48
	cmp r15, r14
	je .Lacdab
.Lacc56:
	mov r9, qword ptr [rbx + 32]
	test r9, r9
	je .Lacc80
	mov eax, dword ptr [rip + spooner_skipped_count_v1003]
	lea ecx, [rax + 1]
	mov dword ptr [rip + spooner_skipped_count_v1003], ecx
	test eax, eax
	je .Lacc01
	cmp dword ptr [rip + spooner_first_skipped_name_v1003], 1701998445
	jne .Lacc36
	jmp .Lacc01
.Lacc80:
	vmovups ymm0, ymmword ptr [r13 - 72]
	vmovdqu ymm1, ymmword ptr [r13 - 40]
	vmovdqu ymm2, ymmword ptr [r13 - 8]
	mov edi, dword ptr [rbp - 64]
	mov edx, dword ptr [rbx + 8]
	lea rsi, [rip + spooner_parse_counts_v1003]
	movzx r12d, word ptr [r13 - 12]
	movsxd rax, edi
	mov dword ptr [rbp + 4*r14 - 1216], edi
	lea rcx, [rax + 2*rax]
	mov dword ptr [rsi + 4*rax + 15136], edx
	mov rax, qword ptr [rbp - 48]
	shl rcx, 5
	lea r8, [rcx + rsi + 32]
	vmovdqu ymmword ptr [rcx + rsi + 96], ymm2
	vmovdqu ymmword ptr [rcx + rsi + 64], ymm1
	vmovups ymmword ptr [rcx + rsi + 32], ymm0
	mov qword ptr [rbp - 168], r8
	movzx r15d, byte ptr [rcx + rsi + 99]
	lea ecx, [rax + r12]
	mov eax, eax
	add r15d, r15d
	and r15d, 2
	add ecx, r15d
	cmp ecx, 2049
	jb .Lacd05
	mov byte ptr [r8 + 67], 0
	jmp .Lacd27
.Lacd05:
	test r15b, r15b
	je .Lacd27
	mov rdx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rbx]
	mov r8d, dword ptr [rbx + 4]
	inc edx
	mov dword ptr [rsi + 4*rax + 6944], ecx
	mov dword ptr [rsi + 4*rdx + 6944], r8d
	jmp .Lacd2a
.Lacd27:
	xor r15d, r15d
.Lacd2a:
	inc edi
	lea rax, [rsi + 4*rax]
	mov ecx, r15d
	lea edx, [4*r12]
	mov dword ptr [rbp - 64], edi
	lea rdi, [rax + 4*rcx + 6944]
	movzx eax, word ptr [r13 - 14]
	lea rcx, [rip + spooner_parsed_ids_v1003]
	lea rsi, [rcx + 4*rax]
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 168]
	add r12d, r15d
	mov r15, qword ptr [rbp - 56]
	movzx edx, r12w
	mov word ptr [rax + 58], cx
	add ecx, edx
	mov word ptr [rax + 60], r12w
	mov qword ptr [rbp - 48], rcx
	jmp .Lacc42
.Lacd89:
	lea rax, [rip + aBadNeon]
	jmp .Lace98
.Lacd95:
	mov dword ptr [rip + spooner_parse_counts_v1003], 0
	lea rax, [rip + aNoValidEntry]
	jmp .Lace98
.Lacdab:
	mov r9d, dword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 184]
	mov edi, dword ptr [rbp - 68]
	lea r8, [rip + spooner_parse_counts_v1003]
	mov dword ptr [rip + spooner_parse_counts_v1003], r9d
	test r9d, r9d
	jle .Lacdfe
	mov eax, r9d
	xor ecx, ecx
	shl rax, 5
	lea rax, [rax + 2*rax]
	jmp .Lacde4
.Lacddb:
	add rcx, 96
	cmp rax, rcx
	je .Lacdfe
.Lacde4:
	movsx rdx, byte ptr [rcx + r8 + 98]
	test rdx, rdx
	js .Lacddb
	movzx edx, byte ptr [rbp + 4*rdx - 1216]
	mov byte ptr [rcx + r8 + 98], dl
	jmp .Lacddb
.Lacdfe:
	test r9d, r9d
	je .Lace49
	mov eax, 0
	mov word ptr [rsi + 80], r9w
	cmp edi, 5
	jne .Lace19
	mov rax, qword ptr [rip + maps_long_46496e0]
.Lace19:
	mov qword ptr [rsi + 64], rax
	jmp .Lacec1
.Lace22:
	lea rax, [rip + aATagIsNotUnder]
	jmp .Lace98
.Lace2b:
	xor ebx, ebx
	jmp .Lacb88
.Lace32:
	lea rax, [rip + aAnEntryIsNotUn]
	jmp .Lace98
.Lace3b:
	lea rax, [rip + aTooManyEntries_0]
	jmp .Lace98
.Lace44:
	mov rax, rdx
	jmp .Lace98
.Lace49:
	lea rax, [rip + aNoValidEntry]
	jmp .Lace98
.Lace52:
	lea rax, [rip + aTheRootElement]
	jmp .Lace98
.Lace5b:
	inc r8d
.Lace5e:
	test r8d, r8d
	je .Lace72
	cmp r8d, 2
	jge .Lacead
.Lace69:
	lea rax, [rip + aTheRootElement_0]
	jmp .Lace98
.Lace72:
	mov edx, dword ptr [rbp - 68]
	lea rax, [rip + aNoVehicle]
	lea rcx, [rip + aNoFavorites]
	cmp edx, 2
	cmove rcx, rax
	cmp edx, 1
	lea rax, [rip + aNoOutfit]
	cmovne rax, rcx
.Lace98:
	add rsp, 1192
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.Lacead:
	cmp dword ptr [rbp - 68], 3
	je .Lacec1
	mov rax, qword ptr [rbp - 184]
	cmp qword ptr [rax + 64], 0
	je .Lacec5
.Lacec1:
	xor eax, eax
	jmp .Lace98
.Lacec5:
	lea rax, [rip + aNoModel]
	jmp .Lace98
.Lacece:
	lea rax, [rip + aCdataDoctypeIs]
	jmp .Lace98
.Laced7:
	lea rax, [rip + aAnEndTagDoesNo]
	jmp .Lace98
.Lacee0:
	lea rax, [rip + aNestedTooDeep]
	jmp .Lace98
.Lacee9:
	cmp dword ptr [rbp - 68], 4
	jmp .Lac325
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size parse_spooner_xml_a9150, . - parse_spooner_xml_a9150
.endif

// Hashes the current file path together with a buffer.
.ifndef FROM_C_hash_path_and_bytes_acf00
	.section .text.hash_path_and_bytes_acf00,"ax",@progbits
	.globl hash_path_and_bytes_acf00
	.type hash_path_and_bytes_acf00,@function
hash_path_and_bytes_acf00:
	movzx ecx, byte ptr [rip + spooner_file_path_v1003]
	mov eax, 2166136261
	test cl, cl
	je .Lacf35
	lea rdx, [rip + maps_data_4649431]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lacf20:
	movzx ecx, cl
	xor ecx, eax
	imul eax, ecx, 16777619
	movzx ecx, byte ptr [rdx]
	inc rdx
	test cl, cl
	jne .Lacf20
.Lacf35:
	test rsi, rsi
	je .Lacf54
	xor ecx, ecx
	.byte 0x0f,0x1f,0x40,0x00
.Lacf40:
	movzx edx, byte ptr [rdi + rcx]
	inc rcx
	xor edx, eax
	imul eax, edx, 16777619
	cmp rsi, rcx
	jne .Lacf40
.Lacf54:
	cmp eax, 1
	adc eax, 0
	ret
	int3
	int3
	int3
	int3
	int3
	.size hash_path_and_bytes_acf00, . - hash_path_and_bytes_acf00
.endif

// Computes a hash over a record's entries and string data.
.ifndef FROM_C_hash_spooner_record_acf60
	.section .text.hash_spooner_record_acf60,"ax",@progbits
	.globl hash_spooner_record_acf60
	.type hash_spooner_record_acf60,@function
hash_spooner_record_acf60:
	mov ecx, dword ptr [rdi]
	mov eax, 72
	cmp ecx, 72
	cmovb eax, ecx
	mov edx, eax
	test ecx, ecx
	je .Lacfc2
	mov rsi, rdx
	xor r10d, r10d
	xor r9d, r9d
	shl rsi, 5
	lea r8, [rsi + 2*rsi]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lacf90:
	movzx esi, word ptr [rdi + r9 + 90]
	movzx r11d, word ptr [rdi + r9 + 92]
	add r11d, esi
	mov esi, r10d
	cmp r11d, 2049
	cmovb esi, r11d
	cmp r11d, r10d
	cmovbe esi, r10d
	add r9, 96
	mov r10d, esi
	cmp r8, r9
	jne .Lacf90
	jmp .Lacfc4
.Lacfc2:
	xor esi, esi
.Lacfc4:
	shl eax, 5
	mov r9, rdi
	lea eax, [rax + 2*rax]
	lea r8, [rdi + rax + 32]
	mov eax, 2166136261
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lacfe0:
	movzx r10d, byte ptr [r9]
	inc r9
	xor r10d, eax
	imul eax, r10d, 16777619
	cmp r9, r8
	jb .Lacfe0
	test esi, esi
	je .Lad026
	mov esi, esi
	lea r8, [rdi + 6944]
	lea rsi, [rdi + 4*rsi + 6944]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lad010:
	movzx r9d, byte ptr [r8]
	inc r8
	xor r9d, eax
	imul eax, r9d, 16777619
	cmp r8, rsi
	jb .Lad010
.Lad026:
	test ecx, ecx
	je .Lad053
	lea rcx, [rdi + 4*rdx + 15136]
	add rdi, 15136
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lad040:
	movzx edx, byte ptr [rdi]
	inc rdi
	xor edx, eax
	imul eax, edx, 16777619
	cmp rdi, rcx
	jb .Lad040
.Lad053:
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
	.size hash_spooner_record_acf60, . - hash_spooner_record_acf60
.endif

// Compares the header fields and names of two records.
.ifndef FROM_C_is_same_record_header_ad060
	.section .text.is_same_record_header_ad060,"ax",@progbits
	.globl is_same_record_header_ad060
	.type is_same_record_header_ad060,@function
is_same_record_header_ad060:
	xor eax, eax
	movzx ecx, byte ptr [rdi + 83]
	cmp cl, byte ptr [rsi + 83]
	jne .Lad0cd
	mov rcx, qword ptr [rdi + 64]
	cmp rcx, qword ptr [rsi + 64]
	jne .Lad0cd
	movzx ecx, word ptr [rdi + 80]
	cmp cx, word ptr [rsi + 80]
	jne .Lad0cd
	mov ecx, dword ptr [rdi + 76]
	cmp ecx, dword ptr [rsi + 76]
	jne .Lad0cd
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov edx, 32
	mov r14, rdi
	mov rbx, rsi
	call qword ptr [rip + strncmp_ptr]
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .Lad0c9
	mov rdi, r14
	mov rsi, rbx
	mov edx, 32
	add rdi, 32
	add rsi, 32
	call qword ptr [rip + strncmp_ptr]
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	sete al
.Lad0c9:
	pop rbx
	pop r14
	pop rbp
.Lad0cd:
	ret
	int3
	int3
	.size is_same_record_header_ad060, . - is_same_record_header_ad060
.endif

// Sort callback ordering list entries by two names.
.ifndef FROM_C_compare_xml_list_entries_ad0d0
	.section .text.compare_xml_list_entries_ad0d0,"ax",@progbits
	.globl compare_xml_list_entries_ad0d0
	.type compare_xml_list_entries_ad0d0,@function
compare_xml_list_entries_ad0d0:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	.byte 0x67,0xe8,0x1d,0x69,0xfc,0xff
	test eax, eax
	je .Lad0ec
	pop rbx
	pop r14
	pop rbp
	ret
.Lad0ec:
	add r14, 32
	add rbx, 32
	mov rdi, r14
	mov rsi, rbx
	pop rbx
	pop r14
	pop rbp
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
	int3
	int3
	.size compare_xml_list_entries_ad0d0, . - compare_xml_list_entries_ad0d0
.endif

// Builds the whole XML text of a spooner map or vehicle.
.ifndef FROM_C_build_spooner_xml_ad700
	.section .text.build_spooner_xml_ad700,"ax",@progbits
	.globl build_spooner_xml_ad700
	.type build_spooner_xml_ad700,@function
build_spooner_xml_ad700:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	movzx ecx, byte ptr [rip + spooner_file_kind_v1003]
	lea rax, [rip + aMap]
	lea rdx, [rip + aVehicleBuild]
	lea rsi, [rip + data_a39360]
	lea rbx, [rip + xml_output_buffer_v1003]
	mov rdi, rbx
	cmp rcx, 4
	mov qword ptr [rbp - 48], rcx
	cmove rdx, rax
	lea rax, [rcx + 4*rcx]
	mov r8, qword ptr [rsi + 8*rax + 8]
	mov rcx, qword ptr [rsi + 8*rax]
	lea rsi, [rip + aXmlVersion10En_0]
	xor eax, eax
	mov qword ptr [rbp - 56], r8
	call qword ptr [rip + sprintf_ptr]
	mov r14, qword ptr [rip + stpcpy_ptr]
	movsxd rdi, eax
	lea r15, [rip + block_463cf10]
	lea r12, [rip + jpt_AD7B4]
	lea r13, [rip + aLt]
	add rdi, rbx
	lea rbx, [rip + aGt]
	jmp .Lad79e
	lea rsi, [rip + aQuot]
.Lad795:
	call r14
	mov rdi, rax
	inc r15
.Lad79e:
	movzx eax, byte ptr [r15]
	movzx eax, al
	lea ecx, [rax - 34]
	cmp ecx, 28
	ja .Lad7c9
	movsxd rcx, dword ptr [r12 + 4*rcx]
	add rcx, r12
	jmp rcx
	lea rsi, [rip + aAmp]
	jmp .Lad795
	mov rsi, r13
	jmp .Lad795
	mov rsi, rbx
	jmp .Lad795
.Lad7c9:
	test eax, eax
	je .Lad7e1
	cmp al, 33
	mov ecx, 32
	cmovb eax, ecx
	inc r15
	mov byte ptr [rdi], al
	inc rdi
	jmp .Lad79e
.Lad7e1:
	lea rsi, [rip + aAuthor]
	call qword ptr [rip + stpcpy_ptr]
	lea r15, [rip + block_463cf30]
	lea r12, [rip + jpt_AD832]
	lea r13, [rip + aLt]
	lea rbx, [rip + aGt]
	jmp .Lad81c
	mov rdi, rax
	lea rsi, [rip + aQuot]
.Lad816:
	call r14
	inc r15
.Lad81c:
	movzx ecx, byte ptr [r15]
	movzx ecx, cl
	lea edx, [rcx - 34]
	cmp edx, 28
	ja .Lad850
	movsxd rdx, dword ptr [r12 + 4*rdx]
	add rdx, r12
	jmp rdx
	mov rdi, rax
	lea rsi, [rip + aAmp]
	jmp .Lad816
	mov rdi, rax
	mov rsi, r13
	jmp .Lad816
	mov rdi, rax
	mov rsi, rbx
	jmp .Lad816
.Lad850:
	test ecx, ecx
	je .Lad869
	cmp cl, 33
	mov edx, 32
	cmovb ecx, edx
	inc r15
	mov byte ptr [rax], cl
	inc rax
	jmp .Lad81c
.Lad869:
	lea rsi, [rip + maps_text_a986ca]
	mov rdi, rax
	call qword ptr [rip + stpcpy_ptr]
	cmp dword ptr [rbp - 48], 4
	jne .Lad8e7
	vmovss xmm0, dword ptr [rip + maps_int_464d390]
	vmovss xmm1, dword ptr [rip + maps_int_464d394]
	vmovss xmm2, dword ptr [rip + maps_int_464d398]
	lea rsi, [rip + aReferencecoord]
	mov rdi, rax
	mov rbx, rax
	mov al, 3
	vcvtss2sd xmm0, xmm0, xmm0
	vcvtss2sd xmm1, xmm1, xmm1
	vcvtss2sd xmm2, xmm2, xmm2
	call qword ptr [rip + sprintf_ptr]
	mov ecx, eax
	mov rax, rbx
	movsxd rcx, ecx
	add rax, rcx
	cmp dword ptr [rip + spooner_record_buffer_v1003], 0
	je .Lad9db
	lea r15, [rip + aPlacement]
	lea r12, [rip + maps_text_aa70f9]
	lea r13, [rip + aPlacement_0]
	jmp .Lad958
.Lad8e7:
	cmp dword ptr [rip + spooner_record_buffer_v1003], 0
	je .Lad9c5
	cmp dword ptr [rbp - 48], 5
	jne .Lad943
	lea rcx, [rip + maps_text_aa0dea]
	mov rdi, rax
	xor esi, esi
	mov edx, 5
	call write_xml_attachment_add20
	lea rsi, [rip + aSpoonerattachm]
	mov rdi, rax
	call qword ptr [rip + stpcpy_ptr]
	lea r15, [rip + aAttachment]
	lea r12, [rip + maps_text_a8bd63]
	lea r13, [rip + aAttachment_0]
	cmp dword ptr [rip + spooner_record_buffer_v1003], 2
	jae .Lad984
	jmp .Lad9c5
.Lad943:
	lea r15, [rip + aAttachment]
	lea r12, [rip + maps_text_a8bd63]
	lea r13, [rip + aAttachment_0]
.Lad958:
	mov rdi, rax
	mov rsi, r15
	call r14
	mov rdi, rax
	xor esi, esi
	mov rcx, r12
	mov rdx, qword ptr [rbp - 48]
	call write_xml_attachment_add20
	mov rdi, rax
	mov rsi, r13
	call r14
	cmp dword ptr [rip + spooner_record_buffer_v1003], 2
	jb .Lad9c5
.Lad984:
	mov ebx, 1
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lad990:
	mov rdi, rax
	mov rsi, r15
	call r14
	mov rdi, rax
	mov esi, ebx
	mov rcx, r12
	mov rdx, qword ptr [rbp - 48]
	call write_xml_attachment_add20
	mov rdi, rax
	mov rsi, r13
	call r14
	lea ecx, [rbx + 1]
	cmp ecx, dword ptr [rip + spooner_record_buffer_v1003]
	jae .Lad9c5
	cmp ebx, 71
	mov ebx, ecx
	jb .Lad990
.Lad9c5:
	cmp dword ptr [rbp - 48], 5
	jne .Lad9db
	lea rsi, [rip + aSpoonerattachm_0]
	mov rdi, rax
	call qword ptr [rip + stpcpy_ptr]
.Lad9db:
	mov rdx, qword ptr [rbp - 56]
	lea rsi, [rip + aS_2]
	mov rdi, rax
	mov rbx, rax
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	add eax, ebx
	lea rcx, [rip + xml_output_buffer_v1003]
	sub eax, ecx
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
	.size build_spooner_xml_ad700, . - build_spooner_xml_ad700
.endif

// Writes one entity and its properties as XML.
.ifndef FROM_C_write_xml_attachment_add20
	.section .text.write_xml_attachment_add20,"ax",@progbits
	.globl write_xml_attachment_add20
	.type write_xml_attachment_add20,@function
write_xml_attachment_add20:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov eax, esi
	lea r13, [rip + spooner_record_buffer_v1003]
	mov r12, rcx
	mov dword ptr [rbp - 76], edx
	mov qword ptr [rbp - 72], rsi
	lea rsi, [rip + aSModelhash0x01]
	mov r15, rdi
	lea rbx, [rax + 2*rax]
	mov qword ptr [rbp - 88], rax
	mov rdx, r12
	mov r8, r12
	shl rbx, 5
	mov rcx, qword ptr [rbx + r13 + 32]
	movzx r9d, byte ptr [rbx + r13 + 94]
	lea rax, [rbx + r13 + 32]
	mov qword ptr [rbp - 56], rax
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	movsxd r14, eax
	add r14, r15
	cmp byte ptr [rbx + r13 + 104], 0
	je .Ladda9
	lea rcx, [rbx + r13 + 104]
	lea rsi, [rip + aSHashname23sHa]
	mov rdi, r14
	mov rdx, r12
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	cdqe
	add r14, rax
.Ladda9:
	mov rax, qword ptr [rbp - 72]
	mov rbx, qword ptr [rip + sprintf_ptr]
	lea rsi, [rip + aSInitialhandle]
	mov rdi, r14
	mov rdx, r12
	lea ecx, [rax + 1]
	xor eax, eax
	call rbx
	mov r10, rbx
	mov rbx, qword ptr [rbp - 56]
	movsxd r15, eax
	lea r13, [rip + aTrue]
	lea rcx, [rip + aFrozenpos]
	lea rax, [rip + aFalse]
	lea rsi, [rip + aSSSS]
	mov rdx, r12
	add r15, r14
	mov r8, r13
	mov r9, rcx
	mov r14, r10
	mov rdi, r15
	test byte ptr [rbx + 63], 1
	cmove r8, rax
	xor eax, eax
	call r10
	mov r10, r14
	movsxd r14, eax
	lea rcx, [rip + aIsvisible]
	lea r8, [rip + aFalse]
	lea rsi, [rip + aSSSS]
	mov rdx, r12
	add r14, r15
	test byte ptr [rbx + 63], 4
	mov r9, rcx
	mov rdi, r14
	cmove r8, r13
	xor eax, eax
	call r10
	movsxd r15, eax
	lea rcx, [rip + aIsinvincible]
	mov r8, r13
	lea rax, [rip + aFalse]
	lea rsi, [rip + aSSSS]
	mov rdx, r12
	add r15, r14
	test byte ptr [rbx + 63], 8
	mov r9, rcx
	mov rdi, r15
	cmove r8, rax
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	movsxd r14, eax
	mov r10, qword ptr [rip + sprintf_ptr]
	lea rax, [rip + aFalse]
	lea rcx, [rip + aIscollisionpro]
	lea rsi, [rip + aSSSS]
	mov rdx, r12
	add r14, r15
	test byte ptr [rbx + 63], 2
	mov r9, rcx
	mov r15, rbx
	mov rdi, r14
	cmove r13, rax
	xor eax, eax
	mov r8, r13
	call r10
	movsxd rbx, eax
	movzx eax, word ptr [r15 + 56]
	add rbx, r14
	cmp byte ptr [r15 + 62], 3
	setne cl
	cmp ax, 100
	sete dl
	test cl, dl
	jne .Ladefd
	movzx eax, ax
	lea rsi, [rip + aSScale2fScale]
	mov rdi, rbx
	mov rdx, r12
	vcvtsi2sd xmm0, xmm15, eax
	vdivsd xmm0, xmm0, qword ptr [rip + long_aee9c8]
	mov al, 1
	call qword ptr [rip + sprintf_ptr]
	cdqe
	add rbx, rax
.Ladefd:
	movzx eax, byte ptr [r15 + 69]
	mov r14, r12
	test al, al
	je .Ladf28
	not al
	lea rsi, [rip + aSOpacitylevelU]
	mov rdi, rbx
	mov rdx, r14
	movzx ecx, al
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	cdqe
	add rbx, rax
.Ladf28:
	mov eax, dword ptr [rbp - 76]
	mov rcx, qword ptr [rbp - 72]
	xor eax, 5
	or ecx, eax
	setne r12b
	jne .Ladf83
	test byte ptr [rip + maps_byte_464d384], 1
	lea rcx, [rip + aTrue]
	lea rax, [rip + aFalse]
	mov r9d, 100
	lea rsi, [rip + aSPlayerinvisib]
	mov rdi, rbx
	mov rdx, r14
	mov r8, r14
	cmove rcx, rax
	mov eax, dword ptr [rip + spooner_attachment_index_v1003]
	cmp eax, 100
	cmovb r9d, eax
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	cdqe
	add rbx, rax
.Ladf83:
	movzx eax, byte ptr [r15 + 62]
	mov byte ptr [rbp - 41], r12b
	cmp al, 2
	jne .Lae03d
	movzx ecx, byte ptr [r15 + 65]
	lea rsi, [rip + aSVehicleproper]
	mov rdi, rbx
	mov rdx, r14
	xor eax, eax
	mov r12, r14
	call qword ptr [rip + sprintf_ptr]
	movsxd r13, eax
	add r13, rbx
	cmp word ptr [r15 + 60], 0
	je .Lae015
	lea rbx, [rip + aSPartHash0x08x]
	xor r14d, r14d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Ladfd0:
	movzx eax, word ptr [r15 + 58]
	lea ecx, [r14 + rax]
	cmp ecx, 2048
	jae .Lae015
	add rax, r14
	lea rcx, [rip + spooner_record_buffer_v1003]
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r12
	mov ecx, dword ptr [rcx + 4*rax + 6944]
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	movzx ecx, word ptr [r15 + 60]
	cdqe
	inc r14
	add r13, rax
	cmp r14d, ecx
	jb .Ladfd0
.Lae015:
	lea rsi, [rip + aSVehicleproper_0]
	mov rdi, r13
	mov rdx, r12
	xor eax, eax
	mov r14, r12
	call qword ptr [rip + sprintf_ptr]
	movsxd rbx, eax
	movzx eax, byte ptr [r15 + 62]
	movzx r12d, byte ptr [rbp - 41]
	add rbx, r13
.Lae03d:
	mov qword ptr [rbp - 64], r14
	cmp al, 1
	jne .Lae29b
	cmp byte ptr [r15 + 68], 0
	jne .Lae069
	mov rcx, qword ptr [rbp - 88]
	lea rax, [rip + spooner_record_buffer_v1003]
	cmp dword ptr [rax + 4*rcx + 15136], 0
	je .Lae469
.Lae069:
	movzx eax, word ptr [r15 + 58]
	movzx edx, word ptr [r15 + 60]
	xor ecx, ecx
	mov r14d, 0
	mov r12, qword ptr [rbp - 64]
	lea rsi, [rip + aSPedproperties]
	mov rdi, rbx
	cmp eax, 2049
	cmovb r14d, eax
	add eax, edx
	cmp eax, 2049
	cmovae edx, ecx
	xor eax, eax
	mov dword ptr [rbp - 72], edx
	mov rdx, r12
	call qword ptr [rip + sprintf_ptr]
	mov rcx, qword ptr [rbp - 88]
	movsxd r13, eax
	lea rax, [rip + spooner_record_buffer_v1003]
	add r13, rbx
	mov ecx, dword ptr [rax + 4*rcx + 15136]
	test ecx, ecx
	je .Lae0e0
	lea rsi, [rip + aSScenariopoint]
	mov rdi, r13
	mov rdx, r12
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	cdqe
	add r13, rax
.Lae0e0:
	movzx eax, byte ptr [r15 + 68]
	cmp eax, 1
	je .Lae0f8
	cmp eax, 2
	jne .Lae113
	lea rsi, [rip + aSRelationshipE]
	jmp .Lae0ff
.Lae0f8:
	lea rsi, [rip + aSRelationshipA]
.Lae0ff:
	mov rdx, qword ptr [rbp - 64]
	mov rdi, r13
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	cdqe
	add r13, rax
.Lae113:
	test byte ptr [r15 + 67], 1
	lea rax, [rip + spooner_record_buffer_v1003]
	lea r12, [rax + 4*r14 + 6944]
	jne .Lae13d
	mov r14, qword ptr [rbp - 64]
	mov ebx, dword ptr [rbp - 72]
	test ebx, ebx
	jg .Lae1e4
	jmp .Lae27b
.Lae13d:
	mov r14, qword ptr [rbp - 64]
	mov eax, dword ptr [r12 + 4]
	mov r8d, dword ptr [r12]
	mov rbx, qword ptr [rip + sprintf_ptr]
	lea rsi, [rip + aSAnimactiveTru]
	mov rdi, r13
	mov dword ptr [rsp], eax
	mov rdx, r14
	mov rcx, r14
	mov r9, r14
	xor eax, eax
	call rbx
	mov qword ptr [rbp - 88], r12
	movsxd r12, eax
	movzx eax, byte ptr [r15 + 67]
	lea rcx, [rip + aTrue]
	lea rsi, [rip + maps_data_b4ac98]
	mov r8, r14
	add r12, r13
	mov rdi, r12
	movzx edx, al
	test al, 2
	lea rax, [rip + aFalse]
	cmove rcx, rax
	mov eax, 514
	bextr eax, edx, eax
	mov edx, 0
	cmp eax, 3
	cmove eax, edx
	mov rdx, r14
	movsxd r9, dword ptr [rsi + 4*rax]
	xor eax, eax
	add r9, rsi
	lea rsi, [rip + aSAnimloopSAnim]
	call rbx
	movsxd r13, eax
	mov ebx, dword ptr [rbp - 72]
	add r13, r12
	mov r12, qword ptr [rbp - 88]
	add ebx, -2
	add r12, 8
	test ebx, ebx
	jle .Lae27b
.Lae1e4:
	mov ecx, dword ptr [r12]
	lea rsi, [rip + aSOutfitBase0x0]
	mov rdi, r13
	mov rdx, r14
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	movsxd r15, eax
	add r15, r13
	cmp ebx, 3
	jb .Lae253
	mov eax, ebx
	mov rbx, r14
	mov r13d, 2
	mov r14, r12
	mov qword ptr [rbp - 72], rax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lae220:
	mov ecx, dword ptr [r14 + 4*r13 - 4]
	mov r8d, dword ptr [r14 + 4*r13]
	mov rdi, r15
	lea rsi, [rip + aSItemHash0x08x]
	mov rdx, rbx
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	movsxd r12, eax
	add r13, 2
	add r12, r15
	mov r15, r12
	cmp r13, qword ptr [rbp - 72]
	jb .Lae220
	jmp .Lae259
.Lae253:
	mov r12, r15
	mov rbx, r14
.Lae259:
	lea rsi, [rip + aSOutfit]
	mov rdi, r12
	mov rdx, rbx
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	mov r15, qword ptr [rbp - 56]
	movsxd r13, eax
	mov r14, rbx
	add r13, r12
.Lae27b:
	lea rsi, [rip + aSPedproperties_0]
	mov rdi, r13
	mov rdx, r14
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	movzx r12d, byte ptr [rbp - 41]
	movsxd rbx, eax
	add rbx, r13
.Lae29b:
	test r12b, r12b
	je .Lae6a7
.Lae2a4:
	mov r13, qword ptr [rip + stpcpy_ptr]
	mov rdi, rbx
	mov rsi, r14
	call r13
	lea rsi, [rip + aPositionrotati]
	mov rdi, rax
	call r13
	vmovss xmm0, dword ptr [r15 + 8]
	mov rbx, qword ptr [rip + sprintf_ptr]
	lea r12, [rip + aS4fS]
	lea rcx, [rip + maps_text_a79b36]
	mov r14, rax
	mov rdi, rax
	mov al, 1
	mov rsi, r12
	mov rdx, rcx
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	movsxd r15, eax
	mov rax, qword ptr [rbp - 56]
	lea rcx, [rip + aY_0]
	mov rsi, r12
	add r15, r14
	mov rdx, rcx
	mov rdi, r15
	vmovss xmm0, dword ptr [rax + 12]
	mov al, 1
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	movsxd r14, eax
	mov rax, qword ptr [rbp - 56]
	lea rcx, [rip + aZ_4]
	mov rsi, r12
	add r14, r15
	mov rdx, rcx
	mov rdi, r14
	vmovss xmm0, dword ptr [rax + 16]
	mov al, 1
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	movsxd r15, eax
	mov rax, qword ptr [rbp - 56]
	lea rcx, [rip + aPitch]
	mov rsi, r12
	add r15, r14
	mov rdx, rcx
	mov rdi, r15
	vmovss xmm0, dword ptr [rax + 20]
	mov al, 1
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	movsxd r14, eax
	mov rax, qword ptr [rbp - 56]
	lea rcx, [rip + aRoll]
	mov rsi, r12
	add r14, r15
	mov rdx, rcx
	mov rdi, r14
	vmovss xmm0, dword ptr [rax + 24]
	mov al, 1
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	movsxd r15, eax
	mov rax, qword ptr [rbp - 56]
	lea rcx, [rip + aYaw]
	mov rsi, r12
	mov r12, r13
	add r15, r14
	mov rdx, rcx
	mov r14, rbx
	mov rdi, r15
	vmovss xmm0, dword ptr [rax + 28]
	mov al, 1
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	movsxd rdi, eax
	lea rsi, [rip + aPositionrotati_0]
	add rdi, r15
	mov r15, qword ptr [rbp - 56]
	call r13
	test byte ptr [r15 + 63], 32
	movsx ecx, byte ptr [r15 + 66]
	mov rbx, rax
	jne .Lae430
	mov r13, qword ptr [rbp - 64]
	cmp cl, -1
	je .Lae44a
	lea rsi, [rip + aSAttachmentIsa]
	mov rdi, rbx
	mov rcx, r13
	mov rdx, r13
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	cdqe
	add rbx, rax
	movzx eax, byte ptr [r15 + 66]
	cmp eax, 253
	je .Lae4a1
	cmp eax, 254
	jne .Lae497
	mov dword ptr [rbx + 3], 5391705
	mov dword ptr [rbx], 1497451600
	mov eax, 6
	jmp .Lae4ce
.Lae430:
	mov rdx, qword ptr [rbp - 64]
	inc ecx
	lea rsi, [rip + aSTowedbyDTowed]
	mov rdi, rbx
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	jmp .Lae45f
.Lae44a:
	lea rsi, [rip + aSAttachmentIsa_0]
	mov rdi, rbx
	mov rdx, r13
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
.Lae45f:
	cdqe
	add rbx, rax
	jmp .Lae6a7
.Lae469:
	movzx eax, word ptr [r15 + 60]
	test eax, eax
	je .Lae485
	movzx ecx, word ptr [r15 + 58]
	add ecx, eax
	cmp ecx, 2048
	jbe .Lae069
.Lae485:
	mov r14, qword ptr [rbp - 64]
	test r12b, r12b
	je .Lae6a7
	jmp .Lae2a4
.Lae497:
	cmp dword ptr [rbp - 76], 5
	jne .Lae4b5
	test al, al
	jne .Lae4b5
.Lae4a1:
	movabs rax, 19505625269028182
	mov qword ptr [rbx], rax
	mov eax, 7
	jmp .Lae4ce
.Lae4b5:
	movsx edx, al
	lea rsi, [rip + aD_0]
	mov rdi, rbx
	xor eax, eax
	inc edx
	call qword ptr [rip + sprintf_ptr]
	cdqe
.Lae4ce:
	add rbx, rax
	lea rsi, [rip + aAttachedto]
	mov rdi, rbx
	call qword ptr [rip + stpcpy_ptr]
	mov rcx, qword ptr [rbp - 56]
	mov r15, rax
	mov rbx, r13
	test byte ptr [rcx + 63], 64
	je .Lae50a
	mov rdi, r15
	mov rsi, rbx
	call r12
	lea rsi, [rip + aAttachedtotrai_4]
	mov rdi, rax
	call r12
	mov r15, rax
.Lae50a:
	mov rax, qword ptr [rbp - 56]
	lea rcx, [rip + spooner_record_buffer_v1003]
	movsx eax, byte ptr [rax + 66]
	cmp eax, -2
	jne .Lae55a
.Lae51e:
	mov r13, qword ptr [rbp - 56]
	xor ecx, ecx
	lea rdx, [rip + maps_data_b4ac80]
	lea rsi, [rip + aSBoneSBone]
	mov rdi, r15
	mov eax, dword ptr [r13 + 64]
	cmp al, 6
	cmovae eax, ecx
	movzx eax, al
	movsxd rcx, dword ptr [rdx + 4*rax]
	xor eax, eax
	add rcx, rdx
	mov rdx, rbx
	call qword ptr [rip + sprintf_ptr]
	cdqe
	add r15, rax
	jmp .Lae57b
.Lae55a:
	test al, al
	js .Lae577
	cmp dword ptr [rip + spooner_record_buffer_v1003], eax
	jbe .Lae577
	mov eax, eax
	lea rax, [rax + 2*rax]
	shl rax, 5
	cmp byte ptr [rax + rcx + 94], 1
	je .Lae51e
.Lae577:
	mov r13, qword ptr [rbp - 56]
.Lae57b:
	test byte ptr [r13 + 63], 16
	lea rcx, [rip + aTrue]
	lea rax, [rip + aFalse]
	lea rsi, [rip + aSCollisionwhil]
	mov rdi, r15
	mov rdx, rbx
	mov r8, rbx
	cmove rcx, rax
	xor eax, eax
	call r14
	vmovss xmm0, dword ptr [r13 + 32]
	movsxd r12, eax
	mov rbx, r14
	lea r14, [rip + aS4fS]
	lea rcx, [rip + maps_text_a79b36]
	mov al, 1
	add r12, r15
	mov rsi, r14
	mov rdx, rcx
	mov rdi, r12
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	vmovss xmm0, dword ptr [r13 + 36]
	movsxd r15, eax
	lea rcx, [rip + aY_0]
	mov rsi, r14
	mov al, 1
	add r15, r12
	mov rdx, rcx
	mov rdi, r15
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	vmovss xmm0, dword ptr [r13 + 40]
	movsxd r12, eax
	lea rcx, [rip + aZ_4]
	mov rsi, r14
	mov al, 1
	add r12, r15
	mov rdx, rcx
	mov rdi, r12
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	vmovss xmm0, dword ptr [r13 + 44]
	movsxd r15, eax
	lea rcx, [rip + aPitch]
	mov rsi, r14
	mov al, 1
	add r15, r12
	mov rdx, rcx
	mov rdi, r15
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	vmovss xmm0, dword ptr [r13 + 48]
	movsxd r12, eax
	lea rcx, [rip + aRoll]
	mov rsi, r14
	mov al, 1
	add r12, r15
	mov rdx, rcx
	mov rdi, r12
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	vmovss xmm0, dword ptr [r13 + 52]
	movsxd r15, eax
	lea rcx, [rip + aYaw]
	mov rsi, r14
	mov al, 1
	add r15, r12
	mov rdx, rcx
	mov rdi, r15
	vcvtss2sd xmm0, xmm0, xmm0
	call rbx
	mov rdx, qword ptr [rbp - 64]
	movsxd r14, eax
	lea rsi, [rip + aSAttachment]
	xor eax, eax
	add r14, r15
	mov rdi, r14
	call rbx
	movsxd rbx, eax
	add rbx, r14
.Lae6a7:
	mov rax, rbx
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
	int3
	int3
	.size write_xml_attachment_add20, . - write_xml_attachment_add20
.endif

// Checks whether another XML file in a folder already uses a name.
.ifndef FROM_C_is_xml_name_taken_ae6c0
	.section .text.is_xml_name_taken_ae6c0,"ax",@progbits
	.globl is_xml_name_taken_ae6c0
	.type is_xml_name_taken_ae6c0,@function
is_xml_name_taken_ae6c0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 600
	mov eax, edi
	lea rcx, [rip + data_a39360]
	lea r14, [rbp - 384]
	mov r12, rsi
	mov dword ptr [rbp - 48], edi
	lea rdx, [rip + aSS]
	mov esi, 200
	xor ebx, ebx
	lea rax, [rax + 4*rax]
	mov rdi, r14
	mov r8, qword ptr [rcx + 8*rax]
	lea rcx, [rip + aDataLeonidaXml]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r14
	call qword ptr [rip + opendir_ptr]
	test rax, rax
	je .Lae745
	mov rdi, rax
	mov r15, rax
	mov qword ptr [rbp - 56], r12
	call qword ptr [rip + readdir_ptr]
	test rax, rax
	je .Lae924
	mov rbx, qword ptr [rip + strlen_ptr]
	mov r12, rax
	jmp .Lae785
.Lae745:
	call qword ptr [rip + __error_ptr]
	sub ebx, dword ptr [rax]
	jmp .Lae92f
.Lae752:
	mov rsi, qword ptr [rbp - 56]
	lea rdi, [rbp - 144]
	.byte 0x67,0xe8,0x9d,0x52,0xfc,0xff
	test eax, eax
	je .Lae943
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lae770:
	mov rdi, r15
	call qword ptr [rip + readdir_ptr]
	mov r12, rax
	test rax, rax
	je .Lae924
.Lae785:
	lea r13, [r12 + 8]
	mov rdi, r13
	call rbx
	cmp byte ptr [r12 + 8], 46
	mov r14, rax
	lea rcx, [r14 - 201]
	sete al
	cmp rcx, -196
	setb cl
	or cl, al
	jne .Lae770
	lea rdi, [r13 + r14 - 4]
	lea rsi, [rip + aXml]
	.byte 0x67,0xe8,0x3e,0x52,0xfc,0xff
	test eax, eax
	jne .Lae770
	lea r12, [rbp - 640]
	mov esi, 256
	lea rdx, [rip + aSS]
	lea rcx, [rbp - 384]
	mov r8, r13
	xor eax, eax
	mov rdi, r12
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r12
	lea rsi, [rip + spooner_file_path_v1003]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lae770
	lea rdi, [rbp - 640]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .Lae856
	mov esi, 1
	mov edx, 393217
	lea rdi, [rip + xml_read_buffer_v1003]
	mov rcx, rax
	mov rbx, rax
	call qword ptr [rip + fread_ptr]
	mov rcx, qword ptr [rip + __isthreaded_ptr]
	mov r12, rax
	cmp dword ptr [rcx], 0
	je .Lae878
	mov rdi, rbx
	call qword ptr [rip + ferror_ptr]
	jmp .Lae883
.Lae856:
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	mov rbx, qword ptr [rip + strlen_ptr]
	jne .Lae770
	xor r12d, r12d
	lea rdi, [rip + xml_read_buffer_v1003]
	jmp .Lae8b9
.Lae878:
	mov eax, 262
	bextr eax, dword ptr [rbx + 16], eax
.Lae883:
	mov rdi, rbx
	mov dword ptr [rbp - 44], eax
	call qword ptr [rip + fclose_ptr]
	mov rbx, qword ptr [rip + strlen_ptr]
	cmp r12, 393216
	ja .Lae770
	cmp dword ptr [rbp - 44], 0
	jne .Lae770
	lea rdi, [rip + xml_read_buffer_v1003]
	mov byte ptr [r12 + rdi], 0
.Lae8b9:
	mov edx, dword ptr [rbp - 48]
	mov rsi, r12
	lea rcx, [rbp - 144]
	lea r8, [rip + maps_data_4789db0]
	call parse_spooner_xml_a9150
	test rax, rax
	jne .Lae770
	cmp byte ptr [rbp - 144], 0
	jne .Lae752
	add r14d, -4
	lea r12, [rbp - 176]
	mov esi, 32
	lea rdx, [rip + aS_1]
	mov r8, r13
	xor eax, eax
	mov rdi, r12
	mov ecx, r14d
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rbp - 144]
	mov rsi, r12
	call sanitize_display_name_a64e0
	jmp .Lae752
.Lae924:
	mov rdi, r15
	call qword ptr [rip + closedir_ptr]
	xor ebx, ebx
.Lae92f:
	mov eax, ebx
	add rsp, 600
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lae943:
	mov rdi, r15
	call qword ptr [rip + closedir_ptr]
	mov ebx, 1
	jmp .Lae92f
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size is_xml_name_taken_ae6c0, . - is_xml_name_taken_ae6c0
.endif

// Stats the current XML file and hashes its content.
.ifndef FROM_C_hash_xml_file_ae960
	.section .text.hash_xml_file_ae960,"ax",@progbits
	.globl hash_xml_file_ae960
	.type hash_xml_file_ae960,@function
hash_xml_file_ae960:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 4232
	mov r14, rdi
	mov rbx, rsi
	lea rdi, [rip + spooner_file_path_v1003]
	mov rsi, r14
	call qword ptr [rip + lstat_ptr]
	test eax, eax
	je .Lae9a0
.Lae98e:
	call qword ptr [rip + __error_ptr]
	mov rcx, rax
	xor eax, eax
	sub eax, dword ptr [rcx]
	jmp .Laea9f
.Lae9a0:
	cmp word ptr [r14 + 8], 36863
	mov eax, 4294967274
	jg .Laea9f
	lea rdi, [rip + spooner_file_path_v1003]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .Lae98e
	lea rdi, [rbp - 4272]
	mov esi, 1
	mov edx, 4096
	mov rcx, rax
	mov r15, rax
	mov qword ptr [rbp - 48], r14
	mov qword ptr [rbp - 56], rbx
	movabs r13, -3750763034362895579
	call qword ptr [rip + fread_ptr]
	test rax, rax
	je .Laea5f
	mov r14, qword ptr [rip + fread_ptr]
	movabs rbx, 1099511628211
	lea r12, [rbp - 4272]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Laea20:
	xor ecx, ecx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Laea30:
	movzx edx, byte ptr [rbp + rcx - 4272]
	inc rcx
	xor r13, rdx
	imul r13, rbx
	cmp rax, rcx
	jne .Laea30
	mov esi, 1
	mov edx, 4096
	mov rdi, r12
	mov rcx, r15
	call r14
	test rax, rax
	jne .Laea20
.Laea5f:
	mov rax, qword ptr [rip + __isthreaded_ptr]
	mov rbx, qword ptr [rbp - 56]
	mov r14, qword ptr [rbp - 48]
	cmp dword ptr [rax], 0
	je .Laea81
	mov rdi, r15
	call qword ptr [rip + ferror_ptr]
	mov r12d, eax
	jmp .Laea8c
.Laea81:
	mov eax, 262
	bextr r12d, dword ptr [r15 + 16], eax
.Laea8c:
	mov rdi, r15
	call qword ptr [rip + fclose_ptr]
	mov eax, 4294967291
	test r12d, r12d
	je .Laeab4
.Laea9f:
	add rsp, 4232
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.Laeab4:
	lea rdi, [rip + spooner_file_path_v1003]
	lea rsi, [rbp - 176]
	call qword ptr [rip + lstat_ptr]
	test eax, eax
	jne .Lae98e
	cmp word ptr [rbp - 168], 36863
	mov eax, 4294967226
	jg .Laea9f
	mov ecx, dword ptr [r14]
	cmp ecx, dword ptr [rbp - 176]
	jne .Laea9f
	mov ecx, dword ptr [r14 + 4]
	cmp ecx, dword ptr [rbp - 172]
	jne .Laea9f
	mov rcx, qword ptr [r14 + 72]
	cmp rcx, qword ptr [rbp - 104]
	jne .Laea9f
	vmovups ymm0, ymmword ptr [rbp - 176]
	vmovups ymm1, ymmword ptr [rbp - 144]
	vmovups ymm2, ymmword ptr [rbp - 112]
	vmovups ymm3, ymmword ptr [rbp - 88]
	xor eax, eax
	vmovups ymmword ptr [r14 + 88], ymm3
	vmovups ymmword ptr [r14 + 64], ymm2
	vmovups ymmword ptr [r14 + 32], ymm1
	vmovups ymmword ptr [r14], ymm0
	mov qword ptr [rbx], r13
	jmp .Laea9f
	int3
	int3
	int3
	int3
	.size hash_xml_file_ae960, . - hash_xml_file_ae960
.endif
