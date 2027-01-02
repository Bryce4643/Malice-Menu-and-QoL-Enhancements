// The exact code of loader/hooks.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Switches the game's display output to 120 Hz and adjusts the frame lock.
.ifndef FROM_C_enable_120hz_output
	.section .text.enable_120hz_output,"ax",@progbits
	.globl enable_120hz_output
	.type enable_120hz_output,@function
enable_120hz_output:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	cmp dword ptr [rip + output_120hz_state], 2
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 64], xmm0
	je .L14393
	test byte ptr [rip + data_3554033], 4
	je .L14393
	mov rsi, qword ptr [rip + game_display_settings_address]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 64]
	mov ecx, 16
	add rsi, 24
	call read_game_memory
	test eax, eax
	mov eax, dword ptr [rbp - 64]
	setne cl
	cmp eax, 3
	setae dl
	or dl, cl
	jne .L14393
	cmp dword ptr [rip + output_120hz_state], 0
	je .L14263
	test eax, eax
	je .L142a1
.L1421a:
	mov esi, dword ptr [rbp - 52]
	mov edx, dword ptr [rbp - 60]
	mov ecx, dword ptr [rbp - 56]
	lea rdi, [rip + a120HzScreenHan]
	xor eax, eax
	mov dword ptr [rip + output_120hz_state], 2
	call log_printf
	cmp dword ptr [rbp - 64], 1
	jne .L1430b
	cmp byte ptr [rip + is_game_code_locked], 0
	je .L14320
	lea rdi, [rip + a120HzOnTheFram]
.L14259:
	call log_line
	jmp .L14385
.L14263:
	mov esi, 247230464
	add rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 80]
	mov ecx, 8
	mov qword ptr [rbp - 80], 0
	call read_game_memory
	cmp qword ptr [rbp - 80], 0
	jne .L14393
	mov eax, dword ptr [rbp - 64]
	test eax, eax
	jne .L1421a
.L142a1:
	cmp dword ptr [rip + output_120hz_state], 1
	jne .L14393
	lea rsi, [rbp - 80]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 80], 1000
	mulx rcx, rcx, qword ptr [rbp - 72]
	shr rcx, 18
	add rcx, rax
	sub rcx, qword ptr [rip + hook_wait_started_at]
	cmp rcx, 60001
	jb .L14393
	lea rdi, [rip + a120HzTheGameDi]
	mov dword ptr [rip + output_120hz_state], 2
	call log_line
	jmp .L14393
.L1430b:
	lea rdi, [rip + a120HzNotOffere]
	call log_line
	lea rdi, [rip + a120HzIsNotAvai]
	jmp .L1438c
.L14320:
	mov rdi, qword ptr [rip + game_image_base]
	mov ebx, 76165742
	lea rsi, [rip + hooks_data_b00c58]
	lea rdx, [rip + hooks_data_b00c59]
	mov ecx, 1
	add rdi, rbx
	call patch_game_code
	test eax, eax
	sets cl
	cmp eax, 2
	sete r12b
	or cl, r12b
	je .L143a2
.L14358:
	add rbx, qword ptr [rip + game_image_base]
	lea rax, [rip + aOtherBytes]
	lea rdx, [rip + aAFailedWrite]
	test r12b, r12b
	lea rdi, [rip + a120HzOnButTheF]
	cmovne rdx, rax
	xor eax, eax
	mov rsi, rbx
	call log_printf
.L14385:
	lea rdi, [rip + a120HzOutputOn]
.L1438c:
	xor eax, eax
	call notify_and_log
.L14393:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L143a2:
	mov rdi, qword ptr [rip + game_image_base]
	xor r15d, r15d
	test eax, eax
	mov ebx, 76165768
	lea rsi, [rip + hooks_data_b00c68]
	lea rdx, [rip + hooks_data_b00c69]
	mov ecx, 1
	sete r15b
	add rdi, rbx
	call patch_game_code
	test eax, eax
	mov r13d, 1
	sets cl
	cmp eax, 2
	sete r12b
	or cl, r12b
	jne .L14524
	mov rdi, qword ptr [rip + game_image_base]
	xor ecx, ecx
	test eax, eax
	mov ebx, 143771678
	lea rsi, [rip + hooks_data_b00c78]
	lea rdx, [rip + hooks_data_b00c79]
	sete cl
	lea r15d, [r15 + 2*rcx]
	mov ecx, 1
	add rdi, rbx
	call patch_game_code
	test eax, eax
	mov r13d, 2
	sets cl
	cmp eax, 2
	sete r12b
	or cl, r12b
	jne .L14524
	mov rdi, qword ptr [rip + game_image_base]
	xor ecx, ecx
	test eax, eax
	mov ebx, 143771704
	lea rsi, [rip + hooks_data_b00c88]
	lea rdx, [rip + hooks_data_b00c89]
	sete cl
	lea r15d, [r15 + 4*rcx]
	mov ecx, 1
	add rdi, rbx
	call patch_game_code
	test eax, eax
	mov r13d, 3
	sets cl
	cmp eax, 2
	sete r12b
	or cl, r12b
	jne .L14524
	mov rdi, qword ptr [rip + game_image_base]
	xor ecx, ecx
	test eax, eax
	mov ebx, 143794828
	lea rsi, [rip + hooks_data_b00c98]
	lea rdx, [rip + hooks_data_b00c99]
	sete cl
	lea r15d, [r15 + 8*rcx]
	mov ecx, 1
	add rdi, rbx
	call patch_game_code
	test eax, eax
	mov r13d, 4
	sets cl
	cmp eax, 2
	sete r12b
	or cl, r12b
	jne .L14524
	mov rdi, qword ptr [rip + game_image_base]
	xor r14d, r14d
	test eax, eax
	mov ebx, 143794855
	lea rsi, [rip + hooks_data_b00ca8]
	lea rdx, [rip + hooks_data_b00ca9]
	mov ecx, 1
	sete r13b
	add rdi, rbx
	call patch_game_code
	test eax, eax
	sets cl
	cmp eax, 2
	sete r12b
	or cl, r12b
	je .L14579
	mov r14b, r13b
	mov r13d, 5
	shl r14d, 4
	or r14d, r15d
	mov r15d, r14d
.L14524:
	mov eax, r13d
	lea rcx, [rip + hooks_pointer_b00c50]
	shl eax, 4
	lea r14, [rax + rcx - 8]
	jmp .L14552
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14540:
	lea rax, [r13 + 1]
	add r14, -16
	cmp rax, 1
	jbe .L14358
.L14552:
	dec r13
	bt r15d, r13d
	jae .L14540
	mov rdi, qword ptr [rip + game_image_base]
	add rdi, qword ptr [r14 - 8]
	lea rsi, [r14 + 1]
	mov rdx, r14
	mov ecx, 1
	call patch_game_code
	jmp .L14540
.L14579:
	mov esi, 247184136
	add rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 80]
	mov ecx, 1
	mov byte ptr [rbp - 80], -1
	call write_game_memory
	xor ecx, ecx
	test eax, eax
	lea rdi, [rip + a120HzOnFrameLo]
	sete cl
	mov dword ptr [rip + is_120hz_patch_applied], ecx
	jmp .L14259
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size enable_120hz_output, . - enable_120hz_output
.endif

// Applies the saved VI-Patches one by one and logs each result.
.ifndef FROM_C_apply_saved_vipatches
	.section .text.apply_saved_vipatches,"ax",@progbits
	.globl apply_saved_vipatches
	.type apply_saved_vipatches,@function
apply_saved_vipatches:
	cmp byte ptr [rip + is_game_code_locked], 0
	jne .L14745
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, dword ptr [rip + vipatch_config_mask]
	mov ebx, edi
	test eax, 4294961151
	je .L14657
	mov ecx, dword ptr [rip + vipatch_unsafe_mask]
	andn ecx, ecx, ebx
	and ecx, eax
	and ecx, 4194239
	je .L14657
	cmp qword ptr [rip + vipatch_applying_since], 0
	jne .L14618
	lea rdi, [rip + aDataLeonidaCon_4]
	call increment_counter_file
.L14618:
	lea rsi, [rbp - 56]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 56], 1000
	mulx rcx, rcx, qword ptr [rbp - 48]
	shr rcx, 18
	add rcx, rax
	mov eax, dword ptr [rip + vipatch_config_mask]
	or rcx, 1
	mov qword ptr [rip + vipatch_applying_since], rcx
.L14657:
	lea r12, [rip + hooks_pointer_a34990]
	mov r13d, 1
	xor r15d, r15d
	jmp .L146a0
.L14669:
	or dword ptr [rip + vipatch_failed_mask], r14d
	mov rsi, qword ptr [r12]
.L14674:
	lea rdx, [rip + aAlreadyThereAn]
.L1467b:
	lea rdi, [rip + aViPatchesSaved_0]
	xor eax, eax
	call log_printf
	mov eax, dword ptr [rip + vipatch_config_mask]
.L1468f:
	inc r15
	add r12, 48
	cmp r15, 22
	je .L14737
.L146a0:
	mov ecx, ebx
	and ecx, eax
	bt ecx, r15d
	jae .L1468f
	mov ecx, dword ptr [rip + vipatch_unsafe_mask]
	shlx r14d, r13d, r15d
	test ecx, r14d
	jne .L1468f
	or ecx, r14d
	mov edi, r15d
	mov esi, 1
	mov dword ptr [rip + vipatch_unsafe_mask], ecx
	call apply_vipatch
	test r14d, 4177920
	sete cl
	cmp eax, 2
	setb dl
	and dl, cl
	cmp dl, 1
	jne .L146fd
	or dword ptr [rip + vipatch_applied_mask], r14d
	cmp eax, 1
	je .L14669
	mov rsi, qword ptr [r12]
	jmp .L1471f
.L146fd:
	mov rsi, qword ptr [r12]
	test eax, eax
	je .L1471f
	cmp eax, 1
	je .L14674
	cmp eax, 2
	jne .L1472b
	lea rdx, [rip + aOtherBytesTher_0]
	jmp .L1467b
.L1471f:
	lea rdx, [rip + aApplied]
	jmp .L1467b
.L1472b:
	lea rdx, [rip + aWriteFailed_0]
	jmp .L1467b
.L14737:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L14745:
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
	.size apply_saved_vipatches, . - apply_saved_vipatches
.endif

// Places a stub in the game and redirects the pad import so one function can be called.
.ifndef FROM_C_prepare_one_shot_call
	.section .text.prepare_one_shot_call,"ax",@progbits
	.globl prepare_one_shot_call
	.type prepare_one_shot_call,@function
prepare_one_shot_call:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 488
	cmp dword ptr [rip + menu_install_stage], 4
	mov qword ptr [rbp - 56], 0
	je .L15aff
	lea r13, [rip + hooks_data_10ea3d0]
	mov dword ptr [rip + menu_install_stage], 6
	vmovups ymm0, ymmword ptr [r13]
	vmovups ymm2, ymmword ptr [r13 + 44]
	vmovups ymm1, ymmword ptr [r13 + 32]
	vmovups ymmword ptr [rbp - 100], ymm2
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 112], ymm1
	movzx eax, word ptr [rbp - 141]
	movzx ecx, byte ptr [rbp - 139]
	xor eax, 36168
	xor ecx, 29
	or cx, ax
	jne .L15631
	cmp word ptr [rbp - 74], 9727
	jne .L15631
	cmp byte ptr [rip + is_game_code_locked], 1
	mov qword ptr [rbp - 48], rdi
	jne .L15647
	mov rax, qword ptr [rip + game_image_base]
	mov ebx, 4294967295
	lea rsi, [rax + 247230464]
	lea rcx, [rax + 247230720]
	add rax, 247234560
	mov qword ptr [rip + one_shot_call_slot], rsi
	cmp rcx, rax
	ja .L15787
	mov r14, qword ptr [rip + memcmp_ptr]
	lea r15, [rbp - 528]
	lea r12, [rbp - 144]
.L1555f:
	vmovups ymm0, ymmword ptr [r13]
	vmovups ymm1, ymmword ptr [r13 + 32]
	lea rax, [rsi + 128]
	mov edi, dword ptr [rip + pid]
	mov rdx, r15
	mov ecx, 256
	mov qword ptr [rip + one_shot_call_code_address], rax
	mov rax, qword ptr [r13 + 64]
	mov qword ptr [rbp - 80], rax
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 112], ymm1
	mov dword ptr [rbp - 138], 4294967158
	mov dword ptr [rbp - 72], 4294967092
	vzeroupper
	call read_game_memory
	test eax, eax
	jne .L15787
	mov edx, 76
	lea rdi, [rbp - 400]
	mov rsi, r12
	call r14
	test eax, eax
	je .L15bdf
	xor eax, eax
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L155e0:
	cmp eax, 256
	je .L15785
	cmp byte ptr [rbp + rax - 528], 0
	lea rax, [rax + 1]
	je .L155e0
	mov rax, qword ptr [rip + one_shot_call_slot]
	mov rcx, qword ptr [rip + game_image_base]
	mov edx, 247234560
	lea rsi, [rax + 256]
	add rax, 512
	add rcx, rdx
	mov qword ptr [rip + one_shot_call_slot], rsi
	cmp rax, rcx
	jbe .L1555f
	jmp .L15787
.L15631:
	lea rdi, [rip + aOneShotCallThi]
	xor eax, eax
	vzeroupper
	call log_printf
	jmp .L15aff
.L15647:
	mov rsi, qword ptr [rip + game_image_base]
	vmovups ymm0, ymmword ptr [r13]
	vmovups ymm1, ymmword ptr [r13 + 32]
	mov edi, dword ptr [rip + pid]
	lea r14, [rip + one_shot_original_code]
	mov ecx, 11520
	lea rax, [rsi + 154578208]
	lea rdx, [rsi + 240010752]
	add rsi, 154571520
	mov qword ptr [rip + one_shot_call_code_address], rax
	mov rax, qword ptr [r13 + 64]
	mov qword ptr [rip + one_shot_call_slot], rdx
	mov rdx, r14
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 112], ymm1
	mov qword ptr [rbp - 80], rax
	mov dword ptr [rbp - 138], 85432534
	mov dword ptr [rbp - 72], 85432468
	vzeroupper
	call read_game_memory
	mov ebx, 4294967295
	test eax, eax
	jne .L15787
	lea rdi, [rip + hooks_data_36ad450]
	lea rsi, [rbp - 144]
	mov edx, 76
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L1582c
	mov rsi, qword ptr [rip + one_shot_call_slot]
	mov rcx, qword ptr [rip + game_image_base]
	mov r12d, 240022784
	lea rax, [rsi + 128]
	add rcx, r12
	cmp rax, rcx
	ja .L15787
	lea r15, [rbp - 272]
.L15718:
	mov edi, dword ptr [rip + pid]
	mov rdx, r15
	mov ecx, 128
	call read_game_memory
	test eax, eax
	jne .L15787
	xor eax, eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15740:
	cmp eax, 128
	je .L15843
	cmp byte ptr [rbp + rax - 272], 0
	lea rax, [rax + 1]
	je .L15740
	mov rcx, qword ptr [rip + game_image_base]
	mov rax, qword ptr [rip + one_shot_call_slot]
	lea rsi, [rax + 256]
	add rax, 384
	add rcx, r12
	mov qword ptr [rip + one_shot_call_slot], rsi
	cmp rax, rcx
	jbe .L15718
	jmp .L15787
.L15785:
	xor ebx, ebx
.L15787:
	cmp byte ptr [rip + is_ps5debug_broken], 0
	jne .L15aff
	cmp ebx, 1
	jne .L157eb
.L15799:
	mov rsi, qword ptr [rip + one_shot_call_slot]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 56]
	mov ecx, 8
	add rsi, 8
	vzeroupper
	call read_game_memory
	test eax, eax
	jne .L15aff
	cmp qword ptr [rbp - 56], 2
	jne .L158a8
	lea rdi, [rip + aOneShotCallThe]
	xor eax, eax
	call log_printf
	mov dword ptr [rip + menu_install_stage], 4
	jmp .L15aff
.L157eb:
	mov rsi, qword ptr [rip + game_image_base]
	test ebx, ebx
	js .L157fd
	xor ebx, ebx
	jmp .L158b1
.L157fd:
	mov rdx, rsi
	add rsi, 154571520
	lea rdi, [rip + aOneShotCallNoR]
	lea rax, [rdx + 240010752]
	add rdx, 247230464
	cmp byte ptr [rip + is_game_code_locked], 0
	cmove rdx, rax
	jmp .L15ad6
.L1582c:
	cmp byte ptr [rip + is_ps5debug_broken], 0
	mov eax, 4294967295
	je .L15799
	jmp .L15b04
.L15843:
	xor eax, eax
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15850:
	cmp eax, 96
	je .L15b19
	cmp byte ptr [rax + r14 + 6688], 0
	lea rax, [rax + 1]
	je .L15850
	xor edx, edx
	xor esi, esi
	xor eax, eax
	xor ecx, ecx
	jmp .L15890
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15880:
	inc rdx
	cmp rdx, 11520
	je .L15b20
.L15890:
	cmp byte ptr [rdx + r14], 0
	je .L15880
	mov edi, edx
	sub edi, esi
	lea esi, [rdx + 1]
	cmp edi, ecx
	cmovg ecx, edi
	cmovg eax, edx
	jmp .L15880
.L158a8:
	mov rsi, qword ptr [rip + game_image_base]
	mov bl, 1
.L158b1:
	mov edi, dword ptr [rip + pid]
	add rsi, 176072576
	lea rdx, [rbp - 528]
	mov ecx, 8
	mov qword ptr [rbp - 528], 0
	vzeroupper
	call read_game_memory
	mov rsi, qword ptr [rbp - 528]
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [rbp - 56], rsi
	cmp rsi, rdx
	jne .L15acf
	mov qword ptr [rip + one_shot_call_memory], rdx
	mov byte ptr [rip + is_one_shot_call_installed], 1
	test bl, bl
	je .L15931
	mov rsi, qword ptr [rip + one_shot_call_slot]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + hooks_data_b00d10]
	mov ecx, 120
	add rsi, 8
	call write_game_memory
	test eax, eax
	jne .L15aec
.L15931:
	mov rax, qword ptr [rbp - 48]
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rip + one_shot_call_slot]
	lea rdx, [rbp - 528]
	mov ecx, 8
	mov qword ptr [rbp - 528], rax
	call write_game_memory
	test eax, eax
	jne .L15aec
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rip + one_shot_call_code_address]
	lea rdx, [rbp - 144]
	mov ecx, 76
	call write_game_memory
	test eax, eax
	jne .L15aec
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rip + one_shot_call_code_address]
	lea rdx, [rbp - 528]
	mov ecx, 76
	call read_game_memory
	test eax, eax
	jne .L15aec
	lea rdi, [rbp - 528]
	lea rsi, [rbp - 144]
	mov edx, 76
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L15aec
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rip + one_shot_call_slot]
	lea rdx, [rbp - 272]
	mov ecx, 8
	mov qword ptr [rbp - 272], 0
	call read_game_memory
	mov rax, qword ptr [rbp - 48]
	cmp qword ptr [rbp - 272], rax
	jne .L15aec
	mov esi, 176072576
	add rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 272]
	mov ecx, 8
	mov qword ptr [rbp - 272], 0
	call read_game_memory
	mov rax, qword ptr [rbp - 48]
	cmp qword ptr [rbp - 272], rax
	jne .L15aec
	cmp byte ptr [rip + is_game_code_locked], 1
	mov dword ptr [rip + one_shot_call_old_protection], 0
	jne .L15c0b
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rip + one_shot_call_slot]
	lea rdx, [rbp - 272]
	xor ecx, ecx
	mov dword ptr [rbp - 272], 0
	call find_game_memory_map
	test eax, eax
	jle .L15ab8
	mov r14d, dword ptr [rbp - 272]
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rip + one_shot_call_slot]
	mov edx, 256
	mov r15d, r14d
	or r15d, 4
	mov ecx, r15d
	call set_game_memory_protection
	test eax, eax
	je .L15be9
.L15ab8:
	mov rsi, qword ptr [rip + one_shot_call_slot]
	lea rdi, [rip + aOneShotCall0xL]
	xor eax, eax
	call log_printf
	jmp .L15afa
.L15acf:
	lea rdi, [rip + aOneShotCallThe_0]
.L15ad6:
	xor eax, eax
	vzeroupper
	call log_printf
	mov dword ptr [rip + menu_install_stage], 3
	jmp .L15aff
.L15aec:
	lea rdi, [rip + aOneShotCallNot]
	xor eax, eax
	call log_printf
.L15afa:
	call remove_one_shot_call
.L15aff:
	mov eax, 4294967295
.L15b04:
	add rsp, 488
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L15b19:
	mov ecx, 6688
	jmp .L15b4e
.L15b20:
	mov edx, 11520
	and eax, -16
	sub edx, esi
	add eax, -128
	cmp edx, ecx
	cmovle edx, ecx
	mov ecx, 11392
	cmovle ecx, eax
	cmp edx, 176
	jl .L15787
	test ecx, ecx
	js .L15787
.L15b4e:
	mov rdx, qword ptr [rip + game_image_base]
	mov eax, ecx
	vmovups ymm0, ymmword ptr [r13]
	vmovups ymm1, ymmword ptr [r13 + 32]
	mov r8, qword ptr [rip + one_shot_call_slot]
	xor ebx, ebx
	lea rcx, [rdx + rax + 154571520]
	mov rax, qword ptr [r13 + 64]
	mov rdi, r8
	mov qword ptr [rip + one_shot_call_code_address], rcx
	mov qword ptr [rbp - 80], rax
	mov eax, r8d
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 112], ymm1
	sub eax, ecx
	lea esi, [rax - 10]
	add eax, -76
	mov dword ptr [rbp - 138], esi
	mov dword ptr [rbp - 72], eax
	lea rsi, [rdx + 154578208]
	mov rax, rcx
	add rdx, 240010752
	xor rax, rsi
	xor rdi, rdx
	or rdi, rax
	je .L15787
	lea rdi, [rip + aOneShotCallAno]
	xor eax, eax
	xor ebx, ebx
	vzeroupper
	call log_printf
	jmp .L15787
.L15bdf:
	mov ebx, 1
	jmp .L15787
.L15be9:
	mov rsi, qword ptr [rip + one_shot_call_slot]
	lea rdi, [rip + aOneShotCallInT]
	mov edx, r14d
	mov ecx, r15d
	xor eax, eax
	mov dword ptr [rip + one_shot_call_old_protection], r14d
	call log_printf
.L15c0b:
	mov edi, 176072576
	add rdi, qword ptr [rip + game_image_base]
	mov rdx, qword ptr [rip + one_shot_call_code_address]
	mov rsi, qword ptr [rbp - 48]
	mov byte ptr [rip + is_one_shot_call_installed], 0
	call write_hook_slot
	test eax, eax
	jne .L15afa
	xor eax, eax
	mov dword ptr [rip + menu_install_stage], 0
	jmp .L15b04
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size prepare_one_shot_call, . - prepare_one_shot_call
.endif

// Restores the pad import, clears the stub and resets the page rights.
.ifndef FROM_C_remove_one_shot_call
	.section .text.remove_one_shot_call,"ax",@progbits
	.globl remove_one_shot_call
	.type remove_one_shot_call,@function
remove_one_shot_call:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, qword ptr [rip + one_shot_call_memory]
	mov qword ptr [rbp - 56], 2
	test r14, r14
	je .L1605c
	cmp byte ptr [rip + is_one_shot_call_installed], 0
	je .L15fbc
.L15f36:
	mov rsi, qword ptr [rip + one_shot_call_slot]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 56]
	mov ecx, 8
	add rsi, 8
	call read_game_memory
	test eax, eax
	jne .L1605c
	mov rax, qword ptr [rbp - 56]
	test rax, rax
	je .L1606b
	cmp rax, 1
	jne .L15f97
	mov rsi, qword ptr [rip + one_shot_call_slot]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 48]
	mov ecx, 8
	mov qword ptr [rbp - 48], 0
	add rsi, 8
	call write_game_memory
.L15f97:
	lea rdi, [rip + aOneShotCallThe_1]
	xor eax, eax
	call log_printf
.L15fa5:
	mov qword ptr [rip + one_shot_call_memory], 0
	mov byte ptr [rip + is_one_shot_call_installed], 0
	jmp .L1605c
.L15fbc:
	cmp byte ptr [rip + is_ps5debug_broken], 0
	jne .L1604e
	mov r13, qword ptr [rip + usleep_ptr]
	xor r15d, r15d
	mov r12d, 176072576
	lea rbx, [rbp - 48]
	nop dword ptr [rax]
.L15fe0:
	mov rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	mov rdx, rbx
	mov ecx, 8
	mov qword ptr [rbp - 48], r14
	add rsi, r12
	call write_game_memory
	test eax, eax
	jne .L16034
	mov rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	mov rdx, rbx
	mov ecx, 8
	mov qword ptr [rbp - 48], 0
	add rsi, r12
	call read_game_memory
	cmp qword ptr [rbp - 48], r14
	je .L160f6
.L16034:
	mov edi, 2000
	call r13
	cmp r15d, 98
	ja .L1604e
	inc r15d
	test byte ptr [rip + is_ps5debug_broken], 1
	je .L15fe0
.L1604e:
	lea rdi, [rip + aPadImportNotPu]
	xor eax, eax
	call log_printf
.L1605c:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1606b:
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rip + one_shot_call_code_address]
	lea rdx, [rip + hooks_data_b00dc0]
	mov ecx, 76
	call write_game_memory
	test eax, eax
	jne .L1605c
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rip + one_shot_call_slot]
	lea rdx, [rip + hooks_data_b00dc0]
	mov ecx, 128
	call write_game_memory
	test eax, eax
	jne .L1605c
	mov ecx, dword ptr [rip + one_shot_call_old_protection]
	test ecx, ecx
	je .L15fa5
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rip + one_shot_call_slot]
	mov edx, 256
	call set_game_memory_protection
	test eax, eax
	je .L15fa5
	mov rsi, qword ptr [rip + one_shot_call_slot]
	lea rdi, [rip + aOneShotCallThe_2]
	xor eax, eax
	call log_printf
	jmp .L15fa5
.L160f6:
	dec dword ptr [rip + installed_hook_count]
	mov edi, 100000
	mov byte ptr [rip + is_one_shot_call_installed], 1
	call qword ptr [rip + usleep_ptr]
	jmp .L15f36
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size remove_one_shot_call, . - remove_one_shot_call
.endif

// Swaps a pointer in the game, remembers it for rollback and verifies the write.
.ifndef FROM_C_write_hook_slot
	.section .text.write_hook_slot,"ax",@progbits
	.globl write_hook_slot
	.type write_hook_slot,@function
write_hook_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	movsxd rax, dword ptr [rip + installed_hook_count]
	mov rbx, rdx
	lea rdx, [rip + hook_slot_backups]
	mov r15, rdi
	mov r14, rsi
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 56], rbx
	lea ecx, [rax + 1]
	shl rax, 4
	mov qword ptr [rax + rdx], rdi
	mov edi, dword ptr [rip + pid]
	mov qword ptr [rax + rdx + 8], rsi
	mov dword ptr [rip + installed_hook_count], ecx
	lea rdx, [rbp - 56]
	mov rsi, r15
	mov ecx, 8
	call write_game_memory
	lea r9, [rip + aFailed_0]
	mov r12d, 4294967295
	test eax, eax
	je .L18fa7
	xor r8d, r8d
	jmp .L18fed
.L18fa7:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 48]
	mov rsi, r15
	mov ecx, 8
	mov r13, r9
	call read_game_memory
	mov r8, qword ptr [rbp - 48]
	test eax, eax
	je .L18fce
	mov r9, r13
	jmp .L18fed
.L18fce:
	xor r12d, r12d
	cmp r8, rbx
	lea rax, [rip + aFailed_0]
	lea r9, [rip + byte_a816a4]
	setne r12b
	cmovne r9, rax
	neg r12d
.L18fed:
	lea rdi, [rip + aHookSlot0xLx0x]
	mov rsi, r15
	mov rdx, r14
	mov rcx, rbx
	xor eax, eax
	call log_printf
	mov eax, r12d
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
	.size write_hook_slot, . - write_hook_slot
.endif

// Appends a two value record with a name to a table kept in the game.
.ifndef FROM_C_record_hook_entry
	.section .text.record_hook_entry,"ax",@progbits
	.globl record_hook_entry
	.type record_hook_entry,@function
record_hook_entry:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	cmp qword ptr [rip + next_hook_entry_address], 0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 48], rdi
	mov qword ptr [rbp - 40], rsi
	vmovups ymmword ptr [rbp - 32], ymm0
	je .L19084
	mov rcx, rdx
	lea rdi, [rbp - 32]
	lea rdx, [rip + aS]
	mov esi, 32
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rip + next_hook_entry_address]
	lea rdx, [rbp - 48]
	mov ecx, 48
	call write_game_memory
	add qword ptr [rip + next_hook_entry_address], 48
.L19084:
	add rsp, 48
	pop rbp
	vzeroupper
	ret
	int3
	int3
	int3
	.size record_hook_entry, . - record_hook_entry
.endif

// Writes a code patch into the game after checking the range and reads it back.
.ifndef FROM_C_patch_game_code
	.section .text.patch_game_code,"ax",@progbits
	.globl patch_game_code
	.type patch_game_code,@function
patch_game_code:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 488
	mov r14d, edi
	mov r12, rdx
	mov r13, rsi
	and r14d, 7
	lea eax, [rcx + r14 + 7]
	lea ebx, [rcx + r14 + 14]
	test eax, eax
	cmovns ebx, eax
	test rsi, rsi
	sete al
	test rdx, rdx
	mov rdx, qword ptr [rip + game_image_base]
	sete sil
	cmp rdi, rdx
	jne .L190ee
	lea rdi, [rip + aCodePatchLeftO]
	xor eax, eax
	call log_printf
	mov eax, 2
	jmp .L19122
.L190ee:
	lea r8, [rdx + 4198400]
	cmp rdi, r8
	jb .L1911d
	or al, sil
	movsxd r9, ecx
	lea r8, [rdx + 170704896]
	add rdx, 154583040
	test al, al
	lea rsi, [rdi + r9]
	cmove rdx, r8
	cmp rsi, rdx
	jbe .L19134
.L1911d:
	mov eax, 4294967295
.L19122:
	add rsp, 488
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L19134:
	test r13, r13
	lea rdx, [rip + hooks_data_b02b20]
	mov r15, r13
	cmove r15, rdx
	test r12, r12
	cmovne rdx, r12
	test al, al
	je .L1921d
	lea eax, [rcx - 2049]
	cmp eax, 4294965248
	jb .L1911d
	mov eax, dword ptr [rip + pid]
	mov rsi, rdi
	mov r14, rdx
	lea rdx, [rip + code_patch_verify_buffer]
	mov r13, rcx
	mov qword ptr [rbp - 48], r9
	mov r12, rsi
	mov edi, eax
	call read_game_memory
	test eax, eax
	jne .L1911d
	mov rbx, qword ptr [rbp - 48]
	lea rdi, [rip + code_patch_verify_buffer]
	mov rsi, r14
	mov rdx, rbx
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L1935c
	lea rdi, [rip + code_patch_verify_buffer]
	mov rsi, r15
	mov rdx, rbx
	call qword ptr [rip + memcmp_ptr]
	mov ecx, eax
	mov eax, 2
	test ecx, ecx
	jne .L19122
	cmp byte ptr [rip + is_ps5debug_broken], 0
	jne .L1911d
	mov r15, qword ptr [rip + usleep_ptr]
	xor ebx, ebx
.L191e0:
	mov edi, dword ptr [rip + pid]
	mov rsi, r12
	mov rdx, r14
	mov ecx, r13d
	call write_game_memory
	test eax, eax
	je .L193e8
	mov edi, 2000
	call r15
	cmp ebx, 98
	ja .L1911d
	inc ebx
	test byte ptr [rip + is_ps5debug_broken], 1
	je .L191e0
	jmp .L1911d
.L1921d:
	test ecx, ecx
	jle .L1911d
	sar ebx, 3
	cmp ebx, 17
	ja .L1911d
	mov r15, rdi
	mov qword ptr [rbp - 88], rdi
	mov edi, dword ptr [rip + pid]
	mov qword ptr [rbp - 96], rdx
	mov qword ptr [rbp - 80], rcx
	lea ecx, [8*rbx]
	lea rdx, [rbp - 240]
	mov qword ptr [rbp - 48], r9
	and r15, -8
	mov dword ptr [rbp - 64], ecx
	mov rsi, r15
	call read_game_memory
	test eax, eax
	jne .L1911d
	mov rax, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [rbp - 56], r15
	mov rsi, r12
	mov r15d, eax
	and r15d, 7
	lea rdi, [rbp + r15 - 240]
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L1935c
	mov rdx, qword ptr [rbp - 48]
	lea rdi, [rbp + r15 - 240]
	mov rsi, r13
	call qword ptr [rip + memcmp_ptr]
	mov ecx, eax
	mov eax, 2
	test ecx, ecx
	jne .L19122
	mov rax, qword ptr [rbp - 80]
	mov r13, r15
	mov edx, dword ptr [rbp - 64]
	mov r15, qword ptr [rip + memcpy_ptr]
	lea rdi, [rbp - 528]
	lea rsi, [rbp - 240]
	add eax, r14d
	mov dword ptr [rbp - 68], eax
	call r15
	mov rdx, qword ptr [rbp - 48]
	mov rsi, r12
	mov r12d, dword ptr [rbp - 68]
	lea rdi, [rbp + r13 - 528]
	mov qword ptr [rbp - 64], r13
	call r15
	cmp r12d, 8
	ja .L19366
	mov rsi, qword ptr [rbp - 528]
	mov rdi, qword ptr [rbp - 56]
	call write_game_pointer_retrying
	test eax, eax
	jne .L1911d
.L1931f:
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rbp - 88]
	lea rdx, [rbp - 384]
	mov rcx, qword ptr [rbp - 80]
	call read_game_memory
	mov rdx, qword ptr [rbp - 48]
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L19122
	mov rsi, qword ptr [rbp - 96]
	lea rdi, [rbp - 384]
	jmp .L1941d
.L1935c:
	mov eax, 1
	jmp .L19122
.L19366:
	mov r15, qword ptr [rbp - 56]
	cmp r14d, 7
	je .L1911d
	mov rax, qword ptr [rbp - 240]
	mov rdi, r15
	mov qword ptr [rbp - 384], rax
	mov rax, qword ptr [rbp - 64]
	mov word ptr [rbp + rax - 384], 65259
	mov rsi, qword ptr [rbp - 384]
	call write_game_pointer_retrying
	test eax, eax
	je .L1942c
	cmp byte ptr [rip + is_ps5debug_broken], 1
	jne .L193b5
	call connect_ps5debug
.L193b5:
	mov eax, ebx
	inc ebx
	lea r14, [8*rax - 8]
.L193c1:
	mov eax, r14d
	and eax, -8
	mov rsi, qword ptr [rbp + rax - 240]
	lea rdi, [r15 + rax]
	call write_game_pointer_retrying
	dec ebx
	add r14, -8
	cmp ebx, 1
	jg .L193c1
	jmp .L1911d
.L193e8:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + code_patch_verify_buffer]
	mov rsi, r12
	mov ecx, r13d
	call read_game_memory
	mov rdx, qword ptr [rbp - 48]
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L19122
	lea rdi, [rip + code_patch_verify_buffer]
	mov rsi, r14
.L1941d:
	call qword ptr [rip + memcmp_ptr]
	neg eax
	sbb eax, eax
	jmp .L19122
.L1942c:
	mov edi, 1000
	call qword ptr [rip + usleep_ptr]
	lea eax, [rbx - 1]
	mov r14d, eax
	cmp r12d, 9
	jge .L19494
.L19443:
	mov r12, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 528]
	mov rdi, r12
	call write_game_pointer_retrying
	test eax, eax
	je .L1931f
	cmp byte ptr [rip + is_ps5debug_broken], 1
	jne .L1946c
	call connect_ps5debug
.L1946c:
	lea r15, [rbp + 8*r14 - 240]
	lea r14, [r12 + 8*r14]
.L19478:
	mov rsi, qword ptr [r15]
	mov rdi, r14
	call write_game_pointer_retrying
	add r15, -8
	add r14, -8
	dec ebx
	jg .L19478
	jmp .L1911d
.L19494:
	lea r15, [8*r14]
	mov r12d, ebx
	jmp .L194ae
.L194a1:
	dec r12d
	add r15, -8
	cmp r12d, 1
	jle .L19443
.L194ae:
	mov rsi, qword ptr [rbp + r15 - 528]
	cmp rsi, qword ptr [rbp + r15 - 240]
	je .L194a1
	mov rax, qword ptr [rbp - 56]
	lea rdi, [rax + r15]
	call write_game_pointer_retrying
	test eax, eax
	je .L194a1
	cmp byte ptr [rip + is_ps5debug_broken], 1
	jne .L194df
	call connect_ps5debug
.L194df:
	mov rax, qword ptr [rbp - 56]
	lea r15, [rbp + 8*r14 - 240]
	lea r14, [rax + 8*r14]
.L194ef:
	mov rsi, qword ptr [r15]
	mov rdi, r14
	call write_game_pointer_retrying
	add r15, -8
	add r14, -8
	dec ebx
	jg .L194ef
	jmp .L1911d
	int3
	int3
	int3
	int3
	int3
	.size patch_game_code, . - patch_game_code
.endif

// Points the script interpreter's table at the menu's page to count and run natives.
.ifndef FROM_C_hook_script_interpreter
	.section .text.hook_script_interpreter,"ax",@progbits
	.globl hook_script_interpreter
	.type hook_script_interpreter,@function
hook_script_interpreter:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1096
	mov r14d, 170755720
	add r14, qword ptr [rip + game_image_base]
	mov r12, rdi
	mov edi, dword ptr [rip + pid]
	mov qword ptr [rbp - 56], rsi
	lea rdx, [rbp - 576]
	mov ecx, 8
	mov qword ptr [rbp - 576], 0
	mov rsi, r14
	call read_game_memory
	mov esi, 244605664
	add rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	mov r15, qword ptr [rbp - 576]
	lea rdx, [rbp - 576]
	mov ecx, 8
	mov qword ptr [rbp - 576], 0
	call read_game_memory
	mov r13, qword ptr [rip + game_image_base]
	mov rbx, qword ptr [rbp - 576]
	lea rdi, [rip + aScriptTable0xL]
	mov edx, 139
	mov rcx, r15
	xor eax, eax
	lea rsi, [r13 + 170754608]
	lea r8, [r13 + 20534256]
	mov r9, rbx
	call log_printf
	mov rax, qword ptr [rip + game_image_base]
	lea rcx, [rax + 20534256]
	cmp r15, rcx
	jne .L19a18
	add r13, 117948880
.L195e5:
	lea rcx, [rax + 117948880]
	cmp r13, rcx
	je .L19606
	lea rdi, [rip + aGoodloaderIsIn]
	xor eax, eax
	call log_printf
	mov rax, qword ptr [rip + game_image_base]
.L19606:
	lea rcx, [rax + 4194304]
	cmp rbx, rcx
	jne .L19ae9
	mov rcx, r12
	lea r12, [rip + aOurPageIsTooFa]
	mov qword ptr [rbp - 48], rcx
	sub rcx, rbx
	jbe .L19af0
	add rcx, 16384
	movabs rdx, 4294967296
	cmp rcx, rdx
	ja .L19af0
	mov rdi, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	movabs rdx, 6845471434560896855
	sub eax, ebx
	vmovups ymmword ptr [rbp - 96], ymm0
	vmovups ymmword ptr [rbp - 113], ymm0
	vmovups ymmword ptr [rbp - 145], ymm0
	vmovups ymmword ptr [rbp - 177], ymm0
	vmovups ymmword ptr [rbp - 209], ymm0
	vmovups ymmword ptr [rbp - 241], ymm0
	vmovups ymmword ptr [rbp - 273], ymm0
	vmovups ymmword ptr [rbp - 305], ymm0
	vmovups ymmword ptr [rbp - 337], ymm0
	vmovups ymmword ptr [rbp - 369], ymm0
	vmovups ymmword ptr [rbp - 401], ymm0
	vmovups ymmword ptr [rbp - 433], ymm0
	vmovups ymmword ptr [rbp - 465], ymm0
	vmovups ymmword ptr [rbp - 497], ymm0
	vmovups ymmword ptr [rbp - 529], ymm0
	vmovups ymmword ptr [rbp - 561], ymm0
	mov qword ptr [rbp - 576], rdx
	movabs rdx, -4395513235338035361
	lea r9d, [rax + 117956464]
	mov qword ptr [rbp - 569], rdx
	lea edx, [rax + 117948880]
	lea rcx, [rdi + 28606]
	lea r10, [rdi + 289]
	lea r11, [rdi + 476]
	mov qword ptr [rbp - 512], rcx
	mov ecx, esi
	mov qword ptr [rbp - 496], r15
	mov word ptr [rbp - 320], 64129
	mov dword ptr [rbp - 318], edx
	movabs rdx, -3689573994723138049
	mov word ptr [rbp - 314], 1397
	mov byte ptr [rbp - 312], -70
	sub ecx, ebx
	mov rbx, rsi
	lea rsi, [rdi + 266]
	lea r8d, [rcx + 96]
	mov dword ptr [rbp - 311], ecx
	mov qword ptr [rbp - 480], rdx
	mov qword ptr [rbp - 472], rsi
	mov word ptr [rbp - 307], 64129
	mov dword ptr [rbp - 305], r9d
	mov word ptr [rbp - 301], 1397
	mov byte ptr [rbp - 299], -70
	lea r9d, [rax + 118883568]
	mov rsi, rbx
	mov dword ptr [rbp - 298], r8d
	lea r8d, [rcx + 112]
	mov qword ptr [rbp - 464], rdx
	mov qword ptr [rbp - 456], r10
	mov word ptr [rbp - 294], 64129
	mov dword ptr [rbp - 292], r9d
	mov word ptr [rbp - 288], 1397
	mov byte ptr [rbp - 286], -70
	lea r9d, [rax + 116211040]
	lea r10, [rdi + 656]
	mov dword ptr [rbp - 285], r8d
	lea r8d, [rcx + 128]
	mov qword ptr [rbp - 448], rdx
	mov qword ptr [rbp - 440], r11
	mov word ptr [rbp - 281], 64129
	mov dword ptr [rbp - 279], r9d
	mov word ptr [rbp - 275], 1397
	mov byte ptr [rbp - 273], -70
	lea r9d, [rax + 116221856]
	lea r11, [rdi + 369]
	mov dword ptr [rbp - 272], r8d
	lea r8d, [rcx + 144]
	mov qword ptr [rbp - 432], rdx
	mov qword ptr [rbp - 424], r10
	mov word ptr [rbp - 268], 64129
	mov dword ptr [rbp - 266], r9d
	mov word ptr [rbp - 262], 1397
	mov byte ptr [rbp - 260], -70
	lea r9d, [rax + 117128512]
	lea r10, [rdi + 463]
	add rdi, 28576
	mov dword ptr [rbp - 259], r8d
	lea r8d, [rcx + 160]
	mov qword ptr [rbp - 416], rdx
	mov qword ptr [rbp - 408], r11
	mov word ptr [rbp - 255], 64129
	mov dword ptr [rbp - 253], r9d
	mov word ptr [rbp - 249], 1397
	mov byte ptr [rbp - 247], -70
	lea r9d, [rax + 117128992]
	add eax, 117048960
	mov dword ptr [rbp - 246], r8d
	lea r8d, [rcx + 176]
	mov qword ptr [rbp - 400], rdx
	mov qword ptr [rbp - 392], r10
	mov word ptr [rbp - 242], 64129
	mov dword ptr [rbp - 240], r9d
	mov word ptr [rbp - 236], 1397
	mov byte ptr [rbp - 234], -70
	add ecx, 192
	mov dword ptr [rbp - 233], r8d
	mov qword ptr [rbp - 384], rdx
	mov qword ptr [rbp - 376], rdi
	mov edi, dword ptr [rip + pid]
	mov word ptr [rbp - 229], 64129
	mov dword ptr [rbp - 227], eax
	mov word ptr [rbp - 223], 1397
	mov byte ptr [rbp - 221], -70
	mov dword ptr [rbp - 220], ecx
	lea rdx, [rbp - 576]
	mov ecx, 512
	mov word ptr [rbp - 216], 9727
	mov dword ptr [rbp - 214], 4294967010
	mov qword ptr [rbp - 504], r13
	vzeroupper
	call write_game_memory
	lea r12, [rip + aThePageOfTheSc]
	test eax, eax
	jne .L19af0
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 1136]
	mov rsi, rbx
	mov ecx, 512
	call read_game_memory
	test eax, eax
	jne .L19af0
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 1136]
	mov edx, 512
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L19af0
	mov r12, qword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, r15
	lea rdx, [r12 + 256]
	call write_hook_slot
	test eax, eax
	je .L19b08
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 624]
	mov rsi, r14
	mov ecx, 8
	mov qword ptr [rbp - 624], r15
	call write_game_memory
	dec dword ptr [rip + installed_hook_count]
	lea r12, [rip + aTheScriptInter_0]
	jmp .L19af0
.L19a18:
	mov eax, r15d
	and eax, 16383
	cmp eax, 1024
	jne .L19ae0
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 576]
	mov rsi, r15
	mov ecx, 57
	call read_game_memory
	test eax, eax
	jne .L19ae0
	mov edi, dword ptr [rip + pid]
	lea r13, [r15 - 1008]
	lea rdx, [rbp - 1136]
	mov ecx, 6
	mov rsi, r13
	call read_game_memory
	test eax, eax
	jne .L19ae0
	movabs rax, -4560441058906746743
	movabs rcx, 976516686734623976
	xor rax, qword ptr [rbp - 576]
	xor rcx, qword ptr [rbp - 573]
	or rcx, rax
	jne .L19ae0
	mov eax, 9727
	xor eax, dword ptr [rbp - 533]
	movzx ecx, word ptr [rbp - 529]
	or ecx, eax
	jne .L19ae0
	mov rax, qword ptr [rip + game_image_base]
	lea rcx, [rax + 20534256]
	cmp qword ptr [rbp - 527], rcx
	jne .L19ae0
	mov ecx, 9727
	xor ecx, dword ptr [rbp - 1136]
	movzx edx, word ptr [rbp - 1132]
	or edx, ecx
	je .L195e5
.L19ae0:
	lea r12, [rip + aAnotherModSits]
	jmp .L19af0
.L19ae9:
	lea r12, [rip + aTheGameCountsI]
.L19af0:
	mov rax, r12
	add rsp, 1096
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L19b08:
	mov rax, qword ptr [rip + game_image_base]
	mov rdx, qword ptr [rip + next_hook_entry_address]
	add r12, 104
	lea rbx, [rbp - 608]
	mov r13d, 16
	lea r14, [rip + hooks_pointer_a347f0]
	mov r15, r12
	xor r12d, r12d
	jmp .L19b9c
.L19b36:
	mov esi, 32
	mov rdi, rbx
	lea rdx, [rip + aS]
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rip + next_hook_entry_address]
	lea rdx, [rbp - 624]
	mov ecx, 48
	call write_game_memory
	mov rdx, qword ptr [rip + next_hook_entry_address]
	mov rax, qword ptr [rip + game_image_base]
	add rdx, 48
	mov qword ptr [rip + next_hook_entry_address], rdx
.L19b87:
	add r15, 16
	add r13, 24
	cmp r13, 184
	je .L19af0
.L19b9c:
	mov rsi, qword ptr [r13 + r14]
	mov rcx, qword ptr [r13 + r14 - 16]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 624], r15
	add rsi, rax
	mov qword ptr [rbp - 616], rsi
	vmovups ymmword ptr [rbx], ymm0
	test rdx, rdx
	jne .L19b36
	xor edx, edx
	jmp .L19b87
	int3
	int3
	int3
	int3
	.size hook_script_interpreter, . - hook_script_interpreter
.endif

// Redirects a list of the game's data pointers to the menu after checking each original value.
.ifndef FROM_C_install_data_hooks
	.section .text.install_data_hooks,"ax",@progbits
	.globl install_data_hooks
	.type install_data_hooks,@function
install_data_hooks:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	lea rax, [rip + aGdUpdateHook]
	mov r15d, 32
	lea rbx, [rip + hooks_pointer_a348b0]
	lea r13, [rbp - 120]
	mov qword ptr [rbp - 72], rdi
	mov dword ptr [rbp - 44], 0
	jmp .L19c41
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L19c10:
	mov rsi, qword ptr [rbp - 56]
	lea rdi, [rip + aDataHookS0xLxH]
	mov rdx, r12
	mov r8, r14
	xor eax, eax
	call log_printf
.L19c28:
	mov rax, qword ptr [r15 + rbx]
	add r15, 32
	lea r13, [rbp - 120]
	cmp r15d, 224
	je .L19de4
.L19c41:
	mov r14, qword ptr [rip + game_image_base]
	mov r12, qword ptr [r15 + rbx - 16]
	mov edi, dword ptr [rip + pid]
	mov rdx, r13
	mov ecx, 8
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 120], 0
	add r12, r14
	add r14, qword ptr [r15 + rbx - 8]
	mov rsi, r12
	vzeroupper
	call read_game_memory
	mov rcx, qword ptr [rbp - 120]
	cmp rcx, r14
	jne .L19c10
	movsxd rax, dword ptr [rip + installed_hook_count]
	mov rbx, qword ptr [r15 + rbx - 24]
	add rbx, qword ptr [rbp - 72]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + hook_slot_backups]
	mov rsi, r12
	mov qword ptr [rbp - 64], 0
	lea ecx, [rax + 1]
	shl rax, 4
	mov qword ptr [rax + rdx], r12
	mov qword ptr [rax + rdx + 8], r14
	mov dword ptr [rip + installed_hook_count], ecx
	mov rdx, r13
	mov ecx, 8
	mov qword ptr [rbp - 120], rbx
	call write_game_memory
	test eax, eax
	je .L19cdb
	xor r8d, r8d
	jmp .L19cfa
.L19cdb:
	mov edi, dword ptr [rip + pid]
	mov rsi, r12
	lea rdx, [rbp - 64]
	mov ecx, 8
	call read_game_memory
	mov r8, qword ptr [rbp - 64]
	test eax, eax
	je .L19d45
.L19cfa:
	lea rdi, [rip + aHookSlot0xLx0x]
	mov rsi, r12
	mov rdx, r14
	mov rcx, rbx
	lea r9, [rip + aFailed_0]
	xor eax, eax
	call log_printf
.L19d18:
	mov edi, dword ptr [rip + pid]
	mov rsi, r12
	lea rdx, [rbp - 120]
	mov ecx, 8
	mov qword ptr [rbp - 120], r14
	call write_game_memory
	dec dword ptr [rip + installed_hook_count]
	lea rbx, [rip + hooks_pointer_a348b0]
	jmp .L19c28
.L19d45:
	cmp r8, rbx
	lea r9, [rip + aFailed_0]
	lea rax, [rip + byte_a816a4]
	lea rdi, [rip + aHookSlot0xLx0x]
	mov rsi, r12
	mov rdx, r14
	mov rcx, rbx
	mov r13, r8
	cmove r9, rax
	xor eax, eax
	call log_printf
	cmp r13, rbx
	jne .L19d18
	cmp qword ptr [rip + next_hook_entry_address], 0
	lea rdi, [rbp - 104]
	lea rbx, [rip + hooks_pointer_a348b0]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 120], r12
	mov qword ptr [rbp - 112], r14
	vmovups ymmword ptr [rdi], ymm0
	je .L19ddc
	mov rcx, qword ptr [rbp - 56]
	mov esi, 32
	lea rdx, [rip + aS]
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rip + next_hook_entry_address]
	lea rdx, [rbp - 120]
	mov ecx, 48
	call write_game_memory
	add qword ptr [rip + next_hook_entry_address], 48
.L19ddc:
	inc dword ptr [rbp - 44]
	jmp .L19c28
.L19de4:
	mov esi, dword ptr [rbp - 44]
	lea rdi, [rip + aDataHooksDOfDI]
	mov edx, 6
	mov ecx, 7
	xor eax, eax
	vzeroupper
	call log_printf
	add rsp, 88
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
	.size install_data_hooks, . - install_data_hooks
.endif

// Uses a hook's known place or moves it to free space if another mod sits there.
.ifndef FROM_C_choose_hook_location
	.section .text.choose_hook_location,"ax",@progbits
	.globl choose_hook_location
	.type choose_hook_location,@function
choose_hook_location:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1048
	mov r14, rdi
	cmp rsi, qword ptr [rip + game_image_base]
	jne .L19ef8
	lea rdi, [rip + aHookSItsPlaceI]
	mov rsi, r14
	xor eax, eax
	xor ebx, ebx
	call log_printf
	jmp .L19ff6
.L19ef8:
	mov r15, rsi
	mov rdi, rsi
	xor esi, esi
	mov r12d, ecx
	mov r13, rdx
	call patch_game_code
	cmp eax, 2
	jae .L19f18
	mov rbx, r15
	jmp .L19ff6
.L19f18:
	mov rbx, qword ptr [rip + hook_trampoline_address]
	cmp r12d, 513
	setl cl
	test rbx, rbx
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L19fde
	movsxd rcx, r12d
	mov qword ptr [rbp - 56], rcx
	add rcx, rbx
	mov qword ptr [rbp - 48], rcx
	cmp rcx, qword ptr [rip + long_369a9b8]
	ja .L19fde
	lea rdi, [rbp - 576]
	mov rsi, r13
	mov edx, r12d
	mov rcx, r15
	mov r8, rbx
	xor r9d, r9d
	push 0
	push 0
	mov r13d, eax
	call copy_code_relocated
	add rsp, 16
	mov edi, dword ptr [rip + pid]
	mov rsi, rbx
	lea rdx, [rbp - 576]
	mov ecx, r12d
	call write_game_memory
	mov ecx, eax
	mov eax, r13d
	test ecx, ecx
	jne .L19fde
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 1088]
	mov rsi, rbx
	mov ecx, r12d
	call read_game_memory
	mov ecx, eax
	mov eax, r13d
	test ecx, ecx
	jne .L19fde
	mov rdx, qword ptr [rbp - 56]
	lea rdi, [rbp - 1088]
	lea rsi, [rbp - 576]
	call qword ptr [rip + memcmp_ptr]
	mov ecx, eax
	mov eax, r13d
	test ecx, ecx
	je .L1a00b
.L19fde:
	mov ecx, eax
	lea rdi, [rip + aHookSItsPlace0]
	mov rsi, r14
	mov rdx, r15
	xor eax, eax
	xor ebx, ebx
	call log_printf
.L19ff6:
	mov rax, rbx
	add rsp, 1048
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1a00b:
	mov rcx, qword ptr [rbp - 48]
	lea rdi, [rip + aHookSAnotherMo]
	mov rsi, r14
	mov rdx, r15
	mov r8, rbx
	add rcx, 15
	and rcx, -16
	mov qword ptr [rip + hook_trampoline_address], rcx
	mov ecx, eax
	xor eax, eax
	call log_printf
	jmp .L19ff6
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size choose_hook_location, . - choose_hook_location
.endif

// Turns one VI-Patch on or off by writing its code pieces and returns its state.
.ifndef FROM_C_apply_vipatch
	.section .text.apply_vipatch,"ax",@progbits
	.globl apply_vipatch
	.type apply_vipatch,@function
apply_vipatch:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov eax, edi
	mov r13d, esi
	mov r14d, edi
	lea r15, [rip + hooks_pointer_a34990]
	lea rbx, [rax + 2*rax]
	mov qword ptr [rbp - 136], rax
	test esi, esi
	je .L1a28a
	mov r12, rbx
	shl r12, 4
	add r12, r15
	cmp r14d, 1
	jne .L1a21e
	mov rsi, qword ptr [rip + game_image_base]
	mov r15d, dword ptr [r12 + 32]
	add rsi, qword ptr [r12 + 24]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 88]
	mov ecx, r15d
	call read_game_memory
	test eax, eax
	je .L1a204
	mov eax, 4294967295
	jmp .L1a548
.L1a204:
	mov rsi, qword ptr [r12 + 40]
	movsxd rdx, r15d
	lea rdi, [rbp - 88]
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L1a543
.L1a21e:
	mov eax, 1792
	lea r15, [rip + hooks_pointer_a34990]
	bt eax, r14d
	jae .L1a28a
	mov rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	mov eax, 247230464
	lea rdx, [rbp - 88]
	mov ecx, 8
	mov qword ptr [rbp - 88], 0
	add rsi, rax
	call read_game_memory
	cmp qword ptr [rbp - 88], 0
	je .L1a28a
	mov edx, 247230464
	add rdx, qword ptr [rip + game_image_base]
	mov rsi, qword ptr [r12]
	lea rdi, [rip + aSLeftOutItsSta]
	xor eax, eax
	call log_printf
	mov eax, 2
	jmp .L1a548
.L1a28a:
	shl rbx, 4
	mov dword ptr [rbp - 44], 0
	mov dword ptr [rbp - 52], r13d
	lea rax, [r15 + rbx]
	mov qword ptr [rbp - 128], rax
	mov eax, dword ptr [rbx + r15 + 8]
	mov r15, qword ptr [rbx + r15 + 16]
	mov ebx, eax
	mov eax, 1
	mov qword ptr [rbp - 96], r15
	shlx ecx, eax, r14d
	cmp ebx, 2
	mov eax, 1
	mov dword ptr [rbp - 48], ebx
	cmovge eax, ebx
	and ecx, 1536
	xor esi, esi
	xor r12d, r12d
	xor r14d, r14d
	mov qword ptr [rbp - 120], rax
	xor eax, eax
	mov dword ptr [rbp - 100], ecx
	jmp .L1a30f
.L1a2e2:
	mov r13d, dword ptr [rbp - 52]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1a2f0:
	mov ebx, dword ptr [rbp - 48]
	mov eax, dword ptr [rbp - 76]
	mov rsi, qword ptr [rbp - 64]
	mov r14d, dword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 96]
.L1a302:
	inc rsi
	cmp rsi, qword ptr [rbp - 120]
	je .L1a4b6
.L1a30f:
	mov ecx, esi
	mov qword ptr [rbp - 64], rsi
	not ecx
	add ecx, ebx
	test r13d, r13d
	cmovne ecx, esi
	movsxd r8, ecx
	shl r8, 5
	add r8, r15
	test r13d, r13d
	je .L1a380
	mov rdi, qword ptr [rip + game_image_base]
	add rdi, qword ptr [r8]
	mov rsi, qword ptr [r8 + 16]
	mov rdx, qword ptr [r8 + 24]
.L1a340:
	mov ecx, dword ptr [r8 + 8]
	call patch_game_code
	test eax, eax
	js .L1a4d1
	cmp eax, 2
	je .L1a4d1
	mov rsi, qword ptr [rbp - 64]
	mov ecx, 1
	xor edx, edx
	test eax, eax
	mov edi, 0
	sete dl
	shlx rcx, rcx, rsi
	cmovne rcx, rdi
	or r14d, edx
	or r12, rcx
	jmp .L1a302
.L1a380:
	mov dword ptr [rbp - 76], eax
	mov eax, dword ptr [rip + vipatch_applied_mask]
	mov dword ptr [rbp - 56], r14d
	mov qword ptr [rbp - 112], r12
	mov dword ptr [rbp - 104], eax
	xor eax, eax
	jmp .L1a3b1
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1a3a0:
	mov rax, qword ptr [rbp - 72]
	inc rax
	cmp rax, 22
	je .L1a440
.L1a3b1:
	mov qword ptr [rbp - 72], rax
	cmp rax, qword ptr [rbp - 136]
	je .L1a3a0
	mov eax, dword ptr [rbp - 104]
	mov rcx, qword ptr [rbp - 72]
	bt eax, ecx
	jae .L1a3a0
	mov rax, qword ptr [rbp - 72]
	lea rcx, [rip + hooks_pointer_a34990]
	mov r13, qword ptr [r8]
	lea rax, [rax + 2*rax]
	shl rax, 4
	mov r15d, dword ptr [rax + rcx + 8]
	mov r14, qword ptr [rax + rcx + 16]
	mov eax, 1
	cmp r15d, 2
	cmovl r15d, eax
	xor ebx, ebx
	shl r15, 5
	jmp .L1a409
	nop
.L1a400:
	add rbx, 32
	cmp r15, rbx
	je .L1a3a0
.L1a409:
	cmp qword ptr [r14 + rbx], r13
	jne .L1a400
	movsxd rdx, dword ptr [r14 + rbx + 8]
	cmp edx, dword ptr [r8 + 8]
	jne .L1a400
	mov rdi, qword ptr [r14 + rbx + 24]
	mov rsi, qword ptr [r8 + 24]
	mov r12, r8
	call qword ptr [rip + memcmp_ptr]
	mov r8, r12
	test eax, eax
	jne .L1a400
	mov r13d, dword ptr [rbp - 52]
	mov r12, qword ptr [rbp - 112]
	jmp .L1a2f0
.L1a440:
	mov rdx, qword ptr [r8 + 16]
	mov r12, qword ptr [rbp - 112]
	test rdx, rdx
	jne .L1a457
	cmp dword ptr [rbp - 100], 0
	jne .L1a2e2
.L1a457:
	cmp qword ptr [rbp - 64], 0
	mov r13d, dword ptr [rbp - 52]
	mov ebx, dword ptr [rbp - 48]
	mov r14d, dword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 96]
	sete al
	cmp dword ptr [rbp - 44], 0
	setne cl
	or cl, al
	jne .L1a4a3
	mov dword ptr [rbp - 44], 0
	test rdx, rdx
	jne .L1a4a3
	mov edi, 200000
	mov qword ptr [rbp - 72], r8
	call qword ptr [rip + usleep_ptr]
	mov r8, qword ptr [rbp - 72]
	mov dword ptr [rbp - 44], 1
	mov rdx, qword ptr [r8 + 16]
.L1a4a3:
	mov rdi, qword ptr [rip + game_image_base]
	add rdi, qword ptr [r8]
	mov rsi, qword ptr [r8 + 24]
	jmp .L1a340
.L1a4b6:
	mov rcx, qword ptr [rbp - 120]
	cmp ecx, ebx
	jne .L1a4d9
.L1a4be:
	test r13d, r13d
	setne al
	test r14d, r14d
	sete cl
	and cl, al
	movzx eax, cl
	jmp .L1a548
.L1a4d1:
	mov rcx, qword ptr [rbp - 64]
	cmp ecx, ebx
	je .L1a4be
.L1a4d9:
	test r13d, r13d
	je .L1a548
	test ecx, ecx
	jle .L1a548
	mov r15, qword ptr [rbp - 128]
	mov ebx, ecx
	mov r13d, eax
	lea r14, [rbx + 1]
	shl rbx, 5
	add rbx, -8
	jmp .L1a50d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1a500:
	dec r14
	add rbx, -32
	cmp r14, 1
	jbe .L1a53e
.L1a50d:
	lea eax, [r14 - 2]
	movzx eax, al
	bt r12, rax
	jae .L1a500
	mov rax, qword ptr [r15 + 16]
	mov rdi, qword ptr [rip + game_image_base]
	add rdi, qword ptr [rax + rbx - 24]
	mov rsi, qword ptr [rax + rbx]
	mov rdx, qword ptr [rax + rbx - 8]
	mov ecx, dword ptr [rax + rbx - 16]
	call patch_game_code
	jmp .L1a500
.L1a53e:
	mov eax, r13d
	jmp .L1a548
.L1a543:
	mov eax, 1
.L1a548:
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
	.size apply_vipatch, . - apply_vipatch
.endif

// Writes the menu's entry code behind the game's constants and points a slot at it.
.ifndef FROM_C_install_entry_hook
	.section .text.install_entry_hook,"ax",@progbits
	.globl install_entry_hook
	.type install_entry_hook,@function
install_entry_hook:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 544
	mov esi, 176086016
	add rsi, qword ptr [rip + game_image_base]
	mov rbx, rdi
	mov edi, dword ptr [rip + pid]
	vxorps xmm0, xmm0, xmm0
	lea rdx, [rbp - 432]
	mov ecx, 192
	vmovups ymmword ptr [rbp - 80], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 176], ymm0
	vmovups ymmword ptr [rbp - 208], ymm0
	vmovups ymmword ptr [rbp - 240], ymm0
	vzeroupper
	call read_game_memory
	lea r14, [rip + aNoRoomBehindTh]
	test eax, eax
	jne .L26cad
	lea rdi, [rbp - 432]
	lea rsi, [rbp - 240]
	mov edx, 192
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L26cad
	mov r14, qword ptr [rip + game_image_base]
	lea r12, [rbp - 576]
	lea rsi, [rip + data_b00b10]
	mov edx, 137
	mov rdi, r12
	lea r15, [r14 + 154582544]
	lea r9, [r14 + 247234176]
	mov rcx, r15
	mov r8, r15
	push -71148160
	push 20
	call copy_code_relocated
	add rsp, 16
	lea r8, [r14 + 176086048]
	lea rdi, [rbp - 208]
	mov rsi, r12
	mov edx, 137
	mov rcx, r15
	xor r9d, r9d
	push 0
	push 0
	call copy_code_relocated
	add rsp, 16
	mov rax, qword ptr [rbx + 16]
	mov edi, dword ptr [rip + pid]
	add r14, 176086016
	lea rdx, [rbp - 240]
	mov ecx, 192
	mov rsi, r14
	mov qword ptr [rbp - 224], rax
	vmovups xmm0, xmmword ptr [rbx]
	vmovaps xmmword ptr [rbp - 240], xmm0
	call write_game_memory
	lea r14, [rip + aItsCodeCouldNo]
	test eax, eax
	jne .L26cad
	mov esi, 176086016
	add rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 432]
	mov ecx, 192
	call read_game_memory
	test eax, eax
	jne .L26cad
	lea rdi, [rbp - 432]
	lea rsi, [rbp - 240]
	mov edx, 192
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L26cad
	mov edi, 176086016
	add rdi, qword ptr [rip + game_image_base]
	mov esi, 192
	mov edx, 5
	call protect_game_range
	test eax, eax
	je .L26c11
	lea r14, [rip + aItsPageCouldNo]
	jmp .L26cad
.L26c11:
	mov rax, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 40]
	mov ecx, 8
	lea rsi, [rax + 176073216]
	add rax, 176086048
	mov qword ptr [rbp - 40], rax
	call write_game_memory
	mov rsi, qword ptr [rip + game_image_base]
	test eax, eax
	jne .L26c84
	mov edi, dword ptr [rip + pid]
	add rsi, 176073216
	lea rdx, [rbp - 40]
	mov ecx, 8
	mov qword ptr [rbp - 40], 0
	call read_game_memory
	mov rsi, qword ptr [rip + game_image_base]
	lea rax, [rsi + 176086048]
	cmp qword ptr [rbp - 40], rax
	jne .L26c84
	xor r14d, r14d
	jmp .L26cad
.L26c84:
	mov rax, qword ptr [rbx]
	mov edi, dword ptr [rip + pid]
	add rsi, 176073216
	lea rdx, [rbp - 40]
	mov ecx, 8
	mov qword ptr [rbp - 40], rax
	call write_game_memory
	lea r14, [rip + aTheSlotWriteFa]
.L26cad:
	mov rax, r14
	add rsp, 544
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size install_entry_hook, . - install_entry_hook
.endif

// Finds a long enough run of zero bytes on a page to hold new code.
.ifndef FROM_C_find_free_code_gap
	.section .text.find_free_code_gap,"ax",@progbits
	.globl find_free_code_gap
	.type find_free_code_gap,@function
find_free_code_gap:
	movsxd rcx, esi
	mov eax, esi
	mov esi, edx
	xor r8d, r8d
	add rcx, rdi
	nop dword ptr [rax]
.L26cd0:
	cmp esi, r8d
	je .L26d42
	cmp byte ptr [rcx + r8], 0
	lea r8, [r8 + 1]
	je .L26cd0
	xor esi, esi
	xor r8d, r8d
	xor ecx, ecx
	xor eax, eax
	jmp .L26cfc
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L26cf0:
	inc rsi
	cmp rsi, 11520
	je .L26d18
.L26cfc:
	cmp byte ptr [rdi + rsi], 0
	je .L26cf0
	mov r9d, esi
	sub r9d, r8d
	lea r8d, [rsi + 1]
	cmp r9d, eax
	cmovg eax, r9d
	cmovg ecx, esi
	jmp .L26cf0
.L26d18:
	mov edi, 11520
	mov esi, 11520
	sub edi, r8d
	cmp edi, eax
	cmovg ecx, esi
	cmovle edi, eax
	mov eax, 4294967295
	sub ecx, edx
	add edx, 80
	and ecx, -16
	add ecx, -32
	cmp edi, edx
	cmovge eax, ecx
.L26d42:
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
	.size find_free_code_gap, . - find_free_code_gap
.endif

// Copies machine code to a new address and fixes its relative references.
.ifndef FROM_C_copy_code_relocated
	.section .text.copy_code_relocated,"ax",@progbits
	.globl copy_code_relocated
	.type copy_code_relocated,@function
copy_code_relocated:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	movsxd r13, edx
	mov r15d, edx
	mov qword ptr [rbp - 56], r9
	mov rbx, r8
	mov r14, rcx
	mov r12, rdi
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	cmp r13d, 5
	jge .L26d92
.L26d83:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L26d92:
	mov eax, r14d
	mov rcx, qword ptr [rip + game_image_base]
	add r13, r14
	mov r9d, 321
	xor r10d, r10d
	sub eax, ebx
	mov dword ptr [rbp - 44], eax
	mov eax, dword ptr [rbp + 16]
	add rax, qword ptr [rbp - 56]
	lea rdx, [rcx + 4198400]
	add rcx, 247234560
	mov qword ptr [rbp - 64], rax
	jmp .L26de0
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L26dd0:
	lea eax, [r10 + 1]
	add r10d, 6
	cmp r10d, r15d
	mov r10d, eax
	jg .L26d83
.L26de0:
	movsxd r11, r10d
	mov bl, 1
	movzx eax, byte ptr [r12 + r11]
	movzx r8d, al
	lea esi, [r8 - 131]
	cmp esi, 8
	ja .L26e00
	bt r9d, esi
	jb .L26e20
.L26e00:
	cmp r8d, 199
	je .L26e20
	cmp r8d, 255
	je .L26e20
	xor ebx, ebx
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L26e20:
	mov esi, eax
	add r11, r12
	mov r8d, 1
	and sil, -2
	cmp sil, -24
	jne .L26eb0
.L26e35:
	mov eax, r8d
	lea esi, [r10 + r8 + 4]
	movsxd rbx, dword ptr [r11 + rax]
	movsxd r8, esi
	add r8, r14
	add r8, rbx
	cmp r8, rdx
	setb sil
	cmp r8, rcx
	setae dil
	or dil, sil
	jne .L26dd0
	cmp r8, r14
	setae sil
	cmp r8, r13
	setb dil
	test sil, dil
	jne .L26dd0
	cmp r8, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp + 24]
	mov esi, 0
	lea r10d, [r10 + rax + 3]
	cmovb esi, edi
	cmp r8, qword ptr [rbp - 56]
	mov edi, 0
	cmovb esi, edi
	add ebx, dword ptr [rbp - 44]
	add ebx, esi
	mov dword ptr [r11 + rax], ebx
	jmp .L26dd0
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L26eb0:
	lea esi, [r10 + 6]
	cmp esi, r15d
	jg .L26dd0
	cmp al, 15
	jne .L26ee4
	movzx eax, byte ptr [r11 + 1]
	cmp al, -112
	setge sil
	test bl, sil
	jne .L26ef1
	mov r8d, 2
	cmp al, -113
	jg .L26dd0
	jmp .L26e35
.L26ee4:
	test bl, bl
	je .L26dd0
	movzx eax, byte ptr [r11 + 1]
.L26ef1:
	and al, -57
	mov r8d, 2
	cmp al, 5
	jne .L26dd0
	jmp .L26e35
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size copy_code_relocated, . - copy_code_relocated
.endif

// Hands a function call to the stub in the game and waits for its result.
.ifndef FROM_C_run_one_shot_call
	.section .text.run_one_shot_call,"ax",@progbits
	.globl run_one_shot_call
	.type run_one_shot_call,@function
run_one_shot_call:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov qword ptr [rbp - 128], rdi
	cmp qword ptr [rip + one_shot_call_memory], 0
	mov ebx, 4294967295
	vmovups ymm0, ymmword ptr [rsi]
	vmovups ymmword ptr [rbp - 120], ymm0
	vmovups xmm0, xmmword ptr [rsi + 32]
	mov qword ptr [rbp - 48], 1
	vmovups xmmword ptr [rbp - 88], xmm0
	mov qword ptr [rbp - 72], -1
	je .L277e5
	mov rsi, qword ptr [rip + one_shot_call_slot]
	mov edi, dword ptr [rip + pid]
	mov r14, rdx
	lea rdx, [rbp - 128]
	mov ecx, 64
	add rsi, 16
	vzeroupper
	call write_game_memory
	test eax, eax
	jne .L277e5
	mov rsi, qword ptr [rip + one_shot_call_slot]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 56]
	mov ecx, 8
	mov qword ptr [rbp - 56], 1
	add rsi, 8
	call write_game_memory
	cmp byte ptr [rip + is_ps5debug_broken], 0
	je .L277f9
.L277e0:
	call remove_one_shot_call
.L277e5:
	mov eax, ebx
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L277f9:
	mov r13, qword ptr [rip + usleep_ptr]
	xor r12d, r12d
	lea r15, [rbp - 48]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L27810:
	mov edi, 5000
	call r13
	mov rsi, qword ptr [rip + one_shot_call_slot]
	mov edi, dword ptr [rip + pid]
	mov rdx, r15
	mov ecx, 8
	add rsi, 8
	call read_game_memory
	test eax, eax
	je .L27850
	mov al, 1
	mov qword ptr [rbp - 48], 1
	jmp .L27858
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L27850:
	cmp qword ptr [rbp - 48], 0
	setne al
.L27858:
	movzx ecx, byte ptr [rip + is_ps5debug_broken]
	test cl, cl
	jne .L27873
	cmp r12d, 598
	ja .L27873
	inc r12d
	test al, al
	jne .L27810
.L27873:
	test al, al
	je .L2789c
	test cl, cl
	jne .L277e0
	lea rdi, [rip + aOneShotCallThe_3]
	xor eax, eax
	mov dword ptr [rip + menu_install_stage], 4
	call log_printf
	jmp .L277e0
.L2789c:
	mov rsi, qword ptr [rip + one_shot_call_slot]
	mov edi, dword ptr [rip + pid]
	mov rdx, r14
	mov ecx, 8
	add rsi, 72
	call read_game_memory
	test eax, eax
	jne .L277e5
	xor ebx, ebx
	cmp qword ptr [r14], -1
	sete bl
	neg ebx
	jmp .L277e5
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size run_one_shot_call, . - run_one_shot_call
.endif

// Writes an 8 byte value into the game, retrying up to a hundred times.
.ifndef FROM_C_write_game_pointer_retrying
	.section .text.write_game_pointer_retrying,"ax",@progbits
	.globl write_game_pointer_retrying
	.type write_game_pointer_retrying,@function
write_game_pointer_retrying:
	cmp byte ptr [rip + is_ps5debug_broken], 0
	mov eax, 4294967295
	jne .L34b5f
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, qword ptr [rip + usleep_ptr]
	mov rbx, rsi
	mov r14, rdi
	lea r15, [rbp - 48]
	xor r13d, r13d
.L34b10:
	mov edi, dword ptr [rip + pid]
	mov rsi, r14
	mov rdx, r15
	mov ecx, 8
	mov qword ptr [rbp - 48], rbx
	call write_game_memory
	test eax, eax
	je .L34b4f
	mov edi, 2000
	call r12
	cmp r13d, 98
	ja .L34b48
	inc r13d
	test byte ptr [rip + is_ps5debug_broken], 1
	je .L34b10
.L34b48:
	mov eax, 4294967295
	jmp .L34b51
.L34b4f:
	xor eax, eax
.L34b51:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L34b5f:
	ret
	.size write_game_pointer_retrying, . - write_game_pointer_retrying
.endif

// Switches the game's display output to 120 Hz and adjusts the frame lock.
.ifndef FROM_C_enable_120hz_output_80d60
	.section .text.enable_120hz_output_80d60,"ax",@progbits
	.globl enable_120hz_output_80d60
	.type enable_120hz_output_80d60,@function
enable_120hz_output_80d60:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	cmp dword ptr [rip + output_120hz_state_v1003], 2
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 64], xmm0
	je .L80f53
	test byte ptr [rip + data_35e73e3], 4
	je .L80f53
	mov rsi, qword ptr [rip + game_display_settings_address_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 64]
	mov ecx, 16
	add rsi, 24
	call read_game_memory_81670
	test eax, eax
	mov eax, dword ptr [rbp - 64]
	setne cl
	cmp eax, 3
	setae dl
	or dl, cl
	jne .L80f53
	cmp dword ptr [rip + output_120hz_state_v1003], 0
	je .L80e23
	test eax, eax
	je .L80e61
.L80dda:
	mov esi, dword ptr [rbp - 52]
	mov edx, dword ptr [rbp - 60]
	mov ecx, dword ptr [rbp - 56]
	lea rdi, [rip + a120HzScreenHan]
	xor eax, eax
	mov dword ptr [rip + output_120hz_state_v1003], 2
	call log_printf_7eef0
	cmp dword ptr [rbp - 64], 1
	jne .L80ecb
	cmp byte ptr [rip + is_game_code_locked_v1003], 0
	je .L80ee0
	lea rdi, [rip + a120HzOnTheFram]
.L80e19:
	call log_line_7ede0
	jmp .L80f45
.L80e23:
	mov esi, 246296576
	add rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 80]
	mov ecx, 8
	mov qword ptr [rbp - 80], 0
	call read_game_memory_81670
	cmp qword ptr [rbp - 80], 0
	jne .L80f53
	mov eax, dword ptr [rbp - 64]
	test eax, eax
	jne .L80dda
.L80e61:
	cmp dword ptr [rip + output_120hz_state_v1003], 1
	jne .L80f53
	lea rsi, [rbp - 80]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 80], 1000
	mulx rcx, rcx, qword ptr [rbp - 72]
	shr rcx, 18
	add rcx, rax
	sub rcx, qword ptr [rip + hook_wait_started_at_v1003]
	cmp rcx, 60001
	jb .L80f53
	lea rdi, [rip + a120HzTheGameDi]
	mov dword ptr [rip + output_120hz_state_v1003], 2
	call log_line_7ede0
	jmp .L80f53
.L80ecb:
	lea rdi, [rip + a120HzNotOffere]
	call log_line_7ede0
	lea rdi, [rip + a120HzIsNotAvai]
	jmp .L80f4c
.L80ee0:
	mov rdi, qword ptr [rip + game_image_base_v1003]
	mov ebx, 74809774
	lea rsi, [rip + hooks_data_b46918]
	lea rdx, [rip + hooks_data_b46919]
	mov ecx, 1
	add rdi, rbx
	call patch_game_code_85c50
	test eax, eax
	sets cl
	cmp eax, 2
	sete r12b
	or cl, r12b
	je .L80f62
.L80f18:
	add rbx, qword ptr [rip + game_image_base_v1003]
	lea rax, [rip + aOtherBytes]
	lea rdx, [rip + aAFailedWrite]
	test r12b, r12b
	lea rdi, [rip + a120HzOnButTheF]
	cmovne rdx, rax
	xor eax, eax
	mov rsi, rbx
	call log_printf_7eef0
.L80f45:
	lea rdi, [rip + a120HzOutputOn]
.L80f4c:
	xor eax, eax
	call notify_and_log_7efb0
.L80f53:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L80f62:
	mov rdi, qword ptr [rip + game_image_base_v1003]
	xor r15d, r15d
	test eax, eax
	mov ebx, 74809800
	lea rsi, [rip + hooks_data_b46928]
	lea rdx, [rip + hooks_data_b46929]
	mov ecx, 1
	sete r15b
	add rdi, rbx
	call patch_game_code_85c50
	test eax, eax
	mov r13d, 1
	sets cl
	cmp eax, 2
	sete r12b
	or cl, r12b
	jne .L810e4
	mov rdi, qword ptr [rip + game_image_base_v1003]
	xor ecx, ecx
	test eax, eax
	mov ebx, 143201742
	lea rsi, [rip + hooks_data_b46938]
	lea rdx, [rip + hooks_data_b46939]
	sete cl
	lea r15d, [r15 + 2*rcx]
	mov ecx, 1
	add rdi, rbx
	call patch_game_code_85c50
	test eax, eax
	mov r13d, 2
	sets cl
	cmp eax, 2
	sete r12b
	or cl, r12b
	jne .L810e4
	mov rdi, qword ptr [rip + game_image_base_v1003]
	xor ecx, ecx
	test eax, eax
	mov ebx, 143201768
	lea rsi, [rip + hooks_data_b46948]
	lea rdx, [rip + hooks_data_b46949]
	sete cl
	lea r15d, [r15 + 4*rcx]
	mov ecx, 1
	add rdi, rbx
	call patch_game_code_85c50
	test eax, eax
	mov r13d, 3
	sets cl
	cmp eax, 2
	sete r12b
	or cl, r12b
	jne .L810e4
	mov rdi, qword ptr [rip + game_image_base_v1003]
	xor ecx, ecx
	test eax, eax
	mov ebx, 143224892
	lea rsi, [rip + hooks_data_b46958]
	lea rdx, [rip + hooks_data_b46959]
	sete cl
	lea r15d, [r15 + 8*rcx]
	mov ecx, 1
	add rdi, rbx
	call patch_game_code_85c50
	test eax, eax
	mov r13d, 4
	sets cl
	cmp eax, 2
	sete r12b
	or cl, r12b
	jne .L810e4
	mov rdi, qword ptr [rip + game_image_base_v1003]
	xor r14d, r14d
	test eax, eax
	mov ebx, 143224919
	lea rsi, [rip + hooks_data_b46968]
	lea rdx, [rip + hooks_data_b46969]
	mov ecx, 1
	sete r13b
	add rdi, rbx
	call patch_game_code_85c50
	test eax, eax
	sets cl
	cmp eax, 2
	sete r12b
	or cl, r12b
	je .L81139
	mov r14b, r13b
	mov r13d, 5
	shl r14d, 4
	or r14d, r15d
	mov r15d, r14d
.L810e4:
	mov eax, r13d
	lea rcx, [rip + hooks_pointer_b46910]
	shl eax, 4
	lea r14, [rax + rcx - 8]
	jmp .L81112
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L81100:
	lea rax, [r13 + 1]
	add r14, -16
	cmp rax, 1
	jbe .L80f18
.L81112:
	dec r13
	bt r15d, r13d
	jae .L81100
	mov rdi, qword ptr [rip + game_image_base_v1003]
	add rdi, qword ptr [r14 - 8]
	lea rsi, [r14 + 1]
	mov rdx, r14
	mov ecx, 1
	call patch_game_code_85c50
	jmp .L81100
.L81139:
	mov esi, 246252072
	add rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 80]
	mov ecx, 1
	mov byte ptr [rbp - 80], -1
	call write_game_memory_83b50
	xor ecx, ecx
	test eax, eax
	lea rdi, [rip + a120HzOnFrameLo]
	sete cl
	mov dword ptr [rip + is_120hz_patch_applied_v1003], ecx
	jmp .L80e19
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size enable_120hz_output_80d60, . - enable_120hz_output_80d60
.endif

// Applies the saved VI-Patches one by one and logs each result.
.ifndef FROM_C_apply_saved_vipatches_81180
	.section .text.apply_saved_vipatches_81180,"ax",@progbits
	.globl apply_saved_vipatches_81180
	.type apply_saved_vipatches_81180,@function
apply_saved_vipatches_81180:
	cmp byte ptr [rip + is_game_code_locked_v1003], 0
	jne .L81305
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, dword ptr [rip + vipatch_config_mask_v1003]
	mov ebx, edi
	test eax, 4294961151
	je .L81217
	mov ecx, dword ptr [rip + vipatch_unsafe_mask_v1003]
	andn ecx, ecx, ebx
	and ecx, eax
	and ecx, 4194239
	je .L81217
	cmp qword ptr [rip + vipatch_applying_since_v1003], 0
	jne .L811d8
	lea rdi, [rip + aDataLeonidaCon_4]
	call increment_counter_file_81f90
.L811d8:
	lea rsi, [rbp - 56]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 56], 1000
	mulx rcx, rcx, qword ptr [rbp - 48]
	shr rcx, 18
	add rcx, rax
	mov eax, dword ptr [rip + vipatch_config_mask_v1003]
	or rcx, 1
	mov qword ptr [rip + vipatch_applying_since_v1003], rcx
.L81217:
	lea r12, [rip + hooks_pointer_a37de0]
	mov r13d, 1
	xor r15d, r15d
	jmp .L81260
.L81229:
	or dword ptr [rip + vipatch_failed_mask_v1003], r14d
	mov rsi, qword ptr [r12]
.L81234:
	lea rdx, [rip + aAlreadyThereAn]
.L8123b:
	lea rdi, [rip + aViPatchesSaved_0]
	xor eax, eax
	call log_printf_7eef0
	mov eax, dword ptr [rip + vipatch_config_mask_v1003]
.L8124f:
	inc r15
	add r12, 48
	cmp r15, 22
	je .L812f7
.L81260:
	mov ecx, ebx
	and ecx, eax
	bt ecx, r15d
	jae .L8124f
	mov ecx, dword ptr [rip + vipatch_unsafe_mask_v1003]
	shlx r14d, r13d, r15d
	test ecx, r14d
	jne .L8124f
	or ecx, r14d
	mov edi, r15d
	mov esi, 1
	mov dword ptr [rip + vipatch_unsafe_mask_v1003], ecx
	call apply_vipatch_86d50
	test r14d, 4177920
	sete cl
	cmp eax, 2
	setb dl
	and dl, cl
	cmp dl, 1
	jne .L812bd
	or dword ptr [rip + vipatch_applied_mask_v1003], r14d
	cmp eax, 1
	je .L81229
	mov rsi, qword ptr [r12]
	jmp .L812df
.L812bd:
	mov rsi, qword ptr [r12]
	test eax, eax
	je .L812df
	cmp eax, 1
	je .L81234
	cmp eax, 2
	jne .L812eb
	lea rdx, [rip + aOtherBytesTher_0]
	jmp .L8123b
.L812df:
	lea rdx, [rip + aApplied]
	jmp .L8123b
.L812eb:
	lea rdx, [rip + aWriteFailed_0]
	jmp .L8123b
.L812f7:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L81305:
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
	.size apply_saved_vipatches_81180, . - apply_saved_vipatches_81180
.endif

// Places a stub in the game and redirects the pad import so one function can be called.
.ifndef FROM_C_prepare_one_shot_call_82040
	.section .text.prepare_one_shot_call_82040,"ax",@progbits
	.globl prepare_one_shot_call_82040
	.type prepare_one_shot_call_82040,@function
prepare_one_shot_call_82040:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 488
	cmp dword ptr [rip + menu_install_stage_v1003], 4
	mov qword ptr [rbp - 56], 0
	je .L826bf
	lea r13, [rip + hooks_data_10ea3d0]
	mov dword ptr [rip + menu_install_stage_v1003], 6
	vmovups ymm0, ymmword ptr [r13]
	vmovups ymm2, ymmword ptr [r13 + 44]
	vmovups ymm1, ymmword ptr [r13 + 32]
	vmovups ymmword ptr [rbp - 100], ymm2
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 112], ymm1
	movzx eax, word ptr [rbp - 141]
	movzx ecx, byte ptr [rbp - 139]
	xor eax, 36168
	xor ecx, 29
	or cx, ax
	jne .L821f1
	cmp word ptr [rbp - 74], 9727
	jne .L821f1
	cmp byte ptr [rip + is_game_code_locked_v1003], 1
	mov qword ptr [rbp - 48], rdi
	jne .L82207
	mov rax, qword ptr [rip + game_image_base_v1003]
	mov ebx, 4294967295
	lea rsi, [rax + 246296576]
	lea rcx, [rax + 246296832]
	add rax, 246300672
	mov qword ptr [rip + one_shot_call_slot_v1003], rsi
	cmp rcx, rax
	ja .L82347
	mov r14, qword ptr [rip + memcmp_ptr]
	lea r15, [rbp - 528]
	lea r12, [rbp - 144]
.L8211f:
	vmovups ymm0, ymmword ptr [r13]
	vmovups ymm1, ymmword ptr [r13 + 32]
	lea rax, [rsi + 128]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rdx, r15
	mov ecx, 256
	mov qword ptr [rip + one_shot_call_code_address_v1003], rax
	mov rax, qword ptr [r13 + 64]
	mov qword ptr [rbp - 80], rax
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 112], ymm1
	mov dword ptr [rbp - 138], 4294967158
	mov dword ptr [rbp - 72], 4294967092
	vzeroupper
	call read_game_memory_81670
	test eax, eax
	jne .L82347
	mov edx, 76
	lea rdi, [rbp - 400]
	mov rsi, r12
	call r14
	test eax, eax
	je .L8279f
	xor eax, eax
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L821a0:
	cmp eax, 256
	je .L82345
	cmp byte ptr [rbp + rax - 528], 0
	lea rax, [rax + 1]
	je .L821a0
	mov rax, qword ptr [rip + one_shot_call_slot_v1003]
	mov rcx, qword ptr [rip + game_image_base_v1003]
	mov edx, 246300672
	lea rsi, [rax + 256]
	add rax, 512
	add rcx, rdx
	mov qword ptr [rip + one_shot_call_slot_v1003], rsi
	cmp rax, rcx
	jbe .L8211f
	jmp .L82347
.L821f1:
	lea rdi, [rip + aOneShotCallThi]
	xor eax, eax
	vzeroupper
	call log_printf_7eef0
	jmp .L826bf
.L82207:
	mov rsi, qword ptr [rip + game_image_base_v1003]
	vmovups ymm0, ymmword ptr [r13]
	vmovups ymm1, ymmword ptr [r13 + 32]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea r14, [rip + one_shot_original_code_v1003]
	mov ecx, 11520
	lea rax, [rsi + 153922848]
	lea rdx, [rsi + 239078528]
	add rsi, 153916160
	mov qword ptr [rip + one_shot_call_code_address_v1003], rax
	mov rax, qword ptr [r13 + 64]
	mov qword ptr [rip + one_shot_call_slot_v1003], rdx
	mov rdx, r14
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 112], ymm1
	mov qword ptr [rbp - 80], rax
	mov dword ptr [rbp - 138], 85155670
	mov dword ptr [rbp - 72], 85155604
	vzeroupper
	call read_game_memory_81670
	mov ebx, 4294967295
	test eax, eax
	jne .L82347
	lea rdi, [rip + hooks_data_4483970]
	lea rsi, [rbp - 144]
	mov edx, 76
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L823ec
	mov rsi, qword ptr [rip + one_shot_call_slot_v1003]
	mov rcx, qword ptr [rip + game_image_base_v1003]
	mov r12d, 239090560
	lea rax, [rsi + 128]
	add rcx, r12
	cmp rax, rcx
	ja .L82347
	lea r15, [rbp - 272]
.L822d8:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rdx, r15
	mov ecx, 128
	call read_game_memory_81670
	test eax, eax
	jne .L82347
	xor eax, eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L82300:
	cmp eax, 128
	je .L82403
	cmp byte ptr [rbp + rax - 272], 0
	lea rax, [rax + 1]
	je .L82300
	mov rcx, qword ptr [rip + game_image_base_v1003]
	mov rax, qword ptr [rip + one_shot_call_slot_v1003]
	lea rsi, [rax + 256]
	add rax, 384
	add rcx, r12
	mov qword ptr [rip + one_shot_call_slot_v1003], rsi
	cmp rax, rcx
	jbe .L822d8
	jmp .L82347
.L82345:
	xor ebx, ebx
.L82347:
	cmp byte ptr [rip + is_ps5debug_broken_v1003], 0
	jne .L826bf
	cmp ebx, 1
	jne .L823ab
.L82359:
	mov rsi, qword ptr [rip + one_shot_call_slot_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 56]
	mov ecx, 8
	add rsi, 8
	vzeroupper
	call read_game_memory_81670
	test eax, eax
	jne .L826bf
	cmp qword ptr [rbp - 56], 2
	jne .L82468
	lea rdi, [rip + aOneShotCallThe]
	xor eax, eax
	call log_printf_7eef0
	mov dword ptr [rip + menu_install_stage_v1003], 4
	jmp .L826bf
.L823ab:
	mov rsi, qword ptr [rip + game_image_base_v1003]
	test ebx, ebx
	js .L823bd
	xor ebx, ebx
	jmp .L82471
.L823bd:
	mov rdx, rsi
	add rsi, 153916160
	lea rdi, [rip + aOneShotCallNoR]
	lea rax, [rdx + 239078528]
	add rdx, 246296576
	cmp byte ptr [rip + is_game_code_locked_v1003], 0
	cmove rdx, rax
	jmp .L82696
.L823ec:
	cmp byte ptr [rip + is_ps5debug_broken_v1003], 0
	mov eax, 4294967295
	je .L82359
	jmp .L826c4
.L82403:
	xor eax, eax
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L82410:
	cmp eax, 96
	je .L826d9
	cmp byte ptr [rax + r14 + 6688], 0
	lea rax, [rax + 1]
	je .L82410
	xor edx, edx
	xor esi, esi
	xor eax, eax
	xor ecx, ecx
	jmp .L82450
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L82440:
	inc rdx
	cmp rdx, 11520
	je .L826e0
.L82450:
	cmp byte ptr [rdx + r14], 0
	je .L82440
	mov edi, edx
	sub edi, esi
	lea esi, [rdx + 1]
	cmp edi, ecx
	cmovg ecx, edi
	cmovg eax, edx
	jmp .L82440
.L82468:
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov bl, 1
.L82471:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	add rsi, 175401080
	lea rdx, [rbp - 528]
	mov ecx, 8
	mov qword ptr [rbp - 528], 0
	vzeroupper
	call read_game_memory_81670
	mov rsi, qword ptr [rbp - 528]
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [rbp - 56], rsi
	cmp rsi, rdx
	jne .L8268f
	mov qword ptr [rip + one_shot_call_memory_v1003], rdx
	mov byte ptr [rip + is_one_shot_call_installed_v1003], 1
	test bl, bl
	je .L824f1
	mov rsi, qword ptr [rip + one_shot_call_slot_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + hooks_data_b469d0]
	mov ecx, 120
	add rsi, 8
	call write_game_memory_83b50
	test eax, eax
	jne .L826ac
.L824f1:
	mov rax, qword ptr [rbp - 48]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rip + one_shot_call_slot_v1003]
	lea rdx, [rbp - 528]
	mov ecx, 8
	mov qword ptr [rbp - 528], rax
	call write_game_memory_83b50
	test eax, eax
	jne .L826ac
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rip + one_shot_call_code_address_v1003]
	lea rdx, [rbp - 144]
	mov ecx, 76
	call write_game_memory_83b50
	test eax, eax
	jne .L826ac
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rip + one_shot_call_code_address_v1003]
	lea rdx, [rbp - 528]
	mov ecx, 76
	call read_game_memory_81670
	test eax, eax
	jne .L826ac
	lea rdi, [rbp - 528]
	lea rsi, [rbp - 144]
	mov edx, 76
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L826ac
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rip + one_shot_call_slot_v1003]
	lea rdx, [rbp - 272]
	mov ecx, 8
	mov qword ptr [rbp - 272], 0
	call read_game_memory_81670
	mov rax, qword ptr [rbp - 48]
	cmp qword ptr [rbp - 272], rax
	jne .L826ac
	mov esi, 175401080
	add rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 272]
	mov ecx, 8
	mov qword ptr [rbp - 272], 0
	call read_game_memory_81670
	mov rax, qword ptr [rbp - 48]
	cmp qword ptr [rbp - 272], rax
	jne .L826ac
	cmp byte ptr [rip + is_game_code_locked_v1003], 1
	mov dword ptr [rip + one_shot_call_old_protection_v1003], 0
	jne .L827cb
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rip + one_shot_call_slot_v1003]
	lea rdx, [rbp - 272]
	xor ecx, ecx
	mov dword ptr [rbp - 272], 0
	call find_game_memory_map_80930
	test eax, eax
	jle .L82678
	mov r14d, dword ptr [rbp - 272]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rip + one_shot_call_slot_v1003]
	mov edx, 256
	mov r15d, r14d
	or r15d, 4
	mov ecx, r15d
	call set_game_memory_protection_83190
	test eax, eax
	je .L827a9
.L82678:
	mov rsi, qword ptr [rip + one_shot_call_slot_v1003]
	lea rdi, [rip + aOneShotCall0xL]
	xor eax, eax
	call log_printf_7eef0
	jmp .L826ba
.L8268f:
	lea rdi, [rip + aOneShotCallThe_0]
.L82696:
	xor eax, eax
	vzeroupper
	call log_printf_7eef0
	mov dword ptr [rip + menu_install_stage_v1003], 3
	jmp .L826bf
.L826ac:
	lea rdi, [rip + aOneShotCallNot]
	xor eax, eax
	call log_printf_7eef0
.L826ba:
	call remove_one_shot_call_82ac0
.L826bf:
	mov eax, 4294967295
.L826c4:
	add rsp, 488
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L826d9:
	mov ecx, 6688
	jmp .L8270e
.L826e0:
	mov edx, 11520
	and eax, -16
	sub edx, esi
	add eax, -128
	cmp edx, ecx
	cmovle edx, ecx
	mov ecx, 11392
	cmovle ecx, eax
	cmp edx, 176
	jl .L82347
	test ecx, ecx
	js .L82347
.L8270e:
	mov rdx, qword ptr [rip + game_image_base_v1003]
	mov eax, ecx
	vmovups ymm0, ymmword ptr [r13]
	vmovups ymm1, ymmword ptr [r13 + 32]
	mov r8, qword ptr [rip + one_shot_call_slot_v1003]
	xor ebx, ebx
	lea rcx, [rdx + rax + 153916160]
	mov rax, qword ptr [r13 + 64]
	mov rdi, r8
	mov qword ptr [rip + one_shot_call_code_address_v1003], rcx
	mov qword ptr [rbp - 80], rax
	mov eax, r8d
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 112], ymm1
	sub eax, ecx
	lea esi, [rax - 10]
	add eax, -76
	mov dword ptr [rbp - 138], esi
	mov dword ptr [rbp - 72], eax
	lea rsi, [rdx + 153922848]
	mov rax, rcx
	add rdx, 239078528
	xor rax, rsi
	xor rdi, rdx
	or rdi, rax
	je .L82347
	lea rdi, [rip + aOneShotCallAno]
	xor eax, eax
	xor ebx, ebx
	vzeroupper
	call log_printf_7eef0
	jmp .L82347
.L8279f:
	mov ebx, 1
	jmp .L82347
.L827a9:
	mov rsi, qword ptr [rip + one_shot_call_slot_v1003]
	lea rdi, [rip + aOneShotCallInT]
	mov edx, r14d
	mov ecx, r15d
	xor eax, eax
	mov dword ptr [rip + one_shot_call_old_protection_v1003], r14d
	call log_printf_7eef0
.L827cb:
	mov edi, 175401080
	add rdi, qword ptr [rip + game_image_base_v1003]
	mov rdx, qword ptr [rip + one_shot_call_code_address_v1003]
	mov rsi, qword ptr [rbp - 48]
	mov byte ptr [rip + is_one_shot_call_installed_v1003], 0
	call write_hook_slot_85af0
	test eax, eax
	jne .L826ba
	xor eax, eax
	mov dword ptr [rip + menu_install_stage_v1003], 0
	jmp .L826c4
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size prepare_one_shot_call_82040, . - prepare_one_shot_call_82040
.endif

// Restores the pad import, clears the stub and resets the page rights.
.ifndef FROM_C_remove_one_shot_call_82ac0
	.section .text.remove_one_shot_call_82ac0,"ax",@progbits
	.globl remove_one_shot_call_82ac0
	.type remove_one_shot_call_82ac0,@function
remove_one_shot_call_82ac0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, qword ptr [rip + one_shot_call_memory_v1003]
	mov qword ptr [rbp - 56], 2
	test r14, r14
	je .L82c1c
	cmp byte ptr [rip + is_one_shot_call_installed_v1003], 0
	je .L82b7c
.L82af6:
	mov rsi, qword ptr [rip + one_shot_call_slot_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 56]
	mov ecx, 8
	add rsi, 8
	call read_game_memory_81670
	test eax, eax
	jne .L82c1c
	mov rax, qword ptr [rbp - 56]
	test rax, rax
	je .L82c2b
	cmp rax, 1
	jne .L82b57
	mov rsi, qword ptr [rip + one_shot_call_slot_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 48]
	mov ecx, 8
	mov qword ptr [rbp - 48], 0
	add rsi, 8
	call write_game_memory_83b50
.L82b57:
	lea rdi, [rip + aOneShotCallThe_1]
	xor eax, eax
	call log_printf_7eef0
.L82b65:
	mov qword ptr [rip + one_shot_call_memory_v1003], 0
	mov byte ptr [rip + is_one_shot_call_installed_v1003], 0
	jmp .L82c1c
.L82b7c:
	cmp byte ptr [rip + is_ps5debug_broken_v1003], 0
	jne .L82c0e
	mov r13, qword ptr [rip + usleep_ptr]
	xor r15d, r15d
	mov r12d, 175401080
	lea rbx, [rbp - 48]
	nop dword ptr [rax]
.L82ba0:
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rdx, rbx
	mov ecx, 8
	mov qword ptr [rbp - 48], r14
	add rsi, r12
	call write_game_memory_83b50
	test eax, eax
	jne .L82bf4
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rdx, rbx
	mov ecx, 8
	mov qword ptr [rbp - 48], 0
	add rsi, r12
	call read_game_memory_81670
	cmp qword ptr [rbp - 48], r14
	je .L82cb6
.L82bf4:
	mov edi, 2000
	call r13
	cmp r15d, 98
	ja .L82c0e
	inc r15d
	test byte ptr [rip + is_ps5debug_broken_v1003], 1
	je .L82ba0
.L82c0e:
	lea rdi, [rip + aPadImportNotPu]
	xor eax, eax
	call log_printf_7eef0
.L82c1c:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L82c2b:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rip + one_shot_call_code_address_v1003]
	lea rdx, [rip + hooks_data_b46a80]
	mov ecx, 76
	call write_game_memory_83b50
	test eax, eax
	jne .L82c1c
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rip + one_shot_call_slot_v1003]
	lea rdx, [rip + hooks_data_b46a80]
	mov ecx, 128
	call write_game_memory_83b50
	test eax, eax
	jne .L82c1c
	mov ecx, dword ptr [rip + one_shot_call_old_protection_v1003]
	test ecx, ecx
	je .L82b65
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rip + one_shot_call_slot_v1003]
	mov edx, 256
	call set_game_memory_protection_83190
	test eax, eax
	je .L82b65
	mov rsi, qword ptr [rip + one_shot_call_slot_v1003]
	lea rdi, [rip + aOneShotCallThe_2]
	xor eax, eax
	call log_printf_7eef0
	jmp .L82b65
.L82cb6:
	dec dword ptr [rip + installed_hook_count_v1003]
	mov edi, 100000
	mov byte ptr [rip + is_one_shot_call_installed_v1003], 1
	call qword ptr [rip + usleep_ptr]
	jmp .L82af6
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size remove_one_shot_call_82ac0, . - remove_one_shot_call_82ac0
.endif

// Swaps a pointer in the game, remembers it for rollback and verifies the write.
.ifndef FROM_C_write_hook_slot_85af0
	.section .text.write_hook_slot_85af0,"ax",@progbits
	.globl write_hook_slot_85af0
	.type write_hook_slot_85af0,@function
write_hook_slot_85af0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	movsxd rax, dword ptr [rip + installed_hook_count_v1003]
	mov rbx, rdx
	lea rdx, [rip + hook_slot_backups_v1003]
	mov r15, rdi
	mov r14, rsi
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 56], rbx
	lea ecx, [rax + 1]
	shl rax, 4
	mov qword ptr [rax + rdx], rdi
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov qword ptr [rax + rdx + 8], rsi
	mov dword ptr [rip + installed_hook_count_v1003], ecx
	lea rdx, [rbp - 56]
	mov rsi, r15
	mov ecx, 8
	call write_game_memory_83b50
	lea r9, [rip + aFailed_0]
	mov r12d, 4294967295
	test eax, eax
	je .L85b67
	xor r8d, r8d
	jmp .L85bad
.L85b67:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 48]
	mov rsi, r15
	mov ecx, 8
	mov r13, r9
	call read_game_memory_81670
	mov r8, qword ptr [rbp - 48]
	test eax, eax
	je .L85b8e
	mov r9, r13
	jmp .L85bad
.L85b8e:
	xor r12d, r12d
	cmp r8, rbx
	lea rax, [rip + aFailed_0]
	lea r9, [rip + byte_a816a4]
	setne r12b
	cmovne r9, rax
	neg r12d
.L85bad:
	lea rdi, [rip + aHookSlot0xLx0x]
	mov rsi, r15
	mov rdx, r14
	mov rcx, rbx
	xor eax, eax
	call log_printf_7eef0
	mov eax, r12d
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
	.size write_hook_slot_85af0, . - write_hook_slot_85af0
.endif

// Appends a two value record with a name to a table kept in the game.
.ifndef FROM_C_record_hook_entry_85be0
	.section .text.record_hook_entry_85be0,"ax",@progbits
	.globl record_hook_entry_85be0
	.type record_hook_entry_85be0,@function
record_hook_entry_85be0:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	cmp qword ptr [rip + next_hook_entry_address_v1003], 0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 48], rdi
	mov qword ptr [rbp - 40], rsi
	vmovups ymmword ptr [rbp - 32], ymm0
	je .L85c44
	mov rcx, rdx
	lea rdi, [rbp - 32]
	lea rdx, [rip + aS]
	mov esi, 32
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rip + next_hook_entry_address_v1003]
	lea rdx, [rbp - 48]
	mov ecx, 48
	call write_game_memory_83b50
	add qword ptr [rip + next_hook_entry_address_v1003], 48
.L85c44:
	add rsp, 48
	pop rbp
	vzeroupper
	ret
	int3
	int3
	int3
	.size record_hook_entry_85be0, . - record_hook_entry_85be0
.endif

// Writes a code patch into the game after checking the range and reads it back.
.ifndef FROM_C_patch_game_code_85c50
	.section .text.patch_game_code_85c50,"ax",@progbits
	.globl patch_game_code_85c50
	.type patch_game_code_85c50,@function
patch_game_code_85c50:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 488
	mov r14d, edi
	mov r12, rdx
	mov r13, rsi
	and r14d, 7
	lea eax, [rcx + r14 + 7]
	lea ebx, [rcx + r14 + 14]
	test eax, eax
	cmovns ebx, eax
	test rsi, rsi
	sete al
	test rdx, rdx
	mov rdx, qword ptr [rip + game_image_base_v1003]
	sete sil
	cmp rdi, rdx
	jne .L85cae
	lea rdi, [rip + aCodePatchLeftO_0]
	xor eax, eax
	call log_printf_7eef0
	mov eax, 2
	jmp .L85ce2
.L85cae:
	lea r8, [rdx + 4198400]
	cmp rdi, r8
	jb .L85cdd
	or al, sil
	movsxd r9, ecx
	lea r8, [rdx + 170033152]
	add rdx, 153927680
	test al, al
	lea rsi, [rdi + r9]
	cmove rdx, r8
	cmp rsi, rdx
	jbe .L85cf4
.L85cdd:
	mov eax, 4294967295
.L85ce2:
	add rsp, 488
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L85cf4:
	test r13, r13
	lea rdx, [rip + hooks_data_b487f0]
	mov r15, r13
	cmove r15, rdx
	test r12, r12
	cmovne rdx, r12
	test al, al
	je .L85ddd
	lea eax, [rcx - 2049]
	cmp eax, 4294965248
	jb .L85cdd
	mov eax, dword ptr [rip + game_process_pid_v1003]
	mov rsi, rdi
	mov r14, rdx
	lea rdx, [rip + code_patch_verify_buffer_v1003]
	mov r13, rcx
	mov qword ptr [rbp - 48], r9
	mov r12, rsi
	mov edi, eax
	call read_game_memory_81670
	test eax, eax
	jne .L85cdd
	mov rbx, qword ptr [rbp - 48]
	lea rdi, [rip + code_patch_verify_buffer_v1003]
	mov rsi, r14
	mov rdx, rbx
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L85f1c
	lea rdi, [rip + code_patch_verify_buffer_v1003]
	mov rsi, r15
	mov rdx, rbx
	call qword ptr [rip + memcmp_ptr]
	mov ecx, eax
	mov eax, 2
	test ecx, ecx
	jne .L85ce2
	cmp byte ptr [rip + is_ps5debug_broken_v1003], 0
	jne .L85cdd
	mov r15, qword ptr [rip + usleep_ptr]
	xor ebx, ebx
.L85da0:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r12
	mov rdx, r14
	mov ecx, r13d
	call write_game_memory_83b50
	test eax, eax
	je .L85fa8
	mov edi, 2000
	call r15
	cmp ebx, 98
	ja .L85cdd
	inc ebx
	test byte ptr [rip + is_ps5debug_broken_v1003], 1
	je .L85da0
	jmp .L85cdd
.L85ddd:
	test ecx, ecx
	jle .L85cdd
	sar ebx, 3
	cmp ebx, 17
	ja .L85cdd
	mov r15, rdi
	mov qword ptr [rbp - 88], rdi
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov qword ptr [rbp - 96], rdx
	mov qword ptr [rbp - 80], rcx
	lea ecx, [8*rbx]
	lea rdx, [rbp - 240]
	mov qword ptr [rbp - 48], r9
	and r15, -8
	mov dword ptr [rbp - 64], ecx
	mov rsi, r15
	call read_game_memory_81670
	test eax, eax
	jne .L85cdd
	mov rax, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [rbp - 56], r15
	mov rsi, r12
	mov r15d, eax
	and r15d, 7
	lea rdi, [rbp + r15 - 240]
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L85f1c
	mov rdx, qword ptr [rbp - 48]
	lea rdi, [rbp + r15 - 240]
	mov rsi, r13
	call qword ptr [rip + memcmp_ptr]
	mov ecx, eax
	mov eax, 2
	test ecx, ecx
	jne .L85ce2
	mov rax, qword ptr [rbp - 80]
	mov r13, r15
	mov edx, dword ptr [rbp - 64]
	mov r15, qword ptr [rip + memcpy_ptr]
	lea rdi, [rbp - 528]
	lea rsi, [rbp - 240]
	add eax, r14d
	mov dword ptr [rbp - 68], eax
	call r15
	mov rdx, qword ptr [rbp - 48]
	mov rsi, r12
	mov r12d, dword ptr [rbp - 68]
	lea rdi, [rbp + r13 - 528]
	mov qword ptr [rbp - 64], r13
	call r15
	cmp r12d, 8
	ja .L85f26
	mov rsi, qword ptr [rbp - 528]
	mov rdi, qword ptr [rbp - 56]
	call write_game_pointer_retrying_a16a0
	test eax, eax
	jne .L85cdd
.L85edf:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rbp - 88]
	lea rdx, [rbp - 384]
	mov rcx, qword ptr [rbp - 80]
	call read_game_memory_81670
	mov rdx, qword ptr [rbp - 48]
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L85ce2
	mov rsi, qword ptr [rbp - 96]
	lea rdi, [rbp - 384]
	jmp .L85fdd
.L85f1c:
	mov eax, 1
	jmp .L85ce2
.L85f26:
	mov r15, qword ptr [rbp - 56]
	cmp r14d, 7
	je .L85cdd
	mov rax, qword ptr [rbp - 240]
	mov rdi, r15
	mov qword ptr [rbp - 384], rax
	mov rax, qword ptr [rbp - 64]
	mov word ptr [rbp + rax - 384], 65259
	mov rsi, qword ptr [rbp - 384]
	call write_game_pointer_retrying_a16a0
	test eax, eax
	je .L85fec
	cmp byte ptr [rip + is_ps5debug_broken_v1003], 1
	jne .L85f75
	call connect_ps5debug_7f570
.L85f75:
	mov eax, ebx
	inc ebx
	lea r14, [8*rax - 8]
.L85f81:
	mov eax, r14d
	and eax, -8
	mov rsi, qword ptr [rbp + rax - 240]
	lea rdi, [r15 + rax]
	call write_game_pointer_retrying_a16a0
	dec ebx
	add r14, -8
	cmp ebx, 1
	jg .L85f81
	jmp .L85cdd
.L85fa8:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + code_patch_verify_buffer_v1003]
	mov rsi, r12
	mov ecx, r13d
	call read_game_memory_81670
	mov rdx, qword ptr [rbp - 48]
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L85ce2
	lea rdi, [rip + code_patch_verify_buffer_v1003]
	mov rsi, r14
.L85fdd:
	call qword ptr [rip + memcmp_ptr]
	neg eax
	sbb eax, eax
	jmp .L85ce2
.L85fec:
	mov edi, 1000
	call qword ptr [rip + usleep_ptr]
	lea eax, [rbx - 1]
	mov r14d, eax
	cmp r12d, 9
	jge .L86054
.L86003:
	mov r12, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 528]
	mov rdi, r12
	call write_game_pointer_retrying_a16a0
	test eax, eax
	je .L85edf
	cmp byte ptr [rip + is_ps5debug_broken_v1003], 1
	jne .L8602c
	call connect_ps5debug_7f570
.L8602c:
	lea r15, [rbp + 8*r14 - 240]
	lea r14, [r12 + 8*r14]
.L86038:
	mov rsi, qword ptr [r15]
	mov rdi, r14
	call write_game_pointer_retrying_a16a0
	add r15, -8
	add r14, -8
	dec ebx
	jg .L86038
	jmp .L85cdd
.L86054:
	lea r15, [8*r14]
	mov r12d, ebx
	jmp .L8606e
.L86061:
	dec r12d
	add r15, -8
	cmp r12d, 1
	jle .L86003
.L8606e:
	mov rsi, qword ptr [rbp + r15 - 528]
	cmp rsi, qword ptr [rbp + r15 - 240]
	je .L86061
	mov rax, qword ptr [rbp - 56]
	lea rdi, [rax + r15]
	call write_game_pointer_retrying_a16a0
	test eax, eax
	je .L86061
	cmp byte ptr [rip + is_ps5debug_broken_v1003], 1
	jne .L8609f
	call connect_ps5debug_7f570
.L8609f:
	mov rax, qword ptr [rbp - 56]
	lea r15, [rbp + 8*r14 - 240]
	lea r14, [rax + 8*r14]
.L860af:
	mov rsi, qword ptr [r15]
	mov rdi, r14
	call write_game_pointer_retrying_a16a0
	add r15, -8
	add r14, -8
	dec ebx
	jg .L860af
	jmp .L85cdd
	int3
	int3
	int3
	int3
	int3
	.size patch_game_code_85c50, . - patch_game_code_85c50
.endif

// Points the script interpreter's table at the menu's page to count and run natives.
.ifndef FROM_C_hook_script_interpreter_860d0
	.section .text.hook_script_interpreter_860d0,"ax",@progbits
	.globl hook_script_interpreter_860d0
	.type hook_script_interpreter_860d0,@function
hook_script_interpreter_860d0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1096
	mov r14d, 170083480
	add r14, qword ptr [rip + game_image_base_v1003]
	mov r12, rdi
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov qword ptr [rbp - 56], rsi
	lea rdx, [rbp - 576]
	mov ecx, 8
	mov qword ptr [rbp - 576], 0
	mov rsi, r14
	call read_game_memory_81670
	mov esi, 243673504
	add rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov r15, qword ptr [rbp - 576]
	lea rdx, [rbp - 576]
	mov ecx, 8
	mov qword ptr [rbp - 576], 0
	call read_game_memory_81670
	mov r13, qword ptr [rip + game_image_base_v1003]
	mov rbx, qword ptr [rbp - 576]
	lea rdi, [rip + aScriptTable0xL]
	mov edx, 139
	mov rcx, r15
	xor eax, eax
	lea rsi, [r13 + 170082368]
	lea r8, [r13 + 18694064]
	mov r9, rbx
	call log_printf_7eef0
	mov rax, qword ptr [rip + game_image_base_v1003]
	lea rcx, [rax + 18694064]
	cmp r15, rcx
	jne .L865d8
	add r13, 117018288
.L861a5:
	lea rcx, [rax + 117018288]
	cmp r13, rcx
	je .L861c6
	lea rdi, [rip + aGoodloaderIsIn]
	xor eax, eax
	call log_printf_7eef0
	mov rax, qword ptr [rip + game_image_base_v1003]
.L861c6:
	lea rcx, [rax + 4194304]
	cmp rbx, rcx
	jne .L866a9
	mov rcx, r12
	lea r12, [rip + aOurPageIsTooFa]
	mov qword ptr [rbp - 48], rcx
	sub rcx, rbx
	jbe .L866b0
	add rcx, 16384
	movabs rdx, 4294967296
	cmp rcx, rdx
	ja .L866b0
	mov rdi, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	movabs rdx, 6845471434560896855
	sub eax, ebx
	vmovups ymmword ptr [rbp - 96], ymm0
	vmovups ymmword ptr [rbp - 113], ymm0
	vmovups ymmword ptr [rbp - 145], ymm0
	vmovups ymmword ptr [rbp - 177], ymm0
	vmovups ymmword ptr [rbp - 209], ymm0
	vmovups ymmword ptr [rbp - 241], ymm0
	vmovups ymmword ptr [rbp - 273], ymm0
	vmovups ymmword ptr [rbp - 305], ymm0
	vmovups ymmword ptr [rbp - 337], ymm0
	vmovups ymmword ptr [rbp - 369], ymm0
	vmovups ymmword ptr [rbp - 401], ymm0
	vmovups ymmword ptr [rbp - 433], ymm0
	vmovups ymmword ptr [rbp - 465], ymm0
	vmovups ymmword ptr [rbp - 497], ymm0
	vmovups ymmword ptr [rbp - 529], ymm0
	vmovups ymmword ptr [rbp - 561], ymm0
	mov qword ptr [rbp - 576], rdx
	movabs rdx, -4395513235338035361
	lea r9d, [rax + 117025872]
	mov qword ptr [rbp - 569], rdx
	lea edx, [rax + 117018288]
	lea rcx, [rdi + 28854]
	lea r10, [rdi + 289]
	lea r11, [rdi + 476]
	mov qword ptr [rbp - 512], rcx
	mov ecx, esi
	mov qword ptr [rbp - 496], r15
	mov word ptr [rbp - 320], 64129
	mov dword ptr [rbp - 318], edx
	movabs rdx, -3689573994723138049
	mov word ptr [rbp - 314], 1397
	mov byte ptr [rbp - 312], -70
	sub ecx, ebx
	mov rbx, rsi
	lea rsi, [rdi + 266]
	lea r8d, [rcx + 96]
	mov dword ptr [rbp - 311], ecx
	mov qword ptr [rbp - 480], rdx
	mov qword ptr [rbp - 472], rsi
	mov word ptr [rbp - 307], 64129
	mov dword ptr [rbp - 305], r9d
	mov word ptr [rbp - 301], 1397
	mov byte ptr [rbp - 299], -70
	lea r9d, [rax + 117946768]
	mov rsi, rbx
	mov dword ptr [rbp - 298], r8d
	lea r8d, [rcx + 112]
	mov qword ptr [rbp - 464], rdx
	mov qword ptr [rbp - 456], r10
	mov word ptr [rbp - 294], 64129
	mov dword ptr [rbp - 292], r9d
	mov word ptr [rbp - 288], 1397
	mov byte ptr [rbp - 286], -70
	lea r9d, [rax + 115301296]
	lea r10, [rdi + 656]
	mov dword ptr [rbp - 285], r8d
	lea r8d, [rcx + 128]
	mov qword ptr [rbp - 448], rdx
	mov qword ptr [rbp - 440], r11
	mov word ptr [rbp - 281], 64129
	mov dword ptr [rbp - 279], r9d
	mov word ptr [rbp - 275], 1397
	mov byte ptr [rbp - 273], -70
	lea r9d, [rax + 115312096]
	lea r11, [rdi + 369]
	mov dword ptr [rbp - 272], r8d
	lea r8d, [rcx + 144]
	mov qword ptr [rbp - 432], rdx
	mov qword ptr [rbp - 424], r10
	mov word ptr [rbp - 268], 64129
	mov dword ptr [rbp - 266], r9d
	mov word ptr [rbp - 262], 1397
	mov byte ptr [rbp - 260], -70
	lea r9d, [rax + 116219248]
	lea r10, [rdi + 463]
	add rdi, 28824
	mov dword ptr [rbp - 259], r8d
	lea r8d, [rcx + 160]
	mov qword ptr [rbp - 416], rdx
	mov qword ptr [rbp - 408], r11
	mov word ptr [rbp - 255], 64129
	mov dword ptr [rbp - 253], r9d
	mov word ptr [rbp - 249], 1397
	mov byte ptr [rbp - 247], -70
	lea r9d, [rax + 116219728]
	add eax, 116138576
	mov dword ptr [rbp - 246], r8d
	lea r8d, [rcx + 176]
	mov qword ptr [rbp - 400], rdx
	mov qword ptr [rbp - 392], r10
	mov word ptr [rbp - 242], 64129
	mov dword ptr [rbp - 240], r9d
	mov word ptr [rbp - 236], 1397
	mov byte ptr [rbp - 234], -70
	add ecx, 192
	mov dword ptr [rbp - 233], r8d
	mov qword ptr [rbp - 384], rdx
	mov qword ptr [rbp - 376], rdi
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov word ptr [rbp - 229], 64129
	mov dword ptr [rbp - 227], eax
	mov word ptr [rbp - 223], 1397
	mov byte ptr [rbp - 221], -70
	mov dword ptr [rbp - 220], ecx
	lea rdx, [rbp - 576]
	mov ecx, 512
	mov word ptr [rbp - 216], 9727
	mov dword ptr [rbp - 214], 4294967010
	mov qword ptr [rbp - 504], r13
	vzeroupper
	call write_game_memory_83b50
	lea r12, [rip + aThePageOfTheSc]
	test eax, eax
	jne .L866b0
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 1136]
	mov rsi, rbx
	mov ecx, 512
	call read_game_memory_81670
	test eax, eax
	jne .L866b0
	lea rdi, [rbp - 576]
	lea rsi, [rbp - 1136]
	mov edx, 512
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L866b0
	mov r12, qword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, r15
	lea rdx, [r12 + 256]
	call write_hook_slot_85af0
	test eax, eax
	je .L866c8
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 624]
	mov rsi, r14
	mov ecx, 8
	mov qword ptr [rbp - 624], r15
	call write_game_memory_83b50
	dec dword ptr [rip + installed_hook_count_v1003]
	lea r12, [rip + aTheScriptInter_0]
	jmp .L866b0
.L865d8:
	mov eax, r15d
	and eax, 16383
	cmp eax, 1024
	jne .L866a0
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 576]
	mov rsi, r15
	mov ecx, 57
	call read_game_memory_81670
	test eax, eax
	jne .L866a0
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea r13, [r15 - 1008]
	lea rdx, [rbp - 1136]
	mov ecx, 6
	mov rsi, r13
	call read_game_memory_81670
	test eax, eax
	jne .L866a0
	movabs rax, -4560441058906746743
	movabs rcx, 976516686734623976
	xor rax, qword ptr [rbp - 576]
	xor rcx, qword ptr [rbp - 573]
	or rcx, rax
	jne .L866a0
	mov eax, 9727
	xor eax, dword ptr [rbp - 533]
	movzx ecx, word ptr [rbp - 529]
	or ecx, eax
	jne .L866a0
	mov rax, qword ptr [rip + game_image_base_v1003]
	lea rcx, [rax + 18694064]
	cmp qword ptr [rbp - 527], rcx
	jne .L866a0
	mov ecx, 9727
	xor ecx, dword ptr [rbp - 1136]
	movzx edx, word ptr [rbp - 1132]
	or edx, ecx
	je .L861a5
.L866a0:
	lea r12, [rip + aAnotherModSits]
	jmp .L866b0
.L866a9:
	lea r12, [rip + aTheGameCountsI]
.L866b0:
	mov rax, r12
	add rsp, 1096
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L866c8:
	mov rax, qword ptr [rip + game_image_base_v1003]
	mov rdx, qword ptr [rip + next_hook_entry_address_v1003]
	add r12, 104
	lea rbx, [rbp - 608]
	mov r13d, 16
	lea r14, [rip + hooks_pointer_a37c40]
	mov r15, r12
	xor r12d, r12d
	jmp .L8675c
.L866f6:
	mov esi, 32
	mov rdi, rbx
	lea rdx, [rip + aS]
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rip + next_hook_entry_address_v1003]
	lea rdx, [rbp - 624]
	mov ecx, 48
	call write_game_memory_83b50
	mov rdx, qword ptr [rip + next_hook_entry_address_v1003]
	mov rax, qword ptr [rip + game_image_base_v1003]
	add rdx, 48
	mov qword ptr [rip + next_hook_entry_address_v1003], rdx
.L86747:
	add r15, 16
	add r13, 24
	cmp r13, 184
	je .L866b0
.L8675c:
	mov rsi, qword ptr [r13 + r14]
	mov rcx, qword ptr [r13 + r14 - 16]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 624], r15
	add rsi, rax
	mov qword ptr [rbp - 616], rsi
	vmovups ymmword ptr [rbx], ymm0
	test rdx, rdx
	jne .L866f6
	xor edx, edx
	jmp .L86747
	int3
	int3
	int3
	int3
	.size hook_script_interpreter_860d0, . - hook_script_interpreter_860d0
.endif

// Redirects a list of the game's data pointers to the menu after checking each original value.
.ifndef FROM_C_install_data_hooks_86790
	.section .text.install_data_hooks_86790,"ax",@progbits
	.globl install_data_hooks_86790
	.type install_data_hooks_86790,@function
install_data_hooks_86790:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	lea rax, [rip + aGdUpdateHook]
	mov r15d, 32
	lea rbx, [rip + hooks_pointer_a37d00]
	lea r13, [rbp - 120]
	mov qword ptr [rbp - 72], rdi
	mov dword ptr [rbp - 44], 0
	jmp .L86801
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L867d0:
	mov rsi, qword ptr [rbp - 56]
	lea rdi, [rip + aDataHookS0xLxH]
	mov rdx, r12
	mov r8, r14
	xor eax, eax
	call log_printf_7eef0
.L867e8:
	mov rax, qword ptr [r15 + rbx]
	add r15, 32
	lea r13, [rbp - 120]
	cmp r15d, 224
	je .L869a4
.L86801:
	mov r14, qword ptr [rip + game_image_base_v1003]
	mov r12, qword ptr [r15 + rbx - 16]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rdx, r13
	mov ecx, 8
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 120], 0
	add r12, r14
	add r14, qword ptr [r15 + rbx - 8]
	mov rsi, r12
	vzeroupper
	call read_game_memory_81670
	mov rcx, qword ptr [rbp - 120]
	cmp rcx, r14
	jne .L867d0
	movsxd rax, dword ptr [rip + installed_hook_count_v1003]
	mov rbx, qword ptr [r15 + rbx - 24]
	add rbx, qword ptr [rbp - 72]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + hook_slot_backups_v1003]
	mov rsi, r12
	mov qword ptr [rbp - 64], 0
	lea ecx, [rax + 1]
	shl rax, 4
	mov qword ptr [rax + rdx], r12
	mov qword ptr [rax + rdx + 8], r14
	mov dword ptr [rip + installed_hook_count_v1003], ecx
	mov rdx, r13
	mov ecx, 8
	mov qword ptr [rbp - 120], rbx
	call write_game_memory_83b50
	test eax, eax
	je .L8689b
	xor r8d, r8d
	jmp .L868ba
.L8689b:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r12
	lea rdx, [rbp - 64]
	mov ecx, 8
	call read_game_memory_81670
	mov r8, qword ptr [rbp - 64]
	test eax, eax
	je .L86905
.L868ba:
	lea rdi, [rip + aHookSlot0xLx0x]
	mov rsi, r12
	mov rdx, r14
	mov rcx, rbx
	lea r9, [rip + aFailed_0]
	xor eax, eax
	call log_printf_7eef0
.L868d8:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r12
	lea rdx, [rbp - 120]
	mov ecx, 8
	mov qword ptr [rbp - 120], r14
	call write_game_memory_83b50
	dec dword ptr [rip + installed_hook_count_v1003]
	lea rbx, [rip + hooks_pointer_a37d00]
	jmp .L867e8
.L86905:
	cmp r8, rbx
	lea r9, [rip + aFailed_0]
	lea rax, [rip + byte_a816a4]
	lea rdi, [rip + aHookSlot0xLx0x]
	mov rsi, r12
	mov rdx, r14
	mov rcx, rbx
	mov r13, r8
	cmove r9, rax
	xor eax, eax
	call log_printf_7eef0
	cmp r13, rbx
	jne .L868d8
	cmp qword ptr [rip + next_hook_entry_address_v1003], 0
	lea rdi, [rbp - 104]
	lea rbx, [rip + hooks_pointer_a37d00]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 120], r12
	mov qword ptr [rbp - 112], r14
	vmovups ymmword ptr [rdi], ymm0
	je .L8699c
	mov rcx, qword ptr [rbp - 56]
	mov esi, 32
	lea rdx, [rip + aS]
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rip + next_hook_entry_address_v1003]
	lea rdx, [rbp - 120]
	mov ecx, 48
	call write_game_memory_83b50
	add qword ptr [rip + next_hook_entry_address_v1003], 48
.L8699c:
	inc dword ptr [rbp - 44]
	jmp .L867e8
.L869a4:
	mov esi, dword ptr [rbp - 44]
	lea rdi, [rip + aDataHooksDOfDI]
	mov edx, 6
	mov ecx, 7
	xor eax, eax
	vzeroupper
	call log_printf_7eef0
	add rsp, 88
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
	.size install_data_hooks_86790, . - install_data_hooks_86790
.endif

// Uses a hook's known place or moves it to free space if another mod sits there.
.ifndef FROM_C_choose_hook_location_86a80
	.section .text.choose_hook_location_86a80,"ax",@progbits
	.globl choose_hook_location_86a80
	.type choose_hook_location_86a80,@function
choose_hook_location_86a80:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1048
	mov r14, rdi
	cmp rsi, qword ptr [rip + game_image_base_v1003]
	jne .L86ab8
	lea rdi, [rip + aHookSItsPlaceI_0]
	mov rsi, r14
	xor eax, eax
	xor ebx, ebx
	call log_printf_7eef0
	jmp .L86bb6
.L86ab8:
	mov r15, rsi
	mov rdi, rsi
	xor esi, esi
	mov r12d, ecx
	mov r13, rdx
	call patch_game_code_85c50
	cmp eax, 2
	jae .L86ad8
	mov rbx, r15
	jmp .L86bb6
.L86ad8:
	mov rbx, qword ptr [rip + hook_trampoline_address_v1003]
	cmp r12d, 513
	setl cl
	test rbx, rbx
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L86b9e
	movsxd rcx, r12d
	mov qword ptr [rbp - 56], rcx
	add rcx, rbx
	mov qword ptr [rbp - 48], rcx
	cmp rcx, qword ptr [rip + long_4470ed8]
	ja .L86b9e
	lea rdi, [rbp - 576]
	mov rsi, r13
	mov edx, r12d
	mov rcx, r15
	mov r8, rbx
	xor r9d, r9d
	push 0
	push 0
	mov r13d, eax
	call copy_code_relocated_93910
	add rsp, 16
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, rbx
	lea rdx, [rbp - 576]
	mov ecx, r12d
	call write_game_memory_83b50
	mov ecx, eax
	mov eax, r13d
	test ecx, ecx
	jne .L86b9e
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 1088]
	mov rsi, rbx
	mov ecx, r12d
	call read_game_memory_81670
	mov ecx, eax
	mov eax, r13d
	test ecx, ecx
	jne .L86b9e
	mov rdx, qword ptr [rbp - 56]
	lea rdi, [rbp - 1088]
	lea rsi, [rbp - 576]
	call qword ptr [rip + memcmp_ptr]
	mov ecx, eax
	mov eax, r13d
	test ecx, ecx
	je .L86bcb
.L86b9e:
	mov ecx, eax
	lea rdi, [rip + aHookSItsPlace0]
	mov rsi, r14
	mov rdx, r15
	xor eax, eax
	xor ebx, ebx
	call log_printf_7eef0
.L86bb6:
	mov rax, rbx
	add rsp, 1048
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L86bcb:
	mov rcx, qword ptr [rbp - 48]
	lea rdi, [rip + aHookSAnotherMo]
	mov rsi, r14
	mov rdx, r15
	mov r8, rbx
	add rcx, 15
	and rcx, -16
	mov qword ptr [rip + hook_trampoline_address_v1003], rcx
	mov ecx, eax
	xor eax, eax
	call log_printf_7eef0
	jmp .L86bb6
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size choose_hook_location_86a80, . - choose_hook_location_86a80
.endif

// Turns one VI-Patch on or off by writing its code pieces and returns its state.
.ifndef FROM_C_apply_vipatch_86d50
	.section .text.apply_vipatch_86d50,"ax",@progbits
	.globl apply_vipatch_86d50
	.type apply_vipatch_86d50,@function
apply_vipatch_86d50:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov eax, edi
	mov r13d, esi
	mov r14d, edi
	lea r15, [rip + hooks_pointer_a37de0]
	lea rbx, [rax + 2*rax]
	mov qword ptr [rbp - 136], rax
	test esi, esi
	je .L86e4a
	mov r12, rbx
	shl r12, 4
	add r12, r15
	cmp r14d, 1
	jne .L86dde
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov r15d, dword ptr [r12 + 32]
	add rsi, qword ptr [r12 + 24]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 88]
	mov ecx, r15d
	call read_game_memory_81670
	test eax, eax
	je .L86dc4
	mov eax, 4294967295
	jmp .L87108
.L86dc4:
	mov rsi, qword ptr [r12 + 40]
	movsxd rdx, r15d
	lea rdi, [rbp - 88]
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L87103
.L86dde:
	mov eax, 1792
	lea r15, [rip + hooks_pointer_a37de0]
	bt eax, r14d
	jae .L86e4a
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov eax, 246296576
	lea rdx, [rbp - 88]
	mov ecx, 8
	mov qword ptr [rbp - 88], 0
	add rsi, rax
	call read_game_memory_81670
	cmp qword ptr [rbp - 88], 0
	je .L86e4a
	mov edx, 246296576
	add rdx, qword ptr [rip + game_image_base_v1003]
	mov rsi, qword ptr [r12]
	lea rdi, [rip + aSLeftOutItsSta]
	xor eax, eax
	call log_printf_7eef0
	mov eax, 2
	jmp .L87108
.L86e4a:
	shl rbx, 4
	mov dword ptr [rbp - 44], 0
	mov dword ptr [rbp - 52], r13d
	lea rax, [r15 + rbx]
	mov qword ptr [rbp - 128], rax
	mov eax, dword ptr [rbx + r15 + 8]
	mov r15, qword ptr [rbx + r15 + 16]
	mov ebx, eax
	mov eax, 1
	mov qword ptr [rbp - 96], r15
	shlx ecx, eax, r14d
	cmp ebx, 2
	mov eax, 1
	mov dword ptr [rbp - 48], ebx
	cmovge eax, ebx
	and ecx, 1536
	xor esi, esi
	xor r12d, r12d
	xor r14d, r14d
	mov qword ptr [rbp - 120], rax
	xor eax, eax
	mov dword ptr [rbp - 100], ecx
	jmp .L86ecf
.L86ea2:
	mov r13d, dword ptr [rbp - 52]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L86eb0:
	mov ebx, dword ptr [rbp - 48]
	mov eax, dword ptr [rbp - 76]
	mov rsi, qword ptr [rbp - 64]
	mov r14d, dword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 96]
.L86ec2:
	inc rsi
	cmp rsi, qword ptr [rbp - 120]
	je .L87076
.L86ecf:
	mov ecx, esi
	mov qword ptr [rbp - 64], rsi
	not ecx
	add ecx, ebx
	test r13d, r13d
	cmovne ecx, esi
	movsxd r8, ecx
	shl r8, 5
	add r8, r15
	test r13d, r13d
	je .L86f40
	mov rdi, qword ptr [rip + game_image_base_v1003]
	add rdi, qword ptr [r8]
	mov rsi, qword ptr [r8 + 16]
	mov rdx, qword ptr [r8 + 24]
.L86f00:
	mov ecx, dword ptr [r8 + 8]
	call patch_game_code_85c50
	test eax, eax
	js .L87091
	cmp eax, 2
	je .L87091
	mov rsi, qword ptr [rbp - 64]
	mov ecx, 1
	xor edx, edx
	test eax, eax
	mov edi, 0
	sete dl
	shlx rcx, rcx, rsi
	cmovne rcx, rdi
	or r14d, edx
	or r12, rcx
	jmp .L86ec2
.L86f40:
	mov dword ptr [rbp - 76], eax
	mov eax, dword ptr [rip + vipatch_applied_mask_v1003]
	mov dword ptr [rbp - 56], r14d
	mov qword ptr [rbp - 112], r12
	mov dword ptr [rbp - 104], eax
	xor eax, eax
	jmp .L86f71
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L86f60:
	mov rax, qword ptr [rbp - 72]
	inc rax
	cmp rax, 22
	je .L87000
.L86f71:
	mov qword ptr [rbp - 72], rax
	cmp rax, qword ptr [rbp - 136]
	je .L86f60
	mov eax, dword ptr [rbp - 104]
	mov rcx, qword ptr [rbp - 72]
	bt eax, ecx
	jae .L86f60
	mov rax, qword ptr [rbp - 72]
	lea rcx, [rip + hooks_pointer_a37de0]
	mov r13, qword ptr [r8]
	lea rax, [rax + 2*rax]
	shl rax, 4
	mov r15d, dword ptr [rax + rcx + 8]
	mov r14, qword ptr [rax + rcx + 16]
	mov eax, 1
	cmp r15d, 2
	cmovl r15d, eax
	xor ebx, ebx
	shl r15, 5
	jmp .L86fc9
	nop
.L86fc0:
	add rbx, 32
	cmp r15, rbx
	je .L86f60
.L86fc9:
	cmp qword ptr [r14 + rbx], r13
	jne .L86fc0
	movsxd rdx, dword ptr [r14 + rbx + 8]
	cmp edx, dword ptr [r8 + 8]
	jne .L86fc0
	mov rdi, qword ptr [r14 + rbx + 24]
	mov rsi, qword ptr [r8 + 24]
	mov r12, r8
	call qword ptr [rip + memcmp_ptr]
	mov r8, r12
	test eax, eax
	jne .L86fc0
	mov r13d, dword ptr [rbp - 52]
	mov r12, qword ptr [rbp - 112]
	jmp .L86eb0
.L87000:
	mov rdx, qword ptr [r8 + 16]
	mov r12, qword ptr [rbp - 112]
	test rdx, rdx
	jne .L87017
	cmp dword ptr [rbp - 100], 0
	jne .L86ea2
.L87017:
	cmp qword ptr [rbp - 64], 0
	mov r13d, dword ptr [rbp - 52]
	mov ebx, dword ptr [rbp - 48]
	mov r14d, dword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 96]
	sete al
	cmp dword ptr [rbp - 44], 0
	setne cl
	or cl, al
	jne .L87063
	mov dword ptr [rbp - 44], 0
	test rdx, rdx
	jne .L87063
	mov edi, 200000
	mov qword ptr [rbp - 72], r8
	call qword ptr [rip + usleep_ptr]
	mov r8, qword ptr [rbp - 72]
	mov dword ptr [rbp - 44], 1
	mov rdx, qword ptr [r8 + 16]
.L87063:
	mov rdi, qword ptr [rip + game_image_base_v1003]
	add rdi, qword ptr [r8]
	mov rsi, qword ptr [r8 + 24]
	jmp .L86f00
.L87076:
	mov rcx, qword ptr [rbp - 120]
	cmp ecx, ebx
	jne .L87099
.L8707e:
	test r13d, r13d
	setne al
	test r14d, r14d
	sete cl
	and cl, al
	movzx eax, cl
	jmp .L87108
.L87091:
	mov rcx, qword ptr [rbp - 64]
	cmp ecx, ebx
	je .L8707e
.L87099:
	test r13d, r13d
	je .L87108
	test ecx, ecx
	jle .L87108
	mov r15, qword ptr [rbp - 128]
	mov ebx, ecx
	mov r13d, eax
	lea r14, [rbx + 1]
	shl rbx, 5
	add rbx, -8
	jmp .L870cd
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L870c0:
	dec r14
	add rbx, -32
	cmp r14, 1
	jbe .L870fe
.L870cd:
	lea eax, [r14 - 2]
	movzx eax, al
	bt r12, rax
	jae .L870c0
	mov rax, qword ptr [r15 + 16]
	mov rdi, qword ptr [rip + game_image_base_v1003]
	add rdi, qword ptr [rax + rbx - 24]
	mov rsi, qword ptr [rax + rbx]
	mov rdx, qword ptr [rax + rbx - 8]
	mov ecx, dword ptr [rax + rbx - 16]
	call patch_game_code_85c50
	jmp .L870c0
.L870fe:
	mov eax, r13d
	jmp .L87108
.L87103:
	mov eax, 1
.L87108:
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
	.size apply_vipatch_86d50, . - apply_vipatch_86d50
.endif

// Writes the menu's entry code behind the game's constants and points a slot at it.
.ifndef FROM_C_install_entry_hook_93610
	.section .text.install_entry_hook_93610,"ax",@progbits
	.globl install_entry_hook_93610
	.type install_entry_hook_93610,@function
install_entry_hook_93610:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 544
	mov esi, 175414272
	add rsi, qword ptr [rip + game_image_base_v1003]
	mov rbx, rdi
	mov edi, dword ptr [rip + game_process_pid_v1003]
	vxorps xmm0, xmm0, xmm0
	lea rdx, [rbp - 432]
	mov ecx, 192
	vmovups ymmword ptr [rbp - 80], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 176], ymm0
	vmovups ymmword ptr [rbp - 208], ymm0
	vmovups ymmword ptr [rbp - 240], ymm0
	vzeroupper
	call read_game_memory_81670
	lea r14, [rip + aNoRoomBehindTh]
	test eax, eax
	jne .L9386d
	lea rdi, [rbp - 432]
	lea rsi, [rbp - 240]
	mov edx, 192
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L9386d
	mov r14, qword ptr [rip + game_image_base_v1003]
	lea r12, [rbp - 576]
	lea rsi, [rip + data_b467d0]
	mov edx, 137
	mov rdi, r12
	lea r15, [r14 + 153927184]
	lea r9, [r14 + 246300288]
	mov rcx, r15
	mov r8, r15
	push -70886016
	push 20
	call copy_code_relocated_93910
	add rsp, 16
	lea r8, [r14 + 175414304]
	lea rdi, [rbp - 208]
	mov rsi, r12
	mov edx, 137
	mov rcx, r15
	xor r9d, r9d
	push 0
	push 0
	call copy_code_relocated_93910
	add rsp, 16
	mov rax, qword ptr [rbx + 16]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	add r14, 175414272
	lea rdx, [rbp - 240]
	mov ecx, 192
	mov rsi, r14
	mov qword ptr [rbp - 224], rax
	vmovups xmm0, xmmword ptr [rbx]
	vmovaps xmmword ptr [rbp - 240], xmm0
	call write_game_memory_83b50
	lea r14, [rip + aItsCodeCouldNo]
	test eax, eax
	jne .L9386d
	mov esi, 175414272
	add rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 432]
	mov ecx, 192
	call read_game_memory_81670
	test eax, eax
	jne .L9386d
	lea rdi, [rbp - 432]
	lea rsi, [rbp - 240]
	mov edx, 192
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L9386d
	mov edi, 175414272
	add rdi, qword ptr [rip + game_image_base_v1003]
	mov esi, 192
	mov edx, 5
	call protect_game_range_93ad0
	test eax, eax
	je .L937d1
	lea r14, [rip + aItsPageCouldNo]
	jmp .L9386d
.L937d1:
	mov rax, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 40]
	mov ecx, 8
	lea rsi, [rax + 175401720]
	add rax, 175414304
	mov qword ptr [rbp - 40], rax
	call write_game_memory_83b50
	mov rsi, qword ptr [rip + game_image_base_v1003]
	test eax, eax
	jne .L93844
	mov edi, dword ptr [rip + game_process_pid_v1003]
	add rsi, 175401720
	lea rdx, [rbp - 40]
	mov ecx, 8
	mov qword ptr [rbp - 40], 0
	call read_game_memory_81670
	mov rsi, qword ptr [rip + game_image_base_v1003]
	lea rax, [rsi + 175414304]
	cmp qword ptr [rbp - 40], rax
	jne .L93844
	xor r14d, r14d
	jmp .L9386d
.L93844:
	mov rax, qword ptr [rbx]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	add rsi, 175401720
	lea rdx, [rbp - 40]
	mov ecx, 8
	mov qword ptr [rbp - 40], rax
	call write_game_memory_83b50
	lea r14, [rip + aTheSlotWriteFa]
.L9386d:
	mov rax, r14
	add rsp, 544
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size install_entry_hook_93610, . - install_entry_hook_93610
.endif

// Finds a long enough run of zero bytes on a page to hold new code.
.ifndef FROM_C_find_free_code_gap_93880
	.section .text.find_free_code_gap_93880,"ax",@progbits
	.globl find_free_code_gap_93880
	.type find_free_code_gap_93880,@function
find_free_code_gap_93880:
	movsxd rcx, esi
	mov eax, esi
	mov esi, edx
	xor r8d, r8d
	add rcx, rdi
	nop dword ptr [rax]
.L93890:
	cmp esi, r8d
	je .L93902
	cmp byte ptr [rcx + r8], 0
	lea r8, [r8 + 1]
	je .L93890
	xor esi, esi
	xor r8d, r8d
	xor ecx, ecx
	xor eax, eax
	jmp .L938bc
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L938b0:
	inc rsi
	cmp rsi, 11520
	je .L938d8
.L938bc:
	cmp byte ptr [rdi + rsi], 0
	je .L938b0
	mov r9d, esi
	sub r9d, r8d
	lea r8d, [rsi + 1]
	cmp r9d, eax
	cmovg eax, r9d
	cmovg ecx, esi
	jmp .L938b0
.L938d8:
	mov edi, 11520
	mov esi, 11520
	sub edi, r8d
	cmp edi, eax
	cmovg ecx, esi
	cmovle edi, eax
	mov eax, 4294967295
	sub ecx, edx
	add edx, 80
	and ecx, -16
	add ecx, -32
	cmp edi, edx
	cmovge eax, ecx
.L93902:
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
	.size find_free_code_gap_93880, . - find_free_code_gap_93880
.endif

// Copies machine code to a new address and fixes its relative references.
.ifndef FROM_C_copy_code_relocated_93910
	.section .text.copy_code_relocated_93910,"ax",@progbits
	.globl copy_code_relocated_93910
	.type copy_code_relocated_93910,@function
copy_code_relocated_93910:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	movsxd r13, edx
	mov r15d, edx
	mov qword ptr [rbp - 56], r9
	mov rbx, r8
	mov r14, rcx
	mov r12, rdi
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	cmp r13d, 5
	jge .L93952
.L93943:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L93952:
	mov eax, r14d
	mov rcx, qword ptr [rip + game_image_base_v1003]
	add r13, r14
	mov r9d, 321
	xor r10d, r10d
	sub eax, ebx
	mov dword ptr [rbp - 44], eax
	mov eax, dword ptr [rbp + 16]
	add rax, qword ptr [rbp - 56]
	lea rdx, [rcx + 4198400]
	add rcx, 246300672
	mov qword ptr [rbp - 64], rax
	jmp .L939a0
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L93990:
	lea eax, [r10 + 1]
	add r10d, 6
	cmp r10d, r15d
	mov r10d, eax
	jg .L93943
.L939a0:
	movsxd r11, r10d
	mov bl, 1
	movzx eax, byte ptr [r12 + r11]
	movzx r8d, al
	lea esi, [r8 - 131]
	cmp esi, 8
	ja .L939c0
	bt r9d, esi
	jb .L939e0
.L939c0:
	cmp r8d, 199
	je .L939e0
	cmp r8d, 255
	je .L939e0
	xor ebx, ebx
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L939e0:
	mov esi, eax
	add r11, r12
	mov r8d, 1
	and sil, -2
	cmp sil, -24
	jne .L93a70
.L939f5:
	mov eax, r8d
	lea esi, [r10 + r8 + 4]
	movsxd rbx, dword ptr [r11 + rax]
	movsxd r8, esi
	add r8, r14
	add r8, rbx
	cmp r8, rdx
	setb sil
	cmp r8, rcx
	setae dil
	or dil, sil
	jne .L93990
	cmp r8, r14
	setae sil
	cmp r8, r13
	setb dil
	test sil, dil
	jne .L93990
	cmp r8, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp + 24]
	mov esi, 0
	lea r10d, [r10 + rax + 3]
	cmovb esi, edi
	cmp r8, qword ptr [rbp - 56]
	mov edi, 0
	cmovb esi, edi
	add ebx, dword ptr [rbp - 44]
	add ebx, esi
	mov dword ptr [r11 + rax], ebx
	jmp .L93990
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L93a70:
	lea esi, [r10 + 6]
	cmp esi, r15d
	jg .L93990
	cmp al, 15
	jne .L93aa4
	movzx eax, byte ptr [r11 + 1]
	cmp al, -112
	setge sil
	test bl, sil
	jne .L93ab1
	mov r8d, 2
	cmp al, -113
	jg .L93990
	jmp .L939f5
.L93aa4:
	test bl, bl
	je .L93990
	movzx eax, byte ptr [r11 + 1]
.L93ab1:
	and al, -57
	mov r8d, 2
	cmp al, 5
	jne .L93990
	jmp .L939f5
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size copy_code_relocated_93910, . - copy_code_relocated_93910
.endif

// Hands a function call to the stub in the game and waits for its result.
.ifndef FROM_C_run_one_shot_call_94300
	.section .text.run_one_shot_call_94300,"ax",@progbits
	.globl run_one_shot_call_94300
	.type run_one_shot_call_94300,@function
run_one_shot_call_94300:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov qword ptr [rbp - 128], rdi
	cmp qword ptr [rip + one_shot_call_memory_v1003], 0
	mov ebx, 4294967295
	vmovups ymm0, ymmword ptr [rsi]
	vmovups ymmword ptr [rbp - 120], ymm0
	vmovups xmm0, xmmword ptr [rsi + 32]
	mov qword ptr [rbp - 48], 1
	vmovups xmmword ptr [rbp - 88], xmm0
	mov qword ptr [rbp - 72], -1
	je .L943a5
	mov rsi, qword ptr [rip + one_shot_call_slot_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov r14, rdx
	lea rdx, [rbp - 128]
	mov ecx, 64
	add rsi, 16
	vzeroupper
	call write_game_memory_83b50
	test eax, eax
	jne .L943a5
	mov rsi, qword ptr [rip + one_shot_call_slot_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 56]
	mov ecx, 8
	mov qword ptr [rbp - 56], 1
	add rsi, 8
	call write_game_memory_83b50
	cmp byte ptr [rip + is_ps5debug_broken_v1003], 0
	je .L943b9
.L943a0:
	call remove_one_shot_call_82ac0
.L943a5:
	mov eax, ebx
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L943b9:
	mov r13, qword ptr [rip + usleep_ptr]
	xor r12d, r12d
	lea r15, [rbp - 48]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L943d0:
	mov edi, 5000
	call r13
	mov rsi, qword ptr [rip + one_shot_call_slot_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rdx, r15
	mov ecx, 8
	add rsi, 8
	call read_game_memory_81670
	test eax, eax
	je .L94410
	mov al, 1
	mov qword ptr [rbp - 48], 1
	jmp .L94418
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L94410:
	cmp qword ptr [rbp - 48], 0
	setne al
.L94418:
	movzx ecx, byte ptr [rip + is_ps5debug_broken_v1003]
	test cl, cl
	jne .L94433
	cmp r12d, 598
	ja .L94433
	inc r12d
	test al, al
	jne .L943d0
.L94433:
	test al, al
	je .L9445c
	test cl, cl
	jne .L943a0
	lea rdi, [rip + aOneShotCallThe_3]
	xor eax, eax
	mov dword ptr [rip + menu_install_stage_v1003], 4
	call log_printf_7eef0
	jmp .L943a0
.L9445c:
	mov rsi, qword ptr [rip + one_shot_call_slot_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rdx, r14
	mov ecx, 8
	add rsi, 72
	call read_game_memory_81670
	test eax, eax
	jne .L943a5
	xor ebx, ebx
	cmp qword ptr [r14], -1
	sete bl
	neg ebx
	jmp .L943a5
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size run_one_shot_call_94300, . - run_one_shot_call_94300
.endif

// Writes an 8 byte value into the game, retrying up to a hundred times.
.ifndef FROM_C_write_game_pointer_retrying_a16a0
	.section .text.write_game_pointer_retrying_a16a0,"ax",@progbits
	.globl write_game_pointer_retrying_a16a0
	.type write_game_pointer_retrying_a16a0,@function
write_game_pointer_retrying_a16a0:
	cmp byte ptr [rip + is_ps5debug_broken_v1003], 0
	mov eax, 4294967295
	jne .La171f
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, qword ptr [rip + usleep_ptr]
	mov rbx, rsi
	mov r14, rdi
	lea r15, [rbp - 48]
	xor r13d, r13d
.La16d0:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r14
	mov rdx, r15
	mov ecx, 8
	mov qword ptr [rbp - 48], rbx
	call write_game_memory_83b50
	test eax, eax
	je .La170f
	mov edi, 2000
	call r12
	cmp r13d, 98
	ja .La1708
	inc r13d
	test byte ptr [rip + is_ps5debug_broken_v1003], 1
	je .La16d0
.La1708:
	mov eax, 4294967295
	jmp .La1711
.La170f:
	xor eax, eax
.La1711:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.La171f:
	ret
	.size write_game_pointer_retrying_a16a0, . - write_game_pointer_retrying_a16a0
.endif
