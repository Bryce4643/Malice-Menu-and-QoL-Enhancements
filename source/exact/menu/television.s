// The exact code of menu/television.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Writes a command to the AirPlay mailbox and logs the outcome.
.ifndef FROM_C_send_airplay_command
	.section .text.send_airplay_command,"ax",@progbits
	.globl send_airplay_command
	.type send_airplay_command,@function
send_airplay_command:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_helper_shared_block
	test rax, rax
	je .L170f4d
	mov dword ptr [rax + 80], ebx
	lock
	or dword ptr [rsp - 64], 0
	inc dword ptr [rax + 76]
	lea rax, [rip + aNobodyListenin]
	lea rdx, [rip + aSent]
	test dword ptr [rip + media_player_feature_bits], 2
	cmove rdx, rax
	jmp .L170f54
.L170f4d:
	lea rdx, [rip + aNoBox]
.L170f54:
	lea rdi, [rip + aAirplayCommand]
	mov esi, ebx
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	jmp write_log_line
	.size send_airplay_command, . - send_airplay_command
.endif

// Returns the television block in shared memory if its magic matches.
.ifndef FROM_C_get_television_shared_block
	.section .text.get_television_shared_block,"ax",@progbits
	.globl get_television_shared_block
	.type get_television_shared_block,@function
get_television_shared_block:
	movabs rax, 627065227264
	mov rcx, qword ptr [rax]
	xor eax, eax
	test rcx, rcx
	je .L1715a0
	add rcx, 65408
	je .L1715a0
	mov edx, dword ptr [rcx]
	xor eax, eax
	cmp edx, 827151956
	cmove rax, rcx
.L1715a0:
	ret
	.size get_television_shared_block, . - get_television_shared_block
.endif

// Checks the magic, version and size limits of a shared header.
.ifndef FROM_C_is_media_header_valid
	.section .text.is_media_header_valid,"ax",@progbits
	.globl is_media_header_valid
	.type is_media_header_valid,@function
is_media_header_valid:
	xor eax, eax
	cmp dword ptr [rdi], 1397577300
	jne .L1715d3
	cmp dword ptr [rdi + 4], 2
	jne .L1715d3
	test byte ptr [rdi + 24], 1
	jne .L1715d3
	cmp dword ptr [rdi + 28], 2048
	ja .L1715d3
	xor eax, eax
	cmp dword ptr [rdi + 32], 65
	setb al
.L1715d3:
	ret
	.size is_media_header_valid, . - is_media_header_valid
.endif

// Returns an entry's count from the television block if below 64.
.ifndef FROM_C_get_screen_entry_count
	.section .text.get_screen_entry_count,"ax",@progbits
	.globl get_screen_entry_count
	.type get_screen_entry_count,@function
get_screen_entry_count:
	mov rax, qword ptr [rip + television_shared_data]
	mov ecx, edi
	shl rcx, 6
	movzx eax, word ptr [rax + rcx + 10292]
	xor ecx, ecx
	cmp ax, 64
	cmovb ecx, eax
	movzx eax, cx
	ret
	.size get_screen_entry_count, . - get_screen_entry_count
.endif

// Checks the television block was updated in the last three seconds.
.ifndef FROM_C_is_television_feed_alive
	.section .text.is_television_feed_alive,"ax",@progbits
	.globl is_television_feed_alive
	.type is_television_feed_alive,@function
is_television_feed_alive:
	mov rcx, qword ptr [rip + television_shared_data]
	xor eax, eax
	test rcx, rcx
	je .L171629
	mov ecx, dword ptr [rcx + 4096]
	cmp ecx, 1397577300
	jne .L171629
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rip + int_2f2ed4]
	xor eax, eax
	cmp ecx, 180
	setb al
.L171629:
	ret
	.size is_television_feed_alive, . - is_television_feed_alive
.endif

// Returns the instruction text for using a TV.
.ifndef FROM_C_get_television_hint
	.section .text.get_television_hint,"ax",@progbits
	.globl get_television_hint
	.type get_television_hint,@function
get_television_hint:
	cmp byte ptr [rip + is_screen_video_wanted], 0
	je .L171641
	push rbp
	mov rbp, rsp
	call are_screen_buffers_ready
	test eax, eax
	pop rbp
	je .L171664
.L171641:
	mov al, byte ptr [rip + is_tv_takeover_active]
	xor ecx, ecx
	lea rdx, [rip + aStandNearATvTh]
	test al, al
	cmove rcx, rdx
	cmp al, 1
	lea rax, [rip + aL2AtTvRightAft]
	cmovne rax, rcx
	ret
.L171664:
	lea rax, [rip + aKeepTheMenuOpe]
	ret
	.size get_television_hint, . - get_television_hint
.endif

// Checks all three screen textures can be found.
.ifndef FROM_C_are_screen_buffers_ready
	.section .text.are_screen_buffers_ready,"ax",@progbits
	.globl are_screen_buffers_ready
	.type are_screen_buffers_ready,@function
are_screen_buffers_ready:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	xor ecx, ecx
	lea rbx, [rbp - 40]
	lea r14, [rbp - 28]
.L171683:
	mov r15d, ecx
	cmp ecx, 3
	je .L1716a2
	mov edi, r15d
	mov rsi, rbx
	mov rdx, r14
	call get_screen_texture_buffer
	lea ecx, [r15 + 1]
	test rax, rax
	jne .L171683
.L1716a2:
	xor eax, eax
	cmp r15d, 3
	setae al
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size are_screen_buffers_ready, . - are_screen_buffers_ready
.endif

// Validates a screen texture and returns its data pointer and pitch.
.ifndef FROM_C_get_screen_texture_buffer
	.section .text.get_screen_texture_buffer,"ax",@progbits
	.globl get_screen_texture_buffer
	.type get_screen_texture_buffer,@function
get_screen_texture_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movsxd rax, edi
	lea rcx, [rip + screen_texture_buffers]
	mov rbx, rdx
	mov r14, rsi
	mov rax, qword ptr [rcx + 8*rax]
	test rax, rax
	je .L1716e3
	mov r15, qword ptr [rax + 16]
	jmp .L1716e6
.L1716e3:
	xor r15d, r15d
.L1716e6:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L17179e
	mov rax, qword ptr [r15]
	cmp rax, GAME_A7E5C50
	jne .L17179e
	mov r15, qword ptr [r15 + 96]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L17179e
	mov r15, qword ptr [r15]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L17179e
	mov rax, qword ptr [r15]
	cmp rax, GAME_A798C50
	jne .L17179e
	mov esi, dword ptr [r15 + 84]
	mov edi, 360
	xor edx, edx
	xor ecx, ecx
	mov eax, esi
	div edi
	mov r13, qword ptr [r15 + 24]
	cmp word ptr [r15 + 56], 640
	jne .L1717a0
	cmp word ptr [r15 + 58], 360
	jne .L17179e
	cmp byte ptr [r15 + 63], 28
	jne .L17179e
	xor ecx, ecx
	cmp byte ptr [r15 + 66], 1
	jne .L1717a0
	cmp esi, 921600
	jb .L1717a0
	mov r12d, eax
	imul eax, eax, 360
	cmp eax, esi
	jne .L1717a0
	mov eax, r12d
	and eax, 3
	jne .L1717a0
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L17179e
	mov rcx, r13
	mov qword ptr [r14], r15
	mov dword ptr [rbx], r12d
	jmp .L1717a0
.L17179e:
	xor ecx, ecx
.L1717a0:
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_screen_texture_buffer, . - get_screen_texture_buffer
.endif

// Unsure: counts rows of pages 253 and 254 from the loaded channel list.
.ifndef FROM_C_count_media_list_rows
	.section .text.count_media_list_rows,"ax",@progbits
	.globl count_media_list_rows
	.type count_media_list_rows,@function
count_media_list_rows:
	cmp edi, 254
	je .L1b4d78
	xor eax, eax
	cmp edi, 253
	jne .L1b4daf
	mov ecx, dword ptr [rip + int_2ebca8]
	inc ecx
	cmp dword ptr [rip + current_media_page_state], 2
	push 2
	pop rax
	cmove eax, ecx
	ret
.L1b4d78:
	cmp dword ptr [rip + current_media_page_state], 2
	push 1
	pop rax
	jne .L1b4daf
	mov ecx, dword ptr [rip + selected_media_folder]
	test ecx, ecx
	js .L1b4daf
	cmp ecx, dword ptr [rip + int_2ebca8]
	jge .L1b4daf
	mov rax, qword ptr [rip + media_list_table]
	shl rcx, 5
	mov ecx, dword ptr [rax + rcx + 4]
	mov eax, 1001
	cmp ecx, eax
	cmovl eax, ecx
.L1b4daf:
	ret
	.size count_media_list_rows, . - count_media_list_rows
.endif

// Unsure: returns the nth of 64 slots passing the favorites filter, or the count.
.ifndef FROM_C_get_nth_filtered_slot
	.section .text.get_nth_filtered_slot,"ax",@progbits
	.globl get_nth_filtered_slot
	.type get_nth_filtered_slot,@function
get_nth_filtered_slot:
	mov rax, qword ptr [rip + long_2f2f60]
	mov esi, dword ptr [rip + channel_filter_kind]
	xor ecx, ecx
	push 64
	pop rdx
	lea r8, [rip + television_shared_data]
	xor r9d, r9d
.L1b5b65:
	cmp rcx, 64
	je .L1b5b93
	cmp word ptr [r8 + 2*rcx + 30], 0
	je .L1b5b8e
	shrx r10, rax, rcx
	and r10d, 1
	cmp r10d, esi
	jne .L1b5b8e
	lea r10d, [r9 + 1]
	cmp r9d, edi
	je .L1b5b98
	mov r9d, r10d
.L1b5b8e:
	inc rcx
	jmp .L1b5b65
.L1b5b93:
	mov r10d, r9d
	jmp .L1b5b9a
.L1b5b98:
	mov edx, ecx
.L1b5b9a:
	test edi, edi
	push -1
	pop rax
	cmovs eax, r10d
	cmp rcx, 64
	cmovb eax, edx
	ret
	.size get_nth_filtered_slot, . - get_nth_filtered_slot
.endif

// Returns the number of slots on the chosen side of the filter.
.ifndef FROM_C_count_filtered_slots
	.section .text.count_filtered_slots,"ax",@progbits
	.globl count_filtered_slots
	.type count_filtered_slots,@function
count_filtered_slots:
	push rbp
	mov rbp, rsp
	call get_station_count_1b5bcd
	mov ecx, dword ptr [rip + int_2f2f68]
	cmp ecx, eax
	cmovae ecx, eax
	sub eax, ecx
	cmp dword ptr [rip + channel_filter_kind], 0
	cmove eax, ecx
	pop rbp
	ret
	.size count_filtered_slots, . - count_filtered_slots
.endif

// Unsure: finds an entry by name in a second sorted table.
.ifndef FROM_C_find_media_entry_by_name
	.section .text.find_media_entry_by_name,"ax",@progbits
	.globl find_media_entry_by_name
	.type find_media_entry_by_name,@function
find_media_entry_by_name:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_thread_text_buffer
	cmp dword ptr [rax], 0
	mov esi, dword ptr [rip + selected_media_folder]
	lea rdi, [rip + data_2c9a60]
	mov edx, ebx
	je .L1b7b8f
	call get_cached_item_index
	jmp .L1b7b94
.L1b7b8f:
	call find_or_note_missing_key
.L1b7b94:
	movsxd rcx, eax
	xor eax, eax
	mov rdx, rcx
	shl rdx, 6
	add rdx, qword ptr [rip + long_2ebce0]
	test ecx, ecx
	cmovns rax, rdx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size find_media_entry_by_name, . - find_media_entry_by_name
.endif

// Reads a channel group name and picks a color by keywords.
.ifndef FROM_C_get_channel_category_color
	.section .text.get_channel_category_color,"ax",@progbits
	.globl get_channel_category_color
	.type get_channel_category_color,@function
get_channel_category_color:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov r14, rsi
	cmp edi, 63
	ja .L1b86f0
	mov ecx, dword ptr [rip + television_station_index]
	mov esi, edi
	lea rdi, [rbp - 80]
	shl esi, 5
	push 32
	pop rdx
	call read_station_data
	xor r12d, r12d
	test eax, eax
	setne r12b
	mov eax, r12d
	shl eax, 5
	lea rax, [rbp + rax - 80]
	jmp .L1b86f7
.L1b86f0:
	lea rax, [rbp - 80]
	xor r12d, r12d
.L1b86f7:
	mov byte ptr [rax], 0
	push 40
	pop rsi
	lea rbx, [rbp - 80]
	mov rdi, r14
	mov rdx, rbx
	call copy_printable_utf8
	cmp rax, r14
	jne .L1b873d
	lea r15, [r14 + 40]
	test r12b, r12b
	je .L1b872b
	lea rdi, [rip + aOther]
	call translate_text
	mov rdx, rax
	jmp .L1b8732
.L1b872b:
	lea rdx, [rip + data_25fea9]
.L1b8732:
	mov rdi, r14
	mov rsi, r15
	call copy_utf8_string
.L1b873d:
	lea rsi, [rip + aNewsWiadomInfo]
	push 1
	pop rax
	mov edx, 32767
	xor ecx, ecx
.L1b874e:
	movzx edi, byte ptr [rsi]
	cmp edi, 32
	je .L1b87e2
	cmp edi, 124
	je .L1b87db
	test edi, edi
	je .L1b87ea
	lea rdi, [rsi - 2]
	xor r9d, r9d
.L1b876e:
	mov r10b, byte ptr [rdi + 2]
	mov r8d, r9d
	inc rdi
	cmp r10b, 33
	jl .L1b8788
	lea r9d, [r8 + 1]
	cmp r10b, 124
	jne .L1b876e
.L1b8788:
	mov r9d, r8d
	mov r10, rbx
	xor r11d, r11d
.L1b8791:
	cmp byte ptr [rbp + r11 - 80], 0
	je .L1b87df
	mov r14d, edx
	cmp r11, r14
	jae .L1b87df
	mov r14d, r8d
	xor r15d, r15d
.L1b87a7:
	cmp r9, r15
	je .L1b87c2
	mov r12b, byte ptr [r10 + r15]
	or r12b, 32
	cmp r12b, byte ptr [rsi + r15]
	jne .L1b87c9
	inc r15
	dec r14d
	jmp .L1b87a7
.L1b87c2:
	mov ecx, eax
	mov edx, r11d
	jmp .L1b87d3
.L1b87c9:
	test r14d, r14d
	cmove ecx, eax
	cmove edx, r11d
.L1b87d3:
	inc r11
	inc r10
	jmp .L1b8791
.L1b87db:
	inc eax
	jmp .L1b87e2
.L1b87df:
	mov rsi, rdi
.L1b87e2:
	inc rsi
	jmp .L1b874e
.L1b87ea:
	xor eax, eax
	cmp ecx, 13
	cmovl eax, ecx
	lea rcx, [rip + television_data_281a50]
	cdqe
	mov eax, dword ptr [rcx + 4*rax]
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_channel_category_color, . - get_channel_category_color
.endif

// Returns the size field and data of a media or picture block.
.ifndef FROM_C_get_media_frame_info
	.section .text.get_media_frame_info,"ax",@progbits
	.globl get_media_frame_info
	.type get_media_frame_info,@function
get_media_frame_info:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	and qword ptr [rsi], 0
	mov rbx, rsi
	mov r14d, edi
	cmp edi, 2
	jl .L1bc3e5
	call get_media_track_block
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	je .L1bc42f
	mov edx, dword ptr [rcx]
	cmp edx, 826430293
	jne .L1bc42f
	add r14d, -2
	mov rax, qword ptr [rcx + 8*r14 + 16]
	mov qword ptr [rbx], rax
	imul rax, r14, 72
	mov eax, dword ptr [rcx + rax + 148]
	jmp .L1bc42f
.L1bc3e5:
	test r14d, r14d
	je .L1bc3f1
	call get_media_mailbox
	jmp .L1bc3f6
.L1bc3f1:
	call get_helper_shared_block
.L1bc3f6:
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	je .L1bc42f
	mov edx, dword ptr [rcx]
	test r14d, r14d
	mov esi, 826429523
	mov edi, 826428496
	cmove edi, esi
	cmp edx, edi
	jne .L1bc42f
	mov edx, dword ptr [rcx + 60]
	test edx, edx
	je .L1bc42f
	mov eax, dword ptr [rcx + 108]
	mov ecx, dword ptr [rcx + 112]
	shl rcx, 32
	or rcx, rax
	mov eax, edx
	mov qword ptr [rbx], rcx
.L1bc42f:
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_media_frame_info, . - get_media_frame_info
.endif

// Fills a 640 by 360 buffer with opaque black.
.ifndef FROM_C_fill_black_screen_buffer
	.section .text.fill_black_screen_buffer,"ax",@progbits
	.globl fill_black_screen_buffer
	.type fill_black_screen_buffer,@function
fill_black_screen_buffer:
	xor eax, eax
.L1bdfe1:
	cmp rax, 360
	je .L1be008
	xor ecx, ecx
.L1bdfeb:
	cmp rcx, 640
	je .L1be000
	mov dword ptr [rdi + 4*rcx], 4278190080
	inc rcx
	jmp .L1bdfeb
.L1be000:
	inc rax
	add rdi, rsi
	jmp .L1bdfe1
.L1be008:
	ret
	.size fill_black_screen_buffer, . - fill_black_screen_buffer
.endif

// Gives all TVs back to the game.
.ifndef FROM_C_stop_tv_takeover
	.section .text.stop_tv_takeover,"ax",@progbits
	.globl stop_tv_takeover
	.type stop_tv_takeover,@function
stop_tv_takeover:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rbx, qword ptr [rip + movie_audio_context]
	mov esi, dword ptr [rip + is_tv_takeover_pending]
	test esi, esi
	jne .L1c183b
	cmp byte ptr [rip + is_tv_takeover_active], 2
	jne .L1c1849
.L1c183b:
	lea rdi, [rip + aTvtOffUTvSBack]
	xor eax, eax
	call write_log_line
.L1c1849:
	lea rsi, [rbp - 12]
	lea rdx, [rbp - 24]
	xor edi, edi
	call update_tv_takeover
	test eax, eax
	mov rdi, rbx
	setne byte ptr [rip + is_tv_takeover_active]
	xor esi, esi
	call hook_movie_audio
	mov byte ptr [rip + is_screen_video_wanted], 0
	add rsp, 24
	pop rbx
	pop rbp
	jmp free_unused_tv_views
	.size stop_tv_takeover, . - stop_tv_takeover
.endif

// Checks television audio data is present and enabled.
.ifndef FROM_C_is_tv_audio_playable
	.section .text.is_tv_audio_playable,"ax",@progbits
	.globl is_tv_audio_playable
	.type is_tv_audio_playable,@function
is_tv_audio_playable:
	push rbp
	mov rbp, rsp
	call get_media_mailbox
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	je .L1c78df
	cmp dword ptr [rip + second_custom_station_id], 0
	jne .L1c78bd
	cmp dword ptr [rip + media_selected_item], 0
	je .L1c78df
.L1c78bd:
	test dword ptr [rip + media_player_state_bits], 2
	je .L1c78df
	cmp dword ptr [rcx + 100], 0
	je .L1c78df
	cmp qword ptr [rcx + 88], 0
	je .L1c78df
	xor eax, eax
	cmp dword ptr [rcx + 84], 0
	setne al
.L1c78df:
	pop rbp
	ret
	.size is_tv_audio_playable, . - is_tv_audio_playable
.endif

// Logs that the pause was returned while the map or pause menu is open.
.ifndef FROM_C_hand_back_game_pause
	.section .text.hand_back_game_pause,"ax",@progbits
	.globl hand_back_game_pause
	.type hand_back_game_pause,@function
hand_back_game_pause:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp qword ptr [rdi], 0
	je .L1c7c16
	mov eax, GAME_CODE_3E8EC10
	mov ebx, esi
	call rax
	mov eax, dword ptr [rip + television_int_3025a8]
	lea edx, [rax + 1]
	mov dword ptr [rip + television_int_3025a8], edx
	test al, 15
	je .L1c7c1d
.L1c7c16:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L1c7c1d:
	cmp ebx, 2252780680
	lea rax, [rip + television_data_2514d0]
	lea rcx, [rip + television_data_252f11]
	lea rsi, [rip + aPauseMenu]
	lea rdi, [rip + aRvSOpenItsPaus]
	cmove rcx, rax
	cmp ebx, 29649618
	cmovne rsi, rcx
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	jmp write_log_line
	.size hand_back_game_pause, . - hand_back_game_pause
.endif

// Takes over or gives back in game TVs to show the menu's picture.
.ifndef FROM_C_update_tv_takeover
	.section .text.update_tv_takeover,"ax",@progbits
	.globl update_tv_takeover
	.type update_tv_takeover,@function
update_tv_takeover:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 264
	and qword ptr [rbp - 96], 0
	mov qword ptr [rbp - 72], rdx
	mov qword ptr [rbp - 64], rsi
	mov dword ptr [rbp - 100], edi
	test edi, edi
	je .L1c7cb3
	movzx ebx, byte ptr [rip + tv_current_buffer_index]
	lea rsi, [rbp - 96]
	lea rdx, [rbp - 164]
	mov edi, ebx
	call get_screen_texture_buffer
	test rax, rax
	je .L1c7cb3
	lea rax, [rip + tv_texture_views]
	mov r15b, 1
	mov rbx, qword ptr [rax + 8*rbx]
	test rbx, rbx
	jne .L1c7cbd
.L1c7cb3:
	and qword ptr [rbp - 96], 0
	xor r15d, r15d
	xor ebx, ebx
.L1c7cbd:
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 72]
	mov edi, GAME_C318A20
	and dword ptr [rax], 0
	and qword ptr [rcx], 0
	mov eax, GAME_CODE_401050
	call rax
	movzx edi, r15b
	xor r15b, 1
	call find_tv_record
	test rax, rax
	mov r14, rax
	sete al
	xor r12d, r12d
	or al, r15b
	mov eax, 0
	mov qword ptr [rbp - 80], rax
	jne .L1c7d6a
	mov rax, qword ptr [r14 + 72]
	mov rdx, qword ptr [rbp - 96]
	cmp rax, rdx
	jne .L1c7d1f
	mov rax, qword ptr [r14 + 88]
	cmp rax, rbx
	jne .L1c7d1f
	mov eax, dword ptr [r14]
	cmp eax, 1279610708
	je .L1c7d4a
.L1c7d1f:
	mov eax, dword ptr [r14]
	mov ecx, 1279610708
	mov qword ptr [r14 + 88], rbx
	mov qword ptr [r14 + 72], rdx
	mov dword ptr [r14], ecx
	cmp eax, ecx
	je .L1c7d4a
	lea rdi, [rip + aTvtOurRecordXT]
	mov rsi, r14
	mov rcx, rbx
	xor eax, eax
	call write_log_line
.L1c7d4a:
	mov eax, dword ptr [r14]
	cmp eax, 1279610708
	jne .L1c7d62
	test byte ptr [r14 + 117], 12
	sete al
	mov qword ptr [rbp - 80], rax
	jmp .L1c7d6a
.L1c7d62:
	mov qword ptr [rbp - 80], 0
.L1c7d6a:
	mov eax, dword ptr [GAME_C315EF0]
	mov edi, GAME_C315EF8
	cmp rax, 65
	mov qword ptr [rbp - 144], rax
	setb bl
	call read_game_global_pointer
	test rax, rax
	mov qword ptr [rbp - 136], rax
	lea r8, [rip + tv_screen_match_table]
	mov dword ptr [rbp - 48], 0
	setne al
	xor ecx, ecx
	and al, bl
	xor ebx, ebx
	mov byte ptr [rbp - 41], al
.L1c7dad:
	cmp rcx, qword ptr [rbp - 144]
	setb al
	and al, byte ptr [rbp - 41]
	cmp al, 1
	jne .L1c8309
	imul r13, rcx, 8464
	add r13, qword ptr [rbp - 136]
	xor edi, edi
	mov qword ptr [rbp - 56], rcx
	mov qword ptr [rbp - 120], r13
.L1c7dda:
	cmp rdi, 16
	je .L1c8301
	cmp byte ptr [r13 + rdi], 0
	js .L1c8247
	imul rdx, rdi, 528
	mov eax, dword ptr [r13 + rdx + 32]
	cmp eax, 2226480040
	je .L1c7e1c
	cmp eax, 2838032464
	je .L1c7e1c
	cmp eax, 3587492827
	je .L1c7e1c
	cmp eax, 3220291956
	jne .L1c8247
.L1c7e1c:
	mov qword ptr [rbp - 88], rdi
	mov dword ptr [rbp - 108], ebx
	mov qword ptr [rbp - 128], rdx
	mov edi, GAME_C315F98
	mov r14, qword ptr [r13 + rdx + 16]
	mov ebx, dword ptr [GAME_C315F90]
	call read_game_global_pointer
	test rax, rax
	setne cl
	cmp ebx, 65
	setb dl
	and dl, cl
	cmp dl, 1
	jne .L1c7eaa
	mov ecx, ebx
	push 24
	pop rdx
	push -16
	pop rsi
	xor edi, edi
	xor r8d, r8d
.L1c7e5d:
	cmp r8, rcx
	je .L1c7eaa
	push 16
	pop r11
	mov r9, rdx
	mov r10, rsi
	mov rbx, rdi
.L1c7e6f:
	sub r11, 1
	jb .L1c7e92
	cmp byte ptr [rax + rbx], 0
	js .L1c7e85
	mov r15, qword ptr [rax + r9 - 8]
	cmp r15, r14
	je .L1c7eb8
.L1c7e85:
	inc rbx
	add r10, -16
	add r9, 16
	jmp .L1c7e6f
.L1c7e92:
	mov r9d, 272
	inc r8
	add rsi, -272
	add rdi, r9
	add rdx, r9
	jmp .L1c7e5d
.L1c7eaa:
	xor r9d, r9d
	push 8
	pop r10
	xor ecx, ecx
	xor r13d, r13d
	jmp .L1c7ecb
.L1c7eb8:
	mov r13d, dword ptr [rax + r9]
	mov rcx, rax
	sub rcx, r10
	mov r10, rax
	add r10, r9
	mov r9b, 1
.L1c7ecb:
	mov edx, dword ptr [rip + is_tv_takeover_pending]
	cmp r13d, 1279610708
	mov r15d, r13d
	lea r8, [rip + tv_screen_match_table]
	sete al
	cmove r15d, r12d
	xor esi, esi
	shl rdx, 4
.L1c7eef:
	cmp rdx, rsi
	je .L1c7f0e
	cmp qword ptr [rsi + r8], r14
	jne .L1c7f08
	cmp r13d, 1279610708
	jne .L1c7f08
	mov r15d, dword ptr [rsi + r8 + 8]
.L1c7f08:
	add rsi, 16
	jmp .L1c7eef
.L1c7f0e:
	xor ebx, ebx
	mov r11d, 0
	mov edx, 0
	test r9b, r9b
	je .L1c810d
	test byte ptr [rcx + 13], 2
	jne .L1c7f2f
	xor r11d, r11d
	jmp .L1c7f5b
.L1c7f2f:
	test r15d, r15d
	je .L1c7f58
	mov ecx, GAME_C314738
.L1c7f39:
	lea rdx, [rcx + 144]
	cmp rdx, GAME_C3159C8
	je .L1c7f58
	mov esi, dword ptr [rcx]
	mov rcx, rdx
	cmp esi, r15d
	jne .L1c7f39
	mov r11b, 1
	jmp .L1c7f5b
.L1c7f58:
	mov r11d, eax
.L1c7f5b:
	lea rax, [rip + tv_screen_slots]
	xor edx, edx
	xor r12d, r12d
	mov rcx, rax
.L1c7f6a:
	cmp rdx, 7
	ja .L1c7f9c
	test r12, r12
	jne .L1c7f9c
	cmp qword ptr [rcx], r14
	jne .L1c7f7f
	mov r12, rcx
	jmp .L1c7f93
.L1c7f7f:
	mov rsi, rcx
	mov edi, dword ptr [rcx + 12]
	cmp edi, dword ptr [rax + 12]
	jb .L1c7f8d
	mov rsi, rax
.L1c7f8d:
	mov rax, rsi
	xor r12d, r12d
.L1c7f93:
	inc rdx
	add rcx, 24
	jmp .L1c7f6a
.L1c7f9c:
	test r12, r12
	jne .L1c7fb4
	vxorps xmm0, xmm0, xmm0
	mov r12, rax
	vmovups xmmword ptr [rax + 8], xmm0
	mov qword ptr [rax], r14
	mov byte ptr [rax + 16], -1
.L1c7fb4:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [r12 + 12], eax
	test r15d, r15d
	je .L1c80fd
	cmp r15d, dword ptr [r12 + 8]
	je .L1c80fd
	mov edi, r15d
	mov dword ptr [rbp - 104], r11d
	mov qword ptr [rbp - 152], r9
	mov qword ptr [rbp - 160], r10
	call find_movie_entry_by_id
	push -1
	pop rdi
	test rax, rax
	je .L1c802b
	mov rbx, rax
	mov eax, 2352
	add rbx, 4
.L1c8001:
	sub rax, 1
	jb .L1c8028
	cmp byte ptr [rbx - 4], 47
	jne .L1c8023
	cmp byte ptr [rbx - 3], 84
	jne .L1c8023
	cmp byte ptr [rbx - 2], 86
	jne .L1c8023
	cmp byte ptr [rbx - 1], 47
	je .L1c824f
.L1c8023:
	inc rbx
	jmp .L1c8001
.L1c8028:
	push -1
	pop rdi
.L1c802b:
	cmp dword ptr [r12 + 8], 0
	mov eax, dword ptr [rip + tv_slot_refreshed_at]
	movsx edx, byte ptr [r12 + 16]
	setne cl
	test eax, eax
	setne sil
	and sil, cl
	cmp sil, 1
	jne .L1c8073
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	cmp ecx, 44
	ja .L1c8073
	mov cl, byte ptr [rip + byte_302734]
	push -1
	pop rbx
	test dl, dl
	js .L1c808b
	cmp cl, 32
	jne .L1c807c
	lea eax, [rdx + 1]
	jmp .L1c807f
.L1c8073:
	test edi, edi
	cmovns edx, edi
	mov ebx, edx
	jmp .L1c80da
.L1c807c:
	lea eax, [rdx + 2]
.L1c807f:
	movzx eax, al
	mov sil, 3
	div sil
	movzx ebx, ah
.L1c808b:
	mov al, byte ptr [rip + byte_302735]
	test edi, edi
	lea r8, [rip + data_265828]
	cmovns ebx, edi
	cmp dl, 2
	lea rdi, [rip + aTvtTvXChannelD]
	sete sil
	not al
	and al, sil
	mov rsi, r14
	mov byte ptr [r12 + 17], al
	mov byte ptr [r12 + 18], cl
	and dword ptr [rip + tv_slot_refreshed_at], 0
	test al, al
	lea rax, [rip + aLeonidaM3uOn]
	mov ecx, ebx
	cmovne r8, rax
	xor eax, eax
	call write_log_line
.L1c80da:
	mov r10, qword ptr [rbp - 160]
	mov r9, qword ptr [rbp - 152]
	mov r11d, dword ptr [rbp - 104]
	lea r8, [rip + tv_screen_match_table]
	mov dword ptr [r12 + 8], r15d
	mov byte ptr [r12 + 16], bl
.L1c80fd:
	cmp byte ptr [r12 + 17], 0
	movzx ebx, r11b
	setne dl
	xor r12d, r12d
.L1c810d:
	and r11b, byte ptr [rbp - 80]
	add ebx, dword ptr [rbp - 108]
	and r11b, dl
	cmp dword ptr [rbp - 48], 8
	mov edx, r15d
	setb al
	and al, r11b
	cmp al, 1
	jne .L1c819c
	cmp r13d, 1279610708
	mov r13, qword ptr [rbp - 120]
	je .L1c8161
	mov dword ptr [r10], 1279610708
	lea rdi, [rip + aTvtTvXTakenCli]
	mov rsi, r14
	mov rax, qword ptr [rbp - 128]
	movzx ecx, word ptr [r13 + rax + 133]
	xor eax, eax
	call write_log_line
	lea r8, [rip + tv_screen_match_table]
.L1c8161:
	mov ecx, dword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 64]
	mov eax, ecx
	inc ecx
	mov dword ptr [rbp - 48], ecx
	mov rcx, qword ptr [rbp - 72]
	shl rax, 4
	mov qword ptr [rbp + rax - 304], r14
	mov dword ptr [rbp + rax - 296], r15d
	inc dword ptr [rdx]
	cmp qword ptr [rcx], 0
	je .L1c8208
	mov rcx, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 88]
	jmp .L1c8247
.L1c819c:
	cmp r13d, 1279610708
	sete al
	and r9b, al
	cmp r9b, 1
	jne .L1c81ca
	lea rdi, [rip + aTvtTvXBackToTh]
	mov rsi, r14
	xor eax, eax
	mov dword ptr [r10], r15d
	call write_log_line
	lea r8, [rip + tv_screen_match_table]
.L1c81ca:
	mov r13, qword ptr [rbp - 120]
	mov rdi, qword ptr [rbp - 88]
	mov r9, qword ptr [rbp - 128]
	xor eax, eax
	lea rsi, [rip + tv_texture_views]
.L1c81df:
	cmp rax, 24
	je .L1c8243
	mov rcx, qword ptr [rax + rsi]
	test rcx, rcx
	je .L1c8202
	mov rdx, qword ptr [r13 + r9 + 104]
	cmp rdx, rcx
	jne .L1c8202
	mov qword ptr [r13 + r9 + 88], r12
	mov qword ptr [r13 + r9 + 104], r12
.L1c8202:
	add rax, 8
	jmp .L1c81df
.L1c8208:
	mov edi, r15d
	call find_movie_entry_by_id
	mov rdi, qword ptr [rbp - 88]
	test rax, rax
	je .L1c823c
	test dword ptr [rax + 1280], 2
	lea r8, [rip + tv_screen_match_table]
	je .L1c8243
	mov rax, qword ptr [rax + 976]
	mov rcx, qword ptr [rbp - 72]
	mov qword ptr [rcx], rax
	jmp .L1c8243
.L1c823c:
	lea r8, [rip + tv_screen_match_table]
.L1c8243:
	mov rcx, qword ptr [rbp - 56]
.L1c8247:
	inc rdi
	jmp .L1c7dda
.L1c824f:
	mov rdi, rbx
	lea rsi, [rip + aNews]
	call is_text_prefix
	push 2
	pop rdi
	test eax, eax
	jne .L1c802b
	mov rdi, rbx
	lea rsi, [rip + aBrndWzl]
	call is_text_prefix
	push 2
	pop rdi
	test eax, eax
	jne .L1c802b
	mov rdi, rbx
	lea rsi, [rip + aBrndMega]
	call is_text_prefix
	push 1
	pop rdi
	test eax, eax
	jne .L1c802b
	mov rdi, rbx
	lea rsi, [rip + aShowDest]
	call is_text_prefix
	push 1
	pop rdi
	test eax, eax
	jne .L1c802b
	mov rdi, rbx
	lea rsi, [rip + aBrndVl]
	call is_text_prefix
	xor edi, edi
	test eax, eax
	jne .L1c802b
	mov rdi, rbx
	lea rsi, [rip + aInfo]
	call is_text_prefix
	xor edi, edi
	test eax, eax
	jne .L1c802b
	mov rdi, rbx
	lea rsi, [rip + aPsa]
	call is_text_prefix
	mov edi, eax
	dec edi
	jmp .L1c802b
.L1c8301:
	inc rcx
	jmp .L1c7dad
.L1c8309:
	mov eax, dword ptr [rbp - 48]
	xor ecx, ecx
	shl rax, 4
.L1c8312:
	cmp rax, rcx
	je .L1c832c
	vmovaps xmm0, xmmword ptr [rbp + rcx - 304]
	vmovaps xmmword ptr [rcx + r8], xmm0
	add rcx, 16
	jmp .L1c8312
.L1c832c:
	cmp dword ptr [rbp - 100], 0
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rip + is_tv_takeover_pending], eax
	jne .L1c8368
	xor edi, edi
	call find_tv_record
	test rax, rax
	je .L1c8368
	xor ecx, ecx
	mov dword ptr [rax], 0
	lea rdi, [rip + aTvtOurRecordXE]
	mov rsi, rax
	mov qword ptr [rax + 72], rcx
	mov qword ptr [rax + 88], rcx
	xor eax, eax
	call write_log_line
.L1c8368:
	mov eax, GAME_CODE_401000
	mov edi, GAME_C318A20
	call rax
	mov rax, qword ptr [rbp - 64]
	cmp dword ptr [rax], 0
	je .L1c8389
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + television_int_302660], eax
.L1c8389:
	mov eax, ebx
	add rsp, 264
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_tv_takeover, . - update_tv_takeover
.endif

// Hooks the game's movie audio to play the TV sound.
.ifndef FROM_C_hook_movie_audio
	.section .text.hook_movie_audio,"ax",@progbits
	.globl hook_movie_audio
	.type hook_movie_audio,@function
hook_movie_audio:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	cmp byte ptr [rip + television_byte_302736], 0
	jne .L1c85e6
	test rsi, rsi
	mov r8, rsi
	sete al
	cmp byte ptr [rip + television_byte_302737], 0
	sete cl
	and cl, al
	mov rax, qword ptr [rip + movie_audio_fill_callback]
	test rax, rax
	setne dl
	test cl, dl
	jne .L1c85e6
	mov rbx, rdi
	test rax, rax
	je .L1c8543
.L1c83f1:
	mov edi, GAME_E133F80
	mov qword ptr [rip + movie_audio_context], rbx
	mov qword ptr [rbp - 48], r8
	mov qword ptr [rip + television_long_302840], r8
	call read_game_global_pointer
	mov ecx, dword ptr [GAME_E133F88]
	mov r12, rax
	mov eax, dword ptr [GAME_E133F8C]
	test r12, r12
	sete dl
	cmp ecx, 2049
	setae sil
	or sil, dl
	lea edx, [rax - 8193]
	cmp edx, 4294959391
	setb dil
	xor edx, edx
	or dil, sil
	jne .L1c8595
	mov qword ptr [rbp - 64], rbx
	mov r14d, ecx
	mov r15d, eax
	xor edx, edx
	mov edi, 6661
	lea r8, [rip + movie_audio_fill_callback]
	xor ebx, ebx
	mov rsi, qword ptr [rbp - 48]
.L1c846a:
	cmp r14, rbx
	je .L1c8591
	bextr eax, ebx, edi
	mov eax, dword ptr [4*rax + GAME_E12CBB0]
	bt eax, ebx
	jae .L1c8538
	mov al, byte ptr [rbx + GAME_E12D658]
	cmp al, 5
	jne .L1c8538
	mov r13, qword ptr [r12]
	test rsi, rsi
	je .L1c84bd
	mov rax, qword ptr [r12 + 72]
	cmp rax, rsi
	sete cl
	cmp r13, GAME_A795198
	jne .L1c84d4
	cmp rax, rsi
	jne .L1c852a
.L1c84b8:
	mov rcx, r8
	jmp .L1c8521
.L1c84bd:
	cmp r13, GAME_A795198
	je .L1c852a
	mov ecx, GAME_A795198
	cmp r13, r8
	je .L1c8521
	xor ecx, ecx
	jmp .L1c84e5
.L1c84d4:
	cmp r13, r8
	jne .L1c84e5
	mov ecx, GAME_A795198
	cmp rax, rsi
	jne .L1c8521
	jmp .L1c852a
.L1c84e5:
	mov rdi, r13
	mov dword ptr [rbp - 52], ecx
	mov qword ptr [rbp - 72], rdx
	call is_valid_pointer
	mov rdx, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 48]
	lea r8, [rip + movie_audio_fill_callback]
	mov edi, 6661
	test eax, eax
	je .L1c852a
	cmp qword ptr [r13 + 8], GAME_2DDE6C0
	jne .L1c852a
	cmp byte ptr [rbp - 52], 0
	mov ecx, GAME_A795198
	jne .L1c84b8
.L1c8521:
	mov rax, r13
	lock
	cmpxchg qword ptr [r12], rcx
.L1c852a:
	mov rax, qword ptr [r12]
	xor ecx, ecx
	cmp rax, r8
	sete cl
	add edx, ecx
.L1c8538:
	inc rbx
	add r12, r15
	jmp .L1c846a
.L1c8543:
	mov rax, qword ptr [GAME_A795198]
	cmp rax, GAME_CODE_3A67210
	jne .L1c85f5
	mov rax, qword ptr [GAME_A7951A0]
	cmp rax, GAME_2DDE6C0
	jne .L1c85f5
	lea rdi, [rip + television_data_302740]
	mov ecx, 256
	mov esi, GAME_A795188
	lea rax, [rip + fill_tv_audio_frames]
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov qword ptr [rip + movie_audio_fill_callback], rax
	jmp .L1c83f1
.L1c8591:
	mov rbx, qword ptr [rbp - 64]
.L1c8595:
	test rbx, rbx
	je .L1c85a4
	xor eax, eax
	test edx, edx
	setg al
	mov dword ptr [rbx + 56], eax
.L1c85a4:
	mov rsi, qword ptr [rbp - 48]
	test edx, edx
	setg bl
	cmp byte ptr [rip + television_byte_302737], bl
	je .L1c85c9
	lea rdi, [rip + aTvtMovieAudioR]
	xor eax, eax
	mov r14, rdx
	call write_log_line
	mov rdx, r14
.L1c85c9:
	mov byte ptr [rip + television_byte_302737], bl
	test edx, edx
	je .L1c85e6
	mov eax, dword ptr [rip + menu_frame_counter]
	mov ecx, 300
	xor edx, edx
	div ecx
	test edx, edx
	je .L1c8625
.L1c85e6:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1c85f5:
	mov byte ptr [rip + television_byte_302736], 1
	lea rdi, [rip + aTvtMovieAudioT]
	mov esi, GAME_A795198
	xor eax, eax
	mov rdx, qword ptr [GAME_A795198]
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
.L1c8625:
	xor esi, esi
	xchg dword ptr [rip + television_int_302848], esi
	xor edx, edx
	lea rdi, [rip + aTvt5sAudioFram]
	xor eax, eax
	xchg dword ptr [rip + television_int_30284c], edx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
	.size hook_movie_audio, . - hook_movie_audio
.endif

// Releases TV texture views after they have been idle.
.ifndef FROM_C_free_unused_tv_views
	.section .text.free_unused_tv_views,"ax",@progbits
	.globl free_unused_tv_views
	.type free_unused_tv_views,@function
free_unused_tv_views:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + television_int_302660]
	cmp eax, 120
	jb .L1c868a
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	xor edi, edi
	call find_tv_record
	test rax, rax
	je .L1c868b
.L1c867c:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L1c868a:
	ret
.L1c868b:
	lea r13, [rip + tv_texture_views]
	lea rbx, [rip + aTvtViewDXFreed]
	xor r14d, r14d
.L1c869c:
	cmp r14, 3
	je .L1c867c
	mov r15, qword ptr [r13]
	test r15, r15
	je .L1c86eb
	mov r12, qword ptr [r15 + 8]
	and qword ptr [r13], 0
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L1c86ca
	mov rdi, r12
	mov eax, GAME_CODE_1087990
	call rax
.L1c86ca:
	mov qword ptr [r15 + 8], 0
	mov rdi, r15
	mov rax, qword ptr [r15]
	call qword ptr [rax + 8]
	mov rdi, rbx
	mov esi, r14d
	mov rdx, r15
	xor eax, eax
	call write_log_line
.L1c86eb:
	inc r14
	add r13, 8
	jmp .L1c869c
	.size free_unused_tv_views, . - free_unused_tv_views
.endif

// Finds the menu's record, or a free one, in a game table.
.ifndef FROM_C_find_tv_record
	.section .text.find_tv_record,"ax",@progbits
	.globl find_tv_record
	.type find_tv_record,@function
find_tv_record:
	mov eax, dword ptr [GAME_C31593C]
	cmp eax, 10
	jne .L1c8763
	mov ecx, GAME_C315940
	xor edx, edx
	xor esi, esi
	xor r8d, r8d
.L1c870c:
	cmp rsi, 1440
	je .L1c8766
	mov r9d, dword ptr [rcx + rsi]
	lea rax, [rcx + rsi]
	cmp r9d, 1279610708
	je .L1c8771
	test r8, r8
	jne .L1c874b
	cmp dword ptr [rax], 0
	jne .L1c8748
	cmp word ptr [rcx + rsi + 4], -1
	jne .L1c8748
	cmp word ptr [rcx + rsi + 117], 0
	jne .L1c8748
	cmp qword ptr [rcx + rsi + 72], 0
	je .L1c8754
.L1c8748:
	xor r8d, r8d
.L1c874b:
	add rsi, 144
	jmp .L1c870c
.L1c8754:
	cmp qword ptr [rcx + rsi + 88], 0
	cmovne rax, rdx
	mov r8, rax
	jmp .L1c874b
.L1c8763:
	xor eax, eax
	ret
.L1c8766:
	xor eax, eax
	test edi, edi
	cmove r8, rax
	mov rax, r8
.L1c8771:
	ret
	.size find_tv_record, . - find_tv_record
.endif

// Returns the game's movie entry with an id.
.ifndef FROM_C_find_movie_entry_by_id
	.section .text.find_movie_entry_by_id,"ax",@progbits
	.globl find_movie_entry_by_id
	.type find_movie_entry_by_id,@function
find_movie_entry_by_id:
	mov eax, dword ptr [GAME_D14CEE0]
	test edi, edi
	je .L1c87ae
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	cmp eax, 64
	push 64
	pop rcx
	cmovl ecx, eax
	mov eax, GAME_D12AB48
	inc rcx
.L1c8798:
	dec rcx
	je .L1c87ae
	mov edx, dword ptr [rax + 3600]
	add rax, 2376
	cmp edx, edi
	jne .L1c8798
	ret
.L1c87ae:
	xor eax, eax
	ret
	.size find_movie_entry_by_id, . - find_movie_entry_by_id
.endif

// Replaces the movie audio buffer with the menu's TV sound.
.ifndef FROM_C_fill_tv_audio_frames
	.section .text.fill_tv_audio_frames,"ax",@progbits
	.globl fill_tv_audio_frames
	.type fill_tv_audio_frames,@function
fill_tv_audio_frames:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1032
	mov eax, GAME_CODE_3A67210
	mov rbx, rdi
	call rax
	mov r12, qword ptr [rip + movie_audio_context]
	mov r13, qword ptr [rip + television_long_302840]
	mov r15, qword ptr [GAME_E142B98]
	mov r14, rax
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L1c8812
	mov r15, qword ptr [r15 + 40]
	jmp .L1c8815
.L1c8812:
	xor r15d, r15d
.L1c8815:
	test r14b, r14b
	setne al
	test r12, r12
	setne cl
	and cl, al
	test r13, r13
	setne al
	and al, cl
	cmp al, 1
	jne .L1c8971
	mov rax, qword ptr [rbx + 72]
	cmp rax, r13
	jne .L1c8971
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L1c8971
	mov eax, dword ptr [r12 + 4096]
	cmp eax, 1397577300
	jne .L1c88cf
	mov eax, dword ptr [r12 + 4160]
	mov ecx, dword ptr [r12 + 4156]
	mov edx, dword ptr [r12 + 52]
	cmp eax, dword ptr [rip + television_int_302850]
	je .L1c8884
	mov edx, ecx
	mov dword ptr [rip + television_int_302850], eax
.L1c8884:
	mov eax, ecx
	mov esi, 256
	sub eax, edx
	cmp eax, 131073
	cmovae edx, ecx
	sub ecx, edx
	mov eax, ecx
	shr eax, 2
	cmp eax, esi
	cmovae eax, esi
	xor edi, edi
	lea esi, [4*rax]
.L1c88aa:
	cmp rsi, rdi
	je .L1c88df
	lea r8d, [rdx + rdi]
	and r8d, 131071
	mov r8b, byte ptr [r12 + r8 + 147456]
	mov byte ptr [rbp + rdi - 1072], r8b
	inc rdi
	jmp .L1c88aa
.L1c88cf:
	lock
	or dword ptr [rsp - 64], 0
	mov eax, dword ptr [rip + television_int_302848]
	xor eax, eax
	jmp .L1c88f5
.L1c88df:
	add esi, edx
	mov dword ptr [r12 + 52], esi
	lock
	add dword ptr [rip + television_int_302848], eax
	cmp ecx, 1023
	ja .L1c88fc
.L1c88f5:
	lock
	inc dword ptr [rip + television_int_30284c]
.L1c88fc:
	add eax, eax
.L1c88fe:
	cmp rax, 512
	je .L1c8914
	and word ptr [rbp + 2*rax - 1072], 0
	inc rax
	jmp .L1c88fe
.L1c8914:
	vmovss xmm0, dword ptr [rip + int_240014]
	xor eax, eax
	xor ecx, ecx
.L1c8920:
	cmp rcx, 4
	je .L1c8971
	movzx edx, word ptr [rbx + 2*rcx + 8]
	cmp rdx, 65535
	je .L1c896c
	mov esi, eax
	shl edx, 10
	xor edi, edi
	and esi, 1
	add rdx, r15
	lea rsi, [rbp + 2*rsi - 1072]
.L1c8949:
	cmp rdi, 256
	je .L1c896a
	movsx r8d, word ptr [rsi + 4*rdi]
	vcvtsi2ss xmm1, xmm15, r8d
	vmulss xmm1, xmm1, xmm0
	vmovss dword ptr [rdx + 4*rdi], xmm1
	inc rdi
	jmp .L1c8949
.L1c896a:
	inc eax
.L1c896c:
	inc rcx
	jmp .L1c8920
.L1c8971:
	mov rax, r14
	add rsp, 1032
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size fill_tv_audio_frames, . - fill_tv_audio_frames
.endif
