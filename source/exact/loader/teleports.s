// The exact code of loader/teleports.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Lists, saves and deletes saved locations in XML files for the menu.
.ifndef FROM_C_handle_teleport_request
	.section .text.handle_teleport_request,"ax",@progbits
	.globl handle_teleport_request
	.type handle_teleport_request,@function
handle_teleport_request:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 504
	mov rbx, qword ptr [rip + mkdir_ptr]
	mov r12, rsi
	mov dword ptr [rbp - 44], edi
	lea rdi, [rip + aDataLeonidaXml]
	mov esi, 511
	mov r15, rcx
	mov r14d, edx
	call rbx
	lea rdi, [rip + aDataLeonidaXml_0]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaXml_1]
	lea rsi, [rip + teleports_data_3816320]
	lea rdx, [rbp - 104]
	call read_xml_file
	mov dword ptr [rbp - 60], 0
	mov dword ptr [rbp - 64], 0
	cmp eax, -2
	je .L35b9a
	mov qword ptr [rbp - 72], r14
	test eax, eax
	jne .L35b83
	lea rbx, [rip + teleport_migrated_path]
	lea rdx, [rip + aSMigrated]
	lea rcx, [rip + aDataLeonidaXml_1]
	mov esi, 256
	mov r8d, 1
	xor eax, eax
	mov qword ptr [rbp - 80], r15
	mov qword ptr [rbp - 56], r12
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rbp - 544]
	mov rdi, rbx
	call qword ptr [rip + stat_ptr]
	test eax, eax
	je .L35adf
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	je .L35b52
.L35adf:
	mov rbx, qword ptr [rip + snprintf_ptr]
	mov r12, qword ptr [rip + stat_ptr]
	mov r14d, 2
	lea r13, [rip + teleport_migrated_path]
	lea r15, [rbp - 544]
	jmp .L35b1d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L35b10:
	inc r14d
	cmp r14d, 100
	je .L35bab
.L35b1d:
	mov esi, 256
	mov rdi, r13
	lea rdx, [rip + aSMigratedD]
	lea rcx, [rip + aDataLeonidaXml_1]
	mov r8d, r14d
	xor eax, eax
	call rbx
	mov rdi, r13
	mov rsi, r15
	call r12
	test eax, eax
	je .L35b10
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	jne .L35b10
.L35b52:
	lea rdi, [rip + aDataLeonidaXml_1]
	lea rsi, [rip + teleport_migrated_path]
	call qword ptr [rip + rename_ptr]
	test eax, eax
	je .L35bd2
	call qword ptr [rip + __error_ptr]
	mov rcx, rax
	xor eax, eax
	mov r12, qword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 80]
	mov r14, qword ptr [rbp - 72]
	sub eax, dword ptr [rcx]
.L35b83:
	mov ebx, dword ptr [rbp - 44]
	cmp eax, 1
	je .L35b9d
	mov edx, eax
	mov r14d, eax
	test eax, eax
	je .L35c5d
	jmp .L35bbb
.L35b9a:
	mov ebx, dword ptr [rbp - 44]
.L35b9d:
	cmp ebx, 10
	je .L35c84
	jmp .L35d3f
.L35bab:
	mov r12, qword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 80]
	mov ebx, dword ptr [rbp - 44]
	mov eax, 4294967279
.L35bbb:
	neg eax
	lea rdi, [rip + aHelperDataLeon_3]
	mov esi, eax
	xor eax, eax
	call log_printf
	jmp .L35c77
.L35bd2:
	mov rsi, qword ptr [rbp - 104]
	sub rsp, 8
	lea r13, [rip + teleports_data_3826330]
	lea rax, [rbp - 136]
	lea r10, [rbp - 124]
	lea rdi, [rip + teleports_data_3816320]
	lea r8, [rbp - 64]
	lea r9, [rbp - 60]
	mov ecx, 200
	mov rdx, r13
	push rax
	push 0
	push r10
	call parse_teleport_xml
	add rsp, 32
	mov r12, qword ptr [rbp - 56]
	test eax, eax
	jle .L35c4d
	mov r15d, eax
	xor r14d, r14d
	lea rbx, [rbp - 416]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L35c30:
	mov rdi, r13
	mov rsi, rbx
	call save_teleport_location
	cmp eax, 1
	adc r14d, 0
	add r13, 80
	dec r15
	jne .L35c30
	jmp .L35c50
.L35c4d:
	xor r14d, r14d
.L35c50:
	mov edx, dword ptr [rbp - 64]
	mov eax, dword ptr [rbp - 60]
	mov r15, qword ptr [rbp - 80]
	mov ebx, dword ptr [rbp - 44]
.L35c5d:
	mov ecx, eax
	lea rdi, [rip + aHelperDataLeon_4]
	lea r8, [rip + teleport_migrated_path]
	mov esi, r14d
	xor eax, eax
	call log_printf
.L35c77:
	mov r14, qword ptr [rbp - 72]
	cmp ebx, 10
	jne .L35d3f
.L35c84:
	add r14d, -96
	mov esi, 3435973837
	imul rsi, r14
	shr rsi, 38
	sub rsp, 8
	lea rax, [rip + teleport_migrated_path]
	lea rdi, [rip + teleports_data_3812268]
	lea r8, [rip + teleports_data_38161f0]
	lea rdx, [rbp - 64]
	lea rcx, [rbp - 60]
	xor r9d, r9d
	push rax
	call load_teleport_folder
	add rsp, 16
	mov r13d, eax
	test eax, eax
	js .L36084
	mov esi, dword ptr [rbp - 60]
	mov ebx, dword ptr [rbp - 64]
	mov dword ptr [rip + teleport_list_box], 826753356
	mov dword ptr [rip + teleports_int_381220c], r13d
	mov dword ptr [rip + teleports_int_3812210], esi
	mov dword ptr [rip + teleports_int_3812214], ebx
	test esi, esi
	je .L35d0a
	lea rdi, [rip + aHelperDataLeon_5]
	lea rdx, [rip + teleports_data_38161f0]
	xor eax, eax
	call log_printf
.L35d0a:
	cmp ebx, r13d
	jle .L35d22
	lea rdi, [rip + aHelperDataLeon_6]
	mov esi, ebx
	mov edx, r13d
	xor eax, eax
	call log_printf
.L35d22:
	test r13d, r13d
	je .L35f59
	mov eax, r13d
	cmp r13d, 8
	jae .L35dca
	xor ecx, ecx
	jmp .L3600b
.L35d3f:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rax, [r12 + 16]
	je .L35d65
	lea rsi, [rbp - 416]
	mov rdi, rax
	mov edx, 80
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L35d7f
.L35d65:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 416]
	mov rsi, rax
	mov ecx, 80
	call read_game_memory
.L35d7f:
	mov r13d, 4294967291
	test eax, eax
	jne .L36084
	cmp ebx, 11
	jne .L36099
	vmovss xmm0, dword ptr [rbp - 404]
	vbroadcastss xmm1, dword ptr [rip + int_aee1b8]
	vmovss xmm2, dword ptr [rip + int_aee014]
	vandps xmm1, xmm0, xmm1
	vucomiss xmm2, xmm1
	jae .L3622a
	vmovss xmm0, dword ptr [rip + teleports_int_aee12c]
	jmp .L3624c
.L35dca:
	vmovss xmm0, dword ptr [rip + teleports_int_aee12c]
	vmovss xmm1, dword ptr [rip + teleports_int_aee20c]
	vbroadcastss xmm2, dword ptr [rip + teleports_int_aee12c]
	mov ecx, eax
	lea rdx, [rip + teleports_data_38124a4]
	and ecx, 2147483640
	mov rsi, rcx
	jmp .L35e11
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L35e00:
	add rdx, 640
	add rsi, -8
	je .L35f51
.L35e11:
	vmovss xmm8, dword ptr [rdx - 560]
	vucomiss xmm8, xmm0
	jne .L35e21
	jnp .L35e2d
.L35e21:
	vmulss xmm3, xmm8, xmm1
	vmovss dword ptr [rdx - 560], xmm3
.L35e2d:
	vmovss xmm10, dword ptr [rdx - 480]
	vmovss xmm6, dword ptr [rdx - 240]
	vmovss xmm5, dword ptr [rdx - 160]
	vmovss xmm9, dword ptr [rdx - 400]
	vmovss xmm4, dword ptr [rdx - 80]
	vmovss xmm7, dword ptr [rdx - 320]
	vmovss xmm3, dword ptr [rdx]
	vinsertps xmm11, xmm6, xmm5, 16
	vinsertps xmm8, xmm8, xmm10, 16
	vinsertps xmm11, xmm11, xmm4, 32
	vinsertps xmm8, xmm8, xmm9, 32
	vinsertps xmm11, xmm11, xmm3, 48
	vinsertps xmm8, xmm8, xmm7, 48
	vinsertf128 ymm8, ymm8, xmm11, 1
	vcmpneqps xmm11, xmm8, xmm2
	vpextrb edi, xmm11, 4
	test dil, 1
	je .L35ea5
	vmulss xmm10, xmm10, xmm1
	vmovss dword ptr [rdx - 480], xmm10
.L35ea5:
	vcmpneqps xmm10, xmm8, xmm2
	vpextrb edi, xmm10, 8
	test dil, 1
	je .L35ec2
	vmulss xmm9, xmm9, xmm1
	vmovss dword ptr [rdx - 400], xmm9
.L35ec2:
	vcmpneqps xmm9, xmm8, xmm2
	vpextrb edi, xmm9, 12
	test dil, 1
	je .L35edf
	vmulss xmm7, xmm7, xmm1
	vmovss dword ptr [rdx - 320], xmm7
.L35edf:
	vextractf128 xmm7, ymm8, 1
	vcmpneqss xmm8, xmm7, xmm0
	vpextrb edi, xmm8, 0
	test dil, 1
	je .L35f02
	vmulss xmm6, xmm6, xmm1
	vmovss dword ptr [rdx - 240], xmm6
.L35f02:
	vcmpneqps xmm6, xmm7, xmm2
	vpextrb edi, xmm6, 4
	test dil, 1
	je .L35f1f
	vmulss xmm5, xmm5, xmm1
	vmovss dword ptr [rdx - 160], xmm5
.L35f1f:
	vpextrb edi, xmm6, 8
	test dil, 1
	je .L35f34
	vmulss xmm4, xmm4, xmm1
	vmovss dword ptr [rdx - 80], xmm4
.L35f34:
	vpextrb edi, xmm6, 12
	test dil, 1
	je .L35e00
	vmulss xmm3, xmm3, xmm1
	vmovss dword ptr [rdx], xmm3
	jmp .L35e00
.L35f51:
	cmp ecx, eax
	jne .L3600b
.L35f59:
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + aDataLeonidaCon_15]
	lea rsi, [rip + aRb]
	vmovups ymmword ptr [rip + teleports_data_3812248], ymm0
	vmovups ymmword ptr [rip + teleport_box_header], ymm0
	vmovups ymmword ptr [rip + teleports_block_3812218], ymm0
	vzeroupper
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L35fd8
	lea rbx, [rbp - 544]
	vxorps xmm0, xmm0, xmm0
	mov esi, 1
	mov edx, 31
	mov rcx, rax
	mov r14, rax
	mov rdi, rbx
	vmovups ymmword ptr [rbp - 544], ymm0
	vzeroupper
	call qword ptr [rip + fread_ptr]
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
	lea rdi, [rip + teleports_data_3812248]
	mov rsi, rbx
	call sanitize_display_name
.L35fd8:
	mov eax, dword ptr [rip + teleports_int_381220c]
	lea ecx, [rax + 4*rax]
	shl ecx, 4
	add ecx, 96
	mov dword ptr [r15], ecx
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L36063
	mov edx, ecx
	lea rsi, [rip + teleport_list_box]
	mov rdi, r12
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L36078
.L3600b:
	vmovss xmm0, dword ptr [rip + teleports_int_aee12c]
	vmovss xmm1, dword ptr [rip + teleports_int_aee20c]
	lea rdx, [rcx + 4*rcx]
	lea rsi, [rip + teleport_list_box]
	sub rax, rcx
	shl rdx, 4
	lea rdx, [rdx + rsi + 108]
	jmp .L3604d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L36040:
	add rdx, 80
	dec rax
	je .L35f59
.L3604d:
	vmovss xmm2, dword ptr [rdx]
	vucomiss xmm2, xmm0
	jne .L36059
	jnp .L36040
.L36059:
	vmulss xmm2, xmm2, xmm1
	vmovss dword ptr [rdx], xmm2
	jmp .L36040
.L36063:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + teleport_list_box]
	mov rsi, r12
	call write_game_memory
.L36078:
	xor ecx, ecx
	test eax, eax
	sete cl
	lea r13d, [rcx + 4*rcx - 5]
.L36084:
	mov eax, r13d
	add rsp, 504
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L36099:
	mov byte ptr [rbp - 337], 0
	mov byte ptr [rbp - 369], 0
	sub rsp, 8
	lea rax, [rip + teleport_migrated_path]
	xor r8d, r8d
	lea rdx, [rbp - 88]
	lea rcx, [rbp - 84]
	lea r9, [rbp - 416]
	xor edi, edi
	xor esi, esi
	push rax
	call load_teleport_folder
	add rsp, 16
	test eax, eax
	jle .L362c4
	lea rdi, [rip + teleport_migrated_path]
	lea rsi, [rip + teleport_xml_text]
	lea rdx, [rbp - 104]
	call read_xml_file
	test eax, eax
	jne .L362ca
	mov rsi, qword ptr [rbp - 104]
	mov qword ptr [rbp - 72], r14
	mov qword ptr [rbp - 80], r15
	mov qword ptr [rbp - 96], rsi
	sub rsp, 8
	lea rax, [rbp - 544]
	lea r14, [rip + teleport_entry_flags]
	lea r10, [rbp - 144]
	lea rdi, [rip + teleport_xml_text]
	lea rdx, [rip + teleports_data_384e050]
	lea r8, [rbp - 124]
	lea r9, [rbp - 148]
	mov ecx, 200
	push rax
	push r14
	push r10
	call parse_teleport_xml
	add rsp, 32
	test eax, eax
	jle .L36352
	vmovss xmm0, dword ptr [rbp - 416]
	vmovss xmm2, dword ptr [rbp - 412]
	vmovss xmm1, dword ptr [rbp - 408]
	mov rbx, qword ptr [rip + strncmp_ptr]
	mov qword ptr [rbp - 56], r12
	lea r13, [rbp - 400]
	mov r12d, eax
	lea r14, [rip + s1]
	xor r15d, r15d
	mov dword ptr [rbp - 108], eax
	vmovss dword ptr [rbp - 120], xmm0
	vmovss dword ptr [rbp - 116], xmm2
	vmovss dword ptr [rbp - 112], xmm1
	jmp .L361c0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L361b0:
	inc r15
	add r14, 80
	cmp r12, r15
	je .L3633c
.L361c0:
	lea rdi, [r14 - 32]
	mov edx, 32
	mov rsi, r13
	call rbx
	test eax, eax
	jne .L361b0
	mov edx, 32
	mov rdi, r14
	lea rsi, [rbp - 368]
	call rbx
	test eax, eax
	jne .L361b0
	vmovss xmm0, dword ptr [r14 - 48]
	vucomiss xmm0, dword ptr [rbp - 120]
	jne .L361b0
	jp .L361b0
	vmovss xmm0, dword ptr [r14 - 44]
	vucomiss xmm0, dword ptr [rbp - 116]
	jne .L361b0
	jp .L361b0
	vmovss xmm0, dword ptr [r14 - 40]
	vucomiss xmm0, dword ptr [rbp - 112]
	jne .L361b0
	jp .L361b0
	mov r12, qword ptr [rbp - 56]
	mov ebx, dword ptr [rbp - 44]
	mov eax, dword ptr [rbp - 108]
	lea r14, [rip + teleport_entry_flags]
	jmp .L36355
.L3622a:
	vmulss xmm0, xmm0, dword ptr [rip + teleports_int_aede54]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm0
	vmovss dword ptr [rbp - 404], xmm0
	jbe .L36254
	vaddss xmm0, xmm0, dword ptr [rip + int_aedf60]
.L3624c:
	vmovss dword ptr [rbp - 404], xmm0
.L36254:
	lea rsi, [rip + teleport_migrated_path]
	lea rdi, [rbp - 416]
	call save_teleport_location
	mov r13d, eax
	test eax, eax
	jne .L362f6
	lea rdi, [rip + aHelperSavedLoc_0]
	lea rsi, [rip + teleport_migrated_path]
	xor eax, eax
	call log_printf
	movabs rax, 31093567915781749
	cmp qword ptr [rbp - 368], rax
	je .L35c84
	lea rbx, [rbp - 368]
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	lea rdi, [rip + aDataLeonidaCon_15]
	mov rsi, rbx
	mov edx, eax
	call write_file_atomically
	jmp .L35c84
.L362c4:
	je .L36443
.L362ca:
	mov r13d, eax
	cmp r13d, -3
	je .L36443
.L362d7:
	test r13d, r13d
	jne .L362f6
.L362dc:
	lea rdi, [rip + aHelperSavedLoc_1]
	lea rsi, [rip + teleport_migrated_path]
	xor eax, eax
	call log_printf
	jmp .L35c84
.L362f6:
	test r13d, r13d
	je .L35c84
	cmp r13d, -3
	je .L36084
	cmp r13d, -33
	jne .L3631b
	lea rdi, [rip + aHelperDataLeon_7]
	call log_line
.L3631b:
	mov edx, r13d
	lea rdi, [rip + aHelperDataLeon_8]
	lea rcx, [rip + teleport_migrated_path]
	mov esi, ebx
	xor eax, eax
	neg edx
	call log_printf
	jmp .L36084
.L3633c:
	mov r12, qword ptr [rbp - 56]
	mov ebx, dword ptr [rbp - 44]
	mov r15, qword ptr [rbp - 80]
	mov r13d, 4294967293
	jmp .L36435
.L36352:
	xor r15d, r15d
.L36355:
	mov r13d, 4294967293
	cmp r15d, eax
	je .L36431
	mov eax, r15d
	mov cl, 1
	shl rax, 4
	mov rdx, qword ptr [rax + r14]
	mov r15, qword ptr [rax + r14 + 8]
	test rdx, rdx
	je .L363a8
	mov r8, qword ptr [rbp - 96]
	mov rax, rdx
	lea r9, [rip + teleport_xml_text]
	jmp .L36390
.L3638b:
	dec rax
	je .L363a4
.L36390:
	movzx esi, byte ptr [rax + r9 - 1]
	cmp esi, 32
	je .L3638b
	cmp esi, 9
	je .L3638b
	xor ecx, ecx
	jmp .L363b5
.L363a4:
	xor eax, eax
	jmp .L363b5
.L363a8:
	mov r8, qword ptr [rbp - 96]
	xor eax, eax
	lea r9, [rip + teleport_xml_text]
.L363b5:
	cmp r15, r8
	jae .L363e7
	movabs rsi, 4294976000
	mov r10, r15
.L363c7:
	movzx edi, byte ptr [r10 + r9]
	cmp rdi, 32
	ja .L363ee
	bt rsi, rdi
	jae .L363ee
	inc r10
	cmp r8, r10
	jne .L363c7
	xor esi, esi
	mov r10, r8
	jmp .L363f1
.L363e7:
	xor esi, esi
	mov r10, r15
	jmp .L363f1
.L363ee:
	mov sil, 1
.L363f1:
	test cl, cl
	jne .L363fd
	cmp byte ptr [rax + r9 - 1], 10
	jne .L36419
.L363fd:
	test sil, sil
	je .L36409
	cmp byte ptr [r10 + r9], 10
	jne .L36419
.L36409:
	inc r10
	test sil, sil
	mov rdx, rax
	cmove r10, r8
	mov r15, r10
.L36419:
	mov r14, rdx
	mov r13d, 4294967269
	sub r14, r15
	add r14, r8
	cmp r14, 65538
	jb .L3645a
.L36431:
	mov r15, qword ptr [rbp - 80]
.L36435:
	mov r14, qword ptr [rbp - 72]
	cmp r13d, -3
	jne .L362d7
.L36443:
	lea rdi, [rip + aHelperDataLeon_9]
	call log_line
	mov r13d, 4294967293
	jmp .L36084
.L3645a:
	mov rbx, qword ptr [rip + memcpy_ptr]
	lea r13, [rip + teleport_xml_text]
	lea rdi, [rip + teleport_xml_rewrite]
	mov qword ptr [rbp - 56], r12
	mov r12, rdx
	mov rsi, r13
	call rbx
	mov rdx, qword ptr [rbp - 96]
	lea rax, [rip + teleport_xml_rewrite]
	add r13, r15
	add r12, rax
	mov rsi, r13
	mov rdi, r12
	sub rdx, r15
	call rbx
	sub rsp, 8
	lea rax, [rbp - 136]
	lea r10, [rbp - 140]
	lea r8, [rbp - 88]
	lea r9, [rbp - 84]
	lea rdi, [rip + teleport_xml_rewrite]
	mov rsi, r14
	xor edx, edx
	xor ecx, ecx
	push rax
	push 0
	push r10
	call parse_teleport_xml
	add rsp, 32
	mov eax, dword ptr [rbp - 84]
	or eax, dword ptr [rbp - 88]
	je .L364ff
	lea rdi, [rip + teleport_migrated_path]
	lea rsi, [rip + teleport_xml_rewrite]
	mov edx, r14d
	call write_file_atomically
	mov r12, qword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 80]
	mov r14, qword ptr [rbp - 72]
	mov ebx, dword ptr [rbp - 44]
	jmp .L362ca
.L364ff:
	lea rdi, [rip + teleport_migrated_path]
	call qword ptr [rip + remove_ptr]
	mov r12, qword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 80]
	mov ebx, dword ptr [rbp - 44]
	test eax, eax
	je .L3652c
	call qword ptr [rip + __error_ptr]
	xor r13d, r13d
	sub r13d, dword ptr [rax]
	jmp .L36435
.L3652c:
	mov r14, qword ptr [rbp - 72]
	jmp .L362dc
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size handle_teleport_request, . - handle_teleport_request
.endif

// Writes one saved location as a new XML file.
.ifndef FROM_C_save_teleport_location
	.section .text.save_teleport_location,"ax",@progbits
	.globl save_teleport_location
	.type save_teleport_location,@function
save_teleport_location:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1224
	vmovss xmm0, dword ptr [rdi]
	vbroadcastss xmm2, dword ptr [rip + int_aee1b8]
	mov eax, 4294967263
	mov qword ptr [rbp - 56], rsi
	vandps xmm1, xmm0, xmm2
	vmovss xmm0, dword ptr [rip + int_aee1bc]
	vucomiss xmm0, xmm1
	jb .L394fc
	vmovss xmm1, dword ptr [rdi + 4]
	vandps xmm1, xmm1, xmm2
	vucomiss xmm0, xmm1
	jb .L394fc
	vmovss xmm0, dword ptr [rdi + 8]
	vucomiss xmm0, dword ptr [rip + int_aedadc]
	jb .L394fc
	vmovss xmm1, dword ptr [rip + int_aedfc8]
	vucomiss xmm1, xmm0
	jb .L394fc
	vmovups ymm0, ymmword ptr [rdi + 16]
	lea rbx, [rbp - 96]
	lea r15, [rdi + 16]
	mov r12, rdi
	vmovaps xmmword ptr [rbp - 128], xmm2
	mov rdi, r15
	mov rsi, rbx
	vmovups ymmword ptr [rbp - 96], ymm0
	mov byte ptr [rbp - 65], 0
	vzeroupper
	call sanitize_display_name
	vmovups ymm0, ymmword ptr [r12 + 48]
	lea r14, [r12 + 48]
	mov rsi, rbx
	mov rdi, r14
	vmovups ymmword ptr [rbp - 96], ymm0
	mov byte ptr [rbp - 65], 0
	vzeroupper
	call sanitize_display_name
	cmp byte ptr [r12 + 48], 0
	mov qword ptr [rbp - 104], r12
	jne .L39220
	movabs rax, 31093567915781749
	mov qword ptr [r14], rax
.L39220:
	cmp byte ptr [r15], 0
	jne .L3925a
	mov rax, qword ptr [rbp - 56]
	lea rdi, [rip + teleports_data_382a1b0]
	lea rdx, [rbp - 112]
	lea rcx, [rbp - 108]
	mov esi, 200
	xor r8d, r8d
	xor r9d, r9d
	mov qword ptr [rsp], rax
	call load_teleport_folder
	cmp byte ptr [r15], 0
	mov dword ptr [rbp - 44], eax
	je .L3950e
.L3925a:
	lea rbx, [rbp - 224]
	lea rdx, [rip + aLocation]
	mov rsi, r15
	mov rdi, rbx
	call make_safe_file_name
	lea r12, [rbp - 176]
	lea rdx, [rip + aUnknown]
	mov rsi, r14
	mov rdi, r12
	call make_safe_file_name
	mov r13, qword ptr [rbp - 56]
	lea rdx, [rip + aSSBySXml]
	lea rcx, [rip + aDataLeonidaXml_0]
	mov esi, 256
	mov r8, rbx
	mov r9, r12
	xor eax, eax
	mov dword ptr [rsp], 1
	mov rdi, r13
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rbp - 344]
	mov rdi, r13
	call qword ptr [rip + stat_ptr]
	test eax, eax
	je .L392da
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	je .L39348
.L392da:
	mov rbx, qword ptr [rip + stat_ptr]
	mov r12, qword ptr [rbp - 56]
	mov r13d, 2
	jmp .L392fd
	nop dword ptr [rax]
.L392f0:
	inc r13d
	cmp r13d, 100
	je .L394f7
.L392fd:
	mov esi, 256
	mov rdi, r12
	lea rdx, [rip + aSSBySDXml]
	lea rcx, [rip + aDataLeonidaXml_0]
	lea r8, [rbp - 224]
	lea r9, [rbp - 176]
	xor eax, eax
	mov dword ptr [rsp], r13d
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r12
	lea rsi, [rbp - 344]
	call rbx
	test eax, eax
	je .L392f0
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	jne .L392f0
.L39348:
	lea rsi, [rip + aXmlVersion10En]
	lea rdi, [rbp - 1248]
	call qword ptr [rip + stpcpy_ptr]
	mov rbx, qword ptr [rip + stpcpy_ptr]
	lea r13, [rip + jpt_39399]
	lea r12, [rip + aGt]
	jmp .L39382
	mov rdi, rax
	lea rsi, [rip + aQuot]
.L3937d:
	call rbx
	inc r15
.L39382:
	movzx ecx, byte ptr [r15]
	movzx ecx, cl
	lea edx, [rcx - 34]
	cmp edx, 28
	ja .L393bb
	movsxd rdx, dword ptr [r13 + 4*rdx]
	add rdx, r13
	jmp rdx
	mov rdi, rax
	lea rsi, [rip + aAmp]
	jmp .L3937d
	mov rdi, rax
	lea rsi, [rip + aLt]
	jmp .L3937d
	mov rdi, rax
	mov rsi, r12
	jmp .L3937d
.L393bb:
	test ecx, ecx
	je .L393d4
	cmp cl, 33
	mov edx, 32
	cmovb ecx, edx
	inc r15
	mov byte ptr [rax], cl
	inc rax
	jmp .L39382
.L393d4:
	lea rsi, [rip + aAuthor]
	mov rdi, rax
	call qword ptr [rip + stpcpy_ptr]
	lea r12, [rip + jpt_39420]
	lea r15, [rip + aLt]
	lea r13, [rip + aGt]
	jmp .L3940a
	mov rdi, rax
	lea rsi, [rip + aQuot]
.L39405:
	call rbx
	inc r14
.L3940a:
	movzx ecx, byte ptr [r14]
	movzx ecx, cl
	lea edx, [rcx - 34]
	cmp edx, 28
	ja .L3943e
	movsxd rdx, dword ptr [r12 + 4*rdx]
	add rdx, r12
	jmp rdx
	mov rdi, rax
	lea rsi, [rip + aAmp]
	jmp .L39405
	mov rdi, rax
	mov rsi, r15
	jmp .L39405
	mov rdi, rax
	mov rsi, r13
	jmp .L39405
.L3943e:
	test ecx, ecx
	je .L39457
	cmp cl, 33
	mov edx, 32
	cmovb ecx, edx
	inc r14
	mov byte ptr [rax], cl
	inc rax
	jmp .L3940a
.L39457:
	mov r14, qword ptr [rbp - 104]
	lea rdx, [rip + aX2fY2fZ2f]
	mov esi, 96
	mov rdi, rax
	mov r15, rax
	mov al, 3
	vmovss xmm0, dword ptr [r14]
	vmovss xmm1, dword ptr [r14 + 4]
	vmovss xmm2, dword ptr [r14 + 8]
	vcvtss2sd xmm0, xmm0, xmm0
	vcvtss2sd xmm1, xmm1, xmm1
	vcvtss2sd xmm2, xmm2, xmm2
	call qword ptr [rip + snprintf_ptr]
	vmovss xmm0, dword ptr [r14 + 12]
	vmovss xmm2, dword ptr [rip + int_aedf60]
	movsxd rbx, eax
	vandps xmm1, xmm0, xmmword ptr [rbp - 128]
	add rbx, r15
	vucomiss xmm2, xmm1
	jb .L394d1
	vcvtss2sd xmm0, xmm0, xmm0
	lea rdx, [rip + aHeading1f]
	mov esi, 32
	mov rdi, rbx
	mov al, 1
	call qword ptr [rip + snprintf_ptr]
	cdqe
	add rbx, rax
.L394d1:
	lea rsi, [rip + aTeleports]
	mov rdi, rbx
	call qword ptr [rip + stpcpy_ptr]
	mov rdi, qword ptr [rbp - 56]
	lea rsi, [rbp - 1248]
	sub eax, esi
	mov edx, eax
	call write_file_atomically
	jmp .L394fc
.L394f7:
	mov eax, 4294967279
.L394fc:
	add rsp, 1224
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L3950e:
	movsxd r12, dword ptr [rbp - 44]
	mov ebx, 1
	jmp .L39539
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L39520:
	mov rdi, r15
	lea rsi, [rbp - 96]
	call qword ptr [rip + strcpy_ptr]
.L3952d:
	inc ebx
	cmp byte ptr [r15], 0
	jne .L3925a
.L39539:
	mov esi, 32
	lea rdi, [rbp - 96]
	lea rdx, [rip + aLocationD]
	mov ecx, ebx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cmp dword ptr [rbp - 44], 0
	jle .L39520
	mov dword ptr [rbp - 60], ebx
	mov r13d, 1
	lea rbx, [rip + teleports_byte_382a1c0]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L39570:
	mov rdi, rbx
	lea rsi, [rbp - 96]
	call qword ptr [rip + strcmp_ptr]
	cmp r13, r12
	jge .L3958d
	add rbx, 80
	inc r13
	test eax, eax
	jne .L39570
.L3958d:
	mov ebx, dword ptr [rbp - 60]
	test eax, eax
	jne .L39520
	jmp .L3952d
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size save_teleport_location, . - save_teleport_location
.endif

// Reads every XML file in the teleports folder and sorts the locations.
.ifndef FROM_C_load_teleport_folder
	.section .text.load_teleport_folder,"ax",@progbits
	.globl load_teleport_folder
	.type load_teleport_folder,@function
load_teleport_folder:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov rbx, rdi
	lea rdi, [rip + aDataLeonidaXml_0]
	mov qword ptr [rbp - 48], r9
	mov r14, r8
	mov r15, rcx
	mov r12, rdx
	mov dword ptr [rbp - 68], esi
	call qword ptr [rip + opendir_ptr]
	mov dword ptr [r15], 0
	mov qword ptr [rbp - 96], r15
	mov qword ptr [rbp - 104], r12
	mov dword ptr [r12], 0
	test r14, r14
	je .L395f1
	mov byte ptr [r14], 0
.L395f1:
	test rax, rax
	je .L398f7
	mov rdi, rax
	mov qword ptr [rbp - 88], r14
	mov qword ptr [rbp - 64], rax
	call qword ptr [rip + readdir_ptr]
	mov r12d, 0
	test rax, rax
	je .L398c4
	mov rdx, qword ptr [rbp - 48]
	mov r13, rax
	xor r12d, r12d
	xor r14d, r14d
	lea rcx, [rdx + 16]
	lea rax, [rdx + 48]
	mov qword ptr [rbp - 120], rcx
	mov qword ptr [rbp - 112], rax
	jmp .L3966c
.L39639:
	mov rax, qword ptr [rbp - 104]
	mov ecx, dword ptr [rbp - 52]
	add dword ptr [rax], ecx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L39650:
	mov rdi, qword ptr [rbp - 64]
	inc r14d
	vzeroupper
	call qword ptr [rip + readdir_ptr]
	mov r13, rax
	test rax, rax
	je .L398c4
.L3966c:
	cmp r14d, 2000
	je .L398c4
	lea r15, [r13 + 8]
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	cmp byte ptr [r13 + 8], 46
	lea rdx, [rax - 201]
	sete cl
	cmp rdx, -196
	setb dl
	or dl, cl
	jne .L39650
	lea rdi, [r15 + rax - 4]
	lea rsi, [rip + aXml]
	.byte 0x67,0xe8,0x4b,0xa3,0x03,0x00
	test eax, eax
	jne .L39650
	mov r13, qword ptr [rbp + 16]
	mov esi, 256
	lea rdx, [rip + aSS]
	lea rcx, [rip + aDataLeonidaXml_0]
	mov r8, r15
	xor eax, eax
	mov dword ptr [rbp - 56], 0
	mov rdi, r13
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r13
	lea rsi, [rip + teleports_data_3852b50]
	lea rdx, [rbp - 128]
	call read_xml_file
	mov r13d, eax
	mov eax, 0
	mov dword ptr [rbp - 52], 0
	test r13d, r13d
	jne .L39767
	mov rsi, qword ptr [rbp - 128]
	sub rsp, 8
	lea rax, [rbp - 144]
	lea rdi, [rip + teleports_data_3852b50]
	lea rdx, [rip + teleports_data_3862b60]
	mov ecx, 200
	lea r8, [rbp - 76]
	lea r9, [rbp - 72]
	push rax
	push 0
	lea rax, [rbp - 132]
	push rax
	call parse_teleport_xml
	add rsp, 32
	mov ecx, dword ptr [rbp - 76]
	mov dword ptr [rbp - 56], eax
	mov eax, dword ptr [rbp - 72]
	test ecx, ecx
	mov dword ptr [rbp - 52], ecx
	sete cl
	test eax, eax
	setne dl
	or dl, cl
	cmp dl, 1
	jne .L397cf
.L39767:
	mov r8, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 88]
	mov edx, dword ptr [r8]
	test rdi, rdi
	sete cl
	test edx, edx
	lea esi, [rdx + 1]
	setne dl
	mov dword ptr [r8], esi
	or dl, cl
	jne .L397cf
	cmp r13d, -27
	lea rcx, [rip + aNotReadable]
	lea rdx, [rip + aOver64Kb]
	lea r8, [rip + aALocationNotUn]
	mov esi, 300
	cmove rcx, rdx
	test eax, eax
	lea rax, [rip + aNoLocation]
	lea rdx, [rip + aSS_0]
	cmove r8, rax
	test r13d, r13d
	cmovne r8, rcx
	mov rcx, r15
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
.L397cf:
	mov eax, dword ptr [rbp - 56]
	test eax, eax
	jle .L39639
	mov r13d, eax
	lea r15, [rip + teleports_byte_3862b90]
	jmp .L397fd
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L397f0:
	add r15, 80
	dec r13
	je .L39639
.L397fd:
	cmp qword ptr [rbp - 48], 0
	je .L39840
	mov rsi, qword ptr [rbp - 120]
	lea rdi, [r15 - 32]
	mov edx, 32
	vzeroupper
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	jne .L39840
	mov rsi, qword ptr [rbp - 112]
	mov edx, 32
	mov rdi, r15
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .L3987b
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L39840:
	cmp r12d, dword ptr [rbp - 68]
	jge .L397f0
	vmovups ymm0, ymmword ptr [r15 - 48]
	vmovups ymm1, ymmword ptr [r15 - 16]
	vmovups ymm2, ymmword ptr [r15]
	movsxd rax, r12d
	inc r12d
	lea rax, [rax + 4*rax]
	shl rax, 4
	vmovups ymmword ptr [rbx + rax + 48], ymm2
	vmovups ymmword ptr [rbx + rax + 32], ymm1
	vmovups ymmword ptr [rbx + rax], ymm0
	jmp .L397f0
.L3987b:
	mov rax, qword ptr [rbp - 48]
	vmovss xmm0, dword ptr [r15 - 48]
	vucomiss xmm0, dword ptr [rax]
	jne .L39840
	jp .L39840
	mov rax, qword ptr [rbp - 48]
	vmovss xmm0, dword ptr [r15 - 44]
	vucomiss xmm0, dword ptr [rax + 4]
	jne .L39840
	jp .L39840
	mov rax, qword ptr [rbp - 48]
	vmovss xmm0, dword ptr [r15 - 40]
	vucomiss xmm0, dword ptr [rax + 8]
	jne .L39840
	jp .L39840
	mov rdi, qword ptr [rbp - 64]
	call qword ptr [rip + closedir_ptr]
	mov eax, 1
	jmp .L39903
.L398c4:
	mov rdi, qword ptr [rbp - 64]
	call qword ptr [rip + closedir_ptr]
	cmp qword ptr [rbp - 48], 0
	mov eax, 0
	jne .L39903
	movsxd rsi, r12d
	lea rcx, [rip + compare_teleport_entries]
	mov edx, 80
	mov rdi, rbx
	call qword ptr [rip + qsort_ptr]
	mov eax, r12d
	jmp .L39903
.L398f7:
	call qword ptr [rip + __error_ptr]
	xor ecx, ecx
	sub ecx, dword ptr [rax]
	mov eax, ecx
.L39903:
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
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size load_teleport_folder, . - load_teleport_folder
.endif

// Parses Location entries from a teleport XML text.
.ifndef FROM_C_parse_teleport_xml
	.section .text.parse_teleport_xml,"ax",@progbits
	.globl parse_teleport_xml
	.type parse_teleport_xml,@function
parse_teleport_xml:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 576
	mov rax, qword ptr [rbp + 16]
	mov r14, qword ptr [rbp + 32]
	mov dword ptr [rax], 0
	mov dword ptr [r9], 0
	mov dword ptr [r8], 0
	mov qword ptr [r14], rsi
	test rsi, rsi
	je .L3a7e9
	vbroadcastss xmm0, dword ptr [rip + int_aee1b8]
	vpbroadcastd xmm10, dword ptr [rip + int_aedf08]
	vpbroadcastd ymm13, dword ptr [rip + int_aedf08]
	lea rax, [rsi - 4]
	mov r15, rsi
	mov qword ptr [rsp + 160], rdx
	movabs r11, 8028075772393507900
	xor r13d, r13d
	xor edx, edx
	mov dword ptr [rsp + 148], ecx
	mov qword ptr [rsp + 200], rax
	lea rax, [rsi - 1]
	neg r15
	mov qword ptr [rsp + 176], rax
	lea rax, [rdi + 1]
	mov qword ptr [rsp + 168], rax
	lea rax, [rdi - 8]
	mov qword ptr [rsp + 184], rax
	lea rax, [rdi - 4]
	mov qword ptr [rsp + 192], rax
	jmp .L39ccc
.L39c7d:
	mov rax, qword ptr [rdi + r13]
	movabs r10, 8030029651832483644
	xor rax, r10
	mov r10d, dword ptr [rdi + r13 + 8]
	xor r10, 1047753842
	or r10, rax
	je .L3a34c
.L39ca3:
	mov rax, qword ptr [rdi + r13]
	movzx r10d, byte ptr [rdi + r13 + 8]
	xor rax, r11
	xor r10, 110
	or r10, rax
	je .L39d4a
	nop dword ptr [rax]
.L39cc0:
	inc r13
.L39cc3:
	cmp r13, rsi
	jae .L3a7eb
.L39ccc:
	mov rax, rsi
	sub rax, r13
	cmp rax, 4
	jb .L39cc0
	cmp dword ptr [rdi + r13], 757932348
	je .L39cf0
	cmp rax, 12
	jae .L39c7d
	cmp rax, 9
	jae .L39ca3
	jmp .L39cc0
.L39cf0:
	lea rax, [r13 + 4]
	mov r10, rsi
	cmp rax, rsi
	jae .L3a33c
	mov r10, qword ptr [rsp + 200]
	sub r10, r13
	jmp .L39d22
	nop dword ptr [rax]
.L39d10:
	inc rax
	mov r11, r15
	dec r10
	add r11, rax
	je .L3a32f
.L39d22:
	cmp r10, 3
	jb .L39d10
	movzx r11d, word ptr [rdi + rax]
	movzx ebx, byte ptr [rdi + rax + 2]
	xor r11d, 11565
	xor ebx, 62
	or bx, r11w
	jne .L39d10
	mov r10, rax
	jmp .L3a332
.L39d4a:
	lea r12, [r13 + 9]
	cmp r12, rsi
	jae .L39cc0
	movzx eax, byte ptr [rdi + r12]
	lea r10d, [rax - 64]
	cmp r10b, -63
	jb .L39cc0
	mov r10d, 1
	movabs rcx, 4611826760210720257
	shlx rax, r10, rax
	and rax, rcx
	je .L39cc0
	lea rbx, [rip + byte_a816a4]
	mov qword ptr [rsp + 32], rdi
	mov qword ptr [rsp + 24], rsi
	lea rdi, [rsp + 224]
	vmovaps xmmword ptr [rsp + 80], xmm0
	mov dword ptr [rsp + 220], 1315859240
	mov qword ptr [rsp + 16], r9
	mov qword ptr [rsp + 8], r8
	vmovdqa xmmword ptr [rsp + 48], xmm10
	vmovdqa ymmword ptr [rsp + 96], ymm13
	mov dword ptr [rsp + 4], edx
	mov rsi, rbx
	vzeroupper
	call sanitize_display_name
	lea rdi, [rsp + 256]
	mov rsi, rbx
	call sanitize_display_name
	vmovdqa ymm13, ymmword ptr [rsp + 96]
	vmovdqa xmm12, xmmword ptr [rip + teleports_block_ab7b10]
	vmovq xmm11, qword ptr [rip + teleports_long_ab7690]
	vmovdqa xmm10, xmmword ptr [rsp + 48]
	vmovdqa xmm9, xmmword ptr [rip + teleports_block_ab9570]
	vmovdqa xmm8, xmmword ptr [rip + teleports_block_ab5b40]
	vmovss xmm1, dword ptr [rip + int_aee1bc]
	mov edx, dword ptr [rsp + 4]
	mov rdi, qword ptr [rsp + 32]
	mov rsi, qword ptr [rsp + 24]
	mov r8, qword ptr [rsp + 8]
	mov r9, qword ptr [rsp + 16]
	mov dword ptr [rsp + 44], 0
.L39e3b:
	mov rax, -11
	mov r10, rsi
	lea r11, [rdi + r12]
	mov rcx, r12
	sub rax, r12
	sub r10, r12
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L39e60:
	movzx ebx, byte ptr [rdi + rcx]
	lea r14d, [rbx - 64]
	cmp r14b, -63
	jb .L39e9e
	mov r14d, 1
	movabs r12, 4294977025
	shlx r14, r14, rbx
	and r14, r12
	je .L39e9e
	inc rcx
	dec rax
	dec r10
	inc r11
	cmp rcx, rsi
	jb .L39e60
	jmp .L3a411
.L39e9e:
	mov r14, rsi
	sub r14, rcx
	cmp r14, 2
	jb .L39eb6
	cmp word ptr [rdi + rcx], 15919
	je .L3a63d
.L39eb6:
	mov r14, qword ptr [rip + isalnum_ptr]
	mov qword ptr [rsp + 64], rcx
	cmp bl, 62
	je .L3a363
	mov rbx, rcx
	cmp rsi, rcx
	ja .L39f44
	cmp rbx, rsi
	jae .L3a3b3
.L39edc:
	vmovdqa xmm8, xmmword ptr [rip + teleports_block_ab5b40]
	vmovdqa xmm9, xmmword ptr [rip + teleports_block_ab9570]
	vmovdqa xmm10, xmmword ptr [rsp + 48]
	vmovq xmm11, qword ptr [rip + teleports_long_ab7690]
	vmovdqa xmm12, xmmword ptr [rip + teleports_block_ab7b10]
	vmovdqa ymm13, ymmword ptr [rsp + 96]
	mov rcx, rbx
	sub rcx, qword ptr [rsp + 64]
	mov r9, qword ptr [rsp + 16]
	mov r8, qword ptr [rsp + 8]
	mov edx, dword ptr [rsp + 4]
	lea rax, [rbx + 2]
	lea r12, [rbx + 3]
	xor r10d, r10d
	mov r11, rbx
	jmp .L39f9d
.L39f2e:
	mov rsi, qword ptr [rsp + 24]
	mov rdi, qword ptr [rsp + 32]
	inc rbx
	cmp rbx, rsi
	jae .L3a3b3
.L39f44:
	movzx r12d, byte ptr [rdi + rbx]
	mov edi, r12d
	vzeroupper
	call r14
	test eax, eax
	jne .L39f2e
	add r12d, -45
	cmp r12d, 50
	ja .L39f70
	movabs rax, 1125899906850817
	bt rax, r12
	jb .L39f2e
.L39f70:
	mov rsi, qword ptr [rsp + 24]
	mov rdi, qword ptr [rsp + 32]
	cmp rbx, rsi
	jb .L39edc
	jmp .L3a3b3
.L39f88:
	inc r11
	inc rax
	inc r12
	inc r10
	cmp rsi, r11
	je .L3a39f
.L39f9d:
	movzx r14d, byte ptr [rdi + r11]
	cmp r14d, 32
	je .L39f88
	cmp r14d, 9
	je .L39f88
	cmp rbx, qword ptr [rsp + 64]
	je .L3a3a4
	mov qword ptr [rsp + 152], rcx
	cmp r14b, 61
	jne .L3a3a4
	inc r11
	cmp r11, rsi
	jae .L3a3fd
.L39fd7:
	movzx ecx, byte ptr [rdi + rax - 1]
	lea r14d, [rcx - 9]
	cmp r14d, 30
	ja .L3a600
	lea r11, [rip + jpt_39FF8]
	movsxd r14, dword ptr [r11 + 4*r14]
	add r14, r11
	jmp r14
	inc r12
	inc r10
	cmp rax, rsi
	lea rax, [rax + 1]
	jb .L39fd7
	jmp .L3a3fd
	cmp rax, rsi
	jae .L3a40d
	add rax, rdi
	xor r10d, r10d
.L3a01e:
	cmp byte ptr [rax + r10], cl
	je .L3a036
	inc r10
	cmp r12, rsi
	lea r12, [r12 + 1]
	jb .L3a01e
	jmp .L3a40d
.L3a036:
	mov rdi, rax
	mov rsi, r10
	lea rdx, [rsp + 288]
	vzeroupper
	call xml_decode_entities
	mov rdx, qword ptr [rsp + 152]
	dec rdx
	cmp rdx, 6
	ja .L3a2d5
	lea rcx, [rip + jpt_3A074]
	mov rdi, qword ptr [rsp + 32]
	movsxd rax, dword ptr [rcx + 4*rdx]
	add rax, rcx
	jmp rax
	mov rax, qword ptr [rsp + 64]
	movzx eax, byte ptr [rdi + rax]
	cmp eax, 122
	je .L3a26b
	cmp eax, 121
	je .L3a1fe
	cmp eax, 120
	jne .L3a2d5
	lea rdi, [rsp + 288]
	lea rsi, [rsp + 72]
	call qword ptr [rip + strtof_ptr]
	mov rcx, qword ptr [rsp + 72]
	dec rcx
.L3a0b5:
	movzx edx, byte ptr [rcx + 1]
	inc rcx
	cmp dl, 32
	je .L3a0b5
	mov eax, 8
	lea rsi, [rsp + 288]
	cmp rcx, rsi
	je .L3a2ca
	test dl, dl
	jne .L3a2ca
	vandps xmm1, xmm0, xmmword ptr [rsp + 80]
	vmovss xmm2, dword ptr [rip + int_aee0f8]
	vucomiss xmm2, xmm1
	jb .L3a2ca
	mov eax, 1
	vmovss dword ptr [rsp + 208], xmm0
	jmp .L3a2ca
	mov rdx, qword ptr [rsp + 64]
	mov ecx, 1752462689
	mov eax, dword ptr [rdi + rdx]
	movzx edx, word ptr [rdi + rdx + 4]
	xor eax, ecx
	xor edx, 29295
	or edx, eax
	jne .L3a2d5
	lea rdi, [rsp + 256]
	jmp .L3a150
	mov rax, qword ptr [rsp + 64]
	cmp dword ptr [rdi + rax], 1701667182
	jne .L3a2d5
	lea rdi, [rsp + 224]
.L3a150:
	lea rsi, [rsp + 288]
	call sanitize_display_name
	jmp .L3a2d5
	mov rdx, qword ptr [rsp + 64]
	mov ecx, 1684104552
	mov eax, dword ptr [rdi + rdx]
	mov esi, dword ptr [rdi + rdx + 3]
	mov edx, 1735289188
	xor eax, ecx
	xor esi, edx
	or esi, eax
	jne .L3a2d5
	lea rdi, [rsp + 288]
	lea rsi, [rsp + 72]
	call qword ptr [rip + strtof_ptr]
	mov rax, qword ptr [rsp + 72]
	dec rax
.L3a19f:
	movzx ecx, byte ptr [rax + 1]
	inc rax
	cmp cl, 32
	je .L3a19f
	lea rdx, [rsp + 288]
	cmp rax, rdx
	je .L3a2d0
	test cl, cl
	jne .L3a2d0
	vandps xmm1, xmm0, xmmword ptr [rsp + 80]
	vmovss xmm2, dword ptr [rip + int_aee0f8]
	vucomiss xmm2, xmm1
	jb .L3a2d0
	vmovss dword ptr [rsp + 220], xmm0
	jmp .L3a2d5
	mov r9, qword ptr [rsp + 16]
	mov r8, qword ptr [rsp + 8]
	mov rsi, qword ptr [rsp + 24]
	jmp .L3a2e9
.L3a1fe:
	lea rdi, [rsp + 288]
	lea rsi, [rsp + 72]
	call qword ptr [rip + strtof_ptr]
	mov rcx, qword ptr [rsp + 72]
	dec rcx
.L3a219:
	movzx edx, byte ptr [rcx + 1]
	inc rcx
	cmp dl, 32
	je .L3a219
	mov eax, 8
	lea rsi, [rsp + 288]
	cmp rcx, rsi
	je .L3a2ca
	test dl, dl
	jne .L3a2ca
	vandps xmm1, xmm0, xmmword ptr [rsp + 80]
	vmovss xmm2, dword ptr [rip + int_aee0f8]
	vucomiss xmm2, xmm1
	jb .L3a2ca
	mov eax, 2
	vmovss dword ptr [rsp + 212], xmm0
	or dword ptr [rsp + 44], eax
	jmp .L3a2d5
.L3a26b:
	lea rdi, [rsp + 288]
	lea rsi, [rsp + 72]
	call qword ptr [rip + strtof_ptr]
	mov rcx, qword ptr [rsp + 72]
	dec rcx
.L3a286:
	movzx edx, byte ptr [rcx + 1]
	inc rcx
	cmp dl, 32
	je .L3a286
	mov eax, 8
	lea rsi, [rsp + 288]
	cmp rcx, rsi
	je .L3a2ca
	test dl, dl
	jne .L3a2ca
	vandps xmm1, xmm0, xmmword ptr [rsp + 80]
	vmovss xmm2, dword ptr [rip + int_aee0f8]
	vucomiss xmm2, xmm1
	jb .L3a2ca
	mov eax, 4
	vmovss dword ptr [rsp + 216], xmm0
.L3a2ca:
	or dword ptr [rsp + 44], eax
	jmp .L3a2d5
.L3a2d0:
	or dword ptr [rsp + 44], 8
.L3a2d5:
	mov r9, qword ptr [rsp + 16]
	mov r8, qword ptr [rsp + 8]
	mov rsi, qword ptr [rsp + 24]
	mov rdi, qword ptr [rsp + 32]
.L3a2e9:
	vmovss xmm1, dword ptr [rip + int_aee1bc]
	vmovdqa xmm8, xmmword ptr [rip + teleports_block_ab5b40]
	vmovdqa xmm9, xmmword ptr [rip + teleports_block_ab9570]
	vmovdqa xmm10, xmmword ptr [rsp + 48]
	vmovq xmm11, qword ptr [rip + teleports_long_ab7690]
	vmovdqa xmm12, xmmword ptr [rip + teleports_block_ab7b10]
	vmovdqa ymm13, ymmword ptr [rsp + 96]
	mov edx, dword ptr [rsp + 4]
	cmp r12, rsi
	jb .L39e3b
	jmp .L3a411
.L3a32f:
	mov r10, rsi
.L3a332:
	movabs r11, 8028075772393507900
.L3a33c:
	lea r13, [r10 + 3]
	cmp r10, rsi
	cmovae r13, rsi
	jmp .L39cc3
.L3a34c:
	mov qword ptr [r14], r13
	jmp .L39ca3
.L3a354:
	dec rax
	inc r11
	dec r10
	je .L3a635
.L3a363:
	cmp r10, 11
	jb .L3a354
	mov rbx, qword ptr [r11]
	movabs r14, 7598805550977789756
	mov rcx, qword ptr [rsp + 64]
	movabs r12, 4498655576504492911
	xor rbx, r14
	mov r14, qword ptr [r11 + 3]
	xor r14, r12
	or r14, rbx
	jne .L3a354
	neg rax
	mov rcx, rax
	jmp .L3a641
.L3a39f:
	mov r11, rsi
	jmp .L3a3f0
.L3a3a4:
	cmp byte ptr [rdi + r11], 62
	je .L3a3b6
	inc r11
	cmp rsi, r11
	jne .L3a3a4
.L3a3b3:
	mov r11, rsi
.L3a3b6:
	vmovdqa xmm8, xmmword ptr [rip + teleports_block_ab5b40]
	vmovdqa xmm9, xmmword ptr [rip + teleports_block_ab9570]
	vmovdqa xmm10, xmmword ptr [rsp + 48]
	vmovq xmm11, qword ptr [rip + teleports_long_ab7690]
	vmovdqa xmm12, xmmword ptr [rip + teleports_block_ab7b10]
	vmovdqa ymm13, ymmword ptr [rsp + 96]
	mov r9, qword ptr [rsp + 16]
	mov r8, qword ptr [rsp + 8]
	mov edx, dword ptr [rsp + 4]
.L3a3f0:
	lea rcx, [r11 + 1]
	cmp r11, rsi
.L3a3f7:
	cmovae rcx, rsi
	jmp .L3a414
.L3a3fd:
	mov edx, dword ptr [rsp + 4]
.L3a401:
	mov rax, rsi
.L3a404:
	lea rcx, [rax + 1]
	cmp rax, rsi
	jmp .L3a3f7
.L3a40d:
	mov edx, dword ptr [rsp + 4]
.L3a411:
	mov rcx, rsi
.L3a414:
	movabs r11, 8028075772393507900
.L3a41e:
	vmovdqa xmm0, xmmword ptr [rsp + 80]
	mov eax, dword ptr [r9]
	mov r14, qword ptr [rbp + 32]
	lea r10d, [rax + 1]
	mov dword ptr [r9], r10d
	test eax, eax
	jne .L3a5f1
	mov r10d, 1
	test r13, r13
	je .L3a5e0
	mov r11, r13
	cmp r13, 4
	jb .L3a5cd
	cmp r13, 32
	jae .L3a468
	mov qword ptr [rsp + 64], rcx
	xor eax, eax
	jmp .L3a55e
.L3a468:
	vmovd xmm1, dword ptr [rip + int_aedf08]
	mov r10, qword ptr [rsp + 184]
	mov rax, r13
	vpxor xmm0, xmm0, xmm0
	xor ebx, ebx
	vxorps xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	and rax, -32
	mov r11, rax
	neg r11
	add r10, r13
.L3a496:
	vmovq xmm4, qword ptr [r10 + rbx]
	vmovq xmm5, qword ptr [r10 + rbx - 8]
	vmovq xmm6, qword ptr [r10 + rbx - 16]
	vmovq xmm7, qword ptr [r10 + rbx - 24]
	add rbx, -32
	vpshufb xmm4, xmm4, xmm11
	vpshufb xmm5, xmm5, xmm11
	vpshufb xmm6, xmm6, xmm11
	vpshufb xmm7, xmm7, xmm11
	vpcmpeqb xmm4, xmm12, xmm4
	vpmovzxbd ymm4, xmm4
	vpand ymm4, ymm13, ymm4
	vpaddd ymm1, ymm1, ymm4
	vpcmpeqb xmm4, xmm12, xmm5
	vpmovzxbd ymm4, xmm4
	vpand ymm4, ymm13, ymm4
	vpaddd ymm0, ymm0, ymm4
	vpcmpeqb xmm4, xmm12, xmm6
	vpmovzxbd ymm4, xmm4
	vpand ymm4, ymm13, ymm4
	vpaddd ymm2, ymm2, ymm4
	vpcmpeqb xmm4, xmm12, xmm7
	vpmovzxbd ymm4, xmm4
	vpand ymm4, ymm13, ymm4
	vpaddd ymm3, ymm3, ymm4
	cmp r11, rbx
	jne .L3a496
	vpaddd ymm0, ymm0, ymm1
	vpaddd ymm0, ymm2, ymm0
	vpaddd ymm0, ymm3, ymm0
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd r10d, xmm0
	cmp r13, rax
	jne .L3a54f
	vmovdqa xmm0, xmmword ptr [rsp + 80]
	jmp .L3a5e0
.L3a54f:
	test r13b, 28
	je .L3a6f8
	mov qword ptr [rsp + 64], rcx
.L3a55e:
	mov rcx, qword ptr [rsp + 192]
	mov rbx, r13
	vmovd xmm0, r10d
	mov r11d, r13d
	neg rax
	and rbx, -4
	and r11d, 3
	mov r12, rbx
	neg r12
	lea r10, [rcx + r13]
.L3a586:
	vmovd xmm1, dword ptr [r10 + rax]
	add rax, -4
	vpshufb xmm1, xmm1, xmm8
	vpcmpeqb xmm1, xmm9, xmm1
	vpand xmm1, xmm10, xmm1
	vpaddd xmm0, xmm0, xmm1
	cmp r12, rax
	jne .L3a586
	vpshufd xmm1, xmm0, 238
	mov rcx, qword ptr [rsp + 64]
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd r10d, xmm0
	vmovdqa xmm0, xmmword ptr [rsp + 80]
	cmp r13, rbx
	je .L3a5e0
.L3a5cd:
	xor eax, eax
	cmp byte ptr [rdi + r11 - 1], 10
	sete al
	add r10d, eax
	dec r11
	jne .L3a5cd
.L3a5e0:
	mov rax, qword ptr [rbp + 16]
	movabs r11, 8028075772393507900
	mov dword ptr [rax], r10d
.L3a5f1:
	inc r13
	cmp rcx, r13
	cmova r13, rcx
	jmp .L39cc3
.L3a600:
	mov r11, qword ptr [rsp + 176]
	mov edx, dword ptr [rsp + 4]
	dec rax
	sub r11, rbx
	add rbx, qword ptr [rsp + 168]
.L3a61a:
	cmp byte ptr [rbx + r10], 62
	je .L3a404
	inc rax
	inc r10
	cmp r11, r10
	jne .L3a61a
	jmp .L3a401
.L3a635:
	inc rcx
	jmp .L3a414
.L3a63d:
	add rcx, 2
.L3a641:
	cmp dword ptr [rsp + 44], 7
	movabs r11, 8028075772393507900
	jne .L3a41e
	vmovss xmm0, dword ptr [rsp + 208]
	vandps xmm0, xmm0, xmmword ptr [rsp + 80]
	vucomiss xmm1, xmm0
	jb .L3a41e
	vmovss xmm0, dword ptr [rsp + 212]
	vandps xmm0, xmm0, xmmword ptr [rsp + 80]
	vucomiss xmm1, xmm0
	jb .L3a41e
	vmovss xmm0, dword ptr [rsp + 216]
	mov r12, rcx
	vucomiss xmm0, dword ptr [rip + int_aedadc]
	jb .L3a6ac
	vmovss xmm1, dword ptr [rip + int_aedfc8]
	vucomiss xmm1, xmm0
	jae .L3a70a
.L3a6ac:
	vmovdqa xmm8, xmmword ptr [rip + teleports_block_ab5b40]
	vmovdqa xmm9, xmmword ptr [rip + teleports_block_ab9570]
	vmovdqa xmm10, xmmword ptr [rsp + 48]
	vmovq xmm11, qword ptr [rip + teleports_long_ab7690]
	vmovdqa xmm12, xmmword ptr [rip + teleports_block_ab7b10]
	vmovdqa ymm13, ymmword ptr [rsp + 96]
	mov r9, qword ptr [rsp + 16]
	mov r8, qword ptr [rsp + 8]
	mov rsi, qword ptr [rsp + 24]
	mov rdi, qword ptr [rsp + 32]
	mov edx, dword ptr [rsp + 4]
	mov rcx, r12
	jmp .L3a41e
.L3a6f8:
	vmovdqa xmm0, xmmword ptr [rsp + 80]
	mov r11d, r13d
	and r11d, 31
	jmp .L3a5cd
.L3a70a:
	cmp byte ptr [rsp + 224], 0
	jne .L3a73c
	mov rax, qword ptr [rsp + 8]
	mov esi, 32
	lea rdi, [rsp + 224]
	lea rdx, [rip + aLocationD]
	mov ecx, dword ptr [rax]
	xor eax, eax
	inc ecx
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
.L3a73c:
	mov eax, dword ptr [rsp + 4]
	cmp eax, dword ptr [rsp + 148]
	jge .L3a7a6
	movsxd rax, dword ptr [rsp + 4]
	vmovups ymm0, ymmword ptr [rsp + 208]
	vmovups ymm1, ymmword ptr [rsp + 240]
	vmovups ymm2, ymmword ptr [rsp + 256]
	mov rdx, qword ptr [rsp + 160]
	lea rcx, [rax + 4*rax]
	shl rcx, 4
	cmp qword ptr [rbp + 24], 0
	vmovups ymmword ptr [rdx + rcx + 48], ymm2
	vmovups ymmword ptr [rdx + rcx + 32], ymm1
	vmovups ymmword ptr [rdx + rcx], ymm0
	je .L3a7a2
	mov rcx, qword ptr [rbp + 24]
	shl rax, 4
	mov qword ptr [rcx + rax], r13
	mov qword ptr [rcx + rax + 8], r12
.L3a7a2:
	inc dword ptr [rsp + 4]
.L3a7a6:
	mov r8, qword ptr [rsp + 8]
	vmovdqa xmm0, xmmword ptr [rsp + 80]
	vmovdqa xmm10, xmmword ptr [rsp + 48]
	vmovdqa ymm13, ymmword ptr [rsp + 96]
	mov r9, qword ptr [rsp + 16]
	mov rsi, qword ptr [rsp + 24]
	mov rdi, qword ptr [rsp + 32]
	mov r14, qword ptr [rbp + 32]
	mov edx, dword ptr [rsp + 4]
	movabs r11, 8028075772393507900
	mov rcx, r12
	inc dword ptr [r8]
	jmp .L3a5f1
.L3a7e9:
	xor edx, edx
.L3a7eb:
	mov eax, edx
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
	.size parse_teleport_xml, . - parse_teleport_xml
.endif

// Sort callback ordering locations by two names.
.ifndef FROM_C_compare_teleport_entries
	.section .text.compare_teleport_entries,"ax",@progbits
	.globl compare_teleport_entries
	.type compare_teleport_entries,@function
compare_teleport_entries:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	add rdi, 16
	add rsi, 16
	.byte 0x67,0xe8,0x25,0x8d,0x03,0x00
	test eax, eax
	je .L3ace4
	pop rbx
	pop r14
	pop rbp
	ret
.L3ace4:
	add r14, 48
	add rbx, 48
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
	.size compare_teleport_entries, . - compare_teleport_entries
.endif

// Lists, saves and deletes saved locations in XML files for the menu.
.ifndef FROM_C_handle_teleport_request_a25d0
	.section .text.handle_teleport_request_a25d0,"ax",@progbits
	.globl handle_teleport_request_a25d0
	.type handle_teleport_request_a25d0,@function
handle_teleport_request_a25d0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 504
	mov rbx, qword ptr [rip + mkdir_ptr]
	mov r12, rsi
	mov dword ptr [rbp - 44], edi
	lea rdi, [rip + aDataLeonidaXml]
	mov esi, 511
	mov r15, rcx
	mov r14d, edx
	call rbx
	lea rdi, [rip + aDataLeonidaXml_0]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaXml_1]
	lea rsi, [rip + teleports_data_45ec840]
	lea rdx, [rbp - 104]
	call read_xml_file_a66d0
	mov dword ptr [rbp - 60], 0
	mov dword ptr [rbp - 64], 0
	cmp eax, -2
	je .La275a
	mov qword ptr [rbp - 72], r14
	test eax, eax
	jne .La2743
	lea rbx, [rip + teleport_migrated_path_v1003]
	lea rdx, [rip + aSMigrated]
	lea rcx, [rip + aDataLeonidaXml_1]
	mov esi, 256
	mov r8d, 1
	xor eax, eax
	mov qword ptr [rbp - 80], r15
	mov qword ptr [rbp - 56], r12
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rbp - 544]
	mov rdi, rbx
	call qword ptr [rip + stat_ptr]
	test eax, eax
	je .La269f
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	je .La2712
.La269f:
	mov rbx, qword ptr [rip + snprintf_ptr]
	mov r12, qword ptr [rip + stat_ptr]
	mov r14d, 2
	lea r13, [rip + teleport_migrated_path_v1003]
	lea r15, [rbp - 544]
	jmp .La26dd
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La26d0:
	inc r14d
	cmp r14d, 100
	je .La276b
.La26dd:
	mov esi, 256
	mov rdi, r13
	lea rdx, [rip + aSMigratedD]
	lea rcx, [rip + aDataLeonidaXml_1]
	mov r8d, r14d
	xor eax, eax
	call rbx
	mov rdi, r13
	mov rsi, r15
	call r12
	test eax, eax
	je .La26d0
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	jne .La26d0
.La2712:
	lea rdi, [rip + aDataLeonidaXml_1]
	lea rsi, [rip + teleport_migrated_path_v1003]
	call qword ptr [rip + rename_ptr]
	test eax, eax
	je .La2792
	call qword ptr [rip + __error_ptr]
	mov rcx, rax
	xor eax, eax
	mov r12, qword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 80]
	mov r14, qword ptr [rbp - 72]
	sub eax, dword ptr [rcx]
.La2743:
	mov ebx, dword ptr [rbp - 44]
	cmp eax, 1
	je .La275d
	mov edx, eax
	mov r14d, eax
	test eax, eax
	je .La281d
	jmp .La277b
.La275a:
	mov ebx, dword ptr [rbp - 44]
.La275d:
	cmp ebx, 10
	je .La2844
	jmp .La28ff
.La276b:
	mov r12, qword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 80]
	mov ebx, dword ptr [rbp - 44]
	mov eax, 4294967279
.La277b:
	neg eax
	lea rdi, [rip + aHelperDataLeon_3]
	mov esi, eax
	xor eax, eax
	call log_printf_7eef0
	jmp .La2837
.La2792:
	mov rsi, qword ptr [rbp - 104]
	sub rsp, 8
	lea r13, [rip + teleports_data_45fc850]
	lea rax, [rbp - 136]
	lea r10, [rbp - 124]
	lea rdi, [rip + teleports_data_45ec840]
	lea r8, [rbp - 64]
	lea r9, [rbp - 60]
	mov ecx, 200
	mov rdx, r13
	push rax
	push 0
	push r10
	call parse_teleport_xml_a6780
	add rsp, 32
	mov r12, qword ptr [rbp - 56]
	test eax, eax
	jle .La280d
	mov r15d, eax
	xor r14d, r14d
	lea rbx, [rbp - 416]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La27f0:
	mov rdi, r13
	mov rsi, rbx
	call save_teleport_location_a5d00
	cmp eax, 1
	adc r14d, 0
	add r13, 80
	dec r15
	jne .La27f0
	jmp .La2810
.La280d:
	xor r14d, r14d
.La2810:
	mov edx, dword ptr [rbp - 64]
	mov eax, dword ptr [rbp - 60]
	mov r15, qword ptr [rbp - 80]
	mov ebx, dword ptr [rbp - 44]
.La281d:
	mov ecx, eax
	lea rdi, [rip + aHelperDataLeon_4]
	lea r8, [rip + teleport_migrated_path_v1003]
	mov esi, r14d
	xor eax, eax
	call log_printf_7eef0
.La2837:
	mov r14, qword ptr [rbp - 72]
	cmp ebx, 10
	jne .La28ff
.La2844:
	add r14d, -96
	mov esi, 3435973837
	imul rsi, r14
	shr rsi, 38
	sub rsp, 8
	lea rax, [rip + teleport_migrated_path_v1003]
	lea rdi, [rip + teleports_data_45e8788]
	lea r8, [rip + teleports_data_45ec710]
	lea rdx, [rbp - 64]
	lea rcx, [rbp - 60]
	xor r9d, r9d
	push rax
	call load_teleport_folder_a6160
	add rsp, 16
	mov r13d, eax
	test eax, eax
	js .La2c44
	mov esi, dword ptr [rbp - 60]
	mov ebx, dword ptr [rbp - 64]
	mov dword ptr [rip + teleport_list_box_v1003], 826753356
	mov dword ptr [rip + teleports_int_45e872c], r13d
	mov dword ptr [rip + teleports_int_45e8730], esi
	mov dword ptr [rip + teleports_int_45e8734], ebx
	test esi, esi
	je .La28ca
	lea rdi, [rip + aHelperDataLeon_5]
	lea rdx, [rip + teleports_data_45ec710]
	xor eax, eax
	call log_printf_7eef0
.La28ca:
	cmp ebx, r13d
	jle .La28e2
	lea rdi, [rip + aHelperDataLeon_6]
	mov esi, ebx
	mov edx, r13d
	xor eax, eax
	call log_printf_7eef0
.La28e2:
	test r13d, r13d
	je .La2b19
	mov eax, r13d
	cmp r13d, 8
	jae .La298a
	xor ecx, ecx
	jmp .La2bcb
.La28ff:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rax, [r12 + 16]
	je .La2925
	lea rsi, [rbp - 416]
	mov rdi, rax
	mov edx, 80
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .La293f
.La2925:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 416]
	mov rsi, rax
	mov ecx, 80
	call read_game_memory_81670
.La293f:
	mov r13d, 4294967291
	test eax, eax
	jne .La2c44
	cmp ebx, 11
	jne .La2c59
	vmovss xmm0, dword ptr [rbp - 404]
	vbroadcastss xmm1, dword ptr [rip + int_aee1b8]
	vmovss xmm2, dword ptr [rip + int_aee014]
	vandps xmm1, xmm0, xmm1
	vucomiss xmm2, xmm1
	jae .La2dea
	vmovss xmm0, dword ptr [rip + teleports_int_aee12c]
	jmp .La2e0c
.La298a:
	vmovss xmm0, dword ptr [rip + teleports_int_aee12c]
	vmovss xmm1, dword ptr [rip + teleports_int_aee20c]
	vbroadcastss xmm2, dword ptr [rip + teleports_int_aee12c]
	mov ecx, eax
	lea rdx, [rip + teleports_data_45e89c4]
	and ecx, 2147483640
	mov rsi, rcx
	jmp .La29d1
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La29c0:
	add rdx, 640
	add rsi, -8
	je .La2b11
.La29d1:
	vmovss xmm8, dword ptr [rdx - 560]
	vucomiss xmm8, xmm0
	jne .La29e1
	jnp .La29ed
.La29e1:
	vmulss xmm3, xmm8, xmm1
	vmovss dword ptr [rdx - 560], xmm3
.La29ed:
	vmovss xmm10, dword ptr [rdx - 480]
	vmovss xmm6, dword ptr [rdx - 240]
	vmovss xmm5, dword ptr [rdx - 160]
	vmovss xmm9, dword ptr [rdx - 400]
	vmovss xmm4, dword ptr [rdx - 80]
	vmovss xmm7, dword ptr [rdx - 320]
	vmovss xmm3, dword ptr [rdx]
	vinsertps xmm11, xmm6, xmm5, 16
	vinsertps xmm8, xmm8, xmm10, 16
	vinsertps xmm11, xmm11, xmm4, 32
	vinsertps xmm8, xmm8, xmm9, 32
	vinsertps xmm11, xmm11, xmm3, 48
	vinsertps xmm8, xmm8, xmm7, 48
	vinsertf128 ymm8, ymm8, xmm11, 1
	vcmpneqps xmm11, xmm8, xmm2
	vpextrb edi, xmm11, 4
	test dil, 1
	je .La2a65
	vmulss xmm10, xmm10, xmm1
	vmovss dword ptr [rdx - 480], xmm10
.La2a65:
	vcmpneqps xmm10, xmm8, xmm2
	vpextrb edi, xmm10, 8
	test dil, 1
	je .La2a82
	vmulss xmm9, xmm9, xmm1
	vmovss dword ptr [rdx - 400], xmm9
.La2a82:
	vcmpneqps xmm9, xmm8, xmm2
	vpextrb edi, xmm9, 12
	test dil, 1
	je .La2a9f
	vmulss xmm7, xmm7, xmm1
	vmovss dword ptr [rdx - 320], xmm7
.La2a9f:
	vextractf128 xmm7, ymm8, 1
	vcmpneqss xmm8, xmm7, xmm0
	vpextrb edi, xmm8, 0
	test dil, 1
	je .La2ac2
	vmulss xmm6, xmm6, xmm1
	vmovss dword ptr [rdx - 240], xmm6
.La2ac2:
	vcmpneqps xmm6, xmm7, xmm2
	vpextrb edi, xmm6, 4
	test dil, 1
	je .La2adf
	vmulss xmm5, xmm5, xmm1
	vmovss dword ptr [rdx - 160], xmm5
.La2adf:
	vpextrb edi, xmm6, 8
	test dil, 1
	je .La2af4
	vmulss xmm4, xmm4, xmm1
	vmovss dword ptr [rdx - 80], xmm4
.La2af4:
	vpextrb edi, xmm6, 12
	test dil, 1
	je .La29c0
	vmulss xmm3, xmm3, xmm1
	vmovss dword ptr [rdx], xmm3
	jmp .La29c0
.La2b11:
	cmp ecx, eax
	jne .La2bcb
.La2b19:
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + aDataLeonidaCon_15]
	lea rsi, [rip + aRb]
	vmovups ymmword ptr [rip + teleports_data_45e8768], ymm0
	vmovups ymmword ptr [rip + teleport_box_header_v1003], ymm0
	vmovups ymmword ptr [rip + teleports_block_45e8738], ymm0
	vzeroupper
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .La2b98
	lea rbx, [rbp - 544]
	vxorps xmm0, xmm0, xmm0
	mov esi, 1
	mov edx, 31
	mov rcx, rax
	mov r14, rax
	mov rdi, rbx
	vmovups ymmword ptr [rbp - 544], ymm0
	vzeroupper
	call qword ptr [rip + fread_ptr]
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
	lea rdi, [rip + teleports_data_45e8768]
	mov rsi, rbx
	call sanitize_display_name_a64e0
.La2b98:
	mov eax, dword ptr [rip + teleports_int_45e872c]
	lea ecx, [rax + 4*rax]
	shl ecx, 4
	add ecx, 96
	mov dword ptr [r15], ecx
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .La2c23
	mov edx, ecx
	lea rsi, [rip + teleport_list_box_v1003]
	mov rdi, r12
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .La2c38
.La2bcb:
	vmovss xmm0, dword ptr [rip + teleports_int_aee12c]
	vmovss xmm1, dword ptr [rip + teleports_int_aee20c]
	lea rdx, [rcx + 4*rcx]
	lea rsi, [rip + teleport_list_box_v1003]
	sub rax, rcx
	shl rdx, 4
	lea rdx, [rdx + rsi + 108]
	jmp .La2c0d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La2c00:
	add rdx, 80
	dec rax
	je .La2b19
.La2c0d:
	vmovss xmm2, dword ptr [rdx]
	vucomiss xmm2, xmm0
	jne .La2c19
	jnp .La2c00
.La2c19:
	vmulss xmm2, xmm2, xmm1
	vmovss dword ptr [rdx], xmm2
	jmp .La2c00
.La2c23:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + teleport_list_box_v1003]
	mov rsi, r12
	call write_game_memory_83b50
.La2c38:
	xor ecx, ecx
	test eax, eax
	sete cl
	lea r13d, [rcx + 4*rcx - 5]
.La2c44:
	mov eax, r13d
	add rsp, 504
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La2c59:
	mov byte ptr [rbp - 337], 0
	mov byte ptr [rbp - 369], 0
	sub rsp, 8
	lea rax, [rip + teleport_migrated_path_v1003]
	xor r8d, r8d
	lea rdx, [rbp - 88]
	lea rcx, [rbp - 84]
	lea r9, [rbp - 416]
	xor edi, edi
	xor esi, esi
	push rax
	call load_teleport_folder_a6160
	add rsp, 16
	test eax, eax
	jle .La2e84
	lea rdi, [rip + teleport_migrated_path_v1003]
	lea rsi, [rip + teleport_xml_text_v1003]
	lea rdx, [rbp - 104]
	call read_xml_file_a66d0
	test eax, eax
	jne .La2e8a
	mov rsi, qword ptr [rbp - 104]
	mov qword ptr [rbp - 72], r14
	mov qword ptr [rbp - 80], r15
	mov qword ptr [rbp - 96], rsi
	sub rsp, 8
	lea rax, [rbp - 544]
	lea r14, [rip + teleport_entry_flags_v1003]
	lea r10, [rbp - 144]
	lea rdi, [rip + teleport_xml_text_v1003]
	lea rdx, [rip + teleports_data_4624570]
	lea r8, [rbp - 124]
	lea r9, [rbp - 148]
	mov ecx, 200
	push rax
	push r14
	push r10
	call parse_teleport_xml_a6780
	add rsp, 32
	test eax, eax
	jle .La2f12
	vmovss xmm0, dword ptr [rbp - 416]
	vmovss xmm2, dword ptr [rbp - 412]
	vmovss xmm1, dword ptr [rbp - 408]
	mov rbx, qword ptr [rip + strncmp_ptr]
	mov qword ptr [rbp - 56], r12
	lea r13, [rbp - 400]
	mov r12d, eax
	lea r14, [rip + teleports_byte_46245a0]
	xor r15d, r15d
	mov dword ptr [rbp - 108], eax
	vmovss dword ptr [rbp - 120], xmm0
	vmovss dword ptr [rbp - 116], xmm2
	vmovss dword ptr [rbp - 112], xmm1
	jmp .La2d80
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La2d70:
	inc r15
	add r14, 80
	cmp r12, r15
	je .La2efc
.La2d80:
	lea rdi, [r14 - 32]
	mov edx, 32
	mov rsi, r13
	call rbx
	test eax, eax
	jne .La2d70
	mov edx, 32
	mov rdi, r14
	lea rsi, [rbp - 368]
	call rbx
	test eax, eax
	jne .La2d70
	vmovss xmm0, dword ptr [r14 - 48]
	vucomiss xmm0, dword ptr [rbp - 120]
	jne .La2d70
	jp .La2d70
	vmovss xmm0, dword ptr [r14 - 44]
	vucomiss xmm0, dword ptr [rbp - 116]
	jne .La2d70
	jp .La2d70
	vmovss xmm0, dword ptr [r14 - 40]
	vucomiss xmm0, dword ptr [rbp - 112]
	jne .La2d70
	jp .La2d70
	mov r12, qword ptr [rbp - 56]
	mov ebx, dword ptr [rbp - 44]
	mov eax, dword ptr [rbp - 108]
	lea r14, [rip + teleport_entry_flags_v1003]
	jmp .La2f15
.La2dea:
	vmulss xmm0, xmm0, dword ptr [rip + teleports_int_aede54]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm0
	vmovss dword ptr [rbp - 404], xmm0
	jbe .La2e14
	vaddss xmm0, xmm0, dword ptr [rip + int_aedf60]
.La2e0c:
	vmovss dword ptr [rbp - 404], xmm0
.La2e14:
	lea rsi, [rip + teleport_migrated_path_v1003]
	lea rdi, [rbp - 416]
	call save_teleport_location_a5d00
	mov r13d, eax
	test eax, eax
	jne .La2eb6
	lea rdi, [rip + aHelperSavedLoc_0]
	lea rsi, [rip + teleport_migrated_path_v1003]
	xor eax, eax
	call log_printf_7eef0
	movabs rax, 31093567915781749
	cmp qword ptr [rbp - 368], rax
	je .La2844
	lea rbx, [rbp - 368]
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	lea rdi, [rip + aDataLeonidaCon_15]
	mov rsi, rbx
	mov edx, eax
	call write_file_atomically_93410
	jmp .La2844
.La2e84:
	je .La3003
.La2e8a:
	mov r13d, eax
	cmp r13d, -3
	je .La3003
.La2e97:
	test r13d, r13d
	jne .La2eb6
.La2e9c:
	lea rdi, [rip + aHelperSavedLoc_1]
	lea rsi, [rip + teleport_migrated_path_v1003]
	xor eax, eax
	call log_printf_7eef0
	jmp .La2844
.La2eb6:
	test r13d, r13d
	je .La2844
	cmp r13d, -3
	je .La2c44
	cmp r13d, -33
	jne .La2edb
	lea rdi, [rip + aHelperDataLeon_7]
	call log_line_7ede0
.La2edb:
	mov edx, r13d
	lea rdi, [rip + aHelperDataLeon_8]
	lea rcx, [rip + teleport_migrated_path_v1003]
	mov esi, ebx
	xor eax, eax
	neg edx
	call log_printf_7eef0
	jmp .La2c44
.La2efc:
	mov r12, qword ptr [rbp - 56]
	mov ebx, dword ptr [rbp - 44]
	mov r15, qword ptr [rbp - 80]
	mov r13d, 4294967293
	jmp .La2ff5
.La2f12:
	xor r15d, r15d
.La2f15:
	mov r13d, 4294967293
	cmp r15d, eax
	je .La2ff1
	mov eax, r15d
	mov cl, 1
	shl rax, 4
	mov rdx, qword ptr [rax + r14]
	mov r15, qword ptr [rax + r14 + 8]
	test rdx, rdx
	je .La2f68
	mov r8, qword ptr [rbp - 96]
	mov rax, rdx
	lea r9, [rip + teleport_xml_text_v1003]
	jmp .La2f50
.La2f4b:
	dec rax
	je .La2f64
.La2f50:
	movzx esi, byte ptr [rax + r9 - 1]
	cmp esi, 32
	je .La2f4b
	cmp esi, 9
	je .La2f4b
	xor ecx, ecx
	jmp .La2f75
.La2f64:
	xor eax, eax
	jmp .La2f75
.La2f68:
	mov r8, qword ptr [rbp - 96]
	xor eax, eax
	lea r9, [rip + teleport_xml_text_v1003]
.La2f75:
	cmp r15, r8
	jae .La2fa7
	movabs rsi, 4294976000
	mov r10, r15
.La2f87:
	movzx edi, byte ptr [r10 + r9]
	cmp rdi, 32
	ja .La2fae
	bt rsi, rdi
	jae .La2fae
	inc r10
	cmp r8, r10
	jne .La2f87
	xor esi, esi
	mov r10, r8
	jmp .La2fb1
.La2fa7:
	xor esi, esi
	mov r10, r15
	jmp .La2fb1
.La2fae:
	mov sil, 1
.La2fb1:
	test cl, cl
	jne .La2fbd
	cmp byte ptr [rax + r9 - 1], 10
	jne .La2fd9
.La2fbd:
	test sil, sil
	je .La2fc9
	cmp byte ptr [r10 + r9], 10
	jne .La2fd9
.La2fc9:
	inc r10
	test sil, sil
	mov rdx, rax
	cmove r10, r8
	mov r15, r10
.La2fd9:
	mov r14, rdx
	mov r13d, 4294967269
	sub r14, r15
	add r14, r8
	cmp r14, 65538
	jb .La301a
.La2ff1:
	mov r15, qword ptr [rbp - 80]
.La2ff5:
	mov r14, qword ptr [rbp - 72]
	cmp r13d, -3
	jne .La2e97
.La3003:
	lea rdi, [rip + aHelperDataLeon_9]
	call log_line_7ede0
	mov r13d, 4294967293
	jmp .La2c44
.La301a:
	mov rbx, qword ptr [rip + memcpy_ptr]
	lea r13, [rip + teleport_xml_text_v1003]
	lea rdi, [rip + teleport_xml_rewrite_v1003]
	mov qword ptr [rbp - 56], r12
	mov r12, rdx
	mov rsi, r13
	call rbx
	mov rdx, qword ptr [rbp - 96]
	lea rax, [rip + teleport_xml_rewrite_v1003]
	add r13, r15
	add r12, rax
	mov rsi, r13
	mov rdi, r12
	sub rdx, r15
	call rbx
	sub rsp, 8
	lea rax, [rbp - 136]
	lea r10, [rbp - 140]
	lea r8, [rbp - 88]
	lea r9, [rbp - 84]
	lea rdi, [rip + teleport_xml_rewrite_v1003]
	mov rsi, r14
	xor edx, edx
	xor ecx, ecx
	push rax
	push 0
	push r10
	call parse_teleport_xml_a6780
	add rsp, 32
	mov eax, dword ptr [rbp - 84]
	or eax, dword ptr [rbp - 88]
	je .La30bf
	lea rdi, [rip + teleport_migrated_path_v1003]
	lea rsi, [rip + teleport_xml_rewrite_v1003]
	mov edx, r14d
	call write_file_atomically_93410
	mov r12, qword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 80]
	mov r14, qword ptr [rbp - 72]
	mov ebx, dword ptr [rbp - 44]
	jmp .La2e8a
.La30bf:
	lea rdi, [rip + teleport_migrated_path_v1003]
	call qword ptr [rip + remove_ptr]
	mov r12, qword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 80]
	mov ebx, dword ptr [rbp - 44]
	test eax, eax
	je .La30ec
	call qword ptr [rip + __error_ptr]
	xor r13d, r13d
	sub r13d, dword ptr [rax]
	jmp .La2ff5
.La30ec:
	mov r14, qword ptr [rbp - 72]
	jmp .La2e9c
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size handle_teleport_request_a25d0, . - handle_teleport_request_a25d0
.endif

// Writes one saved location as a new XML file.
.ifndef FROM_C_save_teleport_location_a5d00
	.section .text.save_teleport_location_a5d00,"ax",@progbits
	.globl save_teleport_location_a5d00
	.type save_teleport_location_a5d00,@function
save_teleport_location_a5d00:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1224
	vmovss xmm0, dword ptr [rdi]
	vbroadcastss xmm2, dword ptr [rip + int_aee1b8]
	mov eax, 4294967263
	mov qword ptr [rbp - 56], rsi
	vandps xmm1, xmm0, xmm2
	vmovss xmm0, dword ptr [rip + int_aee1bc]
	vucomiss xmm0, xmm1
	jb .La60bc
	vmovss xmm1, dword ptr [rdi + 4]
	vandps xmm1, xmm1, xmm2
	vucomiss xmm0, xmm1
	jb .La60bc
	vmovss xmm0, dword ptr [rdi + 8]
	vucomiss xmm0, dword ptr [rip + int_aedadc]
	jb .La60bc
	vmovss xmm1, dword ptr [rip + int_aedfc8]
	vucomiss xmm1, xmm0
	jb .La60bc
	vmovups ymm0, ymmword ptr [rdi + 16]
	lea rbx, [rbp - 96]
	lea r15, [rdi + 16]
	mov r12, rdi
	vmovaps xmmword ptr [rbp - 128], xmm2
	mov rdi, r15
	mov rsi, rbx
	vmovups ymmword ptr [rbp - 96], ymm0
	mov byte ptr [rbp - 65], 0
	vzeroupper
	call sanitize_display_name_a64e0
	vmovups ymm0, ymmword ptr [r12 + 48]
	lea r14, [r12 + 48]
	mov rsi, rbx
	mov rdi, r14
	vmovups ymmword ptr [rbp - 96], ymm0
	mov byte ptr [rbp - 65], 0
	vzeroupper
	call sanitize_display_name_a64e0
	cmp byte ptr [r12 + 48], 0
	mov qword ptr [rbp - 104], r12
	jne .La5de0
	movabs rax, 31093567915781749
	mov qword ptr [r14], rax
.La5de0:
	cmp byte ptr [r15], 0
	jne .La5e1a
	mov rax, qword ptr [rbp - 56]
	lea rdi, [rip + teleports_data_46006d0]
	lea rdx, [rbp - 112]
	lea rcx, [rbp - 108]
	mov esi, 200
	xor r8d, r8d
	xor r9d, r9d
	mov qword ptr [rsp], rax
	call load_teleport_folder_a6160
	cmp byte ptr [r15], 0
	mov dword ptr [rbp - 44], eax
	je .La60ce
.La5e1a:
	lea rbx, [rbp - 224]
	lea rdx, [rip + aLocation]
	mov rsi, r15
	mov rdi, rbx
	call make_safe_file_name_a7700
	lea r12, [rbp - 176]
	lea rdx, [rip + aUnknown]
	mov rsi, r14
	mov rdi, r12
	call make_safe_file_name_a7700
	mov r13, qword ptr [rbp - 56]
	lea rdx, [rip + aSSBySXml]
	lea rcx, [rip + aDataLeonidaXml_0]
	mov esi, 256
	mov r8, rbx
	mov r9, r12
	xor eax, eax
	mov dword ptr [rsp], 1
	mov rdi, r13
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rbp - 344]
	mov rdi, r13
	call qword ptr [rip + stat_ptr]
	test eax, eax
	je .La5e9a
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	je .La5f08
.La5e9a:
	mov rbx, qword ptr [rip + stat_ptr]
	mov r12, qword ptr [rbp - 56]
	mov r13d, 2
	jmp .La5ebd
	nop dword ptr [rax]
.La5eb0:
	inc r13d
	cmp r13d, 100
	je .La60b7
.La5ebd:
	mov esi, 256
	mov rdi, r12
	lea rdx, [rip + aSSBySDXml]
	lea rcx, [rip + aDataLeonidaXml_0]
	lea r8, [rbp - 224]
	lea r9, [rbp - 176]
	xor eax, eax
	mov dword ptr [rsp], r13d
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r12
	lea rsi, [rbp - 344]
	call rbx
	test eax, eax
	je .La5eb0
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	jne .La5eb0
.La5f08:
	lea rsi, [rip + aXmlVersion10En]
	lea rdi, [rbp - 1248]
	call qword ptr [rip + stpcpy_ptr]
	mov rbx, qword ptr [rip + stpcpy_ptr]
	lea r13, [rip + jpt_A5F59]
	lea r12, [rip + aGt]
	jmp .La5f42
	mov rdi, rax
	lea rsi, [rip + aQuot]
.La5f3d:
	call rbx
	inc r15
.La5f42:
	movzx ecx, byte ptr [r15]
	movzx ecx, cl
	lea edx, [rcx - 34]
	cmp edx, 28
	ja .La5f7b
	movsxd rdx, dword ptr [r13 + 4*rdx]
	add rdx, r13
	jmp rdx
	mov rdi, rax
	lea rsi, [rip + aAmp]
	jmp .La5f3d
	mov rdi, rax
	lea rsi, [rip + aLt]
	jmp .La5f3d
	mov rdi, rax
	mov rsi, r12
	jmp .La5f3d
.La5f7b:
	test ecx, ecx
	je .La5f94
	cmp cl, 33
	mov edx, 32
	cmovb ecx, edx
	inc r15
	mov byte ptr [rax], cl
	inc rax
	jmp .La5f42
.La5f94:
	lea rsi, [rip + aAuthor]
	mov rdi, rax
	call qword ptr [rip + stpcpy_ptr]
	lea r12, [rip + jpt_A5FE0]
	lea r15, [rip + aLt]
	lea r13, [rip + aGt]
	jmp .La5fca
	mov rdi, rax
	lea rsi, [rip + aQuot]
.La5fc5:
	call rbx
	inc r14
.La5fca:
	movzx ecx, byte ptr [r14]
	movzx ecx, cl
	lea edx, [rcx - 34]
	cmp edx, 28
	ja .La5ffe
	movsxd rdx, dword ptr [r12 + 4*rdx]
	add rdx, r12
	jmp rdx
	mov rdi, rax
	lea rsi, [rip + aAmp]
	jmp .La5fc5
	mov rdi, rax
	mov rsi, r15
	jmp .La5fc5
	mov rdi, rax
	mov rsi, r13
	jmp .La5fc5
.La5ffe:
	test ecx, ecx
	je .La6017
	cmp cl, 33
	mov edx, 32
	cmovb ecx, edx
	inc r14
	mov byte ptr [rax], cl
	inc rax
	jmp .La5fca
.La6017:
	mov r14, qword ptr [rbp - 104]
	lea rdx, [rip + aX2fY2fZ2f]
	mov esi, 96
	mov rdi, rax
	mov r15, rax
	mov al, 3
	vmovss xmm0, dword ptr [r14]
	vmovss xmm1, dword ptr [r14 + 4]
	vmovss xmm2, dword ptr [r14 + 8]
	vcvtss2sd xmm0, xmm0, xmm0
	vcvtss2sd xmm1, xmm1, xmm1
	vcvtss2sd xmm2, xmm2, xmm2
	call qword ptr [rip + snprintf_ptr]
	vmovss xmm0, dword ptr [r14 + 12]
	vmovss xmm2, dword ptr [rip + int_aedf60]
	movsxd rbx, eax
	vandps xmm1, xmm0, xmmword ptr [rbp - 128]
	add rbx, r15
	vucomiss xmm2, xmm1
	jb .La6091
	vcvtss2sd xmm0, xmm0, xmm0
	lea rdx, [rip + aHeading1f]
	mov esi, 32
	mov rdi, rbx
	mov al, 1
	call qword ptr [rip + snprintf_ptr]
	cdqe
	add rbx, rax
.La6091:
	lea rsi, [rip + aTeleports]
	mov rdi, rbx
	call qword ptr [rip + stpcpy_ptr]
	mov rdi, qword ptr [rbp - 56]
	lea rsi, [rbp - 1248]
	sub eax, esi
	mov edx, eax
	call write_file_atomically_93410
	jmp .La60bc
.La60b7:
	mov eax, 4294967279
.La60bc:
	add rsp, 1224
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La60ce:
	movsxd r12, dword ptr [rbp - 44]
	mov ebx, 1
	jmp .La60f9
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.La60e0:
	mov rdi, r15
	lea rsi, [rbp - 96]
	call qword ptr [rip + strcpy_ptr]
.La60ed:
	inc ebx
	cmp byte ptr [r15], 0
	jne .La5e1a
.La60f9:
	mov esi, 32
	lea rdi, [rbp - 96]
	lea rdx, [rip + aLocationD]
	mov ecx, ebx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cmp dword ptr [rbp - 44], 0
	jle .La60e0
	mov dword ptr [rbp - 60], ebx
	mov r13d, 1
	lea rbx, [rip + teleports_byte_46006e0]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.La6130:
	mov rdi, rbx
	lea rsi, [rbp - 96]
	call qword ptr [rip + strcmp_ptr]
	cmp r13, r12
	jge .La614d
	add rbx, 80
	inc r13
	test eax, eax
	jne .La6130
.La614d:
	mov ebx, dword ptr [rbp - 60]
	test eax, eax
	jne .La60e0
	jmp .La60ed
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size save_teleport_location_a5d00, . - save_teleport_location_a5d00
.endif

// Reads every XML file in the teleports folder and sorts the locations.
.ifndef FROM_C_load_teleport_folder_a6160
	.section .text.load_teleport_folder_a6160,"ax",@progbits
	.globl load_teleport_folder_a6160
	.type load_teleport_folder_a6160,@function
load_teleport_folder_a6160:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov rbx, rdi
	lea rdi, [rip + aDataLeonidaXml_0]
	mov qword ptr [rbp - 48], r9
	mov r14, r8
	mov r15, rcx
	mov r12, rdx
	mov dword ptr [rbp - 68], esi
	call qword ptr [rip + opendir_ptr]
	mov dword ptr [r15], 0
	mov qword ptr [rbp - 96], r15
	mov qword ptr [rbp - 104], r12
	mov dword ptr [r12], 0
	test r14, r14
	je .La61b1
	mov byte ptr [r14], 0
.La61b1:
	test rax, rax
	je .La64b7
	mov rdi, rax
	mov qword ptr [rbp - 88], r14
	mov qword ptr [rbp - 64], rax
	call qword ptr [rip + readdir_ptr]
	mov r12d, 0
	test rax, rax
	je .La6484
	mov rdx, qword ptr [rbp - 48]
	mov r13, rax
	xor r12d, r12d
	xor r14d, r14d
	lea rcx, [rdx + 16]
	lea rax, [rdx + 48]
	mov qword ptr [rbp - 120], rcx
	mov qword ptr [rbp - 112], rax
	jmp .La622c
.La61f9:
	mov rax, qword ptr [rbp - 104]
	mov ecx, dword ptr [rbp - 52]
	add dword ptr [rax], ecx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La6210:
	mov rdi, qword ptr [rbp - 64]
	inc r14d
	vzeroupper
	call qword ptr [rip + readdir_ptr]
	mov r13, rax
	test rax, rax
	je .La6484
.La622c:
	cmp r14d, 2000
	je .La6484
	lea r15, [r13 + 8]
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	cmp byte ptr [r13 + 8], 46
	lea rdx, [rax - 201]
	sete cl
	cmp rdx, -196
	setb dl
	or dl, cl
	jne .La6210
	lea rdi, [r15 + rax - 4]
	lea rsi, [rip + aXml]
	.byte 0x67,0xe8,0x8b,0xd7,0xfc,0xff
	test eax, eax
	jne .La6210
	mov r13, qword ptr [rbp + 16]
	mov esi, 256
	lea rdx, [rip + aSS]
	lea rcx, [rip + aDataLeonidaXml_0]
	mov r8, r15
	xor eax, eax
	mov dword ptr [rbp - 56], 0
	mov rdi, r13
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r13
	lea rsi, [rip + teleports_data_4629070]
	lea rdx, [rbp - 128]
	call read_xml_file_a66d0
	mov r13d, eax
	mov eax, 0
	mov dword ptr [rbp - 52], 0
	test r13d, r13d
	jne .La6327
	mov rsi, qword ptr [rbp - 128]
	sub rsp, 8
	lea rax, [rbp - 144]
	lea rdi, [rip + teleports_data_4629070]
	lea rdx, [rip + teleports_data_4639080]
	mov ecx, 200
	lea r8, [rbp - 76]
	lea r9, [rbp - 72]
	push rax
	push 0
	lea rax, [rbp - 132]
	push rax
	call parse_teleport_xml_a6780
	add rsp, 32
	mov ecx, dword ptr [rbp - 76]
	mov dword ptr [rbp - 56], eax
	mov eax, dword ptr [rbp - 72]
	test ecx, ecx
	mov dword ptr [rbp - 52], ecx
	sete cl
	test eax, eax
	setne dl
	or dl, cl
	cmp dl, 1
	jne .La638f
.La6327:
	mov r8, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 88]
	mov edx, dword ptr [r8]
	test rdi, rdi
	sete cl
	test edx, edx
	lea esi, [rdx + 1]
	setne dl
	mov dword ptr [r8], esi
	or dl, cl
	jne .La638f
	cmp r13d, -27
	lea rcx, [rip + aNotReadable]
	lea rdx, [rip + aOver64Kb]
	lea r8, [rip + aALocationNotUn]
	mov esi, 300
	cmove rcx, rdx
	test eax, eax
	lea rax, [rip + aNoLocation]
	lea rdx, [rip + aSS_0]
	cmove r8, rax
	test r13d, r13d
	cmovne r8, rcx
	mov rcx, r15
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
.La638f:
	mov eax, dword ptr [rbp - 56]
	test eax, eax
	jle .La61f9
	mov r13d, eax
	lea r15, [rip + teleports_byte_46390b0]
	jmp .La63bd
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La63b0:
	add r15, 80
	dec r13
	je .La61f9
.La63bd:
	cmp qword ptr [rbp - 48], 0
	je .La6400
	mov rsi, qword ptr [rbp - 120]
	lea rdi, [r15 - 32]
	mov edx, 32
	vzeroupper
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	jne .La6400
	mov rsi, qword ptr [rbp - 112]
	mov edx, 32
	mov rdi, r15
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .La643b
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La6400:
	cmp r12d, dword ptr [rbp - 68]
	jge .La63b0
	vmovups ymm0, ymmword ptr [r15 - 48]
	vmovups ymm1, ymmword ptr [r15 - 16]
	vmovups ymm2, ymmword ptr [r15]
	movsxd rax, r12d
	inc r12d
	lea rax, [rax + 4*rax]
	shl rax, 4
	vmovups ymmword ptr [rbx + rax + 48], ymm2
	vmovups ymmword ptr [rbx + rax + 32], ymm1
	vmovups ymmword ptr [rbx + rax], ymm0
	jmp .La63b0
.La643b:
	mov rax, qword ptr [rbp - 48]
	vmovss xmm0, dword ptr [r15 - 48]
	vucomiss xmm0, dword ptr [rax]
	jne .La6400
	jp .La6400
	mov rax, qword ptr [rbp - 48]
	vmovss xmm0, dword ptr [r15 - 44]
	vucomiss xmm0, dword ptr [rax + 4]
	jne .La6400
	jp .La6400
	mov rax, qword ptr [rbp - 48]
	vmovss xmm0, dword ptr [r15 - 40]
	vucomiss xmm0, dword ptr [rax + 8]
	jne .La6400
	jp .La6400
	mov rdi, qword ptr [rbp - 64]
	call qword ptr [rip + closedir_ptr]
	mov eax, 1
	jmp .La64c3
.La6484:
	mov rdi, qword ptr [rbp - 64]
	call qword ptr [rip + closedir_ptr]
	cmp qword ptr [rbp - 48], 0
	mov eax, 0
	jne .La64c3
	movsxd rsi, r12d
	lea rcx, [rip + compare_teleport_entries_a7880]
	mov edx, 80
	mov rdi, rbx
	call qword ptr [rip + qsort_ptr]
	mov eax, r12d
	jmp .La64c3
.La64b7:
	call qword ptr [rip + __error_ptr]
	xor ecx, ecx
	sub ecx, dword ptr [rax]
	mov eax, ecx
.La64c3:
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
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size load_teleport_folder_a6160, . - load_teleport_folder_a6160
.endif

// Parses Location entries from a teleport XML text.
.ifndef FROM_C_parse_teleport_xml_a6780
	.section .text.parse_teleport_xml_a6780,"ax",@progbits
	.globl parse_teleport_xml_a6780
	.type parse_teleport_xml_a6780,@function
parse_teleport_xml_a6780:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 576
	mov rax, qword ptr [rbp + 16]
	mov r14, qword ptr [rbp + 32]
	mov dword ptr [rax], 0
	mov dword ptr [r9], 0
	mov dword ptr [r8], 0
	mov qword ptr [r14], rsi
	test rsi, rsi
	je .La73a9
	vbroadcastss xmm0, dword ptr [rip + int_aee1b8]
	vpbroadcastd xmm10, dword ptr [rip + int_aedf08]
	vpbroadcastd ymm13, dword ptr [rip + int_aedf08]
	lea rax, [rsi - 4]
	mov r15, rsi
	mov qword ptr [rsp + 160], rdx
	movabs r11, 8028075772393507900
	xor r13d, r13d
	xor edx, edx
	mov dword ptr [rsp + 148], ecx
	mov qword ptr [rsp + 200], rax
	lea rax, [rsi - 1]
	neg r15
	mov qword ptr [rsp + 176], rax
	lea rax, [rdi + 1]
	mov qword ptr [rsp + 168], rax
	lea rax, [rdi - 8]
	mov qword ptr [rsp + 184], rax
	lea rax, [rdi - 4]
	mov qword ptr [rsp + 192], rax
	jmp .La688c
.La683d:
	mov rax, qword ptr [rdi + r13]
	movabs r10, 8030029651832483644
	xor rax, r10
	mov r10d, dword ptr [rdi + r13 + 8]
	xor r10, 1047753842
	or r10, rax
	je .La6f0c
.La6863:
	mov rax, qword ptr [rdi + r13]
	movzx r10d, byte ptr [rdi + r13 + 8]
	xor rax, r11
	xor r10, 110
	or r10, rax
	je .La690a
	nop dword ptr [rax]
.La6880:
	inc r13
.La6883:
	cmp r13, rsi
	jae .La73ab
.La688c:
	mov rax, rsi
	sub rax, r13
	cmp rax, 4
	jb .La6880
	cmp dword ptr [rdi + r13], 757932348
	je .La68b0
	cmp rax, 12
	jae .La683d
	cmp rax, 9
	jae .La6863
	jmp .La6880
.La68b0:
	lea rax, [r13 + 4]
	mov r10, rsi
	cmp rax, rsi
	jae .La6efc
	mov r10, qword ptr [rsp + 200]
	sub r10, r13
	jmp .La68e2
	nop dword ptr [rax]
.La68d0:
	inc rax
	mov r11, r15
	dec r10
	add r11, rax
	je .La6eef
.La68e2:
	cmp r10, 3
	jb .La68d0
	movzx r11d, word ptr [rdi + rax]
	movzx ebx, byte ptr [rdi + rax + 2]
	xor r11d, 11565
	xor ebx, 62
	or bx, r11w
	jne .La68d0
	mov r10, rax
	jmp .La6ef2
.La690a:
	lea r12, [r13 + 9]
	cmp r12, rsi
	jae .La6880
	movzx eax, byte ptr [rdi + r12]
	lea r10d, [rax - 64]
	cmp r10b, -63
	jb .La6880
	mov r10d, 1
	movabs rcx, 4611826760210720257
	shlx rax, r10, rax
	and rax, rcx
	je .La6880
	lea rbx, [rip + byte_a816a4]
	mov qword ptr [rsp + 32], rdi
	mov qword ptr [rsp + 24], rsi
	lea rdi, [rsp + 224]
	vmovaps xmmword ptr [rsp + 80], xmm0
	mov dword ptr [rsp + 220], 1315859240
	mov qword ptr [rsp + 16], r9
	mov qword ptr [rsp + 8], r8
	vmovdqa xmmword ptr [rsp + 48], xmm10
	vmovdqa ymmword ptr [rsp + 96], ymm13
	mov dword ptr [rsp + 4], edx
	mov rsi, rbx
	vzeroupper
	call sanitize_display_name_a64e0
	lea rdi, [rsp + 256]
	mov rsi, rbx
	call sanitize_display_name_a64e0
	vmovdqa ymm13, ymmword ptr [rsp + 96]
	vmovdqa xmm12, xmmword ptr [rip + teleports_block_ab7b10]
	vmovq xmm11, qword ptr [rip + teleports_long_ab7690]
	vmovdqa xmm10, xmmword ptr [rsp + 48]
	vmovdqa xmm9, xmmword ptr [rip + teleports_block_ab9570]
	vmovdqa xmm8, xmmword ptr [rip + teleports_block_ab5b40]
	vmovss xmm1, dword ptr [rip + int_aee1bc]
	mov edx, dword ptr [rsp + 4]
	mov rdi, qword ptr [rsp + 32]
	mov rsi, qword ptr [rsp + 24]
	mov r8, qword ptr [rsp + 8]
	mov r9, qword ptr [rsp + 16]
	mov dword ptr [rsp + 44], 0
.La69fb:
	mov rax, -11
	mov r10, rsi
	lea r11, [rdi + r12]
	mov rcx, r12
	sub rax, r12
	sub r10, r12
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La6a20:
	movzx ebx, byte ptr [rdi + rcx]
	lea r14d, [rbx - 64]
	cmp r14b, -63
	jb .La6a5e
	mov r14d, 1
	movabs r12, 4294977025
	shlx r14, r14, rbx
	and r14, r12
	je .La6a5e
	inc rcx
	dec rax
	dec r10
	inc r11
	cmp rcx, rsi
	jb .La6a20
	jmp .La6fd1
.La6a5e:
	mov r14, rsi
	sub r14, rcx
	cmp r14, 2
	jb .La6a76
	cmp word ptr [rdi + rcx], 15919
	je .La71fd
.La6a76:
	mov r14, qword ptr [rip + isalnum_ptr]
	mov qword ptr [rsp + 64], rcx
	cmp bl, 62
	je .La6f23
	mov rbx, rcx
	cmp rsi, rcx
	ja .La6b04
	cmp rbx, rsi
	jae .La6f73
.La6a9c:
	vmovdqa xmm8, xmmword ptr [rip + teleports_block_ab5b40]
	vmovdqa xmm9, xmmword ptr [rip + teleports_block_ab9570]
	vmovdqa xmm10, xmmword ptr [rsp + 48]
	vmovq xmm11, qword ptr [rip + teleports_long_ab7690]
	vmovdqa xmm12, xmmword ptr [rip + teleports_block_ab7b10]
	vmovdqa ymm13, ymmword ptr [rsp + 96]
	mov rcx, rbx
	sub rcx, qword ptr [rsp + 64]
	mov r9, qword ptr [rsp + 16]
	mov r8, qword ptr [rsp + 8]
	mov edx, dword ptr [rsp + 4]
	lea rax, [rbx + 2]
	lea r12, [rbx + 3]
	xor r10d, r10d
	mov r11, rbx
	jmp .La6b5d
.La6aee:
	mov rsi, qword ptr [rsp + 24]
	mov rdi, qword ptr [rsp + 32]
	inc rbx
	cmp rbx, rsi
	jae .La6f73
.La6b04:
	movzx r12d, byte ptr [rdi + rbx]
	mov edi, r12d
	vzeroupper
	call r14
	test eax, eax
	jne .La6aee
	add r12d, -45
	cmp r12d, 50
	ja .La6b30
	movabs rax, 1125899906850817
	bt rax, r12
	jb .La6aee
.La6b30:
	mov rsi, qword ptr [rsp + 24]
	mov rdi, qword ptr [rsp + 32]
	cmp rbx, rsi
	jb .La6a9c
	jmp .La6f73
.La6b48:
	inc r11
	inc rax
	inc r12
	inc r10
	cmp rsi, r11
	je .La6f5f
.La6b5d:
	movzx r14d, byte ptr [rdi + r11]
	cmp r14d, 32
	je .La6b48
	cmp r14d, 9
	je .La6b48
	cmp rbx, qword ptr [rsp + 64]
	je .La6f64
	mov qword ptr [rsp + 152], rcx
	cmp r14b, 61
	jne .La6f64
	inc r11
	cmp r11, rsi
	jae .La6fbd
.La6b97:
	movzx ecx, byte ptr [rdi + rax - 1]
	lea r14d, [rcx - 9]
	cmp r14d, 30
	ja .La71c0
	lea r11, [rip + jpt_A6BB8]
	movsxd r14, dword ptr [r11 + 4*r14]
	add r14, r11
	jmp r14
	inc r12
	inc r10
	cmp rax, rsi
	lea rax, [rax + 1]
	jb .La6b97
	jmp .La6fbd
	cmp rax, rsi
	jae .La6fcd
	add rax, rdi
	xor r10d, r10d
.La6bde:
	cmp byte ptr [rax + r10], cl
	je .La6bf6
	inc r10
	cmp r12, rsi
	lea r12, [r12 + 1]
	jb .La6bde
	jmp .La6fcd
.La6bf6:
	mov rdi, rax
	mov rsi, r10
	lea rdx, [rsp + 288]
	vzeroupper
	call xml_decode_entities_a73c0
	mov rdx, qword ptr [rsp + 152]
	dec rdx
	cmp rdx, 6
	ja .La6e95
	lea rcx, [rip + jpt_A6C34]
	mov rdi, qword ptr [rsp + 32]
	movsxd rax, dword ptr [rcx + 4*rdx]
	add rax, rcx
	jmp rax
	mov rax, qword ptr [rsp + 64]
	movzx eax, byte ptr [rdi + rax]
	cmp eax, 122
	je .La6e2b
	cmp eax, 121
	je .La6dbe
	cmp eax, 120
	jne .La6e95
	lea rdi, [rsp + 288]
	lea rsi, [rsp + 72]
	call qword ptr [rip + strtof_ptr]
	mov rcx, qword ptr [rsp + 72]
	dec rcx
.La6c75:
	movzx edx, byte ptr [rcx + 1]
	inc rcx
	cmp dl, 32
	je .La6c75
	mov eax, 8
	lea rsi, [rsp + 288]
	cmp rcx, rsi
	je .La6e8a
	test dl, dl
	jne .La6e8a
	vandps xmm1, xmm0, xmmword ptr [rsp + 80]
	vmovss xmm2, dword ptr [rip + int_aee0f8]
	vucomiss xmm2, xmm1
	jb .La6e8a
	mov eax, 1
	vmovss dword ptr [rsp + 208], xmm0
	jmp .La6e8a
	mov rdx, qword ptr [rsp + 64]
	mov ecx, 1752462689
	mov eax, dword ptr [rdi + rdx]
	movzx edx, word ptr [rdi + rdx + 4]
	xor eax, ecx
	xor edx, 29295
	or edx, eax
	jne .La6e95
	lea rdi, [rsp + 256]
	jmp .La6d10
	mov rax, qword ptr [rsp + 64]
	cmp dword ptr [rdi + rax], 1701667182
	jne .La6e95
	lea rdi, [rsp + 224]
.La6d10:
	lea rsi, [rsp + 288]
	call sanitize_display_name_a64e0
	jmp .La6e95
	mov rdx, qword ptr [rsp + 64]
	mov ecx, 1684104552
	mov eax, dword ptr [rdi + rdx]
	mov esi, dword ptr [rdi + rdx + 3]
	mov edx, 1735289188
	xor eax, ecx
	xor esi, edx
	or esi, eax
	jne .La6e95
	lea rdi, [rsp + 288]
	lea rsi, [rsp + 72]
	call qword ptr [rip + strtof_ptr]
	mov rax, qword ptr [rsp + 72]
	dec rax
.La6d5f:
	movzx ecx, byte ptr [rax + 1]
	inc rax
	cmp cl, 32
	je .La6d5f
	lea rdx, [rsp + 288]
	cmp rax, rdx
	je .La6e90
	test cl, cl
	jne .La6e90
	vandps xmm1, xmm0, xmmword ptr [rsp + 80]
	vmovss xmm2, dword ptr [rip + int_aee0f8]
	vucomiss xmm2, xmm1
	jb .La6e90
	vmovss dword ptr [rsp + 220], xmm0
	jmp .La6e95
	mov r9, qword ptr [rsp + 16]
	mov r8, qword ptr [rsp + 8]
	mov rsi, qword ptr [rsp + 24]
	jmp .La6ea9
.La6dbe:
	lea rdi, [rsp + 288]
	lea rsi, [rsp + 72]
	call qword ptr [rip + strtof_ptr]
	mov rcx, qword ptr [rsp + 72]
	dec rcx
.La6dd9:
	movzx edx, byte ptr [rcx + 1]
	inc rcx
	cmp dl, 32
	je .La6dd9
	mov eax, 8
	lea rsi, [rsp + 288]
	cmp rcx, rsi
	je .La6e8a
	test dl, dl
	jne .La6e8a
	vandps xmm1, xmm0, xmmword ptr [rsp + 80]
	vmovss xmm2, dword ptr [rip + int_aee0f8]
	vucomiss xmm2, xmm1
	jb .La6e8a
	mov eax, 2
	vmovss dword ptr [rsp + 212], xmm0
	or dword ptr [rsp + 44], eax
	jmp .La6e95
.La6e2b:
	lea rdi, [rsp + 288]
	lea rsi, [rsp + 72]
	call qword ptr [rip + strtof_ptr]
	mov rcx, qword ptr [rsp + 72]
	dec rcx
.La6e46:
	movzx edx, byte ptr [rcx + 1]
	inc rcx
	cmp dl, 32
	je .La6e46
	mov eax, 8
	lea rsi, [rsp + 288]
	cmp rcx, rsi
	je .La6e8a
	test dl, dl
	jne .La6e8a
	vandps xmm1, xmm0, xmmword ptr [rsp + 80]
	vmovss xmm2, dword ptr [rip + int_aee0f8]
	vucomiss xmm2, xmm1
	jb .La6e8a
	mov eax, 4
	vmovss dword ptr [rsp + 216], xmm0
.La6e8a:
	or dword ptr [rsp + 44], eax
	jmp .La6e95
.La6e90:
	or dword ptr [rsp + 44], 8
.La6e95:
	mov r9, qword ptr [rsp + 16]
	mov r8, qword ptr [rsp + 8]
	mov rsi, qword ptr [rsp + 24]
	mov rdi, qword ptr [rsp + 32]
.La6ea9:
	vmovss xmm1, dword ptr [rip + int_aee1bc]
	vmovdqa xmm8, xmmword ptr [rip + teleports_block_ab5b40]
	vmovdqa xmm9, xmmword ptr [rip + teleports_block_ab9570]
	vmovdqa xmm10, xmmword ptr [rsp + 48]
	vmovq xmm11, qword ptr [rip + teleports_long_ab7690]
	vmovdqa xmm12, xmmword ptr [rip + teleports_block_ab7b10]
	vmovdqa ymm13, ymmword ptr [rsp + 96]
	mov edx, dword ptr [rsp + 4]
	cmp r12, rsi
	jb .La69fb
	jmp .La6fd1
.La6eef:
	mov r10, rsi
.La6ef2:
	movabs r11, 8028075772393507900
.La6efc:
	lea r13, [r10 + 3]
	cmp r10, rsi
	cmovae r13, rsi
	jmp .La6883
.La6f0c:
	mov qword ptr [r14], r13
	jmp .La6863
.La6f14:
	dec rax
	inc r11
	dec r10
	je .La71f5
.La6f23:
	cmp r10, 11
	jb .La6f14
	mov rbx, qword ptr [r11]
	movabs r14, 7598805550977789756
	mov rcx, qword ptr [rsp + 64]
	movabs r12, 4498655576504492911
	xor rbx, r14
	mov r14, qword ptr [r11 + 3]
	xor r14, r12
	or r14, rbx
	jne .La6f14
	neg rax
	mov rcx, rax
	jmp .La7201
.La6f5f:
	mov r11, rsi
	jmp .La6fb0
.La6f64:
	cmp byte ptr [rdi + r11], 62
	je .La6f76
	inc r11
	cmp rsi, r11
	jne .La6f64
.La6f73:
	mov r11, rsi
.La6f76:
	vmovdqa xmm8, xmmword ptr [rip + teleports_block_ab5b40]
	vmovdqa xmm9, xmmword ptr [rip + teleports_block_ab9570]
	vmovdqa xmm10, xmmword ptr [rsp + 48]
	vmovq xmm11, qword ptr [rip + teleports_long_ab7690]
	vmovdqa xmm12, xmmword ptr [rip + teleports_block_ab7b10]
	vmovdqa ymm13, ymmword ptr [rsp + 96]
	mov r9, qword ptr [rsp + 16]
	mov r8, qword ptr [rsp + 8]
	mov edx, dword ptr [rsp + 4]
.La6fb0:
	lea rcx, [r11 + 1]
	cmp r11, rsi
.La6fb7:
	cmovae rcx, rsi
	jmp .La6fd4
.La6fbd:
	mov edx, dword ptr [rsp + 4]
.La6fc1:
	mov rax, rsi
.La6fc4:
	lea rcx, [rax + 1]
	cmp rax, rsi
	jmp .La6fb7
.La6fcd:
	mov edx, dword ptr [rsp + 4]
.La6fd1:
	mov rcx, rsi
.La6fd4:
	movabs r11, 8028075772393507900
.La6fde:
	vmovdqa xmm0, xmmword ptr [rsp + 80]
	mov eax, dword ptr [r9]
	mov r14, qword ptr [rbp + 32]
	lea r10d, [rax + 1]
	mov dword ptr [r9], r10d
	test eax, eax
	jne .La71b1
	mov r10d, 1
	test r13, r13
	je .La71a0
	mov r11, r13
	cmp r13, 4
	jb .La718d
	cmp r13, 32
	jae .La7028
	mov qword ptr [rsp + 64], rcx
	xor eax, eax
	jmp .La711e
.La7028:
	vmovd xmm1, dword ptr [rip + int_aedf08]
	mov r10, qword ptr [rsp + 184]
	mov rax, r13
	vpxor xmm0, xmm0, xmm0
	xor ebx, ebx
	vxorps xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	and rax, -32
	mov r11, rax
	neg r11
	add r10, r13
.La7056:
	vmovq xmm4, qword ptr [r10 + rbx]
	vmovq xmm5, qword ptr [r10 + rbx - 8]
	vmovq xmm6, qword ptr [r10 + rbx - 16]
	vmovq xmm7, qword ptr [r10 + rbx - 24]
	add rbx, -32
	vpshufb xmm4, xmm4, xmm11
	vpshufb xmm5, xmm5, xmm11
	vpshufb xmm6, xmm6, xmm11
	vpshufb xmm7, xmm7, xmm11
	vpcmpeqb xmm4, xmm12, xmm4
	vpmovzxbd ymm4, xmm4
	vpand ymm4, ymm13, ymm4
	vpaddd ymm1, ymm1, ymm4
	vpcmpeqb xmm4, xmm12, xmm5
	vpmovzxbd ymm4, xmm4
	vpand ymm4, ymm13, ymm4
	vpaddd ymm0, ymm0, ymm4
	vpcmpeqb xmm4, xmm12, xmm6
	vpmovzxbd ymm4, xmm4
	vpand ymm4, ymm13, ymm4
	vpaddd ymm2, ymm2, ymm4
	vpcmpeqb xmm4, xmm12, xmm7
	vpmovzxbd ymm4, xmm4
	vpand ymm4, ymm13, ymm4
	vpaddd ymm3, ymm3, ymm4
	cmp r11, rbx
	jne .La7056
	vpaddd ymm0, ymm0, ymm1
	vpaddd ymm0, ymm2, ymm0
	vpaddd ymm0, ymm3, ymm0
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd r10d, xmm0
	cmp r13, rax
	jne .La710f
	vmovdqa xmm0, xmmword ptr [rsp + 80]
	jmp .La71a0
.La710f:
	test r13b, 28
	je .La72b8
	mov qword ptr [rsp + 64], rcx
.La711e:
	mov rcx, qword ptr [rsp + 192]
	mov rbx, r13
	vmovd xmm0, r10d
	mov r11d, r13d
	neg rax
	and rbx, -4
	and r11d, 3
	mov r12, rbx
	neg r12
	lea r10, [rcx + r13]
.La7146:
	vmovd xmm1, dword ptr [r10 + rax]
	add rax, -4
	vpshufb xmm1, xmm1, xmm8
	vpcmpeqb xmm1, xmm9, xmm1
	vpand xmm1, xmm10, xmm1
	vpaddd xmm0, xmm0, xmm1
	cmp r12, rax
	jne .La7146
	vpshufd xmm1, xmm0, 238
	mov rcx, qword ptr [rsp + 64]
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd r10d, xmm0
	vmovdqa xmm0, xmmword ptr [rsp + 80]
	cmp r13, rbx
	je .La71a0
.La718d:
	xor eax, eax
	cmp byte ptr [rdi + r11 - 1], 10
	sete al
	add r10d, eax
	dec r11
	jne .La718d
.La71a0:
	mov rax, qword ptr [rbp + 16]
	movabs r11, 8028075772393507900
	mov dword ptr [rax], r10d
.La71b1:
	inc r13
	cmp rcx, r13
	cmova r13, rcx
	jmp .La6883
.La71c0:
	mov r11, qword ptr [rsp + 176]
	mov edx, dword ptr [rsp + 4]
	dec rax
	sub r11, rbx
	add rbx, qword ptr [rsp + 168]
.La71da:
	cmp byte ptr [rbx + r10], 62
	je .La6fc4
	inc rax
	inc r10
	cmp r11, r10
	jne .La71da
	jmp .La6fc1
.La71f5:
	inc rcx
	jmp .La6fd4
.La71fd:
	add rcx, 2
.La7201:
	cmp dword ptr [rsp + 44], 7
	movabs r11, 8028075772393507900
	jne .La6fde
	vmovss xmm0, dword ptr [rsp + 208]
	vandps xmm0, xmm0, xmmword ptr [rsp + 80]
	vucomiss xmm1, xmm0
	jb .La6fde
	vmovss xmm0, dword ptr [rsp + 212]
	vandps xmm0, xmm0, xmmword ptr [rsp + 80]
	vucomiss xmm1, xmm0
	jb .La6fde
	vmovss xmm0, dword ptr [rsp + 216]
	mov r12, rcx
	vucomiss xmm0, dword ptr [rip + int_aedadc]
	jb .La726c
	vmovss xmm1, dword ptr [rip + int_aedfc8]
	vucomiss xmm1, xmm0
	jae .La72ca
.La726c:
	vmovdqa xmm8, xmmword ptr [rip + teleports_block_ab5b40]
	vmovdqa xmm9, xmmword ptr [rip + teleports_block_ab9570]
	vmovdqa xmm10, xmmword ptr [rsp + 48]
	vmovq xmm11, qword ptr [rip + teleports_long_ab7690]
	vmovdqa xmm12, xmmword ptr [rip + teleports_block_ab7b10]
	vmovdqa ymm13, ymmword ptr [rsp + 96]
	mov r9, qword ptr [rsp + 16]
	mov r8, qword ptr [rsp + 8]
	mov rsi, qword ptr [rsp + 24]
	mov rdi, qword ptr [rsp + 32]
	mov edx, dword ptr [rsp + 4]
	mov rcx, r12
	jmp .La6fde
.La72b8:
	vmovdqa xmm0, xmmword ptr [rsp + 80]
	mov r11d, r13d
	and r11d, 31
	jmp .La718d
.La72ca:
	cmp byte ptr [rsp + 224], 0
	jne .La72fc
	mov rax, qword ptr [rsp + 8]
	mov esi, 32
	lea rdi, [rsp + 224]
	lea rdx, [rip + aLocationD]
	mov ecx, dword ptr [rax]
	xor eax, eax
	inc ecx
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
.La72fc:
	mov eax, dword ptr [rsp + 4]
	cmp eax, dword ptr [rsp + 148]
	jge .La7366
	movsxd rax, dword ptr [rsp + 4]
	vmovups ymm0, ymmword ptr [rsp + 208]
	vmovups ymm1, ymmword ptr [rsp + 240]
	vmovups ymm2, ymmword ptr [rsp + 256]
	mov rdx, qword ptr [rsp + 160]
	lea rcx, [rax + 4*rax]
	shl rcx, 4
	cmp qword ptr [rbp + 24], 0
	vmovups ymmword ptr [rdx + rcx + 48], ymm2
	vmovups ymmword ptr [rdx + rcx + 32], ymm1
	vmovups ymmword ptr [rdx + rcx], ymm0
	je .La7362
	mov rcx, qword ptr [rbp + 24]
	shl rax, 4
	mov qword ptr [rcx + rax], r13
	mov qword ptr [rcx + rax + 8], r12
.La7362:
	inc dword ptr [rsp + 4]
.La7366:
	mov r8, qword ptr [rsp + 8]
	vmovdqa xmm0, xmmword ptr [rsp + 80]
	vmovdqa xmm10, xmmword ptr [rsp + 48]
	vmovdqa ymm13, ymmword ptr [rsp + 96]
	mov r9, qword ptr [rsp + 16]
	mov rsi, qword ptr [rsp + 24]
	mov rdi, qword ptr [rsp + 32]
	mov r14, qword ptr [rbp + 32]
	mov edx, dword ptr [rsp + 4]
	movabs r11, 8028075772393507900
	mov rcx, r12
	inc dword ptr [r8]
	jmp .La71b1
.La73a9:
	xor edx, edx
.La73ab:
	mov eax, edx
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
	.size parse_teleport_xml_a6780, . - parse_teleport_xml_a6780
.endif

// Sort callback ordering locations by two names.
.ifndef FROM_C_compare_teleport_entries_a7880
	.section .text.compare_teleport_entries_a7880,"ax",@progbits
	.globl compare_teleport_entries_a7880
	.type compare_teleport_entries_a7880,@function
compare_teleport_entries_a7880:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	add rdi, 16
	add rsi, 16
	.byte 0x67,0xe8,0x65,0xc1,0xfc,0xff
	test eax, eax
	je .La78a4
	pop rbx
	pop r14
	pop rbp
	ret
.La78a4:
	add r14, 48
	add rbx, 48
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
	.size compare_teleport_entries_a7880, . - compare_teleport_entries_a7880
.endif
