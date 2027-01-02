// The exact code of loader/online_client.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Handles the menu's online session commands, keyboard input and status.
.ifndef FROM_C_service_online_requests
	.section .text.service_online_requests,"ax",@progbits
	.globl service_online_requests
	.type service_online_requests,@function
service_online_requests:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 1568
	mov r15, rdi
	call online_client_tick
	cmp byte ptr [rip + login_file_record], 0
	lea rdx, [rip + src]
	lea rcx, [rip + login_file_record]
	mov dword ptr [rsp + 116], eax
	mov rbx, rdx
	cmovne rbx, rcx
	cmp dword ptr [rip + login_state], 4
	sete cl
	cmovne rbx, rdx
	cmp byte ptr [rip + data_36c1316], 19
	sete al
	and al, cl
	cmp al, 1
	jne .L1d0c4
	cmp dword ptr [rip + is_logged_in], 0
	je .L1d008
	lea rdi, [rip + aDataLeonidaCon_11]
	call qword ptr [rip + remove_ptr]
.L1d008:
	vpxor xmm0, xmm0, xmm0
	mov byte ptr [rip + account_identity_block], 0
	mov byte ptr [rip + data_411e5e9], 0
	mov byte ptr [rip + data_411e5ea], 0
	mov byte ptr [rip + data_411e5eb], 0
	mov byte ptr [rip + data_411e5ec], 0
	mov byte ptr [rip + data_411e5ed], 0
	mov byte ptr [rip + data_411e5ee], 0
	mov byte ptr [rip + data_411e5ef], 0
	mov byte ptr [rip + data_411e5f0], 0
	mov byte ptr [rip + data_411e5f1], 0
	mov byte ptr [rip + data_411e5f2], 0
	mov byte ptr [rip + data_411e5f3], 0
	mov byte ptr [rip + data_411e5f4], 0
	mov byte ptr [rip + data_411e5f5], 0
	mov byte ptr [rip + data_411e5f6], 0
	mov byte ptr [rip + data_411e5f7], 0
	mov qword ptr [rip + account_request_state], 0
	mov dword ptr [rip + is_logged_in], 0
	mov byte ptr [rip + login_file_record], 0
	mov dword ptr [rip + account_request_length], 0
	mov byte ptr [rip + account_avatar_hash], 0
	mov byte ptr [rip + account_display_name], 0
	vmovdqu xmmword ptr [rip + account_discord_id], xmm0
	call request_account_avatar
	xor edi, edi
	call build_login_qr_code
.L1d0c4:
	lea rdi, [rip + data_36c1338]
	mov edx, 24
	mov rsi, rbx
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .L1d11d
	vpxor xmm0, xmm0, xmm0
	mov rdi, rbx
	mov qword ptr [rip + online_client_data_36c1348], 0
	lea r14, [rip + data_36c1338]
	vmovdqu xmmword ptr [rip + data_36c1338], xmm0
	call qword ptr [rip + strlen_ptr]
	cmp rax, 23
	mov edx, 23
	mov rdi, r14
	mov rsi, rbx
	cmovb rdx, rax
	call qword ptr [rip + memcpy_ptr]
.L1d11d:
	mov edi, dword ptr [rip + online_keyboard_target]
	mov eax, dword ptr [rip + online_keyboard_purpose]
	test edi, edi
	sete cl
	test eax, eax
	setne dl
	or dl, cl
	jne .L1d1b0
	cmp r15, qword ptr [rip + online_keyboard_timeout_at]
	jbe .L1d19b
	vmovdqu ymm0, ymmword ptr [rip + online_client_block_a87dac]
	lea rsi, [rip + online_client_block_a87dac]
	lea rdi, [rip + aVi2getherS]
	xor eax, eax
	mov dword ptr [rip + online_keyboard_target], 0
	mov byte ptr [rip + online_status_revision], 0
	vmovdqu ymmword ptr [rip + online_status_text], ymm0
	vzeroupper
	call log_printf
	movzx eax, byte ptr [rip + online_menu_revision]
	mov ecx, 1
	inc al
	movzx eax, al
	cmovne ecx, eax
	mov byte ptr [rip + online_menu_revision], cl
	mov byte ptr [rip + online_status_revision], cl
	jmp .L1d1aa
.L1d19b:
	mov rsi, qword ptr [rip + online_keyboard_context]
	mov rdx, r15
	call open_online_keyboard
.L1d1aa:
	mov eax, dword ptr [rip + online_keyboard_purpose]
.L1d1b0:
	movabs rbx, 627065225288
	mov dword ptr [rsp + 64], 1
	mov dword ptr [rsp + 16], 4294967295
	mov qword ptr [rsp + 32], r15
	test eax, eax
	je .L1d673
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L1d1fe
	lea rsi, [rsp + 64]
	mov rdi, rbx
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	jne .L1d673
	jmp .L1d21e
.L1d1fe:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 64]
	mov rsi, rbx
	mov ecx, 4
	call read_game_memory
	test eax, eax
	jne .L1d673
.L1d21e:
	mov eax, 209147900
	add rax, qword ptr [rip + game_image_base]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L1d251
	lea rsi, [rsp + 16]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	jne .L1d673
	jmp .L1d271
.L1d251:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 16]
	mov rsi, rax
	mov ecx, 4
	call read_game_memory
	test eax, eax
	jne .L1d673
.L1d271:
	cmp dword ptr [rip + online_keyboard_state], 1
	jne .L1d2c7
	cmp dword ptr [rsp + 64], 0
	je .L1d3f2
	mov rax, r15
	sub rax, qword ptr [rip + online_client_long_35e7040]
	cmp rax, 2001
	jb .L1d673
	lea rsi, [rsp + 336]
	mov rdi, rbx
	mov edx, 4
	mov dword ptr [rsp + 336], 0
	call write_menu_memory
	lea rdi, [rip + aTheKeyboardCan]
	jmp .L1d400
.L1d2c7:
	mov eax, dword ptr [rsp + 16]
	test eax, eax
	je .L1d673
	mov r14d, dword ptr [rip + online_keyboard_purpose]
	xor ebx, ebx
	mov dword ptr [rip + online_keyboard_purpose], 0
	cmp eax, 1
	jne .L1d326
	mov edi, 209147920
	add rdi, qword ptr [rip + game_image_base]
	lea rsi, [rsp + 160]
	mov edx, 159
	call read_menu_memory
	test eax, eax
	jne .L1d326
	lea rdi, [rsp + 160]
	mov byte ptr [rsp + 319], 0
	call qword ptr [rip + strlen_ptr]
	mov rbx, rax
.L1d326:
	cmp r14d, 5
	jne .L1d414
	cmp dword ptr [rsp + 16], 1
	jne .L1d652
	lea rdi, [rsp + 336]
	lea rsi, [rsp + 160]
	mov edx, ebx
	call sanitize_chat_name
	test eax, eax
	je .L1d529
	cmp dword ptr [rip + online_session_status], 2
	jne .L1d53a
	call read_online_menu_color
	vmovups ymm1, ymmword ptr [rsp + 368]
	mov ecx, eax
	mov qword ptr [rip + server_member_list], 0
	vmovdqu ymm0, ymmword ptr [rsp + 336]
	vmovdqu ymm2, ymmword ptr [rsp + 400]
	vmovups ymm3, ymmword ptr [rsp + 432]
	shr ecx, 16
	mov byte ptr [rip + online_client_data_411ef3c], cl
	mov byte ptr [rip + online_client_data_411ef3d], ah
	mov byte ptr [rip + online_client_data_411ef3e], al
	vmovups ymmword ptr [rip + online_client_block_411ef60], ymm1
	vmovdqu ymm1, ymmword ptr [rsp + 464]
	vmovdqu ymmword ptr [rip + string], ymm0
	vmovdqu ymmword ptr [rip + online_client_block_411ef80], ymm2
	vmovups ymmword ptr [rip + online_client_block_411efa0], ymm3
	vmovdqu ymmword ptr [rip + online_client_block_411efc0], ymm1
	mov dword ptr [rip + online_client_data_411efe8], 1
	jmp .L1d652
.L1d3f2:
	cmp dword ptr [rsp + 16], 0
	je .L1d433
	lea rdi, [rip + aTheKeyboardDid]
.L1d400:
	mov dword ptr [rip + online_keyboard_purpose], 0
	call set_online_status_text
	jmp .L1d673
.L1d414:
	test ebx, ebx
	je .L1d624
	movsxd rdx, ebx
.L1d41f:
	cmp byte ptr [rsp + rdx + 159], 32
	jne .L1d442
	dec rdx
	jne .L1d41f
	jmp .L1d624
.L1d433:
	mov dword ptr [rip + online_keyboard_state], 2
	jmp .L1d673
.L1d442:
	mov byte ptr [rip + online_status_text], 0
	cmp r14d, 1
	je .L1d54b
	cmp r14d, 2
	jne .L1d5cb
	test rdx, rdx
	jle .L1d4c8
	mov ecx, edx
	mov edx, 1
	xor eax, eax
	movabs rsi, 1099511627776
.L1d475:
	movzx edi, byte ptr [rsp + rdx + 159]
	lea r8d, [rdi - 48]
	cmp r8b, 9
	ja .L1d495
	lea rax, [rax + 4*rax]
	movzx edi, r8b
	lea rax, [rdi + 2*rax]
	jmp .L1d49d
.L1d495:
	cmp dil, 32
	cmovne rax, rsi
.L1d49d:
	cmp rdx, rcx
	jae .L1d4ae
	mov rdi, rax
	inc rdx
	shr rdi, 32
	je .L1d475
.L1d4ae:
	movabs rcx, -4294967296
	lea rdx, [rax + rcx]
	inc rcx
	cmp rdx, rcx
	jae .L1d61e
.L1d4c8:
	vmovups xmm0, xmmword ptr [rip + online_client_data_a7d74d]
	vmovups xmm1, xmmword ptr [rip + online_client_block_a7d742]
	lea rsi, [rip + online_client_block_a7d742]
	lea rdi, [rip + aVi2getherS]
	xor eax, eax
	mov byte ptr [rip + online_status_revision], 0
	vmovups xmmword ptr [rip + online_client_data_35e70a3], xmm0
	vmovups xmmword ptr [rip + online_status_text], xmm1
	call log_printf
	movzx eax, byte ptr [rip + online_menu_revision]
	mov ecx, 1
	inc al
	movzx eax, al
	cmovne ecx, eax
	mov byte ptr [rip + online_menu_revision], cl
	mov byte ptr [rip + online_status_revision], cl
	jmp .L1d624
.L1d529:
	lea rdi, [rip + aEmptyMessageNo]
	call show_online_notice
	jmp .L1d652
.L1d53a:
	lea rdi, [rip + aJoinASessionFi]
	call show_online_notice
	jmp .L1d652
.L1d54b:
	lea rdi, [rip + sanitized_player_name]
	lea rsi, [rsp + 160]
	call sanitize_player_name
	test eax, eax
	jne .L1d652
	vmovups ymm0, ymmword ptr [rip + online_client_data_aa0f74]
	vmovups ymm1, ymmword ptr [rip + online_client_block_aa0f6a]
	lea rsi, [rip + online_client_block_aa0f6a]
	lea rdi, [rip + aVi2getherS]
	xor eax, eax
	mov byte ptr [rip + online_status_revision], 0
	vmovups ymmword ptr [rip + online_client_data_35e70a2], ymm0
	vmovups ymmword ptr [rip + online_status_text], ymm1
	vzeroupper
	call log_printf
	movzx eax, byte ptr [rip + online_menu_revision]
	mov ecx, 1
	inc al
	movzx eax, al
	cmovne ecx, eax
	mov byte ptr [rip + online_menu_revision], cl
	mov byte ptr [rip + online_status_revision], cl
	jmp .L1d652
.L1d5cb:
	xor r15d, r15d
	cmp r14d, 3
	mov ecx, 16
	lea r12, [rip + online_keyboard_purpose]
	vpxor xmm0, xmm0, xmm0
	lea rsi, [rsp + 160]
	setne r15b
	mov eax, r15d
	shl eax, 4
	cmp edx, 16
	cmovl ecx, edx
	lea rdi, [rax + r12 + 44]
	vmovdqu xmmword ptr [rax + r12 + 44], xmm0
	movsxd rbx, ecx
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	mov dword ptr [r12 + 4*r15 + 76], ebx
	mov r15, qword ptr [rsp + 32]
	jmp .L1d624
.L1d61e:
	mov dword ptr [rip + online_menu_notice_state], eax
.L1d624:
	add r14d, -3
	cmp r14d, 1
	ja .L1d652
	cmp dword ptr [rsp + 16], 1
	jne .L1d652
	mov edi, 209147920
	add rdi, qword ptr [rip + game_image_base]
	lea rsi, [rip + online_client_data_b060e0]
	mov edx, 160
	call write_menu_memory
.L1d652:
	xor eax, eax
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1d660:
	mov byte ptr [rsp + rax + 160], 0
	inc rax
	cmp rax, 160
	jne .L1d660
.L1d673:
	mov rax, qword ptr [rip + online_box_address]
	mov dword ptr [rsp + 336], 0
	test rax, rax
	je .L1d829
	add rax, 384
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L1d6bd
	lea rsi, [rsp + 336]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	vzeroupper
	call copy_game_memory_direct
	test eax, eax
	jne .L1d738
	jmp .L1d6df
.L1d6bd:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 336]
	mov rsi, rax
	mov ecx, 4
	vzeroupper
	call read_game_memory
	test eax, eax
	jne .L1d738
.L1d6df:
	mov eax, dword ptr [rsp + 336]
	cmp eax, dword ptr [rip + online_client_data_36c130c]
	jne .L1d738
	mov eax, 440
	add rax, qword ptr [rip + online_box_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L1d71e
	lea rsi, [rip + online_client_data_b06180]
	mov rdi, rax
	mov edx, 16
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L1d738
.L1d71e:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + online_client_data_b06180]
	mov rsi, rax
	mov ecx, 16
	call write_game_memory
.L1d738:
	mov rax, qword ptr [rip + online_box_address]
	mov qword ptr [rsp + 16], 0
	mov dword ptr [rsp + 48], 0
	test rax, rax
	je .L1d829
	add rax, 472
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L1d77e
	lea rsi, [rsp + 16]
	mov rdi, rax
	mov edx, 8
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L1d796
.L1d77e:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 16]
	mov rsi, rax
	mov ecx, 8
	call read_game_memory
.L1d796:
	test eax, eax
	mov rax, qword ptr [rsp + 16]
	sete cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L1d829
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L1d7d0
	lea rsi, [rsp + 64]
	mov rdi, rax
	mov edx, 24
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	je .L1d7ec
	jmp .L1d829
.L1d7d0:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 64]
	mov rsi, rax
	mov ecx, 24
	call read_game_memory
	test eax, eax
	jne .L1d829
.L1d7ec:
	cmp dword ptr [rsp + 64], 927806038
	jne .L1d829
	mov eax, 48456
	add rax, qword ptr [rsp + 16]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L1ebaa
	lea rsi, [rsp + 48]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	je .L1ebca
.L1d829:
	mov qword ptr [rip + voice_talk_record], 0
.L1d834:
	cmp dword ptr [rip + online_client_int_411e5e0], 0
	jne .L1da24
	lea rdi, [rip + aDataLeonidaCon_11]
	lea rsi, [rip + aRb]
	vzeroupper
	call qword ptr [rip + fopen_ptr]
	mov dword ptr [rip + online_client_int_411e5e0], 1
	test rax, rax
	je .L1da24
	lea rdi, [rsp + 336]
	mov esi, 1
	mov edx, 40
	mov rcx, rax
	mov rbx, rax
	call qword ptr [rip + fread_ptr]
	cmp rax, 40
	jne .L1d8db
	lea rsi, [rsp + 352]
	lea rdi, [rip + login_file_record]
	mov edx, 24
	call sanitize_player_name
	test eax, eax
	je .L1d8db
	vmovdqa xmm0, xmmword ptr [rsp + 336]
	vmovdqu xmmword ptr [rip + account_identity_block], xmm0
	mov dword ptr [rip + is_logged_in], 1
	mov dword ptr [rip + login_state], 4
	mov dword ptr [rip + data_411e5d8], 1
.L1d8db:
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
	mov byte ptr [rsp + 336], 0
	mov byte ptr [rsp + 337], 0
	mov byte ptr [rsp + 338], 0
	mov byte ptr [rsp + 339], 0
	mov byte ptr [rsp + 340], 0
	mov byte ptr [rsp + 341], 0
	mov byte ptr [rsp + 342], 0
	mov byte ptr [rsp + 343], 0
	mov byte ptr [rsp + 344], 0
	mov byte ptr [rsp + 345], 0
	mov byte ptr [rsp + 346], 0
	mov byte ptr [rsp + 347], 0
	mov byte ptr [rsp + 348], 0
	mov byte ptr [rsp + 349], 0
	mov byte ptr [rsp + 350], 0
	mov byte ptr [rsp + 351], 0
	mov byte ptr [rsp + 352], 0
	mov byte ptr [rsp + 353], 0
	mov byte ptr [rsp + 354], 0
	mov byte ptr [rsp + 355], 0
	mov byte ptr [rsp + 356], 0
	mov byte ptr [rsp + 357], 0
	mov byte ptr [rsp + 358], 0
	mov byte ptr [rsp + 359], 0
	mov byte ptr [rsp + 360], 0
	mov byte ptr [rsp + 361], 0
	mov byte ptr [rsp + 362], 0
	mov byte ptr [rsp + 363], 0
	mov byte ptr [rsp + 364], 0
	mov byte ptr [rsp + 365], 0
	mov byte ptr [rsp + 366], 0
	mov byte ptr [rsp + 367], 0
	mov byte ptr [rsp + 368], 0
	mov byte ptr [rsp + 369], 0
	mov byte ptr [rsp + 370], 0
	mov byte ptr [rsp + 371], 0
	mov byte ptr [rsp + 372], 0
	mov byte ptr [rsp + 373], 0
	mov byte ptr [rsp + 374], 0
	mov byte ptr [rsp + 375], 0
.L1da24:
	mov eax, dword ptr [rip + is_online_connected]
	cmp eax, 2
	jne .L1daa4
	movzx eax, word ptr [rip + online_session_id]
	mov r12, qword ptr [rsp + 32]
	cmp ax, word ptr [rip + published_session_id]
	jne .L1dc35
	mov edx, dword ptr [rip + account_request_length]
	test edx, edx
	je .L1dc71
	cmp r12, qword ptr [rip + account_request_next_at]
	jb .L1dc71
	mov eax, dword ptr [rip + account_request_tries]
	lea ecx, [rax - 1]
	mov dword ptr [rip + account_request_tries], ecx
	test eax, eax
	jle .L1ea98
	lea rax, [r12 + 500]
	lea rsi, [rip + account_request_payload]
	mov qword ptr [rip + account_request_next_at], rax
	movzx edi, byte ptr [rip + account_request_type]
	vzeroupper
	call send_encrypted_packet
	jmp .L1dc71
.L1daa4:
	mov dword ptr [rip + account_request_length], 0
	mov r12, qword ptr [rsp + 32]
	mov edx, dword ptr [rip + login_state]
	mov ecx, edx
	and ecx, -2
	cmp ecx, 2
	je .L1dad2
	mov ecx, dword ptr [rip + account_request_state]
	xor edx, 1
	or edx, eax
	or edx, ecx
	jne .L1dae8
.L1dad2:
	xor edi, edi
	vzeroupper
	call build_login_qr_code
	mov ecx, dword ptr [rip + account_request_state]
	mov eax, dword ptr [rip + is_online_connected]
.L1dae8:
	test ecx, ecx
	sete cl
	test eax, eax
	setne al
	or al, cl
	jne .L1dc14
	cmp dword ptr [rip + is_login_file_checked], 0
	jne .L1dc14
	cmp dword ptr [rip + is_online_enabled], 0
	je .L1dc14
	cmp dword ptr [rip + is_online_key_missing], 0
	jne .L1dc14
	mov rdi, r12
	vzeroupper
	call open_online_connection
	mov dword ptr [rip + is_login_file_checked], 1
	test eax, eax
	je .L1dd5b
	xor edi, edi
	mov ebx, eax
	mov dword ptr [rip + account_request_state], 0
	call build_login_qr_code
	mov eax, ebx
	lea rcx, [rip + online_client_pointer_a36280]
	lea rdi, [rip + aVi2getherServe]
	mov rsi, qword ptr [rcx + 8*rax]
	xor eax, eax
	call log_printf
	mov dword ptr [rip + is_online_connected], 0
	mov eax, dword ptr [rip + online_session_status]
	and eax, -3
	cmp eax, 1
	jne .L1dbf4
	mov r14, qword ptr [rip + memset_ptr]
	lea rdi, [rip + session_member_slots]
	mov edx, 2048
	xor esi, esi
	call r14
	lea rdi, [rip + session_member_table]
	mov edx, 2064
	xor esi, esi
	mov dword ptr [rip + session_member_count], 0
	call r14
	mov dword ptr [rip + has_roster_sequence], 0
	mov qword ptr [rip + own_session_member_id], 0
	mov dword ptr [rip + roster_entry_count], 0
	mov dword ptr [rip + session_player_counts], 0
	mov word ptr [rip + session_voice_state], 0
	mov qword ptr [rip + online_session_status], 0
.L1dbf4:
	cmp byte ptr [rip + session_phase], 0
	je .L1dce9
	neg ebx
	mov esi, 1
	mov edi, ebx
	call finish_session_rejoin
	jmp .L1dcf6
.L1dc14:
	test al, al
	jne .L1dd5b
	xor edi, edi
	mov dword ptr [rip + account_request_state], 0
	vzeroupper
	call build_login_qr_code
	jmp .L1dcfb
.L1dc35:
	mov word ptr [rip + published_session_id], ax
	mov dword ptr [rip + account_request_length], 0
	cmp dword ptr [rip + is_logged_in], 0
	je .L1dc59
	mov dword ptr [rip + data_411e5d8], 1
.L1dc59:
	mov eax, dword ptr [rip + login_state]
	and eax, -2
	cmp eax, 2
	jne .L1dc71
	mov dword ptr [rip + account_request_state], 1
.L1dc71:
	cmp dword ptr [rip + account_request_length], 0
	jne .L1dd5b
	cmp dword ptr [rip + session_request_state], 0
	jne .L1dd5b
	cmp dword ptr [rip + pending_social_request], 0
	jne .L1dd5b
	cmp dword ptr [rip + account_request_state], 0
	je .L1dcc0
	mov edi, 1
	mov qword ptr [rip + account_request_state], 0
	vzeroupper
	call build_login_qr_code
	mov edi, 32
	jmp .L1dcdc
.L1dcc0:
	cmp dword ptr [rip + data_411e5d8], 0
	je .L1ed11
	mov dword ptr [rip + data_411e5d8], 0
	mov edi, 34
.L1dcdc:
	mov rsi, r12
	vzeroupper
	call send_account_request
	jmp .L1dd5b
.L1dce9:
	mov byte ptr [rip + data_36c1316], bl
	mov byte ptr [rip + data_36c1336], 1
.L1dcf6:
	call close_online_connection
.L1dcfb:
	vmovdqu ymm0, ymmword ptr [rip + online_client_block_a7d77c]
	movabs rax, 30243645579093358
	lea rsi, [rip + online_client_block_a7d77c]
	lea rdi, [rip + aVi2getherS]
	mov byte ptr [rip + online_status_revision], 0
	mov qword ptr [rip + online_client_data_35e70b7], rax
	xor eax, eax
	vmovdqu ymmword ptr [rip + online_status_text], ymm0
	vzeroupper
	call log_printf
	movzx eax, byte ptr [rip + online_menu_revision]
	mov ecx, 1
	inc al
	movzx eax, al
	cmovne ecx, eax
	mov byte ptr [rip + online_menu_revision], cl
	mov byte ptr [rip + online_status_revision], cl
.L1dd5b:
	cmp dword ptr [rip + is_online_connected], 2
	jne .L1de8f
	cmp dword ptr [rip + online_session_status], 2
	jne .L1de8f
	mov edx, dword ptr [rip + pending_social_request]
	test edx, edx
	je .L1ddc2
	cmp r12, qword ptr [rip + social_request_next_at]
	jb .L1ddc2
	mov eax, dword ptr [rip + online_client_data_411efe4]
	lea ecx, [rax - 1]
	mov dword ptr [rip + online_client_data_411efe4], ecx
	test eax, eax
	jle .L1e989
	lea rax, [r12 + 500]
	lea rsi, [rip + server_member_list]
	mov edi, 37
	mov qword ptr [rip + social_request_next_at], rax
	vzeroupper
	call send_encrypted_packet
.L1ddc2:
	cmp dword ptr [rip + online_client_data_411efe8], 0
	je .L1dec0
.L1ddcf:
	cmp dword ptr [rip + pending_social_request], 0
	jne .L1dec0
	cmp dword ptr [rip + account_request_length], 0
	jne .L1dec0
	cmp dword ptr [rip + session_request_state], 0
	jne .L1dec0
	movzx eax, word ptr [rip + online_client_short_411eff2]
	lea rcx, [r12 + 500]
	lea rsi, [rip + server_member_list]
	inc eax
	mov word ptr [rip + online_client_short_411eff2], ax
	or eax, 49152
	mov word ptr [rip + social_request_token], ax
	mov word ptr [rip + server_member_list], ax
	mov qword ptr [rip + social_request_next_at], rcx
	mov rax, r12
	cmp dword ptr [rip + online_client_data_411efec], 0
	je .L1de42
	mov rax, qword ptr [rip + social_request_started_at]
.L1de42:
	vmovq xmm0, qword ptr [rip + online_client_long_ab6bd0]
	mov edi, 37
	mov edx, 168
	mov qword ptr [rip + social_request_started_at], rax
	vmovdqu xmmword ptr [rip + pending_social_request], xmm0
	vzeroupper
	call send_encrypted_packet
	lea rdi, [rip + string]
	mov esi, 160
	call qword ptr [rip + strnlen_ptr]
	mov esi, eax
	lea rdi, [rip + aVi2getherChatS]
	xor eax, eax
	call log_printf
	jmp .L1dec0
.L1de8f:
	mov eax, dword ptr [rip + pending_social_request]
	or eax, dword ptr [rip + online_client_data_411efe8]
	je .L1dec0
	lea rdi, [rip + aMessageNotSent]
	mov dword ptr [rip + pending_social_request], 0
	mov dword ptr [rip + online_client_data_411efe8], 0
	vzeroupper
	call show_online_notice
.L1dec0:
	cmp dword ptr [rip + online_client_data_35662a4], 0
	mov rax, qword ptr [rip + voice_talk_record]
	mov byte ptr [rsp + 64], 0
	mov qword ptr [rsp + 56], rax
	jne .L1deee
	xor edi, edi
	mov dword ptr [rip + online_client_data_35662a4], 1
	vzeroupper
	call load_or_save_online_config
.L1deee:
	cmp dword ptr [rip + is_online_connected], 2
	mov eax, dword ptr [rip + online_session_status]
	jne .L1dfd1
	cmp eax, 2
	jne .L1dfd1
	cmp r12, qword ptr [rip + online_client_long_35662d8]
	jb .L1dfd1
	mov qword ptr [rsp + 336], 0
	vzeroupper
	call read_online_menu_color
	cmp qword ptr [rsp + 56], 0
	mov ebx, eax
	je .L1df78
	mov rax, qword ptr [rsp + 56]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rax, [rax + 48732]
	je .L1df60
	lea rsi, [rsp + 64]
	mov rdi, rax
	mov edx, 1
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L1df78
.L1df60:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 64]
	mov rsi, rax
	mov ecx, 1
	call read_game_memory
.L1df78:
	movzx eax, byte ptr [rsp + 64]
	xor ecx, ecx
	lea rsi, [rsp + 336]
	mov edi, 40
	mov edx, 8
	cmp al, 7
	cmovb ecx, eax
	mov eax, ebx
	shr eax, 16
	mov byte ptr [rsp + 336], cl
	mov byte ptr [rsp + 338], al
	mov byte ptr [rsp + 339], bh
	mov byte ptr [rsp + 340], bl
	call send_encrypted_packet
	lea rax, [r12 + 1500]
	mov qword ptr [rip + online_client_long_35662d8], rax
	mov eax, dword ptr [rip + online_session_status]
.L1dfd1:
	cmp eax, 2
	je .L1e019
	cmp dword ptr [rip + received_roster_version], 0
	je .L1e019
	lea rbx, [rip + online_state_lock]
	mov rdi, rbx
	vzeroupper
	call qword ptr [rip + pthread_mutex_lock_ptr]
	lea rdi, [rip + online_player_data]
	mov edx, 526336
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov rdi, rbx
	mov dword ptr [rip + received_roster_version], 0
	call qword ptr [rip + pthread_mutex_unlock_ptr]
.L1e019:
	cmp dword ptr [rip + data_356629c], 1
	jne .L1e03e
	cmp dword ptr [rip + online_client_data_35662a0], 0
	je .L1e03e
	cmp r12, qword ptr [rip + online_client_data_35662a8]
	jb .L1e03e
	mov dword ptr [rip + online_client_data_35662a0], 0
.L1e03e:
	mov rax, qword ptr [rsp + 56]
	test rax, rax
	je .L1e0a4
	cmp rax, qword ptr [rip + last_menu_request_stamp]
	je .L1e0a4
	vpxor xmm0, xmm0, xmm0
	lea rdi, [rip + published_member_slots]
	mov edx, 1204
	mov esi, 255
	vmovdqu ymmword ptr [rip + online_client_block_35e6b5c], ymm0
	vmovdqu ymmword ptr [rip + online_client_block_35e6b3c], ymm0
	vmovdqu ymmword ptr [rip + online_client_block_35e6b1c], ymm0
	vmovdqu ymmword ptr [rip + online_client_block_35e6afc], ymm0
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov rax, qword ptr [rsp + 56]
	mov word ptr [rip + published_status_pair], 65535
	mov qword ptr [rip + last_menu_request_stamp], rax
.L1e0a4:
	lea rdi, [rip + online_state_lock]
	vzeroupper
	call qword ptr [rip + pthread_mutex_lock_ptr]
	cmp dword ptr [rip + online_session_status], 2
	mov eax, dword ptr [rip + session_member_count]
	sete cl
	test eax, eax
	setg dl
	and dl, cl
	cmp dl, 1
	jne .L1e460
	mov rcx, qword ptr [rsp + 56]
	lea r9, [rip + online_client_data_42f5189]
	xor edi, edi
	lea r10, [rip + session_member_slots]
	lea r11, [rip + online_player_data]
	lea r8, [rip + online_state_lock]
	mov dword ptr [rsp + 88], 0
	add rcx, 49948
	mov qword ptr [rsp + 320], rcx
	.byte 0x66,0x90
.L1e110:
	mov r14, rdi
	mov r15d, 2166136261
	shl r14, 5
	movzx ecx, byte ptr [r14 + r10 + 8]
	test cl, cl
	je .L1e147
	mov rdx, r9
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L1e130:
	movzx ecx, cl
	xor ecx, r15d
	imul r15d, ecx, 16777619
	movzx ecx, byte ptr [rdx]
	inc rdx
	test cl, cl
	jne .L1e130
.L1e147:
	add r14, r10
	movzx r13d, word ptr [r14]
	mov rbx, qword ptr [rip + server_message_stamp]
	mov ecx, 4294967295
	mov rdx, r11
	xor r12d, r12d
	jmp .L1e183
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1e170:
	mov ecx, r12d
.L1e173:
	inc r12
	add rdx, 16448
	cmp r12, 32
	je .L1e1f0
.L1e183:
	movzx esi, word ptr [rdx]
	cmp si, r13w
	je .L1e1d0
	test si, si
	je .L1e1b0
	test ecx, ecx
	jns .L1e173
	mov rsi, rbx
	sub rsi, qword ptr [rdx + 48]
	cmp rsi, 3001
	jae .L1e170
	jmp .L1e173
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1e1b0:
	test ecx, ecx
	js .L1e170
	mov esi, ecx
	imul rsi, rsi, 16448
	cmp word ptr [rsi + r8 + 96], 0
	jne .L1e170
	jmp .L1e173
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1e1d0:
	test r13w, r13w
	je .L1e240
	cmp r12, 32
	je .L1e1f6
	jmp .L1e2a5
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1e1f0:
	test r13w, r13w
	je .L1e240
.L1e1f6:
	test ecx, ecx
	js .L1e240
	mov r12d, ecx
	mov qword ptr [rsp + 128], rbx
	mov qword ptr [rsp + 96], rdi
	mov qword ptr [rsp + 328], r9
	imul rax, r12, 16448
	lea rbx, [rax + r8 + 96]
	cmp word ptr [rax + r8 + 96], r13w
	jne .L1e247
	mov rax, qword ptr [rbx + 56]
	mov qword ptr [rsp + 120], rax
	jmp .L1e250
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1e240:
	mov cl, 1
	jmp .L1e430
.L1e247:
	mov qword ptr [rsp + 120], 0
.L1e250:
	mov edx, 16448
	mov rdi, rbx
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov rax, qword ptr [rsp + 120]
	mov rcx, qword ptr [rsp + 128]
	mov rdi, qword ptr [rsp + 96]
	mov r9, qword ptr [rsp + 328]
	mov word ptr [rbx], r13w
	mov dword ptr [rbx + 8], 16777215
	lea r8, [rip + online_state_lock]
	lea r10, [rip + session_member_slots]
	lea r11, [rip + online_player_data]
	mov qword ptr [rbx + 56], rax
	mov qword ptr [rbx + 48], rcx
	mov rbx, rcx
.L1e2a5:
	imul rax, r12, 16448
	mov qword ptr [rsp + 128], rbx
	lea rbx, [rax + r8 + 96]
	mov eax, dword ptr [rax + r8 + 112]
	test eax, eax
	je .L1e30e
	cmp eax, r15d
	je .L1e30e
	test byte ptr [r14 + 4], 1
	jne .L1e30e
	mov qword ptr [rsp + 96], rdi
	mov edx, 16448
	mov rdi, rbx
	xor esi, esi
	mov r14, r9
	call qword ptr [rip + memset_ptr]
	mov rdi, qword ptr [rsp + 96]
	lea r11, [rip + online_player_data]
	lea r10, [rip + session_member_slots]
	mov r9, r14
	lea r8, [rip + online_state_lock]
	mov word ptr [rbx], r13w
	mov dword ptr [rbx + 8], 16777215
.L1e30e:
	mov rax, qword ptr [rsp + 128]
	mov dword ptr [rbx + 16], r15d
	mov qword ptr [rbx + 48], rax
	cmp qword ptr [rbx + 56], 0
	je .L1e332
	cmp qword ptr [rsp + 56], 0
	jne .L1e347
	jmp .L1e3d0
.L1e332:
	mov rax, qword ptr [rsp + 32]
	mov qword ptr [rbx + 56], rax
	cmp qword ptr [rsp + 56], 0
	je .L1e3d0
.L1e347:
	cmp byte ptr [rbx + 3], 2
	.byte 0x0f,0x85,0x7f,0x00,0x00,0x00
	mov eax, dword ptr [rbx + 12]
	cmp eax, dword ptr [r8 + 4*r12 + 526444]
	je .L1e3d0
	mov rsi, r12
	mov r15, r9
	mov r14, rdi
	lea rdx, [rbx + 64]
	shl rsi, 14
	add rsi, qword ptr [rsp + 320]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L1e397
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 16384
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L1e3a7
.L1e397:
	mov edi, dword ptr [rip + pid]
	mov ecx, 16384
	call write_game_memory
.L1e3a7:
	mov rdi, r14
	lea r8, [rip + online_state_lock]
	mov r9, r15
	lea r10, [rip + session_member_slots]
	lea r11, [rip + online_player_data]
	test eax, eax
	.byte 0x0f,0x84,0x7f,0x00,0x00,0x00
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L1e3d0:
	cmp byte ptr [rbx + 3], 2
	jne .L1e3e5
.L1e3d6:
	mov al, 1
	mov ecx, dword ptr [rbx + 12]
	cmp ecx, dword ptr [r8 + 4*r12 + 526444]
	je .L1e410
.L1e3e5:
	cmp byte ptr [rbx + 5], 0
	je .L1e3f1
	cmp byte ptr [rbx + 20], 0
	je .L1e405
.L1e3f1:
	mov rax, qword ptr [rsp + 32]
	sub rax, qword ptr [rbx + 56]
	cmp rax, 4000
	setae al
	jmp .L1e410
.L1e405:
	mov al, 1
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1e410:
	or al, byte ptr [rbx + 6]
	mov ecx, dword ptr [rsp + 88]
	add cl, al
	cmp dword ptr [rip + online_session_status], 2
	mov byte ptr [rbx + 6], al
	mov eax, dword ptr [rip + session_member_count]
	mov dword ptr [rsp + 88], ecx
	sete cl
.L1e430:
	inc rdi
	test cl, cl
	je .L1e46c
	movsxd rcx, eax
	add r9, 32
	cmp rdi, rcx
	jl .L1e110
	jmp .L1e46c
	mov eax, dword ptr [rbx + 12]
	mov dword ptr [r8 + 4*r12 + 526444], eax
	cmp byte ptr [rbx + 3], 2
	je .L1e3d6
	jmp .L1e3e5
.L1e460:
	mov dword ptr [rsp + 88], 0
	xor ebx, ebx
	jmp .L1e474
.L1e46c:
	mov r12, qword ptr [rsp + 32]
	mov rbx, rdi
.L1e474:
	lea r14, [rip + online_state_lock]
	mov rdi, r14
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	cmp qword ptr [rsp + 56], 0
	je .L1e899
	mov eax, dword ptr [rsp + 88]
	cmp byte ptr [rip + published_status_pair], bl
	jne .L1e4a4
	cmp byte ptr [rip + online_client_data_35e6af9], al
	je .L1e4f8
.L1e4a4:
	mov rcx, qword ptr [rsp + 56]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov byte ptr [rsp + 336], bl
	mov byte ptr [rsp + 337], al
	lea rax, [rcx + 48736]
	je .L1e8a3
	lea rsi, [rsp + 336]
	mov rdi, rax
	mov edx, 2
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	jne .L1e4f8
.L1e4e9:
	movzx eax, word ptr [rsp + 336]
	mov word ptr [rip + published_status_pair], ax
.L1e4f8:
	mov eax, dword ptr [rip + online_session_status]
	cmp eax, 2
	setne cl
	cmp byte ptr [rip + published_member_slots], 0
	sete dl
	test cl, dl
	jne .L1ed6c
	cmp r12, qword ptr [rip + invite_cooldown_until]
	jb .L1ed6c
	lea rax, [r12 + 250]
	lea rdi, [rsp + 336]
	mov edx, 1204
	xor esi, esi
	lea rbx, [rip + online_state_lock]
	xor r15d, r15d
	mov qword ptr [rip + invite_cooldown_until], rax
	call qword ptr [rip + memset_ptr]
	mov rdi, rbx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	cmp dword ptr [rip + online_session_status], 2
	jne .L1e820
	lea rdx, [rsp + 388]
	lea rsi, [rip + session_member_slots]
	xor r15d, r15d
	xor r12d, r12d
.L1e57c:
	movsxd rax, dword ptr [rip + session_member_count]
	cmp r12, rax
	jge .L1e81b
	cmp r15, 31
	ja .L1e81b
	lea rcx, [r12 + 1]
	shl r12, 5
	neg rax
	lea r13, [r12 + rsi + 8]
	mov r12, rcx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L1e5b0:
	movzx ecx, word ptr [r13 - 8]
	test cx, cx
	jne .L1e5d1
	lea rcx, [rax + r12 + 1]
	inc r12
	add r13, 32
	cmp rcx, 1
	jne .L1e5b0
	jmp .L1e81b
.L1e5d1:
	lea rax, [r15 + 8*r15]
	lea rbx, [rdx + 4*rax]
	lea rdx, [rip + online_client_data_35662f8]
	xor eax, eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1e5f0:
	movzx esi, word ptr [rdx - 8]
	cmp si, cx
	je .L1e615
	inc rax
	add rdx, 16448
	cmp rax, 32
	jne .L1e5f0
	mov edi, 16777215
	mov eax, 32
	jmp .L1e617
.L1e615:
	mov edi, dword ptr [rdx]
.L1e617:
	movzx edx, byte ptr [r13 - 4]
	and edx, 1
	mov r8d, edx
	shl r8d, 24
	or r8d, edi
	mov dword ptr [rbx], r8d
	movzx r8d, word ptr [r13 - 6]
	mov word ptr [rbx + 8], r8w
	cmp si, cx
	jne .L1e67f
	mov ecx, eax
	lea r8, [rip + online_state_lock]
	imul rsi, rcx, 16448
	cmp byte ptr [rsi + r8 + 99], 2
	movzx edi, byte ptr [rsi + r8 + 98]
	mov byte ptr [rbx + 10], dil
	jne .L1e683
	lea rsi, [rsi + r8 + 96]
	mov ecx, dword ptr [r8 + 4*rcx + 526444]
	cmp ecx, dword ptr [rsi + 12]
	mov esi, 255
	cmovne eax, esi
	mov esi, 0
	cmovne ecx, esi
	jmp .L1e687
.L1e67f:
	mov byte ptr [rbx + 10], 0
.L1e683:
	xor ecx, ecx
	mov al, -1
.L1e687:
	mov byte ptr [rbx + 11], al
	mov dword ptr [rbx + 4], ecx
	mov rcx, r13
	test dl, dl
	je .L1e6bb
	cmp byte ptr [rip + login_file_record], 0
	lea rdx, [rip + src]
	lea rax, [rip + login_file_record]
	mov rcx, rdx
	cmovne rcx, rax
	cmp dword ptr [rip + login_state], 4
	cmovne rcx, rdx
.L1e6bb:
	add rbx, 12
	mov esi, 24
	lea rdx, [rip + aS]
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	test byte ptr [r13 - 4], 1
	lea r8, [rip + notice_record]
	je .L1e7fc
	cmp byte ptr [rip + notice_display_mode], 1
	lea rcx, [rip + aYou]
	jne .L1e774
	mov edx, dword ptr [rip + notice_record]
	lea rcx, [rip + aYou]
	lea eax, [rdx - 131072]
	cmp eax, 4294836225
	jb .L1e774
	xor eax, eax
	jmp .L1e722
.L1e716:
	mov eax, ecx
	mov ecx, edx
	inc eax
.L1e71c:
	mov edx, ecx
	cmp eax, ecx
	jae .L1e76d
.L1e722:
	lea ecx, [rdx + rax]
	shr ecx
	lea esi, [8*rcx]
	mov edi, dword ptr [rsi + r8 + 8]
	cmp edi, 1354289307
	jbe .L1e716
	cmp edi, 1354289308
	jne .L1e71c
	mov eax, dword ptr [rsi + r8 + 12]
	lea rcx, [rip + aYou]
	cmp rax, 1048574
	ja .L1e774
	cmp byte ptr [rax + r8], 0
	lea rcx, [r8 + rax]
	lea rax, [rip + aYou]
	cmove rcx, rax
	jmp .L1e774
.L1e76d:
	lea rcx, [rip + aYou]
.L1e774:
	mov esi, 16
	lea rdi, [rsp + 160]
	lea rdx, [rip + aS_0]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	mov r13d, eax
	call qword ptr [rip + strlen_ptr]
	cmp r13d, 15
	mov edx, 15
	mov ecx, 23
	cmovl edx, r13d
	sub ecx, edx
	cmp ecx, eax
	cmovge ecx, eax
	test ecx, ecx
	jle .L1e7ce
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1e7c0:
	mov eax, ecx
	cmp byte ptr [rbx + rax], -65
	jg .L1e7ce
	dec ecx
	jg .L1e7c0
	xor ecx, ecx
.L1e7ce:
	cmp r13d, 11
	jg .L1e7fc
	movsxd rax, ecx
	mov esi, 24
	lea rdx, [rip + aS]
	lea rcx, [rsp + 160]
	add rbx, rax
	sub rsi, rax
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
.L1e7fc:
	inc r15
	cmp dword ptr [rip + online_session_status], 2
	lea rdx, [rsp + 388]
	lea rsi, [rip + session_member_slots]
	je .L1e57c
.L1e81b:
	mov r12, qword ptr [rsp + 32]
.L1e820:
	lea rdi, [rip + online_state_lock]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov eax, dword ptr [rip + online_client_data_35662b0]
	cmp eax, r15d
	jl .L1e844
	xor eax, eax
	mov dword ptr [rip + online_client_data_35662b0], 0
.L1e844:
	cmp byte ptr [rip + online_client_data_36c1334], 1
	mov byte ptr [rsp + 336], r15b
	mov byte ptr [rsp + 337], al
	lea rax, [rip + aPublic]
	lea rcx, [rip + aPrivate]
	cmove rcx, rax
	movzx esi, byte ptr [rcx]
	test sil, sil
	je .L1e8cb
	lea rdx, [rcx + 1]
	mov eax, 2166136261
	nop dword ptr [rax]
.L1e880:
	movzx esi, sil
	xor esi, eax
	imul eax, esi, 16777619
	movzx esi, byte ptr [rdx]
	inc rdx
	test sil, sil
	jne .L1e880
	jmp .L1e8d0
.L1e899:
	mov byte ptr [rsp + 16], 0
	jmp .L1ee06
.L1e8a3:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 336]
	mov rsi, rax
	mov ecx, 2
	call write_game_memory
	test eax, eax
	jne .L1e4f8
	jmp .L1e4e9
.L1e8cb:
	mov eax, 2166136261
.L1e8d0:
	cmp byte ptr [rip + notice_display_mode], 1
	lea rdi, [rsp + 340]
	jne .L1e8fb
	mov r8d, dword ptr [rip + notice_record]
	lea edx, [r8 - 131072]
	cmp edx, 4294836225
	jae .L1e9b4
.L1e8fb:
	movzx eax, byte ptr [rip + online_client_data_36c1335]
	mov edx, 32
	mov esi, 48
	mov r8d, r15d
	test al, al
	cmovne edx, eax
	xor eax, eax
	movzx r9d, dl
	lea rdx, [rip + aSDD]
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rip + published_member_slots]
	lea rdi, [rsp + 336]
	mov edx, 1204
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L1ed66
	mov rax, qword ptr [rsp + 56]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rax, [rax + 48744]
	je .L1ea0e
	lea rsi, [rsp + 336]
	mov rdi, rax
	mov edx, 1204
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	jne .L1ed66
	jmp .L1ea31
.L1e989:
	lea rdi, [rip + aMessageNotSent]
	mov dword ptr [rip + pending_social_request], 0
	vzeroupper
	call show_online_notice
	cmp dword ptr [rip + online_client_data_411efe8], 0
	jne .L1ddcf
	jmp .L1dec0
.L1e9b4:
	xor esi, esi
	lea rdx, [rip + notice_record]
	jmp .L1e9d4
	nop
.L1e9c0:
	mov esi, r9d
	mov r9d, r8d
	inc esi
.L1e9c8:
	mov r8d, r9d
	cmp esi, r9d
	jae .L1e8fb
.L1e9d4:
	lea r9d, [r8 + rsi]
	shr r9d
	lea r10d, [8*r9]
	cmp dword ptr [r10 + rdx + 8], eax
	jb .L1e9c0
	ja .L1e9c8
	mov eax, dword ptr [r10 + rdx + 12]
	cmp rax, 1048574
	ja .L1e8fb
	cmp byte ptr [rax + rdx], 0
	lea rsi, [rdx + rax]
	cmovne rcx, rsi
	jmp .L1e8fb
.L1ea0e:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 336]
	mov rsi, rax
	mov ecx, 1204
	call write_game_memory
	test eax, eax
	jne .L1ed66
.L1ea31:
	mov eax, dword ptr [rip + online_client_int_35662d0]
	lea rdi, [rip + published_member_slots]
	lea rsi, [rsp + 336]
	mov edx, 1204
	inc eax
	mov dword ptr [rip + online_client_int_35662d0], eax
	mov dword ptr [rsp + 160], eax
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rsp + 56]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rax, [rax + 48740]
	je .L1ed4b
	lea rsi, [rsp + 160]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L1ed66
.L1ea98:
	mov dword ptr [rip + account_request_length], 0
	mov byte ptr [rip + account_request_payload], 0
	mov byte ptr [rip + account_request_payload_b], 0
	mov byte ptr [rip + account_request_payload_c], 0
	mov byte ptr [rip + data_411e6be], 0
	mov byte ptr [rip + account_request_payload_d], 0
	mov byte ptr [rip + data_411e6c0], 0
	mov byte ptr [rip + data_411e6c1], 0
	mov byte ptr [rip + data_411e6c2], 0
	mov byte ptr [rip + data_411e6c3], 0
	mov byte ptr [rip + data_411e6c4], 0
	mov byte ptr [rip + data_411e6c5], 0
	mov byte ptr [rip + data_411e6c6], 0
	mov byte ptr [rip + data_411e6c7], 0
	mov byte ptr [rip + data_411e6c8], 0
	mov byte ptr [rip + data_411e6c9], 0
	mov byte ptr [rip + data_411e6ca], 0
	mov byte ptr [rip + data_411e6cb], 0
	mov byte ptr [rip + data_411e6cc], 0
	mov byte ptr [rip + data_411e6cd], 0
	mov byte ptr [rip + data_411e6ce], 0
	cmp dword ptr [rip + login_state], 4
	je .L1dc71
	xor edi, edi
	vzeroupper
	call build_login_qr_code
	vmovdqu ymm0, ymmword ptr [rip + online_client_block_a7d77c]
	movabs rax, 30243645579093358
	lea rsi, [rip + online_client_block_a7d77c]
	lea rdi, [rip + aVi2getherS]
	mov byte ptr [rip + online_status_revision], 0
	mov qword ptr [rip + online_client_data_35e70b7], rax
	xor eax, eax
	vmovdqu ymmword ptr [rip + online_status_text], ymm0
	vzeroupper
	call log_printf
	movzx eax, byte ptr [rip + online_menu_revision]
	mov ecx, 1
	inc al
	movzx eax, al
	cmovne ecx, eax
	mov byte ptr [rip + online_menu_revision], cl
	mov byte ptr [rip + online_status_revision], cl
	jmp .L1dc71
.L1ebaa:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 48]
	mov rsi, rax
	mov ecx, 4
	call read_game_memory
	test eax, eax
	jne .L1d829
.L1ebca:
	mov rax, qword ptr [rsp + 16]
	mov byte ptr [rsp + 44], 0
	cmp rax, qword ptr [rip + voice_talk_record]
	je .L1ece5
	cmp byte ptr [rip + notice_display_mode], 0
	mov qword ptr [rsp + 336], 0
	mov dword ptr [rsp + 160], 0
	jne .L1ec54
	lea rsi, [rsp + 336]
	lea rdx, [rsp + 160]
	mov edi, 1048576
	call load_language_file
	test eax, eax
	mov eax, dword ptr [rsp + 160]
	sete cl
	cmp eax, 1048576
	setb dl
	and dl, cl
	cmp dl, 1
	jne .L1ec54
	mov rsi, qword ptr [rsp + 336]
	mov edx, eax
	lea rdi, [rip + notice_record]
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rip + notice_display_mode], 1
.L1ec54:
	mov rbx, qword ptr [rip + memset_ptr]
	lea rdi, [rip + player_list_block]
	mov edx, 75368
	xor esi, esi
	call rbx
	lea rdi, [rip + previous_player_rows]
	mov edx, 75336
	mov esi, 255
	call rbx
	vmovq xmm0, qword ptr [rsp + 68]
	mov eax, dword ptr [rsp + 48]
	mov rsi, qword ptr [rsp + 16]
	add eax, -9
	mov qword ptr [rip + voice_talk_record], rsi
	vpshufd xmm0, xmm0, 225
	vmovq qword ptr [rip + menu_request_header], xmm0
	cmp eax, -8
	ja .L1ecd2
	add rsi, 48456
	lea rax, [rsp + 48]
	mov edx, 4
	mov dword ptr [rsp + 48], 8
	mov rdi, rsi
	mov rsi, rax
	call write_menu_memory
	mov rsi, qword ptr [rsp + 16]
.L1ecd2:
	lea rdi, [rip + aVi2getherOnlin]
	xor eax, eax
	call log_printf
	mov rax, qword ptr [rsp + 16]
.L1ece5:
	add rax, 48735
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L1f79e
	lea rsi, [rsp + 44]
	mov rdi, rax
	mov edx, 1
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L1f7b6
.L1ed11:
	mov eax, dword ptr [rip + login_state]
	and eax, -2
	cmp eax, 2
	jne .L1f76f
	cmp r12, qword ptr [rip + login_code_expires_at]
	jb .L1f76f
	xor edi, edi
	vzeroupper
	call build_login_qr_code
	lea rdi, [rip + aTheCodeExpired]
	call set_online_status_text
	jmp .L1dd5b
.L1ed4b:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 160]
	mov rsi, rax
	mov ecx, 4
	call write_game_memory
.L1ed66:
	mov eax, dword ptr [rip + online_session_status]
.L1ed6c:
	cmp eax, 2
	jne .L1edbb
	mov eax, dword ptr [rip + data_356629c]
	test eax, eax
	je .L1eda3
	cmp eax, 1
	jne .L1edbb
	cmp dword ptr [rip + online_client_data_35662a0], 0
	je .L1edbb
	mov rax, qword ptr [rsp + 56]
	cmp qword ptr [rip + last_menu_request_stamp], rax
	sete al
	cmp r12, qword ptr [rip + online_client_data_35662a8]
	jae .L1edbb
	jmp .L1edbd
.L1eda3:
	mov rax, qword ptr [rsp + 56]
	cmp qword ptr [rip + last_menu_request_stamp], rax
	sete al
	cmp dword ptr [rip + online_client_data_35662a0], 0
	je .L1edbd
.L1edbb:
	xor eax, eax
.L1edbd:
	mov byte ptr [rsp + 16], al
	mov rax, qword ptr [rsp + 56]
	add rax, 48733
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L1edee
	lea rsi, [rsp + 16]
	mov rdi, rax
	mov edx, 1
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L1ee06
.L1edee:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 16]
	mov rsi, rax
	mov ecx, 1
	call write_game_memory
.L1ee06:
	mov rdi, r14
	call qword ptr [rip + pthread_mutex_lock_ptr]
	xor r13d, r13d
	xor ecx, ecx
	xor eax, eax
	jmp .L1ee3e
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1ee20:
	add r13d, esi
	xor esi, esi
	cmp dl, 3
	sete sil
	add rcx, 16448
	or eax, esi
	cmp rcx, 526336
	je .L1ee75
.L1ee3e:
	movzx edx, byte ptr [rcx + r14 + 99]
	mov esi, 1
	cmp dl, 1
	je .L1ee20
	xor esi, esi
	cmp word ptr [rcx + r14 + 96], 0
	je .L1ee20
	test dl, dl
	jne .L1ee20
	cmp byte ptr [rcx + r14 + 116], 0
	je .L1ee20
	xor esi, esi
	cmp r12, qword ptr [rcx + r14 + 136]
	setae sil
	jmp .L1ee20
.L1ee75:
	add r13d, eax
	cmp r13d, dword ptr [rip + data_3566298]
	.byte 0x0f,0x8e,0x7f,0x00,0x00,0x00
	mov r15, qword ptr [rip + pthread_create_ptr]
	mov r12, qword ptr [rip + pthread_attr_destroy_ptr]
	lea rbx, [rsp + 160]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1eea0:
	mov eax, dword ptr [rip + data_3566298]
	cmp eax, 2
	jg .L1ef04
	mov rdi, rbx
	call qword ptr [rip + pthread_attr_init_ptr]
	mov rdi, rbx
	mov esi, 1
	call qword ptr [rip + pthread_attr_setdetachstate_ptr]
	mov esi, 1048576
	mov rdi, rbx
	call qword ptr [rip + pthread_attr_setstacksize_ptr]
	lea rdi, [rsp + 336]
	mov rsi, rbx
	lea rdx, [rip + download_avatars_thread]
	xor ecx, ecx
	call r15
	mov rdi, rbx
	mov r14d, eax
	call r12
	test r14d, r14d
	jne .L1ef04
	inc dword ptr [rip + data_3566298]
	cmp r13d, dword ptr [rip + data_3566298]
	jg .L1eea0
.L1ef04:
	lea rdi, [rip + online_state_lock]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	cmp dword ptr [rip + online_client_int_4429edc], 0
	mov r12, qword ptr [rip + voice_talk_record]
	mov byte ptr [rsp + 18], 0
	mov word ptr [rsp + 16], 1
	mov byte ptr [rsp + 48], 0
	mov dword ptr [rsp + 64], 0
	jne .L1f0df
	lea rdi, [rip + new]
	lea rsi, [rip + aRb]
	mov dword ptr [rip + online_client_int_4429edc], 1
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L1f086
	lea rbx, [rip + recent_players_header]
	mov esi, 1
	mov edx, 264
	mov rcx, rax
	mov r14, rax
	mov rdi, rbx
	call qword ptr [rip + fread_ptr]
	xor r15d, r15d
	cmp rax, 264
	jne .L1efa7
	cmp dword ptr [rip + recent_players_header], 826361650
	jne .L1efa7
	cmp dword ptr [rip + online_client_data_4429dbc], 9
	setb r15b
.L1efa7:
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
	mov eax, dword ptr [rip + online_client_data_4429dbc]
	test eax, eax
	setne cl
	and cl, r15b
	cmp cl, 1
	jne .L1f081
	vbroadcastss xmm0, dword ptr [rip + int_aee1b8]
	vmovss xmm1, dword ptr [rip + online_client_int_aee294]
	vmovss xmm2, dword ptr [rip + online_client_int_aedf5c]
	vmovss xmm3, dword ptr [rip + int_aedbe8]
	vmovss xmm4, dword ptr [rip + int_aee014]
	mov eax, eax
	xor ecx, ecx
	vpxor xmm5, xmm5, xmm5
	shl rax, 5
	jmp .L1f00f
	.byte 0x66,0x90
.L1f000:
	xor edx, edx
.L1f002:
	mov byte ptr [rcx + rbx + 33], dl
	add rcx, 32
	cmp rax, rcx
	je .L1f081
.L1f00f:
	cmp byte ptr [rcx + rbx + 32], 1
	movzx edx, byte ptr [rcx + rbx + 33]
	sete byte ptr [rcx + rbx + 32]
	cmp dl, 1
	jne .L1f000
	vmovss xmm6, dword ptr [rcx + rbx + 16]
	vandps xmm7, xmm6, xmm0
	vucomiss xmm1, xmm7
	jbe .L1f000
	vmovss xmm7, dword ptr [rcx + rbx + 20]
	vandps xmm8, xmm7, xmm0
	vucomiss xmm1, xmm8
	jbe .L1f000
	vmovss xmm8, dword ptr [rcx + rbx + 24]
	xor edx, edx
	vucomiss xmm8, xmm2
	jbe .L1f002
	vucomiss xmm3, xmm8
	jbe .L1f002
	vmovss xmm8, dword ptr [rcx + rbx + 28]
	vandps xmm8, xmm8, xmm0
	vucomiss xmm4, xmm8
	jbe .L1f000
	vcmpneqss xmm7, xmm7, xmm5
	vcmpneqss xmm6, xmm6, xmm5
	vorps xmm6, xmm6, xmm7
	vmovd edx, xmm6
	and dl, 1
	jmp .L1f002
.L1f081:
	test r15b, r15b
	jne .L1f0df
.L1f086:
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rip + online_client_long_4429eb8], 0
	vmovdqu ymmword ptr [rip + recent_players_header], ymm0
	vmovdqu ymmword ptr [rip + online_client_block_4429e98], ymm0
	vmovdqu ymmword ptr [rip + online_client_block_4429e78], ymm0
	vmovdqu ymmword ptr [rip + online_client_block_4429e58], ymm0
	vmovdqu ymmword ptr [rip + online_client_block_4429e38], ymm0
	vmovdqu ymmword ptr [rip + online_client_block_4429e18], ymm0
	vmovdqu ymmword ptr [rip + online_client_block_4429df8], ymm0
	vmovdqu ymmword ptr [rip + recent_player_records], ymm0
	mov dword ptr [rip + recent_players_header], 826361650
.L1f0df:
	mov rax, qword ptr [rip + account_discord_id]
	test rax, rax
	je .L1f13d
	mov rcx, rax
	movabs rsi, -4658895280553007687
	movabs rdx, -7723592293110705685
	mov r13d, 2
	shr rcx, 30
	xor rcx, rax
	imul rsi, rcx
	mov rcx, rsi
	shr rcx, 27
	xor rcx, rsi
	imul rdx, rcx
	mov rcx, rdx
	shr rcx, 31
	xor rcx, rdx
	cmp rcx, 3
	cmovae r13, rcx
	test r12, r12
	jne .L1f16c
	jmp .L2099d
.L1f13d:
	cmp dword ptr [rip + online_client_data_4429dbc], 0
	mov r13d, 1
	mov eax, 1
	je .L1f158
	mov rax, qword ptr [rip + online_client_data_4429dc0]
.L1f158:
	cmp dword ptr [rip + is_logged_in], 0
	cmovne r13, rax
	test r12, r12
	je .L2099d
.L1f16c:
	cmp r13, qword ptr [rip + online_client_long_4429ec0]
	jne .L1f1ec
	cmp r12, qword ptr [rip + online_client_long_4429ec8]
	jne .L1f1ec
	mov ebx, dword ptr [rip + is_voice_option_enabled]
	cmp dword ptr [rip + saved_voice_option], ebx
	je .L1f4d4
	mov eax, dword ptr [rip + online_client_data_4429dbc]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rsp + 352], 0
	vmovdqa xmmword ptr [rsp + 336], xmm0
	test rax, rax
	je .L1f1de
	lea rdx, [rip + online_client_data_4429dc0]
	xor ecx, ecx
	nop dword ptr [rax]
.L1f1c0:
	cmp qword ptr [rdx], r13
	je .L1f262
	inc rcx
	add rdx, 32
	cmp rax, rcx
	jne .L1f1c0
	cmp eax, 7
	ja .L1f43c
.L1f1de:
	lea ecx, [rax + 1]
	mov dword ptr [rip + online_client_data_4429dbc], ecx
	jmp .L1f43e
.L1f1ec:
	mov eax, dword ptr [rip + online_client_data_4429dbc]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rsp + 352], 0
	vmovdqa xmmword ptr [rsp + 336], xmm0
	test rax, rax
	je .L1f236
	lea rdx, [rip + online_client_data_4429dc0]
	xor ecx, ecx
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1f220:
	cmp qword ptr [rdx], r13
	je .L1f241
	inc rcx
	add rdx, 32
	cmp rax, rcx
	jne .L1f220
	cmp eax, 7
	ja .L1f286
.L1f236:
	lea ecx, [rax + 1]
	mov dword ptr [rip + online_client_data_4429dbc], ecx
	jmp .L1f288
.L1f241:
	vmovdqu xmm0, xmmword ptr [rdx + 8]
	mov rax, qword ptr [rdx + 24]
	mov rbx, qword ptr [rdx]
	mov qword ptr [rsp + 352], rax
	mov eax, ecx
	vmovdqa xmmword ptr [rsp + 336], xmm0
	jmp .L1f28b
.L1f262:
	vmovdqu xmm0, xmmword ptr [rdx + 8]
	mov rax, qword ptr [rdx + 24]
	mov r14, qword ptr [rdx]
	mov qword ptr [rsp + 352], rax
	mov eax, ecx
	vmovdqa xmmword ptr [rsp + 336], xmm0
	jmp .L1f441
.L1f286:
	dec eax
.L1f288:
	mov rbx, r13
.L1f28b:
	mov edx, eax
	lea rdi, [rip + online_client_data_4429de0]
	lea rsi, [rip + online_client_data_4429dc0]
	shl rdx, 5
	vzeroupper
	call qword ptr [rip + memmove_ptr]
	vmovdqa xmm0, xmmword ptr [rsp + 336]
	mov rax, qword ptr [rsp + 352]
	mov ecx, dword ptr [rip + is_voice_option_enabled]
	mov qword ptr [rip + online_client_data_4429dc0], rbx
	test al, al
	mov qword ptr [rip + recent_player_records], rax
	setne al
	test ecx, ecx
	sete dl
	and dl, al
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	vmovdqu xmmword ptr [rip + online_client_data_4429dc8], xmm0
	mov byte ptr [rsp + 17], dl
	movzx eax, byte ptr [rip + online_client_data_4429dd9]
	mov dword ptr [rip + saved_voice_option], ecx
	mov byte ptr [rsp + 18], al
	lea rax, [r12 + 601144]
	je .L1f31d
	lea rsi, [rsp + 64]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L1f335
.L1f31d:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 64]
	mov rsi, rax
	mov ecx, 4
	call read_game_memory
.L1f335:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rax, [r12 + 601143]
	je .L1f35f
	lea rsi, [rsp + 48]
	mov rdi, rax
	mov edx, 1
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L1f377
.L1f35f:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 48]
	mov rsi, rax
	mov ecx, 1
	call write_game_memory
.L1f377:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rax, [r12 + 601124]
	je .L1f3ab
	lea rsi, [rip + online_client_data_4429dc8]
	mov rdi, rax
	mov edx, 16
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	jne .L20a85
	jmp .L1f3cd
.L1f3ab:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + online_client_data_4429dc8]
	mov rsi, rax
	mov ecx, 16
	call write_game_memory
	test eax, eax
	jne .L20a85
.L1f3cd:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rax, [r12 + 601140]
	je .L1f3ff
	lea rsi, [rsp + 16]
	mov rdi, rax
	mov edx, 3
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	jne .L20a85
	jmp .L1f41f
.L1f3ff:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 16]
	mov rsi, rax
	mov ecx, 3
	call write_game_memory
	test eax, eax
	jne .L20a85
.L1f41f:
	mov eax, dword ptr [rsp + 64]
	mov qword ptr [rip + online_client_long_4429ec0], r13
	mov qword ptr [rip + online_client_long_4429ec8], r12
	mov dword ptr [rip + menu_box_last_value], eax
	jmp .L20a85
.L1f43c:
	dec eax
.L1f43e:
	mov r14, r13
.L1f441:
	mov edx, eax
	lea rdi, [rip + online_client_data_4429de0]
	lea rsi, [rip + online_client_data_4429dc0]
	shl rdx, 5
	vzeroupper
	call qword ptr [rip + memmove_ptr]
	mov rax, qword ptr [rsp + 352]
	vmovdqa xmm0, xmmword ptr [rsp + 336]
	mov qword ptr [rip + online_client_data_4429dc0], r14
	lea rdx, [rsp + 17]
	lea rsi, [r12 + 601141]
	test al, al
	mov qword ptr [rip + recent_player_records], rax
	setne al
	test ebx, ebx
	sete cl
	and cl, al
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	vmovdqu xmmword ptr [rip + online_client_data_4429dc8], xmm0
	mov byte ptr [rsp + 17], cl
	je .L1f581
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 1
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	jne .L1f4d4
.L1f4c8:
	mov eax, dword ptr [rip + is_voice_option_enabled]
	mov dword ptr [rip + saved_voice_option], eax
.L1f4d4:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rbx, [r12 + 601143]
	je .L1f505
	lea rsi, [rsp + 48]
	mov rdi, rbx
	mov edx, 1
	xor ecx, ecx
	vzeroupper
	call copy_game_memory_direct
	test eax, eax
	je .L1f528
	jmp .L1f683
.L1f505:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 48]
	mov rsi, rbx
	mov ecx, 1
	vzeroupper
	call read_game_memory
	test eax, eax
	jne .L1f683
.L1f528:
	cmp byte ptr [rsp + 48], 1
	jne .L1f683
	mov eax, dword ptr [rip + online_client_data_4429dbc]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rsp + 352], 0
	vmovdqa xmmword ptr [rsp + 336], xmm0
	test rax, rax
	je .L1f576
	lea rdx, [rip + online_client_data_4429dc0]
	xor ecx, ecx
.L1f560:
	cmp qword ptr [rdx], r13
	je .L1f59e
	inc rcx
	add rdx, 32
	cmp rax, rcx
	jne .L1f560
	cmp eax, 7
	ja .L1f5bf
.L1f576:
	lea ecx, [rax + 1]
	mov dword ptr [rip + online_client_data_4429dbc], ecx
	jmp .L1f5c1
.L1f581:
	mov edi, dword ptr [rip + pid]
	mov ecx, 1
	call write_game_memory
	test eax, eax
	jne .L1f4d4
	jmp .L1f4c8
.L1f59e:
	vmovdqu xmm0, xmmword ptr [rdx + 8]
	mov rax, qword ptr [rdx + 24]
	mov r14, qword ptr [rdx]
	mov qword ptr [rsp + 352], rax
	mov eax, ecx
	vmovdqa xmmword ptr [rsp + 336], xmm0
	jmp .L1f5c4
.L1f5bf:
	dec eax
.L1f5c1:
	mov r14, r13
.L1f5c4:
	mov edx, eax
	lea rdi, [rip + online_client_data_4429de0]
	lea rsi, [rip + online_client_data_4429dc0]
	shl rdx, 5
	call qword ptr [rip + memmove_ptr]
	cmp dword ptr [rip + is_voice_option_enabled], 0
	vmovdqa xmm0, xmmword ptr [rsp + 336]
	mov rax, qword ptr [rsp + 352]
	mov qword ptr [rip + online_client_data_4429dc0], r14
	mov byte ptr [rsp + 48], 0
	mov qword ptr [rip + recent_player_records], rax
	mov rax, qword ptr [rsp + 32]
	sete byte ptr [rsp + 44]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	vmovdqu xmmword ptr [rip + online_client_data_4429dc8], xmm0
	mov byte ptr [rip + recent_player_records], 1
	mov dword ptr [rip + has_menu_box_value], 1
	mov qword ptr [rip + recent_players_save_at], rax
	lea rax, [r12 + 601141]
	je .L1f720
	lea rsi, [rsp + 44]
	mov rdi, rax
	mov edx, 1
	mov ecx, 1
	call copy_game_memory_direct
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L1f745
.L1f66c:
	lea rsi, [rsp + 48]
	mov rdi, rbx
	mov edx, 1
	mov ecx, 1
	call copy_game_memory_direct
.L1f683:
	cmp dword ptr [rip + online_session_status], 2
	jne .L2099d
.L1f690:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rax, [r12 + 601144]
	je .L1f6bf
	lea rsi, [rsp + 64]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	jne .L2099d
	jmp .L1f6df
.L1f6bf:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 64]
	mov rsi, rax
	mov ecx, 4
	call read_game_memory
	test eax, eax
	jne .L2099d
.L1f6df:
	mov eax, dword ptr [rsp + 64]
	cmp eax, dword ptr [rip + menu_box_last_value]
	je .L2099d
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rax, [r12 + 601148]
	je .L208e3
	lea rsi, [rsp + 160]
	mov rdi, rax
	mov edx, 16
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L208fe
.L1f720:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 44]
	mov rsi, rax
	mov ecx, 1
	call write_game_memory
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	jne .L1f66c
.L1f745:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 48]
	mov rsi, rbx
	mov ecx, 1
	call write_game_memory
	cmp dword ptr [rip + online_session_status], 2
	je .L1f690
	jmp .L2099d
.L1f76f:
	cmp eax, 2
	jne .L1dd5b
	cmp r12, qword ptr [rip + account_poll_at]
	jb .L1dd5b
	lea rax, [r12 + 2000]
	mov edi, 33
	mov qword ptr [rip + account_poll_at], rax
	jmp .L1dcdc
.L1f79e:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 44]
	mov rsi, rax
	mov ecx, 1
	call read_game_memory
.L1f7b6:
	movzx eax, byte ptr [rsp + 76]
	movzx ecx, byte ptr [rsp + 44]
	cmp dword ptr [rip + notice_setting_value], eax
	jne .L1f7ea
	cmp cl, byte ptr [rip + notice_setting_byte]
	jne .L1f7ea
	mov edx, dword ptr [rsp + 48]
	mov esi, dword ptr [rsp + 72]
	cmp esi, dword ptr [rip + menu_request_header]
	jne .L1f7ee
	cmp dword ptr [rip + online_menu_selected_id], edx
	je .L1f7f9
	jmp .L1f7ee
.L1f7ea:
	mov edx, dword ptr [rsp + 48]
.L1f7ee:
	mov qword ptr [rip + player_list_block], 0
.L1f7f9:
	lea esi, [rdx - 2]
	mov edi, 8
	mov dword ptr [rip + notice_setting_value], eax
	mov byte ptr [rip + notice_setting_byte], cl
	cmp esi, 7
	cmovb edi, edx
	mov dword ptr [rip + online_menu_selected_id], edi
	test eax, eax
	je .L1f838
	mov eax, dword ptr [rip + online_client_int_42f61b0]
	lea ecx, [rax + 1]
	mov dword ptr [rip + online_client_int_42f61b0], ecx
	test eax, eax
	jne .L1f838
	mov rdi, r15
	call connect_online_if_needed
.L1f838:
	mov ecx, dword ptr [rsp + 72]
	mov eax, dword ptr [rip + menu_request_header]
	sub ecx, eax
	test ecx, ecx
	jle .L20742
	vpbroadcastd ymm0, dword ptr [rip + int_aedf08]
	lea r13, [rip + aVi2getherS]
	lea r15, [rip + clock_sample_table]
	lea r14, [rip + jpt_1F913]
	vmovdqa ymmword ptr [rsp + 128], ymm0
	jmp .L1f8bc
	mov eax, dword ptr [rip + voice_talk_mode]
	xor ecx, ecx
	inc eax
	and eax, 3
	mov dword ptr [rip + voice_talk_mode], eax
	cmp dword ptr [rip + voice_open_mic_choice], 0
	setne cl
	lea eax, [rax + 4*rcx]
	mov byte ptr [rip + voice_mode_bits], al
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1f8a0:
	mov eax, dword ptr [rip + menu_request_header]
	mov ecx, dword ptr [rsp + 72]
	inc eax
	sub ecx, eax
	mov dword ptr [rip + menu_request_header], eax
	test ecx, ecx
	jle .L20742
.L1f8bc:
	cmp ecx, 8
	ja .L1f8a0
	and eax, 7
	cmp dword ptr [rip + data_36c1310], 1
	mov edi, dword ptr [rip + online_keyboard_purpose]
	mov ecx, dword ptr [rip + online_session_status]
	movzx r12d, byte ptr [rsp + rax + 80]
	mov esi, edi
	setne dl
	or esi, ecx
	lea r9d, [r12 - 4]
	sete sil
	cmp dword ptr [rip + is_online_enabled], 0
	sete r8b
	cmp dword ptr [rip + is_online_key_missing], 0
	setne al
	cmp r9d, 21
	ja .L1fe68
	movsxd r9, dword ptr [r14 + 4*r9]
	add r9, r14
	jmp r9
	mov edi, 5
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	mov byte ptr [rip + online_status_text], 0
	vzeroupper
	call post_online_menu_command
	jmp .L1f8a0
	movzx eax, byte ptr [rip + realtime_player_table]
	movzx ecx, byte ptr [rip + online_client_byte_417aa60]
	movzx esi, byte ptr [rip + online_client_byte_417aa88]
	movzx edi, byte ptr [rip + online_client_byte_417aab0]
	movzx r8d, byte ptr [rip + online_client_byte_417aad8]
	movzx r9d, byte ptr [rip + online_client_byte_417ab00]
	movzx r10d, byte ptr [rip + online_client_byte_417ab28]
	movzx r11d, byte ptr [rip + online_client_byte_417ab50]
	movzx edx, byte ptr [rip + realtime_session_state]
	vpxor xmm10, xmm10, xmm10
	vmovd xmm1, eax
	movzx eax, byte ptr [rip + online_client_byte_417ab78]
	vmovd xmm0, edx
	vpinsrb xmm1, xmm1, ecx, 1
	movzx ecx, byte ptr [rip + online_client_byte_417aba0]
	vpbroadcastb xmm0, xmm0
	vpinsrb xmm1, xmm1, esi, 2
	vmovd xmm2, eax
	movzx eax, byte ptr [rip + online_client_byte_417acb8]
	movzx esi, byte ptr [rip + online_client_byte_417abc8]
	vpinsrb xmm1, xmm1, edi, 3
	movzx edi, byte ptr [rip + online_client_byte_417abf0]
	vpinsrb xmm1, xmm1, r8d, 4
	movzx r8d, byte ptr [rip + online_client_byte_417ac18]
	vpinsrb xmm1, xmm1, r9d, 5
	vpinsrb xmm2, xmm2, ecx, 1
	movzx r9d, byte ptr [rip + online_client_byte_417ac40]
	movzx ecx, byte ptr [rip + online_client_byte_417ace0]
	vpinsrb xmm1, xmm1, r10d, 6
	vpinsrb xmm2, xmm2, esi, 2
	vmovd xmm3, eax
	movzx r10d, byte ptr [rip + online_client_byte_417ac68]
	movzx esi, byte ptr [rip + online_client_byte_417ad08]
	movzx eax, byte ptr [rip + online_client_byte_417adf8]
	vpinsrb xmm2, xmm2, edi, 3
	vpinsrb xmm1, xmm1, r11d, 7
	movzx r11d, byte ptr [rip + online_client_byte_417ac90]
	movzx edi, byte ptr [rip + online_client_byte_417ad30]
	vpinsrb xmm2, xmm2, r8d, 4
	movzx r8d, byte ptr [rip + online_client_byte_417ad58]
	vpinsrb xmm2, xmm2, r9d, 5
	vpinsrb xmm3, xmm3, ecx, 1
	movzx r9d, byte ptr [rip + online_client_byte_417ad80]
	movzx ecx, byte ptr [rip + online_client_byte_417ae20]
	vpinsrb xmm2, xmm2, r10d, 6
	vpinsrb xmm3, xmm3, esi, 2
	movzx r10d, byte ptr [rip + online_client_byte_417ada8]
	movzx esi, byte ptr [rip + online_client_byte_417ae48]
	vpinsrb xmm3, xmm3, edi, 3
	vpinsrb xmm2, xmm2, r11d, 7
	movzx r11d, byte ptr [rip + online_client_byte_417add0]
	movzx edi, byte ptr [rip + online_client_byte_417ae70]
	vpinsrb xmm3, xmm3, r8d, 4
	movzx r8d, byte ptr [rip + online_client_byte_417ae98]
	vpcmpeqb xmm7, xmm10, xmm2
	vpinsrb xmm3, xmm3, r9d, 5
	movzx r9d, byte ptr [rip + online_client_byte_417aec0]
	vpinsrb xmm3, xmm3, r10d, 6
	movzx r10d, byte ptr [rip + online_client_byte_417aee8]
	vpinsrb xmm5, xmm3, r11d, 7
	vmovd xmm3, eax
	movzx r11d, byte ptr [rip + online_client_byte_417af10]
	movzx eax, byte ptr [rip + online_client_byte_417af38]
	vpcmpeqb xmm8, xmm10, xmm5
	vpinsrb xmm3, xmm3, ecx, 1
	movzx ecx, byte ptr [rip + online_client_byte_417af60]
	vpinsrb xmm3, xmm3, esi, 2
	movzx esi, byte ptr [rip + online_client_byte_417af88]
	vpinsrb xmm3, xmm3, edi, 3
	movzx edi, byte ptr [rip + online_client_byte_417afb0]
	vpinsrb xmm3, xmm3, r8d, 4
	movzx r8d, byte ptr [rip + online_client_byte_417afd8]
	vpinsrb xmm3, xmm3, r9d, 5
	movzx r9d, byte ptr [rip + online_client_byte_417b000]
	vpinsrb xmm3, xmm3, r10d, 6
	movzx r10d, byte ptr [rip + online_client_byte_417b028]
	vpinsrb xmm6, xmm3, r11d, 7
	vpcmpeqb xmm3, xmm10, xmm1
	vpcmpeqb xmm1, xmm1, xmm0
	movzx r11d, byte ptr [rip + online_client_byte_417b050]
	vpor xmm4, xmm3, xmm1
	vpcmpeqb xmm1, xmm2, xmm0
	vpcmpeqb xmm9, xmm10, xmm6
	vpor xmm3, xmm7, xmm1
	vpcmpeqb xmm1, xmm5, xmm0
	vmovd xmm5, eax
	movzx eax, byte ptr [rip + online_client_byte_417b078]
	vpor xmm2, xmm8, xmm1
	vpcmpeqb xmm1, xmm6, xmm0
	vpor xmm1, xmm9, xmm1
	vmovdqa ymm9, ymmword ptr [rsp + 128]
	vpinsrb xmm5, xmm5, ecx, 1
	movzx ecx, byte ptr [rip + online_client_byte_417b0a0]
	vpinsrb xmm5, xmm5, esi, 2
	vmovd xmm6, eax
	movzx eax, byte ptr [rip + online_client_byte_417b1b8]
	movzx esi, byte ptr [rip + online_client_byte_417b0c8]
	vpinsrb xmm5, xmm5, edi, 3
	movzx edi, byte ptr [rip + online_client_byte_417b0f0]
	vpinsrb xmm5, xmm5, r8d, 4
	movzx r8d, byte ptr [rip + online_client_byte_417b118]
	vpinsrb xmm5, xmm5, r9d, 5
	vpinsrb xmm6, xmm6, ecx, 1
	movzx r9d, byte ptr [rip + online_client_byte_417b140]
	movzx ecx, byte ptr [rip + online_client_byte_417b1e0]
	vpinsrb xmm5, xmm5, r10d, 6
	vpinsrb xmm6, xmm6, esi, 2
	vmovd xmm7, eax
	movzx r10d, byte ptr [rip + online_client_byte_417b168]
	movzx esi, byte ptr [rip + online_client_byte_417b208]
	movzx eax, byte ptr [rip + online_client_byte_417b320]
	vpinsrb xmm6, xmm6, edi, 3
	vpinsrb xmm5, xmm5, r11d, 7
	movzx r11d, byte ptr [rip + online_client_byte_417b190]
	movzx edi, byte ptr [rip + online_client_byte_417b230]
	vpinsrb xmm6, xmm6, r8d, 4
	movzx r8d, byte ptr [rip + online_client_byte_417b258]
	vpcmpeqb xmm8, xmm10, xmm5
	vpcmpeqb xmm5, xmm5, xmm0
	vpinsrb xmm6, xmm6, r9d, 5
	vpinsrb xmm7, xmm7, ecx, 1
	movzx r9d, byte ptr [rip + online_client_byte_417b280]
	movzx ecx, byte ptr [rip + online_client_byte_417b2f8]
	vpor xmm5, xmm8, xmm5
	vpinsrb xmm6, xmm6, r10d, 6
	vpinsrb xmm7, xmm7, esi, 2
	movzx r10d, byte ptr [rip + online_client_byte_417b2a8]
	movzx esi, byte ptr [rip + online_client_byte_417b348]
	vpinsrb xmm7, xmm7, edi, 3
	vpinsrb xmm6, xmm6, r11d, 7
	movzx r11d, byte ptr [rip + online_client_byte_417b2d0]
	movzx edi, byte ptr [rip + online_client_byte_417b370]
	vpinsrb xmm7, xmm7, r8d, 4
	vpcmpeqb xmm8, xmm10, xmm6
	vpcmpeqb xmm6, xmm6, xmm0
	movzx r8d, byte ptr [rip + online_client_byte_417b398]
	vpinsrb xmm7, xmm7, r9d, 5
	vpor xmm6, xmm8, xmm6
	movzx r9d, byte ptr [rip + online_client_byte_417b3c0]
	vpinsrb xmm7, xmm7, r10d, 6
	movzx r10d, byte ptr [rip + online_client_byte_417b3e8]
	vpinsrb xmm7, xmm7, r11d, 7
	movzx r11d, byte ptr [rip + online_client_byte_417b410]
	vpcmpeqb xmm8, xmm10, xmm7
	vpcmpeqb xmm7, xmm7, xmm0
	vpor xmm7, xmm8, xmm7
	vmovd xmm8, ecx
	vpinsrb xmm8, xmm8, eax, 1
	vpinsrb xmm8, xmm8, esi, 2
	vpinsrb xmm8, xmm8, edi, 3
	vpinsrb xmm8, xmm8, r8d, 4
	vpinsrb xmm8, xmm8, r9d, 5
	vpinsrb xmm8, xmm8, r10d, 6
	vpinsrb xmm8, xmm8, r11d, 7
	vpcmpeqb xmm0, xmm8, xmm0
	vpcmpeqb xmm8, xmm8, xmm10
	vpor xmm0, xmm8, xmm0
	vpcmpeqd xmm8, xmm8, xmm8
	vpxor xmm4, xmm8, xmm4
	vpxor xmm5, xmm8, xmm5
	vpxor xmm3, xmm8, xmm3
	vpxor xmm2, xmm8, xmm2
	vpxor xmm1, xmm8, xmm1
	vpxor xmm0, xmm8, xmm0
	vpmovzxbd ymm4, xmm4
	vpmovzxbd ymm5, xmm5
	vpmovzxbd ymm3, xmm3
	vpmovzxbd ymm2, xmm2
	vpmovzxbd ymm1, xmm1
	vpmovzxbd ymm0, xmm0
	vpand ymm4, ymm9, ymm4
	vpand ymm5, ymm9, ymm5
	vpand ymm3, ymm9, ymm3
	vpand ymm2, ymm9, ymm2
	vpand ymm1, ymm9, ymm1
	vpand ymm0, ymm9, ymm0
	vpaddd ymm4, ymm4, ymm5
	vpxor xmm5, xmm8, xmm6
	vpaddd ymm0, ymm1, ymm0
	vpmovzxbd ymm5, xmm5
	vpand ymm5, ymm9, ymm5
	vpaddd ymm3, ymm3, ymm5
	vpaddd ymm3, ymm3, ymm4
	vpxor xmm4, xmm8, xmm7
	vpmovzxbd ymm4, xmm4
	vpand ymm4, ymm9, ymm4
	vpaddd ymm2, ymm2, ymm4
	vpaddd ymm2, ymm2, ymm3
	vpaddd ymm0, ymm0, ymm2
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd ecx, xmm0
	vmovsd xmm0, qword ptr [rip + realtime_traffic_totals]
	.byte 0xc5,0xf8,0x14,0x05,0x93,0x65,0xa9,0x00
	vsubpd xmm1, xmm0, xmmword ptr [rip + block_ab58e0]
	vmovsd xmm0, qword ptr [rip + long_aee438]
	inc ecx
	cmp dword ptr [rip + is_realtime_room_active], 0
	je .L1fde9
	vshufpd xmm0, xmm1, xmm1, 1
	vaddsd xmm0, xmm0, xmm1
	vdivsd xmm0, xmm0, qword ptr [rip + long_aeeea8]
.L1fde9:
	vmovq xmm1, qword ptr [rip + own_position_xy]
	vmovq xmm2, qword ptr [rip + online_client_data_41a42d0]
	vmovsd xmm3, qword ptr [rip + own_position_z]
	mov rax, qword ptr [rip + realtime_stats]
	mov esi, dword ptr [rip + data_411fd34]
	mov r8, qword ptr [rip + realtime_event_totals]
	mov r9, qword ptr [rip + data_41a4838]
	lea rdi, [rip + aVi2getherSnaps]
	mov qword ptr [rsp], rax
	mov al, 4
	vzeroupper
	call log_printf
	vmovdqu xmm0, xmmword ptr [rip + online_client_block_a7fa32]
	movabs rax, 29114433027597668
	mov byte ptr [rip + online_status_revision], 0
	mov rdi, r13
	lea rsi, [rip + online_client_block_a7fa32]
	mov qword ptr [rip + online_client_data_35e70a6], rax
	vmovdqu xmmword ptr [rip + online_status_text], xmm0
	jmp .L203af
.L1fe68:
	cmp r12d, 24
	je .L2000c
	mov r9d, r12d
	and r9d, -2
	cmp r9d, 22
	je .L2000c
	cmp r12b, 64
	jb .L2003b
	mov eax, r12d
	and eax, 63
	lea rax, [rax + 4*rax]
	movzx eax, byte ptr [r15 + 8*rax + 371976]
	test al, al
	je .L20119
	cmp al, byte ptr [rip + realtime_session_state]
	je .L20119
	movzx ecx, byte ptr [rip + online_page_notice_kind]
	test rcx, rcx
	je .L1fee3
	imul rdx, rcx, 168
	xor ecx, ecx
.L1fec9:
	cmp byte ptr [rcx + r15 + 604856], al
	je .L203bb
	add rcx, 168
	cmp rdx, rcx
	jne .L1fec9
.L1fee3:
	mov ecx, r12d
	and ecx, -64
	cmp ecx, 128
	je .L1ff1d
	movzx ecx, byte ptr [rip + realtime_marker_count]
	test rcx, rcx
	je .L1ff1d
	shl ecx, 3
	xor edx, edx
	lea rcx, [rcx + 2*rcx]
.L1ff06:
	cmp byte ptr [rdx + r15 + 539416], al
	je .L20422
	add rdx, 24
	cmp rcx, rdx
	jne .L1ff06
.L1ff1d:
	lea rdi, [rip + aTheirBodyIsSti]
	vzeroupper
	call set_online_status_text
	jmp .L1f8a0
	mov rdi, qword ptr [rsp + 32]
	mov byte ptr [rip + online_status_text], 0
	vzeroupper
	call connect_online_if_needed
	jmp .L1f8a0
	mov eax, dword ptr [rip + voice_open_mic_choice]
	xor ecx, ecx
	xor eax, 1
	setne cl
	mov dword ptr [rip + voice_open_mic_choice], eax
	shl ecx, 2
	or ecx, dword ptr [rip + voice_talk_mode]
	mov byte ptr [rip + voice_mode_bits], cl
	jmp .L1f8a0
	xor byte ptr [rip + is_voice_chat_enabled], 1
	lea rdi, [rip + aDataLeonidaCon_13]
	lea rsi, [rip + aWb]
	vzeroupper
	call qword ptr [rip + fopen_ptr]
	movzx ecx, byte ptr [rip + data_356629c]
	mov byte ptr [rsp + 336], cl
	movzx ecx, byte ptr [rip + is_voice_chat_enabled]
	test cl, cl
	sete dl
	cmp dword ptr [rip + is_voice_option_enabled], 0
	sete sil
	add sil, sil
	or sil, dl
	mov byte ptr [rsp + 337], sil
	test rax, rax
	je .L1fff6
	mov esi, 1
	mov edx, 2
	lea rdi, [rsp + 336]
	mov rcx, rax
	mov rbx, rax
	call qword ptr [rip + fwrite_ptr]
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
	movzx ecx, byte ptr [rip + is_voice_chat_enabled]
.L1fff6:
	movzx esi, cl
	lea rdi, [rip + aVi2getherShare]
	xor eax, eax
	call log_printf
	jmp .L1f8a0
.L2000c:
	movzx eax, byte ptr [rip + realtime_session_state]
	test al, al
	je .L2007c
	xor ecx, ecx
	lea rdx, [rip + aOn_0]
.L20020:
	cmp byte ptr [rcx + r15 + 371976], al
	je .L20087
	add rcx, 40
	cmp rcx, 2560
	jne .L20020
	xor eax, eax
	jmp .L2008f
.L2003b:
	lea r9d, [r12 - 16]
	cmp r9d, 10
	ja .L2032e
	lea r10, [rip + jpt_20058]
	movsxd r9, dword ptr [r10 + 4*r9]
	add r9, r10
	jmp r9
	cmp dword ptr [rip + data_356629c], 2
	jne .L203f6
	lea rdi, [rip + aPlayerListIsOf]
	vzeroupper
	call show_online_notice
	jmp .L1f8a0
.L2007c:
	xor eax, eax
	lea rdx, [rip + aOn_0]
	jmp .L2008f
.L20087:
	lea rax, [rcx + r15 + 371976]
.L2008f:
	cmp r12d, 23
	je .L200dc
	cmp r12d, 22
	jne .L200fa
	mov rcx, rdx
	test rax, rax
	je .L200bb
	cmp byte ptr [rax + 3], 0
	mov rcx, rdx
	je .L200bb
	test byte ptr [rax + 1], 2
	lea rcx, [rip + aOff_0]
	cmove rcx, rdx
.L200bb:
	mov esi, 32
	lea rdi, [rsp + 160]
	lea rdx, [rip + aPassiveS]
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	jmp .L20151
.L200dc:
	test rax, rax
	je .L2012d
	movzx eax, byte ptr [rax + 2]
	inc eax
	imul ecx, eax, 13108
	shr ecx, 16
	lea ecx, [rcx + 4*rcx]
	sub eax, ecx
	movzx ecx, ax
	jmp .L20132
.L200fa:
	movabs rax, 7022364302140403759
	mov dword ptr [rsp + 168], 7566708
	mov qword ptr [rsp + 160], rax
	jmp .L20151
.L20119:
	lea rdi, [rip + aTheyLeft]
	vzeroupper
	call set_online_status_text
	jmp .L1f8a0
.L2012d:
	mov ecx, 1
.L20132:
	mov esi, 32
	lea rdi, [rsp + 160]
	lea rdx, [rip + aTeamD]
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
.L20151:
	cmp dword ptr [rip + online_session_status], 2
	jne .L20185
	mov eax, dword ptr [rip + pending_social_request]
	or eax, dword ptr [rip + online_client_data_411efe8]
	je .L201ec
	vmovdqu xmm0, xmmword ptr [rip + online_client_block_aa53aa]
	lea rsi, [rip + online_client_block_aa53aa]
	vmovdqu xmmword ptr [rip + online_status_text], xmm0
	jmp .L201ad
.L20185:
	vmovdqu xmm0, xmmword ptr [rip + aJoinASessionFi]
	lea rsi, [rip + aJoinASessionFi]
	movabs rax, 32778032530202734
	vmovdqu xmmword ptr [rip + online_status_text], xmm0
	mov qword ptr [rip + online_client_data_35e70a5], rax
.L201ad:
	mov rdi, r13
	xor eax, eax
	mov byte ptr [rip + online_status_revision], 0
	vzeroupper
	call log_printf
	movzx eax, byte ptr [rip + online_menu_revision]
	mov ecx, 1
	inc al
	movzx eax, al
	cmove eax, ecx
	mov byte ptr [rip + online_menu_revision], al
	mov byte ptr [rip + online_status_revision], al
	mov eax, dword ptr [rip + online_client_data_411efec]
	jmp .L20363
.L201ec:
	lea rbx, [rsp + 160]
	mov rdi, rbx
	vzeroupper
	call qword ptr [rip + strlen_ptr]
	lea rdi, [rsp + 336]
	mov rsi, rbx
	mov edx, eax
	call sanitize_chat_name
	test eax, eax
	je .L2034b
	call read_online_menu_color
	vmovups ymm1, ymmword ptr [rsp + 368]
	mov ecx, eax
	mov qword ptr [rip + server_member_list], 0
	vmovdqu ymm0, ymmword ptr [rsp + 336]
	vmovdqu ymm2, ymmword ptr [rsp + 400]
	vmovups ymm3, ymmword ptr [rsp + 432]
	shr ecx, 16
	mov byte ptr [rip + online_client_data_411ef3c], cl
	mov byte ptr [rip + online_client_data_411ef3d], ah
	mov byte ptr [rip + online_client_data_411ef3e], al
	mov eax, 1
	vmovups ymmword ptr [rip + online_client_block_411ef60], ymm1
	vmovdqu ymm1, ymmword ptr [rsp + 464]
	vmovdqu ymmword ptr [rip + string], ymm0
	vmovdqu ymmword ptr [rip + online_client_block_411ef80], ymm2
	vmovups ymmword ptr [rip + online_client_block_411efa0], ymm3
	vmovdqu ymmword ptr [rip + online_client_block_411efc0], ymm1
	mov dword ptr [rip + online_client_data_411efe8], 1
	jmp .L2035d
	cmp dword ptr [rip + data_356629c], 1
	jg .L1f8a0
	mov rdi, qword ptr [rsp + 32]
	mov esi, 1
	vzeroupper
	call check_invite_cooldown
	jmp .L1f8a0
	mov eax, dword ptr [rip + data_356629c]
	mov ecx, eax
	inc ecx
	movsxd rcx, ecx
	imul rcx, rcx, 1431655766
	mov rdx, rcx
	shr rcx, 32
	shr rdx, 63
	add ecx, edx
	lea ecx, [rcx + 2*rcx]
	neg ecx
	lea eax, [rax + rcx + 1]
	mov dword ptr [rip + data_356629c], eax
	mov dword ptr [rip + online_client_data_35662a0], 0
	jmp .L2031c
	xor eax, eax
	cmp dword ptr [rip + is_voice_option_enabled], 0
	sete al
	mov dword ptr [rip + is_voice_option_enabled], eax
.L2031c:
	mov edi, 1
	vzeroupper
	call load_or_save_online_config
	jmp .L1f8a0
.L2032e:
	or r8b, al
	je .L2040a
	lea rdi, [rip + aVi2getherIsOff]
	vzeroupper
	call set_online_status_text
	jmp .L1f8a0
.L2034b:
	lea rdi, [rip + aEmptyMessageNo]
	call show_online_notice
	mov eax, dword ptr [rip + online_client_data_411efe8]
.L2035d:
	mov dword ptr [rip + online_client_data_411efec], eax
.L20363:
	test eax, eax
	je .L1f8a0
	cmp r12d, 24
	lea rbx, [rip + aSentToTheServe]
	lea rax, [rip + aAskedTheServer]
	mov esi, 96
	lea rdi, [rip + online_status_text]
	lea rdx, [rip + aS]
	cmove rbx, rax
	xor eax, eax
	mov rcx, rbx
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r13
	mov rsi, rbx
	mov byte ptr [rip + online_status_revision], 0
.L203af:
	xor eax, eax
	call log_printf
	jmp .L1f8a0
.L203bb:
	mov edx, r12d
	lea rbx, [rip + aWaypointSet]
	and edx, -64
	cmp edx, 128
	jne .L20429
	cmp byte ptr [rcx + r15 + 604871], 0
	lea rbx, [rip + aIntoTheirCar]
	jne .L20429
	lea rdi, [rip + aNotInACar]
	vzeroupper
	call set_online_status_text
	jmp .L1f8a0
.L203f6:
	mov rdi, qword ptr [rsp + 32]
	xor esi, esi
	vzeroupper
	call check_invite_cooldown
	jmp .L1f8a0
.L2040a:
	test edi, edi
	je .L20467
	lea rdi, [rip + online_client_block_aa53aa]
	vzeroupper
	call set_online_status_text
	jmp .L1f8a0
.L20422:
	lea rbx, [rip + aWaypointSet]
.L20429:
	cmp r12b, -64
	mov edx, 1
	movzx esi, al
	lea rax, [rip + aTeleporting]
	setb cl
	xor cl, 3
	test r12b, r12b
	movzx ecx, cl
	cmovns rbx, rax
	cmovns ecx, edx
	movzx edi, cl
	vzeroupper
	call queue_menu_notice_record
	mov rdi, rbx
	call set_online_error_text
	jmp .L1f8a0
.L20467:
	lea eax, [r12 - 1]
	mov byte ptr [rip + online_status_text], 0
	cmp eax, 14
	ja .L1f8a0
	lea rdi, [rip + jpt_2048A]
	movsxd rax, dword ptr [rdi + 4*rax]
	add rax, rdi
	jmp rax
	and sil, dl
	je .L204f4
	cmp dword ptr [rip + login_state], 4
	jne .L20613
	mov ecx, dword ptr [rip + online_menu_toggle_a]
	cmp r12d, 2
	setne al
	test ecx, ecx
	setne dl
	or dl, al
	je .L20515
	mov esi, dword ptr [rip + online_menu_notice_state]
	mov edx, r12d
	xor edx, 3
	mov eax, edx
	or eax, esi
	je .L20526
	mov eax, dword ptr [rip + online_menu_toggle_b]
	or edx, eax
	je .L20537
	cmp r12, 2
	je .L20671
	cmp r12d, 1
	jne .L206ba
	mov edi, 7
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	jmp .L206c8
.L204f4:
	test ecx, ecx
	lea rdi, [rip + aLeaveTheSessio]
	lea rax, [rip + online_client_block_aa53aa]
	cmove rdi, rax
	vzeroupper
	call set_online_status_text
	jmp .L1f8a0
.L20515:
	mov edi, 3
	lea rsi, [rip + aSessionPasswor]
	jmp .L20601
.L20526:
	mov edi, 2
	lea rsi, [rip + aSessionId]
	jmp .L20601
.L20537:
	mov edi, 4
	lea rsi, [rip + aPassword]
	jmp .L20601
	mov eax, dword ptr [rip + login_state]
	dec eax
	cmp eax, 3
	jb .L1f8a0
	mov edi, 1
	mov dword ptr [rip + account_request_state], 1
	mov dword ptr [rip + is_login_file_checked], 0
	vzeroupper
	call build_login_qr_code
	cmp byte ptr [rip + data_36c1316], 19
	jne .L1f8a0
	mov byte ptr [rip + data_36c1316], 0
	mov byte ptr [rip + data_36c1336], 0
	jmp .L1f8a0
	test ecx, ecx
	je .L2063b
	lea rdi, [rip + aLeaveTheSessio]
	vzeroupper
	call set_online_status_text
	jmp .L1f8a0
	cmp ecx, 2
	jne .L20627
	mov eax, dword ptr [rip + pending_social_request]
	or eax, dword ptr [rip + online_client_data_411efe8]
	jne .L205e1
	mov rax, qword ptr [rsp + 32]
	sub rax, qword ptr [rip + social_request_started_at]
	cmp rax, 1999
	ja .L20663
.L205e1:
	lea rdi, [rip + aWaitAMomentBet]
	vzeroupper
	call show_online_notice
	jmp .L1f8a0
	mov edi, 1
	lea rsi, [rip + aSessionName]
.L20601:
	mov rdx, qword ptr [rsp + 32]
	vzeroupper
	call open_online_keyboard
	jmp .L1f8a0
.L20613:
	lea rdi, [rip + aLogInWithDisco]
	vzeroupper
	call set_online_status_text
	jmp .L1f8a0
.L20627:
	lea rdi, [rip + aJoinASessionFi]
	vzeroupper
	call show_online_notice
	jmp .L1f8a0
.L2063b:
	xor edi, edi
	vzeroupper
	call reset_discord_login
	cmp dword ptr [rip + is_online_connected], 0
	je .L1f8a0
	lea rdi, [rip + aLoggedOut]
	call shutdown_online_client
	jmp .L1f8a0
.L20663:
	mov edi, 5
	lea rsi, [rip + aMessage]
	jmp .L20601
.L20671:
	mov rax, qword ptr [rip + online_client_long_35e705c]
	mov edi, 3
	lea rdx, [rip + online_client_data_35e7064]
	mov qword ptr [rip + online_client_long_35e710c], rax
	xor eax, eax
	vmovdqu xmm0, xmmword ptr [rip + sanitized_player_name]
	vmovdqu xmmword ptr [rip + confirmed_player_name], xmm0
	cmp dword ptr [rip + voice_open_mic_choice], 0
	setne al
	xor esi, esi
	shl eax, 2
	or eax, dword ptr [rip + voice_talk_mode]
	mov byte ptr [rip + voice_mode_bits], al
	jmp .L206c8
.L206ba:
	mov edi, 4
	lea rdx, [rip + online_client_data_35e7074]
	mov ecx, eax
.L206c8:
	vzeroupper
	call post_online_menu_command
	xor eax, eax
	cmp r12d, 3
	lea rdx, [rip + online_keyboard_purpose]
	sete al
	mov ecx, eax
	shl ecx, 4
	mov byte ptr [rcx + rdx + 44], 0
	mov byte ptr [rcx + rdx + 45], 0
	mov byte ptr [rcx + rdx + 46], 0
	mov byte ptr [rcx + rdx + 47], 0
	mov byte ptr [rcx + rdx + 48], 0
	mov byte ptr [rcx + rdx + 49], 0
	mov byte ptr [rcx + rdx + 50], 0
	mov byte ptr [rcx + rdx + 51], 0
	mov byte ptr [rcx + rdx + 52], 0
	mov byte ptr [rcx + rdx + 53], 0
	mov byte ptr [rcx + rdx + 54], 0
	mov byte ptr [rcx + rdx + 55], 0
	mov byte ptr [rcx + rdx + 56], 0
	mov byte ptr [rcx + rdx + 57], 0
	mov byte ptr [rcx + rdx + 58], 0
	mov byte ptr [rcx + rdx + 59], 0
	mov dword ptr [rdx + 4*rax + 76], 0
	jmp .L1f8a0
.L20742:
	mov rax, qword ptr [rsp + 32]
	cmp rax, qword ptr [rip + player_list_block]
	jb .L1d834
	mov rcx, qword ptr [rsp + 32]
	cmp byte ptr [rsp + 76], 0
	lea rax, [rcx + 100]
	lea rcx, [rcx + 500]
	cmove rax, rcx
	mov qword ptr [rip + player_list_block], rax
	vzeroupper
	call build_online_menu_page
	lea r15, [rip + online_client_data_42f6204]
	lea rbx, [rip + online_client_data_44177ac]
	xor edx, edx
	mov qword ptr [rsp + 88], 0
	jmp .L207c4
.L20797:
	mov rdx, qword ptr [rsp + 128]
	mov r15, qword ptr [rsp + 56]
	mov rbx, qword ptr [rsp + 96]
	inc rdx
	add r15, 5376
	add rbx, 5376
	cmp rdx, 14
	je .L20f99
.L207c4:
	lea rax, [rip + player_list_rows]
	mov qword ptr [rsp + 56], r15
	mov qword ptr [rsp + 96], rbx
	mov qword ptr [rsp + 128], rdx
	movzx r14d, byte ptr [rdx + rax]
	test r14b, r14b
	je .L20797
	imul rax, rdx, 56
	cmp rdx, 9
	lea ecx, [rax - 504]
	cmovb rcx, rax
	lea r13, [rcx + 2*rcx]
	shl r13, 5
	lea rax, [r13 + 64]
	add r13, 574236
	cmp rdx, 9
	cmovb r13, rax
	xor r12d, r12d
	.byte 0xe9,0x78,0x00,0x00,0x00
	.byte 0x0f,0x1f,0x40,0x00
.L20820:
	mov edi, dword ptr [rip + pid]
	mov rdx, rbx
	mov ecx, 96
	call write_game_memory
	test eax, eax
	jne .L1d834
.L2083b:
	vmovdqu ymm0, ymmword ptr [rbx]
	vmovdqu ymm1, ymmword ptr [rbx + 32]
	vmovdqu ymm2, ymmword ptr [rbx + 64]
	mov rcx, qword ptr [rsp + 128]
	lea rax, [rip + player_list_rows]
	movzx r14d, byte ptr [rcx + rax]
	mov eax, 1
	mov qword ptr [rsp + 88], rax
	vmovdqu ymmword ptr [r15 + 64], ymm2
	vmovdqu ymmword ptr [r15 + 32], ymm1
	vmovdqu ymmword ptr [r15], ymm0
.L20878:
	inc r12
	movzx eax, r14b
	add r13, 96
	add r15, 96
	add rbx, 96
	cmp r12, rax
	jae .L20797
	mov edx, 96
	mov rdi, rbx
	mov rsi, r15
	vzeroupper
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L20878
	mov rsi, qword ptr [rsp + 16]
	add rsi, r13
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L20820
	mov rdi, rsi
	mov rsi, rbx
	mov edx, 96
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	je .L2083b
	jmp .L1d834
.L208e3:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 160]
	mov rsi, rax
	mov ecx, 16
	call read_game_memory
.L208fe:
	test eax, eax
	jne .L2099d
	vmovss xmm0, dword ptr [rsp + 160]
	vbroadcastss xmm2, dword ptr [rip + int_aee1b8]
	vmovss xmm3, dword ptr [rip + online_client_int_aee294]
	vandps xmm1, xmm0, xmm2
	vucomiss xmm3, xmm1
	jbe .L2099d
	vmovss xmm1, dword ptr [rsp + 164]
	vandps xmm4, xmm1, xmm2
	vucomiss xmm3, xmm4
	jbe .L2099d
	vmovss xmm3, dword ptr [rsp + 168]
	vucomiss xmm3, dword ptr [rip + online_client_int_aedf5c]
	jbe .L2099d
	vmovss xmm4, dword ptr [rip + int_aedbe8]
	vucomiss xmm4, xmm3
	jbe .L2099d
	vmovss xmm3, dword ptr [rsp + 172]
	vmovss xmm4, dword ptr [rip + int_aee014]
	vandps xmm2, xmm3, xmm2
	vucomiss xmm4, xmm2
	jbe .L2099d
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm0, xmm2
	jne .L21103
	jp .L21103
	vucomiss xmm1, xmm2
	jne .L21103
	jp .L21103
.L2099d:
	cmp dword ptr [rip + has_menu_box_value], 0
	je .L20a85
.L209aa:
	mov rax, qword ptr [rsp + 32]
	cmp rax, qword ptr [rip + recent_players_save_at]
	jae .L209c5
	cmp dword ptr [rip + online_session_status], 2
	je .L20a85
.L209c5:
	lea rdx, [rip + aSNew]
	lea rcx, [rip + new]
	lea rdi, [rsp + 336]
	mov esi, 300
	xor eax, eax
	mov dword ptr [rip + has_menu_box_value], 0
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	cmp eax, 299
	jg .L20a77
	lea rsi, [rip + aWb]
	lea rdi, [rsp + 336]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L20a77
	lea rdi, [rip + recent_players_header]
	mov esi, 1
	mov edx, 264
	mov rcx, rax
	mov rbx, rax
	call qword ptr [rip + fwrite_ptr]
	cmp rax, 264
	mov rdi, rbx
	setne r14b
	call qword ptr [rip + fclose_ptr]
	test eax, eax
	setne al
	or al, r14b
	jne .L20a69
	lea rsi, [rip + new]
	lea rdi, [rsp + 336]
	call qword ptr [rip + rename_ptr]
	test eax, eax
	je .L20a85
.L20a69:
	lea rdi, [rsp + 336]
	call qword ptr [rip + remove_ptr]
.L20a77:
	lea rdi, [rip + aVi2getherTheAc]
	xor eax, eax
	call log_printf
.L20a85:
	mov rcx, qword ptr [rip + notice_hide_at]
	mov r15, qword ptr [rsp + 32]
	mov eax, dword ptr [rip + notice_queue_write_count]
	movabs r12, 627065225288
	mov dword ptr [rsp + 44], 1
	mov byte ptr [rsp + 31], 0
	mov qword ptr [rsp + 64], 0
	dec rcx
	cmp rcx, r15
	setb bl
	cmp eax, dword ptr [rip + notice_queue_read_count]
	setne al
	sete r14b
	or al, bl
	cmp al, 1
	jne .L212b4
	cmp dword ptr [rip + online_keyboard_purpose], 0
	jne .L212b4
	cmp dword ptr [rip + online_keyboard_target], 0
	jne .L212b4
	cmp r15, qword ptr [rip + next_notice_at]
	jb .L212b4
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov r13, qword ptr [rip + voice_talk_record]
	je .L20b30
	lea rsi, [rsp + 44]
	mov rdi, r12
	mov edx, 4
	xor ecx, ecx
	vzeroupper
	call copy_game_memory_direct
	or eax, dword ptr [rsp + 44]
	je .L20b55
	jmp .L212b4
.L20b30:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 44]
	mov rsi, r12
	mov ecx, 4
	vzeroupper
	call read_game_memory
	or eax, dword ptr [rsp + 44]
	jne .L212b4
.L20b55:
	mov eax, 188388608
	add rax, qword ptr [rip + game_image_base]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L20b88
	lea rsi, [rsp + 31]
	mov rdi, rax
	mov edx, 1
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	jne .L212b4
	jmp .L20ba8
.L20b88:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 31]
	mov rsi, rax
	mov ecx, 1
	call read_game_memory
	test eax, eax
	jne .L212b4
.L20ba8:
	mov eax, 188422936
	add rax, qword ptr [rip + game_image_base]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L20bdb
	lea rsi, [rsp + 64]
	mov rdi, rax
	mov edx, 8
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	jne .L212b4
	jmp .L20bfb
.L20bdb:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 64]
	mov rsi, rax
	mov ecx, 8
	call read_game_memory
	test eax, eax
	jne .L212b4
.L20bfb:
	cmp byte ptr [rsp + 31], 0
	mov rax, qword ptr [rsp + 64]
	setne cl
	test rax, rax
	setne dl
	test cl, dl
	je .L20c25
	and r14b, bl
	je .L20c38
	mov ecx, 1
	lea rbx, [rip + current_notice_text]
	jmp .L20c67
.L20c25:
	add r15, 500
	mov qword ptr [rip + next_notice_at], r15
	jmp .L212b4
.L20c38:
	mov ebx, dword ptr [rip + notice_queue_write_count]
	mov ecx, 2863311531
	lea rdx, [rip + online_notice_queue]
	imul rcx, rbx
	shr rcx, 34
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	sub ebx, ecx
	movzx ecx, byte ptr [rbx + rdx + 1536]
	shl ebx, 8
	add rbx, rdx
.L20c67:
	lea r15, [r12 + 24]
	xor r12d, r12d
	test r13, r13
	lea rdi, [r13 + 48476]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rsp + 16], 0
	cmovne r12d, ecx
	cmovne r15, rdi
	cmp ecx, 2
	vmovdqu ymmword ptr [rsp + 256], ymm0
	vmovdqu ymmword ptr [rsp + 240], ymm0
	vmovdqu ymmword ptr [rsp + 208], ymm0
	vmovdqu ymmword ptr [rsp + 176], ymm0
	mov qword ptr [rsp + 160], rax
	cmovne r12d, ecx
	mov qword ptr [rsp + 168], r15
	cmp r12d, 2
	jne .L20df6
	vmovups ymm1, ymmword ptr [rbx + 32]
	mov eax, 91300992
	add rax, qword ptr [rip + game_image_base]
	movabs rcx, 4715268809856909316
	vmovdqu ymmword ptr [rsp + 368], ymm0
	vmovdqu ymmword ptr [rsp + 384], ymm0
	vmovdqu ymmword ptr [rsp + 336], ymm0
	mov dword ptr [rsp + 380], 3990952911
	vmovdqu ymm4, ymmword ptr [rbx]
	vmovdqu ymm2, ymmword ptr [rbx + 64]
	vmovups ymm3, ymmword ptr [rbx + 96]
	lea rdi, [rsp + 424]
	mov esi, 167
	mov dword ptr [rsp + 112], 2147483648
	mov dword ptr [rsp + 108], 1
	mov qword ptr [rsp + 400], rcx
	mov qword ptr [rsp + 48], rax
	lea rax, [r15 + 88]
	mov qword ptr [rsp + 416], rax
	mov rax, qword ptr [rbx + 160]
	vmovups ymmword ptr [rsp + 456], ymm1
	vmovdqu ymm1, ymmword ptr [rbx + 128]
	vmovdqu ymmword ptr [rsp + 424], ymm4
	vmovdqu ymmword ptr [rsp + 488], ymm2
	vmovups ymmword ptr [rsp + 520], ymm3
	mov qword ptr [rsp + 584], rax
	vmovdqu ymmword ptr [rsp + 552], ymm1
	vzeroupper
	call qword ptr [rip + strnlen_ptr]
	lea rdx, [rax + 88]
	mov ecx, 88
	cmp rdx, 88
	cmovl rcx, rdx
	add rax, 89
.L20dba:
	lea rdx, [rax - 1]
	cmp rdx, 89
	jl .L20de1
	movzx esi, byte ptr [rsp + rax + 334]
	mov rax, rdx
	cmp sil, -64
	jl .L20dba
	lea rcx, [rdx - 1]
	cmp sil, -64
	cmovb rcx, rdx
.L20de1:
	mov byte ptr [rsp + rcx + 336], 0
	lea rsi, [rsp + 336]
	mov rdi, r15
	jmp .L20e2b
.L20df6:
	test r12d, r12d
	mov eax, 91299904
	mov ecx, 91302784
	mov dword ptr [rsp + 112], 2147483648
	mov dword ptr [rsp + 108], 1
	cmove rcx, rax
	add rcx, qword ptr [rip + game_image_base]
	mov qword ptr [rsp + 48], rcx
	test r13, r13
	je .L20e45
	mov rsi, rbx
.L20e2b:
	mov edx, 256
	vzeroupper
	call write_menu_memory
	test eax, eax
	jne .L212b4
	jmp .L20ec5
.L20e45:
	vmovdqu ymm0, ymmword ptr [rbx]
	vmovdqu ymm1, ymmword ptr [rbx + 32]
	vmovdqu ymm2, ymmword ptr [rbx + 64]
	vmovups ymm3, ymmword ptr [rbx + 80]
	lea rdi, [rsp + 176]
	mov esi, 111
	vmovups ymmword ptr [rdi + 80], ymm3
	vmovdqu ymmword ptr [rdi + 64], ymm2
	vmovdqu ymmword ptr [rdi + 32], ymm1
	vmovdqu ymmword ptr [rdi], ymm0
	vzeroupper
	call qword ptr [rip + strnlen_ptr]
	lea rdx, [rax + 16]
	mov ecx, 16
	cmp rdx, 16
	cmovl rcx, rdx
	add rax, 17
.L20e96:
	lea rdx, [rax - 1]
	cmp rdx, 17
	jl .L20ebd
	movzx esi, byte ptr [rsp + rax + 158]
	mov rax, rdx
	cmp sil, -64
	jl .L20e96
	lea rcx, [rdx - 1]
	cmp sil, -64
	cmovb rcx, rdx
.L20ebd:
	mov byte ptr [rsp + rcx + 160], 0
.L20ec5:
	movabs rax, 627065225288
	lea rsi, [rsp + 160]
	mov edx, 128
	lea rdi, [rax + 8]
	call write_menu_memory
	test eax, eax
	jne .L212b4
	movabs rax, 627065225288
	lea rsi, [rsp + 112]
	mov edx, 4
	lea rdi, [rax + 4]
	call write_menu_memory
	test eax, eax
	jne .L212b4
	movabs rax, 627065225288
	lea rsi, [rsp + 16]
	mov edx, 8
	lea rdi, [rax + 176]
	call write_menu_memory
	test eax, eax
	jne .L212b4
	movabs rax, 627065225288
	lea rsi, [rsp + 48]
	mov edx, 8
	lea rdi, [rax - 8]
	call write_menu_memory
	test eax, eax
	jne .L212b4
	lea rsi, [rsp + 108]
	movabs rdi, 627065225288
	mov edx, 4
	call write_menu_memory
	test eax, eax
	jne .L212b4
	test r14b, r14b
	je .L211d6
	mov qword ptr [rip + notice_hide_at], 0
	jmp .L212a2
.L20f99:
	mov rax, qword ptr [rip + player_list_rows]
	mov rcx, qword ptr [rip + online_client_data_441776a]
	xor rax, qword ptr [rip + previous_player_rows]
	xor rcx, qword ptr [rip + online_client_data_42f61c2]
	or rcx, rax
	jne .L21004
	vmovdqu ymm0, ymmword ptr [rip + online_menu_title]
	vmovq xmm1, qword ptr [rip + online_menu_title_tail]
	vmovq xmm2, qword ptr [rip + previous_player_title_tail]
	vpxor ymm0, ymm0, ymmword ptr [rip + previous_player_title]
	vpxor ymm1, ymm1, ymm2
	vpor ymm0, ymm0, ymm1
	vptest ymm0, ymm0
	jne .L21004
	vmovdqu xmm0, xmmword ptr [rip + online_menu_subtitle]
	vpxor xmm0, xmm0, xmmword ptr [rip + online_client_block_42f61f2]
	vptest xmm0, xmm0
	je .L21193
.L21004:
	mov rdi, qword ptr [rsp + 16]
	lea rsi, [rip + online_menu_title]
	mov edx, 40
	add rdi, 24
	vzeroupper
	call write_menu_memory
	test eax, eax
	jne .L1d834
	mov edi, 48460
	add rdi, qword ptr [rsp + 16]
	lea rsi, [rip + online_menu_subtitle]
	mov edx, 15
	call write_menu_memory
	test eax, eax
	jne .L1d834
	mov edi, 601116
	add rdi, qword ptr [rsp + 16]
	lea rsi, [rip + has_player_list_header]
	mov edx, 5
	call write_menu_memory
	test eax, eax
	jne .L1d834
	mov edi, 48448
	add rdi, qword ptr [rsp + 16]
	lea rsi, [rip + online_client_data_4417767]
	mov edx, 6
	call write_menu_memory
	test eax, eax
	jne .L1d834
	mov rdi, qword ptr [rsp + 16]
	lea rsi, [rip + player_list_rows]
	mov edx, 3
	add rdi, 13
	call write_menu_memory
	test eax, eax
	jne .L1d834
	mov rax, qword ptr [rip + online_client_data_441776a]
	vmovdqu ymm0, ymmword ptr [rip + online_menu_title]
	vmovdqu xmm1, xmmword ptr [rip + online_menu_subtitle]
	mov qword ptr [rip + online_client_data_42f61c2], rax
	mov rax, qword ptr [rip + player_list_rows]
	mov qword ptr [rip + previous_player_rows], rax
	mov rax, qword ptr [rip + online_menu_title_tail]
	vmovdqu ymmword ptr [rip + previous_player_title], ymm0
	mov qword ptr [rip + previous_player_title_tail], rax
	vmovdqu xmmword ptr [rip + online_client_block_42f61f2], xmm1
	jmp .L2119e
.L21103:
	mov rdi, r13
	call promote_recent_entry
	vmovdqa xmm0, xmmword ptr [rsp + 160]
	mov eax, dword ptr [rsp + 64]
	lea rdi, [r12 + 601124]
	lea rsi, [rsp + 160]
	mov edx, 16
	lea rbx, [rip + online_client_data_4429dd9]
	vmovdqu xmmword ptr [rip + online_client_data_4429dc8], xmm0
	mov byte ptr [rip + online_client_data_4429dd9], 1
	mov dword ptr [rip + menu_box_last_value], eax
	call write_menu_memory
	add r12, 601142
	mov rsi, rbx
	mov edx, 1
	mov rdi, r12
	call write_menu_memory
	cmp dword ptr [rip + has_menu_box_value], 0
	jne .L209aa
	mov rax, qword ptr [rsp + 32]
	mov dword ptr [rip + has_menu_box_value], 1
	add rax, 20000
	mov qword ptr [rip + recent_players_save_at], rax
	jmp .L209aa
.L21193:
	cmp dword ptr [rsp + 88], 0
	je .L1d834
.L2119e:
	mov eax, dword ptr [rip + online_client_data_42f61ac]
	mov rdi, qword ptr [rsp + 16]
	lea rsi, [rsp + 336]
	mov edx, 4
	inc eax
	add rdi, 4
	mov dword ptr [rip + online_client_data_42f61ac], eax
	mov dword ptr [rsp + 336], eax
	vzeroupper
	call write_menu_memory
	jmp .L1d834
.L211d6:
	cmp r12d, 1
	jne .L2129c
	movzx edx, byte ptr [rbx]
	test dl, dl
	je .L21210
	lea rcx, [rbx + 1]
	mov eax, 1
.L211f0:
	xor esi, esi
	cmp dl, 32
	movzx edx, byte ptr [rcx]
	sete sil
	inc rcx
	add eax, esi
	test dl, dl
	jne .L211f0
	mov eax, eax
	imul rax, rax, 300
	jmp .L21215
.L21210:
	mov eax, 300
.L21215:
	vmovups ymm0, ymmword ptr [rbx + 224]
	mov rcx, qword ptr [rsp + 32]
	lea rax, [rcx + rax + 3000]
	vmovups ymmword ptr [rip + online_client_block_411ef10], ymm0
	vmovups ymm0, ymmword ptr [rbx + 192]
	vmovups ymmword ptr [rip + online_client_block_411eef0], ymm0
	vmovups ymm0, ymmword ptr [rbx + 160]
	vmovups ymmword ptr [rip + online_client_block_411eed0], ymm0
	vmovups ymm0, ymmword ptr [rbx + 128]
	vmovups ymmword ptr [rip + online_client_block_411eeb0], ymm0
	vmovdqu ymm0, ymmword ptr [rbx]
	vmovdqu ymm1, ymmword ptr [rbx + 32]
	vmovdqu ymm2, ymmword ptr [rbx + 64]
	vmovups ymm3, ymmword ptr [rbx + 96]
	vmovups ymmword ptr [rip + online_client_block_411ee90], ymm3
	vmovdqu ymmword ptr [rip + online_client_block_411ee70], ymm2
	vmovdqu ymmword ptr [rip + online_client_block_411ee50], ymm1
	vmovdqu ymmword ptr [rip + current_notice_text], ymm0
	mov qword ptr [rip + notice_hide_at], rax
.L2129c:
	inc dword ptr [rip + notice_queue_write_count]
.L212a2:
	mov rax, qword ptr [rsp + 32]
	add rax, 1500
	mov qword ptr [rip + next_notice_at], rax
.L212b4:
	cmp dword ptr [rip + is_avatar_wanted], 0
	je .L212ce
	cmp dword ptr [rip + is_avatar_thread_busy], 0
	jne .L212ce
	vzeroupper
	call start_avatar_thread
.L212ce:
	cmp dword ptr [rip + online_keyboard_purpose], 0
	mov esi, dword ptr [rsp + 116]
	je .L212f9
.L212db:
	mov eax, 50
	cmp esi, 50
	ja .L212e7
.L212e5:
	mov eax, esi
.L212e7:
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L212f9:
	mov eax, dword ptr [rip + notice_queue_write_count]
	cmp eax, dword ptr [rip + notice_queue_read_count]
	jne .L212db
	cmp dword ptr [rip + account_request_length], 0
	jne .L212db
	cmp dword ptr [rip + pending_social_request], 0
	jne .L212db
	cmp dword ptr [rip + online_client_data_411efe8], 0
	jne .L212db
	cmp dword ptr [rip + is_avatar_wanted], 0
	mov eax, 50
	setne cl
	cmp esi, 51
	setae dl
	test cl, dl
	je .L212e5
	jmp .L212e7
	int3
	int3
	int3
	.size service_online_requests, . - service_online_requests
.endif

// Leaves the online and realtime sessions when the helper stops.
.ifndef FROM_C_stop_online_services
	.section .text.stop_online_services,"ax",@progbits
	.globl stop_online_services
	.type stop_online_services,@function
stop_online_services:
	cmp dword ptr [rip + is_online_enabled], 0
	je .L258d6
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rbx, [rip + aHelperStops]
	mov rdi, rbx
	call leave_realtime_session
	mov rdi, rbx
	call shutdown_online_client
	mov dword ptr [rip + is_online_enabled], 0
	add rsp, 8
	pop rbx
	pop rbp
.L258d6:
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
	.size stop_online_services, . - stop_online_services
.endif

// Writes to the menu's online data only if the range is allowed for that kind.
.ifndef FROM_C_write_online_box
	.section .text.write_online_box,"ax",@progbits
	.globl write_online_box
	.type write_online_box,@function
write_online_box:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rsi
	mov r14d, edi
	mov esi, ecx
	cmp edi, 8
	je .L303a7
	add rsi, rbx
	cmp r14d, 6
	je .L30321
	cmp r14d, 3
	jne .L30372
	mov rax, qword ptr [rip + online_box_address]
	lea rdi, [rax - 1]
	cmp rdi, rbx
	setae dil
	cmp rsi, rbx
	setb r8b
	add rax, 384
	or r8b, dil
	cmp rsi, rax
	seta al
	or al, r8b
	jne .L30372
	jmp .L303bf
.L30321:
	mov eax, dword ptr [rip + session_member_capacity]
	cmp rax, 1024
	ja .L30372
	mov r8, qword ptr [rip + menu_arena_size]
	sub r8, rax
	jb .L30372
	mov rdi, qword ptr [rip + session_member_list_address]
	mov r9, rdi
	sub r9, qword ptr [rip + menu_arena_start_address]
	jb .L30372
	cmp r9, r8
	ja .L30372
	cmp rbx, rdi
	setb r8b
	cmp rsi, rbx
	setb r9b
	add rax, rdi
	or r9b, r8b
	cmp rsi, rax
	seta al
	or al, r9b
	je .L303bf
.L30372:
	mov eax, dword ptr [rip + online_box_write_count]
	lea edx, [rax + 1]
	mov dword ptr [rip + online_box_write_count], edx
	test eax, eax
	jne .L30399
	lea rdi, [rip + aVi2getherWrite]
	mov esi, r14d
	mov rdx, rbx
	xor eax, eax
	call log_printf
.L30399:
	mov eax, 4294967295
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L303a7:
	mov rdi, rbx
	mov r15d, ecx
	mov r12, rdx
	call is_realtime_box_write_allowed
	mov rdx, r12
	mov ecx, r15d
	test eax, eax
	je .L30372
.L303bf:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L303e2
	mov rsi, rdx
	mov edx, ecx
	mov rdi, rbx
	mov ecx, 1
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp copy_game_memory_direct
.L303e2:
	mov edi, dword ptr [rip + pid]
	mov rsi, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp write_game_memory
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size write_online_box, . - write_online_box
.endif

// Checks that a write falls inside an allowed part of the realtime shared box.
.ifndef FROM_C_is_realtime_box_write_allowed
	.section .text.is_realtime_box_write_allowed,"ax",@progbits
	.globl is_realtime_box_write_allowed
	.type is_realtime_box_write_allowed,@function
is_realtime_box_write_allowed:
	mov rcx, qword ptr [rip + realtime_box_range]
	test rsi, rsi
	sete dl
	lea rax, [rcx - 1]
	cmp rax, rdi
	setae r8b
	xor eax, eax
	or r8b, dl
	jne .L34ad3
	sub rdi, rcx
	cmp rdi, 256
	jae .L348c2
.L348bf:
	xor eax, eax
	ret
.L348c2:
	mov rax, rdi
	mov ecx, 512
	and rax, -256
	cmp rax, 256
	setne al
	sub rcx, rdi
	cmp rsi, rcx
	seta cl
	or cl, al
	mov eax, 1
	cmp cl, 1
	jne .L34ad3
	cmp rdi, 768
	jb .L348bf
	lea rcx, [rdi - 3856]
	mov edx, 3856
	cmp rcx, -3088
	setb cl
	sub rdx, rdi
	cmp rsi, rdx
	seta dl
	or dl, cl
	cmp dl, 1
	jne .L34ad3
	cmp rdi, 4096
	jb .L348bf
	lea rcx, [rdi - 9488]
	mov edx, 9488
	cmp rcx, -5392
	setb cl
	sub rdx, rdi
	cmp rsi, rdx
	seta dl
	or dl, cl
	cmp dl, 1
	jne .L34ad3
	cmp rdi, 9728
	jb .L348bf
	lea rcx, [rdi - 11280]
	mov edx, 11280
	cmp rcx, -1552
	setb cl
	sub rdx, rdi
	cmp rsi, rdx
	seta dl
	or dl, cl
	cmp dl, 1
	jne .L34ad3
	cmp rdi, 42496
	jb .L348bf
	mov rcx, rdi
	mov r8d, 42500
	and rcx, -4
	cmp rcx, 42496
	setne dl
	sub r8, rdi
	cmp rsi, r8
	seta r8b
	or r8b, dl
	cmp r8b, 1
	jne .L34ad3
	cmp rdi, 42624
	jb .L348bf
	lea rdx, [rdi - 83584]
	mov r8d, 83584
	cmp rdx, -40960
	setb dl
	sub r8, rdi
	cmp rsi, r8
	seta r8b
	or r8b, dl
	cmp r8b, 1
	jne .L34ad3
	cmp rdi, 83712
	jb .L348bf
	cmp rcx, 83712
	mov r8d, 83716
	setne dl
	sub r8, rdi
	cmp rsi, r8
	seta r8b
	or r8b, dl
	cmp r8b, 1
	jne .L34ad3
	cmp rdi, 83840
	jb .L348bf
	lea rdx, [rdi - 132992]
	mov r8d, 132992
	cmp rdx, -49152
	setb dl
	sub r8, rdi
	cmp rsi, r8
	seta r8b
	or r8b, dl
	cmp r8b, 1
	jne .L34ad3
	cmp rdi, 133056
	jb .L348bf
	cmp rcx, 133056
	mov edx, 133060
	setne cl
	sub rdx, rdi
	cmp rsi, rdx
	seta dl
	or dl, cl
	cmp dl, 1
	jne .L34ad3
	cmp rdi, 166864
	jb .L348bf
	lea rcx, [rdi - 416720]
	mov edx, 416720
	cmp rcx, -249856
	setb cl
	sub rdx, rdi
	cmp rsi, rdx
	seta dl
	or dl, cl
	cmp dl, 1
	je .L348bf
.L34ad3:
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
	.size is_realtime_box_write_allowed, . - is_realtime_box_write_allowed
.endif

// Receives and sends server packets and runs the online session state.
.ifndef FROM_C_online_client_tick
	.section .text.online_client_tick,"ax",@progbits
	.globl online_client_tick
	.type online_client_tick,@function
online_client_tick:
	cmp dword ptr [rip + is_online_enabled], 0
	je .L4e617
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 3808
	lea rax, [rdi + 250]
	mov qword ptr [rsp + 224], rdi
	mov qword ptr [rip + online_status_publish_at], rax
	mov edi, dword ptr [rip + online_server_socket]
	test edi, edi
	js .L4e5ad
	mov rax, qword ptr [rsp + 224]
	lea r14, [rip + online_receive_buffer]
	lea r12, [rsp + 656]
	xor ebx, ebx
	lea rcx, [rax + 2000]
	add rax, 1000
	mov qword ptr [rsp + 184], rcx
	mov qword ptr [rsp + 240], rax
	nop
.L4d740:
	mov edx, 1500
	mov rsi, r14
	xor ecx, ecx
	lea r8, [rsp + 3272]
	mov r9, r12
	mov dword ptr [rsp + 656], 16
	call qword ptr [rip + recvfrom_ptr]
	test rax, rax
	js .L4e5ad
	cmp dword ptr [rsp + 656], 16
	jb .L4d791
	cmp byte ptr [rsp + 3273], 2
	jne .L4d791
	lea ecx, [rax - 1201]
	cmp ecx, 4294966103
	jae .L4d7b0
.L4d791:
	cmp ebx, 94
	ja .L4e5ad
	mov edi, dword ptr [rip + online_server_socket]
	inc ebx
	test edi, edi
	jns .L4d740
	jmp .L4e5ad
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L4d7b0:
	movzx r13d, byte ptr [rip + online_receive_buffer]
	mov ecx, dword ptr [rsp + 3276]
	mov edx, dword ptr [rip + online_client_data_36c1534]
	cmp ecx, edx
	jne .L4d7fa
	movzx esi, word ptr [rsp + 3274]
	movzx edi, word ptr [rip + online_client_data_36c1532]
	movzx r15d, byte ptr [rip + online_socket_error_count]
	cmp si, di
	setne r8b
	test r15b, r15b
	setne r9b
	test r8b, r9b
	jne .L4d807
	cmp si, di
	jne .L4d791
	jmp .L4d843
.L4d7fa:
	movzx r15d, byte ptr [rip + online_socket_error_count]
	test r15b, r15b
	je .L4d791
.L4d807:
	cmp ecx, dword ptr [rip + online_client_int_36c1548]
	jne .L4d823
	movzx esi, word ptr [rsp + 3274]
	mov dil, 1
	cmp si, word ptr [rip + online_client_short_36c1546]
	je .L4d845
.L4d823:
	cmp ecx, edx
	jne .L4d791
	movzx esi, word ptr [rsp + 3274]
	movzx edi, word ptr [rip + online_client_data_36c1532]
	cmp si, di
	jne .L4d791
.L4d843:
	xor edi, edi
.L4d845:
	lea ecx, [r13 - 2]
	cmp ecx, 40
	ja .L4d791
	lea rdx, [rip + jpt_4D860]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	cmp eax, 8
	jne .L4d791
	jmp .L4d876
	cmp eax, 28
	jne .L4d791
.L4d876:
	cmp r13d, 5
	je .L4d8bc
	cmp r13d, 3
	je .L4d8bc
	jmp .L4d9a6
	cmp eax, 220
	jne .L4d791
	jmp .L4d9a6
	cmp eax, 108
	jne .L4d791
	jmp .L4d9a6
	cmp eax, 32
	jne .L4d791
	jmp .L4d9a6
	cmp eax, 24
	jne .L4d791
.L4d8bc:
	cmp dword ptr [rip + is_online_connected], 1
	jne .L4d791
	mov eax, dword ptr [rip + online_packet_session]
	cmp eax, dword ptr [rip + online_client_data_36c1580]
	jne .L4d791
	cmp r13d, 5
	je .L4db44
	cmp r13d, 3
	jne .L4db82
	mov edi, 2
	jmp .L4db73
	cmp eax, 28
	jne .L4d791
	jmp .L4d9a6
	lea ecx, [rax - 32]
	cmp ecx, 1025
	setb cl
	test al, 31
	sete dl
	test cl, dl
	je .L4d791
	jmp .L4d9a6
	cmp eax, 160
	jne .L4d791
	jmp .L4d9a6
	cmp eax, 56
	jne .L4d791
	jmp .L4d9a6
	cmp eax, 40
	jne .L4d791
	jmp .L4d9a6
	lea ecx, [rax - 32]
	cmp ecx, 1140
	ja .L4d791
	imul edx, ecx, 52429
	shr edx, 20
	shl edx, 2
	lea edx, [rdx + 4*rdx]
	sub ecx, edx
	jmp .L4d99d
	lea ecx, [rax - 44]
	cmp ecx, 1153
	jae .L4d791
	jmp .L4d9a6
	lea ecx, [rax - 44]
	cmp ecx, 1144
	ja .L4d791
	imul edx, ecx, 20165
	shr edx, 19
	lea esi, [rdx + 4*rdx]
	lea esi, [rsi + 4*rsi]
	add esi, edx
	sub ecx, esi
.L4d99d:
	test cx, cx
	jne .L4d791
.L4d9a6:
	cmp byte ptr [rip + online_packet_type], 3
	mov ecx, dword ptr [rip + is_online_connected]
	sete dl
	test ecx, ecx
	setne sil
	and sil, dl
	cmp sil, 1
	jne .L4d791
	mov esi, dword ptr [rip + online_packet_session]
	cmp ecx, 2
	jne .L4d9ed
	movzx ecx, word ptr [rip + online_packet_status]
	cmp cx, word ptr [rip + online_session_id]
	jne .L4d791
	xor r10d, r10d
	jmp .L4da04
.L4d9ed:
	cmp ecx, 1
	sete r10b
	cmp r13b, 4
	setne cl
	test r10b, cl
	jne .L4d791
.L4da04:
	test esi, esi
	je .L4d791
	mov r8d, dword ptr [rip + online_receive_window]
	mov ecx, r8d
	sub ecx, esi
	jb .L4da3a
	cmp ecx, 63
	ja .L4d791
	mov edx, 1
	shlx rcx, rdx, rcx
	and rcx, qword ptr [rip + online_client_data_36c1630]
	jne .L4d791
.L4da3a:
	cmp eax, 24
	jb .L4d791
	lea r9d, [rax - 24]
	mov eax, eax
	mov dword ptr [rsp + 216], edi
	mov dword ptr [rsp + 192], r8d
	mov qword ptr [rsp + 784], 0
	mov dword ptr [rsp + 792], 0
	mov dword ptr [rsp + 788], esi
	mov dword ptr [rsp + 208], esi
	lea rdi, [rip + online_receive_key]
	lea rsi, [rsp + 784]
	mov rdx, r14
	mov ecx, 8
	lea r8, [rip + online_packet_header]
	mov dword ptr [rsp + 304], r10d
	lea rax, [rax + r14 - 16]
	mov dword ptr [rsp + 272], r9d
	mov qword ptr [rsp], rax
	call chacha20_poly1305_decrypt
	mov ecx, dword ptr [rsp + 304]
	mov edi, dword ptr [rsp + 192]
	mov esi, dword ptr [rsp + 208]
	mov edx, dword ptr [rsp + 216]
	test eax, eax
	jne .L4d791
	cmp r13d, 4
	jne .L4dbd8
	test cl, cl
	je .L4d791
	mov eax, dword ptr [rip + online_packet_header]
	cmp eax, dword ptr [rip + online_client_data_36c1580]
	jne .L4d791
	movzx r13d, word ptr [rip + online_packet_status]
	test r13d, r13d
	je .L4d791
	mov ecx, edi
	sub ecx, esi
	jae .L4dd06
	mov ecx, esi
	sub ecx, edi
	shlx rax, qword ptr [rip + online_client_data_36c1630], rcx
	mov dword ptr [rip + online_receive_window], esi
	or rax, 1
	cmp ecx, 64
	mov ecx, 1
	cmovae rax, rcx
	jmp .L4dd11
.L4db44:
	cmp byte ptr [rip + online_packet_type], 3
	jne .L4d791
	cmp byte ptr [rip + online_packet_status], 18
	movzx eax, byte ptr [rip + online_client_data_411f753]
	mov edi, 1
	mov ecx, 18
	mov word ptr [rip + online_client_data_36c1450], ax
	cmove edi, ecx
.L4db73:
	mov esi, 2
	call handle_server_failure
	jmp .L4d791
.L4db82:
	cmp byte ptr [rip + online_packet_type], 3
	jne .L4d791
	vmovups xmm0, xmmword ptr [rip + online_packet_header]
	vmovups xmmword ptr [rip + online_connect_packet_tail], xmm0
	mov qword ptr [rip + online_client_data_36c1640], 1
	cmp dword ptr [rip + online_client_data_36c163c], 0
	jne .L4dbc4
	movabs rax, 4294967296
	mov qword ptr [rip + online_send_sequence], rax
.L4dbc4:
	mov rax, qword ptr [rsp + 224]
	mov qword ptr [rip + online_next_connect_at], rax
	jmp .L4d791
.L4dbd8:
	mov ecx, edi
	sub ecx, esi
	jae .L4dc03
	mov ecx, esi
	sub ecx, edi
	shlx rax, qword ptr [rip + online_client_data_36c1630], rcx
	mov dword ptr [rip + online_receive_window], esi
	or rax, 1
	cmp ecx, 64
	mov ecx, 1
	cmovae rax, rcx
	jmp .L4dc0e
.L4dc03:
	mov rax, qword ptr [rip + online_client_data_36c1630]
	bts rax, rcx
.L4dc0e:
	mov esi, dword ptr [rsp + 272]
	mov qword ptr [rip + online_client_data_36c1630], rax
	mov eax, r13d
	add eax, -17
	cmp eax, 25
	ja .L4d791
	lea rcx, [rip + jpt_4DC39]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov rax, qword ptr [rsp + 224]
	sub eax, dword ptr [rip + online_packet_header]
	cmp eax, 9999
	ja .L4dc57
	mov word ptr [rip + online_ping_ms], ax
.L4dc57:
	test dl, dl
	je .L4dc87
	movzx eax, r15b
	lea rcx, [rip + pointer_a36200]
	lea rdi, [rip + aVi2getherSAnsw]
	shl eax, 4
	mov rsi, qword ptr [rax + rcx]
	xor eax, eax
	call log_printf
	movzx edi, byte ptr [rip + online_socket_error_count]
	call start_server_transport
.L4dc87:
	mov eax, dword ptr [rip + online_session_status]
	cmp eax, 2
	jne .L4dca1
	mov rcx, qword ptr [rsp + 184]
	mov qword ptr [rip + online_next_keepalive_at], rcx
.L4dca1:
	mov rcx, qword ptr [rsp + 224]
	and byte ptr [rip + data_36c1306], -9
	mov qword ptr [rip + online_last_receive_at], rcx
	mov byte ptr [rip + online_socket_error_count], 0
	cmp eax, 2
	jne .L4e3c0
	cmp byte ptr [rip + data_411f75e], 0
	jne .L4e3c0
	mov eax, dword ptr [rip + online_missed_reply_count]
	inc eax
	mov dword ptr [rip + online_missed_reply_count], eax
	cmp eax, 2
	jne .L4d791
	mov rdx, qword ptr [rsp + 224]
	lea rdi, [rip + aTheServerHasUs]
	xor esi, esi
	call begin_session_rejoin
	jmp .L4d791
.L4dd06:
	mov rax, qword ptr [rip + online_client_data_36c1630]
	bts rax, rcx
.L4dd11:
	mov qword ptr [rip + online_client_data_36c1630], rax
	movzx eax, byte ptr [rip + data_411f75e]
	mov dword ptr [rip + is_online_connected], 2
	mov word ptr [rip + online_session_id], r13w
	mov ecx, dword ptr [rip + connect_expected_server_value]
	lea rdi, [rip + online_client_data_36c145c]
	lea rsi, [rip + data_411f760]
	mov edx, 24
	mov byte ptr [rip + online_server_flag], al
	movzx r15d, byte ptr [rip + online_server_index]
	cmp r15d, 3
	mov byte ptr [rip + online_connect_server_index], r15b
	setne al
	cmp dword ptr [rip + connect_reply_server_value], ecx
	setne cl
	and cl, al
	movzx eax, cl
	or dword ptr [rip + has_server_value_changed], eax
	call sanitize_player_name
	mov rax, qword ptr [rsp + 224]
	mov ecx, 65534
	lea rdi, [rip + aVi2getherServe_0]
	mov esi, r13d
	lea r8, [rip + online_client_data_36c145c]
	mov rdx, rax
	sub rdx, qword ptr [rip + online_connect_sent_at]
	cmp rdx, 65534
	cmovae rdx, rcx
	shl r15d, 4
	mov word ptr [rip + online_ping_ms], dx
	mov qword ptr [rip + online_last_receive_at], rax
	mov rax, qword ptr [rsp + 240]
	mov qword ptr [rip + online_next_keepalive_at], rax
	movzx eax, word ptr [rip + data_36c1306]
	and eax, -10
	inc eax
	mov word ptr [rip + data_36c1306], ax
	lea rax, [rip + pointer_a36200]
	mov rcx, qword ptr [r15 + rax]
	xor eax, eax
	call log_printf
	jmp .L4d791
	mov edi, esi
	call update_player_pings
	mov esi, dword ptr [rsp + 272]
	jmp .L4e3ab
	cmp dword ptr [rip + online_session_status], 1
	jne .L4d791
	cmp dword ptr [rip + data_36c16ec], 0
	jne .L4d791
	cmp dword ptr [rip + session_request_state], 0
	je .L4d791
	movzx eax, word ptr [rip + online_packet_header]
	cmp ax, word ptr [rip + online_client_data_36c161e]
	jne .L4d791
	mov dword ptr [rip + session_request_state], 0
	mov byte ptr [rip + online_client_short_36c1678], 0
	mov byte ptr [rip + online_client_data_36c1679], 0
	mov byte ptr [rip + online_client_short_36c167a], 0
	mov byte ptr [rip + online_client_data_36c167b], 0
	mov byte ptr [rip + online_client_byte_36c167c], 0
	mov byte ptr [rip + online_client_byte_36c167d], 0
	mov byte ptr [rip + online_client_byte_36c167e], 0
	mov byte ptr [rip + online_client_byte_36c167f], 0
	mov byte ptr [rip + online_client_byte_36c1680], 0
	mov byte ptr [rip + online_client_byte_36c1681], 0
	mov byte ptr [rip + online_client_byte_36c1682], 0
	mov byte ptr [rip + online_client_byte_36c1683], 0
	mov byte ptr [rip + online_client_byte_36c1684], 0
	mov byte ptr [rip + online_client_byte_36c1685], 0
	mov byte ptr [rip + online_client_byte_36c1686], 0
	mov byte ptr [rip + online_client_byte_36c1687], 0
	mov byte ptr [rip + online_client_byte_36c1688], 0
	mov byte ptr [rip + online_client_byte_36c1689], 0
	mov byte ptr [rip + online_client_byte_36c168a], 0
	mov byte ptr [rip + online_client_byte_36c168b], 0
	mov byte ptr [rip + online_client_byte_36c168c], 0
	mov byte ptr [rip + online_client_byte_36c168d], 0
	mov byte ptr [rip + online_client_byte_36c168e], 0
	mov byte ptr [rip + online_client_byte_36c168f], 0
	mov byte ptr [rip + online_client_byte_36c1690], 0
	mov byte ptr [rip + online_client_byte_36c1691], 0
	mov byte ptr [rip + online_client_byte_36c1692], 0
	mov byte ptr [rip + online_client_byte_36c1693], 0
	mov byte ptr [rip + online_client_byte_36c1694], 0
	mov byte ptr [rip + online_client_byte_36c1695], 0
	mov byte ptr [rip + online_client_byte_36c1696], 0
	mov byte ptr [rip + online_client_byte_36c1697], 0
	mov byte ptr [rip + online_client_byte_36c1698], 0
	mov byte ptr [rip + online_client_byte_36c1699], 0
	mov byte ptr [rip + online_client_byte_36c169a], 0
	mov byte ptr [rip + online_client_byte_36c169b], 0
	mov byte ptr [rip + online_client_byte_36c169c], 0
	mov byte ptr [rip + online_client_byte_36c169d], 0
	mov byte ptr [rip + online_client_byte_36c169e], 0
	mov byte ptr [rip + online_client_byte_36c169f], 0
	mov byte ptr [rip + online_client_byte_36c16a0], 0
	mov byte ptr [rip + online_client_byte_36c16a1], 0
	mov byte ptr [rip + online_client_byte_36c16a2], 0
	mov byte ptr [rip + online_client_byte_36c16a3], 0
	mov byte ptr [rip + online_client_byte_36c16a4], 0
	mov byte ptr [rip + online_client_byte_36c16a5], 0
	mov byte ptr [rip + online_client_byte_36c16a6], 0
	mov byte ptr [rip + online_client_byte_36c16a7], 0
	mov byte ptr [rip + online_client_byte_36c16a8], 0
	mov byte ptr [rip + online_client_byte_36c16a9], 0
	mov byte ptr [rip + online_client_byte_36c16aa], 0
	mov byte ptr [rip + online_client_byte_36c16ab], 0
	movzx eax, byte ptr [rip + data_411f75a]
	test eax, eax
	je .L4e3ef
	movzx ecx, word ptr [rip + data_411f760]
	cmp al, 14
	setae dl
	mov word ptr [rip + online_client_data_36c1450], cx
	mov ecx, eax
	and ecx, -8
	cmp ecx, 16
	mov ecx, 13
	setne sil
	test dl, sil
	jne .L4e4d5
	mov ecx, eax
	lea rsi, [rip + text_a796d4]
	cmp al, 23
	jbe .L4e4d5
	jmp .L4e4e2
	cmp dword ptr [rip + online_session_status], 2
	jne .L4d791
	mov r15d, esi
	mov edi, 4
	lea rsi, [rsp + 784]
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rsp + 792]
	imul rax, qword ptr [rsp + 784], 1000000
	movabs rcx, 2361183241434822607
	mov edi, r15d
	shr rdx, 3
	mulx rsi, rsi, rcx
	shr rsi, 4
	add rsi, rax
	call handle_realtime_packet
	jmp .L4d791
	cmp byte ptr [rip + session_phase], 2
	jne .L4d791
	cmp dword ptr [rip + session_request_state], 0
	je .L4d791
	cmp byte ptr [rip + session_state_code], 18
	jne .L4d791
	movzx eax, word ptr [rip + online_packet_header]
	cmp ax, word ptr [rip + online_client_data_36c161e]
	jne .L4d791
	mov edi, esi
	mov dword ptr [rip + session_request_state], 0
	call handle_rejoin_member_list
	jmp .L4d791
	cmp dword ptr [rip + session_request_state], 0
	je .L4d791
	cmp byte ptr [rip + session_state_code], 23
	jne .L4d791
	movzx eax, word ptr [rip + online_packet_header]
	cmp ax, word ptr [rip + online_client_data_36c161e]
	jne .L4d791
	mov dword ptr [rip + session_request_state], 0
	cmp dword ptr [rip + online_session_status], 3
	jne .L4e10d
	mov dword ptr [rip + online_session_status], 0
.L4e10d:
	cmp byte ptr [rip + session_phase], 5
	jne .L4d791
	xor edi, edi
	xor esi, esi
	jmp .L4e5a3
	mov edi, esi
	mov rsi, qword ptr [rsp + 224]
	call handle_roster_packet
	jmp .L4d791
	movzx eax, byte ptr [rip + data_411f75a]
	mov edx, eax
	lea ecx, [rax - 1]
	and edx, -8
	cmp edx, 16
	mov edx, 13
	cmove edx, eax
	cmp cl, 13
	cmovb edx, eax
	movzx eax, word ptr [rip + online_packet_header]
	test ax, ax
	js .L4e3ab
	je .L4e3cf
	cmp dword ptr [rip + session_request_state], 0
	je .L4d791
	cmp ax, word ptr [rip + online_client_data_36c161e]
	jne .L4d791
	mov dword ptr [rip + session_request_state], 0
	mov byte ptr [rip + online_client_short_36c1678], 0
	mov byte ptr [rip + online_client_data_36c1679], 0
	mov byte ptr [rip + online_client_short_36c167a], 0
	mov byte ptr [rip + online_client_data_36c167b], 0
	mov byte ptr [rip + online_client_byte_36c167c], 0
	mov byte ptr [rip + online_client_byte_36c167d], 0
	mov byte ptr [rip + online_client_byte_36c167e], 0
	mov byte ptr [rip + online_client_byte_36c167f], 0
	mov byte ptr [rip + online_client_byte_36c1680], 0
	mov byte ptr [rip + online_client_byte_36c1681], 0
	mov byte ptr [rip + online_client_byte_36c1682], 0
	mov byte ptr [rip + online_client_byte_36c1683], 0
	mov byte ptr [rip + online_client_byte_36c1684], 0
	mov byte ptr [rip + online_client_byte_36c1685], 0
	mov byte ptr [rip + online_client_byte_36c1686], 0
	mov byte ptr [rip + online_client_byte_36c1687], 0
	mov byte ptr [rip + online_client_byte_36c1688], 0
	mov byte ptr [rip + online_client_byte_36c1689], 0
	mov byte ptr [rip + online_client_byte_36c168a], 0
	mov byte ptr [rip + online_client_byte_36c168b], 0
	mov byte ptr [rip + online_client_byte_36c168c], 0
	mov byte ptr [rip + online_client_byte_36c168d], 0
	mov byte ptr [rip + online_client_byte_36c168e], 0
	mov byte ptr [rip + online_client_byte_36c168f], 0
	mov byte ptr [rip + online_client_byte_36c1690], 0
	mov byte ptr [rip + online_client_byte_36c1691], 0
	mov byte ptr [rip + online_client_byte_36c1692], 0
	mov byte ptr [rip + online_client_byte_36c1693], 0
	mov byte ptr [rip + online_client_byte_36c1694], 0
	mov byte ptr [rip + online_client_byte_36c1695], 0
	mov byte ptr [rip + online_client_byte_36c1696], 0
	mov byte ptr [rip + online_client_byte_36c1697], 0
	mov byte ptr [rip + online_client_byte_36c1698], 0
	mov byte ptr [rip + online_client_byte_36c1699], 0
	mov byte ptr [rip + online_client_byte_36c169a], 0
	mov byte ptr [rip + online_client_byte_36c169b], 0
	mov byte ptr [rip + online_client_byte_36c169c], 0
	mov byte ptr [rip + online_client_byte_36c169d], 0
	mov byte ptr [rip + online_client_byte_36c169e], 0
	mov byte ptr [rip + online_client_byte_36c169f], 0
	mov byte ptr [rip + online_client_byte_36c16a0], 0
	mov byte ptr [rip + online_client_byte_36c16a1], 0
	mov byte ptr [rip + online_client_byte_36c16a2], 0
	mov byte ptr [rip + online_client_byte_36c16a3], 0
	mov byte ptr [rip + online_client_byte_36c16a4], 0
	mov byte ptr [rip + online_client_byte_36c16a5], 0
	mov byte ptr [rip + online_client_byte_36c16a6], 0
	mov byte ptr [rip + online_client_byte_36c16a7], 0
	mov byte ptr [rip + online_client_byte_36c16a8], 0
	mov byte ptr [rip + online_client_byte_36c16a9], 0
	mov byte ptr [rip + online_client_byte_36c16aa], 0
	mov byte ptr [rip + online_client_byte_36c16ab], 0
	mov r13d, edx
	mov eax, dword ptr [rip + online_session_status]
	and eax, -3
	cmp eax, 1
	jne .L4e37e
	mov r15, qword ptr [rip + memset_ptr]
	mov edx, 2048
	lea rdi, [rip + session_member_slots]
	xor esi, esi
	call r15
	mov edx, 2064
	lea rdi, [rip + session_member_table]
	xor esi, esi
	mov dword ptr [rip + session_member_count], 0
	call r15
	mov dword ptr [rip + has_roster_sequence], 0
	mov qword ptr [rip + own_session_member_id], 0
	mov dword ptr [rip + roster_entry_count], 0
	mov dword ptr [rip + session_player_counts], 0
	mov word ptr [rip + session_voice_state], 0
	mov qword ptr [rip + online_session_status], 0
.L4e37e:
	movzx eax, byte ptr [rip + session_phase]
	cmp al, 5
	je .L4e397
	movzx ecx, byte ptr [rip + online_client_data_411f75b]
	mov word ptr [rip + online_client_data_36c1450], cx
.L4e397:
	mov edi, r13d
	mov ecx, 0
	neg edi
	cmp al, 5
	cmove edi, ecx
	jmp .L4e59e
.L4e3ab:
	mov rdx, qword ptr [rsp + 224]
	mov edi, r13d
	call handle_server_message
	jmp .L4d791
.L4e3c0:
	mov dword ptr [rip + online_missed_reply_count], 0
	jmp .L4d791
.L4e3cf:
	movzx eax, byte ptr [rip + online_client_data_411f75b]
	mov byte ptr [rip + data_36c1316], dl
	mov byte ptr [rip + data_36c1336], 3
	mov word ptr [rip + online_client_data_36c1450], ax
	jmp .L4d791
.L4e3ef:
	mov esi, dword ptr [rip + roster_packet_sequence]
	test esi, esi
	je .L4e4c7
	movzx ecx, word ptr [rip + data_411f760]
	test ecx, ecx
	je .L4e4c7
	movzx edi, byte ptr [rip + roster_packet_counts]
	mov rax, qword ptr [rsp + 224]
	mov dword ptr [rip + own_session_member_id], esi
	mov word ptr [rip + own_roster_id], cx
	mov dword ptr [rip + data_36c16ec], 1
	mov edx, 0
	lea r8, [rip + aCreated]
	lea r10, [rip + byte_a816a4]
	cmp dil, 65
	mov qword ptr [rip + online_client_long_36c16f8], rax
	mov qword ptr [rip + online_next_keepalive_at], rax
	movzx eax, byte ptr [rip + online_client_data_411f75b]
	cmovae edi, edx
	cmp byte ptr [rip + session_phase], 3
	lea rdx, [rip + aJoined]
	movzx r9d, dil
	cmove rdx, r8
	movzx r8d, word ptr [rip + data_411f764]
	and al, 1
	mov byte ptr [rip + session_player_counts], al
	lea rax, [rip + aPublic_0]
	cmove rax, r10
	mov qword ptr [rsp], rax
	xor eax, eax
	mov word ptr [rip + data_36c1711], r8w
	movzx r8d, byte ptr [rip + roster_packet_first_index]
	mov byte ptr [rip + online_client_data_36c1710], r8b
	mov byte ptr [rip + data_36c170f], dil
	lea rdi, [rip + aVi2getherSessi]
	call log_printf
	jmp .L4d791
.L4e4c7:
	mov word ptr [rip + online_client_data_36c1450], 0
	mov ecx, 13
.L4e4d5:
	mov ecx, ecx
	lea rdx, [rip + online_client_pointer_a36280]
	mov rsi, qword ptr [rdx + 8*rcx]
.L4e4e2:
	cmp eax, 17
	lea rdx, [rip + byte_a816a4]
	lea rax, [rip + aLocked]
	lea rdi, [rip + aVi2getherRefus]
	cmove rdx, rax
	xor eax, eax
	call log_printf
	mov r15, qword ptr [rip + memset_ptr]
	mov edx, 2048
	lea rdi, [rip + session_member_slots]
	xor esi, esi
	call r15
	mov edx, 2064
	lea rdi, [rip + session_member_table]
	xor esi, esi
	mov dword ptr [rip + session_member_count], 0
	call r15
	movzx eax, byte ptr [rip + data_411f75a]
	mov dword ptr [rip + has_roster_sequence], 0
	mov qword ptr [rip + own_session_member_id], 0
	mov dword ptr [rip + roster_entry_count], 0
	mov dword ptr [rip + session_player_counts], 0
	mov word ptr [rip + session_voice_state], 0
	mov qword ptr [rip + online_session_status], 0
	test eax, eax
	je .L4e597
	mov ecx, eax
	mov edi, 13
	and ecx, -8
	cmp ecx, 16
	cmove edi, eax
	cmp al, 14
	cmovb edi, eax
	jmp .L4e59c
.L4e597:
	mov edi, 13
.L4e59c:
	neg edi
.L4e59e:
	mov esi, 3
.L4e5a3:
	call finish_session_rejoin
	jmp .L4d791
.L4e5ad:
	mov rax, qword ptr [rip + online_box_read_at]
	mov r12, qword ptr [rsp + 224]
	cmp r12, rax
	jb .L4ea98
	cmp dword ptr [rip + online_client_int_36c1528], 0
	lea rax, [r12 + 16]
	lea rcx, [r12 + 100]
	cmove rax, rcx
	mov qword ptr [rip + online_box_read_at], rax
	mov eax, 384
	add rax, qword ptr [rip + online_box_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L4e61d
	lea rsi, [rsp + 656]
	mov rdi, rax
	mov edx, 128
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	jne .L4ea91
	jmp .L4e640
.L4e617:
	mov eax, 250
	ret
.L4e61d:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 656]
	mov rsi, rax
	mov ecx, 128
	call read_game_memory
	test eax, eax
	jne .L4ea91
.L4e640:
	vmovups ymm0, ymmword ptr [rsp + 656]
	vmovupd ymm1, ymmword ptr [rsp + 688]
	vmovupd ymm2, ymmword ptr [rsp + 720]
	vmovupd ymm3, ymmword ptr [rsp + 752]
	vmovups ymmword ptr [rsp + 1168], ymm0
	vmovupd ymmword ptr [rsp + 1264], ymm3
	vmovupd ymmword ptr [rsp + 1232], ymm2
	vmovupd ymmword ptr [rsp + 1200], ymm1
	mov ebx, dword ptr [rsp + 1168]
	cmp ebx, dword ptr [rip + online_client_data_36c130c]
	movzx eax, byte ptr [rsp + 1174]
	mov dword ptr [rip + online_client_int_36c1528], eax
	mov ecx, ebx
	sete al
	or cl, al
	test cl, 1
	jne .L4ea91
	cmp dword ptr [rip + data_36c1310], 1
	jne .L4e6ce
	movzx eax, byte ptr [rsp + 1172]
	add al, -7
	cmp al, -2
	jb .L4ea91
.L4e6ce:
	mov esi, 384
	add rsi, qword ptr [rip + online_box_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rdx, [rsp + 3656]
	je .L4e702
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 128
	xor ecx, ecx
	vzeroupper
	call copy_game_memory_direct
	jmp .L4e715
.L4e702:
	mov edi, dword ptr [rip + pid]
	mov ecx, 128
	vzeroupper
	call read_game_memory
.L4e715:
	test eax, eax
	jne .L4ea91
	cmp dword ptr [rsp + 3656], ebx
	jne .L4ea91
	lea rdi, [rsp + 784]
	lea rsi, [rsp + 3272]
	mov edx, 512
	call qword ptr [rip + memcpy_ptr]
	cmp dword ptr [rip + data_36c1310], 1
	jne .L4e75d
	mov edi, 4294967288
	mov esi, 3
	call finish_session_rejoin
.L4e75d:
	cmp qword ptr [rip + rejoin_deadline_at], 0
	je .L4e811
	mov qword ptr [rip + rejoin_deadline_at], 0
	mov word ptr [rip + session_phase], 0
	mov dword ptr [rip + session_request_state], 0
	and byte ptr [rip + data_36c1306], -33
	cmp dword ptr [rip + online_session_status], 1
	jne .L4e811
	cmp byte ptr [rsp + 1172], 5
	je .L4e811
	mov rbx, qword ptr [rip + memset_ptr]
	lea rdi, [rip + session_member_slots]
	mov edx, 2048
	xor esi, esi
	call rbx
	lea rdi, [rip + session_member_table]
	mov edx, 2064
	xor esi, esi
	mov dword ptr [rip + session_member_count], 0
	call rbx
	mov dword ptr [rip + has_roster_sequence], 0
	mov qword ptr [rip + own_session_member_id], 0
	mov dword ptr [rip + roster_entry_count], 0
	mov dword ptr [rip + session_player_counts], 0
	mov word ptr [rip + session_voice_state], 0
	mov qword ptr [rip + online_session_status], 0
.L4e811:
	mov dword ptr [rip + data_36c1310], 1
	mov byte ptr [rip + data_36c1336], 0
	mov byte ptr [rip + data_36c1316], 0
	mov word ptr [rip + online_client_data_36c1450], 0
	call publish_online_status
	mov rsi, qword ptr [rip + online_box_address]
	mov eax, dword ptr [rsp + 1168]
	lea rdx, [rip + online_client_data_36c130c]
	mov edi, 3
	mov ecx, 4
	add rsi, 12
	mov dword ptr [rip + online_client_data_36c130c], eax
	call write_online_box
	test eax, eax
	je .L4e884
	mov eax, dword ptr [rip + online_client_data_36c1754]
	mov dword ptr [rip + online_client_data_36c130c], eax
	mov dword ptr [rip + data_36c1310], 0
	jmp .L4ea91
.L4e884:
	mov eax, dword ptr [rip + online_client_data_36c130c]
	mov dword ptr [rip + online_client_data_36c1754], eax
	movzx eax, byte ptr [rsp + 1172]
	mov ecx, eax
	mov byte ptr [rip + session_phase], al
	dec ecx
	cmp ecx, 6
	ja .L4e993
	lea rdx, [rip + jpt_4E8B9]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	movzx edx, byte ptr [rsp + 1173]
	movzx edi, byte ptr [rsp + 1175]
	mov rcx, qword ptr [rsp + 1176]
	mov esi, 2
	vxorps xmm0, xmm0, xmm0
	cmp dl, 3
	mov qword ptr [rip + session_identifier], rcx
	cmovae esi, edx
	mov edx, 8
	cmp sil, 8
	cmovb edx, esi
	and dil, 1
	mov byte ptr [rip + online_client_data_36c16c3], dil
	mov byte ptr [rip + session_extra_flags], dl
	vmovups xmmword ptr [rip + session_descriptor], xmm0
	je .L4e921
	vmovups xmm0, xmmword ptr [rsp + 1224]
	vmovups xmmword ptr [rip + session_descriptor], xmm0
.L4e921:
	mov rcx, qword ptr [rsp + 1192]
	mov qword ptr [rip + session_member_list_address], rcx
	mov ecx, dword ptr [rsp + 1184]
	mov dword ptr [rip + session_member_capacity], ecx
	cmp dword ptr [rip + is_online_key_missing], 0
	je .L4e955
	mov edi, 4294967283
	mov esi, 1
	jmp .L4ea62
.L4e955:
	cmp al, 2
	jne .L4ea3f
	add ecx, 4294966271
	mov edi, 4294967283
	cmp ecx, 4294966303
	jb .L4ea5d
	call read_menu_arena_bounds
	test eax, eax
	jne .L4e993
	mov ecx, dword ptr [rip + session_member_capacity]
	mov rax, qword ptr [rip + menu_arena_size]
	sub rax, rcx
	jae .L5226b
.L4e993:
	mov edi, 4294967283
	jmp .L4ea5d
	mov dword ptr [rip + session_request_state], 0
	mov eax, dword ptr [rip + online_session_status]
	test eax, eax
	je .L4e9cd
	cmp eax, 3
	je .L4e9cd
	lea rdi, [rip + aMenu]
	xor esi, esi
	mov rdx, r12
	call leave_online_session
	mov eax, dword ptr [rip + online_session_status]
.L4e9cd:
	cmp eax, 3
	jne .L4ea39
	jmp .L4ea67
	lea rdi, [rip + aOfflineMenu]
	call shutdown_online_client
	jmp .L4ea39
	lea rsi, [rsp + 1200]
	lea rdi, [rsp + 480]
	mov edx, 24
	call sanitize_player_name
	test eax, eax
	je .L4ea58
	vmovaps xmm0, xmmword ptr [rsp + 480]
	mov rax, qword ptr [rsp + 496]
	lea rdi, [rip + aVi2getherNickS]
	lea rsi, [rsp + 480]
	mov qword ptr [rip + online_client_data_36c1348], rax
	xor eax, eax
	vmovups xmmword ptr [rip + data_36c1338], xmm0
	call log_printf
.L4ea39:
	xor edi, edi
	xor esi, esi
	jmp .L4ea62
.L4ea3f:
	cmp byte ptr [rip + data_36c1338], 0
	je .L4ea58
	cmp dword ptr [rip + online_session_status], 0
	je .L4ea67
	mov edi, 4294967288
	jmp .L4ea5d
.L4ea58:
	mov edi, 4294967287
.L4ea5d:
	mov esi, 3
.L4ea62:
	call finish_session_rejoin
.L4ea67:
	xor eax, eax
.L4ea69:
	mov byte ptr [rsp + rax + 784], 0
	inc rax
	cmp rax, 512
	jne .L4ea69
	xor eax, eax
.L4ea7e:
	mov byte ptr [rsp + rax + 3272], 0
	inc rax
	cmp rax, 512
	jne .L4ea7e
.L4ea91:
	mov rax, qword ptr [rip + online_box_read_at]
.L4ea98:
	cmp rax, qword ptr [rip + online_status_publish_at]
	jae .L4eaa8
	mov qword ptr [rip + online_status_publish_at], rax
.L4eaa8:
	movzx eax, byte ptr [rip + session_phase]
	cmp eax, 7
	ja .L4f005
	mov ecx, 156
	bt ecx, eax
	jae .L4f005
	cmp byte ptr [rip + online_client_data_36c16c1], 0
	mov ecx, dword ptr [rip + is_online_connected]
	setne dl
	cmp ecx, 1
	sete sil
	or sil, dl
	jne .L4f00b
	test ecx, ecx
	je .L4eb46
	test byte ptr [rip + data_36c1306], 8
	jne .L4eb46
	cmp al, 2
	jne .L4ec36
	movzx eax, word ptr [rip + online_client_data_36c161e]
	vxorps xmm0, xmm0, xmm0
	mov ebx, 18
	mov r14d, 8
	vmovups ymmword ptr [rsp + 784], ymm0
	vmovups ymmword ptr [rsp + 804], ymm0
	inc eax
	mov word ptr [rip + online_client_data_36c161e], ax
	mov word ptr [rsp + 784], ax
	mov eax, dword ptr [rip + online_client_data_36c16d8]
	mov dword ptr [rsp + 788], eax
	jmp .L4ee0d
.L4eb46:
	mov rdi, r12
	vzeroupper
	call open_online_connection
	test eax, eax
	je .L4f005
	mov ebx, eax
	mov eax, eax
	lea rcx, [rip + online_client_pointer_a36280]
	lea rdi, [rip + aVi2getherServe]
	mov rsi, qword ptr [rcx + 8*rax]
	xor eax, eax
	call log_printf
	mov dword ptr [rip + is_online_connected], 0
	mov eax, dword ptr [rip + online_session_status]
	and eax, -3
	cmp eax, 1
	jne .L4ebfe
	mov r14, qword ptr [rip + memset_ptr]
	lea rdi, [rip + session_member_slots]
	mov edx, 2048
	xor esi, esi
	call r14
	lea rdi, [rip + session_member_table]
	mov edx, 2064
	xor esi, esi
	mov dword ptr [rip + session_member_count], 0
	call r14
	mov dword ptr [rip + has_roster_sequence], 0
	mov qword ptr [rip + own_session_member_id], 0
	mov dword ptr [rip + roster_entry_count], 0
	mov dword ptr [rip + session_player_counts], 0
	mov word ptr [rip + session_voice_state], 0
	mov qword ptr [rip + online_session_status], 0
.L4ebfe:
	cmp byte ptr [rip + session_phase], 0
	je .L4ec1f
	neg ebx
	mov esi, 1
	mov edi, ebx
	call finish_session_rejoin
	call close_online_connection
	jmp .L4f005
.L4ec1f:
	mov byte ptr [rip + data_36c1316], bl
	mov byte ptr [rip + data_36c1336], 1
	call close_online_connection
	jmp .L4f005
.L4ec36:
	cmp dword ptr [rip + is_logged_in], 0
	je .L4ec76
	movzx ecx, word ptr [rip + published_session_id]
	cmp cx, word ptr [rip + online_session_id]
	jne .L4f005
	cmp dword ptr [rip + data_411e5d8], 0
	jne .L4f005
	cmp dword ptr [rip + account_request_length], 0
	je .L4ec76
	cmp byte ptr [rip + account_request_type], 34
	je .L4f005
.L4ec76:
	movzx ecx, word ptr [rip + online_client_data_36c161e]
	vxorps xmm0, xmm0, xmm0
	xor edx, edx
	lea rdi, [rsp + 796]
	vmovups ymmword ptr [rsp + 784], ymm0
	vmovups ymmword ptr [rsp + 804], ymm0
	vmovups xmm0, xmmword ptr [rip + data_36c1338]
	inc ecx
	cmp al, 4
	mov word ptr [rip + online_client_data_36c161e], cx
	sete dl
	mov word ptr [rsp + 784], cx
	lea rcx, [rsp + 792]
	mov esi, dword ptr [rip + online_client_data_36c16d8]
	cmovne rdi, rcx
	mov dword ptr [rsp + 4*rdx + 788], esi
	mov rsi, qword ptr [rip + online_client_data_36c1348]
	vmovups xmmword ptr [rdi], xmm0
	mov qword ptr [rdi + 16], rsi
	cmp al, 7
	jne .L4ed23
	lea rdi, [rip + session_member_table]
	mov edx, 2064
	xor esi, esi
	mov qword ptr [rip + online_session_status], 1
	mov dword ptr [rip + has_roster_sequence], 0
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov ebx, 28
	mov r14d, 32
	jmp .L4ee0d
.L4ed23:
	vmovups xmm0, xmmword ptr [rip + session_descriptor]
	xor ecx, ecx
	cmp al, 4
	sete cl
	vmovups xmmword ptr [rsp + 4*rcx + 816], xmm0
	cmp al, 3
	jne .L4ed92
	movzx eax, word ptr [rip + session_extra_flags]
	movzx ecx, byte ptr [rip + voice_mode_bits]
	lea rdi, [rip + session_member_table]
	mov edx, 2064
	xor esi, esi
	mov qword ptr [rip + online_session_status], 1
	mov dword ptr [rip + has_roster_sequence], 0
	and cl, 7
	mov word ptr [rsp + 786], ax
	mov byte ptr [rsp + 832], cl
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov ebx, 20
	jmp .L4ee07
.L4ed92:
	cmp al, 4
	jne .L4edd6
	mov eax, dword ptr [rip + session_identifier]
	lea rdi, [rip + session_member_table]
	mov edx, 2064
	xor esi, esi
	mov qword ptr [rip + online_session_status], 1
	mov dword ptr [rip + has_roster_sequence], 0
	mov dword ptr [rsp + 788], eax
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov ebx, 21
	jmp .L4ee07
.L4edd6:
	lea rdi, [rip + session_member_table]
	mov edx, 2064
	xor esi, esi
	mov qword ptr [rip + online_session_status], 1
	mov dword ptr [rip + has_roster_sequence], 0
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov ebx, 28
.L4ee07:
	mov r14d, 52
.L4ee0d:
	lea r15, [rip + online_client_short_36c1678]
	lea rax, [r12 + 500]
	mov edx, r14d
	lea rsi, [rsp + 784]
	mov byte ptr [rip + online_client_data_36c16c1], 1
	mov byte ptr [rip + session_state_code], bl
	mov dword ptr [rip + session_request_state], r14d
	mov dword ptr [rip + online_client_data_36c16b4], 5
	mov rdi, r15
	mov qword ptr [rip + session_retry_at], rax
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov edi, ebx
	mov rsi, r15
	mov edx, r14d
	call send_encrypted_packet
	mov byte ptr [rsp + 784], 0
	mov byte ptr [rsp + 785], 0
	mov byte ptr [rsp + 786], 0
	mov byte ptr [rsp + 787], 0
	mov byte ptr [rsp + 788], 0
	mov byte ptr [rsp + 789], 0
	mov byte ptr [rsp + 790], 0
	mov byte ptr [rsp + 791], 0
	mov byte ptr [rsp + 792], 0
	mov byte ptr [rsp + 793], 0
	mov byte ptr [rsp + 794], 0
	mov byte ptr [rsp + 795], 0
	mov byte ptr [rsp + 796], 0
	mov byte ptr [rsp + 797], 0
	mov byte ptr [rsp + 798], 0
	mov byte ptr [rsp + 799], 0
	mov byte ptr [rsp + 800], 0
	mov byte ptr [rsp + 801], 0
	mov byte ptr [rsp + 802], 0
	mov byte ptr [rsp + 803], 0
	mov byte ptr [rsp + 804], 0
	mov byte ptr [rsp + 805], 0
	mov byte ptr [rsp + 806], 0
	mov byte ptr [rsp + 807], 0
	mov byte ptr [rsp + 808], 0
	mov byte ptr [rsp + 809], 0
	mov byte ptr [rsp + 810], 0
	mov byte ptr [rsp + 811], 0
	mov byte ptr [rsp + 812], 0
	mov byte ptr [rsp + 813], 0
	mov byte ptr [rsp + 814], 0
	mov byte ptr [rsp + 815], 0
	mov byte ptr [rsp + 816], 0
	mov byte ptr [rsp + 817], 0
	mov byte ptr [rsp + 818], 0
	mov byte ptr [rsp + 819], 0
	mov byte ptr [rsp + 820], 0
	mov byte ptr [rsp + 821], 0
	mov byte ptr [rsp + 822], 0
	mov byte ptr [rsp + 823], 0
	mov byte ptr [rsp + 824], 0
	mov byte ptr [rsp + 825], 0
	mov byte ptr [rsp + 826], 0
	mov byte ptr [rsp + 827], 0
	mov byte ptr [rsp + 828], 0
	mov byte ptr [rsp + 829], 0
	mov byte ptr [rsp + 830], 0
	mov byte ptr [rsp + 831], 0
	mov byte ptr [rsp + 832], 0
	mov byte ptr [rsp + 833], 0
	mov byte ptr [rsp + 834], 0
	mov byte ptr [rsp + 835], 0
.L4f005:
	mov ecx, dword ptr [rip + is_online_connected]
.L4f00b:
	cmp ecx, 1
	jne .L4f3c9
	cmp r12, qword ptr [rip + online_next_connect_at]
	jae .L4f049
	cmp byte ptr [rip + online_server_index], 3
	jne .L4f24c
	cmp dword ptr [rip + is_tunnel_thread_started], 0
	je .L4f24c
	mov eax, dword ptr [rip + tunnel_active_generation]
	cmp eax, dword ptr [rip + tunnel_generation]
	jne .L4f24c
.L4f049:
	movzx eax, byte ptr [rip + online_server_index]
	lea rbx, [rip + pointer_a36200]
	mov ecx, eax
	shl ecx, 4
	movzx ecx, byte ptr [rcx + rbx + 8]
	cmp dword ptr [rip + online_send_sequence], ecx
	jge .L4f090
	cmp al, 3
	jne .L4f1ad
	cmp dword ptr [rip + is_tunnel_thread_started], 0
	je .L4f1ad
	mov eax, dword ptr [rip + tunnel_active_generation]
	cmp eax, dword ptr [rip + tunnel_generation]
	jne .L4f1ad
.L4f090:
	mov rdi, r12
	vzeroupper
	call send_connect_request
	test eax, eax
	jne .L4f24c
	lea rdi, [rip + aVi2getherServe]
	lea rsi, [rip + aServer]
	xor eax, eax
	call log_printf
	mov dword ptr [rip + is_online_connected], 0
	mov eax, dword ptr [rip + online_session_status]
	and eax, -3
	cmp eax, 1
	jne .L4f13e
	mov rbx, qword ptr [rip + memset_ptr]
	lea rdi, [rip + session_member_slots]
	mov edx, 2048
	xor esi, esi
	call rbx
	lea rdi, [rip + session_member_table]
	mov edx, 2064
	xor esi, esi
	mov dword ptr [rip + session_member_count], 0
	call rbx
	mov dword ptr [rip + has_roster_sequence], 0
	mov qword ptr [rip + own_session_member_id], 0
	mov dword ptr [rip + roster_entry_count], 0
	mov dword ptr [rip + session_player_counts], 0
	mov word ptr [rip + session_voice_state], 0
	mov qword ptr [rip + online_session_status], 0
.L4f13e:
	cmp byte ptr [rip + session_phase], 0
	je .L4f301
	cmp qword ptr [rip + rejoin_deadline_at], 0
	je .L4f314
	lea rsi, [rsp + 784]
	mov edi, 4
	mov word ptr [rip + session_phase], 0
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rsp + 784], 1000
	mulx rcx, rcx, qword ptr [rsp + 792]
	shr rcx, 18
	lea rax, [rax + rcx + 2000]
	mov qword ptr [rip + rejoin_next_try_at], rax
	jmp .L4f3b7
.L4f1ad:
	mov ecx, dword ptr [rip + online_client_data_36c1640]
	mov eax, dword ptr [rip + online_client_data_36c1644]
	test ecx, ecx
	setne dl
	cmp eax, 3
	setge sil
	and sil, dl
	cmp sil, 1
	jne .L4f1e6
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rip + online_connect_packet_tail], xmm0
	mov dword ptr [rip + online_client_data_36c1640], 0
	jmp .L4f1ee
.L4f1e6:
	test ecx, ecx
	je .L4f1ee
	inc eax
	jmp .L4f1f0
.L4f1ee:
	xor eax, eax
.L4f1f0:
	mov dword ptr [rip + online_client_data_36c1644], eax
	movzx eax, byte ptr [rip + online_server_index]
	cmp rax, 3
	jne .L4f279
.L4f203:
	inc dword ptr [rip + online_send_sequence]
	lea rsi, [rip + online_connect_packet]
	lea r8, [rip + addr]
	mov edx, 96
	xor ecx, ecx
	mov r9d, 16
	movzx eax, byte ptr [rip + online_server_index]
	shl eax, 4
	movzx eax, word ptr [rax + rbx + 10]
	add rax, r12
	mov qword ptr [rip + online_next_connect_at], rax
	mov edi, dword ptr [rip + online_server_socket]
	vzeroupper
	call qword ptr [rip + sendto_ptr]
.L4f24c:
	cmp dword ptr [rip + is_online_connected], 1
	jne .L4f3c9
.L4f259:
	mov rax, qword ptr [rip + online_next_connect_at]
	cmp rax, qword ptr [rip + online_status_publish_at]
	jae .L4f3c9
	mov qword ptr [rip + online_status_publish_at], rax
	jmp .L4f3c9
.L4f279:
	shl eax, 4
	movzx eax, byte ptr [rax + rbx + 8]
	shr eax
	cmp dword ptr [rip + online_send_sequence], eax
	jne .L4f203
	cmp dword ptr [rip + online_client_data_36c163c], 0
	jne .L4f203
	lea rsi, [rip + a1571805931]
	lea rdx, [rsp + 784]
	mov edi, 2
	vzeroupper
	call qword ptr [rip + __inet_pton_ptr]
	cmp eax, 1
	jne .L4f203
	mov eax, dword ptr [rsp + 784]
	cmp eax, dword ptr [rip + connect_reply_server_value]
	je .L4f203
	movzx edi, byte ptr [rip + online_server_index]
	mov dword ptr [rip + connect_reply_server_value], eax
	call start_server_transport
	lea rdi, [rip + aVi2getherNoAns]
	xor eax, eax
	mov qword ptr [rip + online_connect_sent_at], r12
	call log_printf
	jmp .L4f203
.L4f301:
	mov byte ptr [rip + data_36c1316], 1
	mov byte ptr [rip + data_36c1336], 2
	jmp .L4f3b7
.L4f314:
	cmp dword ptr [rip + data_36c1310], 1
	jne .L4f3b7
	mov dword ptr [rip + data_36c1310], 4294967295
	mov byte ptr [rip + data_36c1316], 1
	mov byte ptr [rip + data_36c1336], 2
	mov byte ptr [rip + session_descriptor], 0
	mov byte ptr [rip + data_36c16c5], 0
	mov byte ptr [rip + data_36c16c6], 0
	mov byte ptr [rip + data_36c16c7], 0
	mov byte ptr [rip + data_36c16c8], 0
	mov byte ptr [rip + data_36c16c9], 0
	mov byte ptr [rip + data_36c16ca], 0
	mov byte ptr [rip + data_36c16cb], 0
	mov byte ptr [rip + data_36c16cc], 0
	mov byte ptr [rip + data_36c16cd], 0
	mov byte ptr [rip + data_36c16ce], 0
	mov byte ptr [rip + data_36c16cf], 0
	mov byte ptr [rip + data_36c16d0], 0
	mov byte ptr [rip + data_36c16d1], 0
	mov byte ptr [rip + data_36c16d2], 0
	mov byte ptr [rip + data_36c16d3], 0
	mov byte ptr [rip + online_client_data_36c16c1], 0
	mov byte ptr [rip + session_phase], 0
.L4f3b7:
	call close_online_connection
	cmp dword ptr [rip + is_online_connected], 1
	je .L4f259
.L4f3c9:
	mov edx, dword ptr [rip + session_request_state]
	test edx, edx
	je .L4f652
	cmp r12, qword ptr [rip + session_retry_at]
	jb .L4f652
	mov eax, dword ptr [rip + online_client_data_36c16b4]
	test eax, eax
	jle .L4f420
	dec eax
	lea rcx, [r12 + 500]
	lea rsi, [rip + online_client_short_36c1678]
	mov dword ptr [rip + online_client_data_36c16b4], eax
	mov qword ptr [rip + session_retry_at], rcx
	movzx edi, byte ptr [rip + session_state_code]
	vzeroupper
	call send_encrypted_packet
	jmp .L4f64c
.L4f420:
	movzx ebx, byte ptr [rip + session_state_code]
	mov dword ptr [rip + session_request_state], 0
	mov byte ptr [rip + online_client_short_36c1678], 0
	mov byte ptr [rip + online_client_data_36c1679], 0
	mov byte ptr [rip + online_client_short_36c167a], 0
	mov byte ptr [rip + online_client_data_36c167b], 0
	mov byte ptr [rip + online_client_byte_36c167c], 0
	mov byte ptr [rip + online_client_byte_36c167d], 0
	mov byte ptr [rip + online_client_byte_36c167e], 0
	mov byte ptr [rip + online_client_byte_36c167f], 0
	mov byte ptr [rip + online_client_byte_36c1680], 0
	mov byte ptr [rip + online_client_byte_36c1681], 0
	mov byte ptr [rip + online_client_byte_36c1682], 0
	mov byte ptr [rip + online_client_byte_36c1683], 0
	mov byte ptr [rip + online_client_byte_36c1684], 0
	mov byte ptr [rip + online_client_byte_36c1685], 0
	mov byte ptr [rip + online_client_byte_36c1686], 0
	mov byte ptr [rip + online_client_byte_36c1687], 0
	mov byte ptr [rip + online_client_byte_36c1688], 0
	mov byte ptr [rip + online_client_byte_36c1689], 0
	mov byte ptr [rip + online_client_byte_36c168a], 0
	mov byte ptr [rip + online_client_byte_36c168b], 0
	mov byte ptr [rip + online_client_byte_36c168c], 0
	mov byte ptr [rip + online_client_byte_36c168d], 0
	mov byte ptr [rip + online_client_byte_36c168e], 0
	mov byte ptr [rip + online_client_byte_36c168f], 0
	mov byte ptr [rip + online_client_byte_36c1690], 0
	mov byte ptr [rip + online_client_byte_36c1691], 0
	mov byte ptr [rip + online_client_byte_36c1692], 0
	mov byte ptr [rip + online_client_byte_36c1693], 0
	mov byte ptr [rip + online_client_byte_36c1694], 0
	mov byte ptr [rip + online_client_byte_36c1695], 0
	mov byte ptr [rip + online_client_byte_36c1696], 0
	mov byte ptr [rip + online_client_byte_36c1697], 0
	mov byte ptr [rip + online_client_byte_36c1698], 0
	mov byte ptr [rip + online_client_byte_36c1699], 0
	mov byte ptr [rip + online_client_byte_36c169a], 0
	mov byte ptr [rip + online_client_byte_36c169b], 0
	mov byte ptr [rip + online_client_byte_36c169c], 0
	mov byte ptr [rip + online_client_byte_36c169d], 0
	mov byte ptr [rip + online_client_byte_36c169e], 0
	mov byte ptr [rip + online_client_byte_36c169f], 0
	mov byte ptr [rip + online_client_byte_36c16a0], 0
	mov byte ptr [rip + online_client_byte_36c16a1], 0
	mov byte ptr [rip + online_client_byte_36c16a2], 0
	mov byte ptr [rip + online_client_byte_36c16a3], 0
	mov byte ptr [rip + online_client_byte_36c16a4], 0
	mov byte ptr [rip + online_client_byte_36c16a5], 0
	mov byte ptr [rip + online_client_byte_36c16a6], 0
	mov byte ptr [rip + online_client_byte_36c16a7], 0
	mov byte ptr [rip + online_client_byte_36c16a8], 0
	mov byte ptr [rip + online_client_byte_36c16a9], 0
	mov byte ptr [rip + online_client_byte_36c16aa], 0
	mov byte ptr [rip + online_client_byte_36c16ab], 0
	mov eax, dword ptr [rip + online_session_status]
	and eax, -3
	cmp eax, 1
	jne .L4f70f
	mov r14, qword ptr [rip + memset_ptr]
	lea rdi, [rip + session_member_slots]
	mov edx, 2048
	xor esi, esi
	vzeroupper
	call r14
	lea rdi, [rip + session_member_table]
	mov edx, 2064
	xor esi, esi
	mov dword ptr [rip + session_member_count], 0
	call r14
	mov dword ptr [rip + has_roster_sequence], 0
	mov qword ptr [rip + own_session_member_id], 0
	mov dword ptr [rip + roster_entry_count], 0
	mov dword ptr [rip + session_player_counts], 0
	mov word ptr [rip + session_voice_state], 0
	mov qword ptr [rip + online_session_status], 0
	cmp bl, 23
	jne .L4f718
.L4f62b:
	cmp byte ptr [rip + session_phase], 0
	je .L4f64c
.L4f634:
	xor edi, edi
	cmp bl, 23
	mov esi, 3
	setne dil
	neg edi
	vzeroupper
	call finish_session_rejoin
.L4f64c:
	mov edx, dword ptr [rip + session_request_state]
.L4f652:
	test edx, edx
	je .L4f66d
	mov rax, qword ptr [rip + session_retry_at]
	cmp rax, qword ptr [rip + online_status_publish_at]
	jae .L4f66d
	mov qword ptr [rip + online_status_publish_at], rax
.L4f66d:
	cmp dword ptr [rip + online_session_status], 1
	jne .L4f7f9
	cmp dword ptr [rip + data_36c16ec], 0
	je .L4f7f9
	mov rax, r12
	sub rax, qword ptr [rip + online_client_long_36c16f8]
	cmp rax, 6001
	jb .L4f7f9
	cmp qword ptr [rip + rejoin_deadline_at], 0
	je .L4f742
	cmp byte ptr [rip + session_phase], 0
	je .L4f742
	lea rsi, [rsp + 784]
	mov edi, 4
	mov word ptr [rip + session_phase], 0
	vzeroupper
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rsp + 784], 1000
	mulx rcx, rcx, qword ptr [rsp + 792]
	shr rcx, 18
	lea rax, [rax + rcx + 2000]
	mov qword ptr [rip + rejoin_next_try_at], rax
	jmp .L4f7e5
.L4f70f:
	cmp bl, 23
	je .L4f62b
.L4f718:
	lea rdi, [rip + aVi2getherServe]
	lea rsi, [rip + aServer]
	xor eax, eax
	vzeroupper
	call log_printf
	cmp byte ptr [rip + session_phase], 0
	jne .L4f634
	jmp .L4f64c
.L4f742:
	cmp dword ptr [rip + data_36c1310], 1
	jne .L4f7e5
	mov dword ptr [rip + data_36c1310], 4294967295
	mov byte ptr [rip + data_36c1316], 1
	mov byte ptr [rip + data_36c1336], 4
	mov byte ptr [rip + session_descriptor], 0
	mov byte ptr [rip + data_36c16c5], 0
	mov byte ptr [rip + data_36c16c6], 0
	mov byte ptr [rip + data_36c16c7], 0
	mov byte ptr [rip + data_36c16c8], 0
	mov byte ptr [rip + data_36c16c9], 0
	mov byte ptr [rip + data_36c16ca], 0
	mov byte ptr [rip + data_36c16cb], 0
	mov byte ptr [rip + data_36c16cc], 0
	mov byte ptr [rip + data_36c16cd], 0
	mov byte ptr [rip + data_36c16ce], 0
	mov byte ptr [rip + data_36c16cf], 0
	mov byte ptr [rip + data_36c16d0], 0
	mov byte ptr [rip + data_36c16d1], 0
	mov byte ptr [rip + data_36c16d2], 0
	mov byte ptr [rip + data_36c16d3], 0
	mov byte ptr [rip + online_client_data_36c16c1], 0
	mov byte ptr [rip + session_phase], 0
.L4f7e5:
	lea rdi, [rip + aNoRosterFromTh]
	xor esi, esi
	mov rdx, r12
	vzeroupper
	call leave_online_session
.L4f7f9:
	cmp dword ptr [rip + is_online_connected], 2
	jne .L4fa58
	mov rax, qword ptr [rip + online_next_keepalive_at]
	cmp r12, rax
	jb .L4f8c1
	cmp dword ptr [rip + has_roster_sequence], 0
	mov byte ptr [rsp + 795], 0
	mov word ptr [rsp + 793], 0
	mov dword ptr [rsp + 784], r12d
	je .L4f842
	movzx eax, word ptr [rip + last_roster_sequence]
	jmp .L4f844
.L4f842:
	xor eax, eax
.L4f844:
	cmp dword ptr [rip + online_session_status], 2
	movzx esi, word ptr [rip + online_ping_ms]
	mov word ptr [rsp + 788], ax
	mov edi, 16
	sete dl
	cmp word ptr [rip + online_client_data_36c132c], 2
	mov word ptr [rsp + 790], si
	lea rsi, [rsp + 784]
	sete cl
	add cl, cl
	or cl, dl
	mov edx, 12
	mov byte ptr [rsp + 792], cl
	vzeroupper
	call send_encrypted_packet
	mov eax, dword ptr [rip + online_session_status]
	mov ecx, 5000
	mov edx, 2000
	test eax, eax
	cmove rdx, rcx
	cmp eax, 2
	mov eax, 500
	cmovne rax, rdx
	add rax, r12
	mov qword ptr [rip + online_next_keepalive_at], rax
.L4f8c1:
	cmp rax, qword ptr [rip + online_status_publish_at]
	jae .L4f8d1
	mov qword ptr [rip + online_status_publish_at], rax
.L4f8d1:
	mov rbx, r12
	sub rbx, qword ptr [rip + online_last_receive_at]
	mov eax, dword ptr [rip + online_session_status]
	cmp eax, 2
	sete cl
	cmp rbx, 20001
	setae dl
	and dl, cl
	cmp dl, 1
	jne .L4f914
	lea rdi, [rip + aTheConnectionI]
	mov esi, 1
	mov rdx, r12
	vzeroupper
	call begin_session_rejoin
	jmp .L4fa58
.L4f914:
	cmp eax, 2
	jne .L4fa0c
	cmp rbx, 6001
	jb .L4fa0c
	cmp r12, qword ptr [rip + online_client_long_36c1670]
	jb .L4fa0c
	cmp byte ptr [rip + online_socket_error_count], 0
	movzx eax, byte ptr [rip + online_server_index]
	jne .L4f95d
	vmovups xmm0, xmmword ptr [rip + addr]
	vmovups xmmword ptr [rip + online_client_data_36c1544], xmm0
	mov byte ptr [rip + online_socket_error_count], al
.L4f95d:
	movzx r14d, al
	mov r15d, 2863311531
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4f970:
	mov eax, r14d
	movzx ecx, byte ptr [rip + online_server_index]
	imul rax, r15
	shr rax, 33
	lea eax, [rax + 2*rax]
	neg eax
	lea r14d, [r14 + rax + 1]
	cmp r14d, ecx
	je .L4f9a0
	mov edi, r14d
	vzeroupper
	call start_server_transport
	test eax, eax
	je .L4f970
.L4f9a0:
	or byte ptr [rip + data_36c1306], 8
	lea rax, [r12 + 3000]
	lea rcx, [r12 + 5000]
	cmp r14d, 3
	lea rdi, [rip + aVi2getherNoAns_0]
	cmove rax, rcx
	shr rbx, 3
	lea rcx, [rip + pointer_a36200]
	mov qword ptr [rip + online_client_long_36c1670], rax
	mov rdx, rbx
	movabs rax, 2361183241434822607
	mov qword ptr [rip + online_next_keepalive_at], r12
	mulx rsi, rsi, rax
	mov eax, r14d
	shl rax, 4
	mov rdx, qword ptr [rax + rcx]
	xor eax, eax
	shr rsi, 4
	vzeroupper
	call log_printf
	jmp .L4fa58
.L4fa0c:
	test eax, eax
	sete al
	cmp byte ptr [rip + session_phase], 0
	sete cl
	and cl, al
	cmp rbx, 15001
	setae al
	and al, cl
	cmp al, 1
	jne .L4fa58
	lea rdi, [rip + aVi2getherServe]
	lea rsi, [rip + aServer]
	xor eax, eax
	mov byte ptr [rip + data_36c1316], 1
	mov byte ptr [rip + data_36c1336], 2
	vzeroupper
	call log_printf
	call close_online_connection
.L4fa58:
	mov rax, qword ptr [rip + rejoin_deadline_at]
	test rax, rax
	je .L4fb6a
	cmp byte ptr [rip + session_phase], 0
	jne .L4fb6a
	cmp r12, rax
	jae .L4fac4
	mov rax, qword ptr [rip + rejoin_next_try_at]
	cmp r12, rax
	jb .L501e9
	cmp dword ptr [rip + online_session_status], 3
	je .L501e9
	movzx eax, byte ptr [rip + online_client_byte_36c1728]
	mov byte ptr [rip + session_phase], al
	mov byte ptr [rip + online_client_data_36c16c1], 0
	cmp r12, qword ptr [rip + online_status_publish_at]
	jae .L4fb6a
	mov qword ptr [rip + online_status_publish_at], r12
	jmp .L4fb6a
.L4fac4:
	and byte ptr [rip + data_36c1306], -33
	lea rdi, [rip + aVi2getherNoWay]
	mov esi, 60
	xor eax, eax
	mov qword ptr [rip + rejoin_deadline_at], 0
	mov byte ptr [rip + session_descriptor], 0
	mov byte ptr [rip + data_36c16c5], 0
	mov byte ptr [rip + data_36c16c6], 0
	mov byte ptr [rip + data_36c16c7], 0
	mov byte ptr [rip + data_36c16c8], 0
	mov byte ptr [rip + data_36c16c9], 0
	mov byte ptr [rip + data_36c16ca], 0
	mov byte ptr [rip + data_36c16cb], 0
	mov byte ptr [rip + data_36c16cc], 0
	mov byte ptr [rip + data_36c16cd], 0
	mov byte ptr [rip + data_36c16ce], 0
	mov byte ptr [rip + data_36c16cf], 0
	mov byte ptr [rip + data_36c16d0], 0
	mov byte ptr [rip + data_36c16d1], 0
	mov byte ptr [rip + data_36c16d2], 0
	mov byte ptr [rip + data_36c16d3], 0
	mov byte ptr [rip + data_36c1316], 1
	mov byte ptr [rip + data_36c1336], 2
	vzeroupper
	call log_printf
.L4fb6a:
	movzx r12d, byte ptr [rip + data_36c1713]
	movzx eax, byte ptr [rip + own_roster_id]
	mov r13d, dword ptr [rip + online_session_status]
	mov r14d, dword ptr [rip + online_client_data_36c16d8]
	mov ebx, dword ptr [rip + is_online_connected]
	mov r15, qword ptr [rip + online_box_address]
	lea rsi, [rsp + 784]
	mov edi, 4
	vmovd xmm0, r12d
	mov dword ptr [rsp + 184], eax
	mov eax, r12d
	shr al, 2
	vpinsrb xmm0, xmm0, eax, 1
	vpinsrb xmm0, xmm0, byte ptr [rip + is_voice_chat_enabled], 2
	vmovdqa xmmword ptr [rsp + 240], xmm0
	vzeroupper
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rsp + 792]
	imul rax, qword ptr [rsp + 784], 1000000
	movabs rcx, 2361183241434822607
	shr rdx, 3
	mulx rcx, rcx, rcx
	vmovdqa xmm0, xmmword ptr [rsp + 240]
	shr rcx, 4
	add rcx, rax
	mov eax, r12d
	shr al, 3
	mov qword ptr [rsp + 208], rcx
	mov ecx, r12d
	shr r12b, 5
	shr cl, 4
	and r12b, 1
	and cl, 1
	vpinsrb xmm0, xmm0, eax, 3
	vpand xmm0, xmm0, xmmword ptr [rip + online_client_block_ab9580]
	vmovd dword ptr [rip + realtime_room_flags], xmm0
	mov byte ptr [rip + online_client_byte_411fd41], cl
	mov byte ptr [rip + is_realtime_room_owner], r12b
	mov eax, dword ptr [rip + clock_sample_table]
	cmp r13d, 2
	jne .L50140
	cmp r14d, 860313164
	jne .L50140
	cmp ebx, 2
	jne .L50140
	test eax, eax
	je .L501d4
	cmp dword ptr [rip + data_411fd34], 4
	jne .L501d4
	mov rax, qword ptr [rip + realtime_last_packet_at]
	mov r12, qword ptr [rsp + 208]
	cmp rax, -1
	jne .L4fca5
	mov rax, qword ptr [rip + online_client_long_411fec8]
.L4fca5:
	mov rdx, r12
	xor ecx, ecx
	sub rdx, rax
	cmovae rcx, rdx
	cmp rcx, 12000000
	jbe .L500e7
.L4fcbe:
	mov r13, qword ptr [rip + memset_ptr]
	movabs rax, 4294967297
	lea rdi, [rip + realtime_player_table]
	mov edx, 2561
	xor esi, esi
	mov qword ptr [rip + clock_sample_table], rax
	mov word ptr [rip + realtime_session_state], 0
	mov byte ptr [rip + byte_417c858], 0
	mov byte ptr [rip + byte_417dc78], 0
	mov byte ptr [rip + byte_417f098], 0
	mov byte ptr [rip + byte_41804b8], 0
	mov byte ptr [rip + byte_41818d8], 0
	mov byte ptr [rip + byte_4182cf8], 0
	mov byte ptr [rip + byte_4184118], 0
	mov byte ptr [rip + byte_4185538], 0
	mov byte ptr [rip + byte_4186958], 0
	mov byte ptr [rip + byte_4187d78], 0
	mov byte ptr [rip + byte_4189198], 0
	mov byte ptr [rip + byte_418a5b8], 0
	mov byte ptr [rip + byte_418b9d8], 0
	mov byte ptr [rip + byte_418cdf8], 0
	mov byte ptr [rip + byte_418e218], 0
	mov byte ptr [rip + byte_418f638], 0
	mov byte ptr [rip + byte_4190a58], 0
	mov byte ptr [rip + byte_4191e78], 0
	mov byte ptr [rip + byte_4193298], 0
	mov byte ptr [rip + byte_41946b8], 0
	mov byte ptr [rip + byte_4195ad8], 0
	mov byte ptr [rip + byte_4196ef8], 0
	mov byte ptr [rip + byte_4198318], 0
	mov byte ptr [rip + byte_4199738], 0
	mov byte ptr [rip + byte_419ab58], 0
	mov byte ptr [rip + byte_419bf78], 0
	mov byte ptr [rip + byte_419d398], 0
	mov byte ptr [rip + byte_419e7b8], 0
	mov byte ptr [rip + byte_419fbd8], 0
	mov byte ptr [rip + byte_41a0ff8], 0
	mov byte ptr [rip + byte_41a2418], 0
	call r13
	xor eax, eax
	cmp byte ptr [rip + realtime_marker_count], 0
	vpcmpeqd xmm0, xmm0, xmm0
	lea rbx, [rip + byte_417aa20]
	lea rcx, [rip + src]
	lea rdx, [rip + aS]
	mov esi, 24
	mov rdi, rbx
	setne al
	or dword ptr [rip + has_realtime_markers], eax
	cmp byte ptr [rip + data_36c1338], 0
	mov byte ptr [rip + realtime_marker_count], 0
	mov dword ptr [rip + is_realtime_room_active], 0
	mov byte ptr [rip + online_page_notice_kind], 0
	mov dword ptr [rip + int_41a487c], 0
	mov dword ptr [rip + realtime_pending_notice_count], 0
	mov qword ptr [rip + long_41b0410], -1
	mov dword ptr [rip + online_client_int_41a4284], 4294967295
	vmovdqu xmmword ptr [rip + block_41a3e60], xmm0
	lea rax, [rip + data_36c1338]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rip + online_client_long_41a3e70], -1
	mov qword ptr [rip + online_client_long_41b2450], 0
	vmovdqu xmmword ptr [rip + online_client_block_41b2460], xmm0
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rsp + 784], ymm0
	vmovdqu ymmword ptr [rsp + 816], ymm0
	vmovdqu ymmword ptr [rsp + 848], ymm0
	vmovdqu ymmword ptr [rsp + 880], ymm0
	cmovne rcx, rax
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	movzx r14d, al
	lea rdi, [rsp + 784]
	mov rsi, rbx
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	lea rdi, [rip + online_client_data_411fdc8]
	mov edx, 371800
	xor esi, esi
	mov dword ptr [rsp + 874], 0
	mov word ptr [rsp + 878], 99
	call r13
	vmovups ymm0, ymmword ptr [rsp + 784]
	vmovups ymm1, ymmword ptr [rsp + 816]
	vmovups ymm2, ymmword ptr [rsp + 848]
	vmovups ymm3, ymmword ptr [rsp + 880]
	lea rdi, [rip + long_411feb0]
	mov edx, 2088
	mov esi, 255
	mov byte ptr [rip + realtime_room_name_length], r14b
	mov byte ptr [rip + byte_411fd49], 0
	vmovups ymmword ptr [rip + block_411fd4a], ymm0
	vmovups ymmword ptr [rip + online_client_block_411fd6a], ymm1
	vmovups ymmword ptr [rip + online_client_block_411fd8a], ymm2
	vmovups ymmword ptr [rip + block_411fdaa], ymm3
	vzeroupper
	call r13
	lea rax, [rip + send_packet_type_42]
	lea rcx, [rip + handle_realtime_server_event]
	lea rdi, [rip + realtime_send_context]
	mov edx, 341200
	xor esi, esi
	mov qword ptr [rip + realtime_send_function], rax
	mov qword ptr [rip + realtime_receive_reply], rcx
	call r13
	vmovdqa ymm0, ymmword ptr [rip + block_aea840]
	vmovaps ymm3, ymmword ptr [rip + block_aeb420]
	mov dword ptr [rip + realtime_acknowledge_base], 4294967295
	vmovaps ymm4, ymmword ptr [rip + block_aebe00]
	vmovaps xmm1, xmmword ptr [rip + block_ab8b70]
	vmovapd xmm2, xmmword ptr [rip + block_ab9590]
	mov edx, dword ptr [rsp + 184]
	lea rdi, [rip + aRvConnectingAs]
	mov rsi, rbx
	xor eax, eax
	vmovdqu ymmword ptr [rip + block_4121ea4], ymm0
	vmovups ymmword ptr [rip + block_4121ec4], ymm3
	vmovaps ymm3, ymmword ptr [rip + block_ae8aa0]
	vmovups ymmword ptr [rip + block_4121ee4], ymm4
	vmovaps ymm4, ymmword ptr [rip + block_ae9980]
	vmovups ymmword ptr [rip + block_4121f04], ymm3
	vmovaps ymm3, ymmword ptr [rip + block_ae9100]
	vmovups ymmword ptr [rip + block_4121f24], ymm4
	vmovaps ymm4, ymmword ptr [rip + block_aea280]
	vmovups ymmword ptr [rip + block_4121f44], ymm3
	vmovaps ymm3, ymmword ptr [rip + block_aeb100]
	vmovups ymmword ptr [rip + block_4121f64], ymm4
	vmovaps ymm4, ymmword ptr [rip + block_aecb80]
	vmovups ymmword ptr [rip + block_4121f84], ymm3
	vmovaps ymm3, ymmword ptr [rip + block_aeb440]
	vmovups ymmword ptr [rip + block_4121fa4], ymm4
	vmovaps ymm4, ymmword ptr [rip + block_aeb460]
	vmovups ymmword ptr [rip + block_4121fc4], ymm3
	vmovaps ymm3, ymmword ptr [rip + block_aea860]
	vmovups ymmword ptr [rip + block_4121fe4], ymm4
	vmovaps ymm4, ymmword ptr [rip + block_aec0c0]
	vmovups ymmword ptr [rip + block_4122004], ymm3
	vmovaps ymm3, ymmword ptr [rip + block_ae99a0]
	vmovups ymmword ptr [rip + block_4122024], ymm4
	vmovapd ymm4, ymmword ptr [rip + block_aec860]
	vmovups ymmword ptr [rip + block_4122044], ymm3
	vmovapd ymm3, ymmword ptr [rip + block_ae8dc0]
	vmovupd ymmword ptr [rip + block_4122064], ymm4
	vmovupd ymmword ptr [rip + block_4122084], ymm3
	vmovups xmmword ptr [rip + block_41220a4], xmm1
	vmovapd xmm1, xmmword ptr [rip + block_ab7080]
	vmovupd xmmword ptr [rip + block_41220b4], xmm2
	vmovupd xmmword ptr [rip + block_41220c4], xmm1
	mov word ptr [rip + reliable_queue_free_count], 280
	vzeroupper
	call log_printf
.L500e7:
	mov rdi, r15
	call locate_realtime_box
	mov dword ptr [rsp + 300], eax
	test eax, eax
	je .L50392
	cmp dword ptr [rip + has_realtime_warning], 0
	jne .L50392
	cmp byte ptr [rip + is_game_code_locked], 0
	je .L5020e
	lea rdi, [rip + aRvPrologueChec]
	xor eax, eax
	mov qword ptr [rip + online_client_long_41b4df8], 1023
	mov dword ptr [rip + has_realtime_warning], 1
	call log_printf
	jmp .L50392
.L50140:
	test eax, eax
	je .L50150
	lea rdi, [rip + aLeftTheSession]
	call leave_realtime_session
.L50150:
	mov rdi, r15
	call locate_realtime_box
	mov rbx, qword ptr [rsp + 224]
	mov rdi, qword ptr [rsp + 208]
	test eax, eax
	je .L5286d
	cmp byte ptr [rip + online_client_byte_41b2ac8], 0
	je .L5286d
	call publish_realtime_room_info
	call publish_realtime_players
	mov byte ptr [rip + online_page_notice_kind], 0
	cmp dword ptr [rip + online_client_int_41b4ce8], 0
	je .L501ca
	lea rsi, [rip + online_client_data_36c19a4]
	lea rdx, [rip + online_client_data_41b37d8]
	mov edi, 4096
	mov ecx, 5392
	call write_menu_versioned_block
	test eax, eax
	jne .L501ca
	xor eax, eax
	cmp byte ptr [rip + online_page_notice_kind], 0
	setne al
	mov dword ptr [rip + online_client_int_41b4ce8], eax
.L501ca:
	call flush_events_to_menu
	jmp .L5286d
.L501d4:
	mov r12, qword ptr [rsp + 208]
	test eax, eax
	jne .L500e7
	jmp .L4fcbe
.L501e9:
	lea rcx, [r12 + 100]
	cmp r12, rax
	cmovbe rcx, rax
	cmp rcx, qword ptr [rip + online_status_publish_at]
	jae .L4fb6a
	mov qword ptr [rip + online_status_publish_at], rcx
	jmp .L4fb6a
.L5020e:
	mov r12d, 1023
	lea rbx, [rip + online_client_data_a36330]
	xor r15d, r15d
	xor r13d, r13d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L50230:
	mov r14, qword ptr [r15 + rbx]
	mov rsi, qword ptr [rip + game_image_base]
	mov byte ptr [rsp + 3272], 0
	add rsi, r14
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L50270
	mov rdi, rsi
	lea rsi, [rsp + 784]
	mov edx, 16
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	jne .L502a3
	jmp .L5028c
	.byte 0x0f,0x1f,0x40,0x00
.L50270:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 784]
	mov ecx, 16
	call read_game_memory
	test eax, eax
	jne .L502a3
.L5028c:
	vmovdqa xmm0, xmmword ptr [rsp + 784]
	vpxor xmm0, xmm0, xmmword ptr [r15 + rbx + 9]
	vptest xmm0, xmm0
	je .L502ea
.L502a3:
	movzx r14d, byte ptr [r15 + rbx + 8]
	bt r12, r14
	jae .L502c5
	mov rsi, qword ptr [r15 + rbx + 32]
	lea rdi, [rip + aRvMappedTitleD]
	mov edx, r14d
	xor eax, eax
	call log_printf
.L502c5:
	mov eax, 1
	inc r13d
	shlx rax, rax, r14
	andn r12, rax, r12
.L502d7:
	add r15, 40
	cmp r15, 2960
	jne .L50230
	jmp .L50360
.L502ea:
	movzx eax, byte ptr [r15 + rbx + 25]
	test rax, rax
	je .L502d7
	add r14, rax
	add r14, qword ptr [rip + game_image_base]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L50325
	mov rdi, r14
	lea rsi, [rsp + 3272]
	mov edx, 1
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	jne .L502a3
	jmp .L50348
.L50325:
	mov edi, dword ptr [rip + pid]
	mov rsi, r14
	lea rdx, [rsp + 3272]
	mov ecx, 1
	call read_game_memory
	test eax, eax
	jne .L502a3
.L50348:
	movzx eax, byte ptr [rsp + 3272]
	cmp al, byte ptr [r15 + rbx + 26]
	jne .L502a3
	jmp .L502d7
.L50360:
	lea rdi, [rip + aRvPrologueChec_0]
	mov esi, 74
	mov edx, r13d
	mov rcx, r12
	xor eax, eax
	mov qword ptr [rip + online_client_long_41b4df8], r12
	mov dword ptr [rip + has_realtime_warning], 1
	call log_printf
	mov r12, qword ptr [rsp + 208]
.L50392:
	mov qword ptr [rip + reliable_queue_extra], r12
	mov rcx, qword ptr [rip + online_client_long_411fec8]
	cmp rcx, -1
	jne .L503b0
	mov rcx, r12
	mov qword ptr [rip + online_client_long_411fec8], r12
.L503b0:
	mov eax, dword ptr [rip + realtime_leave_state]
	cmp eax, 1
	ja .L5050e
	mov rdx, qword ptr [rip + realtime_last_packet_at]
	mov rsi, r12
	cmp rdx, -1
	cmovne rcx, rdx
	xor edx, edx
	sub rsi, rcx
	cmovae rdx, rsi
	cmp rdx, 10000001
	jb .L50440
	mov dword ptr [rip + realtime_leave_state], 3
	vpxor xmm0, xmm0, xmm0
	mov rax, qword ptr [rip + realtime_receive_reply]
	vmovdqu ymmword ptr [rsp + 784], ymm0
	vmovdqu ymmword ptr [rsp + 832], ymm0
	vmovdqu ymmword ptr [rsp + 816], ymm0
	mov dword ptr [rsp + 784], 6
	test rax, rax
	je .L5050e
	mov rdi, qword ptr [rip + realtime_send_context]
	lea rsi, [rsp + 784]
	vzeroupper
	call rax
	jmp .L5050e
.L50440:
	test eax, eax
	je .L504d8
	mov rcx, qword ptr [rip + long_411feb8]
	mov rdx, r12
	xor eax, eax
	sub rdx, rcx
	cmovae rax, rdx
	cmp rcx, -1
	je .L5046d
	cmp rax, 400000
	jb .L5050e
.L5046d:
	lea rdi, [rip + keepalive_packet_buffer]
	mov edx, 13464
	xor esi, esi
	mov qword ptr [rip + long_411feb8], r12
	call qword ptr [rip + memset_ptr]
	mov byte ptr [rip + data_4173c64], 7
	mov qword ptr [rip + realtime_join_name], r12
	call build_keepalive_packet
	lea rdi, [rip + realtime_send_buffer]
	lea rdx, [rsp + 784]
	mov esi, 1172
	call build_realtime_packet
	test eax, eax
	js .L50507
	mov rcx, qword ptr [rip + realtime_send_function]
	test rcx, rcx
	je .L5050e
	mov rdi, qword ptr [rip + realtime_send_context]
	lea rsi, [rip + realtime_send_buffer]
	mov edx, eax
	call rcx
	jmp .L5050e
.L504d8:
	mov rcx, qword ptr [rip + long_411feb0]
	mov rdx, r12
	xor eax, eax
	sub rdx, rcx
	cmovae rax, rdx
	cmp rcx, -1
	je .L504f9
	cmp rax, 500000
	jb .L5050e
.L504f9:
	mov qword ptr [rip + long_411feb0], r12
	call send_realtime_join_packet
	jmp .L5050e
.L50507:
	inc qword ptr [rip + realtime_change_count]
.L5050e:
	movzx edx, byte ptr [rip + clock_sample_count]
	test edx, edx
	je .L50578
	movzx edi, byte ptr [rip + clock_sample_index]
	lea rsi, [rip + clock_sample_table]
	mov eax, edi
	shl eax, 4
	mov rcx, qword ptr [rax + rsi + 343720]
	mov rax, qword ptr [rax + rsi + 343728]
	cmp edx, 1
	jne .L50c4f
.L50545:
	cmp dword ptr [rip + is_realtime_room_active], 0
	je .L50560
	cmp rax, qword ptr [rip + online_client_long_41a3e58]
	jne .L50560
	cmp rcx, qword ptr [rip + realtime_traffic_totals]
	je .L50578
.L50560:
	mov qword ptr [rip + realtime_traffic_totals], rcx
	mov qword ptr [rip + online_client_long_41a3e58], rax
	mov dword ptr [rip + is_realtime_room_active], 1
.L50578:
	mov eax, dword ptr [rip + realtime_leave_state]
	mov ecx, dword ptr [rip + data_411fd34]
	xor eax, 1
	xor ecx, 2
	or ecx, eax
	sete byte ptr [rsp + 240]
	cmp dword ptr [rsp + 300], 0
	je .L50c2a
	lea rsi, [rip + online_client_data_41a4288]
	mov edi, 512
	mov edx, 256
	vzeroupper
	call read_menu_versioned_block
	mov ecx, 0
	mov dword ptr [rsp + 192], 0
	test eax, eax
	js .L505d5
	mov ecx, dword ptr [rip + is_position_display_enabled]
.L505d5:
	mov rsi, qword ptr [rip + realtime_box_range]
	cmp eax, 1
	mov dword ptr [rsp + 216], 0
	cmove ecx, eax
	mov dword ptr [rip + is_position_display_enabled], ecx
	test rsi, rsi
	je .L50d68
	mov r14d, dword ptr [rip + online_client_data_36c198c]
	mov r13d, dword ptr [rip + online_client_data_36c1988]
	lea rbx, [rip + realtime_box_range]
	mov dword ptr [rsp + 216], 0
	mov dword ptr [rsp + 192], 0
	jmp .L5064b
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L50630:
	mov r12, qword ptr [rsp + 208]
	mov r14d, r13d
.L5063b:
	mov rsi, qword ptr [rip + realtime_box_range]
	test rsi, rsi
	je .L50d68
.L5064b:
	cmp r14d, r13d
	jne .L5079f
	add rsi, 132992
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L50687
	mov rdi, rsi
	lea rsi, [rsp + 784]
	mov edx, 4
	xor ecx, ecx
	vzeroupper
	call copy_game_memory_direct
	test eax, eax
	je .L506aa
	jmp .L50cb0
.L50687:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 784]
	mov ecx, 4
	vzeroupper
	call read_game_memory
	test eax, eax
	jne .L50cb0
.L506aa:
	mov ecx, dword ptr [rsp + 784]
	test ecx, 4294934535
	jne .L50caa
	sub ecx, r14d
	je .L50cb0
	mov rax, qword ptr [rip + realtime_box_range]
	mov edx, r14d
	lea rsi, [rdx + rax + 133120]
	mov eax, dword ptr [rip + is_direct_memory_access_enabled]
	lea rdx, [rdx + rbx + 72]
	jbe .L506f1
	test eax, eax
	je .L50715
	mov rdi, rsi
	mov rsi, rdx
	jmp .L5075d
.L506f1:
	mov ecx, 32768
	sub ecx, r14d
	test eax, eax
	je .L5071d
	mov rdi, rsi
	mov rsi, rdx
	mov edx, ecx
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	je .L50730
	jmp .L50cb0
.L50715:
	mov edi, dword ptr [rip + pid]
	jmp .L5077c
.L5071d:
	mov edi, dword ptr [rip + pid]
	call read_game_memory
	test eax, eax
	jne .L50cb0
.L50730:
	mov ecx, dword ptr [rsp + 784]
	test ecx, ecx
	je .L50789
	mov rsi, qword ptr [rip + realtime_box_range]
	mov eax, 133120
	add rsi, rax
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L5076f
	mov rdi, rsi
	lea rsi, [rip + online_client_short_36c19b8]
.L5075d:
	mov edx, ecx
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	je .L50789
	jmp .L50cb0
.L5076f:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + online_client_short_36c19b8]
.L5077c:
	call read_game_memory
	test eax, eax
	jne .L50cb0
.L50789:
	mov r13d, dword ptr [rsp + 784]
	mov dword ptr [rip + online_client_data_36c1988], r13d
	mov r14d, dword ptr [rip + online_client_data_36c198c]
.L5079f:
	mov eax, r14d
	or eax, r13d
	test eax, 4294934535
	jne .L50c93
	cmp r13d, r14d
	je .L50630
	mov ecx, r14d
	movzx eax, word ptr [rcx + rbx + 72]
	mov edx, dword ptr [rcx + rbx + 75]
	movzx esi, byte ptr [rcx + rbx + 79]
	movzx r15d, byte ptr [rcx + rbx + 74]
	mov dword ptr [rsp + 784], edx
	mov byte ptr [rsp + 788], sil
	test r15b, r15b
	je .L507fc
	lea rsi, [rcx + rbx + 72]
	cmp r13d, r14d
	mov ecx, r13d
	mov edx, 32768
	mov r12d, r14d
	cmovbe ecx, edx
	jmp .L50875
.L507fc:
	cmp r13d, r14d
	ja .L50c93
	mov ecx, 32768
	movzx eax, ax
	sub ecx, r14d
	cmp ecx, eax
	jne .L50c93
	mov dword ptr [rip + online_client_data_36c198c], 0
	test r13b, 7
	jne .L50c93
	test r13d, r13d
	je .L50630
	mov ecx, dword ptr [rip + online_client_int_36c19bb]
	movzx eax, word ptr [rip + online_client_short_36c19b8]
	movzx r15d, byte ptr [rip + online_client_byte_36c19ba]
	xor r12d, r12d
	lea rsi, [rip + online_client_short_36c19b8]
	mov dword ptr [rsp + 784], ecx
	movzx ecx, byte ptr [rip + online_client_byte_36c19bf]
	mov byte ptr [rsp + 788], cl
	mov ecx, r13d
	test r15b, r15b
	je .L50c93
.L50875:
	lea edx, [rax - 817]
	cmp dx, 64727
	jb .L50c93
	movzx edx, ax
	sub ecx, r12d
	lea r14d, [rdx + 7]
	and r14d, -8
	cmp r14d, ecx
	ja .L50c93
	mov edi, dword ptr [rsp + 784]
	movzx ecx, byte ptr [rsp + 788]
	mov word ptr [rip + online_client_short_4408818], ax
	mov byte ptr [rip + online_client_byte_440881a], r15b
	add rsi, 8
	add edx, -8
	mov dword ptr [rip + online_client_int_440881b], edi
	lea rdi, [rip + online_client_block_4408820]
	mov byte ptr [rip + online_client_byte_440881f], cl
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	add r14d, r12d
	mov eax, 0
	lea rdi, [rip + online_client_short_4408818]
	mov esi, 2
	cmp r14d, 32768
	cmove r14d, eax
	mov dword ptr [rip + online_client_data_36c198c], r14d
	call is_menu_record_size_valid
	test eax, eax
	jne .L5091f
	inc dword ptr [rip + realtime_box_sequence]
	mov r12, qword ptr [rsp + 208]
	jmp .L5063b
.L5091f:
	mov r12, qword ptr [rsp + 208]
	movzx eax, r15b
	add eax, -6
	cmp eax, 16
	ja .L50a2f
	lea rcx, [rip + jpt_50945]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov ecx, dword ptr [rsp + 216]
	cmp ecx, 255
	jg .L50c12
	vmovdqu ymm0, ymmword ptr [rip + online_client_block_4408820]
	movsxd rax, ecx
	inc ecx
	lea rdx, [rip + online_client_data_4408b50]
	mov dword ptr [rsp + 216], ecx
	mov rcx, qword ptr [rip + online_client_long_4408840]
	lea rax, [rax + 4*rax]
	mov qword ptr [rdx + 8*rax + 32], rcx
	vmovdqu ymmword ptr [rdx + 8*rax], ymm0
	jmp .L5063b
	mov edx, 516
	lea rdi, [rip + online_client_byte_41a3e7c]
	lea rsi, [rip + online_client_block_4408820]
	call qword ptr [rip + memcpy_ptr]
	mov dword ptr [rip + online_client_int_41a3e78], 1
	jmp .L5063b
	mov ecx, dword ptr [rsp + 192]
	cmp ecx, 255
	jg .L50c1e
	mov esi, dword ptr [rip + online_client_block_4408820]
	movsxd rax, ecx
	inc ecx
	lea rdx, [rip + online_client_data_440b350]
	mov dword ptr [rsp + 192], ecx
	mov dword ptr [rdx + 4*rax], esi
	jmp .L5063b
	movzx eax, byte ptr [rip + online_client_data_440882c]
	lea rdi, [rip + menu_event_ring_header]
	mov esi, 22
	lea rdx, [rip + match_record_type_and_slot]
	lea rcx, [rsp + 656]
	mov r8d, 1
	mov byte ptr [rsp + 656], 0
	mov byte ptr [rsp + 657], al
	call drain_shared_ring
	movzx r15d, byte ptr [rip + online_client_byte_440881a]
.L50a2f:
	movzx eax, byte ptr [rip + online_client_block_4408820]
	cmp r15b, 24
	sete cl
	test al, al
	setns dl
	and dl, cl
	cmp dl, 1
	jne .L50a86
	lea rdi, [rip + menu_event_ring_header]
	mov esi, 24
	lea rdx, [rip + match_record_type_and_index]
	lea rcx, [rsp + 480]
	mov r8d, 1
	mov byte ptr [rsp + 480], 0
	mov byte ptr [rsp + 481], al
	call drain_shared_ring
	movzx r15d, byte ptr [rip + online_client_byte_440881a]
.L50a86:
	movzx esi, r15b
	lea rax, [rip + menu_event_ring_header]
	cmp dword ptr [rax + 4*rsi + 16], 1024
	jb .L50abf
	lea rdi, [rip + menu_event_ring_header]
	xor edx, edx
	xor ecx, ecx
	mov r8d, 1
	call drain_shared_ring
	inc dword ptr [rip + online_client_int_3566144]
	movzx r15d, byte ptr [rip + online_client_byte_440881a]
.L50abf:
	movzx r13d, word ptr [rip + online_client_short_4408818]
	lea edx, [r13 - 8]
	mov word ptr [rsp + 784], r13w
	mov byte ptr [rsp + 786], r15b
	mov byte ptr [rsp + 787], 0
	mov dword ptr [rsp + 788], 0
	cmp edx, 808
	ja .L52260
	mov r14d, dword ptr [rip + menu_event_ring_header]
	mov eax, dword ptr [rip + menu_event_read_position]
	add r13d, 7
	and r13d, -8
	mov ecx, r14d
	sub ecx, eax
	add ecx, dword ptr [rip + online_client_data_3566140]
	cmp ecx, r13d
	jb .L52260
	lea edi, [r14 - 1]
	lea rsi, [rsp + 784]
	mov qword ptr [rsp + 184], rdx
	and edi, eax
	mov eax, 8
	sub r14d, edi
	cmp r14d, 8
	cmovae r14d, eax
	add rdi, qword ptr [rip + menu_event_ring_data]
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	mov rdi, qword ptr [rip + menu_event_ring_data]
	mov edx, 8
	lea rsi, [rsp + r14 + 784]
	sub edx, r14d
	call qword ptr [rip + memcpy_ptr]
	mov eax, dword ptr [rip + menu_event_read_position]
	mov r14d, dword ptr [rip + menu_event_ring_header]
	lea rsi, [rip + online_client_block_4408820]
	add eax, 8
	lea edi, [r14 - 1]
	and edi, eax
	mov rax, qword ptr [rsp + 184]
	sub r14d, edi
	cmp r14d, eax
	cmovae r14d, eax
	add rdi, qword ptr [rip + menu_event_ring_data]
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	mov rdx, qword ptr [rsp + 184]
	mov rdi, qword ptr [rip + menu_event_ring_data]
	lea rax, [rip + online_client_short_4408818]
	lea rsi, [r14 + rax + 8]
	sub edx, r14d
	call qword ptr [rip + memcpy_ptr]
	add dword ptr [rip + menu_event_read_position], r13d
	cmp r15b, 80
	movzx eax, r15b
	mov ecx, 0
	mov r14d, dword ptr [rip + online_client_data_36c198c]
	mov r13d, dword ptr [rip + online_client_data_36c1988]
	cmovae eax, ecx
	lea rcx, [rip + menu_event_ring_header]
	movzx eax, al
	inc dword ptr [rcx + 4*rax + 16]
	jmp .L5063b
.L50c12:
	inc qword ptr [rip + realtime_byte_totals]
	jmp .L5063b
.L50c1e:
	inc qword ptr [rip + online_client_long_41a4860]
	jmp .L5063b
.L50c2a:
	mov dword ptr [rip + is_position_display_enabled], 0
	mov dword ptr [rsp + 192], 0
	mov dword ptr [rsp + 216], 0
	jmp .L50d68
.L50c4f:
	dec edx
	inc edi
	jmp .L50c6a
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L50c60:
	inc edi
	dec edx
	je .L50545
.L50c6a:
	mov r8d, edi
	and r8d, 7
	shl r8d, 4
	mov r9, qword ptr [r8 + rsi + 343720]
	cmp r9, rcx
	jae .L50c60
	lea rax, [r8 + rsi + 343720]
	mov rcx, r9
	mov rax, qword ptr [rax + 8]
	jmp .L50c60
.L50c93:
	inc dword ptr [rip + realtime_box_sequence]
	mov r12, qword ptr [rsp + 208]
	mov dword ptr [rip + online_client_data_36c198c], r13d
	jmp .L50cb0
.L50caa:
	inc dword ptr [rip + realtime_box_sequence]
.L50cb0:
	mov rbx, qword ptr [rip + realtime_box_range]
	test rbx, rbx
	je .L50d68
	mov eax, dword ptr [rip + online_client_data_36c198c]
	cmp eax, dword ptr [rip + realtime_box_header]
	je .L50d68
	add rbx, 133056
	mov esi, 4
	mov rdi, rbx
	vzeroupper
	call is_realtime_box_write_allowed
	test eax, eax
	je .L50d11
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L50d3e
	lea rsi, [rip + online_client_data_36c198c]
	mov rdi, rbx
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L50d58
.L50d11:
	mov eax, dword ptr [rip + data_36c19b4]
	lea ecx, [rax + 1]
	mov dword ptr [rip + data_36c19b4], ecx
	test eax, eax
	jne .L50d68
	lea rdi, [rip + aRvWriteRefused]
	mov esi, 133056
	mov edx, 4
	xor eax, eax
	call log_printf
	jmp .L50d68
.L50d3e:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + online_client_data_36c198c]
	mov rsi, rbx
	mov ecx, 4
	call write_game_memory
.L50d58:
	test eax, eax
	jne .L50d68
	mov eax, dword ptr [rip + online_client_data_36c198c]
	mov dword ptr [rip + realtime_box_header], eax
.L50d68:
	cmp byte ptr [rip + online_client_data_411fd3c], 0
	mov edx, dword ptr [rip + is_position_display_enabled]
	je .L50d8d
	test edx, edx
	sete al
	cmp byte ptr [rip + online_client_byte_41a4290], 0
	setne cl
	or cl, al
	movzx eax, cl
	jmp .L50d8f
.L50d8d:
	xor eax, eax
.L50d8f:
	test edx, edx
	mov dword ptr [rip + realtime_player_count], eax
	sete dl
	cmp byte ptr [rip + online_client_byte_41a428c], 0
	movzx ecx, byte ptr [rip + online_client_byte_41a428f]
	sete sil
	or sil, dl
	cmp cl, -1
	sete dl
	or dl, sil
	jne .L50ea6
	mov rdx, qword ptr [rip + online_client_long_41b2450]
	test rdx, rdx
	je .L50ddd
	mov rsi, r12
	sub rsi, rdx
	cmp rsi, 1000000
	jb .L50ea6
.L50ddd:
	mov qword ptr [rip + online_client_long_41b2450], r12
	movzx esi, cl
	cmp cl, 6
	mov edx, 6
	cmovb edx, esi
	cmp dword ptr [rip + online_client_data_41b2468], 0
	je .L50e26
	mov sil, 1
	cmp byte ptr [rip + online_client_byte_41b2470], dl
	jne .L50e2c
	test cl, cl
	mov rsi, r12
	setne dil
	sub rsi, qword ptr [rip + online_client_long_41b2458]
	cmp rsi, 10000000
	setae sil
	and sil, dil
	jmp .L50e2c
.L50e26:
	test cl, cl
	setne sil
.L50e2c:
	mov rdi, qword ptr [rip + online_client_block_41b2460]
	test cl, cl
	sete r8b
	test rdi, rdi
	setne r9b
	and r9b, r8b
	cmp r9b, 1
	jne .L50e5c
	mov r8, r12
	sub r8, rdi
	cmp r8, 2000000
	setae dil
	jmp .L50e5e
.L50e5c:
	xor edi, edi
.L50e5e:
	or dil, sil
	test dil, 1
	je .L50ea6
	xor edi, edi
	test sil, sil
	mov esi, 0
	cmovne rsi, r12
	test cl, cl
	movabs rcx, 4294967297
	cmovne rsi, rdi
	mov qword ptr [rip + online_client_block_41b2460], rsi
	mov qword ptr [rip + online_client_data_41b2468], rcx
	mov byte ptr [rip + online_client_byte_41b2470], dl
	mov qword ptr [rip + online_client_long_41b2458], r12
	mov byte ptr [rip + online_client_byte_41b2471], dl
.L50ea6:
	mov rdx, r12
	movabs rcx, 2361183241434822607
	lea r11, [rip + clock_sample_table]
	shr rdx, 3
	mulx rcx, rcx, rcx
	xor edx, edx
	shr rcx, 4
	jmp .L50edd
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L50ed0:
	add rdx, 40
	cmp rdx, 2560
	je .L50f05
.L50edd:
	cmp byte ptr [rdx + r11 + 371980], 0
	je .L50ed0
	mov esi, ecx
	sub esi, dword ptr [rdx + r11 + 371988]
	cmp esi, 25000
	jb .L50ed0
	mov byte ptr [rdx + r11 + 371980], 0
	jmp .L50ed0
.L50f05:
	test eax, eax
	je .L513c5
	movzx eax, byte ptr [rip + realtime_session_state]
	test al, al
	setne bl
	cmp al, byte ptr [rip + realtime_local_slot]
	sete r14b
	cmp dword ptr [rip + int_41a487c], 0
	sete al
	and al, byte ptr [rsp + 240]
	cmp al, 1
	jne .L50f85
	mov r15d, ebx
	lea rbx, [rsp + 784]
	mov edx, 816
	xor esi, esi
	mov rdi, rbx
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov rdi, rbx
	mov byte ptr [rsp + 784], 11
	mov byte ptr [rsp + 792], 1
	mov ebx, r15d
	call queue_reliable_event
	xor ecx, ecx
	test eax, eax
	lea r11, [rip + clock_sample_table]
	sete cl
	mov dword ptr [rip + int_41a487c], ecx
.L50f85:
	cmp dword ptr [rip + is_realtime_roster_changed], 0
	je .L50fb7
	movzx esi, byte ptr [rip + realtime_local_slot]
	mov edi, 12
	xor edx, edx
	xor ecx, ecx
	vzeroupper
	call push_shared_ring_record
	lea r11, [rip + clock_sample_table]
	mov dword ptr [rip + is_realtime_roster_changed], 0
.L50fb7:
	mov eax, dword ptr [rip + realtime_pending_notice_count]
	mov rsi, qword ptr [rip + realtime_box_range]
	and bl, r14b
	test eax, eax
	setg cl
	test rsi, rsi
	setne dl
	xor r14d, r14d
	and dl, cl
	cmp dl, 1
	jne .L51477
	lea r15, [rip + online_client_data_41a4898]
	xor r14d, r14d
	vxorpd xmm1, xmm1, xmm1
	mov byte ptr [rsp + 320], bl
.L50ff5:
	imul rax, r14, 2000
	mov qword ptr [rsp + 304], r14
	movzx ebx, byte ptr [rax + r11 + 543584]
	movzx r14d, byte ptr [rax + r11 + 543585]
	lea r12, [rax + r11 + 543576]
	mov r13d, ebx
	sub r13d, r14d
	jle .L51107
	mov rax, qword ptr [r12]
	movzx ecx, byte ptr [rip + realtime_local_slot]
	mov edx, r13d
	mov edi, r14d
	mov r8, r15
	xor r9d, r9d
	shl rdx, 4
	shl edi, 6
	lea rdx, [rdx + 4*rdx]
	.byte 0x0f,0x1f,0x40,0x00
.L51050:
	movzx r10d, word ptr [r8 + rdi]
	vmovapd xmmword ptr [rsp + r9 + 784], xmm1
	mov qword ptr [rsp + r9 + 784], rax
	mov byte ptr [rsp + r9 + 792], cl
	vmovups xmm0, xmmword ptr [r8 + rdi + 8]
	mov word ptr [rsp + r9 + 800], r10w
	movzx r10d, byte ptr [r8 + rdi + 2]
	mov byte ptr [rsp + r9 + 802], r10b
	movzx r10d, byte ptr [r8 + rdi + 60]
	mov byte ptr [rsp + r9 + 803], r10b
	mov r10d, dword ptr [r8 + rdi + 4]
	mov dword ptr [rsp + r9 + 804], r10d
	vmovups xmmword ptr [rsp + r9 + 808], xmm0
	mov r10, qword ptr [r8 + rdi + 24]
	vmovdqu xmm0, xmmword ptr [r8 + rdi + 32]
	mov qword ptr [rsp + r9 + 824], r10
	mov r10d, dword ptr [r8 + rdi + 56]
	vmovdqu xmmword ptr [rsp + r9 + 832], xmm0
	mov dword ptr [rsp + r9 + 860], 0
	mov dword ptr [rsp + r9 + 856], r10d
	mov r10, qword ptr [r8 + rdi + 48]
	add r8, 64
	mov qword ptr [rsp + r9 + 848], r10
	add r9, 80
	cmp rdx, r9
	jne .L51050
.L51107:
	mov eax, dword ptr [rip + online_client_data_36c1994]
	mov edx, dword ptr [rip + online_client_data_36c1998]
	mov qword ptr [rsp + 184], r13
	mov qword ptr [rsp + 264], r15
	mov qword ptr [rsp + 272], r12
	lea ecx, [rax + r13]
	sub ecx, edx
	cmp ecx, 512
	jbe .L51164
	add rsi, 42560
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L5116a
	mov rdi, rsi
	lea rsi, [rip + online_client_data_36c1998]
	mov edx, 4
	xor ecx, ecx
	vzeroupper
	call copy_game_memory_direct
	jmp .L51184
.L51164:
	mov ecx, eax
	sub ecx, edx
	jmp .L511c0
.L5116a:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + online_client_data_36c1998]
	mov ecx, 4
	vzeroupper
	call read_game_memory
.L51184:
	lea r11, [rip + clock_sample_table]
	vxorpd xmm1, xmm1, xmm1
	test eax, eax
	jne .L51459
	mov eax, dword ptr [rip + online_client_data_36c1994]
	mov ecx, eax
	sub ecx, dword ptr [rip + online_client_data_36c1998]
	cmp ecx, 512
	jbe .L511c0
.L511ad:
	xor r12d, r12d
	jmp .L51360
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L511c0:
	xor r12d, r12d
	cmp bl, r14b
	je .L51360
	cmp ecx, 511
	ja .L51360
	mov rdx, qword ptr [rsp + 184]
	xor r12d, r12d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L511f0:
	mov esi, 512
	sub edx, r12d
	and eax, 511
	mov r13d, 512
	mov r15, qword ptr [rip + realtime_box_range]
	sub esi, ecx
	cmp edx, esi
	cmovb esi, edx
	sub r13d, eax
	cmp esi, r13d
	cmovb r13d, esi
	shl eax, 4
	lea r14d, [rax + 4*rax]
	mov eax, r13d
	add r14, 42624
	shl eax, 4
	lea ebx, [rax + 4*rax]
	add r15, r14
	mov rdi, r15
	mov rsi, rbx
	vzeroupper
	call is_realtime_box_write_allowed
	test eax, eax
	je .L51425
	mov eax, r12d
	lea rax, [rax + 4*rax]
	shl rax, 4
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rdx, [rsp + rax + 784]
	je .L51280
	mov rsi, rdx
	mov rdi, r15
	mov edx, ebx
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L51290
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L51280:
	mov edi, dword ptr [rip + pid]
	mov rsi, r15
	mov ecx, ebx
	call write_game_memory
.L51290:
	lea r11, [rip + clock_sample_table]
	vxorpd xmm1, xmm1, xmm1
	test eax, eax
	jne .L51459
	mov eax, dword ptr [rip + online_client_data_36c1994]
	mov rdx, qword ptr [rsp + 184]
	add r12d, r13d
	add eax, r13d
	mov dword ptr [rip + online_client_data_36c1994], eax
	cmp r12d, edx
	jae .L512d6
	mov ecx, eax
	sub ecx, dword ptr [rip + online_client_data_36c1998]
	cmp ecx, 512
	jb .L511f0
.L512d6:
	test r12d, r12d
	je .L511ad
	mov rbx, qword ptr [rip + realtime_box_range]
	mov eax, 42496
	mov esi, 4
	add rbx, rax
	mov rdi, rbx
	call is_realtime_box_write_allowed
	test eax, eax
	je .L51cbc
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L51327
	mov rdi, rbx
	lea rsi, [rip + online_client_data_36c1994]
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L51341
.L51327:
	mov edi, dword ptr [rip + pid]
	mov rsi, rbx
	lea rdx, [rip + online_client_data_36c1994]
	mov ecx, 4
	call write_game_memory
.L51341:
	lea r11, [rip + clock_sample_table]
	vxorpd xmm1, xmm1, xmm1
	test r12d, r12d
	js .L51459
	test eax, eax
	jne .L51459
	nop dword ptr [rax]
.L51360:
	mov rax, qword ptr [rsp + 272]
	add r12b, byte ptr [rax + 9]
	mov byte ptr [rax + 9], r12b
	cmp r12b, byte ptr [rax + 8]
	jb .L51459
	mov r14, qword ptr [rsp + 304]
	movsxd rax, dword ptr [rip + realtime_pending_notice_count]
	mov r12, qword ptr [rsp + 208]
	mov r15, qword ptr [rsp + 264]
	inc r14
	cmp r14, rax
	jge .L513b8
	mov rsi, qword ptr [rip + realtime_box_range]
	add r15, 2000
	test rsi, rsi
	jne .L50ff5
.L513b8:
	movzx ebx, byte ptr [rsp + 320]
	jmp .L51477
.L513c5:
	cmp dword ptr [rip + int_41a487c], 0
	setne al
	and al, byte ptr [rsp + 240]
	cmp al, 1
	jne .L51a37
	lea rbx, [rsp + 784]
	mov edx, 816
	xor esi, esi
	mov rdi, rbx
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov rdi, rbx
	mov byte ptr [rsp + 784], 11
	call queue_reliable_event
	xor ecx, ecx
	test eax, eax
	setne cl
	mov dword ptr [rip + int_41a487c], ecx
	mov dword ptr [rip + realtime_pending_notice_count], 0
	jmp .L51a37
.L51425:
	mov eax, dword ptr [rip + data_36c19b4]
	lea r11, [rip + clock_sample_table]
	lea ecx, [rax + 1]
	mov dword ptr [rip + data_36c19b4], ecx
	test eax, eax
	jne .L51459
	lea rdi, [rip + aRvWriteRefused]
	mov rsi, r14
	mov edx, ebx
.L5144b:
	xor eax, eax
	call log_printf
	lea r11, [rip + clock_sample_table]
.L51459:
	mov eax, dword ptr [rip + realtime_pending_notice_count]
	mov r12, qword ptr [rsp + 208]
	movzx ebx, byte ptr [rsp + 320]
	mov r14, qword ptr [rsp + 304]
.L51477:
	sub eax, r14d
	mov ecx, r14d
	lea rdi, [rip + data_41a4888]
	imul rcx, rcx, 2000
	cdqe
	imul rdx, rax, 2000
	lea rsi, [rcx + r11 + 543576]
	vzeroupper
	call qword ptr [rip + memmove_ptr]
	sub dword ptr [rip + realtime_pending_notice_count], r14d
	mov eax, ebx
	cmp byte ptr [rip + realtime_local_slot], 0
	not al
	setne cl
	and al, byte ptr [rsp + 240]
	and al, cl
	cmp al, 1
	jne .L514d6
	mov edi, 14
	mov esi, 4
	call read_menu_event_ring
.L514d6:
	and bl, byte ptr [rsp + 240]
	cmp bl, 1
	jne .L51a37
	mov edi, 13
	mov esi, 8
	call read_menu_event_ring
	cdqe
	mov ebx, 100000
	add qword ptr [rip + online_client_long_41b2438], rax
	mov eax, 1000000
	test byte ptr [rip + realtime_event_kind], 2
	cmove rbx, rax
	mov rax, qword ptr [rip + long_41b0410]
	cmp rax, -1
	je .L5153e
	cmp dword ptr [rsp + 300], 0
	je .L51a37
	mov rcx, r12
	sub rcx, rax
	cmp rcx, rbx
	jae .L5154c
	jmp .L51a37
.L5153e:
	cmp dword ptr [rsp + 300], 0
	je .L51a37
.L5154c:
	lea r13, [rip + online_client_data_440b750]
	mov edi, 19456
	mov edx, 22800
	mov rsi, r13
	call read_menu_versioned_block
	cmp eax, 1
	jne .L51a37
	mov eax, dword ptr [rip + online_client_int_440b754]
	cmp eax, dword ptr [rip + online_client_int_41b0418]
	mov ecx, dword ptr [rip + online_client_int_440b758]
	setne dl
	test ecx, ecx
	setne sil
	and sil, dl
	cmp sil, 1
	jne .L51a37
	cmp ecx, 356
	mov r9d, 356
	movabs rdx, 206158430304
	cmovb r9d, ecx
	mov rcx, qword ptr [rip + long_41b0410]
	mov qword ptr [rsp + 3272], rdx
	mov rdx, r12
	cmp rcx, -1
	je .L515de
	mov rdx, r12
	lea esi, [rbx + rbx]
	sub rdx, rcx
	add rcx, rbx
	cmp rdx, rsi
	cmovae rcx, r12
	mov rdx, rcx
.L515de:
	mov qword ptr [rip + long_41b0410], rdx
	mov dword ptr [rip + online_client_int_41b0418], eax
	vmovsd xmm1, qword ptr [rip + online_client_long_aeef60]
	vmovsd xmm2, qword ptr [rip + online_client_long_aef040]
	vmovsd xmm3, qword ptr [rip + online_client_long_aee9d0]
	vmovsd xmm4, qword ptr [rip + online_client_long_aeebc0]
	mov r9d, r9d
	lea r12, [rip + online_client_data_4411060]
	vpxor xmm0, xmm0, xmm0
	movzx esi, byte ptr [rip + realtime_event_kind]
	mov eax, dword ptr [rip + online_client_int_41b041c]
	mov qword ptr [rsp + 320], r9
	bt esi, 1
	mov dword ptr [rsp + 264], esi
	adc eax, 0
	xor r14d, r14d
	xor ebx, ebx
	mov dword ptr [rip + online_client_int_41b041c], eax
	mov dword ptr [rsp + 304], eax
	and eax, 3
	movzx ecx, byte ptr [rip + online_page_notice_kind]
	mov r10d, dword ptr [rip + is_realtime_room_locked]
	mov dword ptr [rsp + 272], eax
	imul r8, rcx, 168
	mov qword ptr [rsp + 184], rcx
	xor ecx, ecx
	jmp .L51741
.L5167c:
	mov rdx, r14
	mov eax, 262
	shl rdx, 6
	movzx edx, byte ptr [rdx + r13 + 19]
	bextr edx, edx, eax
	mov edi, dword ptr [rsp + 4*rdx + 3272]
	lea r11d, [rdi - 1]
	mov dword ptr [rsp + 4*rdx + 3272], r11d
	test edi, edi
	jle .L51735
.L516ae:
	mov r11, r14
	movsxd r15, ebx
	inc ebx
	shl r11, 6
	movzx eax, word ptr [r11 + r13 + 16]
	shl r15, 6
	vmovups xmm5, xmmword ptr [r11 + r13 + 24]
	vmovdqu ymmword ptr [r15 + r12], ymm0
	movzx edi, byte ptr [r11 + r13 + 19]
	mov edx, dword ptr [r11 + r13 + 20]
	vmovdqu ymmword ptr [r15 + r12 + 32], ymm0
	mov word ptr [r15 + r12], ax
	movzx eax, byte ptr [r11 + r13 + 18]
	cmp al, 2
	cmovae eax, ecx
	mov byte ptr [r15 + r12 + 2], al
	mov byte ptr [r15 + r12 + 60], dil
	mov dword ptr [r15 + r12 + 4], edx
	vmovups xmmword ptr [r15 + r12 + 8], xmm5
	vmovupd xmm5, xmmword ptr [r11 + r13 + 48]
	mov rax, qword ptr [r11 + r13 + 40]
	mov edi, dword ptr [r11 + r13 + 72]
	mov rdx, qword ptr [r11 + r13 + 64]
	mov qword ptr [r15 + r12 + 24], rax
	vmovupd xmmword ptr [r15 + r12 + 32], xmm5
	mov dword ptr [r15 + r12 + 56], edi
	mov qword ptr [r15 + r12 + 48], rdx
.L51735:
	inc r14
	cmp r14, r9
	je .L518df
.L51741:
	test r10d, r10d
	je .L5167c
	test sil, 2
	je .L516ae
	mov rdx, r14
	shl rdx, 6
	cmp byte ptr [rdx + r13 + 18], 0
	lea r15, [rdx + r13 + 16]
	jne .L51805
	movzx edi, word ptr [r15]
	lea rax, [rip + clock_sample_table]
	mov r9d, r10d
	mov esi, edi
	mov r11d, edi
	shr esi, 3
	and r11b, 7
	movzx ecx, byte ptr [rsi + rax + 591600]
	movzx eax, byte ptr [r15 + 3]
	mov edx, ecx
	mov r10d, ecx
	and al, 66
	bts edx, r11d
	btr r10d, r11d
	cmp al, 64
	lea rax, [rip + clock_sample_table]
	cmove r10d, edx
	mov byte ptr [rsi + rax + 591600], r10b
	mov r10d, r9d
	mov r9, qword ptr [rsp + 320]
	mov esi, dword ptr [rsp + 264]
	jne .L51805
	mov eax, 1
	shlx eax, eax, r11d
	test eax, ecx
	mov ecx, 0
	je .L516ae
	add edi, dword ptr [rsp + 304]
	imul eax, edi, 3435973837
	rorx eax, eax, 1
	cmp eax, 429496730
	jae .L51735
	jmp .L516ae
.L51805:
	vmovsd xmm6, qword ptr [r15 + 24]
	cmp byte ptr [rsp + 184], 0
	setne al
	vucomisd xmm1, xmm6
	setbe cl
	and cl, al
	cmp cl, 1
	mov ecx, 0
	jne .L516ae
	vmovsd xmm7, qword ptr [r15 + 8]
	vmovsd xmm8, qword ptr [r15 + 16]
	xor r15d, r15d
	vmovapd xmm5, xmm2
	lea rax, [rip + clock_sample_table]
	jmp .L5185c
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L51850:
	add r15, 168
	cmp r8, r15
	je .L518a7
.L5185c:
	cmp byte ptr [r15 + rax + 604856], 0
	je .L51850
	vmovsd xmm10, qword ptr [r15 + rax + 604904]
	vmovsd xmm9, qword ptr [r15 + rax + 604896]
	vmovsd xmm11, qword ptr [r15 + rax + 604912]
	vsubsd xmm10, xmm10, xmm8
	vsubsd xmm9, xmm9, xmm7
	vsubsd xmm11, xmm11, xmm6
	vmulsd xmm10, xmm10, xmm10
	vfmadd231sd xmm10, xmm9, xmm9
	vfmadd231sd xmm10, xmm11, xmm11
	vminsd xmm5, xmm10, xmm5
	jmp .L51850
.L518a7:
	xor eax, eax
	cmp dword ptr [rsp + 272], 1
	sete al
	xor edx, edx
	test byte ptr [rsp + 304], 1
	sete dl
	vucomisd xmm3, xmm5
	cmovb edx, eax
	vucomisd xmm4, xmm5
	jae .L516ae
	test dl, dl
	je .L51735
	jmp .L516ae
.L518df:
	cmp dword ptr [rip + realtime_leave_state], 1
	mov dword ptr [rsp + 184], ebx
	jne .L51a09
	test r10d, r10d
	mov eax, 12
	mov ebx, 31
	cmove ebx, eax
	cmp dword ptr [rsp + 184], 0
	jle .L51a09
	mov r15d, dword ptr [rsp + 184]
	mov eax, ebx
	xor r13d, r13d
	mov dword ptr [rsp + 304], ebx
	shl eax, 6
	mov qword ptr [rsp + 272], rax
	jmp .L51959
.L51932:
	inc qword ptr [rip + realtime_change_count]
.L51939:
	mov ebx, dword ptr [rsp + 304]
	add r12, qword ptr [rsp + 272]
	add r13d, ebx
	cmp dword ptr [rsp + 184], r13d
	jle .L51a09
.L51959:
	mov edx, 13464
	lea rdi, [rip + keepalive_packet_buffer]
	xor esi, esi
	mov r14d, r15d
	vzeroupper
	call qword ptr [rip + memset_ptr]
	cmp dword ptr [rip + is_realtime_room_locked], 0
	mov rcx, qword ptr [rsp + 208]
	lea rdi, [rip + realtime_payload_length]
	mov rsi, r12
	setne al
	shl al, 2
	or al, 11
	sub r15d, ebx
	cmovge r14d, ebx
	mov byte ptr [rip + data_4173c64], al
	mov qword ptr [rip + realtime_join_name], rcx
	mov byte ptr [rip + data_4175600], r14b
	shl r14d, 6
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	call build_keepalive_packet
	mov esi, 1172
	lea rdi, [rip + realtime_send_buffer]
	lea rdx, [rsp + 784]
	call build_realtime_packet
	test eax, eax
	js .L51932
	mov rcx, qword ptr [rip + realtime_send_function]
	test rcx, rcx
	je .L51939
	mov rdi, qword ptr [rip + realtime_send_context]
	lea rsi, [rip + realtime_send_buffer]
	mov edx, eax
	call rcx
	jmp .L51939
.L51a09:
	vmovdqa xmm0, xmmword ptr [rip + block_ab7ce0]
	movsxd rax, dword ptr [rsp + 184]
	mov r12, qword ptr [rsp + 208]
	vpinsrq xmm0, xmm0, rax, 1
	vpaddq xmm0, xmm0, xmmword ptr [rip + online_client_block_41b2420]
	vmovdqu xmmword ptr [rip + online_client_block_41b2420], xmm0
.L51a37:
	mov ecx, dword ptr [rip + realtime_player_count]
	movzx eax, byte ptr [rip + realtime_session_state]
	test ecx, ecx
	setne dl
	test al, al
	setne sil
	and sil, dl
	cmp sil, 1
	jne .L51a63
	cmp al, byte ptr [rip + realtime_local_slot]
	sete bl
	jmp .L51a65
.L51a63:
	xor ebx, ebx
.L51a65:
	cmp dword ptr [rip + online_client_int_3566180], 0
	mov r15d, dword ptr [rsp + 216]
	je .L51ab2
	movzx edx, byte ptr [rip + realtime_local_slot]
	test ecx, ecx
	sete cl
	test dl, dl
	sete sil
	or sil, cl
	cmp dl, al
	sete al
	or al, sil
	cmp al, 1
	jne .L51ab2
	lea rdi, [rip + menu_event_ring_header]
	mov esi, 14
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	vzeroupper
	call drain_shared_ring
.L51ab2:
	cmp dword ptr [rip + online_client_int_356617c], 0
	sete al
	or al, bl
	test al, 1
	jne .L51add
	lea rdi, [rip + menu_event_ring_header]
	mov esi, 13
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	vzeroupper
	call drain_shared_ring
.L51add:
	cmp byte ptr [rsp + 240], 0
	je .L5234c
	mov edi, 16
	mov esi, 6
	vzeroupper
	call read_menu_event_ring
	mov edi, 17
	mov esi, 12
	call read_menu_event_ring
	cmp dword ptr [rip + online_client_data_41b246c], 0
	je .L51b58
	lea rbx, [rsp + 784]
	mov edx, 816
	xor esi, esi
	mov rdi, rbx
	call qword ptr [rip + memset_ptr]
	movzx eax, byte ptr [rip + online_client_byte_41b2471]
	mov rdi, rbx
	mov byte ptr [rsp + 784], 18
	mov byte ptr [rsp + 793], al
	call queue_reliable_event
	xor ecx, ecx
	test eax, eax
	setne cl
	mov dword ptr [rip + online_client_data_41b246c], ecx
.L51b58:
	mov edi, 20
	mov esi, 8
	call read_menu_event_ring
	mov edi, 19
	mov esi, 3
	call read_menu_event_ring
	mov edi, 22
	mov esi, 2
	call read_menu_event_ring
	mov edi, 24
	mov esi, 4
	call read_menu_event_ring
	cmp dword ptr [rsp + 300], 0
	je .L522c8
	cmp byte ptr [rip + is_realtime_room_owner], 0
	je .L522c8
	mov rax, qword ptr [rip + realtime_box_range]
	test rax, rax
	je .L522c8
	add rax, 165888
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov r14d, dword ptr [rip + online_client_int_41a4390]
	je .L51bf5
	lea rsi, [rip + online_client_int_4416960]
	mov rdi, rax
	mov edx, 16
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	jne .L522c8
	jmp .L51c17
.L51bf5:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + online_client_int_4416960]
	mov rsi, rax
	mov ecx, 16
	call read_game_memory
	test eax, eax
	jne .L522c8
.L51c17:
	mov ebx, dword ptr [rip + online_client_int_4416960]
	cmp ebx, r14d
	mov ecx, ebx
	sete al
	or cl, al
	test cl, 1
	jne .L522c8
	movzx ecx, word ptr [rip + online_client_int_4416964]
	lea eax, [rcx - 961]
	cmp ax, 64576
	jb .L522c8
	mov eax, 165904
	add rax, qword ptr [rip + realtime_box_range]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L51c71
	mov edx, ecx
	lea rsi, [rip + online_client_data_4416970]
	mov rdi, rax
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L51c86
.L51c71:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + online_client_data_4416970]
	mov rsi, rax
	call read_game_memory
.L51c86:
	test eax, eax
	jne .L522c8
	mov eax, 165888
	add rax, qword ptr [rip + realtime_box_range]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L51cf0
	lea rsi, [rsp + 784]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L51d0b
.L51cbc:
	mov eax, dword ptr [rip + data_36c19b4]
	lea r11, [rip + clock_sample_table]
	lea ecx, [rax + 1]
	mov dword ptr [rip + data_36c19b4], ecx
	test eax, eax
	jne .L51459
	lea rdi, [rip + aRvWriteRefused]
	mov esi, 42496
	mov edx, 4
	jmp .L5144b
.L51cf0:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 784]
	mov rsi, rax
	mov ecx, 4
	call read_game_memory
.L51d0b:
	test eax, eax
	jne .L522c8
	cmp ebx, dword ptr [rsp + 784]
	jne .L522c8
	mov eax, dword ptr [rip + online_client_int_4416960]
	vxorpd xmm3, xmm3, xmm3
	mov dword ptr [rip + online_client_int_41a4390], eax
	movzx eax, byte ptr [rip + realtime_player_table]
	movzx ecx, byte ptr [rip + online_client_byte_417aa60]
	movzx edx, byte ptr [rip + online_client_byte_417aa88]
	movzx esi, byte ptr [rip + online_client_byte_417aab0]
	movzx edi, byte ptr [rip + online_client_byte_417aad8]
	movzx r8d, byte ptr [rip + online_client_byte_417ab00]
	movzx r9d, byte ptr [rip + online_client_byte_417ab28]
	movzx r10d, byte ptr [rip + online_client_byte_417ab50]
	vpbroadcastb xmm0, byte ptr [rip + realtime_session_state]
	vmovd xmm1, eax
	movzx eax, byte ptr [rip + online_client_byte_417ab78]
	vpinsrb xmm1, xmm1, ecx, 1
	movzx ecx, byte ptr [rip + online_client_byte_417aba0]
	vpinsrb xmm1, xmm1, edx, 2
	vmovd xmm2, eax
	movzx edx, byte ptr [rip + online_client_byte_417abc8]
	movzx eax, byte ptr [rip + online_client_byte_417acb8]
	vpinsrb xmm1, xmm1, esi, 3
	movzx esi, byte ptr [rip + online_client_byte_417abf0]
	vpinsrb xmm1, xmm1, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_417ac18]
	vpinsrb xmm1, xmm1, r8d, 5
	vpinsrb xmm2, xmm2, ecx, 1
	movzx r8d, byte ptr [rip + online_client_byte_417ac40]
	movzx ecx, byte ptr [rip + online_client_byte_417ace0]
	vpinsrb xmm1, xmm1, r9d, 6
	vpinsrb xmm2, xmm2, edx, 2
	movzx r9d, byte ptr [rip + online_client_byte_417ac68]
	movzx edx, byte ptr [rip + online_client_byte_417ad08]
	vpinsrb xmm2, xmm2, esi, 3
	vpinsrb xmm1, xmm1, r10d, 7
	movzx r10d, byte ptr [rip + online_client_byte_417ac90]
	movzx esi, byte ptr [rip + online_client_byte_417ad30]
	vpinsrb xmm2, xmm2, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_417ad58]
	vpinsrb xmm2, xmm2, r8d, 5
	movzx r8d, byte ptr [rip + online_client_byte_417ad80]
	vpinsrb xmm2, xmm2, r9d, 6
	movzx r9d, byte ptr [rip + online_client_byte_417ada8]
	vpinsrb xmm4, xmm2, r10d, 7
	vmovd xmm2, eax
	movzx r10d, byte ptr [rip + online_client_byte_417add0]
	movzx eax, byte ptr [rip + online_client_byte_417adf8]
	vpcmpeqb xmm7, xmm4, xmm3
	vpcmpeqb xmm4, xmm4, xmm0
	vpor xmm4, xmm7, xmm4
	vpinsrb xmm2, xmm2, ecx, 1
	movzx ecx, byte ptr [rip + online_client_byte_417ae20]
	vpinsrb xmm2, xmm2, edx, 2
	movzx edx, byte ptr [rip + online_client_byte_417ae48]
	vpinsrb xmm2, xmm2, esi, 3
	movzx esi, byte ptr [rip + online_client_byte_417ae70]
	vpinsrb xmm2, xmm2, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_417ae98]
	vpinsrb xmm2, xmm2, r8d, 5
	movzx r8d, byte ptr [rip + online_client_byte_417aec0]
	vpinsrb xmm2, xmm2, r9d, 6
	movzx r9d, byte ptr [rip + online_client_byte_417aee8]
	vpinsrb xmm5, xmm2, r10d, 7
	vmovd xmm2, eax
	movzx r10d, byte ptr [rip + online_client_byte_417af10]
	movzx eax, byte ptr [rip + online_client_byte_417af38]
	vpcmpeqb xmm8, xmm5, xmm3
	vpcmpeqb xmm5, xmm5, xmm0
	vpor xmm5, xmm8, xmm5
	vpinsrb xmm2, xmm2, ecx, 1
	movzx ecx, byte ptr [rip + online_client_byte_417af60]
	vpinsrb xmm2, xmm2, edx, 2
	movzx edx, byte ptr [rip + online_client_byte_417af88]
	vpinsrb xmm2, xmm2, esi, 3
	movzx esi, byte ptr [rip + online_client_byte_417afb0]
	vpinsrb xmm2, xmm2, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_417afd8]
	vpinsrb xmm2, xmm2, r8d, 5
	movzx r8d, byte ptr [rip + online_client_byte_417b000]
	vpinsrb xmm2, xmm2, r9d, 6
	movzx r9d, byte ptr [rip + online_client_byte_417b028]
	vpinsrb xmm6, xmm2, r10d, 7
	vpcmpeqb xmm2, xmm1, xmm3
	vpcmpeqb xmm1, xmm1, xmm0
	movzx r10d, byte ptr [rip + online_client_byte_417b050]
	vpcmpeqb xmm9, xmm6, xmm3
	vpcmpeqb xmm6, xmm6, xmm0
	vpor xmm1, xmm2, xmm1
	vpcmpeqd xmm2, xmm2, xmm2
	vpor xmm6, xmm9, xmm6
	vpxor xmm1, xmm1, xmm2
	vpxor xmm4, xmm4, xmm2
	vpxor xmm5, xmm5, xmm2
	vpxor xmm8, xmm6, xmm2
	vpmovzxbd ymm6, xmm1
	vpbroadcastd ymm1, dword ptr [rip + int_aedf08]
	vpmovzxbd ymm4, xmm4
	vpmovzxbd ymm5, xmm5
	vpand ymm7, ymm4, ymm1
	vpmovzxbd ymm4, xmm8
	vmovd xmm8, eax
	movzx eax, byte ptr [rip + online_client_byte_417b078]
	vpand ymm6, ymm6, ymm1
	vpand ymm5, ymm5, ymm1
	vpinsrb xmm8, xmm8, ecx, 1
	movzx ecx, byte ptr [rip + online_client_byte_417b0a0]
	vpinsrb xmm8, xmm8, edx, 2
	vmovd xmm9, eax
	movzx eax, byte ptr [rip + online_client_byte_417b1b8]
	movzx edx, byte ptr [rip + online_client_byte_417b0c8]
	vpand ymm4, ymm4, ymm1
	vpinsrb xmm8, xmm8, esi, 3
	movzx esi, byte ptr [rip + online_client_byte_417b0f0]
	vpinsrb xmm8, xmm8, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_417b118]
	vpinsrb xmm8, xmm8, r8d, 5
	vpinsrb xmm9, xmm9, ecx, 1
	movzx r8d, byte ptr [rip + online_client_byte_417b140]
	movzx ecx, byte ptr [rip + online_client_byte_417b1e0]
	vpinsrb xmm8, xmm8, r9d, 6
	vpinsrb xmm9, xmm9, edx, 2
	vmovd xmm10, eax
	movzx eax, byte ptr [rip + online_client_byte_417b2f8]
	movzx r9d, byte ptr [rip + online_client_byte_417b168]
	movzx edx, byte ptr [rip + online_client_byte_417b208]
	vpinsrb xmm9, xmm9, esi, 3
	vpinsrb xmm8, xmm8, r10d, 7
	movzx r10d, byte ptr [rip + online_client_byte_417b190]
	movzx esi, byte ptr [rip + online_client_byte_417b230]
	vpinsrb xmm9, xmm9, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_417b258]
	vpcmpeqb xmm12, xmm8, xmm3
	vpcmpeqb xmm8, xmm8, xmm0
	vpinsrb xmm9, xmm9, r8d, 5
	vpinsrb xmm10, xmm10, ecx, 1
	movzx r8d, byte ptr [rip + online_client_byte_417b280]
	movzx ecx, byte ptr [rip + online_client_byte_417b320]
	vpor xmm8, xmm12, xmm8
	vpinsrb xmm9, xmm9, r9d, 6
	vpinsrb xmm10, xmm10, edx, 2
	vmovd xmm11, eax
	movzx r9d, byte ptr [rip + online_client_byte_417b2a8]
	movzx edx, byte ptr [rip + online_client_byte_417b348]
	vpinsrb xmm10, xmm10, esi, 3
	vpinsrb xmm9, xmm9, r10d, 7
	movzx r10d, byte ptr [rip + online_client_byte_417b2d0]
	movzx esi, byte ptr [rip + online_client_byte_417b370]
	vpinsrb xmm10, xmm10, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_417b398]
	vpcmpeqb xmm13, xmm9, xmm3
	vpcmpeqb xmm9, xmm9, xmm0
	vpinsrb xmm10, xmm10, r8d, 5
	vpinsrb xmm11, xmm11, ecx, 1
	movzx r8d, byte ptr [rip + online_client_byte_417b3c0]
	vpor xmm9, xmm13, xmm9
	vpinsrb xmm10, xmm10, r9d, 6
	vpinsrb xmm11, xmm11, edx, 2
	movzx r9d, byte ptr [rip + online_client_byte_417b3e8]
	vpinsrb xmm10, xmm10, r10d, 7
	vpinsrb xmm11, xmm11, esi, 3
	movzx r10d, byte ptr [rip + online_client_byte_417b410]
	vpinsrb xmm11, xmm11, edi, 4
	vpcmpeqb xmm14, xmm10, xmm3
	vpcmpeqb xmm10, xmm10, xmm0
	vpinsrb xmm11, xmm11, r8d, 5
	vpor xmm10, xmm14, xmm10
	vpinsrb xmm11, xmm11, r9d, 6
	vpinsrb xmm11, xmm11, r10d, 7
	vpcmpeqb xmm3, xmm11, xmm3
	vpcmpeqb xmm0, xmm11, xmm0
	vpor xmm0, xmm3, xmm0
	vpxor xmm3, xmm8, xmm2
	vpxor xmm8, xmm9, xmm2
	vpxor xmm9, xmm10, xmm2
	vpxor xmm0, xmm0, xmm2
	vpmovzxbd ymm2, xmm3
	vpmovzxbd ymm3, xmm8
	vpmovzxbd ymm0, xmm0
	vpand ymm2, ymm2, ymm1
	vpand ymm3, ymm3, ymm1
	vpaddd ymm2, ymm6, ymm2
	vpaddd ymm3, ymm7, ymm3
	vpand ymm0, ymm0, ymm1
	vpaddd ymm2, ymm3, ymm2
	vpmovzxbd ymm3, xmm9
	vpaddd ymm0, ymm4, ymm0
	vpand ymm3, ymm3, ymm1
	vpaddd ymm3, ymm5, ymm3
	vpaddd ymm2, ymm3, ymm2
	vpaddd ymm0, ymm0, ymm2
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd eax, xmm0
	test eax, eax
	je .L522c8
	test byte ptr [rip + realtime_event_kind], 1
	je .L522c8
	mov eax, dword ptr [rip + online_client_int_4416964]
	xor ebx, ebx
	lea ecx, [rax - 961]
	cmp cx, 64576
	jb .L522b1
	cmp dword ptr [rip + realtime_leave_state], 1
	jne .L522b1
	mov rcx, qword ptr [rip + online_client_long_4416968]
	vpxor xmm0, xmm0, xmm0
	movzx edx, ax
	lea rdi, [rip + data_417560a]
	lea rsi, [rip + online_client_data_4416970]
	vmovdqu ymmword ptr [rip + keepalive_packet_buffer], ymm0
	mov byte ptr [rip + realtime_join_name], 0
	mov byte ptr [rip + data_4173c64], 12
	mov qword ptr [rip + data_4175600], rcx
	mov word ptr [rip + realtime_payload_length], dx
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	call build_keepalive_packet
	lea rdi, [rip + realtime_send_buffer]
	lea rdx, [rsp + 784]
	mov esi, 1172
	call build_realtime_packet
	test eax, eax
	js .L522a8
	mov rcx, qword ptr [rip + realtime_send_function]
	mov ebx, 1
	test rcx, rcx
	je .L522b1
	mov rdi, qword ptr [rip + realtime_send_context]
	lea rsi, [rip + realtime_send_buffer]
	mov edx, eax
	call rcx
	jmp .L522b1
.L52260:
	inc dword ptr [rip + online_client_int_3566144]
	jmp .L50cb0
.L5226b:
	mov rcx, qword ptr [rip + session_member_list_address]
	sub rcx, qword ptr [rip + menu_arena_start_address]
	jae .L5228d
	mov r12, qword ptr [rsp + 224]
	mov edi, 4294967283
	jmp .L4ea5d
.L5228d:
	mov r12, qword ptr [rsp + 224]
	mov edi, 4294967283
	cmp rcx, rax
	ja .L4ea5d
	jmp .L4ea67
.L522a8:
	inc qword ptr [rip + realtime_change_count]
	xor ebx, ebx
.L522b1:
	add qword ptr [rip + online_client_block_41a4818], rbx
	mov r12, qword ptr [rsp + 208]
	mov r15d, dword ptr [rsp + 216]
.L522c8:
	cmp dword ptr [rip + is_position_display_enabled], 0
	je .L5234c
	cmp byte ptr [rip + online_client_byte_41a4291], 0
	je .L5234c
	mov rax, qword ptr [rip + online_client_data_41a3e68]
	cmp rax, -1
	je .L522f6
	mov rcx, r12
	sub rcx, rax
	cmp rcx, 5000000
	jb .L5234c
.L522f6:
	lea rbx, [rsp + 784]
	mov edx, 816
	xor esi, esi
	mov rdi, rbx
	vzeroupper
	call qword ptr [rip + memset_ptr]
	vmovd xmm0, dword ptr [rip + online_client_int_41a42a0]
	mov rax, qword ptr [rip + online_client_long_41a4298]
	mov rdi, rbx
	mov byte ptr [rsp + 784], 15
	mov qword ptr [rsp + 792], rax
	vmovd dword ptr [rsp + 800], xmm0
	call queue_reliable_event
	test eax, eax
	jne .L5234c
	mov qword ptr [rip + online_client_data_41a3e68], r12
.L5234c:
	cmp dword ptr [rip + is_position_display_enabled], 0
	setne al
	cmp byte ptr [rip + online_client_byte_41a428c], 0
	setne cl
	and cl, al
	movzx esi, cl
	mov dword ptr [rip + online_client_int_41a438c], esi
	movzx ecx, byte ptr [rip + has_own_position]
	test cl, cl
	setne dl
	test sil, sil
	jne .L524a7
	movzx esi, word ptr [rip + online_client_int_41a42a8]
	and al, dl
	and esi, 16
	shr esi, 4
	and sil, al
	jne .L524a7
	movsxd rcx, dword ptr [rsp + 192]
	movsxd rax, r15d
	add qword ptr [rip + realtime_byte_totals], rax
	add qword ptr [rip + online_client_long_41a4860], rcx
.L523b1:
	mov byte ptr [rip + online_page_notice_kind], 0
.L523b8:
	cmp dword ptr [rsp + 300], 0
	mov rbx, qword ptr [rsp + 224]
	mov r14, qword ptr [rsp + 208]
	je .L52464
	vzeroupper
	call flush_events_to_menu
	cmp byte ptr [rip + online_page_notice_kind], 0
	jne .L523f0
	cmp dword ptr [rip + online_client_int_41b4ce8], 0
	je .L52423
.L523f0:
	lea rsi, [rip + online_client_data_36c19a4]
	lea rdx, [rip + online_client_data_41b37d8]
	mov edi, 4096
	mov ecx, 5392
	call write_menu_versioned_block
	test eax, eax
	jne .L52423
	xor eax, eax
	cmp byte ptr [rip + online_page_notice_kind], 0
	setne al
	mov dword ptr [rip + online_client_int_41b4ce8], eax
.L52423:
	cmp dword ptr [rip + has_realtime_markers], 0
	je .L52457
	lea rsi, [rip + online_client_data_36c19a8]
	lea rdx, [rip + online_client_data_41a3838]
	mov edi, 9728
	mov ecx, 1552
	call write_menu_versioned_block
	test eax, eax
	jne .L52457
	mov dword ptr [rip + has_realtime_markers], 0
.L52457:
	call publish_realtime_players
	mov rdi, r14
	call publish_realtime_room_info
.L52464:
	mov rax, r14
	sub rax, qword ptr [rip + online_client_long_41b4cf0]
	cmp rax, 5000000
	jb .L5286d
	mov qword ptr [rip + online_client_long_41b4cf0], r14
	mov eax, dword ptr [rip + data_411fd34]
	dec eax
	cmp eax, 2
	ja .L52589
	mov eax, eax
	lea rcx, [rip + online_client_data_b07254]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp .L52590
.L524a7:
	movzx edx, byte ptr [rsp + 240]
	test cl, cl
	setne al
	and dl, al
	mov byte ptr [rsp + 240], dl
	cmp dl, 1
	jne .L52ae2
	cmp r15d, 16
	mov eax, 16
	cmovl eax, r15d
	mov dword ptr [rsp + 184], eax
	test r15d, r15d
	jle .L52574
	mov r13d, dword ptr [rsp + 184]
	lea r15, [rsp + 800]
	lea r14, [rip + online_client_data_4408b74]
	xor r12d, r12d
	lea rbx, [rsp + 784]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L52510:
	mov edx, 816
	mov rdi, rbx
	xor esi, esi
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov rax, qword ptr [r14 - 20]
	vmovdqu xmm0, xmmword ptr [r14 - 36]
	mov byte ptr [rsp + 784], 6
	mov ecx, dword ptr [r14 - 4]
	mov rdi, rbx
	mov qword ptr [r15 + 16], rax
	mov rax, qword ptr [r14 - 12]
	vmovdqu xmmword ptr [r15], xmm0
	mov qword ptr [r15 + 24], rax
	mov eax, dword ptr [r14]
	mov dword ptr [r15 + 32], ecx
	mov dword ptr [rsp + 836], eax
	call queue_reliable_event
	test eax, eax
	jne .L52acf
	inc r12
	add r14, 40
	cmp r13, r12
	jne .L52510
.L52574:
	mov r15d, dword ptr [rsp + 216]
	sub r15d, dword ptr [rsp + 184]
	jmp .L52ada
.L52589:
	lea rax, [rip + aClosed]
.L52590:
	movzx ecx, byte ptr [rip + realtime_session_state]
	mov qword ptr [rsp + 240], rax
	lea rax, [rip + text_a775e1]
	lea rdx, [rip + aAs]
	mov r8d, dword ptr [rip + online_client_int_41a438c]
	mov rdi, qword ptr [rip + realtime_event_totals]
	mov rsi, qword ptr [rip + data_41a4838]
	test ecx, ecx
	mov dword ptr [rsp + 216], r8d
	mov qword ptr [rsp + 184], rdi
	mov qword ptr [rsp + 208], rsi
	cmove rdx, rax
	cmp dword ptr [rip + is_realtime_room_active], 0
	je .L52614
	vmovsd xmm0, qword ptr [rip + realtime_traffic_totals]
	.byte 0xc5,0xf8,0x14,0x05,0x57,0x3d,0xa6,0x00
	vsubpd xmm0, xmm0, xmmword ptr [rip + block_ab58e0]
	vshufpd xmm1, xmm0, xmm0, 1
	vaddsd xmm0, xmm1, xmm0
	vdivsd xmm0, xmm0, qword ptr [rip + long_aeeea8]
	jmp .L5261c
.L52614:
	vmovsd xmm0, qword ptr [rip + long_aee438]
.L5261c:
	vmovupd ymm1, ymmword ptr [rip + realtime_byte_totals]
	vmovupd xmm2, xmmword ptr [rip + online_client_block_41a4818]
	mov r12d, dword ptr [rip + realtime_event_ring_positions]
	mov r13d, dword ptr [rip + menu_event_read_position]
	sub r12d, dword ptr [rip + data_3565fe8]
	sub r13d, dword ptr [rip + online_client_data_3566140]
	mov rax, qword ptr [rip + long_41a4828]
	mov r10, qword ptr [rip + online_client_long_41a4860]
	movzx r11d, byte ptr [rip + realtime_local_slot]
	mov rbx, qword ptr [rip + online_client_data_41b2428]
	mov r14, qword ptr [rip + online_client_block_41b2420]
	mov r15, qword ptr [rip + long_41b2430]
	mov esi, dword ptr [rip + realtime_dropped_event_count]
	mov r9d, dword ptr [rip + online_client_int_3566144]
	mov r8d, dword ptr [rip + online_client_data_36c19ac]
	movzx edi, byte ptr [rip + online_page_notice_kind]
	mov qword ptr [rsp + 144], rax
	vmovupd xmmword ptr [rsp + 128], xmm2
	mov dword ptr [rsp + 120], r8d
	mov dword ptr [rsp + 112], r9d
	mov dword ptr [rsp + 104], esi
	mov dword ptr [rsp + 96], r13d
	mov dword ptr [rsp + 88], r12d
	mov qword ptr [rsp + 80], r15
	mov qword ptr [rsp + 72], r14
	mov qword ptr [rsp + 64], rbx
	mov dword ptr [rsp + 56], r11d
	mov qword ptr [rsp + 48], r10
	vmovupd ymmword ptr [rsp + 16], ymm1
	mov dword ptr [rsp + 8], edi
	lea rdi, [rip + aRvSSUInWorldDS]
	mov rax, qword ptr [rsp + 208]
	mov r8d, dword ptr [rsp + 216]
	mov rsi, qword ptr [rsp + 240]
	mov r9, qword ptr [rsp + 184]
	mov qword ptr [rsp], rax
	mov al, 1
	vzeroupper
	call log_printf
	mov rax, qword ptr [rip + realtime_box_range]
	mov rbx, qword ptr [rsp + 224]
	test rax, rax
	je .L5286d
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L52749
	lea rsi, [rsp + 784]
	mov rdi, rax
	mov edx, 256
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L52764
.L52749:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rsp + 784]
	mov rsi, rax
	mov ecx, 256
	call read_game_memory
.L52764:
	mov esi, dword ptr [rsp + 800]
	test eax, eax
	sete al
	test esi, esi
	setne cl
	and cl, al
	cmp cl, 1
	jne .L5286d
	vmovdqu xmm0, xmmword ptr [rsp + 800]
	vpxor xmm0, xmm0, xmmword ptr [rip + realtime_timing_stats]
	vptest xmm0, xmm0
	je .L5286d
	vmovups ymm0, ymmword ptr [rsp + 1008]
	lea rax, [rip + aHeld]
	lea rdi, [rip + aNotHeld]
	mov r9d, 300
	vmovups ymmword ptr [rip + online_client_block_41b4dd8], ymm0
	vmovups ymm0, ymmword ptr [rsp + 976]
	vmovups ymmword ptr [rip + online_client_block_41b4db8], ymm0
	vmovups ymm0, ymmword ptr [rsp + 944]
	vmovups ymmword ptr [rip + online_client_block_41b4d98], ymm0
	vmovups ymm0, ymmword ptr [rsp + 912]
	vmovups ymmword ptr [rip + online_client_block_41b4d78], ymm0
	vmovdqu ymm0, ymmword ptr [rsp + 784]
	vmovupd ymm1, ymmword ptr [rsp + 816]
	vmovupd ymm2, ymmword ptr [rsp + 848]
	vmovupd ymm3, ymmword ptr [rsp + 880]
	vmovupd ymmword ptr [rip + online_client_block_41b4d58], ymm3
	vmovupd ymmword ptr [rip + online_client_block_41b4d38], ymm2
	vmovupd ymmword ptr [rip + online_client_block_41b4d18], ymm1
	vmovdqu ymmword ptr [rip + online_client_data_41b4cf8], ymm0
	mov edx, dword ptr [rsp + 804]
	mov ecx, dword ptr [rsp + 808]
	mov r8d, dword ptr [rsp + 812]
	cmp edx, 301
	cmovb rdi, rax
	xor eax, eax
	mov qword ptr [rsp], rdi
	lea rdi, [rip + aRvBudgetUTicks]
	vzeroupper
	call log_printf
.L5286d:
	cmp dword ptr [rip + is_realtime_room_active], 0
	mov ecx, dword ptr [rip + data_411fd34]
	movzx eax, byte ptr [rip + online_page_notice_kind]
	mov word ptr [rip + online_client_data_36c132c], cx
	mov word ptr [rip + online_client_data_36c132e], ax
	je .L528b0
	mov rdx, qword ptr [rip + realtime_traffic_totals]
	movabs rax, 2361183241434822607
	shr rdx, 3
	mulx rax, rax, rax
	shr eax, 4
	jmp .L528b4
.L528b0:
	mov ax, 65535
.L528b4:
	mov word ptr [rip + online_client_data_36c1330], ax
	mov rax, qword ptr [rip + realtime_stats]
	mov rsi, qword ptr [rip + realtime_packets_base_count]
	mov edx, dword ptr [rip + clock_sample_table]
	add rsi, rax
	test edx, edx
	setne dil
	test rsi, rsi
	setne r8b
	and r8b, dil
	cmp r8b, 1
	jne .L52902
	imul rax, rax, 1000
	mov rdx, rax
	or rdx, rsi
	shr rdx, 32
	je .L52911
	xor edx, edx
	div rsi
	jmp .L52915
.L52902:
	mov word ptr [rip + online_client_data_36c1332], 0
	test edx, edx
	jne .L5291c
	jmp .L52966
.L52911:
	xor edx, edx
	div esi
.L52915:
	mov word ptr [rip + online_client_data_36c1332], ax
.L5291c:
	lea rax, [rbx + 16]
	cmp rax, qword ptr [rip + online_status_publish_at]
	jae .L52930
	mov qword ptr [rip + online_status_publish_at], rax
.L52930:
	cmp ecx, 3
	jne .L52966
	movzx eax, byte ptr [rip + data_411fd39]
	mov esi, 11
	dec al
	cmp al, 3
	ja .L52954
	movzx eax, al
	lea rcx, [rip + online_client_data_ab65c0]
	mov esi, dword ptr [rcx + 4*rax]
.L52954:
	lea rdi, [rip + aRefusedByTheWo]
	mov rdx, rbx
	vzeroupper
	call leave_online_session
.L52966:
	cmp rbx, qword ptr [rip + online_slow_task_at]
	jb .L52a3a
	add rbx, 500
	inc dword ptr [rip + online_client_data_36c1308]
	mov qword ptr [rip + online_slow_task_at], rbx
	mov rcx, qword ptr [rip + online_box_address]
	lea rax, [rcx + 8]
	lea rdx, [rcx + 12]
	lea rsi, [rcx + 384]
	cmp rdx, rsi
	ja .L529da
	cmp rdx, rax
	jb .L529da
	dec rcx
	cmp rcx, rax
	jae .L529da
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L52a0d
	lea rsi, [rip + online_client_data_36c1308]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	vzeroupper
	call copy_game_memory_direct
	test eax, eax
	jne .L52a3a
	jmp .L52a2e
.L529da:
	mov ecx, dword ptr [rip + online_box_write_count]
	lea edx, [rcx + 1]
	mov dword ptr [rip + online_box_write_count], edx
	test ecx, ecx
	jne .L52a3a
	mov rdx, rax
	lea rdi, [rip + aVi2getherWrite]
	mov esi, 3
	mov ecx, 4
	xor eax, eax
	vzeroupper
	call log_printf
	jmp .L52a3a
.L52a0d:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + online_client_data_36c1308]
	mov rsi, rax
	mov ecx, 4
	vzeroupper
	call write_game_memory
	test eax, eax
	jne .L52a3a
.L52a2e:
	mov eax, dword ptr [rip + online_client_data_36c1308]
	mov dword ptr [rip + online_client_data_36c1750], eax
.L52a3a:
	mov rax, qword ptr [rip + online_slow_task_at]
	cmp rax, qword ptr [rip + online_status_publish_at]
	jae .L52a51
	mov qword ptr [rip + online_status_publish_at], rax
.L52a51:
	vzeroupper
	call build_online_status_block
	call publish_online_status
	lea rsi, [rsp + 784]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rsp + 784], 1000
	mov esi, 250
	mulx rcx, rcx, qword ptr [rsp + 792]
	shr rcx, 18
	add rcx, rax
	mov rax, qword ptr [rip + online_status_publish_at]
	mov rdx, rax
	sub rdx, rcx
	cmp rdx, 250
	cmovb rsi, rdx
	cmp rax, rcx
	mov eax, 1
	cmova eax, esi
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L52acf:
	mov r15d, dword ptr [rsp + 216]
	sub r15d, r12d
.L52ada:
	mov r12, qword ptr [rsp + 208]
.L52ae2:
	movsxd rax, r15d
	lea r9, [rip + clock_sample_table]
	add qword ptr [rip + realtime_byte_totals], rax
	movzx ecx, byte ptr [rip + realtime_session_state]
	test cl, cl
	setne al
	and al, byte ptr [rsp + 240]
	cmp al, 1
	jne .L52bce
	mov eax, dword ptr [rsp + 192]
	test eax, eax
	jle .L52bd7
	mov eax, eax
	xor r15d, r15d
	mov r13d, 1
	lea rsi, [rip + online_client_data_440b350]
	mov qword ptr [rsp + 184], rax
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L52b40:
	movzx ebx, byte ptr [rsi + 4*r13 - 4]
	test bl, bl
	je .L52bba
	cmp cl, bl
	je .L52bba
	movzx r14d, word ptr [rsi + 4*r13 - 2]
	test r14w, r14w
	je .L52bba
	mov edx, 816
	lea rdi, [rsp + 784]
	xor esi, esi
	mov r12d, ecx
	vzeroupper
	call qword ptr [rip + memset_ptr]
	lea rdi, [rsp + 784]
	mov byte ptr [rsp + 784], 7
	mov byte ptr [rsp + 793], bl
	mov word ptr [rsp + 794], r14w
	call queue_reliable_event
	test eax, eax
	jne .L52bdc
	mov rax, qword ptr [rsp + 184]
	inc r15d
	lea r9, [rip + clock_sample_table]
	mov ecx, r12d
	lea rsi, [rip + online_client_data_440b350]
.L52bba:
	cmp r13, rax
	jae .L52be3
	inc r13
	cmp r15d, 16
	jl .L52b40
	jmp .L52be3
.L52bce:
	mov ecx, dword ptr [rsp + 192]
	jmp .L52bfe
.L52bd7:
	xor r15d, r15d
	jmp .L52be3
.L52bdc:
	lea r9, [rip + clock_sample_table]
.L52be3:
	movsxd rax, r15d
	mov ecx, dword ptr [rsp + 192]
	mov r12, qword ptr [rsp + 208]
	add qword ptr [rip + online_client_data_41a4848], rax
	sub ecx, eax
.L52bfe:
	movsxd rax, ecx
	add qword ptr [rip + online_client_long_41a4860], rax
	cmp byte ptr [rsp + 240], 0
	je .L5302c
	cmp dword ptr [rip + online_client_int_41a3e78], 0
	movzx eax, byte ptr [rip + online_client_byte_41a3e7c]
	setne cl
	test al, al
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L52d1d
	movzx r14d, al
	cmp dword ptr [rip + online_client_int_41a4284], r14d
	jne .L52c8e
	lea edx, [8*r14]
	lea rdi, [rip + online_client_data_41a3e80]
	lea rsi, [rip + online_client_data_41a4084]
	vzeroupper
	call qword ptr [rip + memcmp_ptr]
	lea r9, [rip + clock_sample_table]
	test eax, eax
	jne .L52c8e
	mov rax, qword ptr [rip + online_client_long_41a3e70]
	cmp rax, -1
	je .L52c8e
	mov rcx, r12
	sub rcx, rax
	cmp rcx, 10000000
	jb .L52d1d
.L52c8e:
	lea rbx, [rsp + 784]
	mov edx, 816
	xor esi, esi
	mov rdi, rbx
	vzeroupper
	call qword ptr [rip + memset_ptr]
	cmp r14b, 64
	mov edx, 64
	mov byte ptr [rsp + 784], 10
	lea rdi, [rsp + 796]
	lea rsi, [rip + online_client_data_41a3e80]
	cmovb edx, r14d
	mov byte ptr [rsp + 793], dl
	shl edx, 3
	call qword ptr [rip + memcpy_ptr]
	mov rdi, rbx
	call queue_reliable_event
	test eax, eax
	jne .L52d16
	lea rdi, [rip + online_client_data_41a4080]
	lea rsi, [rip + online_client_byte_41a3e7c]
	mov edx, 516
	mov qword ptr [rip + online_client_long_41a3e70], r12
	call qword ptr [rip + memcpy_ptr]
	movzx eax, byte ptr [rip + online_client_byte_41a3e7c]
	mov dword ptr [rip + online_client_int_41a4284], eax
.L52d16:
	lea r9, [rip + clock_sample_table]
.L52d1d:
	mov rax, qword ptr [rip + block_41a3e60]
	cmp rax, -1
	je .L52d4e
	mov rcx, r12
	mov edx, 50000
	sub rcx, rax
	test byte ptr [rip + realtime_event_kind], 1
	mov eax, 250000
	cmove rdx, rax
	cmp rcx, rdx
	jb .L5302c
.L52d4e:
	mov qword ptr [rip + block_41a3e60], r12
	inc qword ptr [rip + realtime_event_totals]
	cmp dword ptr [rip + realtime_leave_state], 1
	jne .L5302c
	mov eax, dword ptr [rip + online_client_int_41a42c0]
	vmovss xmm0, dword ptr [rip + online_client_int_41a42ec]
	cmp byte ptr [rip + online_client_byte_411fd41], 0
	movzx ecx, byte ptr [rip + online_client_byte_41a42af]
	mov dword ptr [rsp + 304], eax
	mov eax, dword ptr [rip + online_client_int_41a42b4]
	mov byte ptr [rsp + 320], cl
	mov dword ptr [rsp + 184], eax
	movzx eax, word ptr [rip + online_client_short_41a42b2]
	vmovss dword ptr [rsp + 240], xmm0
	vmovss xmm0, dword ptr [rip + online_client_int_41a42c4]
	mov word ptr [rsp + 216], ax
	setne al
	cmp byte ptr [rip + online_client_byte_41a4338], 0
	vmovss dword ptr [rsp + 192], xmm0
	setne r15b
	xor ebx, ebx
	test cl, cl
	setne cl
	and r15b, al
	xor r14d, r14d
	mov eax, 0
	and r15b, cl
	mov byte ptr [rsp + 264], cl
	je .L52dfc
	movzx eax, word ptr [rip + online_client_short_41a433a]
.L52dfc:
	movzx edx, byte ptr [rip + online_client_byte_41a42b1]
	mov r13d, 4294960894
	movzx ecx, byte ptr [rip + online_client_byte_41a42b0]
	and r13d, dword ptr [rip + online_client_int_41a42a8]
	movzx r12d, byte ptr [rip + online_client_data_41a42aa]
	lea rdi, [rip + keepalive_packet_buffer]
	xor esi, esi
	mov dword ptr [rsp + 272], eax
	mov byte ptr [rsp + 512], dl
	mov edx, 13464
	mov byte ptr [rsp + 384], cl
	vzeroupper
	call qword ptr [rip + memset_ptr]
	cmp byte ptr [rsp + 320], 0
	movzx eax, byte ptr [rsp + 264]
	mov ecx, dword ptr [rsp + 304]
	mov bl, al
	setne byte ptr [rip + online_client_data_4175607]
	cmp byte ptr [rsp + 384], 0
	setne byte ptr [rip + realtime_payload_length]
	cmp byte ptr [rsp + 512], 0
	setne byte ptr [rip + online_client_data_4175609]
	or ebx, r13d
	cmp r12b, 7
	mov byte ptr [rip + data_4173c64], 5
	cmovb r14d, r12d
	mov r12, qword ptr [rsp + 208]
	mov qword ptr [rip + realtime_join_name], r12
	mov word ptr [rip + data_4175600], bx
	mov byte ptr [rip + online_client_data_4175602], r14b
	mov eax, dword ptr [rip + online_client_data_41a42ab]
	mov dword ptr [rip + online_client_data_4175603], eax
	mov rax, qword ptr [rip + online_client_long_41a42b8]
	mov qword ptr [rip + realtime_key_material], rax
	mov dword ptr [rip + int_4175614], ecx
	vmovups xmm0, xmmword ptr [rip + own_position_xy]
	vmovups xmmword ptr [rip + online_client_block_4175618], xmm0
	vmovss xmm0, dword ptr [rsp + 192]
	mov rax, qword ptr [rip + own_position_z]
	mov qword ptr [rip + online_client_long_4175628], rax
	vmovss dword ptr [rip + online_client_int_4175630], xmm0
	mov rax, qword ptr [rip + online_client_long_41a42e0]
	mov qword ptr [rip + realtime_packet_field], rax
	mov eax, dword ptr [rip + online_client_int_41a42e8]
	mov dword ptr [rip + online_client_int_417563c], eax
	mov rax, qword ptr [rip + online_client_long_41a4300]
	mov qword ptr [rip + online_client_long_4175650], rax
	vmovups xmm0, xmmword ptr [rip + online_client_block_41a42f0]
	vmovups xmmword ptr [rip + online_client_block_4175640], xmm0
	vmovups xmm0, xmmword ptr [rip + online_client_block_41a4308]
	vmovups xmmword ptr [rip + online_client_block_4175658], xmm0
	vmovss xmm0, dword ptr [rsp + 240]
	mov rax, qword ptr [rip + online_client_long_41a4318]
	mov qword ptr [rip + online_client_long_4175668], rax
	mov eax, dword ptr [rip + online_client_int_41a4320]
	mov dword ptr [rip + online_client_int_4175670], eax
	mov rax, qword ptr [rip + online_client_long_41a4324]
	mov qword ptr [rip + online_client_long_4175674], rax
	mov eax, dword ptr [rip + online_client_int_41a432c]
	mov dword ptr [rip + online_client_int_417567c], eax
	movzx eax, word ptr [rsp + 216]
	vmovss dword ptr [rip + online_client_int_4175680], xmm0
	mov word ptr [rip + online_client_short_4175684], ax
	mov eax, dword ptr [rsp + 184]
	mov dword ptr [rip + online_client_int_4175686], eax
	mov eax, dword ptr [rsp + 272]
	mov byte ptr [rip + online_client_byte_417568a], r15b
	mov word ptr [rip + online_client_short_417568c], ax
	vmovq xmm0, qword ptr [rip + online_client_long_41a4330]
	vmovq qword ptr [rip + online_client_long_4175690], xmm0
	call build_keepalive_packet
	lea rdi, [rip + realtime_send_buffer]
	lea rdx, [rsp + 784]
	mov esi, 1172
	call build_realtime_packet
	test eax, eax
	js .L5301e
	mov rcx, qword ptr [rip + realtime_send_function]
	lea r9, [rip + clock_sample_table]
	test rcx, rcx
	je .L5302c
	mov rdi, qword ptr [rip + realtime_send_context]
	lea rsi, [rip + realtime_send_buffer]
	mov edx, eax
	call rcx
	jmp .L53025
.L5301e:
	inc qword ptr [rip + realtime_change_count]
.L53025:
	lea r9, [rip + clock_sample_table]
.L5302c:
	cmp dword ptr [rip + is_realtime_room_active], 0
	je .L523b1
	cmp dword ptr [rip + data_411fd34], 2
	jne .L523b1
	movzx ecx, byte ptr [rip + clock_sample_count]
	test ecx, ecx
	je .L53098
	movzx edx, byte ptr [rip + clock_sample_index]
	mov esi, edx
	shl esi, 4
	mov rax, qword ptr [rsi + r9 + 343728]
	cmp ecx, 1
	jne .L53e05
.L5306e:
	lea rcx, [r12 + rax]
	movabs rdx, -9223372036854775808
	sar rcx, 63
	xor rdx, rcx
	add rax, r12
	cmovo rax, rdx
	mov rcx, rax
	sar rcx, 63
	andn r14, rcx, rax
	jmp .L5309b
.L53098:
	xor r14d, r14d
.L5309b:
	lea rdi, [rip + online_client_data_41b37d8]
	mov edx, 5392
	xor esi, esi
	vzeroupper
	call qword ptr [rip + memset_ptr]
	xor r9d, r9d
	lea rdi, [rip + clock_sample_table]
	mov qword ptr [rip + online_client_long_41b37e0], r14
	mov qword ptr [rsp + 264], r14
	jmp .L53167
.L530d0:
	xor eax, eax
.L530d2:
	movzx esi, byte ptr [rsp + 240]
	mov edx, dword ptr [rsp + 184]
	lea rcx, [rcx + rdi + 604856]
	vxorpd xmm5, xmm5, xmm5
	mov word ptr [rcx + 2], ax
	vmovupd xmmword ptr [rcx + 152], xmm5
	mov word ptr [rcx + 8], bx
	vmovq qword ptr [rcx + 10], xmm8
	mov byte ptr [rcx + 18], r13b
	mov byte ptr [rcx + 19], sil
	mov dword ptr [rcx + 20], edx
	vmovq qword ptr [rcx + 24], xmm12
	mov dword ptr [rcx + 32], r12d
	vmovss dword ptr [rcx + 36], xmm7
	vmovups xmmword ptr [rcx + 40], xmm0
	vmovsd qword ptr [rcx + 56], xmm2
	vmovlps qword ptr [rcx + 64], xmm1
	vmovss dword ptr [rcx + 72], xmm3
	vmovss dword ptr [rcx + 76], xmm15
	vmovupd xmmword ptr [rcx + 80], xmm13
	vmovsd qword ptr [rcx + 96], xmm14
	vmovups ymmword ptr [rcx + 104], ymm11
	vmovupd xmmword ptr [rcx + 136], xmm4
	mov byte ptr [rcx + 152], r11b
	mov word ptr [rcx + 154], r8w
.L5315a:
	inc r9
	cmp r9, 32
	je .L523b8
.L53167:
	imul rax, r9, 5152
	movzx r15d, byte ptr [rax + rdi + 374536]
	test r15b, r15b
	je .L5315a
	lea r10, [rax + rdi + 374536]
	mov rax, r14
	mov edx, 0
	sub rax, qword ptr [r10 + 8]
	mov ecx, dword ptr [r10 + 24]
	cmovae rdx, rax
	cmp ecx, 2
	jl .L531c0
	lea rax, [r10 + 32]
	mov qword ptr [rsp + 240], rax
	mov rax, qword ptr [r10 + 40]
	cmp rax, rdx
	jbe .L531ca
	mov qword ptr [rsp + 216], rcx
	jmp .L532b3
	nop
.L531c0:
	test ecx, ecx
	jne .L53467
	jmp .L5315a
.L531ca:
	imul r13, rcx, 152
	lea rax, [r10 + 288]
	mov byte ptr [rsp + 272], r15b
	mov qword ptr [rsp + 192], r9
	lea rsi, [r10 + 40]
	mov qword ptr [rsp + 304], r10
	lea rbx, [8*rcx - 8]
	mov qword ptr [rsp + 184], rax
	lea rax, [r10 + 440]
	mov qword ptr [rsp + 216], rax
	add r13, -152
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L53220:
	mov rdi, qword ptr [rsp + 240]
	mov r12, rdx
	mov rdx, rbx
	mov r15, rsi
	mov r14, rcx
	vzeroupper
	call qword ptr [rip + memmove_ptr]
	mov rdi, qword ptr [rsp + 184]
	mov rsi, qword ptr [rsp + 216]
	mov rdx, r13
	call qword ptr [rip + memmove_ptr]
	cmp r14, 2
	jle .L5342f
	mov rax, qword ptr [r15]
	mov rcx, r14
	mov rsi, r15
	add r13, -152
	add rbx, -8
	mov rdx, r12
	dec rcx
	cmp rax, r12
	jbe .L53220
	mov r10, qword ptr [rsp + 304]
	mov r14, qword ptr [rsp + 264]
	mov r9, qword ptr [rsp + 192]
	movzx r15d, byte ptr [rsp + 272]
	lea rdi, [rip + clock_sample_table]
	mov qword ptr [rsp + 216], rcx
	mov dword ptr [r10 + 24], ecx
.L532b3:
	mov rcx, qword ptr [rsp + 240]
	mov rcx, qword ptr [rcx]
	sub rdx, rcx
	jb .L53479
	sub rax, rcx
	vmovq xmm8, qword ptr [r10 + 290]
	vmovq xmm12, qword ptr [r10 + 300]
	vmovupd xmm13, xmmword ptr [r10 + 352]
	vmovsd xmm14, qword ptr [r10 + 368]
	vmovups ymm11, ymmword ptr [r10 + 376]
	vmovss xmm15, dword ptr [r10 + 416]
	vmovsd xmm5, qword ptr [r10 + 432]
	vmovss xmm1, dword ptr [r10 + 436]
	vmovss xmm7, dword ptr [r10 + 336]
	movzx r8d, word ptr [r10 + 428]
	movzx ebx, word ptr [r10 + 288]
	movzx r13d, byte ptr [r10 + 420]
	movzx r11d, byte ptr [r10 + 426]
	mov r12d, dword ptr [r10 + 308]
	vmovq xmm0, rax
	.byte 0xc5,0xf9,0x62,0x05,0x01,0x30,0xa6,0x00
	movzx eax, byte ptr [r10 + 421]
	vsubpd xmm3, xmm0, xmmword ptr [rip + block_ab58e0]
	vmovsd xmm0, qword ptr [r10 + 408]
	mov dword ptr [rsp + 236], ebx
	mov byte ptr [rsp + 182], r13b
	mov byte ptr [rsp + 183], r11b
	mov byte ptr [rsp + 240], al
	mov eax, dword ptr [r10 + 422]
	mov word ptr [rsp + 206], r8w
	vmovaps ymmword ptr [rsp + 512], ymm11
	vmovdqa xmmword ptr [rsp + 464], xmm12
	vmovapd xmmword ptr [rsp + 448], xmm13
	vmovapd xmmword ptr [rsp + 432], xmm14
	vmovaps xmmword ptr [rsp + 416], xmm15
	vmovdqa xmmword ptr [rsp + 272], xmm8
	vmovapd xmmword ptr [rsp + 368], xmm5
	mov dword ptr [rsp + 184], eax
	vmovaps xmmword ptr [rsp + 384], xmm0
	test bl, 16
	jne .L53689
	vmovaps xmmword ptr [rsp + 352], xmm1
	vmovups xmm0, xmmword ptr [r10 + 312]
	vmovsd xmm1, qword ptr [r10 + 328]
	vmovapd xmmword ptr [rsp + 320], xmm3
	mov r14, rdx
	mov rbx, r9
	vmovaps xmmword ptr [rsp + 608], xmm0
	vmovsd qword ptr [rsp + 408], xmm1
	jmp .L53707
.L5342f:
	mov r10, qword ptr [rsp + 304]
	mov r14, qword ptr [rsp + 264]
	mov r9, qword ptr [rsp + 192]
	movzx r15d, byte ptr [rsp + 272]
	mov ecx, 1
	lea rdi, [rip + clock_sample_table]
	mov rdx, r12
	mov dword ptr [r10 + 24], 1
.L53467:
	sub rdx, qword ptr [r10 + 32]
	mov qword ptr [rsp + 216], rcx
	jae .L53531
.L53479:
	movzx eax, byte ptr [r10 + 421]
	vpermpd ymm4, ymmword ptr [r10 + 408], 236
	vmovq xmm8, qword ptr [r10 + 290]
	vmovq xmm12, qword ptr [r10 + 300]
	vmovups xmm0, xmmword ptr [r10 + 312]
	vmovsd xmm2, qword ptr [r10 + 328]
	vmovss xmm7, dword ptr [r10 + 336]
	vmovsd xmm1, qword ptr [r10 + 340]
	vmovss xmm3, dword ptr [r10 + 348]
	vmovupd xmm13, xmmword ptr [r10 + 352]
	vmovsd xmm14, qword ptr [r10 + 368]
	vmovups ymm11, ymmword ptr [r10 + 376]
	vmovss xmm15, dword ptr [r10 + 416]
	movzx ebx, word ptr [r10 + 288]
	movzx r8d, word ptr [r10 + 428]
	mov r12d, dword ptr [r10 + 308]
	movzx r13d, byte ptr [r10 + 420]
	movzx r11d, byte ptr [r10 + 426]
	mov byte ptr [rsp + 240], al
	mov eax, dword ptr [r10 + 422]
	mov dword ptr [rsp + 184], eax
	mov al, 1
	jmp .L53da0
.L53531:
	vmovsd xmm5, qword ptr [r10 + 290]
	vmovss xmm0, dword ptr [r10 + 336]
	vmovsd xmm1, qword ptr [r10 + 340]
	mov r8, rdx
	movzx edx, byte ptr [r10 + 421]
	vmovss xmm3, dword ptr [r10 + 348]
	vpermpd ymm4, ymmword ptr [r10 + 408], 236
	vmovq xmm12, qword ptr [r10 + 300]
	vmovupd xmm8, xmmword ptr [r10 + 312]
	vmovsd xmm7, qword ptr [r10 + 328]
	vmovupd xmm13, xmmword ptr [r10 + 352]
	vmovsd xmm14, qword ptr [r10 + 368]
	vmovups ymm11, ymmword ptr [r10 + 376]
	vmovss xmm6, dword ptr [r10 + 392]
	vmovss xmm15, dword ptr [r10 + 416]
	movzx ebx, word ptr [r10 + 288]
	mov rax, qword ptr [r10 + 16]
	movzx ecx, byte ptr [r10 + 295]
	mov r12d, dword ptr [r10 + 308]
	movzx r13d, byte ptr [r10 + 420]
	movzx r11d, byte ptr [r10 + 426]
	mov byte ptr [rsp + 240], dl
	mov edx, dword ptr [r10 + 422]
	vmovapd xmmword ptr [rsp + 272], xmm5
	vandpd xmm5, xmm5, xmmword ptr [rip + online_client_block_ab8da0]
	vmovss dword ptr [rsp + 192], xmm0
	vcvtps2pd xmm0, xmm1
	mov dword ptr [rsp + 184], edx
	mov rdx, r8
	movzx r8d, word ptr [r10 + 428]
	vcvtss2sd xmm2, xmm3, xmm3
	cmp rdx, rax
	jbe .L5363a
	vxorps xmm9, xmm9, xmm9
	vcvtsi2sd xmm9, xmm9, rax
	vdivsd xmm9, xmm9, qword ptr [rip + online_client_long_aeedf0]
	mov al, 4
	jmp .L5364e
.L5363a:
	vxorps xmm9, xmm9, xmm9
	vcvtsi2sd xmm9, xmm9, rdx
	vdivsd xmm9, xmm9, qword ptr [rip + online_client_long_aeedf0]
	mov al, 3
.L5364e:
	vmovddup xmm10, xmm9
	vfmadd213sd xmm2, xmm9, xmm7
	vfmadd213pd xmm0, xmm10, xmm8
	test cl, cl
	je .L536cb
	vextractf128 xmm5, ymm11, 1
	vblendps xmm6, xmm6, xmm5, 2
	vshufpd xmm5, xmm5, xmm5, 1
	vcvtps2pd xmm6, xmm6
	vcvtss2sd xmm5, xmm5, xmm5
	vfmadd231pd xmm13, xmm6, xmm10
	vfmadd231sd xmm14, xmm5, xmm9
	jmp .L53d7e
.L53689:
	vmovsd xmm2, qword ptr [r10 + 328]
	vmovups xmm0, xmmword ptr [r10 + 312]
	test byte ptr [r10 + 440], 16
	jne .L536dd
	vmovapd xmm4, xmmword ptr [rsp + 384]
	vmovss xmm3, dword ptr [r10 + 348]
	vmovsd xmm1, qword ptr [r10 + 340]
	mov al, 2
	vunpcklpd xmm4, xmm4, xmm5
	jmp .L53da0
.L536cb:
	vmovss xmm7, dword ptr [rsp + 192]
	vmovapd xmm8, xmm5
	jmp .L53da0
.L536dd:
	mov r14, rdx
	mov rbx, r9
	vmovapd xmmword ptr [rsp + 320], xmm3
	vmovaps xmmword ptr [rsp + 352], xmm1
	vmovsd qword ptr [rsp + 408], xmm2
	vmovaps xmmword ptr [rsp + 608], xmm0
.L53707:
	vmovups xmm0, xmmword ptr [r10 + 464]
	vmovss xmm1, dword ptr [rip + int_aeda20]
	mov qword ptr [rsp + 304], r10
	vmovss dword ptr [rsp + 192], xmm7
	vmovaps xmmword ptr [rsp + 640], xmm0
	vmovsd xmm0, qword ptr [r10 + 480]
	vmovsd qword ptr [rsp + 568], xmm0
	vmovss xmm0, dword ptr [r10 + 488]
	vsubss xmm0, xmm0, xmm7
	vzeroupper
	call qword ptr [rip + fmodf_ptr]
	vucomiss xmm0, dword ptr [rip + int_aee0fc]
	jbe .L5376e
	vaddss xmm0, xmm0, dword ptr [rip + int_aee04c]
	jmp .L53784
.L5376e:
	vmovss xmm1, dword ptr [rip + online_client_int_aedf64]
	vucomiss xmm1, xmm0
	jbe .L53784
	vaddss xmm0, xmm0, dword ptr [rip + int_aeda20]
.L53784:
	vmovapd xmm4, xmmword ptr [rsp + 320]
	vcvtsi2sd xmm1, xmm10, r14
	vmovss xmm3, dword ptr [rsp + 192]
	vshufpd xmm2, xmm4, xmm4, 1
	vaddsd xmm2, xmm2, xmm4
	vdivsd xmm1, xmm1, xmm2
	vmovapd xmmword ptr [rsp + 624], xmm1
	vcvtsd2ss xmm1, xmm1, xmm1
	vmovaps xmmword ptr [rsp + 320], xmm1
	vfmadd213ss xmm0, xmm1, xmm3
	vmovss xmm1, dword ptr [rip + int_aeda20]
	call qword ptr [rip + fmodf_ptr]
	vucomiss xmm0, dword ptr [rip + int_aee0fc]
	vmovaps xmm7, xmm0
	jbe .L53874
	vaddss xmm7, xmm7, dword ptr [rip + int_aee04c]
	vmovdqa xmm12, xmmword ptr [rsp + 464]
	vmovapd xmm13, xmmword ptr [rsp + 448]
	vmovapd xmm14, xmmword ptr [rsp + 432]
	vmovaps xmm15, xmmword ptr [rsp + 416]
	vmovaps ymm11, ymmword ptr [rsp + 512]
	vmovdqa xmm8, xmmword ptr [rsp + 272]
	vmovaps xmm4, xmmword ptr [rsp + 320]
	vmovaps xmm10, xmmword ptr [rsp + 368]
	movzx r8d, word ptr [rsp + 206]
	mov r9, rbx
	mov r14, qword ptr [rsp + 264]
	mov r10, qword ptr [rsp + 304]
	movzx r11d, byte ptr [rsp + 183]
	mov ebx, dword ptr [rsp + 236]
	movzx r13d, byte ptr [rsp + 182]
	lea rdi, [rip + clock_sample_table]
	jmp .L5390e
.L53874:
	vmovss xmm0, dword ptr [rip + online_client_int_aedf64]
	vmovdqa xmm12, xmmword ptr [rsp + 464]
	vmovapd xmm13, xmmword ptr [rsp + 448]
	vmovapd xmm14, xmmword ptr [rsp + 432]
	vmovaps xmm15, xmmword ptr [rsp + 416]
	vmovaps ymm11, ymmword ptr [rsp + 512]
	vmovdqa xmm8, xmmword ptr [rsp + 272]
	vmovaps xmm10, xmmword ptr [rsp + 368]
	mov r14, qword ptr [rsp + 264]
	mov r10, qword ptr [rsp + 304]
	movzx r11d, byte ptr [rsp + 183]
	lea rdi, [rip + clock_sample_table]
	mov r9, rbx
	vucomiss xmm0, xmm7
	jb .L538ec
	vaddss xmm7, xmm7, dword ptr [rip + int_aeda20]
.L538ec:
	vmovaps xmm4, xmmword ptr [rsp + 320]
	movzx r8d, word ptr [rsp + 206]
	mov ebx, dword ptr [rsp + 236]
	movzx r13d, byte ptr [rsp + 182]
.L5390e:
	vmovss xmm0, dword ptr [r10 + 348]
	vmovss xmm1, dword ptr [r10 + 500]
	vmovsd xmm6, qword ptr [r10 + 340]
	vmovsd xmm5, qword ptr [r10 + 492]
	vpextrb eax, xmm8, 7
	vmovss dword ptr [rsp + 348], xmm0
	vmovss dword ptr [rsp + 344], xmm1
	test eax, eax
	je .L539b2
	cmp byte ptr [r10 + 449], 0
	je .L539b2
	vmovss xmm0, dword ptr [r10 + 584]
	vmovss xmm1, dword ptr [rip + int_aeda20]
	vmovaps xmmword ptr [rsp + 576], xmm5
	vmovaps xmmword ptr [rsp + 592], xmm6
	vmovss dword ptr [rsp + 192], xmm7
	mov rbx, r9
	vsubss xmm0, xmm0, xmm10
	vzeroupper
	call qword ptr [rip + fmodf_ptr]
	vucomiss xmm0, dword ptr [rip + int_aee0fc]
	jbe .L539c0
	vaddss xmm0, xmm0, dword ptr [rip + int_aee04c]
	vmovaps xmm1, xmmword ptr [rsp + 320]
	jmp .L539df
.L539b2:
	vmovaps xmm9, xmmword ptr [rsp + 352]
	jmp .L53b82
.L539c0:
	vmovss xmm1, dword ptr [rip + online_client_int_aedf64]
	vucomiss xmm1, xmm0
	vmovaps xmm1, xmmword ptr [rsp + 320]
	jbe .L539df
	vaddss xmm0, xmm0, dword ptr [rip + int_aeda20]
.L539df:
	vmovaps xmm2, xmmword ptr [rsp + 368]
	vfmadd213ss xmm0, xmm1, xmm2
	vmovss xmm1, dword ptr [rip + int_aeda20]
	call qword ptr [rip + fmodf_ptr]
	vucomiss xmm0, dword ptr [rip + int_aee0fc]
	vmovaps xmm10, xmm0
	jbe .L53ab9
	vaddss xmm10, xmm10, dword ptr [rip + int_aee04c]
	vmovdqa xmm12, xmmword ptr [rsp + 464]
	vmovapd xmm13, xmmword ptr [rsp + 448]
	vmovapd xmm14, xmmword ptr [rsp + 432]
	vmovaps xmm15, xmmword ptr [rsp + 416]
	vmovaps ymm11, ymmword ptr [rsp + 512]
	vmovss xmm7, dword ptr [rsp + 192]
	vmovdqa xmm8, xmmword ptr [rsp + 272]
	vmovaps xmm4, xmmword ptr [rsp + 320]
	vmovaps xmm9, xmmword ptr [rsp + 352]
	vmovaps xmm6, xmmword ptr [rsp + 592]
	vmovaps xmm5, xmmword ptr [rsp + 576]
	movzx r8d, word ptr [rsp + 206]
	mov r9, rbx
	mov r14, qword ptr [rsp + 264]
	mov r10, qword ptr [rsp + 304]
	movzx r11d, byte ptr [rsp + 183]
	mov ebx, dword ptr [rsp + 236]
	movzx r13d, byte ptr [rsp + 182]
	lea rdi, [rip + clock_sample_table]
	jmp .L53b6f
.L53ab9:
	vmovss xmm0, dword ptr [rip + online_client_int_aedf64]
	vmovdqa xmm12, xmmword ptr [rsp + 464]
	vmovapd xmm13, xmmword ptr [rsp + 448]
	vmovapd xmm14, xmmword ptr [rsp + 432]
	vmovaps xmm15, xmmword ptr [rsp + 416]
	vmovaps ymm11, ymmword ptr [rsp + 512]
	vmovss xmm7, dword ptr [rsp + 192]
	vmovdqa xmm8, xmmword ptr [rsp + 272]
	vmovaps xmm9, xmmword ptr [rsp + 352]
	vmovaps xmm6, xmmword ptr [rsp + 592]
	vmovaps xmm5, xmmword ptr [rsp + 576]
	mov r14, qword ptr [rsp + 264]
	mov r10, qword ptr [rsp + 304]
	movzx r11d, byte ptr [rsp + 183]
	lea rdi, [rip + clock_sample_table]
	mov r9, rbx
	vucomiss xmm0, xmm10
	jb .L53b4d
	vaddss xmm10, xmm10, dword ptr [rip + int_aeda20]
.L53b4d:
	vmovaps xmm4, xmmword ptr [rsp + 320]
	movzx r8d, word ptr [rsp + 206]
	mov ebx, dword ptr [rsp + 236]
	movzx r13d, byte ptr [rsp + 182]
.L53b6f:
	vmovss xmm0, dword ptr [r10 + 588]
	vsubss xmm0, xmm0, xmm9
	vfmadd231ss xmm9, xmm4, xmm0
.L53b82:
	vmovapd xmm2, xmmword ptr [rsp + 608]
	vmovapd xmm0, xmmword ptr [rsp + 640]
	vmovapd xmm1, xmmword ptr [rsp + 624]
	vpextrb ecx, xmm8, 5
	mov al, 2
	vsubpd xmm0, xmm0, xmm2
	vmovddup xmm3, xmm1
	vmovapd xmmword ptr [rsp + 304], xmm3
	vfmadd213pd xmm0, xmm3, xmm2
	vmovsd xmm3, qword ptr [rsp + 408]
	vmovsd xmm2, qword ptr [rsp + 568]
	vsubsd xmm2, xmm2, xmm3
	vfmadd213sd xmm2, xmm1, xmm3
	vsubps xmm1, xmm5, xmm6
	vbroadcastss xmm5, xmm4
	vmovss xmm3, dword ptr [rsp + 344]
	vfmadd213ps xmm1, xmm5, xmm6
	vmovss xmm6, dword ptr [rsp + 348]
	vsubss xmm3, xmm3, xmm6
	vfmadd213ss xmm3, xmm4, xmm6
	vmovddup xmm4, xmm10
	vinsertps xmm4, xmm4, xmm9, 48
	vblendps xmm4, xmm4, xmmword ptr [rsp + 384], 3
	test ecx, ecx
	je .L53d92
	cmp byte ptr [r10 + 447], 0
	je .L53da0
	vmovss dword ptr [rsp + 192], xmm7
	vmovups xmm7, xmmword ptr [r10 + 528]
	vxorps xmm10, xmm10, xmm10
	vmovshdup xmm9, xmm11
	vmovaps xmm8, xmm7
	vfmadd213ss xmm8, xmm11, xmm10
	vfmadd132ss xmm9, xmm8, dword ptr [r10 + 532]
	vshufpd xmm8, xmm11, xmm11, 1
	vfmadd132ss xmm8, xmm9, dword ptr [r10 + 536]
	vshufps xmm9, xmm11, xmm11, 255
	vbroadcastss xmm11, dword ptr [rip + int_aedad8]
	vfmadd132ss xmm9, xmm8, dword ptr [r10 + 540]
	vcmpltss xmm8, xmm9, xmm10
	vbroadcastss xmm9, dword ptr [rip + int_aedc74]
	vblendvps xmm8, xmm11, xmm9, xmm8
	vmovaps ymm11, ymmword ptr [rsp + 512]
	vbroadcastss xmm8, xmm8
	vfmsub213ps xmm8, xmm7, xmm11
	vfmadd213ps xmm8, xmm5, xmm11
	vmovaps xmm7, xmm8
	vmovshdup xmm9, xmm8
	vfmadd213ss xmm7, xmm8, xmm10
	vfmadd213ss xmm9, xmm9, xmm7
	vshufpd xmm7, xmm8, xmm8, 1
	vfmadd213ss xmm7, xmm7, xmm9
	vshufps xmm9, xmm8, xmm8, 255
	vfmadd213ss xmm9, xmm9, xmm7
	vmovss xmm7, dword ptr [rip + online_client_int_aee130]
	vsqrtss xmm9, xmm9, xmm9
	vucomiss xmm7, xmm9
	vmovaps xmm7, xmm11
	ja .L53cf7
	vbroadcastss xmm7, xmm9
	vdivps xmm7, xmm8, xmm7
.L53cf7:
	vmovsd xmm6, qword ptr [r10 + 520]
	vmovupd xmm8, xmmword ptr [r10 + 504]
	vmovaps xmm9, xmmword ptr [rsp + 384]
	vsubsd xmm6, xmm6, xmm14
	vfmadd231sd xmm14, xmm6, qword ptr [rsp + 624]
	vmovups xmm6, xmmword ptr [r10 + 544]
	vsubpd xmm8, xmm8, xmm13
	vfmadd231pd xmm13, xmm8, xmmword ptr [rsp + 304]
	vextractf128 xmm8, ymm11, 1
	vsubps xmm6, xmm6, xmm8
	vfmadd213ps xmm6, xmm5, xmm8
	vmovsd xmm8, qword ptr [r10 + 560]
	vinsertf128 ymm11, ymm7, xmm6, 1
	vsubps xmm8, xmm8, xmm9
	vfmadd213ps xmm8, xmm5, xmm9
	vmovss xmm5, dword ptr [r10 + 568]
	vmovsd xmm4, xmm4, xmm8
	vsubss xmm5, xmm5, xmm15
	vfmadd231ss xmm15, xmm5, dword ptr [rsp + 320]
.L53d7e:
	vmovss xmm7, dword ptr [rsp + 192]
	vmovdqa xmm8, xmmword ptr [rsp + 272]
	jmp .L53da0
.L53d92:
	vpand xmm8, xmm8, xmmword ptr [rip + online_client_block_ab8da0]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L53da0:
	lea edx, [r9 + 1]
	imul rcx, r9, 168
	mov byte ptr [rip + online_page_notice_kind], dl
	movsxd rdx, dword ptr [rsp + 216]
	mov rsi, qword ptr [r10 + 8*rdx + 24]
	mov rdx, r14
	mov byte ptr [rcx + rdi + 604856], r15b
	mov byte ptr [rcx + rdi + 604857], al
	mov dword ptr [rcx + rdi + 604860], 0
	sub rdx, rsi
	jbe .L530d0
	mov ax, 65535
	cmp rdx, 65535999
	ja .L530d2
	imul rax, rdx, 274877907
	shr rax, 38
	jmp .L530d2
.L53e05:
	lea rsi, [rsi + r9 + 343720]
	dec ecx
	inc edx
	mov rsi, qword ptr [rsi]
	jmp .L53e2a
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L53e20:
	inc edx
	dec ecx
	je .L5306e
.L53e2a:
	mov edi, edx
	and edi, 7
	shl edi, 4
	mov r8, qword ptr [rdi + r9 + 343720]
	cmp r8, rsi
	jae .L53e20
	lea rax, [rdi + r9 + 343720]
	mov rsi, r8
	mov rax, qword ptr [rax + 8]
	jmp .L53e20
	.size online_client_tick, . - online_client_tick
.endif

// Sets the status message of the online menu and logs it.
.ifndef FROM_C_set_online_status_text
	.section .text.set_online_status_text,"ax",@progbits
	.globl set_online_status_text
	.type set_online_status_text,@function
set_online_status_text:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	lea rdi, [rip + online_status_text]
	lea rdx, [rip + aS]
	mov esi, 96
	xor eax, eax
	mov rcx, rbx
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rip + aVi2getherS]
	mov rsi, rbx
	xor eax, eax
	mov byte ptr [rip + online_status_revision], 0
	call log_printf
	movzx eax, byte ptr [rip + online_menu_revision]
	mov ecx, 1
	inc al
	movzx eax, al
	cmovne ecx, eax
	mov byte ptr [rip + online_menu_revision], cl
	mov byte ptr [rip + online_status_revision], cl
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
	.size set_online_status_text, . - set_online_status_text
.endif

// Asks the menu to open the on screen keyboard for an online text.
.ifndef FROM_C_open_online_keyboard
	.section .text.open_online_keyboard,"ax",@progbits
	.globl open_online_keyboard
	.type open_online_keyboard,@function
open_online_keyboard:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 176
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov rbx, rdx
	mov r12, rsi
	mov r14d, edi
	movabs r15, 627065225288
	mov dword ptr [rbp - 44], 1
	mov dword ptr [rbp - 40], 0
	mov byte ptr [rbp - 34], 1
	mov byte ptr [rbp - 33], 1
	je .L54061
	lea rsi, [rbp - 44]
	mov rdi, r15
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	jne .L54347
	jmp .L54080
.L54061:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 44]
	mov rsi, r15
	mov ecx, 4
	call read_game_memory
	test eax, eax
	jne .L54347
.L54080:
	mov eax, 209147900
	add rax, qword ptr [rip + game_image_base]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L540b2
	lea rsi, [rbp - 40]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	jne .L54347
	jmp .L540d1
.L540b2:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 40]
	mov rsi, rax
	mov ecx, 4
	call read_game_memory
	test eax, eax
	jne .L54347
.L540d1:
	mov eax, 209147904
	add rax, qword ptr [rip + game_image_base]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L54103
	lea rsi, [rbp - 34]
	mov rdi, rax
	mov edx, 1
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	jne .L54347
	jmp .L54122
.L54103:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 34]
	mov rsi, rax
	mov ecx, 1
	call read_game_memory
	test eax, eax
	jne .L54347
.L54122:
	mov eax, 239493064
	add rax, qword ptr [rip + game_image_base]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L54154
	lea rsi, [rbp - 33]
	mov rdi, rax
	mov edx, 1
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	jne .L54347
	jmp .L54173
.L54154:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 33]
	mov rsi, rax
	mov ecx, 1
	call read_game_memory
	test eax, eax
	jne .L54347
.L54173:
	mov eax, dword ptr [rbp - 44]
	test eax, eax
	je .L54195
	mov ecx, dword ptr [rip + online_keyboard_target]
	test ecx, ecx
	je .L54327
	cmp rbx, qword ptr [rip + online_keyboard_timeout_at]
	jbe .L54327
.L54195:
	test eax, eax
	jne .L5430f
	cmp dword ptr [rbp - 40], 0
	je .L5430f
	cmp byte ptr [rbp - 34], 0
	jne .L5430f
	cmp byte ptr [rbp - 33], 0
	jne .L5430f
	vxorps xmm0, xmm0, xmm0
	cmp r14d, 5
	mov eax, 100
	mov ecx, 159
	lea rsi, [r15 + 24]
	lea rdi, [rbp - 144]
	lea rdx, [r15 + 72]
	vmovups ymmword ptr [rbp - 208], ymm0
	mov qword ptr [rbp - 208], rsi
	mov rsi, r12
	vmovups ymmword ptr [rbp - 176], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 144], ymm0
	cmove ecx, eax
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 188], 4294967295
	mov qword ptr [rbp - 184], rdx
	vmovaps xmmword ptr [rbp - 176], xmm0
	mov dword ptr [rbp - 160], ecx
	mov qword ptr [rbp - 156], -1
	mov dword ptr [rbp - 148], 2
	vzeroupper
	call utf8_to_utf16
	mov eax, 120937760
	add rax, qword ptr [rip + game_image_base]
	lea rdi, [r15 + 8]
	lea rsi, [rbp - 208]
	mov edx, 128
	mov dword ptr [rbp - 52], 2147483648
	mov dword ptr [rbp - 48], 1
	mov qword ptr [rbp - 72], 0
	mov qword ptr [rbp - 64], rax
	call write_menu_memory
	test eax, eax
	jne .L54347
	lea rdi, [r15 + 4]
	lea rsi, [rbp - 52]
	mov edx, 4
	call write_menu_memory
	test eax, eax
	jne .L54347
	lea rdi, [r15 + 176]
	lea rsi, [rbp - 72]
	mov edx, 8
	call write_menu_memory
	test eax, eax
	jne .L54347
	lea rdi, [r15 - 8]
	lea rsi, [rbp - 64]
	mov edx, 8
	call write_menu_memory
	test eax, eax
	jne .L54347
	lea rsi, [rbp - 48]
	mov rdi, r15
	mov edx, 4
	call write_menu_memory
	test eax, eax
	jne .L54347
	mov dword ptr [rip + online_keyboard_purpose], r14d
	mov dword ptr [rip + online_keyboard_state], 1
	mov qword ptr [rip + online_client_long_35e7040], rbx
	mov dword ptr [rip + online_keyboard_target], 0
	jmp .L54347
.L5430f:
	lea rdi, [rip + online_client_block_a87dac]
	mov dword ptr [rip + online_keyboard_target], 0
	call set_online_status_text
	jmp .L54347
.L54327:
	test ecx, ecx
	jne .L54339
	add rbx, 1000
	mov qword ptr [rip + online_keyboard_timeout_at], rbx
.L54339:
	mov dword ptr [rip + online_keyboard_target], r14d
	mov qword ptr [rip + online_keyboard_context], r12
.L54347:
	add rsp, 176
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
	.size open_online_keyboard, . - open_online_keyboard
.endif

// Sends a leave message and clears the session state.
.ifndef FROM_C_leave_online_session
	.section .text.leave_online_session,"ax",@progbits
	.globl leave_online_session
	.type leave_online_session,@function
leave_online_session:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov eax, dword ptr [rip + online_session_status]
	test eax, eax
	je .L5477a
	cmp eax, 3
	je .L5477a
	mov r15d, esi
	mov r14, rdx
	mov rbx, rdi
	call leave_realtime_session
	lea rdi, [rip + aVi2getherLeftS]
	mov rsi, rbx
	xor eax, eax
	call log_printf
	mov rbx, qword ptr [rip + memset_ptr]
	lea rdi, [rip + session_member_slots]
	mov edx, 2048
	xor esi, esi
	call rbx
	lea rdi, [rip + session_member_table]
	mov edx, 2064
	xor esi, esi
	mov dword ptr [rip + session_member_count], 0
	call rbx
	mov qword ptr [rip + data_36c16ec], 0
	mov qword ptr [rip + own_session_member_id], 0
	mov dword ptr [rip + roster_entry_count], 0
	mov dword ptr [rip + session_player_counts], 0
	mov word ptr [rip + session_voice_state], 0
	cmp qword ptr [rip + rejoin_deadline_at], 0
	jne .L5456e
	mov byte ptr [rip + session_descriptor], 0
	mov byte ptr [rip + data_36c16c5], 0
	mov byte ptr [rip + data_36c16c6], 0
	mov byte ptr [rip + data_36c16c7], 0
	mov byte ptr [rip + data_36c16c8], 0
	mov byte ptr [rip + data_36c16c9], 0
	mov byte ptr [rip + data_36c16ca], 0
	mov byte ptr [rip + data_36c16cb], 0
	mov byte ptr [rip + data_36c16cc], 0
	mov byte ptr [rip + data_36c16cd], 0
	mov byte ptr [rip + data_36c16ce], 0
	mov byte ptr [rip + data_36c16cf], 0
	mov byte ptr [rip + data_36c16d0], 0
	mov byte ptr [rip + data_36c16d1], 0
	mov byte ptr [rip + data_36c16d2], 0
	mov byte ptr [rip + data_36c16d3], 0
.L5456e:
	test r15d, r15d
	je .L54581
	mov byte ptr [rip + data_36c1316], r15b
	mov byte ptr [rip + data_36c1336], 4
.L54581:
	mov byte ptr [rip + online_client_short_36c1678], 0
	mov byte ptr [rip + online_client_data_36c1679], 0
	mov byte ptr [rip + online_client_short_36c167a], 0
	mov byte ptr [rip + online_client_data_36c167b], 0
	mov byte ptr [rip + online_client_byte_36c167c], 0
	mov byte ptr [rip + online_client_byte_36c167d], 0
	mov byte ptr [rip + online_client_byte_36c167e], 0
	mov byte ptr [rip + online_client_byte_36c167f], 0
	mov byte ptr [rip + online_client_byte_36c1680], 0
	mov byte ptr [rip + online_client_byte_36c1681], 0
	mov byte ptr [rip + online_client_byte_36c1682], 0
	mov byte ptr [rip + online_client_byte_36c1683], 0
	mov byte ptr [rip + online_client_byte_36c1684], 0
	mov byte ptr [rip + online_client_byte_36c1685], 0
	mov byte ptr [rip + online_client_byte_36c1686], 0
	mov byte ptr [rip + online_client_byte_36c1687], 0
	mov byte ptr [rip + online_client_byte_36c1688], 0
	mov byte ptr [rip + online_client_byte_36c1689], 0
	mov byte ptr [rip + online_client_byte_36c168a], 0
	mov byte ptr [rip + online_client_byte_36c168b], 0
	mov byte ptr [rip + online_client_byte_36c168c], 0
	mov byte ptr [rip + online_client_byte_36c168d], 0
	mov byte ptr [rip + online_client_byte_36c168e], 0
	mov byte ptr [rip + online_client_byte_36c168f], 0
	mov byte ptr [rip + online_client_byte_36c1690], 0
	mov byte ptr [rip + online_client_byte_36c1691], 0
	mov byte ptr [rip + online_client_byte_36c1692], 0
	mov byte ptr [rip + online_client_byte_36c1693], 0
	mov byte ptr [rip + online_client_byte_36c1694], 0
	mov byte ptr [rip + online_client_byte_36c1695], 0
	mov byte ptr [rip + online_client_byte_36c1696], 0
	mov byte ptr [rip + online_client_byte_36c1697], 0
	mov byte ptr [rip + online_client_byte_36c1698], 0
	mov byte ptr [rip + online_client_byte_36c1699], 0
	mov byte ptr [rip + online_client_byte_36c169a], 0
	mov byte ptr [rip + online_client_byte_36c169b], 0
	mov byte ptr [rip + online_client_byte_36c169c], 0
	mov byte ptr [rip + online_client_byte_36c169d], 0
	mov byte ptr [rip + online_client_byte_36c169e], 0
	mov byte ptr [rip + online_client_byte_36c169f], 0
	mov byte ptr [rip + online_client_byte_36c16a0], 0
	mov byte ptr [rip + online_client_byte_36c16a1], 0
	mov byte ptr [rip + online_client_byte_36c16a2], 0
	mov byte ptr [rip + online_client_byte_36c16a3], 0
	mov byte ptr [rip + online_client_byte_36c16a4], 0
	mov byte ptr [rip + online_client_byte_36c16a5], 0
	mov byte ptr [rip + online_client_byte_36c16a6], 0
	mov byte ptr [rip + online_client_byte_36c16a7], 0
	mov byte ptr [rip + online_client_byte_36c16a8], 0
	mov byte ptr [rip + online_client_byte_36c16a9], 0
	mov byte ptr [rip + online_client_byte_36c16aa], 0
	mov byte ptr [rip + online_client_byte_36c16ab], 0
	mov dword ptr [rip + session_request_state], 0
	cmp dword ptr [rip + is_online_connected], 2
	jne .L54770
	movzx eax, word ptr [rip + online_client_data_36c161e]
	movabs rcx, 8589934596
	add r14, 500
	lea rsi, [rip + online_client_short_36c1678]
	mov edi, 23
	mov edx, 4
	inc eax
	mov word ptr [rip + online_client_data_36c161e], ax
	mov dword ptr [rip + online_session_status], 3
	mov byte ptr [rip + session_state_code], 23
	mov qword ptr [rip + session_request_state], rcx
	mov qword ptr [rip + session_retry_at], r14
	mov word ptr [rip + online_client_short_36c1678], ax
	mov word ptr [rip + online_client_short_36c167a], 0
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp send_encrypted_packet
.L54770:
	mov dword ptr [rip + online_session_status], 0
.L5477a:
	add rsp, 8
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
	.size leave_online_session, . - leave_online_session
.endif

// Fills the status block the menu shows from the session state.
.ifndef FROM_C_build_online_status_block
	.section .text.build_online_status_block,"ax",@progbits
	.globl build_online_status_block
	.type build_online_status_block,@function
build_online_status_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, dword ptr [rip + online_session_status]
	cmp ebx, 1
	mov esi, ebx
	sete r14b
	cmp dword ptr [rip + data_36c16ec], 0
	setne al
	xor ecx, ecx
	cmp ebx, 3
	sete dl
	or esi, 2
	cmp esi, 3
	jne .L54a6d
	mov cl, dl
	lea ecx, [rcx + 4*rcx + 3]
.L547ce:
	cmp cl, 3
	mov byte ptr [rip + online_client_data_36c1314], cl
	sete cl
	add cl, cl
.L547dc:
	mov byte ptr [rip + online_client_data_36c1315], cl
	and byte ptr [rip + data_36c1306], -7
	movsxd r15, dword ptr [rip + session_member_count]
	test r15, r15
	jle .L54882
	movzx ecx, word ptr [rip + own_roster_id]
	movzx edx, word ptr [rip + data_36c1706]
	movzx esi, word ptr [rip + online_ping_ms]
	mov rdi, r15
	xor r8d, r8d
	lea r9, [rip + session_member_slots]
	shl rdi, 5
	jmp .L54839
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L54830:
	add r8, 32
	cmp rdi, r8
	je .L54882
.L54839:
	movzx r10d, word ptr [r8 + r9]
	cmp r10w, cx
	sete r11b
	cmp r10w, dx
	sete r12b
	add r12b, r12b
	or r12b, r11b
	mov byte ptr [r8 + r9 + 4], r12b
	cmp r10w, cx
	jne .L54830
	vmovups xmm0, xmmword ptr [rip + data_36c1338]
	mov r10, qword ptr [rip + online_client_data_36c1348]
	mov word ptr [r8 + r9 + 2], si
	mov qword ptr [r8 + r9 + 24], r10
	vmovups xmmword ptr [r8 + r9 + 8], xmm0
	jmp .L54830
.L54882:
	and r14b, al
	cmp r15d, 8
	mov edx, 8
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + online_client_data_36c1350]
	lea rsi, [rip + session_member_slots]
	cmovl edx, r15d
	vmovups ymmword ptr [rip + online_client_data_36c1430], ymm0
	vmovups ymmword ptr [rip + online_client_data_36c1410], ymm0
	vmovups ymmword ptr [rip + online_client_data_36c13f0], ymm0
	vmovups ymmword ptr [rip + online_client_data_36c13d0], ymm0
	vmovups ymmword ptr [rip + online_client_data_36c13b0], ymm0
	vmovups ymmword ptr [rip + online_client_data_36c1390], ymm0
	vmovups ymmword ptr [rip + online_client_data_36c1370], ymm0
	vmovups ymmword ptr [rip + online_client_data_36c1350], ymm0
	shl rdx, 5
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	cmp ebx, 2
	jne .L54904
	movzx esi, byte ptr [rip + data_36c170f]
	mov cl, 1
	mov edx, r15d
	jmp .L5491f
.L54904:
	mov edx, dword ptr [rip + online_client_data_36c1710]
	movzx esi, byte ptr [rip + data_36c170f]
	xor eax, eax
	test r14b, r14b
	mov ecx, r14d
	cmove edx, eax
	cmove esi, eax
.L5491f:
	mov eax, dword ptr [rip + own_roster_id]
	mov byte ptr [rip + online_client_data_36c1317], dl
	mov edi, dword ptr [rip + own_session_member_id]
	movzx edx, word ptr [rip + data_36c1706]
	test ebx, ebx
	mov byte ptr [rip + online_client_data_36c1335], sil
	movzx esi, word ptr [rip + roster_entry_count]
	mov r8d, eax
	cmove edi, ebx
	cmove r8d, ebx
	xor r9d, r9d
	cmp ebx, 2
	mov dword ptr [rip + data_36c1318], edi
	cmovne dx, r9w
	mov word ptr [rip + online_client_data_36c131c], r8w
	cmovne si, r9w
	mov word ptr [rip + online_client_data_36c131e], dx
	movzx edx, word ptr [rip + online_ping_ms]
	mov word ptr [rip + online_status_block_b], si
	mov word ptr [rip + data_36c1322], dx
	movzx edx, byte ptr [rip + session_player_counts]
	cmovne edx, r9d
	mov byte ptr [rip + online_client_data_36c1334], dl
	mov edx, dword ptr [rip + is_online_connected]
	mov byte ptr [rip + data_36c1337], 3
	cmp edx, 2
	jne .L54a1f
	cmp dword ptr [rip + login_state], 4
	movzx edx, byte ptr [rip + online_server_index]
	mov word ptr [rip + online_client_data_36c1452], 769
	mov byte ptr [rip + online_client_data_36c145a], dl
	jne .L54a86
	cmp dword ptr [rip + is_logged_in], 0
	je .L54ab4
	movzx esi, word ptr [rip + published_session_id]
	xor edx, edx
	cmp si, word ptr [rip + online_session_id]
	jne .L54ab6
	cmp dword ptr [rip + data_411e5d8], 0
	jne .L54ab6
	cmp dword ptr [rip + account_request_length], 0
	sete sil
	cmp byte ptr [rip + account_request_type], 34
	setne dl
	or dl, sil
	jmp .L54ab6
.L54a1f:
	cmp edx, 1
	sete sil
	cmp dword ptr [rip + online_client_data_36c163c], 0
	setne dil
	and dil, sil
	mov byte ptr [rip + online_client_data_36c1452], dil
	mov byte ptr [rip + online_client_data_36c1453], 0
	test edx, edx
	je .L54a4c
	mov edx, dword ptr [rip + online_server_index]
.L54a4c:
	vxorps xmm0, xmm0, xmm0
	mov byte ptr [rip + online_client_data_36c145a], dl
	mov qword ptr [rip + online_client_data_36c146c], 0
	xor edx, edx
	vmovups xmmword ptr [rip + online_client_data_36c145c], xmm0
	jmp .L54ab6
.L54a6d:
	cmp ebx, 2
	jne .L54a8a
	cmp dword ptr [rip + session_member_count], 2
	setge cl
	add cl, cl
	or cl, 4
	jmp .L547ce
.L54a86:
	xor edx, edx
	jmp .L54ab6
.L54a8a:
	mov edx, dword ptr [rip + is_online_connected]
	cmp edx, 2
	jne .L54b26
	mov byte ptr [rip + online_client_data_36c1314], 2
	mov cl, 1
	cmp dword ptr [rip + data_36c1310], 1
	je .L547dc
	jmp .L54b38
.L54ab4:
	mov dl, 1
.L54ab6:
	xor esi, esi
	test cl, cl
	movzx ecx, byte ptr [rip + data_36c1711]
	movzx edi, byte ptr [rip + session_voice_state]
	mov r8d, dword ptr [rip + roster_member_total]
	movzx r9d, byte ptr [rip + byte_42f598b]
	mov byte ptr [rip + online_client_data_36c1454], dl
	cmove eax, esi
	mov byte ptr [rip + online_client_data_36c1457], al
	cmove ecx, esi
	cmove edi, esi
	test r14b, r14b
	cmove r8d, esi
	cmove r9d, esi
	cmp ebx, 2
	mov byte ptr [rip + online_client_data_36c1455], cl
	mov byte ptr [rip + online_client_data_36c1456], dil
	cmove r8d, r15d
	cmove r9d, r15d
	mov byte ptr [rip + online_client_data_36c1458], r8b
	mov byte ptr [rip + online_client_data_36c1459], r9b
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L54b26:
	mov cl, 1
	cmp edx, 1
	sete byte ptr [rip + online_client_data_36c1314]
	je .L547dc
.L54b38:
	xor ecx, ecx
	jmp .L547dc
	int3
	.size build_online_status_block, . - build_online_status_block
.endif

// Writes changed parts of the status block to the menu.
.ifndef FROM_C_publish_online_status
	.section .text.publish_online_status,"ax",@progbits
	.globl publish_online_status
	.type publish_online_status,@function
publish_online_status:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + online_client_data_36c1314]
	lea rsi, [rip + online_client_data_36c175c]
	mov edx, 364
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L54bfd
	mov rcx, qword ptr [rip + online_box_address]
	lea rax, [rcx + 20]
	lea rdx, [rcx + 384]
	dec rcx
	cmp rcx, rax
	setb cl
	cmp rdx, rax
	setae dl
	test dl, cl
	jne .L54bba
	mov ecx, dword ptr [rip + online_box_write_count]
	lea edx, [rcx + 1]
	mov dword ptr [rip + online_box_write_count], edx
	test ecx, ecx
	jne .L54bfd
	mov rdx, rax
	lea rdi, [rip + aVi2getherWrite]
	mov esi, 3
	mov ecx, 364
	xor eax, eax
	call log_printf
	jmp .L54bfd
.L54bba:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L54c95
	lea rsi, [rip + online_client_data_36c1314]
	mov rdi, rax
	mov edx, 364
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	jne .L54bfd
.L54be4:
	lea rdi, [rip + online_client_data_36c175c]
	lea rsi, [rip + online_client_data_36c1314]
	mov edx, 364
	call qword ptr [rip + memcpy_ptr]
.L54bfd:
	movzx eax, word ptr [rip + data_36c1306]
	cmp ax, word ptr [rip + online_client_data_36c174e]
	je .L54ce8
	mov rcx, qword ptr [rip + online_box_address]
	lea rax, [rcx + 6]
	lea rdx, [rcx + 8]
	lea rsi, [rcx + 384]
	cmp rdx, rsi
	ja .L54c65
	cmp rdx, rax
	jb .L54c65
	dec rcx
	cmp rcx, rax
	jae .L54c65
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L54cbc
	lea rsi, [rip + data_36c1306]
	mov rdi, rax
	mov edx, 2
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	jne .L54ce8
	jmp .L54cda
.L54c65:
	mov ecx, dword ptr [rip + online_box_write_count]
	lea edx, [rcx + 1]
	mov dword ptr [rip + online_box_write_count], edx
	test ecx, ecx
	jne .L54ce8
	mov rdx, rax
	lea rdi, [rip + aVi2getherWrite]
	mov esi, 3
	mov ecx, 2
	xor eax, eax
	call log_printf
	jmp .L54ce8
.L54c95:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + online_client_data_36c1314]
	mov rsi, rax
	mov ecx, 364
	call write_game_memory
	test eax, eax
	jne .L54bfd
	jmp .L54be4
.L54cbc:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + data_36c1306]
	mov rsi, rax
	mov ecx, 2
	call write_game_memory
	test eax, eax
	jne .L54ce8
.L54cda:
	movzx eax, word ptr [rip + data_36c1306]
	mov word ptr [rip + online_client_data_36c174e], ax
.L54ce8:
	mov eax, dword ptr [rip + data_36c1310]
	cmp eax, dword ptr [rip + online_client_data_36c1758]
	je .L54d44
	mov rcx, qword ptr [rip + online_box_address]
	lea rax, [rcx + 16]
	lea rdx, [rcx + 20]
	lea rsi, [rcx + 384]
	cmp rdx, rsi
	ja .L54d46
	cmp rdx, rax
	jb .L54d46
	dec rcx
	cmp rcx, rax
	jae .L54d46
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L54d75
	lea rsi, [rip + data_36c1310]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	je .L54d93
.L54d44:
	pop rbp
	ret
.L54d46:
	mov ecx, dword ptr [rip + online_box_write_count]
	lea edx, [rcx + 1]
	mov dword ptr [rip + online_box_write_count], edx
	test ecx, ecx
	jne .L54d44
	mov rdx, rax
	lea rdi, [rip + aVi2getherWrite]
	mov esi, 3
	mov ecx, 4
	xor eax, eax
	pop rbp
	jmp log_printf
.L54d75:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + data_36c1310]
	mov rsi, rax
	mov ecx, 4
	call write_game_memory
	test eax, eax
	jne .L54d44
.L54d93:
	mov eax, dword ptr [rip + data_36c1310]
	mov dword ptr [rip + online_client_data_36c1758], eax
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
	.size publish_online_status, . - publish_online_status
.endif

// Clears the session and reports why the server connection failed.
.ifndef FROM_C_handle_server_failure
	.section .text.handle_server_failure,"ax",@progbits
	.globl handle_server_failure
	.type handle_server_failure,@function
handle_server_failure:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, esi
	mov r14d, edi
	cmp edi, 23
	ja .L54dd4
	mov eax, r14d
	lea rcx, [rip + online_client_pointer_a36280]
	mov rsi, qword ptr [rcx + 8*rax]
	jmp .L54ddb
.L54dd4:
	lea rsi, [rip + text_a796d4]
.L54ddb:
	lea rdi, [rip + aVi2getherServe]
	xor eax, eax
	call log_printf
	mov dword ptr [rip + is_online_connected], 0
	mov eax, dword ptr [rip + online_session_status]
	and eax, -3
	cmp eax, 1
	jne .L54e71
	mov r15, qword ptr [rip + memset_ptr]
	lea rdi, [rip + session_member_slots]
	mov edx, 2048
	xor esi, esi
	call r15
	lea rdi, [rip + session_member_table]
	mov edx, 2064
	xor esi, esi
	mov dword ptr [rip + session_member_count], 0
	call r15
	mov dword ptr [rip + has_roster_sequence], 0
	mov qword ptr [rip + own_session_member_id], 0
	mov dword ptr [rip + roster_entry_count], 0
	mov dword ptr [rip + session_player_counts], 0
	mov word ptr [rip + session_voice_state], 0
	mov qword ptr [rip + online_session_status], 0
.L54e71:
	cmp byte ptr [rip + session_phase], 0
	je .L54e89
	neg r14d
	mov esi, ebx
	mov edi, r14d
	call finish_session_rejoin
	jmp .L54e96
.L54e89:
	mov byte ptr [rip + data_36c1316], r14b
	mov byte ptr [rip + data_36c1336], bl
.L54e96:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp close_online_connection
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
	.size handle_server_failure, . - handle_server_failure
.endif

// Unsure: resolves the server address and starts the chosen transport to it.
.ifndef FROM_C_start_server_transport
	.section .text.start_server_transport,"ax",@progbits
	.globl start_server_transport
	.type start_server_transport,@function
start_server_transport:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 64
	cmp edi, 2
	je .L55132
	cmp edi, 1
	jne .L5517b
	movzx eax, word ptr [rip + tunnel_server_port]
	test ax, ax
	je .L55352
	rol ax, 8
	movzx eax, ax
	jmp .L55137
.L55132:
	mov eax, 20227
.L55137:
	cmp dword ptr [rip + is_tunnel_thread_started], 0
	je .L55151
	mov dword ptr [rip + is_tunnel_thread_started], 0
	lock
	inc dword ptr [rip + tunnel_generation]
.L55151:
	vmovups xmm0, xmmword ptr [rip + tunnel_server_address]
	vmovups xmmword ptr [rip + addr], xmm0
	movbe word ptr [rip + online_client_data_36c1532], ax
	mov byte ptr [rip + online_server_index], dil
.L55171:
	mov eax, 1
	jmp .L55354
.L5517b:
	vmovups xmm0, xmmword ptr [rip + online_client_block_ab9370]
	cmp dword ptr [rip + is_tunnel_thread_started], 0
	mov dword ptr [rbp - 36], 16
	vmovaps xmmword ptr [rbp - 64], xmm0
	je .L551c5
	mov ecx, dword ptr [rip + tunnel_active_generation]
	mov eax, dword ptr [rip + is_tunnel_thread_started]
	cmp ecx, dword ptr [rip + tunnel_generation]
	jne .L55316
	test eax, eax
	je .L551c5
	mov dword ptr [rip + is_tunnel_thread_started], 0
	lock
	inc dword ptr [rip + tunnel_generation]
.L551c5:
	mov r12d, edi
	mov edi, 1
	mov esi, 83632
	call qword ptr [rip + calloc_ptr]
	test rax, rax
	je .L55352
	lea rsi, [rbp - 80]
	mov edi, 4
	mov rbx, rax
	mov dword ptr [rax + 12], 4294967295
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 80], 1000
	vmovups xmm0, xmmword ptr [rip + online_client_block_a92752]
	mov edi, 2
	mov esi, 2
	mulx rcx, rcx, qword ptr [rbp - 72]
	xor edx, edx
	shr rcx, 18
	lea rax, [rax + rcx + 7000]
	mov qword ptr [rbx + 40], rax
	mov dword ptr [rbx + 176], 443
	vmovups xmmword ptr [rbx + 48], xmm0
	mov dword ptr [rbx + 64], 6513454
	call qword ptr [rip + socket_ptr]
	mov dword ptr [rbx + 8], eax
	test eax, eax
	js .L552f9
	lea rsi, [rbp - 64]
	mov edi, eax
	mov edx, 16
	mov r14d, eax
	call qword ptr [rip + bind_ptr]
	test eax, eax
	jne .L552f0
	lea rsi, [rbp - 64]
	lea rdx, [rbp - 36]
	mov edi, r14d
	call qword ptr [rip + getsockname_ptr]
	test eax, eax
	jne .L552f0
	mov eax, 1
	lea r14, [rbp - 88]
	lock
	xadd dword ptr [rip + tunnel_generation], eax
	mov rdi, r14
	inc eax
	mov dword ptr [rbx], eax
	call qword ptr [rip + pthread_attr_init_ptr]
	mov rdi, r14
	mov esi, 1
	call qword ptr [rip + pthread_attr_setdetachstate_ptr]
	mov esi, 262144
	mov rdi, r14
	call qword ptr [rip + pthread_attr_setstacksize_ptr]
	lea rdx, [rip + websocket_tunnel_thread]
	lea rdi, [rbp - 96]
	mov rsi, r14
	mov rcx, rbx
	call qword ptr [rip + pthread_create_ptr]
	mov rdi, r14
	mov r15d, eax
	call qword ptr [rip + pthread_attr_destroy_ptr]
	test r15d, r15d
	je .L55304
	mov r14d, dword ptr [rbx + 8]
.L552f0:
	mov edi, r14d
	call qword ptr [rip + close_ptr]
.L552f9:
	mov rdi, rbx
	call qword ptr [rip + free_ptr]
	jmp .L55352
.L55304:
	movbe ax, word ptr [rbp - 62]
	mov edi, r12d
	movzx eax, ax
	mov dword ptr [rip + is_tunnel_thread_started], eax
.L55316:
	test eax, eax
	je .L55352
	cmp edi, 3
	jne .L55137
	vmovups xmm0, xmmword ptr [rip + tunnel_server_address]
	vmovups xmmword ptr [rip + addr], xmm0
	movbe word ptr [rip + online_client_data_36c1532], ax
	mov byte ptr [rip + online_server_index], 3
	mov dword ptr [rip + online_client_data_36c1534], 16777343
	jmp .L55171
.L55352:
	xor eax, eax
.L55354:
	add rsp, 64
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
	.size start_server_transport, . - start_server_transport
.endif

// Saves what is needed and resets state to join the session again.
.ifndef FROM_C_begin_session_rejoin
	.section .text.begin_session_rejoin,"ax",@progbits
	.globl begin_session_rejoin
	.type begin_session_rejoin,@function
begin_session_rejoin:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	movzx r12d, byte ptr [rip + session_player_counts]
	mov rbx, rdx
	mov r14d, esi
	mov r15, rdi
	call leave_realtime_session
	lea rdi, [rip + aVi2getherSOnTh]
	mov rsi, r15
	xor eax, eax
	call log_printf
	cmp r12b, 1
	je .L553b4
	mov eax, dword ptr [rip + own_session_member_id]
	mov dword ptr [rip + session_identifier], eax
.L553b4:
	mov r15, qword ptr [rip + memset_ptr]
	lea rdi, [rip + session_member_slots]
	mov edx, 2048
	xor esi, esi
	call r15
	lea rdi, [rip + session_member_table]
	mov edx, 2064
	xor esi, esi
	mov dword ptr [rip + session_member_count], 0
	call r15
	mov dword ptr [rip + has_roster_sequence], 0
	mov qword ptr [rip + own_session_member_id], 0
	mov dword ptr [rip + roster_entry_count], 0
	mov dword ptr [rip + session_player_counts], 0
	mov word ptr [rip + session_voice_state], 0
	mov qword ptr [rip + online_session_status], 0
	mov byte ptr [rip + online_client_short_36c1678], 0
	mov byte ptr [rip + online_client_data_36c1679], 0
	mov byte ptr [rip + online_client_short_36c167a], 0
	mov byte ptr [rip + online_client_data_36c167b], 0
	mov byte ptr [rip + online_client_byte_36c167c], 0
	mov byte ptr [rip + online_client_byte_36c167d], 0
	mov byte ptr [rip + online_client_byte_36c167e], 0
	mov byte ptr [rip + online_client_byte_36c167f], 0
	mov byte ptr [rip + online_client_byte_36c1680], 0
	mov byte ptr [rip + online_client_byte_36c1681], 0
	mov byte ptr [rip + online_client_byte_36c1682], 0
	mov byte ptr [rip + online_client_byte_36c1683], 0
	mov byte ptr [rip + online_client_byte_36c1684], 0
	mov byte ptr [rip + online_client_byte_36c1685], 0
	mov byte ptr [rip + online_client_byte_36c1686], 0
	mov byte ptr [rip + online_client_byte_36c1687], 0
	mov byte ptr [rip + online_client_byte_36c1688], 0
	mov byte ptr [rip + online_client_byte_36c1689], 0
	mov byte ptr [rip + online_client_byte_36c168a], 0
	mov byte ptr [rip + online_client_byte_36c168b], 0
	mov byte ptr [rip + online_client_byte_36c168c], 0
	mov byte ptr [rip + online_client_byte_36c168d], 0
	mov byte ptr [rip + online_client_byte_36c168e], 0
	mov byte ptr [rip + online_client_byte_36c168f], 0
	mov byte ptr [rip + online_client_byte_36c1690], 0
	mov byte ptr [rip + online_client_byte_36c1691], 0
	mov byte ptr [rip + online_client_byte_36c1692], 0
	mov byte ptr [rip + online_client_byte_36c1693], 0
	mov byte ptr [rip + online_client_byte_36c1694], 0
	mov byte ptr [rip + online_client_byte_36c1695], 0
	mov byte ptr [rip + online_client_byte_36c1696], 0
	mov byte ptr [rip + online_client_byte_36c1697], 0
	mov byte ptr [rip + online_client_byte_36c1698], 0
	mov byte ptr [rip + online_client_byte_36c1699], 0
	mov byte ptr [rip + online_client_byte_36c169a], 0
	mov byte ptr [rip + online_client_byte_36c169b], 0
	mov byte ptr [rip + online_client_byte_36c169c], 0
	mov byte ptr [rip + online_client_byte_36c169d], 0
	mov byte ptr [rip + online_client_byte_36c169e], 0
	mov byte ptr [rip + online_client_byte_36c169f], 0
	mov byte ptr [rip + online_client_byte_36c16a0], 0
	mov byte ptr [rip + online_client_byte_36c16a1], 0
	mov byte ptr [rip + online_client_byte_36c16a2], 0
	mov byte ptr [rip + online_client_byte_36c16a3], 0
	mov byte ptr [rip + online_client_byte_36c16a4], 0
	mov byte ptr [rip + online_client_byte_36c16a5], 0
	mov byte ptr [rip + online_client_byte_36c16a6], 0
	mov byte ptr [rip + online_client_byte_36c16a7], 0
	mov byte ptr [rip + online_client_byte_36c16a8], 0
	mov byte ptr [rip + online_client_byte_36c16a9], 0
	mov byte ptr [rip + online_client_byte_36c16aa], 0
	mov byte ptr [rip + online_client_byte_36c16ab], 0
	mov dword ptr [rip + session_request_state], 0
	test r14d, r14d
	je .L555a4
	call close_online_connection
.L555a4:
	xor eax, eax
	cmp r12b, 1
	lea rcx, [rbx + 60000]
	sete al
	or byte ptr [rip + data_36c1306], 32
	mov qword ptr [rip + rejoin_deadline_at], rcx
	mov qword ptr [rip + rejoin_next_try_at], rbx
	lea eax, [rax + 2*rax + 4]
	mov byte ptr [rip + online_client_byte_36c1728], al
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
	.size begin_session_rejoin, . - begin_session_rejoin
.endif

// Ends a rejoin attempt, reporting success or why there is no way back.
.ifndef FROM_C_finish_session_rejoin
	.section .text.finish_session_rejoin,"ax",@progbits
	.globl finish_session_rejoin
	.type finish_session_rejoin,@function
finish_session_rejoin:
	cmp qword ptr [rip + rejoin_deadline_at], 0
	movzx eax, byte ptr [rip + session_phase]
	setne cl
	test al, al
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L558ef
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	lea eax, [rdi + 18]
	mov word ptr [rip + session_phase], 0
	cmp eax, 18
	ja .L559c7
	mov ecx, 164933
	bt ecx, eax
	jae .L55911
	lea rsi, [rbp - 40]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 40], 1000
	mulx rcx, rcx, qword ptr [rbp - 32]
	shr rcx, 18
	lea rax, [rax + rcx + 2000]
	mov qword ptr [rip + rejoin_next_try_at], rax
.L558e4:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L558ef:
	cmp dword ptr [rip + data_36c1310], 1
	jne .L559c6
	mov dword ptr [rip + data_36c1310], edi
	test edi, edi
	js .L5593c
	add al, -5
	cmp al, -3
	jbe .L5594d
	jmp .L559bd
.L55911:
	cmp eax, 18
	jne .L559c7
	lea rdi, [rip + aVi2getherBackI]
	xor eax, eax
	call log_printf
	and byte ptr [rip + data_36c1306], -33
	mov qword ptr [rip + rejoin_deadline_at], 0
	jmp .L558e4
.L5593c:
	neg dil
	mov byte ptr [rip + data_36c1316], dil
	mov byte ptr [rip + data_36c1336], sil
.L5594d:
	mov byte ptr [rip + session_descriptor], 0
	mov byte ptr [rip + data_36c16c5], 0
	mov byte ptr [rip + data_36c16c6], 0
	mov byte ptr [rip + data_36c16c7], 0
	mov byte ptr [rip + data_36c16c8], 0
	mov byte ptr [rip + data_36c16c9], 0
	mov byte ptr [rip + data_36c16ca], 0
	mov byte ptr [rip + data_36c16cb], 0
	mov byte ptr [rip + data_36c16cc], 0
	mov byte ptr [rip + data_36c16cd], 0
	mov byte ptr [rip + data_36c16ce], 0
	mov byte ptr [rip + data_36c16cf], 0
	mov byte ptr [rip + data_36c16d0], 0
	mov byte ptr [rip + data_36c16d1], 0
	mov byte ptr [rip + data_36c16d2], 0
	mov byte ptr [rip + data_36c16d3], 0
.L559bd:
	mov word ptr [rip + session_phase], 0
.L559c6:
	ret
.L559c7:
	mov ebx, edi
	mov r15, rdi
	mov r14d, esi
	neg ebx
	cmp ebx, 23
	ja .L559e5
	mov eax, ebx
	lea rcx, [rip + online_client_pointer_a36280]
	mov rsi, qword ptr [rcx + 8*rax]
	jmp .L559ec
.L559e5:
	lea rsi, [rip + text_a796d4]
.L559ec:
	lea rdi, [rip + aVi2getherNoWay_0]
	xor eax, eax
	call log_printf
	and byte ptr [rip + data_36c1306], -33
	cmp r15d, -4
	mov eax, 5
	mov qword ptr [rip + rejoin_deadline_at], 0
	mov byte ptr [rip + session_descriptor], 0
	mov byte ptr [rip + data_36c16c5], 0
	mov byte ptr [rip + data_36c16c6], 0
	mov byte ptr [rip + data_36c16c7], 0
	mov byte ptr [rip + data_36c16c8], 0
	mov byte ptr [rip + data_36c16c9], 0
	mov byte ptr [rip + data_36c16ca], 0
	mov byte ptr [rip + data_36c16cb], 0
	mov byte ptr [rip + data_36c16cc], 0
	mov byte ptr [rip + data_36c16cd], 0
	mov byte ptr [rip + data_36c16ce], 0
	mov byte ptr [rip + data_36c16cf], 0
	mov byte ptr [rip + data_36c16d0], 0
	mov byte ptr [rip + data_36c16d1], 0
	mov byte ptr [rip + data_36c16d2], 0
	mov byte ptr [rip + data_36c16d3], 0
	cmove ebx, eax
	mov byte ptr [rip + data_36c1316], bl
	mov byte ptr [rip + data_36c1336], r14b
	jmp .L558e4
	int3
	int3
	int3
	int3
	int3
	int3
	.size finish_session_rejoin, . - finish_session_rejoin
.endif

// Closes the socket and clears all connection state.
.ifndef FROM_C_close_online_connection
	.section .text.close_online_connection,"ax",@progbits
	.globl close_online_connection
	.type close_online_connection,@function
close_online_connection:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov edi, dword ptr [rip + online_server_socket]
	test edi, edi
	js .L5b226
	call qword ptr [rip + close_ptr]
.L5b226:
	cmp dword ptr [rip + is_tunnel_thread_started], 0
	je .L5b240
	mov dword ptr [rip + is_tunnel_thread_started], 0
	lock
	inc dword ptr [rip + tunnel_generation]
.L5b240:
	xor eax, eax
	lea rcx, [rip + online_box_address]
	mov dword ptr [rip + online_server_socket], 4294967295
	mov dword ptr [rip + is_online_connected], 0
	mov dword ptr [rip + online_session_status], 0
	mov dword ptr [rip + session_request_state], 0
	mov word ptr [rip + online_session_id], 0
	mov dword ptr [rip + data_36c1620], 0
	mov word ptr [rip + online_ping_ms], 65535
	mov byte ptr [rip + online_session_private_key], 0
	mov byte ptr [rip + online_client_byte_36c155d], 0
	mov byte ptr [rip + online_client_byte_36c155e], 0
	mov byte ptr [rip + online_client_byte_36c155f], 0
	mov byte ptr [rip + online_client_byte_36c1560], 0
	mov byte ptr [rip + online_client_byte_36c1561], 0
	mov byte ptr [rip + online_client_byte_36c1562], 0
	mov byte ptr [rip + online_client_byte_36c1563], 0
	mov byte ptr [rip + online_client_byte_36c1564], 0
	mov byte ptr [rip + online_client_byte_36c1565], 0
	mov byte ptr [rip + online_client_byte_36c1566], 0
	mov byte ptr [rip + online_client_byte_36c1567], 0
	mov byte ptr [rip + online_client_byte_36c1568], 0
	mov byte ptr [rip + online_client_byte_36c1569], 0
	mov byte ptr [rip + online_client_byte_36c156a], 0
	mov byte ptr [rip + online_client_byte_36c156b], 0
	mov byte ptr [rip + online_client_byte_36c156c], 0
	mov byte ptr [rip + online_client_byte_36c156d], 0
	mov byte ptr [rip + online_client_byte_36c156e], 0
	mov byte ptr [rip + online_client_byte_36c156f], 0
	mov byte ptr [rip + online_client_byte_36c1570], 0
	mov byte ptr [rip + online_client_byte_36c1571], 0
	mov byte ptr [rip + online_client_byte_36c1572], 0
	mov byte ptr [rip + online_client_byte_36c1573], 0
	mov byte ptr [rip + online_client_byte_36c1574], 0
	mov byte ptr [rip + online_client_byte_36c1575], 0
	mov byte ptr [rip + online_client_byte_36c1576], 0
	mov byte ptr [rip + online_client_byte_36c1577], 0
	mov byte ptr [rip + online_client_byte_36c1578], 0
	mov byte ptr [rip + online_client_byte_36c1579], 0
	mov byte ptr [rip + online_client_byte_36c157a], 0
	mov byte ptr [rip + online_client_byte_36c157b], 0
	mov byte ptr [rip + online_send_key], 0
	mov byte ptr [rip + online_client_data_36c15dd], 0
	mov byte ptr [rip + online_client_data_36c15de], 0
	mov byte ptr [rip + online_client_data_36c15df], 0
	mov byte ptr [rip + online_client_data_36c15e0], 0
	mov byte ptr [rip + online_client_data_36c15e1], 0
	mov byte ptr [rip + online_client_data_36c15e2], 0
	mov byte ptr [rip + online_client_data_36c15e3], 0
	mov byte ptr [rip + online_client_data_36c15e4], 0
	mov byte ptr [rip + online_client_data_36c15e5], 0
	mov byte ptr [rip + online_client_data_36c15e6], 0
	mov byte ptr [rip + online_client_data_36c15e7], 0
	mov byte ptr [rip + online_client_data_36c15e8], 0
	mov byte ptr [rip + online_client_data_36c15e9], 0
	mov byte ptr [rip + online_client_data_36c15ea], 0
	mov byte ptr [rip + online_client_data_36c15eb], 0
	mov byte ptr [rip + online_client_data_36c15ec], 0
	mov byte ptr [rip + online_client_data_36c15ed], 0
	mov byte ptr [rip + online_client_data_36c15ee], 0
	mov byte ptr [rip + online_client_data_36c15ef], 0
	mov byte ptr [rip + online_client_data_36c15f0], 0
	mov byte ptr [rip + online_client_data_36c15f1], 0
	mov byte ptr [rip + online_client_data_36c15f2], 0
	mov byte ptr [rip + online_client_data_36c15f3], 0
	mov byte ptr [rip + online_client_data_36c15f4], 0
	mov byte ptr [rip + online_client_data_36c15f5], 0
	mov byte ptr [rip + online_client_data_36c15f6], 0
	mov byte ptr [rip + online_client_data_36c15f7], 0
	mov byte ptr [rip + online_client_data_36c15f8], 0
	mov byte ptr [rip + online_client_data_36c15f9], 0
	mov byte ptr [rip + online_client_data_36c15fa], 0
	mov byte ptr [rip + online_client_data_36c15fb], 0
	mov byte ptr [rip + online_receive_key], 0
	mov byte ptr [rip + online_client_data_36c15fd], 0
	mov byte ptr [rip + online_client_data_36c15fe], 0
	mov byte ptr [rip + online_client_data_36c15ff], 0
	mov byte ptr [rip + online_client_data_36c1600], 0
	mov byte ptr [rip + online_client_data_36c1601], 0
	mov byte ptr [rip + online_client_data_36c1602], 0
	mov byte ptr [rip + online_client_data_36c1603], 0
	mov byte ptr [rip + online_client_data_36c1604], 0
	mov byte ptr [rip + online_client_data_36c1605], 0
	mov byte ptr [rip + online_client_data_36c1606], 0
	mov byte ptr [rip + online_client_data_36c1607], 0
	mov byte ptr [rip + online_client_data_36c1608], 0
	mov byte ptr [rip + online_client_data_36c1609], 0
	mov byte ptr [rip + online_client_data_36c160a], 0
	mov byte ptr [rip + online_client_data_36c160b], 0
	mov byte ptr [rip + online_client_data_36c160c], 0
	mov byte ptr [rip + online_client_data_36c160d], 0
	mov byte ptr [rip + online_client_data_36c160e], 0
	mov byte ptr [rip + online_client_data_36c160f], 0
	mov byte ptr [rip + online_client_data_36c1610], 0
	mov byte ptr [rip + online_client_data_36c1611], 0
	mov byte ptr [rip + online_client_data_36c1612], 0
	mov byte ptr [rip + online_client_data_36c1613], 0
	mov byte ptr [rip + online_client_data_36c1614], 0
	mov byte ptr [rip + online_client_data_36c1615], 0
	mov byte ptr [rip + online_client_data_36c1616], 0
	mov byte ptr [rip + online_client_data_36c1617], 0
	mov byte ptr [rip + online_client_data_36c1618], 0
	mov byte ptr [rip + online_client_data_36c1619], 0
	mov byte ptr [rip + online_client_data_36c161a], 0
	mov byte ptr [rip + online_client_data_36c161b], 0
	nop dword ptr [rax]
.L5b530:
	mov byte ptr [rax + rcx + 124], 0
	inc rax
	cmp rax, 96
	jne .L5b530
	mov rbx, qword ptr [rip + memset_ptr]
	lea rdi, [rip + session_member_slots]
	mov edx, 2048
	xor esi, esi
	mov byte ptr [rip + online_client_short_36c1678], 0
	mov byte ptr [rip + online_client_data_36c1679], 0
	mov byte ptr [rip + online_client_short_36c167a], 0
	mov byte ptr [rip + online_client_data_36c167b], 0
	mov byte ptr [rip + online_client_byte_36c167c], 0
	mov byte ptr [rip + online_client_byte_36c167d], 0
	mov byte ptr [rip + online_client_byte_36c167e], 0
	mov byte ptr [rip + online_client_byte_36c167f], 0
	mov byte ptr [rip + online_client_byte_36c1680], 0
	mov byte ptr [rip + online_client_byte_36c1681], 0
	mov byte ptr [rip + online_client_byte_36c1682], 0
	mov byte ptr [rip + online_client_byte_36c1683], 0
	mov byte ptr [rip + online_client_byte_36c1684], 0
	mov byte ptr [rip + online_client_byte_36c1685], 0
	mov byte ptr [rip + online_client_byte_36c1686], 0
	mov byte ptr [rip + online_client_byte_36c1687], 0
	mov byte ptr [rip + online_client_byte_36c1688], 0
	mov byte ptr [rip + online_client_byte_36c1689], 0
	mov byte ptr [rip + online_client_byte_36c168a], 0
	mov byte ptr [rip + online_client_byte_36c168b], 0
	mov byte ptr [rip + online_client_byte_36c168c], 0
	mov byte ptr [rip + online_client_byte_36c168d], 0
	mov byte ptr [rip + online_client_byte_36c168e], 0
	mov byte ptr [rip + online_client_byte_36c168f], 0
	mov byte ptr [rip + online_client_byte_36c1690], 0
	mov byte ptr [rip + online_client_byte_36c1691], 0
	mov byte ptr [rip + online_client_byte_36c1692], 0
	mov byte ptr [rip + online_client_byte_36c1693], 0
	mov byte ptr [rip + online_client_byte_36c1694], 0
	mov byte ptr [rip + online_client_byte_36c1695], 0
	mov byte ptr [rip + online_client_byte_36c1696], 0
	mov byte ptr [rip + online_client_byte_36c1697], 0
	mov byte ptr [rip + online_client_byte_36c1698], 0
	mov byte ptr [rip + online_client_byte_36c1699], 0
	mov byte ptr [rip + online_client_byte_36c169a], 0
	mov byte ptr [rip + online_client_byte_36c169b], 0
	mov byte ptr [rip + online_client_byte_36c169c], 0
	mov byte ptr [rip + online_client_byte_36c169d], 0
	mov byte ptr [rip + online_client_byte_36c169e], 0
	mov byte ptr [rip + online_client_byte_36c169f], 0
	mov byte ptr [rip + online_client_byte_36c16a0], 0
	mov byte ptr [rip + online_client_byte_36c16a1], 0
	mov byte ptr [rip + online_client_byte_36c16a2], 0
	mov byte ptr [rip + online_client_byte_36c16a3], 0
	mov byte ptr [rip + online_client_byte_36c16a4], 0
	mov byte ptr [rip + online_client_byte_36c16a5], 0
	mov byte ptr [rip + online_client_byte_36c16a6], 0
	mov byte ptr [rip + online_client_byte_36c16a7], 0
	mov byte ptr [rip + online_client_byte_36c16a8], 0
	mov byte ptr [rip + online_client_byte_36c16a9], 0
	mov byte ptr [rip + online_client_byte_36c16aa], 0
	mov byte ptr [rip + online_client_byte_36c16ab], 0
	call rbx
	lea rdi, [rip + session_member_table]
	mov edx, 2064
	xor esi, esi
	mov dword ptr [rip + session_member_count], 0
	call rbx
	and byte ptr [rip + data_36c1306], -9
	mov qword ptr [rip + data_36c16ec], 0
	mov qword ptr [rip + own_session_member_id], 0
	mov dword ptr [rip + roster_entry_count], 0
	mov dword ptr [rip + session_player_counts], 0
	mov word ptr [rip + session_voice_state], 0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size close_online_connection, . - close_online_connection
.endif

// Thread that carries the online traffic over a secure web socket.
.ifndef FROM_C_websocket_tunnel_thread
	.section .text.websocket_tunnel_thread,"ax",@progbits
	.globl websocket_tunnel_thread
	.type websocket_tunnel_thread,@function
websocket_tunnel_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1384
	mov r15, rdi
	movabs rax, 158913789953
	lea rdi, [rbp - 1424]
	lea rdx, [rbp - 112]
	lea rcx, [rbp - 144]
	mov esi, 2
	xor r8d, r8d
	xor r9d, r9d
	mov qword ptr [rbp - 144], 48
	xor r13d, r13d
	mov qword ptr [rbp - 1424], rax
	call qword ptr [rip + sysctl_ptr]
	mov r14b, 1
	mov qword ptr [rbp - 56], r15
	test eax, eax
	jne .L5bade
	cmp qword ptr [rbp - 144], 48
	jne .L5bade
	vxorps xmm0, xmm0, xmm0
	movabs rax, 4294967298
	mov qword ptr [rbp - 160], 0
	mov dword ptr [rbp - 188], 1
	mov dword ptr [rbp - 124], 0
	mov dword ptr [rbp - 184], 65536
	mov dword ptr [rbp - 180], 4
	lea rbx, [rbp - 224]
	lea rdx, [rip + aD_0]
	mov esi, 8
	vmovups ymmword ptr [rbp - 1424], ymm0
	vmovups ymmword ptr [rbp - 1408], ymm0
	mov qword ptr [rbp - 1420], rax
	mov rdi, rbx
	xor eax, eax
	mov ecx, dword ptr [r15 + 176]
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [r15 + 48]
	lea rdx, [rbp - 1424]
	lea rcx, [rbp - 160]
	mov rsi, rbx
	mov qword ptr [rbp - 120], rdi
	.byte 0x67,0xe8,0x9e,0x83,0x01,0x00
	test eax, eax
	jne .L5bade
	cmp qword ptr [rbp - 160], 0
	je .L5bade
	mov edi, 2
	mov esi, 1
	xor edx, edx
	mov r12, r15
	xor r15d, r15d
	call qword ptr [rip + socket_ptr]
	mov dword ptr [r12 + 12], eax
	test eax, eax
	js .L5b935
	mov r14, qword ptr [rip + setsockopt_ptr]
	lea rbx, [rbp - 188]
	mov edi, eax
	mov esi, 6
	mov edx, 1
	mov r8d, 4
	mov rcx, rbx
	call r14
	mov edi, dword ptr [r12 + 12]
	mov esi, 65535
	mov edx, 2048
	mov rcx, rbx
	mov r8d, 4
	call r14
	mov edi, dword ptr [r12 + 12]
	lea rcx, [rbp - 184]
	mov esi, 65535
	mov edx, 4097
	mov r8d, 4
	call r14
	mov ebx, dword ptr [r12 + 12]
	mov r14, qword ptr [rip + fcntl_ptr]
	mov esi, 3
	xor edx, edx
	xor eax, eax
	xor r15d, r15d
	mov edi, ebx
	call r14
	or eax, 4
	mov edi, ebx
	mov esi, 4
	mov edx, eax
	xor eax, eax
	call r14
	mov rax, qword ptr [rbp - 160]
	mov edi, dword ptr [r12 + 12]
	mov r14b, 1
	mov rsi, qword ptr [rax + 32]
	mov edx, dword ptr [rax + 16]
	call qword ptr [rip + connect_ptr]
	test eax, eax
	je .L5b935
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 36
	jne .L5b92b
	xor r15d, r15d
	jmp .L5b935
.L5b92b:
	mov r15b, 1
	mov dword ptr [rbp - 124], 1
.L5b935:
	mov rdi, qword ptr [rbp - 160]
	.byte 0x67,0xe8,0xbe,0x86,0x01,0x00
	mov rdx, qword ptr [rbp - 56]
	mov eax, dword ptr [rdx + 12]
	test eax, eax
	sets cl
	or cl, r15b
	mov r15, rdx
	jne .L5bade
	mov r15, qword ptr [rip + clock_gettime_ptr]
	mov r14, qword ptr [rip + poll_ptr]
	lea rbx, [rbp - 144]
	movabs r12, 4835703278458516699
	lea r13, [rbp - 176]
	mov dword ptr [rbp - 176], eax
	mov dword ptr [rbp - 172], 4
.L5b990:
	mov eax, dword ptr [rip + tunnel_generation]
	mov rcx, qword ptr [rbp - 56]
	cmp dword ptr [rcx], eax
	jne .L5b9e5
	mov edi, 4
	mov rsi, rbx
	call r15
	mov rdx, r12
	imul rax, qword ptr [rbp - 144], 1000
	mulx rcx, rcx, qword ptr [rbp - 136]
	mov rdx, qword ptr [rbp - 56]
	shr rcx, 18
	add rcx, rax
	cmp rcx, qword ptr [rdx + 40]
	jae .L5b9e5
	mov rdi, r13
	mov esi, 1
	mov edx, 100
	call r14
	test eax, eax
	je .L5b990
.L5b9e5:
	test byte ptr [rbp - 170], 4
	mov r15, qword ptr [rbp - 56]
	mov r13d, 0
	mov r14b, 1
	je .L5bade
	mov edi, dword ptr [r15 + 12]
	lea rcx, [rbp - 124]
	lea r8, [rbp - 180]
	mov esi, 65535
	mov edx, 4103
	call qword ptr [rip + getsockopt_ptr]
	test eax, eax
	jne .L5bade
	cmp dword ptr [rbp - 124], 0
	jne .L5bade
	mov eax, dword ptr [rbp - 80]
	lea rbx, [r15 + 184]
	lea rsi, [r15 + 3904]
	xor edx, edx
	xor ecx, ecx
	mov rdi, rbx
	or eax, 1
	mov dword ptr [r15 + 4], eax
	.byte 0x67,0xe8,0x4b,0xbc,0x0f,0x00
	lea rcx, [rip + online_client_data_a36240]
	lea rax, [r15 + 7080]
	lea rsi, [r15 + 8264]
	mov edx, 33178
	mov rdi, rbx
	mov qword ptr [r15 + 7080], rcx
	mov ecx, 1
	mov qword ptr [r15 + 3560], rax
	.byte 0x67,0xe8,0x35,0x0a,0x10,0x00
	lea rsi, [rbp - 112]
	mov edx, 32
	mov rdi, rbx
	.byte 0x67,0xe8,0x83,0x0d,0x10,0x00
	mov r14, qword ptr [rbp - 120]
	mov rdi, rbx
	xor edx, edx
	mov rsi, r14
	.byte 0x67,0xe8,0x31,0xbb,0x0f,0x00
	mov ebx, eax
	lea rdi, [r15 + 41442]
	lea rdx, [rip + aGetPlayHttp11H]
	mov esi, 32768
	mov rcx, r14
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	test ebx, ebx
	cdqe
	sete r14b
	mov qword ptr [r15 + 83608], rax
.L5bade:
	mov byte ptr [rbp - 112], 0
	mov byte ptr [rbp - 111], 0
	mov byte ptr [rbp - 110], 0
	mov byte ptr [rbp - 109], 0
	mov byte ptr [rbp - 108], 0
	mov byte ptr [rbp - 107], 0
	mov byte ptr [rbp - 106], 0
	mov byte ptr [rbp - 105], 0
	mov byte ptr [rbp - 104], 0
	mov byte ptr [rbp - 103], 0
	mov byte ptr [rbp - 102], 0
	mov byte ptr [rbp - 101], 0
	mov byte ptr [rbp - 100], 0
	mov byte ptr [rbp - 99], 0
	mov byte ptr [rbp - 98], 0
	mov byte ptr [rbp - 97], 0
	mov byte ptr [rbp - 96], 0
	mov byte ptr [rbp - 95], 0
	mov byte ptr [rbp - 94], 0
	mov byte ptr [rbp - 93], 0
	mov byte ptr [rbp - 92], 0
	mov byte ptr [rbp - 91], 0
	mov byte ptr [rbp - 90], 0
	mov byte ptr [rbp - 89], 0
	mov byte ptr [rbp - 88], 0
	mov byte ptr [rbp - 87], 0
	mov byte ptr [rbp - 86], 0
	mov byte ptr [rbp - 85], 0
	mov byte ptr [rbp - 84], 0
	mov byte ptr [rbp - 83], 0
	mov byte ptr [rbp - 82], 0
	mov byte ptr [rbp - 81], 0
	mov byte ptr [rbp - 80], 0
	mov byte ptr [rbp - 79], 0
	mov byte ptr [rbp - 78], 0
	mov byte ptr [rbp - 77], 0
	mov byte ptr [rbp - 76], 0
	mov byte ptr [rbp - 75], 0
	mov byte ptr [rbp - 74], 0
	mov byte ptr [rbp - 73], 0
	mov byte ptr [rbp - 72], 0
	mov byte ptr [rbp - 71], 0
	mov byte ptr [rbp - 70], 0
	mov byte ptr [rbp - 69], 0
	mov byte ptr [rbp - 68], 0
	mov byte ptr [rbp - 67], 0
	mov byte ptr [rbp - 66], 0
	mov byte ptr [rbp - 65], 0
	test r14b, r14b
	jne .L5c37e
	mov eax, dword ptr [rip + tunnel_generation]
	cmp dword ptr [r15], eax
	jne .L5c37e
	lea rcx, [r15 + 82402]
	lea rdi, [r15 + 184]
	lea rax, [r15 + 74210]
	lea rdx, [r15 + 20]
	xor r13d, r13d
	mov byte ptr [rbp - 41], r14b
	mov qword ptr [rbp - 208], rcx
	lea rcx, [r15 + 41442]
	mov qword ptr [rbp - 152], rax
	mov qword ptr [rbp - 216], rdx
	mov qword ptr [rbp - 120], rdi
	mov qword ptr [rbp - 168], rcx
.L5bbfd:
	mov qword ptr [rbp - 200], r13
	jmp .L5bc2d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5bc10:
	mov rdi, r14
	mov rsi, rax
	.byte 0x67,0xe8,0x74,0x13,0x10,0x00
	mov ebx, 1
.L5bc21:
	mov rdi, qword ptr [rbp - 120]
	test ebx, ebx
	je .L5c140
.L5bc2d:
	.byte 0x67,0xe8,0x1d,0x16,0x10,0x00
	cmp eax, 1
	je .L5c372
	mov r12d, eax
	xor ebx, ebx
	test r12b, 2
	je .L5bcb0
	mov r14, qword ptr [rbp - 120]
	lea rsi, [rbp - 1424]
	mov rdi, r14
	.byte 0x67,0xe8,0xf5,0x0f,0x10,0x00
	mov edi, dword ptr [r15 + 12]
	mov rdx, qword ptr [rbp - 1424]
	mov rsi, rax
	xor ecx, ecx
	call qword ptr [rip + send_ptr]
	test rax, rax
	jle .L5bc89
	mov rdi, r14
	mov rsi, rax
	.byte 0x67,0xe8,0xfe,0x0f,0x10,0x00
	mov ebx, 1
	jmp .L5bcb0
.L5bc89:
	mov r14, qword ptr [rip + __error_ptr]
	call r14
	cmp dword ptr [rax], 35
	je .L5bcb0
	call r14
	cmp dword ptr [rax], 35
	je .L5bcb0
	call r14
	cmp dword ptr [rax], 4
	jne .L5c372
	.byte 0x0f,0x1f,0x40,0x00
.L5bcb0:
	test r12b, 16
	je .L5c02d
	mov r14, qword ptr [rbp - 120]
	lea rsi, [rbp - 1424]
	mov rdi, r14
	.byte 0x67,0xe8,0xa2,0x0e,0x10,0x00
	mov rdi, qword ptr [r15 + 83616]
	mov rcx, qword ptr [rbp - 1424]
	mov ebx, 8192
	mov rsi, rax
	sub rbx, rdi
	cmp rcx, rbx
	cmovb rbx, rcx
	add rdi, qword ptr [rbp - 152]
	mov rdx, rbx
	mov qword ptr [rbp - 1424], rbx
	call qword ptr [rip + memcpy_ptr]
	add qword ptr [r15 + 83616], rbx
	mov rdi, r14
	mov rsi, rbx
	.byte 0x67,0xe8,0x98,0x0e,0x10,0x00
	cmp dword ptr [r15 + 16], 0
	mov rax, qword ptr [r15 + 83616]
	je .L5bd3e
	xor r13d, r13d
.L5bd29:
	mov rdx, rax
	sub rdx, r13
	cmp rdx, 2
	jae .L5bdbe
	jmp .L5c00e
.L5bd3e:
	lea rcx, [rax - 4]
	cmp rcx, 8187
	ja .L5bd7b
	mov rcx, qword ptr [rbp - 152]
	mov r13d, 4
	mov rdx, rax
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L5bd60:
	cmp dword ptr [rcx], 168626701
	je .L5bfc3
	inc rcx
	dec rdx
	inc r13
	cmp rdx, 3
	ja .L5bd60
.L5bd7b:
	mov ebx, 1
	cmp rax, 8191
	jbe .L5c02d
	jmp .L5c372
.L5bd91:
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rcx + 83624], rax
	.byte 0x0f,0x1f,0x40,0x00
.L5bda0:
	add r13, r15
	mov r15, qword ptr [rbp - 56]
	mov rax, qword ptr [r15 + 83616]
	mov rdx, rax
	sub rdx, r13
	cmp rdx, 1
	jbe .L5c008
.L5bdbe:
	mov rcx, qword ptr [rbp - 152]
	mov esi, 2
	movzx edi, byte ptr [rcx + r13 + 1]
	lea r14, [rcx + r13]
	movzx ecx, byte ptr [rcx + r13]
	mov ebx, edi
	and ebx, 127
	cmp rbx, 126
	jne .L5be08
	cmp rdx, 4
	jb .L5c008
	movbe si, word ptr [r14 + 2]
	cmp si, 4096
	ja .L5c372
	movzx ebx, si
	mov esi, 4
.L5be08:
	test dil, dil
	js .L5c372
	and cl, 15
	cmp cl, 8
	je .L5c372
	lea r15, [rsi + rbx]
	cmp rdx, r15
	jb .L5c004
	cmp cl, 9
	jne .L5bec0
	mov rax, qword ptr [rbp - 56]
	mov rcx, qword ptr [rax + 83608]
	xor eax, eax
	cmp rbx, 126
	setae al
	lea rdx, [rbx + 2*rax]
	lea rdx, [rcx + rdx + 6]
	cmp rdx, 32768
	ja .L5bda0
	mov r9, qword ptr [rbp - 56]
	add rcx, qword ptr [rbp - 168]
	mov edx, dword ptr [r9 + 4]
	mov edi, edx
	shl edi, 13
	xor edi, edx
	mov r8d, edi
	shr r8d, 17
	xor r8d, edi
	mov edi, 126
	mov edx, r8d
	shl edx, 5
	xor edx, r8d
	cmp rbx, 126
	cmovb rdi, rbx
	mov dword ptr [r9 + 4], edx
	mov dword ptr [rbp - 144], edx
	mov byte ptr [rcx], -118
	or dil, -128
	mov byte ptr [rcx + 1], dil
	cmp rbx, 126
	jb .L5bee0
	mov byte ptr [rcx + 2], bh
	mov byte ptr [rcx + 3], bl
	mov dword ptr [rcx + 4], edx
	mov edx, 4
	jmp .L5beed
	.byte 0x66,0x90
.L5bec0:
	cmp cl, 2
	ja .L5bda0
	test cl, cl
	je .L5bf32
	mov rax, qword ptr [rbp - 56]
	xor edi, edi
	mov qword ptr [rax + 83624], 0
	jmp .L5bf3d
.L5bee0:
	mov dword ptr [rcx + 2], edx
	mov edx, 2
	test rbx, rbx
	je .L5bf1d
.L5beed:
	lea rcx, [rcx + rdx + 4]
	add r14, rsi
	xor edx, edx
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5bf00:
	mov esi, edx
	and esi, 3
	movzx esi, byte ptr [rbp + rsi - 144]
	xor sil, byte ptr [r14 + rdx]
	mov byte ptr [rcx + rdx], sil
	inc rdx
	cmp rbx, rdx
	jne .L5bf00
.L5bf1d:
	mov rcx, qword ptr [rbp - 56]
	lea rax, [rbx + 2*rax + 6]
	add qword ptr [rcx + 83608], rax
	jmp .L5bda0
.L5bf32:
	mov rax, qword ptr [rbp - 56]
	mov rdi, qword ptr [rax + 83624]
.L5bf3d:
	lea rax, [rdi + rbx]
	cmp rax, 1201
	jae .L5bd91
	add rdi, qword ptr [rbp - 208]
	add rsi, r14
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rbp - 56]
	add rbx, qword ptr [rax + 83624]
	mov qword ptr [rax + 83624], rbx
	cmp byte ptr [r14], 0
	jns .L5bda0
	cmp rbx, 1200
	ja .L5bda0
	mov rax, qword ptr [rbp - 56]
	cmp word ptr [rax + 22], 0
	je .L5bda0
	mov rax, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 208]
	mov r8, qword ptr [rbp - 216]
	mov rdx, rbx
	xor ecx, ecx
	mov r9d, 16
	mov edi, dword ptr [rax + 8]
	call qword ptr [rip + sendto_ptr]
	jmp .L5bda0
.L5bfc3:
	cmp rax, 12
	jb .L5c351
	mov rdx, qword ptr [rbp - 152]
	movabs rsi, 3543824036068086856
	mov rcx, qword ptr [rdx]
	mov edx, dword ptr [rdx + 8]
	xor rcx, rsi
	xor rdx, 825241888
	or rdx, rcx
	jne .L5c351
	mov dword ptr [r15 + 16], 1
	jmp .L5bd29
.L5c004:
	mov r15, qword ptr [rbp - 56]
.L5c008:
	sub rax, r13
	mov rdx, rax
.L5c00e:
	mov rdi, qword ptr [rbp - 152]
	mov qword ptr [r15 + 83616], rdx
	add r13, rdi
	mov rsi, r13
	call qword ptr [rip + memmove_ptr]
	mov ebx, 1
.L5c02d:
	test r12b, 8
	je .L5c0cd
	cmp qword ptr [r15 + 83608], 0
	je .L5c0cd
	mov rbx, qword ptr [rbp - 120]
	lea rsi, [rbp - 1424]
	mov rdi, rbx
	.byte 0x67,0xe8,0x57,0x0a,0x10,0x00
	mov rcx, qword ptr [rbp - 1424]
	mov rdx, qword ptr [r15 + 83608]
	mov r14, qword ptr [rbp - 168]
	mov rdi, rax
	cmp rcx, rdx
	mov rsi, r14
	cmovb rdx, rcx
	mov qword ptr [rbp - 1424], rdx
	call qword ptr [rip + memcpy_ptr]
	mov rsi, qword ptr [rbp - 1424]
	mov rdi, rbx
	.byte 0x67,0xe8,0x58,0x0a,0x10,0x00
	mov rdi, rbx
	xor esi, esi
	.byte 0x67,0xe8,0x4d,0x12,0x10,0x00
	mov rax, qword ptr [rbp - 1424]
	mov rdx, qword ptr [r15 + 83608]
	mov rdi, r14
	sub rdx, rax
	lea rsi, [r14 + rax]
	mov qword ptr [r15 + 83608], rdx
	call qword ptr [rip + memmove_ptr]
	mov ebx, 1
.L5c0cd:
	test r12b, 4
	je .L5bc21
	mov r14, qword ptr [rbp - 120]
	lea rsi, [rbp - 1424]
	mov rdi, r14
	.byte 0x67,0xe8,0x55,0x0e,0x10,0x00
	mov edi, dword ptr [r15 + 12]
	mov rdx, qword ptr [rbp - 1424]
	mov rsi, rax
	xor ecx, ecx
	call qword ptr [rip + recv_ptr]
	test rax, rax
	jg .L5bc10
	je .L5c372
	mov r14, qword ptr [rip + __error_ptr]
	call r14
	cmp dword ptr [rax], 35
	je .L5bc21
	call r14
	cmp dword ptr [rax], 35
	je .L5bc21
	call r14
	cmp dword ptr [rax], 4
	je .L5bc21
	jmp .L5c372
.L5c140:
	mov eax, dword ptr [r15 + 12]
	mov r12, rdi
	mov dword ptr [rbp - 144], eax
	.byte 0x67,0xe8,0xfd,0x10,0x10,0x00
	and eax, 2
	mov r13, qword ptr [rbp - 200]
	lea eax, [rax + rax + 1]
	mov word ptr [rbp - 140], ax
	mov word ptr [rbp - 138], 0
	mov eax, dword ptr [r15 + 8]
	mov dword ptr [rbp - 136], eax
	mov dword ptr [rbp - 132], 1
	mov eax, dword ptr [r15 + 16]
	test eax, eax
	sete cl
	test r13d, r13d
	setne dl
	or dl, cl
	jne .L5c1b0
	lea rdi, [rip + aVi2getherSecur]
	xor eax, eax
	call log_printf
	mov eax, dword ptr [r15 + 16]
	mov r13d, 1
.L5c1b0:
	movzx r14d, byte ptr [rbp - 41]
	mov esi, 2
	test eax, eax
	jne .L5c20c
	mov edi, 4
	lea rsi, [rbp - 1424]
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 1424], 1000
	mulx rcx, rcx, qword ptr [rbp - 1416]
	shr rcx, 18
	add rcx, rax
	cmp rcx, qword ptr [r15 + 40]
	jae .L5c37e
	cmp dword ptr [r15 + 16], 1
	mov esi, 2
	sbb esi, 0
.L5c20c:
	lea rdi, [rbp - 144]
	mov edx, 100
	call qword ptr [rip + poll_ptr]
	cmp dword ptr [r15 + 16], 0
	je .L5c33d
	xor ebx, ebx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L5c230:
	mov dword ptr [rbp - 224], 16
	mov r8, qword ptr [rbp - 216]
	mov edx, 1200
	lea rsi, [rbp - 1424]
	mov ecx, 128
	lea r9, [rbp - 224]
	mov edi, dword ptr [r15 + 8]
	call qword ptr [rip + recvfrom_ptr]
	test rax, rax
	jle .L5c33d
	mov rcx, qword ptr [r15 + 83608]
	xor edx, edx
	cmp rax, 126
	setae dl
	lea rsi, [rax + 2*rdx]
	lea rsi, [rcx + rsi + 6]
	cmp rsi, 32768
	ja .L5c328
	mov esi, dword ptr [r15 + 4]
	add rcx, qword ptr [rbp - 168]
	mov edi, esi
	shl edi, 13
	xor edi, esi
	mov r8d, edi
	shr r8d, 17
	xor r8d, edi
	mov edi, 126
	mov esi, r8d
	shl esi, 5
	xor esi, r8d
	cmp rax, 126
	cmovb rdi, rax
	mov dword ptr [r15 + 4], esi
	mov dword ptr [rbp - 160], esi
	mov byte ptr [rcx], -126
	or dil, -128
	mov byte ptr [rcx + 1], dil
	mov edi, 2
	cmp rax, 126
	jb .L5c2ef
	mov edi, 4
	movbe word ptr [rcx + 2], ax
.L5c2ef:
	mov dword ptr [rcx + rdi], esi
	lea rdx, [rax + 2*rdx + 6]
	lea rcx, [rcx + rdi + 4]
	xor esi, esi
	.byte 0x66,0x90
.L5c300:
	mov edi, esi
	and edi, 3
	movzx edi, byte ptr [rbp + rdi - 160]
	xor dil, byte ptr [rbp + rsi - 1424]
	mov byte ptr [rcx + rsi], dil
	inc rsi
	cmp rax, rsi
	jne .L5c300
	add qword ptr [r15 + 83608], rdx
.L5c328:
	cmp dword ptr [r15 + 16], 0
	je .L5c33d
	lea eax, [rbx + 1]
	cmp ebx, 63
	mov ebx, eax
	jb .L5c230
.L5c33d:
	mov eax, dword ptr [rip + tunnel_generation]
	mov rdi, r12
	cmp dword ptr [r15], eax
	je .L5bbfd
	jmp .L5c37e
.L5c351:
	cmp rax, 12
	lea rsi, [rip + byte_a816a4]
	lea rdi, [rip + aVi2getherSecur_0]
	cmovae rsi, qword ptr [rbp - 152]
	xor eax, eax
	call log_printf
.L5c372:
	mov r13, qword ptr [rbp - 200]
	movzx r14d, byte ptr [rbp - 41]
.L5c37e:
	mov eax, dword ptr [rip + tunnel_generation]
	cmp dword ptr [r15], eax
	jne .L5c3c3
	mov eax, dword ptr [r15]
	lea rcx, [rip + aDidNotComeUp]
	test r14b, r14b
	lea rsi, [rip + aEnded]
	lea rdi, [rip + aVi2getherSecur_1]
	mov dword ptr [rip + tunnel_active_generation], eax
	lea rax, [rip + aCannotBeReache]
	cmovne rcx, rax
	test r13d, r13d
	cmove rsi, rcx
	xor eax, eax
	call log_printf
.L5c3c3:
	mov edi, dword ptr [r15 + 12]
	test edi, edi
	js .L5c3d1
	call qword ptr [rip + close_ptr]
.L5c3d1:
	mov edi, dword ptr [r15 + 8]
	call qword ptr [rip + close_ptr]
	mov rdi, r15
	call qword ptr [rip + free_ptr]
	xor eax, eax
	add rsp, 1384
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
	.size websocket_tunnel_thread, . - websocket_tunnel_thread
.endif

// Sends a last realtime packet and clears the realtime state.
.ifndef FROM_C_leave_realtime_session
	.section .text.leave_realtime_session,"ax",@progbits
	.globl leave_realtime_session
	.type leave_realtime_session,@function
leave_realtime_session:
	cmp dword ptr [rip + clock_sample_table], 0
	je .L5c694
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov r14d, dword ptr [rip + realtime_leave_state]
	mov rbx, rdi
	cmp r14d, 1
	ja .L5c558
	lea rdi, [rip + keepalive_packet_buffer]
	mov edx, 13464
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov byte ptr [rip + data_4173c64], 9
	cmp r14d, 1
	jne .L5c50e
	call build_keepalive_packet
.L5c50e:
	lea rdi, [rip + realtime_send_buffer]
	lea rdx, [rbp - 32]
	mov esi, 1172
	mov dword ptr [rip + realtime_leave_state], 3
	call build_realtime_packet
	test eax, eax
	js .L5c551
	mov rcx, qword ptr [rip + realtime_send_function]
	test rcx, rcx
	je .L5c558
	mov rdi, qword ptr [rip + realtime_send_context]
	lea rsi, [rip + realtime_send_buffer]
	mov edx, eax
	call rcx
	jmp .L5c558
.L5c551:
	inc qword ptr [rip + realtime_change_count]
.L5c558:
	lea rdi, [rip + aRvLeftS]
	mov rsi, rbx
	xor eax, eax
	call log_printf
	vxorps xmm0, xmm0, xmm0
	xor edi, edi
	xor esi, esi
	mov qword ptr [rip + realtime_event_ring_positions], 0
	mov dword ptr [rip + clock_sample_table], 0
	vmovups ymmword ptr [rip + realtime_event_stats_a], ymm0
	vmovups ymmword ptr [rip + realtime_event_stats_b], ymm0
	vmovups ymmword ptr [rip + realtime_event_stats_c], ymm0
	vmovups ymmword ptr [rip + online_client_block_3566050], ymm0
	vmovups ymmword ptr [rip + online_client_block_3566070], ymm0
	vmovups ymmword ptr [rip + online_client_block_3566090], ymm0
	vmovups ymmword ptr [rip + online_client_block_35660b0], ymm0
	vmovups ymmword ptr [rip + online_client_block_35660d0], ymm0
	vmovups ymmword ptr [rip + realtime_event_counters], ymm0
	vmovups ymmword ptr [rip + online_client_block_3566110], ymm0
	vzeroupper
	call queue_realtime_state_notice
	lea rdi, [rip + realtime_player_table]
	mov edx, 2560
	xor esi, esi
	mov dword ptr [rip + data_411fd34], 0
	mov byte ptr [rip + realtime_session_state], 0
	call qword ptr [rip + memset_ptr]
	mov dword ptr [rip + online_client_int_41a3e78], 0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rip + menu_event_read_position], 0
	mov rdi, qword ptr [rip + realtime_leave_value]
	vmovups ymmword ptr [rip + online_client_block_3566148], ymm0
	vmovups ymmword ptr [rip + online_client_data_3566168], ymm0
	vmovups ymmword ptr [rip + online_client_block_3566188], ymm0
	vmovups ymmword ptr [rip + online_client_block_35661a8], ymm0
	vmovups ymmword ptr [rip + online_client_block_35661c8], ymm0
	vmovups ymmword ptr [rip + online_client_block_35661e8], ymm0
	vmovups ymmword ptr [rip + online_client_block_3566208], ymm0
	vmovups ymmword ptr [rip + online_client_block_3566228], ymm0
	vmovups ymmword ptr [rip + online_client_block_3566248], ymm0
	vmovups ymmword ptr [rip + online_client_block_3566268], ymm0
	test rdi, rdi
	je .L5c68c
	vzeroupper
	call qword ptr [rip + fclose_ptr]
	mov qword ptr [rip + realtime_leave_value], 0
.L5c68c:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
.L5c694:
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
	.size leave_realtime_session, . - leave_realtime_session
.endif

// Sets the realtime connection state and posts a notice to the menu.
.ifndef FROM_C_queue_realtime_state_notice
	.section .text.queue_realtime_state_notice,"ax",@progbits
	.globl queue_realtime_state_notice
	.type queue_realtime_state_notice,@function
queue_realtime_state_notice:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	xor eax, eax
	test edi, edi
	mov byte ptr [rbp - 28], dil
	mov byte ptr [rbp - 27], sil
	mov word ptr [rbp - 26], 0
	sete al
	cmove esi, edi
	add eax, 3
	mov dword ptr [rip + data_411fd34], eax
	mov byte ptr [rip + data_411fd39], sil
	mov byte ptr [rip + realtime_session_state], 0
	cmp byte ptr [rip + realtime_local_slot], 0
	je .L5c740
	lea rdi, [rip + realtime_event_ring_head]
	mov esi, 13
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	mov byte ptr [rip + realtime_local_slot], 0
	mov dword ptr [rip + is_realtime_roster_changed], 1
	mov dword ptr [rip + realtime_pending_notice_count], 0
	call drain_shared_ring
	cmp dword ptr [rip + realtime_player_count], 0
	je .L5c740
	movzx esi, byte ptr [rip + realtime_local_slot]
	mov edi, 12
	xor edx, edx
	xor ecx, ecx
	call push_shared_ring_record
	mov dword ptr [rip + is_realtime_roster_changed], 0
.L5c740:
	lea rdi, [rip + realtime_event_ring_head]
	mov esi, 67
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	call drain_shared_ring
	mov byte ptr [rip + realtime_player_table_dirty], 0
	mov byte ptr [rip + byte_417c858], 0
	mov byte ptr [rip + byte_417dc78], 0
	mov byte ptr [rip + byte_417f098], 0
	mov byte ptr [rip + byte_41804b8], 0
	mov byte ptr [rip + byte_41818d8], 0
	mov byte ptr [rip + byte_4182cf8], 0
	mov byte ptr [rip + byte_4184118], 0
	mov byte ptr [rip + byte_4185538], 0
	mov byte ptr [rip + byte_4186958], 0
	mov byte ptr [rip + byte_4187d78], 0
	mov byte ptr [rip + byte_4189198], 0
	mov byte ptr [rip + byte_418a5b8], 0
	mov byte ptr [rip + byte_418b9d8], 0
	mov byte ptr [rip + byte_418cdf8], 0
	mov byte ptr [rip + byte_418e218], 0
	mov byte ptr [rip + byte_418f638], 0
	mov byte ptr [rip + byte_4190a58], 0
	mov byte ptr [rip + byte_4191e78], 0
	mov byte ptr [rip + byte_4193298], 0
	mov byte ptr [rip + byte_41946b8], 0
	mov byte ptr [rip + byte_4195ad8], 0
	mov byte ptr [rip + byte_4196ef8], 0
	mov byte ptr [rip + byte_4198318], 0
	mov byte ptr [rip + byte_4199738], 0
	mov byte ptr [rip + byte_419ab58], 0
	mov byte ptr [rip + byte_419bf78], 0
	mov byte ptr [rip + byte_419d398], 0
	mov byte ptr [rip + byte_419e7b8], 0
	mov byte ptr [rip + byte_419fbd8], 0
	mov byte ptr [rip + byte_41a0ff8], 0
	mov byte ptr [rip + byte_41a2418], 0
	xor eax, eax
	mov ebx, dword ptr [rip + realtime_event_ring_head]
	mov qword ptr [rbp - 36], 4259852
	cmp byte ptr [rip + realtime_marker_count], 0
	mov ecx, ebx
	setne al
	or dword ptr [rip + has_realtime_markers], eax
	mov eax, dword ptr [rip + realtime_event_ring_positions]
	mov byte ptr [rip + realtime_marker_count], 0
	mov byte ptr [rip + online_page_notice_kind], 0
	sub ecx, eax
	add ecx, dword ptr [rip + data_3565fe8]
	cmp ecx, 15
	ja .L5c886
	inc dword ptr [rip + realtime_dropped_event_count]
	jmp .L5c91d
.L5c886:
	lea edi, [rbx - 1]
	mov r14d, 8
	mov r15, qword ptr [rip + memcpy_ptr]
	lea rsi, [rbp - 36]
	and edi, eax
	sub ebx, edi
	cmp ebx, 8
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data]
	mov rdx, rbx
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 36]
	mov rdx, r14
	call r15
	mov eax, dword ptr [rip + realtime_event_ring_positions]
	mov ebx, dword ptr [rip + realtime_event_ring_head]
	mov r14d, 4
	lea rsi, [rbp - 28]
	add eax, 8
	lea edi, [rbx - 1]
	and edi, eax
	sub ebx, edi
	cmp ebx, 4
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data]
	mov rdx, rbx
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 28]
	mov rdx, r14
	call r15
	add dword ptr [rip + realtime_event_ring_positions], 16
	inc dword ptr [rip + online_client_data_35660f4]
.L5c91d:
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
	.size queue_realtime_state_notice, . - queue_realtime_state_notice
.endif

// Reads records of one type from a ring buffer and hands each to a handler.
.ifndef FROM_C_drain_shared_ring
	.section .text.drain_shared_ring,"ax",@progbits
	.globl drain_shared_ring
	.type drain_shared_ring,@function
drain_shared_ring:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov eax, dword ptr [rdi + 8]
	mov ebx, dword ptr [rdi + 4]
	mov dword ptr [rbp - 80], r8d
	mov qword ptr [rbp - 96], rcx
	mov qword ptr [rbp - 56], rax
	cmp eax, ebx
	je .L5f5b2
	mov eax, esi
	mov r15d, esi
	mov r12, rdi
	mov qword ptr [rbp - 64], rdi
	cmp dword ptr [rdi + 4*rax + 16], 0
	mov qword ptr [rbp - 72], rax
	je .L5f527
	mov r13, qword ptr [rip + memcpy_ptr]
	mov dword ptr [rbp - 76], 0
	mov qword ptr [rbp - 104], rdx
	mov dword ptr [rbp - 84], r15d
	.byte 0x0f,0x1f,0x40,0x00
.L5f360:
	mov r14d, dword ptr [r12]
	mov rbx, qword ptr [rbp - 56]
	mov eax, 8
	lea r15, [rip + drained_record_header]
	mov rdi, r15
	lea esi, [r14 - 1]
	and esi, ebx
	sub r14d, esi
	cmp r14d, 8
	cmovae r14d, eax
	add rsi, qword ptr [r12 + 336]
	mov rdx, r14
	call r13
	mov rsi, qword ptr [r12 + 336]
	mov edx, 8
	lea rdi, [r15 + r14]
	sub edx, r14d
	call r13
	mov r15d, dword ptr [r12]
	lea eax, [rbx + 8]
	movzx ebx, word ptr [rip + drained_record_header]
	lea rdi, [rip + online_client_data_42b4e58]
	lea esi, [r15 - 1]
	lea r14d, [rbx - 8]
	and esi, eax
	sub r15d, esi
	cmp r15d, r14d
	cmovae r15d, r14d
	add rsi, qword ptr [r12 + 336]
	mov rdx, r15
	call r13
	lea rax, [rip + drained_record_header]
	mov rsi, qword ptr [r12 + 336]
	sub r14d, r15d
	lea rdi, [r15 + rax + 8]
	mov r15d, dword ptr [rbp - 84]
	mov rdx, r14
	call r13
	cmp byte ptr [rip + online_client_byte_42b4e52], r15b
	jne .L5f4e4
	mov r14, qword ptr [rbp - 104]
	lea r13, [rbp - 48]
	test r14, r14
	je .L5f435
	mov rsi, qword ptr [rbp - 96]
	lea rdi, [rip + drained_record_header]
	call r14
	test eax, eax
	je .L5f4e4
.L5f435:
	mov r14d, dword ptr [r12]
	mov rcx, r12
	mov rdi, r13
	mov r13, qword ptr [rip + memcpy_ptr]
	mov eax, 8
	mov rcx, qword ptr [rcx + 336]
	lea r12d, [r14 - 1]
	and r12d, dword ptr [rbp - 56]
	mov qword ptr [rbp - 120], rcx
	sub r14d, r12d
	cmp r14d, 8
	cmovae r14d, eax
	add r12, rcx
	mov rsi, r12
	mov rdx, r14
	call r13
	mov rsi, qword ptr [rbp - 120]
	mov r15d, 8
	lea rdi, [rbp + r14 - 48]
	sub r15d, r14d
	mov qword ptr [rbp - 112], rdi
	mov rdx, r15
	call r13
	movzx eax, byte ptr [rbp - 46]
	test al, al
	je .L5f4d7
	mov rdx, qword ptr [rbp - 64]
	cmp al, 80
	movzx eax, al
	mov ecx, 0
	mov rdi, r12
	lea rsi, [rbp - 48]
	cmovae eax, ecx
	movzx eax, al
	dec dword ptr [rdx + 4*rax + 16]
	mov rdx, r14
	mov byte ptr [rbp - 46], 0
	call r13
	mov rax, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 112]
	mov rdx, r15
	mov rdi, qword ptr [rax + 336]
	call r13
.L5f4d7:
	cmp dword ptr [rbp - 80], 0
	jne .L5f51e
	inc dword ptr [rbp - 76]
	mov r12, qword ptr [rbp - 64]
.L5f4e4:
	mov rax, qword ptr [rbp - 56]
	add ebx, 7
	and ebx, -8
	add eax, ebx
	mov ebx, dword ptr [r12 + 4]
	mov qword ptr [rbp - 56], rax
	cmp eax, ebx
	je .L5f516
	mov rax, qword ptr [rbp - 72]
	mov r13, qword ptr [rip + memcpy_ptr]
	cmp dword ptr [r12 + 4*rax + 16], 0
	jne .L5f360
	jmp .L5f527
.L5f516:
	mov rax, qword ptr [rbp - 56]
	mov ebx, eax
	jmp .L5f527
.L5f51e:
	mov r12, qword ptr [rbp - 64]
	mov ebx, dword ptr [r12 + 4]
.L5f527:
	mov r13d, dword ptr [r12 + 8]
	cmp r13d, ebx
	.byte 0x0f,0x84,0x7d,0x00,0x00,0x00
	mov eax, dword ptr [r12]
	mov r14, qword ptr [r12 + 336]
	mov qword ptr [rbp - 72], rax
	dec eax
	mov dword ptr [rbp - 56], eax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L5f550:
	mov esi, r13d
	and esi, dword ptr [rbp - 56]
	mov r12, qword ptr [rbp - 72]
	mov r15, qword ptr [rip + memcpy_ptr]
	mov eax, 8
	lea rdi, [rbp - 48]
	sub r12d, esi
	cmp r12d, 8
	cmovae r12d, eax
	add rsi, r14
	mov rdx, r12
	call r15
	mov edx, 8
	lea rdi, [rbp + r12 - 48]
	mov rsi, r14
	sub edx, r12d
	mov r12, qword ptr [rbp - 64]
	call r15
	cmp byte ptr [rbp - 46], 0
	jne .L5f5b2
	movzx eax, word ptr [rbp - 48]
	add eax, 7
	and eax, -8
	add r13d, eax
	mov dword ptr [r12 + 8], r13d
	cmp r13d, ebx
	jne .L5f550
.L5f5b2:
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
	.size drain_shared_ring, . - drain_shared_ring
.endif

// Appends a typed record to the ring shared with the menu.
.ifndef FROM_C_push_shared_ring_record
	.section .text.push_shared_ring_record,"ax",@progbits
	.globl push_shared_ring_record
	.type push_shared_ring_record,@function
push_shared_ring_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, edi
	mov r12d, esi
	mov r14d, ecx
	mov ebx, edi
	mov qword ptr [rbp - 56], rdx
	add eax, -6
	mov byte ptr [rbp - 41], r12b
	cmp eax, 61
	ja .L5f76a
	lea rcx, [rip + jpt_5F610]
	mov r15b, 1
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov r13d, 64
	jmp .L5f73e
	movzx esi, bl
	lea rdi, [rip + realtime_event_ring_head]
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	jmp .L5f765
	movzx esi, bl
	lea rdi, [rip + realtime_event_ring_head]
	lea rdx, [rip + match_record_type]
	lea rcx, [rbp - 41]
	mov r8d, 1
	call drain_shared_ring
	movzx r12d, byte ptr [rbp - 41]
	jmp .L5f76a
	mov rcx, qword ptr [rbp - 56]
	lea rdi, [rip + realtime_event_ring_head]
	lea rdx, [rip + match_record_key]
	mov esi, 13
	mov r8d, 1
	call drain_shared_ring
	mov r13d, 128
	jmp .L5f6f4
	mov rax, qword ptr [rbp - 56]
	mov byte ptr [rbp - 45], r12b
	lea rdi, [rip + realtime_event_ring_head]
	lea rdx, [rip + match_record_type_and_slot]
	lea rcx, [rbp - 45]
	mov esi, 22
	movzx eax, byte ptr [rax + 12]
	mov byte ptr [rbp - 44], al
	jmp .L5f75f
	mov rax, qword ptr [rbp - 56]
	mov r13d, 1024
	movzx eax, byte ptr [rax]
	test al, al
	js .L5f6f4
	lea rdi, [rip + realtime_event_ring_head]
	lea rdx, [rip + match_record_type_and_index]
	lea rcx, [rbp - 43]
	mov esi, 24
	mov r8d, 1
	mov byte ptr [rbp - 43], r12b
	mov byte ptr [rbp - 42], al
	call drain_shared_ring
	jmp .L5f6f4
	mov r13d, 16
.L5f6f4:
	xor r15d, r15d
	jmp .L5f73e
	mov r13d, 2048
	jmp .L5f73e
	mov rcx, qword ptr [rbp - 56]
	mov byte ptr [rbp - 48], r12b
	lea rdi, [rip + realtime_event_ring_head]
	lea rdx, [rip + match_record_type_and_key]
	mov esi, 19
	mov r8d, 1
	movzx eax, byte ptr [rcx]
	mov byte ptr [rbp - 47], al
	movzx eax, byte ptr [rcx + 1]
	lea rcx, [rbp - 48]
	mov byte ptr [rbp - 46], al
	call drain_shared_ring
	mov r13d, 256
.L5f73e:
	movzx esi, bl
	lea rax, [rip + realtime_event_ring_head]
	cmp dword ptr [rax + 4*rsi + 16], r13d
	jb .L5f76a
	test r15b, r15b
	jne .L5f7b1
	lea rdi, [rip + realtime_event_ring_head]
	xor edx, edx
	xor ecx, ecx
.L5f75f:
	mov r8d, 1
.L5f765:
	call drain_shared_ring
.L5f76a:
	lea eax, [r14 + 8]
	mov word ptr [rbp - 64], ax
	mov byte ptr [rbp - 62], bl
	mov byte ptr [rbp - 61], r12b
	mov dword ptr [rbp - 60], 0
	cmp r14d, 808
	ja .L5f7b1
	mov r12d, dword ptr [rip + realtime_event_ring_head]
	mov eax, dword ptr [rip + realtime_event_ring_positions]
	lea r15d, [r14 + 15]
	and r15d, 1048568
	mov ecx, r12d
	sub ecx, eax
	add ecx, dword ptr [rip + data_3565fe8]
	cmp ecx, r15d
	jae .L5f7bc
.L5f7b1:
	inc dword ptr [rip + realtime_dropped_event_count]
	jmp .L5f869
.L5f7bc:
	lea edi, [r12 - 1]
	mov r13d, 8
	lea rsi, [rbp - 64]
	and edi, eax
	sub r12d, edi
	cmp r12d, 8
	cmovae r12d, r13d
	add rdi, qword ptr [rip + realtime_event_ring_data]
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rip + memcpy_ptr]
	mov rdi, qword ptr [rip + realtime_event_ring_data]
	sub r13d, r12d
	lea rsi, [rbp + r12 - 64]
	mov rdx, r13
	call rax
	mov eax, dword ptr [rip + realtime_event_ring_positions]
	mov r12d, dword ptr [rip + realtime_event_ring_head]
	mov r13, qword ptr [rbp - 56]
	add eax, 8
	lea edi, [r12 - 1]
	mov rsi, r13
	and edi, eax
	sub r12d, edi
	cmp r12d, r14d
	cmovae r12d, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data]
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov rdi, qword ptr [rip + realtime_event_ring_data]
	add r13, r12
	sub r14d, r12d
	mov rsi, r13
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	movzx eax, bl
	lea rcx, [rip + realtime_event_ring_head]
	add dword ptr [rip + realtime_event_ring_positions], r15d
	inc dword ptr [rcx + 4*rax + 16]
.L5f869:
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
	.size push_shared_ring_record, . - push_shared_ring_record
.endif

// Ring match callback comparing a type byte and a 16 bit key.
.ifndef FROM_C_match_record_type_and_key
	.section .text.match_record_type_and_key,"ax",@progbits
	.globl match_record_type_and_key
	.type match_record_type_and_key,@function
match_record_type_and_key:
	xor eax, eax
	movzx ecx, byte ptr [rdi + 3]
	cmp cl, byte ptr [rsi]
	jne .L5f897
	movzx ecx, word ptr [rsi + 1]
	xor eax, eax
	cmp cx, word ptr [rdi + 8]
	sete al
.L5f897:
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size match_record_type_and_key, . - match_record_type_and_key
.endif

// Ring match callback comparing a 16 bit key.
.ifndef FROM_C_match_record_key
	.section .text.match_record_key,"ax",@progbits
	.globl match_record_key
	.type match_record_key,@function
match_record_key:
	movzx ecx, word ptr [rdi + 8]
	xor eax, eax
	cmp cx, word ptr [rsi]
	sete al
	ret
	int3
	int3
	int3
	.size match_record_key, . - match_record_key
.endif

// Ring match callback comparing a type byte.
.ifndef FROM_C_match_record_type
	.section .text.match_record_type,"ax",@progbits
	.globl match_record_type
	.type match_record_type,@function
match_record_type:
	movzx ecx, byte ptr [rdi + 3]
	xor eax, eax
	cmp cl, byte ptr [rsi]
	sete al
	ret
	int3
	int3
	int3
	int3
	.size match_record_type, . - match_record_type
.endif

// Ring match callback comparing a type byte and the byte at offset 20.
.ifndef FROM_C_match_record_type_and_slot
	.section .text.match_record_type_and_slot,"ax",@progbits
	.globl match_record_type_and_slot
	.type match_record_type_and_slot,@function
match_record_type_and_slot:
	xor eax, eax
	movzx ecx, byte ptr [rdi + 3]
	cmp cl, byte ptr [rsi]
	jne .L5f8d6
	movzx ecx, byte ptr [rdi + 20]
	xor eax, eax
	cmp cl, byte ptr [rsi + 1]
	sete al
.L5f8d6:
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
	.size match_record_type_and_slot, . - match_record_type_and_slot
.endif

// Ring match callback comparing a type byte and the byte at offset 8.
.ifndef FROM_C_match_record_type_and_index
	.section .text.match_record_type_and_index,"ax",@progbits
	.globl match_record_type_and_index
	.type match_record_type_and_index,@function
match_record_type_and_index:
	xor eax, eax
	movzx ecx, byte ptr [rdi + 3]
	cmp cl, byte ptr [rsi]
	jne .L5f8f6
	movzx ecx, byte ptr [rdi + 8]
	xor eax, eax
	cmp cl, byte ptr [rsi + 1]
	sete al
.L5f8f6:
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
	.size match_record_type_and_index, . - match_record_type_and_index
.endif

// Reads the menu's arena address and size from its control page.
.ifndef FROM_C_read_menu_arena_bounds
	.section .text.read_menu_arena_bounds,"ax",@progbits
	.globl read_menu_arena_bounds
	.type read_menu_arena_bounds,@function
read_menu_arena_bounds:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	movabs rax, 627065225248
	je .L5f930
	lea rsi, [rbp - 16]
	mov rdi, rax
	mov edx, 16
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L5f947
.L5f930:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 16]
	mov rsi, rax
	mov ecx, 16
	call read_game_memory
.L5f947:
	xor ecx, ecx
	test eax, eax
	je .L5f954
	mov eax, 4294967295
	jmp .L5f97b
.L5f954:
	mov rax, qword ptr [rbp - 16]
	mov rdx, qword ptr [rbp - 8]
	mov ecx, 0
	mov qword ptr [rip + menu_arena_start_address], rax
	cmp rdx, 16777217
	mov eax, 0
	cmovb rcx, rdx
	adc eax, -1
.L5f97b:
	mov qword ptr [rip + menu_arena_size], rcx
	add rsp, 16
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
	.size read_menu_arena_bounds, . - read_menu_arena_bounds
.endif

// Keeps the last eight delay and time offset samples.
.ifndef FROM_C_record_clock_sample
	.section .text.record_clock_sample,"ax",@progbits
	.globl record_clock_sample
	.type record_clock_sample,@function
record_clock_sample:
	sub rdx, rdi
	jb .L609ef
	mov rax, rdx
	shr rax
	add rdi, rax
	movzx eax, byte ptr [rip + clock_sample_count]
	sub rsi, rdi
	cmp rax, 8
	jne .L609be
	movzx eax, byte ptr [rip + clock_sample_index]
	lea rcx, [rip + clock_sample_table]
	lea edi, [rax + 1]
	shl eax, 4
	and dil, 7
	mov qword ptr [rax + rcx + 343720], rdx
	mov qword ptr [rax + rcx + 343728], rsi
	mov byte ptr [rip + clock_sample_index], dil
	ret
.L609be:
	movzx edi, byte ptr [rip + clock_sample_index]
	lea r8d, [rax + 1]
	lea rcx, [rip + clock_sample_table]
	mov byte ptr [rip + clock_sample_count], r8b
	add eax, edi
	and eax, 7
	shl eax, 4
	mov qword ptr [rax + rcx + 343720], rdx
	mov qword ptr [rax + rcx + 343728], rsi
.L609ef:
	ret
	.size record_clock_sample, . - record_clock_sample
.endif

// Unsure: scans waiting reliable events and counts certain kinds up to a limit.
.ifndef FROM_C_check_reliable_queue_room
	.section .text.check_reliable_queue_room,"ax",@progbits
	.globl check_reliable_queue_room
	.type check_reliable_queue_room,@function
check_reliable_queue_room:
	movzx eax, word ptr [rip + reliable_next_sequence]
	test ax, ax
	je .L60bb0
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movzx ebx, word ptr [rip + online_client_short_412070e]
	movzx ecx, byte ptr [rip + reliable_queue_head]
	lea r15, [rip + clock_sample_table]
	mov r13d, 3409096
	jmp .L60ab7
.L60a2e:
	cmp ecx, 7
	ja .L60ba2
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L60a40:
	dec eax
	lea rdi, [rip + reliable_queue_tail]
	lea rsi, [rip + online_client_data_4121c76]
	movzx edx, ax
	mov word ptr [rip + reliable_next_sequence], ax
	add edx, edx
	call qword ptr [rip + memmove_ptr]
	lea edx, [rbx + 1]
	lea ecx, [r12 + 1]
	mov word ptr [r15 + 2*r12 + 7674], r14w
	mov byte ptr [r12 + r15 + 7770], 0
	mov qword ptr [r15 + 8*r12 + 7800], 0
	mov word ptr [rip + online_client_short_412070e], dx
	mov byte ptr [rip + reliable_queue_head], cl
	mov word ptr [r15 + 2*r12 + 7722], bx
	inc qword ptr [rip + online_client_long_4173bb0]
	mov ebx, edx
	movzx eax, word ptr [rip + reliable_next_sequence]
	test ax, ax
	je .L60ba2
.L60ab7:
	movzx r12d, cl
	xor ecx, ecx
	cmp qword ptr [rip + reliable_queue_extra], 0
	setne cl
	shl ecx, 4
	or ecx, 8
	cmp ecx, r12d
	jbe .L60ba2
	test r12, r12
	je .L60aef
	mov ecx, ebx
	sub cx, word ptr [rip + online_client_short_4121b5a]
	cmp cx, 23
	ja .L60ba2
.L60aef:
	movzx r14d, word ptr [rip + reliable_queue_tail]
	imul rcx, r14, 816
	movzx edx, byte ptr [rcx + r15 + 9688]
	cmp edx, 24
	ja .L60b37
	bt r13d, edx
	jb .L60a40
	cmp edx, 24
	jne .L60b37
	test r12b, r12b
	je .L60a40
	lea rcx, [rcx + r15 + 9688]
	cmp byte ptr [rcx + 9], 0
	jns .L60b40
	jmp .L60a40
.L60b37:
	test r12b, r12b
	je .L60a40
.L60b40:
	xor ecx, ecx
	xor edx, edx
	jmp .L60b5e
.L60b46:
	mov esi, 1
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L60b50:
	add ecx, esi
	inc rdx
	cmp r12, rdx
	je .L60a2e
.L60b5e:
	movzx esi, word ptr [r15 + 2*rdx + 7674]
	imul rdi, rsi, 816
	movzx r8d, byte ptr [rdi + r15 + 9688]
	cmp r8d, 24
	ja .L60b46
	bt r13d, r8d
	mov esi, 0
	jb .L60b50
	cmp r8d, 24
	jne .L60b46
	lea rdi, [rdi + r15 + 9688]
	xor esi, esi
	cmp byte ptr [rdi + 9], 0
	setns sil
	jmp .L60b50
.L60ba2:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L60bb0:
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
	.size check_reliable_queue_room, . - check_reliable_queue_room
.endif

// Returns the game color name closest to an RGB value.
.ifndef FROM_C_pick_game_color_name
	.section .text.pick_game_color_name,"ax",@progbits
	.globl pick_game_color_name
	.type pick_game_color_name,@function
pick_game_color_name:
	mov edx, edi
	mov esi, edi
	vmovd xmm0, edi
	movzx eax, dl
	shr esi, 16
	movzx ecx, dh
	lea r8d, [rax - 205]
	lea edx, [rsi - 32]
	lea edi, [rcx - 153]
	vmovd xmm1, ecx
	lea r9d, [rax - 149]
	vmovd xmm2, eax
	lea r10d, [rax - 136]
	imul r8d, r8d
	imul edx, edx
	imul edi, edi
	imul r9d, r9d
	vpbroadcastd xmm0, xmm0
	vpsrld xmm0, xmm0, 16
	vpaddd xmm0, xmm0, xmmword ptr [rip + online_client_block_ab5b60]
	vpbroadcastd xmm1, xmm1
	vpaddd xmm1, xmm1, xmmword ptr [rip + online_client_block_ab8fb0]
	vpbroadcastd xmm2, xmm2
	vpaddd xmm2, xmm2, xmmword ptr [rip + online_client_block_ab8040]
	lea r8d, [r8 + 2*r8]
	lea r9d, [r9 + 2*r9]
	lea edx, [r8 + 2*rdx]
	lea r8d, [rcx - 221]
	lea edx, [rdx + 4*rdi]
	lea edi, [rsi - 122]
	imul r8d, r8d
	imul edi, edi
	lea edi, [r9 + 2*rdi]
	lea r9d, [rcx - 136]
	vpmulld xmm0, xmm0, xmm0
	lea edi, [rdi + 4*r8]
	xor r8d, r8d
	vpmulld xmm1, xmm1, xmm1
	cmp edi, edx
	cmovb edx, edi
	setb r8b
	lea edi, [rsi - 136]
	imul r10d, r10d
	imul r9d, r9d
	imul edi, edi
	vpaddd xmm0, xmm0, xmm0
	vpslld xmm1, xmm1, 2
	lea r10d, [r10 + 2*r10]
	vpaddd xmm0, xmm0, xmm1
	vpmulld xmm1, xmm2, xmm2
	lea edi, [r10 + 2*rdi]
	lea edi, [rdi + 4*r9]
	lea r9d, [rax - 144]
	cmp edi, edx
	cmovb edx, edi
	mov edi, 2
	vpaddd xmm2, xmm1, xmm1
	cmovae rdi, r8
	add esi, 4294967050
	imul r9d, r9d
	lea r8d, [rcx - 169]
	vpaddd xmm1, xmm1, xmm2
	imul esi, esi
	imul r8d, r8d
	vpaddd xmm0, xmm1, xmm0
	vpextrd eax, xmm0, 3
	vpextrd ecx, xmm0, 2
	lea r9d, [r9 + 2*r9]
	lea esi, [r9 + 2*rsi]
	lea r8d, [rsi + 4*r8]
	mov esi, 3
	cmp r8d, edx
	cmovb edx, r8d
	cmovae rsi, rdi
	vpextrd edi, xmm0, 1
	cmp eax, edx
	cmovae eax, edx
	cmp ecx, eax
	cmovae ecx, eax
	cmp edi, ecx
	cmovae edi, ecx
	vmovd xmm1, edi
	vpinsrd xmm1, xmm1, ecx, 1
	mov ecx, 4
	vpinsrd xmm1, xmm1, eax, 2
	vpinsrd xmm1, xmm1, edx, 3
	mov edx, 5
	vpmaxud xmm1, xmm0, xmm1
	vpcmpeqd xmm0, xmm0, xmm1
	vmovmskps eax, xmm0
	xor eax, 15
	test al, 8
	cmove rcx, rsi
	test al, 4
	cmove rdx, rcx
	test al, 2
	mov ecx, 6
	cmove rcx, rdx
	test al, 1
	mov eax, 7
	cmove rax, rcx
	lea rcx, [rip + online_client_data_b06080]
	lea rax, [rax + 2*rax]
	lea rax, [rcx + 4*rax + 4]
	ret
	int3
	int3
	.size pick_game_color_name, . - pick_game_color_name
.endif

// Sets the status text and queues a notification for the menu.
.ifndef FROM_C_show_online_notice
	.section .text.show_online_notice,"ax",@progbits
	.globl show_online_notice
	.type show_online_notice,@function
show_online_notice:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	lea rdi, [rip + online_status_text]
	lea rdx, [rip + aS]
	mov esi, 96
	xor eax, eax
	mov rcx, rbx
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rip + aVi2getherS]
	mov rsi, rbx
	xor eax, eax
	mov byte ptr [rip + online_status_revision], 0
	call log_printf
	movzx eax, byte ptr [rip + online_menu_revision]
	mov ecx, 1
	inc al
	movzx eax, al
	cmovne ecx, eax
	cmp qword ptr [rip + voice_talk_record], 0
	mov byte ptr [rip + online_menu_revision], cl
	mov byte ptr [rip + online_status_revision], cl
	je .L61649
	cmp dword ptr [rip + notice_setting_value], 0
	je .L61649
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L61649:
	mov eax, dword ptr [rip + notice_queue_read_count]
	mov ecx, dword ptr [rip + notice_queue_write_count]
	mov edx, eax
	sub edx, ecx
	cmp edx, 6
	jb .L61666
	inc ecx
	mov dword ptr [rip + notice_queue_write_count], ecx
.L61666:
	mov ecx, eax
	mov edx, 2863311531
	lea rsi, [rip + online_notice_queue]
	imul rdx, rcx
	mov ecx, eax
	inc eax
	shr rdx, 34
	add edx, edx
	lea edx, [rdx + 2*rdx]
	sub ecx, edx
	mov byte ptr [rcx + rsi + 1536], 0
	mov dword ptr [rip + notice_queue_read_count], eax
	shl ecx, 8
	movabs rax, 4992332843464149334
	mov qword ptr [rcx + rsi], rax
	mov eax, 2166136261
	mov dword ptr [rcx + rsi + 8], 2112082
	test rbx, rbx
	je .L616e5
	movzx edx, byte ptr [rbx]
	test dl, dl
	je .L616e5
	lea rdi, [rbx + 1]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L616d0:
	movzx edx, dl
	xor edx, eax
	imul eax, edx, 16777619
	movzx edx, byte ptr [rdi]
	inc rdi
	test dl, dl
	jne .L616d0
.L616e5:
	add rsi, rcx
	cmp byte ptr [rip + notice_display_mode], 1
	jne .L61709
	mov edi, dword ptr [rip + notice_record]
	lea ecx, [rdi - 131072]
	cmp ecx, 4294836225
	jae .L617b3
.L61709:
	movzx edi, byte ptr [rbx]
	lea rax, [rsi + 11]
	test dil, dil
	je .L6179c
	mov ecx, 11
	xor edx, edx
.L61720:
	test edx, edx
	setne r8b
	cmp dil, 37
	setne r9b
	or r9b, r8b
	jne .L61750
	cmp byte ptr [rbx + 1], 115
	jne .L61750
	inc rbx
	mov edx, 1
	jmp .L61756
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L61750:
	inc rcx
	mov byte ptr [rax], dil
.L61756:
	movzx edi, byte ptr [rbx + 1]
	lea rax, [rsi + rcx]
	test dil, dil
	je .L6176c
	inc rbx
	cmp rcx, 111
	jl .L61720
.L6176c:
	cmp rcx, 111
	jb .L6179c
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L61780:
	cmp rax, rsi
	jbe .L6179c
	movzx ecx, byte ptr [rax - 1]
	dec rax
	cmp cl, -64
	jl .L61780
	lea rdx, [rax + 1]
	cmp cl, -64
	cmovb rax, rdx
.L6179c:
	mov byte ptr [rax], 0
	lea rdi, [rip + aVi2getherNotif]
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	jmp log_printf
.L617b3:
	xor edx, edx
	lea rcx, [rip + notice_record]
	jmp .L617d4
	.byte 0x66,0x90
.L617c0:
	mov edx, r8d
	mov r8d, edi
	inc edx
.L617c8:
	mov edi, r8d
	cmp edx, r8d
	jae .L61709
.L617d4:
	lea r8d, [rdi + rdx]
	shr r8d
	lea r9d, [8*r8]
	cmp dword ptr [r9 + rcx + 8], eax
	jb .L617c0
	ja .L617c8
	mov eax, dword ptr [r9 + rcx + 12]
	cmp rax, 1048574
	ja .L61709
	cmp byte ptr [rax + rcx], 0
	lea rdx, [rcx + rax]
	cmovne rbx, rdx
	jmp .L61709
	int3
	int3
	.size show_online_notice, . - show_online_notice
.endif

// Leaves the session, closes the connection and publishes the final status.
.ifndef FROM_C_shutdown_online_client
	.section .text.shutdown_online_client,"ax",@progbits
	.globl shutdown_online_client
	.type shutdown_online_client,@function
shutdown_online_client:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rbx, rdi
	lea rsi, [rbp - 24]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	imul rax, qword ptr [rbp - 24], 1000
	movabs rdx, 4835703278458516699
	mulx rdx, rdx, qword ptr [rbp - 16]
	mov qword ptr [rip + rejoin_deadline_at], 0
	and byte ptr [rip + data_36c1306], -33
	cmp dword ptr [rip + online_server_socket], 0
	js .L6189e
	cmp dword ptr [rip + online_session_status], 0
	je .L61878
	shr rdx, 18
	mov rdi, rbx
	xor esi, esi
	add rdx, rax
	call leave_online_session
.L61878:
	call close_online_connection
	movzx eax, byte ptr [rip + session_phase]
	mov esi, 3
	add al, -7
	cmp al, -2
	sbb edi, edi
	call finish_session_rejoin
	call build_online_status_block
	call publish_online_status
.L6189e:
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
	int3
	int3
	int3
	int3
	.size shutdown_online_client, . - shutdown_online_client
.endif

// Resolves the server, opens the socket and prepares the key exchange.
.ifndef FROM_C_open_online_connection
	.section .text.open_online_connection,"ax",@progbits
	.globl open_online_connection
	.type open_online_connection,@function
open_online_connection:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 152
	cmp dword ptr [rip + online_server_socket], 0
	mov rbx, rdi
	js .L61c36
.L618d0:
	movabs r14, 158913789953
	lea rdx, [rip + online_session_private_key]
	lea rdi, [rbp - 128]
	lea rcx, [rbp - 64]
	mov esi, 2
	xor r8d, r8d
	xor r9d, r9d
	mov qword ptr [rbp - 64], 32
	mov qword ptr [rbp - 128], r14
	call qword ptr [rip + sysctl_ptr]
	mov ecx, eax
	mov eax, 13
	test ecx, ecx
	jne .L61ed1
	cmp qword ptr [rbp - 64], 32
	jne .L61ed1
	lea rdi, [rbp - 128]
	lea rdx, [rbp - 140]
	lea rcx, [rbp - 64]
	mov esi, 2
	xor r8d, r8d
	xor r9d, r9d
	mov qword ptr [rbp - 128], r14
	mov qword ptr [rbp - 64], 4
	call qword ptr [rip + sysctl_ptr]
	test eax, eax
	jne .L61e24
	cmp qword ptr [rbp - 64], 4
	jne .L61e24
	lea r14, [rip + online_session_private_key]
	lea rdx, [rip + data_b02ad0]
	lea rdi, [rbp - 176]
	mov rsi, r14
	call x25519_scalar_multiply
	lea rdx, [rip + online_account_key]
	lea rdi, [rbp - 64]
	mov rsi, r14
	call x25519_scalar_multiply
	test eax, eax
	mov eax, 13
	jne .L61ed1
	mov al, 49
	mov ecx, 3
	xor edx, edx
	lea rsi, [rip + online_client_data_aeb820]
	lea rdi, [rip + online_client_data_aea2a0]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L619c0:
	movzx r9d, byte ptr [rdx + rsi]
	mov r8d, ecx
	add rcx, 7
	and r8d, 31
	xor r9b, al
	xor r9b, byte ptr [r8 + rdi]
	add al, 93
	xor byte ptr [rbp + rdx - 64], r9b
	inc rdx
	cmp rdx, 32
	jne .L619c0
	lea rcx, [rip + aLo1SrvChan]
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 64]
	xor edx, edx
	xor r14d, r14d
	call chacha20_block
	vmovups ymm0, ymmword ptr [rbp - 128]
	vmovups ymm1, ymmword ptr [rbp - 96]
	mov rdi, rbx
	vmovups ymmword ptr [rip + online_send_key], ymm0
	vmovups ymmword ptr [rip + online_receive_key], ymm1
	mov byte ptr [rbp - 128], 0
	mov byte ptr [rbp - 127], 0
	mov byte ptr [rbp - 126], 0
	mov byte ptr [rbp - 125], 0
	mov byte ptr [rbp - 124], 0
	mov byte ptr [rbp - 123], 0
	mov byte ptr [rbp - 122], 0
	mov byte ptr [rbp - 121], 0
	mov byte ptr [rbp - 120], 0
	mov byte ptr [rbp - 119], 0
	mov byte ptr [rbp - 118], 0
	mov byte ptr [rbp - 117], 0
	mov byte ptr [rbp - 116], 0
	mov byte ptr [rbp - 115], 0
	mov byte ptr [rbp - 114], 0
	mov byte ptr [rbp - 113], 0
	mov byte ptr [rbp - 112], 0
	mov byte ptr [rbp - 111], 0
	mov byte ptr [rbp - 110], 0
	mov byte ptr [rbp - 109], 0
	mov byte ptr [rbp - 108], 0
	mov byte ptr [rbp - 107], 0
	mov byte ptr [rbp - 106], 0
	mov byte ptr [rbp - 105], 0
	mov byte ptr [rbp - 104], 0
	mov byte ptr [rbp - 103], 0
	mov byte ptr [rbp - 102], 0
	mov byte ptr [rbp - 101], 0
	mov byte ptr [rbp - 100], 0
	mov byte ptr [rbp - 99], 0
	mov byte ptr [rbp - 98], 0
	mov byte ptr [rbp - 97], 0
	mov byte ptr [rbp - 96], 0
	mov byte ptr [rbp - 95], 0
	mov byte ptr [rbp - 94], 0
	mov byte ptr [rbp - 93], 0
	mov byte ptr [rbp - 92], 0
	mov byte ptr [rbp - 91], 0
	mov byte ptr [rbp - 90], 0
	mov byte ptr [rbp - 89], 0
	mov byte ptr [rbp - 88], 0
	mov byte ptr [rbp - 87], 0
	mov byte ptr [rbp - 86], 0
	mov byte ptr [rbp - 85], 0
	mov byte ptr [rbp - 84], 0
	mov byte ptr [rbp - 83], 0
	mov byte ptr [rbp - 82], 0
	mov byte ptr [rbp - 81], 0
	mov byte ptr [rbp - 80], 0
	mov byte ptr [rbp - 79], 0
	mov byte ptr [rbp - 78], 0
	mov byte ptr [rbp - 77], 0
	mov byte ptr [rbp - 76], 0
	mov byte ptr [rbp - 75], 0
	mov byte ptr [rbp - 74], 0
	mov byte ptr [rbp - 73], 0
	mov byte ptr [rbp - 72], 0
	mov byte ptr [rbp - 71], 0
	mov byte ptr [rbp - 70], 0
	mov byte ptr [rbp - 69], 0
	mov byte ptr [rbp - 68], 0
	mov byte ptr [rbp - 67], 0
	mov byte ptr [rbp - 66], 0
	mov byte ptr [rbp - 65], 0
	mov byte ptr [rbp - 64], 0
	mov byte ptr [rbp - 63], 0
	mov byte ptr [rbp - 62], 0
	mov byte ptr [rbp - 61], 0
	mov byte ptr [rbp - 60], 0
	mov byte ptr [rbp - 59], 0
	mov byte ptr [rbp - 58], 0
	mov byte ptr [rbp - 57], 0
	mov byte ptr [rbp - 56], 0
	mov byte ptr [rbp - 55], 0
	mov byte ptr [rbp - 54], 0
	mov byte ptr [rbp - 53], 0
	mov byte ptr [rbp - 52], 0
	mov byte ptr [rbp - 51], 0
	mov byte ptr [rbp - 50], 0
	mov byte ptr [rbp - 49], 0
	mov byte ptr [rbp - 48], 0
	mov byte ptr [rbp - 47], 0
	mov byte ptr [rbp - 46], 0
	mov byte ptr [rbp - 45], 0
	mov byte ptr [rbp - 44], 0
	mov byte ptr [rbp - 43], 0
	mov byte ptr [rbp - 42], 0
	mov byte ptr [rbp - 41], 0
	mov byte ptr [rbp - 40], 0
	mov byte ptr [rbp - 39], 0
	mov byte ptr [rbp - 38], 0
	mov byte ptr [rbp - 37], 0
	mov byte ptr [rbp - 36], 0
	mov byte ptr [rbp - 35], 0
	mov byte ptr [rbp - 34], 0
	mov byte ptr [rbp - 33], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + online_connect_packet], ymm0
	vmovups ymmword ptr [rip + online_client_block_36c15bc], ymm0
	vmovups ymmword ptr [rip + online_client_data_36c159c], ymm0
	vmovups ymm0, ymmword ptr [rbp - 176]
	mov eax, dword ptr [rbp - 140]
	mov word ptr [rip + online_connect_packet], 769
	mov byte ptr [rip + online_client_data_36c157e], 1
	mov dword ptr [rip + online_client_data_36c1580], eax
	vmovups ymmword ptr [rip + online_client_data_36c1584], ymm0
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rip + is_online_connected], 1
	vmovups xmmword ptr [rip + online_receive_window], xmm0
	mov dword ptr [rip + online_missed_reply_count], 0
	mov byte ptr [rip + data_36c1541], 0
	mov byte ptr [rip + online_socket_error_count], 0
	mov qword ptr [rip + online_session_id], 0
	vzeroupper
	call send_connect_request
	test eax, eax
	mov eax, 12
	cmovne eax, r14d
	jmp .L61ed1
.L61c36:
	vxorps xmm0, xmm0, xmm0
	movabs rax, 8589934594
	lea rdx, [rip + aD_0]
	lea rdi, [rbp - 140]
	mov esi, 8
	mov ecx, 30227
	mov qword ptr [rbp - 176], 0
	vmovups ymmword ptr [rbp - 128], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	mov qword ptr [rbp - 124], rax
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	cmp qword ptr [rip + rejoin_deadline_at], 0
	setne al
	cmp word ptr [rip + tunnel_server_port], 0
	setne r14b
	and r14b, al
	cmp dword ptr [rip + has_server_value_changed], 0
	setne al
	or al, r14b
	mov eax, 1
	jne .L61ccd
	lea rdi, [rip + aWanda227Mikrus]
	lea rsi, [rbp - 140]
	lea rdx, [rbp - 128]
	lea rcx, [rbp - 176]
	.byte 0x67,0xe8,0x03,0x1f,0x01,0x00
.L61ccd:
	test r14b, r14b
	je .L61da1
.L61cd6:
	mov edi, 2
	mov esi, 2
	xor edx, edx
	call qword ptr [rip + socket_ptr]
	mov dword ptr [rip + online_server_socket], eax
	test eax, eax
	js .L61e2e
	lea rcx, [rbp - 132]
	mov edi, eax
	mov esi, 65535
	mov edx, 4098
	mov r8d, 4
	mov dword ptr [rbp - 132], 262144
	call qword ptr [rip + setsockopt_ptr]
	mov edi, dword ptr [rip + online_server_socket]
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 64]
	mov edx, 16
	vmovaps xmmword ptr [rbp - 64], xmm0
	mov byte ptr [rbp - 63], 2
	call qword ptr [rip + bind_ptr]
	test eax, eax
	jne .L61d7c
	mov r14d, dword ptr [rip + online_server_socket]
	mov r15, qword ptr [rip + fcntl_ptr]
	mov esi, 3
	xor edx, edx
	xor eax, eax
	mov edi, r14d
	call r15
	or eax, 4
	mov edi, r14d
	mov esi, 4
	mov edx, eax
	xor eax, eax
	call r15
	test eax, eax
	je .L618d0
.L61d7c:
	call qword ptr [rip + __error_ptr]
	mov esi, dword ptr [rax]
	lea rdi, [rip + aVi2getherBindS]
	xor eax, eax
	call log_printf
	call close_online_connection
	mov eax, 12
	jmp .L61ed1
.L61da1:
	mov rdi, qword ptr [rbp - 176]
	test eax, eax
	sete cl
	test rdi, rdi
	setne dl
	test cl, dl
	je .L61e49
	mov rax, qword ptr [rdi + 32]
	vmovups xmm0, xmmword ptr [rax]
	vmovups xmmword ptr [rip + tunnel_server_address], xmm0
	.byte 0x67,0xe8,0x2f,0x22,0x01,0x00
	mov eax, dword ptr [rip + connect_reply_server_value]
	lea rsi, [rip + a1571805931]
	lea rdx, [rbp - 132]
	mov edi, 2
	mov dword ptr [rip + connect_expected_server_value], eax
	call qword ptr [rip + __inet_pton_ptr]
	cmp eax, 1
	jne .L61cd6
	mov eax, dword ptr [rbp - 132]
	cmp eax, dword ptr [rip + connect_reply_server_value]
	je .L61cd6
	lea rdi, [rip + aVi2getherDnsGa]
	xor eax, eax
	call log_printf
	jmp .L61cd6
.L61e24:
	mov eax, 13
	jmp .L61ed1
.L61e2e:
	call qword ptr [rip + __error_ptr]
	mov esi, dword ptr [rax]
	lea rdi, [rip + aVi2getherSocke]
	xor eax, eax
	call log_printf
	jmp .L61ecc
.L61e49:
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rip + a1571805931]
	lea rdx, [rip + connect_reply_server_value]
	mov edi, 2
	mov r14d, eax
	vmovups xmmword ptr [rip + tunnel_server_address], xmm0
	mov byte ptr [rip + online_client_byte_41b4e21], 2
	mov word ptr [rip + tunnel_server_port], 4982
	call qword ptr [rip + __inet_pton_ptr]
	cmp eax, 1
	jne .L61ecc
	cmp dword ptr [rip + has_server_value_changed], 0
	mov eax, dword ptr [rip + connect_reply_server_value]
	mov dword ptr [rip + connect_expected_server_value], eax
	jne .L61cd6
	mov eax, dword ptr [rip + online_client_int_4408810]
	lea ecx, [rax + 1]
	mov dword ptr [rip + online_client_int_4408810], ecx
	test eax, eax
	jne .L61cd6
	mov esi, r14d
	lea rdi, [rip + aVi2getherDnsFa]
	xor eax, eax
	call log_printf
	jmp .L61cd6
.L61ecc:
	mov eax, 12
.L61ed1:
	add rsp, 152
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size open_online_connection, . - open_online_connection
.endif

// Reads where the menu's realtime shared box is and sets up its rings.
.ifndef FROM_C_locate_realtime_box
	.section .text.locate_realtime_box,"ax",@progbits
	.globl locate_realtime_box
	.type locate_realtime_box,@function
locate_realtime_box:
	push rbp
	mov rbp, rsp
	sub rsp, 672
	mov qword ptr [rbp - 8], 0
	test rdi, rdi
	je .L6223c
	add rdi, 480
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L62252
	lea rsi, [rbp - 8]
	mov edx, 8
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	je .L6226f
.L6223c:
	xor eax, eax
	cmp qword ptr [rip + realtime_box_range], 0
	setne al
.L62249:
	add rsp, 672
	pop rbp
	ret
.L62252:
	mov eax, dword ptr [rip + pid]
	mov rsi, rdi
	lea rdx, [rbp - 8]
	mov ecx, 8
	mov edi, eax
	call read_game_memory
	test eax, eax
	jne .L6223c
.L6226f:
	mov rcx, qword ptr [rbp - 8]
	mov rsi, qword ptr [rip + realtime_box_range]
	mov eax, 1
	test rcx, rcx
	setne dl
	cmp rcx, rsi
	sete dil
	test dl, dil
	jne .L62249
	test rsi, rsi
	je .L622a8
	lea rdi, [rip + aRvBox0xLxGone]
	xor eax, eax
	call log_printf
	mov rcx, qword ptr [rbp - 8]
.L622a8:
	lea rax, [rcx - 65536]
	mov qword ptr [rip + realtime_box_range], 0
	shr rax, 16
	cmp rax, 2147483647
	setae dl
	test cl, 7
	setne sil
	xor eax, eax
	or sil, dl
	jne .L62249
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L622fa
	mov rdi, rcx
	lea rsi, [rbp - 672]
	mov edx, 256
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L62314
.L622fa:
	mov edi, dword ptr [rip + pid]
	mov rsi, rcx
	lea rdx, [rbp - 672]
	mov ecx, 256
	call read_game_memory
.L62314:
	test eax, eax
	mov eax, 0
	jne .L62249
	cmp dword ptr [rbp - 672], 826431058
	jne .L62249
	cmp word ptr [rbp - 668], 4
	jne .L62249
	cmp dword ptr [rbp - 664], 418752
	jne .L62249
	mov eax, 83712
	add rax, qword ptr [rbp - 8]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L62379
	lea rsi, [rbp - 160]
	mov rdi, rax
	mov edx, 128
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L62393
.L62379:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 160]
	mov rsi, rax
	mov ecx, 128
	call read_game_memory
.L62393:
	test eax, eax
	mov eax, 0
	jne .L62249
	mov edi, 132992
	add rdi, qword ptr [rbp - 8]
	lea rsi, [rbp - 416]
	mov edx, 128
	call read_menu_memory
	test eax, eax
	jne .L6242d
	mov edi, 42496
	add rdi, qword ptr [rbp - 8]
	lea rsi, [rbp - 288]
	mov edx, 128
	call read_menu_memory
	test eax, eax
	jne .L6242d
	mov edi, 256
	add rdi, qword ptr [rbp - 8]
	lea rsi, [rbp - 32]
	mov edx, 4
	call read_menu_memory
	test eax, eax
	jne .L6242d
	mov edi, 768
	add rdi, qword ptr [rbp - 8]
	lea rsi, [rbp - 28]
	mov edx, 4
	call read_menu_memory
	test eax, eax
	jne .L6242d
	mov edi, 4096
	add rdi, qword ptr [rbp - 8]
	lea rsi, [rbp - 24]
	mov edx, 4
	call read_menu_memory
	test eax, eax
	je .L62434
.L6242d:
	xor eax, eax
	jmp .L62249
.L62434:
	mov edi, 9728
	add rdi, qword ptr [rbp - 8]
	lea rsi, [rbp - 20]
	mov edx, 4
	call read_menu_memory
	test eax, eax
	mov eax, 0
	jne .L62249
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rip + realtime_box_sequence], 0
	vmovups ymmword ptr [rip + realtime_box_range], ymm0
	vmovups ymmword ptr [rip + realtime_box_header], ymm0
	mov eax, dword ptr [rbp - 96]
	mov dword ptr [rip + online_client_data_36c1980], eax
	mov eax, dword ptr [rbp - 160]
	cmp eax, 49151
	ja .L62499
	test dword ptr [rbp - 160], 7
	je .L624b3
.L62499:
	mov eax, dword ptr [rbp - 96]
	xor ecx, ecx
	cmp eax, 49151
	ja .L624b9
	test dword ptr [rbp - 96], 7
	jne .L624b9
	mov ecx, dword ptr [rbp - 96]
	jmp .L624b9
.L624b3:
	mov ecx, dword ptr [rbp - 160]
.L624b9:
	mov dword ptr [rip + online_client_data_36c1978], ecx
	mov eax, 4294967295
	cmp ecx, dword ptr [rbp - 160]
	cmovne ecx, eax
	mov dword ptr [rip + online_client_data_36c197c], ecx
	xor ecx, ecx
	mov edx, dword ptr [rbp - 352]
	cmp edx, 32767
	ja .L624f5
	test dword ptr [rbp - 352], 7
	jne .L624f5
	mov ecx, dword ptr [rbp - 352]
.L624f5:
	mov dword ptr [rip + online_client_data_36c1988], ecx
	mov dword ptr [rip + online_client_data_36c198c], ecx
	cmp ecx, dword ptr [rbp - 352]
	cmove eax, ecx
	mov dword ptr [rip + realtime_box_header], eax
	mov eax, dword ptr [rbp - 288]
	mov dword ptr [rip + online_client_data_36c1994], eax
	mov eax, dword ptr [rbp - 288]
	sub eax, dword ptr [rbp - 224]
	cmp eax, 513
	jb .L62537
	mov eax, dword ptr [rbp - 288]
	jmp .L6253d
.L62537:
	mov eax, dword ptr [rbp - 224]
.L6253d:
	vmovaps xmm0, xmmword ptr [rbp - 32]
	mov rsi, qword ptr [rbp - 8]
	mov dword ptr [rip + online_client_data_36c1998], eax
	lea rdi, [rip + aRvBoxAt0xLx]
	xor eax, eax
	vmovups xmmword ptr [rip + online_client_data_36c199c], xmm0
	mov qword ptr [rip + realtime_box_range], rsi
	vzeroupper
	call log_printf
	mov eax, 1
	jmp .L62249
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
	.size locate_realtime_box, . - locate_realtime_box
.endif

// Writes changed realtime room settings into the menu's box.
.ifndef FROM_C_publish_realtime_room_info
	.section .text.publish_realtime_room_info,"ax",@progbits
	.globl publish_realtime_room_info
	.type publish_realtime_room_info,@function
publish_realtime_room_info:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 256
	movzx eax, byte ptr [rip + data_411fd34]
	vxorps xmm0, xmm0, xmm0
	mov rbx, rdi
	lea rdi, [rbp - 264]
	vmovups ymmword ptr [rbp - 272], ymm0
	vmovups ymmword ptr [rbp - 48], ymm0
	vmovups ymmword ptr [rbp - 80], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 176], ymm0
	vmovups ymmword ptr [rbp - 208], ymm0
	vmovups ymmword ptr [rbp - 240], ymm0
	mov byte ptr [rbp - 264], al
	movzx eax, byte ptr [rip + data_411fd39]
	mov byte ptr [rbp - 263], al
	movzx eax, byte ptr [rip + realtime_session_state]
	mov byte ptr [rbp - 262], al
	movzx eax, byte ptr [rip + online_client_data_411fd3b]
	mov byte ptr [rbp - 261], al
	mov eax, dword ptr [rip + realtime_player_count]
	test eax, eax
	je .L62617
	mov eax, dword ptr [rip + realtime_local_slot]
.L62617:
	cmp dword ptr [rip + has_realtime_warning], 0
	movzx esi, byte ptr [rip + realtime_room_flags]
	movzx edx, byte ptr [rip + online_client_byte_411fd41]
	mov byte ptr [rbp - 260], al
	movzx r8d, word ptr [rip + realtime_session_seconds]
	movzx r9d, byte ptr [rip + online_client_data_411fd3c]
	mov rax, qword ptr [rip + online_client_long_41b4df8]
	.byte 0xc4,0xe3,0x79,0x04,0x05,0x15,0x22,0x14,0x04,0xe8
	.byte 0xc4,0xe3,0x79,0x04,0x15,0xd3,0x21,0x14,0x04,0xe8
	.byte 0xc4,0xe3,0x79,0x04,0x0d,0xc1,0xfd,0x14,0x04,0xe8
	mov r14d, dword ptr [rip + online_client_int_41b2ac4]
	mov byte ptr [rbp - 259], sil
	movzx esi, byte ptr [rip + is_realtime_room_owner]
	setne byte ptr [rbp - 258]
	mov byte ptr [rbp - 254], dl
	movzx edx, byte ptr [rip + is_realtime_room_locked]
	xor ecx, ecx
	cmp dword ptr [rip + is_realtime_room_active], 0
	mov byte ptr [rbp - 253], sil
	mov esi, dword ptr [rip + realtime_notification_count]
	mov byte ptr [rbp - 184], dl
	mov rdx, qword ptr [rip + online_client_long_41a3e58]
	mov byte ptr [rbp - 257], r9b
	mov word ptr [rbp - 256], r8w
	mov dword ptr [rbp - 252], esi
	lea rsi, [rip + online_client_byte_41b2ac8]
	cmove rdx, rcx
	cmovne rcx, qword ptr [rip + realtime_traffic_totals]
	mov qword ptr [rbp - 248], rdx
	mov edx, 248
	mov qword ptr [rbp - 240], rcx
	mov qword ptr [rbp - 232], rax
	mov eax, dword ptr [rip + int_4120724]
	mov dword ptr [rbp - 188], eax
	mov eax, dword ptr [rip + online_client_data_36c19ac]
	mov dword ptr [rbp - 224], eax
	mov eax, dword ptr [rip + realtime_box_sequence]
	vmovlps qword ptr [rbp - 220], xmm0
	mov dword ptr [rbp - 212], eax
	mov eax, dword ptr [rip + realtime_stats]
	vmovlps qword ptr [rbp - 208], xmm2
	mov dword ptr [rbp - 200], eax
	vmovlps qword ptr [rbp - 196], xmm1
	vzeroupper
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L62760
	mov rax, rbx
	sub rax, qword ptr [rip + room_info_published_at]
	cmp rax, 1000000
	jb .L62809
.L62760:
	inc r14d
	lea rsi, [rip + online_client_data_36c199c]
	lea rdx, [rbp - 272]
	mov edi, 256
	mov ecx, 256
	mov dword ptr [rbp - 268], r14d
	call write_menu_versioned_block
	test eax, eax
	jne .L62809
	vmovups ymm0, ymmword ptr [rbp - 48]
	vmovups ymmword ptr [rip + online_client_block_41b2ba0], ymm0
	vmovups ymm0, ymmword ptr [rbp - 80]
	vmovups ymmword ptr [rip + online_client_block_41b2b80], ymm0
	vmovups ymm0, ymmword ptr [rbp - 112]
	vmovups ymmword ptr [rip + online_client_block_41b2b60], ymm0
	vmovups ymm0, ymmword ptr [rbp - 144]
	vmovups ymmword ptr [rip + online_client_block_41b2b40], ymm0
	vmovups ymm0, ymmword ptr [rbp - 272]
	vmovups ymm1, ymmword ptr [rbp - 240]
	vmovups ymm2, ymmword ptr [rbp - 208]
	vmovups ymm3, ymmword ptr [rbp - 176]
	vmovups ymmword ptr [rip + online_client_block_41b2b20], ymm3
	vmovups ymmword ptr [rip + online_client_block_41b2b00], ymm2
	vmovups ymmword ptr [rip + online_client_block_41b2ae0], ymm1
	vmovups ymmword ptr [rip + published_room_info], ymm0
	mov qword ptr [rip + room_info_published_at], rbx
.L62809:
	add rsp, 256
	pop rbx
	pop r14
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
	.size publish_realtime_room_info, . - publish_realtime_room_info
.endif

// Writes the changed list of nearby players into the menu's box.
.ifndef FROM_C_publish_realtime_players
	.section .text.publish_realtime_players,"ax",@progbits
	.globl publish_realtime_players
	.type publish_realtime_players,@function
publish_realtime_players:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 3112
	lea rdi, [rbp - 3144]
	mov edx, 3088
	xor esi, esi
	xor ebx, ebx
	call qword ptr [rip + memset_ptr]
	lea rsi, [rip + clock_sample_table]
	xor r12d, r12d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L62860:
	mov eax, dword ptr [rbx + rsi + 371976]
	lea ecx, [r12 - 1]
	movzx r12d, r12b
	lea edx, [rax - 1]
	cmp dl, cl
	cmovb r12d, eax
	add rbx, 40
	cmp rbx, 2560
	jne .L62860
	xor r13d, r13d
	lea r14, [rip + online_state_lock]
	mov qword ptr [rbp - 48], 0
	jmp .L628db
.L6289a:
	movzx ecx, word ptr [rsi + rdi + 2]
.L6289f:
	vmovups xmm0, xmmword ptr [r8 + 16]
	mov rax, qword ptr [rbp - 48]
	mov word ptr [r9 + 16], cx
	mov rcx, qword ptr [r8 + 32]
	lea rsi, [rip + clock_sample_table]
	inc al
	mov qword ptr [r9 + 36], rcx
	mov qword ptr [rbp - 48], rax
	vmovups xmmword ptr [r9 + 20], xmm0
	mov byte ptr [r9 + 43], 0
.L628ce:
	inc r13
	cmp r13, 64
	je .L62a38
.L628db:
	lea rax, [r13 + 4*r13]
	movzx r15d, byte ptr [rsi + 8*rax + 371976]
	test r15w, r15w
	je .L628ce
	lea rax, [rsi + 8*rax + 371976]
	mov rdi, r14
	mov qword ptr [rbp - 56], rax
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov ebx, 16777215
	mov eax, 104
	jmp .L6291e
.L62910:
	add rax, 16448
	cmp rax, 526440
	je .L62930
.L6291e:
	cmp word ptr [rax + r14 - 8], r15w
	jne .L62910
	mov ebx, dword ptr [rax + r14]
	jmp .L62910
	.byte 0x0f,0x1f,0x40,0x00
.L62930:
	movzx eax, byte ptr [rbp - 48]
	mov rdi, r14
	lea r15, [rax + 2*rax]
	shl r15d, 4
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov r8, qword ptr [rbp - 56]
	lea rdi, [rbp - 3128]
	movzx eax, byte ptr [r8]
	cmp al, byte ptr [rip + realtime_session_state]
	mov byte ptr [rdi + r15], al
	sete cl
	add cl, cl
	cmp al, r12b
	sete dl
	shl dl, 2
	or dl, cl
	cmp al, byte ptr [rip + realtime_local_slot]
	mov ecx, dword ptr [rip + realtime_player_count]
	sete sil
	shl sil, 3
	test ecx, ecx
	movzx esi, sil
	cmove esi, ecx
	or sil, dl
	mov rdx, r15
	or sil, 1
	cmp byte ptr [r8 + 3], 0
	mov byte ptr [rdi + r15 + 1], sil
	je .L629b0
	movzx ecx, byte ptr [r8 + 1]
	jmp .L629b2
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L629b0:
	xor ecx, ecx
.L629b2:
	add rdx, rdi
	vmovsd xmm0, qword ptr [r8 + 8]
	mov byte ptr [rdx + 2], cl
	movzx ecx, byte ptr [r8 + 2]
	mov r9, rdx
	mov byte ptr [rdx + 3], cl
	movzx ecx, byte ptr [r8 + 4]
	vshufps xmm0, xmm0, xmm0, 225
	mov byte ptr [rdx + 4], cl
	mov ecx, ebx
	vmovlps qword ptr [rdx + 8], xmm0
	shr ecx, 16
	test al, al
	mov byte ptr [rdx + 5], cl
	mov byte ptr [rdx + 6], bh
	mov byte ptr [rdx + 7], bl
	mov edx, dword ptr [rip + session_member_count]
	setne cl
	test edx, edx
	setg sil
	and sil, cl
	mov cx, 65535
	cmp sil, 1
	jne .L6289f
	mov edx, edx
	xor esi, esi
	lea rdi, [rip + session_member_slots]
	shl rdx, 5
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L62a20:
	cmp word ptr [rsi + rdi], ax
	je .L6289a
	add rsi, 32
	cmp rdx, rsi
	jne .L62a20
	jmp .L6289f
.L62a38:
	mov rax, qword ptr [rbp - 48]
	mov ebx, dword ptr [rip + online_client_int_41b2bd0]
	lea rsi, [rip + online_client_data_41b2bcc]
	mov edx, 3084
	lea rdi, [rbp - 3140]
	mov byte ptr [rbp - 3140], al
	mov dword ptr [rbp - 3136], ebx
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L62aad
	inc ebx
	lea rsi, [rip + online_client_data_36c19a0]
	lea rdx, [rbp - 3144]
	mov edi, 768
	mov ecx, 3088
	mov dword ptr [rbp - 3136], ebx
	call write_menu_versioned_block
	test eax, eax
	jne .L62aad
	lea rdi, [rip + online_client_data_41b2bc8]
	lea rsi, [rbp - 3144]
	mov edx, 3088
	call qword ptr [rip + memcpy_ptr]
.L62aad:
	add rsp, 3112
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size publish_realtime_players, . - publish_realtime_players
.endif

// Copies queued event records into the menu's ring in the game.
.ifndef FROM_C_flush_events_to_menu
	.section .text.flush_events_to_menu,"ax",@progbits
	.globl flush_events_to_menu
	.type flush_events_to_menu,@function
flush_events_to_menu:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 840
	mov r15d, dword ptr [rip + data_3565fe8]
	cmp r15d, dword ptr [rip + realtime_event_ring_positions]
	mov rbx, qword ptr [rip + realtime_box_range]
	setne al
	test rbx, rbx
	setne cl
	and cl, al
	cmp cl, 1
	jne .L62f5d
	nop dword ptr [rax]
.L62b00:
	mov r12d, dword ptr [rip + realtime_event_ring_head]
	mov qword ptr [rbp - 64], rbx
	mov r14, qword ptr [rip + realtime_event_ring_data]
	mov r13, qword ptr [rip + memcpy_ptr]
	lea rdi, [rip + outgoing_event_header]
	lea eax, [r12 - 1]
	mov ebx, r12d
	mov esi, eax
	mov dword ptr [rbp - 44], eax
	mov eax, 8
	and esi, r15d
	sub ebx, esi
	cmp ebx, 8
	cmovae ebx, eax
	add rsi, r14
	mov rdx, rbx
	call r13
	mov edx, 8
	lea rax, [rip + outgoing_event_header]
	mov rsi, r14
	lea rdi, [rax + rbx]
	sub edx, ebx
	call r13
	movzx eax, word ptr [rip + outgoing_event_header]
	add r15d, 8
	and r15d, dword ptr [rbp - 44]
	mov rcx, r13
	lea rdi, [rip + online_client_data_4416d38]
	movzx ebx, ax
	sub r12d, r15d
	mov word ptr [rbp - 46], ax
	lea r13d, [rbx - 8]
	cmp r12d, r13d
	cmovae r12d, r13d
	add r15, r14
	mov rsi, r15
	mov rdx, r12
	mov r15, rcx
	call rcx
	mov edx, r13d
	lea rax, [rip + outgoing_event_header]
	mov rsi, r14
	lea rdi, [r12 + rax + 8]
	sub edx, r12d
	call r15
	movzx eax, byte ptr [rip + outgoing_event_type]
	lea r15d, [rbx + 7]
	test al, al
	je .L62eed
	cmp r13d, 808
	ja .L62ed0
	movzx esi, word ptr [rbp - 46]
	movzx ecx, byte ptr [rip + online_client_byte_4416d33]
	mov edx, dword ptr [rip + online_client_data_36c1984]
	lea rdi, [rbp - 872]
	mov r12, rbx
	mov word ptr [rbp - 880], si
	mov byte ptr [rbp - 878], al
	mov byte ptr [rbp - 877], cl
	mov dword ptr [rbp - 876], edx
	mov edx, r13d
	lea rsi, [rip + online_client_data_4416d38]
	call qword ptr [rip + memcpy_ptr]
	lea rdi, [rbp - 880]
	mov esi, 1
	call is_menu_record_size_valid
	test eax, eax
	je .L62ed0
	mov r14d, dword ptr [rip + online_client_data_36c1978]
	mov eax, dword ptr [rip + online_client_data_36c1980]
	mov r13d, r15d
	mov rsi, qword ptr [rbp - 64]
	and r13d, 2040
	cmp r14d, 49152
	setae cl
	cmp eax, 49152
	setae dl
	or dl, cl
	jne .L62c6e
	mov ecx, eax
	or ecx, r14d
	test cl, 7
	je .L62d24
.L62c6e:
	add rsi, 83776
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L62c9e
	mov rdi, rsi
	lea rsi, [rip + online_client_data_36c1980]
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	jne .L62ed0
	jmp .L62cbd
.L62c9e:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + online_client_data_36c1980]
	mov ecx, 4
	call read_game_memory
	test eax, eax
	jne .L62ed0
.L62cbd:
	mov r14d, dword ptr [rip + online_client_data_36c1978]
	cmp r14d, 49151
	ja .L62f50
	mov eax, dword ptr [rip + online_client_data_36c1980]
	cmp eax, 49151
	ja .L62f50
	mov ecx, eax
	or ecx, r14d
	test cl, 7
	jne .L62f50
	sub eax, r14d
	lea ecx, [rax + 49152]
	cmova ecx, eax
	mov eax, 49152
	add ecx, -8
	sub eax, r14d
	cmp eax, r13d
	jae .L62db6
	add eax, r13d
	cmp eax, ecx
	ja .L62f50
	mov rsi, qword ptr [rip + realtime_box_range]
	jmp .L62d4f
.L62d24:
	sub eax, r14d
	lea ecx, [rax + 49152]
	cmova ecx, eax
	mov eax, 49152
	add ecx, -8
	sub eax, r14d
	cmp eax, r13d
	jae .L62dcc
	add eax, r13d
	cmp eax, ecx
	ja .L62c6e
.L62d4f:
	test r14d, r14d
	je .L62e33
	mov eax, 4294950912
	sub eax, r14d
	mov r14d, r14d
	lea rbx, [rsi + r14 + 83840]
	mov esi, 8
	mov word ptr [rbp - 56], ax
	mov word ptr [rbp - 54], 0
	mov dword ptr [rbp - 52], 0
	mov rdi, rbx
	call is_realtime_box_write_allowed
	test eax, eax
	je .L62ddb
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L62e0d
	mov rdi, rbx
	lea rsi, [rbp - 56]
	mov edx, 8
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	jne .L62ed0
	jmp .L62e2c
.L62db6:
	cmp r13d, ecx
	ja .L62f50
	mov rsi, qword ptr [rip + realtime_box_range]
	mov dword ptr [rbp - 44], r13d
	jmp .L62e3a
.L62dcc:
	cmp r13d, ecx
	ja .L62c6e
	mov dword ptr [rbp - 44], r13d
	jmp .L62e3a
.L62ddb:
	mov eax, dword ptr [rip + data_36c19b4]
	lea ecx, [rax + 1]
	mov dword ptr [rip + data_36c19b4], ecx
	test eax, eax
	jne .L62ed0
	add r14, 83840
	lea rdi, [rip + aRvWriteRefused]
	mov edx, 8
	mov rsi, r14
	jmp .L62e9d
.L62e0d:
	mov edi, dword ptr [rip + pid]
	mov rsi, rbx
	lea rdx, [rbp - 56]
	mov ecx, 8
	call write_game_memory
	test eax, eax
	jne .L62ed0
.L62e2c:
	mov rsi, qword ptr [rip + realtime_box_range]
.L62e33:
	mov dword ptr [rbp - 44], r13d
	xor r14d, r14d
.L62e3a:
	mov r13d, r14d
	lea rbx, [rsi + r13 + 83840]
	mov rsi, r12
	mov rdi, rbx
	call is_realtime_box_write_allowed
	test eax, eax
	je .L62e76
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L62ea6
	mov rdi, rbx
	lea rsi, [rbp - 880]
	mov edx, r12d
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L62ebe
.L62e76:
	mov eax, dword ptr [rip + data_36c19b4]
	lea ecx, [rax + 1]
	mov dword ptr [rip + data_36c19b4], ecx
	test eax, eax
	jne .L62ed0
	add r13, 83840
	lea rdi, [rip + aRvWriteRefused]
	mov edx, r12d
	mov rsi, r13
.L62e9d:
	xor eax, eax
	call log_printf
	jmp .L62ed0
.L62ea6:
	mov edi, dword ptr [rip + pid]
	mov rsi, rbx
	lea rdx, [rbp - 880]
	mov ecx, r12d
	call write_game_memory
.L62ebe:
	mov ecx, dword ptr [rbp - 44]
	test eax, eax
	je .L62f1a
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L62ed0:
	movzx eax, byte ptr [rip + outgoing_event_type]
	test rax, rax
	je .L62eed
	lea rcx, [rip + realtime_event_ring_head]
	dec dword ptr [rcx + 4*rax + 16]
	inc dword ptr [rip + realtime_dropped_event_count]
.L62eed:
	and r15d, -8
	add r15d, dword ptr [rip + data_3565fe8]
	mov rbx, qword ptr [rip + realtime_box_range]
	mov dword ptr [rip + data_3565fe8], r15d
	cmp r15d, dword ptr [rip + realtime_event_ring_positions]
	je .L62f5d
	test rbx, rbx
	jne .L62b00
	jmp .L62f5d
.L62f1a:
	add r14d, ecx
	lea rcx, [rip + realtime_event_ring_head]
	mov eax, r14d
	sub eax, 49152
	cmovb eax, r14d
	inc qword ptr [rip + menu_event_totals]
	mov dword ptr [rip + online_client_data_36c1978], eax
	movzx eax, byte ptr [rip + outgoing_event_type]
	inc dword ptr [rip + online_client_data_36c1984]
	dec dword ptr [rcx + 4*rax + 16]
	jmp .L62eed
.L62f50:
	inc dword ptr [rip + online_client_data_36c19ac]
	mov rbx, qword ptr [rip + realtime_box_range]
.L62f5d:
	test rbx, rbx
	je .L62f70
	mov eax, dword ptr [rip + online_client_data_36c1978]
	cmp eax, dword ptr [rip + online_client_data_36c197c]
	jne .L62f82
.L62f70:
	add rsp, 840
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L62f82:
	add rbx, 83712
	mov esi, 4
	mov rdi, rbx
	call is_realtime_box_write_allowed
	test eax, eax
	je .L62fc2
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L62fef
	lea rsi, [rip + online_client_data_36c1978]
	mov rdi, rbx
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	jne .L62f70
	jmp .L63011
.L62fc2:
	mov eax, dword ptr [rip + data_36c19b4]
	lea ecx, [rax + 1]
	mov dword ptr [rip + data_36c19b4], ecx
	test eax, eax
	jne .L62f70
	lea rdi, [rip + aRvWriteRefused]
	mov esi, 83712
	mov edx, 4
	xor eax, eax
	call log_printf
	jmp .L62f70
.L62fef:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + online_client_data_36c1978]
	mov rsi, rbx
	mov ecx, 4
	call write_game_memory
	test eax, eax
	jne .L62f70
.L63011:
	mov eax, dword ptr [rip + online_client_data_36c1978]
	mov dword ptr [rip + online_client_data_36c197c], eax
	jmp .L62f70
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
	.size flush_events_to_menu, . - flush_events_to_menu
.endif

// Takes the menu's outgoing records and handles them by type.
.ifndef FROM_C_read_menu_event_ring
	.section .text.read_menu_event_ring,"ax",@progbits
	.globl read_menu_event_ring
	.type read_menu_event_ring,@function
read_menu_event_ring:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 888
	mov eax, dword ptr [rip + online_client_data_3566140]
	mov r13d, dword ptr [rip + menu_event_read_position]
	mov dword ptr [rbp - 76], esi
	mov dword ptr [rbp - 48], edi
	mov qword ptr [rbp - 64], rax
	cmp eax, r13d
	jne .L63067
	xor eax, eax
	jmp .L6352f
.L63067:
	mov eax, dword ptr [rbp - 48]
	mov r15, qword ptr [rip + memcpy_ptr]
	mov qword ptr [rbp - 104], rax
	xor eax, eax
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L63080:
	mov rcx, qword ptr [rbp - 104]
	lea rdx, [rip + menu_event_ring_header]
	cmp dword ptr [rdx + 4*rcx + 16], 0
	je .L6348e
	mov dword ptr [rbp - 80], r13d
	mov r13d, dword ptr [rip + menu_event_ring_header]
	mov r12, qword ptr [rbp - 64]
	mov dword ptr [rbp - 44], eax
	mov r14, r15
	mov r15, qword ptr [rip + menu_event_ring_data]
	lea rdi, [rip + incoming_event_header]
	lea eax, [r13 - 1]
	mov ebx, r13d
	mov ecx, eax
	mov dword ptr [rbp - 52], eax
	mov eax, 8
	and ecx, r12d
	sub ebx, ecx
	lea rsi, [r15 + rcx]
	mov qword ptr [rbp - 72], rcx
	cmp ebx, 8
	cmovae ebx, eax
	mov rdx, rbx
	call r14
	mov edx, 8
	lea rax, [rip + incoming_event_header]
	mov rsi, r15
	sub edx, ebx
	lea rdi, [rax + rbx]
	mov qword ptr [rbp - 96], rdx
	call r14
	lea esi, [r12 + 8]
	and esi, dword ptr [rbp - 52]
	movzx r14d, word ptr [rip + incoming_event_header]
	lea rdi, [rip + incoming_event_body]
	lea r12d, [r14 - 8]
	sub r13d, esi
	cmp r13d, r12d
	cmovae r13d, r12d
	add rsi, r15
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	lea rax, [rip + incoming_event_header]
	sub r12d, r13d
	mov rsi, r15
	lea rdi, [r13 + rax + 8]
	mov r13, r15
	mov r15, qword ptr [rip + memcpy_ptr]
	mov rdx, r12
	call r15
	mov eax, dword ptr [rbp - 48]
	cmp byte ptr [rip + online_client_byte_4417432], al
	jne .L631d0
	lea r12, [rbp - 920]
	mov edx, 816
	xor esi, esi
	mov rdi, r12
	call qword ptr [rip + memset_ptr]
	movzx eax, byte ptr [rbp - 48]
	mov qword ptr [rbp - 88], r14
	add eax, -13
	cmp eax, 11
	ja .L632c6
	lea rcx, [rip + jpt_63196]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	movzx eax, word ptr [rip + incoming_event_body]
	movzx edx, byte ptr [rip + online_client_data_441743a]
	mov byte ptr [rbp - 920], 13
	lea rdi, [rbp - 908]
	mov word ptr [rbp - 912], ax
	mov byte ptr [rbp - 910], dl
	shl edx, 3
	jmp .L63386
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L631d0:
	mov eax, dword ptr [rbp - 44]
	mov r13d, dword ptr [rbp - 80]
	jmp .L63461
	mov eax, dword ptr [rip + incoming_event_body]
	mov esi, dword ptr [rip + online_client_int_4417444]
	mov rdx, qword ptr [rip + online_client_data_441743c]
	lea rcx, [rbp - 904]
	mov byte ptr [rbp - 920], 20
	mov dword ptr [rbp - 908], eax
	mov dword ptr [rcx + 8], esi
	mov qword ptr [rcx], rdx
	movzx ecx, byte ptr [rip + online_client_byte_4417448]
	mov byte ptr [rbp - 892], cl
	jmp .L63390
	movzx eax, word ptr [rip + incoming_event_body]
	movzx ecx, byte ptr [rip + online_client_data_441743a]
	mov byte ptr [rbp - 920], 14
	mov word ptr [rbp - 912], ax
	mov byte ptr [rbp - 910], cl
	jmp .L63390
	cmp byte ptr [rip + online_client_data_411fd3d], 0
	je .L632c6
	movzx eax, word ptr [rip + online_client_int_4417444]
	mov rdx, qword ptr [rip + incoming_event_body]
	mov ecx, dword ptr [rip + online_client_int_4417440]
	mov byte ptr [rbp - 920], 22
	mov word ptr [rbp - 911], ax
	mov qword ptr [rbp - 908], rdx
	mov dword ptr [rbp - 900], ecx
	jmp .L63390
	cmp byte ptr [rip + is_realtime_room_owner], 0
	je .L632c6
	movzx eax, word ptr [rip + incoming_event_body]
	mov byte ptr [rbp - 920], 24
	mov ecx, 480
	lea rdi, [rbp - 906]
	mov word ptr [rbp - 911], ax
	movzx eax, word ptr [rip + online_client_data_441743a]
	cmp ax, 480
	cmovae eax, ecx
	mov word ptr [rbp - 908], ax
	movzx edx, ax
	jmp .L63386
.L632c6:
	mov r14, r15
	mov rdi, r12
	mov r15, qword ptr [rbp - 72]
	mov r12, qword ptr [rbp - 96]
	jmp .L633d2
	movzx eax, word ptr [rip + incoming_event_body]
	movzx ecx, word ptr [rip + online_client_data_441743e]
	mov edx, dword ptr [rip + online_client_data_441743a]
	mov byte ptr [rbp - 920], 16
	mov word ptr [rbp - 910], ax
	mov dword ptr [rbp - 908], edx
	mov word ptr [rbp - 904], cx
	jmp .L63390
	movzx eax, word ptr [rip + incoming_event_body]
	movzx ecx, word ptr [rip + online_client_data_441743a]
	mov edx, dword ptr [rip + online_client_data_441743c]
	mov byte ptr [rbp - 920], 17
	mov word ptr [rbp - 912], ax
	mov dword ptr [rbp - 908], edx
	mov word ptr [rbp - 904], cx
	movzx ecx, byte ptr [rip + online_client_int_4417440]
	mov byte ptr [rbp - 902], cl
	jmp .L63390
	movzx eax, word ptr [rip + incoming_event_body]
	mov byte ptr [rbp - 920], 19
	mov ecx, 200
	lea rdi, [rbp - 904]
	mov word ptr [rbp - 910], ax
	movzx eax, word ptr [rip + online_client_data_441743a]
	cmp ax, 201
	cmovae eax, ecx
	movzx edx, al
	mov byte ptr [rbp - 908], al
	shl edx, 2
.L63386:
	lea rsi, [rip + online_client_data_441743c]
	call r15
.L63390:
	mov rdi, r12
	call queue_reliable_event
	test eax, eax
	jne .L63484
	mov ebx, dword ptr [rip + menu_event_ring_header]
	mov r14, r15
	mov r13, qword ptr [rip + menu_event_ring_data]
	mov eax, 8
	mov rdi, r12
	mov r12d, 8
	lea r15d, [rbx - 1]
	and r15d, dword ptr [rbp - 64]
	sub ebx, r15d
	cmp ebx, 8
	cmovae ebx, eax
	sub r12d, ebx
.L633d2:
	add r15, r13
	mov rdx, rbx
	mov rsi, r15
	mov r15, r13
	mov qword ptr [rbp - 72], rsi
	call r14
	lea r13, [rbp + rbx - 920]
	mov rsi, r15
	mov rdx, r12
	mov rdi, r13
	call r14
	movzx eax, byte ptr [rbp - 918]
	test al, al
	je .L63447
	cmp al, 80
	movzx eax, al
	mov ecx, 0
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rbp - 920]
	mov rdx, rbx
	mov byte ptr [rbp - 918], 0
	cmovae eax, ecx
	lea rcx, [rip + menu_event_ring_header]
	movzx eax, al
	dec dword ptr [rcx + 4*rax + 16]
	call r14
	mov rdi, qword ptr [rip + menu_event_ring_data]
	mov rsi, r13
	mov rdx, r12
	call r14
.L63447:
	mov eax, dword ptr [rbp - 44]
	mov r15, r14
	inc qword ptr [rip + online_client_data_41a4870]
	mov r13d, dword ptr [rip + menu_event_read_position]
	mov r14, qword ptr [rbp - 88]
	inc eax
.L63461:
	mov rcx, qword ptr [rbp - 64]
	add r14d, 7
	and r14d, -8
	add ecx, r14d
	mov qword ptr [rbp - 64], rcx
	cmp ecx, r13d
	je .L6348e
	cmp eax, dword ptr [rbp - 76]
	jl .L63080
	jmp .L6348e
.L63484:
	mov r13d, dword ptr [rip + menu_event_read_position]
	mov eax, dword ptr [rbp - 44]
.L6348e:
	mov r12d, dword ptr [rip + online_client_data_3566140]
	cmp r12d, r13d
	je .L6352f
	mov dword ptr [rbp - 44], eax
	mov eax, dword ptr [rip + menu_event_ring_header]
	mov rbx, qword ptr [rip + menu_event_ring_data]
	mov qword ptr [rbp - 64], rax
	dec eax
	mov dword ptr [rbp - 52], eax
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L634c0:
	mov esi, r12d
	and esi, dword ptr [rbp - 52]
	mov r15, qword ptr [rbp - 64]
	mov r14, qword ptr [rip + memcpy_ptr]
	mov eax, 8
	lea rdi, [rbp - 920]
	sub r15d, esi
	cmp r15d, 8
	cmovae r15d, eax
	add rsi, rbx
	mov rdx, r15
	call r14
	mov edx, 8
	lea rdi, [rbp + r15 - 920]
	mov rsi, rbx
	sub edx, r15d
	call r14
	cmp byte ptr [rbp - 918], 0
	jne .L6352c
	movzx eax, word ptr [rbp - 920]
	add eax, 7
	and eax, -8
	add r12d, eax
	mov dword ptr [rip + online_client_data_3566140], r12d
	cmp r12d, r13d
	jne .L634c0
.L6352c:
	mov eax, dword ptr [rbp - 44]
.L6352f:
	add rsp, 888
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
	.size read_menu_event_ring, . - read_menu_event_ring
.endif

// Writes a block with an odd and even version number around it.
.ifndef FROM_C_write_menu_versioned_block
	.section .text.write_menu_versioned_block,"ax",@progbits
	.globl write_menu_versioned_block
	.type write_menu_versioned_block,@function
write_menu_versioned_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, dword ptr [rsi]
	mov r12, qword ptr [rip + realtime_box_range]
	mov r13d, 4294967295
	or eax, 1
	mov dword ptr [rbp - 48], eax
	inc eax
	mov dword ptr [rbp - 44], eax
	test r12, r12
	je .L636e3
	add r12, rdi
	mov r14, rdi
	mov qword ptr [rbp - 56], rsi
	mov esi, 4
	mov r15d, ecx
	mov rbx, rdx
	mov rdi, r12
	call is_realtime_box_write_allowed
	test eax, eax
	je .L636ba
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L635d2
	lea rsi, [rbp - 48]
	mov rdi, r12
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	jne .L636e3
	jmp .L635f1
.L635d2:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 48]
	mov rsi, r12
	mov ecx, 4
	call write_game_memory
	test eax, eax
	jne .L636e3
.L635f1:
	mov r13, qword ptr [rip + realtime_box_range]
	lea r12, [r14 + 4]
	add r15d, -4
	mov rsi, r15
	add r13, r12
	mov rdi, r13
	call is_realtime_box_write_allowed
	test eax, eax
	je .L63634
	add rbx, 4
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L63660
	mov rdi, r13
	mov rsi, rbx
	mov edx, r15d
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L63674
.L63634:
	mov eax, dword ptr [rip + data_36c19b4]
	mov r13d, 4294967295
	lea ecx, [rax + 1]
	mov dword ptr [rip + data_36c19b4], ecx
	test eax, eax
	jne .L636e3
	lea rdi, [rip + aRvWriteRefused]
	mov rsi, r12
	mov edx, r15d
	jmp .L636dc
.L63660:
	mov edi, dword ptr [rip + pid]
	mov rsi, r13
	mov rdx, rbx
	mov ecx, r15d
	call write_game_memory
.L63674:
	mov r13d, 4294967295
	test eax, eax
	jne .L636e3
	mov r15, qword ptr [rip + realtime_box_range]
	mov esi, 4
	add r15, r14
	mov rdi, r15
	call is_realtime_box_write_allowed
	test eax, eax
	je .L636ba
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L636f5
	lea rsi, [rbp - 44]
	mov rdi, r15
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L6370c
.L636ba:
	mov eax, dword ptr [rip + data_36c19b4]
	lea ecx, [rax + 1]
	mov dword ptr [rip + data_36c19b4], ecx
	test eax, eax
	jne .L636e3
	lea rdi, [rip + aRvWriteRefused]
	mov rsi, r14
	mov edx, 4
.L636dc:
	xor eax, eax
	call log_printf
.L636e3:
	mov eax, r13d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L636f5:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 44]
	mov rsi, r15
	mov ecx, 4
	call write_game_memory
.L6370c:
	test eax, eax
	mov rax, qword ptr [rbp - 56]
	jne .L636e3
	mov ecx, dword ptr [rbp - 44]
	xor r13d, r13d
	mov dword ptr [rax], ecx
	jmp .L636e3
	int3
	int3
	.size write_menu_versioned_block, . - write_menu_versioned_block
.endif

// Stores an event in the queue of events that must arrive.
.ifndef FROM_C_queue_reliable_event
	.section .text.queue_reliable_event,"ax",@progbits
	.globl queue_reliable_event
	.type queue_reliable_event,@function
queue_reliable_event:
	movzx eax, word ptr [rip + reliable_queue_free_count]
	test ax, ax
	je .L66060
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	dec eax
	lea r14, [rip + clock_sample_table]
	mov rbx, rdi
	mov edx, 816
	mov word ptr [rip + reliable_queue_free_count], ax
	movzx eax, ax
	mov rsi, rbx
	movzx r15d, word ptr [r14 + 2*rax + 8564]
	imul rax, r15, 816
	lea rdi, [rax + r14 + 9688]
	call qword ptr [rip + memcpy_ptr]
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 64]
	mov rsi, rbx
	mov qword ptr [rbp - 48], 0
	vmovaps xmmword ptr [rbp - 64], xmm0
	call encode_realtime_event
	mov eax, dword ptr [rbp - 48]
	add eax, 4
	mov word ptr [r14 + 2*r15 + 9124], ax
	movzx r12d, word ptr [rip + reliable_next_sequence]
	movzx ecx, byte ptr [rbx]
	mov eax, r12d
	cmp ecx, 24
	ja .L66074
	mov eax, 3409096
	bt eax, ecx
	jae .L660bf
.L66008:
	test r12d, r12d
	je .L66072
	mov ecx, r12d
	xor eax, eax
	mov edx, 3409096
	jmp .L66028
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L66020:
	inc rax
	cmp rcx, rax
	je .L6606d
.L66028:
	movzx esi, word ptr [r14 + 2*rax + 8004]
	imul rsi, rsi, 816
	movzx edi, byte ptr [rsi + r14 + 9688]
	cmp edi, 24
	ja .L66074
	bt edx, edi
	jb .L66020
	cmp edi, 24
	jne .L66074
	lea rsi, [rsi + r14 + 9688]
	cmp byte ptr [rsi + 9], 0
	js .L66020
	jmp .L66074
.L66060:
	inc qword ptr [rip + online_client_long_4173bc8]
	mov eax, 4294967295
	ret
.L6606d:
	mov eax, r12d
	jmp .L66074
.L66072:
	xor eax, eax
.L66074:
	mov ebx, eax
	cdqe
	mov rdx, r12
	sub rdx, rax
	lea rsi, [r14 + 2*rbx + 8004]
	lea rdi, [r14 + 2*rbx + 8006]
	add rdx, rdx
	call qword ptr [rip + memmove_ptr]
	inc r12d
	mov word ptr [r14 + 2*rbx + 8004], r15w
	mov word ptr [rip + reliable_next_sequence], r12w
	call check_reliable_queue_room
	xor eax, eax
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L660bf:
	mov eax, r12d
	cmp ecx, 24
	jne .L66074
	cmp byte ptr [rbx + 9], 0
	mov eax, r12d
	jns .L66074
	jmp .L66008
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
	.size queue_reliable_event, . - queue_reliable_event
.endif

// Reads a block from the menu's box only if it changed and is complete.
.ifndef FROM_C_read_menu_versioned_block
	.section .text.read_menu_versioned_block,"ax",@progbits
	.globl read_menu_versioned_block
	.type read_menu_versioned_block,@function
read_menu_versioned_block:
	mov rax, qword ptr [rip + realtime_box_range]
	test rax, rax
	je .L66124
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	add rax, rdi
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov r15d, edx
	mov rbx, rsi
	mov r14, rdi
	je .L6612a
	lea rsi, [rbp - 28]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	jne .L6617e
	jmp .L66145
.L66124:
	mov eax, 4294967295
	ret
.L6612a:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 28]
	mov rsi, rax
	mov ecx, 4
	call read_game_memory
	test eax, eax
	jne .L6617e
.L66145:
	xor eax, eax
	test byte ptr [rbp - 28], 1
	jne .L66183
	mov rax, qword ptr [rip + realtime_box_range]
	add r15d, -4
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rdx, [rbx + 4]
	lea rsi, [r14 + rax + 4]
	je .L6618e
	mov rdi, rsi
	mov rsi, rdx
	mov edx, r15d
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	je .L661a0
.L6617e:
	mov eax, 4294967295
.L66183:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L6618e:
	mov edi, dword ptr [rip + pid]
	mov ecx, r15d
	call read_game_memory
	test eax, eax
	jne .L6617e
.L661a0:
	add r14, qword ptr [rip + realtime_box_range]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L661c5
	lea rsi, [rbp - 32]
	mov rdi, r14
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L661dc
.L661c5:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 32]
	mov rsi, r14
	mov ecx, 4
	call read_game_memory
.L661dc:
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L66183
	mov ecx, dword ptr [rbp - 28]
	xor eax, eax
	mov dword ptr [rbx], ecx
	cmp ecx, dword ptr [rbp - 32]
	sete al
	jmp .L66183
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
	.size read_menu_versioned_block, . - read_menu_versioned_block
.endif

// Sets the online status text and logs it.
.ifndef FROM_C_set_online_error_text
	.section .text.set_online_error_text,"ax",@progbits
	.globl set_online_error_text
	.type set_online_error_text,@function
set_online_error_text:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	lea rdi, [rip + online_status_text]
	lea rdx, [rip + aS]
	mov esi, 96
	xor eax, eax
	mov rcx, rbx
	call qword ptr [rip + snprintf_ptr]
	mov byte ptr [rip + online_status_revision], 0
	lea rdi, [rip + aVi2getherS]
	mov rsi, rbx
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	jmp log_printf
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
	.size set_online_error_text, . - set_online_error_text
.endif

// Unsure: reads a 24 bit value the menu keeps before the online box, defaulting to white.
.ifndef FROM_C_read_online_menu_color
	.section .text.read_online_menu_color,"ax",@progbits
	.globl read_online_menu_color
	.type read_online_menu_color,@function
read_online_menu_color:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rip + online_box_address]
	mov eax, 16777215
	mov dword ptr [rbp - 16], 0
	mov dword ptr [rbp - 12], 16777215
	test rbx, rbx
	je .L663f1
	cmp rbx, 64800
	je .L663f1
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rax, [rbx - 3360]
	je .L6637b
	lea rsi, [rbp - 16]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L66392
.L6637b:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 16]
	mov rsi, rax
	mov ecx, 4
	call read_game_memory
.L66392:
	test eax, eax
	mov eax, 16777215
	jne .L663f1
	cmp dword ptr [rbp - 16], 1296585812
	jne .L663f1
	add rbx, -3292
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L663c9
	lea rsi, [rbp - 12]
	mov rdi, rbx
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L663e0
.L663c9:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 12]
	mov rsi, rbx
	mov ecx, 4
	call read_game_memory
.L663e0:
	mov edx, dword ptr [rbp - 12]
	mov ecx, eax
	mov eax, edx
	and eax, 16777215
	test ecx, ecx
	cmovne eax, edx
.L663f1:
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
	.size read_online_menu_color, . - read_online_menu_color
.endif

// Opens the server connection when online is on and reports a failure.
.ifndef FROM_C_connect_online_if_needed
	.section .text.connect_online_if_needed,"ax",@progbits
	.globl connect_online_if_needed
	.type connect_online_if_needed,@function
connect_online_if_needed:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp dword ptr [rip + is_online_enabled], 0
	je .L66506
	cmp dword ptr [rip + is_online_key_missing], 0
	jne .L66506
	cmp dword ptr [rip + is_online_connected], 0
	jne .L66506
	cmp dword ptr [rip + data_36c1310], 1
	je .L66506
	call open_online_connection
	test eax, eax
	je .L66506
	mov ebx, eax
	mov eax, eax
	lea rcx, [rip + online_client_pointer_a36280]
	lea rdi, [rip + aVi2getherServe]
	mov rsi, qword ptr [rcx + 8*rax]
	xor eax, eax
	call log_printf
	mov dword ptr [rip + is_online_connected], 0
	mov eax, dword ptr [rip + online_session_status]
	and eax, -3
	cmp eax, 1
	jne .L664ed
	mov r14, qword ptr [rip + memset_ptr]
	lea rdi, [rip + session_member_slots]
	mov edx, 2048
	xor esi, esi
	call r14
	lea rdi, [rip + session_member_table]
	mov edx, 2064
	xor esi, esi
	mov dword ptr [rip + session_member_count], 0
	call r14
	mov dword ptr [rip + has_roster_sequence], 0
	mov qword ptr [rip + own_session_member_id], 0
	mov dword ptr [rip + roster_entry_count], 0
	mov dword ptr [rip + session_player_counts], 0
	mov word ptr [rip + session_voice_state], 0
	mov qword ptr [rip + online_session_status], 0
.L664ed:
	cmp byte ptr [rip + session_phase], 0
	je .L6650b
	neg ebx
	mov esi, 1
	mov edi, ebx
	call finish_session_rejoin
	jmp .L66518
.L66506:
	pop rbx
	pop r14
	pop rbp
	ret
.L6650b:
	mov byte ptr [rip + data_36c1316], bl
	mov byte ptr [rip + data_36c1336], 1
.L66518:
	pop rbx
	pop r14
	pop rbp
	jmp close_online_connection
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
	.size connect_online_if_needed, . - connect_online_if_needed
.endif

// Builds the rows and labels of the online menu for the current state.
.ifndef FROM_C_build_online_menu_page
	.section .text.build_online_menu_page,"ax",@progbits
	.globl build_online_menu_page
	.type build_online_menu_page,@function
build_online_menu_page:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	lea rdi, [rip + player_list_rows]
	mov edx, 75336
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	cmp byte ptr [rip + notice_display_mode], 1
	lea rcx, [rip + aClient]
	jne .L6657b
	mov esi, dword ptr [rip + notice_record]
	lea eax, [rsi - 131072]
	cmp eax, 4294836225
	jae .L665c5
.L6657b:
	lea rdi, [rip + online_menu_title]
	lea rdx, [rip + aSS_7]
	lea r8, [rip + a137]
	mov esi, 40
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	movzx ecx, byte ptr [rip + online_status_text]
	movzx eax, byte ptr [rip + data_36c1316]
	mov edx, ecx
	or dl, al
	je .L666c2
	test cl, cl
	je .L6662a
	lea r9, [rip + online_status_text]
	jmp .L66672
.L665c5:
	xor edx, edx
	lea rax, [rip + notice_record]
	jmp .L665dc
.L665d0:
	mov edx, edi
	mov edi, esi
	inc edx
.L665d6:
	mov esi, edi
	cmp edx, edi
	jae .L6657b
.L665dc:
	lea edi, [rsi + rdx]
	shr edi
	lea r8d, [8*rdi]
	mov r9d, dword ptr [r8 + rax + 8]
	cmp r9d, 3584431677
	jbe .L665d0
	cmp r9d, 3584431678
	jne .L665d6
	mov edx, dword ptr [r8 + rax + 12]
	cmp rdx, 1048574
	ja .L6657b
	cmp byte ptr [rdx + rax], 0
	lea rsi, [rax + rdx]
	lea rcx, [rip + aClient]
	cmovne rcx, rsi
	jmp .L6657b
.L6662a:
	cmp al, 11
	jne .L66640
	cmp byte ptr [rip + data_36c1336], 3
	jne .L66640
	lea r9, [rip + aJoinTheGoodfee]
	jmp .L66672
.L66640:
	cmp al, 3
	jne .L66656
	cmp dword ptr [rip + last_online_menu_command], 7
	jne .L66656
	lea r9, [rip + aAllPublicSessi]
	jmp .L66672
.L66656:
	lea ecx, [rax - 1]
	xor edx, edx
	movzx eax, al
	cmp cl, 23
	lea rcx, [rip + online_client_pointer_a36ec0]
	cmovae eax, edx
	movzx eax, al
	mov r9, qword ptr [rcx + 8*rax]
.L66672:
	lea r8, [rip + aMessage]
	xor edi, edi
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	call add_online_menu_row
	cmp byte ptr [rip + online_status_text], 0
	je .L666c2
	movzx eax, byte ptr [rip + player_list_rows]
	test rax, rax
	je .L666c2
	mov edx, 4294967295
	movzx ecx, byte ptr [rip + online_status_revision]
	add eax, edx
	lea rdx, [rip + player_list_rows]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov byte ptr [rax + rdx + 74], cl
.L666c2:
	cmp dword ptr [rip + data_36c1310], 1
	mov eax, dword ptr [rip + is_online_connected]
	sete dl
	cmp eax, 1
	sete cl
	or cl, dl
	cmp dword ptr [rip + online_session_status], 0
	jne .L66714
	cmp qword ptr [rip + rejoin_deadline_at], 0
	jne .L66714
	test cl, cl
	je .L66755
	movzx ecx, byte ptr [rip + online_client_data_36c1314]
	add cl, -3
	cmp cl, 6
	jae .L6689e
	movzx eax, cl
	lea rdx, [rip + online_client_pointer_a36fb0]
	mov r9, qword ptr [rdx + 8*rax]
	jmp .L6676a
.L66714:
	test cl, cl
	je .L6673b
	movzx ecx, byte ptr [rip + online_client_data_36c1314]
	add cl, -3
	cmp cl, 6
	jae .L66869
	movzx eax, cl
	lea rdx, [rip + online_client_pointer_a36fb0]
	mov r9, qword ptr [rdx + 8*rax]
	jmp .L6673e
.L6673b:
	xor r9d, r9d
.L6673e:
	lea r8, [rip + aLeaveSession]
	xor edi, edi
	xor esi, esi
	mov edx, 4
	mov ecx, 839449466
	jmp .L6677f
.L66755:
	xor r9d, r9d
	cmp dword ptr [rip + login_state], 4
	lea rax, [rip + aLogInFirst]
	cmovne r9, rax
.L6676a:
	lea r8, [rip + aJoinPublicSess]
	xor edi, edi
	xor esi, esi
	mov edx, 1
	mov ecx, 3384586826
.L6677f:
	call add_online_menu_row
	lea r8, [rip + aPrivacy]
	xor edi, edi
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_online_menu_row
	lea r8, [rip + aPlayersAreStra]
	lea r9, [rip + aShareNoPersona]
	xor edi, edi
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	call add_online_menu_row
	lea r8, [rip + aCreateSession]
	mov edi, 1
	mov esi, 1
	mov edx, 3
	mov ecx, 2968454036
	xor r9d, r9d
	call add_online_menu_row
	lea r8, [rip + aJoinSession]
	mov edi, 1
	mov esi, 1
	mov edx, 4
	mov ecx, 3384586826
	xor r9d, r9d
	call add_online_menu_row
	lea r8, [rip + aQuitSession]
	mov edi, 1
	mov esi, 1
	mov edx, 6
	mov ecx, 839449466
	xor r9d, r9d
	call add_online_menu_row
	movzx ecx, byte ptr [rip + online_status_text]
	movzx eax, byte ptr [rip + data_36c1316]
	mov edx, ecx
	or dl, al
	je .L66973
	test cl, cl
	je .L66850
	lea r9, [rip + online_status_text]
	jmp .L6691d
.L66850:
	cmp al, 11
	jne .L668d3
	cmp byte ptr [rip + data_36c1336], 3
	jne .L668d3
	lea r9, [rip + aJoinTheGoodfee]
	jmp .L6691d
.L66869:
	test byte ptr [rip + data_36c1306], 32
	jne .L668e9
	cmp dword ptr [rip + online_keyboard_purpose], 0
	lea rcx, [rip + aNotConnected]
	lea rdx, [rip + aTyping]
	lea r9, [rip + aContactingTheS]
	cmove rdx, rcx
	cmp eax, 1
	cmovne r9, rdx
	jmp .L6673e
.L6689e:
	test byte ptr [rip + data_36c1306], 32
	jne .L668f5
	cmp dword ptr [rip + online_keyboard_purpose], 0
	lea rcx, [rip + aNotConnected]
	lea rdx, [rip + aTyping]
	lea r9, [rip + aContactingTheS]
	cmove rdx, rcx
	cmp eax, 1
	cmovne r9, rdx
	jmp .L6676a
.L668d3:
	cmp al, 3
	jne .L66901
	cmp dword ptr [rip + last_online_menu_command], 7
	jne .L66901
	lea r9, [rip + aAllPublicSessi]
	jmp .L6691d
.L668e9:
	lea r9, [rip + aConnectionLost]
	jmp .L6673e
.L668f5:
	lea r9, [rip + aConnectionLost]
	jmp .L6676a
.L66901:
	lea ecx, [rax - 1]
	xor edx, edx
	movzx eax, al
	cmp cl, 23
	lea rcx, [rip + online_client_pointer_a36ec0]
	cmovae eax, edx
	movzx eax, al
	mov r9, qword ptr [rcx + 8*rax]
.L6691d:
	lea r8, [rip + aMessage]
	mov edi, 1
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	call add_online_menu_row
	cmp byte ptr [rip + online_status_text], 0
	je .L66973
	movzx eax, byte ptr [rip + online_client_data_4417765]
	test rax, rax
	je .L66973
	mov edx, 4294967295
	movzx ecx, byte ptr [rip + online_status_revision]
	add eax, edx
	lea rdx, [rip + player_list_rows]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov byte ptr [rax + rdx + 5450], cl
.L66973:
	lea r8, [rip + aPrivacy]
	mov edi, 1
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_online_menu_row
	lea r8, [rip + aSessionsAreNot]
	lea r9, [rip + aIdPasswordOnly]
	mov edi, 1
	mov esi, 5
	xor edx, edx
	mov ecx, 320359723
	call add_online_menu_row
	cmp byte ptr [rip + sanitized_player_name], 0
	lea r9, [rip + sanitized_player_name]
	lea r15, [rip + text_aa52dc]
	lea r8, [rip + aSessionName]
	mov edi, 3
	mov edx, 11
	mov ecx, 2475073858
	cmove r9, r15
	xor esi, esi
	call add_online_menu_row
	cmp dword ptr [rip + online_menu_toggle_a], 0
	lea rbx, [rip + aSet]
	lea r8, [rip + aPassword]
	mov edi, 3
	mov edx, 12
	mov ecx, 320359723
	mov r9, rbx
	cmove r9, r15
	xor esi, esi
	call add_online_menu_row
	lea r8, [rip + aMaxPlayers]
	mov edi, 3
	mov esi, 3
	xor edx, edx
	mov ecx, 3715918249
	xor r9d, r9d
	call add_online_menu_row
	mov eax, dword ptr [rip + voice_talk_mode]
	cmp rax, 2
	ja .L66a58
	lea rcx, [rip + online_client_data_b07260]
	movsxd r9, dword ptr [rcx + 4*rax]
	add r9, rcx
	jmp .L66a5f
.L66a58:
	lea r9, [rip + aTeams]
.L66a5f:
	lea r8, [rip + aPvp]
	mov edi, 3
	xor esi, esi
	mov edx, 19
	mov ecx, 399400416
	call add_online_menu_row
	cmp dword ptr [rip + voice_open_mic_choice], 0
	lea r12, [rip + aOff]
	lea r9, [rip + aOn]
	lea r8, [rip + aSharedTrafficA]
	mov edi, 3
	mov edx, 20
	mov ecx, 2475073858
	cmove r9, r12
	xor esi, esi
	call add_online_menu_row
	cmp dword ptr [rip + login_state], 4
	jne .L66add
	cmp dword ptr [rip + last_online_menu_command], 3
	jne .L66ad8
	cmp dword ptr [rip + data_36c1310], 1
	mov eax, dword ptr [rip + is_online_connected]
	je .L66b42
	cmp eax, 1
	je .L66b42
.L66ad8:
	xor r9d, r9d
	jmp .L66ae4
.L66add:
	lea r9, [rip + aLogInFirst]
.L66ae4:
	lea r8, [rip + aCreate]
	mov edi, 3
	xor esi, esi
	mov edx, 2
	mov ecx, 2968454036
	call add_online_menu_row
	movzx ecx, byte ptr [rip + online_status_text]
	movzx eax, byte ptr [rip + data_36c1316]
	mov edx, ecx
	or dl, al
	je .L66c22
	test cl, cl
	je .L66b29
	lea r9, [rip + online_status_text]
	jmp .L66bcc
.L66b29:
	cmp al, 11
	jne .L66b61
	cmp byte ptr [rip + data_36c1336], 3
	jne .L66b61
	lea r9, [rip + aJoinTheGoodfee]
	jmp .L66bcc
.L66b42:
	movzx ecx, byte ptr [rip + online_client_data_36c1314]
	add cl, -3
	cmp cl, 6
	jae .L66b77
	movzx eax, cl
	lea rdx, [rip + online_client_pointer_a36fb0]
	mov r9, qword ptr [rdx + 8*rax]
	jmp .L66ae4
.L66b61:
	cmp al, 3
	jne .L66bb0
	cmp dword ptr [rip + last_online_menu_command], 7
	jne .L66bb0
	lea r9, [rip + aAllPublicSessi]
	jmp .L66bcc
.L66b77:
	test byte ptr [rip + data_36c1306], 32
	jne .L68395
	cmp dword ptr [rip + online_keyboard_purpose], 0
	lea rcx, [rip + aNotConnected]
	lea rdx, [rip + aTyping]
	lea r9, [rip + aContactingTheS]
	cmove rdx, rcx
	cmp eax, 1
	cmovne r9, rdx
	jmp .L66ae4
.L66bb0:
	lea ecx, [rax - 1]
	xor edx, edx
	movzx eax, al
	cmp cl, 23
	lea rcx, [rip + online_client_pointer_a36ec0]
	cmovae eax, edx
	movzx eax, al
	mov r9, qword ptr [rcx + 8*rax]
.L66bcc:
	lea r8, [rip + aMessage]
	mov edi, 3
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	call add_online_menu_row
	cmp byte ptr [rip + online_status_text], 0
	je .L66c22
	movzx eax, byte ptr [rip + online_client_data_4417767]
	test rax, rax
	je .L66c22
	mov edx, 4294967295
	movzx ecx, byte ptr [rip + online_status_revision]
	add eax, edx
	lea rdx, [rip + player_list_rows]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov byte ptr [rax + rdx + 16202], cl
.L66c22:
	mov ecx, dword ptr [rip + online_menu_notice_state]
	mov r9, r15
	test ecx, ecx
	je .L66c5c
	lea r14, [rbp - 128]
	lea rdx, [rip + aU]
	mov esi, 44
	xor eax, eax
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	cmp dword ptr [rip + online_menu_notice_state], 0
	lea r9, [rip + text_aa52dc]
	cmovne r9, r14
.L66c5c:
	lea r8, [rip + aSessionId]
	mov edi, 4
	xor esi, esi
	mov edx, 13
	mov ecx, 2077545428
	call add_online_menu_row
	cmp dword ptr [rip + online_menu_toggle_b], 0
	lea r8, [rip + aPassword]
	mov edi, 4
	mov edx, 14
	mov ecx, 320359723
	cmove rbx, r15
	xor esi, esi
	mov r9, rbx
	call add_online_menu_row
	cmp dword ptr [rip + login_state], 4
	jne .L66cd6
	cmp dword ptr [rip + last_online_menu_command], 4
	lea r15, [rip + aOn]
	jne .L66cd1
	cmp dword ptr [rip + data_36c1310], 1
	mov eax, dword ptr [rip + is_online_connected]
	je .L66d42
	cmp eax, 1
	je .L66d42
.L66cd1:
	xor r9d, r9d
	jmp .L66ce4
.L66cd6:
	lea r9, [rip + aLogInFirst]
	lea r15, [rip + aOn]
.L66ce4:
	lea r8, [rip + aJoin]
	mov edi, 4
	xor esi, esi
	mov edx, 3
	mov ecx, 3384586826
	call add_online_menu_row
	movzx ecx, byte ptr [rip + online_status_text]
	movzx eax, byte ptr [rip + data_36c1316]
	mov edx, ecx
	or dl, al
	je .L66e22
	test cl, cl
	je .L66d29
	lea r9, [rip + online_status_text]
	jmp .L66dcc
.L66d29:
	cmp al, 11
	jne .L66d61
	cmp byte ptr [rip + data_36c1336], 3
	jne .L66d61
	lea r9, [rip + aJoinTheGoodfee]
	jmp .L66dcc
.L66d42:
	movzx ecx, byte ptr [rip + online_client_data_36c1314]
	add cl, -3
	cmp cl, 6
	jae .L66d77
	movzx eax, cl
	lea rdx, [rip + online_client_pointer_a36fb0]
	mov r9, qword ptr [rdx + 8*rax]
	jmp .L66ce4
.L66d61:
	cmp al, 3
	jne .L66db0
	cmp dword ptr [rip + last_online_menu_command], 7
	jne .L66db0
	lea r9, [rip + aAllPublicSessi]
	jmp .L66dcc
.L66d77:
	test byte ptr [rip + data_36c1306], 32
	jne .L683a1
	cmp dword ptr [rip + online_keyboard_purpose], 0
	lea rcx, [rip + aNotConnected]
	lea rdx, [rip + aTyping]
	lea r9, [rip + aContactingTheS]
	cmove rdx, rcx
	cmp eax, 1
	cmovne r9, rdx
	jmp .L66ce4
.L66db0:
	lea ecx, [rax - 1]
	xor edx, edx
	movzx eax, al
	cmp cl, 23
	lea rcx, [rip + online_client_pointer_a36ec0]
	cmovae eax, edx
	movzx eax, al
	mov r9, qword ptr [rcx + 8*rax]
.L66dcc:
	lea r8, [rip + aMessage]
	mov edi, 4
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	call add_online_menu_row
	cmp byte ptr [rip + online_status_text], 0
	je .L66e22
	movzx eax, byte ptr [rip + online_client_data_4417768]
	test rax, rax
	je .L66e22
	mov edx, 4294967295
	movzx ecx, byte ptr [rip + online_status_revision]
	add eax, edx
	lea rdx, [rip + player_list_rows]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov byte ptr [rax + rdx + 21578], cl
.L66e22:
	cmp dword ptr [rip + online_session_status], 0
	je .L66e65
	lea r8, [rip + aLeaveThisSessi]
	mov edi, 6
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	xor r9d, r9d
	call add_online_menu_row
	lea r8, [rip + aYesLeave]
	mov edi, 6
	xor esi, esi
	mov edx, 4
	mov ecx, 839449466
	jmp .L66e7d
.L66e65:
	lea r8, [rip + aNotInASession]
	mov edi, 6
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
.L66e7d:
	xor r9d, r9d
	call add_online_menu_row
	mov r13d, dword ptr [rip + online_session_status]
	vmovdqu xmm0, xmmword ptr [rip + online_client_data_b061a9]
	vmovdqa xmm1, xmmword ptr [rip + online_client_block_b061a0]
	lea r8, [rip + aConnection]
	mov edi, 5
	mov esi, 6
	cmp r13d, 2
	sete byte ptr [rbp - 48]
	cmp byte ptr [rip + online_client_data_36c1334], 1
	vmovdqu xmmword ptr [rbp - 167], xmm0
	vmovdqa xmmword ptr [rbp - 176], xmm1
	sete r14b
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_online_menu_row
	movzx eax, byte ptr [rip + online_client_data_36c1314]
	add al, -3
	cmp al, 6
	jae .L66ef9
	movzx eax, al
	lea rcx, [rip + online_client_pointer_a36fb0]
	mov r9, qword ptr [rcx + 8*rax]
	jmp .L66f36
.L66ef9:
	test byte ptr [rip + data_36c1306], 32
	jne .L66f2f
	cmp dword ptr [rip + online_keyboard_purpose], 0
	lea rax, [rip + aNotConnected]
	lea rcx, [rip + aTyping]
	lea r9, [rip + aContactingTheS]
	cmove rcx, rax
	cmp dword ptr [rip + is_online_connected], 1
	cmovne r9, rcx
	jmp .L66f36
.L66f2f:
	lea r9, [rip + aConnectionLost]
.L66f36:
	lea r8, [rip + aStatus]
	mov edi, 5
	mov esi, 5
	xor edx, edx
	mov ecx, 1097807148
	call add_online_menu_row
	movzx ecx, byte ptr [rip + online_status_text]
	movzx eax, byte ptr [rip + data_36c1316]
	mov edx, ecx
	or dl, al
	je .L67016
	test cl, cl
	je .L66f78
	lea r9, [rip + online_status_text]
	jmp .L66fc0
.L66f78:
	cmp al, 11
	jne .L66f8e
	cmp byte ptr [rip + data_36c1336], 3
	jne .L66f8e
	lea r9, [rip + aJoinTheGoodfee]
	jmp .L66fc0
.L66f8e:
	cmp al, 3
	jne .L66fa4
	cmp dword ptr [rip + last_online_menu_command], 7
	jne .L66fa4
	lea r9, [rip + aAllPublicSessi]
	jmp .L66fc0
.L66fa4:
	lea ecx, [rax - 1]
	xor edx, edx
	movzx eax, al
	cmp cl, 23
	lea rcx, [rip + online_client_pointer_a36ec0]
	cmovae eax, edx
	movzx eax, al
	mov r9, qword ptr [rcx + 8*rax]
.L66fc0:
	lea r8, [rip + aMessage]
	mov edi, 5
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	call add_online_menu_row
	cmp byte ptr [rip + online_status_text], 0
	je .L67016
	movzx eax, byte ptr [rip + online_client_data_4417769]
	test rax, rax
	je .L67016
	mov edx, 4294967295
	movzx ecx, byte ptr [rip + online_status_revision]
	add eax, edx
	lea rdx, [rip + player_list_rows]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov byte ptr [rax + rdx + 26954], cl
.L67016:
	lea r8, [rip + aSession]
	mov edi, 5
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	xor ebx, ebx
	call add_online_menu_row
	mov dword ptr [rbp - 56], r13d
	cmp r13d, 2
	jne .L670eb
	and byte ptr [rbp - 48], r14b
	mov eax, dword ptr [rip + session_member_count]
	test eax, eax
	jle .L67114
	mov r15, qword ptr [rip + snprintf_ptr]
	lea r13, [rip + online_client_data_42f5188]
	lea r14, [rip + src]
	xor r12d, r12d
	xor ebx, ebx
	jmp .L670ad
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L67080:
	mov esi, 25
	lea rdi, [rbp - 176]
	lea rdx, [rip + a24s]
	xor eax, eax
	call r15
	mov eax, dword ptr [rip + session_member_count]
.L6709e:
	inc r12
	movsxd rcx, eax
	add r13, 32
	cmp r12, rcx
	jge .L67114
.L670ad:
	cmp word ptr [r13 - 8], 0
	je .L6709e
	movzx edx, byte ptr [r13 - 4]
	inc ebx
	test dl, 2
	je .L6709e
	mov rcx, r13
	test dl, 1
	je .L67080
	cmp byte ptr [rip + login_file_record], 0
	mov rcx, r14
	lea rax, [rip + login_file_record]
	cmovne rcx, rax
	cmp dword ptr [rip + login_state], 4
	cmovne rcx, r14
	jmp .L67080
.L670eb:
	lea r8, [rip + aNotInASession]
	mov edi, 5
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	xor r9d, r9d
	call add_online_menu_row
	mov byte ptr [rbp - 48], 1
	jmp .L67334
.L67114:
	movzx r14d, byte ptr [rbp - 48]
	mov eax, 1097807148
	mov ecx, 320359723
	lea r8, [rip + aPublic]
	lea r9, [rip + aPrivate]
	mov edi, 5
	mov esi, 5
	test r14b, r14b
	cmovne r9, r8
	cmovne ecx, eax
	lea r8, [rip + aKind]
	xor edx, edx
	call add_online_menu_row
	cmp byte ptr [rip + confirmed_player_name], 0
	sete al
	or al, r14b
	jne .L67196
	movzx eax, word ptr [rip + online_client_data_36c131e]
	cmp ax, word ptr [rip + online_client_data_36c131c]
	jne .L67196
	lea r8, [rip + aSessionName]
	lea r9, [rip + confirmed_player_name]
	mov edi, 5
	mov esi, 5
	xor edx, edx
	mov ecx, 2475073858
	call add_online_menu_row
.L67196:
	mov ecx, dword ptr [rip + data_36c1318]
	mov r13d, dword ptr [rbp - 56]
	lea r12, [rip + aOff]
	lea r15, [rip + aOn]
	test ecx, ecx
	sete al
	or r14b, al
	jne .L671f3
	lea r14, [rbp - 128]
	lea rdx, [rip + aU]
	mov esi, 44
	xor eax, eax
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	lea r8, [rip + aSessionIdShare]
	mov edi, 5
	mov esi, 5
	xor edx, edx
	mov ecx, 320359723
	mov r9, r14
	call add_online_menu_row
.L671f3:
	movzx eax, byte ptr [rip + online_client_data_36c1335]
	mov ecx, 8
	lea r14, [rbp - 128]
	lea rdx, [rip + aDU]
	mov esi, 44
	mov rdi, r14
	test al, al
	cmovne ecx, eax
	xor eax, eax
	movzx r8d, cl
	mov ecx, ebx
	call qword ptr [rip + snprintf_ptr]
	lea r8, [rip + aPlayers]
	mov edi, 5
	mov esi, 5
	xor edx, edx
	mov ecx, 3715918249
	mov r9, r14
	call add_online_menu_row
	lea r14, [rip + aHost]
	lea r9, [rbp - 176]
	mov edi, 5
	mov esi, 5
	xor edx, edx
	mov ecx, 399400416
	mov r8, r14
	call add_online_menu_row
	movzx eax, word ptr [rip + online_client_data_36c131e]
	lea r9, [rip + src]
	lea r8, [rip + aYourRole]
	mov edi, 5
	mov esi, 5
	mov ecx, 3234893237
	cmp ax, word ptr [rip + online_client_data_36c131c]
	cmove r9, r14
	xor edx, edx
	call add_online_menu_row
	lea r8, [rip + aPlayersMenu]
	mov edi, 5
	mov esi, 1
	mov edx, 10
	mov ecx, 3715918249
	xor r9d, r9d
	call add_online_menu_row
	lea r8, [rip + aPvpMenu]
	mov edi, 5
	mov esi, 1
	mov edx, 9
	mov ecx, 399400416
	xor r9d, r9d
	call add_online_menu_row
	lea r8, [rip + aWorldMenu]
	mov edi, 5
	mov esi, 1
	mov edx, 12
	mov ecx, 2475073858
	xor r9d, r9d
	call add_online_menu_row
	lea r8, [rip + aDiagnosticsMen]
	mov edi, 5
	mov esi, 1
	mov edx, 13
	mov ecx, 2077545428
	xor r9d, r9d
	call add_online_menu_row
	test ebx, ebx
	sete byte ptr [rbp - 48]
.L67334:
	cmp r13d, 2
	lea r8, [rip + aOptions]
	mov edi, 5
	mov esi, 6
	sete bl
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_online_menu_row
	mov eax, dword ptr [rip + data_356629c]
	lea rcx, [rip + aOnHotkey]
	lea r9, [rip + aAlways]
	lea r8, [rip + aPlayerList]
	mov edi, 5
	mov edx, 17
	cmp eax, 1
	cmovne rcx, r12
	test eax, eax
	cmovne r9, rcx
	xor esi, esi
	mov ecx, 3715918249
	call add_online_menu_row
	cmp byte ptr [rip + is_voice_chat_enabled], 0
	mov r9, r15
	lea r8, [rip + aSharedTrafficA]
	mov edi, 5
	mov edx, 21
	mov ecx, 2475073858
	cmove r9, r12
	xor esi, esi
	call add_online_menu_row
	cmp dword ptr [rip + is_voice_option_enabled], 0
	mov r9, r15
	lea r8, [rip + aTrailerEachTim]
	mov edi, 5
	mov edx, 26
	mov ecx, 399400416
	cmove r9, r12
	xor esi, esi
	call add_online_menu_row
	lea r8, [rip + aPlayers]
	mov edi, 5
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_online_menu_row
	mov eax, dword ptr [rip + session_member_count]
	test eax, eax
	setg cl
	and cl, bl
	cmp cl, 1
	jne .L676b6
	lea rbx, [rip + session_member_slots]
	lea r14, [rbp - 128]
	lea r12, [rip + notice_record]
	xor r15d, r15d
	jmp .L674d2
.L67439:
	lea r8, [rip + aHost_0]
.L67440:
	cdqe
	mov esi, 44
	lea rdx, [rip + aSS_3]
	lea rdi, [rbp + rax - 128]
	sub rsi, rax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	test byte ptr [r13 + 4], 2
	mov ecx, 399400416
	mov eax, 3715918249
	cmove ecx, eax
.L67470:
	vmovdqu xmm0, xmmword ptr [r13 + 8]
	mov rax, qword ptr [r13 + 24]
	lea r8, [rbp - 208]
	mov edi, 5
	mov esi, 5
	mov r9, r14
	mov qword ptr [rbp - 192], rax
	lea rax, [rip + text_a796d4]
	vmovdqa xmmword ptr [rbp - 208], xmm0
	mov byte ptr [rbp - 184], 0
	cmp byte ptr [rbp - 208], 0
	cmove r8, rax
	xor edx, edx
	call add_online_menu_row
	mov eax, dword ptr [rip + session_member_count]
.L674c3:
	inc r15
	movsxd rcx, eax
	cmp r15, rcx
	jge .L676b6
.L674d2:
	mov r13, r15
	shl r13, 5
	cmp word ptr [r13 + rbx], 0
	je .L674c3
	add r13, rbx
	test byte ptr [r13 + 4], 1
	jne .L67520
	movzx ecx, word ptr [r13 + 2]
	cmp ecx, 65535
	je .L675b7
	mov esi, 44
	mov rdi, r14
	lea rdx, [rip + aUMs]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	jmp .L675e7
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L67520:
	cmp byte ptr [rip + notice_display_mode], 1
	lea rcx, [rip + aYou]
	jne .L675d0
	mov edx, dword ptr [rip + notice_record]
	lea rcx, [rip + aYou]
	lea eax, [rdx - 131072]
	cmp eax, 4294836225
	.byte 0x0f,0x82,0x7e,0x00,0x00,0x00
	xor eax, eax
	jmp .L6756c
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L67560:
	mov eax, ecx
	mov ecx, edx
	inc eax
.L67566:
	mov edx, ecx
	cmp eax, ecx
	jae .L675bf
.L6756c:
	lea ecx, [rdx + rax]
	shr ecx
	lea esi, [8*rcx]
	mov edi, dword ptr [rsi + r12 + 8]
	cmp edi, 1354289307
	jbe .L67560
	cmp edi, 1354289308
	jne .L67566
	mov eax, dword ptr [rsi + r12 + 12]
	lea rcx, [rip + aYou]
	cmp rax, 1048574
	ja .L675d0
	cmp byte ptr [rax + r12], 0
	lea rcx, [r12 + rax]
	lea rax, [rip + aYou]
	cmove rcx, rax
	jmp .L675d0
.L675b7:
	xor eax, eax
	mov byte ptr [rbp - 128], 0
	jmp .L675e7
.L675bf:
	lea rcx, [rip + aYou]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L675d0:
	mov esi, 44
	mov rdi, r14
	lea rdx, [rip + aS]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
.L675e7:
	test byte ptr [r13 + 4], 2
	mov ecx, 3715918249
	je .L67470
	test eax, eax
	lea rcx, [rip + online_client_text_a7d7a3]
	lea rdx, [rip + byte_a816a4]
	lea r8, [rip + aHost_0]
	cmove rcx, rdx
	cmp byte ptr [rip + notice_display_mode], 1
	jne .L67440
	mov esi, dword ptr [rip + notice_record]
	lea r8, [rip + aHost_0]
	lea edx, [rsi - 131072]
	cmp edx, 4294836225
	jb .L67440
	xor edx, edx
	jmp .L67660
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L67650:
	mov edx, edi
	mov edi, esi
	inc edx
.L67656:
	mov esi, edi
	cmp edx, edi
	jae .L67439
.L67660:
	lea edi, [rsi + rdx]
	shr edi
	lea r8d, [8*rdi]
	mov r9d, dword ptr [r8 + r12 + 8]
	cmp r9d, 2952701294
	jbe .L67650
	cmp r9d, 2952701295
	jne .L67656
	mov edx, dword ptr [r8 + r12 + 12]
	lea r8, [rip + aHost_0]
	cmp rdx, 1048574
	ja .L67440
	cmp byte ptr [rdx + r12], 0
	lea r8, [r12 + rdx]
	lea rdx, [rip + aHost_0]
	cmove r8, rdx
	jmp .L67440
.L676b6:
	cmp byte ptr [rbp - 48], 0
	je .L676eb
	cmp dword ptr [rbp - 56], 2
	lea rax, [rip + aWaitingForPlay]
	lea r8, [rip + aNotInASession]
	mov edi, 5
	mov esi, 5
	mov ecx, 3715918249
	cmove r8, rax
	xor edx, edx
	xor r9d, r9d
	call add_online_menu_row
.L676eb:
	lea r8, [rip + aPrivacy]
	mov edi, 5
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_online_menu_row
	lea r8, [rip + aYourIpAddress]
	lea r9, [rip + aHiddenFromOthe]
	mov edi, 5
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	call add_online_menu_row
	mov ebx, dword ptr [rip + login_state]
	lea r8, [rip + aDiscord]
	mov edi, 7
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_online_menu_row
	movzx ecx, byte ptr [rip + online_status_text]
	movzx eax, byte ptr [rip + data_36c1316]
	mov edx, ecx
	or dl, al
	je .L67812
	test cl, cl
	je .L67774
	lea r9, [rip + online_status_text]
	jmp .L677bc
.L67774:
	cmp al, 11
	jne .L6778a
	cmp byte ptr [rip + data_36c1336], 3
	jne .L6778a
	lea r9, [rip + aJoinTheGoodfee]
	jmp .L677bc
.L6778a:
	cmp al, 3
	jne .L677a0
	cmp dword ptr [rip + last_online_menu_command], 7
	jne .L677a0
	lea r9, [rip + aAllPublicSessi]
	jmp .L677bc
.L677a0:
	lea ecx, [rax - 1]
	xor edx, edx
	movzx eax, al
	cmp cl, 23
	lea rcx, [rip + online_client_pointer_a36ec0]
	cmovae eax, edx
	movzx eax, al
	mov r9, qword ptr [rcx + 8*rax]
.L677bc:
	lea r8, [rip + aMessage]
	mov edi, 7
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	call add_online_menu_row
	cmp byte ptr [rip + online_status_text], 0
	je .L67812
	movzx eax, byte ptr [rip + online_client_data_441776b]
	test rax, rax
	je .L67812
	mov edx, 4294967295
	movzx ecx, byte ptr [rip + online_status_revision]
	add eax, edx
	lea rdx, [rip + player_list_rows]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov byte ptr [rax + rdx + 37706], cl
.L67812:
	mov eax, dword ptr [rip + login_state]
	and ebx, -2
	cmp eax, 3
	je .L67991
	cmp eax, 4
	jne .L679bf
	lea r8, [rip + aNickname]
	lea r9, [rip + login_file_record]
	mov edi, 7
	mov esi, 5
	xor edx, edx
	mov ecx, 3234893237
	call add_online_menu_row
	cmp byte ptr [rip + account_display_name], 0
	je .L6789f
	lea rbx, [rbp - 176]
	lea rdx, [rip + aS_3]
	lea rcx, [rip + account_display_name]
	mov esi, 44
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	lea r8, [rip + aUsername]
	mov edi, 7
	mov esi, 5
	xor edx, edx
	mov ecx, 3234893237
	mov r9, rbx
	call add_online_menu_row
.L6789f:
	mov rcx, qword ptr [rip + account_discord_id]
	test rcx, rcx
	je .L6792f
	lea rdx, [rip + aLlu]
	lea rdi, [rbp - 176]
	mov esi, 44
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cmp eax, 7
	jl .L678e7
	add eax, -6
	lea rdi, [rbp - 173]
	mov esi, 42
	mov rdx, rax
	call qword ptr [rip + memset_ptr]
.L678e7:
	lea r8, [rip + aDiscordId]
	lea r9, [rbp - 176]
	mov edi, 7
	mov esi, 5
	xor edx, edx
	mov ecx, 320359723
	call add_online_menu_row
	lea r8, [rip + aDiscordIdVisib]
	lea r9, [rip + aYouAndModerati]
	mov edi, 7
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	call add_online_menu_row
.L6792f:
	mov rax, qword ptr [rip + data_411e660]
	test rax, rax
	je .L67ac5
	lea rbx, [rbp - 128]
	lea rdi, [rbp - 208]
	mov qword ptr [rbp - 208], rax
	mov rsi, rbx
	.byte 0x67,0xe8,0xf6,0xbb,0x00,0x00
	lea r14, [rbp - 176]
	lea rdx, [rip + aYMD]
	mov esi, 44
	mov rcx, rbx
	mov rdi, r14
	call qword ptr [rip + strftime_ptr]
	cmp qword ptr [rip + data_411e660], 0
	lea r9, [rip + aUnknown_0]
	cmovne r9, r14
	jmp .L67acc
.L67991:
	lea r8, [rip + aLogInWithDisco_1]
	lea r9, [rip + aContinueOnYour]
	mov edi, 7
	xor esi, esi
	mov edx, 9
	mov ecx, 3234893237
	call add_online_menu_row
	cmp ebx, 2
	je .L679ec
	jmp .L67aa4
.L679bf:
	cmp ebx, 2
	jne .L67a76
	lea r8, [rip + aLogInWithDisco_1]
	lea r9, [rip + aScanWithYourPh]
	mov edi, 7
	xor esi, esi
	mov edx, 9
	mov ecx, 3234893237
	call add_online_menu_row
.L679ec:
	lea rbx, [rip + login_link_code]
	mov esi, 11
	mov rdi, rbx
	call qword ptr [rip + strnlen_ptr]
	cmp eax, 6
	lea r14, [rbp - 176]
	lea r8, [rip + text_aa52dc]
	lea rax, [rip + byte_a816a4]
	lea r9, [rip + data_411e66d]
	lea rdx, [rip + a5sS6s]
	mov esi, 16
	mov rcx, rbx
	cmovl r8, rax
	cmovl r9, rax
	mov rdi, r14
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	vmovdqa xmm0, xmmword ptr [rbp - 176]
	lea r8, [rip + aCode]
	mov edi, 7
	mov esi, 5
	xor edx, edx
	mov ecx, 320359723
	mov r9, r14
	vmovdqu xmmword ptr [rip + online_menu_subtitle], xmm0
	mov byte ptr [rip + online_client_data_44177a9], 0
	jmp .L67a9f
.L67a76:
	xor r9d, r9d
	cmp eax, 1
	lea r8, [rip + aPleaseWait]
	mov edi, 7
	mov edx, 9
	mov ecx, 3234893237
	cmove r9, r8
	lea r8, [rip + aLogInWithDisco_1]
	xor esi, esi
.L67a9f:
	call add_online_menu_row
.L67aa4:
	lea r8, [rip + aNickname]
	lea r9, [rip + src]
	mov edi, 7
	mov esi, 5
	xor edx, edx
	mov ecx, 3234893237
	jmp .L67b04
.L67ac5:
	lea r9, [rip + aUnknown_0]
.L67acc:
	lea r8, [rip + aLoggedInUntil]
	mov edi, 7
	mov esi, 5
	xor edx, edx
	mov ecx, 4239529510
	call add_online_menu_row
	lea r8, [rip + aLogOut]
	mov edi, 7
	xor esi, esi
	mov edx, 10
	mov ecx, 839449466
	xor r9d, r9d
.L67b04:
	call add_online_menu_row
	lea r8, [rip + aPrivacy]
	mov edi, 7
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_online_menu_row
	lea r8, [rip + aYourDiscordNam]
	lea r9, [rip + aSharedForModer]
	mov edi, 7
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	call add_online_menu_row
	lea r8, [rip + aChatMessages]
	lea r9, [rip + aLoggedForModer]
	mov edi, 7
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	call add_online_menu_row
	lea r8, [rip + aDiscordLoginNe]
	lea r9, [rip + aAllSessions]
	mov edi, 7
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	call add_online_menu_row
	lea r8, [rip + aHotkey]
	lea r9, [rip + aSquareOnSendMe]
	mov edi, 8
	mov esi, 5
	xor edx, edx
	mov ecx, 4239529510
	call add_online_menu_row
	movzx ecx, byte ptr [rip + online_status_text]
	movzx eax, byte ptr [rip + data_36c1316]
	mov edx, ecx
	or dl, al
	je .L67c79
	test cl, cl
	je .L67bdb
	lea r9, [rip + online_status_text]
	jmp .L67c23
.L67bdb:
	cmp al, 11
	jne .L67bf1
	cmp byte ptr [rip + data_36c1336], 3
	jne .L67bf1
	lea r9, [rip + aJoinTheGoodfee]
	jmp .L67c23
.L67bf1:
	cmp al, 3
	jne .L67c07
	cmp dword ptr [rip + last_online_menu_command], 7
	jne .L67c07
	lea r9, [rip + aAllPublicSessi]
	jmp .L67c23
.L67c07:
	lea ecx, [rax - 1]
	xor edx, edx
	movzx eax, al
	cmp cl, 23
	lea rcx, [rip + online_client_pointer_a36ec0]
	cmovae eax, edx
	movzx eax, al
	mov r9, qword ptr [rcx + 8*rax]
.L67c23:
	lea r8, [rip + aMessage]
	mov edi, 8
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	call add_online_menu_row
	cmp byte ptr [rip + online_status_text], 0
	je .L67c79
	movzx eax, byte ptr [rip + online_client_byte_441776c]
	test rax, rax
	je .L67c79
	mov edx, 4294967295
	movzx ecx, byte ptr [rip + online_status_revision]
	add eax, edx
	lea rdx, [rip + player_list_rows]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov byte ptr [rax + rdx + 43082], cl
.L67c79:
	lea r8, [rip + aMessages]
	mov edi, 8
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_online_menu_row
	mov eax, dword ptr [rip + chat_message_count]
	test eax, eax
	je .L67f6c
	mov r15d, 4294967295
	mov r14d, 3435973837
	lea rbx, [rip + server_member_list]
	xor r13d, r13d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L67cc0:
	lea ecx, [rax + r15]
	imul rcx, r14
	shr rcx, 35
	add ecx, ecx
	lea ecx, [rcx + 4*rcx]
	sub eax, ecx
	add eax, r15d
	imul r14, rax, 185
	lea r12, [r14 + rbx + 236]
	mov rdi, r12
	call qword ptr [rip + strlen_ptr]
	cmp eax, 34
	jl .L67ec0
	lea rcx, [r14 + rbx + 212]
	mov eax, 33
	cmp byte ptr [rcx + 57], -65
	jg .L67ec0
	cmp byte ptr [rcx + 56], -65
	mov eax, 32
	jg .L67ec0
	cmp byte ptr [rcx + 55], -65
	mov eax, 31
	jg .L67ec0
	cmp byte ptr [rcx + 54], -65
	mov eax, 30
	jg .L67ec0
	cmp byte ptr [rcx + 53], -65
	mov eax, 29
	jg .L67ec0
	cmp byte ptr [rcx + 52], -65
	mov eax, 28
	jg .L67ec0
	cmp byte ptr [rcx + 51], -65
	mov eax, 27
	jg .L67ec0
	cmp byte ptr [rcx + 50], -65
	mov eax, 26
	jg .L67ec0
	cmp byte ptr [rcx + 49], -65
	mov eax, 25
	jg .L67ec0
	cmp byte ptr [rcx + 48], -65
	mov eax, 24
	jg .L67ec0
	cmp byte ptr [rcx + 47], -65
	mov eax, 23
	jg .L67ec0
	cmp byte ptr [rcx + 46], -65
	mov eax, 22
	jg .L67ec0
	cmp byte ptr [rcx + 45], -65
	mov eax, 21
	jg .L67ec0
	cmp byte ptr [rcx + 44], -65
	mov eax, 20
	jg .L67ec0
	cmp byte ptr [rcx + 43], -65
	mov eax, 19
	jg .L67ec0
	cmp byte ptr [rcx + 42], -65
	mov eax, 18
	jg .L67ec0
	cmp byte ptr [rcx + 41], -65
	mov eax, 17
	jg .L67ec0
	cmp byte ptr [rcx + 40], -65
	mov eax, 16
	jg .L67ec0
	cmp byte ptr [rcx + 39], -65
	mov eax, 15
	jg .L67ec0
	cmp byte ptr [rcx + 38], -65
	mov eax, 14
	jg .L67ec0
	cmp byte ptr [rcx + 37], -65
	mov eax, 13
	jg .L67ec0
	cmp byte ptr [rcx + 36], -65
	mov eax, 12
	.byte 0x0f,0x8f,0x77,0x00,0x00,0x00
	cmp byte ptr [rcx + 35], -65
	mov eax, 11
	jg .L67ec0
	cmp byte ptr [rcx + 34], -65
	mov eax, 10
	jg .L67ec0
	cmp byte ptr [rcx + 33], -65
	mov eax, 9
	jg .L67ec0
	cmp byte ptr [rcx + 32], -65
	mov eax, 8
	jg .L67ec0
	cmp byte ptr [rcx + 31], -65
	mov eax, 7
	jg .L67ec0
	cmp byte ptr [rcx + 30], -65
	mov eax, 6
	jg .L67ec0
	cmp byte ptr [rcx + 29], -65
	mov eax, 5
	jg .L67ec0
	cmp byte ptr [rcx + 28], -65
	mov eax, 4
	jg .L67ec0
	cmp byte ptr [rcx + 27], -65
	mov eax, 3
	jg .L67ec0
	cmp byte ptr [rcx + 26], -65
	mov eax, 2
	jg .L67ec0
	xor eax, eax
	cmp byte ptr [rcx + 25], -64
	setge al
.L67ec0:
	movsxd rcx, eax
	lea r9, [rip + byte_a816a4]
	cmp byte ptr [r12 + rcx], 0
	je .L67ed8
	lea r9, [rip + text_a87ea2]
.L67ed8:
	mov ecx, eax
	mov esi, 44
	lea rdi, [rbp - 128]
	lea rdx, [rip + aSS_5]
	mov r8, r12
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov eax, dword ptr [rip + chat_message_count]
	mov r14d, 3435973837
	lea ecx, [rax + r15]
	imul rcx, r14
	shr rcx, 35
	add ecx, ecx
	lea ecx, [rcx + 4*rcx]
	sub eax, ecx
	mov ecx, 3049956574
	add eax, r15d
	imul rax, rax, 185
	cmp byte ptr [rax + rbx + 396], 0
	je .L67f32
	mov ecx, 2334953135
.L67f32:
	lea r8, [rax + rbx + 212]
	mov edi, 8
	mov esi, 5
	xor edx, edx
	lea r9, [rbp - 128]
	call add_online_menu_row
	cmp r13d, 8
	ja .L67f9e
	mov eax, dword ptr [rip + chat_message_count]
	inc r13d
	dec r15d
	cmp r13d, eax
	jb .L67cc0
	jmp .L67f9e
.L67f6c:
	cmp dword ptr [rip + online_session_status], 2
	lea rax, [rip + aNoMessagesYet]
	lea r8, [rip + aNotInASession]
	mov edi, 8
	mov esi, 5
	mov ecx, 3049956574
	cmove r8, rax
	xor edx, edx
	xor r9d, r9d
	call add_online_menu_row
.L67f9e:
	movzx eax, byte ptr [rip + realtime_session_state]
	xor r15d, r15d
	test al, al
	je .L680cb
	lea r12, [rip + clock_sample_table]
	xor r13d, r13d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L67fc0:
	cmp byte ptr [r13 + r12 + 371976], al
	je .L67fdc
	add r13, 40
	cmp r13, 2560
	jne .L67fc0
	jmp .L680cb
.L67fdc:
	cmp byte ptr [r13 + r12 + 371979], 0
	lea r15, [r13 + r12 + 371976]
	je .L680cb
	cmp dword ptr [rip + online_session_status], 2
	jne .L68193
	cmp dword ptr [rip + clock_sample_table], 0
	je .L68193
	movzx eax, byte ptr [r13 + r12 + 371977]
	lea r9, [rip + aOn]
	lea r8, [rip + aOff]
	mov edi, 9
	mov edx, 22
	mov ecx, 320359723
	mov ebx, eax
	shr bl, 4
	and bl, 3
	test al, 2
	cmove r9, r8
	lea r8, [rip + aPassiveMode]
	xor esi, esi
	call add_online_menu_row
	mov r14b, 1
	cmp bl, 3
	jne .L68116
	movzx ecx, byte ptr [r13 + r12 + 371978]
	lea rbx, [rbp - 128]
	lea rdx, [rip + aU]
	mov esi, 44
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	lea r8, [rip + aTeam]
	mov edi, 9
	xor esi, esi
	mov edx, 23
	mov ecx, 3715918249
	mov r9, rbx
	call add_online_menu_row
	lea r8, [rip + aServerRule]
	lea r9, [rip + aTeams_0]
	mov edi, 9
	mov esi, 5
	xor edx, edx
	mov ecx, 399400416
	call add_online_menu_row
	mov r12b, 1
	jmp .L68170
.L680cb:
	cmp dword ptr [rip + online_session_status], 2
	jne .L68193
	cmp dword ptr [rip + clock_sample_table], 0
	je .L68193
	movzx ebx, byte ptr [rip + realtime_room_flags]
	lea r8, [rip + aPassiveMode]
	lea r9, [rip + aOff]
	mov edi, 9
	xor esi, esi
	mov edx, 22
	mov ecx, 320359723
	xor r14d, r14d
	call add_online_menu_row
	and bl, 3
.L68116:
	lea r8, [rip + aTeam]
	lea r9, [rip + aNoTeamsHere]
	mov edi, 9
	mov esi, 5
	xor edx, edx
	mov ecx, 3715918249
	xor r12d, r12d
	call add_online_menu_row
	movzx eax, bl
	lea rcx, [rip + online_client_data_b061bc]
	lea r8, [rip + aServerRule]
	mov edi, 9
	mov esi, 5
	xor edx, edx
	movsxd r9, dword ptr [rcx + 4*rax]
	add r9, rcx
	mov ecx, 399400416
	call add_online_menu_row
	test r14b, r14b
	je .L681b8
.L68170:
	movzx eax, byte ptr [r15 + 1]
	test al, 8
	jne .L681c4
	test al, 2
	jne .L681cd
	test al, 1
	lea rdx, [rip + aPvpOff]
	lea rcx, [rip + aPvpOn]
	cmove rcx, rdx
	jmp .L681d4
.L68193:
	lea r8, [rip + aNotInASession]
	mov edi, 9
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	xor r9d, r9d
	call add_online_menu_row
	jmp .L687a3
.L681b8:
	lea rbx, [rip + aNotAvailableYe]
	jmp .L6829c
.L681c4:
	lea rcx, [rip + aLeavingPassive]
	jmp .L681d4
.L681cd:
	lea rcx, [rip + aPassive]
.L681d4:
	movzx edi, byte ptr [rcx]
	test dil, dil
	je .L68212
	lea rsi, [rcx + 1]
	mov edx, 2166136261
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L681f0:
	movzx edi, dil
	xor edi, edx
	imul edx, edi, 16777619
	movzx edi, byte ptr [rsi]
	inc rsi
	test dil, dil
	jne .L681f0
	cmp byte ptr [rip + notice_display_mode], 1
	je .L68220
	jmp .L6823a
.L68212:
	mov edx, 2166136261
	cmp byte ptr [rip + notice_display_mode], 1
	jne .L6823a
.L68220:
	mov r8d, dword ptr [rip + notice_record]
	lea esi, [r8 - 131072]
	cmp esi, 4294836225
	jae .L6831d
.L6823a:
	test al, 4
	lea rbx, [rbp - 128]
	lea rax, [rip + byte_a816a4]
	lea r8, [rip + aLocked]
	lea rdx, [rip + aSS_3]
	mov esi, 44
	mov r14d, 44
	cmove r8, rax
	mov rdi, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	test r12b, r12b
	je .L6829c
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	movzx ecx, byte ptr [r15 + 2]
	sub r14, rax
	lea rdi, [rbp + rax - 128]
	lea rdx, [rip + aTeamU]
	xor eax, eax
	mov rsi, r14
	call qword ptr [rip + snprintf_ptr]
.L6829c:
	lea r8, [rip + aMyPvpState]
	mov edi, 9
	mov esi, 5
	xor edx, edx
	mov ecx, 3234893237
	mov r9, rbx
	call add_online_menu_row
	lea r8, [rip + aAskTheServer]
	mov edi, 9
	xor esi, esi
	mov edx, 24
	mov ecx, 1097807148
	xor r9d, r9d
	call add_online_menu_row
	movzx ecx, byte ptr [rip + online_status_text]
	movzx eax, byte ptr [rip + data_36c1316]
	mov edx, ecx
	or dl, al
	je .L6841f
	test cl, cl
	je .L68304
	lea r9, [rip + online_status_text]
	jmp .L683c9
.L68304:
	cmp al, 11
	jne .L6837f
	cmp byte ptr [rip + data_36c1336], 3
	jne .L6837f
	lea r9, [rip + aJoinTheGoodfee]
	jmp .L683c9
.L6831d:
	xor edi, edi
	lea rsi, [rip + notice_record]
	jmp .L68344
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L68330:
	mov edi, r9d
	mov r9d, r8d
	inc edi
.L68338:
	mov r8d, r9d
	cmp edi, r9d
	jae .L6823a
.L68344:
	lea r9d, [r8 + rdi]
	shr r9d
	lea r10d, [8*r9]
	cmp dword ptr [r10 + rsi + 8], edx
	jb .L68330
	ja .L68338
	mov edx, dword ptr [r10 + rsi + 12]
	cmp rdx, 1048574
	ja .L6823a
	cmp byte ptr [rdx + rsi], 0
	lea rdi, [rsi + rdx]
	cmovne rcx, rdi
	jmp .L6823a
.L6837f:
	cmp al, 3
	jne .L683ad
	cmp dword ptr [rip + last_online_menu_command], 7
	jne .L683ad
	lea r9, [rip + aAllPublicSessi]
	jmp .L683c9
.L68395:
	lea r9, [rip + aConnectionLost]
	jmp .L66ae4
.L683a1:
	lea r9, [rip + aConnectionLost]
	jmp .L66ce4
.L683ad:
	lea ecx, [rax - 1]
	xor edx, edx
	movzx eax, al
	cmp cl, 23
	lea rcx, [rip + online_client_pointer_a36ec0]
	cmovae eax, edx
	movzx eax, al
	mov r9, qword ptr [rcx + 8*rax]
.L683c9:
	lea r8, [rip + aMessage]
	mov edi, 9
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	call add_online_menu_row
	cmp byte ptr [rip + online_status_text], 0
	je .L6841f
	movzx eax, byte ptr [rip + has_player_list_header]
	test rax, rax
	je .L6841f
	mov edx, 4294967295
	movzx ecx, byte ptr [rip + online_status_revision]
	add eax, edx
	lea rdx, [rip + player_list_rows]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov byte ptr [rax + rdx + 48458], cl
.L6841f:
	lea r8, [rip + aPlayers]
	mov edi, 9
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_online_menu_row
	movzx eax, byte ptr [rip + realtime_session_state]
	lea rbx, [rip + clock_sample_table]
	lea r15, [rbp - 128]
	lea r12, [rip + notice_record]
	xor r14d, r14d
	jmp .L68494
.L6845a:
	mov word ptr [rbp - 128], 63
.L68460:
	mov edi, 9
	mov esi, 5
	xor edx, edx
	mov ecx, 3715918249
	lea r8, [rbp - 176]
	mov r9, r15
	call add_online_menu_row
	movzx eax, byte ptr [rip + realtime_session_state]
.L68487:
	inc r14
	cmp r14, 64
	je .L686d9
.L68494:
	lea rcx, [r14 + 4*r14]
	movzx edx, byte ptr [rbx + 8*rcx + 371976]
	test dl, dl
	je .L68487
	cmp dl, al
	je .L68487
	lea r13, [rbx + 8*rcx + 371976]
	mov esi, 44
	lea rdi, [rbp - 176]
	lea rdx, [rip + aS]
	xor eax, eax
	lea rcx, [r13 + 16]
	call qword ptr [rip + snprintf_ptr]
	cmp byte ptr [r13 + 3], 0
	je .L6845a
	movzx eax, byte ptr [r13 + 1]
	mov ecx, eax
	not cl
	test cl, 48
	jne .L68555
	lea rcx, [rip + aLeavingPassive]
	test al, 8
	jne .L6850e
	lea rcx, [rip + aPassive]
	test al, 2
	jne .L6850e
	test al, 1
	lea rcx, [rip + aPvpOn]
	lea rdx, [rip + aPvpOff]
	cmove rcx, rdx
.L6850e:
	movzx esi, byte ptr [rcx]
	test sil, sil
	je .L685b2
	lea rdx, [rcx + 1]
	mov eax, 2166136261
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L68530:
	movzx esi, sil
	xor esi, eax
	imul eax, esi, 16777619
	movzx esi, byte ptr [rdx]
	inc rdx
	test sil, sil
	jne .L68530
	cmp byte ptr [rip + notice_display_mode], 1
	je .L685c0
	.byte 0xe9,0x7f,0x00,0x00,0x00
.L68555:
	lea rcx, [rip + aLeavingPassive]
	test al, 8
	jne .L6857f
	lea rcx, [rip + aPassive]
	test al, 2
	jne .L6857f
	test al, 1
	lea rcx, [rip + aPvpOn]
	lea rdx, [rip + aPvpOff]
	cmove rcx, rdx
.L6857f:
	movzx esi, byte ptr [rcx]
	test sil, sil
	je .L685f5
	lea rdx, [rcx + 1]
	mov eax, 2166136261
.L68590:
	movzx esi, sil
	xor esi, eax
	imul eax, esi, 16777619
	movzx esi, byte ptr [rdx]
	inc rdx
	test sil, sil
	jne .L68590
	cmp byte ptr [rip + notice_display_mode], 1
	je .L68603
	jmp .L68617
.L685b2:
	mov eax, 2166136261
	cmp byte ptr [rip + notice_display_mode], 1
	jne .L685d4
.L685c0:
	mov esi, dword ptr [rip + notice_record]
	lea edx, [rsi - 131072]
	cmp edx, 4294836225
	jae .L68633
.L685d4:
	movzx r8d, byte ptr [r13 + 2]
	mov esi, 44
	mov rdi, r15
	lea rdx, [rip + aSTeamU]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	jmp .L68460
.L685f5:
	mov eax, 2166136261
	cmp byte ptr [rip + notice_display_mode], 1
	jne .L68617
.L68603:
	mov esi, dword ptr [rip + notice_record]
	lea edx, [rsi - 131072]
	cmp edx, 4294836225
	jae .L68685
.L68617:
	mov esi, 44
	mov rdi, r15
	lea rdx, [rip + aS]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	jmp .L68460
.L68633:
	xor edx, edx
	jmp .L6864c
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L68640:
	mov edx, edi
	mov edi, esi
	inc edx
.L68646:
	mov esi, edi
	cmp edx, edi
	jae .L685d4
.L6864c:
	lea edi, [rsi + rdx]
	shr edi
	lea r8d, [8*rdi]
	cmp dword ptr [r8 + r12 + 8], eax
	jb .L68640
	ja .L68646
	mov eax, dword ptr [r8 + r12 + 12]
	cmp rax, 1048574
	ja .L685d4
	cmp byte ptr [rax + r12], 0
	lea rdx, [r12 + rax]
	cmovne rcx, rdx
	jmp .L685d4
.L68685:
	xor edx, edx
	jmp .L686a0
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L68690:
	mov edx, edi
	mov edi, esi
	inc edx
.L68696:
	mov esi, edi
	cmp edx, edi
	jae .L68617
.L686a0:
	lea edi, [rsi + rdx]
	shr edi
	lea r8d, [8*rdi]
	cmp dword ptr [r8 + r12 + 8], eax
	jb .L68690
	ja .L68696
	mov eax, dword ptr [r8 + r12 + 12]
	cmp rax, 1048574
	ja .L68617
	cmp byte ptr [rax + r12], 0
	lea rdx, [r12 + rax]
	cmovne rcx, rdx
	jmp .L68617
.L686d9:
	lea r8, [rip + aServerReplies]
	mov edi, 9
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_online_menu_row
	mov ecx, dword ptr [rip + realtime_event_stage]
	mov eax, 3
	cmp ecx, 4
	cmovge eax, ecx
	lea edx, [rax - 3]
	cmp edx, ecx
	jge .L687a3
	mov r13d, eax
	lea r15, [rip + byte_a816a4]
	lea r14, [rip + a29sS]
	lea r12, [rbp - 176]
	imul rax, r13, 201
	add r13, -3
	lea rbx, [rax + rbx + 599271]
	nop dword ptr [rax]
.L68740:
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	cmp rax, 30
	mov r8, r15
	lea rax, [rip + text_a87ea2]
	mov esi, 44
	mov rdi, r12
	mov rdx, r14
	mov rcx, rbx
	cmovae r8, rax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov edi, 9
	mov esi, 5
	xor edx, edx
	mov ecx, 3049956574
	mov r8, r12
	xor r9d, r9d
	call add_online_menu_row
	movsxd rax, dword ptr [rip + realtime_event_stage]
	inc r13
	add rbx, 201
	cmp r13, rax
	jl .L68740
.L687a3:
	cmp dword ptr [rip + online_session_status], 2
	lea r13, [rip + aOff]
	jne .L68a3c
	cmp dword ptr [rip + clock_sample_table], 0
	je .L68a3c
	movzx eax, byte ptr [rip + realtime_session_state]
	xor r9d, r9d
	lea r11, [rip + clock_sample_table]
	xor ecx, ecx
	mov r10d, eax
	jmp .L687ee
.L687dc:
	xor edx, edx
.L687de:
	inc r9d
	mov byte ptr [rbp + rdx - 128], cl
.L687e5:
	inc rcx
	cmp rcx, 64
	je .L68847
.L687ee:
	lea rdx, [rcx + 4*rcx]
	movzx edx, byte ptr [r11 + 8*rdx + 371976]
	test dl, dl
	je .L687e5
	movzx esi, r10b
	movzx edi, dl
	cmp dl, sil
	cmovae edi, esi
	mov r10d, edi
	cmp dl, al
	je .L687e5
	test r9d, r9d
	je .L687dc
	movsxd rsi, r9d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L68820:
	movzx edi, byte ptr [rbp + rsi - 129]
	lea r8, [rdi + 4*rdi]
	cmp byte ptr [r11 + 8*r8 + 371976], dl
	jbe .L68842
	mov byte ptr [rbp + rsi - 128], dil
	dec rsi
	jne .L68820
	xor esi, esi
.L68842:
	movsxd rdx, esi
	jmp .L687de
.L68847:
	mov qword ptr [rbp - 48], r9
	test r9d, r9d
	jle .L68918
	mov eax, dword ptr [rbp - 48]
	xor r12d, r12d
	mov qword ptr [rbp - 56], rax
	jmp .L68877
.L68860:
	inc r12
	mov r10d, r15d
	lea r11, [rip + clock_sample_table]
	cmp qword ptr [rbp - 56], r12
	je .L68918
.L68877:
	movzx ebx, byte ptr [rbp + r12 - 128]
	lea r9, [rip + aHost_0]
	mov r15d, r10d
	mov r14d, 3715918249
	mov ecx, 399400416
	lea r13, [rbx + 4*rbx]
	movzx eax, byte ptr [r11 + 8*r13 + 371976]
	cmp al, r10b
	cmove r14d, ecx
	je .L688c5
	movzx edi, al
	lea rsi, [rbp - 176]
	call format_player_distance
	lea r11, [rip + clock_sample_table]
	lea r9, [rbp - 176]
.L688c5:
	lea r8, [r11 + 8*r13 + 371992]
	mov edi, 10
	mov esi, 1
	mov edx, 11
	mov ecx, r14d
	call add_online_menu_row
	movzx eax, byte ptr [rip + online_client_byte_441776e]
	test rax, rax
	je .L68860
	mov ecx, 4294967295
	inc bl
	add eax, ecx
	lea rcx, [rip + player_list_rows]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov byte ptr [rax + rcx + 53835], bl
	jmp .L68860
.L68918:
	movzx ebx, byte ptr [rip + notice_setting_byte]
	mov rsi, qword ptr [rbp - 48]
	test esi, esi
	lea eax, [rbx - 1]
	setne cl
	cmp eax, 64
	setb dl
	test cl, dl
	je .L68a17
	mov eax, eax
	lea r13, [rip + aOff]
	lea rcx, [rax + 4*rax]
	movzx eax, byte ptr [r11 + 8*rcx + 371976]
	test al, al
	je .L68a22
	cmp al, byte ptr [rip + realtime_session_state]
	je .L68a22
	lea r12, [r11 + 8*rcx + 371976]
	movzx ecx, byte ptr [rip + online_page_notice_kind]
	test rcx, rcx
	je .L68991
	lea r15, [rip + online_client_data_41b37e8]
	.byte 0x66,0x90
.L68980:
	cmp byte ptr [r15], al
	je .L68994
	add r15, 168
	dec rcx
	jne .L68980
.L68991:
	xor r15d, r15d
.L68994:
	lea r8, [r12 + 16]
	mov edi, 11
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_online_menu_row
	movzx edi, byte ptr [r12]
	lea r12, [rbp - 176]
	lea r14d, [rbx + 63]
	mov rsi, r12
	call format_player_distance
	lea r8, [rip + aTeleportToThem]
	mov edi, 11
	xor esi, esi
	mov edx, r14d
	mov ecx, 3384586826
	mov r9, r12
	call add_online_menu_row
	test r15, r15
	je .L68ad6
	cmp byte ptr [r15 + 15], 0
	je .L68ad6
	lea edx, [rbx + 127]
	lea r8, [rip + aGetIntoTheirCa]
	mov edi, 11
	xor esi, esi
	mov ecx, 2475073858
	xor r9d, r9d
	jmp .L68af5
.L68a17:
	lea r13, [rip + aOff]
	test esi, esi
	je .L68a3c
.L68a22:
	lea r8, [rip + aTheyLeft]
	mov edi, 11
	mov esi, 5
	xor edx, edx
	mov ecx, 3715918249
	jmp .L68a73
.L68a3c:
	lea rbx, [rip + aNoOtherPlayers]
	mov edi, 11
	mov esi, 5
	xor edx, edx
	mov ecx, 3715918249
	xor r9d, r9d
	mov r8, rbx
	call add_online_menu_row
	mov edi, 10
	mov esi, 5
	xor edx, edx
	mov ecx, 3715918249
	mov r8, rbx
.L68a73:
	xor r9d, r9d
	call add_online_menu_row
	movzx ecx, byte ptr [rip + online_status_text]
	movzx eax, byte ptr [rip + data_36c1316]
	lea r15, [rip + aOn]
	mov edx, ecx
	or dl, al
	je .L68b8c
	test cl, cl
	je .L68aaa
	lea r9, [rip + online_status_text]
	jmp .L68b36
.L68aaa:
	cmp al, 11
	jne .L68ac0
	cmp byte ptr [rip + data_36c1336], 3
	jne .L68ac0
	lea r9, [rip + aJoinTheGoodfee]
	jmp .L68b36
.L68ac0:
	cmp al, 3
	jne .L68b1a
	cmp dword ptr [rip + last_online_menu_command], 7
	jne .L68b1a
	lea r9, [rip + aAllPublicSessi]
	jmp .L68b36
.L68ad6:
	lea r8, [rip + aGetIntoTheirCa]
	lea r9, [rip + aNotInACar]
	mov edi, 11
	mov esi, 5
	xor edx, edx
	mov ecx, 320359723
.L68af5:
	call add_online_menu_row
	add ebx, 191
	lea r8, [rip + aSetAWaypointTo]
	mov edi, 11
	xor esi, esi
	mov ecx, 399400416
	mov edx, ebx
	jmp .L68a73
.L68b1a:
	lea ecx, [rax - 1]
	xor edx, edx
	movzx eax, al
	cmp cl, 23
	lea rcx, [rip + online_client_pointer_a36ec0]
	cmovae eax, edx
	movzx eax, al
	mov r9, qword ptr [rcx + 8*rax]
.L68b36:
	lea r8, [rip + aMessage]
	mov edi, 11
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	call add_online_menu_row
	cmp byte ptr [rip + online_status_text], 0
	je .L68b8c
	movzx eax, byte ptr [rip + online_client_byte_441776f]
	test rax, rax
	je .L68b8c
	mov edx, 4294967295
	movzx ecx, byte ptr [rip + online_status_revision]
	add eax, edx
	lea rdx, [rip + player_list_rows]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov byte ptr [rax + rdx + 59210], cl
.L68b8c:
	lea r8, [rip + aSpectate]
	lea r9, [rip + aAdminsOnly]
	mov edi, 10
	mov esi, 5
	xor edx, edx
	mov ecx, 320359723
	call add_online_menu_row
	cmp dword ptr [rip + realtime_notification_count], 0
	je .L68c28
	movzx eax, word ptr [rip + realtime_session_seconds]
	lea r9, [rip + aHostOnly]
	imul ecx, eax, 34953
	shr ecx, 21
	imul edx, ecx, 60
	sub eax, edx
	cmp byte ptr [rip + notice_display_mode], 1
	movzx r8d, ax
	jne .L68bf9
	mov esi, dword ptr [rip + notice_record]
	lea eax, [rsi - 131072]
	cmp eax, 4294836225
	jae .L68e85
.L68bf9:
	lea rbx, [rbp - 128]
	lea rdx, [rip + a02u02uS]
	mov esi, 44
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	cmp dword ptr [rip + realtime_notification_count], 0
	lea r9, [rip + aHostOnly_0]
	cmovne r9, rbx
	jmp .L68c2f
.L68c28:
	lea r9, [rip + aHostOnly_0]
.L68c2f:
	lea r8, [rip + aTimeOfDay]
	mov edi, 12
	mov esi, 5
	xor edx, edx
	mov ecx, 4239529510
	call add_online_menu_row
	lea r14, [rip + aHostOnly_0]
	lea r8, [rip + aWeather]
	mov edi, 12
	mov esi, 5
	xor edx, edx
	mov ecx, 1097807148
	mov r9, r14
	call add_online_menu_row
	lea r8, [rip + aFreezeTime]
	mov edi, 12
	mov esi, 5
	xor edx, edx
	mov ecx, 4239529510
	mov r9, r14
	call add_online_menu_row
	cmp byte ptr [rip + online_client_data_411fd3b], 0
	cmove r15, r13
	movzx ecx, byte ptr [r15]
	test cl, cl
	je .L68cc7
	lea rax, [r15 + 1]
	mov edx, 2166136261
	nop
.L68cb0:
	movzx ecx, cl
	xor ecx, edx
	imul edx, ecx, 16777619
	movzx ecx, byte ptr [rax]
	inc rax
	test cl, cl
	jne .L68cb0
	jmp .L68ccc
.L68cc7:
	mov edx, 2166136261
.L68ccc:
	cmp byte ptr [rip + notice_display_mode], 1
	lea r8, [rip + aHostOnly]
	jne .L68cf3
	mov ecx, dword ptr [rip + notice_record]
	lea eax, [rcx - 131072]
	cmp eax, 4294836225
	jae .L68dab
.L68cf3:
	lea r12, [rbp - 128]
	lea rdx, [rip + aSS_8]
	mov esi, 44
	mov rcx, r15
	xor eax, eax
	xor ebx, ebx
	mov rdi, r12
	call qword ptr [rip + snprintf_ptr]
	cmp dword ptr [rip + clock_sample_table], 0
	mov r9, r12
	lea r8, [rip + aTraffic]
	mov edi, 12
	mov esi, 5
	mov ecx, 2475073858
	cmove r9, r14
	cmp dword ptr [rip + online_session_status], 2
	cmovne r9, r14
	xor edx, edx
	call add_online_menu_row
	cmp dword ptr [rip + clock_sample_table], 0
	lea r8, [rip + aPeopleOnFoot]
	mov edi, 12
	mov esi, 5
	mov ecx, 3234893237
	cmove r12, r14
	cmp dword ptr [rip + online_session_status], 2
	cmovne r12, r14
	xor edx, edx
	mov r9, r12
	call add_online_menu_row
	movzx ecx, byte ptr [rip + online_status_text]
	movzx eax, byte ptr [rip + data_36c1316]
	mov edx, ecx
	or dl, al
	je .L68f76
	test cl, cl
	je .L68e6c
	lea r9, [rip + online_status_text]
	jmp .L68f20
.L68dab:
	xor esi, esi
	lea rax, [rip + notice_record]
	mov r9d, ecx
	jmp .L68dce
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L68dc0:
	mov esi, edi
	mov edi, r9d
	inc esi
.L68dc7:
	mov r9d, edi
	cmp esi, edi
	jae .L68dff
.L68dce:
	lea edi, [r9 + rsi]
	shr edi
	lea r10d, [8*rdi]
	cmp dword ptr [r10 + rax + 8], edx
	jb .L68dc0
	ja .L68dc7
	mov edx, dword ptr [r10 + rax + 12]
	cmp rdx, 1048574
	ja .L68dff
	cmp byte ptr [rdx + rax], 0
	lea rsi, [rax + rdx]
	cmovne r15, rsi
.L68dff:
	xor edx, edx
	jmp .L68e20
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L68e10:
	mov edx, esi
	mov esi, ecx
	inc edx
.L68e16:
	mov ecx, esi
	cmp edx, esi
	jae .L68cf3
.L68e20:
	lea esi, [rcx + rdx]
	shr esi
	lea edi, [8*rsi]
	mov r9d, dword ptr [rdi + rax + 8]
	cmp r9d, 1416790286
	jbe .L68e10
	cmp r9d, 1416790287
	jne .L68e16
	mov ecx, dword ptr [rdi + rax + 12]
	cmp rcx, 1048574
	ja .L68cf3
	cmp byte ptr [rcx + rax], 0
	lea rdx, [rax + rcx]
	lea r8, [rip + aHostOnly]
	cmovne r8, rdx
	jmp .L68cf3
.L68e6c:
	cmp al, 11
	jne .L68eee
	cmp byte ptr [rip + data_36c1336], 3
	jne .L68eee
	lea r9, [rip + aJoinTheGoodfee]
	jmp .L68f20
.L68e85:
	xor edx, edx
	lea rax, [rip + notice_record]
	jmp .L68ea0
.L68e90:
	mov edx, edi
	mov edi, esi
	inc edx
.L68e96:
	mov esi, edi
	cmp edx, edi
	jae .L68bf9
.L68ea0:
	lea edi, [rsi + rdx]
	shr edi
	lea r10d, [8*rdi]
	mov r11d, dword ptr [r10 + rax + 8]
	cmp r11d, 1416790286
	jbe .L68e90
	cmp r11d, 1416790287
	jne .L68e96
	mov edx, dword ptr [r10 + rax + 12]
	cmp rdx, 1048574
	ja .L68bf9
	cmp byte ptr [rdx + rax], 0
	lea rsi, [rax + rdx]
	lea r9, [rip + aHostOnly]
	cmovne r9, rsi
	jmp .L68bf9
.L68eee:
	cmp al, 3
	jne .L68f04
	cmp dword ptr [rip + last_online_menu_command], 7
	jne .L68f04
	lea r9, [rip + aAllPublicSessi]
	jmp .L68f20
.L68f04:
	lea ecx, [rax - 1]
	xor edx, edx
	movzx eax, al
	cmp cl, 23
	lea rcx, [rip + online_client_pointer_a36ec0]
	cmovae eax, edx
	movzx eax, al
	mov r9, qword ptr [rcx + 8*rax]
.L68f20:
	lea r8, [rip + aMessage]
	mov edi, 13
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	call add_online_menu_row
	cmp byte ptr [rip + online_status_text], 0
	je .L68f76
	movzx eax, byte ptr [rip + online_client_byte_4417771]
	test rax, rax
	je .L68f76
	mov edx, 4294967295
	movzx ecx, byte ptr [rip + online_status_revision]
	add eax, edx
	lea rdx, [rip + player_list_rows]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov byte ptr [rax + rdx + 69962], cl
.L68f76:
	cmp dword ptr [rip + online_session_status], 2
	jne .L693fb
	cmp dword ptr [rip + clock_sample_table], 0
	je .L693fb
	movzx eax, byte ptr [rip + realtime_player_table]
	movzx ecx, byte ptr [rip + online_client_byte_417aa60]
	movzx edx, byte ptr [rip + online_client_byte_417aa88]
	movzx esi, byte ptr [rip + online_client_byte_417aab0]
	movzx edi, byte ptr [rip + online_client_byte_417aad8]
	movzx r8d, byte ptr [rip + online_client_byte_417ab00]
	movzx r9d, byte ptr [rip + online_client_byte_417ab28]
	movzx r10d, byte ptr [rip + online_client_byte_417ab50]
	vpbroadcastb xmm0, byte ptr [rip + realtime_session_state]
	vpxor xmm3, xmm3, xmm3
	vmovd xmm1, eax
	movzx eax, byte ptr [rip + online_client_byte_417ab78]
	vpinsrb xmm1, xmm1, ecx, 1
	movzx ecx, byte ptr [rip + online_client_byte_417aba0]
	vpinsrb xmm1, xmm1, edx, 2
	vmovd xmm2, eax
	movzx edx, byte ptr [rip + online_client_byte_417abc8]
	movzx eax, byte ptr [rip + online_client_byte_417acb8]
	vpinsrb xmm1, xmm1, esi, 3
	movzx esi, byte ptr [rip + online_client_byte_417abf0]
	vpinsrb xmm1, xmm1, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_417ac18]
	vpinsrb xmm1, xmm1, r8d, 5
	vpinsrb xmm2, xmm2, ecx, 1
	movzx r8d, byte ptr [rip + online_client_byte_417ac40]
	movzx ecx, byte ptr [rip + online_client_byte_417ace0]
	vpinsrb xmm1, xmm1, r9d, 6
	vpinsrb xmm2, xmm2, edx, 2
	movzx r9d, byte ptr [rip + online_client_byte_417ac68]
	movzx edx, byte ptr [rip + online_client_byte_417ad08]
	vpinsrb xmm2, xmm2, esi, 3
	vpinsrb xmm1, xmm1, r10d, 7
	movzx r10d, byte ptr [rip + online_client_byte_417ac90]
	movzx esi, byte ptr [rip + online_client_byte_417ad30]
	vpinsrb xmm2, xmm2, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_417ad58]
	vpinsrb xmm2, xmm2, r8d, 5
	movzx r8d, byte ptr [rip + online_client_byte_417ad80]
	vpinsrb xmm2, xmm2, r9d, 6
	movzx r9d, byte ptr [rip + online_client_byte_417ada8]
	vpinsrb xmm4, xmm2, r10d, 7
	vmovd xmm2, eax
	movzx r10d, byte ptr [rip + online_client_byte_417add0]
	movzx eax, byte ptr [rip + online_client_byte_417adf8]
	vpcmpeqb xmm7, xmm4, xmm3
	vpcmpeqb xmm4, xmm4, xmm0
	vpor xmm4, xmm7, xmm4
	vpinsrb xmm2, xmm2, ecx, 1
	movzx ecx, byte ptr [rip + online_client_byte_417ae20]
	vpinsrb xmm2, xmm2, edx, 2
	movzx edx, byte ptr [rip + online_client_byte_417ae48]
	vpinsrb xmm2, xmm2, esi, 3
	movzx esi, byte ptr [rip + online_client_byte_417ae70]
	vpinsrb xmm2, xmm2, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_417ae98]
	vpinsrb xmm2, xmm2, r8d, 5
	movzx r8d, byte ptr [rip + online_client_byte_417aec0]
	vpinsrb xmm2, xmm2, r9d, 6
	movzx r9d, byte ptr [rip + online_client_byte_417aee8]
	vpinsrb xmm5, xmm2, r10d, 7
	vmovd xmm2, eax
	movzx r10d, byte ptr [rip + online_client_byte_417af10]
	movzx eax, byte ptr [rip + online_client_byte_417af38]
	vpcmpeqb xmm8, xmm5, xmm3
	vpcmpeqb xmm5, xmm5, xmm0
	vpor xmm5, xmm8, xmm5
	vpinsrb xmm2, xmm2, ecx, 1
	movzx ecx, byte ptr [rip + online_client_byte_417af60]
	vpinsrb xmm2, xmm2, edx, 2
	movzx edx, byte ptr [rip + online_client_byte_417af88]
	vpinsrb xmm2, xmm2, esi, 3
	movzx esi, byte ptr [rip + online_client_byte_417afb0]
	vpinsrb xmm2, xmm2, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_417afd8]
	vpinsrb xmm2, xmm2, r8d, 5
	movzx r8d, byte ptr [rip + online_client_byte_417b000]
	vpinsrb xmm2, xmm2, r9d, 6
	movzx r9d, byte ptr [rip + online_client_byte_417b028]
	vpinsrb xmm6, xmm2, r10d, 7
	vpcmpeqb xmm2, xmm1, xmm3
	vpcmpeqb xmm1, xmm1, xmm0
	movzx r10d, byte ptr [rip + online_client_byte_417b050]
	vpcmpeqb xmm9, xmm6, xmm3
	vpcmpeqb xmm6, xmm6, xmm0
	vpor xmm1, xmm2, xmm1
	vpcmpeqd xmm2, xmm2, xmm2
	vpor xmm6, xmm9, xmm6
	vpxor xmm1, xmm1, xmm2
	vpxor xmm4, xmm4, xmm2
	vpxor xmm5, xmm5, xmm2
	vpxor xmm8, xmm6, xmm2
	vpmovzxbd ymm6, xmm1
	vpbroadcastd ymm1, dword ptr [rip + int_aedf08]
	vpmovzxbd ymm4, xmm4
	vpmovzxbd ymm5, xmm5
	vpand ymm7, ymm4, ymm1
	vpmovzxbd ymm4, xmm8
	vmovd xmm8, eax
	movzx eax, byte ptr [rip + online_client_byte_417b078]
	vpand ymm6, ymm6, ymm1
	vpand ymm5, ymm5, ymm1
	vpinsrb xmm8, xmm8, ecx, 1
	movzx ecx, byte ptr [rip + online_client_byte_417b0a0]
	vpinsrb xmm8, xmm8, edx, 2
	vmovd xmm9, eax
	movzx eax, byte ptr [rip + online_client_byte_417b1b8]
	movzx edx, byte ptr [rip + online_client_byte_417b0c8]
	vpand ymm4, ymm4, ymm1
	vpinsrb xmm8, xmm8, esi, 3
	movzx esi, byte ptr [rip + online_client_byte_417b0f0]
	vpinsrb xmm8, xmm8, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_417b118]
	vpinsrb xmm8, xmm8, r8d, 5
	vpinsrb xmm9, xmm9, ecx, 1
	movzx r8d, byte ptr [rip + online_client_byte_417b140]
	movzx ecx, byte ptr [rip + online_client_byte_417b1e0]
	vpinsrb xmm8, xmm8, r9d, 6
	vpinsrb xmm9, xmm9, edx, 2
	vmovd xmm10, eax
	movzx eax, byte ptr [rip + online_client_byte_417b2f8]
	movzx r9d, byte ptr [rip + online_client_byte_417b168]
	movzx edx, byte ptr [rip + online_client_byte_417b208]
	vpinsrb xmm9, xmm9, esi, 3
	vpinsrb xmm8, xmm8, r10d, 7
	movzx r10d, byte ptr [rip + online_client_byte_417b190]
	movzx esi, byte ptr [rip + online_client_byte_417b230]
	vpinsrb xmm9, xmm9, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_417b258]
	vpcmpeqb xmm12, xmm8, xmm3
	vpcmpeqb xmm8, xmm8, xmm0
	vpinsrb xmm9, xmm9, r8d, 5
	vpinsrb xmm10, xmm10, ecx, 1
	movzx r8d, byte ptr [rip + online_client_byte_417b280]
	movzx ecx, byte ptr [rip + online_client_byte_417b320]
	vpor xmm8, xmm12, xmm8
	vpinsrb xmm9, xmm9, r9d, 6
	vpinsrb xmm10, xmm10, edx, 2
	vmovd xmm11, eax
	movzx r9d, byte ptr [rip + online_client_byte_417b2a8]
	movzx edx, byte ptr [rip + online_client_byte_417b348]
	vpinsrb xmm10, xmm10, esi, 3
	vpinsrb xmm9, xmm9, r10d, 7
	movzx r10d, byte ptr [rip + online_client_byte_417b2d0]
	movzx esi, byte ptr [rip + online_client_byte_417b370]
	vpinsrb xmm10, xmm10, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_417b398]
	vpcmpeqb xmm13, xmm9, xmm3
	vpcmpeqb xmm9, xmm9, xmm0
	vpinsrb xmm10, xmm10, r8d, 5
	vpinsrb xmm11, xmm11, ecx, 1
	movzx r8d, byte ptr [rip + online_client_byte_417b3c0]
	vpor xmm9, xmm13, xmm9
	vpinsrb xmm10, xmm10, r9d, 6
	vpinsrb xmm11, xmm11, edx, 2
	movzx r9d, byte ptr [rip + online_client_byte_417b3e8]
	vpinsrb xmm10, xmm10, r10d, 7
	vpinsrb xmm11, xmm11, esi, 3
	movzx r10d, byte ptr [rip + online_client_byte_417b410]
	vpinsrb xmm11, xmm11, edi, 4
	vpcmpeqb xmm14, xmm10, xmm3
	vpcmpeqb xmm10, xmm10, xmm0
	vpinsrb xmm11, xmm11, r8d, 5
	vpor xmm10, xmm14, xmm10
	vpinsrb xmm11, xmm11, r9d, 6
	vpinsrb xmm11, xmm11, r10d, 7
	vpcmpeqb xmm3, xmm11, xmm3
	vpcmpeqb xmm0, xmm11, xmm0
	vpor xmm0, xmm3, xmm0
	vpxor xmm3, xmm8, xmm2
	vpxor xmm8, xmm9, xmm2
	vpxor xmm9, xmm10, xmm2
	vpxor xmm0, xmm0, xmm2
	vpmovzxbd ymm2, xmm3
	vpmovzxbd ymm3, xmm8
	vpmovzxbd ymm0, xmm0
	vpand ymm2, ymm2, ymm1
	vpand ymm3, ymm3, ymm1
	vpaddd ymm2, ymm6, ymm2
	vpaddd ymm3, ymm7, ymm3
	vpand ymm0, ymm0, ymm1
	vpaddd ymm2, ymm3, ymm2
	vpmovzxbd ymm3, xmm9
	vpaddd ymm0, ymm4, ymm0
	vpand ymm3, ymm3, ymm1
	vpaddd ymm3, ymm5, ymm3
	vpaddd ymm2, ymm3, ymm2
	vpaddd ymm0, ymm0, ymm2
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd ebx, xmm0
	inc ebx
.L693fb:
	cmp byte ptr [rip + notice_display_mode], 1
	lea r8, [rip + aPlayers_0]
	jne .L69422
	mov edx, dword ptr [rip + notice_record]
	lea eax, [rdx - 131072]
	cmp eax, 4294836225
	jae .L69785
.L69422:
	lea r15, [rbp - 128]
	lea rdx, [rip + aDS]
	mov esi, 44
	mov ecx, ebx
	xor eax, eax
	mov rdi, r15
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	lea r8, [rip + aSession]
	mov edi, 13
	mov esi, 5
	xor edx, edx
	mov ecx, 3715918249
	mov r9, r15
	call add_online_menu_row
	mov eax, dword ptr [rip + data_411fd34]
	cmp eax, 2
	jne .L694c1
	cmp byte ptr [rip + notice_display_mode], 1
	lea rcx, [rip + aJoined_0]
	jne .L69494
	mov esi, dword ptr [rip + notice_record]
	lea eax, [rsi - 131072]
	cmp eax, 4294836225
	jae .L69ace
.L69494:
	movzx r8d, byte ptr [rip + realtime_session_state]
	lea rdx, [rip + aSU]
	mov esi, 44
	mov rdi, r15
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov eax, dword ptr [rip + data_411fd34]
	mov r9, r15
	cmp eax, 2
	je .L694ec
.L694c1:
	cdqe
	imul rcx, rax, 1717986919
	mov rdx, rcx
	sar rcx, 33
	shr rdx, 63
	add ecx, edx
	lea ecx, [rcx + 4*rcx]
	sub eax, ecx
	lea rcx, [rip + online_client_data_b061cc]
	cdqe
	movsxd r9, dword ptr [rcx + 4*rax]
	add r9, rcx
.L694ec:
	lea r8, [rip + aSync]
	mov edi, 13
	mov esi, 5
	xor edx, edx
	mov ecx, 1097807148
	call add_online_menu_row
	cmp dword ptr [rip + is_realtime_room_active], 0
	lea r14, [rip + text_aa52dc]
	mov r9, r14
	je .L6956e
	vmovsd xmm0, qword ptr [rip + realtime_traffic_totals]
	lea rdx, [rip + a1fMs]
	mov esi, 44
	mov rdi, r15
	mov al, 1
	.byte 0xc5,0xf8,0x14,0x05,0x13,0xce,0xa4,0x00
	vsubpd xmm0, xmm0, xmmword ptr [rip + block_ab58e0]
	vshufpd xmm1, xmm0, xmm0, 1
	vaddsd xmm0, xmm1, xmm0
	vdivsd xmm0, xmm0, qword ptr [rip + long_aeeea8]
	call qword ptr [rip + snprintf_ptr]
	cmp dword ptr [rip + is_realtime_room_active], 0
	lea r9, [rip + text_aa52dc]
	cmovne r9, r15
.L6956e:
	lea r8, [rip + aRoundTrip]
	mov edi, 13
	mov esi, 5
	xor edx, edx
	mov ecx, 4239529510
	call add_online_menu_row
	mov rcx, qword ptr [rip + realtime_event_totals]
	mov r8, qword ptr [rip + data_41a4838]
	mov r12, qword ptr [rip + snprintf_ptr]
	lea r15, [rip + aLluLlu]
	lea rbx, [rbp - 128]
	mov esi, 44
	xor eax, eax
	mov rdi, rbx
	mov rdx, r15
	call r12
	lea r8, [rip + aStatesSentSnap]
	mov edi, 13
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	mov r9, rbx
	call add_online_menu_row
	mov rcx, qword ptr [rip + menu_event_totals]
	mov r8, qword ptr [rip + online_client_data_41a4870]
	mov esi, 44
	mov rdi, rbx
	mov rdx, r15
	xor eax, eax
	call r12
	lea r8, [rip + aEventsInOut]
	mov edi, 13
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	mov r9, rbx
	call add_online_menu_row
	mov rcx, qword ptr [rip + realtime_stats]
	mov r8d, dword ptr [rip + realtime_dropped_event_count]
	mov r9d, dword ptr [rip + online_client_int_3566144]
	lea rdx, [rip + aLluUU]
	mov esi, 44
	mov rdi, rbx
	xor eax, eax
	call r12
	lea r8, [rip + aRejectedDroppe]
	mov edi, 13
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	mov r9, rbx
	call add_online_menu_row
	mov rcx, qword ptr [rip + realtime_byte_totals]
	mov r8, qword ptr [rip + online_client_long_41a4860]
	mov esi, 44
	mov rdi, rbx
	mov rdx, r15
	xor eax, eax
	call r12
	lea r8, [rip + aShotsHitsDropp]
	mov edi, 13
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	mov r9, rbx
	call add_online_menu_row
	cmp dword ptr [rip + realtime_timing_stats], 0
	mov r9, r14
	je .L696e9
	mov ecx, dword ptr [rip + online_client_data_41b4d0c]
	mov r8d, dword ptr [rip + online_client_data_41b4d10]
	mov r9d, dword ptr [rip + online_client_data_41b4d14]
	lea rdx, [rip + aUUUsUOver]
	mov esi, 44
	mov rdi, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cmp dword ptr [rip + realtime_timing_stats], 0
	lea r9, [rip + text_aa52dc]
	cmovne r9, rbx
.L696e9:
	lea r8, [rip + aTickAvgMax]
	mov edi, 13
	mov esi, 5
	xor edx, edx
	mov ecx, 4239529510
	call add_online_menu_row
	cmp dword ptr [rip + has_realtime_warning], 0
	je .L69836
	mov r8, qword ptr [rip + online_client_long_41b4df8]
	lea rsi, [rip + aAllOk]
	lea rcx, [rip + aModules]
	lea rax, [rip + aS]
	lea rdx, [rip + aS0x02llx]
	cmp r8, 1023
	cmove rcx, rsi
	cmove rdx, rax
	movzx edi, byte ptr [rcx]
	test dil, dil
	je .L697ec
	lea rsi, [rcx + 1]
	mov eax, 2166136261
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L69760:
	movzx edi, dil
	xor edi, eax
	imul eax, edi, 16777619
	movzx edi, byte ptr [rsi]
	inc rsi
	test dil, dil
	jne .L69760
	cmp byte ptr [rip + notice_display_mode], 1
	je .L697fa
	jmp .L69814
.L69785:
	xor ecx, ecx
	lea rax, [rip + notice_record]
	jmp .L697a0
.L69790:
	mov ecx, esi
	mov esi, edx
	inc ecx
.L69796:
	mov edx, esi
	cmp ecx, esi
	jae .L69422
.L697a0:
	lea esi, [rdx + rcx]
	shr esi
	lea edi, [8*rsi]
	mov r9d, dword ptr [rdi + rax + 8]
	cmp r9d, 2836311560
	jbe .L69790
	cmp r9d, 2836311561
	jne .L69796
	mov ecx, dword ptr [rdi + rax + 12]
	cmp rcx, 1048574
	ja .L69422
	cmp byte ptr [rcx + rax], 0
	lea rdx, [rax + rcx]
	lea r8, [rip + aPlayers_0]
	cmovne r8, rdx
	jmp .L69422
.L697ec:
	mov eax, 2166136261
	cmp byte ptr [rip + notice_display_mode], 1
	jne .L69814
.L697fa:
	mov r9d, dword ptr [rip + notice_record]
	lea esi, [r9 - 131072]
	cmp esi, 4294836225
	jae .L69a6c
.L69814:
	mov esi, 44
	mov rdi, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cmp dword ptr [rip + has_realtime_warning], 0
	lea r14, [rip + text_aa52dc]
	cmovne r14, rbx
.L69836:
	lea r8, [rip + aGameChecks]
	mov edi, 13
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	mov r9, r14
	call add_online_menu_row
	mov eax, dword ptr [rip + is_position_display_enabled]
	movzx ecx, byte ptr [rip + has_own_position]
	test eax, eax
	setne dl
	test cl, cl
	setne sil
	and sil, dl
	cmp sil, 1
	jne .L698b4
	vmovq xmm0, qword ptr [rip + own_position_xy]
	vmovq xmm1, qword ptr [rip + online_client_data_41a42d0]
	vmovq xmm2, qword ptr [rip + own_position_z]
	lea rdx, [rip + a1f1f1f]
	lea rdi, [rbp - 128]
	mov esi, 44
	mov al, 3
	call qword ptr [rip + snprintf_ptr]
	mov eax, dword ptr [rip + is_position_display_enabled]
	movzx ecx, byte ptr [rip + has_own_position]
.L698b4:
	test cl, cl
	lea rcx, [rip + text_aa52dc]
	lea r8, [rip + aPosition]
	mov edi, 13
	mov esi, 5
	cmove rbx, rcx
	test eax, eax
	cmove rbx, rcx
	xor edx, edx
	mov ecx, 3234893237
	mov r9, rbx
	call add_online_menu_row
	lea r8, [rip + aWriteALogSnaps]
	mov edi, 13
	xor esi, esi
	mov edx, 25
	mov ecx, 2077545428
	xor r9d, r9d
	call add_online_menu_row
	lea r8, [rip + aSaveThisPositi]
	lea r9, [rip + aMainMenuTelepo]
	mov edi, 13
	mov esi, 5
	xor edx, edx
	mov ecx, 320359723
	call add_online_menu_row
	lea r8, [rip + aVersions]
	mov edi, 2
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_online_menu_row
	lea r8, [rip + aClientVersion]
	lea r9, [rip + a137]
	mov edi, 2
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	call add_online_menu_row
	lea r8, [rip + aProtocol]
	lea r9, [rip + aSeraph9]
	mov edi, 2
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	call add_online_menu_row
	lea r8, [rip + aLoaderVersion]
	lea r9, [rip + a20]
	mov edi, 2
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	call add_online_menu_row
	lea rbx, [rbp - 176]
	mov rdi, rbx
	call read_menu_version_text
	lea r8, [rip + aLeonidaMenuVer]
	mov edi, 2
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	mov r9, rbx
	call add_online_menu_row
	lea r8, [rip + aServer_0]
	mov edi, 2
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_online_menu_row
	cmp dword ptr [rip + is_online_enabled], 0
	je .L69b45
	cmp dword ptr [rip + is_online_key_missing], 0
	jne .L69b45
	mov eax, dword ptr [rip + is_online_connected]
	cmp eax, 1
	je .L69a36
	cmp eax, 2
	jne .L69a42
	lea r13, [rip + aOnline]
	jmp .L69b45
.L69a36:
	lea r13, [rip + aContacting]
	jmp .L69b45
.L69a42:
	movzx eax, byte ptr [rip + data_36c1316]
	cmp eax, 12
	ja .L69b3e
	mov ecx, 4102
	bt ecx, eax
	jae .L69b3e
	lea r13, [rip + aOffline]
	jmp .L69b45
.L69a6c:
	xor edi, edi
	lea rsi, [rip + notice_record]
	jmp .L69a94
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L69a80:
	mov edi, r10d
	mov r10d, r9d
	inc edi
.L69a88:
	mov r9d, r10d
	cmp edi, r10d
	jae .L69814
.L69a94:
	lea r10d, [r9 + rdi]
	shr r10d
	lea r11d, [8*r10]
	cmp dword ptr [r11 + rsi + 8], eax
	jb .L69a80
	ja .L69a88
	mov eax, dword ptr [r11 + rsi + 12]
	cmp rax, 1048574
	ja .L69814
	cmp byte ptr [rax + rsi], 0
	lea rdi, [rsi + rax]
	cmovne rcx, rdi
	jmp .L69814
.L69ace:
	xor edx, edx
	lea rax, [rip + notice_record]
	jmp .L69af0
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L69ae0:
	mov edx, edi
	mov edi, esi
	inc edx
.L69ae6:
	mov esi, edi
	cmp edx, edi
	jae .L69494
.L69af0:
	lea edi, [rsi + rdx]
	shr edi
	lea r8d, [8*rdi]
	mov r9d, dword ptr [r8 + rax + 8]
	cmp r9d, 4176655983
	jbe .L69ae0
	cmp r9d, 4176655984
	jne .L69ae6
	mov edx, dword ptr [r8 + rax + 12]
	cmp rdx, 1048574
	ja .L69494
	cmp byte ptr [rdx + rax], 0
	lea rsi, [rax + rdx]
	lea rcx, [rip + aJoined_0]
	cmovne rcx, rsi
	jmp .L69494
.L69b3e:
	lea r13, [rip + aUnknown_0]
.L69b45:
	movzx edx, byte ptr [r13]
	test dl, dl
	je .L69b80
	lea rcx, [r13 + 1]
	mov eax, 2166136261
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L69b60:
	movzx edx, dl
	xor edx, eax
	imul eax, edx, 16777619
	movzx edx, byte ptr [rcx]
	inc rcx
	test dl, dl
	jne .L69b60
	cmp byte ptr [rip + notice_display_mode], 1
	je .L69b8e
	jmp .L69ba6
.L69b80:
	mov eax, 2166136261
	cmp byte ptr [rip + notice_display_mode], 1
	jne .L69ba6
.L69b8e:
	mov esi, dword ptr [rip + notice_record]
	lea ecx, [rsi - 131072]
	cmp ecx, 4294836225
	jae .L69d5a
.L69ba6:
	lea rdx, [rip + aS]
	lea rdi, [rbp - 128]
	mov esi, 44
	mov rcx, r13
	xor eax, eax
	xor r14d, r14d
	mov ebx, 44
	call qword ptr [rip + snprintf_ptr]
	cmp dword ptr [rip + is_online_connected], 2
	movzx ecx, word ptr [rip + online_ping_ms]
	sete dl
	cmp cx, -2
	setb sil
	and sil, dl
	cmp sil, 1
	jne .L69c0a
	cdqe
	movzx ecx, cx
	lea rdx, [rip + aUMs_0]
	sub rbx, rax
	lea rdi, [rbp + rax - 128]
	xor eax, eax
	mov rsi, rbx
	call qword ptr [rip + snprintf_ptr]
.L69c0a:
	lea rbx, [rbp - 128]
	lea r8, [rip + aServer_0]
	mov edi, 2
	mov esi, 5
	xor edx, edx
	mov ecx, 1097807148
	mov r9, rbx
	call add_online_menu_row
	cmp byte ptr [rip + data_36c1316], 2
	lea rcx, [rip + aNewerThanThisL]
	lea r9, [rip + aUnknown_0]
	lea rax, [rip + online_client_data_36c145c]
	lea r8, [rip + aServerVersion]
	mov edi, 2
	mov esi, 5
	cmove r9, rcx
	cmp byte ptr [rip + online_client_data_36c145c], 0
	mov ecx, 2077545428
	cmovne r9, rax
	xor edx, edx
	call add_online_menu_row
	mov eax, dword ptr [rip + online_server_flag]
	mov ecx, 32
	lea rdx, [rip + aU]
	mov esi, 44
	mov rdi, rbx
	test al, al
	cmovne ecx, eax
	xor eax, eax
	movzx ecx, cl
	call qword ptr [rip + snprintf_ptr]
	lea r8, [rip + aMaxPlayers]
	mov edi, 2
	mov esi, 5
	xor edx, edx
	mov ecx, 3715918249
	mov r9, rbx
	call add_online_menu_row
	lea r8, [rip + aYourIpAddress]
	lea r9, [rip + aHiddenFromOthe]
	mov edi, 2
	mov esi, 5
	xor edx, edx
	mov ecx, 320359723
	call add_online_menu_row
	movzx eax, byte ptr [rip + online_server_index]
	lea rcx, [rip + online_client_data_b06190]
	lea r8, [rip + aConnection]
	mov edi, 2
	mov esi, 5
	cmp eax, 4
	cmovae eax, r14d
	cmp dword ptr [rip + is_online_connected], 2
	cmovne eax, r14d
	xor edx, edx
	movsxd r9, dword ptr [rcx + 4*rax]
	add r9, rcx
	mov ecx, 1097807148
	call add_online_menu_row
	lea r8, [rip + aCheckServer]
	mov edi, 2
	xor esi, esi
	mov edx, 8
	mov ecx, 4239529510
	xor r9d, r9d
	call add_online_menu_row
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L69d5a:
	xor edx, edx
	lea rcx, [rip + notice_record]
	jmp .L69d80
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L69d70:
	mov edx, edi
	mov edi, esi
	inc edx
.L69d76:
	mov esi, edi
	cmp edx, edi
	jae .L69ba6
.L69d80:
	lea edi, [rsi + rdx]
	shr edi
	lea r8d, [8*rdi]
	cmp dword ptr [r8 + rcx + 8], eax
	jb .L69d70
	ja .L69d76
	mov eax, dword ptr [r8 + rcx + 12]
	cmp rax, 1048574
	ja .L69ba6
	cmp byte ptr [rax + rcx], 0
	lea rdx, [rcx + rax]
	cmovne r13, rdx
	jmp .L69ba6
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size build_online_menu_page, . - build_online_menu_page
.endif

// Writes a command such as keyboard input or a notice into the menu's online box.
.ifndef FROM_C_post_online_menu_command
	.section .text.post_online_menu_command,"ax",@progbits
	.globl post_online_menu_command
	.type post_online_menu_command,@function
post_online_menu_command:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 528
	mov r12d, esi
	mov rsi, qword ptr [rip + online_box_address]
	test rsi, rsi
	je .L6a03e
	add rsi, 384
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov r14, rdx
	mov r15d, ecx
	mov ebx, edi
	lea rdx, [rbp - 168]
	je .L69e20
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 128
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	jne .L6a03e
	jmp .L69e38
.L69e20:
	mov edi, dword ptr [rip + pid]
	mov ecx, 128
	call read_game_memory
	test eax, eax
	jne .L6a03e
.L69e38:
	mov eax, dword ptr [rbp - 168]
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 100], 0
	vmovups ymmword ptr [rbp - 164], ymm0
	vmovups ymmword ptr [rbp - 132], ymm0
	mov byte ptr [rbp - 164], bl
	or eax, 1
	mov dword ptr [rbp - 36], eax
	mov eax, 8
	cmp ebx, 3
	jne .L69e75
	mov eax, dword ptr [rip + online_menu_selected_id]
.L69e75:
	test r15d, r15d
	mov byte ptr [rbp - 163], al
	setg byte ptr [rbp - 161]
	mov dword ptr [rbp - 160], r12d
	mov dword ptr [rbp - 156], 860313164
	jle .L69eb5
	cmp r15d, 16
	mov edx, 16
	lea rdi, [rbp - 112]
	mov rsi, r14
	cmovb edx, r15d
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
.L69eb5:
	mov eax, 384
	add rax, qword ptr [rip + online_box_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L69ef1
	lea rsi, [rbp - 36]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	vzeroupper
	call copy_game_memory_direct
	test eax, eax
	je .L69f0f
.L69ee7:
	inc dword ptr [rbp - 36]
	mov cl, 1
	jmp .L69fa4
.L69ef1:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 36]
	mov rsi, rax
	mov ecx, 4
	vzeroupper
	call write_game_memory
	test eax, eax
	jne .L69ee7
.L69f0f:
	mov esi, 388
	add rsi, qword ptr [rip + online_box_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rdx, [rbp - 164]
	je .L69f42
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 68
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L69f52
.L69f42:
	mov edi, dword ptr [rip + pid]
	mov ecx, 68
	call write_game_memory
.L69f52:
	inc dword ptr [rbp - 36]
	mov cl, 1
	test eax, eax
	jne .L69fa4
	mov eax, 384
	add rax, qword ptr [rip + online_box_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L69f88
	lea rsi, [rbp - 36]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L69f9f
.L69f88:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 36]
	mov rsi, rax
	mov ecx, 4
	call write_game_memory
.L69f9f:
	test eax, eax
	setne cl
.L69fa4:
	xor eax, eax
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L69fb0:
	mov byte ptr [rbp + rax - 552], 0
	inc rax
	cmp rax, 512
	jne .L69fb0
	test cl, cl
	je .L6a025
	vmovups xmm0, xmmword ptr [rip + online_client_data_aa9670]
	vmovups xmm1, xmmword ptr [rip + online_client_block_aa9663]
	lea rsi, [rip + online_client_block_aa9663]
	lea rdi, [rip + aVi2getherS]
	xor eax, eax
	mov byte ptr [rip + online_status_revision], 0
	vmovups xmmword ptr [rip + online_client_data_35e70a5], xmm0
	vmovups xmmword ptr [rip + online_status_text], xmm1
	call log_printf
	movzx eax, byte ptr [rip + online_menu_revision]
	mov ecx, 1
	inc al
	movzx eax, al
	cmovne ecx, eax
	mov byte ptr [rip + online_menu_revision], cl
	mov byte ptr [rip + online_status_revision], cl
	jmp .L6a03e
.L6a025:
	mov edx, dword ptr [rbp - 36]
	lea rdi, [rip + aVi2getherComma]
	mov esi, ebx
	xor eax, eax
	mov dword ptr [rip + last_online_menu_command], ebx
	call log_printf
.L6a03e:
	add rsp, 528
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size post_online_menu_command, . - post_online_menu_command
.endif

// Appends a short record to the ring shared with the menu and flushes it.
.ifndef FROM_C_queue_menu_notice_record
	.section .text.queue_menu_notice_record,"ax",@progbits
	.globl queue_menu_notice_record
	.type queue_menu_notice_record,@function
queue_menu_notice_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov ebx, dword ptr [rip + realtime_event_ring_head]
	mov eax, dword ptr [rip + realtime_event_ring_positions]
	mov byte ptr [rbp - 28], dil
	mov byte ptr [rbp - 27], sil
	mov word ptr [rbp - 26], 0
	mov qword ptr [rbp - 36], 4325388
	mov ecx, ebx
	sub ecx, eax
	add ecx, dword ptr [rip + data_3565fe8]
	cmp ecx, 15
	ja .L6a179
	inc dword ptr [rip + realtime_dropped_event_count]
	jmp .L6a210
.L6a179:
	lea edi, [rbx - 1]
	mov r14d, 8
	mov r15, qword ptr [rip + memcpy_ptr]
	lea rsi, [rbp - 36]
	and edi, eax
	sub ebx, edi
	cmp ebx, 8
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data]
	mov rdx, rbx
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 36]
	mov rdx, r14
	call r15
	mov eax, dword ptr [rip + realtime_event_ring_positions]
	mov ebx, dword ptr [rip + realtime_event_ring_head]
	mov r14d, 4
	lea rsi, [rbp - 28]
	add eax, 8
	lea edi, [rbx - 1]
	and edi, eax
	sub ebx, edi
	cmp ebx, 4
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data]
	mov rdx, rbx
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 28]
	mov rdx, r14
	call r15
	add dword ptr [rip + realtime_event_ring_positions], 16
	inc dword ptr [rip + online_client_data_35660f8]
.L6a210:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp flush_events_to_menu
	int3
	.size queue_menu_notice_record, . - queue_menu_notice_record
.endif

// Unsure: decides from a setting and time limit whether a player request is accepted.
.ifndef FROM_C_check_invite_cooldown
	.section .text.check_invite_cooldown,"ax",@progbits
	.globl check_invite_cooldown
	.type check_invite_cooldown,@function
check_invite_cooldown:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	cmp dword ptr [rip + online_session_status], 2
	jne .L6a258
	mov eax, dword ptr [rip + data_356629c]
	test eax, eax
	je .L6a25c
	cmp eax, 1
	jne .L6a258
	cmp dword ptr [rip + online_client_data_35662a0], 0
	je .L6a258
	cmp rdi, qword ptr [rip + online_client_data_35662a8]
	setb al
	jmp .L6a266
.L6a258:
	xor eax, eax
	jmp .L6a2af
.L6a25c:
	cmp dword ptr [rip + online_client_data_35662a0], 0
	sete al
.L6a266:
	test esi, esi
	mov byte ptr [rbp - 17], 0
	setne cl
	and cl, al
	cmp cl, 1
	jne .L6a2af
	mov rax, qword ptr [rip + voice_talk_record]
	test rax, rax
	je .L6a31a
	add rax, 48734
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov ebx, esi
	mov r14, rdi
	je .L6a2fe
	lea rsi, [rbp - 17]
	mov rdi, rax
	mov edx, 1
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L6a315
.L6a2af:
	xor al, 1
	mov qword ptr [rip + invite_cooldown_until], 0
	movzx eax, al
.L6a2bf:
	mov dword ptr [rip + online_client_data_35662b0], 0
	mov ecx, dword ptr [rip + data_356629c]
	cmp ecx, 1
	jne .L6a2ea
	mov dword ptr [rip + online_client_data_35662a0], eax
.L6a2da:
	add rdi, 8000
	mov qword ptr [rip + online_client_data_35662a8], rdi
	jmp .L6a2f5
.L6a2ea:
	or ecx, esi
	jne .L6a2f5
	xor byte ptr [rip + online_client_data_35662a0], 1
.L6a2f5:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.L6a2fe:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 17]
	mov rsi, rax
	mov ecx, 1
	call read_game_memory
.L6a315:
	mov rdi, r14
	mov esi, ebx
.L6a31a:
	movzx ecx, byte ptr [rbp - 17]
	xor eax, eax
	mov qword ptr [rip + invite_cooldown_until], 0
	test ecx, ecx
	je .L6a2bf
	add ecx, dword ptr [rip + online_client_data_35662b0]
	cmp ecx, dword ptr [rip + session_member_count]
	jge .L6a2bf
	mov dword ptr [rip + online_client_data_35662b0], ecx
	jmp .L6a2da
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
	.size check_invite_cooldown, . - check_invite_cooldown
.endif

// Adds one row with label and value text to an online menu page.
.ifndef FROM_C_add_online_menu_row
	.section .text.add_online_menu_row,"ax",@progbits
	.globl add_online_menu_row
	.type add_online_menu_row,@function
add_online_menu_row:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, r9
	mov eax, edi
	lea r9, [rip + player_list_rows]
	movzx r10d, byte ptr [rax + r9]
	cmp r10, 55
	jbe .L6a373
	pop rbx
	pop r14
	pop rbp
	ret
.L6a373:
	imul rdi, rax, 5376
	lea r11d, [r10 + 1]
	mov byte ptr [rax + r9], r11b
	mov eax, 2166136261
	add rdi, r9
	lea r9, [r10 + 2*r10]
	shl r9d, 5
	mov byte ptr [r9 + rdi + 72], sil
	mov byte ptr [r9 + rdi + 73], dl
	mov dword ptr [r9 + rdi + 76], ecx
	test r8, r8
	je .L6a3d5
	movzx ecx, byte ptr [r8]
	test cl, cl
	je .L6a3d5
	lea rdx, [r8 + 1]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6a3c0:
	movzx ecx, cl
	xor ecx, eax
	imul eax, ecx, 16777619
	movzx ecx, byte ptr [rdx]
	inc rdx
	test cl, cl
	jne .L6a3c0
.L6a3d5:
	cmp byte ptr [rip + notice_display_mode], 1
	lea r14, [r9 + rdi + 72]
	lea rdi, [r9 + rdi + 80]
	jne .L6a3fc
	mov esi, dword ptr [rip + notice_record]
	lea ecx, [rsi - 131072]
	cmp ecx, 4294836225
	jae .L6a45f
.L6a3fc:
	lea rdx, [rip + aS]
	mov esi, 44
	mov rcx, r8
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	add r14, 52
	test rbx, rbx
	je .L6a453
	movzx edx, byte ptr [rbx]
	test dl, dl
	je .L6a4be
	lea rcx, [rbx + 1]
	mov eax, 2166136261
.L6a430:
	movzx edx, dl
	xor edx, eax
	imul eax, edx, 16777619
	movzx edx, byte ptr [rcx]
	inc rcx
	test dl, dl
	jne .L6a430
	cmp byte ptr [rip + notice_display_mode], 1
	je .L6a4cc
	jmp .L6a4e0
.L6a453:
	lea rbx, [rip + byte_a816a4]
	jmp .L6a4e0
.L6a45f:
	xor edx, edx
	lea rcx, [rip + notice_record]
	jmp .L6a484
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L6a470:
	mov edx, r9d
	mov r9d, esi
	inc edx
.L6a478:
	mov esi, r9d
	cmp edx, r9d
	jae .L6a3fc
.L6a484:
	lea r9d, [rsi + rdx]
	shr r9d
	lea r10d, [8*r9]
	cmp dword ptr [r10 + rcx + 8], eax
	jb .L6a470
	ja .L6a478
	mov eax, dword ptr [r10 + rcx + 12]
	cmp rax, 1048574
	ja .L6a3fc
	cmp byte ptr [rax + rcx], 0
	lea rdx, [rcx + rax]
	cmovne r8, rdx
	jmp .L6a3fc
.L6a4be:
	mov eax, 2166136261
	cmp byte ptr [rip + notice_display_mode], 1
	jne .L6a4e0
.L6a4cc:
	mov esi, dword ptr [rip + notice_record]
	lea ecx, [rsi - 131072]
	cmp ecx, 4294836225
	jae .L6a4fe
.L6a4e0:
	lea rdx, [rip + aS]
	mov esi, 44
	mov rdi, r14
	mov rcx, rbx
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	jmp qword ptr [rip + snprintf_ptr]
.L6a4fe:
	xor edx, edx
	lea rcx, [rip + notice_record]
	jmp .L6a51c
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L6a510:
	mov edx, edi
	mov edi, esi
	inc edx
.L6a516:
	mov esi, edi
	cmp edx, edi
	jae .L6a4e0
.L6a51c:
	lea edi, [rsi + rdx]
	shr edi
	lea r8d, [8*rdi]
	cmp dword ptr [r8 + rcx + 8], eax
	jb .L6a510
	ja .L6a516
	mov eax, dword ptr [r8 + rcx + 12]
	cmp rax, 1048574
	ja .L6a4e0
	cmp byte ptr [rax + rcx], 0
	lea rdx, [rcx + rax]
	cmovne rbx, rdx
	jmp .L6a4e0
	int3
	int3
	int3
	.size add_online_menu_row, . - add_online_menu_row
.endif

// Writes the distance to a player in metres or kilometres.
.ifndef FROM_C_format_player_distance
	.section .text.format_player_distance,"ax",@progbits
	.globl format_player_distance
	.type format_player_distance,@function
format_player_distance:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movzx edx, byte ptr [rip + online_page_notice_kind]
	mov rbx, rsi
	test rdx, rdx
	je .L6a581
	lea rcx, [rip + online_client_data_41b37e8]
	xor eax, eax
	.byte 0x66,0x90
.L6a570:
	cmp byte ptr [rcx], dil
	je .L6a5b6
	add rcx, 168
	dec rdx
	jne .L6a570
.L6a581:
	movzx ecx, byte ptr [rip + realtime_marker_count]
	test rcx, rcx
	je .L6a5ae
	lea rax, [rip + realtime_marker_positions]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6a5a0:
	cmp byte ptr [rax], dil
	je .L6a5ba
	add rax, 24
	dec rcx
	jne .L6a5a0
.L6a5ae:
	xor edx, edx
	xor ecx, ecx
	xor eax, eax
	jmp .L6a5be
.L6a5b6:
	mov dl, 1
	jmp .L6a5be
.L6a5ba:
	xor edx, edx
	xor ecx, ecx
.L6a5be:
	mov edi, edx
	test rax, rax
	mov byte ptr [rbx], 0
	sete sil
	not dil
	test dil, sil
	jne .L6a69f
	cmp dword ptr [rip + is_position_display_enabled], 0
	je .L6a69f
	cmp byte ptr [rip + has_own_position], 0
	je .L6a69f
	test dl, dl
	je .L6a623
	vmovsd xmm0, qword ptr [rcx + 40]
	vmovsd xmm1, qword ptr [rcx + 48]
	vxorpd xmm2, xmm2, xmm2
	vsubsd xmm0, xmm0, qword ptr [rip + own_position_xy]
	vfmadd231sd xmm2, xmm0, xmm0
	vsubsd xmm0, xmm1, qword ptr [rip + online_client_data_41a42d0]
	vmovsd xmm1, qword ptr [rcx + 56]
	vfmadd213sd xmm0, xmm0, xmm2
	jmp .L6a65c
.L6a623:
	vmovss xmm0, dword ptr [rax + 8]
	vmovss xmm1, dword ptr [rax + 12]
	vxorpd xmm2, xmm2, xmm2
	vcvtss2sd xmm0, xmm0, xmm0
	vsubsd xmm0, xmm0, qword ptr [rip + own_position_xy]
	vfmadd231sd xmm2, xmm0, xmm0
	vcvtss2sd xmm0, xmm1, xmm1
	vsubsd xmm0, xmm0, qword ptr [rip + online_client_data_41a42d0]
	vmovss xmm1, dword ptr [rax + 16]
	vfmadd213sd xmm0, xmm0, xmm2
	vcvtss2sd xmm1, xmm1, xmm1
.L6a65c:
	vsubsd xmm1, xmm1, qword ptr [rip + own_position_z]
	vfmadd213sd xmm1, xmm1, xmm0
	vsqrtsd xmm0, xmm1, xmm1
	vucomisd xmm0, qword ptr [rip + long_aeeea8]
	jae .L6a680
	lea rdx, [rip + a0fM]
	jmp .L6a68f
.L6a680:
	vdivsd xmm0, xmm0, qword ptr [rip + long_aeeea8]
	lea rdx, [rip + a1fKm]
.L6a68f:
	mov esi, 44
	mov rdi, rbx
	mov al, 1
	call qword ptr [rip + snprintf_ptr]
.L6a69f:
	mov rax, rbx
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
	.size format_player_distance, . - format_player_distance
.endif

// Unsure: moves an 8 byte id to the front of a list of eight recent entries.
.ifndef FROM_C_promote_recent_entry
	.section .text.promote_recent_entry,"ax",@progbits
	.globl promote_recent_entry
	.type promote_recent_entry,@function
promote_recent_entry:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov ecx, dword ptr [rip + online_client_data_4429dbc]
	vxorps xmm0, xmm0, xmm0
	mov rbx, rdi
	mov qword ptr [rbp - 16], 0
	vmovaps xmmword ptr [rbp - 32], xmm0
	test rcx, rcx
	je .L6c2dd
	lea rdx, [rip + online_client_data_4429dc0]
	xor eax, eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6c2c0:
	cmp qword ptr [rdx], rbx
	je .L6c2e9
	inc rax
	add rdx, 32
	cmp rcx, rax
	jne .L6c2c0
	mov eax, ecx
	cmp ecx, 7
	jbe .L6c2df
	lea eax, [rcx - 1]
	jmp .L6c2fe
.L6c2dd:
	xor eax, eax
.L6c2df:
	inc ecx
	mov dword ptr [rip + online_client_data_4429dbc], ecx
	jmp .L6c2fe
.L6c2e9:
	vmovups xmm0, xmmword ptr [rdx + 8]
	mov rcx, qword ptr [rdx + 24]
	mov rbx, qword ptr [rdx]
	mov qword ptr [rbp - 16], rcx
	vmovaps xmmword ptr [rbp - 32], xmm0
.L6c2fe:
	mov edx, eax
	lea rdi, [rip + online_client_data_4429de0]
	lea rsi, [rip + online_client_data_4429dc0]
	shl rdx, 5
	call qword ptr [rip + memmove_ptr]
	vmovaps xmm0, xmmword ptr [rbp - 32]
	mov rax, qword ptr [rbp - 16]
	mov qword ptr [rip + online_client_data_4429dc0], rbx
	mov qword ptr [rip + recent_player_records], rax
	vmovups xmmword ptr [rip + online_client_data_4429dc8], xmm0
	add rsp, 24
	pop rbx
	pop rbp
	ret
	int3
	int3
	.size promote_recent_entry, . - promote_recent_entry
.endif

// Handles the menu's online session commands, keyboard input and status.
.ifndef FROM_C_service_online_requests_89b50
	.section .text.service_online_requests_89b50,"ax",@progbits
	.globl service_online_requests_89b50
	.type service_online_requests_89b50,@function
service_online_requests_89b50:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 1568
	mov r15, rdi
	call online_client_tick_ba280
	cmp byte ptr [rip + login_file_record_v1003], 0
	lea rdx, [rip + src]
	lea rcx, [rip + login_file_record_v1003]
	mov dword ptr [rsp + 116], eax
	mov rbx, rdx
	cmovne rbx, rcx
	cmp dword ptr [rip + login_state_v1003], 4
	sete cl
	cmovne rbx, rdx
	cmp byte ptr [rip + data_4497836], 19
	sete al
	and al, cl
	cmp al, 1
	jne .L89c84
	cmp dword ptr [rip + is_logged_in_v1003], 0
	je .L89bc8
	lea rdi, [rip + aDataLeonidaCon_11]
	call qword ptr [rip + remove_ptr]
.L89bc8:
	vpxor xmm0, xmm0, xmm0
	mov byte ptr [rip + account_identity_block_v1003], 0
	mov byte ptr [rip + data_4ef4b09], 0
	mov byte ptr [rip + data_4ef4b0a], 0
	mov byte ptr [rip + data_4ef4b0b], 0
	mov byte ptr [rip + data_4ef4b0c], 0
	mov byte ptr [rip + data_4ef4b0d], 0
	mov byte ptr [rip + data_4ef4b0e], 0
	mov byte ptr [rip + data_4ef4b0f], 0
	mov byte ptr [rip + data_4ef4b10], 0
	mov byte ptr [rip + data_4ef4b11], 0
	mov byte ptr [rip + data_4ef4b12], 0
	mov byte ptr [rip + data_4ef4b13], 0
	mov byte ptr [rip + data_4ef4b14], 0
	mov byte ptr [rip + data_4ef4b15], 0
	mov byte ptr [rip + data_4ef4b16], 0
	mov byte ptr [rip + data_4ef4b17], 0
	mov qword ptr [rip + account_request_state_v1003], 0
	mov dword ptr [rip + is_logged_in_v1003], 0
	mov byte ptr [rip + login_file_record_v1003], 0
	mov dword ptr [rip + account_request_length_v1003], 0
	mov byte ptr [rip + account_avatar_hash_v1003], 0
	mov byte ptr [rip + account_display_name_v1003], 0
	vmovdqu xmmword ptr [rip + account_discord_id_v1003], xmm0
	call request_account_avatar_cdb80
	xor edi, edi
	call build_login_qr_code_cd780
.L89c84:
	lea rdi, [rip + data_4497858]
	mov edx, 24
	mov rsi, rbx
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .L89cdd
	vpxor xmm0, xmm0, xmm0
	mov rdi, rbx
	mov qword ptr [rip + online_client_data_4497868], 0
	lea r14, [rip + data_4497858]
	vmovdqu xmmword ptr [rip + data_4497858], xmm0
	call qword ptr [rip + strlen_ptr]
	cmp rax, 23
	mov edx, 23
	mov rdi, r14
	mov rsi, rbx
	cmovb rdx, rax
	call qword ptr [rip + memcpy_ptr]
.L89cdd:
	mov edi, dword ptr [rip + online_keyboard_target_v1003]
	mov eax, dword ptr [rip + online_keyboard_purpose_v1003]
	test edi, edi
	sete cl
	test eax, eax
	setne dl
	or dl, cl
	jne .L89d70
	cmp r15, qword ptr [rip + online_keyboard_timeout_at_v1003]
	jbe .L89d5b
	vmovdqu ymm0, ymmword ptr [rip + online_client_block_a87dac]
	lea rsi, [rip + online_client_block_a87dac]
	lea rdi, [rip + aVi2getherS]
	xor eax, eax
	mov dword ptr [rip + online_keyboard_target_v1003], 0
	mov byte ptr [rip + online_status_revision_v1003], 0
	vmovdqu ymmword ptr [rip + online_status_text_v1003], ymm0
	vzeroupper
	call log_printf_7eef0
	movzx eax, byte ptr [rip + online_menu_revision_v1003]
	mov ecx, 1
	inc al
	movzx eax, al
	cmovne ecx, eax
	mov byte ptr [rip + online_menu_revision_v1003], cl
	mov byte ptr [rip + online_status_revision_v1003], cl
	jmp .L89d6a
.L89d5b:
	mov rsi, qword ptr [rip + online_keyboard_context_v1003]
	mov rdx, r15
	call open_online_keyboard_c0bc0
.L89d6a:
	mov eax, dword ptr [rip + online_keyboard_purpose_v1003]
.L89d70:
	movabs rbx, 627065225288
	mov dword ptr [rsp + 64], 1
	mov dword ptr [rsp + 16], 4294967295
	mov qword ptr [rsp + 32], r15
	test eax, eax
	je .L8a233
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L89dbe
	lea rsi, [rsp + 64]
	mov rdi, rbx
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .L8a233
	jmp .L89dde
.L89dbe:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 64]
	mov rsi, rbx
	mov ecx, 4
	call read_game_memory_81670
	test eax, eax
	jne .L8a233
.L89dde:
	mov eax, 208508444
	add rax, qword ptr [rip + game_image_base_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L89e11
	lea rsi, [rsp + 16]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .L8a233
	jmp .L89e31
.L89e11:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 16]
	mov rsi, rax
	mov ecx, 4
	call read_game_memory_81670
	test eax, eax
	jne .L8a233
.L89e31:
	cmp dword ptr [rip + online_keyboard_state_v1003], 1
	jne .L89e87
	cmp dword ptr [rsp + 64], 0
	je .L89fb2
	mov rax, r15
	sub rax, qword ptr [rip + online_client_long_367a3f0]
	cmp rax, 2001
	jb .L8a233
	lea rsi, [rsp + 336]
	mov rdi, rbx
	mov edx, 4
	mov dword ptr [rsp + 336], 0
	call write_menu_memory_947c0
	lea rdi, [rip + aTheKeyboardCan]
	jmp .L89fc0
.L89e87:
	mov eax, dword ptr [rsp + 16]
	test eax, eax
	je .L8a233
	mov r14d, dword ptr [rip + online_keyboard_purpose_v1003]
	xor ebx, ebx
	mov dword ptr [rip + online_keyboard_purpose_v1003], 0
	cmp eax, 1
	jne .L89ee6
	mov edi, 208508464
	add rdi, qword ptr [rip + game_image_base_v1003]
	lea rsi, [rsp + 160]
	mov edx, 159
	call read_menu_memory_908c0
	test eax, eax
	jne .L89ee6
	lea rdi, [rsp + 160]
	mov byte ptr [rsp + 319], 0
	call qword ptr [rip + strlen_ptr]
	mov rbx, rax
.L89ee6:
	cmp r14d, 5
	jne .L89fd4
	cmp dword ptr [rsp + 16], 1
	jne .L8a212
	lea rdi, [rsp + 336]
	lea rsi, [rsp + 160]
	mov edx, ebx
	call sanitize_chat_name_cdd90
	test eax, eax
	je .L8a0e9
	cmp dword ptr [rip + online_session_status_v1003], 2
	jne .L8a0fa
	call read_online_menu_color_d2ee0
	vmovups ymm1, ymmword ptr [rsp + 368]
	mov ecx, eax
	mov qword ptr [rip + server_member_list_v1003], 0
	vmovdqu ymm0, ymmword ptr [rsp + 336]
	vmovdqu ymm2, ymmword ptr [rsp + 400]
	vmovups ymm3, ymmword ptr [rsp + 432]
	shr ecx, 16
	mov byte ptr [rip + online_client_data_4ef545c], cl
	mov byte ptr [rip + online_client_data_4ef545d], ah
	mov byte ptr [rip + online_client_data_4ef545e], al
	vmovups ymmword ptr [rip + online_client_block_4ef5480], ymm1
	vmovdqu ymm1, ymmword ptr [rsp + 464]
	vmovdqu ymmword ptr [rip + menu_request_copy_v1003], ymm0
	vmovdqu ymmword ptr [rip + online_client_block_4ef54a0], ymm2
	vmovups ymmword ptr [rip + online_client_block_4ef54c0], ymm3
	vmovdqu ymmword ptr [rip + online_client_block_4ef54e0], ymm1
	mov dword ptr [rip + online_client_data_4ef5508], 1
	jmp .L8a212
.L89fb2:
	cmp dword ptr [rsp + 16], 0
	je .L89ff3
	lea rdi, [rip + aTheKeyboardDid]
.L89fc0:
	mov dword ptr [rip + online_keyboard_purpose_v1003], 0
	call set_online_status_text_c0b50
	jmp .L8a233
.L89fd4:
	test ebx, ebx
	je .L8a1e4
	movsxd rdx, ebx
.L89fdf:
	cmp byte ptr [rsp + rdx + 159], 32
	jne .L8a002
	dec rdx
	jne .L89fdf
	jmp .L8a1e4
.L89ff3:
	mov dword ptr [rip + online_keyboard_state_v1003], 2
	jmp .L8a233
.L8a002:
	mov byte ptr [rip + online_status_text_v1003], 0
	cmp r14d, 1
	je .L8a10b
	cmp r14d, 2
	jne .L8a18b
	test rdx, rdx
	jle .L8a088
	mov ecx, edx
	mov edx, 1
	xor eax, eax
	movabs rsi, 1099511627776
.L8a035:
	movzx edi, byte ptr [rsp + rdx + 159]
	lea r8d, [rdi - 48]
	cmp r8b, 9
	ja .L8a055
	lea rax, [rax + 4*rax]
	movzx edi, r8b
	lea rax, [rdi + 2*rax]
	jmp .L8a05d
.L8a055:
	cmp dil, 32
	cmovne rax, rsi
.L8a05d:
	cmp rdx, rcx
	jae .L8a06e
	mov rdi, rax
	inc rdx
	shr rdi, 32
	je .L8a035
.L8a06e:
	movabs rcx, -4294967296
	lea rdx, [rax + rcx]
	inc rcx
	cmp rdx, rcx
	jae .L8a1de
.L8a088:
	vmovups xmm0, xmmword ptr [rip + online_client_data_a7d74d]
	vmovups xmm1, xmmword ptr [rip + online_client_block_a7d742]
	lea rsi, [rip + online_client_block_a7d742]
	lea rdi, [rip + aVi2getherS]
	xor eax, eax
	mov byte ptr [rip + online_status_revision_v1003], 0
	vmovups xmmword ptr [rip + online_client_data_367a453], xmm0
	vmovups xmmword ptr [rip + online_status_text_v1003], xmm1
	call log_printf_7eef0
	movzx eax, byte ptr [rip + online_menu_revision_v1003]
	mov ecx, 1
	inc al
	movzx eax, al
	cmovne ecx, eax
	mov byte ptr [rip + online_menu_revision_v1003], cl
	mov byte ptr [rip + online_status_revision_v1003], cl
	jmp .L8a1e4
.L8a0e9:
	lea rdi, [rip + aEmptyMessageNo]
	call show_online_notice_ce190
	jmp .L8a212
.L8a0fa:
	lea rdi, [rip + aJoinASessionFi]
	call show_online_notice_ce190
	jmp .L8a212
.L8a10b:
	lea rdi, [rip + sanitized_player_name_v1003]
	lea rsi, [rsp + 160]
	call sanitize_player_name_c1a70
	test eax, eax
	jne .L8a212
	vmovups ymm0, ymmword ptr [rip + online_client_data_aa0f74]
	vmovups ymm1, ymmword ptr [rip + online_client_block_aa0f6a]
	lea rsi, [rip + online_client_block_aa0f6a]
	lea rdi, [rip + aVi2getherS]
	xor eax, eax
	mov byte ptr [rip + online_status_revision_v1003], 0
	vmovups ymmword ptr [rip + online_client_data_367a452], ymm0
	vmovups ymmword ptr [rip + online_status_text_v1003], ymm1
	vzeroupper
	call log_printf_7eef0
	movzx eax, byte ptr [rip + online_menu_revision_v1003]
	mov ecx, 1
	inc al
	movzx eax, al
	cmovne ecx, eax
	mov byte ptr [rip + online_menu_revision_v1003], cl
	mov byte ptr [rip + online_status_revision_v1003], cl
	jmp .L8a212
.L8a18b:
	xor r15d, r15d
	cmp r14d, 3
	mov ecx, 16
	lea r12, [rip + online_keyboard_purpose_v1003]
	vpxor xmm0, xmm0, xmm0
	lea rsi, [rsp + 160]
	setne r15b
	mov eax, r15d
	shl eax, 4
	cmp edx, 16
	cmovl ecx, edx
	lea rdi, [rax + r12 + 44]
	vmovdqu xmmword ptr [rax + r12 + 44], xmm0
	movsxd rbx, ecx
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	mov dword ptr [r12 + 4*r15 + 76], ebx
	mov r15, qword ptr [rsp + 32]
	jmp .L8a1e4
.L8a1de:
	mov dword ptr [rip + online_menu_notice_state_v1003], eax
.L8a1e4:
	add r14d, -3
	cmp r14d, 1
	ja .L8a212
	cmp dword ptr [rsp + 16], 1
	jne .L8a212
	mov edi, 208508464
	add rdi, qword ptr [rip + game_image_base_v1003]
	lea rsi, [rip + online_client_data_b4bd80]
	mov edx, 160
	call write_menu_memory_947c0
.L8a212:
	xor eax, eax
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8a220:
	mov byte ptr [rsp + rax + 160], 0
	inc rax
	cmp rax, 160
	jne .L8a220
.L8a233:
	mov rax, qword ptr [rip + online_box_address_v1003]
	mov dword ptr [rsp + 336], 0
	test rax, rax
	je .L8a3e9
	add rax, 384
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L8a27d
	lea rsi, [rsp + 336]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	vzeroupper
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .L8a2f8
	jmp .L8a29f
.L8a27d:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 336]
	mov rsi, rax
	mov ecx, 4
	vzeroupper
	call read_game_memory_81670
	test eax, eax
	jne .L8a2f8
.L8a29f:
	mov eax, dword ptr [rsp + 336]
	cmp eax, dword ptr [rip + online_client_data_449782c]
	jne .L8a2f8
	mov eax, 440
	add rax, qword ptr [rip + online_box_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L8a2de
	lea rsi, [rip + online_client_data_b4be20]
	mov rdi, rax
	mov edx, 16
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L8a2f8
.L8a2de:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + online_client_data_b4be20]
	mov rsi, rax
	mov ecx, 16
	call write_game_memory_83b50
.L8a2f8:
	mov rax, qword ptr [rip + online_box_address_v1003]
	mov qword ptr [rsp + 16], 0
	mov dword ptr [rsp + 48], 0
	test rax, rax
	je .L8a3e9
	add rax, 472
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L8a33e
	lea rsi, [rsp + 16]
	mov rdi, rax
	mov edx, 8
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L8a356
.L8a33e:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 16]
	mov rsi, rax
	mov ecx, 8
	call read_game_memory_81670
.L8a356:
	test eax, eax
	mov rax, qword ptr [rsp + 16]
	sete cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L8a3e9
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L8a390
	lea rsi, [rsp + 64]
	mov rdi, rax
	mov edx, 24
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	je .L8a3ac
	jmp .L8a3e9
.L8a390:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 64]
	mov rsi, rax
	mov ecx, 24
	call read_game_memory_81670
	test eax, eax
	jne .L8a3e9
.L8a3ac:
	cmp dword ptr [rsp + 64], 927806038
	jne .L8a3e9
	mov eax, 48456
	add rax, qword ptr [rsp + 16]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L8b76a
	lea rsi, [rsp + 48]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	je .L8b78a
.L8a3e9:
	mov qword ptr [rip + voice_talk_record_v1003], 0
.L8a3f4:
	cmp dword ptr [rip + online_client_int_4ef4b00], 0
	jne .L8a5e4
	lea rdi, [rip + aDataLeonidaCon_11]
	lea rsi, [rip + aRb]
	vzeroupper
	call qword ptr [rip + fopen_ptr]
	mov dword ptr [rip + online_client_int_4ef4b00], 1
	test rax, rax
	je .L8a5e4
	lea rdi, [rsp + 336]
	mov esi, 1
	mov edx, 40
	mov rcx, rax
	mov rbx, rax
	call qword ptr [rip + fread_ptr]
	cmp rax, 40
	jne .L8a49b
	lea rsi, [rsp + 352]
	lea rdi, [rip + login_file_record_v1003]
	mov edx, 24
	call sanitize_player_name_c1a70
	test eax, eax
	je .L8a49b
	vmovdqa xmm0, xmmword ptr [rsp + 336]
	vmovdqu xmmword ptr [rip + account_identity_block_v1003], xmm0
	mov dword ptr [rip + is_logged_in_v1003], 1
	mov dword ptr [rip + login_state_v1003], 4
	mov dword ptr [rip + data_4ef4af8], 1
.L8a49b:
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
	mov byte ptr [rsp + 336], 0
	mov byte ptr [rsp + 337], 0
	mov byte ptr [rsp + 338], 0
	mov byte ptr [rsp + 339], 0
	mov byte ptr [rsp + 340], 0
	mov byte ptr [rsp + 341], 0
	mov byte ptr [rsp + 342], 0
	mov byte ptr [rsp + 343], 0
	mov byte ptr [rsp + 344], 0
	mov byte ptr [rsp + 345], 0
	mov byte ptr [rsp + 346], 0
	mov byte ptr [rsp + 347], 0
	mov byte ptr [rsp + 348], 0
	mov byte ptr [rsp + 349], 0
	mov byte ptr [rsp + 350], 0
	mov byte ptr [rsp + 351], 0
	mov byte ptr [rsp + 352], 0
	mov byte ptr [rsp + 353], 0
	mov byte ptr [rsp + 354], 0
	mov byte ptr [rsp + 355], 0
	mov byte ptr [rsp + 356], 0
	mov byte ptr [rsp + 357], 0
	mov byte ptr [rsp + 358], 0
	mov byte ptr [rsp + 359], 0
	mov byte ptr [rsp + 360], 0
	mov byte ptr [rsp + 361], 0
	mov byte ptr [rsp + 362], 0
	mov byte ptr [rsp + 363], 0
	mov byte ptr [rsp + 364], 0
	mov byte ptr [rsp + 365], 0
	mov byte ptr [rsp + 366], 0
	mov byte ptr [rsp + 367], 0
	mov byte ptr [rsp + 368], 0
	mov byte ptr [rsp + 369], 0
	mov byte ptr [rsp + 370], 0
	mov byte ptr [rsp + 371], 0
	mov byte ptr [rsp + 372], 0
	mov byte ptr [rsp + 373], 0
	mov byte ptr [rsp + 374], 0
	mov byte ptr [rsp + 375], 0
.L8a5e4:
	mov eax, dword ptr [rip + is_online_connected_v1003]
	cmp eax, 2
	jne .L8a664
	movzx eax, word ptr [rip + online_session_id_v1003]
	mov r12, qword ptr [rsp + 32]
	cmp ax, word ptr [rip + published_session_id_v1003]
	jne .L8a7f5
	mov edx, dword ptr [rip + account_request_length_v1003]
	test edx, edx
	je .L8a831
	cmp r12, qword ptr [rip + account_request_next_at_v1003]
	jb .L8a831
	mov eax, dword ptr [rip + account_request_tries_v1003]
	lea ecx, [rax - 1]
	mov dword ptr [rip + account_request_tries_v1003], ecx
	test eax, eax
	jle .L8b658
	lea rax, [r12 + 500]
	lea rsi, [rip + account_request_payload_v1003]
	mov qword ptr [rip + account_request_next_at_v1003], rax
	movzx edi, byte ptr [rip + account_request_type_v1003]
	vzeroupper
	call send_encrypted_packet_cec90
	jmp .L8a831
.L8a664:
	mov dword ptr [rip + account_request_length_v1003], 0
	mov r12, qword ptr [rsp + 32]
	mov edx, dword ptr [rip + login_state_v1003]
	mov ecx, edx
	and ecx, -2
	cmp ecx, 2
	je .L8a692
	mov ecx, dword ptr [rip + account_request_state_v1003]
	xor edx, 1
	or edx, eax
	or edx, ecx
	jne .L8a6a8
.L8a692:
	xor edi, edi
	vzeroupper
	call build_login_qr_code_cd780
	mov ecx, dword ptr [rip + account_request_state_v1003]
	mov eax, dword ptr [rip + is_online_connected_v1003]
.L8a6a8:
	test ecx, ecx
	sete cl
	test eax, eax
	setne al
	or al, cl
	jne .L8a7d4
	cmp dword ptr [rip + is_login_file_checked_v1003], 0
	jne .L8a7d4
	cmp dword ptr [rip + is_online_enabled_v1003], 0
	je .L8a7d4
	cmp dword ptr [rip + is_online_key_missing_v1003], 0
	jne .L8a7d4
	mov rdi, r12
	vzeroupper
	call open_online_connection_ce470
	mov dword ptr [rip + is_login_file_checked_v1003], 1
	test eax, eax
	je .L8a91b
	xor edi, edi
	mov ebx, eax
	mov dword ptr [rip + account_request_state_v1003], 0
	call build_login_qr_code_cd780
	mov eax, ebx
	lea rcx, [rip + online_client_pointer_a39750]
	lea rdi, [rip + aVi2getherServe]
	mov rsi, qword ptr [rcx + 8*rax]
	xor eax, eax
	call log_printf_7eef0
	mov dword ptr [rip + is_online_connected_v1003], 0
	mov eax, dword ptr [rip + online_session_status_v1003]
	and eax, -3
	cmp eax, 1
	jne .L8a7b4
	mov r14, qword ptr [rip + memset_ptr]
	lea rdi, [rip + session_member_slots_v1003]
	mov edx, 2048
	xor esi, esi
	call r14
	lea rdi, [rip + session_member_table_v1003]
	mov edx, 2064
	xor esi, esi
	mov dword ptr [rip + session_member_count_v1003], 0
	call r14
	mov dword ptr [rip + has_roster_sequence_v1003], 0
	mov qword ptr [rip + own_session_member_id_v1003], 0
	mov dword ptr [rip + roster_entry_count_v1003], 0
	mov dword ptr [rip + session_player_counts_v1003], 0
	mov word ptr [rip + session_voice_state_v1003], 0
	mov qword ptr [rip + online_session_status_v1003], 0
.L8a7b4:
	cmp byte ptr [rip + session_phase_v1003], 0
	je .L8a8a9
	neg ebx
	mov esi, 1
	mov edi, ebx
	call finish_session_rejoin_c2420
	jmp .L8a8b6
.L8a7d4:
	test al, al
	jne .L8a91b
	xor edi, edi
	mov dword ptr [rip + account_request_state_v1003], 0
	vzeroupper
	call build_login_qr_code_cd780
	jmp .L8a8bb
.L8a7f5:
	mov word ptr [rip + published_session_id_v1003], ax
	mov dword ptr [rip + account_request_length_v1003], 0
	cmp dword ptr [rip + is_logged_in_v1003], 0
	je .L8a819
	mov dword ptr [rip + data_4ef4af8], 1
.L8a819:
	mov eax, dword ptr [rip + login_state_v1003]
	and eax, -2
	cmp eax, 2
	jne .L8a831
	mov dword ptr [rip + account_request_state_v1003], 1
.L8a831:
	cmp dword ptr [rip + account_request_length_v1003], 0
	jne .L8a91b
	cmp dword ptr [rip + session_request_state_v1003], 0
	jne .L8a91b
	cmp dword ptr [rip + pending_social_request_v1003], 0
	jne .L8a91b
	cmp dword ptr [rip + account_request_state_v1003], 0
	je .L8a880
	mov edi, 1
	mov qword ptr [rip + account_request_state_v1003], 0
	vzeroupper
	call build_login_qr_code_cd780
	mov edi, 32
	jmp .L8a89c
.L8a880:
	cmp dword ptr [rip + data_4ef4af8], 0
	je .L8b8d1
	mov dword ptr [rip + data_4ef4af8], 0
	mov edi, 34
.L8a89c:
	mov rsi, r12
	vzeroupper
	call send_vi2gether_packet
	jmp .L8a91b
.L8a8a9:
	mov byte ptr [rip + data_4497836], bl
	mov byte ptr [rip + data_4497856], 1
.L8a8b6:
	call close_online_connection_c7dd0
.L8a8bb:
	vmovdqu ymm0, ymmword ptr [rip + online_client_block_a7d77c]
	movabs rax, 30243645579093358
	lea rsi, [rip + online_client_block_a7d77c]
	lea rdi, [rip + aVi2getherS]
	mov byte ptr [rip + online_status_revision_v1003], 0
	mov qword ptr [rip + online_client_data_367a467], rax
	xor eax, eax
	vmovdqu ymmword ptr [rip + online_status_text_v1003], ymm0
	vzeroupper
	call log_printf_7eef0
	movzx eax, byte ptr [rip + online_menu_revision_v1003]
	mov ecx, 1
	inc al
	movzx eax, al
	cmovne ecx, eax
	mov byte ptr [rip + online_menu_revision_v1003], cl
	mov byte ptr [rip + online_status_revision_v1003], cl
.L8a91b:
	cmp dword ptr [rip + is_online_connected_v1003], 2
	jne .L8aa4f
	cmp dword ptr [rip + online_session_status_v1003], 2
	jne .L8aa4f
	mov edx, dword ptr [rip + pending_social_request_v1003]
	test edx, edx
	je .L8a982
	cmp r12, qword ptr [rip + social_request_next_at_v1003]
	jb .L8a982
	mov eax, dword ptr [rip + online_client_data_4ef5504]
	lea ecx, [rax - 1]
	mov dword ptr [rip + online_client_data_4ef5504], ecx
	test eax, eax
	jle .L8b549
	lea rax, [r12 + 500]
	lea rsi, [rip + server_member_list_v1003]
	mov edi, 37
	mov qword ptr [rip + social_request_next_at_v1003], rax
	vzeroupper
	call send_encrypted_packet_cec90
.L8a982:
	cmp dword ptr [rip + online_client_data_4ef5508], 0
	je .L8aa80
.L8a98f:
	cmp dword ptr [rip + pending_social_request_v1003], 0
	jne .L8aa80
	cmp dword ptr [rip + account_request_length_v1003], 0
	jne .L8aa80
	cmp dword ptr [rip + session_request_state_v1003], 0
	jne .L8aa80
	movzx eax, word ptr [rip + online_client_short_4ef5512]
	lea rcx, [r12 + 500]
	lea rsi, [rip + server_member_list_v1003]
	inc eax
	mov word ptr [rip + online_client_short_4ef5512], ax
	or eax, 49152
	mov word ptr [rip + social_request_token_v1003], ax
	mov word ptr [rip + server_member_list_v1003], ax
	mov qword ptr [rip + social_request_next_at_v1003], rcx
	mov rax, r12
	cmp dword ptr [rip + online_client_data_4ef550c], 0
	je .L8aa02
	mov rax, qword ptr [rip + social_request_started_at_v1003]
.L8aa02:
	vmovq xmm0, qword ptr [rip + online_client_long_ab6bd0]
	mov edi, 37
	mov edx, 168
	mov qword ptr [rip + social_request_started_at_v1003], rax
	vmovdqu xmmword ptr [rip + pending_social_request_v1003], xmm0
	vzeroupper
	call send_encrypted_packet_cec90
	lea rdi, [rip + menu_request_copy_v1003]
	mov esi, 160
	call qword ptr [rip + strnlen_ptr]
	mov esi, eax
	lea rdi, [rip + aVi2getherChatS]
	xor eax, eax
	call log_printf_7eef0
	jmp .L8aa80
.L8aa4f:
	mov eax, dword ptr [rip + pending_social_request_v1003]
	or eax, dword ptr [rip + online_client_data_4ef5508]
	je .L8aa80
	lea rdi, [rip + aMessageNotSent]
	mov dword ptr [rip + pending_social_request_v1003], 0
	mov dword ptr [rip + online_client_data_4ef5508], 0
	vzeroupper
	call show_online_notice_ce190
.L8aa80:
	cmp dword ptr [rip + online_client_data_35f9654], 0
	mov rax, qword ptr [rip + voice_talk_record_v1003]
	mov byte ptr [rsp + 64], 0
	mov qword ptr [rsp + 56], rax
	jne .L8aaae
	xor edi, edi
	mov dword ptr [rip + online_client_data_35f9654], 1
	vzeroupper
	call load_or_save_voice_config
.L8aaae:
	cmp dword ptr [rip + is_online_connected_v1003], 2
	mov eax, dword ptr [rip + online_session_status_v1003]
	jne .L8ab91
	cmp eax, 2
	jne .L8ab91
	cmp r12, qword ptr [rip + online_client_long_35f9688]
	jb .L8ab91
	mov qword ptr [rsp + 336], 0
	vzeroupper
	call read_online_menu_color_d2ee0
	cmp qword ptr [rsp + 56], 0
	mov ebx, eax
	je .L8ab38
	mov rax, qword ptr [rsp + 56]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rax, [rax + 48732]
	je .L8ab20
	lea rsi, [rsp + 64]
	mov rdi, rax
	mov edx, 1
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L8ab38
.L8ab20:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 64]
	mov rsi, rax
	mov ecx, 1
	call read_game_memory_81670
.L8ab38:
	movzx eax, byte ptr [rsp + 64]
	xor ecx, ecx
	lea rsi, [rsp + 336]
	mov edi, 40
	mov edx, 8
	cmp al, 7
	cmovb ecx, eax
	mov eax, ebx
	shr eax, 16
	mov byte ptr [rsp + 336], cl
	mov byte ptr [rsp + 338], al
	mov byte ptr [rsp + 339], bh
	mov byte ptr [rsp + 340], bl
	call send_encrypted_packet_cec90
	lea rax, [r12 + 1500]
	mov qword ptr [rip + online_client_long_35f9688], rax
	mov eax, dword ptr [rip + online_session_status_v1003]
.L8ab91:
	cmp eax, 2
	je .L8abd9
	cmp dword ptr [rip + received_roster_version_v1003], 0
	je .L8abd9
	lea rbx, [rip + online_state_lock_v1003]
	mov rdi, rbx
	vzeroupper
	call qword ptr [rip + pthread_mutex_lock_ptr]
	lea rdi, [rip + online_player_data_v1003]
	mov edx, 526336
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov rdi, rbx
	mov dword ptr [rip + received_roster_version_v1003], 0
	call qword ptr [rip + pthread_mutex_unlock_ptr]
.L8abd9:
	cmp dword ptr [rip + data_35f964c], 1
	jne .L8abfe
	cmp dword ptr [rip + online_client_data_35f9650], 0
	je .L8abfe
	cmp r12, qword ptr [rip + online_client_data_35f9658]
	jb .L8abfe
	mov dword ptr [rip + online_client_data_35f9650], 0
.L8abfe:
	mov rax, qword ptr [rsp + 56]
	test rax, rax
	je .L8ac64
	cmp rax, qword ptr [rip + last_menu_request_stamp_v1003]
	je .L8ac64
	vpxor xmm0, xmm0, xmm0
	lea rdi, [rip + published_member_slots_v1003]
	mov edx, 1204
	mov esi, 255
	vmovdqu ymmword ptr [rip + online_client_block_3679f0c], ymm0
	vmovdqu ymmword ptr [rip + online_client_block_3679eec], ymm0
	vmovdqu ymmword ptr [rip + online_client_block_3679ecc], ymm0
	vmovdqu ymmword ptr [rip + online_client_block_3679eac], ymm0
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov rax, qword ptr [rsp + 56]
	mov word ptr [rip + published_status_pair_v1003], 65535
	mov qword ptr [rip + last_menu_request_stamp_v1003], rax
.L8ac64:
	lea rdi, [rip + online_state_lock_v1003]
	vzeroupper
	call qword ptr [rip + pthread_mutex_lock_ptr]
	cmp dword ptr [rip + online_session_status_v1003], 2
	mov eax, dword ptr [rip + session_member_count_v1003]
	sete cl
	test eax, eax
	setg dl
	and dl, cl
	cmp dl, 1
	jne .L8b020
	mov rcx, qword ptr [rsp + 56]
	lea r9, [rip + online_client_data_50cb6a9]
	xor edi, edi
	lea r10, [rip + session_member_slots_v1003]
	lea r11, [rip + online_player_data_v1003]
	lea r8, [rip + online_state_lock_v1003]
	mov dword ptr [rsp + 88], 0
	add rcx, 49948
	mov qword ptr [rsp + 320], rcx
	.byte 0x66,0x90
.L8acd0:
	mov r14, rdi
	mov r15d, 2166136261
	shl r14, 5
	movzx ecx, byte ptr [r14 + r10 + 8]
	test cl, cl
	je .L8ad07
	mov rdx, r9
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L8acf0:
	movzx ecx, cl
	xor ecx, r15d
	imul r15d, ecx, 16777619
	movzx ecx, byte ptr [rdx]
	inc rdx
	test cl, cl
	jne .L8acf0
.L8ad07:
	add r14, r10
	movzx r13d, word ptr [r14]
	mov rbx, qword ptr [rip + server_message_stamp_v1003]
	mov ecx, 4294967295
	mov rdx, r11
	xor r12d, r12d
	jmp .L8ad43
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8ad30:
	mov ecx, r12d
.L8ad33:
	inc r12
	add rdx, 16448
	cmp r12, 32
	je .L8adb0
.L8ad43:
	movzx esi, word ptr [rdx]
	cmp si, r13w
	je .L8ad90
	test si, si
	je .L8ad70
	test ecx, ecx
	jns .L8ad33
	mov rsi, rbx
	sub rsi, qword ptr [rdx + 48]
	cmp rsi, 3001
	jae .L8ad30
	jmp .L8ad33
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8ad70:
	test ecx, ecx
	js .L8ad30
	mov esi, ecx
	imul rsi, rsi, 16448
	cmp word ptr [rsi + r8 + 96], 0
	jne .L8ad30
	jmp .L8ad33
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8ad90:
	test r13w, r13w
	je .L8ae00
	cmp r12, 32
	je .L8adb6
	jmp .L8ae65
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8adb0:
	test r13w, r13w
	je .L8ae00
.L8adb6:
	test ecx, ecx
	js .L8ae00
	mov r12d, ecx
	mov qword ptr [rsp + 128], rbx
	mov qword ptr [rsp + 96], rdi
	mov qword ptr [rsp + 328], r9
	imul rax, r12, 16448
	lea rbx, [rax + r8 + 96]
	cmp word ptr [rax + r8 + 96], r13w
	jne .L8ae07
	mov rax, qword ptr [rbx + 56]
	mov qword ptr [rsp + 120], rax
	jmp .L8ae10
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8ae00:
	mov cl, 1
	jmp .L8aff0
.L8ae07:
	mov qword ptr [rsp + 120], 0
.L8ae10:
	mov edx, 16448
	mov rdi, rbx
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov rax, qword ptr [rsp + 120]
	mov rcx, qword ptr [rsp + 128]
	mov rdi, qword ptr [rsp + 96]
	mov r9, qword ptr [rsp + 328]
	mov word ptr [rbx], r13w
	mov dword ptr [rbx + 8], 16777215
	lea r8, [rip + online_state_lock_v1003]
	lea r10, [rip + session_member_slots_v1003]
	lea r11, [rip + online_player_data_v1003]
	mov qword ptr [rbx + 56], rax
	mov qword ptr [rbx + 48], rcx
	mov rbx, rcx
.L8ae65:
	imul rax, r12, 16448
	mov qword ptr [rsp + 128], rbx
	lea rbx, [rax + r8 + 96]
	mov eax, dword ptr [rax + r8 + 112]
	test eax, eax
	je .L8aece
	cmp eax, r15d
	je .L8aece
	test byte ptr [r14 + 4], 1
	jne .L8aece
	mov qword ptr [rsp + 96], rdi
	mov edx, 16448
	mov rdi, rbx
	xor esi, esi
	mov r14, r9
	call qword ptr [rip + memset_ptr]
	mov rdi, qword ptr [rsp + 96]
	lea r11, [rip + online_player_data_v1003]
	lea r10, [rip + session_member_slots_v1003]
	mov r9, r14
	lea r8, [rip + online_state_lock_v1003]
	mov word ptr [rbx], r13w
	mov dword ptr [rbx + 8], 16777215
.L8aece:
	mov rax, qword ptr [rsp + 128]
	mov dword ptr [rbx + 16], r15d
	mov qword ptr [rbx + 48], rax
	cmp qword ptr [rbx + 56], 0
	je .L8aef2
	cmp qword ptr [rsp + 56], 0
	jne .L8af07
	jmp .L8af90
.L8aef2:
	mov rax, qword ptr [rsp + 32]
	mov qword ptr [rbx + 56], rax
	cmp qword ptr [rsp + 56], 0
	je .L8af90
.L8af07:
	cmp byte ptr [rbx + 3], 2
	.byte 0x0f,0x85,0x7f,0x00,0x00,0x00
	mov eax, dword ptr [rbx + 12]
	cmp eax, dword ptr [r8 + 4*r12 + 526444]
	je .L8af90
	mov rsi, r12
	mov r15, r9
	mov r14, rdi
	lea rdx, [rbx + 64]
	shl rsi, 14
	add rsi, qword ptr [rsp + 320]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L8af57
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 16384
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L8af67
.L8af57:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov ecx, 16384
	call write_game_memory_83b50
.L8af67:
	mov rdi, r14
	lea r8, [rip + online_state_lock_v1003]
	mov r9, r15
	lea r10, [rip + session_member_slots_v1003]
	lea r11, [rip + online_player_data_v1003]
	test eax, eax
	.byte 0x0f,0x84,0x7f,0x00,0x00,0x00
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L8af90:
	cmp byte ptr [rbx + 3], 2
	jne .L8afa5
.L8af96:
	mov al, 1
	mov ecx, dword ptr [rbx + 12]
	cmp ecx, dword ptr [r8 + 4*r12 + 526444]
	je .L8afd0
.L8afa5:
	cmp byte ptr [rbx + 5], 0
	je .L8afb1
	cmp byte ptr [rbx + 20], 0
	je .L8afc5
.L8afb1:
	mov rax, qword ptr [rsp + 32]
	sub rax, qword ptr [rbx + 56]
	cmp rax, 4000
	setae al
	jmp .L8afd0
.L8afc5:
	mov al, 1
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8afd0:
	or al, byte ptr [rbx + 6]
	mov ecx, dword ptr [rsp + 88]
	add cl, al
	cmp dword ptr [rip + online_session_status_v1003], 2
	mov byte ptr [rbx + 6], al
	mov eax, dword ptr [rip + session_member_count_v1003]
	mov dword ptr [rsp + 88], ecx
	sete cl
.L8aff0:
	inc rdi
	test cl, cl
	je .L8b02c
	movsxd rcx, eax
	add r9, 32
	cmp rdi, rcx
	jl .L8acd0
	jmp .L8b02c
	mov eax, dword ptr [rbx + 12]
	mov dword ptr [r8 + 4*r12 + 526444], eax
	cmp byte ptr [rbx + 3], 2
	je .L8af96
	jmp .L8afa5
.L8b020:
	mov dword ptr [rsp + 88], 0
	xor ebx, ebx
	jmp .L8b034
.L8b02c:
	mov r12, qword ptr [rsp + 32]
	mov rbx, rdi
.L8b034:
	lea r14, [rip + online_state_lock_v1003]
	mov rdi, r14
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	cmp qword ptr [rsp + 56], 0
	je .L8b459
	mov eax, dword ptr [rsp + 88]
	cmp byte ptr [rip + published_status_pair_v1003], bl
	jne .L8b064
	cmp byte ptr [rip + online_client_data_3679ea9], al
	je .L8b0b8
.L8b064:
	mov rcx, qword ptr [rsp + 56]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov byte ptr [rsp + 336], bl
	mov byte ptr [rsp + 337], al
	lea rax, [rcx + 48736]
	je .L8b463
	lea rsi, [rsp + 336]
	mov rdi, rax
	mov edx, 2
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .L8b0b8
.L8b0a9:
	movzx eax, word ptr [rsp + 336]
	mov word ptr [rip + published_status_pair_v1003], ax
.L8b0b8:
	mov eax, dword ptr [rip + online_session_status_v1003]
	cmp eax, 2
	setne cl
	cmp byte ptr [rip + published_member_slots_v1003], 0
	sete dl
	test cl, dl
	jne .L8b92c
	cmp r12, qword ptr [rip + invite_cooldown_until_v1003]
	jb .L8b92c
	lea rax, [r12 + 250]
	lea rdi, [rsp + 336]
	mov edx, 1204
	xor esi, esi
	lea rbx, [rip + online_state_lock_v1003]
	xor r15d, r15d
	mov qword ptr [rip + invite_cooldown_until_v1003], rax
	call qword ptr [rip + memset_ptr]
	mov rdi, rbx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	cmp dword ptr [rip + online_session_status_v1003], 2
	jne .L8b3e0
	lea rdx, [rsp + 388]
	lea rsi, [rip + session_member_slots_v1003]
	xor r15d, r15d
	xor r12d, r12d
.L8b13c:
	movsxd rax, dword ptr [rip + session_member_count_v1003]
	cmp r12, rax
	jge .L8b3db
	cmp r15, 31
	ja .L8b3db
	lea rcx, [r12 + 1]
	shl r12, 5
	neg rax
	lea r13, [r12 + rsi + 8]
	mov r12, rcx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L8b170:
	movzx ecx, word ptr [r13 - 8]
	test cx, cx
	jne .L8b191
	lea rcx, [rax + r12 + 1]
	inc r12
	add r13, 32
	cmp rcx, 1
	jne .L8b170
	jmp .L8b3db
.L8b191:
	lea rax, [r15 + 8*r15]
	lea rbx, [rdx + 4*rax]
	lea rdx, [rip + online_client_data_35f96a8]
	xor eax, eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8b1b0:
	movzx esi, word ptr [rdx - 8]
	cmp si, cx
	je .L8b1d5
	inc rax
	add rdx, 16448
	cmp rax, 32
	jne .L8b1b0
	mov edi, 16777215
	mov eax, 32
	jmp .L8b1d7
.L8b1d5:
	mov edi, dword ptr [rdx]
.L8b1d7:
	movzx edx, byte ptr [r13 - 4]
	and edx, 1
	mov r8d, edx
	shl r8d, 24
	or r8d, edi
	mov dword ptr [rbx], r8d
	movzx r8d, word ptr [r13 - 6]
	mov word ptr [rbx + 8], r8w
	cmp si, cx
	jne .L8b23f
	mov ecx, eax
	lea r8, [rip + online_state_lock_v1003]
	imul rsi, rcx, 16448
	cmp byte ptr [rsi + r8 + 99], 2
	movzx edi, byte ptr [rsi + r8 + 98]
	mov byte ptr [rbx + 10], dil
	jne .L8b243
	lea rsi, [rsi + r8 + 96]
	mov ecx, dword ptr [r8 + 4*rcx + 526444]
	cmp ecx, dword ptr [rsi + 12]
	mov esi, 255
	cmovne eax, esi
	mov esi, 0
	cmovne ecx, esi
	jmp .L8b247
.L8b23f:
	mov byte ptr [rbx + 10], 0
.L8b243:
	xor ecx, ecx
	mov al, -1
.L8b247:
	mov byte ptr [rbx + 11], al
	mov dword ptr [rbx + 4], ecx
	mov rcx, r13
	test dl, dl
	je .L8b27b
	cmp byte ptr [rip + login_file_record_v1003], 0
	lea rdx, [rip + src]
	lea rax, [rip + login_file_record_v1003]
	mov rcx, rdx
	cmovne rcx, rax
	cmp dword ptr [rip + login_state_v1003], 4
	cmovne rcx, rdx
.L8b27b:
	add rbx, 12
	mov esi, 24
	lea rdx, [rip + aS]
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	test byte ptr [r13 - 4], 1
	lea r8, [rip + notice_record_v1003]
	je .L8b3bc
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	lea rcx, [rip + aYou]
	jne .L8b334
	mov edx, dword ptr [rip + notice_record_v1003]
	lea rcx, [rip + aYou]
	lea eax, [rdx - 131072]
	cmp eax, 4294836225
	jb .L8b334
	xor eax, eax
	jmp .L8b2e2
.L8b2d6:
	mov eax, ecx
	mov ecx, edx
	inc eax
.L8b2dc:
	mov edx, ecx
	cmp eax, ecx
	jae .L8b32d
.L8b2e2:
	lea ecx, [rdx + rax]
	shr ecx
	lea esi, [8*rcx]
	mov edi, dword ptr [rsi + r8 + 8]
	cmp edi, 1354289307
	jbe .L8b2d6
	cmp edi, 1354289308
	jne .L8b2dc
	mov eax, dword ptr [rsi + r8 + 12]
	lea rcx, [rip + aYou]
	cmp rax, 1048574
	ja .L8b334
	cmp byte ptr [rax + r8], 0
	lea rcx, [r8 + rax]
	lea rax, [rip + aYou]
	cmove rcx, rax
	jmp .L8b334
.L8b32d:
	lea rcx, [rip + aYou]
.L8b334:
	mov esi, 16
	lea rdi, [rsp + 160]
	lea rdx, [rip + aS_0]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	mov r13d, eax
	call qword ptr [rip + strlen_ptr]
	cmp r13d, 15
	mov edx, 15
	mov ecx, 23
	cmovl edx, r13d
	sub ecx, edx
	cmp ecx, eax
	cmovge ecx, eax
	test ecx, ecx
	jle .L8b38e
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L8b380:
	mov eax, ecx
	cmp byte ptr [rbx + rax], -65
	jg .L8b38e
	dec ecx
	jg .L8b380
	xor ecx, ecx
.L8b38e:
	cmp r13d, 11
	jg .L8b3bc
	movsxd rax, ecx
	mov esi, 24
	lea rdx, [rip + aS]
	lea rcx, [rsp + 160]
	add rbx, rax
	sub rsi, rax
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
.L8b3bc:
	inc r15
	cmp dword ptr [rip + online_session_status_v1003], 2
	lea rdx, [rsp + 388]
	lea rsi, [rip + session_member_slots_v1003]
	je .L8b13c
.L8b3db:
	mov r12, qword ptr [rsp + 32]
.L8b3e0:
	lea rdi, [rip + online_state_lock_v1003]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov eax, dword ptr [rip + online_client_data_35f9660]
	cmp eax, r15d
	jl .L8b404
	xor eax, eax
	mov dword ptr [rip + online_client_data_35f9660], 0
.L8b404:
	cmp byte ptr [rip + online_client_data_4497854], 1
	mov byte ptr [rsp + 336], r15b
	mov byte ptr [rsp + 337], al
	lea rax, [rip + aPublic]
	lea rcx, [rip + aPrivate]
	cmove rcx, rax
	movzx esi, byte ptr [rcx]
	test sil, sil
	je .L8b48b
	lea rdx, [rcx + 1]
	mov eax, 2166136261
	nop dword ptr [rax]
.L8b440:
	movzx esi, sil
	xor esi, eax
	imul eax, esi, 16777619
	movzx esi, byte ptr [rdx]
	inc rdx
	test sil, sil
	jne .L8b440
	jmp .L8b490
.L8b459:
	mov byte ptr [rsp + 16], 0
	jmp .L8b9c6
.L8b463:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 336]
	mov rsi, rax
	mov ecx, 2
	call write_game_memory_83b50
	test eax, eax
	jne .L8b0b8
	jmp .L8b0a9
.L8b48b:
	mov eax, 2166136261
.L8b490:
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	lea rdi, [rsp + 340]
	jne .L8b4bb
	mov r8d, dword ptr [rip + notice_record_v1003]
	lea edx, [r8 - 131072]
	cmp edx, 4294836225
	jae .L8b574
.L8b4bb:
	movzx eax, byte ptr [rip + online_client_data_4497855]
	mov edx, 32
	mov esi, 48
	mov r8d, r15d
	test al, al
	cmovne edx, eax
	xor eax, eax
	movzx r9d, dl
	lea rdx, [rip + aSDD]
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rip + published_member_slots_v1003]
	lea rdi, [rsp + 336]
	mov edx, 1204
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L8b926
	mov rax, qword ptr [rsp + 56]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rax, [rax + 48744]
	je .L8b5ce
	lea rsi, [rsp + 336]
	mov rdi, rax
	mov edx, 1204
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .L8b926
	jmp .L8b5f1
.L8b549:
	lea rdi, [rip + aMessageNotSent]
	mov dword ptr [rip + pending_social_request_v1003], 0
	vzeroupper
	call show_online_notice_ce190
	cmp dword ptr [rip + online_client_data_4ef5508], 0
	jne .L8a98f
	jmp .L8aa80
.L8b574:
	xor esi, esi
	lea rdx, [rip + notice_record_v1003]
	jmp .L8b594
	nop
.L8b580:
	mov esi, r9d
	mov r9d, r8d
	inc esi
.L8b588:
	mov r8d, r9d
	cmp esi, r9d
	jae .L8b4bb
.L8b594:
	lea r9d, [r8 + rsi]
	shr r9d
	lea r10d, [8*r9]
	cmp dword ptr [r10 + rdx + 8], eax
	jb .L8b580
	ja .L8b588
	mov eax, dword ptr [r10 + rdx + 12]
	cmp rax, 1048574
	ja .L8b4bb
	cmp byte ptr [rax + rdx], 0
	lea rsi, [rdx + rax]
	cmovne rcx, rsi
	jmp .L8b4bb
.L8b5ce:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 336]
	mov rsi, rax
	mov ecx, 1204
	call write_game_memory_83b50
	test eax, eax
	jne .L8b926
.L8b5f1:
	mov eax, dword ptr [rip + online_client_int_35f9680]
	lea rdi, [rip + published_member_slots_v1003]
	lea rsi, [rsp + 336]
	mov edx, 1204
	inc eax
	mov dword ptr [rip + online_client_int_35f9680], eax
	mov dword ptr [rsp + 160], eax
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rsp + 56]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rax, [rax + 48740]
	je .L8b90b
	lea rsi, [rsp + 160]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L8b926
.L8b658:
	mov dword ptr [rip + account_request_length_v1003], 0
	mov byte ptr [rip + account_request_payload_v1003], 0
	mov byte ptr [rip + account_request_payload_b_v1003], 0
	mov byte ptr [rip + account_request_payload_c_v1003], 0
	mov byte ptr [rip + data_4ef4bde], 0
	mov byte ptr [rip + account_request_payload_d_v1003], 0
	mov byte ptr [rip + data_4ef4be0], 0
	mov byte ptr [rip + data_4ef4be1], 0
	mov byte ptr [rip + data_4ef4be2], 0
	mov byte ptr [rip + data_4ef4be3], 0
	mov byte ptr [rip + data_4ef4be4], 0
	mov byte ptr [rip + data_4ef4be5], 0
	mov byte ptr [rip + data_4ef4be6], 0
	mov byte ptr [rip + data_4ef4be7], 0
	mov byte ptr [rip + data_4ef4be8], 0
	mov byte ptr [rip + data_4ef4be9], 0
	mov byte ptr [rip + data_4ef4bea], 0
	mov byte ptr [rip + data_4ef4beb], 0
	mov byte ptr [rip + data_4ef4bec], 0
	mov byte ptr [rip + data_4ef4bed], 0
	mov byte ptr [rip + data_4ef4bee], 0
	cmp dword ptr [rip + login_state_v1003], 4
	je .L8a831
	xor edi, edi
	vzeroupper
	call build_login_qr_code_cd780
	vmovdqu ymm0, ymmword ptr [rip + online_client_block_a7d77c]
	movabs rax, 30243645579093358
	lea rsi, [rip + online_client_block_a7d77c]
	lea rdi, [rip + aVi2getherS]
	mov byte ptr [rip + online_status_revision_v1003], 0
	mov qword ptr [rip + online_client_data_367a467], rax
	xor eax, eax
	vmovdqu ymmword ptr [rip + online_status_text_v1003], ymm0
	vzeroupper
	call log_printf_7eef0
	movzx eax, byte ptr [rip + online_menu_revision_v1003]
	mov ecx, 1
	inc al
	movzx eax, al
	cmovne ecx, eax
	mov byte ptr [rip + online_menu_revision_v1003], cl
	mov byte ptr [rip + online_status_revision_v1003], cl
	jmp .L8a831
.L8b76a:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 48]
	mov rsi, rax
	mov ecx, 4
	call read_game_memory_81670
	test eax, eax
	jne .L8a3e9
.L8b78a:
	mov rax, qword ptr [rsp + 16]
	mov byte ptr [rsp + 44], 0
	cmp rax, qword ptr [rip + voice_talk_record_v1003]
	je .L8b8a5
	cmp byte ptr [rip + notice_display_mode_v1003], 0
	mov qword ptr [rsp + 336], 0
	mov dword ptr [rsp + 160], 0
	jne .L8b814
	lea rsi, [rsp + 336]
	lea rdx, [rsp + 160]
	mov edi, 1048576
	call load_language_file_a1ac0
	test eax, eax
	mov eax, dword ptr [rsp + 160]
	sete cl
	cmp eax, 1048576
	setb dl
	and dl, cl
	cmp dl, 1
	jne .L8b814
	mov rsi, qword ptr [rsp + 336]
	mov edx, eax
	lea rdi, [rip + notice_record_v1003]
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rip + notice_display_mode_v1003], 1
.L8b814:
	mov rbx, qword ptr [rip + memset_ptr]
	lea rdi, [rip + player_list_block_v1003]
	mov edx, 75368
	xor esi, esi
	call rbx
	lea rdi, [rip + previous_player_rows_v1003]
	mov edx, 75336
	mov esi, 255
	call rbx
	vmovq xmm0, qword ptr [rsp + 68]
	mov eax, dword ptr [rsp + 48]
	mov rsi, qword ptr [rsp + 16]
	add eax, -9
	mov qword ptr [rip + voice_talk_record_v1003], rsi
	vpshufd xmm0, xmm0, 225
	vmovq qword ptr [rip + menu_request_header_v1003], xmm0
	cmp eax, -8
	ja .L8b892
	add rsi, 48456
	lea rax, [rsp + 48]
	mov edx, 4
	mov dword ptr [rsp + 48], 8
	mov rdi, rsi
	mov rsi, rax
	call write_menu_memory_947c0
	mov rsi, qword ptr [rsp + 16]
.L8b892:
	lea rdi, [rip + aVi2getherOnlin]
	xor eax, eax
	call log_printf_7eef0
	mov rax, qword ptr [rsp + 16]
.L8b8a5:
	add rax, 48735
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L8c35e
	lea rsi, [rsp + 44]
	mov rdi, rax
	mov edx, 1
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L8c376
.L8b8d1:
	mov eax, dword ptr [rip + login_state_v1003]
	and eax, -2
	cmp eax, 2
	jne .L8c32f
	cmp r12, qword ptr [rip + login_code_expires_at_v1003]
	jb .L8c32f
	xor edi, edi
	vzeroupper
	call build_login_qr_code_cd780
	lea rdi, [rip + aTheCodeExpired]
	call set_online_status_text_c0b50
	jmp .L8a91b
.L8b90b:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 160]
	mov rsi, rax
	mov ecx, 4
	call write_game_memory_83b50
.L8b926:
	mov eax, dword ptr [rip + online_session_status_v1003]
.L8b92c:
	cmp eax, 2
	jne .L8b97b
	mov eax, dword ptr [rip + data_35f964c]
	test eax, eax
	je .L8b963
	cmp eax, 1
	jne .L8b97b
	cmp dword ptr [rip + online_client_data_35f9650], 0
	je .L8b97b
	mov rax, qword ptr [rsp + 56]
	cmp qword ptr [rip + last_menu_request_stamp_v1003], rax
	sete al
	cmp r12, qword ptr [rip + online_client_data_35f9658]
	jae .L8b97b
	jmp .L8b97d
.L8b963:
	mov rax, qword ptr [rsp + 56]
	cmp qword ptr [rip + last_menu_request_stamp_v1003], rax
	sete al
	cmp dword ptr [rip + online_client_data_35f9650], 0
	je .L8b97d
.L8b97b:
	xor eax, eax
.L8b97d:
	mov byte ptr [rsp + 16], al
	mov rax, qword ptr [rsp + 56]
	add rax, 48733
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L8b9ae
	lea rsi, [rsp + 16]
	mov rdi, rax
	mov edx, 1
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L8b9c6
.L8b9ae:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 16]
	mov rsi, rax
	mov ecx, 1
	call write_game_memory_83b50
.L8b9c6:
	mov rdi, r14
	call qword ptr [rip + pthread_mutex_lock_ptr]
	xor r13d, r13d
	xor ecx, ecx
	xor eax, eax
	jmp .L8b9fe
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8b9e0:
	add r13d, esi
	xor esi, esi
	cmp dl, 3
	sete sil
	add rcx, 16448
	or eax, esi
	cmp rcx, 526336
	je .L8ba35
.L8b9fe:
	movzx edx, byte ptr [rcx + r14 + 99]
	mov esi, 1
	cmp dl, 1
	je .L8b9e0
	xor esi, esi
	cmp word ptr [rcx + r14 + 96], 0
	je .L8b9e0
	test dl, dl
	jne .L8b9e0
	cmp byte ptr [rcx + r14 + 116], 0
	je .L8b9e0
	xor esi, esi
	cmp r12, qword ptr [rcx + r14 + 136]
	setae sil
	jmp .L8b9e0
.L8ba35:
	add r13d, eax
	cmp r13d, dword ptr [rip + online_client_data_35f9648]
	.byte 0x0f,0x8e,0x7f,0x00,0x00,0x00
	mov r15, qword ptr [rip + pthread_create_ptr]
	mov r12, qword ptr [rip + pthread_attr_destroy_ptr]
	lea rbx, [rsp + 160]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L8ba60:
	mov eax, dword ptr [rip + online_client_data_35f9648]
	cmp eax, 2
	jg .L8bac4
	mov rdi, rbx
	call qword ptr [rip + pthread_attr_init_ptr]
	mov rdi, rbx
	mov esi, 1
	call qword ptr [rip + pthread_attr_setdetachstate_ptr]
	mov esi, 1048576
	mov rdi, rbx
	call qword ptr [rip + pthread_attr_setstacksize_ptr]
	lea rdi, [rsp + 336]
	mov rsi, rbx
	lea rdx, [rip + fetch_player_avatars_thread]
	xor ecx, ecx
	call r15
	mov rdi, rbx
	mov r14d, eax
	call r12
	test r14d, r14d
	jne .L8bac4
	inc dword ptr [rip + online_client_data_35f9648]
	cmp r13d, dword ptr [rip + online_client_data_35f9648]
	jg .L8ba60
.L8bac4:
	lea rdi, [rip + online_state_lock_v1003]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	cmp dword ptr [rip + online_client_int_52003fc], 0
	mov r12, qword ptr [rip + voice_talk_record_v1003]
	mov byte ptr [rsp + 18], 0
	mov word ptr [rsp + 16], 1
	mov byte ptr [rsp + 48], 0
	mov dword ptr [rsp + 64], 0
	jne .L8bc9f
	lea rdi, [rip + new]
	lea rsi, [rip + aRb]
	mov dword ptr [rip + online_client_int_52003fc], 1
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L8bc46
	lea rbx, [rip + recent_players_header_v1003]
	mov esi, 1
	mov edx, 264
	mov rcx, rax
	mov r14, rax
	mov rdi, rbx
	call qword ptr [rip + fread_ptr]
	xor r15d, r15d
	cmp rax, 264
	jne .L8bb67
	cmp dword ptr [rip + recent_players_header_v1003], 826361650
	jne .L8bb67
	cmp dword ptr [rip + online_client_data_52002dc], 9
	setb r15b
.L8bb67:
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
	mov eax, dword ptr [rip + online_client_data_52002dc]
	test eax, eax
	setne cl
	and cl, r15b
	cmp cl, 1
	jne .L8bc41
	vbroadcastss xmm0, dword ptr [rip + int_aee1b8]
	vmovss xmm1, dword ptr [rip + online_client_int_aee294]
	vmovss xmm2, dword ptr [rip + online_client_int_aedf5c]
	vmovss xmm3, dword ptr [rip + int_aedbe8]
	vmovss xmm4, dword ptr [rip + int_aee014]
	mov eax, eax
	xor ecx, ecx
	vpxor xmm5, xmm5, xmm5
	shl rax, 5
	jmp .L8bbcf
	.byte 0x66,0x90
.L8bbc0:
	xor edx, edx
.L8bbc2:
	mov byte ptr [rcx + rbx + 33], dl
	add rcx, 32
	cmp rax, rcx
	je .L8bc41
.L8bbcf:
	cmp byte ptr [rcx + rbx + 32], 1
	movzx edx, byte ptr [rcx + rbx + 33]
	sete byte ptr [rcx + rbx + 32]
	cmp dl, 1
	jne .L8bbc0
	vmovss xmm6, dword ptr [rcx + rbx + 16]
	vandps xmm7, xmm6, xmm0
	vucomiss xmm1, xmm7
	jbe .L8bbc0
	vmovss xmm7, dword ptr [rcx + rbx + 20]
	vandps xmm8, xmm7, xmm0
	vucomiss xmm1, xmm8
	jbe .L8bbc0
	vmovss xmm8, dword ptr [rcx + rbx + 24]
	xor edx, edx
	vucomiss xmm8, xmm2
	jbe .L8bbc2
	vucomiss xmm3, xmm8
	jbe .L8bbc2
	vmovss xmm8, dword ptr [rcx + rbx + 28]
	vandps xmm8, xmm8, xmm0
	vucomiss xmm4, xmm8
	jbe .L8bbc0
	vcmpneqss xmm7, xmm7, xmm5
	vcmpneqss xmm6, xmm6, xmm5
	vorps xmm6, xmm6, xmm7
	vmovd edx, xmm6
	and dl, 1
	jmp .L8bbc2
.L8bc41:
	test r15b, r15b
	jne .L8bc9f
.L8bc46:
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rip + online_client_long_52003d8], 0
	vmovdqu ymmword ptr [rip + recent_players_header_v1003], ymm0
	vmovdqu ymmword ptr [rip + online_client_block_52003b8], ymm0
	vmovdqu ymmword ptr [rip + online_client_block_5200398], ymm0
	vmovdqu ymmword ptr [rip + online_client_block_5200378], ymm0
	vmovdqu ymmword ptr [rip + online_client_block_5200358], ymm0
	vmovdqu ymmword ptr [rip + online_client_block_5200338], ymm0
	vmovdqu ymmword ptr [rip + online_client_block_5200318], ymm0
	vmovdqu ymmword ptr [rip + recent_player_records_v1003], ymm0
	mov dword ptr [rip + recent_players_header_v1003], 826361650
.L8bc9f:
	mov rax, qword ptr [rip + account_discord_id_v1003]
	test rax, rax
	je .L8bcfd
	mov rcx, rax
	movabs rsi, -4658895280553007687
	movabs rdx, -7723592293110705685
	mov r13d, 2
	shr rcx, 30
	xor rcx, rax
	imul rsi, rcx
	mov rcx, rsi
	shr rcx, 27
	xor rcx, rsi
	imul rdx, rcx
	mov rcx, rdx
	shr rcx, 31
	xor rcx, rdx
	cmp rcx, 3
	cmovae r13, rcx
	test r12, r12
	jne .L8bd2c
	jmp .L8d55d
.L8bcfd:
	cmp dword ptr [rip + online_client_data_52002dc], 0
	mov r13d, 1
	mov eax, 1
	je .L8bd18
	mov rax, qword ptr [rip + online_client_data_52002e0]
.L8bd18:
	cmp dword ptr [rip + is_logged_in_v1003], 0
	cmovne r13, rax
	test r12, r12
	je .L8d55d
.L8bd2c:
	cmp r13, qword ptr [rip + online_client_long_52003e0]
	jne .L8bdac
	cmp r12, qword ptr [rip + online_client_long_52003e8]
	jne .L8bdac
	mov ebx, dword ptr [rip + is_voice_option_enabled_v1003]
	cmp dword ptr [rip + saved_voice_option_v1003], ebx
	je .L8c094
	mov eax, dword ptr [rip + online_client_data_52002dc]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rsp + 352], 0
	vmovdqa xmmword ptr [rsp + 336], xmm0
	test rax, rax
	je .L8bd9e
	lea rdx, [rip + online_client_data_52002e0]
	xor ecx, ecx
	nop dword ptr [rax]
.L8bd80:
	cmp qword ptr [rdx], r13
	je .L8be22
	inc rcx
	add rdx, 32
	cmp rax, rcx
	jne .L8bd80
	cmp eax, 7
	ja .L8bffc
.L8bd9e:
	lea ecx, [rax + 1]
	mov dword ptr [rip + online_client_data_52002dc], ecx
	jmp .L8bffe
.L8bdac:
	mov eax, dword ptr [rip + online_client_data_52002dc]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rsp + 352], 0
	vmovdqa xmmword ptr [rsp + 336], xmm0
	test rax, rax
	je .L8bdf6
	lea rdx, [rip + online_client_data_52002e0]
	xor ecx, ecx
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L8bde0:
	cmp qword ptr [rdx], r13
	je .L8be01
	inc rcx
	add rdx, 32
	cmp rax, rcx
	jne .L8bde0
	cmp eax, 7
	ja .L8be46
.L8bdf6:
	lea ecx, [rax + 1]
	mov dword ptr [rip + online_client_data_52002dc], ecx
	jmp .L8be48
.L8be01:
	vmovdqu xmm0, xmmword ptr [rdx + 8]
	mov rax, qword ptr [rdx + 24]
	mov rbx, qword ptr [rdx]
	mov qword ptr [rsp + 352], rax
	mov eax, ecx
	vmovdqa xmmword ptr [rsp + 336], xmm0
	jmp .L8be4b
.L8be22:
	vmovdqu xmm0, xmmword ptr [rdx + 8]
	mov rax, qword ptr [rdx + 24]
	mov r14, qword ptr [rdx]
	mov qword ptr [rsp + 352], rax
	mov eax, ecx
	vmovdqa xmmword ptr [rsp + 336], xmm0
	jmp .L8c001
.L8be46:
	dec eax
.L8be48:
	mov rbx, r13
.L8be4b:
	mov edx, eax
	lea rdi, [rip + online_client_data_5200300]
	lea rsi, [rip + online_client_data_52002e0]
	shl rdx, 5
	vzeroupper
	call qword ptr [rip + memmove_ptr]
	vmovdqa xmm0, xmmword ptr [rsp + 336]
	mov rax, qword ptr [rsp + 352]
	mov ecx, dword ptr [rip + is_voice_option_enabled_v1003]
	mov qword ptr [rip + online_client_data_52002e0], rbx
	test al, al
	mov qword ptr [rip + recent_player_records_v1003], rax
	setne al
	test ecx, ecx
	sete dl
	and dl, al
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	vmovdqu xmmword ptr [rip + online_client_data_52002e8], xmm0
	mov byte ptr [rsp + 17], dl
	movzx eax, byte ptr [rip + online_client_data_52002f9]
	mov dword ptr [rip + saved_voice_option_v1003], ecx
	mov byte ptr [rsp + 18], al
	lea rax, [r12 + 601144]
	je .L8bedd
	lea rsi, [rsp + 64]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L8bef5
.L8bedd:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 64]
	mov rsi, rax
	mov ecx, 4
	call read_game_memory_81670
.L8bef5:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rax, [r12 + 601143]
	je .L8bf1f
	lea rsi, [rsp + 48]
	mov rdi, rax
	mov edx, 1
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L8bf37
.L8bf1f:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 48]
	mov rsi, rax
	mov ecx, 1
	call write_game_memory_83b50
.L8bf37:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rax, [r12 + 601124]
	je .L8bf6b
	lea rsi, [rip + online_client_data_52002e8]
	mov rdi, rax
	mov edx, 16
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .L8d645
	jmp .L8bf8d
.L8bf6b:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + online_client_data_52002e8]
	mov rsi, rax
	mov ecx, 16
	call write_game_memory_83b50
	test eax, eax
	jne .L8d645
.L8bf8d:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rax, [r12 + 601140]
	je .L8bfbf
	lea rsi, [rsp + 16]
	mov rdi, rax
	mov edx, 3
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .L8d645
	jmp .L8bfdf
.L8bfbf:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 16]
	mov rsi, rax
	mov ecx, 3
	call write_game_memory_83b50
	test eax, eax
	jne .L8d645
.L8bfdf:
	mov eax, dword ptr [rsp + 64]
	mov qword ptr [rip + online_client_long_52003e0], r13
	mov qword ptr [rip + online_client_long_52003e8], r12
	mov dword ptr [rip + menu_box_last_value_v1003], eax
	jmp .L8d645
.L8bffc:
	dec eax
.L8bffe:
	mov r14, r13
.L8c001:
	mov edx, eax
	lea rdi, [rip + online_client_data_5200300]
	lea rsi, [rip + online_client_data_52002e0]
	shl rdx, 5
	vzeroupper
	call qword ptr [rip + memmove_ptr]
	mov rax, qword ptr [rsp + 352]
	vmovdqa xmm0, xmmword ptr [rsp + 336]
	mov qword ptr [rip + online_client_data_52002e0], r14
	lea rdx, [rsp + 17]
	lea rsi, [r12 + 601141]
	test al, al
	mov qword ptr [rip + recent_player_records_v1003], rax
	setne al
	test ebx, ebx
	sete cl
	and cl, al
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	vmovdqu xmmword ptr [rip + online_client_data_52002e8], xmm0
	mov byte ptr [rsp + 17], cl
	je .L8c141
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 1
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .L8c094
.L8c088:
	mov eax, dword ptr [rip + is_voice_option_enabled_v1003]
	mov dword ptr [rip + saved_voice_option_v1003], eax
.L8c094:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rbx, [r12 + 601143]
	je .L8c0c5
	lea rsi, [rsp + 48]
	mov rdi, rbx
	mov edx, 1
	xor ecx, ecx
	vzeroupper
	call copy_game_memory_direct_944a0
	test eax, eax
	je .L8c0e8
	jmp .L8c243
.L8c0c5:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 48]
	mov rsi, rbx
	mov ecx, 1
	vzeroupper
	call read_game_memory_81670
	test eax, eax
	jne .L8c243
.L8c0e8:
	cmp byte ptr [rsp + 48], 1
	jne .L8c243
	mov eax, dword ptr [rip + online_client_data_52002dc]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rsp + 352], 0
	vmovdqa xmmword ptr [rsp + 336], xmm0
	test rax, rax
	je .L8c136
	lea rdx, [rip + online_client_data_52002e0]
	xor ecx, ecx
.L8c120:
	cmp qword ptr [rdx], r13
	je .L8c15e
	inc rcx
	add rdx, 32
	cmp rax, rcx
	jne .L8c120
	cmp eax, 7
	ja .L8c17f
.L8c136:
	lea ecx, [rax + 1]
	mov dword ptr [rip + online_client_data_52002dc], ecx
	jmp .L8c181
.L8c141:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov ecx, 1
	call write_game_memory_83b50
	test eax, eax
	jne .L8c094
	jmp .L8c088
.L8c15e:
	vmovdqu xmm0, xmmword ptr [rdx + 8]
	mov rax, qword ptr [rdx + 24]
	mov r14, qword ptr [rdx]
	mov qword ptr [rsp + 352], rax
	mov eax, ecx
	vmovdqa xmmword ptr [rsp + 336], xmm0
	jmp .L8c184
.L8c17f:
	dec eax
.L8c181:
	mov r14, r13
.L8c184:
	mov edx, eax
	lea rdi, [rip + online_client_data_5200300]
	lea rsi, [rip + online_client_data_52002e0]
	shl rdx, 5
	call qword ptr [rip + memmove_ptr]
	cmp dword ptr [rip + is_voice_option_enabled_v1003], 0
	vmovdqa xmm0, xmmword ptr [rsp + 336]
	mov rax, qword ptr [rsp + 352]
	mov qword ptr [rip + online_client_data_52002e0], r14
	mov byte ptr [rsp + 48], 0
	mov qword ptr [rip + recent_player_records_v1003], rax
	mov rax, qword ptr [rsp + 32]
	sete byte ptr [rsp + 44]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	vmovdqu xmmword ptr [rip + online_client_data_52002e8], xmm0
	mov byte ptr [rip + recent_player_records_v1003], 1
	mov dword ptr [rip + has_menu_box_value_v1003], 1
	mov qword ptr [rip + recent_players_save_at_v1003], rax
	lea rax, [r12 + 601141]
	je .L8c2e0
	lea rsi, [rsp + 44]
	mov rdi, rax
	mov edx, 1
	mov ecx, 1
	call copy_game_memory_direct_944a0
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L8c305
.L8c22c:
	lea rsi, [rsp + 48]
	mov rdi, rbx
	mov edx, 1
	mov ecx, 1
	call copy_game_memory_direct_944a0
.L8c243:
	cmp dword ptr [rip + online_session_status_v1003], 2
	jne .L8d55d
.L8c250:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rax, [r12 + 601144]
	je .L8c27f
	lea rsi, [rsp + 64]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .L8d55d
	jmp .L8c29f
.L8c27f:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 64]
	mov rsi, rax
	mov ecx, 4
	call read_game_memory_81670
	test eax, eax
	jne .L8d55d
.L8c29f:
	mov eax, dword ptr [rsp + 64]
	cmp eax, dword ptr [rip + menu_box_last_value_v1003]
	je .L8d55d
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rax, [r12 + 601148]
	je .L8d4a3
	lea rsi, [rsp + 160]
	mov rdi, rax
	mov edx, 16
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L8d4be
.L8c2e0:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 44]
	mov rsi, rax
	mov ecx, 1
	call write_game_memory_83b50
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	jne .L8c22c
.L8c305:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 48]
	mov rsi, rbx
	mov ecx, 1
	call write_game_memory_83b50
	cmp dword ptr [rip + online_session_status_v1003], 2
	je .L8c250
	jmp .L8d55d
.L8c32f:
	cmp eax, 2
	jne .L8a91b
	cmp r12, qword ptr [rip + account_poll_at_v1003]
	jb .L8a91b
	lea rax, [r12 + 2000]
	mov edi, 33
	mov qword ptr [rip + account_poll_at_v1003], rax
	jmp .L8a89c
.L8c35e:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 44]
	mov rsi, rax
	mov ecx, 1
	call read_game_memory_81670
.L8c376:
	movzx eax, byte ptr [rsp + 76]
	movzx ecx, byte ptr [rsp + 44]
	cmp dword ptr [rip + notice_setting_value_v1003], eax
	jne .L8c3aa
	cmp cl, byte ptr [rip + notice_setting_byte_v1003]
	jne .L8c3aa
	mov edx, dword ptr [rsp + 48]
	mov esi, dword ptr [rsp + 72]
	cmp esi, dword ptr [rip + menu_request_header_v1003]
	jne .L8c3ae
	cmp dword ptr [rip + online_menu_selected_id_v1003], edx
	je .L8c3b9
	jmp .L8c3ae
.L8c3aa:
	mov edx, dword ptr [rsp + 48]
.L8c3ae:
	mov qword ptr [rip + player_list_block_v1003], 0
.L8c3b9:
	lea esi, [rdx - 2]
	mov edi, 8
	mov dword ptr [rip + notice_setting_value_v1003], eax
	mov byte ptr [rip + notice_setting_byte_v1003], cl
	cmp esi, 7
	cmovb edi, edx
	mov dword ptr [rip + online_menu_selected_id_v1003], edi
	test eax, eax
	je .L8c3f8
	mov eax, dword ptr [rip + online_client_int_50cc6d0]
	lea ecx, [rax + 1]
	mov dword ptr [rip + online_client_int_50cc6d0], ecx
	test eax, eax
	jne .L8c3f8
	mov rdi, r15
	call connect_online_if_needed_d2fc0
.L8c3f8:
	mov ecx, dword ptr [rsp + 72]
	mov eax, dword ptr [rip + menu_request_header_v1003]
	sub ecx, eax
	test ecx, ecx
	jle .L8d302
	vpbroadcastd ymm0, dword ptr [rip + int_aedf08]
	lea r13, [rip + aVi2getherS]
	lea r15, [rip + clock_sample_table_v1003]
	lea r14, [rip + jpt_8C4D3]
	vmovdqa ymmword ptr [rsp + 128], ymm0
	jmp .L8c47c
	mov eax, dword ptr [rip + voice_talk_mode_v1003]
	xor ecx, ecx
	inc eax
	and eax, 3
	mov dword ptr [rip + voice_talk_mode_v1003], eax
	cmp dword ptr [rip + voice_open_mic_choice_v1003], 0
	setne cl
	lea eax, [rax + 4*rcx]
	mov byte ptr [rip + voice_mode_bits_v1003], al
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L8c460:
	mov eax, dword ptr [rip + menu_request_header_v1003]
	mov ecx, dword ptr [rsp + 72]
	inc eax
	sub ecx, eax
	mov dword ptr [rip + menu_request_header_v1003], eax
	test ecx, ecx
	jle .L8d302
.L8c47c:
	cmp ecx, 8
	ja .L8c460
	and eax, 7
	cmp dword ptr [rip + data_4497830], 1
	mov edi, dword ptr [rip + online_keyboard_purpose_v1003]
	mov ecx, dword ptr [rip + online_session_status_v1003]
	movzx r12d, byte ptr [rsp + rax + 80]
	mov esi, edi
	setne dl
	or esi, ecx
	lea r9d, [r12 - 4]
	sete sil
	cmp dword ptr [rip + is_online_enabled_v1003], 0
	sete r8b
	cmp dword ptr [rip + is_online_key_missing_v1003], 0
	setne al
	cmp r9d, 21
	ja .L8ca28
	movsxd r9, dword ptr [r14 + 4*r9]
	add r9, r14
	jmp r9
	mov edi, 5
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	mov byte ptr [rip + online_status_text_v1003], 0
	vzeroupper
	call handle_vi2gether_command
	jmp .L8c460
	movzx eax, byte ptr [rip + realtime_player_table_v1003]
	movzx ecx, byte ptr [rip + online_client_byte_4f50f80]
	movzx esi, byte ptr [rip + online_client_byte_4f50fa8]
	movzx edi, byte ptr [rip + online_client_byte_4f50fd0]
	movzx r8d, byte ptr [rip + online_client_byte_4f50ff8]
	movzx r9d, byte ptr [rip + online_client_byte_4f51020]
	movzx r10d, byte ptr [rip + online_client_byte_4f51048]
	movzx r11d, byte ptr [rip + online_client_byte_4f51070]
	movzx edx, byte ptr [rip + realtime_session_state_v1003]
	vpxor xmm10, xmm10, xmm10
	vmovd xmm1, eax
	movzx eax, byte ptr [rip + online_client_byte_4f51098]
	vmovd xmm0, edx
	vpinsrb xmm1, xmm1, ecx, 1
	movzx ecx, byte ptr [rip + online_client_byte_4f510c0]
	vpbroadcastb xmm0, xmm0
	vpinsrb xmm1, xmm1, esi, 2
	vmovd xmm2, eax
	movzx eax, byte ptr [rip + online_client_byte_4f511d8]
	movzx esi, byte ptr [rip + online_client_byte_4f510e8]
	vpinsrb xmm1, xmm1, edi, 3
	movzx edi, byte ptr [rip + online_client_byte_4f51110]
	vpinsrb xmm1, xmm1, r8d, 4
	movzx r8d, byte ptr [rip + online_client_byte_4f51138]
	vpinsrb xmm1, xmm1, r9d, 5
	vpinsrb xmm2, xmm2, ecx, 1
	movzx r9d, byte ptr [rip + online_client_byte_4f51160]
	movzx ecx, byte ptr [rip + online_client_byte_4f51200]
	vpinsrb xmm1, xmm1, r10d, 6
	vpinsrb xmm2, xmm2, esi, 2
	vmovd xmm3, eax
	movzx r10d, byte ptr [rip + online_client_byte_4f51188]
	movzx esi, byte ptr [rip + online_client_byte_4f51228]
	movzx eax, byte ptr [rip + online_client_byte_4f51318]
	vpinsrb xmm2, xmm2, edi, 3
	vpinsrb xmm1, xmm1, r11d, 7
	movzx r11d, byte ptr [rip + online_client_byte_4f511b0]
	movzx edi, byte ptr [rip + online_client_byte_4f51250]
	vpinsrb xmm2, xmm2, r8d, 4
	movzx r8d, byte ptr [rip + online_client_byte_4f51278]
	vpinsrb xmm2, xmm2, r9d, 5
	vpinsrb xmm3, xmm3, ecx, 1
	movzx r9d, byte ptr [rip + online_client_byte_4f512a0]
	movzx ecx, byte ptr [rip + online_client_byte_4f51340]
	vpinsrb xmm2, xmm2, r10d, 6
	vpinsrb xmm3, xmm3, esi, 2
	movzx r10d, byte ptr [rip + online_client_byte_4f512c8]
	movzx esi, byte ptr [rip + online_client_byte_4f51368]
	vpinsrb xmm3, xmm3, edi, 3
	vpinsrb xmm2, xmm2, r11d, 7
	movzx r11d, byte ptr [rip + online_client_byte_4f512f0]
	movzx edi, byte ptr [rip + online_client_byte_4f51390]
	vpinsrb xmm3, xmm3, r8d, 4
	movzx r8d, byte ptr [rip + online_client_byte_4f513b8]
	vpcmpeqb xmm7, xmm10, xmm2
	vpinsrb xmm3, xmm3, r9d, 5
	movzx r9d, byte ptr [rip + online_client_byte_4f513e0]
	vpinsrb xmm3, xmm3, r10d, 6
	movzx r10d, byte ptr [rip + online_client_byte_4f51408]
	vpinsrb xmm5, xmm3, r11d, 7
	vmovd xmm3, eax
	movzx r11d, byte ptr [rip + online_client_byte_4f51430]
	movzx eax, byte ptr [rip + online_client_byte_4f51458]
	vpcmpeqb xmm8, xmm10, xmm5
	vpinsrb xmm3, xmm3, ecx, 1
	movzx ecx, byte ptr [rip + online_client_byte_4f51480]
	vpinsrb xmm3, xmm3, esi, 2
	movzx esi, byte ptr [rip + online_client_byte_4f514a8]
	vpinsrb xmm3, xmm3, edi, 3
	movzx edi, byte ptr [rip + online_client_byte_4f514d0]
	vpinsrb xmm3, xmm3, r8d, 4
	movzx r8d, byte ptr [rip + online_client_byte_4f514f8]
	vpinsrb xmm3, xmm3, r9d, 5
	movzx r9d, byte ptr [rip + online_client_byte_4f51520]
	vpinsrb xmm3, xmm3, r10d, 6
	movzx r10d, byte ptr [rip + online_client_byte_4f51548]
	vpinsrb xmm6, xmm3, r11d, 7
	vpcmpeqb xmm3, xmm10, xmm1
	vpcmpeqb xmm1, xmm1, xmm0
	movzx r11d, byte ptr [rip + online_client_byte_4f51570]
	vpor xmm4, xmm3, xmm1
	vpcmpeqb xmm1, xmm2, xmm0
	vpcmpeqb xmm9, xmm10, xmm6
	vpor xmm3, xmm7, xmm1
	vpcmpeqb xmm1, xmm5, xmm0
	vmovd xmm5, eax
	movzx eax, byte ptr [rip + online_client_byte_4f51598]
	vpor xmm2, xmm8, xmm1
	vpcmpeqb xmm1, xmm6, xmm0
	vpor xmm1, xmm9, xmm1
	vmovdqa ymm9, ymmword ptr [rsp + 128]
	vpinsrb xmm5, xmm5, ecx, 1
	movzx ecx, byte ptr [rip + online_client_byte_4f515c0]
	vpinsrb xmm5, xmm5, esi, 2
	vmovd xmm6, eax
	movzx eax, byte ptr [rip + online_client_byte_4f516d8]
	movzx esi, byte ptr [rip + online_client_byte_4f515e8]
	vpinsrb xmm5, xmm5, edi, 3
	movzx edi, byte ptr [rip + online_client_byte_4f51610]
	vpinsrb xmm5, xmm5, r8d, 4
	movzx r8d, byte ptr [rip + online_client_byte_4f51638]
	vpinsrb xmm5, xmm5, r9d, 5
	vpinsrb xmm6, xmm6, ecx, 1
	movzx r9d, byte ptr [rip + online_client_byte_4f51660]
	movzx ecx, byte ptr [rip + online_client_byte_4f51700]
	vpinsrb xmm5, xmm5, r10d, 6
	vpinsrb xmm6, xmm6, esi, 2
	vmovd xmm7, eax
	movzx r10d, byte ptr [rip + online_client_byte_4f51688]
	movzx esi, byte ptr [rip + online_client_byte_4f51728]
	movzx eax, byte ptr [rip + online_client_byte_4f51840]
	vpinsrb xmm6, xmm6, edi, 3
	vpinsrb xmm5, xmm5, r11d, 7
	movzx r11d, byte ptr [rip + online_client_byte_4f516b0]
	movzx edi, byte ptr [rip + online_client_byte_4f51750]
	vpinsrb xmm6, xmm6, r8d, 4
	movzx r8d, byte ptr [rip + online_client_byte_4f51778]
	vpcmpeqb xmm8, xmm10, xmm5
	vpcmpeqb xmm5, xmm5, xmm0
	vpinsrb xmm6, xmm6, r9d, 5
	vpinsrb xmm7, xmm7, ecx, 1
	movzx r9d, byte ptr [rip + online_client_byte_4f517a0]
	movzx ecx, byte ptr [rip + online_client_byte_4f51818]
	vpor xmm5, xmm8, xmm5
	vpinsrb xmm6, xmm6, r10d, 6
	vpinsrb xmm7, xmm7, esi, 2
	movzx r10d, byte ptr [rip + online_client_byte_4f517c8]
	movzx esi, byte ptr [rip + online_client_byte_4f51868]
	vpinsrb xmm7, xmm7, edi, 3
	vpinsrb xmm6, xmm6, r11d, 7
	movzx r11d, byte ptr [rip + online_client_byte_4f517f0]
	movzx edi, byte ptr [rip + online_client_byte_4f51890]
	vpinsrb xmm7, xmm7, r8d, 4
	vpcmpeqb xmm8, xmm10, xmm6
	vpcmpeqb xmm6, xmm6, xmm0
	movzx r8d, byte ptr [rip + online_client_byte_4f518b8]
	vpinsrb xmm7, xmm7, r9d, 5
	vpor xmm6, xmm8, xmm6
	movzx r9d, byte ptr [rip + online_client_byte_4f518e0]
	vpinsrb xmm7, xmm7, r10d, 6
	movzx r10d, byte ptr [rip + online_client_byte_4f51908]
	vpinsrb xmm7, xmm7, r11d, 7
	movzx r11d, byte ptr [rip + online_client_byte_4f51930]
	vpcmpeqb xmm8, xmm10, xmm7
	vpcmpeqb xmm7, xmm7, xmm0
	vpor xmm7, xmm8, xmm7
	vmovd xmm8, ecx
	vpinsrb xmm8, xmm8, eax, 1
	vpinsrb xmm8, xmm8, esi, 2
	vpinsrb xmm8, xmm8, edi, 3
	vpinsrb xmm8, xmm8, r8d, 4
	vpinsrb xmm8, xmm8, r9d, 5
	vpinsrb xmm8, xmm8, r10d, 6
	vpinsrb xmm8, xmm8, r11d, 7
	vpcmpeqb xmm0, xmm8, xmm0
	vpcmpeqb xmm8, xmm8, xmm10
	vpor xmm0, xmm8, xmm0
	vpcmpeqd xmm8, xmm8, xmm8
	vpxor xmm4, xmm8, xmm4
	vpxor xmm5, xmm8, xmm5
	vpxor xmm3, xmm8, xmm3
	vpxor xmm2, xmm8, xmm2
	vpxor xmm1, xmm8, xmm1
	vpxor xmm0, xmm8, xmm0
	vpmovzxbd ymm4, xmm4
	vpmovzxbd ymm5, xmm5
	vpmovzxbd ymm3, xmm3
	vpmovzxbd ymm2, xmm2
	vpmovzxbd ymm1, xmm1
	vpmovzxbd ymm0, xmm0
	vpand ymm4, ymm9, ymm4
	vpand ymm5, ymm9, ymm5
	vpand ymm3, ymm9, ymm3
	vpand ymm2, ymm9, ymm2
	vpand ymm1, ymm9, ymm1
	vpand ymm0, ymm9, ymm0
	vpaddd ymm4, ymm4, ymm5
	vpxor xmm5, xmm8, xmm6
	vpaddd ymm0, ymm1, ymm0
	vpmovzxbd ymm5, xmm5
	vpand ymm5, ymm9, ymm5
	vpaddd ymm3, ymm3, ymm5
	vpaddd ymm3, ymm3, ymm4
	vpxor xmm4, xmm8, xmm7
	vpmovzxbd ymm4, xmm4
	vpand ymm4, ymm9, ymm4
	vpaddd ymm2, ymm2, ymm4
	vpaddd ymm2, ymm2, ymm3
	vpaddd ymm0, ymm0, ymm2
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd ecx, xmm0
	vmovsd xmm0, qword ptr [rip + realtime_traffic_totals_v1003]
	.byte 0xc5,0xf8,0x14,0x05,0xd3,0x99,0xa2,0x00
	vsubpd xmm1, xmm0, xmmword ptr [rip + block_ab58e0]
	vmovsd xmm0, qword ptr [rip + long_aee438]
	inc ecx
	cmp dword ptr [rip + is_realtime_room_active_v1003], 0
	je .L8c9a9
	vshufpd xmm0, xmm1, xmm1, 1
	vaddsd xmm0, xmm0, xmm1
	vdivsd xmm0, xmm0, qword ptr [rip + long_aeeea8]
.L8c9a9:
	vmovq xmm1, qword ptr [rip + own_position_xy_v1003]
	vmovq xmm2, qword ptr [rip + online_client_data_4f7a7f0]
	vmovsd xmm3, qword ptr [rip + own_position_z_v1003]
	mov rax, qword ptr [rip + realtime_stats_v1003]
	mov esi, dword ptr [rip + data_4ef6254]
	mov r8, qword ptr [rip + realtime_event_totals_v1003]
	mov r9, qword ptr [rip + data_4f7ad58]
	lea rdi, [rip + aVi2getherSnaps]
	mov qword ptr [rsp], rax
	mov al, 4
	vzeroupper
	call log_printf_7eef0
	vmovdqu xmm0, xmmword ptr [rip + online_client_block_a7fa32]
	movabs rax, 29114433027597668
	mov byte ptr [rip + online_status_revision_v1003], 0
	mov rdi, r13
	lea rsi, [rip + online_client_block_a7fa32]
	mov qword ptr [rip + online_client_data_367a456], rax
	vmovdqu xmmword ptr [rip + online_status_text_v1003], xmm0
	jmp .L8cf6f
.L8ca28:
	cmp r12d, 24
	je .L8cbcc
	mov r9d, r12d
	and r9d, -2
	cmp r9d, 22
	je .L8cbcc
	cmp r12b, 64
	jb .L8cbfb
	mov eax, r12d
	and eax, 63
	lea rax, [rax + 4*rax]
	movzx eax, byte ptr [r15 + 8*rax + 371976]
	test al, al
	je .L8ccd9
	cmp al, byte ptr [rip + realtime_session_state_v1003]
	je .L8ccd9
	movzx ecx, byte ptr [rip + online_page_notice_kind_v1003]
	test rcx, rcx
	je .L8caa3
	imul rdx, rcx, 168
	xor ecx, ecx
.L8ca89:
	cmp byte ptr [rcx + r15 + 604856], al
	je .L8cf7b
	add rcx, 168
	cmp rdx, rcx
	jne .L8ca89
.L8caa3:
	mov ecx, r12d
	and ecx, -64
	cmp ecx, 128
	je .L8cadd
	movzx ecx, byte ptr [rip + realtime_marker_count_v1003]
	test rcx, rcx
	je .L8cadd
	shl ecx, 3
	xor edx, edx
	lea rcx, [rcx + 2*rcx]
.L8cac6:
	cmp byte ptr [rdx + r15 + 539416], al
	je .L8cfe2
	add rdx, 24
	cmp rcx, rdx
	jne .L8cac6
.L8cadd:
	lea rdi, [rip + aTheirBodyIsSti]
	vzeroupper
	call set_online_status_text_c0b50
	jmp .L8c460
	mov rdi, qword ptr [rsp + 32]
	mov byte ptr [rip + online_status_text_v1003], 0
	vzeroupper
	call connect_online_if_needed_d2fc0
	jmp .L8c460
	mov eax, dword ptr [rip + voice_open_mic_choice_v1003]
	xor ecx, ecx
	xor eax, 1
	setne cl
	mov dword ptr [rip + voice_open_mic_choice_v1003], eax
	shl ecx, 2
	or ecx, dword ptr [rip + voice_talk_mode_v1003]
	mov byte ptr [rip + voice_mode_bits_v1003], cl
	jmp .L8c460
	xor byte ptr [rip + is_voice_chat_enabled_v1003], 1
	lea rdi, [rip + aDataLeonidaCon_13]
	lea rsi, [rip + aWb]
	vzeroupper
	call qword ptr [rip + fopen_ptr]
	movzx ecx, byte ptr [rip + data_35f964c]
	mov byte ptr [rsp + 336], cl
	movzx ecx, byte ptr [rip + is_voice_chat_enabled_v1003]
	test cl, cl
	sete dl
	cmp dword ptr [rip + is_voice_option_enabled_v1003], 0
	sete sil
	add sil, sil
	or sil, dl
	mov byte ptr [rsp + 337], sil
	test rax, rax
	je .L8cbb6
	mov esi, 1
	mov edx, 2
	lea rdi, [rsp + 336]
	mov rcx, rax
	mov rbx, rax
	call qword ptr [rip + fwrite_ptr]
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
	movzx ecx, byte ptr [rip + is_voice_chat_enabled_v1003]
.L8cbb6:
	movzx esi, cl
	lea rdi, [rip + aVi2getherShare]
	xor eax, eax
	call log_printf_7eef0
	jmp .L8c460
.L8cbcc:
	movzx eax, byte ptr [rip + realtime_session_state_v1003]
	test al, al
	je .L8cc3c
	xor ecx, ecx
	lea rdx, [rip + aOn_0]
.L8cbe0:
	cmp byte ptr [rcx + r15 + 371976], al
	je .L8cc47
	add rcx, 40
	cmp rcx, 2560
	jne .L8cbe0
	xor eax, eax
	jmp .L8cc4f
.L8cbfb:
	lea r9d, [r12 - 16]
	cmp r9d, 10
	ja .L8ceee
	lea r10, [rip + jpt_8CC18]
	movsxd r9, dword ptr [r10 + 4*r9]
	add r9, r10
	jmp r9
	cmp dword ptr [rip + data_35f964c], 2
	jne .L8cfb6
	lea rdi, [rip + aPlayerListIsOf]
	vzeroupper
	call show_online_notice_ce190
	jmp .L8c460
.L8cc3c:
	xor eax, eax
	lea rdx, [rip + aOn_0]
	jmp .L8cc4f
.L8cc47:
	lea rax, [rcx + r15 + 371976]
.L8cc4f:
	cmp r12d, 23
	je .L8cc9c
	cmp r12d, 22
	jne .L8ccba
	mov rcx, rdx
	test rax, rax
	je .L8cc7b
	cmp byte ptr [rax + 3], 0
	mov rcx, rdx
	je .L8cc7b
	test byte ptr [rax + 1], 2
	lea rcx, [rip + aOff_0]
	cmove rcx, rdx
.L8cc7b:
	mov esi, 32
	lea rdi, [rsp + 160]
	lea rdx, [rip + aPassiveS]
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	jmp .L8cd11
.L8cc9c:
	test rax, rax
	je .L8cced
	movzx eax, byte ptr [rax + 2]
	inc eax
	imul ecx, eax, 13108
	shr ecx, 16
	lea ecx, [rcx + 4*rcx]
	sub eax, ecx
	movzx ecx, ax
	jmp .L8ccf2
.L8ccba:
	movabs rax, 7022364302140403759
	mov dword ptr [rsp + 168], 7566708
	mov qword ptr [rsp + 160], rax
	jmp .L8cd11
.L8ccd9:
	lea rdi, [rip + aTheyLeft]
	vzeroupper
	call set_online_status_text_c0b50
	jmp .L8c460
.L8cced:
	mov ecx, 1
.L8ccf2:
	mov esi, 32
	lea rdi, [rsp + 160]
	lea rdx, [rip + aTeamD]
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
.L8cd11:
	cmp dword ptr [rip + online_session_status_v1003], 2
	jne .L8cd45
	mov eax, dword ptr [rip + pending_social_request_v1003]
	or eax, dword ptr [rip + online_client_data_4ef5508]
	je .L8cdac
	vmovdqu xmm0, xmmword ptr [rip + online_client_block_aa53aa]
	lea rsi, [rip + online_client_block_aa53aa]
	vmovdqu xmmword ptr [rip + online_status_text_v1003], xmm0
	jmp .L8cd6d
.L8cd45:
	vmovdqu xmm0, xmmword ptr [rip + aJoinASessionFi]
	lea rsi, [rip + aJoinASessionFi]
	movabs rax, 32778032530202734
	vmovdqu xmmword ptr [rip + online_status_text_v1003], xmm0
	mov qword ptr [rip + online_client_data_367a455], rax
.L8cd6d:
	mov rdi, r13
	xor eax, eax
	mov byte ptr [rip + online_status_revision_v1003], 0
	vzeroupper
	call log_printf_7eef0
	movzx eax, byte ptr [rip + online_menu_revision_v1003]
	mov ecx, 1
	inc al
	movzx eax, al
	cmove eax, ecx
	mov byte ptr [rip + online_menu_revision_v1003], al
	mov byte ptr [rip + online_status_revision_v1003], al
	mov eax, dword ptr [rip + online_client_data_4ef550c]
	jmp .L8cf23
.L8cdac:
	lea rbx, [rsp + 160]
	mov rdi, rbx
	vzeroupper
	call qword ptr [rip + strlen_ptr]
	lea rdi, [rsp + 336]
	mov rsi, rbx
	mov edx, eax
	call sanitize_chat_name_cdd90
	test eax, eax
	je .L8cf0b
	call read_online_menu_color_d2ee0
	vmovups ymm1, ymmword ptr [rsp + 368]
	mov ecx, eax
	mov qword ptr [rip + server_member_list_v1003], 0
	vmovdqu ymm0, ymmword ptr [rsp + 336]
	vmovdqu ymm2, ymmword ptr [rsp + 400]
	vmovups ymm3, ymmword ptr [rsp + 432]
	shr ecx, 16
	mov byte ptr [rip + online_client_data_4ef545c], cl
	mov byte ptr [rip + online_client_data_4ef545d], ah
	mov byte ptr [rip + online_client_data_4ef545e], al
	mov eax, 1
	vmovups ymmword ptr [rip + online_client_block_4ef5480], ymm1
	vmovdqu ymm1, ymmword ptr [rsp + 464]
	vmovdqu ymmword ptr [rip + menu_request_copy_v1003], ymm0
	vmovdqu ymmword ptr [rip + online_client_block_4ef54a0], ymm2
	vmovups ymmword ptr [rip + online_client_block_4ef54c0], ymm3
	vmovdqu ymmword ptr [rip + online_client_block_4ef54e0], ymm1
	mov dword ptr [rip + online_client_data_4ef5508], 1
	jmp .L8cf1d
	cmp dword ptr [rip + data_35f964c], 1
	jg .L8c460
	mov rdi, qword ptr [rsp + 32]
	mov esi, 1
	vzeroupper
	call update_voice_talk_state
	jmp .L8c460
	mov eax, dword ptr [rip + data_35f964c]
	mov ecx, eax
	inc ecx
	movsxd rcx, ecx
	imul rcx, rcx, 1431655766
	mov rdx, rcx
	shr rcx, 32
	shr rdx, 63
	add ecx, edx
	lea ecx, [rcx + 2*rcx]
	neg ecx
	lea eax, [rax + rcx + 1]
	mov dword ptr [rip + data_35f964c], eax
	mov dword ptr [rip + online_client_data_35f9650], 0
	jmp .L8cedc
	xor eax, eax
	cmp dword ptr [rip + is_voice_option_enabled_v1003], 0
	sete al
	mov dword ptr [rip + is_voice_option_enabled_v1003], eax
.L8cedc:
	mov edi, 1
	vzeroupper
	call load_or_save_voice_config
	jmp .L8c460
.L8ceee:
	or r8b, al
	je .L8cfca
	lea rdi, [rip + aVi2getherIsOff]
	vzeroupper
	call set_online_status_text_c0b50
	jmp .L8c460
.L8cf0b:
	lea rdi, [rip + aEmptyMessageNo]
	call show_online_notice_ce190
	mov eax, dword ptr [rip + online_client_data_4ef5508]
.L8cf1d:
	mov dword ptr [rip + online_client_data_4ef550c], eax
.L8cf23:
	test eax, eax
	je .L8c460
	cmp r12d, 24
	lea rbx, [rip + aSentToTheServe]
	lea rax, [rip + aAskedTheServer]
	mov esi, 96
	lea rdi, [rip + online_status_text_v1003]
	lea rdx, [rip + aS]
	cmove rbx, rax
	xor eax, eax
	mov rcx, rbx
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r13
	mov rsi, rbx
	mov byte ptr [rip + online_status_revision_v1003], 0
.L8cf6f:
	xor eax, eax
	call log_printf_7eef0
	jmp .L8c460
.L8cf7b:
	mov edx, r12d
	lea rbx, [rip + aWaypointSet]
	and edx, -64
	cmp edx, 128
	jne .L8cfe9
	cmp byte ptr [rcx + r15 + 604871], 0
	lea rbx, [rip + aIntoTheirCar]
	jne .L8cfe9
	lea rdi, [rip + aNotInACar]
	vzeroupper
	call set_online_status_text_c0b50
	jmp .L8c460
.L8cfb6:
	mov rdi, qword ptr [rsp + 32]
	xor esi, esi
	vzeroupper
	call update_voice_talk_state
	jmp .L8c460
.L8cfca:
	test edi, edi
	je .L8d027
	lea rdi, [rip + online_client_block_aa53aa]
	vzeroupper
	call set_online_status_text_c0b50
	jmp .L8c460
.L8cfe2:
	lea rbx, [rip + aWaypointSet]
.L8cfe9:
	cmp r12b, -64
	mov edx, 1
	movzx esi, al
	lea rax, [rip + aTeleporting]
	setb cl
	xor cl, 3
	test r12b, r12b
	movzx ecx, cl
	cmovns rbx, rax
	cmovns ecx, edx
	movzx edi, cl
	vzeroupper
	call queue_vi2gether_event
	mov rdi, rbx
	call set_online_error_text_d2dc0
	jmp .L8c460
.L8d027:
	lea eax, [r12 - 1]
	mov byte ptr [rip + online_status_text_v1003], 0
	cmp eax, 14
	ja .L8c460
	lea rdi, [rip + jpt_8D04A]
	movsxd rax, dword ptr [rdi + 4*rax]
	add rax, rdi
	jmp rax
	and sil, dl
	je .L8d0b4
	cmp dword ptr [rip + login_state_v1003], 4
	jne .L8d1d3
	mov ecx, dword ptr [rip + online_menu_toggle_a_v1003]
	cmp r12d, 2
	setne al
	test ecx, ecx
	setne dl
	or dl, al
	je .L8d0d5
	mov esi, dword ptr [rip + online_menu_notice_state_v1003]
	mov edx, r12d
	xor edx, 3
	mov eax, edx
	or eax, esi
	je .L8d0e6
	mov eax, dword ptr [rip + online_menu_toggle_b_v1003]
	or edx, eax
	je .L8d0f7
	cmp r12, 2
	je .L8d231
	cmp r12d, 1
	jne .L8d27a
	mov edi, 7
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	jmp .L8d288
.L8d0b4:
	test ecx, ecx
	lea rdi, [rip + aLeaveTheSessio]
	lea rax, [rip + online_client_block_aa53aa]
	cmove rdi, rax
	vzeroupper
	call set_online_status_text_c0b50
	jmp .L8c460
.L8d0d5:
	mov edi, 3
	lea rsi, [rip + aSessionPasswor]
	jmp .L8d1c1
.L8d0e6:
	mov edi, 2
	lea rsi, [rip + aSessionId]
	jmp .L8d1c1
.L8d0f7:
	mov edi, 4
	lea rsi, [rip + aPassword]
	jmp .L8d1c1
	mov eax, dword ptr [rip + login_state_v1003]
	dec eax
	cmp eax, 3
	jb .L8c460
	mov edi, 1
	mov dword ptr [rip + account_request_state_v1003], 1
	mov dword ptr [rip + is_login_file_checked_v1003], 0
	vzeroupper
	call build_login_qr_code_cd780
	cmp byte ptr [rip + data_4497836], 19
	jne .L8c460
	mov byte ptr [rip + data_4497836], 0
	mov byte ptr [rip + data_4497856], 0
	jmp .L8c460
	test ecx, ecx
	je .L8d1fb
	lea rdi, [rip + aLeaveTheSessio]
	vzeroupper
	call set_online_status_text_c0b50
	jmp .L8c460
	cmp ecx, 2
	jne .L8d1e7
	mov eax, dword ptr [rip + pending_social_request_v1003]
	or eax, dword ptr [rip + online_client_data_4ef5508]
	jne .L8d1a1
	mov rax, qword ptr [rsp + 32]
	sub rax, qword ptr [rip + social_request_started_at_v1003]
	cmp rax, 1999
	ja .L8d223
.L8d1a1:
	lea rdi, [rip + aWaitAMomentBet]
	vzeroupper
	call show_online_notice_ce190
	jmp .L8c460
	mov edi, 1
	lea rsi, [rip + aSessionName]
.L8d1c1:
	mov rdx, qword ptr [rsp + 32]
	vzeroupper
	call open_online_keyboard_c0bc0
	jmp .L8c460
.L8d1d3:
	lea rdi, [rip + aLogInWithDisco]
	vzeroupper
	call set_online_status_text_c0b50
	jmp .L8c460
.L8d1e7:
	lea rdi, [rip + aJoinASessionFi]
	vzeroupper
	call show_online_notice_ce190
	jmp .L8c460
.L8d1fb:
	xor edi, edi
	vzeroupper
	call reset_discord_login_c0a10
	cmp dword ptr [rip + is_online_connected_v1003], 0
	je .L8c460
	lea rdi, [rip + aLoggedOut]
	call shutdown_online_client_ce3d0
	jmp .L8c460
.L8d223:
	mov edi, 5
	lea rsi, [rip + aMessage]
	jmp .L8d1c1
.L8d231:
	mov rax, qword ptr [rip + online_client_long_367a40c]
	mov edi, 3
	lea rdx, [rip + online_client_data_367a414]
	mov qword ptr [rip + online_client_long_367a4bc], rax
	xor eax, eax
	vmovdqu xmm0, xmmword ptr [rip + sanitized_player_name_v1003]
	vmovdqu xmmword ptr [rip + confirmed_player_name_v1003], xmm0
	cmp dword ptr [rip + voice_open_mic_choice_v1003], 0
	setne al
	xor esi, esi
	shl eax, 2
	or eax, dword ptr [rip + voice_talk_mode_v1003]
	mov byte ptr [rip + voice_mode_bits_v1003], al
	jmp .L8d288
.L8d27a:
	mov edi, 4
	lea rdx, [rip + online_client_data_367a424]
	mov ecx, eax
.L8d288:
	vzeroupper
	call handle_vi2gether_command
	xor eax, eax
	cmp r12d, 3
	lea rdx, [rip + online_keyboard_purpose_v1003]
	sete al
	mov ecx, eax
	shl ecx, 4
	mov byte ptr [rcx + rdx + 44], 0
	mov byte ptr [rcx + rdx + 45], 0
	mov byte ptr [rcx + rdx + 46], 0
	mov byte ptr [rcx + rdx + 47], 0
	mov byte ptr [rcx + rdx + 48], 0
	mov byte ptr [rcx + rdx + 49], 0
	mov byte ptr [rcx + rdx + 50], 0
	mov byte ptr [rcx + rdx + 51], 0
	mov byte ptr [rcx + rdx + 52], 0
	mov byte ptr [rcx + rdx + 53], 0
	mov byte ptr [rcx + rdx + 54], 0
	mov byte ptr [rcx + rdx + 55], 0
	mov byte ptr [rcx + rdx + 56], 0
	mov byte ptr [rcx + rdx + 57], 0
	mov byte ptr [rcx + rdx + 58], 0
	mov byte ptr [rcx + rdx + 59], 0
	mov dword ptr [rdx + 4*rax + 76], 0
	jmp .L8c460
.L8d302:
	mov rax, qword ptr [rsp + 32]
	cmp rax, qword ptr [rip + player_list_block_v1003]
	jb .L8a3f4
	mov rcx, qword ptr [rsp + 32]
	cmp byte ptr [rsp + 76], 0
	lea rax, [rcx + 100]
	lea rcx, [rcx + 500]
	cmove rax, rcx
	mov qword ptr [rip + player_list_block_v1003], rax
	vzeroupper
	call build_online_menu_page_d30f0
	lea r15, [rip + online_client_data_50cc724]
	lea rbx, [rip + online_client_data_51edccc]
	xor edx, edx
	mov qword ptr [rsp + 88], 0
	jmp .L8d384
.L8d357:
	mov rdx, qword ptr [rsp + 128]
	mov r15, qword ptr [rsp + 56]
	mov rbx, qword ptr [rsp + 96]
	inc rdx
	add r15, 5376
	add rbx, 5376
	cmp rdx, 14
	je .L8db59
.L8d384:
	lea rax, [rip + player_list_rows_v1003]
	mov qword ptr [rsp + 56], r15
	mov qword ptr [rsp + 96], rbx
	mov qword ptr [rsp + 128], rdx
	movzx r14d, byte ptr [rdx + rax]
	test r14b, r14b
	je .L8d357
	imul rax, rdx, 56
	cmp rdx, 9
	lea ecx, [rax - 504]
	cmovb rcx, rax
	lea r13, [rcx + 2*rcx]
	shl r13, 5
	lea rax, [r13 + 64]
	add r13, 574236
	cmp rdx, 9
	cmovb r13, rax
	xor r12d, r12d
	.byte 0xe9,0x78,0x00,0x00,0x00
	.byte 0x0f,0x1f,0x40,0x00
.L8d3e0:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rdx, rbx
	mov ecx, 96
	call write_game_memory_83b50
	test eax, eax
	jne .L8a3f4
.L8d3fb:
	vmovdqu ymm0, ymmword ptr [rbx]
	vmovdqu ymm1, ymmword ptr [rbx + 32]
	vmovdqu ymm2, ymmword ptr [rbx + 64]
	mov rcx, qword ptr [rsp + 128]
	lea rax, [rip + player_list_rows_v1003]
	movzx r14d, byte ptr [rcx + rax]
	mov eax, 1
	mov qword ptr [rsp + 88], rax
	vmovdqu ymmword ptr [r15 + 64], ymm2
	vmovdqu ymmword ptr [r15 + 32], ymm1
	vmovdqu ymmword ptr [r15], ymm0
.L8d438:
	inc r12
	movzx eax, r14b
	add r13, 96
	add r15, 96
	add rbx, 96
	cmp r12, rax
	jae .L8d357
	mov edx, 96
	mov rdi, rbx
	mov rsi, r15
	vzeroupper
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L8d438
	mov rsi, qword ptr [rsp + 16]
	add rsi, r13
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L8d3e0
	mov rdi, rsi
	mov rsi, rbx
	mov edx, 96
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	je .L8d3fb
	jmp .L8a3f4
.L8d4a3:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 160]
	mov rsi, rax
	mov ecx, 16
	call read_game_memory_81670
.L8d4be:
	test eax, eax
	jne .L8d55d
	vmovss xmm0, dword ptr [rsp + 160]
	vbroadcastss xmm2, dword ptr [rip + int_aee1b8]
	vmovss xmm3, dword ptr [rip + online_client_int_aee294]
	vandps xmm1, xmm0, xmm2
	vucomiss xmm3, xmm1
	jbe .L8d55d
	vmovss xmm1, dword ptr [rsp + 164]
	vandps xmm4, xmm1, xmm2
	vucomiss xmm3, xmm4
	jbe .L8d55d
	vmovss xmm3, dword ptr [rsp + 168]
	vucomiss xmm3, dword ptr [rip + online_client_int_aedf5c]
	jbe .L8d55d
	vmovss xmm4, dword ptr [rip + int_aedbe8]
	vucomiss xmm4, xmm3
	jbe .L8d55d
	vmovss xmm3, dword ptr [rsp + 172]
	vmovss xmm4, dword ptr [rip + int_aee014]
	vandps xmm2, xmm3, xmm2
	vucomiss xmm4, xmm2
	jbe .L8d55d
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm0, xmm2
	jne .L8dcc3
	jp .L8dcc3
	vucomiss xmm1, xmm2
	jne .L8dcc3
	jp .L8dcc3
.L8d55d:
	cmp dword ptr [rip + has_menu_box_value_v1003], 0
	je .L8d645
.L8d56a:
	mov rax, qword ptr [rsp + 32]
	cmp rax, qword ptr [rip + recent_players_save_at_v1003]
	jae .L8d585
	cmp dword ptr [rip + online_session_status_v1003], 2
	je .L8d645
.L8d585:
	lea rdx, [rip + aSNew]
	lea rcx, [rip + new]
	lea rdi, [rsp + 336]
	mov esi, 300
	xor eax, eax
	mov dword ptr [rip + has_menu_box_value_v1003], 0
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	cmp eax, 299
	jg .L8d637
	lea rsi, [rip + aWb]
	lea rdi, [rsp + 336]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L8d637
	lea rdi, [rip + recent_players_header_v1003]
	mov esi, 1
	mov edx, 264
	mov rcx, rax
	mov rbx, rax
	call qword ptr [rip + fwrite_ptr]
	cmp rax, 264
	mov rdi, rbx
	setne r14b
	call qword ptr [rip + fclose_ptr]
	test eax, eax
	setne al
	or al, r14b
	jne .L8d629
	lea rsi, [rip + new]
	lea rdi, [rsp + 336]
	call qword ptr [rip + rename_ptr]
	test eax, eax
	je .L8d645
.L8d629:
	lea rdi, [rsp + 336]
	call qword ptr [rip + remove_ptr]
.L8d637:
	lea rdi, [rip + aVi2getherTheAc]
	xor eax, eax
	call log_printf_7eef0
.L8d645:
	mov rcx, qword ptr [rip + notice_hide_at_v1003]
	mov r15, qword ptr [rsp + 32]
	mov eax, dword ptr [rip + notice_queue_write_count_v1003]
	movabs r12, 627065225288
	mov dword ptr [rsp + 44], 1
	mov byte ptr [rsp + 31], 0
	mov qword ptr [rsp + 64], 0
	dec rcx
	cmp rcx, r15
	setb bl
	cmp eax, dword ptr [rip + notice_queue_read_count_v1003]
	setne al
	sete r14b
	or al, bl
	cmp al, 1
	jne .L8de74
	cmp dword ptr [rip + online_keyboard_purpose_v1003], 0
	jne .L8de74
	cmp dword ptr [rip + online_keyboard_target_v1003], 0
	jne .L8de74
	cmp r15, qword ptr [rip + next_notice_at_v1003]
	jb .L8de74
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov r13, qword ptr [rip + voice_talk_record_v1003]
	je .L8d6f0
	lea rsi, [rsp + 44]
	mov rdi, r12
	mov edx, 4
	xor ecx, ecx
	vzeroupper
	call copy_game_memory_direct_944a0
	or eax, dword ptr [rsp + 44]
	je .L8d715
	jmp .L8de74
.L8d6f0:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 44]
	mov rsi, r12
	mov ecx, 4
	vzeroupper
	call read_game_memory_81670
	or eax, dword ptr [rsp + 44]
	jne .L8de74
.L8d715:
	mov eax, 187707072
	add rax, qword ptr [rip + game_image_base_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L8d748
	lea rsi, [rsp + 31]
	mov rdi, rax
	mov edx, 1
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .L8de74
	jmp .L8d768
.L8d748:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 31]
	mov rsi, rax
	mov ecx, 1
	call read_game_memory_81670
	test eax, eax
	jne .L8de74
.L8d768:
	mov eax, 187742312
	add rax, qword ptr [rip + game_image_base_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L8d79b
	lea rsi, [rsp + 64]
	mov rdi, rax
	mov edx, 8
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .L8de74
	jmp .L8d7bb
.L8d79b:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 64]
	mov rsi, rax
	mov ecx, 8
	call read_game_memory_81670
	test eax, eax
	jne .L8de74
.L8d7bb:
	cmp byte ptr [rsp + 31], 0
	mov rax, qword ptr [rsp + 64]
	setne cl
	test rax, rax
	setne dl
	test cl, dl
	je .L8d7e5
	and r14b, bl
	je .L8d7f8
	mov ecx, 1
	lea rbx, [rip + current_notice_text_v1003]
	jmp .L8d827
.L8d7e5:
	add r15, 500
	mov qword ptr [rip + next_notice_at_v1003], r15
	jmp .L8de74
.L8d7f8:
	mov ebx, dword ptr [rip + notice_queue_write_count_v1003]
	mov ecx, 2863311531
	lea rdx, [rip + online_notice_queue_v1003]
	imul rcx, rbx
	shr rcx, 34
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	sub ebx, ecx
	movzx ecx, byte ptr [rbx + rdx + 1536]
	shl ebx, 8
	add rbx, rdx
.L8d827:
	lea r15, [r12 + 24]
	xor r12d, r12d
	test r13, r13
	lea rdi, [r13 + 48476]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rsp + 16], 0
	cmovne r12d, ecx
	cmovne r15, rdi
	cmp ecx, 2
	vmovdqu ymmword ptr [rsp + 256], ymm0
	vmovdqu ymmword ptr [rsp + 240], ymm0
	vmovdqu ymmword ptr [rsp + 208], ymm0
	vmovdqu ymmword ptr [rsp + 176], ymm0
	mov qword ptr [rsp + 160], rax
	cmovne r12d, ecx
	mov qword ptr [rsp + 168], r15
	cmp r12d, 2
	jne .L8d9b6
	vmovups ymm1, ymmword ptr [rbx + 32]
	mov eax, 90117264
	add rax, qword ptr [rip + game_image_base_v1003]
	movabs rcx, 4715268809856909316
	vmovdqu ymmword ptr [rsp + 368], ymm0
	vmovdqu ymmword ptr [rsp + 384], ymm0
	vmovdqu ymmword ptr [rsp + 336], ymm0
	mov dword ptr [rsp + 380], 3990952911
	vmovdqu ymm4, ymmword ptr [rbx]
	vmovdqu ymm2, ymmword ptr [rbx + 64]
	vmovups ymm3, ymmword ptr [rbx + 96]
	lea rdi, [rsp + 424]
	mov esi, 167
	mov dword ptr [rsp + 112], 2147483648
	mov dword ptr [rsp + 108], 1
	mov qword ptr [rsp + 400], rcx
	mov qword ptr [rsp + 48], rax
	lea rax, [r15 + 88]
	mov qword ptr [rsp + 416], rax
	mov rax, qword ptr [rbx + 160]
	vmovups ymmword ptr [rsp + 456], ymm1
	vmovdqu ymm1, ymmword ptr [rbx + 128]
	vmovdqu ymmword ptr [rsp + 424], ymm4
	vmovdqu ymmword ptr [rsp + 488], ymm2
	vmovups ymmword ptr [rsp + 520], ymm3
	mov qword ptr [rsp + 584], rax
	vmovdqu ymmword ptr [rsp + 552], ymm1
	vzeroupper
	call qword ptr [rip + strnlen_ptr]
	lea rdx, [rax + 88]
	mov ecx, 88
	cmp rdx, 88
	cmovl rcx, rdx
	add rax, 89
.L8d97a:
	lea rdx, [rax - 1]
	cmp rdx, 89
	jl .L8d9a1
	movzx esi, byte ptr [rsp + rax + 334]
	mov rax, rdx
	cmp sil, -64
	jl .L8d97a
	lea rcx, [rdx - 1]
	cmp sil, -64
	cmovb rcx, rdx
.L8d9a1:
	mov byte ptr [rsp + rcx + 336], 0
	lea rsi, [rsp + 336]
	mov rdi, r15
	jmp .L8d9eb
.L8d9b6:
	test r12d, r12d
	mov eax, 90116176
	mov ecx, 90119056
	mov dword ptr [rsp + 112], 2147483648
	mov dword ptr [rsp + 108], 1
	cmove rcx, rax
	add rcx, qword ptr [rip + game_image_base_v1003]
	mov qword ptr [rsp + 48], rcx
	test r13, r13
	je .L8da05
	mov rsi, rbx
.L8d9eb:
	mov edx, 256
	vzeroupper
	call write_menu_memory_947c0
	test eax, eax
	jne .L8de74
	jmp .L8da85
.L8da05:
	vmovdqu ymm0, ymmword ptr [rbx]
	vmovdqu ymm1, ymmword ptr [rbx + 32]
	vmovdqu ymm2, ymmword ptr [rbx + 64]
	vmovups ymm3, ymmword ptr [rbx + 80]
	lea rdi, [rsp + 176]
	mov esi, 111
	vmovups ymmword ptr [rdi + 80], ymm3
	vmovdqu ymmword ptr [rdi + 64], ymm2
	vmovdqu ymmword ptr [rdi + 32], ymm1
	vmovdqu ymmword ptr [rdi], ymm0
	vzeroupper
	call qword ptr [rip + strnlen_ptr]
	lea rdx, [rax + 16]
	mov ecx, 16
	cmp rdx, 16
	cmovl rcx, rdx
	add rax, 17
.L8da56:
	lea rdx, [rax - 1]
	cmp rdx, 17
	jl .L8da7d
	movzx esi, byte ptr [rsp + rax + 158]
	mov rax, rdx
	cmp sil, -64
	jl .L8da56
	lea rcx, [rdx - 1]
	cmp sil, -64
	cmovb rcx, rdx
.L8da7d:
	mov byte ptr [rsp + rcx + 160], 0
.L8da85:
	movabs rax, 627065225288
	lea rsi, [rsp + 160]
	mov edx, 128
	lea rdi, [rax + 8]
	call write_menu_memory_947c0
	test eax, eax
	jne .L8de74
	movabs rax, 627065225288
	lea rsi, [rsp + 112]
	mov edx, 4
	lea rdi, [rax + 4]
	call write_menu_memory_947c0
	test eax, eax
	jne .L8de74
	movabs rax, 627065225288
	lea rsi, [rsp + 16]
	mov edx, 8
	lea rdi, [rax + 176]
	call write_menu_memory_947c0
	test eax, eax
	jne .L8de74
	movabs rax, 627065225288
	lea rsi, [rsp + 48]
	mov edx, 8
	lea rdi, [rax - 8]
	call write_menu_memory_947c0
	test eax, eax
	jne .L8de74
	lea rsi, [rsp + 108]
	movabs rdi, 627065225288
	mov edx, 4
	call write_menu_memory_947c0
	test eax, eax
	jne .L8de74
	test r14b, r14b
	je .L8dd96
	mov qword ptr [rip + notice_hide_at_v1003], 0
	jmp .L8de62
.L8db59:
	mov rax, qword ptr [rip + player_list_rows_v1003]
	mov rcx, qword ptr [rip + online_client_data_51edc8a]
	xor rax, qword ptr [rip + previous_player_rows_v1003]
	xor rcx, qword ptr [rip + online_client_data_50cc6e2]
	or rcx, rax
	jne .L8dbc4
	vmovdqu ymm0, ymmword ptr [rip + online_menu_title_v1003]
	vmovq xmm1, qword ptr [rip + online_menu_title_tail_v1003]
	vmovq xmm2, qword ptr [rip + previous_player_title_tail_v1003]
	vpxor ymm0, ymm0, ymmword ptr [rip + previous_player_title_v1003]
	vpxor ymm1, ymm1, ymm2
	vpor ymm0, ymm0, ymm1
	vptest ymm0, ymm0
	jne .L8dbc4
	vmovdqu xmm0, xmmword ptr [rip + online_menu_subtitle_v1003]
	vpxor xmm0, xmm0, xmmword ptr [rip + online_client_block_50cc712]
	vptest xmm0, xmm0
	je .L8dd53
.L8dbc4:
	mov rdi, qword ptr [rsp + 16]
	lea rsi, [rip + online_menu_title_v1003]
	mov edx, 40
	add rdi, 24
	vzeroupper
	call write_menu_memory_947c0
	test eax, eax
	jne .L8a3f4
	mov edi, 48460
	add rdi, qword ptr [rsp + 16]
	lea rsi, [rip + online_menu_subtitle_v1003]
	mov edx, 15
	call write_menu_memory_947c0
	test eax, eax
	jne .L8a3f4
	mov edi, 601116
	add rdi, qword ptr [rsp + 16]
	lea rsi, [rip + has_player_list_header_v1003]
	mov edx, 5
	call write_menu_memory_947c0
	test eax, eax
	jne .L8a3f4
	mov edi, 48448
	add rdi, qword ptr [rsp + 16]
	lea rsi, [rip + online_client_data_51edc87]
	mov edx, 6
	call write_menu_memory_947c0
	test eax, eax
	jne .L8a3f4
	mov rdi, qword ptr [rsp + 16]
	lea rsi, [rip + player_list_rows_v1003]
	mov edx, 3
	add rdi, 13
	call write_menu_memory_947c0
	test eax, eax
	jne .L8a3f4
	mov rax, qword ptr [rip + online_client_data_51edc8a]
	vmovdqu ymm0, ymmword ptr [rip + online_menu_title_v1003]
	vmovdqu xmm1, xmmword ptr [rip + online_menu_subtitle_v1003]
	mov qword ptr [rip + online_client_data_50cc6e2], rax
	mov rax, qword ptr [rip + player_list_rows_v1003]
	mov qword ptr [rip + previous_player_rows_v1003], rax
	mov rax, qword ptr [rip + online_menu_title_tail_v1003]
	vmovdqu ymmword ptr [rip + previous_player_title_v1003], ymm0
	mov qword ptr [rip + previous_player_title_tail_v1003], rax
	vmovdqu xmmword ptr [rip + online_client_block_50cc712], xmm1
	jmp .L8dd5e
.L8dcc3:
	mov rdi, r13
	call touch_recent_player_record
	vmovdqa xmm0, xmmword ptr [rsp + 160]
	mov eax, dword ptr [rsp + 64]
	lea rdi, [r12 + 601124]
	lea rsi, [rsp + 160]
	mov edx, 16
	lea rbx, [rip + online_client_data_52002f9]
	vmovdqu xmmword ptr [rip + online_client_data_52002e8], xmm0
	mov byte ptr [rip + online_client_data_52002f9], 1
	mov dword ptr [rip + menu_box_last_value_v1003], eax
	call write_menu_memory_947c0
	add r12, 601142
	mov rsi, rbx
	mov edx, 1
	mov rdi, r12
	call write_menu_memory_947c0
	cmp dword ptr [rip + has_menu_box_value_v1003], 0
	jne .L8d56a
	mov rax, qword ptr [rsp + 32]
	mov dword ptr [rip + has_menu_box_value_v1003], 1
	add rax, 20000
	mov qword ptr [rip + recent_players_save_at_v1003], rax
	jmp .L8d56a
.L8dd53:
	cmp dword ptr [rsp + 88], 0
	je .L8a3f4
.L8dd5e:
	mov eax, dword ptr [rip + online_client_data_50cc6cc]
	mov rdi, qword ptr [rsp + 16]
	lea rsi, [rsp + 336]
	mov edx, 4
	inc eax
	add rdi, 4
	mov dword ptr [rip + online_client_data_50cc6cc], eax
	mov dword ptr [rsp + 336], eax
	vzeroupper
	call write_menu_memory_947c0
	jmp .L8a3f4
.L8dd96:
	cmp r12d, 1
	jne .L8de5c
	movzx edx, byte ptr [rbx]
	test dl, dl
	je .L8ddd0
	lea rcx, [rbx + 1]
	mov eax, 1
.L8ddb0:
	xor esi, esi
	cmp dl, 32
	movzx edx, byte ptr [rcx]
	sete sil
	inc rcx
	add eax, esi
	test dl, dl
	jne .L8ddb0
	mov eax, eax
	imul rax, rax, 300
	jmp .L8ddd5
.L8ddd0:
	mov eax, 300
.L8ddd5:
	vmovups ymm0, ymmword ptr [rbx + 224]
	mov rcx, qword ptr [rsp + 32]
	lea rax, [rcx + rax + 3000]
	vmovups ymmword ptr [rip + online_client_block_4ef5430], ymm0
	vmovups ymm0, ymmword ptr [rbx + 192]
	vmovups ymmword ptr [rip + online_client_block_4ef5410], ymm0
	vmovups ymm0, ymmword ptr [rbx + 160]
	vmovups ymmword ptr [rip + online_client_block_4ef53f0], ymm0
	vmovups ymm0, ymmword ptr [rbx + 128]
	vmovups ymmword ptr [rip + online_client_block_4ef53d0], ymm0
	vmovdqu ymm0, ymmword ptr [rbx]
	vmovdqu ymm1, ymmword ptr [rbx + 32]
	vmovdqu ymm2, ymmword ptr [rbx + 64]
	vmovups ymm3, ymmword ptr [rbx + 96]
	vmovups ymmword ptr [rip + online_client_block_4ef53b0], ymm3
	vmovdqu ymmword ptr [rip + online_client_block_4ef5390], ymm2
	vmovdqu ymmword ptr [rip + online_client_block_4ef5370], ymm1
	vmovdqu ymmword ptr [rip + current_notice_text_v1003], ymm0
	mov qword ptr [rip + notice_hide_at_v1003], rax
.L8de5c:
	inc dword ptr [rip + notice_queue_write_count_v1003]
.L8de62:
	mov rax, qword ptr [rsp + 32]
	add rax, 1500
	mov qword ptr [rip + next_notice_at_v1003], rax
.L8de74:
	cmp dword ptr [rip + is_avatar_wanted_v1003], 0
	je .L8de8e
	cmp dword ptr [rip + is_avatar_thread_busy_v1003], 0
	jne .L8de8e
	vzeroupper
	call start_avatar_thread_c0f20
.L8de8e:
	cmp dword ptr [rip + online_keyboard_purpose_v1003], 0
	mov esi, dword ptr [rsp + 116]
	je .L8deb9
.L8de9b:
	mov eax, 50
	cmp esi, 50
	ja .L8dea7
.L8dea5:
	mov eax, esi
.L8dea7:
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L8deb9:
	mov eax, dword ptr [rip + notice_queue_write_count_v1003]
	cmp eax, dword ptr [rip + notice_queue_read_count_v1003]
	jne .L8de9b
	cmp dword ptr [rip + account_request_length_v1003], 0
	jne .L8de9b
	cmp dword ptr [rip + pending_social_request_v1003], 0
	jne .L8de9b
	cmp dword ptr [rip + online_client_data_4ef5508], 0
	jne .L8de9b
	cmp dword ptr [rip + is_avatar_wanted_v1003], 0
	mov eax, 50
	setne cl
	cmp esi, 51
	setae dl
	test cl, dl
	je .L8dea5
	jmp .L8dea7
	int3
	int3
	int3
	.size service_online_requests_89b50, . - service_online_requests_89b50
.endif

// Leaves the online and realtime sessions when the helper stops.
.ifndef FROM_C_stop_online_services_92460
	.section .text.stop_online_services_92460,"ax",@progbits
	.globl stop_online_services_92460
	.type stop_online_services_92460,@function
stop_online_services_92460:
	cmp dword ptr [rip + is_online_enabled_v1003], 0
	je .L92496
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rbx, [rip + aHelperStops]
	mov rdi, rbx
	call leave_realtime_session_c9080
	mov rdi, rbx
	call shutdown_online_client_ce3d0
	mov dword ptr [rip + is_online_enabled_v1003], 0
	add rsp, 8
	pop rbx
	pop rbp
.L92496:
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
	.size stop_online_services_92460, . - stop_online_services_92460
.endif

// Writes to the menu's online data only if the range is allowed for that kind.
.ifndef FROM_C_write_online_box_9ce80
	.section .text.write_online_box_9ce80,"ax",@progbits
	.globl write_online_box_9ce80
	.type write_online_box_9ce80,@function
write_online_box_9ce80:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rsi
	mov r14d, edi
	mov esi, ecx
	cmp edi, 8
	je .L9cf67
	add rsi, rbx
	cmp r14d, 6
	je .L9cee1
	cmp r14d, 3
	jne .L9cf32
	mov rax, qword ptr [rip + online_box_address_v1003]
	lea rdi, [rax - 1]
	cmp rdi, rbx
	setae dil
	cmp rsi, rbx
	setb r8b
	add rax, 384
	or r8b, dil
	cmp rsi, rax
	seta al
	or al, r8b
	jne .L9cf32
	jmp .L9cf7f
.L9cee1:
	mov eax, dword ptr [rip + session_member_capacity_v1003]
	cmp rax, 1024
	ja .L9cf32
	mov r8, qword ptr [rip + menu_arena_size_v1003]
	sub r8, rax
	jb .L9cf32
	mov rdi, qword ptr [rip + session_member_list_address_v1003]
	mov r9, rdi
	sub r9, qword ptr [rip + menu_arena_start_address_v1003]
	jb .L9cf32
	cmp r9, r8
	ja .L9cf32
	cmp rbx, rdi
	setb r8b
	cmp rsi, rbx
	setb r9b
	add rax, rdi
	or r9b, r8b
	cmp rsi, rax
	seta al
	or al, r9b
	je .L9cf7f
.L9cf32:
	mov eax, dword ptr [rip + online_box_write_count_v1003]
	lea edx, [rax + 1]
	mov dword ptr [rip + online_box_write_count_v1003], edx
	test eax, eax
	jne .L9cf59
	lea rdi, [rip + aVi2getherWrite]
	mov esi, r14d
	mov rdx, rbx
	xor eax, eax
	call log_printf_7eef0
.L9cf59:
	mov eax, 4294967295
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L9cf67:
	mov rdi, rbx
	mov r15d, ecx
	mov r12, rdx
	call is_realtime_box_write_allowed_a1450
	mov rdx, r12
	mov ecx, r15d
	test eax, eax
	je .L9cf32
.L9cf7f:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L9cfa2
	mov rsi, rdx
	mov edx, ecx
	mov rdi, rbx
	mov ecx, 1
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp copy_game_memory_direct_944a0
.L9cfa2:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp write_game_memory_83b50
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size write_online_box_9ce80, . - write_online_box_9ce80
.endif

// Checks that a write falls inside an allowed part of the realtime shared box.
.ifndef FROM_C_is_realtime_box_write_allowed_a1450
	.section .text.is_realtime_box_write_allowed_a1450,"ax",@progbits
	.globl is_realtime_box_write_allowed_a1450
	.type is_realtime_box_write_allowed_a1450,@function
is_realtime_box_write_allowed_a1450:
	mov rcx, qword ptr [rip + realtime_box_range_v1003]
	test rsi, rsi
	sete dl
	lea rax, [rcx - 1]
	cmp rax, rdi
	setae r8b
	xor eax, eax
	or r8b, dl
	jne .La1693
	sub rdi, rcx
	cmp rdi, 256
	jae .La1482
.La147f:
	xor eax, eax
	ret
.La1482:
	mov rax, rdi
	mov ecx, 512
	and rax, -256
	cmp rax, 256
	setne al
	sub rcx, rdi
	cmp rsi, rcx
	seta cl
	or cl, al
	mov eax, 1
	cmp cl, 1
	jne .La1693
	cmp rdi, 768
	jb .La147f
	lea rcx, [rdi - 3856]
	mov edx, 3856
	cmp rcx, -3088
	setb cl
	sub rdx, rdi
	cmp rsi, rdx
	seta dl
	or dl, cl
	cmp dl, 1
	jne .La1693
	cmp rdi, 4096
	jb .La147f
	lea rcx, [rdi - 9488]
	mov edx, 9488
	cmp rcx, -5392
	setb cl
	sub rdx, rdi
	cmp rsi, rdx
	seta dl
	or dl, cl
	cmp dl, 1
	jne .La1693
	cmp rdi, 9728
	jb .La147f
	lea rcx, [rdi - 11280]
	mov edx, 11280
	cmp rcx, -1552
	setb cl
	sub rdx, rdi
	cmp rsi, rdx
	seta dl
	or dl, cl
	cmp dl, 1
	jne .La1693
	cmp rdi, 42496
	jb .La147f
	mov rcx, rdi
	mov r8d, 42500
	and rcx, -4
	cmp rcx, 42496
	setne dl
	sub r8, rdi
	cmp rsi, r8
	seta r8b
	or r8b, dl
	cmp r8b, 1
	jne .La1693
	cmp rdi, 42624
	jb .La147f
	lea rdx, [rdi - 83584]
	mov r8d, 83584
	cmp rdx, -40960
	setb dl
	sub r8, rdi
	cmp rsi, r8
	seta r8b
	or r8b, dl
	cmp r8b, 1
	jne .La1693
	cmp rdi, 83712
	jb .La147f
	cmp rcx, 83712
	mov r8d, 83716
	setne dl
	sub r8, rdi
	cmp rsi, r8
	seta r8b
	or r8b, dl
	cmp r8b, 1
	jne .La1693
	cmp rdi, 83840
	jb .La147f
	lea rdx, [rdi - 132992]
	mov r8d, 132992
	cmp rdx, -49152
	setb dl
	sub r8, rdi
	cmp rsi, r8
	seta r8b
	or r8b, dl
	cmp r8b, 1
	jne .La1693
	cmp rdi, 133056
	jb .La147f
	cmp rcx, 133056
	mov edx, 133060
	setne cl
	sub rdx, rdi
	cmp rsi, rdx
	seta dl
	or dl, cl
	cmp dl, 1
	jne .La1693
	cmp rdi, 166864
	jb .La147f
	lea rcx, [rdi - 416720]
	mov edx, 416720
	cmp rcx, -249856
	setb cl
	sub rdx, rdi
	cmp rsi, rdx
	seta dl
	or dl, cl
	cmp dl, 1
	je .La147f
.La1693:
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
	.size is_realtime_box_write_allowed_a1450, . - is_realtime_box_write_allowed_a1450
.endif

// Receives and sends server packets and runs the online session state.
.ifndef FROM_C_online_client_tick_ba280
	.section .text.online_client_tick_ba280,"ax",@progbits
	.globl online_client_tick_ba280
	.type online_client_tick_ba280,@function
online_client_tick_ba280:
	cmp dword ptr [rip + is_online_enabled_v1003], 0
	je .Lbb1d7
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 3808
	lea rax, [rdi + 250]
	mov qword ptr [rsp + 224], rdi
	mov qword ptr [rip + online_status_publish_at_v1003], rax
	mov edi, dword ptr [rip + online_server_socket_v1003]
	test edi, edi
	js .Lbb16d
	mov rax, qword ptr [rsp + 224]
	lea r14, [rip + online_receive_buffer_v1003]
	lea r12, [rsp + 656]
	xor ebx, ebx
	lea rcx, [rax + 2000]
	add rax, 1000
	mov qword ptr [rsp + 184], rcx
	mov qword ptr [rsp + 240], rax
	nop
.Lba300:
	mov edx, 1500
	mov rsi, r14
	xor ecx, ecx
	lea r8, [rsp + 3272]
	mov r9, r12
	mov dword ptr [rsp + 656], 16
	call qword ptr [rip + recvfrom_ptr]
	test rax, rax
	js .Lbb16d
	cmp dword ptr [rsp + 656], 16
	jb .Lba351
	cmp byte ptr [rsp + 3273], 2
	jne .Lba351
	lea ecx, [rax - 1201]
	cmp ecx, 4294966103
	jae .Lba370
.Lba351:
	cmp ebx, 94
	ja .Lbb16d
	mov edi, dword ptr [rip + online_server_socket_v1003]
	inc ebx
	test edi, edi
	jns .Lba300
	jmp .Lbb16d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lba370:
	movzx r13d, byte ptr [rip + online_receive_buffer_v1003]
	mov ecx, dword ptr [rsp + 3276]
	mov edx, dword ptr [rip + online_client_data_4497a54]
	cmp ecx, edx
	jne .Lba3ba
	movzx esi, word ptr [rsp + 3274]
	movzx edi, word ptr [rip + online_client_data_4497a52]
	movzx r15d, byte ptr [rip + online_socket_error_count_v1003]
	cmp si, di
	setne r8b
	test r15b, r15b
	setne r9b
	test r8b, r9b
	jne .Lba3c7
	cmp si, di
	jne .Lba351
	jmp .Lba403
.Lba3ba:
	movzx r15d, byte ptr [rip + online_socket_error_count_v1003]
	test r15b, r15b
	je .Lba351
.Lba3c7:
	cmp ecx, dword ptr [rip + online_client_int_4497a68]
	jne .Lba3e3
	movzx esi, word ptr [rsp + 3274]
	mov dil, 1
	cmp si, word ptr [rip + online_client_short_4497a66]
	je .Lba405
.Lba3e3:
	cmp ecx, edx
	jne .Lba351
	movzx esi, word ptr [rsp + 3274]
	movzx edi, word ptr [rip + online_client_data_4497a52]
	cmp si, di
	jne .Lba351
.Lba403:
	xor edi, edi
.Lba405:
	lea ecx, [r13 - 2]
	cmp ecx, 40
	ja .Lba351
	lea rdx, [rip + jpt_BA420]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	cmp eax, 8
	jne .Lba351
	jmp .Lba436
	cmp eax, 28
	jne .Lba351
.Lba436:
	cmp r13d, 5
	je .Lba47c
	cmp r13d, 3
	je .Lba47c
	jmp .Lba566
	cmp eax, 220
	jne .Lba351
	jmp .Lba566
	cmp eax, 108
	jne .Lba351
	jmp .Lba566
	cmp eax, 32
	jne .Lba351
	jmp .Lba566
	cmp eax, 24
	jne .Lba351
.Lba47c:
	cmp dword ptr [rip + is_online_connected_v1003], 1
	jne .Lba351
	mov eax, dword ptr [rip + online_packet_session_v1003]
	cmp eax, dword ptr [rip + online_client_data_4497aa0]
	jne .Lba351
	cmp r13d, 5
	je .Lba704
	cmp r13d, 3
	jne .Lba742
	mov edi, 2
	jmp .Lba733
	cmp eax, 28
	jne .Lba351
	jmp .Lba566
	lea ecx, [rax - 32]
	cmp ecx, 1025
	setb cl
	test al, 31
	sete dl
	test cl, dl
	je .Lba351
	jmp .Lba566
	cmp eax, 160
	jne .Lba351
	jmp .Lba566
	cmp eax, 56
	jne .Lba351
	jmp .Lba566
	cmp eax, 40
	jne .Lba351
	jmp .Lba566
	lea ecx, [rax - 32]
	cmp ecx, 1140
	ja .Lba351
	imul edx, ecx, 52429
	shr edx, 20
	shl edx, 2
	lea edx, [rdx + 4*rdx]
	sub ecx, edx
	jmp .Lba55d
	lea ecx, [rax - 44]
	cmp ecx, 1153
	jae .Lba351
	jmp .Lba566
	lea ecx, [rax - 44]
	cmp ecx, 1144
	ja .Lba351
	imul edx, ecx, 20165
	shr edx, 19
	lea esi, [rdx + 4*rdx]
	lea esi, [rsi + 4*rsi]
	add esi, edx
	sub ecx, esi
.Lba55d:
	test cx, cx
	jne .Lba351
.Lba566:
	cmp byte ptr [rip + online_packet_type_v1003], 3
	mov ecx, dword ptr [rip + is_online_connected_v1003]
	sete dl
	test ecx, ecx
	setne sil
	and sil, dl
	cmp sil, 1
	jne .Lba351
	mov esi, dword ptr [rip + online_packet_session_v1003]
	cmp ecx, 2
	jne .Lba5ad
	movzx ecx, word ptr [rip + online_packet_status_v1003]
	cmp cx, word ptr [rip + online_session_id_v1003]
	jne .Lba351
	xor r10d, r10d
	jmp .Lba5c4
.Lba5ad:
	cmp ecx, 1
	sete r10b
	cmp r13b, 4
	setne cl
	test r10b, cl
	jne .Lba351
.Lba5c4:
	test esi, esi
	je .Lba351
	mov r8d, dword ptr [rip + online_receive_window_v1003]
	mov ecx, r8d
	sub ecx, esi
	jb .Lba5fa
	cmp ecx, 63
	ja .Lba351
	mov edx, 1
	shlx rcx, rdx, rcx
	and rcx, qword ptr [rip + online_client_data_4497b50]
	jne .Lba351
.Lba5fa:
	cmp eax, 24
	jb .Lba351
	lea r9d, [rax - 24]
	mov eax, eax
	mov dword ptr [rsp + 216], edi
	mov dword ptr [rsp + 192], r8d
	mov qword ptr [rsp + 784], 0
	mov dword ptr [rsp + 792], 0
	mov dword ptr [rsp + 788], esi
	mov dword ptr [rsp + 208], esi
	lea rdi, [rip + online_receive_key_v1003]
	lea rsi, [rsp + 784]
	mov rdx, r14
	mov ecx, 8
	lea r8, [rip + online_packet_header_v1003]
	mov dword ptr [rsp + 304], r10d
	lea rax, [rax + r14 - 16]
	mov dword ptr [rsp + 272], r9d
	mov qword ptr [rsp], rax
	call chacha20_poly1305_decrypt_a06e0
	mov ecx, dword ptr [rsp + 304]
	mov edi, dword ptr [rsp + 192]
	mov esi, dword ptr [rsp + 208]
	mov edx, dword ptr [rsp + 216]
	test eax, eax
	jne .Lba351
	cmp r13d, 4
	jne .Lba798
	test cl, cl
	je .Lba351
	mov eax, dword ptr [rip + online_packet_header_v1003]
	cmp eax, dword ptr [rip + online_client_data_4497aa0]
	jne .Lba351
	movzx r13d, word ptr [rip + online_packet_status_v1003]
	test r13d, r13d
	je .Lba351
	mov ecx, edi
	sub ecx, esi
	jae .Lba8c6
	mov ecx, esi
	sub ecx, edi
	shlx rax, qword ptr [rip + online_client_data_4497b50], rcx
	mov dword ptr [rip + online_receive_window_v1003], esi
	or rax, 1
	cmp ecx, 64
	mov ecx, 1
	cmovae rax, rcx
	jmp .Lba8d1
.Lba704:
	cmp byte ptr [rip + online_packet_type_v1003], 3
	jne .Lba351
	cmp byte ptr [rip + online_packet_status_v1003], 18
	movzx eax, byte ptr [rip + online_client_data_4ef5c73]
	mov edi, 1
	mov ecx, 18
	mov word ptr [rip + online_client_data_4497970], ax
	cmove edi, ecx
.Lba733:
	mov esi, 2
	call handle_server_failure_c1970
	jmp .Lba351
.Lba742:
	cmp byte ptr [rip + online_packet_type_v1003], 3
	jne .Lba351
	vmovups xmm0, xmmword ptr [rip + online_packet_header_v1003]
	vmovups xmmword ptr [rip + online_connect_packet_tail_v1003], xmm0
	mov qword ptr [rip + online_client_data_4497b60], 1
	cmp dword ptr [rip + online_client_data_4497b5c], 0
	jne .Lba784
	movabs rax, 4294967296
	mov qword ptr [rip + online_send_sequence_v1003], rax
.Lba784:
	mov rax, qword ptr [rsp + 224]
	mov qword ptr [rip + online_next_connect_at_v1003], rax
	jmp .Lba351
.Lba798:
	mov ecx, edi
	sub ecx, esi
	jae .Lba7c3
	mov ecx, esi
	sub ecx, edi
	shlx rax, qword ptr [rip + online_client_data_4497b50], rcx
	mov dword ptr [rip + online_receive_window_v1003], esi
	or rax, 1
	cmp ecx, 64
	mov ecx, 1
	cmovae rax, rcx
	jmp .Lba7ce
.Lba7c3:
	mov rax, qword ptr [rip + online_client_data_4497b50]
	bts rax, rcx
.Lba7ce:
	mov esi, dword ptr [rsp + 272]
	mov qword ptr [rip + online_client_data_4497b50], rax
	mov eax, r13d
	add eax, -17
	cmp eax, 25
	ja .Lba351
	lea rcx, [rip + jpt_BA7F9]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov rax, qword ptr [rsp + 224]
	sub eax, dword ptr [rip + online_packet_header_v1003]
	cmp eax, 9999
	ja .Lba817
	mov word ptr [rip + online_ping_ms_v1003], ax
.Lba817:
	test dl, dl
	je .Lba847
	movzx eax, r15b
	lea rcx, [rip + pointer_a396d0]
	lea rdi, [rip + aVi2getherSAnsw]
	shl eax, 4
	mov rsi, qword ptr [rax + rcx]
	xor eax, eax
	call log_printf_7eef0
	movzx edi, byte ptr [rip + online_socket_error_count_v1003]
	call start_server_transport_c1cc0
.Lba847:
	mov eax, dword ptr [rip + online_session_status_v1003]
	cmp eax, 2
	jne .Lba861
	mov rcx, qword ptr [rsp + 184]
	mov qword ptr [rip + online_next_keepalive_at_v1003], rcx
.Lba861:
	mov rcx, qword ptr [rsp + 224]
	and byte ptr [rip + data_4497826], -9
	mov qword ptr [rip + online_last_receive_at_v1003], rcx
	mov byte ptr [rip + online_socket_error_count_v1003], 0
	cmp eax, 2
	jne .Lbaf80
	cmp byte ptr [rip + data_4ef5c7e], 0
	jne .Lbaf80
	mov eax, dword ptr [rip + online_missed_reply_count_v1003]
	inc eax
	mov dword ptr [rip + online_missed_reply_count_v1003], eax
	cmp eax, 2
	jne .Lba351
	mov rdx, qword ptr [rsp + 224]
	lea rdi, [rip + aTheServerHasUs]
	xor esi, esi
	call begin_session_rejoin_c1f30
	jmp .Lba351
.Lba8c6:
	mov rax, qword ptr [rip + online_client_data_4497b50]
	bts rax, rcx
.Lba8d1:
	mov qword ptr [rip + online_client_data_4497b50], rax
	movzx eax, byte ptr [rip + data_4ef5c7e]
	mov dword ptr [rip + is_online_connected_v1003], 2
	mov word ptr [rip + online_session_id_v1003], r13w
	mov ecx, dword ptr [rip + connect_expected_server_value_v1003]
	lea rdi, [rip + online_client_data_449797c]
	lea rsi, [rip + data_4ef5c80]
	mov edx, 24
	mov byte ptr [rip + online_server_flag_v1003], al
	movzx r15d, byte ptr [rip + online_server_index_v1003]
	cmp r15d, 3
	mov byte ptr [rip + online_connect_server_index_v1003], r15b
	setne al
	cmp dword ptr [rip + connect_reply_server_value_v1003], ecx
	setne cl
	and cl, al
	movzx eax, cl
	or dword ptr [rip + has_server_value_changed_v1003], eax
	call sanitize_player_name_c1a70
	mov rax, qword ptr [rsp + 224]
	mov ecx, 65534
	lea rdi, [rip + aVi2getherServe_0]
	mov esi, r13d
	lea r8, [rip + online_client_data_449797c]
	mov rdx, rax
	sub rdx, qword ptr [rip + online_connect_sent_at_v1003]
	cmp rdx, 65534
	cmovae rdx, rcx
	shl r15d, 4
	mov word ptr [rip + online_ping_ms_v1003], dx
	mov qword ptr [rip + online_last_receive_at_v1003], rax
	mov rax, qword ptr [rsp + 240]
	mov qword ptr [rip + online_next_keepalive_at_v1003], rax
	movzx eax, word ptr [rip + data_4497826]
	and eax, -10
	inc eax
	mov word ptr [rip + data_4497826], ax
	lea rax, [rip + pointer_a396d0]
	mov rcx, qword ptr [r15 + rax]
	xor eax, eax
	call log_printf_7eef0
	jmp .Lba351
	mov edi, esi
	call update_player_pings_c6c30
	mov esi, dword ptr [rsp + 272]
	jmp .Lbaf6b
	cmp dword ptr [rip + online_session_status_v1003], 1
	jne .Lba351
	cmp dword ptr [rip + data_4497c0c], 0
	jne .Lba351
	cmp dword ptr [rip + session_request_state_v1003], 0
	je .Lba351
	movzx eax, word ptr [rip + online_packet_header_v1003]
	cmp ax, word ptr [rip + online_client_data_4497b3e]
	jne .Lba351
	mov dword ptr [rip + session_request_state_v1003], 0
	mov byte ptr [rip + online_client_short_4497b98], 0
	mov byte ptr [rip + online_client_data_4497b99], 0
	mov byte ptr [rip + online_client_short_4497b9a], 0
	mov byte ptr [rip + online_client_data_4497b9b], 0
	mov byte ptr [rip + online_client_byte_4497b9c], 0
	mov byte ptr [rip + online_client_byte_4497b9d], 0
	mov byte ptr [rip + online_client_byte_4497b9e], 0
	mov byte ptr [rip + online_client_byte_4497b9f], 0
	mov byte ptr [rip + online_client_byte_4497ba0], 0
	mov byte ptr [rip + online_client_byte_4497ba1], 0
	mov byte ptr [rip + online_client_byte_4497ba2], 0
	mov byte ptr [rip + online_client_byte_4497ba3], 0
	mov byte ptr [rip + online_client_byte_4497ba4], 0
	mov byte ptr [rip + online_client_byte_4497ba5], 0
	mov byte ptr [rip + online_client_byte_4497ba6], 0
	mov byte ptr [rip + online_client_byte_4497ba7], 0
	mov byte ptr [rip + online_client_byte_4497ba8], 0
	mov byte ptr [rip + online_client_byte_4497ba9], 0
	mov byte ptr [rip + online_client_byte_4497baa], 0
	mov byte ptr [rip + online_client_byte_4497bab], 0
	mov byte ptr [rip + online_client_byte_4497bac], 0
	mov byte ptr [rip + online_client_byte_4497bad], 0
	mov byte ptr [rip + online_client_byte_4497bae], 0
	mov byte ptr [rip + online_client_byte_4497baf], 0
	mov byte ptr [rip + online_client_byte_4497bb0], 0
	mov byte ptr [rip + online_client_byte_4497bb1], 0
	mov byte ptr [rip + online_client_byte_4497bb2], 0
	mov byte ptr [rip + online_client_byte_4497bb3], 0
	mov byte ptr [rip + online_client_byte_4497bb4], 0
	mov byte ptr [rip + online_client_byte_4497bb5], 0
	mov byte ptr [rip + online_client_byte_4497bb6], 0
	mov byte ptr [rip + online_client_byte_4497bb7], 0
	mov byte ptr [rip + online_client_byte_4497bb8], 0
	mov byte ptr [rip + online_client_byte_4497bb9], 0
	mov byte ptr [rip + online_client_byte_4497bba], 0
	mov byte ptr [rip + online_client_byte_4497bbb], 0
	mov byte ptr [rip + online_client_byte_4497bbc], 0
	mov byte ptr [rip + online_client_byte_4497bbd], 0
	mov byte ptr [rip + online_client_byte_4497bbe], 0
	mov byte ptr [rip + online_client_byte_4497bbf], 0
	mov byte ptr [rip + online_client_byte_4497bc0], 0
	mov byte ptr [rip + online_client_byte_4497bc1], 0
	mov byte ptr [rip + online_client_byte_4497bc2], 0
	mov byte ptr [rip + online_client_byte_4497bc3], 0
	mov byte ptr [rip + online_client_byte_4497bc4], 0
	mov byte ptr [rip + online_client_byte_4497bc5], 0
	mov byte ptr [rip + online_client_byte_4497bc6], 0
	mov byte ptr [rip + online_client_byte_4497bc7], 0
	mov byte ptr [rip + online_client_byte_4497bc8], 0
	mov byte ptr [rip + online_client_byte_4497bc9], 0
	mov byte ptr [rip + online_client_byte_4497bca], 0
	mov byte ptr [rip + online_client_byte_4497bcb], 0
	movzx eax, byte ptr [rip + data_4ef5c7a]
	test eax, eax
	je .Lbafaf
	movzx ecx, word ptr [rip + data_4ef5c80]
	cmp al, 14
	setae dl
	mov word ptr [rip + online_client_data_4497970], cx
	mov ecx, eax
	and ecx, -8
	cmp ecx, 16
	mov ecx, 13
	setne sil
	test dl, sil
	jne .Lbb095
	mov ecx, eax
	lea rsi, [rip + text_a796d4]
	cmp al, 23
	jbe .Lbb095
	jmp .Lbb0a2
	cmp dword ptr [rip + online_session_status_v1003], 2
	jne .Lba351
	mov r15d, esi
	mov edi, 4
	lea rsi, [rsp + 784]
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rsp + 792]
	imul rax, qword ptr [rsp + 784], 1000000
	movabs rcx, 2361183241434822607
	mov edi, r15d
	shr rdx, 3
	mulx rsi, rsi, rcx
	shr rsi, 4
	add rsi, rax
	call handle_realtime_packet_c2dd0
	jmp .Lba351
	cmp byte ptr [rip + session_phase_v1003], 2
	jne .Lba351
	cmp dword ptr [rip + session_request_state_v1003], 0
	je .Lba351
	cmp byte ptr [rip + session_state_code_v1003], 18
	jne .Lba351
	movzx eax, word ptr [rip + online_packet_header_v1003]
	cmp ax, word ptr [rip + online_client_data_4497b3e]
	jne .Lba351
	mov edi, esi
	mov dword ptr [rip + session_request_state_v1003], 0
	call handle_rejoin_member_list_c21a0
	jmp .Lba351
	cmp dword ptr [rip + session_request_state_v1003], 0
	je .Lba351
	cmp byte ptr [rip + session_state_code_v1003], 23
	jne .Lba351
	movzx eax, word ptr [rip + online_packet_header_v1003]
	cmp ax, word ptr [rip + online_client_data_4497b3e]
	jne .Lba351
	mov dword ptr [rip + session_request_state_v1003], 0
	cmp dword ptr [rip + online_session_status_v1003], 3
	jne .Lbaccd
	mov dword ptr [rip + online_session_status_v1003], 0
.Lbaccd:
	cmp byte ptr [rip + session_phase_v1003], 5
	jne .Lba351
	xor edi, edi
	xor esi, esi
	jmp .Lbb163
	mov edi, esi
	mov rsi, qword ptr [rsp + 224]
	call handle_roster_packet_c2660
	jmp .Lba351
	movzx eax, byte ptr [rip + data_4ef5c7a]
	mov edx, eax
	lea ecx, [rax - 1]
	and edx, -8
	cmp edx, 16
	mov edx, 13
	cmove edx, eax
	cmp cl, 13
	cmovb edx, eax
	movzx eax, word ptr [rip + online_packet_header_v1003]
	test ax, ax
	js .Lbaf6b
	je .Lbaf8f
	cmp dword ptr [rip + session_request_state_v1003], 0
	je .Lba351
	cmp ax, word ptr [rip + online_client_data_4497b3e]
	jne .Lba351
	mov dword ptr [rip + session_request_state_v1003], 0
	mov byte ptr [rip + online_client_short_4497b98], 0
	mov byte ptr [rip + online_client_data_4497b99], 0
	mov byte ptr [rip + online_client_short_4497b9a], 0
	mov byte ptr [rip + online_client_data_4497b9b], 0
	mov byte ptr [rip + online_client_byte_4497b9c], 0
	mov byte ptr [rip + online_client_byte_4497b9d], 0
	mov byte ptr [rip + online_client_byte_4497b9e], 0
	mov byte ptr [rip + online_client_byte_4497b9f], 0
	mov byte ptr [rip + online_client_byte_4497ba0], 0
	mov byte ptr [rip + online_client_byte_4497ba1], 0
	mov byte ptr [rip + online_client_byte_4497ba2], 0
	mov byte ptr [rip + online_client_byte_4497ba3], 0
	mov byte ptr [rip + online_client_byte_4497ba4], 0
	mov byte ptr [rip + online_client_byte_4497ba5], 0
	mov byte ptr [rip + online_client_byte_4497ba6], 0
	mov byte ptr [rip + online_client_byte_4497ba7], 0
	mov byte ptr [rip + online_client_byte_4497ba8], 0
	mov byte ptr [rip + online_client_byte_4497ba9], 0
	mov byte ptr [rip + online_client_byte_4497baa], 0
	mov byte ptr [rip + online_client_byte_4497bab], 0
	mov byte ptr [rip + online_client_byte_4497bac], 0
	mov byte ptr [rip + online_client_byte_4497bad], 0
	mov byte ptr [rip + online_client_byte_4497bae], 0
	mov byte ptr [rip + online_client_byte_4497baf], 0
	mov byte ptr [rip + online_client_byte_4497bb0], 0
	mov byte ptr [rip + online_client_byte_4497bb1], 0
	mov byte ptr [rip + online_client_byte_4497bb2], 0
	mov byte ptr [rip + online_client_byte_4497bb3], 0
	mov byte ptr [rip + online_client_byte_4497bb4], 0
	mov byte ptr [rip + online_client_byte_4497bb5], 0
	mov byte ptr [rip + online_client_byte_4497bb6], 0
	mov byte ptr [rip + online_client_byte_4497bb7], 0
	mov byte ptr [rip + online_client_byte_4497bb8], 0
	mov byte ptr [rip + online_client_byte_4497bb9], 0
	mov byte ptr [rip + online_client_byte_4497bba], 0
	mov byte ptr [rip + online_client_byte_4497bbb], 0
	mov byte ptr [rip + online_client_byte_4497bbc], 0
	mov byte ptr [rip + online_client_byte_4497bbd], 0
	mov byte ptr [rip + online_client_byte_4497bbe], 0
	mov byte ptr [rip + online_client_byte_4497bbf], 0
	mov byte ptr [rip + online_client_byte_4497bc0], 0
	mov byte ptr [rip + online_client_byte_4497bc1], 0
	mov byte ptr [rip + online_client_byte_4497bc2], 0
	mov byte ptr [rip + online_client_byte_4497bc3], 0
	mov byte ptr [rip + online_client_byte_4497bc4], 0
	mov byte ptr [rip + online_client_byte_4497bc5], 0
	mov byte ptr [rip + online_client_byte_4497bc6], 0
	mov byte ptr [rip + online_client_byte_4497bc7], 0
	mov byte ptr [rip + online_client_byte_4497bc8], 0
	mov byte ptr [rip + online_client_byte_4497bc9], 0
	mov byte ptr [rip + online_client_byte_4497bca], 0
	mov byte ptr [rip + online_client_byte_4497bcb], 0
	mov r13d, edx
	mov eax, dword ptr [rip + online_session_status_v1003]
	and eax, -3
	cmp eax, 1
	jne .Lbaf3e
	mov r15, qword ptr [rip + memset_ptr]
	mov edx, 2048
	lea rdi, [rip + session_member_slots_v1003]
	xor esi, esi
	call r15
	mov edx, 2064
	lea rdi, [rip + session_member_table_v1003]
	xor esi, esi
	mov dword ptr [rip + session_member_count_v1003], 0
	call r15
	mov dword ptr [rip + has_roster_sequence_v1003], 0
	mov qword ptr [rip + own_session_member_id_v1003], 0
	mov dword ptr [rip + roster_entry_count_v1003], 0
	mov dword ptr [rip + session_player_counts_v1003], 0
	mov word ptr [rip + session_voice_state_v1003], 0
	mov qword ptr [rip + online_session_status_v1003], 0
.Lbaf3e:
	movzx eax, byte ptr [rip + session_phase_v1003]
	cmp al, 5
	je .Lbaf57
	movzx ecx, byte ptr [rip + online_client_data_4ef5c7b]
	mov word ptr [rip + online_client_data_4497970], cx
.Lbaf57:
	mov edi, r13d
	mov ecx, 0
	neg edi
	cmp al, 5
	cmove edi, ecx
	jmp .Lbb15e
.Lbaf6b:
	mov rdx, qword ptr [rsp + 224]
	mov edi, r13d
	call handle_server_message_c6d20
	jmp .Lba351
.Lbaf80:
	mov dword ptr [rip + online_missed_reply_count_v1003], 0
	jmp .Lba351
.Lbaf8f:
	movzx eax, byte ptr [rip + online_client_data_4ef5c7b]
	mov byte ptr [rip + data_4497836], dl
	mov byte ptr [rip + data_4497856], 3
	mov word ptr [rip + online_client_data_4497970], ax
	jmp .Lba351
.Lbafaf:
	mov esi, dword ptr [rip + roster_packet_sequence_v1003]
	test esi, esi
	je .Lbb087
	movzx ecx, word ptr [rip + data_4ef5c80]
	test ecx, ecx
	je .Lbb087
	movzx edi, byte ptr [rip + roster_packet_counts_v1003]
	mov rax, qword ptr [rsp + 224]
	mov dword ptr [rip + own_session_member_id_v1003], esi
	mov word ptr [rip + own_roster_id_v1003], cx
	mov dword ptr [rip + data_4497c0c], 1
	mov edx, 0
	lea r8, [rip + aCreated]
	lea r10, [rip + byte_a816a4]
	cmp dil, 65
	mov qword ptr [rip + online_client_long_4497c18], rax
	mov qword ptr [rip + online_next_keepalive_at_v1003], rax
	movzx eax, byte ptr [rip + online_client_data_4ef5c7b]
	cmovae edi, edx
	cmp byte ptr [rip + session_phase_v1003], 3
	lea rdx, [rip + aJoined]
	movzx r9d, dil
	cmove rdx, r8
	movzx r8d, word ptr [rip + data_4ef5c84]
	and al, 1
	mov byte ptr [rip + session_player_counts_v1003], al
	lea rax, [rip + aPublic_0]
	cmove rax, r10
	mov qword ptr [rsp], rax
	xor eax, eax
	mov word ptr [rip + data_4497c31], r8w
	movzx r8d, byte ptr [rip + roster_packet_first_index_v1003]
	mov byte ptr [rip + online_client_data_4497c30], r8b
	mov byte ptr [rip + data_4497c2f], dil
	lea rdi, [rip + aVi2getherSessi]
	call log_printf_7eef0
	jmp .Lba351
.Lbb087:
	mov word ptr [rip + online_client_data_4497970], 0
	mov ecx, 13
.Lbb095:
	mov ecx, ecx
	lea rdx, [rip + online_client_pointer_a39750]
	mov rsi, qword ptr [rdx + 8*rcx]
.Lbb0a2:
	cmp eax, 17
	lea rdx, [rip + byte_a816a4]
	lea rax, [rip + aLocked]
	lea rdi, [rip + aVi2getherRefus]
	cmove rdx, rax
	xor eax, eax
	call log_printf_7eef0
	mov r15, qword ptr [rip + memset_ptr]
	mov edx, 2048
	lea rdi, [rip + session_member_slots_v1003]
	xor esi, esi
	call r15
	mov edx, 2064
	lea rdi, [rip + session_member_table_v1003]
	xor esi, esi
	mov dword ptr [rip + session_member_count_v1003], 0
	call r15
	movzx eax, byte ptr [rip + data_4ef5c7a]
	mov dword ptr [rip + has_roster_sequence_v1003], 0
	mov qword ptr [rip + own_session_member_id_v1003], 0
	mov dword ptr [rip + roster_entry_count_v1003], 0
	mov dword ptr [rip + session_player_counts_v1003], 0
	mov word ptr [rip + session_voice_state_v1003], 0
	mov qword ptr [rip + online_session_status_v1003], 0
	test eax, eax
	je .Lbb157
	mov ecx, eax
	mov edi, 13
	and ecx, -8
	cmp ecx, 16
	cmove edi, eax
	cmp al, 14
	cmovb edi, eax
	jmp .Lbb15c
.Lbb157:
	mov edi, 13
.Lbb15c:
	neg edi
.Lbb15e:
	mov esi, 3
.Lbb163:
	call finish_session_rejoin_c2420
	jmp .Lba351
.Lbb16d:
	mov rax, qword ptr [rip + online_box_read_at_v1003]
	mov r12, qword ptr [rsp + 224]
	cmp r12, rax
	jb .Lbb658
	cmp dword ptr [rip + online_client_int_4497a48], 0
	lea rax, [r12 + 16]
	lea rcx, [r12 + 100]
	cmove rax, rcx
	mov qword ptr [rip + online_box_read_at_v1003], rax
	mov eax, 384
	add rax, qword ptr [rip + online_box_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lbb1dd
	lea rsi, [rsp + 656]
	mov rdi, rax
	mov edx, 128
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .Lbb651
	jmp .Lbb200
.Lbb1d7:
	mov eax, 250
	ret
.Lbb1dd:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 656]
	mov rsi, rax
	mov ecx, 128
	call read_game_memory_81670
	test eax, eax
	jne .Lbb651
.Lbb200:
	vmovups ymm0, ymmword ptr [rsp + 656]
	vmovupd ymm1, ymmword ptr [rsp + 688]
	vmovupd ymm2, ymmword ptr [rsp + 720]
	vmovupd ymm3, ymmword ptr [rsp + 752]
	vmovups ymmword ptr [rsp + 1168], ymm0
	vmovupd ymmword ptr [rsp + 1264], ymm3
	vmovupd ymmword ptr [rsp + 1232], ymm2
	vmovupd ymmword ptr [rsp + 1200], ymm1
	mov ebx, dword ptr [rsp + 1168]
	cmp ebx, dword ptr [rip + online_client_data_449782c]
	movzx eax, byte ptr [rsp + 1174]
	mov dword ptr [rip + online_client_int_4497a48], eax
	mov ecx, ebx
	sete al
	or cl, al
	test cl, 1
	jne .Lbb651
	cmp dword ptr [rip + data_4497830], 1
	jne .Lbb28e
	movzx eax, byte ptr [rsp + 1172]
	add al, -7
	cmp al, -2
	jb .Lbb651
.Lbb28e:
	mov esi, 384
	add rsi, qword ptr [rip + online_box_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rdx, [rsp + 3656]
	je .Lbb2c2
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 128
	xor ecx, ecx
	vzeroupper
	call copy_game_memory_direct_944a0
	jmp .Lbb2d5
.Lbb2c2:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov ecx, 128
	vzeroupper
	call read_game_memory_81670
.Lbb2d5:
	test eax, eax
	jne .Lbb651
	cmp dword ptr [rsp + 3656], ebx
	jne .Lbb651
	lea rdi, [rsp + 784]
	lea rsi, [rsp + 3272]
	mov edx, 512
	call qword ptr [rip + memcpy_ptr]
	cmp dword ptr [rip + data_4497830], 1
	jne .Lbb31d
	mov edi, 4294967288
	mov esi, 3
	call finish_session_rejoin_c2420
.Lbb31d:
	cmp qword ptr [rip + rejoin_deadline_at_v1003], 0
	je .Lbb3d1
	mov qword ptr [rip + rejoin_deadline_at_v1003], 0
	mov word ptr [rip + session_phase_v1003], 0
	mov dword ptr [rip + session_request_state_v1003], 0
	and byte ptr [rip + data_4497826], -33
	cmp dword ptr [rip + online_session_status_v1003], 1
	jne .Lbb3d1
	cmp byte ptr [rsp + 1172], 5
	je .Lbb3d1
	mov rbx, qword ptr [rip + memset_ptr]
	lea rdi, [rip + session_member_slots_v1003]
	mov edx, 2048
	xor esi, esi
	call rbx
	lea rdi, [rip + session_member_table_v1003]
	mov edx, 2064
	xor esi, esi
	mov dword ptr [rip + session_member_count_v1003], 0
	call rbx
	mov dword ptr [rip + has_roster_sequence_v1003], 0
	mov qword ptr [rip + own_session_member_id_v1003], 0
	mov dword ptr [rip + roster_entry_count_v1003], 0
	mov dword ptr [rip + session_player_counts_v1003], 0
	mov word ptr [rip + session_voice_state_v1003], 0
	mov qword ptr [rip + online_session_status_v1003], 0
.Lbb3d1:
	mov dword ptr [rip + data_4497830], 1
	mov byte ptr [rip + data_4497856], 0
	mov byte ptr [rip + data_4497836], 0
	mov word ptr [rip + online_client_data_4497970], 0
	call publish_online_status_c1700
	mov rsi, qword ptr [rip + online_box_address_v1003]
	mov eax, dword ptr [rsp + 1168]
	lea rdx, [rip + online_client_data_449782c]
	mov edi, 3
	mov ecx, 4
	add rsi, 12
	mov dword ptr [rip + online_client_data_449782c], eax
	call write_online_box_9ce80
	test eax, eax
	je .Lbb444
	mov eax, dword ptr [rip + online_client_data_4497c74]
	mov dword ptr [rip + online_client_data_449782c], eax
	mov dword ptr [rip + data_4497830], 0
	jmp .Lbb651
.Lbb444:
	mov eax, dword ptr [rip + online_client_data_449782c]
	mov dword ptr [rip + online_client_data_4497c74], eax
	movzx eax, byte ptr [rsp + 1172]
	mov ecx, eax
	mov byte ptr [rip + session_phase_v1003], al
	dec ecx
	cmp ecx, 6
	ja .Lbb553
	lea rdx, [rip + jpt_BB479]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	movzx edx, byte ptr [rsp + 1173]
	movzx edi, byte ptr [rsp + 1175]
	mov rcx, qword ptr [rsp + 1176]
	mov esi, 2
	vxorps xmm0, xmm0, xmm0
	cmp dl, 3
	mov qword ptr [rip + session_identifier_v1003], rcx
	cmovae esi, edx
	mov edx, 8
	cmp sil, 8
	cmovb edx, esi
	and dil, 1
	mov byte ptr [rip + online_client_data_4497be3], dil
	mov byte ptr [rip + session_extra_flags_v1003], dl
	vmovups xmmword ptr [rip + session_descriptor_v1003], xmm0
	je .Lbb4e1
	vmovups xmm0, xmmword ptr [rsp + 1224]
	vmovups xmmword ptr [rip + session_descriptor_v1003], xmm0
.Lbb4e1:
	mov rcx, qword ptr [rsp + 1192]
	mov qword ptr [rip + session_member_list_address_v1003], rcx
	mov ecx, dword ptr [rsp + 1184]
	mov dword ptr [rip + session_member_capacity_v1003], ecx
	cmp dword ptr [rip + is_online_key_missing_v1003], 0
	je .Lbb515
	mov edi, 4294967283
	mov esi, 1
	jmp .Lbb622
.Lbb515:
	cmp al, 2
	jne .Lbb5ff
	add ecx, 4294966271
	mov edi, 4294967283
	cmp ecx, 4294966303
	jb .Lbb61d
	call read_menu_arena_bounds_cc4c0
	test eax, eax
	jne .Lbb553
	mov ecx, dword ptr [rip + session_member_capacity_v1003]
	mov rax, qword ptr [rip + menu_arena_size_v1003]
	sub rax, rcx
	jae .Lbee2b
.Lbb553:
	mov edi, 4294967283
	jmp .Lbb61d
	mov dword ptr [rip + session_request_state_v1003], 0
	mov eax, dword ptr [rip + online_session_status_v1003]
	test eax, eax
	je .Lbb58d
	cmp eax, 3
	je .Lbb58d
	lea rdi, [rip + aMenu]
	xor esi, esi
	mov rdx, r12
	call leave_online_session_c1010
	mov eax, dword ptr [rip + online_session_status_v1003]
.Lbb58d:
	cmp eax, 3
	jne .Lbb5f9
	jmp .Lbb627
	lea rdi, [rip + aOfflineMenu]
	call shutdown_online_client_ce3d0
	jmp .Lbb5f9
	lea rsi, [rsp + 1200]
	lea rdi, [rsp + 480]
	mov edx, 24
	call sanitize_player_name_c1a70
	test eax, eax
	je .Lbb618
	vmovaps xmm0, xmmword ptr [rsp + 480]
	mov rax, qword ptr [rsp + 496]
	lea rdi, [rip + aVi2getherNickS]
	lea rsi, [rsp + 480]
	mov qword ptr [rip + online_client_data_4497868], rax
	xor eax, eax
	vmovups xmmword ptr [rip + data_4497858], xmm0
	call log_printf_7eef0
.Lbb5f9:
	xor edi, edi
	xor esi, esi
	jmp .Lbb622
.Lbb5ff:
	cmp byte ptr [rip + data_4497858], 0
	je .Lbb618
	cmp dword ptr [rip + online_session_status_v1003], 0
	je .Lbb627
	mov edi, 4294967288
	jmp .Lbb61d
.Lbb618:
	mov edi, 4294967287
.Lbb61d:
	mov esi, 3
.Lbb622:
	call finish_session_rejoin_c2420
.Lbb627:
	xor eax, eax
.Lbb629:
	mov byte ptr [rsp + rax + 784], 0
	inc rax
	cmp rax, 512
	jne .Lbb629
	xor eax, eax
.Lbb63e:
	mov byte ptr [rsp + rax + 3272], 0
	inc rax
	cmp rax, 512
	jne .Lbb63e
.Lbb651:
	mov rax, qword ptr [rip + online_box_read_at_v1003]
.Lbb658:
	cmp rax, qword ptr [rip + online_status_publish_at_v1003]
	jae .Lbb668
	mov qword ptr [rip + online_status_publish_at_v1003], rax
.Lbb668:
	movzx eax, byte ptr [rip + session_phase_v1003]
	cmp eax, 7
	ja .Lbbbc5
	mov ecx, 156
	bt ecx, eax
	jae .Lbbbc5
	cmp byte ptr [rip + online_client_data_4497be1], 0
	mov ecx, dword ptr [rip + is_online_connected_v1003]
	setne dl
	cmp ecx, 1
	sete sil
	or sil, dl
	jne .Lbbbcb
	test ecx, ecx
	je .Lbb706
	test byte ptr [rip + data_4497826], 8
	jne .Lbb706
	cmp al, 2
	jne .Lbb7f6
	movzx eax, word ptr [rip + online_client_data_4497b3e]
	vxorps xmm0, xmm0, xmm0
	mov ebx, 18
	mov r14d, 8
	vmovups ymmword ptr [rsp + 784], ymm0
	vmovups ymmword ptr [rsp + 804], ymm0
	inc eax
	mov word ptr [rip + online_client_data_4497b3e], ax
	mov word ptr [rsp + 784], ax
	mov eax, dword ptr [rip + online_client_data_4497bf8]
	mov dword ptr [rsp + 788], eax
	jmp .Lbb9cd
.Lbb706:
	mov rdi, r12
	vzeroupper
	call open_online_connection_ce470
	test eax, eax
	je .Lbbbc5
	mov ebx, eax
	mov eax, eax
	lea rcx, [rip + online_client_pointer_a39750]
	lea rdi, [rip + aVi2getherServe]
	mov rsi, qword ptr [rcx + 8*rax]
	xor eax, eax
	call log_printf_7eef0
	mov dword ptr [rip + is_online_connected_v1003], 0
	mov eax, dword ptr [rip + online_session_status_v1003]
	and eax, -3
	cmp eax, 1
	jne .Lbb7be
	mov r14, qword ptr [rip + memset_ptr]
	lea rdi, [rip + session_member_slots_v1003]
	mov edx, 2048
	xor esi, esi
	call r14
	lea rdi, [rip + session_member_table_v1003]
	mov edx, 2064
	xor esi, esi
	mov dword ptr [rip + session_member_count_v1003], 0
	call r14
	mov dword ptr [rip + has_roster_sequence_v1003], 0
	mov qword ptr [rip + own_session_member_id_v1003], 0
	mov dword ptr [rip + roster_entry_count_v1003], 0
	mov dword ptr [rip + session_player_counts_v1003], 0
	mov word ptr [rip + session_voice_state_v1003], 0
	mov qword ptr [rip + online_session_status_v1003], 0
.Lbb7be:
	cmp byte ptr [rip + session_phase_v1003], 0
	je .Lbb7df
	neg ebx
	mov esi, 1
	mov edi, ebx
	call finish_session_rejoin_c2420
	call close_online_connection_c7dd0
	jmp .Lbbbc5
.Lbb7df:
	mov byte ptr [rip + data_4497836], bl
	mov byte ptr [rip + data_4497856], 1
	call close_online_connection_c7dd0
	jmp .Lbbbc5
.Lbb7f6:
	cmp dword ptr [rip + is_logged_in_v1003], 0
	je .Lbb836
	movzx ecx, word ptr [rip + published_session_id_v1003]
	cmp cx, word ptr [rip + online_session_id_v1003]
	jne .Lbbbc5
	cmp dword ptr [rip + data_4ef4af8], 0
	jne .Lbbbc5
	cmp dword ptr [rip + account_request_length_v1003], 0
	je .Lbb836
	cmp byte ptr [rip + account_request_type_v1003], 34
	je .Lbbbc5
.Lbb836:
	movzx ecx, word ptr [rip + online_client_data_4497b3e]
	vxorps xmm0, xmm0, xmm0
	xor edx, edx
	lea rdi, [rsp + 796]
	vmovups ymmword ptr [rsp + 784], ymm0
	vmovups ymmword ptr [rsp + 804], ymm0
	vmovups xmm0, xmmword ptr [rip + data_4497858]
	inc ecx
	cmp al, 4
	mov word ptr [rip + online_client_data_4497b3e], cx
	sete dl
	mov word ptr [rsp + 784], cx
	lea rcx, [rsp + 792]
	mov esi, dword ptr [rip + online_client_data_4497bf8]
	cmovne rdi, rcx
	mov dword ptr [rsp + 4*rdx + 788], esi
	mov rsi, qword ptr [rip + online_client_data_4497868]
	vmovups xmmword ptr [rdi], xmm0
	mov qword ptr [rdi + 16], rsi
	cmp al, 7
	jne .Lbb8e3
	lea rdi, [rip + session_member_table_v1003]
	mov edx, 2064
	xor esi, esi
	mov qword ptr [rip + online_session_status_v1003], 1
	mov dword ptr [rip + has_roster_sequence_v1003], 0
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov ebx, 28
	mov r14d, 32
	jmp .Lbb9cd
.Lbb8e3:
	vmovups xmm0, xmmword ptr [rip + session_descriptor_v1003]
	xor ecx, ecx
	cmp al, 4
	sete cl
	vmovups xmmword ptr [rsp + 4*rcx + 816], xmm0
	cmp al, 3
	jne .Lbb952
	movzx eax, word ptr [rip + session_extra_flags_v1003]
	movzx ecx, byte ptr [rip + voice_mode_bits_v1003]
	lea rdi, [rip + session_member_table_v1003]
	mov edx, 2064
	xor esi, esi
	mov qword ptr [rip + online_session_status_v1003], 1
	mov dword ptr [rip + has_roster_sequence_v1003], 0
	and cl, 7
	mov word ptr [rsp + 786], ax
	mov byte ptr [rsp + 832], cl
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov ebx, 20
	jmp .Lbb9c7
.Lbb952:
	cmp al, 4
	jne .Lbb996
	mov eax, dword ptr [rip + session_identifier_v1003]
	lea rdi, [rip + session_member_table_v1003]
	mov edx, 2064
	xor esi, esi
	mov qword ptr [rip + online_session_status_v1003], 1
	mov dword ptr [rip + has_roster_sequence_v1003], 0
	mov dword ptr [rsp + 788], eax
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov ebx, 21
	jmp .Lbb9c7
.Lbb996:
	lea rdi, [rip + session_member_table_v1003]
	mov edx, 2064
	xor esi, esi
	mov qword ptr [rip + online_session_status_v1003], 1
	mov dword ptr [rip + has_roster_sequence_v1003], 0
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov ebx, 28
.Lbb9c7:
	mov r14d, 52
.Lbb9cd:
	lea r15, [rip + online_client_short_4497b98]
	lea rax, [r12 + 500]
	mov edx, r14d
	lea rsi, [rsp + 784]
	mov byte ptr [rip + online_client_data_4497be1], 1
	mov byte ptr [rip + session_state_code_v1003], bl
	mov dword ptr [rip + session_request_state_v1003], r14d
	mov dword ptr [rip + online_client_data_4497bd4], 5
	mov rdi, r15
	mov qword ptr [rip + session_retry_at_v1003], rax
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov edi, ebx
	mov rsi, r15
	mov edx, r14d
	call send_encrypted_packet_cec90
	mov byte ptr [rsp + 784], 0
	mov byte ptr [rsp + 785], 0
	mov byte ptr [rsp + 786], 0
	mov byte ptr [rsp + 787], 0
	mov byte ptr [rsp + 788], 0
	mov byte ptr [rsp + 789], 0
	mov byte ptr [rsp + 790], 0
	mov byte ptr [rsp + 791], 0
	mov byte ptr [rsp + 792], 0
	mov byte ptr [rsp + 793], 0
	mov byte ptr [rsp + 794], 0
	mov byte ptr [rsp + 795], 0
	mov byte ptr [rsp + 796], 0
	mov byte ptr [rsp + 797], 0
	mov byte ptr [rsp + 798], 0
	mov byte ptr [rsp + 799], 0
	mov byte ptr [rsp + 800], 0
	mov byte ptr [rsp + 801], 0
	mov byte ptr [rsp + 802], 0
	mov byte ptr [rsp + 803], 0
	mov byte ptr [rsp + 804], 0
	mov byte ptr [rsp + 805], 0
	mov byte ptr [rsp + 806], 0
	mov byte ptr [rsp + 807], 0
	mov byte ptr [rsp + 808], 0
	mov byte ptr [rsp + 809], 0
	mov byte ptr [rsp + 810], 0
	mov byte ptr [rsp + 811], 0
	mov byte ptr [rsp + 812], 0
	mov byte ptr [rsp + 813], 0
	mov byte ptr [rsp + 814], 0
	mov byte ptr [rsp + 815], 0
	mov byte ptr [rsp + 816], 0
	mov byte ptr [rsp + 817], 0
	mov byte ptr [rsp + 818], 0
	mov byte ptr [rsp + 819], 0
	mov byte ptr [rsp + 820], 0
	mov byte ptr [rsp + 821], 0
	mov byte ptr [rsp + 822], 0
	mov byte ptr [rsp + 823], 0
	mov byte ptr [rsp + 824], 0
	mov byte ptr [rsp + 825], 0
	mov byte ptr [rsp + 826], 0
	mov byte ptr [rsp + 827], 0
	mov byte ptr [rsp + 828], 0
	mov byte ptr [rsp + 829], 0
	mov byte ptr [rsp + 830], 0
	mov byte ptr [rsp + 831], 0
	mov byte ptr [rsp + 832], 0
	mov byte ptr [rsp + 833], 0
	mov byte ptr [rsp + 834], 0
	mov byte ptr [rsp + 835], 0
.Lbbbc5:
	mov ecx, dword ptr [rip + is_online_connected_v1003]
.Lbbbcb:
	cmp ecx, 1
	jne .Lbbf89
	cmp r12, qword ptr [rip + online_next_connect_at_v1003]
	jae .Lbbc09
	cmp byte ptr [rip + online_server_index_v1003], 3
	jne .Lbbe0c
	cmp dword ptr [rip + is_tunnel_thread_started_v1003], 0
	je .Lbbe0c
	mov eax, dword ptr [rip + tunnel_active_generation_v1003]
	cmp eax, dword ptr [rip + tunnel_generation_v1003]
	jne .Lbbe0c
.Lbbc09:
	movzx eax, byte ptr [rip + online_server_index_v1003]
	lea rbx, [rip + pointer_a396d0]
	mov ecx, eax
	shl ecx, 4
	movzx ecx, byte ptr [rcx + rbx + 8]
	cmp dword ptr [rip + online_send_sequence_v1003], ecx
	jge .Lbbc50
	cmp al, 3
	jne .Lbbd6d
	cmp dword ptr [rip + is_tunnel_thread_started_v1003], 0
	je .Lbbd6d
	mov eax, dword ptr [rip + tunnel_active_generation_v1003]
	cmp eax, dword ptr [rip + tunnel_generation_v1003]
	jne .Lbbd6d
.Lbbc50:
	mov rdi, r12
	vzeroupper
	call send_connect_request_ceaa0
	test eax, eax
	jne .Lbbe0c
	lea rdi, [rip + aVi2getherServe]
	lea rsi, [rip + aServer]
	xor eax, eax
	call log_printf_7eef0
	mov dword ptr [rip + is_online_connected_v1003], 0
	mov eax, dword ptr [rip + online_session_status_v1003]
	and eax, -3
	cmp eax, 1
	jne .Lbbcfe
	mov rbx, qword ptr [rip + memset_ptr]
	lea rdi, [rip + session_member_slots_v1003]
	mov edx, 2048
	xor esi, esi
	call rbx
	lea rdi, [rip + session_member_table_v1003]
	mov edx, 2064
	xor esi, esi
	mov dword ptr [rip + session_member_count_v1003], 0
	call rbx
	mov dword ptr [rip + has_roster_sequence_v1003], 0
	mov qword ptr [rip + own_session_member_id_v1003], 0
	mov dword ptr [rip + roster_entry_count_v1003], 0
	mov dword ptr [rip + session_player_counts_v1003], 0
	mov word ptr [rip + session_voice_state_v1003], 0
	mov qword ptr [rip + online_session_status_v1003], 0
.Lbbcfe:
	cmp byte ptr [rip + session_phase_v1003], 0
	je .Lbbec1
	cmp qword ptr [rip + rejoin_deadline_at_v1003], 0
	je .Lbbed4
	lea rsi, [rsp + 784]
	mov edi, 4
	mov word ptr [rip + session_phase_v1003], 0
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rsp + 784], 1000
	mulx rcx, rcx, qword ptr [rsp + 792]
	shr rcx, 18
	lea rax, [rax + rcx + 2000]
	mov qword ptr [rip + rejoin_next_try_at_v1003], rax
	jmp .Lbbf77
.Lbbd6d:
	mov ecx, dword ptr [rip + online_client_data_4497b60]
	mov eax, dword ptr [rip + online_client_data_4497b64]
	test ecx, ecx
	setne dl
	cmp eax, 3
	setge sil
	and sil, dl
	cmp sil, 1
	jne .Lbbda6
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rip + online_connect_packet_tail_v1003], xmm0
	mov dword ptr [rip + online_client_data_4497b60], 0
	jmp .Lbbdae
.Lbbda6:
	test ecx, ecx
	je .Lbbdae
	inc eax
	jmp .Lbbdb0
.Lbbdae:
	xor eax, eax
.Lbbdb0:
	mov dword ptr [rip + online_client_data_4497b64], eax
	movzx eax, byte ptr [rip + online_server_index_v1003]
	cmp rax, 3
	jne .Lbbe39
.Lbbdc3:
	inc dword ptr [rip + online_send_sequence_v1003]
	lea rsi, [rip + online_connect_packet_v1003]
	lea r8, [rip + online_server_address_v1003]
	mov edx, 96
	xor ecx, ecx
	mov r9d, 16
	movzx eax, byte ptr [rip + online_server_index_v1003]
	shl eax, 4
	movzx eax, word ptr [rax + rbx + 10]
	add rax, r12
	mov qword ptr [rip + online_next_connect_at_v1003], rax
	mov edi, dword ptr [rip + online_server_socket_v1003]
	vzeroupper
	call qword ptr [rip + sendto_ptr]
.Lbbe0c:
	cmp dword ptr [rip + is_online_connected_v1003], 1
	jne .Lbbf89
.Lbbe19:
	mov rax, qword ptr [rip + online_next_connect_at_v1003]
	cmp rax, qword ptr [rip + online_status_publish_at_v1003]
	jae .Lbbf89
	mov qword ptr [rip + online_status_publish_at_v1003], rax
	jmp .Lbbf89
.Lbbe39:
	shl eax, 4
	movzx eax, byte ptr [rax + rbx + 8]
	shr eax
	cmp dword ptr [rip + online_send_sequence_v1003], eax
	jne .Lbbdc3
	cmp dword ptr [rip + online_client_data_4497b5c], 0
	jne .Lbbdc3
	lea rsi, [rip + a1571805931]
	lea rdx, [rsp + 784]
	mov edi, 2
	vzeroupper
	call qword ptr [rip + __inet_pton_ptr]
	cmp eax, 1
	jne .Lbbdc3
	mov eax, dword ptr [rsp + 784]
	cmp eax, dword ptr [rip + connect_reply_server_value_v1003]
	je .Lbbdc3
	movzx edi, byte ptr [rip + online_server_index_v1003]
	mov dword ptr [rip + connect_reply_server_value_v1003], eax
	call start_server_transport_c1cc0
	lea rdi, [rip + aVi2getherNoAns]
	xor eax, eax
	mov qword ptr [rip + online_connect_sent_at_v1003], r12
	call log_printf_7eef0
	jmp .Lbbdc3
.Lbbec1:
	mov byte ptr [rip + data_4497836], 1
	mov byte ptr [rip + data_4497856], 2
	jmp .Lbbf77
.Lbbed4:
	cmp dword ptr [rip + data_4497830], 1
	jne .Lbbf77
	mov dword ptr [rip + data_4497830], 4294967295
	mov byte ptr [rip + data_4497836], 1
	mov byte ptr [rip + data_4497856], 2
	mov byte ptr [rip + session_descriptor_v1003], 0
	mov byte ptr [rip + data_4497be5], 0
	mov byte ptr [rip + data_4497be6], 0
	mov byte ptr [rip + data_4497be7], 0
	mov byte ptr [rip + data_4497be8], 0
	mov byte ptr [rip + data_4497be9], 0
	mov byte ptr [rip + data_4497bea], 0
	mov byte ptr [rip + data_4497beb], 0
	mov byte ptr [rip + data_4497bec], 0
	mov byte ptr [rip + data_4497bed], 0
	mov byte ptr [rip + data_4497bee], 0
	mov byte ptr [rip + data_4497bef], 0
	mov byte ptr [rip + data_4497bf0], 0
	mov byte ptr [rip + data_4497bf1], 0
	mov byte ptr [rip + data_4497bf2], 0
	mov byte ptr [rip + data_4497bf3], 0
	mov byte ptr [rip + online_client_data_4497be1], 0
	mov byte ptr [rip + session_phase_v1003], 0
.Lbbf77:
	call close_online_connection_c7dd0
	cmp dword ptr [rip + is_online_connected_v1003], 1
	je .Lbbe19
.Lbbf89:
	mov edx, dword ptr [rip + session_request_state_v1003]
	test edx, edx
	je .Lbc212
	cmp r12, qword ptr [rip + session_retry_at_v1003]
	jb .Lbc212
	mov eax, dword ptr [rip + online_client_data_4497bd4]
	test eax, eax
	jle .Lbbfe0
	dec eax
	lea rcx, [r12 + 500]
	lea rsi, [rip + online_client_short_4497b98]
	mov dword ptr [rip + online_client_data_4497bd4], eax
	mov qword ptr [rip + session_retry_at_v1003], rcx
	movzx edi, byte ptr [rip + session_state_code_v1003]
	vzeroupper
	call send_encrypted_packet_cec90
	jmp .Lbc20c
.Lbbfe0:
	movzx ebx, byte ptr [rip + session_state_code_v1003]
	mov dword ptr [rip + session_request_state_v1003], 0
	mov byte ptr [rip + online_client_short_4497b98], 0
	mov byte ptr [rip + online_client_data_4497b99], 0
	mov byte ptr [rip + online_client_short_4497b9a], 0
	mov byte ptr [rip + online_client_data_4497b9b], 0
	mov byte ptr [rip + online_client_byte_4497b9c], 0
	mov byte ptr [rip + online_client_byte_4497b9d], 0
	mov byte ptr [rip + online_client_byte_4497b9e], 0
	mov byte ptr [rip + online_client_byte_4497b9f], 0
	mov byte ptr [rip + online_client_byte_4497ba0], 0
	mov byte ptr [rip + online_client_byte_4497ba1], 0
	mov byte ptr [rip + online_client_byte_4497ba2], 0
	mov byte ptr [rip + online_client_byte_4497ba3], 0
	mov byte ptr [rip + online_client_byte_4497ba4], 0
	mov byte ptr [rip + online_client_byte_4497ba5], 0
	mov byte ptr [rip + online_client_byte_4497ba6], 0
	mov byte ptr [rip + online_client_byte_4497ba7], 0
	mov byte ptr [rip + online_client_byte_4497ba8], 0
	mov byte ptr [rip + online_client_byte_4497ba9], 0
	mov byte ptr [rip + online_client_byte_4497baa], 0
	mov byte ptr [rip + online_client_byte_4497bab], 0
	mov byte ptr [rip + online_client_byte_4497bac], 0
	mov byte ptr [rip + online_client_byte_4497bad], 0
	mov byte ptr [rip + online_client_byte_4497bae], 0
	mov byte ptr [rip + online_client_byte_4497baf], 0
	mov byte ptr [rip + online_client_byte_4497bb0], 0
	mov byte ptr [rip + online_client_byte_4497bb1], 0
	mov byte ptr [rip + online_client_byte_4497bb2], 0
	mov byte ptr [rip + online_client_byte_4497bb3], 0
	mov byte ptr [rip + online_client_byte_4497bb4], 0
	mov byte ptr [rip + online_client_byte_4497bb5], 0
	mov byte ptr [rip + online_client_byte_4497bb6], 0
	mov byte ptr [rip + online_client_byte_4497bb7], 0
	mov byte ptr [rip + online_client_byte_4497bb8], 0
	mov byte ptr [rip + online_client_byte_4497bb9], 0
	mov byte ptr [rip + online_client_byte_4497bba], 0
	mov byte ptr [rip + online_client_byte_4497bbb], 0
	mov byte ptr [rip + online_client_byte_4497bbc], 0
	mov byte ptr [rip + online_client_byte_4497bbd], 0
	mov byte ptr [rip + online_client_byte_4497bbe], 0
	mov byte ptr [rip + online_client_byte_4497bbf], 0
	mov byte ptr [rip + online_client_byte_4497bc0], 0
	mov byte ptr [rip + online_client_byte_4497bc1], 0
	mov byte ptr [rip + online_client_byte_4497bc2], 0
	mov byte ptr [rip + online_client_byte_4497bc3], 0
	mov byte ptr [rip + online_client_byte_4497bc4], 0
	mov byte ptr [rip + online_client_byte_4497bc5], 0
	mov byte ptr [rip + online_client_byte_4497bc6], 0
	mov byte ptr [rip + online_client_byte_4497bc7], 0
	mov byte ptr [rip + online_client_byte_4497bc8], 0
	mov byte ptr [rip + online_client_byte_4497bc9], 0
	mov byte ptr [rip + online_client_byte_4497bca], 0
	mov byte ptr [rip + online_client_byte_4497bcb], 0
	mov eax, dword ptr [rip + online_session_status_v1003]
	and eax, -3
	cmp eax, 1
	jne .Lbc2cf
	mov r14, qword ptr [rip + memset_ptr]
	lea rdi, [rip + session_member_slots_v1003]
	mov edx, 2048
	xor esi, esi
	vzeroupper
	call r14
	lea rdi, [rip + session_member_table_v1003]
	mov edx, 2064
	xor esi, esi
	mov dword ptr [rip + session_member_count_v1003], 0
	call r14
	mov dword ptr [rip + has_roster_sequence_v1003], 0
	mov qword ptr [rip + own_session_member_id_v1003], 0
	mov dword ptr [rip + roster_entry_count_v1003], 0
	mov dword ptr [rip + session_player_counts_v1003], 0
	mov word ptr [rip + session_voice_state_v1003], 0
	mov qword ptr [rip + online_session_status_v1003], 0
	cmp bl, 23
	jne .Lbc2d8
.Lbc1eb:
	cmp byte ptr [rip + session_phase_v1003], 0
	je .Lbc20c
.Lbc1f4:
	xor edi, edi
	cmp bl, 23
	mov esi, 3
	setne dil
	neg edi
	vzeroupper
	call finish_session_rejoin_c2420
.Lbc20c:
	mov edx, dword ptr [rip + session_request_state_v1003]
.Lbc212:
	test edx, edx
	je .Lbc22d
	mov rax, qword ptr [rip + session_retry_at_v1003]
	cmp rax, qword ptr [rip + online_status_publish_at_v1003]
	jae .Lbc22d
	mov qword ptr [rip + online_status_publish_at_v1003], rax
.Lbc22d:
	cmp dword ptr [rip + online_session_status_v1003], 1
	jne .Lbc3b9
	cmp dword ptr [rip + data_4497c0c], 0
	je .Lbc3b9
	mov rax, r12
	sub rax, qword ptr [rip + online_client_long_4497c18]
	cmp rax, 6001
	jb .Lbc3b9
	cmp qword ptr [rip + rejoin_deadline_at_v1003], 0
	je .Lbc302
	cmp byte ptr [rip + session_phase_v1003], 0
	je .Lbc302
	lea rsi, [rsp + 784]
	mov edi, 4
	mov word ptr [rip + session_phase_v1003], 0
	vzeroupper
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rsp + 784], 1000
	mulx rcx, rcx, qword ptr [rsp + 792]
	shr rcx, 18
	lea rax, [rax + rcx + 2000]
	mov qword ptr [rip + rejoin_next_try_at_v1003], rax
	jmp .Lbc3a5
.Lbc2cf:
	cmp bl, 23
	je .Lbc1eb
.Lbc2d8:
	lea rdi, [rip + aVi2getherServe]
	lea rsi, [rip + aServer]
	xor eax, eax
	vzeroupper
	call log_printf_7eef0
	cmp byte ptr [rip + session_phase_v1003], 0
	jne .Lbc1f4
	jmp .Lbc20c
.Lbc302:
	cmp dword ptr [rip + data_4497830], 1
	jne .Lbc3a5
	mov dword ptr [rip + data_4497830], 4294967295
	mov byte ptr [rip + data_4497836], 1
	mov byte ptr [rip + data_4497856], 4
	mov byte ptr [rip + session_descriptor_v1003], 0
	mov byte ptr [rip + data_4497be5], 0
	mov byte ptr [rip + data_4497be6], 0
	mov byte ptr [rip + data_4497be7], 0
	mov byte ptr [rip + data_4497be8], 0
	mov byte ptr [rip + data_4497be9], 0
	mov byte ptr [rip + data_4497bea], 0
	mov byte ptr [rip + data_4497beb], 0
	mov byte ptr [rip + data_4497bec], 0
	mov byte ptr [rip + data_4497bed], 0
	mov byte ptr [rip + data_4497bee], 0
	mov byte ptr [rip + data_4497bef], 0
	mov byte ptr [rip + data_4497bf0], 0
	mov byte ptr [rip + data_4497bf1], 0
	mov byte ptr [rip + data_4497bf2], 0
	mov byte ptr [rip + data_4497bf3], 0
	mov byte ptr [rip + online_client_data_4497be1], 0
	mov byte ptr [rip + session_phase_v1003], 0
.Lbc3a5:
	lea rdi, [rip + aNoRosterFromTh]
	xor esi, esi
	mov rdx, r12
	vzeroupper
	call leave_online_session_c1010
.Lbc3b9:
	cmp dword ptr [rip + is_online_connected_v1003], 2
	jne .Lbc618
	mov rax, qword ptr [rip + online_next_keepalive_at_v1003]
	cmp r12, rax
	jb .Lbc481
	cmp dword ptr [rip + has_roster_sequence_v1003], 0
	mov byte ptr [rsp + 795], 0
	mov word ptr [rsp + 793], 0
	mov dword ptr [rsp + 784], r12d
	je .Lbc402
	movzx eax, word ptr [rip + last_roster_sequence_v1003]
	jmp .Lbc404
.Lbc402:
	xor eax, eax
.Lbc404:
	cmp dword ptr [rip + online_session_status_v1003], 2
	movzx esi, word ptr [rip + online_ping_ms_v1003]
	mov word ptr [rsp + 788], ax
	mov edi, 16
	sete dl
	cmp word ptr [rip + online_client_data_449784c], 2
	mov word ptr [rsp + 790], si
	lea rsi, [rsp + 784]
	sete cl
	add cl, cl
	or cl, dl
	mov edx, 12
	mov byte ptr [rsp + 792], cl
	vzeroupper
	call send_encrypted_packet_cec90
	mov eax, dword ptr [rip + online_session_status_v1003]
	mov ecx, 5000
	mov edx, 2000
	test eax, eax
	cmove rdx, rcx
	cmp eax, 2
	mov eax, 500
	cmovne rax, rdx
	add rax, r12
	mov qword ptr [rip + online_next_keepalive_at_v1003], rax
.Lbc481:
	cmp rax, qword ptr [rip + online_status_publish_at_v1003]
	jae .Lbc491
	mov qword ptr [rip + online_status_publish_at_v1003], rax
.Lbc491:
	mov rbx, r12
	sub rbx, qword ptr [rip + online_last_receive_at_v1003]
	mov eax, dword ptr [rip + online_session_status_v1003]
	cmp eax, 2
	sete cl
	cmp rbx, 20001
	setae dl
	and dl, cl
	cmp dl, 1
	jne .Lbc4d4
	lea rdi, [rip + aTheConnectionI]
	mov esi, 1
	mov rdx, r12
	vzeroupper
	call begin_session_rejoin_c1f30
	jmp .Lbc618
.Lbc4d4:
	cmp eax, 2
	jne .Lbc5cc
	cmp rbx, 6001
	jb .Lbc5cc
	cmp r12, qword ptr [rip + online_client_long_4497b90]
	jb .Lbc5cc
	cmp byte ptr [rip + online_socket_error_count_v1003], 0
	movzx eax, byte ptr [rip + online_server_index_v1003]
	jne .Lbc51d
	vmovups xmm0, xmmword ptr [rip + online_server_address_v1003]
	vmovups xmmword ptr [rip + online_client_data_4497a64], xmm0
	mov byte ptr [rip + online_socket_error_count_v1003], al
.Lbc51d:
	movzx r14d, al
	mov r15d, 2863311531
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lbc530:
	mov eax, r14d
	movzx ecx, byte ptr [rip + online_server_index_v1003]
	imul rax, r15
	shr rax, 33
	lea eax, [rax + 2*rax]
	neg eax
	lea r14d, [r14 + rax + 1]
	cmp r14d, ecx
	je .Lbc560
	mov edi, r14d
	vzeroupper
	call start_server_transport_c1cc0
	test eax, eax
	je .Lbc530
.Lbc560:
	or byte ptr [rip + data_4497826], 8
	lea rax, [r12 + 3000]
	lea rcx, [r12 + 5000]
	cmp r14d, 3
	lea rdi, [rip + aVi2getherNoAns_0]
	cmove rax, rcx
	shr rbx, 3
	lea rcx, [rip + pointer_a396d0]
	mov qword ptr [rip + online_client_long_4497b90], rax
	mov rdx, rbx
	movabs rax, 2361183241434822607
	mov qword ptr [rip + online_next_keepalive_at_v1003], r12
	mulx rsi, rsi, rax
	mov eax, r14d
	shl rax, 4
	mov rdx, qword ptr [rax + rcx]
	xor eax, eax
	shr rsi, 4
	vzeroupper
	call log_printf_7eef0
	jmp .Lbc618
.Lbc5cc:
	test eax, eax
	sete al
	cmp byte ptr [rip + session_phase_v1003], 0
	sete cl
	and cl, al
	cmp rbx, 15001
	setae al
	and al, cl
	cmp al, 1
	jne .Lbc618
	lea rdi, [rip + aVi2getherServe]
	lea rsi, [rip + aServer]
	xor eax, eax
	mov byte ptr [rip + data_4497836], 1
	mov byte ptr [rip + data_4497856], 2
	vzeroupper
	call log_printf_7eef0
	call close_online_connection_c7dd0
.Lbc618:
	mov rax, qword ptr [rip + rejoin_deadline_at_v1003]
	test rax, rax
	je .Lbc72a
	cmp byte ptr [rip + session_phase_v1003], 0
	jne .Lbc72a
	cmp r12, rax
	jae .Lbc684
	mov rax, qword ptr [rip + rejoin_next_try_at_v1003]
	cmp r12, rax
	jb .Lbcda9
	cmp dword ptr [rip + online_session_status_v1003], 3
	je .Lbcda9
	movzx eax, byte ptr [rip + online_client_byte_4497c48]
	mov byte ptr [rip + session_phase_v1003], al
	mov byte ptr [rip + online_client_data_4497be1], 0
	cmp r12, qword ptr [rip + online_status_publish_at_v1003]
	jae .Lbc72a
	mov qword ptr [rip + online_status_publish_at_v1003], r12
	jmp .Lbc72a
.Lbc684:
	and byte ptr [rip + data_4497826], -33
	lea rdi, [rip + aVi2getherNoWay]
	mov esi, 60
	xor eax, eax
	mov qword ptr [rip + rejoin_deadline_at_v1003], 0
	mov byte ptr [rip + session_descriptor_v1003], 0
	mov byte ptr [rip + data_4497be5], 0
	mov byte ptr [rip + data_4497be6], 0
	mov byte ptr [rip + data_4497be7], 0
	mov byte ptr [rip + data_4497be8], 0
	mov byte ptr [rip + data_4497be9], 0
	mov byte ptr [rip + data_4497bea], 0
	mov byte ptr [rip + data_4497beb], 0
	mov byte ptr [rip + data_4497bec], 0
	mov byte ptr [rip + data_4497bed], 0
	mov byte ptr [rip + data_4497bee], 0
	mov byte ptr [rip + data_4497bef], 0
	mov byte ptr [rip + data_4497bf0], 0
	mov byte ptr [rip + data_4497bf1], 0
	mov byte ptr [rip + data_4497bf2], 0
	mov byte ptr [rip + data_4497bf3], 0
	mov byte ptr [rip + data_4497836], 1
	mov byte ptr [rip + data_4497856], 2
	vzeroupper
	call log_printf_7eef0
.Lbc72a:
	movzx r12d, byte ptr [rip + data_4497c33]
	movzx eax, byte ptr [rip + own_roster_id_v1003]
	mov r13d, dword ptr [rip + online_session_status_v1003]
	mov r14d, dword ptr [rip + online_client_data_4497bf8]
	mov ebx, dword ptr [rip + is_online_connected_v1003]
	mov r15, qword ptr [rip + online_box_address_v1003]
	lea rsi, [rsp + 784]
	mov edi, 4
	vmovd xmm0, r12d
	mov dword ptr [rsp + 184], eax
	mov eax, r12d
	shr al, 2
	vpinsrb xmm0, xmm0, eax, 1
	vpinsrb xmm0, xmm0, byte ptr [rip + is_voice_chat_enabled_v1003], 2
	vmovdqa xmmword ptr [rsp + 240], xmm0
	vzeroupper
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rsp + 792]
	imul rax, qword ptr [rsp + 784], 1000000
	movabs rcx, 2361183241434822607
	shr rdx, 3
	mulx rcx, rcx, rcx
	vmovdqa xmm0, xmmword ptr [rsp + 240]
	shr rcx, 4
	add rcx, rax
	mov eax, r12d
	shr al, 3
	mov qword ptr [rsp + 208], rcx
	mov ecx, r12d
	shr r12b, 5
	shr cl, 4
	and r12b, 1
	and cl, 1
	vpinsrb xmm0, xmm0, eax, 3
	vpand xmm0, xmm0, xmmword ptr [rip + online_client_block_ab9580]
	vmovd dword ptr [rip + realtime_room_flags_v1003], xmm0
	mov byte ptr [rip + online_client_byte_4ef6261], cl
	mov byte ptr [rip + is_realtime_room_owner_v1003], r12b
	mov eax, dword ptr [rip + clock_sample_table_v1003]
	cmp r13d, 2
	jne .Lbcd00
	cmp r14d, 860313164
	jne .Lbcd00
	cmp ebx, 2
	jne .Lbcd00
	test eax, eax
	je .Lbcd94
	cmp dword ptr [rip + data_4ef6254], 4
	jne .Lbcd94
	mov rax, qword ptr [rip + realtime_last_packet_at_v1003]
	mov r12, qword ptr [rsp + 208]
	cmp rax, -1
	jne .Lbc865
	mov rax, qword ptr [rip + online_client_long_4ef63e8]
.Lbc865:
	mov rdx, r12
	xor ecx, ecx
	sub rdx, rax
	cmovae rcx, rdx
	cmp rcx, 12000000
	jbe .Lbcca7
.Lbc87e:
	mov r13, qword ptr [rip + memset_ptr]
	movabs rax, 4294967297
	lea rdi, [rip + realtime_player_table_v1003]
	mov edx, 2561
	xor esi, esi
	mov qword ptr [rip + clock_sample_table_v1003], rax
	mov word ptr [rip + realtime_session_state_v1003], 0
	mov byte ptr [rip + byte_4f52d78], 0
	mov byte ptr [rip + byte_4f54198], 0
	mov byte ptr [rip + byte_4f555b8], 0
	mov byte ptr [rip + byte_4f569d8], 0
	mov byte ptr [rip + byte_4f57df8], 0
	mov byte ptr [rip + byte_4f59218], 0
	mov byte ptr [rip + byte_4f5a638], 0
	mov byte ptr [rip + byte_4f5ba58], 0
	mov byte ptr [rip + byte_4f5ce78], 0
	mov byte ptr [rip + byte_4f5e298], 0
	mov byte ptr [rip + byte_4f5f6b8], 0
	mov byte ptr [rip + byte_4f60ad8], 0
	mov byte ptr [rip + byte_4f61ef8], 0
	mov byte ptr [rip + byte_4f63318], 0
	mov byte ptr [rip + byte_4f64738], 0
	mov byte ptr [rip + byte_4f65b58], 0
	mov byte ptr [rip + byte_4f66f78], 0
	mov byte ptr [rip + byte_4f68398], 0
	mov byte ptr [rip + byte_4f697b8], 0
	mov byte ptr [rip + byte_4f6abd8], 0
	mov byte ptr [rip + byte_4f6bff8], 0
	mov byte ptr [rip + byte_4f6d418], 0
	mov byte ptr [rip + byte_4f6e838], 0
	mov byte ptr [rip + byte_4f6fc58], 0
	mov byte ptr [rip + byte_4f71078], 0
	mov byte ptr [rip + byte_4f72498], 0
	mov byte ptr [rip + byte_4f738b8], 0
	mov byte ptr [rip + byte_4f74cd8], 0
	mov byte ptr [rip + byte_4f760f8], 0
	mov byte ptr [rip + byte_4f77518], 0
	mov byte ptr [rip + byte_4f78938], 0
	call r13
	xor eax, eax
	cmp byte ptr [rip + realtime_marker_count_v1003], 0
	vpcmpeqd xmm0, xmm0, xmm0
	lea rbx, [rip + byte_4f50f40]
	lea rcx, [rip + src]
	lea rdx, [rip + aS]
	mov esi, 24
	mov rdi, rbx
	setne al
	or dword ptr [rip + has_realtime_markers_v1003], eax
	cmp byte ptr [rip + data_4497858], 0
	mov byte ptr [rip + realtime_marker_count_v1003], 0
	mov dword ptr [rip + is_realtime_room_active_v1003], 0
	mov byte ptr [rip + online_page_notice_kind_v1003], 0
	mov dword ptr [rip + int_4f7ad9c], 0
	mov dword ptr [rip + realtime_pending_notice_count_v1003], 0
	mov qword ptr [rip + long_4f86930], -1
	mov dword ptr [rip + online_client_int_4f7a7a4], 4294967295
	vmovdqu xmmword ptr [rip + block_4f7a380], xmm0
	lea rax, [rip + data_4497858]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rip + online_client_long_4f7a390], -1
	mov qword ptr [rip + online_client_long_4f88970], 0
	vmovdqu xmmword ptr [rip + online_client_block_4f88980], xmm0
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rsp + 784], ymm0
	vmovdqu ymmword ptr [rsp + 816], ymm0
	vmovdqu ymmword ptr [rsp + 848], ymm0
	vmovdqu ymmword ptr [rsp + 880], ymm0
	cmovne rcx, rax
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	movzx r14d, al
	lea rdi, [rsp + 784]
	mov rsi, rbx
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	lea rdi, [rip + online_client_data_4ef62e8]
	mov edx, 371800
	xor esi, esi
	mov dword ptr [rsp + 874], 0
	mov word ptr [rsp + 878], 99
	call r13
	vmovups ymm0, ymmword ptr [rsp + 784]
	vmovups ymm1, ymmword ptr [rsp + 816]
	vmovups ymm2, ymmword ptr [rsp + 848]
	vmovups ymm3, ymmword ptr [rsp + 880]
	lea rdi, [rip + long_4ef63d0]
	mov edx, 2088
	mov esi, 255
	mov byte ptr [rip + realtime_room_name_length_v1003], r14b
	mov byte ptr [rip + byte_4ef6269], 0
	vmovups ymmword ptr [rip + block_4ef626a], ymm0
	vmovups ymmword ptr [rip + online_client_block_4ef628a], ymm1
	vmovups ymmword ptr [rip + online_client_block_4ef62aa], ymm2
	vmovups ymmword ptr [rip + block_4ef62ca], ymm3
	vzeroupper
	call r13
	lea rax, [rip + send_packet_type_42_d0430]
	lea rcx, [rip + handle_realtime_server_event_d0440]
	lea rdi, [rip + realtime_send_context_v1003]
	mov edx, 341200
	xor esi, esi
	mov qword ptr [rip + realtime_send_function_v1003], rax
	mov qword ptr [rip + realtime_receive_reply_v1003], rcx
	call r13
	vmovdqa ymm0, ymmword ptr [rip + block_aea840]
	vmovaps ymm3, ymmword ptr [rip + block_aeb420]
	mov dword ptr [rip + realtime_acknowledge_base_v1003], 4294967295
	vmovaps ymm4, ymmword ptr [rip + block_aebe00]
	vmovaps xmm1, xmmword ptr [rip + block_ab8b70]
	vmovapd xmm2, xmmword ptr [rip + block_ab9590]
	mov edx, dword ptr [rsp + 184]
	lea rdi, [rip + aRvConnectingAs]
	mov rsi, rbx
	xor eax, eax
	vmovdqu ymmword ptr [rip + block_4ef83c4], ymm0
	vmovups ymmword ptr [rip + block_4ef83e4], ymm3
	vmovaps ymm3, ymmword ptr [rip + block_ae8aa0]
	vmovups ymmword ptr [rip + block_4ef8404], ymm4
	vmovaps ymm4, ymmword ptr [rip + block_ae9980]
	vmovups ymmword ptr [rip + block_4ef8424], ymm3
	vmovaps ymm3, ymmword ptr [rip + block_ae9100]
	vmovups ymmword ptr [rip + block_4ef8444], ymm4
	vmovaps ymm4, ymmword ptr [rip + block_aea280]
	vmovups ymmword ptr [rip + block_4ef8464], ymm3
	vmovaps ymm3, ymmword ptr [rip + block_aeb100]
	vmovups ymmword ptr [rip + block_4ef8484], ymm4
	vmovaps ymm4, ymmword ptr [rip + block_aecb80]
	vmovups ymmword ptr [rip + block_4ef84a4], ymm3
	vmovaps ymm3, ymmword ptr [rip + block_aeb440]
	vmovups ymmword ptr [rip + block_4ef84c4], ymm4
	vmovaps ymm4, ymmword ptr [rip + block_aeb460]
	vmovups ymmword ptr [rip + block_4ef84e4], ymm3
	vmovaps ymm3, ymmword ptr [rip + block_aea860]
	vmovups ymmword ptr [rip + block_4ef8504], ymm4
	vmovaps ymm4, ymmword ptr [rip + block_aec0c0]
	vmovups ymmword ptr [rip + block_4ef8524], ymm3
	vmovaps ymm3, ymmword ptr [rip + block_ae99a0]
	vmovups ymmword ptr [rip + block_4ef8544], ymm4
	vmovapd ymm4, ymmword ptr [rip + block_aec860]
	vmovups ymmword ptr [rip + block_4ef8564], ymm3
	vmovapd ymm3, ymmword ptr [rip + block_ae8dc0]
	vmovupd ymmword ptr [rip + block_4ef8584], ymm4
	vmovupd ymmword ptr [rip + block_4ef85a4], ymm3
	vmovups xmmword ptr [rip + block_4ef85c4], xmm1
	vmovapd xmm1, xmmword ptr [rip + block_ab7080]
	vmovupd xmmword ptr [rip + block_4ef85d4], xmm2
	vmovupd xmmword ptr [rip + block_4ef85e4], xmm1
	mov word ptr [rip + reliable_queue_free_count_v1003], 280
	vzeroupper
	call log_printf_7eef0
.Lbcca7:
	mov rdi, r15
	call locate_realtime_box_cedc0
	mov dword ptr [rsp + 300], eax
	test eax, eax
	je .Lbcf52
	cmp dword ptr [rip + has_realtime_warning_v1003], 0
	jne .Lbcf52
	cmp byte ptr [rip + is_game_code_locked_v1003], 0
	je .Lbcdce
	lea rdi, [rip + aRvPrologueChec]
	xor eax, eax
	mov qword ptr [rip + online_client_long_4f8b318], 1023
	mov dword ptr [rip + has_realtime_warning_v1003], 1
	call log_printf_7eef0
	jmp .Lbcf52
.Lbcd00:
	test eax, eax
	je .Lbcd10
	lea rdi, [rip + aLeftTheSession]
	call leave_realtime_session_c9080
.Lbcd10:
	mov rdi, r15
	call locate_realtime_box_cedc0
	mov rbx, qword ptr [rsp + 224]
	mov rdi, qword ptr [rsp + 208]
	test eax, eax
	je .Lbf42d
	cmp byte ptr [rip + online_client_byte_4f88fe8], 0
	je .Lbf42d
	call publish_realtime_room_info_cf140
	call publish_realtime_players_cf3e0
	mov byte ptr [rip + online_page_notice_kind_v1003], 0
	cmp dword ptr [rip + online_client_int_4f8b208], 0
	je .Lbcd8a
	lea rsi, [rip + online_client_data_4497ec4]
	lea rdx, [rip + online_client_data_4f89cf8]
	mov edi, 4096
	mov ecx, 5392
	call write_menu_versioned_block_d0110
	test eax, eax
	jne .Lbcd8a
	xor eax, eax
	cmp byte ptr [rip + online_page_notice_kind_v1003], 0
	setne al
	mov dword ptr [rip + online_client_int_4f8b208], eax
.Lbcd8a:
	call flush_events_to_menu_cf680
	jmp .Lbf42d
.Lbcd94:
	mov r12, qword ptr [rsp + 208]
	test eax, eax
	jne .Lbcca7
	jmp .Lbc87e
.Lbcda9:
	lea rcx, [r12 + 100]
	cmp r12, rax
	cmovbe rcx, rax
	cmp rcx, qword ptr [rip + online_status_publish_at_v1003]
	jae .Lbc72a
	mov qword ptr [rip + online_status_publish_at_v1003], rcx
	jmp .Lbc72a
.Lbcdce:
	mov r12d, 1023
	lea rbx, [rip + online_client_data_a39800]
	xor r15d, r15d
	xor r13d, r13d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lbcdf0:
	mov r14, qword ptr [r15 + rbx]
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov byte ptr [rsp + 3272], 0
	add rsi, r14
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lbce30
	mov rdi, rsi
	lea rsi, [rsp + 784]
	mov edx, 16
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .Lbce63
	jmp .Lbce4c
	.byte 0x0f,0x1f,0x40,0x00
.Lbce30:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 784]
	mov ecx, 16
	call read_game_memory_81670
	test eax, eax
	jne .Lbce63
.Lbce4c:
	vmovdqa xmm0, xmmword ptr [rsp + 784]
	vpxor xmm0, xmm0, xmmword ptr [r15 + rbx + 9]
	vptest xmm0, xmm0
	je .Lbceaa
.Lbce63:
	movzx r14d, byte ptr [r15 + rbx + 8]
	bt r12, r14
	jae .Lbce85
	mov rsi, qword ptr [r15 + rbx + 32]
	lea rdi, [rip + aRvMappedTitleD]
	mov edx, r14d
	xor eax, eax
	call log_printf_7eef0
.Lbce85:
	mov eax, 1
	inc r13d
	shlx rax, rax, r14
	andn r12, rax, r12
.Lbce97:
	add r15, 40
	cmp r15, 2960
	jne .Lbcdf0
	jmp .Lbcf20
.Lbceaa:
	movzx eax, byte ptr [r15 + rbx + 25]
	test rax, rax
	je .Lbce97
	add r14, rax
	add r14, qword ptr [rip + game_image_base_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lbcee5
	mov rdi, r14
	lea rsi, [rsp + 3272]
	mov edx, 1
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .Lbce63
	jmp .Lbcf08
.Lbcee5:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r14
	lea rdx, [rsp + 3272]
	mov ecx, 1
	call read_game_memory_81670
	test eax, eax
	jne .Lbce63
.Lbcf08:
	movzx eax, byte ptr [rsp + 3272]
	cmp al, byte ptr [r15 + rbx + 26]
	jne .Lbce63
	jmp .Lbce97
.Lbcf20:
	lea rdi, [rip + aRvPrologueChec_0]
	mov esi, 74
	mov edx, r13d
	mov rcx, r12
	xor eax, eax
	mov qword ptr [rip + online_client_long_4f8b318], r12
	mov dword ptr [rip + has_realtime_warning_v1003], 1
	call log_printf_7eef0
	mov r12, qword ptr [rsp + 208]
.Lbcf52:
	mov qword ptr [rip + reliable_queue_extra_v1003], r12
	mov rcx, qword ptr [rip + online_client_long_4ef63e8]
	cmp rcx, -1
	jne .Lbcf70
	mov rcx, r12
	mov qword ptr [rip + online_client_long_4ef63e8], r12
.Lbcf70:
	mov eax, dword ptr [rip + realtime_leave_state_v1003]
	cmp eax, 1
	ja .Lbd0ce
	mov rdx, qword ptr [rip + realtime_last_packet_at_v1003]
	mov rsi, r12
	cmp rdx, -1
	cmovne rcx, rdx
	xor edx, edx
	sub rsi, rcx
	cmovae rdx, rsi
	cmp rdx, 10000001
	jb .Lbd000
	mov dword ptr [rip + realtime_leave_state_v1003], 3
	vpxor xmm0, xmm0, xmm0
	mov rax, qword ptr [rip + realtime_receive_reply_v1003]
	vmovdqu ymmword ptr [rsp + 784], ymm0
	vmovdqu ymmword ptr [rsp + 832], ymm0
	vmovdqu ymmword ptr [rsp + 816], ymm0
	mov dword ptr [rsp + 784], 6
	test rax, rax
	je .Lbd0ce
	mov rdi, qword ptr [rip + realtime_send_context_v1003]
	lea rsi, [rsp + 784]
	vzeroupper
	call rax
	jmp .Lbd0ce
.Lbd000:
	test eax, eax
	je .Lbd098
	mov rcx, qword ptr [rip + long_4ef63d8]
	mov rdx, r12
	xor eax, eax
	sub rdx, rcx
	cmovae rax, rdx
	cmp rcx, -1
	je .Lbd02d
	cmp rax, 400000
	jb .Lbd0ce
.Lbd02d:
	lea rdi, [rip + keepalive_packet_buffer_v1003]
	mov edx, 13464
	xor esi, esi
	mov qword ptr [rip + long_4ef63d8], r12
	call qword ptr [rip + memset_ptr]
	mov byte ptr [rip + data_4f4a184], 7
	mov qword ptr [rip + realtime_join_name_v1003], r12
	call build_keepalive_packet_c94f0
	lea rdi, [rip + realtime_send_buffer_v1003]
	lea rdx, [rsp + 784]
	mov esi, 1172
	call build_realtime_packet_c9790
	test eax, eax
	js .Lbd0c7
	mov rcx, qword ptr [rip + realtime_send_function_v1003]
	test rcx, rcx
	je .Lbd0ce
	mov rdi, qword ptr [rip + realtime_send_context_v1003]
	lea rsi, [rip + realtime_send_buffer_v1003]
	mov edx, eax
	call rcx
	jmp .Lbd0ce
.Lbd098:
	mov rcx, qword ptr [rip + long_4ef63d0]
	mov rdx, r12
	xor eax, eax
	sub rdx, rcx
	cmovae rax, rdx
	cmp rcx, -1
	je .Lbd0b9
	cmp rax, 500000
	jb .Lbd0ce
.Lbd0b9:
	mov qword ptr [rip + long_4ef63d0], r12
	call send_realtime_join_packet_cd3c0
	jmp .Lbd0ce
.Lbd0c7:
	inc qword ptr [rip + realtime_change_count_v1003]
.Lbd0ce:
	movzx edx, byte ptr [rip + clock_sample_count_v1003]
	test edx, edx
	je .Lbd138
	movzx edi, byte ptr [rip + clock_sample_index_v1003]
	lea rsi, [rip + clock_sample_table_v1003]
	mov eax, edi
	shl eax, 4
	mov rcx, qword ptr [rax + rsi + 343720]
	mov rax, qword ptr [rax + rsi + 343728]
	cmp edx, 1
	jne .Lbd80f
.Lbd105:
	cmp dword ptr [rip + is_realtime_room_active_v1003], 0
	je .Lbd120
	cmp rax, qword ptr [rip + online_client_long_4f7a378]
	jne .Lbd120
	cmp rcx, qword ptr [rip + realtime_traffic_totals_v1003]
	je .Lbd138
.Lbd120:
	mov qword ptr [rip + realtime_traffic_totals_v1003], rcx
	mov qword ptr [rip + online_client_long_4f7a378], rax
	mov dword ptr [rip + is_realtime_room_active_v1003], 1
.Lbd138:
	mov eax, dword ptr [rip + realtime_leave_state_v1003]
	mov ecx, dword ptr [rip + data_4ef6254]
	xor eax, 1
	xor ecx, 2
	or ecx, eax
	sete byte ptr [rsp + 240]
	cmp dword ptr [rsp + 300], 0
	je .Lbd7ea
	lea rsi, [rip + online_client_data_4f7a7a8]
	mov edi, 512
	mov edx, 256
	vzeroupper
	call read_menu_versioned_block_d2ca0
	mov ecx, 0
	mov dword ptr [rsp + 192], 0
	test eax, eax
	js .Lbd195
	mov ecx, dword ptr [rip + is_position_display_enabled_v1003]
.Lbd195:
	mov rsi, qword ptr [rip + realtime_box_range_v1003]
	cmp eax, 1
	mov dword ptr [rsp + 216], 0
	cmove ecx, eax
	mov dword ptr [rip + is_position_display_enabled_v1003], ecx
	test rsi, rsi
	je .Lbd928
	mov r14d, dword ptr [rip + online_client_data_4497eac]
	mov r13d, dword ptr [rip + online_client_data_4497ea8]
	lea rbx, [rip + realtime_box_range_v1003]
	mov dword ptr [rsp + 216], 0
	mov dword ptr [rsp + 192], 0
	jmp .Lbd20b
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lbd1f0:
	mov r12, qword ptr [rsp + 208]
	mov r14d, r13d
.Lbd1fb:
	mov rsi, qword ptr [rip + realtime_box_range_v1003]
	test rsi, rsi
	je .Lbd928
.Lbd20b:
	cmp r14d, r13d
	jne .Lbd35f
	add rsi, 132992
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lbd247
	mov rdi, rsi
	lea rsi, [rsp + 784]
	mov edx, 4
	xor ecx, ecx
	vzeroupper
	call copy_game_memory_direct_944a0
	test eax, eax
	je .Lbd26a
	jmp .Lbd870
.Lbd247:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 784]
	mov ecx, 4
	vzeroupper
	call read_game_memory_81670
	test eax, eax
	jne .Lbd870
.Lbd26a:
	mov ecx, dword ptr [rsp + 784]
	test ecx, 4294934535
	jne .Lbd86a
	sub ecx, r14d
	je .Lbd870
	mov rax, qword ptr [rip + realtime_box_range_v1003]
	mov edx, r14d
	lea rsi, [rdx + rax + 133120]
	mov eax, dword ptr [rip + is_direct_memory_access_enabled_v1003]
	lea rdx, [rdx + rbx + 72]
	jbe .Lbd2b1
	test eax, eax
	je .Lbd2d5
	mov rdi, rsi
	mov rsi, rdx
	jmp .Lbd31d
.Lbd2b1:
	mov ecx, 32768
	sub ecx, r14d
	test eax, eax
	je .Lbd2dd
	mov rdi, rsi
	mov rsi, rdx
	mov edx, ecx
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	je .Lbd2f0
	jmp .Lbd870
.Lbd2d5:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	jmp .Lbd33c
.Lbd2dd:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	call read_game_memory_81670
	test eax, eax
	jne .Lbd870
.Lbd2f0:
	mov ecx, dword ptr [rsp + 784]
	test ecx, ecx
	je .Lbd349
	mov rsi, qword ptr [rip + realtime_box_range_v1003]
	mov eax, 133120
	add rsi, rax
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lbd32f
	mov rdi, rsi
	lea rsi, [rip + online_client_short_4497ed8]
.Lbd31d:
	mov edx, ecx
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	je .Lbd349
	jmp .Lbd870
.Lbd32f:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + online_client_short_4497ed8]
.Lbd33c:
	call read_game_memory_81670
	test eax, eax
	jne .Lbd870
.Lbd349:
	mov r13d, dword ptr [rsp + 784]
	mov dword ptr [rip + online_client_data_4497ea8], r13d
	mov r14d, dword ptr [rip + online_client_data_4497eac]
.Lbd35f:
	mov eax, r14d
	or eax, r13d
	test eax, 4294934535
	jne .Lbd853
	cmp r13d, r14d
	je .Lbd1f0
	mov ecx, r14d
	movzx eax, word ptr [rcx + rbx + 72]
	mov edx, dword ptr [rcx + rbx + 75]
	movzx esi, byte ptr [rcx + rbx + 79]
	movzx r15d, byte ptr [rcx + rbx + 74]
	mov dword ptr [rsp + 784], edx
	mov byte ptr [rsp + 788], sil
	test r15b, r15b
	je .Lbd3bc
	lea rsi, [rcx + rbx + 72]
	cmp r13d, r14d
	mov ecx, r13d
	mov edx, 32768
	mov r12d, r14d
	cmovbe ecx, edx
	jmp .Lbd435
.Lbd3bc:
	cmp r13d, r14d
	ja .Lbd853
	mov ecx, 32768
	movzx eax, ax
	sub ecx, r14d
	cmp ecx, eax
	jne .Lbd853
	mov dword ptr [rip + online_client_data_4497eac], 0
	test r13b, 7
	jne .Lbd853
	test r13d, r13d
	je .Lbd1f0
	mov ecx, dword ptr [rip + online_client_int_4497edb]
	movzx eax, word ptr [rip + online_client_short_4497ed8]
	movzx r15d, byte ptr [rip + online_client_byte_4497eda]
	xor r12d, r12d
	lea rsi, [rip + online_client_short_4497ed8]
	mov dword ptr [rsp + 784], ecx
	movzx ecx, byte ptr [rip + online_client_byte_4497edf]
	mov byte ptr [rsp + 788], cl
	mov ecx, r13d
	test r15b, r15b
	je .Lbd853
.Lbd435:
	lea edx, [rax - 817]
	cmp dx, 64727
	jb .Lbd853
	movzx edx, ax
	sub ecx, r12d
	lea r14d, [rdx + 7]
	and r14d, -8
	cmp r14d, ecx
	ja .Lbd853
	mov edi, dword ptr [rsp + 784]
	movzx ecx, byte ptr [rsp + 788]
	mov word ptr [rip + online_client_short_51ded38], ax
	mov byte ptr [rip + online_client_byte_51ded3a], r15b
	add rsi, 8
	add edx, -8
	mov dword ptr [rip + online_client_int_51ded3b], edi
	lea rdi, [rip + online_client_block_51ded40]
	mov byte ptr [rip + online_client_byte_51ded3f], cl
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	add r14d, r12d
	mov eax, 0
	lea rdi, [rip + online_client_short_51ded38]
	mov esi, 2
	cmp r14d, 32768
	cmove r14d, eax
	mov dword ptr [rip + online_client_data_4497eac], r14d
	call is_menu_record_size_valid_d02e0
	test eax, eax
	jne .Lbd4df
	inc dword ptr [rip + realtime_box_sequence_v1003]
	mov r12, qword ptr [rsp + 208]
	jmp .Lbd1fb
.Lbd4df:
	mov r12, qword ptr [rsp + 208]
	movzx eax, r15b
	add eax, -6
	cmp eax, 16
	ja .Lbd5ef
	lea rcx, [rip + jpt_BD505]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov ecx, dword ptr [rsp + 216]
	cmp ecx, 255
	jg .Lbd7d2
	vmovdqu ymm0, ymmword ptr [rip + online_client_block_51ded40]
	movsxd rax, ecx
	inc ecx
	lea rdx, [rip + online_client_data_51df070]
	mov dword ptr [rsp + 216], ecx
	mov rcx, qword ptr [rip + online_client_long_51ded60]
	lea rax, [rax + 4*rax]
	mov qword ptr [rdx + 8*rax + 32], rcx
	vmovdqu ymmword ptr [rdx + 8*rax], ymm0
	jmp .Lbd1fb
	mov edx, 516
	lea rdi, [rip + online_client_byte_4f7a39c]
	lea rsi, [rip + online_client_block_51ded40]
	call qword ptr [rip + memcpy_ptr]
	mov dword ptr [rip + online_client_int_4f7a398], 1
	jmp .Lbd1fb
	mov ecx, dword ptr [rsp + 192]
	cmp ecx, 255
	jg .Lbd7de
	mov esi, dword ptr [rip + online_client_block_51ded40]
	movsxd rax, ecx
	inc ecx
	lea rdx, [rip + online_client_data_51e1870]
	mov dword ptr [rsp + 192], ecx
	mov dword ptr [rdx + 4*rax], esi
	jmp .Lbd1fb
	movzx eax, byte ptr [rip + online_client_data_51ded4c]
	lea rdi, [rip + menu_event_ring_header_v1003]
	mov esi, 22
	lea rdx, [rip + match_record_type_and_slot_cc480]
	lea rcx, [rsp + 656]
	mov r8d, 1
	mov byte ptr [rsp + 656], 0
	mov byte ptr [rsp + 657], al
	call drain_shared_ring_cbec0
	movzx r15d, byte ptr [rip + online_client_byte_51ded3a]
.Lbd5ef:
	movzx eax, byte ptr [rip + online_client_block_51ded40]
	cmp r15b, 24
	sete cl
	test al, al
	setns dl
	and dl, cl
	cmp dl, 1
	jne .Lbd646
	lea rdi, [rip + menu_event_ring_header_v1003]
	mov esi, 24
	lea rdx, [rip + match_record_type_and_index_cc4a0]
	lea rcx, [rsp + 480]
	mov r8d, 1
	mov byte ptr [rsp + 480], 0
	mov byte ptr [rsp + 481], al
	call drain_shared_ring_cbec0
	movzx r15d, byte ptr [rip + online_client_byte_51ded3a]
.Lbd646:
	movzx esi, r15b
	lea rax, [rip + menu_event_ring_header_v1003]
	cmp dword ptr [rax + 4*rsi + 16], 1024
	jb .Lbd67f
	lea rdi, [rip + menu_event_ring_header_v1003]
	xor edx, edx
	xor ecx, ecx
	mov r8d, 1
	call drain_shared_ring_cbec0
	inc dword ptr [rip + online_client_int_35f94f4]
	movzx r15d, byte ptr [rip + online_client_byte_51ded3a]
.Lbd67f:
	movzx r13d, word ptr [rip + online_client_short_51ded38]
	lea edx, [r13 - 8]
	mov word ptr [rsp + 784], r13w
	mov byte ptr [rsp + 786], r15b
	mov byte ptr [rsp + 787], 0
	mov dword ptr [rsp + 788], 0
	cmp edx, 808
	ja .Lbee20
	mov r14d, dword ptr [rip + menu_event_ring_header_v1003]
	mov eax, dword ptr [rip + menu_event_read_position_v1003]
	add r13d, 7
	and r13d, -8
	mov ecx, r14d
	sub ecx, eax
	add ecx, dword ptr [rip + online_client_data_35f94f0]
	cmp ecx, r13d
	jb .Lbee20
	lea edi, [r14 - 1]
	lea rsi, [rsp + 784]
	mov qword ptr [rsp + 184], rdx
	and edi, eax
	mov eax, 8
	sub r14d, edi
	cmp r14d, 8
	cmovae r14d, eax
	add rdi, qword ptr [rip + menu_event_ring_data_v1003]
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	mov rdi, qword ptr [rip + menu_event_ring_data_v1003]
	mov edx, 8
	lea rsi, [rsp + r14 + 784]
	sub edx, r14d
	call qword ptr [rip + memcpy_ptr]
	mov eax, dword ptr [rip + menu_event_read_position_v1003]
	mov r14d, dword ptr [rip + menu_event_ring_header_v1003]
	lea rsi, [rip + online_client_block_51ded40]
	add eax, 8
	lea edi, [r14 - 1]
	and edi, eax
	mov rax, qword ptr [rsp + 184]
	sub r14d, edi
	cmp r14d, eax
	cmovae r14d, eax
	add rdi, qword ptr [rip + menu_event_ring_data_v1003]
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	mov rdx, qword ptr [rsp + 184]
	mov rdi, qword ptr [rip + menu_event_ring_data_v1003]
	lea rax, [rip + online_client_short_51ded38]
	lea rsi, [r14 + rax + 8]
	sub edx, r14d
	call qword ptr [rip + memcpy_ptr]
	add dword ptr [rip + menu_event_read_position_v1003], r13d
	cmp r15b, 80
	movzx eax, r15b
	mov ecx, 0
	mov r14d, dword ptr [rip + online_client_data_4497eac]
	mov r13d, dword ptr [rip + online_client_data_4497ea8]
	cmovae eax, ecx
	lea rcx, [rip + menu_event_ring_header_v1003]
	movzx eax, al
	inc dword ptr [rcx + 4*rax + 16]
	jmp .Lbd1fb
.Lbd7d2:
	inc qword ptr [rip + realtime_byte_totals_v1003]
	jmp .Lbd1fb
.Lbd7de:
	inc qword ptr [rip + online_client_long_4f7ad80]
	jmp .Lbd1fb
.Lbd7ea:
	mov dword ptr [rip + is_position_display_enabled_v1003], 0
	mov dword ptr [rsp + 192], 0
	mov dword ptr [rsp + 216], 0
	jmp .Lbd928
.Lbd80f:
	dec edx
	inc edi
	jmp .Lbd82a
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lbd820:
	inc edi
	dec edx
	je .Lbd105
.Lbd82a:
	mov r8d, edi
	and r8d, 7
	shl r8d, 4
	mov r9, qword ptr [r8 + rsi + 343720]
	cmp r9, rcx
	jae .Lbd820
	lea rax, [r8 + rsi + 343720]
	mov rcx, r9
	mov rax, qword ptr [rax + 8]
	jmp .Lbd820
.Lbd853:
	inc dword ptr [rip + realtime_box_sequence_v1003]
	mov r12, qword ptr [rsp + 208]
	mov dword ptr [rip + online_client_data_4497eac], r13d
	jmp .Lbd870
.Lbd86a:
	inc dword ptr [rip + realtime_box_sequence_v1003]
.Lbd870:
	mov rbx, qword ptr [rip + realtime_box_range_v1003]
	test rbx, rbx
	je .Lbd928
	mov eax, dword ptr [rip + online_client_data_4497eac]
	cmp eax, dword ptr [rip + realtime_box_header_v1003]
	je .Lbd928
	add rbx, 133056
	mov esi, 4
	mov rdi, rbx
	vzeroupper
	call is_realtime_box_write_allowed_a1450
	test eax, eax
	je .Lbd8d1
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lbd8fe
	lea rsi, [rip + online_client_data_4497eac]
	mov rdi, rbx
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .Lbd918
.Lbd8d1:
	mov eax, dword ptr [rip + data_4497ed4]
	lea ecx, [rax + 1]
	mov dword ptr [rip + data_4497ed4], ecx
	test eax, eax
	jne .Lbd928
	lea rdi, [rip + aRvWriteRefused]
	mov esi, 133056
	mov edx, 4
	xor eax, eax
	call log_printf_7eef0
	jmp .Lbd928
.Lbd8fe:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + online_client_data_4497eac]
	mov rsi, rbx
	mov ecx, 4
	call write_game_memory_83b50
.Lbd918:
	test eax, eax
	jne .Lbd928
	mov eax, dword ptr [rip + online_client_data_4497eac]
	mov dword ptr [rip + realtime_box_header_v1003], eax
.Lbd928:
	cmp byte ptr [rip + online_client_data_4ef625c], 0
	mov edx, dword ptr [rip + is_position_display_enabled_v1003]
	je .Lbd94d
	test edx, edx
	sete al
	cmp byte ptr [rip + online_client_byte_4f7a7b0], 0
	setne cl
	or cl, al
	movzx eax, cl
	jmp .Lbd94f
.Lbd94d:
	xor eax, eax
.Lbd94f:
	test edx, edx
	mov dword ptr [rip + realtime_player_count_v1003], eax
	sete dl
	cmp byte ptr [rip + online_client_byte_4f7a7ac], 0
	movzx ecx, byte ptr [rip + online_client_byte_4f7a7af]
	sete sil
	or sil, dl
	cmp cl, -1
	sete dl
	or dl, sil
	jne .Lbda66
	mov rdx, qword ptr [rip + online_client_long_4f88970]
	test rdx, rdx
	je .Lbd99d
	mov rsi, r12
	sub rsi, rdx
	cmp rsi, 1000000
	jb .Lbda66
.Lbd99d:
	mov qword ptr [rip + online_client_long_4f88970], r12
	movzx esi, cl
	cmp cl, 6
	mov edx, 6
	cmovb edx, esi
	cmp dword ptr [rip + online_client_data_4f88988], 0
	je .Lbd9e6
	mov sil, 1
	cmp byte ptr [rip + online_client_byte_4f88990], dl
	jne .Lbd9ec
	test cl, cl
	mov rsi, r12
	setne dil
	sub rsi, qword ptr [rip + online_client_long_4f88978]
	cmp rsi, 10000000
	setae sil
	and sil, dil
	jmp .Lbd9ec
.Lbd9e6:
	test cl, cl
	setne sil
.Lbd9ec:
	mov rdi, qword ptr [rip + online_client_block_4f88980]
	test cl, cl
	sete r8b
	test rdi, rdi
	setne r9b
	and r9b, r8b
	cmp r9b, 1
	jne .Lbda1c
	mov r8, r12
	sub r8, rdi
	cmp r8, 2000000
	setae dil
	jmp .Lbda1e
.Lbda1c:
	xor edi, edi
.Lbda1e:
	or dil, sil
	test dil, 1
	je .Lbda66
	xor edi, edi
	test sil, sil
	mov esi, 0
	cmovne rsi, r12
	test cl, cl
	movabs rcx, 4294967297
	cmovne rsi, rdi
	mov qword ptr [rip + online_client_block_4f88980], rsi
	mov qword ptr [rip + online_client_data_4f88988], rcx
	mov byte ptr [rip + online_client_byte_4f88990], dl
	mov qword ptr [rip + online_client_long_4f88978], r12
	mov byte ptr [rip + online_client_byte_4f88991], dl
.Lbda66:
	mov rdx, r12
	movabs rcx, 2361183241434822607
	lea r11, [rip + clock_sample_table_v1003]
	shr rdx, 3
	mulx rcx, rcx, rcx
	xor edx, edx
	shr rcx, 4
	jmp .Lbda9d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lbda90:
	add rdx, 40
	cmp rdx, 2560
	je .Lbdac5
.Lbda9d:
	cmp byte ptr [rdx + r11 + 371980], 0
	je .Lbda90
	mov esi, ecx
	sub esi, dword ptr [rdx + r11 + 371988]
	cmp esi, 25000
	jb .Lbda90
	mov byte ptr [rdx + r11 + 371980], 0
	jmp .Lbda90
.Lbdac5:
	test eax, eax
	je .Lbdf85
	movzx eax, byte ptr [rip + realtime_session_state_v1003]
	test al, al
	setne bl
	cmp al, byte ptr [rip + realtime_local_slot_v1003]
	sete r14b
	cmp dword ptr [rip + int_4f7ad9c], 0
	sete al
	and al, byte ptr [rsp + 240]
	cmp al, 1
	jne .Lbdb45
	mov r15d, ebx
	lea rbx, [rsp + 784]
	mov edx, 816
	xor esi, esi
	mov rdi, rbx
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov rdi, rbx
	mov byte ptr [rsp + 784], 11
	mov byte ptr [rsp + 792], 1
	mov ebx, r15d
	call queue_reliable_event_d2b20
	xor ecx, ecx
	test eax, eax
	lea r11, [rip + clock_sample_table_v1003]
	sete cl
	mov dword ptr [rip + int_4f7ad9c], ecx
.Lbdb45:
	cmp dword ptr [rip + is_realtime_roster_changed_v1003], 0
	je .Lbdb77
	movzx esi, byte ptr [rip + realtime_local_slot_v1003]
	mov edi, 12
	xor edx, edx
	xor ecx, ecx
	vzeroupper
	call push_shared_ring_record_cc190
	lea r11, [rip + clock_sample_table_v1003]
	mov dword ptr [rip + is_realtime_roster_changed_v1003], 0
.Lbdb77:
	mov eax, dword ptr [rip + realtime_pending_notice_count_v1003]
	mov rsi, qword ptr [rip + realtime_box_range_v1003]
	and bl, r14b
	test eax, eax
	setg cl
	test rsi, rsi
	setne dl
	xor r14d, r14d
	and dl, cl
	cmp dl, 1
	jne .Lbe037
	lea r15, [rip + online_client_data_4f7adb8]
	xor r14d, r14d
	vxorpd xmm1, xmm1, xmm1
	mov byte ptr [rsp + 320], bl
.Lbdbb5:
	imul rax, r14, 2000
	mov qword ptr [rsp + 304], r14
	movzx ebx, byte ptr [rax + r11 + 543584]
	movzx r14d, byte ptr [rax + r11 + 543585]
	lea r12, [rax + r11 + 543576]
	mov r13d, ebx
	sub r13d, r14d
	jle .Lbdcc7
	mov rax, qword ptr [r12]
	movzx ecx, byte ptr [rip + realtime_local_slot_v1003]
	mov edx, r13d
	mov edi, r14d
	mov r8, r15
	xor r9d, r9d
	shl rdx, 4
	shl edi, 6
	lea rdx, [rdx + 4*rdx]
	.byte 0x0f,0x1f,0x40,0x00
.Lbdc10:
	movzx r10d, word ptr [r8 + rdi]
	vmovapd xmmword ptr [rsp + r9 + 784], xmm1
	mov qword ptr [rsp + r9 + 784], rax
	mov byte ptr [rsp + r9 + 792], cl
	vmovups xmm0, xmmword ptr [r8 + rdi + 8]
	mov word ptr [rsp + r9 + 800], r10w
	movzx r10d, byte ptr [r8 + rdi + 2]
	mov byte ptr [rsp + r9 + 802], r10b
	movzx r10d, byte ptr [r8 + rdi + 60]
	mov byte ptr [rsp + r9 + 803], r10b
	mov r10d, dword ptr [r8 + rdi + 4]
	mov dword ptr [rsp + r9 + 804], r10d
	vmovups xmmword ptr [rsp + r9 + 808], xmm0
	mov r10, qword ptr [r8 + rdi + 24]
	vmovdqu xmm0, xmmword ptr [r8 + rdi + 32]
	mov qword ptr [rsp + r9 + 824], r10
	mov r10d, dword ptr [r8 + rdi + 56]
	vmovdqu xmmword ptr [rsp + r9 + 832], xmm0
	mov dword ptr [rsp + r9 + 860], 0
	mov dword ptr [rsp + r9 + 856], r10d
	mov r10, qword ptr [r8 + rdi + 48]
	add r8, 64
	mov qword ptr [rsp + r9 + 848], r10
	add r9, 80
	cmp rdx, r9
	jne .Lbdc10
.Lbdcc7:
	mov eax, dword ptr [rip + online_client_data_4497eb4]
	mov edx, dword ptr [rip + online_client_data_4497eb8]
	mov qword ptr [rsp + 184], r13
	mov qword ptr [rsp + 264], r15
	mov qword ptr [rsp + 272], r12
	lea ecx, [rax + r13]
	sub ecx, edx
	cmp ecx, 512
	jbe .Lbdd24
	add rsi, 42560
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lbdd2a
	mov rdi, rsi
	lea rsi, [rip + online_client_data_4497eb8]
	mov edx, 4
	xor ecx, ecx
	vzeroupper
	call copy_game_memory_direct_944a0
	jmp .Lbdd44
.Lbdd24:
	mov ecx, eax
	sub ecx, edx
	jmp .Lbdd80
.Lbdd2a:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + online_client_data_4497eb8]
	mov ecx, 4
	vzeroupper
	call read_game_memory_81670
.Lbdd44:
	lea r11, [rip + clock_sample_table_v1003]
	vxorpd xmm1, xmm1, xmm1
	test eax, eax
	jne .Lbe019
	mov eax, dword ptr [rip + online_client_data_4497eb4]
	mov ecx, eax
	sub ecx, dword ptr [rip + online_client_data_4497eb8]
	cmp ecx, 512
	jbe .Lbdd80
.Lbdd6d:
	xor r12d, r12d
	jmp .Lbdf20
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lbdd80:
	xor r12d, r12d
	cmp bl, r14b
	je .Lbdf20
	cmp ecx, 511
	ja .Lbdf20
	mov rdx, qword ptr [rsp + 184]
	xor r12d, r12d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lbddb0:
	mov esi, 512
	sub edx, r12d
	and eax, 511
	mov r13d, 512
	mov r15, qword ptr [rip + realtime_box_range_v1003]
	sub esi, ecx
	cmp edx, esi
	cmovb esi, edx
	sub r13d, eax
	cmp esi, r13d
	cmovb r13d, esi
	shl eax, 4
	lea r14d, [rax + 4*rax]
	mov eax, r13d
	add r14, 42624
	shl eax, 4
	lea ebx, [rax + 4*rax]
	add r15, r14
	mov rdi, r15
	mov rsi, rbx
	vzeroupper
	call is_realtime_box_write_allowed_a1450
	test eax, eax
	je .Lbdfe5
	mov eax, r12d
	lea rax, [rax + 4*rax]
	shl rax, 4
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rdx, [rsp + rax + 784]
	je .Lbde40
	mov rsi, rdx
	mov rdi, r15
	mov edx, ebx
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .Lbde50
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lbde40:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r15
	mov ecx, ebx
	call write_game_memory_83b50
.Lbde50:
	lea r11, [rip + clock_sample_table_v1003]
	vxorpd xmm1, xmm1, xmm1
	test eax, eax
	jne .Lbe019
	mov eax, dword ptr [rip + online_client_data_4497eb4]
	mov rdx, qword ptr [rsp + 184]
	add r12d, r13d
	add eax, r13d
	mov dword ptr [rip + online_client_data_4497eb4], eax
	cmp r12d, edx
	jae .Lbde96
	mov ecx, eax
	sub ecx, dword ptr [rip + online_client_data_4497eb8]
	cmp ecx, 512
	jb .Lbddb0
.Lbde96:
	test r12d, r12d
	je .Lbdd6d
	mov rbx, qword ptr [rip + realtime_box_range_v1003]
	mov eax, 42496
	mov esi, 4
	add rbx, rax
	mov rdi, rbx
	call is_realtime_box_write_allowed_a1450
	test eax, eax
	je .Lbe87c
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lbdee7
	mov rdi, rbx
	lea rsi, [rip + online_client_data_4497eb4]
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .Lbdf01
.Lbdee7:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, rbx
	lea rdx, [rip + online_client_data_4497eb4]
	mov ecx, 4
	call write_game_memory_83b50
.Lbdf01:
	lea r11, [rip + clock_sample_table_v1003]
	vxorpd xmm1, xmm1, xmm1
	test r12d, r12d
	js .Lbe019
	test eax, eax
	jne .Lbe019
	nop dword ptr [rax]
.Lbdf20:
	mov rax, qword ptr [rsp + 272]
	add r12b, byte ptr [rax + 9]
	mov byte ptr [rax + 9], r12b
	cmp r12b, byte ptr [rax + 8]
	jb .Lbe019
	mov r14, qword ptr [rsp + 304]
	movsxd rax, dword ptr [rip + realtime_pending_notice_count_v1003]
	mov r12, qword ptr [rsp + 208]
	mov r15, qword ptr [rsp + 264]
	inc r14
	cmp r14, rax
	jge .Lbdf78
	mov rsi, qword ptr [rip + realtime_box_range_v1003]
	add r15, 2000
	test rsi, rsi
	jne .Lbdbb5
.Lbdf78:
	movzx ebx, byte ptr [rsp + 320]
	jmp .Lbe037
.Lbdf85:
	cmp dword ptr [rip + int_4f7ad9c], 0
	setne al
	and al, byte ptr [rsp + 240]
	cmp al, 1
	jne .Lbe5f7
	lea rbx, [rsp + 784]
	mov edx, 816
	xor esi, esi
	mov rdi, rbx
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov rdi, rbx
	mov byte ptr [rsp + 784], 11
	call queue_reliable_event_d2b20
	xor ecx, ecx
	test eax, eax
	setne cl
	mov dword ptr [rip + int_4f7ad9c], ecx
	mov dword ptr [rip + realtime_pending_notice_count_v1003], 0
	jmp .Lbe5f7
.Lbdfe5:
	mov eax, dword ptr [rip + data_4497ed4]
	lea r11, [rip + clock_sample_table_v1003]
	lea ecx, [rax + 1]
	mov dword ptr [rip + data_4497ed4], ecx
	test eax, eax
	jne .Lbe019
	lea rdi, [rip + aRvWriteRefused]
	mov rsi, r14
	mov edx, ebx
.Lbe00b:
	xor eax, eax
	call log_printf_7eef0
	lea r11, [rip + clock_sample_table_v1003]
.Lbe019:
	mov eax, dword ptr [rip + realtime_pending_notice_count_v1003]
	mov r12, qword ptr [rsp + 208]
	movzx ebx, byte ptr [rsp + 320]
	mov r14, qword ptr [rsp + 304]
.Lbe037:
	sub eax, r14d
	mov ecx, r14d
	lea rdi, [rip + data_4f7ada8]
	imul rcx, rcx, 2000
	cdqe
	imul rdx, rax, 2000
	lea rsi, [rcx + r11 + 543576]
	vzeroupper
	call qword ptr [rip + memmove_ptr]
	sub dword ptr [rip + realtime_pending_notice_count_v1003], r14d
	mov eax, ebx
	cmp byte ptr [rip + realtime_local_slot_v1003], 0
	not al
	setne cl
	and al, byte ptr [rsp + 240]
	and al, cl
	cmp al, 1
	jne .Lbe096
	mov edi, 14
	mov esi, 4
	call read_menu_event_ring_cfbf0
.Lbe096:
	and bl, byte ptr [rsp + 240]
	cmp bl, 1
	jne .Lbe5f7
	mov edi, 13
	mov esi, 8
	call read_menu_event_ring_cfbf0
	cdqe
	mov ebx, 100000
	add qword ptr [rip + online_client_long_4f88958], rax
	mov eax, 1000000
	test byte ptr [rip + realtime_event_kind_v1003], 2
	cmove rbx, rax
	mov rax, qword ptr [rip + long_4f86930]
	cmp rax, -1
	je .Lbe0fe
	cmp dword ptr [rsp + 300], 0
	je .Lbe5f7
	mov rcx, r12
	sub rcx, rax
	cmp rcx, rbx
	jae .Lbe10c
	jmp .Lbe5f7
.Lbe0fe:
	cmp dword ptr [rsp + 300], 0
	je .Lbe5f7
.Lbe10c:
	lea r13, [rip + online_client_data_51e1c70]
	mov edi, 19456
	mov edx, 22800
	mov rsi, r13
	call read_menu_versioned_block_d2ca0
	cmp eax, 1
	jne .Lbe5f7
	mov eax, dword ptr [rip + online_client_int_51e1c74]
	cmp eax, dword ptr [rip + online_client_int_4f86938]
	mov ecx, dword ptr [rip + online_client_int_51e1c78]
	setne dl
	test ecx, ecx
	setne sil
	and sil, dl
	cmp sil, 1
	jne .Lbe5f7
	cmp ecx, 356
	mov r9d, 356
	movabs rdx, 206158430304
	cmovb r9d, ecx
	mov rcx, qword ptr [rip + long_4f86930]
	mov qword ptr [rsp + 3272], rdx
	mov rdx, r12
	cmp rcx, -1
	je .Lbe19e
	mov rdx, r12
	lea esi, [rbx + rbx]
	sub rdx, rcx
	add rcx, rbx
	cmp rdx, rsi
	cmovae rcx, r12
	mov rdx, rcx
.Lbe19e:
	mov qword ptr [rip + long_4f86930], rdx
	mov dword ptr [rip + online_client_int_4f86938], eax
	vmovsd xmm1, qword ptr [rip + online_client_long_aeef60]
	vmovsd xmm2, qword ptr [rip + online_client_long_aef040]
	vmovsd xmm3, qword ptr [rip + online_client_long_aee9d0]
	vmovsd xmm4, qword ptr [rip + online_client_long_aeebc0]
	mov r9d, r9d
	lea r12, [rip + online_client_data_51e7580]
	vpxor xmm0, xmm0, xmm0
	movzx esi, byte ptr [rip + realtime_event_kind_v1003]
	mov eax, dword ptr [rip + online_client_int_4f8693c]
	mov qword ptr [rsp + 320], r9
	bt esi, 1
	mov dword ptr [rsp + 264], esi
	adc eax, 0
	xor r14d, r14d
	xor ebx, ebx
	mov dword ptr [rip + online_client_int_4f8693c], eax
	mov dword ptr [rsp + 304], eax
	and eax, 3
	movzx ecx, byte ptr [rip + online_page_notice_kind_v1003]
	mov r10d, dword ptr [rip + is_realtime_room_locked_v1003]
	mov dword ptr [rsp + 272], eax
	imul r8, rcx, 168
	mov qword ptr [rsp + 184], rcx
	xor ecx, ecx
	jmp .Lbe301
.Lbe23c:
	mov rdx, r14
	mov eax, 262
	shl rdx, 6
	movzx edx, byte ptr [rdx + r13 + 19]
	bextr edx, edx, eax
	mov edi, dword ptr [rsp + 4*rdx + 3272]
	lea r11d, [rdi - 1]
	mov dword ptr [rsp + 4*rdx + 3272], r11d
	test edi, edi
	jle .Lbe2f5
.Lbe26e:
	mov r11, r14
	movsxd r15, ebx
	inc ebx
	shl r11, 6
	movzx eax, word ptr [r11 + r13 + 16]
	shl r15, 6
	vmovups xmm5, xmmword ptr [r11 + r13 + 24]
	vmovdqu ymmword ptr [r15 + r12], ymm0
	movzx edi, byte ptr [r11 + r13 + 19]
	mov edx, dword ptr [r11 + r13 + 20]
	vmovdqu ymmword ptr [r15 + r12 + 32], ymm0
	mov word ptr [r15 + r12], ax
	movzx eax, byte ptr [r11 + r13 + 18]
	cmp al, 2
	cmovae eax, ecx
	mov byte ptr [r15 + r12 + 2], al
	mov byte ptr [r15 + r12 + 60], dil
	mov dword ptr [r15 + r12 + 4], edx
	vmovups xmmword ptr [r15 + r12 + 8], xmm5
	vmovupd xmm5, xmmword ptr [r11 + r13 + 48]
	mov rax, qword ptr [r11 + r13 + 40]
	mov edi, dword ptr [r11 + r13 + 72]
	mov rdx, qword ptr [r11 + r13 + 64]
	mov qword ptr [r15 + r12 + 24], rax
	vmovupd xmmword ptr [r15 + r12 + 32], xmm5
	mov dword ptr [r15 + r12 + 56], edi
	mov qword ptr [r15 + r12 + 48], rdx
.Lbe2f5:
	inc r14
	cmp r14, r9
	je .Lbe49f
.Lbe301:
	test r10d, r10d
	je .Lbe23c
	test sil, 2
	je .Lbe26e
	mov rdx, r14
	shl rdx, 6
	cmp byte ptr [rdx + r13 + 18], 0
	lea r15, [rdx + r13 + 16]
	jne .Lbe3c5
	movzx edi, word ptr [r15]
	lea rax, [rip + clock_sample_table_v1003]
	mov r9d, r10d
	mov esi, edi
	mov r11d, edi
	shr esi, 3
	and r11b, 7
	movzx ecx, byte ptr [rsi + rax + 591600]
	movzx eax, byte ptr [r15 + 3]
	mov edx, ecx
	mov r10d, ecx
	and al, 66
	bts edx, r11d
	btr r10d, r11d
	cmp al, 64
	lea rax, [rip + clock_sample_table_v1003]
	cmove r10d, edx
	mov byte ptr [rsi + rax + 591600], r10b
	mov r10d, r9d
	mov r9, qword ptr [rsp + 320]
	mov esi, dword ptr [rsp + 264]
	jne .Lbe3c5
	mov eax, 1
	shlx eax, eax, r11d
	test eax, ecx
	mov ecx, 0
	je .Lbe26e
	add edi, dword ptr [rsp + 304]
	imul eax, edi, 3435973837
	rorx eax, eax, 1
	cmp eax, 429496730
	jae .Lbe2f5
	jmp .Lbe26e
.Lbe3c5:
	vmovsd xmm6, qword ptr [r15 + 24]
	cmp byte ptr [rsp + 184], 0
	setne al
	vucomisd xmm1, xmm6
	setbe cl
	and cl, al
	cmp cl, 1
	mov ecx, 0
	jne .Lbe26e
	vmovsd xmm7, qword ptr [r15 + 8]
	vmovsd xmm8, qword ptr [r15 + 16]
	xor r15d, r15d
	vmovapd xmm5, xmm2
	lea rax, [rip + clock_sample_table_v1003]
	jmp .Lbe41c
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lbe410:
	add r15, 168
	cmp r8, r15
	je .Lbe467
.Lbe41c:
	cmp byte ptr [r15 + rax + 604856], 0
	je .Lbe410
	vmovsd xmm10, qword ptr [r15 + rax + 604904]
	vmovsd xmm9, qword ptr [r15 + rax + 604896]
	vmovsd xmm11, qword ptr [r15 + rax + 604912]
	vsubsd xmm10, xmm10, xmm8
	vsubsd xmm9, xmm9, xmm7
	vsubsd xmm11, xmm11, xmm6
	vmulsd xmm10, xmm10, xmm10
	vfmadd231sd xmm10, xmm9, xmm9
	vfmadd231sd xmm10, xmm11, xmm11
	vminsd xmm5, xmm10, xmm5
	jmp .Lbe410
.Lbe467:
	xor eax, eax
	cmp dword ptr [rsp + 272], 1
	sete al
	xor edx, edx
	test byte ptr [rsp + 304], 1
	sete dl
	vucomisd xmm3, xmm5
	cmovb edx, eax
	vucomisd xmm4, xmm5
	jae .Lbe26e
	test dl, dl
	je .Lbe2f5
	jmp .Lbe26e
.Lbe49f:
	cmp dword ptr [rip + realtime_leave_state_v1003], 1
	mov dword ptr [rsp + 184], ebx
	jne .Lbe5c9
	test r10d, r10d
	mov eax, 12
	mov ebx, 31
	cmove ebx, eax
	cmp dword ptr [rsp + 184], 0
	jle .Lbe5c9
	mov r15d, dword ptr [rsp + 184]
	mov eax, ebx
	xor r13d, r13d
	mov dword ptr [rsp + 304], ebx
	shl eax, 6
	mov qword ptr [rsp + 272], rax
	jmp .Lbe519
.Lbe4f2:
	inc qword ptr [rip + realtime_change_count_v1003]
.Lbe4f9:
	mov ebx, dword ptr [rsp + 304]
	add r12, qword ptr [rsp + 272]
	add r13d, ebx
	cmp dword ptr [rsp + 184], r13d
	jle .Lbe5c9
.Lbe519:
	mov edx, 13464
	lea rdi, [rip + keepalive_packet_buffer_v1003]
	xor esi, esi
	mov r14d, r15d
	vzeroupper
	call qword ptr [rip + memset_ptr]
	cmp dword ptr [rip + is_realtime_room_locked_v1003], 0
	mov rcx, qword ptr [rsp + 208]
	lea rdi, [rip + realtime_payload_length_v1003]
	mov rsi, r12
	setne al
	shl al, 2
	or al, 11
	sub r15d, ebx
	cmovge r14d, ebx
	mov byte ptr [rip + data_4f4a184], al
	mov qword ptr [rip + realtime_join_name_v1003], rcx
	mov byte ptr [rip + data_4f4bb20], r14b
	shl r14d, 6
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	call build_keepalive_packet_c94f0
	mov esi, 1172
	lea rdi, [rip + realtime_send_buffer_v1003]
	lea rdx, [rsp + 784]
	call build_realtime_packet_c9790
	test eax, eax
	js .Lbe4f2
	mov rcx, qword ptr [rip + realtime_send_function_v1003]
	test rcx, rcx
	je .Lbe4f9
	mov rdi, qword ptr [rip + realtime_send_context_v1003]
	lea rsi, [rip + realtime_send_buffer_v1003]
	mov edx, eax
	call rcx
	jmp .Lbe4f9
.Lbe5c9:
	vmovdqa xmm0, xmmword ptr [rip + block_ab7ce0]
	movsxd rax, dword ptr [rsp + 184]
	mov r12, qword ptr [rsp + 208]
	vpinsrq xmm0, xmm0, rax, 1
	vpaddq xmm0, xmm0, xmmword ptr [rip + online_client_block_4f88940]
	vmovdqu xmmword ptr [rip + online_client_block_4f88940], xmm0
.Lbe5f7:
	mov ecx, dword ptr [rip + realtime_player_count_v1003]
	movzx eax, byte ptr [rip + realtime_session_state_v1003]
	test ecx, ecx
	setne dl
	test al, al
	setne sil
	and sil, dl
	cmp sil, 1
	jne .Lbe623
	cmp al, byte ptr [rip + realtime_local_slot_v1003]
	sete bl
	jmp .Lbe625
.Lbe623:
	xor ebx, ebx
.Lbe625:
	cmp dword ptr [rip + online_client_int_35f9530], 0
	mov r15d, dword ptr [rsp + 216]
	je .Lbe672
	movzx edx, byte ptr [rip + realtime_local_slot_v1003]
	test ecx, ecx
	sete cl
	test dl, dl
	sete sil
	or sil, cl
	cmp dl, al
	sete al
	or al, sil
	cmp al, 1
	jne .Lbe672
	lea rdi, [rip + menu_event_ring_header_v1003]
	mov esi, 14
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	vzeroupper
	call drain_shared_ring_cbec0
.Lbe672:
	cmp dword ptr [rip + online_client_int_35f952c], 0
	sete al
	or al, bl
	test al, 1
	jne .Lbe69d
	lea rdi, [rip + menu_event_ring_header_v1003]
	mov esi, 13
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	vzeroupper
	call drain_shared_ring_cbec0
.Lbe69d:
	cmp byte ptr [rsp + 240], 0
	je .Lbef0c
	mov edi, 16
	mov esi, 6
	vzeroupper
	call read_menu_event_ring_cfbf0
	mov edi, 17
	mov esi, 12
	call read_menu_event_ring_cfbf0
	cmp dword ptr [rip + online_client_data_4f8898c], 0
	je .Lbe718
	lea rbx, [rsp + 784]
	mov edx, 816
	xor esi, esi
	mov rdi, rbx
	call qword ptr [rip + memset_ptr]
	movzx eax, byte ptr [rip + online_client_byte_4f88991]
	mov rdi, rbx
	mov byte ptr [rsp + 784], 18
	mov byte ptr [rsp + 793], al
	call queue_reliable_event_d2b20
	xor ecx, ecx
	test eax, eax
	setne cl
	mov dword ptr [rip + online_client_data_4f8898c], ecx
.Lbe718:
	mov edi, 20
	mov esi, 8
	call read_menu_event_ring_cfbf0
	mov edi, 19
	mov esi, 3
	call read_menu_event_ring_cfbf0
	mov edi, 22
	mov esi, 2
	call read_menu_event_ring_cfbf0
	mov edi, 24
	mov esi, 4
	call read_menu_event_ring_cfbf0
	cmp dword ptr [rsp + 300], 0
	je .Lbee88
	cmp byte ptr [rip + is_realtime_room_owner_v1003], 0
	je .Lbee88
	mov rax, qword ptr [rip + realtime_box_range_v1003]
	test rax, rax
	je .Lbee88
	add rax, 165888
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov r14d, dword ptr [rip + online_client_int_4f7a8b0]
	je .Lbe7b5
	lea rsi, [rip + online_client_int_51ece80]
	mov rdi, rax
	mov edx, 16
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .Lbee88
	jmp .Lbe7d7
.Lbe7b5:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + online_client_int_51ece80]
	mov rsi, rax
	mov ecx, 16
	call read_game_memory_81670
	test eax, eax
	jne .Lbee88
.Lbe7d7:
	mov ebx, dword ptr [rip + online_client_int_51ece80]
	cmp ebx, r14d
	mov ecx, ebx
	sete al
	or cl, al
	test cl, 1
	jne .Lbee88
	movzx ecx, word ptr [rip + online_client_int_51ece84]
	lea eax, [rcx - 961]
	cmp ax, 64576
	jb .Lbee88
	mov eax, 165904
	add rax, qword ptr [rip + realtime_box_range_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lbe831
	mov edx, ecx
	lea rsi, [rip + online_client_data_51ece90]
	mov rdi, rax
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .Lbe846
.Lbe831:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + online_client_data_51ece90]
	mov rsi, rax
	call read_game_memory_81670
.Lbe846:
	test eax, eax
	jne .Lbee88
	mov eax, 165888
	add rax, qword ptr [rip + realtime_box_range_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lbe8b0
	lea rsi, [rsp + 784]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .Lbe8cb
.Lbe87c:
	mov eax, dword ptr [rip + data_4497ed4]
	lea r11, [rip + clock_sample_table_v1003]
	lea ecx, [rax + 1]
	mov dword ptr [rip + data_4497ed4], ecx
	test eax, eax
	jne .Lbe019
	lea rdi, [rip + aRvWriteRefused]
	mov esi, 42496
	mov edx, 4
	jmp .Lbe00b
.Lbe8b0:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 784]
	mov rsi, rax
	mov ecx, 4
	call read_game_memory_81670
.Lbe8cb:
	test eax, eax
	jne .Lbee88
	cmp ebx, dword ptr [rsp + 784]
	jne .Lbee88
	mov eax, dword ptr [rip + online_client_int_51ece80]
	vxorpd xmm3, xmm3, xmm3
	mov dword ptr [rip + online_client_int_4f7a8b0], eax
	movzx eax, byte ptr [rip + realtime_player_table_v1003]
	movzx ecx, byte ptr [rip + online_client_byte_4f50f80]
	movzx edx, byte ptr [rip + online_client_byte_4f50fa8]
	movzx esi, byte ptr [rip + online_client_byte_4f50fd0]
	movzx edi, byte ptr [rip + online_client_byte_4f50ff8]
	movzx r8d, byte ptr [rip + online_client_byte_4f51020]
	movzx r9d, byte ptr [rip + online_client_byte_4f51048]
	movzx r10d, byte ptr [rip + online_client_byte_4f51070]
	vpbroadcastb xmm0, byte ptr [rip + realtime_session_state_v1003]
	vmovd xmm1, eax
	movzx eax, byte ptr [rip + online_client_byte_4f51098]
	vpinsrb xmm1, xmm1, ecx, 1
	movzx ecx, byte ptr [rip + online_client_byte_4f510c0]
	vpinsrb xmm1, xmm1, edx, 2
	vmovd xmm2, eax
	movzx edx, byte ptr [rip + online_client_byte_4f510e8]
	movzx eax, byte ptr [rip + online_client_byte_4f511d8]
	vpinsrb xmm1, xmm1, esi, 3
	movzx esi, byte ptr [rip + online_client_byte_4f51110]
	vpinsrb xmm1, xmm1, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_4f51138]
	vpinsrb xmm1, xmm1, r8d, 5
	vpinsrb xmm2, xmm2, ecx, 1
	movzx r8d, byte ptr [rip + online_client_byte_4f51160]
	movzx ecx, byte ptr [rip + online_client_byte_4f51200]
	vpinsrb xmm1, xmm1, r9d, 6
	vpinsrb xmm2, xmm2, edx, 2
	movzx r9d, byte ptr [rip + online_client_byte_4f51188]
	movzx edx, byte ptr [rip + online_client_byte_4f51228]
	vpinsrb xmm2, xmm2, esi, 3
	vpinsrb xmm1, xmm1, r10d, 7
	movzx r10d, byte ptr [rip + online_client_byte_4f511b0]
	movzx esi, byte ptr [rip + online_client_byte_4f51250]
	vpinsrb xmm2, xmm2, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_4f51278]
	vpinsrb xmm2, xmm2, r8d, 5
	movzx r8d, byte ptr [rip + online_client_byte_4f512a0]
	vpinsrb xmm2, xmm2, r9d, 6
	movzx r9d, byte ptr [rip + online_client_byte_4f512c8]
	vpinsrb xmm4, xmm2, r10d, 7
	vmovd xmm2, eax
	movzx r10d, byte ptr [rip + online_client_byte_4f512f0]
	movzx eax, byte ptr [rip + online_client_byte_4f51318]
	vpcmpeqb xmm7, xmm4, xmm3
	vpcmpeqb xmm4, xmm4, xmm0
	vpor xmm4, xmm7, xmm4
	vpinsrb xmm2, xmm2, ecx, 1
	movzx ecx, byte ptr [rip + online_client_byte_4f51340]
	vpinsrb xmm2, xmm2, edx, 2
	movzx edx, byte ptr [rip + online_client_byte_4f51368]
	vpinsrb xmm2, xmm2, esi, 3
	movzx esi, byte ptr [rip + online_client_byte_4f51390]
	vpinsrb xmm2, xmm2, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_4f513b8]
	vpinsrb xmm2, xmm2, r8d, 5
	movzx r8d, byte ptr [rip + online_client_byte_4f513e0]
	vpinsrb xmm2, xmm2, r9d, 6
	movzx r9d, byte ptr [rip + online_client_byte_4f51408]
	vpinsrb xmm5, xmm2, r10d, 7
	vmovd xmm2, eax
	movzx r10d, byte ptr [rip + online_client_byte_4f51430]
	movzx eax, byte ptr [rip + online_client_byte_4f51458]
	vpcmpeqb xmm8, xmm5, xmm3
	vpcmpeqb xmm5, xmm5, xmm0
	vpor xmm5, xmm8, xmm5
	vpinsrb xmm2, xmm2, ecx, 1
	movzx ecx, byte ptr [rip + online_client_byte_4f51480]
	vpinsrb xmm2, xmm2, edx, 2
	movzx edx, byte ptr [rip + online_client_byte_4f514a8]
	vpinsrb xmm2, xmm2, esi, 3
	movzx esi, byte ptr [rip + online_client_byte_4f514d0]
	vpinsrb xmm2, xmm2, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_4f514f8]
	vpinsrb xmm2, xmm2, r8d, 5
	movzx r8d, byte ptr [rip + online_client_byte_4f51520]
	vpinsrb xmm2, xmm2, r9d, 6
	movzx r9d, byte ptr [rip + online_client_byte_4f51548]
	vpinsrb xmm6, xmm2, r10d, 7
	vpcmpeqb xmm2, xmm1, xmm3
	vpcmpeqb xmm1, xmm1, xmm0
	movzx r10d, byte ptr [rip + online_client_byte_4f51570]
	vpcmpeqb xmm9, xmm6, xmm3
	vpcmpeqb xmm6, xmm6, xmm0
	vpor xmm1, xmm2, xmm1
	vpcmpeqd xmm2, xmm2, xmm2
	vpor xmm6, xmm9, xmm6
	vpxor xmm1, xmm1, xmm2
	vpxor xmm4, xmm4, xmm2
	vpxor xmm5, xmm5, xmm2
	vpxor xmm8, xmm6, xmm2
	vpmovzxbd ymm6, xmm1
	vpbroadcastd ymm1, dword ptr [rip + int_aedf08]
	vpmovzxbd ymm4, xmm4
	vpmovzxbd ymm5, xmm5
	vpand ymm7, ymm4, ymm1
	vpmovzxbd ymm4, xmm8
	vmovd xmm8, eax
	movzx eax, byte ptr [rip + online_client_byte_4f51598]
	vpand ymm6, ymm6, ymm1
	vpand ymm5, ymm5, ymm1
	vpinsrb xmm8, xmm8, ecx, 1
	movzx ecx, byte ptr [rip + online_client_byte_4f515c0]
	vpinsrb xmm8, xmm8, edx, 2
	vmovd xmm9, eax
	movzx eax, byte ptr [rip + online_client_byte_4f516d8]
	movzx edx, byte ptr [rip + online_client_byte_4f515e8]
	vpand ymm4, ymm4, ymm1
	vpinsrb xmm8, xmm8, esi, 3
	movzx esi, byte ptr [rip + online_client_byte_4f51610]
	vpinsrb xmm8, xmm8, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_4f51638]
	vpinsrb xmm8, xmm8, r8d, 5
	vpinsrb xmm9, xmm9, ecx, 1
	movzx r8d, byte ptr [rip + online_client_byte_4f51660]
	movzx ecx, byte ptr [rip + online_client_byte_4f51700]
	vpinsrb xmm8, xmm8, r9d, 6
	vpinsrb xmm9, xmm9, edx, 2
	vmovd xmm10, eax
	movzx eax, byte ptr [rip + online_client_byte_4f51818]
	movzx r9d, byte ptr [rip + online_client_byte_4f51688]
	movzx edx, byte ptr [rip + online_client_byte_4f51728]
	vpinsrb xmm9, xmm9, esi, 3
	vpinsrb xmm8, xmm8, r10d, 7
	movzx r10d, byte ptr [rip + online_client_byte_4f516b0]
	movzx esi, byte ptr [rip + online_client_byte_4f51750]
	vpinsrb xmm9, xmm9, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_4f51778]
	vpcmpeqb xmm12, xmm8, xmm3
	vpcmpeqb xmm8, xmm8, xmm0
	vpinsrb xmm9, xmm9, r8d, 5
	vpinsrb xmm10, xmm10, ecx, 1
	movzx r8d, byte ptr [rip + online_client_byte_4f517a0]
	movzx ecx, byte ptr [rip + online_client_byte_4f51840]
	vpor xmm8, xmm12, xmm8
	vpinsrb xmm9, xmm9, r9d, 6
	vpinsrb xmm10, xmm10, edx, 2
	vmovd xmm11, eax
	movzx r9d, byte ptr [rip + online_client_byte_4f517c8]
	movzx edx, byte ptr [rip + online_client_byte_4f51868]
	vpinsrb xmm10, xmm10, esi, 3
	vpinsrb xmm9, xmm9, r10d, 7
	movzx r10d, byte ptr [rip + online_client_byte_4f517f0]
	movzx esi, byte ptr [rip + online_client_byte_4f51890]
	vpinsrb xmm10, xmm10, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_4f518b8]
	vpcmpeqb xmm13, xmm9, xmm3
	vpcmpeqb xmm9, xmm9, xmm0
	vpinsrb xmm10, xmm10, r8d, 5
	vpinsrb xmm11, xmm11, ecx, 1
	movzx r8d, byte ptr [rip + online_client_byte_4f518e0]
	vpor xmm9, xmm13, xmm9
	vpinsrb xmm10, xmm10, r9d, 6
	vpinsrb xmm11, xmm11, edx, 2
	movzx r9d, byte ptr [rip + online_client_byte_4f51908]
	vpinsrb xmm10, xmm10, r10d, 7
	vpinsrb xmm11, xmm11, esi, 3
	movzx r10d, byte ptr [rip + online_client_byte_4f51930]
	vpinsrb xmm11, xmm11, edi, 4
	vpcmpeqb xmm14, xmm10, xmm3
	vpcmpeqb xmm10, xmm10, xmm0
	vpinsrb xmm11, xmm11, r8d, 5
	vpor xmm10, xmm14, xmm10
	vpinsrb xmm11, xmm11, r9d, 6
	vpinsrb xmm11, xmm11, r10d, 7
	vpcmpeqb xmm3, xmm11, xmm3
	vpcmpeqb xmm0, xmm11, xmm0
	vpor xmm0, xmm3, xmm0
	vpxor xmm3, xmm8, xmm2
	vpxor xmm8, xmm9, xmm2
	vpxor xmm9, xmm10, xmm2
	vpxor xmm0, xmm0, xmm2
	vpmovzxbd ymm2, xmm3
	vpmovzxbd ymm3, xmm8
	vpmovzxbd ymm0, xmm0
	vpand ymm2, ymm2, ymm1
	vpand ymm3, ymm3, ymm1
	vpaddd ymm2, ymm6, ymm2
	vpaddd ymm3, ymm7, ymm3
	vpand ymm0, ymm0, ymm1
	vpaddd ymm2, ymm3, ymm2
	vpmovzxbd ymm3, xmm9
	vpaddd ymm0, ymm4, ymm0
	vpand ymm3, ymm3, ymm1
	vpaddd ymm3, ymm5, ymm3
	vpaddd ymm2, ymm3, ymm2
	vpaddd ymm0, ymm0, ymm2
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd eax, xmm0
	test eax, eax
	je .Lbee88
	test byte ptr [rip + realtime_event_kind_v1003], 1
	je .Lbee88
	mov eax, dword ptr [rip + online_client_int_51ece84]
	xor ebx, ebx
	lea ecx, [rax - 961]
	cmp cx, 64576
	jb .Lbee71
	cmp dword ptr [rip + realtime_leave_state_v1003], 1
	jne .Lbee71
	mov rcx, qword ptr [rip + online_client_long_51ece88]
	vpxor xmm0, xmm0, xmm0
	movzx edx, ax
	lea rdi, [rip + data_4f4bb2a]
	lea rsi, [rip + online_client_data_51ece90]
	vmovdqu ymmword ptr [rip + keepalive_packet_buffer_v1003], ymm0
	mov byte ptr [rip + realtime_join_name_v1003], 0
	mov byte ptr [rip + data_4f4a184], 12
	mov qword ptr [rip + data_4f4bb20], rcx
	mov word ptr [rip + realtime_payload_length_v1003], dx
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	call build_keepalive_packet_c94f0
	lea rdi, [rip + realtime_send_buffer_v1003]
	lea rdx, [rsp + 784]
	mov esi, 1172
	call build_realtime_packet_c9790
	test eax, eax
	js .Lbee68
	mov rcx, qword ptr [rip + realtime_send_function_v1003]
	mov ebx, 1
	test rcx, rcx
	je .Lbee71
	mov rdi, qword ptr [rip + realtime_send_context_v1003]
	lea rsi, [rip + realtime_send_buffer_v1003]
	mov edx, eax
	call rcx
	jmp .Lbee71
.Lbee20:
	inc dword ptr [rip + online_client_int_35f94f4]
	jmp .Lbd870
.Lbee2b:
	mov rcx, qword ptr [rip + session_member_list_address_v1003]
	sub rcx, qword ptr [rip + menu_arena_start_address_v1003]
	jae .Lbee4d
	mov r12, qword ptr [rsp + 224]
	mov edi, 4294967283
	jmp .Lbb61d
.Lbee4d:
	mov r12, qword ptr [rsp + 224]
	mov edi, 4294967283
	cmp rcx, rax
	ja .Lbb61d
	jmp .Lbb627
.Lbee68:
	inc qword ptr [rip + realtime_change_count_v1003]
	xor ebx, ebx
.Lbee71:
	add qword ptr [rip + online_client_block_4f7ad38], rbx
	mov r12, qword ptr [rsp + 208]
	mov r15d, dword ptr [rsp + 216]
.Lbee88:
	cmp dword ptr [rip + is_position_display_enabled_v1003], 0
	je .Lbef0c
	cmp byte ptr [rip + online_client_byte_4f7a7b1], 0
	je .Lbef0c
	mov rax, qword ptr [rip + online_client_data_4f7a388]
	cmp rax, -1
	je .Lbeeb6
	mov rcx, r12
	sub rcx, rax
	cmp rcx, 5000000
	jb .Lbef0c
.Lbeeb6:
	lea rbx, [rsp + 784]
	mov edx, 816
	xor esi, esi
	mov rdi, rbx
	vzeroupper
	call qword ptr [rip + memset_ptr]
	vmovd xmm0, dword ptr [rip + online_client_int_4f7a7c0]
	mov rax, qword ptr [rip + online_client_long_4f7a7b8]
	mov rdi, rbx
	mov byte ptr [rsp + 784], 15
	mov qword ptr [rsp + 792], rax
	vmovd dword ptr [rsp + 800], xmm0
	call queue_reliable_event_d2b20
	test eax, eax
	jne .Lbef0c
	mov qword ptr [rip + online_client_data_4f7a388], r12
.Lbef0c:
	cmp dword ptr [rip + is_position_display_enabled_v1003], 0
	setne al
	cmp byte ptr [rip + online_client_byte_4f7a7ac], 0
	setne cl
	and cl, al
	movzx esi, cl
	mov dword ptr [rip + online_client_int_4f7a8ac], esi
	movzx ecx, byte ptr [rip + has_own_position_v1003]
	test cl, cl
	setne dl
	test sil, sil
	jne .Lbf067
	movzx esi, word ptr [rip + online_client_int_4f7a7c8]
	and al, dl
	and esi, 16
	shr esi, 4
	and sil, al
	jne .Lbf067
	movsxd rcx, dword ptr [rsp + 192]
	movsxd rax, r15d
	add qword ptr [rip + realtime_byte_totals_v1003], rax
	add qword ptr [rip + online_client_long_4f7ad80], rcx
.Lbef71:
	mov byte ptr [rip + online_page_notice_kind_v1003], 0
.Lbef78:
	cmp dword ptr [rsp + 300], 0
	mov rbx, qword ptr [rsp + 224]
	mov r14, qword ptr [rsp + 208]
	je .Lbf024
	vzeroupper
	call flush_events_to_menu_cf680
	cmp byte ptr [rip + online_page_notice_kind_v1003], 0
	jne .Lbefb0
	cmp dword ptr [rip + online_client_int_4f8b208], 0
	je .Lbefe3
.Lbefb0:
	lea rsi, [rip + online_client_data_4497ec4]
	lea rdx, [rip + online_client_data_4f89cf8]
	mov edi, 4096
	mov ecx, 5392
	call write_menu_versioned_block_d0110
	test eax, eax
	jne .Lbefe3
	xor eax, eax
	cmp byte ptr [rip + online_page_notice_kind_v1003], 0
	setne al
	mov dword ptr [rip + online_client_int_4f8b208], eax
.Lbefe3:
	cmp dword ptr [rip + has_realtime_markers_v1003], 0
	je .Lbf017
	lea rsi, [rip + online_client_data_4497ec8]
	lea rdx, [rip + online_client_data_4f79d58]
	mov edi, 9728
	mov ecx, 1552
	call write_menu_versioned_block_d0110
	test eax, eax
	jne .Lbf017
	mov dword ptr [rip + has_realtime_markers_v1003], 0
.Lbf017:
	call publish_realtime_players_cf3e0
	mov rdi, r14
	call publish_realtime_room_info_cf140
.Lbf024:
	mov rax, r14
	sub rax, qword ptr [rip + online_client_long_4f8b210]
	cmp rax, 5000000
	jb .Lbf42d
	mov qword ptr [rip + online_client_long_4f8b210], r14
	mov eax, dword ptr [rip + data_4ef6254]
	dec eax
	cmp eax, 2
	ja .Lbf149
	mov eax, eax
	lea rcx, [rip + online_client_data_b4cef4]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp .Lbf150
.Lbf067:
	movzx edx, byte ptr [rsp + 240]
	test cl, cl
	setne al
	and dl, al
	mov byte ptr [rsp + 240], dl
	cmp dl, 1
	jne .Lbf6a2
	cmp r15d, 16
	mov eax, 16
	cmovl eax, r15d
	mov dword ptr [rsp + 184], eax
	test r15d, r15d
	jle .Lbf134
	mov r13d, dword ptr [rsp + 184]
	lea r15, [rsp + 800]
	lea r14, [rip + online_client_data_51df094]
	xor r12d, r12d
	lea rbx, [rsp + 784]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lbf0d0:
	mov edx, 816
	mov rdi, rbx
	xor esi, esi
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov rax, qword ptr [r14 - 20]
	vmovdqu xmm0, xmmword ptr [r14 - 36]
	mov byte ptr [rsp + 784], 6
	mov ecx, dword ptr [r14 - 4]
	mov rdi, rbx
	mov qword ptr [r15 + 16], rax
	mov rax, qword ptr [r14 - 12]
	vmovdqu xmmword ptr [r15], xmm0
	mov qword ptr [r15 + 24], rax
	mov eax, dword ptr [r14]
	mov dword ptr [r15 + 32], ecx
	mov dword ptr [rsp + 836], eax
	call queue_reliable_event_d2b20
	test eax, eax
	jne .Lbf68f
	inc r12
	add r14, 40
	cmp r13, r12
	jne .Lbf0d0
.Lbf134:
	mov r15d, dword ptr [rsp + 216]
	sub r15d, dword ptr [rsp + 184]
	jmp .Lbf69a
.Lbf149:
	lea rax, [rip + aClosed]
.Lbf150:
	movzx ecx, byte ptr [rip + realtime_session_state_v1003]
	mov qword ptr [rsp + 240], rax
	lea rax, [rip + text_a775e1]
	lea rdx, [rip + aAs]
	mov r8d, dword ptr [rip + online_client_int_4f7a8ac]
	mov rdi, qword ptr [rip + realtime_event_totals_v1003]
	mov rsi, qword ptr [rip + data_4f7ad58]
	test ecx, ecx
	mov dword ptr [rsp + 216], r8d
	mov qword ptr [rsp + 184], rdi
	mov qword ptr [rsp + 208], rsi
	cmove rdx, rax
	cmp dword ptr [rip + is_realtime_room_active_v1003], 0
	je .Lbf1d4
	vmovsd xmm0, qword ptr [rip + realtime_traffic_totals_v1003]
	.byte 0xc5,0xf8,0x14,0x05,0x97,0x71,0x9f,0x00
	vsubpd xmm0, xmm0, xmmword ptr [rip + block_ab58e0]
	vshufpd xmm1, xmm0, xmm0, 1
	vaddsd xmm0, xmm1, xmm0
	vdivsd xmm0, xmm0, qword ptr [rip + long_aeeea8]
	jmp .Lbf1dc
.Lbf1d4:
	vmovsd xmm0, qword ptr [rip + long_aee438]
.Lbf1dc:
	vmovupd ymm1, ymmword ptr [rip + realtime_byte_totals_v1003]
	vmovupd xmm2, xmmword ptr [rip + online_client_block_4f7ad38]
	mov r12d, dword ptr [rip + realtime_event_ring_positions_v1003]
	mov r13d, dword ptr [rip + menu_event_read_position_v1003]
	sub r12d, dword ptr [rip + data_35f9398]
	sub r13d, dword ptr [rip + online_client_data_35f94f0]
	mov rax, qword ptr [rip + long_4f7ad48]
	mov r10, qword ptr [rip + online_client_long_4f7ad80]
	movzx r11d, byte ptr [rip + realtime_local_slot_v1003]
	mov rbx, qword ptr [rip + online_client_data_4f88948]
	mov r14, qword ptr [rip + online_client_block_4f88940]
	mov r15, qword ptr [rip + long_4f88950]
	mov esi, dword ptr [rip + realtime_dropped_event_count_v1003]
	mov r9d, dword ptr [rip + online_client_int_35f94f4]
	mov r8d, dword ptr [rip + online_client_data_4497ecc]
	movzx edi, byte ptr [rip + online_page_notice_kind_v1003]
	mov qword ptr [rsp + 144], rax
	vmovupd xmmword ptr [rsp + 128], xmm2
	mov dword ptr [rsp + 120], r8d
	mov dword ptr [rsp + 112], r9d
	mov dword ptr [rsp + 104], esi
	mov dword ptr [rsp + 96], r13d
	mov dword ptr [rsp + 88], r12d
	mov qword ptr [rsp + 80], r15
	mov qword ptr [rsp + 72], r14
	mov qword ptr [rsp + 64], rbx
	mov dword ptr [rsp + 56], r11d
	mov qword ptr [rsp + 48], r10
	vmovupd ymmword ptr [rsp + 16], ymm1
	mov dword ptr [rsp + 8], edi
	lea rdi, [rip + aRvSSUInWorldDS]
	mov rax, qword ptr [rsp + 208]
	mov r8d, dword ptr [rsp + 216]
	mov rsi, qword ptr [rsp + 240]
	mov r9, qword ptr [rsp + 184]
	mov qword ptr [rsp], rax
	mov al, 1
	vzeroupper
	call log_printf_7eef0
	mov rax, qword ptr [rip + realtime_box_range_v1003]
	mov rbx, qword ptr [rsp + 224]
	test rax, rax
	je .Lbf42d
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lbf309
	lea rsi, [rsp + 784]
	mov rdi, rax
	mov edx, 256
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .Lbf324
.Lbf309:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rsp + 784]
	mov rsi, rax
	mov ecx, 256
	call read_game_memory_81670
.Lbf324:
	mov esi, dword ptr [rsp + 800]
	test eax, eax
	sete al
	test esi, esi
	setne cl
	and cl, al
	cmp cl, 1
	jne .Lbf42d
	vmovdqu xmm0, xmmword ptr [rsp + 800]
	vpxor xmm0, xmm0, xmmword ptr [rip + realtime_timing_stats_v1003]
	vptest xmm0, xmm0
	je .Lbf42d
	vmovups ymm0, ymmword ptr [rsp + 1008]
	lea rax, [rip + aHeld]
	lea rdi, [rip + aNotHeld]
	mov r9d, 300
	vmovups ymmword ptr [rip + online_client_block_4f8b2f8], ymm0
	vmovups ymm0, ymmword ptr [rsp + 976]
	vmovups ymmword ptr [rip + online_client_block_4f8b2d8], ymm0
	vmovups ymm0, ymmword ptr [rsp + 944]
	vmovups ymmword ptr [rip + online_client_block_4f8b2b8], ymm0
	vmovups ymm0, ymmword ptr [rsp + 912]
	vmovups ymmword ptr [rip + online_client_block_4f8b298], ymm0
	vmovdqu ymm0, ymmword ptr [rsp + 784]
	vmovupd ymm1, ymmword ptr [rsp + 816]
	vmovupd ymm2, ymmword ptr [rsp + 848]
	vmovupd ymm3, ymmword ptr [rsp + 880]
	vmovupd ymmword ptr [rip + online_client_block_4f8b278], ymm3
	vmovupd ymmword ptr [rip + online_client_block_4f8b258], ymm2
	vmovupd ymmword ptr [rip + online_client_block_4f8b238], ymm1
	vmovdqu ymmword ptr [rip + online_client_data_4f8b218], ymm0
	mov edx, dword ptr [rsp + 804]
	mov ecx, dword ptr [rsp + 808]
	mov r8d, dword ptr [rsp + 812]
	cmp edx, 301
	cmovb rdi, rax
	xor eax, eax
	mov qword ptr [rsp], rdi
	lea rdi, [rip + aRvBudgetUTicks]
	vzeroupper
	call log_printf_7eef0
.Lbf42d:
	cmp dword ptr [rip + is_realtime_room_active_v1003], 0
	mov ecx, dword ptr [rip + data_4ef6254]
	movzx eax, byte ptr [rip + online_page_notice_kind_v1003]
	mov word ptr [rip + online_client_data_449784c], cx
	mov word ptr [rip + online_client_data_449784e], ax
	je .Lbf470
	mov rdx, qword ptr [rip + realtime_traffic_totals_v1003]
	movabs rax, 2361183241434822607
	shr rdx, 3
	mulx rax, rax, rax
	shr eax, 4
	jmp .Lbf474
.Lbf470:
	mov ax, 65535
.Lbf474:
	mov word ptr [rip + online_client_data_4497850], ax
	mov rax, qword ptr [rip + realtime_stats_v1003]
	mov rsi, qword ptr [rip + realtime_packets_base_count_v1003]
	mov edx, dword ptr [rip + clock_sample_table_v1003]
	add rsi, rax
	test edx, edx
	setne dil
	test rsi, rsi
	setne r8b
	and r8b, dil
	cmp r8b, 1
	jne .Lbf4c2
	imul rax, rax, 1000
	mov rdx, rax
	or rdx, rsi
	shr rdx, 32
	je .Lbf4d1
	xor edx, edx
	div rsi
	jmp .Lbf4d5
.Lbf4c2:
	mov word ptr [rip + online_client_data_4497852], 0
	test edx, edx
	jne .Lbf4dc
	jmp .Lbf526
.Lbf4d1:
	xor edx, edx
	div esi
.Lbf4d5:
	mov word ptr [rip + online_client_data_4497852], ax
.Lbf4dc:
	lea rax, [rbx + 16]
	cmp rax, qword ptr [rip + online_status_publish_at_v1003]
	jae .Lbf4f0
	mov qword ptr [rip + online_status_publish_at_v1003], rax
.Lbf4f0:
	cmp ecx, 3
	jne .Lbf526
	movzx eax, byte ptr [rip + data_4ef6259]
	mov esi, 11
	dec al
	cmp al, 3
	ja .Lbf514
	movzx eax, al
	lea rcx, [rip + online_client_data_ab65c0]
	mov esi, dword ptr [rcx + 4*rax]
.Lbf514:
	lea rdi, [rip + aRefusedByTheWo]
	mov rdx, rbx
	vzeroupper
	call leave_online_session_c1010
.Lbf526:
	cmp rbx, qword ptr [rip + online_slow_task_at_v1003]
	jb .Lbf5fa
	add rbx, 500
	inc dword ptr [rip + online_client_data_4497828]
	mov qword ptr [rip + online_slow_task_at_v1003], rbx
	mov rcx, qword ptr [rip + online_box_address_v1003]
	lea rax, [rcx + 8]
	lea rdx, [rcx + 12]
	lea rsi, [rcx + 384]
	cmp rdx, rsi
	ja .Lbf59a
	cmp rdx, rax
	jb .Lbf59a
	dec rcx
	cmp rcx, rax
	jae .Lbf59a
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lbf5cd
	lea rsi, [rip + online_client_data_4497828]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	vzeroupper
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .Lbf5fa
	jmp .Lbf5ee
.Lbf59a:
	mov ecx, dword ptr [rip + online_box_write_count_v1003]
	lea edx, [rcx + 1]
	mov dword ptr [rip + online_box_write_count_v1003], edx
	test ecx, ecx
	jne .Lbf5fa
	mov rdx, rax
	lea rdi, [rip + aVi2getherWrite]
	mov esi, 3
	mov ecx, 4
	xor eax, eax
	vzeroupper
	call log_printf_7eef0
	jmp .Lbf5fa
.Lbf5cd:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + online_client_data_4497828]
	mov rsi, rax
	mov ecx, 4
	vzeroupper
	call write_game_memory_83b50
	test eax, eax
	jne .Lbf5fa
.Lbf5ee:
	mov eax, dword ptr [rip + online_client_data_4497828]
	mov dword ptr [rip + online_client_data_4497c70], eax
.Lbf5fa:
	mov rax, qword ptr [rip + online_slow_task_at_v1003]
	cmp rax, qword ptr [rip + online_status_publish_at_v1003]
	jae .Lbf611
	mov qword ptr [rip + online_status_publish_at_v1003], rax
.Lbf611:
	vzeroupper
	call build_online_status_block_c1350
	call publish_online_status_c1700
	lea rsi, [rsp + 784]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rsp + 784], 1000
	mov esi, 250
	mulx rcx, rcx, qword ptr [rsp + 792]
	shr rcx, 18
	add rcx, rax
	mov rax, qword ptr [rip + online_status_publish_at_v1003]
	mov rdx, rax
	sub rdx, rcx
	cmp rdx, 250
	cmovb rsi, rdx
	cmp rax, rcx
	mov eax, 1
	cmova eax, esi
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lbf68f:
	mov r15d, dword ptr [rsp + 216]
	sub r15d, r12d
.Lbf69a:
	mov r12, qword ptr [rsp + 208]
.Lbf6a2:
	movsxd rax, r15d
	lea r9, [rip + clock_sample_table_v1003]
	add qword ptr [rip + realtime_byte_totals_v1003], rax
	movzx ecx, byte ptr [rip + realtime_session_state_v1003]
	test cl, cl
	setne al
	and al, byte ptr [rsp + 240]
	cmp al, 1
	jne .Lbf78e
	mov eax, dword ptr [rsp + 192]
	test eax, eax
	jle .Lbf797
	mov eax, eax
	xor r15d, r15d
	mov r13d, 1
	lea rsi, [rip + online_client_data_51e1870]
	mov qword ptr [rsp + 184], rax
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lbf700:
	movzx ebx, byte ptr [rsi + 4*r13 - 4]
	test bl, bl
	je .Lbf77a
	cmp cl, bl
	je .Lbf77a
	movzx r14d, word ptr [rsi + 4*r13 - 2]
	test r14w, r14w
	je .Lbf77a
	mov edx, 816
	lea rdi, [rsp + 784]
	xor esi, esi
	mov r12d, ecx
	vzeroupper
	call qword ptr [rip + memset_ptr]
	lea rdi, [rsp + 784]
	mov byte ptr [rsp + 784], 7
	mov byte ptr [rsp + 793], bl
	mov word ptr [rsp + 794], r14w
	call queue_reliable_event_d2b20
	test eax, eax
	jne .Lbf79c
	mov rax, qword ptr [rsp + 184]
	inc r15d
	lea r9, [rip + clock_sample_table_v1003]
	mov ecx, r12d
	lea rsi, [rip + online_client_data_51e1870]
.Lbf77a:
	cmp r13, rax
	jae .Lbf7a3
	inc r13
	cmp r15d, 16
	jl .Lbf700
	jmp .Lbf7a3
.Lbf78e:
	mov ecx, dword ptr [rsp + 192]
	jmp .Lbf7be
.Lbf797:
	xor r15d, r15d
	jmp .Lbf7a3
.Lbf79c:
	lea r9, [rip + clock_sample_table_v1003]
.Lbf7a3:
	movsxd rax, r15d
	mov ecx, dword ptr [rsp + 192]
	mov r12, qword ptr [rsp + 208]
	add qword ptr [rip + online_client_data_4f7ad68], rax
	sub ecx, eax
.Lbf7be:
	movsxd rax, ecx
	add qword ptr [rip + online_client_long_4f7ad80], rax
	cmp byte ptr [rsp + 240], 0
	je .Lbfbec
	cmp dword ptr [rip + online_client_int_4f7a398], 0
	movzx eax, byte ptr [rip + online_client_byte_4f7a39c]
	setne cl
	test al, al
	setne dl
	and dl, cl
	cmp dl, 1
	jne .Lbf8dd
	movzx r14d, al
	cmp dword ptr [rip + online_client_int_4f7a7a4], r14d
	jne .Lbf84e
	lea edx, [8*r14]
	lea rdi, [rip + online_client_data_4f7a3a0]
	lea rsi, [rip + online_client_data_4f7a5a4]
	vzeroupper
	call qword ptr [rip + memcmp_ptr]
	lea r9, [rip + clock_sample_table_v1003]
	test eax, eax
	jne .Lbf84e
	mov rax, qword ptr [rip + online_client_long_4f7a390]
	cmp rax, -1
	je .Lbf84e
	mov rcx, r12
	sub rcx, rax
	cmp rcx, 10000000
	jb .Lbf8dd
.Lbf84e:
	lea rbx, [rsp + 784]
	mov edx, 816
	xor esi, esi
	mov rdi, rbx
	vzeroupper
	call qword ptr [rip + memset_ptr]
	cmp r14b, 64
	mov edx, 64
	mov byte ptr [rsp + 784], 10
	lea rdi, [rsp + 796]
	lea rsi, [rip + online_client_data_4f7a3a0]
	cmovb edx, r14d
	mov byte ptr [rsp + 793], dl
	shl edx, 3
	call qword ptr [rip + memcpy_ptr]
	mov rdi, rbx
	call queue_reliable_event_d2b20
	test eax, eax
	jne .Lbf8d6
	lea rdi, [rip + online_client_data_4f7a5a0]
	lea rsi, [rip + online_client_byte_4f7a39c]
	mov edx, 516
	mov qword ptr [rip + online_client_long_4f7a390], r12
	call qword ptr [rip + memcpy_ptr]
	movzx eax, byte ptr [rip + online_client_byte_4f7a39c]
	mov dword ptr [rip + online_client_int_4f7a7a4], eax
.Lbf8d6:
	lea r9, [rip + clock_sample_table_v1003]
.Lbf8dd:
	mov rax, qword ptr [rip + block_4f7a380]
	cmp rax, -1
	je .Lbf90e
	mov rcx, r12
	mov edx, 50000
	sub rcx, rax
	test byte ptr [rip + realtime_event_kind_v1003], 1
	mov eax, 250000
	cmove rdx, rax
	cmp rcx, rdx
	jb .Lbfbec
.Lbf90e:
	mov qword ptr [rip + block_4f7a380], r12
	inc qword ptr [rip + realtime_event_totals_v1003]
	cmp dword ptr [rip + realtime_leave_state_v1003], 1
	jne .Lbfbec
	mov eax, dword ptr [rip + online_client_int_4f7a7e0]
	vmovss xmm0, dword ptr [rip + online_client_int_4f7a80c]
	cmp byte ptr [rip + online_client_byte_4ef6261], 0
	movzx ecx, byte ptr [rip + online_client_byte_4f7a7cf]
	mov dword ptr [rsp + 304], eax
	mov eax, dword ptr [rip + online_client_int_4f7a7d4]
	mov byte ptr [rsp + 320], cl
	mov dword ptr [rsp + 184], eax
	movzx eax, word ptr [rip + online_client_short_4f7a7d2]
	vmovss dword ptr [rsp + 240], xmm0
	vmovss xmm0, dword ptr [rip + online_client_int_4f7a7e4]
	mov word ptr [rsp + 216], ax
	setne al
	cmp byte ptr [rip + online_client_byte_4f7a858], 0
	vmovss dword ptr [rsp + 192], xmm0
	setne r15b
	xor ebx, ebx
	test cl, cl
	setne cl
	and r15b, al
	xor r14d, r14d
	mov eax, 0
	and r15b, cl
	mov byte ptr [rsp + 264], cl
	je .Lbf9bc
	movzx eax, word ptr [rip + online_client_short_4f7a85a]
.Lbf9bc:
	movzx edx, byte ptr [rip + online_client_byte_4f7a7d1]
	mov r13d, 4294960894
	movzx ecx, byte ptr [rip + online_client_byte_4f7a7d0]
	and r13d, dword ptr [rip + online_client_int_4f7a7c8]
	movzx r12d, byte ptr [rip + online_client_data_4f7a7ca]
	lea rdi, [rip + keepalive_packet_buffer_v1003]
	xor esi, esi
	mov dword ptr [rsp + 272], eax
	mov byte ptr [rsp + 512], dl
	mov edx, 13464
	mov byte ptr [rsp + 384], cl
	vzeroupper
	call qword ptr [rip + memset_ptr]
	cmp byte ptr [rsp + 320], 0
	movzx eax, byte ptr [rsp + 264]
	mov ecx, dword ptr [rsp + 304]
	mov bl, al
	setne byte ptr [rip + online_client_data_4f4bb27]
	cmp byte ptr [rsp + 384], 0
	setne byte ptr [rip + realtime_payload_length_v1003]
	cmp byte ptr [rsp + 512], 0
	setne byte ptr [rip + online_client_data_4f4bb29]
	or ebx, r13d
	cmp r12b, 7
	mov byte ptr [rip + data_4f4a184], 5
	cmovb r14d, r12d
	mov r12, qword ptr [rsp + 208]
	mov qword ptr [rip + realtime_join_name_v1003], r12
	mov word ptr [rip + data_4f4bb20], bx
	mov byte ptr [rip + online_client_data_4f4bb22], r14b
	mov eax, dword ptr [rip + online_client_data_4f7a7cb]
	mov dword ptr [rip + online_client_data_4f4bb23], eax
	mov rax, qword ptr [rip + online_client_long_4f7a7d8]
	mov qword ptr [rip + realtime_key_material_v1003], rax
	mov dword ptr [rip + int_4f4bb34], ecx
	vmovups xmm0, xmmword ptr [rip + own_position_xy_v1003]
	vmovups xmmword ptr [rip + online_client_block_4f4bb38], xmm0
	vmovss xmm0, dword ptr [rsp + 192]
	mov rax, qword ptr [rip + own_position_z_v1003]
	mov qword ptr [rip + online_client_long_4f4bb48], rax
	vmovss dword ptr [rip + online_client_int_4f4bb50], xmm0
	mov rax, qword ptr [rip + online_client_long_4f7a800]
	mov qword ptr [rip + realtime_packet_field_v1003], rax
	mov eax, dword ptr [rip + online_client_int_4f7a808]
	mov dword ptr [rip + online_client_int_4f4bb5c], eax
	mov rax, qword ptr [rip + online_client_long_4f7a820]
	mov qword ptr [rip + online_client_long_4f4bb70], rax
	vmovups xmm0, xmmword ptr [rip + online_client_block_4f7a810]
	vmovups xmmword ptr [rip + online_client_block_4f4bb60], xmm0
	vmovups xmm0, xmmword ptr [rip + online_client_block_4f7a828]
	vmovups xmmword ptr [rip + online_client_block_4f4bb78], xmm0
	vmovss xmm0, dword ptr [rsp + 240]
	mov rax, qword ptr [rip + online_client_long_4f7a838]
	mov qword ptr [rip + online_client_long_4f4bb88], rax
	mov eax, dword ptr [rip + online_client_int_4f7a840]
	mov dword ptr [rip + online_client_int_4f4bb90], eax
	mov rax, qword ptr [rip + online_client_long_4f7a844]
	mov qword ptr [rip + online_client_long_4f4bb94], rax
	mov eax, dword ptr [rip + online_client_int_4f7a84c]
	mov dword ptr [rip + online_client_int_4f4bb9c], eax
	movzx eax, word ptr [rsp + 216]
	vmovss dword ptr [rip + online_client_int_4f4bba0], xmm0
	mov word ptr [rip + online_client_short_4f4bba4], ax
	mov eax, dword ptr [rsp + 184]
	mov dword ptr [rip + online_client_int_4f4bba6], eax
	mov eax, dword ptr [rsp + 272]
	mov byte ptr [rip + online_client_byte_4f4bbaa], r15b
	mov word ptr [rip + online_client_short_4f4bbac], ax
	vmovq xmm0, qword ptr [rip + online_client_long_4f7a850]
	vmovq qword ptr [rip + online_client_long_4f4bbb0], xmm0
	call build_keepalive_packet_c94f0
	lea rdi, [rip + realtime_send_buffer_v1003]
	lea rdx, [rsp + 784]
	mov esi, 1172
	call build_realtime_packet_c9790
	test eax, eax
	js .Lbfbde
	mov rcx, qword ptr [rip + realtime_send_function_v1003]
	lea r9, [rip + clock_sample_table_v1003]
	test rcx, rcx
	je .Lbfbec
	mov rdi, qword ptr [rip + realtime_send_context_v1003]
	lea rsi, [rip + realtime_send_buffer_v1003]
	mov edx, eax
	call rcx
	jmp .Lbfbe5
.Lbfbde:
	inc qword ptr [rip + realtime_change_count_v1003]
.Lbfbe5:
	lea r9, [rip + clock_sample_table_v1003]
.Lbfbec:
	cmp dword ptr [rip + is_realtime_room_active_v1003], 0
	je .Lbef71
	cmp dword ptr [rip + data_4ef6254], 2
	jne .Lbef71
	movzx ecx, byte ptr [rip + clock_sample_count_v1003]
	test ecx, ecx
	je .Lbfc58
	movzx edx, byte ptr [rip + clock_sample_index_v1003]
	mov esi, edx
	shl esi, 4
	mov rax, qword ptr [rsi + r9 + 343728]
	cmp ecx, 1
	jne .Lc09c5
.Lbfc2e:
	lea rcx, [r12 + rax]
	movabs rdx, -9223372036854775808
	sar rcx, 63
	xor rdx, rcx
	add rax, r12
	cmovo rax, rdx
	mov rcx, rax
	sar rcx, 63
	andn r14, rcx, rax
	jmp .Lbfc5b
.Lbfc58:
	xor r14d, r14d
.Lbfc5b:
	lea rdi, [rip + online_client_data_4f89cf8]
	mov edx, 5392
	xor esi, esi
	vzeroupper
	call qword ptr [rip + memset_ptr]
	xor r9d, r9d
	lea rdi, [rip + clock_sample_table_v1003]
	mov qword ptr [rip + online_client_long_4f89d00], r14
	mov qword ptr [rsp + 264], r14
	jmp .Lbfd27
.Lbfc90:
	xor eax, eax
.Lbfc92:
	movzx esi, byte ptr [rsp + 240]
	mov edx, dword ptr [rsp + 184]
	lea rcx, [rcx + rdi + 604856]
	vxorpd xmm5, xmm5, xmm5
	mov word ptr [rcx + 2], ax
	vmovupd xmmword ptr [rcx + 152], xmm5
	mov word ptr [rcx + 8], bx
	vmovq qword ptr [rcx + 10], xmm8
	mov byte ptr [rcx + 18], r13b
	mov byte ptr [rcx + 19], sil
	mov dword ptr [rcx + 20], edx
	vmovq qword ptr [rcx + 24], xmm12
	mov dword ptr [rcx + 32], r12d
	vmovss dword ptr [rcx + 36], xmm7
	vmovups xmmword ptr [rcx + 40], xmm0
	vmovsd qword ptr [rcx + 56], xmm2
	vmovlps qword ptr [rcx + 64], xmm1
	vmovss dword ptr [rcx + 72], xmm3
	vmovss dword ptr [rcx + 76], xmm15
	vmovupd xmmword ptr [rcx + 80], xmm13
	vmovsd qword ptr [rcx + 96], xmm14
	vmovups ymmword ptr [rcx + 104], ymm11
	vmovupd xmmword ptr [rcx + 136], xmm4
	mov byte ptr [rcx + 152], r11b
	mov word ptr [rcx + 154], r8w
.Lbfd1a:
	inc r9
	cmp r9, 32
	je .Lbef78
.Lbfd27:
	imul rax, r9, 5152
	movzx r15d, byte ptr [rax + rdi + 374536]
	test r15b, r15b
	je .Lbfd1a
	lea r10, [rax + rdi + 374536]
	mov rax, r14
	mov edx, 0
	sub rax, qword ptr [r10 + 8]
	mov ecx, dword ptr [r10 + 24]
	cmovae rdx, rax
	cmp ecx, 2
	jl .Lbfd80
	lea rax, [r10 + 32]
	mov qword ptr [rsp + 240], rax
	mov rax, qword ptr [r10 + 40]
	cmp rax, rdx
	jbe .Lbfd8a
	mov qword ptr [rsp + 216], rcx
	jmp .Lbfe73
	nop
.Lbfd80:
	test ecx, ecx
	jne .Lc0027
	jmp .Lbfd1a
.Lbfd8a:
	imul r13, rcx, 152
	lea rax, [r10 + 288]
	mov byte ptr [rsp + 272], r15b
	mov qword ptr [rsp + 192], r9
	lea rsi, [r10 + 40]
	mov qword ptr [rsp + 304], r10
	lea rbx, [8*rcx - 8]
	mov qword ptr [rsp + 184], rax
	lea rax, [r10 + 440]
	mov qword ptr [rsp + 216], rax
	add r13, -152
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lbfde0:
	mov rdi, qword ptr [rsp + 240]
	mov r12, rdx
	mov rdx, rbx
	mov r15, rsi
	mov r14, rcx
	vzeroupper
	call qword ptr [rip + memmove_ptr]
	mov rdi, qword ptr [rsp + 184]
	mov rsi, qword ptr [rsp + 216]
	mov rdx, r13
	call qword ptr [rip + memmove_ptr]
	cmp r14, 2
	jle .Lbffef
	mov rax, qword ptr [r15]
	mov rcx, r14
	mov rsi, r15
	add r13, -152
	add rbx, -8
	mov rdx, r12
	dec rcx
	cmp rax, r12
	jbe .Lbfde0
	mov r10, qword ptr [rsp + 304]
	mov r14, qword ptr [rsp + 264]
	mov r9, qword ptr [rsp + 192]
	movzx r15d, byte ptr [rsp + 272]
	lea rdi, [rip + clock_sample_table_v1003]
	mov qword ptr [rsp + 216], rcx
	mov dword ptr [r10 + 24], ecx
.Lbfe73:
	mov rcx, qword ptr [rsp + 240]
	mov rcx, qword ptr [rcx]
	sub rdx, rcx
	jb .Lc0039
	sub rax, rcx
	vmovq xmm8, qword ptr [r10 + 290]
	vmovq xmm12, qword ptr [r10 + 300]
	vmovupd xmm13, xmmword ptr [r10 + 352]
	vmovsd xmm14, qword ptr [r10 + 368]
	vmovups ymm11, ymmword ptr [r10 + 376]
	vmovss xmm15, dword ptr [r10 + 416]
	vmovsd xmm5, qword ptr [r10 + 432]
	vmovss xmm1, dword ptr [r10 + 436]
	vmovss xmm7, dword ptr [r10 + 336]
	movzx r8d, word ptr [r10 + 428]
	movzx ebx, word ptr [r10 + 288]
	movzx r13d, byte ptr [r10 + 420]
	movzx r11d, byte ptr [r10 + 426]
	mov r12d, dword ptr [r10 + 308]
	vmovq xmm0, rax
	.byte 0xc5,0xf9,0x62,0x05,0x41,0x64,0x9f,0x00
	movzx eax, byte ptr [r10 + 421]
	vsubpd xmm3, xmm0, xmmword ptr [rip + block_ab58e0]
	vmovsd xmm0, qword ptr [r10 + 408]
	mov dword ptr [rsp + 236], ebx
	mov byte ptr [rsp + 182], r13b
	mov byte ptr [rsp + 183], r11b
	mov byte ptr [rsp + 240], al
	mov eax, dword ptr [r10 + 422]
	mov word ptr [rsp + 206], r8w
	vmovaps ymmword ptr [rsp + 512], ymm11
	vmovdqa xmmword ptr [rsp + 464], xmm12
	vmovapd xmmword ptr [rsp + 448], xmm13
	vmovapd xmmword ptr [rsp + 432], xmm14
	vmovaps xmmword ptr [rsp + 416], xmm15
	vmovdqa xmmword ptr [rsp + 272], xmm8
	vmovapd xmmword ptr [rsp + 368], xmm5
	mov dword ptr [rsp + 184], eax
	vmovaps xmmword ptr [rsp + 384], xmm0
	test bl, 16
	jne .Lc0249
	vmovaps xmmword ptr [rsp + 352], xmm1
	vmovups xmm0, xmmword ptr [r10 + 312]
	vmovsd xmm1, qword ptr [r10 + 328]
	vmovapd xmmword ptr [rsp + 320], xmm3
	mov r14, rdx
	mov rbx, r9
	vmovaps xmmword ptr [rsp + 608], xmm0
	vmovsd qword ptr [rsp + 408], xmm1
	jmp .Lc02c7
.Lbffef:
	mov r10, qword ptr [rsp + 304]
	mov r14, qword ptr [rsp + 264]
	mov r9, qword ptr [rsp + 192]
	movzx r15d, byte ptr [rsp + 272]
	mov ecx, 1
	lea rdi, [rip + clock_sample_table_v1003]
	mov rdx, r12
	mov dword ptr [r10 + 24], 1
.Lc0027:
	sub rdx, qword ptr [r10 + 32]
	mov qword ptr [rsp + 216], rcx
	jae .Lc00f1
.Lc0039:
	movzx eax, byte ptr [r10 + 421]
	vpermpd ymm4, ymmword ptr [r10 + 408], 236
	vmovq xmm8, qword ptr [r10 + 290]
	vmovq xmm12, qword ptr [r10 + 300]
	vmovups xmm0, xmmword ptr [r10 + 312]
	vmovsd xmm2, qword ptr [r10 + 328]
	vmovss xmm7, dword ptr [r10 + 336]
	vmovsd xmm1, qword ptr [r10 + 340]
	vmovss xmm3, dword ptr [r10 + 348]
	vmovupd xmm13, xmmword ptr [r10 + 352]
	vmovsd xmm14, qword ptr [r10 + 368]
	vmovups ymm11, ymmword ptr [r10 + 376]
	vmovss xmm15, dword ptr [r10 + 416]
	movzx ebx, word ptr [r10 + 288]
	movzx r8d, word ptr [r10 + 428]
	mov r12d, dword ptr [r10 + 308]
	movzx r13d, byte ptr [r10 + 420]
	movzx r11d, byte ptr [r10 + 426]
	mov byte ptr [rsp + 240], al
	mov eax, dword ptr [r10 + 422]
	mov dword ptr [rsp + 184], eax
	mov al, 1
	jmp .Lc0960
.Lc00f1:
	vmovsd xmm5, qword ptr [r10 + 290]
	vmovss xmm0, dword ptr [r10 + 336]
	vmovsd xmm1, qword ptr [r10 + 340]
	mov r8, rdx
	movzx edx, byte ptr [r10 + 421]
	vmovss xmm3, dword ptr [r10 + 348]
	vpermpd ymm4, ymmword ptr [r10 + 408], 236
	vmovq xmm12, qword ptr [r10 + 300]
	vmovupd xmm8, xmmword ptr [r10 + 312]
	vmovsd xmm7, qword ptr [r10 + 328]
	vmovupd xmm13, xmmword ptr [r10 + 352]
	vmovsd xmm14, qword ptr [r10 + 368]
	vmovups ymm11, ymmword ptr [r10 + 376]
	vmovss xmm6, dword ptr [r10 + 392]
	vmovss xmm15, dword ptr [r10 + 416]
	movzx ebx, word ptr [r10 + 288]
	mov rax, qword ptr [r10 + 16]
	movzx ecx, byte ptr [r10 + 295]
	mov r12d, dword ptr [r10 + 308]
	movzx r13d, byte ptr [r10 + 420]
	movzx r11d, byte ptr [r10 + 426]
	mov byte ptr [rsp + 240], dl
	mov edx, dword ptr [r10 + 422]
	vmovapd xmmword ptr [rsp + 272], xmm5
	vandpd xmm5, xmm5, xmmword ptr [rip + online_client_block_ab8da0]
	vmovss dword ptr [rsp + 192], xmm0
	vcvtps2pd xmm0, xmm1
	mov dword ptr [rsp + 184], edx
	mov rdx, r8
	movzx r8d, word ptr [r10 + 428]
	vcvtss2sd xmm2, xmm3, xmm3
	cmp rdx, rax
	jbe .Lc01fa
	vxorps xmm9, xmm9, xmm9
	vcvtsi2sd xmm9, xmm9, rax
	vdivsd xmm9, xmm9, qword ptr [rip + online_client_long_aeedf0]
	mov al, 4
	jmp .Lc020e
.Lc01fa:
	vxorps xmm9, xmm9, xmm9
	vcvtsi2sd xmm9, xmm9, rdx
	vdivsd xmm9, xmm9, qword ptr [rip + online_client_long_aeedf0]
	mov al, 3
.Lc020e:
	vmovddup xmm10, xmm9
	vfmadd213sd xmm2, xmm9, xmm7
	vfmadd213pd xmm0, xmm10, xmm8
	test cl, cl
	je .Lc028b
	vextractf128 xmm5, ymm11, 1
	vblendps xmm6, xmm6, xmm5, 2
	vshufpd xmm5, xmm5, xmm5, 1
	vcvtps2pd xmm6, xmm6
	vcvtss2sd xmm5, xmm5, xmm5
	vfmadd231pd xmm13, xmm6, xmm10
	vfmadd231sd xmm14, xmm5, xmm9
	jmp .Lc093e
.Lc0249:
	vmovsd xmm2, qword ptr [r10 + 328]
	vmovups xmm0, xmmword ptr [r10 + 312]
	test byte ptr [r10 + 440], 16
	jne .Lc029d
	vmovapd xmm4, xmmword ptr [rsp + 384]
	vmovss xmm3, dword ptr [r10 + 348]
	vmovsd xmm1, qword ptr [r10 + 340]
	mov al, 2
	vunpcklpd xmm4, xmm4, xmm5
	jmp .Lc0960
.Lc028b:
	vmovss xmm7, dword ptr [rsp + 192]
	vmovapd xmm8, xmm5
	jmp .Lc0960
.Lc029d:
	mov r14, rdx
	mov rbx, r9
	vmovapd xmmword ptr [rsp + 320], xmm3
	vmovaps xmmword ptr [rsp + 352], xmm1
	vmovsd qword ptr [rsp + 408], xmm2
	vmovaps xmmword ptr [rsp + 608], xmm0
.Lc02c7:
	vmovups xmm0, xmmword ptr [r10 + 464]
	vmovss xmm1, dword ptr [rip + int_aeda20]
	mov qword ptr [rsp + 304], r10
	vmovss dword ptr [rsp + 192], xmm7
	vmovaps xmmword ptr [rsp + 640], xmm0
	vmovsd xmm0, qword ptr [r10 + 480]
	vmovsd qword ptr [rsp + 568], xmm0
	vmovss xmm0, dword ptr [r10 + 488]
	vsubss xmm0, xmm0, xmm7
	vzeroupper
	call qword ptr [rip + fmodf_ptr]
	vucomiss xmm0, dword ptr [rip + int_aee0fc]
	jbe .Lc032e
	vaddss xmm0, xmm0, dword ptr [rip + int_aee04c]
	jmp .Lc0344
.Lc032e:
	vmovss xmm1, dword ptr [rip + online_client_int_aedf64]
	vucomiss xmm1, xmm0
	jbe .Lc0344
	vaddss xmm0, xmm0, dword ptr [rip + int_aeda20]
.Lc0344:
	vmovapd xmm4, xmmword ptr [rsp + 320]
	vcvtsi2sd xmm1, xmm10, r14
	vmovss xmm3, dword ptr [rsp + 192]
	vshufpd xmm2, xmm4, xmm4, 1
	vaddsd xmm2, xmm2, xmm4
	vdivsd xmm1, xmm1, xmm2
	vmovapd xmmword ptr [rsp + 624], xmm1
	vcvtsd2ss xmm1, xmm1, xmm1
	vmovaps xmmword ptr [rsp + 320], xmm1
	vfmadd213ss xmm0, xmm1, xmm3
	vmovss xmm1, dword ptr [rip + int_aeda20]
	call qword ptr [rip + fmodf_ptr]
	vucomiss xmm0, dword ptr [rip + int_aee0fc]
	vmovaps xmm7, xmm0
	jbe .Lc0434
	vaddss xmm7, xmm7, dword ptr [rip + int_aee04c]
	vmovdqa xmm12, xmmword ptr [rsp + 464]
	vmovapd xmm13, xmmword ptr [rsp + 448]
	vmovapd xmm14, xmmword ptr [rsp + 432]
	vmovaps xmm15, xmmword ptr [rsp + 416]
	vmovaps ymm11, ymmword ptr [rsp + 512]
	vmovdqa xmm8, xmmword ptr [rsp + 272]
	vmovaps xmm4, xmmword ptr [rsp + 320]
	vmovaps xmm10, xmmword ptr [rsp + 368]
	movzx r8d, word ptr [rsp + 206]
	mov r9, rbx
	mov r14, qword ptr [rsp + 264]
	mov r10, qword ptr [rsp + 304]
	movzx r11d, byte ptr [rsp + 183]
	mov ebx, dword ptr [rsp + 236]
	movzx r13d, byte ptr [rsp + 182]
	lea rdi, [rip + clock_sample_table_v1003]
	jmp .Lc04ce
.Lc0434:
	vmovss xmm0, dword ptr [rip + online_client_int_aedf64]
	vmovdqa xmm12, xmmword ptr [rsp + 464]
	vmovapd xmm13, xmmword ptr [rsp + 448]
	vmovapd xmm14, xmmword ptr [rsp + 432]
	vmovaps xmm15, xmmword ptr [rsp + 416]
	vmovaps ymm11, ymmword ptr [rsp + 512]
	vmovdqa xmm8, xmmword ptr [rsp + 272]
	vmovaps xmm10, xmmword ptr [rsp + 368]
	mov r14, qword ptr [rsp + 264]
	mov r10, qword ptr [rsp + 304]
	movzx r11d, byte ptr [rsp + 183]
	lea rdi, [rip + clock_sample_table_v1003]
	mov r9, rbx
	vucomiss xmm0, xmm7
	jb .Lc04ac
	vaddss xmm7, xmm7, dword ptr [rip + int_aeda20]
.Lc04ac:
	vmovaps xmm4, xmmword ptr [rsp + 320]
	movzx r8d, word ptr [rsp + 206]
	mov ebx, dword ptr [rsp + 236]
	movzx r13d, byte ptr [rsp + 182]
.Lc04ce:
	vmovss xmm0, dword ptr [r10 + 348]
	vmovss xmm1, dword ptr [r10 + 500]
	vmovsd xmm6, qword ptr [r10 + 340]
	vmovsd xmm5, qword ptr [r10 + 492]
	vpextrb eax, xmm8, 7
	vmovss dword ptr [rsp + 348], xmm0
	vmovss dword ptr [rsp + 344], xmm1
	test eax, eax
	je .Lc0572
	cmp byte ptr [r10 + 449], 0
	je .Lc0572
	vmovss xmm0, dword ptr [r10 + 584]
	vmovss xmm1, dword ptr [rip + int_aeda20]
	vmovaps xmmword ptr [rsp + 576], xmm5
	vmovaps xmmword ptr [rsp + 592], xmm6
	vmovss dword ptr [rsp + 192], xmm7
	mov rbx, r9
	vsubss xmm0, xmm0, xmm10
	vzeroupper
	call qword ptr [rip + fmodf_ptr]
	vucomiss xmm0, dword ptr [rip + int_aee0fc]
	jbe .Lc0580
	vaddss xmm0, xmm0, dword ptr [rip + int_aee04c]
	vmovaps xmm1, xmmword ptr [rsp + 320]
	jmp .Lc059f
.Lc0572:
	vmovaps xmm9, xmmword ptr [rsp + 352]
	jmp .Lc0742
.Lc0580:
	vmovss xmm1, dword ptr [rip + online_client_int_aedf64]
	vucomiss xmm1, xmm0
	vmovaps xmm1, xmmword ptr [rsp + 320]
	jbe .Lc059f
	vaddss xmm0, xmm0, dword ptr [rip + int_aeda20]
.Lc059f:
	vmovaps xmm2, xmmword ptr [rsp + 368]
	vfmadd213ss xmm0, xmm1, xmm2
	vmovss xmm1, dword ptr [rip + int_aeda20]
	call qword ptr [rip + fmodf_ptr]
	vucomiss xmm0, dword ptr [rip + int_aee0fc]
	vmovaps xmm10, xmm0
	jbe .Lc0679
	vaddss xmm10, xmm10, dword ptr [rip + int_aee04c]
	vmovdqa xmm12, xmmword ptr [rsp + 464]
	vmovapd xmm13, xmmword ptr [rsp + 448]
	vmovapd xmm14, xmmword ptr [rsp + 432]
	vmovaps xmm15, xmmword ptr [rsp + 416]
	vmovaps ymm11, ymmword ptr [rsp + 512]
	vmovss xmm7, dword ptr [rsp + 192]
	vmovdqa xmm8, xmmword ptr [rsp + 272]
	vmovaps xmm4, xmmword ptr [rsp + 320]
	vmovaps xmm9, xmmword ptr [rsp + 352]
	vmovaps xmm6, xmmword ptr [rsp + 592]
	vmovaps xmm5, xmmword ptr [rsp + 576]
	movzx r8d, word ptr [rsp + 206]
	mov r9, rbx
	mov r14, qword ptr [rsp + 264]
	mov r10, qword ptr [rsp + 304]
	movzx r11d, byte ptr [rsp + 183]
	mov ebx, dword ptr [rsp + 236]
	movzx r13d, byte ptr [rsp + 182]
	lea rdi, [rip + clock_sample_table_v1003]
	jmp .Lc072f
.Lc0679:
	vmovss xmm0, dword ptr [rip + online_client_int_aedf64]
	vmovdqa xmm12, xmmword ptr [rsp + 464]
	vmovapd xmm13, xmmword ptr [rsp + 448]
	vmovapd xmm14, xmmword ptr [rsp + 432]
	vmovaps xmm15, xmmword ptr [rsp + 416]
	vmovaps ymm11, ymmword ptr [rsp + 512]
	vmovss xmm7, dword ptr [rsp + 192]
	vmovdqa xmm8, xmmword ptr [rsp + 272]
	vmovaps xmm9, xmmword ptr [rsp + 352]
	vmovaps xmm6, xmmword ptr [rsp + 592]
	vmovaps xmm5, xmmword ptr [rsp + 576]
	mov r14, qword ptr [rsp + 264]
	mov r10, qword ptr [rsp + 304]
	movzx r11d, byte ptr [rsp + 183]
	lea rdi, [rip + clock_sample_table_v1003]
	mov r9, rbx
	vucomiss xmm0, xmm10
	jb .Lc070d
	vaddss xmm10, xmm10, dword ptr [rip + int_aeda20]
.Lc070d:
	vmovaps xmm4, xmmword ptr [rsp + 320]
	movzx r8d, word ptr [rsp + 206]
	mov ebx, dword ptr [rsp + 236]
	movzx r13d, byte ptr [rsp + 182]
.Lc072f:
	vmovss xmm0, dword ptr [r10 + 588]
	vsubss xmm0, xmm0, xmm9
	vfmadd231ss xmm9, xmm4, xmm0
.Lc0742:
	vmovapd xmm2, xmmword ptr [rsp + 608]
	vmovapd xmm0, xmmword ptr [rsp + 640]
	vmovapd xmm1, xmmword ptr [rsp + 624]
	vpextrb ecx, xmm8, 5
	mov al, 2
	vsubpd xmm0, xmm0, xmm2
	vmovddup xmm3, xmm1
	vmovapd xmmword ptr [rsp + 304], xmm3
	vfmadd213pd xmm0, xmm3, xmm2
	vmovsd xmm3, qword ptr [rsp + 408]
	vmovsd xmm2, qword ptr [rsp + 568]
	vsubsd xmm2, xmm2, xmm3
	vfmadd213sd xmm2, xmm1, xmm3
	vsubps xmm1, xmm5, xmm6
	vbroadcastss xmm5, xmm4
	vmovss xmm3, dword ptr [rsp + 344]
	vfmadd213ps xmm1, xmm5, xmm6
	vmovss xmm6, dword ptr [rsp + 348]
	vsubss xmm3, xmm3, xmm6
	vfmadd213ss xmm3, xmm4, xmm6
	vmovddup xmm4, xmm10
	vinsertps xmm4, xmm4, xmm9, 48
	vblendps xmm4, xmm4, xmmword ptr [rsp + 384], 3
	test ecx, ecx
	je .Lc0952
	cmp byte ptr [r10 + 447], 0
	je .Lc0960
	vmovss dword ptr [rsp + 192], xmm7
	vmovups xmm7, xmmword ptr [r10 + 528]
	vxorps xmm10, xmm10, xmm10
	vmovshdup xmm9, xmm11
	vmovaps xmm8, xmm7
	vfmadd213ss xmm8, xmm11, xmm10
	vfmadd132ss xmm9, xmm8, dword ptr [r10 + 532]
	vshufpd xmm8, xmm11, xmm11, 1
	vfmadd132ss xmm8, xmm9, dword ptr [r10 + 536]
	vshufps xmm9, xmm11, xmm11, 255
	vbroadcastss xmm11, dword ptr [rip + int_aedad8]
	vfmadd132ss xmm9, xmm8, dword ptr [r10 + 540]
	vcmpltss xmm8, xmm9, xmm10
	vbroadcastss xmm9, dword ptr [rip + int_aedc74]
	vblendvps xmm8, xmm11, xmm9, xmm8
	vmovaps ymm11, ymmword ptr [rsp + 512]
	vbroadcastss xmm8, xmm8
	vfmsub213ps xmm8, xmm7, xmm11
	vfmadd213ps xmm8, xmm5, xmm11
	vmovaps xmm7, xmm8
	vmovshdup xmm9, xmm8
	vfmadd213ss xmm7, xmm8, xmm10
	vfmadd213ss xmm9, xmm9, xmm7
	vshufpd xmm7, xmm8, xmm8, 1
	vfmadd213ss xmm7, xmm7, xmm9
	vshufps xmm9, xmm8, xmm8, 255
	vfmadd213ss xmm9, xmm9, xmm7
	vmovss xmm7, dword ptr [rip + online_client_int_aee130]
	vsqrtss xmm9, xmm9, xmm9
	vucomiss xmm7, xmm9
	vmovaps xmm7, xmm11
	ja .Lc08b7
	vbroadcastss xmm7, xmm9
	vdivps xmm7, xmm8, xmm7
.Lc08b7:
	vmovsd xmm6, qword ptr [r10 + 520]
	vmovupd xmm8, xmmword ptr [r10 + 504]
	vmovaps xmm9, xmmword ptr [rsp + 384]
	vsubsd xmm6, xmm6, xmm14
	vfmadd231sd xmm14, xmm6, qword ptr [rsp + 624]
	vmovups xmm6, xmmword ptr [r10 + 544]
	vsubpd xmm8, xmm8, xmm13
	vfmadd231pd xmm13, xmm8, xmmword ptr [rsp + 304]
	vextractf128 xmm8, ymm11, 1
	vsubps xmm6, xmm6, xmm8
	vfmadd213ps xmm6, xmm5, xmm8
	vmovsd xmm8, qword ptr [r10 + 560]
	vinsertf128 ymm11, ymm7, xmm6, 1
	vsubps xmm8, xmm8, xmm9
	vfmadd213ps xmm8, xmm5, xmm9
	vmovss xmm5, dword ptr [r10 + 568]
	vmovsd xmm4, xmm4, xmm8
	vsubss xmm5, xmm5, xmm15
	vfmadd231ss xmm15, xmm5, dword ptr [rsp + 320]
.Lc093e:
	vmovss xmm7, dword ptr [rsp + 192]
	vmovdqa xmm8, xmmword ptr [rsp + 272]
	jmp .Lc0960
.Lc0952:
	vpand xmm8, xmm8, xmmword ptr [rip + online_client_block_ab8da0]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lc0960:
	lea edx, [r9 + 1]
	imul rcx, r9, 168
	mov byte ptr [rip + online_page_notice_kind_v1003], dl
	movsxd rdx, dword ptr [rsp + 216]
	mov rsi, qword ptr [r10 + 8*rdx + 24]
	mov rdx, r14
	mov byte ptr [rcx + rdi + 604856], r15b
	mov byte ptr [rcx + rdi + 604857], al
	mov dword ptr [rcx + rdi + 604860], 0
	sub rdx, rsi
	jbe .Lbfc90
	mov ax, 65535
	cmp rdx, 65535999
	ja .Lbfc92
	imul rax, rdx, 274877907
	shr rax, 38
	jmp .Lbfc92
.Lc09c5:
	lea rsi, [rsi + r9 + 343720]
	dec ecx
	inc edx
	mov rsi, qword ptr [rsi]
	jmp .Lc09ea
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc09e0:
	inc edx
	dec ecx
	je .Lbfc2e
.Lc09ea:
	mov edi, edx
	and edi, 7
	shl edi, 4
	mov r8, qword ptr [rdi + r9 + 343720]
	cmp r8, rsi
	jae .Lc09e0
	lea rax, [rdi + r9 + 343720]
	mov rsi, r8
	mov rax, qword ptr [rax + 8]
	jmp .Lc09e0
	.size online_client_tick_ba280, . - online_client_tick_ba280
.endif

// Sets the status message of the online menu and logs it.
.ifndef FROM_C_set_online_status_text_c0b50
	.section .text.set_online_status_text_c0b50,"ax",@progbits
	.globl set_online_status_text_c0b50
	.type set_online_status_text_c0b50,@function
set_online_status_text_c0b50:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	lea rdi, [rip + online_status_text_v1003]
	lea rdx, [rip + aS]
	mov esi, 96
	xor eax, eax
	mov rcx, rbx
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rip + aVi2getherS]
	mov rsi, rbx
	xor eax, eax
	mov byte ptr [rip + online_status_revision_v1003], 0
	call log_printf_7eef0
	movzx eax, byte ptr [rip + online_menu_revision_v1003]
	mov ecx, 1
	inc al
	movzx eax, al
	cmovne ecx, eax
	mov byte ptr [rip + online_menu_revision_v1003], cl
	mov byte ptr [rip + online_status_revision_v1003], cl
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
	.size set_online_status_text_c0b50, . - set_online_status_text_c0b50
.endif

// Asks the menu to open the on screen keyboard for an online text.
.ifndef FROM_C_open_online_keyboard_c0bc0
	.section .text.open_online_keyboard_c0bc0,"ax",@progbits
	.globl open_online_keyboard_c0bc0
	.type open_online_keyboard_c0bc0,@function
open_online_keyboard_c0bc0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 176
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov rbx, rdx
	mov r12, rsi
	mov r14d, edi
	movabs r15, 627065225288
	mov dword ptr [rbp - 44], 1
	mov dword ptr [rbp - 40], 0
	mov byte ptr [rbp - 34], 1
	mov byte ptr [rbp - 33], 1
	je .Lc0c21
	lea rsi, [rbp - 44]
	mov rdi, r15
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .Lc0f07
	jmp .Lc0c40
.Lc0c21:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 44]
	mov rsi, r15
	mov ecx, 4
	call read_game_memory_81670
	test eax, eax
	jne .Lc0f07
.Lc0c40:
	mov eax, 208508444
	add rax, qword ptr [rip + game_image_base_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lc0c72
	lea rsi, [rbp - 40]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .Lc0f07
	jmp .Lc0c91
.Lc0c72:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 40]
	mov rsi, rax
	mov ecx, 4
	call read_game_memory_81670
	test eax, eax
	jne .Lc0f07
.Lc0c91:
	mov eax, 208508448
	add rax, qword ptr [rip + game_image_base_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lc0cc3
	lea rsi, [rbp - 34]
	mov rdi, rax
	mov edx, 1
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .Lc0f07
	jmp .Lc0ce2
.Lc0cc3:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 34]
	mov rsi, rax
	mov ecx, 1
	call read_game_memory_81670
	test eax, eax
	jne .Lc0f07
.Lc0ce2:
	mov eax, 238560840
	add rax, qword ptr [rip + game_image_base_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lc0d14
	lea rsi, [rbp - 33]
	mov rdi, rax
	mov edx, 1
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .Lc0f07
	jmp .Lc0d33
.Lc0d14:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 33]
	mov rsi, rax
	mov ecx, 1
	call read_game_memory_81670
	test eax, eax
	jne .Lc0f07
.Lc0d33:
	mov eax, dword ptr [rbp - 44]
	test eax, eax
	je .Lc0d55
	mov ecx, dword ptr [rip + online_keyboard_target_v1003]
	test ecx, ecx
	je .Lc0ee7
	cmp rbx, qword ptr [rip + online_keyboard_timeout_at_v1003]
	jbe .Lc0ee7
.Lc0d55:
	test eax, eax
	jne .Lc0ecf
	cmp dword ptr [rbp - 40], 0
	je .Lc0ecf
	cmp byte ptr [rbp - 34], 0
	jne .Lc0ecf
	cmp byte ptr [rbp - 33], 0
	jne .Lc0ecf
	vxorps xmm0, xmm0, xmm0
	cmp r14d, 5
	mov eax, 100
	mov ecx, 159
	lea rsi, [r15 + 24]
	lea rdi, [rbp - 144]
	lea rdx, [r15 + 72]
	vmovups ymmword ptr [rbp - 208], ymm0
	mov qword ptr [rbp - 208], rsi
	mov rsi, r12
	vmovups ymmword ptr [rbp - 176], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 144], ymm0
	cmove ecx, eax
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 188], 4294967295
	mov qword ptr [rbp - 184], rdx
	vmovaps xmmword ptr [rbp - 176], xmm0
	mov dword ptr [rbp - 160], ecx
	mov qword ptr [rbp - 156], -1
	mov dword ptr [rbp - 148], 2
	vzeroupper
	call utf8_to_utf16_d2e10
	mov eax, 119996736
	add rax, qword ptr [rip + game_image_base_v1003]
	lea rdi, [r15 + 8]
	lea rsi, [rbp - 208]
	mov edx, 128
	mov dword ptr [rbp - 52], 2147483648
	mov dword ptr [rbp - 48], 1
	mov qword ptr [rbp - 72], 0
	mov qword ptr [rbp - 64], rax
	call write_menu_memory_947c0
	test eax, eax
	jne .Lc0f07
	lea rdi, [r15 + 4]
	lea rsi, [rbp - 52]
	mov edx, 4
	call write_menu_memory_947c0
	test eax, eax
	jne .Lc0f07
	lea rdi, [r15 + 176]
	lea rsi, [rbp - 72]
	mov edx, 8
	call write_menu_memory_947c0
	test eax, eax
	jne .Lc0f07
	lea rdi, [r15 - 8]
	lea rsi, [rbp - 64]
	mov edx, 8
	call write_menu_memory_947c0
	test eax, eax
	jne .Lc0f07
	lea rsi, [rbp - 48]
	mov rdi, r15
	mov edx, 4
	call write_menu_memory_947c0
	test eax, eax
	jne .Lc0f07
	mov dword ptr [rip + online_keyboard_purpose_v1003], r14d
	mov dword ptr [rip + online_keyboard_state_v1003], 1
	mov qword ptr [rip + online_client_long_367a3f0], rbx
	mov dword ptr [rip + online_keyboard_target_v1003], 0
	jmp .Lc0f07
.Lc0ecf:
	lea rdi, [rip + online_client_block_a87dac]
	mov dword ptr [rip + online_keyboard_target_v1003], 0
	call set_online_status_text_c0b50
	jmp .Lc0f07
.Lc0ee7:
	test ecx, ecx
	jne .Lc0ef9
	add rbx, 1000
	mov qword ptr [rip + online_keyboard_timeout_at_v1003], rbx
.Lc0ef9:
	mov dword ptr [rip + online_keyboard_target_v1003], r14d
	mov qword ptr [rip + online_keyboard_context_v1003], r12
.Lc0f07:
	add rsp, 176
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
	.size open_online_keyboard_c0bc0, . - open_online_keyboard_c0bc0
.endif

// Sends a leave message and clears the session state.
.ifndef FROM_C_leave_online_session_c1010
	.section .text.leave_online_session_c1010,"ax",@progbits
	.globl leave_online_session_c1010
	.type leave_online_session_c1010,@function
leave_online_session_c1010:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov eax, dword ptr [rip + online_session_status_v1003]
	test eax, eax
	je .Lc133a
	cmp eax, 3
	je .Lc133a
	mov r15d, esi
	mov r14, rdx
	mov rbx, rdi
	call leave_realtime_session_c9080
	lea rdi, [rip + aVi2getherLeftS]
	mov rsi, rbx
	xor eax, eax
	call log_printf_7eef0
	mov rbx, qword ptr [rip + memset_ptr]
	lea rdi, [rip + session_member_slots_v1003]
	mov edx, 2048
	xor esi, esi
	call rbx
	lea rdi, [rip + session_member_table_v1003]
	mov edx, 2064
	xor esi, esi
	mov dword ptr [rip + session_member_count_v1003], 0
	call rbx
	mov qword ptr [rip + data_4497c0c], 0
	mov qword ptr [rip + own_session_member_id_v1003], 0
	mov dword ptr [rip + roster_entry_count_v1003], 0
	mov dword ptr [rip + session_player_counts_v1003], 0
	mov word ptr [rip + session_voice_state_v1003], 0
	cmp qword ptr [rip + rejoin_deadline_at_v1003], 0
	jne .Lc112e
	mov byte ptr [rip + session_descriptor_v1003], 0
	mov byte ptr [rip + data_4497be5], 0
	mov byte ptr [rip + data_4497be6], 0
	mov byte ptr [rip + data_4497be7], 0
	mov byte ptr [rip + data_4497be8], 0
	mov byte ptr [rip + data_4497be9], 0
	mov byte ptr [rip + data_4497bea], 0
	mov byte ptr [rip + data_4497beb], 0
	mov byte ptr [rip + data_4497bec], 0
	mov byte ptr [rip + data_4497bed], 0
	mov byte ptr [rip + data_4497bee], 0
	mov byte ptr [rip + data_4497bef], 0
	mov byte ptr [rip + data_4497bf0], 0
	mov byte ptr [rip + data_4497bf1], 0
	mov byte ptr [rip + data_4497bf2], 0
	mov byte ptr [rip + data_4497bf3], 0
.Lc112e:
	test r15d, r15d
	je .Lc1141
	mov byte ptr [rip + data_4497836], r15b
	mov byte ptr [rip + data_4497856], 4
.Lc1141:
	mov byte ptr [rip + online_client_short_4497b98], 0
	mov byte ptr [rip + online_client_data_4497b99], 0
	mov byte ptr [rip + online_client_short_4497b9a], 0
	mov byte ptr [rip + online_client_data_4497b9b], 0
	mov byte ptr [rip + online_client_byte_4497b9c], 0
	mov byte ptr [rip + online_client_byte_4497b9d], 0
	mov byte ptr [rip + online_client_byte_4497b9e], 0
	mov byte ptr [rip + online_client_byte_4497b9f], 0
	mov byte ptr [rip + online_client_byte_4497ba0], 0
	mov byte ptr [rip + online_client_byte_4497ba1], 0
	mov byte ptr [rip + online_client_byte_4497ba2], 0
	mov byte ptr [rip + online_client_byte_4497ba3], 0
	mov byte ptr [rip + online_client_byte_4497ba4], 0
	mov byte ptr [rip + online_client_byte_4497ba5], 0
	mov byte ptr [rip + online_client_byte_4497ba6], 0
	mov byte ptr [rip + online_client_byte_4497ba7], 0
	mov byte ptr [rip + online_client_byte_4497ba8], 0
	mov byte ptr [rip + online_client_byte_4497ba9], 0
	mov byte ptr [rip + online_client_byte_4497baa], 0
	mov byte ptr [rip + online_client_byte_4497bab], 0
	mov byte ptr [rip + online_client_byte_4497bac], 0
	mov byte ptr [rip + online_client_byte_4497bad], 0
	mov byte ptr [rip + online_client_byte_4497bae], 0
	mov byte ptr [rip + online_client_byte_4497baf], 0
	mov byte ptr [rip + online_client_byte_4497bb0], 0
	mov byte ptr [rip + online_client_byte_4497bb1], 0
	mov byte ptr [rip + online_client_byte_4497bb2], 0
	mov byte ptr [rip + online_client_byte_4497bb3], 0
	mov byte ptr [rip + online_client_byte_4497bb4], 0
	mov byte ptr [rip + online_client_byte_4497bb5], 0
	mov byte ptr [rip + online_client_byte_4497bb6], 0
	mov byte ptr [rip + online_client_byte_4497bb7], 0
	mov byte ptr [rip + online_client_byte_4497bb8], 0
	mov byte ptr [rip + online_client_byte_4497bb9], 0
	mov byte ptr [rip + online_client_byte_4497bba], 0
	mov byte ptr [rip + online_client_byte_4497bbb], 0
	mov byte ptr [rip + online_client_byte_4497bbc], 0
	mov byte ptr [rip + online_client_byte_4497bbd], 0
	mov byte ptr [rip + online_client_byte_4497bbe], 0
	mov byte ptr [rip + online_client_byte_4497bbf], 0
	mov byte ptr [rip + online_client_byte_4497bc0], 0
	mov byte ptr [rip + online_client_byte_4497bc1], 0
	mov byte ptr [rip + online_client_byte_4497bc2], 0
	mov byte ptr [rip + online_client_byte_4497bc3], 0
	mov byte ptr [rip + online_client_byte_4497bc4], 0
	mov byte ptr [rip + online_client_byte_4497bc5], 0
	mov byte ptr [rip + online_client_byte_4497bc6], 0
	mov byte ptr [rip + online_client_byte_4497bc7], 0
	mov byte ptr [rip + online_client_byte_4497bc8], 0
	mov byte ptr [rip + online_client_byte_4497bc9], 0
	mov byte ptr [rip + online_client_byte_4497bca], 0
	mov byte ptr [rip + online_client_byte_4497bcb], 0
	mov dword ptr [rip + session_request_state_v1003], 0
	cmp dword ptr [rip + is_online_connected_v1003], 2
	jne .Lc1330
	movzx eax, word ptr [rip + online_client_data_4497b3e]
	movabs rcx, 8589934596
	add r14, 500
	lea rsi, [rip + online_client_short_4497b98]
	mov edi, 23
	mov edx, 4
	inc eax
	mov word ptr [rip + online_client_data_4497b3e], ax
	mov dword ptr [rip + online_session_status_v1003], 3
	mov byte ptr [rip + session_state_code_v1003], 23
	mov qword ptr [rip + session_request_state_v1003], rcx
	mov qword ptr [rip + session_retry_at_v1003], r14
	mov word ptr [rip + online_client_short_4497b98], ax
	mov word ptr [rip + online_client_short_4497b9a], 0
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp send_encrypted_packet_cec90
.Lc1330:
	mov dword ptr [rip + online_session_status_v1003], 0
.Lc133a:
	add rsp, 8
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
	.size leave_online_session_c1010, . - leave_online_session_c1010
.endif

// Fills the status block the menu shows from the session state.
.ifndef FROM_C_build_online_status_block_c1350
	.section .text.build_online_status_block_c1350,"ax",@progbits
	.globl build_online_status_block_c1350
	.type build_online_status_block_c1350,@function
build_online_status_block_c1350:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, dword ptr [rip + online_session_status_v1003]
	cmp ebx, 1
	mov esi, ebx
	sete r14b
	cmp dword ptr [rip + data_4497c0c], 0
	setne al
	xor ecx, ecx
	cmp ebx, 3
	sete dl
	or esi, 2
	cmp esi, 3
	jne .Lc162d
	mov cl, dl
	lea ecx, [rcx + 4*rcx + 3]
.Lc138e:
	cmp cl, 3
	mov byte ptr [rip + online_client_data_4497834], cl
	sete cl
	add cl, cl
.Lc139c:
	mov byte ptr [rip + online_client_data_4497835], cl
	and byte ptr [rip + data_4497826], -7
	movsxd r15, dword ptr [rip + session_member_count_v1003]
	test r15, r15
	jle .Lc1442
	movzx ecx, word ptr [rip + own_roster_id_v1003]
	movzx edx, word ptr [rip + data_4497c26]
	movzx esi, word ptr [rip + online_ping_ms_v1003]
	mov rdi, r15
	xor r8d, r8d
	lea r9, [rip + session_member_slots_v1003]
	shl rdi, 5
	jmp .Lc13f9
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc13f0:
	add r8, 32
	cmp rdi, r8
	je .Lc1442
.Lc13f9:
	movzx r10d, word ptr [r8 + r9]
	cmp r10w, cx
	sete r11b
	cmp r10w, dx
	sete r12b
	add r12b, r12b
	or r12b, r11b
	mov byte ptr [r8 + r9 + 4], r12b
	cmp r10w, cx
	jne .Lc13f0
	vmovups xmm0, xmmword ptr [rip + data_4497858]
	mov r10, qword ptr [rip + online_client_data_4497868]
	mov word ptr [r8 + r9 + 2], si
	mov qword ptr [r8 + r9 + 24], r10
	vmovups xmmword ptr [r8 + r9 + 8], xmm0
	jmp .Lc13f0
.Lc1442:
	and r14b, al
	cmp r15d, 8
	mov edx, 8
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + online_client_data_4497870]
	lea rsi, [rip + session_member_slots_v1003]
	cmovl edx, r15d
	vmovups ymmword ptr [rip + online_client_data_4497950], ymm0
	vmovups ymmword ptr [rip + online_client_data_4497930], ymm0
	vmovups ymmword ptr [rip + online_client_data_4497910], ymm0
	vmovups ymmword ptr [rip + online_client_data_44978f0], ymm0
	vmovups ymmword ptr [rip + online_client_data_44978d0], ymm0
	vmovups ymmword ptr [rip + online_client_data_44978b0], ymm0
	vmovups ymmword ptr [rip + online_client_data_4497890], ymm0
	vmovups ymmword ptr [rip + online_client_data_4497870], ymm0
	shl rdx, 5
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	cmp ebx, 2
	jne .Lc14c4
	movzx esi, byte ptr [rip + data_4497c2f]
	mov cl, 1
	mov edx, r15d
	jmp .Lc14df
.Lc14c4:
	mov edx, dword ptr [rip + online_client_data_4497c30]
	movzx esi, byte ptr [rip + data_4497c2f]
	xor eax, eax
	test r14b, r14b
	mov ecx, r14d
	cmove edx, eax
	cmove esi, eax
.Lc14df:
	mov eax, dword ptr [rip + own_roster_id_v1003]
	mov byte ptr [rip + online_client_data_4497837], dl
	mov edi, dword ptr [rip + own_session_member_id_v1003]
	movzx edx, word ptr [rip + data_4497c26]
	test ebx, ebx
	mov byte ptr [rip + online_client_data_4497855], sil
	movzx esi, word ptr [rip + roster_entry_count_v1003]
	mov r8d, eax
	cmove edi, ebx
	cmove r8d, ebx
	xor r9d, r9d
	cmp ebx, 2
	mov dword ptr [rip + data_4497838], edi
	cmovne dx, r9w
	mov word ptr [rip + online_client_data_449783c], r8w
	cmovne si, r9w
	mov word ptr [rip + online_client_data_449783e], dx
	movzx edx, word ptr [rip + online_ping_ms_v1003]
	mov word ptr [rip + online_status_block_b_v1003], si
	mov word ptr [rip + data_4497842], dx
	movzx edx, byte ptr [rip + session_player_counts_v1003]
	cmovne edx, r9d
	mov byte ptr [rip + online_client_data_4497854], dl
	mov edx, dword ptr [rip + is_online_connected_v1003]
	mov byte ptr [rip + data_4497857], 3
	cmp edx, 2
	jne .Lc15df
	cmp dword ptr [rip + login_state_v1003], 4
	movzx edx, byte ptr [rip + online_server_index_v1003]
	mov word ptr [rip + online_client_data_4497972], 769
	mov byte ptr [rip + online_client_data_449797a], dl
	jne .Lc1646
	cmp dword ptr [rip + is_logged_in_v1003], 0
	je .Lc1674
	movzx esi, word ptr [rip + published_session_id_v1003]
	xor edx, edx
	cmp si, word ptr [rip + online_session_id_v1003]
	jne .Lc1676
	cmp dword ptr [rip + data_4ef4af8], 0
	jne .Lc1676
	cmp dword ptr [rip + account_request_length_v1003], 0
	sete sil
	cmp byte ptr [rip + account_request_type_v1003], 34
	setne dl
	or dl, sil
	jmp .Lc1676
.Lc15df:
	cmp edx, 1
	sete sil
	cmp dword ptr [rip + online_client_data_4497b5c], 0
	setne dil
	and dil, sil
	mov byte ptr [rip + online_client_data_4497972], dil
	mov byte ptr [rip + online_client_data_4497973], 0
	test edx, edx
	je .Lc160c
	mov edx, dword ptr [rip + online_server_index_v1003]
.Lc160c:
	vxorps xmm0, xmm0, xmm0
	mov byte ptr [rip + online_client_data_449797a], dl
	mov qword ptr [rip + online_client_data_449798c], 0
	xor edx, edx
	vmovups xmmword ptr [rip + online_client_data_449797c], xmm0
	jmp .Lc1676
.Lc162d:
	cmp ebx, 2
	jne .Lc164a
	cmp dword ptr [rip + session_member_count_v1003], 2
	setge cl
	add cl, cl
	or cl, 4
	jmp .Lc138e
.Lc1646:
	xor edx, edx
	jmp .Lc1676
.Lc164a:
	mov edx, dword ptr [rip + is_online_connected_v1003]
	cmp edx, 2
	jne .Lc16e6
	mov byte ptr [rip + online_client_data_4497834], 2
	mov cl, 1
	cmp dword ptr [rip + data_4497830], 1
	je .Lc139c
	jmp .Lc16f8
.Lc1674:
	mov dl, 1
.Lc1676:
	xor esi, esi
	test cl, cl
	movzx ecx, byte ptr [rip + data_4497c31]
	movzx edi, byte ptr [rip + session_voice_state_v1003]
	mov r8d, dword ptr [rip + roster_member_total_v1003]
	movzx r9d, byte ptr [rip + byte_50cbeab]
	mov byte ptr [rip + online_client_data_4497974], dl
	cmove eax, esi
	mov byte ptr [rip + online_client_data_4497977], al
	cmove ecx, esi
	cmove edi, esi
	test r14b, r14b
	cmove r8d, esi
	cmove r9d, esi
	cmp ebx, 2
	mov byte ptr [rip + online_client_data_4497975], cl
	mov byte ptr [rip + online_client_data_4497976], dil
	cmove r8d, r15d
	cmove r9d, r15d
	mov byte ptr [rip + online_client_data_4497978], r8b
	mov byte ptr [rip + online_client_data_4497979], r9b
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lc16e6:
	mov cl, 1
	cmp edx, 1
	sete byte ptr [rip + online_client_data_4497834]
	je .Lc139c
.Lc16f8:
	xor ecx, ecx
	jmp .Lc139c
	int3
	.size build_online_status_block_c1350, . - build_online_status_block_c1350
.endif

// Writes changed parts of the status block to the menu.
.ifndef FROM_C_publish_online_status_c1700
	.section .text.publish_online_status_c1700,"ax",@progbits
	.globl publish_online_status_c1700
	.type publish_online_status_c1700,@function
publish_online_status_c1700:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + online_client_data_4497834]
	lea rsi, [rip + online_client_data_4497c7c]
	mov edx, 364
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .Lc17bd
	mov rcx, qword ptr [rip + online_box_address_v1003]
	lea rax, [rcx + 20]
	lea rdx, [rcx + 384]
	dec rcx
	cmp rcx, rax
	setb cl
	cmp rdx, rax
	setae dl
	test dl, cl
	jne .Lc177a
	mov ecx, dword ptr [rip + online_box_write_count_v1003]
	lea edx, [rcx + 1]
	mov dword ptr [rip + online_box_write_count_v1003], edx
	test ecx, ecx
	jne .Lc17bd
	mov rdx, rax
	lea rdi, [rip + aVi2getherWrite]
	mov esi, 3
	mov ecx, 364
	xor eax, eax
	call log_printf_7eef0
	jmp .Lc17bd
.Lc177a:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lc1855
	lea rsi, [rip + online_client_data_4497834]
	mov rdi, rax
	mov edx, 364
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .Lc17bd
.Lc17a4:
	lea rdi, [rip + online_client_data_4497c7c]
	lea rsi, [rip + online_client_data_4497834]
	mov edx, 364
	call qword ptr [rip + memcpy_ptr]
.Lc17bd:
	movzx eax, word ptr [rip + data_4497826]
	cmp ax, word ptr [rip + online_client_data_4497c6e]
	je .Lc18a8
	mov rcx, qword ptr [rip + online_box_address_v1003]
	lea rax, [rcx + 6]
	lea rdx, [rcx + 8]
	lea rsi, [rcx + 384]
	cmp rdx, rsi
	ja .Lc1825
	cmp rdx, rax
	jb .Lc1825
	dec rcx
	cmp rcx, rax
	jae .Lc1825
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lc187c
	lea rsi, [rip + data_4497826]
	mov rdi, rax
	mov edx, 2
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .Lc18a8
	jmp .Lc189a
.Lc1825:
	mov ecx, dword ptr [rip + online_box_write_count_v1003]
	lea edx, [rcx + 1]
	mov dword ptr [rip + online_box_write_count_v1003], edx
	test ecx, ecx
	jne .Lc18a8
	mov rdx, rax
	lea rdi, [rip + aVi2getherWrite]
	mov esi, 3
	mov ecx, 2
	xor eax, eax
	call log_printf_7eef0
	jmp .Lc18a8
.Lc1855:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + online_client_data_4497834]
	mov rsi, rax
	mov ecx, 364
	call write_game_memory_83b50
	test eax, eax
	jne .Lc17bd
	jmp .Lc17a4
.Lc187c:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + data_4497826]
	mov rsi, rax
	mov ecx, 2
	call write_game_memory_83b50
	test eax, eax
	jne .Lc18a8
.Lc189a:
	movzx eax, word ptr [rip + data_4497826]
	mov word ptr [rip + online_client_data_4497c6e], ax
.Lc18a8:
	mov eax, dword ptr [rip + data_4497830]
	cmp eax, dword ptr [rip + online_client_data_4497c78]
	je .Lc1904
	mov rcx, qword ptr [rip + online_box_address_v1003]
	lea rax, [rcx + 16]
	lea rdx, [rcx + 20]
	lea rsi, [rcx + 384]
	cmp rdx, rsi
	ja .Lc1906
	cmp rdx, rax
	jb .Lc1906
	dec rcx
	cmp rcx, rax
	jae .Lc1906
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lc1935
	lea rsi, [rip + data_4497830]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	je .Lc1953
.Lc1904:
	pop rbp
	ret
.Lc1906:
	mov ecx, dword ptr [rip + online_box_write_count_v1003]
	lea edx, [rcx + 1]
	mov dword ptr [rip + online_box_write_count_v1003], edx
	test ecx, ecx
	jne .Lc1904
	mov rdx, rax
	lea rdi, [rip + aVi2getherWrite]
	mov esi, 3
	mov ecx, 4
	xor eax, eax
	pop rbp
	jmp log_printf_7eef0
.Lc1935:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + data_4497830]
	mov rsi, rax
	mov ecx, 4
	call write_game_memory_83b50
	test eax, eax
	jne .Lc1904
.Lc1953:
	mov eax, dword ptr [rip + data_4497830]
	mov dword ptr [rip + online_client_data_4497c78], eax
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
	.size publish_online_status_c1700, . - publish_online_status_c1700
.endif

// Clears the session and reports why the server connection failed.
.ifndef FROM_C_handle_server_failure_c1970
	.section .text.handle_server_failure_c1970,"ax",@progbits
	.globl handle_server_failure_c1970
	.type handle_server_failure_c1970,@function
handle_server_failure_c1970:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, esi
	mov r14d, edi
	cmp edi, 23
	ja .Lc1994
	mov eax, r14d
	lea rcx, [rip + online_client_pointer_a39750]
	mov rsi, qword ptr [rcx + 8*rax]
	jmp .Lc199b
.Lc1994:
	lea rsi, [rip + text_a796d4]
.Lc199b:
	lea rdi, [rip + aVi2getherServe]
	xor eax, eax
	call log_printf_7eef0
	mov dword ptr [rip + is_online_connected_v1003], 0
	mov eax, dword ptr [rip + online_session_status_v1003]
	and eax, -3
	cmp eax, 1
	jne .Lc1a31
	mov r15, qword ptr [rip + memset_ptr]
	lea rdi, [rip + session_member_slots_v1003]
	mov edx, 2048
	xor esi, esi
	call r15
	lea rdi, [rip + session_member_table_v1003]
	mov edx, 2064
	xor esi, esi
	mov dword ptr [rip + session_member_count_v1003], 0
	call r15
	mov dword ptr [rip + has_roster_sequence_v1003], 0
	mov qword ptr [rip + own_session_member_id_v1003], 0
	mov dword ptr [rip + roster_entry_count_v1003], 0
	mov dword ptr [rip + session_player_counts_v1003], 0
	mov word ptr [rip + session_voice_state_v1003], 0
	mov qword ptr [rip + online_session_status_v1003], 0
.Lc1a31:
	cmp byte ptr [rip + session_phase_v1003], 0
	je .Lc1a49
	neg r14d
	mov esi, ebx
	mov edi, r14d
	call finish_session_rejoin_c2420
	jmp .Lc1a56
.Lc1a49:
	mov byte ptr [rip + data_4497836], r14b
	mov byte ptr [rip + data_4497856], bl
.Lc1a56:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp close_online_connection_c7dd0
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
	.size handle_server_failure_c1970, . - handle_server_failure_c1970
.endif

// Unsure: resolves the server address and starts the chosen transport to it.
.ifndef FROM_C_start_server_transport_c1cc0
	.section .text.start_server_transport_c1cc0,"ax",@progbits
	.globl start_server_transport_c1cc0
	.type start_server_transport_c1cc0,@function
start_server_transport_c1cc0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 64
	cmp edi, 2
	je .Lc1cf2
	cmp edi, 1
	jne .Lc1d3b
	movzx eax, word ptr [rip + tunnel_server_port_v1003]
	test ax, ax
	je .Lc1f12
	rol ax, 8
	movzx eax, ax
	jmp .Lc1cf7
.Lc1cf2:
	mov eax, 20227
.Lc1cf7:
	cmp dword ptr [rip + is_tunnel_thread_started_v1003], 0
	je .Lc1d11
	mov dword ptr [rip + is_tunnel_thread_started_v1003], 0
	lock
	inc dword ptr [rip + tunnel_generation_v1003]
.Lc1d11:
	vmovups xmm0, xmmword ptr [rip + tunnel_server_address_v1003]
	vmovups xmmword ptr [rip + online_server_address_v1003], xmm0
	movbe word ptr [rip + online_client_data_4497a52], ax
	mov byte ptr [rip + online_server_index_v1003], dil
.Lc1d31:
	mov eax, 1
	jmp .Lc1f14
.Lc1d3b:
	vmovups xmm0, xmmword ptr [rip + online_client_block_ab9370]
	cmp dword ptr [rip + is_tunnel_thread_started_v1003], 0
	mov dword ptr [rbp - 36], 16
	vmovaps xmmword ptr [rbp - 64], xmm0
	je .Lc1d85
	mov ecx, dword ptr [rip + tunnel_active_generation_v1003]
	mov eax, dword ptr [rip + is_tunnel_thread_started_v1003]
	cmp ecx, dword ptr [rip + tunnel_generation_v1003]
	jne .Lc1ed6
	test eax, eax
	je .Lc1d85
	mov dword ptr [rip + is_tunnel_thread_started_v1003], 0
	lock
	inc dword ptr [rip + tunnel_generation_v1003]
.Lc1d85:
	mov r12d, edi
	mov edi, 1
	mov esi, 83632
	call qword ptr [rip + calloc_ptr]
	test rax, rax
	je .Lc1f12
	lea rsi, [rbp - 80]
	mov edi, 4
	mov rbx, rax
	mov dword ptr [rax + 12], 4294967295
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 80], 1000
	vmovups xmm0, xmmword ptr [rip + online_client_block_a92752]
	mov edi, 2
	mov esi, 2
	mulx rcx, rcx, qword ptr [rbp - 72]
	xor edx, edx
	shr rcx, 18
	lea rax, [rax + rcx + 7000]
	mov qword ptr [rbx + 40], rax
	mov dword ptr [rbx + 176], 443
	vmovups xmmword ptr [rbx + 48], xmm0
	mov dword ptr [rbx + 64], 6513454
	call qword ptr [rip + socket_ptr]
	mov dword ptr [rbx + 8], eax
	test eax, eax
	js .Lc1eb9
	lea rsi, [rbp - 64]
	mov edi, eax
	mov edx, 16
	mov r14d, eax
	call qword ptr [rip + bind_ptr]
	test eax, eax
	jne .Lc1eb0
	lea rsi, [rbp - 64]
	lea rdx, [rbp - 36]
	mov edi, r14d
	call qword ptr [rip + getsockname_ptr]
	test eax, eax
	jne .Lc1eb0
	mov eax, 1
	lea r14, [rbp - 88]
	lock
	xadd dword ptr [rip + tunnel_generation_v1003], eax
	mov rdi, r14
	inc eax
	mov dword ptr [rbx], eax
	call qword ptr [rip + pthread_attr_init_ptr]
	mov rdi, r14
	mov esi, 1
	call qword ptr [rip + pthread_attr_setdetachstate_ptr]
	mov esi, 262144
	mov rdi, r14
	call qword ptr [rip + pthread_attr_setstacksize_ptr]
	lea rdx, [rip + websocket_tunnel_thread_c82e0]
	lea rdi, [rbp - 96]
	mov rsi, r14
	mov rcx, rbx
	call qword ptr [rip + pthread_create_ptr]
	mov rdi, r14
	mov r15d, eax
	call qword ptr [rip + pthread_attr_destroy_ptr]
	test r15d, r15d
	je .Lc1ec4
	mov r14d, dword ptr [rbx + 8]
.Lc1eb0:
	mov edi, r14d
	call qword ptr [rip + close_ptr]
.Lc1eb9:
	mov rdi, rbx
	call qword ptr [rip + free_ptr]
	jmp .Lc1f12
.Lc1ec4:
	movbe ax, word ptr [rbp - 62]
	mov edi, r12d
	movzx eax, ax
	mov dword ptr [rip + is_tunnel_thread_started_v1003], eax
.Lc1ed6:
	test eax, eax
	je .Lc1f12
	cmp edi, 3
	jne .Lc1cf7
	vmovups xmm0, xmmword ptr [rip + tunnel_server_address_v1003]
	vmovups xmmword ptr [rip + online_server_address_v1003], xmm0
	movbe word ptr [rip + online_client_data_4497a52], ax
	mov byte ptr [rip + online_server_index_v1003], 3
	mov dword ptr [rip + online_client_data_4497a54], 16777343
	jmp .Lc1d31
.Lc1f12:
	xor eax, eax
.Lc1f14:
	add rsp, 64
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
	.size start_server_transport_c1cc0, . - start_server_transport_c1cc0
.endif

// Saves what is needed and resets state to join the session again.
.ifndef FROM_C_begin_session_rejoin_c1f30
	.section .text.begin_session_rejoin_c1f30,"ax",@progbits
	.globl begin_session_rejoin_c1f30
	.type begin_session_rejoin_c1f30,@function
begin_session_rejoin_c1f30:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	movzx r12d, byte ptr [rip + session_player_counts_v1003]
	mov rbx, rdx
	mov r14d, esi
	mov r15, rdi
	call leave_realtime_session_c9080
	lea rdi, [rip + aVi2getherSOnTh]
	mov rsi, r15
	xor eax, eax
	call log_printf_7eef0
	cmp r12b, 1
	je .Lc1f74
	mov eax, dword ptr [rip + own_session_member_id_v1003]
	mov dword ptr [rip + session_identifier_v1003], eax
.Lc1f74:
	mov r15, qword ptr [rip + memset_ptr]
	lea rdi, [rip + session_member_slots_v1003]
	mov edx, 2048
	xor esi, esi
	call r15
	lea rdi, [rip + session_member_table_v1003]
	mov edx, 2064
	xor esi, esi
	mov dword ptr [rip + session_member_count_v1003], 0
	call r15
	mov dword ptr [rip + has_roster_sequence_v1003], 0
	mov qword ptr [rip + own_session_member_id_v1003], 0
	mov dword ptr [rip + roster_entry_count_v1003], 0
	mov dword ptr [rip + session_player_counts_v1003], 0
	mov word ptr [rip + session_voice_state_v1003], 0
	mov qword ptr [rip + online_session_status_v1003], 0
	mov byte ptr [rip + online_client_short_4497b98], 0
	mov byte ptr [rip + online_client_data_4497b99], 0
	mov byte ptr [rip + online_client_short_4497b9a], 0
	mov byte ptr [rip + online_client_data_4497b9b], 0
	mov byte ptr [rip + online_client_byte_4497b9c], 0
	mov byte ptr [rip + online_client_byte_4497b9d], 0
	mov byte ptr [rip + online_client_byte_4497b9e], 0
	mov byte ptr [rip + online_client_byte_4497b9f], 0
	mov byte ptr [rip + online_client_byte_4497ba0], 0
	mov byte ptr [rip + online_client_byte_4497ba1], 0
	mov byte ptr [rip + online_client_byte_4497ba2], 0
	mov byte ptr [rip + online_client_byte_4497ba3], 0
	mov byte ptr [rip + online_client_byte_4497ba4], 0
	mov byte ptr [rip + online_client_byte_4497ba5], 0
	mov byte ptr [rip + online_client_byte_4497ba6], 0
	mov byte ptr [rip + online_client_byte_4497ba7], 0
	mov byte ptr [rip + online_client_byte_4497ba8], 0
	mov byte ptr [rip + online_client_byte_4497ba9], 0
	mov byte ptr [rip + online_client_byte_4497baa], 0
	mov byte ptr [rip + online_client_byte_4497bab], 0
	mov byte ptr [rip + online_client_byte_4497bac], 0
	mov byte ptr [rip + online_client_byte_4497bad], 0
	mov byte ptr [rip + online_client_byte_4497bae], 0
	mov byte ptr [rip + online_client_byte_4497baf], 0
	mov byte ptr [rip + online_client_byte_4497bb0], 0
	mov byte ptr [rip + online_client_byte_4497bb1], 0
	mov byte ptr [rip + online_client_byte_4497bb2], 0
	mov byte ptr [rip + online_client_byte_4497bb3], 0
	mov byte ptr [rip + online_client_byte_4497bb4], 0
	mov byte ptr [rip + online_client_byte_4497bb5], 0
	mov byte ptr [rip + online_client_byte_4497bb6], 0
	mov byte ptr [rip + online_client_byte_4497bb7], 0
	mov byte ptr [rip + online_client_byte_4497bb8], 0
	mov byte ptr [rip + online_client_byte_4497bb9], 0
	mov byte ptr [rip + online_client_byte_4497bba], 0
	mov byte ptr [rip + online_client_byte_4497bbb], 0
	mov byte ptr [rip + online_client_byte_4497bbc], 0
	mov byte ptr [rip + online_client_byte_4497bbd], 0
	mov byte ptr [rip + online_client_byte_4497bbe], 0
	mov byte ptr [rip + online_client_byte_4497bbf], 0
	mov byte ptr [rip + online_client_byte_4497bc0], 0
	mov byte ptr [rip + online_client_byte_4497bc1], 0
	mov byte ptr [rip + online_client_byte_4497bc2], 0
	mov byte ptr [rip + online_client_byte_4497bc3], 0
	mov byte ptr [rip + online_client_byte_4497bc4], 0
	mov byte ptr [rip + online_client_byte_4497bc5], 0
	mov byte ptr [rip + online_client_byte_4497bc6], 0
	mov byte ptr [rip + online_client_byte_4497bc7], 0
	mov byte ptr [rip + online_client_byte_4497bc8], 0
	mov byte ptr [rip + online_client_byte_4497bc9], 0
	mov byte ptr [rip + online_client_byte_4497bca], 0
	mov byte ptr [rip + online_client_byte_4497bcb], 0
	mov dword ptr [rip + session_request_state_v1003], 0
	test r14d, r14d
	je .Lc2164
	call close_online_connection_c7dd0
.Lc2164:
	xor eax, eax
	cmp r12b, 1
	lea rcx, [rbx + 60000]
	sete al
	or byte ptr [rip + data_4497826], 32
	mov qword ptr [rip + rejoin_deadline_at_v1003], rcx
	mov qword ptr [rip + rejoin_next_try_at_v1003], rbx
	lea eax, [rax + 2*rax + 4]
	mov byte ptr [rip + online_client_byte_4497c48], al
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
	.size begin_session_rejoin_c1f30, . - begin_session_rejoin_c1f30
.endif

// Ends a rejoin attempt, reporting success or why there is no way back.
.ifndef FROM_C_finish_session_rejoin_c2420
	.section .text.finish_session_rejoin_c2420,"ax",@progbits
	.globl finish_session_rejoin_c2420
	.type finish_session_rejoin_c2420,@function
finish_session_rejoin_c2420:
	cmp qword ptr [rip + rejoin_deadline_at_v1003], 0
	movzx eax, byte ptr [rip + session_phase_v1003]
	setne cl
	test al, al
	setne dl
	and dl, cl
	cmp dl, 1
	jne .Lc24af
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	lea eax, [rdi + 18]
	mov word ptr [rip + session_phase_v1003], 0
	cmp eax, 18
	ja .Lc2587
	mov ecx, 164933
	bt ecx, eax
	jae .Lc24d1
	lea rsi, [rbp - 40]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 40], 1000
	mulx rcx, rcx, qword ptr [rbp - 32]
	shr rcx, 18
	lea rax, [rax + rcx + 2000]
	mov qword ptr [rip + rejoin_next_try_at_v1003], rax
.Lc24a4:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lc24af:
	cmp dword ptr [rip + data_4497830], 1
	jne .Lc2586
	mov dword ptr [rip + data_4497830], edi
	test edi, edi
	js .Lc24fc
	add al, -5
	cmp al, -3
	jbe .Lc250d
	jmp .Lc257d
.Lc24d1:
	cmp eax, 18
	jne .Lc2587
	lea rdi, [rip + aVi2getherBackI]
	xor eax, eax
	call log_printf_7eef0
	and byte ptr [rip + data_4497826], -33
	mov qword ptr [rip + rejoin_deadline_at_v1003], 0
	jmp .Lc24a4
.Lc24fc:
	neg dil
	mov byte ptr [rip + data_4497836], dil
	mov byte ptr [rip + data_4497856], sil
.Lc250d:
	mov byte ptr [rip + session_descriptor_v1003], 0
	mov byte ptr [rip + data_4497be5], 0
	mov byte ptr [rip + data_4497be6], 0
	mov byte ptr [rip + data_4497be7], 0
	mov byte ptr [rip + data_4497be8], 0
	mov byte ptr [rip + data_4497be9], 0
	mov byte ptr [rip + data_4497bea], 0
	mov byte ptr [rip + data_4497beb], 0
	mov byte ptr [rip + data_4497bec], 0
	mov byte ptr [rip + data_4497bed], 0
	mov byte ptr [rip + data_4497bee], 0
	mov byte ptr [rip + data_4497bef], 0
	mov byte ptr [rip + data_4497bf0], 0
	mov byte ptr [rip + data_4497bf1], 0
	mov byte ptr [rip + data_4497bf2], 0
	mov byte ptr [rip + data_4497bf3], 0
.Lc257d:
	mov word ptr [rip + session_phase_v1003], 0
.Lc2586:
	ret
.Lc2587:
	mov ebx, edi
	mov r15, rdi
	mov r14d, esi
	neg ebx
	cmp ebx, 23
	ja .Lc25a5
	mov eax, ebx
	lea rcx, [rip + online_client_pointer_a39750]
	mov rsi, qword ptr [rcx + 8*rax]
	jmp .Lc25ac
.Lc25a5:
	lea rsi, [rip + text_a796d4]
.Lc25ac:
	lea rdi, [rip + aVi2getherNoWay_0]
	xor eax, eax
	call log_printf_7eef0
	and byte ptr [rip + data_4497826], -33
	cmp r15d, -4
	mov eax, 5
	mov qword ptr [rip + rejoin_deadline_at_v1003], 0
	mov byte ptr [rip + session_descriptor_v1003], 0
	mov byte ptr [rip + data_4497be5], 0
	mov byte ptr [rip + data_4497be6], 0
	mov byte ptr [rip + data_4497be7], 0
	mov byte ptr [rip + data_4497be8], 0
	mov byte ptr [rip + data_4497be9], 0
	mov byte ptr [rip + data_4497bea], 0
	mov byte ptr [rip + data_4497beb], 0
	mov byte ptr [rip + data_4497bec], 0
	mov byte ptr [rip + data_4497bed], 0
	mov byte ptr [rip + data_4497bee], 0
	mov byte ptr [rip + data_4497bef], 0
	mov byte ptr [rip + data_4497bf0], 0
	mov byte ptr [rip + data_4497bf1], 0
	mov byte ptr [rip + data_4497bf2], 0
	mov byte ptr [rip + data_4497bf3], 0
	cmove ebx, eax
	mov byte ptr [rip + data_4497836], bl
	mov byte ptr [rip + data_4497856], r14b
	jmp .Lc24a4
	int3
	int3
	int3
	int3
	int3
	int3
	.size finish_session_rejoin_c2420, . - finish_session_rejoin_c2420
.endif

// Closes the socket and clears all connection state.
.ifndef FROM_C_close_online_connection_c7dd0
	.section .text.close_online_connection_c7dd0,"ax",@progbits
	.globl close_online_connection_c7dd0
	.type close_online_connection_c7dd0,@function
close_online_connection_c7dd0:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov edi, dword ptr [rip + online_server_socket_v1003]
	test edi, edi
	js .Lc7de6
	call qword ptr [rip + close_ptr]
.Lc7de6:
	cmp dword ptr [rip + is_tunnel_thread_started_v1003], 0
	je .Lc7e00
	mov dword ptr [rip + is_tunnel_thread_started_v1003], 0
	lock
	inc dword ptr [rip + tunnel_generation_v1003]
.Lc7e00:
	xor eax, eax
	lea rcx, [rip + online_box_address_v1003]
	mov dword ptr [rip + online_server_socket_v1003], 4294967295
	mov dword ptr [rip + is_online_connected_v1003], 0
	mov dword ptr [rip + online_session_status_v1003], 0
	mov dword ptr [rip + session_request_state_v1003], 0
	mov word ptr [rip + online_session_id_v1003], 0
	mov dword ptr [rip + data_4497b40], 0
	mov word ptr [rip + online_ping_ms_v1003], 65535
	mov byte ptr [rip + online_session_private_key_v1003], 0
	mov byte ptr [rip + online_client_byte_4497a7d], 0
	mov byte ptr [rip + online_client_byte_4497a7e], 0
	mov byte ptr [rip + online_client_byte_4497a7f], 0
	mov byte ptr [rip + online_client_byte_4497a80], 0
	mov byte ptr [rip + online_client_byte_4497a81], 0
	mov byte ptr [rip + online_client_byte_4497a82], 0
	mov byte ptr [rip + online_client_byte_4497a83], 0
	mov byte ptr [rip + online_client_byte_4497a84], 0
	mov byte ptr [rip + online_client_byte_4497a85], 0
	mov byte ptr [rip + online_client_byte_4497a86], 0
	mov byte ptr [rip + online_client_byte_4497a87], 0
	mov byte ptr [rip + online_client_byte_4497a88], 0
	mov byte ptr [rip + online_client_byte_4497a89], 0
	mov byte ptr [rip + online_client_byte_4497a8a], 0
	mov byte ptr [rip + online_client_byte_4497a8b], 0
	mov byte ptr [rip + online_client_byte_4497a8c], 0
	mov byte ptr [rip + online_client_byte_4497a8d], 0
	mov byte ptr [rip + online_client_byte_4497a8e], 0
	mov byte ptr [rip + online_client_byte_4497a8f], 0
	mov byte ptr [rip + online_client_byte_4497a90], 0
	mov byte ptr [rip + online_client_byte_4497a91], 0
	mov byte ptr [rip + online_client_byte_4497a92], 0
	mov byte ptr [rip + online_client_byte_4497a93], 0
	mov byte ptr [rip + online_client_byte_4497a94], 0
	mov byte ptr [rip + online_client_byte_4497a95], 0
	mov byte ptr [rip + online_client_byte_4497a96], 0
	mov byte ptr [rip + online_client_byte_4497a97], 0
	mov byte ptr [rip + online_client_byte_4497a98], 0
	mov byte ptr [rip + online_client_byte_4497a99], 0
	mov byte ptr [rip + online_client_byte_4497a9a], 0
	mov byte ptr [rip + online_client_byte_4497a9b], 0
	mov byte ptr [rip + online_send_key_v1003], 0
	mov byte ptr [rip + online_client_data_4497afd], 0
	mov byte ptr [rip + online_client_data_4497afe], 0
	mov byte ptr [rip + online_client_data_4497aff], 0
	mov byte ptr [rip + online_client_data_4497b00], 0
	mov byte ptr [rip + online_client_data_4497b01], 0
	mov byte ptr [rip + online_client_data_4497b02], 0
	mov byte ptr [rip + online_client_data_4497b03], 0
	mov byte ptr [rip + online_client_data_4497b04], 0
	mov byte ptr [rip + online_client_data_4497b05], 0
	mov byte ptr [rip + online_client_data_4497b06], 0
	mov byte ptr [rip + online_client_data_4497b07], 0
	mov byte ptr [rip + online_client_data_4497b08], 0
	mov byte ptr [rip + online_client_data_4497b09], 0
	mov byte ptr [rip + online_client_data_4497b0a], 0
	mov byte ptr [rip + online_client_data_4497b0b], 0
	mov byte ptr [rip + online_client_data_4497b0c], 0
	mov byte ptr [rip + online_client_data_4497b0d], 0
	mov byte ptr [rip + online_client_data_4497b0e], 0
	mov byte ptr [rip + online_client_data_4497b0f], 0
	mov byte ptr [rip + online_client_data_4497b10], 0
	mov byte ptr [rip + online_client_data_4497b11], 0
	mov byte ptr [rip + online_client_data_4497b12], 0
	mov byte ptr [rip + online_client_data_4497b13], 0
	mov byte ptr [rip + online_client_data_4497b14], 0
	mov byte ptr [rip + online_client_data_4497b15], 0
	mov byte ptr [rip + online_client_data_4497b16], 0
	mov byte ptr [rip + online_client_data_4497b17], 0
	mov byte ptr [rip + online_client_data_4497b18], 0
	mov byte ptr [rip + online_client_data_4497b19], 0
	mov byte ptr [rip + online_client_data_4497b1a], 0
	mov byte ptr [rip + online_client_data_4497b1b], 0
	mov byte ptr [rip + online_receive_key_v1003], 0
	mov byte ptr [rip + online_client_data_4497b1d], 0
	mov byte ptr [rip + online_client_data_4497b1e], 0
	mov byte ptr [rip + online_client_data_4497b1f], 0
	mov byte ptr [rip + online_client_data_4497b20], 0
	mov byte ptr [rip + online_client_data_4497b21], 0
	mov byte ptr [rip + online_client_data_4497b22], 0
	mov byte ptr [rip + online_client_data_4497b23], 0
	mov byte ptr [rip + online_client_data_4497b24], 0
	mov byte ptr [rip + online_client_data_4497b25], 0
	mov byte ptr [rip + online_client_data_4497b26], 0
	mov byte ptr [rip + online_client_data_4497b27], 0
	mov byte ptr [rip + online_client_data_4497b28], 0
	mov byte ptr [rip + online_client_data_4497b29], 0
	mov byte ptr [rip + online_client_data_4497b2a], 0
	mov byte ptr [rip + online_client_data_4497b2b], 0
	mov byte ptr [rip + online_client_data_4497b2c], 0
	mov byte ptr [rip + online_client_data_4497b2d], 0
	mov byte ptr [rip + online_client_data_4497b2e], 0
	mov byte ptr [rip + online_client_data_4497b2f], 0
	mov byte ptr [rip + online_client_data_4497b30], 0
	mov byte ptr [rip + online_client_data_4497b31], 0
	mov byte ptr [rip + online_client_data_4497b32], 0
	mov byte ptr [rip + online_client_data_4497b33], 0
	mov byte ptr [rip + online_client_data_4497b34], 0
	mov byte ptr [rip + online_client_data_4497b35], 0
	mov byte ptr [rip + online_client_data_4497b36], 0
	mov byte ptr [rip + online_client_data_4497b37], 0
	mov byte ptr [rip + online_client_data_4497b38], 0
	mov byte ptr [rip + online_client_data_4497b39], 0
	mov byte ptr [rip + online_client_data_4497b3a], 0
	mov byte ptr [rip + online_client_data_4497b3b], 0
	nop dword ptr [rax]
.Lc80f0:
	mov byte ptr [rax + rcx + 124], 0
	inc rax
	cmp rax, 96
	jne .Lc80f0
	mov rbx, qword ptr [rip + memset_ptr]
	lea rdi, [rip + session_member_slots_v1003]
	mov edx, 2048
	xor esi, esi
	mov byte ptr [rip + online_client_short_4497b98], 0
	mov byte ptr [rip + online_client_data_4497b99], 0
	mov byte ptr [rip + online_client_short_4497b9a], 0
	mov byte ptr [rip + online_client_data_4497b9b], 0
	mov byte ptr [rip + online_client_byte_4497b9c], 0
	mov byte ptr [rip + online_client_byte_4497b9d], 0
	mov byte ptr [rip + online_client_byte_4497b9e], 0
	mov byte ptr [rip + online_client_byte_4497b9f], 0
	mov byte ptr [rip + online_client_byte_4497ba0], 0
	mov byte ptr [rip + online_client_byte_4497ba1], 0
	mov byte ptr [rip + online_client_byte_4497ba2], 0
	mov byte ptr [rip + online_client_byte_4497ba3], 0
	mov byte ptr [rip + online_client_byte_4497ba4], 0
	mov byte ptr [rip + online_client_byte_4497ba5], 0
	mov byte ptr [rip + online_client_byte_4497ba6], 0
	mov byte ptr [rip + online_client_byte_4497ba7], 0
	mov byte ptr [rip + online_client_byte_4497ba8], 0
	mov byte ptr [rip + online_client_byte_4497ba9], 0
	mov byte ptr [rip + online_client_byte_4497baa], 0
	mov byte ptr [rip + online_client_byte_4497bab], 0
	mov byte ptr [rip + online_client_byte_4497bac], 0
	mov byte ptr [rip + online_client_byte_4497bad], 0
	mov byte ptr [rip + online_client_byte_4497bae], 0
	mov byte ptr [rip + online_client_byte_4497baf], 0
	mov byte ptr [rip + online_client_byte_4497bb0], 0
	mov byte ptr [rip + online_client_byte_4497bb1], 0
	mov byte ptr [rip + online_client_byte_4497bb2], 0
	mov byte ptr [rip + online_client_byte_4497bb3], 0
	mov byte ptr [rip + online_client_byte_4497bb4], 0
	mov byte ptr [rip + online_client_byte_4497bb5], 0
	mov byte ptr [rip + online_client_byte_4497bb6], 0
	mov byte ptr [rip + online_client_byte_4497bb7], 0
	mov byte ptr [rip + online_client_byte_4497bb8], 0
	mov byte ptr [rip + online_client_byte_4497bb9], 0
	mov byte ptr [rip + online_client_byte_4497bba], 0
	mov byte ptr [rip + online_client_byte_4497bbb], 0
	mov byte ptr [rip + online_client_byte_4497bbc], 0
	mov byte ptr [rip + online_client_byte_4497bbd], 0
	mov byte ptr [rip + online_client_byte_4497bbe], 0
	mov byte ptr [rip + online_client_byte_4497bbf], 0
	mov byte ptr [rip + online_client_byte_4497bc0], 0
	mov byte ptr [rip + online_client_byte_4497bc1], 0
	mov byte ptr [rip + online_client_byte_4497bc2], 0
	mov byte ptr [rip + online_client_byte_4497bc3], 0
	mov byte ptr [rip + online_client_byte_4497bc4], 0
	mov byte ptr [rip + online_client_byte_4497bc5], 0
	mov byte ptr [rip + online_client_byte_4497bc6], 0
	mov byte ptr [rip + online_client_byte_4497bc7], 0
	mov byte ptr [rip + online_client_byte_4497bc8], 0
	mov byte ptr [rip + online_client_byte_4497bc9], 0
	mov byte ptr [rip + online_client_byte_4497bca], 0
	mov byte ptr [rip + online_client_byte_4497bcb], 0
	call rbx
	lea rdi, [rip + session_member_table_v1003]
	mov edx, 2064
	xor esi, esi
	mov dword ptr [rip + session_member_count_v1003], 0
	call rbx
	and byte ptr [rip + data_4497826], -9
	mov qword ptr [rip + data_4497c0c], 0
	mov qword ptr [rip + own_session_member_id_v1003], 0
	mov dword ptr [rip + roster_entry_count_v1003], 0
	mov dword ptr [rip + session_player_counts_v1003], 0
	mov word ptr [rip + session_voice_state_v1003], 0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size close_online_connection_c7dd0, . - close_online_connection_c7dd0
.endif

// Thread that carries the online traffic over a secure web socket.
.ifndef FROM_C_websocket_tunnel_thread_c82e0
	.section .text.websocket_tunnel_thread_c82e0,"ax",@progbits
	.globl websocket_tunnel_thread_c82e0
	.type websocket_tunnel_thread_c82e0,@function
websocket_tunnel_thread_c82e0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1384
	mov r15, rdi
	movabs rax, 158913789953
	lea rdi, [rbp - 1424]
	lea rdx, [rbp - 112]
	lea rcx, [rbp - 144]
	mov esi, 2
	xor r8d, r8d
	xor r9d, r9d
	mov qword ptr [rbp - 144], 48
	xor r13d, r13d
	mov qword ptr [rbp - 1424], rax
	call qword ptr [rip + sysctl_ptr]
	mov r14b, 1
	mov qword ptr [rbp - 56], r15
	test eax, eax
	jne .Lc869e
	cmp qword ptr [rbp - 144], 48
	jne .Lc869e
	vxorps xmm0, xmm0, xmm0
	movabs rax, 4294967298
	mov qword ptr [rbp - 160], 0
	mov dword ptr [rbp - 188], 1
	mov dword ptr [rbp - 124], 0
	mov dword ptr [rbp - 184], 65536
	mov dword ptr [rbp - 180], 4
	lea rbx, [rbp - 224]
	lea rdx, [rip + aD_0]
	mov esi, 8
	vmovups ymmword ptr [rbp - 1424], ymm0
	vmovups ymmword ptr [rbp - 1408], ymm0
	mov qword ptr [rbp - 1420], rax
	mov rdi, rbx
	xor eax, eax
	mov ecx, dword ptr [r15 + 176]
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [r15 + 48]
	lea rdx, [rbp - 1424]
	lea rcx, [rbp - 160]
	mov rsi, rbx
	mov qword ptr [rbp - 120], rdi
	.byte 0x67,0xe8,0xde,0xb7,0xfa,0xff
	test eax, eax
	jne .Lc869e
	cmp qword ptr [rbp - 160], 0
	je .Lc869e
	mov edi, 2
	mov esi, 1
	xor edx, edx
	mov r12, r15
	xor r15d, r15d
	call qword ptr [rip + socket_ptr]
	mov dword ptr [r12 + 12], eax
	test eax, eax
	js .Lc84f5
	mov r14, qword ptr [rip + setsockopt_ptr]
	lea rbx, [rbp - 188]
	mov edi, eax
	mov esi, 6
	mov edx, 1
	mov r8d, 4
	mov rcx, rbx
	call r14
	mov edi, dword ptr [r12 + 12]
	mov esi, 65535
	mov edx, 2048
	mov rcx, rbx
	mov r8d, 4
	call r14
	mov edi, dword ptr [r12 + 12]
	lea rcx, [rbp - 184]
	mov esi, 65535
	mov edx, 4097
	mov r8d, 4
	call r14
	mov ebx, dword ptr [r12 + 12]
	mov r14, qword ptr [rip + fcntl_ptr]
	mov esi, 3
	xor edx, edx
	xor eax, eax
	xor r15d, r15d
	mov edi, ebx
	call r14
	or eax, 4
	mov edi, ebx
	mov esi, 4
	mov edx, eax
	xor eax, eax
	call r14
	mov rax, qword ptr [rbp - 160]
	mov edi, dword ptr [r12 + 12]
	mov r14b, 1
	mov rsi, qword ptr [rax + 32]
	mov edx, dword ptr [rax + 16]
	call qword ptr [rip + connect_ptr]
	test eax, eax
	je .Lc84f5
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 36
	jne .Lc84eb
	xor r15d, r15d
	jmp .Lc84f5
.Lc84eb:
	mov r15b, 1
	mov dword ptr [rbp - 124], 1
.Lc84f5:
	mov rdi, qword ptr [rbp - 160]
	.byte 0x67,0xe8,0xfe,0xba,0xfa,0xff
	mov rdx, qword ptr [rbp - 56]
	mov eax, dword ptr [rdx + 12]
	test eax, eax
	sets cl
	or cl, r15b
	mov r15, rdx
	jne .Lc869e
	mov r15, qword ptr [rip + clock_gettime_ptr]
	mov r14, qword ptr [rip + poll_ptr]
	lea rbx, [rbp - 144]
	movabs r12, 4835703278458516699
	lea r13, [rbp - 176]
	mov dword ptr [rbp - 176], eax
	mov dword ptr [rbp - 172], 4
.Lc8550:
	mov eax, dword ptr [rip + tunnel_generation_v1003]
	mov rcx, qword ptr [rbp - 56]
	cmp dword ptr [rcx], eax
	jne .Lc85a5
	mov edi, 4
	mov rsi, rbx
	call r15
	mov rdx, r12
	imul rax, qword ptr [rbp - 144], 1000
	mulx rcx, rcx, qword ptr [rbp - 136]
	mov rdx, qword ptr [rbp - 56]
	shr rcx, 18
	add rcx, rax
	cmp rcx, qword ptr [rdx + 40]
	jae .Lc85a5
	mov rdi, r13
	mov esi, 1
	mov edx, 100
	call r14
	test eax, eax
	je .Lc8550
.Lc85a5:
	test byte ptr [rbp - 170], 4
	mov r15, qword ptr [rbp - 56]
	mov r13d, 0
	mov r14b, 1
	je .Lc869e
	mov edi, dword ptr [r15 + 12]
	lea rcx, [rbp - 124]
	lea r8, [rbp - 180]
	mov esi, 65535
	mov edx, 4103
	call qword ptr [rip + getsockopt_ptr]
	test eax, eax
	jne .Lc869e
	cmp dword ptr [rbp - 124], 0
	jne .Lc869e
	mov eax, dword ptr [rbp - 80]
	lea rbx, [r15 + 184]
	lea rsi, [r15 + 3904]
	xor edx, edx
	xor ecx, ecx
	mov rdi, rbx
	or eax, 1
	mov dword ptr [r15 + 4], eax
	.byte 0x67,0xe8,0x8b,0xf0,0x08,0x00
	lea rcx, [rip + online_client_data_a39710]
	lea rax, [r15 + 7080]
	lea rsi, [r15 + 8264]
	mov edx, 33178
	mov rdi, rbx
	mov qword ptr [r15 + 7080], rcx
	mov ecx, 1
	mov qword ptr [r15 + 3560], rax
	.byte 0x67,0xe8,0x75,0x3e,0x09,0x00
	lea rsi, [rbp - 112]
	mov edx, 32
	mov rdi, rbx
	.byte 0x67,0xe8,0xc3,0x41,0x09,0x00
	mov r14, qword ptr [rbp - 120]
	mov rdi, rbx
	xor edx, edx
	mov rsi, r14
	.byte 0x67,0xe8,0x71,0xef,0x08,0x00
	mov ebx, eax
	lea rdi, [r15 + 41442]
	lea rdx, [rip + aGetPlayHttp11H]
	mov esi, 32768
	mov rcx, r14
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	test ebx, ebx
	cdqe
	sete r14b
	mov qword ptr [r15 + 83608], rax
.Lc869e:
	mov byte ptr [rbp - 112], 0
	mov byte ptr [rbp - 111], 0
	mov byte ptr [rbp - 110], 0
	mov byte ptr [rbp - 109], 0
	mov byte ptr [rbp - 108], 0
	mov byte ptr [rbp - 107], 0
	mov byte ptr [rbp - 106], 0
	mov byte ptr [rbp - 105], 0
	mov byte ptr [rbp - 104], 0
	mov byte ptr [rbp - 103], 0
	mov byte ptr [rbp - 102], 0
	mov byte ptr [rbp - 101], 0
	mov byte ptr [rbp - 100], 0
	mov byte ptr [rbp - 99], 0
	mov byte ptr [rbp - 98], 0
	mov byte ptr [rbp - 97], 0
	mov byte ptr [rbp - 96], 0
	mov byte ptr [rbp - 95], 0
	mov byte ptr [rbp - 94], 0
	mov byte ptr [rbp - 93], 0
	mov byte ptr [rbp - 92], 0
	mov byte ptr [rbp - 91], 0
	mov byte ptr [rbp - 90], 0
	mov byte ptr [rbp - 89], 0
	mov byte ptr [rbp - 88], 0
	mov byte ptr [rbp - 87], 0
	mov byte ptr [rbp - 86], 0
	mov byte ptr [rbp - 85], 0
	mov byte ptr [rbp - 84], 0
	mov byte ptr [rbp - 83], 0
	mov byte ptr [rbp - 82], 0
	mov byte ptr [rbp - 81], 0
	mov byte ptr [rbp - 80], 0
	mov byte ptr [rbp - 79], 0
	mov byte ptr [rbp - 78], 0
	mov byte ptr [rbp - 77], 0
	mov byte ptr [rbp - 76], 0
	mov byte ptr [rbp - 75], 0
	mov byte ptr [rbp - 74], 0
	mov byte ptr [rbp - 73], 0
	mov byte ptr [rbp - 72], 0
	mov byte ptr [rbp - 71], 0
	mov byte ptr [rbp - 70], 0
	mov byte ptr [rbp - 69], 0
	mov byte ptr [rbp - 68], 0
	mov byte ptr [rbp - 67], 0
	mov byte ptr [rbp - 66], 0
	mov byte ptr [rbp - 65], 0
	test r14b, r14b
	jne .Lc8f3e
	mov eax, dword ptr [rip + tunnel_generation_v1003]
	cmp dword ptr [r15], eax
	jne .Lc8f3e
	lea rcx, [r15 + 82402]
	lea rdi, [r15 + 184]
	lea rax, [r15 + 74210]
	lea rdx, [r15 + 20]
	xor r13d, r13d
	mov byte ptr [rbp - 41], r14b
	mov qword ptr [rbp - 208], rcx
	lea rcx, [r15 + 41442]
	mov qword ptr [rbp - 152], rax
	mov qword ptr [rbp - 216], rdx
	mov qword ptr [rbp - 120], rdi
	mov qword ptr [rbp - 168], rcx
.Lc87bd:
	mov qword ptr [rbp - 200], r13
	jmp .Lc87ed
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc87d0:
	mov rdi, r14
	mov rsi, rax
	.byte 0x67,0xe8,0xb4,0x47,0x09,0x00
	mov ebx, 1
.Lc87e1:
	mov rdi, qword ptr [rbp - 120]
	test ebx, ebx
	je .Lc8d00
.Lc87ed:
	.byte 0x67,0xe8,0x5d,0x4a,0x09,0x00
	cmp eax, 1
	je .Lc8f32
	mov r12d, eax
	xor ebx, ebx
	test r12b, 2
	je .Lc8870
	mov r14, qword ptr [rbp - 120]
	lea rsi, [rbp - 1424]
	mov rdi, r14
	.byte 0x67,0xe8,0x35,0x44,0x09,0x00
	mov edi, dword ptr [r15 + 12]
	mov rdx, qword ptr [rbp - 1424]
	mov rsi, rax
	xor ecx, ecx
	call qword ptr [rip + send_ptr]
	test rax, rax
	jle .Lc8849
	mov rdi, r14
	mov rsi, rax
	.byte 0x67,0xe8,0x3e,0x44,0x09,0x00
	mov ebx, 1
	jmp .Lc8870
.Lc8849:
	mov r14, qword ptr [rip + __error_ptr]
	call r14
	cmp dword ptr [rax], 35
	je .Lc8870
	call r14
	cmp dword ptr [rax], 35
	je .Lc8870
	call r14
	cmp dword ptr [rax], 4
	jne .Lc8f32
	.byte 0x0f,0x1f,0x40,0x00
.Lc8870:
	test r12b, 16
	je .Lc8bed
	mov r14, qword ptr [rbp - 120]
	lea rsi, [rbp - 1424]
	mov rdi, r14
	.byte 0x67,0xe8,0xe2,0x42,0x09,0x00
	mov rdi, qword ptr [r15 + 83616]
	mov rcx, qword ptr [rbp - 1424]
	mov ebx, 8192
	mov rsi, rax
	sub rbx, rdi
	cmp rcx, rbx
	cmovb rbx, rcx
	add rdi, qword ptr [rbp - 152]
	mov rdx, rbx
	mov qword ptr [rbp - 1424], rbx
	call qword ptr [rip + memcpy_ptr]
	add qword ptr [r15 + 83616], rbx
	mov rdi, r14
	mov rsi, rbx
	.byte 0x67,0xe8,0xd8,0x42,0x09,0x00
	cmp dword ptr [r15 + 16], 0
	mov rax, qword ptr [r15 + 83616]
	je .Lc88fe
	xor r13d, r13d
.Lc88e9:
	mov rdx, rax
	sub rdx, r13
	cmp rdx, 2
	jae .Lc897e
	jmp .Lc8bce
.Lc88fe:
	lea rcx, [rax - 4]
	cmp rcx, 8187
	ja .Lc893b
	mov rcx, qword ptr [rbp - 152]
	mov r13d, 4
	mov rdx, rax
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lc8920:
	cmp dword ptr [rcx], 168626701
	je .Lc8b83
	inc rcx
	dec rdx
	inc r13
	cmp rdx, 3
	ja .Lc8920
.Lc893b:
	mov ebx, 1
	cmp rax, 8191
	jbe .Lc8bed
	jmp .Lc8f32
.Lc8951:
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rcx + 83624], rax
	.byte 0x0f,0x1f,0x40,0x00
.Lc8960:
	add r13, r15
	mov r15, qword ptr [rbp - 56]
	mov rax, qword ptr [r15 + 83616]
	mov rdx, rax
	sub rdx, r13
	cmp rdx, 1
	jbe .Lc8bc8
.Lc897e:
	mov rcx, qword ptr [rbp - 152]
	mov esi, 2
	movzx edi, byte ptr [rcx + r13 + 1]
	lea r14, [rcx + r13]
	movzx ecx, byte ptr [rcx + r13]
	mov ebx, edi
	and ebx, 127
	cmp rbx, 126
	jne .Lc89c8
	cmp rdx, 4
	jb .Lc8bc8
	movbe si, word ptr [r14 + 2]
	cmp si, 4096
	ja .Lc8f32
	movzx ebx, si
	mov esi, 4
.Lc89c8:
	test dil, dil
	js .Lc8f32
	and cl, 15
	cmp cl, 8
	je .Lc8f32
	lea r15, [rsi + rbx]
	cmp rdx, r15
	jb .Lc8bc4
	cmp cl, 9
	jne .Lc8a80
	mov rax, qword ptr [rbp - 56]
	mov rcx, qword ptr [rax + 83608]
	xor eax, eax
	cmp rbx, 126
	setae al
	lea rdx, [rbx + 2*rax]
	lea rdx, [rcx + rdx + 6]
	cmp rdx, 32768
	ja .Lc8960
	mov r9, qword ptr [rbp - 56]
	add rcx, qword ptr [rbp - 168]
	mov edx, dword ptr [r9 + 4]
	mov edi, edx
	shl edi, 13
	xor edi, edx
	mov r8d, edi
	shr r8d, 17
	xor r8d, edi
	mov edi, 126
	mov edx, r8d
	shl edx, 5
	xor edx, r8d
	cmp rbx, 126
	cmovb rdi, rbx
	mov dword ptr [r9 + 4], edx
	mov dword ptr [rbp - 144], edx
	mov byte ptr [rcx], -118
	or dil, -128
	mov byte ptr [rcx + 1], dil
	cmp rbx, 126
	jb .Lc8aa0
	mov byte ptr [rcx + 2], bh
	mov byte ptr [rcx + 3], bl
	mov dword ptr [rcx + 4], edx
	mov edx, 4
	jmp .Lc8aad
	.byte 0x66,0x90
.Lc8a80:
	cmp cl, 2
	ja .Lc8960
	test cl, cl
	je .Lc8af2
	mov rax, qword ptr [rbp - 56]
	xor edi, edi
	mov qword ptr [rax + 83624], 0
	jmp .Lc8afd
.Lc8aa0:
	mov dword ptr [rcx + 2], edx
	mov edx, 2
	test rbx, rbx
	je .Lc8add
.Lc8aad:
	lea rcx, [rcx + rdx + 4]
	add r14, rsi
	xor edx, edx
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc8ac0:
	mov esi, edx
	and esi, 3
	movzx esi, byte ptr [rbp + rsi - 144]
	xor sil, byte ptr [r14 + rdx]
	mov byte ptr [rcx + rdx], sil
	inc rdx
	cmp rbx, rdx
	jne .Lc8ac0
.Lc8add:
	mov rcx, qword ptr [rbp - 56]
	lea rax, [rbx + 2*rax + 6]
	add qword ptr [rcx + 83608], rax
	jmp .Lc8960
.Lc8af2:
	mov rax, qword ptr [rbp - 56]
	mov rdi, qword ptr [rax + 83624]
.Lc8afd:
	lea rax, [rdi + rbx]
	cmp rax, 1201
	jae .Lc8951
	add rdi, qword ptr [rbp - 208]
	add rsi, r14
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rbp - 56]
	add rbx, qword ptr [rax + 83624]
	mov qword ptr [rax + 83624], rbx
	cmp byte ptr [r14], 0
	jns .Lc8960
	cmp rbx, 1200
	ja .Lc8960
	mov rax, qword ptr [rbp - 56]
	cmp word ptr [rax + 22], 0
	je .Lc8960
	mov rax, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 208]
	mov r8, qword ptr [rbp - 216]
	mov rdx, rbx
	xor ecx, ecx
	mov r9d, 16
	mov edi, dword ptr [rax + 8]
	call qword ptr [rip + sendto_ptr]
	jmp .Lc8960
.Lc8b83:
	cmp rax, 12
	jb .Lc8f11
	mov rdx, qword ptr [rbp - 152]
	movabs rsi, 3543824036068086856
	mov rcx, qword ptr [rdx]
	mov edx, dword ptr [rdx + 8]
	xor rcx, rsi
	xor rdx, 825241888
	or rdx, rcx
	jne .Lc8f11
	mov dword ptr [r15 + 16], 1
	jmp .Lc88e9
.Lc8bc4:
	mov r15, qword ptr [rbp - 56]
.Lc8bc8:
	sub rax, r13
	mov rdx, rax
.Lc8bce:
	mov rdi, qword ptr [rbp - 152]
	mov qword ptr [r15 + 83616], rdx
	add r13, rdi
	mov rsi, r13
	call qword ptr [rip + memmove_ptr]
	mov ebx, 1
.Lc8bed:
	test r12b, 8
	je .Lc8c8d
	cmp qword ptr [r15 + 83608], 0
	je .Lc8c8d
	mov rbx, qword ptr [rbp - 120]
	lea rsi, [rbp - 1424]
	mov rdi, rbx
	.byte 0x67,0xe8,0x97,0x3e,0x09,0x00
	mov rcx, qword ptr [rbp - 1424]
	mov rdx, qword ptr [r15 + 83608]
	mov r14, qword ptr [rbp - 168]
	mov rdi, rax
	cmp rcx, rdx
	mov rsi, r14
	cmovb rdx, rcx
	mov qword ptr [rbp - 1424], rdx
	call qword ptr [rip + memcpy_ptr]
	mov rsi, qword ptr [rbp - 1424]
	mov rdi, rbx
	.byte 0x67,0xe8,0x98,0x3e,0x09,0x00
	mov rdi, rbx
	xor esi, esi
	.byte 0x67,0xe8,0x8d,0x46,0x09,0x00
	mov rax, qword ptr [rbp - 1424]
	mov rdx, qword ptr [r15 + 83608]
	mov rdi, r14
	sub rdx, rax
	lea rsi, [r14 + rax]
	mov qword ptr [r15 + 83608], rdx
	call qword ptr [rip + memmove_ptr]
	mov ebx, 1
.Lc8c8d:
	test r12b, 4
	je .Lc87e1
	mov r14, qword ptr [rbp - 120]
	lea rsi, [rbp - 1424]
	mov rdi, r14
	.byte 0x67,0xe8,0x95,0x42,0x09,0x00
	mov edi, dword ptr [r15 + 12]
	mov rdx, qword ptr [rbp - 1424]
	mov rsi, rax
	xor ecx, ecx
	call qword ptr [rip + recv_ptr]
	test rax, rax
	jg .Lc87d0
	je .Lc8f32
	mov r14, qword ptr [rip + __error_ptr]
	call r14
	cmp dword ptr [rax], 35
	je .Lc87e1
	call r14
	cmp dword ptr [rax], 35
	je .Lc87e1
	call r14
	cmp dword ptr [rax], 4
	je .Lc87e1
	jmp .Lc8f32
.Lc8d00:
	mov eax, dword ptr [r15 + 12]
	mov r12, rdi
	mov dword ptr [rbp - 144], eax
	.byte 0x67,0xe8,0x3d,0x45,0x09,0x00
	and eax, 2
	mov r13, qword ptr [rbp - 200]
	lea eax, [rax + rax + 1]
	mov word ptr [rbp - 140], ax
	mov word ptr [rbp - 138], 0
	mov eax, dword ptr [r15 + 8]
	mov dword ptr [rbp - 136], eax
	mov dword ptr [rbp - 132], 1
	mov eax, dword ptr [r15 + 16]
	test eax, eax
	sete cl
	test r13d, r13d
	setne dl
	or dl, cl
	jne .Lc8d70
	lea rdi, [rip + aVi2getherSecur]
	xor eax, eax
	call log_printf_7eef0
	mov eax, dword ptr [r15 + 16]
	mov r13d, 1
.Lc8d70:
	movzx r14d, byte ptr [rbp - 41]
	mov esi, 2
	test eax, eax
	jne .Lc8dcc
	mov edi, 4
	lea rsi, [rbp - 1424]
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 1424], 1000
	mulx rcx, rcx, qword ptr [rbp - 1416]
	shr rcx, 18
	add rcx, rax
	cmp rcx, qword ptr [r15 + 40]
	jae .Lc8f3e
	cmp dword ptr [r15 + 16], 1
	mov esi, 2
	sbb esi, 0
.Lc8dcc:
	lea rdi, [rbp - 144]
	mov edx, 100
	call qword ptr [rip + poll_ptr]
	cmp dword ptr [r15 + 16], 0
	je .Lc8efd
	xor ebx, ebx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lc8df0:
	mov dword ptr [rbp - 224], 16
	mov r8, qword ptr [rbp - 216]
	mov edx, 1200
	lea rsi, [rbp - 1424]
	mov ecx, 128
	lea r9, [rbp - 224]
	mov edi, dword ptr [r15 + 8]
	call qword ptr [rip + recvfrom_ptr]
	test rax, rax
	jle .Lc8efd
	mov rcx, qword ptr [r15 + 83608]
	xor edx, edx
	cmp rax, 126
	setae dl
	lea rsi, [rax + 2*rdx]
	lea rsi, [rcx + rsi + 6]
	cmp rsi, 32768
	ja .Lc8ee8
	mov esi, dword ptr [r15 + 4]
	add rcx, qword ptr [rbp - 168]
	mov edi, esi
	shl edi, 13
	xor edi, esi
	mov r8d, edi
	shr r8d, 17
	xor r8d, edi
	mov edi, 126
	mov esi, r8d
	shl esi, 5
	xor esi, r8d
	cmp rax, 126
	cmovb rdi, rax
	mov dword ptr [r15 + 4], esi
	mov dword ptr [rbp - 160], esi
	mov byte ptr [rcx], -126
	or dil, -128
	mov byte ptr [rcx + 1], dil
	mov edi, 2
	cmp rax, 126
	jb .Lc8eaf
	mov edi, 4
	movbe word ptr [rcx + 2], ax
.Lc8eaf:
	mov dword ptr [rcx + rdi], esi
	lea rdx, [rax + 2*rdx + 6]
	lea rcx, [rcx + rdi + 4]
	xor esi, esi
	.byte 0x66,0x90
.Lc8ec0:
	mov edi, esi
	and edi, 3
	movzx edi, byte ptr [rbp + rdi - 160]
	xor dil, byte ptr [rbp + rsi - 1424]
	mov byte ptr [rcx + rsi], dil
	inc rsi
	cmp rax, rsi
	jne .Lc8ec0
	add qword ptr [r15 + 83608], rdx
.Lc8ee8:
	cmp dword ptr [r15 + 16], 0
	je .Lc8efd
	lea eax, [rbx + 1]
	cmp ebx, 63
	mov ebx, eax
	jb .Lc8df0
.Lc8efd:
	mov eax, dword ptr [rip + tunnel_generation_v1003]
	mov rdi, r12
	cmp dword ptr [r15], eax
	je .Lc87bd
	jmp .Lc8f3e
.Lc8f11:
	cmp rax, 12
	lea rsi, [rip + byte_a816a4]
	lea rdi, [rip + aVi2getherSecur_0]
	cmovae rsi, qword ptr [rbp - 152]
	xor eax, eax
	call log_printf_7eef0
.Lc8f32:
	mov r13, qword ptr [rbp - 200]
	movzx r14d, byte ptr [rbp - 41]
.Lc8f3e:
	mov eax, dword ptr [rip + tunnel_generation_v1003]
	cmp dword ptr [r15], eax
	jne .Lc8f83
	mov eax, dword ptr [r15]
	lea rcx, [rip + aDidNotComeUp]
	test r14b, r14b
	lea rsi, [rip + aEnded]
	lea rdi, [rip + aVi2getherSecur_1]
	mov dword ptr [rip + tunnel_active_generation_v1003], eax
	lea rax, [rip + aCannotBeReache]
	cmovne rcx, rax
	test r13d, r13d
	cmove rsi, rcx
	xor eax, eax
	call log_printf_7eef0
.Lc8f83:
	mov edi, dword ptr [r15 + 12]
	test edi, edi
	js .Lc8f91
	call qword ptr [rip + close_ptr]
.Lc8f91:
	mov edi, dword ptr [r15 + 8]
	call qword ptr [rip + close_ptr]
	mov rdi, r15
	call qword ptr [rip + free_ptr]
	xor eax, eax
	add rsp, 1384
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
	.size websocket_tunnel_thread_c82e0, . - websocket_tunnel_thread_c82e0
.endif

// Sends a last realtime packet and clears the realtime state.
.ifndef FROM_C_leave_realtime_session_c9080
	.section .text.leave_realtime_session_c9080,"ax",@progbits
	.globl leave_realtime_session_c9080
	.type leave_realtime_session_c9080,@function
leave_realtime_session_c9080:
	cmp dword ptr [rip + clock_sample_table_v1003], 0
	je .Lc9254
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov r14d, dword ptr [rip + realtime_leave_state_v1003]
	mov rbx, rdi
	cmp r14d, 1
	ja .Lc9118
	lea rdi, [rip + keepalive_packet_buffer_v1003]
	mov edx, 13464
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov byte ptr [rip + data_4f4a184], 9
	cmp r14d, 1
	jne .Lc90ce
	call build_keepalive_packet_c94f0
.Lc90ce:
	lea rdi, [rip + realtime_send_buffer_v1003]
	lea rdx, [rbp - 32]
	mov esi, 1172
	mov dword ptr [rip + realtime_leave_state_v1003], 3
	call build_realtime_packet_c9790
	test eax, eax
	js .Lc9111
	mov rcx, qword ptr [rip + realtime_send_function_v1003]
	test rcx, rcx
	je .Lc9118
	mov rdi, qword ptr [rip + realtime_send_context_v1003]
	lea rsi, [rip + realtime_send_buffer_v1003]
	mov edx, eax
	call rcx
	jmp .Lc9118
.Lc9111:
	inc qword ptr [rip + realtime_change_count_v1003]
.Lc9118:
	lea rdi, [rip + aRvLeftS]
	mov rsi, rbx
	xor eax, eax
	call log_printf_7eef0
	vxorps xmm0, xmm0, xmm0
	xor edi, edi
	xor esi, esi
	mov qword ptr [rip + realtime_event_ring_positions_v1003], 0
	mov dword ptr [rip + clock_sample_table_v1003], 0
	vmovups ymmword ptr [rip + realtime_event_stats_a_v1003], ymm0
	vmovups ymmword ptr [rip + realtime_event_stats_b_v1003], ymm0
	vmovups ymmword ptr [rip + realtime_event_stats_c_v1003], ymm0
	vmovups ymmword ptr [rip + online_client_block_35f9400], ymm0
	vmovups ymmword ptr [rip + online_client_block_35f9420], ymm0
	vmovups ymmword ptr [rip + online_client_block_35f9440], ymm0
	vmovups ymmword ptr [rip + online_client_block_35f9460], ymm0
	vmovups ymmword ptr [rip + online_client_block_35f9480], ymm0
	vmovups ymmword ptr [rip + realtime_event_counters_v1003], ymm0
	vmovups ymmword ptr [rip + online_client_block_35f94c0], ymm0
	vzeroupper
	call queue_realtime_state_notice_c9260
	lea rdi, [rip + realtime_player_table_v1003]
	mov edx, 2560
	xor esi, esi
	mov dword ptr [rip + data_4ef6254], 0
	mov byte ptr [rip + realtime_session_state_v1003], 0
	call qword ptr [rip + memset_ptr]
	mov dword ptr [rip + online_client_int_4f7a398], 0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rip + menu_event_read_position_v1003], 0
	mov rdi, qword ptr [rip + realtime_leave_value_v1003]
	vmovups ymmword ptr [rip + online_client_block_35f94f8], ymm0
	vmovups ymmword ptr [rip + online_client_data_35f9518], ymm0
	vmovups ymmword ptr [rip + online_client_block_35f9538], ymm0
	vmovups ymmword ptr [rip + online_client_block_35f9558], ymm0
	vmovups ymmword ptr [rip + online_client_block_35f9578], ymm0
	vmovups ymmword ptr [rip + online_client_block_35f9598], ymm0
	vmovups ymmword ptr [rip + online_client_block_35f95b8], ymm0
	vmovups ymmword ptr [rip + online_client_block_35f95d8], ymm0
	vmovups ymmword ptr [rip + online_client_block_35f95f8], ymm0
	vmovups ymmword ptr [rip + online_client_block_35f9618], ymm0
	test rdi, rdi
	je .Lc924c
	vzeroupper
	call qword ptr [rip + fclose_ptr]
	mov qword ptr [rip + realtime_leave_value_v1003], 0
.Lc924c:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
.Lc9254:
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
	.size leave_realtime_session_c9080, . - leave_realtime_session_c9080
.endif

// Sets the realtime connection state and posts a notice to the menu.
.ifndef FROM_C_queue_realtime_state_notice_c9260
	.section .text.queue_realtime_state_notice_c9260,"ax",@progbits
	.globl queue_realtime_state_notice_c9260
	.type queue_realtime_state_notice_c9260,@function
queue_realtime_state_notice_c9260:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	xor eax, eax
	test edi, edi
	mov byte ptr [rbp - 28], dil
	mov byte ptr [rbp - 27], sil
	mov word ptr [rbp - 26], 0
	sete al
	cmove esi, edi
	add eax, 3
	mov dword ptr [rip + data_4ef6254], eax
	mov byte ptr [rip + data_4ef6259], sil
	mov byte ptr [rip + realtime_session_state_v1003], 0
	cmp byte ptr [rip + realtime_local_slot_v1003], 0
	je .Lc9300
	lea rdi, [rip + realtime_event_ring_head_v1003]
	mov esi, 13
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	mov byte ptr [rip + realtime_local_slot_v1003], 0
	mov dword ptr [rip + is_realtime_roster_changed_v1003], 1
	mov dword ptr [rip + realtime_pending_notice_count_v1003], 0
	call drain_shared_ring_cbec0
	cmp dword ptr [rip + realtime_player_count_v1003], 0
	je .Lc9300
	movzx esi, byte ptr [rip + realtime_local_slot_v1003]
	mov edi, 12
	xor edx, edx
	xor ecx, ecx
	call push_shared_ring_record_cc190
	mov dword ptr [rip + is_realtime_roster_changed_v1003], 0
.Lc9300:
	lea rdi, [rip + realtime_event_ring_head_v1003]
	mov esi, 67
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	call drain_shared_ring_cbec0
	mov byte ptr [rip + realtime_player_table_dirty_v1003], 0
	mov byte ptr [rip + byte_4f52d78], 0
	mov byte ptr [rip + byte_4f54198], 0
	mov byte ptr [rip + byte_4f555b8], 0
	mov byte ptr [rip + byte_4f569d8], 0
	mov byte ptr [rip + byte_4f57df8], 0
	mov byte ptr [rip + byte_4f59218], 0
	mov byte ptr [rip + byte_4f5a638], 0
	mov byte ptr [rip + byte_4f5ba58], 0
	mov byte ptr [rip + byte_4f5ce78], 0
	mov byte ptr [rip + byte_4f5e298], 0
	mov byte ptr [rip + byte_4f5f6b8], 0
	mov byte ptr [rip + byte_4f60ad8], 0
	mov byte ptr [rip + byte_4f61ef8], 0
	mov byte ptr [rip + byte_4f63318], 0
	mov byte ptr [rip + byte_4f64738], 0
	mov byte ptr [rip + byte_4f65b58], 0
	mov byte ptr [rip + byte_4f66f78], 0
	mov byte ptr [rip + byte_4f68398], 0
	mov byte ptr [rip + byte_4f697b8], 0
	mov byte ptr [rip + byte_4f6abd8], 0
	mov byte ptr [rip + byte_4f6bff8], 0
	mov byte ptr [rip + byte_4f6d418], 0
	mov byte ptr [rip + byte_4f6e838], 0
	mov byte ptr [rip + byte_4f6fc58], 0
	mov byte ptr [rip + byte_4f71078], 0
	mov byte ptr [rip + byte_4f72498], 0
	mov byte ptr [rip + byte_4f738b8], 0
	mov byte ptr [rip + byte_4f74cd8], 0
	mov byte ptr [rip + byte_4f760f8], 0
	mov byte ptr [rip + byte_4f77518], 0
	mov byte ptr [rip + byte_4f78938], 0
	xor eax, eax
	mov ebx, dword ptr [rip + realtime_event_ring_head_v1003]
	mov qword ptr [rbp - 36], 4259852
	cmp byte ptr [rip + realtime_marker_count_v1003], 0
	mov ecx, ebx
	setne al
	or dword ptr [rip + has_realtime_markers_v1003], eax
	mov eax, dword ptr [rip + realtime_event_ring_positions_v1003]
	mov byte ptr [rip + realtime_marker_count_v1003], 0
	mov byte ptr [rip + online_page_notice_kind_v1003], 0
	sub ecx, eax
	add ecx, dword ptr [rip + data_35f9398]
	cmp ecx, 15
	ja .Lc9446
	inc dword ptr [rip + realtime_dropped_event_count_v1003]
	jmp .Lc94dd
.Lc9446:
	lea edi, [rbx - 1]
	mov r14d, 8
	mov r15, qword ptr [rip + memcpy_ptr]
	lea rsi, [rbp - 36]
	and edi, eax
	sub ebx, edi
	cmp ebx, 8
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	mov rdx, rbx
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 36]
	mov rdx, r14
	call r15
	mov eax, dword ptr [rip + realtime_event_ring_positions_v1003]
	mov ebx, dword ptr [rip + realtime_event_ring_head_v1003]
	mov r14d, 4
	lea rsi, [rbp - 28]
	add eax, 8
	lea edi, [rbx - 1]
	and edi, eax
	sub ebx, edi
	cmp ebx, 4
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	mov rdx, rbx
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 28]
	mov rdx, r14
	call r15
	add dword ptr [rip + realtime_event_ring_positions_v1003], 16
	inc dword ptr [rip + online_client_data_35f94a4]
.Lc94dd:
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
	.size queue_realtime_state_notice_c9260, . - queue_realtime_state_notice_c9260
.endif

// Reads records of one type from a ring buffer and hands each to a handler.
.ifndef FROM_C_drain_shared_ring_cbec0
	.section .text.drain_shared_ring_cbec0,"ax",@progbits
	.globl drain_shared_ring_cbec0
	.type drain_shared_ring_cbec0,@function
drain_shared_ring_cbec0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov eax, dword ptr [rdi + 8]
	mov ebx, dword ptr [rdi + 4]
	mov dword ptr [rbp - 80], r8d
	mov qword ptr [rbp - 96], rcx
	mov qword ptr [rbp - 56], rax
	cmp eax, ebx
	je .Lcc172
	mov eax, esi
	mov r15d, esi
	mov r12, rdi
	mov qword ptr [rbp - 64], rdi
	cmp dword ptr [rdi + 4*rax + 16], 0
	mov qword ptr [rbp - 72], rax
	je .Lcc0e7
	mov r13, qword ptr [rip + memcpy_ptr]
	mov dword ptr [rbp - 76], 0
	mov qword ptr [rbp - 104], rdx
	mov dword ptr [rbp - 84], r15d
	.byte 0x0f,0x1f,0x40,0x00
.Lcbf20:
	mov r14d, dword ptr [r12]
	mov rbx, qword ptr [rbp - 56]
	mov eax, 8
	lea r15, [rip + drained_record_header_v1003]
	mov rdi, r15
	lea esi, [r14 - 1]
	and esi, ebx
	sub r14d, esi
	cmp r14d, 8
	cmovae r14d, eax
	add rsi, qword ptr [r12 + 336]
	mov rdx, r14
	call r13
	mov rsi, qword ptr [r12 + 336]
	mov edx, 8
	lea rdi, [r15 + r14]
	sub edx, r14d
	call r13
	mov r15d, dword ptr [r12]
	lea eax, [rbx + 8]
	movzx ebx, word ptr [rip + drained_record_header_v1003]
	lea rdi, [rip + online_client_data_508b378]
	lea esi, [r15 - 1]
	lea r14d, [rbx - 8]
	and esi, eax
	sub r15d, esi
	cmp r15d, r14d
	cmovae r15d, r14d
	add rsi, qword ptr [r12 + 336]
	mov rdx, r15
	call r13
	lea rax, [rip + drained_record_header_v1003]
	mov rsi, qword ptr [r12 + 336]
	sub r14d, r15d
	lea rdi, [r15 + rax + 8]
	mov r15d, dword ptr [rbp - 84]
	mov rdx, r14
	call r13
	cmp byte ptr [rip + online_client_byte_508b372], r15b
	jne .Lcc0a4
	mov r14, qword ptr [rbp - 104]
	lea r13, [rbp - 48]
	test r14, r14
	je .Lcbff5
	mov rsi, qword ptr [rbp - 96]
	lea rdi, [rip + drained_record_header_v1003]
	call r14
	test eax, eax
	je .Lcc0a4
.Lcbff5:
	mov r14d, dword ptr [r12]
	mov rcx, r12
	mov rdi, r13
	mov r13, qword ptr [rip + memcpy_ptr]
	mov eax, 8
	mov rcx, qword ptr [rcx + 336]
	lea r12d, [r14 - 1]
	and r12d, dword ptr [rbp - 56]
	mov qword ptr [rbp - 120], rcx
	sub r14d, r12d
	cmp r14d, 8
	cmovae r14d, eax
	add r12, rcx
	mov rsi, r12
	mov rdx, r14
	call r13
	mov rsi, qword ptr [rbp - 120]
	mov r15d, 8
	lea rdi, [rbp + r14 - 48]
	sub r15d, r14d
	mov qword ptr [rbp - 112], rdi
	mov rdx, r15
	call r13
	movzx eax, byte ptr [rbp - 46]
	test al, al
	je .Lcc097
	mov rdx, qword ptr [rbp - 64]
	cmp al, 80
	movzx eax, al
	mov ecx, 0
	mov rdi, r12
	lea rsi, [rbp - 48]
	cmovae eax, ecx
	movzx eax, al
	dec dword ptr [rdx + 4*rax + 16]
	mov rdx, r14
	mov byte ptr [rbp - 46], 0
	call r13
	mov rax, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 112]
	mov rdx, r15
	mov rdi, qword ptr [rax + 336]
	call r13
.Lcc097:
	cmp dword ptr [rbp - 80], 0
	jne .Lcc0de
	inc dword ptr [rbp - 76]
	mov r12, qword ptr [rbp - 64]
.Lcc0a4:
	mov rax, qword ptr [rbp - 56]
	add ebx, 7
	and ebx, -8
	add eax, ebx
	mov ebx, dword ptr [r12 + 4]
	mov qword ptr [rbp - 56], rax
	cmp eax, ebx
	je .Lcc0d6
	mov rax, qword ptr [rbp - 72]
	mov r13, qword ptr [rip + memcpy_ptr]
	cmp dword ptr [r12 + 4*rax + 16], 0
	jne .Lcbf20
	jmp .Lcc0e7
.Lcc0d6:
	mov rax, qword ptr [rbp - 56]
	mov ebx, eax
	jmp .Lcc0e7
.Lcc0de:
	mov r12, qword ptr [rbp - 64]
	mov ebx, dword ptr [r12 + 4]
.Lcc0e7:
	mov r13d, dword ptr [r12 + 8]
	cmp r13d, ebx
	.byte 0x0f,0x84,0x7d,0x00,0x00,0x00
	mov eax, dword ptr [r12]
	mov r14, qword ptr [r12 + 336]
	mov qword ptr [rbp - 72], rax
	dec eax
	mov dword ptr [rbp - 56], eax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lcc110:
	mov esi, r13d
	and esi, dword ptr [rbp - 56]
	mov r12, qword ptr [rbp - 72]
	mov r15, qword ptr [rip + memcpy_ptr]
	mov eax, 8
	lea rdi, [rbp - 48]
	sub r12d, esi
	cmp r12d, 8
	cmovae r12d, eax
	add rsi, r14
	mov rdx, r12
	call r15
	mov edx, 8
	lea rdi, [rbp + r12 - 48]
	mov rsi, r14
	sub edx, r12d
	mov r12, qword ptr [rbp - 64]
	call r15
	cmp byte ptr [rbp - 46], 0
	jne .Lcc172
	movzx eax, word ptr [rbp - 48]
	add eax, 7
	and eax, -8
	add r13d, eax
	mov dword ptr [r12 + 8], r13d
	cmp r13d, ebx
	jne .Lcc110
.Lcc172:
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
	.size drain_shared_ring_cbec0, . - drain_shared_ring_cbec0
.endif

// Appends a typed record to the ring shared with the menu.
.ifndef FROM_C_push_shared_ring_record_cc190
	.section .text.push_shared_ring_record_cc190,"ax",@progbits
	.globl push_shared_ring_record_cc190
	.type push_shared_ring_record_cc190,@function
push_shared_ring_record_cc190:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, edi
	mov r12d, esi
	mov r14d, ecx
	mov ebx, edi
	mov qword ptr [rbp - 56], rdx
	add eax, -6
	mov byte ptr [rbp - 41], r12b
	cmp eax, 61
	ja .Lcc32a
	lea rcx, [rip + jpt_CC1D0]
	mov r15b, 1
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov r13d, 64
	jmp .Lcc2fe
	movzx esi, bl
	lea rdi, [rip + realtime_event_ring_head_v1003]
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	jmp .Lcc325
	movzx esi, bl
	lea rdi, [rip + realtime_event_ring_head_v1003]
	lea rdx, [rip + match_record_type_cc470]
	lea rcx, [rbp - 41]
	mov r8d, 1
	call drain_shared_ring_cbec0
	movzx r12d, byte ptr [rbp - 41]
	jmp .Lcc32a
	mov rcx, qword ptr [rbp - 56]
	lea rdi, [rip + realtime_event_ring_head_v1003]
	lea rdx, [rip + match_record_key_cc460]
	mov esi, 13
	mov r8d, 1
	call drain_shared_ring_cbec0
	mov r13d, 128
	jmp .Lcc2b4
	mov rax, qword ptr [rbp - 56]
	mov byte ptr [rbp - 45], r12b
	lea rdi, [rip + realtime_event_ring_head_v1003]
	lea rdx, [rip + match_record_type_and_slot_cc480]
	lea rcx, [rbp - 45]
	mov esi, 22
	movzx eax, byte ptr [rax + 12]
	mov byte ptr [rbp - 44], al
	jmp .Lcc31f
	mov rax, qword ptr [rbp - 56]
	mov r13d, 1024
	movzx eax, byte ptr [rax]
	test al, al
	js .Lcc2b4
	lea rdi, [rip + realtime_event_ring_head_v1003]
	lea rdx, [rip + match_record_type_and_index_cc4a0]
	lea rcx, [rbp - 43]
	mov esi, 24
	mov r8d, 1
	mov byte ptr [rbp - 43], r12b
	mov byte ptr [rbp - 42], al
	call drain_shared_ring_cbec0
	jmp .Lcc2b4
	mov r13d, 16
.Lcc2b4:
	xor r15d, r15d
	jmp .Lcc2fe
	mov r13d, 2048
	jmp .Lcc2fe
	mov rcx, qword ptr [rbp - 56]
	mov byte ptr [rbp - 48], r12b
	lea rdi, [rip + realtime_event_ring_head_v1003]
	lea rdx, [rip + match_record_type_and_key_cc440]
	mov esi, 19
	mov r8d, 1
	movzx eax, byte ptr [rcx]
	mov byte ptr [rbp - 47], al
	movzx eax, byte ptr [rcx + 1]
	lea rcx, [rbp - 48]
	mov byte ptr [rbp - 46], al
	call drain_shared_ring_cbec0
	mov r13d, 256
.Lcc2fe:
	movzx esi, bl
	lea rax, [rip + realtime_event_ring_head_v1003]
	cmp dword ptr [rax + 4*rsi + 16], r13d
	jb .Lcc32a
	test r15b, r15b
	jne .Lcc371
	lea rdi, [rip + realtime_event_ring_head_v1003]
	xor edx, edx
	xor ecx, ecx
.Lcc31f:
	mov r8d, 1
.Lcc325:
	call drain_shared_ring_cbec0
.Lcc32a:
	lea eax, [r14 + 8]
	mov word ptr [rbp - 64], ax
	mov byte ptr [rbp - 62], bl
	mov byte ptr [rbp - 61], r12b
	mov dword ptr [rbp - 60], 0
	cmp r14d, 808
	ja .Lcc371
	mov r12d, dword ptr [rip + realtime_event_ring_head_v1003]
	mov eax, dword ptr [rip + realtime_event_ring_positions_v1003]
	lea r15d, [r14 + 15]
	and r15d, 1048568
	mov ecx, r12d
	sub ecx, eax
	add ecx, dword ptr [rip + data_35f9398]
	cmp ecx, r15d
	jae .Lcc37c
.Lcc371:
	inc dword ptr [rip + realtime_dropped_event_count_v1003]
	jmp .Lcc429
.Lcc37c:
	lea edi, [r12 - 1]
	mov r13d, 8
	lea rsi, [rbp - 64]
	and edi, eax
	sub r12d, edi
	cmp r12d, 8
	cmovae r12d, r13d
	add rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rip + memcpy_ptr]
	mov rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	sub r13d, r12d
	lea rsi, [rbp + r12 - 64]
	mov rdx, r13
	call rax
	mov eax, dword ptr [rip + realtime_event_ring_positions_v1003]
	mov r12d, dword ptr [rip + realtime_event_ring_head_v1003]
	mov r13, qword ptr [rbp - 56]
	add eax, 8
	lea edi, [r12 - 1]
	mov rsi, r13
	and edi, eax
	sub r12d, edi
	cmp r12d, r14d
	cmovae r12d, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	add r13, r12
	sub r14d, r12d
	mov rsi, r13
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	movzx eax, bl
	lea rcx, [rip + realtime_event_ring_head_v1003]
	add dword ptr [rip + realtime_event_ring_positions_v1003], r15d
	inc dword ptr [rcx + 4*rax + 16]
.Lcc429:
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
	.size push_shared_ring_record_cc190, . - push_shared_ring_record_cc190
.endif

// Ring match callback comparing a type byte and a 16 bit key.
.ifndef FROM_C_match_record_type_and_key_cc440
	.section .text.match_record_type_and_key_cc440,"ax",@progbits
	.globl match_record_type_and_key_cc440
	.type match_record_type_and_key_cc440,@function
match_record_type_and_key_cc440:
	xor eax, eax
	movzx ecx, byte ptr [rdi + 3]
	cmp cl, byte ptr [rsi]
	jne .Lcc457
	movzx ecx, word ptr [rsi + 1]
	xor eax, eax
	cmp cx, word ptr [rdi + 8]
	sete al
.Lcc457:
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size match_record_type_and_key_cc440, . - match_record_type_and_key_cc440
.endif

// Ring match callback comparing a 16 bit key.
.ifndef FROM_C_match_record_key_cc460
	.section .text.match_record_key_cc460,"ax",@progbits
	.globl match_record_key_cc460
	.type match_record_key_cc460,@function
match_record_key_cc460:
	movzx ecx, word ptr [rdi + 8]
	xor eax, eax
	cmp cx, word ptr [rsi]
	sete al
	ret
	int3
	int3
	int3
	.size match_record_key_cc460, . - match_record_key_cc460
.endif

// Ring match callback comparing a type byte.
.ifndef FROM_C_match_record_type_cc470
	.section .text.match_record_type_cc470,"ax",@progbits
	.globl match_record_type_cc470
	.type match_record_type_cc470,@function
match_record_type_cc470:
	movzx ecx, byte ptr [rdi + 3]
	xor eax, eax
	cmp cl, byte ptr [rsi]
	sete al
	ret
	int3
	int3
	int3
	int3
	.size match_record_type_cc470, . - match_record_type_cc470
.endif

// Ring match callback comparing a type byte and the byte at offset 20.
.ifndef FROM_C_match_record_type_and_slot_cc480
	.section .text.match_record_type_and_slot_cc480,"ax",@progbits
	.globl match_record_type_and_slot_cc480
	.type match_record_type_and_slot_cc480,@function
match_record_type_and_slot_cc480:
	xor eax, eax
	movzx ecx, byte ptr [rdi + 3]
	cmp cl, byte ptr [rsi]
	jne .Lcc496
	movzx ecx, byte ptr [rdi + 20]
	xor eax, eax
	cmp cl, byte ptr [rsi + 1]
	sete al
.Lcc496:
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
	.size match_record_type_and_slot_cc480, . - match_record_type_and_slot_cc480
.endif

// Ring match callback comparing a type byte and the byte at offset 8.
.ifndef FROM_C_match_record_type_and_index_cc4a0
	.section .text.match_record_type_and_index_cc4a0,"ax",@progbits
	.globl match_record_type_and_index_cc4a0
	.type match_record_type_and_index_cc4a0,@function
match_record_type_and_index_cc4a0:
	xor eax, eax
	movzx ecx, byte ptr [rdi + 3]
	cmp cl, byte ptr [rsi]
	jne .Lcc4b6
	movzx ecx, byte ptr [rdi + 8]
	xor eax, eax
	cmp cl, byte ptr [rsi + 1]
	sete al
.Lcc4b6:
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
	.size match_record_type_and_index_cc4a0, . - match_record_type_and_index_cc4a0
.endif

// Reads the menu's arena address and size from its control page.
.ifndef FROM_C_read_menu_arena_bounds_cc4c0
	.section .text.read_menu_arena_bounds_cc4c0,"ax",@progbits
	.globl read_menu_arena_bounds_cc4c0
	.type read_menu_arena_bounds_cc4c0,@function
read_menu_arena_bounds_cc4c0:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	movabs rax, 627065225248
	je .Lcc4f0
	lea rsi, [rbp - 16]
	mov rdi, rax
	mov edx, 16
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .Lcc507
.Lcc4f0:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 16]
	mov rsi, rax
	mov ecx, 16
	call read_game_memory_81670
.Lcc507:
	xor ecx, ecx
	test eax, eax
	je .Lcc514
	mov eax, 4294967295
	jmp .Lcc53b
.Lcc514:
	mov rax, qword ptr [rbp - 16]
	mov rdx, qword ptr [rbp - 8]
	mov ecx, 0
	mov qword ptr [rip + menu_arena_start_address_v1003], rax
	cmp rdx, 16777217
	mov eax, 0
	cmovb rcx, rdx
	adc eax, -1
.Lcc53b:
	mov qword ptr [rip + menu_arena_size_v1003], rcx
	add rsp, 16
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
	.size read_menu_arena_bounds_cc4c0, . - read_menu_arena_bounds_cc4c0
.endif

// Keeps the last eight delay and time offset samples.
.ifndef FROM_C_record_clock_sample_cd530
	.section .text.record_clock_sample_cd530,"ax",@progbits
	.globl record_clock_sample_cd530
	.type record_clock_sample_cd530,@function
record_clock_sample_cd530:
	sub rdx, rdi
	jb .Lcd5af
	mov rax, rdx
	shr rax
	add rdi, rax
	movzx eax, byte ptr [rip + clock_sample_count_v1003]
	sub rsi, rdi
	cmp rax, 8
	jne .Lcd57e
	movzx eax, byte ptr [rip + clock_sample_index_v1003]
	lea rcx, [rip + clock_sample_table_v1003]
	lea edi, [rax + 1]
	shl eax, 4
	and dil, 7
	mov qword ptr [rax + rcx + 343720], rdx
	mov qword ptr [rax + rcx + 343728], rsi
	mov byte ptr [rip + clock_sample_index_v1003], dil
	ret
.Lcd57e:
	movzx edi, byte ptr [rip + clock_sample_index_v1003]
	lea r8d, [rax + 1]
	lea rcx, [rip + clock_sample_table_v1003]
	mov byte ptr [rip + clock_sample_count_v1003], r8b
	add eax, edi
	and eax, 7
	shl eax, 4
	mov qword ptr [rax + rcx + 343720], rdx
	mov qword ptr [rax + rcx + 343728], rsi
.Lcd5af:
	ret
	.size record_clock_sample_cd530, . - record_clock_sample_cd530
.endif

// Unsure: scans waiting reliable events and counts certain kinds up to a limit.
.ifndef FROM_C_check_reliable_queue_room_cd5b0
	.section .text.check_reliable_queue_room_cd5b0,"ax",@progbits
	.globl check_reliable_queue_room_cd5b0
	.type check_reliable_queue_room_cd5b0,@function
check_reliable_queue_room_cd5b0:
	movzx eax, word ptr [rip + reliable_next_sequence_v1003]
	test ax, ax
	je .Lcd770
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movzx ebx, word ptr [rip + online_client_short_4ef6c2e]
	movzx ecx, byte ptr [rip + reliable_queue_head_v1003]
	lea r15, [rip + clock_sample_table_v1003]
	mov r13d, 3409096
	jmp .Lcd677
.Lcd5ee:
	cmp ecx, 7
	ja .Lcd762
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lcd600:
	dec eax
	lea rdi, [rip + reliable_queue_tail_v1003]
	lea rsi, [rip + online_client_data_4ef8196]
	movzx edx, ax
	mov word ptr [rip + reliable_next_sequence_v1003], ax
	add edx, edx
	call qword ptr [rip + memmove_ptr]
	lea edx, [rbx + 1]
	lea ecx, [r12 + 1]
	mov word ptr [r15 + 2*r12 + 7674], r14w
	mov byte ptr [r12 + r15 + 7770], 0
	mov qword ptr [r15 + 8*r12 + 7800], 0
	mov word ptr [rip + online_client_short_4ef6c2e], dx
	mov byte ptr [rip + reliable_queue_head_v1003], cl
	mov word ptr [r15 + 2*r12 + 7722], bx
	inc qword ptr [rip + online_client_long_4f4a0d0]
	mov ebx, edx
	movzx eax, word ptr [rip + reliable_next_sequence_v1003]
	test ax, ax
	je .Lcd762
.Lcd677:
	movzx r12d, cl
	xor ecx, ecx
	cmp qword ptr [rip + reliable_queue_extra_v1003], 0
	setne cl
	shl ecx, 4
	or ecx, 8
	cmp ecx, r12d
	jbe .Lcd762
	test r12, r12
	je .Lcd6af
	mov ecx, ebx
	sub cx, word ptr [rip + online_client_short_4ef807a]
	cmp cx, 23
	ja .Lcd762
.Lcd6af:
	movzx r14d, word ptr [rip + reliable_queue_tail_v1003]
	imul rcx, r14, 816
	movzx edx, byte ptr [rcx + r15 + 9688]
	cmp edx, 24
	ja .Lcd6f7
	bt r13d, edx
	jb .Lcd600
	cmp edx, 24
	jne .Lcd6f7
	test r12b, r12b
	je .Lcd600
	lea rcx, [rcx + r15 + 9688]
	cmp byte ptr [rcx + 9], 0
	jns .Lcd700
	jmp .Lcd600
.Lcd6f7:
	test r12b, r12b
	je .Lcd600
.Lcd700:
	xor ecx, ecx
	xor edx, edx
	jmp .Lcd71e
.Lcd706:
	mov esi, 1
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lcd710:
	add ecx, esi
	inc rdx
	cmp r12, rdx
	je .Lcd5ee
.Lcd71e:
	movzx esi, word ptr [r15 + 2*rdx + 7674]
	imul rdi, rsi, 816
	movzx r8d, byte ptr [rdi + r15 + 9688]
	cmp r8d, 24
	ja .Lcd706
	bt r13d, r8d
	mov esi, 0
	jb .Lcd710
	cmp r8d, 24
	jne .Lcd706
	lea rdi, [rdi + r15 + 9688]
	xor esi, esi
	cmp byte ptr [rdi + 9], 0
	setns sil
	jmp .Lcd710
.Lcd762:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.Lcd770:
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
	.size check_reliable_queue_room_cd5b0, . - check_reliable_queue_room_cd5b0
.endif

// Returns the game color name closest to an RGB value.
.ifndef FROM_C_pick_game_color_name_cdfd0
	.section .text.pick_game_color_name_cdfd0,"ax",@progbits
	.globl pick_game_color_name_cdfd0
	.type pick_game_color_name_cdfd0,@function
pick_game_color_name_cdfd0:
	mov edx, edi
	mov esi, edi
	vmovd xmm0, edi
	movzx eax, dl
	shr esi, 16
	movzx ecx, dh
	lea r8d, [rax - 205]
	lea edx, [rsi - 32]
	lea edi, [rcx - 153]
	vmovd xmm1, ecx
	lea r9d, [rax - 149]
	vmovd xmm2, eax
	lea r10d, [rax - 136]
	imul r8d, r8d
	imul edx, edx
	imul edi, edi
	imul r9d, r9d
	vpbroadcastd xmm0, xmm0
	vpsrld xmm0, xmm0, 16
	vpaddd xmm0, xmm0, xmmword ptr [rip + online_client_block_ab5b60]
	vpbroadcastd xmm1, xmm1
	vpaddd xmm1, xmm1, xmmword ptr [rip + online_client_block_ab8fb0]
	vpbroadcastd xmm2, xmm2
	vpaddd xmm2, xmm2, xmmword ptr [rip + online_client_block_ab8040]
	lea r8d, [r8 + 2*r8]
	lea r9d, [r9 + 2*r9]
	lea edx, [r8 + 2*rdx]
	lea r8d, [rcx - 221]
	lea edx, [rdx + 4*rdi]
	lea edi, [rsi - 122]
	imul r8d, r8d
	imul edi, edi
	lea edi, [r9 + 2*rdi]
	lea r9d, [rcx - 136]
	vpmulld xmm0, xmm0, xmm0
	lea edi, [rdi + 4*r8]
	xor r8d, r8d
	vpmulld xmm1, xmm1, xmm1
	cmp edi, edx
	cmovb edx, edi
	setb r8b
	lea edi, [rsi - 136]
	imul r10d, r10d
	imul r9d, r9d
	imul edi, edi
	vpaddd xmm0, xmm0, xmm0
	vpslld xmm1, xmm1, 2
	lea r10d, [r10 + 2*r10]
	vpaddd xmm0, xmm0, xmm1
	vpmulld xmm1, xmm2, xmm2
	lea edi, [r10 + 2*rdi]
	lea edi, [rdi + 4*r9]
	lea r9d, [rax - 144]
	cmp edi, edx
	cmovb edx, edi
	mov edi, 2
	vpaddd xmm2, xmm1, xmm1
	cmovae rdi, r8
	add esi, 4294967050
	imul r9d, r9d
	lea r8d, [rcx - 169]
	vpaddd xmm1, xmm1, xmm2
	imul esi, esi
	imul r8d, r8d
	vpaddd xmm0, xmm1, xmm0
	vpextrd eax, xmm0, 3
	vpextrd ecx, xmm0, 2
	lea r9d, [r9 + 2*r9]
	lea esi, [r9 + 2*rsi]
	lea r8d, [rsi + 4*r8]
	mov esi, 3
	cmp r8d, edx
	cmovb edx, r8d
	cmovae rsi, rdi
	vpextrd edi, xmm0, 1
	cmp eax, edx
	cmovae eax, edx
	cmp ecx, eax
	cmovae ecx, eax
	cmp edi, ecx
	cmovae edi, ecx
	vmovd xmm1, edi
	vpinsrd xmm1, xmm1, ecx, 1
	mov ecx, 4
	vpinsrd xmm1, xmm1, eax, 2
	vpinsrd xmm1, xmm1, edx, 3
	mov edx, 5
	vpmaxud xmm1, xmm0, xmm1
	vpcmpeqd xmm0, xmm0, xmm1
	vmovmskps eax, xmm0
	xor eax, 15
	test al, 8
	cmove rcx, rsi
	test al, 4
	cmove rdx, rcx
	test al, 2
	mov ecx, 6
	cmove rcx, rdx
	test al, 1
	mov eax, 7
	cmove rax, rcx
	lea rcx, [rip + online_client_data_b4bd20]
	lea rax, [rax + 2*rax]
	lea rax, [rcx + 4*rax + 4]
	ret
	int3
	int3
	.size pick_game_color_name_cdfd0, . - pick_game_color_name_cdfd0
.endif

// Sets the status text and queues a notification for the menu.
.ifndef FROM_C_show_online_notice_ce190
	.section .text.show_online_notice_ce190,"ax",@progbits
	.globl show_online_notice_ce190
	.type show_online_notice_ce190,@function
show_online_notice_ce190:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	lea rdi, [rip + online_status_text_v1003]
	lea rdx, [rip + aS]
	mov esi, 96
	xor eax, eax
	mov rcx, rbx
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rip + aVi2getherS]
	mov rsi, rbx
	xor eax, eax
	mov byte ptr [rip + online_status_revision_v1003], 0
	call log_printf_7eef0
	movzx eax, byte ptr [rip + online_menu_revision_v1003]
	mov ecx, 1
	inc al
	movzx eax, al
	cmovne ecx, eax
	cmp qword ptr [rip + voice_talk_record_v1003], 0
	mov byte ptr [rip + online_menu_revision_v1003], cl
	mov byte ptr [rip + online_status_revision_v1003], cl
	je .Lce209
	cmp dword ptr [rip + notice_setting_value_v1003], 0
	je .Lce209
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lce209:
	mov eax, dword ptr [rip + notice_queue_read_count_v1003]
	mov ecx, dword ptr [rip + notice_queue_write_count_v1003]
	mov edx, eax
	sub edx, ecx
	cmp edx, 6
	jb .Lce226
	inc ecx
	mov dword ptr [rip + notice_queue_write_count_v1003], ecx
.Lce226:
	mov ecx, eax
	mov edx, 2863311531
	lea rsi, [rip + online_notice_queue_v1003]
	imul rdx, rcx
	mov ecx, eax
	inc eax
	shr rdx, 34
	add edx, edx
	lea edx, [rdx + 2*rdx]
	sub ecx, edx
	mov byte ptr [rcx + rsi + 1536], 0
	mov dword ptr [rip + notice_queue_read_count_v1003], eax
	shl ecx, 8
	movabs rax, 4992332843464149334
	mov qword ptr [rcx + rsi], rax
	mov eax, 2166136261
	mov dword ptr [rcx + rsi + 8], 2112082
	test rbx, rbx
	je .Lce2a5
	movzx edx, byte ptr [rbx]
	test dl, dl
	je .Lce2a5
	lea rdi, [rbx + 1]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lce290:
	movzx edx, dl
	xor edx, eax
	imul eax, edx, 16777619
	movzx edx, byte ptr [rdi]
	inc rdi
	test dl, dl
	jne .Lce290
.Lce2a5:
	add rsi, rcx
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	jne .Lce2c9
	mov edi, dword ptr [rip + notice_record_v1003]
	lea ecx, [rdi - 131072]
	cmp ecx, 4294836225
	jae .Lce373
.Lce2c9:
	movzx edi, byte ptr [rbx]
	lea rax, [rsi + 11]
	test dil, dil
	je .Lce35c
	mov ecx, 11
	xor edx, edx
.Lce2e0:
	test edx, edx
	setne r8b
	cmp dil, 37
	setne r9b
	or r9b, r8b
	jne .Lce310
	cmp byte ptr [rbx + 1], 115
	jne .Lce310
	inc rbx
	mov edx, 1
	jmp .Lce316
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lce310:
	inc rcx
	mov byte ptr [rax], dil
.Lce316:
	movzx edi, byte ptr [rbx + 1]
	lea rax, [rsi + rcx]
	test dil, dil
	je .Lce32c
	inc rbx
	cmp rcx, 111
	jl .Lce2e0
.Lce32c:
	cmp rcx, 111
	jb .Lce35c
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lce340:
	cmp rax, rsi
	jbe .Lce35c
	movzx ecx, byte ptr [rax - 1]
	dec rax
	cmp cl, -64
	jl .Lce340
	lea rdx, [rax + 1]
	cmp cl, -64
	cmovb rax, rdx
.Lce35c:
	mov byte ptr [rax], 0
	lea rdi, [rip + aVi2getherNotif]
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	jmp log_printf_7eef0
.Lce373:
	xor edx, edx
	lea rcx, [rip + notice_record_v1003]
	jmp .Lce394
	.byte 0x66,0x90
.Lce380:
	mov edx, r8d
	mov r8d, edi
	inc edx
.Lce388:
	mov edi, r8d
	cmp edx, r8d
	jae .Lce2c9
.Lce394:
	lea r8d, [rdi + rdx]
	shr r8d
	lea r9d, [8*r8]
	cmp dword ptr [r9 + rcx + 8], eax
	jb .Lce380
	ja .Lce388
	mov eax, dword ptr [r9 + rcx + 12]
	cmp rax, 1048574
	ja .Lce2c9
	cmp byte ptr [rax + rcx], 0
	lea rdx, [rcx + rax]
	cmovne rbx, rdx
	jmp .Lce2c9
	int3
	int3
	.size show_online_notice_ce190, . - show_online_notice_ce190
.endif

// Leaves the session, closes the connection and publishes the final status.
.ifndef FROM_C_shutdown_online_client_ce3d0
	.section .text.shutdown_online_client_ce3d0,"ax",@progbits
	.globl shutdown_online_client_ce3d0
	.type shutdown_online_client_ce3d0,@function
shutdown_online_client_ce3d0:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rbx, rdi
	lea rsi, [rbp - 24]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	imul rax, qword ptr [rbp - 24], 1000
	movabs rdx, 4835703278458516699
	mulx rdx, rdx, qword ptr [rbp - 16]
	mov qword ptr [rip + rejoin_deadline_at_v1003], 0
	and byte ptr [rip + data_4497826], -33
	cmp dword ptr [rip + online_server_socket_v1003], 0
	js .Lce45e
	cmp dword ptr [rip + online_session_status_v1003], 0
	je .Lce438
	shr rdx, 18
	mov rdi, rbx
	xor esi, esi
	add rdx, rax
	call leave_online_session_c1010
.Lce438:
	call close_online_connection_c7dd0
	movzx eax, byte ptr [rip + session_phase_v1003]
	mov esi, 3
	add al, -7
	cmp al, -2
	sbb edi, edi
	call finish_session_rejoin_c2420
	call build_online_status_block_c1350
	call publish_online_status_c1700
.Lce45e:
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
	int3
	int3
	int3
	int3
	.size shutdown_online_client_ce3d0, . - shutdown_online_client_ce3d0
.endif

// Resolves the server, opens the socket and prepares the key exchange.
.ifndef FROM_C_open_online_connection_ce470
	.section .text.open_online_connection_ce470,"ax",@progbits
	.globl open_online_connection_ce470
	.type open_online_connection_ce470,@function
open_online_connection_ce470:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 152
	cmp dword ptr [rip + online_server_socket_v1003], 0
	mov rbx, rdi
	js .Lce7f6
.Lce490:
	movabs r14, 158913789953
	lea rdx, [rip + online_session_private_key_v1003]
	lea rdi, [rbp - 128]
	lea rcx, [rbp - 64]
	mov esi, 2
	xor r8d, r8d
	xor r9d, r9d
	mov qword ptr [rbp - 64], 32
	mov qword ptr [rbp - 128], r14
	call qword ptr [rip + sysctl_ptr]
	mov ecx, eax
	mov eax, 13
	test ecx, ecx
	jne .Lcea91
	cmp qword ptr [rbp - 64], 32
	jne .Lcea91
	lea rdi, [rbp - 128]
	lea rdx, [rbp - 140]
	lea rcx, [rbp - 64]
	mov esi, 2
	xor r8d, r8d
	xor r9d, r9d
	mov qword ptr [rbp - 128], r14
	mov qword ptr [rbp - 64], 4
	call qword ptr [rip + sysctl_ptr]
	test eax, eax
	jne .Lce9e4
	cmp qword ptr [rbp - 64], 4
	jne .Lce9e4
	lea r14, [rip + online_session_private_key_v1003]
	lea rdx, [rip + data_b487a0]
	lea rdi, [rbp - 176]
	mov rsi, r14
	call x25519_scalar_multiply_9d0b0
	lea rdx, [rip + online_account_key_v1003]
	lea rdi, [rbp - 64]
	mov rsi, r14
	call x25519_scalar_multiply_9d0b0
	test eax, eax
	mov eax, 13
	jne .Lcea91
	mov al, 49
	mov ecx, 3
	xor edx, edx
	lea rsi, [rip + online_client_data_aeb820]
	lea rdi, [rip + online_client_data_aea2a0]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lce580:
	movzx r9d, byte ptr [rdx + rsi]
	mov r8d, ecx
	add rcx, 7
	and r8d, 31
	xor r9b, al
	xor r9b, byte ptr [r8 + rdi]
	add al, 93
	xor byte ptr [rbp + rdx - 64], r9b
	inc rdx
	cmp rdx, 32
	jne .Lce580
	lea rcx, [rip + aLo1SrvChan]
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 64]
	xor edx, edx
	xor r14d, r14d
	call chacha20_block_9ecc0
	vmovups ymm0, ymmword ptr [rbp - 128]
	vmovups ymm1, ymmword ptr [rbp - 96]
	mov rdi, rbx
	vmovups ymmword ptr [rip + online_send_key_v1003], ymm0
	vmovups ymmword ptr [rip + online_receive_key_v1003], ymm1
	mov byte ptr [rbp - 128], 0
	mov byte ptr [rbp - 127], 0
	mov byte ptr [rbp - 126], 0
	mov byte ptr [rbp - 125], 0
	mov byte ptr [rbp - 124], 0
	mov byte ptr [rbp - 123], 0
	mov byte ptr [rbp - 122], 0
	mov byte ptr [rbp - 121], 0
	mov byte ptr [rbp - 120], 0
	mov byte ptr [rbp - 119], 0
	mov byte ptr [rbp - 118], 0
	mov byte ptr [rbp - 117], 0
	mov byte ptr [rbp - 116], 0
	mov byte ptr [rbp - 115], 0
	mov byte ptr [rbp - 114], 0
	mov byte ptr [rbp - 113], 0
	mov byte ptr [rbp - 112], 0
	mov byte ptr [rbp - 111], 0
	mov byte ptr [rbp - 110], 0
	mov byte ptr [rbp - 109], 0
	mov byte ptr [rbp - 108], 0
	mov byte ptr [rbp - 107], 0
	mov byte ptr [rbp - 106], 0
	mov byte ptr [rbp - 105], 0
	mov byte ptr [rbp - 104], 0
	mov byte ptr [rbp - 103], 0
	mov byte ptr [rbp - 102], 0
	mov byte ptr [rbp - 101], 0
	mov byte ptr [rbp - 100], 0
	mov byte ptr [rbp - 99], 0
	mov byte ptr [rbp - 98], 0
	mov byte ptr [rbp - 97], 0
	mov byte ptr [rbp - 96], 0
	mov byte ptr [rbp - 95], 0
	mov byte ptr [rbp - 94], 0
	mov byte ptr [rbp - 93], 0
	mov byte ptr [rbp - 92], 0
	mov byte ptr [rbp - 91], 0
	mov byte ptr [rbp - 90], 0
	mov byte ptr [rbp - 89], 0
	mov byte ptr [rbp - 88], 0
	mov byte ptr [rbp - 87], 0
	mov byte ptr [rbp - 86], 0
	mov byte ptr [rbp - 85], 0
	mov byte ptr [rbp - 84], 0
	mov byte ptr [rbp - 83], 0
	mov byte ptr [rbp - 82], 0
	mov byte ptr [rbp - 81], 0
	mov byte ptr [rbp - 80], 0
	mov byte ptr [rbp - 79], 0
	mov byte ptr [rbp - 78], 0
	mov byte ptr [rbp - 77], 0
	mov byte ptr [rbp - 76], 0
	mov byte ptr [rbp - 75], 0
	mov byte ptr [rbp - 74], 0
	mov byte ptr [rbp - 73], 0
	mov byte ptr [rbp - 72], 0
	mov byte ptr [rbp - 71], 0
	mov byte ptr [rbp - 70], 0
	mov byte ptr [rbp - 69], 0
	mov byte ptr [rbp - 68], 0
	mov byte ptr [rbp - 67], 0
	mov byte ptr [rbp - 66], 0
	mov byte ptr [rbp - 65], 0
	mov byte ptr [rbp - 64], 0
	mov byte ptr [rbp - 63], 0
	mov byte ptr [rbp - 62], 0
	mov byte ptr [rbp - 61], 0
	mov byte ptr [rbp - 60], 0
	mov byte ptr [rbp - 59], 0
	mov byte ptr [rbp - 58], 0
	mov byte ptr [rbp - 57], 0
	mov byte ptr [rbp - 56], 0
	mov byte ptr [rbp - 55], 0
	mov byte ptr [rbp - 54], 0
	mov byte ptr [rbp - 53], 0
	mov byte ptr [rbp - 52], 0
	mov byte ptr [rbp - 51], 0
	mov byte ptr [rbp - 50], 0
	mov byte ptr [rbp - 49], 0
	mov byte ptr [rbp - 48], 0
	mov byte ptr [rbp - 47], 0
	mov byte ptr [rbp - 46], 0
	mov byte ptr [rbp - 45], 0
	mov byte ptr [rbp - 44], 0
	mov byte ptr [rbp - 43], 0
	mov byte ptr [rbp - 42], 0
	mov byte ptr [rbp - 41], 0
	mov byte ptr [rbp - 40], 0
	mov byte ptr [rbp - 39], 0
	mov byte ptr [rbp - 38], 0
	mov byte ptr [rbp - 37], 0
	mov byte ptr [rbp - 36], 0
	mov byte ptr [rbp - 35], 0
	mov byte ptr [rbp - 34], 0
	mov byte ptr [rbp - 33], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + online_connect_packet_v1003], ymm0
	vmovups ymmword ptr [rip + online_client_block_4497adc], ymm0
	vmovups ymmword ptr [rip + online_client_data_4497abc], ymm0
	vmovups ymm0, ymmword ptr [rbp - 176]
	mov eax, dword ptr [rbp - 140]
	mov word ptr [rip + online_connect_packet_v1003], 769
	mov byte ptr [rip + online_client_data_4497a9e], 1
	mov dword ptr [rip + online_client_data_4497aa0], eax
	vmovups ymmword ptr [rip + online_client_data_4497aa4], ymm0
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rip + is_online_connected_v1003], 1
	vmovups xmmword ptr [rip + online_receive_window_v1003], xmm0
	mov dword ptr [rip + online_missed_reply_count_v1003], 0
	mov byte ptr [rip + data_4497a61], 0
	mov byte ptr [rip + online_socket_error_count_v1003], 0
	mov qword ptr [rip + online_session_id_v1003], 0
	vzeroupper
	call send_connect_request_ceaa0
	test eax, eax
	mov eax, 12
	cmovne eax, r14d
	jmp .Lcea91
.Lce7f6:
	vxorps xmm0, xmm0, xmm0
	movabs rax, 8589934594
	lea rdx, [rip + aD_0]
	lea rdi, [rbp - 140]
	mov esi, 8
	mov ecx, 30227
	mov qword ptr [rbp - 176], 0
	vmovups ymmword ptr [rbp - 128], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	mov qword ptr [rbp - 124], rax
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	cmp qword ptr [rip + rejoin_deadline_at_v1003], 0
	setne al
	cmp word ptr [rip + tunnel_server_port_v1003], 0
	setne r14b
	and r14b, al
	cmp dword ptr [rip + has_server_value_changed_v1003], 0
	setne al
	or al, r14b
	mov eax, 1
	jne .Lce88d
	lea rdi, [rip + aWanda227Mikrus]
	lea rsi, [rbp - 140]
	lea rdx, [rbp - 128]
	lea rcx, [rbp - 176]
	.byte 0x67,0xe8,0x43,0x53,0xfa,0xff
.Lce88d:
	test r14b, r14b
	je .Lce961
.Lce896:
	mov edi, 2
	mov esi, 2
	xor edx, edx
	call qword ptr [rip + socket_ptr]
	mov dword ptr [rip + online_server_socket_v1003], eax
	test eax, eax
	js .Lce9ee
	lea rcx, [rbp - 132]
	mov edi, eax
	mov esi, 65535
	mov edx, 4098
	mov r8d, 4
	mov dword ptr [rbp - 132], 262144
	call qword ptr [rip + setsockopt_ptr]
	mov edi, dword ptr [rip + online_server_socket_v1003]
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 64]
	mov edx, 16
	vmovaps xmmword ptr [rbp - 64], xmm0
	mov byte ptr [rbp - 63], 2
	call qword ptr [rip + bind_ptr]
	test eax, eax
	jne .Lce93c
	mov r14d, dword ptr [rip + online_server_socket_v1003]
	mov r15, qword ptr [rip + fcntl_ptr]
	mov esi, 3
	xor edx, edx
	xor eax, eax
	mov edi, r14d
	call r15
	or eax, 4
	mov edi, r14d
	mov esi, 4
	mov edx, eax
	xor eax, eax
	call r15
	test eax, eax
	je .Lce490
.Lce93c:
	call qword ptr [rip + __error_ptr]
	mov esi, dword ptr [rax]
	lea rdi, [rip + aVi2getherBindS]
	xor eax, eax
	call log_printf_7eef0
	call close_online_connection_c7dd0
	mov eax, 12
	jmp .Lcea91
.Lce961:
	mov rdi, qword ptr [rbp - 176]
	test eax, eax
	sete cl
	test rdi, rdi
	setne dl
	test cl, dl
	je .Lcea09
	mov rax, qword ptr [rdi + 32]
	vmovups xmm0, xmmword ptr [rax]
	vmovups xmmword ptr [rip + tunnel_server_address_v1003], xmm0
	.byte 0x67,0xe8,0x6f,0x56,0xfa,0xff
	mov eax, dword ptr [rip + connect_reply_server_value_v1003]
	lea rsi, [rip + a1571805931]
	lea rdx, [rbp - 132]
	mov edi, 2
	mov dword ptr [rip + connect_expected_server_value_v1003], eax
	call qword ptr [rip + __inet_pton_ptr]
	cmp eax, 1
	jne .Lce896
	mov eax, dword ptr [rbp - 132]
	cmp eax, dword ptr [rip + connect_reply_server_value_v1003]
	je .Lce896
	lea rdi, [rip + aVi2getherDnsGa]
	xor eax, eax
	call log_printf_7eef0
	jmp .Lce896
.Lce9e4:
	mov eax, 13
	jmp .Lcea91
.Lce9ee:
	call qword ptr [rip + __error_ptr]
	mov esi, dword ptr [rax]
	lea rdi, [rip + aVi2getherSocke]
	xor eax, eax
	call log_printf_7eef0
	jmp .Lcea8c
.Lcea09:
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rip + a1571805931]
	lea rdx, [rip + connect_reply_server_value_v1003]
	mov edi, 2
	mov r14d, eax
	vmovups xmmword ptr [rip + tunnel_server_address_v1003], xmm0
	mov byte ptr [rip + online_client_byte_4f8b341], 2
	mov word ptr [rip + tunnel_server_port_v1003], 4982
	call qword ptr [rip + __inet_pton_ptr]
	cmp eax, 1
	jne .Lcea8c
	cmp dword ptr [rip + has_server_value_changed_v1003], 0
	mov eax, dword ptr [rip + connect_reply_server_value_v1003]
	mov dword ptr [rip + connect_expected_server_value_v1003], eax
	jne .Lce896
	mov eax, dword ptr [rip + online_client_int_51ded30]
	lea ecx, [rax + 1]
	mov dword ptr [rip + online_client_int_51ded30], ecx
	test eax, eax
	jne .Lce896
	mov esi, r14d
	lea rdi, [rip + aVi2getherDnsFa]
	xor eax, eax
	call log_printf_7eef0
	jmp .Lce896
.Lcea8c:
	mov eax, 12
.Lcea91:
	add rsp, 152
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size open_online_connection_ce470, . - open_online_connection_ce470
.endif

// Reads where the menu's realtime shared box is and sets up its rings.
.ifndef FROM_C_locate_realtime_box_cedc0
	.section .text.locate_realtime_box_cedc0,"ax",@progbits
	.globl locate_realtime_box_cedc0
	.type locate_realtime_box_cedc0,@function
locate_realtime_box_cedc0:
	push rbp
	mov rbp, rsp
	sub rsp, 672
	mov qword ptr [rbp - 8], 0
	test rdi, rdi
	je .Lcedfc
	add rdi, 480
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lcee12
	lea rsi, [rbp - 8]
	mov edx, 8
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	je .Lcee2f
.Lcedfc:
	xor eax, eax
	cmp qword ptr [rip + realtime_box_range_v1003], 0
	setne al
.Lcee09:
	add rsp, 672
	pop rbp
	ret
.Lcee12:
	mov eax, dword ptr [rip + game_process_pid_v1003]
	mov rsi, rdi
	lea rdx, [rbp - 8]
	mov ecx, 8
	mov edi, eax
	call read_game_memory_81670
	test eax, eax
	jne .Lcedfc
.Lcee2f:
	mov rcx, qword ptr [rbp - 8]
	mov rsi, qword ptr [rip + realtime_box_range_v1003]
	mov eax, 1
	test rcx, rcx
	setne dl
	cmp rcx, rsi
	sete dil
	test dl, dil
	jne .Lcee09
	test rsi, rsi
	je .Lcee68
	lea rdi, [rip + aRvBox0xLxGone]
	xor eax, eax
	call log_printf_7eef0
	mov rcx, qword ptr [rbp - 8]
.Lcee68:
	lea rax, [rcx - 65536]
	mov qword ptr [rip + realtime_box_range_v1003], 0
	shr rax, 16
	cmp rax, 2147483647
	setae dl
	test cl, 7
	setne sil
	xor eax, eax
	or sil, dl
	jne .Lcee09
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lceeba
	mov rdi, rcx
	lea rsi, [rbp - 672]
	mov edx, 256
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .Lceed4
.Lceeba:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, rcx
	lea rdx, [rbp - 672]
	mov ecx, 256
	call read_game_memory_81670
.Lceed4:
	test eax, eax
	mov eax, 0
	jne .Lcee09
	cmp dword ptr [rbp - 672], 826431058
	jne .Lcee09
	cmp word ptr [rbp - 668], 4
	jne .Lcee09
	cmp dword ptr [rbp - 664], 418752
	jne .Lcee09
	mov eax, 83712
	add rax, qword ptr [rbp - 8]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lcef39
	lea rsi, [rbp - 160]
	mov rdi, rax
	mov edx, 128
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .Lcef53
.Lcef39:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 160]
	mov rsi, rax
	mov ecx, 128
	call read_game_memory_81670
.Lcef53:
	test eax, eax
	mov eax, 0
	jne .Lcee09
	mov edi, 132992
	add rdi, qword ptr [rbp - 8]
	lea rsi, [rbp - 416]
	mov edx, 128
	call read_menu_memory_908c0
	test eax, eax
	jne .Lcefed
	mov edi, 42496
	add rdi, qword ptr [rbp - 8]
	lea rsi, [rbp - 288]
	mov edx, 128
	call read_menu_memory_908c0
	test eax, eax
	jne .Lcefed
	mov edi, 256
	add rdi, qword ptr [rbp - 8]
	lea rsi, [rbp - 32]
	mov edx, 4
	call read_menu_memory_908c0
	test eax, eax
	jne .Lcefed
	mov edi, 768
	add rdi, qword ptr [rbp - 8]
	lea rsi, [rbp - 28]
	mov edx, 4
	call read_menu_memory_908c0
	test eax, eax
	jne .Lcefed
	mov edi, 4096
	add rdi, qword ptr [rbp - 8]
	lea rsi, [rbp - 24]
	mov edx, 4
	call read_menu_memory_908c0
	test eax, eax
	je .Lceff4
.Lcefed:
	xor eax, eax
	jmp .Lcee09
.Lceff4:
	mov edi, 9728
	add rdi, qword ptr [rbp - 8]
	lea rsi, [rbp - 20]
	mov edx, 4
	call read_menu_memory_908c0
	test eax, eax
	mov eax, 0
	jne .Lcee09
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rip + realtime_box_sequence_v1003], 0
	vmovups ymmword ptr [rip + realtime_box_range_v1003], ymm0
	vmovups ymmword ptr [rip + realtime_box_header_v1003], ymm0
	mov eax, dword ptr [rbp - 96]
	mov dword ptr [rip + online_client_data_4497ea0], eax
	mov eax, dword ptr [rbp - 160]
	cmp eax, 49151
	ja .Lcf059
	test dword ptr [rbp - 160], 7
	je .Lcf073
.Lcf059:
	mov eax, dword ptr [rbp - 96]
	xor ecx, ecx
	cmp eax, 49151
	ja .Lcf079
	test dword ptr [rbp - 96], 7
	jne .Lcf079
	mov ecx, dword ptr [rbp - 96]
	jmp .Lcf079
.Lcf073:
	mov ecx, dword ptr [rbp - 160]
.Lcf079:
	mov dword ptr [rip + online_client_data_4497e98], ecx
	mov eax, 4294967295
	cmp ecx, dword ptr [rbp - 160]
	cmovne ecx, eax
	mov dword ptr [rip + online_client_data_4497e9c], ecx
	xor ecx, ecx
	mov edx, dword ptr [rbp - 352]
	cmp edx, 32767
	ja .Lcf0b5
	test dword ptr [rbp - 352], 7
	jne .Lcf0b5
	mov ecx, dword ptr [rbp - 352]
.Lcf0b5:
	mov dword ptr [rip + online_client_data_4497ea8], ecx
	mov dword ptr [rip + online_client_data_4497eac], ecx
	cmp ecx, dword ptr [rbp - 352]
	cmove eax, ecx
	mov dword ptr [rip + realtime_box_header_v1003], eax
	mov eax, dword ptr [rbp - 288]
	mov dword ptr [rip + online_client_data_4497eb4], eax
	mov eax, dword ptr [rbp - 288]
	sub eax, dword ptr [rbp - 224]
	cmp eax, 513
	jb .Lcf0f7
	mov eax, dword ptr [rbp - 288]
	jmp .Lcf0fd
.Lcf0f7:
	mov eax, dword ptr [rbp - 224]
.Lcf0fd:
	vmovaps xmm0, xmmword ptr [rbp - 32]
	mov rsi, qword ptr [rbp - 8]
	mov dword ptr [rip + online_client_data_4497eb8], eax
	lea rdi, [rip + aRvBoxAt0xLx]
	xor eax, eax
	vmovups xmmword ptr [rip + online_client_data_4497ebc], xmm0
	mov qword ptr [rip + realtime_box_range_v1003], rsi
	vzeroupper
	call log_printf_7eef0
	mov eax, 1
	jmp .Lcee09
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
	.size locate_realtime_box_cedc0, . - locate_realtime_box_cedc0
.endif

// Writes changed realtime room settings into the menu's box.
.ifndef FROM_C_publish_realtime_room_info_cf140
	.section .text.publish_realtime_room_info_cf140,"ax",@progbits
	.globl publish_realtime_room_info_cf140
	.type publish_realtime_room_info_cf140,@function
publish_realtime_room_info_cf140:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 256
	movzx eax, byte ptr [rip + data_4ef6254]
	vxorps xmm0, xmm0, xmm0
	mov rbx, rdi
	lea rdi, [rbp - 264]
	vmovups ymmword ptr [rbp - 272], ymm0
	vmovups ymmword ptr [rbp - 48], ymm0
	vmovups ymmword ptr [rbp - 80], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 176], ymm0
	vmovups ymmword ptr [rbp - 208], ymm0
	vmovups ymmword ptr [rbp - 240], ymm0
	mov byte ptr [rbp - 264], al
	movzx eax, byte ptr [rip + data_4ef6259]
	mov byte ptr [rbp - 263], al
	movzx eax, byte ptr [rip + realtime_session_state_v1003]
	mov byte ptr [rbp - 262], al
	movzx eax, byte ptr [rip + online_client_data_4ef625b]
	mov byte ptr [rbp - 261], al
	mov eax, dword ptr [rip + realtime_player_count_v1003]
	test eax, eax
	je .Lcf1d7
	mov eax, dword ptr [rip + realtime_local_slot_v1003]
.Lcf1d7:
	cmp dword ptr [rip + has_realtime_warning_v1003], 0
	movzx esi, byte ptr [rip + realtime_room_flags_v1003]
	movzx edx, byte ptr [rip + online_client_byte_4ef6261]
	mov byte ptr [rbp - 260], al
	movzx r8d, word ptr [rip + realtime_session_seconds_v1003]
	movzx r9d, byte ptr [rip + online_client_data_4ef625c]
	mov rax, qword ptr [rip + online_client_long_4f8b318]
	.byte 0xc4,0xe3,0x79,0x04,0x05,0x75,0xbb,0xea,0x04,0xe8
	.byte 0xc4,0xe3,0x79,0x04,0x15,0x33,0xbb,0xea,0x04,0xe8
	.byte 0xc4,0xe3,0x79,0x04,0x0d,0x21,0x97,0xeb,0x04,0xe8
	mov r14d, dword ptr [rip + online_client_int_4f88fe4]
	mov byte ptr [rbp - 259], sil
	movzx esi, byte ptr [rip + is_realtime_room_owner_v1003]
	setne byte ptr [rbp - 258]
	mov byte ptr [rbp - 254], dl
	movzx edx, byte ptr [rip + is_realtime_room_locked_v1003]
	xor ecx, ecx
	cmp dword ptr [rip + is_realtime_room_active_v1003], 0
	mov byte ptr [rbp - 253], sil
	mov esi, dword ptr [rip + realtime_notification_count_v1003]
	mov byte ptr [rbp - 184], dl
	mov rdx, qword ptr [rip + online_client_long_4f7a378]
	mov byte ptr [rbp - 257], r9b
	mov word ptr [rbp - 256], r8w
	mov dword ptr [rbp - 252], esi
	lea rsi, [rip + online_client_byte_4f88fe8]
	cmove rdx, rcx
	cmovne rcx, qword ptr [rip + realtime_traffic_totals_v1003]
	mov qword ptr [rbp - 248], rdx
	mov edx, 248
	mov qword ptr [rbp - 240], rcx
	mov qword ptr [rbp - 232], rax
	mov eax, dword ptr [rip + int_4ef6c44]
	mov dword ptr [rbp - 188], eax
	mov eax, dword ptr [rip + online_client_data_4497ecc]
	mov dword ptr [rbp - 224], eax
	mov eax, dword ptr [rip + realtime_box_sequence_v1003]
	vmovlps qword ptr [rbp - 220], xmm0
	mov dword ptr [rbp - 212], eax
	mov eax, dword ptr [rip + realtime_stats_v1003]
	vmovlps qword ptr [rbp - 208], xmm2
	mov dword ptr [rbp - 200], eax
	vmovlps qword ptr [rbp - 196], xmm1
	vzeroupper
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .Lcf320
	mov rax, rbx
	sub rax, qword ptr [rip + room_info_published_at_v1003]
	cmp rax, 1000000
	jb .Lcf3c9
.Lcf320:
	inc r14d
	lea rsi, [rip + online_client_data_4497ebc]
	lea rdx, [rbp - 272]
	mov edi, 256
	mov ecx, 256
	mov dword ptr [rbp - 268], r14d
	call write_menu_versioned_block_d0110
	test eax, eax
	jne .Lcf3c9
	vmovups ymm0, ymmword ptr [rbp - 48]
	vmovups ymmword ptr [rip + online_client_block_4f890c0], ymm0
	vmovups ymm0, ymmword ptr [rbp - 80]
	vmovups ymmword ptr [rip + online_client_block_4f890a0], ymm0
	vmovups ymm0, ymmword ptr [rbp - 112]
	vmovups ymmword ptr [rip + online_client_block_4f89080], ymm0
	vmovups ymm0, ymmword ptr [rbp - 144]
	vmovups ymmword ptr [rip + online_client_block_4f89060], ymm0
	vmovups ymm0, ymmword ptr [rbp - 272]
	vmovups ymm1, ymmword ptr [rbp - 240]
	vmovups ymm2, ymmword ptr [rbp - 208]
	vmovups ymm3, ymmword ptr [rbp - 176]
	vmovups ymmword ptr [rip + online_client_block_4f89040], ymm3
	vmovups ymmword ptr [rip + online_client_block_4f89020], ymm2
	vmovups ymmword ptr [rip + online_client_block_4f89000], ymm1
	vmovups ymmword ptr [rip + published_room_info_v1003], ymm0
	mov qword ptr [rip + room_info_published_at_v1003], rbx
.Lcf3c9:
	add rsp, 256
	pop rbx
	pop r14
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
	.size publish_realtime_room_info_cf140, . - publish_realtime_room_info_cf140
.endif

// Writes the changed list of nearby players into the menu's box.
.ifndef FROM_C_publish_realtime_players_cf3e0
	.section .text.publish_realtime_players_cf3e0,"ax",@progbits
	.globl publish_realtime_players_cf3e0
	.type publish_realtime_players_cf3e0,@function
publish_realtime_players_cf3e0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 3112
	lea rdi, [rbp - 3144]
	mov edx, 3088
	xor esi, esi
	xor ebx, ebx
	call qword ptr [rip + memset_ptr]
	lea rsi, [rip + clock_sample_table_v1003]
	xor r12d, r12d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lcf420:
	mov eax, dword ptr [rbx + rsi + 371976]
	lea ecx, [r12 - 1]
	movzx r12d, r12b
	lea edx, [rax - 1]
	cmp dl, cl
	cmovb r12d, eax
	add rbx, 40
	cmp rbx, 2560
	jne .Lcf420
	xor r13d, r13d
	lea r14, [rip + online_state_lock_v1003]
	mov qword ptr [rbp - 48], 0
	jmp .Lcf49b
.Lcf45a:
	movzx ecx, word ptr [rsi + rdi + 2]
.Lcf45f:
	vmovups xmm0, xmmword ptr [r8 + 16]
	mov rax, qword ptr [rbp - 48]
	mov word ptr [r9 + 16], cx
	mov rcx, qword ptr [r8 + 32]
	lea rsi, [rip + clock_sample_table_v1003]
	inc al
	mov qword ptr [r9 + 36], rcx
	mov qword ptr [rbp - 48], rax
	vmovups xmmword ptr [r9 + 20], xmm0
	mov byte ptr [r9 + 43], 0
.Lcf48e:
	inc r13
	cmp r13, 64
	je .Lcf5f8
.Lcf49b:
	lea rax, [r13 + 4*r13]
	movzx r15d, byte ptr [rsi + 8*rax + 371976]
	test r15w, r15w
	je .Lcf48e
	lea rax, [rsi + 8*rax + 371976]
	mov rdi, r14
	mov qword ptr [rbp - 56], rax
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov ebx, 16777215
	mov eax, 104
	jmp .Lcf4de
.Lcf4d0:
	add rax, 16448
	cmp rax, 526440
	je .Lcf4f0
.Lcf4de:
	cmp word ptr [rax + r14 - 8], r15w
	jne .Lcf4d0
	mov ebx, dword ptr [rax + r14]
	jmp .Lcf4d0
	.byte 0x0f,0x1f,0x40,0x00
.Lcf4f0:
	movzx eax, byte ptr [rbp - 48]
	mov rdi, r14
	lea r15, [rax + 2*rax]
	shl r15d, 4
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov r8, qword ptr [rbp - 56]
	lea rdi, [rbp - 3128]
	movzx eax, byte ptr [r8]
	cmp al, byte ptr [rip + realtime_session_state_v1003]
	mov byte ptr [rdi + r15], al
	sete cl
	add cl, cl
	cmp al, r12b
	sete dl
	shl dl, 2
	or dl, cl
	cmp al, byte ptr [rip + realtime_local_slot_v1003]
	mov ecx, dword ptr [rip + realtime_player_count_v1003]
	sete sil
	shl sil, 3
	test ecx, ecx
	movzx esi, sil
	cmove esi, ecx
	or sil, dl
	mov rdx, r15
	or sil, 1
	cmp byte ptr [r8 + 3], 0
	mov byte ptr [rdi + r15 + 1], sil
	je .Lcf570
	movzx ecx, byte ptr [r8 + 1]
	jmp .Lcf572
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lcf570:
	xor ecx, ecx
.Lcf572:
	add rdx, rdi
	vmovsd xmm0, qword ptr [r8 + 8]
	mov byte ptr [rdx + 2], cl
	movzx ecx, byte ptr [r8 + 2]
	mov r9, rdx
	mov byte ptr [rdx + 3], cl
	movzx ecx, byte ptr [r8 + 4]
	vshufps xmm0, xmm0, xmm0, 225
	mov byte ptr [rdx + 4], cl
	mov ecx, ebx
	vmovlps qword ptr [rdx + 8], xmm0
	shr ecx, 16
	test al, al
	mov byte ptr [rdx + 5], cl
	mov byte ptr [rdx + 6], bh
	mov byte ptr [rdx + 7], bl
	mov edx, dword ptr [rip + session_member_count_v1003]
	setne cl
	test edx, edx
	setg sil
	and sil, cl
	mov cx, 65535
	cmp sil, 1
	jne .Lcf45f
	mov edx, edx
	xor esi, esi
	lea rdi, [rip + session_member_slots_v1003]
	shl rdx, 5
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lcf5e0:
	cmp word ptr [rsi + rdi], ax
	je .Lcf45a
	add rsi, 32
	cmp rdx, rsi
	jne .Lcf5e0
	jmp .Lcf45f
.Lcf5f8:
	mov rax, qword ptr [rbp - 48]
	mov ebx, dword ptr [rip + online_client_int_4f890f0]
	lea rsi, [rip + online_client_data_4f890ec]
	mov edx, 3084
	lea rdi, [rbp - 3140]
	mov byte ptr [rbp - 3140], al
	mov dword ptr [rbp - 3136], ebx
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .Lcf66d
	inc ebx
	lea rsi, [rip + online_client_data_4497ec0]
	lea rdx, [rbp - 3144]
	mov edi, 768
	mov ecx, 3088
	mov dword ptr [rbp - 3136], ebx
	call write_menu_versioned_block_d0110
	test eax, eax
	jne .Lcf66d
	lea rdi, [rip + online_client_data_4f890e8]
	lea rsi, [rbp - 3144]
	mov edx, 3088
	call qword ptr [rip + memcpy_ptr]
.Lcf66d:
	add rsp, 3112
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size publish_realtime_players_cf3e0, . - publish_realtime_players_cf3e0
.endif

// Copies queued event records into the menu's ring in the game.
.ifndef FROM_C_flush_events_to_menu_cf680
	.section .text.flush_events_to_menu_cf680,"ax",@progbits
	.globl flush_events_to_menu_cf680
	.type flush_events_to_menu_cf680,@function
flush_events_to_menu_cf680:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 840
	mov r15d, dword ptr [rip + data_35f9398]
	cmp r15d, dword ptr [rip + realtime_event_ring_positions_v1003]
	mov rbx, qword ptr [rip + realtime_box_range_v1003]
	setne al
	test rbx, rbx
	setne cl
	and cl, al
	cmp cl, 1
	jne .Lcfb1d
	nop dword ptr [rax]
.Lcf6c0:
	mov r12d, dword ptr [rip + realtime_event_ring_head_v1003]
	mov qword ptr [rbp - 64], rbx
	mov r14, qword ptr [rip + realtime_event_ring_data_v1003]
	mov r13, qword ptr [rip + memcpy_ptr]
	lea rdi, [rip + outgoing_event_header_v1003]
	lea eax, [r12 - 1]
	mov ebx, r12d
	mov esi, eax
	mov dword ptr [rbp - 44], eax
	mov eax, 8
	and esi, r15d
	sub ebx, esi
	cmp ebx, 8
	cmovae ebx, eax
	add rsi, r14
	mov rdx, rbx
	call r13
	mov edx, 8
	lea rax, [rip + outgoing_event_header_v1003]
	mov rsi, r14
	lea rdi, [rax + rbx]
	sub edx, ebx
	call r13
	movzx eax, word ptr [rip + outgoing_event_header_v1003]
	add r15d, 8
	and r15d, dword ptr [rbp - 44]
	mov rcx, r13
	lea rdi, [rip + online_client_data_51ed258]
	movzx ebx, ax
	sub r12d, r15d
	mov word ptr [rbp - 46], ax
	lea r13d, [rbx - 8]
	cmp r12d, r13d
	cmovae r12d, r13d
	add r15, r14
	mov rsi, r15
	mov rdx, r12
	mov r15, rcx
	call rcx
	mov edx, r13d
	lea rax, [rip + outgoing_event_header_v1003]
	mov rsi, r14
	lea rdi, [r12 + rax + 8]
	sub edx, r12d
	call r15
	movzx eax, byte ptr [rip + outgoing_event_type_v1003]
	lea r15d, [rbx + 7]
	test al, al
	je .Lcfaad
	cmp r13d, 808
	ja .Lcfa90
	movzx esi, word ptr [rbp - 46]
	movzx ecx, byte ptr [rip + online_client_byte_51ed253]
	mov edx, dword ptr [rip + online_client_data_4497ea4]
	lea rdi, [rbp - 872]
	mov r12, rbx
	mov word ptr [rbp - 880], si
	mov byte ptr [rbp - 878], al
	mov byte ptr [rbp - 877], cl
	mov dword ptr [rbp - 876], edx
	mov edx, r13d
	lea rsi, [rip + online_client_data_51ed258]
	call qword ptr [rip + memcpy_ptr]
	lea rdi, [rbp - 880]
	mov esi, 1
	call is_menu_record_size_valid_d02e0
	test eax, eax
	je .Lcfa90
	mov r14d, dword ptr [rip + online_client_data_4497e98]
	mov eax, dword ptr [rip + online_client_data_4497ea0]
	mov r13d, r15d
	mov rsi, qword ptr [rbp - 64]
	and r13d, 2040
	cmp r14d, 49152
	setae cl
	cmp eax, 49152
	setae dl
	or dl, cl
	jne .Lcf82e
	mov ecx, eax
	or ecx, r14d
	test cl, 7
	je .Lcf8e4
.Lcf82e:
	add rsi, 83776
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lcf85e
	mov rdi, rsi
	lea rsi, [rip + online_client_data_4497ea0]
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .Lcfa90
	jmp .Lcf87d
.Lcf85e:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + online_client_data_4497ea0]
	mov ecx, 4
	call read_game_memory_81670
	test eax, eax
	jne .Lcfa90
.Lcf87d:
	mov r14d, dword ptr [rip + online_client_data_4497e98]
	cmp r14d, 49151
	ja .Lcfb10
	mov eax, dword ptr [rip + online_client_data_4497ea0]
	cmp eax, 49151
	ja .Lcfb10
	mov ecx, eax
	or ecx, r14d
	test cl, 7
	jne .Lcfb10
	sub eax, r14d
	lea ecx, [rax + 49152]
	cmova ecx, eax
	mov eax, 49152
	add ecx, -8
	sub eax, r14d
	cmp eax, r13d
	jae .Lcf976
	add eax, r13d
	cmp eax, ecx
	ja .Lcfb10
	mov rsi, qword ptr [rip + realtime_box_range_v1003]
	jmp .Lcf90f
.Lcf8e4:
	sub eax, r14d
	lea ecx, [rax + 49152]
	cmova ecx, eax
	mov eax, 49152
	add ecx, -8
	sub eax, r14d
	cmp eax, r13d
	jae .Lcf98c
	add eax, r13d
	cmp eax, ecx
	ja .Lcf82e
.Lcf90f:
	test r14d, r14d
	je .Lcf9f3
	mov eax, 4294950912
	sub eax, r14d
	mov r14d, r14d
	lea rbx, [rsi + r14 + 83840]
	mov esi, 8
	mov word ptr [rbp - 56], ax
	mov word ptr [rbp - 54], 0
	mov dword ptr [rbp - 52], 0
	mov rdi, rbx
	call is_realtime_box_write_allowed_a1450
	test eax, eax
	je .Lcf99b
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lcf9cd
	mov rdi, rbx
	lea rsi, [rbp - 56]
	mov edx, 8
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .Lcfa90
	jmp .Lcf9ec
.Lcf976:
	cmp r13d, ecx
	ja .Lcfb10
	mov rsi, qword ptr [rip + realtime_box_range_v1003]
	mov dword ptr [rbp - 44], r13d
	jmp .Lcf9fa
.Lcf98c:
	cmp r13d, ecx
	ja .Lcf82e
	mov dword ptr [rbp - 44], r13d
	jmp .Lcf9fa
.Lcf99b:
	mov eax, dword ptr [rip + data_4497ed4]
	lea ecx, [rax + 1]
	mov dword ptr [rip + data_4497ed4], ecx
	test eax, eax
	jne .Lcfa90
	add r14, 83840
	lea rdi, [rip + aRvWriteRefused]
	mov edx, 8
	mov rsi, r14
	jmp .Lcfa5d
.Lcf9cd:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, rbx
	lea rdx, [rbp - 56]
	mov ecx, 8
	call write_game_memory_83b50
	test eax, eax
	jne .Lcfa90
.Lcf9ec:
	mov rsi, qword ptr [rip + realtime_box_range_v1003]
.Lcf9f3:
	mov dword ptr [rbp - 44], r13d
	xor r14d, r14d
.Lcf9fa:
	mov r13d, r14d
	lea rbx, [rsi + r13 + 83840]
	mov rsi, r12
	mov rdi, rbx
	call is_realtime_box_write_allowed_a1450
	test eax, eax
	je .Lcfa36
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lcfa66
	mov rdi, rbx
	lea rsi, [rbp - 880]
	mov edx, r12d
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .Lcfa7e
.Lcfa36:
	mov eax, dword ptr [rip + data_4497ed4]
	lea ecx, [rax + 1]
	mov dword ptr [rip + data_4497ed4], ecx
	test eax, eax
	jne .Lcfa90
	add r13, 83840
	lea rdi, [rip + aRvWriteRefused]
	mov edx, r12d
	mov rsi, r13
.Lcfa5d:
	xor eax, eax
	call log_printf_7eef0
	jmp .Lcfa90
.Lcfa66:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, rbx
	lea rdx, [rbp - 880]
	mov ecx, r12d
	call write_game_memory_83b50
.Lcfa7e:
	mov ecx, dword ptr [rbp - 44]
	test eax, eax
	je .Lcfada
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lcfa90:
	movzx eax, byte ptr [rip + outgoing_event_type_v1003]
	test rax, rax
	je .Lcfaad
	lea rcx, [rip + realtime_event_ring_head_v1003]
	dec dword ptr [rcx + 4*rax + 16]
	inc dword ptr [rip + realtime_dropped_event_count_v1003]
.Lcfaad:
	and r15d, -8
	add r15d, dword ptr [rip + data_35f9398]
	mov rbx, qword ptr [rip + realtime_box_range_v1003]
	mov dword ptr [rip + data_35f9398], r15d
	cmp r15d, dword ptr [rip + realtime_event_ring_positions_v1003]
	je .Lcfb1d
	test rbx, rbx
	jne .Lcf6c0
	jmp .Lcfb1d
.Lcfada:
	add r14d, ecx
	lea rcx, [rip + realtime_event_ring_head_v1003]
	mov eax, r14d
	sub eax, 49152
	cmovb eax, r14d
	inc qword ptr [rip + menu_event_totals_v1003]
	mov dword ptr [rip + online_client_data_4497e98], eax
	movzx eax, byte ptr [rip + outgoing_event_type_v1003]
	inc dword ptr [rip + online_client_data_4497ea4]
	dec dword ptr [rcx + 4*rax + 16]
	jmp .Lcfaad
.Lcfb10:
	inc dword ptr [rip + online_client_data_4497ecc]
	mov rbx, qword ptr [rip + realtime_box_range_v1003]
.Lcfb1d:
	test rbx, rbx
	je .Lcfb30
	mov eax, dword ptr [rip + online_client_data_4497e98]
	cmp eax, dword ptr [rip + online_client_data_4497e9c]
	jne .Lcfb42
.Lcfb30:
	add rsp, 840
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lcfb42:
	add rbx, 83712
	mov esi, 4
	mov rdi, rbx
	call is_realtime_box_write_allowed_a1450
	test eax, eax
	je .Lcfb82
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lcfbaf
	lea rsi, [rip + online_client_data_4497e98]
	mov rdi, rbx
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .Lcfb30
	jmp .Lcfbd1
.Lcfb82:
	mov eax, dword ptr [rip + data_4497ed4]
	lea ecx, [rax + 1]
	mov dword ptr [rip + data_4497ed4], ecx
	test eax, eax
	jne .Lcfb30
	lea rdi, [rip + aRvWriteRefused]
	mov esi, 83712
	mov edx, 4
	xor eax, eax
	call log_printf_7eef0
	jmp .Lcfb30
.Lcfbaf:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + online_client_data_4497e98]
	mov rsi, rbx
	mov ecx, 4
	call write_game_memory_83b50
	test eax, eax
	jne .Lcfb30
.Lcfbd1:
	mov eax, dword ptr [rip + online_client_data_4497e98]
	mov dword ptr [rip + online_client_data_4497e9c], eax
	jmp .Lcfb30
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
	.size flush_events_to_menu_cf680, . - flush_events_to_menu_cf680
.endif

// Takes the menu's outgoing records and handles them by type.
.ifndef FROM_C_read_menu_event_ring_cfbf0
	.section .text.read_menu_event_ring_cfbf0,"ax",@progbits
	.globl read_menu_event_ring_cfbf0
	.type read_menu_event_ring_cfbf0,@function
read_menu_event_ring_cfbf0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 888
	mov eax, dword ptr [rip + online_client_data_35f94f0]
	mov r13d, dword ptr [rip + menu_event_read_position_v1003]
	mov dword ptr [rbp - 76], esi
	mov dword ptr [rbp - 48], edi
	mov qword ptr [rbp - 64], rax
	cmp eax, r13d
	jne .Lcfc27
	xor eax, eax
	jmp .Ld00ef
.Lcfc27:
	mov eax, dword ptr [rbp - 48]
	mov r15, qword ptr [rip + memcpy_ptr]
	mov qword ptr [rbp - 104], rax
	xor eax, eax
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lcfc40:
	mov rcx, qword ptr [rbp - 104]
	lea rdx, [rip + menu_event_ring_header_v1003]
	cmp dword ptr [rdx + 4*rcx + 16], 0
	je .Ld004e
	mov dword ptr [rbp - 80], r13d
	mov r13d, dword ptr [rip + menu_event_ring_header_v1003]
	mov r12, qword ptr [rbp - 64]
	mov dword ptr [rbp - 44], eax
	mov r14, r15
	mov r15, qword ptr [rip + menu_event_ring_data_v1003]
	lea rdi, [rip + incoming_event_header_v1003]
	lea eax, [r13 - 1]
	mov ebx, r13d
	mov ecx, eax
	mov dword ptr [rbp - 52], eax
	mov eax, 8
	and ecx, r12d
	sub ebx, ecx
	lea rsi, [r15 + rcx]
	mov qword ptr [rbp - 72], rcx
	cmp ebx, 8
	cmovae ebx, eax
	mov rdx, rbx
	call r14
	mov edx, 8
	lea rax, [rip + incoming_event_header_v1003]
	mov rsi, r15
	sub edx, ebx
	lea rdi, [rax + rbx]
	mov qword ptr [rbp - 96], rdx
	call r14
	lea esi, [r12 + 8]
	and esi, dword ptr [rbp - 52]
	movzx r14d, word ptr [rip + incoming_event_header_v1003]
	lea rdi, [rip + incoming_event_body_v1003]
	lea r12d, [r14 - 8]
	sub r13d, esi
	cmp r13d, r12d
	cmovae r13d, r12d
	add rsi, r15
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	lea rax, [rip + incoming_event_header_v1003]
	sub r12d, r13d
	mov rsi, r15
	lea rdi, [r13 + rax + 8]
	mov r13, r15
	mov r15, qword ptr [rip + memcpy_ptr]
	mov rdx, r12
	call r15
	mov eax, dword ptr [rbp - 48]
	cmp byte ptr [rip + online_client_byte_51ed952], al
	jne .Lcfd90
	lea r12, [rbp - 920]
	mov edx, 816
	xor esi, esi
	mov rdi, r12
	call qword ptr [rip + memset_ptr]
	movzx eax, byte ptr [rbp - 48]
	mov qword ptr [rbp - 88], r14
	add eax, -13
	cmp eax, 11
	ja .Lcfe86
	lea rcx, [rip + jpt_CFD56]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	movzx eax, word ptr [rip + incoming_event_body_v1003]
	movzx edx, byte ptr [rip + online_client_data_51ed95a]
	mov byte ptr [rbp - 920], 13
	lea rdi, [rbp - 908]
	mov word ptr [rbp - 912], ax
	mov byte ptr [rbp - 910], dl
	shl edx, 3
	jmp .Lcff46
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lcfd90:
	mov eax, dword ptr [rbp - 44]
	mov r13d, dword ptr [rbp - 80]
	jmp .Ld0021
	mov eax, dword ptr [rip + incoming_event_body_v1003]
	mov esi, dword ptr [rip + online_client_int_51ed964]
	mov rdx, qword ptr [rip + online_client_data_51ed95c]
	lea rcx, [rbp - 904]
	mov byte ptr [rbp - 920], 20
	mov dword ptr [rbp - 908], eax
	mov dword ptr [rcx + 8], esi
	mov qword ptr [rcx], rdx
	movzx ecx, byte ptr [rip + online_client_byte_51ed968]
	mov byte ptr [rbp - 892], cl
	jmp .Lcff50
	movzx eax, word ptr [rip + incoming_event_body_v1003]
	movzx ecx, byte ptr [rip + online_client_data_51ed95a]
	mov byte ptr [rbp - 920], 14
	mov word ptr [rbp - 912], ax
	mov byte ptr [rbp - 910], cl
	jmp .Lcff50
	cmp byte ptr [rip + online_client_data_4ef625d], 0
	je .Lcfe86
	movzx eax, word ptr [rip + online_client_int_51ed964]
	mov rdx, qword ptr [rip + incoming_event_body_v1003]
	mov ecx, dword ptr [rip + online_client_int_51ed960]
	mov byte ptr [rbp - 920], 22
	mov word ptr [rbp - 911], ax
	mov qword ptr [rbp - 908], rdx
	mov dword ptr [rbp - 900], ecx
	jmp .Lcff50
	cmp byte ptr [rip + is_realtime_room_owner_v1003], 0
	je .Lcfe86
	movzx eax, word ptr [rip + incoming_event_body_v1003]
	mov byte ptr [rbp - 920], 24
	mov ecx, 480
	lea rdi, [rbp - 906]
	mov word ptr [rbp - 911], ax
	movzx eax, word ptr [rip + online_client_data_51ed95a]
	cmp ax, 480
	cmovae eax, ecx
	mov word ptr [rbp - 908], ax
	movzx edx, ax
	jmp .Lcff46
.Lcfe86:
	mov r14, r15
	mov rdi, r12
	mov r15, qword ptr [rbp - 72]
	mov r12, qword ptr [rbp - 96]
	jmp .Lcff92
	movzx eax, word ptr [rip + incoming_event_body_v1003]
	movzx ecx, word ptr [rip + online_client_data_51ed95e]
	mov edx, dword ptr [rip + online_client_data_51ed95a]
	mov byte ptr [rbp - 920], 16
	mov word ptr [rbp - 910], ax
	mov dword ptr [rbp - 908], edx
	mov word ptr [rbp - 904], cx
	jmp .Lcff50
	movzx eax, word ptr [rip + incoming_event_body_v1003]
	movzx ecx, word ptr [rip + online_client_data_51ed95a]
	mov edx, dword ptr [rip + online_client_data_51ed95c]
	mov byte ptr [rbp - 920], 17
	mov word ptr [rbp - 912], ax
	mov dword ptr [rbp - 908], edx
	mov word ptr [rbp - 904], cx
	movzx ecx, byte ptr [rip + online_client_int_51ed960]
	mov byte ptr [rbp - 902], cl
	jmp .Lcff50
	movzx eax, word ptr [rip + incoming_event_body_v1003]
	mov byte ptr [rbp - 920], 19
	mov ecx, 200
	lea rdi, [rbp - 904]
	mov word ptr [rbp - 910], ax
	movzx eax, word ptr [rip + online_client_data_51ed95a]
	cmp ax, 201
	cmovae eax, ecx
	movzx edx, al
	mov byte ptr [rbp - 908], al
	shl edx, 2
.Lcff46:
	lea rsi, [rip + online_client_data_51ed95c]
	call r15
.Lcff50:
	mov rdi, r12
	call queue_reliable_event_d2b20
	test eax, eax
	jne .Ld0044
	mov ebx, dword ptr [rip + menu_event_ring_header_v1003]
	mov r14, r15
	mov r13, qword ptr [rip + menu_event_ring_data_v1003]
	mov eax, 8
	mov rdi, r12
	mov r12d, 8
	lea r15d, [rbx - 1]
	and r15d, dword ptr [rbp - 64]
	sub ebx, r15d
	cmp ebx, 8
	cmovae ebx, eax
	sub r12d, ebx
.Lcff92:
	add r15, r13
	mov rdx, rbx
	mov rsi, r15
	mov r15, r13
	mov qword ptr [rbp - 72], rsi
	call r14
	lea r13, [rbp + rbx - 920]
	mov rsi, r15
	mov rdx, r12
	mov rdi, r13
	call r14
	movzx eax, byte ptr [rbp - 918]
	test al, al
	je .Ld0007
	cmp al, 80
	movzx eax, al
	mov ecx, 0
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rbp - 920]
	mov rdx, rbx
	mov byte ptr [rbp - 918], 0
	cmovae eax, ecx
	lea rcx, [rip + menu_event_ring_header_v1003]
	movzx eax, al
	dec dword ptr [rcx + 4*rax + 16]
	call r14
	mov rdi, qword ptr [rip + menu_event_ring_data_v1003]
	mov rsi, r13
	mov rdx, r12
	call r14
.Ld0007:
	mov eax, dword ptr [rbp - 44]
	mov r15, r14
	inc qword ptr [rip + online_client_data_4f7ad90]
	mov r13d, dword ptr [rip + menu_event_read_position_v1003]
	mov r14, qword ptr [rbp - 88]
	inc eax
.Ld0021:
	mov rcx, qword ptr [rbp - 64]
	add r14d, 7
	and r14d, -8
	add ecx, r14d
	mov qword ptr [rbp - 64], rcx
	cmp ecx, r13d
	je .Ld004e
	cmp eax, dword ptr [rbp - 76]
	jl .Lcfc40
	jmp .Ld004e
.Ld0044:
	mov r13d, dword ptr [rip + menu_event_read_position_v1003]
	mov eax, dword ptr [rbp - 44]
.Ld004e:
	mov r12d, dword ptr [rip + online_client_data_35f94f0]
	cmp r12d, r13d
	je .Ld00ef
	mov dword ptr [rbp - 44], eax
	mov eax, dword ptr [rip + menu_event_ring_header_v1003]
	mov rbx, qword ptr [rip + menu_event_ring_data_v1003]
	mov qword ptr [rbp - 64], rax
	dec eax
	mov dword ptr [rbp - 52], eax
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld0080:
	mov esi, r12d
	and esi, dword ptr [rbp - 52]
	mov r15, qword ptr [rbp - 64]
	mov r14, qword ptr [rip + memcpy_ptr]
	mov eax, 8
	lea rdi, [rbp - 920]
	sub r15d, esi
	cmp r15d, 8
	cmovae r15d, eax
	add rsi, rbx
	mov rdx, r15
	call r14
	mov edx, 8
	lea rdi, [rbp + r15 - 920]
	mov rsi, rbx
	sub edx, r15d
	call r14
	cmp byte ptr [rbp - 918], 0
	jne .Ld00ec
	movzx eax, word ptr [rbp - 920]
	add eax, 7
	and eax, -8
	add r12d, eax
	mov dword ptr [rip + online_client_data_35f94f0], r12d
	cmp r12d, r13d
	jne .Ld0080
.Ld00ec:
	mov eax, dword ptr [rbp - 44]
.Ld00ef:
	add rsp, 888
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
	.size read_menu_event_ring_cfbf0, . - read_menu_event_ring_cfbf0
.endif

// Writes a block with an odd and even version number around it.
.ifndef FROM_C_write_menu_versioned_block_d0110
	.section .text.write_menu_versioned_block_d0110,"ax",@progbits
	.globl write_menu_versioned_block_d0110
	.type write_menu_versioned_block_d0110,@function
write_menu_versioned_block_d0110:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, dword ptr [rsi]
	mov r12, qword ptr [rip + realtime_box_range_v1003]
	mov r13d, 4294967295
	or eax, 1
	mov dword ptr [rbp - 48], eax
	inc eax
	mov dword ptr [rbp - 44], eax
	test r12, r12
	je .Ld02a3
	add r12, rdi
	mov r14, rdi
	mov qword ptr [rbp - 56], rsi
	mov esi, 4
	mov r15d, ecx
	mov rbx, rdx
	mov rdi, r12
	call is_realtime_box_write_allowed_a1450
	test eax, eax
	je .Ld027a
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Ld0192
	lea rsi, [rbp - 48]
	mov rdi, r12
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .Ld02a3
	jmp .Ld01b1
.Ld0192:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 48]
	mov rsi, r12
	mov ecx, 4
	call write_game_memory_83b50
	test eax, eax
	jne .Ld02a3
.Ld01b1:
	mov r13, qword ptr [rip + realtime_box_range_v1003]
	lea r12, [r14 + 4]
	add r15d, -4
	mov rsi, r15
	add r13, r12
	mov rdi, r13
	call is_realtime_box_write_allowed_a1450
	test eax, eax
	je .Ld01f4
	add rbx, 4
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Ld0220
	mov rdi, r13
	mov rsi, rbx
	mov edx, r15d
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .Ld0234
.Ld01f4:
	mov eax, dword ptr [rip + data_4497ed4]
	mov r13d, 4294967295
	lea ecx, [rax + 1]
	mov dword ptr [rip + data_4497ed4], ecx
	test eax, eax
	jne .Ld02a3
	lea rdi, [rip + aRvWriteRefused]
	mov rsi, r12
	mov edx, r15d
	jmp .Ld029c
.Ld0220:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r13
	mov rdx, rbx
	mov ecx, r15d
	call write_game_memory_83b50
.Ld0234:
	mov r13d, 4294967295
	test eax, eax
	jne .Ld02a3
	mov r15, qword ptr [rip + realtime_box_range_v1003]
	mov esi, 4
	add r15, r14
	mov rdi, r15
	call is_realtime_box_write_allowed_a1450
	test eax, eax
	je .Ld027a
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Ld02b5
	lea rsi, [rbp - 44]
	mov rdi, r15
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .Ld02cc
.Ld027a:
	mov eax, dword ptr [rip + data_4497ed4]
	lea ecx, [rax + 1]
	mov dword ptr [rip + data_4497ed4], ecx
	test eax, eax
	jne .Ld02a3
	lea rdi, [rip + aRvWriteRefused]
	mov rsi, r14
	mov edx, 4
.Ld029c:
	xor eax, eax
	call log_printf_7eef0
.Ld02a3:
	mov eax, r13d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ld02b5:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 44]
	mov rsi, r15
	mov ecx, 4
	call write_game_memory_83b50
.Ld02cc:
	test eax, eax
	mov rax, qword ptr [rbp - 56]
	jne .Ld02a3
	mov ecx, dword ptr [rbp - 44]
	xor r13d, r13d
	mov dword ptr [rax], ecx
	jmp .Ld02a3
	int3
	int3
	.size write_menu_versioned_block_d0110, . - write_menu_versioned_block_d0110
.endif

// Stores an event in the queue of events that must arrive.
.ifndef FROM_C_queue_reliable_event_d2b20
	.section .text.queue_reliable_event_d2b20,"ax",@progbits
	.globl queue_reliable_event_d2b20
	.type queue_reliable_event_d2b20,@function
queue_reliable_event_d2b20:
	movzx eax, word ptr [rip + reliable_queue_free_count_v1003]
	test ax, ax
	je .Ld2c20
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	dec eax
	lea r14, [rip + clock_sample_table_v1003]
	mov rbx, rdi
	mov edx, 816
	mov word ptr [rip + reliable_queue_free_count_v1003], ax
	movzx eax, ax
	mov rsi, rbx
	movzx r15d, word ptr [r14 + 2*rax + 8564]
	imul rax, r15, 816
	lea rdi, [rax + r14 + 9688]
	call qword ptr [rip + memcpy_ptr]
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 64]
	mov rsi, rbx
	mov qword ptr [rbp - 48], 0
	vmovaps xmmword ptr [rbp - 64], xmm0
	call encode_realtime_event_cacd0
	mov eax, dword ptr [rbp - 48]
	add eax, 4
	mov word ptr [r14 + 2*r15 + 9124], ax
	movzx r12d, word ptr [rip + reliable_next_sequence_v1003]
	movzx ecx, byte ptr [rbx]
	mov eax, r12d
	cmp ecx, 24
	ja .Ld2c34
	mov eax, 3409096
	bt eax, ecx
	jae .Ld2c7f
.Ld2bc8:
	test r12d, r12d
	je .Ld2c32
	mov ecx, r12d
	xor eax, eax
	mov edx, 3409096
	jmp .Ld2be8
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Ld2be0:
	inc rax
	cmp rcx, rax
	je .Ld2c2d
.Ld2be8:
	movzx esi, word ptr [r14 + 2*rax + 8004]
	imul rsi, rsi, 816
	movzx edi, byte ptr [rsi + r14 + 9688]
	cmp edi, 24
	ja .Ld2c34
	bt edx, edi
	jb .Ld2be0
	cmp edi, 24
	jne .Ld2c34
	lea rsi, [rsi + r14 + 9688]
	cmp byte ptr [rsi + 9], 0
	js .Ld2be0
	jmp .Ld2c34
.Ld2c20:
	inc qword ptr [rip + online_client_long_4f4a0e8]
	mov eax, 4294967295
	ret
.Ld2c2d:
	mov eax, r12d
	jmp .Ld2c34
.Ld2c32:
	xor eax, eax
.Ld2c34:
	mov ebx, eax
	cdqe
	mov rdx, r12
	sub rdx, rax
	lea rsi, [r14 + 2*rbx + 8004]
	lea rdi, [r14 + 2*rbx + 8006]
	add rdx, rdx
	call qword ptr [rip + memmove_ptr]
	inc r12d
	mov word ptr [r14 + 2*rbx + 8004], r15w
	mov word ptr [rip + reliable_next_sequence_v1003], r12w
	call check_reliable_queue_room_cd5b0
	xor eax, eax
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Ld2c7f:
	mov eax, r12d
	cmp ecx, 24
	jne .Ld2c34
	cmp byte ptr [rbx + 9], 0
	mov eax, r12d
	jns .Ld2c34
	jmp .Ld2bc8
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
	.size queue_reliable_event_d2b20, . - queue_reliable_event_d2b20
.endif

// Reads a block from the menu's box only if it changed and is complete.
.ifndef FROM_C_read_menu_versioned_block_d2ca0
	.section .text.read_menu_versioned_block_d2ca0,"ax",@progbits
	.globl read_menu_versioned_block_d2ca0
	.type read_menu_versioned_block_d2ca0,@function
read_menu_versioned_block_d2ca0:
	mov rax, qword ptr [rip + realtime_box_range_v1003]
	test rax, rax
	je .Ld2ce4
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	add rax, rdi
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov r15d, edx
	mov rbx, rsi
	mov r14, rdi
	je .Ld2cea
	lea rsi, [rbp - 28]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .Ld2d3e
	jmp .Ld2d05
.Ld2ce4:
	mov eax, 4294967295
	ret
.Ld2cea:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 28]
	mov rsi, rax
	mov ecx, 4
	call read_game_memory_81670
	test eax, eax
	jne .Ld2d3e
.Ld2d05:
	xor eax, eax
	test byte ptr [rbp - 28], 1
	jne .Ld2d43
	mov rax, qword ptr [rip + realtime_box_range_v1003]
	add r15d, -4
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rdx, [rbx + 4]
	lea rsi, [r14 + rax + 4]
	je .Ld2d4e
	mov rdi, rsi
	mov rsi, rdx
	mov edx, r15d
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	je .Ld2d60
.Ld2d3e:
	mov eax, 4294967295
.Ld2d43:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Ld2d4e:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov ecx, r15d
	call read_game_memory_81670
	test eax, eax
	jne .Ld2d3e
.Ld2d60:
	add r14, qword ptr [rip + realtime_box_range_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Ld2d85
	lea rsi, [rbp - 32]
	mov rdi, r14
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .Ld2d9c
.Ld2d85:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 32]
	mov rsi, r14
	mov ecx, 4
	call read_game_memory_81670
.Ld2d9c:
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .Ld2d43
	mov ecx, dword ptr [rbp - 28]
	xor eax, eax
	mov dword ptr [rbx], ecx
	cmp ecx, dword ptr [rbp - 32]
	sete al
	jmp .Ld2d43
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
	.size read_menu_versioned_block_d2ca0, . - read_menu_versioned_block_d2ca0
.endif

// Sets the online status text and logs it.
.ifndef FROM_C_set_online_error_text_d2dc0
	.section .text.set_online_error_text_d2dc0,"ax",@progbits
	.globl set_online_error_text_d2dc0
	.type set_online_error_text_d2dc0,@function
set_online_error_text_d2dc0:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	lea rdi, [rip + online_status_text_v1003]
	lea rdx, [rip + aS]
	mov esi, 96
	xor eax, eax
	mov rcx, rbx
	call qword ptr [rip + snprintf_ptr]
	mov byte ptr [rip + online_status_revision_v1003], 0
	lea rdi, [rip + aVi2getherS]
	mov rsi, rbx
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	jmp log_printf_7eef0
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
	.size set_online_error_text_d2dc0, . - set_online_error_text_d2dc0
.endif

// Unsure: reads a 24 bit value the menu keeps before the online box, defaulting to white.
.ifndef FROM_C_read_online_menu_color_d2ee0
	.section .text.read_online_menu_color_d2ee0,"ax",@progbits
	.globl read_online_menu_color_d2ee0
	.type read_online_menu_color_d2ee0,@function
read_online_menu_color_d2ee0:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rip + online_box_address_v1003]
	mov eax, 16777215
	mov dword ptr [rbp - 16], 0
	mov dword ptr [rbp - 12], 16777215
	test rbx, rbx
	je .Ld2fb1
	cmp rbx, 64800
	je .Ld2fb1
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rax, [rbx - 3360]
	je .Ld2f3b
	lea rsi, [rbp - 16]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .Ld2f52
.Ld2f3b:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 16]
	mov rsi, rax
	mov ecx, 4
	call read_game_memory_81670
.Ld2f52:
	test eax, eax
	mov eax, 16777215
	jne .Ld2fb1
	cmp dword ptr [rbp - 16], 1296585812
	jne .Ld2fb1
	add rbx, -3292
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Ld2f89
	lea rsi, [rbp - 12]
	mov rdi, rbx
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .Ld2fa0
.Ld2f89:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 12]
	mov rsi, rbx
	mov ecx, 4
	call read_game_memory_81670
.Ld2fa0:
	mov edx, dword ptr [rbp - 12]
	mov ecx, eax
	mov eax, edx
	and eax, 16777215
	test ecx, ecx
	cmovne eax, edx
.Ld2fb1:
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
	.size read_online_menu_color_d2ee0, . - read_online_menu_color_d2ee0
.endif

// Opens the server connection when online is on and reports a failure.
.ifndef FROM_C_connect_online_if_needed_d2fc0
	.section .text.connect_online_if_needed_d2fc0,"ax",@progbits
	.globl connect_online_if_needed_d2fc0
	.type connect_online_if_needed_d2fc0,@function
connect_online_if_needed_d2fc0:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp dword ptr [rip + is_online_enabled_v1003], 0
	je .Ld30c6
	cmp dword ptr [rip + is_online_key_missing_v1003], 0
	jne .Ld30c6
	cmp dword ptr [rip + is_online_connected_v1003], 0
	jne .Ld30c6
	cmp dword ptr [rip + data_4497830], 1
	je .Ld30c6
	call open_online_connection_ce470
	test eax, eax
	je .Ld30c6
	mov ebx, eax
	mov eax, eax
	lea rcx, [rip + online_client_pointer_a39750]
	lea rdi, [rip + aVi2getherServe]
	mov rsi, qword ptr [rcx + 8*rax]
	xor eax, eax
	call log_printf_7eef0
	mov dword ptr [rip + is_online_connected_v1003], 0
	mov eax, dword ptr [rip + online_session_status_v1003]
	and eax, -3
	cmp eax, 1
	jne .Ld30ad
	mov r14, qword ptr [rip + memset_ptr]
	lea rdi, [rip + session_member_slots_v1003]
	mov edx, 2048
	xor esi, esi
	call r14
	lea rdi, [rip + session_member_table_v1003]
	mov edx, 2064
	xor esi, esi
	mov dword ptr [rip + session_member_count_v1003], 0
	call r14
	mov dword ptr [rip + has_roster_sequence_v1003], 0
	mov qword ptr [rip + own_session_member_id_v1003], 0
	mov dword ptr [rip + roster_entry_count_v1003], 0
	mov dword ptr [rip + session_player_counts_v1003], 0
	mov word ptr [rip + session_voice_state_v1003], 0
	mov qword ptr [rip + online_session_status_v1003], 0
.Ld30ad:
	cmp byte ptr [rip + session_phase_v1003], 0
	je .Ld30cb
	neg ebx
	mov esi, 1
	mov edi, ebx
	call finish_session_rejoin_c2420
	jmp .Ld30d8
.Ld30c6:
	pop rbx
	pop r14
	pop rbp
	ret
.Ld30cb:
	mov byte ptr [rip + data_4497836], bl
	mov byte ptr [rip + data_4497856], 1
.Ld30d8:
	pop rbx
	pop r14
	pop rbp
	jmp close_online_connection_c7dd0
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
	.size connect_online_if_needed_d2fc0, . - connect_online_if_needed_d2fc0
.endif

// Builds the rows and labels of the online menu for the current state.
.ifndef FROM_C_build_online_menu_page_d30f0
	.section .text.build_online_menu_page_d30f0,"ax",@progbits
	.globl build_online_menu_page_d30f0
	.type build_online_menu_page_d30f0,@function
build_online_menu_page_d30f0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	lea rdi, [rip + player_list_rows_v1003]
	mov edx, 75336
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	lea rcx, [rip + aClient]
	jne .Ld313b
	mov esi, dword ptr [rip + notice_record_v1003]
	lea eax, [rsi - 131072]
	cmp eax, 4294836225
	jae .Ld3185
.Ld313b:
	lea rdi, [rip + online_menu_title_v1003]
	lea rdx, [rip + aSS_7]
	lea r8, [rip + a137]
	mov esi, 40
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	movzx ecx, byte ptr [rip + online_status_text_v1003]
	movzx eax, byte ptr [rip + data_4497836]
	mov edx, ecx
	or dl, al
	je .Ld3282
	test cl, cl
	je .Ld31ea
	lea r9, [rip + online_status_text_v1003]
	jmp .Ld3232
.Ld3185:
	xor edx, edx
	lea rax, [rip + notice_record_v1003]
	jmp .Ld319c
.Ld3190:
	mov edx, edi
	mov edi, esi
	inc edx
.Ld3196:
	mov esi, edi
	cmp edx, edi
	jae .Ld313b
.Ld319c:
	lea edi, [rsi + rdx]
	shr edi
	lea r8d, [8*rdi]
	mov r9d, dword ptr [r8 + rax + 8]
	cmp r9d, 3584431677
	jbe .Ld3190
	cmp r9d, 3584431678
	jne .Ld3196
	mov edx, dword ptr [r8 + rax + 12]
	cmp rdx, 1048574
	ja .Ld313b
	cmp byte ptr [rdx + rax], 0
	lea rsi, [rax + rdx]
	lea rcx, [rip + aClient]
	cmovne rcx, rsi
	jmp .Ld313b
.Ld31ea:
	cmp al, 11
	jne .Ld3200
	cmp byte ptr [rip + data_4497856], 3
	jne .Ld3200
	lea r9, [rip + aJoinTheGoodfee]
	jmp .Ld3232
.Ld3200:
	cmp al, 3
	jne .Ld3216
	cmp dword ptr [rip + last_online_menu_command_v1003], 7
	jne .Ld3216
	lea r9, [rip + aAllPublicSessi]
	jmp .Ld3232
.Ld3216:
	lea ecx, [rax - 1]
	xor edx, edx
	movzx eax, al
	cmp cl, 23
	lea rcx, [rip + online_client_pointer_a3a390]
	cmovae eax, edx
	movzx eax, al
	mov r9, qword ptr [rcx + 8*rax]
.Ld3232:
	lea r8, [rip + aMessage]
	xor edi, edi
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	call add_player_list_row
	cmp byte ptr [rip + online_status_text_v1003], 0
	je .Ld3282
	movzx eax, byte ptr [rip + player_list_rows_v1003]
	test rax, rax
	je .Ld3282
	mov edx, 4294967295
	movzx ecx, byte ptr [rip + online_status_revision_v1003]
	add eax, edx
	lea rdx, [rip + player_list_rows_v1003]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov byte ptr [rax + rdx + 74], cl
.Ld3282:
	cmp dword ptr [rip + data_4497830], 1
	mov eax, dword ptr [rip + is_online_connected_v1003]
	sete dl
	cmp eax, 1
	sete cl
	or cl, dl
	cmp dword ptr [rip + online_session_status_v1003], 0
	jne .Ld32d4
	cmp qword ptr [rip + rejoin_deadline_at_v1003], 0
	jne .Ld32d4
	test cl, cl
	je .Ld3315
	movzx ecx, byte ptr [rip + online_client_data_4497834]
	add cl, -3
	cmp cl, 6
	jae .Ld345e
	movzx eax, cl
	lea rdx, [rip + online_client_pointer_a3a480]
	mov r9, qword ptr [rdx + 8*rax]
	jmp .Ld332a
.Ld32d4:
	test cl, cl
	je .Ld32fb
	movzx ecx, byte ptr [rip + online_client_data_4497834]
	add cl, -3
	cmp cl, 6
	jae .Ld3429
	movzx eax, cl
	lea rdx, [rip + online_client_pointer_a3a480]
	mov r9, qword ptr [rdx + 8*rax]
	jmp .Ld32fe
.Ld32fb:
	xor r9d, r9d
.Ld32fe:
	lea r8, [rip + aLeaveSession]
	xor edi, edi
	xor esi, esi
	mov edx, 4
	mov ecx, 839449466
	jmp .Ld333f
.Ld3315:
	xor r9d, r9d
	cmp dword ptr [rip + login_state_v1003], 4
	lea rax, [rip + aLogInFirst]
	cmovne r9, rax
.Ld332a:
	lea r8, [rip + aJoinPublicSess]
	xor edi, edi
	xor esi, esi
	mov edx, 1
	mov ecx, 3384586826
.Ld333f:
	call add_player_list_row
	lea r8, [rip + aPrivacy]
	xor edi, edi
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_player_list_row
	lea r8, [rip + aPlayersAreStra]
	lea r9, [rip + aShareNoPersona]
	xor edi, edi
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	call add_player_list_row
	lea r8, [rip + aCreateSession]
	mov edi, 1
	mov esi, 1
	mov edx, 3
	mov ecx, 2968454036
	xor r9d, r9d
	call add_player_list_row
	lea r8, [rip + aJoinSession]
	mov edi, 1
	mov esi, 1
	mov edx, 4
	mov ecx, 3384586826
	xor r9d, r9d
	call add_player_list_row
	lea r8, [rip + aQuitSession]
	mov edi, 1
	mov esi, 1
	mov edx, 6
	mov ecx, 839449466
	xor r9d, r9d
	call add_player_list_row
	movzx ecx, byte ptr [rip + online_status_text_v1003]
	movzx eax, byte ptr [rip + data_4497836]
	mov edx, ecx
	or dl, al
	je .Ld3533
	test cl, cl
	je .Ld3410
	lea r9, [rip + online_status_text_v1003]
	jmp .Ld34dd
.Ld3410:
	cmp al, 11
	jne .Ld3493
	cmp byte ptr [rip + data_4497856], 3
	jne .Ld3493
	lea r9, [rip + aJoinTheGoodfee]
	jmp .Ld34dd
.Ld3429:
	test byte ptr [rip + data_4497826], 32
	jne .Ld34a9
	cmp dword ptr [rip + online_keyboard_purpose_v1003], 0
	lea rcx, [rip + aNotConnected]
	lea rdx, [rip + aTyping]
	lea r9, [rip + aContactingTheS]
	cmove rdx, rcx
	cmp eax, 1
	cmovne r9, rdx
	jmp .Ld32fe
.Ld345e:
	test byte ptr [rip + data_4497826], 32
	jne .Ld34b5
	cmp dword ptr [rip + online_keyboard_purpose_v1003], 0
	lea rcx, [rip + aNotConnected]
	lea rdx, [rip + aTyping]
	lea r9, [rip + aContactingTheS]
	cmove rdx, rcx
	cmp eax, 1
	cmovne r9, rdx
	jmp .Ld332a
.Ld3493:
	cmp al, 3
	jne .Ld34c1
	cmp dword ptr [rip + last_online_menu_command_v1003], 7
	jne .Ld34c1
	lea r9, [rip + aAllPublicSessi]
	jmp .Ld34dd
.Ld34a9:
	lea r9, [rip + aConnectionLost]
	jmp .Ld32fe
.Ld34b5:
	lea r9, [rip + aConnectionLost]
	jmp .Ld332a
.Ld34c1:
	lea ecx, [rax - 1]
	xor edx, edx
	movzx eax, al
	cmp cl, 23
	lea rcx, [rip + online_client_pointer_a3a390]
	cmovae eax, edx
	movzx eax, al
	mov r9, qword ptr [rcx + 8*rax]
.Ld34dd:
	lea r8, [rip + aMessage]
	mov edi, 1
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	call add_player_list_row
	cmp byte ptr [rip + online_status_text_v1003], 0
	je .Ld3533
	movzx eax, byte ptr [rip + online_client_data_51edc85]
	test rax, rax
	je .Ld3533
	mov edx, 4294967295
	movzx ecx, byte ptr [rip + online_status_revision_v1003]
	add eax, edx
	lea rdx, [rip + player_list_rows_v1003]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov byte ptr [rax + rdx + 5450], cl
.Ld3533:
	lea r8, [rip + aPrivacy]
	mov edi, 1
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_player_list_row
	lea r8, [rip + aSessionsAreNot]
	lea r9, [rip + aIdPasswordOnly]
	mov edi, 1
	mov esi, 5
	xor edx, edx
	mov ecx, 320359723
	call add_player_list_row
	cmp byte ptr [rip + sanitized_player_name_v1003], 0
	lea r9, [rip + sanitized_player_name_v1003]
	lea r15, [rip + text_aa52dc]
	lea r8, [rip + aSessionName]
	mov edi, 3
	mov edx, 11
	mov ecx, 2475073858
	cmove r9, r15
	xor esi, esi
	call add_player_list_row
	cmp dword ptr [rip + online_menu_toggle_a_v1003], 0
	lea rbx, [rip + aSet]
	lea r8, [rip + aPassword]
	mov edi, 3
	mov edx, 12
	mov ecx, 320359723
	mov r9, rbx
	cmove r9, r15
	xor esi, esi
	call add_player_list_row
	lea r8, [rip + aMaxPlayers]
	mov edi, 3
	mov esi, 3
	xor edx, edx
	mov ecx, 3715918249
	xor r9d, r9d
	call add_player_list_row
	mov eax, dword ptr [rip + voice_talk_mode_v1003]
	cmp rax, 2
	ja .Ld3618
	lea rcx, [rip + online_client_data_b4cf00]
	movsxd r9, dword ptr [rcx + 4*rax]
	add r9, rcx
	jmp .Ld361f
.Ld3618:
	lea r9, [rip + aTeams]
.Ld361f:
	lea r8, [rip + aPvp]
	mov edi, 3
	xor esi, esi
	mov edx, 19
	mov ecx, 399400416
	call add_player_list_row
	cmp dword ptr [rip + voice_open_mic_choice_v1003], 0
	lea r12, [rip + aOff]
	lea r9, [rip + aOn]
	lea r8, [rip + aSharedTrafficA]
	mov edi, 3
	mov edx, 20
	mov ecx, 2475073858
	cmove r9, r12
	xor esi, esi
	call add_player_list_row
	cmp dword ptr [rip + login_state_v1003], 4
	jne .Ld369d
	cmp dword ptr [rip + last_online_menu_command_v1003], 3
	jne .Ld3698
	cmp dword ptr [rip + data_4497830], 1
	mov eax, dword ptr [rip + is_online_connected_v1003]
	je .Ld3702
	cmp eax, 1
	je .Ld3702
.Ld3698:
	xor r9d, r9d
	jmp .Ld36a4
.Ld369d:
	lea r9, [rip + aLogInFirst]
.Ld36a4:
	lea r8, [rip + aCreate]
	mov edi, 3
	xor esi, esi
	mov edx, 2
	mov ecx, 2968454036
	call add_player_list_row
	movzx ecx, byte ptr [rip + online_status_text_v1003]
	movzx eax, byte ptr [rip + data_4497836]
	mov edx, ecx
	or dl, al
	je .Ld37e2
	test cl, cl
	je .Ld36e9
	lea r9, [rip + online_status_text_v1003]
	jmp .Ld378c
.Ld36e9:
	cmp al, 11
	jne .Ld3721
	cmp byte ptr [rip + data_4497856], 3
	jne .Ld3721
	lea r9, [rip + aJoinTheGoodfee]
	jmp .Ld378c
.Ld3702:
	movzx ecx, byte ptr [rip + online_client_data_4497834]
	add cl, -3
	cmp cl, 6
	jae .Ld3737
	movzx eax, cl
	lea rdx, [rip + online_client_pointer_a3a480]
	mov r9, qword ptr [rdx + 8*rax]
	jmp .Ld36a4
.Ld3721:
	cmp al, 3
	jne .Ld3770
	cmp dword ptr [rip + last_online_menu_command_v1003], 7
	jne .Ld3770
	lea r9, [rip + aAllPublicSessi]
	jmp .Ld378c
.Ld3737:
	test byte ptr [rip + data_4497826], 32
	jne .Ld4f55
	cmp dword ptr [rip + online_keyboard_purpose_v1003], 0
	lea rcx, [rip + aNotConnected]
	lea rdx, [rip + aTyping]
	lea r9, [rip + aContactingTheS]
	cmove rdx, rcx
	cmp eax, 1
	cmovne r9, rdx
	jmp .Ld36a4
.Ld3770:
	lea ecx, [rax - 1]
	xor edx, edx
	movzx eax, al
	cmp cl, 23
	lea rcx, [rip + online_client_pointer_a3a390]
	cmovae eax, edx
	movzx eax, al
	mov r9, qword ptr [rcx + 8*rax]
.Ld378c:
	lea r8, [rip + aMessage]
	mov edi, 3
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	call add_player_list_row
	cmp byte ptr [rip + online_status_text_v1003], 0
	je .Ld37e2
	movzx eax, byte ptr [rip + online_client_data_51edc87]
	test rax, rax
	je .Ld37e2
	mov edx, 4294967295
	movzx ecx, byte ptr [rip + online_status_revision_v1003]
	add eax, edx
	lea rdx, [rip + player_list_rows_v1003]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov byte ptr [rax + rdx + 16202], cl
.Ld37e2:
	mov ecx, dword ptr [rip + online_menu_notice_state_v1003]
	mov r9, r15
	test ecx, ecx
	je .Ld381c
	lea r14, [rbp - 128]
	lea rdx, [rip + aU]
	mov esi, 44
	xor eax, eax
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	cmp dword ptr [rip + online_menu_notice_state_v1003], 0
	lea r9, [rip + text_aa52dc]
	cmovne r9, r14
.Ld381c:
	lea r8, [rip + aSessionId]
	mov edi, 4
	xor esi, esi
	mov edx, 13
	mov ecx, 2077545428
	call add_player_list_row
	cmp dword ptr [rip + online_menu_toggle_b_v1003], 0
	lea r8, [rip + aPassword]
	mov edi, 4
	mov edx, 14
	mov ecx, 320359723
	cmove rbx, r15
	xor esi, esi
	mov r9, rbx
	call add_player_list_row
	cmp dword ptr [rip + login_state_v1003], 4
	jne .Ld3896
	cmp dword ptr [rip + last_online_menu_command_v1003], 4
	lea r15, [rip + aOn]
	jne .Ld3891
	cmp dword ptr [rip + data_4497830], 1
	mov eax, dword ptr [rip + is_online_connected_v1003]
	je .Ld3902
	cmp eax, 1
	je .Ld3902
.Ld3891:
	xor r9d, r9d
	jmp .Ld38a4
.Ld3896:
	lea r9, [rip + aLogInFirst]
	lea r15, [rip + aOn]
.Ld38a4:
	lea r8, [rip + aJoin]
	mov edi, 4
	xor esi, esi
	mov edx, 3
	mov ecx, 3384586826
	call add_player_list_row
	movzx ecx, byte ptr [rip + online_status_text_v1003]
	movzx eax, byte ptr [rip + data_4497836]
	mov edx, ecx
	or dl, al
	je .Ld39e2
	test cl, cl
	je .Ld38e9
	lea r9, [rip + online_status_text_v1003]
	jmp .Ld398c
.Ld38e9:
	cmp al, 11
	jne .Ld3921
	cmp byte ptr [rip + data_4497856], 3
	jne .Ld3921
	lea r9, [rip + aJoinTheGoodfee]
	jmp .Ld398c
.Ld3902:
	movzx ecx, byte ptr [rip + online_client_data_4497834]
	add cl, -3
	cmp cl, 6
	jae .Ld3937
	movzx eax, cl
	lea rdx, [rip + online_client_pointer_a3a480]
	mov r9, qword ptr [rdx + 8*rax]
	jmp .Ld38a4
.Ld3921:
	cmp al, 3
	jne .Ld3970
	cmp dword ptr [rip + last_online_menu_command_v1003], 7
	jne .Ld3970
	lea r9, [rip + aAllPublicSessi]
	jmp .Ld398c
.Ld3937:
	test byte ptr [rip + data_4497826], 32
	jne .Ld4f61
	cmp dword ptr [rip + online_keyboard_purpose_v1003], 0
	lea rcx, [rip + aNotConnected]
	lea rdx, [rip + aTyping]
	lea r9, [rip + aContactingTheS]
	cmove rdx, rcx
	cmp eax, 1
	cmovne r9, rdx
	jmp .Ld38a4
.Ld3970:
	lea ecx, [rax - 1]
	xor edx, edx
	movzx eax, al
	cmp cl, 23
	lea rcx, [rip + online_client_pointer_a3a390]
	cmovae eax, edx
	movzx eax, al
	mov r9, qword ptr [rcx + 8*rax]
.Ld398c:
	lea r8, [rip + aMessage]
	mov edi, 4
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	call add_player_list_row
	cmp byte ptr [rip + online_status_text_v1003], 0
	je .Ld39e2
	movzx eax, byte ptr [rip + online_client_data_51edc88]
	test rax, rax
	je .Ld39e2
	mov edx, 4294967295
	movzx ecx, byte ptr [rip + online_status_revision_v1003]
	add eax, edx
	lea rdx, [rip + player_list_rows_v1003]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov byte ptr [rax + rdx + 21578], cl
.Ld39e2:
	cmp dword ptr [rip + online_session_status_v1003], 0
	je .Ld3a25
	lea r8, [rip + aLeaveThisSessi]
	mov edi, 6
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	xor r9d, r9d
	call add_player_list_row
	lea r8, [rip + aYesLeave]
	mov edi, 6
	xor esi, esi
	mov edx, 4
	mov ecx, 839449466
	jmp .Ld3a3d
.Ld3a25:
	lea r8, [rip + aNotInASession]
	mov edi, 6
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
.Ld3a3d:
	xor r9d, r9d
	call add_player_list_row
	mov r13d, dword ptr [rip + online_session_status_v1003]
	vmovdqu xmm0, xmmword ptr [rip + online_client_data_b4be49]
	vmovdqa xmm1, xmmword ptr [rip + online_client_block_b4be40]
	lea r8, [rip + aConnection]
	mov edi, 5
	mov esi, 6
	cmp r13d, 2
	sete byte ptr [rbp - 48]
	cmp byte ptr [rip + online_client_data_4497854], 1
	vmovdqu xmmword ptr [rbp - 167], xmm0
	vmovdqa xmmword ptr [rbp - 176], xmm1
	sete r14b
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_player_list_row
	movzx eax, byte ptr [rip + online_client_data_4497834]
	add al, -3
	cmp al, 6
	jae .Ld3ab9
	movzx eax, al
	lea rcx, [rip + online_client_pointer_a3a480]
	mov r9, qword ptr [rcx + 8*rax]
	jmp .Ld3af6
.Ld3ab9:
	test byte ptr [rip + data_4497826], 32
	jne .Ld3aef
	cmp dword ptr [rip + online_keyboard_purpose_v1003], 0
	lea rax, [rip + aNotConnected]
	lea rcx, [rip + aTyping]
	lea r9, [rip + aContactingTheS]
	cmove rcx, rax
	cmp dword ptr [rip + is_online_connected_v1003], 1
	cmovne r9, rcx
	jmp .Ld3af6
.Ld3aef:
	lea r9, [rip + aConnectionLost]
.Ld3af6:
	lea r8, [rip + aStatus]
	mov edi, 5
	mov esi, 5
	xor edx, edx
	mov ecx, 1097807148
	call add_player_list_row
	movzx ecx, byte ptr [rip + online_status_text_v1003]
	movzx eax, byte ptr [rip + data_4497836]
	mov edx, ecx
	or dl, al
	je .Ld3bd6
	test cl, cl
	je .Ld3b38
	lea r9, [rip + online_status_text_v1003]
	jmp .Ld3b80
.Ld3b38:
	cmp al, 11
	jne .Ld3b4e
	cmp byte ptr [rip + data_4497856], 3
	jne .Ld3b4e
	lea r9, [rip + aJoinTheGoodfee]
	jmp .Ld3b80
.Ld3b4e:
	cmp al, 3
	jne .Ld3b64
	cmp dword ptr [rip + last_online_menu_command_v1003], 7
	jne .Ld3b64
	lea r9, [rip + aAllPublicSessi]
	jmp .Ld3b80
.Ld3b64:
	lea ecx, [rax - 1]
	xor edx, edx
	movzx eax, al
	cmp cl, 23
	lea rcx, [rip + online_client_pointer_a3a390]
	cmovae eax, edx
	movzx eax, al
	mov r9, qword ptr [rcx + 8*rax]
.Ld3b80:
	lea r8, [rip + aMessage]
	mov edi, 5
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	call add_player_list_row
	cmp byte ptr [rip + online_status_text_v1003], 0
	je .Ld3bd6
	movzx eax, byte ptr [rip + online_client_data_51edc89]
	test rax, rax
	je .Ld3bd6
	mov edx, 4294967295
	movzx ecx, byte ptr [rip + online_status_revision_v1003]
	add eax, edx
	lea rdx, [rip + player_list_rows_v1003]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov byte ptr [rax + rdx + 26954], cl
.Ld3bd6:
	lea r8, [rip + aSession]
	mov edi, 5
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	xor ebx, ebx
	call add_player_list_row
	mov dword ptr [rbp - 56], r13d
	cmp r13d, 2
	jne .Ld3cab
	and byte ptr [rbp - 48], r14b
	mov eax, dword ptr [rip + session_member_count_v1003]
	test eax, eax
	jle .Ld3cd4
	mov r15, qword ptr [rip + snprintf_ptr]
	lea r13, [rip + online_client_data_50cb6a8]
	lea r14, [rip + src]
	xor r12d, r12d
	xor ebx, ebx
	jmp .Ld3c6d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld3c40:
	mov esi, 25
	lea rdi, [rbp - 176]
	lea rdx, [rip + a24s]
	xor eax, eax
	call r15
	mov eax, dword ptr [rip + session_member_count_v1003]
.Ld3c5e:
	inc r12
	movsxd rcx, eax
	add r13, 32
	cmp r12, rcx
	jge .Ld3cd4
.Ld3c6d:
	cmp word ptr [r13 - 8], 0
	je .Ld3c5e
	movzx edx, byte ptr [r13 - 4]
	inc ebx
	test dl, 2
	je .Ld3c5e
	mov rcx, r13
	test dl, 1
	je .Ld3c40
	cmp byte ptr [rip + login_file_record_v1003], 0
	mov rcx, r14
	lea rax, [rip + login_file_record_v1003]
	cmovne rcx, rax
	cmp dword ptr [rip + login_state_v1003], 4
	cmovne rcx, r14
	jmp .Ld3c40
.Ld3cab:
	lea r8, [rip + aNotInASession]
	mov edi, 5
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	xor r9d, r9d
	call add_player_list_row
	mov byte ptr [rbp - 48], 1
	jmp .Ld3ef4
.Ld3cd4:
	movzx r14d, byte ptr [rbp - 48]
	mov eax, 1097807148
	mov ecx, 320359723
	lea r8, [rip + aPublic]
	lea r9, [rip + aPrivate]
	mov edi, 5
	mov esi, 5
	test r14b, r14b
	cmovne r9, r8
	cmovne ecx, eax
	lea r8, [rip + aKind]
	xor edx, edx
	call add_player_list_row
	cmp byte ptr [rip + confirmed_player_name_v1003], 0
	sete al
	or al, r14b
	jne .Ld3d56
	movzx eax, word ptr [rip + online_client_data_449783e]
	cmp ax, word ptr [rip + online_client_data_449783c]
	jne .Ld3d56
	lea r8, [rip + aSessionName]
	lea r9, [rip + confirmed_player_name_v1003]
	mov edi, 5
	mov esi, 5
	xor edx, edx
	mov ecx, 2475073858
	call add_player_list_row
.Ld3d56:
	mov ecx, dword ptr [rip + data_4497838]
	mov r13d, dword ptr [rbp - 56]
	lea r12, [rip + aOff]
	lea r15, [rip + aOn]
	test ecx, ecx
	sete al
	or r14b, al
	jne .Ld3db3
	lea r14, [rbp - 128]
	lea rdx, [rip + aU]
	mov esi, 44
	xor eax, eax
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	lea r8, [rip + aSessionIdShare]
	mov edi, 5
	mov esi, 5
	xor edx, edx
	mov ecx, 320359723
	mov r9, r14
	call add_player_list_row
.Ld3db3:
	movzx eax, byte ptr [rip + online_client_data_4497855]
	mov ecx, 8
	lea r14, [rbp - 128]
	lea rdx, [rip + aDU]
	mov esi, 44
	mov rdi, r14
	test al, al
	cmovne ecx, eax
	xor eax, eax
	movzx r8d, cl
	mov ecx, ebx
	call qword ptr [rip + snprintf_ptr]
	lea r8, [rip + aPlayers]
	mov edi, 5
	mov esi, 5
	xor edx, edx
	mov ecx, 3715918249
	mov r9, r14
	call add_player_list_row
	lea r14, [rip + aHost]
	lea r9, [rbp - 176]
	mov edi, 5
	mov esi, 5
	xor edx, edx
	mov ecx, 399400416
	mov r8, r14
	call add_player_list_row
	movzx eax, word ptr [rip + online_client_data_449783e]
	lea r9, [rip + src]
	lea r8, [rip + aYourRole]
	mov edi, 5
	mov esi, 5
	mov ecx, 3234893237
	cmp ax, word ptr [rip + online_client_data_449783c]
	cmove r9, r14
	xor edx, edx
	call add_player_list_row
	lea r8, [rip + aPlayersMenu]
	mov edi, 5
	mov esi, 1
	mov edx, 10
	mov ecx, 3715918249
	xor r9d, r9d
	call add_player_list_row
	lea r8, [rip + aPvpMenu]
	mov edi, 5
	mov esi, 1
	mov edx, 9
	mov ecx, 399400416
	xor r9d, r9d
	call add_player_list_row
	lea r8, [rip + aWorldMenu]
	mov edi, 5
	mov esi, 1
	mov edx, 12
	mov ecx, 2475073858
	xor r9d, r9d
	call add_player_list_row
	lea r8, [rip + aDiagnosticsMen]
	mov edi, 5
	mov esi, 1
	mov edx, 13
	mov ecx, 2077545428
	xor r9d, r9d
	call add_player_list_row
	test ebx, ebx
	sete byte ptr [rbp - 48]
.Ld3ef4:
	cmp r13d, 2
	lea r8, [rip + aOptions]
	mov edi, 5
	mov esi, 6
	sete bl
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_player_list_row
	mov eax, dword ptr [rip + data_35f964c]
	lea rcx, [rip + aOnHotkey]
	lea r9, [rip + aAlways]
	lea r8, [rip + aPlayerList]
	mov edi, 5
	mov edx, 17
	cmp eax, 1
	cmovne rcx, r12
	test eax, eax
	cmovne r9, rcx
	xor esi, esi
	mov ecx, 3715918249
	call add_player_list_row
	cmp byte ptr [rip + is_voice_chat_enabled_v1003], 0
	mov r9, r15
	lea r8, [rip + aSharedTrafficA]
	mov edi, 5
	mov edx, 21
	mov ecx, 2475073858
	cmove r9, r12
	xor esi, esi
	call add_player_list_row
	cmp dword ptr [rip + is_voice_option_enabled_v1003], 0
	mov r9, r15
	lea r8, [rip + aTrailerEachTim]
	mov edi, 5
	mov edx, 26
	mov ecx, 399400416
	cmove r9, r12
	xor esi, esi
	call add_player_list_row
	lea r8, [rip + aPlayers]
	mov edi, 5
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_player_list_row
	mov eax, dword ptr [rip + session_member_count_v1003]
	test eax, eax
	setg cl
	and cl, bl
	cmp cl, 1
	jne .Ld4276
	lea rbx, [rip + session_member_slots_v1003]
	lea r14, [rbp - 128]
	lea r12, [rip + notice_record_v1003]
	xor r15d, r15d
	jmp .Ld4092
.Ld3ff9:
	lea r8, [rip + aHost_0]
.Ld4000:
	cdqe
	mov esi, 44
	lea rdx, [rip + aSS_3]
	lea rdi, [rbp + rax - 128]
	sub rsi, rax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	test byte ptr [r13 + 4], 2
	mov ecx, 399400416
	mov eax, 3715918249
	cmove ecx, eax
.Ld4030:
	vmovdqu xmm0, xmmword ptr [r13 + 8]
	mov rax, qword ptr [r13 + 24]
	lea r8, [rbp - 208]
	mov edi, 5
	mov esi, 5
	mov r9, r14
	mov qword ptr [rbp - 192], rax
	lea rax, [rip + text_a796d4]
	vmovdqa xmmword ptr [rbp - 208], xmm0
	mov byte ptr [rbp - 184], 0
	cmp byte ptr [rbp - 208], 0
	cmove r8, rax
	xor edx, edx
	call add_player_list_row
	mov eax, dword ptr [rip + session_member_count_v1003]
.Ld4083:
	inc r15
	movsxd rcx, eax
	cmp r15, rcx
	jge .Ld4276
.Ld4092:
	mov r13, r15
	shl r13, 5
	cmp word ptr [r13 + rbx], 0
	je .Ld4083
	add r13, rbx
	test byte ptr [r13 + 4], 1
	jne .Ld40e0
	movzx ecx, word ptr [r13 + 2]
	cmp ecx, 65535
	je .Ld4177
	mov esi, 44
	mov rdi, r14
	lea rdx, [rip + aUMs]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	jmp .Ld41a7
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Ld40e0:
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	lea rcx, [rip + aYou]
	jne .Ld4190
	mov edx, dword ptr [rip + notice_record_v1003]
	lea rcx, [rip + aYou]
	lea eax, [rdx - 131072]
	cmp eax, 4294836225
	.byte 0x0f,0x82,0x7e,0x00,0x00,0x00
	xor eax, eax
	jmp .Ld412c
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld4120:
	mov eax, ecx
	mov ecx, edx
	inc eax
.Ld4126:
	mov edx, ecx
	cmp eax, ecx
	jae .Ld417f
.Ld412c:
	lea ecx, [rdx + rax]
	shr ecx
	lea esi, [8*rcx]
	mov edi, dword ptr [rsi + r12 + 8]
	cmp edi, 1354289307
	jbe .Ld4120
	cmp edi, 1354289308
	jne .Ld4126
	mov eax, dword ptr [rsi + r12 + 12]
	lea rcx, [rip + aYou]
	cmp rax, 1048574
	ja .Ld4190
	cmp byte ptr [rax + r12], 0
	lea rcx, [r12 + rax]
	lea rax, [rip + aYou]
	cmove rcx, rax
	jmp .Ld4190
.Ld4177:
	xor eax, eax
	mov byte ptr [rbp - 128], 0
	jmp .Ld41a7
.Ld417f:
	lea rcx, [rip + aYou]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld4190:
	mov esi, 44
	mov rdi, r14
	lea rdx, [rip + aS]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
.Ld41a7:
	test byte ptr [r13 + 4], 2
	mov ecx, 3715918249
	je .Ld4030
	test eax, eax
	lea rcx, [rip + online_client_text_a7d7a3]
	lea rdx, [rip + byte_a816a4]
	lea r8, [rip + aHost_0]
	cmove rcx, rdx
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	jne .Ld4000
	mov esi, dword ptr [rip + notice_record_v1003]
	lea r8, [rip + aHost_0]
	lea edx, [rsi - 131072]
	cmp edx, 4294836225
	jb .Ld4000
	xor edx, edx
	jmp .Ld4220
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld4210:
	mov edx, edi
	mov edi, esi
	inc edx
.Ld4216:
	mov esi, edi
	cmp edx, edi
	jae .Ld3ff9
.Ld4220:
	lea edi, [rsi + rdx]
	shr edi
	lea r8d, [8*rdi]
	mov r9d, dword ptr [r8 + r12 + 8]
	cmp r9d, 2952701294
	jbe .Ld4210
	cmp r9d, 2952701295
	jne .Ld4216
	mov edx, dword ptr [r8 + r12 + 12]
	lea r8, [rip + aHost_0]
	cmp rdx, 1048574
	ja .Ld4000
	cmp byte ptr [rdx + r12], 0
	lea r8, [r12 + rdx]
	lea rdx, [rip + aHost_0]
	cmove r8, rdx
	jmp .Ld4000
.Ld4276:
	cmp byte ptr [rbp - 48], 0
	je .Ld42ab
	cmp dword ptr [rbp - 56], 2
	lea rax, [rip + aWaitingForPlay]
	lea r8, [rip + aNotInASession]
	mov edi, 5
	mov esi, 5
	mov ecx, 3715918249
	cmove r8, rax
	xor edx, edx
	xor r9d, r9d
	call add_player_list_row
.Ld42ab:
	lea r8, [rip + aPrivacy]
	mov edi, 5
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_player_list_row
	lea r8, [rip + aYourIpAddress]
	lea r9, [rip + aHiddenFromOthe]
	mov edi, 5
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	call add_player_list_row
	mov ebx, dword ptr [rip + login_state_v1003]
	lea r8, [rip + aDiscord]
	mov edi, 7
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_player_list_row
	movzx ecx, byte ptr [rip + online_status_text_v1003]
	movzx eax, byte ptr [rip + data_4497836]
	mov edx, ecx
	or dl, al
	je .Ld43d2
	test cl, cl
	je .Ld4334
	lea r9, [rip + online_status_text_v1003]
	jmp .Ld437c
.Ld4334:
	cmp al, 11
	jne .Ld434a
	cmp byte ptr [rip + data_4497856], 3
	jne .Ld434a
	lea r9, [rip + aJoinTheGoodfee]
	jmp .Ld437c
.Ld434a:
	cmp al, 3
	jne .Ld4360
	cmp dword ptr [rip + last_online_menu_command_v1003], 7
	jne .Ld4360
	lea r9, [rip + aAllPublicSessi]
	jmp .Ld437c
.Ld4360:
	lea ecx, [rax - 1]
	xor edx, edx
	movzx eax, al
	cmp cl, 23
	lea rcx, [rip + online_client_pointer_a3a390]
	cmovae eax, edx
	movzx eax, al
	mov r9, qword ptr [rcx + 8*rax]
.Ld437c:
	lea r8, [rip + aMessage]
	mov edi, 7
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	call add_player_list_row
	cmp byte ptr [rip + online_status_text_v1003], 0
	je .Ld43d2
	movzx eax, byte ptr [rip + online_client_data_51edc8b]
	test rax, rax
	je .Ld43d2
	mov edx, 4294967295
	movzx ecx, byte ptr [rip + online_status_revision_v1003]
	add eax, edx
	lea rdx, [rip + player_list_rows_v1003]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov byte ptr [rax + rdx + 37706], cl
.Ld43d2:
	mov eax, dword ptr [rip + login_state_v1003]
	and ebx, -2
	cmp eax, 3
	je .Ld4551
	cmp eax, 4
	jne .Ld457f
	lea r8, [rip + aNickname]
	lea r9, [rip + login_file_record_v1003]
	mov edi, 7
	mov esi, 5
	xor edx, edx
	mov ecx, 3234893237
	call add_player_list_row
	cmp byte ptr [rip + account_display_name_v1003], 0
	je .Ld445f
	lea rbx, [rbp - 176]
	lea rdx, [rip + aS_3]
	lea rcx, [rip + account_display_name_v1003]
	mov esi, 44
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	lea r8, [rip + aUsername]
	mov edi, 7
	mov esi, 5
	xor edx, edx
	mov ecx, 3234893237
	mov r9, rbx
	call add_player_list_row
.Ld445f:
	mov rcx, qword ptr [rip + account_discord_id_v1003]
	test rcx, rcx
	je .Ld44ef
	lea rdx, [rip + aLlu]
	lea rdi, [rbp - 176]
	mov esi, 44
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cmp eax, 7
	jl .Ld44a7
	add eax, -6
	lea rdi, [rbp - 173]
	mov esi, 42
	mov rdx, rax
	call qword ptr [rip + memset_ptr]
.Ld44a7:
	lea r8, [rip + aDiscordId]
	lea r9, [rbp - 176]
	mov edi, 7
	mov esi, 5
	xor edx, edx
	mov ecx, 320359723
	call add_player_list_row
	lea r8, [rip + aDiscordIdVisib]
	lea r9, [rip + aYouAndModerati]
	mov edi, 7
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	call add_player_list_row
.Ld44ef:
	mov rax, qword ptr [rip + data_4ef4b80]
	test rax, rax
	je .Ld4685
	lea rbx, [rbp - 128]
	lea rdi, [rbp - 208]
	mov qword ptr [rbp - 208], rax
	mov rsi, rbx
	.byte 0x67,0xe8,0x36,0xf0,0xf9,0xff
	lea r14, [rbp - 176]
	lea rdx, [rip + aYMD]
	mov esi, 44
	mov rcx, rbx
	mov rdi, r14
	call qword ptr [rip + strftime_ptr]
	cmp qword ptr [rip + data_4ef4b80], 0
	lea r9, [rip + aUnknown_0]
	cmovne r9, r14
	jmp .Ld468c
.Ld4551:
	lea r8, [rip + aLogInWithDisco_1]
	lea r9, [rip + aContinueOnYour]
	mov edi, 7
	xor esi, esi
	mov edx, 9
	mov ecx, 3234893237
	call add_player_list_row
	cmp ebx, 2
	je .Ld45ac
	jmp .Ld4664
.Ld457f:
	cmp ebx, 2
	jne .Ld4636
	lea r8, [rip + aLogInWithDisco_1]
	lea r9, [rip + aScanWithYourPh]
	mov edi, 7
	xor esi, esi
	mov edx, 9
	mov ecx, 3234893237
	call add_player_list_row
.Ld45ac:
	lea rbx, [rip + login_link_code_v1003]
	mov esi, 11
	mov rdi, rbx
	call qword ptr [rip + strnlen_ptr]
	cmp eax, 6
	lea r14, [rbp - 176]
	lea r8, [rip + text_aa52dc]
	lea rax, [rip + byte_a816a4]
	lea r9, [rip + data_4ef4b8d]
	lea rdx, [rip + a5sS6s]
	mov esi, 16
	mov rcx, rbx
	cmovl r8, rax
	cmovl r9, rax
	mov rdi, r14
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	vmovdqa xmm0, xmmword ptr [rbp - 176]
	lea r8, [rip + aCode]
	mov edi, 7
	mov esi, 5
	xor edx, edx
	mov ecx, 320359723
	mov r9, r14
	vmovdqu xmmword ptr [rip + online_menu_subtitle_v1003], xmm0
	mov byte ptr [rip + online_client_data_51edcc9], 0
	jmp .Ld465f
.Ld4636:
	xor r9d, r9d
	cmp eax, 1
	lea r8, [rip + aPleaseWait]
	mov edi, 7
	mov edx, 9
	mov ecx, 3234893237
	cmove r9, r8
	lea r8, [rip + aLogInWithDisco_1]
	xor esi, esi
.Ld465f:
	call add_player_list_row
.Ld4664:
	lea r8, [rip + aNickname]
	lea r9, [rip + src]
	mov edi, 7
	mov esi, 5
	xor edx, edx
	mov ecx, 3234893237
	jmp .Ld46c4
.Ld4685:
	lea r9, [rip + aUnknown_0]
.Ld468c:
	lea r8, [rip + aLoggedInUntil]
	mov edi, 7
	mov esi, 5
	xor edx, edx
	mov ecx, 4239529510
	call add_player_list_row
	lea r8, [rip + aLogOut]
	mov edi, 7
	xor esi, esi
	mov edx, 10
	mov ecx, 839449466
	xor r9d, r9d
.Ld46c4:
	call add_player_list_row
	lea r8, [rip + aPrivacy]
	mov edi, 7
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_player_list_row
	lea r8, [rip + aYourDiscordNam]
	lea r9, [rip + aSharedForModer]
	mov edi, 7
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	call add_player_list_row
	lea r8, [rip + aChatMessages]
	lea r9, [rip + aLoggedForModer]
	mov edi, 7
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	call add_player_list_row
	lea r8, [rip + aDiscordLoginNe]
	lea r9, [rip + aAllSessions]
	mov edi, 7
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	call add_player_list_row
	lea r8, [rip + aHotkey]
	lea r9, [rip + aSquareOnSendMe]
	mov edi, 8
	mov esi, 5
	xor edx, edx
	mov ecx, 4239529510
	call add_player_list_row
	movzx ecx, byte ptr [rip + online_status_text_v1003]
	movzx eax, byte ptr [rip + data_4497836]
	mov edx, ecx
	or dl, al
	je .Ld4839
	test cl, cl
	je .Ld479b
	lea r9, [rip + online_status_text_v1003]
	jmp .Ld47e3
.Ld479b:
	cmp al, 11
	jne .Ld47b1
	cmp byte ptr [rip + data_4497856], 3
	jne .Ld47b1
	lea r9, [rip + aJoinTheGoodfee]
	jmp .Ld47e3
.Ld47b1:
	cmp al, 3
	jne .Ld47c7
	cmp dword ptr [rip + last_online_menu_command_v1003], 7
	jne .Ld47c7
	lea r9, [rip + aAllPublicSessi]
	jmp .Ld47e3
.Ld47c7:
	lea ecx, [rax - 1]
	xor edx, edx
	movzx eax, al
	cmp cl, 23
	lea rcx, [rip + online_client_pointer_a3a390]
	cmovae eax, edx
	movzx eax, al
	mov r9, qword ptr [rcx + 8*rax]
.Ld47e3:
	lea r8, [rip + aMessage]
	mov edi, 8
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	call add_player_list_row
	cmp byte ptr [rip + online_status_text_v1003], 0
	je .Ld4839
	movzx eax, byte ptr [rip + online_client_byte_51edc8c]
	test rax, rax
	je .Ld4839
	mov edx, 4294967295
	movzx ecx, byte ptr [rip + online_status_revision_v1003]
	add eax, edx
	lea rdx, [rip + player_list_rows_v1003]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov byte ptr [rax + rdx + 43082], cl
.Ld4839:
	lea r8, [rip + aMessages]
	mov edi, 8
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_player_list_row
	mov eax, dword ptr [rip + chat_message_count_v1003]
	test eax, eax
	je .Ld4b2c
	mov r15d, 4294967295
	mov r14d, 3435973837
	lea rbx, [rip + server_member_list_v1003]
	xor r13d, r13d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Ld4880:
	lea ecx, [rax + r15]
	imul rcx, r14
	shr rcx, 35
	add ecx, ecx
	lea ecx, [rcx + 4*rcx]
	sub eax, ecx
	add eax, r15d
	imul r14, rax, 185
	lea r12, [r14 + rbx + 236]
	mov rdi, r12
	call qword ptr [rip + strlen_ptr]
	cmp eax, 34
	jl .Ld4a80
	lea rcx, [r14 + rbx + 212]
	mov eax, 33
	cmp byte ptr [rcx + 57], -65
	jg .Ld4a80
	cmp byte ptr [rcx + 56], -65
	mov eax, 32
	jg .Ld4a80
	cmp byte ptr [rcx + 55], -65
	mov eax, 31
	jg .Ld4a80
	cmp byte ptr [rcx + 54], -65
	mov eax, 30
	jg .Ld4a80
	cmp byte ptr [rcx + 53], -65
	mov eax, 29
	jg .Ld4a80
	cmp byte ptr [rcx + 52], -65
	mov eax, 28
	jg .Ld4a80
	cmp byte ptr [rcx + 51], -65
	mov eax, 27
	jg .Ld4a80
	cmp byte ptr [rcx + 50], -65
	mov eax, 26
	jg .Ld4a80
	cmp byte ptr [rcx + 49], -65
	mov eax, 25
	jg .Ld4a80
	cmp byte ptr [rcx + 48], -65
	mov eax, 24
	jg .Ld4a80
	cmp byte ptr [rcx + 47], -65
	mov eax, 23
	jg .Ld4a80
	cmp byte ptr [rcx + 46], -65
	mov eax, 22
	jg .Ld4a80
	cmp byte ptr [rcx + 45], -65
	mov eax, 21
	jg .Ld4a80
	cmp byte ptr [rcx + 44], -65
	mov eax, 20
	jg .Ld4a80
	cmp byte ptr [rcx + 43], -65
	mov eax, 19
	jg .Ld4a80
	cmp byte ptr [rcx + 42], -65
	mov eax, 18
	jg .Ld4a80
	cmp byte ptr [rcx + 41], -65
	mov eax, 17
	jg .Ld4a80
	cmp byte ptr [rcx + 40], -65
	mov eax, 16
	jg .Ld4a80
	cmp byte ptr [rcx + 39], -65
	mov eax, 15
	jg .Ld4a80
	cmp byte ptr [rcx + 38], -65
	mov eax, 14
	jg .Ld4a80
	cmp byte ptr [rcx + 37], -65
	mov eax, 13
	jg .Ld4a80
	cmp byte ptr [rcx + 36], -65
	mov eax, 12
	.byte 0x0f,0x8f,0x77,0x00,0x00,0x00
	cmp byte ptr [rcx + 35], -65
	mov eax, 11
	jg .Ld4a80
	cmp byte ptr [rcx + 34], -65
	mov eax, 10
	jg .Ld4a80
	cmp byte ptr [rcx + 33], -65
	mov eax, 9
	jg .Ld4a80
	cmp byte ptr [rcx + 32], -65
	mov eax, 8
	jg .Ld4a80
	cmp byte ptr [rcx + 31], -65
	mov eax, 7
	jg .Ld4a80
	cmp byte ptr [rcx + 30], -65
	mov eax, 6
	jg .Ld4a80
	cmp byte ptr [rcx + 29], -65
	mov eax, 5
	jg .Ld4a80
	cmp byte ptr [rcx + 28], -65
	mov eax, 4
	jg .Ld4a80
	cmp byte ptr [rcx + 27], -65
	mov eax, 3
	jg .Ld4a80
	cmp byte ptr [rcx + 26], -65
	mov eax, 2
	jg .Ld4a80
	xor eax, eax
	cmp byte ptr [rcx + 25], -64
	setge al
.Ld4a80:
	movsxd rcx, eax
	lea r9, [rip + byte_a816a4]
	cmp byte ptr [r12 + rcx], 0
	je .Ld4a98
	lea r9, [rip + text_a87ea2]
.Ld4a98:
	mov ecx, eax
	mov esi, 44
	lea rdi, [rbp - 128]
	lea rdx, [rip + aSS_5]
	mov r8, r12
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov eax, dword ptr [rip + chat_message_count_v1003]
	mov r14d, 3435973837
	lea ecx, [rax + r15]
	imul rcx, r14
	shr rcx, 35
	add ecx, ecx
	lea ecx, [rcx + 4*rcx]
	sub eax, ecx
	mov ecx, 3049956574
	add eax, r15d
	imul rax, rax, 185
	cmp byte ptr [rax + rbx + 396], 0
	je .Ld4af2
	mov ecx, 2334953135
.Ld4af2:
	lea r8, [rax + rbx + 212]
	mov edi, 8
	mov esi, 5
	xor edx, edx
	lea r9, [rbp - 128]
	call add_player_list_row
	cmp r13d, 8
	ja .Ld4b5e
	mov eax, dword ptr [rip + chat_message_count_v1003]
	inc r13d
	dec r15d
	cmp r13d, eax
	jb .Ld4880
	jmp .Ld4b5e
.Ld4b2c:
	cmp dword ptr [rip + online_session_status_v1003], 2
	lea rax, [rip + aNoMessagesYet]
	lea r8, [rip + aNotInASession]
	mov edi, 8
	mov esi, 5
	mov ecx, 3049956574
	cmove r8, rax
	xor edx, edx
	xor r9d, r9d
	call add_player_list_row
.Ld4b5e:
	movzx eax, byte ptr [rip + realtime_session_state_v1003]
	xor r15d, r15d
	test al, al
	je .Ld4c8b
	lea r12, [rip + clock_sample_table_v1003]
	xor r13d, r13d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Ld4b80:
	cmp byte ptr [r13 + r12 + 371976], al
	je .Ld4b9c
	add r13, 40
	cmp r13, 2560
	jne .Ld4b80
	jmp .Ld4c8b
.Ld4b9c:
	cmp byte ptr [r13 + r12 + 371979], 0
	lea r15, [r13 + r12 + 371976]
	je .Ld4c8b
	cmp dword ptr [rip + online_session_status_v1003], 2
	jne .Ld4d53
	cmp dword ptr [rip + clock_sample_table_v1003], 0
	je .Ld4d53
	movzx eax, byte ptr [r13 + r12 + 371977]
	lea r9, [rip + aOn]
	lea r8, [rip + aOff]
	mov edi, 9
	mov edx, 22
	mov ecx, 320359723
	mov ebx, eax
	shr bl, 4
	and bl, 3
	test al, 2
	cmove r9, r8
	lea r8, [rip + aPassiveMode]
	xor esi, esi
	call add_player_list_row
	mov r14b, 1
	cmp bl, 3
	jne .Ld4cd6
	movzx ecx, byte ptr [r13 + r12 + 371978]
	lea rbx, [rbp - 128]
	lea rdx, [rip + aU]
	mov esi, 44
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	lea r8, [rip + aTeam]
	mov edi, 9
	xor esi, esi
	mov edx, 23
	mov ecx, 3715918249
	mov r9, rbx
	call add_player_list_row
	lea r8, [rip + aServerRule]
	lea r9, [rip + aTeams_0]
	mov edi, 9
	mov esi, 5
	xor edx, edx
	mov ecx, 399400416
	call add_player_list_row
	mov r12b, 1
	jmp .Ld4d30
.Ld4c8b:
	cmp dword ptr [rip + online_session_status_v1003], 2
	jne .Ld4d53
	cmp dword ptr [rip + clock_sample_table_v1003], 0
	je .Ld4d53
	movzx ebx, byte ptr [rip + realtime_room_flags_v1003]
	lea r8, [rip + aPassiveMode]
	lea r9, [rip + aOff]
	mov edi, 9
	xor esi, esi
	mov edx, 22
	mov ecx, 320359723
	xor r14d, r14d
	call add_player_list_row
	and bl, 3
.Ld4cd6:
	lea r8, [rip + aTeam]
	lea r9, [rip + aNoTeamsHere]
	mov edi, 9
	mov esi, 5
	xor edx, edx
	mov ecx, 3715918249
	xor r12d, r12d
	call add_player_list_row
	movzx eax, bl
	lea rcx, [rip + online_client_data_b4be5c]
	lea r8, [rip + aServerRule]
	mov edi, 9
	mov esi, 5
	xor edx, edx
	movsxd r9, dword ptr [rcx + 4*rax]
	add r9, rcx
	mov ecx, 399400416
	call add_player_list_row
	test r14b, r14b
	je .Ld4d78
.Ld4d30:
	movzx eax, byte ptr [r15 + 1]
	test al, 8
	jne .Ld4d84
	test al, 2
	jne .Ld4d8d
	test al, 1
	lea rdx, [rip + aPvpOff]
	lea rcx, [rip + aPvpOn]
	cmove rcx, rdx
	jmp .Ld4d94
.Ld4d53:
	lea r8, [rip + aNotInASession]
	mov edi, 9
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	xor r9d, r9d
	call add_player_list_row
	jmp .Ld5363
.Ld4d78:
	lea rbx, [rip + aNotAvailableYe]
	jmp .Ld4e5c
.Ld4d84:
	lea rcx, [rip + aLeavingPassive]
	jmp .Ld4d94
.Ld4d8d:
	lea rcx, [rip + aPassive]
.Ld4d94:
	movzx edi, byte ptr [rcx]
	test dil, dil
	je .Ld4dd2
	lea rsi, [rcx + 1]
	mov edx, 2166136261
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld4db0:
	movzx edi, dil
	xor edi, edx
	imul edx, edi, 16777619
	movzx edi, byte ptr [rsi]
	inc rsi
	test dil, dil
	jne .Ld4db0
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	je .Ld4de0
	jmp .Ld4dfa
.Ld4dd2:
	mov edx, 2166136261
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	jne .Ld4dfa
.Ld4de0:
	mov r8d, dword ptr [rip + notice_record_v1003]
	lea esi, [r8 - 131072]
	cmp esi, 4294836225
	jae .Ld4edd
.Ld4dfa:
	test al, 4
	lea rbx, [rbp - 128]
	lea rax, [rip + byte_a816a4]
	lea r8, [rip + aLocked]
	lea rdx, [rip + aSS_3]
	mov esi, 44
	mov r14d, 44
	cmove r8, rax
	mov rdi, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	test r12b, r12b
	je .Ld4e5c
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	movzx ecx, byte ptr [r15 + 2]
	sub r14, rax
	lea rdi, [rbp + rax - 128]
	lea rdx, [rip + aTeamU]
	xor eax, eax
	mov rsi, r14
	call qword ptr [rip + snprintf_ptr]
.Ld4e5c:
	lea r8, [rip + aMyPvpState]
	mov edi, 9
	mov esi, 5
	xor edx, edx
	mov ecx, 3234893237
	mov r9, rbx
	call add_player_list_row
	lea r8, [rip + aAskTheServer]
	mov edi, 9
	xor esi, esi
	mov edx, 24
	mov ecx, 1097807148
	xor r9d, r9d
	call add_player_list_row
	movzx ecx, byte ptr [rip + online_status_text_v1003]
	movzx eax, byte ptr [rip + data_4497836]
	mov edx, ecx
	or dl, al
	je .Ld4fdf
	test cl, cl
	je .Ld4ec4
	lea r9, [rip + online_status_text_v1003]
	jmp .Ld4f89
.Ld4ec4:
	cmp al, 11
	jne .Ld4f3f
	cmp byte ptr [rip + data_4497856], 3
	jne .Ld4f3f
	lea r9, [rip + aJoinTheGoodfee]
	jmp .Ld4f89
.Ld4edd:
	xor edi, edi
	lea rsi, [rip + notice_record_v1003]
	jmp .Ld4f04
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld4ef0:
	mov edi, r9d
	mov r9d, r8d
	inc edi
.Ld4ef8:
	mov r8d, r9d
	cmp edi, r9d
	jae .Ld4dfa
.Ld4f04:
	lea r9d, [r8 + rdi]
	shr r9d
	lea r10d, [8*r9]
	cmp dword ptr [r10 + rsi + 8], edx
	jb .Ld4ef0
	ja .Ld4ef8
	mov edx, dword ptr [r10 + rsi + 12]
	cmp rdx, 1048574
	ja .Ld4dfa
	cmp byte ptr [rdx + rsi], 0
	lea rdi, [rsi + rdx]
	cmovne rcx, rdi
	jmp .Ld4dfa
.Ld4f3f:
	cmp al, 3
	jne .Ld4f6d
	cmp dword ptr [rip + last_online_menu_command_v1003], 7
	jne .Ld4f6d
	lea r9, [rip + aAllPublicSessi]
	jmp .Ld4f89
.Ld4f55:
	lea r9, [rip + aConnectionLost]
	jmp .Ld36a4
.Ld4f61:
	lea r9, [rip + aConnectionLost]
	jmp .Ld38a4
.Ld4f6d:
	lea ecx, [rax - 1]
	xor edx, edx
	movzx eax, al
	cmp cl, 23
	lea rcx, [rip + online_client_pointer_a3a390]
	cmovae eax, edx
	movzx eax, al
	mov r9, qword ptr [rcx + 8*rax]
.Ld4f89:
	lea r8, [rip + aMessage]
	mov edi, 9
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	call add_player_list_row
	cmp byte ptr [rip + online_status_text_v1003], 0
	je .Ld4fdf
	movzx eax, byte ptr [rip + has_player_list_header_v1003]
	test rax, rax
	je .Ld4fdf
	mov edx, 4294967295
	movzx ecx, byte ptr [rip + online_status_revision_v1003]
	add eax, edx
	lea rdx, [rip + player_list_rows_v1003]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov byte ptr [rax + rdx + 48458], cl
.Ld4fdf:
	lea r8, [rip + aPlayers]
	mov edi, 9
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_player_list_row
	movzx eax, byte ptr [rip + realtime_session_state_v1003]
	lea rbx, [rip + clock_sample_table_v1003]
	lea r15, [rbp - 128]
	lea r12, [rip + notice_record_v1003]
	xor r14d, r14d
	jmp .Ld5054
.Ld501a:
	mov word ptr [rbp - 128], 63
.Ld5020:
	mov edi, 9
	mov esi, 5
	xor edx, edx
	mov ecx, 3715918249
	lea r8, [rbp - 176]
	mov r9, r15
	call add_player_list_row
	movzx eax, byte ptr [rip + realtime_session_state_v1003]
.Ld5047:
	inc r14
	cmp r14, 64
	je .Ld5299
.Ld5054:
	lea rcx, [r14 + 4*r14]
	movzx edx, byte ptr [rbx + 8*rcx + 371976]
	test dl, dl
	je .Ld5047
	cmp dl, al
	je .Ld5047
	lea r13, [rbx + 8*rcx + 371976]
	mov esi, 44
	lea rdi, [rbp - 176]
	lea rdx, [rip + aS]
	xor eax, eax
	lea rcx, [r13 + 16]
	call qword ptr [rip + snprintf_ptr]
	cmp byte ptr [r13 + 3], 0
	je .Ld501a
	movzx eax, byte ptr [r13 + 1]
	mov ecx, eax
	not cl
	test cl, 48
	jne .Ld5115
	lea rcx, [rip + aLeavingPassive]
	test al, 8
	jne .Ld50ce
	lea rcx, [rip + aPassive]
	test al, 2
	jne .Ld50ce
	test al, 1
	lea rcx, [rip + aPvpOn]
	lea rdx, [rip + aPvpOff]
	cmove rcx, rdx
.Ld50ce:
	movzx esi, byte ptr [rcx]
	test sil, sil
	je .Ld5172
	lea rdx, [rcx + 1]
	mov eax, 2166136261
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld50f0:
	movzx esi, sil
	xor esi, eax
	imul eax, esi, 16777619
	movzx esi, byte ptr [rdx]
	inc rdx
	test sil, sil
	jne .Ld50f0
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	je .Ld5180
	.byte 0xe9,0x7f,0x00,0x00,0x00
.Ld5115:
	lea rcx, [rip + aLeavingPassive]
	test al, 8
	jne .Ld513f
	lea rcx, [rip + aPassive]
	test al, 2
	jne .Ld513f
	test al, 1
	lea rcx, [rip + aPvpOn]
	lea rdx, [rip + aPvpOff]
	cmove rcx, rdx
.Ld513f:
	movzx esi, byte ptr [rcx]
	test sil, sil
	je .Ld51b5
	lea rdx, [rcx + 1]
	mov eax, 2166136261
.Ld5150:
	movzx esi, sil
	xor esi, eax
	imul eax, esi, 16777619
	movzx esi, byte ptr [rdx]
	inc rdx
	test sil, sil
	jne .Ld5150
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	je .Ld51c3
	jmp .Ld51d7
.Ld5172:
	mov eax, 2166136261
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	jne .Ld5194
.Ld5180:
	mov esi, dword ptr [rip + notice_record_v1003]
	lea edx, [rsi - 131072]
	cmp edx, 4294836225
	jae .Ld51f3
.Ld5194:
	movzx r8d, byte ptr [r13 + 2]
	mov esi, 44
	mov rdi, r15
	lea rdx, [rip + aSTeamU]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	jmp .Ld5020
.Ld51b5:
	mov eax, 2166136261
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	jne .Ld51d7
.Ld51c3:
	mov esi, dword ptr [rip + notice_record_v1003]
	lea edx, [rsi - 131072]
	cmp edx, 4294836225
	jae .Ld5245
.Ld51d7:
	mov esi, 44
	mov rdi, r15
	lea rdx, [rip + aS]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	jmp .Ld5020
.Ld51f3:
	xor edx, edx
	jmp .Ld520c
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld5200:
	mov edx, edi
	mov edi, esi
	inc edx
.Ld5206:
	mov esi, edi
	cmp edx, edi
	jae .Ld5194
.Ld520c:
	lea edi, [rsi + rdx]
	shr edi
	lea r8d, [8*rdi]
	cmp dword ptr [r8 + r12 + 8], eax
	jb .Ld5200
	ja .Ld5206
	mov eax, dword ptr [r8 + r12 + 12]
	cmp rax, 1048574
	ja .Ld5194
	cmp byte ptr [rax + r12], 0
	lea rdx, [r12 + rax]
	cmovne rcx, rdx
	jmp .Ld5194
.Ld5245:
	xor edx, edx
	jmp .Ld5260
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Ld5250:
	mov edx, edi
	mov edi, esi
	inc edx
.Ld5256:
	mov esi, edi
	cmp edx, edi
	jae .Ld51d7
.Ld5260:
	lea edi, [rsi + rdx]
	shr edi
	lea r8d, [8*rdi]
	cmp dword ptr [r8 + r12 + 8], eax
	jb .Ld5250
	ja .Ld5256
	mov eax, dword ptr [r8 + r12 + 12]
	cmp rax, 1048574
	ja .Ld51d7
	cmp byte ptr [rax + r12], 0
	lea rdx, [r12 + rax]
	cmovne rcx, rdx
	jmp .Ld51d7
.Ld5299:
	lea r8, [rip + aServerReplies]
	mov edi, 9
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_player_list_row
	mov ecx, dword ptr [rip + realtime_event_stage_v1003]
	mov eax, 3
	cmp ecx, 4
	cmovge eax, ecx
	lea edx, [rax - 3]
	cmp edx, ecx
	jge .Ld5363
	mov r13d, eax
	lea r15, [rip + byte_a816a4]
	lea r14, [rip + a29sS]
	lea r12, [rbp - 176]
	imul rax, r13, 201
	add r13, -3
	lea rbx, [rax + rbx + 599271]
	nop dword ptr [rax]
.Ld5300:
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	cmp rax, 30
	mov r8, r15
	lea rax, [rip + text_a87ea2]
	mov esi, 44
	mov rdi, r12
	mov rdx, r14
	mov rcx, rbx
	cmovae r8, rax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov edi, 9
	mov esi, 5
	xor edx, edx
	mov ecx, 3049956574
	mov r8, r12
	xor r9d, r9d
	call add_player_list_row
	movsxd rax, dword ptr [rip + realtime_event_stage_v1003]
	inc r13
	add rbx, 201
	cmp r13, rax
	jl .Ld5300
.Ld5363:
	cmp dword ptr [rip + online_session_status_v1003], 2
	lea r13, [rip + aOff]
	jne .Ld55fc
	cmp dword ptr [rip + clock_sample_table_v1003], 0
	je .Ld55fc
	movzx eax, byte ptr [rip + realtime_session_state_v1003]
	xor r9d, r9d
	lea r11, [rip + clock_sample_table_v1003]
	xor ecx, ecx
	mov r10d, eax
	jmp .Ld53ae
.Ld539c:
	xor edx, edx
.Ld539e:
	inc r9d
	mov byte ptr [rbp + rdx - 128], cl
.Ld53a5:
	inc rcx
	cmp rcx, 64
	je .Ld5407
.Ld53ae:
	lea rdx, [rcx + 4*rcx]
	movzx edx, byte ptr [r11 + 8*rdx + 371976]
	test dl, dl
	je .Ld53a5
	movzx esi, r10b
	movzx edi, dl
	cmp dl, sil
	cmovae edi, esi
	mov r10d, edi
	cmp dl, al
	je .Ld53a5
	test r9d, r9d
	je .Ld539c
	movsxd rsi, r9d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Ld53e0:
	movzx edi, byte ptr [rbp + rsi - 129]
	lea r8, [rdi + 4*rdi]
	cmp byte ptr [r11 + 8*r8 + 371976], dl
	jbe .Ld5402
	mov byte ptr [rbp + rsi - 128], dil
	dec rsi
	jne .Ld53e0
	xor esi, esi
.Ld5402:
	movsxd rdx, esi
	jmp .Ld539e
.Ld5407:
	mov qword ptr [rbp - 48], r9
	test r9d, r9d
	jle .Ld54d8
	mov eax, dword ptr [rbp - 48]
	xor r12d, r12d
	mov qword ptr [rbp - 56], rax
	jmp .Ld5437
.Ld5420:
	inc r12
	mov r10d, r15d
	lea r11, [rip + clock_sample_table_v1003]
	cmp qword ptr [rbp - 56], r12
	je .Ld54d8
.Ld5437:
	movzx ebx, byte ptr [rbp + r12 - 128]
	lea r9, [rip + aHost_0]
	mov r15d, r10d
	mov r14d, 3715918249
	mov ecx, 399400416
	lea r13, [rbx + 4*rbx]
	movzx eax, byte ptr [r11 + 8*r13 + 371976]
	cmp al, r10b
	cmove r14d, ecx
	je .Ld5485
	movzx edi, al
	lea rsi, [rbp - 176]
	call format_player_distance_d7110
	lea r11, [rip + clock_sample_table_v1003]
	lea r9, [rbp - 176]
.Ld5485:
	lea r8, [r11 + 8*r13 + 371992]
	mov edi, 10
	mov esi, 1
	mov edx, 11
	mov ecx, r14d
	call add_player_list_row
	movzx eax, byte ptr [rip + online_client_byte_51edc8e]
	test rax, rax
	je .Ld5420
	mov ecx, 4294967295
	inc bl
	add eax, ecx
	lea rcx, [rip + player_list_rows_v1003]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov byte ptr [rax + rcx + 53835], bl
	jmp .Ld5420
.Ld54d8:
	movzx ebx, byte ptr [rip + notice_setting_byte_v1003]
	mov rsi, qword ptr [rbp - 48]
	test esi, esi
	lea eax, [rbx - 1]
	setne cl
	cmp eax, 64
	setb dl
	test cl, dl
	je .Ld55d7
	mov eax, eax
	lea r13, [rip + aOff]
	lea rcx, [rax + 4*rax]
	movzx eax, byte ptr [r11 + 8*rcx + 371976]
	test al, al
	je .Ld55e2
	cmp al, byte ptr [rip + realtime_session_state_v1003]
	je .Ld55e2
	lea r12, [r11 + 8*rcx + 371976]
	movzx ecx, byte ptr [rip + online_page_notice_kind_v1003]
	test rcx, rcx
	je .Ld5551
	lea r15, [rip + online_client_data_4f89d08]
	.byte 0x66,0x90
.Ld5540:
	cmp byte ptr [r15], al
	je .Ld5554
	add r15, 168
	dec rcx
	jne .Ld5540
.Ld5551:
	xor r15d, r15d
.Ld5554:
	lea r8, [r12 + 16]
	mov edi, 11
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_player_list_row
	movzx edi, byte ptr [r12]
	lea r12, [rbp - 176]
	lea r14d, [rbx + 63]
	mov rsi, r12
	call format_player_distance_d7110
	lea r8, [rip + aTeleportToThem]
	mov edi, 11
	xor esi, esi
	mov edx, r14d
	mov ecx, 3384586826
	mov r9, r12
	call add_player_list_row
	test r15, r15
	je .Ld5696
	cmp byte ptr [r15 + 15], 0
	je .Ld5696
	lea edx, [rbx + 127]
	lea r8, [rip + aGetIntoTheirCa]
	mov edi, 11
	xor esi, esi
	mov ecx, 2475073858
	xor r9d, r9d
	jmp .Ld56b5
.Ld55d7:
	lea r13, [rip + aOff]
	test esi, esi
	je .Ld55fc
.Ld55e2:
	lea r8, [rip + aTheyLeft]
	mov edi, 11
	mov esi, 5
	xor edx, edx
	mov ecx, 3715918249
	jmp .Ld5633
.Ld55fc:
	lea rbx, [rip + aNoOtherPlayers]
	mov edi, 11
	mov esi, 5
	xor edx, edx
	mov ecx, 3715918249
	xor r9d, r9d
	mov r8, rbx
	call add_player_list_row
	mov edi, 10
	mov esi, 5
	xor edx, edx
	mov ecx, 3715918249
	mov r8, rbx
.Ld5633:
	xor r9d, r9d
	call add_player_list_row
	movzx ecx, byte ptr [rip + online_status_text_v1003]
	movzx eax, byte ptr [rip + data_4497836]
	lea r15, [rip + aOn]
	mov edx, ecx
	or dl, al
	je .Ld574c
	test cl, cl
	je .Ld566a
	lea r9, [rip + online_status_text_v1003]
	jmp .Ld56f6
.Ld566a:
	cmp al, 11
	jne .Ld5680
	cmp byte ptr [rip + data_4497856], 3
	jne .Ld5680
	lea r9, [rip + aJoinTheGoodfee]
	jmp .Ld56f6
.Ld5680:
	cmp al, 3
	jne .Ld56da
	cmp dword ptr [rip + last_online_menu_command_v1003], 7
	jne .Ld56da
	lea r9, [rip + aAllPublicSessi]
	jmp .Ld56f6
.Ld5696:
	lea r8, [rip + aGetIntoTheirCa]
	lea r9, [rip + aNotInACar]
	mov edi, 11
	mov esi, 5
	xor edx, edx
	mov ecx, 320359723
.Ld56b5:
	call add_player_list_row
	add ebx, 191
	lea r8, [rip + aSetAWaypointTo]
	mov edi, 11
	xor esi, esi
	mov ecx, 399400416
	mov edx, ebx
	jmp .Ld5633
.Ld56da:
	lea ecx, [rax - 1]
	xor edx, edx
	movzx eax, al
	cmp cl, 23
	lea rcx, [rip + online_client_pointer_a3a390]
	cmovae eax, edx
	movzx eax, al
	mov r9, qword ptr [rcx + 8*rax]
.Ld56f6:
	lea r8, [rip + aMessage]
	mov edi, 11
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	call add_player_list_row
	cmp byte ptr [rip + online_status_text_v1003], 0
	je .Ld574c
	movzx eax, byte ptr [rip + online_client_byte_51edc8f]
	test rax, rax
	je .Ld574c
	mov edx, 4294967295
	movzx ecx, byte ptr [rip + online_status_revision_v1003]
	add eax, edx
	lea rdx, [rip + player_list_rows_v1003]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov byte ptr [rax + rdx + 59210], cl
.Ld574c:
	lea r8, [rip + aSpectate]
	lea r9, [rip + aAdminsOnly]
	mov edi, 10
	mov esi, 5
	xor edx, edx
	mov ecx, 320359723
	call add_player_list_row
	cmp dword ptr [rip + realtime_notification_count_v1003], 0
	je .Ld57e8
	movzx eax, word ptr [rip + realtime_session_seconds_v1003]
	lea r9, [rip + aHostOnly]
	imul ecx, eax, 34953
	shr ecx, 21
	imul edx, ecx, 60
	sub eax, edx
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	movzx r8d, ax
	jne .Ld57b9
	mov esi, dword ptr [rip + notice_record_v1003]
	lea eax, [rsi - 131072]
	cmp eax, 4294836225
	jae .Ld5a45
.Ld57b9:
	lea rbx, [rbp - 128]
	lea rdx, [rip + a02u02uS]
	mov esi, 44
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	cmp dword ptr [rip + realtime_notification_count_v1003], 0
	lea r9, [rip + aHostOnly_0]
	cmovne r9, rbx
	jmp .Ld57ef
.Ld57e8:
	lea r9, [rip + aHostOnly_0]
.Ld57ef:
	lea r8, [rip + aTimeOfDay]
	mov edi, 12
	mov esi, 5
	xor edx, edx
	mov ecx, 4239529510
	call add_player_list_row
	lea r14, [rip + aHostOnly_0]
	lea r8, [rip + aWeather]
	mov edi, 12
	mov esi, 5
	xor edx, edx
	mov ecx, 1097807148
	mov r9, r14
	call add_player_list_row
	lea r8, [rip + aFreezeTime]
	mov edi, 12
	mov esi, 5
	xor edx, edx
	mov ecx, 4239529510
	mov r9, r14
	call add_player_list_row
	cmp byte ptr [rip + online_client_data_4ef625b], 0
	cmove r15, r13
	movzx ecx, byte ptr [r15]
	test cl, cl
	je .Ld5887
	lea rax, [r15 + 1]
	mov edx, 2166136261
	nop
.Ld5870:
	movzx ecx, cl
	xor ecx, edx
	imul edx, ecx, 16777619
	movzx ecx, byte ptr [rax]
	inc rax
	test cl, cl
	jne .Ld5870
	jmp .Ld588c
.Ld5887:
	mov edx, 2166136261
.Ld588c:
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	lea r8, [rip + aHostOnly]
	jne .Ld58b3
	mov ecx, dword ptr [rip + notice_record_v1003]
	lea eax, [rcx - 131072]
	cmp eax, 4294836225
	jae .Ld596b
.Ld58b3:
	lea r12, [rbp - 128]
	lea rdx, [rip + aSS_8]
	mov esi, 44
	mov rcx, r15
	xor eax, eax
	xor ebx, ebx
	mov rdi, r12
	call qword ptr [rip + snprintf_ptr]
	cmp dword ptr [rip + clock_sample_table_v1003], 0
	mov r9, r12
	lea r8, [rip + aTraffic]
	mov edi, 12
	mov esi, 5
	mov ecx, 2475073858
	cmove r9, r14
	cmp dword ptr [rip + online_session_status_v1003], 2
	cmovne r9, r14
	xor edx, edx
	call add_player_list_row
	cmp dword ptr [rip + clock_sample_table_v1003], 0
	lea r8, [rip + aPeopleOnFoot]
	mov edi, 12
	mov esi, 5
	mov ecx, 3234893237
	cmove r12, r14
	cmp dword ptr [rip + online_session_status_v1003], 2
	cmovne r12, r14
	xor edx, edx
	mov r9, r12
	call add_player_list_row
	movzx ecx, byte ptr [rip + online_status_text_v1003]
	movzx eax, byte ptr [rip + data_4497836]
	mov edx, ecx
	or dl, al
	je .Ld5b36
	test cl, cl
	je .Ld5a2c
	lea r9, [rip + online_status_text_v1003]
	jmp .Ld5ae0
.Ld596b:
	xor esi, esi
	lea rax, [rip + notice_record_v1003]
	mov r9d, ecx
	jmp .Ld598e
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Ld5980:
	mov esi, edi
	mov edi, r9d
	inc esi
.Ld5987:
	mov r9d, edi
	cmp esi, edi
	jae .Ld59bf
.Ld598e:
	lea edi, [r9 + rsi]
	shr edi
	lea r10d, [8*rdi]
	cmp dword ptr [r10 + rax + 8], edx
	jb .Ld5980
	ja .Ld5987
	mov edx, dword ptr [r10 + rax + 12]
	cmp rdx, 1048574
	ja .Ld59bf
	cmp byte ptr [rdx + rax], 0
	lea rsi, [rax + rdx]
	cmovne r15, rsi
.Ld59bf:
	xor edx, edx
	jmp .Ld59e0
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld59d0:
	mov edx, esi
	mov esi, ecx
	inc edx
.Ld59d6:
	mov ecx, esi
	cmp edx, esi
	jae .Ld58b3
.Ld59e0:
	lea esi, [rcx + rdx]
	shr esi
	lea edi, [8*rsi]
	mov r9d, dword ptr [rdi + rax + 8]
	cmp r9d, 1416790286
	jbe .Ld59d0
	cmp r9d, 1416790287
	jne .Ld59d6
	mov ecx, dword ptr [rdi + rax + 12]
	cmp rcx, 1048574
	ja .Ld58b3
	cmp byte ptr [rcx + rax], 0
	lea rdx, [rax + rcx]
	lea r8, [rip + aHostOnly]
	cmovne r8, rdx
	jmp .Ld58b3
.Ld5a2c:
	cmp al, 11
	jne .Ld5aae
	cmp byte ptr [rip + data_4497856], 3
	jne .Ld5aae
	lea r9, [rip + aJoinTheGoodfee]
	jmp .Ld5ae0
.Ld5a45:
	xor edx, edx
	lea rax, [rip + notice_record_v1003]
	jmp .Ld5a60
.Ld5a50:
	mov edx, edi
	mov edi, esi
	inc edx
.Ld5a56:
	mov esi, edi
	cmp edx, edi
	jae .Ld57b9
.Ld5a60:
	lea edi, [rsi + rdx]
	shr edi
	lea r10d, [8*rdi]
	mov r11d, dword ptr [r10 + rax + 8]
	cmp r11d, 1416790286
	jbe .Ld5a50
	cmp r11d, 1416790287
	jne .Ld5a56
	mov edx, dword ptr [r10 + rax + 12]
	cmp rdx, 1048574
	ja .Ld57b9
	cmp byte ptr [rdx + rax], 0
	lea rsi, [rax + rdx]
	lea r9, [rip + aHostOnly]
	cmovne r9, rsi
	jmp .Ld57b9
.Ld5aae:
	cmp al, 3
	jne .Ld5ac4
	cmp dword ptr [rip + last_online_menu_command_v1003], 7
	jne .Ld5ac4
	lea r9, [rip + aAllPublicSessi]
	jmp .Ld5ae0
.Ld5ac4:
	lea ecx, [rax - 1]
	xor edx, edx
	movzx eax, al
	cmp cl, 23
	lea rcx, [rip + online_client_pointer_a3a390]
	cmovae eax, edx
	movzx eax, al
	mov r9, qword ptr [rcx + 8*rax]
.Ld5ae0:
	lea r8, [rip + aMessage]
	mov edi, 13
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	call add_player_list_row
	cmp byte ptr [rip + online_status_text_v1003], 0
	je .Ld5b36
	movzx eax, byte ptr [rip + online_client_byte_51edc91]
	test rax, rax
	je .Ld5b36
	mov edx, 4294967295
	movzx ecx, byte ptr [rip + online_status_revision_v1003]
	add eax, edx
	lea rdx, [rip + player_list_rows_v1003]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov byte ptr [rax + rdx + 69962], cl
.Ld5b36:
	cmp dword ptr [rip + online_session_status_v1003], 2
	jne .Ld5fbb
	cmp dword ptr [rip + clock_sample_table_v1003], 0
	je .Ld5fbb
	movzx eax, byte ptr [rip + realtime_player_table_v1003]
	movzx ecx, byte ptr [rip + online_client_byte_4f50f80]
	movzx edx, byte ptr [rip + online_client_byte_4f50fa8]
	movzx esi, byte ptr [rip + online_client_byte_4f50fd0]
	movzx edi, byte ptr [rip + online_client_byte_4f50ff8]
	movzx r8d, byte ptr [rip + online_client_byte_4f51020]
	movzx r9d, byte ptr [rip + online_client_byte_4f51048]
	movzx r10d, byte ptr [rip + online_client_byte_4f51070]
	vpbroadcastb xmm0, byte ptr [rip + realtime_session_state_v1003]
	vpxor xmm3, xmm3, xmm3
	vmovd xmm1, eax
	movzx eax, byte ptr [rip + online_client_byte_4f51098]
	vpinsrb xmm1, xmm1, ecx, 1
	movzx ecx, byte ptr [rip + online_client_byte_4f510c0]
	vpinsrb xmm1, xmm1, edx, 2
	vmovd xmm2, eax
	movzx edx, byte ptr [rip + online_client_byte_4f510e8]
	movzx eax, byte ptr [rip + online_client_byte_4f511d8]
	vpinsrb xmm1, xmm1, esi, 3
	movzx esi, byte ptr [rip + online_client_byte_4f51110]
	vpinsrb xmm1, xmm1, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_4f51138]
	vpinsrb xmm1, xmm1, r8d, 5
	vpinsrb xmm2, xmm2, ecx, 1
	movzx r8d, byte ptr [rip + online_client_byte_4f51160]
	movzx ecx, byte ptr [rip + online_client_byte_4f51200]
	vpinsrb xmm1, xmm1, r9d, 6
	vpinsrb xmm2, xmm2, edx, 2
	movzx r9d, byte ptr [rip + online_client_byte_4f51188]
	movzx edx, byte ptr [rip + online_client_byte_4f51228]
	vpinsrb xmm2, xmm2, esi, 3
	vpinsrb xmm1, xmm1, r10d, 7
	movzx r10d, byte ptr [rip + online_client_byte_4f511b0]
	movzx esi, byte ptr [rip + online_client_byte_4f51250]
	vpinsrb xmm2, xmm2, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_4f51278]
	vpinsrb xmm2, xmm2, r8d, 5
	movzx r8d, byte ptr [rip + online_client_byte_4f512a0]
	vpinsrb xmm2, xmm2, r9d, 6
	movzx r9d, byte ptr [rip + online_client_byte_4f512c8]
	vpinsrb xmm4, xmm2, r10d, 7
	vmovd xmm2, eax
	movzx r10d, byte ptr [rip + online_client_byte_4f512f0]
	movzx eax, byte ptr [rip + online_client_byte_4f51318]
	vpcmpeqb xmm7, xmm4, xmm3
	vpcmpeqb xmm4, xmm4, xmm0
	vpor xmm4, xmm7, xmm4
	vpinsrb xmm2, xmm2, ecx, 1
	movzx ecx, byte ptr [rip + online_client_byte_4f51340]
	vpinsrb xmm2, xmm2, edx, 2
	movzx edx, byte ptr [rip + online_client_byte_4f51368]
	vpinsrb xmm2, xmm2, esi, 3
	movzx esi, byte ptr [rip + online_client_byte_4f51390]
	vpinsrb xmm2, xmm2, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_4f513b8]
	vpinsrb xmm2, xmm2, r8d, 5
	movzx r8d, byte ptr [rip + online_client_byte_4f513e0]
	vpinsrb xmm2, xmm2, r9d, 6
	movzx r9d, byte ptr [rip + online_client_byte_4f51408]
	vpinsrb xmm5, xmm2, r10d, 7
	vmovd xmm2, eax
	movzx r10d, byte ptr [rip + online_client_byte_4f51430]
	movzx eax, byte ptr [rip + online_client_byte_4f51458]
	vpcmpeqb xmm8, xmm5, xmm3
	vpcmpeqb xmm5, xmm5, xmm0
	vpor xmm5, xmm8, xmm5
	vpinsrb xmm2, xmm2, ecx, 1
	movzx ecx, byte ptr [rip + online_client_byte_4f51480]
	vpinsrb xmm2, xmm2, edx, 2
	movzx edx, byte ptr [rip + online_client_byte_4f514a8]
	vpinsrb xmm2, xmm2, esi, 3
	movzx esi, byte ptr [rip + online_client_byte_4f514d0]
	vpinsrb xmm2, xmm2, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_4f514f8]
	vpinsrb xmm2, xmm2, r8d, 5
	movzx r8d, byte ptr [rip + online_client_byte_4f51520]
	vpinsrb xmm2, xmm2, r9d, 6
	movzx r9d, byte ptr [rip + online_client_byte_4f51548]
	vpinsrb xmm6, xmm2, r10d, 7
	vpcmpeqb xmm2, xmm1, xmm3
	vpcmpeqb xmm1, xmm1, xmm0
	movzx r10d, byte ptr [rip + online_client_byte_4f51570]
	vpcmpeqb xmm9, xmm6, xmm3
	vpcmpeqb xmm6, xmm6, xmm0
	vpor xmm1, xmm2, xmm1
	vpcmpeqd xmm2, xmm2, xmm2
	vpor xmm6, xmm9, xmm6
	vpxor xmm1, xmm1, xmm2
	vpxor xmm4, xmm4, xmm2
	vpxor xmm5, xmm5, xmm2
	vpxor xmm8, xmm6, xmm2
	vpmovzxbd ymm6, xmm1
	vpbroadcastd ymm1, dword ptr [rip + int_aedf08]
	vpmovzxbd ymm4, xmm4
	vpmovzxbd ymm5, xmm5
	vpand ymm7, ymm4, ymm1
	vpmovzxbd ymm4, xmm8
	vmovd xmm8, eax
	movzx eax, byte ptr [rip + online_client_byte_4f51598]
	vpand ymm6, ymm6, ymm1
	vpand ymm5, ymm5, ymm1
	vpinsrb xmm8, xmm8, ecx, 1
	movzx ecx, byte ptr [rip + online_client_byte_4f515c0]
	vpinsrb xmm8, xmm8, edx, 2
	vmovd xmm9, eax
	movzx eax, byte ptr [rip + online_client_byte_4f516d8]
	movzx edx, byte ptr [rip + online_client_byte_4f515e8]
	vpand ymm4, ymm4, ymm1
	vpinsrb xmm8, xmm8, esi, 3
	movzx esi, byte ptr [rip + online_client_byte_4f51610]
	vpinsrb xmm8, xmm8, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_4f51638]
	vpinsrb xmm8, xmm8, r8d, 5
	vpinsrb xmm9, xmm9, ecx, 1
	movzx r8d, byte ptr [rip + online_client_byte_4f51660]
	movzx ecx, byte ptr [rip + online_client_byte_4f51700]
	vpinsrb xmm8, xmm8, r9d, 6
	vpinsrb xmm9, xmm9, edx, 2
	vmovd xmm10, eax
	movzx eax, byte ptr [rip + online_client_byte_4f51818]
	movzx r9d, byte ptr [rip + online_client_byte_4f51688]
	movzx edx, byte ptr [rip + online_client_byte_4f51728]
	vpinsrb xmm9, xmm9, esi, 3
	vpinsrb xmm8, xmm8, r10d, 7
	movzx r10d, byte ptr [rip + online_client_byte_4f516b0]
	movzx esi, byte ptr [rip + online_client_byte_4f51750]
	vpinsrb xmm9, xmm9, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_4f51778]
	vpcmpeqb xmm12, xmm8, xmm3
	vpcmpeqb xmm8, xmm8, xmm0
	vpinsrb xmm9, xmm9, r8d, 5
	vpinsrb xmm10, xmm10, ecx, 1
	movzx r8d, byte ptr [rip + online_client_byte_4f517a0]
	movzx ecx, byte ptr [rip + online_client_byte_4f51840]
	vpor xmm8, xmm12, xmm8
	vpinsrb xmm9, xmm9, r9d, 6
	vpinsrb xmm10, xmm10, edx, 2
	vmovd xmm11, eax
	movzx r9d, byte ptr [rip + online_client_byte_4f517c8]
	movzx edx, byte ptr [rip + online_client_byte_4f51868]
	vpinsrb xmm10, xmm10, esi, 3
	vpinsrb xmm9, xmm9, r10d, 7
	movzx r10d, byte ptr [rip + online_client_byte_4f517f0]
	movzx esi, byte ptr [rip + online_client_byte_4f51890]
	vpinsrb xmm10, xmm10, edi, 4
	movzx edi, byte ptr [rip + online_client_byte_4f518b8]
	vpcmpeqb xmm13, xmm9, xmm3
	vpcmpeqb xmm9, xmm9, xmm0
	vpinsrb xmm10, xmm10, r8d, 5
	vpinsrb xmm11, xmm11, ecx, 1
	movzx r8d, byte ptr [rip + online_client_byte_4f518e0]
	vpor xmm9, xmm13, xmm9
	vpinsrb xmm10, xmm10, r9d, 6
	vpinsrb xmm11, xmm11, edx, 2
	movzx r9d, byte ptr [rip + online_client_byte_4f51908]
	vpinsrb xmm10, xmm10, r10d, 7
	vpinsrb xmm11, xmm11, esi, 3
	movzx r10d, byte ptr [rip + online_client_byte_4f51930]
	vpinsrb xmm11, xmm11, edi, 4
	vpcmpeqb xmm14, xmm10, xmm3
	vpcmpeqb xmm10, xmm10, xmm0
	vpinsrb xmm11, xmm11, r8d, 5
	vpor xmm10, xmm14, xmm10
	vpinsrb xmm11, xmm11, r9d, 6
	vpinsrb xmm11, xmm11, r10d, 7
	vpcmpeqb xmm3, xmm11, xmm3
	vpcmpeqb xmm0, xmm11, xmm0
	vpor xmm0, xmm3, xmm0
	vpxor xmm3, xmm8, xmm2
	vpxor xmm8, xmm9, xmm2
	vpxor xmm9, xmm10, xmm2
	vpxor xmm0, xmm0, xmm2
	vpmovzxbd ymm2, xmm3
	vpmovzxbd ymm3, xmm8
	vpmovzxbd ymm0, xmm0
	vpand ymm2, ymm2, ymm1
	vpand ymm3, ymm3, ymm1
	vpaddd ymm2, ymm6, ymm2
	vpaddd ymm3, ymm7, ymm3
	vpand ymm0, ymm0, ymm1
	vpaddd ymm2, ymm3, ymm2
	vpmovzxbd ymm3, xmm9
	vpaddd ymm0, ymm4, ymm0
	vpand ymm3, ymm3, ymm1
	vpaddd ymm3, ymm5, ymm3
	vpaddd ymm2, ymm3, ymm2
	vpaddd ymm0, ymm0, ymm2
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd ebx, xmm0
	inc ebx
.Ld5fbb:
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	lea r8, [rip + aPlayers_0]
	jne .Ld5fe2
	mov edx, dword ptr [rip + notice_record_v1003]
	lea eax, [rdx - 131072]
	cmp eax, 4294836225
	jae .Ld6345
.Ld5fe2:
	lea r15, [rbp - 128]
	lea rdx, [rip + aDS]
	mov esi, 44
	mov ecx, ebx
	xor eax, eax
	mov rdi, r15
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	lea r8, [rip + aSession]
	mov edi, 13
	mov esi, 5
	xor edx, edx
	mov ecx, 3715918249
	mov r9, r15
	call add_player_list_row
	mov eax, dword ptr [rip + data_4ef6254]
	cmp eax, 2
	jne .Ld6081
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	lea rcx, [rip + aJoined_0]
	jne .Ld6054
	mov esi, dword ptr [rip + notice_record_v1003]
	lea eax, [rsi - 131072]
	cmp eax, 4294836225
	jae .Ld668e
.Ld6054:
	movzx r8d, byte ptr [rip + realtime_session_state_v1003]
	lea rdx, [rip + aSU]
	mov esi, 44
	mov rdi, r15
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov eax, dword ptr [rip + data_4ef6254]
	mov r9, r15
	cmp eax, 2
	je .Ld60ac
.Ld6081:
	cdqe
	imul rcx, rax, 1717986919
	mov rdx, rcx
	sar rcx, 33
	shr rdx, 63
	add ecx, edx
	lea ecx, [rcx + 4*rcx]
	sub eax, ecx
	lea rcx, [rip + online_client_data_b4be6c]
	cdqe
	movsxd r9, dword ptr [rcx + 4*rax]
	add r9, rcx
.Ld60ac:
	lea r8, [rip + aSync]
	mov edi, 13
	mov esi, 5
	xor edx, edx
	mov ecx, 1097807148
	call add_player_list_row
	cmp dword ptr [rip + is_realtime_room_active_v1003], 0
	lea r14, [rip + text_aa52dc]
	mov r9, r14
	je .Ld612e
	vmovsd xmm0, qword ptr [rip + realtime_traffic_totals_v1003]
	lea rdx, [rip + a1fMs]
	mov esi, 44
	mov rdi, r15
	mov al, 1
	.byte 0xc5,0xf8,0x14,0x05,0x53,0x02,0x9e,0x00
	vsubpd xmm0, xmm0, xmmword ptr [rip + block_ab58e0]
	vshufpd xmm1, xmm0, xmm0, 1
	vaddsd xmm0, xmm1, xmm0
	vdivsd xmm0, xmm0, qword ptr [rip + long_aeeea8]
	call qword ptr [rip + snprintf_ptr]
	cmp dword ptr [rip + is_realtime_room_active_v1003], 0
	lea r9, [rip + text_aa52dc]
	cmovne r9, r15
.Ld612e:
	lea r8, [rip + aRoundTrip]
	mov edi, 13
	mov esi, 5
	xor edx, edx
	mov ecx, 4239529510
	call add_player_list_row
	mov rcx, qword ptr [rip + realtime_event_totals_v1003]
	mov r8, qword ptr [rip + data_4f7ad58]
	mov r12, qword ptr [rip + snprintf_ptr]
	lea r15, [rip + aLluLlu]
	lea rbx, [rbp - 128]
	mov esi, 44
	xor eax, eax
	mov rdi, rbx
	mov rdx, r15
	call r12
	lea r8, [rip + aStatesSentSnap]
	mov edi, 13
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	mov r9, rbx
	call add_player_list_row
	mov rcx, qword ptr [rip + menu_event_totals_v1003]
	mov r8, qword ptr [rip + online_client_data_4f7ad90]
	mov esi, 44
	mov rdi, rbx
	mov rdx, r15
	xor eax, eax
	call r12
	lea r8, [rip + aEventsInOut]
	mov edi, 13
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	mov r9, rbx
	call add_player_list_row
	mov rcx, qword ptr [rip + realtime_stats_v1003]
	mov r8d, dword ptr [rip + realtime_dropped_event_count_v1003]
	mov r9d, dword ptr [rip + online_client_int_35f94f4]
	lea rdx, [rip + aLluUU]
	mov esi, 44
	mov rdi, rbx
	xor eax, eax
	call r12
	lea r8, [rip + aRejectedDroppe]
	mov edi, 13
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	mov r9, rbx
	call add_player_list_row
	mov rcx, qword ptr [rip + realtime_byte_totals_v1003]
	mov r8, qword ptr [rip + online_client_long_4f7ad80]
	mov esi, 44
	mov rdi, rbx
	mov rdx, r15
	xor eax, eax
	call r12
	lea r8, [rip + aShotsHitsDropp]
	mov edi, 13
	mov esi, 5
	xor edx, edx
	mov ecx, 2334953135
	mov r9, rbx
	call add_player_list_row
	cmp dword ptr [rip + realtime_timing_stats_v1003], 0
	mov r9, r14
	je .Ld62a9
	mov ecx, dword ptr [rip + online_client_data_4f8b22c]
	mov r8d, dword ptr [rip + online_client_data_4f8b230]
	mov r9d, dword ptr [rip + online_client_data_4f8b234]
	lea rdx, [rip + aUUUsUOver]
	mov esi, 44
	mov rdi, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cmp dword ptr [rip + realtime_timing_stats_v1003], 0
	lea r9, [rip + text_aa52dc]
	cmovne r9, rbx
.Ld62a9:
	lea r8, [rip + aTickAvgMax]
	mov edi, 13
	mov esi, 5
	xor edx, edx
	mov ecx, 4239529510
	call add_player_list_row
	cmp dword ptr [rip + has_realtime_warning_v1003], 0
	je .Ld63f6
	mov r8, qword ptr [rip + online_client_long_4f8b318]
	lea rsi, [rip + aAllOk]
	lea rcx, [rip + aModules]
	lea rax, [rip + aS]
	lea rdx, [rip + aS0x02llx]
	cmp r8, 1023
	cmove rcx, rsi
	cmove rdx, rax
	movzx edi, byte ptr [rcx]
	test dil, dil
	je .Ld63ac
	lea rsi, [rcx + 1]
	mov eax, 2166136261
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Ld6320:
	movzx edi, dil
	xor edi, eax
	imul eax, edi, 16777619
	movzx edi, byte ptr [rsi]
	inc rsi
	test dil, dil
	jne .Ld6320
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	je .Ld63ba
	jmp .Ld63d4
.Ld6345:
	xor ecx, ecx
	lea rax, [rip + notice_record_v1003]
	jmp .Ld6360
.Ld6350:
	mov ecx, esi
	mov esi, edx
	inc ecx
.Ld6356:
	mov edx, esi
	cmp ecx, esi
	jae .Ld5fe2
.Ld6360:
	lea esi, [rdx + rcx]
	shr esi
	lea edi, [8*rsi]
	mov r9d, dword ptr [rdi + rax + 8]
	cmp r9d, 2836311560
	jbe .Ld6350
	cmp r9d, 2836311561
	jne .Ld6356
	mov ecx, dword ptr [rdi + rax + 12]
	cmp rcx, 1048574
	ja .Ld5fe2
	cmp byte ptr [rcx + rax], 0
	lea rdx, [rax + rcx]
	lea r8, [rip + aPlayers_0]
	cmovne r8, rdx
	jmp .Ld5fe2
.Ld63ac:
	mov eax, 2166136261
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	jne .Ld63d4
.Ld63ba:
	mov r9d, dword ptr [rip + notice_record_v1003]
	lea esi, [r9 - 131072]
	cmp esi, 4294836225
	jae .Ld662c
.Ld63d4:
	mov esi, 44
	mov rdi, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cmp dword ptr [rip + has_realtime_warning_v1003], 0
	lea r14, [rip + text_aa52dc]
	cmovne r14, rbx
.Ld63f6:
	lea r8, [rip + aGameChecks]
	mov edi, 13
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	mov r9, r14
	call add_player_list_row
	mov eax, dword ptr [rip + is_position_display_enabled_v1003]
	movzx ecx, byte ptr [rip + has_own_position_v1003]
	test eax, eax
	setne dl
	test cl, cl
	setne sil
	and sil, dl
	cmp sil, 1
	jne .Ld6474
	vmovq xmm0, qword ptr [rip + own_position_xy_v1003]
	vmovq xmm1, qword ptr [rip + online_client_data_4f7a7f0]
	vmovq xmm2, qword ptr [rip + own_position_z_v1003]
	lea rdx, [rip + a1f1f1f]
	lea rdi, [rbp - 128]
	mov esi, 44
	mov al, 3
	call qword ptr [rip + snprintf_ptr]
	mov eax, dword ptr [rip + is_position_display_enabled_v1003]
	movzx ecx, byte ptr [rip + has_own_position_v1003]
.Ld6474:
	test cl, cl
	lea rcx, [rip + text_aa52dc]
	lea r8, [rip + aPosition]
	mov edi, 13
	mov esi, 5
	cmove rbx, rcx
	test eax, eax
	cmove rbx, rcx
	xor edx, edx
	mov ecx, 3234893237
	mov r9, rbx
	call add_player_list_row
	lea r8, [rip + aWriteALogSnaps]
	mov edi, 13
	xor esi, esi
	mov edx, 25
	mov ecx, 2077545428
	xor r9d, r9d
	call add_player_list_row
	lea r8, [rip + aSaveThisPositi]
	lea r9, [rip + aMainMenuTelepo]
	mov edi, 13
	mov esi, 5
	xor edx, edx
	mov ecx, 320359723
	call add_player_list_row
	lea r8, [rip + aVersions]
	mov edi, 2
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_player_list_row
	lea r8, [rip + aClientVersion]
	lea r9, [rip + a137]
	mov edi, 2
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	call add_player_list_row
	lea r8, [rip + aProtocol]
	lea r9, [rip + aSeraph9]
	mov edi, 2
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	call add_player_list_row
	lea r8, [rip + aLoaderVersion]
	lea r9, [rip + a20]
	mov edi, 2
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	call add_player_list_row
	lea rbx, [rbp - 176]
	mov rdi, rbx
	call read_menu_version_text_7ecb0
	lea r8, [rip + aLeonidaMenuVer]
	mov edi, 2
	mov esi, 5
	xor edx, edx
	mov ecx, 2077545428
	mov r9, rbx
	call add_player_list_row
	lea r8, [rip + aServer_0]
	mov edi, 2
	mov esi, 6
	xor edx, edx
	xor ecx, ecx
	xor r9d, r9d
	call add_player_list_row
	cmp dword ptr [rip + is_online_enabled_v1003], 0
	je .Ld6705
	cmp dword ptr [rip + is_online_key_missing_v1003], 0
	jne .Ld6705
	mov eax, dword ptr [rip + is_online_connected_v1003]
	cmp eax, 1
	je .Ld65f6
	cmp eax, 2
	jne .Ld6602
	lea r13, [rip + aOnline]
	jmp .Ld6705
.Ld65f6:
	lea r13, [rip + aContacting]
	jmp .Ld6705
.Ld6602:
	movzx eax, byte ptr [rip + data_4497836]
	cmp eax, 12
	ja .Ld66fe
	mov ecx, 4102
	bt ecx, eax
	jae .Ld66fe
	lea r13, [rip + aOffline]
	jmp .Ld6705
.Ld662c:
	xor edi, edi
	lea rsi, [rip + notice_record_v1003]
	jmp .Ld6654
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld6640:
	mov edi, r10d
	mov r10d, r9d
	inc edi
.Ld6648:
	mov r9d, r10d
	cmp edi, r10d
	jae .Ld63d4
.Ld6654:
	lea r10d, [r9 + rdi]
	shr r10d
	lea r11d, [8*r10]
	cmp dword ptr [r11 + rsi + 8], eax
	jb .Ld6640
	ja .Ld6648
	mov eax, dword ptr [r11 + rsi + 12]
	cmp rax, 1048574
	ja .Ld63d4
	cmp byte ptr [rax + rsi], 0
	lea rdi, [rsi + rax]
	cmovne rcx, rdi
	jmp .Ld63d4
.Ld668e:
	xor edx, edx
	lea rax, [rip + notice_record_v1003]
	jmp .Ld66b0
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Ld66a0:
	mov edx, edi
	mov edi, esi
	inc edx
.Ld66a6:
	mov esi, edi
	cmp edx, edi
	jae .Ld6054
.Ld66b0:
	lea edi, [rsi + rdx]
	shr edi
	lea r8d, [8*rdi]
	mov r9d, dword ptr [r8 + rax + 8]
	cmp r9d, 4176655983
	jbe .Ld66a0
	cmp r9d, 4176655984
	jne .Ld66a6
	mov edx, dword ptr [r8 + rax + 12]
	cmp rdx, 1048574
	ja .Ld6054
	cmp byte ptr [rdx + rax], 0
	lea rsi, [rax + rdx]
	lea rcx, [rip + aJoined_0]
	cmovne rcx, rsi
	jmp .Ld6054
.Ld66fe:
	lea r13, [rip + aUnknown_0]
.Ld6705:
	movzx edx, byte ptr [r13]
	test dl, dl
	je .Ld6740
	lea rcx, [r13 + 1]
	mov eax, 2166136261
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld6720:
	movzx edx, dl
	xor edx, eax
	imul eax, edx, 16777619
	movzx edx, byte ptr [rcx]
	inc rcx
	test dl, dl
	jne .Ld6720
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	je .Ld674e
	jmp .Ld6766
.Ld6740:
	mov eax, 2166136261
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	jne .Ld6766
.Ld674e:
	mov esi, dword ptr [rip + notice_record_v1003]
	lea ecx, [rsi - 131072]
	cmp ecx, 4294836225
	jae .Ld691a
.Ld6766:
	lea rdx, [rip + aS]
	lea rdi, [rbp - 128]
	mov esi, 44
	mov rcx, r13
	xor eax, eax
	xor r14d, r14d
	mov ebx, 44
	call qword ptr [rip + snprintf_ptr]
	cmp dword ptr [rip + is_online_connected_v1003], 2
	movzx ecx, word ptr [rip + online_ping_ms_v1003]
	sete dl
	cmp cx, -2
	setb sil
	and sil, dl
	cmp sil, 1
	jne .Ld67ca
	cdqe
	movzx ecx, cx
	lea rdx, [rip + aUMs_0]
	sub rbx, rax
	lea rdi, [rbp + rax - 128]
	xor eax, eax
	mov rsi, rbx
	call qword ptr [rip + snprintf_ptr]
.Ld67ca:
	lea rbx, [rbp - 128]
	lea r8, [rip + aServer_0]
	mov edi, 2
	mov esi, 5
	xor edx, edx
	mov ecx, 1097807148
	mov r9, rbx
	call add_player_list_row
	cmp byte ptr [rip + data_4497836], 2
	lea rcx, [rip + aNewerThanThisL]
	lea r9, [rip + aUnknown_0]
	lea rax, [rip + online_client_data_449797c]
	lea r8, [rip + aServerVersion]
	mov edi, 2
	mov esi, 5
	cmove r9, rcx
	cmp byte ptr [rip + online_client_data_449797c], 0
	mov ecx, 2077545428
	cmovne r9, rax
	xor edx, edx
	call add_player_list_row
	mov eax, dword ptr [rip + online_server_flag_v1003]
	mov ecx, 32
	lea rdx, [rip + aU]
	mov esi, 44
	mov rdi, rbx
	test al, al
	cmovne ecx, eax
	xor eax, eax
	movzx ecx, cl
	call qword ptr [rip + snprintf_ptr]
	lea r8, [rip + aMaxPlayers]
	mov edi, 2
	mov esi, 5
	xor edx, edx
	mov ecx, 3715918249
	mov r9, rbx
	call add_player_list_row
	lea r8, [rip + aYourIpAddress]
	lea r9, [rip + aHiddenFromOthe]
	mov edi, 2
	mov esi, 5
	xor edx, edx
	mov ecx, 320359723
	call add_player_list_row
	movzx eax, byte ptr [rip + online_server_index_v1003]
	lea rcx, [rip + online_client_data_b4be30]
	lea r8, [rip + aConnection]
	mov edi, 2
	mov esi, 5
	cmp eax, 4
	cmovae eax, r14d
	cmp dword ptr [rip + is_online_connected_v1003], 2
	cmovne eax, r14d
	xor edx, edx
	movsxd r9, dword ptr [rcx + 4*rax]
	add r9, rcx
	mov ecx, 1097807148
	call add_player_list_row
	lea r8, [rip + aCheckServer]
	mov edi, 2
	xor esi, esi
	mov edx, 8
	mov ecx, 4239529510
	xor r9d, r9d
	call add_player_list_row
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ld691a:
	xor edx, edx
	lea rcx, [rip + notice_record_v1003]
	jmp .Ld6940
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld6930:
	mov edx, edi
	mov edi, esi
	inc edx
.Ld6936:
	mov esi, edi
	cmp edx, edi
	jae .Ld6766
.Ld6940:
	lea edi, [rsi + rdx]
	shr edi
	lea r8d, [8*rdi]
	cmp dword ptr [r8 + rcx + 8], eax
	jb .Ld6930
	ja .Ld6936
	mov eax, dword ptr [r8 + rcx + 12]
	cmp rax, 1048574
	ja .Ld6766
	cmp byte ptr [rax + rcx], 0
	lea rdx, [rcx + rax]
	cmovne r13, rdx
	jmp .Ld6766
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size build_online_menu_page_d30f0, . - build_online_menu_page_d30f0
.endif

// Acts on a vi2gether command using state read from game memory and logs the outcome.
.ifndef FROM_C_handle_vi2gether_command
	.section .text.handle_vi2gether_command,"ax",@progbits
	.globl handle_vi2gether_command
	.type handle_vi2gether_command,@function
handle_vi2gether_command:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 528
	mov r12d, esi
	mov rsi, qword ptr [rip + online_box_address_v1003]
	test rsi, rsi
	je .Ld6bfe
	add rsi, 384
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov r14, rdx
	mov r15d, ecx
	mov ebx, edi
	lea rdx, [rbp - 168]
	je .Ld69e0
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 128
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .Ld6bfe
	jmp .Ld69f8
.Ld69e0:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov ecx, 128
	call read_game_memory_81670
	test eax, eax
	jne .Ld6bfe
.Ld69f8:
	mov eax, dword ptr [rbp - 168]
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 100], 0
	vmovups ymmword ptr [rbp - 164], ymm0
	vmovups ymmword ptr [rbp - 132], ymm0
	mov byte ptr [rbp - 164], bl
	or eax, 1
	mov dword ptr [rbp - 36], eax
	mov eax, 8
	cmp ebx, 3
	jne .Ld6a35
	mov eax, dword ptr [rip + online_menu_selected_id_v1003]
.Ld6a35:
	test r15d, r15d
	mov byte ptr [rbp - 163], al
	setg byte ptr [rbp - 161]
	mov dword ptr [rbp - 160], r12d
	mov dword ptr [rbp - 156], 860313164
	jle .Ld6a75
	cmp r15d, 16
	mov edx, 16
	lea rdi, [rbp - 112]
	mov rsi, r14
	cmovb edx, r15d
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
.Ld6a75:
	mov eax, 384
	add rax, qword ptr [rip + online_box_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Ld6ab1
	lea rsi, [rbp - 36]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	vzeroupper
	call copy_game_memory_direct_944a0
	test eax, eax
	je .Ld6acf
.Ld6aa7:
	inc dword ptr [rbp - 36]
	mov cl, 1
	jmp .Ld6b64
.Ld6ab1:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 36]
	mov rsi, rax
	mov ecx, 4
	vzeroupper
	call write_game_memory_83b50
	test eax, eax
	jne .Ld6aa7
.Ld6acf:
	mov esi, 388
	add rsi, qword ptr [rip + online_box_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rdx, [rbp - 164]
	je .Ld6b02
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 68
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .Ld6b12
.Ld6b02:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov ecx, 68
	call write_game_memory_83b50
.Ld6b12:
	inc dword ptr [rbp - 36]
	mov cl, 1
	test eax, eax
	jne .Ld6b64
	mov eax, 384
	add rax, qword ptr [rip + online_box_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Ld6b48
	lea rsi, [rbp - 36]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .Ld6b5f
.Ld6b48:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 36]
	mov rsi, rax
	mov ecx, 4
	call write_game_memory_83b50
.Ld6b5f:
	test eax, eax
	setne cl
.Ld6b64:
	xor eax, eax
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld6b70:
	mov byte ptr [rbp + rax - 552], 0
	inc rax
	cmp rax, 512
	jne .Ld6b70
	test cl, cl
	je .Ld6be5
	vmovups xmm0, xmmword ptr [rip + online_client_data_aa9670]
	vmovups xmm1, xmmword ptr [rip + online_client_block_aa9663]
	lea rsi, [rip + online_client_block_aa9663]
	lea rdi, [rip + aVi2getherS]
	xor eax, eax
	mov byte ptr [rip + online_status_revision_v1003], 0
	vmovups xmmword ptr [rip + online_client_data_367a455], xmm0
	vmovups xmmword ptr [rip + online_status_text_v1003], xmm1
	call log_printf_7eef0
	movzx eax, byte ptr [rip + online_menu_revision_v1003]
	mov ecx, 1
	inc al
	movzx eax, al
	cmovne ecx, eax
	mov byte ptr [rip + online_menu_revision_v1003], cl
	mov byte ptr [rip + online_status_revision_v1003], cl
	jmp .Ld6bfe
.Ld6be5:
	mov edx, dword ptr [rbp - 36]
	lea rdi, [rip + aVi2getherComma]
	mov esi, ebx
	xor eax, eax
	mov dword ptr [rip + last_online_menu_command_v1003], ebx
	call log_printf_7eef0
.Ld6bfe:
	add rsp, 528
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size handle_vi2gether_command, . - handle_vi2gether_command
.endif

// Appends a two byte event with a header to the outgoing ring buffer and flushes it.
.ifndef FROM_C_queue_vi2gether_event
	.section .text.queue_vi2gether_event,"ax",@progbits
	.globl queue_vi2gether_event
	.type queue_vi2gether_event,@function
queue_vi2gether_event:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov ebx, dword ptr [rip + realtime_event_ring_head_v1003]
	mov eax, dword ptr [rip + realtime_event_ring_positions_v1003]
	mov byte ptr [rbp - 28], dil
	mov byte ptr [rbp - 27], sil
	mov word ptr [rbp - 26], 0
	mov qword ptr [rbp - 36], 4325388
	mov ecx, ebx
	sub ecx, eax
	add ecx, dword ptr [rip + data_35f9398]
	cmp ecx, 15
	ja .Ld6d39
	inc dword ptr [rip + realtime_dropped_event_count_v1003]
	jmp .Ld6dd0
.Ld6d39:
	lea edi, [rbx - 1]
	mov r14d, 8
	mov r15, qword ptr [rip + memcpy_ptr]
	lea rsi, [rbp - 36]
	and edi, eax
	sub ebx, edi
	cmp ebx, 8
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	mov rdx, rbx
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 36]
	mov rdx, r14
	call r15
	mov eax, dword ptr [rip + realtime_event_ring_positions_v1003]
	mov ebx, dword ptr [rip + realtime_event_ring_head_v1003]
	mov r14d, 4
	lea rsi, [rbp - 28]
	add eax, 8
	lea edi, [rbx - 1]
	and edi, eax
	sub ebx, edi
	cmp ebx, 4
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	mov rdx, rbx
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 28]
	mov rdx, r14
	call r15
	add dword ptr [rip + realtime_event_ring_positions_v1003], 16
	inc dword ptr [rip + online_client_data_35f94a8]
.Ld6dd0:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp flush_events_to_menu_cf680
	int3
	.size queue_vi2gether_event, . - queue_vi2gether_event
.endif

// Unsure: decides from mode and key whether talking is on and writes that flag to the game.
.ifndef FROM_C_update_voice_talk_state
	.section .text.update_voice_talk_state,"ax",@progbits
	.globl update_voice_talk_state
	.type update_voice_talk_state,@function
update_voice_talk_state:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	cmp dword ptr [rip + online_session_status_v1003], 2
	jne .Ld6e18
	mov eax, dword ptr [rip + data_35f964c]
	test eax, eax
	je .Ld6e1c
	cmp eax, 1
	jne .Ld6e18
	cmp dword ptr [rip + online_client_data_35f9650], 0
	je .Ld6e18
	cmp rdi, qword ptr [rip + online_client_data_35f9658]
	setb al
	jmp .Ld6e26
.Ld6e18:
	xor eax, eax
	jmp .Ld6e6f
.Ld6e1c:
	cmp dword ptr [rip + online_client_data_35f9650], 0
	sete al
.Ld6e26:
	test esi, esi
	mov byte ptr [rbp - 17], 0
	setne cl
	and cl, al
	cmp cl, 1
	jne .Ld6e6f
	mov rax, qword ptr [rip + voice_talk_record_v1003]
	test rax, rax
	je .Ld6eda
	add rax, 48734
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov ebx, esi
	mov r14, rdi
	je .Ld6ebe
	lea rsi, [rbp - 17]
	mov rdi, rax
	mov edx, 1
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .Ld6ed5
.Ld6e6f:
	xor al, 1
	mov qword ptr [rip + invite_cooldown_until_v1003], 0
	movzx eax, al
.Ld6e7f:
	mov dword ptr [rip + online_client_data_35f9660], 0
	mov ecx, dword ptr [rip + data_35f964c]
	cmp ecx, 1
	jne .Ld6eaa
	mov dword ptr [rip + online_client_data_35f9650], eax
.Ld6e9a:
	add rdi, 8000
	mov qword ptr [rip + online_client_data_35f9658], rdi
	jmp .Ld6eb5
.Ld6eaa:
	or ecx, esi
	jne .Ld6eb5
	xor byte ptr [rip + online_client_data_35f9650], 1
.Ld6eb5:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.Ld6ebe:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 17]
	mov rsi, rax
	mov ecx, 1
	call read_game_memory_81670
.Ld6ed5:
	mov rdi, r14
	mov esi, ebx
.Ld6eda:
	movzx ecx, byte ptr [rbp - 17]
	xor eax, eax
	mov qword ptr [rip + invite_cooldown_until_v1003], 0
	test ecx, ecx
	je .Ld6e7f
	add ecx, dword ptr [rip + online_client_data_35f9660]
	cmp ecx, dword ptr [rip + session_member_count_v1003]
	jge .Ld6e7f
	mov dword ptr [rip + online_client_data_35f9660], ecx
	jmp .Ld6e9a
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
	.size update_voice_talk_state, . - update_voice_talk_state
.endif

// Adds a row with flags, value, name hash and text to one player's list, at most 56.
.ifndef FROM_C_add_player_list_row
	.section .text.add_player_list_row,"ax",@progbits
	.globl add_player_list_row
	.type add_player_list_row,@function
add_player_list_row:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, r9
	mov eax, edi
	lea r9, [rip + player_list_rows_v1003]
	movzx r10d, byte ptr [rax + r9]
	cmp r10, 55
	jbe .Ld6f33
	pop rbx
	pop r14
	pop rbp
	ret
.Ld6f33:
	imul rdi, rax, 5376
	lea r11d, [r10 + 1]
	mov byte ptr [rax + r9], r11b
	mov eax, 2166136261
	add rdi, r9
	lea r9, [r10 + 2*r10]
	shl r9d, 5
	mov byte ptr [r9 + rdi + 72], sil
	mov byte ptr [r9 + rdi + 73], dl
	mov dword ptr [r9 + rdi + 76], ecx
	test r8, r8
	je .Ld6f95
	movzx ecx, byte ptr [r8]
	test cl, cl
	je .Ld6f95
	lea rdx, [r8 + 1]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld6f80:
	movzx ecx, cl
	xor ecx, eax
	imul eax, ecx, 16777619
	movzx ecx, byte ptr [rdx]
	inc rdx
	test cl, cl
	jne .Ld6f80
.Ld6f95:
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	lea r14, [r9 + rdi + 72]
	lea rdi, [r9 + rdi + 80]
	jne .Ld6fbc
	mov esi, dword ptr [rip + notice_record_v1003]
	lea ecx, [rsi - 131072]
	cmp ecx, 4294836225
	jae .Ld701f
.Ld6fbc:
	lea rdx, [rip + aS]
	mov esi, 44
	mov rcx, r8
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	add r14, 52
	test rbx, rbx
	je .Ld7013
	movzx edx, byte ptr [rbx]
	test dl, dl
	je .Ld707e
	lea rcx, [rbx + 1]
	mov eax, 2166136261
.Ld6ff0:
	movzx edx, dl
	xor edx, eax
	imul eax, edx, 16777619
	movzx edx, byte ptr [rcx]
	inc rcx
	test dl, dl
	jne .Ld6ff0
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	je .Ld708c
	jmp .Ld70a0
.Ld7013:
	lea rbx, [rip + byte_a816a4]
	jmp .Ld70a0
.Ld701f:
	xor edx, edx
	lea rcx, [rip + notice_record_v1003]
	jmp .Ld7044
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Ld7030:
	mov edx, r9d
	mov r9d, esi
	inc edx
.Ld7038:
	mov esi, r9d
	cmp edx, r9d
	jae .Ld6fbc
.Ld7044:
	lea r9d, [rsi + rdx]
	shr r9d
	lea r10d, [8*r9]
	cmp dword ptr [r10 + rcx + 8], eax
	jb .Ld7030
	ja .Ld7038
	mov eax, dword ptr [r10 + rcx + 12]
	cmp rax, 1048574
	ja .Ld6fbc
	cmp byte ptr [rax + rcx], 0
	lea rdx, [rcx + rax]
	cmovne r8, rdx
	jmp .Ld6fbc
.Ld707e:
	mov eax, 2166136261
	cmp byte ptr [rip + notice_display_mode_v1003], 1
	jne .Ld70a0
.Ld708c:
	mov esi, dword ptr [rip + notice_record_v1003]
	lea ecx, [rsi - 131072]
	cmp ecx, 4294836225
	jae .Ld70be
.Ld70a0:
	lea rdx, [rip + aS]
	mov esi, 44
	mov rdi, r14
	mov rcx, rbx
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	jmp qword ptr [rip + snprintf_ptr]
.Ld70be:
	xor edx, edx
	lea rcx, [rip + notice_record_v1003]
	jmp .Ld70dc
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Ld70d0:
	mov edx, edi
	mov edi, esi
	inc edx
.Ld70d6:
	mov esi, edi
	cmp edx, edi
	jae .Ld70a0
.Ld70dc:
	lea edi, [rsi + rdx]
	shr edi
	lea r8d, [8*rdi]
	cmp dword ptr [r8 + rcx + 8], eax
	jb .Ld70d0
	ja .Ld70d6
	mov eax, dword ptr [r8 + rcx + 12]
	cmp rax, 1048574
	ja .Ld70a0
	cmp byte ptr [rax + rcx], 0
	lea rdx, [rcx + rax]
	cmovne rbx, rdx
	jmp .Ld70a0
	int3
	int3
	int3
	.size add_player_list_row, . - add_player_list_row
.endif

// Formats the distance to a player as metres or kilometres.
.ifndef FROM_C_format_player_distance_d7110
	.section .text.format_player_distance_d7110,"ax",@progbits
	.globl format_player_distance_d7110
	.type format_player_distance_d7110,@function
format_player_distance_d7110:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movzx edx, byte ptr [rip + online_page_notice_kind_v1003]
	mov rbx, rsi
	test rdx, rdx
	je .Ld7141
	lea rcx, [rip + online_client_data_4f89d08]
	xor eax, eax
	.byte 0x66,0x90
.Ld7130:
	cmp byte ptr [rcx], dil
	je .Ld7176
	add rcx, 168
	dec rdx
	jne .Ld7130
.Ld7141:
	movzx ecx, byte ptr [rip + realtime_marker_count_v1003]
	test rcx, rcx
	je .Ld716e
	lea rax, [rip + realtime_marker_positions_v1003]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld7160:
	cmp byte ptr [rax], dil
	je .Ld717a
	add rax, 24
	dec rcx
	jne .Ld7160
.Ld716e:
	xor edx, edx
	xor ecx, ecx
	xor eax, eax
	jmp .Ld717e
.Ld7176:
	mov dl, 1
	jmp .Ld717e
.Ld717a:
	xor edx, edx
	xor ecx, ecx
.Ld717e:
	mov edi, edx
	test rax, rax
	mov byte ptr [rbx], 0
	sete sil
	not dil
	test dil, sil
	jne .Ld725f
	cmp dword ptr [rip + is_position_display_enabled_v1003], 0
	je .Ld725f
	cmp byte ptr [rip + has_own_position_v1003], 0
	je .Ld725f
	test dl, dl
	je .Ld71e3
	vmovsd xmm0, qword ptr [rcx + 40]
	vmovsd xmm1, qword ptr [rcx + 48]
	vxorpd xmm2, xmm2, xmm2
	vsubsd xmm0, xmm0, qword ptr [rip + own_position_xy_v1003]
	vfmadd231sd xmm2, xmm0, xmm0
	vsubsd xmm0, xmm1, qword ptr [rip + online_client_data_4f7a7f0]
	vmovsd xmm1, qword ptr [rcx + 56]
	vfmadd213sd xmm0, xmm0, xmm2
	jmp .Ld721c
.Ld71e3:
	vmovss xmm0, dword ptr [rax + 8]
	vmovss xmm1, dword ptr [rax + 12]
	vxorpd xmm2, xmm2, xmm2
	vcvtss2sd xmm0, xmm0, xmm0
	vsubsd xmm0, xmm0, qword ptr [rip + own_position_xy_v1003]
	vfmadd231sd xmm2, xmm0, xmm0
	vcvtss2sd xmm0, xmm1, xmm1
	vsubsd xmm0, xmm0, qword ptr [rip + online_client_data_4f7a7f0]
	vmovss xmm1, dword ptr [rax + 16]
	vfmadd213sd xmm0, xmm0, xmm2
	vcvtss2sd xmm1, xmm1, xmm1
.Ld721c:
	vsubsd xmm1, xmm1, qword ptr [rip + own_position_z_v1003]
	vfmadd213sd xmm1, xmm1, xmm0
	vsqrtsd xmm0, xmm1, xmm1
	vucomisd xmm0, qword ptr [rip + long_aeeea8]
	jae .Ld7240
	lea rdx, [rip + a0fM]
	jmp .Ld724f
.Ld7240:
	vdivsd xmm0, xmm0, qword ptr [rip + long_aeeea8]
	lea rdx, [rip + a1fKm]
.Ld724f:
	mov esi, 44
	mov rdi, rbx
	mov al, 1
	call qword ptr [rip + snprintf_ptr]
.Ld725f:
	mov rax, rbx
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
	.size format_player_distance_d7110, . - format_player_distance_d7110
.endif

// Thread that downloads players' avatar pictures, several per request or one by one.
.ifndef FROM_C_fetch_player_avatars_thread
	.section .text.fetch_player_avatars_thread,"ax",@progbits
	.globl fetch_player_avatars_thread
	.type fetch_player_avatars_thread,@function
fetch_player_avatars_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 632
	mov edi, 16384
	call qword ptr [rip + malloc_ptr]
	mov dword ptr [rbp - 56], 0
	mov dword ptr [rbp - 52], 0
	mov qword ptr [rbp - 96], rax
	test rax, rax
	je .Ld7942
	mov r13, qword ptr [rip + clock_gettime_ptr]
	lea r12, [rbp - 80]
	movabs r14, 4835703278458516699
.Ld73bf:
	mov rbx, qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, 4
	mov rsi, r12
	lea r15, [rip + online_state_lock_v1003]
	call r13
	mov rdx, r14
	imul rax, qword ptr [rbp - 80], 1000
	mov rdi, r15
	mulx rcx, rcx, qword ptr [rbp - 72]
	shr rcx, 18
	add rcx, rax
	mov qword ptr [rbp - 104], rcx
	call rbx
	xor eax, eax
	xor ebx, ebx
	mov rdi, r15
	jmp .Ld7420
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld7410:
	add ebx, ecx
	add rax, 16448
	cmp rax, 526336
	je .Ld7460
.Ld7420:
	xor ecx, ecx
	cmp word ptr [rax + rdi + 96], 0
	je .Ld7410
	cmp byte ptr [rax + rdi + 116], 0
	je .Ld7410
	cmp byte ptr [rax + rdi + 99], 0
	jne .Ld7410
	mov rdx, qword ptr [rbp - 104]
	cmp rdx, qword ptr [rax + rdi + 136]
	jb .Ld7410
	xor ecx, ecx
	cmp byte ptr [rax + rdi + 100], 0
	sete cl
	jmp .Ld7410
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld7460:
	cmp ebx, 3
	jb .Ld7540
	cmp dword ptr [rip + avatar_download_hold_v1003], 0
	jne .Ld7540
	vmovups ymm0, ymmword ptr [rip + block_a9076d]
	xor eax, eax
	mov r14d, 32
	xor r15d, r15d
	mov byte ptr [rbp - 640], 0
	vmovups ymmword ptr [rbp - 672], ymm0
	jmp .Ld74b4
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Ld74a0:
	add r15, 16448
	cmp r15, 526336
	je .Ld76c0
.Ld74b4:
	cmp word ptr [r15 + rdi + 96], 0
	je .Ld74a0
	cmp byte ptr [r15 + rdi + 116], 0
	je .Ld74a0
	cmp byte ptr [r15 + rdi + 99], 0
	jne .Ld74a0
	mov rcx, qword ptr [rbp - 104]
	cmp rcx, qword ptr [r15 + rdi + 136]
	jb .Ld74a0
	cmp byte ptr [r15 + rdi + 100], 0
	jne .Ld74a0
	movsxd r14, r14d
	mov esi, 449
	lea r12d, [rax + 1]
	lea rcx, [rip + text_a81c24]
	lea r8, [r15 + rdi + 116]
	mov byte ptr [r15 + rdi + 99], 3
	lea rdx, [rip + aSS_3]
	sub rsi, r14
	test eax, eax
	lea rax, [rip + byte_a816a4]
	lea rdi, [rbp + r14 - 672]
	cmove rcx, rax
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	add r14d, eax
	lea rdi, [rip + online_state_lock_v1003]
	mov eax, r12d
	jmp .Ld74a0
	nop dword ptr [rax]
.Ld7540:
	mov rbx, rdi
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov rdi, rbx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	xor ebx, ebx
	lea r15, [rbp - 672]
	jmp .Ld7574
	nop dword ptr [rax]
.Ld7560:
	add rbx, 16448
	cmp rbx, 526336
	je .Ld794f
.Ld7574:
	mov edi, 4
	mov rsi, r15
	call r13
	mov rdx, r14
	mulx rax, rax, qword ptr [rbp - 664]
	lea rdx, [rip + online_state_lock_v1003]
	cmp word ptr [rbx + rdx + 96], 0
	je .Ld7560
	cmp byte ptr [rbx + rdx + 116], 0
	je .Ld7560
	cmp byte ptr [rbx + rdx + 99], 0
	jne .Ld7560
	imul rcx, qword ptr [rbp - 672], 1000
	shr rax, 18
	add rax, rcx
	cmp rax, qword ptr [rbx + rdx + 136]
	jb .Ld7560
	cmp rbx, 526336
	je .Ld794f
	lea r14, [rip + online_state_lock_v1003]
	mov esi, 80
	lea rdx, [rip + aSSPng]
	lea rcx, [rip + aHttpsV2gGoodfe]
	xor eax, eax
	mov byte ptr [rbx + r14 + 99], 1
	lea r8, [rbx + r14 + 116]
	lea rbx, [rbp - 208]
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r14
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov rdi, rbx
	mov esi, 524288
	mov rdx, r15
	mov rcx, r12
	call download_url_body
	mov rbx, rax
	test rax, rax
	je .Ld767a
	mov r14d, dword ptr [rbp - 672]
	mov rdi, rbx
	lea rdx, [rbp - 56]
	lea rcx, [rbp - 52]
	lea r8, [rbp - 60]
	movsxd rsi, r14d
	call decode_picture_file_9a310
	mov r15, rax
	test rax, rax
	jne .Ld767d
	mov eax, dword ptr [rip + online_client_int_52002d4]
	lea ecx, [rax + 1]
	mov dword ptr [rip + online_client_int_52002d4], ecx
	cmp eax, 19
	jg .Ld767a
	mov edx, dword ptr [rbp - 60]
	lea rdi, [rip + aVi2getherAvata_0]
	mov esi, r14d
	xor eax, eax
	call log_printf_7eef0
.Ld767a:
	xor r15d, r15d
.Ld767d:
	mov rdi, rbx
	mov rbx, qword ptr [rip + free_ptr]
	call rbx
	mov edx, dword ptr [rbp - 56]
	mov ecx, dword ptr [rbp - 52]
	mov r8, qword ptr [rbp - 96]
	lea rdi, [rbp - 177]
	mov rsi, r15
	call store_player_avatar_d7980
	mov rdi, r15
	call rbx
	movabs r14, 4835703278458516699
	jmp .Ld792f
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld76c0:
	vzeroupper
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	lea rdi, [rbp - 672]
	mov esi, 1048576
	lea rdx, [rbp - 60]
	lea rcx, [rbp - 108]
	call download_url_body
	mov ecx, dword ptr [rbp - 60]
	test rax, rax
	mov r15, rax
	mov dword ptr [rbp - 44], 0
	setne al
	mov qword ptr [rbp - 120], r15
	cmp ecx, 17
	mov dword ptr [rbp - 48], ecx
	setge cl
	and cl, al
	cmp cl, 1
	jne .Ld77a0
	mov eax, dword ptr [rbp - 48]
	xor r13d, r13d
	mov dword ptr [rbp - 44], 0
	jmp .Ld773d
	.byte 0x0f,0x1f,0x40,0x00
.Ld7720:
	mov rdi, r15
	call qword ptr [rip + free_ptr]
	mov eax, dword ptr [rbp - 48]
	mov r15, qword ptr [rbp - 120]
	lea r13d, [r13 + r14 + 16]
	sub eax, r13d
	cmp eax, 16
	jle .Ld77a0
.Ld773d:
	movsxd r12, r13d
	add eax, -16
	mov r14d, dword ptr [r15 + r12 + 12]
	mov dword ptr [rbp - 80], 0
	mov dword ptr [rbp - 84], 0
	cmp r14d, eax
	ja .Ld77a0
	add r12, r15
	mov rsi, r14
	lea rdx, [rbp - 80]
	lea rcx, [rbp - 84]
	lea r8, [rbp - 124]
	lea rdi, [r12 + 16]
	call decode_picture_file_9a310
	mov r15, rax
	test rax, rax
	je .Ld7720
	mov edx, dword ptr [rbp - 80]
	mov ecx, dword ptr [rbp - 84]
	mov r8, qword ptr [rbp - 96]
	mov rdi, r12
	mov rsi, r15
	call store_player_avatar_d7980
	inc dword ptr [rbp - 44]
	jmp .Ld7720
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Ld77a0:
	lea rdi, [rip + online_state_lock_v1003]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	test r15, r15
	jne .Ld77d0
	mov eax, dword ptr [rbp - 108]
	mov ecx, 4294966896
	add eax, ecx
	cmp eax, 100
	jae .Ld77d0
	mov cl, 1
	mov dword ptr [rip + avatar_download_hold_v1003], 1
	jmp .Ld77da
	nop
.Ld77d0:
	cmp dword ptr [rip + avatar_download_hold_v1003], 0
	setne cl
.Ld77da:
	mov eax, dword ptr [rip + online_client_data_3679ea4]
	mov r13, qword ptr [rip + clock_gettime_ptr]
	lea r12, [rbp - 80]
	lea rdi, [rip + online_state_lock_v1003]
	inc eax
	test cl, 1
	mov ecx, 0
	cmovne eax, ecx
	test r15, r15
	cmovne eax, ecx
	setne r14b
	xor r15d, r15d
	mov dword ptr [rip + online_client_data_3679ea4], eax
	jmp .Ld7888
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld7820:
	mov edi, 4
	mov rsi, r12
	call r13
	movabs rdx, 4835703278458516699
	imul rsi, qword ptr [rbp - 80], 1000
	mov ecx, 6
	mov r8d, 500
	lea rdi, [rip + online_state_lock_v1003]
	mulx rdx, rdx, qword ptr [rbp - 72]
	mov eax, dword ptr [rip + online_client_data_3679ea4]
	shr rdx, 18
	cmp eax, 6
	cmovl ecx, eax
	shlx rcx, r8, rcx
	add rcx, rsi
	add rcx, rdx
.Ld7870:
	mov qword ptr [r15 + rdi + 136], rcx
.Ld7878:
	add r15, 16448
	cmp r15, 526336
	je .Ld78b0
.Ld7888:
	cmp byte ptr [r15 + rdi + 99], 3
	jne .Ld7878
	mov byte ptr [r15 + rdi + 99], 0
	mov byte ptr [r15 + rdi + 100], r14b
	test eax, eax
	jne .Ld7820
	xor eax, eax
	xor ecx, ecx
	jmp .Ld7870
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld78b0:
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	cmp dword ptr [rip + online_client_data_3679ea4], 4
	movabs r14, 4835703278458516699
	jge .Ld7925
	mov r15d, dword ptr [rbp - 48]
	mov edi, 4
	mov rsi, r12
	sar r15d, 10
	call r13
	mov rdx, r14
	imul eax, dword ptr [rbp - 80], 1000
	lea r9, [rip + aAnOlderServerO]
	lea rdi, [rip + aVi2getherDOfDP]
	mov ecx, r15d
	mulx r8, r8, qword ptr [rbp - 72]
	mov esi, dword ptr [rbp - 44]
	mov edx, ebx
	sub eax, dword ptr [rbp - 104]
	shr r8, 18
	add r8d, eax
	cmp dword ptr [rip + avatar_download_hold_v1003], 0
	lea rax, [rip + byte_a816a4]
	cmove r9, rax
	xor eax, eax
	call log_printf_7eef0
.Ld7925:
	mov rdi, qword ptr [rbp - 120]
	call qword ptr [rip + free_ptr]
.Ld792f:
	mov dword ptr [rbp - 56], 0
	mov dword ptr [rbp - 52], 0
	jmp .Ld73bf
.Ld7942:
	lea rdi, [rip + online_state_lock_v1003]
	call qword ptr [rip + pthread_mutex_lock_ptr]
.Ld794f:
	dec dword ptr [rip + online_client_data_35f9648]
	lea rdi, [rip + online_state_lock_v1003]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov rdi, qword ptr [rbp - 96]
	call qword ptr [rip + free_ptr]
	xor eax, eax
	add rsp, 632
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size fetch_player_avatars_thread, . - fetch_player_avatars_thread
.endif

// Unsure: moves the record with the given key to the front of a short recent list.
.ifndef FROM_C_touch_recent_player_record
	.section .text.touch_recent_player_record,"ax",@progbits
	.globl touch_recent_player_record
	.type touch_recent_player_record,@function
touch_recent_player_record:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov ecx, dword ptr [rip + online_client_data_52002dc]
	vxorps xmm0, xmm0, xmm0
	mov rbx, rdi
	mov qword ptr [rbp - 16], 0
	vmovaps xmmword ptr [rbp - 32], xmm0
	test rcx, rcx
	je .Ld8e9d
	lea rdx, [rip + online_client_data_52002e0]
	xor eax, eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld8e80:
	cmp qword ptr [rdx], rbx
	je .Ld8ea9
	inc rax
	add rdx, 32
	cmp rcx, rax
	jne .Ld8e80
	mov eax, ecx
	cmp ecx, 7
	jbe .Ld8e9f
	lea eax, [rcx - 1]
	jmp .Ld8ebe
.Ld8e9d:
	xor eax, eax
.Ld8e9f:
	inc ecx
	mov dword ptr [rip + online_client_data_52002dc], ecx
	jmp .Ld8ebe
.Ld8ea9:
	vmovups xmm0, xmmword ptr [rdx + 8]
	mov rcx, qword ptr [rdx + 24]
	mov rbx, qword ptr [rdx]
	mov qword ptr [rbp - 16], rcx
	vmovaps xmmword ptr [rbp - 32], xmm0
.Ld8ebe:
	mov edx, eax
	lea rdi, [rip + online_client_data_5200300]
	lea rsi, [rip + online_client_data_52002e0]
	shl rdx, 5
	call qword ptr [rip + memmove_ptr]
	vmovaps xmm0, xmmword ptr [rbp - 32]
	mov rax, qword ptr [rbp - 16]
	mov qword ptr [rip + online_client_data_52002e0], rbx
	mov qword ptr [rip + recent_player_records_v1003], rax
	vmovups xmmword ptr [rip + online_client_data_52002e8], xmm0
	add rsp, 24
	pop rbx
	pop rbp
	ret
	int3
	int3
	.size touch_recent_player_record, . - touch_recent_player_record
.endif

// Thread that downloads, decodes and publishes one avatar picture.
.ifndef FROM_C_fetch_own_avatar_thread
	.section .text.fetch_own_avatar_thread,"ax",@progbits
	.globl fetch_own_avatar_thread
	.type fetch_own_avatar_thread,@function
fetch_own_avatar_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rdi
	lea rdi, [rip + block_4ef4cb4]
	lea rdx, [rbp - 56]
	lea rcx, [rbp - 68]
	mov esi, 524288
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 44], 0
	call download_url_body
	mov r15, rax
	test rax, rax
	je .Ld8f93
	mov r12d, dword ptr [rbp - 56]
	lea rdx, [rbp - 48]
	lea rcx, [rbp - 44]
	lea r8, [rbp - 52]
	mov rdi, r15
	movsxd rsi, r12d
	call decode_picture_file_9a310
	mov r14, rax
	test rax, rax
	jne .Ld8f96
	mov eax, dword ptr [rip + online_client_int_52002d4]
	lea ecx, [rax + 1]
	mov dword ptr [rip + online_client_int_52002d4], ecx
	cmp eax, 19
	jg .Ld8f93
	mov edx, dword ptr [rbp - 52]
	lea rdi, [rip + aVi2getherAvata_0]
	mov esi, r12d
	xor eax, eax
	xor r14d, r14d
	call log_printf_7eef0
	jmp .Ld8f96
.Ld8f93:
	xor r14d, r14d
.Ld8f96:
	mov rdi, r15
	call qword ptr [rip + free_ptr]
	mov ecx, dword ptr [rbp - 48]
	mov eax, dword ptr [rbp - 44]
	test r14, r14
	setne dl
	test ecx, ecx
	setg sil
	test eax, eax
	setg dil
	and dil, sil
	and dil, dl
	cmp dil, 1
	jne .Ld90db
	mov esi, ecx
	mov edi, eax
	mov r15d, 128
	lea r11, [rip + own_avatar_pixels_v1003]
	mov qword ptr [rbp - 64], rbx
	cmp esi, eax
	mov ecx, esi
	cmovb edi, esi
	cmp edi, 128
	cmovb r15d, edi
	sub ecx, edi
	sub eax, edi
	xor r12d, r12d
	mov edx, ecx
	mov r8d, eax
	lea r10d, [4*r15]
	shr edx, 31
	shr r8d, 31
	add edx, ecx
	add r8d, eax
	sar edx
	sar r8d
	movsxd r9, edx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld9020:
	mov eax, edi
	xor edx, edx
	xor ecx, ecx
	xor ebx, ebx
	imul eax, r12d
	div r15d
	add eax, r8d
	movsxd r13, eax
	imul r13, rsi
	add r13, r9
	.byte 0x0f,0x1f,0x40,0x00
.Ld9040:
	mov eax, ecx
	xor edx, edx
	add ecx, edi
	div r15d
	add rax, r13
	mov eax, dword ptr [r14 + 4*rax]
	mov dword ptr [r11 + 4*rbx], eax
	inc rbx
	cmp r15, rbx
	jne .Ld9040
	inc r12
	add r11, r10
	cmp r12, r15
	jne .Ld9020
	lea rdi, [rip + own_avatar_pixels_v1003]
	mov esi, r15d
	call round_avatar_corners
	lea rdi, [rip + avatar_picture_lock_v1003]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov eax, dword ptr [rip + avatar_request_serial_v1003]
	cmp eax, dword ptr [rbp - 64]
	jne .Ld90ba
	mov rdx, r15
	lea rdi, [rip + account_avatar_pixels_v1003]
	lea rsi, [rip + own_avatar_pixels_v1003]
	imul rdx, r15
	shl rdx, 2
	call qword ptr [rip + memcpy_ptr]
	mov dword ptr [rip + data_35e86b8], r15d
	inc dword ptr [rip + data_35e86b0]
.Ld90ba:
	lea rdi, [rip + avatar_picture_lock_v1003]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	lea rdi, [rip + aVi2getherAvata_2]
	mov esi, r15d
	mov edx, r15d
	xor eax, eax
	call log_printf_7eef0
.Ld90db:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
	mov dword ptr [rip + is_avatar_thread_busy_v1003], 0
	xor eax, eax
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size fetch_own_avatar_thread, . - fetch_own_avatar_thread
.endif
