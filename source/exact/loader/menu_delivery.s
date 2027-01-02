// The exact code of loader/menu_delivery.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Applies compact relative relocations of the menu image by adding the load base.
.ifndef FROM_C_apply_packed_relocations
	.section .text.apply_packed_relocations,"ax",@progbits
	.globl apply_packed_relocations
	.type apply_packed_relocations,@function
apply_packed_relocations:
	cmp rsi, 8
	jb .L15205
	push rbx
	mov r11d, 8
	xor eax, eax
	xor r9d, r9d
	jmp .L151a0
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15190:
	add r9, 504
.L15197:
	lea r11, [rax + 8]
	cmp r11, rsi
	ja .L15204
.L151a0:
	mov r10, qword ptr [rdi + rax]
	mov rax, r11
	test r10b, 1
	jne .L151d0
	lea r9, [r10 + 8]
	cmp r9, rcx
	ja .L15204
	test rdx, rdx
	je .L15197
	add qword ptr [rdx + r10], r8
	jmp .L15197
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L151d0:
	lea r11, [r9 + 8]
	mov ebx, 1
	jmp .L151ed
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L151e0:
	inc rbx
	add r11, 8
	cmp rbx, 64
	je .L15190
.L151ed:
	bt r10, rbx
	jae .L151e0
	cmp r11, rcx
	ja .L15204
	test rdx, rdx
	je .L151e0
	add qword ptr [rdx + r11 - 8], r8
	jmp .L151e0
.L15204:
	pop rbx
.L15205:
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
	.size apply_packed_relocations, . - apply_packed_relocations
.endif

// Checks that the console has enough free system memory for the menu.
.ifndef FROM_C_check_free_system_memory
	.section .text.check_free_system_memory,"ax",@progbits
	.globl check_free_system_memory
	.type check_free_system_memory,@function
check_free_system_memory:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	mov qword ptr [rbp - 24], 0
	mov qword ptr [rbp - 32], 8
	call qword ptr [rip + getpid_ptr]
	mov esi, eax
	mov edi, 610
	xor eax, eax
	.byte 0x67,0xe8,0x5d,0xe2,0x05,0x00
	lea rdi, [rip + aVmBudgetsMlock]
	lea rsi, [rbp - 24]
	lea rdx, [rbp - 32]
	xor ecx, ecx
	xor r8d, r8d
	mov r14d, eax
	call qword ptr [rip + sysctlbyname_ptr]
	test eax, eax
	je .L15330
	mov qword ptr [rbp - 24], 0
	xor esi, esi
	jmp .L15376
.L15330:
	mov rsi, qword ptr [rbp - 24]
	cmp r14d, 2
	sete al
	test rsi, rsi
	setne cl
	test al, cl
	je .L15376
	mov rcx, rbx
	mov rax, rsi
	shr rbx, 10
	lea rdi, [rip + aSystemMemoryUM]
	or rcx, 67108864
	shr rax, 20
	cmp rsi, rcx
	jb .L153a6
	lea r8, [rip + byte_a816a4]
	mov esi, eax
	mov edx, 2
	jmp .L1538f
.L15376:
	shr rsi, 20
	shr rbx, 10
	lea rdi, [rip + aSystemMemoryUM]
	lea r8, [rip + byte_a816a4]
	mov edx, r14d
.L1538f:
	mov ecx, ebx
	xor eax, eax
	call log_printf
	mov eax, 1
.L1539d:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.L153a6:
	mov esi, eax
	lea r8, [rip + aNotUsed]
	mov edx, 2
	mov ecx, ebx
	xor eax, eax
	call log_printf
	xor eax, eax
	mov dword ptr [rip + menu_install_stage], 2
	jmp .L1539d
	int3
	int3
	int3
	int3
	int3
	.size check_free_system_memory, . - check_free_system_memory
.endif

// Makes the game itself allocate a block of system memory for the menu.
.ifndef FROM_C_allocate_game_system_memory
	.section .text.allocate_game_system_memory,"ax",@progbits
	.globl allocate_game_system_memory
	.type allocate_game_system_memory,@function
allocate_game_system_memory:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 224
	mov rax, qword ptr [rip + one_shot_call_slot]
	vmovups ymm0, ymmword ptr [rip + menu_delivery_block_b00d90]
	mov rbx, rcx
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 40], 0
	mov byte ptr [rbp - 224], 0
	lea rcx, [rax + 80]
	add rax, 88
	cmp qword ptr [rip + one_shot_call_memory], 0
	mov qword ptr [rbp - 112], rcx
	mov qword ptr [rbp - 104], rbx
	mov qword ptr [rbp - 96], 3
	mov qword ptr [rbp - 88], 0
	mov qword ptr [rbp - 80], rax
	mov qword ptr [rbp - 72], 0
	vmovups ymmword ptr [rbp - 256], ymm0
	je .L15e84
	mov r14, rdi
	mov edi, dword ptr [rip + pid]
	mov r12, rsi
	mov r15, rdx
	mov rsi, rdx
	lea rcx, [rbp - 208]
	xor edx, edx
	mov dword ptr [rip + menu_install_stage], 6
	vzeroupper
	call find_game_memory_map
	test eax, eax
	jle .L15d8a
	movabs rax, 5575848217648522572
	mov ecx, dword ptr [rbp - 200]
	xor rax, qword ptr [rbp - 208]
	xor rcx, 7695973
	or rcx, rax
	jne .L15d8a
	lea rdi, [rip + aSystemMemory0x]
	mov rsi, r15
	xor eax, eax
	call log_printf
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 160]
	lea rdx, [rbp - 56]
	mov rdi, r12
	mov qword ptr [rbp - 160], r15
	mov qword ptr [rbp - 152], rbx
	mov qword ptr [rbp - 56], 0
	vmovups ymmword ptr [rbp - 144], ymm0
	vzeroupper
	call run_one_shot_call
	test eax, eax
	jne .L15d79
	cmp qword ptr [rbp - 56], 0
	je .L15d8a
.L15d79:
	lea rdi, [rip + aSystemMemory0x_0]
	mov rsi, r15
	xor eax, eax
	call log_printf
.L15d8a:
	mov rsi, qword ptr [rip + one_shot_call_slot]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 160]
	mov ecx, 8
	mov qword ptr [rbp - 160], r15
	add rsi, 80
	call write_game_memory
	test eax, eax
	jne .L15e84
	mov rsi, qword ptr [rip + one_shot_call_slot]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 256]
	mov ecx, 16
	add rsi, 88
	call write_game_memory
	test eax, eax
	jne .L15e84
	lea rsi, [rbp - 112]
	lea rdx, [rbp - 48]
	mov rdi, r14
	call run_one_shot_call
	test eax, eax
	jne .L15e84
	mov edx, dword ptr [rbp - 48]
	test rdx, rdx
	jne .L15e69
	mov rsi, qword ptr [rip + one_shot_call_slot]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 40]
	mov ecx, 8
	add rsi, 80
	call read_game_memory
	test eax, eax
	jne .L15e65
	mov rdx, qword ptr [rbp - 40]
	cmp rdx, 16384
	jb .L15e65
	movabs rax, -1099511611393
	and rax, rdx
	jne .L15e65
	lea rdi, [rip + aSystemMemory0x_1]
	mov rsi, rbx
	xor eax, eax
	mov dword ptr [rip + menu_install_stage], 0
	call log_printf
	mov rax, qword ptr [rbp - 40]
	jmp .L15e86
.L15e65:
	mov rdx, qword ptr [rbp - 48]
.L15e69:
	lea rdi, [rip + aSystemMemory0x_2]
	mov rsi, rbx
	xor eax, eax
	mov dword ptr [rip + menu_install_stage], 5
	call log_printf
.L15e84:
	xor eax, eax
.L15e86:
	add rsp, 224
	pop rbx
	pop r12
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
	.size allocate_game_system_memory, . - allocate_game_system_memory
.endif

// Makes the game give back the allocated system memory block.
.ifndef FROM_C_release_game_system_memory
	.section .text.release_game_system_memory,"ax",@progbits
	.globl release_game_system_memory
	.type release_game_system_memory,@function
release_game_system_memory:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 64], rsi
	mov qword ptr [rbp - 56], rdx
	mov qword ptr [rbp - 16], 0
	vmovups ymmword ptr [rbp - 48], ymm0
	test rsi, rsi
	je .L15ef6
	mov rbx, rsi
	lea rsi, [rbp - 64]
	lea rdx, [rbp - 16]
	vzeroupper
	call run_one_shot_call
	test eax, eax
	jne .L15ee5
	cmp qword ptr [rbp - 16], 0
	je .L15ef6
.L15ee5:
	lea rdi, [rip + aSystemMemory0x_0]
	mov rsi, rbx
	xor eax, eax
	call log_printf
.L15ef6:
	add rsp, 56
	pop rbx
	pop rbp
	vzeroupper
	ret
	.size release_game_system_memory, . - release_game_system_memory
.endif

// Restores all hooked slots and frees memory given to the game after a failure.
.ifndef FROM_C_roll_back_game_changes
	.section .text.roll_back_game_changes,"ax",@progbits
	.globl roll_back_game_changes
	.type roll_back_game_changes,@function
roll_back_game_changes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	cmp byte ptr [rip + is_ps5debug_broken], 1
	jne .L1615d
	call connect_ps5debug
	test eax, eax
	je .L1615d
	lea rdi, [rip + aRollbackPs5deb]
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp log_line
.L1615d:
	call remove_one_shot_call
	movsxd rax, dword ptr [rip + installed_hook_count]
	test rax, rax
	jle .L161e9
	lea r13, [rax + 1]
	shl rax, 4
	lea rcx, [rip + hook_slot_backups]
	lea r14, [rip + aRollbackSlot0x]
	lea rbx, [rax + rcx - 8]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L16190:
	mov r15, qword ptr [rbx - 8]
	mov r12, qword ptr [rbx]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 96]
	mov ecx, 8
	mov rsi, r15
	mov qword ptr [rbp - 96], r12
	call write_game_memory
	test eax, eax
	lea rcx, [rip + aFailed]
	lea rax, [rip + aOk]
	mov rdi, r14
	mov rsi, r15
	mov rdx, r12
	cmove rcx, rax
	xor eax, eax
	call log_printf
	dec r13
	add rbx, -16
	cmp r13, 1
	ja .L16190
	mov eax, dword ptr [rip + installed_hook_count]
.L161e9:
	test eax, eax
	je .L161f8
	mov edi, 100000
	call qword ptr [rip + usleep_ptr]
.L161f8:
	cmp qword ptr [rip + is_game_modified], 0
	movabs rbx, 627065225216
	mov dword ptr [rip + installed_hook_count], 0
	mov dword ptr [rbp - 96], 0
	je .L1625a
	mov edi, dword ptr [rip + pid]
	lea rsi, [rbx + 2096]
	lea rdx, [rbp - 96]
	mov ecx, 4
	call read_game_memory
	test eax, eax
	jne .L1625a
	cmp dword ptr [rbp - 96], 0
	je .L1625a
	lea rdi, [rip + aDataLeonidaCon_2]
	call qword ptr [rip + remove_ptr]
	mov qword ptr [rip + is_game_modified], 0
.L1625a:
	cmp byte ptr [rip + byte_368a988], 1
	jne .L1627d
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + menu_delivery_data_b00e40]
	mov rsi, rbx
	mov ecx, 2096
	call write_game_memory
.L1627d:
	cmp qword ptr [rip + rollback_pending_value], 0
	je .L162a8
	mov rdi, qword ptr [rip + long_368a8d8]
	call prepare_one_shot_call
	test eax, eax
	je .L16306
	lea rdi, [rip + aOurMemoryStays]
	call log_line
	jmp .L1642b
.L162a8:
	mov rsi, qword ptr [rip + menu_image_address]
	test rsi, rsi
	je .L162c5
	mov edi, dword ptr [rip + pid]
	mov edx, dword ptr [rip + rollback_memory_size]
	call free_game_memory
.L162c5:
	mov rsi, qword ptr [rip + menu_control_memory]
	test rsi, rsi
	je .L162e1
	mov edi, dword ptr [rip + pid]
	mov edx, 16384
	call free_game_memory
.L162e1:
	mov rsi, qword ptr [rip + menu_code_memory]
	test rsi, rsi
	je .L1642b
	mov edi, dword ptr [rip + pid]
	mov edx, 65536
	call free_game_memory
	jmp .L1642b
.L16306:
	mov rbx, qword ptr [rip + menu_image_address]
	mov rdi, qword ptr [rip + rollback_pending_value]
	mov eax, dword ptr [rip + rollback_memory_size]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 96], rbx
	mov qword ptr [rbp - 88], rax
	vmovups ymmword ptr [rbp - 80], ymm0
	test rbx, rbx
	je .L1636f
	lea rsi, [rbp - 96]
	lea rdx, [rbp - 48]
	vzeroupper
	call run_one_shot_call
	vxorps xmm0, xmm0, xmm0
	test eax, eax
	jne .L16357
	cmp qword ptr [rbp - 48], 0
	je .L1636f
.L16357:
	lea rdi, [rip + aSystemMemory0x_0]
	mov rsi, rbx
	xor eax, eax
	vzeroupper
	call log_printf
	vxorps xmm0, xmm0, xmm0
.L1636f:
	mov rbx, qword ptr [rip + menu_code_memory]
	mov rdi, qword ptr [rip + rollback_pending_value]
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 96], rbx
	mov qword ptr [rbp - 88], 65536
	vmovups ymmword ptr [rbp - 80], ymm0
	test rbx, rbx
	je .L163c7
	lea rsi, [rbp - 96]
	lea rdx, [rbp - 48]
	vzeroupper
	call run_one_shot_call
	test eax, eax
	jne .L163b6
	cmp qword ptr [rbp - 48], 0
	je .L163c7
.L163b6:
	lea rdi, [rip + aSystemMemory0x_0]
	mov rsi, rbx
	xor eax, eax
	call log_printf
.L163c7:
	mov rbx, qword ptr [rip + menu_control_memory]
	mov rdi, qword ptr [rip + rollback_pending_value]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 96], rbx
	mov qword ptr [rbp - 88], 16384
	vmovups ymmword ptr [rbp - 80], ymm0
	test rbx, rbx
	je .L16423
	lea rsi, [rbp - 96]
	lea rdx, [rbp - 48]
	vzeroupper
	call run_one_shot_call
	test eax, eax
	jne .L16412
	cmp qword ptr [rbp - 48], 0
	je .L16423
.L16412:
	lea rdi, [rip + aSystemMemory0x_0]
	mov rsi, rbx
	xor eax, eax
	call log_printf
.L16423:
	vzeroupper
	call remove_one_shot_call
.L1642b:
	mov qword ptr [rip + rollback_pending_value], 0
	mov qword ptr [rip + menu_code_memory], 0
	mov qword ptr [rip + menu_control_memory], 0
	mov qword ptr [rip + menu_image_address], 0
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
	int3
	int3
	int3
	.size roll_back_game_changes, . - roll_back_game_changes
.endif

// Steps through the menu image and returns the next read only section.
.ifndef FROM_C_next_readonly_menu_section
	.section .text.next_readonly_menu_section,"ax",@progbits
	.globl next_readonly_menu_section
	.type next_readonly_menu_section,@function
next_readonly_menu_section:
	mov r8d, dword ptr [rdi]
	xor eax, eax
	test r8d, r8d
	js .L1693c
	push rbp
	push r15
	push r14
	push r12
	push rbx
	lea r10, [rip + data_b4d1c0]
	movzx r9d, word ptr [r10 + 60]
	cmp r8d, r9d
	jae .L16934
	mov r11, r8
	shl r11, 6
	add r11, qword ptr [r10 + 40]
	lea r10, [r10 + r11 + 32]
	lea r11, [rip + data_e1bab8]
	sub r11, qword ptr [rip + pointer_a728a8]
	jmp .L168d9
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L168d0:
	add r10, 64
	cmp r8d, r9d
	jae .L16934
.L168d9:
	inc r8d
	mov dword ptr [rdi], r8d
	mov ebx, dword ptr [r10 - 24]
	and ebx, 3
	cmp ebx, 2
	jne .L168d0
	cmp dword ptr [r10 - 28], 8
	mov rbx, qword ptr [r10]
	mov r14, qword ptr [r10 - 8]
	mov r12, r11
	sete bpl
	test rbx, rbx
	sete r15b
	or r15b, bpl
	sub r12, r14
	setb bpl
	or bpl, r15b
	cmp rbx, r12
	seta r15b
	or r15b, bpl
	test r15b, 1
	jne .L168d0
	mov qword ptr [rsi], r14
	mov rax, qword ptr [r10 - 16]
	mov qword ptr [rdx], rax
	mov eax, 1
	mov qword ptr [rcx], rbx
.L16934:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.L1693c:
	ret
	int3
	int3
	int3
	.size next_readonly_menu_section, . - next_readonly_menu_section
.endif

// Finds the .text section of the carried menu image.
.ifndef FROM_C_find_menu_text_section
	.section .text.find_menu_text_section,"ax",@progbits
	.globl find_menu_text_section
	.type find_menu_text_section,@function
find_menu_text_section:
	push rbp
	push r15
	push r14
	push r12
	push rbx
	lea r11, [rip + data_b4d1c0]
	xor eax, eax
	movzx r9d, word ptr [r11 + 62]
	movzx r10d, word ptr [r11 + 60]
	cmp r9w, r10w
	jae .L16a38
	mov rcx, qword ptr [r11 + 40]
	shl r9d, 6
	lea r8, [r11 + rcx]
	mov rbx, qword ptr [r9 + r8 + 24]
	mov r14, qword ptr [r9 + r8 + 32]
	lea r9, [rip + data_e1bab8]
	sub r9, r11
	mov r15, r9
	sub r15, rbx
	setb bpl
	cmp r14, r15
	seta r15b
	or r15b, bpl
	jne .L16a38
	add rbx, r11
	lea rax, [rcx + r11 + 32]
	shl r10d, 6
	xor r11d, r11d
	mov ebp, 2019914798
	jmp .L169c9
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L169c0:
	add r11, 64
	cmp r10, r11
	je .L16a36
.L169c9:
	mov r15d, dword ptr [rax + r11 - 32]
	mov r12, r14
	sub r12, r15
	jbe .L169c0
	cmp r12, 6
	jb .L169c0
	mov r12d, dword ptr [rbx + r15]
	movzx r15d, word ptr [rbx + r15 + 4]
	xor r12d, ebp
	xor r15d, 116
	or r15d, r12d
	jne .L169c0
	mov r10, qword ptr [r11 + r8 + 24]
	sub r9, r10
	setb bl
	xor eax, eax
	cmp dword ptr [r11 + r8 + 4], 1
	jne .L16a38
	mov r8, qword ptr [r11 + r8 + 32]
	test r8, r8
	je .L16a38
	test bl, bl
	jne .L16a38
	cmp r8, r9
	ja .L16a38
	add rcx, qword ptr [rip + pointer_a728a8]
	mov qword ptr [rdi], r10
	mov rax, qword ptr [r11 + rcx + 16]
	mov qword ptr [rsi], rax
	mov qword ptr [rdx], r8
	mov eax, 1
	jmp .L16a38
.L16a36:
	xor eax, eax
.L16a38:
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
	int3
	.size find_menu_text_section, . - find_menu_text_section
.endif

// Adjusts listed 32 bit offsets in the menu code by a slide value.
.ifndef FROM_C_rebase_menu_code_offsets
	.section .text.rebase_menu_code_offsets,"ax",@progbits
	.globl rebase_menu_code_offsets
	.type rebase_menu_code_offsets,@function
rebase_menu_code_offsets:
	test rdx, rdx
	je .L16acd
	push rbp
	push rbx
	mov rax, rdx
	xor ecx, ecx
	lea r8, [rip + menu_delivery_data_b01670]
	xor r9d, r9d
	neg rax
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L16a70:
	xor r11d, r11d
	xor r10d, r10d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16a80:
	movzx ebx, byte ptr [rcx + r8]
	inc rcx
	mov ebp, ebx
	and ebx, 127
	shlx rbx, rbx, r11
	add r11, 7
	or r10, rbx
	test bpl, bpl
	js .L16a80
	mov r11, r10
	shr r11
	lea rbx, [r11 + r9 + 4]
	cmp rbx, rsi
	ja .L16ad0
	add r9, r11
	test r10b, 1
	mov r11d, eax
	cmove r11d, edx
	add dword ptr [rdi + r9], r11d
	cmp rcx, 4831
	jb .L16a70
	xor eax, eax
	jmp .L16ad5
.L16acd:
	xor eax, eax
	ret
.L16ad0:
	mov eax, 4294967295
.L16ad5:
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
	.size rebase_menu_code_offsets, . - rebase_menu_code_offsets
.endif

// Writes built in data files and prepares the mailboxes the menu uses to talk to the loader.
.ifndef FROM_C_set_up_menu_data_boxes
	.section .text.set_up_menu_data_boxes,"ax",@progbits
	.globl set_up_menu_data_boxes
	.type set_up_menu_data_boxes,@function
set_up_menu_data_boxes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1208
	vpxor xmm0, xmm0, xmm0
	xor r13d, r13d
	mov qword ptr [rbp - 48], rdi
	mov qword ptr [rbp - 976], 0
	vmovdqu ymmword ptr [rbp - 1008], ymm0
	mov dword ptr [rbp - 1008], 827212104
	jmp .L17433
	.byte 0x66,0x90
.L173d0:
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
	mov r13, qword ptr [rbp - 136]
	lea rbx, [rbp - 672]
.L173e7:
	mov rsi, qword ptr [rbp - 144]
	mov rdi, rbx
	mov edx, r15d
	call write_file_atomically
	test eax, eax
	lea rcx, [rip + aFailedErrno]
	lea rdx, [rip + aOk]
	lea rdi, [rip + aHelperSWritten]
	mov rsi, rbx
	cmove rcx, rdx
	neg eax
	mov rdx, r15
	mov r8d, eax
	xor eax, eax
	call log_printf
.L17426:
	inc r13
	cmp r13, 6
	je .L17549
.L17433:
	lea r15, [r13 + 2*r13]
	lea r14, [rip + pointer_a344a0]
	lea rbx, [rbp - 672]
	mov esi, 96
	lea rdx, [rip + aDataLeonidaDat]
	xor eax, eax
	mov rcx, qword ptr [r14 + 8*r15]
	mov r12, qword ptr [r14 + 8*r15 + 8]
	mov rdi, rbx
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov r15, qword ptr [r14 + 8*r15 + 16]
	mov rdi, rbx
	lea rsi, [rip + aRb]
	mov qword ptr [rbp - 144], r12
	sub r15, r12
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L173e7
	mov qword ptr [rbp - 136], r13
	mov r14, rax
	xor r12d, r12d
	lea r13, [rip + menu_delivery_data_36aee80]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L174b0:
	mov esi, 1
	mov edx, 65536
	mov rdi, r13
	mov rcx, r14
	call qword ptr [rip + fread_ptr]
	test rax, rax
	je .L17510
	lea rbx, [rax + r12]
	lea r13, [rip + menu_delivery_data_36aee80]
	cmp rbx, r15
	ja .L173d0
	add r12, qword ptr [rbp - 144]
	mov rdi, r13
	mov rdx, rax
	mov rsi, r12
	call qword ptr [rip + memcmp_ptr]
	mov r12, rbx
	test eax, eax
	je .L174b0
	jmp .L173d0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L17510:
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
	mov r13, qword ptr [rbp - 136]
	lea rbx, [rbp - 672]
	cmp r12, r15
	jne .L173e7
	lea rdi, [rip + aHelperSUpToDat]
	mov rsi, rbx
	mov rdx, r15
	xor eax, eax
	call log_printf
	jmp .L17426
.L17549:
	lea rdi, [rip + aDataLeonidaIma]
	lea rsi, [rbp - 672]
	call qword ptr [rip + stat_ptr]
	test eax, eax
	je .L175b3
	lea rsi, [rip + menu_delivery_data_1d9b730]
	lea rbx, [rip + menu_delivery_data_2113095]
	lea r14, [rip + aDataLeonidaIma]
	mov rdi, r14
	sub rbx, rsi
	mov edx, ebx
	call write_file_atomically
	test eax, eax
	lea rcx, [rip + aOk]
	lea r8, [rip + aFailedErrno]
	lea rdi, [rip + aHelperBuiltInS]
	mov rsi, r14
	mov rdx, rbx
	cmove r8, rcx
	neg eax
	mov rcx, r8
	mov r8d, eax
	xor eax, eax
	call log_printf
.L175b3:
	mov rbx, qword ptr [rip + mkdir_ptr]
	lea rdi, [rip + aDataLeonidaXml]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaXml_0]
	mov esi, 511
	call rbx
	mov rbx, qword ptr [rbp - 48]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 1008]
	mov ecx, 40
	lea rsi, [rbx + 64632]
	call write_game_memory
	test eax, eax
	je .L17608
	lea rdi, [rip + aWarnAnimations]
	call log_line
.L17608:
	mov edi, dword ptr [rip + pid]
	vpxor xmm0, xmm0, xmm0
	lea rsi, [rbx + 64672]
	lea rdx, [rbp - 1232]
	mov ecx, 128
	vmovdqu ymmword ptr [rbp - 1232], ymm0
	vmovdqu ymmword ptr [rbp - 1136], ymm0
	vmovdqu ymmword ptr [rbp - 1168], ymm0
	vmovdqu ymmword ptr [rbp - 1200], ymm0
	mov dword ptr [rbp - 1232], 827606088
	vzeroupper
	call write_game_memory
	test eax, eax
	je .L17667
	lea rdi, [rip + aWarnDataTables]
	call log_line
.L17667:
	mov edi, dword ptr [rip + pid]
	vpxor xmm0, xmm0, xmm0
	lea rsi, [rbx + 65472]
	lea rdx, [rbp - 1072]
	mov ecx, 64
	vmovdqu ymmword ptr [rbp - 1072], ymm0
	vmovdqu ymmword ptr [rbp - 1040], ymm0
	mov dword ptr [rbp - 1072], 1161909580
	vzeroupper
	call write_game_memory
	test eax, eax
	je .L176b6
	lea rdi, [rip + aWarnLuaPlugins]
	call log_line
.L176b6:
	mov edi, dword ptr [rip + pid]
	vpxor xmm0, xmm0, xmm0
	lea rsi, [rbx + 64592]
	lea rdx, [rbp - 960]
	mov ecx, 40
	mov qword ptr [rbp - 928], 0
	vmovdqu ymmword ptr [rbp - 960], ymm0
	mov dword ptr [rbp - 960], 826691400
	vzeroupper
	call write_game_memory
	test eax, eax
	je .L17708
	lea rdi, [rip + aWarnOutfitsMai]
	call log_line
.L17708:
	lea rdi, [rip + menu_theme_box]
	mov edx, 1104
	xor esi, esi
	xor ebx, ebx
	call qword ptr [rip + memset_ptr]
	lea rdi, [rip + aDataLeonidaCon_5]
	lea rsi, [rip + aRb]
	mov dword ptr [rip + menu_theme_box], 827345992
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L17794
	lea rdi, [rip + menu_delivery_data_36aea80]
	mov esi, 1
	mov edx, 512
	mov rcx, rax
	mov r14, rax
	call qword ptr [rip + fread_ptr]
	mov rdi, r14
	mov r15, rax
	call qword ptr [rip + fclose_ptr]
	test r15d, r15d
	mov eax, 2147614725
	lea rdx, [rip + byte_a816a4]
	lea rcx, [rip + aReadError]
	cmovg eax, r15d
	cmovg ebx, r15d
	cmovg rcx, rdx
	mov dword ptr [rip + theme_config_value], eax
	jmp .L177bf
.L17794:
	call qword ptr [rip + __error_ptr]
	mov ecx, 2147614720
	or ecx, dword ptr [rax]
	lea rax, [rip + aNoFileYet]
	mov dword ptr [rip + theme_config_value], ecx
	cmp ecx, 2147614722
	lea rcx, [rip + aReadError]
	cmove rcx, rax
.L177bf:
	lea rdi, [rip + aHelperSDBytesS]
	lea rsi, [rip + aDataLeonidaCon_5]
	mov edx, ebx
	xor eax, eax
	xor r14d, r14d
	call log_printf
	lea rdi, [rip + aDataLeonidaCon_6]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L17845
	lea rdi, [rip + menu_delivery_data_36aec80]
	mov esi, 1
	mov edx, 512
	mov rcx, rax
	mov rbx, rax
	call qword ptr [rip + fread_ptr]
	mov rdi, rbx
	mov r15, rax
	call qword ptr [rip + fclose_ptr]
	test r15d, r15d
	mov eax, 2147614725
	lea rdx, [rip + byte_a816a4]
	lea rcx, [rip + aReadError]
	cmovg eax, r15d
	cmovg r14d, r15d
	cmovg rcx, rdx
	mov dword ptr [rip + layout_config_value], eax
	jmp .L17870
.L17845:
	call qword ptr [rip + __error_ptr]
	mov ecx, 2147614720
	or ecx, dword ptr [rax]
	lea rax, [rip + aNoFileYet]
	mov dword ptr [rip + layout_config_value], ecx
	cmp ecx, 2147614722
	lea rcx, [rip + aReadError]
	cmove rcx, rax
.L17870:
	lea rdi, [rip + aHelperSDBytesS]
	lea rsi, [rip + aDataLeonidaCon_6]
	mov edx, r14d
	xor eax, eax
	xor ebx, ebx
	call log_printf
	mov r15, qword ptr [rbp - 48]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + menu_theme_box]
	mov ecx, 1104
	lea rsi, [r15 + 63488]
	mov qword ptr [rip + menu_mailbox_address], rsi
	call write_game_memory
	test eax, eax
	je .L178cc
	mov qword ptr [rip + menu_mailbox_address], 0
	mov eax, 4294967295
	jmp .L18b19
.L178cc:
	movabs rdi, 627065225216
	lea rsi, [rbp - 152]
	mov edx, 8
	xor ecx, ecx
	mov qword ptr [rbp - 152], 0
	mov dword ptr [rbp - 84], 0
	call copy_game_memory_direct
	lea rdx, [rip + aPs5debug]
	test eax, eax
	jne .L17950
	movabs rax, 3624357859683418690
	cmp qword ptr [rbp - 152], rax
	jne .L17950
	mov rdi, qword ptr [rip + menu_mailbox_address]
	lea rsi, [rbp - 84]
	mov edx, 4
	mov ecx, 1
	add rdi, 4
	call copy_game_memory_direct
	xor ebx, ebx
	test eax, eax
	lea rax, [rip + aKernelCopyinOu]
	lea rdx, [rip + aPs5debug]
	sete bl
	cmove rdx, rax
.L17950:
	mov rsi, qword ptr [rip + menu_mailbox_address]
	lea rdi, [rip + aHelperBox0xLxG]
	xor eax, eax
	mov dword ptr [rip + is_direct_memory_access_enabled], ebx
	call log_printf
	cmp byte ptr [rip + menu_delivery_byte_36bee80], 0
	mov dword ptr [rbp - 672], 826431304
	jne .L17994
	lea rdi, [rip + header_picture_lock]
	xor esi, esi
	mov byte ptr [rip + menu_delivery_byte_36bee80], 1
	call qword ptr [rip + pthread_mutex_init_ptr]
.L17994:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rax, [r15 + 65344]
	je .L17ba1
	lea rsi, [rbp - 672]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	je .L179d1
.L179c5:
	lea rdi, [rip + aWarnWebMailbox]
	call log_line
.L179d1:
	mov rbx, qword ptr [rip + pthread_mutex_init_ptr]
	lea rdi, [rip + web_render_lock]
	xor esi, esi
	call rbx
	lea rdi, [rip + data_35541f8]
	xor esi, esi
	call rbx
	lea rdi, [rip + aDataLeonidaWeb]
	lea rsi, [rip + modes]
	mov dword ptr [rip + web_render_server_port], 9050
	call qword ptr [rip + fopen_ptr]
	mov r14, rax
	test rax, rax
	je .L17b70
	lea rdi, [rbp - 672]
	mov esi, 512
	mov rdx, r14
	call qword ptr [rip + fgets_ptr]
	test rax, rax
	je .L17b63
	lea r15, [rbp - 672]
	movabs rbx, 4294976512
	jmp .L17a7a
.L17a49:
	mov rdi, r12
	call qword ptr [rip + atoi_ptr]
	mov dword ptr [rip + web_render_server_port], eax
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L17a60:
	mov rdi, r15
	mov esi, 512
	mov rdx, r14
	call qword ptr [rip + fgets_ptr]
	test rax, rax
	je .L17b63
.L17a7a:
	mov rdi, r15
	mov esi, 61
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L17a60
	mov r12, rax
	mov r13, rax
	mov byte ptr [rax], 0
	inc r12
	mov rdi, r12
	call qword ptr [rip + strlen_ptr]
	test rax, rax
	jle .L17ad1
	add rax, 2
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L17ab0:
	movzx ecx, byte ptr [r13 + rax - 2]
	cmp rcx, 32
	ja .L17ad1
	bt rbx, rcx
	jae .L17ad1
	mov byte ptr [r13 + rax - 2], 0
	dec rax
	cmp rax, 2
	ja .L17ab0
.L17ad1:
	mov eax, dword ptr [rbp - 672]
	movzx edx, byte ptr [rbp - 668]
	mov ecx, 1953722216
	xor eax, ecx
	or edx, eax
	je .L17b40
	mov eax, dword ptr [rbp - 672]
	movzx edx, byte ptr [rbp - 668]
	mov ecx, 1953656688
	xor eax, ecx
	or edx, eax
	je .L17a49
	movzx edx, word ptr [rbp - 668]
	mov eax, dword ptr [rbp - 672]
	mov ecx, 1701539700
	xor eax, ecx
	xor edx, 110
	or edx, eax
	jne .L17a60
	mov esi, 128
	lea rdi, [rip + web_render_auth_token]
	jmp .L17b4c
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L17b40:
	mov esi, 256
	lea rdi, [rip + web_render_server_host]
.L17b4c:
	lea rdx, [rip + aS]
	mov rcx, r12
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	jmp .L17a60
.L17b63:
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
	mov r15, qword ptr [rbp - 48]
.L17b70:
	cmp byte ptr [rip + web_render_server_host], 0
	je .L17bc8
	lea rdi, [rip + web_render_auth_token]
	call qword ptr [rip + strlen_ptr]
	cmp rax, 16
	mov eax, dword ptr [rip + web_render_server_port]
	setae cl
	dec eax
	cmp eax, 65535
	setb al
	and al, cl
	jmp .L17bca
.L17ba1:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 672]
	mov rsi, rax
	mov ecx, 4
	call write_game_memory
	test eax, eax
	jne .L179c5
	jmp .L179d1
.L17bc8:
	xor eax, eax
.L17bca:
	movzx eax, al
	mov dword ptr [rip + is_web_render_configured], eax
	test r14, r14
	je .L17c00
	lea rcx, [rip + aRemoteRenderer]
	lea rsi, [rip + aDataLeonidaWeb_0]
	test eax, eax
	lea rdi, [rip + aWebrenderS]
	cmovne rsi, rcx
	xor eax, eax
	call log_printf
	mov eax, dword ptr [rip + is_web_render_configured]
.L17c00:
	xor ecx, ecx
	test eax, eax
	lea rax, [r15 + 65392]
	mov dword ptr [rbp - 848], 826426952
	setne cl
	shl ecx, 2
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov dword ptr [rbp - 844], ecx
	je .L17c8e
	lea rsi, [rbp - 848]
	mov rdi, rax
	mov edx, 8
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	je .L17c53
.L17c47:
	lea rdi, [rip + aWarnFramebuffe]
	call log_line
.L17c53:
	vmovdqu xmm0, xmmword ptr [rip + menu_delivery_block_ab5920]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rax, [r15 + 65408]
	vmovdqa xmmword ptr [rbp - 672], xmm0
	je .L17cae
	lea rsi, [rbp - 672]
	mov rdi, rax
	mov edx, 8
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L17cc8
.L17c8e:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 848]
	mov rsi, rax
	mov ecx, 8
	call write_game_memory
	test eax, eax
	jne .L17c47
	jmp .L17c53
.L17cae:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 672]
	mov rsi, rax
	mov ecx, 8
	call write_game_memory
.L17cc8:
	test eax, eax
	lea rax, [rip + aBoxInstalledSt]
	lea rdi, [rip + aBoxNotWrittenC]
	cmove rdi, rax
	xor eax, eax
	call log_tv_message
	xor ecx, ecx
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rax, [r15 + 65424]
	mov dword ptr [rbp - 672], 826429512
	setne cl
	mov dword ptr [rbp - 668], ecx
	mov qword ptr [rbp - 664], 0
	je .L17d41
	lea rsi, [rbp - 672]
	mov rdi, rax
	mov edx, 8
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	je .L17d5f
.L17d30:
	lea rdi, [rip + aHdrpicBoxNotWr]
	call log_line
	jmp .L17dd5
.L17d41:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 672]
	mov rsi, rax
	mov ecx, 8
	call write_game_memory
	test eax, eax
	jne .L17d30
.L17d5f:
	mov qword ptr [rip + header_box_address], r15
	mov dword ptr [rip + data_36beea8], 1
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L17d9e
	lea rdi, [rip + data_36beea0]
	lea rdx, [rip + run_header_picture_thread]
	xor esi, esi
	xor ecx, ecx
	call qword ptr [rip + pthread_create_ptr]
	test eax, eax
	je .L17db6
	lea rdi, [rip + aHdrpicThreadNo]
	jmp .L17da5
.L17d9e:
	lea rdi, [rip + aHdrpicOffGameM]
.L17da5:
	call log_line
	mov dword ptr [rip + data_36beea8], 0
	jmp .L17dd5
.L17db6:
	lea rdi, [rip + aHdrpicBoxInsta]
	lea rsi, [rip + aDataLeonidaIma_0]
	xor eax, eax
	mov dword ptr [rip + data_36beeac], 1
	call log_printf
.L17dd5:
	vpxor xmm0, xmm0, xmm0
	mov dl, 55
	xor eax, eax
	lea rcx, [rip + a77076d0a7318a5]
	vmovdqu ymmword ptr [rbp - 1104], ymm0
	.byte 0x0f,0x1f,0x40,0x00
.L17df0:
	movzx esi, byte ptr [rcx + 2*rax + 1]
	test sil, sil
	je .L17e3f
	xor edi, edi
	cmp dl, 58
	mov r8d, esi
	setge dil
	or r8b, 32
	lea edi, [rdi + 8*rdi]
	add r8b, -87
	add dil, dl
	lea edx, [rsi - 48]
	cmp sil, 58
	movzx esi, r8b
	movzx edx, dl
	cmovl esi, edx
	movzx edx, byte ptr [rcx + 2*rax + 2]
	shl dil, 4
	or dil, sil
	mov byte ptr [rbp + rax - 80], dil
	inc rax
	cmp rax, 32
	jne .L17df0
.L17e3f:
	mov dl, 53
	xor eax, eax
	lea rcx, [rip + a5dab087e624a8a]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L17e50:
	movzx esi, byte ptr [rcx + 2*rax + 1]
	test sil, sil
	je .L17ea2
	xor edi, edi
	cmp dl, 58
	mov r8d, esi
	setge dil
	or r8b, 32
	lea edi, [rdi + 8*rdi]
	add r8b, -87
	add dil, dl
	lea edx, [rsi - 48]
	cmp sil, 58
	movzx esi, r8b
	movzx edx, dl
	cmovl esi, edx
	movzx edx, byte ptr [rcx + 2*rax + 2]
	shl dil, 4
	or dil, sil
	mov byte ptr [rbp + rax - 784], dil
	inc rax
	cmp rax, 32
	jne .L17e50
.L17ea2:
	lea rdx, [rip + data_b02ad0]
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 80]
	vzeroupper
	call x25519_scalar_multiply
	mov cl, 56
	xor edx, edx
	lea rax, [rip + a8520f0098930a7]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L17ed0:
	movzx esi, byte ptr [rax + 2*rdx + 1]
	test sil, sil
	je .L17f27
	xor edi, edi
	cmp cl, 58
	mov r8d, esi
	setge dil
	or r8b, 32
	lea edi, [rdi + 8*rdi]
	add r8b, -87
	add dil, cl
	lea ecx, [rsi - 48]
	cmp sil, 58
	movzx esi, r8b
	movzx ecx, cl
	cmovl esi, ecx
	movzx ecx, byte ptr [rax + 2*rdx + 2]
	shl dil, 4
	or dil, sil
	mov byte ptr [rbp + rdx - 672], dil
	inc rdx
	cmp rdx, 32
	jne .L17ed0
	mov edx, 32
.L17f27:
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 672]
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L17f48
	lea r14, [rip + aX25519APub]
	jmp .L1876b
.L17f48:
	lea rdx, [rip + data_b02ad0]
	lea rdi, [rbp - 848]
	lea rsi, [rbp - 784]
	call x25519_scalar_multiply
	mov cl, 100
	xor edx, edx
	lea rax, [rip + aDe9edb7d7b7dc1]
	nop dword ptr [rax]
.L17f70:
	movzx esi, byte ptr [rax + 2*rdx + 1]
	test sil, sil
	je .L17fc7
	xor edi, edi
	cmp cl, 58
	mov r8d, esi
	setge dil
	or r8b, 32
	lea edi, [rdi + 8*rdi]
	add r8b, -87
	add dil, cl
	lea ecx, [rsi - 48]
	cmp sil, 58
	movzx esi, r8b
	movzx ecx, cl
	cmovl esi, ecx
	movzx ecx, byte ptr [rax + 2*rdx + 2]
	shl dil, 4
	or dil, sil
	mov byte ptr [rbp + rdx - 672], dil
	inc rdx
	cmp rdx, 32
	jne .L17f70
	mov edx, 32
.L17fc7:
	lea rdi, [rbp - 848]
	lea rsi, [rbp - 672]
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L17feb
	lea r14, [rip + aX25519BPub]
	jmp .L1876b
.L17feb:
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 80]
	lea rdx, [rbp - 848]
	call x25519_scalar_multiply
	lea r14, [rip + aX25519Shared]
	test eax, eax
	jne .L1876b
	mov cl, 52
	xor edx, edx
	lea rax, [rip + a4a5d9d5ba4ce2d]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L18020:
	movzx esi, byte ptr [rax + 2*rdx + 1]
	test sil, sil
	je .L18077
	xor edi, edi
	cmp cl, 58
	mov r8d, esi
	setge dil
	or r8b, 32
	lea edi, [rdi + 8*rdi]
	add r8b, -87
	add dil, cl
	lea ecx, [rsi - 48]
	cmp sil, 58
	movzx esi, r8b
	movzx ecx, cl
	cmovl esi, ecx
	movzx ecx, byte ptr [rax + 2*rdx + 2]
	shl dil, 4
	or dil, sil
	mov byte ptr [rbp + rdx - 672], dil
	inc rdx
	cmp rdx, 32
	jne .L18020
	mov edx, 32
.L18077:
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 672]
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L1876b
	lea rcx, [rip + aLo1SrvChan]
	lea rdi, [rbp - 672]
	lea rsi, [rbp - 128]
	xor edx, edx
	xor r14d, r14d
	call chacha20_block
	vmovdqu ymm0, ymmword ptr [rbp - 672]
	vmovups ymm1, ymmword ptr [rbp - 640]
	mov cl, 101
	lea rax, [rip + aE08466f497f203]
	vmovdqu ymmword ptr [rbp - 720], ymm0
	vmovups ymmword ptr [rbp - 912], ymm1
	mov byte ptr [rbp - 672], 0
	mov byte ptr [rbp - 671], 0
	mov byte ptr [rbp - 670], 0
	mov byte ptr [rbp - 669], 0
	mov byte ptr [rbp - 668], 0
	mov byte ptr [rbp - 667], 0
	mov byte ptr [rbp - 666], 0
	mov byte ptr [rbp - 665], 0
	mov byte ptr [rbp - 664], 0
	mov byte ptr [rbp - 663], 0
	mov byte ptr [rbp - 662], 0
	mov byte ptr [rbp - 661], 0
	mov byte ptr [rbp - 660], 0
	mov byte ptr [rbp - 659], 0
	mov byte ptr [rbp - 658], 0
	mov byte ptr [rbp - 657], 0
	mov byte ptr [rbp - 656], 0
	mov byte ptr [rbp - 655], 0
	mov byte ptr [rbp - 654], 0
	mov byte ptr [rbp - 653], 0
	mov byte ptr [rbp - 652], 0
	mov byte ptr [rbp - 651], 0
	mov byte ptr [rbp - 650], 0
	mov byte ptr [rbp - 649], 0
	mov byte ptr [rbp - 648], 0
	mov byte ptr [rbp - 647], 0
	mov byte ptr [rbp - 646], 0
	mov byte ptr [rbp - 645], 0
	mov byte ptr [rbp - 644], 0
	mov byte ptr [rbp - 643], 0
	mov byte ptr [rbp - 642], 0
	mov byte ptr [rbp - 641], 0
	mov byte ptr [rbp - 640], 0
	mov byte ptr [rbp - 639], 0
	mov byte ptr [rbp - 638], 0
	mov byte ptr [rbp - 637], 0
	mov byte ptr [rbp - 636], 0
	mov byte ptr [rbp - 635], 0
	mov byte ptr [rbp - 634], 0
	mov byte ptr [rbp - 633], 0
	mov byte ptr [rbp - 632], 0
	mov byte ptr [rbp - 631], 0
	mov byte ptr [rbp - 630], 0
	mov byte ptr [rbp - 629], 0
	mov byte ptr [rbp - 628], 0
	mov byte ptr [rbp - 627], 0
	mov byte ptr [rbp - 626], 0
	mov byte ptr [rbp - 625], 0
	mov byte ptr [rbp - 624], 0
	mov byte ptr [rbp - 623], 0
	mov byte ptr [rbp - 622], 0
	mov byte ptr [rbp - 621], 0
	mov byte ptr [rbp - 620], 0
	mov byte ptr [rbp - 619], 0
	mov byte ptr [rbp - 618], 0
	mov byte ptr [rbp - 617], 0
	mov byte ptr [rbp - 616], 0
	mov byte ptr [rbp - 615], 0
	mov byte ptr [rbp - 614], 0
	mov byte ptr [rbp - 613], 0
	mov byte ptr [rbp - 612], 0
	mov byte ptr [rbp - 611], 0
	mov byte ptr [rbp - 610], 0
	mov byte ptr [rbp - 609], 0
.L18295:
	movzx edx, byte ptr [rax + 2*r14 + 1]
	test dl, dl
	je .L182ec
	xor esi, esi
	cmp cl, 58
	mov edi, edx
	setge sil
	or dil, 32
	lea esi, [rsi + 8*rsi]
	add dil, -87
	add sil, cl
	lea ecx, [rdx - 48]
	cmp dl, 58
	movzx edx, dil
	movzx ecx, cl
	cmovl edx, ecx
	movzx ecx, byte ptr [rax + 2*r14 + 2]
	shl sil, 4
	or sil, dl
	mov byte ptr [rbp + r14 - 672], sil
	inc r14
	cmp r14, 32
	jne .L18295
	mov r14d, 32
.L182ec:
	lea rdi, [rbp - 720]
	lea rsi, [rbp - 672]
	mov rdx, r14
	vzeroupper
	call qword ptr [rip + memcmp_ptr]
	lea r14, [rip + aKdfSrv]
	test eax, eax
	jne .L1876b
	mov cl, 49
	xor edx, edx
	lea rax, [rip + a18b28cc379415f]
.L18320:
	movzx esi, byte ptr [rax + 2*rdx + 1]
	test sil, sil
	je .L18377
	xor edi, edi
	cmp cl, 58
	mov r8d, esi
	setge dil
	or r8b, 32
	lea edi, [rdi + 8*rdi]
	add r8b, -87
	add dil, cl
	lea ecx, [rsi - 48]
	cmp sil, 58
	movzx esi, r8b
	movzx ecx, cl
	cmovl esi, ecx
	movzx ecx, byte ptr [rax + 2*rdx + 2]
	shl dil, 4
	or dil, sil
	mov byte ptr [rbp + rdx - 672], dil
	inc rdx
	cmp rdx, 32
	jne .L18320
	mov edx, 32
.L18377:
	lea rdi, [rbp - 912]
	lea rsi, [rbp - 672]
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L1876b
	lea rcx, [rip + aLo1P2pChan]
	lea rdi, [rbp - 672]
	lea rsi, [rbp - 128]
	xor edx, edx
	xor r14d, r14d
	call chacha20_block
	vmovdqu ymm0, ymmword ptr [rbp - 672]
	vmovups ymm1, ymmword ptr [rbp - 640]
	mov cl, 48
	lea rax, [rip + a05761b9ce0d86a]
	vmovdqu ymmword ptr [rbp - 720], ymm0
	vmovups ymmword ptr [rbp - 912], ymm1
	mov byte ptr [rbp - 672], 0
	mov byte ptr [rbp - 671], 0
	mov byte ptr [rbp - 670], 0
	mov byte ptr [rbp - 669], 0
	mov byte ptr [rbp - 668], 0
	mov byte ptr [rbp - 667], 0
	mov byte ptr [rbp - 666], 0
	mov byte ptr [rbp - 665], 0
	mov byte ptr [rbp - 664], 0
	mov byte ptr [rbp - 663], 0
	mov byte ptr [rbp - 662], 0
	mov byte ptr [rbp - 661], 0
	mov byte ptr [rbp - 660], 0
	mov byte ptr [rbp - 659], 0
	mov byte ptr [rbp - 658], 0
	mov byte ptr [rbp - 657], 0
	mov byte ptr [rbp - 656], 0
	mov byte ptr [rbp - 655], 0
	mov byte ptr [rbp - 654], 0
	mov byte ptr [rbp - 653], 0
	mov byte ptr [rbp - 652], 0
	mov byte ptr [rbp - 651], 0
	mov byte ptr [rbp - 650], 0
	mov byte ptr [rbp - 649], 0
	mov byte ptr [rbp - 648], 0
	mov byte ptr [rbp - 647], 0
	mov byte ptr [rbp - 646], 0
	mov byte ptr [rbp - 645], 0
	mov byte ptr [rbp - 644], 0
	mov byte ptr [rbp - 643], 0
	mov byte ptr [rbp - 642], 0
	mov byte ptr [rbp - 641], 0
	mov byte ptr [rbp - 640], 0
	mov byte ptr [rbp - 639], 0
	mov byte ptr [rbp - 638], 0
	mov byte ptr [rbp - 637], 0
	mov byte ptr [rbp - 636], 0
	mov byte ptr [rbp - 635], 0
	mov byte ptr [rbp - 634], 0
	mov byte ptr [rbp - 633], 0
	mov byte ptr [rbp - 632], 0
	mov byte ptr [rbp - 631], 0
	mov byte ptr [rbp - 630], 0
	mov byte ptr [rbp - 629], 0
	mov byte ptr [rbp - 628], 0
	mov byte ptr [rbp - 627], 0
	mov byte ptr [rbp - 626], 0
	mov byte ptr [rbp - 625], 0
	mov byte ptr [rbp - 624], 0
	mov byte ptr [rbp - 623], 0
	mov byte ptr [rbp - 622], 0
	mov byte ptr [rbp - 621], 0
	mov byte ptr [rbp - 620], 0
	mov byte ptr [rbp - 619], 0
	mov byte ptr [rbp - 618], 0
	mov byte ptr [rbp - 617], 0
	mov byte ptr [rbp - 616], 0
	mov byte ptr [rbp - 615], 0
	mov byte ptr [rbp - 614], 0
	mov byte ptr [rbp - 613], 0
	mov byte ptr [rbp - 612], 0
	mov byte ptr [rbp - 611], 0
	mov byte ptr [rbp - 610], 0
	mov byte ptr [rbp - 609], 0
.L18598:
	movzx edx, byte ptr [rax + 2*r14 + 1]
	test dl, dl
	je .L185ef
	xor esi, esi
	cmp cl, 58
	mov edi, edx
	setge sil
	or dil, 32
	lea esi, [rsi + 8*rsi]
	add dil, -87
	add sil, cl
	lea ecx, [rdx - 48]
	cmp dl, 58
	movzx edx, dil
	movzx ecx, cl
	cmovl edx, ecx
	movzx ecx, byte ptr [rax + 2*r14 + 2]
	shl sil, 4
	or sil, dl
	mov byte ptr [rbp + r14 - 672], sil
	inc r14
	cmp r14, 32
	jne .L18598
	mov r14d, 32
.L185ef:
	lea rdi, [rbp - 720]
	lea rsi, [rbp - 672]
	mov rdx, r14
	vzeroupper
	call qword ptr [rip + memcmp_ptr]
	lea r14, [rip + aKdfP2p]
	test eax, eax
	jne .L1876b
	mov cl, 51
	xor edx, edx
	lea rax, [rip + a3d7cda3bf8ca27]
.L18623:
	movzx esi, byte ptr [rax + 2*rdx + 1]
	test sil, sil
	je .L1867a
	xor edi, edi
	cmp cl, 58
	mov r8d, esi
	setge dil
	or r8b, 32
	lea edi, [rdi + 8*rdi]
	add r8b, -87
	add dil, cl
	lea ecx, [rsi - 48]
	cmp sil, 58
	movzx esi, r8b
	movzx ecx, cl
	cmovl esi, ecx
	movzx ecx, byte ptr [rax + 2*rdx + 2]
	shl dil, 4
	or dil, sil
	mov byte ptr [rbp + rdx - 672], dil
	inc rdx
	cmp rdx, 32
	jne .L18623
	mov edx, 32
.L1867a:
	lea rdi, [rbp - 912]
	lea rsi, [rbp - 672]
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L1876b
	vmovdqu xmm0, xmmword ptr [rip + menu_delivery_data_b02abf]
	vmovaps xmm1, xmmword ptr [rip + menu_delivery_block_b02ab0]
	lea rdi, [rbp - 720]
	lea rsi, [rbp - 672]
	mov edx, 7
	vmovdqu xmmword ptr [rbp - 657], xmm0
	vmovaps xmmword ptr [rbp - 672], xmm1
	call seal_packet_with_counter
	lea r14, [rip + aSeal]
	cmp eax, 31
	jne .L1876b
	lea rsi, [rip + a44010200070000]
	lea rdi, [rbp - 672]
	call matches_hex_bytes
	test eax, eax
	je .L1876b
	xor byte ptr [rbp - 642], 1
	lea rdi, [rbp - 720]
	lea rsi, [rbp - 672]
	mov edx, 31
	call open_packet_with_counter
	cmp eax, -1
	je .L18722
	lea r14, [rip + aOpenTookABadTa]
	jmp .L1876b
.L18722:
	xor byte ptr [rbp - 642], 1
	lea rdi, [rbp - 720]
	lea rsi, [rbp - 672]
	mov edx, 31
	call open_packet_with_counter
	cmp eax, 7
	jne .L18764
	mov eax, 1852794220
	mov ecx, 1633970542
	xor eax, dword ptr [rbp - 664]
	xor ecx, dword ptr [rbp - 661]
	or ecx, eax
	je .L18b69
.L18764:
	lea r14, [rip + aOpen_1]
.L1876b:
	movabs rax, 158913789953
	lea rdi, [rbp - 848]
	lea rdx, [rbp - 672]
	lea rcx, [rbp - 80]
	mov esi, 2
	xor r8d, r8d
	xor r9d, r9d
	mov qword ptr [rbp - 80], 32
	mov qword ptr [rbp - 848], rax
	call qword ptr [rip + sysctl_ptr]
	test eax, eax
	lea rdi, [rip + online_status_publish_at]
	mov edx, 576
	sete bl
	cmp qword ptr [rbp - 80], 32
	sete r15b
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	vmovdqu ymm1, ymmword ptr [rip + online_account_key]
	mov rax, qword ptr [rbp - 48]
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rip + online_server_socket], 4294967295
	mov word ptr [rip + online_ping_ms], 65535
	vmovdqu ymmword ptr [rip + online_status_block_a], ymm0
	vmovdqu ymmword ptr [rip + online_status_block_b], ymm0
	vmovdqu ymmword ptr [rip + online_status_block_c], ymm0
	vmovdqu ymmword ptr [rip + online_status_block_d], ymm0
	vmovdqu ymmword ptr [rip + online_status_block_e], ymm0
	vmovdqu ymmword ptr [rip + online_status_block_f], ymm0
	vmovdqu ymmword ptr [rip + online_status_block_g], ymm0
	vmovdqu ymmword ptr [rip + online_status_block_h], ymm0
	vmovdqu ymmword ptr [rip + online_status_block_i], ymm0
	vmovdqu ymmword ptr [rip + online_status_block_j], ymm0
	vmovdqu ymmword ptr [rip + online_status_block_k], ymm0
	vmovdqu ymmword ptr [rip + online_status_block_l], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_36c1480], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_36c14a0], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_36c14c0], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_36c14e0], ymm0
	vpcmpeqd ymm0, ymm0, ymm0
	vmovdqu ymmword ptr [rip + published_online_status], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_36c1768], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_36c1788], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_36c17a8], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_36c17c8], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_36c17e8], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_36c1808], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_36c1828], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_36c1848], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_36c1868], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_36c1888], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_36c18a8], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_36c18c8], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_36c18e8], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_36c1908], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_36c1928], ymm0
	add rax, 64800
	mov qword ptr [rip + online_box_address], rax
	vptest ymm1, ymm1
	jne .L18914
	vmovdqu ymm0, ymmword ptr [rip + menu_delivery_block_aed7c0]
	vmovdqu ymmword ptr [rip + online_account_key], ymm0
.L18914:
	vmovdqu ymm0, ymmword ptr [rip + online_account_key]
	xor eax, eax
	vptest ymm0, ymm0
	sete al
	mov dword ptr [rip + is_online_key_missing], eax
	test r14, r14
	je .L1893d
	lea rdi, [rip + aVi2getherSelfT]
	mov rsi, r14
	jmp .L18959
.L1893d:
	and bl, r15b
	lea rsi, [rip + aFailedNoSessio]
	lea rax, [rip + aOk]
	lea rdi, [rip + aVi2getherSelfT_0]
	cmovne rsi, rax
.L18959:
	xor eax, eax
	vzeroupper
	call log_printf
	cmp dword ptr [rip + is_online_key_missing], 0
	je .L1897a
	lea rdi, [rip + aVi2getherNoSer]
	xor eax, eax
	call log_printf
.L1897a:
	mov rcx, qword ptr [rip + online_box_address]
	xor eax, eax
	test r14, r14
	mov dword ptr [rip + online_status_block_a], 827084367
	mov word ptr [rip + menu_delivery_data_36c1304], 3
	mov byte ptr [rip + data_36c1337], 3
	setne al
	shl eax, 4
	mov word ptr [rip + data_36c1306], ax
	mov word ptr [rip + data_36c1322], 65535
	lea rax, [rcx + 4]
	lea rdx, [rcx + 384]
	dec rcx
	cmp rcx, rax
	setb cl
	cmp rdx, rax
	setae dl
	test dl, cl
	jne .L18a0b
	mov ecx, dword ptr [rip + online_box_write_count]
	lea edx, [rcx + 1]
	mov dword ptr [rip + online_box_write_count], edx
	test ecx, ecx
	jne .L18aea
	lea rdi, [rip + aVi2getherWrite]
	mov esi, 3
	mov rdx, rax
	mov ecx, 380
.L189ff:
	xor eax, eax
	call log_printf
	jmp .L18aea
.L18a0b:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L18a37
	lea rsi, [rip + menu_delivery_data_36c1304]
	mov rdi, rax
	mov edx, 380
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	jne .L18aea
	jmp .L18a59
.L18a37:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + menu_delivery_data_36c1304]
	mov rsi, rax
	mov ecx, 380
	call write_game_memory
	test eax, eax
	jne .L18aea
.L18a59:
	mov rax, qword ptr [rip + online_box_address]
	lea rcx, [rax + 4]
	lea rsi, [rax + 384]
	cmp rcx, 5
	setae dl
	cmp rcx, rsi
	setbe cl
	test dl, cl
	jne .L18aa8
	mov ecx, dword ptr [rip + online_box_write_count]
	lea edx, [rcx + 1]
	mov dword ptr [rip + online_box_write_count], edx
	test ecx, ecx
	jne .L18aea
	lea rdi, [rip + aVi2getherWrite]
	mov esi, 3
	mov rdx, rax
	mov ecx, 4
	jmp .L189ff
.L18aa8:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L18acc
	lea rsi, [rip + online_status_block_a]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L18ae6
.L18acc:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + online_status_block_a]
	mov rsi, rax
	mov ecx, 4
	call write_game_memory
.L18ae6:
	test eax, eax
	je .L18b2b
.L18aea:
	lea rdi, [rip + aVi2getherBoxNo]
	xor eax, eax
	call log_printf
	mov qword ptr [rip + online_box_address], 0
.L18b03:
	xor eax, eax
	mov dword ptr [rip + data_36c1338], 2036427856
	mov dword ptr [rip + menu_delivery_data_36c133b], 7497081
.L18b19:
	add rsp, 1208
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L18b2b:
	xor ebx, ebx
	test r14, r14
	lea rdi, [rip + published_online_status]
	lea rsi, [rip + online_status_block_a]
	mov edx, 384
	sete bl
	call qword ptr [rip + memcpy_ptr]
	mov dword ptr [rip + is_online_enabled], ebx
	lea rdi, [rip + aVi2getherBox0x]
	xor eax, eax
	mov rsi, qword ptr [rip + online_box_address]
	call log_printf
	jmp .L18b03
.L18b69:
	lea rbx, [rbp - 80]
	lea rsi, [rip + aA546e36bf0527c]
	mov rdi, rbx
	call decode_hex_bytes
	lea r14, [rbp - 784]
	lea rsi, [rip + aE6db6867583030]
	mov rdi, r14
	call decode_hex_bytes
	lea rdi, [rbp - 128]
	mov rsi, rbx
	mov rdx, r14
	call x25519_scalar_multiply
	lea r14, [rip + aX2551952]
	test eax, eax
	jne .L1876b
	lea rsi, [rip + aC3da55379de9c6]
	lea rdi, [rbp - 128]
	call matches_hex_bytes
	test eax, eax
	je .L1876b
	lea rbx, [rbp - 128]
	lea rdx, [rbp - 80]
	vpxor xmm0, xmm0, xmm0
	mov rdi, rbx
	mov rsi, rdx
	vmovdqu ymmword ptr [rbp - 80], ymm0
	mov byte ptr [rbp - 80], 9
	vzeroupper
	call x25519_scalar_multiply
	vmovdqu ymm0, ymmword ptr [rbp - 80]
	vmovups ymm1, ymmword ptr [rbp - 128]
	lea rsi, [rip + a422c8e7a6227d7]
	mov rdi, rbx
	vmovdqu ymmword ptr [rbp - 784], ymm0
	vmovups ymmword ptr [rbp - 80], ymm1
	vzeroupper
	call matches_hex_bytes
	test eax, eax
	je .L18c92
	mov r12d, 999
	lea r14, [rbp - 80]
	lea r15, [rbp - 784]
.L18c29:
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r15
	vzeroupper
	call x25519_scalar_multiply
	vmovdqu ymm0, ymmword ptr [rbp - 80]
	vmovups ymm1, ymmword ptr [rbp - 128]
	dec r12d
	vmovdqu ymmword ptr [rbp - 784], ymm0
	vmovups ymmword ptr [rbp - 80], ymm1
	jne .L18c29
	lea rsi, [rip + a684cf59ba83309]
	lea rdi, [rbp - 80]
	vzeroupper
	call matches_hex_bytes
	test eax, eax
	je .L18c9e
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 80]
	lea rdx, [rbp - 1104]
	call x25519_scalar_multiply
	cmp eax, -1
	je .L18caa
	lea r14, [rip + aX25519ZeroPoin]
	jmp .L1876b
.L18c92:
	lea r14, [rip + aX25519Iterated]
	jmp .L1876b
.L18c9e:
	lea r14, [rip + aX25519Iterated_0]
	jmp .L1876b
.L18caa:
	vmovdqa ymm0, ymmword ptr [rip + block_aed120]
	lea rbx, [rbp - 684]
	lea rsi, [rip + a00000009000000]
	mov rdi, rbx
	vmovdqu ymmword ptr [rbp - 752], ymm0
	vzeroupper
	call decode_hex_bytes
	lea r14, [rbp - 848]
	lea rsi, [rbp - 752]
	mov edx, 1
	mov rcx, rbx
	mov rdi, r14
	call chacha20_block
	lea rsi, [rip + a10f1e7e4d13b59]
	mov rdi, r14
	call matches_hex_bytes
	test eax, eax
	je .L18e6b
	vmovdqa ymm0, ymmword ptr [rip + block_aecb40]
	lea rsi, [rip + a00000000000102]
	mov rdi, rbx
	vmovdqu ymmword ptr [rbp - 752], ymm0
	vzeroupper
	call decode_hex_bytes
	lea rsi, [rbp - 752]
	mov rdi, r14
	xor edx, edx
	mov rcx, rbx
	call chacha20_block
	lea rsi, [rip + a8ad5a08b905f81]
	mov rdi, r14
	call matches_hex_bytes
	test eax, eax
	je .L18e77
	vmovdqu ymm0, ymmword ptr [rip + menu_delivery_data_a94425]
	vmovups ymm1, ymmword ptr [rip + menu_delivery_block_a94413]
	vmovups ymm2, ymmword ptr [rip + menu_delivery_block_a943f3]
	lea rsi, [rip + a07000000404142]
	mov rdi, rbx
	vmovdqu ymmword ptr [rbp - 590], ymm0
	vmovups ymmword ptr [rbp - 608], ymm1
	vmovups ymm1, ymmword ptr [rip + menu_delivery_block_a943d3]
	vmovups ymmword ptr [rbp - 640], ymm2
	vmovups ymmword ptr [rbp - 672], ymm1
	vzeroupper
	call decode_hex_bytes
	lea r14, [rbp - 860]
	lea rsi, [rip + a50515253c0c1c2]
	mov rdi, r14
	call decode_hex_bytes
	lea r15, [rbp - 672]
	lea rax, [rbp - 880]
	lea rdi, [rbp - 752]
	mov rsi, rbx
	mov rdx, r14
	mov ecx, 12
	mov r9d, 114
	mov r8, r15
	mov qword ptr [rsp], rax
	call chacha20_poly1305_encrypt
	lea rsi, [rip + aD31a8d34648e60]
	mov rdi, r15
	call matches_hex_bytes
	lea r14, [rip + aAead282]
	test eax, eax
	je .L1876b
	lea rbx, [rbp - 880]
	lea rsi, [rip + a1ae10b594f09e2]
	mov rdi, rbx
	call matches_hex_bytes
	test eax, eax
	je .L1876b
	lea rdi, [rbp - 752]
	lea rsi, [rbp - 684]
	lea rdx, [rbp - 860]
	lea r8, [rbp - 672]
	mov ecx, 12
	mov r9d, 114
	mov qword ptr [rsp], rbx
	call chacha20_poly1305_decrypt
	test eax, eax
	je .L18e83
	lea r14, [rip + aAeadOpen]
	jmp .L1876b
.L18e6b:
	lea r14, [rip + aChacha20232]
	jmp .L1876b
.L18e77:
	lea r14, [rip + aChacha20262]
	jmp .L1876b
.L18e83:
	lea rsi, [rip + aLadiesAndGentl]
	lea rdi, [rbp - 672]
	mov edx, 20
	call qword ptr [rip + memcmp_ptr]
	xor r14d, r14d
	test eax, eax
	lea rcx, [rip + aAeadOpen]
	cmovne r14, rcx
	jmp .L1876b
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size set_up_menu_data_boxes, . - set_up_menu_data_boxes
.endif

// Unsure: reads a display value from the game and writes it to the menu's control page.
.ifndef FROM_C_publish_display_mode
	.section .text.publish_display_mode,"ax",@progbits
	.globl publish_display_mode
	.type publish_display_mode,@function
publish_display_mode:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rsi, qword ptr [rip + game_display_settings_address]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 4]
	mov ecx, 4
	mov dword ptr [rbp - 4], 0
	add rsi, 24
	call read_game_memory
	test eax, eax
	jne .L19e90
	cmp dword ptr [rbp - 4], 2
	ja .L19e90
	cmp dword ptr [rip + output_120hz_state], 0
	jne .L19e97
	mov esi, 247230464
	add rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 16]
	mov ecx, 8
	mov qword ptr [rbp - 16], 0
	call read_game_memory
	cmp qword ptr [rbp - 16], 0
	je .L19e97
.L19e90:
	mov dword ptr [rbp - 4], 0
.L19e97:
	mov edi, dword ptr [rip + pid]
	movabs rsi, 627065227344
	lea rdx, [rbp - 4]
	mov ecx, 4
	call write_game_memory
	add rsp, 16
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size publish_display_mode, . - publish_display_mode
.endif

// Detects a saved player model swap in the game and tells the menu about it.
.ifndef FROM_C_publish_model_swap_state
	.section .text.publish_model_swap_state,"ax",@progbits
	.globl publish_model_swap_state
	.type publish_model_swap_state,@function
publish_model_swap_state:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov esi, 22266508
	add rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 28]
	mov ecx, 5
	mov byte ptr [rbp - 24], 0
	mov dword ptr [rbp - 28], 0
	mov qword ptr [rbp - 40], 0
	mov dword ptr [rbp - 20], 0
	call read_game_memory
	xor ebx, ebx
	test eax, eax
	jne .L1a0fb
	cmp byte ptr [rbp - 28], -23
	jne .L1a0fb
	cmp dword ptr [rbp - 27], 132306031
	jne .L1a0fb
	mov esi, 154572567
	add rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 40]
	mov ecx, 8
	mov dword ptr [rbp - 20], 3
	call read_game_memory
	mov ebx, 3
	test eax, eax
	jne .L1a0fb
	mov rax, qword ptr [rbp - 40]
	movabs rcx, 7135739337485875258
	xor edx, edx
	mov ebx, 1
	cmp rax, rcx
	movabs rcx, -7690446129421322440
	sete dl
	xor edx, 3
	cmp rax, rcx
	cmovne ebx, edx
	mov dword ptr [rbp - 20], ebx
.L1a0fb:
	mov eax, dword ptr [rip + vipatch_failed_mask]
	andn r14d, eax, dword ptr [rip + vipatch_applied_mask]
	and r14d, 1536
	test ebx, ebx
	je .L1a15b
	test r14d, r14d
	lea rax, [rip + aViPatch]
	lea rsi, [rip + aLeonidaSSavedV]
	lea rcx, [rip + aAModel]
	lea rdx, [rip + aMandy]
	lea rdi, [rip + aSModelSwapInTh]
	cmove rsi, rax
	cmp ebx, 2
	lea rax, [rip + aVicky]
	cmove rcx, rax
	cmp ebx, 1
	cmovne rdx, rcx
	xor eax, eax
	call log_printf
.L1a15b:
	mov edi, dword ptr [rip + pid]
	xor eax, eax
	test r14d, r14d
	movabs rsi, 627065227336
	lea rdx, [rbp - 20]
	mov ecx, 4
	cmove eax, ebx
	mov dword ptr [rip + int_36ca1c0], eax
	call write_game_memory
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size publish_model_swap_state, . - publish_model_swap_state
.endif

// Applies compact relative relocations of the menu image by adding the load base.
.ifndef FROM_C_apply_packed_relocations_81d30
	.section .text.apply_packed_relocations_81d30,"ax",@progbits
	.globl apply_packed_relocations_81d30
	.type apply_packed_relocations_81d30,@function
apply_packed_relocations_81d30:
	cmp rsi, 8
	jb .L81dc5
	push rbx
	mov r11d, 8
	xor eax, eax
	xor r9d, r9d
	jmp .L81d60
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L81d50:
	add r9, 504
.L81d57:
	lea r11, [rax + 8]
	cmp r11, rsi
	ja .L81dc4
.L81d60:
	mov r10, qword ptr [rdi + rax]
	mov rax, r11
	test r10b, 1
	jne .L81d90
	lea r9, [r10 + 8]
	cmp r9, rcx
	ja .L81dc4
	test rdx, rdx
	je .L81d57
	add qword ptr [rdx + r10], r8
	jmp .L81d57
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L81d90:
	lea r11, [r9 + 8]
	mov ebx, 1
	jmp .L81dad
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L81da0:
	inc rbx
	add r11, 8
	cmp rbx, 64
	je .L81d50
.L81dad:
	bt r10, rbx
	jae .L81da0
	cmp r11, rcx
	ja .L81dc4
	test rdx, rdx
	je .L81da0
	add qword ptr [rdx + r11 - 8], r8
	jmp .L81da0
.L81dc4:
	pop rbx
.L81dc5:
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
	.size apply_packed_relocations_81d30, . - apply_packed_relocations_81d30
.endif

// Checks that the console has enough free system memory for the menu.
.ifndef FROM_C_check_free_system_memory_81e90
	.section .text.check_free_system_memory_81e90,"ax",@progbits
	.globl check_free_system_memory_81e90
	.type check_free_system_memory_81e90,@function
check_free_system_memory_81e90:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	mov qword ptr [rbp - 24], 0
	mov qword ptr [rbp - 32], 8
	call qword ptr [rip + getpid_ptr]
	mov esi, eax
	mov edi, 610
	xor eax, eax
	.byte 0x67,0xe8,0x9d,0x16,0xff,0xff
	lea rdi, [rip + aVmBudgetsMlock]
	lea rsi, [rbp - 24]
	lea rdx, [rbp - 32]
	xor ecx, ecx
	xor r8d, r8d
	mov r14d, eax
	call qword ptr [rip + sysctlbyname_ptr]
	test eax, eax
	je .L81ef0
	mov qword ptr [rbp - 24], 0
	xor esi, esi
	jmp .L81f36
.L81ef0:
	mov rsi, qword ptr [rbp - 24]
	cmp r14d, 2
	sete al
	test rsi, rsi
	setne cl
	test al, cl
	je .L81f36
	mov rcx, rbx
	mov rax, rsi
	shr rbx, 10
	lea rdi, [rip + aSystemMemoryUM]
	or rcx, 67108864
	shr rax, 20
	cmp rsi, rcx
	jb .L81f66
	lea r8, [rip + byte_a816a4]
	mov esi, eax
	mov edx, 2
	jmp .L81f4f
.L81f36:
	shr rsi, 20
	shr rbx, 10
	lea rdi, [rip + aSystemMemoryUM]
	lea r8, [rip + byte_a816a4]
	mov edx, r14d
.L81f4f:
	mov ecx, ebx
	xor eax, eax
	call log_printf_7eef0
	mov eax, 1
.L81f5d:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.L81f66:
	mov esi, eax
	lea r8, [rip + aNotUsed]
	mov edx, 2
	mov ecx, ebx
	xor eax, eax
	call log_printf_7eef0
	xor eax, eax
	mov dword ptr [rip + menu_install_stage_v1003], 2
	jmp .L81f5d
	int3
	int3
	int3
	int3
	int3
	.size check_free_system_memory_81e90, . - check_free_system_memory_81e90
.endif

// Makes the game itself allocate a block of system memory for the menu.
.ifndef FROM_C_allocate_game_system_memory_82810
	.section .text.allocate_game_system_memory_82810,"ax",@progbits
	.globl allocate_game_system_memory_82810
	.type allocate_game_system_memory_82810,@function
allocate_game_system_memory_82810:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 224
	mov rax, qword ptr [rip + one_shot_call_slot_v1003]
	vmovups ymm0, ymmword ptr [rip + menu_delivery_block_b46a50]
	mov rbx, rcx
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 40], 0
	mov byte ptr [rbp - 224], 0
	lea rcx, [rax + 80]
	add rax, 88
	cmp qword ptr [rip + one_shot_call_memory_v1003], 0
	mov qword ptr [rbp - 112], rcx
	mov qword ptr [rbp - 104], rbx
	mov qword ptr [rbp - 96], 3
	mov qword ptr [rbp - 88], 0
	mov qword ptr [rbp - 80], rax
	mov qword ptr [rbp - 72], 0
	vmovups ymmword ptr [rbp - 256], ymm0
	je .L82a44
	mov r14, rdi
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov r12, rsi
	mov r15, rdx
	mov rsi, rdx
	lea rcx, [rbp - 208]
	xor edx, edx
	mov dword ptr [rip + menu_install_stage_v1003], 6
	vzeroupper
	call find_game_memory_map_80930
	test eax, eax
	jle .L8294a
	movabs rax, 5575848217648522572
	mov ecx, dword ptr [rbp - 200]
	xor rax, qword ptr [rbp - 208]
	xor rcx, 7695973
	or rcx, rax
	jne .L8294a
	lea rdi, [rip + aSystemMemory0x]
	mov rsi, r15
	xor eax, eax
	call log_printf_7eef0
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 160]
	lea rdx, [rbp - 56]
	mov rdi, r12
	mov qword ptr [rbp - 160], r15
	mov qword ptr [rbp - 152], rbx
	mov qword ptr [rbp - 56], 0
	vmovups ymmword ptr [rbp - 144], ymm0
	vzeroupper
	call run_one_shot_call_94300
	test eax, eax
	jne .L82939
	cmp qword ptr [rbp - 56], 0
	je .L8294a
.L82939:
	lea rdi, [rip + aSystemMemory0x_0]
	mov rsi, r15
	xor eax, eax
	call log_printf_7eef0
.L8294a:
	mov rsi, qword ptr [rip + one_shot_call_slot_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 160]
	mov ecx, 8
	mov qword ptr [rbp - 160], r15
	add rsi, 80
	call write_game_memory_83b50
	test eax, eax
	jne .L82a44
	mov rsi, qword ptr [rip + one_shot_call_slot_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 256]
	mov ecx, 16
	add rsi, 88
	call write_game_memory_83b50
	test eax, eax
	jne .L82a44
	lea rsi, [rbp - 112]
	lea rdx, [rbp - 48]
	mov rdi, r14
	call run_one_shot_call_94300
	test eax, eax
	jne .L82a44
	mov edx, dword ptr [rbp - 48]
	test rdx, rdx
	jne .L82a29
	mov rsi, qword ptr [rip + one_shot_call_slot_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 40]
	mov ecx, 8
	add rsi, 80
	call read_game_memory_81670
	test eax, eax
	jne .L82a25
	mov rdx, qword ptr [rbp - 40]
	cmp rdx, 16384
	jb .L82a25
	movabs rax, -1099511611393
	and rax, rdx
	jne .L82a25
	lea rdi, [rip + aSystemMemory0x_1]
	mov rsi, rbx
	xor eax, eax
	mov dword ptr [rip + menu_install_stage_v1003], 0
	call log_printf_7eef0
	mov rax, qword ptr [rbp - 40]
	jmp .L82a46
.L82a25:
	mov rdx, qword ptr [rbp - 48]
.L82a29:
	lea rdi, [rip + aSystemMemory0x_2]
	mov rsi, rbx
	xor eax, eax
	mov dword ptr [rip + menu_install_stage_v1003], 5
	call log_printf_7eef0
.L82a44:
	xor eax, eax
.L82a46:
	add rsp, 224
	pop rbx
	pop r12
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
	.size allocate_game_system_memory_82810, . - allocate_game_system_memory_82810
.endif

// Makes the game give back the allocated system memory block.
.ifndef FROM_C_release_game_system_memory_82a60
	.section .text.release_game_system_memory_82a60,"ax",@progbits
	.globl release_game_system_memory_82a60
	.type release_game_system_memory_82a60,@function
release_game_system_memory_82a60:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 64], rsi
	mov qword ptr [rbp - 56], rdx
	mov qword ptr [rbp - 16], 0
	vmovups ymmword ptr [rbp - 48], ymm0
	test rsi, rsi
	je .L82ab6
	mov rbx, rsi
	lea rsi, [rbp - 64]
	lea rdx, [rbp - 16]
	vzeroupper
	call run_one_shot_call_94300
	test eax, eax
	jne .L82aa5
	cmp qword ptr [rbp - 16], 0
	je .L82ab6
.L82aa5:
	lea rdi, [rip + aSystemMemory0x_0]
	mov rsi, rbx
	xor eax, eax
	call log_printf_7eef0
.L82ab6:
	add rsp, 56
	pop rbx
	pop rbp
	vzeroupper
	ret
	.size release_game_system_memory_82a60, . - release_game_system_memory_82a60
.endif

// Restores all hooked slots and frees memory given to the game after a failure.
.ifndef FROM_C_roll_back_game_changes_82ce0
	.section .text.roll_back_game_changes_82ce0,"ax",@progbits
	.globl roll_back_game_changes_82ce0
	.type roll_back_game_changes_82ce0,@function
roll_back_game_changes_82ce0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	cmp byte ptr [rip + is_ps5debug_broken_v1003], 1
	jne .L82d1d
	call connect_ps5debug_7f570
	test eax, eax
	je .L82d1d
	lea rdi, [rip + aRollbackPs5deb]
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp log_line_7ede0
.L82d1d:
	call remove_one_shot_call_82ac0
	movsxd rax, dword ptr [rip + installed_hook_count_v1003]
	test rax, rax
	jle .L82da9
	lea r13, [rax + 1]
	shl rax, 4
	lea rcx, [rip + hook_slot_backups_v1003]
	lea r14, [rip + aRollbackSlot0x]
	lea rbx, [rax + rcx - 8]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L82d50:
	mov r15, qword ptr [rbx - 8]
	mov r12, qword ptr [rbx]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 96]
	mov ecx, 8
	mov rsi, r15
	mov qword ptr [rbp - 96], r12
	call write_game_memory_83b50
	test eax, eax
	lea rcx, [rip + aFailed]
	lea rax, [rip + aOk]
	mov rdi, r14
	mov rsi, r15
	mov rdx, r12
	cmove rcx, rax
	xor eax, eax
	call log_printf_7eef0
	dec r13
	add rbx, -16
	cmp r13, 1
	ja .L82d50
	mov eax, dword ptr [rip + installed_hook_count_v1003]
.L82da9:
	test eax, eax
	je .L82db8
	mov edi, 100000
	call qword ptr [rip + usleep_ptr]
.L82db8:
	cmp qword ptr [rip + is_game_modified_v1003], 0
	movabs rbx, 627065225216
	mov dword ptr [rip + installed_hook_count_v1003], 0
	mov dword ptr [rbp - 96], 0
	je .L82e1a
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [rbx + 2096]
	lea rdx, [rbp - 96]
	mov ecx, 4
	call read_game_memory_81670
	test eax, eax
	jne .L82e1a
	cmp dword ptr [rbp - 96], 0
	je .L82e1a
	lea rdi, [rip + aDataLeonidaCon_2]
	call qword ptr [rip + remove_ptr]
	mov qword ptr [rip + is_game_modified_v1003], 0
.L82e1a:
	cmp byte ptr [rip + byte_4460ea8], 1
	jne .L82e3d
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + menu_delivery_data_b46b00]
	mov rsi, rbx
	mov ecx, 2096
	call write_game_memory_83b50
.L82e3d:
	cmp qword ptr [rip + rollback_pending_value_v1003], 0
	je .L82e68
	mov rdi, qword ptr [rip + long_4460df8]
	call prepare_one_shot_call_82040
	test eax, eax
	je .L82ec6
	lea rdi, [rip + aOurMemoryStays]
	call log_line_7ede0
	jmp .L82feb
.L82e68:
	mov rsi, qword ptr [rip + menu_image_address_v1003]
	test rsi, rsi
	je .L82e85
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov edx, dword ptr [rip + rollback_memory_size_v1003]
	call free_game_memory_83340
.L82e85:
	mov rsi, qword ptr [rip + menu_control_memory_v1003]
	test rsi, rsi
	je .L82ea1
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov edx, 16384
	call free_game_memory_83340
.L82ea1:
	mov rsi, qword ptr [rip + menu_code_memory_v1003]
	test rsi, rsi
	je .L82feb
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov edx, 65536
	call free_game_memory_83340
	jmp .L82feb
.L82ec6:
	mov rbx, qword ptr [rip + menu_image_address_v1003]
	mov rdi, qword ptr [rip + rollback_pending_value_v1003]
	mov eax, dword ptr [rip + rollback_memory_size_v1003]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 96], rbx
	mov qword ptr [rbp - 88], rax
	vmovups ymmword ptr [rbp - 80], ymm0
	test rbx, rbx
	je .L82f2f
	lea rsi, [rbp - 96]
	lea rdx, [rbp - 48]
	vzeroupper
	call run_one_shot_call_94300
	vxorps xmm0, xmm0, xmm0
	test eax, eax
	jne .L82f17
	cmp qword ptr [rbp - 48], 0
	je .L82f2f
.L82f17:
	lea rdi, [rip + aSystemMemory0x_0]
	mov rsi, rbx
	xor eax, eax
	vzeroupper
	call log_printf_7eef0
	vxorps xmm0, xmm0, xmm0
.L82f2f:
	mov rbx, qword ptr [rip + menu_code_memory_v1003]
	mov rdi, qword ptr [rip + rollback_pending_value_v1003]
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 96], rbx
	mov qword ptr [rbp - 88], 65536
	vmovups ymmword ptr [rbp - 80], ymm0
	test rbx, rbx
	je .L82f87
	lea rsi, [rbp - 96]
	lea rdx, [rbp - 48]
	vzeroupper
	call run_one_shot_call_94300
	test eax, eax
	jne .L82f76
	cmp qword ptr [rbp - 48], 0
	je .L82f87
.L82f76:
	lea rdi, [rip + aSystemMemory0x_0]
	mov rsi, rbx
	xor eax, eax
	call log_printf_7eef0
.L82f87:
	mov rbx, qword ptr [rip + menu_control_memory_v1003]
	mov rdi, qword ptr [rip + rollback_pending_value_v1003]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 96], rbx
	mov qword ptr [rbp - 88], 16384
	vmovups ymmword ptr [rbp - 80], ymm0
	test rbx, rbx
	je .L82fe3
	lea rsi, [rbp - 96]
	lea rdx, [rbp - 48]
	vzeroupper
	call run_one_shot_call_94300
	test eax, eax
	jne .L82fd2
	cmp qword ptr [rbp - 48], 0
	je .L82fe3
.L82fd2:
	lea rdi, [rip + aSystemMemory0x_0]
	mov rsi, rbx
	xor eax, eax
	call log_printf_7eef0
.L82fe3:
	vzeroupper
	call remove_one_shot_call_82ac0
.L82feb:
	mov qword ptr [rip + rollback_pending_value_v1003], 0
	mov qword ptr [rip + menu_code_memory_v1003], 0
	mov qword ptr [rip + menu_control_memory_v1003], 0
	mov qword ptr [rip + menu_image_address_v1003], 0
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
	int3
	int3
	int3
	.size roll_back_game_changes_82ce0, . - roll_back_game_changes_82ce0
.endif

// Steps through the menu image and returns the next read only section.
.ifndef FROM_C_next_readonly_menu_section_83440
	.section .text.next_readonly_menu_section_83440,"ax",@progbits
	.globl next_readonly_menu_section_83440
	.type next_readonly_menu_section_83440,@function
next_readonly_menu_section_83440:
	mov r8d, dword ptr [rdi]
	xor eax, eax
	test r8d, r8d
	js .L834fc
	push rbp
	push r15
	push r14
	push r12
	push rbx
	lea r10, [rip + data_e1bac0]
	movzx r9d, word ptr [r10 + 60]
	cmp r8d, r9d
	jae .L834f4
	mov r11, r8
	shl r11, 6
	add r11, qword ptr [r10 + 40]
	lea r10, [r10 + r11 + 32]
	lea r11, [rip + data_10ea3c8]
	sub r11, qword ptr [rip + pointer_a72bc0]
	jmp .L83499
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L83490:
	add r10, 64
	cmp r8d, r9d
	jae .L834f4
.L83499:
	inc r8d
	mov dword ptr [rdi], r8d
	mov ebx, dword ptr [r10 - 24]
	and ebx, 3
	cmp ebx, 2
	jne .L83490
	cmp dword ptr [r10 - 28], 8
	mov rbx, qword ptr [r10]
	mov r14, qword ptr [r10 - 8]
	mov r12, r11
	sete bpl
	test rbx, rbx
	sete r15b
	or r15b, bpl
	sub r12, r14
	setb bpl
	or bpl, r15b
	cmp rbx, r12
	seta r15b
	or r15b, bpl
	test r15b, 1
	jne .L83490
	mov qword ptr [rsi], r14
	mov rax, qword ptr [r10 - 16]
	mov qword ptr [rdx], rax
	mov eax, 1
	mov qword ptr [rcx], rbx
.L834f4:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.L834fc:
	ret
	int3
	int3
	int3
	.size next_readonly_menu_section_83440, . - next_readonly_menu_section_83440
.endif

// Finds the .text section of the carried menu image.
.ifndef FROM_C_find_menu_text_section_83500
	.section .text.find_menu_text_section_83500,"ax",@progbits
	.globl find_menu_text_section_83500
	.type find_menu_text_section_83500,@function
find_menu_text_section_83500:
	push rbp
	push r15
	push r14
	push r12
	push rbx
	lea r11, [rip + data_e1bac0]
	xor eax, eax
	movzx r9d, word ptr [r11 + 62]
	movzx r10d, word ptr [r11 + 60]
	cmp r9w, r10w
	jae .L835f8
	mov rcx, qword ptr [r11 + 40]
	shl r9d, 6
	lea r8, [r11 + rcx]
	mov rbx, qword ptr [r9 + r8 + 24]
	mov r14, qword ptr [r9 + r8 + 32]
	lea r9, [rip + data_10ea3c8]
	sub r9, r11
	mov r15, r9
	sub r15, rbx
	setb bpl
	cmp r14, r15
	seta r15b
	or r15b, bpl
	jne .L835f8
	add rbx, r11
	lea rax, [rcx + r11 + 32]
	shl r10d, 6
	xor r11d, r11d
	mov ebp, 2019914798
	jmp .L83589
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L83580:
	add r11, 64
	cmp r10, r11
	je .L835f6
.L83589:
	mov r15d, dword ptr [rax + r11 - 32]
	mov r12, r14
	sub r12, r15
	jbe .L83580
	cmp r12, 6
	jb .L83580
	mov r12d, dword ptr [rbx + r15]
	movzx r15d, word ptr [rbx + r15 + 4]
	xor r12d, ebp
	xor r15d, 116
	or r15d, r12d
	jne .L83580
	mov r10, qword ptr [r11 + r8 + 24]
	sub r9, r10
	setb bl
	xor eax, eax
	cmp dword ptr [r11 + r8 + 4], 1
	jne .L835f8
	mov r8, qword ptr [r11 + r8 + 32]
	test r8, r8
	je .L835f8
	test bl, bl
	jne .L835f8
	cmp r8, r9
	ja .L835f8
	add rcx, qword ptr [rip + pointer_a72bc0]
	mov qword ptr [rdi], r10
	mov rax, qword ptr [r11 + rcx + 16]
	mov qword ptr [rsi], rax
	mov qword ptr [rdx], r8
	mov eax, 1
	jmp .L835f8
.L835f6:
	xor eax, eax
.L835f8:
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
	int3
	.size find_menu_text_section_83500, . - find_menu_text_section_83500
.endif

// Adjusts listed 32 bit offsets in the menu code by a slide value.
.ifndef FROM_C_rebase_menu_code_offsets_83610
	.section .text.rebase_menu_code_offsets_83610,"ax",@progbits
	.globl rebase_menu_code_offsets_83610
	.type rebase_menu_code_offsets_83610,@function
rebase_menu_code_offsets_83610:
	test rdx, rdx
	je .L8368d
	push rbp
	push rbx
	mov rax, rdx
	xor ecx, ecx
	lea r8, [rip + menu_delivery_data_b47330]
	xor r9d, r9d
	neg rax
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L83630:
	xor r11d, r11d
	xor r10d, r10d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L83640:
	movzx ebx, byte ptr [rcx + r8]
	inc rcx
	mov ebp, ebx
	and ebx, 127
	shlx rbx, rbx, r11
	add r11, 7
	or r10, rbx
	test bpl, bpl
	js .L83640
	mov r11, r10
	shr r11
	lea rbx, [r11 + r9 + 4]
	cmp rbx, rsi
	ja .L83690
	add r9, r11
	test r10b, 1
	mov r11d, eax
	cmove r11d, edx
	add dword ptr [rdi + r9], r11d
	cmp rcx, 4841
	jb .L83630
	xor eax, eax
	jmp .L83695
.L8368d:
	xor eax, eax
	ret
.L83690:
	mov eax, 4294967295
.L83695:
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
	.size rebase_menu_code_offsets_83610, . - rebase_menu_code_offsets_83610
.endif

// Writes built in data files and prepares the mailboxes the menu uses to talk to the loader.
.ifndef FROM_C_set_up_menu_data_boxes_83f50
	.section .text.set_up_menu_data_boxes_83f50,"ax",@progbits
	.globl set_up_menu_data_boxes_83f50
	.type set_up_menu_data_boxes_83f50,@function
set_up_menu_data_boxes_83f50:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1208
	vpxor xmm0, xmm0, xmm0
	xor r13d, r13d
	mov qword ptr [rbp - 48], rdi
	mov qword ptr [rbp - 976], 0
	vmovdqu ymmword ptr [rbp - 1008], ymm0
	mov dword ptr [rbp - 1008], 827212104
	jmp .L83ff3
	.byte 0x66,0x90
.L83f90:
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
	mov r13, qword ptr [rbp - 136]
	lea rbx, [rbp - 672]
.L83fa7:
	mov rsi, qword ptr [rbp - 144]
	mov rdi, rbx
	mov edx, r15d
	call write_file_atomically_93410
	test eax, eax
	lea rcx, [rip + aFailedErrno]
	lea rdx, [rip + aOk]
	lea rdi, [rip + aHelperSWritten]
	mov rsi, rbx
	cmove rcx, rdx
	neg eax
	mov rdx, r15
	mov r8d, eax
	xor eax, eax
	call log_printf_7eef0
.L83fe6:
	inc r13
	cmp r13, 6
	je .L84109
.L83ff3:
	lea r15, [r13 + 2*r13]
	lea r14, [rip + pointer_a378f0]
	lea rbx, [rbp - 672]
	mov esi, 96
	lea rdx, [rip + aDataLeonidaDat]
	xor eax, eax
	mov rcx, qword ptr [r14 + 8*r15]
	mov r12, qword ptr [r14 + 8*r15 + 8]
	mov rdi, rbx
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov r15, qword ptr [r14 + 8*r15 + 16]
	mov rdi, rbx
	lea rsi, [rip + aRb]
	mov qword ptr [rbp - 144], r12
	sub r15, r12
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L83fa7
	mov qword ptr [rbp - 136], r13
	mov r14, rax
	xor r12d, r12d
	lea r13, [rip + menu_delivery_data_44853a0]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L84070:
	mov esi, 1
	mov edx, 65536
	mov rdi, r13
	mov rcx, r14
	call qword ptr [rip + fread_ptr]
	test rax, rax
	je .L840d0
	lea rbx, [rax + r12]
	lea r13, [rip + menu_delivery_data_44853a0]
	cmp rbx, r15
	ja .L83f90
	add r12, qword ptr [rbp - 144]
	mov rdi, r13
	mov rdx, rax
	mov rsi, r12
	call qword ptr [rip + memcmp_ptr]
	mov r12, rbx
	test eax, eax
	je .L84070
	jmp .L83f90
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L840d0:
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
	mov r13, qword ptr [rbp - 136]
	lea rbx, [rbp - 672]
	cmp r12, r15
	jne .L83fa7
	lea rdi, [rip + aHelperSUpToDat]
	mov rsi, rbx
	mov rdx, r15
	xor eax, eax
	call log_printf_7eef0
	jmp .L83fe6
.L84109:
	lea rdi, [rip + aDataLeonidaIma]
	lea rsi, [rbp - 672]
	call qword ptr [rip + stat_ptr]
	test eax, eax
	je .L84173
	lea rsi, [rip + menu_delivery_data_1d9b730]
	lea rbx, [rip + menu_delivery_data_2113095]
	lea r14, [rip + aDataLeonidaIma]
	mov rdi, r14
	sub rbx, rsi
	mov edx, ebx
	call write_file_atomically_93410
	test eax, eax
	lea rcx, [rip + aOk]
	lea r8, [rip + aFailedErrno]
	lea rdi, [rip + aHelperBuiltInS]
	mov rsi, r14
	mov rdx, rbx
	cmove r8, rcx
	neg eax
	mov rcx, r8
	mov r8d, eax
	xor eax, eax
	call log_printf_7eef0
.L84173:
	mov rbx, qword ptr [rip + mkdir_ptr]
	lea rdi, [rip + aDataLeonidaXml]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaXml_0]
	mov esi, 511
	call rbx
	mov rbx, qword ptr [rbp - 48]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 1008]
	mov ecx, 40
	lea rsi, [rbx + 64632]
	call write_game_memory_83b50
	test eax, eax
	je .L841c8
	lea rdi, [rip + aWarnAnimations]
	call log_line_7ede0
.L841c8:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	vpxor xmm0, xmm0, xmm0
	lea rsi, [rbx + 64672]
	lea rdx, [rbp - 1232]
	mov ecx, 128
	vmovdqu ymmword ptr [rbp - 1232], ymm0
	vmovdqu ymmword ptr [rbp - 1136], ymm0
	vmovdqu ymmword ptr [rbp - 1168], ymm0
	vmovdqu ymmword ptr [rbp - 1200], ymm0
	mov dword ptr [rbp - 1232], 827606088
	vzeroupper
	call write_game_memory_83b50
	test eax, eax
	je .L84227
	lea rdi, [rip + aWarnDataTables]
	call log_line_7ede0
.L84227:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	vpxor xmm0, xmm0, xmm0
	lea rsi, [rbx + 65472]
	lea rdx, [rbp - 1072]
	mov ecx, 64
	vmovdqu ymmword ptr [rbp - 1072], ymm0
	vmovdqu ymmword ptr [rbp - 1040], ymm0
	mov dword ptr [rbp - 1072], 1161909580
	vzeroupper
	call write_game_memory_83b50
	test eax, eax
	je .L84276
	lea rdi, [rip + aWarnLuaPlugins]
	call log_line_7ede0
.L84276:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	vpxor xmm0, xmm0, xmm0
	lea rsi, [rbx + 64592]
	lea rdx, [rbp - 960]
	mov ecx, 40
	mov qword ptr [rbp - 928], 0
	vmovdqu ymmword ptr [rbp - 960], ymm0
	mov dword ptr [rbp - 960], 826691400
	vzeroupper
	call write_game_memory_83b50
	test eax, eax
	je .L842c8
	lea rdi, [rip + aWarnOutfitsMai]
	call log_line_7ede0
.L842c8:
	lea rdi, [rip + menu_theme_box_v1003]
	mov edx, 1104
	xor esi, esi
	xor ebx, ebx
	call qword ptr [rip + memset_ptr]
	lea rdi, [rip + aDataLeonidaCon_5]
	lea rsi, [rip + aRb]
	mov dword ptr [rip + menu_theme_box_v1003], 827345992
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L84354
	lea rdi, [rip + menu_delivery_data_4484fa0]
	mov esi, 1
	mov edx, 512
	mov rcx, rax
	mov r14, rax
	call qword ptr [rip + fread_ptr]
	mov rdi, r14
	mov r15, rax
	call qword ptr [rip + fclose_ptr]
	test r15d, r15d
	mov eax, 2147614725
	lea rdx, [rip + byte_a816a4]
	lea rcx, [rip + aReadError]
	cmovg eax, r15d
	cmovg ebx, r15d
	cmovg rcx, rdx
	mov dword ptr [rip + theme_config_value_v1003], eax
	jmp .L8437f
.L84354:
	call qword ptr [rip + __error_ptr]
	mov ecx, 2147614720
	or ecx, dword ptr [rax]
	lea rax, [rip + aNoFileYet]
	mov dword ptr [rip + theme_config_value_v1003], ecx
	cmp ecx, 2147614722
	lea rcx, [rip + aReadError]
	cmove rcx, rax
.L8437f:
	lea rdi, [rip + aHelperSDBytesS]
	lea rsi, [rip + aDataLeonidaCon_5]
	mov edx, ebx
	xor eax, eax
	xor r14d, r14d
	call log_printf_7eef0
	lea rdi, [rip + aDataLeonidaCon_6]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L84405
	lea rdi, [rip + menu_delivery_data_44851a0]
	mov esi, 1
	mov edx, 512
	mov rcx, rax
	mov rbx, rax
	call qword ptr [rip + fread_ptr]
	mov rdi, rbx
	mov r15, rax
	call qword ptr [rip + fclose_ptr]
	test r15d, r15d
	mov eax, 2147614725
	lea rdx, [rip + byte_a816a4]
	lea rcx, [rip + aReadError]
	cmovg eax, r15d
	cmovg r14d, r15d
	cmovg rcx, rdx
	mov dword ptr [rip + layout_config_value_v1003], eax
	jmp .L84430
.L84405:
	call qword ptr [rip + __error_ptr]
	mov ecx, 2147614720
	or ecx, dword ptr [rax]
	lea rax, [rip + aNoFileYet]
	mov dword ptr [rip + layout_config_value_v1003], ecx
	cmp ecx, 2147614722
	lea rcx, [rip + aReadError]
	cmove rcx, rax
.L84430:
	lea rdi, [rip + aHelperSDBytesS]
	lea rsi, [rip + aDataLeonidaCon_6]
	mov edx, r14d
	xor eax, eax
	xor ebx, ebx
	call log_printf_7eef0
	mov r15, qword ptr [rbp - 48]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + menu_theme_box_v1003]
	mov ecx, 1104
	lea rsi, [r15 + 63488]
	mov qword ptr [rip + menu_mailbox_address_v1003], rsi
	call write_game_memory_83b50
	test eax, eax
	je .L8448c
	mov qword ptr [rip + menu_mailbox_address_v1003], 0
	mov eax, 4294967295
	jmp .L856d9
.L8448c:
	movabs rdi, 627065225216
	lea rsi, [rbp - 152]
	mov edx, 8
	xor ecx, ecx
	mov qword ptr [rbp - 152], 0
	mov dword ptr [rbp - 84], 0
	call copy_game_memory_direct_944a0
	lea rdx, [rip + aPs5debug]
	test eax, eax
	jne .L84510
	movabs rax, 3624357859683418690
	cmp qword ptr [rbp - 152], rax
	jne .L84510
	mov rdi, qword ptr [rip + menu_mailbox_address_v1003]
	lea rsi, [rbp - 84]
	mov edx, 4
	mov ecx, 1
	add rdi, 4
	call copy_game_memory_direct_944a0
	xor ebx, ebx
	test eax, eax
	lea rax, [rip + aKernelCopyinOu]
	lea rdx, [rip + aPs5debug]
	sete bl
	cmove rdx, rax
.L84510:
	mov rsi, qword ptr [rip + menu_mailbox_address_v1003]
	lea rdi, [rip + aHelperBox0xLxG]
	xor eax, eax
	mov dword ptr [rip + is_direct_memory_access_enabled_v1003], ebx
	call log_printf_7eef0
	cmp byte ptr [rip + menu_delivery_byte_44953a0], 0
	mov dword ptr [rbp - 672], 826431304
	jne .L84554
	lea rdi, [rip + header_picture_lock_v1003]
	xor esi, esi
	mov byte ptr [rip + menu_delivery_byte_44953a0], 1
	call qword ptr [rip + pthread_mutex_init_ptr]
.L84554:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rax, [r15 + 65344]
	je .L84761
	lea rsi, [rbp - 672]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	je .L84591
.L84585:
	lea rdi, [rip + aWarnWebMailbox]
	call log_line_7ede0
.L84591:
	mov rbx, qword ptr [rip + pthread_mutex_init_ptr]
	lea rdi, [rip + web_render_lock_v1003]
	xor esi, esi
	call rbx
	lea rdi, [rip + data_35e75a8]
	xor esi, esi
	call rbx
	lea rdi, [rip + aDataLeonidaWeb]
	lea rsi, [rip + modes]
	mov dword ptr [rip + web_render_server_port_v1003], 9050
	call qword ptr [rip + fopen_ptr]
	mov r14, rax
	test rax, rax
	je .L84730
	lea rdi, [rbp - 672]
	mov esi, 512
	mov rdx, r14
	call qword ptr [rip + fgets_ptr]
	test rax, rax
	je .L84723
	lea r15, [rbp - 672]
	movabs rbx, 4294976512
	jmp .L8463a
.L84609:
	mov rdi, r12
	call qword ptr [rip + atoi_ptr]
	mov dword ptr [rip + web_render_server_port_v1003], eax
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L84620:
	mov rdi, r15
	mov esi, 512
	mov rdx, r14
	call qword ptr [rip + fgets_ptr]
	test rax, rax
	je .L84723
.L8463a:
	mov rdi, r15
	mov esi, 61
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L84620
	mov r12, rax
	mov r13, rax
	mov byte ptr [rax], 0
	inc r12
	mov rdi, r12
	call qword ptr [rip + strlen_ptr]
	test rax, rax
	jle .L84691
	add rax, 2
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L84670:
	movzx ecx, byte ptr [r13 + rax - 2]
	cmp rcx, 32
	ja .L84691
	bt rbx, rcx
	jae .L84691
	mov byte ptr [r13 + rax - 2], 0
	dec rax
	cmp rax, 2
	ja .L84670
.L84691:
	mov eax, dword ptr [rbp - 672]
	movzx edx, byte ptr [rbp - 668]
	mov ecx, 1953722216
	xor eax, ecx
	or edx, eax
	je .L84700
	mov eax, dword ptr [rbp - 672]
	movzx edx, byte ptr [rbp - 668]
	mov ecx, 1953656688
	xor eax, ecx
	or edx, eax
	je .L84609
	movzx edx, word ptr [rbp - 668]
	mov eax, dword ptr [rbp - 672]
	mov ecx, 1701539700
	xor eax, ecx
	xor edx, 110
	or edx, eax
	jne .L84620
	mov esi, 128
	lea rdi, [rip + web_render_auth_token_v1003]
	jmp .L8470c
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L84700:
	mov esi, 256
	lea rdi, [rip + web_render_server_host_v1003]
.L8470c:
	lea rdx, [rip + aS]
	mov rcx, r12
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	jmp .L84620
.L84723:
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
	mov r15, qword ptr [rbp - 48]
.L84730:
	cmp byte ptr [rip + web_render_server_host_v1003], 0
	je .L84788
	lea rdi, [rip + web_render_auth_token_v1003]
	call qword ptr [rip + strlen_ptr]
	cmp rax, 16
	mov eax, dword ptr [rip + web_render_server_port_v1003]
	setae cl
	dec eax
	cmp eax, 65535
	setb al
	and al, cl
	jmp .L8478a
.L84761:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 672]
	mov rsi, rax
	mov ecx, 4
	call write_game_memory_83b50
	test eax, eax
	jne .L84585
	jmp .L84591
.L84788:
	xor eax, eax
.L8478a:
	movzx eax, al
	mov dword ptr [rip + is_web_render_configured_v1003], eax
	test r14, r14
	je .L847c0
	lea rcx, [rip + aRemoteRenderer]
	lea rsi, [rip + aDataLeonidaWeb_0]
	test eax, eax
	lea rdi, [rip + aWebrenderS]
	cmovne rsi, rcx
	xor eax, eax
	call log_printf_7eef0
	mov eax, dword ptr [rip + is_web_render_configured_v1003]
.L847c0:
	xor ecx, ecx
	test eax, eax
	lea rax, [r15 + 65392]
	mov dword ptr [rbp - 848], 826426952
	setne cl
	shl ecx, 2
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov dword ptr [rbp - 844], ecx
	je .L8484e
	lea rsi, [rbp - 848]
	mov rdi, rax
	mov edx, 8
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	je .L84813
.L84807:
	lea rdi, [rip + aWarnFramebuffe]
	call log_line_7ede0
.L84813:
	vmovdqu xmm0, xmmword ptr [rip + menu_delivery_block_ab5920]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rax, [r15 + 65408]
	vmovdqa xmmword ptr [rbp - 672], xmm0
	je .L8486e
	lea rsi, [rbp - 672]
	mov rdi, rax
	mov edx, 8
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L84888
.L8484e:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 848]
	mov rsi, rax
	mov ecx, 8
	call write_game_memory_83b50
	test eax, eax
	jne .L84807
	jmp .L84813
.L8486e:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 672]
	mov rsi, rax
	mov ecx, 8
	call write_game_memory_83b50
.L84888:
	test eax, eax
	lea rax, [rip + aBoxInstalledSt]
	lea rdi, [rip + aBoxNotWrittenC]
	cmove rdi, rax
	xor eax, eax
	call log_tv_message_947f0
	xor ecx, ecx
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rax, [r15 + 65424]
	mov dword ptr [rbp - 672], 826429512
	setne cl
	mov dword ptr [rbp - 668], ecx
	mov qword ptr [rbp - 664], 0
	je .L84901
	lea rsi, [rbp - 672]
	mov rdi, rax
	mov edx, 8
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	je .L8491f
.L848f0:
	lea rdi, [rip + aHdrpicBoxNotWr]
	call log_line_7ede0
	jmp .L84995
.L84901:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 672]
	mov rsi, rax
	mov ecx, 8
	call write_game_memory_83b50
	test eax, eax
	jne .L848f0
.L8491f:
	mov qword ptr [rip + header_box_address_v1003], r15
	mov dword ptr [rip + data_44953c8], 1
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L8495e
	lea rdi, [rip + data_44953c0]
	lea rdx, [rip + run_header_picture_thread_949b0]
	xor esi, esi
	xor ecx, ecx
	call qword ptr [rip + pthread_create_ptr]
	test eax, eax
	je .L84976
	lea rdi, [rip + aHdrpicThreadNo]
	jmp .L84965
.L8495e:
	lea rdi, [rip + aHdrpicOffGameM]
.L84965:
	call log_line_7ede0
	mov dword ptr [rip + data_44953c8], 0
	jmp .L84995
.L84976:
	lea rdi, [rip + aHdrpicBoxInsta]
	lea rsi, [rip + aDataLeonidaIma_0]
	xor eax, eax
	mov dword ptr [rip + data_44953cc], 1
	call log_printf_7eef0
.L84995:
	vpxor xmm0, xmm0, xmm0
	mov dl, 55
	xor eax, eax
	lea rcx, [rip + a77076d0a7318a5]
	vmovdqu ymmword ptr [rbp - 1104], ymm0
	.byte 0x0f,0x1f,0x40,0x00
.L849b0:
	movzx esi, byte ptr [rcx + 2*rax + 1]
	test sil, sil
	je .L849ff
	xor edi, edi
	cmp dl, 58
	mov r8d, esi
	setge dil
	or r8b, 32
	lea edi, [rdi + 8*rdi]
	add r8b, -87
	add dil, dl
	lea edx, [rsi - 48]
	cmp sil, 58
	movzx esi, r8b
	movzx edx, dl
	cmovl esi, edx
	movzx edx, byte ptr [rcx + 2*rax + 2]
	shl dil, 4
	or dil, sil
	mov byte ptr [rbp + rax - 80], dil
	inc rax
	cmp rax, 32
	jne .L849b0
.L849ff:
	mov dl, 53
	xor eax, eax
	lea rcx, [rip + a5dab087e624a8a]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L84a10:
	movzx esi, byte ptr [rcx + 2*rax + 1]
	test sil, sil
	je .L84a62
	xor edi, edi
	cmp dl, 58
	mov r8d, esi
	setge dil
	or r8b, 32
	lea edi, [rdi + 8*rdi]
	add r8b, -87
	add dil, dl
	lea edx, [rsi - 48]
	cmp sil, 58
	movzx esi, r8b
	movzx edx, dl
	cmovl esi, edx
	movzx edx, byte ptr [rcx + 2*rax + 2]
	shl dil, 4
	or dil, sil
	mov byte ptr [rbp + rax - 784], dil
	inc rax
	cmp rax, 32
	jne .L84a10
.L84a62:
	lea rdx, [rip + data_b487a0]
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 80]
	vzeroupper
	call x25519_scalar_multiply_9d0b0
	mov cl, 56
	xor edx, edx
	lea rax, [rip + a8520f0098930a7]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L84a90:
	movzx esi, byte ptr [rax + 2*rdx + 1]
	test sil, sil
	je .L84ae7
	xor edi, edi
	cmp cl, 58
	mov r8d, esi
	setge dil
	or r8b, 32
	lea edi, [rdi + 8*rdi]
	add r8b, -87
	add dil, cl
	lea ecx, [rsi - 48]
	cmp sil, 58
	movzx esi, r8b
	movzx ecx, cl
	cmovl esi, ecx
	movzx ecx, byte ptr [rax + 2*rdx + 2]
	shl dil, 4
	or dil, sil
	mov byte ptr [rbp + rdx - 672], dil
	inc rdx
	cmp rdx, 32
	jne .L84a90
	mov edx, 32
.L84ae7:
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 672]
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L84b08
	lea r14, [rip + aX25519APub]
	jmp .L8532b
.L84b08:
	lea rdx, [rip + data_b487a0]
	lea rdi, [rbp - 848]
	lea rsi, [rbp - 784]
	call x25519_scalar_multiply_9d0b0
	mov cl, 100
	xor edx, edx
	lea rax, [rip + aDe9edb7d7b7dc1]
	nop dword ptr [rax]
.L84b30:
	movzx esi, byte ptr [rax + 2*rdx + 1]
	test sil, sil
	je .L84b87
	xor edi, edi
	cmp cl, 58
	mov r8d, esi
	setge dil
	or r8b, 32
	lea edi, [rdi + 8*rdi]
	add r8b, -87
	add dil, cl
	lea ecx, [rsi - 48]
	cmp sil, 58
	movzx esi, r8b
	movzx ecx, cl
	cmovl esi, ecx
	movzx ecx, byte ptr [rax + 2*rdx + 2]
	shl dil, 4
	or dil, sil
	mov byte ptr [rbp + rdx - 672], dil
	inc rdx
	cmp rdx, 32
	jne .L84b30
	mov edx, 32
.L84b87:
	lea rdi, [rbp - 848]
	lea rsi, [rbp - 672]
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L84bab
	lea r14, [rip + aX25519BPub]
	jmp .L8532b
.L84bab:
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 80]
	lea rdx, [rbp - 848]
	call x25519_scalar_multiply_9d0b0
	lea r14, [rip + aX25519Shared]
	test eax, eax
	jne .L8532b
	mov cl, 52
	xor edx, edx
	lea rax, [rip + a4a5d9d5ba4ce2d]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L84be0:
	movzx esi, byte ptr [rax + 2*rdx + 1]
	test sil, sil
	je .L84c37
	xor edi, edi
	cmp cl, 58
	mov r8d, esi
	setge dil
	or r8b, 32
	lea edi, [rdi + 8*rdi]
	add r8b, -87
	add dil, cl
	lea ecx, [rsi - 48]
	cmp sil, 58
	movzx esi, r8b
	movzx ecx, cl
	cmovl esi, ecx
	movzx ecx, byte ptr [rax + 2*rdx + 2]
	shl dil, 4
	or dil, sil
	mov byte ptr [rbp + rdx - 672], dil
	inc rdx
	cmp rdx, 32
	jne .L84be0
	mov edx, 32
.L84c37:
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 672]
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L8532b
	lea rcx, [rip + aLo1SrvChan]
	lea rdi, [rbp - 672]
	lea rsi, [rbp - 128]
	xor edx, edx
	xor r14d, r14d
	call chacha20_block_9ecc0
	vmovdqu ymm0, ymmword ptr [rbp - 672]
	vmovups ymm1, ymmword ptr [rbp - 640]
	mov cl, 101
	lea rax, [rip + aE08466f497f203]
	vmovdqu ymmword ptr [rbp - 720], ymm0
	vmovups ymmword ptr [rbp - 912], ymm1
	mov byte ptr [rbp - 672], 0
	mov byte ptr [rbp - 671], 0
	mov byte ptr [rbp - 670], 0
	mov byte ptr [rbp - 669], 0
	mov byte ptr [rbp - 668], 0
	mov byte ptr [rbp - 667], 0
	mov byte ptr [rbp - 666], 0
	mov byte ptr [rbp - 665], 0
	mov byte ptr [rbp - 664], 0
	mov byte ptr [rbp - 663], 0
	mov byte ptr [rbp - 662], 0
	mov byte ptr [rbp - 661], 0
	mov byte ptr [rbp - 660], 0
	mov byte ptr [rbp - 659], 0
	mov byte ptr [rbp - 658], 0
	mov byte ptr [rbp - 657], 0
	mov byte ptr [rbp - 656], 0
	mov byte ptr [rbp - 655], 0
	mov byte ptr [rbp - 654], 0
	mov byte ptr [rbp - 653], 0
	mov byte ptr [rbp - 652], 0
	mov byte ptr [rbp - 651], 0
	mov byte ptr [rbp - 650], 0
	mov byte ptr [rbp - 649], 0
	mov byte ptr [rbp - 648], 0
	mov byte ptr [rbp - 647], 0
	mov byte ptr [rbp - 646], 0
	mov byte ptr [rbp - 645], 0
	mov byte ptr [rbp - 644], 0
	mov byte ptr [rbp - 643], 0
	mov byte ptr [rbp - 642], 0
	mov byte ptr [rbp - 641], 0
	mov byte ptr [rbp - 640], 0
	mov byte ptr [rbp - 639], 0
	mov byte ptr [rbp - 638], 0
	mov byte ptr [rbp - 637], 0
	mov byte ptr [rbp - 636], 0
	mov byte ptr [rbp - 635], 0
	mov byte ptr [rbp - 634], 0
	mov byte ptr [rbp - 633], 0
	mov byte ptr [rbp - 632], 0
	mov byte ptr [rbp - 631], 0
	mov byte ptr [rbp - 630], 0
	mov byte ptr [rbp - 629], 0
	mov byte ptr [rbp - 628], 0
	mov byte ptr [rbp - 627], 0
	mov byte ptr [rbp - 626], 0
	mov byte ptr [rbp - 625], 0
	mov byte ptr [rbp - 624], 0
	mov byte ptr [rbp - 623], 0
	mov byte ptr [rbp - 622], 0
	mov byte ptr [rbp - 621], 0
	mov byte ptr [rbp - 620], 0
	mov byte ptr [rbp - 619], 0
	mov byte ptr [rbp - 618], 0
	mov byte ptr [rbp - 617], 0
	mov byte ptr [rbp - 616], 0
	mov byte ptr [rbp - 615], 0
	mov byte ptr [rbp - 614], 0
	mov byte ptr [rbp - 613], 0
	mov byte ptr [rbp - 612], 0
	mov byte ptr [rbp - 611], 0
	mov byte ptr [rbp - 610], 0
	mov byte ptr [rbp - 609], 0
.L84e55:
	movzx edx, byte ptr [rax + 2*r14 + 1]
	test dl, dl
	je .L84eac
	xor esi, esi
	cmp cl, 58
	mov edi, edx
	setge sil
	or dil, 32
	lea esi, [rsi + 8*rsi]
	add dil, -87
	add sil, cl
	lea ecx, [rdx - 48]
	cmp dl, 58
	movzx edx, dil
	movzx ecx, cl
	cmovl edx, ecx
	movzx ecx, byte ptr [rax + 2*r14 + 2]
	shl sil, 4
	or sil, dl
	mov byte ptr [rbp + r14 - 672], sil
	inc r14
	cmp r14, 32
	jne .L84e55
	mov r14d, 32
.L84eac:
	lea rdi, [rbp - 720]
	lea rsi, [rbp - 672]
	mov rdx, r14
	vzeroupper
	call qword ptr [rip + memcmp_ptr]
	lea r14, [rip + aKdfSrv]
	test eax, eax
	jne .L8532b
	mov cl, 49
	xor edx, edx
	lea rax, [rip + a18b28cc379415f]
.L84ee0:
	movzx esi, byte ptr [rax + 2*rdx + 1]
	test sil, sil
	je .L84f37
	xor edi, edi
	cmp cl, 58
	mov r8d, esi
	setge dil
	or r8b, 32
	lea edi, [rdi + 8*rdi]
	add r8b, -87
	add dil, cl
	lea ecx, [rsi - 48]
	cmp sil, 58
	movzx esi, r8b
	movzx ecx, cl
	cmovl esi, ecx
	movzx ecx, byte ptr [rax + 2*rdx + 2]
	shl dil, 4
	or dil, sil
	mov byte ptr [rbp + rdx - 672], dil
	inc rdx
	cmp rdx, 32
	jne .L84ee0
	mov edx, 32
.L84f37:
	lea rdi, [rbp - 912]
	lea rsi, [rbp - 672]
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L8532b
	lea rcx, [rip + aLo1P2pChan]
	lea rdi, [rbp - 672]
	lea rsi, [rbp - 128]
	xor edx, edx
	xor r14d, r14d
	call chacha20_block_9ecc0
	vmovdqu ymm0, ymmword ptr [rbp - 672]
	vmovups ymm1, ymmword ptr [rbp - 640]
	mov cl, 48
	lea rax, [rip + a05761b9ce0d86a]
	vmovdqu ymmword ptr [rbp - 720], ymm0
	vmovups ymmword ptr [rbp - 912], ymm1
	mov byte ptr [rbp - 672], 0
	mov byte ptr [rbp - 671], 0
	mov byte ptr [rbp - 670], 0
	mov byte ptr [rbp - 669], 0
	mov byte ptr [rbp - 668], 0
	mov byte ptr [rbp - 667], 0
	mov byte ptr [rbp - 666], 0
	mov byte ptr [rbp - 665], 0
	mov byte ptr [rbp - 664], 0
	mov byte ptr [rbp - 663], 0
	mov byte ptr [rbp - 662], 0
	mov byte ptr [rbp - 661], 0
	mov byte ptr [rbp - 660], 0
	mov byte ptr [rbp - 659], 0
	mov byte ptr [rbp - 658], 0
	mov byte ptr [rbp - 657], 0
	mov byte ptr [rbp - 656], 0
	mov byte ptr [rbp - 655], 0
	mov byte ptr [rbp - 654], 0
	mov byte ptr [rbp - 653], 0
	mov byte ptr [rbp - 652], 0
	mov byte ptr [rbp - 651], 0
	mov byte ptr [rbp - 650], 0
	mov byte ptr [rbp - 649], 0
	mov byte ptr [rbp - 648], 0
	mov byte ptr [rbp - 647], 0
	mov byte ptr [rbp - 646], 0
	mov byte ptr [rbp - 645], 0
	mov byte ptr [rbp - 644], 0
	mov byte ptr [rbp - 643], 0
	mov byte ptr [rbp - 642], 0
	mov byte ptr [rbp - 641], 0
	mov byte ptr [rbp - 640], 0
	mov byte ptr [rbp - 639], 0
	mov byte ptr [rbp - 638], 0
	mov byte ptr [rbp - 637], 0
	mov byte ptr [rbp - 636], 0
	mov byte ptr [rbp - 635], 0
	mov byte ptr [rbp - 634], 0
	mov byte ptr [rbp - 633], 0
	mov byte ptr [rbp - 632], 0
	mov byte ptr [rbp - 631], 0
	mov byte ptr [rbp - 630], 0
	mov byte ptr [rbp - 629], 0
	mov byte ptr [rbp - 628], 0
	mov byte ptr [rbp - 627], 0
	mov byte ptr [rbp - 626], 0
	mov byte ptr [rbp - 625], 0
	mov byte ptr [rbp - 624], 0
	mov byte ptr [rbp - 623], 0
	mov byte ptr [rbp - 622], 0
	mov byte ptr [rbp - 621], 0
	mov byte ptr [rbp - 620], 0
	mov byte ptr [rbp - 619], 0
	mov byte ptr [rbp - 618], 0
	mov byte ptr [rbp - 617], 0
	mov byte ptr [rbp - 616], 0
	mov byte ptr [rbp - 615], 0
	mov byte ptr [rbp - 614], 0
	mov byte ptr [rbp - 613], 0
	mov byte ptr [rbp - 612], 0
	mov byte ptr [rbp - 611], 0
	mov byte ptr [rbp - 610], 0
	mov byte ptr [rbp - 609], 0
.L85158:
	movzx edx, byte ptr [rax + 2*r14 + 1]
	test dl, dl
	je .L851af
	xor esi, esi
	cmp cl, 58
	mov edi, edx
	setge sil
	or dil, 32
	lea esi, [rsi + 8*rsi]
	add dil, -87
	add sil, cl
	lea ecx, [rdx - 48]
	cmp dl, 58
	movzx edx, dil
	movzx ecx, cl
	cmovl edx, ecx
	movzx ecx, byte ptr [rax + 2*r14 + 2]
	shl sil, 4
	or sil, dl
	mov byte ptr [rbp + r14 - 672], sil
	inc r14
	cmp r14, 32
	jne .L85158
	mov r14d, 32
.L851af:
	lea rdi, [rbp - 720]
	lea rsi, [rbp - 672]
	mov rdx, r14
	vzeroupper
	call qword ptr [rip + memcmp_ptr]
	lea r14, [rip + aKdfP2p]
	test eax, eax
	jne .L8532b
	mov cl, 51
	xor edx, edx
	lea rax, [rip + a3d7cda3bf8ca27]
.L851e3:
	movzx esi, byte ptr [rax + 2*rdx + 1]
	test sil, sil
	je .L8523a
	xor edi, edi
	cmp cl, 58
	mov r8d, esi
	setge dil
	or r8b, 32
	lea edi, [rdi + 8*rdi]
	add r8b, -87
	add dil, cl
	lea ecx, [rsi - 48]
	cmp sil, 58
	movzx esi, r8b
	movzx ecx, cl
	cmovl esi, ecx
	movzx ecx, byte ptr [rax + 2*rdx + 2]
	shl dil, 4
	or dil, sil
	mov byte ptr [rbp + rdx - 672], dil
	inc rdx
	cmp rdx, 32
	jne .L851e3
	mov edx, 32
.L8523a:
	lea rdi, [rbp - 912]
	lea rsi, [rbp - 672]
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L8532b
	vmovdqu xmm0, xmmword ptr [rip + menu_delivery_data_b4878f]
	vmovaps xmm1, xmmword ptr [rip + menu_delivery_block_b48780]
	lea rdi, [rbp - 720]
	lea rsi, [rbp - 672]
	mov edx, 7
	vmovdqu xmmword ptr [rbp - 657], xmm0
	vmovaps xmmword ptr [rbp - 672], xmm1
	call seal_packet_with_counter_9ebd0
	lea r14, [rip + aSeal]
	cmp eax, 31
	jne .L8532b
	lea rsi, [rip + a44010200070000]
	lea rdi, [rbp - 672]
	call matches_hex_bytes_9d020
	test eax, eax
	je .L8532b
	xor byte ptr [rbp - 642], 1
	lea rdi, [rbp - 720]
	lea rsi, [rbp - 672]
	mov edx, 31
	call open_packet_with_counter_9ec50
	cmp eax, -1
	je .L852e2
	lea r14, [rip + aOpenTookABadTa]
	jmp .L8532b
.L852e2:
	xor byte ptr [rbp - 642], 1
	lea rdi, [rbp - 720]
	lea rsi, [rbp - 672]
	mov edx, 31
	call open_packet_with_counter_9ec50
	cmp eax, 7
	jne .L85324
	mov eax, 1852794220
	mov ecx, 1633970542
	xor eax, dword ptr [rbp - 664]
	xor ecx, dword ptr [rbp - 661]
	or ecx, eax
	je .L85729
.L85324:
	lea r14, [rip + aOpen_1]
.L8532b:
	movabs rax, 158913789953
	lea rdi, [rbp - 848]
	lea rdx, [rbp - 672]
	lea rcx, [rbp - 80]
	mov esi, 2
	xor r8d, r8d
	xor r9d, r9d
	mov qword ptr [rbp - 80], 32
	mov qword ptr [rbp - 848], rax
	call qword ptr [rip + sysctl_ptr]
	test eax, eax
	lea rdi, [rip + online_status_publish_at_v1003]
	mov edx, 576
	sete bl
	cmp qword ptr [rbp - 80], 32
	sete r15b
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	vmovdqu ymm1, ymmword ptr [rip + online_account_key_v1003]
	mov rax, qword ptr [rbp - 48]
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rip + online_server_socket_v1003], 4294967295
	mov word ptr [rip + online_ping_ms_v1003], 65535
	vmovdqu ymmword ptr [rip + online_status_block_a_v1003], ymm0
	vmovdqu ymmword ptr [rip + online_status_block_b_v1003], ymm0
	vmovdqu ymmword ptr [rip + online_status_block_c_v1003], ymm0
	vmovdqu ymmword ptr [rip + online_status_block_d_v1003], ymm0
	vmovdqu ymmword ptr [rip + online_status_block_e_v1003], ymm0
	vmovdqu ymmword ptr [rip + online_status_block_f_v1003], ymm0
	vmovdqu ymmword ptr [rip + online_status_block_g_v1003], ymm0
	vmovdqu ymmword ptr [rip + online_status_block_h_v1003], ymm0
	vmovdqu ymmword ptr [rip + online_status_block_i_v1003], ymm0
	vmovdqu ymmword ptr [rip + online_status_block_j_v1003], ymm0
	vmovdqu ymmword ptr [rip + online_status_block_k_v1003], ymm0
	vmovdqu ymmword ptr [rip + online_status_block_l_v1003], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_44979a0], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_44979c0], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_44979e0], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_4497a00], ymm0
	vpcmpeqd ymm0, ymm0, ymm0
	vmovdqu ymmword ptr [rip + published_online_status_v1003], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_4497c88], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_4497ca8], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_4497cc8], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_4497ce8], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_4497d08], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_4497d28], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_4497d48], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_4497d68], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_4497d88], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_4497da8], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_4497dc8], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_4497de8], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_4497e08], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_4497e28], ymm0
	vmovdqu ymmword ptr [rip + menu_delivery_block_4497e48], ymm0
	add rax, 64800
	mov qword ptr [rip + online_box_address_v1003], rax
	vptest ymm1, ymm1
	jne .L854d4
	vmovdqu ymm0, ymmword ptr [rip + menu_delivery_block_aed7c0]
	vmovdqu ymmword ptr [rip + online_account_key_v1003], ymm0
.L854d4:
	vmovdqu ymm0, ymmword ptr [rip + online_account_key_v1003]
	xor eax, eax
	vptest ymm0, ymm0
	sete al
	mov dword ptr [rip + is_online_key_missing_v1003], eax
	test r14, r14
	je .L854fd
	lea rdi, [rip + aVi2getherSelfT]
	mov rsi, r14
	jmp .L85519
.L854fd:
	and bl, r15b
	lea rsi, [rip + aFailedNoSessio]
	lea rax, [rip + aOk]
	lea rdi, [rip + aVi2getherSelfT_0]
	cmovne rsi, rax
.L85519:
	xor eax, eax
	vzeroupper
	call log_printf_7eef0
	cmp dword ptr [rip + is_online_key_missing_v1003], 0
	je .L8553a
	lea rdi, [rip + aVi2getherNoSer]
	xor eax, eax
	call log_printf_7eef0
.L8553a:
	mov rcx, qword ptr [rip + online_box_address_v1003]
	xor eax, eax
	test r14, r14
	mov dword ptr [rip + online_status_block_a_v1003], 827084367
	mov word ptr [rip + menu_delivery_data_4497824], 3
	mov byte ptr [rip + data_4497857], 3
	setne al
	shl eax, 4
	mov word ptr [rip + data_4497826], ax
	mov word ptr [rip + data_4497842], 65535
	lea rax, [rcx + 4]
	lea rdx, [rcx + 384]
	dec rcx
	cmp rcx, rax
	setb cl
	cmp rdx, rax
	setae dl
	test dl, cl
	jne .L855cb
	mov ecx, dword ptr [rip + online_box_write_count_v1003]
	lea edx, [rcx + 1]
	mov dword ptr [rip + online_box_write_count_v1003], edx
	test ecx, ecx
	jne .L856aa
	lea rdi, [rip + aVi2getherWrite]
	mov esi, 3
	mov rdx, rax
	mov ecx, 380
.L855bf:
	xor eax, eax
	call log_printf_7eef0
	jmp .L856aa
.L855cb:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L855f7
	lea rsi, [rip + menu_delivery_data_4497824]
	mov rdi, rax
	mov edx, 380
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .L856aa
	jmp .L85619
.L855f7:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + menu_delivery_data_4497824]
	mov rsi, rax
	mov ecx, 380
	call write_game_memory_83b50
	test eax, eax
	jne .L856aa
.L85619:
	mov rax, qword ptr [rip + online_box_address_v1003]
	lea rcx, [rax + 4]
	lea rsi, [rax + 384]
	cmp rcx, 5
	setae dl
	cmp rcx, rsi
	setbe cl
	test dl, cl
	jne .L85668
	mov ecx, dword ptr [rip + online_box_write_count_v1003]
	lea edx, [rcx + 1]
	mov dword ptr [rip + online_box_write_count_v1003], edx
	test ecx, ecx
	jne .L856aa
	lea rdi, [rip + aVi2getherWrite]
	mov esi, 3
	mov rdx, rax
	mov ecx, 4
	jmp .L855bf
.L85668:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L8568c
	lea rsi, [rip + online_status_block_a_v1003]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L856a6
.L8568c:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + online_status_block_a_v1003]
	mov rsi, rax
	mov ecx, 4
	call write_game_memory_83b50
.L856a6:
	test eax, eax
	je .L856eb
.L856aa:
	lea rdi, [rip + aVi2getherBoxNo]
	xor eax, eax
	call log_printf_7eef0
	mov qword ptr [rip + online_box_address_v1003], 0
.L856c3:
	xor eax, eax
	mov dword ptr [rip + data_4497858], 2036427856
	mov dword ptr [rip + menu_delivery_data_449785b], 7497081
.L856d9:
	add rsp, 1208
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L856eb:
	xor ebx, ebx
	test r14, r14
	lea rdi, [rip + published_online_status_v1003]
	lea rsi, [rip + online_status_block_a_v1003]
	mov edx, 384
	sete bl
	call qword ptr [rip + memcpy_ptr]
	mov dword ptr [rip + is_online_enabled_v1003], ebx
	lea rdi, [rip + aVi2getherBox0x]
	xor eax, eax
	mov rsi, qword ptr [rip + online_box_address_v1003]
	call log_printf_7eef0
	jmp .L856c3
.L85729:
	lea rbx, [rbp - 80]
	lea rsi, [rip + aA546e36bf0527c]
	mov rdi, rbx
	call decode_hex_bytes_9cfc0
	lea r14, [rbp - 784]
	lea rsi, [rip + aE6db6867583030]
	mov rdi, r14
	call decode_hex_bytes_9cfc0
	lea rdi, [rbp - 128]
	mov rsi, rbx
	mov rdx, r14
	call x25519_scalar_multiply_9d0b0
	lea r14, [rip + aX2551952]
	test eax, eax
	jne .L8532b
	lea rsi, [rip + aC3da55379de9c6]
	lea rdi, [rbp - 128]
	call matches_hex_bytes_9d020
	test eax, eax
	je .L8532b
	lea rbx, [rbp - 128]
	lea rdx, [rbp - 80]
	vpxor xmm0, xmm0, xmm0
	mov rdi, rbx
	mov rsi, rdx
	vmovdqu ymmword ptr [rbp - 80], ymm0
	mov byte ptr [rbp - 80], 9
	vzeroupper
	call x25519_scalar_multiply_9d0b0
	vmovdqu ymm0, ymmword ptr [rbp - 80]
	vmovups ymm1, ymmword ptr [rbp - 128]
	lea rsi, [rip + a422c8e7a6227d7]
	mov rdi, rbx
	vmovdqu ymmword ptr [rbp - 784], ymm0
	vmovups ymmword ptr [rbp - 80], ymm1
	vzeroupper
	call matches_hex_bytes_9d020
	test eax, eax
	je .L85852
	mov r12d, 999
	lea r14, [rbp - 80]
	lea r15, [rbp - 784]
.L857e9:
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r15
	vzeroupper
	call x25519_scalar_multiply_9d0b0
	vmovdqu ymm0, ymmword ptr [rbp - 80]
	vmovups ymm1, ymmword ptr [rbp - 128]
	dec r12d
	vmovdqu ymmword ptr [rbp - 784], ymm0
	vmovups ymmword ptr [rbp - 80], ymm1
	jne .L857e9
	lea rsi, [rip + a684cf59ba83309]
	lea rdi, [rbp - 80]
	vzeroupper
	call matches_hex_bytes_9d020
	test eax, eax
	je .L8585e
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 80]
	lea rdx, [rbp - 1104]
	call x25519_scalar_multiply_9d0b0
	cmp eax, -1
	je .L8586a
	lea r14, [rip + aX25519ZeroPoin]
	jmp .L8532b
.L85852:
	lea r14, [rip + aX25519Iterated]
	jmp .L8532b
.L8585e:
	lea r14, [rip + aX25519Iterated_0]
	jmp .L8532b
.L8586a:
	vmovdqa ymm0, ymmword ptr [rip + block_aed120]
	lea rbx, [rbp - 684]
	lea rsi, [rip + a00000009000000]
	mov rdi, rbx
	vmovdqu ymmword ptr [rbp - 752], ymm0
	vzeroupper
	call decode_hex_bytes_9cfc0
	lea r14, [rbp - 848]
	lea rsi, [rbp - 752]
	mov edx, 1
	mov rcx, rbx
	mov rdi, r14
	call chacha20_block_9ecc0
	lea rsi, [rip + a10f1e7e4d13b59]
	mov rdi, r14
	call matches_hex_bytes_9d020
	test eax, eax
	je .L85a2b
	vmovdqa ymm0, ymmword ptr [rip + block_aecb40]
	lea rsi, [rip + a00000000000102]
	mov rdi, rbx
	vmovdqu ymmword ptr [rbp - 752], ymm0
	vzeroupper
	call decode_hex_bytes_9cfc0
	lea rsi, [rbp - 752]
	mov rdi, r14
	xor edx, edx
	mov rcx, rbx
	call chacha20_block_9ecc0
	lea rsi, [rip + a8ad5a08b905f81]
	mov rdi, r14
	call matches_hex_bytes_9d020
	test eax, eax
	je .L85a37
	vmovdqu ymm0, ymmword ptr [rip + menu_delivery_data_a94425]
	vmovups ymm1, ymmword ptr [rip + menu_delivery_block_a94413]
	vmovups ymm2, ymmword ptr [rip + menu_delivery_block_a943f3]
	lea rsi, [rip + a07000000404142]
	mov rdi, rbx
	vmovdqu ymmword ptr [rbp - 590], ymm0
	vmovups ymmword ptr [rbp - 608], ymm1
	vmovups ymm1, ymmword ptr [rip + menu_delivery_block_a943d3]
	vmovups ymmword ptr [rbp - 640], ymm2
	vmovups ymmword ptr [rbp - 672], ymm1
	vzeroupper
	call decode_hex_bytes_9cfc0
	lea r14, [rbp - 860]
	lea rsi, [rip + a50515253c0c1c2]
	mov rdi, r14
	call decode_hex_bytes_9cfc0
	lea r15, [rbp - 672]
	lea rax, [rbp - 880]
	lea rdi, [rbp - 752]
	mov rsi, rbx
	mov rdx, r14
	mov ecx, 12
	mov r9d, 114
	mov r8, r15
	mov qword ptr [rsp], rax
	call chacha20_poly1305_encrypt_a0680
	lea rsi, [rip + aD31a8d34648e60]
	mov rdi, r15
	call matches_hex_bytes_9d020
	lea r14, [rip + aAead282]
	test eax, eax
	je .L8532b
	lea rbx, [rbp - 880]
	lea rsi, [rip + a1ae10b594f09e2]
	mov rdi, rbx
	call matches_hex_bytes_9d020
	test eax, eax
	je .L8532b
	lea rdi, [rbp - 752]
	lea rsi, [rbp - 684]
	lea rdx, [rbp - 860]
	lea r8, [rbp - 672]
	mov ecx, 12
	mov r9d, 114
	mov qword ptr [rsp], rbx
	call chacha20_poly1305_decrypt_a06e0
	test eax, eax
	je .L85a43
	lea r14, [rip + aAeadOpen]
	jmp .L8532b
.L85a2b:
	lea r14, [rip + aChacha20232]
	jmp .L8532b
.L85a37:
	lea r14, [rip + aChacha20262]
	jmp .L8532b
.L85a43:
	lea rsi, [rip + aLadiesAndGentl]
	lea rdi, [rbp - 672]
	mov edx, 20
	call qword ptr [rip + memcmp_ptr]
	xor r14d, r14d
	test eax, eax
	lea rcx, [rip + aAeadOpen]
	cmovne r14, rcx
	jmp .L8532b
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size set_up_menu_data_boxes_83f50, . - set_up_menu_data_boxes_83f50
.endif

// Unsure: reads a display value from the game and writes it to the menu's control page.
.ifndef FROM_C_publish_display_mode_869e0
	.section .text.publish_display_mode_869e0,"ax",@progbits
	.globl publish_display_mode_869e0
	.type publish_display_mode_869e0,@function
publish_display_mode_869e0:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rsi, qword ptr [rip + game_display_settings_address_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 4]
	mov ecx, 4
	mov dword ptr [rbp - 4], 0
	add rsi, 24
	call read_game_memory_81670
	test eax, eax
	jne .L86a50
	cmp dword ptr [rbp - 4], 2
	ja .L86a50
	cmp dword ptr [rip + output_120hz_state_v1003], 0
	jne .L86a57
	mov esi, 246296576
	add rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 16]
	mov ecx, 8
	mov qword ptr [rbp - 16], 0
	call read_game_memory_81670
	cmp qword ptr [rbp - 16], 0
	je .L86a57
.L86a50:
	mov dword ptr [rbp - 4], 0
.L86a57:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	movabs rsi, 627065227344
	lea rdx, [rbp - 4]
	mov ecx, 4
	call write_game_memory_83b50
	add rsp, 16
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size publish_display_mode_869e0, . - publish_display_mode_869e0
.endif

// Detects a saved player model swap in the game and tells the menu about it.
.ifndef FROM_C_publish_model_swap_state_86c00
	.section .text.publish_model_swap_state_86c00,"ax",@progbits
	.globl publish_model_swap_state_86c00
	.type publish_model_swap_state_86c00,@function
publish_model_swap_state_86c00:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov esi, 21458156
	add rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 28]
	mov ecx, 5
	mov byte ptr [rbp - 24], 0
	mov dword ptr [rbp - 28], 0
	mov qword ptr [rbp - 40], 0
	mov dword ptr [rbp - 20], 0
	call read_game_memory_81670
	xor ebx, ebx
	test eax, eax
	jne .L86cbb
	cmp byte ptr [rbp - 28], -23
	jne .L86cbb
	cmp dword ptr [rbp - 27], 132459023
	jne .L86cbb
	mov esi, 153917207
	add rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 40]
	mov ecx, 8
	mov dword ptr [rbp - 20], 3
	call read_game_memory_81670
	mov ebx, 3
	test eax, eax
	jne .L86cbb
	mov rax, qword ptr [rbp - 40]
	movabs rcx, 7135739337485875258
	xor edx, edx
	mov ebx, 1
	cmp rax, rcx
	movabs rcx, -7690446129421322440
	sete dl
	xor edx, 3
	cmp rax, rcx
	cmovne ebx, edx
	mov dword ptr [rbp - 20], ebx
.L86cbb:
	mov eax, dword ptr [rip + vipatch_failed_mask_v1003]
	andn r14d, eax, dword ptr [rip + vipatch_applied_mask_v1003]
	and r14d, 1536
	test ebx, ebx
	je .L86d1b
	test r14d, r14d
	lea rax, [rip + aViPatch]
	lea rsi, [rip + aLeonidaSSavedV]
	lea rcx, [rip + aAModel]
	lea rdx, [rip + aMandy]
	lea rdi, [rip + aSModelSwapInTh]
	cmove rsi, rax
	cmp ebx, 2
	lea rax, [rip + aVicky]
	cmove rcx, rax
	cmp ebx, 1
	cmovne rdx, rcx
	xor eax, eax
	call log_printf_7eef0
.L86d1b:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	xor eax, eax
	test r14d, r14d
	movabs rsi, 627065227336
	lea rdx, [rbp - 20]
	mov ecx, 4
	cmove eax, ebx
	mov dword ptr [rip + int_44a06e0], eax
	call write_game_memory_83b50
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size publish_model_swap_state_86c00, . - publish_model_swap_state_86c00
.endif
