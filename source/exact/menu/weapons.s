// The exact code of menu/weapons.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Runs weapon carry limits, removal, storage and restore.
.ifndef FROM_C_update_weapon_inventory_options
	.section .text.update_weapon_inventory_options,"ax",@progbits
	.globl update_weapon_inventory_options
	.type update_weapon_inventory_options,@function
update_weapon_inventory_options:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 840
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 800], ymm0
	cmp dword ptr [rip + weapons_int_2f17b8], 0
	mov r14, qword ptr [rip + weapons_long_2f17c0]
	setne al
	test r14, r14
	setne cl
	or cl, al
	cmp cl, 1
	jne .L8b89b
	cmp dword ptr [rip + weapons_int_2f17b8], 0
	je .L8b7dc
	vzeroupper
	call get_player_inventory
	mov r14, qword ptr [rip + weapons_long_2f17c0]
	mov rbx, rax
	jmp .L8b7de
.L8b7dc:
	xor ebx, ebx
.L8b7de:
	test r14, r14
	je .L8b840
	cmp r14, rbx
	je .L8b840
	mov rdi, r14
	vzeroupper
	call is_valid_pointer
	lea rdx, [rip + aChangedByTheGa]
	test eax, eax
	je .L8b827
	cmp dword ptr [r14 + 964], 64
	jne .L8b827
	cmp dword ptr [r14 + 968], 64
	jne .L8b827
	mov rax, qword ptr [rip + weapons_long_2f17c8]
	lea rdx, [rip + data_259a9e]
	mov qword ptr [r14 + 964], rax
.L8b827:
	lea rdi, [rip + aWeapCarryInvXL]
	mov rsi, r14
	xor eax, eax
	call write_log_line
	and qword ptr [rip + weapons_long_2f17c0], 0
.L8b840:
	test rbx, rbx
	je .L8b89b
	mov r14d, 964
	lea r12, [rip + weapons_long_2f17c0]
	lea r15, [rip + aWeapCarryInvXX]
.L8b859:
	cmp r14, 972
	je .L8b89b
	mov ecx, dword ptr [rbx + r14]
	cmp ecx, 64
	je .L8b895
	mov rdi, r15
	mov rsi, rbx
	mov edx, r14d
	xor eax, eax
	mov dword ptr [r14 + r12 - 956], ecx
	mov dword ptr [rbx + r14], 64
	mov qword ptr [rip + weapons_long_2f17c0], rbx
	vzeroupper
	call write_log_line
.L8b895:
	add r14, 4
	jmp .L8b859
.L8b89b:
	cmp dword ptr [rip + weapon_protection_request], 0
	jne .L8b8c0
	cmp dword ptr [rip + weapon_effect_switch_pair], 0
	mov edx, dword ptr [rip + int_2f17d4]
	sete al
	test edx, edx
	setne cl
	or cl, al
	push 1
	pop rax
	jne .L8b8d3
.L8b8c0:
	mov edi, GAME_E0DBCB0
	vzeroupper
	call read_game_global_pointer
	mov edx, dword ptr [rip + int_2f17d4]
.L8b8d3:
	movabs rcx, 627065228900
	lea rsi, [rip + weapons_data_2c9000]
	mov qword ptr [rcx + 20], rax
	xor eax, eax
	or edx, dword ptr [rip + weapon_protection_request]
	lea rdx, [rip + data_2f1718]
	setne al
	mov dword ptr [rcx + 12], eax
	xor eax, eax
.L8b8ff:
	mov edi, dword ptr [rip + weapon_effect_switch_pair]
	cmp rax, 12
	je .L8b94b
	test edi, edi
	je .L8b914
	mov edi, dword ptr [rax + rsi]
	jmp .L8b930
.L8b914:
	test rax, rax
	sete dil
	cmp dword ptr [rip + int_2f17d4], 0
	setne r8b
	and r8b, dil
	movzx edi, r8b
	shl edi, 9
.L8b930:
	mov r8d, dword ptr [rax + rdx]
	or r8d, edi
	mov dword ptr [rax + rcx], r8d
	cmp rax, 8
	je .L8b945
	mov dword ptr [rcx + rax + 28], edi
.L8b945:
	add rax, 4
	jmp .L8b8ff
.L8b94b:
	xor eax, eax
	or edi, dword ptr [rip + int_2f17d4]
	setne al
	mov dword ptr [rcx + 16], eax
	cmp dword ptr [rip + weapons_int_2f17d8], 0
	jne .L8b9d0
	cmp qword ptr [rip + held_weapon_action_handle], 0
	jne .L8b9d0
	cmp dword ptr [rip + weapons_int_2f1808], 0
	jne .L8b9d0
	cmp dword ptr [rip + is_weapon_test_blocked], 0
	jne .L8b9d0
	mov eax, dword ptr [rip + storm_job_mode]
	cmp eax, 1
	je .L8b9d0
	mov rax, qword ptr [rip + weapon_shared_block]
	cmp dword ptr [rax], 0
	jne .L8b9d0
	cmp dword ptr [rip + weapons_int_2f1818], 0
	jne .L8b9d0
	cmp dword ptr [rip + weapons_int_2f181c], 0
	jne .L8b9d0
	mov eax, dword ptr [rip + is_blast_protection_requested]
	or eax, dword ptr [rip + weapons_int_2f1820]
	jne .L8b9d0
	mov eax, dword ptr [rip + weapons_int_2f185c]
	or eax, dword ptr [rip + weapons_int_2f1850]
	jne .L8b9d0
	cmp dword ptr [rip + weapon_effect_switch_pair], 0
	je .L8ea0f
.L8b9d0:
	lea rdi, [rbp - 112]
	lea rsi, [rbp - 208]
	vzeroupper
	call get_player_position
	test eax, eax
	je .L8e268
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	lea rbx, [rbp - 816]
	lea rdi, [rbp - 112]
	mov qword ptr [rbp - 248], rax
	mov rsi, rbx
	call get_ped_vehicle
	lea r14, [rbp - 800]
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	xor r15d, r15d
	mov rcx, r14
	call call_native_guarded
	mov rdi, rbx
	call get_entity_from_handle
	mov rdi, r14
	mov qword ptr [rbp - 304], rax
	call get_entity_from_handle
	mov qword ptr [rbp - 320], rax
	cmp dword ptr [rip + int_2f17a4], 0
	je .L8bab5
	mov ebx, dword ptr [rip + int_2f17a8]
	mov edi, ebx
	call find_weapon_index
	mov r14d, eax
	lea rdi, [rip + weapons_int_2f1920]
	push 20
	pop rdx
	xor esi, esi
	call memset
	mov eax, dword ptr [rip + int_2f17a4]
	lea edx, [r14 - 64]
	mov dword ptr [rip + weapons_int_2f1920], eax
	mov ecx, dword ptr [rip + menu_frame_counter]
	add ecx, -4
	cmp edx, 40
	cmovae ebx, r15d
	test r14d, r14d
	mov dword ptr [rip + weapon_give_step_at], ecx
	cmovs ebx, r15d
	mov dword ptr [rip + weapons_int_2f1930], ebx
	mov dword ptr [rip + int_2f17a4], r15d
	and dword ptr [rip + int_2f17a8], 0
	jmp .L8babb
.L8bab5:
	mov eax, dword ptr [rip + weapons_int_2f1920]
.L8babb:
	test eax, eax
	je .L8bc91
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + weapon_give_step_at]
	cmp eax, 4
	jb .L8bc91
	call get_player_inventory
	test rax, rax
	je .L8baf6
	mov r12, qword ptr [rax + 952]
	mov r14d, dword ptr [rax + 8]
	mov r15d, dword ptr [rax + 948]
	jmp .L8baff
.L8baf6:
	xor r14d, r14d
	xor r12d, r12d
	xor r15d, r15d
.L8baff:
	mov rdi, r12
	call is_valid_pointer
	mov ecx, dword ptr [rip + weapons_int_2f1930]
	test eax, eax
	je .L8bbd7
	mov eax, 1024
	movsxd rbx, dword ptr [rip + weapons_int_2f1924]
	mov dword ptr [rbp - 192], r15d
	mov dword ptr [rbp - 64], ecx
	cmp r15d, eax
	cmovl eax, r15d
	movsxd r15, eax
.L8bb35:
	inc rbx
	lea rax, [rbx - 1]
	cmp rax, r15
	jge .L8bbcd
	mov dword ptr [rip + weapons_int_2f1924], ebx
	mov r13, qword ptr [r12 + 8*rbx - 8]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L8bb35
	cmp qword ptr [r13 + 72], GAME_A7685F0
	jne .L8bb35
	cmp dword ptr [r13 + 88], r14d
	jne .L8bb35
	cmp dword ptr [r13 + 92], r14d
	jne .L8bb35
	mov rdi, r13
	call get_item_hash
	mov edi, eax
	mov dword ptr [rbp - 80], eax
	call find_weapon_index
	test eax, eax
	lea edx, [rax - 104]
	sets cl
	cmp edx, 7
	setb dl
	or dl, cl
	jne .L8bb35
	add eax, -64
	cmp eax, 39
	jbe .L8bbaa
	cmp dword ptr [r13 + 80], -1
	jne .L8bb35
	jmp .L8de70
.L8bbaa:
	cmp dword ptr [rbp - 64], 0
	je .L8bbbc
	mov eax, dword ptr [rbp - 80]
	cmp eax, dword ptr [rbp - 64]
	jne .L8de70
.L8bbbc:
	mov eax, dword ptr [rbp - 80]
	mov dword ptr [rip + weapons_int_2f1930], eax
	mov dword ptr [rbp - 64], eax
	jmp .L8bb35
.L8bbcd:
	mov r15d, dword ptr [rbp - 192]
	mov ecx, dword ptr [rbp - 64]
.L8bbd7:
	mov esi, dword ptr [rip + weapons_moved_count]
	mov ecx, ecx
	lea rdi, [rip + aWeapPutBackDOf]
	mov edx, r15d
	xor eax, eax
	call write_log_line
	cmp dword ptr [rip + weapons_int_2f1920], 1
	je .L8bc06
	cmp dword ptr [rip + weapons_moved_count], 0
	je .L8bc8a
.L8bc06:
	lea rdi, [rip + aPutBackInStora]
	call translate_text
	lea rbx, [rip + weapon_message_text]
	lea rsi, [rip + weapons_data_2f19c4]
	mov rdx, rax
	mov rdi, rbx
	call copy_utf8_string
	mov esi, dword ptr [rip + weapons_moved_count]
	mov rdi, rax
	call append_number
	lea rdi, [rip + weapons_data_24d3a3]
	mov r14, rax
	call translate_text
	lea rsi, [rip + weapon_name_text]
	mov rdi, r14
	mov rdx, rax
	call copy_utf8_string
	mov rdi, rbx
	call set_game_text_translated
	cmp dword ptr [rip + weapons_moved_count], 0
	jne .L8bc82
	cmp dword ptr [rip + weapons_int_2f1920], 1
	jne .L8bc82
	lea rdi, [rip + weapon_message_text]
	call show_refusal_message
	jmp .L8bc8a
.L8bc82:
	push 3
	pop rdi
	call play_ui_sound
.L8bc8a:
	and dword ptr [rip + weapons_int_2f1920], 0
.L8bc91:
	call get_player_inventory
	mov rbx, rax
	test rax, rax
	je .L8bcab
	mov r14, qword ptr [rbx + 952]
	mov r12d, dword ptr [rbx + 8]
	jmp .L8bcb1
.L8bcab:
	xor r14d, r14d
	xor r12d, r12d
.L8bcb1:
	cmp dword ptr [rip + int_2f17ac], 0
	je .L8bd34
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovaps ymm1, ymmword ptr [rip + block_244b40]
	lea r15, [rbp - 736]
	lea rdi, [rip + weapons_int_2f1938]
	vmovaps xmmword ptr [r15], xmm0
	vmovups ymmword ptr [r15 + 16], ymm1
	mov qword ptr [r15 + 48], 1
	and qword ptr [r15 + 56], 0
	mov dword ptr [rip + int_2f17ac], 0
	push 40
	pop rdx
	xor esi, esi
	vzeroupper
	call memset
	mov dword ptr [rip + weapons_int_2f1938], 1
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 11
	mov dword ptr [rip + weapon_remove_next_at], eax
	push 8
	pop rdx
	lea rcx, [rbp - 160]
	mov edi, NATIVE_SET_CURRENT_PED_WEAPON
	mov rsi, r15
	call call_native_guarded
.L8bd34:
	mov eax, dword ptr [rip + weapons_int_2f1938]
	test eax, eax
	je .L8c024
	cmp dword ptr [rip + game_blocking_state_flags], 0
	je .L8bd7a
	and dword ptr [rip + weapons_int_2f1938], 0
	lea rdi, [rip + aWeapRemoveStop]
	xor eax, eax
	mov esi, dword ptr [rip + game_blocking_state_flags]
	mov edx, dword ptr [rip + removed_weapon_count]
	call write_log_line
	mov eax, dword ptr [rip + weapons_int_2f1938]
	test eax, eax
	je .L8c024
.L8bd7a:
	mov ecx, dword ptr [rip + menu_frame_counter]
	test rbx, rbx
	je .L8c024
	sub ecx, dword ptr [rip + weapon_remove_next_at]
	cmp ecx, 4
	jl .L8c024
	mov dword ptr [rbp - 80], r12d
	cmp eax, 1
	mov r15d, 1024
	mov ecx, dword ptr [rip + menu_frame_counter]
	sete al
	mov dword ptr [rip + weapon_remove_next_at], ecx
	mov edx, dword ptr [rip + weapon_remove_step_count]
	mov ecx, dword ptr [rbx + 948]
	cmp edx, 300
	mov dword ptr [rbp - 120], edx
	setl dl
	and dl, al
	cmp ecx, r15d
	cmovb r15d, ecx
	cmp dl, 1
	jne .L8be74
	mov rax, qword ptr [rip + weapons_long_2f1958]
	mov rdi, r14
	mov qword ptr [rbp - 64], rax
	mov eax, dword ptr [rip + weapons_int_2f1950]
	mov dword ptr [rbp - 192], eax
	call is_valid_pointer
	test eax, eax
	je .L8be74
	mov r15d, r15d
	xor r12d, r12d
.L8be07:
	cmp r15, r12
	je .L8be74
	mov r13, qword ptr [r14 + 8*r12]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L8be6f
	cmp qword ptr [r13 + 72], GAME_A7685F0
	jne .L8be6f
	mov eax, dword ptr [rbp - 80]
	cmp dword ptr [r13 + 88], eax
	jne .L8be6f
	mov rdi, r13
	call get_item_hash
	mov edi, eax
	call find_weapon_index
	test eax, eax
	lea edx, [rax - 104]
	sets cl
	cmp edx, 7
	setb dl
	or dl, cl
	jne .L8be6f
	cmp r13, qword ptr [rbp - 64]
	jne .L8d4e3
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rbp - 192]
	cmp ecx, 30
	jae .L8d4e3
.L8be6f:
	inc r12
	jmp .L8be07
.L8be74:
	mov dword ptr [rip + weapons_int_2f1938], 2
	add rbx, 400
	lea r15, [rip + data_26f930]
	lea r12, [rip + weapons_data_26f93c]
	mov edx, dword ptr [rip + weapons_int_2f193c]
	push -1
	pop r13
.L8be9d:
	cmp edx, 110
	jg .L8bf77
	movsxd rcx, edx
	mov edi, edx
	lea eax, [rdx + 1]
	mov r8, r12
	imul rsi, rcx, 28
	sar edi, 31
	mov dword ptr [rip + weapons_int_2f193c], eax
	andn edx, edi, edx
	mov rdi, rdx
	neg rdi
	mov r14d, dword ptr [rsi + r15 + 12]
	mov rsi, r13
.L8bed1:
	lea r9, [rdi + rsi]
	cmp r9, -1
	je .L8bee9
	inc rsi
	cmp dword ptr [r8], r14d
	lea r8, [r8 + 28]
	jne .L8bed1
	jmp .L8beec
.L8bee9:
	mov rsi, rdx
.L8beec:
	cmp rsi, rcx
	setge dl
	test r14, r14
	setne sil
	and sil, dl
	lea rdx, [rcx - 111]
	cmp rdx, -7
	setb dl
	add rcx, -59
	and dl, sil
	cmp rcx, -4
	setb cl
	and cl, dl
	mov edx, eax
	cmp cl, 1
	jne .L8be9d
	mov rdi, rbx
	mov esi, r14d
	mov eax, GAME_CODE_834A90
	call rax
	mov edx, dword ptr [rip + weapons_int_2f193c]
	test eax, eax
	jle .L8be9d
	vmovaps xmm0, xmmword ptr [rbp - 112]
	lea rsi, [rbp - 736]
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], r14
	and qword ptr [rsi + 24], 0
	mov qword ptr [rsi + 32], 999229322
	push 5
	pop rdx
	lea rcx, [rbp - 160]
	mov edi, NATIVE_SET_PED_AMMO_BY_TYPE
	call call_native_guarded
	jmp .L8c024
.L8bf77:
	and dword ptr [rip + weapons_int_2f1938], 0
	lea rdi, [rip + aWeapRemoveAllD]
	xor eax, eax
	mov esi, dword ptr [rip + removed_weapon_count]
	mov edx, dword ptr [rip + weapons_returned_to_storage]
	mov ecx, dword ptr [rip + weapon_remove_step_count]
	call write_log_line
	lea rdi, [rip + aWeaponsRemoved]
	call translate_text
	lea rbx, [rip + weapon_name_text]
	lea rsi, [rip + weapons_data_2f1a02]
	mov rdx, rax
	mov rdi, rbx
	call copy_utf8_string
	mov esi, dword ptr [rip + weapons_returned_to_storage]
	add esi, dword ptr [rip + removed_weapon_count]
	mov rdi, rax
	call append_number
	lea rdi, [rip + weapons_data_24d3a3]
	mov r14, rax
	call translate_text
	lea rsi, [rip + int_2f1a10]
	mov rdi, r14
	mov rdx, rax
	call copy_utf8_string
	mov rdi, rbx
	call set_game_text_translated
	mov eax, dword ptr [rip + removed_weapon_count]
	add eax, dword ptr [rip + weapons_returned_to_storage]
	jne .L8c01c
	lea rdi, [rip + weapon_name_text]
	call show_refusal_message
	jmp .L8c024
.L8c01c:
	push 3
	pop rdi
	call play_ui_sound
.L8c024:
	lea rax, [rip + data_2cec50]
	cmp dword ptr [rax], 0
	je .L8c05f
	mov dword ptr [rax], 0
	mov edx, 592
	xor esi, esi
	mov rbx, qword ptr [rip + weapon_inventory_list]
	mov rdi, rbx
	call memset
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 90
	mov dword ptr [rbx], eax
	push 3
	pop rdi
	call play_ui_sound
.L8c05f:
	mov r12d, 208
	xor r13d, r13d
	lea rbx, [rbp - 736]
	lea r14, [rbp - 160]
.L8c076:
	mov r15, qword ptr [rip + weapon_inventory_list]
	mov eax, dword ptr [r15 + 4]
	cmp r13, rax
	jae .L8c181
	mov eax, dword ptr [r15 + 4*r13 + 108]
	test eax, eax
	je .L8c175
	mov ecx, dword ptr [rip + menu_frame_counter]
	cmp ecx, eax
	jb .L8c175
	and dword ptr [r15 + 4*r13 + 108], 0
	add r15, r12
	mov rdi, r15
	call get_entity_from_handle
	test rax, rax
	je .L8c175
	mov rax, qword ptr [rip + weapon_inventory_list]
	mov rcx, qword ptr [rax + r12]
	mov qword ptr [rbp - 736], rcx
	mov rax, qword ptr [rax + r12 + 8]
	mov qword ptr [rbp - 728], rax
	push 1
	pop r15
	mov qword ptr [rbp - 720], r15
	mov edi, NATIVE_SET_ALLOW_ANY_WEAPON_DROP
	mov rsi, rbx
	push 3
	pop rdx
	mov rcx, r14
	call call_native_guarded
	and qword ptr [rbp - 720], 0
	and qword ptr [rbp - 160], 0
	mov qword ptr [rbp - 712], r15
	mov edi, NATIVE_GET_BEST_PED_WEAPON
	mov rsi, rbx
	push 4
	pop rdx
	mov rcx, r14
	call call_native_guarded
	mov rax, qword ptr [rbp - 160]
	cmp eax, 2725352035
	je .L8c175
	test eax, eax
	je .L8c175
	cmp eax, 1435859023
	je .L8c175
	vmovaps ymm0, ymmword ptr [rip + block_244d80]
	mov eax, eax
	mov edi, NATIVE_SET_CURRENT_PED_WEAPON
	mov rsi, rbx
	mov qword ptr [rbp - 720], rax
	vmovups ymmword ptr [rbp - 712], ymm0
	and qword ptr [rbp - 680], 0
	push 8
	pop rdx
	mov rcx, r14
	vzeroupper
	call call_native_guarded
.L8c175:
	inc r13
	add r12, 16
	jmp .L8c076
.L8c181:
	mov eax, dword ptr [r15]
	test eax, eax
	je .L8c1c0
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	cmp ecx, 30
	jl .L8c1ab
	mov edx, 592
	mov rdi, r15
	xor esi, esi
	call memset
	mov eax, dword ptr [r15]
	test eax, eax
	je .L8c1c0
.L8c1ab:
	mov ecx, dword ptr [rip + menu_frame_counter]
	cmp ecx, eax
	jns .L8c1c0
	cmp dword ptr [r15 + 4], 23
	jbe .L8d226
.L8c1c0:
	cmp dword ptr [rip + weapons_int_2f17d8], 0
	je .L8c1f0
	mov eax, dword ptr [rip + is_menu_open]
	xor r15d, r15d
	cmp qword ptr [rbp - 304], 0
	jne .L8c1f3
	test eax, eax
	jne .L8c1f3
	mov eax, 265
	bextr r15d, dword ptr [rip + pressed_pad_buttons], eax
	jmp .L8c1f3
.L8c1f0:
	xor r15d, r15d
.L8c1f3:
	cmp dword ptr [rip + weapons_int_2f1800], 0
	movzx eax, r15b
	mov dword ptr [rip + weapons_int_2f1800], eax
	sete bl
	and bl, r15b
	cmp qword ptr [rip + held_weapon_action_handle], 0
	je .L8c231
	lea rdi, [rip + weapon_target_entity]
	call get_entity_from_handle
	cmp rax, qword ptr [rip + held_weapon_action_handle]
	je .L8c233
	and qword ptr [rip + held_weapon_action_handle], 0
.L8c231:
	xor eax, eax
.L8c233:
	test rax, rax
	setne al
	or al, bl
	test al, 1
	je .L8c625
	lea rdi, [rbp - 240]
	lea rsi, [rbp - 288]
	call get_camera_position_rotation
	mov rax, qword ptr [rip + held_weapon_action_handle]
	test rax, rax
	je .L8c462
.L8c266:
	mov bl, byte ptr [rax + 48]
	lea rdi, [rip + weapon_target_entity]
	lea rsi, [rbp - 736]
	call get_entity_coords
	test eax, eax
	je .L8c625
	test r15b, r15b
	je .L8c5d7
	cmp dword ptr [rip + int_2f1a10], 0
	vmovss xmm0, dword ptr [rip + weapons_int_2f17f8]
	je .L8c311
	mov rax, qword ptr [rip + held_weapon_action_handle]
	xor ecx, ecx
	vpbroadcastq xmm4, qword ptr [rip + long_2446e8]
	vpbroadcastd xmm5, dword ptr [rip + int_240038]
	cmp byte ptr [rax + 48], 2
	vcvtsi2ss xmm2, xmm15, dword ptr [rip + weapons_int_2cb264]
	vmovd xmm3, dword ptr [rip + pressed_pad_buttons]
	lea rax, [rip + weapons_data_2442e0]
	vpinsrd xmm3, xmm3, dword ptr [rip + pressed_pad_buttons], 1
	sete cl
	vmovss xmm1, dword ptr [rax + 4*rcx]
	vpand xmm3, xmm3, xmm4
	vpcmpeqd xmm3, xmm3, xmm4
	vpand xmm3, xmm3, xmm5
	vhsubps xmm3, xmm3, xmm3
	vaddss xmm0, xmm0, xmm3
	vminss xmm2, xmm2, xmm0
	vcmpltss xmm0, xmm0, xmm1
	vblendvps xmm0, xmm2, xmm1, xmm0
	vmovss dword ptr [rip + weapons_int_2f17f8], xmm0
.L8c311:
	vmovss xmm2, dword ptr [rbp - 284]
	vmovss xmm1, dword ptr [rbp - 288]
	vmovss xmm3, dword ptr [rbp - 280]
	vmovss xmm4, dword ptr [rip + int_23fe10]
	vfmadd213ss xmm2, xmm0, dword ptr [rbp - 236]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp - 240]
	vfmadd213ss xmm3, xmm0, dword ptr [rbp - 232]
	vsubss xmm2, xmm2, dword ptr [rbp - 732]
	vsubss xmm0, xmm1, dword ptr [rbp - 736]
	vsubss xmm5, xmm3, dword ptr [rbp - 728]
	vmulss xmm1, xmm2, xmm4
	vmulss xmm0, xmm0, xmm4
	vmulss xmm4, xmm5, xmm4
	vmulss xmm3, xmm1, xmm1
	vfmadd231ss xmm3, xmm0, xmm0
	vfmadd231ss xmm3, xmm4, xmm4
	vsqrtss xmm5, xmm3, xmm3
	vucomiss xmm5, dword ptr [rip + int_2407ec]
	ja .L8c61d
	vmovss xmm2, dword ptr [rip + int_2402d4]
	vdivss xmm3, xmm2, xmm5
	vucomiss xmm5, xmm2
	jbe .L8c3aa
	vmulss xmm0, xmm0, xmm3
	vmulss xmm1, xmm1, xmm3
.L8c3aa:
	vmulss xmm3, xmm4, xmm3
	vcmpltss xmm2, xmm2, xmm5
	vblendvps xmm2, xmm4, xmm3, xmm2
	cmp bl, 3
	jne .L8c448
	lea rsi, [rip + weapon_target_entity]
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_RAGDOLL
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	vmovss dword ptr [rbp - 80], xmm0
	vmovss dword ptr [rbp - 64], xmm1
	vmovaps xmmword ptr [rbp - 192], xmm2
	call call_native_int
	vmovaps xmm2, xmmword ptr [rbp - 192]
	vmovss xmm1, dword ptr [rbp - 64]
	vmovss xmm0, dword ptr [rbp - 80]
	test al, 1
	jne .L8c448
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + weapon_action_started_at]
	cmp eax, 21
	jb .L8c448
	lea rdi, [rbp - 736]
	lea rsi, [rbp - 208]
	call add_explosion_toward_target
	vmovaps xmm2, xmmword ptr [rbp - 192]
	vmovss xmm1, dword ptr [rbp - 64]
	vmovss xmm0, dword ptr [rbp - 80]
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + weapon_action_started_at], eax
.L8c448:
	xor esi, esi
	cmp bl, 3
	lea rdi, [rip + weapon_target_entity]
	setne sil
	call set_entity_velocity
	jmp .L8c625
.L8c462:
	vxorps xmm0, xmm0, xmm0
	xor eax, eax
	vmovaps xmmword ptr [rbp - 736], xmm0
	vmovaps xmmword ptr [rbp - 160], xmm0
	vmovss xmm0, dword ptr [rip + int_240138]
.L8c480:
	cmp rax, 3
	je .L8c4c5
	vmovss xmm1, dword ptr [rbp + 4*rax - 240]
	vmovss xmm2, dword ptr [rbp + 4*rax - 288]
	vmovaps xmm3, xmm1
	vfmadd231ss xmm3, xmm2, xmm0
	vmovss dword ptr [rbp + 4*rax - 336], xmm3
	vcvtsi2ss xmm3, xmm15, dword ptr [rip + weapons_int_2cb264]
	vfmadd213ss xmm3, xmm2, xmm1
	vmovss dword ptr [rbp + 4*rax - 352], xmm3
	inc rax
	jmp .L8c480
.L8c4c5:
	lea rdi, [rbp - 336]
	lea rsi, [rbp - 352]
	push 31
	pop rdx
	lea rcx, [rbp - 112]
	lea r8, [rbp - 736]
	lea r9, [rbp - 160]
	call cast_ray
	test eax, eax
	je .L8c625
	lea r14, [rbp - 160]
	mov rdi, r14
	call get_entity_from_handle
	mov rdx, qword ptr [rbp - 248]
	mov rcx, qword ptr [rbp - 304]
	mov r8, qword ptr [rbp - 320]
	mov rdi, rax
	mov rsi, r14
	mov rbx, rax
	call is_entity_valid_gun_target
	test eax, eax
	je .L8c625
	vmovss xmm1, dword ptr [rbp - 732]
	vmovss xmm0, dword ptr [rbp - 736]
	vmovss xmm2, dword ptr [rbp - 728]
	xor eax, eax
	cmp byte ptr [rbx + 48], 2
	lea rcx, [rip + weapons_data_243398]
	vsubss xmm1, xmm1, dword ptr [rbp - 236]
	vsubss xmm0, xmm0, dword ptr [rbp - 240]
	vsubss xmm2, xmm2, dword ptr [rbp - 232]
	sete al
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm2, xmm2
	vmovaps xmm2, xmmword ptr [rbp - 160]
	vsqrtss xmm0, xmm1, xmm1
	vmovss xmm1, dword ptr [rcx + 4*rax]
	vmovaps xmmword ptr [rip + weapon_target_entity], xmm2
	vmovss xmm2, dword ptr [rip + int_23fc14]
	mov qword ptr [rip + held_weapon_action_handle], rbx
	and dword ptr [rip + weapon_action_started_at], 0
	vminss xmm2, xmm2, xmm0
	vcmpltss xmm0, xmm0, xmm1
	vblendvps xmm0, xmm2, xmm1, xmm0
	vmovss dword ptr [rip + weapons_int_2f17f8], xmm0
	push 3
	pop rdi
	call play_ui_sound
	mov rax, qword ptr [rip + held_weapon_action_handle]
	jmp .L8c266
.L8c5d7:
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + weapon_force_multiplier]
	vmovss xmm2, dword ptr [rbp - 280]
	xor esi, esi
	cmp bl, 3
	lea rdi, [rip + weapon_target_entity]
	setne sil
	vmulss xmm3, xmm0, dword ptr [rip + int_23fd18]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x15,0xcc,0x3b,0x1b,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x15,0x11,0x3f,0x1b,0x00
.endif
	vmulss xmm0, xmm3, dword ptr [rbp - 288]
	vmulss xmm1, xmm3, dword ptr [rbp - 284]
	call set_entity_velocity
.L8c61d:
	and qword ptr [rip + held_weapon_action_handle], 0
.L8c625:
	cmp dword ptr [rip + weapons_int_2f1808], 0
	jne .L8c646
	cmp dword ptr [rip + is_weapon_test_blocked], 0
	jne .L8c646
	mov eax, dword ptr [rip + storm_job_mode]
	cmp eax, 1
	jne .L8d3a2
.L8c646:
	mov eax, dword ptr [rip + weapons_int_2cb26c]
	cmp eax, 10
	jge .L8c65b
	vmovss xmm3, dword ptr [rip + int_23fd18]
	jmp .L8c678
.L8c65b:
	mov eax, dword ptr [rip + weapons_int_2cb26c]
	cmp eax, 80
	jle .L8c670
	vmovss xmm3, dword ptr [rip + int_2407fc]
	jmp .L8c678
.L8c670:
	vcvtsi2ss xmm3, xmm15, dword ptr [rip + weapons_int_2cb26c]
.L8c678:
	mov rbx, qword ptr [rip + weapon_shared_block]
	vmovaps xmmword ptr [rbp - 80], xmm3
	cmp dword ptr [rbx], 0
	je .L8c69d
	vmovss xmm0, dword ptr [rip + weapons_int_2f1a14]
	vucomiss xmm0, xmm3
	jne .L8c69d
	jnp .L8c74d
.L8c69d:
	lea rbx, [rbp - 160]
	lea rdi, [rbp - 736]
	mov rsi, rbx
	call get_camera_position_rotation
	vmovsd xmm1, qword ptr [rbx]
	mov rbx, qword ptr [rip + weapon_shared_block]
	cmp dword ptr [rbx], 0
	vmulps xmm0, xmm1, xmm1
	vmovshdup xmm0, xmm0
	vfmadd231ss xmm0, xmm1, xmm1
	vsqrtss xmm0, xmm0, xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_2403c8]
	jne .L8c705
	mov edx, 848
	mov rdi, rbx
	xor esi, esi
	vmovaps xmmword ptr [rbp - 64], xmm1
	vmovaps xmmword ptr [rbp - 192], xmm0
	call memset
	vmovaps xmm0, xmmword ptr [rbp - 192]
	vmovaps xmm1, xmmword ptr [rbp - 64]
.L8c705:
	vbroadcastss xmm0, xmm0
	vmovaps xmm3, xmmword ptr [rbp - 80]
	vdivps xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rbp - 208]
	vbroadcastss xmm2, xmm3
	vfmadd213ps xmm2, xmm0, xmm1
	vmovlps qword ptr [rbx + 8], xmm2
	vmovss xmm0, dword ptr [rbp - 200]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd18]
	vmovss dword ptr [rbx + 16], xmm0
	mov dword ptr [rbx], 1
	vmovss dword ptr [rip + weapons_int_2f1a14], xmm3
.L8c74d:
	bt dword ptr [rip + pressed_pad_buttons], 8
	jae .L8c764
	cmp dword ptr [rip + is_menu_open], 0
	je .L8cd81
.L8c764:
	cmp dword ptr [rip + weapons_int_2f1a18], 0
	je .L8c77a
	cmp dword ptr [rip + is_menu_open], 0
	je .L8cd77
.L8c77a:
	cmp dword ptr [rip + is_weapon_test_blocked], 0
	jne .L8c78e
	mov eax, dword ptr [rip + storm_job_mode]
	cmp eax, 1
	jne .L8c7b0
.L8c78e:
	vmovsd xmm0, qword ptr [rip + tornado_position]
	vmovsd qword ptr [rbx + 8], xmm0
	vmovss xmm0, dword ptr [rip + tornado_height]
	vaddss xmm0, xmm0, dword ptr [rip + int_2401d4]
	vmovss dword ptr [rbx + 16], xmm0
.L8c7b0:
	cmp dword ptr [rip + weapons_int_2cb270], 0
	jle .L8c7ce
	mov eax, dword ptr [rip + weapons_int_2cb270]
	cmp eax, 10
	jle .L8c7dd
	vmovss xmm0, dword ptr [rip + weapons_int_240154]
	jmp .L8c7d6
.L8c7ce:
	vmovss xmm0, dword ptr [rip + int_23ffcc]
.L8c7d6:
	vmovss dword ptr [rbp - 120], xmm0
	jmp .L8c7f7
.L8c7dd:
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + weapons_int_2cb270]
	vmovss xmm1, dword ptr [rip + int_2407dc]
	vfmadd213ss xmm1, xmm0, xmm1
	vmovss dword ptr [rbp - 120], xmm1
.L8c7f7:
	mov eax, dword ptr [rip + weapons_int_2f1a1c]
	mov dword ptr [rbp - 288], 2
	mov dword ptr [rbp - 64], eax
	mov eax, dword ptr [rip + weapons_int_2f1a20]
	mov dword ptr [rbp - 192], eax
	mov eax, dword ptr [rip + weapons_int_2f1a20]
	mov qword ptr [rbp - 80], 0
	mov dword ptr [rip + weapons_int_2f1a1c], eax
	push 32
	pop r12
	mov ebx, 800
.L8c833:
	cmp rbx, 848
	je .L8c92d
	mov rdi, qword ptr [rip + weapon_shared_block]
	add rdi, r12
	call get_entity_from_handle
	test rax, rax
	je .L8c8a2
	mov r14, rax
	cmp rax, qword ptr [rbp - 320]
	je .L8c8a2
	cmp r14, qword ptr [rbp - 304]
	je .L8c8a2
	cmp r14, qword ptr [rbp - 248]
	je .L8c8a2
	mov r13b, byte ptr [r14 + 48]
	lea eax, [r13 - 5]
	cmp al, -3
	jb .L8c8a2
	mov r15, qword ptr [rip + weapon_shared_block]
	mov rdi, r14
	lea rdx, [rbp - 240]
	lea rsi, [r15 + 8]
	call get_squared_distance_to_entity
	vucomiss xmm0, dword ptr [rip + int_2409a0]
	jbe .L8c8d8
.L8c8a2:
	mov rax, qword ptr [rip + weapon_shared_block]
	vxorps xmm0, xmm0, xmm0
	xor r14d, r14d
	vmovups xmmword ptr [rax + r12], xmm0
	mov byte ptr [rax + rbx], 0
	mov rax, qword ptr [rbp - 80]
	inc eax
	mov qword ptr [rbp - 80], rax
.L8c8c4:
	mov qword ptr [rbp + 8*rbx - 7136], r14
	add r12, 16
	inc rbx
	jmp .L8c833
.L8c8d8:
	mov eax, dword ptr [rbp - 192]
	cmp dword ptr [rbp - 64], eax
	je .L8c8ff
	mov edx, dword ptr [rip + weapons_int_2f1a20]
	add r15, r12
	mov rdi, r14
	mov rsi, r15
	call matches_target_filter
	test eax, eax
	je .L8c8a2
	mov r13b, byte ptr [r14 + 48]
.L8c8ff:
	cmp r13b, 2
	jne .L8c915
	mov rdi, r14
	call is_entity_vehicle
	test eax, eax
	je .L8c8a2
	mov r13b, byte ptr [r14 + 48]
.L8c915:
	cmp r13b, 3
	jne .L8c8c4
	mov rdi, r14
	call is_ped_safe_to_use
	test eax, eax
	je .L8c8a2
	jmp .L8c8c4
.L8c92d:
	cmp dword ptr [rip + is_weapon_test_blocked], 0
	jne .L8c941
	mov eax, dword ptr [rip + storm_job_mode]
	cmp eax, 1
	jne .L8c966
.L8c941:
	mov eax, dword ptr [rip + menu_frame_counter]
	push 60
	pop rcx
	xor edx, edx
	div ecx
	test edx, edx
	jne .L8c966
	push 48
	pop rsi
	sub esi, dword ptr [rbp - 80]
	lea rdi, [rip + aTornadoHoldsD]
	xor eax, eax
	call write_log_line
.L8c966:
	vmovss xmm0, dword ptr [rbp - 120]
	vmulss xmm0, xmm0, dword ptr [rip + int_240764]
	vmovss dword ptr [rbp - 296], xmm0
	push 16
	pop r15
	xor esi, esi
	lea rbx, [rbp - 240]
	push 1
	pop rax
	mov qword ptr [rbp - 168], rax
.L8c992:
	cmp esi, 47
	ja .L8ca91
	test r15d, r15d
	je .L8ca91
	mov r13, qword ptr [rip + weapon_shared_block]
	xor edx, edx
	mov eax, dword ptr [r13 + 24]
	lea ecx, [rax + 1]
	mov dword ptr [r13 + 24], ecx
	push 48
	pop rcx
	div ecx
	mov r14d, edx
	mov r12, qword ptr [rbp + 8*r14 - 736]
	test r12, r12
	je .L8ca36
	mov qword ptr [rbp - 192], rsi
	lea rsi, [r13 + 8]
	mov rdi, r12
	mov rdx, rbx
	call get_squared_distance_to_entity
	dec r15d
	mov dword ptr [rbp - 64], r15d
	mov r15, r14
	shl r15, 4
	cmp byte ptr [r12 + 48], 3
	lea rdi, [r13 + r15 + 32]
	jne .L8ca1b
	call is_entity_in_vehicle
	mov rcx, qword ptr [rip + weapon_shared_block]
	test eax, eax
	je .L8ca3d
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rcx + r15 + 32], xmm0
	jmp .L8ca2b
.L8ca1b:
	vmovss xmm0, dword ptr [rbp - 120]
	mov rsi, rbx
	push 1
	pop rdx
.L8ca26:
	call apply_tornado_pull
.L8ca2b:
	mov r15d, dword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 192]
.L8ca36:
	inc esi
	jmp .L8c992
.L8ca3d:
	mov edi, NATIVE_IS_PED_RAGDOLL
	lea rsi, [rcx + r15 + 32]
	push 2
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rdx, qword ptr [rip + weapon_shared_block]
	lea rdi, [rdx + r15 + 32]
	test al, 1
	jne .L8ca85
	vmovss xmm0, dword ptr [rbp - 296]
	lea rcx, [rdx + r14 + 800]
	add rdx, 8
	mov rsi, rbx
	call drag_entity_toward_point
	jmp .L8ca2b
.L8ca85:
	vmovss xmm0, dword ptr [rbp - 120]
	mov rsi, rbx
	xor edx, edx
	jmp .L8ca26
.L8ca91:
	mov rbx, qword ptr [rbp - 80]
	test ebx, ebx
	je .L8caa9
	test dword ptr [rip + menu_frame_counter], 3
	je .L8cd05
.L8caa9:
	cmp dword ptr [rip + is_blast_protection_requested], 0
	je .L8cb14
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp eax, dword ptr [rip + weapons_int_2f183c]
	jns .L8caf5
	mov rax, qword ptr [rbp - 112]
	cmp rax, qword ptr [rip + protected_blast_position]
	jne .L8caf5
	mov rax, qword ptr [rbp - 104]
	cmp rax, qword ptr [rip + weapons_data_2f1848]
	jne .L8caf5
	mov eax, dword ptr [rip + menu_frame_counter]
	push 10
	pop rcx
	xor edx, edx
	div ecx
	test edx, edx
	jne .L8cb14
	push 1
	pop rdi
	call set_blast_protection
	jmp .L8cb14
.L8caf5:
	lea rdi, [rip + protected_blast_position]
	call get_entity_from_handle
	test rax, rax
	je .L8cb0d
	xor edi, edi
	call set_blast_protection
.L8cb0d:
	and dword ptr [rip + is_blast_protection_requested], 0
.L8cb14:
	cmp dword ptr [rip + weapons_int_2f1818], 0
	jne .L8cb2a
	cmp dword ptr [rip + weapons_int_2f181c], 0
	je .L8ced8
.L8cb2a:
	cmp qword ptr [rbp - 304], 0
	je .L8cef4
.L8cb38:
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rip + weapons_block_2f1a30], xmm0
	vmovaps xmmword ptr [rip + weapons_block_2f1a60], xmm0
	and dword ptr [rip + weapons_int_2f1a7c], 0
	and dword ptr [rip + weapons_int_2f1a4c], 0
	mov dword ptr [rip + weapons_int_2f1a74], 1
.L8cb64:
	xor r14d, r14d
	cmp dword ptr [rip + weapons_int_2f1850], 0
	jle .L8cb82
	mov eax, dword ptr [rip + weapons_int_2f1850]
	cmp eax, 9
	jg .L8cb82
	mov r14d, dword ptr [rip + weapons_int_2f1850]
.L8cb82:
	mov eax, dword ptr [rip + weapons_int_2f1858]
	cmp r14d, dword ptr [rip + weapons_int_2f185c]
	jne .L8cc39
	cmp eax, 3
	je .L8d058
	cmp eax, 2
	je .L8cfe3
	cmp eax, 1
	jne .L8dea3
	mov rsi, qword ptr [rip + explosive_model_hash]
	mov edi, NATIVE_HAS_MODEL_LOADED
	call call_native_one_argument
	test eax, eax
	je .L8d46b
	mov rdi, qword ptr [rip + explosive_model_hash]
	vxorps xmm0, xmm0, xmm0
	mov eax, GAME_CODE_2EC0430
	xor esi, esi
	vmovups ymmword ptr [rbp - 736], ymm0
	vzeroupper
	call rax
	mov qword ptr [rip + explosive_model_request], rax
	mov dword ptr [rip + weapons_int_2f1918], edx
	test eax, eax
	je .L8d49a
	vmovups ymm0, ymmword ptr [rbp - 736]
	lea rdi, [rip + explosive_model_request]
	lea rdx, [rip + weapons_data_2f1a90]
	mov eax, GAME_CODE_1D07E80
	xor esi, esi
	vmovups ymmword ptr [rsp + 32], ymm0
	vmovups ymmword ptr [rsp], ymm0
	vzeroupper
	call rax
	mov dword ptr [rip + weapons_int_2f1858], 2
	jmp .L8ccf9
.L8cc39:
	cmp eax, 2
	jl .L8cc52
	lea rdi, [rip + explosive_model_request]
	mov eax, GAME_CODE_2EEE7D0
	call rax
	mov eax, dword ptr [rip + weapons_int_2f1858]
.L8cc52:
	test eax, eax
	jle .L8cc67
	mov rsi, qword ptr [rip + explosive_model_hash]
	mov edi, NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED
	call call_native_one_argument
.L8cc67:
	and dword ptr [rip + weapons_int_2f1858], 0
	test r14d, r14d
	je .L8cd51
.L8cc77:
	movsxd rax, r14d
	lea rcx, [rip + weapons_data_27b5d0]
	mov dword ptr [rip + weapons_int_2f185c], r14d
	and dword ptr [rip + explosive_retry_count], 0
	and qword ptr [rbp - 152], 0
	mov rbx, qword ptr [rcx + 8*rax]
	mov qword ptr [rbp - 160], rbx
	test r14d, r14d
	je .L8dea3
	mov edi, NATIVE_IS_MODEL_VALID
	mov rsi, rbx
	call call_native_one_argument
	test eax, eax
	je .L8cd2e
	mov edi, NATIVE_IS_MODEL_A_PED
	mov rsi, rbx
	call call_native_one_argument
	test eax, eax
	je .L8cd2e
	lea rsi, [rbp - 160]
	push 2
	pop rdx
	lea rcx, [rbp - 736]
	mov edi, NATIVE_REQUEST_MODEL
	call call_native_guarded
	mov qword ptr [rip + explosive_model_hash], rbx
	mov dword ptr [rip + weapons_int_2f1858], 1
.L8ccf9:
	and dword ptr [rip + weapon_wait_frame_count], 0
	jmp .L8dea3
.L8cd05:
	mov eax, dword ptr [rip + weapons_int_2f1a20]
	mov cl, 1
	mov dword ptr [rbp - 84], ecx
	cmp eax, 1
	jne .L8d207
	mov edi, GAME_DC27180
	mov qword ptr [rbp - 168], 0
	jmp .L8db56
.L8cd2e:
	mov dword ptr [rip + weapons_int_2f1850], 0
	lea rdi, [rip + aNotAValidPedMo]
.L8cd3f:
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L8dea3
.L8cd51:
	xor ebx, ebx
	lea r15, [rip + weapons_int_2f1858]
.L8cd5a:
	cmp rbx, 128
	je .L8cc77
	lea rdi, [rbx + r15 + 32]
	call delete_entity_by_handle
	add rbx, 16
	jmp .L8cd5a
.L8cd77:
	vmovss xmm0, dword ptr [rip + int_2402c0]
	jmp .L8cd89
.L8cd81:
	vmovss xmm0, dword ptr [rip + int_23fd10]
.L8cd89:
	vmovss dword ptr [rbp - 64], xmm0
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 240]
	lea rsi, [rbp - 288]
	vmovaps xmmword ptr [rbp - 736], xmm0
	call get_camera_position_rotation
	vmovss xmm0, dword ptr [rip + int_240138]
	vmovaps xmm4, xmmword ptr [rbp - 80]
	xor eax, eax
.L8cdbc:
	cmp rax, 3
	je .L8cdf9
	vmovss xmm1, dword ptr [rbp + 4*rax - 240]
	vmovss xmm2, dword ptr [rbp + 4*rax - 288]
	vmovaps xmm3, xmm1
	vfmadd231ss xmm3, xmm2, xmm0
	vfmadd213ss xmm2, xmm4, xmm1
	vmovss dword ptr [rbp + 4*rax - 336], xmm3
	vmovss dword ptr [rbp + 4*rax - 352], xmm2
	inc rax
	jmp .L8cdbc
.L8cdf9:
	lea rdi, [rbp - 336]
	lea rsi, [rbp - 352]
	push 31
	pop rdx
	lea rcx, [rbp - 112]
	lea r8, [rbp - 736]
	lea r9, [rbp - 160]
	call cast_ray
	vmovaps xmm1, xmmword ptr [rbp - 80]
	test eax, eax
	je .L8ce6c
	vmovss xmm1, dword ptr [rbp - 732]
	vmovss xmm0, dword ptr [rbp - 736]
	vsubss xmm1, xmm1, dword ptr [rbp - 236]
	vsubss xmm0, xmm0, dword ptr [rbp - 240]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rbp - 728]
	vsubss xmm0, xmm0, dword ptr [rbp - 232]
	vfmadd213ss xmm0, xmm0, xmm1
	vsqrtss xmm1, xmm0, xmm0
.L8ce6c:
	vmovss xmm0, dword ptr [rip + int_240a0c]
	vmovss xmm4, dword ptr [rbp - 64]
	mov rbx, qword ptr [rip + weapon_shared_block]
	xor eax, eax
	vmaxss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_2401d4]
.L8ce8e:
	cmp rax, 12
	je .L8c77a
	vmovaps xmm2, xmm1
	cmp rax, 8
	je .L8cea6
	vxorps xmm2, xmm2, xmm2
.L8cea6:
	vmovss xmm3, dword ptr [rbp + rax - 288]
	vmovss xmm5, dword ptr [rbx + rax + 8]
	vfmadd213ss xmm3, xmm0, dword ptr [rbp + rax - 240]
	vaddss xmm2, xmm2, xmm3
	vsubss xmm2, xmm2, xmm5
	vfmadd213ss xmm2, xmm4, xmm5
	vmovss dword ptr [rbx + rax + 8], xmm2
	add rax, 4
	jmp .L8ce8e
.L8ced8:
	mov eax, dword ptr [rip + weapons_int_2f1820]
	cmp qword ptr [rbp - 304], 0
	jne .L8cb38
	test eax, eax
	je .L8cb38
.L8cef4:
	cmp dword ptr [rip + weapons_int_2f1818], 0
	jne .L8cf0a
	cmp dword ptr [rip + weapons_int_2f181c], 0
	je .L8d87c
.L8cf0a:
	mov eax, dword ptr [rip + pressed_pad_buttons]
	test ax, ax
	jns .L8cf2d
	test dword ptr [rip + pressed_pad_buttons], 2
	jne .L8cf2d
	cmp dword ptr [rip + is_menu_open], 0
	sete al
	jmp .L8cf2f
.L8cf2d:
	xor eax, eax
.L8cf2f:
	movzx edx, al
	mov ecx, dword ptr [rip + weapons_int_2f1a74]
	vxorps xmm0, xmm0, xmm0
	movabs rsi, 4575657221408423936
	mov dword ptr [rip + weapons_int_2f1a74], edx
	vmovups ymmword ptr [rbp - 160], ymm0
	mov qword ptr [rbp - 288], rsi
	cmp dword ptr [rip + weapons_int_2f1a7c], 0
	je .L8cf8d
	cmp dword ptr [rip + weapons_int_2cb274], 0
	jle .L8d398
	mov eax, dword ptr [rip + weapons_int_2cb274]
	cmp eax, 10
	jle .L8d3c3
	vmovss xmm0, dword ptr [rip + int_23fd18]
	jmp .L8d3cb
.L8cf8d:
	test ecx, ecx
	sete cl
	and al, cl
	cmp al, 1
	jne .L8d769
	lea rdi, [rbp - 288]
	vzeroupper
	call get_player_facing_direction
	test eax, eax
	je .L8d769
	lea rdi, [rbp - 112]
	call is_current_weapon_supported
	test eax, eax
	je .L8d769
	mov edi, GAME_DC27180
	call read_game_global_pointer
	mov rbx, rax
	test rax, rax
	je .L8d537
	mov r15, qword ptr [rbx + 32]
	jmp .L8d53a
.L8cfe3:
	mov rax, qword ptr [rip + explosive_model_request]
	lea rsi, [rbp - 160]
	vxorps xmm0, xmm0, xmm0
	lea rbx, [rbp - 736]
	vmovups ymmword ptr [rbx], ymm0
	mov qword ptr [rsi], rax
	mov eax, dword ptr [rip + weapons_int_2f1918]
	mov qword ptr [rsi + 8], rax
	push 2
	pop rdx
	mov edi, NATIVE_HAS_OUTFIT_REQUEST_LOADED
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	test byte ptr [rbx], 1
	jne .L8d43b
	mov eax, dword ptr [rip + weapon_wait_frame_count]
	inc eax
	mov dword ptr [rip + weapon_wait_frame_count], eax
	cmp eax, 301
	jb .L8dea3
	mov dword ptr [rip + weapons_int_2f1850], 0
	lea rdi, [rip + aTheOutfitDidNo]
	jmp .L8cd3f
.L8d058:
	lea rdi, [rbp - 736]
	lea rsi, [rbp - 160]
	call get_camera_position_rotation
	cmp dword ptr [rip + explosive_retry_count], 0
	je .L8d0c2
	lea rdi, [rip + explosive_entity]
	call get_entity_from_handle
	test rax, rax
	je .L8d0c2
	vmovss xmm3, dword ptr [rip + int_24025c]
	vmovss xmm2, dword ptr [rbp - 152]
	dec dword ptr [rip + explosive_retry_count]
	lea rdi, [rip + explosive_entity]
	xor esi, esi
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x15,0x2f,0x37,0x1b,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x15,0x70,0x3a,0x1b,0x00
.endif
	vmulss xmm0, xmm3, dword ptr [rbp - 160]
	vmulss xmm1, xmm3, dword ptr [rbp - 156]
	call set_entity_velocity
.L8d0c2:
	cmp qword ptr [rbp - 304], 0
	jne .L8dea3
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + weapons_int_2f1864]
	cmp eax, 8
	jb .L8dea3
	lea rsi, [rbp - 112]
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_SHOOTING
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L8dea3
	call has_free_script_handle_slots
	test eax, eax
	je .L8dea3
	mov rdi, qword ptr [rip + explosive_model_hash]
	call find_item_table_index
	vmovsd xmm0, qword ptr [rbp - 208]
	vmovsd xmm1, qword ptr [rbp - 160]
	vbroadcastss xmm2, dword ptr [rip + int_23fd78]
	mov rdx, qword ptr [rbp - 248]
	test eax, eax
	setne cl
	test rdx, rdx
	setne sil
	vfmadd213ps xmm2, xmm1, xmm0
	vmovss xmm0, dword ptr [rbp - 200]
	vmovss xmm1, dword ptr [rbp - 152]
	vaddss xmm0, xmm0, dword ptr [rip + int_240980]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x07,0x2c,0x1b,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x50,0x2f,0x1b,0x00
.endif
	vmovlps qword ptr [rbp - 240], xmm2
	vmovss dword ptr [rbp - 232], xmm1
	test sil, cl
	je .L8de97
	lea rcx, [rip + explosive_model_request]
	lea rsi, [rbp - 240]
	mov edi, eax
	call create_explosion
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov rbx, rax
	mov dword ptr [rip + weapons_int_2f1864], ecx
	test rbx, rbx
	je .L8dea3
	mov ecx, dword ptr [rip + weapons_int_2f1908]
	lea rax, [rip + weapons_int_2f1858]
	lea edx, [rcx + 1]
	and ecx, 7
	shl ecx, 4
	mov dword ptr [rip + weapons_int_2f1908], edx
	lea r14, [rcx + rax + 32]
	mov rdi, r14
	call delete_entity_by_handle
	mov rdi, rbx
	mov rsi, r14
	call get_entity_script_handle
	vmovups xmm0, xmmword ptr [r14]
	vmovups xmmword ptr [rip + explosive_entity], xmm0
	mov dword ptr [rip + explosive_retry_count], 3
	jmp .L8dea3
.L8d207:
	mov ecx, eax
	and ecx, -2
	cmp ecx, 2
	jne .L8d452
.L8d215:
	mov edi, GAME_E0ECE80
	mov dword ptr [rbp - 84], 0
	jmp .L8db56
.L8d226:
	push 2
	pop r15
	vmovss xmm0, dword ptr [rbp - 208]
	vmovss xmm1, dword ptr [rbp - 204]
	lea rax, [rbp - 288]
	xor r14d, r14d
	lea r13, [rbp - 240]
	mov dword ptr [rax], 2
	vmovss dword ptr [rbp - 80], xmm0
	vmovss dword ptr [rbp - 64], xmm1
.L8d25b:
	cmp r14d, 599
	ja .L8c1c0
	test r15d, r15d
	je .L8c1c0
	mov rax, qword ptr [rip + weapon_inventory_list]
	cmp dword ptr [rax + 4], 24
	jae .L8c1c0
	mov edi, r14d
	call get_ped_by_pool_index
	mov rsi, qword ptr [rbp - 248]
	mov rdx, qword ptr [rbp - 320]
	mov rdi, rax
	mov r12, rax
	call is_ped_a_free_target
	test eax, eax
	je .L8d390
	mov rdi, r12
	mov rsi, r13
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 236]
	vmovss xmm0, dword ptr [rbp - 240]
	vsubss xmm1, xmm1, dword ptr [rbp - 64]
	vsubss xmm0, xmm0, dword ptr [rbp - 80]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rip + int_240a08]
	ja .L8d390
	mov rcx, qword ptr [rip + weapon_inventory_list]
	mov dl, 1
	xor eax, eax
	mov ebx, dword ptr [rcx + 4]
.L8d2f5:
	cmp rax, rbx
	jae .L8d313
	test dl, 1
	je .L8d313
	mov edx, dword ptr [rcx + 4*rax + 12]
	cmp edx, dword ptr [r12 + 156]
	setne dl
	inc rax
	jmp .L8d2f5
.L8d313:
	test dl, 1
	je .L8d390
	lea eax, [rbx + 1]
	dec r15d
	mov dword ptr [rcx + 4], eax
	mov eax, dword ptr [r12 + 156]
	mov dword ptr [rcx + 4*rbx + 12], eax
	mov eax, dword ptr [rcx + 8]
	lea edx, [rax + 1]
	mov dword ptr [rcx + 8], edx
	xor edx, edx
	push 5
	pop rcx
	div ecx
	lea rax, [rip + weapons_data_27b5b0]
	mov rdi, r12
	mov esi, dword ptr [rax + 4*rdx]
	call run_event_as_ped_thread
	test eax, eax
	je .L8d390
	mov rax, qword ptr [rip + weapon_inventory_list]
	mov rcx, rbx
	mov rdi, r12
	lea rdx, [rbp - 288]
	shl rcx, 4
	lea rsi, [rax + rcx + 208]
	call get_entity_handle_limited
	test eax, eax
	je .L8d390
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rcx, qword ptr [rip + weapon_inventory_list]
	add eax, 15
	mov dword ptr [rcx + 4*rbx + 108], eax
.L8d390:
	inc r14d
	jmp .L8d25b
.L8d398:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	jmp .L8d3cb
.L8d3a2:
	mov rdi, qword ptr [rip + weapon_shared_block]
	cmp dword ptr [rdi], 0
	je .L8caa9
	mov edx, 848
	xor esi, esi
	call memset
	jmp .L8caa9
.L8d3c3:
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + weapons_int_2cb274]
.L8d3cb:
	lea rdi, [rip + weapons_block_2f1a60]
	vmovss dword ptr [rbp - 80], xmm0
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L8d42a
	vmovss xmm1, dword ptr [rip + int_2405d4]
	vmovss xmm3, dword ptr [rbp - 80]
	vmovss xmm2, dword ptr [rip + int_23ff68]
	lea rdi, [rip + weapons_block_2f1a60]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0x07,0x2a,0x1b,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0x4c,0x2d,0x1b,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x15,0x2a,0x2f,0x1b,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x15,0x6f,0x32,0x1b,0x00
.endif
	vmulss xmm0, xmm1, dword ptr [rip + weapon_aim_offset_pair]
	vmulss xmm1, xmm1, dword ptr [rip + weapons_data_2f1a84]
	push 1
	pop rsi
	call set_entity_velocity
.L8d42a:
	dec dword ptr [rip + weapons_int_2f1a7c]
	jne .L8d87c
	jmp .L8d870
.L8d43b:
	mov dword ptr [rip + weapons_int_2f1858], 3
	push 3
	pop rdi
	call play_ui_sound
	jmp .L8dea3
.L8d452:
	mov edi, GAME_EB99520
	cmp eax, 4
	jne .L8d4b0
	mov dword ptr [rbp - 84], 0
	push 2
	pop rax
	jmp .L8db4f
.L8d46b:
	mov eax, dword ptr [rip + weapon_wait_frame_count]
	inc eax
	mov dword ptr [rip + weapon_wait_frame_count], eax
	cmp eax, 301
	jb .L8dea3
	mov dword ptr [rip + weapons_int_2f1850], 0
	lea rdi, [rip + aTheModelDidNot]
	jmp .L8cd3f
.L8d49a:
	lea rdi, [rip + aThisModelHasNo]
	mov dword ptr [rip + weapons_int_2f1850], 0
	jmp .L8cd3f
.L8d4b0:
	mov rcx, qword ptr [rip + weapon_shared_block]
	mov eax, dword ptr [rcx + 4]
	lea edx, [rax + 1]
	mov dword ptr [rcx + 4], edx
	cdq
	push 3
	pop rcx
	idiv ecx
	test edx, edx
	je .L8db48
	cmp edx, 1
	je .L8d215
	mov dword ptr [rbp - 84], 0
	jmp .L8db4d
.L8d4e3:
	mov eax, eax
	lea rbx, [rip + data_26f930]
	imul rax, rax, 28
	add rbx, rax
	mov eax, dword ptr [rbp - 120]
	inc eax
	mov dword ptr [rip + weapon_remove_step_count], eax
	mov qword ptr [rip + weapons_long_2f1958], r13
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + weapons_int_2f1950], eax
	cmp dword ptr [r13 + 92], 0
	je .L8e9d1
	push -1
	pop rcx
	mov esi, dword ptr [rbp - 80]
	mov rdi, r13
	xor edx, edx
	call move_item_to_slot
	add dword ptr [rip + weapons_returned_to_storage], eax
	jmp .L8e9e3
.L8d537:
	xor r15d, r15d
.L8d53a:
	lea r14, [rbp - 240]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_LAST_DRIVEN_VEHICLE
	xor esi, esi
	xor edx, edx
	xor r12d, r12d
	mov rcx, r14
	vmovups ymmword ptr [r14], ymm0
	vzeroupper
	call call_native_guarded
	mov rdi, r14
	call get_entity_from_handle
	mov qword ptr [rbp - 80], rax
	test r15, r15
	je .L8d582
	mov eax, dword ptr [rbx + 12]
	mov r12d, 700
	cmp eax, r12d
	cmovb r12d, eax
.L8d582:
	vmovss xmm1, dword ptr [rbp - 284]
	vmovss xmm2, dword ptr [rbp - 208]
	vmovss xmm0, dword ptr [rbp - 288]
	xor r14d, r14d
	mov qword ptr [rbp - 296], 0
	vmovss dword ptr [rbp - 84], xmm1
	vmovss xmm1, dword ptr [rbp - 204]
	vmovss dword ptr [rbp - 192], xmm2
	vmovss xmm2, dword ptr [rip + int_23fea4]
	vmovss dword ptr [rbp - 168], xmm0
	vmovss dword ptr [rbp - 320], xmm1
	vmovss xmm1, dword ptr [rbp - 200]
	vmovss dword ptr [rbp - 64], xmm2
	vmovss dword ptr [rbp - 120], xmm1
.L8d5e7:
	cmp r12, r14
	je .L8d6e1
	mov eax, dword ptr [r15 + 4*r14]
	not eax
	test eax, 131071
	jne .L8d6d9
	mov r13d, dword ptr [rbx + 8]
	imul r13, r14
	add r13, qword ptr [rbx]
	cmp byte ptr [r13 + 48], 2
	jne .L8d6d9
	cmp r13, qword ptr [rbp - 80]
	je .L8d6d9
	mov rdi, r13
	lea rsi, [rbp - 736]
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 732]
	vmovss xmm0, dword ptr [rbp - 736]
	vmovss xmm2, dword ptr [rbp - 64]
	vsubss xmm1, xmm1, dword ptr [rbp - 320]
	vsubss xmm0, xmm0, dword ptr [rbp - 192]
	vmulss xmm4, xmm1, xmm1
	vfmadd231ss xmm4, xmm0, xmm0
	vucomiss xmm2, xmm4
	jbe .L8d6d9
	vmovss xmm2, dword ptr [r13 + 120]
	vmovss xmm3, dword ptr [rip + int_2403d0]
	vsubss xmm2, xmm2, dword ptr [rbp - 120]
	vmulss xmm2, xmm2, xmm2
	vucomiss xmm3, xmm2
	jbe .L8d6d9
	vmulss xmm1, xmm1, dword ptr [rbp - 84]
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 168]
	vsqrtss xmm1, xmm4, xmm4
	vmulss xmm1, xmm1, dword ptr [rip + int_2407e0]
	vucomiss xmm0, xmm1
	jbe .L8d6d9
	mov rdi, r13
	vmovss dword ptr [rbp - 308], xmm4
	call is_known_vehicle_model
	vmovss xmm0, dword ptr [rbp - 308]
	test eax, eax
	je .L8d6c2
	vmovss xmm0, dword ptr [rbp - 64]
.L8d6c2:
	mov rax, qword ptr [rbp - 296]
	vmovss dword ptr [rbp - 64], xmm0
	cmove rax, r13
	mov qword ptr [rbp - 296], rax
.L8d6d9:
	inc r14
	jmp .L8d5e7
.L8d6e1:
	mov rdi, qword ptr [rbp - 296]
	test rdi, rdi
	je .L8d769
	lea rdx, [rbp - 336]
	lea rsi, [rip + weapons_block_2f1a60]
	mov dword ptr [rdx], 1
	call get_entity_handle_limited
	test eax, eax
	je .L8d87c
	lea rsi, [rip + weapons_block_2f1a60]
	push 2
	pop rbx
	mov edi, NATIVE_GET_ENTITY_HEALTH
	mov edx, ebx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov dword ptr [rip + weapons_int_2f1a70], eax
	lea rsi, [rbp - 736]
	lea rcx, [rbp - 160]
	mov edi, NATIVE_CLEAR_ENTITY_LAST_DAMAGE_ENTITY
	mov edx, ebx
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + weapons_int_2f1a78], eax
	vmovaps xmm0, xmmword ptr [rip + weapons_block_2f1a60]
	vmovaps xmmword ptr [rsi], xmm0
	call call_native_guarded
	jmp .L8d87c
.L8d769:
	mov rax, qword ptr [rip + weapons_data_2f1a68]
	or rax, qword ptr [rip + weapons_block_2f1a60]
	je .L8d87c
	lea rdi, [rip + weapons_block_2f1a60]
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L8d870
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + weapons_int_2f1a78]
	cmp eax, 21
	jae .L8d870
	vmovaps xmm0, xmmword ptr [rip + weapons_block_2f1a60]
	vmovaps xmm1, xmmword ptr [rbp - 112]
	lea rsi, [rbp - 736]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rsi + 16], xmm1
	vmovaps xmmword ptr [rsi + 32], xmm0
	push 6
	pop rdx
	lea rbx, [rbp - 160]
	mov edi, NATIVE_HAS_ENTITY_BEEN_DAMAGED_BY_ENTITY
	mov rcx, rbx
	call call_native_guarded
	test byte ptr [rbx], 1
	jne .L8d810
	lea rsi, [rip + weapons_block_2f1a60]
	push 2
	pop rdx
	mov edi, NATIVE_GET_ENTITY_HEALTH
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	cmp dword ptr [rip + weapons_int_2f1a70], eax
	jle .L8d87c
.L8d810:
	cmp dword ptr [rip + weapons_int_2f181c], 0
	je .L8d840
	lea rdi, [rip + weapons_block_2f1a60]
	lea rsi, [rbp - 240]
	call get_entity_coords
	test eax, eax
	je .L8d840
	lea rdi, [rbp - 112]
	lea rsi, [rbp - 240]
	call explode_with_player_protected
.L8d840:
	cmp dword ptr [rip + weapons_int_2f1818], 0
	je .L8d870
	lea rbx, [rbp - 288]
	mov rdi, rbx
	call get_player_facing_direction
	vmovsd xmm0, qword ptr [rbx]
	vmovsd qword ptr [rip + weapon_aim_offset_pair], xmm0
	mov dword ptr [rip + weapons_int_2f1a7c], 3
	jmp .L8d87c
.L8d870:
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rip + weapons_block_2f1a60], xmm0
.L8d87c:
	vmovaps xmm1, xmmword ptr [rbp - 112]
	lea rbx, [rbp - 160]
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 288]
	vmovups ymmword ptr [rbx], ymm0
	vmovaps xmmword ptr [rsi], xmm1
	push 2
	pop rdx
	mov edi, NATIVE_GET_MELEE_TARGET_FOR_PED
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov rcx, qword ptr [rbx]
	mov rax, qword ptr [rbx + 8]
	mov rdx, rcx
	or rdx, rax
	je .L8d90b
	cmp rcx, qword ptr [rip + weapons_block_2f1a30]
	jne .L8d8cf
	cmp rax, qword ptr [rip + weapons_data_2f1a38]
	je .L8d90f
.L8d8cf:
	mov qword ptr [rip + weapons_block_2f1a30], rcx
	mov qword ptr [rip + weapons_data_2f1a38], rax
	push 2
	pop rdx
	mov edi, NATIVE_GET_ENTITY_HEALTH
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov dword ptr [rip + weapon_ammo_native_result], eax
	and dword ptr [rip + weapons_int_2f1a4c], 0
	mov rcx, qword ptr [rbx]
	mov rax, qword ptr [rbx + 8]
	jmp .L8d90f
.L8d90b:
	xor eax, eax
	xor ecx, ecx
.L8d90f:
	or rax, rcx
	je .L8d920
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + weapons_int_2f1a44], eax
.L8d920:
	lea rdi, [rip + weapons_block_2f1a30]
	call get_entity_from_handle
	test rax, rax
	je .L8cb64
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + weapons_int_2f1a44]
	cmp eax, 30
	ja .L8cb64
	lea rbx, [rip + weapons_block_2f1a30]
	lea rsi, [rbp - 336]
	mov rdi, rbx
	call get_entity_coords
	push 2
	pop rdx
	mov edi, NATIVE_GET_ENTITY_HEALTH
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rbx, rax
	mov eax, dword ptr [rip + weapons_int_2f1a4c]
	cmp dword ptr [rip + weapon_ammo_native_result], ebx
	setle cl
	test eax, eax
	setne dl
	or dl, cl
	jne .L8da90
	lea rdi, [rbp - 112]
	call is_current_weapon_supported
	test eax, eax
	je .L8da8a
	vmovsd xmm0, qword ptr [rbp - 336]
	vmovsd xmm1, qword ptr [rbp - 208]
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovaps xmmword ptr [rbp - 64], xmm1
	test ebx, ebx
	jle .L8da12
	cmp dword ptr [rip + weapons_int_2f1820], 0
	je .L8de3a
.L8d9d3:
	vmovaps xmm0, xmmword ptr [rip + weapons_block_2f1a30]
	lea rsi, [rbp - 736]
	vmovaps xmmword ptr [rsi], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 112]
	and qword ptr [rsi + 16], 0
	vmovups xmmword ptr [rsi + 24], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rsi + 40], xmm0
	push 7
	pop rdx
	lea rcx, [rbp - 240]
	mov edi, NATIVE_SET_ENTITY_HEALTH
	call call_native_guarded
.L8da12:
	cmp dword ptr [rip + weapons_int_2f181c], 0
	je .L8da2b
	lea rdi, [rbp - 112]
	lea rsi, [rbp - 336]
	call explode_with_player_protected
.L8da2b:
	cmp dword ptr [rip + weapons_int_2f1818], 0
	je .L8dad0
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vsubps xmm0, xmm0, xmmword ptr [rbp - 64]
	vmulps xmm1, xmm0, xmm0
	vmovshdup xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm1, xmm1, xmm1
	vaddss xmm1, xmm1, dword ptr [rip + int_2403c8]
	vbroadcastss xmm1, xmm1
	vdivps xmm0, xmm0, xmm1
	vmovlps qword ptr [rip + weapon_direction_vector], xmm0
	mov dword ptr [rip + weapons_int_2f1a4c], 4
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + weapons_int_2f1a48], eax
	mov dword ptr [rip + weapon_ammo_native_result], ebx
	jmp .L8daa4
.L8da8a:
	mov eax, dword ptr [rip + weapons_int_2f1a4c]
.L8da90:
	mov dword ptr [rip + weapon_ammo_native_result], ebx
	test eax, eax
	je .L8cb64
	mov eax, dword ptr [rip + weapons_int_2f1a48]
.L8daa4:
	mov ecx, dword ptr [rip + menu_frame_counter]
	cmp ecx, eax
	je .L8cb64
	cmp dword ptr [rip + weapons_int_2cb274], 0
	jle .L8dae2
	mov eax, dword ptr [rip + weapons_int_2cb274]
	cmp eax, 10
	jle .L8daec
	vmovss xmm2, dword ptr [rip + int_23fd18]
	jmp .L8daf4
.L8dad0:
	and dword ptr [rip + weapons_int_2f1a4c], 0
	mov dword ptr [rip + weapon_ammo_native_result], ebx
	jmp .L8cb64
.L8dae2:
	vmovss xmm2, dword ptr [rip + int_23fd10]
	jmp .L8daf4
.L8daec:
	vcvtsi2ss xmm2, xmm15, dword ptr [rip + weapons_int_2cb274]
.L8daf4:
	vmovss xmm1, dword ptr [rip + int_24033c]
	lea rdi, [rip + weapons_block_2f1a30]
	xor esi, esi
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0xbe,0x24,0x1b,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0x03,0x28,0x1b,0x00
.endif
	vaddss xmm2, xmm2, dword ptr [rip + int_2401d4]
	vmulss xmm0, xmm1, dword ptr [rip + weapon_direction_vector]
	vmulss xmm1, xmm1, dword ptr [rip + weapons_data_2f1a54]
	call set_entity_velocity
	dec dword ptr [rip + weapons_int_2f1a4c]
	jne .L8cb64
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rip + weapons_block_2f1a30], xmm0
	jmp .L8cb64
.L8db48:
	mov edi, GAME_DC27180
.L8db4d:
	mov eax, edx
.L8db4f:
	mov qword ptr [rbp - 168], rax
.L8db56:
	call read_game_global_pointer
	mov qword ptr [rbp - 64], rax
	test rax, rax
	je .L8caa9
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 168]
	xor r12d, r12d
	mov esi, dword ptr [rax + 12]
	mov eax, 0
	mov qword ptr [rbp - 120], rax
	mov eax, esi
	cmp ecx, 2
	jne .L8dbce
	mov rax, qword ptr [rbp - 64]
	cmp dword ptr [rax + 8], 272
	sete al
	test esi, esi
	setne cl
	and cl, al
	cmp cl, 1
	jne .L8caa9
	mov rcx, qword ptr [rip + weapon_shared_block]
	mov eax, esi
	shr eax, 2
	mov edx, eax
	inc eax
	mov r8d, dword ptr [rcx + 20]
	lea edx, [r8 + rdx + 1]
	mov qword ptr [rbp - 120], r8
	mov dword ptr [rcx + 20], edx
	mov rcx, qword ptr [rbp - 168]
.L8dbce:
	vmovss xmm0, dword ptr [rbp - 208]
	vmovss xmm1, dword ptr [rbp - 204]
	mov edx, 30000
	cmp eax, edx
	cmovb edx, eax
	cmp esi, 1
	lea eax, [rcx + 2]
	adc esi, 0
	mov dword ptr [rbp - 192], edx
	mov dword ptr [rbp - 296], eax
	vmovss dword ptr [rbp - 308], xmm0
	vmovss dword ptr [rbp - 340], xmm1
	push 2
	pop r15
.L8dc11:
	cmp r12d, dword ptr [rbp - 192]
	jae .L8caa9
	test r15d, r15d
	je .L8caa9
	test ebx, ebx
	je .L8caa9
	mov rax, qword ptr [rbp - 120]
	xor edx, edx
	mov r13d, esi
	add eax, r12d
	div esi
	mov rdi, qword ptr [rbp - 64]
	mov esi, edx
	mov edx, dword ptr [rbp - 296]
	call get_typed_pool_entry
	cmp rax, qword ptr [rbp - 320]
	je .L8de2f
	mov r14, rax
	cmp rax, qword ptr [rbp - 304]
	mov rax, qword ptr [rbp - 248]
	je .L8de2f
	test r14, r14
	je .L8de2f
	cmp r14, rax
	je .L8de2f
	mov rsi, qword ptr [rip + weapon_shared_block]
	mov rdi, r14
	lea rdx, [rbp - 240]
	add rsi, 8
	call get_squared_distance_to_entity
	vucomiss xmm0, dword ptr [rip + int_240a08]
	ja .L8de2f
	cmp dword ptr [rbp - 168], 2
	jne .L8dcf0
	cmp dword ptr [rip + is_weapon_test_blocked], 0
	jne .L8dcc9
	mov eax, dword ptr [rip + storm_job_mode]
	cmp eax, 1
	jne .L8dcf0
.L8dcc9:
	mov rax, qword ptr [rip + tornado_debris_table]
	xor edx, edx
	mov ecx, dword ptr [rax + 1168]
.L8dcd8:
	cmp rcx, rdx
	je .L8dcf0
	cmp qword ptr [rax + 8*rdx + 512], r14
	lea rdx, [rdx + 1]
	jne .L8dcd8
	jmp .L8de2f
.L8dcf0:
	cmp byte ptr [rbp - 84], 0
	je .L8dd06
	mov rdi, r14
	call is_entity_vehicle
	test eax, eax
	je .L8de2f
.L8dd06:
	cmp dword ptr [rbp - 168], 1
	jne .L8dd1f
	mov rdi, r14
	call is_ped_safe_to_use
	test eax, eax
	je .L8de2f
.L8dd1f:
	cmp byte ptr [rbp - 84], 0
	je .L8dd36
	mov rdi, r14
	call is_known_vehicle_model
	test eax, eax
	je .L8dd8a
	jmp .L8de2f
.L8dd36:
	cmp dword ptr [rbp - 168], 2
	jne .L8dd8a
	vmovss xmm1, dword ptr [rbp - 236]
	vmovss xmm0, dword ptr [rbp - 240]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vsubss xmm1, xmm1, dword ptr [rbp - 340]
	vsubss xmm0, xmm0, dword ptr [rbp - 308]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm2, xmm1
	ja .L8de2f
	mov rdi, r14
	call can_control_entity
	test eax, eax
	je .L8de2f
.L8dd8a:
	mov al, 1
	xor ecx, ecx
	lea r15, [rbp - 160]
.L8dd95:
	cmp rcx, 47
	ja .L8ddaf
	test al, 1
	je .L8ddaf
	cmp qword ptr [rbp + 8*rcx - 736], r14
	setne al
	inc rcx
	jmp .L8dd95
.L8ddaf:
	test al, 1
	je .L8de28
	mov rdi, r14
	mov rsi, r15
	lea rdx, [rbp - 288]
	call get_entity_handle_limited
	test eax, eax
	je .L8de28
	mov edx, dword ptr [rip + weapons_int_2f1a20]
	mov rdi, r14
	mov rsi, r15
	call matches_target_filter
	test eax, eax
	je .L8de28
	mov rax, qword ptr [rip + weapon_shared_block]
	xor ecx, ecx
.L8dde7:
	cmp rcx, 384
	je .L8de28
	cmp qword ptr [rax + 2*rcx + 32], 0
	jne .L8de00
	cmp qword ptr [rax + 2*rcx + 40], 0
	je .L8de06
.L8de00:
	add rcx, 8
	jmp .L8dde7
.L8de06:
	mov rdx, qword ptr [rbp - 160]
	dec ebx
	mov qword ptr [rax + 2*rcx + 32], rdx
	mov rdx, qword ptr [rbp - 152]
	mov qword ptr [rax + 2*rcx + 40], rdx
	mov qword ptr [rbp + rcx - 736], r14
.L8de28:
	mov r15d, dword ptr [rbp - 288]
.L8de2f:
	mov esi, r13d
	inc r12d
	jmp .L8dc11
.L8de3a:
	cmp dword ptr [rip + weapons_int_2f1818], 0
	je .L8da12
	lea rsi, [rip + weapons_block_2f1a30]
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_RAGDOLL
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L8d9d3
	jmp .L8da12
.L8de70:
	push -1
	pop rcx
	mov rdi, r13
	mov esi, r14d
	xor edx, edx
	call move_item_to_slot
	add dword ptr [rip + weapons_moved_count], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + weapon_give_step_at], eax
	jmp .L8bc91
.L8de97:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + weapons_int_2f1864], eax
.L8dea3:
	cmp dword ptr [rip + weapon_effect_switch_pair], 0
	mov ecx, dword ptr [rip + int_2e0bd0]
	je .L8dedc
	mov rax, qword ptr [rbp - 112]
	test ecx, ecx
	je .L8e0f2
	mov rdx, qword ptr [rip + weapons_long_2e0be8]
	cmp rdx, rax
	jne .L8deeb
	mov rcx, qword ptr [rip + weapons_long_2e0bf0]
	cmp rcx, qword ptr [rbp - 104]
	jne .L8deeb
	jmp .L8e0ed
.L8dedc:
	test ecx, ecx
	je .L8e0cf
	mov rdx, qword ptr [rip + weapons_long_2e0be8]
.L8deeb:
	mov rax, qword ptr [rip + weapons_long_2e0bf0]
	lea rdi, [rip + weapons_long_2e0be8]
	mov qword ptr [rbp - 736], rdx
	mov qword ptr [rbp - 728], rax
	call get_entity_from_handle
	test rax, rax
	je .L8e028
	lea r12, [rip + weapons_data_2e0bd4]
	xor r13d, r13d
	lea rbx, [rbp - 736]
	push 4
	pop r14
	lea r15, [rbp - 160]
.L8df31:
	cmp r13, 4
	je .L8df73
	lea rax, [rip + weapons_data_27b620]
	movsx rcx, byte ptr [r12]
	mov edi, NATIVE_SET_PED_CONFIG_FLAG
	mov rsi, rbx
	mov edx, r14d
	movzx eax, word ptr [r13 + rax]
	mov qword ptr [rbp - 720], rax
	mov qword ptr [rbp - 712], rcx
	mov rcx, r15
	call call_native_guarded
	add r13, 2
	inc r12
	jmp .L8df31
.L8df73:
	cmp byte ptr [rip + weapons_byte_2e0bd6], 0
	je .L8df8d
	lea rdi, [rip + weapons_long_2e0be8]
	call get_interior_at_entity
	mov dword ptr [rbp - 80], eax
	jmp .L8df94
.L8df8d:
	mov dword ptr [rbp - 80], 0
.L8df94:
	xor r13d, r13d
	lea rbx, [rip + int_2e0bd0]
	lea r14, [rbp - 736]
	push 4
	pop r15
	lea r12, [rbp - 160]
.L8dfb0:
	cmp r13, 2
	je .L8e028
	movzx eax, byte ptr [rip + weapons_byte_2e0bd6]
	bt eax, r13d
	jae .L8e023
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rbx + 4*r13 + 16]
	cmp eax, 30
	jb .L8dfe1
	mov eax, dword ptr [rbx + 4*r13 + 8]
	test eax, eax
	je .L8e023
	cmp dword ptr [rbp - 80], eax
	jne .L8e023
.L8dfe1:
	mov rax, r13
	mov ecx, 0
	mov edx, 197
	mov edi, NATIVE_DISABLE_WEAPON_SELECTION_FOR_PED
	mov rsi, r14
	xor rax, 1
	test r13, r13
	cmove rcx, rdx
	mov edx, r15d
	mov qword ptr [rbp - 720], rcx
	mov qword ptr [rbp - 712], rax
	mov eax, NATIVE_SET_PED_CONFIG_FLAG
	mov rcx, r12
	cmove rdi, rax
	call call_native_guarded
.L8e023:
	inc r13
	jmp .L8dfb0
.L8e028:
	lea rbx, [rip + weapons_data_2e0bf8]
	xor r15d, r15d
	lea r13, [rip + int_2e0bd0]
	lea r14, [rbp - 736]
	lea r12, [rbp - 160]
.L8e047:
	cmp r15, 8
	je .L8e0bc
	mov rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L8e0b3
	vmovups xmm0, xmmword ptr [rbx]
	mov eax, dword ptr [r13 + 4*r15 + 176]
	mov edi, NATIVE_SET_ENTITY_PROOFS
	mov rsi, r14
	vmovaps xmmword ptr [rbp - 736], xmm0
	mov qword ptr [rbp - 720], rax
	and qword ptr [rbp - 712], 0
	push 4
	pop rdx
	mov rcx, r12
	call call_native_guarded
	movsx rax, byte ptr [r15 + r13 + 168]
	mov edi, NATIVE_SET_ENTITY_CAN_BE_DAMAGED
	mov rsi, r14
	mov qword ptr [rbp - 720], rax
	push 3
	pop rdx
	mov rcx, r12
	call call_native_guarded
.L8e0b3:
	inc r15
	add rbx, 16
	jmp .L8e047
.L8e0bc:
	lea rdi, [rip + int_2e0bd0]
	mov edx, 216
	xor esi, esi
	call memset
.L8e0cf:
	cmp dword ptr [rip + weapon_effect_switch_pair], 0
	je .L8e22d
	cmp dword ptr [rip + int_2e0bd0], 0
	mov rax, qword ptr [rbp - 112]
	je .L8e0f2
	mov rcx, qword ptr [rbp - 104]
.L8e0ed:
	xor r13d, r13d
	jmp .L8e111
.L8e0f2:
	mov rcx, qword ptr [rbp - 104]
	mov r13b, 1
	mov dword ptr [rip + int_2e0bd0], 1
	mov qword ptr [rip + weapons_long_2e0be8], rax
	mov qword ptr [rip + weapons_long_2e0bf0], rcx
.L8e111:
	lea rdx, [rbp - 736]
	xor r12d, r12d
	lea rbx, [rip + weapons_data_27b620]
	mov qword ptr [rdx], rax
	mov qword ptr [rdx + 8], rcx
	mov eax, dword ptr [rip + game_blocking_state_flags]
	mov dword ptr [rbp - 64], eax
	and eax, 60
	cmp eax, 1
	mov eax, 0
	adc rax, 2
	mov qword ptr [rbp - 80], rax
.L8e145:
	cmp qword ptr [rbp - 80], r12
	je .L8e227
	test r13b, r13b
	jne .L8e16a
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	cmp edx, 3
	jne .L8e227
.L8e16a:
	movzx eax, word ptr [rbx]
	mov edi, NATIVE_GET_PED_CONFIG_FLAG
	lea rsi, [rbp - 736]
	mov qword ptr [rbp - 720], rax
	push 3
	pop rdx
	lea rcx, [rbp - 160]
	call call_native_guarded
	mov r15, qword ptr [rbp - 160]
	xor r14d, r14d
	and r15d, 1
	cmp r12, 2
	setb r14b
	cmp r15d, r14d
	setne al
	cmp r12, 1
	ja .L8e1c4
	or al, r13b
	je .L8e1c4
	lea rax, [rip + int_2e0bd0]
	mov byte ptr [r12 + rax + 4], r15b
	jmp .L8e1eb
.L8e1c4:
	cmp r15d, r14d
	je .L8e1eb
	or byte ptr [rip + weapons_byte_2e0bd6], 1
	lea rdi, [rbp - 112]
	call get_interior_at_entity
	mov dword ptr [rip + weapons_int_2e0bd8], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + weapons_int_2e0be0], eax
.L8e1eb:
	cmp r15d, r14d
	je .L8e21b
	xor eax, eax
	cmp r12, 2
	mov edi, NATIVE_SET_PED_CONFIG_FLAG
	lea rsi, [rbp - 736]
	setb al
	mov qword ptr [rbp - 712], rax
	push 4
	pop rdx
	lea rcx, [rbp - 160]
	call call_native_guarded
.L8e21b:
	inc r12
	add rbx, 2
	jmp .L8e145
.L8e227:
	test byte ptr [rbp - 64], 60
	je .L8e27d
.L8e22d:
	cmp dword ptr [rip + weapon_protection_request], 0
	je .L8e246
	test dword ptr [rip + game_blocking_state_flags], 60
	je .L8e3ad
.L8e246:
	cmp dword ptr [rip + weapons_int_2f1aa0], 0
	je .L8e25c
	cmp dword ptr [rip + weapon_protection_request], 0
	je .L8e497
.L8e25c:
	mov eax, dword ptr [rip + weapon_protection_request]
	mov dword ptr [rip + weapons_int_2f1aa0], eax
.L8e268:
	add rsp, 840
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L8e27d:
	lea rsi, [rbp - 736]
	and qword ptr [rsi + 16], 0
	push 3
	pop rdx
	lea rbx, [rbp - 160]
	mov edi, NATIVE_IS_WEAPON_SELECTION_DISABLED_FOR_PED
	mov rcx, rbx
	call call_native_guarded
	test byte ptr [rbx], 1
	je .L8e2f8
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + weapons_int_2e0be4]
	cmp eax, 15
	jb .L8e2f8
	lea rsi, [rbp - 736]
	and qword ptr [rsi + 16], 0
	push 3
	pop rdx
	lea rcx, [rbp - 160]
	mov edi, NATIVE_ENABLE_WEAPON_SELECTION_FOR_PED
	call call_native_guarded
	or byte ptr [rip + weapons_byte_2e0bd6], 2
	lea rdi, [rbp - 112]
	call get_interior_at_entity
	mov dword ptr [rip + weapons_int_2e0bdc], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + weapons_int_2e0be4], eax
.L8e2f8:
	cmp dword ptr [rip + is_menu_open], 0
	je .L8e5a5
.L8e305:
	lea rsi, [rbp - 112]
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_SHOOTING
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov ecx, dword ptr [rip + weapons_int_2e0ca4]
	and eax, 1
	mov dword ptr [rip + weapons_int_2e0ca4], eax
	je .L8e22d
	test ecx, ecx
	jne .L8e22d
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 336]
	lea rsi, [rbp - 352]
	vmovaps xmmword ptr [rbp - 288], xmm0
	call get_camera_position_rotation
	vmovss xmm0, dword ptr [rip + int_240138]
	vmovss xmm1, dword ptr [rip + int_2407ec]
	xor eax, eax
.L8e36c:
	cmp rax, 3
	je .L8e4c4
	vmovss xmm2, dword ptr [rbp + 4*rax - 336]
	vmovss xmm3, dword ptr [rbp + 4*rax - 352]
	vmovaps xmm4, xmm2
	vfmadd231ss xmm2, xmm3, xmm1
	vfmadd231ss xmm4, xmm3, xmm0
	vmovss dword ptr [rbp + 4*rax - 748], xmm2
	vmovss dword ptr [rbp + 4*rax - 760], xmm4
	inc rax
	jmp .L8e36c
.L8e3ad:
	cmp dword ptr [rip + player_protection_mode], 0
	mov dword ptr [rip + weapons_int_2f1aa0], 1
	je .L8e5ff
.L8e3c4:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	cmp edx, 13
	jne .L8e66f
	lea rbx, [rbp - 240]
	vxorps xmm0, xmm0, xmm0
	lea r14, [rbp - 288]
	mov edi, NATIVE_PLAYER_PED_ID
	xor esi, esi
	xor edx, edx
	mov rcx, rbx
	vmovups ymmword ptr [rbx], ymm0
	vmovups ymmword ptr [r14], ymm0
	vzeroupper
	call call_native_guarded
	vmovaps xmm0, xmmword ptr [rbx]
	lea rsi, [rbp - 736]
	vmovaps xmmword ptr [rsi], xmm0
	push 2
	pop rdx
	mov edi, NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH
	mov rcx, r14
	call call_native_guarded
	mov r12d, dword ptr [r14]
	test r12, r12
	je .L8e66f
	push 3
	pop r13
	mov eax, dword ptr [rip + player_protection_mode]
	lea rbx, [rbp - 736]
	mov qword ptr [rbx], r13
	mov qword ptr [rbx + 8], rax
	mov qword ptr [rbx + 16], r12
	push 3
	pop r14
	lea r15, [rbp - 160]
	mov edi, NATIVE_SET_RELATIONSHIP_BETWEEN_GROUPS
	mov rsi, rbx
	mov edx, r14d
	mov rcx, r15
	call call_native_guarded
	mov eax, dword ptr [rip + player_protection_mode]
	mov edi, NATIVE_SET_RELATIONSHIP_BETWEEN_GROUPS
	mov rsi, rbx
	mov edx, r14d
	mov rcx, r15
	mov qword ptr [rbx], r13
	mov qword ptr [rbx + 8], r12
	mov qword ptr [rbx + 16], rax
	call call_native_guarded
	jmp .L8e66f
.L8e497:
	xor ebx, ebx
	lea r14, [rip + protected_ped_list]
.L8e4a0:
	cmp rbx, 896
	je .L8e25c
	cmp dword ptr [rbx + r14 + 16], 0
	je .L8e4be
	lea rdi, [r14 + rbx]
	call remove_ped_protection
.L8e4be:
	add rbx, 56
	jmp .L8e4a0
.L8e4c4:
	lea rdi, [rbp - 760]
	lea rsi, [rbp - 748]
	push 31
	pop rdx
	lea rcx, [rbp - 112]
	lea r8, [rbp - 240]
	lea r9, [rbp - 288]
	call cast_ray
	test eax, eax
	je .L8e22d
	lea rdi, [rbp - 288]
	call get_entity_from_handle
	test rax, rax
	je .L8e22d
	mov al, byte ptr [rax + 48]
	and al, -2
	cmp al, 2
	jne .L8e22d
	lea r14, [rbp - 288]
	push 2
	pop r15
	mov edi, NATIVE_GET_ENTITY_CAN_BE_DAMAGED
	mov rsi, r14
	mov edx, r15d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, NATIVE_GET_ENTITY_PROOFS
	mov rsi, r14
	mov edx, r15d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov rbx, rax
	call call_native_int
	cmp dword ptr [rip + int_2ceabc], 0
	mov r14, rax
	je .L8e862
	xor r12d, r12d
	lea r13, [rip + data_2e0140]
	lea r15, [rbp - 288]
.L8e575:
	cmp r12, 1792
	je .L8e862
	cmp dword ptr [r12 + r13 + 16], 0
	je .L8e59f
	lea rdi, [r13 + r12]
	mov rsi, r15
	call are_handles_equal
	test eax, eax
	jne .L8e22d
.L8e59f:
	add r12, 112
	jmp .L8e575
.L8e5a5:
	xor r12d, r12d
	lea r13, [rip + weapons_data_27b630]
	lea rbx, [rbp - 736]
	push 3
	pop r14
	lea r15, [rbp - 160]
.L8e5c1:
	cmp r12, 20
	je .L8e305
	mov eax, dword ptr [r12 + r13]
	and qword ptr [rbp - 736], 0
	mov edi, NATIVE_ENABLE_CONTROL_ACTION
	mov rsi, rbx
	mov edx, r14d
	mov rcx, r15
	mov qword ptr [rbp - 728], rax
	and qword ptr [rbp - 720], 0
	call call_native_guarded
	add r12, 4
	jmp .L8e5c1
.L8e5ff:
	lea rcx, [rbp - 160]
	lea rax, [rip + aLeonidaHurt]
	lea rsi, [rbp - 736]
	and qword ptr [rcx], 0
	mov qword ptr [rsi], rax
	lea rax, [rip + weapon_effect_choice]
	mov qword ptr [rsi + 8], rax
	push 2
	pop rdx
	mov edi, NATIVE_ADD_RELATIONSHIP_GROUP
	call call_native_guarded
	mov esi, dword ptr [rip + weapon_effect_choice]
	lea rdi, [rip + aHurtProtectedR]
	cmp rsi, 1
	sbb eax, eax
	or eax, esi
	mov dword ptr [rip + player_protection_mode], eax
	xor eax, eax
	call write_log_line
	mov eax, dword ptr [rip + player_protection_mode]
	test eax, eax
	je .L8e66f
	cmp eax, -1
	jne .L8e3c4
	and dword ptr [rip + player_protection_mode], 0
.L8e66f:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	cmp edx, 7
	jne .L8e6a4
	mov rax, qword ptr [rbp - 792]
	or rax, qword ptr [rbp - 800]
	je .L8e6a4
	mov rsi, qword ptr [rbp - 248]
	lea rdi, [rbp - 800]
	call unprotect_ped_for_damage
.L8e6a4:
	bt dword ptr [rip + pressed_pad_buttons], 8
	jae .L8e71b
	vxorps xmm0, xmm0, xmm0
	lea rbx, [rbp - 240]
	mov edi, NATIVE_GET_PLAYER_INDEX
	xor esi, esi
	xor edx, edx
	vmovups ymmword ptr [rbx], ymm0
	vzeroupper
	call call_native_no_result_buffer
	lea rsi, [rbp - 736]
	mov qword ptr [rsi], rax
	mov qword ptr [rsi + 8], rbx
	push 2
	pop rdx
	lea rbx, [rbp - 160]
	mov edi, NATIVE_GET_PLAYER_TARGET_ENTITY
	mov rcx, rbx
	call call_native_guarded
	test byte ptr [rbx], 1
	je .L8e71b
	mov rax, qword ptr [rbp - 232]
	or rax, qword ptr [rbp - 240]
	je .L8e71b
	mov rsi, qword ptr [rbp - 248]
	lea rdi, [rbp - 240]
	call unprotect_ped_for_damage
.L8e71b:
	vmovaps xmm0, xmmword ptr [rbp - 112]
	lea rsi, [rbp - 736]
	lea rbx, [rbp - 160]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbx], xmm0
	push 2
	pop rdx
	mov edi, NATIVE_GET_MELEE_TARGET_FOR_PED
	mov rcx, rbx
	call call_native_guarded
	mov rax, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	mov rdx, rax
	or rdx, rcx
	je .L8e773
	mov rsi, qword ptr [rbp - 248]
	lea rdi, [rbp - 240]
	mov qword ptr [rdi], rax
	mov qword ptr [rdi + 8], rcx
	call unprotect_ped_for_damage
.L8e773:
	vmovaps xmm0, xmmword ptr [rbp - 112]
	and qword ptr [rbp - 160], 0
	xor edx, edx
	vmovaps xmmword ptr [rbp - 736], xmm0
	mov qword ptr [rbp - 720], 33
	mov eax, dword ptr [rip + menu_frame_counter]
	push 30
	pop rcx
	div ecx
	cmp edx, 11
	jne .L8e7e4
	lea rsi, [rbp - 736]
	push 3
	pop rdx
	mov edi, NATIVE_GET_PED_CONFIG_FLAG
	mov rcx, rbx
	call call_native_guarded
	test byte ptr [rbx], 1
	jne .L8e7e4
	lea rsi, [rbp - 736]
	mov qword ptr [rsi + 24], 1
	push 4
	pop rdx
	lea rcx, [rbp - 160]
	mov edi, NATIVE_SET_PED_CONFIG_FLAG
	call call_native_guarded
.L8e7e4:
	lea rbx, [rip + protected_ped_list]
	xor r15d, r15d
	push 56
	pop r14
	push 15
	pop r12
.L8e7f6:
	cmp r15, 16
	je .L8e268
	cmp dword ptr [rbx + 16], 0
	je .L8e859
	mov rdi, rbx
	call get_entity_from_handle
	mov rsi, rax
	mov eax, dword ptr [rbx + 16]
	test eax, eax
	je .L8e859
	test rsi, rsi
	je .L8e84c
	cmp dword ptr [rsi + 156], eax
	jne .L8e84c
	mov ecx, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	lea eax, [rcx + r15]
	div r12d
	imul eax, eax, 15
	sub eax, ecx
	cmp eax, r15d
	jne .L8e859
	mov rdi, rbx
	xor edx, edx
	xor ecx, ecx
	call protect_ped_from_harm
	jmp .L8e859
.L8e84c:
	mov rdi, rbx
	xor esi, esi
	mov rdx, r14
	call memset
.L8e859:
	inc r15
	add rbx, 56
	jmp .L8e7f6
.L8e862:
	and ebx, 1
	sete al
	test r14d, r14d
	setne cl
	or cl, al
	cmp cl, 1
	jne .L8e22d
	mov rax, qword ptr [rbp - 288]
	mov rcx, qword ptr [rbp - 280]
	xor edx, edx
	lea r12, [rip + int_2e0bd0]
	lea rsi, [rip + int_2e0bd0]
.L8e897:
	cmp rdx, 128
	je .L8e8b8
	cmp qword ptr [rdx + r12 + 40], rax
	jne .L8e8b2
	cmp qword ptr [rdx + rsi + 48], rcx
	je .L8e22d
.L8e8b2:
	add rdx, 16
	jmp .L8e897
.L8e8b8:
	mov r13d, dword ptr [rip + weapons_int_2e0ca0]
	lea eax, [r13 + 1]
	and r13d, 7
	mov dword ptr [rip + weapons_int_2e0ca0], eax
	mov eax, r13d
	shl eax, 4
	lea r15, [rax + r12 + 40]
	mov rdi, r15
	call get_entity_from_handle
	test rax, rax
	je .L8e95b
	vmovups xmm0, xmmword ptr [r15]
	lea rax, [rip + int_2e0bd0]
	lea r12, [rbp - 736]
	mov eax, dword ptr [rax + 4*r13 + 176]
	vmovaps xmmword ptr [r12], xmm0
	mov qword ptr [r12 + 16], rax
	and qword ptr [r12 + 24], 0
	push 4
	pop rdx
	lea rcx, [rbp - 160]
	mov edi, NATIVE_SET_ENTITY_PROOFS
	mov rsi, r12
	call call_native_guarded
	lea rax, [rip + int_2e0bd0]
	movsx rax, byte ptr [r13 + rax + 168]
	mov qword ptr [r12 + 16], rax
	push 3
	pop rdx
	mov rsi, r12
	mov edi, NATIVE_SET_ENTITY_CAN_BE_DAMAGED
	lea rcx, [rbp - 160]
	lea r12, [rip + int_2e0bd0]
	call call_native_guarded
.L8e95b:
	mov rax, qword ptr [rbp - 288]
	mov rcx, qword ptr [rbp - 280]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [r15], rax
	mov qword ptr [r15 + 8], rcx
	mov byte ptr [r13 + r12 + 168], bl
	lea rbx, [rbp - 736]
	mov dword ptr [r12 + 4*r13 + 176], r14d
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], rcx
	vmovaps xmmword ptr [rbx + 16], xmm0
	push 4
	pop rdx
	lea r14, [rbp - 160]
	mov edi, NATIVE_SET_ENTITY_PROOFS
	mov rsi, rbx
	mov rcx, r14
	call call_native_guarded
	mov qword ptr [rbx + 16], 1
	push 3
	pop rdx
	mov edi, NATIVE_SET_ENTITY_CAN_BE_DAMAGED
	mov rsi, rbx
	mov rcx, r14
	call call_native_guarded
	jmp .L8e22d
.L8e9d1:
	lea rdi, [rbp - 112]
	mov rsi, r13
	call query_item_by_guid
	inc dword ptr [rip + removed_weapon_count]
.L8e9e3:
	cmp dword ptr [r13 + 92], 0
	mov esi, dword ptr [rbx]
	lea rax, [rip + aUnownedRemoved]
	lea rdx, [rip + aOwnedToStorage]
	lea rdi, [rip + aWeapRemoveXS]
	cmove rdx, rax
	xor eax, eax
	call write_log_line
	jmp .L8c024
.L8ea0f:
	cmp dword ptr [rip + weapon_protection_request], 0
	jne .L8b9d0
	cmp dword ptr [rip + weapons_int_2e0860], 0
	jne .L8b9d0
	cmp dword ptr [rip + int_2e0bd0], 0
	jne .L8b9d0
	mov eax, dword ptr [rip + weapons_int_2f1920]
	or eax, dword ptr [rip + int_2f17a4]
	jne .L8b9d0
	mov eax, dword ptr [rip + weapons_int_2f1938]
	or eax, dword ptr [rip + int_2f17ac]
	jne .L8b9d0
	lea rax, [rip + data_2cec50]
	cmp dword ptr [rax], 0
	jne .L8b9d0
	mov rax, qword ptr [rip + weapon_inventory_list]
	cmp dword ptr [rax + 4], 0
	jne .L8b9d0
	cmp dword ptr [rax], 0
	jne .L8b9d0
	jmp .L8e268
	.size update_weapon_inventory_options, . - update_weapon_inventory_options
.endif

// Runs the game event for the weapon at a table index.
.ifndef FROM_C_give_weapon_by_index
	.section .text.give_weapon_by_index,"ax",@progbits
	.globl give_weapon_by_index
	.type give_weapon_by_index,@function
give_weapon_by_index:
	movsxd rdi, edi
	lea rax, [rip + weapons_data_271260]
	mov edx, esi
	mov esi, dword ptr [rax + 4*rdi]
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size give_weapon_by_index, . - give_weapon_by_index
.endif

// Gives a ped a weapon through a game script event and logs it.
.ifndef FROM_C_give_ped_weapon_by_hash
	.section .text.give_ped_weapon_by_hash,"ax",@progbits
	.globl give_ped_weapon_by_hash
	.type give_ped_weapon_by_hash,@function
give_ped_weapon_by_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r15, qword ptr [GAME_C71EE78]
	mov ebx, esi
	mov qword ptr [rbp - 56], rdi
	call get_entity_from_handle
	push -1
	pop r13
	lea rdx, [rip + data_26f930]
	xor ecx, ecx
.L102391:
	test ebx, ebx
	je .L1023aa
	cmp rcx, 111
	jae .L1023aa
	cmp dword ptr [rdx], ebx
	cmove r13d, ecx
	inc rcx
	add rdx, 28
	jmp .L102391
.L1023aa:
	test r15, r15
	je .L1023b9
	movzx ecx, word ptr [GAME_C71EE80]
	jmp .L1023bb
.L1023b9:
	xor ecx, ecx
.L1023bb:
	mov esi, ecx
	add r15, 16
	xor r12d, r12d
	xor ecx, ecx
	xor r14d, r14d
.L1023c9:
	test r13d, r13d
	js .L102496
	cmp rcx, rsi
	jae .L10240a
	cmp esi, 4095
	ja .L10240a
	test r14, r14
	jne .L10240a
	cmp dword ptr [r15 - 16], 135732626
	jne .L1023fe
	cmp word ptr [r15], 1
	jne .L1023fe
	mov rdx, qword ptr [r15 - 8]
	mov r14, qword ptr [rdx]
	jmp .L102401
.L1023fe:
	xor r14d, r14d
.L102401:
	inc rcx
	add r15, 24
	jmp .L1023c9
.L10240a:
	test rax, rax
	je .L102496
	test r14, r14
	je .L102496
	cmp qword ptr [r14], GAME_A72FA80
	jne .L102496
	lea rsi, [r14 + 24]
	lea rdi, [rbp - 80]
	mov qword ptr [rbp - 48], rsi
	push 20
	pop rdx
	mov r15, rax
	call memcpy
	vpmovsxwq xmm0, dword ptr [rip + weapons_int_240374]
	mov dword ptr [r14 + 24], ebx
	mov eax, r13d
	lea rcx, [rip + weapons_data_271260]
	mov rdi, r15
	mov esi, 135732626
	vpinsrd xmm0, xmm0, dword ptr [rcx + 4*rax], 0
	vmovdqu xmmword ptr [r14 + 28], xmm0
	call run_event_as_ped_thread
	mov rdi, qword ptr [rbp - 48]
	mov r12d, eax
	lea rsi, [rbp - 80]
	push 20
	pop rdx
	call memcpy
	mov rax, qword ptr [rbp - 56]
	mov edx, ebx
	mov ecx, r12d
	lea rdi, [rip + aArmXSpecXD]
	mov rsi, qword ptr [rax]
	xor eax, eax
	call write_log_line
.L102496:
	mov eax, r12d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size give_ped_weapon_by_hash, . - give_ped_weapon_by_hash
.endif

// Walks an entity's current slot to the object of type 1 it holds, if valid.
.ifndef FROM_C_get_entity_weapon_object
	.section .text.get_entity_weapon_object,"ax",@progbits
	.globl get_entity_weapon_object
	.type get_entity_weapon_object,@function
get_entity_weapon_object:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rdi + 216]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L134613
	movzx eax, byte ptr [GAME_EA7DAC8]
	movzx eax, byte ptr [rbx + rax + 192]
	cmp rax, 255
	je .L1345da
	mov rbx, qword ptr [rbx + 8*rax + 16]
	jmp .L1345dc
.L1345da:
	xor ebx, ebx
.L1345dc:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L134613
	cmp byte ptr [rbx + 240], 1
	jne .L134613
	mov rdi, qword ptr [rbx + 32]
	call is_valid_pointer
	test eax, eax
	je .L134613
	mov rdi, qword ptr [rbx + 104]
	call is_valid_pointer
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	cmovne rax, rbx
	jmp .L134615
.L134613:
	xor eax, eax
.L134615:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_entity_weapon_object, . - get_entity_weapon_object
.endif

// Returns a validated object from a ped component.
.ifndef FROM_C_get_ped_weapon_manager
	.section .text.get_ped_weapon_manager,"ax",@progbits
	.globl get_ped_weapon_manager
	.type get_ped_weapon_manager,@function
get_ped_weapon_manager:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rsi, rdi
	mov edi, GAME_CODE_798130
	call get_entity_component_checked
	test rax, rax
	je .L135e72
	add rax, 5136
	mov ecx, GAME_CODE_792A50
	xor esi, esi
	mov rdi, rax
	call rcx
	mov rbx, rax
	jmp .L135e74
.L135e72:
	xor ebx, ebx
.L135e74:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L135e98
	mov rdi, qword ptr [rbx + 832]
	call is_valid_pointer
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	cmovne rax, rbx
	jmp .L135e9a
.L135e98:
	xor eax, eax
.L135e9a:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_ped_weapon_manager, . - get_ped_weapon_manager
.endif

// Reads the hash of an object's current item or its default.
.ifndef FROM_C_get_weapon_model_hash
	.section .text.get_weapon_model_hash,"ax",@progbits
	.globl get_weapon_model_hash
	.type get_weapon_model_hash,@function
get_weapon_model_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, qword ptr [rdi + 40]
	mov r15, rdi
	mov rdi, rbx
	call is_valid_pointer
	xor r14d, r14d
	test eax, eax
	je .L136046
	mov rbx, qword ptr [rbx + 40]
	jmp .L136048
.L136046:
	xor ebx, ebx
.L136048:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1360b5
	mov eax, dword ptr [r15 + 20]
	movzx ecx, word ptr [rbx + 272]
	cmp eax, ecx
	jae .L13609b
	mov rcx, qword ptr [rbx + 264]
	mov r14, qword ptr [rcx + 8*rax]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L136080
	mov r14, qword ptr [r14 + 16]
	jmp .L136083
.L136080:
	xor r14d, r14d
.L136083:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L13609b
	mov r14d, dword ptr [r14 + 224]
	test r14d, r14d
	jne .L1360b5
.L13609b:
	mov rbx, qword ptr [rbx + 16]
	mov rdi, rbx
	call is_valid_pointer
	mov r14d, 0
	test eax, eax
	je .L1360b5
	mov r14d, dword ptr [rbx + 40]
.L1360b5:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_weapon_model_hash, . - get_weapon_model_hash
.endif

// Checks whether the weapon's table index falls in two special ranges.
.ifndef FROM_C_is_thrown_weapon
	.section .text.is_thrown_weapon,"ax",@progbits
	.globl is_thrown_weapon
	.type is_thrown_weapon,@function
is_thrown_weapon:
	push rbp
	mov rbp, rsp
	call find_weapon_index
	test eax, eax
	js .L136557
	mov ecx, eax
	lea eax, [rcx - 59]
	cmp eax, -5
	ja .L13655b
	add ecx, -92
	xor eax, eax
	cmp ecx, 12
	setb al
	jmp .L13655e
.L136557:
	xor eax, eax
	jmp .L13655e
.L13655b:
	push 1
	pop rax
.L13655e:
	pop rbp
	ret
	.size is_thrown_weapon, . - is_thrown_weapon
.endif

// Finds a weapon hash in the table of 111 entries.
.ifndef FROM_C_find_weapon_index
	.section .text.find_weapon_index,"ax",@progbits
	.globl find_weapon_index
	.type find_weapon_index,@function
find_weapon_index:
	lea rdx, [rip + data_26f930]
	xor ecx, ecx
	push -1
	pop rax
.L1367bf:
	cmp rcx, 111
	je .L1367d4
	cmp dword ptr [rdx], edi
	je .L1367d2
	inc rcx
	add rdx, 28
	jmp .L1367bf
.L1367d2:
	mov eax, ecx
.L1367d4:
	ret
	.size find_weapon_index, . - find_weapon_index
.endif

// Unsure: tests weapon flag bits to classify how it fires.
.ifndef FROM_C_is_instant_hit_weapon
	.section .text.is_instant_hit_weapon,"ax",@progbits
	.globl is_instant_hit_weapon
	.type is_instant_hit_weapon,@function
is_instant_hit_weapon:
	xor eax, eax
	test di, di
	js .L136981
	bt edi, 16
	jb .L136975
	cmp edi, 8126464
	mov eax, 273
	setb cl
	bextr eax, edi, eax
	or al, cl
	jmp .L13697e
.L136975:
	cmp edi, 67108864
	setb al
.L13697e:
	movzx eax, al
.L136981:
	ret
	.size is_instant_hit_weapon, . - is_instant_hit_weapon
.endif

// Copies the damage and range values of a weapon from the game table.
.ifndef FROM_C_read_weapon_stats
	.section .text.read_weapon_stats,"ax",@progbits
	.globl read_weapon_stats
	.type read_weapon_stats,@function
read_weapon_stats:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, edi
	mov edi, GAME_DB455F0
	mov rbx, rsi
	call read_game_global_pointer
	xor ecx, ecx
	test rax, rax
	je .L1369de
	movzx edx, word ptr [GAME_DB455F8]
	cmp r14d, edx
	jae .L1369de
	mov ecx, r14d
	imul rcx, rcx, 192
	vmovss xmm0, dword ptr [rax + rcx + 48]
	vmovups xmm1, xmmword ptr [rax + rcx + 4]
	vmovsd xmm2, qword ptr [rax + rcx + 32]
	vmaxss xmm0, xmm0, xmm1
	vmovups xmmword ptr [rbx], xmm1
	vmovsd qword ptr [rbx + 16], xmm2
	vmovss dword ptr [rbx + 24], xmm0
	push 1
	pop rcx
.L1369de:
	mov eax, ecx
	pop rbx
	pop r14
	pop rbp
	ret
	.size read_weapon_stats, . - read_weapon_stats
.endif

// Returns the weapon's damage, scaled by one of two multipliers.
.ifndef FROM_C_get_weapon_damage_value
	.section .text.get_weapon_damage_value,"ax",@progbits
	.globl get_weapon_damage_value
	.type get_weapon_damage_value,@function
get_weapon_damage_value:
	xor eax, eax
	test byte ptr [rsi + 44], 16
	vmovss xmm0, dword ptr [rsi + 24]
	sete al
	vmulss xmm0, xmm0, dword ptr [rdi + 4*rax + 16]
	ret
	.size get_weapon_damage_value, . - get_weapon_damage_value
.endif

// Checks that a weapon's table entry has no blast or special values.
.ifndef FROM_C_is_plain_bullet_weapon
	.section .text.is_plain_bullet_weapon,"ax",@progbits
	.globl is_plain_bullet_weapon
	.type is_plain_bullet_weapon,@function
is_plain_bullet_weapon:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	mov edi, GAME_DB455F0
	call read_game_global_pointer
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	je .L136a54
	movzx edx, word ptr [GAME_DB455F8]
	cmp ebx, edx
	jae .L136a54
	mov edx, ebx
	vxorps xmm0, xmm0, xmm0
	imul rdx, rdx, 192
	vmovss xmm1, dword ptr [rcx + rdx + 68]
	vucomiss xmm1, xmm0
	ja .L136a54
	vmovss xmm1, dword ptr [rcx + rdx + 52]
	vucomiss xmm1, xmm0
	ja .L136a54
	xor eax, eax
	cmp byte ptr [rcx + rdx + 133], 0
	sete al
.L136a54:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_plain_bullet_weapon, . - is_plain_bullet_weapon
.endif

// Returns a ped's current object and slot number below five.
.ifndef FROM_C_get_ped_weapon_object
	.section .text.get_ped_weapon_object,"ax",@progbits
	.globl get_ped_weapon_object
	.type get_ped_weapon_object,@function
get_ped_weapon_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r14, rdi
	call is_entity_vehicle
	test eax, eax
	je .L13bd7f
	push 18
	pop rsi
	mov rdi, r14
	call get_entity_extension
	mov r14, rax
	jmp .L13bd82
.L13bd7f:
	xor r14d, r14d
.L13bd82:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L13bd97
	mov r15, qword ptr [r14 + 240]
	jmp .L13bd9a
.L13bd97:
	xor r15d, r15d
.L13bd9a:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L13bdb2
	mov eax, dword ptr [r14 + 236]
	cmp eax, 5
	jl .L13bdc6
.L13bdb2:
	and dword ptr [rbx], 0
.L13bdb5:
	xor r15d, r15d
.L13bdb8:
	mov rax, r15
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L13bdc6:
	mov dword ptr [rbx], eax
	test eax, eax
	je .L13bdb5
	jmp .L13bdb8
	.size get_ped_weapon_object, . - get_ped_weapon_object
.endif

// Looks up a weapon index and classifies it.
.ifndef FROM_C_is_weapon_hash_usable
	.section .text.is_weapon_hash_usable,"ax",@progbits
	.globl is_weapon_hash_usable
	.type is_weapon_hash_usable,@function
is_weapon_hash_usable:
	push rbp
	mov rbp, rsp
	call find_weapon_index
	test eax, eax
	js .L14509d
	mov edi, eax
	pop rbp
	jmp classify_weapon_index
.L14509d:
	xor eax, eax
	pop rbp
	ret
	.size is_weapon_hash_usable, . - is_weapon_hash_usable
.endif

// Returns a class from 0 to 2 for a weapon table index.
.ifndef FROM_C_classify_weapon_index
	.section .text.classify_weapon_index,"ax",@progbits
	.globl classify_weapon_index
	.type classify_weapon_index,@function
classify_weapon_index:
	movsxd rax, edi
	add rax, -64
	cmp rax, 40
	jae .L145376
	push 1
	pop rax
	ret
.L145376:
	lea ecx, [rdi - 55]
	cmp ecx, 55
	ja .L145391
	movabs rdx, 71494644084506639
	xor eax, eax
	bt rdx, rcx
	jae .L145391
	ret
.L145391:
	mov eax, edi
	lea rcx, [rip + weapons_data_272fba]
	and edi, 7
	sar eax, 3
	cdqe
	movzx eax, byte ptr [rax + rcx]
	bt eax, edi
	push 2
	pop rax
	sbb eax, -1
	ret
	.size classify_weapon_index, . - classify_weapon_index
.endif

// Unsure: checks whether the weapon index is in two ranges.
.ifndef FROM_C_is_long_gun_weapon
	.section .text.is_long_gun_weapon,"ax",@progbits
	.globl is_long_gun_weapon
	.type is_long_gun_weapon,@function
is_long_gun_weapon:
	push rbp
	mov rbp, rsp
	call find_weapon_index
	test eax, eax
	js .L14e94c
	mov ecx, eax
	lea eax, [rcx - 64]
	cmp eax, 28
	jae .L14e950
	push 1
	pop rax
	jmp .L14e95b
.L14e94c:
	xor eax, eax
	jmp .L14e95b
.L14e950:
	add ecx, -92
	xor eax, eax
	cmp ecx, 12
	setb al
.L14e95b:
	pop rbp
	ret
	.size is_long_gun_weapon, . - is_long_gun_weapon
.endif

// Unsure: calls a twelve-argument native with a position, type and sizes.
.ifndef FROM_C_create_explosion_at
	.section .text.create_explosion_at,"ax",@progbits
	.globl create_explosion_at
	.type create_explosion_at,@function
create_explosion_at:
	push rbp
	mov rbp, rsp
	sub rsp, 128
	vxorps xmm4, xmm4, xmm4
	lea rax, [rbp - 128]
	mov ecx, esi
	vmovups ymmword ptr [rax + 64], ymm4
	vmovups xmm4, xmmword ptr [rdi]
	vmovaps xmmword ptr [rax], xmm4
	mov qword ptr [rax + 16], rcx
	vmovd ecx, xmm3
	vmovss dword ptr [rax + 24], xmm0
	vmovss dword ptr [rax + 28], xmm1
	vmovss dword ptr [rax + 32], xmm2
	and dword ptr [rax + 36], 0
	mov qword ptr [rax + 40], rcx
	or qword ptr [rax + 48], -1
	mov ecx, 3212836864
	mov qword ptr [rax + 56], 1
	mov qword ptr [rax + 80], rcx
	push 12
	pop rdx
	lea rcx, [rbp - 32]
	mov edi, NATIVE_TASK_START_SCENARIO_AT_POSITION
	mov rsi, rax
	vzeroupper
	call call_native_guarded
	add rsp, 128
	pop rbp
	ret
	.size create_explosion_at, . - create_explosion_at
.endif

// Follows up on an aimbot target with water jet knocks until it is down.
.ifndef FROM_C_finish_off_aimbot_target
	.section .text.finish_off_aimbot_target,"ax",@progbits
	.globl finish_off_aimbot_target
	.type finish_off_aimbot_target,@function
finish_off_aimbot_target:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	mov r14, qword ptr [rip + long_2ee140]
	mov rbx, rdi
	mov edi, GAME_B4F6398
	call read_game_global_pointer
	mov r15, rax
	mov eax, dword ptr [rip + aimbot_finish_wait_count]
	test eax, eax
	je .L15f748
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rip + int_2ee14c]
	cmp ecx, 10
	jb .L15f748
	dec eax
	mov dword ptr [rip + aimbot_finish_wait_count], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + int_2ee14c], eax
	mov eax, dword ptr [r14 + 156]
	cmp eax, dword ptr [rip + aimbot_target_key]
	jne .L15f741
	cmp byte ptr [r14 + 48], 3
	jne .L15f741
	mov rdi, r14
	call is_ped_safe_to_use
	test eax, eax
	je .L15f741
	test r15, r15
	je .L15f5f4
	mov eax, dword ptr [rip + aimbot_target_key]
	and eax, 131071
	cmp byte ptr [r15 + rax], 5
	jae .L15f741
.L15f5f4:
	lea rsi, [rbp - 80]
	mov rdi, r14
	call get_entity_script_handle
	lea r15, [rbp - 56]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vxorps xmm2, xmm2, xmm2
	mov rdi, r14
	mov rsi, r15
	call transform_bound_vertex
	vmovss xmm2, dword ptr [r15 + 4]
	vmovss xmm3, dword ptr [r15]
	vsubss xmm4, xmm2, dword ptr [rbx + 4]
	vsubss xmm5, xmm3, dword ptr [rbx]
	vmulss xmm0, xmm4, xmm4
	vfmadd231ss xmm0, xmm5, xmm5
	vsqrtss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rip + int_24033c]
	vucomiss xmm0, xmm1
	ja .L15f701
	lea rsi, [rbp - 80]
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_RAGDOLL
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	vmovss dword ptr [rbp - 28], xmm1
	vmovss dword ptr [rbp - 44], xmm2
	vmovss dword ptr [rbp - 40], xmm3
	vmovss dword ptr [rbp - 36], xmm4
	vmovss dword ptr [rbp - 32], xmm5
	call call_native_int
	vmovss xmm0, dword ptr [rbp - 32]
	vmovss xmm5, dword ptr [rbp - 36]
	vmovss xmm4, dword ptr [rbp - 40]
	vmovss xmm3, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rbp - 28]
	test al, 1
	jne .L15f701
	vdivss xmm0, xmm0, xmm1
	vdivss xmm1, xmm5, xmm1
	vmovss xmm2, dword ptr [rip + int_23ffdc]
	vfnmadd213ss xmm1, xmm2, xmm3
	vfnmadd213ss xmm0, xmm2, xmm4
	vmovss xmm2, dword ptr [rbp - 48]
	vxorps xmm3, xmm3, xmm3
	vaddss xmm2, xmm2, dword ptr [rip + int_23ffc8]
	call add_explosion_at_position
	mov eax, dword ptr [rip + aimbot_finish_count]
	cmp eax, 5
	ja .L15f748
	vcvttss2si edx, dword ptr [rbp - 28]
	mov esi, dword ptr [rip + aimbot_target_key]
	mov ecx, dword ptr [rip + aimbot_finish_wait_count]
	inc eax
	lea rdi, [rip + aAimbotKnockJet]
	mov dword ptr [rip + aimbot_finish_count], eax
	xor eax, eax
	call write_log_line
	jmp .L15f748
.L15f701:
	vucomiss xmm1, dword ptr [rip + int_24033c]
	mov eax, dword ptr [rip + aimbot_finish_count]
	setae cl
	cmp eax, 6
	setb dl
	and dl, cl
	cmp dl, 1
	jne .L15f741
	mov esi, dword ptr [rip + aimbot_target_key]
	mov edx, dword ptr [rip + aimbot_finish_wait_count]
	inc eax
	lea rdi, [rip + aAimbotPedXDown]
	mov dword ptr [rip + aimbot_finish_count], eax
	xor eax, eax
	call write_log_line
.L15f741:
	and dword ptr [rip + aimbot_finish_wait_count], 0
.L15f748:
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size finish_off_aimbot_target, . - finish_off_aimbot_target
.endif

// Scans nearby peds and picks the best visible one to aim at.
.ifndef FROM_C_find_aimbot_target
	.section .text.find_aimbot_target,"ax",@progbits
	.globl find_aimbot_target
	.type find_aimbot_target,@function
find_aimbot_target:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 488
	mov qword ptr [rbp - 144], rdi
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	lea rbx, [rbp - 240]
	mov edi, GAME_E0DBCB0
	mov dword ptr [rbp - 52], r8d
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 104], rdx
	mov qword ptr [rbp - 136], rsi
	vmovups ymmword ptr [rbp - 192], ymm0
	vmovaps xmmword ptr [rbp - 128], xmm1
	vmovups ymmword ptr [rbx], ymm0
	vzeroupper
	call read_game_global_pointer
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	mov rcx, rbx
	mov qword ptr [rbp - 512], rax
	xor r15d, r15d
	call call_native_guarded
	mov rdi, rbx
	call get_entity_from_handle
	mov qword ptr [rbp - 504], rax
	push 2
	pop rbx
.L15f809:
	mov r14d, ebx
	cmp r15, 512
	je .L15f839
	mov rdi, qword ptr [rip + bodyguard_handles]
	add rdi, r15
	call get_entity_from_handle
	cmp rax, 1
	mov qword ptr [rbp + 8*r14 - 512], rax
	sbb ebx, -1
	add r15, 16
	jmp .L15f809
.L15f839:
	mov edi, GAME_B570508
	call read_game_global_pointer
	movzx ecx, word ptr [GAME_B570510]
	mov edx, 300
	cmp cx, 300
	cmovb edx, ecx
	xor esi, esi
	xor r15d, r15d
	movzx ecx, dx
	lea rdx, [rax + 8]
.L15f864:
	test rax, rax
	je .L15f88d
	cmp rsi, rcx
	jae .L15f890
	test r15, r15
	jne .L15f890
	cmp dword ptr [rdx - 8], 1862763509
	jne .L15f881
	mov r15, qword ptr [rdx]
	jmp .L15f884
.L15f881:
	xor r15d, r15d
.L15f884:
	inc rsi
	add rdx, 16
	jmp .L15f864
.L15f88d:
	xor r15d, r15d
.L15f890:
	mov rdi, r15
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	mov edi, GAME_E0ECE80
	cmovne rcx, r15
	mov qword ptr [rbp - 96], rcx
	call read_game_global_pointer
	cmp dword ptr [rip + aimbot_target_limit], 0
	mov rbx, rax
	jle .L15f8d5
	mov eax, dword ptr [rip + aimbot_target_limit]
	cmp eax, 8
	jg .L15f8d5
	movsxd rax, dword ptr [rip + aimbot_target_limit]
	lea rcx, [rip + weapons_data_279af0]
	jmp .L15f8e5
.L15f8d5:
	xor eax, eax
	cmp dword ptr [rbp - 52], 0
	lea rcx, [rip + weapons_data_243bb0]
	sete al
.L15f8e5:
	vmovss xmm0, dword ptr [rcx + 4*rax]
	vmovss dword ptr [rbp - 56], xmm0
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + weapons_int_2caed0]
	vmovss dword ptr [rbp - 68], xmm0
	cmp dword ptr [rip + weapons_int_2ee214], 0
	je .L15f932
	mov rax, qword ptr [rbp - 64]
	mov rdx, qword ptr [rax]
	mov rcx, qword ptr [rax + 8]
	and qword ptr [rsp], 0
	push 2
	pop rsi
	mov edi, NATIVE_GET_PLAYER_WANTED_LEVEL
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	test eax, eax
	setg al
	mov dword ptr [rbp - 48], eax
	jmp .L15f939
.L15f932:
	mov dword ptr [rbp - 48], 0
.L15f939:
	mov dword ptr [rbp - 76], 2
	test rbx, rbx
	je .L15f9ee
	mov r13d, dword ptr [rbx + 12]
	cmp r13d, 4095
	jbe .L15f9f1
.L15f95a:
	mov rax, qword ptr [rbp - 104]
	lea rbx, [rbp - 88]
	lea r14, [rbp - 204]
	lea r12, [rbp - 160]
	xor r15d, r15d
	vmovss xmm0, dword ptr [rax]
	vmovss dword ptr [rbx], xmm0
	vmovss xmm0, dword ptr [rax + 4]
	vmovss dword ptr [rbx + 4], xmm0
	vmovss xmm0, dword ptr [rax + 8]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ff64]
	vmovss dword ptr [rbx + 8], xmm0
.L15f997:
	cmp r15, 4
	je .L15f9d6
	mov r13, qword ptr [rbp + 8*r15 - 192]
	test r13, r13
	je .L15f9d6
	mov rdi, r13
	mov rsi, r14
	call get_aim_bone_position
	mov rdi, rbx
	mov rsi, r14
	push 1
	pop rdx
	mov rcx, qword ptr [rbp - 64]
	mov r8, r12
	xor r9d, r9d
	call cast_ray
	inc r15
	test eax, eax
	jne .L15f997
	jmp .L15f9d9
.L15f9d6:
	xor r13d, r13d
.L15f9d9:
	mov rax, r13
	add rsp, 488
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L15f9ee:
	xor r13d, r13d
.L15f9f1:
	xor r12d, r12d
	mov dword ptr [rbp - 72], r13d
.L15f9f8:
	cmp r12d, r13d
	je .L15f95a
	mov edi, r12d
	call get_ped_by_pool_index
	test rax, rax
	je .L15fbbb
	cmp byte ptr [rax + 48], 3
	mov rbx, rax
	jne .L15fbbb
	vmovss xmm2, dword ptr [rip + int_2407e0]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	mov rdi, rbx
	lea rsi, [rbp - 88]
	vmovss dword ptr [rbp - 44], xmm0
	call transform_bound_vertex
	mov rax, qword ptr [rbp - 144]
	vmovss xmm5, dword ptr [rbp - 84]
	vmovss xmm0, dword ptr [rbp - 88]
	vmovss xmm6, dword ptr [rbp - 80]
	vsubss xmm4, xmm5, dword ptr [rax + 4]
	vsubss xmm2, xmm0, dword ptr [rax]
	vsubss xmm3, xmm6, dword ptr [rax + 8]
	vmulss xmm1, xmm4, xmm4
	vfmadd231ss xmm1, xmm2, xmm2
	vfmadd231ss xmm1, xmm3, xmm3
	vsqrtss xmm7, xmm1, xmm1
	vaddss xmm1, xmm7, dword ptr [rip + int_2403c8]
	vucomiss xmm7, dword ptr [rip + int_23fd88]
	ja .L15fb30
	mov rax, qword ptr [rbp - 104]
	vsubss xmm5, xmm5, dword ptr [rax + 4]
	vsubss xmm0, xmm0, dword ptr [rax]
	vsubss xmm6, xmm6, dword ptr [rax + 8]
	vmulss xmm5, xmm5, xmm5
	vfmadd231ss xmm5, xmm0, xmm0
	vfmadd231ss xmm5, xmm6, xmm6
	vsqrtss xmm0, xmm5, xmm5
	vmovss xmm5, dword ptr [rip + int_23fd10]
	vucomiss xmm5, xmm0
	ja .L15fb30
	mov rax, qword ptr [rbp - 136]
	vmulss xmm4, xmm4, dword ptr [rax + 4]
	vfmadd231ss xmm4, xmm2, dword ptr [rax]
	vfmadd231ss xmm4, xmm3, dword ptr [rax + 8]
	mov eax, dword ptr [rip + weapons_int_2caed0]
	cmp eax, 149
	jg .L15fae9
	vucomiss xmm0, dword ptr [rbp - 68]
	ja .L15fb30
.L15fae9:
	vdivss xmm1, xmm4, xmm1
	vucomiss xmm1, dword ptr [rbp - 56]
	jbe .L15fafe
	vaddss xmm0, xmm1, dword ptr [rip + int_2401d4]
	jmp .L15fb2b
.L15fafe:
	cmp dword ptr [rbp - 52], 0
	je .L15fb30
	cmp dword ptr [rip + aimbot_target_limit], 0
	jne .L15fb30
	vmovss xmm1, dword ptr [rip + int_2403cc]
	vucomiss xmm1, xmm0
	jbe .L15fb30
	vdivss xmm0, xmm0, dword ptr [rip + int_2400d4]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
.L15fb2b:
	vmovss dword ptr [rbp - 44], xmm0
.L15fb30:
	vmovss xmm0, dword ptr [rbp - 116]
	vucomiss xmm0, dword ptr [rbp - 44]
	jae .L15fbb7
	mov edi, GAME_B4F6398
	call read_game_global_pointer
	mov r13, qword ptr [rbx + 32]
	xor ecx, ecx
.L15fb4c:
	cmp r14, rcx
	je .L15fb61
	cmp rbx, qword ptr [rbp + 8*rcx - 512]
	lea rcx, [rcx + 1]
	jne .L15fb4c
	jmp .L15fbb7
.L15fb61:
	test r13, r13
	je .L15fbb7
	mov rcx, qword ptr [r13 + 96]
	movabs rdx, -292211827658082467
	cmp rcx, rdx
	je .L15fbb7
	movabs rdx, 7715711471892928598
	cmp rcx, rdx
	je .L15fbb7
	test rax, rax
	je .L15fb9f
	mov ecx, dword ptr [rbx + 156]
	and ecx, 131071
	cmp byte ptr [rax + rcx], 4
	ja .L15fbb7
.L15fb9f:
	mov rdi, rbx
	call is_ped_safe_to_use
	test eax, eax
	je .L15fbb7
	mov rdi, rbx
	call get_story_character_kind
	test eax, eax
	je .L15fbc3
.L15fbb7:
	mov r13d, dword ptr [rbp - 72]
.L15fbbb:
	inc r12d
	jmp .L15f9f8
.L15fbc3:
	cmp dword ptr [rip + weapons_int_2caed4], 0
	jne .L15fbd9
	cmp dword ptr [r13 + 612], 4138141302
	jne .L15fbb7
.L15fbd9:
	mov edi, GAME_CODE_411560
	mov rsi, rbx
	call get_valid_model_data
	mov edi, GAME_82DE50
	mov rsi, rbx
	mov r13, rax
	call get_valid_model_data
	cmp dword ptr [rip + weapons_int_2caed8], 0
	sete cl
	test r13, r13
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L15fc14
	test byte ptr [r13 + 16], 32
	jne .L15fbb7
.L15fc14:
	test rax, rax
	je .L15fc28
	mov r13, qword ptr [rax + 80]
	test r13, r13
	jne .L15fc2b
	mov r13, qword ptr [rax + 64]
	jmp .L15fc2b
.L15fc28:
	xor r13d, r13d
.L15fc2b:
	mov rdi, r13
	call is_valid_pointer
	cmp qword ptr [rbp - 96], 0
	je .L15fc75
	test eax, eax
	je .L15fc75
	movzx ecx, word ptr [r15 + 326]
	xor eax, eax
	cmp rcx, 299
	ja .L15fc57
	movzx eax, byte ptr [r13 + rcx + 20]
.L15fc57:
	movzx ecx, word ptr [r13 + 326]
	cmp cx, 299
	ja .L15fc8a
	mov cl, byte ptr [r15 + rcx + 20]
	dec cl
	cmp cl, 2
	setb cl
	jmp .L15fc8c
.L15fc75:
	mov rdi, rbx
	call is_entity_type_state_three
	push 1
	pop rcx
	test eax, eax
	jne .L15fbb7
	jmp .L15fcf6
.L15fc8a:
	xor ecx, ecx
.L15fc8c:
	cmp r13, qword ptr [rbp - 96]
	je .L15fbb7
	lea edx, [rax - 1]
	cmp edx, 2
	jb .L15fbb7
	test cl, cl
	jne .L15fbb7
	mov ecx, dword ptr [r13 + 16]
	cmp ecx, 2761840924
	sete dl
	cmp ecx, 2910555155
	sete r13b
	or r13b, dl
	cmp dword ptr [rip + weapons_int_2caedc], 0
	jne .L15fcd6
	test r13b, r13b
	jne .L15fbb7
.L15fcd6:
	push 2
	pop rcx
	cmp eax, 3
	ja .L15fcf6
	mov rdi, rbx
	call is_entity_type_state_three
	test eax, eax
	jne .L15fbb7
	movzx eax, r13b
	lea ecx, [rax + rax + 1]
.L15fcf6:
	mov edx, dword ptr [rip + weapons_int_2ee214]
	cmp ecx, 3
	sete al
	cmp ecx, 2
	je .L15fd55
	test edx, edx
	je .L15fd55
	and al, byte ptr [rbp - 48]
	jne .L15fd55
	mov rdi, rbx
	lea rsi, [rbp - 160]
	lea rdx, [rbp - 76]
	call get_entity_handle_limited
	test eax, eax
	je .L15fbb7
	mov rax, qword ptr [rbp - 64]
	mov edi, NATIVE_IS_PED_IN_COMBAT
	lea rsi, [rbp - 160]
	mov rcx, qword ptr [rax]
	mov r8, qword ptr [rax + 8]
	push 4
	pop rdx
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L15fbb7
.L15fd55:
	push 3
	pop rax
	mov rcx, rax
.L15fd5b:
	sub rcx, 1
	jb .L15fd8d
	vmovss xmm0, dword ptr [rbp + 4*rcx - 128]
	vmovss xmm1, dword ptr [rbp - 44]
	vucomiss xmm1, xmm0
	jbe .L15fd8d
	mov rdx, qword ptr [rbp + 8*rcx - 192]
	vmovss dword ptr [rbp + 4*rax - 128], xmm0
	mov qword ptr [rbp + 8*rax - 192], rdx
	mov rax, rcx
	jmp .L15fd5b
.L15fd8d:
	vmovss xmm0, dword ptr [rbp - 44]
	mov qword ptr [rbp + 8*rax - 192], rbx
	vmovss dword ptr [rbp + 4*rax - 128], xmm0
	jmp .L15fbb7
	.size find_aimbot_target, . - find_aimbot_target
.endif

// Computes the world position of the ped bone to aim at.
.ifndef FROM_C_get_aim_bone_position
	.section .text.get_aim_bone_position,"ax",@progbits
	.globl get_aim_bone_position
	.type get_aim_bone_position,@function
get_aim_bone_position:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	xor eax, eax
	cmp dword ptr [rip + weapons_int_2ee218], 0
	lea rcx, [rip + weapons_data_243948]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	mov rbx, rsi
	mov r14, rdi
	sete al
	vmovss xmm2, dword ptr [rcx + 4*rax]
	call transform_bound_vertex
	cmp dword ptr [rip + weapons_int_2ee218], 0
	jne .L15fe0f
	test byte ptr [r14 + 176], 16
	je .L15fe0f
	mov rax, qword ptr [r14]
	mov rdi, r14
	call qword ptr [rax + 176]
	test rax, rax
	je .L15fe0f
	mov r15, qword ptr [rax]
	mov rdi, qword ptr [rax + 24]
	mov r12d, dword ptr [rax + 472]
	jmp .L15fe17
.L15fe0f:
	xor edi, edi
	xor r15d, r15d
	xor r12d, r12d
.L15fe17:
	test r15, r15
	setne al
	test rdi, rdi
	setne cl
	and cl, al
	lea eax, [r12 - 1]
	cmp eax, 4095
	setb al
	and al, cl
	cmp al, 1
	jne .L15fe9e
	call get_drawable_bounds_cache
	test rax, rax
	je .L15fe9e
	movsx rdx, word ptr [rax + 20]
	test rdx, rdx
	js .L15fe9e
	mov ecx, r12d
	movzx eax, word ptr [rax + 2*rdx + 22]
	imul rsi, rcx, 96
	add rsi, r15
	movsx eax, word ptr [rsi + 2*rax + 48]
	test eax, eax
	js .L15fe9e
	cmp r12d, eax
	jbe .L15fe9e
	mov eax, eax
	imul rcx, rcx, 48
	mov rdi, r14
	mov rsi, rbx
	imul rax, rax, 48
	add r15, rcx
	vmovss xmm0, dword ptr [rax + r15 + 64]
	vmovss xmm1, dword ptr [rax + r15 + 68]
	vmovss xmm2, dword ptr [rax + r15 + 72]
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp transform_bound_vertex
.L15fe9e:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_aim_bone_position, . - get_aim_bone_position
.endif

// Records an item's original value in a list of up to 20 before it is changed.
.ifndef FROM_C_remember_item_original_value
	.section .text.remember_item_original_value,"ax",@progbits
	.globl remember_item_original_value
	.type remember_item_original_value,@function
remember_item_original_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15d, dword ptr [rip + saved_item_original_count]
	mov ebx, esi
	mov r14d, edi
	lea rdx, [rip + saved_item_original_values]
	xor ecx, ecx
	mov eax, r15d
	sar eax, 31
	andn eax, eax, r15d
.L15fefc:
	cmp rax, rcx
	je .L15ff11
	cmp dword ptr [rdx], r14d
	je .L15ff0f
	inc rcx
	add rdx, 8
	jmp .L15fefc
.L15ff0f:
	mov eax, ecx
.L15ff11:
	cmp eax, r15d
	sete cl
	cmp eax, 20
	setb al
	and al, cl
	cmp al, 1
	jne .L15ff55
	mov edi, r14d
	call find_item_info_by_hash
	test rax, rax
	je .L15ff55
	lea rcx, [rip + saved_item_original_values]
	mov dword ptr [rcx + 8*r15], r14d
	movzx eax, word ptr [rax + 48]
	mov word ptr [rcx + 8*r15 + 4], ax
	mov word ptr [rcx + 8*r15 + 6], bx
	lea ecx, [r15 + 1]
	mov dword ptr [rip + saved_item_original_count], ecx
.L15ff55:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size remember_item_original_value, . - remember_item_original_value
.endif

// Creates an explosion at the given coordinates.
.ifndef FROM_C_add_explosion_at_position
	.section .text.add_explosion_at_position,"ax",@progbits
	.globl add_explosion_at_position
	.type add_explosion_at_position,@function
add_explosion_at_position:
	push rbp
	mov rbp, rsp
	sub rsp, 96
	lea rsi, [rbp - 96]
	vmovd eax, xmm3
	vmovss dword ptr [rsi], xmm0
	vmovss xmm0, dword ptr [rip + int_240808]
	vmovss dword ptr [rsi + 4], xmm1
	vmovss dword ptr [rsi + 8], xmm2
	and dword ptr [rsi + 12], 0
	vmovups ymmword ptr [rsi + 16], ymm0
	mov qword ptr [rsi + 48], 1
	mov qword ptr [rsi + 56], rax
	push 8
	pop rdx
	lea rcx, [rbp - 32]
	mov edi, NATIVE_ADD_EXPLOSION_WITH_USER_VFX
	vzeroupper
	call call_native_guarded
	add rsp, 96
	pop rbp
	ret
	.size add_explosion_at_position, . - add_explosion_at_position
.endif

// Unsure: walks a pool and applies force to entities near a point.
.ifndef FROM_C_push_nearby_entities
	.section .text.push_nearby_entities,"ax",@progbits
	.globl push_nearby_entities
	.type push_nearby_entities,@function
push_nearby_entities:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 264
	movabs rax, 5651572403255274280
	mov qword ptr [rbp - 112], rdi
	mov r14, rcx
	mov dword ptr [rbp - 144], r8d
	mov dword ptr [rbp - 84], edx
	vmovss dword ptr [rbp - 92], xmm2
	vmovss dword ptr [rbp - 88], xmm1
	mov qword ptr [rbp - 120], rsi
	vmovss dword ptr [rbp - 68], xmm0
	mov qword ptr [rbp - 128], rax
	mov rdi, qword ptr [rcx]
	test rdi, rdi
	je .L161b3d
	lea rsi, [rbp - 128]
	call get_entity_coords_2d
.L161b3d:
	mov edi, GAME_DC27180
	call read_game_global_pointer
	mov rbx, rax
	mov qword ptr [rbp - 104], r14
	test rax, rax
	je .L161b6e
	mov rcx, qword ptr [rbx + 32]
	test rcx, rcx
	je .L161b6e
	mov eax, dword ptr [rbx + 12]
	mov r14d, 700
	cmp eax, r14d
	cmovb r14d, eax
	jmp .L161b73
.L161b6e:
	xor ecx, ecx
	xor r14d, r14d
.L161b73:
	vmovss xmm0, dword ptr [rbp - 68]
	vmulss xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 68], xmm0
	push 6
	pop r12
	xor r15d, r15d
	mov qword ptr [rbp - 56], rcx
.L161b8c:
	cmp r15, r14
	jae .L161cdd
	test r12d, r12d
	je .L161cdd
	mov eax, dword ptr [rcx + 4*r15]
	not eax
	test eax, 131071
	jne .L161cd5
	mov r13d, dword ptr [rbx + 8]
	imul r13, r15
	add r13, qword ptr [rbx]
	cmp byte ptr [r13 + 48], 2
	jne .L161cd5
	mov rax, qword ptr [rbp - 104]
	cmp r13, qword ptr [rax + 8]
	je .L161cd5
	mov rdi, r13
	lea rsi, [rbp - 80]
	call get_entity_coords_2d
	mov rax, qword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rbp - 76]
	vmovss xmm0, dword ptr [rbp - 80]
	vsubss xmm2, xmm1, dword ptr [rax + 4]
	vsubss xmm3, xmm0, dword ptr [rax]
	vmovss xmm0, dword ptr [r13 + 120]
	vmovss xmm1, dword ptr [rbp - 68]
	vsubss xmm0, xmm0, dword ptr [rax + 8]
	vmulss xmm4, xmm2, xmm2
	vfmadd231ss xmm4, xmm3, xmm3
	vfmadd213ss xmm0, xmm0, xmm4
	vucomiss xmm1, xmm0
	jb .L161cd1
	mov rdi, r13
	vmovss dword ptr [rbp - 44], xmm4
	vmovss dword ptr [rbp - 60], xmm3
	vmovss dword ptr [rbp - 64], xmm2
	call is_entity_vehicle
	test eax, eax
	je .L161cd1
	mov rdi, r13
	call is_known_vehicle_model
	test eax, eax
	jne .L161cd1
	mov edi, dword ptr [r13 + 156]
	mov eax, GAME_CODE_417710
	call rax
	test rax, rax
	je .L161c69
	cmp byte ptr [rax + 332], 0
	jne .L161cd1
.L161c69:
	vsqrtss xmm0, xmm15, dword ptr [rbp - 44]
	mov rdi, r13
	lea r13, [rbp - 176]
	mov rsi, r13
	vaddss xmm0, xmm0, dword ptr [rip + int_2403c8]
	vmovss dword ptr [rbp - 44], xmm0
	call get_entity_script_handle
	vmovss xmm0, dword ptr [rbp - 60]
	vmovss xmm3, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rbp - 64]
	vmovss xmm2, dword ptr [rbp - 88]
	mov rax, qword ptr [rbp - 120]
	mov rdi, r13
	vdivss xmm0, xmm0, xmm3
	vdivss xmm1, xmm1, xmm3
	vmulss xmm0, xmm2, xmm0
	vmulss xmm1, xmm2, xmm1
	vaddss xmm0, xmm0, dword ptr [rax]
	vaddss xmm1, xmm1, dword ptr [rax + 4]
	vmovss xmm2, dword ptr [rbp - 92]
	push 1
	pop rsi
	call set_entity_velocity
	dec r12d
.L161cd1:
	mov rcx, qword ptr [rbp - 56]
.L161cd5:
	inc r15
	jmp .L161b8c
.L161cdd:
	mov edi, GAME_B4F6398
	call read_game_global_pointer
	vmovss xmm0, dword ptr [rbp - 92]
	vmovss xmm2, dword ptr [rbp - 128]
	vmovss xmm1, dword ptr [rbp - 124]
	mov qword ptr [rbp - 152], rax
	vmulss xmm0, xmm0, dword ptr [rip + int_240778]
	vmovss dword ptr [rbp - 136], xmm2
	vmovss dword ptr [rbp - 132], xmm1
	vmovss dword ptr [rbp - 140], xmm0
	push 6
	pop r14
	mov r12, qword ptr [rbp - 104]
	xor r13d, r13d
	lea rbx, [rbp - 304]
.L161d2f:
	cmp r13d, 599
	ja .L161fb5
	test r14d, r14d
	je .L161fb5
	mov edi, r13d
	call get_ped_by_pool_index
	test rax, rax
	je .L161f32
	mov r15, rax
	cmp rax, qword ptr [r12]
	je .L161f32
	cmp r15, qword ptr [r12 + 16]
	je .L161f32
	cmp byte ptr [r15 + 48], 3
	jne .L161f32
	mov rdi, r15
	lea rsi, [rbp - 80]
	call get_entity_coords_2d
	vmovsd xmm2, qword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 112]
	vmovss xmm0, dword ptr [r15 + 120]
	vmovss xmm1, dword ptr [rbp - 68]
	vsubss xmm4, xmm2, dword ptr [rax]
	vsubss xmm0, xmm0, dword ptr [rax + 8]
	vmovshdup xmm5, xmm2
	vsubss xmm3, xmm5, dword ptr [rax + 4]
	vmulss xmm6, xmm3, xmm3
	vfmadd231ss xmm6, xmm4, xmm4
	vfmadd213ss xmm0, xmm0, xmm6
	vucomiss xmm1, xmm0
	jb .L161f32
	mov rdi, r15
	vmovss dword ptr [rbp - 44], xmm6
	vmovaps xmmword ptr [rbp - 256], xmm5
	vmovss dword ptr [rbp - 60], xmm4
	vmovss dword ptr [rbp - 64], xmm3
	vmovaps xmmword ptr [rbp - 272], xmm2
	call is_ped_safe_to_use
	test eax, eax
	je .L161f32
	mov rdi, r15
	lea rsi, [rbp - 176]
	mov dword ptr [rbp - 56], r14d
	call get_entity_script_handle
	vmovaps xmm0, xmmword ptr [rbp - 176]
	mov r14, rbx
	mov edi, NATIVE_GET_VEHICLE_PED_IS_USING
	mov rsi, rbx
	vmovaps xmmword ptr [rbp - 304], xmm0
	and qword ptr [rbp - 288], 0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 240], xmm0
	push 3
	pop rdx
	lea rcx, [rbp - 240]
	call call_native_guarded
	mov rax, qword ptr [rbp - 232]
	or rax, qword ptr [rbp - 240]
	je .L161e5c
.L161e53:
	mov r14d, dword ptr [rbp - 56]
	jmp .L161f32
.L161e5c:
	mov eax, dword ptr [r15 + 156]
	mov edi, NATIVE_IS_PED_RAGDOLL
	mov rsi, r14
	mov qword ptr [rbp - 184], rax
	push 2
	pop rdx
	lea rcx, [rbp - 240]
	call call_native_guarded
	test byte ptr [rbp - 240], 1
	jne .L161eb9
	cmp qword ptr [rbp - 152], 0
	je .L161f3a
	mov rcx, qword ptr [rbp - 184]
	mov rax, qword ptr [rbp - 152]
	and ecx, 131071
	mov al, byte ptr [rax + rcx]
	add al, -5
	cmp al, 1
	ja .L161f3a
.L161eb9:
	vsqrtss xmm0, xmm15, dword ptr [rbp - 44]
	lea r14, [rbp - 176]
	mov rdi, r15
	mov rsi, r14
	vaddss xmm0, xmm0, dword ptr [rip + int_2403c8]
	vmovss dword ptr [rbp - 44], xmm0
	call get_entity_script_handle
	vmovss xmm0, dword ptr [rbp - 60]
	vmovss xmm4, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rbp - 64]
	vmovss xmm2, dword ptr [rbp - 88]
	mov rax, qword ptr [rbp - 120]
	vmovss xmm3, dword ptr [rip + int_24091c]
	mov rdi, r14
	xor esi, esi
	vdivss xmm0, xmm0, xmm4
	vdivss xmm1, xmm1, xmm4
	vmulss xmm0, xmm2, xmm0
	vmulss xmm1, xmm2, xmm1
	vfmadd213ss xmm0, xmm3, dword ptr [rax]
	vfmadd213ss xmm1, xmm3, dword ptr [rax + 4]
	vmovss xmm2, dword ptr [rbp - 140]
	call set_entity_velocity
	mov eax, dword ptr [rbp - 56]
	dec eax
	mov r14d, eax
.L161f32:
	inc r13d
	jmp .L161d2f
.L161f3a:
	cmp dword ptr [rbp - 84], 0
	je .L161fa9
	vmovaps xmm1, xmmword ptr [rbp - 256]
	vmovaps xmm2, xmmword ptr [rbp - 272]
	vsubss xmm1, xmm1, dword ptr [rbp - 132]
	vsubss xmm0, xmm2, dword ptr [rbp - 136]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rip + int_240040]
	jbe .L161e53
	vmovlps qword ptr [rbp - 200], xmm2
	mov rsi, qword ptr [rbp - 112]
	lea rdi, [rbp - 200]
	vmovss xmm0, dword ptr [r15 + 120]
	vmovss dword ptr [rbp - 192], xmm0
	call add_explosion_toward_target
	mov r14d, dword ptr [rbp - 56]
	dec dword ptr [rbp - 84]
	dec r14d
	jmp .L161f32
.L161fa9:
	mov dword ptr [rbp - 84], 0
	jmp .L161e53
.L161fb5:
	mov edi, GAME_EB99520
	call read_game_global_pointer
	test rax, rax
	je .L162141
	mov rsi, qword ptr [rax + 32]
	mov rbx, rax
	test rsi, rsi
	je .L162141
	mov r15d, dword ptr [rbx + 12]
	xor edx, edx
	xor r14d, r14d
	mov eax, r15d
	div dword ptr [rbp - 144]
	test r15d, r15d
	je .L162141
	mov edi, eax
	inc edi
	push 10
	pop r12
	mov qword ptr [rbp - 104], rsi
	mov dword ptr [rbp - 56], edi
.L162002:
	cmp dword ptr [rbx + 8], 272
	jne .L162141
	cmp r14d, edi
	jae .L162141
	test r12d, r12d
	je .L162141
	mov eax, dword ptr [rip + weapons_int_2ee750]
	xor edx, edx
	lea ecx, [rax + 1]
	mov dword ptr [rip + weapons_int_2ee750], ecx
	div r15d
	mov eax, dword ptr [rsi + 4*rdx]
	not eax
	test eax, 131071
	jne .L162139
	imul r13, rdx, 272
	add r13, qword ptr [rbx]
	cmp byte ptr [r13 + 48], 4
	jne .L162139
	mov rdi, r13
	lea rsi, [rbp - 80]
	call get_entity_coords_2d
	mov rax, qword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rbp - 76]
	vmovss xmm0, dword ptr [rbp - 80]
	vsubss xmm2, xmm1, dword ptr [rax + 4]
	vsubss xmm3, xmm0, dword ptr [rax]
	vmovss xmm0, dword ptr [r13 + 120]
	vmovss xmm1, dword ptr [rbp - 68]
	vsubss xmm0, xmm0, dword ptr [rax + 8]
	vmulss xmm4, xmm2, xmm2
	vfmadd231ss xmm4, xmm3, xmm3
	vfmadd213ss xmm0, xmm0, xmm4
	vucomiss xmm1, xmm0
	jb .L162132
	mov rdi, r13
	vmovss dword ptr [rbp - 44], xmm4
	vmovss dword ptr [rbp - 60], xmm3
	vmovss dword ptr [rbp - 64], xmm2
	call can_control_entity
	test eax, eax
	je .L162132
	vsqrtss xmm0, xmm15, dword ptr [rbp - 44]
	mov rdi, r13
	lea r13, [rbp - 176]
	mov rsi, r13
	vaddss xmm0, xmm0, dword ptr [rip + int_2403c8]
	vmovss dword ptr [rbp - 44], xmm0
	call get_entity_script_handle
	vmovss xmm0, dword ptr [rbp - 60]
	vmovss xmm4, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rbp - 64]
	vmovss xmm2, dword ptr [rbp - 88]
	mov rax, qword ptr [rbp - 120]
	vmovss xmm3, dword ptr [rip + int_24099c]
	mov rdi, r13
	vdivss xmm0, xmm0, xmm4
	vdivss xmm1, xmm1, xmm4
	vmulss xmm0, xmm2, xmm0
	vmulss xmm1, xmm2, xmm1
	vfmadd213ss xmm0, xmm3, dword ptr [rax]
	vfmadd213ss xmm1, xmm3, dword ptr [rax + 4]
	vmovss xmm2, dword ptr [rbp - 92]
	push 1
	pop rsi
	call set_entity_velocity
	dec r12d
.L162132:
	mov rsi, qword ptr [rbp - 104]
	mov edi, dword ptr [rbp - 56]
.L162139:
	inc r14d
	jmp .L162002
.L162141:
	add rsp, 264
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size push_nearby_entities, . - push_nearby_entities
.endif

// Creates an explosion just short of an entity on the line from a point.
.ifndef FROM_C_add_explosion_toward_target
	.section .text.add_explosion_toward_target,"ax",@progbits
	.globl add_explosion_toward_target
	.type add_explosion_toward_target,@function
add_explosion_toward_target:
	push rbp
	mov rbp, rsp
	sub rsp, 96
	vmovsd xmm2, qword ptr [rsi]
	vmovsd xmm1, qword ptr [rdi]
	vmovss xmm0, dword ptr [rdi + 8]
	lea rsi, [rbp - 96]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vsubps xmm2, xmm1, xmm2
	vmulps xmm3, xmm2, xmm2
	vmovshdup xmm3, xmm3
	vfmadd231ss xmm3, xmm2, xmm2
	vsqrtss xmm3, xmm3, xmm3
	vaddss xmm3, xmm3, dword ptr [rip + int_2403c8]
	vbroadcastss xmm3, xmm3
	vdivps xmm2, xmm2, xmm3
	vbroadcastss xmm3, dword ptr [rip + int_23ffdc]
	vfmadd213ps xmm3, xmm2, xmm1
	vmovlps qword ptr [rsi], xmm3
	vmovss dword ptr [rsi + 8], xmm0
	vmovss xmm0, dword ptr [rip + int_240808]
	and dword ptr [rsi + 12], 0
	vmovups ymmword ptr [rsi + 16], ymm0
	mov qword ptr [rsi + 48], 1
	and qword ptr [rsi + 56], 0
	push 8
	pop rdx
	lea rcx, [rbp - 32]
	mov edi, NATIVE_ADD_EXPLOSION_WITH_USER_VFX
	vzeroupper
	call call_native_guarded
	add rsp, 96
	pop rbp
	ret
	.size add_explosion_toward_target, . - add_explosion_toward_target
.endif

// Unsure: finds the next weapon in the player's inventory and optionally equips it.
.ifndef FROM_C_cycle_to_next_weapon
	.section .text.cycle_to_next_weapon,"ax",@progbits
	.globl cycle_to_next_weapon
	.type cycle_to_next_weapon,@function
cycle_to_next_weapon:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov dword ptr [rbp - 64], edx
	mov dword ptr [rbp - 56], esi
	mov r14, rdi
	call get_player_inventory
	mov rbx, rax
	test rax, rax
	je .L1697ed
	mov r13, qword ptr [rbx + 952]
	mov eax, dword ptr [rbx + 8]
	mov dword ptr [rbp - 52], eax
	jmp .L1697f7
.L1697ed:
	xor r13d, r13d
	mov dword ptr [rbp - 52], 0
.L1697f7:
	mov rdi, r14
	mov qword ptr [rbp - 72], r14
	call get_vehicle_ped_is_in
	mov dword ptr [rbp - 60], eax
	mov qword ptr [rbp - 48], 0
	test rbx, rbx
	je .L169828
	mov eax, dword ptr [rbx + 948]
	mov r15d, 1024
	cmp eax, r15d
	cmovb r15d, eax
	jmp .L16982b
.L169828:
	xor r15d, r15d
.L16982b:
	xor r12d, r12d
	xor ebx, ebx
.L169830:
	cmp dword ptr [rbp - 56], 0
	je .L1698d5
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L1698d9
	cmp r12, r15
	jae .L1698d9
	mov r14, qword ptr [r13 + 8*r12]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L1698a8
	cmp qword ptr [r14 + 72], GAME_A7685F0
	jne .L1698a8
	mov eax, dword ptr [rbp - 52]
	cmp dword ptr [r14 + 88], eax
	jne .L1698a8
	mov rdi, r14
	call get_item_hash
	mov edi, eax
	call find_weapon_index
	test eax, eax
	js .L1698a8
	mov edi, eax
	call classify_weapon_index
	cmp eax, dword ptr [rbp - 56]
	jne .L1698a8
	cmp dword ptr [r14 + 92], 0
	je .L1698b6
	mov rax, qword ptr [rbp - 48]
	or eax, 2
	mov qword ptr [rbp - 48], rax
.L1698a8:
	mov r14, rbx
.L1698ab:
	inc r12
	mov rbx, r14
	jmp .L169830
.L1698b6:
	mov rax, qword ptr [rbp - 48]
	or eax, 1
	mov qword ptr [rbp - 48], rax
	test rbx, rbx
	je .L1698ab
	mov rdi, rbx
	call get_item_hash
	cmp eax, dword ptr [rbp - 60]
	jne .L1698a8
	jmp .L1698ab
.L1698d5:
	xor eax, eax
	jmp .L169908
.L1698d9:
	test rbx, rbx
	je .L169904
	mov rdi, rbx
	call get_item_hash
	cmp dword ptr [rbp - 64], 0
	mov dword ptr [rip + int_2f17a0], eax
	je .L1698fe
	mov rdi, qword ptr [rbp - 72]
	mov rsi, rbx
	call query_item_by_guid
.L1698fe:
	mov rax, qword ptr [rbp - 48]
	jmp .L16990f
.L169904:
	mov rax, qword ptr [rbp - 48]
.L169908:
	and dword ptr [rip + int_2f17a0], 0
.L16990f:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size cycle_to_next_weapon, . - cycle_to_next_weapon
.endif

// Returns the amount for a table item, or 5 for a special range.
.ifndef FROM_C_get_table_item_ammo_room
	.section .text.get_table_item_ammo_room,"ax",@progbits
	.globl get_table_item_ammo_room
	.type get_table_item_ammo_room,@function
get_table_item_ammo_room:
	movsxd rax, edi
	lea rcx, [rax - 59]
	cmp rcx, -5
	ja .L169943
	imul rax, rax, 28
	lea rcx, [rip + data_26f930]
	mov esi, 250
	mov edi, dword ptr [rax + rcx]
	jmp get_ammo_to_add
.L169943:
	push 5
	pop rax
	ret
	.size get_table_item_ammo_room, . - get_table_item_ammo_room
.endif

// Returns how much ammo can be added, limited by the maximum.
.ifndef FROM_C_get_ammo_to_add
	.section .text.get_ammo_to_add,"ax",@progbits
	.globl get_ammo_to_add
	.type get_ammo_to_add,@function
get_ammo_to_add:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov eax, GAME_CODE_1ED7BE0
	mov ebx, esi
	call rax
	mov rdi, rax
	mov r15, rax
	call is_valid_pointer
	xor r14d, r14d
	test eax, eax
	je .L169a0a
	mov r15, qword ptr [r15 + 40]
	jmp .L169a0d
.L169a0a:
	xor r15d, r15d
.L169a0d:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L169ad8
	cmp word ptr [r15 + 272], 0
	je .L169ad8
	mov r15, qword ptr [r15 + 264]
	mov rdi, r15
	call is_valid_pointer
	xor r14d, r14d
	test eax, eax
	je .L169a57
	mov r15, qword ptr [r15]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L169a57
	mov r15, qword ptr [r15 + 40]
	jmp .L169a5a
.L169a57:
	xor r15d, r15d
.L169a5a:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L169ad8
	mov r15d, dword ptr [r15 + 28]
	test r15d, r15d
	je .L169ad8
	call get_player_inventory
	test rax, rax
	je .L169ad8
	mov r13, qword ptr [rax + 408]
	mov r12, rax
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L169ad8
	mov eax, GAME_CODE_42B0080
	mov rdi, r13
	mov esi, r15d
	xor edx, edx
	call rax
	cmp rax, -1
	je .L169acb
	add r12, 400
	mov r13, rax
	mov eax, GAME_CODE_834A90
	mov esi, r15d
	mov rdi, r12
	call rax
	cdqe
	mov ebx, ebx
	sub r13, rax
	cmp r13, rbx
	cmovl rbx, r13
	jmp .L169ace
.L169acb:
	mov r13d, ebx
.L169ace:
	xor r14d, r14d
	test r13, r13
	cmovg r14d, ebx
.L169ad8:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_ammo_to_add, . - get_ammo_to_add
.endif

// Checks an entity is not excluded and is a usable kind.
.ifndef FROM_C_is_entity_valid_gun_target
	.section .text.is_entity_valid_gun_target,"ax",@progbits
	.globl is_entity_valid_gun_target
	.type is_entity_valid_gun_target,@function
is_entity_valid_gun_target:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	sete al
	cmp rdi, rdx
	sete dl
	or dl, al
	cmp rdi, rcx
	sete al
	cmp rdi, r8
	sete cl
	or cl, al
	xor eax, eax
	or cl, dl
	jne .L169b35
	movzx ecx, byte ptr [rdi + 48]
	cmp ecx, 4
	je .L169b37
	cmp ecx, 3
	je .L169b2a
	cmp ecx, 2
	jne .L169b35
	call is_known_vehicle_model
	jmp .L169b32
.L169b2a:
	mov rdi, rsi
	call is_entity_in_vehicle
.L169b32:
	xor eax, 1
.L169b35:
	pop rbp
	ret
.L169b37:
	pop rbp
	jmp can_control_entity
	.size is_entity_valid_gun_target, . - is_entity_valid_gun_target
.endif

// Checks an entity matches the chosen target type.
.ifndef FROM_C_matches_target_filter
	.section .text.matches_target_filter,"ax",@progbits
	.globl matches_target_filter
	.type matches_target_filter,@function
matches_target_filter:
	test edx, edx
	je .L169b71
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movzx ecx, byte ptr [rdi + 48]
	mov ebx, edx
	cmp edx, 4
	je .L169b57
	cmp ebx, 1
	jne .L169b75
.L169b57:
	xor eax, eax
	cmp ebx, 1
	setne al
	lea edx, [rax + rax + 2]
	xor eax, eax
	cmp edx, ecx
	sete al
.L169b6a:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L169b71:
	push 1
	pop rax
	ret
.L169b75:
	xor eax, eax
	cmp ecx, 3
	jne .L169b6a
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_HUMAN
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rcx, rax
	xor eax, eax
	and ecx, 1
	cmp ebx, 2
	setne al
	xor eax, ecx
	jmp .L169b6a
	.size matches_target_filter, . - matches_target_filter
.endif

// Unfreezes an entity once and moves it step by step toward a point.
.ifndef FROM_C_drag_entity_toward_point
	.section .text.drag_entity_toward_point,"ax",@progbits
	.globl drag_entity_toward_point
	.type drag_entity_toward_point,@function
drag_entity_toward_point:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	cmp byte ptr [rcx], 0
	vmovaps xmm9, xmm0
	mov r15, rdx
	mov r14, rsi
	mov rbx, rdi
	jne .L169e39
	vmovups xmm0, xmmword ptr [rbx]
	lea r13, [rbp - 112]
	lea rsi, [rbp - 144]
	mov r12, rcx
	vmovaps xmmword ptr [r13], xmm0
	and qword ptr [r13 + 16], 0
	vmovups ymmword ptr [rsi], ymm0
	push 4
	pop rdx
	lea rcx, [rbp - 80]
	mov edi, NATIVE_CLEAR_PED_TASKS_IMMEDIATELY
	vmovss dword ptr [rbp - 44], xmm9
	vzeroupper
	call call_native_guarded
	push 3
	pop rdx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, r13
	lea rcx, [rbp - 80]
	call call_native_guarded
	vmovss xmm9, dword ptr [rbp - 44]
	mov byte ptr [r12], 1
.L169e39:
	vmovss xmm3, dword ptr [r14 + 4]
	vmovss xmm1, dword ptr [r15 + 4]
	vmovss xmm4, dword ptr [r14]
	vmovss xmm0, dword ptr [r15]
	vmovss xmm2, dword ptr [r15 + 8]
	vmovss xmm5, dword ptr [r14 + 8]
	vmovss xmm8, dword ptr [rip + int_2407dc]
	vsubss xmm1, xmm1, xmm3
	vsubss xmm0, xmm0, xmm4
	vsubss xmm2, xmm2, xmm5
	vmulss xmm6, xmm1, xmm1
	vfmadd231ss xmm6, xmm0, xmm0
	vfmadd231ss xmm6, xmm2, xmm2
	vsqrtss xmm6, xmm6, xmm6
	vaddss xmm7, xmm6, dword ptr [rip + int_2403c8]
	vxorps xmm6, xmm6, xmm6
	vucomiss xmm8, xmm7
	ja .L169ea3
	vaddss xmm6, xmm7, dword ptr [rip + int_24055c]
	vminss xmm6, xmm9, xmm6
	vdivss xmm6, xmm6, xmm7
.L169ea3:
	vfmadd213ss xmm1, xmm6, xmm3
	vmovss xmm3, dword ptr [rip + int_2408bc]
	vfmadd213ss xmm0, xmm6, xmm4
	vfmadd213ss xmm2, xmm6, xmm5
	mov rdi, rbx
	call set_entity_position
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size drag_entity_toward_point, . - drag_entity_toward_point
.endif

// Checks the held weapon is flagged in the item table.
.ifndef FROM_C_is_current_weapon_supported
	.section .text.is_current_weapon_supported,"ax",@progbits
	.globl is_current_weapon_supported
	.type is_current_weapon_supported,@function
is_current_weapon_supported:
	push rbp
	mov rbp, rsp
	call get_vehicle_ped_is_in
	push 1
	pop rcx
	test eax, eax
	je .L169ef2
	cmp eax, 1435859023
	je .L169ef2
	xor ecx, ecx
	cmp eax, 2725352035
	sete cl
.L169ef2:
	lea rdx, [rip + data_26f930]
	xor esi, esi
.L169efb:
	cmp rsi, 110
	ja .L169f1b
	test ecx, ecx
	jne .L169f1b
	xor ecx, ecx
	cmp dword ptr [rdx], eax
	jne .L169f12
	movzx ecx, byte ptr [rdx + 25]
	and ecx, 1
.L169f12:
	inc rsi
	add rdx, 28
	jmp .L169efb
.L169f1b:
	mov eax, ecx
	pop rbp
	ret
	.size is_current_weapon_supported, . - is_current_weapon_supported
.endif

// Saves and protects the player, then creates an owned explosion.
.ifndef FROM_C_explode_with_player_protected
	.section .text.explode_with_player_protected,"ax",@progbits
	.globl explode_with_player_protected
	.type explode_with_player_protected,@function
explode_with_player_protected:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 112
	mov r14, rdi
	mov edi, GAME_E0DBCB0
	mov rbx, rsi
	call read_game_global_pointer
	cmp dword ptr [rip + is_blast_protection_requested], 0
	mov r15, rax
	sete al
	test r15, r15
	setne cl
	and cl, al
	cmp cl, 1
	jne .L169fe9
	mov rax, qword ptr [r14]
	mov qword ptr [rip + protected_blast_position], rax
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [rip + weapons_data_2f1848], rax
	mov dword ptr [rip + is_blast_protection_requested], 1
	xor eax, eax
	cmp dword ptr [rip + int_2ee6c8], 0
	jne .L169f92
	xor eax, eax
	cmp dword ptr [rip + int_2ee6cc], 0
	sete al
.L169f92:
	mov dword ptr [rip + weapons_int_2f1838], eax
	push 2
	pop r12
	mov edi, NATIVE_GET_ENTITY_PROOFS
	mov rsi, r14
	mov edx, r12d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, NATIVE_GET_ENTITY_CAN_BE_DAMAGED
	mov rsi, r14
	mov edx, r12d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov dword ptr [rip + weapons_int_2f182c], eax
	call call_native_int
	and eax, 1
	mov rdi, r15
	mov dword ptr [rip + weapons_int_2f1830], eax
	call get_ped_weapon_state_flag
	mov dword ptr [rip + weapons_int_2f1834], eax
.L169fe9:
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 45
	mov dword ptr [rip + weapons_int_2f183c], eax
	push 1
	pop rdi
	call set_blast_protection
	vmovups xmm0, xmmword ptr [r14]
	lea rsi, [rbp - 144]
	vmovaps xmmword ptr [rsi], xmm0
	vmovaps ymm0, ymmword ptr [rip + block_244ae0]
	vmovups ymmword ptr [rsi + 32], ymm0
	mov qword ptr [rsi + 64], 1053609165
	vmovss xmm0, dword ptr [rbx + 8]
	vmovsd xmm1, qword ptr [rbx]
	vmovsd qword ptr [rsi + 16], xmm1
	vmovss dword ptr [rsi + 24], xmm0
	and dword ptr [rsi + 28], 0
	push 9
	pop rdx
	lea rcx, [rbp - 64]
	mov edi, NATIVE_ADD_OWNED_EXPLOSION
	vzeroupper
	call call_native_guarded
	add rsp, 112
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size explode_with_player_protected, . - explode_with_player_protected
.endif

// Applies or restores the player's proofs around the explosion.
.ifndef FROM_C_set_blast_protection
	.section .text.set_blast_protection,"ax",@progbits
	.globl set_blast_protection
	.type set_blast_protection,@function
set_blast_protection:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	vmovups xmm0, xmmword ptr [rip + protected_blast_position]
	test edi, edi
	mov eax, 255
	lea r14, [rbp - 64]
	mov ebx, edi
	cmove eax, dword ptr [rip + weapons_int_2f182c]
	vmovaps xmmword ptr [r14], xmm0
	mov qword ptr [r14 + 16], rax
	and qword ptr [r14 + 24], 0
	push 4
	pop rdx
	lea r15, [rbp - 96]
	mov edi, NATIVE_SET_ENTITY_PROOFS
	mov rsi, r14
	mov rcx, r15
	call call_native_guarded
	xor eax, eax
	test ebx, ebx
	jne .L16a0b7
	mov eax, dword ptr [rip + weapons_int_2f1830]
.L16a0b7:
	cdqe
	mov qword ptr [rbp - 48], rax
	push 3
	pop rdx
	mov edi, NATIVE_SET_ENTITY_CAN_BE_DAMAGED
	mov rsi, r14
	mov rcx, r15
	call call_native_guarded
	cmp dword ptr [rip + weapons_int_2f1838], 0
	je .L16a0fd
	xor eax, eax
	or ebx, dword ptr [rip + weapons_int_2f1834]
	lea rsi, [rbp - 64]
	sete al
	mov qword ptr [rsi + 16], rax
	push 3
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_SET_PED_CAN_ARM_IK
	call call_native_guarded
.L16a0fd:
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_blast_protection, . - set_blast_protection
.endif

// Removes a ped's damage protections and logs what was set.
.ifndef FROM_C_unprotect_ped_for_damage
	.section .text.unprotect_ped_for_damage,"ax",@progbits
	.globl unprotect_ped_for_damage
	.type unprotect_ped_for_damage,@function
unprotect_ped_for_damage:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov r15, rsi
	mov r14, rdi
	call get_entity_from_handle
	test rax, rax
	je .L16a22b
	mov rbx, rax
	cmp rax, r15
	je .L16a22b
	cmp byte ptr [rbx + 48], 3
	jne .L16a22b
	mov rdi, rbx
	call is_ped_safe_to_use
	test eax, eax
	je .L16a22b
	mov rdi, rbx
	call get_story_character_kind
	test eax, eax
	jne .L16a22b
	mov r15d, dword ptr [rbx + 156]
	mov eax, GAME_CODE_9F3320
	mov edi, r15d
	call rax
	test rax, rax
	je .L16a22b
	push 16
	pop rcx
	lea rax, [rip + protected_ped_list]
.L16a185:
	cmp rcx, 912
	je .L16a1a8
	cmp dword ptr [rcx + rax], r15d
	jne .L16a1a2
	mov rdx, qword ptr [rcx + rax - 16]
	cmp rdx, qword ptr [r14]
	je .L16a22b
.L16a1a2:
	add rcx, 56
	jmp .L16a185
.L16a1a8:
	mov ecx, dword ptr [rip + weapons_int_2f1aa8]
	lea edx, [rcx + 1]
	and ecx, 15
	imul rcx, rcx, 56
	mov dword ptr [rip + weapons_int_2f1aa8], edx
	cmp dword ptr [rcx + rax + 16], 0
	lea r12, [rax + rcx]
	je .L16a1d1
	mov rdi, r12
	call remove_ped_protection
.L16a1d1:
	mov rax, qword ptr [r14]
	mov qword ptr [r12], rax
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [r12 + 8], rax
	mov dword ptr [r12 + 16], r15d
	mov byte ptr [r12 + 54], 0
	push 1
	pop rdx
	mov rdi, r12
	mov rsi, rbx
	xor ecx, ecx
	call protect_ped_from_harm
	mov eax, dword ptr [r12 + 36]
	mov edx, dword ptr [r12 + 20]
	mov ecx, dword ptr [r12 + 24]
	movsxd r8, dword ptr [r12 + 48]
	movzx r9d, byte ptr [r12 + 52]
	lea rdi, [rip + aHurtProtectedP]
	mov rsi, r15
	mov qword ptr [rsp], rax
	xor eax, eax
	call write_log_line
.L16a22b:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size unprotect_ped_for_damage, . - unprotect_ped_for_damage
.endif

// Builds a launch velocity from a source toward a target.
.ifndef FROM_C_compute_launch_velocity
	.section .text.compute_launch_velocity,"ax",@progbits
	.globl compute_launch_velocity
	.type compute_launch_velocity,@function
compute_launch_velocity:
	vmovsd xmm0, qword ptr [rsi]
	vmovsd xmm1, qword ptr [rdi]
	xor eax, eax
	vsubps xmm1, xmm0, xmm1
	vmovss xmm0, dword ptr [rsi + 8]
	vsubss xmm0, xmm0, dword ptr [rdi + 8]
	vmulps xmm2, xmm1, xmm1
	vmovshdup xmm2, xmm2
	vfmadd231ss xmm2, xmm1, xmm1
	vfmadd231ss xmm2, xmm0, xmm0
	vsqrtss xmm3, xmm2, xmm2
	vmovss xmm2, dword ptr [rip + int_240a60]
	vucomiss xmm2, xmm3
	ja .L16a9cc
	vmovss xmm4, dword ptr [rip + int_23ff9c]
	vmovss xmm2, dword ptr [rip + weapons_int_23fcd0]
	vmovaps xmm5, xmm4
	test edx, edx
	je .L16a991
	vmovaps xmm5, xmm2
.L16a991:
	vbroadcastss xmm6, xmm3
	vdivss xmm0, xmm0, xmm3
	vbroadcastss xmm5, xmm5
	vdivps xmm1, xmm1, xmm6
	vmulps xmm1, xmm5, xmm1
	vmovlps qword ptr [rcx], xmm1
	je .L16a9b8
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x82,0x57,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x08,0x58,0x0d,0x00
.endif
	jmp .L16a9c4
.L16a9b8:
	vaddss xmm0, xmm0, dword ptr [rip + int_2406a0]
	vmulss xmm2, xmm0, xmm4
.L16a9c4:
	vmovss dword ptr [rcx + 8], xmm2
	push 1
	pop rax
.L16a9cc:
	ret
	.size compute_launch_velocity, . - compute_launch_velocity
.endif

// Applies a strong force to a struck ped or vehicle and logs it.
.ifndef FROM_C_launch_hit_entity
	.section .text.launch_hit_entity,"ax",@progbits
	.globl launch_hit_entity
	.type launch_hit_entity,@function
launch_hit_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov rbx, rcx
	mov r13, rdx
	mov r12, rsi
	mov r15, rdi
	call get_entity_from_handle
	test rax, rax
	je .L16aa03
	mov rdi, rax
	mov r14, rax
	call is_entity_owned_by_online
	test eax, eax
	je .L16aa12
.L16aa03:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L16aa12:
	mov al, byte ptr [r14 + 48]
	cmp al, 3
	jne .L16aa2a
	mov rdi, r14
	call is_ped_safe_to_use
	test eax, eax
	je .L16aa03
	mov al, byte ptr [r14 + 48]
.L16aa2a:
	cmp al, 2
	jne .L16aa3a
	mov rdi, r14
	call is_entity_vehicle
	test eax, eax
	je .L16aa03
.L16aa3a:
	lea rsi, [rip + weapons_long_2f1af8]
	mov rdi, r15
	call are_handles_equal
	test eax, eax
	je .L16aa6d
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + weapons_int_2f1b1c]
	xor ecx, ecx
	cmp dword ptr [rip + is_frame_rate_high], 0
	setne cl
	lea ecx, [rcx + 4*rcx + 5]
	cmp eax, ecx
	jb .L16aa03
.L16aa6d:
	lea rsi, [rbp - 56]
	mov rdi, r15
	call get_entity_coords
	test eax, eax
	je .L16aa03
	vmovss xmm1, dword ptr [rbp - 52]
	vmovss xmm0, dword ptr [rbp - 56]
	vmovss xmm2, dword ptr [rbp - 48]
	vsubss xmm1, xmm1, dword ptr [r13 + 4]
	vsubss xmm0, xmm0, dword ptr [r13]
	vsubss xmm2, xmm2, dword ptr [r13 + 8]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm2, xmm2
	vucomiss xmm1, dword ptr [rip + weapons_int_2407c0]
	jae .L16aa03
	push 2
	pop rdx
	mov edi, NATIVE_DOES_ENTITY_HAVE_PHYSICS
	mov rsi, r15
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L16aa03
	push 2
	pop rdx
	mov edi, NATIVE_GET_ENTITY_MASS
	mov rsi, r15
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	vmovss xmm0, dword ptr [rip + int_240b00]
	vmovd xmm1, eax
	vucomiss xmm0, xmm1
	jbe .L16aa03
	vmovups xmm0, xmmword ptr [r15]
	lea rsi, [rbp - 160]
	vmovss dword ptr [rbp - 44], xmm1
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 16], 3
	vmovups ymmword ptr [rsi + 40], ymm0
	vmovaps ymm0, ymmword ptr [rip + block_244f20]
	vmovups ymmword ptr [rsi + 72], ymm0
	vmovss xmm0, dword ptr [r12 + 8]
	vmovsd xmm1, qword ptr [r12]
	vmovsd qword ptr [rsi + 24], xmm1
	vmovss dword ptr [rsi + 32], xmm0
	and dword ptr [rsi + 36], 0
	push 13
	pop rdx
	mov edi, NATIVE_APPLY_FORCE_TO_ENTITY
	vzeroupper
	call call_native_no_result_buffer
	mov rax, qword ptr [r15]
	mov qword ptr [rip + weapons_long_2f1af8], rax
	mov rax, qword ptr [r15 + 8]
	mov qword ptr [rip + weapons_long_2f1b00], rax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + weapons_int_2f1b1c], eax
	mov eax, dword ptr [rip + launched_entity_count]
	cmp eax, 19
	jg .L16aa03
	vcvttss2si ecx, dword ptr [rbp - 44]
	inc eax
	lea rdi, [rip + aAttackForceSLa]
	mov rsi, rbx
	mov dword ptr [rip + launched_entity_count], eax
	xor eax, eax
	movzx edx, byte ptr [r14 + 48]
	call write_log_line
	jmp .L16aa03
	.size launch_hit_entity, . - launch_hit_entity
.endif

// Checks a human ped is not protected and not in the excluded list.
.ifndef FROM_C_is_ped_valid_hit_target
	.section .text.is_ped_valid_hit_target,"ax",@progbits
	.globl is_ped_valid_hit_target
	.type is_ped_valid_hit_target,@function
is_ped_valid_hit_target:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r12, qword ptr [rdi + 32]
	test r12, r12
	je .L16af72
	mov r14, rdi
	xor ebx, ebx
	xor r15d, r15d
.L16af38:
	cmp byte ptr [r14 + 48], 3
	jne .L16af85
	cmp dword ptr [r12 + 612], 4138141302
	jne .L16af85
	cmp r15d, 31
	ja .L16af85
	mov edi, r15d
	call get_bodyguard_handle
	test rax, rax
	je .L16af6d
	mov rdi, rax
	call get_entity_from_handle
	cmp rax, r14
	je .L16af76
.L16af6d:
	inc r15d
	jmp .L16af38
.L16af72:
	xor ebx, ebx
	jmp .L16af85
.L16af76:
	mov rdi, r14
	call get_story_character_kind
	xor ebx, ebx
	test eax, eax
	sete bl
.L16af85:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size is_ped_valid_hit_target, . - is_ped_valid_hit_target
.endif

// Finds how close a path segment passes to a ped's bones.
.ifndef FROM_C_get_distance_to_ped_bones
	.section .text.get_distance_to_ped_bones,"ax",@progbits
	.globl get_distance_to_ped_bones
	.type get_distance_to_ped_bones,@function
get_distance_to_ped_bones:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 632
	mov rbx, r8
	mov qword ptr [rbp - 120], rcx
	mov qword ptr [rbp - 144], rdx
	mov qword ptr [rbp - 136], rsi
	mov qword ptr [rbp - 112], rdi
	call get_ped_skeleton
	test rax, rax
	je .L16b070
	mov r14, qword ptr [rax]
	mov r12, qword ptr [rax + 24]
	mov r15d, dword ptr [rax + 472]
	jmp .L16b079
.L16b070:
	xor r12d, r12d
	xor r14d, r14d
	xor r15d, r15d
.L16b079:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L16b0ac
	mov rdi, r12
	call is_valid_pointer
	xor r13d, r13d
	test eax, eax
	je .L16b0af
	lea eax, [r15 - 1]
	cmp eax, 4094
	ja .L16b0af
	mov rdi, r12
	call get_drawable_bounds_cache
	mov r13, rax
	jmp .L16b0af
.L16b0ac:
	xor r13d, r13d
.L16b0af:
	vxorps xmm0, xmm0, xmm0
	vmovss xmm1, dword ptr [rip + weapons_int_240b30]
	imul eax, r15d, 96
	and qword ptr [rbp - 160], 0
	xor edi, edi
	mov qword ptr [rbp - 104], r15
	vmovups ymmword ptr [rbp - 192], ymm0
	vmovss xmm0, dword ptr [rip + int_2408bc]
	mov dword ptr [rbx], 2167660057
	lea rsi, [r14 + rax + 48]
	imul eax, r15d, 48
	mov qword ptr [rbp - 96], rsi
	add rax, r14
	lea r14, [rbp - 672]
	mov qword ptr [rbp - 88], rax
	vmovss dword ptr [rbp - 44], xmm0
.L16b103:
	test r13, r13
	je .L16b2be
	movsx rax, word ptr [r13 + 18]
	cmp rdi, rax
	jge .L16b2b9
	movzx eax, word ptr [r13 + 2*rdi + 22]
	movzx eax, word ptr [rsi + 2*rax]
	cwde
	test ax, ax
	setns cl
	cmp r15d, eax
	seta dl
	and dl, cl
	cmp dl, 1
	jne .L16b2ad
	mov eax, eax
	mov rcx, qword ptr [rbp - 88]
	vmovss dword ptr [rbp - 48], xmm1
	movsx r15d, byte ptr [r13 + rdi + 102]
	mov qword ptr [rbp - 64], rdi
	imul rax, rax, 48
	vmovss xmm0, dword ptr [rcx + rax + 64]
	vmovss xmm1, dword ptr [rcx + rax + 68]
	vmovss xmm2, dword ptr [rcx + rax + 72]
	imul rax, rdi, 12
	mov rdi, qword ptr [rbp - 112]
	lea rsi, [rbp + rax - 672]
	vzeroupper
	call transform_bound_vertex
	vmovss xmm1, dword ptr [rbp - 48]
	movsxd rcx, r15d
	mov rdi, qword ptr [rbp - 64]
	mov dword ptr [rbp - 52], r15d
	xor r15d, r15d
	imul rax, rcx, 12
	mov qword ptr [rbp - 152], rcx
	mov byte ptr [rbp + rdi - 192], 1
	lea r12, [rbp + rax - 672]
	mov eax, ecx
	mov qword ptr [rbp - 128], rax
.L16b1b3:
	push 1
	pop rax
	cmp byte ptr [rbp - 152], 0
	js .L16b1d1
	mov rax, qword ptr [rbp - 128]
	cmp byte ptr [rbp + rax - 192], 1
	push 2
	pop rax
	sbb eax, 0
.L16b1d1:
	vmovss xmm2, dword ptr [rip + int_240138]
	cmp r15d, eax
	jae .L16b29d
	xor eax, eax
.L16b1e4:
	cmp rax, 3
	je .L16b20a
	vmovss xmm0, dword ptr [r14 + 4*rax]
	test r15d, r15d
	je .L16b1ff
	vaddss xmm0, xmm0, dword ptr [r12 + 4*rax]
	vmulss xmm0, xmm0, xmm2
.L16b1ff:
	vmovss dword ptr [rbp + 4*rax - 76], xmm0
	inc rax
	jmp .L16b1e4
.L16b20a:
	mov rsi, qword ptr [rbp - 136]
	mov rdx, qword ptr [rbp - 144]
	lea rdi, [rbp - 76]
	vmovss dword ptr [rbp - 48], xmm1
	call get_squared_distance_to_segment
	vmovss xmm1, dword ptr [rbp - 44]
	vucomiss xmm1, xmm0
	jbe .L16b247
	mov eax, dword ptr [rbp - 68]
	mov rcx, qword ptr [rbp - 120]
	vmovss dword ptr [rbp - 44], xmm0
	mov dword ptr [rcx + 8], eax
	mov rax, qword ptr [rbp - 76]
	mov qword ptr [rcx], rax
.L16b247:
	mov eax, dword ptr [rbp - 52]
	mov rdi, qword ptr [rbp - 64]
	test r15d, r15d
	mov rcx, qword ptr [r13 + 8]
	vmovss xmm1, dword ptr [rbp - 48]
	cmove eax, edi
	xor edx, edx
	cdqe
	movzx eax, word ptr [r13 + 2*rax + 22]
	imul rax, rax, 80
	mov eax, dword ptr [rcx + rax + 28]
	lea rcx, [rip + weapons_data_27b6f0]
.L16b276:
	vucomiss xmm1, xmm0
	jbe .L16b295
	cmp rdx, 9
	jae .L16b295
	cmp eax, dword ptr [rcx]
	jne .L16b28c
	vmovaps xmm1, xmm0
	mov dword ptr [rbx], eax
.L16b28c:
	inc rdx
	add rcx, 4
	jmp .L16b276
.L16b295:
	inc r15d
	jmp .L16b1b3
.L16b29d:
	vmovss xmm0, dword ptr [rip + int_2408bc]
	mov r15, qword ptr [rbp - 104]
	mov rsi, qword ptr [rbp - 96]
.L16b2ad:
	inc rdi
	add r14, 12
	jmp .L16b103
.L16b2b9:
	vmovss xmm0, dword ptr [rbp - 44]
.L16b2be:
	add rsp, 632
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size get_distance_to_ped_bones, . - get_distance_to_ped_bones
.endif

// Raycasts along the camera beyond the player to find the aim point.
.ifndef FROM_C_find_throw_aim_point
	.section .text.find_throw_aim_point,"ax",@progbits
	.globl find_throw_aim_point
	.type find_throw_aim_point,@function
find_throw_aim_point:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r13, rsi
	mov r12, rdi
	lea rdi, [rbp - 64]
	lea rsi, [rbp - 52]
	mov r14, r8
	mov rbx, rcx
	mov r15d, edx
	call get_camera_position_rotation
	vxorps xmm0, xmm0, xmm0
	xor eax, eax
.L16b3ea:
	cmp rax, 3
	je .L16b409
	vmovss xmm1, dword ptr [r13 + 4*rax]
	vsubss xmm1, xmm1, dword ptr [rbp + 4*rax - 64]
	vfmadd231ss xmm0, xmm1, dword ptr [rbp + 4*rax - 52]
	inc rax
	jmp .L16b3ea
.L16b409:
	vmovss xmm1, dword ptr [rip + int_240a00]
	xor eax, eax
.L16b413:
	cmp rax, 3
	je .L16b443
	vmovss xmm2, dword ptr [rbp + 4*rax - 64]
	vmovss xmm3, dword ptr [rbp + 4*rax - 52]
	vmovaps xmm4, xmm0
	vfmadd213ss xmm4, xmm3, xmm2
	vfmadd231ss xmm2, xmm3, xmm1
	vmovss dword ptr [rbp + 4*rax - 92], xmm4
	vmovss dword ptr [rbx + 4*rax], xmm2
	inc rax
	jmp .L16b413
.L16b443:
	lea rdi, [rbp - 92]
	lea r8, [rbp - 80]
	mov rsi, rbx
	mov edx, r15d
	mov rcx, r12
	mov r9, r14
	call cast_ray
	test eax, eax
	je .L16b46d
	mov ecx, dword ptr [rbp - 72]
	mov dword ptr [rbx + 8], ecx
	mov rcx, qword ptr [rbp - 80]
	mov qword ptr [rbx], rcx
.L16b46d:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_throw_aim_point, . - find_throw_aim_point
.endif

// Computes the arc velocity of a given speed to reach a target.
.ifndef FROM_C_solve_ballistic_velocity
	.section .text.solve_ballistic_velocity,"ax",@progbits
	.globl solve_ballistic_velocity
	.type solve_ballistic_velocity,@function
solve_ballistic_velocity:
	vmovss xmm2, dword ptr [rdi + 4]
	vmovss xmm1, dword ptr [rdi]
	vmovss xmm5, dword ptr [rdi + 8]
	vmulss xmm3, xmm0, xmm0
	vxorps xmm7, xmm7, xmm7
	vmulss xmm2, xmm2, xmm2
	vaddss xmm6, xmm5, xmm5
	vfmadd231ss xmm2, xmm1, xmm1
	vmulss xmm6, xmm3, xmm6
	vsqrtss xmm2, xmm2, xmm2
	vaddss xmm2, xmm2, dword ptr [rip + int_240a60]
	vmulss xmm4, xmm2, dword ptr [rip + int_23fe0c]
	vfmadd231ss xmm6, xmm4, xmm2
	vmulss xmm6, xmm6, dword ptr [rip + int_240774]
	vfmadd231ss xmm6, xmm3, xmm3
	vucomiss xmm6, xmm7
	jbe .L16b4dd
	vsqrtss xmm5, xmm6, xmm6
	vsubss xmm3, xmm3, xmm5
	vdivss xmm3, xmm3, xmm4
	jmp .L16b4e9
.L16b4dd:
	vdivss xmm3, xmm5, xmm2
	vaddss xmm3, xmm3, dword ptr [rip + int_240568]
.L16b4e9:
	vmovss xmm4, dword ptr [rip + int_23fd10]
	vdivss xmm1, xmm1, xmm2
	vfmadd231ss xmm4, xmm3, xmm3
	vsqrtss xmm4, xmm4, xmm4
	vdivss xmm0, xmm0, xmm4
	vmulss xmm1, xmm1, xmm0
	vmovss dword ptr [rsi], xmm1
	vmovss xmm1, dword ptr [rdi + 4]
	vdivss xmm1, xmm1, xmm2
	vmulss xmm1, xmm1, xmm0
	vmulss xmm0, xmm3, xmm0
	vmovss dword ptr [rsi + 4], xmm1
	vmovss dword ptr [rsi + 8], xmm0
	ret
	.size solve_ballistic_velocity, . - solve_ballistic_velocity
.endif

// Moves the thrown weapon back to the hand and ends after a time limit.
.ifndef FROM_C_update_thrown_weapon_return
	.section .text.update_thrown_weapon_return,"ax",@progbits
	.globl update_thrown_weapon_return
	.type update_thrown_weapon_return,@function
update_thrown_weapon_return:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 136
	mov r15d, dword ptr [rip + menu_frame_counter]
	mov rax, qword ptr [rsi]
	sub r15d, dword ptr [rdi + 52]
	lea rdx, [rdi + 32]
	vmovaps ymm0, ymmword ptr [rip + block_244d80]
	mov r14, rsi
	mov rbx, rdi
	mov qword ptr [rbp - 64], rax
	mov rcx, qword ptr [rsi + 8]
	mov qword ptr [rbp - 56], rcx
	mov qword ptr [rbp - 48], rdx
	movsxd rdx, dword ptr [rdi + 56]
	mov qword ptr [rbp - 128], rax
	mov qword ptr [rbp - 120], rcx
	mov qword ptr [rbp - 40], rdx
	mov eax, dword ptr [rdi + 48]
	and qword ptr [rbp - 72], 0
	mov qword ptr [rbp - 112], rax
	vmovups ymmword ptr [rbp - 104], ymm0
	test rdx, rdx
	js .L16b5a8
	lea rsi, [rbp - 64]
	push 4
	pop rdx
	mov edi, NATIVE_SET_AMMO_IN_CLIP
	vzeroupper
	call call_native_no_result_buffer
	test al, 1
	je .L16b5a8
	or dword ptr [rbx + 56], -1
.L16b5a8:
	cmp byte ptr [rbx + 93], 0
	je .L16b5e0
	mov rdi, r14
	vzeroupper
	call get_vehicle_ped_is_in
	cmp eax, dword ptr [rbx + 48]
	setne byte ptr [rbx + 93]
	je .L16b5e0
	lea rsi, [rbp - 128]
	push 8
	pop rdx
	lea rcx, [rbp - 160]
	mov edi, NATIVE_SET_CURRENT_PED_WEAPON
	call call_native_guarded
	cmp byte ptr [rbx + 93], 0
	jne .L16b5e6
.L16b5e0:
	cmp dword ptr [rbx + 56], 0
	js .L16b5fb
.L16b5e6:
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 60
	pop rax
	push 120
	pop rcx
	cmove ecx, eax
	cmp r15d, ecx
	jbe .L16b5ff
.L16b5fb:
	mov byte ptr [rbx + 88], 0
.L16b5ff:
	add rsp, 136
	pop rbx
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size update_thrown_weapon_return, . - update_thrown_weapon_return
.endif

// Stops the throw and begins bringing the weapon back.
.ifndef FROM_C_start_thrown_weapon_return
	.section .text.start_thrown_weapon_return,"ax",@progbits
	.globl start_thrown_weapon_return
	.type start_thrown_weapon_return,@function
start_thrown_weapon_return:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r12, rsi
	xor esi, esi
	mov dword ptr [rbp - 44], ecx
	mov qword ptr [rbp - 56], rdx
	mov r15, rdi
	xor r13d, r13d
	call toggle_thrown_weapon_parts
	lea r14, [r15 + 16]
.L16b63c:
	cmp r13d, 2
	je .L16b679
	test r13d, r13d
	mov rbx, r12
	cmove rbx, r14
	mov rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L16b674
	mov ecx, dword ptr [r15 + 48]
	mov edi, NATIVE_SET_ALLOW_WEAPON_FOR_PED
	mov rsi, rbx
	push 4
	pop rdx
	push 1
	pop r8
	xor r9d, r9d
	call call_native_int
.L16b674:
	inc r13d
	jmp .L16b63c
.L16b679:
	push 4
	pop rsi
	mov rdi, r15
	call delete_tracked_entity
	vmovss xmm0, dword ptr [r15 + 84]
	mov esi, dword ptr [r15 + 48]
	mov rcx, qword ptr [rbp - 56]
	lea rdi, [rip + aWeaponThrowXBa]
	xor eax, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_23fc90]
	vcvttss2si edx, xmm0
	call write_log_line
	mov byte ptr [r15 + 88], 3
	mov rdi, r15
	mov rsi, r12
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [r15 + 52], eax
	mov eax, dword ptr [rbp - 44]
	mov byte ptr [r15 + 93], al
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp update_thrown_weapon_return
	.size start_thrown_weapon_return, . - start_thrown_weapon_return
.endif

// Gives the returned weapon back and reports if it is not back yet.
.ifndef FROM_C_reequip_thrown_weapon
	.section .text.reequip_thrown_weapon,"ax",@progbits
	.globl reequip_thrown_weapon
	.type reequip_thrown_weapon,@function
reequip_thrown_weapon:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ecx, dword ptr [rdi + 48]
	mov r14, rdi
	lea rbx, [rdi + 16]
	push 4
	pop rdx
	mov edi, NATIVE_SET_ALLOW_WEAPON_FOR_PED
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	push 1
	pop rsi
	mov rdi, r14
	call toggle_thrown_weapon_parts
	push 2
	pop rdx
	mov edi, NATIVE_GET_SELECTED_PED_WEAPON
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	cmp dword ptr [r14 + 48], eax
	jne .L16b779
	cmp byte ptr [r14 + 90], 0
	je .L16b756
	vmovss xmm0, dword ptr [r14 + 84]
	vucomiss xmm0, dword ptr [rip + int_240138]
	jbe .L16b756
	lea rdi, [rip + aThisWeaponIsNo]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L16b756:
	mov byte ptr [r14 + 90], 0
	push 4
	pop rdx
	push 2
	pop rcx
	push 1
	pop r8
	mov edi, NATIVE_HIDE_PED_EQUIPPED_WEAPONS
	mov rsi, rbx
	xor r9d, r9d
	pop rbx
	pop r14
	pop rbp
	jmp call_native_int
.L16b779:
	mov byte ptr [r14 + 90], 1
	pop rbx
	pop r14
	pop rbp
	ret
	.size reequip_thrown_weapon, . - reequip_thrown_weapon
.endif

// Advances a thrown weapon and handles hits on peds and cars.
.ifndef FROM_C_update_thrown_weapon_flight
	.section .text.update_thrown_weapon_flight,"ax",@progbits
	.globl update_thrown_weapon_flight
	.type update_thrown_weapon_flight,@function
update_thrown_weapon_flight:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 328
	mov qword ptr [rbp - 96], rdi
	mov rdi, rcx
	vxorps xmm0, xmm0, xmm0
	lea r15, [rbp - 368]
	mov dword ptr [rbp - 156], r8d
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 104], rsi
	mov qword ptr [rbp - 184], rcx
	vmovups ymmword ptr [r15], ymm0
	vzeroupper
	call get_entity_from_handle
	mov edi, GAME_B4F6398
	mov qword ptr [rbp - 48], rax
	call read_game_global_pointer
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	mov rcx, r15
	mov r12, rax
	xor r14d, r14d
	call call_native_guarded
	mov rdi, r15
	call get_entity_from_handle
	vxorps xmm0, xmm0, xmm0
	mov rcx, r12
	xor r13d, r13d
	xor r12d, r12d
	mov qword ptr [rbp - 144], rax
	mov qword ptr [rbp - 152], 0
	vmovaps xmmword ptr [rbp - 208], xmm0
	vmovss xmm0, dword ptr [rip + int_2408bc]
	mov qword ptr [rbp - 192], rcx
	vmovss dword ptr [rbp - 112], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 108], xmm0
.L16b87f:
	cmp r14d, 600
	je .L16bac3
	mov edi, r14d
	call get_ped_by_pool_index
	mov r15, rax
	test rax, rax
	je .L16b8a2
	mov rax, qword ptr [r15 + 32]
	jmp .L16b8a4
.L16b8a2:
	xor eax, eax
.L16b8a4:
	test rax, rax
	je .L16b928
	cmp r15, qword ptr [rbp - 48]
	je .L16b928
	cmp r15, qword ptr [rbp - 144]
	je .L16b928
	cmp dword ptr [rax + 612], 4138141302
	jne .L16b928
	mov rbx, r12
	lea r12, [rbp - 220]
	mov rdi, r15
	mov rsi, r12
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [r15 + 120]
	mov rsi, qword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 128]
	mov rdi, r12
	vmovss dword ptr [rbp - 212], xmm0
	call get_squared_distance_to_segment
	vucomiss xmm0, dword ptr [rip + int_24033c]
	jbe .L16b906
	mov r15, rbx
	jmp .L16b92b
.L16b906:
	mov rdi, r15
	call is_ped_safe_to_use
	mov r12, rbx
	test eax, eax
	je .L16b928
	mov rdi, r15
	call is_entity_owned_by_online
	lea r8, [rbp - 176]
	test eax, eax
	je .L16b936
.L16b928:
	mov r15, r12
.L16b92b:
	inc r14d
	mov r12, r15
	jmp .L16b87f
.L16b936:
	cmp qword ptr [rbp - 192], 0
	je .L16b959
	mov eax, dword ptr [r15 + 156]
	mov rcx, qword ptr [rbp - 192]
	and eax, 131071
	cmp byte ptr [rcx + rax], 4
	ja .L16b928
.L16b959:
	mov rbx, qword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 128]
	mov rcx, r8
	mov rdi, r15
	lea r8, [rbp - 160]
	mov rsi, rbx
	call get_distance_to_ped_bones
	lea rdi, [rbp - 176]
	mov rsi, rbx
	mov rdx, rbx
	vmovss dword ptr [rbp - 52], xmm0
	call get_squared_distance_to_segment
	vmovss xmm1, dword ptr [rbp - 52]
	vucomiss xmm1, dword ptr [rip + int_2407b0]
	ja .L16b928
	vucomiss xmm0, dword ptr [rbp - 112]
	ja .L16b928
	mov edi, GAME_CODE_411560
	mov rsi, r15
	vmovss dword ptr [rbp - 52], xmm0
	call get_valid_model_data
	test rax, rax
	je .L16ba81
	test byte ptr [rax + 16], 32
	je .L16ba81
	lea rbx, [rbp - 288]
	mov rdi, r15
	lea rdx, [rbp - 56]
	mov dword ptr [rbp - 56], 1
	mov rsi, rbx
	call get_entity_handle_limited
	test eax, eax
	je .L16ba81
	mov rdi, rbx
	lea rbx, [rbp - 336]
	mov rsi, rbx
	call get_ped_vehicle
	test rax, rax
	je .L16ba81
	cmp dword ptr [rbp - 156], 0
	mov rdi, rbx
	setne byte ptr [rbp - 88]
	call get_entity_from_handle
	test rax, rax
	sete cl
	or cl, byte ptr [rbp - 88]
	jne .L16ba83
	mov rdi, rax
	mov qword ptr [rbp - 88], rax
	call get_vehicle_kind
	cmp eax, 2
	je .L16babd
	mov rdi, qword ptr [rbp - 104]
	mov rcx, qword ptr [rbp - 96]
	lea rbx, [rbp - 176]
	mov edx, 262146
	lea r8, [rbp - 80]
	xor r9d, r9d
	mov rsi, rbx
	call cast_ray
	test eax, eax
	je .L16babd
	lea rdx, [rbp - 80]
	mov rdi, rbx
	mov rsi, rdx
	call get_squared_distance_to_segment
	vucomiss xmm0, dword ptr [rip + int_240af0]
	mov rax, qword ptr [rbp - 88]
	ja .L16b928
	jmp .L16ba83
.L16ba81:
	xor eax, eax
.L16ba83:
	vmovsd xmm0, qword ptr [rbp - 176]
	vmovss xmm2, dword ptr [rbp - 168]
	vmovss xmm1, dword ptr [rbp - 52]
	mov r13d, dword ptr [rbp - 160]
	mov qword ptr [rbp - 152], rax
	vmovaps xmmword ptr [rbp - 208], xmm0
	vmovss dword ptr [rbp - 108], xmm2
	vmovss dword ptr [rbp - 112], xmm1
	jmp .L16b92b
.L16babd:
	mov rax, qword ptr [rbp - 88]
	jmp .L16ba83
.L16bac3:
	test r12, r12
	je .L16c00d
	mov rax, qword ptr [rbp - 96]
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 56], 1
	cmp r13d, 885341815
	mov r14d, r13d
	vmovaps xmmword ptr [rbp - 272], xmm0
	sete byte ptr [rbp - 104]
	mov r15b, byte ptr [rax + 89]
	push 100
	pop rdi
	call get_random_below_1049e0
	mov rdi, r12
	mov ebx, eax
	call is_entity_type_state_three
	test eax, eax
	je .L16bb1b
	mov rdi, r12
	call is_ped_valid_hit_target
	test eax, eax
	sete r13b
	jmp .L16bb1e
.L16bb1b:
	xor r13d, r13d
.L16bb1e:
	mov rdi, qword ptr [rbp - 152]
	test rdi, rdi
	je .L16bb3a
	call get_vehicle_kind
	cmp eax, 2
	sete al
	mov dword ptr [rbp - 48], eax
	jmp .L16bb41
.L16bb3a:
	mov dword ptr [rbp - 48], 0
.L16bb41:
	lea rsi, [rbp - 80]
	lea rdx, [rbp - 56]
	mov rdi, r12
	call get_entity_handle_limited
	test eax, eax
	je .L16c00d
	test r13b, r13b
	je .L16bb7d
	test r15b, r15b
	mov r13, qword ptr [rbp - 152]
	setne al
	cmp r14d, 885341815
	sete cl
	or cl, al
	movzx r15d, cl
	jmp .L16bbdb
.L16bb7d:
	mov r13, qword ptr [rbp - 152]
	cmp r14d, 885341815
	jne .L16bbb2
	mov eax, r14d
	test r15b, r15b
	je .L16bbc6
	mov r14d, eax
	mov rax, qword ptr [rbp - 96]
	xor r15d, r15d
	movzx eax, byte ptr [rax + 89]
	add eax, 12
	cmp ebx, eax
	setl r15b
	add r15d, 3
	jmp .L16bbdb
.L16bbb2:
	test r15b, r15b
	je .L16bbd8
	xor eax, eax
	cmp ebx, 2
	setl al
	lea r15d, [rax + 2*rax + 1]
	jmp .L16bbdb
.L16bbc6:
	cmp ebx, 3
	jge .L16bf28
	push 4
	pop r15
	mov r14d, eax
	jmp .L16bbdb
.L16bbd8:
	xor r15d, r15d
.L16bbdb:
	lea rsi, [rbp - 80]
	push 2
	pop rdx
	mov edi, NATIVE_GET_ENTITY_HEALTH
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rbx, rax
	cmp r14d, 885341815
	push 40
	pop rcx
	push 100
	pop rax
	mov rsi, qword ptr [rbp - 96]
	cmove ecx, eax
	mov di, 20
	xor edx, edx
	movzx eax, byte ptr [rsi + 89]
	add eax, 20
	imul eax, ecx
	div di
	vmovsd xmm1, qword ptr [rsi + 60]
	vmovss xmm2, dword ptr [rsi + 68]
	vmulps xmm0, xmm1, xmm1
	vmovaps xmmword ptr [rbp - 144], xmm1
	vmovshdup xmm0, xmm0
	vfmadd231ss xmm0, xmm1, xmm1
	vfmadd213ss xmm2, xmm2, xmm0
	movzx r14d, ax
	vsqrtss xmm0, xmm2, xmm2
	cmp r15d, 3
	ja .L16bc62
	lea eax, [rbx - 25]
	cmp eax, r14d
	jge .L16bc62
	xor r14d, r14d
	cmp ebx, 26
	cmovge r14d, eax
.L16bc62:
	vaddss xmm1, xmm0, dword ptr [rip + int_2403c8]
	vmovaps xmm0, xmmword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 184]
	mov eax, r14d
	vmovaps xmmword ptr [rbp - 288], xmm0
	mov qword ptr [rbp - 272], rax
	vmovups xmm0, xmmword ptr [rcx]
	vmovaps xmmword ptr [rbp - 256], xmm0
	mov qword ptr [rbp - 240], 1
	mov qword ptr [rbp - 232], 1435859023
	test r14d, r14d
	je .L16bccd
	lea rsi, [rbp - 288]
	push 8
	pop rdx
	mov edi, NATIVE_APPLY_DAMAGE_TO_PED
	vmovaps xmmword ptr [rbp - 128], xmm1
	call call_native_no_result_buffer
	vmovaps xmm1, xmmword ptr [rbp - 128]
.L16bccd:
	test r15d, r15d
	vbroadcastss xmm1, xmm1
	setne al
	and al, byte ptr [rbp - 48]
	cmp al, 1
	jne .L16bd02
	lea rsi, [rbp - 80]
	push 2
	pop rdx
	mov edi, NATIVE_KNOCK_PED_OFF_VEHICLE
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	vmovaps xmmword ptr [rbp - 128], xmm1
	call call_native_int
	vmovaps xmm1, xmmword ptr [rbp - 128]
.L16bd02:
	vmovaps xmm0, xmmword ptr [rbp - 144]
	vdivps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 144], xmm0
	cmp r15d, 4
	jne .L16bd4e
	mov rax, qword ptr [rbp - 184]
	lea rsi, [rbp - 288]
	and qword ptr [rsi + 16], 0
	vmovups xmm0, xmmword ptr [rax]
	vmovups xmmword ptr [rsi + 24], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rsi + 40], xmm0
	push 7
	pop rdx
	mov edi, NATIVE_SET_ENTITY_HEALTH
	call call_native_no_result_buffer
.L16bd4e:
	vmovshdup xmm0, xmmword ptr [rbp - 144]
	test r13, r13
	sete al
	or al, byte ptr [rbp - 48]
	vmovaps xmmword ptr [rbp - 128], xmm0
	test al, 1
	jne .L16bd95
	mov ecx, r15d
	and ecx, 6
	cmp ecx, 2
	jne .L16bd95
	cmp r15d, 3
	mov eax, 600000
	mov edx, 12000
	lea rsi, [rbp - 80]
	mov rdi, r12
	cmove edx, eax
	call play_clip_on_ped
	jmp .L16bf87
.L16bd95:
	test r13, r13
	jne .L16bde6
	test r15d, r15d
	jne .L16bde6
	mov edi, 3182479317
	call ensure_anim_dictionary_loaded
	test eax, eax
	je .L16bed7
	vmovss xmm0, dword ptr [r12 + 84]
	vmovss xmm1, dword ptr [r12 + 80]
	vmovss xmm3, dword ptr [rip + int_2400c8]
	vmulss xmm2, xmm0, dword ptr [rbp - 128]
	vfmadd231ss xmm2, xmm1, dword ptr [rbp - 144]
	vucomiss xmm3, xmm2
	jbe .L16bf19
	xor eax, eax
	jmp .L16bf59
.L16bde6:
	cmp r15d, 1
	setne cl
	test r15d, r15d
	je .L16bed7
	or cl, al
	test cl, 1
	je .L16bed7
	test al, 1
	je .L16bf87
	mov rcx, qword ptr [rip + thrown_weapon_shared_block]
	vmovaps xmm0, xmmword ptr [rbp - 144]
	mov edx, dword ptr [rcx + 792]
	lea eax, [rdx + 1]
	and edx, 3
	mov dword ptr [rcx + 792], eax
	shl edx, 5
	mov rax, qword ptr [rbp - 80]
	mov qword ptr [rcx + rdx + 576], rax
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rcx + rdx + 584], rax
	vmovlps qword ptr [rcx + rdx + 592], xmm0
	mov esi, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rcx + rdx + 600], esi
	mov byte ptr [rcx + rdx + 604], r15b
	mov byte ptr [rcx + rdx + 605], 0
	cmp r15d, 3
	ja .L16bf87
	lea rsi, [rbp - 80]
	lea rdx, [rbp - 336]
	lea r10, [rip + weapons_long_2f1cb0]
	mov rcx, qword ptr [rsi]
	mov qword ptr [rdx], rcx
	movabs rcx, 12886030803499
	mov qword ptr [rdx + 8], rax
	mov qword ptr [rdx + 16], r10
	mov qword ptr [rip + weapons_long_2f1cb0], rcx
	mov dword ptr [rip + weapons_int_2f1cb8], 3600
	push 3
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_SET_PED_CAN_RAGDOLL
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, NATIVE_REQUEST_RAGDOLL_FOR_PED
	lea rsi, [rbp - 336]
	push 3
	pop rdx
	jmp .L16bf12
.L16bed7:
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovaps xmm2, xmmword ptr [rbp - 208]
	vmovss xmm1, dword ptr [rbp - 108]
	lea rsi, [rbp - 336]
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 32], 3
	vmovlps qword ptr [rsi + 16], xmm2
	vmovss dword ptr [rsi + 24], xmm1
	and dword ptr [rsi + 28], 0
	push 5
	pop rdx
	mov edi, NATIVE_TRIGGER_PED_FLINCH_AT_COORD
.L16bf12:
	call call_native_no_result_buffer
	jmp .L16bf87
.L16bf19:
	vucomiss xmm2, dword ptr [rip + int_23ff64]
	jbe .L16bf3a
	push 1
	pop rax
	jmp .L16bf59
.L16bf28:
	cmp ebx, 38
	jae .L16c027
	push 3
	pop r15
	jmp .L16bbdb
.L16bf3a:
	vmulss xmm1, xmm1, dword ptr [rbp - 128]
	xor eax, eax
	vfmsub132ss xmm0, xmm1, dword ptr [rbp - 144]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm0
	seta al
	or rax, 2
.L16bf59:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm1, dword ptr [rip + int_2403e8]
	lea rcx, [rip + weapons_data_240ee0]
	lea rdi, [rbp - 80]
	mov edx, dword ptr [rcx + 4*rax]
	push 1
	pop r8
	mov esi, 3182479317
	xor ecx, ecx
	call play_task_animation
.L16bf87:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	test byte ptr [rbp - 48], 1
	vmovaps xmm1, xmm0
	jne .L16bfa1
	vmovss xmm1, dword ptr [rip + int_240354]
.L16bfa1:
	mov al, byte ptr [rbp - 104]
	xor esi, esi
	xor edx, edx
	lea rdi, [rip + aWeaponThrowHit]
	mov sil, al
	test r13, r13
	setne dl
	jne .L16bfbe
	vmovaps xmm1, xmm0
.L16bfbe:
	mov ecx, ebx
	mov r8d, r14d
	mov r9d, r15d
	xor eax, eax
	vmovss dword ptr [rbp - 48], xmm1
	call write_log_line
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovss xmm2, dword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 96]
	vxorps xmm0, xmm1, xmmword ptr [rbp - 144]
	vxorps xmm1, xmm1, xmmword ptr [rbp - 128]
	mov byte ptr [rdi + 88], 2
	vmulss xmm0, xmm2, xmm0
	vmulss xmm1, xmm2, xmm1
	vmovss xmm2, dword ptr [rip + int_23fc18]
	push 1
	pop rsi
	call set_entity_velocity
.L16c00d:
	xor eax, eax
	test r12, r12
	setne al
	add rsp, 328
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L16c027:
	xor r15d, r15d
	cmp ebx, 73
	adc r15d, 1
	jmp .L16bbdb
	.size update_thrown_weapon_flight, . - update_thrown_weapon_flight
.endif

// Hides or restores five parts of the weapon, checking each first.
.ifndef FROM_C_toggle_thrown_weapon_parts
	.section .text.toggle_thrown_weapon_parts,"ax",@progbits
	.globl toggle_thrown_weapon_parts
	.type toggle_thrown_weapon_parts,@function
toggle_thrown_weapon_parts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov ebx, esi
	mov r14, rdi
	xor r13d, r13d
	lea r15, [rbp - 64]
.L16c053:
	cmp r13, 5
	je .L16c10e
	vxorps xmm0, xmm0, xmm0
	lea rax, [r14 + 16]
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovups xmm0, xmmword ptr [rax]
	lea rax, [rip + weapons_data_27b7e8]
	and qword ptr [rbp - 80], 0
	movzx r12d, byte ptr [r13 + rax]
	vmovaps xmmword ptr [rbp - 112], xmm0
	mov qword ptr [rbp - 96], r15
	mov qword ptr [rbp - 88], r12
	test ebx, ebx
	je .L16c0a6
	mov edi, NATIVE_GET_PED_WEAPON_GUID_AT_ATTACH_POINT
	lea rsi, [rbp - 112]
	push 5
	pop rdx
	call call_native_no_result_buffer
	test al, 1
	jne .L16c0b5
.L16c0a6:
	movzx eax, byte ptr [r14 + 91]
	bt eax, r13d
	jae .L16c106
	xor eax, eax
	jmp .L16c0d9
.L16c0b5:
	mov rdi, r15
	lea rsi, [r14 + 32]
	push 16
	pop rdx
	call memcmp
	movzx ecx, byte ptr [r14 + 91]
	test eax, eax
	sete al
	mov edx, eax
	bt ecx, r13d
	sbb dl, 0
	je .L16c106
.L16c0d9:
	push 1
	pop rcx
	xor al, 1
	shlx r15d, ecx, r13d
	mov edi, NATIVE_SET_PED_WEAPON_ATTACH_POINT_VISIBILITY
	lea rsi, [r14 + 16]
	movzx r8d, al
	push 4
	pop rdx
	mov rcx, r12
	xor r9d, r9d
	call call_native_int
	xor byte ptr [r14 + 91], r15b
	lea r15, [rbp - 64]
.L16c106:
	inc r13
	jmp .L16c053
.L16c10e:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size toggle_thrown_weapon_parts, . - toggle_thrown_weapon_parts
.endif

// Checks a hash against a short or longer list.
.ifndef FROM_C_is_hash_in_list
	.section .text.is_hash_in_list,"ax",@progbits
	.globl is_hash_in_list
	.type is_hash_in_list,@function
is_hash_in_list:
	xor ecx, ecx
	test esi, esi
	lea rsi, [rip + weapons_data_27b800]
	setne cl
	xor eax, eax
	shl ecx, 4
	add rcx, 20
	push 1
	pop rdx
	xor r8d, r8d
.L16c13a:
	cmp rcx, r8
	je .L16c14b
	cmp edi, dword ptr [r8 + rsi]
	lea r8, [r8 + 4]
	jne .L16c13a
	mov eax, edx
.L16c14b:
	ret
	.size is_hash_in_list, . - is_hash_in_list
.endif

// Deletes the second gun of dual wield and logs why.
.ifndef FROM_C_drop_left_hand_gun
	.section .text.drop_left_hand_gun,"ax",@progbits
	.globl drop_left_hand_gun
	.type drop_left_hand_gun,@function
drop_left_hand_gun:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	lea rdi, [rip + left_hand_gun_handle]
	mov qword ptr [rip + long_2c9180], 0
	call get_entity_from_handle
	test rax, rax
	je .L16c1e8
	lea r14, [rip + left_hand_gun_handle]
	mov rdi, r14
	call remove_from_spawned_list
	push 4
	pop rsi
	mov rdi, r14
	call delete_tracked_entity
.L16c1e8:
	mov eax, dword ptr [rip + int_2c9194]
	mov esi, dword ptr [rip + int_2cb2e8]
	mov ecx, dword ptr [rip + int_2cb338]
	mov r8d, dword ptr [rip + cloth_pose_apply_count]
	mov r9d, dword ptr [rip + int_2c9190]
	lea rdi, [rip + aDualLeftGunXGo]
	mov rdx, rbx
	mov dword ptr [rsp], eax
	xor eax, eax
	call write_log_line
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rip + left_hand_gun_handle], xmm0
	and dword ptr [rip + int_2cb288], 0
	and qword ptr [rip + long_2cb33c], 0
	and dword ptr [rip + int_2cb334], 0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + int_2cb2ec], eax
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size drop_left_hand_gun, . - drop_left_hand_gun
.endif

// Unsure: returns the model data object only if it belongs to the given owner.
.ifndef FROM_C_get_owned_weapon_object
	.section .text.get_owned_weapon_object,"ax",@progbits
	.globl get_owned_weapon_object
	.type get_owned_weapon_object,@function
get_owned_weapon_object:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	test rdi, rdi
	je .L16c274
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_417710
	call rax
	mov r14, rax
	jmp .L16c277
.L16c274:
	xor r14d, r14d
.L16c277:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L16c28f
	xor eax, eax
	cmp qword ptr [r14 + 16], rbx
	cmove rax, r14
	jmp .L16c291
.L16c28f:
	xor eax, eax
.L16c291:
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_owned_weapon_object, . - get_owned_weapon_object
.endif

// Mirrors bone transforms to pose the arm for the second gun.
.ifndef FROM_C_pose_left_arm_for_second_gun
	.section .text.pose_left_arm_for_second_gun,"ax",@progbits
	.globl pose_left_arm_for_second_gun
	.type pose_left_arm_for_second_gun,@function
pose_left_arm_for_second_gun:
	test rsi, rsi
	je .L16c38f
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 96
	mov rbx, rsi
	lea rdx, [rbp - 112]
	lea rcx, [rbp - 96]
	mov esi, 3009067651
	mov r14, rdi
	call get_bone_transform_by_hash
	test eax, eax
	je .L16c387
	mov esi, dword ptr [rip + int_2cb28c]
	lea rdx, [rbp - 48]
	lea rcx, [rbp - 32]
	mov rdi, r14
	call get_bone_transform_by_hash
	test eax, eax
	je .L16c387
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovaps xmm1, xmmword ptr [rbp - 32]
	vmulps xmm0, xmm0, xmmword ptr [rip + block_240d20]
	vsubps xmm1, xmm1, xmmword ptr [rbp - 96]
	vmovaps xmmword ptr [rbp - 64], xmm0
	call rotate_vector_by_quaternion
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 80], xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_2407b4]
	ja .L16c387
	vmovaps xmm1, xmmword ptr [rbp - 48]
	vmovaps xmm0, xmmword ptr [rbp - 64]
	call multiply_quaternions
	call normalize_vector4
	vmulps xmm0, xmm0, xmmword ptr [rip + block_241b20]
	vmovaps xmmword ptr [rbp - 48], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmulps xmm0, xmm0, xmmword ptr [rip + weapons_block_2419b0]
	vmovaps xmmword ptr [rbp - 32], xmm0
	mov eax, dword ptr [rbp - 24]
	mov dword ptr [rbx + 88], eax
	mov rax, qword ptr [rbp - 32]
	mov qword ptr [rbx + 80], rax
	vmovaps xmm0, xmmword ptr [rbp - 48]
	vmovups xmmword ptr [rbx + 96], xmm0
	vmovups ymm0, ymmword ptr [rip + block_2cb292]
	vmovups ymmword ptr [rbx + 48], ymm0
	movzx eax, word ptr [rip + short_2cb290]
	mov word ptr [rbx + 330], ax
.L16c387:
	add rsp, 96
	pop rbx
	pop r14
	pop rbp
.L16c38f:
	vzeroupper
	ret
	.size pose_left_arm_for_second_gun, . - pose_left_arm_for_second_gun
.endif

// Returns the held weapon unless its type flags or distance exclude it.
.ifndef FROM_C_get_weapon_allowed_for_effect
	.section .text.get_weapon_allowed_for_effect,"ax",@progbits
	.globl get_weapon_allowed_for_effect
	.type get_weapon_allowed_for_effect,@function
get_weapon_allowed_for_effect:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	vmovss dword ptr [rbp - 28], xmm0
	mov r15, rdi
	call get_vehicle_ped_is_in
	mov edi, eax
	mov ebx, eax
	call get_weapon_type_flags
	xor r14d, r14d
	test al, 19
	jne .L16f41e
	vmovss xmm0, dword ptr [rbp - 28]
	test al, 4
	jne .L16f408
.L16f403:
	mov r14d, ebx
	jmp .L16f41e
.L16f408:
	vucomiss xmm0, dword ptr [rip + int_240a00]
	jbe .L16f41e
	mov rdi, r15
	call is_entity_in_vehicle
	test eax, eax
	je .L16f403
.L16f41e:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_weapon_allowed_for_effect, . - get_weapon_allowed_for_effect
.endif

// Returns the flag byte of a weapon from the item table.
.ifndef FROM_C_get_weapon_type_flags
	.section .text.get_weapon_type_flags,"ax",@progbits
	.globl get_weapon_type_flags
	.type get_weapon_type_flags,@function
get_weapon_type_flags:
	push 16
	pop rax
	xor ecx, ecx
	lea rdx, [rip + data_26f930]
.L16f438:
	cmp rcx, 3108
	je .L16f451
	cmp dword ptr [rcx + rdx], edi
	jne .L16f44b
	movzx eax, byte ptr [rcx + rdx + 25]
.L16f44b:
	add rcx, 28
	jmp .L16f438
.L16f451:
	cmp edi, 1435859023
	push 16
	pop rcx
	cmove eax, ecx
	test edi, edi
	cmove eax, ecx
	cmp edi, 2725352035
	cmove eax, ecx
	ret
	.size get_weapon_type_flags, . - get_weapon_type_flags
.endif

// Finds the ped the weapon editor should work on.
.ifndef FROM_C_resolve_weapon_editor_target
	.section .text.resolve_weapon_editor_target,"ax",@progbits
	.globl resolve_weapon_editor_target
	.type resolve_weapon_editor_target,@function
resolve_weapon_editor_target:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov eax, dword ptr [rip + weapon_editor_target_kind]
	mov r14d, esi
	mov rbx, rdi
	test esi, esi
	jns .L16f4a1
	test eax, eax
	jne .L16f4a1
	lea rsi, [rbp - 36]
	mov rdi, rbx
	call get_player_position
	mov r14d, eax
	jmp .L16f53a
.L16f4a1:
	mov eax, dword ptr [rip + weapon_editor_target_kind]
	test r14d, r14d
	jns .L16f4f3
	cmp eax, 2
	jne .L16f4f3
	mov r14d, dword ptr [rip + weapon_editor_player_choice]
	test r14d, r14d
	jle .L16f4c2
	dec r14d
	jmp .L16f4ec
.L16f4c2:
	xor r15d, r15d
	push 49
	pop r14
.L16f4c9:
	cmp r15d, 49
	je .L16f4ec
	mov edi, r15d
	call get_bodyguard_slot
	mov rdi, rax
	call get_entity_from_handle
	test rax, rax
	jne .L16f4e9
	inc r15d
	jmp .L16f4c9
.L16f4e9:
	mov r14d, r15d
.L16f4ec:
	mov dword ptr [rip + int_2f24e0], r14d
.L16f4f3:
	test r14d, r14d
	js .L16f502
	mov edi, r14d
	call get_bodyguard_slot
	jmp .L16f50a
.L16f502:
	push -1
	pop rdi
	call get_bodyguard_handle
.L16f50a:
	mov r15, rax
	xor r14d, r14d
	test rax, rax
	je .L16f53a
	mov rdi, r15
	call get_entity_from_handle
	test rax, rax
	je .L16f53a
	cmp byte ptr [rax + 48], 3
	jne .L16f53a
	mov rax, qword ptr [r15]
	mov qword ptr [rbx], rax
	mov rax, qword ptr [r15 + 8]
	mov qword ptr [rbx + 8], rax
	push 1
	pop r14
.L16f53a:
	mov eax, r14d
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size resolve_weapon_editor_target, . - resolve_weapon_editor_target
.endif

// Gives the next queued weapon attachment or finish and verifies it.
.ifndef FROM_C_apply_next_weapon_mod
	.section .text.apply_next_weapon_mod,"ax",@progbits
	.globl apply_next_weapon_mod
	.type apply_next_weapon_mod,@function
apply_next_weapon_mod:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov eax, dword ptr [rip + weapon_mod_queue]
	cmp eax, 1
	jne .L16f675
	movsxd rcx, dword ptr [rip + weapons_data_2f2414]
	cmp ecx, dword ptr [rip + weapon_mod_queue_counts]
	jge .L16f675
	lea rax, [rip + weapon_mod_queue]
	mov rdi, qword ptr [rip + weapon_editor_data]
	movzx edx, byte ptr [rcx + rax + 152]
	mov ebx, dword ptr [rax + 4*rcx + 24]
	shl edx, 5
	lea r13, [rdi + rdx + 56]
	add rdi, 32
	mov al, byte ptr [r13 + 30]
	mov esi, dword ptr [r13]
	mov byte ptr [rbp - 41], al
	call count_slot_mod_options
	mov ecx, eax
	lea r15, [rip + found_mod_record]
	xor r12d, r12d
	mov dword ptr [rbp - 56], eax
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 52], 0
	sar ecx, 31
	andn r14d, ecx, eax
.L16f5d9:
	cmp r14d, r12d
	je .L16f6d1
	mov rdi, qword ptr [rip + weapon_editor_data]
	mov esi, dword ptr [r13]
	mov edx, r12d
	mov rcx, r15
	add rdi, 32
	vzeroupper
	call get_slot_mod_option
	test eax, eax
	je .L16f66d
	test rbx, rbx
	je .L16f638
	cmp dword ptr [rip + weapons_int_2f2610], ebx
	jne .L16f638
	vmovups ymm0, ymmword ptr [rip + weapons_block_2f2620]
	vmovups ymm1, ymmword ptr [rip + found_mod_record]
	vmovups ymmword ptr [rip + weapons_block_2f25a0], ymm0
	vmovups ymmword ptr [rip + weapons_block_2f2580], ymm1
	push 1
	pop rax
	mov dword ptr [rbp - 52], eax
	jmp .L16f66d
.L16f638:
	cmp byte ptr [rbp - 41], 0
	je .L16f647
	test byte ptr [rip + weapons_data_2f2628], 1
	je .L16f66d
.L16f647:
	vmovups ymm0, ymmword ptr [rip + weapons_block_2f2620]
	vmovups ymm1, ymmword ptr [rip + found_mod_record]
	vmovups ymmword ptr [rip + weapons_block_2f25e0], ymm0
	vmovups ymmword ptr [rip + applying_mod_record], ymm1
	push 1
	pop rax
	mov dword ptr [rbp - 48], eax
.L16f66d:
	inc r12d
	jmp .L16f5d9
.L16f675:
	mov rcx, qword ptr [rdi]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x7d,0x1a,0x05,0x5f,0x1d,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x7d,0x1a,0x05,0xc9,0x1d,0x0d,0x00
.endif
	mov qword ptr [rbp - 128], rcx
	mov rdx, qword ptr [rdi + 8]
	mov qword ptr [rbp - 120], rdx
	vmovups ymmword ptr [rbp - 112], ymm0
	mov qword ptr [rbp - 80], 1
	and qword ptr [rbp - 72], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 160], ymm0
	cmp eax, 4
	je .L16f76f
	cmp eax, 3
	je .L16f71b
	cmp eax, 1
	jne .L16f90c
	mov dword ptr [rip + weapon_mod_queue], 3
	jmp .L16f75e
.L16f6d1:
	cmp byte ptr [rbp - 41], 0
	mov edx, dword ptr [rbp - 48]
	sete al
	test edx, edx
	setne cl
	test al, cl
	je .L16f815
	cmp dword ptr [rip + weapons_int_2f2418], 1
	je .L16f8bb
	mov dword ptr [rip + weapons_int_2f2418], 1
	lea rdi, [rip + applying_mod_record]
	xor esi, esi
	xor edx, edx
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + weapon_mod_applied_at], eax
	jmp .L16f8af
.L16f71b:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + weapon_mod_applied_at]
	cmp eax, 3
	jb .L16f90c
	mov eax, 2725352035
	lea rsi, [rbp - 128]
	mov qword ptr [rsi + 16], rax
	push 8
	pop rdx
	lea rcx, [rbp - 160]
	mov edi, NATIVE_SET_CURRENT_PED_WEAPON
	vzeroupper
	call call_native_guarded
	mov dword ptr [rip + weapon_mod_queue], 4
.L16f75e:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + weapon_mod_applied_at], eax
	jmp .L16f90c
.L16f76f:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + weapon_mod_applied_at]
	xor esi, esi
	cmp dword ptr [rip + is_frame_rate_high], 0
	setne sil
	lea esi, [8*rsi + 8]
	cmp eax, esi
	jbe .L16f90c
	lea rsi, [rbp - 192]
	mov qword ptr [rsi], rcx
	mov qword ptr [rsi + 8], rdx
	mov qword ptr [rsi + 16], 1
	push 3
	pop rbx
	lea r14, [rbp - 160]
	mov edi, NATIVE_SET_ALLOW_ANY_WEAPON_DROP
	mov edx, ebx
	mov rcx, r14
	vzeroupper
	call call_native_guarded
	mov rax, qword ptr [rip + weapon_editor_data]
	lea rsi, [rbp - 128]
	mov eax, dword ptr [rax + 4]
	mov qword ptr [rsi + 16], rax
	push 8
	pop rdx
	mov edi, NATIVE_SET_CURRENT_PED_WEAPON
	mov rcx, r14
	call call_native_guarded
	call refresh_fitted_mods
	and dword ptr [rip + weapon_mod_queue], 0
	mov edi, ebx
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + weapon_mod_applied_at], eax
	inc dword ptr [rip + game_native_call_count]
	call play_ui_sound
	jmp .L16f90c
.L16f815:
	test rbx, rbx
	sete al
	cmp dword ptr [rbp - 52], 0
	setne cl
	or cl, al
	je .L16f888
	test edx, edx
	je .L16f83b
	lea rdi, [rip + applying_mod_record]
	xor esi, esi
	vzeroupper
	call send_weapon_mod_request
.L16f83b:
	test rbx, rbx
	je .L16f85b
	test byte ptr [rip + weapons_data_2f25a8], 1
	jne .L16f85b
	lea rdi, [rip + weapons_block_2f2580]
	push 1
	pop rsi
	vzeroupper
	call send_weapon_mod_request
.L16f85b:
	mov rsi, qword ptr [r13 + 16]
	mov ecx, dword ptr [rbp - 56]
	lea rdi, [rip + aWedSXDInTheSlo]
	mov rdx, rbx
	xor eax, eax
	vzeroupper
	call write_log_line
	inc dword ptr [rip + weapons_data_2f2414]
	and dword ptr [rip + weapons_int_2f2418], 0
	jmp .L16f90c
.L16f888:
	cmp dword ptr [rip + weapons_int_2f2418], 2
	je .L16f8bb
	mov dword ptr [rip + weapons_int_2f2418], 2
	xor edi, edi
	mov esi, ebx
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + weapon_mod_applied_at], eax
	mov edx, dword ptr [r13]
.L16f8af:
	vzeroupper
	call add_or_take_weapon_mod
	test eax, eax
	je .L16f8ce
.L16f8bb:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + weapon_mod_applied_at]
	cmp eax, 151
	jb .L16f90c
.L16f8ce:
	mov rsi, qword ptr [r13 + 16]
	mov ecx, dword ptr [rip + weapons_int_2f2418]
	lea rdi, [rip + aWedSXFailedSen]
	mov rdx, rbx
	xor eax, eax
	vzeroupper
	call write_log_line
	inc dword ptr [rip + weapons_data_2f2414]
	and dword ptr [rip + weapons_int_2f2418], 0
	mov eax, dword ptr [rip + int_2f241c]
	lea ecx, [rax + 1]
	mov dword ptr [rip + int_2f241c], ecx
	test eax, eax
	je .L16f921
.L16f90c:
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L16f921:
	lea rbx, [rip + aTheGameRefused_2]
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp show_refusal_message
	.size apply_next_weapon_mod, . - apply_next_weapon_mod
.endif

// Reads the current weapon and lists its attachment slots and what is fitted.
.ifndef FROM_C_build_weapon_mod_slots
	.section .text.build_weapon_mod_slots,"ax",@progbits
	.globl build_weapon_mod_slots
	.type build_weapon_mod_slots,@function
build_weapon_mod_slots:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov r14, rdi
	call get_entity_from_handle
	mov edi, GAME_E0DBCB0
	mov rbx, rax
	call read_game_global_pointer
	cmp rbx, rax
	je .L16f991
	mov rdi, r14
	call get_ped_weapon_inventory
	jmp .L16f996
.L16f991:
	call get_player_inventory
.L16f996:
	vmovups xmm0, xmmword ptr [r14]
	mov rbx, rax
	mov rax, qword ptr [rip + weapon_editor_data]
	mov rdi, r14
	lea rcx, [rax + 16]
	vmovaps xmmword ptr [rbp - 144], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 128], rcx
	vmovups xmmword ptr [rbp - 120], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 176], ymm0
	or dword ptr [rax], -1
	and dword ptr [rax + 48], 0
	vzeroupper
	call get_vehicle_ped_is_in
	mov rcx, qword ptr [rip + weapon_editor_data]
	mov dword ptr [rcx + 4], eax
	test rbx, rbx
	je .L16feb6
	cmp eax, 2725352035
	je .L16feb6
	test eax, eax
	je .L16feb6
	cmp eax, 1435859023
	je .L16feb6
	lea rsi, [rbp - 144]
	push 5
	pop rdx
	lea r14, [rbp - 176]
	mov edi, NATIVE_GET_PED_WEAPON_GUID_AT_ATTACH_POINT
	mov rcx, r14
	call call_native_guarded
	test byte ptr [r14], 1
	je .L16feb6
	mov eax, dword ptr [rbx + 8]
	mov rcx, qword ptr [rip + weapon_editor_data]
	mov dword ptr [rcx + 12], eax
	mov edi, dword ptr [rcx + 4]
	call find_record_by_hash
	xor esi, esi
	test rax, rax
	je .L16fa64
	movzx ecx, word ptr [rax + 32]
	cmp cx, 8
	push 8
	pop rdx
	cmovb edx, ecx
	movzx ecx, dx
	jmp .L16fa66
.L16fa64:
	xor ecx, ecx
.L16fa66:
	push 4
	pop rdx
	xor edi, edi
.L16fa6b:
	cmp rdi, rcx
	jae .L16fa90
	test esi, esi
	jne .L16fa90
	mov r8, qword ptr [rax + 24]
	xor esi, esi
	cmp word ptr [r8 + rdx], -1
	jne .L16fa87
	mov esi, dword ptr [r8 + rdx - 4]
.L16fa87:
	inc rdi
	add rdx, 12
	jmp .L16fa6b
.L16fa90:
	test esi, esi
	je .L16feb6
	mov rdi, qword ptr [rip + weapon_editor_data]
	lea rdx, [rip + weapons_block_2f2650]
	add rdi, 16
	call find_fitted_slot_mod
	mov rcx, qword ptr [rip + weapon_editor_data]
	mov dword ptr [rcx + 8], eax
	test eax, eax
	je .L16feb6
	vmovaps xmm0, xmmword ptr [rip + weapons_block_2f2650]
	mov edi, eax
	vmovups xmmword ptr [rcx + 32], xmm0
	call find_record_by_hash
	xor esi, esi
	test rax, rax
	je .L16fae2
	mov rcx, qword ptr [rax + 24]
	jmp .L16fae4
.L16fae2:
	xor ecx, ecx
.L16fae4:
	lea rdx, [rcx - 65536]
	shr rdx, 16
	cmp rdx, 2147483646
	ja .L16fb09
	movzx eax, word ptr [rax + 32]
	cmp ax, 40
	push 40
	pop rdx
	cmovb edx, eax
	movzx esi, dx
.L16fb09:
	mov rax, qword ptr [rip + weapon_editor_data]
	mov qword ptr [rbp - 56], rsi
	mov esi, esi
	xor edi, edi
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 96], rsi
	imul rsi, rsi, 12
	lea rdx, [rax + 87]
.L16fb28:
	cmp rsi, rdi
	je .L16fb56
	cmp word ptr [rcx + rdi + 4], -1
	mov r8d, dword ptr [rcx + rdi]
	mov dword ptr [rdx - 31], r8d
	vmovups xmmword ptr [rdx - 27], xmm0
	vmovups xmmword ptr [rdx - 17], xmm0
	sete byte ptr [rdx - 1]
	mov byte ptr [rdx], 0
	add rdx, 32
	add rdi, 12
	jmp .L16fb28
.L16fb56:
	mov rcx, qword ptr [rbp - 56]
	mov dword ptr [rax + 48], ecx
	call refresh_fitted_mods
	push -1
	pop rax
	mov r14, qword ptr [rip + weapon_editor_data]
	lea rcx, [rip + data_26f930]
	xor edx, edx
	mov esi, eax
.L16fb77:
	cmp rdx, 110
	ja .L16fb95
	test esi, esi
	jns .L16fb95
	mov esi, dword ptr [rcx]
	cmp esi, dword ptr [r14 + 4]
	mov esi, eax
	cmove esi, edx
	inc rdx
	add rcx, 28
	jmp .L16fb77
.L16fb95:
	mov dword ptr [rbp - 48], 0
	test esi, esi
	js .L16fbe7
	mov eax, esi
	lea rcx, [rip + weapons_data_27b9e0]
	movzx ebx, byte ptr [rax + rcx]
	cmp rbx, 44
	ja .L16fbe7
	lea rsi, [rip + aSlotidWeaponmo]
	xor edi, edi
	call hash_string_append
	lea rcx, [rip + weapons_data_27ba50]
	mov edi, eax
	movsxd rsi, dword ptr [rcx + 4*rbx]
	add rsi, rcx
	call hash_string_append
	lea rsi, [rip + data_25d5ad]
	mov edi, eax
	call hash_string_append
	mov dword ptr [rbp - 48], eax
.L16fbe7:
	mov eax, dword ptr [r14 + 48]
	add r14, 56
	lea rdx, [rip + weapons_data_27bc70]
	lea rsi, [rip + weapons_data_27bb04]
	mov qword ptr [rbp - 80], r14
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	mov qword ptr [rbp - 88], rax
	xor eax, eax
.L16fc11:
	cmp rax, qword ptr [rbp - 88]
	je .L16fd50
	mov qword ptr [rbp - 104], rax
	shl rax, 5
	lea rcx, [rip + aSignature]
	mov word ptr [r14 + rax + 26], 51203
	mov qword ptr [r14 + rax + 16], rcx
	mov byte ptr [r14 + rax + 28], 1
	lea rbx, [r14 + rax]
	mov cl, -56
	mov r14d, dword ptr [r14 + rax]
	xor eax, eax
.L16fc49:
	cmp rax, 18
	je .L16fc77
	cmp dword ptr [rdx + 8*rax], r14d
	jne .L16fc72
	mov cl, byte ptr [rdx + 8*rax + 4]
	mov byte ptr [rbx + 26], cl
	movzx ecx, byte ptr [rdx + 8*rax + 5]
	movsxd rcx, dword ptr [rsi + 4*rcx]
	add rcx, rsi
	mov qword ptr [rbx + 16], rcx
	lea ecx, [rax + 100]
	mov byte ptr [rbx + 27], cl
.L16fc72:
	inc rax
	jmp .L16fc49
.L16fc77:
	cmp dword ptr [rbp - 48], 0
	je .L16fd32
	xor r13d, r13d
	xor r15d, r15d
.L16fc87:
	cmp cl, -56
	jne .L16fd32
	cmp r15, 33
	jae .L16fd32
	lea rax, [rip + weapons_data_27bb34]
	mov edi, dword ptr [rbp - 48]
	movsxd rsi, dword ptr [r13 + rax]
	add rsi, rax
	call hash_string_append
	mov edi, eax
	mov r12d, eax
	call finish_joaat_hash
	cmp eax, r14d
	je .L16fcdd
	mov edi, r12d
	lea rsi, [rip + aDefault]
	call hash_string_append
	mov edi, eax
	call finish_joaat_hash
	mov cl, -56
	cmp eax, r14d
	jne .L16fd26
.L16fcdd:
	mov byte ptr [rbx + 26], 0
	lea rcx, [rip + weapons_data_27bbb8]
	movsxd rax, dword ptr [r13 + rcx]
	add rax, rcx
	mov ecx, 669259789
	mov qword ptr [rbx + 16], rax
	mov byte ptr [rbx + 27], r15b
	lea rax, [rip + weapons_data_27bc40]
	mov al, byte ptr [r15 + rax]
	and al, 7
	mov byte ptr [rbx + 29], al
	xor eax, eax
	bt rcx, r15
	setb al
	cmp dword ptr [rbx + 4], 0
	push 1
	pop rcx
	cmove eax, ecx
	mov ecx, r15d
	mov byte ptr [rbx + 28], al
.L16fd26:
	inc r15
	add r13, 4
	jmp .L16fc87
.L16fd32:
	mov rax, qword ptr [rbp - 104]
	mov r14, qword ptr [rbp - 80]
	lea rdx, [rip + weapons_data_27bc70]
	lea rsi, [rip + weapons_data_27bb04]
	inc rax
	jmp .L16fc11
.L16fd50:
	push -1
	pop rdi
	call build_weapon_mod_options
	mov rax, qword ptr [rip + weapon_editor_data]
	xor edx, edx
	movabs rsi, -4294967296
	xor r8d, r8d
	lea rcx, [rax + 56]
.L16fd72:
	cmp rdx, qword ptr [rbp - 96]
	je .L16fe81
	mov r15, rdx
	shl r15, 5
	mov r9d, dword ptr [rcx + r15 + 20]
	mov r14d, dword ptr [rcx + r15 + 4]
	mov edi, dword ptr [rcx + r15 + 8]
	vmovsd xmm0, qword ptr [rcx + r15]
	mov dword ptr [rbp - 64], r9d
	mov r9, qword ptr [rcx + r15 + 12]
	mov qword ptr [rbp - 72], r9
	movzx r12d, word ptr [rcx + r15 + 29]
	movzx r9d, word ptr [rcx + r15 + 24]
	mov r10b, byte ptr [rcx + r15 + 26]
	mov r11b, byte ptr [rcx + r15 + 27]
	mov bl, byte ptr [rcx + r15 + 28]
	mov word ptr [rbp - 44], r12w
	mov r15b, byte ptr [rcx + r15 + 31]
	mov byte ptr [rbp - 42], r15b
	test r9d, r9d
	je .L16fe79
	cmp r9d, 1
	jne .L16fdf7
	cmp r14d, edi
	setne r14b
	test bl, bl
	setne r15b
	or r15b, r14b
	cmp r15b, 1
	jne .L16fe79
.L16fdf7:
	movsxd r15, r8d
	inc r8d
	mov r12, r15
	mov r14, r15
	shl r12, 5
	shl r14, 32
	add r12, rcx
.L16fe0e:
	sub r15, 1
	jb .L16fe31
	cmp byte ptr [r12 - 5], r11b
	jbe .L16fe31
	vmovups ymm1, ymmword ptr [r12 - 32]
	add r14, rsi
	vmovups ymmword ptr [r12], ymm1
	add r12, -32
	jmp .L16fe0e
.L16fe31:
	sar r14, 27
	vmovlps qword ptr [rcx + r14], xmm0
	mov dword ptr [rcx + r14 + 8], edi
	mov rdi, qword ptr [rbp - 72]
	mov qword ptr [rcx + r14 + 12], rdi
	mov edi, dword ptr [rbp - 64]
	mov dword ptr [rcx + r14 + 20], edi
	mov word ptr [rcx + r14 + 24], r9w
	mov byte ptr [rcx + r14 + 26], r10b
	mov byte ptr [rcx + r14 + 27], r11b
	mov byte ptr [rcx + r14 + 28], bl
	movzx edi, word ptr [rbp - 44]
	mov word ptr [rcx + r14 + 29], di
	mov dil, byte ptr [rbp - 42]
	mov byte ptr [rcx + r14 + 31], dil
.L16fe79:
	inc rdx
	jmp .L16fd72
.L16fe81:
	xor ecx, ecx
	cmp r8d, 1
	mov dword ptr [rax + 48], r8d
	lea rdi, [rip + aWedWhoDSpecXKi]
	setae cl
	lea ecx, [rcx + 2*rcx - 1]
	mov dword ptr [rax], ecx
	movsxd rsi, dword ptr [rip + weapon_editor_target_kind]
	mov edx, dword ptr [rax + 4]
	mov ecx, dword ptr [rax + 8]
	xor eax, eax
	mov r9, qword ptr [rbp - 56]
	vzeroupper
	call write_log_line
.L16feb6:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size build_weapon_mod_slots, . - build_weapon_mod_slots
.endif

// Unsure: queues and gives a component to the held weapon if it lacks it.
.ifndef FROM_C_add_component_to_weapon
	.section .text.add_component_to_weapon,"ax",@progbits
	.globl add_component_to_weapon
	.type add_component_to_weapon,@function
add_component_to_weapon:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r14, rdi
	call get_ped_weapon_inventory
	mov rdi, r14
	mov rbx, rax
	call get_vehicle_ped_is_in
	mov rdx, qword ptr [rip + weapon_component_data]
	vmovups xmm0, xmmword ptr [r14]
	xor r14d, r14d
	mov ecx, dword ptr [rdx + 576]
	mov r13d, ecx
	vmovaps xmmword ptr [rbp - 144], xmm0
	vxorps xmm0, xmm0, xmm0
	and r13d, 7
	vmovups ymmword ptr [rbp - 80], ymm0
	shl r13d, 6
	add r13, rdx
	mov qword ptr [rbp - 128], r13
	vmovups ymmword ptr [rbp - 120], ymm0
	and qword ptr [rbp - 88], 0
	test rbx, rbx
	je .L16fff9
	mov r15d, eax
	cmp eax, 2725352035
	je .L16fff9
	test r15d, r15d
	je .L16fff9
	cmp r15d, 1435859023
	je .L16fff9
	cmp ecx, 7
	jg .L16fff9
	lea rsi, [rbp - 144]
	push 5
	pop rdx
	lea r12, [rbp - 80]
	mov edi, NATIVE_GET_PED_WEAPON_GUID_AT_ATTACH_POINT
	mov rcx, r12
	vzeroupper
	call call_native_guarded
	test byte ptr [r12], 1
	je .L16fff9
	mov dword ptr [r13 + 16], r15d
	vmovaps ymm0, ymmword ptr [rip + block_244b40]
	mov rcx, qword ptr [rip + weapon_component_data]
	mov eax, dword ptr [rbx + 8]
	movsxd rdx, dword ptr [rcx + 576]
	mov dword ptr [rcx + 4*rdx + 512], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	movsxd rdx, dword ptr [rcx + 576]
	lea esi, [rdx + 1]
	add eax, 12
	mov dword ptr [rcx + 576], esi
	lea rsi, [rbp - 144]
	mov dword ptr [rcx + 4*rdx + 544], eax
	vmovups ymmword ptr [rsi + 16], ymm0
	mov qword ptr [rsi + 48], 1
	push 8
	pop rdx
	lea rcx, [rbp - 80]
	mov edi, NATIVE_SET_CURRENT_PED_WEAPON
	vzeroupper
	call call_native_guarded
	push 1
	pop r14
.L16fff9:
	mov eax, r14d
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size add_component_to_weapon, . - add_component_to_weapon
.endif

// Builds the queue of slots to change for one, all or matching items.
.ifndef FROM_C_queue_weapon_mod_changes
	.section .text.queue_weapon_mod_changes,"ax",@progbits
	.globl queue_weapon_mod_changes
	.type queue_weapon_mod_changes,@function
queue_weapon_mod_changes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	and dword ptr [rip + weapons_int_2f2418], 0
	and qword ptr [rip + weapon_mod_queue_counts], 0
	cmp edi, -1
	je .L170080
	mov r12, qword ptr [rip + weapon_editor_data]
	mov ebx, edi
	test edi, edi
	js .L1700b9
	mov r14d, edx
	mov r15d, esi
	lea r13, [r12 + 84]
	xor ebx, ebx
.L17004d:
	movsxd rax, dword ptr [r12 + 48]
	cmp rbx, rax
	jge .L1701a5
	cmp dword ptr [r13 - 28], r15d
	jne .L170077
	test r14d, r14d
	jne .L17006d
	cmp byte ptr [r13], 0
	je .L170077
.L17006d:
	mov edi, ebx
	mov esi, r14d
	call push_weapon_mod_change
.L170077:
	inc rbx
	add r13, 32
	jmp .L17004d
.L170080:
	mov r14, qword ptr [rip + weapon_editor_data]
	xor ebx, ebx
	lea r15, [r14 + 82]
.L17008d:
	movsxd rax, dword ptr [r14 + 48]
	cmp rbx, rax
	jge .L1701a5
	cmp byte ptr [r15], 0
	je .L1700b0
	cmp dword ptr [r15 - 22], 0
	je .L1700b0
	mov edi, ebx
	xor esi, esi
	call push_weapon_mod_change
.L1700b0:
	inc rbx
	add r15, 32
	jmp .L17008d
.L1700b9:
	xor r14d, r14d
	lea r15, [rip + weapon_mod_slot_option_counts]
	xor r13d, r13d
.L1700c6:
	movsxd rax, dword ptr [r12 + 48]
	cmp r13, rax
	jge .L170101
	mov edi, dword ptr [r12 + 8*r14 + 60]
	lea rax, [rip + weapon_mod_slot_selections]
	mov dword ptr [r14 + rax], edi
	test edi, edi
	je .L1700f2
	call get_component_item_hash
	mov r12, qword ptr [rip + weapon_editor_data]
	jmp .L1700f4
.L1700f2:
	xor eax, eax
.L1700f4:
	mov dword ptr [r14 + r15], eax
	inc r13
	add r14, 4
	jmp .L1700c6
.L170101:
	push -2
	pop rdi
	call build_weapon_mod_options
	mov rdi, qword ptr [rip + weapon_editor_data]
	xor r13d, r13d
	lea r15, [rip + weapons_data_27c0f0]
	lea r12, [rip + weapons_data_27c120]
	xor r14d, r14d
	lea r8, [rdi + 56]
	mov qword ptr [rbp - 56], rdi
	mov qword ptr [rbp - 48], r8
.L170130:
	movsxd rax, dword ptr [rdi + 48]
	cmp r14, rax
	jge .L1701a5
	lea rcx, [rip + weapon_mod_slot_selections]
	mov rax, r14
	mov esi, dword ptr [rcx + 4*r14]
	shl rax, 5
	xor ecx, ecx
	add rax, r8
.L170150:
	cmp ebx, -3
	jne .L17017e
	cmp rcx, 13
	jae .L17017e
	mov edx, dword ptr [rax]
	cmp rcx, 5
	ja .L170170
	cmp edx, dword ptr [r15 + 8*rcx]
	jne .L170179
	mov esi, dword ptr [r15 + 8*rcx + 4]
	jmp .L170179
.L170170:
	cmp edx, dword ptr [r12 + 4*rcx - 24]
	cmove esi, r13d
.L170179:
	inc rcx
	jmp .L170150
.L17017e:
	cmp ebx, -3
	jne .L17018b
	cmp byte ptr [rax + 27], -56
	cmove esi, r13d
.L17018b:
	cmp esi, dword ptr [rax + 4]
	je .L1701a0
	mov edi, r14d
	call push_weapon_mod_change
	mov r8, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 56]
.L1701a0:
	inc r14
	jmp .L170130
.L1701a5:
	xor eax, eax
	cmp dword ptr [rip + weapon_mod_queue_counts], 0
	setne al
	mov dword ptr [rip + weapon_mod_queue], eax
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size queue_weapon_mod_changes, . - queue_weapon_mod_changes
.endif

// Sends a request to add or remove an attachment and logs a refusal.
.ifndef FROM_C_add_or_take_weapon_mod
	.section .text.add_or_take_weapon_mod,"ax",@progbits
	.globl add_or_take_weapon_mod
	.type add_or_take_weapon_mod,@function
add_or_take_weapon_mod:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12d, edx
	mov ebx, esi
	mov r14, rdi
	lea r15, [rip + weapon_mod_table]
	push 80
	pop rdx
	mov rdi, r15
	xor esi, esi
	call memset
	lea rdi, [rip + weapon_item_info]
	push 48
	pop rdx
	xor esi, esi
	call memset
	mov dword ptr [rip + int_2f2530], 94815133
	mov dword ptr [rip + int_2f2550], 1
	test r14, r14
	je .L17024d
	lea rax, [rip + data_27b9a0]
	lea rdi, [rip + data_2f2540]
	mov qword ptr [rip + weapon_mod_table], rax
	mov eax, dword ptr [r14 + 16]
	mov dword ptr [rip + int_2f253c], eax
	push 16
	pop rdx
	mov rsi, r14
	call memcpy
	mov r13, qword ptr [rip + weapon_editor_data]
	jmp .L170282
.L17024d:
	mov r13, qword ptr [rip + weapon_editor_data]
	lea rax, [rip + weapons_data_27b9c0]
	lea rdi, [rip + weapons_data_2f2554]
	mov qword ptr [rip + weapon_mod_table], rax
	mov dword ptr [rip + weapons_int_2f254c], ebx
	lea rsi, [r13 + 32]
	push 16
	pop rdx
	call memcpy
	mov dword ptr [rip + weapons_int_2f2564], r12d
.L170282:
	movabs rax, 4294967297
	lea rcx, [rip + weapon_item_info]
	mov qword ptr [rip + long_2eb5d0], rax
	mov dword ptr [rip + int_2eb5d8], 8
	mov qword ptr [rip + long_2eb5f0], r15
	mov edx, dword ptr [r13 + 12]
	and qword ptr [rsp], 0
	push 3
	pop rsi
	mov edi, NATIVE_INVENTORY_VALIDATE_ITEM_LIST
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov r15d, 4294967295
	and r15, rax
	jne .L17036d
	mov rax, qword ptr [rip + weapon_editor_data]
	mov edx, dword ptr [rax + 12]
	and qword ptr [rsp], 0
	push 3
	pop rsi
	push -1
	pop r8
	mov edi, NATIVE_INVENTORY_CREATE_ITEM_COLLECTION_BY_SLOT
	mov ecx, 94815133
	xor r9d, r9d
	call call_native_with_arguments
	cmp rax, 14
	ja .L17036d
	and qword ptr [rsp], 0
	mov r12, rax
	lea rcx, [rip + weapon_mod_table]
	push 3
	pop rsi
	mov edi, NATIVE_INVENTORY_COMPARE_GUIDS
	mov rdx, rax
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	test rax, rax
	js .L170350
	and qword ptr [rsp], 0
	push 3
	pop rsi
	mov edi, NATIVE_INVENTORY_APPLY_ITEM_COLLECTION
	mov rdx, r12
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	push 1
	pop rbx
	jmp .L17039d
.L170350:
	and qword ptr [rsp], 0
	push 3
	pop rsi
	mov edi, NATIVE_INVENTORY_DESTROY_ITEM_COLLECTION
	mov rdx, r12
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
.L17036d:
	test r14, r14
	lea rax, [rip + weapons_data_25a70a]
	lea rsi, [rip + weapons_data_258317]
	cmove rsi, rax
	je .L170388
	mov ebx, dword ptr [r14 + 16]
.L170388:
	mov edx, ebx
	lea rdi, [rip + aWedSXRefusedCh]
	mov rcx, r15
	xor eax, eax
	xor ebx, ebx
	call write_log_line
.L17039d:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size add_or_take_weapon_mod, . - add_or_take_weapon_mod
.endif

// Asks how many attachments fit a slot, at most 32.
.ifndef FROM_C_count_slot_mod_options
	.section .text.count_slot_mod_options,"ax",@progbits
	.globl count_slot_mod_options
	.type count_slot_mod_options,@function
count_slot_mod_options:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	mov rax, qword ptr [rip + weapon_editor_data]
	vxorps xmm0, xmm0, xmm0
	lea rbx, [rbp - 64]
	mov ecx, dword ptr [rax + 12]
	lea rax, [rbp - 32]
	vmovups ymmword ptr [rbx], ymm0
	mov qword ptr [rax], rcx
	mov ecx, esi
	mov qword ptr [rax + 8], rdi
	mov qword ptr [rax + 16], rcx
	push 3
	pop rdx
	mov edi, NATIVE_INVENTORY_GET_CHILDREN_IN_SLOT_COUNT
	mov rsi, rax
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov ecx, dword ptr [rbx]
	cmp ecx, 32
	push 32
	pop rax
	cmovl eax, ecx
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.size count_slot_mod_options, . - count_slot_mod_options
.endif

// Fetches one attachment record for a slot.
.ifndef FROM_C_get_slot_mod_option
	.section .text.get_slot_mod_option,"ax",@progbits
	.globl get_slot_mod_option
	.type get_slot_mod_option,@function
get_slot_mod_option:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 88
	mov rax, qword ptr [rip + weapon_editor_data]
	mov esi, esi
	movsxd rdx, edx
	vxorps xmm0, xmm0, xmm0
	lea rbx, [rbp - 48]
	mov r8d, dword ptr [rax + 12]
	lea rax, [rbp - 96]
	vmovups ymmword ptr [rbx], ymm0
	mov qword ptr [rax], r8
	mov qword ptr [rax + 8], rdi
	mov qword ptr [rax + 16], rsi
	mov qword ptr [rax + 24], rdx
	mov qword ptr [rax + 32], rcx
	vmovups ymmword ptr [rcx + 32], ymm0
	vmovups ymmword ptr [rcx], ymm0
	push 5
	pop rdx
	mov edi, NATIVE_INVENTORY_GET_CHILDREN_IN_SLOT_ITEM
	mov rsi, rax
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov eax, dword ptr [rbx]
	and eax, 1
	add rsp, 88
	pop rbx
	pop rbp
	ret
	.size get_slot_mod_option, . - get_slot_mod_option
.endif

// Unsure: calls a native with the ped, component and reason hash.
.ifndef FROM_C_send_weapon_mod_request
	.section .text.send_weapon_mod_request,"ax",@progbits
	.globl send_weapon_mod_request
	.type send_weapon_mod_request,@function
send_weapon_mod_request:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	vmovups xmm0, xmmword ptr [rdi]
	mov rax, qword ptr [rip + weapon_editor_data]
	lea rcx, [rip + weapons_block_2f2640]
	vmovaps xmmword ptr [rip + weapons_block_2f2640], xmm0
	vxorps xmm0, xmm0, xmm0
	mov edx, dword ptr [rax + 12]
	lea rax, [rbp - 64]
	mov qword ptr [rax], rdx
	mov qword ptr [rax + 8], rcx
	mov ecx, esi
	mov qword ptr [rax + 16], rcx
	lea rcx, [rbp - 32]
	mov qword ptr [rax + 24], 94815133
	vmovups ymmword ptr [rcx], ymm0
	push 4
	pop rdx
	mov edi, NATIVE_INVENTORY_EQUIP_ITEM_WITH_GUID
	mov rsi, rax
	vzeroupper
	call call_native_guarded
	add rsp, 64
	pop rbp
	ret
	.size send_weapon_mod_request, . - send_weapon_mod_request
.endif

// Updates each slot with the component currently fitted.
.ifndef FROM_C_refresh_fitted_mods
	.section .text.refresh_fitted_mods,"ax",@progbits
	.globl refresh_fitted_mods
	.type refresh_fitted_mods,@function
refresh_fitted_mods:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	mov rdi, qword ptr [rip + weapon_editor_data]
	xor r14d, r14d
	lea rbx, [rbp - 96]
	xor r15d, r15d
.L1704ee:
	movsxd rax, dword ptr [rdi + 48]
	cmp r15, rax
	jge .L17051d
	mov esi, dword ptr [rdi + r14 + 56]
	add rdi, 32
	mov rdx, rbx
	call find_fitted_slot_mod
	mov rdi, qword ptr [rip + weapon_editor_data]
	inc r15
	mov dword ptr [rdi + r14 + 60], eax
	add r14, 32
	jmp .L1704ee
.L17051d:
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size refresh_fitted_mods, . - refresh_fitted_mods
.endif

// Returns the component in a slot that is marked as equipped.
.ifndef FROM_C_find_fitted_slot_mod
	.section .text.find_fitted_slot_mod,"ax",@progbits
	.globl find_fitted_slot_mod
	.type find_fitted_slot_mod,@function
find_fitted_slot_mod:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdx
	mov r14d, esi
	mov r15, rdi
	call count_slot_mod_options
	mov ecx, eax
	xor r13d, r13d
	sar ecx, 31
	andn r12d, ecx, eax
.L170551:
	cmp r12d, r13d
	je .L170576
	mov rdi, r15
	mov esi, r14d
	mov edx, r13d
	mov rcx, rbx
	call get_slot_mod_option
	test eax, eax
	je .L170571
	test byte ptr [rbx + 40], 1
	jne .L17057a
.L170571:
	inc r13d
	jmp .L170551
.L170576:
	xor eax, eax
	jmp .L17057d
.L17057a:
	mov eax, dword ptr [rbx + 16]
.L17057d:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_fitted_slot_mod, . - find_fitted_slot_mod
.endif

// Collects and names the available attachments for one or all slots.
.ifndef FROM_C_build_weapon_mod_options
	.section .text.build_weapon_mod_options,"ax",@progbits
	.globl build_weapon_mod_options
	.type build_weapon_mod_options,@function
build_weapon_mod_options:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov qword ptr [rbp - 56], rdi
	mov edi, GAME_E0EDB10
	call read_game_global_pointer
	mov r12, rax
	xor ebx, ebx
	test rax, rax
	je .L1705bc
	mov r15, qword ptr [r12 + 88]
	jmp .L1705bf
.L1705bc:
	xor r15d, r15d
.L1705bf:
	mov rax, qword ptr [rbp - 56]
	test eax, eax
	cmovg ebx, eax
	js .L1705d0
	lea r14d, [rax + 1]
	jmp .L1705db
.L1705d0:
	mov rax, qword ptr [rip + weapon_editor_data]
	mov r14d, dword ptr [rax + 48]
.L1705db:
	mov rdi, r15
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	je .L1705f5
	movzx eax, word ptr [r12 + 96]
	mov qword ptr [rbp - 88], rax
	jmp .L1705fd
.L1705f5:
	mov qword ptr [rbp - 88], 0
.L1705fd:
	mov eax, ebx
	movsxd r8, r14d
	mov qword ptr [rbp - 72], r15
	mov r12, rax
	mov qword ptr [rbp - 112], rax
	lea rax, [4*rax]
	mov qword ptr [rbp - 64], r8
	mov qword ptr [rbp - 104], rax
	shl r12, 5
	xor eax, eax
.L170623:
	cmp rax, qword ptr [rbp - 88]
	je .L1707da
	imul rbx, rax, 104
	mov qword ptr [rbp - 80], rcx
	mov qword ptr [rbp - 96], rax
	mov r13, qword ptr [r15 + rbx + 8]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L1707ca
	movzx eax, word ptr [r13 + 48]
	mov rdx, qword ptr [rbp - 56]
	mov qword ptr [rbp - 120], rax
	add eax, -17
	cmp ax, -16
	jb .L1707ca
	mov r15, qword ptr [r13 + 40]
	mov r8, qword ptr [rbp - 64]
	lea rax, [r15 - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L1707c6
	mov rax, qword ptr [rbp - 72]
	mov edi, dword ptr [rax + rbx]
	xor ebx, ebx
	mov dword ptr [rbp - 44], edi
.L170693:
	cmp rbx, qword ptr [rbp - 120]
	je .L1707c6
	mov r14, qword ptr [rbp - 112]
	xor r13d, r13d
.L1706a4:
	cmp r14, r8
	jge .L1707be
	mov rax, qword ptr [rip + weapon_editor_data]
	mov ecx, dword ptr [r15 + 4*rbx]
	add rax, r12
	cmp ecx, dword ptr [rax + 8*r13 + 56]
	jne .L1707a5
	cmp byte ptr [rax + 8*r13 + 82], 1
	jne .L1706eb
	lea rsi, [rbp - 124]
	call find_component_definition
	mov edi, dword ptr [rbp - 44]
	mov r8, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 56]
	test eax, eax
	jne .L17070b
	jmp .L1707a5
.L1706eb:
	cmp byte ptr [rax + 8*r13 + 83], -56
	jne .L17070b
	call remap_component_hash
	mov edi, dword ptr [rbp - 44]
	mov r8, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 56]
	cmp eax, edi
	je .L1707a5
.L17070b:
	cmp edx, -1
	je .L170761
	cmp edx, -2
	jne .L170778
	mov rax, qword ptr [rip + weapon_editor_data]
	add rax, r12
	cmp byte ptr [rax + 8*r13 + 82], 0
	jne .L1707a5
	cmp byte ptr [rax + 8*r13 + 85], 0
	je .L1707a5
	call get_component_item_hash
	mov rcx, qword ptr [rbp - 104]
	lea rdx, [rip + weapon_mod_slot_option_counts]
	add rcx, r13
	cmp eax, dword ptr [rdx + rcx]
	jbe .L1707b1
	mov edi, dword ptr [rbp - 44]
	mov dword ptr [rdx + rcx], eax
	mov rdx, qword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 64]
	lea rax, [rip + weapon_mod_slot_selections]
	mov dword ptr [rax + rcx], edi
	jmp .L1707a5
.L170761:
	mov rax, qword ptr [rip + weapon_editor_data]
	add rax, r12
	inc word ptr [rax + 8*r13 + 80]
	mov dword ptr [rax + 8*r13 + 64], edi
	jmp .L1707a5
.L170778:
	mov rsi, qword ptr [rbp - 80]
	test edx, edx
	setns al
	cmp esi, 136
	setl cl
	and cl, al
	cmp cl, 1
	jne .L1707a5
	mov rax, qword ptr [rip + weapon_mod_option_list]
	movsxd rcx, esi
	inc esi
	mov qword ptr [rbp - 80], rsi
	mov dword ptr [rax + 4*rcx + 12], edi
.L1707a5:
	inc r14
	add r13, 4
	jmp .L1706a4
.L1707b1:
	mov rdx, qword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 64]
	mov edi, dword ptr [rbp - 44]
	jmp .L1707a5
.L1707be:
	inc rbx
	jmp .L170693
.L1707c6:
	mov r15, qword ptr [rbp - 72]
.L1707ca:
	mov rax, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 80]
	inc rax
	jmp .L170623
.L1707da:
	mov eax, ecx
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size build_weapon_mod_options, . - build_weapon_mod_options
.endif

// Binary searches component definitions and returns the bank item hash.
.ifndef FROM_C_get_component_item_hash
	.section .text.get_component_item_hash,"ax",@progbits
	.globl get_component_item_hash
	.type get_component_item_hash,@function
get_component_item_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, edi
	mov edi, GAME_E0F0030
	call read_game_global_pointer
	mov r15, rax
	test rax, rax
	je .L17082e
	mov rbx, qword ptr [r15 + 48]
	jmp .L170830
.L17082e:
	xor ebx, ebx
.L170830:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L170845
	movzx ecx, word ptr [r15 + 56]
	dec ecx
	jmp .L170848
.L170845:
	push -1
	pop rcx
.L170848:
	xor eax, eax
	xor edx, edx
.L17084c:
	cmp edx, ecx
	jg .L1708b8
	lea esi, [rdx + rcx]
	sar esi
	movsxd rdi, esi
	imul r15, rdi, 40
	mov edi, dword ptr [rbx + r15]
	cmp edi, r14d
	je .L170873
	ja .L17086d
	inc esi
	mov edx, esi
	jmp .L17084c
.L17086d:
	dec esi
	mov ecx, esi
	jmp .L17084c
.L170873:
	mov r14, qword ptr [rbx + r15 + 24]
	mov rdi, r14
	call is_valid_pointer
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L170897
	cmp word ptr [rbx + r15 + 32], 0
	je .L170897
	mov rcx, qword ptr [r14 + 16]
	jmp .L170899
.L170897:
	xor ecx, ecx
.L170899:
	lea rdx, [rcx - 65536]
	shr rdx, 16
	cmp rdx, 2147483646
	ja .L1708b8
	cmp dword ptr [rcx], 2084597891
	jne .L1708b8
	mov eax, dword ptr [rcx + 4]
.L1708b8:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_component_item_hash, . - get_component_item_hash
.endif

// Binary searches the component definition table by hash.
.ifndef FROM_C_find_component_definition
	.section .text.find_component_definition,"ax",@progbits
	.globl find_component_definition
	.type find_component_definition,@function
find_component_definition:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, edi
	mov edi, GAME_E0EDB10
	mov rbx, rsi
	call read_game_global_pointer
	test rax, rax
	je .L1708fc
	mov rcx, qword ptr [rax + 272]
	and dword ptr [rbx], 0
	test rcx, rcx
	je .L1708ff
	movzx edx, word ptr [rax + 280]
	dec edx
	jmp .L170904
.L1708fc:
	and dword ptr [rbx], 0
.L1708ff:
	push -1
	pop rdx
	xor ecx, ecx
.L170904:
	xor edi, edi
	push 16
	pop rsi
	xor eax, eax
.L17090b:
	cmp edi, edx
	jg .L1709a4
	lea r9d, [rdi + rdx]
	sar r9d
	movsxd r8, r9d
	imul r10, r8, 48
	mov r8d, dword ptr [rcx + r10]
	cmp r8d, r14d
	jne .L170986
	mov r9, qword ptr [rcx + r10 + 16]
	mov r10d, dword ptr [rcx + r10 + 24]
	cmp r10w, 16
	cmovae r10d, esi
	xor r11d, r11d
	movzx r10d, r10w
.L170944:
	test r9, r9
	je .L17099b
	cmp r11d, r10d
	jae .L17099b
	cmp word ptr [r9 + 16], 0
	je .L17097d
	mov r15d, dword ptr [r9]
	cmp r15d, 14460646
	je .L170973
	cmp r15d, 1930979378
	jne .L17097d
	mov rax, qword ptr [r9 + 8]
	mov eax, dword ptr [rax]
	jmp .L17097d
.L170973:
	mov r15, qword ptr [r9 + 8]
	mov r15d, dword ptr [r15]
	mov dword ptr [rbx], r15d
.L17097d:
	inc r11d
	add r9, 24
	jmp .L170944
.L170986:
	lea r10d, [r9 - 1]
	inc r9d
	cmp r14d, r8d
	cmovb r9d, edi
	cmovb edx, r10d
	mov edi, r9d
.L17099b:
	cmp r8d, r14d
	jne .L17090b
.L1709a4:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size find_component_definition, . - find_component_definition
.endif

// Replaces a hash using a 120 pair table.
.ifndef FROM_C_remap_component_hash
	.section .text.remap_component_hash,"ax",@progbits
	.globl remap_component_hash
	.type remap_component_hash,@function
remap_component_hash:
	mov eax, edi
	xor edx, edx
	lea rcx, [rip + weapons_data_27bd00]
.L1709ba:
	cmp rdx, 120
	je .L1709d0
	lea rsi, [rdx + 1]
	cmp dword ptr [rcx + 8*rdx], eax
	mov rdx, rsi
	jne .L1709ba
	mov eax, dword ptr [rcx + 8*rsi - 4]
.L1709d0:
	ret
	.size remap_component_hash, . - remap_component_hash
.endif

// Builds a readable name for an optic reticle material and tint.
.ifndef FROM_C_name_optic_reticle_tint
	.section .text.name_optic_reticle_tint,"ax",@progbits
	.globl name_optic_reticle_tint
	.type name_optic_reticle_tint,@function
name_optic_reticle_tint:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r12d, edx
	mov r14, rsi
	mov rbx, rdi
	xor eax, eax
	lea rcx, [rip + weapons_data_27c0c0]
.L1709f4:
	cmp rax, 12
	je .L170a37
	lea rdx, [rax + 4]
	cmp dword ptr [rax + rcx], r12d
	mov rax, rdx
	jne .L1709f4
	lea rax, [rip + weapons_data_27c0cc]
	movsxd rdi, dword ptr [rdx + rax - 4]
	add rdi, rax
	call translate_text
	mov rdi, rbx
	mov rsi, r14
	mov rdx, rax
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp copy_utf8_string
.L170a37:
	lea rsi, [rip + aWeapondecoMate]
	xor edi, edi
	xor r15d, r15d
	call hash_string_append
	lea rcx, [rip + weapons_pointer_225220]
	mov qword ptr [rbp - 56], rbx
	mov qword ptr [rbp - 72], r14
	mov dword ptr [rbp - 44], eax
.L170a5a:
	cmp r15, 9
	je .L170b70
	mov r13, qword ptr [rcx + 8*r15]
	mov edi, eax
	mov qword ptr [rbp - 64], r15
	mov rsi, r13
	call hash_string_append
	mov edi, eax
	lea rsi, [rip + aTint]
	call hash_string_append
	mov r14d, eax
	xor ebx, ebx
.L170a89:
	cmp rbx, 48
	je .L170ab7
	lea rax, [rip + weapons_pointer_225270]
	mov edi, r14d
	mov r15, qword ptr [rbx + rax]
	mov rsi, r15
	call hash_string_append
	mov edi, eax
	call finish_joaat_hash
	add rbx, 8
	cmp eax, r12d
	jne .L170a89
	jmp .L170aca
.L170ab7:
	mov r15, qword ptr [rbp - 64]
	mov eax, dword ptr [rbp - 44]
	lea rcx, [rip + weapons_pointer_225220]
	inc r15
	jmp .L170a5a
.L170aca:
	cmp qword ptr [rbp - 64], 8
	jne .L170afc
	mov rbx, qword ptr [rbp - 72]
	lea rdi, [rip + aTyroneSDot]
	add rbx, -12
	call translate_text
	mov r14, qword ptr [rbp - 56]
	mov rsi, rbx
	mov rdx, rax
	mov rdi, r14
	call copy_utf8_string
	mov rdi, rax
	jmp .L170b29
.L170afc:
	mov r14, qword ptr [rbp - 56]
	add r13, 2
	lea rdi, [r14 + 2]
.L170b08:
	mov al, byte ptr [r13 - 2]
	cmp al, 95
	je .L170b1b
	mov byte ptr [rdi - 2], al
	inc rdi
	inc r13
	jmp .L170b08
.L170b1b:
	mov byte ptr [rdi - 2], 32
	mov al, byte ptr [r13]
	mov byte ptr [rdi - 1], al
	mov byte ptr [rdi], 0
.L170b29:
	lea rsi, [rip + data_264f0c]
	call append_string
	mov rbx, rax
	mov al, byte ptr [r14]
	cmp al, 97
	jl .L170b44
	add al, -32
	mov byte ptr [r14], al
.L170b44:
	mov rdi, rbx
	mov rsi, r15
	call append_string
	lea rsi, [rip + data_264efd]
	mov rdi, rax
	call append_string
	add byte ptr [rbx], -32
.L170b61:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L170b70:
	xor eax, eax
	jmp .L170b61
	.size name_optic_reticle_tint, . - name_optic_reticle_tint
.endif

// Works out which oil or varnish finish a material hash is.
.ifndef FROM_C_identify_wood_finish
	.section .text.identify_wood_finish,"ax",@progbits
	.globl identify_wood_finish
	.type identify_wood_finish,@function
identify_wood_finish:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14d, edi
	lea rsi, [rip + aWeapondecoMate_0]
	xor edi, edi
	call hash_string_append
	lea rcx, [rip + aOil]
	lea rdi, [rip + aVarnish]
	lea rbx, [rip + weapons_data_27c0d8]
	lea r12, [rbp - 42]
	xor edx, edx
	mov dword ptr [rbp - 48], eax
.L170bb4:
	cmp edx, 2
	je .L170c5c
	mov rsi, rdi
	test edx, edx
	mov edi, eax
	mov qword ptr [rbp - 64], rdx
	cmove rsi, rcx
	call hash_string_append
	xor r13d, r13d
	mov dword ptr [rbp - 52], eax
.L170bd7:
	cmp r13, 3
	je .L170c28
	movsxd rsi, dword ptr [rbx + 4*r13]
	mov edi, eax
	add rsi, rbx
	call hash_string_append
	mov r15d, eax
	mov bl, 50
	mov word ptr [rbp - 42], 49
.L170bf6:
	cmp bl, 55
	je .L170c19
	mov edi, r15d
	mov rsi, r12
	call hash_string_append
	mov edi, eax
	call finish_joaat_hash
	cmp eax, r14d
	je .L170c44
	mov byte ptr [rbp - 42], bl
	inc bl
	jmp .L170bf6
.L170c19:
	mov eax, dword ptr [rbp - 52]
	inc r13
	lea rbx, [rip + weapons_data_27c0d8]
	jmp .L170bd7
.L170c28:
	mov rdx, qword ptr [rbp - 64]
	mov eax, dword ptr [rbp - 48]
	lea rcx, [rip + aOil]
	lea rdi, [rip + aVarnish]
	inc edx
	jmp .L170bb4
.L170c44:
	mov rax, qword ptr [rbp - 64]
	lea eax, [r13 + 4*rax + 1]
.L170c4d:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L170c5c:
	xor eax, eax
	jmp .L170c4d
	.size identify_wood_finish, . - identify_wood_finish
.endif

// Appends a slot and component to the change queue.
.ifndef FROM_C_push_weapon_mod_change
	.section .text.push_weapon_mod_change,"ax",@progbits
	.globl push_weapon_mod_change
	.type push_weapon_mod_change,@function
push_weapon_mod_change:
	movsxd rax, dword ptr [rip + weapon_mod_queue_counts]
	cmp rax, 31
	jg .L170c90
	lea rcx, [rip + weapon_mod_queue]
	mov byte ptr [rax + rcx + 152], dil
	movsxd rax, dword ptr [rip + weapon_mod_queue_counts]
	lea edx, [rax + 1]
	mov dword ptr [rip + weapon_mod_queue_counts], edx
	mov dword ptr [rcx + 4*rax + 24], esi
.L170c90:
	ret
	.size push_weapon_mod_change, . - push_weapon_mod_change
.endif

// Returns a flags address inside the ped's current weapon object.
.ifndef FROM_C_get_weapon_flags_pointer
	.section .text.get_weapon_flags_pointer,"ax",@progbits
	.globl get_weapon_flags_pointer
	.type get_weapon_flags_pointer,@function
get_weapon_flags_pointer:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_8D3E50
	call rax
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	test eax, eax
	je .L1872e5
	mov rbx, qword ptr [rbx + 48]
	jmp .L1872e7
.L1872e5:
	xor ebx, ebx
.L1872e7:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L187344
	mov al, byte ptr [GAME_C54EF60]
	movzx eax, al
	imul rcx, rax, 6
	add rcx, rbx
	add rcx, 24
	je .L187344
	xor eax, eax
	xor edx, edx
.L18730e:
	cmp rdx, 6
	je .L187346
	movzx esi, byte ptr [rcx + rdx]
	inc rdx
	cmp rsi, 29
	ja .L18730e
	mov rbx, qword ptr [rbx + 8*rsi + 160]
	mov rdi, rbx
	call is_valid_pointer
	mov ecx, eax
	add rbx, 1612
	xor eax, eax
	test ecx, ecx
	cmovne rax, rbx
	jmp .L187346
.L187344:
	xor eax, eax
.L187346:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_weapon_flags_pointer, . - get_weapon_flags_pointer
.endif

// Releases held objects and clears three state values.
.ifndef FROM_C_reset_gun_effect_state
	.section .text.reset_gun_effect_state,"ax",@progbits
	.globl reset_gun_effect_state
	.type reset_gun_effect_state,@function
reset_gun_effect_state:
	push rbp
	mov rbp, rsp
	call release_gun_held_entity
	and dword ptr [rip + gun_effect_wait_count], 0
	mov dword ptr [rip + int_2f4be8], 0
	and dword ptr [rip + gun_effect_stage], 0
	pop rbp
	ret
	.size reset_gun_effect_state, . - reset_gun_effect_state
.endif

// Per frame handling of the gun modes, loadout and entity info.
.ifndef FROM_C_update_weapon_effects
	.section .text.update_weapon_effects,"ax",@progbits
	.globl update_weapon_effects
	.type update_weapon_effects,@function
update_weapon_effects:
	mov rcx, qword ptr [rip + weapon_shared_state]
	mov eax, dword ptr [rcx + 4]
	or eax, dword ptr [rcx]
	or eax, dword ptr [rcx + 8]
	or eax, dword ptr [rcx + 12]
	or eax, dword ptr [rcx + 16]
	or eax, dword ptr [rcx + 20]
	or eax, dword ptr [rcx + 96]
	or eax, dword ptr [rcx + 44]
	cmp dword ptr [rip + weapons_int_2eb2bc], 0
	jne .L18891c
	and dword ptr [rcx + 28], 0
.L18891c:
	cmp dword ptr [rip + weapons_int_2eb288], 0
	jne .L18892c
	and dword ptr [rcx + 140], 0
.L18892c:
	xor ecx, ecx
	lea rdx, [rip + weapon_effect_toggles]
.L188935:
	cmp rcx, 64
	je .L188944
	or eax, dword ptr [rcx + rdx]
	add rcx, 4
	jmp .L188935
.L188944:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 744
	test eax, eax
	je .L18b810
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 200]
	call get_player_position
	test eax, eax
	je .L18b810
	lea rbx, [rbp - 80]
	mov rdi, rbx
	call get_entity_from_handle
	mov rdi, rbx
	mov qword ptr [rbp - 240], rax
	call is_entity_in_vehicle
	mov rdi, rbx
	mov r15d, eax
	call get_vehicle_ped_is_in
	mov edi, eax
	call get_weapon_type_flags
	cmp dword ptr [rip + is_menu_open], 0
	mov r14d, eax
	jne .L1889e0
	test r15d, r15d
	je .L188daa
	mov edi, NATIVE_IS_PLAYER_FREE_AIMING
	xor esi, esi
	call call_native_one_argument
	test eax, eax
	je .L1889e0
.L1889ca:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rcx, qword ptr [rip + weapon_shared_state]
	or eax, 1
	mov dword ptr [rcx + 136], eax
.L1889e0:
	cmp dword ptr [rip + is_menu_open], 0
	je .L1889ed
.L1889e9:
	xor eax, eax
	jmp .L188a20
.L1889ed:
	mov rax, qword ptr [rip + weapon_shared_state]
	mov eax, dword ptr [rax + 136]
	test eax, eax
	je .L1889e9
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	xor eax, eax
	inc ecx
	cmp dword ptr [rip + is_frame_rate_high], 0
	setne al
	lea eax, [4*rax + 4]
	cmp ecx, eax
	setbe al
.L188a20:
	lea rsi, [rbp - 80]
	mov dword ptr [rbp - 288], eax
	movzx r12d, al
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_SHOOTING
	call call_native_no_result_buffer
	mov ecx, dword ptr [rip + weapons_int_2eb28c]
	mov rbx, qword ptr [rip + weapon_shared_state]
	mov rsi, rax
	mov dword ptr [rbp - 112], r12d
	mov dword ptr [rbp - 48], ecx
	test r12b, r12b
	je .L188a66
	cmp dword ptr [rbx + 24], 0
	sete al
	mov dword ptr [rbp - 448], eax
	jmp .L188a70
.L188a66:
	mov dword ptr [rbp - 448], 0
.L188a70:
	mov eax, dword ptr [rbp - 112]
	mov dword ptr [rbx + 24], eax
	test sil, 1
	jne .L188aa4
	mov eax, dword ptr [rip + is_menu_open]
	or eax, r15d
	jne .L188ad8
	cmp dword ptr [rip + int_2eb2b4], 0
	jne .L188ad8
	mov eax, dword ptr [rip + pressed_pad_buttons]
	shr eax, 9
	test r14b, 19
	sete cl
	test al, cl
	je .L188ad8
.L188aa4:
	cmp dword ptr [rbx + 32], 0
	mov dword ptr [rbx + 32], 1
	sete al
	setne byte ptr [rbp - 184]
	mov dword ptr [rbp - 432], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	or eax, 1
	mov dword ptr [rbx + 148], eax
	mov al, 1
	mov dword ptr [rbp - 224], eax
	jmp .L188af7
.L188ad8:
	and dword ptr [rbx + 32], 0
	mov byte ptr [rbp - 184], 1
	mov dword ptr [rbp - 432], 0
	mov dword ptr [rbp - 224], 0
.L188af7:
	mov ecx, dword ptr [rip + weapons_int_2eb290]
	push 30
	pop r13
	mov eax, dword ptr [rbp - 112]
	mov dword ptr [rbp - 520], r14d
	mov qword ptr [rbp - 96], rsi
	cmp ecx, 1
	je .L188b4a
	mov eax, dword ptr [rip + weapons_int_2eb290]
	cmp eax, 2
	jne .L188b57
	mov eax, dword ptr [rbx + 148]
	test eax, eax
	je .L188b57
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov edx, r13d
	sub ecx, eax
	inc ecx
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 15
	pop rax
	cmove edx, eax
	xor eax, eax
	cmp ecx, edx
	setbe al
.L188b4a:
	test eax, eax
	je .L188b57
	push 1
	pop r14
	xor r12d, r12d
	jmp .L188b62
.L188b57:
	cmp dword ptr [rbx], 0
	je .L188bac
	xor r14d, r14d
	mov r12b, 1
.L188b62:
	push 8
	pop rdi
	call take_button_press
	test eax, eax
	jne .L188bac
	mov eax, 1050253722
	test r12b, r12b
	je .L188b8b
	mov eax, dword ptr [rip + slow_motion_level]
	lea rcx, [rip + data_240c30]
	and eax, 3
	mov eax, dword ptr [rcx + 4*rax]
.L188b8b:
	lea rsi, [rbp - 752]
	mov qword ptr [rsi], rax
	push 1
	pop rdx
	mov edi, NATIVE_SET_TIME_SCALE
	call call_native_no_result_buffer
	mov rbx, qword ptr [rip + weapon_shared_state]
	mov dword ptr [rbx], r14d
.L188bac:
	cmp dword ptr [rip + weapons_int_2eb294], 0
	setne al
	and al, byte ptr [rbp - 112]
	movzx r14d, al
	cmp dword ptr [rbx + 4], r14d
	je .L188c21
	test r14d, r14d
	je .L188bff
	mov eax, 2253777601
	lea rbx, [rbp - 752]
	mov qword ptr [rbx], rax
	push 1
	pop r12
	mov edi, NATIVE_SET_TIMECYCLE_MODIFIER_BY_HASH
	mov rsi, rbx
	mov edx, r12d
	call call_native_no_result_buffer
	mov qword ptr [rbx], 1065353216
	mov edi, NATIVE_SET_TIMECYCLE_MODIFIER_STRENGTH
	mov rsi, rbx
	mov edx, r12d
	jmp .L188c11
.L188bff:
	cmp dword ptr [rip + is_weapon_particle_effect_on], 0
	jne .L188c16
	mov edi, NATIVE_CLEAR_TIMECYCLE_MODIFIER
	xor esi, esi
	xor edx, edx
.L188c11:
	call call_native_no_result_buffer
.L188c16:
	mov rbx, qword ptr [rip + weapon_shared_state]
	mov dword ptr [rbx + 4], r14d
.L188c21:
	cmp dword ptr [rip + weapons_int_2eb298], 0
	mov eax, dword ptr [rbx + 8]
	je .L188c49
	mov r14d, dword ptr [rbp - 48]
	test eax, eax
	je .L188c55
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	div r13d
	test edx, edx
	je .L188c55
	jmp .L188d01
.L188c49:
	mov r14d, dword ptr [rbp - 48]
	test eax, eax
	je .L188d01
.L188c55:
	vmovaps xmm0, xmmword ptr [rbp - 80]
	lea rbx, [rbp - 368]
	xor eax, eax
	vmovaps xmmword ptr [rbx], xmm0
	vxorps xmm0, xmm0, xmm0
	cmp dword ptr [rip + weapons_int_2eb298], 0
	sete al
	mov qword ptr [rbx + 16], rax
	vmovups xmmword ptr [rbx + 24], xmm0
	push 5
	pop rdx
	mov edi, NATIVE_SET_PED_CURRENT_WEAPON_VISIBLE
	mov rsi, rbx
	call call_native_no_result_buffer
	mov eax, dword ptr [rip + weapons_int_2eb298]
	mov rcx, qword ptr [rip + weapon_shared_state]
	mov dword ptr [rcx + 8], eax
	cmp qword ptr [rbx + 16], 0
	je .L188d01
	lea rbx, [rbp - 480]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	mov rcx, rbx
	vmovups ymmword ptr [rbx], ymm0
	vzeroupper
	call call_native_guarded
	mov rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L188d01
	mov rdi, rax
	call is_ped_safe_to_use
	test eax, eax
	je .L188d01
	vmovaps xmm0, xmmword ptr [rbp - 480]
	lea rsi, [rbp - 368]
	vmovaps xmmword ptr [rsi], xmm0
	push 5
	pop rdx
	mov edi, NATIVE_SET_PED_CURRENT_WEAPON_VISIBLE
	call call_native_no_result_buffer
.L188d01:
	cmp dword ptr [rip + int_2eb2b4], 0
	je .L188d27
	or r15d, dword ptr [rip + is_menu_open]
	jne .L188d27
	or dword ptr [rip + weapon_effect_flags], 512
	bt dword ptr [rip + pressed_pad_buttons], 9
	jb .L188d7b
.L188d27:
	mov dword ptr [rbp - 272], 0
.L188d31:
	cmp dword ptr [rip + weapons_int_2eb2bc], 0
	push 60
	pop rdx
	push 120
	pop rcx
	je .L188ddc
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp dword ptr [rip + is_frame_rate_high], 0
	cmove ecx, edx
	xor edx, edx
	div ecx
	cmp edx, 11
	jne .L188ddc
	call get_player_inventory
	mov rdi, rax
	call count_parachutes
	mov rcx, qword ptr [rip + weapon_shared_state]
	test eax, eax
	jle .L188dca
	and dword ptr [rcx + 28], 0
	jmp .L188ddc
.L188d7b:
	mov al, 1
	mov dword ptr [rbp - 272], eax
	cmp dword ptr [rip + weapon_effect_switch_pair], 0
	jne .L188d31
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 368]
	vmovaps xmmword ptr [rsi], xmm0
	push 2
	pop rdx
	mov edi, NATIVE_DISABLE_PLAYER_FIRING
	call call_native_no_result_buffer
	jmp .L188d31
.L188daa:
	mov eax, dword ptr [rip + pressed_pad_buttons]
	shr eax, 8
	test r14b, 17
	sete cl
	and cl, al
	cmp cl, 1
	je .L1889ca
	jmp .L1889e0
.L188dca:
	mov eax, dword ptr [rcx + 28]
	cmp eax, 2
	jg .L188ddc
	inc eax
	mov dword ptr [rcx + 28], eax
	call give_parachute
.L188ddc:
	mov rax, qword ptr [rip + weapon_shared_state]
	mov r13d, dword ptr [rax + 44]
	push 6
	pop rdi
	test r13d, r13d
	je .L188f2a
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rax + 72]
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 12
	pop rax
	cmove eax, edi
	cmp ecx, eax
	jb .L188f2a
	lea eax, [r13 - 1]
	inc r13d
	movsxd r14, eax
	lea rax, [rip + data_26f930]
	imul r12, r14, 28
	mov r15, r14
	shl r15, 32
	add r12, rax
.L188e30:
	cmp r14, 110
	jg .L188e85
	lea ebx, [r13 - 2]
	mov rax, qword ptr [rip + weapon_shared_state]
	mov ecx, ebx
	sar ecx, 5
	movsxd rcx, ecx
	mov eax, dword ptr [rax + 4*rcx + 56]
	bt eax, ebx
	jae .L188e63
	mov esi, dword ptr [r12]
	lea rdi, [rbp - 80]
	call is_entity_query_true
	test eax, eax
	je .L188e7c
.L188e63:
	mov eax, 2253777601
	inc r14
	inc r13d
	add r12, 28
	lea r15, [rax + r15 + 2041189695]
	jmp .L188e30
.L188e7c:
	cmp dword ptr [rip + game_blocking_state_flags], 0
	je .L188ee7
.L188e85:
	mov r14, qword ptr [rip + weapon_shared_state]
	lea rbx, [rip + weapons_data_2f5160]
	lea rsi, [rip + weapons_data_2f519f]
	lea rdx, [rip + aLoadoutRestore]
	xor eax, eax
	mov rdi, rbx
	mov ecx, dword ptr [r14 + 48]
	call format_string
	mov byte ptr [rax], 0
	and dword ptr [r14 + 44], 0
	mov rdi, rbx
	call set_game_text_translated
	cmp dword ptr [rip + game_blocking_state_flags], 0
	je .L188edd
	mov edi, dword ptr [rip + game_blocking_state_flags]
	call get_blocked_reason_text
	mov rdi, rax
	call show_refusal_message
	jmp .L188f23
.L188edd:
	push 3
	pop rdi
	call play_ui_sound
	jmp .L188f23
.L188ee7:
	sar r15, 32
	lea rcx, [rip + data_26f930]
	mov esi, 250
	imul rax, r15, 28
	mov edi, dword ptr [rax + rcx]
	call get_ammo_to_add
	mov edi, ebx
	mov esi, eax
	call give_weapon_by_index
	mov rcx, qword ptr [rip + weapon_shared_state]
	add dword ptr [rcx + 48], eax
	mov dword ptr [rcx + 44], r13d
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rcx + 72], eax
.L188f23:
	mov r14d, dword ptr [rbp - 48]
	push 6
	pop rdi
.L188f2a:
	mov r15, qword ptr [rip + weapon_shared_state]
	mov eax, dword ptr [r15 + 96]
	test eax, eax
	je .L188fe1
	mov rdx, qword ptr [rip + data_2e3488]
	mov rcx, qword ptr [rip + current_vehicle_handle]
	mov rsi, rdx
	or rsi, rcx
	je .L188f65
	cmp rcx, qword ptr [r15 + 600]
	jne .L188f87
	cmp rdx, qword ptr [r15 + 608]
	jne .L188f87
.L188f65:
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov edx, 1800
	sub ecx, eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov eax, 900
	cmove edx, eax
	cmp ecx, edx
	jg .L188fd2
	jmp .L188fe1
.L188f87:
	mov eax, dword ptr [r15 + 100]
	lea edx, [rax + 1]
	mov dword ptr [r15 + 100], edx
	xor edx, edx
	div edi
	shl edx, 4
	lea rbx, [r15 + rdx + 504]
	mov rax, qword ptr [rbx + 8]
	or rax, qword ptr [rbx]
	je .L188fc4
	lea rsi, [rbp - 80]
	mov rdi, rbx
	call delete_entity_by_handle_15446a
	mov rcx, qword ptr [rip + current_vehicle_handle]
	mov r15, qword ptr [rip + weapon_shared_state]
.L188fc4:
	mov qword ptr [rbx], rcx
	mov rax, qword ptr [rip + data_2e3488]
	mov qword ptr [rbx + 8], rax
.L188fd2:
	and dword ptr [r15 + 96], 0
	mov eax, dword ptr [r15 + 40]
	mov dword ptr [rip + held_weapon_hash_seen], eax
.L188fe1:
	cmp r14d, 6
	jne .L188fee
	and dword ptr [r15 + 20], 0
	jmp .L188ffd
.L188fee:
	and dword ptr [r15 + 12], 0
	cmp r14d, 12
	jne .L189539
.L188ffd:
	xor ebx, ebx
.L188fff:
	lea rdi, [r15 + 248]
	mov edx, 256
	xor esi, esi
	call memset
	lea rdi, [r15 + 624]
	push 16
	pop rdx
	xor esi, esi
	call memset
	mov sil, 1
.L189026:
	cmp dword ptr [rip + weapons_int_2eb2a4], 0
	jne .L189034
	and dword ptr [r15 + 16], 0
.L189034:
	cmp r14d, 10
	jne .L189068
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [r15 + 156]
	mov ecx, 300
	mov edx, 600
	inc eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	cmove edx, ecx
	cmp eax, edx
	jbe .L189091
	and dword ptr [r15 + 36], 0
	jmp .L189091
.L189068:
	and dword ptr [r15 + 36], 0
	cmp r14d, 13
	jne .L189091
	cmp byte ptr [rbp - 288], 0
	je .L189091
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 15
	pop rcx
	div ecx
	test edx, edx
	sete dil
	jmp .L189098
.L189091:
	or dword ptr [r15 + 52], -1
	xor edi, edi
.L189098:
	test byte ptr [rbp - 96], 1
	jne .L1890aa
	mov dword ptr [rbp - 204], 0
	jmp .L1890c0
.L1890aa:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [r15 + 88]
	cmp eax, 8
	setae al
	mov dword ptr [rbp - 204], eax
.L1890c0:
	test r14d, r14d
	mov ecx, dword ptr [rbp - 224]
	not cl
	sete dl
	mov eax, edx
	or al, byte ptr [rbp - 432]
	or cl, al
	test cl, 1
	je .L1890e1
	xor dl, al
	jmp .L189102
.L1890e1:
	xor edx, edx
	cmp r14d, 9
	je .L189102
	cmp r14d, 12
	je .L189102
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [r15 + 144]
	cmp eax, 8
	setae dl
.L189102:
	cmp dword ptr [rbp - 112], 0
	je .L18912e
	cmp dword ptr [rip + weapons_int_2eb29c], 0
	mov r13b, 1
	jne .L189131
	cmp dword ptr [rip + weapons_int_2eb2a8], 0
	jne .L189131
	cmp dword ptr [rip + weapons_int_2eb2ac], 0
	setne al
	or bl, al
	mov r13d, ebx
	jmp .L189131
.L18912e:
	xor r13d, r13d
.L189131:
	mov eax, dword ptr [rbp - 204]
	mov ecx, eax
	mov eax, dword ptr [rbp - 272]
	or al, r13b
	or cl, dl
	mov r14d, ecx
	or r14b, dil
	or al, r14b
	test al, 1
	jne .L18917b
	cmp dword ptr [r15 + 12], 0
	jne .L18917b
	cmp dword ptr [r15 + 20], 0
	jne .L18917b
	cmp dword ptr [r15 + 16], 0
	jne .L18917b
	cmp dword ptr [r15 + 140], 0
	jne .L18917b
	cmp dword ptr [r15 + 36], 0
	je .L18b810
.L18917b:
	lea rbx, [rbp - 160]
	mov dword ptr [rbp - 544], edi
	mov dword ptr [rbp - 576], esi
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 304]
	mov byte ptr [rbp - 81], cl
	mov dword ptr [rbp - 60], edx
	mov rsi, rbx
	vmovaps xmmword ptr [rbp - 480], xmm0
	call get_camera_position_rotation
	vmovsd xmm1, qword ptr [rbp - 200]
	vmovsd xmm2, qword ptr [rbx]
	vbroadcastss xmm0, dword ptr [rip + int_240034]
	lea rdi, [rbp - 80]
	vfmadd213ps xmm0, xmm2, xmm1
	vmovaps xmmword ptr [rbp - 288], xmm1
	vmovss xmm1, dword ptr [rbx + 8]
	lea rbx, [rbp - 672]
	vmovaps xmmword ptr [rbp - 256], xmm2
	mov rsi, rbx
	vmovaps xmmword ptr [rbp - 592], xmm0
	vmovlps qword ptr [rbp - 392], xmm0
	vmovss xmm0, dword ptr [rbp - 192]
	vmovss dword ptr [rbp - 56], xmm1
	vmovss dword ptr [rbp - 232], xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_23ff64]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x12,0x6e,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x98,0x6e,0x0b,0x00
.endif
	vmovss dword ptr [rbp - 292], xmm0
	vmovss dword ptr [rbp - 384], xmm0
	call get_ped_vehicle
	mov rdi, rbx
	call get_entity_from_handle
	vmovss xmm1, dword ptr [rip + int_24025c]
	vmovaps xmm2, xmmword ptr [rbp - 256]
	mov qword ptr [rbp - 96], rax
	mov rax, qword ptr [rip + weapon_shared_state]
	lea r15, [rbp - 368]
	vmulss xmm0, xmm2, xmm1
	vmovss dword ptr [rbp - 176], xmm0
	vmovshdup xmm0, xmm2
	vmulss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 44], xmm0
	vmovss xmm0, dword ptr [rbp - 56]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x4c,0x6f,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xd2,0x6f,0x0b,0x00
.endif
	vmovshdup xmm0, xmmword ptr [rbp - 288]
	vmovaps xmmword ptr [rbp - 256], xmm0
	vmovss dword ptr [rbp - 56], xmm1
	push 1
	pop rbx
.L1892a0:
	cmp dword ptr [rax + 36], 0
	je .L18935e
	mov r12d, dword ptr [rax + 152]
	cmp r12d, dword ptr [rip + spooner_slot_cursor]
	je .L18935e
	and r12d, 31
	shl r12d, 4
	add r12, qword ptr [rip + spawned_entity_handles]
	mov rdi, r12
	call get_entity_from_handle
	test rax, rax
	je .L18934c
	cmp byte ptr [rax + 48], 4
	jne .L18934c
	mov rdi, r12
	mov rsi, r15
	call get_entity_coords
	test eax, eax
	je .L18934c
	vmovss xmm1, dword ptr [rbp - 364]
	vmovss xmm0, dword ptr [rbp - 368]
	vmovss xmm2, dword ptr [rip + int_23fc24]
	vsubss xmm1, xmm1, dword ptr [rbp - 256]
	vsubss xmm0, xmm0, dword ptr [rbp - 288]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm2, xmm1
	jbe .L18934c
	vmovss xmm0, dword ptr [rbp - 176]
	vmovss xmm1, dword ptr [rbp - 44]
	vmovss xmm2, dword ptr [rbp - 56]
	mov rdi, r12
	mov esi, ebx
	call set_entity_velocity
	mov rax, qword ptr [rip + weapon_shared_state]
	dec dword ptr [rax + 36]
.L18934c:
	mov rax, qword ptr [rip + weapon_shared_state]
	inc dword ptr [rax + 152]
	jmp .L1892a0
.L18935e:
	test r13b, r13b
	push 30
	pop r13
	mov r15d, dword ptr [rbp - 448]
	je .L18943b
	cmp dword ptr [rip + weapons_int_2eb29c], 0
	je .L18943b
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rax + 92]
	cmp ecx, 8
	jb .L18943b
	lea rcx, [rbp - 368]
	lea rdi, [rbp - 304]
	lea rsi, [rbp - 160]
	lea r8, [rbp - 380]
	lea r9, [rbp - 80]
	xor edx, edx
	mov dword ptr [rcx], 1065328050
	call find_aimed_ped_bone
	test rax, rax
	je .L18943b
	vmovss xmm0, dword ptr [rbp - 380]
	vmovss xmm1, dword ptr [rbp - 376]
	lea rdi, [rbp - 80]
	vsubss xmm2, xmm0, dword ptr [rbp - 288]
	vsubss xmm0, xmm1, dword ptr [rbp - 256]
	vmovss xmm1, dword ptr [rbp - 372]
	vsubss xmm1, xmm1, dword ptr [rbp - 232]
	vmulss xmm0, xmm0, xmm0
	vfmadd231ss xmm0, xmm2, xmm2
	vfmadd231ss xmm0, xmm1, xmm1
	call get_weapon_allowed_for_effect
	test eax, eax
	je .L18943b
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 392]
	lea rdx, [rbp - 380]
	push 100
	pop r8
	mov ecx, eax
	call shoot_bullet_between_points
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rcx, qword ptr [rip + weapon_shared_state]
	mov dword ptr [rcx + 92], eax
.L18943b:
	test r15b, r15b
	je .L1895cd
	cmp dword ptr [rip + weapons_int_2eb2a8], 0
	je .L1895cd
	lea rcx, [rbp - 128]
	lea rdi, [rbp - 304]
	lea rsi, [rbp - 160]
	lea r8, [rbp - 380]
	lea r9, [rbp - 80]
	xor edx, edx
	mov dword ptr [rcx], 1063675494
	call find_aimed_ped_bone
	test rax, rax
	setne al
	cmp qword ptr [rbp - 240], 0
	setne cl
	and cl, al
	cmp cl, 1
	jne .L1895cd
	vmovss xmm0, dword ptr [rbp - 380]
	vmovss xmm1, dword ptr [rbp - 376]
	vsubss xmm2, xmm0, dword ptr [rbp - 304]
	vmovss xmm0, dword ptr [rbp - 372]
	vsubss xmm1, xmm1, dword ptr [rbp - 300]
	vsubss xmm0, xmm0, dword ptr [rbp - 296]
	vmovaps xmmword ptr [rbp - 288], xmm2
	vmovss dword ptr [rbp - 56], xmm1
	vmovss dword ptr [rbp - 256], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm2, xmm0
	call atan2_approx
	mov rax, qword ptr [rbp - 240]
	vmovss dword ptr [rbp - 176], xmm0
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovss xmm0, dword ptr [rax + 80]
	vxorps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rax + 84]
	call atan2_approx
	vmovss xmm1, dword ptr [rbp - 176]
	vsubss xmm0, xmm1, xmm0
	vucomiss xmm0, dword ptr [rip + int_240844]
	jbe .L189561
	vaddss xmm0, xmm0, dword ptr [rip + int_240700]
	jmp .L189578
.L189539:
	and dword ptr [r15 + 20], 0
	cmp r14d, 11
	sete bl
	jne .L188fff
	cmp byte ptr [rbp - 288], 0
	je .L188fff
	xor esi, esi
	mov bl, 1
	jmp .L189026
.L189561:
	vaddss xmm1, xmm0, dword ptr [rip + int_23fc04]
	vcmpltss xmm2, xmm0, dword ptr [rip + int_240560]
	vblendvps xmm0, xmm0, xmm1, xmm2
.L189578:
	vmovaps xmmword ptr [rbp - 176], xmm0
	vmovss xmm0, dword ptr [rbp - 56]
	vmovaps xmm1, xmmword ptr [rbp - 288]
	vmulss xmm0, xmm0, xmm0
	vfmadd213ss xmm1, xmm1, xmm0
	vsqrtss xmm1, xmm1, xmm1
	vmovss xmm0, dword ptr [rbp - 256]
	call atan2_approx
	vmovaps xmm1, xmmword ptr [rbp - 176]
	lea rsi, [rbp - 368]
	vinsertps xmm0, xmm1, xmm0, 42
	vmovaps xmmword ptr [rsi], xmm0
	push 2
	pop rdx
	mov edi, NATIVE_CUT_GAMEPLAY_CAM_TO_RELATIVE_HEADING_AND_PITCH
	call call_native_no_result_buffer
.L1895cd:
	mov eax, dword ptr [rbp - 112]
	not al
	vxorps xmm0, xmm0, xmm0
	or al, r14b
	vmovaps xmmword ptr [rbp - 128], xmm0
	test al, 1
	jne .L1895ed
	cmp dword ptr [rip + weapons_int_2eb2ac], 0
	setne r14b
.L1895ed:
	mov r12d, dword ptr [rbp - 60]
	xor eax, eax
.L1895f3:
	cmp rax, 3
	je .L189638
	vmovss xmm0, dword ptr [rbp + 4*rax - 304]
	vmovss xmm1, dword ptr [rbp + 4*rax - 160]
	vmovaps xmm2, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x15,0x20,0x6b,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x15,0xa6,0x6b,0x0b,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0xcb,0x71,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x4d,0x72,0x0b,0x00
.endif
	vmovss dword ptr [rbp + 4*rax - 616], xmm2
	vmovss dword ptr [rbp + 4*rax - 604], xmm0
	inc rax
	jmp .L1895f3
.L189638:
	mov dword ptr [rbp - 232], ebx
	test r14b, 1
	je .L18967d
	lea rdi, [rbp - 616]
	lea r14, [rbp - 604]
	push 31
	pop rdx
	lea rbx, [rbp - 480]
	lea rcx, [rbp - 80]
	lea r9, [rbp - 128]
	mov rsi, r14
	mov r8, rbx
	call cast_ray
	test eax, eax
	mov dword ptr [rbp - 288], eax
	cmove rbx, r14
	jmp .L18968e
.L18967d:
	lea rbx, [rbp - 604]
	mov dword ptr [rbp - 288], 0
.L18968e:
	xor eax, eax
.L189690:
	cmp rax, 3
	je .L1896a9
	vmovss xmm0, dword ptr [rbx + 4*rax]
	vmovss dword ptr [rbp + 4*rax - 408], xmm0
	inc rax
	jmp .L189690
.L1896a9:
	cmp dword ptr [rbp - 288], 0
	je .L1896c0
	lea rdi, [rbp - 128]
	call get_entity_from_handle
	mov rdi, rax
	jmp .L1896c2
.L1896c0:
	xor edi, edi
.L1896c2:
	xor eax, eax
	cmp rdi, qword ptr [rbp - 96]
	mov rcx, rdi
	mov qword ptr [rbp - 176], rdi
	cmove rcx, rax
	cmp rdi, qword ptr [rbp - 240]
	cmove rcx, rax
	test rcx, rcx
	mov qword ptr [rbp - 56], rcx
	mov ecx, dword ptr [rbp - 544]
	setne al
	and cl, al
	cmp cl, 1
	jne .L18979f
	movzx eax, byte ptr [rdi + 48]
	cmp eax, 3
	je .L189711
	cmp eax, 2
	jne .L18971e
	call is_entity_vehicle
	jmp .L189716
.L189711:
	call is_ped_safe_to_use
.L189716:
	test eax, eax
	je .L18979f
.L18971e:
	lea rsi, [rbp - 128]
	push 2
	pop rdx
	mov edi, NATIVE_GET_ENTITY_SPEED
	call call_native_no_result_buffer
	vmovss xmm1, dword ptr [rip + int_2404e4]
	vmovd xmm0, eax
	mov rax, qword ptr [rip + weapon_shared_state]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xed,0x69,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x73,0x6a,0x0b,0x00
.endif
	vcvttss2si ebx, xmm1
	cmp dword ptr [rax + 52], ebx
	je .L18979f
	vmovss xmm1, dword ptr [rip + weapons_int_240ad0]
	lea r14, [rip + weapons_data_2f51a0]
	lea rsi, [rip + weapons_data_2f51df]
	lea rdx, [rip + aSpeedDKmHNDMph]
	mov ecx, ebx
	xor eax, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xba,0x69,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x40,0x6a,0x0b,0x00
.endif
	mov rdi, r14
	vcvttss2si r8d, xmm1
	call format_string
	mov rdi, r14
	mov byte ptr [rax], 0
	call set_game_text_translated
	mov rax, qword ptr [rip + weapon_shared_state]
	mov dword ptr [rax + 52], ebx
.L18979f:
	vmovaps xmm0, xmmword ptr [rbp - 592]
	vmovss xmm1, dword ptr [rbp - 292]
	vmovlps qword ptr [rbp - 512], xmm0
	vmovss dword ptr [rbp - 504], xmm1
	push 20
	pop r14
	cmp dword ptr [rbp - 112], 0
	je .L1897e3
	cmp dword ptr [rip + weapons_int_2eb2ac], 0
	setne al
	or al, byte ptr [rbp - 272]
	jne .L1897f0
	xor r15d, r15d
	jmp .L1898e0
.L1897e3:
	cmp byte ptr [rbp - 272], 0
	je .L189c86
.L1897f0:
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovaps xmmword ptr [rbp - 368], xmm0
	and qword ptr [rbp - 352], 0
	test r15b, r15b
	jne .L18982c
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 15
	pop rcx
	div ecx
	test edx, edx
	je .L18982c
	lea rdi, [rip + weapon_aimed_entity]
	call get_entity_from_handle
	test rax, rax
	jne .L189853
.L18982c:
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rip + weapon_aimed_entity]
	lea rsi, [rbp - 368]
	vmovaps xmmword ptr [rip + weapon_aimed_entity], xmm0
	push 3
	pop rdx
	mov edi, NATIVE_GET_CURRENT_PED_WEAPON_ENTITY_INDEX
	call call_native_guarded
.L189853:
	lea rdi, [rip + weapon_aimed_entity]
	call get_entity_from_handle
	test rax, rax
	je .L1898d3
	lea rdi, [rip + weapon_aimed_entity]
	lea rsi, [rbp - 144]
	call get_entity_coords
	test eax, eax
	je .L1898d3
	lea rdi, [rip + weapon_aimed_entity]
	call get_entity_from_handle
	vmovsd xmm0, qword ptr [rbp - 144]
	vmovsd xmm1, qword ptr [rbp - 160]
	vbroadcastss xmm2, dword ptr [rip + int_240138]
	mov r15, rax
	vfmadd213ps xmm2, xmm1, xmm0
	vmovss xmm0, dword ptr [rbp - 152]
	vmovlps qword ptr [rbp - 512], xmm2
	vmovss xmm2, dword ptr [rip + int_240138]
	vfmadd213ss xmm0, xmm2, dword ptr [rbp - 136]
	vmovss dword ptr [rbp - 504], xmm0
	jmp .L1898d6
.L1898d3:
	xor r15d, r15d
.L1898d6:
	cmp dword ptr [rbp - 112], 0
	je .L189a5e
.L1898e0:
	cmp dword ptr [rip + weapons_int_2eb2ac], 0
	je .L189a5e
	mov eax, dword ptr [rip + weapon_color_choice]
	xor esi, esi
	cmp eax, 8
	sete sil
	push 3
	pop rdi
	lea rdx, [rbp - 144]
	call get_theme_color
	test eax, eax
	je .L189914
	push 67
	pop rbx
	jmp .L189935
.L189914:
	mov eax, dword ptr [rip + weapon_color_choice]
	cmp eax, 7
	jg .L189928
	movsxd rax, dword ptr [rip + weapon_color_choice]
	jmp .L18992a
.L189928:
	xor eax, eax
.L18992a:
	lea rcx, [rip + data_242870]
	movzx ebx, byte ptr [rax + rcx]
.L189935:
	test r15, r15
	je .L189a02
	mov rdi, qword ptr [r15 + 32]
	call is_valid_pointer
	test eax, eax
	je .L189a02
	mov edi, ebx
	call get_indexed_color
	mov rcx, qword ptr [r15 + 32]
	vmovss xmm2, dword ptr [rip + int_2407e0]
	vmovss xmm3, dword ptr [rip + int_2403e8]
	lea rsi, [rbp - 368]
	mov edi, GAME_DC269A0
	mov r12, rax
	vmovss xmm0, dword ptr [rcx + 64]
	vmaxss xmm0, xmm0, dword ptr [rcx + 68]
	vcmpltss xmm1, xmm0, dword ptr [rip + int_23ff68]
	vblendvps xmm1, xmm2, xmm0, xmm1
	vcmpltss xmm0, xmm3, xmm0
	vblendvps xmm0, xmm2, xmm1, xmm0
	vmovss dword ptr [rip + weapons_int_2f52b0], xmm0
	call unpack_packed_position
	vmovss xmm0, dword ptr [rip + int_24093c]
	xor eax, eax
	lea rcx, [rip + beam_weapon_data]
	lea rdx, [rip + raycast_hit_position_xy]
.L1899c2:
	cmp rax, 12
	je .L189a19
	movzx esi, byte ptr [r12]
	vmovss xmm3, dword ptr [rbp + rax - 408]
	vmovss xmm2, dword ptr [rax + rdx]
	inc r12
	vcvtsi2ss xmm1, xmm15, esi
	vmulss xmm1, xmm1, xmm1
	vdivss xmm1, xmm1, xmm0
	vmovss dword ptr [rax + rcx + 8], xmm1
	vmovss dword ptr [rax + rcx + 20], xmm3
	vmovss dword ptr [rax + rcx + 32], xmm2
	add rax, 4
	jmp .L1899c2
.L189a02:
	lea rdi, [rbp - 512]
	lea rsi, [rbp - 408]
	mov edx, ebx
	call draw_world_line
	jmp .L189a5e
.L189a19:
	mov eax, dword ptr [rbp - 288]
	lea rdi, [rbp - 368]
	lea rsi, [rbp - 408]
	mov qword ptr [rip + beam_weapon_data], r15
	mov dword ptr [rip + beam_weapon_color_value], eax
	call get_vector_distance
	vmovss dword ptr [rip + beam_weapon_length], xmm0
	lea rdi, [rip + draw_beam_weapon_effect]
	mov esi, dword ptr [GAME_EB99614]
	call set_render_callback
	mov r12d, dword ptr [rbp - 60]
.L189a5e:
	cmp byte ptr [rbp - 272], 0
	je .L189c86
	vmovsd xmm3, qword ptr [rbp - 160]
	vmovss xmm0, dword ptr [rbp - 152]
	mov eax, dword ptr [rip + menu_frame_counter]
	test al, 1
	jne .L189b10
	vmovshdup xmm1, xmm3
	vmovss dword ptr [rbp - 256], xmm0
	vmovaps xmmword ptr [rbp - 112], xmm3
	vmovaps xmmword ptr [rbp - 272], xmm1
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm3, xmm3
	vsqrtss xmm1, xmm1, xmm1
	call atan2_approx
	vmovss dword ptr [rbp - 44], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vmovaps xmm1, xmmword ptr [rbp - 272]
	vxorps xmm0, xmm0, xmmword ptr [rbp - 112]
	call atan2_approx
	vmovaps xmm1, xmm0
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	lea rdx, [rbp - 512]
	mov edi, 1224094893
	mov esi, 4193330267
	vaddss xmm0, xmm0, dword ptr [rip + int_23fca8]
	call play_effect_at_position
	vmovaps xmm3, xmmword ptr [rbp - 112]
	vmovss xmm0, dword ptr [rbp - 256]
.L189b10:
	mov eax, dword ptr [rip + menu_frame_counter]
	push 10
	pop rcx
	xor edx, edx
	div ecx
	test edx, edx
	jne .L189c86
	vbroadcastss xmm1, dword ptr [rip + int_240a0c]
	vxorps xmm2, xmm2, xmm2
	lea r8, [rbp - 144]
	lea r9, [rbp - 560]
	lea rsi, [rbp - 496]
	lea rdi, [rbp - 392]
	vfmadd213ps xmm1, xmm3, xmmword ptr [rbp - 592]
	vmovss xmm3, dword ptr [rbp - 292]
	vmovaps xmmword ptr [r8], xmm2
	vmovaps xmmword ptr [r9], xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0x99,0x05,0x9a,0x6e,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x61,0x99,0x05,0x1c,0x6f,0x0b,0x00
.endif
	vmovlps qword ptr [rsi], xmm1
	vmovss dword ptr [rsi + 8], xmm0
	push 31
	pop rdx
	lea rcx, [rbp - 80]
	call cast_ray
	mov r15d, eax
	test eax, eax
	je .L189b9f
	lea rdi, [rbp - 560]
	call get_entity_from_handle
	mov r12, rax
	jmp .L189ba2
.L189b9f:
	xor r12d, r12d
.L189ba2:
	vmovss xmm0, dword ptr [rbp - 144]
	vmovss xmm1, dword ptr [rbp - 140]
	vsubss xmm0, xmm0, dword ptr [rbp - 200]
	vsubss xmm1, xmm1, dword ptr [rbp - 196]
	vmovss dword ptr [rbp - 112], xmm0
	vmovss dword ptr [rbp - 256], xmm1
	test r12, r12
	je .L189c3b
	cmp r12, qword ptr [rbp - 240]
	je .L189c3b
	cmp r12, qword ptr [rbp - 96]
	je .L189c3b
	lea rsi, [rbp - 80]
	mov rdi, r12
	call is_valid_weapon_target
	test eax, eax
	je .L189c24
	vmovaps xmm0, xmmword ptr [rbp - 560]
	lea rsi, [rbp - 368]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 16], 1065353216
	vmovups xmmword ptr [rsi + 24], xmm0
	push 5
	pop rdx
	mov edi, NATIVE_START_ENTITY_FIRE
	call call_native_no_result_buffer
.L189c24:
	test r15d, r15d
	je .L189c82
	lea rsi, [rbp - 80]
	mov rdi, r12
	call is_valid_weapon_target
	test eax, eax
	jne .L189c40
	jmp .L189c82
.L189c3b:
	test r15d, r15d
	je .L189c82
.L189c40:
	vmovss xmm0, dword ptr [rbp - 256]
	vmovss xmm1, dword ptr [rbp - 112]
	vmulss xmm0, xmm0, xmm0
	vfmadd213ss xmm1, xmm1, xmm0
	vucomiss xmm1, dword ptr [rip + int_240040]
	jbe .L189c82
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	div r14d
	test edx, edx
	jne .L189c82
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 144]
	push 2
	pop rdx
	call add_owned_explosion
.L189c82:
	mov r12d, dword ptr [rbp - 60]
.L189c86:
	mov rcx, qword ptr [rip + weapon_shared_state]
	mov eax, dword ptr [rcx + 140]
	test eax, eax
	je .L189cd7
	mov edx, dword ptr [rip + menu_frame_counter]
	sub edx, eax
	inc edx
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 15
	pop rax
	cmove r13d, eax
	cmp edx, r13d
	jb .L189cd7
	add rcx, 184
	lea rdi, [rbp - 80]
	xor edx, edx
	mov rsi, rcx
	call add_owned_explosion
	mov rcx, qword ptr [rip + weapon_shared_state]
	and dword ptr [rcx + 140], 0
.L189cd7:
	mov eax, dword ptr [rcx + 12]
	test eax, eax
	je .L189db6
	vmovss xmm3, dword ptr [rbp - 196]
	vmovss xmm1, dword ptr [rcx + 164]
	vmovss xmm4, dword ptr [rbp - 200]
	vmovss xmm0, dword ptr [rcx + 160]
	vmovss xmm2, dword ptr [rcx + 168]
	vmovss xmm5, dword ptr [rbp - 192]
	vmovss xmm7, dword ptr [rip + int_23ff68]
	xor edx, edx
	cmp dword ptr [rip + is_frame_rate_high], 0
	sete sil
	vsubss xmm1, xmm1, xmm3
	vsubss xmm0, xmm0, xmm4
	vsubss xmm2, xmm2, xmm5
	vmulss xmm6, xmm1, xmm1
	vfmadd231ss xmm6, xmm0, xmm0
	vfmadd231ss xmm6, xmm2, xmm2
	vsqrtss xmm6, xmm6, xmm6
	vucomiss xmm7, xmm6
	seta dil
	cmp qword ptr [rbp - 96], 0
	setne r8b
	or r8b, dil
	jne .L189db2
	dec eax
	mov dword ptr [rcx + 12], eax
	je .L189db2
	mov dl, sil
	lea rax, [rip + weapons_data_242da0]
	lea rdi, [rbp - 80]
	vmovss xmm7, dword ptr [rax + 4*rdx]
	vdivss xmm8, xmm7, xmm6
	vcmpltss xmm6, xmm7, xmm6
	vbroadcastss xmm7, dword ptr [rip + int_23fd10]
	vblendvps xmm6, xmm7, xmm8, xmm6
	vfmadd213ss xmm1, xmm6, xmm3
	vmovss xmm3, dword ptr [rip + int_2408bc]
	vfmadd213ss xmm0, xmm6, xmm4
	vfmadd213ss xmm2, xmm6, xmm5
	call set_entity_position
	mov rcx, qword ptr [rip + weapon_shared_state]
	jmp .L189db6
.L189db2:
	and dword ptr [rcx + 12], 0
.L189db6:
	cmp dword ptr [rcx + 20], 2
	jne .L18a05e
	mov ebx, 216
	add rcx, rbx
	mov rdi, rcx
	call get_entity_from_handle
	mov rcx, qword ptr [rip + weapon_shared_state]
	cmp qword ptr [rcx + 216], 0
	jne .L189def
	cmp qword ptr [rcx + 224], 0
	je .L189fb0
.L189def:
	test rax, rax
	je .L189e11
	add rcx, rbx
	lea rsi, [rbp - 368]
	mov rdi, rcx
	call get_entity_coords
	mov rcx, qword ptr [rip + weapon_shared_state]
	test eax, eax
	jne .L189e15
.L189e11:
	and dword ptr [rcx + 20], 0
.L189e15:
	cmp dword ptr [rcx + 20], 0
	je .L189fa7
	add rcx, 232
	mov rdi, rcx
	call get_entity_from_handle
	mov rcx, qword ptr [rip + weapon_shared_state]
	test rax, rax
	je .L189fa7
	add rcx, 232
	lea rsi, [rbp - 144]
	mov r15, rax
	mov rdi, rcx
	call get_entity_coords
	test eax, eax
	je .L189fa0
	vmovss xmm5, dword ptr [rbp - 144]
	vmovss xmm0, dword ptr [rbp - 368]
	vmovss xmm6, dword ptr [rbp - 140]
	vmovss xmm1, dword ptr [rbp - 364]
	vsubss xmm4, xmm0, xmm5
	vsubss xmm2, xmm1, xmm6
	vmovss xmm0, dword ptr [rbp - 360]
	vmovss xmm1, dword ptr [rip + int_23ff6c]
	vsubss xmm3, xmm0, dword ptr [rbp - 136]
	vmulss xmm0, xmm2, xmm2
	vfmadd231ss xmm0, xmm4, xmm4
	vfmadd231ss xmm0, xmm3, xmm3
	vsqrtss xmm0, xmm0, xmm0
	vaddss xmm7, xmm0, dword ptr [rip + int_2403c8]
	vaddss xmm0, xmm7, dword ptr [rip + int_24055c]
	vmulss xmm0, xmm0, dword ptr [rip + int_2407dc]
	vminss xmm8, xmm1, xmm0
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm8, xmm0
	jbe .L18a041
	cmp byte ptr [r15 + 48], 3
	jne .L189fde
	mov esi, 232
	add rsi, qword ptr [rip + weapon_shared_state]
	vmovss dword ptr [rbp - 308], xmm8
	vmovss dword ptr [rbp - 544], xmm7
	vmovss dword ptr [rbp - 448], xmm6
	vmovss dword ptr [rbp - 44], xmm5
	vmovss dword ptr [rbp - 272], xmm4
	vmovss dword ptr [rbp - 256], xmm3
	vmovss dword ptr [rbp - 112], xmm2
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_RAGDOLL
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L189fe3
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	div r14d
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rbp - 448]
	test edx, edx
	jne .L18a041
	vsubss xmm1, xmm1, dword ptr [rbp - 196]
	vsubss xmm0, xmm0, dword ptr [rbp - 200]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rip + int_23fc24]
	jbe .L18a041
	lea rdi, [rbp - 144]
	lea rsi, [rbp - 368]
	call add_explosion_toward_target
	jmp .L18a041
.L189fa0:
	mov rcx, qword ptr [rip + weapon_shared_state]
.L189fa7:
	and dword ptr [rcx + 20], 0
	jmp .L18a05e
.L189fb0:
	test rax, rax
	jne .L189e15
	vmovsd xmm0, qword ptr [rcx + 172]
	vmovsd qword ptr [rbp - 368], xmm0
	vmovss xmm0, dword ptr [rcx + 180]
	vmovss dword ptr [rbp - 360], xmm0
	jmp .L189e15
.L189fde:
	push 1
	pop rsi
	jmp .L18a013
.L189fe3:
	vmovss xmm2, dword ptr [rbp - 112]
	vmovss xmm3, dword ptr [rbp - 256]
	vmovss xmm4, dword ptr [rbp - 272]
	vmovss xmm7, dword ptr [rbp - 544]
	vmovss xmm8, dword ptr [rbp - 308]
	xor esi, esi
	cmp byte ptr [r15 + 48], 3
	setne sil
.L18a013:
	vdivss xmm1, xmm2, xmm7
	vdivss xmm2, xmm3, xmm7
	vdivss xmm0, xmm4, xmm7
	mov edi, 232
	add rdi, qword ptr [rip + weapon_shared_state]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x39,0xa9,0x15,0xdc,0x5c,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x39,0xa9,0x15,0x66,0x5d,0x0b,0x00
.endif
	vmulss xmm0, xmm8, xmm0
	vmulss xmm1, xmm8, xmm1
	call set_entity_velocity
.L18a041:
	lea rdi, [rbp - 368]
	lea rsi, [rbp - 144]
	push 1
	pop rdx
	call draw_world_line
	mov rcx, qword ptr [rip + weapon_shared_state]
.L18a05e:
	cmp dword ptr [rcx + 16], 0
	mov r14d, dword ptr [rbp - 48]
	je .L18a17c
	add rcx, 200
	mov rdi, rcx
	call get_entity_from_handle
	test rax, rax
	je .L18a159
	mov rdi, qword ptr [rip + weapon_shared_state]
	dec dword ptr [rdi + 16]
	je .L18a153
	add rdi, 200
	lea rsi, [rbp - 368]
	call get_entity_coords
	mov rdi, qword ptr [rip + weapon_shared_state]
	test eax, eax
	je .L18a153
	vmovss xmm1, dword ptr [rbp - 156]
	vmovss xmm3, dword ptr [rip + int_2407ec]
	vmovss xmm0, dword ptr [rbp - 160]
	vmovss xmm2, dword ptr [rbp - 152]
	vmovss xmm4, dword ptr [rip + int_2402d4]
	add rdi, 200
	xor esi, esi
	vfmadd213ss xmm1, xmm3, dword ptr [rbp - 300]
	vfmadd213ss xmm0, xmm3, dword ptr [rbp - 304]
	vfmadd213ss xmm2, xmm3, dword ptr [rbp - 296]
	vsubss xmm1, xmm1, dword ptr [rbp - 364]
	vsubss xmm0, xmm0, dword ptr [rbp - 368]
	vsubss xmm2, xmm2, dword ptr [rbp - 360]
	vmulss xmm3, xmm1, xmm1
	vfmadd231ss xmm3, xmm0, xmm0
	vfmadd231ss xmm3, xmm2, xmm2
	vsqrtss xmm3, xmm3, xmm3
	vaddss xmm3, xmm3, dword ptr [rip + int_2403c8]
	vdivss xmm0, xmm0, xmm3
	vdivss xmm1, xmm1, xmm3
	vdivss xmm2, xmm2, xmm3
	vmulss xmm0, xmm0, xmm4
	vmulss xmm1, xmm1, xmm4
	vmulss xmm2, xmm2, xmm4
	call set_entity_velocity
	jmp .L18a17c
.L18a153:
	and dword ptr [rdi + 16], 0
	jmp .L18a17c
.L18a159:
	mov rdx, qword ptr [rip + weapon_shared_state]
	cmp qword ptr [rdx + 200], 0
	jne .L18a178
	cmp qword ptr [rdx + 208], 0
	je .L18af32
.L18a178:
	and dword ptr [rdx + 16], 0
.L18a17c:
	mov eax, dword ptr [rbp - 432]
	mov ecx, dword ptr [rbp - 224]
	xor al, 1
	and cl, al
	mov eax, dword ptr [rbp - 576]
	or al, cl
	test al, 1
	jne .L18a522
	vmovsd xmm0, qword ptr [rbp - 304]
	vmovsd xmm1, qword ptr [rbp - 160]
	vbroadcastss xmm3, dword ptr [rip + int_240a0c]
	vmovss xmm2, dword ptr [rbp - 152]
	vmovss xmm4, dword ptr [rip + int_240a0c]
	vmovss xmm5, dword ptr [rip + int_2403cc]
	lea rax, [rbp - 560]
	mov r14d, 624
	xor r12d, r12d
	xor r15d, r15d
	xor ebx, ebx
	mov qword ptr [rbp - 112], 0
	vfmadd213ps xmm3, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 576], xmm0
	vmovss xmm0, dword ptr [rbp - 296]
	vmovaps xmmword ptr [rbp - 544], xmm1
	vmovss dword ptr [rbp - 516], xmm2
	vmovlps qword ptr [rax], xmm3
	vmovaps xmmword ptr [rbp - 224], xmm3
	vfmadd213ss xmm4, xmm2, xmm0
	vmovss dword ptr [rbp - 308], xmm0
	vmulss xmm0, xmm1, xmm5
	vmovss dword ptr [rbp - 272], xmm0
	vmovshdup xmm0, xmm1
	vmovaps xmmword ptr [rbp - 656], xmm0
	vmulss xmm0, xmm0, xmm5
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x2d,0x87,0x5f,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x2d,0x0d,0x60,0x0b,0x00
.endif
	vmovss dword ptr [rbp - 44], xmm4
	vmovss dword ptr [rax + 8], xmm4
	vmovss dword ptr [rbp - 432], xmm0
	vmovshdup xmm0, xmm3
	vmovaps xmmword ptr [rbp - 448], xmm0
	vmovss dword ptr [rbp - 256], xmm5
.L18a273:
	cmp rbx, 256
	je .L18a4fb
	mov rax, qword ptr [rip + weapon_shared_state]
	lea rdi, [rax + rbx + 248]
	call get_entity_from_handle
	test rax, rax
	je .L18a2c3
	mov r13, rax
	mov al, byte ptr [rax + 48]
	cmp al, 2
	jne .L18a2b3
	mov rdi, r13
	call is_entity_vehicle
	test eax, eax
	je .L18a2c3
	mov al, byte ptr [r13 + 48]
.L18a2b3:
	cmp al, 3
	jne .L18a2c6
	mov rdi, r13
	call is_ped_safe_to_use
	test eax, eax
	jne .L18a2c6
.L18a2c3:
	xor r13d, r13d
.L18a2c6:
	cmp r13, qword ptr [rbp - 96]
	je .L18a2fa
	test r13, r13
	je .L18a2fa
	cmp r13, qword ptr [rbp - 240]
	je .L18a2fa
	mov rdi, r13
	lea rsi, [rbp - 560]
	lea rdx, [rbp - 144]
	call get_squared_distance_to_entity
	vucomiss xmm0, dword ptr [rip + int_240688]
	jbe .L18a32f
.L18a2fa:
	mov rax, qword ptr [rip + weapon_shared_state]
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rax + rbx + 248], xmm0
	mov byte ptr [rax + r14], 0
	mov rax, qword ptr [rbp - 112]
	inc eax
	mov qword ptr [rbp - 112], rax
.L18a31d:
	add rbx, 16
	inc r14
	inc r15d
	dec r12d
	jmp .L18a273
.L18a32f:
	cmp byte ptr [rbp - 184], 0
	mov r13b, byte ptr [r13 + 48]
	je .L18a3fb
	cmp r13b, 3
	je .L18a44f
.L18a34a:
	vmovaps xmm1, xmmword ptr [rbp - 448]
	vmovaps xmm0, xmmword ptr [rbp - 224]
	vmovss xmm2, dword ptr [rbp - 44]
	vmovss xmm3, dword ptr [rip + int_2407dc]
	vmovss xmm4, dword ptr [rip + int_24014c]
	xor esi, esi
	cmp r13b, 3
	vsubss xmm1, xmm1, dword ptr [rbp - 140]
	vsubss xmm0, xmm0, dword ptr [rbp - 144]
	vsubss xmm2, xmm2, dword ptr [rbp - 136]
	setne al
	vmulss xmm1, xmm1, xmm3
	vmulss xmm0, xmm0, xmm3
	vmulss xmm2, xmm2, xmm3
	vmulss xmm3, xmm1, xmm1
	vfmadd231ss xmm3, xmm0, xmm0
	vfmadd231ss xmm3, xmm2, xmm2
	vsqrtss xmm3, xmm3, xmm3
	vucomiss xmm3, xmm4
	vdivss xmm4, xmm4, xmm3
	jbe .L18a3c0
	vmulss xmm0, xmm0, xmm4
	vmulss xmm1, xmm1, xmm4
.L18a3c0:
	vmovss xmm5, dword ptr [rip + int_24014c]
	vmulss xmm4, xmm2, xmm4
	mov rcx, qword ptr [rip + weapon_shared_state]
	mov sil, al
	lea rdi, [rcx + rbx + 248]
	vcmpltss xmm3, xmm5, xmm3
	vblendvps xmm2, xmm2, xmm4, xmm3
	vaddss xmm2, xmm2, dword ptr [rip + int_240138]
	call set_entity_velocity
	jmp .L18a31d
.L18a3fb:
	vmovss xmm0, dword ptr [rbp - 272]
	vmovss xmm1, dword ptr [rbp - 432]
	vmovss xmm2, dword ptr [rbp - 256]
	mov rax, qword ptr [rip + weapon_shared_state]
	xor esi, esi
	cmp r13b, 3
	setne sil
	lea rdi, [rax + rbx + 248]
	call set_entity_velocity
	mov rax, qword ptr [rip + weapon_shared_state]
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rax + rbx + 248], xmm0
	mov byte ptr [rax + r14], 0
	jmp .L18a31d
.L18a44f:
	mov rax, qword ptr [rip + weapon_shared_state]
	lea rdi, [rax + rbx + 248]
	call is_entity_in_vehicle
	mov rcx, qword ptr [rip + weapon_shared_state]
	test eax, eax
	je .L18a485
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rcx + rbx + 248], xmm0
	mov byte ptr [rcx + r14], 0
	jmp .L18a31d
.L18a485:
	lea rsi, [rcx + rbx + 248]
	mov edi, NATIVE_IS_PED_RAGDOLL
	push 2
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L18a34a
	mov ecx, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	lea eax, [rcx + r15]
	push 3
	pop rsi
	div esi
	lea eax, [rax + 2*rax]
	sub ecx, eax
	cmp ecx, r12d
	jne .L18a31d
	vmovss xmm0, dword ptr [rip + int_23ff68]
	mov rcx, qword ptr [rip + weapon_shared_state]
	lea rsi, [rbp - 144]
	lea rdx, [rbp - 560]
	lea rdi, [rcx + rbx + 248]
	add rcx, r14
	call drag_entity_toward_point
	jmp .L18a31d
.L18a4fb:
	cmp dword ptr [rbp - 112], 0
	mov r14d, dword ptr [rbp - 48]
	setne al
	test byte ptr [rbp - 184], al
	je .L18a51e
	test dword ptr [rip + menu_frame_counter], 7
	je .L18aad1
.L18a51e:
	mov r12d, dword ptr [rbp - 60]
.L18a522:
	test byte ptr [rbp - 81], 1
	je .L18b810
	cmp dword ptr [rbp - 288], 0
	je .L18a57d
	vmovss xmm2, dword ptr [rbp - 476]
	vmovss xmm1, dword ptr [rbp - 480]
	vmovss xmm0, dword ptr [rbp - 472]
	vsubss xmm2, xmm2, dword ptr [rbp - 196]
	vsubss xmm1, xmm1, dword ptr [rbp - 200]
	vsubss xmm0, xmm0, dword ptr [rbp - 192]
	vmulss xmm2, xmm2, xmm2
	vfmadd231ss xmm2, xmm1, xmm1
	vfmadd231ss xmm2, xmm0, xmm0
	vmovss dword ptr [rbp - 224], xmm2
	jmp .L18a58d
.L18a57d:
	vmovss xmm0, dword ptr [rip + int_2408bc]
	vmovss dword ptr [rbp - 224], xmm0
.L18a58d:
	xor eax, eax
	test r12b, 1
	cmovne eax, r14d
	mov dword ptr [rbp - 60], eax
	je .L18a5ab
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov rax, qword ptr [rip + weapon_shared_state]
	jmp .L18a5b8
.L18a5ab:
	mov rax, qword ptr [rip + weapon_shared_state]
	mov ecx, dword ptr [rax + 144]
.L18a5b8:
	cmp byte ptr [rbp - 204], 0
	mov dword ptr [rax + 144], ecx
	je .L18a843
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + 88], ecx
	cmp dword ptr [rip + weapon_effect_toggles], 0
	mov rbx, qword ptr [rbp - 176]
	je .L18a629
	cmp qword ptr [rbp - 56], 0
	je .L18a629
	lea rsi, [rbp - 80]
	mov rdi, rbx
	call is_valid_weapon_target
	test eax, eax
	je .L18a629
	vmovaps xmm0, xmmword ptr [rbp - 128]
	lea rsi, [rbp - 368]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 16], 1065353216
	vmovups xmmword ptr [rsi + 24], xmm0
	push 5
	pop rdx
	mov edi, NATIVE_START_ENTITY_FIRE
	call call_native_no_result_buffer
.L18a629:
	mov eax, dword ptr [rip + weapon_effect_toggles]
	cmp dword ptr [rbp - 288], 0
	je .L18a678
	test eax, eax
	je .L18a678
	vmovss xmm0, dword ptr [rbp - 224]
	vucomiss xmm0, dword ptr [rip + int_23ff6c]
	jbe .L18a678
	cmp qword ptr [rbp - 56], 0
	je .L18a665
	lea rsi, [rbp - 80]
	mov rdi, rbx
	call is_valid_weapon_target
	test eax, eax
	je .L18a678
.L18a665:
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 480]
	push 2
	pop rdx
	call add_owned_explosion
.L18a678:
	cmp dword ptr [rip + weapon_damage_choice], 0
	jle .L18a6cd
	mov eax, dword ptr [rip + weapon_damage_choice]
	cmp dword ptr [rbp - 288], 0
	je .L18a6cd
	cmp eax, 11
	jg .L18a6cd
	movsxd rax, dword ptr [rip + weapon_damage_choice]
	lea rcx, [rip + weapons_data_27d990]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	lea rdx, [rbp - 480]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	mov edi, dword ptr [rcx + 8*rax]
	movsxd rax, dword ptr [rip + weapon_damage_choice]
	mov esi, dword ptr [rcx + 8*rax + 4]
	call play_effect_at_position
.L18a6cd:
	cmp dword ptr [rip + weapons_int_2eb2b8], 0
	je .L18a6fc
	vmovss xmm2, dword ptr [rip + int_2407e0]
	lea rdx, [rbp - 392]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	mov edi, 1330805820
	mov esi, 1388476703
	call play_effect_at_position
.L18a6fc:
	cmp dword ptr [rip + weapons_int_2eb2a0], 0
	je .L18a843
	vmovss xmm0, dword ptr [rbp - 224]
	lea rdi, [rbp - 80]
	call get_weapon_allowed_for_effect
	test eax, eax
	je .L18a843
	vmovsd xmm0, qword ptr [rbp - 408]
	mov r15d, eax
	vmovaps xmmword ptr [rbp - 112], xmm0
	vsubps xmm0, xmm0, xmmword ptr [rbp - 592]
	vmulps xmm1, xmm0, xmm0
	vmovshdup xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rbp - 400]
	vmovss dword ptr [rbp - 184], xmm0
	vsubss xmm0, xmm0, dword ptr [rbp - 292]
	vfmadd213ss xmm0, xmm0, xmm1
	vsqrtss xmm0, xmm0, xmm0
	vmulss xmm0, xmm0, dword ptr [rip + int_23fdc4]
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	vmovaps xmmword ptr [rbp - 256], xmm0
	vbroadcastss xmm0, xmm0
	vmovaps xmmword ptr [rbp - 272], xmm0
	push 9
	pop r13
	vbroadcastss xmm0, dword ptr [rip + weapons_int_240214]
	lea rbx, [rbp - 368]
	vmovaps xmmword ptr [rbp - 432], xmm0
	push 25
	pop r14
.L18a7ad:
	sub r13d, 1
	jb .L18a843
	mov edi, 201
	call get_random_below_1049e0
	mov edi, 201
	mov r12d, eax
	call get_random_below_1049e0
	vmovd xmm0, r12d
	vmovaps xmm1, xmmword ptr [rbp - 272]
	mov edi, 201
	vpinsrd xmm0, xmm0, eax, 1
	vpaddd xmm0, xmm0, xmmword ptr [rbp - 432]
	vcvtdq2ps xmm0, xmm0
	vfmadd213ps xmm0, xmm1, xmmword ptr [rbp - 112]
	vmovlps qword ptr [rbp - 368], xmm0
	call get_random_below_1049e0
	add eax, -100
	vmovaps xmm1, xmmword ptr [rbp - 256]
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 392]
	mov rdx, rbx
	mov ecx, r15d
	mov r8d, r14d
	vcvtsi2ss xmm0, xmm15, eax
	vfmadd213ss xmm0, xmm1, dword ptr [rbp - 184]
	vmovss dword ptr [rbp - 360], xmm0
	call shoot_bullet_between_points
	jmp .L18a7ad
.L18a843:
	cmp dword ptr [rbp - 60], 1
	push 120
	pop r13
	jne .L18a868
	cmp qword ptr [rbp - 56], 0
	je .L18a868
	mov rdi, qword ptr [rbp - 176]
	call is_entity_type_state_three
	test eax, eax
	je .L18ab14
.L18a868:
	cmp dword ptr [rbp - 48], 2
	mov r14, qword ptr [rbp - 176]
	mov r15d, dword ptr [rbp - 60]
	sete al
	and al, byte ptr [rbp - 204]
	cmp al, 1
	jne .L18a95c
	test byte ptr [rbp - 520], 2
	jne .L18a95c
	cmp qword ptr [rbp - 56], 0
	je .L18a95c
	mov rdx, qword ptr [rbp - 240]
	mov rcx, qword ptr [rbp - 96]
	lea rsi, [rbp - 128]
	mov rdi, r14
	xor r8d, r8d
	call is_entity_valid_gun_target
	test eax, eax
	je .L18a95c
	lea rsi, [rbp - 80]
	mov rdi, r14
	call is_ped_free_to_target
	test eax, eax
	jne .L18a95c
	mov bl, byte ptr [r14 + 48]
	cmp bl, 3
	jne .L18a921
	lea rsi, [rbp - 128]
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_RAGDOLL
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L18a921
	vmovss xmm0, dword ptr [rbp - 224]
	vucomiss xmm0, dword ptr [rip + int_23fc24]
	jbe .L18a921
	lea rdi, [rbp - 480]
	lea rsi, [rbp - 200]
	call add_explosion_toward_target
.L18a921:
	vmovss xmm3, dword ptr [rip + int_2403cc]
	vmovss xmm2, dword ptr [rbp - 152]
	xor esi, esi
	cmp bl, 3
	lea rdi, [rbp - 128]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x15,0x99,0x5e,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x15,0x1b,0x5f,0x0b,0x00
.endif
	vmulss xmm0, xmm3, dword ptr [rbp - 160]
	vmulss xmm1, xmm3, dword ptr [rbp - 156]
	setne sil
	call set_entity_velocity
.L18a95c:
	cmp r15d, 3
	jne .L18aa78
	lea rcx, [rbp - 144]
	lea rdi, [rbp - 304]
	lea rsi, [rbp - 160]
	mov dword ptr [rcx], 1065269330
	push 1
	pop rdx
	lea r8, [rbp - 380]
	lea r9, [rbp - 80]
	call find_aimed_ped_bone
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 368]
	mov rdi, rax
	mov rbx, rax
	vmovups ymmword ptr [rsi + 24], ymm0
	vmovups ymmword ptr [rsi], ymm0
	vzeroupper
	call get_entity_script_handle
	test rbx, rbx
	je .L18b19d
	mov rax, qword ptr [rbp - 360]
	or rax, qword ptr [rbp - 368]
	je .L18b19d
	mov rdi, rbx
	call is_ped_safe_to_use
	test eax, eax
	je .L18b19d
	lea rbx, [rbp - 368]
	push 2
	pop r14
	mov edi, NATIVE_RESURRECT_PED
	mov rsi, rbx
	mov edx, r14d
	call call_native_no_result_buffer
	mov edi, NATIVE_GET_PED_MAX_HEALTH
	mov rsi, rbx
	mov edx, r14d
	call call_native_no_result_buffer
	mov qword ptr [rbx + 16], rax
	push 7
	pop rdx
	mov edi, NATIVE_SET_ENTITY_HEALTH
	mov rsi, rbx
	call call_native_no_result_buffer
	and qword ptr [rbx + 16], 0
	push 4
	pop rdx
	mov edi, NATIVE_CLEAR_PED_TASKS_IMMEDIATELY
	mov rsi, rbx
	call call_native_no_result_buffer
	call has_free_task_slots
	test eax, eax
	je .L18aa64
	lea rsi, [rbp - 368]
	mov qword ptr [rsi + 16], 1092616192
	mov qword ptr [rsi + 24], 10
	push 4
	pop rdx
	mov edi, NATIVE_TASK_WANDER_STANDARD
	call call_native_no_result_buffer
.L18aa64:
	push 3
	pop rdi
	call play_ui_sound
	mov r14, qword ptr [rbp - 176]
	jmp .L18b19d
.L18aa78:
	cmp r15d, 4
	jne .L18aaab
	cmp qword ptr [rbp - 56], 0
	je .L18aaab
	mov rdi, r14
	call is_entity_vehicle
	test eax, eax
	je .L18b19d
	lea rsi, [rbp - 128]
	push 2
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_FIXED
	call call_native_no_result_buffer
	jmp .L18b19d
.L18aaab:
	cmp r15d, 5
	jne .L18b19d
	cmp qword ptr [rbp - 56], 0
	je .L18afb0
	lea rdi, [rbp - 128]
	call get_model_hash_by_handle
	mov r15, rax
	jmp .L18afb3
.L18aad1:
	mov esi, dword ptr [rip + weapons_int_2eb2c8]
	mov dword ptr [rbp - 448], esi
	cmp esi, 1
	jne .L18abcb
	mov dword ptr [rbp - 496], 2
	push 2
	pop rax
	mov dword ptr [rbp - 272], eax
	mov al, 1
	mov edi, GAME_DC27180
	xor ebx, ebx
.L18ab02:
	mov dword ptr [rbp - 224], eax
	mov dword ptr [rbp - 44], 0
	jmp .L18ac26
.L18ab14:
	mov rdi, qword ptr [rbp - 176]
	movzx eax, byte ptr [rdi + 48]
	cmp eax, 4
	je .L18b0b3
	cmp eax, 3
	je .L18b07b
	cmp eax, 2
	jne .L18a868
	mov rdi, qword ptr [rbp - 176]
	call is_entity_vehicle
	test eax, eax
	je .L18a868
	mov rdi, qword ptr [rbp - 176]
	call is_known_vehicle_model
	test eax, eax
	jne .L18a868
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rbp - 128]
	mov rcx, qword ptr [rbp - 120]
	push 2
	pop rsi
	mov edi, NATIVE_GET_VEHICLE_MAX_NUMBER_OF_PASSENGERS
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	movsxd r15, eax
	push -1
	pop rbx
	push 3
	pop r14
.L18ab8c:
	cmp rbx, r15
	jge .L18b0c0
	cmp rbx, 15
	jg .L18b0c0
	mov rdx, qword ptr [rbp - 128]
	mov rcx, qword ptr [rbp - 120]
	and qword ptr [rsp], 0
	mov edi, NATIVE_IS_VEHICLE_SEAT_FREE
	mov esi, r14d
	mov r8, rbx
	xor r9d, r9d
	call call_native_with_arguments
	inc rbx
	test al, 1
	jne .L18ab8c
	jmp .L18a868
.L18abcb:
	mov eax, esi
	and eax, -2
	cmp eax, 2
	je .L18abe7
	push 2
	pop rax
	mov dword ptr [rbp - 232], eax
	cmp esi, 4
	jne .L18b3c0
.L18abe7:
	mov dword ptr [rbp - 496], 2
.L18abf1:
	xor ecx, ecx
	cmp dword ptr [rbp - 232], 1
	mov eax, GAME_E0ECE80
	mov edi, GAME_EB99520
	setne bl
	cmove rdi, rax
	sete cl
	push 4
	pop rax
	sub eax, ecx
	mov dword ptr [rbp - 44], ecx
	mov dword ptr [rbp - 224], 0
	mov dword ptr [rbp - 272], eax
.L18ac26:
	call read_game_global_pointer
	mov qword ptr [rbp - 184], rax
	test rax, rax
	je .L18a51e
	mov rax, qword ptr [rbp - 184]
	mov eax, dword ptr [rax + 12]
	mov dword ptr [rbp - 256], eax
	test eax, eax
	je .L18a51e
	mov eax, 0
	xor r12d, r12d
	mov qword ptr [rbp - 232], rax
	mov eax, dword ptr [rbp - 256]
	test bl, bl
	je .L18acab
	mov rax, qword ptr [rbp - 184]
	cmp dword ptr [rax + 8], 272
	jne .L18a51e
	mov rcx, qword ptr [rip + weapon_shared_state]
	mov eax, dword ptr [rbp - 256]
	mov esi, dword ptr [rcx + 620]
	shr eax, 2
	mov edx, eax
	inc eax
	lea edx, [rsi + rdx + 1]
	mov qword ptr [rbp - 232], rsi
	mov dword ptr [rcx + 620], edx
.L18acab:
	vmovshdup xmm0, xmmword ptr [rbp - 576]
	mov ecx, 30000
	cmp eax, ecx
	cmovb ecx, eax
	mov dword ptr [rbp - 432], ecx
	vmovaps xmmword ptr [rbp - 640], xmm0
	push 2
	pop rax
	mov rbx, qword ptr [rbp - 232]
	lea r15, [rbp - 368]
.L18acdc:
	cmp r12d, dword ptr [rbp - 432]
	jae .L18a51e
	test eax, eax
	je .L18a51e
	cmp dword ptr [rbp - 112], 0
	je .L18a51e
	lea eax, [r12 + rbx]
	xor edx, edx
	div dword ptr [rbp - 256]
	mov rdi, qword ptr [rbp - 184]
	mov esi, edx
	mov edx, dword ptr [rbp - 272]
	call get_typed_pool_entry
	test rax, rax
	je .L18ad3b
	mov rdi, rax
	mov r13, rax
	call is_entity_type_state_three
	test eax, eax
	jne .L18ad3b
	mov rdi, r13
	call get_story_character_kind
	test eax, eax
	je .L18ad46
.L18ad3b:
	mov eax, dword ptr [rbp - 496]
	inc r12d
	jmp .L18acdc
.L18ad46:
	cmp byte ptr [rbp - 224], 0
	je .L18ad5b
	mov rdi, r13
	call is_entity_vehicle
	test eax, eax
	je .L18ad3b
.L18ad5b:
	cmp byte ptr [rbp - 44], 0
	je .L18ad6d
	mov rdi, r13
	call is_ped_safe_to_use
	test eax, eax
	je .L18ad3b
.L18ad6d:
	mov rdi, r13
	lea rsi, [rbp - 144]
	call get_entity_coords_2d
	vmovss xmm2, dword ptr [rbp - 140]
	vmovss xmm0, dword ptr [rbp - 144]
	vmovss xmm1, dword ptr [r13 + 120]
	vsubss xmm3, xmm2, dword ptr [rbp - 640]
	vsubss xmm0, xmm0, dword ptr [rbp - 576]
	vsubss xmm1, xmm1, dword ptr [rbp - 308]
	vmulss xmm2, xmm3, dword ptr [rbp - 656]
	vfmadd231ss xmm2, xmm0, dword ptr [rbp - 544]
	vfmadd231ss xmm2, xmm1, dword ptr [rbp - 516]
	vucomiss xmm2, dword ptr [rip + int_2401d4]
	jb .L18ad3b
	vmovss xmm4, dword ptr [rip + int_2400c4]
	vucomiss xmm4, xmm2
	jb .L18ad3b
	vmulss xmm3, xmm3, xmm3
	vfmadd213ss xmm0, xmm0, xmm3
	vfmadd213ss xmm1, xmm1, xmm0
	vmovss xmm0, dword ptr [rip + int_23fc24]
	vfnmadd213ss xmm2, xmm2, xmm1
	vucomiss xmm0, xmm2
	jb .L18ad3b
	xor ebx, ebx
	mov r14d, 248
.L18ae11:
	cmp r14, 504
	je .L18ae39
	mov rdi, qword ptr [rip + weapon_shared_state]
	add rdi, r14
	call get_entity_from_handle
	xor ecx, ecx
	cmp rax, r13
	sete cl
	add r14, 16
	or ebx, ecx
	jmp .L18ae11
.L18ae39:
	test ebx, ebx
	je .L18ae4d
	mov r14d, dword ptr [rbp - 48]
	mov rbx, qword ptr [rbp - 232]
	jmp .L18ad3b
.L18ae4d:
	mov rdi, r13
	mov rsi, r15
	lea rdx, [rbp - 496]
	call get_entity_handle_limited
	mov r14d, dword ptr [rbp - 48]
	mov rbx, qword ptr [rbp - 232]
	test eax, eax
	je .L18aefa
	mov rdx, qword ptr [rbp - 240]
	mov rcx, qword ptr [rbp - 96]
	mov rdi, r13
	lea rsi, [rbp - 368]
	xor r8d, r8d
	call is_entity_valid_gun_target
	test eax, eax
	je .L18ad3b
	cmp byte ptr [rbp - 44], 0
	je .L18aeb1
	mov rdi, r13
	lea rsi, [rbp - 80]
	call is_ped_free_to_target
	test eax, eax
	jne .L18ad3b
.L18aeb1:
	mov edx, dword ptr [rbp - 448]
	mov rdi, r13
	mov rsi, r15
	call matches_target_filter
	test eax, eax
	je .L18ad3b
	mov rax, qword ptr [rip + weapon_shared_state]
	xor edx, edx
	lea rcx, [rax + 256]
.L18aeda:
	cmp rdx, 16
	je .L18ad3b
	cmp qword ptr [rcx - 8], 0
	jne .L18aef1
	cmp qword ptr [rcx], 0
	je .L18af06
.L18aef1:
	inc rdx
	add rcx, 16
	jmp .L18aeda
.L18aefa:
	lea r15, [rbp - 368]
	jmp .L18ad3b
.L18af06:
	mov rsi, qword ptr [rbp - 368]
	mov qword ptr [rcx - 8], rsi
	mov rsi, qword ptr [rbp - 360]
	mov qword ptr [rcx], rsi
	mov byte ptr [rax + rdx + 624], 0
	mov rax, qword ptr [rbp - 112]
	dec eax
	mov qword ptr [rbp - 112], rax
	jmp .L18ad3b
.L18af32:
	mov rdi, qword ptr [rbp - 240]
	add rdx, 104
	lea rsi, [rbp - 200]
	xor ecx, ecx
	call find_next_chain_target
	mov esi, 200
	add rsi, qword ptr [rip + weapon_shared_state]
	mov rdi, rax
	call get_entity_script_handle
	mov rax, qword ptr [rip + weapon_shared_state]
	mov esi, 540
	mov ecx, dword ptr [rax + 16]
	lea edx, [rcx - 1]
	mov dword ptr [rax + 16], edx
	mov edx, 270
	cmp dword ptr [rip + is_frame_rate_high], 0
	cmove esi, edx
	cmp ecx, esi
	jg .L18a17c
	cmp qword ptr [rax + 200], 0
	jne .L18a17c
	cmp qword ptr [rax + 208], 0
	jne .L18a17c
	and dword ptr [rax + 16], 0
	jmp .L18a17c
.L18afb0:
	xor r15d, r15d
.L18afb3:
	lea r12, [rip + data_265828]
	xor ebx, ebx
	xor r14d, r14d
.L18afbf:
	test r15, r15
	je .L18aff4
	cmp rbx, 2491
	ja .L18aff4
	cmp byte ptr [r12], 0
	jne .L18aff4
	mov rax, qword ptr [rip + local_player_slot_table]
	cmp qword ptr [rax + r14], r15
	jne .L18afeb
	mov edi, ebx
	call get_catalog_entry_name
	mov r12, rax
.L18afeb:
	inc rbx
	add r14, 12
	jmp .L18afbf
.L18aff4:
	mov r14, qword ptr [rbp - 176]
	lea rax, [rip + data_2668f0]
	xor ecx, ecx
	lea rdx, [rip + data_26eb50]
.L18b00b:
	test r15, r15
	je .L18b036
	cmp rcx, 326
	ja .L18b036
	cmp byte ptr [r12], 0
	jne .L18b03f
	cmp qword ptr [rax], r15
	jne .L18b02d
	movzx r12d, word ptr [rax + 14]
	add r12, rdx
.L18b02d:
	inc rcx
	add rax, 16
	jmp .L18b00b
.L18b036:
	test r15, r15
	je .L18b0d9
.L18b03f:
	cmp byte ptr [r14 + 48], 3
	jne .L18b0e4
	cmp byte ptr [r12], 0
	jne .L18b0e4
	mov rdi, qword ptr [r14 + 32]
	call get_ped_gender_letter
	test eax, eax
	lea rcx, [rip + weapons_text_264494]
	cmove rcx, r12
	cmp eax, 77
	lea r12, [rip + weapons_data_264440]
	cmovne r12, rcx
	jmp .L18b0e4
.L18b07b:
	call is_ped_safe_to_use
	test eax, eax
	je .L18a868
	mov rdi, qword ptr [rbp - 176]
	lea rsi, [rbp - 80]
	call is_ped_free_to_target
	test eax, eax
	jne .L18a868
	lea rdi, [rbp - 128]
	call is_entity_in_vehicle
	test eax, eax
	jne .L18a868
	jmp .L18b0c0
.L18b0b3:
	call can_control_entity
	test eax, eax
	je .L18a868
.L18b0c0:
	mov rdi, qword ptr [rbp - 176]
	call remove_entity_from_world
	push 3
	pop rdi
	call play_ui_sound
	jmp .L18a868
.L18b0d9:
	cmp qword ptr [rbp - 56], 0
	je .L18b822
.L18b0e4:
	mov al, byte ptr [r14 + 48]
	lea rcx, [rip + aPed_1]
	lea rdx, [rip + aObject]
	lea rbx, [rip + data_2580f7]
	lea rsi, [rbp - 128]
	cmp al, 3
	cmove rdx, rcx
	cmp al, 2
	cmovne rbx, rdx
	push 2
	pop rdx
	mov edi, NATIVE_GET_ENTITY_HEALTH
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rdi, qword ptr [rbp - 176]
	mov r14, rax
	call is_entity_type_state_three
	vsqrtss xmm0, xmm15, dword ptr [rbp - 224]
	test eax, eax
	lea rax, [rip + data_265828]
	lea rcx, [rip + aMission_0]
	mov dword ptr [rsp], r14d
	mov r14, qword ptr [rbp - 176]
	lea rdi, [rip + weapon_target_info_text]
	lea rsi, [rip + weapon_target_name_text]
	lea rdx, [rip + aSSNModelXNHeal]
	mov r8, r12
	mov r9, r15
	cmove rcx, rax
	mov qword ptr [rsp + 8], rcx
	mov rcx, rbx
	vcvttss2si eax, xmm0
	mov dword ptr [rsp + 16], eax
	xor eax, eax
	call format_string
.L18b18a:
	mov r15d, dword ptr [rbp - 60]
	lea rdi, [rip + weapon_target_info_text]
	mov byte ptr [rax], 0
	call set_game_text_translated
.L18b19d:
	cmp r15d, 6
	jne .L18b2d7
	cmp dword ptr [rbp - 288], 0
	je .L18b2d7
	cmp qword ptr [rbp - 96], 0
	jne .L18b2d7
	vmovss xmm0, dword ptr [rbp - 224]
	vucomiss xmm0, dword ptr [rip + int_23ff6c]
	jbe .L18b2d7
	vmovss xmm0, dword ptr [rip + int_240a08]
	vucomiss xmm0, dword ptr [rbp - 224]
	jbe .L18b2d7
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 60
	pop rax
	mov rcx, qword ptr [rip + weapon_shared_state]
	cmove r13d, eax
	mov dword ptr [rcx + 12], r13d
	vmovsd xmm0, qword ptr [rbp - 480]
	vmovsd xmm1, qword ptr [rbp - 160]
	vsubps xmm0, xmm0, xmm1
	vmovlps qword ptr [rcx + 160], xmm0
	vmovss xmm0, dword ptr [rbp - 472]
	vaddss xmm0, xmm0, dword ptr [rip + int_2402c0]
	vmovss dword ptr [rcx + 168], xmm0
.L18b238:
	cmp byte ptr [rbp - 204], 0
	je .L18b810
	cmp dword ptr [rip + chosen_bullet_type], 0
	jle .L18b670
	mov eax, dword ptr [rip + chosen_bullet_type]
	cmp eax, 5
	jg .L18b670
	movsxd rax, dword ptr [rip + chosen_bullet_type]
	test rax, rax
	je .L18b670
	cmp qword ptr [rbp - 96], 0
	vmovss xmm0, dword ptr [rbp - 224]
	setne cl
	vucomiss xmm0, dword ptr [rip + int_240a00]
	setbe dl
	cmp eax, 2
	jg .L18b299
	or dl, cl
	jne .L18b670
.L18b299:
	lea rcx, [rip + weapons_data_27d9f0]
	mov ebx, dword ptr [rcx + 4*rax]
	mov eax, GAME_CODE_1ED7BE0
	mov edi, ebx
	call rax
	test rax, rax
	je .L18b65c
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 392]
	lea rdx, [rbp - 408]
	push 30
	pop r8
	mov ecx, ebx
	call shoot_bullet_between_points
	jmp .L18b670
.L18b2d7:
	cmp r15d, 7
	jne .L18b4cf
	cmp qword ptr [rbp - 56], 0
	je .L18b4cf
	mov rdi, r14
	call is_entity_vehicle
	test eax, eax
	je .L18b447
	mov rdi, r14
	call is_entity_type_state_three
	test eax, eax
	jne .L18b447
	mov edi, GAME_EB69488
	mov r12d, r15d
	call read_game_global_pointer
	lea rsi, [rbp - 368]
	mov rdi, r14
	mov rbx, rax
	call get_entity_coords_2d
	xor r15d, r15d
	mov r14d, 0
	test rbx, rbx
	je .L18b349
	mov eax, dword ptr [rbx + 12]
	mov r14d, 4096
	cmp eax, r14d
	cmovb r14d, eax
.L18b349:
	vmovss xmm0, dword ptr [rbp - 368]
	vmovss xmm1, dword ptr [rbp - 364]
	vmovss dword ptr [rbp - 112], xmm0
	vmovss dword ptr [rbp - 184], xmm1
.L18b366:
	cmp r14d, r15d
	je .L18b3b1
	mov edi, r15d
	call get_held_special_weapon
	test rax, rax
	je .L18b3ac
	vmovss xmm1, dword ptr [rax + 212]
	vmovss xmm0, dword ptr [rax + 208]
	vmovss xmm2, dword ptr [rip + int_23ff6c]
	vsubss xmm1, xmm1, dword ptr [rbp - 184]
	vsubss xmm0, xmm0, dword ptr [rbp - 112]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm2, xmm1
	ja .L18b40c
.L18b3ac:
	inc r15d
	jmp .L18b366
.L18b3b1:
	mov r14, qword ptr [rbp - 176]
	mov r15d, r12d
	jmp .L18b447
.L18b3c0:
	mov rcx, qword ptr [rip + weapon_shared_state]
	mov eax, dword ptr [rcx + 616]
	lea edx, [rax + 1]
	mov dword ptr [rcx + 616], edx
	xor edx, edx
	push 3
	pop rcx
	div ecx
	xor ebx, ebx
	mov dword ptr [rbp - 496], 2
	mov dword ptr [rbp - 232], edx
	test edx, edx
	jne .L18abf1
	push 2
	pop rax
	mov dword ptr [rbp - 272], eax
	mov al, 1
	mov edi, GAME_DC27180
	jmp .L18ab02
.L18b40c:
	cmp r15d, r14d
	mov r14, qword ptr [rbp - 176]
	mov r15d, r12d
	jae .L18b447
	lea rbx, [rip + aPaintGunPerson]
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L18b4cf
.L18b447:
	mov rdi, r14
	call is_entity_vehicle
	test eax, eax
	je .L18b4cf
	mov rdi, r14
	call is_entity_type_state_three
	test eax, eax
	jne .L18b4cf
	lea r12, [rbp - 368]
	mov r13d, r15d
	xor ebx, ebx
	xor r15d, r15d
	and dword ptr [r12], 0
.L18b473:
	mov edi, 4256499915
	mov rsi, r12
	call find_recipe_token_entry
	test rax, rax
	je .L18b4a7
	mov rdi, rax
	mov r14, rax
	call get_token_paint_data
	test eax, eax
	je .L18b473
	inc ebx
	mov edi, ebx
	call get_random_below_1049e0
	test eax, eax
	jne .L18b473
	mov r15d, dword ptr [r14 + 28]
	jmp .L18b473
.L18b4a7:
	test r15d, r15d
	je .L18b4c5
	lea rdi, [rbp - 128]
	push 2
	pop rcx
	mov esi, r15d
	xor edx, edx
	call apply_vehicle_recipe_token
	push 3
	pop rdi
	call play_ui_sound
.L18b4c5:
	mov r14, qword ptr [rbp - 176]
	mov r15d, r13d
.L18b4cf:
	cmp r15d, 8
	jne .L18b544
	cmp qword ptr [rbp - 56], 0
	je .L18b544
	mov rdi, r14
	call is_entity_vehicle
	test eax, eax
	je .L18b238
	mov rdi, r14
	call is_known_vehicle_model
	test eax, eax
	jne .L18b238
	mov rdi, r14
	call is_entity_type_state_three
	test eax, eax
	jne .L18b238
	lea rbx, [rbp - 128]
	lea rsi, [rbp - 368]
	vmovaps xmm0, xmmword ptr [rbx]
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], 1
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_DOORS_LOCKED
	call call_native_no_result_buffer
	push 1
	pop rsi
	mov rdi, rbx
	call set_vehicle_doors_or_parts
	jmp .L18b238
.L18b544:
	cmp r15d, 9
	jne .L18b9cc
	cmp qword ptr [rbp - 56], 0
	je .L18b9cc
	mov rdi, r14
	call is_entity_type_state_three
	test eax, eax
	jne .L18b238
	mov rdi, r14
	call get_story_character_kind
	test eax, eax
	jne .L18b238
	lea rbx, [rbp - 144]
	movabs rax, 4575657221408423936
	mov rdi, rbx
	mov qword ptr [rbx], rax
	call get_player_facing_direction
	vmovsd xmm0, qword ptr [rbp - 200]
	vmovsd xmm1, qword ptr [rbx]
	vbroadcastss xmm2, dword ptr [rip + int_24033c]
	mov rax, qword ptr [rbp - 56]
	vfmadd213ps xmm2, xmm1, xmm0
	vmovss xmm0, dword ptr [rbp - 192]
	vaddss xmm0, xmm0, dword ptr [rip + int_24084c]
	vmovlps qword ptr [rbp - 368], xmm2
	vmovss dword ptr [rbp - 360], xmm0
	mov al, byte ptr [rax + 48]
	cmp al, 3
	jne .L18b601
	mov rdi, r14
	call is_ped_safe_to_use
	test eax, eax
	je .L18b5fa
	lea rsi, [rbp - 80]
	mov rdi, r14
	call is_ped_free_to_target
	test eax, eax
	je .L18b93b
.L18b5fa:
	mov rax, qword ptr [rbp - 56]
	mov al, byte ptr [rax + 48]
.L18b601:
	mov r12d, r15d
	cmp al, 4
	je .L18b861
	movzx eax, al
	cmp eax, 2
	jne .L18b9c9
	mov rdi, r14
	call is_known_vehicle_model
	test eax, eax
	jne .L18b9c9
	lea rdi, [rbp - 128]
	call get_model_hash_by_handle
	mov r15, rax
	push -1
	pop rbx
	lea rax, [rip + data_2668f0]
	xor ecx, ecx
.L18b640:
	cmp rcx, 327
	je .L18b974
	cmp qword ptr [rax], r15
	cmove ebx, ecx
	inc rcx
	add rax, 16
	jmp .L18b640
.L18b65c:
	lea rdi, [rip + aWeaponNotLoade]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L18b670:
	cmp dword ptr [rip + weapons_int_2eb2a4], 0
	je .L18b738
	cmp qword ptr [rbp - 96], 0
	mov rcx, qword ptr [rip + weapon_shared_state]
	vmovss xmm0, dword ptr [rbp - 224]
	setne al
	cmp dword ptr [rcx + 16], 0
	setne cl
	vucomiss xmm0, dword ptr [rip + int_240a00]
	setbe dl
	or cl, al
	or cl, dl
	jne .L18b738
	mov ebx, GAME_CODE_1ED7BE0
	mov edi, 535772349
	call rbx
	test rax, rax
	je .L18b6eb
	cmp dword ptr [rip + chosen_bullet_type], 0
	jne .L18b6eb
	cmp dword ptr [rip + weapons_int_2eb288], 0
	jne .L18b6eb
	lea rdi, [rbp - 80]
	call get_vehicle_ped_is_in
	mov edi, eax
	call get_weapon_type_flags
	test al, 23
	je .L18b8bb
.L18b6eb:
	mov edi, 535772349
	call rbx
	test rax, rax
	je .L18b709
	cmp dword ptr [rip + chosen_bullet_type], 0
	je .L18b712
	lea rdi, [rip + aTurnOffBulletT]
	jmp .L18b72b
.L18b709:
	lea rdi, [rip + aRocketNotLoade]
	jmp .L18b72b
.L18b712:
	cmp dword ptr [rip + weapons_int_2eb288], 0
	lea rax, [rip + aHoldAPlainGun]
	lea rdi, [rip + aTurnOffBulletT]
	cmove rdi, rax
.L18b72b:
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L18b738:
	mov eax, dword ptr [rip + weapons_int_2eb288]
	cmp dword ptr [rbp - 288], 0
	je .L18b810
	test eax, eax
	je .L18b810
	vmovss xmm0, dword ptr [rbp - 224]
	vucomiss xmm0, dword ptr [rip + int_240a00]
	jbe .L18b810
	mov rax, qword ptr [rip + weapon_shared_state]
	cmp dword ptr [rax + 140], 0
	jne .L18b810
	vmovsd xmm0, qword ptr [rbp - 480]
	mov eax, GAME_CODE_1ED7BE0
	mov edi, 535772349
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovsd qword ptr [rbp - 368], xmm0
	vmovss xmm0, dword ptr [rbp - 472]
	vmovss dword ptr [rbp - 96], xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_2403cc]
	vmovss dword ptr [rbp - 360], xmm0
	call rax
	test rax, rax
	je .L18b7e0
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 368]
	lea rdx, [rbp - 480]
	push 100
	pop r8
	mov ecx, 535772349
	call shoot_bullet_between_points
.L18b7e0:
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rbp - 96]
	mov rax, qword ptr [rip + weapon_shared_state]
	vmovlps qword ptr [rax + 184], xmm0
	vmovss dword ptr [rax + 192], xmm1
	mov ecx, dword ptr [rip + menu_frame_counter]
	or ecx, 1
	mov dword ptr [rax + 140], ecx
.L18b810:
	add rsp, 744
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L18b822:
	vsqrtss xmm0, xmm15, dword ptr [rbp - 224]
	cmp dword ptr [rbp - 288], 0
	lea rax, [rip + aMapNDM]
	lea rdx, [rip + aNothingIn300M]
	lea rdi, [rip + weapon_target_info_text]
	lea rsi, [rip + weapon_target_name_text]
	cmovne rdx, rax
	xor eax, eax
	vcvttss2si ecx, xmm0
	call format_string
	jmp .L18b18a
.L18b861:
	lea rdi, [rbp - 128]
	call get_model_hash_by_handle
	mov rdi, r14
	mov r15, rax
	call can_control_entity
	test eax, eax
	je .L18b890
	mov edi, dword ptr [r14 + 156]
	mov eax, GAME_CODE_7DBE80
	call rax
	test rax, rax
	je .L18bc52
.L18b890:
	call has_two_free_effect_slots
	test eax, eax
	lea rax, [rip + aSpawnQueueFull_1]
	lea rdi, [rip + aDuplicateThisP]
	cmove rdi, rax
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L18b9c9
.L18b8bb:
	mov rbx, qword ptr [rip + weapon_shared_state]
	add rbx, 104
	push 32
	pop rdx
	mov rdi, rbx
	xor esi, esi
	call memset
	lea rsi, [rbp - 200]
	push 1
	pop rcx
	mov rdi, qword ptr [rbp - 240]
	mov rdx, rbx
	call find_next_chain_target
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 392]
	lea rdx, [rbp - 408]
	push 100
	pop r8
	mov ecx, 535772349
	call shoot_bullet_between_points
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov rdx, qword ptr [rip + weapon_shared_state]
	mov eax, 300
	mov ecx, 600
	vxorps xmm0, xmm0, xmm0
	cmove ecx, eax
	mov dword ptr [rdx + 16], ecx
	vmovups xmmword ptr [rdx + 200], xmm0
	jmp .L18b738
.L18b93b:
	cmp dword ptr [rip + guard_spawn_state], 0
	lea rax, [rip + aDuplicateTheCo]
	lea rdi, [rip + aDuplicateTheLa]
	mov r12d, r15d
	cmove rdi, rax
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	lea rdi, [rbp - 128]
	push 1
	pop rdx
	xor esi, esi
	call start_protection_detail_spawn
	jmp .L18b9c9
.L18b974:
	mov rax, qword ptr [rip + weapon_shared_state]
	cmp dword ptr [rax + 96], 0
	jne .L18b99b
	lea r14, [rip + forced_weapon_hash]
	cmp qword ptr [r14], 0
	jne .L18b99b
	cmp dword ptr [rip + ped_model_picker_choice], 0
	js .L18bc9e
.L18b99b:
	lea rbx, [rip + aDuplicateACarI]
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L18b9c2:
	mov r14, qword ptr [rbp - 176]
.L18b9c9:
	mov r15d, r12d
.L18b9cc:
	cmp r15d, 10
	jne .L18b9fb
	cmp dword ptr [rip + weapon_tint_choice], 0
	jle .L18baba
	mov eax, dword ptr [rip + weapon_tint_choice]
	cmp eax, 49
	jg .L18baba
	mov ebx, dword ptr [rip + weapon_tint_choice]
	dec ebx
	jmp .L18bac4
.L18b9fb:
	cmp dword ptr [rbp - 288], 0
	sete al
	cmp r15d, 12
	setne cl
	or cl, al
	jne .L18b238
	mov rax, qword ptr [rip + weapon_shared_state]
	cmp dword ptr [rax + 20], 1
	jne .L18bbc3
	cmp qword ptr [rbp - 56], 0
	je .L18bc36
	lea rbx, [rip + aTetherThisTarg]
	mov rcx, qword ptr [rbp - 128]
	cmp rcx, qword ptr [rax + 216]
	jne .L18ba55
	mov rcx, qword ptr [rbp - 120]
	cmp rcx, qword ptr [rax + 224]
	je .L18bc3d
.L18ba55:
	mov rdx, qword ptr [rbp - 240]
	mov rcx, qword ptr [rbp - 96]
	lea rsi, [rbp - 128]
	mov rdi, r14
	xor r8d, r8d
	call is_entity_valid_gun_target
	test eax, eax
	je .L18bc3d
	lea rsi, [rbp - 80]
	mov rdi, r14
	call is_ped_free_to_target
	test eax, eax
	jne .L18bc3d
	vmovaps xmm0, xmmword ptr [rbp - 128]
	mov rax, qword ptr [rip + weapon_shared_state]
	vmovups xmmword ptr [rax + 232], xmm0
	mov dword ptr [rax + 20], 2
	push 3
	pop rdi
	call play_ui_sound
	lea rdi, [rip + aTetherTiedRedL]
	jmp .L18bc1b
.L18baba:
	push 49
	pop rdi
	call get_random_below_1049e0
	mov ebx, eax
.L18bac4:
	vmovss xmm5, dword ptr [rbp - 152]
	vmovss xmm2, dword ptr [rip + int_2401d4]
	vmovss xmm3, dword ptr [rbp - 292]
	vmovsd xmm0, qword ptr [rbp - 160]
	vbroadcastss xmm1, dword ptr [rip + int_2401d4]
	vbroadcastss xmm4, dword ptr [rip + int_24025c]
	vfmadd213ps xmm1, xmm0, xmmword ptr [rbp - 592]
	vfmadd231ss xmm3, xmm5, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0xb9,0x15,0x4f,0x47,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x51,0xb9,0x15,0xd5,0x47,0x0b,0x00
.endif
	vmulps xmm0, xmm0, xmm4
	vmovlps qword ptr [rbp - 144], xmm0
	vmovlps qword ptr [rbp - 368], xmm1
	vmovss dword ptr [rbp - 360], xmm3
	vmovss dword ptr [rbp - 136], xmm2
	call has_two_free_effect_slots
	test eax, eax
	je .L18bbb3
	movsxd rax, ebx
	lea rcx, [rip + data_279520]
	lea r8, [rip + data_2792d0]
	lea rsi, [rbp - 368]
	lea rdx, [rbp - 144]
	shl rax, 4
	mov rdi, qword ptr [rax + rcx]
	movzx eax, word ptr [rax + rcx + 8]
	xor ecx, ecx
	add r8, rax
	call queue_object_spawn
	test eax, eax
	je .L18bbb3
	mov rax, qword ptr [rip + weapon_shared_state]
	lea rsi, [rip + spooner_slot_cursor]
	mov ecx, dword ptr [rax + 36]
	lea rdx, [rax + 152]
	test ecx, ecx
	cmovne rsi, rdx
	inc ecx
	mov edx, dword ptr [rsi]
	mov dword ptr [rax + 152], edx
	mov dword ptr [rax + 36], ecx
	mov ecx, dword ptr [rip + menu_frame_counter]
	or ecx, 1
	mov dword ptr [rax + 156], ecx
	jmp .L18b238
.L18bbb3:
	call has_two_free_effect_slots
	test eax, eax
	je .L18bc2d
	xor edi, edi
	jmp .L18bc48
.L18bbc3:
	mov rdx, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 128]
	test rdx, rdx
	cmove rcx, rdx
	mov qword ptr [rax + 216], rcx
	cmovne rdx, qword ptr [rbp - 120]
	mov qword ptr [rax + 224], rdx
	mov dword ptr [rax + 20], 1
	vmovsd xmm0, qword ptr [rbp - 480]
	vmovsd qword ptr [rax + 172], xmm0
	vmovss xmm0, dword ptr [rbp - 472]
	vmovss dword ptr [rax + 180], xmm0
	push 3
	pop rdi
	call play_ui_sound
	lea rdi, [rip + aTetherAnchorSe]
.L18bc1b:
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	jmp .L18b238
.L18bc2d:
	lea rdi, [rip + aSpawnQueueFull_1]
	jmp .L18bc40
.L18bc36:
	lea rbx, [rip + aTetherNothingT]
.L18bc3d:
	mov rdi, rbx
.L18bc40:
	call translate_text
	mov rdi, rax
.L18bc48:
	call show_refusal_message
	jmp .L18b238
.L18bc52:
	mov rdi, r15
	call find_item_table_index
	test eax, eax
	je .L18b890
	call has_two_free_effect_slots
	test eax, eax
	je .L18b890
	lea rdi, [rip + weapons_data_24702e]
	call translate_text
	lea rsi, [rbp - 368]
	mov rdi, r15
	xor edx, edx
	xor ecx, ecx
	mov r8, rax
	call queue_object_spawn
	test eax, eax
	je .L18b890
	jmp .L18b9c9
.L18bc9e:
	mov ecx, dword ptr [rip + held_weapon_hash_seen]
	lea rdi, [rip + aDuplicateTheCo_0]
	mov dword ptr [rax + 40], ecx
	mov dword ptr [rip + held_weapon_hash_seen], 0
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	vmovaps xmm0, xmmword ptr [rip + current_vehicle_handle]
	mov rax, qword ptr [rip + weapon_shared_state]
	vmovups xmmword ptr [rax + 600], xmm0
	mov ecx, dword ptr [rip + menu_frame_counter]
	or ecx, 1
	mov dword ptr [rax + 96], ecx
	test ebx, ebx
	js .L18bcf7
	mov dword ptr [rip + ped_model_picker_choice], ebx
	jmp .L18b9c2
.L18bcf7:
	mov qword ptr [r14], r15
	jmp .L18b9c2
	.size update_weapon_effects, . - update_weapon_effects
.endif

// Releases the held entity, restoring its state.
.ifndef FROM_C_release_gun_held_entity
	.section .text.release_gun_held_entity,"ax",@progbits
	.globl release_gun_held_entity
	.type release_gun_held_entity,@function
release_gun_held_entity:
	push rbp
	mov rbp, rsp
	call delete_gun_attached_object
	cmp dword ptr [rip + gun_effect_state_words], 0
	je .L18e789
	lea rdi, [rip + data_2f4bc0]
	call get_entity_from_handle
	test rax, rax
	je .L18e789
	lea rsi, [rip + data_2f4bc0]
	push 3
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_SET_ENTITY_VISIBLE
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L18e789:
	cmp dword ptr [rip + gun_effect_stage], 4
	jne .L18e799
	and dword ptr [rip + gun_effect_stage], 0
.L18e799:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rip + data_2f4bc0], xmm0
	and dword ptr [rip + gun_effect_kind], 0
	and qword ptr [rip + gun_effect_state_words], 0
	pop rbp
	ret
	.size release_gun_held_entity, . - release_gun_held_entity
.endif

// Removes and deletes the object attached by the gun mode.
.ifndef FROM_C_delete_gun_attached_object
	.section .text.delete_gun_attached_object,"ax",@progbits
	.globl delete_gun_attached_object
	.type delete_gun_attached_object,@function
delete_gun_attached_object:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rdi, [rip + gun_held_entities]
	call get_entity_from_handle
	test rax, rax
	je .L18e7ea
	lea rsi, [rip + gun_held_entities]
	push 4
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_DETACH_ENTITY
	mov r8, rcx
	xor r9d, r9d
	call call_native_int
.L18e7ea:
	lea rbx, [rip + gun_held_entities]
	mov rdi, rbx
	call remove_from_spawned_list
	push 4
	pop rsi
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp delete_tracked_entity
	.size delete_gun_attached_object, . - delete_gun_attached_object
.endif

// Computes a position after a time with velocity and gravity.
.ifndef FROM_C_predict_ballistic_point
	.section .text.predict_ballistic_point,"ax",@progbits
	.globl predict_ballistic_point
	.type predict_ballistic_point,@function
predict_ballistic_point:
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	xor eax, eax
	vmulss xmm0, xmm0, xmm1
	vmulss xmm0, xmm1, xmm0
.L190e3f:
	cmp rax, 3
	je .L190e6c
	vmovaps xmm2, xmm0
	cmp rax, 2
	je .L190e53
	vxorps xmm2, xmm2, xmm2
.L190e53:
	vmovss xmm3, dword ptr [rsi + 4*rax]
	vfmadd213ss xmm3, xmm1, dword ptr [rdi + 4*rax]
	vsubss xmm2, xmm3, xmm2
	vmovss dword ptr [rdx + 4*rax], xmm2
	inc rax
	jmp .L190e3f
.L190e6c:
	ret
	.size predict_ballistic_point, . - predict_ballistic_point
.endif

// Ends an active effect, restores the held entity and shows a message.
.ifndef FROM_C_cancel_weapon_effect_state
	.section .text.cancel_weapon_effect_state,"ax",@progbits
	.globl cancel_weapon_effect_state
	.type cancel_weapon_effect_state,@function
cancel_weapon_effect_state:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov eax, dword ptr [rip + is_weapon_effect_object_on]
	mov rbx, rdi
	lea ecx, [rax - 1]
	cmp ecx, 1
	ja .L192463
	lea rdi, [rip + weapon_effect_model_request]
	mov eax, GAME_CODE_2EEE7D0
	call rax
	movabs rsi, 5499580397290095684
	mov edi, NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED
	call call_native_one_argument
	mov eax, dword ptr [rip + is_weapon_effect_object_on]
.L192463:
	cmp eax, 3
	jne .L19249c
	lea rdi, [rip + weapon_effect_target]
	call get_entity_from_handle
	mov rdi, rax
	call is_entity_vehicle
	test eax, eax
	je .L19249c
	lea rsi, [rip + weapon_effect_target]
	push 4
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_FORWARD_SPEED
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L19249c:
	lea rdi, [rip + weapon_effect_entity]
	call delete_spawned_entity
	and dword ptr [rip + is_weapon_effect_object_on], 0
	test rbx, rbx
	je .L1924c2
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp show_refusal_message
.L1924c2:
	push 3
	pop rdi
	add rsp, 8
	pop rbx
	pop rbp
	jmp play_ui_sound
	.size cancel_weapon_effect_state, . - cancel_weapon_effect_state
.endif

// Scans peds for the bone nearest to the aim line.
.ifndef FROM_C_find_aimed_ped_bone
	.section .text.find_aimed_ped_bone,"ax",@progbits
	.globl find_aimed_ped_bone
	.type find_aimed_ped_bone,@function
find_aimed_ped_bone:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov qword ptr [rbp - 112], rdi
	mov edi, GAME_E0DBCB0
	mov qword ptr [rbp - 96], r9
	mov qword ptr [rbp - 64], r8
	mov qword ptr [rbp - 56], rcx
	mov dword ptr [rbp - 44], edx
	mov qword ptr [rbp - 104], rsi
	call read_game_global_pointer
	mov edi, GAME_B4F6398
	mov r12, rax
	call read_game_global_pointer
	mov edi, GAME_E0ECE80
	mov r15, rax
	call read_game_global_pointer
	xor r13d, r13d
	mov ebx, 0
	test rax, rax
	je .L192590
	mov ebx, dword ptr [rax + 12]
.L192590:
	mov qword ptr [rbp - 72], 0
.L192598:
	cmp ebx, 4095
	ja .L1926f3
	cmp r13d, ebx
	jae .L1926f3
	mov edi, r13d
	call get_ped_by_pool_index
	test rax, rax
	je .L1926eb
	mov r14, rax
	mov rax, qword ptr [rax + 32]
	test rax, rax
	je .L1926eb
	cmp r14, r12
	je .L1926eb
	cmp dword ptr [rax + 612], 4138141302
	jne .L1926eb
	mov rdi, r14
	call get_story_character_kind
	test eax, eax
	jne .L1926eb
	test r15, r15
	je .L192615
	mov ecx, dword ptr [r14 + 156]
	xor eax, eax
	and ecx, 131071
	cmp byte ptr [r15 + rcx], 5
	setae al
	jmp .L192617
.L192615:
	xor eax, eax
.L192617:
	cmp eax, dword ptr [rbp - 44]
	jne .L1926eb
	vmovss xmm2, dword ptr [rip + int_2403d4]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	mov rdi, r14
	lea rsi, [rbp - 84]
	call transform_bound_vertex
	mov rax, qword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rbp - 80]
	vmovss xmm0, dword ptr [rbp - 84]
	vsubss xmm2, xmm1, dword ptr [rax + 4]
	vsubss xmm0, xmm0, dword ptr [rax]
	vmovss xmm1, dword ptr [rbp - 76]
	vsubss xmm1, xmm1, dword ptr [rax + 8]
	vmulss xmm3, xmm2, xmm2
	vfmadd231ss xmm3, xmm0, xmm0
	vfmadd231ss xmm3, xmm1, xmm1
	vsqrtss xmm4, xmm3, xmm3
	vaddss xmm3, xmm4, dword ptr [rip + int_2403c8]
	vucomiss xmm4, dword ptr [rip + int_2401d4]
	jbe .L1926eb
	vmovss xmm5, dword ptr [rip + int_240580]
	vucomiss xmm5, xmm4
	jbe .L1926eb
	mov rax, qword ptr [rbp - 104]
	vmulss xmm2, xmm2, dword ptr [rax + 4]
	vfmadd231ss xmm2, xmm0, dword ptr [rax]
	vfmadd231ss xmm2, xmm1, dword ptr [rax + 8]
	mov rax, qword ptr [rbp - 56]
	vdivss xmm0, xmm2, xmm3
	vucomiss xmm0, dword ptr [rax]
	jbe .L1926eb
	mov rdi, r14
	vmovss dword ptr [rbp - 48], xmm0
	call is_entity_type_state_three
	test eax, eax
	jne .L1926eb
	cmp dword ptr [rbp - 44], 0
	je .L1926db
.L1926c8:
	vmovss xmm0, dword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 72], r14
	vmovss dword ptr [rax], xmm0
	jmp .L1926eb
.L1926db:
	mov rsi, qword ptr [rbp - 96]
	mov rdi, r14
	call is_ped_free_to_target
	test eax, eax
	je .L1926c8
.L1926eb:
	inc r13d
	jmp .L192598
.L1926f3:
	mov r15, qword ptr [rbp - 72]
	test r15, r15
	je .L1927ca
	vmovss xmm2, dword ptr [rip + int_2403d4]
	mov rsi, qword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	mov rdi, r15
	call transform_bound_vertex
	test byte ptr [r15 + 176], 16
	je .L192747
	mov rax, qword ptr [r15]
	mov rdi, r15
	call qword ptr [rax + 176]
	test rax, rax
	je .L192747
	mov rbx, qword ptr [rax]
	mov rdi, qword ptr [rax + 24]
	mov r14d, dword ptr [rax + 472]
	jmp .L19274e
.L192747:
	xor edi, edi
	xor ebx, ebx
	xor r14d, r14d
.L19274e:
	test rbx, rbx
	setne al
	test rdi, rdi
	setne cl
	and cl, al
	lea eax, [r14 - 1]
	cmp eax, 4095
	setb al
	and al, cl
	cmp al, 1
	jne .L1927ca
	call get_drawable_bounds_cache
	test rax, rax
	je .L1927ca
	movsx rdx, word ptr [rax + 20]
	test rdx, rdx
	js .L1927ca
	mov ecx, r14d
	movzx eax, word ptr [rax + 2*rdx + 22]
	imul rsi, rcx, 96
	add rsi, rbx
	movsx eax, word ptr [rsi + 2*rax + 48]
	test eax, eax
	js .L1927ca
	cmp r14d, eax
	jbe .L1927ca
	mov eax, eax
	imul rcx, rcx, 48
	mov rsi, qword ptr [rbp - 64]
	mov rdi, r15
	imul rax, rax, 48
	add rbx, rcx
	vmovss xmm0, dword ptr [rax + rbx + 64]
	vmovss xmm1, dword ptr [rax + rbx + 68]
	vmovss xmm2, dword ptr [rax + rbx + 72]
	call transform_bound_vertex
.L1927ca:
	mov rax, r15
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_aimed_ped_bone, . - find_aimed_ped_bone
.endif

// Checks that an entity is a live ped or vehicle that may be targeted.
.ifndef FROM_C_is_valid_weapon_target
	.section .text.is_valid_weapon_target,"ax",@progbits
	.globl is_valid_weapon_target
	.type is_valid_weapon_target,@function
is_valid_weapon_target:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	movzx eax, byte ptr [rdi + 48]
	mov rbx, rsi
	mov r14, rdi
	cmp eax, 2
	je .L1928d7
	cmp eax, 3
	jne .L1928e3
	mov rdi, r14
	call is_ped_safe_to_use
	jmp .L1928df
.L1928d7:
	mov rdi, r14
	call is_entity_vehicle
.L1928df:
	test eax, eax
	je .L1928ef
.L1928e3:
	mov rdi, r14
	call is_entity_type_state_three
	test eax, eax
	je .L1928f6
.L1928ef:
	xor eax, eax
.L1928f1:
	pop rbx
	pop r14
	pop rbp
	ret
.L1928f6:
	cmp byte ptr [r14 + 48], 3
	jne .L19290d
	mov rdi, r14
	mov rsi, rbx
	call is_ped_free_to_target
	xor eax, 1
	jmp .L1928f1
.L19290d:
	push 1
	pop rax
	jmp .L1928f1
	.size is_valid_weapon_target, . - is_valid_weapon_target
.endif

// Creates an explosion owned by an entity at a position.
.ifndef FROM_C_add_owned_explosion
	.section .text.add_owned_explosion,"ax",@progbits
	.globl add_owned_explosion
	.type add_owned_explosion,@function
add_owned_explosion:
	push rbp
	mov rbp, rsp
	sub rsp, 80
	vmovups xmm0, xmmword ptr [rdi]
	lea rax, [rbp - 80]
	mov ecx, edx
	vmovaps xmmword ptr [rax], xmm0
	vmovaps ymm0, ymmword ptr [rip + block_244e40]
	mov qword ptr [rax + 32], rcx
	vmovups ymmword ptr [rax + 40], ymm0
	vmovss xmm0, dword ptr [rsi + 8]
	vmovsd xmm1, qword ptr [rsi]
	vmovsd qword ptr [rax + 16], xmm1
	vmovss dword ptr [rax + 24], xmm0
	and dword ptr [rax + 28], 0
	push 9
	pop rdx
	mov edi, NATIVE_ADD_OWNED_EXPLOSION
	mov rsi, rax
	vzeroupper
	call call_native_no_result_buffer
	add rsp, 80
	pop rbp
	ret
	.size add_owned_explosion, . - add_owned_explosion
.endif

// Finds another unvisited ped within 20 units of a point.
.ifndef FROM_C_find_next_chain_target
	.section .text.find_next_chain_target,"ax",@progbits
	.globl find_next_chain_target
	.type find_next_chain_target,@function
find_next_chain_target:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r15, rdi
	mov edi, GAME_DC27178
	mov dword ptr [rbp - 44], ecx
	mov qword ptr [rbp - 64], rdx
	mov qword ptr [rbp - 80], rsi
	call read_game_global_pointer
	mov r12, rax
	xor edi, edi
	test rax, rax
	je .L1929a3
	mov r14, qword ptr [r12 + 32]
	jmp .L1929a6
.L1929a3:
	xor r14d, r14d
.L1929a6:
	mov edx, dword ptr [rbp - 44]
	mov r9, qword ptr [rbp - 64]
	test r15, r15
	je .L1929b9
	mov edi, dword ptr [r15 + 156]
.L1929b9:
	test r14, r14
	je .L1929d2
	mov eax, dword ptr [r12 + 12]
	mov r15d, 256
	cmp eax, r15d
	cmovb r15d, eax
	jmp .L1929d5
.L1929d2:
	xor r15d, r15d
.L1929d5:
	xor eax, eax
	lea rsi, [rbp - 52]
	push 1
	pop r10
	xor ebx, ebx
.L1929e1:
	cmp r15, rbx
	je .L192aae
	mov ecx, dword ptr [r14 + 4*rbx]
	not ecx
	test ecx, 131071
	jne .L192aa3
	mov ecx, dword ptr [r12 + 8]
	mov r8, qword ptr [r12]
	imul rcx, rbx
	mov r13, qword ptr [r8 + rcx + 8]
	and r13, -16
	je .L192aa3
	cmp byte ptr [r13 + 48], 4
	jne .L192aa3
	test byte ptr [r8 + rcx + 32], 32
	jne .L192aa3
	cmp dword ptr [r8 + rcx + 44], edi
	jne .L192aa3
	test edx, edx
	je .L192a46
	mov ecx, ebx
	shlx r8d, r10d, ebx
	shr ecx, 5
	or dword ptr [r9 + 4*rcx], r8d
	jmp .L192aa3
.L192a46:
	mov ecx, ebx
	shr ecx, 5
	mov ecx, dword ptr [r9 + 4*rcx]
	bt ecx, ebx
	jb .L192aa3
	mov qword ptr [rbp - 72], rdi
	mov rdi, r13
	call get_entity_coords_2d
	push 1
	pop r10
	mov rcx, qword ptr [rbp - 80]
	vmovss xmm1, dword ptr [rbp - 48]
	vmovss xmm0, dword ptr [rbp - 52]
	vmovss xmm2, dword ptr [rip + int_23ffe0]
	mov rdi, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 64]
	mov edx, dword ptr [rbp - 44]
	xor eax, eax
	lea rsi, [rbp - 52]
	vsubss xmm1, xmm1, dword ptr [rcx + 4]
	vsubss xmm0, xmm0, dword ptr [rcx]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm2, xmm1
	ja .L192aab
.L192aa3:
	inc rbx
	jmp .L1929e1
.L192aab:
	mov rax, r13
.L192aae:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_next_chain_target, . - find_next_chain_target
.endif

// Checks that at least two of four slots are free.
.ifndef FROM_C_has_two_free_effect_slots
	.section .text.has_two_free_effect_slots,"ax",@progbits
	.globl has_two_free_effect_slots
	.type has_two_free_effect_slots,@function
has_two_free_effect_slots:
	mov rax, qword ptr [rip + spawn_parent_table]
	xor ecx, ecx
	xor edx, edx
.L192ac8:
	cmp rdx, 864
	je .L192ae1
	cmp dword ptr [rax + rdx], 1
	adc ecx, 0
	add rdx, 216
	jmp .L192ac8
.L192ae1:
	xor eax, eax
	cmp ecx, 2
	setae al
	ret
	.size has_two_free_effect_slots, . - has_two_free_effect_slots
.endif

// Draws the effect for a type 4 object using the beam drawing callback.
.ifndef FROM_C_draw_beam_weapon_effect
	.section .text.draw_beam_weapon_effect,"ax",@progbits
	.globl draw_beam_weapon_effect
	.type draw_beam_weapon_effect,@function
draw_beam_weapon_effect:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	mov rdi, qword ptr [rip + beam_weapon_data]
	cmp byte ptr [rdi + 48], 4
	jne .L192b2f
	lea r14, [rbp - 28]
	add rdi, 112
	mov rsi, r14
	call unpack_packed_position
	vmovss xmm0, dword ptr [rip + int_2408f8]
	lea rdx, [rip + draw_weapon_beam_geometry]
	mov rdi, rbx
	mov rsi, r14
	call draw_effect_at_object
.L192b2f:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size draw_beam_weapon_effect, . - draw_beam_weapon_effect
.endif

// Builds the glowing beam and impact geometry for the weapon effect.
.ifndef FROM_C_draw_weapon_beam_geometry
	.section .text.draw_weapon_beam_geometry,"ax",@progbits
	.globl draw_weapon_beam_geometry
	.type draw_weapon_beam_geometry,@function
draw_weapon_beam_geometry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	vmovss xmm0, dword ptr [rip + weapons_int_2f52b0]
	mov rbx, rdi
	mov r14d, GAME_DC26980
	lea rax, [rdi + 20]
	xor ecx, ecx
	lea rdx, [rip + beam_weapon_data]
.L192b63:
	cmp rcx, 12
	je .L192b97
	vmovss xmm1, dword ptr [rax + rcx]
	vmovss dword ptr [rbp + rcx - 52], xmm1
	vmovss xmm1, dword ptr [rcx + rdx + 20]
	vsubss xmm1, xmm1, dword ptr [rsi + rcx]
	vmovss dword ptr [rbp + rcx - 64], xmm1
	vmulss xmm1, xmm0, dword ptr [r14 + rcx]
	vmovss dword ptr [rbp + rcx - 76], xmm1
	add rcx, 4
	jmp .L192b63
.L192b97:
	vmovss xmm0, dword ptr [rip + beam_weapon_length]
	cmp dword ptr [rip + beam_weapon_color_value], 0
	je .L192bc1
	lea rcx, [rip + weapons_data_2f52a0]
	lea rdi, [rbp - 52]
	lea rdx, [rbp - 64]
	mov esi, GAME_DC26980
	call clip_length_at_plane
.L192bc1:
	xor eax, eax
.L192bc3:
	cmp rax, 3
	je .L192be1
	vmovss xmm1, dword ptr [r14 + 4*rax]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rax - 52]
	vmovss dword ptr [rbp + 4*rax - 40], xmm1
	inc rax
	jmp .L192bc3
.L192be1:
	xor eax, eax
	cmp dword ptr [rbx + 16], 0
	lea rcx, [rip + weapons_data_243960]
	vmovss dword ptr [rbp - 28], xmm0
	lea r14, [rip + beam_weapon_line_style]
	lea r15, [rbp - 76]
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r14
	sete al
	shl eax, 2
	vmovss xmm0, dword ptr [rax + rcx]
	lea rcx, [rip + data_243c90]
	vmovss xmm1, dword ptr [rax + rcx]
	call draw_glow_line
	mov ecx, dword ptr [rip + beam_weapon_color_value]
	lea rdx, [rbp - 40]
	mov rdi, rbx
	mov rsi, r15
	mov r8, r14
	call draw_beam_between_points
	cmp dword ptr [rip + beam_weapon_color_value], 0
	je .L192c91
	vmovss xmm0, dword ptr [rip + int_240858]
	vmovss xmm1, dword ptr [rbp - 28]
	xor edi, edi
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xb4,0xd0,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xfd,0xd0,0x0a,0x00
.endif
	vmulss xmm0, xmm0, dword ptr [rip + int_24091c]
	vmovss dword ptr [rbp - 28], xmm0
	call get_flicker_factor
	vmovaps xmm1, xmm0
	vmovss xmm0, dword ptr [rbp - 28]
	lea rdx, [rip + weapons_data_2f52a0]
	lea rcx, [rip + beam_weapon_line_style]
	lea rsi, [rbp - 40]
	mov rdi, rbx
	call draw_beam_impact
.L192c91:
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_weapon_beam_geometry, . - draw_weapon_beam_geometry
.endif

// Unsure: returns the current weapon object if it is one of two hashes and has valid values.
.ifndef FROM_C_get_held_special_weapon
	.section .text.get_held_special_weapon,"ax",@progbits
	.globl get_held_special_weapon
	.type get_held_special_weapon,@function
get_held_special_weapon:
	push rbp
	mov rbp, rsp
	call get_vehicle_pool_entry
	test rax, rax
	je .L192ce4
	mov ecx, dword ptr [rax + 136]
	cmp ecx, 2062723350
	je .L192cc0
	cmp ecx, 3576200908
	jne .L192ce4
.L192cc0:
	vmovss xmm1, dword ptr [rax + 208]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jne .L192ce6
	jp .L192ce6
	vmovss xmm1, dword ptr [rax + 212]
	vucomiss xmm1, xmm0
	jne .L192ce6
	jp .L192ce6
.L192ce4:
	xor eax, eax
.L192ce6:
	pop rbp
	ret
	.size get_held_special_weapon, . - get_held_special_weapon
.endif

// Returns the translated weapon name for a hash, or a question mark.
.ifndef FROM_C_get_weapon_name
	.section .text.get_weapon_name,"ax",@progbits
	.globl get_weapon_name
	.type get_weapon_name,@function
get_weapon_name:
	lea rax, [rip + weapons_data_28093e]
	xor ecx, ecx
	lea rdx, [rip + text_26ea10]
.L1b7bee:
	cmp rcx, 312
	je .L1b7c16
	add rax, 2
	cmp dword ptr [rcx + rdx], edi
	lea rcx, [rcx + 12]
	jne .L1b7bee
	movzx eax, word ptr [rax]
	lea rdi, [rip + data_27f670]
	add rdi, rax
	jmp translate_text
.L1b7c16:
	lea rax, [rip + data_25e0d0]
	ret
	.size get_weapon_name, . - get_weapon_name
.endif

// Unsure: returns a weapon related value unless a flag excludes it.
.ifndef FROM_C_get_ped_weapon_value_1b9d0d
	.section .text.get_ped_weapon_value_1b9d0d,"ax",@progbits
	.globl get_ped_weapon_value_1b9d0d
	.type get_ped_weapon_value_1b9d0d,@function
get_ped_weapon_value_1b9d0d:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rsi, [rbp - 16]
	mov rbx, rdi
	call get_vehicle_draw_handler
	cmp eax, 1
	jne .L1b9d28
	xor ebx, ebx
	jmp .L1b9d36
.L1b9d28:
	push 16
	pop rsi
	mov rdi, rbx
	call get_entity_extension
	mov rbx, rax
.L1b9d36:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1b9d48
	mov rbx, qword ptr [rbx + 24]
	jmp .L1b9d4a
.L1b9d48:
	xor ebx, ebx
.L1b9d4a:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1b9d63
	cmp byte ptr [rbx + 181], 0
	je .L1b9d63
	xor eax, eax
	jmp .L1b9d67
.L1b9d63:
	mov rax, qword ptr [rbp - 16]
.L1b9d67:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_ped_weapon_value_1b9d0d, . - get_ped_weapon_value_1b9d0d
.endif

// Unsure: looks up a data pointer for the ped's current item.
.ifndef FROM_C_get_weapon_info_pointer
	.section .text.get_weapon_info_pointer,"ax",@progbits
	.globl get_weapon_info_pointer
	.type get_weapon_info_pointer,@function
get_weapon_info_pointer:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	lea rsi, [rbp - 24]
	mov rdi, rbx
	call get_vehicle_draw_handler
	test eax, eax
	je .L1b9db2
.L1b9d98:
	xor ebx, ebx
.L1b9d9a:
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
	mov rax, rbx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.L1b9db2:
	mov rbx, qword ptr [rbp - 24]
	mov eax, GAME_CODE_D0D030
	mov esi, 321178074
	lea rdi, [rbx + 432]
	call rax
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	test eax, eax
	je .L1b9d98
	mov rdi, r14
	mov rsi, rbx
	call is_draw_handler_ready
	test eax, eax
	je .L1b9d98
	mov rbx, qword ptr [r14]
	jmp .L1b9d9a
	.size get_weapon_info_pointer, . - get_weapon_info_pointer
.endif
