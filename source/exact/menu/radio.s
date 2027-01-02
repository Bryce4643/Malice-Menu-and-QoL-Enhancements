// The exact code of menu/radio.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Runs custom radio stations, shop and club music and the player box.
.ifndef FROM_C_update_radio_stations
	.section .text.update_radio_stations,"ax",@progbits
	.globl update_radio_stations
	.type update_radio_stations,@function
update_radio_stations:
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L92573
	xor eax, eax
	mov dword ptr [rip + radio_boost_setting], eax
	mov dword ptr [rip + radio_menu_switch_one], eax
	mov dword ptr [rip + radio_page_option_value], eax
	mov dword ptr [rip + is_custom_radio_enabled], eax
	mov dword ptr [rip + radio_player_switch], eax
	mov dword ptr [rip + radio_vehicle_switch], eax
	mov dword ptr [rip + radio_shared_state_switch], eax
.L92573:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 456
	mov eax, dword ptr [rip + menu_frame_counter]
	push 15
	pop r13
	xor edx, edx
	div r13d
	test edx, edx
	jne .L925a7
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L9267e
.L925a7:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	xor ebx, ebx
	div r13d
	test edx, edx
	je .L925d2
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L92c58
	cmp dword ptr [rip + radio_int_2f2ac0], 0
	je .L92c58
.L925d2:
	call get_radio_station_list
	cmp dword ptr [rip + integrity_block_frame], 0
	mov r14, rax
	jne .L92611
	mov ebx, dword ptr [rip + radio_vehicle_switch]
	test r14, r14
	setne al
	test ebx, ebx
	setne cl
	and cl, al
	cmp cl, 1
	jne .L92611
	lea rdx, [rbp - 188]
	mov rdi, r14
	mov esi, ebx
	call pick_replacement_station
	mov r15, rax
	jmp .L92614
.L92611:
	xor r15d, r15d
.L92614:
	mov rdi, r15
	mov qword ptr [rbp - 144], rbx
	call get_station_name_hash
	mov dword ptr [rbp - 136], eax
	mov eax, 0
	xor r13d, r13d
	mov qword ptr [rbp - 48], r14
	mov qword ptr [rbp - 72], r15
	mov qword ptr [rbp - 64], rax
	test r15, r15
	je .L9271e
	mov rdi, r15
	call is_station_selectable
	mov ecx, 0
	mov qword ptr [rbp - 64], rcx
	test eax, eax
	je .L9271e
	mov rdi, r15
	call get_station_settings
	mov rbx, rax
	test rax, rax
	je .L926ca
	mov ecx, dword ptr [rbx + 60]
	mov eax, 128
	cmp ecx, eax
	cmovb eax, ecx
	jmp .L926cc
.L9267e:
	vpxor xmm0, xmm0, xmm0
	vmovdqa xmmword ptr [rbp - 320], xmm0
	cmp dword ptr [rip + radio_player_switch], 0
	je .L9315f
	lea rdi, [rbp - 416]
	call get_player_ped
	test rax, rax
	je .L9315f
	lea rbx, [rbp - 320]
	lea rdi, [rbp - 416]
	mov rsi, rbx
	call get_ped_vehicle
	mov rax, qword ptr [rbx]
	jmp .L93161
.L926ca:
	xor eax, eax
.L926cc:
	imul r14, rax, 12
	xor r15d, r15d
	mov qword ptr [rbp - 64], 0
.L926db:
	cmp r14, r15
	je .L92716
	mov r12d, dword ptr [rbx + r15 + 64]
	mov edi, r12d
	push 17
	pop rsi
	call find_audio_metadata_of_type
	test rax, rax
	je .L92704
	mov edi, dword ptr [rax + 8]
	call get_current_station_value
	cmp eax, 736373377
	je .L9270a
.L92704:
	add r15, 12
	jmp .L926db
.L9270a:
	mov edi, r12d
	call get_current_station_value
	mov qword ptr [rbp - 64], rax
.L92716:
	mov r14, qword ptr [rbp - 48]
	mov r15, qword ptr [rbp - 72]
.L9271e:
	xor eax, eax
	test r15, r15
	vpxor xmm0, xmm0, xmm0
	vmovdqu xmmword ptr [rbp - 468], xmm0
	vmovdqa xmmword ptr [rbp - 480], xmm0
	vpxor xmm0, xmm0, xmm0
	setne al
	vmovdqu ymmword ptr [rbp - 416], ymm0
	mov dword ptr [rip + is_radio_pad_blocked], eax
	lea rax, [rip + data_2f2ae0]
.L92753:
	cmp r13, 28
	je .L9276e
	xor ecx, ecx
	xchg dword ptr [r13 + rax], ecx
	mov dword ptr [rbp + r13 - 320], ecx
	add r13, 4
	jmp .L92753
.L9276e:
	mov eax, dword ptr [rbp - 136]
	mov qword ptr [rbp - 88], rax
	mov rax, qword ptr [rbp - 64]
	cmp eax, dword ptr [rip + radio_int_2f2ac0]
	je .L92812
	mov r8d, dword ptr [rip + radio_int_2f2ad0]
	test r14, r14
	sete al
	test r8d, r8d
	setne cl
	test al, cl
	jne .L92812
	xor r14d, r14d
	push 1
	pop rbx
.L927a5:
	movsxd rax, r8d
	cmp r14, rax
	jge .L927e0
	mov rax, qword ptr [rip + radio_emitter_handles]
	mov edi, NATIVE_FLUSH_RADIO_STATION_TRACK_LIST
	mov esi, ebx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov edx, dword ptr [rax + 4*r14]
	and qword ptr [rsp], 0
	vzeroupper
	call call_native_with_arguments
	mov r8d, dword ptr [rip + radio_int_2f2ad0]
	inc r14
	jmp .L927a5
.L927e0:
	mov rbx, qword ptr [rbp - 64]
	mov esi, dword ptr [rip + radio_int_2f2ac0]
	mov rcx, qword ptr [rbp - 88]
	lea rdi, [rip + aRadioShopClubT]
	xor eax, eax
	mov edx, ebx
	vzeroupper
	call write_log_line
	and dword ptr [rip + radio_int_2f2ad0], 0
	mov r14, qword ptr [rbp - 48]
	mov dword ptr [rip + radio_int_2f2ac0], ebx
.L92812:
	mov dword ptr [rbp - 52], 0
	test r15, r15
	je .L92a02
	lea rdi, [rbp - 208]
	vzeroupper
	call get_player_ped
	mov dword ptr [rbp - 52], 0
	test rax, rax
	je .L92a02
	lea rsi, [rbp - 176]
	lea r15, [rbp - 128]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rsi], 1
	vmovdqa xmmword ptr [r15], xmm0
	push 1
	pop rdx
	mov edi, NATIVE_GET_PLAYER_RADIO_STATION_HAS_STARTED
	mov rcx, r15
	call call_native_guarded
	xor ebx, ebx
	test byte ptr [r15], 1
	jne .L9287e
	mov qword ptr [rbp - 96], 0
	jmp .L928a2
.L9287e:
	and qword ptr [r15], 0
	mov edi, NATIVE_GET_PLAYER_RADIO_STATION_INDEX
	xor esi, esi
	xor edx, edx
	mov rcx, r15
	call call_native_guarded
	mov esi, dword ptr [r15]
	mov rdi, r14
	call get_station_by_index
	mov qword ptr [rbp - 96], rax
.L928a2:
	mov rdi, r14
	call get_station_count
	lea rsi, [rip + data_266790]
	mov dword ptr [rbp - 80], eax
	mov dword ptr [rbp - 52], 0
.L928bb:
	cmp ebx, dword ptr [rbp - 80]
	je .L92a02
	mov r12, rsi
	mov rdi, r14
	mov esi, ebx
	call get_station_by_index
	test rax, rax
	je .L92990
	movzx r14d, word ptr [rax + 8]
	mov rdi, rax
	mov r15, rax
	call get_station_name_hash
	mov r13d, eax
	mov rax, qword ptr [rbp - 96]
	cmp r15, rax
	sete al
	cmp r14w, 205
	setae cl
	or cl, al
	jne .L9298c
	movzx ecx, r14w
	mov r14d, ecx
	shr r14d, 5
	mov eax, dword ptr [rbp + 4*r14 - 320]
	bt eax, ecx
	jae .L9298c
	mov rdi, r15
	mov qword ptr [rbp - 104], rcx
	call get_station_kind_flags
	cmp eax, 2
	setae al
	test r13d, r13d
	setne cl
	and cl, al
	cmp cl, 1
	jne .L9298c
	push 1
	pop rax
	mov r15d, eax
	mov rsi, r12
	cmp r13d, 1213500454
	je .L92976
	mov r15d, eax
	cmp r13d, dword ptr [rip + current_station_name_hash]
	je .L9296b
	xor r15d, r15d
	cmp r13d, dword ptr [rip + custom_station_id]
	sete r15b
.L9296b:
	mov ecx, eax
	cmp r13d, 944027424
	je .L929af
.L92976:
	cmp r13d, dword ptr [rip + second_custom_station_id]
	je .L92988
	cmp r13d, dword ptr [rip + third_custom_station_id]
	jne .L9299a
.L92988:
	mov ecx, eax
	jmp .L929af
.L9298c:
	mov r14, qword ptr [rbp - 48]
.L92990:
	mov rsi, r12
.L92993:
	inc ebx
	jmp .L928bb
.L9299a:
	mov edi, r13d
	call find_venue_station_slot
	xor ecx, ecx
	mov rsi, r12
	test eax, eax
	push 1
	pop rax
	setne cl
.L929af:
	or r15d, ecx
	mov rcx, qword ptr [rbp - 104]
	shlx eax, eax, ecx
	xor ecx, ecx
.L929bd:
	cmp rcx, 128
	je .L929d8
	xor edx, edx
	cmp r13d, dword ptr [rcx + rsi]
	sete dl
	add rcx, 16
	or r15d, edx
	jmp .L929bd
.L929d8:
	test r15d, r15d
	jne .L929fc
	or dword ptr [rbp + 4*r14 - 480], eax
	push 1
	pop rax
	mov ecx, ebx
	shlx eax, eax, ebx
	inc dword ptr [rbp - 52]
	shr ecx, 5
	or dword ptr [rbp + 4*rcx - 416], eax
.L929fc:
	mov r14, qword ptr [rbp - 48]
	jmp .L92993
.L92a02:
	mov r14d, dword ptr [rip + radio_int_2f2ac0]
	mov r12d, dword ptr [rip + radio_int_2f2ad0]
	push 1
	pop r15
	xor r13d, r13d
.L92a17:
	test r14d, r14d
	je .L92afb
	cmp r12d, 127
	jg .L92afb
	cmp r13d, 256
	jae .L92afb
	mov eax, r13d
	shr eax, 5
	mov eax, dword ptr [rbp + 4*rax - 416]
	bt eax, r13d
	jae .L92af3
	mov rdi, qword ptr [rbp - 48]
	mov esi, r13d
	vzeroupper
	call get_station_by_index
	mov rdi, rax
	call get_station_name_hash
	mov ebx, eax
	mov rax, qword ptr [rip + radio_emitter_handles]
	mov ecx, r12d
	xor edx, edx
	sar ecx, 31
	andn ecx, ecx, r12d
.L92a7b:
	cmp rcx, rdx
	je .L92a8b
	cmp dword ptr [rax + 4*rdx], ebx
	lea rdx, [rdx + 1]
	jne .L92a7b
	jmp .L92af3
.L92a8b:
	test ebx, ebx
	je .L92af3
	and qword ptr [rsp], 0
	mov r12d, ebx
	mov ecx, r14d
	mov edi, NATIVE_ADD_RADIO_STATION_TRACK_LIST
	push 4
	pop rsi
	mov rdx, r12
	mov r8, r15
	mov r9, r15
	call call_native_with_arguments
	movsxd rcx, dword ptr [rip + radio_int_2f2ad0]
	mov rax, qword ptr [rip + radio_emitter_handles]
	lea rdi, [rip + aRadioShopClubS]
	mov rsi, r12
	lea edx, [rcx + 1]
	mov dword ptr [rip + radio_int_2f2ad0], edx
	mov dword ptr [rax + 4*rcx], ebx
	mov rdx, qword ptr [rbp - 88]
	xor eax, eax
	mov ecx, dword ptr [rip + radio_int_2f2ac0]
	call write_log_line
	mov r14d, dword ptr [rip + radio_int_2f2ac0]
	mov r12d, dword ptr [rip + radio_int_2f2ad0]
.L92af3:
	inc r13d
	jmp .L92a17
.L92afb:
	xor r14d, r14d
	mov r12b, 1
	push -1
	pop rbx
	mov rdi, qword ptr [rbp - 72]
	test rdi, rdi
	je .L92b4a
	vzeroupper
	call is_station_selectable
	test eax, eax
	push 15
	pop r13
	jne .L92b4e
	mov r15d, dword ptr [rbp - 136]
	cmp r15d, dword ptr [rip + custom_station_id]
	je .L92b37
	mov edi, r15d
	call get_station_lock_state
	mov ebx, eax
.L92b37:
	xor r14d, r14d
	cmp r15d, dword ptr [rip + custom_station_id]
	setne r14b
	xor r12d, r12d
	jmp .L92b4e
.L92b4a:
	push 15
	pop r13
.L92b4e:
	mov dword ptr [rip + radio_int_2f2b08], r14d
	mov dword ptr [rip + radio_int_2cb36c], ebx
	xor eax, eax
	lea rcx, [rip + radio_channel_volumes]
	mov r14, qword ptr [rbp - 48]
.L92b68:
	cmp rax, 28
	je .L92b85
	xor edx, edx
	test r12b, r12b
	jne .L92b7c
	mov edx, dword ptr [rbp + rax - 480]
.L92b7c:
	mov dword ptr [rax + rcx], edx
	add rax, 4
	jmp .L92b68
.L92b85:
	xor ebx, ebx
	xor r15d, r15d
.L92b8a:
	cmp r15d, 255
	ja .L92bcb
	test ebx, ebx
	jne .L92bcb
	mov eax, r15d
	shr eax, 5
	mov eax, dword ptr [rbp + 4*rax - 416]
	bt eax, r15d
	jae .L92bc4
	mov rdi, r14
	mov esi, r15d
	vzeroupper
	call get_station_by_index
	mov rdi, rax
	call get_station_name_hash
	mov ebx, eax
	jmp .L92bc6
.L92bc4:
	xor ebx, ebx
.L92bc6:
	inc r15d
	jmp .L92b8a
.L92bcb:
	mov r14, qword ptr [rbp - 144]
	cmp r14d, dword ptr [rip + radio_int_2f2ac4]
	jne .L92bee
	mov eax, dword ptr [rbp - 52]
	cmp eax, dword ptr [rip + radio_int_2f2ac8]
	jne .L92bee
	cmp ebx, dword ptr [rip + radio_int_2f2acc]
	je .L92c58
.L92bee:
	cmp dword ptr [rbp - 64], 0
	lea rax, [rip + aNoMusicList]
	lea rcx, [rip + aTrackList]
	mov r15d, dword ptr [rbp - 52]
	mov rdx, qword ptr [rbp - 88]
	mov r9d, ebx
	lea rdi, [rip + aRadioShopClubC]
	mov esi, r14d
	mov r8d, r15d
	cmove rcx, rax
	lea rax, [rip + aOurRing]
	test r12b, r12b
	cmovne rax, rcx
	cmp qword ptr [rbp - 72], 0
	lea rcx, [rip + data_255a86]
	cmovne rcx, rax
	xor eax, eax
	vzeroupper
	call write_log_line
	mov dword ptr [rip + radio_int_2f2ac4], r14d
	mov dword ptr [rip + radio_int_2f2ac8], r15d
	mov dword ptr [rip + radio_int_2f2acc], ebx
.L92c58:
	mov eax, dword ptr [rip + radio_action_request]
	mov qword ptr [rbp - 64], rax
	mov edi, dword ptr [rip + menu_page_number]
	cmp dword ptr [rip + radio_boost_setting], 0
	je .L92c82
	xor eax, eax
	cmp dword ptr [rip + integrity_block_frame], 0
	sete al
	mov dword ptr [rbp - 52], eax
	jmp .L92c89
.L92c82:
	mov dword ptr [rbp - 52], 0
.L92c89:
	cmp dword ptr [rip + int_2f27e4], 0
	push 2
	pop rsi
	jne .L92cb8
	xor ecx, ecx
	cmp dword ptr [rip + is_menu_open], 0
	je .L92cd6
	lea eax, [rdi - 105]
	cmp eax, 4
	ja .L933ee
	push 25
	pop rdx
	bt edx, eax
	jae .L933ee
.L92cb8:
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp dword ptr [rip + is_radio_station_list_needed], 0
	mov ecx, esi
	cmove ecx, r13d
	xor edx, edx
	div ecx
	xor ecx, ecx
	test edx, edx
	sete cl
.L92cd6:
	xor r15d, r15d
	cmp dword ptr [rip + radio_menu_switch_one], 0
	je .L92cf2
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L92cf2
	mov r15d, dword ptr [rip + current_station_name_hash]
.L92cf2:
	cmp r15d, dword ptr [rip + custom_station_id]
	mov qword ptr [rbp - 104], rdi
	jne .L92d18
	test r15d, r15d
	je .L92d1d
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	xor ebx, ebx
	div r13d
	test edx, edx
	sete bl
	jmp .L92d1f
.L92d18:
	push 1
	pop rbx
	jmp .L92d1f
.L92d1d:
	xor ebx, ebx
.L92d1f:
	or ebx, ecx
	cmp dword ptr [rip + radio_page_option_value], 0
	je .L92d61
	mov eax, dword ptr [rip + integrity_block_frame]
	xor ecx, ecx
	mov r12d, 944027424
	test eax, eax
	setne dl
	cmovne r12d, ecx
	cmp r12d, dword ptr [rip + second_custom_station_id]
	setne al
	or dl, al
	jne .L92d6e
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	div r13d
	test edx, edx
	sete al
	jmp .L92d6e
.L92d61:
	cmp dword ptr [rip + second_custom_station_id], 0
	setne al
	xor r12d, r12d
.L92d6e:
	movzx eax, al
	or ebx, eax
	vzeroupper
	call get_custom_track_count
	movzx ecx, byte ptr [rip + radio_station_heard_mask]
	mov r9d, eax
	lea rax, [rip + venue_station_slots]
	xor edx, edx
	not ecx
.L92d90:
	cmp rdx, 8
	je .L92dbe
	cmp rdx, r9
	shrx edi, ecx, edx
	setb sil
	cmp dword ptr [rax], 0
	setne r8b
	and dil, sil
	inc rdx
	add rax, 4
	xor dil, r8b
	movzx esi, dil
	or ebx, esi
	jmp .L92d90
.L92dbe:
	cmp dword ptr [rip + is_custom_radio_enabled], 0
	je .L92ddb
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	div r13d
	xor eax, eax
	test edx, edx
	sete al
	or ebx, eax
.L92ddb:
	vmovdqu ymm0, ymmword ptr [rip + radio_block_2f2800]
	vmovdqu ymm1, ymmword ptr [rip + radio_block_2f2830]
	vperm2i128 ymm2, ymm0, ymm1, 49
	vinserti128 ymm0, ymm0, xmm1, 1
	vpblendd ymm0, ymm0, ymm2, 204
	vptest ymm0, ymm0
	je .L92e1a
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	xor r14d, r14d
	div r13d
	test edx, edx
	sete r14b
	jmp .L92e1d
.L92e1a:
	xor r14d, r14d
.L92e1d:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	div r13d
	mov qword ptr [rbp - 80], r9
	test edx, edx
	jne .L92e3d
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L930fd
.L92e3d:
	cmp dword ptr [rbp - 64], 0
	jne .L92e69
	or ebx, r14d
	jne .L92e69
	cmp dword ptr [rip + current_station_track_hash], 0
	jne .L92e69
	cmp dword ptr [rip + previous_station_track_hash], 0
	jne .L92e69
	mov eax, dword ptr [rbp - 52]
	cmp eax, dword ptr [rip + radio_last_seen_value]
	je .L9523c
.L92e69:
	vzeroupper
	call get_radio_station_list
	mov dword ptr [rip + radio_action_request], 0
	mov qword ptr [rbp - 48], rax
	test rax, rax
	je .L930bb
	cmp dword ptr [rip + custom_station_id], 0
	je .L92ec0
	cmp r15d, dword ptr [rip + custom_station_id]
	je .L92ec0
	lea rdi, [rbp - 208]
	lea rsi, [rbp - 188]
	call get_player_position
	test eax, eax
	je .L92ec0
	mov esi, dword ptr [rip + custom_station_id]
	mov rdi, qword ptr [rbp - 48]
	call retune_after_custom_station_off
.L92ec0:
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [rip + custom_station_id]
	lea rcx, [rip + radio_data_2cb364]
	lea r8, [rip + radio_data_2f2928]
	mov esi, r15d
	mov r9d, 99000
	call set_custom_station_state
	cmp dword ptr [rip + second_custom_station_id], 0
	je .L92f1f
	cmp r12d, dword ptr [rip + second_custom_station_id]
	je .L92f1f
	lea rdi, [rbp - 208]
	lea rsi, [rbp - 188]
	call get_player_position
	test eax, eax
	je .L92f1f
	mov esi, dword ptr [rip + second_custom_station_id]
	mov rdi, qword ptr [rbp - 48]
	call retune_after_custom_station_off
.L92f1f:
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [rip + second_custom_station_id]
	lea rcx, [rip + radio_data_2cb368]
	lea r8, [rip + radio_data_2f2934]
	mov esi, r12d
	mov r9d, 99001
	call set_custom_station_state
	mov rdx, qword ptr [rbp - 80]
	lea rax, [rip + data_266790]
	lea r15, [rip + venue_station_slots]
	lea rbx, [rip + data_2f2940]
	lea r13, [rip + radio_data_2f2960]
	xor r14d, r14d
.L92f69:
	cmp r14, 8
	je .L930bb
	mov qword ptr [rbp - 88], rbx
	mov qword ptr [rbp - 96], rax
	cmp r14, rdx
	jae .L92fa9
	mov ebx, dword ptr [rax]
	cmp dword ptr [r15], 0
	jne .L92fab
	mov r12, qword ptr [rbp - 48]
	mov esi, ebx
	mov rdi, r12
	call find_station_index_by_hash
	mov rdi, r12
	mov esi, eax
	call get_station_by_index
	mov rdx, qword ptr [rbp - 80]
	mov r12, rax
	jmp .L92fae
.L92fa9:
	xor ebx, ebx
.L92fab:
	xor r12d, r12d
.L92fae:
	mov eax, dword ptr [r15]
	cmp r14, rdx
	jb .L92fe5
	test eax, eax
	je .L92fe5
	lea rdi, [rbp - 208]
	lea rsi, [rbp - 188]
	call get_player_position
	mov rdx, qword ptr [rbp - 80]
	test eax, eax
	je .L92fe5
	mov esi, dword ptr [r15]
	mov rdi, qword ptr [rbp - 48]
	call retune_after_custom_station_off
	mov rdx, qword ptr [rbp - 80]
.L92fe5:
	cmp r14, rdx
	jae .L92ff0
	cmp dword ptr [r15], 0
	je .L9302f
.L92ff0:
	mov esi, ebx
	mov rbx, qword ptr [rbp - 88]
	mov rdi, qword ptr [rbp - 48]
	lea r9d, [r14 + 99002]
	mov rdx, r15
	mov r8, r13
	mov rcx, rbx
	call set_custom_station_state
	mov rdx, qword ptr [rbp - 80]
.L93013:
	mov rax, qword ptr [rbp - 96]
	inc r14
	add r15, 4
	add rbx, 4
	add r13, 12
	add rax, 16
	jmp .L92f69
.L9302f:
	test r12, r12
	je .L9304f
	mov rdi, r12
	call get_station_kind_flags
	mov rdx, qword ptr [rbp - 80]
	cmp eax, 2
	jb .L9304f
	cmp word ptr [r12 + 8], 205
	jb .L92ff0
.L9304f:
	movzx eax, byte ptr [rip + radio_station_heard_mask]
	bt eax, r14d
	jb .L930a2
	lea rcx, [rip + aNotInTheGame]
	test r12, r12
	je .L93085
	mov rdi, r12
	call get_station_kind_flags
	cmp eax, 2
	lea rcx, [rip + aNoClock]
	lea rdx, [rip + aNotHidden]
	cmovb rcx, rdx
.L93085:
	mov edx, ebx
	lea rdi, [rip + aStationsSlotDC]
	mov esi, r14d
	xor eax, eax
	call write_log_line
	mov al, byte ptr [rip + radio_station_heard_mask]
	mov rdx, qword ptr [rbp - 80]
.L930a2:
	push 1
	pop rcx
	mov rbx, qword ptr [rbp - 88]
	shlx ecx, ecx, r14d
	or cl, al
	mov byte ptr [rip + radio_station_heard_mask], cl
	jmp .L93013
.L930bb:
	cmp dword ptr [rip + is_custom_radio_enabled], 0
	jne .L930cb
	mov byte ptr [rip + radio_station_heard_mask], 0
.L930cb:
	cmp dword ptr [rip + second_custom_station_id], 0
	je .L930dd
	push 1
	pop r12
	jmp .L9327c
.L930dd:
	cmp dword ptr [rip + is_custom_radio_enabled], 0
	je .L93279
	xor r12d, r12d
	cmp dword ptr [rip + integrity_block_frame], 0
	sete r12b
	jmp .L9327c
.L930fd:
	cmp dword ptr [rip + game_blocking_state_flags], 0
	jne .L92e3d
	mov eax, dword ptr [rbp - 52]
	cmp eax, dword ptr [rip + radio_last_seen_value]
	jne .L92e3d
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + radio_last_change_frame]
	cmp eax, 61
	jb .L92e3d
	vzeroupper
	call get_radio_station_list
	test rax, rax
	je .L92e3d
	mov rdi, rax
	call find_station_track_list
	test rax, rax
	je .L952dd
	cmp byte ptr [rax + 983], 0
	setne al
	jmp .L952df
.L9315f:
	xor eax, eax
.L93161:
	mov rcx, qword ptr [rbp - 312]
	cmp rax, qword ptr [rip + radio_last_vehicle]
	jne .L93198
	cmp rcx, qword ptr [rip + radio_long_2f2aa8]
	jne .L93198
	mov edx, dword ptr [rip + radio_player_switch]
	cmp edx, dword ptr [rip + radio_int_2f2ab0]
	jne .L93198
	mov edx, dword ptr [rip + radio_change_seen_at]
	test edx, edx
	je .L925a7
	jmp .L931cf
.L93198:
	mov qword ptr [rip + radio_last_vehicle], rax
	mov qword ptr [rip + radio_long_2f2aa8], rcx
	mov edx, dword ptr [rip + radio_player_switch]
	mov dword ptr [rip + radio_int_2f2ab0], edx
	mov edx, dword ptr [rip + menu_frame_counter]
	and dword ptr [rip + radio_apply_started_at], 0
	and dword ptr [rip + radio_int_2f2abc], 0
	or edx, 1
	mov dword ptr [rip + radio_change_seen_at], edx
.L931cf:
	or rcx, rax
	je .L925a7
	mov eax, dword ptr [rip + radio_apply_started_at]
	test eax, eax
	je .L931f3
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	cmp ecx, 45
	jb .L925a7
.L931f3:
	mov ebx, dword ptr [rip + menu_frame_counter]
	sub ebx, edx
	call get_radio_station_list
	mov esi, dword ptr [rip + radio_player_switch]
	lea rdx, [rbp - 480]
	mov rdi, rax
	call pick_replacement_station
	lea rdi, [rbp - 320]
	mov r14, rax
	call get_entity_from_handle
	test rax, rax
	je .L93402
	push 1
	pop rsi
	mov ecx, GAME_CODE_6C8510
	mov rdi, rax
	xor edx, edx
	xor r13d, r13d
	call rcx
	test rax, rax
	je .L93405
	cmp byte ptr [rax + 983], 0
	mov qword ptr [rbp - 48], rax
	je .L9532d
	mov rdi, rax
	add rdi, 448
	call read_pointer_checked
	cmp rax, r14
	mov r13b, 1
	mov al, 1
	sete r15b
	jmp .L93412
.L93279:
	xor r12d, r12d
.L9327c:
	mov r13, qword ptr [rbp - 64]
	call get_helper_shared_block
	mov rbx, rax
	call get_media_mailbox
	test rax, rax
	mov r15, rax
	sete al
	or al, r12b
	jne .L932a3
	mov dword ptr [r15 + 68], 0
.L932a3:
	test r12d, r12d
	sete al
	test rbx, rbx
	sete cl
	or cl, al
	test r15, r15
	setne al
	or al, cl
	jne .L9331e
	push 16
	pop rsi
	mov eax, GAME_CODE_9D0100
	mov edi, 66048
	call rax
	test rax, rax
	je .L933db
	mov r15, rax
	mov ecx, 16512
	xor eax, eax
	mov rdi, r15
	mov rsi, r15
	rep stosd dword ptr es:[rdi], eax
	lea rax, [r15 + 512]
	lea rdi, [rip + aPlayerBoxXRing]
	mov qword ptr [r15 + 88], rax
	mov rax, r15
	mov dword ptr [r15 + 84], 65536
	shr rax, 32
	mov dword ptr [rbx + 120], eax
	lock
	or dword ptr [rsp - 64], 0
	mov dword ptr [rbx + 116], r15d
	xor eax, eax
	mov rdx, qword ptr [r15 + 88]
	call write_log_line
.L9331e:
	test r12d, r12d
	sete al
	test r15, r15
	sete cl
	or cl, al
	jne .L933cd
	mov eax, dword ptr [r15 + 108]
	or eax, dword ptr [r15 + 112]
	jne .L93371
	push 16
	pop rsi
	mov eax, GAME_CODE_9D0100
	mov edi, 65536
	call rax
	mov rcx, rax
	lea rdi, [rip + aPlayerCoverBuf]
	mov rsi, rax
	shr rcx, 32
	mov dword ptr [r15 + 112], ecx
	lock
	or dword ptr [rsp - 64], 0
	mov dword ptr [r15 + 108], eax
	xor eax, eax
	call write_log_line
.L93371:
	cmp dword ptr [rip + is_custom_radio_enabled], 0
	je .L93512
	mov eax, dword ptr [r15 + 120]
	or eax, dword ptr [r15 + 124]
	jne .L93512
	push 16
	pop rsi
	mov eax, GAME_CODE_9D0100
	mov edi, 656
	call rax
	test rax, rax
	je .L93502
	mov rsi, rax
	mov ecx, 656
	xor eax, eax
	mov rdi, rsi
	rep stosb byte ptr es:[rdi], al
	mov rax, rsi
	shr rax, 32
	mov dword ptr [r15 + 124], eax
	lock
	or dword ptr [rsp - 64], 0
	mov dword ptr [r15 + 120], esi
	jmp .L93504
.L933cd:
	test r12d, r12d
	jne .L93512
	jmp .L93565
.L933db:
	lea rdi, [rip + aPlayerBoxAlloc]
	xor eax, eax
	call write_log_line
	jmp .L935b1
.L933ee:
	lea eax, [rdi - 200]
	cmp eax, 4
	jbe .L92cb8
	jmp .L92cd6
.L93402:
	xor r13d, r13d
.L93405:
	mov qword ptr [rbp - 48], 0
	xor eax, eax
.L9340f:
	xor r15d, r15d
.L93412:
	mov r12d, dword ptr [rip + radio_int_2f2abc]
	test r14, r14
	sete cl
	cmp r12d, 3
	setge dl
	or dl, r15b
	or dl, cl
	cmp ebx, 361
	setge cl
	or cl, dl
	cmp cl, 1
	jne .L934a1
	mov rdi, r14
	call get_station_name_hash
	mov esi, eax
	test r14, r14
	lea rax, [rip + aNotOnTheWheelS]
	lea rcx, [rip + aNotTunedGaveUp]
	lea r8, [rip + aTuned]
	cmove rcx, rax
	test r15b, r15b
	mov eax, ebx
	cmove r8, rcx
	mov ecx, dword ptr [rip + radio_player_switch]
	cdq
	push 30
	pop rdi
	idiv edi
	mov rdx, r8
	mov r8, qword ptr [rbp - 48]
	lea rdi, [rip + aRadioEveryCarX]
	mov r9d, r12d
	mov dword ptr [rsp], eax
	xor eax, eax
	call write_log_line
	and dword ptr [rip + radio_change_seen_at], 0
	push 15
	pop r13
	jmp .L925a7
.L934a1:
	cmp ebx, 151
	setge cl
	or r13b, cl
	and al, r13b
	cmp al, 1
	push 15
	pop r13
	jne .L925a7
	mov rdi, r14
	call get_station_name_hash
	mov ebx, eax
	push 1
	pop rdx
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r14
	call query_station_track
	mov edx, eax
	lea rdi, [rip + aRadioEveryCarT]
	mov rsi, rbx
	xor eax, eax
	call write_log_line
	mov eax, dword ptr [rip + menu_frame_counter]
	inc dword ptr [rip + radio_int_2f2abc]
	or eax, 1
	mov dword ptr [rip + radio_apply_started_at], eax
	jmp .L925a7
.L93502:
	xor esi, esi
.L93504:
	lea rdi, [rip + aStationsBoxX]
	xor eax, eax
	call write_log_line
.L93512:
	cmp dword ptr [rip + is_custom_radio_enabled], 0
	je .L93565
	call get_media_track_block
	test rax, rax
	je .L93565
	mov rbx, rax
	xor r13d, r13d
	mov r14d, GAME_CODE_9D0100
.L93531:
	mov eax, dword ptr [rbx]
	cmp eax, 826430293
	jne .L93565
	mov eax, dword ptr [rbx + 8]
	cmp r13, rax
	jae .L93565
	cmp r13, 8
	jae .L93565
	cmp qword ptr [rbx + 8*r13 + 16], 0
	jne .L93560
	mov edi, 65536
	push 16
	pop rsi
	call r14
	mov qword ptr [rbx + 8*r13 + 16], rax
.L93560:
	inc r13
	jmp .L93531
.L93565:
	mov r13, qword ptr [rbp - 64]
	test r15, r15
	je .L935b1
	cmp r12d, dword ptr [r15 + 100]
	je .L935b1
	test r12d, r12d
	je .L9358e
	mov eax, dword ptr [r15 + 52]
	lea rsi, [rip + data_249bf3]
	mov dword ptr [r15 + 96], eax
	inc dword ptr [r15 + 104]
	jmp .L93595
.L9358e:
	lea rsi, [rip + data_2547e2]
.L93595:
	lock
	or dword ptr [rsp - 64], 0
	mov dword ptr [r15 + 100], r12d
	lea rdi, [rip + aPlayerRingSGen]
	xor eax, eax
	mov edx, dword ptr [r15 + 104]
	call write_log_line
.L935b1:
	cmp dword ptr [rip + second_custom_station_id], 0
	jne .L935cd
	cmp dword ptr [rip + is_custom_radio_enabled], 0
	jne .L935cd
	mov dword ptr [rip + is_radio_paused_custom], 0
.L935cd:
	cmp r13d, 13
	jne .L935db
	inc byte ptr [rip + radio_byte_2f29c0]
	jmp .L935f0
.L935db:
	lea eax, [r13 - 7]
	cmp eax, 2
	ja .L935f3
	add r13d, -6
	mov edi, r13d
	call send_player_command
.L935f0:
	xor r13d, r13d
.L935f3:
	cmp dword ptr [rip + is_radio_paused_custom], 0
	je .L93621
	cmp r13d, 10
	ja .L93621
	mov eax, 1058
	bt eax, r13d
	jae .L93621
	xor edi, edi
	cmp r13d, 1
	setne dil
	inc edi
	call send_player_command
	xor r13d, r13d
.L93621:
	cmp dword ptr [rip + is_radio_paused_custom], 0
	lea ecx, [r13 - 11]
	sete al
	cmp ecx, 2
	setae cl
	or cl, al
	jne .L93672
	xor eax, eax
	cmp r13d, 11
	sete al
	xor eax, 7
	cmp dword ptr [rip + int_2f29c4], 0
	jle .L93659
	mov edi, dword ptr [rip + int_2f29c4]
	shl edi, 8
	jmp .L9365e
.L93659:
	mov edi, 2560
.L9365e:
	or edi, eax
	call send_player_command
	xor r13d, r13d
	mov dword ptr [rip + int_2f29c4], 0
.L93672:
	mov r15d, dword ptr [rip + custom_station_id]
	xor r14d, r14d
	test r15d, r15d
	setne r12b
	call get_helper_shared_block
	test rax, rax
	mov rbx, rax
	sete al
	or al, r12b
	je .L936a0
	test rbx, rbx
	jne .L936a7
	jmp .L93776
.L936a0:
	mov dword ptr [rbx + 68], 0
.L936a7:
	mov eax, dword ptr [rbx + 100]
	mov r14b, r12b
	cmp eax, r14d
	je .L93776
	test r15d, r15d
	je .L9374c
	cmp qword ptr [rbx + 88], 0
	jne .L936ff
	push 16
	pop rsi
	mov eax, GAME_CODE_9D0100
	mov edi, 65536
	call rax
	test rax, rax
	je .L950ca
	mov rdx, rax
	mov ecx, 16384
	xor eax, eax
	mov rdi, rdx
	rep stosd dword ptr es:[rdi], eax
	mov dword ptr [rbx + 84], 0
	mov qword ptr [rbx + 88], rdx
	mov dword ptr [rbx + 84], 65536
.L936ff:
	mov eax, dword ptr [rbx + 108]
	or eax, dword ptr [rbx + 112]
	jne .L9373a
	push 16
	pop rsi
	mov eax, GAME_CODE_9D0100
	mov edi, 65536
	call rax
	mov rcx, rax
	lea rdi, [rip + aAirplayCoverBu]
	mov rsi, rax
	shr rcx, 32
	mov dword ptr [rbx + 112], ecx
	lock
	or dword ptr [rsp - 64], 0
	mov dword ptr [rbx + 108], eax
	xor eax, eax
	call write_log_line
.L9373a:
	mov eax, dword ptr [rbx + 52]
	lea rcx, [rip + data_249bf3]
	mov dword ptr [rbx + 96], eax
	inc dword ptr [rbx + 104]
	jmp .L93753
.L9374c:
	lea rcx, [rip + data_2547e2]
.L93753:
	lock
	or dword ptr [rsp - 64], 0
	mov dword ptr [rbx + 100], r14d
	lea rdi, [rip + aAirplayRingXDB]
	xor eax, eax
	mov rsi, qword ptr [rbx + 88]
	mov edx, dword ptr [rbx + 84]
	mov r8d, dword ptr [rbx + 104]
	call write_log_line
.L93776:
	cmp dword ptr [rip + custom_station_id], 0
	jne .L93789
	mov dword ptr [rip + is_radio_track_timer_on], 0
.L93789:
	cmp dword ptr [rip + custom_station_id], 0
	jne .L937af
	cmp dword ptr [rip + second_custom_station_id], 0
	jne .L937af
	cmp dword ptr [rip + is_custom_radio_enabled], 0
	jne .L937af
	xor edi, edi
	xor esi, esi
	xor edx, edx
	call update_now_playing_labels
.L937af:
	cmp r13d, 6
	jne .L937e4
	and dword ptr [rip + radio_int_2f29c8], 0
	call get_helper_shared_block
	test rax, rax
	je .L937d9
	call get_helper_shared_block
	mov eax, dword ptr [rax + 16]
	cmp eax, 1
	push 5
	pop rdi
	sbb edi, 0
	jmp .L937dc
.L937d9:
	push 4
	pop rdi
.L937dc:
	call send_airplay_command
	xor r13d, r13d
.L937e4:
	cmp dword ptr [rip + is_radio_track_timer_on], 0
	je .L93812
	cmp r13d, 10
	ja .L93812
	mov eax, 1058
	bt eax, r13d
	jae .L93812
	xor edi, edi
	cmp r13d, 1
	setne dil
	inc edi
	call send_airplay_command
	xor r13d, r13d
.L93812:
	lea eax, [r13 - 11]
	xor ebx, ebx
	cmp eax, 2
	cmovae ebx, r13d
	cmp dword ptr [rip + is_radio_track_timer_on], 0
	cmove ebx, r13d
	cmp qword ptr [rbp - 48], 0
	je .L9523c
	lea rdi, [rbp - 208]
	lea rsi, [rbp - 188]
	call get_player_position
	test eax, eax
	je .L9523c
	lea r15, [rbp - 176]
	mov qword ptr [rbp - 88], rbx
	vpxor xmm0, xmm0, xmm0
	lea rbx, [rbp - 128]
	mov edi, NATIVE_GET_PLAYER_RADIO_STATION_INDEX
	xor esi, esi
	xor edx, edx
	xor r13d, r13d
	mov rcx, r15
	vmovdqa xmmword ptr [rbx], xmm0
	vmovdqa xmmword ptr [r15], xmm0
	call call_native_guarded
	mov rdi, qword ptr [rbp - 48]
	mov r14d, dword ptr [r15]
	call get_station_count
	and qword ptr [r15], 0
	mov r12d, eax
	mov qword ptr [rbx], 1
	push 1
	pop rdx
	mov edi, NATIVE_GET_PLAYER_RADIO_STATION_HAS_STARTED
	mov rsi, rbx
	mov rcx, r15
	mov dword ptr [rbp - 64], edx
	call call_native_guarded
	test byte ptr [r15], 1
	mov r15d, r14d
	mov r14d, 0
	je .L938ce
	mov rdi, qword ptr [rbp - 48]
	mov esi, r15d
	call get_station_by_index
	mov r14, rax
.L938ce:
	push 4
	pop rax
	mov dword ptr [rbp - 108], eax
	cmp dword ptr [rip + locked_station_name_hash], 0
	setne al
.L938de:
	test al, 1
	je .L93914
	cmp r13d, r12d
	jae .L93914
	mov rdi, qword ptr [rbp - 48]
	mov esi, r13d
	call get_station_by_index
	mov rdi, rax
	mov rbx, rax
	call get_station_name_hash
	cmp eax, dword ptr [rip + locked_station_name_hash]
	setne al
	cmove r14, rbx
	cmove r15d, r13d
	inc r13d
	jmp .L938de
.L93914:
	and qword ptr [rbp - 128], 0
	mov rdi, r14
	mov dword ptr [rbp - 80], r15d
	call get_station_name_hash
	mov r15d, dword ptr [rip + current_station_track_hash]
	mov dword ptr [rbp - 96], eax
	mov qword ptr [rbp - 72], r14
	test r15d, r15d
	je .L93b66
	xor r14d, r14d
	xor ebx, ebx
	xor r13d, r13d
.L93944:
	cmp ebx, r12d
	jae .L9396f
	test r13, r13
	jne .L9396f
	mov rdi, qword ptr [rbp - 48]
	mov esi, ebx
	call get_station_by_index
	mov rdi, rax
	mov r13, rax
	call get_station_name_hash
	cmp eax, r15d
	cmovne r13, r14
	inc ebx
	jmp .L93944
.L9396f:
	mov rdi, r13
	call get_radio_station_object
	mov rbx, rax
	mov eax, dword ptr [rip + station_request_retry_count]
	test r13, r13
	je .L939b6
	mov r14, qword ptr [rbp - 72]
	dec eax
	mov dword ptr [rip + station_request_retry_count], eax
	je .L939d8
	test rbx, rbx
	je .L93b66
	lea rdi, [rbx + 760]
	call read_pointer_checked
	cmp rax, qword ptr [rip + requested_station_track_list]
	je .L939bd
	jmp .L93b66
.L939b6:
	mov r14, qword ptr [rbp - 72]
	mov dword ptr [rbp - 64], eax
.L939bd:
	test rbx, rbx
	setne al
	cmp dword ptr [rbp - 64], 0
	setne cl
	and cl, al
	cmp cl, 1
	jne .L939d8
	mov byte ptr [rbx + 938], 0
.L939d8:
	mov eax, dword ptr [rip + current_station_track_hash]
	lea rsi, [rbp - 128]
	mov qword ptr [rsi], rax
	push 1
	pop rdx
	lea rcx, [rbp - 176]
	mov edi, NATIVE_UNFREEZE_RADIO_STATION
	call call_native_guarded
	cmp dword ptr [rip + station_request_retry_count], 0
	mov esi, dword ptr [rip + current_station_track_hash]
	lea rax, [rip + aTimeout]
	lea rdx, [rip + aSongStarted]
	lea rdi, [rip + aRadioStationXR]
	cmove rdx, rax
	xor eax, eax
	call write_log_line
	mov eax, dword ptr [rip + current_station_track_hash]
	cmp eax, dword ptr [rip + custom_station_id]
	je .L93a3c
	cmp eax, dword ptr [rip + second_custom_station_id]
	jne .L93a9d
.L93a3c:
	cmp dword ptr [rip + station_request_retry_count], 0
	je .L93a4e
	and dword ptr [rip + radio_int_2f29cc], 0
	jmp .L93a9d
.L93a4e:
	cmp dword ptr [rip + locked_station_name_hash], 0
	jne .L93a9d
	mov esi, dword ptr [rip + radio_int_2f29cc]
	inc esi
	mov dword ptr [rip + radio_int_2f29cc], esi
	cmp esi, 5
	mov eax, dword ptr [rip + menu_frame_counter]
	push 5
	pop rcx
	cmovb ecx, esi
	push 15
	pop rdx
	shlx edx, edx, ecx
	lea rdi, [rip + aAirplayCarrier]
	imul ecx, edx, 30
	lea eax, [rax + rcx - 30]
	mov dword ptr [rip + radio_retry_at], eax
	xor eax, eax
	call write_log_line
	mov eax, dword ptr [rip + current_station_track_hash]
.L93a9d:
	mov ecx, dword ptr [rip + station_request_retry_count]
	cmp dword ptr [rip + received_radio_track_index], eax
	jne .L93b0d
	test ecx, ecx
	je .L93b0d
	vmovss xmm0, dword ptr [rip + received_radio_track_offset]
	vucomiss xmm0, dword ptr [rip + int_240138]
	jbe .L93b0d
	lea rbx, [rbp - 176]
	mov eax, eax
	lea rsi, [rbp - 128]
	and qword ptr [rbx], 0
	mov qword ptr [rsi], rax
	vmovd eax, xmm0
	mov qword ptr [rsi + 8], rax
	push 2
	pop rdx
	mov edi, NATIVE_SKIP_RADIO_STATION_FORWARD
	mov rcx, rbx
	vmovss dword ptr [rbp - 64], xmm0
	call call_native_guarded
	vcvttss2si esi, dword ptr [rbp - 64]
	mov edx, dword ptr [rbx]
	lea rdi, [rip + aRadioBack10SOn]
	xor eax, eax
	call write_log_line
	mov ecx, dword ptr [rip + station_request_retry_count]
.L93b0d:
	test ecx, ecx
	jne .L93b58
	test r13, r13
	je .L93b58
	mov eax, dword ptr [rip + current_station_track_hash]
	mov rcx, qword ptr [rip + requested_station_track_list]
	mov dword ptr [rip + radio_data_wait_frames], 90
	mov dword ptr [rip + previous_station_track_hash], eax
	mov qword ptr [rip + radio_long_2eb850], rcx
	cmp dword ptr [rip + received_radio_track_index], eax
	je .L93b48
	vxorps xmm0, xmm0, xmm0
	jmp .L93b50
.L93b48:
	vmovss xmm0, dword ptr [rip + received_radio_track_offset]
.L93b50:
	vmovss dword ptr [rip + radio_int_2eb85c], xmm0
.L93b58:
	and dword ptr [rip + received_radio_track_index], 0
	and dword ptr [rip + current_station_track_hash], 0
.L93b66:
	mov r15d, dword ptr [rip + previous_station_track_hash]
	test r15d, r15d
	je .L93ce8
	cmp dword ptr [rip + current_station_track_hash], 0
	jne .L93ce8
	xor r14d, r14d
	xor r13d, r13d
	xor ebx, ebx
.L93b8b:
	cmp r13d, r12d
	jae .L93bb8
	test rbx, rbx
	jne .L93bb8
	mov rdi, qword ptr [rbp - 48]
	mov esi, r13d
	call get_station_by_index
	mov rdi, rax
	mov rbx, rax
	call get_station_name_hash
	cmp eax, r15d
	cmovne rbx, r14
	inc r13d
	jmp .L93b8b
.L93bb8:
	mov rdi, rbx
	call get_radio_station_object
	mov r13, rax
	test rax, rax
	je .L93be1
	lea rdi, [r13 + 760]
	call read_pointer_checked
	cmp rax, qword ptr [rip + radio_long_2eb850]
	sete r15b
	jmp .L93be4
.L93be1:
	xor r15d, r15d
.L93be4:
	mov r14, qword ptr [rbp - 72]
	test rbx, rbx
	sete al
	or al, r15b
	test al, 1
	jne .L93c01
	dec dword ptr [rip + radio_data_wait_frames]
	jne .L93ce8
.L93c01:
	test r13, r13
	je .L93c0e
	mov byte ptr [r13 + 938], 0
.L93c0e:
	vmovss xmm0, dword ptr [rip + radio_int_2eb85c]
	vucomiss xmm0, dword ptr [rip + int_240138]
	seta al
	and al, r15b
	cmp al, 1
	push 15
	pop r14
	jne .L93c61
	mov eax, dword ptr [rip + previous_station_track_hash]
	lea rcx, [rbp - 176]
	lea rsi, [rbp - 128]
	and qword ptr [rcx], 0
	mov qword ptr [rsi], rax
	vmovd eax, xmm0
	mov qword ptr [rsi + 8], rax
	push 2
	pop rdx
	mov edi, NATIVE_SKIP_RADIO_STATION_FORWARD
	call call_native_guarded
	vmovss xmm0, dword ptr [rip + radio_int_2eb85c]
.L93c61:
	mov esi, dword ptr [rip + previous_station_track_hash]
	vcvttss2si ecx, xmm0
	lea rax, [rip + aSongStarted]
	lea rdx, [rip + aSongNeverCame]
	test r15b, r15b
	lea rdi, [rip + aRadioStationXA]
	cmovne rdx, rax
	xor eax, eax
	xor ebx, ebx
	call write_log_line
	mov eax, dword ptr [rip + previous_station_track_hash]
	cmp eax, dword ptr [rip + custom_station_id]
	je .L93ca6
	cmp eax, dword ptr [rip + second_custom_station_id]
	jne .L93cdd
.L93ca6:
	mov eax, dword ptr [rip + radio_int_2f29cc]
	inc eax
	test r15b, r15b
	cmove ebx, eax
	mov dword ptr [rip + radio_int_2f29cc], ebx
	jne .L93cdd
	mov ecx, dword ptr [rip + menu_frame_counter]
	cmp eax, 5
	push 5
	pop rdx
	cmovae eax, edx
	shlx eax, r14d, eax
	imul eax, eax, 30
	lea eax, [rax + rcx - 30]
	mov dword ptr [rip + radio_retry_at], eax
.L93cdd:
	and dword ptr [rip + previous_station_track_hash], 0
	mov r14, qword ptr [rbp - 72]
.L93ce8:
	mov eax, dword ptr [rbp - 52]
	cmp eax, dword ptr [rip + radio_last_seen_value]
	je .L93d78
	mov rdi, qword ptr [rbp - 48]
	call find_station_track_list
	mov rbx, rax
	test rax, rax
	je .L93d16
	lea rdi, [rbx + 448]
	call read_pointer_checked
	jmp .L93d18
.L93d16:
	xor eax, eax
.L93d18:
	cmp dword ptr [rbp - 52], 0
	je .L93d3e
	mov rsi, r14
	test r14, r14
	jne .L93d40
	mov rsi, rax
	test rax, rax
	jne .L93d40
	mov rdi, qword ptr [rbp - 48]
	xor esi, esi
	call get_station_by_index
	mov rsi, rax
	jmp .L93d40
.L93d3e:
	xor esi, esi
.L93d40:
	mov r15d, dword ptr [rbp - 52]
	mov rdi, rbx
	mov edx, r15d
	call query_station_track
	mov ecx, eax
	lea rdi, [rip + aRadioOnFootDRa]
	mov esi, r15d
	mov rdx, rbx
	xor eax, eax
	call write_log_line
	mov dword ptr [rip + radio_last_seen_value], r15d
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + radio_last_change_frame], eax
.L93d78:
	mov rbx, qword ptr [rbp - 88]
	mov r15d, dword ptr [rbp - 80]
	mov r13d, dword ptr [rbp - 96]
	test ebx, ebx
	je .L93e92
	cmp ebx, 12
	ja .L94af0
	mov eax, 6178
	bt eax, ebx
	jae .L94af0
	xor edx, edx
.L93da5:
	mov eax, r13d
	mov qword ptr [rbp - 64], rax
	cmp ebx, 11
	ja .L94a3b
	mov eax, 2082
	bt eax, ebx
	jae .L94a3b
	mov edi, NATIVE_GET_CURRENT_TRACK_TIME_REMAINING
	mov esi, r13d
	call read_float_native
	cmp dword ptr [rip + int_2f29c4], 0
	jle .L93de3
	vcvtsi2ss xmm1, xmm15, dword ptr [rip + int_2f29c4]
	jmp .L93deb
.L93de3:
	vmovss xmm1, dword ptr [rip + int_23fd18]
.L93deb:
	vaddss xmm2, xmm0, dword ptr [rip + int_2407e8]
	mov r15, qword ptr [rbp - 64]
	vmovaps xmm0, xmm2
	cmp ebx, 1
	je .L93e08
	vmovss xmm0, dword ptr [rip + int_24014c]
.L93e08:
	xor eax, eax
	cmp ebx, 11
	jne .L93e13
	vminss xmm0, xmm2, xmm1
.L93e13:
	je .L93e1b
	mov eax, dword ptr [rip + int_2f29c4]
.L93e1b:
	vxorps xmm1, xmm1, xmm1
	mov rdi, r14
	mov dword ptr [rip + int_2f29c4], eax
	vmaxss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 88], xmm0
	call get_radio_station_object
	test rax, rax
	je .L93e42
	mov byte ptr [rax + 938], 0
.L93e42:
	vmovd xmm0, dword ptr [rbp - 88]
	mov qword ptr [rbp - 128], r15
	vmovd eax, xmm0
	mov qword ptr [rbp - 120], rax
	test r14, r14
	je .L93e70
	lea rsi, [rbp - 128]
	push 2
	pop rdx
	lea rcx, [rbp - 176]
	mov edi, NATIVE_SKIP_RADIO_STATION_FORWARD
	call call_native_guarded
.L93e70:
	vcvttss2si esi, dword ptr [rbp - 88]
	cmp r14, 1
	lea rdi, [rip + aRadioSkipDSOnX]
	mov rdx, r15
	sbb ecx, ecx
	or ecx, dword ptr [rbp - 176]
.L93e8b:
	xor eax, eax
	call write_log_line
.L93e92:
	mov rdi, r14
	call get_station_data
	xor ebx, ebx
	test rax, rax
	push 15
	pop r15
	je .L93eba
	cmp byte ptr [rax], 15
	jne .L93eba
	mov edi, dword ptr [rax + 16]
	push 12
	pop rsi
	call find_audio_metadata_of_type
	mov r12, rax
	jmp .L93ebd
.L93eba:
	xor r12d, r12d
.L93ebd:
	test r14, r14
	je .L93ef6
	mov edi, NATIVE_GET_CURRENT_TRACK_TIME
	mov esi, r13d
	call read_float_native
	vmulss xmm0, xmm0, dword ptr [rip + int_23fc90]
	mov edi, NATIVE_GET_CURRENT_TRACK_DURATION
	mov esi, r13d
	vcvttss2si ebx, xmm0
	call read_float_native
	vmulss xmm0, xmm0, dword ptr [rip + int_23fc90]
	vcvttss2si esi, xmm0
	jmp .L93eff
.L93ef6:
	mov dword ptr [rbp - 80], 255
	xor esi, esi
.L93eff:
	mov eax, dword ptr [rip + is_radio_paused_custom]
	or eax, dword ptr [rip + is_radio_track_timer_on]
	cmp r12, qword ptr [rip + current_radio_track_id]
	je .L93f9f
	cmp qword ptr [rip + current_radio_track_id], 0
	je .L93f9f
	cmp dword ptr [rip + current_radio_station_index], 0
	js .L93f9f
	mov ecx, dword ptr [rip + current_radio_station_index]
	cmp ecx, 254
	jg .L93f9f
	test eax, eax
	jne .L93f9f
	mov rax, qword ptr [rip + radio_shared_block]
	cmp dword ptr [rax + 264], 0
	jne .L93f98
	mov ecx, dword ptr [rax + 256]
	lea edx, [rcx + 1]
	and ecx, 15
	mov dword ptr [rax + 256], edx
	shl ecx, 4
	mov rdx, qword ptr [rip + current_radio_track_id]
	mov edi, dword ptr [rip + current_radio_station_index]
	mov qword ptr [rax + rcx], rdx
	mov byte ptr [rax + rcx + 8], dil
	and dword ptr [rax + rcx + 9], 0
	and dword ptr [rax + rcx + 12], 0
	xor edx, edx
	mov ecx, dword ptr [rax + 260]
	cmp ecx, 16
	setl dl
	add edx, ecx
	mov dword ptr [rax + 260], edx
.L93f98:
	and dword ptr [rax + 264], 0
.L93f9f:
	mov eax, dword ptr [rbp - 80]
	cmp eax, dword ptr [rip + current_radio_station_index]
	jne .L93fb7
	cmp r12, qword ptr [rip + current_radio_track_id]
	je .L946db
.L93fb7:
	inc dword ptr [rip + game_native_call_count]
.L93fbd:
	mov qword ptr [rip + current_radio_track_id], r12
	mov dword ptr [rip + radio_track_position_ms], ebx
	mov dword ptr [rip + radio_int_2cb378], esi
	mov eax, dword ptr [rbp - 80]
	mov dword ptr [rip + current_radio_station_index], eax
	mov eax, dword ptr [GAME_EB99610]
	mov dword ptr [rip + radio_int_2cb388], eax
	call get_media_mailbox
	mov rdi, r14
	mov r12, rax
	call get_station_name_hash
	mov edi, eax
	call get_station_lock_state
	cmp dword ptr [rip + locked_station_name_hash], 0
	mov r14d, eax
	je .L94031
	test r14d, r14d
	jle .L9401e
	mov eax, r14d
	lea rcx, [rip + venue_station_slots]
	mov eax, dword ptr [rcx + 4*rax - 4]
	jmp .L9402b
.L9401e:
	xor eax, eax
	test r14d, r14d
	jne .L9402b
	mov eax, dword ptr [rip + second_custom_station_id]
.L9402b:
	mov dword ptr [rip + third_custom_station_id], eax
.L94031:
	mov edi, dword ptr [rip + third_custom_station_id]
	call find_venue_station_slot
	test eax, eax
	jne .L94061
	cmp dword ptr [rip + third_custom_station_id], 0
	je .L94057
	mov eax, dword ptr [rip + third_custom_station_id]
	cmp eax, dword ptr [rip + second_custom_station_id]
	je .L94061
.L94057:
	mov dword ptr [rip + third_custom_station_id], 0
.L94061:
	test r14d, r14d
	js .L940cf
	or dword ptr [rip + radio_int_2cb394], -1
	push 1
	pop r13
	mov ebx, r14d
.L94074:
	mov ecx, dword ptr [rip + radio_int_2cb394]
	test ebx, ebx
	sets al
	test ecx, ecx
	setns dl
	test al, dl
	push 2
	pop rax
	cmovne r13d, eax
	cmovne ebx, ecx
	test ebx, ebx
	js .L9416f
.L94098:
	cmp r13d, dword ptr [rip + radio_int_2f2b40]
	jne .L940ad
	cmp ebx, dword ptr [rip + radio_int_2cb398]
	je .L941f2
.L940ad:
	lea eax, [r13 - 1]
	cmp eax, 2
	ja .L941ce
	mov eax, eax
	lea rcx, [rip + radio_data_2c73e4]
	movsxd rdx, dword ptr [rcx + 4*rax]
	add rdx, rcx
	jmp .L941d5
.L940cf:
	cmp dword ptr [rip + second_custom_station_id], 0
	jne .L940e5
	cmp dword ptr [rip + is_custom_radio_enabled], 0
	je .L95157
.L940e5:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	div r15d
	test edx, edx
	jne .L9515e
	lea rbx, [rbp - 416]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_LAST_DRIVEN_VEHICLE
	xor esi, esi
	xor edx, edx
	mov rcx, rbx
	vmovaps xmmword ptr [rbx], xmm0
	call call_native_guarded
	mov rdi, rbx
	call get_entity_from_handle
	push -1
	pop rbx
	test rax, rax
	je .L94164
	push 1
	pop rsi
	mov ecx, GAME_CODE_6C8510
	mov rdi, rax
	xor edx, edx
	call rcx
	test rax, rax
	je .L94164
	cmp byte ptr [rax + 983], 0
	je .L94164
	add rax, 448
	mov rdi, rax
	call read_pointer_checked
	mov rdi, rax
	call get_station_name_hash
	mov edi, eax
	call get_station_lock_state
	mov ebx, eax
.L94164:
	mov dword ptr [rip + radio_int_2cb394], ebx
	jmp .L9515e
.L9416f:
	cmp dword ptr [rip + radio_int_2cb36c], 0
	js .L94196
	push 1
	pop rdi
	call is_station_heard_recently
	test eax, eax
	je .L94196
	mov ebx, dword ptr [rip + radio_int_2cb36c]
	push 3
	pop r13
	test ebx, ebx
	jns .L94098
.L94196:
	cmp dword ptr [rip + second_custom_station_id], 0
	je .L94098
	cmp dword ptr [rip + media_selected_item], 0
	jne .L94098
	push 1
	pop rdi
	call is_station_heard_recently
	xor ecx, ecx
	test eax, eax
	push 3
	pop rax
	cmove eax, r13d
	cmovne ebx, ecx
	mov r13d, eax
	jmp .L94098
.L941ce:
	lea rdx, [rip + aNobody]
.L941d5:
	lea rdi, [rip + aPlayerSourceD0]
	mov esi, ebx
	xor eax, eax
	call write_log_line
	mov dword ptr [rip + radio_int_2f2b40], r13d
	mov dword ptr [rip + radio_int_2cb398], ebx
.L941f2:
	not r14d
	test ebx, ebx
	js .L94273
	cmp ebx, dword ptr [rip + media_selected_item]
	je .L94273
	mov al, 1
	mov dword ptr [rip + media_selected_item], ebx
	mov ecx, ebx
	mov byte ptr [rip + radio_byte_2f2b44], al
	mov byte ptr [rip + radio_byte_2f2b45], al
	shl rcx, 6
	inc dword ptr [rip + game_native_call_count]
	mov rax, qword ptr [rip + media_item_table]
	vmovups ymm0, ymmword ptr [rax + rcx]
	vmovups ymm1, ymmword ptr [rax + rcx + 32]
	mov rax, qword ptr [rip + media_info_table]
	vmovups ymmword ptr [rip + now_playing_text_one], ymm0
	vmovups ymmword ptr [rip + now_playing_text_two], ymm1
	vmovups ymm0, ymmword ptr [rax + rcx]
	vmovdqu ymm1, ymmword ptr [rax + rcx + 32]
	xor eax, eax
	mov byte ptr [rip + radio_data_2f2b8f], al
	vmovdqu ymmword ptr [rip + radio_block_2f2be0], ymm1
	vmovups ymmword ptr [rip + now_playing_text_three], ymm0
	mov byte ptr [rip + radio_data_2f2bff], al
.L94273:
	shr r14d, 31
	test r12, r12
	je .L9447f
	xor eax, eax
	test r13d, r13d
	setne al
	mov dword ptr [r12 + 68], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [r12 + 64], eax
	xor eax, eax
	cmp dword ptr [rip + int_2f2c28], 0
	setne al
	xor ecx, ecx
	cmp dword ptr [rip + radio_shared_state_switch], 0
	mov edx, dword ptr [rip + media_selected_item]
	setne cl
	shl edx, 8
	lea eax, [rax + 2*rcx]
	or edx, eax
	movzx eax, byte ptr [rip + radio_byte_2f29c0]
	shl eax, 16
	or eax, edx
	mov dword ptr [r12 + 116], eax
	mov eax, dword ptr [r12 + 4]
	cmp eax, dword ptr [rip + radio_int_2f2b34]
	je .L942f3
	mov eax, dword ptr [r12 + 4]
	mov dword ptr [rip + radio_int_2f2b34], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + radio_int_2f2b38], eax
.L942f3:
	mov eax, dword ptr [r12]
	xor r13d, r13d
	cmp eax, 826428496
	jne .L9431f
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + radio_int_2f2b38]
	cmp eax, 119
	ja .L9431f
	mov eax, dword ptr [r12 + 12]
	and eax, 1
	lea r13d, [rax + rax + 1]
.L9431f:
	mov r15d, dword ptr [r12 + 28]
	mov eax, dword ptr [r12 + 44]
	test r15b, 1
	jne .L94482
	cmp r15d, dword ptr [rip + radio_int_2cb390]
	je .L94482
	mov ecx, eax
	and ecx, 4278190080
	cmp ecx, 1543503872
	jne .L9435f
	movzx eax, al
	cmp eax, dword ptr [rip + media_selected_item]
	jne .L94482
.L9435f:
	lea rsi, [r12 + 128]
	lea rdi, [rbp - 416]
	push 96
	pop rbx
	mov edx, ebx
	vzeroupper
	call copy_safe_label_text
	lea rsi, [r12 + 256]
	lea rdi, [rbp - 320]
	mov edx, ebx
	call copy_safe_label_text
	mov eax, dword ptr [r12 + 28]
	cmp eax, r15d
	jne .L94482
	vmovups ymm2, ymmword ptr [rbp - 384]
	vmovups ymm0, ymmword ptr [rbp - 416]
	vmovups ymm3, ymmword ptr [rbp - 352]
	vmovups ymm5, ymmword ptr [rbp - 288]
	vmovups ymm4, ymmword ptr [rbp - 256]
	vmovups ymm1, ymmword ptr [rbp - 385]
	mov dword ptr [rip + radio_int_2cb390], r15d
	lea rsi, [rip + now_playing_text_one]
	lea rdx, [rip + now_playing_text_three]
	lea rdi, [rip + aPlayerNowPlayi]
	vmovups ymmword ptr [rip + now_playing_text_two], ymm2
	vmovdqu ymm2, ymmword ptr [rbp - 320]
	vmovups ymmword ptr [rip + radio_block_2f2b90], ymm3
	vmovups ymmword ptr [rip + now_playing_text_one], ymm0
	vmovups ymmword ptr [rip + radio_block_2f2be0], ymm5
	vmovups ymmword ptr [rip + radio_block_2f2c00], ymm4
	vmovdqu ymmword ptr [rip + now_playing_text_three], ymm2
	inc dword ptr [rip + game_native_call_count]
	mov rax, qword ptr [rip + media_item_table]
	movsxd rcx, dword ptr [rip + media_selected_item]
	shl rcx, 6
	vmovups ymmword ptr [rax + rcx + 31], ymm1
	vmovups ymmword ptr [rax + rcx], ymm0
	mov rax, qword ptr [rip + media_info_table]
	movsxd rcx, dword ptr [rip + media_selected_item]
	vmovups ymm0, ymmword ptr [rbp - 320]
	vmovdqu ymm1, ymmword ptr [rbp - 289]
	shl rcx, 6
	vmovdqu ymmword ptr [rax + rcx + 31], ymm1
	vmovups ymmword ptr [rax + rcx], ymm0
	xor eax, eax
	vzeroupper
	call write_log_line
	jmp .L94482
.L9447f:
	xor r13d, r13d
.L94482:
	mov eax, dword ptr [rip + is_radio_paused_custom]
	cmp eax, r14d
	jne .L94496
	cmp r13d, dword ptr [rip + media_player_state_bits]
	je .L944d9
.L94496:
	test r12, r12
	lea rax, [rip + aNoBox]
	lea rcx, [rip + radio_data_255140]
	lea rdx, [rip + aAlive]
	lea rdi, [rip + aPlayerTunedDHe]
	mov esi, r14d
	cmove rcx, rax
	test r13b, 1
	cmove rdx, rcx
	mov ecx, r13d
	xor eax, eax
	shr ecx
	vzeroupper
	call write_log_line
	inc dword ptr [rip + game_native_call_count]
.L944d9:
	mov dword ptr [rip + is_radio_paused_custom], r14d
	mov dword ptr [rip + media_player_state_bits], r13d
	vzeroupper
	call get_helper_shared_block
	mov r12d, dword ptr [rip + custom_station_id]
	mov r15, rax
	test r12, r12
	je .L94514
	mov r14, qword ptr [rbp - 72]
	mov rdi, r14
	call get_station_name_hash
	cmp eax, r12d
	jne .L9451f
	mov r13b, 1
	jmp .L9451b
.L94514:
	mov r14, qword ptr [rbp - 72]
	xor r13d, r13d
.L9451b:
	xor eax, eax
	jmp .L94529
.L9451f:
	xor edi, edi
	xor r13d, r13d
	call is_station_heard_recently
.L94529:
	movzx ebx, al
	cmp dword ptr [rip + radio_int_2f2c38], ebx
	je .L9455f
	lea rax, [rip + radio_data_2474c1]
	lea rdx, [rip + aNoLongerHeardB]
	test ebx, ebx
	lea rdi, [rip + aAirplayStation]
	mov rsi, r12
	cmovne rdx, rax
	xor eax, eax
	call write_log_line
	mov dword ptr [rip + radio_int_2f2c38], ebx
.L9455f:
	mov dword ptr [rbp - 80], r13d
	movzx r13d, r13b
	mov dword ptr [rbp - 148], ebx
	test r15, r15
	je .L946cb
	mov eax, r13d
	or eax, ebx
	mov dword ptr [r15 + 68], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [r15 + 64], eax
	mov eax, dword ptr [r15 + 4]
	cmp eax, dword ptr [rip + radio_int_2f2c3c]
	je .L945ab
	mov eax, dword ptr [r15 + 4]
	mov dword ptr [rip + radio_int_2f2c3c], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + radio_int_2f2c40], eax
.L945ab:
	mov eax, dword ptr [r15]
	xor ecx, ecx
	cmp eax, 826429523
	jne .L945d3
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + radio_int_2f2c40]
	cmp eax, 119
	ja .L945d3
	mov eax, dword ptr [r15 + 12]
	and eax, 1
	lea ecx, [rax + rax + 1]
.L945d3:
	mov r14d, dword ptr [r15 + 28]
	test r14b, 1
	jne .L946d2
	cmp r14d, dword ptr [rip + radio_int_2cb39c]
	je .L946d2
	mov dword ptr [rbp - 104], ecx
	lea rsi, [r15 + 128]
	lea rdi, [rbp - 416]
	push 96
	pop rbx
	mov edx, ebx
	call copy_safe_label_text
	lea rsi, [r15 + 256]
	lea rdi, [rbp - 320]
	mov edx, ebx
	call copy_safe_label_text
	lea rsi, [r15 + 384]
	lea rdi, [rbp - 480]
	push 64
	pop rdx
	call copy_safe_label_text
	mov eax, dword ptr [r15 + 28]
	cmp eax, r14d
	jne .L947a6
	vmovups ymm0, ymmword ptr [rbp - 480]
	vmovdqu ymm1, ymmword ptr [rbp - 448]
	mov sil, 1
	xor r8d, r8d
	lea rax, [rip + media_artist_text]
	lea rcx, [rip + media_title_text]
	vmovdqu ymmword ptr [rip + radio_block_2f2c70], ymm1
	vmovups ymmword ptr [rip + radio_block_2f2c50], ymm0
	push 97
	pop rdx
.L94678:
	test sil, 1
	je .L94710
	mov rdi, r8
	cmp r8, 96
	jae .L94710
	mov r8b, byte ptr [rbp + rdi - 416]
	cmp r8b, byte ptr [rdi + rax]
	jne .L946af
	mov sil, byte ptr [rbp + rdi - 320]
	cmp sil, byte ptr [rdi + rcx]
	sete sil
	jmp .L946b1
.L946af:
	xor esi, esi
.L946b1:
	test r8b, r8b
	jne .L946c3
	cmp byte ptr [rbp + rdi - 320], 0
	mov r8, rdx
	je .L94678
.L946c3:
	inc rdi
	mov r8, rdi
	jmp .L94678
.L946cb:
	xor ecx, ecx
	jmp .L947ad
.L946d2:
	mov r14, qword ptr [rbp - 72]
	jmp .L947ad
.L946db:
	cmp dword ptr [rbp - 104], 204
	je .L946ee
	cmp dword ptr [rbp - 104], 105
	jne .L93fbd
.L946ee:
	mov eax, ebx
	mov edi, 1000
	cdq
	idiv edi
	mov ecx, eax
	mov eax, dword ptr [rip + radio_track_position_ms]
	cdq
	idiv edi
	cmp ecx, eax
	jne .L93fb7
	jmp .L93fbd
.L94710:
	mov dword ptr [rip + radio_int_2cb39c], r14d
	test sil, 1
	jne .L947a6
	vmovups ymm0, ymmword ptr [rbp - 416]
	vmovups ymm1, ymmword ptr [rbp - 384]
	vmovdqu ymm2, ymmword ptr [rbp - 352]
	vmovups ymm3, ymmword ptr [rbp - 256]
	lea rsi, [rip + media_artist_text]
	lea rdx, [rip + media_title_text]
	lea rdi, [rip + aAirplayNowPlay]
	xor eax, eax
	vmovups ymmword ptr [rip + radio_block_2f2cb0], ymm1
	vmovups ymmword ptr [rip + media_artist_text], ymm0
	vmovups ymm0, ymmword ptr [rbp - 320]
	vmovdqu ymm1, ymmword ptr [rbp - 288]
	vmovdqu ymmword ptr [rip + radio_block_2f2cd0], ymm2
	vmovups ymmword ptr [rip + radio_block_2f2d30], ymm3
	vmovups ymmword ptr [rip + media_title_text], ymm0
	vmovdqu ymmword ptr [rip + radio_block_2f2d10], ymm1
	inc dword ptr [rip + game_native_call_count]
	vzeroupper
	call write_log_line
.L947a6:
	mov r14, qword ptr [rbp - 72]
	mov ecx, dword ptr [rbp - 104]
.L947ad:
	mov eax, dword ptr [rip + is_radio_track_timer_on]
	mov dword ptr [rbp - 104], ecx
	cmp eax, r13d
	jne .L947c3
	cmp ecx, dword ptr [rip + media_player_feature_bits]
	je .L94819
.L947c3:
	test r15, r15
	lea rax, [rip + radio_data_255140]
	lea rdx, [rip + aNoBox]
	lea r8, [rip + radio_data_25974e]
	lea rdi, [rip + aAirplayTunedDS]
	mov esi, r13d
	cmovne rdx, rax
	test cl, 1
	lea rcx, [rip + aAlive]
	lea rax, [rip + aNotConnected]
	cmove rcx, rdx
	test byte ptr [rbp - 104], 2
	mov rdx, r12
	cmove r8, rax
	xor eax, eax
	vzeroupper
	call write_log_line
	inc dword ptr [rip + game_native_call_count]
.L94819:
	test r12, r12
	je .L9483f
	mov rbx, qword ptr [rbp - 48]
	mov esi, r12d
	mov rdi, rbx
	vzeroupper
	call find_station_index_by_hash
	mov rdi, rbx
	mov esi, eax
	call get_station_by_index
	mov rbx, rax
	jmp .L94841
.L9483f:
	xor ebx, ebx
.L94841:
	mov eax, dword ptr [rip + is_radio_track_timer_on]
	test r13d, r13d
	jne .L948b0
	test r14, r14
	je .L948b0
	test eax, eax
	je .L948b0
	mov rdi, r14
	vzeroupper
	call get_station_name_hash
	mov rdi, rbx
	mov r14d, eax
	call get_station_kind_flags
	push -1
	pop rdx
	mov ecx, edx
	test rbx, rbx
	je .L9487c
	movzx ecx, byte ptr [rbx + 1624]
.L9487c:
	xor r8d, r8d
	cmp dword ptr [rip + current_station_track_hash], r12d
	mov r9d, dword ptr [rip + radio_int_2f29cc]
	sete r8b
	test r15, r15
	je .L9489a
	mov edx, dword ptr [r15 + 36]
.L9489a:
	mov dword ptr [rsp], edx
	mov edx, eax
	lea rdi, [rip + aAirplayRadioLe]
	mov rsi, r14
	xor eax, eax
	call write_log_line
.L948b0:
	mov ecx, dword ptr [rbp - 104]
	test rbx, rbx
	je .L9492e
	cmp byte ptr [rbx + 1624], 0
	je .L9492e
	cmp dword ptr [rip + current_station_track_hash], r12d
	je .L9492e
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + radio_int_2f2d50]
	cmp eax, 901
	jb .L9492e
	lea rsi, [rbp - 416]
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 320]
	mov qword ptr [rsi], r12
	and qword ptr [rsi + 8], 0
	vmovaps xmmword ptr [rcx], xmm0
	push 1
	pop rdx
	mov edi, NATIVE_UNFREEZE_RADIO_STATION
	vzeroupper
	call call_native_guarded
	mov eax, dword ptr [rip + menu_frame_counter]
	lea rdi, [rip + aAirplayOurStat]
	mov rsi, r12
	mov edx, r13d
	mov dword ptr [rip + radio_int_2f2d50], eax
	xor eax, eax
	call write_log_line
	mov ecx, dword ptr [rbp - 104]
.L9492e:
	mov qword ptr [rbp - 144], r12
	mov dword ptr [rip + is_radio_track_timer_on], r13d
	mov dword ptr [rip + media_player_feature_bits], ecx
	mov r12d, dword ptr [rip + is_radio_paused_custom]
	test r12d, r12d
	setne bl
	xor eax, eax
	test r15, r15
	je .L94964
	and ecx, -2
	je .L94964
	mov eax, dword ptr [r15 + 16]
	test eax, eax
	setne al
.L94964:
	cmp byte ptr [rip + radio_block_2f2c50], 0
	lea rcx, [rip + radio_block_2f2c50]
	lea rdx, [rip + data_247688]
	lea rsi, [rip + media_title_text]
	lea r14, [rip + aLeonidavi]
	mov qword ptr [rbp - 216], r13
	mov qword ptr [rbp - 136], r15
	cmovne rdx, rcx
	cmp byte ptr [rip + media_artist_text], 0
	setne cl
	cmove rsi, rdx
	test al, al
	cmovne r14, rsi
	test cl, al
	je .L949ba
	lea r13, [rip + media_artist_text]
	jmp .L949d9
.L949ba:
	lea rcx, [rip + aNowPlaying]
	lea rdi, [rip + aWaitingForAirp]
	test al, al
	cmovne rdi, rcx
	vzeroupper
	call translate_text
	mov r13, rax
.L949d9:
	test r12d, r12d
	je .L94b50
	mov byte ptr [rbp - 96], bl
	vzeroupper
	call get_media_mailbox
	mov r15d, dword ptr [rip + media_player_state_bits]
	mov rbx, rax
	test r15b, 2
	je .L94a12
	cmp byte ptr [rip + now_playing_text_three], 0
	je .L94a12
	lea r14, [rip + now_playing_text_three]
	jmp .L94b0d
.L94a12:
	cmp dword ptr [rip + media_selected_item], 0
	je .L94b06
	mov edi, dword ptr [rip + media_selected_item]
	lea r14, [rip + radio_data_2f2d60]
	mov rsi, r14
	dec edi
	call get_track_title
	jmp .L94b0d
.L94a3b:
	mov eax, ebx
	and eax, -2
	cmp eax, 2
	jne .L95121
	mov eax, r12d
	mov qword ptr [rbp - 64], rdx
	mov ecx, r15d
	mov r15d, r12d
	mov rdx, rbx
	sub eax, 1
	adc r15d, 0
	xor ebx, ebx
	cmp edx, 2
	sete bl
	push 1
	pop r13
	cmovne r13d, eax
	neg ebx
	cmp ecx, r12d
	cmovl ebx, ecx
	inc r12d
.L94a7b:
	add ebx, r13d
	dec r12d
	mov eax, ebx
	cdq
	idiv r15d
	mov ebx, edx
	cmp r12d, 2
	jl .L94aa6
	mov rdi, qword ptr [rbp - 48]
	mov esi, ebx
	call get_station_by_index
	mov rdi, rax
	call get_station_kind_flags
	test eax, eax
	jne .L94a7b
.L94aa6:
	mov rdi, qword ptr [rbp - 48]
	mov esi, ebx
	call get_station_by_index
	mov rdi, rax
	mov r12, rax
	call get_station_name_hash
	mov r13d, eax
	push 1
	pop rdx
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r12
	call query_station_track
	mov esi, dword ptr [rbp - 80]
	mov r8d, eax
	lea rdi, [rip + aRadioStationDD]
	mov edx, ebx
	mov rcx, r13
	xor eax, eax
	call write_log_line
.L94ae7:
	mov r13d, dword ptr [rbp - 96]
	jmp .L93e92
.L94af0:
	push 1
	pop rsi
	mov rdi, qword ptr [rbp - 48]
	mov eax, GAME_CODE_21AF710
	call rax
	mov rdx, rax
	jmp .L93da5
.L94b06:
	lea r14, [rip + aLeonidaPlayer]
.L94b0d:
	test r15b, 1
	lea rax, [rip + aHelperNotRunni]
	lea rdi, [rip + aNoSongs]
	not r15d
	cmove rdi, rax
	test r15b, 3
	jne .L94b45
	lea r13, [rip + now_playing_text_one]
	test rbx, rbx
	je .L94b4d
	cmp dword ptr [rbx + 16], 0
	jne .L94b4d
	lea rdi, [rip + aPaused]
.L94b45:
	call translate_text
	mov r13, rax
.L94b4d:
	mov bl, byte ptr [rbp - 96]
.L94b50:
	mov eax, dword ptr [rbp - 80]
	or al, bl
	cmp byte ptr [rip + radio_byte_2f2b45], 1
	mov dword ptr [rbp - 80], eax
	jne .L94b7c
	and dword ptr [rip + radio_int_2f2e60], 0
	xor eax, eax
	mov byte ptr [rip + radio_byte_2f2b45], al
	mov byte ptr [rip + radio_label_text_two], al
	mov byte ptr [rip + radio_label_text_one], al
.L94b7c:
	movzx eax, byte ptr [rbp - 80]
	mov dword ptr [rbp - 52], eax
	test r12d, r12d
	je .L94b94
	test dword ptr [rip + media_player_state_bits], 2
	jne .L94b98
.L94b94:
	xor eax, eax
	jmp .L94ba2
.L94b98:
	cmp byte ptr [rip + now_playing_text_one], 0
	sete al
.L94ba2:
	cmp dword ptr [rbp - 52], 0
	je .L94c37
	xor r15d, r15d
	test al, al
	jne .L94c48
	lea rbx, [rip + radio_label_text_one]
	mov rdi, r14
	mov rsi, rbx
	vzeroupper
	call are_titles_equal
	test eax, eax
	je .L94be3
	lea rsi, [rip + radio_label_text_two]
	mov rdi, r13
	call are_titles_equal
	test eax, eax
	jne .L94c48
.L94be3:
	cmp byte ptr [rip + radio_label_text_one], 0
	je .L94c0a
	mov eax, dword ptr [rip + radio_int_2f2e60]
	mov r15d, dword ptr [rip + menu_frame_counter]
	test eax, eax
	je .L9536f
	sub r15d, eax
	cmp r15d, 30
	jb .L94c4f
.L94c0a:
	xor edx, edx
	push 97
	pop rax
.L94c0f:
	cmp edx, 96
	jae .L950e2
	mov ecx, edx
	cmp ecx, 95
	jne .L94c23
	xor edx, edx
	jmp .L94c27
.L94c23:
	mov dl, byte ptr [r14 + rcx]
.L94c27:
	cmp byte ptr [r14 + rcx], 0
	mov byte ptr [rcx + rbx], dl
	lea edx, [rcx + 1]
	cmove edx, eax
	jmp .L94c0f
.L94c37:
	xor r15d, r15d
	mov byte ptr [rip + radio_label_text_two], r15b
	mov byte ptr [rip + radio_label_text_one], r15b
.L94c48:
	mov dword ptr [rip + radio_int_2f2e60], r15d
.L94c4f:
	mov ebx, dword ptr [rbp - 52]
	lea rsi, [rip + radio_label_text_one]
	lea rdx, [rip + radio_label_text_two]
	mov edi, ebx
	vzeroupper
	call update_now_playing_labels
	test ebx, ebx
	je .L94c77
	cmp byte ptr [rip + radio_byte_2f2eb8], 0
	je .L94cc5
.L94c77:
	cmp qword ptr [rip + current_radio_track_id], 0
	je .L94c95
	mov rax, qword ptr [rip + current_radio_track_id]
	cmp rax, qword ptr [rip + radio_long_2f2e78]
	je .L94dfb
.L94c95:
	cmp qword ptr [rip + current_radio_track_id], 0
	je .L94cbc
	mov rax, qword ptr [rip + current_radio_track_id]
	xor ecx, ecx
	cmp rax, qword ptr [rip + radio_long_2f2e88]
	sete cl
	lea r14d, [rcx + rcx - 1]
	jmp .L94dfe
.L94cbc:
	push -1
	pop r14
	jmp .L94dfe
.L94cc5:
	mov rdi, qword ptr [rbp - 48]
	mov byte ptr [rip + radio_byte_2f2eb8], 1
	call get_station_count
	xor esi, esi
	lea r12, [rip + radio_data_2f2e70]
	mov dword ptr [rbp - 64], eax
.L94ce1:
	cmp esi, dword ptr [rbp - 64]
	je .L94d9b
	cmp qword ptr [rip + radio_long_2f2e78], 0
	je .L94d02
	cmp qword ptr [rip + radio_long_2f2e88], 0
	jne .L94d9b
.L94d02:
	mov rdi, qword ptr [rbp - 48]
	mov qword ptr [rbp - 88], rsi
	call get_station_by_index
	mov rdi, rax
	mov esi, 200
	call collect_station_tracks
	mov rcx, qword ptr [rip + station_track_table]
	mov edx, eax
	xor ebx, ebx
	sar edx, 31
	andn eax, edx, eax
	mov qword ptr [rbp - 80], rax
	mov qword ptr [rbp - 96], rcx
.L94d37:
	cmp rbx, qword ptr [rbp - 80]
	je .L94d90
	mov r15, rbx
	lea r13, [rip + aLucretiaMyRefl]
	xor r14d, r14d
	shl r15, 4
	add r15, qword ptr [rbp - 96]
.L94d52:
	cmp r14, 32
	je .L94d8b
	cmp qword ptr [r14 + r12 + 8], 0
	jne .L94d81
	mov rdi, qword ptr [r15 + 8]
	mov rsi, r13
	add rdi, 12
	call compare_strings_63
	test eax, eax
	jne .L94d81
	vmovups xmm0, xmmword ptr [r15]
	lea rax, [r12 + r14]
	vmovups xmmword ptr [rax], xmm0
.L94d81:
	add r14, 16
	add r13, 32
	jmp .L94d52
.L94d8b:
	inc rbx
	jmp .L94d37
.L94d90:
	mov rsi, qword ptr [rbp - 88]
	inc esi
	jmp .L94ce1
.L94d9b:
	lea rbx, [rip + aLucretiaMyRefl]
	lea r13, [rip + data_258fe4]
	lea r14, [rip + aAirplayCarrier_0]
	xor r15d, r15d
	mov dword ptr [rip + radio_list_cache_id], 4294967294
.L94dbd:
	cmp r15, 32
	je .L94c77
	cmp qword ptr [r15 + r12 + 8], 0
	mov ecx, dword ptr [r15 + r12]
	mov r8d, dword ptr [r15 + r12 + 4]
	mov rdx, r13
	lea rax, [rip + aNotFound]
	mov rdi, r14
	mov rsi, rbx
	cmove rdx, rax
	xor eax, eax
	call write_log_line
	add rbx, 32
	add r15, 16
	jmp .L94dbd
.L94dfb:
	xor r14d, r14d
.L94dfe:
	xor eax, eax
	test r14d, r14d
	lea r12, [rip + radio_data_2f2e70]
	movabs r13, 627065228996
	sete al
	mov ecx, eax
	shl ecx, 4
	cmp qword ptr [rcx + r12 + 8], 0
	mov edx, dword ptr [r13 + 44]
	sete cl
	cmp dword ptr [r13], 0
	je .L94e47
	cmp edx, dword ptr [rip + radio_int_2f2e94]
	je .L94e47
	mov esi, dword ptr [rip + menu_frame_counter]
	or esi, 1
	mov dword ptr [rip + radio_queue_sent_at], esi
.L94e47:
	mov dword ptr [rip + radio_int_2f2e94], edx
	mov edx, dword ptr [rip + is_radio_station_list_needed]
	test edx, edx
	je .L94e6c
	cmp dword ptr [rip + radio_int_2f2ea0], 0
	jne .L94e6c
	mov esi, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + radio_int_2f2e98], esi
.L94e6c:
	mov dword ptr [rip + radio_int_2f2ea0], edx
	mov edx, dword ptr [rip + radio_queue_sent_at]
	test edx, edx
	je .L94e8d
	mov esi, dword ptr [rip + menu_frame_counter]
	sub esi, edx
	cmp esi, 90
	setb r15b
	jmp .L94e90
.L94e8d:
	xor r15d, r15d
.L94e90:
	cmp dword ptr [rbp - 52], 0
	je .L94ee6
	xor al, cl
	cmp byte ptr [rip + is_texture_update_pending], 0
	movzx ebx, al
	mov al, byte ptr [rip + radio_byte_2f2e64]
	setne cl
	or cl, al
	and cl, r15b
	test cl, 1
	je .L94fbd
	test al, 1
	jne .L94ecb
	lea rdi, [rip + aAirplayTextLab]
	xor eax, eax
	call write_log_line
.L94ecb:
	mov eax, dword ptr [rip + radio_buffer_toggle]
	mov byte ptr [rip + radio_byte_2f2e64], 0
	xor eax, 1
	mov dword ptr [rip + radio_buffer_toggle], eax
	jmp .L94fc3
.L94ee6:
	xor eax, eax
	mov byte ptr [rip + is_texture_update_pending], 0
	mov dword ptr [r13], eax
	mov dword ptr [r13 - 24], eax
.L94ef7:
	mov r13, qword ptr [rbp - 216]
	or r13d, dword ptr [rbp - 148]
	mov r12, qword ptr [rbp - 144]
	mov r15, qword ptr [rbp - 136]
	test r12, r12
	je .L951fb
	test r13b, r13b
	jne .L951fb
	cmp dword ptr [rip + radio_menu_option_value], 0
	je .L950c2
	lea r14, [rbp - 416]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_LAST_DRIVEN_VEHICLE
	xor esi, esi
	xor edx, edx
	xor ebx, ebx
	mov rcx, r14
	vmovaps xmmword ptr [r14], xmm0
	call call_native_guarded
	mov rdi, r14
	call get_entity_from_handle
	mov r14b, 1
	test rax, rax
	je .L951b3
	push 1
	pop rsi
	mov ecx, GAME_CODE_6C8510
	mov rdi, rax
	xor edx, edx
	xor r13d, r13d
	call rcx
	test rax, rax
	je .L95153
	cmp byte ptr [rax + 983], 0
	mov rbx, rax
	je .L951b0
	mov rdi, rbx
	add rdi, 448
	call read_pointer_checked
	mov rdi, rax
	call get_station_name_hash
	xor r13d, r13d
	cmp eax, r12d
	sete r13b
	xor r14d, r14d
	jmp .L951b6
.L94fbd:
	mov eax, dword ptr [rip + radio_buffer_toggle]
.L94fc3:
	mov eax, eax
	lea rcx, [rip + aLucretiaMyRefl]
	mov byte ptr [rip + is_texture_update_pending], 0
	shl rax, 5
	mov eax, dword ptr [rax + rcx + 24]
	mov dword ptr [r13], eax
	mov eax, dword ptr [rip + radio_buffer_toggle]
	shl rax, 5
	mov eax, dword ptr [rax + rcx + 28]
	mov dword ptr [r13 - 24], eax
	mov eax, ebx
	shl eax, 4
	cmp qword ptr [rax + r12 + 8], 0
	sete cl
	or cl, r15b
	test cl, 1
	jne .L94ef7
	cmp dword ptr [rip + is_radio_station_list_needed], 0
	je .L94ef7
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rip + radio_int_2f2e98]
	cmp ecx, 31
	jb .L94ef7
	test r14d, r14d
	js .L9504c
	cmp byte ptr [rip + radio_byte_2f2e64], 1
	jne .L94ef7
	cmp dword ptr [rip + radio_int_2cb3a0], 0
	je .L94ef7
.L9504c:
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rip + radio_retry_at]
	cmp ecx, 31
	jl .L94ef7
	add r12, rax
	mov rdi, qword ptr [rbp - 72]
	mov rsi, qword ptr [r12]
	call request_station_track_list
	test rax, rax
	je .L94ef7
	mov rdi, qword ptr [rbp - 72]
	call get_station_name_hash
	mov edx, eax
	test r14d, r14d
	lea rax, [rip + aWasAnotherSong]
	lea rcx, [rip + aNewMacSong]
	lea rdi, [rip + aAirplayCarrier_1]
	mov esi, ebx
	cmovs rcx, rax
	xor eax, eax
	call write_log_line
	mov eax, dword ptr [rip + menu_frame_counter]
	mov byte ptr [rip + radio_byte_2f2e64], 0
	mov dword ptr [rip + radio_retry_at], eax
	jmp .L94ef7
.L950c2:
	xor r13d, r13d
	jmp .L951fb
.L950ca:
	lea rdi, [rip + aAirplayRingAll]
	mov esi, 65536
	xor eax, eax
	call write_log_line
	jmp .L93776
.L950e2:
	xor esi, esi
	lea rcx, [rip + radio_label_text_two]
.L950eb:
	cmp esi, 96
	jae .L95112
	mov edx, esi
	cmp edx, 95
	jne .L950fb
	xor esi, esi
	jmp .L95100
.L950fb:
	mov sil, byte ptr [r13 + rdx]
.L95100:
	mov byte ptr [rdx + rcx], sil
	lea esi, [rdx + 1]
	cmp byte ptr [r13 + rdx], 0
	cmove esi, eax
	jmp .L950eb
.L95112:
	mov byte ptr [rip + radio_byte_2f2e64], 1
	xor r15d, r15d
	jmp .L94c48
.L95121:
	cmp ebx, 4
	jne .L95337
	mov rdi, qword ptr [rbp - 48]
	mov rbx, rdx
	call find_station_track_list
	mov r13, rax
	test rbx, rbx
	je .L95430
	lea rdi, [rbx + 448]
	call read_pointer_checked
	jmp .L95432
.L95153:
	xor ebx, ebx
	jmp .L951b6
.L95157:
	or dword ptr [rip + radio_int_2cb394], -1
.L9515e:
	push -1
	pop rbx
	xor r13d, r13d
	cmp dword ptr [rip + third_custom_station_id], 0
	je .L94074
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + int_2f2c2c]
	cmp eax, 29
	ja .L94074
	push 3
	pop r13
	xor ebx, ebx
	mov eax, dword ptr [rip + third_custom_station_id]
	cmp eax, dword ptr [rip + second_custom_station_id]
	je .L94074
	mov edi, dword ptr [rip + third_custom_station_id]
	call find_venue_station_slot
	mov ebx, eax
	jmp .L94074
.L951b0:
	xor r14d, r14d
.L951b3:
	xor r13d, r13d
.L951b6:
	cmp rbx, qword ptr [rip + radio_long_2f2eb0]
	jne .L951c8
	cmp r13d, dword ptr [rip + radio_int_2cb3ac]
	je .L951fb
.L951c8:
	test r14b, r14b
	je .L951d2
	push -1
	pop rdx
	jmp .L951d9
.L951d2:
	movzx edx, byte ptr [rbx + 983]
.L951d9:
	lea rdi, [rip + aAirplayLeftCar]
	mov rsi, rbx
	mov ecx, r13d
	xor eax, eax
	call write_log_line
	mov qword ptr [rip + radio_long_2f2eb0], rbx
	mov dword ptr [rip + radio_int_2cb3ac], r13d
.L951fb:
	cmp dword ptr [rip + radio_menu_option_value], 0
	jne .L9520b
	and dword ptr [rip + radio_int_2f29c8], 0
.L9520b:
	mov eax, dword ptr [rip + last_station_announced]
	test eax, eax
	js .L95228
	cmp r13d, eax
	je .L95228
	test r12, r12
	je .L95251
	cmp dword ptr [rip + current_station_track_hash], 0
	je .L95251
.L95228:
	and dword ptr [rip + radio_int_2f2ea8], 0
	test eax, eax
	cmovns r13d, eax
	mov dword ptr [rip + last_station_announced], r13d
.L9523c:
	add rsp, 456
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L95251:
	mov eax, dword ptr [rip + radio_int_2f2ea8]
	test eax, eax
	jne .L9526a
	mov eax, dword ptr [rip + menu_frame_counter]
	or eax, 1
	mov dword ptr [rip + radio_int_2f2ea8], eax
.L9526a:
	test r12, r12
	je .L95287
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	test r13d, r13d
	push 90
	pop rax
	push 30
	pop rdx
	cmove edx, eax
	cmp ecx, edx
	jl .L9523c
.L95287:
	mov dword ptr [rip + last_station_announced], r13d
	and dword ptr [rip + radio_int_2f2ea8], 0
	cmp dword ptr [rip + radio_menu_option_value], 0
	je .L9523c
	mov eax, dword ptr [rip + integrity_block_frame]
	test r15, r15
	je .L9523c
	test eax, eax
	jne .L9523c
	test r13d, r13d
	je .L95378
	mov eax, dword ptr [rip + radio_int_2f29c8]
	test eax, eax
	je .L9523c
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	cmp ecx, 54000
	jae .L9523c
	jmp .L95393
.L952dd:
	xor eax, eax
.L952df:
	movzx r13d, al
	cmp dword ptr [rbp - 52], r13d
	je .L92e3d
	mov dword ptr [rip + radio_last_seen_value], r13d
	mov dword ptr [rip + radio_boost_setting], r13d
	lea rax, [rip + data_252677]
	lea rsi, [rip + data_255a86]
	lea rdi, [rip + aRadioOwnRadioS]
	inc dword ptr [rip + game_native_call_count]
	test r13d, r13d
	cmovne rsi, rax
	xor eax, eax
	call write_log_line
	mov dword ptr [rbp - 52], r13d
	jmp .L92e3d
.L9532d:
	mov al, 1
	xor r13d, r13d
	jmp .L9340f
.L95337:
	cmp ebx, 12
	jne .L953b6
	test r14, r14
	je .L953b6
	mov rbx, qword ptr [rip + current_radio_track_id]
	mov edi, NATIVE_GET_CURRENT_TRACK_TIME
	mov esi, r13d
	call read_float_native
	cmp dword ptr [rip + int_2f29c4], 0
	jle .L9554f
	vcvtsi2ss xmm1, xmm15, dword ptr [rip + int_2f29c4]
	jmp .L95557
.L9536f:
	or r15d, 1
	jmp .L94c48
.L95378:
	test byte ptr [rbp - 104], 2
	je .L9523c
	cmp dword ptr [r15 + 16], 0
	push 5
	pop rax
	mov dword ptr [rbp - 108], eax
	je .L9523c
.L95393:
	mov edi, dword ptr [rbp - 108]
	call send_airplay_command
	xor eax, eax
	test r13d, r13d
	jne .L953ab
	mov eax, dword ptr [rip + menu_frame_counter]
	or eax, 1
.L953ab:
	mov dword ptr [rip + radio_int_2f29c8], eax
	jmp .L9523c
.L953b6:
	cmp ebx, 10
	jne .L954ca
	test r14, r14
	je .L954ca
	mov rax, qword ptr [rip + radio_shared_block]
	xor r15d, r15d
	mov ecx, dword ptr [rax + 260]
	dec ecx
.L953da:
	cmp ecx, -1
	je .L9552c
	test r15, r15
	jne .L9552c
	mov dword ptr [rax + 260], ecx
	mov edx, dword ptr [rax + 256]
	dec edx
	mov dword ptr [rax + 256], edx
	and edx, 15
	shl edx, 4
	movzx esi, byte ptr [rax + rdx + 8]
	cmp dword ptr [rbp - 80], esi
	jne .L95429
	add rdx, rax
	mov r15d, 0
	mov rsi, qword ptr [rdx]
	cmp rsi, qword ptr [rip + current_radio_track_id]
	cmovne r15, rdx
	jmp .L9542c
.L95429:
	xor r15d, r15d
.L9542c:
	dec ecx
	jmp .L953da
.L95430:
	xor eax, eax
.L95432:
	test r14, r14
	je .L9545b
	test r13, r13
	je .L9553d
	cmp byte ptr [r13 + 983], 0
	lea rsi, [rip + data_255a86]
	je .L95637
	mov r13d, dword ptr [rbp - 96]
	jmp .L95498
.L9545b:
	mov ecx, dword ptr [rip + is_portal_view_blocking]
	mov r13d, dword ptr [rbp - 96]
	lea rsi, [rip + data_252677]
	test rbx, rbx
	je .L95498
	test ecx, ecx
	je .L95498
	test rax, rax
	jne .L9548c
	mov rdi, qword ptr [rbp - 48]
	xor esi, esi
	cmp r15d, r12d
	cmovl esi, r15d
	call get_station_by_index
.L9548c:
	lea r15, [rip + data_252677]
	jmp .L95640
.L95498:
	xor eax, eax
	xor ecx, ecx
	test r14, r14
	lea rdi, [rip + aRadioSOwnRadio]
	sete cl
	setne al
	mov dword ptr [rip + radio_boost_setting], ecx
	mov dword ptr [rip + radio_last_seen_value], eax
	xor eax, eax
	inc dword ptr [rip + game_native_call_count]
	call write_log_line
	jmp .L93e92
.L954ca:
	mov eax, ebx
	and eax, 4294967040
	cmp eax, 256
	jne .L9566b
	mov rdi, qword ptr [rbp - 48]
	add ebx, 4294967040
	mov qword ptr [rbp - 64], rdx
	mov esi, ebx
	mov r15, rbx
	call get_station_by_index
	mov rdi, rax
	mov r12, rax
	call get_station_name_hash
	mov ebx, eax
	test r12, r12
	push -1
	pop rcx
	je .L9551a
	push 1
	pop rdx
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r12
	call query_station_track
	mov ecx, eax
.L9551a:
	lea rdi, [rip + aRadioTuneToDXD]
	mov esi, r15d
	mov rdx, rbx
	jmp .L93e8b
.L9552c:
	test r15, r15
	je .L95706
	mov rbx, qword ptr [r15]
	jmp .L9570d
.L9553d:
	mov r13d, dword ptr [rbp - 96]
	lea r15, [rip + data_255a86]
	xor eax, eax
	jmp .L95640
.L9554f:
	vmovss xmm1, dword ptr [rip + int_23fd18]
.L95557:
	vsubss xmm1, xmm0, xmm1
	mov dword ptr [rip + int_2f29c4], 0
	test rbx, rbx
	je .L95586
	mov rdi, r14
	mov esi, 200
	vmovss dword ptr [rbp - 88], xmm1
	call collect_station_tracks
	vmovss xmm1, dword ptr [rbp - 88]
	movsxd r15, eax
	jmp .L95589
.L95586:
	xor r15d, r15d
.L95589:
	vxorps xmm0, xmm0, xmm0
	vmaxss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 88], xmm0
	push 8
	pop r12
	xor eax, eax
	xor r13d, r13d
.L9559f:
	test rax, rax
	jne .L955fc
	cmp r13, r15
	jge .L955fc
	mov rax, qword ptr [rip + station_track_table]
	cmp qword ptr [rax + r12], rbx
	je .L955ba
.L955b6:
	xor eax, eax
	jmp .L955f3
.L955ba:
	mov rsi, qword ptr [rax + r12 - 8]
	mov rdi, r14
	call request_station_track_list
	test rax, rax
	je .L955b6
	mov ecx, dword ptr [rbp - 96]
	vmovss xmm0, dword ptr [rbp - 88]
	mov dword ptr [rip + received_radio_track_index], ecx
	mov rcx, qword ptr [rip + radio_shared_block]
	vmovss dword ptr [rip + received_radio_track_offset], xmm0
	mov dword ptr [rcx + 264], 1
.L955f3:
	inc r13
	add r12, 16
	jmp .L9559f
.L955fc:
	vcvttss2si esi, dword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 64]
	test rax, rax
	lea rax, [rip + aFailedNoSongIn]
	lea rcx, [rip + data_265828]
	lea rdi, [rip + aRadioBackToDSO]
	mov dword ptr [rip + radio_list_cache_id], 4294967294
	cmove rcx, rax
	xor eax, eax
	call write_log_line
	jmp .L94ae7
.L95637:
	mov r13d, dword ptr [rbp - 96]
	xor eax, eax
	mov r15, rsi
.L95640:
	xor edx, edx
	test r14, r14
	mov rdi, rbx
	mov rsi, rax
	sete dl
	call query_station_track
	mov edx, eax
	lea rdi, [rip + aRadioSD]
	mov rsi, r15
	xor eax, eax
	call write_log_line
	jmp .L93e92
.L9566b:
	cmp ebx, 512
	jl .L93e92
	lea eax, [rbx - 512]
	cmp eax, dword ptr [rip + radio_station_count]
	jge .L9580c
	mov ecx, dword ptr [rip + radio_list_page_id]
	cmp ecx, 2
	jne .L9580c
	mov r14d, eax
	lea rax, [rip + radio_station_order]
	mov rdi, qword ptr [rbp - 48]
	movzx esi, byte ptr [r14 + rax]
	call get_station_by_index
	mov rbx, rax
	test rax, rax
	je .L956e5
	mov rdi, rbx
	call get_station_name_hash
	mov dword ptr [rip + current_station_name_hash], eax
	mov rax, qword ptr [rip + radio_station_names]
	mov rax, qword ptr [rax + 8*r14]
	or dword ptr [rip + sorted_list_page_id], -1
	mov qword ptr [rip + radio_long_2f2a88], rax
	inc dword ptr [rip + game_native_call_count]
.L956e5:
	mov rdi, rbx
	call get_station_name_hash
	mov esi, eax
	lea rdi, [rip + aRadioCustomSta]
	xor eax, eax
	call write_log_line
	mov r14, qword ptr [rbp - 72]
	jmp .L93e92
.L95706:
	mov rbx, qword ptr [rip + current_radio_track_id]
.L9570d:
	mov rdi, r14
	mov esi, 200
	call collect_station_tracks
	mov rsi, qword ptr [rip + station_track_table]
	mov ecx, eax
	cdqe
	lea rdi, [rsi + 8]
	push -1
	pop r8
	xor r9d, r9d
	mov edx, r8d
.L95733:
	cmp r9, rax
	jge .L9574f
	test edx, edx
	jns .L9574f
	cmp qword ptr [rdi], rbx
	mov edx, r8d
	cmove edx, r9d
	inc r9
	add rdi, 16
	jmp .L95733
.L9574f:
	test r15, r15
	sete dil
	cmp ecx, 2
	setge al
	and al, dil
	cmp al, 1
	jne .L95775
	test edx, edx
	js .L95775
	lea eax, [rcx + rdx - 1]
	xor edx, edx
	div ecx
	mov r15, qword ptr [rbp - 64]
	jmp .L95788
.L95775:
	mov r15, qword ptr [rbp - 64]
	xor ecx, ecx
	test al, al
	cmovne edx, ecx
	test edx, edx
	js .L958f4
.L95788:
	mov rdi, r14
	mov r14d, edx
	shl r14, 4
	mov rsi, qword ptr [rsi + r14]
	call request_station_track_list
	test rax, rax
	je .L957cf
	mov rax, qword ptr [rip + station_track_table]
	lea rcx, [rip + data_265828]
	mov rbx, qword ptr [rax + r14 + 8]
	cmp rbx, qword ptr [rip + current_radio_track_id]
	je .L957d6
	mov rax, qword ptr [rip + radio_shared_block]
	mov dword ptr [rax + 264], 1
	jmp .L957d6
.L957cf:
	lea rcx, [rip + radio_data_25de58]
.L957d6:
	mov r14, qword ptr [rbp - 72]
.L957da:
	lea rax, [rbx + 12]
	test rbx, rbx
	lea rsi, [rip + data_25feb6]
	lea rdi, [rip + aRadioPreviousS]
	mov rdx, r15
	mov dword ptr [rip + radio_list_cache_id], 4294967294
	cmovne rsi, rax
	xor eax, eax
	call write_log_line
	jmp .L93e92
.L9580c:
	cmp ebx, 4096
	jb .L93e92
	add ebx, 4294963200
	cmp ebx, dword ptr [rip + radio_track_count]
	jge .L93e92
	mov rax, qword ptr [rip + station_track_table]
	mov ecx, ebx
	mov r13, r14
	mov qword ptr [rbp - 64], rdx
	shl rcx, 4
	mov rbx, qword ptr [rax + rcx]
	mov r15, qword ptr [rax + rcx + 8]
	test r14, r14
	jne .L9585e
	mov esi, dword ptr [rip + radio_list_cache_id]
	mov rdi, qword ptr [rbp - 48]
	call get_station_by_index
	mov r13, rax
.L9585e:
	mov r12, rbx
	mov eax, ebx
	mov rdi, r13
	mov rsi, rbx
	shr r12, 32
	test r14, r14
	mov qword ptr [rbp - 88], rax
	setne r14b
	call request_station_track_list
	test rax, rax
	mov rbx, rax
	sete al
	or al, r14b
	jne .L9589a
	push 1
	pop rdx
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r13
	call query_station_track
.L9589a:
	mov rdi, r13
	add r15, 12
	call get_station_name_hash
	mov r14, qword ptr [rbp - 72]
	mov r8d, eax
	lea rax, [rip + data_265828]
	lea r9, [rip + aTuneIn]
	mov rdx, qword ptr [rbp - 88]
	lea rdi, [rip + aRadioPlaySTrac]
	mov rsi, r15
	mov rcx, r12
	test r14, r14
	cmovne r9, rax
	test rbx, rbx
	lea rax, [rip + radio_data_25de58]
	cmove r9, rax
	test r13, r13
	cmove r9, rax
	xor eax, eax
	call write_log_line
	jmp .L94ae7
.L958f4:
	lea rcx, [rip + radio_data_25de58]
	jmp .L957da
	.size update_radio_stations, . - update_radio_stations
.endif

// Returns the game's radio station manager.
.ifndef FROM_C_get_radio_station_list
	.section .text.get_radio_station_list,"ax",@progbits
	.globl get_radio_station_list
	.type get_radio_station_list,@function
get_radio_station_list:
	mov edi, GAME_E0EC6C0
	jmp read_game_global_pointer
	.size get_radio_station_list, . - get_radio_station_list
.endif

// Finds the track list of a radio station in the game's data.
.ifndef FROM_C_find_station_track_list
	.section .text.find_station_track_list,"ax",@progbits
	.globl find_station_track_list
	.type find_station_track_list,@function
find_station_track_list:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	test rax, rax
	je .Le1fa5
	add rax, 32
	mov rdi, rax
	call read_pointer_checked
	mov r14, rax
	jmp .Le1fa8
.Le1fa5:
	xor r14d, r14d
.Le1fa8:
	lea rdi, [rbx + 4016]
	call read_pointer_checked
	test r14, r14
	je .Le1fbf
	mov rcx, qword ptr [r14 + 96]
	jmp .Le1fc1
.Le1fbf:
	xor ecx, ecx
.Le1fc1:
	mov esi, dword ptr [rbx + 4008]
	cmp esi, 64
	push 64
	pop rdx
	cmovb edx, esi
	test rcx, rcx
	je .Le202a
	mov rsi, rax
	xor r8d, r8d
	add rsi, 24
	push 16
	pop r9
	mov r10d, 272
.Le1fe9:
	test rax, rax
	je .Le202a
	cmp r8d, edx
	jae .Le202a
	mov r11, r9
	mov rdi, rsi
	mov rbx, rax
.Le1ffc:
	sub r11, 1
	jb .Le2016
	cmp byte ptr [rbx], 0
	js .Le200d
	cmp qword ptr [rdi - 8], rcx
	je .Le2021
.Le200d:
	inc rbx
	add rdi, 16
	jmp .Le1ffc
.Le2016:
	inc r8d
	add rax, r10
	add rsi, r10
	jmp .Le1fe9
.Le2021:
	pop rbx
	pop r14
	pop rbp
	.byte 0xe9,0x07,0x00,0x00,0x00
.Le202a:
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	ret
	.size find_station_track_list, . - find_station_track_list
.endif

// Returns the hash of a radio station.
.ifndef FROM_C_get_station_name_hash
	.section .text.get_station_name_hash,"ax",@progbits
	.globl get_station_name_hash
	.type get_station_name_hash,@function
get_station_name_hash:
	push rbp
	mov rbp, rsp
	call get_station_settings
	test rax, rax
	je .Le2060
	mov eax, dword ptr [rax + 8]
	jmp .Le2062
.Le2060:
	xor eax, eax
.Le2062:
	pop rbp
	ret
	.size get_station_name_hash, . - get_station_name_hash
.endif

// Returns the position of a station hash in a list of eight.
.ifndef FROM_C_find_venue_station_slot
	.section .text.find_venue_station_slot,"ax",@progbits
	.globl find_venue_station_slot
	.type find_venue_station_slot,@function
find_venue_station_slot:
	test edi, edi
	je .Le208d
	push 1
	pop rcx
	xor eax, eax
	lea rdx, [rip + venue_station_slots]
	xor esi, esi
.Le2076:
	cmp rsi, 32
	je .Le208f
	mov r8d, dword ptr [rsi + rdx]
	cmp r8d, edi
	je .Le2090
	inc ecx
	add rsi, 4
	jmp .Le2076
.Le208d:
	xor eax, eax
.Le208f:
	ret
.Le2090:
	mov eax, ecx
	ret
	.size find_venue_station_slot, . - find_venue_station_slot
.endif

// Calls a game function on a station with a prepared request.
.ifndef FROM_C_query_station_track
	.section .text.query_station_track,"ax",@progbits
	.globl query_station_track
	.type query_station_track,@function
query_station_track:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 64], rsi
	movabs rax, 8589934594
	movabs rcx, 4294967297
	vmovups xmmword ptr [rbp - 56], xmm0
	and qword ptr [rbp - 40], 0
	test edx, edx
	cmove rcx, rax
	mov qword ptr [rbp - 32], rcx
	movabs rcx, -4294967292
	mov qword ptr [rbp - 24], rcx
	or qword ptr [rbp - 16], -1
	mov qword ptr [rbp - 8], 89
	test rdi, rdi
	je .Le20fb
	lea rsi, [rbp - 64]
	mov eax, GAME_CODE_1B3A420
	call rax
	and eax, 1
	jmp .Le20fe
.Le20fb:
	push -1
	pop rax
.Le20fe:
	add rsp, 64
	pop rbp
	ret
	.size query_station_track, . - query_station_track
.endif

// Returns the station at an index of the list.
.ifndef FROM_C_get_station_by_index
	.section .text.get_station_by_index,"ax",@progbits
	.globl get_station_by_index
	.type get_station_by_index,@function
get_station_by_index:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	test esi, esi
	js .Le2130
	mov r14d, esi
	mov rbx, rdi
	call get_station_count
	cmp r14d, eax
	jae .Le2130
	mov eax, r14d
	lea rdi, [rbx + 8*rax + 64]
	pop rbx
	pop r14
	pop rbp
	jmp read_pointer_checked
.Le2130:
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_station_by_index, . - get_station_by_index
.endif

// Returns the index of the station with a given hash.
.ifndef FROM_C_find_station_index_by_hash
	.section .text.find_station_index_by_hash,"ax",@progbits
	.globl find_station_index_by_hash
	.type find_station_index_by_hash,@function
find_station_index_by_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14d, esi
	mov r15, rdi
	call get_station_count
	push -1
	pop rbx
	test r14d, r14d
	je .Le2183
	mov r12d, eax
	xor r13d, r13d
.Le215e:
	cmp r12d, r13d
	je .Le2183
	mov rdi, r15
	mov esi, r13d
	call get_station_by_index
	mov rdi, rax
	call get_station_name_hash
	cmp eax, r14d
	je .Le2180
	inc r13d
	jmp .Le215e
.Le2180:
	mov ebx, r13d
.Le2183:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_station_index_by_hash, . - find_station_index_by_hash
.endif

// Switches the chosen custom station on or off when it changed.
.ifndef FROM_C_apply_custom_radio_station
	.section .text.apply_custom_radio_station,"ax",@progbits
	.globl apply_custom_radio_station
	.type apply_custom_radio_station,@function
apply_custom_radio_station:
	test rdi, rdi
	je .Le21c3
	mov eax, dword ptr [rip + radio_int_2d8ef0]
	or eax, esi
	je .Le21c3
	lea rdx, [rip + radio_int_2d8ef0]
	lea rcx, [rip + radio_data_2ca120]
	lea r8, [rip + radio_data_2d8ef4]
	mov r9d, 99010
	.byte 0xe9,0x7a,0x00,0x00,0x00
.Le21c3:
	ret
	.size apply_custom_radio_station, . - apply_custom_radio_station
.endif

// Returns a category number from a station's flags.
.ifndef FROM_C_get_station_kind_flags
	.section .text.get_station_kind_flags,"ax",@progbits
	.globl get_station_kind_flags
	.type get_station_kind_flags,@function
get_station_kind_flags:
	push rbp
	mov rbp, rsp
	call get_station_settings
	test rax, rax
	je .Le21d7
	mov eax, dword ptr [rax + 1]
	jmp .Le21da
.Le21d7:
	push 16
	pop rax
.Le21da:
	mov ecx, eax
	xor edx, edx
	and ecx, 48
	cmp ecx, 16
	sete dl
	and eax, 12
	xor ecx, ecx
	cmp eax, 4
	sete cl
	lea eax, [rcx + 2*rdx]
	pop rbp
	ret
	.size get_station_kind_flags, . - get_station_kind_flags
.endif

// Returns the data record of a station.
.ifndef FROM_C_get_station_settings
	.section .text.get_station_settings,"ax",@progbits
	.globl get_station_settings
	.type get_station_settings,@function
get_station_settings:
	test rdi, rdi
	je .Le2217
	add rdi, 872
	jmp read_pointer_checked
.Le2217:
	xor eax, eax
	ret
	.size get_station_settings, . - get_station_settings
.endif

// Returns the number of stations, at most 255.
.ifndef FROM_C_get_station_count
	.section .text.get_station_count,"ax",@progbits
	.globl get_station_count
	.type get_station_count,@function
get_station_count:
	test rdi, rdi
	je .Le223a
	mov eax, dword ptr [rdi + 2112]
	mov ecx, eax
	sar ecx, 31
	andn ecx, ecx, eax
	mov eax, 255
	cmp ecx, eax
	cmovl eax, ecx
	ret
.Le223a:
	xor eax, eax
	ret
	.size get_station_count, . - get_station_count
.endif

// Unlocks and reorders a custom radio station and restores the old one.
.ifndef FROM_C_set_custom_station_state
	.section .text.set_custom_station_state,"ax",@progbits
	.globl set_custom_station_state
	.type set_custom_station_state,@function
set_custom_station_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov dword ptr [rbp - 44], r9d
	mov qword ptr [rbp - 56], r8
	mov qword ptr [rbp - 64], rcx
	mov r12d, esi
	mov r13, rdx
	mov r14, rdi
	mov r15d, dword ptr [rdx]
	test r15, r15
	mov esi, r15d
	cmove esi, r12d
	call find_station_index_by_hash
	mov rdi, r14
	mov esi, eax
	call get_station_by_index
	mov rdi, rax
	call get_station_settings
	mov rbx, rax
	test r15, r15
	je .Le22db
	cmp r15d, r12d
	je .Le22db
	test rbx, rbx
	je .Le2317
	mov rdx, qword ptr [rbp - 56]
	mov eax, dword ptr [rbx + 1]
	mov ecx, dword ptr [rdx + 8]
	xor ecx, eax
	test cl, 48
	jne .Le22b7
	mov ecx, dword ptr [rdx]
	and eax, -49
	and ecx, 48
	or ecx, eax
	mov dword ptr [rbx + 1], ecx
.Le22b7:
	mov eax, dword ptr [rbp - 44]
	cmp dword ptr [rbx + 12], eax
	jne .Le22c5
	mov eax, dword ptr [rdx + 4]
	mov dword ptr [rbx + 12], eax
.Le22c5:
	mov byte ptr [r14 + 2424], 1
	mov edx, dword ptr [rbx + 1]
	mov ecx, dword ptr [rbx + 12]
	and edx, 4095
	jmp .Le2324
.Le22db:
	test r12d, r12d
	je .Le235d
	test rbx, rbx
	je .Le235d
	mov ecx, dword ptr [rbx + 1]
	mov esi, r12d
	test r15, r15
	je .Le236c
	mov r15d, dword ptr [rbp - 44]
	mov edx, ecx
	lea rax, [rip + aAgain]
	and edx, 48
	cmp edx, 16
	je .Le238a
	mov r13, rsi
	cmp dword ptr [rbx + 12], r15d
	jne .Le238d
	jmp .Le23d3
.Le2317:
	mov byte ptr [r14 + 2424], 1
	push -1
	pop rcx
	xor edx, edx
.Le2324:
	push -1
	pop rbx
	lea rdi, [rip + aRadioCustomSta_0]
	mov rsi, r15
	xor eax, eax
	call write_log_line
	mov dword ptr [r13], 0
.Le2340:
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax], ebx
	mov dword ptr [rip + radio_list_cache_id], 4294967294
	or dword ptr [rip + sorted_list_page_id], -1
	inc dword ptr [rip + game_native_call_count]
.Le235d:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le236c:
	mov rdx, qword ptr [rbp - 56]
	mov dword ptr [rdx], ecx
	mov eax, dword ptr [rbx + 12]
	mov dword ptr [rdx + 4], eax
	mov dword ptr [r13], r12d
	lea rax, [rip + data_265828]
	mov ecx, dword ptr [rbx + 1]
	mov r15d, dword ptr [rbp - 44]
.Le238a:
	mov r13, rsi
.Le238d:
	mov r8d, dword ptr [rbx + 12]
	mov edx, ecx
	mov qword ptr [rsp], rax
	and ecx, 4047
	lea rdi, [rip + aRadioCustomSta_1]
	mov rsi, r13
	mov r9d, r15d
	xor eax, eax
	and edx, 4095
	call write_log_line
	mov eax, dword ptr [rbx + 1]
	mov rcx, qword ptr [rbp - 56]
	and eax, -49
	mov dword ptr [rcx + 8], eax
	mov dword ptr [rbx + 1], eax
	mov dword ptr [rbx + 12], r15d
	mov byte ptr [r14 + 2424], 1
.Le23d3:
	mov rdi, r14
	mov esi, r12d
	call find_station_index_by_hash
	mov rcx, qword ptr [rbp - 64]
	mov ebx, eax
	cmp ebx, dword ptr [rcx]
	je .Le235d
	mov ecx, dword ptr [r14 + 2404]
	lea rdi, [rip + aRadioCustomSta_2]
	mov rsi, r13
	mov edx, ebx
	xor eax, eax
	call write_log_line
	jmp .Le2340
	.size set_custom_station_state, . - set_custom_station_state
.endif

// Unsure: walks a counted list and returns the item with a given id.
.ifndef FROM_C_find_radio_station_by_id
	.section .text.find_radio_station_by_id,"ax",@progbits
	.globl find_radio_station_by_id
	.type find_radio_station_by_id,@function
find_radio_station_by_id:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14d, esi
	mov r15, rdi
	call get_station_count
	mov r12d, eax
	xor eax, eax
	test r14d, r14d
	je .L147543
	xor r13d, r13d
.L147519:
	cmp r12d, r13d
	je .L147541
	mov rdi, r15
	mov esi, r13d
	call get_station_by_index
	mov rdi, rax
	mov rbx, rax
	call get_station_name_hash
	inc r13d
	cmp eax, r14d
	jne .L147519
	mov rax, rbx
	jmp .L147543
.L147541:
	xor eax, eax
.L147543:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_radio_station_by_id, . - find_radio_station_by_id
.endif

// Returns a hash from a station's type 15 data when enabled.
.ifndef FROM_C_get_station_track_list_hash
	.section .text.get_station_track_list_hash,"ax",@progbits
	.globl get_station_track_list_hash
	.type get_station_track_list_hash,@function
get_station_track_list_hash:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	call get_station_data
	xor ebx, ebx
	test rax, rax
	je .L147588
	cmp byte ptr [rax], 15
	mov r14, rax
	jne .L147588
	mov edi, dword ptr [r14 + 16]
	push 12
	pop rsi
	call find_audio_metadata_of_type
	test rax, rax
	je .L147588
	cmp byte ptr [rax + 12], 0
	je .L147588
	mov ebx, dword ptr [r14 + 8]
.L147588:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_station_track_list_hash, . - get_station_track_list_hash
.endif

// Returns the data pointer of a radio station object.
.ifndef FROM_C_get_station_data
	.section .text.get_station_data,"ax",@progbits
	.globl get_station_data
	.type get_station_data,@function
get_station_data:
	push rbp
	mov rbp, rsp
	call get_radio_station_object
	test rax, rax
	je .L1475ff
	add rax, 760
	mov rdi, rax
	pop rbp
	jmp read_pointer_checked
.L1475ff:
	xor eax, eax
	pop rbp
	ret
	.size get_station_data, . - get_station_data
.endif

// Looks up an audio data entry by hash and checks its type byte.
.ifndef FROM_C_find_audio_metadata_of_type
	.section .text.find_audio_metadata_of_type,"ax",@progbits
	.globl find_audio_metadata_of_type
	.type find_audio_metadata_of_type,@function
find_audio_metadata_of_type:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, esi
	call get_audio_bank_entry
	test rax, rax
	je .L1476c7
	mov r12d, dword ptr [rax + 4]
	movzx eax, word ptr [rax + 8]
	lea ecx, [r12 + 2]
	cmp ecx, 3
	setb cl
	cmp ax, 10
	setae dl
	or dl, cl
	jne .L1476c7
	movzx eax, ax
	lea rdi, [8*rax + GAME_E0F41C0]
	call read_game_global_pointer
	test rax, rax
	je .L1476c7
	lea rdi, [rax + 88]
	mov r15, rax
	call read_pointer_checked
	test rax, rax
	je .L1476c7
	movzx ecx, word ptr [r15 + 96]
	mov r14, rax
	mov eax, r12d
	shr eax, 24
	cmp eax, ecx
	jae .L1476c7
	imul r15, rax, 248
	lea rdi, [r14 + r15 + 16]
	call read_pointer_checked
	cmp byte ptr [r14 + r15 + 241], 1
	sete cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L1476c7
	add r14, r15
	and r12d, 16777215
	cmp r12d, dword ptr [r14 + 24]
	jae .L1476c7
	movzx edx, byte ptr [rax + r12]
	mov rcx, rax
	xor eax, eax
	add rcx, r12
	cmp ebx, edx
	cmove rax, rcx
	jmp .L1476c9
.L1476c7:
	xor eax, eax
.L1476c9:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size find_audio_metadata_of_type, . - find_audio_metadata_of_type
.endif

// Returns a validated station object from a game lookup.
.ifndef FROM_C_get_radio_station_object
	.section .text.get_radio_station_object,"ax",@progbits
	.globl get_radio_station_object
	.type get_radio_station_object,@function
get_radio_station_object:
	test rdi, rdi
	je .L1476e5
	push rbp
	mov rbp, rsp
	mov eax, GAME_CODE_1F482B0
	call rax
	pop rbp
	jmp .L1476e7
.L1476e5:
	xor eax, eax
.L1476e7:
	lea rdx, [rax - 65536]
	xor ecx, ecx
	shr rdx, 16
	cmp rdx, 2147483647
	cmovb rcx, rax
	mov rax, rcx
	ret
	.size get_radio_station_object, . - get_radio_station_object
.endif

// Returns the data of an id in one of ten game audio tables.
.ifndef FROM_C_get_audio_bank_entry
	.section .text.get_audio_bank_entry,"ax",@progbits
	.globl get_audio_bank_entry
	.type get_audio_bank_entry,@function
get_audio_bank_entry:
	bt edi, 19
	jb .L1477af
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov eax, 1044
	mov ebx, edi
	bextr r14d, edi, eax
	lea edi, [8*r14 + GAME_E0F41C0]
	call read_game_global_pointer
	test rax, rax
	mov r15, rax
	setne al
	cmp r14d, 10
	setb cl
	and cl, al
	cmp cl, 1
	jne .L1477b2
	lea rdi, [r15 + 88]
	call read_pointer_checked
	test rax, rax
	je .L1477b2
	movzx ecx, word ptr [r15 + 96]
	mov r14, rax
	mov eax, ebx
	shr eax, 24
	cmp eax, ecx
	jae .L1477b2
	mov eax, eax
	imul r15, rax, 248
	lea rdi, [r14 + r15 + 152]
	call read_pointer_checked
	cmp byte ptr [r14 + r15 + 241], 1
	sete cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L1477b2
	add r14, r15
	and ebx, 524287
	cmp ebx, dword ptr [r14 + 148]
	jae .L1477b2
	imul ecx, ebx, 10
	add rax, rcx
	jmp .L1477b4
.L1477af:
	xor eax, eax
	ret
.L1477b2:
	xor eax, eax
.L1477b4:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_audio_bank_entry, . - get_audio_bank_entry
.endif

// Walks a station's track lists and collects up to N tracks.
.ifndef FROM_C_collect_station_tracks
	.section .text.collect_station_tracks,"ax",@progbits
	.globl collect_station_tracks
	.type collect_station_tracks,@function
collect_station_tracks:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	xor r14d, r14d
	mov dword ptr [rbp - 44], esi
	test rdi, rdi
	je .L14780a
	mov r15, rdi
	add rdi, 960
	call read_pointer_checked
	mov qword ptr [rbp - 56], rax
	test rax, rax
	je .L14780a
	mov eax, dword ptr [r15 + 968]
	mov ecx, 1024
	cmp eax, ecx
	cmovb ecx, eax
	mov qword ptr [rbp - 64], rcx
	jmp .L14781a
.L14780a:
	mov qword ptr [rbp - 56], 0
	mov qword ptr [rbp - 64], 0
.L14781a:
	push 2
	pop rbx
	xor ecx, ecx
.L14781f:
	cmp rcx, qword ptr [rbp - 64]
	jae .L1479e8
	cmp r14d, dword ptr [rbp - 44]
	jge .L1479e8
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 96], rcx
	lea r15, [rax + 8*rcx]
.L14783f:
	mov rdi, r15
	call read_pointer_checked
	test rax, rax
	je .L1479dc
	cmp r14d, dword ptr [rbp - 44]
	jge .L1479dc
	lea rdi, [rax + 8]
	mov r15, rax
	call read_pointer_checked
	test rax, rax
	je .L147896
	lea rdi, [rax + 8]
	mov r12, rax
	call read_pointer_checked
	test rax, rax
	je .L147896
	mov edx, dword ptr [r12 + 4]
	mov rcx, rax
	cmp edx, 64
	push 64
	pop rax
	cmovae edx, eax
	mov r12, rcx
	mov qword ptr [rbp - 72], rdx
	jmp .L1478a1
.L147896:
	xor r12d, r12d
	mov qword ptr [rbp - 72], 0
.L1478a1:
	xor edi, edi
	mov qword ptr [rbp - 88], r15
	mov qword ptr [rbp - 80], r12
.L1478ab:
	cmp rdi, qword ptr [rbp - 72]
	jae .L1479d3
	cmp r14d, dword ptr [rbp - 44]
	jge .L1479d3
	mov qword ptr [rbp - 104], rdi
	shl rdi, 4
	add rdi, r12
	call read_pointer_checked
	test rax, rax
	je .L1479c7
	cmp byte ptr [rax], 17
	mov r13, rax
	jne .L1479c7
	mov edi, dword ptr [r13 + 68]
	mov esi, ebx
	call find_audio_metadata_of_type
	cmp byte ptr [r13], 17
	jne .L1479c7
	mov r12, r13
	lea rcx, [rax + 12]
	add r12, 76
	test rax, rax
	cmovne r12, rcx
	je .L147913
	mov ebx, dword ptr [rax + 8]
	jmp .L147918
.L147913:
	movzx ebx, word ptr [r13 + 72]
.L147918:
	mov eax, 512
	cmp ebx, eax
	cmovae ebx, eax
	xor r15d, r15d
.L147925:
	cmp r15, rbx
	jae .L1479bc
	cmp r14d, dword ptr [rbp - 44]
	jge .L1479bc
	mov edi, dword ptr [r12 + 4*r15]
	push 15
	pop rsi
	call find_audio_metadata_of_type
	test rax, rax
	je .L147963
	mov edi, dword ptr [rax + 16]
	push 12
	pop rsi
	call find_audio_metadata_of_type
	test rax, rax
	je .L147963
	cmp byte ptr [rax + 12], 0
	setne sil
	jmp .L147967
.L147963:
	xor eax, eax
	xor esi, esi
.L147967:
	mov rcx, qword ptr [rip + station_track_table]
	movsxd rdx, r14d
	xor r8d, r8d
	lea rdi, [rcx + 8]
.L147978:
	cmp r8, rdx
	jge .L147993
	test sil, 1
	je .L147993
	cmp qword ptr [rdi], rax
	setne sil
	inc r8
	add rdi, 16
	jmp .L147978
.L147993:
	test sil, 1
	je .L1479b4
	mov esi, dword ptr [r12 + 4*r15]
	mov edi, dword ptr [r13 + 8]
	inc r14d
	shl rdx, 4
	mov dword ptr [rcx + rdx], esi
	mov dword ptr [rcx + rdx + 4], edi
	mov qword ptr [rcx + rdx + 8], rax
.L1479b4:
	inc r15
	jmp .L147925
.L1479bc:
	push 2
	pop rbx
	mov r15, qword ptr [rbp - 88]
	mov r12, qword ptr [rbp - 80]
.L1479c7:
	mov rdi, qword ptr [rbp - 104]
	inc rdi
	jmp .L1478ab
.L1479d3:
	add r15, 16
	jmp .L14783f
.L1479dc:
	mov rcx, qword ptr [rbp - 96]
	inc rcx
	jmp .L14781f
.L1479e8:
	mov eax, r14d
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size collect_station_tracks, . - collect_station_tracks
.endif

// Asks the game to set a track list on a station and remembers the request.
.ifndef FROM_C_request_station_track_list
	.section .text.request_station_track_list,"ax",@progbits
	.globl request_station_track_list
	.type request_station_track_list,@function
request_station_track_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov r15, rsi
	mov r14, rdi
	push 15
	pop rsi
	mov edi, r15d
	call find_audio_metadata_of_type
	mov rdi, r14
	mov rbx, rax
	call get_station_name_hash
	mov eax, eax
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 48], rax
	and qword ptr [rbp - 40], 0
	xor eax, eax
	vmovaps xmmword ptr [rbp - 64], xmm0
	test r14, r14
	je .L147aed
	test rbx, rbx
	je .L147aed
	cmp dword ptr [rip + current_station_track_hash], 0
	jne .L147aed
	vmovaps xmmword ptr [rip + radio_block_2eb870], xmm0
	vmovups xmmword ptr [rip + radio_data_2eb87c], xmm0
	mov byte ptr [rip + radio_data_2eb874], -86
	mov dword ptr [rip + radio_block_2eb870], 2863311378
	mov dword ptr [rip + radio_data_2eb878], r15d
	or dword ptr [rip + radio_data_2eb87c], -1
	mov rax, r15
	lea r12, [rip + radio_block_2eb870]
	lea r15, [rbp - 48]
	shr rax, 32
	mov dword ptr [rip + radio_int_2eb880], eax
	push 1
	pop rdx
	lea rcx, [rbp - 64]
	mov edi, NATIVE_FREEZE_RADIO_STATION
	mov rsi, r15
	call call_native_guarded
	mov eax, GAME_CODE_491B530
	mov rdi, r14
	mov rsi, r12
	xor edx, edx
	call rax
	mov eax, dword ptr [r15]
	mov dword ptr [rip + current_station_track_hash], eax
	cmp dword ptr [rip + locked_station_name_hash], 0
	push 120
	pop rax
	push 3
	pop rcx
	cmove ecx, eax
	mov rax, rbx
	mov qword ptr [rip + requested_station_track_list], rbx
	mov dword ptr [rip + station_request_retry_count], ecx
.L147aed:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size request_station_track_list, . - request_station_track_list
.endif

// Returns the number of tracks in the media block, at most eight.
.ifndef FROM_C_get_custom_track_count
	.section .text.get_custom_track_count,"ax",@progbits
	.globl get_custom_track_count
	.type get_custom_track_count,@function
get_custom_track_count:
	push rbp
	mov rbp, rsp
	cmp dword ptr [rip + is_custom_radio_enabled], 0
	je .L170ca7
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L170cab
.L170ca7:
	xor eax, eax
.L170ca9:
	pop rbp
	ret
.L170cab:
	call get_media_track_block
	test rax, rax
	je .L170ca7
	mov ecx, dword ptr [rax]
	cmp ecx, 826430293
	jne .L170ca7
	mov ecx, dword ptr [rax + 8]
	cmp ecx, 8
	push 8
	pop rax
	cmovb eax, ecx
	jmp .L170ca9
	.size get_custom_track_count, . - get_custom_track_count
.endif

// Tunes to another station when the custom one is switched off while playing.
.ifndef FROM_C_retune_after_custom_station_off
	.section .text.retune_after_custom_station_off,"ax",@progbits
	.globl retune_after_custom_station_off
	.type retune_after_custom_station_off,@function
retune_after_custom_station_off:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	vmovaps xmm0, xmmword ptr [rip + block_241a70]
	lea r12, [rbp - 80]
	lea r13, [rbp - 64]
	mov r14d, esi
	mov rbx, rdi
	mov edi, NATIVE_GET_PLAYER_RADIO_STATION_INDEX
	xor esi, esi
	xor edx, edx
	mov rcx, r13
	vmovaps xmmword ptr [r12], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [r13], xmm0
	call call_native_guarded
	mov esi, dword ptr [r13]
	mov rdi, rbx
	call get_station_by_index
	and qword ptr [r13], 0
	mov r15, rax
	push 1
	pop rdx
	mov edi, NATIVE_GET_PLAYER_RADIO_STATION_HAS_STARTED
	mov rsi, r12
	mov rcx, r13
	call call_native_guarded
	test byte ptr [r13], 1
	je .L170e24
	mov rdi, r15
	call get_station_name_hash
	cmp eax, r14d
	jne .L170e24
	push 1
	pop rsi
	mov eax, GAME_CODE_21AF710
	mov rdi, rbx
	call rax
	mov rdi, rbx
	mov r15, rax
	call get_station_count
	mov r12d, eax
	xor r14d, r14d
.L170d76:
	cmp r12d, r14d
	je .L170e24
	mov rdi, rbx
	mov esi, r14d
	call get_station_by_index
	mov rdi, rax
	mov r13, rax
	call get_station_kind_flags
	test eax, eax
	jne .L170de2
	mov rdi, r13
	call get_station_name_hash
	cmp eax, dword ptr [rip + custom_station_id]
	je .L170de2
	mov rdi, rbx
	mov esi, r14d
	call get_station_by_index
	mov rdi, rax
	call get_station_name_hash
	cmp eax, dword ptr [rip + second_custom_station_id]
	je .L170de2
	mov rdi, rbx
	mov esi, r14d
	call get_station_by_index
	mov rdi, rax
	call get_station_name_hash
	mov edi, eax
	call find_venue_station_slot
	test eax, eax
	je .L170de7
.L170de2:
	inc r14d
	jmp .L170d76
.L170de7:
	mov rdi, rbx
	mov esi, r14d
	call get_station_by_index
	mov rdi, rax
	mov rbx, rax
	call get_station_name_hash
	mov r12d, eax
	push 1
	pop rdx
	mov rdi, r15
	mov rsi, rbx
	call query_station_track
	mov ecx, eax
	lea rdi, [rip + aRadioCustomSta_3]
	mov esi, r14d
	mov rdx, r12
	xor eax, eax
	call write_log_line
.L170e24:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size retune_after_custom_station_off, . - retune_after_custom_station_off
.endif

// Writes a command to the helper's player mailbox and logs the outcome.
.ifndef FROM_C_send_player_command
	.section .text.send_player_command,"ax",@progbits
	.globl send_player_command
	.type send_player_command,@function
send_player_command:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_media_mailbox
	test rax, rax
	je .L170e6f
	mov dword ptr [rax + 80], ebx
	lock
	or dword ptr [rsp - 64], 0
	inc dword ptr [rax + 76]
	lea rax, [rip + aHelperNotRunni_0]
	lea rdx, [rip + aSent]
	test dword ptr [rip + media_player_state_bits], 1
	cmove rdx, rax
	jmp .L170e76
.L170e6f:
	lea rdx, [rip + aNoBox]
.L170e76:
	lea rdi, [rip + aPlayerCommandD]
	mov esi, ebx
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	jmp write_log_line
	.size send_player_command, . - send_player_command
.endif

// Sets or restores the four game text labels used for the custom track.
.ifndef FROM_C_update_now_playing_labels
	.section .text.update_now_playing_labels,"ax",@progbits
	.globl update_now_playing_labels
	.type update_now_playing_labels,@function
update_now_playing_labels:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdx
	mov r14, rsi
	mov r15d, edi
	lea r13, [rip + radio_block_2f2800]
	xor r12d, r12d
.L170ead:
	cmp r12, 4
	je .L170f02
	test r15d, r15d
	jne .L170ebf
	cmp qword ptr [r13], 0
	je .L170ef9
.L170ebf:
	mov ecx, r12d
	mov eax, r12d
	lea rdx, [rip + aLucretiaMyRefl]
	mov rdi, rbx
	shr ecx
	and eax, 1
	shl rcx, 5
	add rcx, rdx
	test eax, eax
	mov edx, 0
	mov esi, dword ptr [rcx + 4*rax + 24]
	cmove rdi, r14
	test r15d, r15d
	cmovne rdx, rdi
	mov edi, r12d
	call override_game_text_label
.L170ef9:
	inc r12
	add r13, 24
	jmp .L170ead
.L170f02:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_now_playing_labels, . - update_now_playing_labels
.endif

// Chooses the station to tune to from the usable ones.
.ifndef FROM_C_pick_replacement_station
	.section .text.pick_replacement_station,"ax",@progbits
	.globl pick_replacement_station
	.type pick_replacement_station,@function
pick_replacement_station:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov qword ptr [rbp - 80], rdx
	mov ebx, esi
	mov qword ptr [rbp - 56], rdi
	call get_station_count
	xor esi, esi
	xor r14d, r14d
	xor r15d, r15d
	mov dword ptr [rbp - 44], eax
	mov dword ptr [rbp - 68], ebx
.L170fbd:
	cmp esi, dword ptr [rbp - 44]
	je .L171082
	mov rdi, qword ptr [rbp - 56]
	mov qword ptr [rbp - 64], rsi
	call get_station_by_index
	mov rdi, rax
	mov r13, rax
	call is_station_selectable
	test eax, eax
	je .L171077
	mov rdi, r13
	mov dword ptr [rbp - 72], r14d
	mov qword ptr [rbp - 88], r15
	call get_station_settings
	mov r15d, dword ptr [rax + 12]
	xor r14d, r14d
	push 1
	pop rbx
	mov rsi, qword ptr [rbp - 64]
.L171004:
	cmp dword ptr [rbp - 44], r14d
	je .L171054
	mov rdi, qword ptr [rbp - 56]
	mov esi, r14d
	call get_station_by_index
	mov rdi, rax
	mov r12, rax
	call is_station_selectable
	push -1
	pop rcx
	test eax, eax
	je .L171033
	mov rdi, r12
	call get_station_settings
	mov ecx, dword ptr [rax + 12]
.L171033:
	mov rsi, qword ptr [rbp - 64]
	cmp ecx, r15d
	setb al
	sete cl
	cmp r14d, esi
	setb dl
	inc r14d
	and dl, cl
	or dl, al
	movzx eax, dl
	add ebx, eax
	jmp .L171004
.L171054:
	mov r14d, dword ptr [rbp - 72]
	mov r15, qword ptr [rbp - 88]
	mov eax, dword ptr [rbp - 68]
	cmp ebx, 25
	adc r14d, 0
	cmp ebx, 25
	cmovae r13, r15
	cmp ebx, eax
	mov ebx, eax
	cmove r15, r13
	jmp .L17107b
.L171077:
	mov rsi, qword ptr [rbp - 64]
.L17107b:
	inc esi
	jmp .L170fbd
.L171082:
	mov rax, qword ptr [rbp - 80]
	mov dword ptr [rax], r14d
	not r14d
	add ebx, r14d
	cmp ebx, 10
	jae .L1710ee
	test ebx, ebx
	je .L1710a6
	cmp ebx, 1
	jne .L1710af
	lea rax, [rip + second_custom_station_id]
	jmp .L1710bd
.L1710a6:
	lea rax, [rip + custom_station_id]
	jmp .L1710bd
.L1710af:
	mov eax, ebx
	lea rcx, [rip + venue_station_slots]
	lea rax, [rcx + 4*rax - 8]
.L1710bd:
	mov ebx, dword ptr [rax]
	xor r14d, r14d
.L1710c2:
	test ebx, ebx
	je .L1710ee
	cmp r14d, dword ptr [rbp - 44]
	jae .L1710ee
	mov rdi, qword ptr [rbp - 56]
	mov esi, r14d
	call get_station_by_index
	mov rdi, rax
	mov r12, rax
	call get_station_name_hash
	cmp eax, ebx
	cmove r15, r12
	inc r14d
	jmp .L1710c2
.L1710ee:
	mov rax, r15
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size pick_replacement_station, . - pick_replacement_station
.endif

// Checks a station is visible, not custom and unlocked.
.ifndef FROM_C_is_station_selectable
	.section .text.is_station_selectable,"ax",@progbits
	.globl is_station_selectable
	.type is_station_selectable,@function
is_station_selectable:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	call get_station_name_hash
	mov r15d, eax
	xor r14d, r14d
	mov r12d, 0
	cmp eax, dword ptr [rip + custom_station_id]
	je .L171141
	cmp r15d, dword ptr [rip + second_custom_station_id]
	je .L171141
	mov edi, r15d
	call find_venue_station_slot
	xor r12d, r12d
	test eax, eax
	sete r12b
.L171141:
	test r15d, r15d
	je .L171158
	mov rdi, rbx
	call get_station_kind_flags
	xor r14d, r14d
	cmp eax, 2
	cmovb r14d, r12d
.L171158:
	mov eax, r14d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size is_station_selectable, . - is_station_selectable
.endif

// Returns whether a station is hidden or is the second custom one.
.ifndef FROM_C_get_station_lock_state
	.section .text.get_station_lock_state,"ax",@progbits
	.globl get_station_lock_state
	.type get_station_lock_state,@function
get_station_lock_state:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call find_venue_station_slot
	test eax, eax
	jne .L17118b
	test ebx, ebx
	je .L171188
	xor eax, eax
	cmp ebx, dword ptr [rip + second_custom_station_id]
	setne al
	neg eax
	jmp .L17118b
.L171188:
	push -1
	pop rax
.L17118b:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_station_lock_state, . - get_station_lock_state
.endif

// Unsure: returns the first value of the current radio object, or zero.
.ifndef FROM_C_get_current_station_value
	.section .text.get_current_station_value,"ax",@progbits
	.globl get_current_station_value
	.type get_current_station_value,@function
get_current_station_value:
	push rbp
	mov rbp, rsp
	call get_audio_bank_entry
	test rax, rax
	je .L1711a4
	mov eax, dword ptr [rax]
	jmp .L1711a6
.L1711a4:
	xor eax, eax
.L1711a6:
	pop rbp
	ret
	.size get_current_station_value, . - get_current_station_value
.endif

// Returns the track list pointer of the media block.
.ifndef FROM_C_get_media_track_block
	.section .text.get_media_track_block,"ax",@progbits
	.globl get_media_track_block
	.type get_media_track_block,@function
get_media_track_block:
	push rbp
	mov rbp, rsp
	call get_media_mailbox
	test rax, rax
	je .L1711c5
	mov edx, dword ptr [rax + 120]
	mov ecx, dword ptr [rax + 124]
	shl rcx, 32
	or rcx, rdx
	jmp .L1711c7
.L1711c5:
	xor ecx, ecx
.L1711c7:
	xor eax, eax
	test cl, 7
	cmove rax, rcx
	pop rbp
	ret
	.size get_media_track_block, . - get_media_track_block
.endif

// Returns the media player mailbox from the shared block.
.ifndef FROM_C_get_media_mailbox
	.section .text.get_media_mailbox,"ax",@progbits
	.globl get_media_mailbox
	.type get_media_mailbox,@function
get_media_mailbox:
	push rbp
	mov rbp, rsp
	call get_helper_shared_block
	test rax, rax
	je .L1711ef
	mov edx, dword ptr [rax + 116]
	mov ecx, dword ptr [rax + 120]
	shl rcx, 32
	or rcx, rdx
	jmp .L1711f1
.L1711ef:
	xor ecx, ecx
.L1711f1:
	xor eax, eax
	test cl, 7
	cmove rax, rcx
	pop rbp
	ret
	.size get_media_mailbox, . - get_media_mailbox
.endif

// Replaces a game text label with our own text or restores it.
.ifndef FROM_C_override_game_text_label
	.section .text.override_game_text_label,"ax",@progbits
	.globl override_game_text_label
	.type override_game_text_label,@function
override_game_text_label:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r13d, esi
	movabs r14, -4294967296
	movsxd rbx, edi
	lea r12, [rip + radio_data_2f27f0]
	mov qword ptr [rbp - 56], rdx
	test rdx, rdx
	je .L17123d
	imul rax, rbx, 24
	cmp qword ptr [rax + r12 + 16], 0
	je .L17133a
.L17123d:
	mov qword ptr [rbp - 72], r14
.L171241:
	mov qword ptr [rbp - 48], 0
	xor r14d, r14d
.L17124c:
	mov eax, GAME_CODE_401050
	mov edi, GAME_EB6B330
	movabs r15, 140737488289792
	vzeroupper
	call rax
	lea rdi, [rbp - 72]
	mov eax, GAME_CODE_236B340
	mov esi, r13d
	xor edx, edx
	xor ecx, ecx
	mov dword ptr [rbp - 60], r13d
	call rax
	imul rdx, rbx, 24
	mov r13, rax
	mov sil, 1
	add r13, -65536
	lea rcx, [r12 + rdx]
	mov rdx, qword ptr [rdx + r12 + 16]
	test rdx, rdx
	je .L1712c4
	mov rbx, r15
	cmp r13, r15
	jae .L1712b1
	cmp rax, qword ptr [rcx]
	jne .L1712b1
	cmp qword ptr [rax + 8], rdx
	je .L1713fb
.L1712b1:
	and qword ptr [rcx + 16], 0
	lea r12, [rip + aLostPackageRel]
	xor edx, edx
	mov r15, r14
	jmp .L1712cf
.L1712c4:
	mov rbx, r15
	xor edx, edx
	mov r15, r14
.L1712cc:
	xor r12d, r12d
.L1712cf:
	mov r14, qword ptr [rbp - 56]
	cmp r13, rbx
	setb dil
	test r14, r14
	setne r8b
	and r8b, dil
	cmp r8b, 1
	jne .L1713a1
	mov rdi, -65536
	add rdi, qword ptr [rax + 8]
	cmp rdi, rbx
	jae .L1713a1
	mov r8, qword ptr [rbp - 48]
	test rdx, rdx
	sete dil
	not r8b
	test r8b, dil
	jne .L17139e
	test rdx, rdx
	cmove rdx, r15
	xor edi, edi
.L171322:
	cmp rdi, 127
	je .L17137b
	mov r8b, byte ptr [r14 + rdi]
	test r8b, r8b
	je .L17137b
	mov byte ptr [rdx + rdi], r8b
	inc rdi
	jmp .L171322
.L17133a:
	push 16
	pop rsi
	mov eax, GAME_CODE_9D0100
	mov edi, 128
	call rax
	mov qword ptr [rbp - 72], r14
	test rax, rax
	je .L171241
	vxorps xmm0, xmm0, xmm0
	mov r14, rax
	vmovups ymmword ptr [rax + 96], ymm0
	vmovups ymmword ptr [rax + 64], ymm0
	vmovups ymmword ptr [rax + 32], ymm0
	vmovups ymmword ptr [rax], ymm0
	mov al, 1
	mov qword ptr [rbp - 48], rax
	jmp .L17124c
.L17137b:
	mov byte ptr [rdx + rdi], 0
	test sil, sil
	je .L1713a1
	mov qword ptr [rcx], rax
	lea r12, [rip + aShowsOurs]
	mov rsi, qword ptr [rax + 8]
	mov qword ptr [rcx + 8], rsi
	mov qword ptr [rcx + 16], rdx
	mov qword ptr [rax + 8], rdx
.L17139e:
	xor r15d, r15d
.L1713a1:
	mov eax, GAME_CODE_401000
	mov edi, GAME_EB6B330
	call rax
	test r15, r15
	je .L1713bc
	mov eax, GAME_CODE_7A4CA0
	mov rdi, r15
	call rax
.L1713bc:
	test r12, r12
	jne .L1713d8
	cmp r13, rbx
	setb al
	test r14, r14
	sete cl
	or cl, al
	jne .L1713ec
	lea r12, [rip + data_25a66e]
.L1713d8:
	mov esi, dword ptr [rbp - 60]
	lea rdi, [rip + aAirplayLabelXS]
	mov rdx, r12
	xor eax, eax
	call write_log_line
.L1713ec:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1713fb:
	cmp qword ptr [rbp - 56], 0
	je .L17140c
	mov r15, r14
	xor esi, esi
	jmp .L1712cc
.L17140c:
	mov rsi, qword ptr [rcx + 8]
	mov r14, qword ptr [rbp - 56]
	lea r12, [rip + data_259a9e]
	mov r15, rdx
	mov qword ptr [rax + 8], rsi
	and qword ptr [rcx + 16], 0
	jmp .L1713a1
	.size override_game_text_label, . - override_game_text_label
.endif

// Checks a custom station was audible within the last 94 ticks.
.ifndef FROM_C_is_station_heard_recently
	.section .text.is_station_heard_recently,"ax",@progbits
	.globl is_station_heard_recently
	.type is_station_heard_recently,@function
is_station_heard_recently:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, qword ptr [GAME_EBBB860]
	test edi, edi
	lea rax, [rip + station_heard_counter]
	lea rcx, [rip + int_2f2c30]
	cmove rcx, rax
	mov r14d, dword ptr [rcx]
	mov rdi, rbx
	call is_valid_pointer
	test r14d, r14d
	setne cl
	and cl, al
	xor eax, eax
	cmp cl, 1
	jne .L17147a
	mov ecx, dword ptr [rbx + 5448]
	xor eax, eax
	sub ecx, r14d
	cmp ecx, 94
	setb al
.L17147a:
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_station_heard_recently, . - is_station_heard_recently
.endif

// Copies a title, replacing control and markup characters with spaces.
.ifndef FROM_C_copy_safe_label_text
	.section .text.copy_safe_label_text,"ax",@progbits
	.globl copy_safe_label_text
	.type copy_safe_label_text,@function
copy_safe_label_text:
	dec edx
	xor eax, eax
	push 32
	pop rcx
.L171486:
	cmp rdx, rax
	je .L1714cb
	mov r8b, byte ptr [rsi + rax]
	test r8b, r8b
	je .L1714c8
	mov r9d, r8d
	movzx r10d, r8b
	and r9b, -3
	cmp r8b, 33
	cmovb r10d, ecx
	cmp r9b, 60
	cmove r10d, ecx
	cmp r8b, 38
	cmove r10d, ecx
	cmp r8b, 126
	cmove r10d, ecx
	mov byte ptr [rdi + rax], r10b
	inc rax
	jmp .L171486
.L1714c8:
	mov rdx, rax
.L1714cb:
	mov rax, rdx
	sub rdx, 1
	jb .L1714e2
	cmp byte ptr [rsi + rax], 0
	je .L1714e2
	mov cl, byte ptr [rsi + rax]
	cmp cl, -65
	jle .L1714cb
.L1714e2:
	mov byte ptr [rdi + rax], 0
	ret
	.size copy_safe_label_text, . - copy_safe_label_text
.endif

// Returns the safe title of a track by index.
.ifndef FROM_C_get_track_title
	.section .text.get_track_title,"ax",@progbits
	.globl get_track_title
	.type get_track_title,@function
get_track_title:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14d, edi
	call get_media_track_block
	mov byte ptr [rbx], 0
	test rax, rax
	je .L171522
	mov ecx, dword ptr [rax]
	cmp ecx, 826430293
	jne .L171522
	movsxd rcx, r14d
	imul rcx, rcx, 72
	lea rsi, [rax + rcx + 80]
	push 64
	pop rdx
	mov rdi, rbx
	call copy_safe_label_text
.L171522:
	mov rax, rbx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_track_title, . - get_track_title
.endif

// Returns the channel count when the list is ready.
.ifndef FROM_C_get_station_count_1b5bcd
	.section .text.get_station_count_1b5bcd,"ax",@progbits
	.globl get_station_count_1b5bcd
	.type get_station_count_1b5bcd,@function
get_station_count_1b5bcd:
	push rbp
	mov rbp, rsp
	call is_station_list_ready
	test eax, eax
	je .L1b5be0
	mov eax, dword ptr [rip + television_station_count]
.L1b5be0:
	pop rbp
	ret
	.size get_station_count_1b5bcd, . - get_station_count_1b5bcd
.endif

// Checks the channel list state is loaded.
.ifndef FROM_C_is_station_list_ready
	.section .text.is_station_list_ready,"ax",@progbits
	.globl is_station_list_ready
	.type is_station_list_ready,@function
is_station_list_ready:
	xor eax, eax
	cmp byte ptr [rip + byte_2f2edc], 2
	sete al
	ret
	.size is_station_list_ready, . - is_station_list_ready
.endif

// Checks the shared station list from the helper is valid.
.ifndef FROM_C_is_helper_station_list_ready
	.section .text.is_helper_station_list_ready,"ax",@progbits
	.globl is_helper_station_list_ready
	.type is_helper_station_list_ready,@function
is_helper_station_list_ready:
	mov rcx, qword ptr [rip + picture_loader_shared]
	xor eax, eax
	test rcx, rcx
	je .L1b5c3c
	mov rcx, qword ptr [rip + picture_loader_shared]
	mov ecx, dword ptr [rcx + 4096]
	cmp ecx, 1398032464
	jne .L1b5c3c
	mov rcx, qword ptr [rip + picture_loader_shared]
	mov ecx, dword ptr [rcx + 4108]
	test cl, 1
	jne .L1b5c3c
	mov rax, qword ptr [rip + picture_loader_shared]
	mov ecx, dword ptr [rax + 4112]
	xor eax, eax
	cmp ecx, 129
	setb al
.L1b5c3c:
	ret
	.size is_helper_station_list_ready, . - is_helper_station_list_ready
.endif

// Returns a radio station's name, with fallbacks for hidden ones.
.ifndef FROM_C_format_station_name
	.section .text.format_station_name,"ax",@progbits
	.globl format_station_name
	.type format_station_name,@function
format_station_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, rdx
	mov r14, rcx
	mov r15, rsi
	call get_station_name_hash
	mov edi, eax
	mov r12d, eax
	call find_or_queue_cached_entry
	mov edi, r12d
	mov r13, rax
	call find_venue_station_slot
	test eax, eax
	je .L1b825f
	mov edi, r12d
	call find_venue_station_slot
	lea edi, [rax - 1]
	mov rsi, rbx
	call get_track_title
.L1b825a:
	mov r13, rbx
	jmp .L1b8264
.L1b825f:
	test r13, r13
	je .L1b8276
.L1b8264:
	mov rax, r13
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1b8276:
	test r14, r14
	je .L1b82bc
	lea rdi, [rip + aHidden_1]
	add r15, -44
	call translate_text
	mov rdi, rbx
	mov rsi, r15
	mov rdx, rax
	call copy_utf8_string
	add r14, 12
	push 40
	pop rdx
	mov rdi, rax
	mov rsi, r14
	call sanitize_label_text
	lea rsi, [rip + data_25fea9]
	mov rdi, rax
	call append_string
	jmp .L1b825a
.L1b82bc:
	lea rdi, [rip + aStation_0]
	add r15, -11
	call translate_text
	mov rdi, rbx
	mov rsi, r15
	mov rdx, rax
	call copy_utf8_string
	mov rdi, rax
	mov esi, r12d
	call append_hex_number
	jmp .L1b825a
	.size format_station_name, . - format_station_name
.endif

// Appends up to six names separated by commas while they fit.
.ifndef FROM_C_append_track_names
	.section .text.append_track_names,"ax",@progbits
	.globl append_track_names
	.type append_track_names,@function
append_track_names:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, edx
	mov byte ptr [rdi], 0
	mov r14, rdi
	mov qword ptr [rbp - 48], rsi
	add rax, rdi
	mov qword ptr [rbp - 56], rax
	mov eax, dword ptr [rsi + 96]
	cmp eax, 6
	push 6
	pop rbx
	cmovb ebx, eax
	xor r15d, r15d
.L1b83a3:
	cmp rbx, r15
	je .L1b8403
	mov r13, qword ptr [rbp - 56]
	sub r13, r14
	cmp r13, 12
	jle .L1b8403
	mov rax, qword ptr [rbp - 48]
	mov edi, dword ptr [rax + 4*r15 + 100]
	push 7
	pop rsi
	call find_audio_metadata_of_type
	test rax, rax
	je .L1b83fe
	mov r12, rax
	test r15, r15
	je .L1b83e5
	mov rdi, r14
	lea rsi, [rip + data_2656b9]
	call append_string
	mov r14, rax
.L1b83e5:
	add r13d, -2
	add r12, 5
	mov rdi, r14
	mov rsi, r12
	mov edx, r13d
	call sanitize_label_text
	mov r14, rax
.L1b83fe:
	inc r15
	jmp .L1b83a3
.L1b8403:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size append_track_names, . - append_track_names
.endif

// Returns the current position and length of the playing media.
.ifndef FROM_C_get_media_playback_position
	.section .text.get_media_playback_position,"ax",@progbits
	.globl get_media_playback_position
	.type get_media_playback_position,@function
get_media_playback_position:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rsi
	mov r14d, edi
	test edi, edi
	je .L1b8446
	mov r15d, dword ptr [rip + radio_int_2cb378]
	mov r12d, dword ptr [rip + radio_track_position_ms]
	add r12d, dword ptr [GAME_EB99610]
	sub r12d, dword ptr [rip + radio_int_2cb388]
	jmp .L1b844c
.L1b8446:
	xor r15d, r15d
	xor r12d, r12d
.L1b844c:
	cmp dword ptr [rip + is_radio_track_timer_on], 0
	je .L1b8461
	test dword ptr [rip + media_player_feature_bits], 2
	jne .L1b8465
.L1b8461:
	xor eax, eax
	jmp .L1b846a
.L1b8465:
	call get_helper_shared_block
.L1b846a:
	cmp dword ptr [rip + is_radio_paused_custom], 0
	je .L1b8488
	test dword ptr [rip + media_player_state_bits], 2
	jne .L1b8483
	xor eax, eax
	jmp .L1b8488
.L1b8483:
	call get_media_mailbox
.L1b8488:
	test r14d, r14d
	je .L1b84b4
	cmp dword ptr [rip + is_radio_track_timer_on], 0
	jne .L1b849f
	cmp dword ptr [rip + is_radio_paused_custom], 0
	je .L1b84b4
.L1b849f:
	test rax, rax
	je .L1b84ae
	mov r12d, dword ptr [rax + 24]
	mov r15d, dword ptr [rax + 20]
	jmp .L1b84b4
.L1b84ae:
	xor r15d, r15d
	xor r12d, r12d
.L1b84b4:
	cmp r12d, r15d
	mov dword ptr [rbx], r15d
	cmovl r15d, r12d
	xor eax, eax
	test r12d, r12d
	cmovns eax, r15d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_media_playback_position, . - get_media_playback_position
.endif

// Copies bytes from the shared channel list if it did not change.
.ifndef FROM_C_read_station_data
	.section .text.read_station_data,"ax",@progbits
	.globl read_station_data
	.type read_station_data,@function
read_station_data:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, qword ptr [rip + television_shared_data]
	mov ebx, ecx
	mov r12d, edx
	mov r13d, esi
	mov qword ptr [rbp - 48], rdi
	call get_station_count_1b5bcd
	xor r14d, r14d
	test eax, eax
	je .L1b858c
	cmp ebx, dword ptr [rip + television_station_index]
	jne .L1b858c
	lea rdi, [r15 + 4096]
	call is_media_header_valid
	test eax, eax
	je .L1b858c
	mov eax, dword ptr [r15 + 4120]
	cmp eax, ebx
	jne .L1b858c
	mov rdi, qword ptr [rbp - 48]
	mov eax, r13d
	mov edx, r12d
	lea rsi, [r15 + rax + 8192]
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xbb,0x7a,0xe4,0xff
.else
	.byte 0x67,0xe8,0x6e,0x76,0xe4,0xff
.endif
	mov eax, dword ptr [r15 + 4120]
	xor r14d, r14d
	cmp eax, ebx
	sete r14b
.L1b858c:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size read_station_data, . - read_station_data
.endif

// Copies a station name from the helper's list without markup characters.
.ifndef FROM_C_read_helper_station_name
	.section .text.read_helper_station_name,"ax",@progbits
	.globl read_helper_station_name
	.type read_helper_station_name,@function
read_helper_station_name:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 64
	mov rbx, rsi
	mov r14d, edi
	call is_helper_station_list_ready
	test eax, eax
	sete cl
	cmp r14d, 127
	seta dl
	xor eax, eax
	or dl, cl
	jne .L1b88d8
	mov rcx, qword ptr [rip + picture_loader_shared]
	mov ecx, dword ptr [rcx + 4108]
	test cl, 1
	jne .L1b88d8
	mov rdx, qword ptr [rip + picture_loader_shared]
	cmp r14d, dword ptr [rdx + 4112]
	jae .L1b88d8
	mov rdx, qword ptr [rip + picture_loader_shared]
	shl r14d, 6
	vmovups ymm0, ymmword ptr [rdx + r14 + 8192]
	vmovups ymm1, ymmword ptr [rdx + r14 + 8224]
	vmovups ymmword ptr [rbp - 48], ymm1
	vmovups ymmword ptr [rbp - 80], ymm0
	mov rdx, qword ptr [rip + picture_loader_shared]
	mov edx, dword ptr [rdx + 4108]
	cmp edx, ecx
	jne .L1b88d8
	xor eax, eax
	mov byte ptr [rbp - 21], 0
	push 32
	pop rcx
.L1b88a0:
	movzx esi, byte ptr [rbp + rax - 80]
	mov dl, 32
	cmp esi, 38
	je .L1b88c9
	cmp esi, 60
	je .L1b88c9
	cmp esi, 62
	je .L1b88c9
	cmp esi, 126
	je .L1b88c9
	test esi, esi
	je .L1b88d1
	movzx edx, sil
	cmp dl, 33
	cmovb edx, ecx
.L1b88c9:
	mov byte ptr [rbx + rax], dl
	inc rax
	jmp .L1b88a0
.L1b88d1:
	mov byte ptr [rbx + rax], 0
	mov eax, dword ptr [rbp - 20]
.L1b88d8:
	add rsp, 64
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	ret
	.size read_helper_station_name, . - read_helper_station_name
.endif

// Audio hook that mixes the menu's sounds and media into the game's voices.
.ifndef FROM_C_mix_menu_audio
	.section .text.mix_menu_audio,"ax",@progbits
	.globl mix_menu_audio
	.type mix_menu_audio,@function
mix_menu_audio:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1352
	mov eax, GAME_CODE_A049F0
	mov rbx, rdi
	call rax
	mov ecx, dword ptr [rip + menu_audio_left_level]
	mov edx, dword ptr [rip + menu_audio_right_level]
	movzx esi, word ptr [rbx + 52]
	mov r12, rax
	mov r13b, 1
	mov qword ptr [rbp - 168], rbx
	test edx, edx
	movzx r15d, si
	setns al
	cmp edx, r15d
	sete dl
	test al, dl
	je .L1c5f1d
	xor esi, esi
	mov dl, 1
	jmp .L1c5f89
.L1c5f1d:
	test ecx, ecx
	js .L1c5f36
	cmp ecx, r15d
	setne al
	cmp r15w, 205
	setb dl
	test dl, al
	jne .L1c5f3e
	jmp .L1c5f60
.L1c5f36:
	cmp r15w, 204
	ja .L1c5f75
.L1c5f3e:
	mov eax, r15d
	lea rdx, [rip + radio_channel_volumes]
	shr eax, 5
	mov eax, dword ptr [rdx + 4*rax]
	bt eax, r15d
	jae .L1c5f60
	cmp dword ptr [rip + radio_int_2f2b08], 0
	setne dl
	jmp .L1c5f71
.L1c5f60:
	test ecx, ecx
	setns al
	cmp ecx, r15d
	sete cl
	test al, cl
	je .L1c5f75
	xor edx, edx
.L1c5f71:
	xor esi, esi
	jmp .L1c5f89
.L1c5f75:
	mov edi, r15d
	call is_audio_voice_marked
	test eax, eax
	setne al
	xor edx, edx
	mov r13d, eax
	mov esi, eax
.L1c5f89:
	mov rax, qword ptr [rip + menu_audio_source_state]
	inc r15d
	mov qword ptr [rbp - 112], rax
	movzx eax, al
	cmp eax, r15d
	mov eax, r13d
	sete r14b
	or al, r14b
	test r12b, r12b
	setne cl
	and cl, al
	cmp cl, 1
	jne .L1c7323
	mov dword ptr [rbp - 128], esi
	mov dword ptr [rbp - 176], edx
	mov qword ptr [rbp - 144], r12
	lock
	inc dword ptr [rip + int_3020cc]
	mov r15, qword ptr [GAME_E142B98]
	mov r12, qword ptr [GAME_EBBB860]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L1c5ff8
	mov rax, qword ptr [r15 + 40]
	mov qword ptr [rbp - 216], rax
	jmp .L1c6003
.L1c5ff8:
	mov qword ptr [rbp - 216], 0
.L1c6003:
	mov rax, qword ptr [rbp - 168]
	mov rdi, r12
	movzx ebx, word ptr [rax + 120]
	call is_valid_pointer
	test eax, eax
	je .L1c6024
	mov r15d, dword ptr [r12 + 5448]
	jmp .L1c602e
.L1c6024:
	mov r15d, dword ptr [rip + station_heard_counter]
	inc r15d
.L1c602e:
	mov rdi, qword ptr [rbp - 216]
	mov r12, qword ptr [rbp - 144]
	call is_valid_pointer
	mov edx, dword ptr [rbp - 176]
	mov ecx, dword ptr [rbp - 128]
	test eax, eax
	je .L1c7323
	lea eax, [rbx - 5]
	cmp ax, -4
	jb .L1c7323
	not r13b
	and r13b, r14b
	mov byte ptr [rbp - 45], r13b
	je .L1c615c
	mov eax, r15d
	xchg dword ptr [rip + radio_int_3022f0], eax
	xor r14d, r14d
	mov r13, qword ptr [rbp - 168]
	sub r15d, eax
	je .L1c720b
	mov rcx, qword ptr [rbp - 112]
	mov eax, ecx
	shr eax, 24
	je .L1c66d6
	cmp eax, 253
	je .L1c623f
	cmp eax, 254
	je .L1c62d3
	cmp eax, 255
	jne .L1c66e2
	cmp r15d, 1
	ja .L1c7338
	cmp dword ptr [rip + radio_int_3022f4], 0
	jne .L1c7338
.L1c60d2:
	mov rcx, qword ptr [rbp - 112]
	and dword ptr [rip + radio_int_3022f4], 0
	shr rcx, 32
	cmp dword ptr [rip + radio_int_3024a0], ecx
	je .L1c76d1
	mov eax, ecx
	mov dword ptr [rip + radio_int_3024a0], ecx
	and eax, 15
	dec eax
	cmp eax, 6
	ja .L1c76d1
	lea rdx, [rip + jpt_1C6114]
	mov rdi, rcx
	movsxd rax, dword ptr [rdx + 4*rax]
	add rax, rdx
	jmp rax
	mov edi, 784
	mov esi, 390
	xor edx, edx
	mov ecx, 6200
	call start_tone_voice
	push 88
	pop rdx
	mov edi, 988
	mov esi, 380
	mov ecx, 5500
	call start_tone_voice
	mov edi, 1175
	mov esi, 395
	mov edx, 176
	mov ecx, 5200
	jmp .L1c76cc
.L1c615c:
	xor r14d, r14d
	test cl, cl
	jne .L1c7204
	lea rax, [rip + int_2f2c30]
	lea rcx, [rip + station_heard_counter]
	test dl, dl
	cmovne rcx, rax
	mov eax, r15d
	xchg dword ptr [rcx], eax
	mov r13, qword ptr [rbp - 168]
	cmp eax, r15d
	je .L1c720b
	test dl, dl
	je .L1c61e6
	call is_tv_audio_playable
	test eax, eax
	je .L1c6789
	call get_media_mailbox
	mov r12, rax
	call is_tv_audio_playable
	test eax, eax
	je .L1c6795
	xor eax, eax
	xchg byte ptr [rip + radio_byte_2f2b44], al
	test al, al
	je .L1c61d3
	mov eax, dword ptr [r12 + 52]
	mov dword ptr [r12 + 96], eax
	mov byte ptr [rip + radio_byte_302594], 0
.L1c61d3:
	lea rsi, [rip + radio_byte_302594]
	lea rdx, [rbp - 1392]
	mov rdi, r12
	jmp .L1c6216
.L1c61e6:
	call is_radio_audio_playable
	test eax, eax
	je .L1c6789
	call is_radio_audio_playable
	test eax, eax
	je .L1c6795
	call get_helper_shared_block
	lea rsi, [rip + radio_data_302595]
	lea rdx, [rbp - 1392]
	mov rdi, rax
.L1c6216:
	call read_resampled_audio_block
	lock
	add dword ptr [rip + int_3020d0], eax
	mov r14d, 256
	mov r12, qword ptr [rbp - 144]
	cmp eax, 255
	jbe .L1c67aa
	jmp .L1c720b
.L1c623f:
	and dword ptr [rip + radio_int_3022f4], 0
	xor edx, edx
	push -1
	pop rcx
	lea rsi, [rip + data_2f2290]
	xor eax, eax
.L1c6254:
	cmp rdx, 5
	je .L1c628e
	mov edi, dword ptr [rsi]
	test edi, edi
	je .L1c6285
	test ecx, ecx
	mov r9d, edi
	sets r8b
	sub r9d, eax
	test r9d, r9d
	setg r9b
	or r9b, r8b
	mov r8d, edx
	jne .L1c6280
	mov r8d, ecx
	mov edi, eax
.L1c6280:
	mov ecx, r8d
	mov eax, edi
.L1c6285:
	inc rdx
	add rsi, 4
	jmp .L1c6254
.L1c628e:
	test ecx, ecx
	js .L1c67b9
	cmp eax, dword ptr [rip + radio_int_302588]
	je .L1c67b9
	mov edx, dword ptr [rip + radio_int_302590]
	mov ecx, ecx
	lea rsi, [rip + radio_data_2c1388]
	mov dword ptr [rip + radio_int_302588], eax
	movzx ecx, byte ptr [rcx + rsi]
	inc edx
	mov dword ptr [rip + radio_int_302590], edx
	shl edx, 4
	or ecx, edx
	mov dword ptr [rip + radio_int_30258c], ecx
	jmp .L1c67bf
.L1c62d3:
	and dword ptr [rip + radio_int_3022f4], 0
	mov rax, qword ptr [rip + drone_physics_parameters]
	vxorps xmm0, xmm0, xmm0
	test rax, rax
	je .L1c62ef
	vmovss xmm0, dword ptr [rax + 116]
.L1c62ef:
	vmovss dword ptr [rbp - 112], xmm0
	vmovups xmm0, xmmword ptr [rip + data_2d8070]
	lea rdi, [rip + drone_velocity_xy]
	mov rsi, rdi
	vmovaps xmmword ptr [rbp - 352], xmm0
	call dot_product_18378e
	vmovss xmm10, dword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rip + int_240840]
	vmovss xmm2, dword ptr [rip + int_240238]
	vmovss xmm3, dword ptr [rip + int_2403e8]
	vmovss xmm4, dword ptr [rip + int_240140]
	vmovss xmm5, dword ptr [rip + int_23ff88]
	mov eax, dword ptr [rip + int_2ca118]
	vxorps xmm6, xmm6, xmm6
	xor ecx, ecx
	lea rdx, [rip + radio_data_2415b0]
	vxorps xmm9, xmm9, xmm9
	vmovss dword ptr [rbp - 64], xmm6
.L1c635d:
	cmp rcx, 16
	je .L1c63f1
	vmovss xmm7, dword ptr [rbp + rcx - 352]
	vxorps xmm6, xmm6, xmm6
	vucomiss xmm10, xmm6
	jbe .L1c638e
	vdivss xmm6, xmm7, xmm10
	vminss xmm8, xmm1, xmm6
	vcmpltss xmm6, xmm6, xmm9
	vandnps xmm6, xmm6, xmm8
.L1c638e:
	vdivss xmm7, xmm7, xmm2
	vmovss xmm8, dword ptr [rbp - 64]
	vmulss xmm11, xmm6, xmm4
	vmulss xmm7, xmm7, dword ptr [rcx + rdx]
	vfmadd213ss xmm11, xmm6, xmm5
	vmovss dword ptr [rbp + rcx - 272], xmm7
	vmulss xmm7, xmm6, xmm6
	vfmadd231ss xmm8, xmm7, xmm3
	vmulss xmm7, xmm6, dword ptr [rip + int_2407dc]
	vmovss dword ptr [rbp - 64], xmm8
	vmovss xmm8, dword ptr [rip + int_23fd10]
	vminss xmm8, xmm8, xmm7
	vcmpltss xmm7, xmm7, xmm9
	vandnps xmm7, xmm7, xmm8
	vmulss xmm6, xmm11, xmm7
	vmovss dword ptr [rbp + rcx - 368], xmm6
	add rcx, 4
	jmp .L1c635d
.L1c63f1:
	vsqrtss xmm0, xmm0, xmm0
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vmovss xmm2, dword ptr [rbp - 64]
	mov edi, 625341585
	lea rsi, [rbp - 1392]
	lea r13, [rip + audio_voice_filter_state]
	lea r12, [rip + radio_data_2c1360]
	vcvtsi2ss xmm1, xmm15, eax
	vmulss xmm0, xmm0, xmm0
	vdivss xmm0, xmm0, dword ptr [rip + int_240688]
	vdivss xmm1, xmm1, dword ptr [rip + int_240a00]
	mov eax, dword ptr [rip + radio_int_3024e8]
	test eax, eax
	cmovne edi, eax
	xor eax, eax
	vminss xmm0, xmm3, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x15,0x52,0xa2,0x07,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x15,0x7d,0xa2,0x07,0x00
.endif
	vmovss dword ptr [rbp - 256], xmm1
	vmovss dword ptr [rbp - 64], xmm2
.L1c645b:
	cmp rax, 256
	je .L1c66cb
	vxorps xmm0, xmm0, xmm0
	xor r14d, r14d
	mov qword ptr [rbp - 96], rax
	mov dword ptr [rbp - 160], edi
	mov qword ptr [rbp - 240], rsi
.L1c647f:
	cmp r14, 4
	je .L1c65d8
	vmovaps xmmword ptr [rbp - 192], xmm0
	vmovss xmm0, dword ptr [rbp + 4*r14 - 272]
	vmovss xmm1, dword ptr [r13 + 4*r14 + 16]
	vmovss xmm4, dword ptr [rip + int_2409c4]
	vmovss xmm3, dword ptr [rip + int_2407dc]
	vmovss xmm2, dword ptr [r13 + 4*r14 + 32]
	xor r15d, r15d
	vsubss xmm0, xmm0, xmm1
	vmulss xmm0, xmm0, xmm4
	vfmadd213ss xmm0, xmm3, xmm1
	vmovss xmm1, dword ptr [rbp + 4*r14 - 368]
	vmovss dword ptr [r13 + 4*r14 + 16], xmm0
	vdivss xmm0, xmm0, dword ptr [rip + int_240758]
	vsubss xmm1, xmm1, xmm2
	vmulss xmm1, xmm1, xmm4
	vfmadd213ss xmm1, xmm3, xmm2
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmovss dword ptr [r13 + 4*r14 + 32], xmm1
	vmovss dword ptr [rbp - 68], xmm1
	vaddss xmm0, xmm0, dword ptr [r13 + 4*r14]
	vcmpless xmm1, xmm2, xmm0
	vandps xmm1, xmm1, xmm2
	vsubss xmm0, xmm0, xmm1
	vxorps xmm1, xmm1, xmm1
	vmovss dword ptr [rbp - 128], xmm0
	vmovss dword ptr [r13 + 4*r14], xmm0
.L1c6527:
	cmp r15, 5
	je .L1c6582
	vmovss xmm0, dword ptr [rbp - 128]
	vmovss dword ptr [rbp - 112], xmm1
	vmovss xmm2, dword ptr [rip + int_240138]
	vmulss xmm0, xmm0, dword ptr [r12 + 8*r15]
	vcvttps2dq xmm1, xmm0
	vcvtdq2ps xmm1, xmm1
	vsubss xmm0, xmm0, xmm1
	vaddss xmm1, xmm0, dword ptr [rip + int_23ffc8]
	vcmpltss xmm2, xmm2, xmm0
	vblendvps xmm0, xmm0, xmm1, xmm2
	vmulss xmm0, xmm0, dword ptr [rip + int_23fc04]
	call sine_approximation
	vmovss xmm1, dword ptr [rbp - 112]
	vfmadd231ss xmm1, xmm0, dword ptr [r12 + 8*r15 + 4]
	inc r15
	jmp .L1c6527
.L1c6582:
	vmovss xmm0, dword ptr [rbp - 68]
	cmp r14, 2
	vmovsd xmm2, qword ptr [rip + radio_long_241840]
	vmovaps xmm3, xmmword ptr [rbp - 192]
	vmulss xmm0, xmm0, dword ptr [rip + int_2400e0]
	setb al
	inc r14
	vmulss xmm0, xmm0, xmm1
	vmovd xmm1, eax
	vpbroadcastb xmm1, xmm1
	vbroadcastss xmm0, xmm0
	vpslld xmm1, xmm1, 31
	vblendvps xmm1, xmm2, xmmword ptr [rip + radio_block_241100], xmm1
	vfmadd231ps xmm3, xmm1, xmm0
	vmovaps xmm0, xmm3
	jmp .L1c647f
.L1c65d8:
	vmovlps qword ptr [rbp - 280], xmm0
	vmovss xmm1, dword ptr [rip + audio_output_filter_level]
	vmovss xmm0, dword ptr [rbp - 64]
	mov ecx, dword ptr [rbp - 160]
	mov rsi, qword ptr [rbp - 240]
	mov eax, ecx
	shl eax, 13
	xor eax, ecx
	mov ecx, eax
	vsubss xmm0, xmm0, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xb4,0xa3,0x07,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xdf,0xa3,0x07,0x00
.endif
	shr ecx, 17
	xor ecx, eax
	xor eax, eax
	mov edi, ecx
	shl edi, 5
	xor edi, ecx
	xor ecx, ecx
	vmovss dword ptr [rip + audio_output_filter_level], xmm0
.L1c6628:
	cmp rax, 2
	je .L1c66bb
	shrx edx, edi, ecx
	vmovss xmm2, dword ptr [r13 + 4*rax + 52]
	vbroadcastss xmm3, dword ptr [rip + radio_int_240224]
	add ecx, 16
	movsx edx, dx
	vcvtsi2ss xmm1, xmm15, edx
	vmulss xmm1, xmm1, dword ptr [rip + int_240014]
	vsubss xmm1, xmm1, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0x99,0x0d,0x02,0x9f,0x07,0x00
.else
	.byte 0xc4,0xe2,0x69,0x99,0x0d,0x31,0x9f,0x07,0x00
.endif
	vmovss xmm2, dword ptr [rip + int_2400c0]
	vmovss dword ptr [r13 + 4*rax + 52], xmm1
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rax - 280]
	vmulss xmm1, xmm1, dword ptr [rbp - 256]
	vminss xmm2, xmm2, xmm1
	vmulss xmm2, xmm2, dword ptr [rip + int_23ff0c]
	vmovss dword ptr [rbp + 4*rax - 280], xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + radio_int_240018]
	vblendvps xmm1, xmm2, xmm3, xmm1
	vcvttss2si edx, xmm1
	mov word ptr [rsi + 2*rax], dx
	inc rax
	jmp .L1c6628
.L1c66bb:
	mov rax, qword ptr [rbp - 96]
	add rsi, 4
	inc rax
	jmp .L1c645b
.L1c66cb:
	mov dword ptr [rip + radio_int_3024e8], edi
	jmp .L1c71f7
.L1c66d6:
	and dword ptr [rip + radio_int_3022f4], 0
	jmp .L1c720b
.L1c66e2:
	mov r9, qword ptr [rip + emote_table]
	test r9, r9
	je .L1c720b
	mov rdx, rcx
	movzx ecx, dh
	cmp ecx, dword ptr [r9 + 12]
	jae .L1c720b
	mov dword ptr [rbp - 68], eax
	mov eax, edx
	shl ecx, 7
	shr rdx, 32
	lea r10, [r9 + rcx + 16]
	imul rcx, rdx, 24
	and eax, 16777215
	cmp dword ptr [rip + radio_int_3022f4], eax
	jne .L1c674c
	mov rsi, qword ptr [rip + audio_stream_position]
	mov edx, 2400
	lea rdi, [rsi + rdx]
	cmp rcx, rdi
	seta dil
	add rdx, rcx
	cmp rsi, rdx
	seta dl
	or dl, dil
	cmp dl, 1
	jne .L1c6764
.L1c674c:
	and qword ptr [rip + radio_long_3020e8], 0
	mov rsi, rcx
	mov qword ptr [rip + audio_stream_position], rcx
	mov dword ptr [rip + radio_int_3022f4], eax
.L1c6764:
	mov edi, dword ptr [r10 + 116]
	test byte ptr [r10 + 72], 1
	mov eax, edi
	je .L1c6775
	mov eax, dword ptr [r10 + 120]
.L1c6775:
	mov r11d, eax
	cmp rsi, rdi
	jae .L1c7363
	mov rcx, rsi
	jmp .L1c737e
.L1c6789:
	lock
	inc dword ptr [rip + int_3020d8]
	jmp .L1c720b
.L1c6795:
	lock
	or dword ptr [rsp - 64], 0
	mov eax, dword ptr [rip + int_3020d0]
	mov r12, qword ptr [rbp - 144]
	xor eax, eax
.L1c67aa:
	lock
	inc dword ptr [rip + int_3020d4]
	mov r14d, eax
	jmp .L1c720b
.L1c67b9:
	mov ecx, dword ptr [rip + radio_int_30258c]
.L1c67bf:
	test ecx, ecx
	je .L1c67d6
	mov edx, dword ptr [rip + menu_frame_counter]
	sub edx, eax
	cmp edx, 91
	jb .L1c67d6
	mov dword ptr [rip + radio_int_30256c], ecx
.L1c67d6:
	vmovss xmm2, dword ptr [rip + portal_hum_volume]
	vmovss xmm0, dword ptr [rip + int_2d8ecc]
	vmovss xmm1, dword ptr [rip + int_240a60]
	mov r12d, 2654435769
	vmovaps xmmword ptr [rbp - 240], xmm0
	vcmpltss xmm1, xmm1, xmm2
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + int_2ca11c]
	vmovss xmm3, dword ptr [rip + radio_int_302578]
	vmovss dword ptr [rbp - 220], xmm2
	vmovss xmm2, dword ptr [rip + int_2400fc]
	mov edx, dword ptr [rip + radio_int_302570]
	test edx, edx
	cmovne r12d, edx
	mov dword ptr [rip + radio_int_302570], r12d
	vcmpltss xmm2, xmm2, xmm3
	vmovss dword ptr [rbp - 172], xmm3
	vorps xmm1, xmm1, xmm2
	vmovd eax, xmm1
	cmp ecx, dword ptr [rip + radio_int_30256c]
	je .L1c68b4
	mov dword ptr [rip + radio_int_30256c], ecx
	and ecx, 15
	lea edx, [rcx - 5]
	cmp edx, -4
	jb .L1c68b4
	mov esi, dword ptr [rip + radio_int_302574]
	lea r8, [rip + radio_data_2c1390]
	lea rdx, [rip + audio_voice_timers]
	lea edi, [rsi + 1]
	and esi, 3
	mov dword ptr [rip + radio_int_302574], edi
	mov edi, ecx
	shl esi, 5
	vmovss xmm1, dword ptr [r8 + 4*rdi]
	and dword ptr [rsi + rdx], 0
	vmulss xmm1, xmm1, dword ptr [rip + int_240758]
	vcvttss2si edi, xmm1
	vxorps xmm1, xmm1, xmm1
	mov dword ptr [rsi + rdx + 4], edi
	mov dword ptr [rsi + rdx + 8], ecx
	and dword ptr [rsi + rdx + 28], 0
	vmovups xmmword ptr [rsi + rdx + 12], xmm1
.L1c68b4:
	vmulss xmm0, xmm0, dword ptr [rip + int_2403c8]
	and eax, 1
	xor ecx, ecx
	lea r13, [rip + audio_voice_timers]
	vmovss dword ptr [rbp - 68], xmm0
.L1c68cd:
	cmp rcx, 128
	je .L1c68ed
	mov edx, dword ptr [rcx + r13]
	xor esi, esi
	cmp edx, dword ptr [rcx + r13 + 4]
	setl sil
	add rcx, 32
	or eax, esi
	jmp .L1c68cd
.L1c68ed:
	test eax, eax
	je .L1c735b
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vmovsd xmm2, qword ptr [rip + radio_long_30257c]
	vmovss xmm1, dword ptr [rip + radio_int_302584]
	vmovss xmm3, dword ptr [rip + int_2402c0]
	lea rdx, [rbp - 1392]
	xor esi, esi
	vxorps xmm0, xmm0, xmmword ptr [rbp - 240]
	vmovaps xmmword ptr [rbp - 304], xmm2
	vmovss dword ptr [rbp - 132], xmm1
	vmovaps xmmword ptr [rbp - 256], xmm0
.L1c693f:
	cmp rsi, 256
	je .L1c71c7
	vxorps xmm5, xmm5, xmm5
	xor r14d, r14d
	mov qword ptr [rbp - 328], rsi
	mov qword ptr [rbp - 336], rdx
.L1c6961:
	cmp r14, 128
	je .L1c701f
	mov eax, dword ptr [r14 + r13]
	mov ecx, dword ptr [r14 + r13 + 4]
	cmp eax, ecx
	jge .L1c7016
	vmovss xmm1, dword ptr [rip + int_240758]
	vcvtsi2ss xmm0, xmm15, eax
	inc eax
	vmovss dword ptr [rbp - 192], xmm5
	vdivss xmm6, xmm0, xmm1
	vcvtsi2ss xmm0, xmm15, ecx
	mov ecx, r12d
	shl ecx, 13
	xor ecx, r12d
	mov edx, ecx
	shr edx, 17
	xor edx, ecx
	vdivss xmm7, xmm0, xmm1
	mov r12d, edx
	shl r12d, 5
	xor r12d, edx
	movsx ecx, r12w
	mov dword ptr [rip + radio_int_302570], r12d
	mov dword ptr [r14 + r13], eax
	vcvtsi2ss xmm0, xmm15, ecx
	vmulss xmm2, xmm0, dword ptr [rip + int_240014]
	mov eax, dword ptr [r14 + r13 + 8]
	vmovaps xmmword ptr [rbp - 112], xmm6
	vmovss dword ptr [rbp - 128], xmm7
	cmp eax, 2
	jg .L1c6c9b
	vmovss xmm4, dword ptr [rip + int_2406a0]
	vbroadcastss xmm0, xmm6
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x79,0x0c,0x0d,0x4b,0xb4,0x07,0x00,0x0e
.else
	.byte 0xc4,0xe3,0x79,0x0c,0x0d,0x5e,0xb4,0x07,0x00,0x0e
.endif
	vmovss dword ptr [rbp - 64], xmm2
	xor r15d, r15d
	cmp eax, 1
	sete r15b
	vblendps xmm2, xmm4, xmm0, 2
	vaddps xmm0, xmm0, xmmword ptr [rip + radio_block_2412d0]
	vcmpltps xmm1, xmm1, xmm2
	vaddss xmm2, xmm7, dword ptr [rip + int_240398]
	vinsertps xmm2, xmm4, xmm2, 16
	vdivps xmm0, xmm0, xmm2
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vblendvps xmm1, xmm2, xmm0, xmm1
	vmovss xmm0, dword ptr [rip + int_2401d4]
	vmovaps xmmword ptr [rbp - 160], xmm1
	vsubss xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmulps xmm0, xmm1, xmmword ptr [rip + radio_block_240bf0]
	vmovaps xmm1, xmm3
	vmovaps xmmword ptr [rbp - 208], xmm0
	vmovaps xmm0, xmm6
	call get_decay_envelope
	vmovss xmm1, dword ptr [rip + int_240764]
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vmovss xmm3, dword ptr [rbp - 64]
	vmovaps xmm4, xmmword ptr [rbp - 96]
	lea rax, [rip + radio_data_244040]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xc0,0x9a,0x07,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xef,0x9a,0x07,0x00
.endif
	vmovsd xmm1, qword ptr [r14 + r13 + 20]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x59,0x21,0x25,0x17,0x9d,0x07,0x00,0x10
.else
	.byte 0xc4,0xe3,0x59,0x21,0x25,0x42,0x9d,0x07,0x00,0x10
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x59,0x21,0x25,0xf5,0x9a,0x07,0x00,0x20
.else
	.byte 0xc4,0xe3,0x59,0x21,0x25,0x24,0x9b,0x07,0x00,0x20
.endif
	vinsertps xmm1, xmm2, xmm1, 35
	vmovss xmm2, dword ptr [r14 + r13 + 24]
	vmovlps xmm1, xmm1, qword ptr [r14 + r13 + 12]
	vinsertps xmm4, xmm4, xmm0, 48
	vsubss xmm3, xmm3, xmm2
	vfmadd213ss xmm0, xmm3, xmm2
	vmovaps xmm5, xmm0
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 208]
	vinsertps xmm0, xmm0, xmm3, 48
	vmovaps xmm3, xmmword ptr [rip + radio_block_240c00]
	vshufps xmm0, xmm0, xmm0, 212
	vinsertps xmm2, xmm3, xmm2, 48
	vbroadcastss xmm3, dword ptr [rip + int_23fd10]
	vfmadd231ps xmm2, xmm0, xmm4
	vmovss xmm0, dword ptr [rax + 4*r15]
	vinsertps xmm3, xmm3, xmm0, 32
.if GAME_VERSION == 1002
	.byte 0xc5,0xf8,0xc6,0x05,0xed,0xb6,0x07,0x00,0xe0
.else
	.byte 0xc5,0xf8,0xc6,0x05,0x00,0xb7,0x07,0x00,0xe0
.endif
	vmulps xmm2, xmm2, xmm3
	vmulps xmm0, xmm2, xmm0
	vdivps xmm0, xmm0, xmmword ptr [rip + radio_block_2410f0]
	vaddps xmm0, xmm0, xmm1
	vmovups xmmword ptr [r14 + r13 + 12], xmm0
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovss xmm2, dword ptr [r14 + r13 + 28]
	vsubss xmm1, xmm5, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0x99,0x0d,0x89,0x9f,0x07,0x00
.else
	.byte 0xc4,0xe2,0x69,0x99,0x0d,0xb4,0x9f,0x07,0x00
.endif
	vmovss dword ptr [rbp - 208], xmm1
	vmovss dword ptr [r14 + r13 + 28], xmm1
	call fast_sine_wave
	vmovss dword ptr [rbp - 44], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmulss xmm0, xmm0, dword ptr [rip + radio_int_24053c]
	call fast_sine_wave
	vmulss xmm0, xmm0, dword ptr [rip + int_2402c0]
	vmovss xmm1, dword ptr [rbp - 44]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x18,0x9d,0x07,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x43,0x9d,0x07,0x00
.endif
	vmovss xmm1, dword ptr [rip + int_23fea0]
	vmovss dword ptr [rbp - 44], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 112]
	call get_decay_envelope
	vmovss dword ptr [rbp - 320], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vmovss xmm1, dword ptr [rip + int_240810]
	vsubss xmm0, xmm0, dword ptr [rbp - 208]
	vmovss dword ptr [rbp - 208], xmm0
	vmulss xmm0, xmm0, dword ptr [rip + int_23fd1c]
	vmovss dword ptr [rbp - 96], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 112]
	call get_decay_envelope
	vmulss xmm7, xmm0, dword ptr [rbp - 96]
	vmovss xmm0, dword ptr [rbp - 320]
	vmovshdup xmm1, xmmword ptr [rbp - 160]
	vfmadd231ss xmm7, xmm0, dword ptr [rbp - 44]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .L1c6dda
	vmovshdup xmm0, xmmword ptr [rbp - 64]
	vmovss dword ptr [rbp - 160], xmm7
	vmovaps xmmword ptr [rbp - 96], xmm1
	call fast_sine_wave
	vmovss dword ptr [rbp - 44], xmm0
	vpermilpd xmm0, xmmword ptr [rbp - 64], 1
	call fast_sine_wave
	vmovss xmm3, dword ptr [rip + int_2402c0]
	vmovaps xmm1, xmmword ptr [rbp - 96]
	vmulss xmm2, xmm0, xmm3
	vmovss xmm0, dword ptr [rbp - 44]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x15,0x1d,0x93,0x07,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x15,0x4c,0x93,0x07,0x00
.endif
	vmovss xmm0, dword ptr [rbp - 208]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x15,0xbc,0x94,0x07,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x15,0xeb,0x94,0x07,0x00
.endif
	vmovss xmm0, dword ptr [rip + int_240038]
	vucomiss xmm0, xmm1
	jbe .L1c6e11
	vmulss xmm0, xmm1, dword ptr [rip + int_24033c]
	jmp .L1c6e38
.L1c6c9b:
	cmp eax, 3
	jne .L1c6df9
	vmovss xmm0, dword ptr [rip + radio_int_2405b4]
	vmovsd xmm1, qword ptr [r14 + r13 + 12]
	vmovss dword ptr [rbp - 64], xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x49,0xa9,0x05,0x0f,0x9b,0x07,0x00
.else
	.byte 0xc4,0xe2,0x49,0xa9,0x05,0x3a,0x9b,0x07,0x00
.endif
	vdivss xmm0, xmm0, dword ptr [rip + int_240758]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x79,0x0c,0x05,0xbd,0xb7,0x07,0x00,0x0e
.else
	.byte 0xc4,0xe3,0x79,0x0c,0x05,0xd0,0xb7,0x07,0x00,0x0e
.endif
	vaddps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 160], xmm0
	vmovlps qword ptr [r14 + r13 + 12], xmm0
	call fast_sine_wave
	vmovss dword ptr [rbp - 96], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vmulss xmm0, xmm0, dword ptr [rip + int_2407dc]
	call fast_sine_wave
	vmovss xmm1, dword ptr [rbp - 96]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x25,0x94,0x07,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x54,0x94,0x07,0x00
.endif
	vmovss dword ptr [rbp - 96], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vmulss xmm0, xmm0, dword ptr [rip + int_2405d4]
	call fast_sine_wave
	vmovss xmm1, dword ptr [rbp - 96]
	vmovss xmm2, dword ptr [rbp - 64]
	vmovss xmm4, dword ptr [rip + int_240038]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x98,0x9a,0x07,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xc3,0x9a,0x07,0x00
.endif
	vmovss xmm1, dword ptr [r14 + r13 + 24]
	vmulss xmm0, xmm0, dword ptr [rip + int_23ff88]
	vsubss xmm3, xmm2, xmm1
	vfmadd213ss xmm3, xmm4, xmm1
	vmovss dword ptr [rbp - 64], xmm0
	vmovshdup xmm0, xmmword ptr [rbp - 160]
	vmovss dword ptr [rbp - 96], xmm3
	vmovss dword ptr [r14 + r13 + 24], xmm3
	call fast_sine_wave
	vmovss xmm1, dword ptr [rip + int_23ff64]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xf1,0x9b,0x07,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x1c,0x9c,0x07,0x00
.endif
	vmovss xmm1, dword ptr [rbp - 96]
	vmulss xmm1, xmm1, dword ptr [rip + int_240038]
	vfmadd231ss xmm1, xmm0, dword ptr [rbp - 64]
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovss dword ptr [rbp - 64], xmm1
	vmovss xmm1, dword ptr [rbp - 128]
	call get_decay_envelope
	vmulss xmm7, xmm0, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 128]
	vmovaps xmm6, xmmword ptr [rbp - 112]
	vmovss xmm5, dword ptr [rbp - 192]
	vmovss xmm3, dword ptr [rip + int_2402c0]
	jmp .L1c6fc8
.L1c6dda:
	vmovss xmm3, dword ptr [rip + int_2402c0]
	vmovss xmm5, dword ptr [rbp - 192]
	vmovaps xmm6, xmmword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rbp - 128]
	jmp .L1c6fc8
.L1c6df9:
	vdivss xmm4, xmm6, xmm7
	vmovss xmm0, dword ptr [rip + int_240568]
	vucomiss xmm0, xmm4
	jbe .L1c6e5c
	vdivss xmm3, xmm4, xmm0
	jmp .L1c6e8f
.L1c6e11:
	vaddss xmm0, xmm1, dword ptr [rip + int_2407e8]
	vmovss xmm1, dword ptr [rip + int_240778]
	vmovss dword ptr [rbp - 64], xmm2
	call get_decay_envelope
	vmovss xmm2, dword ptr [rbp - 64]
	vmovss xmm3, dword ptr [rip + int_2402c0]
.L1c6e38:
	vmovss xmm7, dword ptr [rbp - 160]
	vmovss xmm5, dword ptr [rbp - 192]
	vmovaps xmm6, xmmword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rbp - 128]
	vfmadd231ss xmm7, xmm2, xmm0
	jmp .L1c6fc8
.L1c6e5c:
	vaddss xmm0, xmm4, dword ptr [rip + int_23fc9c]
	vmovss xmm1, dword ptr [rip + int_2403d4]
	vmovss dword ptr [rbp - 64], xmm2
	vmovaps xmmword ptr [rbp - 160], xmm4
	call get_decay_envelope
	vmovaps xmm4, xmmword ptr [rbp - 160]
	vmovss xmm2, dword ptr [rbp - 64]
	vmovaps xmm3, xmm0
.L1c6e8f:
	vmovss xmm0, dword ptr [rip + int_23ffdc]
	vcmpltss xmm1, xmm4, dword ptr [rip + int_240980]
	vmovss xmm5, dword ptr [rip + int_240afc]
	vmovss dword ptr [rbp - 64], xmm3
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x2d,0xae,0x99,0x07,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x2d,0xd9,0x99,0x07,0x00
.endif
	vsubss xmm0, xmm0, xmm4
	vblendvps xmm0, xmm0, xmm4, xmm1
	vmovsd xmm1, qword ptr [rip + radio_long_241560]
	vinsertps xmm0, xmm4, xmm0, 16
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x98,0x05,0x09,0xb4,0x07,0x00
.else
	.byte 0xc4,0xe2,0x71,0x98,0x05,0x1c,0xb4,0x07,0x00
.endif
	vbroadcastss xmm1, dword ptr [rip + int_240758]
	vdivps xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [r14 + r13 + 12]
	vaddps xmm0, xmm0, xmm1
	vmovlps qword ptr [r14 + r13 + 12], xmm0
	vmovaps xmmword ptr [rbp - 320], xmm0
	vmovss xmm4, dword ptr [r14 + r13 + 24]
	vsubss xmm1, xmm2, xmm4
	vfmadd213ss xmm5, xmm1, xmm4
	vmovss dword ptr [r14 + r13 + 24], xmm5
	vmovss dword ptr [rbp - 96], xmm5
	vmovss xmm1, dword ptr [r14 + r13 + 28]
	vsubss xmm3, xmm5, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x1d,0xb2,0x94,0x07,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x1d,0xe1,0x94,0x07,0x00
.endif
	vmovss dword ptr [rbp - 44], xmm3
	vmovss dword ptr [r14 + r13 + 28], xmm3
	call fast_sine_wave
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	vmovss xmm1, dword ptr [rbp - 128]
	vmovss dword ptr [rbp - 160], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 112]
	call get_decay_envelope
	vmovss dword ptr [rbp - 208], xmm0
	vmovss xmm0, dword ptr [rbp - 96]
	vsubss xmm0, xmm0, dword ptr [rbp - 44]
	vmovss dword ptr [rbp - 96], xmm0
	vmovshdup xmm0, xmmword ptr [rbp - 320]
	call fast_sine_wave
	vmulss xmm0, xmm0, dword ptr [rip + int_240764]
	vmovss xmm2, dword ptr [rbp - 96]
	vmovss xmm1, dword ptr [rbp - 128]
	vmovaps xmm6, xmmword ptr [rbp - 112]
	vmovss xmm3, dword ptr [rip + int_2402c0]
	vmovss xmm5, dword ptr [rbp - 192]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0xb6,0x8f,0x07,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0xe5,0x8f,0x07,0x00
.endif
	vmulss xmm7, xmm0, dword ptr [rbp - 64]
	vmovss xmm0, dword ptr [rbp - 208]
	vfmadd231ss xmm7, xmm0, dword ptr [rbp - 160]
.L1c6fc8:
	vmovss xmm2, dword ptr [rip + int_240858]
	vsubss xmm0, xmm1, xmm6
	vmovss xmm4, dword ptr [rip + int_23fd10]
	vdivss xmm1, xmm0, xmm2
	vcmpltss xmm0, xmm0, xmm2
	vmovss xmm2, dword ptr [rip + int_2407f0]
	vblendvps xmm0, xmm4, xmm1, xmm0
	vdivss xmm1, xmm6, xmm2
	vcmpltss xmm2, xmm6, xmm2
	vblendvps xmm1, xmm4, xmm1, xmm2
	vxorps xmm2, xmm2, xmm2
	vmulss xmm1, xmm1, xmm7
	vmaxss xmm0, xmm2, xmm0
	vmulss xmm0, xmm0, xmm1
	vaddss xmm5, xmm5, xmm0
.L1c7016:
	add r14, 32
	jmp .L1c6961
.L1c701f:
	vmovss xmm0, dword ptr [rbp - 220]
	vmovss xmm1, dword ptr [rbp - 172]
	vmovss dword ptr [rbp - 192], xmm5
	vsubss xmm0, xmm0, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x34,0x8c,0x07,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x67,0x8c,0x07,0x00
.endif
	vmovss xmm1, dword ptr [rbp - 132]
	vaddss xmm1, xmm1, dword ptr [rip + radio_int_2409dc]
	vmovss dword ptr [rbp - 112], xmm0
	vmovsd xmm0, qword ptr [rip + radio_long_2412e0]
	vaddps xmm0, xmm0, xmmword ptr [rbp - 304]
	vcvttps2dq xmm2, xmm0
	vcvtdq2ps xmm2, xmm2
	vsubps xmm2, xmm0, xmm2
	vmovshdup xmm0, xmm2
	vmovaps xmmword ptr [rbp - 304], xmm2
	vmovaps xmmword ptr [rbp - 128], xmm0
	vcvttps2dq xmm0, xmm1
	vcvtdq2ps xmm0, xmm0
	vsubss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 132], xmm0
	vmovaps xmm0, xmm2
	call fast_sine_wave
	vmovss dword ptr [rbp - 64], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 128]
	call fast_sine_wave
	vmulss xmm0, xmm0, dword ptr [rip + int_2407e0]
	vmovss xmm1, dword ptr [rbp - 64]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x70,0x90,0x07,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x9f,0x90,0x07,0x00
.endif
	vmovss dword ptr [rbp - 128], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 304]
	vmulss xmm0, xmm0, dword ptr [rip + int_2407dc]
	call fast_sine_wave
	vmovss xmm1, dword ptr [rbp - 128]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xdc,0x8f,0x07,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x0b,0x90,0x07,0x00
.endif
	vmulss xmm0, xmm0, dword ptr [rbp - 112]
	vmovss dword ptr [rbp - 128], xmm0
	vmovss xmm0, dword ptr [rbp - 132]
	call fast_sine_wave
	vmovss xmm3, dword ptr [rip + int_2402c0]
	vmovss xmm4, dword ptr [rbp - 192]
	mov rdx, qword ptr [rbp - 336]
	mov rsi, qword ptr [rbp - 328]
	xor eax, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x05,0xac,0x8e,0x07,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x05,0xdb,0x8e,0x07,0x00
.endif
	vmulss xmm0, xmm0, dword ptr [rbp - 128]
	vmulss xmm0, xmm0, dword ptr [rip + int_2406a0]
.L1c713d:
	cmp rax, 2
	je .L1c71ae
	vmovaps xmm1, xmmword ptr [rbp - 256]
	test rax, rax
	je .L1c7158
	vmovaps xmm1, xmmword ptr [rbp - 240]
.L1c7158:
	vmovss xmm2, dword ptr [rip + int_23fd10]
	mov cx, 33425
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0x99,0x0d,0xcb,0x8f,0x07,0x00
.else
	.byte 0xc4,0xe2,0x69,0x99,0x0d,0xfa,0x8f,0x07,0x00
.endif
	vmovss xmm2, dword ptr [rip + radio_int_240018]
	vmulss xmm1, xmm0, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0xb9,0x0d,0x7a,0x94,0x07,0x00
.else
	.byte 0xc4,0xe2,0x59,0xb9,0x0d,0xa9,0x94,0x07,0x00
.endif
	vmulss xmm1, xmm1, dword ptr [rbp - 68]
	vucomiss xmm2, xmm1
	ja .L1c71a5
	vmovss xmm2, dword ptr [rip + int_2400c0]
	vminss xmm1, xmm2, xmm1
	vmulss xmm1, xmm1, dword ptr [rip + int_23ff0c]
	vcvttss2si ecx, xmm1
.L1c71a5:
	mov word ptr [rdx + 2*rax], cx
	inc rax
	jmp .L1c713d
.L1c71ae:
	vmovss xmm0, dword ptr [rbp - 112]
	inc rsi
	add rdx, 4
	vmovss dword ptr [rbp - 172], xmm0
	jmp .L1c693f
.L1c71c7:
	vmovss xmm0, dword ptr [rbp - 172]
	vmovaps xmm2, xmmword ptr [rbp - 304]
	vmovss xmm1, dword ptr [rbp - 132]
	vmovss dword ptr [rip + radio_int_302578], xmm0
	vmovlps qword ptr [rip + radio_long_30257c], xmm2
	vmovss dword ptr [rip + radio_int_302584], xmm1
.L1c71f7:
	mov r14d, 256
.L1c71fd:
	mov r12, qword ptr [rbp - 144]
.L1c7204:
	mov r13, qword ptr [rbp - 168]
.L1c720b:
	lea eax, [r14 + r14]
.L1c720f:
	cmp rax, 512
	je .L1c7225
	and word ptr [rbp + 2*rax - 1392], 0
	inc rax
	jmp .L1c720f
.L1c7225:
	vmovss xmm2, dword ptr [rip + int_240138]
	vmovss xmm3, dword ptr [rip + int_240014]
	mov edx, dword ptr [rbp - 176]
	vxorps xmm0, xmm0, xmm0
	xor eax, eax
	vxorps xmm1, xmm1, xmm1
.L1c7245:
	cmp rax, rbx
	je .L1c72d6
	movzx ecx, word ptr [r13 + 2*rax + 8]
	cmp rcx, 65535
	je .L1c72ce
	shl ecx, 10
	add rcx, qword ptr [rbp - 216]
	mov edx, eax
	xor esi, esi
	and edx, 1
	lea rdx, [rbp + 2*rdx - 1392]
.L1c7276:
	cmp rsi, 256
	je .L1c72c8
	cmp ebx, 1
	jne .L1c72a3
	movsx edi, word ptr [rbp + 4*rsi - 1392]
	movsx r8d, word ptr [rbp + 4*rsi - 1390]
	add r8d, edi
	vcvtsi2ss xmm4, xmm15, r8d
	vmulss xmm4, xmm4, xmm2
	jmp .L1c72ab
.L1c72a3:
	movsx edi, word ptr [rdx + 4*rsi]
	vcvtsi2ss xmm4, xmm15, edi
.L1c72ab:
	vmovss xmm5, dword ptr [rcx + 4*rsi]
	vmulss xmm4, xmm4, xmm3
	vmovss dword ptr [rcx + 4*rsi], xmm4
	vfmadd231ss xmm0, xmm4, xmm4
	inc rsi
	vfmadd231ss xmm1, xmm5, xmm5
	jmp .L1c7276
.L1c72c8:
	mov edx, dword ptr [rbp - 176]
.L1c72ce:
	inc rax
	jmp .L1c7245
.L1c72d6:
	test r14d, r14d
	sete al
	or dl, byte ptr [rbp - 45]
	or dl, al
	test dl, 1
	jne .L1c7323
	vmovss xmm3, dword ptr [rip + int_2404f4]
	shl ebx, 8
	movzx eax, bx
	vcvtsi2ss xmm2, xmm15, eax
	vdivss xmm2, xmm3, xmm2
	vmulss xmm1, xmm2, xmm1
	vmulss xmm0, xmm2, xmm0
	vcvttss2si rax, xmm1
	lock
	add dword ptr [rip + int_3020dc], eax
	vcvttss2si rax, xmm0
	lock
	add dword ptr [rip + int_3020e0], eax
	lock
	inc dword ptr [rip + int_3020e4]
.L1c7323:
	mov rax, r12
	add rsp, 1352
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1c7338:
	push 4
	pop rax
	lea rcx, [rip + tone_voice_slots]
.L1c7342:
	cmp rax, 420
	je .L1c60d2
	mov edx, dword ptr [rax + rcx]
	mov dword ptr [rax + rcx - 4], edx
	add rax, 104
	jmp .L1c7342
.L1c735b:
	xor r14d, r14d
	jmp .L1c71fd
.L1c7363:
	mov ecx, edi
	sub ecx, eax
	jbe .L1c720b
	mov rax, rsi
	xor edx, edx
	sub rax, r11
	div rcx
	mov rcx, rdx
	add rcx, r11
.L1c737e:
	sub rsi, -128
	lea r14, [rbp - 1392]
	mov r8d, 32767
	mov qword ptr [rip + audio_stream_position], rsi
	xor esi, esi
	inc dword ptr [rip + radio_int_3024a8]
	mov qword ptr [rbp - 128], r14
	mov qword ptr [rbp - 64], r9
	mov qword ptr [rbp - 240], r10
	mov qword ptr [rbp - 160], rdi
	mov qword ptr [rbp - 96], r11
	mov eax, dword ptr [r10 + 116]
	mov rdx, qword ptr [rip + radio_long_3020e8]
	mov dword ptr [rbp - 192], eax
	mov qword ptr [rbp - 256], rdx
.L1c73d0:
	cmp esi, 129
	je .L1c7865
	mov dword ptr [rbp - 112], esi
	xor esi, esi
	cmp dword ptr [rbp - 192], ecx
	jbe .L1c7572
	mov eax, dword ptr [r10 + 112]
	add rax, r9
	test byte ptr [r10 + 72], 32
	jne .L1c7403
	mov rdx, rcx
	jmp .L1c7568
.L1c7403:
	mov edx, ecx
	shr edx, 8
	imul edx, edx, 132
	add rax, rdx
	cmp qword ptr [rbp - 256], rax
	je .L1c755e
	movzx esi, byte ptr [rax + 1]
	movzx edx, byte ptr [rax]
	shl esi, 8
	movsx r10d, si
	or r10d, edx
	movzx edx, byte ptr [rax + 2]
	cmp dl, 88
	push 88
	pop rsi
	cmovae edx, esi
	xor r11d, r11d
	mov word ptr [rip + radio_short_3020f0], r10w
	movzx esi, dl
	xor edx, edx
.L1c744c:
	cmp r11, 255
	je .L1c753a
	mov edi, r11d
	mov r9d, esi
	lea r14, [rip + radio_text_2c13b0]
	mov r15d, edx
	shr edi
	movsx r9d, word ptr [r14 + 2*r9]
	mov r14, r13
	and r15d, 4
	movzx r12d, byte ptr [rax + rdi + 4]
	mov edi, edx
	and dil, 4
	mov r13d, r9d
	sar r13d, 3
	bt r12d, r15d
	shrx edi, r12d, edi
	mov r12d, r9d
	sbb r15d, r15d
	sar r12d, 2
	and r12d, r15d
	mov r15d, edi
	shl r15d, 29
	add r12d, r13d
	mov r13d, edi
	sar r15d, 31
	shl r13d, 30
	and r15d, r9d
	sar r13d, 31
	sar r9d
	and r9d, r13d
	mov r13, r14
	add r9d, r12d
	add r15d, r9d
	mov r9d, 4294934528
	mov r12d, r15d
	neg r12d
	test dil, 8
	cmove r12d, r15d
	add r12d, r10d
	cmp r12d, 4294934529
	cmovl r12d, r9d
	lea r9, [rip + radio_data_2430c8]
	cmp r12d, r8d
	cmovge r12d, r8d
	and edi, 7
	movsx edi, byte ptr [rdi + r9]
	add edi, esi
	mov esi, edi
	sar esi, 31
	andn esi, esi, edi
	cmp esi, 88
	push 88
	pop rdi
	lea r9, [rip + radio_long_3020e8]
	mov r10d, r12d
	cmovge esi, edi
	add edx, 4
	mov word ptr [r9 + 2*r11 + 10], r12w
	mov r12, qword ptr [rbp - 144]
	inc r11
	jmp .L1c744c
.L1c753a:
	mov r9, qword ptr [rbp - 64]
	mov r10, qword ptr [rbp - 240]
	mov rdi, qword ptr [rbp - 160]
	mov r11, qword ptr [rbp - 96]
	mov qword ptr [rip + radio_long_3020e8], rax
	mov qword ptr [rbp - 256], rax
.L1c755e:
	movzx edx, cl
	lea rax, [rip + radio_short_3020f0]
.L1c7568:
	mov edx, edx
	movsx esi, word ptr [rax + 2*rdx]
	imul esi, dword ptr [rbp - 68]
.L1c7572:
	mov eax, esi
	cdq
	push 100
	pop r14
	idiv r14d
	inc rcx
	mov edx, 32768
	cmp rcx, rdi
	cmovae rcx, r11
	cmp esi, 3276800
	cmovge eax, r8d
	cmp esi, 4291690397
	mov esi, dword ptr [rbp - 112]
	cmovl eax, edx
	mov edx, esi
	and edx, 1
	mov word ptr [rbp + 2*rdx - 272], ax
	test esi, esi
	je .L1c75f4
	xor edx, 1
	mov r14, qword ptr [rbp - 128]
	movzx eax, word ptr [rbp + 2*rdx - 272]
	movsx edx, word ptr [rbp - 272]
	mov word ptr [r14 + 2], ax
	mov word ptr [r14], ax
	movsx eax, word ptr [rbp - 270]
	add eax, edx
	cdq
	push 2
	pop r15
	idiv r15d
	mov word ptr [r14 + 6], ax
	mov word ptr [r14 + 4], ax
	add r14, 8
	mov qword ptr [rbp - 128], r14
.L1c75f4:
	inc esi
	jmp .L1c73d0
	mov edi, 880
	mov esi, 305
	xor edx, edx
	mov ecx, 4700
	jmp .L1c76cc
	test dil, 16
	mov eax, 1175
	mov edi, 1319
	mov esi, 180
	mov ecx, 3350
	cmove edi, eax
	xor edx, edx
	jmp .L1c76cc
	mov edi, 988
	mov esi, 305
	xor edx, edx
	mov ecx, 5200
	call start_tone_voice
	push 68
	pop rdx
	mov edi, 1568
	mov esi, 320
	mov ecx, 3900
	jmp .L1c76cc
	mov edi, 988
	mov esi, 200
	xor edx, edx
	mov ecx, 4600
	call start_tone_voice
	push 77
	pop rdx
	mov edi, 784
	mov esi, 210
	mov ecx, 5400
	jmp .L1c76cc
	and edi, 16
	mov esi, 218
	xor edx, edx
	mov ecx, 4050
	shr edi, 4
	shl edi, 7
	or edi, 1047
	jmp .L1c76cc
	mov edi, 659
	mov esi, 135
	xor edx, edx
	mov ecx, 5200
	call start_tone_voice
	push 73
	pop rdx
	mov edi, 494
	mov esi, 150
	mov ecx, 4800
.L1c76cc:
	call start_tone_voice
.L1c76d1:
	push 4
	pop rdx
	xor ecx, ecx
	lea rax, [rip + tone_voice_slots]
.L1c76dd:
	cmp rdx, 420
	je .L1c76fb
	mov esi, dword ptr [rdx + rax - 4]
	xor edi, edi
	cmp esi, dword ptr [rdx + rax]
	setl dil
	add rdx, 104
	or ecx, edi
	jmp .L1c76dd
.L1c76fb:
	test ecx, ecx
	je .L1c7870
	xor ecx, ecx
	lea rdx, [rip + radio_data_302350]
	push -6
	pop rsi
	vmovss xmm0, dword ptr [rip + int_240170]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovss xmm2, dword ptr [rip + int_23ffc8]
	vmovss xmm3, dword ptr [rip + int_2401d4]
	vmovss xmm4, dword ptr [rip + int_24033c]
	vbroadcastss xmm5, dword ptr [rip + int_2402b4]
	vmovss xmm6, dword ptr [rip + int_23fee8]
	vmovss xmm7, dword ptr [rip + radio_int_23fd50]
.L1c7750:
	cmp rcx, 256
	je .L1c7865
	vxorps xmm8, xmm8, xmm8
	mov rdi, rdx
	xor r8d, r8d
.L1c7768:
	cmp r8, 4
	je .L1c7848
	imul r14, r8, 104
	mov r10d, dword ptr [r14 + rax]
	mov r9d, dword ptr [r14 + rax + 4]
	cmp r10d, r9d
	jge .L1c783c
	add r14, rax
	lea r11d, [r10 + 1]
	mov dword ptr [r14], r11d
	test r10d, r10d
	js .L1c783c
	vxorps xmm9, xmm9, xmm9
	mov r14, rsi
.L1c77a3:
	test r14, r14
	je .L1c7819
	vmovss xmm10, dword ptr [rdi + 4*r14 - 48]
	vmovss xmm11, dword ptr [rdi + 4*r14]
	vaddss xmm10, xmm10, dword ptr [rdi + 4*r14 - 24]
	vaddss xmm12, xmm10, xmm2
	vcmpless xmm13, xmm1, xmm10
	vblendvps xmm10, xmm10, xmm12, xmm13
	vmovss dword ptr [rdi + 4*r14 - 48], xmm10
	vfmadd132ss xmm10, xmm2, xmm3
	vxorps xmm13, xmm10, xmm5
	vmulss xmm12, xmm10, xmm4
	vmaxss xmm10, xmm13, xmm10
	vsubss xmm10, xmm1, xmm10
	vmulss xmm10, xmm12, xmm10
	vmulss xmm12, xmm11, xmm10
	vmulss xmm11, xmm11, dword ptr [rdi + 4*r14 + 24]
	vxorps xmm13, xmm10, xmm5
	vmaxss xmm10, xmm13, xmm10
	vfmadd213ss xmm10, xmm6, xmm7
	vfmadd231ss xmm9, xmm12, xmm10
	vmovss dword ptr [rdi + 4*r14], xmm11
	inc r14
	jmp .L1c77a3
.L1c7819:
	sub r9d, r11d
	cmp r10d, 71
	cmovl r9d, r11d
	vcvtsi2ss xmm10, xmm15, r9d
	vdivss xmm10, xmm10, xmm0
	cmp r9d, 72
	jl .L1c7837
	vmovaps xmm10, xmm1
.L1c7837:
	vfmadd231ss xmm8, xmm9, xmm10
.L1c783c:
	inc r8
	add rdi, 104
	jmp .L1c7768
.L1c7848:
	vcvttss2si edi, xmm8
	mov word ptr [rbp + 4*rcx - 1390], di
	mov word ptr [rbp + 4*rcx - 1392], di
	inc rcx
	jmp .L1c7750
.L1c7865:
	mov r14d, 256
	jmp .L1c720b
.L1c7870:
	xor r14d, r14d
	jmp .L1c720b
	.size mix_menu_audio, . - mix_menu_audio
.endif

// Tests a bit for a voice id.
.ifndef FROM_C_is_audio_voice_marked
	.section .text.is_audio_voice_marked,"ax",@progbits
	.globl is_audio_voice_marked
	.type is_audio_voice_marked,@function
is_audio_voice_marked:
	xor eax, eax
	cmp edi, 204
	ja .L1c7897
	mov eax, edi
	shr edi, 5
	lea rcx, [rip + data_3020b0]
	shrx eax, dword ptr [rcx + 4*rdi], eax
	and eax, 1
.L1c7897:
	ret
	.size is_audio_voice_marked, . - is_audio_voice_marked
.endif

// Checks radio audio data is present and enabled.
.ifndef FROM_C_is_radio_audio_playable
	.section .text.is_radio_audio_playable,"ax",@progbits
	.globl is_radio_audio_playable
	.type is_radio_audio_playable,@function
is_radio_audio_playable:
	push rbp
	mov rbp, rsp
	call get_helper_shared_block
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	je .L1c791f
	cmp dword ptr [rip + custom_station_id], 0
	je .L1c791f
	test dword ptr [rip + media_player_feature_bits], 2
	je .L1c791f
	cmp dword ptr [rcx + 100], 0
	je .L1c791f
	cmp qword ptr [rcx + 88], 0
	je .L1c791f
	xor eax, eax
	cmp dword ptr [rcx + 84], 0
	setne al
.L1c791f:
	pop rbp
	ret
	.size is_radio_audio_playable, . - is_radio_audio_playable
.endif

// Computes a squared falloff that stops at zero.
.ifndef FROM_C_get_decay_envelope
	.section .text.get_decay_envelope,"ax",@progbits
	.globl get_decay_envelope
	.type get_decay_envelope,@function
get_decay_envelope:
	vdivss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vxorps xmm2, xmm2, xmm2
	vsubss xmm0, xmm1, xmm0
	vmulss xmm1, xmm0, xmm0
	vcmpless xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
	ret
	.size get_decay_envelope, . - get_decay_envelope
.endif

// Reads and interpolates stereo samples from a shared ring.
.ifndef FROM_C_read_resampled_audio_block
	.section .text.read_resampled_audio_block,"ax",@progbits
	.globl read_resampled_audio_block
	.type read_resampled_audio_block,@function
read_resampled_audio_block:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov r8, qword ptr [rdi + 88]
	mov r9d, dword ptr [rdi + 84]
	mov ecx, dword ptr [rdi + 52]
	mov r11d, dword ptr [rdi + 96]
	mov r10d, ecx
	sub r10d, r11d
	cmp r10d, r9d
	setbe bl
	test r10b, 3
	sete bpl
	xor eax, eax
	test bl, bpl
	cmove r10d, eax
	cmove r11d, ecx
	add ecx, 4294938496
	mov ebx, r10d
	shr ebx, 2
	cmp r10d, 57604
	mov r10d, 7200
	cmovb r10d, ebx
	cmovb ecx, r11d
	cmp byte ptr [rsi], 0
	jne .L1c7af6
	cmp r10d, 7200
	jb .L1c7be0
.L1c7af6:
	xor eax, eax
	cmp r10d, 5760
	setae al
	cmp r10d, 9601
	lea r11d, [rax + rax + 254]
	mov eax, 258
	cmovb eax, r11d
	cmp r10d, eax
	jbe .L1c7b9a
	mov byte ptr [rsi], 1
	dec r9d
	mov esi, eax
	xor r10d, r10d
	mov r11d, 2312
.L1c7b30:
	cmp r10, 256
	je .L1c7bd3
	mov ebx, r10d
	xor r12d, r12d
	imul ebx, esi
	bextr r15d, ebx, r11d
	shl ebx, 7
	lea r14d, [rcx + 4*r15]
	lea r15d, [rcx + 4*r15 + 4]
	and ebx, 32512
	and r14d, r9d
	and r15d, r9d
	add r14, r8
	add r15, r8
.L1c7b69:
	cmp r12, 2
	je .L1c7b91
	movsx ebp, word ptr [r14 + 2*r12]
	movsx r13d, word ptr [r15 + 2*r12]
	sub r13d, ebp
	imul r13d, ebx
	shr r13d, 15
	add r13d, ebp
	mov word ptr [rdx + 2*r12], r13w
	inc r12
	jmp .L1c7b69
.L1c7b91:
	inc r10
	add rdx, 4
	jmp .L1c7b30
.L1c7b9a:
	mov eax, 256
	mov byte ptr [rsi], 0
	mov esi, ecx
	cmp r10d, eax
	cmovb eax, r10d
	dec r9d
	xor r11d, r11d
	lea r10d, [4*rax]
.L1c7bb9:
	cmp r10, r11
	je .L1c7bdd
	lea ebx, [rsi + r11]
	and ebx, r9d
	mov ebx, dword ptr [r8 + rbx]
	mov dword ptr [rdx + r11], ebx
	add r11, 4
	jmp .L1c7bb9
.L1c7bd3:
	lea ecx, [rcx + 4*rax]
	mov eax, 256
	jmp .L1c7be0
.L1c7bdd:
	lea ecx, [rcx + 4*rax]
.L1c7be0:
	mov dword ptr [rdi + 96], ecx
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size read_resampled_audio_block, . - read_resampled_audio_block
.endif
