// The exact code of loader/airplay_or_streams.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Starts the airplay receiver thread when kernel memory copies are available.
.ifndef FROM_C_start_airplay_receiver
	.section .text.start_airplay_receiver,"ax",@progbits
	.globl start_airplay_receiver
	.type start_airplay_receiver,@function
start_airplay_receiver:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L1cf83
	push rbp
	mov rbp, rsp
	mov edi, dword ptr [rip + pid]
	lea rsi, [rip + copy_game_memory_direct]
	.byte 0x67,0xe8,0x00,0x14,0x0d,0x00
	test eax, eax
	lea rax, [rip + aStarted]
	lea rsi, [rip + aThreadNotStart]
	lea rdi, [rip + aAirplayReceive]
	cmove rsi, rax
	xor eax, eax
	pop rbp
	jmp log_printf
.L1cf83:
	lea rdi, [rip + aAirplayNotStar]
	jmp log_line
	int3
	.size start_airplay_receiver, . - start_airplay_receiver
.endif

// Unsure: shuts a socket, joins its thread and frees two buffers.
.ifndef FROM_C_stop_airplay_receiver
	.section .text.stop_airplay_receiver,"ax",@progbits
	.globl stop_airplay_receiver
	.type stop_airplay_receiver,@function
stop_airplay_receiver:
	cmp dword ptr [rip + web_render_thread_state], 0
	je .L259b2
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov dword ptr [rip + is_web_render_running], 0
	mov edi, dword ptr [rip + web_render_socket]
	test edi, edi
	js .L2596e
	mov esi, 2
	call qword ptr [rip + shutdown_ptr]
.L2596e:
	mov rdi, qword ptr [rip + newthread]
	xor esi, esi
	call qword ptr [rip + pthread_join_ptr]
	mov dword ptr [rip + web_render_thread_state], 0
	mov rbx, qword ptr [rip + free_ptr]
	mov rdi, qword ptr [rip + data_3554208]
	call rbx
	mov rdi, qword ptr [rip + data_3554210]
	call rbx
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rip + data_3554208], xmm0
	add rsp, 8
	pop rbx
	pop rbp
.L259b2:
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
	.size stop_airplay_receiver, . - stop_airplay_receiver
.endif

// Starts the airplay receiver thread when kernel memory copies are available.
.ifndef FROM_C_start_airplay_receiver_89b00
	.section .text.start_airplay_receiver_89b00,"ax",@progbits
	.globl start_airplay_receiver_89b00
	.type start_airplay_receiver_89b00,@function
start_airplay_receiver_89b00:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L89b43
	push rbp
	mov rbp, rsp
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [rip + copy_game_memory_direct_944a0]
	.byte 0x67,0xe8,0x40,0x48,0x06,0x00
	test eax, eax
	lea rax, [rip + aStarted]
	lea rsi, [rip + aThreadNotStart]
	lea rdi, [rip + aAirplayReceive]
	cmove rsi, rax
	xor eax, eax
	pop rbp
	jmp log_printf_7eef0
.L89b43:
	lea rdi, [rip + aAirplayNotStar]
	jmp log_line_7ede0
	int3
	.size start_airplay_receiver_89b00, . - start_airplay_receiver_89b00
.endif

// Unsure: shuts a socket, joins its thread and frees two buffers.
.ifndef FROM_C_stop_airplay_receiver_92500
	.section .text.stop_airplay_receiver_92500,"ax",@progbits
	.globl stop_airplay_receiver_92500
	.type stop_airplay_receiver_92500,@function
stop_airplay_receiver_92500:
	cmp dword ptr [rip + web_render_thread_state_v1003], 0
	je .L92572
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov dword ptr [rip + is_web_render_running_v1003], 0
	mov edi, dword ptr [rip + web_render_socket_v1003]
	test edi, edi
	js .L9252e
	mov esi, 2
	call qword ptr [rip + shutdown_ptr]
.L9252e:
	mov rdi, qword ptr [rip + long_35e7578]
	xor esi, esi
	call qword ptr [rip + pthread_join_ptr]
	mov dword ptr [rip + web_render_thread_state_v1003], 0
	mov rbx, qword ptr [rip + free_ptr]
	mov rdi, qword ptr [rip + data_35e75b8]
	call rbx
	mov rdi, qword ptr [rip + data_35e75c0]
	call rbx
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rip + data_35e75b8], xmm0
	add rsp, 8
	pop rbx
	pop rbp
.L92572:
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
	.size stop_airplay_receiver_92500, . - stop_airplay_receiver_92500
.endif

// Starts the AirPlay and music helper thread for the game process.
.ifndef FROM_C_start_media_helper_thread
	.section .text.start_media_helper_thread,"ax",@progbits
	.globl start_media_helper_thread
	.type start_media_helper_thread,@function
start_media_helper_thread:
	xor eax, eax
	cmp dword ptr [rip + media_helper_owner], 0
	je .Lee36c
	ret
.Lee36c:
	push rbp
	mov rbp, rsp
	mov dword ptr [rip + media_helper_game_pid], edi
	mov qword ptr [rip + game_memory_read_function], rsi
	xor eax, eax
	lea rdi, [rip + airplay_or_streams_long_5305d38]
	lea rdx, [rip + media_helper_thread]
	xor esi, esi
	xor ecx, ecx
	xchg dword ptr [rip + is_media_helper_stopping], eax
	call qword ptr [rip + pthread_create_ptr]
	mov ecx, eax
	xor eax, eax
	xor edx, edx
	test ecx, ecx
	setne al
	sete dl
	neg eax
	mov dword ptr [rip + media_helper_owner], edx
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
	.size start_media_helper_thread, . - start_media_helper_thread
.endif

// Runs self tests and starts AirPlay, the player, the folder station and the game mailbox.
.ifndef FROM_C_media_helper_thread
	.section .text.media_helper_thread,"ax",@progbits
	.globl media_helper_thread
	.type media_helper_thread,@function
media_helper_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 616
	lea rdi, [rip + text_a8dc34]
	call write_airplay_log
	mov r14d, dword ptr [rip + media_helper_game_pid]
	lea rdi, [rip + airplay_or_streams_data_a8c064]
	lea rsi, [rip + aMp3]
	mov dword ptr [rbp - 144], 8570209
	mov word ptr [rbp - 144], 25185
	mov ebx, 8570209
	mov byte ptr [rbp - 142], 0
	.byte 0x67,0xe8,0xe6,0x55,0xf8,0xff
	mov r15b, 1
	test eax, eax
	jne .Lee43d
	lea rdi, [rip + airplay_or_streams_data_aab852]
	lea rsi, [rip + aMp3]
	.byte 0x67,0xe8,0xcb,0x55,0xf8,0xff
	test eax, eax
	je .Lef179
.Lee43d:
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + aTitleTU00e9XAr]
	lea rdx, [rbp - 640]
	lea rcx, [rbp - 384]
	mov esi, 39
	vmovups ymmword ptr [rbp - 640], ymm0
	vmovups ymmword ptr [rbp - 544], ymm0
	vmovups ymmword ptr [rbp - 576], ymm0
	vmovups ymmword ptr [rbp - 608], ymm0
	mov byte ptr [rbp - 640], 102
	vmovups ymmword ptr [rbp - 288], ymm0
	vmovups ymmword ptr [rbp - 320], ymm0
	vmovups ymmword ptr [rbp - 352], ymm0
	vmovups ymmword ptr [rbp - 384], ymm0
	vzeroupper
	call parse_song_info_json
	lea rax, [rip + aFailed]
	lea r9, [rip + aOk]
	test r15b, 1
	lea rdi, [rip + aAirplayRxSInTh]
	lea rsi, [rip + a04]
	mov edx, r14d
	mov ecx, 9045
	mov r8d, 19968
	cmovne r9, rax
	cmp ebx, 8570209
	cmovne r9, rax
	cmp byte ptr [rbp - 384], 0
	cmovne r9, rax
	cmp dword ptr [rbp - 640], 11125588
	cmovne r9, rax
	xor eax, eax
	call write_airplay_logf
	mov edi, 2
	mov esi, 1
	xor edx, edx
	call qword ptr [rip + socket_ptr]
	mov dword ptr [rbp - 384], 1
	test eax, eax
	js .Lee58c
	lea rcx, [rbp - 384]
	mov edi, eax
	mov esi, 65535
	mov edx, 4
	mov r8d, 4
	mov r13d, eax
	call qword ptr [rip + setsockopt_ptr]
	vmovups xmm0, xmmword ptr [rip + airplay_or_streams_block_ab7b20]
	lea rsi, [rbp - 640]
	mov edi, r13d
	mov edx, 16
	vmovaps xmmword ptr [rbp - 640], xmm0
	call qword ptr [rip + bind_ptr]
	test eax, eax
	jne .Lee583
	mov edi, r13d
	mov esi, 2
	call qword ptr [rip + listen_ptr]
	test eax, eax
	je .Lee59e
.Lee583:
	mov edi, r13d
	call qword ptr [rip + close_ptr]
.Lee58c:
	lea rdi, [rip + aPort9045BusyTh]
	call write_airplay_log
	mov r13d, 4294967295
.Lee59e:
	mov rbx, qword ptr [rip + pthread_mutex_init_ptr]
	lea rdi, [rip + media_audio_lock]
	xor esi, esi
	call rbx
	lea rdi, [rip + data_5305d48]
	xor esi, esi
	call rbx
	vmovups ymm0, ymmword ptr [rip + airplay_or_streams_pointer_a3a620]
	vmovups ymm2, ymmword ptr [rip + airplay_or_streams_pointer_a3a600]
	vmovups ymm1, ymmword ptr [rip + airplay_or_streams_pointer_a3a5e0]
	mov rax, qword ptr [rip + airplay_or_streams_pointer_a3a640]
	lea rdi, [rip + data_5305d50]
	xor esi, esi
	mov qword ptr [rbp - 288], rax
	vmovups ymmword ptr [rbp - 320], ymm0
	vmovups ymmword ptr [rbp - 352], ymm2
	vmovups ymmword ptr [rbp - 384], ymm1
	vzeroupper
	call rbx
	vxorps xmm0, xmm0, xmm0
	lea rax, [rip + airplay_or_streams_data_5305dd0]
	lea rdi, [rbp - 384]
	vmovups ymmword ptr [rip + airplay_ring_positions], ymm0
	vmovups ymmword ptr [rip + airplay_ring_state], ymm0
	vmovups ymmword ptr [rip + airplay_output_stats], ymm0
	vmovaps xmm0, xmmword ptr [rip + airplay_or_streams_block_ab7090]
	mov qword ptr [rip + data_5305d58], rax
	movabs rax, 4680838702744731648
	vmovups xmmword ptr [rip + data_5305d60], xmm0
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rip + data_5305d88], 0
	vmovups xmmword ptr [rip + data_5305d78], xmm0
	mov qword ptr [rip + data_5305d98], rax
	vzeroupper
	.byte 0x67,0xe8,0x68,0x6b,0x00,0x00
	test eax, eax
	lea r14, [rip + aReady]
	lea rsi, [rip + aNotStarted]
	mov ebx, eax
	lea rdi, [rip + aAirplaySpeaker]
	mov edx, eax
	cmove rsi, r14
	xor eax, eax
	call write_airplay_logf
	test ebx, ebx
	je .Lee6ca
	cmp ebx, -3
	jne .Lee6ef
	lea rdi, [rip + aPort5000BusyAn]
	call write_airplay_log
	test r13d, r13d
	js .Lef13f
	mov edi, r13d
	call qword ptr [rip + close_ptr]
	jmp .Lef13f
.Lee6ca:
	lea rdx, [rip + airplay_output_thread]
	lea rdi, [rbp - 192]
	xor esi, esi
	xor ecx, ecx
	mov dword ptr [rbp - 52], ebx
	call qword ptr [rip + pthread_create_ptr]
	test eax, eax
	sete al
	mov dword ptr [rbp - 48], eax
	jmp .Lee6f9
.Lee6ef:
	mov dword ptr [rbp - 52], ebx
	mov dword ptr [rbp - 48], 0
.Lee6f9:
	mov r15, qword ptr [rip + pthread_create_ptr]
	lea rdx, [rip + game_mailbox_thread]
	lea rdi, [rbp - 184]
	xor esi, esi
	xor ecx, ecx
	call r15
	lea rdx, [rip + folder_station_thread]
	lea rdi, [rbp - 176]
	xor esi, esi
	xor ecx, ecx
	call r15
	lea rbx, [rip + aThreadNotStart]
	test eax, eax
	mov dword ptr [rbp - 72], eax
	lea rdi, [rip + aMusicFolderSta]
	mov rsi, rbx
	cmove rsi, r14
	xor eax, eax
	call write_airplay_logf
	lea rdx, [rip + music_player_thread]
	lea rdi, [rbp - 168]
	xor esi, esi
	xor ecx, ecx
	call r15
	test eax, eax
	mov dword ptr [rbp - 68], eax
	lea rdi, [rip + aPlayerLeonidaP]
	cmove rbx, r14
	xor eax, eax
	mov rsi, rbx
	call write_airplay_logf
	mov eax, dword ptr [rip + is_media_helper_stopping]
	mov r15d, 4294967295
	test eax, eax
	je .Lee7bb
.Lee78a:
	cmp dword ptr [rbp - 52], 0
	je .Lef0ec
	cmp byte ptr [rbp - 48], 0
	je .Lef0fc
.Lee79e:
	mov rdi, qword ptr [rbp - 192]
	xor esi, esi
	call qword ptr [rip + pthread_join_ptr]
	test r15d, r15d
	jns .Lef101
	jmp .Lef10a
.Lee7bb:
	mov r14, qword ptr [rip + pthread_mutex_unlock_ptr]
	mov r12d, 4294967295
	xor ebx, ebx
	mov dword ptr [rbp - 44], r13d
	jmp .Lee819
.Lee7d0:
	mov ecx, dword ptr [rip + is_airplay_track_active]
	mov r12d, 4294967295
.Lee7dc:
	cdqe
	lea rcx, [rip + airplay_or_streams_data_a3a650]
	mov r15, qword ptr [rcx + 8*rax]
	mov rdi, r15
	.byte 0x67,0xe8,0x3e,0x89,0x00,0x00
	mov edx, eax
	lea rdi, [rip + aAirplaySD]
	mov rsi, r15
	xor eax, eax
	call write_airplay_logf
.Lee805:
	mov r15d, r12d
.Lee808:
	mov eax, dword ptr [rip + is_media_helper_stopping]
	mov r12d, r15d
	test eax, eax
	jne .Lee78a
.Lee819:
	mov esi, r12d
	lea rdi, [rbp - 96]
	mov edx, 50
	mov dword ptr [rbp - 96], r13d
	mov dword ptr [rbp - 92], 1
	mov dword ptr [rbp - 88], r12d
	mov dword ptr [rbp - 84], 1
	sar esi, 31
	add esi, 2
	call qword ptr [rip + poll_ptr]
	test eax, eax
	jle .Leefe0
	test byte ptr [rbp - 90], 1
	je .Lee9b0
	mov edi, r13d
	lea rsi, [rbp - 640]
	lea rdx, [rbp - 144]
	mov dword ptr [rbp - 144], 16
	call qword ptr [rip + accept_ptr]
	mov dword ptr [rbp - 256], 1
	test eax, eax
	js .Lee9b0
	mov r15d, eax
	test r12d, r12d
	js .Lee940
	lea rdi, [rip + aClientReplaced]
	call write_airplay_log
	mov edi, r12d
	call qword ptr [rip + close_ptr]
	xor eax, eax
	xchg dword ptr [rip + is_airplay_streaming], eax
	lea rbx, [rip + media_audio_lock]
	mov rdi, rbx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	vmovups ymmword ptr [rip + media_track_text_k], ymm0
	vmovups ymmword ptr [rip + media_track_title], ymm0
	vmovups ymmword ptr [rip + media_track_text_a], ymm0
	vmovups ymmword ptr [rip + media_track_text_b], ymm0
	vmovups ymmword ptr [rip + media_track_text_c], ymm0
	vmovups ymmword ptr [rip + media_track_artist], ymm0
	vmovups ymmword ptr [rip + media_track_text_e], ymm0
	vmovups ymmword ptr [rip + media_track_text_f], ymm0
	vmovups ymmword ptr [rip + media_track_text_g], ymm0
	vmovups ymmword ptr [rip + airplay_sender_name], ymm0
	vmovups ymmword ptr [rip + media_track_text_i], ymm0
	vmovups ymmword ptr [rip + media_track_text_j], ymm0
	vmovups ymmword ptr [rip + data_53b0194], ymm0
	inc dword ptr [rip + media_track_change_count]
	vzeroupper
	call r14
.Lee940:
	xor eax, eax
	cmp dword ptr [rbp - 636], 16777343
	mov edi, r15d
	mov esi, 6
	mov edx, 1
	lea rcx, [rbp - 256]
	mov r8d, 4
	mov dword ptr [rip + media_helper_state], 1
	sete al
	mov dword ptr [rip + is_media_peer_local], eax
	call qword ptr [rip + setsockopt_ptr]
	cmp dword ptr [rip + is_media_peer_local], 0
	jne .Lee9a5
	mov edi, dword ptr [rbp - 636]
	call qword ptr [rip + __inet_ntoa_ptr]
	mov rsi, rax
	lea rdi, [rip + aClientSConnect]
	xor eax, eax
	call write_airplay_logf
.Lee9a5:
	xor ebx, ebx
	jmp .Lee808
	.byte 0x0f,0x1f,0x40,0x00
.Lee9b0:
	lea rax, [rip + media_receive_buffer]
	test r12d, r12d
	js .Leefb8
	test byte ptr [rbp - 82], 25
	je .Lee9fe
	mov edx, 131096
	lea rsi, [rax + rbx]
	mov edi, r12d
	xor ecx, ecx
	sub rdx, rbx
	call qword ptr [rip + recv_ptr]
	test rax, rax
	jle .Leeedf
	add rbx, rax
	cmp rbx, 12
	jae .Leea15
	lea rdi, [rip + media_receive_buffer]
	mov rsi, rdi
	jmp .Leefca
.Lee9fe:
	xor eax, eax
	xchg dword ptr [rip + pending_media_command], eax
	xor ecx, ecx
	test eax, eax
	jne .Lef02e
	jmp .Lee805
.Leea15:
	xor r13d, r13d
	lea rdi, [rip + media_receive_buffer]
	mov qword ptr [rbp - 152], rax
	mov qword ptr [rbp - 160], rbx
	jmp .Leea5c
	nop
.Leea30:
	lea rdi, [rip + media_audio_lock]
	call r14
.Leea3a:
	mov rcx, qword ptr [rbp - 64]
.Leea3e:
	lea rdi, [rip + media_receive_buffer]
.Leea45:
	mov rbx, qword ptr [rbp - 160]
	add r13, rcx
	sub rbx, r13
	cmp rbx, 11
	jbe .Leefc0
.Leea5c:
	mov r15d, dword ptr [r13 + rdi + 8]
	mov rcx, r13
	lea rsi, [rdi + r13]
	mov r13d, 0
	lea rax, [r15 + 12]
	cmp rbx, rax
	cmovae r13, rax
	cmp dword ptr [rcx + rdi], 827347788
	jne .Leeecb
	cmp r15d, 65537
	jae .Leeecb
	cmp rbx, rax
	jb .Leefc6
	movzx eax, byte ptr [rsi + 4]
	lea rbx, [rsi + 12]
	cmp eax, 3
	je .Leebf0
	cmp eax, 2
	je .Leeb00
	cmp eax, 1
	jne .Leec30
	test r15b, 3
	jne .Leea45
	cmp dword ptr [rip + media_helper_state], 0
	je .Leea45
	mov eax, dword ptr [rip + is_airplay_track_active]
	test eax, eax
	jne .Leea45
	mov eax, r15d
	mov rdi, rbx
	mov esi, r15d
	mov rbx, rcx
	shr eax, 2
	lock
	add dword ptr [rip + airplay_frames_received], eax
	call write_game_audio_ring
	jmp .Leec5f
	.byte 0x0f,0x1f,0x40,0x00
.Leeb00:
	vxorps xmm0, xmm0, xmm0
	add r15, rbx
	xor r14d, r14d
	mov qword ptr [rbp - 64], rcx
	vmovups ymmword ptr [rbp - 128], ymm0
	vmovups ymmword ptr [rbp - 240], ymm0
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 256], ymm0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Leeb30:
	mov rdx, r15
	mov rdi, rbx
	mov esi, 10
	sub rdx, rbx
	vzeroupper
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	mov qword ptr [rbp + 8*r14 - 144], rbx
	cmove rax, r15
	mov rcx, rax
	sub rcx, rbx
	mov qword ptr [rbp + 8*r14 - 256], rcx
	cmp r14, 4
	ja .Leeb78
	inc rax
	inc r14
	mov rbx, rax
	cmp rax, r15
	jbe .Leeb30
.Leeb78:
	mov r15, qword ptr [rbp - 256]
	mov rbx, qword ptr [rbp - 144]
	lea rdi, [rip + media_audio_lock]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	lea rdi, [rbp - 640]
	lea rsi, [rip + media_track_title]
	call qword ptr [rip + strcpy_ptr]
	test rbx, rbx
	lea rax, [rip + byte_a816a4]
	cmove rbx, rax
	cmp r15, 128
	jb .Leec6a
	mov eax, 128
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Leebd0:
	cmp rax, 1
	je .Leec67
	cmp byte ptr [rbx + rax - 1], -64
	lea r15, [rax - 1]
	mov rax, r15
	jl .Leebd0
	.byte 0xe9,0x7d,0x00,0x00,0x00
	nop dword ptr [rax]
.Leebf0:
	cmp r15d, 256
	jb .Leedfc
	mov eax, 267
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Leec10:
	cmp rax, 12
	je .Leedf9
	cmp byte ptr [rsi + rax], -64
	lea r15, [rax - 1]
	mov rax, r15
	jl .Leec10
	add r15, -11
	jmp .Leedfc
.Leec30:
	cmp al, 127
	jne .Leea45
	cmp dword ptr [rip + is_media_peer_local], 0
	je .Leea45
	lea rdi, [rip + aQuitAskedByANe]
	mov rbx, rcx
	call write_airplay_log
	mov eax, 1
	xchg dword ptr [rip + is_media_helper_stopping], eax
.Leec5f:
	mov rcx, rbx
	jmp .Leea3e
.Leec67:
	xor r15d, r15d
.Leec6a:
	lea r14, [rip + media_track_title]
	mov rsi, rbx
	mov rdx, r15
	mov rdi, r14
	call qword ptr [rip + memcpy_ptr]
	mov rsi, qword ptr [rbp - 136]
	mov byte ptr [r15 + r14], 0
	mov r15, r14
	mov rbx, qword ptr [rbp - 248]
	mov r14, qword ptr [rip + pthread_mutex_unlock_ptr]
	lea rax, [rip + byte_a816a4]
	test rsi, rsi
	cmove rsi, rax
	cmp rbx, 128
	jb .Leecd8
	mov eax, 128
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Leecc0:
	cmp rax, 1
	je .Leecd6
	cmp byte ptr [rsi + rax - 1], -64
	lea rbx, [rax - 1]
	mov rax, rbx
	jl .Leecc0
	jmp .Leecd8
.Leecd6:
	xor ebx, ebx
.Leecd8:
	lea rdi, [rip + media_track_artist]
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	mov rdi, qword ptr [rbp - 120]
	movabs rax, 34171075293048915
	mov byte ptr [rbx + r15 + 128], 0
	xor ebx, ebx
	mov qword ptr [rip + airplay_sender_name], rax
	mov eax, 0
	test rdi, rdi
	je .Leed1f
	xor esi, esi
	mov edx, 10
	call qword ptr [rip + strtoul_ptr]
.Leed1f:
	mov rdi, qword ptr [rbp - 112]
	mov dword ptr [rip + media_track_progress], eax
	test rdi, rdi
	je .Leed3e
	xor esi, esi
	mov edx, 10
	call qword ptr [rip + strtoul_ptr]
	mov rbx, rax
.Leed3e:
	mov rcx, qword ptr [rbp - 104]
	xor eax, eax
	mov dword ptr [rip + data_53b01ac], ebx
	test rcx, rcx
	je .Leed61
	cmp qword ptr [rbp - 216], 0
	je .Leed61
	xor eax, eax
	cmp byte ptr [rcx], 49
	sete al
.Leed61:
	mov edi, 4
	lea rsi, [rbp - 208]
	mov dword ptr [rip + has_media_track_info], eax
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 208], 1000
	lea rdi, [rbp - 640]
	mov rsi, r15
	mulx rcx, rcx, qword ptr [rbp - 200]
	shr rcx, 18
	add rcx, rax
	mov qword ptr [rip + media_progress_updated_at], rcx
	inc dword ptr [rip + media_track_change_count]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Leea30
	cmp dword ptr [rip + has_media_track_info], 0
	lea rcx, [rip + aPlaying]
	lea rax, [rip + aPaused_0]
	lea rdi, [rip + aNowPlayingSSS]
	lea rsi, [rip + media_track_artist]
	mov rdx, r15
	cmove rcx, rax
	xor eax, eax
	call write_airplay_logf
	jmp .Leea30
.Leedf9:
	xor r15d, r15d
.Leedfc:
	lea r14, [rbp - 640]
	mov rsi, rbx
	mov rdx, r15
	mov qword ptr [rbp - 64], rcx
	mov rdi, r14
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbp + r15 - 640], 0
	mov r15, qword ptr [rip + strstr_ptr]
	mov rdi, r14
	lea rsi, [rip + aRate48000]
	call r15
	xor ebx, ebx
	test rax, rax
	je .Leee61
	mov rdi, r14
	lea rsi, [rip + aChannels2]
	call r15
	test rax, rax
	je .Leee61
	mov rdi, r14
	lea rsi, [rip + aFormatS16le]
	call r15
	xor ebx, ebx
	test rax, rax
	setne bl
.Leee61:
	mov rax, r14
	mov r14, qword ptr [rip + pthread_mutex_unlock_ptr]
	mov dword ptr [rip + media_helper_state], ebx
	jmp .Leee86
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Leee80:
	mov byte ptr [rax], 32
.Leee83:
	inc rax
.Leee86:
	movzx ecx, byte ptr [rax]
	cmp ecx, 10
	je .Leee80
	test ecx, ecx
	jne .Leee83
	test ebx, ebx
	lea rdx, [rip + byte_a816a4]
	lea rax, [rip + aUnsupportedFor]
	lea rdi, [rip + aHelloSS]
	lea rsi, [rbp - 640]
	cmove rdx, rax
	xor eax, eax
	call write_airplay_logf
	mov eax, 1
	xchg dword ptr [rip + is_airplay_streaming], eax
	jmp .Leea3a
.Leeecb:
	mov rdx, rbx
	call qword ptr [rip + memmove_ptr]
	mov r13d, dword ptr [rbp - 44]
	mov rax, qword ptr [rbp - 152]
.Leeedf:
	cmp dword ptr [rip + is_media_peer_local], 0
	jne .Leef1c
	lea rsi, [rip + aClosed]
	test rax, rax
	je .Leef0e
	lea rsi, [rip + aBadFrameHeader]
	jns .Leef0e
	call qword ptr [rip + __error_ptr]
	mov edi, dword ptr [rax]
	call qword ptr [rip + strerror_ptr]
	mov rsi, rax
.Leef0e:
	lea rdi, [rip + aClientDisconne]
	xor eax, eax
	call write_airplay_logf
.Leef1c:
	mov edi, r12d
	call qword ptr [rip + close_ptr]
	xor eax, eax
	xchg dword ptr [rip + is_airplay_streaming], eax
	lea r15, [rip + media_audio_lock]
	mov rdi, r15
	call qword ptr [rip + pthread_mutex_lock_ptr]
	vxorps xmm0, xmm0, xmm0
	mov rdi, r15
	vmovups ymmword ptr [rip + media_track_text_k], ymm0
	vmovups ymmword ptr [rip + media_track_title], ymm0
	vmovups ymmword ptr [rip + media_track_text_a], ymm0
	vmovups ymmword ptr [rip + media_track_text_b], ymm0
	vmovups ymmword ptr [rip + media_track_text_c], ymm0
	vmovups ymmword ptr [rip + media_track_artist], ymm0
	vmovups ymmword ptr [rip + media_track_text_e], ymm0
	vmovups ymmword ptr [rip + media_track_text_f], ymm0
	vmovups ymmword ptr [rip + media_track_text_g], ymm0
	vmovups ymmword ptr [rip + airplay_sender_name], ymm0
	vmovups ymmword ptr [rip + media_track_text_i], ymm0
	vmovups ymmword ptr [rip + media_track_text_j], ymm0
	vmovups ymmword ptr [rip + data_53b0194], ymm0
	inc dword ptr [rip + media_track_change_count]
	vzeroupper
	call r14
.Leefb8:
	mov r12d, 4294967295
	jmp .Leefe0
.Leefc0:
	add r13, rdi
	mov rsi, r13
.Leefc6:
	mov r13d, dword ptr [rbp - 44]
.Leefca:
	mov rdx, rbx
	call qword ptr [rip + memmove_ptr]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Leefe0:
	xor eax, eax
	xchg dword ptr [rip + pending_media_command], eax
	test eax, eax
	sete cl
	test r12d, r12d
	setns dl
	or dl, cl
	jne .Lef020
	mov ecx, dword ptr [rip + has_music_skip_request]
	test ecx, ecx
	je .Lee7d0
	xchg dword ptr [rip + pending_station_command], eax
	mov r15d, 4294967295
	jmp .Lee808
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lef020:
	mov ecx, r12d
	shr ecx, 31
	test eax, eax
	je .Lee805
.Lef02e:
	mov edx, dword ptr [rip + is_airplay_track_active]
	not cl
	test edx, edx
	sete dl
	test cl, dl
	je .Lee7dc
	test r12d, r12d
	js .Lef0e1
	vmovups xmm0, xmmword ptr [rip + airplay_or_streams_data_348020c]
	vmovaps xmm1, xmmword ptr [rip + airplay_or_streams_block_3480200]
	cdqe
	lea rcx, [rip + data_a3a680]
	mov r14, rbx
	mov rbx, qword ptr [rcx + 8*rax]
	mov rdi, rbx
	vmovups xmmword ptr [rbp - 628], xmm0
	vmovaps xmmword ptr [rbp - 640], xmm1
	call qword ptr [rip + strlen_ptr]
	mov r15, rax
	lea rdi, [rbp - 628]
	mov rsi, rbx
	mov edx, r15d
	mov dword ptr [rbp - 632], r15d
	call qword ptr [rip + memcpy_ptr]
	add r15d, 12
	mov edi, r12d
	lea rsi, [rbp - 640]
	mov ecx, 131072
	mov rdx, r15
	call qword ptr [rip + send_ptr]
	mov rdx, rax
	lea rdi, [rip + aCommandSSentZd]
	mov rsi, rbx
	xor eax, eax
	call write_airplay_logf
	mov rbx, r14
	mov r14, qword ptr [rip + pthread_mutex_unlock_ptr]
	jmp .Lee805
.Lef0e1:
	mov r15d, 4294967295
	jmp .Lee808
.Lef0ec:
	.byte 0x67,0xe8,0xbe,0x7f,0x00,0x00
	cmp byte ptr [rbp - 48], 0
	jne .Lee79e
.Lef0fc:
	test r15d, r15d
	js .Lef10a
.Lef101:
	mov edi, r15d
	call qword ptr [rip + close_ptr]
.Lef10a:
	test r13d, r13d
	js .Lef118
	mov edi, r13d
	call qword ptr [rip + close_ptr]
.Lef118:
	mov rdi, qword ptr [rbp - 184]
	xor esi, esi
	call qword ptr [rip + pthread_join_ptr]
	cmp dword ptr [rbp - 72], 0
	je .Lef153
	cmp dword ptr [rbp - 68], 0
	je .Lef168
.Lef133:
	lea rdi, [rip + aStopped]
	call write_airplay_log
.Lef13f:
	xor eax, eax
	add rsp, 616
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lef153:
	mov rdi, qword ptr [rbp - 176]
	xor esi, esi
	call qword ptr [rip + pthread_join_ptr]
	cmp dword ptr [rbp - 68], 0
	jne .Lef133
.Lef168:
	mov rdi, qword ptr [rbp - 168]
	xor esi, esi
	call qword ptr [rip + pthread_join_ptr]
	jmp .Lef133
.Lef179:
	lea rdi, [rip + airplay_or_streams_data_aa54fb]
	lea rsi, [rip + aMp3]
	.byte 0x67,0xe8,0x73,0x48,0xf8,0xff
	test eax, eax
	je .Lee43d
	lea rdi, [rip + airplay_or_streams_data_a9f057]
	lea rsi, [rip + aMp3]
	.byte 0x67,0xe8,0x57,0x48,0xf8,0xff
	test eax, eax
	je .Lee43d
	lea rdi, [rip + aAFlac]
	mov esi, 2
	call is_station_song_name
	test eax, eax
	je .Lee43d
	lea rdi, [rip + aBMp3]
	mov esi, 2
	call is_station_song_name
	test eax, eax
	je .Lee43d
	lea rdi, [rip + aFlac]
	mov esi, 2
	call is_station_song_name
	test eax, eax
	jne .Lee43d
	lea rdi, [rip + aAMp3]
	.byte 0x67,0xe8,0xa7,0x4f,0x02,0x00
	cmp eax, 1
	jne .Lee43d
	lea rdi, [rip + aBCFlac]
	.byte 0x67,0xe8,0x91,0x4f,0x02,0x00
	cmp eax, 2
	jne .Lee43d
	lea rdi, [rip + aXWav]
	.byte 0x67,0xe8,0x7b,0x4f,0x02,0x00
	cmp eax, 3
	jne .Lee43d
	lea rdi, [rip + aYOgg]
	.byte 0x67,0xe8,0x65,0x4f,0x02,0x00
	cmp eax, 4
	jne .Lee43d
	lea rdi, [rip + aZM4a]
	.byte 0x67,0xe8,0x4f,0x4f,0x02,0x00
	test eax, eax
	jne .Lee43d
	lea rdi, [rip + aMp3_5]
	.byte 0x67,0xe8,0x3a,0x4f,0x02,0x00
	test eax, eax
	jne .Lee43d
	lea rdi, [rip + aABOgg]
	xor esi, esi
	.byte 0x67,0xe8,0x73,0xa1,0x02,0x00
	test eax, eax
	je .Lee43d
	lea rdi, [rip + aXMp3]
	xor esi, esi
	.byte 0x67,0xe8,0x5c,0xa1,0x02,0x00
	test eax, eax
	jne .Lee43d
	lea rdi, [rip + aABMp3]
	xor esi, esi
	.byte 0x67,0xe8,0x45,0xa1,0x02,0x00
	test eax, eax
	jne .Lee43d
	lea rdi, [rip + aATxt]
	xor esi, esi
	.byte 0x67,0xe8,0x2e,0xa1,0x02,0x00
	test eax, eax
	jne .Lee43d
	lea rdi, [rip + aMyStation]
	mov esi, 1
	.byte 0x67,0xe8,0x14,0xa1,0x02,0x00
	test eax, eax
	je .Lee43d
	lea rdi, [rip + airplay_or_streams_text_a90868]
	mov esi, 1
	.byte 0x67,0xe8,0xfa,0xa0,0x02,0x00
	test eax, eax
	setne r15b
	jmp .Lee43d
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size media_helper_thread, . - media_helper_thread
.endif

// Signals the media helper to stop and joins it.
.ifndef FROM_C_stop_media_helper_thread
	.section .text.stop_media_helper_thread,"ax",@progbits
	.globl stop_media_helper_thread
	.type stop_media_helper_thread,@function
stop_media_helper_thread:
	cmp dword ptr [rip + media_helper_owner], 0
	je .Lef352
	push rbp
	mov rbp, rsp
	mov eax, 1
	xchg dword ptr [rip + is_media_helper_stopping], eax
	xor esi, esi
	mov rdi, qword ptr [rip + airplay_or_streams_long_5305d38]
	call qword ptr [rip + pthread_join_ptr]
	mov dword ptr [rip + media_helper_owner], 0
	pop rbp
.Lef352:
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
	.size stop_media_helper_thread, . - stop_media_helper_thread
.endif

// Stores the title and artist of the current AirPlay song.
.ifndef FROM_C_set_airplay_track_info
	.section .text.set_airplay_track_info,"ax",@progbits
	.globl set_airplay_track_info
	.type set_airplay_track_info,@function
set_airplay_track_info:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	lea rdi, [rip + media_audio_lock]
	mov r15, rsi
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov rdi, rbx
	lea r14, [rip + byte_a816a4]
	test rbx, rbx
	cmove rbx, r14
	je .Lef926
	call qword ptr [rip + strlen_ptr]
	mov r13, rax
	cmp rax, 128
	jb .Lef929
	mov eax, 128
	nop dword ptr [rax]
.Lef910:
	cmp rax, 1
	je .Lef926
	cmp byte ptr [rbx + rax - 1], -64
	lea r13, [rax - 1]
	mov rax, r13
	jl .Lef910
	jmp .Lef929
.Lef926:
	xor r13d, r13d
.Lef929:
	lea r12, [rip + media_track_title]
	mov rsi, rbx
	mov rdx, r13
	mov rdi, r12
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [r13 + r12], 0
	test r15, r15
	je .Lef98d
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	cmp rax, 128
	jae .Lef960
	mov r13, rax
	jmp .Lef985
.Lef960:
	mov eax, 128
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lef970:
	cmp rax, 1
	je .Lef98a
	cmp byte ptr [r15 + rax - 1], -64
	lea r13, [rax - 1]
	mov rax, r13
	jl .Lef970
.Lef985:
	mov r14, r15
	jmp .Lef990
.Lef98a:
	mov r14, r15
.Lef98d:
	xor r13d, r13d
.Lef990:
	lea rdi, [rip + media_track_artist]
	mov rsi, r14
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	lea rsi, [rbp - 56]
	mov edi, 4
	mov byte ptr [r13 + r12 + 128], 0
	mov dword ptr [rip + has_media_track_info], 1
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 56], 1000
	lea rdi, [rip + media_audio_lock]
	mulx rcx, rcx, qword ptr [rbp - 48]
	shr rcx, 18
	add rcx, rax
	mov qword ptr [rip + media_progress_updated_at], rcx
	inc dword ptr [rip + media_track_change_count]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	lea rdi, [rip + aAirplayNowPlay]
	mov rsi, r14
	mov rdx, rbx
	xor eax, eax
	call write_airplay_logf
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
	int3
	int3
	int3
	int3
	int3
	.size set_airplay_track_info, . - set_airplay_track_info
.endif

// Turns the phone's volume in dB into a gain.
.ifndef FROM_C_set_airplay_volume
	.section .text.set_airplay_volume,"ax",@progbits
	.globl set_airplay_volume
	.type set_airplay_volume,@function
set_airplay_volume:
	vucomiss xmm0, dword ptr [rip + airplay_or_streams_int_aedc7c]
	vxorps xmm1, xmm1, xmm1
	jb .Lefaac
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm2, xmm0
	jbe .Lefaa4
	vmovss xmm3, dword ptr [rip + int_aedad8]
	vmovss xmm4, dword ptr [rip + airplay_or_streams_int_aedbbc]
	vmovss xmm5, dword ptr [rip + int_aedc74]
	vbroadcastss xmm6, dword ptr [rip + airplay_or_streams_int_aee214]
	vmovaps xmm7, xmm0
	vmovaps xmm1, xmm3
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lefa80:
	vmovaps xmm8, xmm3
	vcmpltss xmm9, xmm5, xmm7
	vfmadd231ss xmm8, xmm7, xmm4
	vaddss xmm7, xmm7, xmm3
	vucomiss xmm2, xmm7
	vblendvps xmm8, xmm6, xmm8, xmm9
	vmulss xmm1, xmm8, xmm1
	ja .Lefa80
	jmp .Lefaac
.Lefaa4:
	vmovss xmm1, dword ptr [rip + int_aedad8]
.Lefaac:
	vmovss xmm2, dword ptr [rip + airplay_or_streams_int_aedc7c]
	vmovd eax, xmm1
	xchg dword ptr [rip + airplay_volume], eax
	vucomiss xmm2, xmm0
	jbe .Lefad0
	lea rdi, [rip + aAirplayPhoneVo]
	jmp write_airplay_log
.Lefad0:
	vaddss xmm2, xmm0, dword ptr [rip + airplay_or_streams_int_aedd2c]
	vcvtss2sd xmm0, xmm0, xmm0
	lea rdi, [rip + aAirplayPhoneVo_0]
	vdivss xmm2, xmm2, dword ptr [rip + airplay_or_streams_int_aeda80]
	vcvtss2sd xmm1, xmm1, xmm1
	vaddss xmm2, xmm2, dword ptr [rip + int_aedd28]
	vcvttss2si eax, xmm2
	imul eax, eax, 100
	add eax, 100
	cdqe
	imul rsi, rax, 2021161081
	mov rax, rsi
	sar rsi, 35
	shr rax, 63
	add esi, eax
	mov al, 2
	jmp write_airplay_logf
	int3
	int3
	.size set_airplay_volume, . - set_airplay_volume
.endif

// Stores two progress values of the song with the time.
.ifndef FROM_C_set_airplay_progress
	.section .text.set_airplay_progress,"ax",@progbits
	.globl set_airplay_progress
	.type set_airplay_progress,@function
set_airplay_progress:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	lea r15, [rip + media_audio_lock]
	mov r14d, edi
	mov ebx, esi
	mov rdi, r15
	call qword ptr [rip + pthread_mutex_lock_ptr]
	lea rsi, [rbp - 40]
	mov edi, 4
	mov dword ptr [rip + data_53b01ac], r14d
	mov dword ptr [rip + media_track_progress], ebx
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 40], 1000
	mov rdi, r15
	mulx rcx, rcx, qword ptr [rbp - 32]
	shr rcx, 18
	add rcx, rax
	mov qword ptr [rip + media_progress_updated_at], rcx
	call qword ptr [rip + pthread_mutex_unlock_ptr]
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
	.size set_airplay_progress, . - set_airplay_progress
.endif

// Sets up resampling and clears the buffer when a sender starts.
.ifndef FROM_C_begin_airplay_stream
	.section .text.begin_airplay_stream,"ax",@progbits
	.globl begin_airplay_stream
	.type begin_airplay_stream,@function
begin_airplay_stream:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	lea r15, [rip + get_airplay_sample_rate]
	call r15
	lea rdi, [rip + data_53a7e10]
	mov esi, eax
	mov edx, 48000
	.byte 0x67,0xe8,0x17,0xeb,0x00,0x00
	mov r14, qword ptr [rip + pthread_mutex_lock_ptr]
	lea rbx, [rip + data_5305d50]
	mov rdi, rbx
	call r14
	mov rax, qword ptr [rip + airplay_ring_positions]
	mov r12, qword ptr [rip + pthread_mutex_unlock_ptr]
	mov rdi, rbx
	mov qword ptr [rip + data_5305d78], rax
	mov qword ptr [rip + data_5305d80], 0
	mov dword ptr [rip + data_5305d88], 0
	mov qword ptr [rip + airplay_ring_state], 0
	mov eax, dword ptr [rip + data_5305d64]
	vcvtsi2sd xmm0, xmm15, rax
	vmovsd qword ptr [rip + data_5305d98], xmm0
	mov qword ptr [rip + data_5305da0], 0
	call r12
	call r15
	mov esi, eax
	lea rdi, [rip + aAirplayDHzDHzJ]
	mov edx, 48000
	mov ecx, 1850
	xor eax, eax
	call write_airplay_logf
	lea rbx, [rip + media_audio_lock]
	mov rdi, rbx
	call r14
	mov byte ptr [rip + media_track_artist], 0
	mov byte ptr [rip + media_track_title], 0
	mov dword ptr [rip + has_media_track_info], 1
	inc dword ptr [rip + media_track_change_count]
	mov rdi, rbx
	call r12
	mov ecx, 1
	xchg dword ptr [rip + is_airplay_track_active], ecx
	mov eax, 1
	lea rdi, [rip + aAirplayASender]
	xchg dword ptr [rip + is_airplay_streaming], eax
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp write_airplay_log
	int3
	int3
	.size begin_airplay_stream, . - begin_airplay_stream
.endif

// Clears the buffer and song data when the sender stops.
.ifndef FROM_C_end_airplay_stream
	.section .text.end_airplay_stream,"ax",@progbits
	.globl end_airplay_stream
	.type end_airplay_stream,@function
end_airplay_stream:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	xor eax, eax
	xchg dword ptr [rip + is_airplay_track_active], eax
	mov r14, qword ptr [rip + pthread_mutex_lock_ptr]
	lea rbx, [rip + data_5305d50]
	xor r12d, r12d
	mov rdi, rbx
	call r14
	mov rax, qword ptr [rip + airplay_ring_positions]
	mov r15, qword ptr [rip + pthread_mutex_unlock_ptr]
	mov rdi, rbx
	mov qword ptr [rip + data_5305d78], rax
	mov qword ptr [rip + data_5305d80], 0
	mov dword ptr [rip + data_5305d88], 0
	mov qword ptr [rip + airplay_ring_state], 0
	mov eax, dword ptr [rip + data_5305d64]
	vcvtsi2sd xmm0, xmm15, rax
	vmovsd qword ptr [rip + data_5305d98], xmm0
	mov qword ptr [rip + data_5305da0], 0
	call r15
	xchg dword ptr [rip + is_airplay_streaming], r12d
	lea rbx, [rip + media_audio_lock]
	mov rdi, rbx
	call r14
	vxorpd xmm0, xmm0, xmm0
	mov rdi, rbx
	vmovupd ymmword ptr [rip + media_track_text_k], ymm0
	vmovupd ymmword ptr [rip + media_track_title], ymm0
	vmovupd ymmword ptr [rip + media_track_text_a], ymm0
	vmovupd ymmword ptr [rip + media_track_text_b], ymm0
	vmovupd ymmword ptr [rip + media_track_text_c], ymm0
	vmovupd ymmword ptr [rip + media_track_artist], ymm0
	vmovupd ymmword ptr [rip + media_track_text_e], ymm0
	vmovupd ymmword ptr [rip + media_track_text_f], ymm0
	vmovupd ymmword ptr [rip + media_track_text_g], ymm0
	vmovupd ymmword ptr [rip + airplay_sender_name], ymm0
	vmovupd ymmword ptr [rip + media_track_text_i], ymm0
	vmovupd ymmword ptr [rip + media_track_text_j], ymm0
	vmovupd ymmword ptr [rip + data_53b0194], ymm0
	inc dword ptr [rip + media_track_change_count]
	vzeroupper
	call r15
	lea rsi, [rbp - 48]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	mov rdi, rbx
	call r14
	mov eax, dword ptr [rip + cover_art_serial]
	mov rdi, rbx
	mov dword ptr [rip + cover_art_size], 0
	lea ecx, [rax + 1]
	cmp ecx, 1
	adc eax, 1
	mov dword ptr [rip + cover_art_serial], eax
	call r15
	lea rdi, [rip + aAirplaySenderS]
	call write_airplay_log
	add rsp, 16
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
	.size end_airplay_stream, . - end_airplay_stream
.endif

// Stores the sender's name, AirPlay if none.
.ifndef FROM_C_set_airplay_sender_name
	.section .text.set_airplay_sender_name,"ax",@progbits
	.globl set_airplay_sender_name
	.type set_airplay_sender_name,@function
set_airplay_sender_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdi
	lea rdi, [rip + media_audio_lock]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov ebx, 7
	test r14, r14
	je .Lefe9a
	cmp byte ptr [r14], 0
	lea rsi, [rip + aAirplay]
	mov r15, r14
	cmove r15, rsi
	je .Lefea8
	mov rdi, r14
	call qword ptr [rip + strlen_ptr]
	mov rbx, rax
	mov rsi, r14
	cmp rax, 128
	jb .Lefea8
	mov eax, 128
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lefe80:
	cmp rax, 1
	je .Lefea3
	cmp byte ptr [r15 + rax - 1], -64
	lea rbx, [rax - 1]
	mov rax, rbx
	jl .Lefe80
	mov rsi, r15
	jmp .Lefea8
.Lefe9a:
	lea rsi, [rip + aAirplay]
	jmp .Lefea8
.Lefea3:
	mov rsi, r15
	xor ebx, ebx
.Lefea8:
	lea rdi, [rip + airplay_sender_name]
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	lea rax, [rip + media_track_title]
	lea rdi, [rip + media_audio_lock]
	mov byte ptr [rbx + rax + 256], 0
	inc dword ptr [rip + media_track_change_count]
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp qword ptr [rip + pthread_mutex_unlock_ptr]
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size set_airplay_sender_name, . - set_airplay_sender_name
.endif

// Empties the jitter buffer.
.ifndef FROM_C_flush_airplay_buffer
	.section .text.flush_airplay_buffer,"ax",@progbits
	.globl flush_airplay_buffer
	.type flush_airplay_buffer,@function
flush_airplay_buffer:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rbx, [rip + data_5305d50]
	mov rdi, rbx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov rax, qword ptr [rip + airplay_ring_positions]
	mov rdi, rbx
	mov qword ptr [rip + data_5305d78], rax
	mov qword ptr [rip + data_5305d80], 0
	mov dword ptr [rip + data_5305d88], 0
	mov qword ptr [rip + airplay_ring_state], 0
	mov eax, dword ptr [rip + data_5305d64]
	vcvtsi2sd xmm0, xmm15, rax
	vmovsd qword ptr [rip + data_5305d98], xmm0
	mov qword ptr [rip + data_5305da0], 0
	add rsp, 8
	pop rbx
	pop rbp
	jmp qword ptr [rip + pthread_mutex_unlock_ptr]
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size flush_airplay_buffer, . - flush_airplay_buffer
.endif

// Builds the AirPlay service name from an ID and the speaker name.
.ifndef FROM_C_format_raop_service_name
	.section .text.format_raop_service_name,"ax",@progbits
	.globl format_raop_service_name
	.type format_raop_service_name,@function
format_raop_service_name:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov r8, rdx
	mov edx, esi
	mov r10, rdi
	mov esi, 2064
	mov r11d, edx
	movzx eax, dl
	movzx ebx, dh
	bextr r9d, edx, esi
	movsxd rsi, ecx
	mov rdi, r8
	lea rdx, [rip + a024c02x02x02x0]
	mov ecx, eax
	shr r11d, 24
	mov r8d, ebx
	xor eax, eax
	push r10
	push r11
	call qword ptr [rip + snprintf_ptr]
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
	.size format_raop_service_name, . - format_raop_service_name
.endif

// Self tests the crypto, opens the RTSP port and announces the speaker.
.ifndef FROM_C_start_airplay_receiver_f51e0
	.section .text.start_airplay_receiver_f51e0,"ax",@progbits
	.globl start_airplay_receiver_f51e0
	.type start_airplay_receiver_f51e0,@function
start_airplay_receiver_f51e0:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 128
	mov rax, qword ptr [rdi + 96]
	mov qword ptr [rip + airplay_extra_callback], rax
	vmovups ymm0, ymmword ptr [rdi]
	vmovups ymm1, ymmword ptr [rdi + 32]
	vmovups ymm2, ymmword ptr [rdi + 64]
	vmovups ymmword ptr [rip + airplay_log_callbacks], ymm2
	vmovups ymmword ptr [rip + airplay_track_callbacks], ymm1
	vmovups ymmword ptr [rip + airplay_audio_callbacks], ymm0
	mov dword ptr [rip + is_airplay_receiver_stopping], 0
	vzeroupper
	.byte 0x67,0xe8,0xee,0x79,0x00,0x00
	test eax, eax
	je .Lf5257
	mov esi, eax
	lea rdi, [rip + aCryptoSelfTest]
	xor eax, eax
	call log_airplay_receiver
	mov eax, 4294967295
.Lf524b:
	add rsp, 128
	pop rbx
	pop r14
	pop rbp
	ret
.Lf5257:
	lea rdi, [rip + airplay_receiver_lock]
	xor esi, esi
	xor r14d, r14d
	call qword ptr [rip + pthread_mutex_init_ptr]
	mov rsi, qword ptr [rip + airplay_or_streams_data_54a15e0]
	test rsi, rsi
	je .Lf5390
	lea rdx, [rip + airplay_or_streams_data_54a1648]
	mov edi, 2
	call qword ptr [rip + __inet_pton_ptr]
	mov r14d, dword ptr [rip + airplay_or_streams_data_54a1648]
	test r14d, r14d
	je .Lf542c
.Lf529b:
	mov eax, dword ptr [rip + airplay_or_streams_data_54a15d8]
	mov ecx, 5000
	mov edi, 2
	mov esi, 1
	mov word ptr [rip + airplay_or_streams_data_54a164c], 19458
	mov dword ptr [rip + airplay_or_streams_data_54a164e], r14d
	test eax, eax
	cmovne ecx, eax
	xor edx, edx
	mov dword ptr [rip + airplay_or_streams_data_54a1654], ecx
	call qword ptr [rip + socket_ptr]
	mov ebx, eax
	movzx eax, word ptr [rip + airplay_or_streams_data_54a1654]
	lea rcx, [rbp - 20]
	mov esi, 65535
	mov edx, 4
	mov r8d, 4
	mov word ptr [rbp - 36], 512
	mov dword ptr [rbp - 20], 1
	mov edi, ebx
	movbe word ptr [rbp - 34], ax
	mov dword ptr [rbp - 32], 0
	mov qword ptr [rbp - 28], 0
	call qword ptr [rip + setsockopt_ptr]
	test ebx, ebx
	js .Lf5348
	lea rsi, [rbp - 36]
	mov edi, ebx
	mov edx, 16
	call qword ptr [rip + bind_ptr]
	test eax, eax
	jne .Lf5348
	mov edi, ebx
	mov esi, 4
	call qword ptr [rip + listen_ptr]
	test eax, eax
	je .Lf5444
.Lf5348:
	mov r14d, dword ptr [rip + airplay_or_streams_data_54a1654]
	call qword ptr [rip + __error_ptr]
	mov edi, dword ptr [rax]
	call qword ptr [rip + strerror_ptr]
	mov rdx, rax
	lea rdi, [rip + aRtspPortDBusyS]
	mov esi, r14d
	xor eax, eax
	call log_airplay_receiver
	mov eax, 4294967293
	test ebx, ebx
	js .Lf524b
	mov edi, ebx
	call qword ptr [rip + close_ptr]
	mov eax, 4294967293
	jmp .Lf524b
.Lf5390:
	mov edi, 2
	mov esi, 2
	xor edx, edx
	call qword ptr [rip + socket_ptr]
	test eax, eax
	js .Lf541c
	vmovups xmm0, xmmword ptr [rip + airplay_or_streams_block_ab7d00]
	lea rdx, [rbp - 140]
	lea rsi, [rip + a8888]
	mov edi, 2
	mov ebx, eax
	vmovaps xmmword ptr [rbp - 144], xmm0
	call qword ptr [rip + __inet_pton_ptr]
	lea rsi, [rbp - 144]
	mov edi, ebx
	mov edx, 16
	mov dword ptr [rbp - 36], 16
	call qword ptr [rip + connect_ptr]
	xor r14d, r14d
	test eax, eax
	jne .Lf5414
	lea rsi, [rbp - 144]
	lea rdx, [rbp - 36]
	mov edi, ebx
	call qword ptr [rip + getsockname_ptr]
	xor r14d, r14d
	test eax, eax
	jne .Lf5414
	mov r14d, dword ptr [rbp - 140]
.Lf5414:
	mov edi, ebx
	call qword ptr [rip + close_ptr]
.Lf541c:
	mov dword ptr [rip + airplay_or_streams_data_54a1648], r14d
	test r14d, r14d
	jne .Lf529b
.Lf542c:
	lea rdi, [rip + aNoIpv4Address]
	xor eax, eax
	call log_airplay_receiver
	mov eax, 4294967294
	jmp .Lf524b
.Lf5444:
	lea rdi, [rip + airplay_or_streams_data_54a1658]
	lea rdx, [rip + rtsp_server_thread]
	xor esi, esi
	xor ecx, ecx
	mov dword ptr [rip + airplay_server_socket], ebx
	call qword ptr [rip + pthread_create_ptr]
	test eax, eax
	je .Lf5482
	mov edi, ebx
	call qword ptr [rip + close_ptr]
	mov dword ptr [rip + airplay_server_socket], 4294967295
	mov eax, 4294967292
	jmp .Lf524b
.Lf5482:
	mov rdi, qword ptr [rip + airplay_audio_callbacks]
	mov esi, dword ptr [rip + airplay_or_streams_data_54a1648]
	lea rbx, [rbp - 144]
	mov ecx, 96
	mov rdx, rbx
	call format_raop_service_name
	mov edi, dword ptr [rip + airplay_or_streams_data_54a1648]
	call qword ptr [rip + __inet_ntoa_ptr]
	mov ecx, dword ptr [rip + airplay_or_streams_data_54a1654]
	mov rdx, rax
	lea rdi, [rip + aAirplayRxSOnSD]
	mov rsi, rbx
	xor eax, eax
	call log_airplay_receiver
	cmp dword ptr [rip + airplay_or_streams_data_54a15dc], 0
	je .Lf54de
	mov dword ptr [rip + airplay_or_streams_data_54a1660], 0
	jmp .Lf5535
.Lf54de:
	mov rdi, qword ptr [rip + airplay_audio_callbacks]
	mov esi, dword ptr [rip + airplay_or_streams_data_54a1648]
	mov ecx, dword ptr [rip + airplay_or_streams_data_54a1654]
	mov r9, qword ptr [rip + data_54a1618]
	lea r8, [rip + aTxtvers1Ch2Cn0]
	lea rdx, [rip + airplay_or_streams_data_54a164c]
	.byte 0x67,0xe8,0xe4,0x3b,0x00,0x00
	xor ecx, ecx
	test eax, eax
	sete cl
	cmp dword ptr [rip + airplay_or_streams_data_54a15dc], 0
	mov dword ptr [rip + airplay_or_streams_data_54a1660], ecx
	setne al
	or al, cl
	jne .Lf5535
	lea rdi, [rip + aMdnsResponderN]
	xor eax, eax
	call log_airplay_receiver
.Lf5535:
	xor eax, eax
	jmp .Lf524b
	int3
	int3
	int3
	int3
	.size start_airplay_receiver_f51e0, . - start_airplay_receiver_f51e0
.endif

// Serves the RTSP requests of an AirPlay sender.
.ifndef FROM_C_rtsp_server_thread
	.section .text.rtsp_server_thread,"ax",@progbits
	.globl rtsp_server_thread
	.type rtsp_server_thread,@function
rtsp_server_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 4888
	mov edi, 65536
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .Lf5641
	cmp dword ptr [rip + is_airplay_receiver_stopping], 0
	mov rbx, rax
	mov edi, 4294967295
	je .Lf5665
.Lf5635:
	test edi, edi
	js .Lf5643
	call qword ptr [rip + close_ptr]
	jmp .Lf5643
.Lf5641:
	xor ebx, ebx
.Lf5643:
	call end_rtsp_session
	mov rdi, rbx
	call qword ptr [rip + free_ptr]
	xor eax, eax
	add rsp, 4888
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf5665:
	mov r15d, 65536
	mov r14d, 4294967295
	lea r13, [rbp - 144]
	xor r12d, r12d
	jmp .Lf568f
	nop dword ptr [rax]
.Lf5680:
	mov edi, r14d
.Lf5683:
	cmp dword ptr [rip + is_airplay_receiver_stopping], 0
	mov r14d, edi
	jne .Lf5635
.Lf568f:
	mov eax, dword ptr [rip + airplay_server_socket]
	mov esi, r14d
	mov rdi, r13
	mov edx, 200
	sar esi, 31
	add esi, 2
	mov dword ptr [rbp - 144], eax
	mov dword ptr [rbp - 140], 1
	mov dword ptr [rbp - 136], r14d
	mov dword ptr [rbp - 132], 1
	call qword ptr [rip + poll_ptr]
	test eax, eax
	jle .Lf5680
	test byte ptr [rbp - 138], 1
	je .Lf5760
	mov edi, dword ptr [rip + airplay_server_socket]
	lea rsi, [rbp - 3392]
	lea rdx, [rbp - 4416]
	mov dword ptr [rbp - 4416], 16
	call qword ptr [rip + accept_ptr]
	mov dword ptr [rbp - 4928], 1
	test eax, eax
	js .Lf5760
	mov edi, dword ptr [rbp - 3388]
	mov r12d, eax
	call qword ptr [rip + __inet_ntoa_ptr]
	test r14d, r14d
	js .Lf6feb
	mov rsi, rax
	lea rdi, [rip + aRtspNewSenderS]
	xor eax, eax
	call log_airplay_receiver
	mov edi, r14d
	call qword ptr [rip + close_ptr]
	call end_rtsp_session
	mov dword ptr [rip + airplay_or_streams_data_367a7bc], 0
	jmp .Lf6ffc
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf5760:
	mov edi, 4294967295
	test r14d, r14d
	js .Lf5683
	test byte ptr [rbp - 130], 25
	je .Lf5680
	lea rax, [r12 + 4096]
	cmp rax, r15
	jbe .Lf57c4
	lea rsi, [r15 + r15]
	cmp rsi, 4259840
	ja .Lf57ae
	mov rdi, rbx
	mov qword ptr [rbp - 128], rsi
	call qword ptr [rip + realloc_ptr]
	mov r13, rax
	mov rax, qword ptr [rbp - 128]
	test r13, r13
	jne .Lf57ca
.Lf57ae:
	lea rdi, [rip + aRtspRequestToo]
	xor eax, eax
	call log_airplay_receiver
	mov r13, rbx
	jmp .Lf7054
.Lf57c4:
	mov r13, rbx
	mov rax, r15
.Lf57ca:
	mov rdx, r12
	lea rsi, [r13 + r12]
	mov edi, r14d
	xor ecx, ecx
	mov qword ptr [rbp - 128], rax
	not rdx
	add rdx, rax
	call qword ptr [rip + recv_ptr]
	test rax, rax
	jle .Lf7027
	mov rbx, rax
	mov rdi, r13
	lea rsi, [rip + airplay_or_streams_text_a759a1]
	mov dword ptr [rbp - 44], r14d
	add rbx, r12
	mov byte ptr [r13 + rbx], 0
	call qword ptr [rip + strstr_ptr]
	mov r14, rax
	mov r12, rbx
	mov qword ptr [rbp - 184], r13
	test rax, rax
	jne .Lf588e
.Lf5822:
	mov r14d, dword ptr [rbp - 44]
	mov r15, qword ptr [rbp - 128]
	cmp r12, 32768
	ja .Lf7054
	mov rbx, r13
	mov edi, r14d
	lea r13, [rbp - 144]
	jmp .Lf5683
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lf5850:
	add r13, r15
	mov r12, qword ptr [rbp - 200]
	mov rsi, r13
	mov r13, qword ptr [rbp - 184]
	mov rdx, r12
	mov rdi, r13
	call qword ptr [rip + memmove_ptr]
	mov rdi, r13
	lea rsi, [rip + airplay_or_streams_text_a759a1]
	mov byte ptr [r13 + r12], 0
	call qword ptr [rip + strstr_ptr]
	mov r14, rax
	test rax, rax
	je .Lf5822
.Lf588e:
	vmovdqa xmm0, xmmword ptr [rip + airplay_or_streams_block_3480400]
	lea r15, [rbp - 224]
	mov rdi, r13
	lea rsi, [rip + aContentLength]
	mov ecx, 24
	mov qword ptr [rbp - 208], 0
	mov rdx, r15
	vmovdqa xmmword ptr [rbp - 224], xmm0
	mov byte ptr [r14 + 2], 0
	call get_rtsp_header
	mov rdi, r15
	xor esi, esi
	mov edx, 10
	call qword ptr [rip + strtol_ptr]
	cmp rax, 4194305
	jae .Lf7037
	mov rcx, r14
	mov qword ptr [rbp - 72], rax
	mov rdx, r12
	lea r15, [rbp - 4928]
	sub rcx, r13
	add rcx, 4
	add rax, rcx
	mov qword ptr [rbp - 80], rcx
	sub rdx, rax
	mov qword ptr [rbp - 200], rdx
	jb .Lf7083
	vmovdqa xmm1, xmmword ptr [rip + airplay_or_streams_block_3480400]
	lea r12, [rbp - 4416]
	vpxor xmm0, xmm0, xmm0
	mov edx, 1024
	xor esi, esi
	mov qword ptr [rbp - 96], 0
	mov qword ptr [rbp - 240], 0
	mov rdi, r12
	vmovdqa xmmword ptr [rbp - 112], xmm0
	vmovdqa xmmword ptr [rbp - 256], xmm1
	call qword ptr [rip + memset_ptr]
	vpxor xmm0, xmm0, xmm0
	mov rdi, r13
	lea rsi, [rip + a23s]
	lea rdx, [rbp - 112]
	xor eax, eax
	vmovdqu ymmword ptr [rbp - 992], ymm0
	vmovdqu ymmword ptr [rbp - 1024], ymm0
	vmovdqu ymmword ptr [rbp - 1056], ymm0
	vmovdqu ymmword ptr [rbp - 1088], ymm0
	vzeroupper
	call qword ptr [rip + sscanf_ptr]
	mov rdi, r13
	lea rsi, [rip + aCseq]
	lea rdx, [rbp - 256]
	mov ecx, 24
	call get_rtsp_header
	lea rdi, [rip + airplay_receiver_lock]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov rdi, r13
	lea rsi, [rip + aDacpId]
	mov rdx, r15
	mov ecx, 512
	call get_rtsp_header
	mov r14, r13
	mov r13, qword ptr [rbp - 80]
	movabs rbx, 4706896374008137031
	test eax, eax
	je .Lf5a27
	mov rdi, r15
	lea rsi, [rip + dacp_remote_id]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lf5a09
	mov dword ptr [rip + airplay_or_streams_data_54a16a8], 0
.Lf5a09:
	mov esi, 40
	lea rdi, [rip + dacp_remote_id]
	lea rdx, [rip + aS]
	mov rcx, r15
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
.Lf5a27:
	mov rdi, r14
	lea rsi, [rip + aActiveRemote]
	mov rdx, r15
	mov ecx, 512
	call get_rtsp_header
	test eax, eax
	je .Lf5a60
	mov esi, 24
	lea rdi, [rip + airplay_or_streams_data_54a168c]
	lea rdx, [rip + aS]
	mov rcx, r15
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
.Lf5a60:
	mov edi, dword ptr [rbp - 44]
	lea rsi, [rbp - 704]
	lea rdx, [rbp - 164]
	mov dword ptr [rbp - 164], 16
	call qword ptr [rip + getpeername_ptr]
	test eax, eax
	jne .Lf5a91
	mov eax, dword ptr [rbp - 700]
	mov dword ptr [rip + dacp_client_ip], eax
.Lf5a91:
	lea rdi, [rip + airplay_receiver_lock]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov rdi, r14
	lea rsi, [rip + aAppleChallenge]
	mov rdx, r15
	mov ecx, 512
	call get_rtsp_header
	test eax, eax
	je .Lf5b97
	vpxor xmm0, xmm0, xmm0
	mov rdi, r15
	lea rsi, [rbp - 960]
	mov edx, 32
	vmovdqu ymmword ptr [rbp - 928], ymm0
	vmovdqu ymmword ptr [rbp - 960], ymm0
	vzeroupper
	.byte 0x67,0xe8,0x37,0x43,0x00,0x00
	mov edi, dword ptr [rbp - 44]
	lea rsi, [rbp - 1344]
	lea rdx, [rbp - 384]
	mov r14d, eax
	mov dword ptr [rbp - 384], 16
	call qword ptr [rip + getsockname_ptr]
	lea eax, [r14 - 1]
	cmp eax, 21
	ja .Lf5b90
	movzx edx, word ptr [rip + airplay_or_streams_data_54a1650]
	mov ecx, dword ptr [rbp - 1340]
	mov esi, dword ptr [rip + airplay_or_streams_data_54a164c]
	mov eax, r14d
	lea r14, [rbp - 688]
	lea rdi, [rbp - 960]
	mov dword ptr [rbp + rax - 960], ecx
	mov dword ptr [rbp + rax - 956], esi
	mov esi, 32
	mov word ptr [rbp + rax - 952], dx
	mov rdx, r14
	.byte 0x67,0xe8,0xc2,0x54,0x00,0x00
	mov rdi, r14
	lea r14, [rbp - 3392]
	mov esi, 256
	mov rdx, r14
	.byte 0x67,0xe8,0x8a,0x43,0x00,0x00
	mov esi, 1024
	mov rdi, r12
	lea rdx, [rip + aAppleResponseS]
	mov rcx, r14
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
.Lf5b90:
	mov r14, qword ptr [rbp - 184]
.Lf5b97:
	mov rdi, r12
	add r13, r14
	call qword ptr [rip + strlen_ptr]
	mov r8, rax
	movabs rcx, 23448525506629711
	cmp qword ptr [rbp - 112], rcx
	jne .Lf5ca0
	mov esi, 1024
	lea rdi, [rbp + r8 - 4416]
	lea rdx, [rip + aPublicAnnounce]
	sub rsi, r8
.Lf5bd1:
	mov r15, qword ptr [rip + snprintf_ptr]
	xor eax, eax
	call r15
.Lf5bdd:
	mov r14d, 200
.Lf5be3:
	lea r8, [rip + aOk_0]
.Lf5bea:
	xor eax, eax
	lea r10, [rbp - 1088]
	mov esi, 2048
	lea rdi, [rbp - 3392]
	lea rdx, [rip + aRtsp10DSCseqSS]
	mov ecx, r14d
	lea r9, [rbp - 256]
	push r10
	push r12
	call r15
	add rsp, 16
	lea ecx, [rax - 1]
	cmp ecx, 2046
	ja .Lf5c3a
	mov edi, dword ptr [rbp - 44]
	mov edx, eax
	lea rsi, [rbp - 3392]
	xor ecx, ecx
	call qword ptr [rip + send_ptr]
.Lf5c3a:
	lea rax, [rbx + 12]
	xor rax, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 106]
	mov r15, qword ptr [rbp - 72]
	movabs rdx, 23157176332534098
	xor rcx, rdx
	or rcx, rax
	je .Lf5850
	mov rax, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 106]
	xor rax, rbx
	xor rcx, rdx
	or rcx, rax
	je .Lf5850
	lea rdi, [rip + aRtspSD]
	lea rsi, [rbp - 112]
	mov edx, r14d
	xor eax, eax
	call log_airplay_receiver
	jmp .Lf5850
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf5ca0:
	mov rax, qword ptr [rbp - 112]
	movabs rcx, 4990918940366360129
	xor rax, rcx
	movzx ecx, byte ptr [rbp - 104]
	or rcx, rax
	je .Lf5da7
	movzx edx, word ptr [rbp - 108]
	mov eax, dword ptr [rbp - 112]
	mov ecx, 1431586131
	xor eax, ecx
	xor edx, 80
	or edx, eax
	je .Lf5e45
	mov eax, dword ptr [rbp - 112]
	mov esi, dword ptr [rbp - 109]
	mov ecx, 1329808722
	mov edx, 4477519
	xor eax, ecx
	xor esi, edx
	or esi, eax
	je .Lf5fd1
	movzx edx, word ptr [rbp - 108]
	mov eax, dword ptr [rbp - 112]
	mov ecx, 1398099014
	xor eax, ecx
	xor edx, 72
	or edx, eax
	je .Lf6022
	mov rax, qword ptr [rbp - 112]
	movabs rcx, 5645067812788585812
	xor rax, rcx
	movzx ecx, byte ptr [rbp - 104]
	or rcx, rax
	je .Lf6185
	lea rax, [rbx + 12]
	xor rax, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 106]
	mov r15, qword ptr [rip + snprintf_ptr]
	movabs rdx, 23157176332534098
	xor rcx, rdx
	or rcx, rax
	je .Lf6222
	mov rax, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 106]
	xor rax, rbx
	xor rcx, rdx
	or rcx, rax
	je .Lf6676
	movzx edx, word ptr [rbp - 108]
	mov eax, dword ptr [rbp - 112]
	mov ecx, 1398096208
	xor eax, ecx
	xor edx, 69
	or edx, eax
	je .Lf5bdd
	lea rdi, [rip + aRtspSNotImplem]
	lea rsi, [rbp - 112]
	xor eax, eax
	call log_airplay_receiver
	mov r14d, 501
	lea r8, [rip + aNotImplemented]
	jmp .Lf5bea
.Lf5da7:
	mov r15, qword ptr [rbp - 72]
	lea rdi, [r15 + 1]
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .Lf5850
	mov rdi, rax
	mov rsi, r13
	mov rdx, r15
	mov qword ptr [rbp - 80], r13
	mov r14, rax
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [r14 + r15], 0
	call end_rtsp_session
	mov r15, r14
	lea r13, [rip + aARtpmap96]
	mov dword ptr [rip + is_airplay_alac_stream], 0
	mov qword ptr [rbp - 56], r14
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf5e00:
	cmp byte ptr [r15], 0
	mov r14d, 400
	je .Lf68a5
	mov edx, 12
	mov rdi, r15
	mov rsi, r13
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .Lf608a
	mov rdi, r15
	mov esi, 10
	call qword ptr [rip + strchr_ptr]
	lea r15, [rax + 1]
	test rax, rax
	jne .Lf5e00
	jmp .Lf68a5
.Lf5e45:
	mov rdi, r14
	lea rsi, [rip + aTransport]
	lea rdx, [rbp - 3392]
	mov ecx, 256
	mov qword ptr [rbp - 56], r8
	call get_rtsp_header
	mov r14d, 455
	test eax, eax
	je .Lf616c
	cmp dword ptr [rip + airplay_or_streams_data_367a7bc], 0
	mov r15, qword ptr [rip + snprintf_ptr]
	je .Lf64d0
	cmp dword ptr [rip + is_airplay_session_running], 0
	je .Lf5ea8
	mov dword ptr [rip + is_airplay_session_running], 0
	xor esi, esi
	mov rdi, qword ptr [rip + airplay_rtp_thread]
	call qword ptr [rip + pthread_join_ptr]
.Lf5ea8:
	mov edi, dword ptr [rbp - 44]
	lea rsi, [rip + airplay_client_address]
	lea rdx, [rbp - 960]
	mov dword ptr [rbp - 960], 16
	call qword ptr [rip + getpeername_ptr]
	lea rdi, [rbp - 3392]
	lea rsi, [rip + aControlPort]
	call qword ptr [rip + strstr_ptr]
	xor r14d, r14d
	mov ecx, 0
	test rax, rax
	je .Lf5ef9
	add rax, 13
	mov rdi, rax
	call qword ptr [rip + atoi_ptr]
	mov ecx, eax
.Lf5ef9:
	lea rdi, [rbp - 3392]
	lea rsi, [rip + aTimingPort]
	mov dword ptr [rip + airplay_client_ports], ecx
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Lf5f28
	add rax, 12
	mov rdi, rax
	call qword ptr [rip + atoi_ptr]
	mov r14d, eax
.Lf5f28:
	mov dword ptr [rip + airplay_or_streams_data_36868d0], r14d
	mov edi, dword ptr [rip + airplay_control_port_socket]
	test edi, edi
	js .Lf61cc
.Lf5f3d:
	mov r15, qword ptr [rip + getsockname_ptr]
	lea r14, [rbp - 688]
	lea r12, [rbp - 60]
	mov qword ptr [rbp - 80], r13
	mov r13, rbx
	mov dword ptr [rbp - 60], 16
	mov rsi, r14
	mov rdx, r12
	call r15
	movbe bx, word ptr [rbp - 686]
	mov edi, dword ptr [rip + airplay_or_streams_data_36868b4]
	mov rsi, r14
	mov rdx, r12
	mov dword ptr [rbp - 60], 16
	call r15
	movbe ax, word ptr [rbp - 686]
	mov edi, dword ptr [rip + airplay_resend_socket]
	mov rsi, r14
	mov rdx, r12
	mov dword ptr [rbp - 60], 16
	mov word ptr [rbp - 152], ax
	call r15
	movbe r15w, word ptr [rbp - 686]
	cmp qword ptr [rip + airplay_packet_buffers], 0
	je .Lf6503
	mov rax, qword ptr [rip + airplay_or_streams_data_36868f8]
	mov cl, 1
	jmp .Lf6541
.Lf5fd1:
	cmp dword ptr [rip + is_airplay_session_running], 0
	je .Lf61b3
	cmp dword ptr [rip + is_airplay_timeout_armed], 0
	mov rax, qword ptr [rip + airplay_or_streams_data_54a1608]
	mov r15, qword ptr [rip + snprintf_ptr]
	sete cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .Lf6005
	call rax
.Lf6005:
	lea rdi, [rip + aRecordStreamin]
	xor eax, eax
	mov dword ptr [rip + is_airplay_timeout_armed], 1
	call log_airplay_receiver
	jmp .Lf5bdd
.Lf6022:
	mov rdi, r14
	lea rsi, [rip + aRtpInfo]
	mov rdx, r15
	mov ecx, 512
	call get_rtsp_header
	mov r14d, 4294967295
	test eax, eax
	je .Lf646e
	mov rdi, r15
	lea rsi, [rip + aSeq]
	call qword ptr [rip + strstr_ptr]
	lea rsi, [rip + aAll]
	test rax, rax
	je .Lf6475
	mov rdi, rax
	xor esi, esi
	mov edx, 10
	mov r15, rax
	add rdi, 4
	call qword ptr [rip + strtoul_ptr]
	movzx r14d, ax
	mov rsi, r15
	jmp .Lf6475
.Lf608a:
	add r15, 12
	xor eax, eax
	jmp .Lf60ad
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf60a0:
	lea rax, [r12 + 1]
	cmp rax, 1024
	je .Lf60c4
.Lf60ad:
	mov r12, rax
	movzx eax, byte ptr [r15 + rax]
	cmp eax, 13
	ja .Lf60a0
	mov ecx, 9217
	bt ecx, eax
	jae .Lf60a0
.Lf60c4:
	lea r13, [rbp - 3392]
	mov rsi, r15
	mov rdx, r12
	mov rdi, r13
	call qword ptr [rip + memcpy_ptr]
	mov rdi, r13
	lea rsi, [rip + aApplelossless]
	mov byte ptr [rbp + r12 - 3392], 0
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Lf662f
	mov r15, qword ptr [rbp - 56]
	vpxor xmm0, xmm0, xmm0
	lea r12, [rbp - 4416]
	vmovdqu ymmword ptr [rbp - 676], ymm0
	vmovdqu ymmword ptr [rbp - 688], ymm0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lf6120:
	cmp byte ptr [r15], 0
	mov r13d, 400
	je .Lf6898
	mov edx, 10
	mov rdi, r15
	lea rsi, [rip + aAFmtp96]
	vzeroupper
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .Lf6724
	mov rdi, r15
	mov esi, 10
	call qword ptr [rip + strchr_ptr]
	lea r15, [rax + 1]
	test rax, rax
	jne .Lf6120
	jmp .Lf6898
.Lf616c:
	mov r15, qword ptr [rip + snprintf_ptr]
	cmp r14d, 414
	jle .Lf64dd
	jmp .Lf6955
.Lf6185:
	mov r14, r8
	call end_rtsp_session
	mov esi, 1024
	mov dword ptr [rip + airplay_or_streams_data_367a7bc], 0
	lea rdi, [rbp + r14 - 4416]
	lea rdx, [rip + aConnectionClos]
	sub rsi, r14
	jmp .Lf5bd1
.Lf61b3:
	mov r15, qword ptr [rip + snprintf_ptr]
	mov r14d, 455
	lea r8, [rip + aMethodNotValid]
	jmp .Lf5bea
.Lf61cc:
	lea rdi, [rbp - 1344]
	call bind_udp_port
	mov dword ptr [rip + airplay_control_port_socket], eax
	test eax, eax
	js .Lf64b1
	lea rdi, [rbp - 384]
	call bind_udp_port
	mov dword ptr [rip + airplay_or_streams_data_36868b4], eax
	test eax, eax
	js .Lf64b1
	lea rdi, [rbp - 116]
	call bind_udp_port
	mov dword ptr [rip + airplay_resend_socket], eax
	test eax, eax
	js .Lf64b1
	mov edi, dword ptr [rip + airplay_control_port_socket]
	jmp .Lf5f3d
.Lf6222:
	vpxor xmm0, xmm0, xmm0
	mov rdi, r14
	lea rsi, [rip + aContentType]
	lea rdx, [rbp - 384]
	mov ecx, 128
	vmovdqu ymmword ptr [rbp - 288], ymm0
	vmovdqu ymmword ptr [rbp - 320], ymm0
	vmovdqu ymmword ptr [rbp - 352], ymm0
	vmovdqu ymmword ptr [rbp - 384], ymm0
	vmovdqu ymmword ptr [rbp - 3168], ymm0
	vmovdqu ymmword ptr [rbp - 3200], ymm0
	vmovdqu ymmword ptr [rbp - 3232], ymm0
	vmovdqu ymmword ptr [rbp - 3264], ymm0
	vmovdqu ymmword ptr [rbp - 3296], ymm0
	vmovdqu ymmword ptr [rbp - 3328], ymm0
	vmovdqu ymmword ptr [rbp - 3360], ymm0
	vmovdqu ymmword ptr [rbp - 3392], ymm0
	vmovdqu ymmword ptr [rbp - 464], ymm0
	vmovdqu ymmword ptr [rbp - 496], ymm0
	vmovdqu ymmword ptr [rbp - 528], ymm0
	vmovdqu ymmword ptr [rbp - 560], ymm0
	vmovdqu ymmword ptr [rbp - 592], ymm0
	vmovdqu ymmword ptr [rbp - 624], ymm0
	vmovdqu ymmword ptr [rbp - 656], ymm0
	vmovdqu ymmword ptr [rbp - 688], ymm0
	vmovdqu ymmword ptr [rbp - 736], ymm0
	vmovdqu ymmword ptr [rbp - 768], ymm0
	vmovdqu ymmword ptr [rbp - 800], ymm0
	vmovdqu ymmword ptr [rbp - 832], ymm0
	vmovdqu ymmword ptr [rbp - 864], ymm0
	vmovdqu ymmword ptr [rbp - 896], ymm0
	vmovdqu ymmword ptr [rbp - 928], ymm0
	vmovdqu ymmword ptr [rbp - 960], ymm0
	vzeroupper
	call get_rtsp_header
	mov rdi, r14
	lea r14, [rbp - 1344]
	lea rsi, [rip + aRtpInfo]
	mov ecx, 128
	mov rdx, r14
	call get_rtsp_header
	test eax, eax
	je .Lf63ba
	mov rdi, r14
	lea rsi, [rip + aRtptime]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Lf63ba
	add rax, 8
	xor esi, esi
	mov edx, 10
	mov rdi, rax
	call qword ptr [rip + strtoul_ptr]
	mov r9, rax
	sub eax, dword ptr [rip + airplay_start_timestamp]
	movabs rdx, 1713330243218011869
	mov ecx, dword ptr [rip + airplay_start_timestamp]
	lea rdi, [rip + aTiming24sAtRtp]
	lea rsi, [rbp - 384]
	cdqe
	imul rax, rax, 1000
	imul rdx
	mov r8, rdx
	shr rdx, 12
	shr r8, 63
	add r8d, edx
	mov edx, r9d
	xor eax, eax
	call log_airplay_receiver
.Lf63ba:
	vmovdqa xmm0, xmmword ptr [rip + airplay_or_streams_block_ab7340]
	vmovdqa xmm1, xmmword ptr [rip + airplay_or_streams_block_ab74c0]
	mov r15, qword ptr [rip + sscanf_ptr]
	vpxor xmm0, xmm0, xmmword ptr [rbp - 375]
	vpxor xmm1, xmm1, xmmword ptr [rbp - 384]
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	je .Lf698b
	mov rax, qword ptr [rbp - 384]
	mov rsi, qword ptr [rbp - 377]
	movabs rcx, 8241992142184539508
	movabs rdx, 8318823012299006322
	xor rax, rcx
	xor rsi, rdx
	or rsi, rax
	je .Lf6b5d
	movzx edx, word ptr [rbp - 380]
	mov eax, dword ptr [rbp - 384]
	mov ecx, 1734438249
	xor eax, ecx
	xor edx, 12133
	or edx, eax
	je .Lf6bea
	cmp byte ptr [rbp - 384], 0
	je .Lf6ced
	lea rdi, [rip + aSetParameterSD]
	lea rsi, [rbp - 384]
	xor eax, eax
	mov rdx, qword ptr [rbp - 72]
	call log_airplay_receiver
	jmp .Lf6ced
.Lf646e:
	lea rsi, [rip + aAll]
.Lf6475:
	lea rdi, [rip + aFlushS]
	xor eax, eax
	mov dword ptr [rip + airplay_or_streams_int_36868ec], r14d
	mov dword ptr [rip + is_airplay_flush_pending], 1
	call log_airplay_receiver
	mov rax, qword ptr [rip + airplay_or_streams_data_54a1628]
	mov r14d, 200
	test rax, rax
	je .Lf6cf3
	call rax
	jmp .Lf6cf3
.Lf64b1:
	lea rdi, [rip + aSetupNoUdpSock]
	xor eax, eax
	call log_airplay_receiver
	mov r14d, 500
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf64d0:
	cmp r14d, 414
	jg .Lf6955
.Lf64dd:
	cmp r14d, 200
	je .Lf5be3
	cmp r14d, 400
	jne .Lf6973
	lea r8, [rip + aBadRequest]
	jmp .Lf5bea
.Lf6503:
	movsxd rdi, dword ptr [rip + airplay_or_streams_data_367a7bc]
	mov r12, qword ptr [rip + calloc_ptr]
	mov esi, 2
	shl rdi, 8
	call r12
	mov edi, 128
	mov esi, 4
	mov r14, rax
	mov qword ptr [rip + airplay_packet_buffers], rax
	call r12
	test r14, r14
	mov qword ptr [rip + airplay_or_streams_data_36868f8], rax
	setne cl
.Lf6541:
	test rax, rax
	mov r14d, 500
	setne dl
	and dl, cl
	cmp dl, 1
	jne .Lf6933
	vmovd xmm1, dword ptr [rip + airplay_or_streams_int_aeda84]
	vpxor xmm0, xmm0, xmm0
	lea rdi, [rip + airplay_rtp_thread]
	xor esi, esi
	lea rdx, [rip + rtp_receive_thread]
	xor ecx, ecx
	vmovdqu ymmword ptr [rax + 480], ymm0
	vmovdqu ymmword ptr [rax + 448], ymm0
	vmovdqu ymmword ptr [rax + 416], ymm0
	vmovdqu ymmword ptr [rax + 384], ymm0
	vmovdqu ymmword ptr [rax + 352], ymm0
	vmovdqu ymmword ptr [rax + 320], ymm0
	vmovdqu ymmword ptr [rax + 288], ymm0
	vmovdqu ymmword ptr [rax + 256], ymm0
	vmovdqu ymmword ptr [rax + 224], ymm0
	vmovdqu ymmword ptr [rax + 192], ymm0
	vmovdqu ymmword ptr [rax + 160], ymm0
	vmovdqu ymmword ptr [rax + 128], ymm0
	vmovdqu ymmword ptr [rax + 96], ymm0
	vmovdqu ymmword ptr [rax + 64], ymm0
	vmovdqu ymmword ptr [rax + 32], ymm0
	vmovdqu ymmword ptr [rax], ymm0
	mov dword ptr [rip + has_airplay_audio_arrived], 0
	mov dword ptr [rip + is_airplay_flush_pending], 0
	vmovdqu xmmword ptr [rip + airplay_packet_stats], xmm1
	mov dword ptr [rip + is_airplay_session_running], 1
	vzeroupper
	call qword ptr [rip + pthread_create_ptr]
	test eax, eax
	je .Lf68b7
	mov dword ptr [rip + is_airplay_session_running], 0
	jmp .Lf6933
.Lf662f:
	mov eax, dword ptr [rbp - 3392]
	mov ecx, 12620
	lea r12, [rbp - 4416]
	xor eax, ecx
	movzx ecx, byte ptr [rbp - 3390]
	xor ecx, 54
	or cx, ax
	je .Lf6b30
	lea rdi, [rip + aAnnounceUnsupp]
	lea rsi, [rbp - 3392]
	xor eax, eax
	call log_airplay_receiver
	mov r14d, 415
	jmp .Lf68a5
.Lf6676:
	cmp qword ptr [rbp - 72], 6
	mov r14d, 200
	jb .Lf5be3
	movzx edx, word ptr [r13 + 4]
	mov eax, dword ptr [r13]
	mov ecx, 1970040694
	xor eax, ecx
	xor edx, 25965
	or edx, eax
	jne .Lf5be3
	vmovss xmm0, dword ptr [rip + airplay_or_streams_int_367a7b0]
	mov esi, 128
	lea rdi, [rbp - 1088]
	lea rdx, [rip + aVolume6f]
	mov al, 1
	mov qword ptr [rbp - 56], r8
	vcvtss2sd xmm0, xmm0, xmm0
	call r15
	cmp byte ptr [rbp - 1088], 0
	je .Lf5be3
	mov rax, qword ptr [rbp - 56]
	mov r12d, 1024
	lea rdi, [rbp - 1088]
	lea r15, [rbp + rax - 4416]
	sub r12, rax
	call qword ptr [rip + strlen_ptr]
	mov rdi, r15
	mov r15, qword ptr [rip + snprintf_ptr]
	mov rcx, rax
	mov rsi, r12
	lea rdx, [rip + aContentTypeTex]
	xor eax, eax
	lea r12, [rbp - 4416]
	call r15
	jmp .Lf5be3
.Lf6724:
	add r15, 10
	xor eax, eax
	jmp .Lf673d
	.byte 0x0f,0x1f,0x40,0x00
.Lf6730:
	lea rax, [r12 + 1]
	cmp rax, 1024
	je .Lf6754
.Lf673d:
	mov r12, rax
	movzx eax, byte ptr [r15 + rax]
	cmp eax, 13
	ja .Lf6730
	mov ecx, 9217
	bt ecx, eax
	jae .Lf6730
.Lf6754:
	lea rbx, [rbp - 3392]
	mov rsi, r15
	mov rdx, r12
	mov rdi, rbx
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbp + r12 - 3392], 0
	sub rsp, 8
	lea r10, [rbp - 648]
	mov rdi, rbx
	lea rsi, [rip + aDDDDDDDDDDD]
	lea rdx, [rbp - 688]
	lea rcx, [rbp - 684]
	lea r8, [rbp - 680]
	lea r9, [rbp - 676]
	xor eax, eax
	push r10
	lea r10, [rbp - 652]
	push r10
	lea r10, [rbp - 656]
	push r10
	lea r10, [rbp - 660]
	push r10
	lea r10, [rbp - 664]
	push r10
	lea r10, [rbp - 668]
	push r10
	lea r10, [rbp - 672]
	push r10
	call qword ptr [rip + sscanf_ptr]
	add rsp, 64
	lea r12, [rbp - 4416]
	cmp eax, 11
	jne .Lf6898
	mov eax, dword ptr [rbp - 664]
	mov esi, dword ptr [rbp - 688]
	mov edx, dword ptr [rbp - 680]
	mov ecx, dword ptr [rbp - 676]
	mov r8d, dword ptr [rbp - 672]
	mov r9d, dword ptr [rbp - 668]
	mov r10d, dword ptr [rbp - 660]
	mov r11d, dword ptr [rbp - 656]
	mov r15d, dword ptr [rbp - 652]
	mov r12d, dword ptr [rbp - 648]
	sub rsp, 8
	lea rdi, [rip + airplay_or_streams_data_367a888]
	push r12
	push r15
	push r11
	push r10
	push rax
	.byte 0x67,0xe8,0x1c,0x6d,0x00,0x00
	add rsp, 48
	test eax, eax
	mov eax, dword ptr [rbp - 688]
	setne cl
	cmp eax, 4097
	setge dl
	or dl, cl
	cmp dl, 1
	jne .Lf6cff
	lea rdi, [rip + aAnnounceUnsupp_0]
	lea rsi, [rbp - 3392]
	xor eax, eax
	call log_airplay_receiver
	mov r13d, 415
	lea r12, [rbp - 4416]
.Lf6898:
	mov r14d, r13d
	movabs rbx, 4706896374008137031
.Lf68a5:
	mov rdi, qword ptr [rbp - 56]
	vzeroupper
	call qword ptr [rip + free_ptr]
	jmp .Lf693d
.Lf68b7:
	mov rcx, qword ptr [rbp - 56]
	movzx r14d, word ptr [rbp - 152]
	mov eax, 1024
	movzx r12d, bx
	movzx ebx, r15w
	lea rdx, [rip + aTransportRtpAv]
	mov r9d, ebx
	sub eax, ecx
	lea rdi, [rbp + rcx - 4416]
	mov ecx, r12d
	mov r8d, r14d
	movsxd rsi, eax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov edi, dword ptr [rip + airplay_or_streams_data_36868c0]
	call qword ptr [rip + __inet_ntoa_ptr]
	mov edx, dword ptr [rip + airplay_client_ports]
	mov ecx, dword ptr [rip + airplay_or_streams_data_36868d0]
	sub rsp, 8
	mov rsi, rax
	lea rdi, [rip + aSetupSenderSCo]
	mov r8d, r12d
	mov r9d, r14d
	xor eax, eax
	push rbx
	call log_airplay_receiver
	add rsp, 16
	mov r14d, 200
.Lf6933:
	mov rbx, r13
	lea r12, [rbp - 4416]
.Lf693d:
	mov r15, qword ptr [rip + snprintf_ptr]
	mov r13, qword ptr [rbp - 80]
	cmp r14d, 414
	jle .Lf64dd
.Lf6955:
	cmp r14d, 415
	je .Lf697f
	cmp r14d, 455
	jne .Lf6973
	lea r8, [rip + aMethodNotValid]
	jmp .Lf5bea
.Lf6973:
	lea r8, [rip + aInternalServer]
	jmp .Lf5bea
.Lf697f:
	lea r8, [rip + aUnsupportedMed]
	jmp .Lf5bea
.Lf698b:
	mov rbx, qword ptr [rbp - 72]
	lea r14, [rbp - 3392]
	lea r15, [rbp - 688]
	lea r12, [rbp - 960]
	mov rdi, r13
	mov qword ptr [rbp - 80], r13
	mov rdx, r14
	mov rcx, r15
	mov r8, r12
	mov esi, ebx
	call parse_dmap_track_info
	mov rdx, r14
	lea rdi, [rip + aMetaSSS]
	mov rsi, r15
	mov rcx, r12
	xor eax, eax
	lea r14, [rbp - 1344]
	call log_airplay_receiver
	movzx eax, byte ptr [rbp - 688]
	or al, byte ptr [rbp - 3392]
	jne .Lf6aef
	cmp ebx, 400
	mov r15d, 400
	cmovb r15d, ebx
	test rbx, rbx
	je .Lf6aef
	mov r13, qword ptr [rbp - 80]
	mov r12d, 40
	xor ecx, ecx
	xor eax, eax
	mov dword ptr [rbp - 156], r15d
	jmp .Lf6a60
.Lf6a1c:
	xor eax, eax
.Lf6a1e:
	mov byte ptr [rbp + rax - 1344], 0
	lea rdi, [rip + aMetaEmptyDBDS]
	mov esi, ebx
	mov rcx, r14
	xor eax, eax
	call log_airplay_receiver
	mov r12, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 152]
	mov rax, qword ptr [rbp - 192]
	add r13, 40
	add r12, 40
	add rcx, -40
	cmp r15d, eax
	jbe .Lf6aef
.Lf6a60:
	cmp rbx, r12
	mov qword ptr [rbp - 56], r12
	mov edx, eax
	mov qword ptr [rbp - 152], rcx
	cmovb r12, rbx
	add rax, 40
	cmp ebx, eax
	mov qword ptr [rbp - 192], rax
	cmovb eax, ebx
	cmp eax, edx
	jbe .Lf6a1c
	add r12, rcx
	xor r15d, r15d
	xor r14d, r14d
	lea rbx, [rip + a02x]
	mov dword ptr [rbp - 160], edx
	.byte 0x66,0x90
.Lf6aa0:
	movzx ecx, byte ptr [r13 + r14]
	movsxd r15, r15d
	mov esi, 121
	mov rdx, rbx
	xor eax, eax
	lea rdi, [rbp + r15 - 1344]
	sub rsi, r15
	call qword ptr [rip + snprintf_ptr]
	add r15d, eax
	inc r14
	cmp r12, r14
	jne .Lf6aa0
	movsxd rax, r15d
	mov rbx, qword ptr [rbp - 72]
	mov r15d, dword ptr [rbp - 156]
	mov edx, dword ptr [rbp - 160]
	lea r14, [rbp - 1344]
	jmp .Lf6a1e
.Lf6aef:
	mov rax, qword ptr [rip + airplay_track_callbacks]
	mov r13, qword ptr [rbp - 80]
	movabs rbx, 4706896374008137031
	lea r12, [rbp - 4416]
	test rax, rax
	je .Lf6ced
	lea rdi, [rbp - 3392]
	lea rsi, [rbp - 688]
	lea rdx, [rbp - 960]
	call rax
	jmp .Lf6ced
.Lf6b30:
	movabs rax, 8796093022209
	lea rdi, [rbp - 3388]
	mov qword ptr [rip + airplay_stream_format], rax
	call qword ptr [rip + atoi_ptr]
	mov r15, qword ptr [rbp - 56]
	mov dword ptr [rip + airplay_sample_rate], eax
	jmp .Lf6d30
.Lf6b5d:
	mov rax, qword ptr [rbp - 72]
	mov r14d, 255
	lea rdi, [rbp - 1344]
	mov rsi, r13
	cmp eax, 255
	cmovb r14d, eax
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbp + r14 - 1344], 0
	lea r14, [rbp - 1344]
	lea rsi, [rip + aVolumeF]
	lea rdx, [rbp - 116]
	xor eax, eax
	mov rdi, r14
	call r15
	cmp eax, 1
	jne .Lf6c6a
	vmovss xmm0, dword ptr [rbp - 116]
	lea rdi, [rip + aVolume2fDb]
	mov al, 1
	vmovss dword ptr [rip + airplay_or_streams_int_367a7b0], xmm0
	vcvtss2sd xmm0, xmm0, xmm0
	call log_airplay_receiver
	mov rax, qword ptr [rip + airplay_or_streams_data_54a15f8]
	test rax, rax
	je .Lf6ced
	vmovd xmm0, dword ptr [rbp - 116]
	call rax
	jmp .Lf6ced
.Lf6bea:
	mov rax, qword ptr [rbp - 384]
	movabs rcx, 8100338992351898985
	xor r14d, r14d
	lea rdi, [rip + aArtSDBytes]
	lea rsi, [rbp - 384]
	mov rdx, qword ptr [rbp - 72]
	xor rax, rcx
	movzx ecx, word ptr [rbp - 376]
	xor rcx, 26469
	or rcx, rax
	setne r15b
	xor eax, eax
	call log_airplay_receiver
	mov rax, qword ptr [rip + airplay_extra_callback]
	test rax, rax
	je .Lf6ced
	mov rdx, qword ptr [rbp - 72]
	mov r14b, r15b
	mov edi, 0
	mov ecx, 0
	test r14d, r14d
	cmove rdi, r13
	mov esi, edx
	cmovne esi, ecx
	test rdx, rdx
	cmove rdi, rdx
	call rax
	jmp .Lf6ced
.Lf6c6a:
	mov rdi, r14
	lea rsi, [rip + aProgressUUU]
	lea rdx, [rbp - 60]
	lea rcx, [rbp - 172]
	lea r8, [rbp - 168]
	xor eax, eax
	call r15
	cmp eax, 3
	jne .Lf6ced
	mov eax, dword ptr [rbp - 172]
	mov ecx, dword ptr [rbp - 60]
	movabs rsi, 418293516410648
	lea rdi, [rip + aProgressUUMs]
	sub eax, ecx
	imul rdx, rax, 1000
	mulx r14, r14, rsi
	mov eax, dword ptr [rbp - 168]
	sub eax, ecx
	imul rdx, rax, 1000
	xor eax, eax
	mulx r15, r15, rsi
	mov esi, r14d
	mov edx, r15d
	call log_airplay_receiver
	mov rax, qword ptr [rip + airplay_or_streams_data_54a1600]
	test rax, rax
	je .Lf6ced
	mov edi, r14d
	mov esi, r15d
	call rax
.Lf6ced:
	mov r14d, 200
.Lf6cf3:
	mov r15, qword ptr [rip + snprintf_ptr]
	jmp .Lf5be3
.Lf6cff:
	mov ecx, dword ptr [rbp - 648]
	mov r15, qword ptr [rbp - 56]
	movabs rbx, 4706896374008137031
	lea r12, [rbp - 4416]
	mov dword ptr [rip + airplay_stream_format], 0
	mov dword ptr [rip + airplay_or_streams_data_367a7bc], eax
	mov dword ptr [rip + airplay_sample_rate], ecx
.Lf6d30:
	cmp byte ptr [r15], 0
	je .Lf6d66
	mov edx, 12
	mov rdi, r15
	lea rsi, [rip + aARsaaeskey]
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .Lf6da5
	mov rdi, r15
	mov esi, 10
	call qword ptr [rip + strchr_ptr]
	lea r15, [rax + 1]
	test rax, rax
	jne .Lf6d30
.Lf6d66:
	mov rsi, qword ptr [rbp - 56]
	jmp .Lf6d8d
.Lf6d6c:
	cmp byte ptr [rsi + 1], 61
	je .Lf6e8f
.Lf6d76:
	mov rdi, rsi
	mov esi, 10
	call qword ptr [rip + strchr_ptr]
	lea rsi, [rax + 1]
	test rax, rax
	je .Lf6d99
.Lf6d8d:
	movzx eax, byte ptr [rsi]
	cmp eax, 105
	je .Lf6d6c
	test eax, eax
	jne .Lf6d76
.Lf6d99:
	mov byte ptr [rbp - 3392], 0
	jmp .Lf6ed2
.Lf6da5:
	add r15, 12
	xor eax, eax
	jmp .Lf6dba
.Lf6dad:
	lea rax, [r12 + 1]
	cmp rax, 1024
	je .Lf6dd1
.Lf6dba:
	mov r12, rax
	movzx eax, byte ptr [r15 + rax]
	cmp eax, 13
	ja .Lf6dad
	mov ecx, 9217
	bt ecx, eax
	jae .Lf6dad
.Lf6dd1:
	lea r13, [rbp - 3392]
	mov rsi, r15
	mov rdx, r12
	mov rdi, r13
	call qword ptr [rip + memcpy_ptr]
	mov rdi, r13
	lea rsi, [rbp - 688]
	mov edx, 300
	mov byte ptr [rbp + r12 - 3392], 0
	.byte 0x67,0xe8,0x1b,0x30,0x00,0x00
	lea r12, [rbp - 4416]
	lea r15, [rip + aAAesiv]
	cmp eax, 256
	jne .Lf6e7c
	lea rdi, [rbp - 688]
	lea rsi, [rbp - 1344]
	mov edx, 32
	.byte 0x67,0xe8,0x3d,0x50,0x00,0x00
	mov r13, qword ptr [rbp - 56]
	cmp eax, 16
	jne .Lf6e7c
.Lf6e3c:
	cmp byte ptr [r13], 0
	je .Lf68a5
	mov edx, 8
	mov rdi, r13
	mov rsi, r15
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .Lf6f61
	mov rdi, r13
	mov esi, 10
	call qword ptr [rip + strchr_ptr]
	lea r13, [rax + 1]
	test rax, rax
	jne .Lf6e3c
	jmp .Lf68a5
.Lf6e7c:
	lea rdi, [rip + aAnnounceAesKey]
	xor eax, eax
	call log_airplay_receiver
	jmp .Lf68a5
.Lf6e8f:
	add rsi, 2
	xor eax, eax
	jmp .Lf6ea3
.Lf6e97:
	lea rax, [r14 + 1]
	cmp rax, 1024
	je .Lf6eb9
.Lf6ea3:
	mov r14, rax
	movzx eax, byte ptr [rsi + rax]
	cmp eax, 13
	ja .Lf6e97
	mov ecx, 9217
	bt ecx, eax
	jae .Lf6e97
.Lf6eb9:
	lea rdi, [rbp - 3392]
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbp + r14 - 3392], 0
.Lf6ed2:
	mov rax, qword ptr [rip + airplay_or_streams_data_54a1620]
	test rax, rax
	je .Lf6ee7
	lea rdi, [rbp - 3392]
	call rax
.Lf6ee7:
	mov ecx, dword ptr [rip + airplay_sample_rate]
	lea eax, [rcx - 192001]
	cmp eax, 4294783294
	ja .Lf6f09
	mov ecx, 44100
	mov dword ptr [rip + airplay_sample_rate], 44100
.Lf6f09:
	cmp dword ptr [rip + airplay_stream_format], 0
	lea rsi, [rip + aPcmL16]
	lea rax, [rip + aAlac]
	mov edx, dword ptr [rip + airplay_or_streams_data_367a7bc]
	lea r8, [rip + aAesEncrypted]
	lea rdi, [rip + aAnnounceSDFram]
	lea r9, [rbp - 3392]
	cmove rsi, rax
	cmp dword ptr [rip + is_airplay_alac_stream], 0
	lea rax, [rip + aClear]
	cmove r8, rax
	xor eax, eax
	call log_airplay_receiver
	mov r14d, 200
	jmp .Lf68a5
.Lf6f61:
	add r13, 8
	xor eax, eax
	jmp .Lf6f73
.Lf6f69:
	lea rax, [r15 + 1]
	cmp rax, 64
	je .Lf6f8b
.Lf6f73:
	mov r15, rax
	movzx eax, byte ptr [r13 + rax]
	cmp eax, 13
	ja .Lf6f69
	mov ecx, 9217
	bt ecx, eax
	jae .Lf6f69
.Lf6f8b:
	mov rsi, r13
	lea r13, [rbp - 960]
	mov rdx, r15
	mov rdi, r13
	call qword ptr [rip + memcpy_ptr]
	mov rdi, r13
	lea rsi, [rip + airplay_or_streams_data_367a878]
	mov edx, 16
	mov byte ptr [rbp + r15 - 960], 0
	.byte 0x67,0xe8,0x61,0x2e,0x00,0x00
	cmp eax, 16
	jne .Lf68a5
	lea rdi, [rip + airplay_or_streams_data_367a7c8]
	lea rsi, [rbp - 1344]
	.byte 0x67,0xe8,0xb4,0x33,0x00,0x00
	mov dword ptr [rip + is_airplay_alac_stream], 1
	jmp .Lf6d66
.Lf6feb:
	mov rsi, rax
	lea rdi, [rip + aRtspSenderSCon]
	xor eax, eax
	call log_airplay_receiver
.Lf6ffc:
	mov edi, r12d
	mov esi, 6
	mov edx, 1
	lea rcx, [rbp - 4928]
	mov r8d, 4
	call qword ptr [rip + setsockopt_ptr]
	mov edi, r12d
	xor r12d, r12d
	jmp .Lf5683
.Lf7027:
	lea rdi, [rip + aRtspSenderDisc]
	xor eax, eax
	call log_airplay_receiver
	jmp .Lf7050
.Lf7037:
	lea rdi, [rip + aRtspBadContent]
	lea rsi, [rbp - 224]
	xor eax, eax
	call log_airplay_receiver
	mov r14d, dword ptr [rbp - 44]
.Lf7050:
	mov r15, qword ptr [rbp - 128]
.Lf7054:
	mov edi, r14d
	call qword ptr [rip + close_ptr]
	call end_rtsp_session
	mov rbx, r13
	mov dword ptr [rip + airplay_or_streams_data_367a7bc], 0
	xor r12d, r12d
	mov edi, 4294967295
	lea r13, [rbp - 144]
	jmp .Lf5683
.Lf7083:
	mov edi, dword ptr [rbp - 44]
	mov r15, qword ptr [rbp - 128]
	lea rax, [rbp - 144]
	mov rbx, r13
	mov byte ptr [r14 + 2], 13
	mov r13, rax
	jmp .Lf5683
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size rtsp_server_thread, . - rtsp_server_thread
.endif

// Stops the RTSP thread, closes its socket and withdraws the announcement.
.ifndef FROM_C_stop_airplay_receiver_f70b0
	.section .text.stop_airplay_receiver_f70b0,"ax",@progbits
	.globl stop_airplay_receiver_f70b0
	.type stop_airplay_receiver_f70b0,@function
stop_airplay_receiver_f70b0:
	cmp dword ptr [rip + airplay_server_socket], 0
	js .Lf7106
	push rbp
	mov rbp, rsp
	mov dword ptr [rip + is_airplay_receiver_stopping], 1
	xor esi, esi
	mov rdi, qword ptr [rip + airplay_or_streams_data_54a1658]
	call qword ptr [rip + pthread_join_ptr]
	mov edi, dword ptr [rip + airplay_server_socket]
	call qword ptr [rip + close_ptr]
	cmp dword ptr [rip + airplay_or_streams_data_54a1660], 0
	mov dword ptr [rip + airplay_server_socket], 4294967295
	je .Lf7105
	.byte 0x67,0xe8,0x85,0x26,0x00,0x00
	mov dword ptr [rip + airplay_or_streams_data_54a1660], 0
.Lf7105:
	pop rbp
.Lf7106:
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
	.size stop_airplay_receiver_f70b0, . - stop_airplay_receiver_f70b0
.endif

// Returns the stream's sample rate, 44100 by default.
.ifndef FROM_C_get_airplay_sample_rate
	.section .text.get_airplay_sample_rate,"ax",@progbits
	.globl get_airplay_sample_rate
	.type get_airplay_sample_rate,@function
get_airplay_sample_rate:
	mov ecx, dword ptr [rip + airplay_sample_rate]
	mov eax, 44100
	test ecx, ecx
	cmovne eax, ecx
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
	.size get_airplay_sample_rate, . - get_airplay_sample_rate
.endif

// Sends a remote control command back to the sender.
.ifndef FROM_C_send_dacp_command
	.section .text.send_dacp_command,"ax",@progbits
	.globl send_dacp_command
	.type send_dacp_command,@function
send_dacp_command:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 728
	movzx ecx, byte ptr [rdi]
	mov rbx, rdi
	test cl, cl
	je .Lf7181
	lea rax, [rbx + 1]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf7160:
	lea edx, [rcx - 97]
	cmp dl, 26
	setb dl
	cmp cl, 95
	sete cl
	or cl, dl
	je .Lf74fe
	movzx ecx, byte ptr [rax]
	inc rax
	test cl, cl
	jne .Lf7160
.Lf7181:
	lea r14, [rip + airplay_receiver_lock]
	mov rdi, r14
	call qword ptr [rip + pthread_mutex_lock_ptr]
	vmovups ymm0, ymmword ptr [rip + dacp_active_remote]
	vmovups ymm1, ymmword ptr [rip + dacp_remote_id]
	mov rax, qword ptr [rip + dacp_client_ip]
	mov rdi, r14
	mov qword ptr [rbp - 64], rax
	vmovups ymmword ptr [rbp - 96], ymm0
	vmovups ymmword ptr [rbp - 128], ymm1
	vzeroupper
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	cmp byte ptr [rbp - 128], 0
	je .Lf74f0
	cmp dword ptr [rbp - 64], 0
	je .Lf74f0
	lea rdx, [rip + aItunesCtrlSDac]
	lea rdi, [rbp - 240]
	lea rcx, [rbp - 128]
	mov esi, 96
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov r15d, dword ptr [rbp - 60]
	test r15d, r15d
	jne .Lf7221
	mov esi, dword ptr [rip + airplay_or_streams_data_54a1648]
	lea rdi, [rbp - 240]
	mov edx, 1500
	.byte 0x67,0xe8,0xba,0x25,0x00,0x00
	mov dword ptr [rbp - 60], eax
	test eax, eax
	jle .Lf7521
.Lf7221:
	mov edi, 2
	mov esi, 1
	xor edx, edx
	call qword ptr [rip + socket_ptr]
	test eax, eax
	js .Lf7519
	mov r12d, eax
	movzx eax, word ptr [rbp - 60]
	vmovups xmm0, xmmword ptr [rip + block_ab7330]
	mov word ptr [rbp - 56], 512
	lea rcx, [rbp - 144]
	mov esi, 65535
	mov edx, 4102
	mov r8d, 16
	lea r13, [rbp - 88]
	mov edi, r12d
	movbe word ptr [rbp - 54], ax
	mov eax, dword ptr [rbp - 64]
	vmovaps xmmword ptr [rbp - 144], xmm0
	mov dword ptr [rbp - 52], eax
	mov qword ptr [rbp - 48], 0
	call qword ptr [rip + setsockopt_ptr]
	lea rsi, [rbp - 56]
	mov edi, r12d
	mov edx, 16
	call qword ptr [rip + connect_ptr]
	mov r14d, 4294967293
	test eax, eax
	jne .Lf7341
	mov edi, dword ptr [rbp - 52]
	call qword ptr [rip + __inet_ntoa_ptr]
	mov r9d, dword ptr [rbp - 60]
	lea r14, [rbp - 752]
	mov r8, rax
	lea rdx, [rip + aGetCtrlInt1SHt]
	mov esi, 256
	mov rcx, rbx
	xor eax, eax
	mov qword ptr [rsp], r13
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	movsxd r13, eax
	mov edi, r12d
	mov rsi, r14
	xor ecx, ecx
	mov rdx, r13
	call qword ptr [rip + send_ptr]
	mov r14d, 4294967293
	cmp rax, r13
	jne .Lf733d
	lea rsi, [rbp - 496]
	mov edx, 255
	mov edi, r12d
	xor ecx, ecx
	call qword ptr [rip + recv_ptr]
	lea rdi, [rbp - 487]
	cmp eax, 13
	jl .Lf733d
	and eax, 2147483647
	mov byte ptr [rbp + rax - 496], 0
	call qword ptr [rip + atoi_ptr]
	mov r14d, eax
.Lf733d:
	lea r13, [rbp - 88]
.Lf7341:
	mov edi, r12d
	call qword ptr [rip + close_ptr]
	test r15d, r15d
	je .Lf749b
	test r14d, r14d
	jg .Lf749b
	mov esi, dword ptr [rip + airplay_or_streams_data_54a1648]
	lea rdi, [rbp - 240]
	mov edx, 1500
	mov dword ptr [rbp - 60], 0
	.byte 0x67,0xe8,0x55,0x24,0x00,0x00
	mov dword ptr [rbp - 60], eax
	test eax, eax
	jle .Lf7521
	mov edi, 2
	mov esi, 1
	xor edx, edx
	call qword ptr [rip + socket_ptr]
	test eax, eax
	js .Lf7519
	mov r12d, eax
	movzx eax, word ptr [rbp - 60]
	vmovups xmm0, xmmword ptr [rip + block_ab7330]
	mov word ptr [rbp - 56], 512
	lea rcx, [rbp - 144]
	mov esi, 65535
	mov edx, 4102
	mov r8d, 16
	mov edi, r12d
	movbe word ptr [rbp - 54], ax
	mov eax, dword ptr [rbp - 64]
	vmovaps xmmword ptr [rbp - 144], xmm0
	mov dword ptr [rbp - 52], eax
	mov qword ptr [rbp - 48], 0
	call qword ptr [rip + setsockopt_ptr]
	lea rsi, [rbp - 56]
	mov edi, r12d
	mov edx, 16
	call qword ptr [rip + connect_ptr]
	test eax, eax
	jne .Lf7492
	mov edi, dword ptr [rbp - 52]
	call qword ptr [rip + __inet_ntoa_ptr]
	mov r9d, dword ptr [rbp - 60]
	mov qword ptr [rsp], r13
	lea r13, [rbp - 752]
	mov r8, rax
	lea rdx, [rip + aGetCtrlInt1SHt]
	mov esi, 256
	mov rcx, rbx
	xor eax, eax
	mov rdi, r13
	call qword ptr [rip + snprintf_ptr]
	movsxd r15, eax
	mov edi, r12d
	mov rsi, r13
	xor ecx, ecx
	mov rdx, r15
	call qword ptr [rip + send_ptr]
	cmp rax, r15
	jne .Lf7492
	lea rsi, [rbp - 496]
	mov edx, 255
	mov edi, r12d
	xor ecx, ecx
	call qword ptr [rip + recv_ptr]
	cmp eax, 13
	jl .Lf7492
	and eax, 2147483647
	lea rdi, [rbp - 487]
	mov byte ptr [rbp + rax - 496], 0
	call qword ptr [rip + atoi_ptr]
	mov r14d, eax
.Lf7492:
	mov edi, r12d
	call qword ptr [rip + close_ptr]
.Lf749b:
	lea rdi, [rip + airplay_receiver_lock]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	lea rdi, [rip + dacp_remote_id]
	lea rsi, [rbp - 128]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	jne .Lf74cd
	xor eax, eax
	test r14d, r14d
	jle .Lf74c7
	mov eax, dword ptr [rbp - 60]
.Lf74c7:
	mov dword ptr [rip + airplay_or_streams_data_54a16a8], eax
.Lf74cd:
	lea rdi, [rip + airplay_receiver_lock]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	lea rdi, [rip + aDacpSD]
	mov rsi, rbx
	mov edx, r14d
	xor eax, eax
	call log_airplay_receiver
	jmp .Lf7504
.Lf74f0:
	lea rdi, [rip + aDacpNoSenderWi]
	xor eax, eax
	call log_airplay_receiver
.Lf74fe:
	mov r14d, 4294967295
.Lf7504:
	mov eax, r14d
	add rsp, 728
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf7519:
	mov r14d, 4294967293
	jmp .Lf7504
.Lf7521:
	lea rdi, [rip + aDacpSNotFound]
	lea rsi, [rbp - 240]
	xor eax, eax
	call log_airplay_receiver
	mov r14d, 4294967294
	jmp .Lf7504
	int3
	int3
	.size send_dacp_command, . - send_dacp_command
.endif

// Stops the audio thread, closes the sockets and frees the session.
.ifndef FROM_C_end_rtsp_session
	.section .text.end_rtsp_session,"ax",@progbits
	.globl end_rtsp_session
	.type end_rtsp_session,@function
end_rtsp_session:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp dword ptr [rip + is_airplay_session_running], 0
	je .Lf7588
	mov dword ptr [rip + is_airplay_session_running], 0
	xor esi, esi
	mov rdi, qword ptr [rip + airplay_rtp_thread]
	call qword ptr [rip + pthread_join_ptr]
	mov esi, dword ptr [rip + airplay_or_streams_data_3686910]
	mov edx, dword ptr [rip + airplay_or_streams_data_3686918]
	mov ecx, dword ptr [rip + airplay_or_streams_data_3686914]
	lea rdi, [rip + aSessionEndedUP]
	xor eax, eax
	call log_airplay_receiver
.Lf7588:
	mov edi, dword ptr [rip + airplay_control_port_socket]
	test edi, edi
	js .Lf7598
	call qword ptr [rip + close_ptr]
.Lf7598:
	mov edi, dword ptr [rip + airplay_or_streams_data_36868b4]
	test edi, edi
	js .Lf75a8
	call qword ptr [rip + close_ptr]
.Lf75a8:
	mov edi, dword ptr [rip + airplay_resend_socket]
	test edi, edi
	js .Lf75b8
	call qword ptr [rip + close_ptr]
.Lf75b8:
	mov dword ptr [rip + airplay_resend_socket], 4294967295
	mov qword ptr [rip + airplay_control_port_socket], -1
	mov rbx, qword ptr [rip + free_ptr]
	mov rdi, qword ptr [rip + airplay_packet_buffers]
	call rbx
	mov rdi, qword ptr [rip + airplay_or_streams_data_36868f8]
	call rbx
	vxorps xmm0, xmm0, xmm0
	mov rax, qword ptr [rip + airplay_log_callbacks]
	vmovups xmmword ptr [rip + airplay_packet_buffers], xmm0
	cmp dword ptr [rip + is_airplay_timeout_armed], 0
	setne cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .Lf7612
	call rax
.Lf7612:
	mov dword ptr [rip + is_airplay_timeout_armed], 0
	mov qword ptr [rip + airplay_client_ports], 0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	.size end_rtsp_session, . - end_rtsp_session
.endif

// Copies the value of a named request header.
.ifndef FROM_C_get_rtsp_header
	.section .text.get_rtsp_header,"ax",@progbits
	.globl get_rtsp_header
	.type get_rtsp_header,@function
get_rtsp_header:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	mov rdi, rsi
	mov r12d, ecx
	mov r14, rdx
	mov r15, rsi
	call qword ptr [rip + strlen_ptr]
	lea rsi, [rip + reject]
	mov rdi, rbx
	mov r13, rax
	call qword ptr [rip + strstr_ptr]
	mov rbx, rax
	xor eax, eax
	test rbx, rbx
	je .Lf7723
	mov qword ptr [rbp - 56], r14
	mov r14, qword ptr [rip + strstr_ptr]
	mov qword ptr [rbp - 48], r12
	jmp .Lf76a5
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf7690:
	mov rdi, r12
	lea rsi, [rip + reject]
	call r14
	mov rbx, rax
	test rax, rax
	je .Lf7721
.Lf76a5:
	lea r12, [rbx + 2]
	mov rsi, r15
	mov rdx, r13
	mov rdi, r12
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	jne .Lf7690
	cmp byte ptr [r12 + r13], 58
	jne .Lf7690
	lea rax, [r13 + rbx + 3]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf76d0:
	cmp byte ptr [rax], 32
	lea rax, [rax + 1]
	je .Lf76d0
	mov rdx, qword ptr [rbp - 48]
	mov r14, qword ptr [rbp - 56]
	lea rsi, [rax - 1]
	xor ebx, ebx
	lea ecx, [rdx - 1]
	mov edx, edx
	.byte 0x0f,0x1f,0x40,0x00
.Lf76f0:
	movzx edi, byte ptr [rax + rbx - 1]
	test edi, edi
	je .Lf7709
	cmp edi, 13
	je .Lf7709
	inc rbx
	cmp rdx, rbx
	jne .Lf76f0
	mov rbx, rcx
.Lf7709:
	mov rdi, r14
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [r14 + rbx], 0
	mov eax, 1
	jmp .Lf7723
.Lf7721:
	xor eax, eax
.Lf7723:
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
	int3
	int3
	int3
	int3
	.size get_rtsp_header, . - get_rtsp_header
.endif

// Opens a UDP socket on a free port and returns the port.
.ifndef FROM_C_bind_udp_port
	.section .text.bind_udp_port,"ax",@progbits
	.globl bind_udp_port
	.type bind_udp_port,@function
bind_udp_port:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov r14, rdi
	mov edi, 2
	mov esi, 2
	xor edx, edx
	call qword ptr [rip + socket_ptr]
	test eax, eax
	js .Lf77ce
	vmovups xmm0, xmmword ptr [rip + airplay_or_streams_block_ab7b30]
	lea rcx, [rbp - 20]
	mov edi, eax
	mov esi, 65535
	mov edx, 4098
	mov r8d, 4
	mov ebx, eax
	mov dword ptr [rbp - 24], 16
	mov dword ptr [rbp - 20], 524288
	vmovaps xmmword ptr [rbp - 48], xmm0
	call qword ptr [rip + setsockopt_ptr]
	lea rsi, [rbp - 48]
	mov edi, ebx
	mov edx, 16
	call qword ptr [rip + bind_ptr]
	test eax, eax
	jne .Lf77c6
	lea rsi, [rbp - 48]
	lea rdx, [rbp - 24]
	mov edi, ebx
	call qword ptr [rip + getsockname_ptr]
	test eax, eax
	je .Lf77de
.Lf77c6:
	mov edi, ebx
	call qword ptr [rip + close_ptr]
.Lf77ce:
	mov ebx, 4294967295
.Lf77d3:
	mov eax, ebx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
.Lf77de:
	movbe ax, word ptr [rbp - 46]
	movzx eax, ax
	mov dword ptr [r14], eax
	jmp .Lf77d3
	int3
	int3
	int3
	int3
	.size bind_udp_port, . - bind_udp_port
.endif

// Receives audio, control and timing packets of the AirPlay session.
.ifndef FROM_C_rtp_receive_thread
	.section .text.rtp_receive_thread,"ax",@progbits
	.globl rtp_receive_thread
	.type rtp_receive_thread,@function
rtp_receive_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	lea rsi, [rbp - 80]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	mov rax, qword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 72]
	cmp dword ptr [rip + is_airplay_session_running], 0
	je .Lf7c1c
	movabs rcx, 4835703278458516699
	imul r14, rax, 1000
	lea rax, [rbp - 112]
	lea r13, [rip + airplay_or_streams_data_54a16b0]
	lea r12, [rbp - 160]
	mulx rcx, rcx, rcx
	mov qword ptr [rbp - 120], 0
	shr rcx, 18
	add r14, rcx
	jmp .Lf786d
	.byte 0x66,0x90
.Lf7860:
	cmp dword ptr [rip + is_airplay_session_running], 0
	je .Lf7c1c
.Lf786d:
	mov edi, 4
	lea rsi, [rbp - 80]
	mov rbx, rax
	vzeroupper
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 80], 1000
	mulx r15, r15, qword ptr [rbp - 72]
	shr r15, 18
	add r15, rax
	cmp r15, qword ptr [rbp - 120]
	jb .Lf797b
	cmp dword ptr [rip + airplay_or_streams_data_36868d0], 0
	je .Lf797b
	vmovups ymm0, ymmword ptr [rip + airplay_or_streams_block_aea540]
	xor edi, edi
	mov rsi, rbx
	mov qword ptr [rbp - 128], r14
	mov r14, rbx
	vmovups ymmword ptr [rbp - 80], ymm0
	vzeroupper
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 104]
	mov eax, dword ptr [rbp - 112]
	movabs rcx, 19342813113834067
	shl rdx, 32
	shr rdx, 9
	mulx rcx, rcx, rcx
	mov edx, 2208988800
	vmovups xmm0, xmmword ptr [rip + airplay_client_address]
	mov edi, dword ptr [rip + airplay_resend_socket]
	add eax, edx
	mov edx, eax
	shr edx, 24
	shr rcx, 11
	mov byte ptr [rbp - 56], dl
	mov edx, ecx
	shr edx, 24
	mov byte ptr [rbp - 52], dl
	mov edx, eax
	shr edx, 16
	mov byte ptr [rbp - 55], dl
	mov edx, ecx
	vmovaps xmmword ptr [rbp - 112], xmm0
	shr edx, 16
	mov byte ptr [rbp - 51], dl
	mov byte ptr [rbp - 54], ah
	mov byte ptr [rbp - 50], ch
	mov byte ptr [rbp - 53], al
	mov eax, dword ptr [rip + airplay_or_streams_data_36868d0]
	mov byte ptr [rbp - 49], cl
	movbe word ptr [rbp - 110], ax
	test eax, eax
	jle .Lf796c
	mov edx, 32
	lea rsi, [rbp - 80]
	xor ecx, ecx
	mov r8, r14
	mov r9d, 16
	call qword ptr [rip + sendto_ptr]
.Lf796c:
	mov r14, qword ptr [rbp - 128]
	lea rax, [r15 + 3000]
	mov qword ptr [rbp - 120], rax
.Lf797b:
	mov rax, r15
	sub rax, r14
	cmp rax, 30000
	jb .Lf79b5
	cmp dword ptr [rip + is_airplay_timeout_armed], 0
	je .Lf79b5
	mov esi, dword ptr [rip + airplay_or_streams_data_3686910]
	mov edx, dword ptr [rip + airplay_or_streams_data_3686918]
	mov ecx, dword ptr [rip + airplay_or_streams_data_3686914]
	lea rdi, [rip + aRtpUPacketsURe]
	xor eax, eax
	call log_airplay_receiver
	mov r14, r15
.Lf79b5:
	mov eax, dword ptr [rip + airplay_control_port_socket]
	mov rdi, rbx
	mov esi, 3
	mov edx, 100
	mov dword ptr [rbp - 112], eax
	mov eax, dword ptr [rip + airplay_or_streams_data_36868b4]
	mov dword ptr [rbp - 108], 1
	mov dword ptr [rbp - 104], eax
	mov eax, dword ptr [rip + airplay_resend_socket]
	mov dword ptr [rbp - 100], 1
	mov dword ptr [rbp - 96], eax
	mov dword ptr [rbp - 92], 1
	call qword ptr [rip + poll_ptr]
	cmp dword ptr [rip + is_airplay_flush_pending], 0
	je .Lf7aa3
	mov dword ptr [rip + is_airplay_flush_pending], 0
	vxorps xmm0, xmm0, xmm0
	mov rcx, qword ptr [rip + airplay_or_streams_data_36868f8]
	vmovups ymmword ptr [rcx + 480], ymm0
	vmovups ymmword ptr [rcx + 448], ymm0
	vmovups ymmword ptr [rcx + 416], ymm0
	vmovups ymmword ptr [rcx + 384], ymm0
	vmovups ymmword ptr [rcx + 352], ymm0
	vmovups ymmword ptr [rcx + 320], ymm0
	vmovups ymmword ptr [rcx + 288], ymm0
	vmovups ymmword ptr [rcx + 256], ymm0
	vmovups ymmword ptr [rcx + 224], ymm0
	vmovups ymmword ptr [rcx + 192], ymm0
	vmovups ymmword ptr [rcx + 160], ymm0
	vmovups ymmword ptr [rcx + 128], ymm0
	vmovups ymmword ptr [rcx + 96], ymm0
	vmovups ymmword ptr [rcx + 64], ymm0
	vmovups ymmword ptr [rcx + 32], ymm0
	vmovups ymmword ptr [rcx], ymm0
	mov dword ptr [rip + has_airplay_audio_arrived], 0
	mov ecx, dword ptr [rip + airplay_or_streams_int_36868ec]
	mov dword ptr [rip + airplay_packet_stats], ecx
.Lf7aa3:
	test eax, eax
	mov rax, rbx
	jle .Lf7860
	xor r15d, r15d
	jmp .Lf7ad1
.Lf7ab3:
	mov rdi, r13
	mov esi, eax
	xor edx, edx
.Lf7aba:
	call handle_rtp_audio_packet
	nop
.Lf7ac0:
	mov rax, rbx
.Lf7ac3:
	add r15, 8
	cmp r15, 24
	je .Lf7860
.Lf7ad1:
	test byte ptr [rbp + r15 - 106], 1
	je .Lf7ac3
	mov edi, dword ptr [rbp + r15 - 112]
	mov edx, 16400
	mov rsi, r13
	xor ecx, ecx
	mov r8, r12
	lea r9, [rbp - 84]
	mov dword ptr [rbp - 84], 16
	vzeroupper
	call qword ptr [rip + recvfrom_ptr]
	cmp rax, 4
	jl .Lf7ac0
	mov ecx, dword ptr [rbp - 156]
	cmp ecx, dword ptr [rip + airplay_or_streams_data_36868c0]
	jne .Lf7ac0
	test r15, r15
	je .Lf7ab3
	movzx ecx, byte ptr [rip + airplay_or_streams_byte_54a16b1]
	and cl, 127
	cmp r15, 8
	sete dl
	cmp cl, 86
	sete sil
	and sil, dl
	cmp sil, 1
	jne .Lf7b4f
	add eax, -4
	lea rdi, [rip + airplay_or_streams_data_54a16b4]
	mov edx, 1
	mov esi, eax
	jmp .Lf7aba
.Lf7b4f:
	cmp rax, 32
	jb .Lf7ac0
	cmp r15, 16
	jne .Lf7ac0
	cmp cl, 82
	jne .Lf7ac0
	vmovups ymm0, ymmword ptr [rip + airplay_or_streams_block_ae9c80]
	mov rax, qword ptr [rip + airplay_or_streams_long_54a16c8]
	xor edi, edi
	lea rsi, [rbp - 144]
	vmovups ymmword ptr [rbp - 80], ymm0
	mov qword ptr [rbp - 72], rax
	vzeroupper
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 136]
	mov eax, dword ptr [rbp - 144]
	movabs rcx, 19342813113834067
	lea rsi, [rbp - 80]
	mov r8, r12
	shl rdx, 32
	shr rdx, 9
	mulx rcx, rcx, rcx
	mov edx, 2208988800
	mov edi, dword ptr [rip + airplay_resend_socket]
	mov r9d, dword ptr [rbp - 84]
	add eax, edx
	mov edx, eax
	shr edx, 24
	shr rcx, 11
	mov byte ptr [rbp - 64], dl
	mov edx, ecx
	shr edx, 24
	mov byte ptr [rbp - 60], dl
	mov edx, eax
	shr edx, 16
	mov byte ptr [rbp - 63], dl
	mov edx, ecx
	shr edx, 16
	mov byte ptr [rbp - 59], dl
	mov byte ptr [rbp - 62], ah
	mov byte ptr [rbp - 58], ch
	mov byte ptr [rbp - 61], al
	mov byte ptr [rbp - 57], cl
	mov edx, 32
	xor ecx, ecx
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rbp - 56], rax
	call qword ptr [rip + sendto_ptr]
	jmp .Lf7ac0
.Lf7c1c:
	xor eax, eax
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size rtp_receive_thread, . - rtp_receive_thread
.endif

// Orders, decrypts and decodes an audio packet and requests missing ones.
.ifndef FROM_C_handle_rtp_audio_packet
	.section .text.handle_rtp_audio_packet,"ax",@progbits
	.globl handle_rtp_audio_packet
	.type handle_rtp_audio_packet,@function
handle_rtp_audio_packet:
	cmp esi, 13
	jl .Lf81eb
	movzx eax, byte ptr [rdi + 1]
	and al, 127
	cmp al, 96
	jne .Lf81eb
	test edx, edx
	jne .Lf7c56
	mov eax, dword ptr [rdi + 4]
	movbe dword ptr [rip + airplay_start_timestamp], eax
.Lf7c56:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	movbe r13w, word ptr [rdi + 2]
	mov eax, dword ptr [rip + airplay_packet_stats]
	test eax, eax
	js .Lf7c8c
	cmp r13w, ax
	js .Lf81dd
	mov dword ptr [rip + airplay_packet_stats], 4294967295
.Lf7c8c:
	cmp dword ptr [rip + has_airplay_audio_arrived], 0
	je .Lf7c9e
	movzx eax, word ptr [rip + airplay_next_sequence]
	jmp .Lf7cbb
.Lf7c9e:
	mov eax, r13d
	mov dword ptr [rip + has_airplay_audio_arrived], 1
	mov word ptr [rip + airplay_last_sequence], r13w
	mov word ptr [rip + airplay_next_sequence], r13w
.Lf7cbb:
	mov ecx, r13d
	sub cx, ax
	js .Lf81dd
	movzx r12d, r13w
	cmp cx, 127
	jbe .Lf7d9a
	movzx eax, ax
	lea rcx, [rip + aRtpJumpUUResyn]
	mov rbx, rdi
	mov r14d, esi
	mov r15d, edx
	mov edx, r12d
	mov esi, eax
	mov rdi, rcx
	xor eax, eax
	call log_airplay_receiver
	mov rax, qword ptr [rip + airplay_or_streams_data_36868f8]
	vpxor xmm0, xmm0, xmm0
	mov rdi, rbx
	mov esi, r14d
	mov edx, r15d
	vmovdqu ymmword ptr [rax + 480], ymm0
	vmovdqu ymmword ptr [rax + 448], ymm0
	vmovdqu ymmword ptr [rax + 416], ymm0
	vmovdqu ymmword ptr [rax + 384], ymm0
	vmovdqu ymmword ptr [rax + 352], ymm0
	vmovdqu ymmword ptr [rax + 320], ymm0
	vmovdqu ymmword ptr [rax + 288], ymm0
	vmovdqu ymmword ptr [rax + 256], ymm0
	vmovdqu ymmword ptr [rax + 224], ymm0
	vmovdqu ymmword ptr [rax + 192], ymm0
	vmovdqu ymmword ptr [rax + 160], ymm0
	vmovdqu ymmword ptr [rax + 128], ymm0
	vmovdqu ymmword ptr [rax + 96], ymm0
	vmovdqu ymmword ptr [rax + 64], ymm0
	vmovdqu ymmword ptr [rax + 32], ymm0
	vmovdqu ymmword ptr [rax], ymm0
	mov dword ptr [rip + has_airplay_audio_arrived], 1
	mov word ptr [rip + airplay_last_sequence], r13w
	mov word ptr [rip + airplay_next_sequence], r13w
	jmp .Lf7da1
.Lf7d9a:
	mov rax, qword ptr [rip + airplay_or_streams_data_36868f8]
.Lf7da1:
	mov r14d, r12d
	and r14d, 127
	cmp dword ptr [rax + 4*r14], 0
	jne .Lf81dd
	cmp esi, 16396
	ja .Lf81dd
	add esi, -12
	add rdi, 12
	lea r15, [rip + airplay_decrypted_packet]
	mov dword ptr [rbp - 84], edx
	mov ebx, esi
	mov dword ptr [rbp - 52], esi
	mov rsi, rdi
	mov rdi, r15
	mov rdx, rbx
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	cmp dword ptr [rip + is_airplay_alac_stream], 0
	je .Lf7e0e
	lea rdi, [rip + airplay_or_streams_data_367a7c8]
	lea rsi, [rip + airplay_or_streams_data_367a878]
	lea rdx, [rip + airplay_decrypted_packet]
	mov rcx, rbx
	.byte 0x67,0xe8,0xc2,0x27,0x00,0x00
.Lf7e0e:
	movsxd r8, dword ptr [rip + airplay_or_streams_data_367a7bc]
	lea esi, [4*r14]
	mov rcx, qword ptr [rip + airplay_packet_buffers]
	imul rsi, r8
	cmp dword ptr [rip + airplay_stream_format], 0
	lea rbx, [rcx + rsi]
	je .Lf7e9b
	mov eax, dword ptr [rbp - 52]
	mov r10d, eax
	shr r10d, 2
	cmp r10d, r8d
	cmovge r10d, r8d
	test r10d, r10d
	jle .Lf7ec6
	lea eax, [r10 + r10]
	cmp r10d, 4
	jb .Lf7e6f
	lea rdx, [r15 + 2*rax]
	cmp rbx, rdx
	jae .Lf81ef
	lea rdx, [rbx + 2*rax]
	cmp rdx, r15
	jbe .Lf81ef
.Lf7e6f:
	xor edx, edx
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf7e80:
	movzx ecx, word ptr [r15 + 2*rdx]
	movbe word ptr [rbx + 2*rdx], cx
	inc rdx
	cmp rax, rdx
	jne .Lf7e80
.Lf7e93:
	mov r15d, r10d
	jmp .Lf7f5b
.Lf7e9b:
	mov edx, dword ptr [rbp - 52]
	lea rdi, [rip + airplay_or_streams_data_367a888]
	lea rsi, [rip + airplay_decrypted_packet]
	mov rcx, rbx
	.byte 0x67,0xe8,0x7b,0x57,0x00,0x00
	mov r15d, eax
	mov qword ptr [rbp - 96], rax
	test eax, eax
	jg .Lf7f5b
	jmp .Lf7eca
.Lf7ec6:
	mov qword ptr [rbp - 96], r10
.Lf7eca:
	lea rsi, [rbp - 80]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 80], 1000
	xor r15d, r15d
	mulx rcx, rcx, qword ptr [rbp - 72]
	shr rcx, 18
	add rcx, rax
	sub rcx, qword ptr [rip + airplay_or_streams_long_54a96d0]
	cmp rcx, 5001
	jb .Lf7f5b
	lea rsi, [rbp - 80]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 80], 1000
	lea rdi, [rip + aRtpDecodeFaile]
	xor r15d, r15d
	mulx rcx, rcx, qword ptr [rbp - 72]
	mov edx, r12d
	mov rsi, qword ptr [rbp - 96]
	shr rcx, 18
	add rcx, rax
	xor eax, eax
	mov qword ptr [rip + airplay_or_streams_long_54a96d0], rcx
	mov ecx, dword ptr [rbp - 52]
	call log_airplay_receiver
.Lf7f5b:
	mov edx, dword ptr [rbp - 84]
	inc dword ptr [rip + airplay_or_streams_data_3686910]
	add dword ptr [rip + airplay_or_streams_data_3686918], edx
	test r15d, r15d
	jne .Lf7f92
	movsxd rdx, dword ptr [rip + airplay_or_streams_data_367a7bc]
	mov rdi, rbx
	xor esi, esi
	shl rdx, 2
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov edx, dword ptr [rbp - 84]
	mov r15d, dword ptr [rip + airplay_or_streams_data_367a7bc]
.Lf7f92:
	mov rax, qword ptr [rip + airplay_or_streams_data_36868f8]
	mov ecx, r13d
	mov dword ptr [rax + 4*r14], r15d
	movzx esi, word ptr [rip + airplay_last_sequence]
	sub ecx, esi
	test cx, cx
	jle .Lf8054
	mov r10d, dword ptr [rip + airplay_client_ports]
	test edx, edx
	sete dil
	dec cx
	setne r8b
	test r10d, r10d
	setne r9b
	and r9b, dil
	and r9b, r8b
	cmp r9b, 1
	jne .Lf804c
	movzx ebx, word ptr [rip + airplay_sequence_cursor]
	mov word ptr [rbp - 48], 54656
	lea edx, [rsi + 1]
	inc sil
	mov byte ptr [rbp - 46], bh
	mov byte ptr [rbp - 45], bl
	inc ebx
	mov byte ptr [rbp - 44], dh
	mov byte ptr [rbp - 43], sil
	mov byte ptr [rbp - 42], ch
	mov byte ptr [rbp - 41], cl
	mov word ptr [rip + airplay_sequence_cursor], bx
	vmovdqu xmm0, xmmword ptr [rip + airplay_client_address]
	mov edi, dword ptr [rip + airplay_or_streams_data_36868b4]
	vmovdqa xmmword ptr [rbp - 80], xmm0
	movbe word ptr [rbp - 78], r10w
	test r10d, r10d
	jle .Lf804c
	lea rsi, [rbp - 48]
	lea r8, [rbp - 80]
	mov edx, 8
	xor ecx, ecx
	mov r9d, 16
	vzeroupper
	call qword ptr [rip + sendto_ptr]
	mov rax, qword ptr [rip + airplay_or_streams_data_36868f8]
.Lf804c:
	mov word ptr [rip + airplay_last_sequence], r13w
.Lf8054:
	movzx ecx, word ptr [rip + airplay_next_sequence]
	mov r14d, 4096
	lea rbx, [rip + airplay_or_streams_data_54a96e0]
	jmp .Lf807f
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lf8070:
	inc dword ptr [rip + airplay_or_streams_data_3686914]
	inc ecx
	mov word ptr [rip + airplay_next_sequence], cx
.Lf807f:
	mov edi, ecx
	and edi, 127
	mov esi, dword ptr [rax + 4*rdi]
	test esi, esi
	je .Lf8100
	mov rdx, qword ptr [rip + airplay_or_streams_data_54a15e8]
	jmp .Lf80ef
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf80a0:
	movsxd rax, dword ptr [rip + airplay_or_streams_data_367a7bc]
	mov edi, r15d
	shl edi, 2
	imul rdi, rax
	add rdi, qword ptr [rip + airplay_packet_buffers]
	vzeroupper
	call rdx
	movzx ecx, word ptr [rip + airplay_next_sequence]
	mov rdx, qword ptr [rip + airplay_or_streams_data_54a15e8]
	mov rax, qword ptr [rip + airplay_or_streams_data_36868f8]
.Lf80d2:
	inc ecx
	mov dword ptr [rax + 4*r15], 0
	mov edi, ecx
	mov word ptr [rip + airplay_next_sequence], cx
	and edi, 127
	mov esi, dword ptr [rax + 4*rdi]
	test esi, esi
	je .Lf8100
.Lf80ef:
	movzx r15d, di
	test rdx, rdx
	jne .Lf80a0
	xor edx, edx
	jmp .Lf80d2
	.byte 0x0f,0x1f,0x40,0x00
.Lf8100:
	movzx edx, word ptr [rip + airplay_last_sequence]
	sub edx, ecx
	cmp dx, 63
	jle .Lf814a
	mov rdx, qword ptr [rip + airplay_or_streams_data_54a15e8]
	test rdx, rdx
	je .Lf8070
	mov esi, dword ptr [rip + airplay_or_streams_data_367a7bc]
	mov rdi, rbx
	cmp esi, 4096
	cmovge esi, r14d
	vzeroupper
	call rdx
	movzx ecx, word ptr [rip + airplay_next_sequence]
	mov rax, qword ptr [rip + airplay_or_streams_data_36868f8]
	jmp .Lf8070
.Lf814a:
	cmp dx, 32
	jl .Lf81dd
	cmp word ptr [rip + airplay_or_streams_short_368690a], cx
	mov eax, dword ptr [rip + airplay_client_ports]
	setne dl
	test eax, eax
	setne sil
	and sil, dl
	cmp sil, 1
	jne .Lf81dd
	movzx edx, word ptr [rip + airplay_sequence_cursor]
	mov word ptr [rbp - 48], 54656
	mov byte ptr [rbp - 46], dh
	mov byte ptr [rbp - 45], dl
	inc edx
	mov byte ptr [rbp - 44], ch
	mov byte ptr [rbp - 43], cl
	mov word ptr [rbp - 42], 256
	mov word ptr [rip + airplay_sequence_cursor], dx
	mov word ptr [rip + airplay_or_streams_short_368690a], cx
	vmovdqu xmm0, xmmword ptr [rip + airplay_client_address]
	mov edi, dword ptr [rip + airplay_or_streams_data_36868b4]
	vmovdqa xmmword ptr [rbp - 80], xmm0
	movbe word ptr [rbp - 78], ax
	test eax, eax
	jle .Lf81dd
	lea rsi, [rbp - 48]
	lea r8, [rbp - 80]
	mov edx, 8
	xor ecx, ecx
	mov r9d, 16
	vzeroupper
	call qword ptr [rip + sendto_ptr]
.Lf81dd:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.Lf81eb:
	vzeroupper
	ret
.Lf81ef:
	cmp r10d, 32
	jae .Lf81fc
	xor edx, edx
	jmp .Lf8334
.Lf81fc:
	vmovq xmm0, qword ptr [rip + airplay_or_streams_block_ab95a0]
	vmovdqa xmm1, xmmword ptr [rip + block_aed460]
	mov edi, eax
	mov edx, eax
	lea r8, [rsi + rcx + 96]
	xor r9d, r9d
	shr edi, 6
	and edx, 2147483584
	shl edi, 7
.Lf8224:
	vmovdqa xmm2, xmmword ptr [r9 + r15]
	vmovdqa xmm3, xmmword ptr [r9 + r15 + 16]
	vmovdqa xmm4, xmmword ptr [r9 + r15 + 32]
	vmovdqa xmm5, xmmword ptr [r9 + r15 + 48]
	vmovdqa xmm7, xmmword ptr [r9 + r15 + 64]
	vmovdqu ymm9, ymmword ptr [r9 + r15 + 96]
	vpshufb xmm3, xmm3, xmm0
	vpshufb xmm2, xmm2, xmm0
	vpand xmm6, xmm4, xmm1
	vpshufb xmm4, xmm4, xmm0
	vpand xmm8, xmm7, xmm1
	vpshufb xmm7, xmm7, xmm0
	vpsllw ymm9, ymm9, 8
	vpunpcklqdq xmm2, xmm2, xmm3
	vpand xmm3, xmm5, xmm1
	vpshufb xmm5, xmm5, xmm0
	vpunpcklqdq xmm4, xmm4, xmm5
	vmovdqa xmm5, xmmword ptr [r9 + r15 + 80]
	vpackuswb xmm3, xmm6, xmm3
	vpmovzxbw ymm2, xmm2
	vpmovzxbw ymm3, xmm3
	vpmovzxbw ymm4, xmm4
	vpsllw ymm3, ymm3, 8
	vpor ymm3, ymm3, ymm4
	vpand xmm6, xmm5, xmm1
	vpshufb xmm5, xmm5, xmm0
	vpackuswb xmm6, xmm8, xmm6
	vpunpcklqdq xmm5, xmm7, xmm5
	vmovdqa xmm7, xmmword ptr [r9 + r15 + 112]
	vmovdqa xmm8, xmmword ptr [r9 + r15 + 96]
	vpmovzxbw ymm6, xmm6
	vpmovzxbw ymm4, xmm5
	vpsllw ymm6, ymm6, 8
	vpor ymm4, ymm6, ymm4
	vpshufb xmm7, xmm7, xmm0
	vpshufb xmm8, xmm8, xmm0
	vpunpcklqdq xmm7, xmm8, xmm7
	vmovdqu ymm8, ymmword ptr [r9 + r15]
	vpmovzxbw ymm5, xmm7
	vpor ymm5, ymm9, ymm5
	vpsllw ymm8, ymm8, 8
	vpor ymm2, ymm8, ymm2
	vmovdqu ymmword ptr [r8 + r9 - 96], ymm2
	vmovdqu ymmword ptr [r8 + r9 - 64], ymm3
	vmovdqu ymmword ptr [r8 + r9 - 32], ymm4
	vmovdqu ymmword ptr [r8 + r9], ymm5
	sub r9, -128
	cmp rdi, r9
	jne .Lf8224
	cmp edx, eax
	je .Lf7e93
	test al, 56
	je .Lf7e80
.Lf8334:
	vmovdqa xmm0, xmmword ptr [rip + block_ab6960]
	mov rdi, rdx
	mov edx, eax
	and edx, 2147483640
	mov r8, rdx
	sub r8, rdi
	add edi, edi
	add rsi, rdi
	add rcx, rsi
	xor esi, esi
.Lf8357:
	lea r9, [rdi + 2*rsi]
	vmovdqa xmm1, xmmword ptr [r15 + r9]
	vpshufb xmm1, xmm1, xmm0
	vmovdqu xmmword ptr [rcx + 2*rsi], xmm1
	add rsi, 8
	cmp r8, rsi
	jne .Lf8357
	cmp edx, eax
	jne .Lf7e80
	jmp .Lf7e93
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size handle_rtp_audio_packet, . - handle_rtp_audio_packet
.endif

// Reads title, artist and album from DMAP tagged data.
.ifndef FROM_C_parse_dmap_track_info
	.section .text.parse_dmap_track_info,"ax",@progbits
	.globl parse_dmap_track_info
	.type parse_dmap_track_info,@function
parse_dmap_track_info:
.Lf8390:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbp - 56], rdx
	cmp esi, 8
	jb .Lf8501
	mov r14, r8
	mov r12d, esi
	mov r13, rdi
	mov qword ptr [rbp - 64], r8
	jmp .Lf83fd
.Lf83c1:
	inc eax
.Lf83c3:
	mov r14d, eax
	mov qword ptr [rbp - 72], rsi
	lea rsi, [r13 + 8]
	mov rdi, r15
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [r15 + r14], 0
	mov rsi, qword ptr [rbp - 72]
	mov r14, qword ptr [rbp - 64]
.Lf83e7:
	sub r12d, ebx
	lea r13, [rsi + r13 + 8]
	add r12d, -8
	cmp r12d, 7
	jbe .Lf8501
.Lf83fd:
	movzx eax, byte ptr [r13 + 4]
	movzx edx, byte ptr [r13 + 5]
	movzx ecx, byte ptr [r13 + 6]
	movzx ebx, byte ptr [r13 + 7]
	shl eax, 24
	shl edx, 16
	shl ecx, 8
	or edx, eax
	lea eax, [r12 - 8]
	or ecx, edx
	or ebx, ecx
	cmp ebx, eax
	ja .Lf8501
	cmp dword ptr [r13], 1835952493
	mov r15, qword ptr [rbp - 56]
	je .Lf845b
	cmp dword ptr [r13], 1918989153
	mov r15, qword ptr [rbp - 48]
	je .Lf845b
	cmp dword ptr [r13], 1818325857
	mov r15d, 0
	cmove r15, r14
.Lf845b:
	cmp dword ptr [r13], 1953066093
	mov esi, ebx
	je .Lf84e0
	test r15, r15
	je .Lf83e7
	cmp ebx, 255
	mov eax, 255
	cmovb eax, ebx
	test ebx, ebx
	sete dl
	test ecx, ecx
	sete cl
	or cl, dl
	jne .Lf83c3
	dec eax
	cmp rsi, 255
	mov ecx, 255
	cmovb rcx, rsi
	mov edx, eax
	lea rcx, [r13 + rcx + 8]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lf84b0:
	cmp byte ptr [rcx], -65
	mov eax, edx
	jg .Lf83c1
	mov edx, eax
	add edx, -1
	jae .Lf83c3
	dec rcx
	cmp eax, ebx
	jb .Lf84b0
	jmp .Lf83c3
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf84e0:
	mov rdx, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 48]
	mov r15, rsi
	lea rdi, [r13 + 8]
	mov esi, ebx
	mov r8, r14
	call .Lf8390
	mov rsi, r15
	jmp .Lf83e7
.Lf8501:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size parse_dmap_track_info, . - parse_dmap_track_info
.endif

// Parses a multicast DNS query and builds the reply for our names.
.ifndef FROM_C_answer_mdns_query
	.section .text.answer_mdns_query,"ax",@progbits
	.globl answer_mdns_query
	.type answer_mdns_query,@function
answer_mdns_query:
	xor eax, eax
	cmp esi, 12
	jl .Lf88ec
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	cmp byte ptr [rdi + 2], 0
	mov r14, rdi
	js .Lf88db
	movbe ax, word ptr [r14 + 4]
	mov dword ptr [rbp - 52], 12
	test ax, ax
	je .Lf88d9
	movzx eax, ax
	mov ebx, esi
	lea r12, [rip + aServicesDnsSdU]
	lea r13, [rip + aRaopTcpLocal]
	xor r15d, r15d
	mov qword ptr [rbp - 72], rcx
	mov dword ptr [rbp - 56], r8d
	mov qword ptr [rbp - 80], rdx
	mov qword ptr [rbp - 48], 0
	mov dword ptr [rbp - 60], eax
	jmp .Lf85a8
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf8590:
	mov rcx, qword ptr [rbp - 48]
	or ecx, 1
.Lf8597:
	mov qword ptr [rbp - 48], rcx
.Lf859b:
	inc r15d
	cmp r15d, dword ptr [rbp - 60]
	je .Lf888f
.Lf85a8:
	mov rdi, r14
	mov esi, ebx
	lea rdx, [rbp - 52]
	lea rcx, [rbp - 336]
	call read_dns_name
	test eax, eax
	jne .Lf88d9
	movsxd rcx, dword ptr [rbp - 52]
	lea eax, [rcx + 4]
	cmp eax, ebx
	jg .Lf88d9
	movbe cx, word ptr [r14 + rcx]
	movzx edx, byte ptr [rbp - 336]
	mov dword ptr [rbp - 52], eax
	movzx ecx, cx
	test dl, dl
	je .Lf8650
	mov edi, edx
	xor esi, esi
.Lf85f0:
	cmp rsi, 28
	je .Lf8660
	movzx r8d, byte ptr [rsi + r12]
	lea r9d, [rdi - 65]
	movzx r10d, dil
	or dil, 32
	cmp r9b, 26
	movzx edi, dil
	cmovae edi, r10d
	mov r10d, r8d
	lea r9d, [r8 - 65]
	or r10b, 32
	cmp r9b, 26
	movzx r9d, r10b
	cmovae r9d, r8d
	cmp dil, r9b
	jne .Lf8690
	movzx edi, byte ptr [rbp + rsi - 335]
	inc rsi
	test dil, dil
	jne .Lf85f0
	add rsi, r12
	xor edi, edi
	cmp dil, byte ptr [rsi]
	je .Lf866c
	jmp .Lf8690
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lf8650:
	xor edi, edi
	mov rsi, r12
	cmp dil, byte ptr [rsi]
	je .Lf866c
	jmp .Lf8690
	.byte 0x0f,0x1f,0x40,0x00
.Lf8660:
	lea rsi, [rip + airplay_or_streams_data_a8c0f1]
	cmp dil, byte ptr [rsi]
	jne .Lf8690
.Lf866c:
	cmp ecx, 255
	je .Lf8590
	cmp ecx, 12
	je .Lf8590
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf8690:
	test dl, dl
	je .Lf8700
	mov edi, edx
	xor esi, esi
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf86a0:
	cmp rsi, 16
	je .Lf870c
	movzx r8d, byte ptr [rsi + r13]
	lea r9d, [rdi - 65]
	movzx r10d, dil
	or dil, 32
	cmp r9b, 26
	movzx edi, dil
	cmovae edi, r10d
	mov r10d, r8d
	lea r9d, [r8 - 65]
	or r10b, 32
	cmp r9b, 26
	movzx r9d, r10b
	cmovae r9d, r8d
	cmp dil, r9b
	jne .Lf8740
	movzx edi, byte ptr [rbp + rsi - 335]
	inc rsi
	test dil, dil
	jne .Lf86a0
	add rsi, r13
	xor edi, edi
	cmp dil, byte ptr [rsi]
	je .Lf8718
	jmp .Lf8740
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lf8700:
	xor edi, edi
	mov rsi, r13
	cmp dil, byte ptr [rsi]
	je .Lf8718
	jmp .Lf8740
.Lf870c:
	lea rsi, [rip + airplay_or_streams_data_a79e5b]
	cmp dil, byte ptr [rsi]
	jne .Lf8740
.Lf8718:
	cmp ecx, 255
	je .Lf8725
	cmp ecx, 12
	jne .Lf8740
.Lf8725:
	mov rcx, qword ptr [rbp - 48]
	or ecx, 2
	jmp .Lf8597
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf8740:
	test dl, dl
	je .Lf87ec
	lea rdi, [rbp - 335]
	mov r8d, edx
	lea rsi, [rip + mdns_service_name]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lf8760:
	movzx r9d, byte ptr [rsi]
	test r9b, r9b
	je .Lf87b0
	lea r10d, [r8 - 65]
	movzx r11d, r8b
	or r8b, 32
	cmp r10b, 26
	movzx r8d, r8b
	lea r10d, [r9 - 65]
	cmovae r8d, r11d
	movzx r11d, r9b
	or r9b, 32
	cmp r10b, 26
	movzx r9d, r9b
	cmovae r9d, r11d
	cmp r8b, r9b
	jne .Lf87fb
	movzx r8d, byte ptr [rdi]
	inc rsi
	inc rdi
	test r8b, r8b
	jne .Lf8760
	xor r8d, r8d
.Lf87b0:
	cmp r8b, byte ptr [rsi]
	jne .Lf87fb
.Lf87b5:
	cmp ecx, 255
	sete dl
	cmp ecx, 33
	sete sil
	or sil, dl
	movzx esi, sil
	shl esi, 2
	cmp ecx, 16
	sete cl
	or cl, dl
	mov rdx, qword ptr [rbp - 48]
	movzx ecx, cl
	lea ecx, [rsi + 8*rcx]
	or edx, ecx
	mov qword ptr [rbp - 48], rdx
	jmp .Lf859b
.Lf87ec:
	xor r8d, r8d
	lea rsi, [rip + mdns_service_name]
	cmp r8b, byte ptr [rsi]
	je .Lf87b5
.Lf87fb:
	test dl, dl
	je .Lf8861
	lea rdi, [rbp - 335]
	lea rsi, [rip + mdns_host_name]
	nop dword ptr [rax]
.Lf8810:
	movzx r8d, byte ptr [rsi]
	test r8b, r8b
	je .Lf886a
	lea r9d, [rdx - 65]
	movzx r10d, dl
	or dl, 32
	cmp r9b, 26
	movzx edx, dl
	lea r9d, [r8 - 65]
	cmovae edx, r10d
	movzx r10d, r8b
	or r8b, 32
	cmp r9b, 26
	movzx r8d, r8b
	cmovae r8d, r10d
	cmp dl, r8b
	jne .Lf859b
	movzx edx, byte ptr [rdi]
	inc rsi
	inc rdi
	test dl, dl
	jne .Lf8810
	xor edx, edx
	jmp .Lf886a
.Lf8861:
	xor edx, edx
	lea rsi, [rip + mdns_host_name]
.Lf886a:
	cmp dl, byte ptr [rsi]
	jne .Lf859b
	cmp ecx, 255
	je .Lf8883
	cmp ecx, 1
	jne .Lf859b
.Lf8883:
	mov rcx, qword ptr [rbp - 48]
	or ecx, 16
	jmp .Lf8597
.Lf888f:
	mov rdx, qword ptr [rbp - 48]
	test edx, edx
	je .Lf88d9
	mov ecx, edx
	lea esi, [4*rdx]
	mov rdi, qword ptr [rbp - 72]
	xor r8d, r8d
	mov r9, r14
	shl ecx, 30
	and esi, 16
	sar ecx, 31
	and ecx, 28
	or esi, ecx
	andn ecx, edx, esi
	mov esi, dword ptr [rbp - 56]
	push qword ptr [rbp - 80]
	push rax
	call build_mdns_response
	add rsp, 16
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	jmp .Lf88db
.Lf88d9:
	xor eax, eax
.Lf88db:
	add rsp, 296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.Lf88ec:
	ret
	int3
	int3
	int3
	.size answer_mdns_query, . - answer_mdns_query
.endif

// Reads a possibly compressed name from a DNS packet.
.ifndef FROM_C_read_dns_name
	.section .text.read_dns_name,"ax",@progbits
	.globl read_dns_name
	.type read_dns_name,@function
read_dns_name:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov r15d, dword ptr [rdx]
	mov eax, 4294967295
	mov qword ptr [rsp - 8], rdx
	cmp r15d, esi
	jge .Lf8b00
	vmovdqa ymm0, ymmword ptr [rip + airplay_or_streams_block_aeb860]
	vmovdqa ymm1, ymmword ptr [rip + airplay_or_streams_block_aece40]
	vmovdqa ymm2, ymmword ptr [rip + block_aec0e0]
	mov rax, qword ptr [rsp - 8]
	xor ebx, ebx
	xor r8d, r8d
	xor edx, edx
	jmp .Lf8964
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf8940:
	movzx r11d, byte ptr [rdi + r11]
	and r10d, 63
	inc r8d
	mov edx, 1
	shl r10d, 8
	or r11d, r10d
.Lf8958:
	mov r15d, r11d
	cmp r11d, esi
	jge .Lf8afb
.Lf8964:
	movsxd r11, r15d
	movzx r10d, byte ptr [rdi + r11]
	mov ebp, r10d
	and ebp, 192
	je .Lf89b0
	cmp ebp, 192
	jne .Lf8afb
	inc r11
	cmp r11d, esi
	jge .Lf8afb
	cmp r8d, 15
	jg .Lf8afb
	test edx, edx
	jne .Lf8940
	add r15d, 2
	mov dword ptr [rax], r15d
	jmp .Lf8940
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf89b0:
	inc r15d
	test r10, r10
	je .Lf8b0e
	lea r11d, [r15 + r10]
	cmp r11d, esi
	jg .Lf8afb
	lea ebp, [rbx + r10]
	cmp ebp, 254
	jg .Lf8afb
	test ebx, ebx
	je .Lf89ec
	movsxd r14, ebx
	inc ebx
	mov byte ptr [rcx + r14], 46
	movsxd r14, ebx
	jmp .Lf89ef
.Lf89ec:
	xor r14d, r14d
.Lf89ef:
	movsxd r15, r15d
	test r10b, r10b
	jns .Lf8a0a
	lea rbx, [r14 + rcx]
	sub rbx, rdi
	sub rbx, r15
	cmp rbx, 128
	jae .Lf8a50
.Lf8a0a:
	xor r12d, r12d
.Lf8a0d:
	add r15, rdi
	add r15, r12
	sub r10, r12
	lea rbx, [rcx + r14]
	xor r12d, r12d
	nop dword ptr [rax]
.Lf8a20:
	movzx r13d, byte ptr [r15 + r12]
	lea r9d, [r13 + 32]
	lea ebp, [r13 - 65]
	cmp bpl, 26
	movzx r9d, r9b
	cmovae r9d, r13d
	mov byte ptr [rbx + r12], r9b
	inc r12
	cmp r10, r12
	jne .Lf8a20
	add r14, r12
	mov rbx, r14
	jmp .Lf8958
.Lf8a50:
	vmovdqu ymm3, ymmword ptr [rdi + r15]
	vmovdqu ymm4, ymmword ptr [rdi + r15 + 32]
	vmovdqu ymm5, ymmword ptr [rdi + r15 + 64]
	vmovdqu ymm6, ymmword ptr [rdi + r15 + 96]
	lea rbx, [r14 + 128]
	mov r12d, 128
	vpaddb ymm7, ymm3, ymm0
	vpaddb ymm8, ymm4, ymm0
	vpaddb ymm9, ymm5, ymm0
	vpaddb ymm10, ymm6, ymm0
	vpminub ymm11, ymm7, ymm1
	vpcmpeqb ymm7, ymm11, ymm7
	vpminub ymm11, ymm8, ymm1
	vpcmpeqb ymm8, ymm8, ymm11
	vpminub ymm11, ymm9, ymm1
	vpand ymm7, ymm7, ymm2
	vpcmpeqb ymm9, ymm9, ymm11
	vpminub ymm11, ymm10, ymm1
	vpaddb ymm3, ymm3, ymm7
	vpcmpeqb ymm10, ymm10, ymm11
	vpand ymm11, ymm8, ymm2
	vpand ymm9, ymm9, ymm2
	vmovdqu ymmword ptr [rcx + r14], ymm3
	vpand ymm8, ymm10, ymm2
	vpaddb ymm4, ymm11, ymm4
	vpaddb ymm5, ymm9, ymm5
	vpaddb ymm6, ymm8, ymm6
	vmovdqu ymmword ptr [rcx + r14 + 32], ymm4
	vmovdqu ymmword ptr [rcx + r14 + 64], ymm5
	vmovdqu ymmword ptr [rcx + r14 + 96], ymm6
	mov r14, rbx
	cmp r10d, 128
	je .Lf8958
	jmp .Lf8a0d
.Lf8afb:
	mov eax, 4294967295
.Lf8b00:
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.Lf8b0e:
	movsxd rsi, ebx
	xor eax, eax
	mov byte ptr [rcx + rsi], 0
	test edx, edx
	jne .Lf8b00
	mov rcx, qword ptr [rsp - 8]
	mov dword ptr [rcx], r15d
	jmp .Lf8b00
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size read_dns_name, . - read_dns_name
.endif

// Builds a DNS answer with the service records.
.ifndef FROM_C_build_mdns_response
	.section .text.build_mdns_response,"ax",@progbits
	.globl build_mdns_response
	.type build_mdns_response,@function
build_mdns_response:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	cmp esi, 12
	jl .Lf8b85
	mov eax, dword ptr [rbp + 24]
	mov rbx, rdi
	mov qword ptr [rdi], 0
	mov dword ptr [rdi + 8], 0
	mov byte ptr [rdi + 2], -124
	mov dword ptr [rbp - 52], esi
	test eax, eax
	je .Lf8b9d
	movzx eax, word ptr [r9]
	mov r13d, dword ptr [rbp + 16]
	mov word ptr [rbx], ax
	movzx eax, byte ptr [r9 + 4]
	mov byte ptr [rbx + 4], al
	movzx eax, byte ptr [r9 + 5]
	mov byte ptr [rbx + 5], al
	cmp r13d, esi
	jle .Lf8ba5
.Lf8b85:
	mov r13d, 4294967295
.Lf8b8b:
	mov eax, r13d
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf8b9d:
	mov r13d, 12
	jmp .Lf8bd2
.Lf8ba5:
	add r9, 12
	lea eax, [r13 - 12]
	mov r12d, edx
	lea rdi, [rbx + 12]
	mov r14d, r8d
	mov r15d, ecx
	movsxd rdx, eax
	mov rsi, r9
	call qword ptr [rip + memcpy_ptr]
	mov eax, dword ptr [rbp + 24]
	mov edx, r12d
	mov ecx, r15d
	mov r8d, r14d
.Lf8bd2:
	mov esi, eax
	xor edi, edi
	mov r9b, 1
	mov r10d, 120
	lea r12, [rip + mdns_host_name]
	mov dword ptr [rbp - 80], 0
	mov dword ptr [rbp - 76], 0
	mov dword ptr [rbp - 60], ecx
	mov dword ptr [rbp - 56], edx
	or esi, r8d
	test r8d, r8d
	mov r8d, 10
	cmovne r8d, edi
	mov dword ptr [rbp - 92], esi
	mov dword ptr [rbp - 88], r8d
.Lf8c11:
	test r9b, 1
	mov r11d, ecx
	mov r14d, edi
	mov dword ptr [rbp - 64], edi
	mov dword ptr [rbp - 104], r9d
	cmovne r11d, edx
	xor r14d, 1
	mov dword ptr [rbp - 96], r14d
	mov r14d, 1
	mov dword ptr [rbp - 100], r11d
	jmp .Lf8cb5
.Lf8c3a:
	mov r14d, r13d
.Lf8c3d:
	cmp r14d, dword ptr [rbp - 52]
	jge .Lf8b85
.Lf8c47:
	mov ecx, dword ptr [rbp - 60]
	mov edx, dword ptr [rbp - 56]
	movsxd rax, r14d
	inc r14d
	lea r12, [rip + mdns_host_name]
	mov byte ptr [rbx + rax], 0
.Lf8c5e:
	mov edi, dword ptr [rbp - 64]
	mov esi, dword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 72]
	test r14d, r14d
	js .Lf8b85
.Lf8c71:
	mov eax, r14d
	mov r13d, r14d
	add dword ptr [rbp - 80], edi
	mov r8d, dword ptr [rbp - 88]
	mov r11d, dword ptr [rbp - 100]
	mov r14d, dword ptr [rbp - 84]
	mov r10d, 120
	sub eax, esi
	mov esi, dword ptr [rbp - 92]
	add eax, -2
	movbe word ptr [rbx + r9], ax
	mov eax, dword ptr [rbp - 96]
	mov r9d, dword ptr [rbp - 104]
	add dword ptr [rbp - 76], eax
	mov eax, dword ptr [rbp + 24]
.Lf8ca8:
	add r14d, r14d
	cmp r14d, 17
	jge .Lf90c5
.Lf8cb5:
	test r14d, r11d
	je .Lf8ca8
	test eax, eax
	mov eax, 4500
	mov cl, 12
	setne byte ptr [rbp - 72]
	cmp r14d, 16
	cmove eax, r10d
	cmp r14d, 4
	cmove eax, r10d
	test esi, esi
	cmovne eax, r8d
	test r14b, 28
	mov dword ptr [rbp - 108], eax
	sete byte ptr [rbp - 41]
	cmp r14d, 1
	je .Lf8d06
	mov r15, r12
	cmp r14d, 16
	je .Lf8d1e
	cmp r14d, 2
	jne .Lf8d0f
	lea r15, [rip + aRaopTcpLocal]
	jmp .Lf8d2f
.Lf8d06:
	lea r15, [rip + aServicesDnsSdU]
	jmp .Lf8d2f
.Lf8d0f:
	mov cl, 33
	lea r15, [rip + mdns_service_name]
	cmp r14d, 4
	je .Lf8d2f
.Lf8d1e:
	cmp r14d, 8
	mov ecx, 1
	mov eax, 16
	cmove ecx, eax
.Lf8d2f:
	cmp byte ptr [r15], 0
	mov dword ptr [rbp - 48], ecx
	mov dword ptr [rbp - 84], r14d
	je .Lf8dc0
.Lf8d40:
	mov rdi, r15
	mov esi, 46
	call qword ptr [rip + strchr_ptr]
	mov r12, rax
	test rax, rax
	je .Lf8d60
	mov rax, r12
	sub rax, r15
	jmp .Lf8d69
	.byte 0x66,0x90
.Lf8d60:
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
.Lf8d69:
	mov ecx, dword ptr [rbp - 52]
	cmp eax, 63
	jg .Lf8b85
	lea r14d, [r13 + rax + 1]
	cmp r14d, ecx
	jge .Lf8b85
	movsxd rcx, r13d
	inc r13d
	mov rsi, r15
	movsxd rdi, r13d
	movsxd r13, eax
	mov byte ptr [rbx + rcx], al
	add rdi, rbx
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	cmp r12, 1
	sbb r13d, -1
	movsxd rax, r13d
	mov r13d, r14d
	cmp byte ptr [r15 + rax], 0
	lea r15, [r15 + rax]
	jne .Lf8d40
	jmp .Lf8dc3
	.byte 0x0f,0x1f,0x40,0x00
.Lf8dc0:
	mov r14d, r13d
.Lf8dc3:
	mov r8d, dword ptr [rbp - 52]
	cmp r14d, r8d
	jge .Lf8b85
	movsxd rax, r14d
	mov byte ptr [rbx + rax], 0
	cmp r14d, -1
	jl .Lf8b85
	lea ecx, [r14 + 3]
	cmp ecx, r8d
	ja .Lf8b85
	mov edx, dword ptr [rbp - 48]
	mov byte ptr [rbx + rax + 1], 0
	mov byte ptr [rbx + rax + 2], dl
	lea eax, [r14 + 5]
	cmp eax, r8d
	ja .Lf8b85
	movzx esi, byte ptr [rbp - 41]
	xor edx, edx
	mov ecx, ecx
	or byte ptr [rbp - 72], sil
	sete dl
	shl edx, 7
	mov byte ptr [rbx + rcx], dl
	mov byte ptr [rbx + rcx + 1], 1
	lea ecx, [r14 + 7]
	cmp ecx, r8d
	ja .Lf8b85
	mov eax, eax
	lea esi, [r14 + 9]
	mov word ptr [rbx + rax], 0
	cmp esi, r8d
	ja .Lf8b85
	mov eax, ecx
	mov ecx, dword ptr [rbp - 108]
	lea r13d, [r14 + 11]
	movbe word ptr [rbx + rax], cx
	cmp r13d, r8d
	ja .Lf8b85
	tzcnt eax, dword ptr [rbp - 84]
	mov r9d, esi
	mov word ptr [rbx + r9], 0
	cmp eax, 4
	ja .Lf90ad
	lea rcx, [rip + jpt_F8E88]
	mov r15d, dword ptr [rbp - 60]
	mov edx, dword ptr [rbp - 56]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	lea r15, [rip + aRaopTcpLocal]
	mov qword ptr [rbp - 72], r9
	mov dword ptr [rbp - 48], esi
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf8ea0:
	mov rdi, r15
	mov esi, 46
	call qword ptr [rip + strchr_ptr]
	mov r12, rax
	test rax, rax
	je .Lf8ebe
	mov rax, r12
	sub rax, r15
	jmp .Lf8ec7
.Lf8ebe:
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
.Lf8ec7:
	mov ecx, dword ptr [rbp - 52]
	cmp eax, 63
	jg .Lf8b85
	lea r14d, [r13 + rax + 1]
	cmp r14d, ecx
	jge .Lf8b85
	movsxd rcx, r13d
	inc r13d
	mov rsi, r15
	movsxd rdi, r13d
	movsxd r13, eax
	mov byte ptr [rbx + rcx], al
	add rdi, rbx
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	cmp r12, 1
	sbb r13d, -1
	movsxd rax, r13d
	mov r13d, r14d
	cmp byte ptr [r15 + rax], 0
	lea r15, [r15 + rax]
	jne .Lf8ea0
	jmp .Lf8c47
	add r14d, 15
	lea r12, [rip + mdns_host_name]
	cmp r14d, r8d
	jg .Lf8b85
	mov ecx, dword ptr [rip + airplay_or_streams_int_54ad9d4]
	mov edi, dword ptr [rbp - 64]
	mov eax, r13d
	mov dword ptr [rbx + rax], ecx
	mov ecx, r15d
	jmp .Lf8c71
	lea ecx, [r14 + 13]
	lea r12, [rip + mdns_host_name]
	cmp ecx, r8d
	ja .Lf8b85
	mov eax, r13d
	mov word ptr [rbx + rax], 0
	lea eax, [r14 + 15]
	cmp eax, r8d
	ja .Lf8b85
	mov ecx, ecx
	add r14d, 17
	mov word ptr [rbx + rcx], 0
	cmp r14d, r8d
	ja .Lf8b85
	movzx ecx, word ptr [rip + airplay_or_streams_int_54ad9d8]
	mov eax, eax
	mov dword ptr [rbp - 48], esi
	mov esi, r14d
	mov r14d, edx
	mov rdi, rbx
	mov edx, r8d
	mov qword ptr [rbp - 72], r9
	movbe word ptr [rbx + rax], cx
	mov rcx, r12
	call write_dns_name
	mov edx, r14d
	mov r14d, eax
	mov ecx, r15d
	jmp .Lf8c5e
	mov r12d, edx
	movsxd rdx, dword ptr [rip + mdns_address_count]
	lea eax, [rdx + r13]
	cmp eax, r8d
	jg .Lf8b85
	mov edi, r13d
	mov dword ptr [rbp - 48], esi
	lea rsi, [rip + airplay_or_streams_data_54ad7d0]
	mov qword ptr [rbp - 72], r9
	add rdi, rbx
	call qword ptr [rip + memcpy_ptr]
	add r13d, dword ptr [rip + mdns_address_count]
	mov edx, r12d
	mov ecx, r15d
	lea r12, [rip + mdns_host_name]
	mov r14d, r13d
	jmp .Lf8c5e
	cmp byte ptr [rip + mdns_service_name], 0
	mov qword ptr [rbp - 72], r9
	mov dword ptr [rbp - 48], esi
	je .Lf8c3a
	lea r15, [rip + mdns_service_name]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf9030:
	mov rdi, r15
	mov esi, 46
	call qword ptr [rip + strchr_ptr]
	mov r12, rax
	test rax, rax
	je .Lf904e
	mov rax, r12
	sub rax, r15
	jmp .Lf9057
.Lf904e:
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
.Lf9057:
	mov ecx, dword ptr [rbp - 52]
	cmp eax, 63
	jg .Lf8b85
	lea r14d, [r13 + rax + 1]
	cmp r14d, ecx
	jge .Lf8b85
	movsxd rcx, r13d
	inc r13d
	mov rsi, r15
	movsxd rdi, r13d
	movsxd r13, eax
	mov byte ptr [rbx + rcx], al
	add rdi, rbx
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	cmp r12, 1
	sbb r13d, -1
	movsxd rax, r13d
	mov r13d, r14d
	cmp byte ptr [r15 + rax], 0
	lea r15, [r15 + rax]
	jne .Lf9030
	jmp .Lf8c3d
.Lf90ad:
	mov ecx, dword ptr [rbp - 60]
	mov edx, dword ptr [rbp - 56]
	mov edi, dword ptr [rbp - 64]
	mov r14d, r13d
	lea r12, [rip + mdns_host_name]
	jmp .Lf8c71
.Lf90c5:
	mov edi, 1
	test r9b, 1
	mov r9d, 0
	jne .Lf8c11
	mov eax, dword ptr [rbp - 76]
	mov byte ptr [rbx + 7], al
	mov eax, dword ptr [rbp - 80]
	mov byte ptr [rbx + 11], al
	jmp .Lf8b8b
	int3
	int3
	int3
	int3
	int3
	.size build_mdns_response, . - build_mdns_response
.endif

// Sets up the service names, joins port 5353 and starts the responder.
.ifndef FROM_C_start_mdns_responder
	.section .text.start_mdns_responder,"ax",@progbits
	.globl start_mdns_responder
	.type start_mdns_responder,@function
start_mdns_responder:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	lea r12, [rip + mdns_service_name]
	mov r14, rdx
	mov ebx, esi
	mov qword ptr [rbp - 88], rdi
	mov edx, 792
	xor esi, esi
	mov qword ptr [rbp - 56], r9
	mov r15, r8
	mov r13d, ecx
	mov rdi, r12
	call qword ptr [rip + memset_ptr]
	mov rax, qword ptr [rbp - 56]
	mov dword ptr [rbp - 60], r13d
	mov dword ptr [rbp - 56], ebx
	lea rdx, [rip + a02x02x02x02x02]
	mov esi, 160
	mov rdi, r12
	mov qword ptr [rip + mdns_log_function], rax
	mov dword ptr [rip + airplay_or_streams_int_54ad9d4], ebx
	mov dword ptr [rip + airplay_or_streams_int_54ad9d8], r13d
	mov dword ptr [rip + mdns_socket], 4294967295
	mov r13, qword ptr [rbp - 88]
	xor eax, eax
	movzx ecx, byte ptr [r14]
	movzx r8d, byte ptr [r14 + 1]
	movzx r9d, byte ptr [r14 + 2]
	movzx r10d, byte ptr [r14 + 3]
	movzx r11d, byte ptr [r14 + 4]
	movzx ebx, byte ptr [r14 + 5]
	mov r14, qword ptr [rip + snprintf_ptr]
	push r13
	push rbx
	push r11
	push r10
	call r14
	add rsp, 32
	lea rdi, [rip + mdns_host_name]
	lea rdx, [rip + aSLocal]
	mov esi, 80
	mov rcx, r13
	xor eax, eax
	call r14
	cmp byte ptr [r15], 0
	je .Lf9266
.Lf91c0:
	mov rdi, r15
	mov esi, 10
	call qword ptr [rip + strchr_ptr]
	mov rbx, rax
	test rax, rax
	je .Lf91e0
	mov r13, rbx
	sub r13, r15
	jmp .Lf91ec
	.byte 0x66,0x90
.Lf91e0:
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	mov r13, rax
.Lf91ec:
	mov eax, 4294967295
	cmp r13d, 255
	jg .Lf9337
	movsxd rcx, dword ptr [rip + mdns_address_count]
	lea edx, [rcx + r13 + 1]
	cmp edx, 512
	jg .Lf9337
	lea eax, [rcx + 1]
	movsxd r14, r13d
	mov rsi, r15
	mov dword ptr [rip + mdns_address_count], eax
	mov byte ptr [rcx + r12 + 240], r13b
	mov rdx, r14
	movsxd rax, dword ptr [rip + mdns_address_count]
	lea rdi, [rax + r12 + 240]
	call qword ptr [rip + memcpy_ptr]
	add dword ptr [rip + mdns_address_count], r13d
	cmp rbx, 1
	sbb r14d, -1
	movsxd rax, r14d
	cmp byte ptr [r15 + rax], 0
	lea r15, [r15 + rax]
	jne .Lf91c0
.Lf9266:
	mov edi, 2
	mov esi, 2
	xor edx, edx
	call qword ptr [rip + socket_ptr]
	mov dword ptr [rbp - 68], 1
	test eax, eax
	js .Lf9332
	mov r14, qword ptr [rip + setsockopt_ptr]
	lea rbx, [rbp - 68]
	mov edi, eax
	mov esi, 65535
	mov edx, 4
	mov r8d, 4
	mov r15d, eax
	mov rcx, rbx
	call r14
	mov edi, r15d
	mov esi, 65535
	mov edx, 512
	mov rcx, rbx
	mov r8d, 4
	call r14
	vmovups xmm0, xmmword ptr [rip + airplay_or_streams_block_ab5d80]
	mov eax, dword ptr [rbp - 56]
	lea rsi, [rbp - 112]
	mov edi, r15d
	mov edx, 16
	mov dword ptr [rbp - 76], 4211081440
	mov byte ptr [rbp - 41], -1
	mov dword ptr [rbp - 72], eax
	mov dword ptr [rbp - 64], eax
	vmovaps xmmword ptr [rbp - 112], xmm0
	call qword ptr [rip + bind_ptr]
	test eax, eax
	jne .Lf931b
	lea rcx, [rbp - 76]
	mov edi, r15d
	xor esi, esi
	mov edx, 12
	mov r8d, 8
	call qword ptr [rip + setsockopt_ptr]
	test eax, eax
	je .Lf9346
.Lf931b:
	lea rdi, [rip + aMdnsBindJoin53]
	xor eax, eax
	call log_mdns
	mov edi, r15d
	call qword ptr [rip + close_ptr]
.Lf9332:
	mov eax, 4294967295
.Lf9337:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf9346:
	lea rcx, [rbp - 64]
	mov edi, r15d
	xor esi, esi
	mov edx, 9
	mov r8d, 4
	call r14
	lea rcx, [rbp - 41]
	mov edi, r15d
	xor esi, esi
	mov edx, 10
	mov r8d, 1
	call r14
	lea rdi, [rip + airplay_or_streams_long_54ad9f0]
	lea rdx, [rip + mdns_responder_thread]
	xor esi, esi
	xor ecx, ecx
	mov dword ptr [rip + mdns_socket], r15d
	call qword ptr [rip + pthread_create_ptr]
	test eax, eax
	je .Lf93ac
	mov edi, r15d
	call qword ptr [rip + close_ptr]
	mov dword ptr [rip + mdns_socket], 4294967295
	jmp .Lf9332
.Lf93ac:
	mov ecx, dword ptr [rbp - 60]
	lea rdi, [rip + aMdnsAdvertisin]
	lea rsi, [rip + mdns_service_name]
	lea rdx, [rip + mdns_host_name]
	xor eax, eax
	call log_mdns
	xor eax, eax
	jmp .Lf9337
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size start_mdns_responder, . - start_mdns_responder
.endif

// Announces the service and answers queries, saying goodbye at the end.
.ifndef FROM_C_mdns_responder_thread
	.section .text.mdns_responder_thread,"ax",@progbits
	.globl mdns_responder_thread
	.type mdns_responder_thread,@function
mdns_responder_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1544
	lea rsi, [rbp - 1584]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	mov rax, qword ptr [rbp - 1584]
	mov rdx, qword ptr [rbp - 1576]
	cmp dword ptr [rip + is_mdns_stopping], 0
	je .Lf95b6
.Lf94e1:
	lea rdi, [rbp - 1584]
	mov esi, 1500
	mov edx, 31
	xor ecx, ecx
	mov r8d, 1
	xor r9d, r9d
	push 0
	push 12
	call build_mdns_response
	add rsp, 16
	test eax, eax
	jle .Lf953c
	vmovups xmm0, xmmword ptr [rip + airplay_or_streams_block_ab88c0]
	mov edi, dword ptr [rip + mdns_socket]
	mov edx, eax
	lea rsi, [rbp - 1584]
	lea r8, [rbp - 64]
	xor ecx, ecx
	mov r9d, 16
	vmovaps xmmword ptr [rbp - 64], xmm0
	call qword ptr [rip + sendto_ptr]
.Lf953c:
	mov edi, 250000
	call qword ptr [rip + usleep_ptr]
	lea rdi, [rbp - 1584]
	mov esi, 1500
	mov edx, 31
	xor ecx, ecx
	mov r8d, 1
	xor r9d, r9d
	push 0
	push 12
	call build_mdns_response
	add rsp, 16
	test eax, eax
	jle .Lf95a2
	vmovups xmm0, xmmword ptr [rip + airplay_or_streams_block_ab88c0]
	mov edi, dword ptr [rip + mdns_socket]
	mov edx, eax
	lea rsi, [rbp - 1584]
	lea r8, [rbp - 64]
	xor ecx, ecx
	mov r9d, 16
	vmovaps xmmword ptr [rbp - 64], xmm0
	call qword ptr [rip + sendto_ptr]
.Lf95a2:
	xor eax, eax
	add rsp, 1544
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf95b6:
	movabs rcx, 4835703278458516699
	imul r12, rax, 1000
	xor ebx, ebx
	lea r14, [rbp - 1584]
	lea r13, [rbp - 64]
	mulx rcx, rcx, rcx
	shr rcx, 18
	add r12, rcx
	jmp .Lf961d
.Lf95e2:
	vmovups xmm0, xmmword ptr [rip + airplay_or_streams_block_ab88c0]
	lea rsi, [rip + airplay_or_streams_data_54afd30]
	xor ecx, ecx
	mov r8, r14
	mov r9d, 16
	vmovaps xmmword ptr [rbp - 1584], xmm0
.Lf9604:
	call qword ptr [rip + sendto_ptr]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lf9610:
	cmp dword ptr [rip + is_mdns_stopping], 0
	jne .Lf94e1
.Lf961d:
	mov edi, 4
	mov rsi, r14
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 1584], 1000
	mulx r15, r15, qword ptr [rbp - 1576]
	shr r15, 18
	add r15, rax
	cmp r15, r12
	jb .Lf96c0
	mov rdi, r14
	mov esi, 1500
	mov edx, 31
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	push 0
	push 12
	call build_mdns_response
	add rsp, 16
	test eax, eax
	jle .Lf96a4
	vmovups xmm0, xmmword ptr [rip + airplay_or_streams_block_ab88c0]
	mov edi, dword ptr [rip + mdns_socket]
	mov edx, eax
	mov rsi, r14
	xor ecx, ecx
	mov r8, r13
	mov r9d, 16
	vmovaps xmmword ptr [rbp - 64], xmm0
	call qword ptr [rip + sendto_ptr]
.Lf96a4:
	lea eax, [rbx + 1]
	mov edx, 60000
	imul ecx, eax, 1000
	cmp ebx, 2
	mov ebx, eax
	cmovge ecx, edx
	add r15, rcx
	mov r12, r15
.Lf96c0:
	mov eax, dword ptr [rip + mdns_socket]
	lea rdi, [rbp - 72]
	mov esi, 1
	mov edx, 200
	mov dword ptr [rbp - 72], eax
	mov dword ptr [rbp - 68], 1
	call qword ptr [rip + poll_ptr]
	test eax, eax
	jle .Lf9610
	mov edi, dword ptr [rip + mdns_socket]
	mov edx, 9000
	lea rsi, [rip + airplay_or_streams_data_54ada00]
	xor ecx, ecx
	mov r8, r13
	lea r9, [rbp - 44]
	mov dword ptr [rbp - 44], 16
	call qword ptr [rip + recvfrom_ptr]
	cmp rax, 12
	jl .Lf9610
	movzx r15d, word ptr [rbp - 62]
	xor edx, edx
	lea rdi, [rip + airplay_or_streams_data_54ada00]
	mov esi, eax
	lea rcx, [rip + airplay_or_streams_data_54afd30]
	mov r8d, 1500
	cmp r15w, 59668
	setne dl
	call answer_mdns_query
	test eax, eax
	je .Lf9610
	mov edi, dword ptr [rip + mdns_socket]
	mov edx, eax
	cmp r15w, 59668
	je .Lf95e2
	mov r9d, dword ptr [rbp - 44]
	lea rsi, [rip + airplay_or_streams_data_54afd30]
	xor ecx, ecx
	mov r8, r13
	jmp .Lf9604
	int3
	int3
	int3
	int3
	int3
	int3
	.size mdns_responder_thread, . - mdns_responder_thread
.endif

// Stops the responder thread.
.ifndef FROM_C_stop_mdns_responder
	.section .text.stop_mdns_responder,"ax",@progbits
	.globl stop_mdns_responder
	.type stop_mdns_responder,@function
stop_mdns_responder:
	cmp dword ptr [rip + mdns_socket], 0
	js .Lf97cb
	push rbp
	mov rbp, rsp
	mov dword ptr [rip + is_mdns_stopping], 1
	xor esi, esi
	mov rdi, qword ptr [rip + airplay_or_streams_long_54ad9f0]
	call qword ptr [rip + pthread_join_ptr]
	mov edi, dword ptr [rip + mdns_socket]
	call qword ptr [rip + close_ptr]
	mov dword ptr [rip + mdns_socket], 4294967295
	lea rdi, [rip + aMdnsGoodbyeSen]
	xor eax, eax
	pop rbp
	jmp log_mdns
.Lf97cb:
	ret
	int3
	int3
	int3
	int3
	.size stop_mdns_responder, . - stop_mdns_responder
.endif

// Looks up the sender's remote control port by multicast DNS.
.ifndef FROM_C_resolve_dacp_service
	.section .text.resolve_dacp_service,"ax",@progbits
	.globl resolve_dacp_service
	.type resolve_dacp_service,@function
resolve_dacp_service:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2680
	mov r12d, edx
	mov r14d, esi
	mov rbx, rdi
	mov edi, 2
	mov esi, 2
	xor edx, edx
	call qword ptr [rip + socket_ptr]
	test eax, eax
	js .Lf9975
	lea rcx, [rbp - 68]
	mov edi, eax
	xor esi, esi
	mov edx, 9
	mov r8d, 4
	mov r13d, eax
	mov dword ptr [rbp - 68], r14d
	call qword ptr [rip + setsockopt_ptr]
	lea rsi, [rbp - 2720]
	mov edi, 4
	mov dword ptr [rbp - 408], 0
	mov qword ptr [rbp - 416], 0
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul eax, dword ptr [rbp - 2720], 1000
	mulx rcx, rcx, qword ptr [rbp - 2712]
	mov dword ptr [rbp - 48], r13d
	mov qword ptr [rbp - 80], rbx
	shr rcx, 18
	add ecx, eax
	imul eax, ecx, 3635633
	mov ecx, eax
	shr eax, 15
	shr ecx, 7
	mov byte ptr [rbp - 416], al
	mov byte ptr [rbp - 415], cl
	mov byte ptr [rbp - 411], 1
	cmp byte ptr [rbx], 0
	je .Lf9980
	mov dword ptr [rbp - 64], r12d
	mov r13d, 12
	mov r14, rbx
	mov r12d, 4294967295
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf98c0:
	mov rdi, r14
	mov esi, 46
	call qword ptr [rip + strchr_ptr]
	mov r15, rax
	test rax, rax
	je .Lf98f0
	mov rax, r15
	sub rax, r14
	cmp eax, 63
	jle .Lf98fe
	jmp .Lf996c
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf98f0:
	mov rdi, r14
	call qword ptr [rip + strlen_ptr]
	cmp eax, 63
	jg .Lf996c
.Lf98fe:
	lea ebx, [r13 + rax + 1]
	cmp ebx, 299
	jg .Lf996c
	movsxd rcx, r13d
	inc r13d
	mov rsi, r14
	mov byte ptr [rbp + rcx - 416], al
	movsxd rcx, r13d
	movsxd r13, eax
	lea rdi, [rbp + rcx - 416]
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	cmp r15, 1
	sbb r13d, -1
	movsxd rax, r13d
	mov r13d, ebx
	cmp byte ptr [r14 + rax], 0
	lea r14, [r14 + rax]
	jne .Lf98c0
	movsxd rax, ebx
	lea ecx, [rbx - 298]
	mov byte ptr [rbp + rax - 416], 0
	cmp ecx, 4294966997
	jae .Lf9d23
.Lf996c:
	mov r13d, dword ptr [rbp - 48]
	jmp .Lf9d05
.Lf9975:
	mov r12d, 4294967295
	jmp .Lf9d0e
.Lf9980:
	mov word ptr [rbp - 404], 0
	mov byte ptr [rbp - 402], 33
	mov eax, 15
	mov ebx, 17
.Lf999a:
	lea r15, [rbp - 2720]
	mov eax, eax
	mov edi, 4
	mov rsi, r15
	mov word ptr [rbp + rax - 416], 256
	call qword ptr [rip + clock_gettime_ptr]
	imul rax, qword ptr [rbp - 2720], 1000
	movabs r14, 4835703278458516699
	mov rdx, r14
	mulx rcx, rcx, qword ptr [rbp - 2712]
	movsxd rdx, r12d
	mov qword ptr [rbp - 64], 0
	add rdx, rax
	mov eax, ebx
	mov rbx, qword ptr [rip + clock_gettime_ptr]
	shr rcx, 18
	mov qword ptr [rbp - 96], rax
	add rdx, rcx
	mov qword ptr [rbp - 104], rdx
	jmp .Lf9a1f
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf9a10:
	mov r12d, 4294967295
	test r12d, r12d
	jns .Lf9d05
.Lf9a1f:
	mov edi, 4
	mov rsi, r15
	call rbx
	mov rdx, r14
	imul rax, qword ptr [rbp - 2720], 1000
	mulx rcx, rcx, qword ptr [rbp - 2712]
	shr rcx, 18
	add rcx, rax
	cmp rcx, qword ptr [rbp - 104]
	jae .Lf9cff
	mov edi, 4
	mov rsi, r15
	call rbx
	mov rdx, r14
	imul rax, qword ptr [rbp - 2720], 1000
	mulx rcx, rcx, qword ptr [rbp - 2712]
	shr rcx, 18
	add rcx, rax
	cmp rcx, qword ptr [rbp - 64]
	jb .Lf9adf
	vmovups xmm0, xmmword ptr [rip + airplay_or_streams_block_ab88c0]
	mov rdx, qword ptr [rbp - 96]
	mov edi, r13d
	lea rsi, [rbp - 416]
	xor ecx, ecx
	mov r8, r15
	mov r9d, 16
	vmovaps xmmword ptr [rbp - 2720], xmm0
	call qword ptr [rip + sendto_ptr]
	mov edi, 4
	mov rsi, r15
	call rbx
	mov rdx, r14
	imul rax, qword ptr [rbp - 2720], 1000
	mulx rcx, rcx, qword ptr [rbp - 2712]
	shr rcx, 18
	lea rax, [rax + rcx + 500]
	mov qword ptr [rbp - 64], rax
.Lf9adf:
	lea rdi, [rbp - 88]
	mov esi, 1
	mov edx, 100
	mov dword ptr [rbp - 88], r13d
	mov dword ptr [rbp - 84], 1
	call qword ptr [rip + poll_ptr]
	test eax, eax
	jle .Lf9a10
	mov edx, 2048
	mov edi, r13d
	mov rsi, r15
	xor ecx, ecx
	call qword ptr [rip + recv_ptr]
	mov r12d, 4294967295
	cmp rax, 12
	jl .Lf9cdd
	cmp byte ptr [rbp - 2718], 0
	jns .Lf9cdd
	mov rbx, rax
	movbe cx, word ptr [rbp - 2710]
	movbe ax, word ptr [rbp - 2716]
	movbe r12w, word ptr [rbp - 2714]
	movbe r13w, word ptr [rbp - 2712]
	mov dword ptr [rbp - 44], 12
	mov word ptr [rbp - 50], cx
	test ax, ax
	je .Lf9ba6
	movzx r14d, ax
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf9b80:
	mov rdi, r15
	mov esi, ebx
	lea rdx, [rbp - 44]
	lea rcx, [rbp - 672]
	call read_dns_name
	test eax, eax
	jne .Lf9cc9
	add dword ptr [rbp - 44], 4
	dec r14d
	jne .Lf9b80
.Lf9ba6:
	movzx ecx, r13w
	movzx r13d, word ptr [rbp - 50]
	movzx eax, r12w
	mov r12d, 4294967295
	add ecx, eax
	add r13d, ecx
	je .Lf9ccf
	xor r14d, r14d
	jmp .Lf9be7
.Lf9bc9:
	mov rdx, qword ptr [rbp - 80]
.Lf9bcd:
	xor edi, edi
.Lf9bcf:
	cmp dil, byte ptr [rdx]
	je .Lf9cef
.Lf9bd8:
	inc r14d
	mov dword ptr [rbp - 44], ecx
	cmp r14d, r13d
	jae .Lf9ccf
.Lf9be7:
	mov rdi, r15
	mov esi, ebx
	lea rdx, [rbp - 44]
	lea rcx, [rbp - 672]
	call read_dns_name
	test eax, eax
	jne .Lf9ccf
	movsxd rcx, dword ptr [rbp - 44]
	lea rax, [rcx + 10]
	cmp rbx, rax
	jl .Lf9ccf
	movzx esi, byte ptr [rbp + rcx - 2720]
	movzx edi, byte ptr [rbp + rcx - 2719]
	movbe cx, word ptr [rbp + rcx - 2712]
	mov dword ptr [rbp - 44], eax
	movzx edx, cx
	lea ecx, [rdx + rax]
	movsxd r8, ecx
	cmp rbx, r8
	jl .Lf9ccf
	shl esi, 8
	or esi, edi
	cmp esi, 33
	jne .Lf9bd8
	cmp edx, 6
	jb .Lf9bd8
	movzx edi, byte ptr [rbp - 672]
	test dil, dil
	je .Lf9bc9
	mov rdx, qword ptr [rbp - 80]
	lea rsi, [rbp - 671]
	.byte 0x66,0x90
.Lf9c70:
	movzx r8d, byte ptr [rdx]
	test r8b, r8b
	je .Lf9bcf
	lea r9d, [rdi - 65]
	movzx r10d, dil
	or dil, 32
	cmp r9b, 26
	movzx edi, dil
	lea r9d, [r8 - 65]
	cmovae edi, r10d
	movzx r10d, r8b
	or r8b, 32
	cmp r9b, 26
	movzx r8d, r8b
	cmovae r8d, r10d
	cmp dil, r8b
	jne .Lf9bd8
	movzx edi, byte ptr [rsi]
	inc rdx
	inc rsi
	test dil, dil
	jne .Lf9c70
	jmp .Lf9bcd
.Lf9cc9:
	mov r12d, 4294967295
.Lf9ccf:
	mov r13d, dword ptr [rbp - 48]
	movabs r14, 4835703278458516699
.Lf9cdd:
	mov rbx, qword ptr [rip + clock_gettime_ptr]
	test r12d, r12d
	js .Lf9a1f
	jmp .Lf9d05
.Lf9cef:
	movbe ax, word ptr [rbp + rax - 2716]
	movzx r12d, ax
	jmp .Lf9ccf
.Lf9cff:
	mov r12d, 4294967295
.Lf9d05:
	mov edi, r13d
	call qword ptr [rip + close_ptr]
.Lf9d0e:
	mov eax, r12d
	add rsp, 2680
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf9d23:
	mov r13d, dword ptr [rbp - 48]
	mov word ptr [rbp + rax - 415], 8448
	cmp ebx, 295
	jg .Lf9d05
	mov r12d, dword ptr [rbp - 64]
	lea eax, [rbx + 3]
	add ebx, 5
	jmp .Lf999a
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size resolve_dacp_service, . - resolve_dacp_service
.endif

// Writes a dotted name as DNS labels.
.ifndef FROM_C_write_dns_name
	.section .text.write_dns_name,"ax",@progbits
	.globl write_dns_name
	.type write_dns_name,@function
write_dns_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp byte ptr [rcx], 0
	mov r12d, esi
	mov rbx, rdi
	mov dword ptr [rbp - 44], edx
	je .Lf9de7
	mov r15, rcx
	nop
.Lf9d70:
	mov rdi, r15
	mov esi, 46
	call qword ptr [rip + strchr_ptr]
	mov r13, rax
	test rax, rax
	je .Lf9d90
	mov rax, r13
	sub rax, r15
	jmp .Lf9d99
	.byte 0x66,0x90
.Lf9d90:
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
.Lf9d99:
	mov ecx, 4294967295
	cmp eax, 63
	jg .Lf9e02
	lea r14d, [r12 + rax + 1]
	cmp r14d, dword ptr [rbp - 44]
	jge .Lf9e02
	movsxd rcx, r12d
	inc r12d
	mov rsi, r15
	movsxd rdi, r12d
	movsxd r12, eax
	mov byte ptr [rbx + rcx], al
	add rdi, rbx
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	cmp r13, 1
	sbb r12d, -1
	movsxd rax, r12d
	mov r12d, r14d
	cmp byte ptr [r15 + rax], 0
	lea r15, [r15 + rax]
	jne .Lf9d70
	jmp .Lf9dea
.Lf9de7:
	mov r14d, r12d
.Lf9dea:
	mov ecx, 4294967295
	cmp r14d, dword ptr [rbp - 44]
	jge .Lf9e02
	movsxd rax, r14d
	inc r14d
	mov ecx, r14d
	mov byte ptr [rbx + rax], 0
.Lf9e02:
	mov eax, ecx
	add rsp, 8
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
	.size write_dns_name, . - write_dns_name
.endif

// Decodes base64 text into bytes.
.ifndef FROM_C_base64_decode
	.section .text.base64_decode,"ax",@progbits
	.globl base64_decode
	.type base64_decode,@function
base64_decode:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	movzx r12d, byte ptr [rdi]
	mov dword ptr [rbp - 44], edx
	mov qword ptr [rbp - 56], rsi
	test r12b, r12b
	je .Lf9ee9
	mov r15, rdi
	xor r13d, r13d
	xor ebx, ebx
	xor r14d, r14d
	inc r15
	jmp .Lf9e6f
.Lf9e55:
	add ebx, 6
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf9e60:
	movzx r12d, byte ptr [r15]
	inc r15
	mov eax, r13d
	test r12b, r12b
	je .Lf9eeb
.Lf9e6f:
	movsx esi, r12b
	mov edx, 65
	lea rdi, [rip + aAbcdefghijklmn_2]
	call qword ptr [rip + memchr_ptr]
	cmp r12b, 61
	ja .Lf9e9f
	movzx ecx, r12b
	movabs rdx, 2305843013508670976
	bt rdx, rcx
	jb .Lf9e60
.Lf9e9f:
	mov rdx, rax
	mov eax, 4294967295
	test rdx, rdx
	je .Lf9eeb
	mov rcx, rdx
	lea rsi, [rip + aAbcdefghijklmn_2]
	mov edx, r14d
	sub ecx, esi
	shl edx, 6
	mov r14d, ecx
	or r14d, edx
	cmp ebx, 2
	jl .Lf9e55
	cmp r13d, dword ptr [rbp - 44]
	jge .Lf9eeb
	mov rdx, qword ptr [rbp - 56]
	add ebx, -2
	movsxd rcx, r13d
	inc r13d
	shrx eax, r14d, ebx
	mov byte ptr [rdx + rcx], al
	jmp .Lf9e60
.Lf9ee9:
	xor eax, eax
.Lf9eeb:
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
	.size base64_decode, . - base64_decode
.endif

// Encodes bytes as base64 text.
.ifndef FROM_C_base64_encode
	.section .text.base64_encode,"ax",@progbits
	.globl base64_encode
	.type base64_encode,@function
base64_encode:
	test esi, esi
	jle .Lf9faa
	push rbp
	push r14
	push rbx
	mov r8d, esi
	xor esi, esi
	lea rcx, [rip + aAbcdefghijklmn_2]
	xor r9d, r9d
	xor r10d, r10d
	xor eax, eax
	jmp .Lf9f3b
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf9f30:
	add esi, 8
.Lf9f33:
	inc r9
	cmp r9, r8
	je .Lf9f86
.Lf9f3b:
	movzx r11d, byte ptr [rdi + r9]
	shl r10d, 8
	or r10d, r11d
	cmp esi, -2
	jl .Lf9f30
	movsxd rbx, eax
	add esi, 14
	add rbx, rdx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf9f60:
	lea ebp, [rsi - 12]
	inc eax
	add esi, -6
	shrx r14d, r10d, ebp
	and r14d, 63
	movzx ebp, byte ptr [r14 + rcx]
	mov byte ptr [rbx], bpl
	inc rbx
	cmp esi, 11
	ja .Lf9f60
	add esi, -6
	jmp .Lf9f33
.Lf9f86:
	test esi, esi
	pop rbx
	pop r14
	pop rbp
	je .Lf9fac
	mov dil, 6
	sub dil, sil
	shlx esi, r11d, edi
	and esi, 63
	movzx ecx, byte ptr [rsi + rcx]
	movsxd rsi, eax
	inc eax
	mov byte ptr [rdx + rsi], cl
	jmp .Lf9fac
.Lf9faa:
	xor eax, eax
.Lf9fac:
	cdqe
	mov byte ptr [rdx + rax], 0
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
	.size base64_encode, . - base64_encode
.endif

// Builds the AES tables once and expands a 128 bit key.
.ifndef FROM_C_aes_set_decrypt_key
	.section .text.aes_set_decrypt_key,"ax",@progbits
	.globl aes_set_decrypt_key
	.type aes_set_decrypt_key,@function
aes_set_decrypt_key:
	cmp byte ptr [rip + aes_sbox], 99
	je .Lfa523
	mov dl, 1
	mov ecx, 1
	lea rax, [rip + aes_sbox]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lfa3b0:
	movzx r8d, cl
	lea ecx, [r8 + r8]
	movsx r9d, r8b
	xor ecx, r8d
	lea r8d, [rdx + rdx]
	shr r9d, 7
	xor r8b, dl
	and r9d, 27
	lea edx, [4*r8]
	xor ecx, r9d
	xor dl, r8b
	mov r8d, edx
	shl r8b, 4
	xor r8b, dl
	mov edx, r8d
	xor dl, 9
	test r8b, r8b
	movzx r8d, r8b
	movzx edx, dl
	cmovns edx, r8d
	mov r8d, edx
	mov r9d, edx
	mov r11d, edx
	mov r10d, edx
	rol r8b
	rol r9b, 2
	rol r11b, 3
	rol r10b, 4
	xor r9b, r8b
	xor r10b, r11b
	movzx r8d, cl
	xor r10b, r9b
	xor r10b, dl
	xor r10b, 99
	mov byte ptr [r8 + rax], r10b
	cmp r8d, 1
	jne .Lfa3b0
	vmovdqa ymm0, ymmword ptr [rip + block_aed120]
	vmovdqa ymm2, ymmword ptr [rip + airplay_or_streams_block_aece60]
	vmovdqa ymm3, ymmword ptr [rip + block_aec0e0]
	xor ecx, ecx
	vpxor xmm1, xmm1, xmm1
	lea rdx, [rip + aes_decrypt_table_a]
	lea r8, [rip + aes_decrypt_table_b]
	lea r9, [rip + aes_decrypt_table_c]
	lea r10, [rip + aes_decrypt_table_d]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfa480:
	vpcmpgtb ymm5, ymm1, ymm0
	vpaddb ymm4, ymm0, ymm0
	vpand ymm5, ymm5, ymm2
	vpxor ymm5, ymm5, ymm4
	vpcmpgtb ymm4, ymm1, ymm4
	vpaddb ymm6, ymm5, ymm5
	vpand ymm4, ymm4, ymm2
	vpxor ymm4, ymm6, ymm4
	vpcmpgtb ymm6, ymm1, ymm6
	vpaddb ymm7, ymm4, ymm4
	vpand ymm6, ymm6, ymm2
	vpxor ymm6, ymm6, ymm7
	vpxor ymm7, ymm6, ymm0
	vpaddb ymm0, ymm0, ymm3
	vpxor ymm8, ymm7, ymm5
	vmovdqu ymmword ptr [rcx + rdx], ymm7
	vpxor ymm7, ymm7, ymm4
	vpxor ymm4, ymm5, ymm4
	vpxor ymm4, ymm6, ymm4
	vmovdqu ymmword ptr [rcx + r8], ymm8
	vmovdqu ymmword ptr [rcx + r9], ymm7
	vmovdqu ymmword ptr [rcx + r10], ymm4
	add rcx, 32
	cmp rcx, 256
	jne .Lfa480
	mov ecx, 1
	lea rdx, [rip + aes_inverse_sbox]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfa500:
	movzx r8d, byte ptr [rcx + rax]
	mov byte ptr [r8 + rdx], cl
	inc rcx
	cmp rcx, 256
	jne .Lfa500
	mov byte ptr [rip + airplay_or_streams_byte_54b1123], 0
	mov byte ptr [rip + aes_sbox], 99
.Lfa523:
	vmovdqu xmm0, xmmword ptr [rsi]
	mov al, 1
	mov edx, 16
	lea rcx, [rip + aes_sbox]
	vmovdqu xmmword ptr [rdi], xmm0
	jmp .Lfa573
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lfa540:
	vmovd xmm0, dword ptr [rdi + rdx - 16]
	vmovd xmm1, r8d
	cmp rdx, 172
	vpinsrb xmm1, xmm1, r10d, 1
	vpinsrb xmm1, xmm1, r9d, 2
	vpinsrb xmm1, xmm1, esi, 3
	vpxor xmm0, xmm0, xmm1
	vmovd dword ptr [rdi + rdx], xmm0
	lea rdx, [rdx + 4]
	jae .Lfa5c5
.Lfa573:
	mov r8d, dword ptr [rdi + rdx - 4]
	mov esi, r8d
	mov r9d, r8d
	mov r10d, r8d
	shr esi, 24
	shr r9d, 16
	shr r10d, 8
	test dl, 12
	jne .Lfa540
	movzx r10d, r10b
	movzx r11d, r8b
	movzx r9d, r9b
	movzx r8d, byte ptr [r10 + rcx]
	movzx r10d, byte ptr [r9 + rcx]
	movzx r9d, byte ptr [rsi + rcx]
	movzx esi, byte ptr [r11 + rcx]
	lea r11d, [rax + rax]
	xor r8b, al
	sar al, 7
	and al, 27
	xor al, r11b
	jmp .Lfa540
.Lfa5c5:
	vzeroupper
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size aes_set_decrypt_key, . - aes_set_decrypt_key
.endif

// Decrypts whole 16 byte blocks in place in CBC mode.
.ifndef FROM_C_aes_cbc_decrypt
	.section .text.aes_cbc_decrypt,"ax",@progbits
	.globl aes_cbc_decrypt
	.type aes_cbc_decrypt,@function
aes_cbc_decrypt:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov qword ptr [rsp - 32], rdi
	mov qword ptr [rsp - 16], rcx
	cmp rcx, 16
	jae .Lfa5f5
.Lfa5ea:
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lfa5f5:
	vmovdqu xmm0, xmmword ptr [rsi]
	mov eax, 16
	mov qword ptr [rsp - 64], 0
	jmp .Lfa6a7
	.byte 0x0f,0x1f,0x40,0x00
.Lfa610:
	vmovd xmm2, edi
	mov r9, qword ptr [rsp - 8]
	vpinsrb xmm2, xmm2, eax, 1
	mov rax, qword ptr [rsp - 64]
	vpinsrb xmm2, xmm2, r14d, 2
	mov qword ptr [rsp - 64], r9
	vpinsrb xmm2, xmm2, r15d, 3
	vpinsrb xmm2, xmm2, byte ptr [rsp - 96], 4
	vpinsrb xmm2, xmm2, byte ptr [rsp - 84], 5
	vpinsrb xmm2, xmm2, r8d, 6
	vpinsrb xmm2, xmm2, r11d, 7
	vpinsrb xmm2, xmm2, byte ptr [rsp - 92], 8
	vpinsrb xmm2, xmm2, byte ptr [rsp - 76], 9
	vpinsrb xmm2, xmm2, byte ptr [rsp - 88], 10
	vpinsrb xmm2, xmm2, ebx, 11
	vpinsrb xmm2, xmm2, byte ptr [rsp - 68], 12
	vpinsrb xmm2, xmm2, ecx, 13
	vpinsrb xmm2, xmm2, byte ptr [rsp - 72], 14
	vpinsrb xmm2, xmm2, ebp, 15
	vpxor xmm0, xmm2, xmm0
	vmovdqu xmmword ptr [rdx + rax], xmm0
	lea rax, [r9 + 16]
	vmovdqa xmm0, xmm1
	cmp rax, qword ptr [rsp - 16]
	ja .Lfa5ea
.Lfa6a7:
	mov rdi, qword ptr [rsp - 64]
	mov rsi, qword ptr [rsp - 32]
	mov qword ptr [rsp - 8], rax
	vmovdqu xmm1, xmmword ptr [rdx + rdi]
	vmovd r8d, xmm1
	xor r8b, byte ptr [rsi + 160]
	vpextrb r11d, xmm1, 1
	vpextrb eax, xmm1, 2
	vpextrb r14d, xmm1, 10
	vpextrb ebx, xmm1, 11
	vpextrb r13d, xmm1, 12
	vpextrb ecx, xmm1, 13
	vpextrb r15d, xmm1, 14
	vpextrb r12d, xmm1, 15
	mov byte ptr [rdx + rdi], r8b
	xor r11b, byte ptr [rsi + 161]
	mov byte ptr [rdx + rdi + 1], r11b
	xor al, byte ptr [rsi + 162]
	mov byte ptr [rdx + rdi + 2], al
	mov dword ptr [rsp - 80], eax
	vpextrb eax, xmm1, 3
	xor al, byte ptr [rsi + 163]
	mov byte ptr [rdx + rdi + 3], al
	mov dword ptr [rsp - 48], eax
	vpextrb eax, xmm1, 4
	xor al, byte ptr [rsi + 164]
	mov byte ptr [rdx + rdi + 4], al
	mov dword ptr [rsp - 96], eax
	vpextrb eax, xmm1, 5
	xor al, byte ptr [rsi + 165]
	mov byte ptr [rdx + rdi + 5], al
	mov dword ptr [rsp - 84], eax
	vpextrb eax, xmm1, 6
	xor al, byte ptr [rsi + 166]
	mov byte ptr [rdx + rdi + 6], al
	mov dword ptr [rsp - 52], eax
	vpextrb eax, xmm1, 7
	xor al, byte ptr [rsi + 167]
	mov byte ptr [rdx + rdi + 7], al
	mov dword ptr [rsp - 56], eax
	vpextrb eax, xmm1, 8
	xor al, byte ptr [rsi + 168]
	mov byte ptr [rdx + rdi + 8], al
	mov dword ptr [rsp - 92], eax
	vpextrb eax, xmm1, 9
	xor al, byte ptr [rsi + 169]
	mov byte ptr [rdx + rdi + 9], al
	mov dword ptr [rsp - 88], eax
	xor r14b, byte ptr [rsi + 170]
	mov byte ptr [rdx + rdi + 10], r14b
	xor bl, byte ptr [rsi + 171]
	mov byte ptr [rdx + rdi + 11], bl
	xor r13b, byte ptr [rsi + 172]
	mov byte ptr [rdx + rdi + 12], r13b
	xor cl, byte ptr [rsi + 173]
	mov byte ptr [rdx + rdi + 13], cl
	xor r15b, byte ptr [rsi + 174]
	mov byte ptr [rdx + rdi + 14], r15b
	xor r12b, byte ptr [rsi + 175]
	mov esi, 144
	mov qword ptr [rsp - 24], rsi
	mov byte ptr [rdx + rdi + 15], r12b
	nop
.Lfa7f0:
	lea rbp, [rip + aes_inverse_sbox]
	movzx eax, r13b
	mov r10, qword ptr [rsp - 32]
	mov r9, qword ptr [rsp - 24]
	movzx esi, r8b
	movzx r8d, byte ptr [rsp - 92]
	movzx eax, byte ptr [rax + rbp]
	movzx edi, byte ptr [r10 + r9]
	xor dil, byte ptr [rsi + rbp]
	movzx esi, byte ptr [rsp - 96]
	mov dword ptr [rsp - 68], eax
	movzx eax, cl
	movzx ecx, r11b
	movzx r11d, byte ptr [rsp - 88]
	movzx r13d, byte ptr [rcx + rbp]
	movzx ecx, byte ptr [rsp - 84]
	movzx eax, byte ptr [rax + rbp]
	movzx esi, byte ptr [rsi + rbp]
	movzx ecx, byte ptr [rcx + rbp]
	mov dword ptr [rsp - 96], esi
	movzx esi, byte ptr [r8 + rbp]
	mov dword ptr [rsp - 76], ecx
	movzx ecx, byte ptr [r11 + rbp]
	movzx r11d, r14b
	movzx r14d, byte ptr [r11 + rbp]
	movzx r11d, r15b
	movzx r8d, byte ptr [r11 + rbp]
	movzx r11d, byte ptr [rsp - 80]
	mov dword ptr [rsp - 92], esi
	movzx esi, byte ptr [r11 + rbp]
	movzx r11d, byte ptr [rsp - 52]
	movzx r11d, byte ptr [r11 + rbp]
	mov dword ptr [rsp - 72], r11d
	movzx r11d, byte ptr [rsp - 56]
	movzx r15d, byte ptr [r11 + rbp]
	movzx r11d, bl
	movzx ebx, r12b
	movzx r12d, byte ptr [rsp - 48]
	movzx ebx, byte ptr [rbx + rbp]
	movzx r11d, byte ptr [r11 + rbp]
	movzx ebp, byte ptr [r12 + rbp]
	mov r12, qword ptr [rsp - 64]
	mov dword ptr [rsp - 80], ebx
	mov ebx, dword ptr [rsp - 96]
	mov byte ptr [rdx + r12], dil
	xor al, byte ptr [r10 + r9 + 1]
	mov byte ptr [rdx + r12 + 1], al
	xor r14b, byte ptr [r10 + r9 + 2]
	mov byte ptr [rdx + r12 + 2], r14b
	xor r15b, byte ptr [r10 + r9 + 3]
	mov byte ptr [rdx + r12 + 3], r15b
	xor bl, byte ptr [r10 + r9 + 4]
	mov byte ptr [rdx + r12 + 4], bl
	mov dword ptr [rsp - 96], ebx
	mov ebx, dword ptr [rsp - 80]
	xor r13b, byte ptr [r10 + r9 + 5]
	mov byte ptr [rdx + r12 + 5], r13b
	mov dword ptr [rsp - 84], r13d
	mov r13d, dword ptr [rsp - 92]
	xor r8b, byte ptr [r10 + r9 + 6]
	mov byte ptr [rdx + r12 + 6], r8b
	xor r11b, byte ptr [r10 + r9 + 7]
	mov byte ptr [rdx + r12 + 7], r11b
	xor r13b, byte ptr [r10 + r9 + 8]
	mov byte ptr [rdx + r12 + 8], r13b
	mov dword ptr [rsp - 92], r13d
	mov r13d, dword ptr [rsp - 76]
	xor r13b, byte ptr [r10 + r9 + 9]
	mov byte ptr [rdx + r12 + 9], r13b
	mov dword ptr [rsp - 76], r13d
	xor sil, byte ptr [r10 + r9 + 10]
	mov byte ptr [rdx + r12 + 10], sil
	mov dword ptr [rsp - 88], esi
	mov esi, dword ptr [rsp - 68]
	xor bl, byte ptr [r10 + r9 + 11]
	mov byte ptr [rdx + r12 + 11], bl
	xor sil, byte ptr [r10 + r9 + 12]
	mov byte ptr [rdx + r12 + 12], sil
	mov dword ptr [rsp - 68], esi
	mov esi, dword ptr [rsp - 72]
	xor cl, byte ptr [r10 + r9 + 13]
	mov byte ptr [rdx + r12 + 13], cl
	xor sil, byte ptr [r10 + r9 + 14]
	mov byte ptr [rdx + r12 + 14], sil
	mov dword ptr [rsp - 72], esi
	xor bpl, byte ptr [r10 + r9 + 15]
	mov byte ptr [rdx + r12 + 15], bpl
	test r9, r9
	je .Lfa610
	mov dword ptr [rsp - 40], ebp
	movzx edi, dil
	movzx eax, al
	lea rbp, [rip + aes_decrypt_table_b]
	lea r13, [rip + aes_decrypt_table_d]
	movzx r14d, r14b
	lea r12, [rip + aes_decrypt_table_c]
	movzx r15d, r15b
	mov r9, qword ptr [rsp - 64]
	mov dword ptr [rsp - 44], ecx
	add qword ptr [rsp - 24], -16
	movzx esi, byte ptr [rax + rbp]
	xor sil, byte ptr [rdi + r13]
	lea rbp, [rip + aes_decrypt_table_a]
	xor sil, byte ptr [r14 + r12]
	xor sil, byte ptr [r15 + rbp]
	mov byte ptr [rdx + r9], sil
	mov dword ptr [rsp - 36], esi
	lea rsi, [rip + aes_decrypt_table_b]
	movzx r10d, byte ptr [rax + r13]
	xor r10b, byte ptr [rdi + rbp]
	xor r10b, byte ptr [r14 + rsi]
	xor r10b, byte ptr [r15 + r12]
	mov byte ptr [rdx + r9 + 1], r10b
	movzx ecx, byte ptr [rax + rbp]
	xor cl, byte ptr [rdi + r12]
	xor cl, byte ptr [r14 + r13]
	mov r13, rsi
	xor cl, byte ptr [r15 + rsi]
	mov byte ptr [rdx + r9 + 2], cl
	mov dword ptr [rsp - 80], ecx
	movzx eax, byte ptr [rax + r12]
	xor al, byte ptr [rdi + rsi]
	movzx esi, byte ptr [rsp - 84]
	movzx edi, r8b
	movzx r8d, r11b
	xor al, byte ptr [r14 + rbp]
	lea r14, [rip + aes_decrypt_table_d]
	xor al, byte ptr [r15 + r14]
	lea r15, [rip + aes_decrypt_table_b]
	mov byte ptr [rdx + r9 + 3], al
	mov dword ptr [rsp - 48], eax
	movzx eax, byte ptr [rsp - 96]
	movzx ecx, byte ptr [rsi + r13]
	xor cl, byte ptr [rax + r14]
	xor cl, byte ptr [rdi + r12]
	xor cl, byte ptr [r8 + rbp]
	mov byte ptr [rdx + r9 + 4], cl
	mov dword ptr [rsp - 96], ecx
	movzx ecx, byte ptr [rsi + r14]
	xor cl, byte ptr [rax + rbp]
	xor cl, byte ptr [rdi + r13]
	xor cl, byte ptr [r8 + r12]
	mov byte ptr [rdx + r9 + 5], cl
	mov dword ptr [rsp - 84], ecx
	movzx ecx, byte ptr [rsi + rbp]
	xor cl, byte ptr [rax + r12]
	xor cl, byte ptr [rdi + r14]
	xor cl, byte ptr [r8 + r13]
	mov byte ptr [rdx + r9 + 6], cl
	mov dword ptr [rsp - 52], ecx
	movzx ecx, byte ptr [rsi + r12]
	xor cl, byte ptr [rax + r13]
	movzx eax, byte ptr [rsp - 92]
	movzx esi, byte ptr [rsp - 88]
	xor cl, byte ptr [rdi + rbp]
	movzx edi, bl
	xor cl, byte ptr [r8 + r14]
	mov dword ptr [rsp - 56], ecx
	mov byte ptr [rdx + r9 + 7], cl
	movzx ecx, byte ptr [rsp - 76]
	movzx r8d, byte ptr [rcx + r13]
	xor r8b, byte ptr [rax + r14]
	xor r8b, byte ptr [rsi + r12]
	xor r8b, byte ptr [rdi + rbp]
	mov byte ptr [rdx + r9 + 8], r8b
	mov dword ptr [rsp - 92], r8d
	mov r8, r14
	movzx r11d, byte ptr [rcx + r14]
	xor r11b, byte ptr [rax + rbp]
	xor r11b, byte ptr [rsi + r13]
	xor r11b, byte ptr [rdi + r12]
	mov byte ptr [rdx + r9 + 9], r11b
	mov dword ptr [rsp - 88], r11d
	movzx r11d, byte ptr [rsp - 40]
	movzx r14d, byte ptr [rcx + rbp]
	xor r14b, byte ptr [rax + r12]
	xor r14b, byte ptr [rsi + r8]
	xor r14b, byte ptr [rdi + r13]
	mov byte ptr [rdx + r9 + 10], r14b
	movzx ebx, byte ptr [rcx + r12]
	xor bl, byte ptr [rax + r13]
	mov rax, r8
	xor bl, byte ptr [rsi + rbp]
	movzx esi, byte ptr [rsp - 68]
	xor bl, byte ptr [rdi + r8]
	movzx edi, byte ptr [rsp - 44]
	mov byte ptr [rdx + r9 + 11], bl
	movzx r13d, byte ptr [rdi + r13]
	xor r13b, byte ptr [rsi + r8]
	movzx r8d, byte ptr [rsp - 72]
	xor r13b, byte ptr [r8 + r12]
	xor r13b, byte ptr [r11 + rbp]
	mov byte ptr [rdx + r9 + 12], r13b
	movzx ecx, byte ptr [rdi + rax]
	xor cl, byte ptr [rsi + rbp]
	xor cl, byte ptr [r8 + r15]
	xor cl, byte ptr [r11 + r12]
	mov byte ptr [rdx + r9 + 13], cl
	movzx r15d, byte ptr [rdi + rbp]
	xor r15b, byte ptr [rsi + r12]
	xor r15b, byte ptr [r8 + rax]
	lea rax, [rip + aes_decrypt_table_b]
	xor r15b, byte ptr [r11 + rax]
	mov byte ptr [rdx + r9 + 14], r15b
	movzx r12d, byte ptr [rdi + r12]
	xor r12b, byte ptr [rsi + rax]
	lea rax, [rip + aes_decrypt_table_d]
	xor r12b, byte ptr [r8 + rbp]
	mov r8d, dword ptr [rsp - 36]
	xor r12b, byte ptr [r11 + rax]
	mov r11d, r10d
	mov byte ptr [rdx + r9 + 15], r12b
	jmp .Lfa7f0
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size aes_cbc_decrypt, . - aes_cbc_decrypt
.endif

// Raises a big number to a power modulo another.
.ifndef FROM_C_rsa_mod_exp
	.section .text.rsa_mod_exp,"ax",@progbits
	.globl rsa_mod_exp
	.type rsa_mod_exp,@function
rsa_mod_exp:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1624
	mov r13, qword ptr [rip + memset_ptr]
	mov r15d, dword ptr [r8]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbp - 88], rdx
	mov qword ptr [rbp - 72], rsi
	mov qword ptr [rbp - 80], rdi
	lea rdi, [rbp - 1408]
	mov edx, 516
	xor esi, esi
	mov ebx, r9d
	mov r12, r8
	mov dword ptr [rbp - 44], ecx
	vmovdqu ymmword ptr [rbp - 608], ymm0
	vmovdqu ymmword ptr [rbp - 384], ymm0
	vmovdqu ymmword ptr [rbp - 416], ymm0
	vmovdqu ymmword ptr [rbp - 448], ymm0
	vmovdqu ymmword ptr [rbp - 480], ymm0
	vmovdqu ymmword ptr [rbp - 512], ymm0
	vmovdqu ymmword ptr [rbp - 544], ymm0
	vmovdqu ymmword ptr [rbp - 576], ymm0
	mov dword ptr [rbp - 608], 1
	vzeroupper
	call r13
	lea r14d, [4*rbx]
	mov edx, 260
	vpxor xmm0, xmm0, xmm0
	lea eax, [rbx + rbx]
	xor esi, esi
	mov dword ptr [rbp - 96], 0
	sub rdx, r14
	lea rdi, [rbp + r14 - 880]
	mov dword ptr [rbp + 4*rax - 1408], 1
	vmovdqu ymmword ptr [rbp - 128], ymm0
	vmovdqu ymmword ptr [rbp - 160], ymm0
	vmovdqu ymmword ptr [rbp - 192], ymm0
	vmovdqu ymmword ptr [rbp - 224], ymm0
	vmovdqu ymmword ptr [rbp - 256], ymm0
	vmovdqu ymmword ptr [rbp - 288], ymm0
	vmovdqu ymmword ptr [rbp - 320], ymm0
	vmovdqu ymmword ptr [rbp - 352], ymm0
	vzeroupper
	call r13
	lea rdi, [rbp - 880]
	mov rsi, r12
	mov rdx, r14
	mov qword ptr [rbp - 56], r12
	call qword ptr [rip + memcpy_ptr]
	lea eax, [rbx + 1]
	mov edi, ebx
	mov qword ptr [rbp - 64], rbx
	mov edx, eax
	mov ecx, eax
	shl edi, 6
	shr edx, 5
	or edi, 32
	and ecx, 224
	shl rdx, 7
	jmp .Lfad29
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfad20:
	cmp esi, 1
	jle .Lfaecf
.Lfad29:
	mov esi, edi
	xor edi, edi
	vpxor xmm0, xmm0, xmm0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfad40:
	vmovdqu ymm1, ymmword ptr [rbp + rdi - 352]
	vmovdqu ymm2, ymmword ptr [rbp + rdi - 320]
	vmovdqu ymm3, ymmword ptr [rbp + rdi - 288]
	vmovdqu ymm4, ymmword ptr [rbp + rdi - 256]
	vpsrld ymm5, ymm1, 31
	vpsrld ymm6, ymm2, 31
	vpsrld ymm7, ymm3, 31
	vperm2i128 ymm8, ymm0, ymm5, 33
	vpsrld ymm0, ymm4, 31
	vpalignr ymm5, ymm5, ymm8, 12
	vperm2i128 ymm8, ymm1, ymm2, 33
	vpaddd ymm1, ymm1, ymm1
	vpor ymm1, ymm1, ymm5
	vmovdqu ymmword ptr [rbp + rdi - 352], ymm1
	vpsrld ymm8, ymm8, 31
	vpalignr ymm6, ymm6, ymm8, 12
	vperm2i128 ymm8, ymm2, ymm3, 33
	vpaddd ymm2, ymm2, ymm2
	vpor ymm2, ymm2, ymm6
	vmovdqu ymmword ptr [rbp + rdi - 320], ymm2
	vpsrld ymm8, ymm8, 31
	vpalignr ymm7, ymm7, ymm8, 12
	vperm2i128 ymm8, ymm3, ymm4, 33
	vpaddd ymm3, ymm3, ymm3
	vpaddd ymm4, ymm4, ymm4
	vpor ymm3, ymm3, ymm7
	vmovdqu ymmword ptr [rbp + rdi - 288], ymm3
	vpsrld ymm8, ymm8, 31
	vpalignr ymm8, ymm0, ymm8, 12
	vpor ymm4, ymm8, ymm4
	vmovdqu ymmword ptr [rbp + rdi - 256], ymm4
	sub rdi, -128
	cmp rdx, rdi
	jne .Lfad40
	cmp ecx, eax
	je .Lfae46
	vextracti128 xmm0, ymm0, 1
	mov rdi, rcx
	vpextrd r8d, xmm0, 3
	.byte 0x66,0x90
.Lfae20:
	mov r9d, dword ptr [rbp + 4*rdi - 352]
	mov r10d, r9d
	shr r9d, 31
	lea r8d, [r8 + 2*r10]
	mov dword ptr [rbp + 4*rdi - 352], r8d
	inc rdi
	mov r8d, r9d
	cmp rax, rdi
	jne .Lfae20
.Lfae46:
	lea edi, [rsi - 1]
	mov r8d, edi
	shr r8d, 5
	shrx r8d, dword ptr [rbp + 4*r8 - 1408], edi
	and r8d, 1
	or dword ptr [rbp - 352], r8d
	mov r8, rax
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfae70:
	test r8, r8
	jle .Lfae91
	mov r9d, dword ptr [rbp + 4*r8 - 884]
	cmp dword ptr [rbp + 4*r8 - 356], r9d
	lea r8, [r8 - 1]
	je .Lfae70
	jbe .Lfad20
.Lfae91:
	xor r8d, r8d
	xor r9d, r9d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfaea0:
	mov r10d, dword ptr [rbp + 4*r8 - 880]
	add r10, r9
	mov r9d, dword ptr [rbp + 4*r8 - 352]
	sub r9, r10
	mov dword ptr [rbp + 4*r8 - 352], r9d
	shr r9, 63
	inc r8
	cmp rax, r8
	jne .Lfaea0
	jmp .Lfad20
.Lfaecf:
	mov eax, r15d
	mov edx, 2
	mov esi, 2
	mov ecx, 2
	lea r12, [rbp - 1664]
	imul eax, r15d
	mov rdi, r12
	sub edx, eax
	imul edx, r15d
	mov eax, edx
	imul eax, r15d
	sub esi, eax
	imul esi, edx
	mov rdx, r14
	mov eax, esi
	imul eax, r15d
	sub ecx, eax
	imul ecx, esi
	lea rsi, [rbp - 352]
	imul r15d, ecx
	add r15d, -2
	imul r15d, ecx
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov r14, qword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 72]
	lea rdi, [rbp - 352]
	mov rdx, r12
	mov r8d, r15d
	mov rcx, r14
	mov r9d, ebx
	call rsa_montgomery_multiply
	lea r13, [rbp - 880]
	lea rsi, [rbp - 608]
	mov rdx, r12
	mov rcx, r14
	mov r8d, r15d
	mov r9d, ebx
	mov rdi, r13
	call rsa_montgomery_multiply
	shl dword ptr [rbp - 44], 3
	xor r12d, r12d
	xor r14d, r14d
	jmp .Lfaf89
	.byte 0x0f,0x1f,0x40,0x00
.Lfaf80:
	inc r12d
	cmp dword ptr [rbp - 44], r12d
	je .Lfafe7
.Lfaf89:
	mov rcx, qword ptr [rbp - 88]
	mov eax, r12d
	shr eax, 3
	movzx ebx, byte ptr [rcx + rax]
	test r14d, r14d
	je .Lfafb5
	mov rcx, qword ptr [rbp - 56]
	mov rdi, r13
	mov rsi, r13
	mov rdx, r13
	mov r8d, r15d
	mov r9, qword ptr [rbp - 64]
	call rsa_montgomery_multiply
.Lfafb5:
	mov eax, r12d
	not eax
	and eax, 7
	bt ebx, eax
	jae .Lfaf80
	mov rcx, qword ptr [rbp - 56]
	mov rdi, r13
	mov rsi, r13
	lea rdx, [rbp - 352]
	mov r8d, r15d
	mov r9, qword ptr [rbp - 64]
	call rsa_montgomery_multiply
	mov r14d, 1
	jmp .Lfaf80
.Lfafe7:
	mov rdi, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 56]
	lea rsi, [rbp - 880]
	lea rdx, [rbp - 608]
	mov r8d, r15d
	mov r9, qword ptr [rbp - 64]
	call rsa_montgomery_multiply
	add rsp, 1624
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
	.size rsa_mod_exp, . - rsa_mod_exp
.endif

// Pads a short message and applies the RSA private key.
.ifndef FROM_C_rsa_sign_pkcs1
	.section .text.rsa_sign_pkcs1,"ax",@progbits
	.globl rsa_sign_pkcs1
	.type rsa_sign_pkcs1,@function
rsa_sign_pkcs1:
	mov eax, 4294967295
	cmp esi, 245
	ja .Lfb0b6
	cmp dword ptr [rip + is_airport_key_loaded], 0
	je .Lfb0b6
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 264
	mov rbx, rdx
	mov edx, 253
	mov r14, rdi
	lea rdi, [rbp - 286]
	mov r15d, esi
	mov word ptr [rbp - 288], 256
	sub edx, esi
	mov esi, 255
	call qword ptr [rip + memset_ptr]
	mov edx, r15d
	lea r15, [rbp - 288]
	mov rsi, r14
	mov rdi, r15
	sub rdi, rdx
	mov byte ptr [rdi + 255], 0
	add rdi, 256
	call qword ptr [rip + memcpy_ptr]
	mov rdi, r15
	mov rsi, rbx
	call rsa_private_operation
	xor eax, eax
	add rsp, 264
	pop rbx
	pop r14
	pop r15
	pop rbp
.Lfb0b6:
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
	.size rsa_sign_pkcs1, . - rsa_sign_pkcs1
.endif

// Applies the RSA private key to one 256 byte block.
.ifndef FROM_C_rsa_private_operation
	.section .text.rsa_private_operation,"ax",@progbits
	.globl rsa_private_operation
	.type rsa_private_operation,@function
rsa_private_operation:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 2072
	vpxor xmm0, xmm0, xmm0
	mov rbx, rsi
	add rdi, 255
	xor eax, eax
	xor ecx, ecx
	vmovdqu ymmword ptr [rbp - 704], ymm0
	vmovdqu ymmword ptr [rbp - 736], ymm0
	vmovdqu ymmword ptr [rbp - 768], ymm0
	vmovdqu ymmword ptr [rbp - 800], ymm0
	vmovdqu ymmword ptr [rbp - 832], ymm0
	vmovdqu ymmword ptr [rbp - 864], ymm0
	vmovdqu ymmword ptr [rbp - 896], ymm0
	vmovdqu ymmword ptr [rbp - 928], ymm0
	vmovdqu ymmword ptr [rbp - 1568], ymm0
	vmovdqu ymmword ptr [rbp - 1536], ymm0
	vmovdqu ymmword ptr [rbp - 1504], ymm0
	vmovdqu ymmword ptr [rbp - 1472], ymm0
	vmovdqu ymmword ptr [rbp - 1440], ymm0
	vmovdqu ymmword ptr [rbp - 1408], ymm0
	vmovdqu ymmword ptr [rbp - 1376], ymm0
	vmovdqu ymmword ptr [rbp - 1344], ymm0
	.byte 0x66,0x90
.Lfb160:
	movzx edx, byte ptr [rdi]
	mov esi, eax
	add eax, 8
	dec rdi
	and sil, 24
	shlx edx, edx, esi
	mov esi, ecx
	inc rcx
	and esi, -4
	or dword ptr [rbp + rsi - 1568], edx
	cmp rcx, 256
	jne .Lfb160
	vmovups ymm2, ymmword ptr [rip + rsa_private_prime_p]
	vmovups ymm1, ymmword ptr [rip + airplay_or_streams_block_54b0530]
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rbp - 288], 0
	mov ecx, 2048
	mov dword ptr [rbp - 16], 0
	vmovdqu ymmword ptr [rbp - 320], ymm0
	vmovdqu ymmword ptr [rbp - 352], ymm0
	vmovdqu ymmword ptr [rbp - 384], ymm0
	vmovdqu ymmword ptr [rbp - 416], ymm0
	vmovdqu ymmword ptr [rbp - 48], ymm0
	vmovdqu ymmword ptr [rbp - 80], ymm0
	vmovdqu ymmword ptr [rbp - 112], ymm0
	vmovdqu ymmword ptr [rbp - 144], ymm0
	vmovdqu ymmword ptr [rbp - 176], ymm0
	vmovdqu ymmword ptr [rbp - 208], ymm0
	vmovdqu ymmword ptr [rbp - 240], ymm0
	vmovdqu ymmword ptr [rbp - 272], ymm0
	vmovups ymmword ptr [rbp - 544], ymm2
	vmovups ymmword ptr [rbp - 512], ymm1
	vmovdqu ymm2, ymmword ptr [rip + airplay_or_streams_block_54b0550]
	vmovdqu ymm1, ymmword ptr [rip + airplay_or_streams_block_54b0570]
	vmovdqu ymmword ptr [rbp - 480], ymm2
	vmovdqu ymmword ptr [rbp - 448], ymm1
	jmp .Lfb249
	nop
.Lfb240:
	cmp eax, 1
	jbe .Lfb3ad
.Lfb249:
	vmovdqu ymm0, ymmword ptr [rbp - 272]
	vmovdqu ymm1, ymmword ptr [rbp - 240]
	vmovdqu ymm2, ymmword ptr [rbp - 208]
	vmovdqu ymm3, ymmword ptr [rbp - 176]
	mov eax, ecx
	vperm2i128 ymm8, ymm0, ymm0, 10
	vpsrld ymm4, ymm0, 31
	vpsrld ymm5, ymm1, 31
	vpsrld ymm6, ymm2, 31
	vpsrld ymm7, ymm3, 31
	vpsrld ymm8, ymm8, 31
	vpalignr ymm4, ymm4, ymm8, 12
	vperm2i128 ymm8, ymm0, ymm1, 33
	vpaddd ymm0, ymm0, ymm0
	vpor ymm0, ymm0, ymm4
	vmovdqu ymmword ptr [rbp - 272], ymm0
	vextracti128 xmm0, ymm7, 1
	vpsrld ymm8, ymm8, 31
	vpextrd ecx, xmm0, 3
	vpalignr ymm5, ymm5, ymm8, 12
	vperm2i128 ymm8, ymm1, ymm2, 33
	vpaddd ymm1, ymm1, ymm1
	vpor ymm1, ymm1, ymm5
	vmovdqu ymmword ptr [rbp - 240], ymm1
	vpsrld ymm8, ymm8, 31
	vpalignr ymm6, ymm6, ymm8, 12
	vperm2i128 ymm8, ymm2, ymm3, 33
	vpaddd ymm2, ymm2, ymm2
	vpaddd ymm3, ymm3, ymm3
	vpor ymm2, ymm2, ymm6
	vmovdqu ymmword ptr [rbp - 208], ymm2
	vpsrld ymm8, ymm8, 31
	vpalignr ymm8, ymm7, ymm8, 12
	vpor ymm3, ymm8, ymm3
	vmovdqu ymmword ptr [rbp - 176], ymm3
	mov edx, dword ptr [rbp - 144]
	lea ecx, [rcx + 2*rdx]
	mov dword ptr [rbp - 144], ecx
	lea ecx, [rax - 1]
	mov edx, ecx
	shr edx, 5
	shrx edx, dword ptr [rbp + 4*rdx - 1568], ecx
	and edx, 1
	or dword ptr [rbp - 272], edx
	mov edx, 32
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfb350:
	cmp rdx, -1
	je .Lfb370
	mov esi, dword ptr [rbp + 4*rdx - 544]
	cmp dword ptr [rbp + 4*rdx - 272], esi
	lea rdx, [rdx - 1]
	je .Lfb350
	jbe .Lfb240
.Lfb370:
	xor edx, edx
	xor esi, esi
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfb380:
	mov edi, dword ptr [rbp + 4*rdx - 544]
	add rdi, rsi
	mov esi, dword ptr [rbp + 4*rdx - 272]
	sub rsi, rdi
	mov dword ptr [rbp + 4*rdx - 272], esi
	shr rsi, 63
	inc rdx
	cmp rdx, 33
	jne .Lfb380
	jmp .Lfb240
.Lfb3ad:
	vmovups ymm1, ymmword ptr [rbp - 240]
	vmovups ymm2, ymmword ptr [rbp - 208]
	vmovdqu ymm0, ymmword ptr [rbp - 272]
	vmovdqu ymm3, ymmword ptr [rbp - 176]
	mov dword ptr [rbp - 288], 0
	mov ecx, 2048
	mov dword ptr [rbp - 16], 0
	vmovups ymmword ptr [rbp - 1888], ymm2
	vmovups ymmword ptr [rbp - 1920], ymm1
	vmovups ymm2, ymmword ptr [rip + rsa_private_prime_q]
	vmovups ymm1, ymmword ptr [rip + airplay_or_streams_block_54b05b0]
	vmovdqu ymmword ptr [rbp - 1952], ymm0
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rbp - 1856], ymm3
	vmovdqu ymmword ptr [rbp - 320], ymm0
	vmovdqu ymmword ptr [rbp - 352], ymm0
	vmovdqu ymmword ptr [rbp - 384], ymm0
	vmovdqu ymmword ptr [rbp - 416], ymm0
	vmovdqu ymmword ptr [rbp - 48], ymm0
	vmovdqu ymmword ptr [rbp - 80], ymm0
	vmovdqu ymmword ptr [rbp - 112], ymm0
	vmovdqu ymmword ptr [rbp - 144], ymm0
	vmovdqu ymmword ptr [rbp - 176], ymm0
	vmovdqu ymmword ptr [rbp - 208], ymm0
	vmovdqu ymmword ptr [rbp - 240], ymm0
	vmovdqu ymmword ptr [rbp - 272], ymm0
	vmovups ymmword ptr [rbp - 544], ymm2
	vmovups ymmword ptr [rbp - 512], ymm1
	vmovdqu ymm2, ymmword ptr [rip + airplay_or_streams_block_54b05d0]
	vmovdqu ymm1, ymmword ptr [rip + airplay_or_streams_block_54b05f0]
	vmovdqu ymmword ptr [rbp - 480], ymm2
	vmovdqu ymmword ptr [rbp - 448], ymm1
	jmp .Lfb4a9
.Lfb4a0:
	cmp eax, 1
	jbe .Lfb60d
.Lfb4a9:
	vmovdqu ymm0, ymmword ptr [rbp - 272]
	vmovdqu ymm1, ymmword ptr [rbp - 240]
	vmovdqu ymm2, ymmword ptr [rbp - 208]
	vmovdqu ymm3, ymmword ptr [rbp - 176]
	mov eax, ecx
	vperm2i128 ymm8, ymm0, ymm0, 10
	vpsrld ymm4, ymm0, 31
	vpsrld ymm5, ymm1, 31
	vpsrld ymm6, ymm2, 31
	vpsrld ymm7, ymm3, 31
	vpsrld ymm8, ymm8, 31
	vpalignr ymm4, ymm4, ymm8, 12
	vperm2i128 ymm8, ymm0, ymm1, 33
	vpaddd ymm0, ymm0, ymm0
	vpor ymm0, ymm0, ymm4
	vmovdqu ymmword ptr [rbp - 272], ymm0
	vextracti128 xmm0, ymm7, 1
	vpsrld ymm8, ymm8, 31
	vpextrd ecx, xmm0, 3
	vpalignr ymm5, ymm5, ymm8, 12
	vperm2i128 ymm8, ymm1, ymm2, 33
	vpaddd ymm1, ymm1, ymm1
	vpor ymm1, ymm1, ymm5
	vmovdqu ymmword ptr [rbp - 240], ymm1
	vpsrld ymm8, ymm8, 31
	vpalignr ymm6, ymm6, ymm8, 12
	vperm2i128 ymm8, ymm2, ymm3, 33
	vpaddd ymm2, ymm2, ymm2
	vpaddd ymm3, ymm3, ymm3
	vpor ymm2, ymm2, ymm6
	vmovdqu ymmword ptr [rbp - 208], ymm2
	vpsrld ymm8, ymm8, 31
	vpalignr ymm8, ymm7, ymm8, 12
	vpor ymm3, ymm8, ymm3
	vmovdqu ymmword ptr [rbp - 176], ymm3
	mov edx, dword ptr [rbp - 144]
	lea ecx, [rcx + 2*rdx]
	mov dword ptr [rbp - 144], ecx
	lea ecx, [rax - 1]
	mov edx, ecx
	shr edx, 5
	shrx edx, dword ptr [rbp + 4*rdx - 1568], ecx
	and edx, 1
	or dword ptr [rbp - 272], edx
	mov edx, 32
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfb5b0:
	cmp rdx, -1
	je .Lfb5d0
	mov esi, dword ptr [rbp + 4*rdx - 544]
	cmp dword ptr [rbp + 4*rdx - 272], esi
	lea rdx, [rdx - 1]
	je .Lfb5b0
	jbe .Lfb4a0
.Lfb5d0:
	xor edx, edx
	xor esi, esi
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfb5e0:
	mov edi, dword ptr [rbp + 4*rdx - 544]
	add rdi, rsi
	mov esi, dword ptr [rbp + 4*rdx - 272]
	sub rsi, rdi
	mov dword ptr [rbp + 4*rdx - 272], esi
	shr rsi, 63
	inc rdx
	cmp rdx, 33
	jne .Lfb5e0
	jmp .Lfb4a0
.Lfb60d:
	vmovdqu ymm0, ymmword ptr [rbp - 272]
	vmovups ymm1, ymmword ptr [rbp - 240]
	vmovups ymm2, ymmword ptr [rbp - 208]
	vmovdqu ymm3, ymmword ptr [rbp - 176]
	lea rdx, [rip + rsa_private_exponent_p]
	lea r8, [rip + rsa_private_prime_p]
	lea rdi, [rbp - 2080]
	lea rsi, [rbp - 1952]
	mov ecx, 128
	mov r9d, 32
	vmovdqu ymmword ptr [rbp - 1728], ymm3
	vmovups ymmword ptr [rbp - 1760], ymm2
	vmovups ymmword ptr [rbp - 1792], ymm1
	vmovdqu ymmword ptr [rbp - 1824], ymm0
	vzeroupper
	call rsa_mod_exp
	lea rdx, [rip + rsa_private_exponent_q]
	lea r8, [rip + rsa_private_prime_q]
	lea rdi, [rbp - 1056]
	lea rsi, [rbp - 1824]
	mov ecx, 128
	mov r9d, 32
	call rsa_mod_exp
	vmovups ymm2, ymmword ptr [rip + rsa_private_prime_p]
	vmovups ymm1, ymmword ptr [rip + airplay_or_streams_block_54b0530]
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rbp - 288], 0
	mov ecx, 1024
	mov dword ptr [rbp - 16], 0
	vmovdqu ymmword ptr [rbp - 320], ymm0
	vmovdqu ymmword ptr [rbp - 352], ymm0
	vmovdqu ymmword ptr [rbp - 384], ymm0
	vmovdqu ymmword ptr [rbp - 416], ymm0
	vmovdqu ymmword ptr [rbp - 48], ymm0
	vmovdqu ymmword ptr [rbp - 80], ymm0
	vmovdqu ymmword ptr [rbp - 112], ymm0
	vmovdqu ymmword ptr [rbp - 144], ymm0
	vmovdqu ymmword ptr [rbp - 176], ymm0
	vmovdqu ymmword ptr [rbp - 208], ymm0
	vmovdqu ymmword ptr [rbp - 240], ymm0
	vmovdqu ymmword ptr [rbp - 272], ymm0
	vmovups ymmword ptr [rbp - 544], ymm2
	vmovups ymmword ptr [rbp - 512], ymm1
	vmovdqu ymm2, ymmword ptr [rip + airplay_or_streams_block_54b0550]
	vmovdqu ymm1, ymmword ptr [rip + airplay_or_streams_block_54b0570]
	vmovdqu ymmword ptr [rbp - 480], ymm2
	vmovdqu ymmword ptr [rbp - 448], ymm1
	jmp .Lfb769
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lfb760:
	cmp eax, 1
	jbe .Lfb8cd
.Lfb769:
	vmovdqu ymm0, ymmword ptr [rbp - 272]
	vmovdqu ymm1, ymmword ptr [rbp - 240]
	vmovdqu ymm2, ymmword ptr [rbp - 208]
	vmovdqu ymm3, ymmword ptr [rbp - 176]
	mov eax, ecx
	vperm2i128 ymm8, ymm0, ymm0, 10
	vpsrld ymm4, ymm0, 31
	vpsrld ymm5, ymm1, 31
	vpsrld ymm6, ymm2, 31
	vpsrld ymm7, ymm3, 31
	vpsrld ymm8, ymm8, 31
	vpalignr ymm4, ymm4, ymm8, 12
	vperm2i128 ymm8, ymm0, ymm1, 33
	vpaddd ymm0, ymm0, ymm0
	vpor ymm0, ymm0, ymm4
	vmovdqu ymmword ptr [rbp - 272], ymm0
	vextracti128 xmm0, ymm7, 1
	vpsrld ymm8, ymm8, 31
	vpextrd ecx, xmm0, 3
	vpalignr ymm5, ymm5, ymm8, 12
	vperm2i128 ymm8, ymm1, ymm2, 33
	vpaddd ymm1, ymm1, ymm1
	vpor ymm1, ymm1, ymm5
	vmovdqu ymmword ptr [rbp - 240], ymm1
	vpsrld ymm8, ymm8, 31
	vpalignr ymm6, ymm6, ymm8, 12
	vperm2i128 ymm8, ymm2, ymm3, 33
	vpaddd ymm2, ymm2, ymm2
	vpaddd ymm3, ymm3, ymm3
	vpor ymm2, ymm2, ymm6
	vmovdqu ymmword ptr [rbp - 208], ymm2
	vpsrld ymm8, ymm8, 31
	vpalignr ymm8, ymm7, ymm8, 12
	vpor ymm3, ymm8, ymm3
	vmovdqu ymmword ptr [rbp - 176], ymm3
	mov edx, dword ptr [rbp - 144]
	lea ecx, [rcx + 2*rdx]
	mov dword ptr [rbp - 144], ecx
	lea ecx, [rax - 1]
	mov edx, ecx
	shr edx, 5
	shrx edx, dword ptr [rbp + 4*rdx - 1056], ecx
	and edx, 1
	or dword ptr [rbp - 272], edx
	mov edx, 32
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfb870:
	cmp rdx, -1
	je .Lfb890
	mov esi, dword ptr [rbp + 4*rdx - 544]
	cmp dword ptr [rbp + 4*rdx - 272], esi
	lea rdx, [rdx - 1]
	je .Lfb870
	jbe .Lfb760
.Lfb890:
	xor edx, edx
	xor esi, esi
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfb8a0:
	mov edi, dword ptr [rbp + 4*rdx - 544]
	add rdi, rsi
	mov esi, dword ptr [rbp + 4*rdx - 272]
	sub rsi, rdi
	mov dword ptr [rbp + 4*rdx - 272], esi
	shr rsi, 63
	inc rdx
	cmp rdx, 33
	jne .Lfb8a0
	jmp .Lfb760
.Lfb8cd:
	vmovdqu ymm0, ymmword ptr [rbp - 272]
	vmovups ymm1, ymmword ptr [rbp - 240]
	vmovups ymm2, ymmword ptr [rbp - 208]
	vmovdqu ymm3, ymmword ptr [rbp - 176]
	xor ecx, ecx
	xor eax, eax
	vmovdqu ymmword ptr [rbp - 576], ymm3
	vmovups ymmword ptr [rbp - 608], ymm2
	vmovups ymmword ptr [rbp - 640], ymm1
	vmovdqu ymmword ptr [rbp - 672], ymm0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfb920:
	mov esi, dword ptr [rbp + 4*rax - 672]
	mov edx, dword ptr [rbp + 4*rax - 2080]
	add rsi, rcx
	sub rdx, rsi
	mov rcx, rdx
	mov dword ptr [rbp + 4*rax - 672], edx
	inc rax
	shr rcx, 63
	cmp rax, 32
	jne .Lfb920
	test rdx, rdx
	jns .Lfb988
	xor eax, eax
	lea rcx, [rip + rsa_private_modulus]
	xor edx, edx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lfb960:
	mov esi, dword ptr [rbp + 4*rax - 672]
	add rsi, rdx
	mov edx, dword ptr [rcx + 4*rax + 256]
	add rdx, rsi
	mov dword ptr [rbp + 4*rax - 672], edx
	shr rdx, 32
	inc rax
	cmp rax, 32
	jne .Lfb960
.Lfb988:
	vpxor xmm0, xmm0, xmm0
	lea rcx, [rbp - 1312]
	xor edx, edx
	lea rax, [rip + rsa_private_modulus]
	vmovdqu ymmword ptr [rbp - 1088], ymm0
	vmovdqu ymmword ptr [rbp - 1120], ymm0
	vmovdqu ymmword ptr [rbp - 1152], ymm0
	vmovdqu ymmword ptr [rbp - 1184], ymm0
	vmovdqu ymmword ptr [rbp - 1216], ymm0
	vmovdqu ymmword ptr [rbp - 1248], ymm0
	vmovdqu ymmword ptr [rbp - 1280], ymm0
	vmovdqu ymmword ptr [rbp - 1312], ymm0
	.byte 0x0f,0x1f,0x40,0x00
.Lfb9e0:
	mov esi, dword ptr [rbp + 4*rdx - 672]
	xor edi, edi
	xor r8d, r8d
	.byte 0x0f,0x1f,0x40,0x00
.Lfb9f0:
	mov r9d, dword ptr [rax + 4*rdi + 512]
	mov r10d, dword ptr [rcx + 4*rdi]
	imul r9, rsi
	add r10, r8
	add r10, r9
	mov r8, r10
	mov dword ptr [rcx + 4*rdi], r10d
	inc rdi
	shr r8, 32
	cmp rdi, 32
	jne .Lfb9f0
	mov dword ptr [rbp + 4*rdx - 1184], r8d
	inc rdx
	add rcx, 4
	cmp rdx, 32
	jne .Lfb9e0
	vmovups ymm2, ymmword ptr [rip + rsa_private_prime_p]
	vmovups ymm1, ymmword ptr [rip + airplay_or_streams_block_54b0530]
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rbp - 288], 0
	mov edx, 2048
	mov dword ptr [rbp - 16], 0
	vmovdqu ymmword ptr [rbp - 320], ymm0
	vmovdqu ymmword ptr [rbp - 352], ymm0
	vmovdqu ymmword ptr [rbp - 384], ymm0
	vmovdqu ymmword ptr [rbp - 416], ymm0
	vmovdqu ymmword ptr [rbp - 48], ymm0
	vmovdqu ymmword ptr [rbp - 80], ymm0
	vmovdqu ymmword ptr [rbp - 112], ymm0
	vmovdqu ymmword ptr [rbp - 144], ymm0
	vmovdqu ymmword ptr [rbp - 176], ymm0
	vmovdqu ymmword ptr [rbp - 208], ymm0
	vmovdqu ymmword ptr [rbp - 240], ymm0
	vmovdqu ymmword ptr [rbp - 272], ymm0
	vmovups ymmword ptr [rbp - 544], ymm2
	vmovups ymmword ptr [rbp - 512], ymm1
	vmovdqu ymm2, ymmword ptr [rip + airplay_or_streams_block_54b0550]
	vmovdqu ymm1, ymmword ptr [rip + airplay_or_streams_block_54b0570]
	vmovdqu ymmword ptr [rbp - 480], ymm2
	vmovdqu ymmword ptr [rbp - 448], ymm1
	jmp .Lfbaf9
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfbaf0:
	cmp ecx, 1
	jbe .Lfbc5e
.Lfbaf9:
	vmovdqu ymm0, ymmword ptr [rbp - 272]
	vmovdqu ymm1, ymmword ptr [rbp - 240]
	vmovdqu ymm2, ymmword ptr [rbp - 208]
	vmovdqu ymm3, ymmword ptr [rbp - 176]
	mov ecx, edx
	vperm2i128 ymm8, ymm0, ymm0, 10
	vpsrld ymm4, ymm0, 31
	vpsrld ymm5, ymm1, 31
	vpsrld ymm6, ymm2, 31
	vpsrld ymm7, ymm3, 31
	vpsrld ymm8, ymm8, 31
	vpalignr ymm4, ymm4, ymm8, 12
	vperm2i128 ymm8, ymm0, ymm1, 33
	vpaddd ymm0, ymm0, ymm0
	vpor ymm0, ymm0, ymm4
	vmovdqu ymmword ptr [rbp - 272], ymm0
	vextracti128 xmm0, ymm7, 1
	vpsrld ymm8, ymm8, 31
	vpextrd edx, xmm0, 3
	vpalignr ymm5, ymm5, ymm8, 12
	vperm2i128 ymm8, ymm1, ymm2, 33
	vpaddd ymm1, ymm1, ymm1
	vpor ymm1, ymm1, ymm5
	vmovdqu ymmword ptr [rbp - 240], ymm1
	vpsrld ymm8, ymm8, 31
	vpalignr ymm6, ymm6, ymm8, 12
	vperm2i128 ymm8, ymm2, ymm3, 33
	vpaddd ymm2, ymm2, ymm2
	vpaddd ymm3, ymm3, ymm3
	vpor ymm2, ymm2, ymm6
	vmovdqu ymmword ptr [rbp - 208], ymm2
	vpsrld ymm8, ymm8, 31
	vpalignr ymm8, ymm7, ymm8, 12
	vpor ymm3, ymm8, ymm3
	vmovdqu ymmword ptr [rbp - 176], ymm3
	mov esi, dword ptr [rbp - 144]
	lea edx, [rdx + 2*rsi]
	mov dword ptr [rbp - 144], edx
	lea edx, [rcx - 1]
	mov esi, edx
	shr esi, 5
	shrx esi, dword ptr [rbp + 4*rsi - 1312], edx
	and esi, 1
	or dword ptr [rbp - 272], esi
	mov esi, 32
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfbc00:
	cmp rsi, -1
	je .Lfbc20
	mov edi, dword ptr [rbp + 4*rsi - 544]
	cmp dword ptr [rbp + 4*rsi - 272], edi
	lea rsi, [rsi - 1]
	je .Lfbc00
	jbe .Lfbaf0
.Lfbc20:
	xor esi, esi
	xor edi, edi
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfbc30:
	mov r8d, dword ptr [rbp + 4*rsi - 544]
	add r8, rdi
	mov edi, dword ptr [rbp + 4*rsi - 272]
	sub rdi, r8
	mov dword ptr [rbp + 4*rsi - 272], edi
	shr rdi, 63
	inc rsi
	cmp rsi, 33
	jne .Lfbc30
	jmp .Lfbaf0
.Lfbc5e:
	vmovups ymm0, ymmword ptr [rbp - 272]
	vmovups ymm1, ymmword ptr [rbp - 240]
	vmovups ymm2, ymmword ptr [rbp - 208]
	vmovups ymm3, ymmword ptr [rbp - 176]
	lea rcx, [rbp - 272]
	xor edx, edx
	vmovups ymmword ptr [rbp - 1696], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 1600], ymm3
	vmovups ymmword ptr [rbp - 1632], ymm2
	vmovups ymmword ptr [rbp - 1664], ymm1
	vmovups ymmword ptr [rbp - 272], ymm0
	vmovups ymmword ptr [rbp - 240], ymm0
	vmovups ymmword ptr [rbp - 208], ymm0
	vmovups ymmword ptr [rbp - 176], ymm0
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 80], ymm0
	vmovups ymmword ptr [rbp - 48], ymm0
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfbcf0:
	mov esi, dword ptr [rbp + 4*rdx - 1696]
	xor edi, edi
	xor r8d, r8d
	.byte 0x0f,0x1f,0x40,0x00
.Lfbd00:
	mov r9d, dword ptr [rax + 4*rdi + 384]
	mov r10d, dword ptr [rcx + 4*rdi]
	imul r9, rsi
	add r10, r8
	add r10, r9
	mov r8, r10
	mov dword ptr [rcx + 4*rdi], r10d
	inc rdi
	shr r8, 32
	cmp rdi, 32
	jne .Lfbd00
	mov dword ptr [rbp + 4*rdx - 144], r8d
	inc rdx
	add rcx, 4
	cmp rdx, 32
	jne .Lfbcf0
	vmovups ymm0, ymmword ptr [rbp - 1056]
	vmovups ymm1, ymmword ptr [rbp - 1024]
	vmovups ymm2, ymmword ptr [rbp - 992]
	vmovups ymm3, ymmword ptr [rbp - 960]
	xor eax, eax
	xor ecx, ecx
	vmovups ymmword ptr [rbp - 832], ymm3
	vmovups ymmword ptr [rbp - 864], ymm2
	vmovups ymmword ptr [rbp - 896], ymm1
	vmovups ymmword ptr [rbp - 928], ymm0
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfbd90:
	mov edx, dword ptr [rbp + 4*rax - 272]
	add rdx, rcx
	mov ecx, dword ptr [rbp + 4*rax - 928]
	add rcx, rdx
	mov dword ptr [rbp + 4*rax - 272], ecx
	shr rcx, 32
	inc rax
	cmp rax, 64
	jne .Lfbd90
	vmovdqa xmm0, xmmword ptr [rip + block_ab6780]
	vpbroadcastd xmm1, dword ptr [rip + int_aee018]
	vmovd xmm2, dword ptr [rip + block_ab7310]
	vmovq xmm3, qword ptr [rip + airplay_or_streams_long_ab63a0]
	vpbroadcastd xmm4, dword ptr [rip + int_aedddc]
	mov eax, 256
	lea rcx, [rbp - 260]
	.byte 0x66,0x90
.Lfbdf0:
	vpbroadcastd xmm5, dword ptr [rcx - 12]
	vpbroadcastd xmm7, dword ptr [rcx - 8]
	vpbroadcastd xmm8, dword ptr [rcx - 4]
	vpbroadcastd xmm9, dword ptr [rcx]
	vpshufd xmm6, xmm0, 27
	vpaddd xmm0, xmm0, xmm4
	add rcx, 16
	vpslld xmm6, xmm6, 3
	vpand xmm6, xmm6, xmm1
	vpsrlvd xmm5, xmm5, xmm6
	vpsrlvd xmm7, xmm7, xmm6
	vpsrlvd xmm8, xmm8, xmm6
	vpsrlvd xmm6, xmm9, xmm6
	vpshufb xmm8, xmm8, xmm2
	vpshufb xmm6, xmm6, xmm2
	vpshufb xmm5, xmm5, xmm3
	vpshufb xmm7, xmm7, xmm3
	vpunpckldq xmm6, xmm6, xmm8
	vpunpckldq xmm5, xmm7, xmm5
	vpblendd xmm5, xmm6, xmm5, 12
	vmovdqu xmmword ptr [rbx + rax - 16], xmm5
	add rax, -16
	jne .Lfbdf0
	add rsp, 2072
	pop rbx
	pop rbp
	vzeroupper
	ret
	int3
	int3
	int3
	.size rsa_private_operation, . - rsa_private_operation
.endif

// RSA decrypts a block and removes its OAEP padding.
.ifndef FROM_C_rsa_oaep_decrypt
	.section .text.rsa_oaep_decrypt,"ax",@progbits
	.globl rsa_oaep_decrypt
	.type rsa_oaep_decrypt,@function
rsa_oaep_decrypt:
	cmp dword ptr [rip + is_airport_key_loaded], 0
	je .Lfc3a2
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 632
	mov qword ptr [rbp - 104], rsi
	lea rsi, [rbp - 400]
	mov dword ptr [rbp - 68], edx
	call rsa_private_operation
	vmovups ymm1, ymmword ptr [rbp - 347]
	vmovups ymm2, ymmword ptr [rbp - 315]
	vmovups ymm0, ymmword ptr [rbp - 379]
	vmovdqu ymm3, ymmword ptr [rbp - 283]
	lea rdi, [rbp - 672]
	lea rdx, [rbp - 64]
	mov esi, 239
	vmovups ymmword ptr [rbp - 640], ymm1
	vmovups ymmword ptr [rbp - 608], ymm2
	vmovups ymm2, ymmword ptr [rbp - 251]
	vmovups ymm1, ymmword ptr [rbp - 219]
	vmovups ymmword ptr [rbp - 672], ymm0
	vmovdqu ymmword ptr [rbp - 576], ymm3
	vmovups ymmword ptr [rbp - 544], ymm2
	vmovups ymmword ptr [rbp - 512], ymm1
	vmovdqu ymm2, ymmword ptr [rbp - 187]
	vmovups ymm1, ymmword ptr [rbp - 176]
	vmovdqu ymmword ptr [rbp - 480], ymm2
	vmovups ymmword ptr [rbp - 469], ymm1
	mov dword ptr [rbp - 437], 0
	vzeroupper
	call sha1_hash
	vmovups xmm0, xmmword ptr [rbp - 399]
	lea r12, [rbp - 375]
	xor edi, edi
	mov ecx, 235
	mov r15d, 234
	lea rdx, [rbp - 378]
	vxorps xmm0, xmm0, xmmword ptr [rbp - 64]
	vmovups xmmword ptr [rbp - 399], xmm0
	vmovss xmm0, dword ptr [rbp - 383]
	vxorps xmm0, xmm0, xmmword ptr [rbp - 48]
	vmovss dword ptr [rbp - 383], xmm0
	jmp .Lfbfc4
	nop dword ptr [rax]
.Lfbf90:
	mov rcx, qword ptr [rbp - 144]
	mov rdx, qword ptr [rbp - 128]
	mov r15, qword ptr [rbp - 136]
	mov rax, qword ptr [rbp - 120]
	add r12, 20
	add rcx, -20
	add rdx, 20
	add r15, -20
	cmp eax, 11
	lea eax, [rax + 1]
	mov edi, eax
	je .Lfc177
.Lfbfc4:
	vmovaps xmm0, xmmword ptr [rip + block_3480480]
	cmp rcx, 19
	mov esi, 19
	lea rax, [rbp - 95]
	mov r13d, 19
	mov qword ptr [rbp - 136], r15
	mov qword ptr [rbp - 144], rcx
	vmovd xmm1, dword ptr [rip + block_ab74d0]
	mov qword ptr [rbp - 120], rdi
	mov qword ptr [rbp - 128], rdx
	mov dword ptr [rbp - 48], 3285377520
	cmovb rsi, rcx
	lea rcx, [rbp - 400]
	lea r14, [rax + rsi]
	lea rbx, [rdx + rsi]
	sub r13, rsi
	sub r15, rsi
	inc rsi
	mov eax, dword ptr [rcx + 17]
	mov qword ptr [rbp - 112], rsi
	lea rsi, [rbp - 672]
	mov qword ptr [rsi + 120], 0
	vmovaps xmmword ptr [rbp - 64], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rsi + 88], ymm0
	vmovups ymmword ptr [rsi + 56], ymm0
	vmovups ymmword ptr [rsi + 24], ymm0
	vmovups xmm0, xmmword ptr [rcx + 1]
	mov dword ptr [rbp - 656], eax
	vmovaps xmmword ptr [rbp - 672], xmm0
	vmovd xmm0, edi
	lea rdi, [rbp - 64]
	vpbroadcastd xmm0, xmm0
	vpshufb xmm0, xmm0, xmm1
	vmovd dword ptr [rbp - 652], xmm0
	mov byte ptr [rbp - 648], -128
	mov byte ptr [rbp - 609], -64
	mov dword ptr [rsi + 59], 0
	mov dword ptr [rsi + 56], 0
	vzeroupper
	call sha1_transform
	vpbroadcastd xmm0, dword ptr [rbp - 64]
	vmovd xmm5, dword ptr [rip + block_ab74d0]
	vpbroadcastd xmm1, dword ptr [rbp - 60]
	vpbroadcastd xmm2, dword ptr [rbp - 56]
	vmovq xmm4, qword ptr [rip + long_ab9180]
	vpbroadcastd xmm3, dword ptr [rbp - 52]
	mov rsi, qword ptr [rbp - 112]
	mov ecx, 8
	mov eax, esi
	and eax, 7
	cmove rax, rcx
	xor ecx, ecx
	sub rsi, rax
	vpshufb xmm0, xmm0, xmm5
	vpshufb xmm1, xmm1, xmm5
	vpshufb xmm2, xmm2, xmm4
	vpunpckldq xmm0, xmm0, xmm1
	vpshufb xmm1, xmm3, xmm4
	vpunpckldq xmm1, xmm2, xmm1
	vpblendd xmm0, xmm0, xmm1, 12
	vmovdqa xmmword ptr [rbp - 96], xmm0
	vpbroadcastd xmm0, dword ptr [rbp - 48]
	vpshufb xmm0, xmm0, xmm5
	vmovd dword ptr [rbp - 80], xmm0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfc120:
	vmovsd xmm0, qword ptr [rbp + rcx - 96]
	vmovss xmm1, dword ptr [r12 + rcx - 4]
	mov edx, dword ptr [rbp + rcx - 92]
	vxorps xmm0, xmm1, xmm0
	vmovss dword ptr [r12 + rcx - 4], xmm0
	xor dword ptr [r12 + rcx], edx
	add rcx, 8
	cmp rsi, rcx
	jne .Lfc120
	neg rax
	.byte 0x0f,0x1f,0x40,0x00
.Lfc150:
	cmp rax, r15
	je .Lfbf90
	movzx ecx, byte ptr [r14 + rax]
	inc r14
	dec r13
	dec r15
	xor byte ptr [rbx + rax], cl
	inc rbx
	cmp rax, r13
	jne .Lfc150
	jmp .Lfbf90
.Lfc177:
	vmovaps xmm0, xmmword ptr [rip + block_3480480]
	lea rdi, [rbp - 64]
	lea rsi, [rbp - 672]
	mov dword ptr [rbp - 48], 3285377520
	vmovaps xmmword ptr [rbp - 64], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 672], ymm0
	vmovups ymmword ptr [rbp - 640], ymm0
	vmovups ymmword ptr [rbp - 576], ymm0
	vmovups ymmword ptr [rbp - 608], ymm0
	mov byte ptr [rbp - 672], -128
	mov qword ptr [rbp - 616], 0
	vzeroupper
	call sha1_transform
	vpbroadcastd xmm0, dword ptr [rbp - 64]
	vmovd xmm4, dword ptr [rip + block_ab74d0]
	vpbroadcastd xmm1, dword ptr [rbp - 60]
	vpbroadcastd xmm2, dword ptr [rbp - 56]
	vmovq xmm5, qword ptr [rip + long_ab9180]
	vpbroadcastd xmm3, dword ptr [rbp - 52]
	cmp byte ptr [rbp - 400], 0
	mov eax, 4294967295
	vpshufb xmm0, xmm0, xmm4
	vpshufb xmm1, xmm1, xmm4
	vpshufb xmm2, xmm2, xmm5
	vpunpckldq xmm0, xmm0, xmm1
	vpshufb xmm1, xmm3, xmm5
	vpunpckldq xmm1, xmm2, xmm1
	vpblendd xmm0, xmm0, xmm1, 12
	vmovdqa xmmword ptr [rbp - 96], xmm0
	vpbroadcastd xmm0, dword ptr [rbp - 48]
	vpshufb xmm0, xmm0, xmm4
	vmovd dword ptr [rbp - 80], xmm0
	jne .Lfc437
	vmovdqu xmm0, xmmword ptr [rbp - 379]
	vmovd xmm1, dword ptr [rbp - 363]
	vmovd xmm2, dword ptr [rbp - 80]
	vpxor xmm0, xmm0, xmmword ptr [rbp - 96]
	vpxor xmm1, xmm1, xmm2
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	jne .Lfc437
	mov rsi, -25
	lea rdx, [rbp - 359]
	vpxor xmm1, xmm1, xmm1
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfc290:
	vmovdqu xmm0, xmmword ptr [rdx]
	lea rcx, [rsi - 16]
	vpcmpeqb xmm2, xmm0, xmm1
	vpmovmskb edi, xmm2
	xor edi, 65535
	test edi, edi
	jne .Lfc2ba
	add rdx, 16
	cmp rsi, -217
	mov rsi, rcx
	jne .Lfc290
.Lfc2ba:
	mov r12d, dword ptr [rbp - 68]
	test di, di
	mov rdi, qword ptr [rbp - 104]
	je .Lfc3a8
	vpxor xmm1, xmm1, xmm1
	mov r8b, 16
	vpcmpeqb xmm0, xmm0, xmm1
	vpandn xmm0, xmm0, xmmword ptr [rip + airplay_or_streams_block_ab95b0]
	vpextrb edx, xmm0, 1
	vmovd esi, xmm0
	cmp sil, dl
	cmova edx, esi
	vpextrb esi, xmm0, 2
	cmp dl, sil
	cmovbe edx, esi
	vpextrb esi, xmm0, 3
	cmp dl, sil
	cmovbe edx, esi
	vpextrb esi, xmm0, 4
	cmp dl, sil
	cmovbe edx, esi
	vpextrb esi, xmm0, 5
	cmp dl, sil
	cmovbe edx, esi
	vpextrb esi, xmm0, 6
	cmp dl, sil
	cmovbe edx, esi
	vpextrb esi, xmm0, 7
	cmp dl, sil
	cmovbe edx, esi
	vpextrb esi, xmm0, 8
	cmp dl, sil
	cmovbe edx, esi
	vpextrb esi, xmm0, 9
	cmp dl, sil
	cmovbe edx, esi
	vpextrb esi, xmm0, 10
	cmp dl, sil
	cmovbe edx, esi
	vpextrb esi, xmm0, 11
	cmp dl, sil
	cmovbe edx, esi
	vpextrb esi, xmm0, 12
	cmp dl, sil
	cmovbe edx, esi
	vpextrb esi, xmm0, 13
	cmp dl, sil
	cmovbe edx, esi
	vpextrb esi, xmm0, 14
	cmp dl, sil
	cmovbe edx, esi
	vpextrb esi, xmm0, 15
	cmp dl, sil
	cmovbe edx, esi
	sub r8b, dl
	movzx edx, r8b
	sub rdx, rcx
	jmp .Lfc40a
.Lfc3a2:
	mov eax, 4294967295
	ret
.Lfc3a8:
	cmp byte ptr [rbp - 151], 0
	mov edx, 249
	jne .Lfc40a
	cmp byte ptr [rbp - 150], 0
	mov edx, 250
	jne .Lfc40a
	cmp byte ptr [rbp - 149], 0
	mov edx, 251
	jne .Lfc40a
	cmp byte ptr [rbp - 148], 0
	mov edx, 252
	jne .Lfc40a
	cmp byte ptr [rbp - 147], 0
	mov edx, 253
	jne .Lfc40a
	cmp byte ptr [rbp - 146], 0
	mov edx, 254
	jne .Lfc40a
	cmp byte ptr [rbp - 145], 0
	mov edx, 255
	je .Lfc437
.Lfc40a:
	mov ecx, edx
	cmp byte ptr [rbp + rcx - 400], 1
	jne .Lfc437
	mov ebx, 255
	sub ebx, edx
	cmp ebx, r12d
	jg .Lfc437
	lea rsi, [rbp + rcx - 400]
	mov edx, ebx
	inc rsi
	call qword ptr [rip + memcpy_ptr]
	mov eax, ebx
.Lfc437:
	add rsp, 632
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
	.size rsa_oaep_decrypt, . - rsa_oaep_decrypt
.endif

// Decodes the built in AirPort RSA key and checks it with a round trip.
.ifndef FROM_C_load_airport_rsa_key
	.section .text.load_airport_rsa_key,"ax",@progbits
	.globl load_airport_rsa_key
	.type load_airport_rsa_key,@function
load_airport_rsa_key:
	xor eax, eax
	cmp dword ptr [rip + is_airport_key_loaded], 0
	je .Lfc45c
	ret
.Lfc45c:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1432
	xor r14d, r14d
	mov r13b, 77
	lea r12, [rip + airplay_or_streams_data_ab9961]
	lea rbx, [rip + aAbcdefghijklmn_2]
	xor r15d, r15d
	mov dword ptr [rbp - 64], 0
	jmp .Lfc4ad
.Lfc490:
	add r15d, 6
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfc4a0:
	movzx r13d, byte ptr [r12]
	inc r12
	test r13b, r13b
	je .Lfc526
.Lfc4ad:
	movsx esi, r13b
	mov edx, 65
	mov rdi, rbx
	call qword ptr [rip + memchr_ptr]
	cmp r13b, 61
	ja .Lfc4d9
	movzx ecx, r13b
	movabs rdx, 2305843013508670976
	bt rdx, rcx
	jb .Lfc4a0
.Lfc4d9:
	test rax, rax
	je .Lfc65a
	mov ecx, r14d
	sub eax, ebx
	shl ecx, 6
	mov r14d, eax
	or r14d, ecx
	cmp r15d, 2
	jl .Lfc490
	cmp dword ptr [rbp - 64], 1299
	jg .Lfc65a
	mov edx, dword ptr [rbp - 64]
	add r15d, -2
	shrx eax, r14d, r15d
	movsxd rcx, edx
	inc edx
	mov dword ptr [rbp - 64], edx
	lea rdx, [rip + airport_key_der_bytes]
	mov byte ptr [rcx + rdx], al
	jmp .Lfc4a0
.Lfc526:
	cmp dword ptr [rbp - 64], 10
	mov eax, 4294967295
	jl .Lfc65f
	cmp byte ptr [rip + airport_key_der_bytes], 48
	jne .Lfc65f
	mov eax, dword ptr [rbp - 64]
	lea rbx, [rip + airport_key_der_bytes]
	lea rcx, [rip + airplay_or_streams_data_54b07a4]
	xor edx, edx
	add rbx, rax
	mov eax, 4294967295
	jmp .Lfc57c
	nop
.Lfc560:
	mov dword ptr [rbp + 4*rdx - 112], esi
	mov qword ptr [rbp + 8*rdx - 192], r9
.Lfc56c:
	add rcx, r8
	inc rdx
	cmp rdx, 9
	je .Lfc674
.Lfc57c:
	mov rdi, rbx
	sub rdi, rcx
	cmp rdi, 2
	jl .Lfc65f
	cmp byte ptr [rcx], 2
	jne .Lfc65f
	movzx esi, byte ptr [rcx + 1]
	test sil, sil
	js .Lfc5b0
	mov r9d, 2
	jmp .Lfc5fb
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfc5b0:
	and esi, 127
	lea r8d, [rsi - 3]
	cmp r8d, -2
	jb .Lfc65f
	mov r8, rsi
	add r8, 2
	cmp rdi, r8
	jb .Lfc65f
	mov r9d, esi
	xor esi, esi
	xor r10d, r10d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lfc5e0:
	mov r11d, esi
	movzx esi, byte ptr [rcx + r10 + 2]
	inc r10
	shl r11d, 8
	or esi, r11d
	cmp r9, r10
	jne .Lfc5e0
	mov r9d, r8d
.Lfc5fb:
	sub rdi, r9
	movsxd r8, esi
	cmp rdi, r8
	jl .Lfc65f
	add rcx, r9
	cmp esi, 2
	jl .Lfc640
	mov edi, esi
	mov r9, rcx
	lea rdi, [rcx + rdi - 1]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfc620:
	cmp byte ptr [r9], 0
	jne .Lfc560
	inc r9
	cmp esi, 2
	lea esi, [rsi - 1]
	jg .Lfc620
	mov esi, 1
	jmp .Lfc643
	.byte 0x0f,0x1f,0x40,0x00
.Lfc640:
	mov rdi, rcx
.Lfc643:
	mov dword ptr [rbp + 4*rdx - 112], esi
	mov qword ptr [rbp + 8*rdx - 192], rdi
	test rdi, rdi
	jne .Lfc56c
	jmp .Lfc65f
.Lfc65a:
	mov eax, 4294967295
.Lfc65f:
	add rsp, 1432
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.Lfc674:
	vmovdqa xmm1, xmmword ptr [rbp - 96]
	vpbroadcastd xmm0, dword ptr [rip + airplay_or_streams_int_aedb78]
	mov edx, 256
	xor edx, dword ptr [rbp - 108]
	mov ecx, dword ptr [rbp - 80]
	cmp ecx, 129
	setge sil
	vpcmpgtd xmm0, xmm1, xmm0
	vmovmskps edi, xmm0
	or edi, edx
	setne dl
	or dl, sil
	jne .Lfc65f
	mov eax, ecx
	mov ecx, 255
	add rcx, qword ptr [rbp - 184]
	vxorps xmm0, xmm0, xmm0
	xor edx, edx
	lea rbx, [rip + rsa_private_modulus]
	xor esi, esi
	vmovups ymmword ptr [rip + rsa_private_modulus], ymm0
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b0430], ymm0
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b0450], ymm0
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b0470], ymm0
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b0490], ymm0
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b04b0], ymm0
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b04d0], ymm0
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b04f0], ymm0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfc710:
	movzx edi, byte ptr [rcx]
	mov r8d, edx
	add edx, 8
	dec rcx
	and r8b, 24
	shlx edi, edi, r8d
	mov r8d, esi
	inc rsi
	and r8d, -4
	or dword ptr [r8 + rbx], edi
	cmp rsi, 256
	jne .Lfc710
	mov rdx, qword ptr [rbp - 160]
	vmovd ecx, xmm1
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + rsa_private_prime_p], ymm0
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b0530], ymm0
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b0550], ymm0
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b0570], ymm0
	test ecx, ecx
	jle .Lfc7ae
	mov ecx, ecx
	xor esi, esi
	xor edi, edi
	lea rdx, [rcx + rdx - 1]
	shl rcx, 3
	.byte 0x66,0x90
.Lfc780:
	movzx r8d, byte ptr [rdx]
	mov r9d, esi
	add rsi, 8
	dec rdx
	and r9b, 24
	shlx r8d, r8d, r9d
	mov r9d, edi
	inc rdi
	and r9d, -4
	or dword ptr [r9 + rbx + 256], r8d
	cmp rcx, rsi
	jne .Lfc780
.Lfc7ae:
	mov rdx, qword ptr [rbp - 152]
	vpextrd ecx, xmm1, 1
	vmovups ymmword ptr [rip + rsa_private_prime_q], ymm0
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b05b0], ymm0
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b05d0], ymm0
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b05f0], ymm0
	test ecx, ecx
	jle .Lfc81e
	mov ecx, ecx
	xor esi, esi
	xor edi, edi
	lea rdx, [rcx + rdx - 1]
	shl rcx, 3
	.byte 0x66,0x90
.Lfc7f0:
	movzx r8d, byte ptr [rdx]
	mov r9d, esi
	add rsi, 8
	dec rdx
	and r9b, 24
	shlx r8d, r8d, r9d
	mov r9d, edi
	inc rdi
	and r9d, -4
	or dword ptr [r9 + rbx + 384], r8d
	cmp rcx, rsi
	jne .Lfc7f0
.Lfc81e:
	mov rcx, qword ptr [rbp - 128]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b0610], ymm0
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b0630], ymm0
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b0650], ymm0
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b0670], ymm0
	test eax, eax
	jle .Lfc88d
	lea rcx, [rax + rcx - 1]
	shl rax, 3
	xor edx, edx
	xor esi, esi
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfc860:
	movzx edi, byte ptr [rcx]
	mov r8d, edx
	add rdx, 8
	dec rcx
	and r8b, 24
	shlx edi, edi, r8d
	mov r8d, esi
	inc rsi
	and r8d, -4
	or dword ptr [r8 + rbx + 512], edi
	cmp rax, rdx
	jne .Lfc860
.Lfc88d:
	vpextrd eax, xmm1, 2
	mov rsi, qword ptr [rbp - 144]
	mov r14, qword ptr [rip + memcpy_ptr]
	lea rdi, [rip + rsa_private_exponent_q]
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b0770], ymm0
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b0750], ymm0
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b0730], ymm0
	vmovups ymmword ptr [rip + rsa_private_exponent_q], ymm0
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b06f0], ymm0
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b06d0], ymm0
	vmovups ymmword ptr [rip + airplay_or_streams_block_54b06b0], ymm0
	vmovups ymmword ptr [rip + rsa_private_exponent_p], ymm0
	vmovdqa xmmword ptr [rbp - 64], xmm1
	movsxd rdx, eax
	sub rdi, rdx
	vzeroupper
	call r14
	vmovdqa xmm0, xmmword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 136]
	mov rdi, rbx
	vpextrd eax, xmm0, 3
	movsxd rdx, eax
	sub rdi, rdx
	add rdi, 896
	call r14
	vpxor xmm0, xmm0, xmm0
	lea rax, [rbp - 704]
	xor ecx, ecx
	vmovdqu ymmword ptr [rbp - 480], ymm0
	vmovdqu ymmword ptr [rbp - 512], ymm0
	vmovdqu ymmword ptr [rbp - 544], ymm0
	vmovdqu ymmword ptr [rbp - 576], ymm0
	vmovdqu ymmword ptr [rbp - 608], ymm0
	vmovdqu ymmword ptr [rbp - 640], ymm0
	vmovdqu ymmword ptr [rbp - 672], ymm0
	vmovdqu ymmword ptr [rbp - 704], ymm0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lfc970:
	mov edx, dword ptr [rbx + 4*rcx + 256]
	xor esi, esi
	xor edi, edi
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lfc980:
	mov r8d, dword ptr [rbx + 4*rsi + 384]
	mov r9d, dword ptr [rax + 4*rsi]
	imul r8, rdx
	add r9, rdi
	add r9, r8
	mov rdi, r9
	mov dword ptr [rax + 4*rsi], r9d
	inc rsi
	shr rdi, 32
	cmp rsi, 32
	jne .Lfc980
	mov dword ptr [rbp + 4*rcx - 576], edi
	inc rcx
	add rax, 4
	cmp rcx, 32
	jne .Lfc970
	mov eax, 63
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfc9d0:
	cmp rax, -1
	je .Lfc9f0
	mov ecx, dword ptr [rbp + 4*rax - 704]
	cmp ecx, dword ptr [rbx + 4*rax]
	lea rax, [rax - 1]
	je .Lfc9d0
	mov eax, 4294967294
	jmp .Lfc65f
.Lfc9f0:
	vmovups ymm1, ymmword ptr [rip + airplay_or_streams_block_aec320]
	vpcmpeqd ymm0, ymm0, ymm0
	lea rdi, [rbp - 448]
	lea rsi, [rbp - 1216]
	mov word ptr [rbp - 448], 256
	mov dword ptr [rip + is_airport_key_loaded], 1
	vmovdqu ymmword ptr [rbp - 286], ymm0
	vmovdqu ymmword ptr [rbp - 446], ymm0
	vmovdqu ymmword ptr [rbp - 414], ymm0
	vmovdqu ymmword ptr [rbp - 382], ymm0
	vmovdqu ymmword ptr [rbp - 350], ymm0
	vmovdqu ymmword ptr [rbp - 318], ymm0
	vmovdqu ymmword ptr [rbp - 257], ymm0
	mov byte ptr [rbp - 225], 0
	vmovups ymmword ptr [rbp - 224], ymm1
	vzeroupper
	call rsa_private_operation
	vpxor xmm0, xmm0, xmm0
	xor eax, eax
	lea rcx, [rbp - 961]
	xor edx, edx
	vmovdqu ymmword ptr [rbp - 448], ymm0
	vmovdqu ymmword ptr [rbp - 416], ymm0
	vmovdqu ymmword ptr [rbp - 384], ymm0
	vmovdqu ymmword ptr [rbp - 352], ymm0
	vmovdqu ymmword ptr [rbp - 320], ymm0
	vmovdqu ymmword ptr [rbp - 288], ymm0
	vmovdqu ymmword ptr [rbp - 256], ymm0
	vmovdqu ymmword ptr [rbp - 224], ymm0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lfcac0:
	movzx esi, byte ptr [rcx]
	mov edi, eax
	add eax, 8
	dec rcx
	and dil, 24
	shlx esi, esi, edi
	mov edi, edx
	inc rdx
	and edi, -4
	or dword ptr [rbp + rdi - 448], esi
	cmp rdx, 256
	jne .Lfcac0
	lea rdx, [rip + airplay_or_streams_data_3480494]
	lea r8, [rip + rsa_private_modulus]
	lea rdi, [rbp - 1472]
	lea rsi, [rbp - 448]
	mov ecx, 3
	mov r9d, 64
	vzeroupper
	call rsa_mod_exp
	vmovdqa xmm0, xmmword ptr [rip + block_ab6780]
	vpbroadcastd xmm1, dword ptr [rip + int_aee018]
	vmovd xmm2, dword ptr [rip + block_ab7310]
	vmovq xmm3, qword ptr [rip + airplay_or_streams_long_ab63a0]
	vpbroadcastd xmm4, dword ptr [rip + int_aedddc]
	mov eax, 256
	lea rcx, [rbp - 1460]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfcb60:
	vpbroadcastd xmm5, dword ptr [rcx - 12]
	vpbroadcastd xmm7, dword ptr [rcx - 8]
	vpbroadcastd xmm8, dword ptr [rcx - 4]
	vpbroadcastd xmm9, dword ptr [rcx]
	vpshufd xmm6, xmm0, 27
	vpaddd xmm0, xmm0, xmm4
	add rcx, 16
	vpslld xmm6, xmm6, 3
	vpand xmm6, xmm6, xmm1
	vpsrlvd xmm5, xmm5, xmm6
	vpsrlvd xmm7, xmm7, xmm6
	vpsrlvd xmm8, xmm8, xmm6
	vpsrlvd xmm6, xmm9, xmm6
	vpshufb xmm8, xmm8, xmm2
	vpshufb xmm6, xmm6, xmm2
	vpshufb xmm5, xmm5, xmm3
	vpshufb xmm7, xmm7, xmm3
	vpunpckldq xmm6, xmm6, xmm8
	vpunpckldq xmm5, xmm7, xmm5
	vpblendd xmm5, xmm6, xmm5, 12
	vmovdqa xmmword ptr [rbp + rax - 976], xmm5
	add rax, -16
	jne .Lfcb60
	cmp byte ptr [rbp - 960], 0
	jne .Lfcbfc
	cmp byte ptr [rbp - 959], 1
	jne .Lfcbfc
	vmovdqu ymm0, ymmword ptr [rbp - 736]
	vpxor ymm0, ymm0, ymmword ptr [rip + airplay_or_streams_block_aec320]
	vptest ymm0, ymm0
	je .Lfcc10
.Lfcbfc:
	mov eax, 4294967293
	mov dword ptr [rip + is_airport_key_loaded], 0
	jmp .Lfc65f
.Lfcc10:
	xor eax, eax
	jmp .Lfc65f
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size load_airport_rsa_key, . - load_airport_rsa_key
.endif

// Montgomery multiplication of two big numbers.
.ifndef FROM_C_rsa_montgomery_multiply
	.section .text.rsa_montgomery_multiply,"ax",@progbits
	.globl rsa_montgomery_multiply
	.type rsa_montgomery_multiply,@function
rsa_montgomery_multiply:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 272
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 48], 0
	mov rax, rdx
	mov edx, r9d
	xor r10d, r10d
	vmovups ymmword ptr [rbp - 80], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 176], ymm0
	vmovups ymmword ptr [rbp - 208], ymm0
	vmovups ymmword ptr [rbp - 240], ymm0
	vmovups ymmword ptr [rbp - 272], ymm0
	vmovups ymmword ptr [rbp - 304], ymm0
	mov r9d, dword ptr [rcx]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfd410:
	mov r11d, dword ptr [rax + 4*r10]
	xor ebx, ebx
	xor r14d, r14d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lfd420:
	mov r15d, dword ptr [rsi + 4*rbx]
	mov r12d, dword ptr [rbp + 4*rbx - 304]
	imul r15, r11
	add r12, r14
	add r12, r15
	mov r14, r12
	mov dword ptr [rbp + 4*rbx - 304], r12d
	inc rbx
	shr r14, 32
	cmp rdx, rbx
	jne .Lfd420
	mov r11d, dword ptr [rbp + 4*rdx - 304]
	add r14, r11
	mov qword ptr [rbp + 4*rdx - 304], r14
	mov r14d, dword ptr [rbp - 304]
	mov ebx, r14d
	imul ebx, r8d
	mov r11, rbx
	imul r11, r9
	add r11, r14
	mov r14d, 1
	shr r11, 32
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfd490:
	mov r15d, dword ptr [rcx + 4*r14]
	mov r12d, dword ptr [rbp + 4*r14 - 304]
	imul r15, rbx
	add r12, r11
	add r12, r15
	mov r11, r12
	mov dword ptr [rbp + 4*r14 - 308], r12d
	inc r14
	shr r11, 32
	cmp rdx, r14
	jne .Lfd490
	mov ebx, dword ptr [rbp + 4*rdx - 304]
	inc r10
	add r11, rbx
	mov dword ptr [rbp + 4*rdx - 308], r11d
	shr r11, 32
	add r11d, dword ptr [rbp + 4*rdx - 300]
	mov dword ptr [rbp + 4*rdx - 304], r11d
	cmp r10, rdx
	jne .Lfd410
	test r11d, r11d
	je .Lfd548
.Lfd4f4:
	xor esi, esi
	xor eax, eax
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfd500:
	mov r8d, dword ptr [rcx + 4*rax]
	add r8, rsi
	mov esi, dword ptr [rbp + 4*rax - 304]
	sub rsi, r8
	mov dword ptr [rbp + 4*rax - 304], esi
	shr rsi, 63
	inc rax
	cmp rdx, rax
	jne .Lfd500
.Lfd524:
	shl rdx, 2
	lea rsi, [rbp - 304]
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	add rsp, 272
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lfd548:
	mov rax, rdx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lfd550:
	test rax, rax
	jle .Lfd4f4
	mov esi, dword ptr [rcx + 4*rax - 4]
	cmp dword ptr [rbp + 4*rax - 308], esi
	lea rax, [rax - 1]
	je .Lfd550
	ja .Lfd4f4
	jmp .Lfd524
	int3
	int3
	int3
	int3
	int3
	int3
	.size rsa_montgomery_multiply, . - rsa_montgomery_multiply
.endif
