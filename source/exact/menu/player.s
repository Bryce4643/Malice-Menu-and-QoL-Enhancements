// The exact code of menu/player.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Swaps Jason and Lucia by changing body info and clothes without a reload.
.ifndef FROM_C_soft_swap_character
	.section .text.soft_swap_character,"ax",@progbits
	.globl soft_swap_character
	.type soft_swap_character,@function
soft_swap_character:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	vxorps xmm0, xmm0, xmm0
	lea rax, [rbp - 120]
	lea rcx, [rdi + 8]
	mov qword ptr [rbp - 96], rdi
	lea rdx, [rbp - 192]
	lea r14, [rip + player_data_2d1840]
	lea rsi, [rip + player_data_2df8b0]
	lea rdi, [rip + applied_swap_models]
	lea r13, [rbp - 68]
	xor ebx, ebx
	xor r12d, r12d
	xor r8d, r8d
	vmovaps xmmword ptr [rax - 8], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 144], rcx
	vmovups ymmword ptr [rdx], ymm0
.L4a993:
	cmp rbx, 1088
	je .L4b1d0
	cmp dword ptr [r14 - 144], 0
	je .L4abb6
	test dword ptr [rip + game_blocking_state_flags], 5
	mov eax, dword ptr [r14 - 56]
	je .L4aa6d
	test eax, eax
	jne .L4aa14
	and dword ptr [r14 - 140], 0
	and dword ptr [r14 - 80], 0
	and dword ptr [r14 - 64], 0
	and dword ptr [r14 - 48], 0
	mov qword ptr [rbp - 56], rdi
	mov edi, r12d
	mov r13, rbx
	mov r15, rsi
	mov rbx, r8
	vzeroupper
	call clear_swap_record
	mov edi, r12d
	xor esi, esi
	call merge_swap_outfit_lists
	mov rdi, qword ptr [rbp - 56]
	mov eax, dword ptr [r14 - 56]
	mov r8, rbx
	mov rbx, r13
	lea r13, [rbp - 68]
	mov rsi, r15
.L4aa14:
	test dword ptr [rip + game_blocking_state_flags], 4
	je .L4aa47
	mov ecx, eax
	and ecx, 4
	jne .L4aa47
	xor ecx, ecx
	cmp dword ptr [rip + is_character_swap_paused], 0
	jne .L4aa43
	mov rdx, qword ptr [rip + swap_slot_table]
	xor ecx, ecx
	cmp dword ptr [rdx + r8], 0
	setne cl
.L4aa43:
	mov dword ptr [r14 - 52], ecx
.L4aa47:
	mov ecx, dword ptr [rip + game_blocking_state_flags]
	and ecx, 5
	or eax, ecx
	mov dword ptr [r14 - 56], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rcx, qword ptr [rip + swap_outfit_table]
	mov dword ptr [r14 - 72], eax
	and dword ptr [rcx + rbx], 0
	jmp .L4aab4
.L4aa6d:
	test eax, eax
	je .L4aab4
	cmp dword ptr [r14 - 52], 0
	je .L4aa8a
	cmp dword ptr [r14 - 140], 0
	je .L4aa8a
	mov dword ptr [r14 - 52], 2
.L4aa8a:
	mov rax, qword ptr [rip + swap_slot_table]
	cmp dword ptr [rax + r8], 0
	jne .L4aaa5
	and dword ptr [r14 - 140], 0
	and dword ptr [r14 - 80], 0
.L4aaa5:
	and dword ptr [r14 - 56], 0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [r14 - 72], eax
.L4aab4:
	cmp qword ptr [rbp - 96], 0
	je .L4abb6
	mov qword ptr [rbp - 56], rdi
	mov rdi, qword ptr [r14 - 136]
	mov qword ptr [rbp - 48], r8
	mov qword ptr [rbp - 64], rsi
	vzeroupper
	call find_item_table_value
	mov r15, rax
	test rax, rax
	je .L4aaff
	mov edi, dword ptr [r14 - 100]
	cmp dword ptr [r15], edi
	je .L4aaff
	push 1
	pop rsi
	call get_table_object_by_index
	test rax, rax
	je .L4aaff
	mov eax, dword ptr [r14 - 100]
	mov dword ptr [r15], eax
.L4aaff:
	mov rax, qword ptr [r14 - 136]
	mov rcx, qword ptr [r14 - 24]
	cmp qword ptr [rcx + 96], rax
	je .L4ab14
	mov qword ptr [rcx + 96], rax
.L4ab14:
	mov esi, dword ptr [rip + saved_body_slot]
	mov edi, r12d
	call apply_saved_body_values
	mov rcx, qword ptr [rbp - 96]
	mov rax, qword ptr [r14 - 120]
	cmp rax, qword ptr [rcx]
	jne .L4ab46
	mov rdx, qword ptr [rbp - 144]
	lea rax, [rip + soft_swap_stage]
	mov rcx, qword ptr [r14 - 112]
	cmp rcx, qword ptr [rdx]
	je .L4ab4d
.L4ab46:
	lea rax, [rip + soft_swap_reload_stage]
.L4ab4d:
	mov eax, dword ptr [rax]
	cmp dword ptr [rip + is_character_swap_paused], 0
	mov rsi, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 48]
	jne .L4ab6d
	cmp dword ptr [rip + menu_command_code], 0
	je .L4abdb
.L4ab6d:
	and qword ptr [r14 - 52], 0
.L4ab72:
	cmp byte ptr [rip + is_model_change_locked], 0
	jne .L4aba6
	cmp dword ptr [rip + is_redress_pending], 0
	jne .L4aba6
	cmp dword ptr [rip + pending_character_choice], 0
	jne .L4aba6
	cmp dword ptr [rip + outfit_apply_stage], 0
	jne .L4aba6
	mov rax, qword ptr [rip + pending_outfit_item]
	or rax, qword ptr [rip + selected_preview_item]
	je .L4ac19
.L4aba6:
	and qword ptr [r14 - 52], 0
.L4abab:
	mov rax, qword ptr [rip + swap_outfit_table]
	and dword ptr [rax + rbx], 0
.L4abb6:
	add r14, 152
	add r8, 2308
	inc r12d
	add rbx, 544
	add rsi, 8
	add rdi, 4
	jmp .L4a993
.L4abdb:
	cmp dword ptr [r14 - 56], 0
	jne .L4abf8
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [r14 - 72]
	cmp ecx, 300
	ja .L4ab6d
.L4abf8:
	mov ecx, dword ptr [r14 - 48]
	test ecx, ecx
	je .L4ab72
	test eax, eax
	je .L4ab72
	cmp eax, ecx
	jne .L4ab6d
	jmp .L4ab72
.L4ac19:
	mov rdi, qword ptr [rbp - 96]
	call get_entity_from_handle
	cmp dword ptr [r14 - 84], 0
	je .L4aca3
	cmp dword ptr [r14 - 140], 2
	mov rsi, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 48]
	jg .L4acaf
	cmp dword ptr [r14 - 28], 12
	ja .L4acaf
	cmp dword ptr [r14 - 56], 0
	jne .L4acaf
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [r14 - 72]
	cmp ecx, 301
	jb .L4acaf
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [r14 - 92]
	cmp ecx, 91
	setae cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L4acaf
	mov rcx, qword ptr [rax + 32]
	cmp rcx, qword ptr [r14 - 24]
	jne .L4acaf
	mov rdi, rax
	call get_ped_head_item
	cmp eax, dword ptr [r14 - 84]
	mov r8, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 64]
	sete al
	jmp .L4acb1
.L4aca3:
	mov rsi, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 48]
.L4acaf:
	xor eax, eax
.L4acb1:
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [r14 - 96]
	cmp ecx, 44
	ja .L4acc8
	test al, al
	je .L4abb6
.L4acc8:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov edi, NATIVE_REQUEST_MODEL
	lea rsi, [rbp - 160]
	mov dword ptr [r14 - 96], eax
	mov rax, qword ptr [r14 - 128]
	mov qword ptr [rbp - 160], rax
	and qword ptr [rbp - 152], 0
	push 2
	pop rdx
	lea rcx, [rbp - 192]
	call call_native_guarded
	cmp dword ptr [r14 - 56], 0
	jne .L4ad12
	mov edi, r12d
	push 1
	pop rsi
	call merge_swap_outfit_lists
.L4ad12:
	mov rdi, qword ptr [rbp - 96]
	call get_entity_from_handle
	mov r10, rax
	test rax, rax
	je .L4ad29
	mov rdx, qword ptr [r10 + 32]
	jmp .L4ad2b
.L4ad29:
	xor edx, edx
.L4ad2b:
	mov rsi, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 48]
	cmp rdx, qword ptr [rsi]
	je .L4ada6
	mov qword ptr [rsi], rdx
	test rdx, rdx
	je .L4ada6
	test rbx, rbx
	lea rsi, [rip + data_251d57]
	lea rax, [rip + data_25d36b]
	lea rcx, [rip + player_data_24eecc]
	cmove rsi, rax
	cmp rdx, qword ptr [r14 - 24]
	je .L4ad6d
	lea rcx, [rip + aNotTheSwapS]
.L4ad6d:
	mov qword ptr [rbp - 112], r10
	test r15, r15
	je .L4ad7b
	mov r8d, dword ptr [r15]
	jmp .L4ad7e
.L4ad7b:
	xor r8d, r8d
.L4ad7e:
	mov r9d, dword ptr [r14 - 100]
	lea rdi, [rip + aSoftSwapSPlaye]
	xor eax, eax
	mov r15, rdx
	call write_log_line
	mov rsi, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 48]
	mov r10, qword ptr [rbp - 112]
	mov rdx, r15
.L4ada6:
	cmp rdx, qword ptr [r14 - 24]
	je .L4ae0e
	cmp qword ptr [rbp - 128], 0
	jne .L4add5
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	lea rcx, [rbp - 192]
	call call_native_guarded
	vmovaps xmm0, xmmword ptr [rbp - 192]
	vmovaps xmmword ptr [rbp - 128], xmm0
.L4add5:
	lea rdi, [rbp - 128]
	call get_entity_from_handle
	mov rsi, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 48]
	test rax, rax
	je .L4abab
	mov r10, rax
	mov rcx, qword ptr [rax + 32]
	lea rax, [rbp - 120]
	lea r9, [rbp - 128]
	cmp rcx, qword ptr [r14 - 24]
	jne .L4abab
	jmp .L4ae22
.L4ae0e:
	mov rax, qword ptr [rbp - 144]
	mov r9, qword ptr [rbp - 96]
	test r10, r10
	je .L4abab
.L4ae22:
	cmp dword ptr [rdi], 0
	je .L4abab
	mov rcx, qword ptr [rip + swap_outfit_table]
	cmp dword ptr [rcx + rbx], 0
	je .L4ae50
	mov rdx, qword ptr [rcx + rbx + 16]
	cmp rdx, qword ptr [r9]
	jne .L4ae4c
	mov rdx, qword ptr [rcx + rbx + 24]
	cmp rdx, qword ptr [rax]
	je .L4ae50
.L4ae4c:
	and dword ptr [rcx + rbx], 0
.L4ae50:
	cmp dword ptr [rip + data_2d152c], 0
	jne .L4abb6
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .L4abb6
	cmp dword ptr [rip + model_change_stage], 0
	jne .L4abb6
	cmp dword ptr [rip + pending_character_swap_steps], 0
	jne .L4abb6
	cmp dword ptr [rip + soft_swap_stage], 0
	jne .L4abb6
	cmp dword ptr [rip + soft_swap_reload_stage], 0
	jne .L4abb6
	cmp dword ptr [rip + soft_swap_wait_stage], 0
	jne .L4abb6
	mov ecx, dword ptr [rip + outfit_request_countdown]
	or ecx, dword ptr [rip + outfit_apply_stage]
	jne .L4abb6
	cmp dword ptr [rip + menu_command_code], 0
	jne .L4abb6
	mov rcx, qword ptr [r9]
	mov qword ptr [rbp - 112], r10
	mov qword ptr [rbp - 88], rbx
	mov qword ptr [rbp - 136], r9
	cmp qword ptr [r14 - 120], rcx
	jne .L4aeeb
	mov rdx, qword ptr [r14 - 112]
	cmp rdx, qword ptr [rax]
	je .L4af4d
.L4aeeb:
	mov qword ptr [r14 - 120], rcx
	mov rax, qword ptr [rax]
	mov qword ptr [r14 - 112], rax
	and dword ptr [r14 - 140], 0
	and dword ptr [r14 - 80], 0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [r14 - 72], eax
	and dword ptr [r14 - 64], 0
	and dword ptr [r14 - 48], 0
	push 1
	pop rax
	xor ecx, ecx
	cmp dword ptr [r14 - 52], ecx
	jne .L4af41
	xor eax, eax
	cmp dword ptr [rip + is_character_swap_paused], 0
	jne .L4af41
	mov rcx, qword ptr [rip + swap_slot_table]
	mov rdx, qword ptr [rbp - 48]
	xor eax, eax
	cmp dword ptr [rcx + rdx], 0
	setne al
.L4af41:
	mov edi, r12d
	mov dword ptr [r14 - 52], eax
	call clear_swap_record
.L4af4d:
	and dword ptr [rbp - 104], 0
	and dword ptr [rbp - 68], 0
	mov edi, dword ptr [r14 - 88]
	lea rsi, [rbp - 104]
	mov ebx, r12d
	call get_ready_outfit_list
	mov rcx, qword ptr [r14 - 24]
	mov rsi, r13
	mov r15, rax
	mov edi, dword ptr [rcx + 104]
	call get_ready_outfit_list
	mov rdx, qword ptr [r14 - 16]
	mov rcx, r14
	cmp rax, rdx
	je .L4af86
	mov rcx, r13
.L4af86:
	test rdx, rdx
	mov r12, qword ptr [rbp - 112]
	mov edx, dword ptr [rbp - 104]
	mov rsi, r15
	lea r9, [rbp - 72]
	cmove rcx, r13
	and dword ptr [rbp - 76], 0
	and dword ptr [rbp - 72], 0
	mov r13, rax
	mov r8d, dword ptr [rcx]
	mov rcx, rax
	lea rax, [rbp - 76]
	mov rdi, r12
	mov r15d, r8d
	mov dword ptr [rbp - 68], r8d
	push rax
	lea rax, [rbp - 80]
	push rax
	call compare_worn_items
	pop rcx
	pop rdx
	mov rdi, r12
	mov dword ptr [rbp - 100], eax
	call get_ped_head_item
	mov ecx, dword ptr [r14 - 84]
	test ecx, ecx
	setne dl
	cmp eax, ecx
	sete cl
	test dl, cl
	je .L4aff1
	mov dword ptr [rbp - 76], 1
	push 1
	pop r8
	jmp .L4aff5
.L4aff1:
	mov r8d, dword ptr [rbp - 76]
.L4aff5:
	mov ecx, dword ptr [r14 - 56]
	mov r12d, ebx
	test ecx, ecx
	sete dl
	test r8d, r8d
	setne sil
	or sil, dl
	cmp sil, 1
	jne .L4b153
	or ecx, r8d
	jne .L4b03d
	cmp dword ptr [r14 - 52], 0
	mov ecx, dword ptr [rbp - 72]
	setne dl
	test ecx, ecx
	setne sil
	and sil, dl
	cmp sil, 1
	jne .L4b038
	mov dword ptr [r14 - 48], ecx
.L4b038:
	and dword ptr [r14 - 52], 0
.L4b03d:
	mov rcx, qword ptr [rip + swap_outfit_table]
	mov rsi, qword ptr [rbp - 88]
	test r8d, r8d
	setne dl
	cmp dword ptr [rcx + rsi], 0
	sete sil
	or sil, dl
	je .L4b082
	mov r9d, dword ptr [rbp - 72]
	test r8d, r8d
	sete al
	test r9d, r9d
	setne cl
	and cl, al
	cmp cl, 1
	jne .L4b112
	mov ecx, dword ptr [rbp - 80]
	mov dword ptr [r14 - 76], r9d
	jmp .L4b12f
.L4b082:
	mov edx, dword ptr [rip + menu_frame_counter]
	mov rsi, qword ptr [rbp - 88]
	mov r12d, ebx
	sub edx, dword ptr [rcx + rsi + 8]
	cmp edx, 45
	jb .L4b153
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [r14 - 92]
	cmp ecx, 21
	jb .L4b153
	cmp dword ptr [rbp - 100], 0
	je .L4b153
	cmp dword ptr [r14 - 60], 0
	sete cl
	test eax, eax
	setne al
	or al, cl
	cmp al, 1
	jne .L4b153
	mov rsi, qword ptr [rbp - 136]
	mov edi, r12d
	call dress_swap_in_game_clothes
	test eax, eax
	jg .L4b153
	je .L4b16c
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov rax, qword ptr [rip + swap_outfit_table]
	mov rdx, qword ptr [rbp - 88]
	mov r12d, ebx
	sub ecx, dword ptr [rax + rdx + 8]
	lea rdx, [rip + aGivenUpTheirPa]
	cmp ecx, 450
	jbe .L4b153
	jmp .L4b191
.L4b112:
	mov r9d, dword ptr [r14 - 76]
	mov ecx, dword ptr [rbp - 80]
	test r9d, r9d
	jne .L4b12f
	xor r9d, r9d
	test r13, r13
	je .L4b12f
	test r15d, r15d
	je .L4b12f
	mov r9d, dword ptr [r13]
.L4b12f:
	xor eax, eax
	mov rsi, qword ptr [rbp - 136]
	cmp rsi, qword ptr [rbp - 96]
	setne al
	sub rsp, 8
	mov edx, dword ptr [rbp - 100]
	mov r12d, ebx
	mov edi, ebx
	push rax
	call keep_character_look
	pop rax
	pop rcx
.L4b153:
	mov rsi, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 48]
	mov rbx, qword ptr [rbp - 88]
	lea r13, [rbp - 68]
	jmp .L4abb6
.L4b16c:
	mov rax, qword ptr [rip + swap_outfit_table]
	mov rsi, qword ptr [rbp - 88]
	mov r12d, ebx
	mov ecx, dword ptr [rax + rsi + 4]
	lea edx, [rcx + 1]
	mov dword ptr [rax + rsi + 4], edx
	lea rdx, [rip + aRefusedThreeTi]
	cmp ecx, 2
	jl .L4b153
.L4b191:
	mov rdi, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 48]
	and dword ptr [rax + rdi], 0
	test rdi, rdi
	lea rdi, [rip + aSoftSwapSCloth]
	mov eax, dword ptr [rbp - 80]
	mov rcx, qword ptr [rip + swap_slot_table]
	mov dword ptr [rcx + rsi + 8], eax
	lea rsi, [rip + data_251d57]
	lea rax, [rip + data_25d36b]
	cmove rsi, rax
	xor eax, eax
	call write_log_line
	jmp .L4b153
.L4b1d0:
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size soft_swap_character, . - soft_swap_character
.endif

// Returns which of two stored protagonist models a ped has.
.ifndef FROM_C_find_protagonist_model_slot
	.section .text.find_protagonist_model_slot,"ax",@progbits
	.globl find_protagonist_model_slot
	.type find_protagonist_model_slot,@function
find_protagonist_model_slot:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rdi
	call is_valid_pointer
	push -1
	pop rbx
	test eax, eax
	je .Ldd106
	cmp qword ptr [rip + previous_player_ped_handle], 0
	jne .Ldd106
	cmp qword ptr [rip + data_2d1610], 0
	jne .Ldd106
	call is_character_change_running
	test eax, eax
	je .Ldd10d
.Ldd106:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
.Ldd10d:
	mov rdi, r14
	call is_ped_safe_to_use
	test eax, eax
	je .Ldd106
	mov r14, qword ptr [r14 + 32]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Ldd106
	mov rax, qword ptr [rip + local_player_slot_table]
	mov rcx, qword ptr [r14 + 96]
	xor edx, edx
	add rax, 8
.Ldd13a:
	cmp rdx, 2
	je .Ldd106
	cmp rcx, qword ptr [rax - 8]
	jne .Ldd14e
	mov esi, dword ptr [r14 + 104]
	cmp esi, dword ptr [rax]
	je .Ldd157
.Ldd14e:
	inc rdx
	add rax, 12
	jmp .Ldd13a
.Ldd157:
	mov ebx, edx
	jmp .Ldd106
	.size find_protagonist_model_slot, . - find_protagonist_model_slot
.endif

// Unsure: tells whether either of two change states is active.
.ifndef FROM_C_is_character_change_running
	.section .text.is_character_change_running,"ax",@progbits
	.globl is_character_change_running
	.type is_character_change_running,@function
is_character_change_running:
	mov ecx, dword ptr [rip + int_2d1848]
	xor eax, eax
	or ecx, dword ptr [rip + character_swap_records]
	setne al
	ret
	.size is_character_change_running, . - is_character_change_running
.endif

// Gets the handle of the player's ped.
.ifndef FROM_C_get_player_ped
	.section .text.get_player_ped,"ax",@progbits
	.globl get_player_ped
	.type get_player_ped,@function
get_player_ped:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	lea r14, [rbp - 48]
	mov rbx, rdi
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_PLAYER_PED_ID
	xor esi, esi
	xor edx, edx
	mov rcx, r14
	vmovups ymmword ptr [r14], ymm0
	vzeroupper
	call call_native_with_result
	mov rcx, qword ptr [r14]
	mov qword ptr [rbx], rcx
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [rbx + 8], rax
	or rax, rcx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_player_ped, . - get_player_ped
.endif

// Clears the record kept for one swapped character.
.ifndef FROM_C_clear_swap_record
	.section .text.clear_swap_record,"ax",@progbits
	.globl clear_swap_record
	.type clear_swap_record,@function
clear_swap_record:
	mov ecx, edi
	mov rax, qword ptr [rip + swap_record_table]
	vxorps xmm0, xmm0, xmm0
	imul rcx, rcx, 288
	vmovups xmmword ptr [rax + rcx], xmm0
	and qword ptr [rax + rcx + 16], 0
	and dword ptr [rax + rcx + 24], 0
	ret
	.size clear_swap_record, . - clear_swap_record
.endif

// Combines or restores a body's and the story's outfit lists.
.ifndef FROM_C_merge_swap_outfit_lists
	.section .text.merge_swap_outfit_lists,"ax",@progbits
	.globl merge_swap_outfit_lists
	.type merge_swap_outfit_lists,@function
merge_swap_outfit_lists:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov eax, edi
	lea rcx, [rip + character_swap_records]
	mov dword ptr [rbp - 48], edi
	mov r15d, esi
	imul rax, rax, 152
	lea r12, [rcx + rax]
	mov rax, qword ptr [rax + rcx + 120]
	mov edi, dword ptr [rax + 104]
	call find_model_outfit_entry
	mov rbx, rax
	test r15d, r15d
	je .Lebc16
	mov edi, dword ptr [r12 + 56]
	call find_model_outfit_entry
	jmp .Lebc18
.Lebc16:
	xor eax, eax
.Lebc18:
	lea r14, [rbx + 16]
	test rbx, rbx
	mov r13, r14
	cmove r13, rbx
	test r15d, r15d
	jne .Lebc69
	test rbx, rbx
	je .Lebc69
	mov rax, qword ptr [r12 + 128]
	test rax, rax
	je .Lebd69
	cmp qword ptr [r14], rax
	jne .Lebd69
	mov eax, dword ptr [r12 + 144]
	mov dword ptr [rbx + 8], eax
	mov dword ptr [rbx + 12], eax
	mov rax, qword ptr [r12 + 136]
	mov qword ptr [rbx + 16], rax
	jmp .Lebd69
.Lebc69:
	test r15d, r15d
	je .Lebd69
	test rbx, rbx
	je .Lebd69
	test rax, rax
	je .Lebd69
	mov rcx, qword ptr [rbx + 16]
	cmp rcx, qword ptr [r12 + 128]
	je .Lebd69
	cmp rbx, rax
	je .Lebd69
	test rcx, rcx
	je .Lebd69
	mov rsi, qword ptr [rax + 16]
	test rsi, rsi
	je .Lebd69
	mov ecx, dword ptr [rbx + 12]
	test ecx, ecx
	je .Lebd69
	mov edx, dword ptr [rax + 12]
	test edx, edx
	je .Lebd69
	lea r8d, [rdx + rcx]
	cmp r8d, 1023
	ja .Lebd69
	mov edi, r8d
	mov r15, rsi
	shl edi, 5
	push 16
	pop rsi
	mov eax, GAME_CODE_9D0100
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 56], rdx
	mov dword ptr [rbp - 44], r8d
	call rax
	mov rcx, qword ptr [rbp - 64]
	test rax, rax
	je .Lebd69
	mov rsi, r15
	mov rdi, rax
	mov r15, rax
	mov qword ptr [rbp - 72], rsi
	mov rsi, qword ptr [r14]
	mov r14d, ecx
	shl r14d, 5
	mov rdx, r14
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x13,0x43,0xf1,0xff
.else
	.byte 0x67,0xe8,0xee,0x40,0xf1,0xff
.endif
	mov rsi, qword ptr [rbp - 72]
	mov rdi, r15
	mov rdx, qword ptr [rbp - 56]
	shl edx, 5
	add rdi, r14
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xfc,0x42,0xf1,0xff
.else
	.byte 0x67,0xe8,0xd7,0x40,0xf1,0xff
.endif
	mov rdx, qword ptr [rbp - 64]
	mov r8d, dword ptr [rbp - 44]
	mov rcx, rdx
	mov eax, r8d
	mov rdi, rdx
	shl rcx, 5
.Lebd50:
	cmp rdi, rax
	jae .Lebd78
	mov esi, ecx
	inc rdi
	add rcx, 32
	and esi, -32
	and dword ptr [r15 + rsi + 24], 0
	jmp .Lebd50
.Lebd69:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lebd78:
	mov rax, qword ptr [rbx + 16]
	lea rsi, [rip + data_251d57]
	lea rdi, [rip + aSoftSwapSTheBo]
	mov qword ptr [r12 + 136], rax
	mov dword ptr [r12 + 144], edx
	mov qword ptr [r12 + 128], r15
	mov qword ptr [r13], r15
	lea rax, [rip + data_25d36b]
	mov dword ptr [rbx + 12], r8d
	mov dword ptr [rbx + 8], r8d
	cmp dword ptr [rbp - 48], 0
	mov rcx, qword ptr [rbp - 56]
	cmove rsi, rax
	xor eax, eax
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
	.size merge_swap_outfit_lists, . - merge_swap_outfit_lists
.endif

// Writes the stored body values of a character back.
.ifndef FROM_C_apply_saved_body_values
	.section .text.apply_saved_body_values,"ax",@progbits
	.globl apply_saved_body_values
	.type apply_saved_body_values,@function
apply_saved_body_values:
	mov ecx, edi
	lea rdx, [rip + character_swap_records]
	imul rax, rcx, 328
	imul rcx, rcx, 152
	add rax, qword ptr [rip + soft_swap_voice_records]
	mov rcx, qword ptr [rcx + rdx + 120]
	xor edx, edx
.Lebf01:
	movsxd rdi, dword ptr [rax]
	cmp rdx, rdi
	jge .Lebf5f
	movzx r8d, word ptr [rax + 2*rdx + 36]
	mov edi, esi
	bt r8d, 4
	sbb edi, 0
	setle dil
	movzx edi, dil
	shl edi, 7
	add rdi, rax
	mov rdi, qword ptr [rdi + 8*rdx + 72]
	test r8b, 8
	je .Lebf3e
	movzx r9d, word ptr [rax + 2*rdx + 4]
	cmp qword ptr [rcx + r9], rdi
	jne .Lebf56
.Lebf3e:
	test r8b, 4
	je .Lebf5a
	movzx r8d, word ptr [rax + 2*rdx + 4]
	cmp dword ptr [rcx + r8], edi
	je .Lebf5a
	mov dword ptr [rcx + r8], edi
	jmp .Lebf5a
.Lebf56:
	mov qword ptr [rcx + r9], rdi
.Lebf5a:
	inc rdx
	jmp .Lebf01
.Lebf5f:
	ret
	.size apply_saved_body_values, . - apply_saved_body_values
.endif

// Gives a swapped character its look with the game's clothes.
.ifndef FROM_C_dress_swap_in_game_clothes
	.section .text.dress_swap_in_game_clothes,"ax",@progbits
	.globl dress_swap_in_game_clothes
	.type dress_swap_in_game_clothes,@function
dress_swap_in_game_clothes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov ecx, edi
	mov rax, qword ptr [rip + swap_outfit_table]
	mov r13d, edi
	mov rdi, rsi
	mov qword ptr [rbp - 88], rsi
	imul rbx, rcx, 544
	mov qword ptr [rbp - 72], rcx
	lea r15, [rax + rbx + 32]
	mov r12d, dword ptr [r15 - 32]
	call is_not_player_ped
	push 2
	pop rdx
	mov rdi, r15
	mov esi, r12d
	mov ecx, eax
	xor r8d, r8d
	mov qword ptr [rbp - 56], 0
	call load_outfit_items
	test eax, eax
	je .Lec44b
	lea r12, [rbx + 32]
	xor r14d, r14d
.Lec1f3:
	mov rax, qword ptr [rip + swap_outfit_table]
	movsxd rcx, dword ptr [rax + rbx]
	cmp r14, rcx
	jge .Lec230
	add rax, r12
	mov edi, dword ptr [rax + 8*r14]
	call get_item_category_hash
	mov edi, eax
	call get_item_slot_category
	add eax, -3
	xor ecx, ecx
	cmp eax, 2
	mov rax, qword ptr [rbp - 56]
	setb cl
	inc r14
	or eax, ecx
	mov qword ptr [rbp - 56], rax
	jmp .Lec1f3
.Lec230:
	imul rcx, qword ptr [rbp - 72], 2308
	mov dword ptr [rbp - 60], r13d
	xor r11d, r11d
	xor r13d, r13d
	mov qword ptr [rbp - 48], rcx
.Lec246:
	mov rdi, qword ptr [rip + swap_slot_table]
	mov rcx, qword ptr [rbp - 48]
	movsxd r14, r11d
	lea rsi, [rdi + rcx]
	movsxd rcx, dword ptr [rdi + rcx]
	cmp r13, rcx
	jge .Lec31d
	mov edi, dword ptr [rsi + 8*r13 + 12]
	mov qword ptr [rbp - 96], r14
	mov qword ptr [rbp - 80], r11
	call get_item_category_hash
	mov r15d, eax
	test eax, eax
	je .Lec298
	cmp dword ptr [rbp - 56], 0
	mov edi, r15d
	sete r14b
	call get_category_layer_value
	test eax, eax
	setne cl
	or cl, r14b
	jmp .Lec29a
.Lec298:
	mov cl, 1
.Lec29a:
	mov rax, qword ptr [rip + swap_outfit_table]
	xor r14d, r14d
.Lec2a4:
	movsxd rdx, dword ptr [rax + rbx]
	cmp r14, rdx
	jge .Lec2d9
	test cl, 1
	je .Lec2d9
	test r15d, r15d
	je .Lec2d2
	add rax, r12
	mov edi, dword ptr [rax + 8*r14]
	call get_item_category_hash
	cmp eax, r15d
	mov rax, qword ptr [rip + swap_outfit_table]
	setne cl
	jmp .Lec2d4
.Lec2d2:
	mov cl, 1
.Lec2d4:
	inc r14
	jmp .Lec2a4
.Lec2d9:
	test cl, 1
	je .Lec311
	mov rcx, qword ptr [rip + swap_slot_table]
	mov rdx, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 96]
	mov r11, qword ptr [rbp - 80]
	add rdx, rcx
	inc r11d
	mov esi, dword ptr [rdx + 8*r13 + 12]
	mov dword ptr [rcx + 8*rdi + 6936], esi
	mov edx, dword ptr [rdx + 8*r13 + 16]
	mov dword ptr [rcx + 8*rdi + 6940], edx
	jmp .Lec315
.Lec311:
	mov r11, qword ptr [rbp - 80]
.Lec315:
	inc r13
	jmp .Lec246
.Lec31d:
	mov r13d, dword ptr [rbp - 60]
	mov r15, r14
	lea rcx, [rax + rbx + 36]
	add rax, rbx
	lea r8, [rdi + 8*r14 + 6940]
	xor edx, edx
	movabs r9, 4294967296
	shl r15, 32
.Lec344:
	movsxd r10, dword ptr [rax]
	cmp rdx, r10
	jge .Lec373
	lea r10, [r14 + rdx]
	cmp r10, 255
	jge .Lec373
	mov r10d, dword ptr [rcx + 8*rdx - 4]
	add r15, r9
	mov dword ptr [r8 + 8*rdx - 4], r10d
	mov r10d, dword ptr [rcx + 8*rdx]
	mov dword ptr [r8 + 8*rdx], r10d
	inc rdx
	jmp .Lec344
.Lec373:
	mov r12d, r11d
	mov ecx, 256
	add r12, rdx
	mov dword ptr [rdi + 6924], r12d
	mov eax, dword ptr [rsi + 4]
	add rsi, 2052
	mov dword ptr [rdi + 6928], eax
	mov dword ptr [rip + outfit_apply_slot], 3
	add rdi, 8976
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	push -3
	pop rsi
	mov rdi, qword ptr [rbp - 88]
	call apply_outfit_to_ped
	mov dword ptr [rip + outfit_apply_slot], r13d
	test eax, eax
	je .Lec450
	mov rsi, qword ptr [rip + swap_slot_table]
	mov rax, qword ptr [rbp - 48]
	sar r15, 29
	mov rdx, r15
	lea r14, [rsi + rax + 12]
	add rsi, 6936
	mov rdi, r14
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x4d,0x3c,0xf1,0xff
.else
	.byte 0x67,0xe8,0x28,0x3a,0xf1,0xff
.endif
	mov dword ptr [r14 - 12], r12d
	and dword ptr [r14 - 4], 0
	lea rdx, [rip + character_swap_records]
	lea rsi, [rip + data_251d57]
	lea rdi, [rip + aSoftSwapSItsLo]
	mov rax, qword ptr [rip + swap_outfit_table]
	and dword ptr [rax + rbx], 0
	mov dword ptr [rip + kept_look_state], 1
	mov eax, dword ptr [rip + menu_frame_counter]
	imul rcx, qword ptr [rbp - 72], 152
	test r13d, r13d
	mov dword ptr [rcx + rdx + 52], eax
	lea rax, [rip + data_25d36b]
	mov edx, r12d
	cmove rsi, rax
	xor eax, eax
	call write_log_line
	push 1
	jmp .Lec44d
.Lec44b:
	push -1
.Lec44d:
	pop rax
	jmp .Lec452
.Lec450:
	xor eax, eax
.Lec452:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size dress_swap_in_game_clothes, . - dress_swap_in_game_clothes
.endif

// Stores and restores a character's outfit across swaps and game changes.
.ifndef FROM_C_keep_character_look
	.section .text.keep_character_look,"ax",@progbits
	.globl keep_character_look
	.type keep_character_look,@function
keep_character_look:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 232
	mov r15d, edi
	lea r13, [rip + character_swap_records]
	mov dword ptr [rbp - 60], r9d
	mov dword ptr [rbp - 44], edi
	lea r14, [rip + aLockOutfit]
	mov ebx, r8d
	imul rax, r15, 152
	add r13, rax
	cmp edi, 2
	lea rax, [rip + aSoftSwap]
	cmovb r14, rax
	mov eax, dword ptr [rip + int_2e0010]
	mov qword ptr [rbp - 96], r15
	mov qword ptr [rbp - 56], rsi
	test r8d, r8d
	jne .Lec53f
	test eax, eax
	je .Lec53f
	mov rax, qword ptr [rip + swap_slot_table]
	imul rdi, r15, 2308
	mov eax, dword ptr [rax + rdi + 8]
	test eax, eax
	je .Lec6d0
	cmp ecx, eax
	je .Lec6d0
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + last_look_change_frame]
	cmp eax, 301
	jb .Lec6d0
	push 1
	pop rbx
	imul rax, r15, 7
	lea rsi, [rip + aLucia_2]
	lea rdi, [rip + aLockOutfitSThe]
	mov qword ptr [rbp - 120], r13
	mov r13, r14
	mov r14, r15
	mov r12d, ecx
	mov r15d, edx
	add rsi, rax
	xor eax, eax
	call write_log_line
	mov edx, r15d
	mov r15, r14
	mov r14, r13
	mov r13, qword ptr [rbp - 120]
	mov rsi, qword ptr [rbp - 56]
	mov ecx, r12d
.Lec53f:
	cmp dword ptr [rbp - 44], 2
	setae al
	test ebx, ebx
	sete dil
	or dil, al
	jne .Lec5a8
	mov rax, qword ptr [rip + swap_outfit_table]
	imul rdx, r15, 544
	and dword ptr [rax + rdx], 0
	cmp dword ptr [r13 + 88], 0
	jne .Lec585
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [r13 + 72]
	cmp eax, 301
	jb .Lec585
	cmp ecx, dword ptr [r13 + 108]
	jne .Lec91d
.Lec585:
	mov dword ptr [r13 + 108], ecx
	mov eax, dword ptr [r13 + 116]
.Lec58d:
	cmp eax, 13
	jb .Lec5b4
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [r13 + 112]
	cmp eax, 451
	jae .Lec5b4
	jmp .Led32a
.Lec5a8:
	test ebx, ebx
	je .Lec6d0
	mov dword ptr [r13 + 108], ecx
.Lec5b4:
	mov eax, dword ptr [r13 + 4]
	cmp eax, 3
	jl .Lec5db
	mov edx, dword ptr [r13 + 64]
	test edx, edx
	je .Lec766
	cmp edx, ecx
	je .Lec76a
	and dword ptr [r13 + 4], 0
	and dword ptr [r13 + 64], 0
.Lec5db:
	cmp dword ptr [rbp - 44], 1
	ja .Lec9a4
.Lec5e5:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [r13 + 72]
	cmp eax, 301
	jb .Lec9a4
	mov rax, qword ptr [rip + swap_slot_table]
	imul rcx, r15, 2308
	cmp dword ptr [rax + rcx], 0
	je .Lec9a4
	mov rdi, rsi
	call capture_ped_appearance
	mov rsi, qword ptr [rbp - 56]
	test eax, eax
	jle .Lec9a4
	mov ebx, eax
	mov eax, dword ptr [rip + captured_outfit_header]
	mov r12, r14
	lea rsi, [rbp - 240]
	mov qword ptr [rsi], rax
	push 1
	pop rdx
	lea rcx, [rbp - 192]
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	call call_native_guarded
	mov rax, r15
	mov r14d, ebx
	xor r15d, r15d
	imul rbx, rax, 544
.Lec65f:
	mov rax, qword ptr [rip + swap_outfit_table]
	mov ecx, dword ptr [rax + rbx]
	cmp r14, r15
	je .Lec957
	cmp ecx, 64
	jge .Lec957
	mov rax, qword ptr [rip + outfit_work_buffer]
	mov edi, dword ptr [rax + 8*r15]
	call get_item_category_hash
	test eax, eax
	je .Lec6cb
	mov edi, eax
	call get_category_layer_value
	test eax, eax
	jne .Lec6cb
	mov rdx, qword ptr [rip + swap_outfit_table]
	mov rax, qword ptr [rip + outfit_work_buffer]
	mov ecx, dword ptr [rax + 8*r15]
	movsxd rdi, dword ptr [rdx + rbx]
	lea rsi, [rdx + rbx]
	mov dword ptr [rsi + 8*rdi + 32], ecx
	movsxd rcx, dword ptr [rdx + rbx]
	mov eax, dword ptr [rax + 8*r15 + 4]
	lea edi, [rcx + 1]
	mov dword ptr [rdx + rbx], edi
	mov dword ptr [rsi + 8*rcx + 36], eax
.Lec6cb:
	inc r15
	jmp .Lec65f
.Lec6d0:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [r13 + 52]
	cmp eax, 451
	jb .Lec6eb
	and dword ptr [r13 + 4], 0
	and dword ptr [r13 + 64], 0
.Lec6eb:
	test edx, edx
	je .Led32a
	mov rax, qword ptr [rip + swap_slot_table]
	imul r12, r15, 2308
	cmp ecx, dword ptr [rax + r12 + 8]
	je .Led32a
	cmp dword ptr [rbp - 44], 1
	ja .Lec7e2
	mov rdi, rsi
	mov qword ptr [rbp - 72], r12
	mov r12d, edx
	mov ebx, ecx
	call get_entity_from_handle
	mov rdi, rax
	call get_ped_head_item
	test eax, eax
	je .Lec93a
	mov edx, r12d
	mov rsi, qword ptr [rbp - 56]
	mov r12, qword ptr [rbp - 72]
	mov ecx, ebx
	mov dword ptr [r13 + 84], 1
.Lec74c:
	cmp dword ptr [r13 + 76], ecx
	jne .Lec7d9
	cmp dword ptr [r13 + 80], 2
	jbe .Lec7e2
	jmp .Led32a
.Lec766:
	mov dword ptr [r13 + 64], ecx
.Lec76a:
	cmp dword ptr [rbp - 44], 1
	ja .Led32a
	cmp dword ptr [r13 + 88], 0
	jne .Led32a
	cmp dword ptr [r13 + 92], 2
	jne .Led32a
	cmp eax, 3
	setne al
	cmp dword ptr [rbp - 60], 0
	sete cl
	or cl, al
	jne .Led32a
	mov eax, dword ptr [rbp - 60]
	cmp dword ptr [r13 + 96], eax
	jne .Led32a
	imul rax, r15, 7
	lea rsi, [rip + aLucia_2]
	lea rdi, [rip + aSoftSwapSFinal]
	mov dword ptr [r13 + 92], 1
	add rsi, rax
	xor eax, eax
	call write_log_line
	mov rsi, qword ptr [rbp - 56]
	jmp .Lec5e5
.Lec7d9:
	mov dword ptr [r13 + 76], ecx
	and dword ptr [r13 + 80], 0
.Lec7e2:
	vxorps xmm0, xmm0, xmm0
	mov rdi, rsi
	mov dword ptr [rbp - 88], edx
	mov dword ptr [rbp - 104], ecx
	vmovups ymmword ptr [rbp - 240], ymm0
	vzeroupper
	call capture_ped_appearance
	mov ebx, eax
	test eax, eax
	jle .Led300
	mov eax, dword ptr [rip + captured_outfit_header]
	mov rdi, qword ptr [rip + ped_appearance_data]
	mov qword ptr [rbp - 136], r14
	lea r14, [rbp - 200]
	mov esi, ebx
	mov qword ptr [r14], rax
	call save_outfit_tag_maps
	mov dword ptr [rbp - 80], eax
	push 1
	pop rdx
	lea rcx, [rbp - 240]
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	mov rsi, r14
	call call_native_guarded
	cmp dword ptr [rbp - 44], 1
	mov r14d, ebx
	mov dword ptr [rbp - 48], ebx
	mov qword ptr [rbp - 120], r13
	ja .Lec913
	mov eax, dword ptr [r13 + 96]
	test rax, rax
	je .Led022
	cmp dword ptr [rip + is_character_swap_paused], 0
	mov rcx, qword ptr [rip + swap_slot_table]
	mov rdx, qword ptr [rbp - 56]
	jne .Led038
	mov edx, dword ptr [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	xor r8d, r8d
	mov rsi, qword ptr [rip + outfit_work_buffer]
	vmovups ymmword ptr [rbp - 192], ymm0
	cmp dword ptr [rcx + r12], edx
	lea rdx, [rcx + r12]
	sete r8b
	xor edi, edi
	push 1
	pop rbx
.Lec8ab:
	test r8d, r8d
	je .Led02b
	cmp rdi, r14
	jae .Led02b
	xor r8d, r8d
.Lec8c0:
	cmp r14, r8
	je .Lec8f6
	mov r9d, r8d
	shr r9d, 5
	mov r10d, dword ptr [rbp + 4*r9 - 192]
	bt r10d, r8d
	jb .Lec8f1
	mov r11d, dword ptr [rdx + 8*rdi + 12]
	cmp r11d, dword ptr [rsi + 8*r8]
	jne .Lec8f1
	mov r11d, dword ptr [rdx + 8*rdi + 16]
	cmp r11d, dword ptr [rsi + 8*r8 + 4]
	je .Lec8fe
.Lec8f1:
	inc r8
	jmp .Lec8c0
.Lec8f6:
	xor r8d, r8d
.Lec8f9:
	inc rdi
	jmp .Lec8ab
.Lec8fe:
	shlx r8d, ebx, r8d
	or r10d, r8d
	mov r8d, ebx
	mov dword ptr [rbp + 4*r9 - 192], r10d
	jmp .Lec8f9
.Lec913:
	and dword ptr [r13 + 96], 0
	jmp .Led048
.Lec91d:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [r13 + 112]
	cmp eax, 450
	jbe .Lecffb
	push 1
	pop rax
	jmp .Led001
.Lec93a:
	cmp dword ptr [r13 + 84], 0
	mov edx, r12d
	mov rsi, qword ptr [rbp - 56]
	mov r12, qword ptr [rbp - 72]
	mov ecx, ebx
	je .Lec74c
	jmp .Led32a
.Lec957:
	mov r14, qword ptr [rbp - 56]
	lea rdi, [rip + aSSTheGameSClot]
	mov rsi, r12
	mov rdx, qword ptr [r14]
	mov qword ptr [rax + rbx + 16], rdx
	mov rdx, qword ptr [r14 + 8]
	mov qword ptr [rax + rbx + 24], rdx
	mov edx, dword ptr [rip + menu_frame_counter]
	mov r15, qword ptr [rbp - 96]
	mov dword ptr [rax + rbx + 8], edx
	and dword ptr [rax + rbx + 4], 0
	imul rax, r15, 7
	lea rdx, [rip + aLucia_2]
	add rdx, rax
	xor eax, eax
	call write_log_line
	mov rsi, r14
	mov r14, r12
.Lec9a4:
	imul r12, r15, 288
	add r12, qword ptr [rip + swap_record_table]
	cmp dword ptr [rip + is_character_swap_paused], 0
	je .Lec9d5
	imul rax, r15, 2308
	mov rcx, qword ptr [rip + swap_slot_table]
	cmp dword ptr [rcx + rax], 0
	setg al
	mov dword ptr [rbp - 80], eax
	jmp .Lec9dc
.Lec9d5:
	mov dword ptr [rbp - 80], 0
.Lec9dc:
	mov rax, qword ptr [r12]
	cmp rax, qword ptr [rsi]
	jne .Lec9f0
	mov rax, qword ptr [r12 + 8]
	cmp rax, qword ptr [rsi + 8]
	je .Leca0c
.Lec9f0:
	mov edi, dword ptr [rbp - 44]
	call clear_swap_record
	mov rsi, qword ptr [rbp - 56]
	mov rax, qword ptr [rsi]
	mov qword ptr [r12], rax
	mov rax, qword ptr [rsi + 8]
	mov qword ptr [r12 + 8], rax
.Leca0c:
	cmp dword ptr [rbp - 60], 0
	mov ecx, dword ptr [rbp - 80]
	mov qword ptr [rbp - 72], r12
	mov qword ptr [rbp - 136], r14
	sete al
	xor cl, 1
	or cl, al
	jne .Lecae6
	mov rdi, rsi
	call get_entity_from_handle
	test rax, rax
	je .Leca3f
	mov r14, qword ptr [rax + 32]
	jmp .Leca42
.Leca3f:
	xor r14d, r14d
.Leca42:
	mov rdi, qword ptr [rbp - 56]
	call select_outfit_base_slot
	mov eax, dword ptr [rip + active_outfit_base_slot]
	lea r15, [rip + outfit_base_slots]
	lea rbx, [rip + aKeepLookNoBase]
	imul r12, rax, 96
	cmp dword ptr [r12 + r15 + 12], 0
	je .Lecac9
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lecac9
	add r15, r12
	mov eax, dword ptr [r14 + 104]
	mov r14, qword ptr [rbp - 136]
	mov r12, qword ptr [rbp - 72]
	cmp qword ptr [r15], rax
	jne .Lecacd
	add r15, 80
	mov rdi, r15
	call is_appearance_asset_ready
	mov r15, qword ptr [rbp - 96]
	mov rsi, qword ptr [rbp - 56]
	mov cl, 1
	mov dword ptr [rbp - 80], ecx
	test eax, eax
	jne .Lecae6
	mov eax, dword ptr [r12 + 20]
	lea ecx, [rax + 1]
	mov dword ptr [r12 + 20], ecx
	cmp eax, 6
	jae .Led368
	push -1
	pop rbx
	jmp .Lece1d
.Lecac9:
	mov r12, qword ptr [rbp - 72]
.Lecacd:
	mov rdi, rbx
	xor eax, eax
	mov dword ptr [rbp - 80], 0
	call write_log_line
	mov r15, qword ptr [rbp - 96]
	mov rsi, qword ptr [rbp - 56]
.Lecae6:
	and dword ptr [r12 + 20], 0
	mov rdi, rsi
	mov qword ptr [rbp - 120], r13
	mov rsi, qword ptr [rip + worn_item_buffer]
	call read_worn_items
	mov ecx, eax
	mov dword ptr [rbp - 48], 0
	sar ecx, 31
	andn r12d, ecx, eax
	imul rax, r15, 2308
	xor r15d, r15d
	mov qword ptr [rbp - 112], rax
	add rax, 16
	mov qword ptr [rbp - 88], rax
.Lecb26:
	cmp r15, r12
	je .Lecc19
	mov rax, qword ptr [rip + worn_item_buffer]
	mov r13, r15
	shl r13, 4
	mov ebx, dword ptr [rax + r13 + 8]
	mov edi, ebx
	call find_item_info_record
	test rax, rax
	je .Lecbc0
	test byte ptr [rax + 19], 1
	mov r14, rax
	jne .Lecbc0
	mov edi, ebx
	call get_category_layer_value
	test eax, eax
	jne .Lecbc0
	movzx eax, byte ptr [r14 + 18]
	or eax, 4
	cmp eax, 6
	jne .Lecba0
.Lecb6f:
	cmp dword ptr [rbp - 48], 31
	jg .Lecbc0
	mov rax, qword ptr [rip + worn_item_buffer]
	mov esi, dword ptr [rbp - 48]
	lea rdi, [rip + kept_look_item_pairs]
	mov ecx, dword ptr [rax + r13]
	movsxd rdx, esi
	inc esi
	mov dword ptr [rbp - 48], esi
	mov dword ptr [rdi + 8*rdx], ecx
	mov eax, dword ptr [rax + r13 + 4]
	mov dword ptr [rdi + 8*rdx + 4], eax
	jmp .Lecc11
.Lecba0:
	cmp ebx, 2391325918
	je .Lecb6f
	cmp ebx, 4173030846
	je .Lecb6f
	cmp ebx, 1214179380
	je .Lecb6f
	cmp ebx, 595955150
	je .Lecb6f
.Lecbc0:
	cmp byte ptr [rbp - 80], 0
	je .Lecc11
	mov rax, qword ptr [rip + worn_item_buffer]
	cmp dword ptr [rax + r13 + 8], 2253063086
	jne .Lecc11
	mov rcx, qword ptr [rip + swap_slot_table]
	mov rdx, qword ptr [rbp - 112]
	add rax, r13
	mov edx, dword ptr [rcx + rdx]
	add rcx, qword ptr [rbp - 88]
	mov esi, edx
	sar esi, 31
	andn edx, esi, edx
	xor esi, esi
.Lecbf9:
	cmp rdx, rsi
	je .Lecc11
	mov edi, dword ptr [rcx + 8*rsi - 4]
	cmp edi, dword ptr [rax]
	jne .Lecc0c
	mov edi, dword ptr [rax + 4]
	mov dword ptr [rcx + 8*rsi], edi
.Lecc0c:
	inc rsi
	jmp .Lecbf9
.Lecc11:
	inc r15
	jmp .Lecb26
.Lecc19:
	cmp byte ptr [rbp - 80], 0
	mov r13, qword ptr [rbp - 120]
	mov r15, qword ptr [rbp - 96]
	mov r12, qword ptr [rbp - 72]
	je .Lecdea
	mov rax, qword ptr [rip + swap_slot_table]
	mov rcx, qword ptr [rbp - 112]
	cmp dword ptr [rbp - 44], 2
	mov edx, dword ptr [rax + rcx]
	lea rsi, [rax + rcx]
	je .Lecc53
	cmp dword ptr [r12 + 24], 0
	je .Lecfbf
.Lecc53:
	mov qword ptr [rbp - 152], rsi
	lea r14, [rsi + 12]
	mov esi, edx
	lea rcx, [r12 + 28]
	mov edi, dword ptr [r12 + 16]
	xor ebx, ebx
	mov qword ptr [rbp - 144], 0
	sar esi, 31
	mov qword ptr [rbp - 88], rcx
	andn ecx, esi, edx
	mov rsi, qword ptr [rbp - 112]
	xor edx, edx
	mov qword ptr [rbp - 104], rcx
	mov dword ptr [rbp - 128], edi
	lea r13, [rsi + rax + 16]
.Lecc95:
	cmp qword ptr [rbp - 104], rbx
	je .Leccfa
	mov r15d, dword ptr [r13 + 8*rbx - 4]
	mov rdi, qword ptr [rbp - 88]
	mov esi, dword ptr [rbp - 128]
	mov r12d, edx
	mov edx, r15d
	call do_pairs_contain_item
	test eax, eax
	je .Lecccc
	mov esi, dword ptr [rbp - 48]
	lea rdi, [rip + kept_look_item_pairs]
	mov edx, r15d
	call do_pairs_contain_item
	test eax, eax
	je .Lecce2
.Lecccc:
	movsxd rax, r12d
	mov dword ptr [r14 + 8*rax], r15d
	lea edx, [rax + 1]
	mov ecx, dword ptr [r13 + 8*rbx]
	mov dword ptr [r14 + 8*rax + 4], ecx
	jmp .Leccf5
.Lecce2:
	mov rax, qword ptr [rbp - 144]
	mov edx, r12d
	inc eax
	mov qword ptr [rbp - 144], rax
.Leccf5:
	inc rbx
	jmp .Lecc95
.Leccfa:
	mov ecx, dword ptr [rbp - 48]
	mov r12, qword ptr [rbp - 72]
	xor r13d, r13d
	mov qword ptr [rbp - 112], 0
	mov eax, ecx
	sar eax, 31
	andn eax, eax, ecx
	mov qword ptr [rbp - 104], rax
.Lecd1a:
	cmp qword ptr [rbp - 104], r13
	je .Lecda4
	cmp edx, 254
	jg .Lecda4
	lea rax, [rip + kept_look_item_pairs]
	cmp dword ptr [rbp - 44], 1
	mov r12d, dword ptr [rax + 8*r13]
	ja .Lecd5a
	mov rdi, qword ptr [rbp - 88]
	mov esi, dword ptr [rbp - 128]
	mov ebx, edx
	mov edx, r12d
	call do_pairs_contain_item
	mov edx, ebx
	test eax, eax
	je .Lecd5a
	mov r12, qword ptr [rbp - 72]
	jmp .Lecd9c
.Lecd5a:
	mov rdi, r14
	mov r15d, edx
	mov esi, edx
	mov edx, r12d
	mov rbx, r14
	call do_pairs_contain_item
	test eax, eax
	jne .Lecd95
	movsxd rax, r15d
	lea rcx, [rip + kept_look_item_pairs]
	inc r15d
	mov dword ptr [rbx + 8*rax], r12d
	mov ecx, dword ptr [rcx + 8*r13 + 4]
	mov dword ptr [rbx + 8*rax + 4], ecx
	mov rax, qword ptr [rbp - 112]
	inc eax
	mov qword ptr [rbp - 112], rax
.Lecd95:
	mov r12, qword ptr [rbp - 72]
	mov edx, r15d
.Lecd9c:
	inc r13
	jmp .Lecd1a
.Lecda4:
	mov rax, qword ptr [rbp - 144]
	mov r9, qword ptr [rbp - 112]
	mov r13, qword ptr [rbp - 120]
	mov r15, qword ptr [rbp - 96]
	mov rsi, qword ptr [rbp - 152]
	shl eax, 8
	or r9d, eax
.Lecdc4:
	mov dword ptr [rsi], edx
	mov esi, dword ptr [rbp - 44]
	movzx r8d, r9b
	lea rdi, [rip + aKeepLookDGameL]
	xor eax, eax
	sar r9d, 8
	mov ecx, dword ptr [r12 + 16]
	mov dword ptr [rsp], edx
	mov edx, dword ptr [rbp - 48]
	call write_log_line
.Lecdea:
	lea rdi, [r12 + 28]
	lea rsi, [rip + kept_look_item_pairs]
	mov ecx, 256
	movzx ebx, byte ptr [rbp - 80]
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov eax, dword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	mov r14, qword ptr [rbp - 136]
	mov dword ptr [r12 + 16], eax
	mov dword ptr [r12 + 24], 1
.Lece1d:
	cmp dword ptr [rbp - 44], 1
	ja .Lece39
	test ebx, ebx
	je .Lece39
	mov rax, qword ptr [rip + swap_outfit_table]
	imul rcx, r15, 544
	and dword ptr [rax + rcx], 0
.Lece39:
	test ebx, ebx
	js .Lecf26
	mov ecx, dword ptr [rbp - 44]
	inc dword ptr [r13 + 4]
	mov dword ptr [rip + outfit_apply_slot], ecx
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [r13 + 52], eax
	cmp ecx, 1
	ja .Lecec1
	mov rax, qword ptr [rip + swap_outfit_table]
	imul rcx, r15, 544
	cmp dword ptr [rax + rcx], 0
	je .Lecec1
	mov eax, dword ptr [rip + active_outfit_base_slot]
	lea rdi, [rip + outfit_base_slots]
	imul rax, rax, 96
	cmp dword ptr [rax + rdi + 12], 0
	je .Lecec1
	mov rcx, qword ptr [r13 + 120]
	add rdi, rax
	mov eax, dword ptr [rcx + 104]
	cmp qword ptr [rdi], rax
	jne .Lecec1
	add rdi, 80
	call is_appearance_asset_ready
	mov rsi, qword ptr [rbp - 56]
	test eax, eax
	je .Lecec1
	mov edi, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 56]
	call dress_swap_in_game_clothes
	mov rsi, qword ptr [rbp - 56]
	test eax, eax
	jg .Led32a
.Lecec1:
	cmp dword ptr [rbp - 60], 0
	je .Lececb
	test ebx, ebx
	je .Lecf3f
.Lececb:
	mov rax, qword ptr [rip + swap_slot_table]
	imul rbx, r15, 2308
	cmp dword ptr [rax + rbx], 0
	je .Lecf35
	mov rdi, rsi
	push -3
	pop rsi
	call apply_outfit_to_ped
	test eax, eax
	je .Lecf35
	imul rax, r15, 7
	lea rdx, [rip + aLucia_2]
	mov dword ptr [rip + kept_look_state], 1
	lea rdi, [rip + aSSProtagonistG]
	mov rsi, r14
	add rdx, rax
	mov rax, qword ptr [rip + swap_slot_table]
	mov ecx, dword ptr [rax + rbx]
	xor eax, eax
	call write_log_line
	jmp .Lecfe3
.Lecf26:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [r13 + 52], eax
	jmp .Led32a
.Lecf35:
	cmp dword ptr [rbp - 60], 0
	je .Lecfc7
.Lecf3f:
	mov eax, dword ptr [rbp + 16]
	lea rdx, [rip + soft_swap_reload_stage]
	mov esi, dword ptr [rbp - 60]
	lea rdi, [rip + aSSProtagonistG_0]
	mov ecx, eax
	xor ecx, 1
	test eax, eax
	lea rax, [rip + soft_swap_stage]
	cmove rdx, rax
	imul rax, r15, 7
	mov dword ptr [rip + is_look_reapply_allowed], ecx
	mov ecx, esi
	mov dword ptr [rdx], esi
	lea rdx, [rip + aLucia_2]
	mov rsi, r14
	add rdx, rax
	xor eax, eax
	call write_log_line
	cmp dword ptr [rbp - 44], 1
	ja .Lecfe3
	cmp dword ptr [r13 + 92], 0
	je .Lecfe3
	mov rax, qword ptr [rip + swap_slot_table]
	imul rcx, r15, 2308
	cmp dword ptr [rax + rcx], 0
	je .Lecfe3
	cmp dword ptr [rip + is_character_swap_paused], 0
	jne .Lecfe3
	mov eax, dword ptr [rbp - 60]
	mov dword ptr [r13 + 96], eax
	and qword ptr [r13 + 100], 0
	jmp .Lecfe3
.Lecfbf:
	xor r9d, r9d
	jmp .Lecdc4
.Lecfc7:
	dec dword ptr [r13 + 4]
	cmp dword ptr [rbp - 44], 1
	ja .Lecfe3
	mov rax, qword ptr [rip + swap_outfit_table]
	imul rcx, r15, 544
	and dword ptr [rax + rcx], 0
.Lecfe3:
	mov rax, qword ptr [rip + swap_slot_table]
	imul rcx, r15, 2308
	and dword ptr [rax + rcx + 8], 0
	jmp .Led32a
.Lecffb:
	mov eax, dword ptr [r13 + 116]
	inc eax
.Led001:
	mov dword ptr [r13 + 116], eax
	mov edx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [r13 + 112], edx
	and dword ptr [r13 + 4], 0
	and dword ptr [r13 + 64], 0
	mov dword ptr [r13 + 108], ecx
	jmp .Lec58d
.Led022:
	mov rcx, qword ptr [rip + swap_slot_table]
	jmp .Led034
.Led02b:
	test r8d, r8d
	je .Led374
.Led034:
	mov rdx, qword ptr [rbp - 56]
.Led038:
	and dword ptr [r13 + 96], 0
	cmp dword ptr [rcx + r12], 0
	je .Led33f
.Led048:
	xor ebx, ebx
.Led04a:
	mov eax, dword ptr [rbp - 80]
	sub eax, dword ptr [rbp - 48]
	lea r13, [r12 + 16]
	xor r15d, r15d
	mov dword ptr [rbp - 80], eax
.Led05b:
	cmp r14, r15
	je .Led0ee
	mov rax, qword ptr [rip + outfit_work_buffer]
	cmp dword ptr [rbp - 44], 0
	mov rsi, qword ptr [rip + swap_slot_table]
	mov edx, dword ptr [rax + 8*r15]
	setne cl
	add rsi, r13
	mov dword ptr [rsi + 8*r15 - 4], edx
	mov edx, dword ptr [rax + 8*r15 + 4]
	mov dword ptr [rsi + 8*r15], edx
	cmp dword ptr [rip + is_look_keeping_requested], 0
	sete dl
	or cl, bl
	or cl, dl
	test cl, 1
	jne .Led0e6
	mov edi, dword ptr [rax + 8*r15]
	vzeroupper
	call get_item_category_hash
	cmp eax, 2253063086
	je .Led0bb
	cmp eax, 2210157834
	jne .Led0e6
.Led0bb:
	xor ecx, ecx
	cmp eax, 2210157834
	mov rax, qword ptr [rip + outfit_work_buffer]
	movsxd rdx, dword ptr [rip + is_look_keeping_requested]
	lea rsi, [rip + player_data_2e0020]
	sete cl
	mov eax, dword ptr [rax + 8*r15]
	lea rdx, [rsi + 8*rdx]
	mov dword ptr [rdx + 4*rcx - 8], eax
.Led0e6:
	inc r15
	jmp .Led05b
.Led0ee:
	mov r13d, dword ptr [rbp - 80]
	mov rax, qword ptr [rip + swap_slot_table]
	mov r15d, dword ptr [rbp - 48]
	mov ecx, 0
	cmp r13d, 33
	lea rdi, [rax + r12 + 2052]
	cmovl ecx, r13d
	mov dword ptr [rdi - 2052], r15d
	shl r14, 3
	mov dword ptr [rdi - 2048], ecx
	movsxd rdx, ecx
	add r14, qword ptr [rip + outfit_work_buffer]
	shl rdx, 3
	mov rsi, r14
	vzeroupper
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xfa,0x2e,0xf1,0xff
.else
	.byte 0x67,0xe8,0xd5,0x2c,0xf1,0xff
.endif
	imul rax, qword ptr [rbp - 96], 7
	mov rsi, qword ptr [rbp - 136]
	mov r8d, dword ptr [rbp - 88]
	lea rdx, [rip + aLucia_2]
	lea rdi, [rip + aSSLookStoredDI]
	mov ecx, r15d
	mov r9d, r13d
	add rdx, rax
	xor eax, eax
	call write_log_line
	test bl, bl
	je .Led2f9
	mov r14d, dword ptr [rbp - 44]
	mov eax, 3495461279
	mov ecx, 120274932
	lea rsi, [rbp - 256]
	vxorps xmm0, xmm0, xmm0
	lea rbx, [rbp - 192]
	vmovups ymmword ptr [rbx], ymm0
	test r14d, r14d
	cmove rcx, rax
	mov qword ptr [rsi], rcx
	and qword ptr [rsi + 8], 0
	push 2
	pop rdx
	mov edi, NATIVE_GET_ACTIVE_PERSCHAR_OUTFIT_HASH
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov esi, dword ptr [rbx]
	mov edi, r14d
	call get_ped_wardrobe_container
	mov qword ptr [rbp - 72], r12
	test rax, rax
	je .Led209
	mov ecx, dword ptr [rax + 76]
	mov r15, qword ptr [rip + swap_outfit_table]
	test ecx, ecx
	je .Led210
	cmp ecx, 60
	push 60
	pop rdx
	mov r12, qword ptr [rbp - 96]
	cmovl edx, ecx
	mov rsi, qword ptr [rax + 80]
	mov dword ptr [rbp - 88], edx
	movsxd rdx, edx
	shl rdx, 3
	imul rcx, r12, 544
	lea rdi, [r15 + rcx + 32]
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x30,0x2e,0xf1,0xff
.else
	.byte 0x67,0xe8,0x0b,0x2c,0xf1,0xff
.endif
	jmp .Led21b
.Led209:
	mov r15, qword ptr [rip + swap_outfit_table]
.Led210:
	mov r12, qword ptr [rbp - 96]
	mov dword ptr [rbp - 88], 0
.Led21b:
	movsxd r13, dword ptr [rip + is_look_keeping_requested]
	lea rax, [rip + player_data_2e0020]
	mov r14, qword ptr [rip + swap_slot_table]
	lea rbx, [rax + 8*r13 - 8]
	mov rax, qword ptr [rbp - 72]
	lea rcx, [r14 + rax + 12]
	add r14, rax
	mov qword ptr [rbp - 80], rcx
	imul rcx, r12, 544
	xor r12d, r12d
	add rcx, r15
	mov qword ptr [rbp - 128], rcx
	mov rcx, qword ptr [rbp - 56]
.Led25a:
	cmp dword ptr [rbp - 44], 0
	jne .Led2ac
	cmp r12, 1
	ja .Led2ac
	test r13d, r13d
	je .Led2ac
	mov r15d, dword ptr [rbx + 4*r12]
	test r15d, r15d
	je .Led2a7
	mov esi, dword ptr [r14]
	mov rdi, qword ptr [rbp - 80]
	mov edx, r15d
	call do_pairs_contain_item
	test eax, eax
	jne .Led2a3
	mov ecx, dword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 128]
	movsxd rax, ecx
	inc ecx
	mov dword ptr [rdx + 8*rax + 32], r15d
	mov dword ptr [rbp - 88], ecx
	mov dword ptr [rdx + 8*rax + 36], 1155669136
.Led2a3:
	mov rcx, qword ptr [rbp - 56]
.Led2a7:
	inc r12
	jmp .Led25a
.Led2ac:
	mov edx, dword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 128]
	lea rdi, [rip + aSoftSwapSTheSa]
	mov dword ptr [rsi], edx
	mov eax, dword ptr [rip + menu_frame_counter]
	and dword ptr [rsi + 4], 0
	cmp dword ptr [rbp - 44], 0
	mov dword ptr [rsi + 8], eax
	mov rax, qword ptr [rcx]
	mov qword ptr [rsi + 16], rax
	mov rax, qword ptr [rcx + 8]
	mov qword ptr [rsi + 24], rax
	lea rax, [rip + data_25d36b]
	lea rsi, [rip + data_251d57]
	cmove rsi, rax
	xor eax, eax
	call write_log_line
	mov r12, qword ptr [rbp - 72]
.Led2f9:
	mov r13, qword ptr [rbp - 120]
	mov ebx, dword ptr [rbp - 48]
.Led300:
	cmp dword ptr [rbp - 44], 2
	setae al
	test ebx, ebx
	setg cl
	or cl, al
	jne .Led316
	inc dword ptr [r13 + 80]
	jmp .Led32a
.Led316:
	mov rax, qword ptr [rip + swap_slot_table]
	mov ecx, dword ptr [rbp - 104]
	mov dword ptr [rax + r12 + 8], ecx
	and dword ptr [r13 + 80], 0
.Led32a:
	add rsp, 232
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.Led33f:
	mov bl, 1
	mov rax, qword ptr [rdx]
	cmp rax, qword ptr [rip + previous_player_ped_handle]
	jne .Led04a
	mov rax, qword ptr [rbp - 56]
	mov rax, qword ptr [rax + 8]
	cmp rax, qword ptr [rip + data_2d1610]
	setne bl
	jmp .Led04a
.Led368:
	lea rbx, [rip + aKeepLookTheBas]
	jmp .Lecacd
.Led374:
	mov ecx, dword ptr [rip + active_outfit_base_slot]
	lea rdi, [rip + outfit_base_slots]
	mov esi, dword ptr [rbp - 104]
	imul rdx, rcx, 96
	cmp dword ptr [rdx + rdi + 12], 0
	je .Led428
	mov rcx, qword ptr [r13 + 120]
	add rdi, rdx
	mov ecx, dword ptr [rcx + 104]
	cmp qword ptr [rdi], rcx
	jne .Led428
	shl rcx, 32
	or rcx, rax
	cmp qword ptr [rdi + 80], rcx
	jne .Led428
	add rdi, 80
	vzeroupper
	call is_appearance_asset_ready
	mov esi, dword ptr [rbp - 104]
	test eax, eax
	je .Led428
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rip + outfit_apply_slot], eax
	push -3
	pop rsi
	mov rdi, qword ptr [rbp - 56]
	call apply_outfit_to_ped
	test eax, eax
	je .Led470
	mov dword ptr [rip + kept_look_state], 1
	lea rsi, [rip + aLucia_2]
	lea rdi, [rip + aSoftSwapSPreLo]
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [r13 + 52], eax
	imul rax, r15, 7
	and dword ptr [r13 + 96], 0
	add rsi, rax
	mov rax, qword ptr [rip + swap_slot_table]
	mov edx, dword ptr [rax + r12]
	xor eax, eax
	call write_log_line
	jmp .Led32a
.Led428:
	mov eax, dword ptr [r13 + 100]
	inc eax
	mov dword ptr [r13 + 100], eax
	cmp eax, 6
	jb .Led32a
.Led43b:
	mov rax, qword ptr [rip + swap_slot_table]
	and dword ptr [r13 + 96], 0
	lea rdi, [rip + aSoftSwapSPreLo_0]
	mov dword ptr [rax + r12 + 8], esi
	imul rax, r15, 7
	lea rsi, [rip + aLucia_2]
	add rsi, rax
	xor eax, eax
	vzeroupper
	call write_log_line
	jmp .Led32a
.Led470:
	mov eax, dword ptr [r13 + 104]
	mov esi, dword ptr [rbp - 104]
	inc eax
	mov dword ptr [r13 + 104], eax
	cmp eax, 3
	jb .Led32a
	jmp .Led43b
	.size keep_character_look, . - keep_character_look
.endif

// Gets the player's ped and its coordinates.
.ifndef FROM_C_get_player_position
	.section .text.get_player_position,"ax",@progbits
	.globl get_player_position
	.type get_player_position,@function
get_player_position:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 64
	mov rbx, rsi
	mov r14, rdi
	call get_player_ped
	test rax, rax
	je .Lee373
	vmovups xmm0, xmmword ptr [r14]
	lea rsi, [rbp - 48]
	lea r14, [rbp - 80]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 16], 1
	vmovups ymmword ptr [r14], ymm0
	push 3
	pop rdx
	mov edi, NATIVE_GET_ENTITY_COORDS
	mov rcx, r14
	vzeroupper
	call call_native_guarded
	vmovss xmm0, dword ptr [r14 + 8]
	vmovsd xmm1, qword ptr [r14]
	vmovsd qword ptr [rbx], xmm1
	vmovss dword ptr [rbx + 8], xmm0
	push 1
	pop rax
	jmp .Lee375
.Lee373:
	xor eax, eax
.Lee375:
	add rsp, 64
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_player_position, . - get_player_position
.endif

// Makes a ped unhurtable and saves what it was before.
.ifndef FROM_C_protect_ped_from_harm
	.section .text.protect_ped_from_harm,"ax",@progbits
	.globl protect_ped_from_harm
	.type protect_ped_from_harm,@function
protect_ped_from_harm:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	mov rbx, rdi
	mov edi, dword ptr [rdi + 16]
	mov eax, GAME_CODE_11A4EB0
	mov dword ptr [rbp - 44], ecx
	mov r12d, edx
	mov r15, rsi
	call rax
	mov edi, dword ptr [rbx + 16]
	mov qword ptr [rbp - 56], rax
	mov eax, GAME_CODE_9F3320
	call rax
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	test eax, eax
	je .Lf11d7
	mov r13, qword ptr [r14 + 32]
	jmp .Lf11da
.Lf11d7:
	xor r13d, r13d
.Lf11da:
	mov r14, qword ptr [rbp - 56]
	mov dword ptr [rbp - 48], r12d
	mov qword ptr [rbp - 152], r13
	test r12d, r12d
	je .Lf1252
	mov rdi, r14
	mov qword ptr [rbp - 136], r15
	call is_valid_pointer
	mov rdi, r13
	mov r15d, eax
	call is_valid_pointer
	mov rcx, r14
	mov r14d, eax
	mov qword ptr [rbp - 144], r15
	lea eax, [r15 + 2*r14]
	mov byte ptr [rbx + 53], al
	test r15d, r15d
	je .Lf1235
	mov eax, dword ptr [rcx + 16]
	mov dword ptr [rbx + 20], eax
	mov eax, dword ptr [rcx + 20]
	mov dword ptr [rbx + 24], eax
	mov rax, qword ptr [rcx + 24]
	mov qword ptr [rbx + 40], rax
.Lf1235:
	mov rdi, qword ptr [rbp - 136]
	call get_ped_weapon_value
	mov dword ptr [rbx + 28], eax
	test r14d, r14d
	je .Lf1263
	mov eax, dword ptr [r13 + 180]
	jmp .Lf1266
.Lf1252:
	mov rdi, r14
	call is_valid_pointer
	mov r15d, dword ptr [rbp - 44]
	jmp .Lf1303
.Lf1263:
	push 6
	pop rax
.Lf1266:
	mov r13, rbx
	mov dword ptr [rbx + 48], eax
	lea r12, [rip + player_data_268446]
	xor ebx, ebx
	lea r14, [rbp - 96]
	xor r15d, r15d
.Lf127c:
	movabs rax, 627065227316
	mov eax, dword ptr [rax]
	shr al, 7
	movzx eax, al
	lea rax, [rax + rax + 4]
	cmp rax, rbx
	jbe .Lf12ed
	vmovups xmm0, xmmword ptr [r13]
	movzx eax, word ptr [r12]
	mov edi, NATIVE_GET_PED_CONFIG_FLAG
	lea rsi, [rbp - 128]
	vmovaps xmmword ptr [rbp - 128], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 112], rax
	vmovups ymmword ptr [rbp - 96], ymm0
	push 3
	pop rdx
	mov rcx, r14
	vzeroupper
	call call_native_guarded
	cmp rbx, 4
	setae al
	xor al, byte ptr [rbp - 96]
	add r12, 2
	movzx eax, al
	and eax, 1
	shlx eax, eax, ebx
	inc rbx
	or r15b, al
	jmp .Lf127c
.Lf12ed:
	mov byte ptr [r13 + 52], r15b
	mov r15d, dword ptr [rbp - 44]
	mov r14, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 144]
	mov rbx, r13
.Lf1303:
	test eax, eax
	je .Lf1378
	movzx eax, word ptr [r14 + 16]
	test ax, 4095
	jne .Lf1320
	cmp dword ptr [r14 + 20], 0
	jne .Lf1320
	cmp qword ptr [r14 + 24], 0
	je .Lf1378
.Lf1320:
	vmovups xmm0, xmmword ptr [rbx]
	mov r12, r14
	lea r14, [rbp - 96]
	vmovaps xmmword ptr [r14], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [r14 + 16], xmm0
	push 4
	pop rdx
	lea r13, [rbp - 128]
	mov edi, NATIVE_SET_ENTITY_PROOFS
	mov rsi, r14
	mov rcx, r13
	call call_native_guarded
	mov qword ptr [r14 + 16], 1
	push 3
	pop rdx
	mov edi, NATIVE_SET_ENTITY_CAN_BE_DAMAGED
	mov rsi, r14
	mov rcx, r13
	call call_native_guarded
	and dword ptr [r12 + 20], 0
	and qword ptr [r12 + 24], 0
.Lf1378:
	mov r14, qword ptr [rbp - 152]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lf13b2
	cmp dword ptr [r14 + 180], 5
	jg .Lf13b2
	vmovups xmm0, xmmword ptr [rbx]
	lea rsi, [rbp - 96]
	vmovaps xmmword ptr [rsi], xmm0
	push 2
	pop rdx
	lea rcx, [rbp - 128]
	mov edi, NATIVE_RESET_PED_MENTAL_STATE
	call call_native_guarded
.Lf13b2:
	movzx esi, byte ptr [rbx + 52]
	mov rdi, rbx
	xor edx, edx
	call set_ped_protection_flags
	mov r13d, dword ptr [rbp - 48]
	test r15d, r15d
	je .Lf13db
.Lf13c9:
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf13db:
	cmp dword ptr [rip + player_protection_mode], 0
	je .Lf14a3
	mov eax, dword ptr [rbx + 36]
	or eax, r13d
	je .Lf14a3
	lea r14, [rbp - 224]
	vxorps xmm0, xmm0, xmm0
	lea r15, [rbp - 192]
	mov edi, NATIVE_PLAYER_PED_ID
	xor esi, esi
	xor edx, edx
	mov rcx, r14
	vmovups ymmword ptr [r14], ymm0
	vmovups ymmword ptr [r15], ymm0
	vzeroupper
	call call_native_guarded
	vmovaps xmm0, xmmword ptr [r14]
	vmovups xmm1, xmmword ptr [rbx]
	lea rsi, [rbp - 96]
	vmovaps xmmword ptr [rsi + 16], xmm1
	vmovaps xmmword ptr [rsi], xmm0
	push 4
	pop rdx
	mov edi, NATIVE_GET_RELATIONSHIP_BETWEEN_PEDS
	mov rcx, r15
	call call_native_guarded
	cmp dword ptr [r15], 2
	ja .Lf14a3
	vmovups xmm0, xmmword ptr [rbx]
	lea r14, [rbp - 128]
	lea rsi, [rbp - 96]
	and qword ptr [r14], 0
	vmovaps xmmword ptr [rsi], xmm0
	push 2
	pop rdx
	mov edi, NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH
	mov rcx, r14
	call call_native_guarded
	mov ecx, dword ptr [r14]
	mov eax, dword ptr [rip + player_protection_mode]
	cmp eax, ecx
	je .Lf14a3
	cmp dword ptr [rbx + 36], 0
	jne .Lf148a
	mov dword ptr [rbx + 36], ecx
.Lf148a:
	lea rsi, [rbp - 96]
	mov qword ptr [rsi + 16], rax
	push 3
	pop rdx
	lea rcx, [rbp - 128]
	mov edi, NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH
	call call_native_guarded
.Lf14a3:
	test r13d, r13d
	je .Lf13c9
	cmp dword ptr [rip + player_int_2e0ddc], 0
	je .Lf13c9
	vxorps xmm0, xmm0, xmm0
	lea r14, [rbp - 224]
	lea rsi, [rbp - 96]
	vmovups ymmword ptr [r14], ymm0
	vmovups ymmword ptr [rbp - 192], ymm0
	vmovups xmm0, xmmword ptr [rbx]
	vmovaps xmmword ptr [rsi], xmm0
	push 2
	pop rdx
	mov edi, NATIVE_GET_PERSCHAR_INDEX_FROM_PED_INDEX
	mov rcx, r14
	vzeroupper
	call call_native_guarded
	mov rax, qword ptr [r14]
	mov rcx, qword ptr [r14 + 8]
	mov rdx, rax
	or rdx, rcx
	je .Lf13c9
	lea rsi, [rbp - 96]
	mov qword ptr [rsi], rax
	mov qword ptr [rsi + 8], rcx
	push 2
	pop rdx
	lea r14, [rbp - 192]
	mov edi, NATIVE_GET_PERSCHAR_INFO_HASH
	mov rcx, r14
	call call_native_guarded
	mov rax, qword ptr [r14]
	test eax, eax
	je .Lf13c9
	mov ecx, eax
	lea rsi, [rbp - 96]
	mov dword ptr [rbx + 32], eax
	mov qword ptr [rsi], rcx
	mov qword ptr [rsi + 8], 1
	push 2
	pop rdx
	lea rcx, [rbp - 128]
	mov edi, NATIVE_SET_PERSCHAR_CAN_BE_KILLED
	call call_native_guarded
	mov esi, dword ptr [rbx + 32]
	lea rdi, [rip + aHurtProtectedS]
	xor eax, eax
	call write_log_line
	jmp .Lf13c9
	.size protect_ped_from_harm, . - protect_ped_from_harm
.endif

// Restores the protection settings saved for a ped.
.ifndef FROM_C_remove_ped_protection
	.section .text.remove_ped_protection,"ax",@progbits
	.globl remove_ped_protection
	.type remove_ped_protection,@function
remove_ped_protection:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 64
	mov rbx, rdi
	call get_entity_from_handle
	test rax, rax
	je .Lf18d2
	mov edi, dword ptr [rax + 156]
	mov r15, rax
	cmp edi, dword ptr [rbx + 16]
	jne .Lf18d2
	mov eax, GAME_CODE_11A4EB0
	call rax
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	test eax, eax
	je .Lf1869
	test byte ptr [rbx + 53], 1
	je .Lf1869
	mov r12d, dword ptr [rbx + 20]
	test r12b, 16
	je .Lf1856
	cmp dword ptr [rbx + 28], 0
	je .Lf1856
	mov rdi, r15
	call get_ped_weapon_value
	mov ecx, r12d
	and ecx, -17
	test eax, eax
	cmove r12d, ecx
.Lf1856:
	mov dword ptr [r14 + 16], r12d
	mov eax, dword ptr [rbx + 24]
	mov dword ptr [r14 + 20], eax
	mov rax, qword ptr [rbx + 40]
	mov qword ptr [r14 + 24], rax
.Lf1869:
	test byte ptr [rbx + 53], 2
	je .Lf189a
	movsxd rax, dword ptr [rbx + 48]
	cmp rax, 5
	jg .Lf189a
	vmovups xmm0, xmmword ptr [rbx]
	lea rsi, [rbp - 96]
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], rax
	push 3
	pop rdx
	lea rcx, [rbp - 64]
	mov edi, NATIVE_SET_PED_MIN_INJURY_LEVEL
	call call_native_guarded
.Lf189a:
	movzx esi, byte ptr [rbx + 52]
	push 1
	pop rdx
	mov rdi, rbx
	call set_ped_protection_flags
	mov eax, dword ptr [rbx + 36]
	test rax, rax
	je .Lf18d2
	vmovups xmm0, xmmword ptr [rbx]
	lea rsi, [rbp - 96]
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], rax
	push 3
	pop rdx
	lea rcx, [rbp - 64]
	mov edi, NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH
	call call_native_guarded
.Lf18d2:
	mov eax, dword ptr [rbx + 32]
	test rax, rax
	je .Lf18f7
	lea rsi, [rbp - 96]
	mov qword ptr [rsi], rax
	and qword ptr [rsi + 8], 0
	push 2
	pop rdx
	lea rcx, [rbp - 64]
	mov edi, NATIVE_SET_PERSCHAR_CAN_BE_KILLED
	call call_native_guarded
.Lf18f7:
	push 56
	pop rdx
	mov rdi, rbx
	xor esi, esi
	call memset
	add rsp, 64
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size remove_ped_protection, . - remove_ped_protection
.endif

// Sets or clears six ped config flags.
.ifndef FROM_C_set_ped_protection_flags
	.section .text.set_ped_protection_flags,"ax",@progbits
	.globl set_ped_protection_flags
	.type set_ped_protection_flags,@function
set_ped_protection_flags:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov ebx, edx
	mov r14d, esi
	mov r15, rdi
	lea r13, [rip + player_data_268446]
	xor r12d, r12d
.Lf1934:
	cmp r12, 6
	je .Lf1985
	vmovups xmm0, xmmword ptr [r15]
	movzx eax, word ptr [r13]
	vmovaps xmmword ptr [rbp - 80], xmm0
	mov qword ptr [rbp - 64], rax
	xor eax, eax
	cmp r12, 4
	setae al
	xor ecx, ecx
	cmp ebx, eax
	setne cl
	bt r14d, r12d
	mov qword ptr [rbp - 56], rcx
	jae .Lf197c
	mov edi, NATIVE_SET_PED_CONFIG_FLAG
	lea rsi, [rbp - 80]
	push 4
	pop rdx
	lea rcx, [rbp - 112]
	call call_native_guarded
.Lf197c:
	inc r12
	add r13, 2
	jmp .Lf1934
.Lf1985:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size set_ped_protection_flags, . - set_ped_protection_flags
.endif

// Returns the player's forward direction on the ground.
.ifndef FROM_C_get_player_facing_direction
	.section .text.get_player_facing_direction,"ax",@progbits
	.globl get_player_facing_direction
	.type get_player_facing_direction,@function
get_player_facing_direction:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	je .Lf8538
	vmovsd xmm0, qword ptr [rcx + 80]
	vmovss xmm2, dword ptr [rip + int_2403c8]
	vmulps xmm1, xmm0, xmm0
	vmovshdup xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm1, xmm1, xmm1
	vucomiss xmm2, xmm1
	ja .Lf8538
	vbroadcastss xmm1, xmm1
	vdivps xmm0, xmm0, xmm1
	vmovlps qword ptr [rbx], xmm0
	push 1
	pop rax
.Lf8538:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_player_facing_direction, . - get_player_facing_direction
.endif

// Makes another ped the player.
.ifndef FROM_C_take_over_ped
	.section .text.take_over_ped,"ax",@progbits
	.globl take_over_ped
	.type take_over_ped,@function
take_over_ped:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 112
	and qword ptr [rbp - 80], 0
	mov r14d, esi
	mov rbx, rdi
	vmovups xmm0, xmmword ptr [rdi]
	vmovups xmmword ptr [rbp - 72], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbp - 56], xmm0
	and qword ptr [rbp - 40], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 112], ymm0
	vzeroupper
	call get_entity_from_handle
	mov rdi, rax
	call can_take_over_ped
	xor r15d, r15d
	test eax, eax
	je .Lf8e34
	mov rdi, rbx
	call get_model_hash_by_handle
	mov rdi, rax
	call is_model_allowed
	test eax, eax
	jne .Lf8e34
	lea rsi, [rbp - 80]
	push 6
	pop rdx
	lea r12, [rbp - 112]
	mov edi, NATIVE_CHANGE_PLAYER_TO_PED
	mov rcx, r12
	call call_native_guarded
	cmp qword ptr [r12], 0
	je .Lf8e34
	vmovups xmm0, xmmword ptr [rbx]
	lea rsi, [rbp - 144]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rsi + 16], xmm0
	push 4
	pop rdx
	lea rcx, [rbp - 112]
	mov edi, NATIVE_CLEAR_PED_TASKS_IMMEDIATELY
	call call_native_guarded
	mov eax, dword ptr [rip + menu_frame_counter]
	vmovdqu xmm0, xmmword ptr [rip + target_player_ped_handle]
	vpxor xmm0, xmm0, xmmword ptr [rip + previous_player_ped_handle]
	add eax, 60
	mov dword ptr [rip + ped_takeover_until_frame], eax
	vptest xmm0, xmm0
	sete r15b
	je .Lf8d6f
	lea rdi, [rip + target_player_ped_handle]
	call get_model_hash_by_handle
	mov rcx, qword ptr [rip + local_player_slot_table]
	cmp rax, qword ptr [rcx]
	je .Lf8d3b
	lea rdi, [rip + target_player_ped_handle]
	call get_model_hash_by_handle
	mov rcx, qword ptr [rip + local_player_slot_table]
	cmp rax, qword ptr [rcx + 12]
	jne .Lf8d4e
.Lf8d3b:
	lea rdi, [rip + target_player_ped_handle]
	call get_model_hash_by_handle
	mov qword ptr [rip + target_ped_model_hash], rax
.Lf8d4e:
	lea rdi, [rip + new_player_ped_handle]
	call get_entity_from_handle
	test rax, rax
	jne .Lf8d6f
	vmovdqu xmm0, xmmword ptr [rip + target_player_ped_handle]
	vmovdqu xmmword ptr [rip + new_player_ped_handle], xmm0
.Lf8d6f:
	vmovss xmm0, dword ptr [rip + player_saved_position]
	vmovss xmm1, dword ptr [rip + data_2d1634]
	vmovss xmm2, dword ptr [rip + player_int_2d1638]
	vmovss xmm3, dword ptr [rip + int_2408bc]
	mov rdi, rbx
	call set_entity_position
	mov rcx, qword ptr [rip + previous_player_ped_handle]
	mov rax, qword ptr [rip + data_2d1610]
	mov rdx, rcx
	or rdx, rax
	je .Lf8dc4
	cmp rcx, qword ptr [rbx]
	jne .Lf8db8
	cmp rax, qword ptr [rbx + 8]
	je .Lf8dc4
.Lf8db8:
	lea rdi, [rip + previous_player_ped_handle]
	call delete_entity_by_handle
.Lf8dc4:
	test r15b, r15b
	jne .Lf8e0e
	lea rdi, [rip + target_player_ped_handle]
	call get_entity_from_handle
	test rax, rax
	je .Lf8e0e
	vmovss xmm0, dword ptr [rip + player_saved_position]
	vmovss xmm1, dword ptr [rip + data_2d1634]
	vmovss xmm2, dword ptr [rip + player_int_2d1638]
	vmovss xmm3, dword ptr [rip + int_2408bc]
	lea rdi, [rip + target_player_ped_handle]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ff68]
	call set_entity_position
.Lf8e0e:
	test r14d, r14d
	je .Lf8e28
	mov rax, qword ptr [rbx]
	mov qword ptr [rip + previous_player_ped_handle], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rip + data_2d1610], rax
.Lf8e28:
	push 3
	pop rdi
	call play_ui_sound
	push 1
	pop r15
.Lf8e34:
	mov eax, r15d
	add rsp, 112
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size take_over_ped, . - take_over_ped
.endif

// Checks that a ped can become the player.
.ifndef FROM_C_can_take_over_ped
	.section .text.can_take_over_ped,"ax",@progbits
	.globl can_take_over_ped
	.type can_take_over_ped,@function
can_take_over_ped:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	test rdi, rdi
	je .Lf93c6
	mov r14d, dword ptr [rdi + 156]
	call is_ped_safe_to_use
	test eax, eax
	je .Lf93c6
	mov eax, GAME_CODE_A2F170
	mov edi, r14d
	call rax
	test rax, rax
	je .Lf93c6
	mov eax, GAME_CODE_4788D0
	mov edi, r14d
	call rax
	xor ebx, ebx
	test rax, rax
	setne bl
.Lf93c6:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size can_take_over_ped, . - can_take_over_ped
.endif

// Returns the protagonist slot of a ped, unless a button overrides it.
.ifndef FROM_C_get_protagonist_slot_choice
	.section .text.get_protagonist_slot_choice,"ax",@progbits
	.globl get_protagonist_slot_choice
	.type get_protagonist_slot_choice,@function
get_protagonist_slot_choice:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	call find_protagonist_model_slot
	test eax, eax
	js .Lf958a
	mov ebx, eax
	push 16
	pop rdi
	call take_button_press
	neg eax
	sbb eax, eax
	or eax, ebx
	jmp .Lf958d
.Lf958a:
	push -1
	pop rax
.Lf958d:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_protagonist_slot_choice, . - get_protagonist_slot_choice
.endif

// Returns whether a ped is the first or second protagonist or neither.
.ifndef FROM_C_get_protagonist_index
	.section .text.get_protagonist_index,"ax",@progbits
	.globl get_protagonist_index
	.type get_protagonist_index,@function
get_protagonist_index:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call is_valid_pointer
	mov ecx, eax
	push -1
	pop rax
	test ecx, ecx
	je .Lfa760
	mov ecx, dword ptr [rbx + 104]
	test ecx, ecx
	je .Lfa760
	mov rdx, qword ptr [rip + local_player_slot_table]
	xor eax, eax
	cmp ecx, dword ptr [rdx + 8]
	je .Lfa760
	xor eax, eax
	cmp ecx, dword ptr [rdx + 20]
	sete al
	lea eax, [rax + rax - 1]
.Lfa760:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_protagonist_index, . - get_protagonist_index
.endif

// Reads two stats of a selected group and bumps the menu revision when they change.
.ifndef FROM_C_update_stat_group_counter
	.section .text.update_stat_group_counter,"ax",@progbits
	.globl update_stat_group_counter
	.type update_stat_group_counter,@function
update_stat_group_counter:
	movsxd rcx, edi
	lea rax, [rip + data_240ed0]
	mov dword ptr [rip + int_2ca7d8], edi
	movzx eax, word ptr [rax + 2*rcx]
	mov dword ptr [rip + int_2ca7dc], eax
	mov eax, 4294967295
	mov dword ptr [rip + int_2ca7e0], esi
	mov qword ptr [rip + long_2ca7e8], rax
	mov dword ptr [rip + int_2ca7f0], 2139081118
	cmp ecx, 2
	jb .Lfddef
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	imul rax, rcx, 24
	mov qword ptr [rbp - 48], rcx
	lea rcx, [rip + pointer_222c50]
	xor r12d, r12d
	xor ebx, ebx
	xor r13d, r13d
	add rcx, rax
	mov qword ptr [rbp - 56], rcx
	push 2
	pop r15
.Lfdd61:
	cmp rbx, 2
	je .Lfddba
	mov rax, qword ptr [rbp - 56]
	mov r14d, dword ptr [rax + 4*rbx + 12]
	test r14, r14
	je .Lfddba
	and qword ptr [rsp], 0
	mov edi, NATIVE_COLLECTABLE_CATEGORY_GET_NUM_FOUND
	mov esi, r15d
	mov rdx, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	and qword ptr [rsp], 0
	mov edi, NATIVE_COLLECTABLE_CATEGORY_GET_COUNT
	mov esi, r15d
	mov rdx, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	add r12d, eax
	call call_native_with_arguments
	add r13d, eax
	inc rbx
	jmp .Lfdd61
.Lfddba:
	mov rcx, qword ptr [rbp - 48]
	lea rax, [rip + stat_group_counters]
	cmp r12d, dword ptr [rax + 8*rcx]
	jne .Lfddd2
	cmp r13d, dword ptr [rax + 8*rcx + 4]
	je .Lfdde1
.Lfddd2:
	mov dword ptr [rax + 8*rcx], r12d
	mov dword ptr [rax + 8*rcx + 4], r13d
	inc dword ptr [rip + game_native_call_count]
.Lfdde1:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.Lfddef:
	ret
	.size update_stat_group_counter, . - update_stat_group_counter
.endif

// Stores the soft swap status text and redraws.
.ifndef FROM_C_set_soft_swap_status
	.section .text.set_soft_swap_status,"ax",@progbits
	.globl set_soft_swap_status
	.type set_soft_swap_status,@function
set_soft_swap_status:
	push rbp
	mov rbp, rsp
	mov rdx, rdi
	lea rdi, [rip + soft_swap_status_text]
	lea rsi, [rip + soft_swap_status_size]
	call copy_utf8_string
	inc dword ptr [rip + game_native_call_count]
	pop rbp
	ret
	.size set_soft_swap_status, . - set_soft_swap_status
.endif

// Turns off the soft swap to Lucia or Jason and restores what it changed.
.ifndef FROM_C_undo_soft_character_swap
	.section .text.undo_soft_character_swap,"ax",@progbits
	.globl undo_soft_character_swap
	.type undo_soft_character_swap,@function
undo_soft_character_swap:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r12d, edi
	mov ebx, edi
	lea r14, [rip + character_swap_records]
	imul r15, r12, 152
	call clear_swap_record
	mov rax, qword ptr [rip + swap_outfit_table]
	imul rcx, r12, 544
	and dword ptr [rax + rcx], 0
	cmp dword ptr [r15 + r14], 0
	je .Lfe415
	mov edi, ebx
	xor esi, esi
	add r14, r15
	call merge_swap_outfit_lists
	push 2
	pop rsi
	mov edi, ebx
	call apply_saved_body_values
	mov rdi, qword ptr [r14 + 8]
	mov rsi, qword ptr [r14 + 16]
	mov edx, dword ptr [r14 + 40]
	mov rcx, qword ptr [r14 + 120]
	call restore_soft_swap_model_map
	and dword ptr [r14], 0
	mov edi, ebx
	call publish_soft_swap_state
	mov rsi, qword ptr [r14 + 16]
	mov edi, NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED
	call call_native_one_argument
	test ebx, ebx
	lea rax, [rip + data_25d36b]
	lea rsi, [rip + data_251d57]
	lea rbx, [rip + aJasonOffLoadYo]
	lea rdi, [rip + aSoftSwapOffS]
	cmove rsi, rax
	lea rax, [rip + aLuciaOffLoadYo]
	cmove rbx, rax
	xor eax, eax
	call write_log_line
	jmp .Lfe43e
.Lfe415:
	test ebx, ebx
	lea rax, [rip + data_25d36b]
	lea rsi, [rip + data_251d57]
	lea rdi, [rip + aSoftSwapOffSWa]
	cmove rsi, rax
	xor eax, eax
	call write_log_line
	lea rbx, [rip + aOffWasNotOn]
.Lfe43e:
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp set_soft_swap_status
	.size undo_soft_character_swap, . - undo_soft_character_swap
.endif

// Returns the text naming the current swapped model: Mandy, Vicky or a model.
.ifndef FROM_C_get_swapped_model_name
	.section .text.get_swapped_model_name,"ax",@progbits
	.globl get_swapped_model_name
	.type get_swapped_model_name,@function
get_swapped_model_name:
	movabs rax, 627065227336
	mov eax, dword ptr [rax]
	lea ecx, [rax - 4]
	cmp ecx, -3
	jae .Lfeff8
	xor eax, eax
	ret
.Lfeff8:
	cmp eax, 2
	lea rcx, [rip + aVicky]
	lea rdx, [rip + player_data_253d83]
	lea rdi, [rip + aMandy]
	cmove rdx, rcx
	cmp eax, 1
	cmovne rdi, rdx
	jmp translate_text
	.size get_swapped_model_name, . - get_swapped_model_name
.endif

// Restores the model map value and model info field changed by a soft swap.
.ifndef FROM_C_restore_soft_swap_model_map
	.section .text.restore_soft_swap_model_map,"ax",@progbits
	.globl restore_soft_swap_model_map
	.type restore_soft_swap_model_map,@function
restore_soft_swap_model_map:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rcx
	mov r12d, edx
	mov r14, rsi
	mov r15, rdi
	call find_item_table_value
	mov r13, rax
	test rax, rax
	je .Lff04d
	mov edx, dword ptr [r13]
	jmp .Lff04f
.Lff04d:
	xor edx, edx
.Lff04f:
	mov ecx, r12d
	test rbx, rbx
	je .Lff05d
	mov r9, qword ptr [rbx + 96]
	jmp .Lff060
.Lff05d:
	xor r9d, r9d
.Lff060:
	lea rdi, [rip + aSoftSwapUndoMa]
	mov rsi, r13
	mov r8, rbx
	xor eax, eax
	mov qword ptr [rsp], r14
	call write_log_line
	test r13, r13
	je .Lff081
	mov dword ptr [r13], r12d
.Lff081:
	test rbx, rbx
	je .Lff09c
	cmp qword ptr [rbx + 96], r15
	jne .Lff09c
	mov rdi, rbx
	call get_protagonist_index
	test eax, eax
	jns .Lff09c
	mov qword ptr [rbx + 96], r14
.Lff09c:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size restore_soft_swap_model_map, . - restore_soft_swap_model_map
.endif

// Swaps the protagonist's model and voice to the other one through model info edits.
.ifndef FROM_C_apply_soft_character_swap
	.section .text.apply_soft_character_swap,"ax",@progbits
	.globl apply_soft_character_swap
	.type apply_soft_character_swap,@function
apply_soft_character_swap:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov ebx, edi
	mov dword ptr [rbp - 48], r8d
	mov qword ptr [rbp - 64], rcx
	mov r13, rdx
	mov rdx, qword ptr [rip + swap_outfit_table]
	lea r12, [rip + character_swap_records]
	vxorps xmm0, xmm0, xmm0
	mov r14, rsi
	imul r15, rbx, 152
	imul rcx, rbx, 544
	vmovups ymmword ptr [r15 + r12 + 120], ymm0
	vmovups ymmword ptr [r15 + r12 + 96], ymm0
	vmovups ymmword ptr [r15 + r12 + 64], ymm0
	vmovups ymmword ptr [r15 + r12 + 32], ymm0
	vmovups ymmword ptr [r15 + r12], ymm0
	and dword ptr [rdx + rcx], 0
	lea rax, [r12 + r15]
	mov qword ptr [rbp - 104], rax
	mov dword ptr [rbp - 52], edi
	vzeroupper
	call clear_swap_record
	mov rax, qword ptr [rip + local_player_slot_table]
	imul rcx, rbx, 12
	mov qword ptr [rbp - 96], r14
	mov rsi, qword ptr [rbp - 64]
	mov edi, dword ptr [rbp - 48]
	mov qword ptr [rbp - 48], r13
	mov rdx, qword ptr [rax + rcx]
	mov qword ptr [r15 + r12 + 8], rdx
	mov qword ptr [r15 + r12 + 16], r14
	mov edx, dword ptr [rsi + 92]
	mov dword ptr [r15 + r12 + 40], edx
	mov edx, dword ptr [r13 + 92]
	mov dword ptr [r15 + r12 + 44], edx
	mov qword ptr [r15 + r12 + 120], r13
	mov dword ptr [r15 + r12], 1
	mov rdx, qword ptr [rip + swap_slot_table]
	mov eax, dword ptr [rax + rcx + 8]
	imul rcx, rbx, 2308
	mov dword ptr [r15 + r12 + 56], eax
	mov dword ptr [r15 + r12 + 60], edi
	and dword ptr [rdx + rcx], 0
	and dword ptr [rdx + rcx + 8], 0
	imul r15, rbx, 328
	mov rcx, qword ptr [rip + soft_swap_voice_records]
	and dword ptr [rcx + r15], 0
	cmp rsi, r13
	je .Lff553
	mov qword ptr [rbp - 88], r15
	add rcx, r15
	mov eax, 3495461279
	mov r15d, 120274932
	mov rbx, -GAME_B410000
	mov rsi, -GAME_B3FFFF8
	mov r12d, dword ptr [rbp - 52]
	mov r13, rcx
	test r12d, r12d
	cmove r15d, eax
	xor r14d, r14d
	xor eax, eax
.Lff4b1:
	cmp r14, 1016
	ja .Lff56a
	cmp eax, 6
	jge .Lff600
	xor ecx, ecx
	test r14b, 4
	jne .Lff4f8
	mov rdx, qword ptr [rbp - 64]
	mov rdx, qword ptr [rdx + r14]
	add rdx, rbx
	cmp rdx, 131071
	ja .Lff4f8
	mov rcx, qword ptr [rbp - 48]
	mov rcx, qword ptr [rcx + r14]
	add rcx, rsi
	cmp rcx, 262152
	setb cl
.Lff4f8:
	mov edx, r14d
	and edx, 1012
	cmp edx, 96
	je .Lff54a
	mov rdx, qword ptr [rbp - 64]
	cmp dword ptr [rdx + r14], r15d
	sete dl
	cmp r14, 380
	je .Lff521
	or dl, cl
	test dl, 1
	je .Lff54a
.Lff521:
	mov rsi, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 48]
	movzx eax, cl
	mov rdi, r13
	mov ecx, r14d
	lea r8d, [4*rax + 4]
	call patch_voice_info_field
	mov eax, dword ptr [r13]
	mov rsi, -GAME_B3FFFF8
.Lff54a:
	add r14, 4
	jmp .Lff4b1
.Lff553:
	lea rdi, [rip + aSoftSwapVoiceT]
	xor eax, eax
	call write_log_line
	mov r12d, dword ptr [rbp - 52]
	jmp .Lff652
.Lff56a:
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx + 612]
	test eax, eax
	jne .Lff617
	mov esi, r15d
	lea rdi, [rip + aSoftSwapVoiceP]
	xor eax, eax
	mov dword ptr [rbp - 68], ecx
	mov qword ptr [rbp - 80], r13
	call write_log_line
	lea r13, [rip + player_data_25d8b2]
	lea rbx, [rip + player_data_25d77b]
	lea r14, [rip + aSXXXXX]
	xor r15d, r15d
.Lff5ac:
	cmp r15, 511
	ja .Lff60c
	xor r12d, r12d
.Lff5b8:
	cmp r12d, 2
	je .Lff5fa
	test r12d, r12d
	mov rax, qword ptr [rbp - 48]
	mov rsi, rbx
	mov rdi, r14
	mov rdx, r15
	cmove rax, qword ptr [rbp - 64]
	cmove rsi, r13
	mov rcx, qword ptr [rax + r15]
	mov r8, qword ptr [rax + r15 + 8]
	mov r9, qword ptr [rax + r15 + 16]
	mov rax, qword ptr [rax + r15 + 24]
	mov qword ptr [rsp], rax
	xor eax, eax
	call write_log_line
	inc r12d
	jmp .Lff5b8
.Lff5fa:
	add r15, 32
	jmp .Lff5ac
.Lff600:
	mov rax, qword ptr [rbp - 48]
	mov ecx, dword ptr [rax + 612]
	jmp .Lff617
.Lff60c:
	mov r12d, dword ptr [rbp - 52]
	mov r13, qword ptr [rbp - 80]
	mov ecx, dword ptr [rbp - 68]
.Lff617:
	mov r15, qword ptr [rbp - 88]
	cmp ecx, 4138141302
	jne .Lff652
	xor ebx, ebx
	lea r14, [rip + player_data_271420]
.Lff62c:
	cmp rbx, 10
	je .Lff652
	movzx ecx, word ptr [r14 + 4*rbx]
	movzx r8d, word ptr [r14 + 4*rbx + 2]
	mov rsi, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 48]
	mov rdi, r13
	call patch_voice_info_field
	inc rbx
	jmp .Lff62c
.Lff652:
	mov edi, r12d
	call publish_soft_swap_state
	mov r14, qword ptr [rbp - 104]
	mov rcx, qword ptr [rbp - 96]
	test r12d, r12d
	lea rax, [rip + data_25d36b]
	lea rsi, [rip + data_251d57]
	lea rbx, [rip + aOnForJasonNowL]
	lea rdi, [rip + aSoftSwapOnSXBo]
	cmove rsi, rax
	lea rax, [rip + aOnForLuciaNowL]
	cmove rbx, rax
	xor eax, eax
	mov rdx, qword ptr [r14 + 8]
	call write_log_line
	mov esi, dword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 44]
	lea rdi, [rip + aSoftSwapOnMapV]
	xor eax, eax
	call write_log_line
	mov rsi, qword ptr [rbp - 48]
	mov rcx, qword ptr [r14 + 8]
	mov r8d, dword ptr [r14 + 60]
	lea rdi, [rip + aSoftSwapOnInfo]
	xor eax, eax
	mov rdx, qword ptr [rsi + 96]
	call write_log_line
	mov rax, qword ptr [rip + soft_swap_voice_records]
	lea rdi, [rip + aOnVoiceNotFoun]
	cmp dword ptr [rax + r15], 0
	cmovne rdi, rbx
	call translate_text
	mov rdi, rax
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_soft_swap_status
	.size apply_soft_character_swap, . - apply_soft_character_swap
.endif

// Records and logs one changed field of the voice model info.
.ifndef FROM_C_patch_voice_info_field
	.section .text.patch_voice_info_field,"ax",@progbits
	.globl patch_voice_info_field
	.type patch_voice_info_field,@function
patch_voice_info_field:
	movsxd r9, dword ptr [rdi]
	cmp r9, 16
	jne .Lff70b
	ret
.Lff70b:
	mov rax, rsi
	lea r10d, [r9 + 1]
	movsxd rsi, ecx
	mov word ptr [rdi + 2*r9 + 4], cx
	mov word ptr [rdi + 2*r9 + 36], r8w
	mov dword ptr [rdi], r10d
	test r8b, 8
	jne .Lff73a
	mov eax, dword ptr [rax + rsi]
	mov qword ptr [rdi + 8*r9 + 200], rax
	mov ecx, dword ptr [rdx + rsi]
	jmp .Lff74a
.Lff73a:
	mov rax, qword ptr [rax + rsi]
	mov qword ptr [rdi + 8*r9 + 200], rax
	mov rcx, qword ptr [rdx + rsi]
.Lff74a:
	and r8d, 15
	mov qword ptr [rdi + 8*r9 + 72], rcx
	lea rdi, [rip + aSoftSwapVoiceI]
	mov edx, r8d
	mov r8, rax
	xor eax, eax
	jmp write_log_line
	.size patch_voice_info_field, . - patch_voice_info_field
.endif

// Writes the soft swap values to shared memory for the loader.
.ifndef FROM_C_publish_soft_swap_state
	.section .text.publish_soft_swap_state,"ax",@progbits
	.globl publish_soft_swap_state
	.type publish_soft_swap_state,@function
publish_soft_swap_state:
	mov edx, edi
	lea rcx, [rip + character_swap_records]
	lea eax, [rdi + rdi]
	imul rsi, rdx, 152
	cmp dword ptr [rsi + rcx], 0
	je .Lff7c0
	add rcx, rsi
	movabs rdi, 627065227480
	imul rdx, rdx, 328
	mov rsi, qword ptr [rcx + 16]
	mov qword ptr [rdi + 8*rax], rsi
	mov rsi, qword ptr [rip + soft_swap_voice_records]
	movzx edx, byte ptr [rsi + rdx]
	mov esi, dword ptr [rcx + 40]
	movabs rcx, 6005323603703234560
	shl rdx, 32
	or rsi, rdx
	or rcx, rsi
	jmp .Lff7d4
.Lff7c0:
	movabs rcx, 627065227480
	mov qword ptr [rcx + 8*rax], 0
	xor ecx, ecx
.Lff7d4:
	movabs rdx, 627065227472
	mov qword ptr [rdx + 8*rax], rcx
	ret
	.size publish_soft_swap_state, . - publish_soft_swap_state
.endif

// Adds a parachute to the inventory if there is none.
.ifndef FROM_C_give_parachute
	.section .text.give_parachute,"ax",@progbits
	.globl give_parachute
	.type give_parachute,@function
give_parachute:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	call get_player_inventory
	xor r14d, r14d
	test rax, rax
	je .L14ecbc
	mov rdi, rax
	mov rbx, rax
	call count_parachutes
	test eax, eax
	jg .L14ecbc
	lea rdi, [rip + player_data_2ebba0]
	push 1
	pop rcx
	mov eax, GAME_CODE_3AFC1E0
	mov rsi, rbx
	mov edx, 42421479
	mov r8d, 3163816904
	xor r9d, r9d
	call rax
	mov rdi, rbx
	call count_parachutes
	mov esi, eax
	lea rdi, [rip + aTwChuteGiveNow]
	xor eax, eax
	call write_log_line
	push 1
	pop r14
.L14ecbc:
	mov eax, r14d
	pop rbx
	pop r14
	pop rbp
	ret
	.size give_parachute, . - give_parachute
.endif

// Returns 1 or 2 according to the current character's model.
.ifndef FROM_C_get_player_character_number
	.section .text.get_player_character_number,"ax",@progbits
	.globl get_player_character_number
	.type get_player_character_number,@function
get_player_character_number:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov edi, NATIVE_GET_PLAYER_INDEX
	xor esi, esi
	xor edx, edx
	call call_native_no_result_buffer
	lea rsi, [rbp - 8]
	mov qword ptr [rsi], rax
	push 1
	pop rdx
	mov edi, NATIVE_VI_GET_PLAYER_CHARACTER_HASH
	call call_native_no_result_buffer
	xor ecx, ecx
	cmp eax, 120274932
	setne cl
	inc ecx
	mov eax, ecx
	add rsp, 16
	pop rbp
	ret
	.size get_player_character_number, . - get_player_character_number
.endif

// Returns the requested player size when allowed, else zero.
.ifndef FROM_C_get_wanted_player_size
	.section .text.get_wanted_player_size,"ax",@progbits
	.globl get_wanted_player_size
	.type get_wanted_player_size,@function
get_wanted_player_size:
	xor eax, eax
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L15dd30
	ret
.L15dd30:
	mov eax, dword ptr [rip + resize_ride_state]
	xor edx, edx
	lea ecx, [rax - 10]
	cmp ecx, 191
	cmovae eax, edx
	cmp dword ptr [rip + ped_size_option], edx
	cmovne eax, edx
	ret
	.size get_wanted_player_size, . - get_wanted_player_size
.endif

// Restores the player's original size values and logs the reset.
.ifndef FROM_C_reset_player_size
	.section .text.reset_player_size,"ax",@progbits
	.globl reset_player_size
	.type reset_player_size,@function
reset_player_size:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edi
	lea rdi, [rip + resized_player_handle]
	call get_entity_from_handle
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	test eax, eax
	je .L15ddf8
	cmp r14, qword ptr [rip + resized_player_object]
	jne .L15ddf8
	mov esi, dword ptr [r14 + 156]
	cmp esi, dword ptr [rip + resized_player_model_value]
	jne .L15ddf8
	mov rdi, r14
	call find_entity_physics_record
	test rax, rax
	je .L15de07
	mov rdi, rax
	mov r14, rax
	call is_size_override_intact
	test eax, eax
	je .L15ddf8
	test ebx, ebx
	je .L15ddb9
	vmovss xmm0, dword ptr [r14 + 48]
	call correct_player_height_offset
.L15ddb9:
	and byte ptr [r14 + 16], -2
	mov eax, GAME_CODE_5E8E190
	mov rdi, r14
	vmovss xmm0, dword ptr [rip + player_int_2ceb4c]
	vmovss dword ptr [r14 + 52], xmm0
	call rax
	mov edi, dword ptr [rip + resized_player_model_value]
	mov eax, GAME_CODE_4113B0
	call rax
	or byte ptr [rax + 556], 32
	lea rdi, [rip + aPlayerSizeRese]
	xor eax, eax
	call write_log_line
.L15ddf8:
	and qword ptr [rip + resized_player_object], 0
	and dword ptr [rip + int_2ceb54], 0
.L15de07:
	pop rbx
	pop r14
	pop rbp
	ret
	.size reset_player_size, . - reset_player_size
.endif

// Applies and maintains the chosen player size scale and height correction.
.ifndef FROM_C_update_player_size
	.section .text.update_player_size,"ax",@progbits
	.globl update_player_size
	.type update_player_size,@function
update_player_size:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov eax, dword ptr [rip + player_size_percent]
	mov r14, rdi
	push 100
	pop rcx
	cmp eax, 100
	jl .L15de3b
	mov eax, dword ptr [rip + player_size_percent]
	cmp eax, 3001
	jl .L15de52
.L15de3b:
	mov eax, dword ptr [rip + player_size_percent]
	mov edx, 3000
	cmp eax, 100
	cmovl edx, ecx
	mov dword ptr [rip + player_size_percent], edx
.L15de52:
	mov r12d, dword ptr [rip + player_size_percent]
	mov rax, qword ptr [rip + height_corrected_player]
	test rax, rax
	je .L15debc
	and qword ptr [rip + height_corrected_player], 0
	mov ecx, dword ptr [rip + menu_frame_counter]
	cmp rax, r14
	jne .L15debc
	sub ecx, dword ptr [rip + player_int_2ceb64]
	cmp ecx, 3
	ja .L15debc
	mov eax, dword ptr [r14 + 156]
	cmp eax, dword ptr [rip + height_corrected_model_value]
	jne .L15debc
	lea rdi, [rip + resized_player_handle]
	call get_entity_from_handle
	cmp rax, r14
	jne .L15debc
	lea rdi, [rip + resized_player_handle]
	lea rsi, [rbp - 128]
	call get_ped_vehicle
	test rax, rax
	je .L15dfc3
.L15debc:
	call get_wanted_player_size
	mov r15d, eax
	xor r13d, r13d
	test eax, eax
	setne al
	je .L15ded5
	mov r12d, dword ptr [rip + resize_ride_state]
.L15ded5:
	mov rbx, qword ptr [rip + resized_player_object]
	mov r13b, al
	test rbx, rbx
	je .L15df04
	cmp dword ptr [rip + int_2ceb54], r13d
	je .L15df04
	xor edi, edi
	xor ebx, ebx
	call reset_player_size
	cmp qword ptr [rip + resized_player_object], 0
	jne .L15e176
.L15df04:
	xor eax, eax
	cmp r12d, 100
	sete al
	xor ecx, ecx
	cmp rbx, r14
	setne cl
	test rbx, rbx
	cmovne eax, ecx
	test al, al
	jne .L15e176
	mov esi, dword ptr [r14 + 156]
	mov rdi, r14
	mov dword ptr [rbp - 64], esi
	call find_entity_physics_record
	test rax, rax
	je .L15e176
	cmp qword ptr [rip + resized_player_object], 0
	mov rdi, rax
	mov ebx, r12d
	je .L15dfac
	mov eax, dword ptr [rbp - 64]
	cmp dword ptr [rip + resized_player_model_value], eax
	jne .L15dfa4
	mov dword ptr [rbp - 44], r15d
	mov r15, rdi
	call is_size_override_intact
	mov rdi, r15
	mov r15d, dword ptr [rbp - 44]
	test eax, eax
	je .L15dfa4
	vmovss xmm1, dword ptr [rdi + 48]
	cmp ebx, 100
	jne .L15e13a
	vmovss xmm0, dword ptr [rip + int_2401d4]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x89,0x29,0x0e,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x78,0x2a,0x0e,0x00
.endif
	vucomiss xmm0, dword ptr [rip + resized_player_scale_value]
	jae .L15e283
	mov bl, 1
	jmp .L15e13c
.L15dfa4:
	and qword ptr [rip + resized_player_object], 0
.L15dfac:
	cmp ebx, 100
	je .L15e176
	vmovss xmm1, dword ptr [rdi + 48]
	xor ebx, ebx
	mov al, 1
	jmp .L15e13e
.L15dfc3:
	mov esi, dword ptr [rip + height_corrected_model_value]
	mov rdi, r14
	call find_entity_physics_record
	test rax, rax
	je .L15debc
	call is_player_standing_still
	test eax, eax
	je .L15debc
	mov edi, dword ptr [rip + height_corrected_model_value]
	mov eax, GAME_CODE_4113B0
	call rax
.if GAME_VERSION == 1002
	mov rax, qword ptr [rax + 2328]
.else
	mov rax, qword ptr [rax + 2336]
.endif
	lea rsi, [rip + resized_player_handle]
	vmovss xmm0, dword ptr [rax + 40]
	vmovss dword ptr [rbp - 64], xmm0
	push 1
	pop rdx
	lea r15, [rbp - 100]
	mov edi, NATIVE_GET_ENTITY_COORDS
	mov rcx, r15
	call call_native_vector_result
	vmovss xmm1, dword ptr [r15 + 4]
	vmovss xmm0, dword ptr [r15]
	vmovss xmm2, dword ptr [rip + int_2408f0]
	vsubss xmm1, xmm1, dword ptr [rip + corrected_position_y]
	vsubss xmm0, xmm0, dword ptr [rip + corrected_position_x]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm2, xmm1
	jbe .L15debc
	vmovss xmm0, dword ptr [rbp - 92]
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vmovss xmm3, dword ptr [rip + int_23fdc4]
	vsubss xmm2, xmm0, dword ptr [rip + player_int_2ceb74]
	vandps xmm2, xmm2, xmm1
	vucomiss xmm3, xmm2
	jbe .L15debc
	vmovss xmm2, dword ptr [rip + corrected_player_height]
	vmovss xmm4, dword ptr [rbp - 64]
	vaddss xmm3, xmm2, dword ptr [rip + player_int_240428]
	vucomiss xmm4, xmm3
	jbe .L15debc
	vaddss xmm2, xmm2, dword ptr [rip + int_23fd28]
	vucomiss xmm2, dword ptr [rbp - 64]
	jbe .L15debc
	vmovss xmm2, dword ptr [rbp - 64]
	vmovss xmm4, dword ptr [rip + int_2405f4]
	vaddss xmm2, xmm2, dword ptr [rip + player_height_offset_delta]
	vsubss xmm3, xmm2, xmm0
	vandps xmm1, xmm3, xmm1
	vucomiss xmm4, xmm1
	jbe .L15debc
	vucomiss xmm1, dword ptr [rip + int_2407f0]
	jbe .L15debc
	vaddss xmm0, xmm0, xmm3
	lea rcx, [rbp - 100]
	lea rsi, [rip + resized_player_handle]
	vmovss dword ptr [rcx + 8], xmm0
	push 8
	pop rdx
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	xor r9d, r9d
	vmovaps xmmword ptr [rbp - 64], xmm3
	call call_native_with_position
	vmovaps xmm0, xmmword ptr [rbp - 64]
	lea rdi, [rip + aPlayerSizeIdle]
	xor eax, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_23fc90]
	vcvttss2si esi, xmm0
	call write_log_line
	jmp .L15debc
.L15e13a:
	xor ebx, ebx
.L15e13c:
	xor eax, eax
.L15e13e:
	vucomiss xmm1, dword ptr [rip + int_240138]
	jb .L15e176
	vmovss xmm0, dword ptr [rip + int_23ff68]
	vucomiss xmm0, xmm1
	jb .L15e176
	test r15d, r15d
	push 10
	pop rcx
	push 100
	pop rsi
	cmovne esi, ecx
	cmp r12d, esi
	setl cl
	cmp r12d, 3001
	setge dl
	or dl, cl
	je .L15e185
.L15e176:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L15e185:
	vmovss dword ptr [rbp - 80], xmm1
	mov dword ptr [rbp - 44], r15d
	test al, al
	je .L15e226
	test byte ptr [rdi + 16], 1
	mov qword ptr [rbp - 88], rdi
	jne .L15e176
	lea r15, [rip + resized_player_handle]
	mov rdi, r14
	mov rsi, r15
	call get_entity_script_handle
	mov rdi, r15
	call get_entity_from_handle
	cmp rax, r14
	jne .L15e176
	cmp dword ptr [rbp - 44], 0
	lea rdi, [rip + resized_player_handle]
	lea rsi, [rbp - 128]
	mov dword ptr [rbp - 48], ebx
	setne bl
	call get_ped_vehicle
	test rax, rax
	sete al
	cmp bl, al
	je .L15e176
	mov eax, dword ptr [rbp - 64]
	mov r15, qword ptr [rbp - 88]
	mov qword ptr [rip + resized_player_object], r14
	mov dword ptr [rip + int_2ceb54], r13d
	vmovss xmm5, dword ptr [rbp - 80]
	mov dword ptr [rip + resized_player_model_value], eax
	mov qword ptr [rip + player_long_2ceb30], r15
	vmovss xmm0, dword ptr [r15 + 52]
	vmovaps xmm1, xmm5
	vmovss dword ptr [rip + player_int_2ceb4c], xmm0
	vmovss dword ptr [rip + resized_player_scale_value], xmm5
	jmp .L15e25a
.L15e226:
	mov dword ptr [rbp - 48], ebx
	mov r15, rdi
	lea rdi, [rip + resized_player_handle]
	lea rsi, [rbp - 128]
	cmp dword ptr [rbp - 44], 0
	setne bl
	call get_ped_vehicle
	test rax, rax
	sete al
	cmp bl, al
	je .L15e299
	vmovss xmm1, dword ptr [rip + resized_player_scale_value]
	vmovss xmm5, dword ptr [rbp - 80]
.L15e25a:
	vcvtsi2ss xmm0, xmm15, r12d
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	vmulss xmm0, xmm0, xmm5
	vucomiss xmm1, xmm0
	jne .L15e2a5
	jp .L15e2a5
	mov esi, dword ptr [rbp - 64]
	mov rdi, r14
	call remember_scaled_entity
	jmp .L15e176
.L15e283:
	push 1
	pop rdi
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp reset_player_size
.L15e299:
	xor edi, edi
	call reset_player_size
	jmp .L15e176
.L15e2a5:
	cmp dword ptr [rip + integrity_block_frame], 0
	vmovaps xmm2, xmm5
	setne al
	test byte ptr [rbp - 48], al
	jne .L15e2dd
	vbroadcastss xmm3, dword ptr [rip + int_240038]
	vbroadcastss xmm4, dword ptr [rip + int_2403e8]
	vaddss xmm2, xmm5, xmm5
	vcmpless xmm2, xmm2, xmm1
	vblendvps xmm2, xmm4, xmm3, xmm2
	vmulss xmm2, xmm5, xmm2
.L15e2dd:
	cmp dword ptr [rbp - 44], 0
	jne .L15e305
	vaddss xmm3, xmm1, xmm2
	vaddss xmm4, xmm3, dword ptr [rip + int_240a20]
	vcmpnltss xmm4, xmm4, xmm0
	vblendvps xmm3, xmm3, xmm0, xmm4
	vcmpnless xmm4, xmm5, xmm1
	vblendvps xmm0, xmm3, xmm0, xmm4
.L15e305:
	vsubss xmm2, xmm1, xmm2
	vaddss xmm3, xmm2, dword ptr [rip + player_int_24061c]
	vaddss xmm4, xmm5, xmm5
	cmp dword ptr [rbp - 44], 0
	vcmpltss xmm1, xmm4, xmm1
	vcmpltss xmm3, xmm0, xmm3
	vblendvps xmm2, xmm0, xmm2, xmm3
	vblendvps xmm0, xmm0, xmm2, xmm1
	vmovaps xmmword ptr [rbp - 80], xmm0
	jne .L15e345
	vmovaps xmm0, xmmword ptr [rbp - 80]
	call correct_player_height_offset
	vmovaps xmm0, xmmword ptr [rbp - 80]
.L15e345:
	mov rdi, r14
	mov r14d, dword ptr [rbp - 64]
	vmovss dword ptr [r15 + 52], xmm0
	vmovss dword ptr [rip + resized_player_scale_value], xmm0
	mov esi, r14d
	call remember_scaled_entity
	or byte ptr [r15 + 16], 1
	mov eax, GAME_CODE_5E8E190
	mov rdi, r15
	call rax
	mov eax, GAME_CODE_4113B0
	mov edi, r14d
	call rax
	vmovss xmm0, dword ptr [rip + int_240a04]
	vmovaps xmm1, xmmword ptr [rbp - 80]
	or byte ptr [rax + 556], 32
	lea rdi, [rip + aPlayerSizeRequ]
	mov esi, r12d
	xor eax, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x94,0x1d,0x0e,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x87,0x1e,0x0e,0x00
.endif
	vcvttss2si edx, xmm0
	call write_log_line
	jmp .L15e176
	.size update_player_size, . - update_player_size
.endif

// Checks that the tracked object still holds the size value the menu wrote.
.ifndef FROM_C_is_size_override_intact
	.section .text.is_size_override_intact,"ax",@progbits
	.globl is_size_override_intact
	.type is_size_override_intact,@function
is_size_override_intact:
	xor eax, eax
	cmp qword ptr [rip + resized_player_object], 0
	je .L15e424
	cmp rdi, qword ptr [rip + player_long_2ceb30]
	jne .L15e424
	test byte ptr [rdi + 16], 1
	je .L15e424
	vmovss xmm0, dword ptr [rip + resized_player_scale_value]
	vcmpeqss xmm0, xmm0, dword ptr [rdi + 52]
	vmovd eax, xmm0
	and eax, 1
.L15e424:
	ret
	.size is_size_override_intact, . - is_size_override_intact
.endif

// Adjusts the standing height after scaling while the player is steady.
.ifndef FROM_C_correct_player_height_offset
	.section .text.correct_player_height_offset,"ax",@progbits
	.globl correct_player_height_offset
	.type correct_player_height_offset,@function
correct_player_height_offset:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov edi, dword ptr [rip + resized_player_model_value]
	mov eax, GAME_CODE_4113B0
	vmovss dword ptr [rbp - 12], xmm0
	call rax
	vmovss xmm2, dword ptr [rip + resized_player_scale_value]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm2, xmm0
	jbe .L15e587
	mov rbx, rax
.if GAME_VERSION == 1002
	mov rax, qword ptr [rax + 2328]
.else
	mov rax, qword ptr [rax + 2336]
.endif
	vmovss xmm3, dword ptr [rax + 40]
	vucomiss xmm3, xmm0
	jbe .L15e587
	vmovss xmm0, dword ptr [rip + int_240a00]
	vucomiss xmm0, xmm3
	jbe .L15e587
	vmovss xmm4, dword ptr [rbx + 120]
	vmovss xmm5, dword ptr [rbx + 1592]
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vmovss xmm6, dword ptr [rip + int_23fdc4]
	vsubss xmm0, xmm4, xmm5
	vsubss xmm0, xmm0, xmm3
	vandps xmm0, xmm0, xmm1
	vucomiss xmm6, xmm0
	jbe .L15e587
	vmovss xmm0, dword ptr [rip + int_2402d4]
	vucomiss xmm0, dword ptr [rbp - 12]
	jb .L15e587
	vmovss xmm0, dword ptr [rbp - 12]
	vucomiss xmm0, dword ptr [rip + int_240138]
	jb .L15e587
	vmovss xmm0, dword ptr [rbx + 1624]
	vucomiss xmm0, dword ptr [rip + int_240778]
	jbe .L15e587
	vmovss dword ptr [rbp - 28], xmm2
	vmovss dword ptr [rbp - 24], xmm3
	vmovss dword ptr [rbp - 20], xmm4
	vmovss dword ptr [rbp - 16], xmm5
	call is_player_standing_still
	vmovss xmm4, dword ptr [rbp - 16]
	vmovss xmm3, dword ptr [rbp - 20]
	vmovss xmm2, dword ptr [rbp - 24]
	vmovss xmm1, dword ptr [rbp - 28]
	test eax, eax
	je .L15e587
	mov rax, qword ptr [rip + resized_player_object]
	mov qword ptr [rip + height_corrected_player], rax
	mov eax, dword ptr [rip + resized_player_model_value]
	mov dword ptr [rip + height_corrected_model_value], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + player_int_2ceb64], eax
	vmovss xmm0, dword ptr [rbx + 112]
	vmovss dword ptr [rip + corrected_position_x], xmm0
	vmovss xmm0, dword ptr [rbx + 116]
	vmovss dword ptr [rip + player_height_offset_delta], xmm4
	vmovss dword ptr [rip + player_int_2ceb74], xmm3
	vmovss dword ptr [rip + corrected_position_y], xmm0
	vmovss xmm0, dword ptr [rbp - 12]
	vdivss xmm0, xmm0, xmm1
	vmulss xmm0, xmm2, xmm0
	vmovss dword ptr [rip + corrected_player_height], xmm0
.L15e587:
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size correct_player_height_offset, . - correct_player_height_offset
.endif

// Checks the player's speed is near zero and a second state native is false.
.ifndef FROM_C_is_player_standing_still
	.section .text.is_player_standing_still,"ax",@progbits
	.globl is_player_standing_still
	.type is_player_standing_still,@function
is_player_standing_still:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	lea r14, [rbp - 28]
	lea rsi, [rip + resized_player_handle]
	mov edi, NATIVE_GET_ENTITY_SPEED_VECTOR
	xor edx, edx
	xor ebx, ebx
	mov rcx, r14
	call call_native_vector_result
	vmovss xmm1, dword ptr [r14 + 4]
	vmovss xmm0, dword ptr [r14]
	vmovss xmm3, dword ptr [r14 + 8]
	vmovss xmm2, dword ptr [rip + int_2403c8]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd213ss xmm3, xmm3, xmm1
	vucomiss xmm2, xmm3
	jbe .L15e606
	lea rsi, [rip + resized_player_handle]
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_IN_AIR
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rbx, rax
	not ebx
	and ebx, 1
.L15e606:
	mov eax, ebx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_player_standing_still, . - is_player_standing_still
.endif

// Sets invincibility and nine ped flags or proofs on or off.
.ifndef FROM_C_set_player_invincibility_and_proofs
	.section .text.set_player_invincibility_and_proofs,"ax",@progbits
	.globl set_player_invincibility_and_proofs
	.type set_player_invincibility_and_proofs,@function
set_player_invincibility_and_proofs:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	vmovups xmm0, xmmword ptr [rdi]
	lea rbx, [rbp - 80]
	mov r14d, esi
	mov r15d, esi
	vmovaps xmmword ptr [rbx], xmm0
	and qword ptr [rbx + 24], 0
	call set_player_invincible
	mov qword ptr [rbx + 16], r15
	push 3
	pop rdx
	mov edi, NATIVE_SET_PED_CAN_BE_KNOCKED_OFF_VEHICLE
	mov rsi, rbx
	call call_native_no_result_buffer
	xor r15d, r15d
	test r14d, r14d
	mov r12d, 1065353216
	lea r13, [rip + data_27a012]
	cmovne r12, r15
	push 4
	pop r14
.L15e7e0:
	cmp r15, 9
	je .L15e808
	movzx eax, byte ptr [r15 + r13]
	mov edi, NATIVE_SET_PED_DAMAGE_TYPE_MODIFIER
	mov rsi, rbx
	mov edx, r14d
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 56], r12
	call call_native_no_result_buffer
	inc r15
	jmp .L15e7e0
.L15e808:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size set_player_invincibility_and_proofs, . - set_player_invincibility_and_proofs
.endif

// Unsure: finds a data block for the ped model and refills its encrypted values.
.ifndef FROM_C_refill_ped_model_stats
	.section .text.refill_ped_model_stats,"ax",@progbits
	.globl refill_ped_model_stats
	.type refill_ped_model_stats,@function
refill_ped_model_stats:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	call get_entity_from_handle
	test rax, rax
	je .L15e885
	cmp byte ptr [rax + 48], 3
	jne .L15e885
	mov ebx, dword ptr [rax + 156]
	mov eax, GAME_CODE_9F3320
	mov edi, ebx
	call rax
	test rax, rax
	je .L15e85a
	mov rax, qword ptr [rax + 32]
	test rax, rax
	je .L15e85a
	mov rdi, qword ptr [rax + 104]
	test rdi, rdi
	je .L15e85a
	call refill_encrypted_stat_values
	jmp .L15e863
.L15e85a:
	mov eax, GAME_CODE_530C3B0
	mov edi, ebx
	call rax
.L15e863:
	mov eax, GAME_CODE_5421A0
	mov edi, ebx
	call rax
	test rax, rax
	je .L15e885
	add rax, 68912
	mov rdi, rax
	add rsp, 8
	pop rbx
	pop rbp
	jmp refill_encrypted_stat_values
.L15e885:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size refill_ped_model_stats, . - refill_ped_model_stats
.endif

// Finds the ped's special ability meter entry and returns its index and two values.
.ifndef FROM_C_find_focus_meter
	.section .text.find_focus_meter,"ax",@progbits
	.globl find_focus_meter
	.type find_focus_meter,@function
find_focus_meter:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdx
	mov r15, rsi
	call get_entity_from_handle
	push -1
	pop rbx
	test rax, rax
	je .L15e8fd
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_9856F0
	call rax
	test rax, rax
	je .L15e8fd
	xor ecx, ecx
	vxorps xmm0, xmm0, xmm0
.L15e8c1:
	cmp rcx, 2
	je .L15e8fd
	mov rdx, qword ptr [rax + 8*rcx + 112]
	test rdx, rdx
	je .L15e8e2
	cmp dword ptr [rdx + 120], 2
	jne .L15e8e2
	vmovss xmm1, dword ptr [rdx + 84]
	vucomiss xmm1, xmm0
	ja .L15e8e7
.L15e8e2:
	inc rcx
	jmp .L15e8c1
.L15e8e7:
	vmovss xmm0, dword ptr [rdx + 80]
	mov ebx, ecx
	vmovss dword ptr [r15], xmm0
	vmovss xmm0, dword ptr [rdx + 84]
	vmovss dword ptr [r14], xmm0
.L15e8fd:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size find_focus_meter, . - find_focus_meter
.endif

// Sets or clears invincibility, removing the reason it added.
.ifndef FROM_C_set_player_invincible
	.section .text.set_player_invincible,"ax",@progbits
	.globl set_player_invincible
	.type set_player_invincible,@function
set_player_invincible:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15d, esi
	mov rbx, rdi
	call get_entity_from_handle
	test rax, rax
	je .L15f0f9
	mov ecx, GAME_CODE_1A42400
	mov rdi, rax
	call rcx
	mov r14, rax
	jmp .L15f0fc
.L15f0f9:
	xor r14d, r14d
.L15f0fc:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L15f13b
	test r15d, r15d
	je .L15f15e
	cmp dword ptr [r14 + 44], 0
	jne .L15f19c
	call get_zero_value
	mov eax, eax
	movabs rcx, 5204221111037853696
	or rcx, rax
	mov qword ptr [rip + player_invincibility_key], rcx
	push 3
	pop rdx
	push 1
	pop rcx
	jmp .L15f141
.L15f13b:
	mov ecx, r15d
	push 3
	pop rdx
.L15f141:
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp call_native_int
.L15f15e:
	mov rdx, qword ptr [rip + player_invincibility_key]
	test rdx, rdx
	je .L15f19c
	lea rdi, [r14 + 16]
	push 1
	pop rsi
	mov eax, GAME_CODE_3AD2390
	call rax
	and qword ptr [rip + player_invincibility_key], 0
	lea rdi, [rip + aGodOffDReasons]
	xor eax, eax
	mov esi, dword ptr [r14 + 44]
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
.L15f19c:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_player_invincible, . - set_player_invincible
.endif

// Unsure: decodes obfuscated maximums and writes them as current values.
.ifndef FROM_C_refill_encrypted_stat_values
	.section .text.refill_encrypted_stat_values,"ax",@progbits
	.globl refill_encrypted_stat_values
	.type refill_encrypted_stat_values,@function
refill_encrypted_stat_values:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14d, dword ptr [rdi + 4]
	mov r12, qword ptr [rdi + 8]
	test r12, r12
	lea ecx, [r14 - 65]
	sete al
	cmp ecx, -64
	setb cl
	or cl, al
	je .L15f1e3
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L15f1e3:
	movzx eax, byte ptr [rdi + 84]
	mov qword ptr [rbp - 64], rdi
	mov qword ptr [rbp - 56], rax
	push 17
	pop r15
	push 5
	pop rbx
	mov r13, r12
	mov qword ptr [rbp - 72], r14
.L15f1fd:
	sub r14, 1
	jb .L15f2a3
	mov rdi, r13
	push 12
	pop rsi
	push 16
	pop rdx
	push 18
	pop rcx
	push 3
	pop r8
	call decode_obfuscated_float
	vmovss dword ptr [rbp - 44], xmm0
	mov rdi, r13
	push 28
	pop rsi
	push 32
	pop rdx
	mov ecx, r15d
	mov r8d, ebx
	call decode_obfuscated_float
	vmulss xmm1, xmm0, dword ptr [rbp - 44]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .L15f29a
	vmovss xmm0, dword ptr [rip + int_2404f4]
	vucomiss xmm0, xmm1
	jbe .L15f29a
	mov rdi, r13
	push 20
	pop rsi
	push 24
	pop rdx
	mov ecx, r15d
	push 4
	pop r8
	vmovss dword ptr [rbp - 44], xmm1
	call decode_obfuscated_float
	vmovss xmm1, dword ptr [rbp - 44]
	vucomiss xmm0, xmm1
	jae .L15f29a
	rorx eax, dword ptr [r13 + 24], 17
	vmovd ecx, xmm1
	not ecx
	rorx edx, ecx, 16
	mov ecx, eax
	and ecx, 15
	add ecx, 4
	ror edx, cl
	xor edx, eax
	mov dword ptr [r13 + 20], edx
.L15f29a:
	add r13, 68
	jmp .L15f1fd
.L15f2a3:
	mov r13, qword ptr [rbp - 72]
	mov rax, qword ptr [rbp - 56]
	cmp r13d, eax
	jbe .L15f2ba
	imul rax, rax, 68
	mov r14d, dword ptr [r12 + rax]
	jmp .L15f2be
.L15f2ba:
	push -1
	pop r14
.L15f2be:
	mov rax, qword ptr [rbp - 64]
	mov r15d, GAME_CODE_23FAE60
	mov rbx, r12
	vmovss xmm0, dword ptr [rax + 72]
	vmovss xmm1, dword ptr [rax + 80]
	vmovss dword ptr [rbp - 44], xmm0
	vmovss dword ptr [rbp - 56], xmm1
.L15f2df:
	sub r13, 1
	jb .L15f2f1
	mov rdi, rbx
	call r15
	add rbx, 68
	jmp .L15f2df
.L15f2f1:
	mov rdi, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 72]
	xor esi, esi
	xor eax, eax
.L15f2fd:
	cmp r14d, -1
	je .L15f323
	cmp rax, rcx
	jae .L15f323
	test rsi, rsi
	jne .L15f323
	cmp dword ptr [r12], r14d
	mov esi, 0
	cmove rsi, r12
	inc rax
	add r12, 68
	jmp .L15f2fd
.L15f323:
	vmovss xmm0, dword ptr [rbp - 56]
	vmovss xmm1, dword ptr [rbp - 44]
	mov eax, GAME_CODE_23FB080
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp rax
	.size refill_encrypted_stat_values, . - refill_encrypted_stat_values
.endif

// Returns the player ped only when it is a normal human type and not an animal.
.ifndef FROM_C_get_player_if_human
	.section .text.get_player_if_human,"ax",@progbits
	.globl get_player_if_human
	.type get_player_if_human,@function
get_player_if_human:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	call get_entity_from_handle
	mov rbx, rax
	test rax, rax
	je .L15f381
	mov r14, qword ptr [rbx + 32]
	jmp .L15f384
.L15f381:
	xor r14d, r14d
.L15f384:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L15f39c
	mov rdi, r14
	call get_protagonist_index
	test eax, eax
	js .L15f3a0
.L15f39c:
	xor eax, eax
	jmp .L15f3b1
.L15f3a0:
	xor eax, eax
	cmp dword ptr [r14 + 612], 4138141302
	cmove rax, rbx
.L15f3b1:
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_player_if_human, . - get_player_if_human
.endif

// Returns the player or other tracked ped only when it is an animal.
.ifndef FROM_C_get_player_animal_ped
	.section .text.get_player_animal_ped,"ax",@progbits
	.globl get_player_animal_ped
	.type get_player_animal_ped,@function
get_player_animal_ped:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + new_player_ped_handle]
	vmovups ymmword ptr [rbp - 48], ymm0
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L15f4a3
	mov r14, qword ptr [rax + 32]
	mov rbx, rax
	mov rdi, r14
	call get_protagonist_index
	test eax, eax
	jns .L15f4cf
.L15f4a3:
	lea rbx, [rbp - 48]
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	xor r14d, r14d
	mov rcx, rbx
	call call_native_guarded
	mov rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L15f4e0
	mov r14, qword ptr [rax + 32]
	mov rbx, rax
.L15f4cf:
	mov rdi, r14
	call get_protagonist_index
	xor r14d, r14d
	test eax, eax
	cmovns r14, rbx
.L15f4e0:
	mov rax, r14
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_player_animal_ped, . - get_player_animal_ped
.endif

// Calls the set wanted level native.
.ifndef FROM_C_set_wanted_level
	.section .text.set_wanted_level,"ax",@progbits
	.globl set_wanted_level
	.type set_wanted_level,@function
set_wanted_level:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vmovups xmm0, xmmword ptr [rdi]
	lea rax, [rbp - 32]
	movsxd rcx, esi
	vmovaps xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], rcx
	push 3
	pop rdx
	mov edi, NATIVE_SET_WANTED_LEVEL_FOR_PED
	mov rsi, rax
	call call_native_no_result_buffer
	add rsp, 32
	pop rbp
	ret
	.size set_wanted_level, . - set_wanted_level
.endif

// Returns true if a never wanted or locked wanted switch is on.
.ifndef FROM_C_is_wanted_level_held
	.section .text.is_wanted_level_held,"ax",@progbits
	.globl is_wanted_level_held
	.type is_wanted_level_held,@function
is_wanted_level_held:
	mov ecx, dword ptr [rip + input_blocking_flags]
	xor eax, eax
	and ecx, 4
	or ecx, dword ptr [rip + int_2ea874]
	setne al
	ret
	.size is_wanted_level_held, . - is_wanted_level_held
.endif

// Raises the maximum if needed and sets the wanted level from 0 to 6.
.ifndef FROM_C_apply_chosen_wanted_level
	.section .text.apply_chosen_wanted_level,"ax",@progbits
	.globl apply_chosen_wanted_level
	.type apply_chosen_wanted_level,@function
apply_chosen_wanted_level:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	xor eax, eax
	test esi, esi
	mov rbx, rdi
	cmovg eax, esi
	cmp eax, 6
	push 6
	pop r14
	cmovl r14d, eax
	test esi, esi
	jle .L16080a
	mov r15d, esi
	mov edi, NATIVE_GET_MAX_WANTED_LEVEL
	xor esi, esi
	xor edx, edx
	call call_native_no_result_buffer
	cmp r14d, eax
	jle .L16080a
	cmp r15d, 6
	jb .L1607f8
	push 6
	pop rdi
	call get_wanted_level_points
	jmp .L160803
.L1607f8:
	lea edi, [r14 + 1]
	call get_wanted_level_points
	dec eax
.L160803:
	mov edi, eax
	call set_max_wanted_points
.L16080a:
	mov rdi, rbx
	mov esi, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp set_wanted_level
	.size apply_chosen_wanted_level, . - apply_chosen_wanted_level
.endif

// Clears police state for the player and sets wanted level zero.
.ifndef FROM_C_clear_wanted_level_completely
	.section .text.clear_wanted_level_completely,"ax",@progbits
	.globl clear_wanted_level_completely
	.type clear_wanted_level_completely,@function
clear_wanted_level_completely:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov rbx, rdi
	call get_entity_from_handle
	test rax, rax
	je .L16095c
	mov rdi, rbx
	mov r14, rax
	call is_entity_on_native_check
	vmovups xmm0, xmmword ptr [rbx]
	lea r12, [rbp - 112]
	mov r15d, eax
	mov qword ptr [rbp - 64], rbx
	vmovaps xmmword ptr [r12], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [r12 + 16], 298468673
	vmovups xmmword ptr [r12 + 24], xmm0
	push 5
	pop rdx
	mov edi, NATIVE_CLEAR_PED_LAW_RECORDS_FOR_FACTION
	mov rsi, r12
	call call_native_no_result_buffer
	push 2
	pop r13
	mov edi, NATIVE_DISCARD_CRIMES_OF_PED
	mov rsi, r12
	mov edx, r13d
	call call_native_no_result_buffer
	mov edi, NATIVE_CLEAR_PLAYER_WANTED_LEVEL
	mov rsi, r12
	mov edx, r13d
	call call_native_no_result_buffer
	mov edi, r15d
	call remove_police_incident
	mov ebx, dword ptr [r14 + 156]
	mov edi, GAME_D174880
	call read_game_global_pointer
	test rax, rax
	je .L16093b
	mov r15, qword ptr [rax]
	test r15, r15
	je .L16093b
	mov r12, qword ptr [rax + 32]
	test r12, r12
	je .L16093b
	mov ecx, ebx
	mov edx, dword ptr [rax + 8]
	mov ebx, dword ptr [rax + 40]
	mov eax, dword ptr [rax + 12]
	mov r14d, 4096
	mov dword ptr [rbp - 44], ecx
	cmp eax, r14d
	mov qword ptr [rbp - 56], rdx
	cmovb r14d, eax
	add r15, 11308
	xor r13d, r13d
.L160901:
	cmp r14, r13
	je .L16093b
	mov eax, dword ptr [r12 + 4*r13]
	andn eax, eax, ebx
	jne .L160933
	cmp dword ptr [r15 - 436], ecx
	jne .L160933
	cmp dword ptr [r15 - 212], 1
	jne .L160933
	mov edi, dword ptr [r15]
	call remove_police_incident
	mov rdx, qword ptr [rbp - 56]
	mov ecx, dword ptr [rbp - 44]
.L160933:
	inc r13
	add r15, rdx
	jmp .L160901
.L16093b:
	lea rsi, [rbp - 112]
	and qword ptr [rsi + 16], 0
	push 3
	pop rdx
	mov edi, NATIVE_CLEAR_PED_LAW_JURISDICTION
	call call_native_no_result_buffer
	mov rdi, qword ptr [rbp - 64]
	xor esi, esi
	call set_wanted_level
.L16095c:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size clear_wanted_level_completely, . - clear_wanted_level_completely
.endif

// Returns the player's current wanted level.
.ifndef FROM_C_get_wanted_level
	.section .text.get_wanted_level,"ax",@progbits
	.globl get_wanted_level
	.type get_wanted_level,@function
get_wanted_level:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovups xmm0, xmmword ptr [rdi]
	lea rsi, [rbp - 16]
	vmovaps xmmword ptr [rsi], xmm0
	push 2
	pop rdx
	mov edi, NATIVE_GET_PLAYER_WANTED_LEVEL
	call call_native_no_result_buffer
	add rsp, 16
	pop rbp
	ret
	.size get_wanted_level, . - get_wanted_level
.endif

// Unsure: queries a native with an id and returns one field of the result.
.ifndef FROM_C_get_police_incident_id
	.section .text.get_police_incident_id,"ax",@progbits
	.globl get_police_incident_id
	.type get_police_incident_id,@function
get_police_incident_id:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 152
	movsxd rcx, edi
	lea rax, [rbp - 160]
	vxorps xmm0, xmm0, xmm0
	xor ebx, ebx
	mov qword ptr [rbp - 32], rcx
	mov qword ptr [rbp - 24], rax
	and qword ptr [rbp - 16], 0
	vmovups ymmword ptr [rax + 96], ymm0
	vmovups ymmword ptr [rax + 64], ymm0
	vmovups ymmword ptr [rax + 32], ymm0
	vmovups ymmword ptr [rax], ymm0
	cmp ecx, -1
	je .L1609ee
	lea rsi, [rbp - 32]
	push 3
	pop rdx
	mov edi, NATIVE_GET_WANTED_INCIDENT_INFO
	vzeroupper
	call call_native_no_result_buffer
	test al, 1
	je .L1609ee
	mov ebx, dword ptr [rbp - 84]
.L1609ee:
	mov eax, ebx
	add rsp, 152
	pop rbx
	pop rbp
	vzeroupper
	ret
	.size get_police_incident_id, . - get_police_incident_id
.endif

// Unsure: if the given id exists, calls a native to remove it.
.ifndef FROM_C_remove_police_incident
	.section .text.remove_police_incident,"ax",@progbits
	.globl remove_police_incident
	.type remove_police_incident,@function
remove_police_incident:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	movsxd rax, edi
	mov qword ptr [rbp - 16], rax
	and qword ptr [rbp - 8], 0
	cmp eax, -1
	je .L160a3c
	lea rsi, [rbp - 16]
	push 2
	pop rdx
	mov edi, NATIVE_IS_INCIDENT_VALID
	call call_native_no_result_buffer
	test al, 1
	je .L160a3c
	lea rsi, [rbp - 16]
	push 1
	pop rdx
	mov edi, NATIVE_DELETE_INCIDENT
	call call_native_no_result_buffer
.L160a3c:
	add rsp, 16
	pop rbp
	ret
	.size remove_police_incident, . - remove_police_incident
.endif

// Calls a native that converts a wanted level into a value.
.ifndef FROM_C_get_wanted_level_points
	.section .text.get_wanted_level_points,"ax",@progbits
	.globl get_wanted_level_points
	.type get_wanted_level_points,@function
get_wanted_level_points:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	movsxd rax, edi
	lea rsi, [rbp - 8]
	mov qword ptr [rsi], rax
	push 1
	pop rdx
	mov edi, NATIVE_GET_WANTED_LEVEL_THRESHOLD
	call call_native_no_result_buffer
	add rsp, 16
	pop rbp
	ret
	.size get_wanted_level_points, . - get_wanted_level_points
.endif

// Calls a set maximum wanted native with a points value.
.ifndef FROM_C_set_max_wanted_points
	.section .text.set_max_wanted_points,"ax",@progbits
	.globl set_max_wanted_points
	.type set_max_wanted_points,@function
set_max_wanted_points:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	movsxd rax, edi
	lea rsi, [rbp - 8]
	mov qword ptr [rsi], rax
	push 1
	pop rdx
	mov edi, NATIVE_SET_MAX_WANTED_SCORE
	call call_native_no_result_buffer
	add rsp, 16
	pop rbp
	ret
	.size set_max_wanted_points, . - set_max_wanted_points
.endif

// Reapplies the saved ped state once if one is pending.
.ifndef FROM_C_restore_saved_ped_protection
	.section .text.restore_saved_ped_protection,"ax",@progbits
	.globl restore_saved_ped_protection
	.type restore_saved_ped_protection,@function
restore_saved_ped_protection:
	cmp dword ptr [rip + ped_damage_multiplier_table], 0
	je .L1618de
	push rbp
	mov rbp, rsp
	vmovss xmm0, dword ptr [rip + int_2ee6f8]
	vmovss xmm1, dword ptr [rip + int_2ee6fc]
	xor esi, esi
	cmp dword ptr [rip + int_2ee6e0], 0
	lea rdi, [rip + block_2ee6e8]
	sete sil
	call apply_ped_protection_state
	and dword ptr [rip + ped_damage_multiplier_table], 0
	pop rbp
.L1618de:
	ret
	.size restore_saved_ped_protection, . - restore_saved_ped_protection
.endif

// Sets two ped config flags and one more native with the saved values.
.ifndef FROM_C_apply_ped_protection_state
	.section .text.apply_ped_protection_state,"ax",@progbits
	.globl apply_ped_protection_state
	.type apply_ped_protection_state,@function
apply_ped_protection_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 80
	vmovups xmm2, xmmword ptr [rdi]
	vmovd eax, xmm0
	lea rbx, [rbp - 112]
	mov r14d, esi
	vmovss dword ptr [rbp - 36], xmm1
	vmovaps xmmword ptr [rbx], xmm2
	mov qword ptr [rbx + 16], 7
	mov qword ptr [rbx + 24], rax
	push 4
	pop r15
	lea r12, [rbp - 80]
	mov edi, NATIVE_SET_PED_DAMAGE_TYPE_MODIFIER
	mov rsi, rbx
	mov edx, r15d
	mov rcx, r12
	call call_native_guarded
	vmovd xmm0, dword ptr [rbp - 36]
	mov edi, NATIVE_SET_PED_DAMAGE_TYPE_MODIFIER
	mov rsi, rbx
	mov edx, r15d
	mov rcx, r12
	mov qword ptr [rbx + 16], 8
	vmovd eax, xmm0
	mov qword ptr [rbx + 24], rax
	call call_native_guarded
	mov eax, r14d
	mov qword ptr [rbx + 16], rax
	push 3
	pop rdx
	mov edi, NATIVE_SET_PED_CAN_ARM_IK
	mov rsi, rbx
	mov rcx, r12
	call call_native_guarded
	add rsp, 80
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_ped_protection_state, . - apply_ped_protection_state
.endif

// Undoes the temporary invincibility or visibility reason and logs.
.ifndef FROM_C_restore_visibility_after_swap
	.section .text.restore_visibility_after_swap,"ax",@progbits
	.globl restore_visibility_after_swap
	.type restore_visibility_after_swap,@function
restore_visibility_after_swap:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	cmp dword ptr [rip + possession_state], 0
	mov rbx, rdi
	jne .L162eef
	cmp qword ptr [rip + swap_hidden_state], 0
	je .L162f8d
.L162eef:
	mov eax, GAME_CODE_1A42400
	mov rdi, rbx
	call rax
	cmp dword ptr [rip + possession_state], 0
	mov r14, rax
	sete al
	test r14, r14
	setne cl
	or cl, al
	je .L162f3e
	mov r15, qword ptr [rip + swap_hidden_state]
	test r15, r15
	je .L162f5b
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L162f5b
	add r14, 16
	push 3
	pop rsi
	mov eax, GAME_CODE_3AD2390
	mov rdi, r14
	mov rdx, r15
	call rax
	jmp .L162f5b
.L162f3e:
	lea rsi, [rip + swapped_player_ped]
	push 3
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_SET_ENTITY_VISIBLE
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L162f5b:
	movzx ecx, byte ptr [rbx + 52]
	movsxd rsi, dword ptr [rip + possession_state]
	mov rdx, qword ptr [rip + swap_hidden_state]
	lea rdi, [rip + aInvisibleShowD]
	xor eax, eax
	and ecx, 1
	call write_log_line
	and dword ptr [rip + possession_state], 0
	and qword ptr [rip + swap_hidden_state], 0
.L162f8d:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size restore_visibility_after_swap, . - restore_visibility_after_swap
.endif

// Raises the wanted level to a minimum when that option is on.
.ifndef FROM_C_raise_wanted_to_minimum
	.section .text.raise_wanted_to_minimum,"ax",@progbits
	.globl raise_wanted_to_minimum
	.type raise_wanted_to_minimum,@function
raise_wanted_to_minimum:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp dword ptr [rip + player_int_2cb168], 0
	je .L165130
	mov ebx, esi
	mov r14, rdi
	call get_wanted_level
	cmp eax, ebx
	jge .L165130
	mov rdi, r14
	mov esi, ebx
	pop rbx
	pop r14
	pop rbp
	jmp apply_chosen_wanted_level
.L165130:
	pop rbx
	pop r14
	pop rbp
	ret
	.size raise_wanted_to_minimum, . - raise_wanted_to_minimum
.endif

// Tracks and removes the player's wounds and restores ones that were gone when switched back.
.ifndef FROM_C_update_wound_healing
	.section .text.update_wound_healing,"ax",@progbits
	.globl update_wound_healing
	.type update_wound_healing,@function
update_wound_healing:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	test rdi, rdi
	je .L18f467
	cmp dword ptr [rip + is_wound_healing_enabled], 0
	je .L18f467
	cmp dword ptr [rip + is_wound_healing_blocked], 0
	jne .L18f467
	mov eax, dword ptr [rip + wound_healing_mode]
	cmp eax, 1
	jne .L18f4c3
.L18f467:
	cmp qword ptr [rip + wound_healing_ped], 0
	je .L18f689
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	mov rdi, qword ptr [rip + wound_data_address]
	call restore_ped_wounds
	mov edi, 20392
	add rdi, qword ptr [rip + wound_data_address]
	call restore_ped_wounds
	and qword ptr [rip + wound_healing_ped], 0
.L18f4a6:
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	add rsp, 200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp rax
.L18f4c3:
	mov eax, dword ptr [rip + menu_frame_counter]
	and eax, 7
	cmp eax, 5
	jne .L18f689
	mov r14, rdi
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	mov rbx, qword ptr [rip + wound_healing_ped]
	mov rdi, r14
	call get_entity_from_handle
	vxorps xmm0, xmm0, xmm0
	mov edi, GAME_D17DB58
	mov r12, rax
	vmovups ymmword ptr [rbp - 148], ymm0
	vmovups ymmword ptr [rbp - 176], ymm0
	vmovups ymmword ptr [rbp - 208], ymm0
	vmovups ymmword ptr [rbp - 240], ymm0
	vzeroupper
	call read_game_global_pointer
	mov rdi, r14
	mov r13, rax
	call get_model_hash_by_handle
	mov r15, rax
	test r12, r12
	mov qword ptr [rbp - 112], r13
	setne al
	test r15, r15
	setne cl
	and cl, al
	test r13, r13
	setne al
	and al, cl
	cmp al, 1
	jne .L18f4a6
	mov rdi, r12
	call is_ped_safe_to_use
	test eax, eax
	je .L18f4a6
	test rbx, rbx
	je .L18f573
	mov al, 1
	cmp qword ptr [rbx], r15
	je .L18f5bb
.L18f573:
	mov rcx, qword ptr [rip + wound_data_address]
	mov al, 1
	mov rdx, qword ptr [rcx]
	cmp rdx, r15
	je .L18f5b1
	mov rsi, qword ptr [rcx + 20392]
	lea rax, [rcx + 20392]
	cmp rsi, r15
	sete dil
	cmp rbx, rcx
	sete r8b
	or r8b, dil
	cmovne rdx, rsi
	cmovne rcx, rax
	cmp rdx, r15
	sete al
.L18f5b1:
	mov rbx, rcx
	mov qword ptr [rip + wound_healing_ped], rcx
.L18f5bb:
	cmp dword ptr [rip + is_wound_healing_reset_requested], 0
	je .L18f5c8
	and dword ptr [rbx + 24], 0
.L18f5c8:
	test al, al
	je .L18f5d5
	cmp dword ptr [rip + is_wound_healing_reset_requested], 0
	je .L18f5ea
.L18f5d5:
	mov rdi, rbx
	call restore_ped_wounds
	mov qword ptr [rbx], r15
	mov dword ptr [rip + is_wound_healing_reset_requested], 0
.L18f5ea:
	mov rax, qword ptr [r14]
	mov rdi, r12
	mov qword ptr [rbx + 8], rax
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [rbx + 16], rax
	call get_vehicle_type_data
	mov edi, dword ptr [r12 + 156]
	mov r13, rax
	mov eax, GAME_CODE_18563B0
	call rax
	mov edi, dword ptr [r12 + 156]
	mov r15, rax
	mov eax, GAME_CODE_9875E0
	mov qword ptr [rbp - 104], r12
	call rax
	mov r14, rax
	test r15, r15
	je .L18f69b
	xor r12d, r12d
.L18f634:
	cmp r12, 2
	je .L18f69b
	mov eax, dword ptr [r15 + 4*r12 + 676]
	mov edx, dword ptr [rbx + 4*r12 + 28]
	lea ecx, [rax + 100]
	cmp ecx, edx
	jge .L18f674
	mov ecx, dword ptr [rbx + 4*r12 + 36]
	lea esi, [rax + 1]
	cmp ecx, eax
	mov edi, ecx
	cmovg edi, esi
	test ecx, ecx
	cmove edi, esi
	mov rsi, r15
	mov dword ptr [rbx + 4*r12 + 36], edi
	mov edi, r12d
	call call_wound_slot_setter
	jmp .L18f684
.L18f674:
	cmp eax, 10000
	jg .L18f684
	cmp eax, edx
	jle .L18f684
	mov dword ptr [rbx + 4*r12 + 28], eax
.L18f684:
	inc r12
	jmp .L18f634
.L18f689:
	add rsp, 200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L18f69b:
	test r14, r14
	je .L18f6ef
	vmovss xmm1, dword ptr [r14 + 2416]
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vucomiss xmm0, xmm1
	jb .L18f6ef
	vmovss xmm0, dword ptr [r14 + 2428]
	vucomiss xmm1, xmm0
	jbe .L18f6ef
	cmp dword ptr [rbx + 44], 0
	je .L18f6d1
	vmovss xmm0, dword ptr [rbx + 48]
.L18f6d1:
	vmovss dword ptr [rbx + 48], xmm0
	mov dword ptr [rbx + 44], 1
	vmovss xmm0, dword ptr [r14 + 2416]
	vmovss dword ptr [r14 + 2428], xmm0
.L18f6ef:
	test r13, r13
	je .L18f73b
	mov eax, dword ptr [r13 + 5120]
	cmp eax, 64
	push 64
	pop rcx
	cmovb ecx, eax
	imul rax, rcx, 40
	push 1
	pop rcx
	xor edx, edx
	vxorps xmm0, xmm0, xmm0
	xor esi, esi
.L18f713:
	cmp rax, rsi
	je .L18f733
	vmovss xmm1, dword ptr [r13 + rsi + 28]
	vucomiss xmm1, xmm0
	jbe .L18f72d
	and dword ptr [r13 + rsi + 28], 0
	mov edx, ecx
.L18f72d:
	add rsi, 40
	jmp .L18f713
.L18f733:
	test edx, edx
	sete byte ptr [rbp - 41]
	jmp .L18f73f
.L18f73b:
	mov byte ptr [rbp - 41], 1
.L18f73f:
	lea rax, [rbx + 52]
	xor r14d, r14d
	mov qword ptr [rbp - 64], rax
	mov dword ptr [rbp - 76], 0
	mov qword ptr [rbp - 88], 0
	mov qword ptr [rbp - 96], rbx
	mov qword ptr [rbp - 56], r13
.L18f761:
	mov rdi, r13
	mov esi, r14d
	call get_vehicle_part_definition
	test rax, rax
	je .L18fac2
	mov rdi, rbx
	mov rsi, rax
	mov r12, rax
	call find_matching_wound
	mov r13, rax
	mov eax, dword ptr [r12 + 624]
	cmp eax, dword ptr [GAME_D17DB54]
	jae .L18f7a1
	mov rcx, qword ptr [rbp - 112]
	mov r15, qword ptr [rcx + 8*rax]
	jmp .L18f7a4
.L18f7a1:
	xor r15d, r15d
.L18f7a4:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L18fab6
	cmp dword ptr [r15 + 4], 0
	jne .L18fab6
	test byte ptr [r12 + 128], 4
	jne .L18fab6
	test r13, r13
	je .L18f8fc
.L18f7d7:
	mov rax, r13
	sub rax, qword ptr [rbp - 64]
	mov ecx, 164
	mov ebx, 144
	cqo
	idiv rcx
	mov byte ptr [rbp + rax - 240], 1
.L18f7f5:
	lea rax, [rbx - 144]
	cmp rax, 432
	jae .L18f86d
	cmp byte ptr [r12 + rbx + 125], 0
	je .L18f864
	vmovss xmm0, dword ptr [r13 + 144]
	lea r15, [r12 + rbx]
	vaddss xmm1, xmm0, dword ptr [rip + int_2405d4]
	vmovss xmm2, dword ptr [r15]
	vucomiss xmm2, xmm1
	jbe .L18f83b
	mov rdi, r15
	mov eax, GAME_CODE_2BD4550
	call rax
	vmovss xmm2, dword ptr [r15]
.L18f83b:
	mov rdi, r15
	vmovss dword ptr [rbp - 72], xmm2
	mov byte ptr [r12 + rbx + 128], 1
	call is_wound_expired
	vmovss xmm0, dword ptr [rbp - 72]
	or byte ptr [r12 + rbx + 124], al
	vmovss dword ptr [r13 + 144], xmm0
.L18f864:
	add rbx, 144
	jmp .L18f7f5
.L18f86d:
	cmp byte ptr [r13 + 162], 0
	je .L18f88f
	vmovss xmm0, dword ptr [r13 + 148]
	vmovss dword ptr [r12 + 116], xmm0
	mov byte ptr [r13 + 162], 0
.L18f88f:
	or byte ptr [r12 + 128], -128
	vmovss xmm0, dword ptr [GAME_EBC53A4]
	cmp byte ptr [rbp - 41], 0
	mov rbx, qword ptr [rbp - 96]
	vsubss xmm0, xmm0, dword ptr [r13 + 144]
	mov r13, qword ptr [rbp - 56]
	vmovss dword ptr [r12 + 656], xmm0
	jne .L18f8de
	mov rdi, r13
	mov rsi, r12
	mov eax, GAME_CODE_2BDC5B0
	call rax
	mov rdi, r13
	mov rsi, r12
	xor edx, edx
	mov eax, GAME_CODE_2BD63C0
	call rax
.L18f8de:
	mov rcx, qword ptr [rbp - 88]
	test rcx, rcx
	je .L18f961
	mov eax, dword ptr [r12 + 96]
	cmp eax, dword ptr [rcx + 96]
	cmovb rcx, r12
	mov qword ptr [rbp - 88], rcx
	jmp .L18faba
.L18f8fc:
	movsxd rax, dword ptr [rbx + 24]
	cmp rax, 124
	je .L18fab6
	xor r13d, r13d
	xor ebx, ebx
	mov qword ptr [rbp - 72], rax
.L18f913:
	cmp r13, 431
	ja .L18f96a
	cmp byte ptr [r12 + r13 + 269], 0
	je .L18f954
	vmovss xmm0, dword ptr [r12 + r13 + 168]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	push 1
	pop rax
	ja .L18f956
	lea rax, [r12 + 144]
	lea rdi, [rax + r13]
	call is_wound_expired
	xor eax, 1
	jmp .L18f956
.L18f954:
	xor eax, eax
.L18f956:
	or ebx, eax
	add r13, 144
	jmp .L18f913
.L18f961:
	mov qword ptr [rbp - 88], r12
	jmp .L18faba
.L18f96a:
	test ebx, ebx
	je .L18fab2
	mov rdx, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 96]
	mov rsi, qword ptr [rbp - 64]
	vxorps xmm3, xmm3, xmm3
	lea eax, [rdx + 1]
	mov dword ptr [rcx + 24], eax
	imul rax, rdx, 164
	vmovss xmm0, dword ptr [r12 + 8]
	vmovss xmm1, dword ptr [r12 + 116]
	vmovsd xmm2, qword ptr [r12]
	mov ecx, dword ptr [r12 + 624]
	mov edx, dword ptr [r12 + 132]
	mov r15d, dword ptr [r15 + 12]
	lea r13, [rsi + rax]
	vmovups ymmword ptr [rsi + rax + 96], ymm3
	vmovups ymmword ptr [rsi + rax + 64], ymm3
	vmovups ymmword ptr [rsi + rax + 32], ymm3
	vmovups ymmword ptr [rsi + rax], ymm3
	and dword ptr [rsi + rax + 128], 0
	mov rdi, r13
	vmovsd qword ptr [rsi + rax + 132], xmm2
	vmovss dword ptr [rsi + rax + 140], xmm0
	and dword ptr [rsi + rax + 144], 0
	vmovss dword ptr [rsi + rax + 148], xmm1
	mov dword ptr [rsi + rax + 152], ecx
	mov dword ptr [rsi + rax + 156], edx
	and dword ptr [rsi + rax + 160], 0
	mov rsi, qword ptr [rbp - 104]
	mov rdx, r12
	mov eax, GAME_CODE_85519B0
	vzeroupper
	call rax
	xor eax, eax
.L18fa29:
	cmp rax, 432
	jae .L18fa76
	cmp byte ptr [r12 + rax + 269], 0
	je .L18fa6e
	vmovss xmm0, dword ptr [r12 + rax + 184]
	vmovss dword ptr [r13 + 124], xmm0
	mov cl, byte ptr [r12 + rax + 272]
	mov byte ptr [r13 + 160], cl
	vmovss xmm0, dword ptr [r12 + rax + 144]
	vmovss dword ptr [r13 + 144], xmm0
.L18fa6e:
	add rax, 144
	jmp .L18fa29
.L18fa76:
	test r15w, 1026
	je .L18faaa
	vmovss xmm0, dword ptr [GAME_D1C6644]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L18faaa
	vmovss xmm0, dword ptr [GAME_D1C6644]
	vmovss xmm1, dword ptr [r13 + 28]
	vdivss xmm0, xmm1, xmm0
	vmovss dword ptr [r13 + 28], xmm0
.L18faaa:
	inc dword ptr [rbp - 76]
	jmp .L18f7d7
.L18fab2:
	mov rbx, qword ptr [rbp - 96]
.L18fab6:
	mov r13, qword ptr [rbp - 56]
.L18faba:
	inc r14d
	jmp .L18f761
.L18fac2:
	mov eax, dword ptr [rbx + 24]
	lea rsi, [rbp - 240]
	xor edi, edi
	mov ecx, eax
	sar ecx, 31
	andn ecx, ecx, eax
	imul rdx, rcx, 164
	xor ecx, ecx
.L18fae1:
	cmp rdx, rdi
	je .L18fb0c
	xor r8d, r8d
	cmp byte ptr [rsi], 0
	jne .L18fafd
	xor r8d, r8d
	cmp byte ptr [rbx + rdi + 213], 0
	sete r8b
.L18fafd:
	add ecx, r8d
	inc rsi
	add rdi, 164
	jmp .L18fae1
.L18fb0c:
	test ecx, ecx
	mov r15d, 0
	setne r9b
	cmp ecx, dword ptr [rbp - 76]
	movzx edx, word ptr [GAME_D18FAA6]
	setle cl
	xor r8d, r8d
	cmp dx, 512
	jne .L18fb3e
	test dword ptr [rip + game_blocking_state_flags], 8
	sete r15b
.L18fb3e:
	mov r13, qword ptr [rbp - 64]
	and r9b, cl
	xor r14d, r14d
	xor r12d, r12d
.L18fb4b:
	movsxd rcx, eax
	cmp r14, rcx
	jge .L18fc34
	mov dl, byte ptr [rbp + r14 - 240]
	test dl, dl
	sete cl
	test r9b, r9b
	je .L18fb8a
	test dl, dl
	je .L18fb7a
	mov byte ptr [r13 + 161], 0
	jmp .L18fbff
.L18fb7a:
	cmp byte ptr [r13 + 161], 0
	mov cl, 1
	je .L18fc25
.L18fb8a:
	mov byte ptr [r13 + 161], cl
	and cl, r15b
	cmp cl, 1
	jne .L18fbff
	mov al, byte ptr [r13 + 162]
	cmp al, 4
	jb .L18fbb0
	test dword ptr [rip + menu_frame_counter], 504
	jne .L18fbff
.L18fbb0:
	cmp al, 1
	mov rsi, r13
	mov ebx, r9d
	adc r8d, 0
	cmp al, 4
	adc al, 0
	mov qword ptr [rbp - 72], r8
	mov byte ptr [r13 + 162], al
	mov byte ptr [r13 + 163], 1
	mov rdi, qword ptr [rbp - 104]
	mov eax, GAME_CODE_8556CB0
	vmovss xmm0, dword ptr [r13 + 144]
	mov edx, dword ptr [r13 + 156]
	cmp edx, 1
	adc edx, 0
	call rax
	mov r9d, ebx
	mov rbx, qword ptr [rbp - 96]
	mov r8, qword ptr [rbp - 72]
.L18fbff:
	mov eax, r12d
	cmp r14, rax
	je .L18fc1f
	movsxd rax, r12d
	mov ecx, 164
	mov rsi, r13
	imul rdi, rax, 164
	add rdi, qword ptr [rbp - 64]
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
.L18fc1f:
	mov eax, dword ptr [rbx + 24]
	inc r12d
.L18fc25:
	inc r14
	add r13, 164
	jmp .L18fb4b
.L18fc34:
	mov dword ptr [rbx + 24], r12d
	test r8d, r8d
	je .L18fc51
	lea rdi, [rip + aWoundsDOfDWere]
	mov esi, r8d
	mov edx, r12d
	xor eax, eax
	call write_log_line
.L18fc51:
	mov r15, qword ptr [rbp - 88]
	mov r14, qword ptr [rbp - 56]
	test r15, r15
	je .L18f4a6
	cmp dword ptr [r14 + 5140], 125
	jb .L18f4a6
	mov rdi, rbx
	mov rsi, r15
	call find_matching_wound
	test rax, rax
	je .L18f4a6
	movsxd rcx, dword ptr [rbx + 24]
	mov rsi, qword ptr [rbp - 64]
	mov rdi, rax
	mov eax, GAME_CODE_302FFA0
	dec rcx
	mov dword ptr [rbx + 24], ecx
	imul rcx, rcx, 164
	add rsi, rcx
	mov ecx, 164
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov rdi, r14
	mov rsi, r15
	call rax
	jmp .L18f4a6
	.size update_wound_healing, . - update_wound_healing
.endif

// Unsure: writes a per-index float value on a ped, remembering it for two player slots.
.ifndef FROM_C_set_ped_damage_multiplier
	.section .text.set_ped_damage_multiplier,"ax",@progbits
	.globl set_ped_damage_multiplier
	.type set_ped_damage_multiplier,@function
set_ped_damage_multiplier:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov r14d, esi
	mov rbx, rdi
	vpxor xmm0, xmm0, xmm0
	test edx, edx
	je .L18fcf4
.L18fcd1:
	movsxd rcx, r14d
	vmovd r8d, xmm0
	push 4
	pop rdx
	mov edi, NATIVE_SET_PED_DAMAGE_TYPE_MODIFIER
	mov rsi, rbx
	xor r9d, r9d
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp call_native_int
.L18fcf4:
	vmovd xmm0, dword ptr [rip + int_23fd10]
	cmp dword ptr [rip + is_invisibility_enabled], 0
	je .L18fd28
	cmp dword ptr [rip + is_player_control_blocked], 0
	jne .L18fd28
	mov eax, 132224
	xor ecx, ecx
	bt eax, r14d
	lea rax, [rip + data_2443c8]
	setae cl
	vmovd xmm0, dword ptr [rax + 4*rcx]
.L18fd28:
	lea eax, [r14 - 7]
	cmp eax, 1
	ja .L18fd67
	cmp dword ptr [rip + ped_damage_multiplier_table], 0
	je .L18fd67
	lea rdi, [rip + block_2ee6e8]
	mov rsi, rbx
	vmovd dword ptr [rbp - 20], xmm0
	call are_handles_equal
	vmovd xmm0, dword ptr [rbp - 20]
	test eax, eax
	je .L18fd67
	mov eax, r14d
	lea rcx, [rip + ped_damage_multiplier_table]
	vmovd dword ptr [rcx + 4*rax + 4], xmm0
.L18fd67:
	cmp dword ptr [rip + is_player_control_blocked], 0
	je .L18fcd1
	mov eax, 138646
	bt eax, r14d
	jae .L18fcd1
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size set_ped_damage_multiplier, . - set_ped_damage_multiplier
.endif

// Applies a toggle callback to the current ped and undoes it on the previous ped when it changes.
.ifndef FROM_C_apply_toggle_to_ped
	.section .text.apply_toggle_to_ped,"ax",@progbits
	.globl apply_toggle_to_ped
	.type apply_toggle_to_ped,@function
apply_toggle_to_ped:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp dword ptr [rsi], 0
	mov r15, rcx
	mov r14, rdx
	mov rbx, rsi
	mov r12d, edi
	je .L18fde8
	test r12d, r12d
	je .L18fdcc
	lea rdi, [rbx + 8]
	mov rsi, r14
	mov r13d, r8d
	call are_handles_equal
	test eax, eax
	je .L18fdcc
	test r13d, r13d
	je .L18fe0b
	push 2
	jmp .L18fdef
.L18fdcc:
	lea r13, [rbx + 8]
	mov rdi, r13
	call get_entity_from_handle
	test rax, rax
	je .L18fde5
	mov rdi, r13
	xor esi, esi
	call r15
.L18fde5:
	and dword ptr [rbx], 0
.L18fde8:
	test r12d, r12d
	je .L18fe0b
	push 1
.L18fdef:
	pop rsi
	mov rdi, r14
	call r15
	mov dword ptr [rbx], 1
	mov rax, qword ptr [r14]
	mov qword ptr [rbx + 8], rax
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [rbx + 16], rax
.L18fe0b:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_toggle_to_ped, . - apply_toggle_to_ped
.endif

// Toggles ped config flag 3 and related behaviour, restoring the earlier flag value.
.ifndef FROM_C_set_ped_config_flag_option
	.section .text.set_ped_config_flag_option,"ax",@progbits
	.globl set_ped_config_flag_option
	.type set_ped_config_flag_option,@function
set_ped_config_flag_option:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdi
	push 1
	pop rbx
	test esi, esi
	je .L18fe5d
	xor r15d, r15d
	cmp esi, 1
	jne .L18fe58
	push 3
	pop rdx
	push 3
	pop rcx
	mov edi, NATIVE_GET_PED_CONFIG_FLAG
	mov rsi, r14
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	and eax, 1
	mov dword ptr [rip + player_int_2f4dd8], eax
.L18fe58:
	mov rcx, rbx
	jmp .L18fe6c
.L18fe5d:
	xor ecx, ecx
	cmp dword ptr [rip + is_player_control_blocked], 0
	mov r15b, 1
	setne cl
.L18fe6c:
	push 3
	pop rdx
	mov edi, NATIVE_SET_PED_CAN_BE_KNOCKED_OFF_VEHICLE
	mov rsi, r14
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov eax, dword ptr [rip + player_int_2f4dd8]
	test r15b, r15b
	cmovne rbx, rax
	push 4
	pop rdx
	push 3
	pop rcx
	mov edi, NATIVE_SET_PED_CONFIG_FLAG
	mov rsi, r14
	mov r8, rbx
	xor r9d, r9d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp call_native_int
	.size set_ped_config_flag_option, . - set_ped_config_flag_option
.endif

// Unsure: sets a small float value on the ped when on and zero when off.
.ifndef FROM_C_set_ped_float_option
	.section .text.set_ped_float_option,"ax",@progbits
	.globl set_ped_float_option
	.type set_ped_float_option,@function
set_ped_float_option:
	xor edx, edx
	xor r8d, r8d
	test esi, esi
	mov ecx, 1028443341
	mov rax, rdi
	setne r8b
	cmove rcx, rdx
	push 4
	pop rdx
	mov edi, NATIVE_SET_PED_CAPSULE
	mov rsi, rax
	xor r9d, r9d
	jmp call_native_int
	.size set_ped_float_option, . - set_ped_float_option
.endif

// Unsure: passes an on/off switch to a ped native.
.ifndef FROM_C_set_ped_bool_option
	.section .text.set_ped_bool_option,"ax",@progbits
	.globl set_ped_bool_option
	.type set_ped_bool_option,@function
set_ped_bool_option:
	xor ecx, ecx
	test esi, esi
	mov rax, rdi
	setne cl
	push 3
	pop rdx
	mov edi, NATIVE_DISABLE_PED_PAIN_AUDIO
	mov rsi, rax
	xor r8d, r8d
	xor r9d, r9d
	jmp call_native_int
	.size set_ped_bool_option, . - set_ped_bool_option
.endif

// Unsure: flips a flag in the ped's internal data and calls a game function to refresh it.
.ifndef FROM_C_set_ped_animation_speed_flag
	.section .text.set_ped_animation_speed_flag,"ax",@progbits
	.globl set_ped_animation_speed_flag
	.type set_ped_animation_speed_flag,@function
set_ped_animation_speed_flag:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14d, esi
	call get_entity_from_handle
	mov rdi, rax
	call get_ped_movement_data
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	test eax, eax
	je .L18ffb7
	test r14d, r14d
	je .L18ff3b
	cmp dword ptr [rbx + 24], 0
	jne .L18ffb7
.L18ff3b:
	xor r13d, r13d
	test r14d, r14d
	setne byte ptr [rbp - 41]
	setne r12b
	mov r14d, dword ptr [rbx + 26152]
	test r14d, r14d
	je .L18ffb7
	mov r15, qword ptr [rbx + 26160]
	mov rax, qword ptr [rbx + 7856]
	mov rdi, r15
	mov qword ptr [rbp - 56], rax
	call is_valid_pointer
	test eax, eax
	je .L18ffb7
	mov r13b, r12b
	cmp dword ptr [rbx + 24], r13d
	je .L18ff9c
	mov r12, qword ptr [rbp - 56]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L18ff9c
	mov byte ptr [r12 + 1162], 1
	mov r14d, dword ptr [rbx + 26152]
.L18ff9c:
	lea rdx, [rbp - 41]
	mov eax, GAME_CODE_2B2B600
	mov edi, r14d
	mov rsi, r15
	call rax
	cmp dword ptr [rbx + 24], r13d
	je .L18ffb7
	and dword ptr [rbx + 84], 0
.L18ffb7:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size set_ped_animation_speed_flag, . - set_ped_animation_speed_flag
.endif

// Unsure: switches a ped state on or off, skipping if a check native already says so.
.ifndef FROM_C_set_ped_state_toggle
	.section .text.set_ped_state_toggle,"ax",@progbits
	.globl set_ped_state_toggle
	.type set_ped_state_toggle,@function
set_ped_state_toggle:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, esi
	mov rbx, rdi
	test esi, esi
	je .L18fff3
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_USING_ACTION_MODE
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L190018
.L18fff3:
	xor ecx, ecx
	test r14d, r14d
	setne cl
	push 4
	pop rdx
	mov edi, NATIVE_SET_PED_USING_ACTION_MODE
	mov r8d, 4294967295
	mov rsi, rbx
	xor r9d, r9d
	pop rbx
	pop r14
	pop rbp
	jmp call_native_int
.L190018:
	pop rbx
	pop r14
	pop rbp
	ret
	.size set_ped_state_toggle, . - set_ped_state_toggle
.endif

// Unsure: sets a ped float to a large value when on and back to default when off.
.ifndef FROM_C_set_ped_limit_value
	.section .text.set_ped_limit_value,"ax",@progbits
	.globl set_ped_limit_value
	.type set_ped_limit_value,@function
set_ped_limit_value:
	mov rax, rdi
	mov ecx, 1203982336
	test esi, esi
	je .L19003f
.L190029:
	push 3
	pop rdx
	mov edi, NATIVE_SET_PED_MAX_TIME_UNDERWATER
	mov rsi, rax
	xor r8d, r8d
	xor r9d, r9d
	jmp call_native_int
.L19003f:
	cmp dword ptr [rip + int_2ee0b4], 0
	je .L190049
	ret
.L190049:
	mov ecx, 3212836864
	jmp .L190029
	.size set_ped_limit_value, . - set_ped_limit_value
.endif

// Writes a saved wound and damage snapshot back onto the ped and clears the record.
.ifndef FROM_C_restore_ped_wounds
	.section .text.restore_ped_wounds,"ax",@progbits
	.globl restore_ped_wounds
	.type restore_ped_wounds,@function
restore_ped_wounds:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	add rdi, 8
	call get_entity_from_handle
	xor r14d, r14d
	test rax, rax
	je .L190282
	mov rdi, rax
	mov r12, rax
	call get_vehicle_type_data
	mov edi, dword ptr [r12 + 156]
	mov r15, rax
	mov eax, GAME_CODE_18563B0
	call rax
	mov edi, dword ptr [r12 + 156]
	mov r13, rax
	mov eax, GAME_CODE_9875E0
	call rax
	mov qword ptr [rbp - 48], rax
	test r13, r13
	je .L190264
	xor r12d, r12d
.L190239:
	cmp r12, 2
	je .L190264
	mov edx, dword ptr [rbx + 4*r12 + 36]
	test edx, edx
	je .L19025f
	cmp edx, dword ptr [r13 + 4*r12 + 676]
	jg .L19025f
	dec edx
	mov edi, r12d
	mov rsi, r13
	call call_wound_slot_setter
.L19025f:
	inc r12
	jmp .L190239
.L190264:
	mov rax, qword ptr [rbp - 48]
	test rax, rax
	je .L190285
	cmp dword ptr [rbx + 44], 0
	je .L190285
	vmovss xmm0, dword ptr [rbx + 48]
	vmovss dword ptr [rax + 2428], xmm0
	jmp .L190285
.L190282:
	xor r15d, r15d
.L190285:
	mov r13d, GAME_CODE_302FFA0
.L19028b:
	mov rdi, r15
	mov esi, r14d
	call get_vehicle_part_definition
	test rax, rax
	je .L19032d
	mov rdi, rbx
	mov rsi, rax
	mov r12, rax
	call find_matching_wound
	test rax, rax
	je .L190325
	cmp byte ptr [rax + 163], 0
	je .L1902c9
	mov rdi, r15
	mov rsi, r12
	call r13
	dec r14d
	jmp .L190325
.L1902c9:
	xor ecx, ecx
.L1902cb:
	cmp rcx, 432
	jae .L19031c
	cmp byte ptr [r12 + rcx + 269], 0
	je .L190313
	mov dl, byte ptr [rax + 160]
	mov byte ptr [r12 + rcx + 272], dl
	mov byte ptr [r12 + rcx + 268], 0
	vmovss xmm0, dword ptr [GAME_EBC53A4]
	vmovss dword ptr [r12 + rcx + 156], xmm0
	vmovss dword ptr [r12 + rcx + 152], xmm0
.L190313:
	add rcx, 144
	jmp .L1902cb
.L19031c:
	and byte ptr [r12 + 128], 127
.L190325:
	inc r14d
	jmp .L19028b
.L19032d:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 20], ymm0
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
	.size restore_ped_wounds, . - restore_ped_wounds
.endif

// Calls one of two fixed game functions to set a ped damage slot.
.ifndef FROM_C_call_wound_slot_setter
	.section .text.call_wound_slot_setter,"ax",@progbits
	.globl call_wound_slot_setter
	.type call_wound_slot_setter,@function
call_wound_slot_setter:
.if GAME_VERSION == 1002
	test edi, edi
	mov eax, 99164880
	mov ecx, 31762992
	mov rdi, rsi
	mov esi, edx
	cmove rcx, rax
	jmp rcx
.else
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edx
	test edi, edi
	je .Lv3_190788
	mov dword ptr [rsi + 680], ebx
	mov rax, qword ptr [rsi + 8]
	and rax, -16
	mov edi, dword ptr [rax + 156]
	mov eax, 31262976
	call rax
	test rax, rax
	je .Lv3_190781
	mov rdi, qword ptr [rax + 232]
	test rdi, rdi
	je .Lv3_190781
	mov eax, 31263136
	jmp .Lv3_190790
.Lv3_190781:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lv3_190788:
	mov eax, 31263056
	mov rdi, rsi
.Lv3_190790:
	mov esi, ebx
	add rsp, 8
	pop rbx
	pop rbp
	jmp rax
.endif
	.size call_wound_slot_setter, . - call_wound_slot_setter
.endif

// Finds a wound entry with the same type and nearly the same position.
.ifndef FROM_C_find_matching_wound
	.section .text.find_matching_wound,"ax",@progbits
	.globl find_matching_wound
	.type find_matching_wound,@function
find_matching_wound:
	movsxd rax, dword ptr [rdi + 24]
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	vmovss xmm1, dword ptr [rip + int_2403c8]
	imul rax, rax, 164
	lea rcx, [rdi + rax + 52]
	add rdi, 184
.L19038b:
	lea rax, [rdi - 132]
	cmp rax, rcx
	jae .L1903e5
	mov edx, dword ptr [rdi + 20]
	cmp edx, dword ptr [rsi + 624]
	jne .L1903dc
	vmovss xmm2, dword ptr [rdi]
	vsubss xmm2, xmm2, dword ptr [rsi]
	vandps xmm2, xmm2, xmm0
	vucomiss xmm1, xmm2
	jbe .L1903dc
	vmovss xmm2, dword ptr [rdi + 4]
	vsubss xmm2, xmm2, dword ptr [rsi + 4]
	vandps xmm2, xmm2, xmm0
	vucomiss xmm1, xmm2
	jbe .L1903dc
	vmovss xmm2, dword ptr [rdi + 8]
	vsubss xmm2, xmm2, dword ptr [rsi + 8]
	vandps xmm2, xmm2, xmm0
	vucomiss xmm1, xmm2
	ja .L1903e7
.L1903dc:
	add rdi, 164
	jmp .L19038b
.L1903e5:
	xor eax, eax
.L1903e7:
	ret
	.size find_matching_wound, . - find_matching_wound
.endif

// Checks whether a wound's age has passed its start time plus lifetime.
.ifndef FROM_C_is_wound_expired
	.section .text.is_wound_expired,"ax",@progbits
	.globl is_wound_expired
	.type is_wound_expired,@function
is_wound_expired:
	vmovss xmm0, dword ptr [rdi + 44]
	vxorps xmm2, xmm2, xmm2
	xor eax, eax
	vucomiss xmm0, xmm2
	jb .L190415
	vmovss xmm1, dword ptr [rdi + 64]
	vucomiss xmm1, xmm2
	jb .L190415
	vmovss xmm2, dword ptr [rdi]
	vaddss xmm0, xmm0, xmm1
	xor eax, eax
	vucomiss xmm2, xmm0
	setae al
.L190415:
	ret
	.size is_wound_expired, . - is_wound_expired
.endif

// Checks the player ped's model class against one hash.
.ifndef FROM_C_is_player_model_human
	.section .text.is_player_model_human,"ax",@progbits
	.globl is_player_model_human
	.type is_player_model_human,@function
is_player_model_human:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	xor ebx, ebx
	test eax, eax
	je .L1b54d9
	mov r14, qword ptr [r14 + 32]
	jmp .L1b54dc
.L1b54d9:
	xor r14d, r14d
.L1b54dc:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L1b54f8
	xor ebx, ebx
	cmp dword ptr [r14 + 612], 4138141302
	sete bl
.L1b54f8:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_player_model_human, . - is_player_model_human
.endif
