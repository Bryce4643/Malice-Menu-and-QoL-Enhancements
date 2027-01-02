// The exact code of loader/television.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Runs the movie player: takes menu commands, starts decoder threads and writes state.
.ifndef FROM_C_service_movie_playback
	.section .text.service_movie_playback,"ax",@progbits
	.globl service_movie_playback
	.type service_movie_playback,@function
service_movie_playback:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	mov r15, rdi
	lea rsi, [rbp - 272]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 264]
	imul rax, qword ptr [rbp - 272], 1000000
	movabs r13, 2361183241434822607
	shr rdx, 3
	mulx rdx, rdx, r13
	shr rdx, 4
	add rdx, rax
	shr rdx, 3
	mulx rbx, rbx, r13
	mov r14, qword ptr [rip + tv_next_open_at]
	shr rbx, 4
	cmp qword ptr [rip + tv_video_stream], 0
	jne .L213c0
	cmp r14, rbx
	jbe .L213c0
	sub r14d, ebx
	jmp .L22bde
.L213c0:
	cmp r14, rbx
	ja .L21459
	lea rax, [rbx + 250]
	mov qword ptr [rip + tv_next_open_at], rax
	mov r12, qword ptr [rip + tv_video_decoder]
	test r12, r12
	je .L2142a
	cmp dword ptr [r12 + 20], 0
	je .L2142a
	cmp dword ptr [r12 + 24], 0
	je .L2142a
	mov rdi, qword ptr [r12]
	mov r13, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call r13
	mov rdi, qword ptr [r12 + 8]
	xor esi, esi
	call r13
	mov rdi, r12
	movabs r13, 2361183241434822607
	call free_stream_player
	mov qword ptr [rip + tv_video_decoder], 0
.L2142a:
	add r15, 65408
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L21470
	lea rsi, [rbp - 272]
	mov rdi, r15
	mov edx, 16
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	je .L2148e
	jmp .L214e9
.L21459:
	mov rax, qword ptr [rip + tv_channel_mark_address]
	test rax, rax
	jne .L214c1
.L21465:
	mov r14d, 250
	jmp .L22bde
.L21470:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 272]
	mov rsi, r15
	mov ecx, 16
	call read_game_memory
	test eax, eax
	jne .L214e9
.L2148e:
	cmp dword ptr [rbp - 272], 827151956
	jne .L214e9
	mov rax, qword ptr [rbp - 264]
	cmp rax, 65536
	jb .L214e9
	mov ecx, eax
	and ecx, 4095
	jne .L214e9
	cmp rax, qword ptr [rip + tv_channel_mark_address]
	jne .L214ff
.L214bc:
	test rax, rax
	je .L21465
.L214c1:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L215b7
	lea rsi, [rbp - 272]
	mov rdi, rax
	mov edx, 124
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L215d1
.L214e9:
	xor eax, eax
	mov qword ptr [rbp - 264], 0
	cmp rax, qword ptr [rip + tv_channel_mark_address]
	je .L214bc
.L214ff:
	mov r12, qword ptr [rip + tv_video_stream]
	test r12, r12
	je .L21598
	mov dword ptr [r12 + 16], 1
	mov edi, dword ptr [r12 + 160]
	mov rax, qword ptr [rip + data_401a648]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L2153b
	call rax
.L2153b:
	mov qword ptr [rip + tv_video_stream], 0
	mov r15, qword ptr [rip + tv_video_decoder]
	test r15, r15
	je .L21580
	mov qword ptr [rbp - 48], rbx
	mov rbx, r13
	mov rdi, qword ptr [r15]
	mov r13, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call r13
	mov rdi, qword ptr [r15 + 8]
	xor esi, esi
	call r13
	mov r13, rbx
	mov rbx, qword ptr [rbp - 48]
	mov rdi, r15
	call free_stream_player
.L21580:
	mov rax, qword ptr [rbp - 264]
	mov qword ptr [rip + tv_video_decoder], r12
	mov dword ptr [rip + tv_playback_flags], 0
.L21598:
	mov qword ptr [rip + tv_channel_mark_address], rax
	mov dword ptr [rip + tv_publish_state], 0
	test rax, rax
	jne .L214c1
	jmp .L21465
.L215b7:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 272]
	mov rsi, rax
	mov ecx, 124
	call read_game_memory
.L215d1:
	vmovd xmm0, eax
	vpinsrd xmm0, xmm0, dword ptr [rbp - 272], 1
	vpunpcklqdq xmm0, xmm0, xmmword ptr [rbp - 268]
	vpxor xmm0, xmm0, xmmword ptr [rip + television_block_ab8680]
	vptest xmm0, xmm0
	jne .L21650
	cmp dword ptr [rbp - 232], 966656
	jne .L21650
	cmp dword ptr [rbp - 228], 131072
	jne .L21650
	movzx eax, word ptr [rbp - 236]
	cmp ax, 1024
	ja .L21650
	movzx ecx, word ptr [rbp - 234]
	lea edx, [rcx - 1025]
	cmp dx, 64527
	jb .L21650
	cmp ax, 16
	jb .L21650
	movzx ecx, cx
	movzx eax, ax
	imul eax, ecx
	mov ecx, eax
	shr ecx
	add ecx, eax
	cmp ecx, 966657
	jb .L21704
.L21650:
	cmp dword ptr [rip + tv_publish_state], 0
	je .L21667
	lea rdi, [rip + aBlockControlPa]
	xor eax, eax
	call log_tv_message
.L21667:
	mov r14, qword ptr [rip + tv_video_stream]
	test r14, r14
	je .L216e5
	mov dword ptr [r14 + 16], 1
	mov edi, dword ptr [r14 + 160]
	mov rax, qword ptr [rip + data_401a648]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L2169d
	call rax
.L2169d:
	mov qword ptr [rip + tv_video_stream], 0
	mov rbx, qword ptr [rip + tv_video_decoder]
	test rbx, rbx
	je .L216d4
	mov rdi, qword ptr [rbx]
	mov r15, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call r15
	mov rdi, qword ptr [rbx + 8]
	xor esi, esi
	call r15
	mov rdi, rbx
	call free_stream_player
.L216d4:
	mov qword ptr [rip + tv_video_decoder], r14
	mov dword ptr [rip + tv_playback_flags], 0
.L216e5:
	mov dword ptr [rip + tv_publish_state], 0
	mov dword ptr [rip + television_data_35e7304], 4294967294
	mov r14d, 250
	jmp .L22bde
.L21704:
	cmp dword ptr [rip + tv_publish_state], 0
	jne .L217fc
	mov eax, dword ptr [rbp - 260]
	mov ecx, dword ptr [rbp - 240]
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rip + television_data_35e71c8], ymm0
	vmovdqu ymmword ptr [rip + tv_status_block_b], ymm0
	vmovdqu ymmword ptr [rip + tv_status_block_e], ymm0
	vmovdqu ymmword ptr [rip + tv_status_block_d], ymm0
	vmovdqu ymmword ptr [rip + tv_status_block_c], ymm0
	vmovdqu ymmword ptr [rip + tv_status_block_a], ymm0
	vpcmpeqd ymm0, ymm0, ymm0
	vmovdqu ymmword ptr [rip + tv_published_block_e], ymm0
	vmovdqu ymmword ptr [rip + tv_published_block_a], ymm0
	vmovdqu ymmword ptr [rip + tv_published_block_b], ymm0
	vmovdqu ymmword ptr [rip + tv_published_block_c], ymm0
	vmovdqu ymmword ptr [rip + television_block_35e7248], ymm0
	vmovdqu ymmword ptr [rip + television_data_35e7284], ymm0
	mov dword ptr [rip + television_data_35e7154], 4294967295
	mov dword ptr [rip + tv_publish_state], 1
	mov dword ptr [rip + television_data_35e7304], 4294967294
	mov dword ptr [rip + tv_last_request_serial], ecx
	mov dword ptr [rip + tv_playback_thread_value], eax
	mov qword ptr [rip + tv_stream_started_at], rbx
	vzeroupper
	call load_tv_playlists
	movabs rax, 9987511892
	mov dword ptr [rip + television_data_35e7138], 0
	movzx edx, word ptr [rbp - 236]
	movzx ecx, word ptr [rbp - 234]
	lea rdi, [rip + aBlock0xLxTaken]
	mov qword ptr [rip + tv_status_block_a], rax
	xor eax, eax
	mov rsi, qword ptr [rip + tv_channel_mark_address]
	call log_tv_message
.L217fc:
	mov eax, dword ptr [rbp - 260]
	cmp eax, dword ptr [rip + tv_playback_thread_value]
	je .L21817
	mov dword ptr [rip + tv_playback_thread_value], eax
	mov qword ptr [rip + tv_stream_started_at], rbx
.L21817:
	cmp r14, rbx
	ja .L21822
	inc dword ptr [rip + television_data_35e7134]
.L21822:
	mov eax, dword ptr [rbp - 240]
	cmp eax, dword ptr [rip + tv_last_request_serial]
	je .L218c7
	mov dword ptr [rip + tv_last_request_serial], eax
	mov r15, qword ptr [rip + tv_video_stream]
	test r15, r15
	je .L218b8
	mov dword ptr [r15 + 16], 1
	mov edi, dword ptr [r15 + 160]
	mov rax, qword ptr [rip + data_401a648]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L21870
	call rax
.L21870:
	mov qword ptr [rip + tv_video_stream], 0
	mov r14, qword ptr [rip + tv_video_decoder]
	test r14, r14
	je .L218a7
	mov rdi, qword ptr [r14]
	mov r12, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call r12
	mov rdi, qword ptr [r14 + 8]
	xor esi, esi
	call r12
	mov rdi, r14
	call free_stream_player
.L218a7:
	mov qword ptr [rip + tv_video_decoder], r15
	mov dword ptr [rip + tv_playback_flags], 0
.L218b8:
	mov dword ptr [rip + television_data_35e7304], 4294967294
	call load_tv_playlists
.L218c7:
	cmp dword ptr [rbp - 256], 0
	mov rax, rbx
	mov r12d, 4294967295
	setne cl
	sub rax, qword ptr [rip + tv_stream_started_at]
	cmp rax, 3000
	setb al
	and al, cl
	cmp al, 1
	jne .L21928
	mov ecx, dword ptr [rip + television_data_35e7148]
	test ecx, ecx
	je .L21928
	mov edx, dword ptr [rbp - 252]
	mov esi, dword ptr [rbp - 244]
	test edx, edx
	setns dil
	cmp edx, ecx
	setb cl
	and cl, dil
	and cl, 1
	cmp cl, 1
	sbb ecx, ecx
	or ecx, edx
	cmp esi, dword ptr [rip + television_data_35e7144]
	cmove r12d, ecx
.L21928:
	mov r15, qword ptr [rip + tv_video_stream]
	test r15, r15
	je .L21958
	movzx ecx, word ptr [rbp - 236]
	cmp dword ptr [r15 + 48], ecx
	jne .L2194e
	movzx ecx, word ptr [rbp - 234]
	cmp dword ptr [r15 + 52], ecx
	je .L21958
.L2194e:
	mov dword ptr [rip + television_data_35e7304], 4294967294
.L21958:
	cmp dword ptr [rip + television_data_35e7148], 0
	mov ecx, dword ptr [rip + television_data_35e7304]
	setne dl
	test al, dl
	je .L21a98
	cmp r12d, ecx
	jne .L21990
	test r12d, r12d
	js .L21b5e
	mov eax, dword ptr [rbp - 248]
	cmp eax, dword ptr [rip + television_data_35e730c]
	je .L21b5e
.L21990:
	test r15, r15
	je .L21a19
	mov dword ptr [r15 + 16], 1
	mov edi, dword ptr [r15 + 160]
	mov rax, qword ptr [rip + data_401a648]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L219c3
	call rax
.L219c3:
	mov qword ptr [rip + tv_video_stream], 0
	mov r14, qword ptr [rip + tv_video_decoder]
	test r14, r14
	je .L21a08
	mov qword ptr [rbp - 48], rbx
	mov rbx, r13
	mov rdi, qword ptr [r14]
	mov r13, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call r13
	mov rdi, qword ptr [r14 + 8]
	xor esi, esi
	call r13
	mov r13, rbx
	mov rbx, qword ptr [rbp - 48]
	mov rdi, r14
	call free_stream_player
.L21a08:
	mov qword ptr [rip + tv_video_decoder], r15
	mov dword ptr [rip + tv_playback_flags], 0
.L21a19:
	vmovss xmm1, dword ptr [rbp - 248]
	vmovd xmm0, r12d
	mov eax, dword ptr [rbp - 248]
	mov qword ptr [rip + tv_retry_at], 0
	vshufps xmm0, xmm0, xmm1, 17
	vmovups xmmword ptr [rip + tv_queued_entry], xmm0
	mov dword ptr [rip + television_data_35e7154], r12d
	mov dword ptr [rip + television_data_35e7158], eax
	mov qword ptr [rip + television_data_35e713c], 0
	test r12d, r12d
	js .L21b54
	mov dword ptr [rip + television_data_35e7138], 3
	inc dword ptr [rip + tv_status_block_c]
	vxorps xmm0, xmm0, xmm0
	mov byte ptr [rip + television_data_35e71a8], 0
	mov qword ptr [rip + television_data_35e7180], 0
	vmovups xmmword ptr [rip + television_data_35e7170], xmm0
	jmp .L21b5e
.L21a98:
	movzx r12d, al
	cmp ecx, -2
	jne .L21aae
	cmp dword ptr [rip + television_data_35e7138], r12d
	je .L21b5e
.L21aae:
	test r15, r15
	je .L21b37
	mov dword ptr [r15 + 16], 1
	mov edi, dword ptr [r15 + 160]
	mov rax, qword ptr [rip + data_401a648]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L21ae1
	call rax
.L21ae1:
	mov qword ptr [rip + tv_video_stream], 0
	mov r14, qword ptr [rip + tv_video_decoder]
	test r14, r14
	je .L21b26
	mov qword ptr [rbp - 48], rbx
	mov rbx, r13
	mov rdi, qword ptr [r14]
	mov r13, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call r13
	mov rdi, qword ptr [r14 + 8]
	xor esi, esi
	call r13
	mov r13, rbx
	mov rbx, qword ptr [rbp - 48]
	mov rdi, r14
	call free_stream_player
.L21b26:
	mov qword ptr [rip + tv_video_decoder], r15
	mov dword ptr [rip + tv_playback_flags], 0
.L21b37:
	mov dword ptr [rip + television_data_35e7304], 4294967294
	mov dword ptr [rip + television_data_35e7138], r12d
	mov dword ptr [rip + television_data_35e7154], 4294967295
	jmp .L21b5e
.L21b54:
	mov dword ptr [rip + television_data_35e7138], 2
.L21b5e:
	mov r15, qword ptr [rip + tv_video_stream]
	test r15, r15
	je .L21bb2
	cmp dword ptr [r15 + 24], 0
	je .L21bb5
	cmp dword ptr [r15 + 20], 0
	jne .L21bb5
	cmp dword ptr [r15 + 16], 0
	jne .L21bb5
	mov dword ptr [r15 + 16], 1
	mov edi, dword ptr [r15 + 160]
	mov rax, qword ptr [rip + data_401a648]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L21bb5
	call rax
	mov r15, qword ptr [rip + tv_video_stream]
	jmp .L21bb5
.L21bb2:
	xor r15d, r15d
.L21bb5:
	lea rsi, [rbp - 112]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 104]
	shr rdx, 3
	mulx r13, r13, r13
	mov rcx, qword ptr [rip + tv_channel_table]
	test rcx, rcx
	je .L21cf2
	mov edi, dword ptr [rip + television_data_35e7304]
	mov edx, dword ptr [rip + tv_first_entry_index]
	mov eax, edi
	sub eax, edx
	jl .L21cf2
	add edx, dword ptr [rip + tv_current_entry_info]
	cmp edi, edx
	jae .L21cf2
	cmp edi, dword ptr [rcx + 149504]
	jae .L21cf2
	movsxd rdx, edi
	shl rdx, 6
	cmp byte ptr [rcx + rdx + 2102], 5
	jne .L21cf2
	imul r12, qword ptr [rbp - 112], 1000000
	mov ecx, dword ptr [rip + television_data_35e738c]
	cmp edi, ecx
	jne .L21c46
	mov edx, dword ptr [rip + television_data_35e730c]
	cmp edx, dword ptr [rip + television_int_35e73a4]
	je .L21c8a
.L21c46:
	cmp ecx, -2
	jne .L21c5a
	mov ecx, dword ptr [rbp - 152]
	shr ecx, 8
	mov dword ptr [rip + tv_last_time_step], ecx
.L21c5a:
	mov ecx, dword ptr [rip + television_data_35e730c]
	mov dword ptr [rip + television_data_35e738c], edi
	cdqe
	xor edx, edx
	mov dword ptr [rip + television_int_35e73a4], ecx
	mov rcx, qword ptr [rip + tv_resume_positions]
	movsxd rax, dword ptr [rcx + 4*rax]
	mov rcx, rbx
	imul rsi, rax, 1000
	call start_movie_entry
.L21c8a:
	mov ecx, dword ptr [rip + tv_playback_flags]
	test r15, r15
	setne al
	test ecx, ecx
	setne dl
	test al, dl
	je .L222e6
	xor edx, edx
	cmp dword ptr [rbp - 216], 0
	mov rax, -14400
	mov rsi, qword ptr [rip + tv_requested_start_ms]
	cmove rax, rdx
	add rax, qword ptr [rip + tv_audio_samples_written]
	movabs rdx, 3074457345618258603
	imul rdx
	mov r14, rdx
	mov rax, rdx
	shr rax, 63
	sar r14, 3
	add r14, rax
	add r14, rsi
	mov qword ptr [rip + tv_position_ms], r14
	jmp .L222f4
.L21cf2:
	movsxd rsi, dword ptr [rip + television_data_35e7388]
	test rsi, rsi
	jns .L21d0b
	cmp dword ptr [rip + television_data_35e738c], -2
	je .L21dd3
.L21d0b:
	test esi, esi
	js .L21d9c
	movabs rax, 2361183241434822607
	mov rdi, qword ptr [rip + tv_resume_positions]
	movsxd r8, dword ptr [rip + tv_first_entry_index]
	imul qword ptr [rip + tv_position_ms]
	mov rcx, rdx
	mov rax, rdx
	mov rdx, qword ptr [rip + tv_video_stream]
	shr rax, 63
	sar rcx, 7
	add rcx, rax
	test rdx, rdx
	je .L21d76
	cmp dword ptr [rdx + 28], 0
	je .L21d76
	movabs rax, 4835703278458516699
	imul qword ptr [rdx + 144]
	mov rax, rdx
	sar rdx, 18
	shr rax, 63
	add rdx, rax
	jmp .L21d78
.L21d76:
	xor edx, edx
.L21d78:
	sub rsi, r8
	cmp ecx, 15
	jl .L21d95
	test rdx, rdx
	je .L21d97
	mov eax, ecx
	add rdx, -60
	and eax, 2147483647
	cmp rax, rdx
	jle .L21d97
.L21d95:
	xor ecx, ecx
.L21d97:
	cmp ecx, dword ptr [rdi + 4*rsi]
	jne .L21da7
.L21d9c:
	cmp dword ptr [rip + is_tv_playback_stopped], 0
	jne .L21db4
	jmp .L21db9
.L21da7:
	mov dword ptr [rdi + 4*rsi], ecx
	mov dword ptr [rip + is_tv_playback_stopped], 1
.L21db4:
	call save_movie_resume_positions
.L21db9:
	vmovq xmm0, qword ptr [rip + television_long_ab8360]
	mov dword ptr [rip + television_data_35e7398], 0
	vmovdqu xmmword ptr [rip + television_data_35e7388], xmm0
.L21dd3:
	movsxd r14, dword ptr [rip + television_data_35e7304]
	mov r12, qword ptr [rip + tv_video_stream]
	mov dl, 1
	test r14, r14
	setns al
	test r12, r12
	setne cl
	and cl, al
	cmp cl, 1
	jne .L21e35
	cmp dword ptr [r12 + 20], 0
	je .L21e35
	cmp dword ptr [r12 + 24], 0
	je .L21e35
	mov r15d, dword ptr [r12 + 32]
	test r15d, r15d
	setg al
	cmp r15d, 6
	setne cl
	test al, cl
	jne .L21e57
	mov eax, dword ptr [r12 + 36]
	test eax, eax
	setg cl
	cmp eax, 6
	setne dl
	test cl, dl
	je .L21e46
	mov r15d, eax
	jmp .L21e57
.L21e35:
	xor r13d, r13d
	test r13b, r13b
	je .L21f76
	jmp .L220d6
.L21e46:
	test eax, eax
	mov ecx, 1
	cmovg ecx, eax
	test r15d, r15d
	cmovle r15d, ecx
.L21e57:
	mov rax, qword ptr [rip + tv_channel_table]
	mov rdx, r14
	shl rdx, 6
	lea rcx, [rax + rdx + 2048]
	movzx edx, byte ptr [rax + rdx + 2103]
	mov eax, dword ptr [r12 + 44]
	test eax, eax
	je .L21e8e
	movzx esi, byte ptr [rcx + 54]
	mov byte ptr [rcx + 54], al
	cmp sil, al
	sete sil
	jmp .L21e91
.L21e8e:
	mov sil, 1
.L21e91:
	mov eax, dword ptr [rip + television_data_35e7308]
	mov r8d, edx
	test eax, eax
	sete dil
	and r8b, -3
	add dil, dil
	or dil, r8b
	cmp dil, dl
	mov byte ptr [rcx + 55], dil
	sete cl
	test sil, cl
	jne .L21ec7
	mov edi, r14d
	call publish_channel_mark
	mov eax, dword ptr [rip + television_data_35e7308]
.L21ec7:
	mov dword ptr [rip + television_data_35e7138], 5
	mov dword ptr [rip + television_data_35e713c], r15d
	mov esi, 2
	mov edi, 30
	mov ecx, dword ptr [r12 + 40]
	mov dword ptr [rip + television_data_35e7140], ecx
	mov edx, dword ptr [rip + tv_queued_entry]
	cmp edx, 4
	shlx esi, esi, edx
	cmovge esi, edi
	inc edx
	xor r13d, r13d
	test eax, eax
	mov eax, 1
	cmovne edx, r13d
	cmove eax, esi
	mov dword ptr [rip + tv_queued_entry], edx
	mov edx, r15d
	mov dword ptr [rip + television_data_35e7308], 0
	and edx, -2
	cmp edx, 4
	mov edx, r15d
	cmove eax, edi
	lea rdi, [rip + aPlayEntryDStop]
	movsxd r8, eax
	imul rax, r8, 1000
	add rax, rbx
	mov qword ptr [rip + tv_retry_at], rax
	xor eax, eax
	mov esi, dword ptr [rip + television_data_35e7304]
	call log_tv_message
	call stop_video_stream
	mov r14d, dword ptr [rip + television_data_35e7304]
	mov dl, 1
.L21f66:
	mov r12, qword ptr [rip + tv_video_stream]
	test r13b, r13b
	jne .L220d6
.L21f76:
	test r14d, r14d
	js .L220d6
	test r12, r12
	jne .L220d6
	cmp qword ptr [rip + tv_video_decoder], 0
	jne .L220d6
	cmp rbx, qword ptr [rip + tv_retry_at]
	jb .L220d6
	mov dword ptr [rip + television_data_35e7138], 3
	mov dword ptr [rip + tv_playback_flags], 0
	mov dword ptr [rip + has_tv_entry_started], 0
	mov qword ptr [rip + television_long_35e72f8], rbx
	mov qword ptr [rip + tv_play_requested_at], rbx
	mov r13d, r14d
	lea rsi, [rip + text_a987b6]
	mov dword ptr [rbp - 48], edx
	mov r12, qword ptr [rip + tv_channel_table]
	mov r15, qword ptr [r12 + 8*r13 + 133120]
	mov rdi, r15
	call qword ptr [rip + strstr_ptr]
	shl r13, 6
	lea r12, [r12 + r13 + 2048]
	test rax, rax
	je .L22027
	add rax, 3
	lea rsi, [rip + text_aa71e0]
	mov r13d, eax
	mov rdi, rax
	sub r13d, r15d
	call qword ptr [rip + strcspn_ptr]
	mov rcx, rax
	add ecx, r13d
	jmp .L22029
.L22027:
	xor ecx, ecx
.L22029:
	lea rdi, [rip + aPlayEntryDSS]
	mov esi, r14d
	mov rdx, r12
	mov r8, r15
	xor eax, eax
	call log_tv_message
	movsxd rcx, dword ptr [rip + television_data_35e7304]
	mov rax, qword ptr [rip + tv_channel_table]
	shl rcx, 6
	movzx eax, byte ptr [rax + rcx + 2102]
	add al, -3
	cmp al, 1
	ja .L22081
	movabs rax, 17179869189
	lea rcx, [rbx + 3600000]
	mov qword ptr [rip + television_data_35e7138], rax
	mov qword ptr [rip + tv_retry_at], rcx
	jmp .L220d3
.L22081:
	movzx esi, word ptr [rbp - 236]
	movzx edx, word ptr [rbp - 234]
	mov rdi, r15
	call start_video_stream
	mov edx, dword ptr [rbp - 48]
	mov qword ptr [rip + tv_video_stream], rax
	test rax, rax
	jne .L220d6
	movabs rax, 4294967301
	lea rdi, [rip + aPlayNoMemoryTh]
	mov qword ptr [rip + television_data_35e7138], rax
	lea rax, [rbx + 5000]
	mov qword ptr [rip + tv_retry_at], rax
	xor eax, eax
	call log_tv_message
.L220d3:
	mov edx, dword ptr [rbp - 48]
.L220d6:
	mov r15, qword ptr [rip + tv_video_stream]
	movabs r12, 2361183241434822607
	test r15, r15
	sete al
	xor dl, 1
	or dl, al
	jne .L22bc2
	lea rsi, [rbp - 112]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 104]
	imul r14, qword ptr [rbp - 112], 1000000
	shr rdx, 3
	mulx r12, r12, r12
	cmp dword ptr [r15 + 28], 0
	je .L22b60
	cmp dword ptr [rip + has_tv_entry_started], 0
	jne .L22198
	mov dword ptr [rip + has_tv_entry_started], 1
	lea rcx, [r15 + 76]
	mov r13, r15
	lea rdx, [rip + aS]
	mov esi, 64
	mov eax, dword ptr [r15 + 60]
	mov dword ptr [rip + tv_audio_sample_rate], eax
	mov rax, qword ptr [r15 + 64]
	mov qword ptr [rip + television_data_35e7170], rax
	mov eax, dword ptr [r15 + 72]
	lea r15, [rip + television_data_35e71a8]
	mov rdi, r15
	mov dword ptr [rip + television_data_35e7178], eax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov esi, dword ptr [rip + television_data_35e7154]
	mov rdx, r15
	lea rdi, [rip + aPlayEntryDS]
	xor eax, eax
	mov r15, r13
	call log_tv_message
.L22198:
	mov r13d, dword ptr [r15 + 74092]
	mov eax, dword ptr [r15 + 74088]
	mov r11d, dword ptr [r15 + 74108]
	sub r11d, dword ptr [r15 + 74104]
	mov r9d, dword ptr [rbp - 220]
	mov esi, dword ptr [rbp - 216]
	test esi, esi
	je .L221d4
	cmp dword ptr [rip + television_int_35e7324], 0
	jne .L221d4
	inc dword ptr [rip + tv_status_block_c]
.L221d4:
	mov r10d, dword ptr [rip + data_35e7168]
	mov dword ptr [rbp - 144], r13d
	mov dword ptr [rbp - 148], eax
	sub r13d, eax
	mov eax, dword ptr [rbp - 228]
	mov dword ptr [rip + television_int_35e7324], esi
	mov dword ptr [rbp - 48], eax
	cmp r9d, dword ptr [rip + television_int_35e7350]
	je .L22211
	mov dword ptr [rip + television_int_35e7350], r9d
	mov qword ptr [rip + tv_position_saved_at], rbx
.L22211:
	shr r12, 4
	test r13d, r13d
	sete al
	test r11d, r11d
	setne cl
	or cl, al
	cmp cl, 1
	jne .L2222f
	mov qword ptr [rip + tv_status_published_at], rbx
.L2222f:
	mov ecx, dword ptr [r15 + 56]
	add r12, r14
	test ecx, ecx
	je .L22272
	test r13d, r13d
	je .L2227b
	cmp dword ptr [rip + tv_audio_sample_rate], 0
	sete al
	cmp r11d, 48000
	setae dl
	or dl, al
	je .L22299
	mov dword ptr [rip + is_tv_stream_opening], 1
	mov al, 1
	cmp dword ptr [rip + tv_playback_flags], 0
	jne .L223b7
	jmp .L222ce
.L22272:
	cmp r11d, 48000
	jmp .L222a9
.L2227b:
	mov dword ptr [rip + is_tv_stream_opening], 0
	cmp dword ptr [rip + tv_playback_flags], 0
	je .L22b60
	xor eax, eax
	jmp .L223b7
.L22299:
	mov rax, rbx
	sub rax, qword ptr [rip + tv_status_published_at]
	cmp rax, 1501
.L222a9:
	setae al
	movzx edx, al
	mov dword ptr [rip + is_tv_stream_opening], edx
	cmp dword ptr [rip + tv_playback_flags], 0
	jne .L223b7
	test al, al
	je .L22b60
	test ecx, ecx
	je .L2234c
.L222ce:
	mov eax, dword ptr [r15 + 74088]
	and eax, 3
	lea rax, [rax + 2*rax]
	mov rax, qword ptr [r15 + 8*rax + 74008]
	jmp .L2234e
.L222e6:
	mov r14, qword ptr [rip + tv_position_ms]
	mov rsi, qword ptr [rip + tv_requested_start_ms]
.L222f4:
	cmp r14, rsi
	jge .L22303
	mov r14, rsi
	mov qword ptr [rip + tv_position_ms], rsi
.L22303:
	shr r13, 4
	test r15, r15
	je .L2233f
	cmp dword ptr [r15 + 28], 0
	je .L22bf3
	movabs rax, 2361183241434822607
	imul qword ptr [r15 + 144]
	mov rax, rdx
	sar rdx, 7
	shr rax, 63
	add rdx, rax
	mov qword ptr [rbp - 72], rdx
	jmp .L22bfb
.L2233f:
	mov qword ptr [rbp - 72], 0
	jmp .L22c41
.L2234c:
	xor eax, eax
.L2234e:
	imul rdi, rax, 1000000
	movabs rcx, 4294967297
	movabs rdx, 5853766786057164379
	mov qword ptr [rip + tv_playback_flags], rcx
	mov qword ptr [rip + tv_audio_samples_written], rax
	mov qword ptr [rip + tv_audio_position], 0
	mov rax, rdi
	imul rdx
	sub rdx, rdi
	mov rax, rdx
	sar rdx, 15
	shr rax, 63
	add rdx, rax
	mov al, 1
	add rdx, r12
	mov qword ptr [rip + tv_elapsed_total], rdx
	mov qword ptr [rip + tv_position_saved_at], rbx
	mov qword ptr [rip + television_long_35e7340], 0
.L223b7:
	mov r8d, r10d
	sub r8d, r9d
	test esi, esi
	sete cl
	cmp dword ptr [rip + tv_audio_sample_rate], 0
	sete dl
	or dl, cl
	cmp r8d, dword ptr [rbp - 48]
	seta cl
	or cl, dl
	cmp cl, 1
	jne .L223e4
	mov edi, dword ptr [rip + television_data_35e7318]
	jmp .L22402
.L223e4:
	mov edi, dword ptr [rip + television_data_35e7318]
	cmp r10d, r9d
	je .L2244b
	mov rcx, rbx
	sub rcx, qword ptr [rip + tv_position_saved_at]
	cmp rcx, 999
	jbe .L2244b
.L22402:
	test r11d, r11d
	mov rcx, r12
	setne r9b
	sub rcx, qword ptr [rip + tv_elapsed_total]
	imul rdx, rcx, 48000
	movabs rcx, 4835703278458516699
	mulx r10, r10, rcx
	shr r10, 18
	test edi, edi
	sete cl
	xor r14d, r14d
	or r9b, cl
	jne .L22475
	test r13d, r13d
	je .L2249d
	mov al, 1
	xor edx, edx
	mov dword ptr [rbp - 80], eax
	jmp .L225a1
.L2244b:
	mov r14, qword ptr [rip + tv_audio_samples_written]
	test r11d, r11d
	mov ecx, r8d
	setne dl
	shr ecx, 2
	sub r14, rcx
	test edi, edi
	sete cl
	mov qword ptr [rbp - 56], r14
	mov r14b, 1
	or dl, cl
	je .L2248d
	mov r10, qword ptr [rbp - 56]
.L22475:
	and cl, al
	cmp cl, 1
	jne .L224ab
	mov edi, 1
	mov dword ptr [rip + television_data_35e7318], 1
	jmp .L224ab
.L2248d:
	mov r14b, 1
	cmp r10d, r9d
	jne .L2255c
	mov r10, qword ptr [rbp - 56]
.L2249d:
	cmp dword ptr [r15 + 20], 0
	je .L224fe
	cmp dword ptr [r15 + 24], 0
	je .L224fe
.L224ab:
	mov ecx, r14d
	test edi, edi
	mov dl, 1
	setne al
	not cl
	mov dword ptr [rbp - 80], edx
	test cl, al
	jne .L22555
	imul rcx, r10, 1000000
	movabs rdx, 5853766786057164379
	mov rax, rcx
	imul rdx
	sub rdx, rcx
	mov rax, rdx
	sar rdx, 15
	shr rax, 63
	add rdx, rax
	add rdx, r12
	mov qword ptr [rip + tv_elapsed_total], rdx
	test r14b, r14b
	je .L22555
	jmp .L22592
.L224fe:
	mov dword ptr [rip + television_data_35e7318], 0
	cmp dword ptr [rip + television_data_35e7138], 4
	jne .L22517
	inc dword ptr [rip + television_data_35e7184]
.L22517:
	imul rcx, r10, 1000000
	movabs rdx, 5853766786057164379
	xor edi, edi
	mov rax, rcx
	imul rdx
	sub rdx, rcx
	mov rax, rdx
	sar rdx, 15
	shr rax, 63
	add rdx, rax
	add rdx, r12
	mov qword ptr [rip + tv_elapsed_total], rdx
	test r14b, r14b
	jne .L22592
	mov al, 1
	mov dword ptr [rbp - 80], eax
.L22555:
	xor r14d, r14d
	xor edx, edx
	jmp .L225a1
.L2255c:
	mov r10, qword ptr [rbp - 56]
	movabs rdx, 5853766786057164379
	imul rcx, r10, 1000000
	mov rax, rcx
	imul rdx
	sub rdx, rcx
	mov rax, rdx
	sar rdx, 15
	shr rax, 63
	add rdx, rax
	add rdx, r12
	mov qword ptr [rip + tv_elapsed_total], rdx
.L22592:
	mov edx, 14400
	mov r14b, 1
	mov dword ptr [rbp - 80], 0
.L225a1:
	mov eax, dword ptr [rbp - 48]
	xor r12d, r12d
	mov qword ptr [rbp - 136], rdx
	mov qword ptr [rbp - 56], r10
	add rdx, r10
	mov dword ptr [rbp - 72], r13d
	mov ecx, eax
	sub ecx, r8d
	shr ecx, 2
	cmp eax, r8d
	cmovae r12d, ecx
	test r11d, r11d
	mov dword ptr [rbp - 124], ecx
	mov rcx, qword ptr [rip + tv_audio_samples_written]
	setne r9b
	shr eax, 2
	mov dword ptr [rbp - 120], eax
	mov rax, qword ptr [rip + tv_audio_position]
	mov r8, rcx
	sub r8, rax
	setg r10b
	and r10b, r9b
	cmp r10b, 1
	jne .L22617
	mov r9d, r11d
	cmp r8, r9
	cmovl r9, r8
	add dword ptr [r15 + 74104], r9d
	add rax, r9
	sub r11d, r9d
	mov qword ptr [rip + tv_audio_position], rax
.L22617:
	xor r14b, 1
	sub rdx, rcx
	test esi, esi
	mov esi, r12d
	mov r13d, 8192
	mov r8, qword ptr [rbp - 56]
	cmove esi, dword ptr [rbp - 120]
	cmp rdx, 8192
	mov qword ptr [rbp - 88], r14
	cmovb r13, rdx
	cmp r13d, r11d
	cmovae r13d, r11d
	cmp r13d, esi
	cmovae r13d, esi
	test edi, edi
	je .L22711
	test rdx, rdx
	jle .L22711
	cmp rax, rcx
	jne .L22711
	test r13d, r13d
	je .L22711
	mov dword ptr [rbp - 140], r12d
	mov dword ptr [rbp - 60], r11d
	mov r12, r15
	mov eax, dword ptr [r15 + 74104]
	mov r15d, 65536
	mov edx, dword ptr [rbp - 48]
	movzx edi, ax
	sub r15d, edi
	cmp r13d, r15d
	mov r14d, r15d
	cmovb r14d, r13d
	shl edi, 2
	add rdi, qword ptr [r12 + 74096]
	mov esi, r14d
	call write_menu_audio
	cmp r15d, r13d
	mov r15, r12
	jae .L226cf
	mov rdi, qword ptr [r15 + 74096]
	mov edx, dword ptr [rbp - 48]
	mov esi, r13d
	sub esi, r14d
	call write_menu_audio
.L226cf:
	add dword ptr [r15 + 74104], r13d
	mov eax, r13d
	add rax, qword ptr [rip + tv_audio_position]
	mov r11d, dword ptr [rbp - 60]
	mov r14, qword ptr [rbp - 88]
	mov r8, qword ptr [rbp - 56]
	mov r12d, dword ptr [rbp - 140]
	sub r11d, r13d
	mov qword ptr [rip + tv_audio_position], rax
	mov qword ptr [rip + tv_play_requested_at], rbx
	mov edi, dword ptr [rip + television_data_35e7318]
	mov rcx, qword ptr [rip + tv_audio_samples_written]
.L22711:
	test edi, edi
	setne dl
	and dl, r14b
	cmp dl, 1
	jne .L22859
	mov esi, r12d
	mov r12d, dword ptr [rbp - 72]
	cmp rcx, r8
	jge .L2286b
	mov rcx, r8
	mov qword ptr [rip + tv_audio_samples_written], r8
	sub rcx, rax
	jle .L22764
	test r11d, r11d
	je .L22764
	mov edx, r11d
	cmp rcx, rdx
	cmovl rdx, rcx
	add dword ptr [r15 + 74104], edx
	add rax, rdx
	sub r11d, edx
	mov qword ptr [rip + tv_audio_position], rax
.L22764:
	cmp dword ptr [rbp - 216], 0
	mov ecx, dword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 136]
	mov r14d, 8192
	cmove esi, dword ptr [rbp - 120]
	cmp rax, r8
	setne al
	or cl, al
	cmp rdx, 8192
	cmovb r14, rdx
	cmp r14d, r11d
	cmovae r14d, r11d
	cmp r14d, esi
	cmovae r14d, esi
	test cl, cl
	jne .L22867
	test r14d, r14d
	je .L22867
	mov dword ptr [rbp - 60], r11d
	mov r12d, 65536
	mov r13, r15
	mov eax, dword ptr [r15 + 74104]
	mov edx, dword ptr [rbp - 48]
	movzx edi, ax
	sub r12d, edi
	cmp r14d, r12d
	mov r15d, r12d
	cmovb r15d, r14d
	shl edi, 2
	add rdi, qword ptr [r13 + 74096]
	mov esi, r15d
	call write_menu_audio
	cmp r12d, r14d
	jae .L22804
	mov rdi, qword ptr [r13 + 74096]
	mov edx, dword ptr [rbp - 48]
	mov esi, r14d
	sub esi, r15d
	call write_menu_audio
.L22804:
	add dword ptr [r13 + 74104], r14d
	mov eax, r14d
	mov r15, r13
	mov r11d, dword ptr [rbp - 60]
	add qword ptr [rip + tv_audio_position], rax
	mov qword ptr [rip + tv_play_requested_at], rbx
	sub r11d, r14d
	cmp dword ptr [rip + television_data_35e7318], 0
	je .L22b3b
	mov r8, qword ptr [rbp - 56]
	mov r12d, dword ptr [rbp - 72]
	mov r14, qword ptr [rbp - 88]
	cmp qword ptr [rip + tv_audio_samples_written], r8
	jge .L2286b
	mov qword ptr [rip + tv_audio_samples_written], r8
	test r12d, r12d
	jne .L22874
	jmp .L22b50
.L22859:
	mov r12d, dword ptr [rbp - 72]
	test r12d, r12d
	jne .L22874
	jmp .L22b50
.L22867:
	mov r14, qword ptr [rbp - 88]
.L2286b:
	test r12d, r12d
	je .L22b50
.L22874:
	mov eax, dword ptr [rip + television_data_35e7180]
	mov edx, dword ptr [r15 + 74088]
	lea rcx, [r8 + 240]
	and edx, 3
	lea rdx, [rdx + 2*rdx]
	cmp qword ptr [r15 + 8*rdx + 74008], rcx
	jg .L22aa4
	lea r13, [r15 + 8*rdx + 73992]
	cmp r12d, 1
	je .L22910
	mov r12d, dword ptr [rbp - 148]
	lea rdx, [r15 + 73992]
	inc eax
	not r12d
	add r12d, dword ptr [rbp - 144]
.L228c5:
	mov esi, dword ptr [r15 + 74088]
	inc esi
	and esi, 3
	lea rsi, [rsi + 2*rsi]
	cmp qword ptr [rdx + 8*rsi + 16], r8
	jg .L2290d
	inc dword ptr [r15 + 74088]
	mov dword ptr [rip + television_data_35e7180], eax
	mov esi, dword ptr [r15 + 74088]
	and esi, 3
	lea rsi, [rsi + 2*rsi]
	cmp qword ptr [rdx + 8*rsi + 16], rcx
	jg .L22aa4
	inc eax
	lea r13, [rdx + 8*rsi]
	dec r12d
	jne .L228c5
.L2290d:
	inc r12d
.L22910:
	mov dword ptr [rbp - 60], r11d
	mov qword ptr [rbp - 56], r15
	lea rsi, [rbp - 112]
	mov edi, 4
	mov r14d, 4
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 104]
	mov rax, qword ptr [rbp - 112]
	movabs rsi, 2361183241434822607
	shr rdx, 3
	mov qword ptr [rbp - 120], rax
	mulx rdx, rdx, rsi
	mov eax, dword ptr [rip + television_data_35e715c]
	lea ecx, [rax + 1]
	mov dword ptr [rip + television_data_35e715c], ecx
	mov r15, qword ptr [rip + tv_channel_mark_address]
	test r15, r15
	je .L22a58
	mov dword ptr [rbp - 72], r12d
	shr rdx, 4
	add r15, 4144
	lea r12, [rip + television_data_35e715c]
	mov qword ptr [rbp - 80], r13
	mov qword ptr [rbp - 136], rdx
.L2298c:
	mov eax, r15d
	mov r13d, 4096
	and eax, 4095
	sub r13d, eax
	cmp r13d, r14d
	cmovae r13d, r14d
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L229c2
	mov rdi, r15
	mov rsi, r12
	mov edx, r13d
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L229d6
.L229c2:
	mov edi, dword ptr [rip + pid]
	mov rsi, r15
	mov rdx, r12
	mov ecx, r13d
	call write_game_memory
.L229d6:
	test eax, eax
	jne .L22a4c
	mov eax, r13d
	add r15, rax
	add r12, rax
	sub r14d, r13d
	jne .L2298c
	mov rdi, qword ptr [rbp - 80]
	mov r15, qword ptr [rip + tv_channel_mark_address]
	mov eax, dword ptr [rdi + 8]
	mov ecx, dword ptr [rdi + 12]
	test r15, r15
	je .L22d15
	mov edx, eax
	imul edx, ecx
	lea edx, [rdx + 2*rdx]
	mov r14d, edx
	shr r14d
	cmp edx, 1933314
	setb dl
	test r14d, r14d
	setne sil
	test dl, sil
	jne .L22d38
	mov word ptr [rip + television_data_35e7160], ax
	mov word ptr [rip + television_data_35e7162], cx
	mov dword ptr [rip + television_data_35e7164], eax
	mov dword ptr [rip + television_data_35e7188], 1
	jmp .L22dd3
.L22a4c:
	mov eax, dword ptr [rip + television_data_35e715c]
	mov r12d, dword ptr [rbp - 72]
	dec eax
.L22a58:
	mov dword ptr [rip + television_data_35e715c], eax
.L22a5e:
	mov r15, qword ptr [rbp - 56]
	dec r12d
	inc dword ptr [r15 + 74088]
	mov qword ptr [rip + tv_play_requested_at], rbx
	mov qword ptr [rip + television_long_35e7340], 0
	cmp dword ptr [rip + television_data_35e7138], 4
	je .L22a9c
	mov qword ptr [rip + television_data_35e7138], 4
	mov dword ptr [rip + television_data_35e7308], 1
.L22a9c:
	mov r11d, dword ptr [rbp - 60]
	mov r14, qword ptr [rbp - 88]
.L22aa4:
	cmp r12d, 4
	setne al
	or r14b, al
	jne .L22b50
	test r11d, r11d
	jne .L22b50
	mov rax, qword ptr [rip + tv_audio_samples_written]
	cmp qword ptr [rip + tv_audio_position], rax
	jl .L22b60
	mov rdx, qword ptr [rip + television_long_35e7340]
	test rdx, rdx
	jne .L22ae7
	mov rdx, rbx
	mov qword ptr [rip + television_long_35e7340], rbx
.L22ae7:
	mov ecx, dword ptr [r15 + 74088]
	mov rsi, rbx
	sub rsi, rdx
	cmp rsi, 1501
	jb .L22b60
	and ecx, 3
	lea rcx, [rcx + 2*rcx]
	mov rsi, qword ptr [r15 + 8*rcx + 74008]
	sub rsi, rax
	cmp rsi, -1919
	jl .L22b60
	cmp dword ptr [rbp - 124], 0
	je .L22b60
	mov eax, dword ptr [rbp - 124]
	mov edx, dword ptr [rbp - 48]
	add rsi, 1920
	cmp rsi, rax
	cmovae rsi, rax
	xor edi, edi
	call write_menu_audio
	jmp .L22b60
.L22b3b:
	mov r12d, dword ptr [rbp - 72]
	mov r14, qword ptr [rbp - 88]
	mov r8, qword ptr [rbp - 56]
	test r12d, r12d
	jne .L22874
.L22b50:
	test r11d, r11d
	je .L22b60
	mov qword ptr [rip + television_long_35e7340], 0
.L22b60:
	mov rax, rbx
	sub rax, qword ptr [rip + tv_play_requested_at]
	cmp rax, 12001
	jb .L22bc2
	mov rax, qword ptr [rip + tv_video_stream]
	cmp dword ptr [rax + 20], 0
	je .L22b85
	cmp dword ptr [rax + 24], 0
	jne .L22bc2
.L22b85:
	mov esi, dword ptr [rip + television_data_35e7304]
	lea rdi, [rip + aPlayEntryDNoth]
	mov edx, 12
	xor eax, eax
	call log_tv_message
	movabs rax, 25769803781
	add rbx, 1000
	mov qword ptr [rip + television_data_35e7138], rax
	mov qword ptr [rip + tv_retry_at], rbx
	call stop_video_stream
.L22bc2:
	call publish_television_state
	cmp qword ptr [rip + tv_video_stream], 0
	mov eax, 250
	mov r14d, 4
	cmove r14d, eax
.L22bde:
	mov eax, r14d
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L22bf3:
	mov qword ptr [rbp - 72], 0
.L22bfb:
	test ecx, ecx
	setne al
	cmp dword ptr [r15 + 28], 0
	sete cl
	or cl, al
	jne .L22c41
	movabs rax, 2361183241434822607
	imul qword ptr [r15 + 152]
	mov rax, rdx
	sar rdx, 7
	shr rax, 63
	add rdx, rax
	cmp rdx, rsi
	je .L22c41
	mov r14, rdx
	mov qword ptr [rip + tv_position_ms], rdx
	mov qword ptr [rip + tv_requested_start_ms], rdx
.L22c41:
	mov eax, dword ptr [rbp - 152]
	add r13, r12
	mov qword ptr [rbp - 56], r13
	mov ecx, eax
	shr ecx, 8
	mov r13d, ecx
	sub r13d, dword ptr [rip + tv_last_time_step]
	je .L2319f
	movzx r12d, al
	mov rax, r14
	movabs rdx, 2361183241434822607
	lea rdi, [rip + aMoviesCommandD]
	mov dword ptr [rip + tv_last_time_step], ecx
	imul rdx
	mov esi, r12d
	mov rax, rdx
	shr rdx, 7
	shr rax, 63
	add edx, eax
	xor eax, eax
	call log_tv_message
	mov edi, dword ptr [rip + television_data_35e7388]
	mov eax, 0
	test edi, edi
	cmovs r12d, eax
	cmp r12d, 3
	jne .L22cd0
	cmp dword ptr [rip + television_data_35e7398], 0
	je .L230c3
.L22cbf:
	xor esi, esi
	xor edx, edx
.L22cc3:
	mov rcx, rbx
	call start_movie_entry
	jmp .L2319f
.L22cd0:
	mov eax, r12d
	lea ecx, [r12 - 11]
	and eax, -4
	cmp eax, 4
	setne al
	cmp ecx, 2
	setae cl
	test al, cl
	jne .L22f04
	and r13d, 16777215
	lea eax, [r12 - 4]
	cmp eax, 4
	jae .L230e1
	mov eax, eax
	lea rcx, [rip + television_data_ab78f0]
	mov eax, dword ptr [rcx + 4*rax]
	jmp .L230f2
.L22d15:
	mov word ptr [rip + television_data_35e7160], ax
	mov word ptr [rip + television_data_35e7162], cx
	mov dword ptr [rip + television_data_35e7164], eax
	mov dword ptr [rip + television_data_35e7188], 1
	jmp .L22e52
.L22d38:
	mov r12, qword ptr [rdi]
	add r15, 278528
.L22d42:
	mov eax, r15d
	mov r13d, 4096
	and eax, 4095
	sub r13d, eax
	cmp r13d, r14d
	cmovae r13d, r14d
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L22d78
	mov rdi, r15
	mov rsi, r12
	mov edx, r13d
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L22d8c
.L22d78:
	mov edi, dword ptr [rip + pid]
	mov rsi, r15
	mov rdx, r12
	mov ecx, r13d
	call write_game_memory
.L22d8c:
	test eax, eax
	jne .L22d9e
	mov eax, r13d
	add r15, rax
	add r12, rax
	sub r14d, r13d
	jne .L22d42
.L22d9e:
	mov rcx, qword ptr [rbp - 80]
	mov r15, qword ptr [rip + tv_channel_mark_address]
	mov eax, dword ptr [rcx + 8]
	movzx ecx, word ptr [rcx + 12]
	mov word ptr [rip + television_data_35e7160], ax
	mov word ptr [rip + television_data_35e7162], cx
	mov dword ptr [rip + television_data_35e7164], eax
	mov dword ptr [rip + television_data_35e7188], 1
	test r15, r15
	je .L22e52
.L22dd3:
	add r15, 4148
	lea r12, [rip + television_data_35e7160]
	mov r14d, 8
.L22de7:
	mov eax, r15d
	mov r13d, 4096
	and eax, 4095
	sub r13d, eax
	cmp r13d, r14d
	cmovae r13d, r14d
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L22e1d
	mov rdi, r15
	mov rsi, r12
	mov edx, r13d
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L22e31
.L22e1d:
	mov edi, dword ptr [rip + pid]
	mov rsi, r15
	mov rdx, r12
	mov ecx, r13d
	call write_game_memory
.L22e31:
	test eax, eax
	jne .L22e43
	mov eax, r13d
	add r15, rax
	add r12, rax
	sub r14d, r13d
	jne .L22de7
.L22e43:
	mov eax, dword ptr [rip + television_data_35e7188]
	mov r15, qword ptr [rip + tv_channel_mark_address]
	jmp .L22e5a
.L22e52:
	mov eax, 1
	xor r15d, r15d
.L22e5a:
	mov r12d, dword ptr [rbp - 72]
	movabs r14, 2361183241434822607
	cmp dword ptr [rip + television_data_35e7244], eax
	je .L22f50
	test r15, r15
	je .L22f4d
	add r15, 4188
	lea r12, [rip + television_data_35e7188]
	mov r14d, 4
.L22e91:
	mov eax, r15d
	mov r13d, 4096
	and eax, 4095
	sub r13d, eax
	cmp r13d, r14d
	cmovae r13d, r14d
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L22ec7
	mov rdi, r15
	mov rsi, r12
	mov edx, r13d
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L22edb
.L22ec7:
	mov edi, dword ptr [rip + pid]
	mov rsi, r15
	mov rdx, r12
	mov ecx, r13d
	call write_game_memory
.L22edb:
	test eax, eax
	jne .L22eed
	mov eax, r13d
	add r15, rax
	add r12, rax
	sub r14d, r13d
	jne .L22e91
.L22eed:
	mov r15, qword ptr [rip + tv_channel_mark_address]
	mov r12d, dword ptr [rbp - 72]
	movabs r14, 2361183241434822607
	jmp .L22f50
.L22f04:
	cmp r12d, 10
	je .L2317f
	cmp r12d, 9
	je .L2314b
	cmp r12d, 8
	jne .L2319f
	mov ecx, dword ptr [rip + tv_first_entry_index]
	mov eax, dword ptr [rip + tv_current_entry_info]
	inc edi
	add eax, ecx
	cmp edi, eax
	mov eax, ecx
	cmovl eax, edi
	cmp edi, ecx
	cmovl eax, ecx
	test eax, eax
	js .L2319f
	mov edi, eax
	jmp .L22cbf
.L22f4d:
	xor r15d, r15d
.L22f50:
	mov eax, dword ptr [rip + television_data_35e715c]
	inc eax
	mov dword ptr [rip + television_data_35e715c], eax
	inc dword ptr [rip + television_data_35e717c]
	test r15, r15
	je .L22ff1
	add r15, 4144
	lea r12, [rip + television_data_35e715c]
	mov r14d, 4
.L22f81:
	mov eax, r15d
	mov r13d, 4096
	and eax, 4095
	sub r13d, eax
	cmp r13d, r14d
	cmovae r13d, r14d
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L22fb7
	mov rdi, r15
	mov rsi, r12
	mov edx, r13d
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L22fcb
.L22fb7:
	mov edi, dword ptr [rip + pid]
	mov rsi, r15
	mov rdx, r12
	mov ecx, r13d
	call write_game_memory
.L22fcb:
	test eax, eax
	jne .L22fdd
	mov eax, r13d
	add r15, rax
	add r12, rax
	sub r14d, r13d
	jne .L22f81
.L22fdd:
	mov eax, dword ptr [rip + television_data_35e715c]
	mov r12d, dword ptr [rbp - 72]
	movabs r14, 2361183241434822607
.L22ff1:
	mov dword ptr [rip + television_data_35e7218], eax
	lea rsi, [rbp - 112]
	mov edi, 4
	mov rax, qword ptr [rip + television_data_35e7160]
	mov qword ptr [rip + television_data_35e721c], rax
	mov eax, dword ptr [rip + television_data_35e7188]
	mov dword ptr [rip + television_data_35e7244], eax
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 104]
	mov rax, qword ptr [rbp - 112]
	shr rdx, 3
	mulx rcx, rcx, r14
	sub rax, qword ptr [rbp - 120]
	shr rcx, 4
	sub rcx, qword ptr [rbp - 136]
	imul rdx, rax, 1000000
	add rdx, rcx
	add rdx, qword ptr [rip + television_long_35e7360]
	mov qword ptr [rip + television_long_35e7360], rdx
	mov eax, dword ptr [rip + television_int_35e7368]
	inc eax
	mov dword ptr [rip + television_int_35e7368], eax
	cmp eax, 250
	jne .L22a5e
	movzx eax, word ptr [rip + television_data_35e7162]
	shr rdx
	movzx esi, word ptr [rip + television_data_35e7160]
	lea rdi, [rip + aPlay250FramesU]
	mulx rcx, rcx, r14
	mov r8d, dword ptr [rip + television_data_35e7180]
	mov r9d, dword ptr [rip + television_data_35e7184]
	mov edx, eax
	xor eax, eax
	shr rcx, 4
	call log_tv_message
	mov dword ptr [rip + television_int_35e7368], 0
	mov qword ptr [rip + television_long_35e7360], 0
	jmp .L22a5e
.L230c3:
	xor byte ptr [rip + tv_entry_change_state], 1
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rip + tv_duration_value], rax
	mov qword ptr [rip + tv_progress_saved_at], rbx
	jmp .L2319f
.L230e1:
	cmp r12d, 11
	mov ecx, 1000
	mov eax, 4294966296
	cmove eax, ecx
.L230f2:
	cmp r13d, 60
	mov esi, 60
	cdqe
	cmovb esi, r13d
	imul rsi, rax
	add rsi, r14
	test eax, eax
	mov rax, qword ptr [rbp - 72]
	jle .L23131
	test rax, rax
	je .L23131
	add rax, -3000
	cmp rsi, rax
	jle .L23131
	mov rcx, qword ptr [rip + tv_position_ms]
	cmp rcx, rax
	cmovg rax, rcx
	mov rsi, rax
.L23131:
	cmp dword ptr [rip + television_data_35e7398], 0
	jne .L2319f
	xor edx, edx
	cmp dword ptr [rip + television_data_35e7138], 4
	sete dl
	jmp .L22cc3
.L2314b:
	cmp qword ptr [rip + tv_position_ms], 10000
	jg .L22cbf
	mov eax, dword ptr [rip + tv_first_entry_index]
	mov ecx, dword ptr [rip + tv_current_entry_info]
	add ecx, eax
	cmp edi, ecx
	mov edx, ecx
	cmovl edx, edi
	cmp edi, eax
	cmovle edx, ecx
	dec edx
	mov edi, edx
	jmp .L22cbf
.L2317f:
	mov eax, dword ptr [rip + tv_entry_number_base]
	lea ecx, [rax + 1]
	lea edx, [rax + 4]
	test ecx, ecx
	cmovns edx, ecx
	and edx, -4
	neg edx
	lea eax, [rax + rdx + 1]
	mov dword ptr [rip + tv_entry_number_base], eax
.L2319f:
	cmp dword ptr [rip + television_data_35e7390], 0
	je .L23435
	mov r14, qword ptr [rip + tv_video_decoder]
	movabs r12, 2361183241434822607
	test r14, r14
	je .L23209
	cmp dword ptr [r14 + 20], 0
	je .L23445
	cmp dword ptr [r14 + 24], 0
	je .L23445
	mov r13, r12
	mov rdi, qword ptr [r14]
	mov r12, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call r12
	mov rdi, qword ptr [r14 + 8]
	xor esi, esi
	call r12
	mov rdi, r14
	mov r12, r13
	call free_stream_player
	mov qword ptr [rip + tv_video_decoder], 0
.L23209:
	mov r14, qword ptr [rip + tv_video_stream]
	mov r13, qword ptr [rbp - 56]
	test r14, r14
	jne .L23450
	mov dword ptr [rip + television_data_35e7390], 0
	movzx edx, word ptr [rbp - 234]
	movzx r15d, word ptr [rbp - 236]
	mov edi, 1
	mov esi, 123536
	movsxd rax, dword ptr [rip + television_data_35e7388]
	mov rcx, qword ptr [rip + tv_requested_start_ms]
	mov dword ptr [rbp - 48], edx
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 120], rcx
	call qword ptr [rip + calloc_ptr]
	test rax, rax
	je .L233fc
	mov edi, 262144
	mov r14, rax
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	mov qword ptr [r14 + 74096], rax
	mov eax, dword ptr [rbp - 48]
	sete r13b
	imul eax, r15d
	mov r12d, eax
	shr r12d
	add r12, rax
	mov rdi, r12
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	mov dword ptr [rbp - 60], r15d
	mov rdi, r12
	mov qword ptr [r14 + 73992], rax
	sete r15b
	or r15b, r13b
	mov r13, qword ptr [rip + malloc_ptr]
	call r13
	test rax, rax
	mov rdi, r12
	mov qword ptr [r14 + 74016], rax
	sete byte ptr [rbp - 80]
	call r13
	test rax, rax
	mov rcx, r13
	mov rdi, r12
	mov qword ptr [r14 + 74040], rax
	sete r13b
	or r13b, byte ptr [rbp - 80]
	or r13b, r15b
	call rcx
	test rax, rax
	mov qword ptr [r14 + 74064], rax
	movsxd rax, dword ptr [rip + tv_first_entry_index]
	mov rcx, qword ptr [rbp - 88]
	lea rdi, [r14 + 123336]
	lea rdx, [rip + aS]
	mov esi, 200
	sete r15b
	or r15b, r13b
	sub rcx, rax
	xor eax, eax
	imul rcx, rcx, 200
	add rcx, qword ptr [rip + tv_entry_paths]
	call qword ptr [rip + snprintf_ptr]
	imul rax, qword ptr [rbp - 120], 1000
	lea r12, [rbp - 112]
	mov rdi, r12
	mov qword ptr [r14 + 123328], rax
	mov eax, dword ptr [rbp - 60]
	mov dword ptr [r14 + 123320], 4294967295
	mov dword ptr [r14 + 48], eax
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [r14 + 52], eax
	mov dword ptr [r14 + 160], 4294967295
	call qword ptr [rip + pthread_attr_init_ptr]
	mov esi, 1048576
	mov rdi, r12
	call qword ptr [rip + pthread_attr_setstacksize_ptr]
	test r15b, r15b
	jne .L233dc
	lea rdx, [rip + request_stream_stop]
	lea rsi, [rbp - 112]
	mov rdi, r14
	mov rcx, r14
	call qword ptr [rip + pthread_create_ptr]
	test eax, eax
	jne .L233dc
	mov rdi, r14
	lea rdx, [rip + run_movie_file_thread]
	lea rsi, [rbp - 112]
	mov rcx, r14
	add rdi, 8
	call qword ptr [rip + pthread_create_ptr]
	test eax, eax
	je .L23bf9
	mov dword ptr [r14 + 16], 1
	xor esi, esi
	mov rdi, qword ptr [r14]
	call qword ptr [rip + pthread_join_ptr]
.L233dc:
	lea rdi, [rbp - 112]
	call qword ptr [rip + pthread_attr_destroy_ptr]
	mov rdi, r14
	call free_stream_player
	mov r13, qword ptr [rbp - 56]
	movabs r12, 2361183241434822607
.L233fc:
	movabs rax, 4294967301
	mov qword ptr [rip + tv_video_stream], 0
	lea rdi, [rip + aMoviesNoMemory]
	mov dword ptr [rip + television_data_35e7398], 1
	xor r15d, r15d
	mov qword ptr [rip + television_data_35e7138], rax
	xor eax, eax
	call log_tv_message
	jmp .L23449
.L23435:
	mov r13, qword ptr [rbp - 56]
	movabs r12, 2361183241434822607
	jmp .L23449
.L23445:
	mov r13, qword ptr [rbp - 56]
.L23449:
	mov r14, qword ptr [rip + tv_video_stream]
.L23450:
	mov esi, dword ptr [rip + television_data_35e7388]
	test r14, r14
	jne .L2347b
	cmp dword ptr [rip + television_data_35e7390], 0
	jne .L2347b
	test esi, esi
	js .L2347b
	cmp dword ptr [rip + television_data_35e7398], 0
	jne .L2347b
	mov dword ptr [rip + television_data_35e7398], 1
.L2347b:
	mov dl, 1
	test r15, r15
	je .L23843
	cmp dword ptr [r15 + 24], 0
	movsxd rdi, esi
	je .L2359b
	mov eax, dword ptr [r15 + 36]
	cmp eax, 6
	jne .L234d4
	mov ecx, dword ptr [r15 + 74092]
	cmp ecx, dword ptr [r15 + 74088]
	jne .L234bd
	mov ecx, dword ptr [r15 + 74108]
	cmp ecx, dword ptr [r15 + 74104]
	je .L234d4
.L234bd:
	mov rcx, rbx
	sub rcx, qword ptr [rip + tv_play_requested_at]
	cmp rcx, 3001
	jb .L2359b
.L234d4:
	cmp eax, 6
	mov rcx, qword ptr [rip + tv_channel_table]
	setne r12b
	cmp dword ptr [rip + tv_playback_flags], 0
	sete al
	shl rdi, 6
	movzx edx, byte ptr [rcx + rdi + 2103]
	or r12b, al
	add al, al
	mov r8d, edx
	and r8b, -3
	or al, r8b
	mov byte ptr [rcx + rdi + 2103], al
	cmp al, dl
	je .L2367d
	mov rax, qword ptr [rip + tv_channel_mark_address]
	mov edx, esi
	shl edx, 6
	lea r8d, [rdx + 10295]
	test rax, rax
	sete r9b
	cmp r8d, 4096
	setb r10b
	or r10b, r9b
	jne .L2367d
	add edx, 10296
	cmp edx, 1245185
	setae r9b
	cmp edx, r8d
	setb dl
	or dl, r9b
	jne .L2367d
	lea rdx, [rcx + rdi + 2103]
	mov ecx, r8d
	mov r14, rsi
	add rax, rcx
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L23667
	mov rsi, rdx
	mov rdi, rax
	mov edx, 1
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L2367a
.L2359b:
	mov rax, rbx
	sub rax, qword ptr [rip + television_long_35e73d0]
	cmp rax, 30001
	jb .L23660
	mov qword ptr [rip + television_long_35e73d0], rbx
	test esi, esi
	js .L23643
	movabs rax, 2361183241434822607
	mov rsi, qword ptr [rip + tv_resume_positions]
	movsxd r8, dword ptr [rip + tv_first_entry_index]
	imul qword ptr [rip + tv_position_ms]
	mov rcx, rdx
	mov rax, rdx
	shr rax, 63
	sar rcx, 7
	add rcx, rax
	test r14, r14
	je .L2361d
	cmp dword ptr [r14 + 28], 0
	je .L2361d
	movabs rax, 4835703278458516699
	imul qword ptr [r14 + 144]
	mov rax, rdx
	sar rdx, 18
	shr rax, 63
	add rdx, rax
	jmp .L2361f
.L2361d:
	xor edx, edx
.L2361f:
	sub rdi, r8
	cmp ecx, 15
	jl .L2363c
	test rdx, rdx
	je .L2363e
	mov eax, ecx
	add rdx, -60
	and eax, 2147483647
	cmp rax, rdx
	jle .L2363e
.L2363c:
	xor ecx, ecx
.L2363e:
	cmp ecx, dword ptr [rsi + 4*rdi]
	jne .L2364e
.L23643:
	cmp dword ptr [rip + is_tv_playback_stopped], 0
	jne .L2365b
	jmp .L23660
.L2364e:
	mov dword ptr [rsi + 4*rdi], ecx
	mov dword ptr [rip + is_tv_playback_stopped], 1
.L2365b:
	call save_movie_resume_positions
.L23660:
	xor edx, edx
	jmp .L23846
.L23667:
	mov edi, dword ptr [rip + pid]
	mov rsi, rax
	mov ecx, 1
	call write_game_memory
.L2367a:
	mov rsi, r14
.L2367d:
	test r12b, r12b
	jne .L236a8
	mov qword ptr [rip + tv_position_ms], 0
	mov r14d, esi
	mov eax, dword ptr [rip + tv_entry_number_base]
	cmp eax, 1
	je .L23bc4
	cmp eax, 3
	jne .L23b9c
.L236a8:
	mov edx, dword ptr [r15 + 36]
	lea rdi, [rip + aMoviesDEndedEr]
	mov ecx, 4294967295
	xor eax, eax
	call log_tv_message
.L236bf:
	mov byte ptr [rbp - 48], r12b
	movsxd rsi, dword ptr [rip + television_data_35e7388]
	mov r12, qword ptr [rip + tv_video_stream]
	test rsi, rsi
	js .L2376c
	movabs rax, 2361183241434822607
	mov rdi, qword ptr [rip + tv_resume_positions]
	movsxd r8, dword ptr [rip + tv_first_entry_index]
	imul qword ptr [rip + tv_position_ms]
	mov rcx, rdx
	mov rax, rdx
	shr rax, 63
	sar rcx, 7
	add rcx, rax
	test r12, r12
	je .L23739
	cmp dword ptr [r12 + 28], 0
	je .L23739
	movabs rax, 4835703278458516699
	imul qword ptr [r12 + 144]
	mov rax, rdx
	sar rdx, 18
	shr rax, 63
	add rdx, rax
	jmp .L2373b
.L23739:
	xor edx, edx
.L2373b:
	sub rsi, r8
	cmp ecx, 15
	jl .L23758
	test rdx, rdx
	je .L2375a
	mov eax, ecx
	add rdx, -60
	and eax, 2147483647
	cmp rax, rdx
	jle .L2375a
.L23758:
	xor ecx, ecx
.L2375a:
	cmp ecx, dword ptr [rdi + 4*rsi]
	je .L2376c
	mov dword ptr [rdi + 4*rsi], ecx
	mov dword ptr [rip + is_tv_playback_stopped], 1
.L2376c:
	test r12, r12
	je .L237ed
	mov dword ptr [r12 + 16], 1
	mov edi, dword ptr [r12 + 160]
	mov rax, qword ptr [rip + data_401a648]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L2379d
	call rax
.L2379d:
	mov qword ptr [rip + tv_video_stream], 0
	mov r14, qword ptr [rip + tv_video_decoder]
	test r14, r14
	je .L237dc
	mov r13, rbx
	mov rdi, qword ptr [r14]
	mov rbx, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call rbx
	mov rdi, qword ptr [r14 + 8]
	xor esi, esi
	call rbx
	mov rbx, r13
	mov r13, qword ptr [rbp - 56]
	mov rdi, r14
	call free_stream_player
.L237dc:
	mov qword ptr [rip + tv_video_decoder], r12
	mov dword ptr [rip + tv_playback_flags], 0
.L237ed:
	movzx ecx, byte ptr [rbp - 48]
	mov dword ptr [rip + television_data_35e7154], 4294967295
	mov dword ptr [rip + television_data_35e7398], 1
	movzx eax, cl
	lea eax, [rax + 2*rax + 2]
	mov dword ptr [rip + television_data_35e7138], eax
	xor eax, eax
	test cl, cl
	je .L23826
	mov ecx, dword ptr [r15 + 36]
	mov eax, 4
	test ecx, ecx
	cmovg eax, ecx
.L23826:
	mov dword ptr [rip + television_data_35e713c], eax
.L2382c:
	mov dl, 1
	movabs r12, 2361183241434822607
	mov qword ptr [rip + tv_video_stream], 0
.L23843:
	xor r15d, r15d
.L23846:
	cmp dword ptr [rip + television_data_35e7388], 0
	js .L23b1f
	cmp dword ptr [rip + television_data_35e7398], 0
	jne .L23b1f
	mov rcx, qword ptr [rip + tv_position_ms]
	mov dword ptr [rbp - 48], edx
	movabs r8, -8608480567731124087
	movabs rsi, 655884233731895169
	lea r14, [rip + aD02d02d]
	lea r10, [rip + aD02d]
	mov rax, rcx
	imul r12
	mov r9, rdx
	mov rax, rdx
	shr rax, 63
	sar r9, 7
	add r9, rax
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rbp - 120], r9
	imul r12
	movabs rax, 614891469123651721
	mov r12, rdx
	mov rdi, rdx
	movabs rdx, 5037190915060954895
	shr rdi, 63
	sar r12, 7
	cmp rcx, 3600000
	cmovge r10, r14
	jl .L2391a
	mov r13, rdx
	mov rdx, r9
	mov r14, r8
	shr rdx, 4
	mulx rcx, rcx, rsi
	mov rdx, r9
	mulx r8, r8, r8
	shr rcx, 3
	shr r8, 5
	mov rdx, r8
	mulx rax, rax, rax
	imul rdx, r8, 60
	shr rax
	imul rax, rax, 60
	sub r9, rdx
	sub r8, rax
	jmp .L23979
.L2391a:
	mov rax, rcx
	mov r13, rdx
	mov r14, r8
	imul rdx
	mov rcx, rdx
	mov rax, rdx
	shr rax, 63
	sar rcx, 14
	add rcx, rax
	mov rax, rcx
	imul r8
	mov rsi, rdx
	add rsi, rcx
	mov rax, rsi
	sar rsi, 5
	shr rax, 63
	add rsi, rax
	mov rax, r9
	imul r8
	add rdx, r9
	mov rax, rdx
	sar rdx, 5
	shr rax, 63
	add rdx, rax
	imul rax, rsi, 60
	imul rdx, rdx, 60
	sub rcx, rax
	sub r9, rdx
	mov r8, r9
.L23979:
	add r12, rdi
	lea rdi, [rbp - 112]
	mov esi, 16
	mov rdx, r10
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rcx, qword ptr [rbp - 72]
	lea r10, [rip + aD02d]
	lea rax, [rip + aD02d02d]
	cmp rcx, 3600000
	cmovge r10, rax
	jl .L23a00
	mov rdx, r12
	movabs rax, 655884233731895169
	mov r13, rcx
	mov r9, r12
	shr rdx, 4
	mulx rcx, rcx, rax
	mov rdx, r12
	movabs rax, 614891469123651721
	mulx r8, r8, r14
	shr rcx, 3
	shr r8, 5
	mov rdx, r8
	mulx rax, rax, rax
	imul rdx, r8, 60
	shr rax
	imul rax, rax, 60
	sub r9, rdx
	sub r8, rax
	jmp .L23a5c
.L23a00:
	mov rax, rcx
	mov r9, r12
	imul r13
	mov r13, rcx
	mov rcx, rdx
	mov rax, rdx
	shr rax, 63
	sar rcx, 14
	add rcx, rax
	mov rax, rcx
	imul r14
	add rdx, rcx
	mov rax, rdx
	sar rdx, 5
	shr rax, 63
	add rdx, rax
	mov rax, r12
	imul rsi, rdx, 60
	imul r14
	add rdx, r12
	mov rax, rdx
	sar rdx, 5
	shr rax, 63
	add rdx, rax
	sub rcx, rsi
	imul rax, rdx, 60
	sub r9, rax
	mov r8, r9
.L23a5c:
	lea r14, [rbp - 288]
	mov esi, 16
	mov rdx, r10
	xor eax, eax
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	add r13, 999
	lea r8, [rip + text_a796d4]
	lea rax, [rip + byte_a816a4]
	lea r9, [rip + aPaused]
	lea rcx, [rip + television_data_b06208]
	cmp r13, 1999
	cmovae r8, r14
	cmp dword ptr [rip + tv_entry_change_state], 0
	cmove r9, rax
	movsxd rax, dword ptr [rip + tv_entry_number_base]
	movsxd r10, dword ptr [rcx + 4*rax]
	add r10, rcx
	cmp byte ptr [rbp - 48], 0
	je .L23acc
	lea r11, [rip + text_a87ea2]
	jmp .L23ae0
.L23acc:
	cmp dword ptr [r15 + 28], 0
	lea rax, [r15 + 76]
	lea r11, [rip + text_a87ea2]
	cmovne r11, rax
.L23ae0:
	mov r13, qword ptr [rbp - 56]
	lea rdx, [rip + aSSSSS]
	lea rdi, [rip + television_data_35e71a8]
	lea rcx, [rbp - 112]
	mov esi, 64
	xor eax, eax
	push r11
	push r10
	call qword ptr [rip + snprintf_ptr]
	add rsp, 16
	mov rax, qword ptr [rbp - 120]
	mov edx, dword ptr [rbp - 48]
	mov dword ptr [rip + television_data_35e719c], eax
	mov dword ptr [rip + television_data_35e71a0], r12d
.L23b1f:
	xor eax, eax
	cmp dword ptr [rip + tv_entry_change_state], 0
	setne al
	sete cl
	shl eax, 4
	or eax, dword ptr [rip + tv_entry_number_base]
	or dl, cl
	mov dword ptr [rip + television_data_35e71a4], eax
	jne .L23b8d
	mov rax, r13
	sub rax, qword ptr [rip + tv_duration_value]
	mov qword ptr [rip + tv_duration_value], r13
	add qword ptr [rip + tv_elapsed_total], rax
	mov qword ptr [rip + tv_play_requested_at], rbx
	mov eax, dword ptr [rip + television_data_35e715c]
	test eax, eax
	je .L23b8d
	mov rcx, rbx
	sub rcx, qword ptr [rip + tv_progress_saved_at]
	cmp rcx, 1000
	jb .L23b8d
	add eax, 2
	mov qword ptr [rip + tv_progress_saved_at], rbx
	mov dword ptr [rip + television_data_35e715c], eax
.L23b8d:
	mov r14d, dword ptr [rip + television_data_35e7304]
	mov r13b, 1
	jmp .L21f66
.L23b9c:
	mov ecx, dword ptr [rip + tv_first_entry_index]
	lea r14d, [rsi + 1]
	cmp r14d, ecx
	jl .L23bb8
	mov edx, dword ptr [rip + tv_current_entry_info]
	add edx, ecx
	cmp r14d, edx
	jl .L23bc4
.L23bb8:
	mov r14d, ecx
	cmp eax, 2
	jne .L236a8
.L23bc4:
	mov edx, dword ptr [r15 + 36]
	lea rdi, [rip + aMoviesDEndedEr]
	mov ecx, r14d
	xor eax, eax
	call log_tv_message
	test r14d, r14d
	js .L236bf
	mov edi, r14d
	xor esi, esi
	mov edx, 1
	mov rcx, rbx
	call start_movie_entry
	jmp .L2382c
.L23bf9:
	lea rdi, [rbp - 112]
	call qword ptr [rip + pthread_attr_destroy_ptr]
	mov r13, qword ptr [rbp - 56]
	mov qword ptr [rip + tv_video_stream], r14
	mov r15, r14
	movabs r12, 2361183241434822607
	jmp .L23450
	.size service_movie_playback, . - service_movie_playback
.endif

// Saves the playback position and joins the movie threads.
.ifndef FROM_C_stop_movie_playback
	.section .text.stop_movie_playback,"ax",@progbits
	.globl stop_movie_playback
	.type stop_movie_playback,@function
stop_movie_playback:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	movsxd rsi, dword ptr [rip + television_data_35e7388]
	test rsi, rsi
	js .L25a63
	movabs rax, 2361183241434822607
	mov rdi, qword ptr [rip + tv_resume_positions]
	movsxd r8, dword ptr [rip + tv_first_entry_index]
	imul qword ptr [rip + tv_position_ms]
	mov rcx, rdx
	mov rax, rdx
	mov rdx, qword ptr [rip + tv_video_stream]
	shr rax, 63
	sar rcx, 7
	add rcx, rax
	test rdx, rdx
	je .L25a3d
	cmp dword ptr [rdx + 28], 0
	je .L25a3d
	movabs rax, 4835703278458516699
	imul qword ptr [rdx + 144]
	mov rax, rdx
	sar rdx, 18
	shr rax, 63
	add rdx, rax
	jmp .L25a3f
.L25a3d:
	xor edx, edx
.L25a3f:
	sub rsi, r8
	cmp ecx, 15
	jl .L25a5c
	test rdx, rdx
	je .L25a5e
	mov eax, ecx
	add rdx, -60
	and eax, 2147483647
	cmp rax, rdx
	jle .L25a5e
.L25a5c:
	xor ecx, ecx
.L25a5e:
	cmp ecx, dword ptr [rdi + 4*rsi]
	jne .L25a6e
.L25a63:
	cmp dword ptr [rip + is_tv_playback_stopped], 0
	jne .L25a7b
	jmp .L25a80
.L25a6e:
	mov dword ptr [rdi + 4*rsi], ecx
	mov dword ptr [rip + is_tv_playback_stopped], 1
.L25a7b:
	call save_movie_resume_positions
.L25a80:
	vmovsd xmm0, qword ptr [rip + television_long_ab8360]
	mov rbx, qword ptr [rip + tv_video_stream]
	mov dword ptr [rip + television_data_35e7398], 0
	vmovups xmmword ptr [rip + television_data_35e7388], xmm0
	test rbx, rbx
	je .L25b18
	mov dword ptr [rbx + 16], 1
	mov edi, dword ptr [rbx + 160]
	mov rax, qword ptr [rip + data_401a648]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L25ace
	call rax
.L25ace:
	mov qword ptr [rip + tv_video_stream], 0
	mov r14, qword ptr [rip + tv_video_decoder]
	test r14, r14
	je .L25b05
	mov rdi, qword ptr [r14]
	mov r15, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call r15
	mov rdi, qword ptr [r14 + 8]
	xor esi, esi
	call r15
	mov rdi, r14
	call free_stream_player
.L25b05:
	mov qword ptr [rip + tv_video_decoder], rbx
	mov dword ptr [rip + tv_playback_flags], 0
	jmp .L25b24
.L25b18:
	mov rbx, qword ptr [rip + tv_video_decoder]
	test rbx, rbx
	je .L25b4f
.L25b24:
	mov rdi, qword ptr [rbx]
	mov r14, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call r14
	mov rdi, qword ptr [rbx + 8]
	xor esi, esi
	call r14
	mov rdi, rbx
	call free_stream_player
	mov qword ptr [rip + tv_video_decoder], 0
.L25b4f:
	mov rdi, qword ptr [rip + ptr_]
	call qword ptr [rip + free_ptr]
	mov qword ptr [rip + ptr_], 0
	mov qword ptr [rip + tv_channel_mark_address], 0
	mov dword ptr [rip + tv_publish_state], 0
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
	.size stop_movie_playback, . - stop_movie_playback
.endif

// Cancels the current stream player, joins its threads and frees it.
.ifndef FROM_C_stop_video_stream
	.section .text.stop_video_stream,"ax",@progbits
	.globl stop_video_stream
	.type stop_video_stream,@function
stop_video_stream:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, qword ptr [rip + tv_video_stream]
	test r14, r14
	je .L6c5c8
	mov dword ptr [r14 + 16], 1
	mov edi, dword ptr [r14 + 160]
	mov rax, qword ptr [rip + data_401a648]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L6c580
	call rax
.L6c580:
	mov qword ptr [rip + tv_video_stream], 0
	mov rbx, qword ptr [rip + tv_video_decoder]
	test rbx, rbx
	je .L6c5b7
	mov rdi, qword ptr [rbx]
	mov r15, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call r15
	mov rdi, qword ptr [rbx + 8]
	xor esi, esi
	call r15
	mov rdi, rbx
	call free_stream_player
.L6c5b7:
	mov qword ptr [rip + tv_video_decoder], r14
	mov dword ptr [rip + tv_playback_flags], 0
.L6c5c8:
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
	int3
	int3
	.size stop_video_stream, . - stop_video_stream
.endif

// Reads the M3U files and builds the channel and group list.
.ifndef FROM_C_load_tv_playlists
	.section .text.load_tv_playlists,"ax",@progbits
	.globl load_tv_playlists
	.type load_tv_playlists,@function
load_tv_playlists:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1864
	mov eax, dword ptr [rip + television_data_35e7144]
	or eax, 1
	vmovd xmm0, eax
	vmovdqu xmmword ptr [rip + television_data_35e7144], xmm0
	call publish_television_state
	cmp qword ptr [rip + tv_channel_table], 0
	jne .L6c62f
	mov edi, 1
	mov esi, 149520
	call qword ptr [rip + calloc_ptr]
	mov qword ptr [rip + tv_channel_table], rax
.L6c62f:
	mov rdi, qword ptr [rip + ptr_]
	call qword ptr [rip + free_ptr]
	mov qword ptr [rip + ptr_], 0
	mov qword ptr [rbp - 144], 0
	mov rax, qword ptr [rip + tv_channel_table]
	mov qword ptr [rbp - 48], rax
	test rax, rax
	je .L6c929
	lea rdi, [rip + aDataLeonidaMod_7]
	call qword ptr [rip + opendir_ptr]
	test rax, rax
	je .L6c74d
	mov rbx, qword ptr [rip + readdir_ptr]
	mov r14, rax
	mov qword ptr [rbp - 144], 0
	jmp .L6c6d2
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6c6a0:
	mov rdi, r13
	call qword ptr [rip + strdup_ptr]
	mov rcx, qword ptr [rbp - 144]
	cmp rax, 1
	movsxd rcx, ecx
	mov qword ptr [rbp + 8*rcx - 1392], rax
	sbb ecx, -1
	mov qword ptr [rbp - 144], rcx
.L6c6c9:
	cmp dword ptr [rbp - 144], 64
	jge .L6c744
.L6c6d2:
	mov rdi, r14
	call rbx
	test rax, rax
	je .L6c744
	mov r13, rax
	mov r15, rax
	add r13, 8
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	cmp byte ptr [r15 + 8], 46
	mov r12, rax
	setne al
	cmp r12, 5
	setae cl
	and cl, al
	cmp cl, 1
	jne .L6c6c9
	lea rdi, [r13 + r12 - 4]
	lea rsi, [rip + aM3u]
	.byte 0x67,0xe8,0xe6,0x72,0x00,0x00
	test eax, eax
	je .L6c6a0
	cmp r12, 6
	jb .L6c6c9
	add r12, r13
	lea rsi, [rip + aM3u8]
	add r12, -5
	mov rdi, r12
	.byte 0x67,0xe8,0xc5,0x72,0x00,0x00
	test eax, eax
	jne .L6c6c9
	jmp .L6c6a0
.L6c744:
	mov rdi, r14
	call qword ptr [rip + closedir_ptr]
.L6c74d:
	movsxd r15, dword ptr [rbp - 144]
	lea rcx, [rip + compare_string_pointers]
	lea rdi, [rbp - 1392]
	mov edx, 8
	mov rsi, r15
	call qword ptr [rip + qsort_ptr]
	mov rbx, qword ptr [rbp - 48]
	mov edx, 2048
	xor esi, esi
	xor r13d, r13d
	mov rdi, rbx
	call qword ptr [rip + memset_ptr]
	movabs rax, 4294967296
	cmp r15d, 1
	mov qword ptr [rbx + 149504], rax
	mov eax, r15d
	mov dword ptr [rbx + 149512], 0
	adc eax, 0
	test eax, eax
	jle .L6d366
	mov qword ptr [rbp - 80], r15
	mov eax, eax
	lea r13, [rbp - 880]
	xor ebx, ebx
	xor r15d, r15d
	mov qword ptr [rbp - 128], rax
	jmp .L6c7e2
	.byte 0x0f,0x1f,0x40,0x00
.L6c7d0:
	lea r15, [r15 + r14 + 1]
.L6c7d5:
	inc rbx
	cmp qword ptr [rbp - 128], rbx
	je .L6c8ce
.L6c7e2:
	cmp rbx, qword ptr [rbp - 80]
	jge .L6c810
	mov r8, qword ptr [rbp + 8*rbx - 1392]
	mov esi, 512
	mov rdi, r13
	lea rdx, [rip + aSS]
	lea rcx, [rip + aDataLeonidaMod_7]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	jmp .L6c831
.L6c810:
	vmovdqu xmm0, xmmword ptr [rip + television_block_a73692]
	movabs rax, 32989116299113519
	vmovdqa xmmword ptr [rbp - 880], xmm0
	mov qword ptr [rbp - 867], rax
.L6c831:
	mov rdi, r13
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L6c890
	mov rdi, rax
	xor esi, esi
	mov edx, 2
	mov r12, rax
	call qword ptr [rip + fseek_ptr]
	mov r14d, 0
	test eax, eax
	jne .L6c878
	mov rdi, r12
	call qword ptr [rip + ftell_ptr]
	mov rcx, rax
	sar rcx, 63
	andn r14, rcx, rax
.L6c878:
	mov rdi, r12
	call qword ptr [rip + fclose_ptr]
	jmp .L6c893
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6c890:
	xor r14d, r14d
.L6c893:
	lea rax, [r15 + r14 - 8388608]
	mov qword ptr [rbp + 8*rbx - 1904], r14
	cmp rax, -8388610
	ja .L6c7d0
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp + 8*rbx - 1904], 0
	mov dword ptr [rax + 149512], 1
	jmp .L6c7d5
.L6c8ce:
	cmp r15, qword ptr [rbp - 128]
	jbe .L6c931
	mov rdi, r15
	call qword ptr [rip + malloc_ptr]
	xor r13d, r13d
	mov qword ptr [rip + ptr_], rax
	test rax, rax
	je .L6d63a
	mov rax, qword ptr [rbp - 48]
	mov r15, qword ptr [rbp - 80]
	lea rdi, [rbp - 880]
	xor r8d, r8d
	mov dword ptr [rbp - 156], 0
	lea rcx, [rax + 2048]
	add rax, 32
	mov qword ptr [rbp - 168], rax
	xor eax, eax
	mov qword ptr [rbp - 192], rcx
	jmp .L6c986
.L6c929:
	xor r13d, r13d
	jmp .L6db53
.L6c931:
	mov r15, qword ptr [rbp - 80]
	xor r13d, r13d
	cmp dword ptr [rbp - 144], 0
	jg .L6d36f
	jmp .L6d396
.L6c94a:
	mov rax, qword ptr [rbp - 48]
	mov r15, qword ptr [rbp - 80]
	mov dword ptr [rax + 149512], 1
	.byte 0x0f,0x1f,0x40,0x00
.L6c960:
	mov rax, qword ptr [rbp - 176]
	inc dword ptr [rbp - 156]
	lea r8, [r8 + rax + 1]
.L6c972:
	mov rax, qword ptr [rbp - 184]
	inc rax
	cmp rax, qword ptr [rbp - 128]
	je .L6d35f
.L6c986:
	mov rdx, qword ptr [rbp + 8*rax - 1904]
	mov qword ptr [rbp - 184], rax
	mov qword ptr [rbp - 176], rdx
	test rdx, rdx
	je .L6c972
	mov qword ptr [rbp - 64], r8
	cmp rax, r15
	jge .L6c9e0
	mov r8, qword ptr [rbp + 8*rax - 1392]
	mov esi, 512
	lea rdi, [rbp - 880]
	lea rdx, [rip + aSS]
	lea rcx, [rip + aDataLeonidaMod_7]
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rbp - 880]
	jmp .L6ca01
.L6c9e0:
	vmovdqu xmm0, xmmword ptr [rip + television_block_a73692]
	movabs rax, 32989116299113519
	vmovdqa xmmword ptr [rbp - 880], xmm0
	mov qword ptr [rbp - 867], rax
.L6ca01:
	lea rsi, [rip + aRb]
	vzeroupper
	call qword ptr [rip + fopen_ptr]
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rbp - 336], ymm0
	vmovdqu ymmword ptr [rbp - 368], ymm0
	test rax, rax
	je .L6cb50
	mov rdi, qword ptr [rip + ptr_]
	add rdi, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 176]
	mov esi, 1
	mov rcx, rax
	mov r14, rax
	vzeroupper
	call qword ptr [rip + fread_ptr]
	mov rdi, r14
	mov qword ptr [rbp - 56], rax
	call qword ptr [rip + fclose_ptr]
	mov rax, qword ptr [rbp - 184]
	cmp rax, r15
	jge .L6cb60
	mov r14, qword ptr [rbp + 8*rax - 1392]
	mov esi, 46
	mov rdi, r14
	call qword ptr [rip + strrchr_ptr]
	sub eax, r14d
	lea rbx, [rbp - 368]
	mov esi, 64
	lea rdx, [rip + aS_1]
	mov r8, r14
	mov ecx, eax
	mov rdi, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cmp byte ptr [rbp - 368], 0
	mov r10, qword ptr [rip + ptr_]
	je .L6cb67
	mov rdi, rbx
	mov r13, r10
	call qword ptr [rip + strlen_ptr]
	mov esi, 32
	lea rdi, [rbp - 288]
	mov rdx, rbx
	mov rcx, rax
	call copy_clean_title
	test rax, rax
	je .L6cb42
	mov rax, qword ptr [rbp - 48]
	mov r14d, dword ptr [rax + 149508]
	cmp r14, 2
	jb .L6cb80
	mov r12, qword ptr [rbp - 168]
	mov eax, 1
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L6cb10:
	mov rdi, r12
	lea rsi, [rbp - 288]
	mov qword ptr [rbp - 88], rax
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .L6cbad
	mov rax, qword ptr [rbp - 88]
	add r12, 32
	inc rax
	cmp r14, rax
	jne .L6cb10
	cmp r14d, 63
	jbe .L6cb80
.L6cb42:
	mov qword ptr [rbp - 88], 0
	jmp .L6cbad
	.byte 0x0f,0x1f,0x40,0x00
.L6cb50:
	mov r8, qword ptr [rbp - 64]
	lea rdi, [rbp - 880]
	jmp .L6c972
.L6cb60:
	mov r10, qword ptr [rip + ptr_]
.L6cb67:
	mov r8, qword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 56]
	mov qword ptr [rbp - 88], 0
	lea rdi, [rbp - 880]
	jmp .L6cbbf
.L6cb80:
	mov rbx, qword ptr [rbp - 48]
	shl r14, 5
	lea rsi, [rbp - 288]
	add r14, rbx
	mov rdi, r14
	call qword ptr [rip + strcpy_ptr]
	mov eax, dword ptr [rbx + 149508]
	mov qword ptr [rbp - 88], rax
	inc eax
	mov dword ptr [rbx + 149508], eax
.L6cbad:
	mov r8, qword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 56]
	lea rdi, [rbp - 880]
	mov r10, r13
.L6cbbf:
	lea r11, [r10 + r8]
	cmp r9, 3
	jb .L6cbeb
	movzx eax, word ptr [r11]
	movzx ecx, byte ptr [r11 + 2]
	xor edx, edx
	xor eax, 48111
	xor ecx, 191
	or cx, ax
	sete dl
	lea r13, [rdx + 2*rdx]
	jmp .L6cbee
.L6cbeb:
	xor r13d, r13d
.L6cbee:
	mov byte ptr [r11 + r9], 0
	cmp r13, r9
	jae .L6c960
	mov rcx, qword ptr [rbp - 88]
	mov rax, r10
	mov qword ptr [rbp - 96], 0
	mov dword ptr [rbp - 136], 0
	mov qword ptr [rbp - 112], r10
	mov qword ptr [rbp - 104], r11
	neg rax
	mov qword ptr [rbp - 152], rax
	mov qword ptr [rbp - 120], rcx
	jmp .L6cc41
	nop dword ptr [rax]
.L6cc30:
	mov r15, qword ptr [rbp - 80]
.L6cc34:
	mov r13, qword ptr [rbp - 72]
	cmp r13, r9
	jae .L6c960
.L6cc41:
	lea rdx, [r13 + 1]
	mov rax, r13
	cmp r9, rdx
	mov rcx, rdx
	cmova rcx, r9
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6cc60:
	movzx esi, byte ptr [r11 + rdx - 1]
	cmp esi, 10
	je .L6cc80
	cmp esi, 13
	je .L6cc80
	cmp rdx, r9
	lea rdx, [rdx + 1]
	jb .L6cc60
	mov qword ptr [rbp - 72], r9
	jmp .L6ccab
	nop
.L6cc80:
	cmp rdx, r9
	jae .L6cc9c
	mov ecx, 0
	cmp sil, 13
	jne .L6cc9e
	xor ecx, ecx
	cmp byte ptr [r11 + rdx], 10
	sete cl
	jmp .L6cc9e
.L6cc9c:
	xor ecx, ecx
.L6cc9e:
	add rcx, rdx
	dec rdx
	mov qword ptr [rbp - 72], rcx
	mov rcx, rdx
.L6ccab:
	lea r13, [r11 + rax]
	cmp rax, rcx
	jae .L6cccf
	lea rax, [r11 + rcx]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6ccc0:
	cmp byte ptr [r13], 32
	ja .L6cccf
	inc r13
	cmp r13, rax
	jb .L6ccc0
.L6cccf:
	mov rsi, qword ptr [rbp - 152]
	lea rax, [r10 + rcx]
	mov rdx, rax
	neg rdx
	add rsi, r13
	sub rsi, rcx
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6ccf0:
	mov r12, rax
	mov r14, rdx
	mov rbx, rsi
	lea r15, [rax + r8]
	cmp r15, r13
	jbe .L6cd17
	cmp byte ptr [r12 + r8 - 1], 33
	lea rax, [r12 - 1]
	lea rdx, [r14 + 1]
	lea rsi, [rbx + 1]
	jb .L6ccf0
.L6cd17:
	mov byte ptr [r12 + r8], 0
	cmp r15, r13
	je .L6cc30
	cmp byte ptr [r13], 35
	jne .L6ce40
	mov rax, qword ptr [rip + strncasecmp_ptr]
	mov edx, 8
	mov rdi, r13
	lea rsi, [rip + aExtinf]
	call rax
	test eax, eax
	je .L6cf91
	mov edx, 8
	mov rdi, r13
	lea rsi, [rip + aExtgrp]
	call qword ptr [rip + strncasecmp_ptr]
	mov r15, qword ptr [rbp - 80]
	test eax, eax
	jne .L6d2ab
	mov rcx, qword ptr [rbp - 64]
	add r13, 8
	mov esi, 32
	lea rdi, [rbp - 224]
	mov rdx, r13
	sub rcx, rbx
	add rcx, -8
	call copy_clean_title
	test rax, rax
	je .L6d22a
	mov rax, qword ptr [rbp - 48]
	mov r13, qword ptr [rbp - 72]
	mov r14d, dword ptr [rax + 149508]
	cmp r14, 2
	jb .L6ce06
	mov r12, qword ptr [rbp - 168]
	mov eax, 1
	mov qword ptr [rbp - 120], rax
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6cdd0:
	mov rdi, r12
	lea rsi, [rbp - 224]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .L6d236
	mov rcx, qword ptr [rbp - 120]
	add r12, 32
	inc rcx
	mov qword ptr [rbp - 120], rcx
	cmp r14, rcx
	jne .L6cdd0
	cmp r14d, 63
	ja .L6d22e
.L6ce06:
	mov rbx, qword ptr [rbp - 48]
	shl r14, 5
	lea rsi, [rbp - 224]
	add r14, rbx
	mov rdi, r14
	call qword ptr [rip + strcpy_ptr]
	mov eax, dword ptr [rbx + 149508]
	mov qword ptr [rbp - 120], rax
	inc eax
	mov dword ptr [rbx + 149508], eax
	jmp .L6d236
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6ce40:
	mov rax, qword ptr [rbp - 48]
	mov ebx, dword ptr [rax + 149504]
	cmp ebx, 2048
	jae .L6c94a
	mov rdi, r13
	mov esi, 124
	call qword ptr [rip + strchr_ptr]
	mov r15, qword ptr [rbp - 80]
	test rax, rax
	je .L6ce7a
	mov rcx, qword ptr [rbp - 48]
	mov byte ptr [rax], 0
	mov ebx, dword ptr [rcx + 149504]
.L6ce7a:
	mov eax, ebx
	mov rcx, qword ptr [rbp - 192]
	vpxor xmm0, xmm0, xmm0
	shl rax, 6
	cmp dword ptr [rbp - 136], 0
	lea r12, [rcx + rax]
	vmovdqu ymmword ptr [rcx + rax + 32], ymm0
	vmovdqu ymmword ptr [rcx + rax], ymm0
	je .L6cef5
	cmp byte ptr [rbp - 288], 0
	je .L6cef5
	mov rdi, r12
	lea rsi, [rbp - 288]
	vzeroupper
	call qword ptr [rip + strcpy_ptr]
	mov rbx, qword ptr [rip + strncasecmp_ptr]
	cmp byte ptr [r12], 0
	jne .L6cf10
.L6cecd:
	mov rax, qword ptr [rbp - 48]
	mov esi, 52
	mov rdi, r12
	lea rdx, [rip + aChannelU]
	mov ecx, dword ptr [rax + 149504]
	xor eax, eax
	inc ecx
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	jmp .L6cf10
.L6cef5:
	cmp dword ptr [rbp - 136], 0
	mov rbx, qword ptr [rip + strncasecmp_ptr]
	je .L6d041
	cmp byte ptr [r12], 0
	je .L6cecd
.L6cf10:
	cmp dword ptr [rbp - 136], 2
	mov rax, qword ptr [rbp - 120]
	mov edx, 7
	mov rdi, r13
	lea rsi, [rip + aHttp]
	cmove eax, dword ptr [rbp - 96]
	mov word ptr [r12 + 52], ax
	vzeroupper
	call rbx
	test eax, eax
	je .L6cf58
	mov edx, 8
	mov rdi, r13
	lea rsi, [rip + aHttps]
	call rbx
	mov cl, 4
	test eax, eax
	jne .L6d260
.L6cf58:
	mov rdi, r13
	lea rsi, [rip + text_aa71e4]
	call qword ptr [rip + strcspn_ptr]
	mov r14, rax
	cmp rax, 5
	jb .L6cffa
	lea rdi, [r13 + r14 - 5]
	mov edx, 5
	lea rsi, [rip + aM3u8]
	call rbx
	test eax, eax
	jne .L6d000
	jmp .L6d03a
.L6cf91:
	mov rdx, qword ptr [rbp - 64]
	lea r12, [r12 + rdx - 2]
	jmp .L6cfa3
	.byte 0x0f,0x1f,0x40,0x00
.L6cfa0:
	dec r12
.L6cfa3:
	cmp r12, r13
	jb .L6cfcd
	cmp byte ptr [r12], 34
	jne .L6cfa0
	cmp byte ptr [r12 + 1], 44
	jne .L6cfa0
	mov rbx, qword ptr [rip + strncasecmp_ptr]
	mov rcx, rdx
	add r12, 2
	sub rcx, r14
	jmp .L6d0bd
.L6cfcd:
	sub rdx, rbx
	mov rdi, r13
	mov esi, 34
	call qword ptr [rip + memchr_ptr]
	mov rdi, r13
	mov esi, 44
	test rax, rax
	je .L6d09e
	call qword ptr [rip + strrchr_ptr]
	jmp .L6d0a4
.L6cffa:
	cmp r14, 4
	jne .L6d033
.L6d000:
	lea r14, [r13 + r14 - 4]
	mov edx, 4
	lea rsi, [rip + aM3u]
	mov rdi, r14
	call rbx
	test eax, eax
	je .L6d03a
	mov edx, 4
	mov rdi, r14
	lea rsi, [rip + aMpd]
	call rbx
	test eax, eax
	je .L6d25b
.L6d033:
	mov cl, 2
	jmp .L6d260
.L6d03a:
	mov cl, 1
	jmp .L6d260
.L6d041:
	mov rdi, r13
	lea rsi, [rip + text_a987b6]
	vzeroupper
	call qword ptr [rip + strstr_ptr]
	lea r14, [rax + 3]
	test rax, rax
	lea rsi, [rip + text_aa71e4]
	cmove r14, r13
	mov rdi, r14
	call qword ptr [rip + strcspn_ptr]
	test rax, rax
	je .L6d2c7
	mov rsi, rax
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L6d080:
	cmp byte ptr [r14 + rsi - 1], 47
	jne .L6d095
	lea rax, [r14 + rsi - 1]
	dec rsi
	cmp rax, r14
	ja .L6d080
.L6d095:
	lea rax, [r14 + rsi]
	jmp .L6d2cc
.L6d09e:
	call qword ptr [rip + strchr_ptr]
.L6d0a4:
	mov rcx, qword ptr [rbp - 64]
	mov rbx, qword ptr [rip + strncasecmp_ptr]
	lea r12, [rax + 1]
	sub rcx, r14
	test rax, rax
	cmove r12, r15
.L6d0bd:
	sub rcx, r12
	mov esi, 52
	lea rdi, [rbp - 288]
	mov rdx, r12
	call copy_clean_title
	mov r15, qword ptr [rbp - 80]
	lea r14, [r13 + 21]
	mov dword ptr [rbp - 136], 1
	cmp r14, r12
	jbe .L6d0f8
.L6d0eb:
	mov qword ptr [rbp - 96], 0
	jmp .L6d2ab
.L6d0f8:
	lea rdi, [r13 + 8]
	mov edx, 11
	lea rsi, [rip + aGroupTitle]
	call rbx
	test eax, eax
	jne .L6d11c
	cmp byte ptr [r13 + 19], 61
	jne .L6d11c
	cmp byte ptr [r13 + 20], 34
	je .L6d17a
.L6d11c:
	add r13, 22
	jmp .L6d133
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6d130:
	inc r13
.L6d133:
	cmp r13, r12
	ja .L6d0eb
	lea rdi, [r13 - 13]
	mov edx, 11
	lea rsi, [rip + aGroupTitle]
	call rbx
	test eax, eax
	jne .L6d130
	cmp byte ptr [r13 - 2], 61
	jne .L6d130
	cmp byte ptr [r13 - 1], 34
	jne .L6d130
	movzx eax, byte ptr [r13 - 14]
	cmp rax, 58
	ja .L6d130
	movabs rcx, 288230380446679552
	bt rcx, rax
	jae .L6d130
	mov r14, r13
.L6d17a:
	sub r12, r14
	mov rdi, r14
	mov esi, 34
	mov rdx, r12
	call qword ptr [rip + memchr_ptr]
	mov r13, qword ptr [rbp - 72]
	test rax, rax
	je .L6d316
	sub rax, r14
	mov esi, 32
	lea rdi, [rbp - 224]
	mov rdx, r14
	mov rcx, rax
	call copy_clean_title
	test rax, rax
	je .L6d216
	mov rax, qword ptr [rbp - 48]
	mov r14d, dword ptr [rax + 149508]
	cmp r14, 2
	jb .L6d323
	mov r12, qword ptr [rbp - 168]
	mov eax, 1
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L6d1e0:
	mov rdi, r12
	lea rsi, [rbp - 224]
	mov qword ptr [rbp - 96], rax
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .L6d350
	mov rax, qword ptr [rbp - 96]
	add r12, 32
	inc rax
	cmp r14, rax
	jne .L6d1e0
	cmp r14d, 63
	jbe .L6d323
.L6d216:
	mov qword ptr [rbp - 96], 0
	mov dword ptr [rbp - 136], 2
	jmp .L6d236
.L6d22a:
	mov r13, qword ptr [rbp - 72]
.L6d22e:
	mov qword ptr [rbp - 120], 0
.L6d236:
	mov r8, qword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 56]
	mov r10, qword ptr [rbp - 112]
	mov r11, qword ptr [rbp - 104]
	lea rdi, [rbp - 880]
	cmp r13, r9
	jb .L6cc41
	jmp .L6c960
.L6d25b:
	mov cl, 3
	nop dword ptr [rax]
.L6d260:
	mov edx, 6
	mov rdi, r13
	lea rsi, [rip + aHttps_0]
	mov byte ptr [r12 + 54], cl
	call rbx
	mov rdx, qword ptr [rbp - 48]
	test eax, eax
	mov dword ptr [rbp - 136], 0
	sete byte ptr [r12 + 55]
	mov eax, dword ptr [rdx + 149504]
	lea ecx, [rax + 1]
	mov dword ptr [rdx + 149504], ecx
	mov rcx, qword ptr [rbp - 88]
	mov qword ptr [rdx + 8*rax + 133120], r13
	mov qword ptr [rbp - 120], rcx
.L6d2ab:
	mov r8, qword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 56]
	mov r10, qword ptr [rbp - 112]
	mov r11, qword ptr [rbp - 104]
	lea rdi, [rbp - 880]
	jmp .L6cc34
.L6d2c7:
	add rax, r14
	xor esi, esi
.L6d2cc:
	add rsi, r14
	sub rsi, rax
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6d2e0:
	mov rdx, rax
	mov rcx, rsi
	cmp rax, r14
	jbe .L6d2f9
	cmp byte ptr [rdx - 1], 47
	lea rax, [rdx - 1]
	lea rsi, [rcx + 1]
	jne .L6d2e0
.L6d2f9:
	mov esi, 52
	mov rdi, r12
	call copy_clean_title
	cmp byte ptr [r12], 0
	jne .L6cf10
	jmp .L6cecd
.L6d316:
	mov qword ptr [rbp - 96], 0
	jmp .L6d236
.L6d323:
	mov rbx, qword ptr [rbp - 48]
	shl r14, 5
	lea rsi, [rbp - 224]
	add r14, rbx
	mov rdi, r14
	call qword ptr [rip + strcpy_ptr]
	mov eax, dword ptr [rbx + 149508]
	mov qword ptr [rbp - 96], rax
	inc eax
	mov dword ptr [rbx + 149508], eax
.L6d350:
	mov dword ptr [rbp - 136], 2
	jmp .L6d236
.L6d35f:
	movsxd r13, dword ptr [rbp - 156]
.L6d366:
	cmp dword ptr [rbp - 144], 0
	jle .L6d396
.L6d36f:
	mov r14, qword ptr [rip + free_ptr]
	xor ebx, ebx
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6d380:
	mov rdi, qword ptr [rbp + 8*rbx - 1392]
	vzeroupper
	call r14
	inc rbx
	cmp r15, rbx
	jne .L6d380
.L6d396:
	mov rbx, qword ptr [rip + tv_channel_table]
	test rbx, rbx
	je .L6db53
	cmp qword ptr [rip + ptr_], 0
	jne .L6d3de
	mov edx, 2048
	mov rdi, rbx
	xor esi, esi
	vzeroupper
	call qword ptr [rip + memset_ptr]
	movabs rax, 4294967296
	mov qword ptr [rbx + 149504], rax
	mov dword ptr [rbx + 149512], 0
.L6d3de:
	movsxd rsi, dword ptr [rip + television_data_35e7388]
	test rsi, rsi
	js .L6d477
	movabs rax, 2361183241434822607
	mov rdi, qword ptr [rip + tv_resume_positions]
	movsxd r8, dword ptr [rip + tv_first_entry_index]
	imul qword ptr [rip + tv_position_ms]
	mov rcx, rdx
	mov rax, rdx
	mov rdx, qword ptr [rip + tv_video_stream]
	shr rax, 63
	sar rcx, 7
	add rcx, rax
	test rdx, rdx
	je .L6d451
	cmp dword ptr [rdx + 28], 0
	je .L6d451
	movabs rax, 4835703278458516699
	imul qword ptr [rdx + 144]
	mov rax, rdx
	sar rdx, 18
	shr rax, 63
	add rdx, rax
	jmp .L6d453
.L6d451:
	xor edx, edx
.L6d453:
	sub rsi, r8
	cmp ecx, 15
	jl .L6d470
	test rdx, rdx
	je .L6d472
	mov eax, ecx
	add rdx, -60
	and eax, 2147483647
	cmp rax, rdx
	jle .L6d472
.L6d470:
	xor ecx, ecx
.L6d472:
	cmp ecx, dword ptr [rdi + 4*rsi]
	jne .L6d482
.L6d477:
	cmp dword ptr [rip + is_tv_playback_stopped], 0
	jne .L6d48f
	jmp .L6d497
.L6d482:
	mov dword ptr [rdi + 4*rsi], ecx
	mov dword ptr [rip + is_tv_playback_stopped], 1
.L6d48f:
	vzeroupper
	call save_movie_resume_positions
.L6d497:
	vmovdqa xmm0, xmmword ptr [rip + television_block_ab6bf0]
	mov qword ptr [rip + tv_entry_change_state], 0
	mov qword ptr [rbp - 48], rbx
	mov eax, dword ptr [rbx + 149504]
	mov dword ptr [rip + tv_first_entry_index], eax
	vmovdqu xmmword ptr [rip + tv_current_entry_info], xmm0
	mov r14, qword ptr [rip + tv_entry_paths]
	test r14, r14
	je .L6d4df
	mov rax, qword ptr [rip + tv_resume_positions]
	test r14, r14
	jne .L6d511
	jmp .L6da74
.L6d4df:
	mov rbx, qword ptr [rip + malloc_ptr]
	mov edi, 100000
	vzeroupper
	call rbx
	mov edi, 2000
	mov r14, rax
	mov qword ptr [rip + tv_entry_paths], rax
	call rbx
	mov qword ptr [rip + tv_resume_positions], rax
	test r14, r14
	je .L6da74
.L6d511:
	test rax, rax
	je .L6da74
	mov edi, 51200
	vzeroupper
	call qword ptr [rip + malloc_ptr]
	lea rdi, [rip + aDataLeonidaMod_8]
	lea rsi, [rip + byte_a816a4]
	xor edx, edx
	mov rcx, r14
	xor r8d, r8d
	mov r9d, 500
	mov r12, rax
	call list_movie_folder
	mov ebx, eax
	mov qword ptr [rbp - 56], r13
	test r12, r12
	je .L6d650
	lea rdi, [rip + aDataLeonidaMod_8]
	lea rsi, [rip + byte_a816a4]
	mov edx, 1
	mov rcx, r12
	xor r8d, r8d
	mov r9d, 256
	call list_movie_folder
	test eax, eax
	mov dword ptr [rbp - 88], eax
	setg dl
	cmp ebx, 500
	setl cl
	and cl, dl
	cmp cl, 1
	jne .L6d65c
	mov eax, eax
	mov r14d, 1
	mov qword ptr [rbp - 80], r12
	mov qword ptr [rbp - 72], rax
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L6d5b0:
	mov r13, qword ptr [rip + snprintf_ptr]
	mov esi, 512
	lea rdi, [rbp - 880]
	lea rdx, [rip + aSS]
	lea rcx, [rip + aDataLeonidaMod_8]
	mov r8, r12
	xor eax, eax
	call r13
	lea r15, [rbp - 368]
	mov esi, 80
	lea rdx, [rip + aS_4]
	mov rcx, r12
	xor eax, eax
	mov rdi, r15
	call r13
	mov rcx, qword ptr [rip + tv_entry_paths]
	lea rdi, [rbp - 880]
	mov rsi, r15
	xor edx, edx
	mov r8d, ebx
	mov r9d, 500
	call list_movie_folder
	cmp r14, qword ptr [rbp - 72]
	jae .L6d665
	inc r14
	add r12, 200
	mov ebx, eax
	cmp eax, 500
	jl .L6d5b0
	mov dword ptr [rbp - 128], ebx
	jmp .L6d668
.L6d63a:
	mov r15, qword ptr [rbp - 80]
	cmp dword ptr [rbp - 144], 0
	jg .L6d36f
	jmp .L6d396
.L6d650:
	mov dword ptr [rbp - 128], ebx
	mov dword ptr [rbp - 88], 0
	jmp .L6d65f
.L6d65c:
	mov dword ptr [rbp - 128], ebx
.L6d65f:
	mov r14, qword ptr [rbp - 48]
	jmp .L6d670
.L6d665:
	mov dword ptr [rbp - 128], eax
.L6d668:
	mov r14, qword ptr [rbp - 48]
	mov r12, qword ptr [rbp - 80]
.L6d670:
	mov rdi, r12
	call qword ptr [rip + free_ptr]
	mov ecx, 2048
	sub ecx, dword ptr [r14 + 149504]
	mov eax, dword ptr [rbp - 128]
	xor edx, edx
	cmp eax, ecx
	mov dword ptr [rbp - 112], ecx
	seta dl
	cmovb ecx, eax
	mov dword ptr [rbp - 104], edx
	mov dword ptr [rbp - 152], ecx
	test ecx, ecx
	jle .L6d8e5
	lea rax, [r14 + 2048]
	mov rcx, qword ptr [rip + tv_entry_paths]
	mov qword ptr [rbp - 120], rax
	mov eax, dword ptr [rbp - 152]
	mov qword ptr [rbp - 64], rax
	lea rax, [r14 + 32]
	mov qword ptr [rbp - 136], rax
	xor eax, eax
	.byte 0xe9,0x7e,0x00,0x00,0x00
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6d6e0:
	shl rbx, 5
	lea rsi, [rbp - 1904]
	add rbx, r14
	mov rdi, rbx
	call qword ptr [rip + strcpy_ptr]
	mov r15d, dword ptr [r14 + 149508]
	lea eax, [r15 + 1]
	mov dword ptr [r14 + 149508], eax
.L6d709:
	mov word ptr [r13 + 52], r15w
	mov byte ptr [r13 + 54], 5
	mov eax, dword ptr [r14 + 149504]
	lea ecx, [rax + 1]
	mov dword ptr [r14 + 149504], ecx
	mov qword ptr [r14 + 8*rax + 133120], r12
	mov rcx, qword ptr [rbp - 80]
	mov rax, qword ptr [rip + tv_resume_positions]
	mov dword ptr [rax + 4*rcx], 0
	mov rax, rcx
	mov rcx, qword ptr [rbp - 72]
	inc rax
	cmp rax, qword ptr [rbp - 64]
	je .L6d8e5
	imul r12, rax, 200
	mov r13d, dword ptr [r14 + 149504]
	mov esi, 47
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 80], rax
	add r12, rcx
	mov rdi, r12
	call qword ptr [rip + strchr_ptr]
	lea r14, [rax + 1]
	test rax, rax
	mov esi, 46
	mov r15, rax
	cmove r14, r12
	mov rdi, r14
	call qword ptr [rip + strrchr_ptr]
	mov rbx, rax
	test r15, r15
	je .L6d7d0
	sub r15d, r12d
	mov esi, 80
	lea rdi, [rbp - 1392]
	lea rdx, [rip + aS_5]
	mov r8, r12
	xor eax, eax
	mov ecx, r15d
	call qword ptr [rip + snprintf_ptr]
	mov rax, qword ptr [rip + tv_entry_paths]
	mov qword ptr [rbp - 72], rax
	jmp .L6d7ea
	.byte 0x66,0x90
.L6d7d0:
	movabs rax, 8026932314973960525
	mov word ptr [rbp - 1384], 115
	mov qword ptr [rbp - 1392], rax
.L6d7ea:
	shl r13, 6
	add r13, qword ptr [rbp - 120]
	sub rbx, r14
	vpxor xmm0, xmm0, xmm0
	mov esi, 52
	mov rdx, r14
	mov rcx, rbx
	mov rdi, r13
	vmovdqu ymmword ptr [r13 + 32], ymm0
	vmovdqu ymmword ptr [r13], ymm0
	vzeroupper
	call copy_clean_title
	cmp byte ptr [r13], 0
	jne .L6d83e
	mov rdi, r14
	call qword ptr [rip + strlen_ptr]
	mov esi, 52
	mov rdi, r13
	mov rdx, r14
	mov rcx, rax
	call copy_clean_title
.L6d83e:
	lea rbx, [rbp - 1392]
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	mov esi, 32
	lea rdi, [rbp - 1904]
	mov rdx, rbx
	mov rcx, rax
	call copy_clean_title
	test rax, rax
	je .L6d8d0
	mov r14, qword ptr [rbp - 48]
	mov ebx, dword ptr [r14 + 149508]
	cmp rbx, 2
	jb .L6d6e0
	mov r14, qword ptr [rbp - 136]
	mov r15d, 1
	.byte 0x0f,0x1f,0x40,0x00
.L6d890:
	mov rdi, r14
	lea rsi, [rbp - 1904]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .L6d8dc
	inc r15
	add r14, 32
	cmp rbx, r15
	jne .L6d890
	mov r14, qword ptr [rbp - 48]
	cmp ebx, 63
	jbe .L6d6e0
	xor r15d, r15d
	jmp .L6d709
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6d8d0:
	mov r14, qword ptr [rbp - 48]
	xor r15d, r15d
	jmp .L6d709
.L6d8dc:
	mov r14, qword ptr [rbp - 48]
	jmp .L6d709
.L6d8e5:
	mov eax, dword ptr [rbp - 152]
	lea rbx, [rbp - 1392]
	lea rdx, [rip + aSResume]
	lea rcx, [rip + aDataLeonidaMod_8]
	mov esi, 512
	mov rdi, rbx
	mov dword ptr [rip + tv_current_entry_info], eax
	mov eax, dword ptr [rbp - 104]
	or dword ptr [r14 + 149512], eax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rip + modes]
	mov rdi, rbx
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L6da30
	lea rdi, [rbp - 1904]
	mov esi, 232
	mov rdx, rax
	mov rbx, rax
	call qword ptr [rip + fgets_ptr]
	test rax, rax
	je .L6da27
	mov r15, qword ptr [rip + strcmp_ptr]
	lea r14, [rbp - 1904]
	mov qword ptr [rbp - 72], rbx
	jmp .L6d995
	.byte 0x66,0x90
.L6d970:
	mov rbx, qword ptr [rbp - 72]
	lea r14, [rbp - 1904]
	mov esi, 232
	mov rdi, r14
	mov rdx, rbx
	call qword ptr [rip + fgets_ptr]
	test rax, rax
	je .L6da27
.L6d995:
	mov rdi, r14
	mov esi, 9
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L6d970
	mov rdi, rax
	lea rsi, [rip + reject]
	mov r12, rax
	call qword ptr [rip + strcspn_ptr]
	mov byte ptr [r12 + rax], 0
	mov ebx, dword ptr [rip + tv_current_entry_info]
	test rbx, rbx
	je .L6d970
	mov r13, qword ptr [rip + tv_entry_paths]
	inc r12
	xor r14d, r14d
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6d9e0:
	mov rdi, r13
	mov rsi, r12
	call r15
	test eax, eax
	je .L6da01
	inc r14
	add r13, 200
	cmp rbx, r14
	jne .L6d9e0
	jmp .L6d970
.L6da01:
	test r14d, r14d
	js .L6d970
	lea rdi, [rbp - 1904]
	call qword ptr [rip + atoi_ptr]
	mov rcx, qword ptr [rip + tv_resume_positions]
	mov dword ptr [rcx + 4*r14], eax
	jmp .L6d970
.L6da27:
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
.L6da30:
	mov esi, dword ptr [rbp - 152]
	mov ecx, dword ptr [rbp - 112]
	lea rax, [rip + aCut_0]
	lea r8, [rip + byte_a816a4]
	lea rdi, [rip + aMoviesDFilesIn]
	lea rdx, [rip + aDataLeonidaMod_8]
	cmp esi, 500
	cmove r8, rax
	cmp dword ptr [rbp - 128], ecx
	mov ecx, dword ptr [rbp - 88]
	cmova r8, rax
	xor eax, eax
	call log_tv_message
	mov r13, qword ptr [rbp - 56]
.L6da74:
	mov r12, qword ptr [rip + tv_channel_table]
	test r12, r12
	je .L6db53
	cmp dword ptr [r12 + 149504], 0
	je .L6db53
	mov rbx, qword ptr [rip + tv_channel_mark_address]
	test rbx, rbx
	je .L6db53
	mov qword ptr [rbp - 56], r13
	add rbx, 8192
	mov r13d, 2048
	mov r14, r12
	jmp .L6dae9
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L6dac0:
	mov edi, dword ptr [rip + pid]
	mov rsi, rbx
	mov rdx, r14
	mov ecx, r15d
	vzeroupper
	call write_game_memory
	test eax, eax
	jne .L6db4f
.L6dadb:
	mov eax, r15d
	add rbx, rax
	add r14, rax
	sub r13d, r15d
	je .L6db25
.L6dae9:
	mov eax, ebx
	mov r15d, 4096
	and eax, 4095
	sub r15d, eax
	cmp r15d, r13d
	cmovae r15d, r13d
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L6dac0
	mov rdi, rbx
	mov rsi, r14
	mov edx, r15d
	mov ecx, 1
	vzeroupper
	call copy_game_memory_direct
	test eax, eax
	je .L6dadb
	jmp .L6db4f
.L6db25:
	mov eax, dword ptr [r12 + 149504]
	mov rbx, qword ptr [rip + tv_channel_mark_address]
	mov r13d, eax
	shl r13d, 6
	test rbx, rbx
	sete cl
	cmp r13d, 1234945
	setae dl
	or dl, cl
	je .L6dba9
.L6db4f:
	mov r13, qword ptr [rbp - 56]
.L6db53:
	inc dword ptr [rip + television_data_35e7144]
	vzeroupper
	call publish_television_state
	cmp dword ptr [rip + television_data_35e7150], 0
	mov edx, dword ptr [rip + television_data_35e7148]
	mov ecx, dword ptr [rip + tv_status_block_b]
	lea rax, [rip + byte_a816a4]
	lea r8, [rip + aCut_0]
	lea rdi, [rip + aListLdPlaylist]
	mov rsi, r13
	cmove r8, rax
	xor eax, eax
	call log_tv_message
	add rsp, 1864
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L6dba9:
	test r13d, r13d
	je .L6dc2d
	lea r14, [r12 + 2048]
	add rbx, 10240
	jmp .L6dbe9
.L6dbbf:
	mov edi, dword ptr [rip + pid]
	mov rsi, rbx
	mov rdx, r14
	mov ecx, r15d
	call write_game_memory
	test eax, eax
	jne .L6db4f
.L6dbdb:
	mov eax, r15d
	add rbx, rax
	add r14, rax
	sub r13d, r15d
	je .L6dc25
.L6dbe9:
	mov eax, ebx
	mov r15d, 4096
	and eax, 4095
	sub r15d, eax
	cmp r15d, r13d
	cmovae r15d, r13d
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L6dbbf
	mov rdi, rbx
	mov rsi, r14
	mov edx, r15d
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	je .L6dbdb
	jmp .L6db4f
.L6dc25:
	mov eax, dword ptr [r12 + 149504]
.L6dc2d:
	mov dword ptr [rip + television_data_35e7148], eax
	mov r13, qword ptr [rbp - 56]
	mov rax, qword ptr [r12 + 149508]
	mov qword ptr [rip + tv_status_block_b], rax
	jmp .L6db53
	int3
	int3
	int3
	int3
	int3
	.size load_tv_playlists, . - load_tv_playlists
.endif

// Unsure: writes two bytes of one channel's entry to the menu.
.ifndef FROM_C_publish_channel_mark
	.section .text.publish_channel_mark,"ax",@progbits
	.globl publish_channel_mark
	.type publish_channel_mark,@function
publish_channel_mark:
	mov rax, qword ptr [rip + tv_channel_table]
	test rax, rax
	sete cl
	test edi, edi
	sets dl
	or dl, cl
	jne .L6dd5e
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	cmp edi, dword ptr [rax + 149504]
	jae .L6dd56
	mov rbx, qword ptr [rip + tv_channel_mark_address]
	mov edx, edi
	shl edx, 6
	lea ecx, [rdx + 10294]
	test rbx, rbx
	sete sil
	cmp ecx, 4096
	setb r8b
	or r8b, sil
	jne .L6dd56
	add edx, 10296
	cmp edx, 1245185
	setae sil
	cmp edx, ecx
	setb dl
	or dl, sil
	jne .L6dd56
	mov edx, edi
	mov r12d, 2
	shl rdx, 6
	lea r14, [rax + rdx + 2102]
	mov eax, ecx
	add rbx, rax
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6dcf0:
	mov eax, ebx
	mov r15d, 4096
	and eax, 4095
	sub r15d, eax
	cmp r15d, r12d
	cmovae r15d, r12d
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L6dd30
	mov rdi, rbx
	mov rsi, r14
	mov edx, r15d
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	je .L6dd48
	jmp .L6dd56
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L6dd30:
	mov edi, dword ptr [rip + pid]
	mov rsi, rbx
	mov rdx, r14
	mov ecx, r15d
	call write_game_memory
	test eax, eax
	jne .L6dd56
.L6dd48:
	mov eax, r15d
	add rbx, rax
	add r14, rax
	sub r12d, r15d
	jne .L6dcf0
.L6dd56:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.L6dd5e:
	ret
	int3
	.size publish_channel_mark, . - publish_channel_mark
.endif

// Allocates a stream player and starts its download and decode threads.
.ifndef FROM_C_start_video_stream
	.section .text.start_video_stream,"ax",@progbits
	.globl start_video_stream
	.type start_video_stream,@function
start_video_stream:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 128
	mov r12, rdi
	lea rdi, [rip + aDiagTsStartDxD]
	xor eax, eax
	mov r14d, edx
	mov r15d, esi
	call log_tv_message
	mov edi, 1
	mov esi, 123320
	call qword ptr [rip + calloc_ptr]
	test rax, rax
	je .L6df9f
	mov r13, qword ptr [rip + malloc_ptr]
	mov edi, 4194304
	mov rbx, rax
	call r13
	mov edi, 262144
	mov qword ptr [rsp + 64], rax
	mov qword ptr [rbx + 73968], rax
	call r13
	mov edi, 524288
	mov qword ptr [rsp + 48], rax
	mov qword ptr [rbx + 74096], rax
	call r13
	mov edi, 99768
	mov qword ptr [rsp + 40], rax
	mov qword ptr [rbx + 73952], rax
	call r13
	mov qword ptr [rsp + 32], rax
	mov qword ptr [rbx + 73960], rax
	mov eax, r14d
	mov qword ptr [rsp + 56], r12
	imul eax, r15d
	mov r12d, eax
	shr r12d
	add r12, rax
	mov rdi, r12
	call r13
	mov rdi, r12
	mov dword ptr [rsp + 28], r15d
	mov r15, rax
	mov qword ptr [rbx + 73992], rax
	call r13
	mov rdi, r12
	mov r13, rax
	mov qword ptr [rbx + 74016], rax
	call qword ptr [rip + malloc_ptr]
	mov rdi, r12
	mov dword ptr [rsp + 24], r14d
	mov r14, rax
	mov qword ptr [rbx + 74040], rax
	call qword ptr [rip + malloc_ptr]
	vmovq xmm0, r15
	vmovq xmm1, r13
	vmovq xmm2, rax
	vmovq xmm3, qword ptr [rsp + 32]
	mov rcx, qword ptr [rsp + 56]
	mov qword ptr [rbx + 74064], rax
	lea rdi, [rbx + 41184]
	lea rdx, [rip + aS]
	mov esi, 8192
	xor eax, eax
	vpunpcklqdq xmm0, xmm0, xmm1
	vmovq xmm1, r14
	vpunpcklqdq xmm1, xmm1, xmm2
	vmovq xmm2, qword ptr [rsp + 48]
	vinserti128 ymm0, ymm0, xmm1, 1
	vmovq xmm1, qword ptr [rsp + 64]
	vpunpcklqdq xmm1, xmm1, xmm2
	vmovq xmm2, qword ptr [rsp + 40]
	vpunpcklqdq xmm2, xmm2, xmm3
	vinserti128 ymm1, ymm1, xmm2, 1
	vpxor xmm2, xmm2, xmm2
	vpcmpeqq ymm0, ymm0, ymm2
	vpcmpeqq ymm1, ymm1, ymm2
	vpackssdw ymm0, ymm1, ymm0
	vmovdqa ymmword ptr [rsp + 64], ymm0
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov eax, dword ptr [rsp + 28]
	lea r14, [rsp + 16]
	mov rdi, r14
	mov dword ptr [rbx + 48], eax
	mov eax, dword ptr [rsp + 24]
	mov dword ptr [rbx + 52], eax
	mov dword ptr [rbx + 160], 4294967295
	call qword ptr [rip + pthread_attr_init_ptr]
	mov esi, 1048576
	mov rdi, r14
	call qword ptr [rip + pthread_attr_setstacksize_ptr]
	vmovaps ymm0, ymmword ptr [rsp + 64]
	vtestps ymm0, ymm0
	jne .L6df79
	lea rdx, [rip + run_stream_fetch_thread]
	lea rsi, [rsp + 16]
	mov rdi, rbx
	mov rcx, rbx
	vzeroupper
	call qword ptr [rip + pthread_create_ptr]
	test eax, eax
	jne .L6df79
	mov rdi, rbx
	lea rdx, [rip + run_stream_decode_thread]
	lea rsi, [rsp + 16]
	mov rcx, rbx
	add rdi, 8
	call qword ptr [rip + pthread_create_ptr]
	test eax, eax
	je .L6dfb3
	mov dword ptr [rbx + 16], 1
	xor esi, esi
	mov rdi, qword ptr [rbx]
	call qword ptr [rip + pthread_join_ptr]
.L6df79:
	lea rdi, [rsp + 16]
	vzeroupper
	call qword ptr [rip + pthread_attr_destroy_ptr]
	lea rdi, [rip + aDiagTsStartThr]
	xor esi, esi
	xor eax, eax
	call log_tv_message
	mov rdi, rbx
	call free_stream_player
.L6df9f:
	xor ebx, ebx
.L6dfa1:
	mov rax, rbx
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L6dfb3:
	lea rdi, [rsp + 16]
	call qword ptr [rip + pthread_attr_destroy_ptr]
	lea rdi, [rip + aDiagTsStartThr]
	mov esi, 1
	xor eax, eax
	call log_tv_message
	jmp .L6dfa1
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size start_video_stream, . - start_video_stream
.endif

// Writes the player status block to the menu when it changes.
.ifndef FROM_C_publish_television_state
	.section .text.publish_television_state,"ax",@progbits
	.globl publish_television_state
	.type publish_television_state,@function
publish_television_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	cmp dword ptr [rip + tv_publish_state], 0
	je .L6e106
	lea rbx, [rip + tv_status_block_a]
	lea rsi, [rip + tv_published_block_a]
	mov edx, 188
	mov rdi, rbx
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L6e106
	mov r14, qword ptr [rip + tv_channel_mark_address]
	test r14, r14
	je .L6e106
	add r14, 4096
	mov r12d, 188
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L6e040:
	mov eax, r14d
	mov r15d, 4096
	and eax, 4095
	sub r15d, eax
	cmp r15d, r12d
	cmovae r15d, r12d
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L6e080
	mov rdi, r14
	mov rsi, rbx
	mov edx, r15d
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	je .L6e098
	jmp .L6e106
	nop dword ptr [rax]
.L6e080:
	mov edi, dword ptr [rip + pid]
	mov rsi, r14
	mov rdx, rbx
	mov ecx, r15d
	call write_game_memory
	test eax, eax
	jne .L6e106
.L6e098:
	mov eax, r15d
	add r14, rax
	add rbx, rax
	sub r12d, r15d
	jne .L6e040
	vmovups ymm0, ymmword ptr [rip + television_data_35e71c8]
	vmovups ymmword ptr [rip + television_data_35e7284], ymm0
	vmovups ymm0, ymmword ptr [rip + tv_status_block_e]
	vmovups ymmword ptr [rip + tv_published_block_e], ymm0
	vmovups ymm0, ymmword ptr [rip + tv_status_block_d]
	vmovups ymmword ptr [rip + television_block_35e7248], ymm0
	vmovups ymm0, ymmword ptr [rip + tv_status_block_c]
	vmovups ymmword ptr [rip + tv_published_block_c], ymm0
	vmovups ymm0, ymmword ptr [rip + tv_status_block_b]
	vmovups ymmword ptr [rip + tv_published_block_b], ymm0
	vmovups ymm0, ymmword ptr [rip + tv_status_block_a]
	vmovups ymmword ptr [rip + tv_published_block_a], ymm0
.L6e106:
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
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size publish_television_state, . - publish_television_state
.endif

// Frees the buffers of a stream player.
.ifndef FROM_C_free_stream_player
	.section .text.free_stream_player,"ax",@progbits
	.globl free_stream_player
	.type free_stream_player,@function
free_stream_player:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 73992]
	mov r14, qword ptr [rip + free_ptr]
	call r14
	mov rdi, qword ptr [rbx + 74016]
	call r14
	mov rdi, qword ptr [rbx + 74040]
	call r14
	mov rdi, qword ptr [rbx + 74064]
	call r14
	mov rdi, qword ptr [rbx + 73968]
	call r14
	mov rdi, qword ptr [rbx + 74096]
	call r14
	mov rdi, qword ptr [rbx + 73952]
	call r14
	mov rdi, qword ptr [rbx + 73960]
	call r14
	mov rdi, qword ptr [rbx + 74112]
	call r14
	mov rdi, qword ptr [rbx + 74136]
	call r14
	mov rdi, qword ptr [rbx + 74144]
	call r14
	mov rdi, rbx
	mov rax, r14
	pop rbx
	pop r14
	pop rbp
	jmp rax
	int3
	int3
	int3
	int3
	int3
	.size free_stream_player, . - free_stream_player
.endif

// Copies a trimmed UTF-8 title, dropping unwanted characters.
.ifndef FROM_C_copy_clean_title
	.section .text.copy_clean_title,"ax",@progbits
	.globl copy_clean_title
	.type copy_clean_title,@function
copy_clean_title:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	xor ebx, ebx
	test rcx, rcx
	je .L6e3eb
	.byte 0x0f,0x1f,0x40,0x00
.L6e1e0:
	cmp byte ptr [rdx + rcx - 1], 33
	jae .L6e1f1
	dec rcx
	jne .L6e1e0
	jmp .L6e3eb
.L6e1f1:
	xor ebx, ebx
	xor r14d, r14d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6e200:
	cmp byte ptr [rdx + r14], 32
	ja .L6e214
	inc r14
	cmp rcx, r14
	jne .L6e200
	jmp .L6e3eb
.L6e214:
	cmp r14, rcx
	jae .L6e3e4
	xor eax, eax
	mov qword ptr [rbp - 56], rdi
	mov qword ptr [rbp - 48], rsi
	jmp .L6e249
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L6e230:
	mov byte ptr [rdi + rax], 63
.L6e234:
	inc rax
	mov rbx, rax
.L6e23a:
	add r14, r12
	mov rax, rbx
	cmp r14, rcx
	jae .L6e3eb
.L6e249:
	movzx r10d, byte ptr [rdx + r14]
	lea r8, [rdx + r14]
	test r10b, r10b
	js .L6e2a0
	cmp r14, rcx
	mov r9d, 1
.L6e260:
	setb r11b
.L6e264:
	test r11b, r11b
	mov r12d, 1
	cmovne r12, r9
	lea rbx, [r12 + rax]
	cmp rbx, rsi
	jae .L6e3e8
	test r11b, r11b
	je .L6e230
	cmp r10b, 32
	setae r11b
	cmp r10d, 127
	setne r10b
	test r11b, r10b
	jne .L6e2c0
	mov byte ptr [rdi + rax], 32
	jmp .L6e234
	.byte 0x66,0x90
.L6e2a0:
	lea r9d, [r10 + 62]
	cmp r9b, 30
	jae .L6e2eb
	mov r9d, 2
	xor ebx, ebx
	xor r12d, r12d
	jmp .L6e320
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6e2c0:
	add rax, rdi
	mov r13, rdx
	mov rsi, r8
	mov rdx, r9
	mov r15, rcx
	mov rdi, rax
	call qword ptr [rip + memcpy_ptr]
	mov rsi, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 56]
	mov rdx, r13
	mov rcx, r15
	jmp .L6e23a
.L6e2eb:
	mov r9d, r10d
	and r9b, -16
	cmp r9b, -32
	jne .L6e305
	mov r9d, 3
	mov bl, 1
	xor r12d, r12d
	jmp .L6e320
.L6e305:
	lea r9d, [r10 + 16]
	xor ebx, ebx
	cmp r9b, 4
	ja .L6e3cf
	mov r9d, 4
	mov r12b, 1
	.byte 0x66,0x90
.L6e320:
	lea r11, [r9 + r14]
	cmp r11, rcx
	jbe .L6e32e
	xor r11d, r11d
	jmp .L6e359
.L6e32e:
	mov r13d, 2
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6e340:
	movzx r11d, byte ptr [r8 + r13 - 1]
	cmp r11b, -64
	setl r11b
	jge .L6e359
	cmp r13, r9
	lea r13, [r13 + 1]
	jb .L6e340
.L6e359:
	test bl, r11b
	je .L6e38b
	mov r9d, 3
	cmp r10d, 237
	je .L6e3c5
	mov r11b, 1
	cmp r10d, 224
	jne .L6e264
	cmp byte ptr [r8 + 1], -96
	setae r11b
	jmp .L6e264
.L6e38b:
	and r12b, r11b
	cmp r12b, 1
	jne .L6e264
	mov r9d, 4
	cmp r10d, 244
	je .L6e3da
	mov r11b, 1
	cmp r10d, 240
	jne .L6e264
	cmp byte ptr [r8 + 1], -112
	setae r11b
	jmp .L6e264
.L6e3c5:
	cmp byte ptr [r8 + 1], -96
	jmp .L6e260
.L6e3cf:
	xor r9d, r9d
	xor r11d, r11d
	jmp .L6e264
.L6e3da:
	cmp byte ptr [r8 + 1], -112
	jmp .L6e260
.L6e3e4:
	xor ebx, ebx
	jmp .L6e3eb
.L6e3e8:
	mov rbx, rax
.L6e3eb:
	mov byte ptr [rdi + rbx], 0
	mov rax, rbx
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
	.size copy_clean_title, . - copy_clean_title
.endif

// Lists video files or subfolders of a folder and sorts them.
.ifndef FROM_C_list_movie_folder
	.section .text.list_movie_folder,"ax",@progbits
	.globl list_movie_folder
	.type list_movie_folder,@function
list_movie_folder:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r15d, r9d
	mov ebx, r8d
	mov qword ptr [rbp - 64], rcx
	mov r12d, edx
	mov qword ptr [rbp - 88], rsi
	call qword ptr [rip + opendir_ptr]
	test rax, rax
	je .L6e640
	mov r13, rax
	mov dword ptr [rbp - 48], ebx
	cmp ebx, r15d
	jge .L6e60a
	xor eax, eax
	test r12d, r12d
	mov ebx, dword ptr [rbp - 48]
	mov dword ptr [rbp - 52], r15d
	mov dword ptr [rbp - 44], r12d
	mov qword ptr [rbp - 72], r13
	sete al
	shl eax, 6
	add rax, 64
	mov qword ptr [rbp - 96], rax
	jmp .L6e498
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6e480:
	mov r15d, dword ptr [rbp - 52]
	mov r12d, dword ptr [rbp - 44]
	mov r13, qword ptr [rbp - 72]
	mov ebx, dword ptr [rbp - 56]
.L6e48f:
	cmp ebx, r15d
	jge .L6e60a
.L6e498:
	mov rdi, r13
	call qword ptr [rip + readdir_ptr]
	test rax, rax
	je .L6e60a
	mov r14, rax
	xor eax, eax
	cmp byte ptr [r14 + 6], 4
	sete al
	cmp r12d, eax
	jne .L6e48f
	mov dword ptr [rbp - 56], ebx
	lea rbx, [r14 + 8]
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	mov rdi, rbx
	mov esi, 46
	mov r12, rax
	call qword ptr [rip + strrchr_ptr]
	test r12, r12
	je .L6e480
	movzx r13d, byte ptr [rbx]
	cmp r13b, 46
	je .L6e480
	cmp r12, qword ptr [rbp - 96]
	jae .L6e480
	cmp dword ptr [rbp - 44], 0
	je .L6e589
.L6e4fc:
	test r13b, r13b
	je .L6e545
	add r14, 9
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6e510:
	cmp r13b, 32
	jb .L6e480
	movsx esi, r13b
	mov edx, 10
	lea rdi, [rip + text_aafbc2]
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	jne .L6e480
	movzx r13d, byte ptr [r14]
	inc r14
	test r13b, r13b
	jne .L6e510
.L6e545:
	mov r9d, dword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 88]
	mov esi, 200
	lea rdx, [rip + aSS_3]
	mov r8, rbx
	movsxd rax, r9d
	inc r9d
	imul rdi, rax, 200
	add rdi, qword ptr [rbp - 64]
	xor eax, eax
	mov ebx, r9d
	call qword ptr [rip + snprintf_ptr]
	mov r15d, dword ptr [rbp - 52]
	mov r12d, dword ptr [rbp - 44]
	mov r13, qword ptr [rbp - 72]
	jmp .L6e48f
.L6e589:
	mov r15, rax
	test rax, rax
	je .L6e480
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	lea rcx, [rax - 6]
	cmp rcx, -3
	jb .L6e480
	mov rcx, rax
	xor edx, edx
	inc rcx
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6e5c0:
	movzx esi, byte ptr [r15 + rdx]
	lea edi, [rsi - 65]
	lea r8d, [rsi + 32]
	cmp dil, 26
	movzx edi, r8b
	cmovae edi, esi
	mov byte ptr [rbp + rdx - 80], dil
	inc rdx
	cmp rcx, rdx
	jne .L6e5c0
	lea rdi, [rip + aMp4M4vMovMkvWe]
	lea rsi, [rbp - 80]
	mov word ptr [rbp + rax - 80], 46
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	jne .L6e4fc
	jmp .L6e480
.L6e60a:
	mov rdi, r13
	call qword ptr [rip + closedir_ptr]
	mov ecx, dword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 64]
	mov edx, ebx
	movsxd rax, ecx
	sub edx, ecx
	lea rcx, [rip + strcmp]
	imul rax, rax, 200
	movsxd rsi, edx
	mov edx, 200
	add rdi, rax
	call qword ptr [rip + qsort_ptr]
.L6e640:
	mov eax, ebx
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
	int3
	int3
	int3
	int3
	int3
	.size list_movie_folder, . - list_movie_folder
.endif

// Writes the resume position of each movie to the .resume file.
.ifndef FROM_C_save_movie_resume_positions
	.section .text.save_movie_resume_positions,"ax",@progbits
	.globl save_movie_resume_positions
	.type save_movie_resume_positions,@function
save_movie_resume_positions:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1048
	mov r15, qword ptr [rip + snprintf_ptr]
	lea rbx, [rbp - 560]
	lea rdx, [rip + aSResume]
	lea rcx, [rip + aDataLeonidaMod_8]
	mov esi, 512
	xor eax, eax
	mov rdi, rbx
	call r15
	lea r14, [rbp - 1088]
	lea rdx, [rip + aSTmp]
	mov esi, 520
	mov rcx, rbx
	xor eax, eax
	mov rdi, r14
	call r15
	lea rsi, [rip + aW]
	mov rdi, r14
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L6e768
	mov rbx, rax
	mov eax, dword ptr [rip + tv_current_entry_info]
	test eax, eax
	je .L6e73d
	mov rcx, qword ptr [rip + tv_resume_positions]
	mov r15, qword ptr [rip + fprintf_ptr]
	lea r14, [rip + aDS_0]
	xor r12d, r12d
	xor r13d, r13d
	jmp .L6e711
	.byte 0x66,0x90
.L6e700:
	inc r13
	mov edx, eax
	add r12, 200
	cmp r13, rdx
	jae .L6e73d
.L6e711:
	mov edx, dword ptr [rcx + 4*r13]
	test edx, edx
	jle .L6e700
	mov rcx, qword ptr [rip + tv_entry_paths]
	mov rdi, rbx
	mov rsi, r14
	xor eax, eax
	add rcx, r12
	call r15
	mov rcx, qword ptr [rip + tv_resume_positions]
	mov eax, dword ptr [rip + tv_current_entry_info]
	jmp .L6e700
.L6e73d:
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
	test eax, eax
	jne .L6e75e
	lea rdi, [rbp - 1088]
	lea rsi, [rbp - 560]
	call qword ptr [rip + rename_ptr]
.L6e75e:
	mov dword ptr [rip + is_tv_playback_stopped], 0
.L6e768:
	add rsp, 1048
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
	.size save_movie_resume_positions, . - save_movie_resume_positions
.endif

// Saves the old position and starts playing the chosen movie.
.ifndef FROM_C_start_movie_entry
	.section .text.start_movie_entry,"ax",@progbits
	.globl start_movie_entry
	.type start_movie_entry,@function
start_movie_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r12, rsi
	movsxd rsi, dword ptr [rip + television_data_35e7388]
	mov r13, rcx
	mov r15d, edx
	mov ebx, edi
	test rsi, rsi
	js .L6e845
	movabs rax, 2361183241434822607
	mov rdi, qword ptr [rip + tv_resume_positions]
	movsxd r8, dword ptr [rip + tv_first_entry_index]
	imul qword ptr [rip + tv_position_ms]
	mov rcx, rdx
	mov rax, rdx
	mov rdx, qword ptr [rip + tv_video_stream]
	shr rax, 63
	sar rcx, 7
	add rcx, rax
	test rdx, rdx
	je .L6e81f
	cmp dword ptr [rdx + 28], 0
	je .L6e81f
	movabs rax, 4835703278458516699
	imul qword ptr [rdx + 144]
	mov rax, rdx
	sar rdx, 18
	shr rax, 63
	add rdx, rax
	jmp .L6e821
.L6e81f:
	xor edx, edx
.L6e821:
	sub rsi, r8
	cmp ecx, 15
	jl .L6e83e
	test rdx, rdx
	je .L6e840
	mov eax, ecx
	add rdx, -60
	and eax, 2147483647
	cmp rax, rdx
	jle .L6e840
.L6e83e:
	xor ecx, ecx
.L6e840:
	cmp ecx, dword ptr [rdi + 4*rsi]
	jne .L6e850
.L6e845:
	cmp dword ptr [rip + is_tv_playback_stopped], 0
	jne .L6e85d
	jmp .L6e862
.L6e850:
	mov dword ptr [rdi + 4*rsi], ecx
	mov dword ptr [rip + is_tv_playback_stopped], 1
.L6e85d:
	call save_movie_resume_positions
.L6e862:
	mov r14, qword ptr [rip + tv_video_stream]
	test r14, r14
	je .L6e8e7
	mov qword ptr [rbp - 56], r12
	mov qword ptr [rbp - 48], r13
	mov dword ptr [r14 + 16], 1
	mov edi, dword ptr [r14 + 160]
	mov rax, qword ptr [rip + data_401a648]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L6e8a0
	call rax
.L6e8a0:
	mov qword ptr [rip + tv_video_stream], 0
	mov r13, qword ptr [rip + tv_video_decoder]
	test r13, r13
	je .L6e8d8
	mov rdi, qword ptr [r13]
	mov r12, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call r12
	mov rdi, qword ptr [r13 + 8]
	xor esi, esi
	call r12
	mov rdi, r13
	call free_stream_player
.L6e8d8:
	mov r13, qword ptr [rbp - 48]
	mov r12, qword ptr [rbp - 56]
	mov qword ptr [rip + tv_video_decoder], r14
.L6e8e7:
	mov dword ptr [rip + television_data_35e7154], ebx
	inc dword ptr [rip + tv_status_block_c]
	mov rax, r12
	movabs rcx, 2361183241434822607
	mov dword ptr [rip + tv_playback_flags], 0
	mov dword ptr [rip + has_tv_entry_started], 0
	mov qword ptr [rip + television_long_35e72f8], r13
	mov dword ptr [rip + television_data_35e7388], ebx
	mov qword ptr [rip + tv_play_requested_at], r13
	sar rax, 63
	andn rdx, rax, r12
	mov qword ptr [rip + tv_position_ms], rdx
	mov qword ptr [rip + tv_requested_start_ms], rdx
	mov qword ptr [rip + television_data_35e7390], 1
	mov dword ptr [rip + television_data_35e7398], 0
	test r15d, r15d
	jne .L6e98c
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rip + television_data_35e7138], 3
	mov byte ptr [rip + television_data_35e71a8], 0
	mov qword ptr [rip + television_data_35e719c], 0
	mov qword ptr [rip + television_data_35e7180], 0
	vmovups xmmword ptr [rip + television_data_35e7170], xmm0
.L6e98c:
	mov rax, qword ptr [rip + tv_channel_table]
	shr rdx, 3
	movsxd rsi, ebx
	lea rdi, [rip + aMoviesDSFromDS]
	mulx rcx, rcx, rcx
	shl rsi, 6
	lea rax, [rax + rsi + 2048]
	shr rcx, 4
	mov esi, ebx
	mov rdx, rax
	xor eax, eax
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp log_tv_message
	.size start_movie_entry, . - start_movie_entry
.endif

// Sets the stop flags of a stream player.
.ifndef FROM_C_request_stream_stop
	.section .text.request_stream_stop,"ax",@progbits
	.globl request_stream_stop
	.type request_stream_stop,@function
request_stream_stop:
	xor eax, eax
	mov dword ptr [rdi + 20], 1
	mov dword ptr [rdi + 73984], 1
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
	.size request_stream_stop, . - request_stream_stop
.endif

// Thread that opens a local movie file and decodes it.
.ifndef FROM_C_run_movie_file_thread
	.section .text.run_movie_file_thread,"ax",@progbits
	.globl run_movie_file_thread
	.type run_movie_file_thread,@function
run_movie_file_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 600
	lea r14, [rdi + 123336]
	lea r15, [rbp - 624]
	mov rbx, rdi
	lea rdx, [rip + aSS]
	lea rcx, [rip + aDataLeonidaMod_8]
	mov esi, 512
	xor eax, eax
	mov rdi, r15
	mov r8, r14
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r15
	xor esi, esi
	xor eax, eax
	call qword ptr [rip + open_ptr]
	mov dword ptr [rbx + 123320], eax
	test eax, eax
	js .L6eb0d
	lea rax, [rip + read_movie_file]
	lea rcx, [rip + is_playback_cancelled]
	mov qword ptr [rbp - 112], rbx
	lea rdi, [rip + store_video_format]
	mov qword ptr [rbp - 104], rax
	mov qword ptr [rbp - 96], rcx
	lea rcx, [rip + get_free_video_frame]
	mov qword ptr [rbp - 88], rdi
	lea rdi, [rip + submit_video_frame]
	mov qword ptr [rbp - 80], rcx
	lea rcx, [rip + get_audio_queue_space]
	mov qword ptr [rbp - 72], rdi
	lea rdi, [rip + write_audio_queue]
	mov qword ptr [rbp - 64], rcx
	lea rcx, [rip + seek_movie_file]
	mov qword ptr [rbp - 56], rdi
	lea rdi, [rbp - 112]
	mov qword ptr [rbp - 48], rcx
	mov rax, qword ptr [rbx + 123328]
	mov qword ptr [rbp - 40], rax
	mov qword ptr [rbp - 32], 0
	mov esi, dword ptr [rbx + 48]
	mov edx, dword ptr [rbx + 52]
	.byte 0x67,0xe8,0x84,0xff,0x0b,0x00
	mov dword ptr [rbx + 36], eax
	mov edi, dword ptr [rbx + 123320]
	call qword ptr [rip + close_ptr]
	mov edx, dword ptr [rbx + 36]
	test edx, edx
	je .L6eb25
	cmp edx, 6
	je .L6eb25
	cmp dword ptr [rbx + 28], 0
	lea rax, [rbx + 76]
	lea rcx, [rip + text_aa52dc]
	lea rdi, [rip + aMoviesSErrorDS]
	mov rsi, r14
	cmovne rcx, rax
	xor eax, eax
	call log_tv_message
	jmp .L6eb25
.L6eb0d:
	lea rdi, [rip + aMoviesSCannotO]
	mov rsi, r14
	xor eax, eax
	mov dword ptr [rbx + 36], 4
	call log_tv_message
.L6eb25:
	mov dword ptr [rbx + 24], 1
	xor eax, eax
	add rsp, 600
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size run_movie_file_thread, . - run_movie_file_thread
.endif

// Decoder callback that reads from the movie file.
.ifndef FROM_C_read_movie_file
	.section .text.read_movie_file,"ax",@progbits
	.globl read_movie_file
	.type read_movie_file,@function
read_movie_file:
	push rbp
	mov rbp, rsp
	mov edi, dword ptr [rdi + 123320]
	movsxd rdx, edx
	call qword ptr [rip + read_ptr]
	test rax, rax
	mov rcx, -1
	cmovs rax, rcx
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
	.size read_movie_file, . - read_movie_file
.endif

// Decoder callback that returns the cancel flag.
.ifndef FROM_C_is_playback_cancelled
	.section .text.is_playback_cancelled,"ax",@progbits
	.globl is_playback_cancelled
	.type is_playback_cancelled,@function
is_playback_cancelled:
	mov eax, dword ptr [rdi + 16]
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
	.size is_playback_cancelled, . - is_playback_cancelled
.endif

// Decoder callback that seeks in the movie file or returns its size.
.ifndef FROM_C_seek_movie_file
	.section .text.seek_movie_file,"ax",@progbits
	.globl seek_movie_file
	.type seek_movie_file,@function
seek_movie_file:
	mov edi, dword ptr [rdi + 123320]
	cmp edx, 65536
	jne .L6ed55
	push rbp
	mov rbp, rsp
	sub rsp, 128
	lea rsi, [rbp - 120]
	call qword ptr [rip + fstat_ptr]
	neg eax
	sbb rax, rax
	or rax, qword ptr [rbp - 48]
	add rsp, 128
	pop rbp
	ret
.L6ed55:
	jmp qword ptr [rip + lseek_ptr]
	int3
	int3
	int3
	int3
	int3
	.size seek_movie_file, . - seek_movie_file
.endif

// Thread that downloads a channel's playlist and segments into the buffers.
.ifndef FROM_C_run_stream_fetch_thread
	.section .text.run_stream_fetch_thread,"ax",@progbits
	.globl run_stream_fetch_thread
	.type run_stream_fetch_thread,@function
run_stream_fetch_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 16552
	mov rbx, rdi
	lea rdi, [rip + aDiagFetchThrea]
	xor eax, eax
	xor r12d, r12d
	call log_tv_message
	lea r14, [rbx + 16]
	lea rdi, [rbx + 160]
	lea rsi, [rbx + 41184]
	lea rdx, [rbx + 49376]
	lea rcx, [rbp - 172]
	mov r8, r14
	call open_http_request
	mov r13d, dword ptr [rbp - 172]
	mov r15d, eax
	mov esi, eax
	lea rdi, [rip + aDiagFirstOpenD]
	xor eax, eax
	mov edx, r13d
	call log_tv_message
	test r15d, r15d
	je .L6ee0c
	mov dword ptr [rbx + 40], r13d
.L6edd6:
	mov dword ptr [rbx + 32], r15d
	mov dword ptr [rbx + 74128], 1
	mov dword ptr [rbx + 73984], 1
	mov dword ptr [rbx + 20], 1
	xor eax, eax
	add rsp, 16552
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L6ee0c:
	lea rax, [rbx + 49376]
	mov qword ptr [rbp - 144], r14
	mov qword ptr [rbp - 120], rax
	.byte 0x66,0x90
.L6ee20:
	mov rsi, qword ptr [rbx + 73952]
	cmp dword ptr [rbx + 160], 0
	js .L6ee7a
	mov edi, dword ptr [rbx + 160]
	mov edx, r12d
	mov eax, r12d
	xor edx, 524287
	add rsi, rax
	call qword ptr [rip + data_401a640]
	inc dword ptr [rbx + 168]
	mov r13d, eax
	mov dword ptr [rbx + 176], eax
	test eax, eax
	jle .L6ee71
	add dword ptr [rbx + 172], r13d
	add r12d, r13d
	cmp r12d, 2048
	jb .L6ee20
.L6ee71:
	mov rsi, qword ptr [rbx + 73952]
	jmp .L6ee90
.L6ee7a:
	inc dword ptr [rbx + 168]
	mov dword ptr [rbx + 176], 4294967295
	mov r13d, 4294967295
.L6ee90:
	mov r14d, r12d
	mov byte ptr [rsi + r14], 0
	mov r15, qword ptr [rbx + 73952]
	cmp byte ptr [r15], -17
	jne .L6eebc
	cmp byte ptr [r15 + 1], -69
	jne .L6eebc
	xor eax, eax
	cmp byte ptr [r15 + 2], -65
	sete al
	lea rax, [rax + 2*rax]
	jmp .L6eebe
.L6eebc:
	xor eax, eax
.L6eebe:
	lea rdi, [rax + r15 - 1]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6eed0:
	movzx eax, byte ptr [rdi + 1]
	inc rdi
	dec al
	cmp al, 32
	jb .L6eed0
	lea rsi, [rip + aExtm3u]
	mov edx, 7
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .L6f0fc
	mov eax, 4294967295
	xor ecx, ecx
	jmp .L6ef0c
.L6ef00:
	inc rcx
	cmp rcx, 188
	je .L6ef47
.L6ef0c:
	lea rdx, [rcx + 564]
	cmp rdx, r14
	jae .L6ef47
	test eax, eax
	jns .L6ef47
	cmp byte ptr [r15 + rcx], 71
	jne .L6ef00
	cmp byte ptr [r15 + rcx + 188], 71
	jne .L6ef00
	cmp byte ptr [r15 + rcx + 376], 71
	jne .L6ef00
	cmp byte ptr [r15 + rcx + 564], 71
	cmove eax, ecx
	jmp .L6ef00
.L6ef47:
	test eax, eax
	js .L6f1c9
	mov dword ptr [rbx + 44], 2
	test r12d, r12d
	je .L6efe9
	mov rax, qword ptr [rbx + 73968]
	mov qword ptr [rbp - 48], rax
	jmp .L6ef80
	.byte 0x0f,0x1f,0x40,0x00
.L6ef70:
	mov edi, 5000
	call qword ptr [rip + usleep_ptr]
	test r12d, r12d
	je .L6efe9
.L6ef80:
	mov eax, dword ptr [rbx + 73980]
	mov ecx, dword ptr [rbx + 73976]
	mov edi, dword ptr [rbx + 73980]
	sub ecx, eax
	add ecx, 4194304
	cmp r12d, ecx
	mov eax, ecx
	cmovb eax, r12d
	cmp dword ptr [rbx + 16], 0
	jne .L6f17f
	test ecx, ecx
	je .L6ef70
	and edi, 4194303
	mov r14d, 4194304
	mov rsi, r15
	sub r14d, edi
	cmp eax, r14d
	cmovb r14d, eax
	add rdi, qword ptr [rbp - 48]
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	add dword ptr [rbx + 73980], r14d
	add r15, r14
	sub r12d, r14d
	test r12d, r12d
	jne .L6ef80
.L6efe9:
	lea r14, [rbx + 160]
	cmp dword ptr [r14], 0
	js .L6f0e1
	lea r15, [rbp - 16576]
.L6f001:
	mov edi, dword ptr [rbx + 160]
	mov edx, 16384
	mov rsi, r15
	call qword ptr [rip + data_401a640]
	inc dword ptr [rbx + 168]
	mov r13d, eax
	mov dword ptr [rbx + 176], eax
	test eax, eax
	jle .L6f186
	add dword ptr [rbx + 172], r13d
	mov r12d, r13d
	mov rax, qword ptr [rbx + 73968]
	mov qword ptr [rbp - 48], rax
	jmp .L6f088
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6f050:
	and edi, 4194303
	mov r14d, 4194304
	mov rsi, r15
	sub r14d, edi
	cmp eax, r14d
	cmovb r14d, eax
	add rdi, qword ptr [rbp - 48]
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	add dword ptr [rbx + 73980], r14d
	add r15, r14
	sub r12d, r14d
	test r12d, r12d
	je .L6f0c9
.L6f088:
	mov eax, dword ptr [rbx + 73980]
	mov ecx, dword ptr [rbx + 73976]
	mov edi, dword ptr [rbx + 73980]
	sub ecx, eax
	add ecx, 4194304
	cmp r12d, ecx
	mov eax, ecx
	cmovb eax, r12d
	cmp dword ptr [rbx + 16], 0
	jne .L6f17f
	test ecx, ecx
	jne .L6f050
	mov edi, 5000
	call qword ptr [rip + usleep_ptr]
	test r12d, r12d
	jne .L6f088
.L6f0c9:
	lea r14, [rbx + 160]
	lea r15, [rbp - 16576]
	cmp dword ptr [r14], 0
	jns .L6f001
.L6f0e1:
	inc dword ptr [rbx + 168]
	mov r13d, 4294967295
	mov dword ptr [rbx + 176], 4294967295
	jmp .L6f186
.L6f0fc:
	test r13d, r13d
	mov dword ptr [rbx + 44], 1
	setle al
	cmp r12d, 524287
	setae cl
	or cl, al
	jne .L6f23e
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L6f120:
	mov r15, qword ptr [rbx + 73952]
	cmp dword ptr [rbx + 160], 0
	js .L6f22e
	mov edi, dword ptr [rbx + 160]
	mov eax, r12d
	mov edx, 524287
	add r15, rax
	sub edx, r12d
	mov rsi, r15
	call qword ptr [rip + data_401a640]
	inc dword ptr [rbx + 168]
	mov dword ptr [rbx + 176], eax
	test eax, eax
	jle .L6f173
	add dword ptr [rbx + 172], eax
	add r12d, eax
	cmp r12d, 524287
	jb .L6f120
.L6f173:
	mov r15, qword ptr [rbx + 73952]
	jmp .L6f23e
.L6f17f:
	lea r14, [rbx + 160]
.L6f186:
	mov edi, dword ptr [r14]
	mov dword ptr [r14], 4294967295
	lea r14, [rbx + 16]
	test edi, edi
	js .L6f1aa
	call qword ptr [rip + data_401a650]
	mov edi, dword ptr [rbx + 164]
	call qword ptr [rip + http_delete_connection]
.L6f1aa:
	not r13d
	mov r15d, 4294967196
	shr r13d, 31
	cmp dword ptr [r14], 0
	lea eax, [r13 + 4*r13 + 1]
	cmove r15d, eax
	jmp .L6edd6
.L6f1c9:
	lea rax, [rbx + 160]
	mov edi, dword ptr [rax]
	mov dword ptr [rax], 4294967295
	test edi, edi
	js .L6f1f5
	call qword ptr [rip + data_401a650]
	mov edi, dword ptr [rbx + 164]
	call qword ptr [rip + http_delete_connection]
	mov r15, qword ptr [rbx + 73952]
.L6f1f5:
	lea rsi, [rip + aMpd_0]
	mov rdi, r15
	call qword ptr [rip + strstr_ptr]
	mov ecx, 3
	test rax, rax
	jne .L6f219
	mov ecx, 4
	test r12d, r12d
	je .L6f21c
.L6f219:
	mov dword ptr [rbx + 44], ecx
.L6f21c:
	xor eax, eax
	test r12d, r12d
	setne al
	lea r15d, [rax + 2*rax + 1]
	jmp .L6edd6
.L6f22e:
	inc dword ptr [rbx + 168]
	mov dword ptr [rbx + 176], 4294967295
.L6f23e:
	mov eax, r12d
	lea rcx, [rbx + 160]
	mov byte ptr [r15 + rax], 0
	mov edi, dword ptr [rcx]
	mov dword ptr [rcx], 4294967295
	test edi, edi
	js .L6f26b
	call qword ptr [rip + data_401a650]
	mov edi, dword ptr [rbx + 164]
	call qword ptr [rip + http_delete_connection]
.L6f26b:
	mov r14, qword ptr [rbx + 73960]
	lea rsi, [rbp - 16576]
	mov edi, 4
	mov qword ptr [rbp - 88], 0
	mov qword ptr [rbp - 168], 0
	call qword ptr [rip + clock_gettime_ptr]
	imul rax, qword ptr [rbp - 16576], 1000000
	mov rdx, qword ptr [rbp - 16568]
	lea r13, [rbx + 74152]
	mov esi, 8192
	lea rcx, [rbx + 41184]
	mov rdi, r13
	shr rdx, 3
	mov qword ptr [rbp - 136], rax
	movabs rax, 2361183241434822607
	mulx r15, r15, rax
	lea rdx, [rip + aS]
	xor eax, eax
	mov dword ptr [rbp - 180], 0
	mov dword ptr [rbp - 176], 0
	call qword ptr [rip + snprintf_ptr]
	mov rdi, qword ptr [rbx + 73952]
	mov rsi, r14
	call parse_hls_playlist
	lea r12, [rbx + 16]
	test eax, eax
	je .L6f31e
.L6f313:
	mov r15d, 4
	jmp .L6edd6
.L6f31e:
	cmp dword ptr [r14], 0
	mov qword ptr [rbp - 48], r14
	je .L6f433
	mov eax, dword ptr [r14 + 98352]
	mov qword ptr [rbp - 72], rax
	test rax, rax
	je .L6f313
	mov eax, dword ptr [rbx + 52]
	mov qword ptr [rbp - 80], r15
	lea r15, [r14 + 98360]
	xor r12d, r12d
	mov qword ptr [rbp - 112], r13
	mov dword ptr [rbp - 56], 0
	mov qword ptr [rbp - 160], rbx
	mov qword ptr [rbp - 152], r15
	mov dword ptr [rbp - 104], eax
	mov eax, dword ptr [r14 + 98356]
	mov r14, qword ptr [rbp - 72]
	mov qword ptr [rbp - 128], rax
	lea rax, [8*rax]
	lea rax, [rax + 2*rax]
	mov qword ptr [rbp - 64], rax
	jmp .L6f3a5
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L6f390:
	xor eax, eax
	cmp byte ptr [r13 + 24], 0
	sete al
	or dword ptr [rbp - 56], eax
.L6f39d:
	inc r12
	cmp r12, r14
	je .L6f416
.L6f3a5:
	mov rax, r12
	shl rax, 5
	cmp qword ptr [rbp - 128], 0
	lea r13, [r15 + rax]
	mov byte ptr [r15 + rax + 25], 0
	je .L6f390
	mov r14, qword ptr [r13 + 8]
	xor ebx, ebx
	xor r15d, r15d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6f3d0:
	cmp byte ptr [r14], 0
	je .L6f401
	mov rax, qword ptr [rbp - 48]
	mov rsi, r14
	mov rdi, qword ptr [rax + rbx + 99384]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	sete al
	add rbx, 24
	or r15b, al
	mov byte ptr [r13 + 25], r15b
	cmp qword ptr [rbp - 64], rbx
	jne .L6f3d0
.L6f401:
	mov r14, qword ptr [rbp - 72]
	test r15b, r15b
	mov r15, qword ptr [rbp - 152]
	jne .L6f39d
	jmp .L6f390
.L6f416:
	cmp r14d, 4
	jae .L6fcc0
	mov r8, qword ptr [rbp - 48]
	mov r12d, dword ptr [rbp - 104]
	xor eax, eax
	xor ecx, ecx
	xor edx, edx
	jmp .L70194
.L6f433:
	mov qword ptr [rbp - 80], r15
	mov qword ptr [rbp - 112], r13
.L6f43b:
	mov qword ptr [rbp - 64], 0
.L6f443:
	mov rcx, qword ptr [rbp - 120]
	lea rdi, [rbx + 57568]
	lea rdx, [rip + aS]
	mov esi, 8192
	xor eax, eax
	xor r13d, r13d
	call qword ptr [rip + snprintf_ptr]
	mov rax, qword ptr [rbp - 48]
	mov r15d, 4
	cmp dword ptr [rax + 24], 0
	je .L6edd6
	mov rcx, qword ptr [rbp - 80]
	lea rdx, [rax + 1560]
	mov r14b, 1
	lea rsi, [rax + 408]
	mov qword ptr [rbp - 72], 0
	mov qword ptr [rbp - 104], rdx
	lea rdx, [rax + 72]
	mov qword ptr [rbp - 152], rdx
	shr rcx, 4
	add rcx, qword ptr [rbp - 136]
	mov qword ptr [rbp - 136], rsi
	mov qword ptr [rbp - 80], rcx
.L6f4bb:
	cmp dword ptr [rax + 8], 0
	jne .L70487
	cmp dword ptr [rax + 16], 0
	jne .L70490
	mov r15, qword ptr [rbp - 64]
	mov qword ptr [rbp - 56], r13
	movabs r13, 2361183241434822607
	test r15, r15
	je .L6f4fc
	cmp dword ptr [r15 + 8], 0
	jne .L70487
	cmp dword ptr [r15 + 16], 0
	jne .L704b8
.L6f4fc:
	mov edi, 4
	lea rsi, [rbp - 16576]
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 16568]
	mov rax, qword ptr [rbp - 16576]
	shr rdx, 3
	mov qword ptr [rbp - 128], rax
	mulx rax, rax, r13
	mov dword ptr [rbp - 96], 0
	mov dword ptr [rbp - 92], 0
	mov qword ptr [rbp - 160], rax
	test r14b, 1
	je .L6f5c2
	mov rax, qword ptr [rbp - 48]
	cmp dword ptr [rax + 4], 0
	jne .L6f55a
	mov esi, dword ptr [rax + 40]
	cmp esi, 4
	jae .L6f688
.L6f55a:
	xor esi, esi
.L6f55c:
	mov rdx, qword ptr [rbp - 48]
	mov r8, qword ptr [rdx + 32]
	lea r14, [rsi + r8]
	mov qword ptr [rbp - 88], r14
	test r15, r15
	je .L6f990
	mov rcx, r14
	mov eax, 0
	sub rcx, r8
	cmovae rax, rcx
	mov ecx, dword ptr [rdx + 40]
	cmp rax, rcx
	jae .L6f64d
	cmp r8, r14
	mov r9, r14
	cmovb r9, r8
	xor r10d, r10d
	lea rdx, [r9 + rcx]
	sub rdx, r14
	cmp rdx, 8
	jb .L6f92c
	cmp rdx, 32
	jae .L6f6b7
	xor edi, edi
	xor r10d, r10d
	jmp .L6f883
.L6f5c2:
	mov rcx, qword ptr [rbp - 48]
	mov r14, qword ptr [rbp - 88]
	mov rax, qword ptr [rcx + 32]
	cmp r14, rax
	jae .L6f5ef
	cmp dword ptr [rcx + 4], 0
	jne .L6f5e7
	mov r14d, dword ptr [rcx + 40]
	cmp r14d, 4
	jae .L6f690
.L6f5e7:
	xor r14d, r14d
.L6f5ea:
	add r14, rax
	jmp .L6f60f
.L6f5ef:
	mov ecx, dword ptr [rcx + 40]
	lea rdx, [rax + rcx]
	cmp r14, rdx
	jbe .L6f60f
	mov rdx, qword ptr [rbp - 72]
	cmp edx, 2
	jge .L6f699
	inc edx
	mov rax, rdx
	jmp .L6f611
.L6f60f:
	xor eax, eax
.L6f611:
	mov qword ptr [rbp - 72], rax
	mov qword ptr [rbp - 88], r14
	test r15, r15
	je .L6f990
	mov rax, qword ptr [rbp - 168]
	mov rcx, qword ptr [r15 + 32]
	cmp rax, rcx
	jae .L6f656
	cmp dword ptr [r15 + 4], 0
	jne .L6f646
	mov eax, dword ptr [r15 + 40]
	cmp eax, 4
	jae .L6fc8a
.L6f646:
	xor eax, eax
.L6f648:
	add rax, rcx
	jmp .L6f67b
.L6f64d:
	mov eax, dword ptr [r15 + 40]
	jmp .L6f983
.L6f656:
	mov edx, dword ptr [r15 + 40]
	lea rsi, [rcx + rdx]
	cmp rax, rsi
	jbe .L6f67b
	mov rsi, qword ptr [rbp - 56]
	cmp esi, 2
	jge .L6fc92
	inc esi
	mov qword ptr [rbp - 56], rsi
	jmp .L6f989
.L6f67b:
	mov qword ptr [rbp - 56], 0
	jmp .L6f989
.L6f688:
	add esi, -3
	jmp .L6f55c
.L6f690:
	add r14d, -3
	jmp .L6f5ea
.L6f699:
	mov rdx, qword ptr [rbp - 48]
	xor esi, esi
	lea r14d, [rcx - 3]
	cmp dword ptr [rdx + 4], 0
	cmovne r14, rsi
	cmp ecx, 4
	cmovb r14, rsi
	jmp .L6f5ea
.L6f6b7:
	lea r10, [rax + 2*rax]
	mov rdi, rdx
	vpxor xmm0, xmm0, xmm0
	vpxor xmm1, xmm1, xmm1
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	shl r10, 4
	add r10, qword ptr [rbp - 104]
	and rdi, -32
	mov r11, rdi
.L6f6dd:
	vmovd xmm4, dword ptr [r10 - 1296]
	vmovd xmm5, dword ptr [r10 - 1488]
	vpinsrd xmm4, xmm4, dword ptr [r10 - 1248], 1
	vpinsrd xmm5, xmm5, dword ptr [r10 - 1440], 1
	vpinsrd xmm4, xmm4, dword ptr [r10 - 1200], 2
	vpinsrd xmm5, xmm5, dword ptr [r10 - 1392], 2
	vpinsrd xmm4, xmm4, dword ptr [r10 - 1152], 3
	vpinsrd xmm5, xmm5, dword ptr [r10 - 1344], 3
	vinserti128 ymm4, ymm5, xmm4, 1
	vmovd xmm5, dword ptr [r10 - 1104]
	vpaddd ymm0, ymm4, ymm0
	vmovd xmm4, dword ptr [r10 - 912]
	vpinsrd xmm5, xmm5, dword ptr [r10 - 1056], 1
	vpinsrd xmm4, xmm4, dword ptr [r10 - 864], 1
	vpinsrd xmm5, xmm5, dword ptr [r10 - 1008], 2
	vpinsrd xmm4, xmm4, dword ptr [r10 - 816], 2
	vpinsrd xmm5, xmm5, dword ptr [r10 - 960], 3
	vpinsrd xmm4, xmm4, dword ptr [r10 - 768], 3
	vinserti128 ymm4, ymm5, xmm4, 1
	vmovd xmm5, dword ptr [r10 - 720]
	vpaddd ymm1, ymm4, ymm1
	vmovd xmm4, dword ptr [r10 - 528]
	vpinsrd xmm5, xmm5, dword ptr [r10 - 672], 1
	vpinsrd xmm4, xmm4, dword ptr [r10 - 480], 1
	vpinsrd xmm5, xmm5, dword ptr [r10 - 624], 2
	vpinsrd xmm4, xmm4, dword ptr [r10 - 432], 2
	vpinsrd xmm5, xmm5, dword ptr [r10 - 576], 3
	vpinsrd xmm4, xmm4, dword ptr [r10 - 384], 3
	vinserti128 ymm4, ymm5, xmm4, 1
	vmovd xmm5, dword ptr [r10 - 336]
	vpaddd ymm2, ymm4, ymm2
	vmovd xmm4, dword ptr [r10 - 144]
	vpinsrd xmm5, xmm5, dword ptr [r10 - 288], 1
	vpinsrd xmm4, xmm4, dword ptr [r10 - 96], 1
	vpinsrd xmm5, xmm5, dword ptr [r10 - 240], 2
	vpinsrd xmm4, xmm4, dword ptr [r10 - 48], 2
	vpinsrd xmm5, xmm5, dword ptr [r10 - 192], 3
	vpinsrd xmm4, xmm4, dword ptr [r10], 3
	add r10, 1536
	add r11, -32
	vinserti128 ymm4, ymm5, xmm4, 1
	vpaddd ymm3, ymm4, ymm3
	jne .L6f6dd
	vpaddd ymm0, ymm1, ymm0
	vpaddd ymm0, ymm2, ymm0
	vpaddd ymm0, ymm3, ymm0
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd r10d, xmm0
	cmp rdx, rdi
	je .L6f94a
	test dl, 24
	je .L6fcb8
.L6f883:
	add rsi, rdi
	mov r11, rdx
	vmovd xmm0, r10d
	add rsi, r8
	and r11, -8
	sub rsi, r9
	add rax, r11
	sub rdi, r11
	lea rsi, [rsi + 2*rsi]
	shl rsi, 4
	add rsi, qword ptr [rbp - 136]
.L6f8ad:
	vmovd xmm1, dword ptr [rsi - 144]
	vmovd xmm2, dword ptr [rsi - 336]
	vpinsrd xmm1, xmm1, dword ptr [rsi - 96], 1
	vpinsrd xmm2, xmm2, dword ptr [rsi - 288], 1
	vpinsrd xmm1, xmm1, dword ptr [rsi - 48], 2
	vpinsrd xmm2, xmm2, dword ptr [rsi - 240], 2
	vpinsrd xmm1, xmm1, dword ptr [rsi], 3
	vpinsrd xmm2, xmm2, dword ptr [rsi - 192], 3
	add rsi, 384
	add rdi, 8
	vinserti128 ymm1, ymm2, xmm1, 1
	vpaddd ymm0, ymm1, ymm0
	jne .L6f8ad
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd r10d, xmm0
	cmp rdx, r11
	je .L6f94a
.L6f92c:
	lea rdx, [rax + 2*rax]
	shl rdx, 4
	add rdx, qword ptr [rbp - 152]
.L6f93b:
	add r10d, dword ptr [rdx]
	inc rax
	add rdx, 48
	cmp rax, rcx
	jb .L6f93b
.L6f94a:
	mov eax, dword ptr [r15 + 40]
	test rax, rax
	sete cl
	test r10d, r10d
	sete dl
	or dl, cl
	jne .L6f983
	mov rcx, rax
	shl rcx, 4
	lea rdx, [rcx + 2*rcx]
	xor ecx, ecx
	mov rsi, rdx
.L6f96e:
	dec eax
	sub rsi, 48
	je .L6f983
	add ecx, dword ptr [r15 + rdx + 24]
	mov rdx, rsi
	cmp ecx, r10d
	jb .L6f96e
.L6f983:
	mov eax, eax
	add rax, qword ptr [r15 + 32]
.L6f989:
	mov qword ptr [rbp - 168], rax
.L6f990:
	cmp r14, -1
	jne .L6f9b0
	xor eax, eax
	xor r14d, r14d
	jmp .L6fa4e
.L6f9a0:
	mov rax, qword ptr [rbp - 88]
	cmp rax, r14
	mov r14, rax
	je .L6fa43
.L6f9b0:
	cmp dword ptr [r12], 0
	jne .L6fa43
	mov rsi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 120]
	lea rax, [rbp - 96]
	lea r9, [r14 + 1]
	mov rdi, rbx
	mov ecx, 1
	lea r8, [rbp - 88]
	mov qword ptr [rsp + 8], rax
	lea rax, [rbp - 180]
	mov qword ptr [rsp], rax
	vzeroupper
	call feed_separate_sound_segments
	test eax, eax
	jne .L6fcd9
	mov rsi, qword ptr [rbp - 64]
	test rsi, rsi
	je .L6f9a0
	lea rax, [rbp - 92]
	mov rdi, rbx
	lea rdx, [rbx + 90536]
	mov ecx, 2
	lea r8, [rbp - 168]
	mov r9, -1
	mov qword ptr [rsp + 8], rax
	lea rax, [rbp - 176]
	mov qword ptr [rsp], rax
	call feed_separate_sound_segments
	test eax, eax
	je .L6f9a0
	jmp .L6fcd9
.L6fa43:
	cmp dword ptr [rbp - 92], 0
	mov r14d, dword ptr [rbp - 96]
	setne al
.L6fa4e:
	test r14d, r14d
	jne .L6fa57
	test al, al
	je .L6fa92
.L6fa57:
	mov edi, 4
	lea rsi, [rbp - 16576]
	vzeroupper
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 16568]
	imul rax, qword ptr [rbp - 16576], 1000000
	shr rdx, 3
	mulx rcx, rcx, r13
	shr rcx, 4
	add rcx, rax
	mov qword ptr [rbp - 80], rcx
.L6fa92:
	cmp dword ptr [r12], 0
	mov r15d, 4294967196
	jne .L6edd6
	mov r13, qword ptr [rbp - 48]
	mov r15d, 6
	cmp dword ptr [r13 + 4], 0
	jne .L6edd6
	mov edi, 4
	lea rsi, [rbp - 16576]
	vzeroupper
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 16568]
	imul rcx, qword ptr [rbp - 16576], 1000000
	movabs rax, 2361183241434822607
	shr rdx, 3
	mulx rax, rax, rax
	sub rcx, qword ptr [rbp - 80]
	shr rax, 4
	add rcx, rax
	mov eax, dword ptr [r13 + 24]
	mov r13, qword ptr [rbp - 112]
	imul rdx, rax, 3000000
	add rdx, 30000000
	cmp rcx, rdx
	ja .L6edd6
	test r14d, r14d
	je .L6fb41
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx + 40]
	test ecx, ecx
	je .L6fb41
	mov rdx, qword ptr [rbp - 48]
	dec ecx
	lea rax, [rcx + 2*rcx]
	shl rax, 4
	mov r14d, dword ptr [rdx + rax + 72]
	jmp .L6fb53
.L6fb41:
	imul r14d, eax, 500
	test eax, eax
	mov eax, 2000
	cmove r14d, eax
.L6fb53:
	mov r12, qword ptr [rbp - 160]
	mov eax, 1000
	mov edi, 4
	lea rsi, [rbp - 16576]
	movabs r15, 2361183241434822607
	shr r12, 4
	cmp r14d, 1001
	cmovl r14d, eax
	mov eax, 10000
	cmp r14d, 10000
	cmovge r14d, eax
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 16568]
	mov rax, qword ptr [rbp - 16576]
	shr rdx, 3
	mulx rdx, rdx, r15
	sub rax, qword ptr [rbp - 128]
	shr rdx, 4
	sub rdx, r12
	imul rax, rax, 1000000
	add rdx, rax
	shr rdx, 3
	mulx rax, rax, r15
	mov r15, qword ptr [rip + usleep_ptr]
	mov r12, qword ptr [rbp - 144]
	shr rax, 4
	sub r14d, eax
	jle .L6fc03
	add r14d, 10
.L6fbea:
	cmp dword ptr [r12], 0
	jne .L6fc03
	mov edi, 10000
	call r15
	add r14d, -10
	cmp r14d, 10
	jg .L6fbea
.L6fc03:
	cmp dword ptr [r12], 0
	mov r15d, 4294967196
	jne .L6edd6
	mov r8, qword ptr [rbx + 73952]
	mov rdx, qword ptr [rbp - 120]
	mov r9, qword ptr [rbp - 48]
	mov rdi, rbx
	lea rsi, [rbx + 57568]
	mov rcx, r13
	call reload_hls_playlist
	test eax, eax
	jne .L6fcd9
	mov r9, qword ptr [rbp - 64]
	test r9, r9
	je .L6fc6a
	mov r8, qword ptr [rbx + 74136]
	lea rdx, [rbx + 90536]
	mov rdi, rbx
	lea rcx, [rbx + 82344]
	mov rsi, rdx
	call reload_hls_playlist
	test eax, eax
	jne .L6fcd9
.L6fc6a:
	mov rax, qword ptr [rbp - 48]
	xor r14d, r14d
	mov r13, qword ptr [rbp - 56]
	mov r15d, 4
	cmp dword ptr [rax + 24], 0
	jne .L6f4bb
	jmp .L6edd6
.L6fc8a:
	add eax, -3
	jmp .L6f648
.L6fc92:
	xor esi, esi
	cmp dword ptr [r15 + 4], 0
	lea eax, [rdx - 3]
	cmovne rax, rsi
	cmp edx, 4
	mov edx, 0
	cmovb rax, rsi
	mov qword ptr [rbp - 56], rdx
	add rax, rcx
	jmp .L6f989
.L6fcb8:
	add rax, rdi
	jmp .L6f92c
.L6fcc0:
	mov r8, qword ptr [rbp - 48]
	mov r12d, dword ptr [rbp - 104]
	cmp r14d, 32
	jae .L6fce1
	xor eax, eax
	xor ecx, ecx
	xor edx, edx
	jmp .L700c8
.L6fcd9:
	mov r15d, eax
	jmp .L6edd6
.L6fce1:
	vpbroadcastd ymm7, dword ptr [rip + int_aedf08]
	mov edx, r14d
	mov eax, r14d
	lea rcx, [r8 + 99376]
	vpxor xmm0, xmm0, xmm0
	xor esi, esi
	vpxor xmm5, xmm5, xmm5
	vpcmpeqd xmm6, xmm6, xmm6
	vpxor xmm8, xmm8, xmm8
	vpxor xmm9, xmm9, xmm9
	vpxor xmm10, xmm10, xmm10
	vpxor xmm1, xmm1, xmm1
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	vpxor xmm4, xmm4, xmm4
	shr edx, 5
	and eax, -32
	shl rdx, 10
.L6fd2e:
	movzx edi, word ptr [rcx + rsi - 994]
	vmovd xmm11, edi
	vpinsrw xmm11, xmm11, word ptr [rcx + rsi - 962], 1
	movzx edi, word ptr [rcx + rsi - 738]
	vpinsrw xmm11, xmm11, word ptr [rcx + rsi - 930], 2
	vmovd xmm12, edi
	vpinsrw xmm12, xmm12, word ptr [rcx + rsi - 706], 1
	movzx edi, word ptr [rcx + rsi - 482]
	vpinsrw xmm11, xmm11, word ptr [rcx + rsi - 898], 3
	vpinsrw xmm12, xmm12, word ptr [rcx + rsi - 674], 2
	vmovd xmm13, edi
	vpinsrw xmm13, xmm13, word ptr [rcx + rsi - 450], 1
	movzx edi, word ptr [rcx + rsi - 226]
	vpinsrw xmm11, xmm11, word ptr [rcx + rsi - 866], 4
	vpinsrw xmm12, xmm12, word ptr [rcx + rsi - 642], 3
	vpinsrw xmm13, xmm13, word ptr [rcx + rsi - 418], 2
	vmovd xmm14, edi
	vpinsrw xmm14, xmm14, word ptr [rcx + rsi - 194], 1
	vpinsrw xmm11, xmm11, word ptr [rcx + rsi - 834], 5
	vpinsrw xmm12, xmm12, word ptr [rcx + rsi - 610], 4
	vpinsrw xmm13, xmm13, word ptr [rcx + rsi - 386], 3
	vpinsrw xmm14, xmm14, word ptr [rcx + rsi - 162], 2
	vpinsrw xmm11, xmm11, word ptr [rcx + rsi - 802], 6
	vpinsrw xmm12, xmm12, word ptr [rcx + rsi - 578], 5
	vpinsrw xmm13, xmm13, word ptr [rcx + rsi - 354], 4
	vpinsrw xmm14, xmm14, word ptr [rcx + rsi - 130], 3
	vpinsrw xmm11, xmm11, word ptr [rcx + rsi - 770], 7
	vpinsrw xmm12, xmm12, word ptr [rcx + rsi - 546], 6
	vpinsrw xmm13, xmm13, word ptr [rcx + rsi - 322], 5
	vpinsrw xmm14, xmm14, word ptr [rcx + rsi - 98], 4
	vpinsrw xmm12, xmm12, word ptr [rcx + rsi - 514], 7
	vpinsrw xmm13, xmm13, word ptr [rcx + rsi - 290], 6
	vpinsrw xmm14, xmm14, word ptr [rcx + rsi - 66], 5
	vpcmpeqw xmm11, xmm11, xmm5
	vpinsrw xmm13, xmm13, word ptr [rcx + rsi - 258], 7
	vpinsrw xmm14, xmm14, word ptr [rcx + rsi - 34], 6
	vpxor xmm11, xmm11, xmm6
	vpmovzxwd ymm11, xmm11
	vpinsrw xmm14, xmm14, word ptr [rcx + rsi - 2], 7
	vpand ymm11, ymm11, ymm7
	vpor ymm0, ymm11, ymm0
	vpcmpeqw xmm11, xmm12, xmm5
	vmovd xmm12, dword ptr [rcx + rsi - 736]
	vpxor xmm11, xmm11, xmm6
	vpmovzxwd ymm11, xmm11
	vpinsrb xmm12, xmm12, byte ptr [rcx + rsi - 704], 1
	vpand ymm11, ymm11, ymm7
	vpor ymm8, ymm8, ymm11
	vpcmpeqw xmm11, xmm13, xmm5
	vmovd xmm13, dword ptr [rcx + rsi - 480]
	vpxor xmm11, xmm11, xmm6
	vpinsrb xmm12, xmm12, byte ptr [rcx + rsi - 672], 2
	vpmovzxwd ymm11, xmm11
	vpinsrb xmm13, xmm13, byte ptr [rcx + rsi - 448], 1
	vpinsrb xmm12, xmm12, byte ptr [rcx + rsi - 640], 3
	vpand ymm11, ymm11, ymm7
	vpor ymm9, ymm9, ymm11
	vpcmpeqw xmm11, xmm14, xmm5
	vmovd xmm14, dword ptr [rcx + rsi - 224]
	vpxor xmm11, xmm11, xmm6
	vpinsrb xmm13, xmm13, byte ptr [rcx + rsi - 416], 2
	vpmovzxwd ymm11, xmm11
	vpinsrb xmm12, xmm12, byte ptr [rcx + rsi - 608], 4
	vpinsrb xmm14, xmm14, byte ptr [rcx + rsi - 192], 1
	vpinsrb xmm13, xmm13, byte ptr [rcx + rsi - 384], 3
	vpand ymm11, ymm11, ymm7
	vpinsrb xmm12, xmm12, byte ptr [rcx + rsi - 576], 5
	vpor ymm10, ymm10, ymm11
	vmovd xmm11, dword ptr [rcx + rsi - 992]
	vpinsrb xmm14, xmm14, byte ptr [rcx + rsi - 160], 2
	vpinsrb xmm13, xmm13, byte ptr [rcx + rsi - 352], 4
	vpinsrb xmm12, xmm12, byte ptr [rcx + rsi - 544], 6
	vpinsrb xmm11, xmm11, byte ptr [rcx + rsi - 960], 1
	vpinsrb xmm14, xmm14, byte ptr [rcx + rsi - 128], 3
	vpinsrb xmm13, xmm13, byte ptr [rcx + rsi - 320], 5
	vpinsrb xmm12, xmm12, byte ptr [rcx + rsi - 512], 7
	vpinsrb xmm11, xmm11, byte ptr [rcx + rsi - 928], 2
	vpinsrb xmm14, xmm14, byte ptr [rcx + rsi - 96], 4
	vpinsrb xmm13, xmm13, byte ptr [rcx + rsi - 288], 6
	vpinsrb xmm11, xmm11, byte ptr [rcx + rsi - 896], 3
	vpinsrb xmm14, xmm14, byte ptr [rcx + rsi - 64], 5
	vpinsrb xmm13, xmm13, byte ptr [rcx + rsi - 256], 7
	vpinsrb xmm11, xmm11, byte ptr [rcx + rsi - 864], 4
	vpinsrb xmm14, xmm14, byte ptr [rcx + rsi - 32], 6
	vpinsrb xmm11, xmm11, byte ptr [rcx + rsi - 832], 5
	vpinsrb xmm14, xmm14, byte ptr [rcx + rsi], 7
	vpinsrb xmm11, xmm11, byte ptr [rcx + rsi - 800], 6
	vpinsrb xmm11, xmm11, byte ptr [rcx + rsi - 768], 7
	add rsi, 1024
	vpcmpeqb xmm11, xmm11, xmm5
	vpmovzxbd ymm11, xmm11
	vpand ymm11, ymm11, ymm7
	vpor ymm1, ymm11, ymm1
	vpcmpeqb xmm11, xmm12, xmm5
	vpmovzxbd ymm11, xmm11
	vpand ymm11, ymm11, ymm7
	vpor ymm2, ymm11, ymm2
	vpcmpeqb xmm11, xmm13, xmm5
	vpmovzxbd ymm11, xmm11
	vpand ymm11, ymm11, ymm7
	vpor ymm3, ymm11, ymm3
	vpcmpeqb xmm11, xmm14, xmm5
	vpmovzxbd ymm11, xmm11
	vpand ymm11, ymm11, ymm7
	vpor ymm4, ymm11, ymm4
	cmp rdx, rsi
	jne .L6fd2e
	vpor ymm0, ymm8, ymm0
	vpor ymm0, ymm9, ymm0
	vpor ymm0, ymm10, ymm0
	vextracti128 xmm5, ymm0, 1
	vpor xmm0, xmm0, xmm5
	vpshufd xmm5, xmm0, 238
	vpor xmm0, xmm0, xmm5
	vpshufd xmm5, xmm0, 85
	vpor xmm0, xmm0, xmm5
	vmovd ecx, xmm0
	vpor ymm0, ymm2, ymm1
	vpor ymm0, ymm3, ymm0
	vpor ymm0, ymm4, ymm0
	vextracti128 xmm1, ymm0, 1
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vmovd edx, xmm0
	cmp eax, r14d
	je .L701d1
	test r14b, 28
	je .L70194
.L700c8:
	vpbroadcastd xmm4, dword ptr [rip + int_aedf08]
	mov rsi, rax
	mov eax, r14d
	vmovd xmm1, ecx
	vmovd xmm0, edx
	vpxor xmm2, xmm2, xmm2
	vpcmpeqd xmm3, xmm3, xmm3
	mov rcx, rsi
	and eax, -4
	shl rcx, 5
	sub rsi, rax
	lea rcx, [rcx + r8 + 98480]
	.byte 0x0f,0x1f,0x40,0x00
.L70100:
	movzx edx, word ptr [rcx - 98]
	vmovd xmm5, edx
	vpinsrw xmm5, xmm5, word ptr [rcx - 66], 1
	vpinsrw xmm5, xmm5, word ptr [rcx - 34], 2
	vpinsrw xmm5, xmm5, word ptr [rcx - 2], 3
	vpcmpeqw xmm5, xmm5, xmm2
	vpxor xmm5, xmm5, xmm3
	vpmovzxwd xmm5, xmm5
	vpand xmm5, xmm5, xmm4
	vpor xmm1, xmm1, xmm5
	vmovd xmm5, dword ptr [rcx - 96]
	vpinsrb xmm5, xmm5, byte ptr [rcx - 64], 1
	vpinsrb xmm5, xmm5, byte ptr [rcx - 32], 2
	vpinsrb xmm5, xmm5, byte ptr [rcx], 3
	sub rcx, -128
	add rsi, 4
	vpcmpeqb xmm5, xmm5, xmm2
	vpmovzxbd xmm5, xmm5
	vpand xmm5, xmm5, xmm4
	vpor xmm0, xmm0, xmm5
	jne .L70100
	vpshufd xmm2, xmm1, 238
	vpor xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 85
	vpor xmm1, xmm1, xmm2
	vmovd ecx, xmm1
	vpshufd xmm1, xmm0, 238
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vmovd edx, xmm0
	cmp eax, r14d
	je .L701d1
.L70194:
	mov rsi, r14
	sub rsi, rax
	shl rax, 5
	lea rax, [rax + r8 + 98384]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L701b0:
	xor edi, edi
	cmp word ptr [rax - 2], 0
	setne dil
	or ecx, edi
	xor edi, edi
	cmp byte ptr [rax], 0
	sete dil
	add rax, 32
	or edx, edi
	dec rsi
	jne .L701b0
.L701d1:
	lea rax, [r8 + 98376]
	mov r8d, 4294967295
	xor esi, esi
	jmp .L7020a
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L701f0:
	mov r8d, edi
.L701f3:
	mov rbx, qword ptr [rbp - 160]
	inc rsi
	add rax, 32
	cmp r14, rsi
	je .L702fd
.L7020a:
	mov edi, r8d
	test edx, edx
	je .L70217
	cmp byte ptr [rax + 8], 0
	jne .L701f0
.L70217:
	cmp dword ptr [rbp - 56], 0
	je .L70223
	cmp byte ptr [rax + 9], 0
	jne .L701f0
.L70223:
	movsxd r9, edi
	shl r9, 5
	add r9, r15
	test ecx, ecx
	je .L70294
	movzx r10d, word ptr [rax + 6]
	test edi, edi
	mov r8d, esi
	cmovns r8d, edi
	test r10d, r10d
	cmovne r8d, esi
	je .L701f3
	test edi, edi
	js .L701f3
	movzx r11d, word ptr [r9 + 22]
	cmp r12d, r10d
	setle bl
	test r11d, r11d
	je .L702f5
	cmp r12d, r10d
	setle r8b
	cmp r12d, r11d
	setg r14b
	cmp r8b, r14b
	mov r14, qword ptr [rbp - 72]
	je .L702d0
	cmp r12d, r10d
	jle .L70282
	cmp r10w, r11w
	jne .L702e8
.L70282:
	mov r8d, edi
	mov r10d, dword ptr [rax]
	cmp r10d, dword ptr [r9 + 16]
	jae .L701f3
	jmp .L702f5
.L70294:
	test edi, edi
	js .L702f5
	mov r10d, dword ptr [rax]
	mov r9d, dword ptr [r9 + 16]
	cmp r10d, 700000
	setae bl
	cmp r9d, 700000
	mov r8d, ebx
	sbb r8b, 0
	je .L702d0
	mov r8d, edi
	cmp r10d, 700000
	jb .L702dd
	cmp r10d, r9d
	jae .L701f3
	jmp .L702f5
.L702d0:
	mov r8d, edi
	test bl, bl
	je .L701f3
	jmp .L702f5
.L702dd:
	cmp r10d, r9d
	jbe .L701f3
	jmp .L702f5
.L702e8:
	mov r8d, edi
	cmp r10w, r11w
	jbe .L701f3
.L702f5:
	mov r8d, esi
	jmp .L701f3
.L702fd:
	test r8d, r8d
	js .L6f313
	mov eax, r8d
	shl rax, 5
	add r15, rax
	cmp qword ptr [rbp - 128], 0
	je .L70387
	cmp byte ptr [r15 + 25], 0
	mov r13, qword ptr [rbp - 48]
	je .L70387
	mov r14, qword ptr [r15 + 8]
	xor r12d, r12d
	mov qword ptr [rbp - 56], 0
	jmp .L7034d
.L70333:
	mov rdx, qword ptr [r13 + r12 + 99392]
	mov qword ptr [rbp - 56], rdx
	test al, al
	jne .L7038f
.L70343:
	add r12, 24
	cmp qword ptr [rbp - 64], r12
	je .L7038f
.L7034d:
	mov rdi, qword ptr [r13 + r12 + 99384]
	mov rsi, r14
	vzeroupper
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	jne .L70343
	cmp qword ptr [rbp - 56], 0
	movzx eax, byte ptr [r13 + r12 + 99400]
	je .L70333
	test al, al
	je .L70343
	mov rax, qword ptr [r13 + r12 + 99392]
	mov qword ptr [rbp - 56], rax
	jmp .L7038f
.L70387:
	mov qword ptr [rbp - 56], 0
.L7038f:
	mov rsi, qword ptr [r15]
	mov r14, r15
	mov r15, qword ptr [rbp - 120]
	mov rdx, qword ptr [rbp - 112]
	mov rdi, r15
	vzeroupper
	call resolve_redirect_location
	test eax, eax
	jne .L6f313
	mov rsi, qword ptr [rbp - 56]
	test rsi, rsi
	je .L703e2
	lea rdx, [rbx + 82344]
	mov rdi, r15
	call resolve_redirect_location
	test eax, eax
	lea rax, [rip + byte_a816a4]
	lea r9, [rip + aItsSoundIsASep]
	cmovne r9, rax
	setne byte ptr [rbp - 64]
	jmp .L703ed
.L703e2:
	lea r9, [rip + byte_a816a4]
	mov byte ptr [rbp - 64], 1
.L703ed:
	mov r13, qword ptr [rbp - 48]
	mov eax, dword ptr [r14 + 16]
	movzx edx, word ptr [r14 + 20]
	movzx ecx, word ptr [r14 + 22]
	mov r12, qword ptr [rbp - 144]
	lea rdi, [rip + aHlsUVariantsTo]
	imul r8, rax, 274877907
	mov esi, dword ptr [r13 + 98352]
	xor eax, eax
	shr r8, 38
	call log_tv_message
	vpxor xmm0, xmm0, xmm0
	mov r8, qword ptr [rbx + 73952]
	mov rdi, rbx
	mov rdx, r15
	xor ecx, ecx
	xor r9d, r9d
	vmovdqu xmmword ptr [rsp], xmm0
	mov rsi, qword ptr [rbp - 112]
	call download_stream_data
	mov r15d, eax
	test eax, eax
	jne .L6edd6
	mov rdi, qword ptr [rbx + 73952]
	mov rsi, r13
	call parse_hls_playlist
	test eax, eax
	jne .L6f313
	mov eax, dword ptr [r13]
	test eax, eax
	setne cl
	or byte ptr [rbp - 64], cl
	je .L704d8
	test eax, eax
	jne .L6f313
	jmp .L6f43b
.L70487:
	lea rsi, [rip + aDrmSegmentsSam]
	jmp .L704bf
.L70490:
	mov rax, qword ptr [rbp - 64]
	lea rsi, [rip + aByteRanges]
	test rax, rax
	je .L704bf
	cmp dword ptr [rax + 8], 0
	lea rax, [rip + aByteRanges]
	lea rsi, [rip + aDrmSegmentsSam]
	cmove rsi, rax
	jmp .L704bf
.L704b8:
	lea rsi, [rip + aByteRanges]
.L704bf:
	lea rdi, [rip + aHlsSNotSupport]
	xor eax, eax
	call log_tv_message
	mov r15d, 4
	jmp .L6edd6
.L704d8:
	mov edi, 1048576
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rbx + 74112], rax
	test rax, rax
	je .L6f43b
	mov edi, 524288
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rbx + 74136], rax
	test rax, rax
	je .L6f43b
	mov edi, 99768
	mov r14, rax
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rbx + 74144], rax
	test rax, rax
	je .L6f43b
	vpxor xmm0, xmm0, xmm0
	lea rsi, [rbx + 82344]
	lea rdx, [rbx + 90536]
	mov rdi, rbx
	xor ecx, ecx
	mov r8, r14
	xor r9d, r9d
	mov r15, rax
	vmovdqu xmmword ptr [rsp], xmm0
	call download_stream_data
	mov r14d, eax
	test eax, eax
	jne .L70576
	mov rdi, qword ptr [rbx + 74136]
	mov rsi, r15
	call parse_hls_playlist
	test eax, eax
	jne .L70576
	cmp dword ptr [r15], 0
	je .L70594
.L70576:
	lea rdi, [rip + aHlsTheSoundPla]
	mov esi, r14d
	xor eax, eax
	mov qword ptr [rbp - 64], 0
	call log_tv_message
	jmp .L6f443
.L70594:
	cmp dword ptr [r15 + 24], 0
	je .L70576
	mov qword ptr [rbp - 64], r15
	lock
	or dword ptr [rsp - 64], 0
	mov dword ptr [rbx + 74132], 1
	jmp .L6f443
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size run_stream_fetch_thread, . - run_stream_fetch_thread
.endif

// Parses an M3U8 playlist into variants or segments.
.ifndef FROM_C_parse_hls_playlist
	.section .text.parse_hls_playlist,"ax",@progbits
	.globl parse_hls_playlist
	.type parse_hls_playlist,@function
parse_hls_playlist:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	vxorpd xmm0, xmm0, xmm0
	mov r14, rsi
	vmovupd ymmword ptr [rsi + 16], ymm0
	vmovupd ymmword ptr [rsi], ymm0
	mov dword ptr [rsi + 98352], 0
	cmp byte ptr [rdi], -17
	jne .L706b8
	cmp byte ptr [rdi + 1], -69
	jne .L706b8
	xor eax, eax
	cmp byte ptr [rdi + 2], -65
	sete al
	lea rax, [rax + 2*rax]
	jmp .L706ba
.L706b8:
	xor eax, eax
.L706ba:
	lea r15, [rax + rdi - 1]
	nop
.L706c0:
	movzx ebx, byte ptr [r15 + 1]
	inc r15
	lea eax, [rbx - 1]
	cmp al, 32
	jb .L706c0
	lea rsi, [rip + aExtm3u]
	mov edx, 7
	mov rdi, r15
	vzeroupper
	call qword ptr [rip + strncmp_ptr]
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L713cc
	vxorpd xmm0, xmm0, xmm0
	mov dword ptr [rbp - 85], 0
	mov qword ptr [rbp - 64], r14
	mov dword ptr [rbp - 88], 0
	vmovapd xmmword ptr [rbp - 208], xmm0
	test bl, bl
	je .L713ca
	mov rax, qword ptr [rbp - 64]
	lea r12, [rip + jpt_70841]
	xor r13d, r13d
	xor edx, edx
	mov qword ptr [rbp - 144], 0
	mov qword ptr [rbp - 128], 0
	mov qword ptr [rbp - 112], 0
	mov dword ptr [rbp - 52], 0
	mov dword ptr [rbp - 80], 0
	mov qword ptr [rbp - 120], 0
	mov qword ptr [rbp - 136], 0
	mov qword ptr [rbp - 104], 0
	mov qword ptr [rbp - 96], 0
	lea rcx, [rax + 99384]
	lea rsi, [rax + 98360]
	add rax, 48
	mov qword ptr [rbp - 160], rcx
	mov qword ptr [rbp - 176], rsi
	mov qword ptr [rbp - 168], rax
	jmp .L707de
.L707a1:
	add r14, 8
	xor esi, esi
	mov rdi, r14
	call qword ptr [rip + strtod_ptr]
	vmovsd xmm1, qword ptr [rip + long_aee9c0]
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0xe7,0xe6,0xa7,0x00
	vcvttsd2si rax, xmm0
	mov qword ptr [rbp - 136], rax
	nop dword ptr [rax]
.L707d0:
	mov rdx, qword ptr [rbp - 48]
.L707d4:
	cmp byte ptr [r15], 0
	je .L713ca
.L707de:
	mov r14, r15
	mov rdi, r15
	lea r15, [rip + reject]
	mov qword ptr [rbp - 48], rdx
	mov rsi, r15
	call qword ptr [rip + strcspn_ptr]
	mov rbx, rax
	mov rsi, r15
	add rbx, r14
	mov rdi, rbx
	call qword ptr [rip + strspn_ptr]
	mov r15, rax
	add r15, rbx
.L70810:
	mov rax, rbx
	cmp rbx, r14
	jbe .L70822
	cmp byte ptr [rax - 1], 33
	lea rbx, [rax - 1]
	jb .L70810
.L70822:
	mov rbx, qword ptr [rip + strncmp_ptr]
	mov byte ptr [rax], 0
	.byte 0x0f,0x1f,0x40,0x00
.L70830:
	movzx eax, byte ptr [r14]
	cmp rax, 35
	ja .L70850
	movsxd rax, dword ptr [r12 + 4*rax]
	add rax, r12
	jmp rax
	inc r14
	jmp .L70830
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L70850:
	cmp dword ptr [rbp - 80], 0
	jne .L70aa1
	mov rdx, qword ptr [rbp - 64]
	mov dword ptr [rbp - 80], 0
	cmp dword ptr [rdx], 0
	jne .L707d0
	mov eax, dword ptr [rdx + 40]
	cmp rax, 2047
	ja .L70bf9
	lea ecx, [rax + 1]
	mov rsi, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 104]
	lea rax, [rax + 2*rax]
	mov dword ptr [rbp - 80], 0
	mov dword ptr [rdx + 40], ecx
	mov rdx, qword ptr [rbp - 136]
	mov rcx, qword ptr [rbp - 168]
	shl rax, 4
	mov qword ptr [rbp - 136], 0
	mov qword ptr [rcx + rax], r14
	mov qword ptr [rcx + rax + 8], rsi
	mov qword ptr [rcx + rax + 16], rdi
	mov dword ptr [rcx + rax + 24], edx
	mov rdx, qword ptr [rbp - 120]
	mov qword ptr [rbp - 120], 0
	mov byte ptr [rcx + rax + 28], dl
	mov rdx, rsi
	mov rsi, qword ptr [rbp - 96]
	mov byte ptr [rcx + rax + 29], sil
	mov word ptr [rcx + rax + 46], 0
	vmovapd xmm0, xmmword ptr [rbp - 208]
	vmovupd xmmword ptr [rcx + rax + 30], xmm0
	jmp .L707d4
	.byte 0x0f,0x1f,0x44,0x00,0x00
	mov edx, 18
	mov rdi, r14
	lea rsi, [rip + aExtXStreamInf]
	call rbx
	test eax, eax
	je .L70a18
	mov edx, 13
	mov rdi, r14
	lea rsi, [rip + aExtXMedia]
	call rbx
	test eax, eax
	je .L70b10
.L70932:
	mov rbx, qword ptr [rip + strncmp_ptr]
	mov edx, 8
	mov rdi, r14
	lea rsi, [rip + aExtinf]
	call rbx
	test eax, eax
	je .L707a1
	mov edx, 22
	mov rdi, r14
	lea rsi, [rip + aExtXTargetdura]
	call rbx
	test eax, eax
	je .L70bd6
	mov edx, 22
	mov rdi, r14
	lea rsi, [rip + aExtXMediaSeque]
	call rbx
	test eax, eax
	je .L70cdd
	mov edx, 20
	mov rdi, r14
	lea rsi, [rip + aExtXDiscontinu]
	call rbx
	test eax, eax
	jne .L709a4
	cmp byte ptr [r14 + 20], 45
	jne .L71017
.L709a4:
	mov edx, 14
	mov rdi, r14
	lea rsi, [rip + aExtXEndlist]
	call rbx
	test eax, eax
	je .L70d99
	mov edx, 11
	mov rdi, r14
	lea rsi, [rip + aExtXKey]
	call rbx
	test eax, eax
	je .L70fa9
	mov edx, 11
	mov rdi, r14
	lea rsi, [rip + aExtXMap]
	call rbx
	test eax, eax
	je .L71029
	mov edx, 17
	mov rdi, r14
	lea rsi, [rip + aExtXByterange]
	call rbx
	test eax, eax
	jne .L707d0
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + 16], 1
	jmp .L707d0
.L70a18:
	mov rax, qword ptr [rbp - 64]
	mov r13, qword ptr [rip + strstr_ptr]
	add r14, 18
	lea rbx, [rip + aBandwidth]
	mov dword ptr [rbp - 85], 0
	mov dword ptr [rbp - 88], 0
	mov rdi, r14
	mov rsi, rbx
	mov dword ptr [rax], 1
	call r13
	mov qword ptr [rbp - 144], 0
	jmp .L70a77
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L70a60:
	cmp byte ptr [rax + 9], 61
	je .L70c1f
.L70a6a:
	add rax, 9
	mov rsi, rbx
	mov rdi, rax
	call r13
.L70a77:
	test rax, rax
	je .L70c3a
	cmp r14, rax
	je .L70a60
	movzx ecx, byte ptr [rax - 1]
	cmp rcx, 58
	ja .L70a6a
	movabs rdx, 288247972632723456
	bt rdx, rcx
	jb .L70a60
	jmp .L70a6a
.L70aa1:
	mov rdx, qword ptr [rbp - 64]
	mov dword ptr [rbp - 80], 0
	mov eax, dword ptr [rdx + 98352]
	cmp rax, 31
	ja .L707d0
	lea ecx, [rax + 1]
	mov rsi, qword ptr [rbp - 176]
	shl rax, 5
	mov dword ptr [rdx + 98352], ecx
	mov rcx, qword ptr [rbp - 144]
	mov qword ptr [rsi + rax], r14
	mov qword ptr [rsi + rax + 8], r13
	mov dword ptr [rsi + rax + 16], ecx
	mov rcx, qword ptr [rbp - 128]
	mov word ptr [rsi + rax + 20], cx
	mov rcx, qword ptr [rbp - 112]
	mov word ptr [rsi + rax + 22], cx
	mov ecx, dword ptr [rbp - 52]
	mov byte ptr [rsi + rax + 24], cl
	mov ecx, dword ptr [rbp - 88]
	mov edx, dword ptr [rbp - 85]
	mov dword ptr [rsi + rax + 25], ecx
	mov dword ptr [rsi + rax + 28], edx
	jmp .L707d0
.L70b10:
	lea rdi, [r14 + 13]
	lea rsi, [rip + aType]
	mov qword ptr [rbp - 72], rdi
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L70932
	mov rbx, rax
	jmp .L70b63
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L70b40:
	cmp byte ptr [rax + 4], 61
	je .L70bb1
.L70b46:
	add rax, 4
	lea rsi, [rip + aType]
	mov rdi, rax
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L70932
.L70b63:
	lea rcx, [r14 + 13]
	cmp rcx, rax
	je .L70b40
	movzx ecx, byte ptr [rax - 1]
	cmp rcx, 58
	ja .L70b46
	movabs rdx, 288247972632723456
	bt rdx, rcx
	jb .L70b40
	jmp .L70b46
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L70b90:
	cmp byte ptr [rbx + 4], 61
	je .L70cfe
.L70b9a:
	add rbx, 4
	lea rsi, [rip + aType]
	mov rdi, rbx
	call qword ptr [rip + strstr_ptr]
	mov rbx, rax
.L70bb1:
	lea rax, [r14 + 13]
	cmp rax, rbx
	je .L70b90
	movzx eax, byte ptr [rbx - 1]
	cmp rax, 58
	ja .L70b9a
	movabs rcx, 288247972632723456
	bt rcx, rax
	jb .L70b90
	jmp .L70b9a
.L70bd6:
	mov rax, qword ptr [rip + strtoul_ptr]
	add r14, 22
	xor esi, esi
	mov edx, 10
	mov rdi, r14
	call rax
	mov rcx, qword ptr [rbp - 64]
	mov dword ptr [rcx + 24], eax
	jmp .L707d0
.L70bf9:
	mov dword ptr [rdx + 20], 1
	mov qword ptr [rbp - 136], 0
	mov qword ptr [rbp - 120], 0
	mov dword ptr [rbp - 80], 0
	jmp .L707d0
.L70c1f:
	add rax, 10
	xor esi, esi
	mov edx, 10
	mov rdi, rax
	call qword ptr [rip + strtoul_ptr]
	mov qword ptr [rbp - 144], rax
.L70c3a:
	mov rdi, r14
	jmp .L70c4d
	nop
.L70c40:
	cmp byte ptr [rax + 10], 61
	je .L70c92
.L70c46:
	add rax, 10
	mov rdi, rax
.L70c4d:
	lea rsi, [rip + aResolution]
	call r13
	test rax, rax
	je .L70c7d
	cmp r14, rax
	je .L70c40
	movzx ecx, byte ptr [rax - 1]
	cmp rcx, 58
	ja .L70c46
	movabs rdx, 288247972632723456
	bt rdx, rcx
	jb .L70c40
	jmp .L70c46
.L70c7d:
	mov qword ptr [rbp - 112], 0
	mov qword ptr [rbp - 128], 0
	jmp .L70db1
.L70c92:
	mov rbx, qword ptr [rip + strtoul_ptr]
	add rax, 11
	lea rsi, [rbp - 184]
	mov edx, 10
	mov rdi, rax
	call rbx
	mov rdi, qword ptr [rbp - 184]
	mov qword ptr [rbp - 128], rax
	movzx eax, byte ptr [rdi]
	or eax, 32
	cmp eax, 120
	jne .L70da9
	inc rdi
	xor esi, esi
	mov edx, 10
	call rbx
	mov qword ptr [rbp - 112], rax
	jmp .L70db1
.L70cdd:
	add r14, 22
	xor esi, esi
	mov edx, 10
	mov rdi, r14
	call qword ptr [rip + strtoull_ptr]
	mov rcx, qword ptr [rbp - 64]
	mov qword ptr [rcx + 32], rax
	jmp .L707d0
.L70cfe:
	add rbx, 5
	mov edx, 5
	lea rsi, [rip + aAudio]
	mov rdi, rbx
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	jne .L70932
	mov rax, qword ptr [rbp - 64]
	cmp dword ptr [rax + 98356], 15
	ja .L70932
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rip + aDefault_0]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	jne .L70d77
	jmp .L711d3
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L70d50:
	cmp byte ptr [rax + 7], 61
	je .L711bd
.L70d5a:
	add rax, 7
	lea rsi, [rip + aDefault_0]
	mov rdi, rax
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L711d3
.L70d77:
	cmp qword ptr [rbp - 72], rax
	je .L70d50
	movzx ecx, byte ptr [rax - 1]
	cmp rcx, 58
	ja .L70d5a
	movabs rdx, 288247972632723456
	bt rdx, rcx
	jb .L70d50
	jmp .L70d5a
.L70d99:
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + 4], 1
	jmp .L707d0
.L70da9:
	mov qword ptr [rbp - 112], 0
.L70db1:
	mov rdi, r14
	lea rsi, [rip + aCodecs]
	call r13
	test rax, rax
	jne .L70df0
	jmp .L70efa
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L70dd0:
	cmp byte ptr [rax + 6], 61
	je .L70e11
.L70dd6:
	add rax, 6
	lea rsi, [rip + aCodecs]
	mov rdi, rax
	call r13
	test rax, rax
	je .L70efa
.L70df0:
	cmp r14, rax
	je .L70dd0
	movzx ecx, byte ptr [rax - 1]
	cmp rcx, 58
	ja .L70dd6
	movabs rdx, 288247972632723456
	bt rdx, rcx
	jb .L70dd0
	jmp .L70dd6
.L70e11:
	cmp byte ptr [rax + 7], 34
	jne .L70efa
	add rax, 8
	mov esi, 34
	mov rdi, rax
	mov rbx, rax
	call qword ptr [rip + strchr_ptr]
	mov rdx, rax
	mov al, 1
	mov dword ptr [rbp - 52], eax
	cmp rbx, rdx
	jae .L70f01
	mov rcx, rbx
	mov al, 1
	mov qword ptr [rbp - 72], rdx
	mov dword ptr [rbp - 52], eax
	nop dword ptr [rax]
.L70e50:
	cmp byte ptr [rcx], 32
	lea rcx, [rcx + 1]
	je .L70e50
	mov r13, qword ptr [rip + strncasecmp_ptr]
	lea rbx, [rcx - 1]
	mov edx, 4
	lea rsi, [rip + aMp4a]
	mov qword ptr [rbp - 80], rcx
	mov rdi, rbx
	call r13
	test eax, eax
	je .L70ecf
	mov edx, 4
	mov rdi, rbx
	lea rsi, [rip + aAc3]
	call r13
	test eax, eax
	je .L70ecf
	mov edx, 4
	mov rdi, rbx
	lea rsi, [rip + aEc3]
	call r13
	test eax, eax
	je .L70ecf
	mov edx, 4
	mov rdi, rbx
	lea rsi, [rip + aOpus]
	call r13
	mov ecx, dword ptr [rbp - 52]
	test eax, eax
	mov eax, 0
	movzx ecx, cl
	cmovne ecx, eax
	mov dword ptr [rbp - 52], ecx
.L70ecf:
	mov rdi, rbx
	lea rsi, [rip + television_text_a9464a]
	call qword ptr [rip + strcspn_ptr]
	mov rdx, qword ptr [rbp - 72]
	test rdx, rdx
	je .L70f01
	mov rcx, qword ptr [rbp - 80]
	add rcx, rax
	cmp rcx, rdx
	jb .L70e50
	jmp .L70f01
.L70efa:
	mov dword ptr [rbp - 52], 0
.L70f01:
	mov rdi, r14
	lea rsi, [rip + aAudio]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L70f88
	mov r13, rax
	jmp .L70f43
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L70f20:
	cmp byte ptr [r13 + 5], 61
	je .L70f65
.L70f27:
	add r13, 5
	lea rsi, [rip + aAudio]
	mov rdi, r13
	call qword ptr [rip + strstr_ptr]
	mov r13, rax
	test rax, rax
	je .L70f88
.L70f43:
	cmp r14, r13
	je .L70f20
	movzx eax, byte ptr [r13 - 1]
	cmp rax, 58
	ja .L70f27
	movabs rcx, 288247972632723456
	bt rcx, rax
	jb .L70f20
	jmp .L70f27
.L70f65:
	cmp byte ptr [r13 + 6], 34
	jne .L70f88
	add r13, 7
	mov esi, 34
	mov rdi, r13
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L70f88
	mov byte ptr [rax], 0
	jmp .L70f8b
.L70f88:
	xor r13d, r13d
.L70f8b:
	mov rdx, qword ptr [rbp - 48]
	test r13, r13
	lea rax, [rip + byte_a816a4]
	mov dword ptr [rbp - 80], 1
	cmove r13, rax
	jmp .L707d4
.L70fa9:
	add r14, 11
	lea rsi, [rip + aMethod]
	mov rdi, r14
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L71022
	mov rbx, rax
	jmp .L70ff6
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L70fd0:
	cmp byte ptr [rbx + 6], 61
	je .L710a8
.L70fda:
	add rbx, 6
	lea rsi, [rip + aMethod]
	mov rdi, rbx
	call qword ptr [rip + strstr_ptr]
	mov rbx, rax
	test rax, rax
	je .L71022
.L70ff6:
	cmp r14, rbx
	je .L70fd0
	movzx eax, byte ptr [rbx - 1]
	cmp rax, 58
	ja .L70fda
	movabs rcx, 288247972632723456
	bt rcx, rax
	jb .L70fd0
	jmp .L70fda
.L71017:
	mov al, 1
	mov qword ptr [rbp - 120], rax
	jmp .L707d0
.L71022:
	xor ebx, ebx
	jmp .L710ac
.L71029:
	mov rax, qword ptr [rbp - 64]
	add r14, 11
	lea rsi, [rip + aUri]
	mov rdi, r14
	mov dword ptr [rax + 12], 1
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L711b6
	mov rdi, rax
	jmp .L71087
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L71060:
	cmp byte ptr [rdi + 3], 61
	je .L7118e
.L7106a:
	add rdi, 3
	lea rsi, [rip + aUri]
	call qword ptr [rip + strstr_ptr]
	mov rdi, rax
	test rax, rax
	je .L711b6
.L71087:
	cmp r14, rdi
	je .L71060
	movzx eax, byte ptr [rdi - 1]
	cmp rax, 58
	ja .L7106a
	movabs rcx, 288247972632723456
	bt rcx, rax
	jb .L71060
	jmp .L7106a
.L710a8:
	add rbx, 7
.L710ac:
	mov rdi, r14
	jmp .L710cd
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L710c0:
	cmp byte ptr [rax + 2], 61
	je .L71109
.L710c6:
	add rax, 2
	mov rdi, rax
.L710cd:
	lea rsi, [rip + aIv]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L71100
	cmp r14, rax
	je .L710c0
	movzx ecx, byte ptr [rax - 1]
	cmp rcx, 58
	ja .L710c6
	movabs rdx, 288247972632723456
	bt rdx, rcx
	jb .L710c0
	jmp .L710c6
.L71100:
	xor eax, eax
	test rbx, rbx
	jne .L71112
	jmp .L71179
.L71109:
	add rax, 3
	test rbx, rbx
	je .L71179
.L71112:
	mov edx, 7
	mov rdi, rbx
	lea rsi, [rip + aAes128]
	mov qword ptr [rbp - 72], rax
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	jne .L71139
	cmp byte ptr [rbx + 7], 45
	jne .L712ae
.L71139:
	mov rax, qword ptr [rip + strncmp_ptr]
	mov edx, 4
	mov rdi, rbx
	lea rsi, [rip + aNone]
	call rax
	test eax, eax
	je .L71179
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [rbp - 96], 0
.L71161:
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rbp - 104], 0
	mov dword ptr [rax + 8], 1
	jmp .L707d4
.L71179:
	mov qword ptr [rbp - 96], 0
	mov qword ptr [rbp - 104], 0
	jmp .L707d0
.L7118e:
	cmp byte ptr [rdi + 4], 34
	jne .L711b6
	add rdi, 5
	mov esi, 34
	mov rbx, rdi
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L711b6
	mov byte ptr [rax], 0
	mov rdx, rbx
	jmp .L707d4
.L711b6:
	xor edx, edx
	jmp .L707d4
.L711bd:
	cmp byte ptr [rax + 8], 89
	jne .L711d3
	cmp byte ptr [rax + 9], 69
	jne .L711d3
	cmp byte ptr [rax + 10], 83
	sete r14b
	jmp .L711d6
.L711d3:
	xor r14d, r14d
.L711d6:
	mov rdi, qword ptr [rbp - 72]
	jmp .L711ed
	.byte 0x0f,0x1f,0x40,0x00
.L711e0:
	cmp byte ptr [rax + 8], 61
	je .L71225
.L711e6:
	add rax, 8
	mov rdi, rax
.L711ed:
	lea rsi, [rip + aGroupId]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L707d0
	cmp qword ptr [rbp - 72], rax
	je .L711e0
	movzx ecx, byte ptr [rax - 1]
	cmp rcx, 58
	ja .L711e6
	movabs rdx, 288247972632723456
	bt rdx, rcx
	jb .L711e0
	jmp .L711e6
.L71225:
	cmp byte ptr [rax + 9], 34
	jne .L707d0
	add rax, 10
	mov esi, 34
	mov rdi, rax
	mov qword ptr [rbp - 152], rax
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L707d0
	mov rbx, qword ptr [rbp - 152]
	mov byte ptr [rax], 0
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	lea rbx, [rbx + rax + 1]
	mov rdi, rbx
	jmp .L7127b
.L7126e:
	cmp byte ptr [rax + 3], 61
	je .L712ec
.L71274:
	add rax, 3
	mov rdi, rax
.L7127b:
	lea rsi, [rip + aUri]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L7130c
	cmp rax, rbx
	je .L7126e
	movzx ecx, byte ptr [rax - 1]
	cmp rcx, 58
	ja .L71274
	movabs rdx, 288247972632723456
	bt rdx, rcx
	jb .L7126e
	jmp .L71274
.L712ae:
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rbp - 208]
	call parse_hex_key_value
	test eax, eax
	mov rdi, r14
	lea rsi, [rip + aUri]
	sete al
	mov qword ptr [rbp - 96], rax
	call find_hls_attribute
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [rbp - 104], rax
	test rax, rax
	jne .L707d4
	jmp .L71161
.L712ec:
	cmp byte ptr [rax + 4], 34
	jne .L7130c
	add rax, 5
	mov esi, 34
	mov rdi, rax
	mov rbx, rax
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	jne .L7137f
.L7130c:
	mov rdi, qword ptr [rbp - 72]
	jmp .L7131f
.L71312:
	cmp byte ptr [rax + 3], 61
	je .L71357
.L71318:
	add rax, 3
	mov rdi, rax
.L7131f:
	lea rsi, [rip + aUri]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L707d0
	cmp qword ptr [rbp - 72], rax
	je .L71312
	movzx ecx, byte ptr [rax - 1]
	cmp rcx, 58
	ja .L71318
	movabs rdx, 288247972632723456
	bt rdx, rcx
	jb .L71312
	jmp .L71318
.L71357:
	cmp byte ptr [rax + 4], 34
	jne .L707d0
	add rax, 5
	mov esi, 34
	mov rdi, rax
	mov rbx, rax
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L707d0
.L7137f:
	mov rsi, qword ptr [rbp - 64]
	mov byte ptr [rax], 0
	mov rcx, qword ptr [rbp - 160]
	mov eax, dword ptr [rsi + 98356]
	lea edx, [rax + 1]
	mov dword ptr [rsi + 98356], edx
	lea rdx, [rax + 2*rax]
	mov rax, qword ptr [rbp - 152]
	mov qword ptr [rcx + 8*rdx], rax
	mov qword ptr [rcx + 8*rdx + 8], rbx
	mov byte ptr [rcx + 8*rdx + 16], r14b
	mov dword ptr [rcx + 8*rdx + 17], 0
	mov dword ptr [rcx + 8*rdx + 20], 0
	jmp .L707d0
.L713ca:
	xor eax, eax
.L713cc:
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size parse_hls_playlist, . - parse_hls_playlist
.endif

// Downloads one playlist or segment, decrypting it when a key is given.
.ifndef FROM_C_download_stream_data
	.section .text.download_stream_data,"ax",@progbits
	.globl download_stream_data
	.type download_stream_data,@function
download_stream_data:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 16760
	mov r12, rdi
	mov r13d, ecx
	mov r15, r8
	add rdi, 160
	lea rcx, [rbp - 104]
	mov rbx, r9
	lea r14, [r12 + 16]
	mov r8, r14
	call open_http_request
	test eax, eax
	je .L71429
	mov ecx, dword ptr [rbp - 104]
	mov dword ptr [r12 + 40], ecx
	jmp .L7178e
.L71429:
	mov rsi, qword ptr [rbp + 16]
	mov dword ptr [rbp - 56], r13d
	mov qword ptr [rbp - 136], r15
	mov qword ptr [rbp - 144], r14
	mov qword ptr [rbp - 64], rbx
	test rsi, rsi
	je .L7145a
	lea rdi, [rbp - 400]
	mov edx, 16
	.byte 0x67,0xe8,0xe6,0xb1,0x0f,0x00
.L7145a:
	mov esi, dword ptr [rbp - 56]
	mov ecx, 74112
	mov edx, 74120
	test esi, esi
	setne al
	cmp esi, 1
	mov dword ptr [rbp - 52], eax
	mov eax, 73968
	cmove rcx, rax
	mov eax, 4194304
	mov qword ptr [rbp - 120], rcx
	mov ecx, 1048576
	cmove ecx, eax
	mov eax, 73976
	cmove rdx, rax
	mov eax, 73980
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 128], rdx
	mov edx, 74124
	cmove rdx, rax
	lea eax, [rcx - 1]
	mov ecx, esi
	xor r13d, r13d
	mov dword ptr [rbp - 76], eax
	xor eax, eax
	mov qword ptr [rbp - 88], rdx
.L714bc:
	mov dword ptr [rbp - 48], eax
	mov eax, eax
	lea r14, [rbp + rax - 16800]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L714d0:
	lea rax, [r12 + 160]
	cmp dword ptr [rax], 0
	js .L7169c
	mov esi, r13d
	add rsi, qword ptr [rbp - 136]
	mov eax, 524287
	mov edi, dword ptr [r12 + 160]
	mov edx, 16384
	mov r15d, ecx
	sub eax, r13d
	test ecx, ecx
	cmovne eax, edx
	movsxd rdx, eax
	cmovne rsi, r14
	call qword ptr [rip + data_401a640]
	inc dword ptr [r12 + 168]
	mov ebx, eax
	mov dword ptr [r12 + 176], eax
	test eax, eax
	jle .L716bf
	add dword ptr [r12 + 172], ebx
	add r13d, ebx
	mov ecx, r15d
	test r15d, r15d
	jne .L71550
	cmp r13d, 524286
	jbe .L714d0
	jmp .L716ca
.L71550:
	mov eax, dword ptr [rbp - 48]
	mov edx, eax
	add edx, ebx
	cmp qword ptr [rbp + 16], 0
	je .L715a1
	mov eax, edx
	and eax, -16
	lea r15d, [rax - 16]
	test eax, eax
	cmove r15d, eax
	cmp eax, edx
	cmovne r15d, eax
	mov eax, edx
	test r15d, r15d
	je .L714bc
	mov rsi, qword ptr [rbp + 24]
	mov r14, rdx
	mov ecx, r15d
	lea rdi, [rbp - 400]
	lea rdx, [rbp - 16800]
	.byte 0x67,0xe8,0xd4,0xb0,0x0f,0x00
	mov rdx, r14
	jmp .L715b1
.L715a1:
	mov eax, 0
	mov r15d, edx
	test edx, edx
	je .L714bc
.L715b1:
	lea rax, [r12 + 16]
	cmp dword ptr [rax], 0
	jne .L7188f
	mov rax, qword ptr [rbp - 120]
	mov dword ptr [rbp - 100], r15d
	mov r14d, r15d
	mov r15, qword ptr [rbp - 72]
	mov qword ptr [rbp - 48], r12
	mov qword ptr [rbp - 112], rdx
	mov rax, qword ptr [r12 + rax]
	lea r12, [rbp - 16800]
	mov qword ptr [rbp - 96], rax
	jmp .L7162b
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L715f0:
	mov r15, qword ptr [rbp - 72]
	sub r15d, eax
	mov edi, eax
	mov rsi, r12
	cmp edx, r15d
	cmovb r15d, edx
	add rdi, qword ptr [rbp - 96]
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 48]
	add r12, r15
	sub r14d, r15d
	add dword ptr [rcx + rax], r15d
	mov r15, qword ptr [rbp - 72]
	test r14d, r14d
	je .L7166b
.L7162b:
	mov rdx, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 48]
	mov eax, dword ptr [rsi + rdx]
	mov rcx, qword ptr [rbp - 128]
	mov ecx, dword ptr [rsi + rcx]
	sub ecx, eax
	mov eax, dword ptr [rsi + rdx]
	and eax, dword ptr [rbp - 76]
	add ecx, r15d
	cmp r14d, ecx
	mov edx, ecx
	cmovb edx, r14d
	cmp dword ptr [rsi + 16], 0
	jne .L716d3
	test ecx, ecx
	jne .L715f0
	mov edi, 5000
	call qword ptr [rip + usleep_ptr]
	test r14d, r14d
	jne .L7162b
.L7166b:
	mov ecx, dword ptr [rbp - 100]
	mov rbx, qword ptr [rbp - 112]
	lea rdi, [rbp - 16800]
	mov eax, ecx
	sub ebx, ecx
	lea rsi, [rbp + rax - 16800]
	mov rdx, rbx
	call qword ptr [rip + memmove_ptr]
	mov ecx, dword ptr [rbp - 56]
	mov r12, qword ptr [rbp - 48]
	mov eax, ebx
	jmp .L714bc
.L7169c:
	inc dword ptr [r12 + 168]
	mov r14, qword ptr [rbp - 64]
	mov r15d, dword ptr [rbp - 52]
	mov dword ptr [r12 + 176], 4294967295
	mov ebx, 4294967295
	jmp .L71725
.L716bf:
	mov eax, dword ptr [rbp - 48]
	mov r15d, dword ptr [rbp - 52]
	mov edx, eax
	jmp .L716de
.L716ca:
	xor r15d, r15d
.L716cd:
	mov r14, qword ptr [rbp - 64]
	jmp .L71725
.L716d3:
	mov rdx, qword ptr [rbp - 112]
	mov r12, qword ptr [rbp - 48]
	mov r15b, 1
.L716de:
	cmp qword ptr [rbp + 16], 0
	mov r14, qword ptr [rbp - 64]
	setne cl
	test ebx, ebx
	sete al
	and al, cl
	cmp al, 1
	jne .L7170f
	cmp edx, 16
	jne .L7170f
	lea rax, [r12 + 16]
	cmp dword ptr [rax], 0
	je .L717a0
	mov edx, 16
	mov al, 1
.L7170f:
	test al, al
	je .L71725
	test edx, edx
	je .L71725
	lea rax, [r12 + 16]
	mov eax, dword ptr [rax]
	cmp eax, 1
	sbb eax, eax
	or ebx, eax
.L71725:
	lea rax, [r12 + 160]
	mov edi, dword ptr [rax]
	mov dword ptr [rax], 4294967295
	test edi, edi
	js .L7174d
	call qword ptr [rip + data_401a650]
	mov edi, dword ptr [r12 + 164]
	call qword ptr [rip + http_delete_connection]
.L7174d:
	test r15b, r15b
	jne .L71760
	mov rcx, qword ptr [rbp - 136]
	mov eax, r13d
	mov byte ptr [rcx + rax], 0
.L71760:
	test r14, r14
	je .L71768
	mov dword ptr [r14], r13d
.L71768:
	mov rcx, qword ptr [rbp - 144]
	mov eax, 4294967196
	cmp dword ptr [rcx], 0
	jne .L7178e
	test ebx, ebx
	sets al
	test r13d, r13d
	sete cl
	or r15b, cl
	and r15b, al
	movzx eax, r15b
.L7178e:
	add rsp, 16760
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L717a0:
	mov rsi, qword ptr [rbp + 24]
	lea rdx, [rbp - 16800]
	lea rdi, [rbp - 400]
	mov ecx, 16
	mov qword ptr [rbp - 48], rdx
	.byte 0x67,0xe8,0xaf,0xae,0x0f,0x00
	movzx eax, byte ptr [rbp - 16785]
	xor ebx, ebx
	lea ecx, [rax - 1]
	cmp cl, 15
	ja .L71725
	cmp eax, 16
	je .L71725
	mov rcx, qword ptr [rbp - 120]
	mov r14d, 16
	mov dword ptr [rbp - 52], r15d
	sub r14d, eax
	mov rcx, qword ptr [r12 + rcx]
	mov qword ptr [rbp - 96], rcx
	jmp .L71845
.L717fa:
	mov r15, qword ptr [rbp - 72]
	sub r15d, eax
	mov dword ptr [rbp - 56], r14d
	mov r14, qword ptr [rbp - 48]
	mov edi, eax
	cmp edx, r15d
	cmovb r15d, edx
	add rdi, qword ptr [rbp - 96]
	mov rdx, r15
	mov rsi, r14
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rbp - 88]
	add r14, r15
	add dword ptr [r12 + rax], r15d
	mov qword ptr [rbp - 48], r14
	mov r14d, dword ptr [rbp - 56]
	sub r14d, r15d
	mov r15d, dword ptr [rbp - 52]
	test r14d, r14d
	je .L716cd
.L71845:
	mov rdx, qword ptr [rbp - 88]
	mov eax, dword ptr [r12 + rdx]
	mov rcx, qword ptr [rbp - 128]
	mov ecx, dword ptr [r12 + rcx]
	sub ecx, eax
	add ecx, dword ptr [rbp - 72]
	mov eax, dword ptr [r12 + rdx]
	and eax, dword ptr [rbp - 76]
	cmp r14d, ecx
	mov edx, ecx
	cmovb edx, r14d
	cmp dword ptr [r12 + 16], 0
	jne .L716cd
	test ecx, ecx
	jne .L717fa
	mov edi, 5000
	call qword ptr [rip + usleep_ptr]
	test r14d, r14d
	jne .L71845
	jmp .L716cd
.L7188f:
	mov r15b, 1
	jmp .L716cd
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size download_stream_data, . - download_stream_data
.endif

// Unsure: downloads the segments of a second playlist up to a given position.
.ifndef FROM_C_feed_separate_sound_segments
	.section .text.feed_separate_sound_segments,"ax",@progbits
	.globl feed_separate_sound_segments
	.type feed_separate_sound_segments,@function
feed_separate_sound_segments:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 16504
	mov rbx, qword ptr [r8]
	mov dword ptr [rbp - 44], ecx
	mov qword ptr [rbp - 104], rdx
	mov qword ptr [rbp - 128], r8
	mov qword ptr [rbp - 96], 0
	mov qword ptr [rbp - 136], r9
	cmp rbx, r9
	jae .L71d88
	mov rax, qword ptr [rsi + 32]
	mov ecx, dword ptr [rsi + 40]
	add rcx, rax
	cmp rbx, rcx
	jae .L71d88
	mov ecx, dword ptr [rbp - 44]
	mov r15, rdi
	lea r13, [rdi + 65760]
	mov qword ptr [rbp - 96], 0
	mov qword ptr [rbp - 120], rsi
	shl rcx, 13
	lea rcx, [rdi + rcx + 90536]
	mov qword ptr [rbp - 88], rcx
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L71920:
	lea rcx, [r15 + 16]
	cmp dword ptr [rcx], 0
	jne .L71d88
	mov rcx, rbx
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 48], 0
	sub rcx, rax
	vmovaps xmmword ptr [rbp - 80], xmm0
	lea rax, [rcx + 2*rcx]
	lea rcx, [rsi + 48]
	shl rax, 4
	mov rsi, qword ptr [rcx + rax + 8]
	lea r12, [rcx + rax]
	test rsi, rsi
	je .L7196d
	mov rdi, qword ptr [rbp - 104]
	mov rdx, r13
	call resolve_redirect_location
	test eax, eax
	je .L719c0
.L7196d:
	mov rsi, qword ptr [r12 + 16]
	test rsi, rsi
	je .L71af0
	mov rdi, qword ptr [rbp - 104]
	lea rdx, [rbp - 8352]
	call resolve_redirect_location
	mov r14d, 4
	test eax, eax
	je .L71a40
.L71999:
	cmp byte ptr [r12 + 29], 0
	je .L71aa0
	vmovups xmm0, xmmword ptr [r12 + 30]
	vmovaps xmmword ptr [rbp - 80], xmm0
	test r14d, r14d
	jne .L71ba5
	jmp .L71af0
	nop
.L719c0:
	mov rsi, qword ptr [rbp - 88]
	mov rdi, r13
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .L7196d
	mov rdi, qword ptr [rbp - 88]
	mov esi, 8192
	lea rdx, [rip + aS]
	mov rcx, r13
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	sub rsp, 16
	vxorps xmm0, xmm0, xmm0
	mov rdi, r15
	mov rsi, r13
	mov rdx, r13
	xor r8d, r8d
	lea r9, [rbp - 48]
	vmovups xmmword ptr [rsp], xmm0
	mov ecx, dword ptr [rbp - 44]
	call download_stream_data
	add rsp, 16
	test eax, eax
	je .L7196d
	mov rcx, qword ptr [rbp - 88]
	mov r14d, eax
	mov byte ptr [rcx], 0
	test r14d, r14d
	jne .L71ba5
	jmp .L71af0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L71a40:
	lea r14, [rbp - 8352]
	lea rsi, [r15 + 115112]
	mov rdi, r14
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .L71c1f
	lea rdi, [r15 + 160]
	mov rsi, r14
	lea rdx, [rbp - 16544]
	lea rcx, [rbp - 108]
	lea r8, [r15 + 16]
	call open_http_request
	test eax, eax
	je .L71c27
	mov ecx, dword ptr [rbp - 108]
	mov r14d, eax
	mov dword ptr [r15 + 40], ecx
	jmp .L71999
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L71aa0:
	mov rax, rbx
	mov qword ptr [rbp - 80], 0
	shr rax, 56
	mov byte ptr [rbp - 72], al
	mov rax, rbx
	shr rax, 48
	mov byte ptr [rbp - 71], al
	mov rax, rbx
	shr rax, 40
	mov byte ptr [rbp - 70], al
	mov rax, rbx
	shr rax, 32
	mov byte ptr [rbp - 69], al
	mov eax, ebx
	shr eax, 24
	mov byte ptr [rbp - 68], al
	mov eax, ebx
	shr eax, 16
	mov byte ptr [rbp - 67], al
	mov byte ptr [rbp - 66], bh
	mov byte ptr [rbp - 65], bl
	test r14d, r14d
	jne .L71ba5
	nop
.L71af0:
	mov rsi, qword ptr [r12]
	mov rdi, qword ptr [rbp - 104]
	mov rdx, r13
	mov r14, r13
	call resolve_redirect_location
	test eax, eax
	jne .L71d7b
	vmovaps xmm0, xmmword ptr [rbp - 80]
	lea rcx, [r15 + 123304]
	lea r10, [rbp - 80]
	mov rdi, r15
	mov rsi, r14
	mov rdx, r14
	lea r9, [rbp - 48]
	vmovaps xmmword ptr [rbp - 160], xmm0
	mov rax, qword ptr [r12 + 16]
	test rax, rax
	cmovne rax, rcx
	mov ecx, dword ptr [rbp - 44]
	xor r8d, r8d
	push r10
	push rax
	call download_stream_data
	add rsp, 16
	mov r14d, eax
	mov eax, dword ptr [r15 + 16]
	test r14d, r14d
	je .L71bd0
	or eax, dword ptr [rbp - 48]
	jne .L71ba5
	vmovaps xmm0, xmmword ptr [rbp - 160]
	lea rcx, [r15 + 123304]
	lea r10, [rbp - 80]
	mov rdi, r15
	mov rdx, r13
	mov rsi, r13
	lea r9, [rbp - 48]
	vmovaps xmmword ptr [rbp - 80], xmm0
	mov rax, qword ptr [r12 + 16]
	test rax, rax
	cmovne rax, rcx
	mov ecx, dword ptr [rbp - 44]
	xor r8d, r8d
	push r10
	push rax
	call download_stream_data
	add rsp, 16
	mov r14d, eax
.L71ba5:
	lea rax, [r15 + 16]
	cmp dword ptr [rax], 0
	jne .L71d76
	test r14d, r14d
	je .L71bd8
	mov rdx, qword ptr [rbp + 16]
	mov eax, dword ptr [rdx]
	lea ecx, [rax + 1]
	mov dword ptr [rdx], ecx
	cmp eax, 1
	jle .L71be2
	jmp .L71d81
	.byte 0x0f,0x1f,0x40,0x00
.L71bd0:
	test eax, eax
	jne .L71d76
.L71bd8:
	mov rax, qword ptr [rbp + 16]
	mov dword ptr [rax], 0
.L71be2:
	mov rax, qword ptr [rbp - 128]
	mov rcx, qword ptr [rbp + 24]
	inc rbx
	mov qword ptr [rax], rbx
	mov dword ptr [rcx], 1
	cmp rbx, qword ptr [rbp - 136]
	jae .L71d88
	mov rsi, qword ptr [rbp - 120]
	mov rax, qword ptr [rsi + 32]
	mov ecx, dword ptr [rsi + 40]
	add rcx, rax
	cmp rbx, rcx
	jb .L71920
	jmp .L71d88
.L71c1f:
	xor r14d, r14d
	jmp .L71999
.L71c27:
	xor r14d, r14d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L71c30:
	lea rax, [r15 + 160]
	cmp dword ptr [rax], 0
	js .L71cda
	mov edi, dword ptr [r15 + 160]
	mov edx, 16
	mov esi, r14d
	lea rax, [r15 + 123304]
	sub edx, r14d
	add rsi, rax
	call qword ptr [rip + data_401a640]
	mov ecx, dword ptr [r15 + 168]
	lea edx, [rcx + 1]
	mov dword ptr [r15 + 168], edx
	mov dword ptr [r15 + 176], eax
	test eax, eax
	jle .L71cec
	add dword ptr [r15 + 172], eax
	add r14d, eax
	cmp r14d, 16
	jl .L71c30
	mov dl, 1
	jne .L71cee
	lea rax, [r15 + 160]
	cmp dword ptr [rax], 0
	js .L71d52
	mov edi, dword ptr [r15 + 160]
	mov edx, 1
	lea rsi, [rbp - 49]
	call qword ptr [rip + data_401a640]
	inc dword ptr [r15 + 168]
	mov dword ptr [r15 + 176], eax
	test eax, eax
	jle .L71d6c
	add dword ptr [r15 + 172], eax
	jmp .L71d67
.L71cda:
	inc dword ptr [r15 + 168]
	mov dword ptr [r15 + 176], 4294967295
.L71cec:
	mov dl, 1
.L71cee:
	lea rax, [r15 + 160]
	mov edi, dword ptr [rax]
	mov dword ptr [rax], 4294967295
	test edi, edi
	js .L71d1a
	mov r14d, edx
	call qword ptr [rip + data_401a650]
	mov edi, dword ptr [r15 + 164]
	call qword ptr [rip + http_delete_connection]
	mov edx, r14d
.L71d1a:
	mov r14d, 4
	test dl, dl
	jne .L71999
	mov esi, 8192
	lea rdi, [r15 + 115112]
	lea rdx, [rip + aS]
	lea rcx, [rbp - 8352]
	xor eax, eax
	xor r14d, r14d
	call qword ptr [rip + snprintf_ptr]
	jmp .L71999
.L71d52:
	add ecx, 2
	mov dword ptr [r15 + 168], ecx
	mov dword ptr [r15 + 176], 4294967295
.L71d67:
	mov eax, 4294967295
.L71d6c:
	test eax, eax
	setne dl
	jmp .L71cee
.L71d76:
	xor r14d, r14d
	jmp .L71d81
.L71d7b:
	mov r14d, 4
.L71d81:
	mov eax, r14d
	mov qword ptr [rbp - 96], rax
.L71d88:
	mov rax, qword ptr [rbp - 96]
	add rsp, 16504
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size feed_separate_sound_segments, . - feed_separate_sound_segments
.endif

// Downloads and parses a playlist again with retries.
.ifndef FROM_C_reload_hls_playlist
	.section .text.reload_hls_playlist,"ax",@progbits
	.globl reload_hls_playlist
	.type reload_hls_playlist,@function
reload_hls_playlist:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r12, qword ptr [rip + usleep_ptr]
	mov rax, rsi
	mov r15, rdi
	xor r13d, r13d
	mov ebx, 4294967196
	mov qword ptr [rbp - 48], r9
	mov qword ptr [rbp - 72], r8
	mov qword ptr [rbp - 80], rcx
	mov qword ptr [rbp - 64], rdx
	mov qword ptr [rbp - 56], rsi
	jmp .L71df6
	.byte 0x0f,0x1f,0x40,0x00
.L71de0:
	inc r13d
	cmp dword ptr [r15 + 16], 0
	mov rdx, qword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 56]
	jne .L71e8e
.L71df6:
	vxorps xmm0, xmm0, xmm0
	mov rsi, qword ptr [rbp - 80]
	test r13b, 1
	mov rdi, r15
	vmovups xmmword ptr [rsp], xmm0
	mov r8, qword ptr [rbp - 72]
	cmove rsi, rax
	xor ecx, ecx
	xor r9d, r9d
	call download_stream_data
	mov r14d, eax
	test eax, eax
	jne .L71e40
	mov rdi, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 48]
	call parse_hls_playlist
	test eax, eax
	jne .L71e40
	mov rax, qword ptr [rbp - 48]
	cmp dword ptr [rax], 0
	je .L71e9f
	nop dword ptr [rax]
.L71e40:
	cmp dword ptr [r15 + 16], 0
	jne .L71e8e
	cmp r13d, 4
	je .L71e82
	mov r14d, 1010
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L71e60:
	cmp dword ptr [r15 + 16], 0
	jne .L71de0
	mov edi, 10000
	call r12
	add r14d, -10
	cmp r14d, 10
	ja .L71e60
	jmp .L71de0
.L71e82:
	test r14d, r14d
	mov ebx, 4
	cmovne ebx, r14d
.L71e8e:
	mov eax, ebx
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L71e9f:
	mov rcx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	cmp rdi, rcx
	je .L71ec4
	lea rdx, [rip + aS]
	mov esi, 8192
	xor eax, eax
	xor ebx, ebx
	call qword ptr [rip + snprintf_ptr]
	jmp .L71e8e
.L71ec4:
	xor ebx, ebx
	jmp .L71e8e
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size reload_hls_playlist, . - reload_hls_playlist
.endif

// Returns the quoted value of a named playlist attribute.
.ifndef FROM_C_find_hls_attribute
	.section .text.find_hls_attribute,"ax",@progbits
	.globl find_hls_attribute
	.type find_hls_attribute,@function
find_hls_attribute:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rdi
	mov rdi, rsi
	mov rbx, rsi
	call qword ptr [rip + strlen_ptr]
	mov rdi, r15
	mov rsi, rbx
	mov r14, rax
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L71f7c
	mov r12, qword ptr [rip + strstr_ptr]
	movabs r13, 288247972632723456
	jmp .L71f38
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L71f20:
	cmp byte ptr [rax + r14], 61
	je .L71f4f
.L71f27:
	add rax, r14
	mov rsi, rbx
	mov rdi, rax
	call r12
	test rax, rax
	je .L71f7c
.L71f38:
	cmp rax, r15
	je .L71f20
	movzx ecx, byte ptr [rax - 1]
	cmp rcx, 58
	ja .L71f27
	bt r13, rcx
	jb .L71f20
	jmp .L71f27
.L71f4f:
	cmp byte ptr [rax + r14 + 1], 34
	jne .L71f7c
	add rax, r14
	mov esi, 34
	add rax, 2
	mov rdi, rax
	mov rbx, rax
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L71f7c
	mov byte ptr [rax], 0
	mov rax, rbx
	jmp .L71f7e
.L71f7c:
	xor eax, eax
.L71f7e:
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
	.size find_hls_attribute, . - find_hls_attribute
.endif

// Converts a 0x hex string into 16 bytes.
.ifndef FROM_C_parse_hex_key_value
	.section .text.parse_hex_key_value,"ax",@progbits
	.globl parse_hex_key_value
	.type parse_hex_key_value,@function
parse_hex_key_value:
	mov eax, 4294967295
	test rdi, rdi
	je .L7204c
	cmp byte ptr [rdi], 48
	jne .L7204c
	movzx ecx, byte ptr [rdi + 1]
	and cl, -33
	cmp cl, 88
	jne .L7204c
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rsi
	mov rbx, rdi
	add rdi, 2
	lea rsi, [rip + a0123456789abcd_2]
	call qword ptr [rip + strspn_ptr]
	mov rdx, rax
	mov eax, 4294967295
	lea rcx, [rdx - 33]
	cmp rcx, -32
	jb .L72048
	vxorps xmm0, xmm0, xmm0
	mov rsi, r14
	xor eax, eax
	xor edi, edi
	xor r8d, r8d
	mov r9, rbx
	vmovups xmmword ptr [r14], xmm0
	nop dword ptr [rax]
.L72000:
	movzx ecx, byte ptr [r9 + rdx + 1]
	mov rbx, r8
	mov r11d, ecx
	lea r10d, [rcx - 48]
	or r11b, 32
	add r11b, -87
	cmp cl, 58
	movzx ecx, r10b
	movzx r10d, r11b
	mov r11, rsi
	cmovl r10d, ecx
	mov ecx, edi
	shr rbx
	inc r8
	add dil, 4
	and cl, 4
	sub r11, rbx
	shl r10b, cl
	or byte ptr [r11 + 15], r10b
	dec rdx
	jne .L72000
.L72048:
	pop rbx
	pop r14
	pop rbp
.L7204c:
	ret
	int3
	int3
	int3
	.size parse_hex_key_value, . - parse_hex_key_value
.endif

// Decoder callback that reads from the video download ring.
.ifndef FROM_C_read_video_stream_buffer
	.section .text.read_video_stream_buffer,"ax",@progbits
	.globl read_video_stream_buffer
	.type read_video_stream_buffer,@function
read_video_stream_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdi
	test edx, edx
	js .L720c5
	mov eax, dword ptr [r14 + 73980]
	mov r15, rsi
	mov ecx, dword ptr [r14 + 73976]
	mov esi, dword ptr [r14 + 73976]
	cmp dword ptr [r14 + 16], 0
	mov ebx, 4294967295
	jne .L720e2
	sub eax, ecx
	mov r12d, edx
	cmp edx, eax
	cmovb eax, edx
	test eax, eax
	je .L720f3
.L72097:
	and esi, 4194303
	mov ebx, 4194304
	mov rdi, r15
	sub ebx, esi
	cmp eax, ebx
	cmovb ebx, eax
	add rsi, qword ptr [r14 + 73968]
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	add dword ptr [r14 + 73976], ebx
	jmp .L720e2
.L720c5:
	cmp dword ptr [r14 + 73984], 0
	mov ebx, 1073741824
	jne .L720e2
	mov ebx, dword ptr [r14 + 73980]
	sub ebx, dword ptr [r14 + 73976]
.L720e2:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L720f3:
	mov r13, qword ptr [rip + usleep_ptr]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L72100:
	cmp dword ptr [r14 + 73984], 0
	je .L7211a
	mov eax, dword ptr [r14 + 73980]
	cmp eax, dword ptr [r14 + 73976]
	je .L72150
.L7211a:
	mov edi, 3000
	call r13
	mov eax, dword ptr [r14 + 73980]
	mov ecx, dword ptr [r14 + 73976]
	mov esi, dword ptr [r14 + 73976]
	cmp dword ptr [r14 + 16], 0
	jne .L720e2
	sub eax, ecx
	cmp r12d, eax
	cmovb eax, r12d
	test eax, eax
	je .L72100
	jmp .L72097
.L72150:
	xor ebx, ebx
	jmp .L720e2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size read_video_stream_buffer, . - read_video_stream_buffer
.endif

// Decoder callback that reads from the sound download ring.
.ifndef FROM_C_read_sound_stream_buffer
	.section .text.read_sound_stream_buffer,"ax",@progbits
	.globl read_sound_stream_buffer
	.type read_sound_stream_buffer,@function
read_sound_stream_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	test edx, edx
	je .L7223a
	js .L72243
	mov eax, dword ptr [rbx + 74124]
	mov r15, rsi
	mov ecx, dword ptr [rbx + 74120]
	mov esi, dword ptr [rbx + 74120]
	cmp dword ptr [rbx + 16], 0
	mov r14d, 4294967295
	jne .L72260
	mov r12d, edx
	cmp eax, ecx
	jne .L721ff
	mov r13, qword ptr [rip + usleep_ptr]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L721c0:
	cmp dword ptr [rbx + 74128], 0
	je .L721db
	mov eax, dword ptr [rbx + 74124]
	cmp eax, dword ptr [rbx + 74120]
	je .L72272
.L721db:
	mov edi, 3000
	call r13
	mov eax, dword ptr [rbx + 74124]
	mov ecx, dword ptr [rbx + 74120]
	mov esi, dword ptr [rbx + 74120]
	cmp dword ptr [rbx + 16], 0
	jne .L72260
	cmp eax, ecx
	je .L721c0
.L721ff:
	sub eax, ecx
	and esi, 1048575
	mov r14d, 1048576
	mov rdi, r15
	cmp r12d, eax
	cmovb eax, r12d
	sub r14d, esi
	cmp eax, r14d
	cmovb r14d, eax
	add rsi, qword ptr [rbx + 74112]
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	add dword ptr [rbx + 74120], r14d
	jmp .L72260
.L7223a:
	mov r14d, dword ptr [rbx + 74132]
	jmp .L72260
.L72243:
	cmp dword ptr [rbx + 74128], 0
	mov r14d, 1073741824
	jne .L72260
	mov r14d, dword ptr [rbx + 74124]
	sub r14d, dword ptr [rbx + 74120]
.L72260:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L72272:
	xor r14d, r14d
	jmp .L72260
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size read_sound_stream_buffer, . - read_sound_stream_buffer
.endif

// Runs the movie player: takes menu commands, starts decoder threads and writes state.
.ifndef FROM_C_service_movie_playback_8df00
	.section .text.service_movie_playback_8df00,"ax",@progbits
	.globl service_movie_playback_8df00
	.type service_movie_playback_8df00,@function
service_movie_playback_8df00:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	mov r15, rdi
	lea rsi, [rbp - 272]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 264]
	imul rax, qword ptr [rbp - 272], 1000000
	movabs r13, 2361183241434822607
	shr rdx, 3
	mulx rdx, rdx, r13
	shr rdx, 4
	add rdx, rax
	shr rdx, 3
	mulx rbx, rbx, r13
	mov r14, qword ptr [rip + tv_next_open_at_v1003]
	shr rbx, 4
	cmp qword ptr [rip + tv_video_stream_v1003], 0
	jne .L8df80
	cmp r14, rbx
	jbe .L8df80
	sub r14d, ebx
	jmp .L8f79e
.L8df80:
	cmp r14, rbx
	ja .L8e019
	lea rax, [rbx + 250]
	mov qword ptr [rip + tv_next_open_at_v1003], rax
	mov r12, qword ptr [rip + tv_video_decoder_v1003]
	test r12, r12
	je .L8dfea
	cmp dword ptr [r12 + 20], 0
	je .L8dfea
	cmp dword ptr [r12 + 24], 0
	je .L8dfea
	mov rdi, qword ptr [r12]
	mov r13, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call r13
	mov rdi, qword ptr [r12 + 8]
	xor esi, esi
	call r13
	mov rdi, r12
	movabs r13, 2361183241434822607
	call free_tv_stream
	mov qword ptr [rip + tv_video_decoder_v1003], 0
.L8dfea:
	add r15, 65408
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L8e030
	lea rsi, [rbp - 272]
	mov rdi, r15
	mov edx, 16
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	je .L8e04e
	jmp .L8e0a9
.L8e019:
	mov rax, qword ptr [rip + tv_channel_mark_address_v1003]
	test rax, rax
	jne .L8e081
.L8e025:
	mov r14d, 250
	jmp .L8f79e
.L8e030:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 272]
	mov rsi, r15
	mov ecx, 16
	call read_game_memory_81670
	test eax, eax
	jne .L8e0a9
.L8e04e:
	cmp dword ptr [rbp - 272], 827151956
	jne .L8e0a9
	mov rax, qword ptr [rbp - 264]
	cmp rax, 65536
	jb .L8e0a9
	mov ecx, eax
	and ecx, 4095
	jne .L8e0a9
	cmp rax, qword ptr [rip + tv_channel_mark_address_v1003]
	jne .L8e0bf
.L8e07c:
	test rax, rax
	je .L8e025
.L8e081:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L8e177
	lea rsi, [rbp - 272]
	mov rdi, rax
	mov edx, 124
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L8e191
.L8e0a9:
	xor eax, eax
	mov qword ptr [rbp - 264], 0
	cmp rax, qword ptr [rip + tv_channel_mark_address_v1003]
	je .L8e07c
.L8e0bf:
	mov r12, qword ptr [rip + tv_video_stream_v1003]
	test r12, r12
	je .L8e158
	mov dword ptr [r12 + 16], 1
	mov edi, dword ptr [r12 + 160]
	mov rax, qword ptr [rip + data_4df0b68]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L8e0fb
	call rax
.L8e0fb:
	mov qword ptr [rip + tv_video_stream_v1003], 0
	mov r15, qword ptr [rip + tv_video_decoder_v1003]
	test r15, r15
	je .L8e140
	mov qword ptr [rbp - 48], rbx
	mov rbx, r13
	mov rdi, qword ptr [r15]
	mov r13, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call r13
	mov rdi, qword ptr [r15 + 8]
	xor esi, esi
	call r13
	mov r13, rbx
	mov rbx, qword ptr [rbp - 48]
	mov rdi, r15
	call free_tv_stream
.L8e140:
	mov rax, qword ptr [rbp - 264]
	mov qword ptr [rip + tv_video_decoder_v1003], r12
	mov dword ptr [rip + tv_playback_flags_v1003], 0
.L8e158:
	mov qword ptr [rip + tv_channel_mark_address_v1003], rax
	mov dword ptr [rip + tv_publish_state_v1003], 0
	test rax, rax
	jne .L8e081
	jmp .L8e025
.L8e177:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 272]
	mov rsi, rax
	mov ecx, 124
	call read_game_memory_81670
.L8e191:
	vmovd xmm0, eax
	vpinsrd xmm0, xmm0, dword ptr [rbp - 272], 1
	vpunpcklqdq xmm0, xmm0, xmmword ptr [rbp - 268]
	vpxor xmm0, xmm0, xmmword ptr [rip + television_block_ab8680]
	vptest xmm0, xmm0
	jne .L8e210
	cmp dword ptr [rbp - 232], 966656
	jne .L8e210
	cmp dword ptr [rbp - 228], 131072
	jne .L8e210
	movzx eax, word ptr [rbp - 236]
	cmp ax, 1024
	ja .L8e210
	movzx ecx, word ptr [rbp - 234]
	lea edx, [rcx - 1025]
	cmp dx, 64527
	jb .L8e210
	cmp ax, 16
	jb .L8e210
	movzx ecx, cx
	movzx eax, ax
	imul eax, ecx
	mov ecx, eax
	shr ecx
	add ecx, eax
	cmp ecx, 966657
	jb .L8e2c4
.L8e210:
	cmp dword ptr [rip + tv_publish_state_v1003], 0
	je .L8e227
	lea rdi, [rip + aBlockControlPa]
	xor eax, eax
	call log_tv_message_947f0
.L8e227:
	mov r14, qword ptr [rip + tv_video_stream_v1003]
	test r14, r14
	je .L8e2a5
	mov dword ptr [r14 + 16], 1
	mov edi, dword ptr [r14 + 160]
	mov rax, qword ptr [rip + data_4df0b68]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L8e25d
	call rax
.L8e25d:
	mov qword ptr [rip + tv_video_stream_v1003], 0
	mov rbx, qword ptr [rip + tv_video_decoder_v1003]
	test rbx, rbx
	je .L8e294
	mov rdi, qword ptr [rbx]
	mov r15, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call r15
	mov rdi, qword ptr [rbx + 8]
	xor esi, esi
	call r15
	mov rdi, rbx
	call free_tv_stream
.L8e294:
	mov qword ptr [rip + tv_video_decoder_v1003], r14
	mov dword ptr [rip + tv_playback_flags_v1003], 0
.L8e2a5:
	mov dword ptr [rip + tv_publish_state_v1003], 0
	mov dword ptr [rip + television_data_367a6b4], 4294967294
	mov r14d, 250
	jmp .L8f79e
.L8e2c4:
	cmp dword ptr [rip + tv_publish_state_v1003], 0
	jne .L8e3bc
	mov eax, dword ptr [rbp - 260]
	mov ecx, dword ptr [rbp - 240]
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rip + television_data_367a578], ymm0
	vmovdqu ymmword ptr [rip + tv_status_block_b_v1003], ymm0
	vmovdqu ymmword ptr [rip + tv_status_block_e_v1003], ymm0
	vmovdqu ymmword ptr [rip + tv_status_block_d_v1003], ymm0
	vmovdqu ymmword ptr [rip + tv_status_block_c_v1003], ymm0
	vmovdqu ymmword ptr [rip + tv_status_block_a_v1003], ymm0
	vpcmpeqd ymm0, ymm0, ymm0
	vmovdqu ymmword ptr [rip + tv_published_block_e_v1003], ymm0
	vmovdqu ymmword ptr [rip + tv_published_block_a_v1003], ymm0
	vmovdqu ymmword ptr [rip + tv_published_block_b_v1003], ymm0
	vmovdqu ymmword ptr [rip + tv_published_block_c_v1003], ymm0
	vmovdqu ymmword ptr [rip + television_block_367a5f8], ymm0
	vmovdqu ymmword ptr [rip + television_data_367a634], ymm0
	mov dword ptr [rip + television_data_367a504], 4294967295
	mov dword ptr [rip + tv_publish_state_v1003], 1
	mov dword ptr [rip + television_data_367a6b4], 4294967294
	mov dword ptr [rip + tv_last_request_serial_v1003], ecx
	mov dword ptr [rip + tv_playback_thread_value_v1003], eax
	mov qword ptr [rip + tv_stream_started_at_v1003], rbx
	vzeroupper
	call load_tv_channel_list
	movabs rax, 9987511892
	mov dword ptr [rip + television_data_367a4e8], 0
	movzx edx, word ptr [rbp - 236]
	movzx ecx, word ptr [rbp - 234]
	lea rdi, [rip + aBlock0xLxTaken]
	mov qword ptr [rip + tv_status_block_a_v1003], rax
	xor eax, eax
	mov rsi, qword ptr [rip + tv_channel_mark_address_v1003]
	call log_tv_message_947f0
.L8e3bc:
	mov eax, dword ptr [rbp - 260]
	cmp eax, dword ptr [rip + tv_playback_thread_value_v1003]
	je .L8e3d7
	mov dword ptr [rip + tv_playback_thread_value_v1003], eax
	mov qword ptr [rip + tv_stream_started_at_v1003], rbx
.L8e3d7:
	cmp r14, rbx
	ja .L8e3e2
	inc dword ptr [rip + television_data_367a4e4]
.L8e3e2:
	mov eax, dword ptr [rbp - 240]
	cmp eax, dword ptr [rip + tv_last_request_serial_v1003]
	je .L8e487
	mov dword ptr [rip + tv_last_request_serial_v1003], eax
	mov r15, qword ptr [rip + tv_video_stream_v1003]
	test r15, r15
	je .L8e478
	mov dword ptr [r15 + 16], 1
	mov edi, dword ptr [r15 + 160]
	mov rax, qword ptr [rip + data_4df0b68]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L8e430
	call rax
.L8e430:
	mov qword ptr [rip + tv_video_stream_v1003], 0
	mov r14, qword ptr [rip + tv_video_decoder_v1003]
	test r14, r14
	je .L8e467
	mov rdi, qword ptr [r14]
	mov r12, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call r12
	mov rdi, qword ptr [r14 + 8]
	xor esi, esi
	call r12
	mov rdi, r14
	call free_tv_stream
.L8e467:
	mov qword ptr [rip + tv_video_decoder_v1003], r15
	mov dword ptr [rip + tv_playback_flags_v1003], 0
.L8e478:
	mov dword ptr [rip + television_data_367a6b4], 4294967294
	call load_tv_channel_list
.L8e487:
	cmp dword ptr [rbp - 256], 0
	mov rax, rbx
	mov r12d, 4294967295
	setne cl
	sub rax, qword ptr [rip + tv_stream_started_at_v1003]
	cmp rax, 3000
	setb al
	and al, cl
	cmp al, 1
	jne .L8e4e8
	mov ecx, dword ptr [rip + television_data_367a4f8]
	test ecx, ecx
	je .L8e4e8
	mov edx, dword ptr [rbp - 252]
	mov esi, dword ptr [rbp - 244]
	test edx, edx
	setns dil
	cmp edx, ecx
	setb cl
	and cl, dil
	and cl, 1
	cmp cl, 1
	sbb ecx, ecx
	or ecx, edx
	cmp esi, dword ptr [rip + television_data_367a4f4]
	cmove r12d, ecx
.L8e4e8:
	mov r15, qword ptr [rip + tv_video_stream_v1003]
	test r15, r15
	je .L8e518
	movzx ecx, word ptr [rbp - 236]
	cmp dword ptr [r15 + 48], ecx
	jne .L8e50e
	movzx ecx, word ptr [rbp - 234]
	cmp dword ptr [r15 + 52], ecx
	je .L8e518
.L8e50e:
	mov dword ptr [rip + television_data_367a6b4], 4294967294
.L8e518:
	cmp dword ptr [rip + television_data_367a4f8], 0
	mov ecx, dword ptr [rip + television_data_367a6b4]
	setne dl
	test al, dl
	je .L8e658
	cmp r12d, ecx
	jne .L8e550
	test r12d, r12d
	js .L8e71e
	mov eax, dword ptr [rbp - 248]
	cmp eax, dword ptr [rip + television_data_367a6bc]
	je .L8e71e
.L8e550:
	test r15, r15
	je .L8e5d9
	mov dword ptr [r15 + 16], 1
	mov edi, dword ptr [r15 + 160]
	mov rax, qword ptr [rip + data_4df0b68]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L8e583
	call rax
.L8e583:
	mov qword ptr [rip + tv_video_stream_v1003], 0
	mov r14, qword ptr [rip + tv_video_decoder_v1003]
	test r14, r14
	je .L8e5c8
	mov qword ptr [rbp - 48], rbx
	mov rbx, r13
	mov rdi, qword ptr [r14]
	mov r13, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call r13
	mov rdi, qword ptr [r14 + 8]
	xor esi, esi
	call r13
	mov r13, rbx
	mov rbx, qword ptr [rbp - 48]
	mov rdi, r14
	call free_tv_stream
.L8e5c8:
	mov qword ptr [rip + tv_video_decoder_v1003], r15
	mov dword ptr [rip + tv_playback_flags_v1003], 0
.L8e5d9:
	vmovss xmm1, dword ptr [rbp - 248]
	vmovd xmm0, r12d
	mov eax, dword ptr [rbp - 248]
	mov qword ptr [rip + tv_retry_at_v1003], 0
	vshufps xmm0, xmm0, xmm1, 17
	vmovups xmmword ptr [rip + tv_queued_entry_v1003], xmm0
	mov dword ptr [rip + television_data_367a504], r12d
	mov dword ptr [rip + television_data_367a508], eax
	mov qword ptr [rip + television_data_367a4ec], 0
	test r12d, r12d
	js .L8e714
	mov dword ptr [rip + television_data_367a4e8], 3
	inc dword ptr [rip + tv_status_block_c_v1003]
	vxorps xmm0, xmm0, xmm0
	mov byte ptr [rip + television_data_367a558], 0
	mov qword ptr [rip + television_data_367a530], 0
	vmovups xmmword ptr [rip + television_data_367a520], xmm0
	jmp .L8e71e
.L8e658:
	movzx r12d, al
	cmp ecx, -2
	jne .L8e66e
	cmp dword ptr [rip + television_data_367a4e8], r12d
	je .L8e71e
.L8e66e:
	test r15, r15
	je .L8e6f7
	mov dword ptr [r15 + 16], 1
	mov edi, dword ptr [r15 + 160]
	mov rax, qword ptr [rip + data_4df0b68]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L8e6a1
	call rax
.L8e6a1:
	mov qword ptr [rip + tv_video_stream_v1003], 0
	mov r14, qword ptr [rip + tv_video_decoder_v1003]
	test r14, r14
	je .L8e6e6
	mov qword ptr [rbp - 48], rbx
	mov rbx, r13
	mov rdi, qword ptr [r14]
	mov r13, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call r13
	mov rdi, qword ptr [r14 + 8]
	xor esi, esi
	call r13
	mov r13, rbx
	mov rbx, qword ptr [rbp - 48]
	mov rdi, r14
	call free_tv_stream
.L8e6e6:
	mov qword ptr [rip + tv_video_decoder_v1003], r15
	mov dword ptr [rip + tv_playback_flags_v1003], 0
.L8e6f7:
	mov dword ptr [rip + television_data_367a6b4], 4294967294
	mov dword ptr [rip + television_data_367a4e8], r12d
	mov dword ptr [rip + television_data_367a504], 4294967295
	jmp .L8e71e
.L8e714:
	mov dword ptr [rip + television_data_367a4e8], 2
.L8e71e:
	mov r15, qword ptr [rip + tv_video_stream_v1003]
	test r15, r15
	je .L8e772
	cmp dword ptr [r15 + 24], 0
	je .L8e775
	cmp dword ptr [r15 + 20], 0
	jne .L8e775
	cmp dword ptr [r15 + 16], 0
	jne .L8e775
	mov dword ptr [r15 + 16], 1
	mov edi, dword ptr [r15 + 160]
	mov rax, qword ptr [rip + data_4df0b68]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L8e775
	call rax
	mov r15, qword ptr [rip + tv_video_stream_v1003]
	jmp .L8e775
.L8e772:
	xor r15d, r15d
.L8e775:
	lea rsi, [rbp - 112]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 104]
	shr rdx, 3
	mulx r13, r13, r13
	mov rcx, qword ptr [rip + tv_channel_table_v1003]
	test rcx, rcx
	je .L8e8b2
	mov edi, dword ptr [rip + television_data_367a6b4]
	mov edx, dword ptr [rip + tv_first_entry_index_v1003]
	mov eax, edi
	sub eax, edx
	jl .L8e8b2
	add edx, dword ptr [rip + tv_current_entry_info_v1003]
	cmp edi, edx
	jae .L8e8b2
	cmp edi, dword ptr [rcx + 149504]
	jae .L8e8b2
	movsxd rdx, edi
	shl rdx, 6
	cmp byte ptr [rcx + rdx + 2102], 5
	jne .L8e8b2
	imul r12, qword ptr [rbp - 112], 1000000
	mov ecx, dword ptr [rip + television_data_367a73c]
	cmp edi, ecx
	jne .L8e806
	mov edx, dword ptr [rip + television_data_367a6bc]
	cmp edx, dword ptr [rip + television_int_367a754]
	je .L8e84a
.L8e806:
	cmp ecx, -2
	jne .L8e81a
	mov ecx, dword ptr [rbp - 152]
	shr ecx, 8
	mov dword ptr [rip + tv_last_time_step_v1003], ecx
.L8e81a:
	mov ecx, dword ptr [rip + television_data_367a6bc]
	mov dword ptr [rip + television_data_367a73c], edi
	cdqe
	xor edx, edx
	mov dword ptr [rip + television_int_367a754], ecx
	mov rcx, qword ptr [rip + tv_resume_positions_v1003]
	movsxd rax, dword ptr [rcx + 4*rax]
	mov rcx, rbx
	imul rsi, rax, 1000
	call play_movie
.L8e84a:
	mov ecx, dword ptr [rip + tv_playback_flags_v1003]
	test r15, r15
	setne al
	test ecx, ecx
	setne dl
	test al, dl
	je .L8eea6
	xor edx, edx
	cmp dword ptr [rbp - 216], 0
	mov rax, -14400
	mov rsi, qword ptr [rip + tv_requested_start_ms_v1003]
	cmove rax, rdx
	add rax, qword ptr [rip + tv_audio_samples_written_v1003]
	movabs rdx, 3074457345618258603
	imul rdx
	mov r14, rdx
	mov rax, rdx
	shr rax, 63
	sar r14, 3
	add r14, rax
	add r14, rsi
	mov qword ptr [rip + tv_position_ms_v1003], r14
	jmp .L8eeb4
.L8e8b2:
	movsxd rsi, dword ptr [rip + television_data_367a738]
	test rsi, rsi
	jns .L8e8cb
	cmp dword ptr [rip + television_data_367a73c], -2
	je .L8e993
.L8e8cb:
	test esi, esi
	js .L8e95c
	movabs rax, 2361183241434822607
	mov rdi, qword ptr [rip + tv_resume_positions_v1003]
	movsxd r8, dword ptr [rip + tv_first_entry_index_v1003]
	imul qword ptr [rip + tv_position_ms_v1003]
	mov rcx, rdx
	mov rax, rdx
	mov rdx, qword ptr [rip + tv_video_stream_v1003]
	shr rax, 63
	sar rcx, 7
	add rcx, rax
	test rdx, rdx
	je .L8e936
	cmp dword ptr [rdx + 28], 0
	je .L8e936
	movabs rax, 4835703278458516699
	imul qword ptr [rdx + 144]
	mov rax, rdx
	sar rdx, 18
	shr rax, 63
	add rdx, rax
	jmp .L8e938
.L8e936:
	xor edx, edx
.L8e938:
	sub rsi, r8
	cmp ecx, 15
	jl .L8e955
	test rdx, rdx
	je .L8e957
	mov eax, ecx
	add rdx, -60
	and eax, 2147483647
	cmp rax, rdx
	jle .L8e957
.L8e955:
	xor ecx, ecx
.L8e957:
	cmp ecx, dword ptr [rdi + 4*rsi]
	jne .L8e967
.L8e95c:
	cmp dword ptr [rip + is_tv_playback_stopped_v1003], 0
	jne .L8e974
	jmp .L8e979
.L8e967:
	mov dword ptr [rdi + 4*rsi], ecx
	mov dword ptr [rip + is_tv_playback_stopped_v1003], 1
.L8e974:
	call save_movie_resume_positions_db220
.L8e979:
	vmovq xmm0, qword ptr [rip + television_long_ab8360]
	mov dword ptr [rip + television_data_367a748], 0
	vmovdqu xmmword ptr [rip + television_data_367a738], xmm0
.L8e993:
	movsxd r14, dword ptr [rip + television_data_367a6b4]
	mov r12, qword ptr [rip + tv_video_stream_v1003]
	mov dl, 1
	test r14, r14
	setns al
	test r12, r12
	setne cl
	and cl, al
	cmp cl, 1
	jne .L8e9f5
	cmp dword ptr [r12 + 20], 0
	je .L8e9f5
	cmp dword ptr [r12 + 24], 0
	je .L8e9f5
	mov r15d, dword ptr [r12 + 32]
	test r15d, r15d
	setg al
	cmp r15d, 6
	setne cl
	test al, cl
	jne .L8ea17
	mov eax, dword ptr [r12 + 36]
	test eax, eax
	setg cl
	cmp eax, 6
	setne dl
	test cl, dl
	je .L8ea06
	mov r15d, eax
	jmp .L8ea17
.L8e9f5:
	xor r13d, r13d
	test r13b, r13b
	je .L8eb36
	jmp .L8ec96
.L8ea06:
	test eax, eax
	mov ecx, 1
	cmovg ecx, eax
	test r15d, r15d
	cmovle r15d, ecx
.L8ea17:
	mov rax, qword ptr [rip + tv_channel_table_v1003]
	mov rdx, r14
	shl rdx, 6
	lea rcx, [rax + rdx + 2048]
	movzx edx, byte ptr [rax + rdx + 2103]
	mov eax, dword ptr [r12 + 44]
	test eax, eax
	je .L8ea4e
	movzx esi, byte ptr [rcx + 54]
	mov byte ptr [rcx + 54], al
	cmp sil, al
	sete sil
	jmp .L8ea51
.L8ea4e:
	mov sil, 1
.L8ea51:
	mov eax, dword ptr [rip + television_data_367a6b8]
	mov r8d, edx
	test eax, eax
	sete dil
	and r8b, -3
	add dil, dil
	or dil, r8b
	cmp dil, dl
	mov byte ptr [rcx + 55], dil
	sete cl
	test sil, cl
	jne .L8ea87
	mov edi, r14d
	call write_channel_name_to_game
	mov eax, dword ptr [rip + television_data_367a6b8]
.L8ea87:
	mov dword ptr [rip + television_data_367a4e8], 5
	mov dword ptr [rip + television_data_367a4ec], r15d
	mov esi, 2
	mov edi, 30
	mov ecx, dword ptr [r12 + 40]
	mov dword ptr [rip + television_data_367a4f0], ecx
	mov edx, dword ptr [rip + tv_queued_entry_v1003]
	cmp edx, 4
	shlx esi, esi, edx
	cmovge esi, edi
	inc edx
	xor r13d, r13d
	test eax, eax
	mov eax, 1
	cmovne edx, r13d
	cmove eax, esi
	mov dword ptr [rip + tv_queued_entry_v1003], edx
	mov edx, r15d
	mov dword ptr [rip + television_data_367a6b8], 0
	and edx, -2
	cmp edx, 4
	mov edx, r15d
	cmove eax, edi
	lea rdi, [rip + aPlayEntryDStop]
	movsxd r8, eax
	imul rax, r8, 1000
	add rax, rbx
	mov qword ptr [rip + tv_retry_at_v1003], rax
	xor eax, eax
	mov esi, dword ptr [rip + television_data_367a6b4]
	call log_tv_message_947f0
	call stop_tv_stream
	mov r14d, dword ptr [rip + television_data_367a6b4]
	mov dl, 1
.L8eb26:
	mov r12, qword ptr [rip + tv_video_stream_v1003]
	test r13b, r13b
	jne .L8ec96
.L8eb36:
	test r14d, r14d
	js .L8ec96
	test r12, r12
	jne .L8ec96
	cmp qword ptr [rip + tv_video_decoder_v1003], 0
	jne .L8ec96
	cmp rbx, qword ptr [rip + tv_retry_at_v1003]
	jb .L8ec96
	mov dword ptr [rip + television_data_367a4e8], 3
	mov dword ptr [rip + tv_playback_flags_v1003], 0
	mov dword ptr [rip + has_tv_entry_started_v1003], 0
	mov qword ptr [rip + television_long_367a6a8], rbx
	mov qword ptr [rip + tv_play_requested_at_v1003], rbx
	mov r13d, r14d
	lea rsi, [rip + text_a987b6]
	mov dword ptr [rbp - 48], edx
	mov r12, qword ptr [rip + tv_channel_table_v1003]
	mov r15, qword ptr [r12 + 8*r13 + 133120]
	mov rdi, r15
	call qword ptr [rip + strstr_ptr]
	shl r13, 6
	lea r12, [r12 + r13 + 2048]
	test rax, rax
	je .L8ebe7
	add rax, 3
	lea rsi, [rip + text_aa71e0]
	mov r13d, eax
	mov rdi, rax
	sub r13d, r15d
	call qword ptr [rip + strcspn_ptr]
	mov rcx, rax
	add ecx, r13d
	jmp .L8ebe9
.L8ebe7:
	xor ecx, ecx
.L8ebe9:
	lea rdi, [rip + aPlayEntryDSS]
	mov esi, r14d
	mov rdx, r12
	mov r8, r15
	xor eax, eax
	call log_tv_message_947f0
	movsxd rcx, dword ptr [rip + television_data_367a6b4]
	mov rax, qword ptr [rip + tv_channel_table_v1003]
	shl rcx, 6
	movzx eax, byte ptr [rax + rcx + 2102]
	add al, -3
	cmp al, 1
	ja .L8ec41
	movabs rax, 17179869189
	lea rcx, [rbx + 3600000]
	mov qword ptr [rip + television_data_367a4e8], rax
	mov qword ptr [rip + tv_retry_at_v1003], rcx
	jmp .L8ec93
.L8ec41:
	movzx esi, word ptr [rbp - 236]
	movzx edx, word ptr [rbp - 234]
	mov rdi, r15
	call start_tv_stream
	mov edx, dword ptr [rbp - 48]
	mov qword ptr [rip + tv_video_stream_v1003], rax
	test rax, rax
	jne .L8ec96
	movabs rax, 4294967301
	lea rdi, [rip + aPlayNoMemoryTh]
	mov qword ptr [rip + television_data_367a4e8], rax
	lea rax, [rbx + 5000]
	mov qword ptr [rip + tv_retry_at_v1003], rax
	xor eax, eax
	call log_tv_message_947f0
.L8ec93:
	mov edx, dword ptr [rbp - 48]
.L8ec96:
	mov r15, qword ptr [rip + tv_video_stream_v1003]
	movabs r12, 2361183241434822607
	test r15, r15
	sete al
	xor dl, 1
	or dl, al
	jne .L8f782
	lea rsi, [rbp - 112]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 104]
	imul r14, qword ptr [rbp - 112], 1000000
	shr rdx, 3
	mulx r12, r12, r12
	cmp dword ptr [r15 + 28], 0
	je .L8f720
	cmp dword ptr [rip + has_tv_entry_started_v1003], 0
	jne .L8ed58
	mov dword ptr [rip + has_tv_entry_started_v1003], 1
	lea rcx, [r15 + 76]
	mov r13, r15
	lea rdx, [rip + aS]
	mov esi, 64
	mov eax, dword ptr [r15 + 60]
	mov dword ptr [rip + tv_audio_sample_rate_v1003], eax
	mov rax, qword ptr [r15 + 64]
	mov qword ptr [rip + television_data_367a520], rax
	mov eax, dword ptr [r15 + 72]
	lea r15, [rip + television_data_367a558]
	mov rdi, r15
	mov dword ptr [rip + television_data_367a528], eax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov esi, dword ptr [rip + television_data_367a504]
	mov rdx, r15
	lea rdi, [rip + aPlayEntryDS]
	xor eax, eax
	mov r15, r13
	call log_tv_message_947f0
.L8ed58:
	mov r13d, dword ptr [r15 + 74092]
	mov eax, dword ptr [r15 + 74088]
	mov r11d, dword ptr [r15 + 74108]
	sub r11d, dword ptr [r15 + 74104]
	mov r9d, dword ptr [rbp - 220]
	mov esi, dword ptr [rbp - 216]
	test esi, esi
	je .L8ed94
	cmp dword ptr [rip + television_int_367a6d4], 0
	jne .L8ed94
	inc dword ptr [rip + tv_status_block_c_v1003]
.L8ed94:
	mov r10d, dword ptr [rip + data_367a518]
	mov dword ptr [rbp - 144], r13d
	mov dword ptr [rbp - 148], eax
	sub r13d, eax
	mov eax, dword ptr [rbp - 228]
	mov dword ptr [rip + television_int_367a6d4], esi
	mov dword ptr [rbp - 48], eax
	cmp r9d, dword ptr [rip + television_int_367a700]
	je .L8edd1
	mov dword ptr [rip + television_int_367a700], r9d
	mov qword ptr [rip + tv_position_saved_at_v1003], rbx
.L8edd1:
	shr r12, 4
	test r13d, r13d
	sete al
	test r11d, r11d
	setne cl
	or cl, al
	cmp cl, 1
	jne .L8edef
	mov qword ptr [rip + tv_status_published_at_v1003], rbx
.L8edef:
	mov ecx, dword ptr [r15 + 56]
	add r12, r14
	test ecx, ecx
	je .L8ee32
	test r13d, r13d
	je .L8ee3b
	cmp dword ptr [rip + tv_audio_sample_rate_v1003], 0
	sete al
	cmp r11d, 48000
	setae dl
	or dl, al
	je .L8ee59
	mov dword ptr [rip + is_tv_stream_opening_v1003], 1
	mov al, 1
	cmp dword ptr [rip + tv_playback_flags_v1003], 0
	jne .L8ef77
	jmp .L8ee8e
.L8ee32:
	cmp r11d, 48000
	jmp .L8ee69
.L8ee3b:
	mov dword ptr [rip + is_tv_stream_opening_v1003], 0
	cmp dword ptr [rip + tv_playback_flags_v1003], 0
	je .L8f720
	xor eax, eax
	jmp .L8ef77
.L8ee59:
	mov rax, rbx
	sub rax, qword ptr [rip + tv_status_published_at_v1003]
	cmp rax, 1501
.L8ee69:
	setae al
	movzx edx, al
	mov dword ptr [rip + is_tv_stream_opening_v1003], edx
	cmp dword ptr [rip + tv_playback_flags_v1003], 0
	jne .L8ef77
	test al, al
	je .L8f720
	test ecx, ecx
	je .L8ef0c
.L8ee8e:
	mov eax, dword ptr [r15 + 74088]
	and eax, 3
	lea rax, [rax + 2*rax]
	mov rax, qword ptr [r15 + 8*rax + 74008]
	jmp .L8ef0e
.L8eea6:
	mov r14, qword ptr [rip + tv_position_ms_v1003]
	mov rsi, qword ptr [rip + tv_requested_start_ms_v1003]
.L8eeb4:
	cmp r14, rsi
	jge .L8eec3
	mov r14, rsi
	mov qword ptr [rip + tv_position_ms_v1003], rsi
.L8eec3:
	shr r13, 4
	test r15, r15
	je .L8eeff
	cmp dword ptr [r15 + 28], 0
	je .L8f7b3
	movabs rax, 2361183241434822607
	imul qword ptr [r15 + 144]
	mov rax, rdx
	sar rdx, 7
	shr rax, 63
	add rdx, rax
	mov qword ptr [rbp - 72], rdx
	jmp .L8f7bb
.L8eeff:
	mov qword ptr [rbp - 72], 0
	jmp .L8f801
.L8ef0c:
	xor eax, eax
.L8ef0e:
	imul rdi, rax, 1000000
	movabs rcx, 4294967297
	movabs rdx, 5853766786057164379
	mov qword ptr [rip + tv_playback_flags_v1003], rcx
	mov qword ptr [rip + tv_audio_samples_written_v1003], rax
	mov qword ptr [rip + tv_audio_position_v1003], 0
	mov rax, rdi
	imul rdx
	sub rdx, rdi
	mov rax, rdx
	sar rdx, 15
	shr rax, 63
	add rdx, rax
	mov al, 1
	add rdx, r12
	mov qword ptr [rip + tv_elapsed_total_v1003], rdx
	mov qword ptr [rip + tv_position_saved_at_v1003], rbx
	mov qword ptr [rip + television_long_367a6f0], 0
.L8ef77:
	mov r8d, r10d
	sub r8d, r9d
	test esi, esi
	sete cl
	cmp dword ptr [rip + tv_audio_sample_rate_v1003], 0
	sete dl
	or dl, cl
	cmp r8d, dword ptr [rbp - 48]
	seta cl
	or cl, dl
	cmp cl, 1
	jne .L8efa4
	mov edi, dword ptr [rip + television_data_367a6c8]
	jmp .L8efc2
.L8efa4:
	mov edi, dword ptr [rip + television_data_367a6c8]
	cmp r10d, r9d
	je .L8f00b
	mov rcx, rbx
	sub rcx, qword ptr [rip + tv_position_saved_at_v1003]
	cmp rcx, 999
	jbe .L8f00b
.L8efc2:
	test r11d, r11d
	mov rcx, r12
	setne r9b
	sub rcx, qword ptr [rip + tv_elapsed_total_v1003]
	imul rdx, rcx, 48000
	movabs rcx, 4835703278458516699
	mulx r10, r10, rcx
	shr r10, 18
	test edi, edi
	sete cl
	xor r14d, r14d
	or r9b, cl
	jne .L8f035
	test r13d, r13d
	je .L8f05d
	mov al, 1
	xor edx, edx
	mov dword ptr [rbp - 80], eax
	jmp .L8f161
.L8f00b:
	mov r14, qword ptr [rip + tv_audio_samples_written_v1003]
	test r11d, r11d
	mov ecx, r8d
	setne dl
	shr ecx, 2
	sub r14, rcx
	test edi, edi
	sete cl
	mov qword ptr [rbp - 56], r14
	mov r14b, 1
	or dl, cl
	je .L8f04d
	mov r10, qword ptr [rbp - 56]
.L8f035:
	and cl, al
	cmp cl, 1
	jne .L8f06b
	mov edi, 1
	mov dword ptr [rip + television_data_367a6c8], 1
	jmp .L8f06b
.L8f04d:
	mov r14b, 1
	cmp r10d, r9d
	jne .L8f11c
	mov r10, qword ptr [rbp - 56]
.L8f05d:
	cmp dword ptr [r15 + 20], 0
	je .L8f0be
	cmp dword ptr [r15 + 24], 0
	je .L8f0be
.L8f06b:
	mov ecx, r14d
	test edi, edi
	mov dl, 1
	setne al
	not cl
	mov dword ptr [rbp - 80], edx
	test cl, al
	jne .L8f115
	imul rcx, r10, 1000000
	movabs rdx, 5853766786057164379
	mov rax, rcx
	imul rdx
	sub rdx, rcx
	mov rax, rdx
	sar rdx, 15
	shr rax, 63
	add rdx, rax
	add rdx, r12
	mov qword ptr [rip + tv_elapsed_total_v1003], rdx
	test r14b, r14b
	je .L8f115
	jmp .L8f152
.L8f0be:
	mov dword ptr [rip + television_data_367a6c8], 0
	cmp dword ptr [rip + television_data_367a4e8], 4
	jne .L8f0d7
	inc dword ptr [rip + television_data_367a534]
.L8f0d7:
	imul rcx, r10, 1000000
	movabs rdx, 5853766786057164379
	xor edi, edi
	mov rax, rcx
	imul rdx
	sub rdx, rcx
	mov rax, rdx
	sar rdx, 15
	shr rax, 63
	add rdx, rax
	add rdx, r12
	mov qword ptr [rip + tv_elapsed_total_v1003], rdx
	test r14b, r14b
	jne .L8f152
	mov al, 1
	mov dword ptr [rbp - 80], eax
.L8f115:
	xor r14d, r14d
	xor edx, edx
	jmp .L8f161
.L8f11c:
	mov r10, qword ptr [rbp - 56]
	movabs rdx, 5853766786057164379
	imul rcx, r10, 1000000
	mov rax, rcx
	imul rdx
	sub rdx, rcx
	mov rax, rdx
	sar rdx, 15
	shr rax, 63
	add rdx, rax
	add rdx, r12
	mov qword ptr [rip + tv_elapsed_total_v1003], rdx
.L8f152:
	mov edx, 14400
	mov r14b, 1
	mov dword ptr [rbp - 80], 0
.L8f161:
	mov eax, dword ptr [rbp - 48]
	xor r12d, r12d
	mov qword ptr [rbp - 136], rdx
	mov qword ptr [rbp - 56], r10
	add rdx, r10
	mov dword ptr [rbp - 72], r13d
	mov ecx, eax
	sub ecx, r8d
	shr ecx, 2
	cmp eax, r8d
	cmovae r12d, ecx
	test r11d, r11d
	mov dword ptr [rbp - 124], ecx
	mov rcx, qword ptr [rip + tv_audio_samples_written_v1003]
	setne r9b
	shr eax, 2
	mov dword ptr [rbp - 120], eax
	mov rax, qword ptr [rip + tv_audio_position_v1003]
	mov r8, rcx
	sub r8, rax
	setg r10b
	and r10b, r9b
	cmp r10b, 1
	jne .L8f1d7
	mov r9d, r11d
	cmp r8, r9
	cmovl r9, r8
	add dword ptr [r15 + 74104], r9d
	add rax, r9
	sub r11d, r9d
	mov qword ptr [rip + tv_audio_position_v1003], rax
.L8f1d7:
	xor r14b, 1
	sub rdx, rcx
	test esi, esi
	mov esi, r12d
	mov r13d, 8192
	mov r8, qword ptr [rbp - 56]
	cmove esi, dword ptr [rbp - 120]
	cmp rdx, 8192
	mov qword ptr [rbp - 88], r14
	cmovb r13, rdx
	cmp r13d, r11d
	cmovae r13d, r11d
	cmp r13d, esi
	cmovae r13d, esi
	test edi, edi
	je .L8f2d1
	test rdx, rdx
	jle .L8f2d1
	cmp rax, rcx
	jne .L8f2d1
	test r13d, r13d
	je .L8f2d1
	mov dword ptr [rbp - 140], r12d
	mov dword ptr [rbp - 60], r11d
	mov r12, r15
	mov eax, dword ptr [r15 + 74104]
	mov r15d, 65536
	mov edx, dword ptr [rbp - 48]
	movzx edi, ax
	sub r15d, edi
	cmp r13d, r15d
	mov r14d, r15d
	cmovb r14d, r13d
	shl edi, 2
	add rdi, qword ptr [r12 + 74096]
	mov esi, r14d
	call write_tv_audio_to_game
	cmp r15d, r13d
	mov r15, r12
	jae .L8f28f
	mov rdi, qword ptr [r15 + 74096]
	mov edx, dword ptr [rbp - 48]
	mov esi, r13d
	sub esi, r14d
	call write_tv_audio_to_game
.L8f28f:
	add dword ptr [r15 + 74104], r13d
	mov eax, r13d
	add rax, qword ptr [rip + tv_audio_position_v1003]
	mov r11d, dword ptr [rbp - 60]
	mov r14, qword ptr [rbp - 88]
	mov r8, qword ptr [rbp - 56]
	mov r12d, dword ptr [rbp - 140]
	sub r11d, r13d
	mov qword ptr [rip + tv_audio_position_v1003], rax
	mov qword ptr [rip + tv_play_requested_at_v1003], rbx
	mov edi, dword ptr [rip + television_data_367a6c8]
	mov rcx, qword ptr [rip + tv_audio_samples_written_v1003]
.L8f2d1:
	test edi, edi
	setne dl
	and dl, r14b
	cmp dl, 1
	jne .L8f419
	mov esi, r12d
	mov r12d, dword ptr [rbp - 72]
	cmp rcx, r8
	jge .L8f42b
	mov rcx, r8
	mov qword ptr [rip + tv_audio_samples_written_v1003], r8
	sub rcx, rax
	jle .L8f324
	test r11d, r11d
	je .L8f324
	mov edx, r11d
	cmp rcx, rdx
	cmovl rdx, rcx
	add dword ptr [r15 + 74104], edx
	add rax, rdx
	sub r11d, edx
	mov qword ptr [rip + tv_audio_position_v1003], rax
.L8f324:
	cmp dword ptr [rbp - 216], 0
	mov ecx, dword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 136]
	mov r14d, 8192
	cmove esi, dword ptr [rbp - 120]
	cmp rax, r8
	setne al
	or cl, al
	cmp rdx, 8192
	cmovb r14, rdx
	cmp r14d, r11d
	cmovae r14d, r11d
	cmp r14d, esi
	cmovae r14d, esi
	test cl, cl
	jne .L8f427
	test r14d, r14d
	je .L8f427
	mov dword ptr [rbp - 60], r11d
	mov r12d, 65536
	mov r13, r15
	mov eax, dword ptr [r15 + 74104]
	mov edx, dword ptr [rbp - 48]
	movzx edi, ax
	sub r12d, edi
	cmp r14d, r12d
	mov r15d, r12d
	cmovb r15d, r14d
	shl edi, 2
	add rdi, qword ptr [r13 + 74096]
	mov esi, r15d
	call write_tv_audio_to_game
	cmp r12d, r14d
	jae .L8f3c4
	mov rdi, qword ptr [r13 + 74096]
	mov edx, dword ptr [rbp - 48]
	mov esi, r14d
	sub esi, r15d
	call write_tv_audio_to_game
.L8f3c4:
	add dword ptr [r13 + 74104], r14d
	mov eax, r14d
	mov r15, r13
	mov r11d, dword ptr [rbp - 60]
	add qword ptr [rip + tv_audio_position_v1003], rax
	mov qword ptr [rip + tv_play_requested_at_v1003], rbx
	sub r11d, r14d
	cmp dword ptr [rip + television_data_367a6c8], 0
	je .L8f6fb
	mov r8, qword ptr [rbp - 56]
	mov r12d, dword ptr [rbp - 72]
	mov r14, qword ptr [rbp - 88]
	cmp qword ptr [rip + tv_audio_samples_written_v1003], r8
	jge .L8f42b
	mov qword ptr [rip + tv_audio_samples_written_v1003], r8
	test r12d, r12d
	jne .L8f434
	jmp .L8f710
.L8f419:
	mov r12d, dword ptr [rbp - 72]
	test r12d, r12d
	jne .L8f434
	jmp .L8f710
.L8f427:
	mov r14, qword ptr [rbp - 88]
.L8f42b:
	test r12d, r12d
	je .L8f710
.L8f434:
	mov eax, dword ptr [rip + television_data_367a530]
	mov edx, dword ptr [r15 + 74088]
	lea rcx, [r8 + 240]
	and edx, 3
	lea rdx, [rdx + 2*rdx]
	cmp qword ptr [r15 + 8*rdx + 74008], rcx
	jg .L8f664
	lea r13, [r15 + 8*rdx + 73992]
	cmp r12d, 1
	je .L8f4d0
	mov r12d, dword ptr [rbp - 148]
	lea rdx, [r15 + 73992]
	inc eax
	not r12d
	add r12d, dword ptr [rbp - 144]
.L8f485:
	mov esi, dword ptr [r15 + 74088]
	inc esi
	and esi, 3
	lea rsi, [rsi + 2*rsi]
	cmp qword ptr [rdx + 8*rsi + 16], r8
	jg .L8f4cd
	inc dword ptr [r15 + 74088]
	mov dword ptr [rip + television_data_367a530], eax
	mov esi, dword ptr [r15 + 74088]
	and esi, 3
	lea rsi, [rsi + 2*rsi]
	cmp qword ptr [rdx + 8*rsi + 16], rcx
	jg .L8f664
	inc eax
	lea r13, [rdx + 8*rsi]
	dec r12d
	jne .L8f485
.L8f4cd:
	inc r12d
.L8f4d0:
	mov dword ptr [rbp - 60], r11d
	mov qword ptr [rbp - 56], r15
	lea rsi, [rbp - 112]
	mov edi, 4
	mov r14d, 4
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 104]
	mov rax, qword ptr [rbp - 112]
	movabs rsi, 2361183241434822607
	shr rdx, 3
	mov qword ptr [rbp - 120], rax
	mulx rdx, rdx, rsi
	mov eax, dword ptr [rip + television_data_367a50c]
	lea ecx, [rax + 1]
	mov dword ptr [rip + television_data_367a50c], ecx
	mov r15, qword ptr [rip + tv_channel_mark_address_v1003]
	test r15, r15
	je .L8f618
	mov dword ptr [rbp - 72], r12d
	shr rdx, 4
	add r15, 4144
	lea r12, [rip + television_data_367a50c]
	mov qword ptr [rbp - 80], r13
	mov qword ptr [rbp - 136], rdx
.L8f54c:
	mov eax, r15d
	mov r13d, 4096
	and eax, 4095
	sub r13d, eax
	cmp r13d, r14d
	cmovae r13d, r14d
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L8f582
	mov rdi, r15
	mov rsi, r12
	mov edx, r13d
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L8f596
.L8f582:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r15
	mov rdx, r12
	mov ecx, r13d
	call write_game_memory_83b50
.L8f596:
	test eax, eax
	jne .L8f60c
	mov eax, r13d
	add r15, rax
	add r12, rax
	sub r14d, r13d
	jne .L8f54c
	mov rdi, qword ptr [rbp - 80]
	mov r15, qword ptr [rip + tv_channel_mark_address_v1003]
	mov eax, dword ptr [rdi + 8]
	mov ecx, dword ptr [rdi + 12]
	test r15, r15
	je .L8f8d5
	mov edx, eax
	imul edx, ecx
	lea edx, [rdx + 2*rdx]
	mov r14d, edx
	shr r14d
	cmp edx, 1933314
	setb dl
	test r14d, r14d
	setne sil
	test dl, sil
	jne .L8f8f8
	mov word ptr [rip + television_data_367a510], ax
	mov word ptr [rip + television_data_367a512], cx
	mov dword ptr [rip + television_data_367a514], eax
	mov dword ptr [rip + television_data_367a538], 1
	jmp .L8f993
.L8f60c:
	mov eax, dword ptr [rip + television_data_367a50c]
	mov r12d, dword ptr [rbp - 72]
	dec eax
.L8f618:
	mov dword ptr [rip + television_data_367a50c], eax
.L8f61e:
	mov r15, qword ptr [rbp - 56]
	dec r12d
	inc dword ptr [r15 + 74088]
	mov qword ptr [rip + tv_play_requested_at_v1003], rbx
	mov qword ptr [rip + television_long_367a6f0], 0
	cmp dword ptr [rip + television_data_367a4e8], 4
	je .L8f65c
	mov qword ptr [rip + television_data_367a4e8], 4
	mov dword ptr [rip + television_data_367a6b8], 1
.L8f65c:
	mov r11d, dword ptr [rbp - 60]
	mov r14, qword ptr [rbp - 88]
.L8f664:
	cmp r12d, 4
	setne al
	or r14b, al
	jne .L8f710
	test r11d, r11d
	jne .L8f710
	mov rax, qword ptr [rip + tv_audio_samples_written_v1003]
	cmp qword ptr [rip + tv_audio_position_v1003], rax
	jl .L8f720
	mov rdx, qword ptr [rip + television_long_367a6f0]
	test rdx, rdx
	jne .L8f6a7
	mov rdx, rbx
	mov qword ptr [rip + television_long_367a6f0], rbx
.L8f6a7:
	mov ecx, dword ptr [r15 + 74088]
	mov rsi, rbx
	sub rsi, rdx
	cmp rsi, 1501
	jb .L8f720
	and ecx, 3
	lea rcx, [rcx + 2*rcx]
	mov rsi, qword ptr [r15 + 8*rcx + 74008]
	sub rsi, rax
	cmp rsi, -1919
	jl .L8f720
	cmp dword ptr [rbp - 124], 0
	je .L8f720
	mov eax, dword ptr [rbp - 124]
	mov edx, dword ptr [rbp - 48]
	add rsi, 1920
	cmp rsi, rax
	cmovae rsi, rax
	xor edi, edi
	call write_tv_audio_to_game
	jmp .L8f720
.L8f6fb:
	mov r12d, dword ptr [rbp - 72]
	mov r14, qword ptr [rbp - 88]
	mov r8, qword ptr [rbp - 56]
	test r12d, r12d
	jne .L8f434
.L8f710:
	test r11d, r11d
	je .L8f720
	mov qword ptr [rip + television_long_367a6f0], 0
.L8f720:
	mov rax, rbx
	sub rax, qword ptr [rip + tv_play_requested_at_v1003]
	cmp rax, 12001
	jb .L8f782
	mov rax, qword ptr [rip + tv_video_stream_v1003]
	cmp dword ptr [rax + 20], 0
	je .L8f745
	cmp dword ptr [rax + 24], 0
	jne .L8f782
.L8f745:
	mov esi, dword ptr [rip + television_data_367a6b4]
	lea rdi, [rip + aPlayEntryDNoth]
	mov edx, 12
	xor eax, eax
	call log_tv_message_947f0
	movabs rax, 25769803781
	add rbx, 1000
	mov qword ptr [rip + television_data_367a4e8], rax
	mov qword ptr [rip + tv_retry_at_v1003], rbx
	call stop_tv_stream
.L8f782:
	call publish_tv_status
	cmp qword ptr [rip + tv_video_stream_v1003], 0
	mov eax, 250
	mov r14d, 4
	cmove r14d, eax
.L8f79e:
	mov eax, r14d
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L8f7b3:
	mov qword ptr [rbp - 72], 0
.L8f7bb:
	test ecx, ecx
	setne al
	cmp dword ptr [r15 + 28], 0
	sete cl
	or cl, al
	jne .L8f801
	movabs rax, 2361183241434822607
	imul qword ptr [r15 + 152]
	mov rax, rdx
	sar rdx, 7
	shr rax, 63
	add rdx, rax
	cmp rdx, rsi
	je .L8f801
	mov r14, rdx
	mov qword ptr [rip + tv_position_ms_v1003], rdx
	mov qword ptr [rip + tv_requested_start_ms_v1003], rdx
.L8f801:
	mov eax, dword ptr [rbp - 152]
	add r13, r12
	mov qword ptr [rbp - 56], r13
	mov ecx, eax
	shr ecx, 8
	mov r13d, ecx
	sub r13d, dword ptr [rip + tv_last_time_step_v1003]
	je .L8fd5f
	movzx r12d, al
	mov rax, r14
	movabs rdx, 2361183241434822607
	lea rdi, [rip + aMoviesCommandD]
	mov dword ptr [rip + tv_last_time_step_v1003], ecx
	imul rdx
	mov esi, r12d
	mov rax, rdx
	shr rdx, 7
	shr rax, 63
	add edx, eax
	xor eax, eax
	call log_tv_message_947f0
	mov edi, dword ptr [rip + television_data_367a738]
	mov eax, 0
	test edi, edi
	cmovs r12d, eax
	cmp r12d, 3
	jne .L8f890
	cmp dword ptr [rip + television_data_367a748], 0
	je .L8fc83
.L8f87f:
	xor esi, esi
	xor edx, edx
.L8f883:
	mov rcx, rbx
	call play_movie
	jmp .L8fd5f
.L8f890:
	mov eax, r12d
	lea ecx, [r12 - 11]
	and eax, -4
	cmp eax, 4
	setne al
	cmp ecx, 2
	setae cl
	test al, cl
	jne .L8fac4
	and r13d, 16777215
	lea eax, [r12 - 4]
	cmp eax, 4
	jae .L8fca1
	mov eax, eax
	lea rcx, [rip + television_data_ab78f0]
	mov eax, dword ptr [rcx + 4*rax]
	jmp .L8fcb2
.L8f8d5:
	mov word ptr [rip + television_data_367a510], ax
	mov word ptr [rip + television_data_367a512], cx
	mov dword ptr [rip + television_data_367a514], eax
	mov dword ptr [rip + television_data_367a538], 1
	jmp .L8fa12
.L8f8f8:
	mov r12, qword ptr [rdi]
	add r15, 278528
.L8f902:
	mov eax, r15d
	mov r13d, 4096
	and eax, 4095
	sub r13d, eax
	cmp r13d, r14d
	cmovae r13d, r14d
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L8f938
	mov rdi, r15
	mov rsi, r12
	mov edx, r13d
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L8f94c
.L8f938:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r15
	mov rdx, r12
	mov ecx, r13d
	call write_game_memory_83b50
.L8f94c:
	test eax, eax
	jne .L8f95e
	mov eax, r13d
	add r15, rax
	add r12, rax
	sub r14d, r13d
	jne .L8f902
.L8f95e:
	mov rcx, qword ptr [rbp - 80]
	mov r15, qword ptr [rip + tv_channel_mark_address_v1003]
	mov eax, dword ptr [rcx + 8]
	movzx ecx, word ptr [rcx + 12]
	mov word ptr [rip + television_data_367a510], ax
	mov word ptr [rip + television_data_367a512], cx
	mov dword ptr [rip + television_data_367a514], eax
	mov dword ptr [rip + television_data_367a538], 1
	test r15, r15
	je .L8fa12
.L8f993:
	add r15, 4148
	lea r12, [rip + television_data_367a510]
	mov r14d, 8
.L8f9a7:
	mov eax, r15d
	mov r13d, 4096
	and eax, 4095
	sub r13d, eax
	cmp r13d, r14d
	cmovae r13d, r14d
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L8f9dd
	mov rdi, r15
	mov rsi, r12
	mov edx, r13d
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L8f9f1
.L8f9dd:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r15
	mov rdx, r12
	mov ecx, r13d
	call write_game_memory_83b50
.L8f9f1:
	test eax, eax
	jne .L8fa03
	mov eax, r13d
	add r15, rax
	add r12, rax
	sub r14d, r13d
	jne .L8f9a7
.L8fa03:
	mov eax, dword ptr [rip + television_data_367a538]
	mov r15, qword ptr [rip + tv_channel_mark_address_v1003]
	jmp .L8fa1a
.L8fa12:
	mov eax, 1
	xor r15d, r15d
.L8fa1a:
	mov r12d, dword ptr [rbp - 72]
	movabs r14, 2361183241434822607
	cmp dword ptr [rip + television_data_367a5f4], eax
	je .L8fb10
	test r15, r15
	je .L8fb0d
	add r15, 4188
	lea r12, [rip + television_data_367a538]
	mov r14d, 4
.L8fa51:
	mov eax, r15d
	mov r13d, 4096
	and eax, 4095
	sub r13d, eax
	cmp r13d, r14d
	cmovae r13d, r14d
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L8fa87
	mov rdi, r15
	mov rsi, r12
	mov edx, r13d
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L8fa9b
.L8fa87:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r15
	mov rdx, r12
	mov ecx, r13d
	call write_game_memory_83b50
.L8fa9b:
	test eax, eax
	jne .L8faad
	mov eax, r13d
	add r15, rax
	add r12, rax
	sub r14d, r13d
	jne .L8fa51
.L8faad:
	mov r15, qword ptr [rip + tv_channel_mark_address_v1003]
	mov r12d, dword ptr [rbp - 72]
	movabs r14, 2361183241434822607
	jmp .L8fb10
.L8fac4:
	cmp r12d, 10
	je .L8fd3f
	cmp r12d, 9
	je .L8fd0b
	cmp r12d, 8
	jne .L8fd5f
	mov ecx, dword ptr [rip + tv_first_entry_index_v1003]
	mov eax, dword ptr [rip + tv_current_entry_info_v1003]
	inc edi
	add eax, ecx
	cmp edi, eax
	mov eax, ecx
	cmovl eax, edi
	cmp edi, ecx
	cmovl eax, ecx
	test eax, eax
	js .L8fd5f
	mov edi, eax
	jmp .L8f87f
.L8fb0d:
	xor r15d, r15d
.L8fb10:
	mov eax, dword ptr [rip + television_data_367a50c]
	inc eax
	mov dword ptr [rip + television_data_367a50c], eax
	inc dword ptr [rip + television_data_367a52c]
	test r15, r15
	je .L8fbb1
	add r15, 4144
	lea r12, [rip + television_data_367a50c]
	mov r14d, 4
.L8fb41:
	mov eax, r15d
	mov r13d, 4096
	and eax, 4095
	sub r13d, eax
	cmp r13d, r14d
	cmovae r13d, r14d
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L8fb77
	mov rdi, r15
	mov rsi, r12
	mov edx, r13d
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L8fb8b
.L8fb77:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r15
	mov rdx, r12
	mov ecx, r13d
	call write_game_memory_83b50
.L8fb8b:
	test eax, eax
	jne .L8fb9d
	mov eax, r13d
	add r15, rax
	add r12, rax
	sub r14d, r13d
	jne .L8fb41
.L8fb9d:
	mov eax, dword ptr [rip + television_data_367a50c]
	mov r12d, dword ptr [rbp - 72]
	movabs r14, 2361183241434822607
.L8fbb1:
	mov dword ptr [rip + television_data_367a5c8], eax
	lea rsi, [rbp - 112]
	mov edi, 4
	mov rax, qword ptr [rip + television_data_367a510]
	mov qword ptr [rip + television_data_367a5cc], rax
	mov eax, dword ptr [rip + television_data_367a538]
	mov dword ptr [rip + television_data_367a5f4], eax
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 104]
	mov rax, qword ptr [rbp - 112]
	shr rdx, 3
	mulx rcx, rcx, r14
	sub rax, qword ptr [rbp - 120]
	shr rcx, 4
	sub rcx, qword ptr [rbp - 136]
	imul rdx, rax, 1000000
	add rdx, rcx
	add rdx, qword ptr [rip + television_long_367a710]
	mov qword ptr [rip + television_long_367a710], rdx
	mov eax, dword ptr [rip + television_int_367a718]
	inc eax
	mov dword ptr [rip + television_int_367a718], eax
	cmp eax, 250
	jne .L8f61e
	movzx eax, word ptr [rip + television_data_367a512]
	shr rdx
	movzx esi, word ptr [rip + television_data_367a510]
	lea rdi, [rip + aPlay250FramesU]
	mulx rcx, rcx, r14
	mov r8d, dword ptr [rip + television_data_367a530]
	mov r9d, dword ptr [rip + television_data_367a534]
	mov edx, eax
	xor eax, eax
	shr rcx, 4
	call log_tv_message_947f0
	mov dword ptr [rip + television_int_367a718], 0
	mov qword ptr [rip + television_long_367a710], 0
	jmp .L8f61e
.L8fc83:
	xor byte ptr [rip + tv_entry_change_state_v1003], 1
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rip + tv_duration_value_v1003], rax
	mov qword ptr [rip + tv_progress_saved_at_v1003], rbx
	jmp .L8fd5f
.L8fca1:
	cmp r12d, 11
	mov ecx, 1000
	mov eax, 4294966296
	cmove eax, ecx
.L8fcb2:
	cmp r13d, 60
	mov esi, 60
	cdqe
	cmovb esi, r13d
	imul rsi, rax
	add rsi, r14
	test eax, eax
	mov rax, qword ptr [rbp - 72]
	jle .L8fcf1
	test rax, rax
	je .L8fcf1
	add rax, -3000
	cmp rsi, rax
	jle .L8fcf1
	mov rcx, qword ptr [rip + tv_position_ms_v1003]
	cmp rcx, rax
	cmovg rax, rcx
	mov rsi, rax
.L8fcf1:
	cmp dword ptr [rip + television_data_367a748], 0
	jne .L8fd5f
	xor edx, edx
	cmp dword ptr [rip + television_data_367a4e8], 4
	sete dl
	jmp .L8f883
.L8fd0b:
	cmp qword ptr [rip + tv_position_ms_v1003], 10000
	jg .L8f87f
	mov eax, dword ptr [rip + tv_first_entry_index_v1003]
	mov ecx, dword ptr [rip + tv_current_entry_info_v1003]
	add ecx, eax
	cmp edi, ecx
	mov edx, ecx
	cmovl edx, edi
	cmp edi, eax
	cmovle edx, ecx
	dec edx
	mov edi, edx
	jmp .L8f87f
.L8fd3f:
	mov eax, dword ptr [rip + tv_entry_number_base_v1003]
	lea ecx, [rax + 1]
	lea edx, [rax + 4]
	test ecx, ecx
	cmovns edx, ecx
	and edx, -4
	neg edx
	lea eax, [rax + rdx + 1]
	mov dword ptr [rip + tv_entry_number_base_v1003], eax
.L8fd5f:
	cmp dword ptr [rip + television_data_367a740], 0
	je .L8fff5
	mov r14, qword ptr [rip + tv_video_decoder_v1003]
	movabs r12, 2361183241434822607
	test r14, r14
	je .L8fdc9
	cmp dword ptr [r14 + 20], 0
	je .L90005
	cmp dword ptr [r14 + 24], 0
	je .L90005
	mov r13, r12
	mov rdi, qword ptr [r14]
	mov r12, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call r12
	mov rdi, qword ptr [r14 + 8]
	xor esi, esi
	call r12
	mov rdi, r14
	mov r12, r13
	call free_tv_stream
	mov qword ptr [rip + tv_video_decoder_v1003], 0
.L8fdc9:
	mov r14, qword ptr [rip + tv_video_stream_v1003]
	mov r13, qword ptr [rbp - 56]
	test r14, r14
	jne .L90010
	mov dword ptr [rip + television_data_367a740], 0
	movzx edx, word ptr [rbp - 234]
	movzx r15d, word ptr [rbp - 236]
	mov edi, 1
	mov esi, 123536
	movsxd rax, dword ptr [rip + television_data_367a738]
	mov rcx, qword ptr [rip + tv_requested_start_ms_v1003]
	mov dword ptr [rbp - 48], edx
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 120], rcx
	call qword ptr [rip + calloc_ptr]
	test rax, rax
	je .L8ffbc
	mov edi, 262144
	mov r14, rax
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	mov qword ptr [r14 + 74096], rax
	mov eax, dword ptr [rbp - 48]
	sete r13b
	imul eax, r15d
	mov r12d, eax
	shr r12d
	add r12, rax
	mov rdi, r12
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	mov dword ptr [rbp - 60], r15d
	mov rdi, r12
	mov qword ptr [r14 + 73992], rax
	sete r15b
	or r15b, r13b
	mov r13, qword ptr [rip + malloc_ptr]
	call r13
	test rax, rax
	mov rdi, r12
	mov qword ptr [r14 + 74016], rax
	sete byte ptr [rbp - 80]
	call r13
	test rax, rax
	mov rcx, r13
	mov rdi, r12
	mov qword ptr [r14 + 74040], rax
	sete r13b
	or r13b, byte ptr [rbp - 80]
	or r13b, r15b
	call rcx
	test rax, rax
	mov qword ptr [r14 + 74064], rax
	movsxd rax, dword ptr [rip + tv_first_entry_index_v1003]
	mov rcx, qword ptr [rbp - 88]
	lea rdi, [r14 + 123336]
	lea rdx, [rip + aS]
	mov esi, 200
	sete r15b
	or r15b, r13b
	sub rcx, rax
	xor eax, eax
	imul rcx, rcx, 200
	add rcx, qword ptr [rip + tv_entry_paths_v1003]
	call qword ptr [rip + snprintf_ptr]
	imul rax, qword ptr [rbp - 120], 1000
	lea r12, [rbp - 112]
	mov rdi, r12
	mov qword ptr [r14 + 123328], rax
	mov eax, dword ptr [rbp - 60]
	mov dword ptr [r14 + 123320], 4294967295
	mov dword ptr [r14 + 48], eax
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [r14 + 52], eax
	mov dword ptr [r14 + 160], 4294967295
	call qword ptr [rip + pthread_attr_init_ptr]
	mov esi, 1048576
	mov rdi, r12
	call qword ptr [rip + pthread_attr_setstacksize_ptr]
	test r15b, r15b
	jne .L8ff9c
	lea rdx, [rip + request_stream_stop_db590]
	lea rsi, [rbp - 112]
	mov rdi, r14
	mov rcx, r14
	call qword ptr [rip + pthread_create_ptr]
	test eax, eax
	jne .L8ff9c
	mov rdi, r14
	lea rdx, [rip + play_movie_file_thread]
	lea rsi, [rbp - 112]
	mov rcx, r14
	add rdi, 8
	call qword ptr [rip + pthread_create_ptr]
	test eax, eax
	je .L907b9
	mov dword ptr [r14 + 16], 1
	xor esi, esi
	mov rdi, qword ptr [r14]
	call qword ptr [rip + pthread_join_ptr]
.L8ff9c:
	lea rdi, [rbp - 112]
	call qword ptr [rip + pthread_attr_destroy_ptr]
	mov rdi, r14
	call free_tv_stream
	mov r13, qword ptr [rbp - 56]
	movabs r12, 2361183241434822607
.L8ffbc:
	movabs rax, 4294967301
	mov qword ptr [rip + tv_video_stream_v1003], 0
	lea rdi, [rip + aMoviesNoMemory]
	mov dword ptr [rip + television_data_367a748], 1
	xor r15d, r15d
	mov qword ptr [rip + television_data_367a4e8], rax
	xor eax, eax
	call log_tv_message_947f0
	jmp .L90009
.L8fff5:
	mov r13, qword ptr [rbp - 56]
	movabs r12, 2361183241434822607
	jmp .L90009
.L90005:
	mov r13, qword ptr [rbp - 56]
.L90009:
	mov r14, qword ptr [rip + tv_video_stream_v1003]
.L90010:
	mov esi, dword ptr [rip + television_data_367a738]
	test r14, r14
	jne .L9003b
	cmp dword ptr [rip + television_data_367a740], 0
	jne .L9003b
	test esi, esi
	js .L9003b
	cmp dword ptr [rip + television_data_367a748], 0
	jne .L9003b
	mov dword ptr [rip + television_data_367a748], 1
.L9003b:
	mov dl, 1
	test r15, r15
	je .L90403
	cmp dword ptr [r15 + 24], 0
	movsxd rdi, esi
	je .L9015b
	mov eax, dword ptr [r15 + 36]
	cmp eax, 6
	jne .L90094
	mov ecx, dword ptr [r15 + 74092]
	cmp ecx, dword ptr [r15 + 74088]
	jne .L9007d
	mov ecx, dword ptr [r15 + 74108]
	cmp ecx, dword ptr [r15 + 74104]
	je .L90094
.L9007d:
	mov rcx, rbx
	sub rcx, qword ptr [rip + tv_play_requested_at_v1003]
	cmp rcx, 3001
	jb .L9015b
.L90094:
	cmp eax, 6
	mov rcx, qword ptr [rip + tv_channel_table_v1003]
	setne r12b
	cmp dword ptr [rip + tv_playback_flags_v1003], 0
	sete al
	shl rdi, 6
	movzx edx, byte ptr [rcx + rdi + 2103]
	or r12b, al
	add al, al
	mov r8d, edx
	and r8b, -3
	or al, r8b
	mov byte ptr [rcx + rdi + 2103], al
	cmp al, dl
	je .L9023d
	mov rax, qword ptr [rip + tv_channel_mark_address_v1003]
	mov edx, esi
	shl edx, 6
	lea r8d, [rdx + 10295]
	test rax, rax
	sete r9b
	cmp r8d, 4096
	setb r10b
	or r10b, r9b
	jne .L9023d
	add edx, 10296
	cmp edx, 1245185
	setae r9b
	cmp edx, r8d
	setb dl
	or dl, r9b
	jne .L9023d
	lea rdx, [rcx + rdi + 2103]
	mov ecx, r8d
	mov r14, rsi
	add rax, rcx
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L90227
	mov rsi, rdx
	mov rdi, rax
	mov edx, 1
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L9023a
.L9015b:
	mov rax, rbx
	sub rax, qword ptr [rip + television_long_367a780]
	cmp rax, 30001
	jb .L90220
	mov qword ptr [rip + television_long_367a780], rbx
	test esi, esi
	js .L90203
	movabs rax, 2361183241434822607
	mov rsi, qword ptr [rip + tv_resume_positions_v1003]
	movsxd r8, dword ptr [rip + tv_first_entry_index_v1003]
	imul qword ptr [rip + tv_position_ms_v1003]
	mov rcx, rdx
	mov rax, rdx
	shr rax, 63
	sar rcx, 7
	add rcx, rax
	test r14, r14
	je .L901dd
	cmp dword ptr [r14 + 28], 0
	je .L901dd
	movabs rax, 4835703278458516699
	imul qword ptr [r14 + 144]
	mov rax, rdx
	sar rdx, 18
	shr rax, 63
	add rdx, rax
	jmp .L901df
.L901dd:
	xor edx, edx
.L901df:
	sub rdi, r8
	cmp ecx, 15
	jl .L901fc
	test rdx, rdx
	je .L901fe
	mov eax, ecx
	add rdx, -60
	and eax, 2147483647
	cmp rax, rdx
	jle .L901fe
.L901fc:
	xor ecx, ecx
.L901fe:
	cmp ecx, dword ptr [rsi + 4*rdi]
	jne .L9020e
.L90203:
	cmp dword ptr [rip + is_tv_playback_stopped_v1003], 0
	jne .L9021b
	jmp .L90220
.L9020e:
	mov dword ptr [rsi + 4*rdi], ecx
	mov dword ptr [rip + is_tv_playback_stopped_v1003], 1
.L9021b:
	call save_movie_resume_positions_db220
.L90220:
	xor edx, edx
	jmp .L90406
.L90227:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, rax
	mov ecx, 1
	call write_game_memory_83b50
.L9023a:
	mov rsi, r14
.L9023d:
	test r12b, r12b
	jne .L90268
	mov qword ptr [rip + tv_position_ms_v1003], 0
	mov r14d, esi
	mov eax, dword ptr [rip + tv_entry_number_base_v1003]
	cmp eax, 1
	je .L90784
	cmp eax, 3
	jne .L9075c
.L90268:
	mov edx, dword ptr [r15 + 36]
	lea rdi, [rip + aMoviesDEndedEr]
	mov ecx, 4294967295
	xor eax, eax
	call log_tv_message_947f0
.L9027f:
	mov byte ptr [rbp - 48], r12b
	movsxd rsi, dword ptr [rip + television_data_367a738]
	mov r12, qword ptr [rip + tv_video_stream_v1003]
	test rsi, rsi
	js .L9032c
	movabs rax, 2361183241434822607
	mov rdi, qword ptr [rip + tv_resume_positions_v1003]
	movsxd r8, dword ptr [rip + tv_first_entry_index_v1003]
	imul qword ptr [rip + tv_position_ms_v1003]
	mov rcx, rdx
	mov rax, rdx
	shr rax, 63
	sar rcx, 7
	add rcx, rax
	test r12, r12
	je .L902f9
	cmp dword ptr [r12 + 28], 0
	je .L902f9
	movabs rax, 4835703278458516699
	imul qword ptr [r12 + 144]
	mov rax, rdx
	sar rdx, 18
	shr rax, 63
	add rdx, rax
	jmp .L902fb
.L902f9:
	xor edx, edx
.L902fb:
	sub rsi, r8
	cmp ecx, 15
	jl .L90318
	test rdx, rdx
	je .L9031a
	mov eax, ecx
	add rdx, -60
	and eax, 2147483647
	cmp rax, rdx
	jle .L9031a
.L90318:
	xor ecx, ecx
.L9031a:
	cmp ecx, dword ptr [rdi + 4*rsi]
	je .L9032c
	mov dword ptr [rdi + 4*rsi], ecx
	mov dword ptr [rip + is_tv_playback_stopped_v1003], 1
.L9032c:
	test r12, r12
	je .L903ad
	mov dword ptr [r12 + 16], 1
	mov edi, dword ptr [r12 + 160]
	mov rax, qword ptr [rip + data_4df0b68]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L9035d
	call rax
.L9035d:
	mov qword ptr [rip + tv_video_stream_v1003], 0
	mov r14, qword ptr [rip + tv_video_decoder_v1003]
	test r14, r14
	je .L9039c
	mov r13, rbx
	mov rdi, qword ptr [r14]
	mov rbx, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call rbx
	mov rdi, qword ptr [r14 + 8]
	xor esi, esi
	call rbx
	mov rbx, r13
	mov r13, qword ptr [rbp - 56]
	mov rdi, r14
	call free_tv_stream
.L9039c:
	mov qword ptr [rip + tv_video_decoder_v1003], r12
	mov dword ptr [rip + tv_playback_flags_v1003], 0
.L903ad:
	movzx ecx, byte ptr [rbp - 48]
	mov dword ptr [rip + television_data_367a504], 4294967295
	mov dword ptr [rip + television_data_367a748], 1
	movzx eax, cl
	lea eax, [rax + 2*rax + 2]
	mov dword ptr [rip + television_data_367a4e8], eax
	xor eax, eax
	test cl, cl
	je .L903e6
	mov ecx, dword ptr [r15 + 36]
	mov eax, 4
	test ecx, ecx
	cmovg eax, ecx
.L903e6:
	mov dword ptr [rip + television_data_367a4ec], eax
.L903ec:
	mov dl, 1
	movabs r12, 2361183241434822607
	mov qword ptr [rip + tv_video_stream_v1003], 0
.L90403:
	xor r15d, r15d
.L90406:
	cmp dword ptr [rip + television_data_367a738], 0
	js .L906df
	cmp dword ptr [rip + television_data_367a748], 0
	jne .L906df
	mov rcx, qword ptr [rip + tv_position_ms_v1003]
	mov dword ptr [rbp - 48], edx
	movabs r8, -8608480567731124087
	movabs rsi, 655884233731895169
	lea r14, [rip + aD02d02d]
	lea r10, [rip + aD02d]
	mov rax, rcx
	imul r12
	mov r9, rdx
	mov rax, rdx
	shr rax, 63
	sar r9, 7
	add r9, rax
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rbp - 120], r9
	imul r12
	movabs rax, 614891469123651721
	mov r12, rdx
	mov rdi, rdx
	movabs rdx, 5037190915060954895
	shr rdi, 63
	sar r12, 7
	cmp rcx, 3600000
	cmovge r10, r14
	jl .L904da
	mov r13, rdx
	mov rdx, r9
	mov r14, r8
	shr rdx, 4
	mulx rcx, rcx, rsi
	mov rdx, r9
	mulx r8, r8, r8
	shr rcx, 3
	shr r8, 5
	mov rdx, r8
	mulx rax, rax, rax
	imul rdx, r8, 60
	shr rax
	imul rax, rax, 60
	sub r9, rdx
	sub r8, rax
	jmp .L90539
.L904da:
	mov rax, rcx
	mov r13, rdx
	mov r14, r8
	imul rdx
	mov rcx, rdx
	mov rax, rdx
	shr rax, 63
	sar rcx, 14
	add rcx, rax
	mov rax, rcx
	imul r8
	mov rsi, rdx
	add rsi, rcx
	mov rax, rsi
	sar rsi, 5
	shr rax, 63
	add rsi, rax
	mov rax, r9
	imul r8
	add rdx, r9
	mov rax, rdx
	sar rdx, 5
	shr rax, 63
	add rdx, rax
	imul rax, rsi, 60
	imul rdx, rdx, 60
	sub rcx, rax
	sub r9, rdx
	mov r8, r9
.L90539:
	add r12, rdi
	lea rdi, [rbp - 112]
	mov esi, 16
	mov rdx, r10
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rcx, qword ptr [rbp - 72]
	lea r10, [rip + aD02d]
	lea rax, [rip + aD02d02d]
	cmp rcx, 3600000
	cmovge r10, rax
	jl .L905c0
	mov rdx, r12
	movabs rax, 655884233731895169
	mov r13, rcx
	mov r9, r12
	shr rdx, 4
	mulx rcx, rcx, rax
	mov rdx, r12
	movabs rax, 614891469123651721
	mulx r8, r8, r14
	shr rcx, 3
	shr r8, 5
	mov rdx, r8
	mulx rax, rax, rax
	imul rdx, r8, 60
	shr rax
	imul rax, rax, 60
	sub r9, rdx
	sub r8, rax
	jmp .L9061c
.L905c0:
	mov rax, rcx
	mov r9, r12
	imul r13
	mov r13, rcx
	mov rcx, rdx
	mov rax, rdx
	shr rax, 63
	sar rcx, 14
	add rcx, rax
	mov rax, rcx
	imul r14
	add rdx, rcx
	mov rax, rdx
	sar rdx, 5
	shr rax, 63
	add rdx, rax
	mov rax, r12
	imul rsi, rdx, 60
	imul r14
	add rdx, r12
	mov rax, rdx
	sar rdx, 5
	shr rax, 63
	add rdx, rax
	sub rcx, rsi
	imul rax, rdx, 60
	sub r9, rax
	mov r8, r9
.L9061c:
	lea r14, [rbp - 288]
	mov esi, 16
	mov rdx, r10
	xor eax, eax
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	add r13, 999
	lea r8, [rip + text_a796d4]
	lea rax, [rip + byte_a816a4]
	lea r9, [rip + aPaused]
	lea rcx, [rip + television_data_b4bea8]
	cmp r13, 1999
	cmovae r8, r14
	cmp dword ptr [rip + tv_entry_change_state_v1003], 0
	cmove r9, rax
	movsxd rax, dword ptr [rip + tv_entry_number_base_v1003]
	movsxd r10, dword ptr [rcx + 4*rax]
	add r10, rcx
	cmp byte ptr [rbp - 48], 0
	je .L9068c
	lea r11, [rip + text_a87ea2]
	jmp .L906a0
.L9068c:
	cmp dword ptr [r15 + 28], 0
	lea rax, [r15 + 76]
	lea r11, [rip + text_a87ea2]
	cmovne r11, rax
.L906a0:
	mov r13, qword ptr [rbp - 56]
	lea rdx, [rip + aSSSSS]
	lea rdi, [rip + television_data_367a558]
	lea rcx, [rbp - 112]
	mov esi, 64
	xor eax, eax
	push r11
	push r10
	call qword ptr [rip + snprintf_ptr]
	add rsp, 16
	mov rax, qword ptr [rbp - 120]
	mov edx, dword ptr [rbp - 48]
	mov dword ptr [rip + television_data_367a54c], eax
	mov dword ptr [rip + television_data_367a550], r12d
.L906df:
	xor eax, eax
	cmp dword ptr [rip + tv_entry_change_state_v1003], 0
	setne al
	sete cl
	shl eax, 4
	or eax, dword ptr [rip + tv_entry_number_base_v1003]
	or dl, cl
	mov dword ptr [rip + television_data_367a554], eax
	jne .L9074d
	mov rax, r13
	sub rax, qword ptr [rip + tv_duration_value_v1003]
	mov qword ptr [rip + tv_duration_value_v1003], r13
	add qword ptr [rip + tv_elapsed_total_v1003], rax
	mov qword ptr [rip + tv_play_requested_at_v1003], rbx
	mov eax, dword ptr [rip + television_data_367a50c]
	test eax, eax
	je .L9074d
	mov rcx, rbx
	sub rcx, qword ptr [rip + tv_progress_saved_at_v1003]
	cmp rcx, 1000
	jb .L9074d
	add eax, 2
	mov qword ptr [rip + tv_progress_saved_at_v1003], rbx
	mov dword ptr [rip + television_data_367a50c], eax
.L9074d:
	mov r14d, dword ptr [rip + television_data_367a6b4]
	mov r13b, 1
	jmp .L8eb26
.L9075c:
	mov ecx, dword ptr [rip + tv_first_entry_index_v1003]
	lea r14d, [rsi + 1]
	cmp r14d, ecx
	jl .L90778
	mov edx, dword ptr [rip + tv_current_entry_info_v1003]
	add edx, ecx
	cmp r14d, edx
	jl .L90784
.L90778:
	mov r14d, ecx
	cmp eax, 2
	jne .L90268
.L90784:
	mov edx, dword ptr [r15 + 36]
	lea rdi, [rip + aMoviesDEndedEr]
	mov ecx, r14d
	xor eax, eax
	call log_tv_message_947f0
	test r14d, r14d
	js .L9027f
	mov edi, r14d
	xor esi, esi
	mov edx, 1
	mov rcx, rbx
	call play_movie
	jmp .L903ec
.L907b9:
	lea rdi, [rbp - 112]
	call qword ptr [rip + pthread_attr_destroy_ptr]
	mov r13, qword ptr [rbp - 56]
	mov qword ptr [rip + tv_video_stream_v1003], r14
	mov r15, r14
	movabs r12, 2361183241434822607
	jmp .L90010
	.size service_movie_playback_8df00, . - service_movie_playback_8df00
.endif

// Saves the playback position and joins the movie threads.
.ifndef FROM_C_stop_movie_playback_92580
	.section .text.stop_movie_playback_92580,"ax",@progbits
	.globl stop_movie_playback_92580
	.type stop_movie_playback_92580,@function
stop_movie_playback_92580:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	movsxd rsi, dword ptr [rip + television_data_367a738]
	test rsi, rsi
	js .L92623
	movabs rax, 2361183241434822607
	mov rdi, qword ptr [rip + tv_resume_positions_v1003]
	movsxd r8, dword ptr [rip + tv_first_entry_index_v1003]
	imul qword ptr [rip + tv_position_ms_v1003]
	mov rcx, rdx
	mov rax, rdx
	mov rdx, qword ptr [rip + tv_video_stream_v1003]
	shr rax, 63
	sar rcx, 7
	add rcx, rax
	test rdx, rdx
	je .L925fd
	cmp dword ptr [rdx + 28], 0
	je .L925fd
	movabs rax, 4835703278458516699
	imul qword ptr [rdx + 144]
	mov rax, rdx
	sar rdx, 18
	shr rax, 63
	add rdx, rax
	jmp .L925ff
.L925fd:
	xor edx, edx
.L925ff:
	sub rsi, r8
	cmp ecx, 15
	jl .L9261c
	test rdx, rdx
	je .L9261e
	mov eax, ecx
	add rdx, -60
	and eax, 2147483647
	cmp rax, rdx
	jle .L9261e
.L9261c:
	xor ecx, ecx
.L9261e:
	cmp ecx, dword ptr [rdi + 4*rsi]
	jne .L9262e
.L92623:
	cmp dword ptr [rip + is_tv_playback_stopped_v1003], 0
	jne .L9263b
	jmp .L92640
.L9262e:
	mov dword ptr [rdi + 4*rsi], ecx
	mov dword ptr [rip + is_tv_playback_stopped_v1003], 1
.L9263b:
	call save_movie_resume_positions_db220
.L92640:
	vmovsd xmm0, qword ptr [rip + television_long_ab8360]
	mov rbx, qword ptr [rip + tv_video_stream_v1003]
	mov dword ptr [rip + television_data_367a748], 0
	vmovups xmmword ptr [rip + television_data_367a738], xmm0
	test rbx, rbx
	je .L926d8
	mov dword ptr [rbx + 16], 1
	mov edi, dword ptr [rbx + 160]
	mov rax, qword ptr [rip + data_4df0b68]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L9268e
	call rax
.L9268e:
	mov qword ptr [rip + tv_video_stream_v1003], 0
	mov r14, qword ptr [rip + tv_video_decoder_v1003]
	test r14, r14
	je .L926c5
	mov rdi, qword ptr [r14]
	mov r15, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call r15
	mov rdi, qword ptr [r14 + 8]
	xor esi, esi
	call r15
	mov rdi, r14
	call free_tv_stream
.L926c5:
	mov qword ptr [rip + tv_video_decoder_v1003], rbx
	mov dword ptr [rip + tv_playback_flags_v1003], 0
	jmp .L926e4
.L926d8:
	mov rbx, qword ptr [rip + tv_video_decoder_v1003]
	test rbx, rbx
	je .L9270f
.L926e4:
	mov rdi, qword ptr [rbx]
	mov r14, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call r14
	mov rdi, qword ptr [rbx + 8]
	xor esi, esi
	call r14
	mov rdi, rbx
	call free_tv_stream
	mov qword ptr [rip + tv_video_decoder_v1003], 0
.L9270f:
	mov rdi, qword ptr [rip + tv_channel_list_stamp_v1003]
	call qword ptr [rip + free_ptr]
	mov qword ptr [rip + tv_channel_list_stamp_v1003], 0
	mov qword ptr [rip + tv_channel_mark_address_v1003], 0
	mov dword ptr [rip + tv_publish_state_v1003], 0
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
	.size stop_movie_playback_92580, . - stop_movie_playback_92580
.endif

// Stops the running TV stream, joins its threads and frees it.
.ifndef FROM_C_stop_tv_stream
	.section .text.stop_tv_stream,"ax",@progbits
	.globl stop_tv_stream
	.type stop_tv_stream,@function
stop_tv_stream:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, qword ptr [rip + tv_video_stream_v1003]
	test r14, r14
	je .Ld9188
	mov dword ptr [r14 + 16], 1
	mov edi, dword ptr [r14 + 160]
	mov rax, qword ptr [rip + data_4df0b68]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .Ld9140
	call rax
.Ld9140:
	mov qword ptr [rip + tv_video_stream_v1003], 0
	mov rbx, qword ptr [rip + tv_video_decoder_v1003]
	test rbx, rbx
	je .Ld9177
	mov rdi, qword ptr [rbx]
	mov r15, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call r15
	mov rdi, qword ptr [rbx + 8]
	xor esi, esi
	call r15
	mov rdi, rbx
	call free_tv_stream
.Ld9177:
	mov qword ptr [rip + tv_video_decoder_v1003], r14
	mov dword ptr [rip + tv_playback_flags_v1003], 0
.Ld9188:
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
	int3
	int3
	.size stop_tv_stream, . - stop_tv_stream
.endif

// Reads all m3u playlists into the channel and group list.
.ifndef FROM_C_load_tv_channel_list
	.section .text.load_tv_channel_list,"ax",@progbits
	.globl load_tv_channel_list
	.type load_tv_channel_list,@function
load_tv_channel_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1864
	mov eax, dword ptr [rip + television_data_367a4f4]
	or eax, 1
	vmovd xmm0, eax
	vmovdqu xmmword ptr [rip + television_data_367a4f4], xmm0
	call publish_tv_status
	cmp qword ptr [rip + tv_channel_table_v1003], 0
	jne .Ld91ef
	mov edi, 1
	mov esi, 149520
	call qword ptr [rip + calloc_ptr]
	mov qword ptr [rip + tv_channel_table_v1003], rax
.Ld91ef:
	mov rdi, qword ptr [rip + tv_channel_list_stamp_v1003]
	call qword ptr [rip + free_ptr]
	mov qword ptr [rip + tv_channel_list_stamp_v1003], 0
	mov qword ptr [rbp - 144], 0
	mov rax, qword ptr [rip + tv_channel_table_v1003]
	mov qword ptr [rbp - 48], rax
	test rax, rax
	je .Ld94e9
	lea rdi, [rip + aDataLeonidaMod_7]
	call qword ptr [rip + opendir_ptr]
	test rax, rax
	je .Ld930d
	mov rbx, qword ptr [rip + readdir_ptr]
	mov r14, rax
	mov qword ptr [rbp - 144], 0
	jmp .Ld9292
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld9260:
	mov rdi, r13
	call qword ptr [rip + strdup_ptr]
	mov rcx, qword ptr [rbp - 144]
	cmp rax, 1
	movsxd rcx, ecx
	mov qword ptr [rbp + 8*rcx - 1392], rax
	sbb ecx, -1
	mov qword ptr [rbp - 144], rcx
.Ld9289:
	cmp dword ptr [rbp - 144], 64
	jge .Ld9304
.Ld9292:
	mov rdi, r14
	call rbx
	test rax, rax
	je .Ld9304
	mov r13, rax
	mov r15, rax
	add r13, 8
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	cmp byte ptr [r15 + 8], 46
	mov r12, rax
	setne al
	cmp r12, 5
	setae cl
	and cl, al
	cmp cl, 1
	jne .Ld9289
	lea rdi, [r13 + r12 - 4]
	lea rsi, [rip + aM3u]
	.byte 0x67,0xe8,0x26,0xa7,0xf9,0xff
	test eax, eax
	je .Ld9260
	cmp r12, 6
	jb .Ld9289
	add r12, r13
	lea rsi, [rip + aM3u8]
	add r12, -5
	mov rdi, r12
	.byte 0x67,0xe8,0x05,0xa7,0xf9,0xff
	test eax, eax
	jne .Ld9289
	jmp .Ld9260
.Ld9304:
	mov rdi, r14
	call qword ptr [rip + closedir_ptr]
.Ld930d:
	movsxd r15, dword ptr [rbp - 144]
	lea rcx, [rip + compare_channel_names]
	lea rdi, [rbp - 1392]
	mov edx, 8
	mov rsi, r15
	call qword ptr [rip + qsort_ptr]
	mov rbx, qword ptr [rbp - 48]
	mov edx, 2048
	xor esi, esi
	xor r13d, r13d
	mov rdi, rbx
	call qword ptr [rip + memset_ptr]
	movabs rax, 4294967296
	cmp r15d, 1
	mov qword ptr [rbx + 149504], rax
	mov eax, r15d
	mov dword ptr [rbx + 149512], 0
	adc eax, 0
	test eax, eax
	jle .Ld9f26
	mov qword ptr [rbp - 80], r15
	mov eax, eax
	lea r13, [rbp - 880]
	xor ebx, ebx
	xor r15d, r15d
	mov qword ptr [rbp - 128], rax
	jmp .Ld93a2
	.byte 0x0f,0x1f,0x40,0x00
.Ld9390:
	lea r15, [r15 + r14 + 1]
.Ld9395:
	inc rbx
	cmp qword ptr [rbp - 128], rbx
	je .Ld948e
.Ld93a2:
	cmp rbx, qword ptr [rbp - 80]
	jge .Ld93d0
	mov r8, qword ptr [rbp + 8*rbx - 1392]
	mov esi, 512
	mov rdi, r13
	lea rdx, [rip + aSS]
	lea rcx, [rip + aDataLeonidaMod_7]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	jmp .Ld93f1
.Ld93d0:
	vmovdqu xmm0, xmmword ptr [rip + television_block_a73692]
	movabs rax, 32989116299113519
	vmovdqa xmmword ptr [rbp - 880], xmm0
	mov qword ptr [rbp - 867], rax
.Ld93f1:
	mov rdi, r13
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .Ld9450
	mov rdi, rax
	xor esi, esi
	mov edx, 2
	mov r12, rax
	call qword ptr [rip + fseek_ptr]
	mov r14d, 0
	test eax, eax
	jne .Ld9438
	mov rdi, r12
	call qword ptr [rip + ftell_ptr]
	mov rcx, rax
	sar rcx, 63
	andn r14, rcx, rax
.Ld9438:
	mov rdi, r12
	call qword ptr [rip + fclose_ptr]
	jmp .Ld9453
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld9450:
	xor r14d, r14d
.Ld9453:
	lea rax, [r15 + r14 - 8388608]
	mov qword ptr [rbp + 8*rbx - 1904], r14
	cmp rax, -8388610
	ja .Ld9390
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp + 8*rbx - 1904], 0
	mov dword ptr [rax + 149512], 1
	jmp .Ld9395
.Ld948e:
	cmp r15, qword ptr [rbp - 128]
	jbe .Ld94f1
	mov rdi, r15
	call qword ptr [rip + malloc_ptr]
	xor r13d, r13d
	mov qword ptr [rip + tv_channel_list_stamp_v1003], rax
	test rax, rax
	je .Lda1fa
	mov rax, qword ptr [rbp - 48]
	mov r15, qword ptr [rbp - 80]
	lea rdi, [rbp - 880]
	xor r8d, r8d
	mov dword ptr [rbp - 156], 0
	lea rcx, [rax + 2048]
	add rax, 32
	mov qword ptr [rbp - 168], rax
	xor eax, eax
	mov qword ptr [rbp - 192], rcx
	jmp .Ld9546
.Ld94e9:
	xor r13d, r13d
	jmp .Lda713
.Ld94f1:
	mov r15, qword ptr [rbp - 80]
	xor r13d, r13d
	cmp dword ptr [rbp - 144], 0
	jg .Ld9f2f
	jmp .Ld9f56
.Ld950a:
	mov rax, qword ptr [rbp - 48]
	mov r15, qword ptr [rbp - 80]
	mov dword ptr [rax + 149512], 1
	.byte 0x0f,0x1f,0x40,0x00
.Ld9520:
	mov rax, qword ptr [rbp - 176]
	inc dword ptr [rbp - 156]
	lea r8, [r8 + rax + 1]
.Ld9532:
	mov rax, qword ptr [rbp - 184]
	inc rax
	cmp rax, qword ptr [rbp - 128]
	je .Ld9f1f
.Ld9546:
	mov rdx, qword ptr [rbp + 8*rax - 1904]
	mov qword ptr [rbp - 184], rax
	mov qword ptr [rbp - 176], rdx
	test rdx, rdx
	je .Ld9532
	mov qword ptr [rbp - 64], r8
	cmp rax, r15
	jge .Ld95a0
	mov r8, qword ptr [rbp + 8*rax - 1392]
	mov esi, 512
	lea rdi, [rbp - 880]
	lea rdx, [rip + aSS]
	lea rcx, [rip + aDataLeonidaMod_7]
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rbp - 880]
	jmp .Ld95c1
.Ld95a0:
	vmovdqu xmm0, xmmword ptr [rip + television_block_a73692]
	movabs rax, 32989116299113519
	vmovdqa xmmword ptr [rbp - 880], xmm0
	mov qword ptr [rbp - 867], rax
.Ld95c1:
	lea rsi, [rip + aRb]
	vzeroupper
	call qword ptr [rip + fopen_ptr]
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rbp - 336], ymm0
	vmovdqu ymmword ptr [rbp - 368], ymm0
	test rax, rax
	je .Ld9710
	mov rdi, qword ptr [rip + tv_channel_list_stamp_v1003]
	add rdi, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 176]
	mov esi, 1
	mov rcx, rax
	mov r14, rax
	vzeroupper
	call qword ptr [rip + fread_ptr]
	mov rdi, r14
	mov qword ptr [rbp - 56], rax
	call qword ptr [rip + fclose_ptr]
	mov rax, qword ptr [rbp - 184]
	cmp rax, r15
	jge .Ld9720
	mov r14, qword ptr [rbp + 8*rax - 1392]
	mov esi, 46
	mov rdi, r14
	call qword ptr [rip + strrchr_ptr]
	sub eax, r14d
	lea rbx, [rbp - 368]
	mov esi, 64
	lea rdx, [rip + aS_1]
	mov r8, r14
	mov ecx, eax
	mov rdi, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cmp byte ptr [rbp - 368], 0
	mov r10, qword ptr [rip + tv_channel_list_stamp_v1003]
	je .Ld9727
	mov rdi, rbx
	mov r13, r10
	call qword ptr [rip + strlen_ptr]
	mov esi, 32
	lea rdi, [rbp - 288]
	mov rdx, rbx
	mov rcx, rax
	call copy_clean_utf8_name
	test rax, rax
	je .Ld9702
	mov rax, qword ptr [rbp - 48]
	mov r14d, dword ptr [rax + 149508]
	cmp r14, 2
	jb .Ld9740
	mov r12, qword ptr [rbp - 168]
	mov eax, 1
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Ld96d0:
	mov rdi, r12
	lea rsi, [rbp - 288]
	mov qword ptr [rbp - 88], rax
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Ld976d
	mov rax, qword ptr [rbp - 88]
	add r12, 32
	inc rax
	cmp r14, rax
	jne .Ld96d0
	cmp r14d, 63
	jbe .Ld9740
.Ld9702:
	mov qword ptr [rbp - 88], 0
	jmp .Ld976d
	.byte 0x0f,0x1f,0x40,0x00
.Ld9710:
	mov r8, qword ptr [rbp - 64]
	lea rdi, [rbp - 880]
	jmp .Ld9532
.Ld9720:
	mov r10, qword ptr [rip + tv_channel_list_stamp_v1003]
.Ld9727:
	mov r8, qword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 56]
	mov qword ptr [rbp - 88], 0
	lea rdi, [rbp - 880]
	jmp .Ld977f
.Ld9740:
	mov rbx, qword ptr [rbp - 48]
	shl r14, 5
	lea rsi, [rbp - 288]
	add r14, rbx
	mov rdi, r14
	call qword ptr [rip + strcpy_ptr]
	mov eax, dword ptr [rbx + 149508]
	mov qword ptr [rbp - 88], rax
	inc eax
	mov dword ptr [rbx + 149508], eax
.Ld976d:
	mov r8, qword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 56]
	lea rdi, [rbp - 880]
	mov r10, r13
.Ld977f:
	lea r11, [r10 + r8]
	cmp r9, 3
	jb .Ld97ab
	movzx eax, word ptr [r11]
	movzx ecx, byte ptr [r11 + 2]
	xor edx, edx
	xor eax, 48111
	xor ecx, 191
	or cx, ax
	sete dl
	lea r13, [rdx + 2*rdx]
	jmp .Ld97ae
.Ld97ab:
	xor r13d, r13d
.Ld97ae:
	mov byte ptr [r11 + r9], 0
	cmp r13, r9
	jae .Ld9520
	mov rcx, qword ptr [rbp - 88]
	mov rax, r10
	mov qword ptr [rbp - 96], 0
	mov dword ptr [rbp - 136], 0
	mov qword ptr [rbp - 112], r10
	mov qword ptr [rbp - 104], r11
	neg rax
	mov qword ptr [rbp - 152], rax
	mov qword ptr [rbp - 120], rcx
	jmp .Ld9801
	nop dword ptr [rax]
.Ld97f0:
	mov r15, qword ptr [rbp - 80]
.Ld97f4:
	mov r13, qword ptr [rbp - 72]
	cmp r13, r9
	jae .Ld9520
.Ld9801:
	lea rdx, [r13 + 1]
	mov rax, r13
	cmp r9, rdx
	mov rcx, rdx
	cmova rcx, r9
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld9820:
	movzx esi, byte ptr [r11 + rdx - 1]
	cmp esi, 10
	je .Ld9840
	cmp esi, 13
	je .Ld9840
	cmp rdx, r9
	lea rdx, [rdx + 1]
	jb .Ld9820
	mov qword ptr [rbp - 72], r9
	jmp .Ld986b
	nop
.Ld9840:
	cmp rdx, r9
	jae .Ld985c
	mov ecx, 0
	cmp sil, 13
	jne .Ld985e
	xor ecx, ecx
	cmp byte ptr [r11 + rdx], 10
	sete cl
	jmp .Ld985e
.Ld985c:
	xor ecx, ecx
.Ld985e:
	add rcx, rdx
	dec rdx
	mov qword ptr [rbp - 72], rcx
	mov rcx, rdx
.Ld986b:
	lea r13, [r11 + rax]
	cmp rax, rcx
	jae .Ld988f
	lea rax, [r11 + rcx]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld9880:
	cmp byte ptr [r13], 32
	ja .Ld988f
	inc r13
	cmp r13, rax
	jb .Ld9880
.Ld988f:
	mov rsi, qword ptr [rbp - 152]
	lea rax, [r10 + rcx]
	mov rdx, rax
	neg rdx
	add rsi, r13
	sub rsi, rcx
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld98b0:
	mov r12, rax
	mov r14, rdx
	mov rbx, rsi
	lea r15, [rax + r8]
	cmp r15, r13
	jbe .Ld98d7
	cmp byte ptr [r12 + r8 - 1], 33
	lea rax, [r12 - 1]
	lea rdx, [r14 + 1]
	lea rsi, [rbx + 1]
	jb .Ld98b0
.Ld98d7:
	mov byte ptr [r12 + r8], 0
	cmp r15, r13
	je .Ld97f0
	cmp byte ptr [r13], 35
	jne .Ld9a00
	mov rax, qword ptr [rip + strncasecmp_ptr]
	mov edx, 8
	mov rdi, r13
	lea rsi, [rip + aExtinf]
	call rax
	test eax, eax
	je .Ld9b51
	mov edx, 8
	mov rdi, r13
	lea rsi, [rip + aExtgrp]
	call qword ptr [rip + strncasecmp_ptr]
	mov r15, qword ptr [rbp - 80]
	test eax, eax
	jne .Ld9e6b
	mov rcx, qword ptr [rbp - 64]
	add r13, 8
	mov esi, 32
	lea rdi, [rbp - 224]
	mov rdx, r13
	sub rcx, rbx
	add rcx, -8
	call copy_clean_utf8_name
	test rax, rax
	je .Ld9dea
	mov rax, qword ptr [rbp - 48]
	mov r13, qword ptr [rbp - 72]
	mov r14d, dword ptr [rax + 149508]
	cmp r14, 2
	jb .Ld99c6
	mov r12, qword ptr [rbp - 168]
	mov eax, 1
	mov qword ptr [rbp - 120], rax
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld9990:
	mov rdi, r12
	lea rsi, [rbp - 224]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Ld9df6
	mov rcx, qword ptr [rbp - 120]
	add r12, 32
	inc rcx
	mov qword ptr [rbp - 120], rcx
	cmp r14, rcx
	jne .Ld9990
	cmp r14d, 63
	ja .Ld9dee
.Ld99c6:
	mov rbx, qword ptr [rbp - 48]
	shl r14, 5
	lea rsi, [rbp - 224]
	add r14, rbx
	mov rdi, r14
	call qword ptr [rip + strcpy_ptr]
	mov eax, dword ptr [rbx + 149508]
	mov qword ptr [rbp - 120], rax
	inc eax
	mov dword ptr [rbx + 149508], eax
	jmp .Ld9df6
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld9a00:
	mov rax, qword ptr [rbp - 48]
	mov ebx, dword ptr [rax + 149504]
	cmp ebx, 2048
	jae .Ld950a
	mov rdi, r13
	mov esi, 124
	call qword ptr [rip + strchr_ptr]
	mov r15, qword ptr [rbp - 80]
	test rax, rax
	je .Ld9a3a
	mov rcx, qword ptr [rbp - 48]
	mov byte ptr [rax], 0
	mov ebx, dword ptr [rcx + 149504]
.Ld9a3a:
	mov eax, ebx
	mov rcx, qword ptr [rbp - 192]
	vpxor xmm0, xmm0, xmm0
	shl rax, 6
	cmp dword ptr [rbp - 136], 0
	lea r12, [rcx + rax]
	vmovdqu ymmword ptr [rcx + rax + 32], ymm0
	vmovdqu ymmword ptr [rcx + rax], ymm0
	je .Ld9ab5
	cmp byte ptr [rbp - 288], 0
	je .Ld9ab5
	mov rdi, r12
	lea rsi, [rbp - 288]
	vzeroupper
	call qword ptr [rip + strcpy_ptr]
	mov rbx, qword ptr [rip + strncasecmp_ptr]
	cmp byte ptr [r12], 0
	jne .Ld9ad0
.Ld9a8d:
	mov rax, qword ptr [rbp - 48]
	mov esi, 52
	mov rdi, r12
	lea rdx, [rip + aChannelU]
	mov ecx, dword ptr [rax + 149504]
	xor eax, eax
	inc ecx
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	jmp .Ld9ad0
.Ld9ab5:
	cmp dword ptr [rbp - 136], 0
	mov rbx, qword ptr [rip + strncasecmp_ptr]
	je .Ld9c01
	cmp byte ptr [r12], 0
	je .Ld9a8d
.Ld9ad0:
	cmp dword ptr [rbp - 136], 2
	mov rax, qword ptr [rbp - 120]
	mov edx, 7
	mov rdi, r13
	lea rsi, [rip + aHttp]
	cmove eax, dword ptr [rbp - 96]
	mov word ptr [r12 + 52], ax
	vzeroupper
	call rbx
	test eax, eax
	je .Ld9b18
	mov edx, 8
	mov rdi, r13
	lea rsi, [rip + aHttps]
	call rbx
	mov cl, 4
	test eax, eax
	jne .Ld9e20
.Ld9b18:
	mov rdi, r13
	lea rsi, [rip + text_aa71e4]
	call qword ptr [rip + strcspn_ptr]
	mov r14, rax
	cmp rax, 5
	jb .Ld9bba
	lea rdi, [r13 + r14 - 5]
	mov edx, 5
	lea rsi, [rip + aM3u8]
	call rbx
	test eax, eax
	jne .Ld9bc0
	jmp .Ld9bfa
.Ld9b51:
	mov rdx, qword ptr [rbp - 64]
	lea r12, [r12 + rdx - 2]
	jmp .Ld9b63
	.byte 0x0f,0x1f,0x40,0x00
.Ld9b60:
	dec r12
.Ld9b63:
	cmp r12, r13
	jb .Ld9b8d
	cmp byte ptr [r12], 34
	jne .Ld9b60
	cmp byte ptr [r12 + 1], 44
	jne .Ld9b60
	mov rbx, qword ptr [rip + strncasecmp_ptr]
	mov rcx, rdx
	add r12, 2
	sub rcx, r14
	jmp .Ld9c7d
.Ld9b8d:
	sub rdx, rbx
	mov rdi, r13
	mov esi, 34
	call qword ptr [rip + memchr_ptr]
	mov rdi, r13
	mov esi, 44
	test rax, rax
	je .Ld9c5e
	call qword ptr [rip + strrchr_ptr]
	jmp .Ld9c64
.Ld9bba:
	cmp r14, 4
	jne .Ld9bf3
.Ld9bc0:
	lea r14, [r13 + r14 - 4]
	mov edx, 4
	lea rsi, [rip + aM3u]
	mov rdi, r14
	call rbx
	test eax, eax
	je .Ld9bfa
	mov edx, 4
	mov rdi, r14
	lea rsi, [rip + aMpd]
	call rbx
	test eax, eax
	je .Ld9e1b
.Ld9bf3:
	mov cl, 2
	jmp .Ld9e20
.Ld9bfa:
	mov cl, 1
	jmp .Ld9e20
.Ld9c01:
	mov rdi, r13
	lea rsi, [rip + text_a987b6]
	vzeroupper
	call qword ptr [rip + strstr_ptr]
	lea r14, [rax + 3]
	test rax, rax
	lea rsi, [rip + text_aa71e4]
	cmove r14, r13
	mov rdi, r14
	call qword ptr [rip + strcspn_ptr]
	test rax, rax
	je .Ld9e87
	mov rsi, rax
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Ld9c40:
	cmp byte ptr [r14 + rsi - 1], 47
	jne .Ld9c55
	lea rax, [r14 + rsi - 1]
	dec rsi
	cmp rax, r14
	ja .Ld9c40
.Ld9c55:
	lea rax, [r14 + rsi]
	jmp .Ld9e8c
.Ld9c5e:
	call qword ptr [rip + strchr_ptr]
.Ld9c64:
	mov rcx, qword ptr [rbp - 64]
	mov rbx, qword ptr [rip + strncasecmp_ptr]
	lea r12, [rax + 1]
	sub rcx, r14
	test rax, rax
	cmove r12, r15
.Ld9c7d:
	sub rcx, r12
	mov esi, 52
	lea rdi, [rbp - 288]
	mov rdx, r12
	call copy_clean_utf8_name
	mov r15, qword ptr [rbp - 80]
	lea r14, [r13 + 21]
	mov dword ptr [rbp - 136], 1
	cmp r14, r12
	jbe .Ld9cb8
.Ld9cab:
	mov qword ptr [rbp - 96], 0
	jmp .Ld9e6b
.Ld9cb8:
	lea rdi, [r13 + 8]
	mov edx, 11
	lea rsi, [rip + aGroupTitle]
	call rbx
	test eax, eax
	jne .Ld9cdc
	cmp byte ptr [r13 + 19], 61
	jne .Ld9cdc
	cmp byte ptr [r13 + 20], 34
	je .Ld9d3a
.Ld9cdc:
	add r13, 22
	jmp .Ld9cf3
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld9cf0:
	inc r13
.Ld9cf3:
	cmp r13, r12
	ja .Ld9cab
	lea rdi, [r13 - 13]
	mov edx, 11
	lea rsi, [rip + aGroupTitle]
	call rbx
	test eax, eax
	jne .Ld9cf0
	cmp byte ptr [r13 - 2], 61
	jne .Ld9cf0
	cmp byte ptr [r13 - 1], 34
	jne .Ld9cf0
	movzx eax, byte ptr [r13 - 14]
	cmp rax, 58
	ja .Ld9cf0
	movabs rcx, 288230380446679552
	bt rcx, rax
	jae .Ld9cf0
	mov r14, r13
.Ld9d3a:
	sub r12, r14
	mov rdi, r14
	mov esi, 34
	mov rdx, r12
	call qword ptr [rip + memchr_ptr]
	mov r13, qword ptr [rbp - 72]
	test rax, rax
	je .Ld9ed6
	sub rax, r14
	mov esi, 32
	lea rdi, [rbp - 224]
	mov rdx, r14
	mov rcx, rax
	call copy_clean_utf8_name
	test rax, rax
	je .Ld9dd6
	mov rax, qword ptr [rbp - 48]
	mov r14d, dword ptr [rax + 149508]
	cmp r14, 2
	jb .Ld9ee3
	mov r12, qword ptr [rbp - 168]
	mov eax, 1
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Ld9da0:
	mov rdi, r12
	lea rsi, [rbp - 224]
	mov qword ptr [rbp - 96], rax
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Ld9f10
	mov rax, qword ptr [rbp - 96]
	add r12, 32
	inc rax
	cmp r14, rax
	jne .Ld9da0
	cmp r14d, 63
	jbe .Ld9ee3
.Ld9dd6:
	mov qword ptr [rbp - 96], 0
	mov dword ptr [rbp - 136], 2
	jmp .Ld9df6
.Ld9dea:
	mov r13, qword ptr [rbp - 72]
.Ld9dee:
	mov qword ptr [rbp - 120], 0
.Ld9df6:
	mov r8, qword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 56]
	mov r10, qword ptr [rbp - 112]
	mov r11, qword ptr [rbp - 104]
	lea rdi, [rbp - 880]
	cmp r13, r9
	jb .Ld9801
	jmp .Ld9520
.Ld9e1b:
	mov cl, 3
	nop dword ptr [rax]
.Ld9e20:
	mov edx, 6
	mov rdi, r13
	lea rsi, [rip + aHttps_0]
	mov byte ptr [r12 + 54], cl
	call rbx
	mov rdx, qword ptr [rbp - 48]
	test eax, eax
	mov dword ptr [rbp - 136], 0
	sete byte ptr [r12 + 55]
	mov eax, dword ptr [rdx + 149504]
	lea ecx, [rax + 1]
	mov dword ptr [rdx + 149504], ecx
	mov rcx, qword ptr [rbp - 88]
	mov qword ptr [rdx + 8*rax + 133120], r13
	mov qword ptr [rbp - 120], rcx
.Ld9e6b:
	mov r8, qword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 56]
	mov r10, qword ptr [rbp - 112]
	mov r11, qword ptr [rbp - 104]
	lea rdi, [rbp - 880]
	jmp .Ld97f4
.Ld9e87:
	add rax, r14
	xor esi, esi
.Ld9e8c:
	add rsi, r14
	sub rsi, rax
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld9ea0:
	mov rdx, rax
	mov rcx, rsi
	cmp rax, r14
	jbe .Ld9eb9
	cmp byte ptr [rdx - 1], 47
	lea rax, [rdx - 1]
	lea rsi, [rcx + 1]
	jne .Ld9ea0
.Ld9eb9:
	mov esi, 52
	mov rdi, r12
	call copy_clean_utf8_name
	cmp byte ptr [r12], 0
	jne .Ld9ad0
	jmp .Ld9a8d
.Ld9ed6:
	mov qword ptr [rbp - 96], 0
	jmp .Ld9df6
.Ld9ee3:
	mov rbx, qword ptr [rbp - 48]
	shl r14, 5
	lea rsi, [rbp - 224]
	add r14, rbx
	mov rdi, r14
	call qword ptr [rip + strcpy_ptr]
	mov eax, dword ptr [rbx + 149508]
	mov qword ptr [rbp - 96], rax
	inc eax
	mov dword ptr [rbx + 149508], eax
.Ld9f10:
	mov dword ptr [rbp - 136], 2
	jmp .Ld9df6
.Ld9f1f:
	movsxd r13, dword ptr [rbp - 156]
.Ld9f26:
	cmp dword ptr [rbp - 144], 0
	jle .Ld9f56
.Ld9f2f:
	mov r14, qword ptr [rip + free_ptr]
	xor ebx, ebx
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld9f40:
	mov rdi, qword ptr [rbp + 8*rbx - 1392]
	vzeroupper
	call r14
	inc rbx
	cmp r15, rbx
	jne .Ld9f40
.Ld9f56:
	mov rbx, qword ptr [rip + tv_channel_table_v1003]
	test rbx, rbx
	je .Lda713
	cmp qword ptr [rip + tv_channel_list_stamp_v1003], 0
	jne .Ld9f9e
	mov edx, 2048
	mov rdi, rbx
	xor esi, esi
	vzeroupper
	call qword ptr [rip + memset_ptr]
	movabs rax, 4294967296
	mov qword ptr [rbx + 149504], rax
	mov dword ptr [rbx + 149512], 0
.Ld9f9e:
	movsxd rsi, dword ptr [rip + television_data_367a738]
	test rsi, rsi
	js .Lda037
	movabs rax, 2361183241434822607
	mov rdi, qword ptr [rip + tv_resume_positions_v1003]
	movsxd r8, dword ptr [rip + tv_first_entry_index_v1003]
	imul qword ptr [rip + tv_position_ms_v1003]
	mov rcx, rdx
	mov rax, rdx
	mov rdx, qword ptr [rip + tv_video_stream_v1003]
	shr rax, 63
	sar rcx, 7
	add rcx, rax
	test rdx, rdx
	je .Lda011
	cmp dword ptr [rdx + 28], 0
	je .Lda011
	movabs rax, 4835703278458516699
	imul qword ptr [rdx + 144]
	mov rax, rdx
	sar rdx, 18
	shr rax, 63
	add rdx, rax
	jmp .Lda013
.Lda011:
	xor edx, edx
.Lda013:
	sub rsi, r8
	cmp ecx, 15
	jl .Lda030
	test rdx, rdx
	je .Lda032
	mov eax, ecx
	add rdx, -60
	and eax, 2147483647
	cmp rax, rdx
	jle .Lda032
.Lda030:
	xor ecx, ecx
.Lda032:
	cmp ecx, dword ptr [rdi + 4*rsi]
	jne .Lda042
.Lda037:
	cmp dword ptr [rip + is_tv_playback_stopped_v1003], 0
	jne .Lda04f
	jmp .Lda057
.Lda042:
	mov dword ptr [rdi + 4*rsi], ecx
	mov dword ptr [rip + is_tv_playback_stopped_v1003], 1
.Lda04f:
	vzeroupper
	call save_movie_resume_positions_db220
.Lda057:
	vmovdqa xmm0, xmmword ptr [rip + television_block_ab6bf0]
	mov qword ptr [rip + tv_entry_change_state_v1003], 0
	mov qword ptr [rbp - 48], rbx
	mov eax, dword ptr [rbx + 149504]
	mov dword ptr [rip + tv_first_entry_index_v1003], eax
	vmovdqu xmmword ptr [rip + tv_current_entry_info_v1003], xmm0
	mov r14, qword ptr [rip + tv_entry_paths_v1003]
	test r14, r14
	je .Lda09f
	mov rax, qword ptr [rip + tv_resume_positions_v1003]
	test r14, r14
	jne .Lda0d1
	jmp .Lda634
.Lda09f:
	mov rbx, qword ptr [rip + malloc_ptr]
	mov edi, 100000
	vzeroupper
	call rbx
	mov edi, 2000
	mov r14, rax
	mov qword ptr [rip + tv_entry_paths_v1003], rax
	call rbx
	mov qword ptr [rip + tv_resume_positions_v1003], rax
	test r14, r14
	je .Lda634
.Lda0d1:
	test rax, rax
	je .Lda634
	mov edi, 51200
	vzeroupper
	call qword ptr [rip + malloc_ptr]
	lea rdi, [rip + aDataLeonidaMod_8]
	lea rsi, [rip + byte_a816a4]
	xor edx, edx
	mov rcx, r14
	xor r8d, r8d
	mov r9d, 500
	mov r12, rax
	call list_movie_folder_dafd0
	mov ebx, eax
	mov qword ptr [rbp - 56], r13
	test r12, r12
	je .Lda210
	lea rdi, [rip + aDataLeonidaMod_8]
	lea rsi, [rip + byte_a816a4]
	mov edx, 1
	mov rcx, r12
	xor r8d, r8d
	mov r9d, 256
	call list_movie_folder_dafd0
	test eax, eax
	mov dword ptr [rbp - 88], eax
	setg dl
	cmp ebx, 500
	setl cl
	and cl, dl
	cmp cl, 1
	jne .Lda21c
	mov eax, eax
	mov r14d, 1
	mov qword ptr [rbp - 80], r12
	mov qword ptr [rbp - 72], rax
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lda170:
	mov r13, qword ptr [rip + snprintf_ptr]
	mov esi, 512
	lea rdi, [rbp - 880]
	lea rdx, [rip + aSS]
	lea rcx, [rip + aDataLeonidaMod_8]
	mov r8, r12
	xor eax, eax
	call r13
	lea r15, [rbp - 368]
	mov esi, 80
	lea rdx, [rip + aS_4]
	mov rcx, r12
	xor eax, eax
	mov rdi, r15
	call r13
	mov rcx, qword ptr [rip + tv_entry_paths_v1003]
	lea rdi, [rbp - 880]
	mov rsi, r15
	xor edx, edx
	mov r8d, ebx
	mov r9d, 500
	call list_movie_folder_dafd0
	cmp r14, qword ptr [rbp - 72]
	jae .Lda225
	inc r14
	add r12, 200
	mov ebx, eax
	cmp eax, 500
	jl .Lda170
	mov dword ptr [rbp - 128], ebx
	jmp .Lda228
.Lda1fa:
	mov r15, qword ptr [rbp - 80]
	cmp dword ptr [rbp - 144], 0
	jg .Ld9f2f
	jmp .Ld9f56
.Lda210:
	mov dword ptr [rbp - 128], ebx
	mov dword ptr [rbp - 88], 0
	jmp .Lda21f
.Lda21c:
	mov dword ptr [rbp - 128], ebx
.Lda21f:
	mov r14, qword ptr [rbp - 48]
	jmp .Lda230
.Lda225:
	mov dword ptr [rbp - 128], eax
.Lda228:
	mov r14, qword ptr [rbp - 48]
	mov r12, qword ptr [rbp - 80]
.Lda230:
	mov rdi, r12
	call qword ptr [rip + free_ptr]
	mov ecx, 2048
	sub ecx, dword ptr [r14 + 149504]
	mov eax, dword ptr [rbp - 128]
	xor edx, edx
	cmp eax, ecx
	mov dword ptr [rbp - 112], ecx
	seta dl
	cmovb ecx, eax
	mov dword ptr [rbp - 104], edx
	mov dword ptr [rbp - 152], ecx
	test ecx, ecx
	jle .Lda4a5
	lea rax, [r14 + 2048]
	mov rcx, qword ptr [rip + tv_entry_paths_v1003]
	mov qword ptr [rbp - 120], rax
	mov eax, dword ptr [rbp - 152]
	mov qword ptr [rbp - 64], rax
	lea rax, [r14 + 32]
	mov qword ptr [rbp - 136], rax
	xor eax, eax
	.byte 0xe9,0x7e,0x00,0x00,0x00
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lda2a0:
	shl rbx, 5
	lea rsi, [rbp - 1904]
	add rbx, r14
	mov rdi, rbx
	call qword ptr [rip + strcpy_ptr]
	mov r15d, dword ptr [r14 + 149508]
	lea eax, [r15 + 1]
	mov dword ptr [r14 + 149508], eax
.Lda2c9:
	mov word ptr [r13 + 52], r15w
	mov byte ptr [r13 + 54], 5
	mov eax, dword ptr [r14 + 149504]
	lea ecx, [rax + 1]
	mov dword ptr [r14 + 149504], ecx
	mov qword ptr [r14 + 8*rax + 133120], r12
	mov rcx, qword ptr [rbp - 80]
	mov rax, qword ptr [rip + tv_resume_positions_v1003]
	mov dword ptr [rax + 4*rcx], 0
	mov rax, rcx
	mov rcx, qword ptr [rbp - 72]
	inc rax
	cmp rax, qword ptr [rbp - 64]
	je .Lda4a5
	imul r12, rax, 200
	mov r13d, dword ptr [r14 + 149504]
	mov esi, 47
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 80], rax
	add r12, rcx
	mov rdi, r12
	call qword ptr [rip + strchr_ptr]
	lea r14, [rax + 1]
	test rax, rax
	mov esi, 46
	mov r15, rax
	cmove r14, r12
	mov rdi, r14
	call qword ptr [rip + strrchr_ptr]
	mov rbx, rax
	test r15, r15
	je .Lda390
	sub r15d, r12d
	mov esi, 80
	lea rdi, [rbp - 1392]
	lea rdx, [rip + aS_5]
	mov r8, r12
	xor eax, eax
	mov ecx, r15d
	call qword ptr [rip + snprintf_ptr]
	mov rax, qword ptr [rip + tv_entry_paths_v1003]
	mov qword ptr [rbp - 72], rax
	jmp .Lda3aa
	.byte 0x66,0x90
.Lda390:
	movabs rax, 8026932314973960525
	mov word ptr [rbp - 1384], 115
	mov qword ptr [rbp - 1392], rax
.Lda3aa:
	shl r13, 6
	add r13, qword ptr [rbp - 120]
	sub rbx, r14
	vpxor xmm0, xmm0, xmm0
	mov esi, 52
	mov rdx, r14
	mov rcx, rbx
	mov rdi, r13
	vmovdqu ymmword ptr [r13 + 32], ymm0
	vmovdqu ymmword ptr [r13], ymm0
	vzeroupper
	call copy_clean_utf8_name
	cmp byte ptr [r13], 0
	jne .Lda3fe
	mov rdi, r14
	call qword ptr [rip + strlen_ptr]
	mov esi, 52
	mov rdi, r13
	mov rdx, r14
	mov rcx, rax
	call copy_clean_utf8_name
.Lda3fe:
	lea rbx, [rbp - 1392]
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	mov esi, 32
	lea rdi, [rbp - 1904]
	mov rdx, rbx
	mov rcx, rax
	call copy_clean_utf8_name
	test rax, rax
	je .Lda490
	mov r14, qword ptr [rbp - 48]
	mov ebx, dword ptr [r14 + 149508]
	cmp rbx, 2
	jb .Lda2a0
	mov r14, qword ptr [rbp - 136]
	mov r15d, 1
	.byte 0x0f,0x1f,0x40,0x00
.Lda450:
	mov rdi, r14
	lea rsi, [rbp - 1904]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lda49c
	inc r15
	add r14, 32
	cmp rbx, r15
	jne .Lda450
	mov r14, qword ptr [rbp - 48]
	cmp ebx, 63
	jbe .Lda2a0
	xor r15d, r15d
	jmp .Lda2c9
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lda490:
	mov r14, qword ptr [rbp - 48]
	xor r15d, r15d
	jmp .Lda2c9
.Lda49c:
	mov r14, qword ptr [rbp - 48]
	jmp .Lda2c9
.Lda4a5:
	mov eax, dword ptr [rbp - 152]
	lea rbx, [rbp - 1392]
	lea rdx, [rip + aSResume]
	lea rcx, [rip + aDataLeonidaMod_8]
	mov esi, 512
	mov rdi, rbx
	mov dword ptr [rip + tv_current_entry_info_v1003], eax
	mov eax, dword ptr [rbp - 104]
	or dword ptr [r14 + 149512], eax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rip + modes]
	mov rdi, rbx
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .Lda5f0
	lea rdi, [rbp - 1904]
	mov esi, 232
	mov rdx, rax
	mov rbx, rax
	call qword ptr [rip + fgets_ptr]
	test rax, rax
	je .Lda5e7
	mov r15, qword ptr [rip + strcmp_ptr]
	lea r14, [rbp - 1904]
	mov qword ptr [rbp - 72], rbx
	jmp .Lda555
	.byte 0x66,0x90
.Lda530:
	mov rbx, qword ptr [rbp - 72]
	lea r14, [rbp - 1904]
	mov esi, 232
	mov rdi, r14
	mov rdx, rbx
	call qword ptr [rip + fgets_ptr]
	test rax, rax
	je .Lda5e7
.Lda555:
	mov rdi, r14
	mov esi, 9
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .Lda530
	mov rdi, rax
	lea rsi, [rip + reject]
	mov r12, rax
	call qword ptr [rip + strcspn_ptr]
	mov byte ptr [r12 + rax], 0
	mov ebx, dword ptr [rip + tv_current_entry_info_v1003]
	test rbx, rbx
	je .Lda530
	mov r13, qword ptr [rip + tv_entry_paths_v1003]
	inc r12
	xor r14d, r14d
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lda5a0:
	mov rdi, r13
	mov rsi, r12
	call r15
	test eax, eax
	je .Lda5c1
	inc r14
	add r13, 200
	cmp rbx, r14
	jne .Lda5a0
	jmp .Lda530
.Lda5c1:
	test r14d, r14d
	js .Lda530
	lea rdi, [rbp - 1904]
	call qword ptr [rip + atoi_ptr]
	mov rcx, qword ptr [rip + tv_resume_positions_v1003]
	mov dword ptr [rcx + 4*r14], eax
	jmp .Lda530
.Lda5e7:
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
.Lda5f0:
	mov esi, dword ptr [rbp - 152]
	mov ecx, dword ptr [rbp - 112]
	lea rax, [rip + aCut_0]
	lea r8, [rip + byte_a816a4]
	lea rdi, [rip + aMoviesDFilesIn]
	lea rdx, [rip + aDataLeonidaMod_8]
	cmp esi, 500
	cmove r8, rax
	cmp dword ptr [rbp - 128], ecx
	mov ecx, dword ptr [rbp - 88]
	cmova r8, rax
	xor eax, eax
	call log_tv_message_947f0
	mov r13, qword ptr [rbp - 56]
.Lda634:
	mov r12, qword ptr [rip + tv_channel_table_v1003]
	test r12, r12
	je .Lda713
	cmp dword ptr [r12 + 149504], 0
	je .Lda713
	mov rbx, qword ptr [rip + tv_channel_mark_address_v1003]
	test rbx, rbx
	je .Lda713
	mov qword ptr [rbp - 56], r13
	add rbx, 8192
	mov r13d, 2048
	mov r14, r12
	jmp .Lda6a9
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lda680:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, rbx
	mov rdx, r14
	mov ecx, r15d
	vzeroupper
	call write_game_memory_83b50
	test eax, eax
	jne .Lda70f
.Lda69b:
	mov eax, r15d
	add rbx, rax
	add r14, rax
	sub r13d, r15d
	je .Lda6e5
.Lda6a9:
	mov eax, ebx
	mov r15d, 4096
	and eax, 4095
	sub r15d, eax
	cmp r15d, r13d
	cmovae r15d, r13d
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lda680
	mov rdi, rbx
	mov rsi, r14
	mov edx, r15d
	mov ecx, 1
	vzeroupper
	call copy_game_memory_direct_944a0
	test eax, eax
	je .Lda69b
	jmp .Lda70f
.Lda6e5:
	mov eax, dword ptr [r12 + 149504]
	mov rbx, qword ptr [rip + tv_channel_mark_address_v1003]
	mov r13d, eax
	shl r13d, 6
	test rbx, rbx
	sete cl
	cmp r13d, 1234945
	setae dl
	or dl, cl
	je .Lda769
.Lda70f:
	mov r13, qword ptr [rbp - 56]
.Lda713:
	inc dword ptr [rip + television_data_367a4f4]
	vzeroupper
	call publish_tv_status
	cmp dword ptr [rip + television_data_367a500], 0
	mov edx, dword ptr [rip + television_data_367a4f8]
	mov ecx, dword ptr [rip + tv_status_block_b_v1003]
	lea rax, [rip + byte_a816a4]
	lea r8, [rip + aCut_0]
	lea rdi, [rip + aListLdPlaylist]
	mov rsi, r13
	cmove r8, rax
	xor eax, eax
	call log_tv_message_947f0
	add rsp, 1864
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lda769:
	test r13d, r13d
	je .Lda7ed
	lea r14, [r12 + 2048]
	add rbx, 10240
	jmp .Lda7a9
.Lda77f:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, rbx
	mov rdx, r14
	mov ecx, r15d
	call write_game_memory_83b50
	test eax, eax
	jne .Lda70f
.Lda79b:
	mov eax, r15d
	add rbx, rax
	add r14, rax
	sub r13d, r15d
	je .Lda7e5
.Lda7a9:
	mov eax, ebx
	mov r15d, 4096
	and eax, 4095
	sub r15d, eax
	cmp r15d, r13d
	cmovae r15d, r13d
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lda77f
	mov rdi, rbx
	mov rsi, r14
	mov edx, r15d
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	je .Lda79b
	jmp .Lda70f
.Lda7e5:
	mov eax, dword ptr [r12 + 149504]
.Lda7ed:
	mov dword ptr [rip + television_data_367a4f8], eax
	mov r13, qword ptr [rbp - 56]
	mov rax, qword ptr [r12 + 149508]
	mov qword ptr [rip + tv_status_block_b_v1003], rax
	jmp .Lda713
	int3
	int3
	int3
	int3
	int3
	.size load_tv_channel_list, . - load_tv_channel_list
.endif

// Writes one channel's name into the menu's memory in the game.
.ifndef FROM_C_write_channel_name_to_game
	.section .text.write_channel_name_to_game,"ax",@progbits
	.globl write_channel_name_to_game
	.type write_channel_name_to_game,@function
write_channel_name_to_game:
	mov rax, qword ptr [rip + tv_channel_table_v1003]
	test rax, rax
	sete cl
	test edi, edi
	sets dl
	or dl, cl
	jne .Lda91e
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	cmp edi, dword ptr [rax + 149504]
	jae .Lda916
	mov rbx, qword ptr [rip + tv_channel_mark_address_v1003]
	mov edx, edi
	shl edx, 6
	lea ecx, [rdx + 10294]
	test rbx, rbx
	sete sil
	cmp ecx, 4096
	setb r8b
	or r8b, sil
	jne .Lda916
	add edx, 10296
	cmp edx, 1245185
	setae sil
	cmp edx, ecx
	setb dl
	or dl, sil
	jne .Lda916
	mov edx, edi
	mov r12d, 2
	shl rdx, 6
	lea r14, [rax + rdx + 2102]
	mov eax, ecx
	add rbx, rax
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lda8b0:
	mov eax, ebx
	mov r15d, 4096
	and eax, 4095
	sub r15d, eax
	cmp r15d, r12d
	cmovae r15d, r12d
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lda8f0
	mov rdi, rbx
	mov rsi, r14
	mov edx, r15d
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	je .Lda908
	jmp .Lda916
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lda8f0:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, rbx
	mov rdx, r14
	mov ecx, r15d
	call write_game_memory_83b50
	test eax, eax
	jne .Lda916
.Lda908:
	mov eax, r15d
	add rbx, rax
	add r14, rax
	sub r12d, r15d
	jne .Lda8b0
.Lda916:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.Lda91e:
	ret
	int3
	.size write_channel_name_to_game, . - write_channel_name_to_game
.endif

// Allocates a stream and starts its download and decode threads.
.ifndef FROM_C_start_tv_stream
	.section .text.start_tv_stream,"ax",@progbits
	.globl start_tv_stream
	.type start_tv_stream,@function
start_tv_stream:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 128
	mov r12, rdi
	lea rdi, [rip + aDiagTsStartDxD]
	xor eax, eax
	mov r14d, edx
	mov r15d, esi
	call log_tv_message_947f0
	mov edi, 1
	mov esi, 123320
	call qword ptr [rip + calloc_ptr]
	test rax, rax
	je .Ldab5f
	mov r13, qword ptr [rip + malloc_ptr]
	mov edi, 4194304
	mov rbx, rax
	call r13
	mov edi, 262144
	mov qword ptr [rsp + 64], rax
	mov qword ptr [rbx + 73968], rax
	call r13
	mov edi, 524288
	mov qword ptr [rsp + 48], rax
	mov qword ptr [rbx + 74096], rax
	call r13
	mov edi, 99768
	mov qword ptr [rsp + 40], rax
	mov qword ptr [rbx + 73952], rax
	call r13
	mov qword ptr [rsp + 32], rax
	mov qword ptr [rbx + 73960], rax
	mov eax, r14d
	mov qword ptr [rsp + 56], r12
	imul eax, r15d
	mov r12d, eax
	shr r12d
	add r12, rax
	mov rdi, r12
	call r13
	mov rdi, r12
	mov dword ptr [rsp + 28], r15d
	mov r15, rax
	mov qword ptr [rbx + 73992], rax
	call r13
	mov rdi, r12
	mov r13, rax
	mov qword ptr [rbx + 74016], rax
	call qword ptr [rip + malloc_ptr]
	mov rdi, r12
	mov dword ptr [rsp + 24], r14d
	mov r14, rax
	mov qword ptr [rbx + 74040], rax
	call qword ptr [rip + malloc_ptr]
	vmovq xmm0, r15
	vmovq xmm1, r13
	vmovq xmm2, rax
	vmovq xmm3, qword ptr [rsp + 32]
	mov rcx, qword ptr [rsp + 56]
	mov qword ptr [rbx + 74064], rax
	lea rdi, [rbx + 41184]
	lea rdx, [rip + aS]
	mov esi, 8192
	xor eax, eax
	vpunpcklqdq xmm0, xmm0, xmm1
	vmovq xmm1, r14
	vpunpcklqdq xmm1, xmm1, xmm2
	vmovq xmm2, qword ptr [rsp + 48]
	vinserti128 ymm0, ymm0, xmm1, 1
	vmovq xmm1, qword ptr [rsp + 64]
	vpunpcklqdq xmm1, xmm1, xmm2
	vmovq xmm2, qword ptr [rsp + 40]
	vpunpcklqdq xmm2, xmm2, xmm3
	vinserti128 ymm1, ymm1, xmm2, 1
	vpxor xmm2, xmm2, xmm2
	vpcmpeqq ymm0, ymm0, ymm2
	vpcmpeqq ymm1, ymm1, ymm2
	vpackssdw ymm0, ymm1, ymm0
	vmovdqa ymmword ptr [rsp + 64], ymm0
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov eax, dword ptr [rsp + 28]
	lea r14, [rsp + 16]
	mov rdi, r14
	mov dword ptr [rbx + 48], eax
	mov eax, dword ptr [rsp + 24]
	mov dword ptr [rbx + 52], eax
	mov dword ptr [rbx + 160], 4294967295
	call qword ptr [rip + pthread_attr_init_ptr]
	mov esi, 1048576
	mov rdi, r14
	call qword ptr [rip + pthread_attr_setstacksize_ptr]
	vmovaps ymm0, ymmword ptr [rsp + 64]
	vtestps ymm0, ymm0
	jne .Ldab39
	lea rdx, [rip + tv_fetch_thread]
	lea rsi, [rsp + 16]
	mov rdi, rbx
	mov rcx, rbx
	vzeroupper
	call qword ptr [rip + pthread_create_ptr]
	test eax, eax
	jne .Ldab39
	mov rdi, rbx
	lea rdx, [rip + tv_decode_thread]
	lea rsi, [rsp + 16]
	mov rcx, rbx
	add rdi, 8
	call qword ptr [rip + pthread_create_ptr]
	test eax, eax
	je .Ldab73
	mov dword ptr [rbx + 16], 1
	xor esi, esi
	mov rdi, qword ptr [rbx]
	call qword ptr [rip + pthread_join_ptr]
.Ldab39:
	lea rdi, [rsp + 16]
	vzeroupper
	call qword ptr [rip + pthread_attr_destroy_ptr]
	lea rdi, [rip + aDiagTsStartThr]
	xor esi, esi
	xor eax, eax
	call log_tv_message_947f0
	mov rdi, rbx
	call free_tv_stream
.Ldab5f:
	xor ebx, ebx
.Ldab61:
	mov rax, rbx
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ldab73:
	lea rdi, [rsp + 16]
	call qword ptr [rip + pthread_attr_destroy_ptr]
	lea rdi, [rip + aDiagTsStartThr]
	mov esi, 1
	xor eax, eax
	call log_tv_message_947f0
	jmp .Ldab61
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size start_tv_stream, . - start_tv_stream
.endif

// Writes the TV status block to the game when it changed.
.ifndef FROM_C_publish_tv_status
	.section .text.publish_tv_status,"ax",@progbits
	.globl publish_tv_status
	.type publish_tv_status,@function
publish_tv_status:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	cmp dword ptr [rip + tv_publish_state_v1003], 0
	je .Ldacc6
	lea rbx, [rip + tv_status_block_a_v1003]
	lea rsi, [rip + tv_published_block_a_v1003]
	mov edx, 188
	mov rdi, rbx
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .Ldacc6
	mov r14, qword ptr [rip + tv_channel_mark_address_v1003]
	test r14, r14
	je .Ldacc6
	add r14, 4096
	mov r12d, 188
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Ldac00:
	mov eax, r14d
	mov r15d, 4096
	and eax, 4095
	sub r15d, eax
	cmp r15d, r12d
	cmovae r15d, r12d
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Ldac40
	mov rdi, r14
	mov rsi, rbx
	mov edx, r15d
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	je .Ldac58
	jmp .Ldacc6
	nop dword ptr [rax]
.Ldac40:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r14
	mov rdx, rbx
	mov ecx, r15d
	call write_game_memory_83b50
	test eax, eax
	jne .Ldacc6
.Ldac58:
	mov eax, r15d
	add r14, rax
	add rbx, rax
	sub r12d, r15d
	jne .Ldac00
	vmovups ymm0, ymmword ptr [rip + television_data_367a578]
	vmovups ymmword ptr [rip + television_data_367a634], ymm0
	vmovups ymm0, ymmword ptr [rip + tv_status_block_e_v1003]
	vmovups ymmword ptr [rip + tv_published_block_e_v1003], ymm0
	vmovups ymm0, ymmword ptr [rip + tv_status_block_d_v1003]
	vmovups ymmword ptr [rip + television_block_367a5f8], ymm0
	vmovups ymm0, ymmword ptr [rip + tv_status_block_c_v1003]
	vmovups ymmword ptr [rip + tv_published_block_c_v1003], ymm0
	vmovups ymm0, ymmword ptr [rip + tv_status_block_b_v1003]
	vmovups ymmword ptr [rip + tv_published_block_b_v1003], ymm0
	vmovups ymm0, ymmword ptr [rip + tv_status_block_a_v1003]
	vmovups ymmword ptr [rip + tv_published_block_a_v1003], ymm0
.Ldacc6:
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
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size publish_tv_status, . - publish_tv_status
.endif

// Frees the buffers of a TV stream.
.ifndef FROM_C_free_tv_stream
	.section .text.free_tv_stream,"ax",@progbits
	.globl free_tv_stream
	.type free_tv_stream,@function
free_tv_stream:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 73992]
	mov r14, qword ptr [rip + free_ptr]
	call r14
	mov rdi, qword ptr [rbx + 74016]
	call r14
	mov rdi, qword ptr [rbx + 74040]
	call r14
	mov rdi, qword ptr [rbx + 74064]
	call r14
	mov rdi, qword ptr [rbx + 73968]
	call r14
	mov rdi, qword ptr [rbx + 74096]
	call r14
	mov rdi, qword ptr [rbx + 73952]
	call r14
	mov rdi, qword ptr [rbx + 73960]
	call r14
	mov rdi, qword ptr [rbx + 74112]
	call r14
	mov rdi, qword ptr [rbx + 74136]
	call r14
	mov rdi, qword ptr [rbx + 74144]
	call r14
	mov rdi, rbx
	mov rax, r14
	pop rbx
	pop r14
	pop rbp
	jmp rax
	int3
	int3
	int3
	int3
	int3
	.size free_tv_stream, . - free_tv_stream
.endif

// Compares two names through pointers for sorting.
.ifndef FROM_C_compare_channel_names
	.section .text.compare_channel_names,"ax",@progbits
	.globl compare_channel_names
	.type compare_channel_names,@function
compare_channel_names:
	mov rdi, qword ptr [rdi]
	mov rsi, qword ptr [rsi]
	jmp qword ptr [rip + strcmp_ptr]
	int3
	int3
	int3
	int3
	.size compare_channel_names, . - compare_channel_names
.endif

// Trims a text and copies it as valid UTF-8 into a fixed buffer.
.ifndef FROM_C_copy_clean_utf8_name
	.section .text.copy_clean_utf8_name,"ax",@progbits
	.globl copy_clean_utf8_name
	.type copy_clean_utf8_name,@function
copy_clean_utf8_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	xor ebx, ebx
	test rcx, rcx
	je .Ldafab
	.byte 0x0f,0x1f,0x40,0x00
.Ldada0:
	cmp byte ptr [rdx + rcx - 1], 33
	jae .Ldadb1
	dec rcx
	jne .Ldada0
	jmp .Ldafab
.Ldadb1:
	xor ebx, ebx
	xor r14d, r14d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldadc0:
	cmp byte ptr [rdx + r14], 32
	ja .Ldadd4
	inc r14
	cmp rcx, r14
	jne .Ldadc0
	jmp .Ldafab
.Ldadd4:
	cmp r14, rcx
	jae .Ldafa4
	xor eax, eax
	mov qword ptr [rbp - 56], rdi
	mov qword ptr [rbp - 48], rsi
	jmp .Ldae09
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Ldadf0:
	mov byte ptr [rdi + rax], 63
.Ldadf4:
	inc rax
	mov rbx, rax
.Ldadfa:
	add r14, r12
	mov rax, rbx
	cmp r14, rcx
	jae .Ldafab
.Ldae09:
	movzx r10d, byte ptr [rdx + r14]
	lea r8, [rdx + r14]
	test r10b, r10b
	js .Ldae60
	cmp r14, rcx
	mov r9d, 1
.Ldae20:
	setb r11b
.Ldae24:
	test r11b, r11b
	mov r12d, 1
	cmovne r12, r9
	lea rbx, [r12 + rax]
	cmp rbx, rsi
	jae .Ldafa8
	test r11b, r11b
	je .Ldadf0
	cmp r10b, 32
	setae r11b
	cmp r10d, 127
	setne r10b
	test r11b, r10b
	jne .Ldae80
	mov byte ptr [rdi + rax], 32
	jmp .Ldadf4
	.byte 0x66,0x90
.Ldae60:
	lea r9d, [r10 + 62]
	cmp r9b, 30
	jae .Ldaeab
	mov r9d, 2
	xor ebx, ebx
	xor r12d, r12d
	jmp .Ldaee0
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldae80:
	add rax, rdi
	mov r13, rdx
	mov rsi, r8
	mov rdx, r9
	mov r15, rcx
	mov rdi, rax
	call qword ptr [rip + memcpy_ptr]
	mov rsi, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 56]
	mov rdx, r13
	mov rcx, r15
	jmp .Ldadfa
.Ldaeab:
	mov r9d, r10d
	and r9b, -16
	cmp r9b, -32
	jne .Ldaec5
	mov r9d, 3
	mov bl, 1
	xor r12d, r12d
	jmp .Ldaee0
.Ldaec5:
	lea r9d, [r10 + 16]
	xor ebx, ebx
	cmp r9b, 4
	ja .Ldaf8f
	mov r9d, 4
	mov r12b, 1
	.byte 0x66,0x90
.Ldaee0:
	lea r11, [r9 + r14]
	cmp r11, rcx
	jbe .Ldaeee
	xor r11d, r11d
	jmp .Ldaf19
.Ldaeee:
	mov r13d, 2
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldaf00:
	movzx r11d, byte ptr [r8 + r13 - 1]
	cmp r11b, -64
	setl r11b
	jge .Ldaf19
	cmp r13, r9
	lea r13, [r13 + 1]
	jb .Ldaf00
.Ldaf19:
	test bl, r11b
	je .Ldaf4b
	mov r9d, 3
	cmp r10d, 237
	je .Ldaf85
	mov r11b, 1
	cmp r10d, 224
	jne .Ldae24
	cmp byte ptr [r8 + 1], -96
	setae r11b
	jmp .Ldae24
.Ldaf4b:
	and r12b, r11b
	cmp r12b, 1
	jne .Ldae24
	mov r9d, 4
	cmp r10d, 244
	je .Ldaf9a
	mov r11b, 1
	cmp r10d, 240
	jne .Ldae24
	cmp byte ptr [r8 + 1], -112
	setae r11b
	jmp .Ldae24
.Ldaf85:
	cmp byte ptr [r8 + 1], -96
	jmp .Ldae20
.Ldaf8f:
	xor r9d, r9d
	xor r11d, r11d
	jmp .Ldae24
.Ldaf9a:
	cmp byte ptr [r8 + 1], -112
	jmp .Ldae20
.Ldafa4:
	xor ebx, ebx
	jmp .Ldafab
.Ldafa8:
	mov rbx, rax
.Ldafab:
	mov byte ptr [rdi + rbx], 0
	mov rax, rbx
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
	.size copy_clean_utf8_name, . - copy_clean_utf8_name
.endif

// Lists and sorts folders or video files of one directory.
.ifndef FROM_C_list_movie_folder_dafd0
	.section .text.list_movie_folder_dafd0,"ax",@progbits
	.globl list_movie_folder_dafd0
	.type list_movie_folder_dafd0,@function
list_movie_folder_dafd0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r15d, r9d
	mov ebx, r8d
	mov qword ptr [rbp - 64], rcx
	mov r12d, edx
	mov qword ptr [rbp - 88], rsi
	call qword ptr [rip + opendir_ptr]
	test rax, rax
	je .Ldb200
	mov r13, rax
	mov dword ptr [rbp - 48], ebx
	cmp ebx, r15d
	jge .Ldb1ca
	xor eax, eax
	test r12d, r12d
	mov ebx, dword ptr [rbp - 48]
	mov dword ptr [rbp - 52], r15d
	mov dword ptr [rbp - 44], r12d
	mov qword ptr [rbp - 72], r13
	sete al
	shl eax, 6
	add rax, 64
	mov qword ptr [rbp - 96], rax
	jmp .Ldb058
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldb040:
	mov r15d, dword ptr [rbp - 52]
	mov r12d, dword ptr [rbp - 44]
	mov r13, qword ptr [rbp - 72]
	mov ebx, dword ptr [rbp - 56]
.Ldb04f:
	cmp ebx, r15d
	jge .Ldb1ca
.Ldb058:
	mov rdi, r13
	call qword ptr [rip + readdir_ptr]
	test rax, rax
	je .Ldb1ca
	mov r14, rax
	xor eax, eax
	cmp byte ptr [r14 + 6], 4
	sete al
	cmp r12d, eax
	jne .Ldb04f
	mov dword ptr [rbp - 56], ebx
	lea rbx, [r14 + 8]
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	mov rdi, rbx
	mov esi, 46
	mov r12, rax
	call qword ptr [rip + strrchr_ptr]
	test r12, r12
	je .Ldb040
	movzx r13d, byte ptr [rbx]
	cmp r13b, 46
	je .Ldb040
	cmp r12, qword ptr [rbp - 96]
	jae .Ldb040
	cmp dword ptr [rbp - 44], 0
	je .Ldb149
.Ldb0bc:
	test r13b, r13b
	je .Ldb105
	add r14, 9
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldb0d0:
	cmp r13b, 32
	jb .Ldb040
	movsx esi, r13b
	mov edx, 10
	lea rdi, [rip + text_aafbc2]
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	jne .Ldb040
	movzx r13d, byte ptr [r14]
	inc r14
	test r13b, r13b
	jne .Ldb0d0
.Ldb105:
	mov r9d, dword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 88]
	mov esi, 200
	lea rdx, [rip + aSS_3]
	mov r8, rbx
	movsxd rax, r9d
	inc r9d
	imul rdi, rax, 200
	add rdi, qword ptr [rbp - 64]
	xor eax, eax
	mov ebx, r9d
	call qword ptr [rip + snprintf_ptr]
	mov r15d, dword ptr [rbp - 52]
	mov r12d, dword ptr [rbp - 44]
	mov r13, qword ptr [rbp - 72]
	jmp .Ldb04f
.Ldb149:
	mov r15, rax
	test rax, rax
	je .Ldb040
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	lea rcx, [rax - 6]
	cmp rcx, -3
	jb .Ldb040
	mov rcx, rax
	xor edx, edx
	inc rcx
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldb180:
	movzx esi, byte ptr [r15 + rdx]
	lea edi, [rsi - 65]
	lea r8d, [rsi + 32]
	cmp dil, 26
	movzx edi, r8b
	cmovae edi, esi
	mov byte ptr [rbp + rdx - 80], dil
	inc rdx
	cmp rcx, rdx
	jne .Ldb180
	lea rdi, [rip + aMp4M4vMovMkvWe_0]
	lea rsi, [rbp - 80]
	mov word ptr [rbp + rax - 80], 46
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	jne .Ldb0bc
	jmp .Ldb040
.Ldb1ca:
	mov rdi, r13
	call qword ptr [rip + closedir_ptr]
	mov ecx, dword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 64]
	mov edx, ebx
	movsxd rax, ecx
	sub edx, ecx
	lea rcx, [rip + compare_movie_names]
	imul rax, rax, 200
	movsxd rsi, edx
	mov edx, 200
	add rdi, rax
	call qword ptr [rip + qsort_ptr]
.Ldb200:
	mov eax, ebx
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
	int3
	int3
	int3
	int3
	int3
	.size list_movie_folder_dafd0, . - list_movie_folder_dafd0
.endif

// Writes the resume position of each movie to the .resume file.
.ifndef FROM_C_save_movie_resume_positions_db220
	.section .text.save_movie_resume_positions_db220,"ax",@progbits
	.globl save_movie_resume_positions_db220
	.type save_movie_resume_positions_db220,@function
save_movie_resume_positions_db220:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1048
	mov r15, qword ptr [rip + snprintf_ptr]
	lea rbx, [rbp - 560]
	lea rdx, [rip + aSResume]
	lea rcx, [rip + aDataLeonidaMod_8]
	mov esi, 512
	xor eax, eax
	mov rdi, rbx
	call r15
	lea r14, [rbp - 1088]
	lea rdx, [rip + aSTmp]
	mov esi, 520
	mov rcx, rbx
	xor eax, eax
	mov rdi, r14
	call r15
	lea rsi, [rip + aW]
	mov rdi, r14
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .Ldb328
	mov rbx, rax
	mov eax, dword ptr [rip + tv_current_entry_info_v1003]
	test eax, eax
	je .Ldb2fd
	mov rcx, qword ptr [rip + tv_resume_positions_v1003]
	mov r15, qword ptr [rip + fprintf_ptr]
	lea r14, [rip + aDS_0]
	xor r12d, r12d
	xor r13d, r13d
	jmp .Ldb2d1
	.byte 0x66,0x90
.Ldb2c0:
	inc r13
	mov edx, eax
	add r12, 200
	cmp r13, rdx
	jae .Ldb2fd
.Ldb2d1:
	mov edx, dword ptr [rcx + 4*r13]
	test edx, edx
	jle .Ldb2c0
	mov rcx, qword ptr [rip + tv_entry_paths_v1003]
	mov rdi, rbx
	mov rsi, r14
	xor eax, eax
	add rcx, r12
	call r15
	mov rcx, qword ptr [rip + tv_resume_positions_v1003]
	mov eax, dword ptr [rip + tv_current_entry_info_v1003]
	jmp .Ldb2c0
.Ldb2fd:
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
	test eax, eax
	jne .Ldb31e
	lea rdi, [rbp - 1088]
	lea rsi, [rbp - 560]
	call qword ptr [rip + rename_ptr]
.Ldb31e:
	mov dword ptr [rip + is_tv_playback_stopped_v1003], 0
.Ldb328:
	add rsp, 1048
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
	.size save_movie_resume_positions_db220, . - save_movie_resume_positions_db220
.endif

// Thunk to strcmp used to sort movie entries.
.ifndef FROM_C_compare_movie_names
	.section .text.compare_movie_names,"ax",@progbits
	.globl compare_movie_names
	.type compare_movie_names,@function
compare_movie_names:
	jmp qword ptr [rip + strcmp_ptr]
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size compare_movie_names, . - compare_movie_names
.endif

// Saves the last position, starts the chosen movie from its resume point and logs it.
.ifndef FROM_C_play_movie
	.section .text.play_movie,"ax",@progbits
	.globl play_movie
	.type play_movie,@function
play_movie:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r12, rsi
	movsxd rsi, dword ptr [rip + television_data_367a738]
	mov r13, rcx
	mov r15d, edx
	mov ebx, edi
	test rsi, rsi
	js .Ldb405
	movabs rax, 2361183241434822607
	mov rdi, qword ptr [rip + tv_resume_positions_v1003]
	movsxd r8, dword ptr [rip + tv_first_entry_index_v1003]
	imul qword ptr [rip + tv_position_ms_v1003]
	mov rcx, rdx
	mov rax, rdx
	mov rdx, qword ptr [rip + tv_video_stream_v1003]
	shr rax, 63
	sar rcx, 7
	add rcx, rax
	test rdx, rdx
	je .Ldb3df
	cmp dword ptr [rdx + 28], 0
	je .Ldb3df
	movabs rax, 4835703278458516699
	imul qword ptr [rdx + 144]
	mov rax, rdx
	sar rdx, 18
	shr rax, 63
	add rdx, rax
	jmp .Ldb3e1
.Ldb3df:
	xor edx, edx
.Ldb3e1:
	sub rsi, r8
	cmp ecx, 15
	jl .Ldb3fe
	test rdx, rdx
	je .Ldb400
	mov eax, ecx
	add rdx, -60
	and eax, 2147483647
	cmp rax, rdx
	jle .Ldb400
.Ldb3fe:
	xor ecx, ecx
.Ldb400:
	cmp ecx, dword ptr [rdi + 4*rsi]
	jne .Ldb410
.Ldb405:
	cmp dword ptr [rip + is_tv_playback_stopped_v1003], 0
	jne .Ldb41d
	jmp .Ldb422
.Ldb410:
	mov dword ptr [rdi + 4*rsi], ecx
	mov dword ptr [rip + is_tv_playback_stopped_v1003], 1
.Ldb41d:
	call save_movie_resume_positions_db220
.Ldb422:
	mov r14, qword ptr [rip + tv_video_stream_v1003]
	test r14, r14
	je .Ldb4a7
	mov qword ptr [rbp - 56], r12
	mov qword ptr [rbp - 48], r13
	mov dword ptr [r14 + 16], 1
	mov edi, dword ptr [r14 + 160]
	mov rax, qword ptr [rip + data_4df0b68]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .Ldb460
	call rax
.Ldb460:
	mov qword ptr [rip + tv_video_stream_v1003], 0
	mov r13, qword ptr [rip + tv_video_decoder_v1003]
	test r13, r13
	je .Ldb498
	mov rdi, qword ptr [r13]
	mov r12, qword ptr [rip + pthread_join_ptr]
	xor esi, esi
	call r12
	mov rdi, qword ptr [r13 + 8]
	xor esi, esi
	call r12
	mov rdi, r13
	call free_tv_stream
.Ldb498:
	mov r13, qword ptr [rbp - 48]
	mov r12, qword ptr [rbp - 56]
	mov qword ptr [rip + tv_video_decoder_v1003], r14
.Ldb4a7:
	mov dword ptr [rip + television_data_367a504], ebx
	inc dword ptr [rip + tv_status_block_c_v1003]
	mov rax, r12
	movabs rcx, 2361183241434822607
	mov dword ptr [rip + tv_playback_flags_v1003], 0
	mov dword ptr [rip + has_tv_entry_started_v1003], 0
	mov qword ptr [rip + television_long_367a6a8], r13
	mov dword ptr [rip + television_data_367a738], ebx
	mov qword ptr [rip + tv_play_requested_at_v1003], r13
	sar rax, 63
	andn rdx, rax, r12
	mov qword ptr [rip + tv_position_ms_v1003], rdx
	mov qword ptr [rip + tv_requested_start_ms_v1003], rdx
	mov qword ptr [rip + television_data_367a740], 1
	mov dword ptr [rip + television_data_367a748], 0
	test r15d, r15d
	jne .Ldb54c
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rip + television_data_367a4e8], 3
	mov byte ptr [rip + television_data_367a558], 0
	mov qword ptr [rip + television_data_367a54c], 0
	mov qword ptr [rip + television_data_367a530], 0
	vmovups xmmword ptr [rip + television_data_367a520], xmm0
.Ldb54c:
	mov rax, qword ptr [rip + tv_channel_table_v1003]
	shr rdx, 3
	movsxd rsi, ebx
	lea rdi, [rip + aMoviesDSFromDS]
	mulx rcx, rcx, rcx
	shl rsi, 6
	lea rax, [rax + rsi + 2048]
	shr rcx, 4
	mov esi, ebx
	mov rdx, rax
	xor eax, eax
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp log_tv_message_947f0
	.size play_movie, . - play_movie
.endif

// Sets the stop flags of a stream.
.ifndef FROM_C_request_stream_stop_db590
	.section .text.request_stream_stop_db590,"ax",@progbits
	.globl request_stream_stop_db590
	.type request_stream_stop_db590,@function
request_stream_stop_db590:
	xor eax, eax
	mov dword ptr [rdi + 20], 1
	mov dword ptr [rdi + 73984], 1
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
	.size request_stream_stop_db590, . - request_stream_stop_db590
.endif

// Thread that opens a movie file and runs the decoder on it.
.ifndef FROM_C_play_movie_file_thread
	.section .text.play_movie_file_thread,"ax",@progbits
	.globl play_movie_file_thread
	.type play_movie_file_thread,@function
play_movie_file_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 600
	lea r14, [rdi + 123336]
	lea r15, [rbp - 624]
	mov rbx, rdi
	lea rdx, [rip + aSS]
	lea rcx, [rip + aDataLeonidaMod_8]
	mov esi, 512
	xor eax, eax
	mov rdi, r15
	mov r8, r14
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r15
	xor esi, esi
	xor eax, eax
	call qword ptr [rip + open_ptr]
	mov dword ptr [rbx + 123320], eax
	test eax, eax
	js .Ldb6cd
	lea rax, [rip + read_movie_file_db700]
	lea rcx, [rip + is_stream_stop_requested]
	mov qword ptr [rbp - 112], rbx
	lea rdi, [rip + on_stream_format_known]
	mov qword ptr [rbp - 104], rax
	mov qword ptr [rbp - 96], rcx
	lea rcx, [rip + get_free_video_frame_db780]
	mov qword ptr [rbp - 88], rdi
	lea rdi, [rip + commit_video_frame]
	mov qword ptr [rbp - 80], rcx
	lea rcx, [rip + get_free_audio_space]
	mov qword ptr [rbp - 72], rdi
	lea rdi, [rip + write_decoded_audio]
	mov qword ptr [rbp - 64], rcx
	lea rcx, [rip + seek_movie_file_db8e0]
	mov qword ptr [rbp - 56], rdi
	lea rdi, [rbp - 112]
	mov qword ptr [rbp - 48], rcx
	mov rax, qword ptr [rbx + 123328]
	mov qword ptr [rbp - 40], rax
	mov qword ptr [rbp - 32], 0
	mov esi, dword ptr [rbx + 48]
	mov edx, dword ptr [rbx + 52]
	.byte 0x67,0xe8,0xc4,0x33,0x05,0x00
	mov dword ptr [rbx + 36], eax
	mov edi, dword ptr [rbx + 123320]
	call qword ptr [rip + close_ptr]
	mov edx, dword ptr [rbx + 36]
	test edx, edx
	je .Ldb6e5
	cmp edx, 6
	je .Ldb6e5
	cmp dword ptr [rbx + 28], 0
	lea rax, [rbx + 76]
	lea rcx, [rip + text_aa52dc]
	lea rdi, [rip + aMoviesSErrorDS]
	mov rsi, r14
	cmovne rcx, rax
	xor eax, eax
	call log_tv_message_947f0
	jmp .Ldb6e5
.Ldb6cd:
	lea rdi, [rip + aMoviesSCannotO]
	mov rsi, r14
	xor eax, eax
	mov dword ptr [rbx + 36], 4
	call log_tv_message_947f0
.Ldb6e5:
	mov dword ptr [rbx + 24], 1
	xor eax, eax
	add rsp, 600
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size play_movie_file_thread, . - play_movie_file_thread
.endif

// Thread that opens a channel address, reads HLS playlists and feeds the data buffers.
.ifndef FROM_C_tv_fetch_thread
	.section .text.tv_fetch_thread,"ax",@progbits
	.globl tv_fetch_thread
	.type tv_fetch_thread,@function
tv_fetch_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 16552
	mov rbx, rdi
	lea rdi, [rip + aDiagFetchThrea]
	xor eax, eax
	xor r12d, r12d
	call log_tv_message_947f0
	lea r14, [rbx + 16]
	lea rdi, [rbx + 160]
	lea rsi, [rbx + 41184]
	lea rdx, [rbx + 49376]
	lea rcx, [rbp - 172]
	mov r8, r14
	call open_http_request_d8090
	mov r13d, dword ptr [rbp - 172]
	mov r15d, eax
	mov esi, eax
	lea rdi, [rip + aDiagFirstOpenD]
	xor eax, eax
	mov edx, r13d
	call log_tv_message_947f0
	test r15d, r15d
	je .Ldb9cc
	mov dword ptr [rbx + 40], r13d
.Ldb996:
	mov dword ptr [rbx + 32], r15d
	mov dword ptr [rbx + 74128], 1
	mov dword ptr [rbx + 73984], 1
	mov dword ptr [rbx + 20], 1
	xor eax, eax
	add rsp, 16552
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.Ldb9cc:
	lea rax, [rbx + 49376]
	mov qword ptr [rbp - 144], r14
	mov qword ptr [rbp - 120], rax
	.byte 0x66,0x90
.Ldb9e0:
	mov rsi, qword ptr [rbx + 73952]
	cmp dword ptr [rbx + 160], 0
	js .Ldba3a
	mov edi, dword ptr [rbx + 160]
	mov edx, r12d
	mov eax, r12d
	xor edx, 524287
	add rsi, rax
	call qword ptr [rip + data_4df0b60]
	inc dword ptr [rbx + 168]
	mov r13d, eax
	mov dword ptr [rbx + 176], eax
	test eax, eax
	jle .Ldba31
	add dword ptr [rbx + 172], r13d
	add r12d, r13d
	cmp r12d, 2048
	jb .Ldb9e0
.Ldba31:
	mov rsi, qword ptr [rbx + 73952]
	jmp .Ldba50
.Ldba3a:
	inc dword ptr [rbx + 168]
	mov dword ptr [rbx + 176], 4294967295
	mov r13d, 4294967295
.Ldba50:
	mov r14d, r12d
	mov byte ptr [rsi + r14], 0
	mov r15, qword ptr [rbx + 73952]
	cmp byte ptr [r15], -17
	jne .Ldba7c
	cmp byte ptr [r15 + 1], -69
	jne .Ldba7c
	xor eax, eax
	cmp byte ptr [r15 + 2], -65
	sete al
	lea rax, [rax + 2*rax]
	jmp .Ldba7e
.Ldba7c:
	xor eax, eax
.Ldba7e:
	lea rdi, [rax + r15 - 1]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldba90:
	movzx eax, byte ptr [rdi + 1]
	inc rdi
	dec al
	cmp al, 32
	jb .Ldba90
	lea rsi, [rip + aExtm3u]
	mov edx, 7
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .Ldbcbc
	mov eax, 4294967295
	xor ecx, ecx
	jmp .Ldbacc
.Ldbac0:
	inc rcx
	cmp rcx, 188
	je .Ldbb07
.Ldbacc:
	lea rdx, [rcx + 564]
	cmp rdx, r14
	jae .Ldbb07
	test eax, eax
	jns .Ldbb07
	cmp byte ptr [r15 + rcx], 71
	jne .Ldbac0
	cmp byte ptr [r15 + rcx + 188], 71
	jne .Ldbac0
	cmp byte ptr [r15 + rcx + 376], 71
	jne .Ldbac0
	cmp byte ptr [r15 + rcx + 564], 71
	cmove eax, ecx
	jmp .Ldbac0
.Ldbb07:
	test eax, eax
	js .Ldbd89
	mov dword ptr [rbx + 44], 2
	test r12d, r12d
	je .Ldbba9
	mov rax, qword ptr [rbx + 73968]
	mov qword ptr [rbp - 48], rax
	jmp .Ldbb40
	.byte 0x0f,0x1f,0x40,0x00
.Ldbb30:
	mov edi, 5000
	call qword ptr [rip + usleep_ptr]
	test r12d, r12d
	je .Ldbba9
.Ldbb40:
	mov eax, dword ptr [rbx + 73980]
	mov ecx, dword ptr [rbx + 73976]
	mov edi, dword ptr [rbx + 73980]
	sub ecx, eax
	add ecx, 4194304
	cmp r12d, ecx
	mov eax, ecx
	cmovb eax, r12d
	cmp dword ptr [rbx + 16], 0
	jne .Ldbd3f
	test ecx, ecx
	je .Ldbb30
	and edi, 4194303
	mov r14d, 4194304
	mov rsi, r15
	sub r14d, edi
	cmp eax, r14d
	cmovb r14d, eax
	add rdi, qword ptr [rbp - 48]
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	add dword ptr [rbx + 73980], r14d
	add r15, r14
	sub r12d, r14d
	test r12d, r12d
	jne .Ldbb40
.Ldbba9:
	lea r14, [rbx + 160]
	cmp dword ptr [r14], 0
	js .Ldbca1
	lea r15, [rbp - 16576]
.Ldbbc1:
	mov edi, dword ptr [rbx + 160]
	mov edx, 16384
	mov rsi, r15
	call qword ptr [rip + data_4df0b60]
	inc dword ptr [rbx + 168]
	mov r13d, eax
	mov dword ptr [rbx + 176], eax
	test eax, eax
	jle .Ldbd46
	add dword ptr [rbx + 172], r13d
	mov r12d, r13d
	mov rax, qword ptr [rbx + 73968]
	mov qword ptr [rbp - 48], rax
	jmp .Ldbc48
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldbc10:
	and edi, 4194303
	mov r14d, 4194304
	mov rsi, r15
	sub r14d, edi
	cmp eax, r14d
	cmovb r14d, eax
	add rdi, qword ptr [rbp - 48]
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	add dword ptr [rbx + 73980], r14d
	add r15, r14
	sub r12d, r14d
	test r12d, r12d
	je .Ldbc89
.Ldbc48:
	mov eax, dword ptr [rbx + 73980]
	mov ecx, dword ptr [rbx + 73976]
	mov edi, dword ptr [rbx + 73980]
	sub ecx, eax
	add ecx, 4194304
	cmp r12d, ecx
	mov eax, ecx
	cmovb eax, r12d
	cmp dword ptr [rbx + 16], 0
	jne .Ldbd3f
	test ecx, ecx
	jne .Ldbc10
	mov edi, 5000
	call qword ptr [rip + usleep_ptr]
	test r12d, r12d
	jne .Ldbc48
.Ldbc89:
	lea r14, [rbx + 160]
	lea r15, [rbp - 16576]
	cmp dword ptr [r14], 0
	jns .Ldbbc1
.Ldbca1:
	inc dword ptr [rbx + 168]
	mov r13d, 4294967295
	mov dword ptr [rbx + 176], 4294967295
	jmp .Ldbd46
.Ldbcbc:
	test r13d, r13d
	mov dword ptr [rbx + 44], 1
	setle al
	cmp r12d, 524287
	setae cl
	or cl, al
	jne .Ldbdfe
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Ldbce0:
	mov r15, qword ptr [rbx + 73952]
	cmp dword ptr [rbx + 160], 0
	js .Ldbdee
	mov edi, dword ptr [rbx + 160]
	mov eax, r12d
	mov edx, 524287
	add r15, rax
	sub edx, r12d
	mov rsi, r15
	call qword ptr [rip + data_4df0b60]
	inc dword ptr [rbx + 168]
	mov dword ptr [rbx + 176], eax
	test eax, eax
	jle .Ldbd33
	add dword ptr [rbx + 172], eax
	add r12d, eax
	cmp r12d, 524287
	jb .Ldbce0
.Ldbd33:
	mov r15, qword ptr [rbx + 73952]
	jmp .Ldbdfe
.Ldbd3f:
	lea r14, [rbx + 160]
.Ldbd46:
	mov edi, dword ptr [r14]
	mov dword ptr [r14], 4294967295
	lea r14, [rbx + 16]
	test edi, edi
	js .Ldbd6a
	call qword ptr [rip + data_4df0b70]
	mov edi, dword ptr [rbx + 164]
	call qword ptr [rip + http_delete_connection_v1003]
.Ldbd6a:
	not r13d
	mov r15d, 4294967196
	shr r13d, 31
	cmp dword ptr [r14], 0
	lea eax, [r13 + 4*r13 + 1]
	cmove r15d, eax
	jmp .Ldb996
.Ldbd89:
	lea rax, [rbx + 160]
	mov edi, dword ptr [rax]
	mov dword ptr [rax], 4294967295
	test edi, edi
	js .Ldbdb5
	call qword ptr [rip + data_4df0b70]
	mov edi, dword ptr [rbx + 164]
	call qword ptr [rip + http_delete_connection_v1003]
	mov r15, qword ptr [rbx + 73952]
.Ldbdb5:
	lea rsi, [rip + aMpd_0]
	mov rdi, r15
	call qword ptr [rip + strstr_ptr]
	mov ecx, 3
	test rax, rax
	jne .Ldbdd9
	mov ecx, 4
	test r12d, r12d
	je .Ldbddc
.Ldbdd9:
	mov dword ptr [rbx + 44], ecx
.Ldbddc:
	xor eax, eax
	test r12d, r12d
	setne al
	lea r15d, [rax + 2*rax + 1]
	jmp .Ldb996
.Ldbdee:
	inc dword ptr [rbx + 168]
	mov dword ptr [rbx + 176], 4294967295
.Ldbdfe:
	mov eax, r12d
	lea rcx, [rbx + 160]
	mov byte ptr [r15 + rax], 0
	mov edi, dword ptr [rcx]
	mov dword ptr [rcx], 4294967295
	test edi, edi
	js .Ldbe2b
	call qword ptr [rip + data_4df0b70]
	mov edi, dword ptr [rbx + 164]
	call qword ptr [rip + http_delete_connection_v1003]
.Ldbe2b:
	mov r14, qword ptr [rbx + 73960]
	lea rsi, [rbp - 16576]
	mov edi, 4
	mov qword ptr [rbp - 88], 0
	mov qword ptr [rbp - 168], 0
	call qword ptr [rip + clock_gettime_ptr]
	imul rax, qword ptr [rbp - 16576], 1000000
	mov rdx, qword ptr [rbp - 16568]
	lea r13, [rbx + 74152]
	mov esi, 8192
	lea rcx, [rbx + 41184]
	mov rdi, r13
	shr rdx, 3
	mov qword ptr [rbp - 136], rax
	movabs rax, 2361183241434822607
	mulx r15, r15, rax
	lea rdx, [rip + aS]
	xor eax, eax
	mov dword ptr [rbp - 180], 0
	mov dword ptr [rbp - 176], 0
	call qword ptr [rip + snprintf_ptr]
	mov rdi, qword ptr [rbx + 73952]
	mov rsi, r14
	call parse_hls_playlist_dd230
	lea r12, [rbx + 16]
	test eax, eax
	je .Ldbede
.Ldbed3:
	mov r15d, 4
	jmp .Ldb996
.Ldbede:
	cmp dword ptr [r14], 0
	mov qword ptr [rbp - 48], r14
	je .Ldbff3
	mov eax, dword ptr [r14 + 98352]
	mov qword ptr [rbp - 72], rax
	test rax, rax
	je .Ldbed3
	mov eax, dword ptr [rbx + 52]
	mov qword ptr [rbp - 80], r15
	lea r15, [r14 + 98360]
	xor r12d, r12d
	mov qword ptr [rbp - 112], r13
	mov dword ptr [rbp - 56], 0
	mov qword ptr [rbp - 160], rbx
	mov qword ptr [rbp - 152], r15
	mov dword ptr [rbp - 104], eax
	mov eax, dword ptr [r14 + 98356]
	mov r14, qword ptr [rbp - 72]
	mov qword ptr [rbp - 128], rax
	lea rax, [8*rax]
	lea rax, [rax + 2*rax]
	mov qword ptr [rbp - 64], rax
	jmp .Ldbf65
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Ldbf50:
	xor eax, eax
	cmp byte ptr [r13 + 24], 0
	sete al
	or dword ptr [rbp - 56], eax
.Ldbf5d:
	inc r12
	cmp r12, r14
	je .Ldbfd6
.Ldbf65:
	mov rax, r12
	shl rax, 5
	cmp qword ptr [rbp - 128], 0
	lea r13, [r15 + rax]
	mov byte ptr [r15 + rax + 25], 0
	je .Ldbf50
	mov r14, qword ptr [r13 + 8]
	xor ebx, ebx
	xor r15d, r15d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldbf90:
	cmp byte ptr [r14], 0
	je .Ldbfc1
	mov rax, qword ptr [rbp - 48]
	mov rsi, r14
	mov rdi, qword ptr [rax + rbx + 99384]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	sete al
	add rbx, 24
	or r15b, al
	mov byte ptr [r13 + 25], r15b
	cmp qword ptr [rbp - 64], rbx
	jne .Ldbf90
.Ldbfc1:
	mov r14, qword ptr [rbp - 72]
	test r15b, r15b
	mov r15, qword ptr [rbp - 152]
	jne .Ldbf5d
	jmp .Ldbf50
.Ldbfd6:
	cmp r14d, 4
	jae .Ldc880
	mov r8, qword ptr [rbp - 48]
	mov r12d, dword ptr [rbp - 104]
	xor eax, eax
	xor ecx, ecx
	xor edx, edx
	jmp .Ldcd54
.Ldbff3:
	mov qword ptr [rbp - 80], r15
	mov qword ptr [rbp - 112], r13
.Ldbffb:
	mov qword ptr [rbp - 64], 0
.Ldc003:
	mov rcx, qword ptr [rbp - 120]
	lea rdi, [rbx + 57568]
	lea rdx, [rip + aS]
	mov esi, 8192
	xor eax, eax
	xor r13d, r13d
	call qword ptr [rip + snprintf_ptr]
	mov rax, qword ptr [rbp - 48]
	mov r15d, 4
	cmp dword ptr [rax + 24], 0
	je .Ldb996
	mov rcx, qword ptr [rbp - 80]
	lea rdx, [rax + 1560]
	mov r14b, 1
	lea rsi, [rax + 408]
	mov qword ptr [rbp - 72], 0
	mov qword ptr [rbp - 104], rdx
	lea rdx, [rax + 72]
	mov qword ptr [rbp - 152], rdx
	shr rcx, 4
	add rcx, qword ptr [rbp - 136]
	mov qword ptr [rbp - 136], rsi
	mov qword ptr [rbp - 80], rcx
.Ldc07b:
	cmp dword ptr [rax + 8], 0
	jne .Ldd047
	cmp dword ptr [rax + 16], 0
	jne .Ldd050
	mov r15, qword ptr [rbp - 64]
	mov qword ptr [rbp - 56], r13
	movabs r13, 2361183241434822607
	test r15, r15
	je .Ldc0bc
	cmp dword ptr [r15 + 8], 0
	jne .Ldd047
	cmp dword ptr [r15 + 16], 0
	jne .Ldd078
.Ldc0bc:
	mov edi, 4
	lea rsi, [rbp - 16576]
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 16568]
	mov rax, qword ptr [rbp - 16576]
	shr rdx, 3
	mov qword ptr [rbp - 128], rax
	mulx rax, rax, r13
	mov dword ptr [rbp - 96], 0
	mov dword ptr [rbp - 92], 0
	mov qword ptr [rbp - 160], rax
	test r14b, 1
	je .Ldc182
	mov rax, qword ptr [rbp - 48]
	cmp dword ptr [rax + 4], 0
	jne .Ldc11a
	mov esi, dword ptr [rax + 40]
	cmp esi, 4
	jae .Ldc248
.Ldc11a:
	xor esi, esi
.Ldc11c:
	mov rdx, qword ptr [rbp - 48]
	mov r8, qword ptr [rdx + 32]
	lea r14, [rsi + r8]
	mov qword ptr [rbp - 88], r14
	test r15, r15
	je .Ldc550
	mov rcx, r14
	mov eax, 0
	sub rcx, r8
	cmovae rax, rcx
	mov ecx, dword ptr [rdx + 40]
	cmp rax, rcx
	jae .Ldc20d
	cmp r8, r14
	mov r9, r14
	cmovb r9, r8
	xor r10d, r10d
	lea rdx, [r9 + rcx]
	sub rdx, r14
	cmp rdx, 8
	jb .Ldc4ec
	cmp rdx, 32
	jae .Ldc277
	xor edi, edi
	xor r10d, r10d
	jmp .Ldc443
.Ldc182:
	mov rcx, qword ptr [rbp - 48]
	mov r14, qword ptr [rbp - 88]
	mov rax, qword ptr [rcx + 32]
	cmp r14, rax
	jae .Ldc1af
	cmp dword ptr [rcx + 4], 0
	jne .Ldc1a7
	mov r14d, dword ptr [rcx + 40]
	cmp r14d, 4
	jae .Ldc250
.Ldc1a7:
	xor r14d, r14d
.Ldc1aa:
	add r14, rax
	jmp .Ldc1cf
.Ldc1af:
	mov ecx, dword ptr [rcx + 40]
	lea rdx, [rax + rcx]
	cmp r14, rdx
	jbe .Ldc1cf
	mov rdx, qword ptr [rbp - 72]
	cmp edx, 2
	jge .Ldc259
	inc edx
	mov rax, rdx
	jmp .Ldc1d1
.Ldc1cf:
	xor eax, eax
.Ldc1d1:
	mov qword ptr [rbp - 72], rax
	mov qword ptr [rbp - 88], r14
	test r15, r15
	je .Ldc550
	mov rax, qword ptr [rbp - 168]
	mov rcx, qword ptr [r15 + 32]
	cmp rax, rcx
	jae .Ldc216
	cmp dword ptr [r15 + 4], 0
	jne .Ldc206
	mov eax, dword ptr [r15 + 40]
	cmp eax, 4
	jae .Ldc84a
.Ldc206:
	xor eax, eax
.Ldc208:
	add rax, rcx
	jmp .Ldc23b
.Ldc20d:
	mov eax, dword ptr [r15 + 40]
	jmp .Ldc543
.Ldc216:
	mov edx, dword ptr [r15 + 40]
	lea rsi, [rcx + rdx]
	cmp rax, rsi
	jbe .Ldc23b
	mov rsi, qword ptr [rbp - 56]
	cmp esi, 2
	jge .Ldc852
	inc esi
	mov qword ptr [rbp - 56], rsi
	jmp .Ldc549
.Ldc23b:
	mov qword ptr [rbp - 56], 0
	jmp .Ldc549
.Ldc248:
	add esi, -3
	jmp .Ldc11c
.Ldc250:
	add r14d, -3
	jmp .Ldc1aa
.Ldc259:
	mov rdx, qword ptr [rbp - 48]
	xor esi, esi
	lea r14d, [rcx - 3]
	cmp dword ptr [rdx + 4], 0
	cmovne r14, rsi
	cmp ecx, 4
	cmovb r14, rsi
	jmp .Ldc1aa
.Ldc277:
	lea r10, [rax + 2*rax]
	mov rdi, rdx
	vpxor xmm0, xmm0, xmm0
	vpxor xmm1, xmm1, xmm1
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	shl r10, 4
	add r10, qword ptr [rbp - 104]
	and rdi, -32
	mov r11, rdi
.Ldc29d:
	vmovd xmm4, dword ptr [r10 - 1296]
	vmovd xmm5, dword ptr [r10 - 1488]
	vpinsrd xmm4, xmm4, dword ptr [r10 - 1248], 1
	vpinsrd xmm5, xmm5, dword ptr [r10 - 1440], 1
	vpinsrd xmm4, xmm4, dword ptr [r10 - 1200], 2
	vpinsrd xmm5, xmm5, dword ptr [r10 - 1392], 2
	vpinsrd xmm4, xmm4, dword ptr [r10 - 1152], 3
	vpinsrd xmm5, xmm5, dword ptr [r10 - 1344], 3
	vinserti128 ymm4, ymm5, xmm4, 1
	vmovd xmm5, dword ptr [r10 - 1104]
	vpaddd ymm0, ymm4, ymm0
	vmovd xmm4, dword ptr [r10 - 912]
	vpinsrd xmm5, xmm5, dword ptr [r10 - 1056], 1
	vpinsrd xmm4, xmm4, dword ptr [r10 - 864], 1
	vpinsrd xmm5, xmm5, dword ptr [r10 - 1008], 2
	vpinsrd xmm4, xmm4, dword ptr [r10 - 816], 2
	vpinsrd xmm5, xmm5, dword ptr [r10 - 960], 3
	vpinsrd xmm4, xmm4, dword ptr [r10 - 768], 3
	vinserti128 ymm4, ymm5, xmm4, 1
	vmovd xmm5, dword ptr [r10 - 720]
	vpaddd ymm1, ymm4, ymm1
	vmovd xmm4, dword ptr [r10 - 528]
	vpinsrd xmm5, xmm5, dword ptr [r10 - 672], 1
	vpinsrd xmm4, xmm4, dword ptr [r10 - 480], 1
	vpinsrd xmm5, xmm5, dword ptr [r10 - 624], 2
	vpinsrd xmm4, xmm4, dword ptr [r10 - 432], 2
	vpinsrd xmm5, xmm5, dword ptr [r10 - 576], 3
	vpinsrd xmm4, xmm4, dword ptr [r10 - 384], 3
	vinserti128 ymm4, ymm5, xmm4, 1
	vmovd xmm5, dword ptr [r10 - 336]
	vpaddd ymm2, ymm4, ymm2
	vmovd xmm4, dword ptr [r10 - 144]
	vpinsrd xmm5, xmm5, dword ptr [r10 - 288], 1
	vpinsrd xmm4, xmm4, dword ptr [r10 - 96], 1
	vpinsrd xmm5, xmm5, dword ptr [r10 - 240], 2
	vpinsrd xmm4, xmm4, dword ptr [r10 - 48], 2
	vpinsrd xmm5, xmm5, dword ptr [r10 - 192], 3
	vpinsrd xmm4, xmm4, dword ptr [r10], 3
	add r10, 1536
	add r11, -32
	vinserti128 ymm4, ymm5, xmm4, 1
	vpaddd ymm3, ymm4, ymm3
	jne .Ldc29d
	vpaddd ymm0, ymm1, ymm0
	vpaddd ymm0, ymm2, ymm0
	vpaddd ymm0, ymm3, ymm0
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd r10d, xmm0
	cmp rdx, rdi
	je .Ldc50a
	test dl, 24
	je .Ldc878
.Ldc443:
	add rsi, rdi
	mov r11, rdx
	vmovd xmm0, r10d
	add rsi, r8
	and r11, -8
	sub rsi, r9
	add rax, r11
	sub rdi, r11
	lea rsi, [rsi + 2*rsi]
	shl rsi, 4
	add rsi, qword ptr [rbp - 136]
.Ldc46d:
	vmovd xmm1, dword ptr [rsi - 144]
	vmovd xmm2, dword ptr [rsi - 336]
	vpinsrd xmm1, xmm1, dword ptr [rsi - 96], 1
	vpinsrd xmm2, xmm2, dword ptr [rsi - 288], 1
	vpinsrd xmm1, xmm1, dword ptr [rsi - 48], 2
	vpinsrd xmm2, xmm2, dword ptr [rsi - 240], 2
	vpinsrd xmm1, xmm1, dword ptr [rsi], 3
	vpinsrd xmm2, xmm2, dword ptr [rsi - 192], 3
	add rsi, 384
	add rdi, 8
	vinserti128 ymm1, ymm2, xmm1, 1
	vpaddd ymm0, ymm1, ymm0
	jne .Ldc46d
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd r10d, xmm0
	cmp rdx, r11
	je .Ldc50a
.Ldc4ec:
	lea rdx, [rax + 2*rax]
	shl rdx, 4
	add rdx, qword ptr [rbp - 152]
.Ldc4fb:
	add r10d, dword ptr [rdx]
	inc rax
	add rdx, 48
	cmp rax, rcx
	jb .Ldc4fb
.Ldc50a:
	mov eax, dword ptr [r15 + 40]
	test rax, rax
	sete cl
	test r10d, r10d
	sete dl
	or dl, cl
	jne .Ldc543
	mov rcx, rax
	shl rcx, 4
	lea rdx, [rcx + 2*rcx]
	xor ecx, ecx
	mov rsi, rdx
.Ldc52e:
	dec eax
	sub rsi, 48
	je .Ldc543
	add ecx, dword ptr [r15 + rdx + 24]
	mov rdx, rsi
	cmp ecx, r10d
	jb .Ldc52e
.Ldc543:
	mov eax, eax
	add rax, qword ptr [r15 + 32]
.Ldc549:
	mov qword ptr [rbp - 168], rax
.Ldc550:
	cmp r14, -1
	jne .Ldc570
	xor eax, eax
	xor r14d, r14d
	jmp .Ldc60e
.Ldc560:
	mov rax, qword ptr [rbp - 88]
	cmp rax, r14
	mov r14, rax
	je .Ldc603
.Ldc570:
	cmp dword ptr [r12], 0
	jne .Ldc603
	mov rsi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 120]
	lea rax, [rbp - 96]
	lea r9, [r14 + 1]
	mov rdi, rbx
	mov ecx, 1
	lea r8, [rbp - 88]
	mov qword ptr [rsp + 8], rax
	lea rax, [rbp - 180]
	mov qword ptr [rsp], rax
	vzeroupper
	call stream_hls_segment
	test eax, eax
	jne .Ldc899
	mov rsi, qword ptr [rbp - 64]
	test rsi, rsi
	je .Ldc560
	lea rax, [rbp - 92]
	mov rdi, rbx
	lea rdx, [rbx + 90536]
	mov ecx, 2
	lea r8, [rbp - 168]
	mov r9, -1
	mov qword ptr [rsp + 8], rax
	lea rax, [rbp - 176]
	mov qword ptr [rsp], rax
	call stream_hls_segment
	test eax, eax
	je .Ldc560
	jmp .Ldc899
.Ldc603:
	cmp dword ptr [rbp - 92], 0
	mov r14d, dword ptr [rbp - 96]
	setne al
.Ldc60e:
	test r14d, r14d
	jne .Ldc617
	test al, al
	je .Ldc652
.Ldc617:
	mov edi, 4
	lea rsi, [rbp - 16576]
	vzeroupper
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 16568]
	imul rax, qword ptr [rbp - 16576], 1000000
	shr rdx, 3
	mulx rcx, rcx, r13
	shr rcx, 4
	add rcx, rax
	mov qword ptr [rbp - 80], rcx
.Ldc652:
	cmp dword ptr [r12], 0
	mov r15d, 4294967196
	jne .Ldb996
	mov r13, qword ptr [rbp - 48]
	mov r15d, 6
	cmp dword ptr [r13 + 4], 0
	jne .Ldb996
	mov edi, 4
	lea rsi, [rbp - 16576]
	vzeroupper
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 16568]
	imul rcx, qword ptr [rbp - 16576], 1000000
	movabs rax, 2361183241434822607
	shr rdx, 3
	mulx rax, rax, rax
	sub rcx, qword ptr [rbp - 80]
	shr rax, 4
	add rcx, rax
	mov eax, dword ptr [r13 + 24]
	mov r13, qword ptr [rbp - 112]
	imul rdx, rax, 3000000
	add rdx, 30000000
	cmp rcx, rdx
	ja .Ldb996
	test r14d, r14d
	je .Ldc701
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx + 40]
	test ecx, ecx
	je .Ldc701
	mov rdx, qword ptr [rbp - 48]
	dec ecx
	lea rax, [rcx + 2*rcx]
	shl rax, 4
	mov r14d, dword ptr [rdx + rax + 72]
	jmp .Ldc713
.Ldc701:
	imul r14d, eax, 500
	test eax, eax
	mov eax, 2000
	cmove r14d, eax
.Ldc713:
	mov r12, qword ptr [rbp - 160]
	mov eax, 1000
	mov edi, 4
	lea rsi, [rbp - 16576]
	movabs r15, 2361183241434822607
	shr r12, 4
	cmp r14d, 1001
	cmovl r14d, eax
	mov eax, 10000
	cmp r14d, 10000
	cmovge r14d, eax
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 16568]
	mov rax, qword ptr [rbp - 16576]
	shr rdx, 3
	mulx rdx, rdx, r15
	sub rax, qword ptr [rbp - 128]
	shr rdx, 4
	sub rdx, r12
	imul rax, rax, 1000000
	add rdx, rax
	shr rdx, 3
	mulx rax, rax, r15
	mov r15, qword ptr [rip + usleep_ptr]
	mov r12, qword ptr [rbp - 144]
	shr rax, 4
	sub r14d, eax
	jle .Ldc7c3
	add r14d, 10
.Ldc7aa:
	cmp dword ptr [r12], 0
	jne .Ldc7c3
	mov edi, 10000
	call r15
	add r14d, -10
	cmp r14d, 10
	jg .Ldc7aa
.Ldc7c3:
	cmp dword ptr [r12], 0
	mov r15d, 4294967196
	jne .Ldb996
	mov r8, qword ptr [rbx + 73952]
	mov rdx, qword ptr [rbp - 120]
	mov r9, qword ptr [rbp - 48]
	mov rdi, rbx
	lea rsi, [rbx + 57568]
	mov rcx, r13
	call load_hls_playlist
	test eax, eax
	jne .Ldc899
	mov r9, qword ptr [rbp - 64]
	test r9, r9
	je .Ldc82a
	mov r8, qword ptr [rbx + 74136]
	lea rdx, [rbx + 90536]
	mov rdi, rbx
	lea rcx, [rbx + 82344]
	mov rsi, rdx
	call load_hls_playlist
	test eax, eax
	jne .Ldc899
.Ldc82a:
	mov rax, qword ptr [rbp - 48]
	xor r14d, r14d
	mov r13, qword ptr [rbp - 56]
	mov r15d, 4
	cmp dword ptr [rax + 24], 0
	jne .Ldc07b
	jmp .Ldb996
.Ldc84a:
	add eax, -3
	jmp .Ldc208
.Ldc852:
	xor esi, esi
	cmp dword ptr [r15 + 4], 0
	lea eax, [rdx - 3]
	cmovne rax, rsi
	cmp edx, 4
	mov edx, 0
	cmovb rax, rsi
	mov qword ptr [rbp - 56], rdx
	add rax, rcx
	jmp .Ldc549
.Ldc878:
	add rax, rdi
	jmp .Ldc4ec
.Ldc880:
	mov r8, qword ptr [rbp - 48]
	mov r12d, dword ptr [rbp - 104]
	cmp r14d, 32
	jae .Ldc8a1
	xor eax, eax
	xor ecx, ecx
	xor edx, edx
	jmp .Ldcc88
.Ldc899:
	mov r15d, eax
	jmp .Ldb996
.Ldc8a1:
	vpbroadcastd ymm7, dword ptr [rip + int_aedf08]
	mov edx, r14d
	mov eax, r14d
	lea rcx, [r8 + 99376]
	vpxor xmm0, xmm0, xmm0
	xor esi, esi
	vpxor xmm5, xmm5, xmm5
	vpcmpeqd xmm6, xmm6, xmm6
	vpxor xmm8, xmm8, xmm8
	vpxor xmm9, xmm9, xmm9
	vpxor xmm10, xmm10, xmm10
	vpxor xmm1, xmm1, xmm1
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	vpxor xmm4, xmm4, xmm4
	shr edx, 5
	and eax, -32
	shl rdx, 10
.Ldc8ee:
	movzx edi, word ptr [rcx + rsi - 994]
	vmovd xmm11, edi
	vpinsrw xmm11, xmm11, word ptr [rcx + rsi - 962], 1
	movzx edi, word ptr [rcx + rsi - 738]
	vpinsrw xmm11, xmm11, word ptr [rcx + rsi - 930], 2
	vmovd xmm12, edi
	vpinsrw xmm12, xmm12, word ptr [rcx + rsi - 706], 1
	movzx edi, word ptr [rcx + rsi - 482]
	vpinsrw xmm11, xmm11, word ptr [rcx + rsi - 898], 3
	vpinsrw xmm12, xmm12, word ptr [rcx + rsi - 674], 2
	vmovd xmm13, edi
	vpinsrw xmm13, xmm13, word ptr [rcx + rsi - 450], 1
	movzx edi, word ptr [rcx + rsi - 226]
	vpinsrw xmm11, xmm11, word ptr [rcx + rsi - 866], 4
	vpinsrw xmm12, xmm12, word ptr [rcx + rsi - 642], 3
	vpinsrw xmm13, xmm13, word ptr [rcx + rsi - 418], 2
	vmovd xmm14, edi
	vpinsrw xmm14, xmm14, word ptr [rcx + rsi - 194], 1
	vpinsrw xmm11, xmm11, word ptr [rcx + rsi - 834], 5
	vpinsrw xmm12, xmm12, word ptr [rcx + rsi - 610], 4
	vpinsrw xmm13, xmm13, word ptr [rcx + rsi - 386], 3
	vpinsrw xmm14, xmm14, word ptr [rcx + rsi - 162], 2
	vpinsrw xmm11, xmm11, word ptr [rcx + rsi - 802], 6
	vpinsrw xmm12, xmm12, word ptr [rcx + rsi - 578], 5
	vpinsrw xmm13, xmm13, word ptr [rcx + rsi - 354], 4
	vpinsrw xmm14, xmm14, word ptr [rcx + rsi - 130], 3
	vpinsrw xmm11, xmm11, word ptr [rcx + rsi - 770], 7
	vpinsrw xmm12, xmm12, word ptr [rcx + rsi - 546], 6
	vpinsrw xmm13, xmm13, word ptr [rcx + rsi - 322], 5
	vpinsrw xmm14, xmm14, word ptr [rcx + rsi - 98], 4
	vpinsrw xmm12, xmm12, word ptr [rcx + rsi - 514], 7
	vpinsrw xmm13, xmm13, word ptr [rcx + rsi - 290], 6
	vpinsrw xmm14, xmm14, word ptr [rcx + rsi - 66], 5
	vpcmpeqw xmm11, xmm11, xmm5
	vpinsrw xmm13, xmm13, word ptr [rcx + rsi - 258], 7
	vpinsrw xmm14, xmm14, word ptr [rcx + rsi - 34], 6
	vpxor xmm11, xmm11, xmm6
	vpmovzxwd ymm11, xmm11
	vpinsrw xmm14, xmm14, word ptr [rcx + rsi - 2], 7
	vpand ymm11, ymm11, ymm7
	vpor ymm0, ymm11, ymm0
	vpcmpeqw xmm11, xmm12, xmm5
	vmovd xmm12, dword ptr [rcx + rsi - 736]
	vpxor xmm11, xmm11, xmm6
	vpmovzxwd ymm11, xmm11
	vpinsrb xmm12, xmm12, byte ptr [rcx + rsi - 704], 1
	vpand ymm11, ymm11, ymm7
	vpor ymm8, ymm8, ymm11
	vpcmpeqw xmm11, xmm13, xmm5
	vmovd xmm13, dword ptr [rcx + rsi - 480]
	vpxor xmm11, xmm11, xmm6
	vpinsrb xmm12, xmm12, byte ptr [rcx + rsi - 672], 2
	vpmovzxwd ymm11, xmm11
	vpinsrb xmm13, xmm13, byte ptr [rcx + rsi - 448], 1
	vpinsrb xmm12, xmm12, byte ptr [rcx + rsi - 640], 3
	vpand ymm11, ymm11, ymm7
	vpor ymm9, ymm9, ymm11
	vpcmpeqw xmm11, xmm14, xmm5
	vmovd xmm14, dword ptr [rcx + rsi - 224]
	vpxor xmm11, xmm11, xmm6
	vpinsrb xmm13, xmm13, byte ptr [rcx + rsi - 416], 2
	vpmovzxwd ymm11, xmm11
	vpinsrb xmm12, xmm12, byte ptr [rcx + rsi - 608], 4
	vpinsrb xmm14, xmm14, byte ptr [rcx + rsi - 192], 1
	vpinsrb xmm13, xmm13, byte ptr [rcx + rsi - 384], 3
	vpand ymm11, ymm11, ymm7
	vpinsrb xmm12, xmm12, byte ptr [rcx + rsi - 576], 5
	vpor ymm10, ymm10, ymm11
	vmovd xmm11, dword ptr [rcx + rsi - 992]
	vpinsrb xmm14, xmm14, byte ptr [rcx + rsi - 160], 2
	vpinsrb xmm13, xmm13, byte ptr [rcx + rsi - 352], 4
	vpinsrb xmm12, xmm12, byte ptr [rcx + rsi - 544], 6
	vpinsrb xmm11, xmm11, byte ptr [rcx + rsi - 960], 1
	vpinsrb xmm14, xmm14, byte ptr [rcx + rsi - 128], 3
	vpinsrb xmm13, xmm13, byte ptr [rcx + rsi - 320], 5
	vpinsrb xmm12, xmm12, byte ptr [rcx + rsi - 512], 7
	vpinsrb xmm11, xmm11, byte ptr [rcx + rsi - 928], 2
	vpinsrb xmm14, xmm14, byte ptr [rcx + rsi - 96], 4
	vpinsrb xmm13, xmm13, byte ptr [rcx + rsi - 288], 6
	vpinsrb xmm11, xmm11, byte ptr [rcx + rsi - 896], 3
	vpinsrb xmm14, xmm14, byte ptr [rcx + rsi - 64], 5
	vpinsrb xmm13, xmm13, byte ptr [rcx + rsi - 256], 7
	vpinsrb xmm11, xmm11, byte ptr [rcx + rsi - 864], 4
	vpinsrb xmm14, xmm14, byte ptr [rcx + rsi - 32], 6
	vpinsrb xmm11, xmm11, byte ptr [rcx + rsi - 832], 5
	vpinsrb xmm14, xmm14, byte ptr [rcx + rsi], 7
	vpinsrb xmm11, xmm11, byte ptr [rcx + rsi - 800], 6
	vpinsrb xmm11, xmm11, byte ptr [rcx + rsi - 768], 7
	add rsi, 1024
	vpcmpeqb xmm11, xmm11, xmm5
	vpmovzxbd ymm11, xmm11
	vpand ymm11, ymm11, ymm7
	vpor ymm1, ymm11, ymm1
	vpcmpeqb xmm11, xmm12, xmm5
	vpmovzxbd ymm11, xmm11
	vpand ymm11, ymm11, ymm7
	vpor ymm2, ymm11, ymm2
	vpcmpeqb xmm11, xmm13, xmm5
	vpmovzxbd ymm11, xmm11
	vpand ymm11, ymm11, ymm7
	vpor ymm3, ymm11, ymm3
	vpcmpeqb xmm11, xmm14, xmm5
	vpmovzxbd ymm11, xmm11
	vpand ymm11, ymm11, ymm7
	vpor ymm4, ymm11, ymm4
	cmp rdx, rsi
	jne .Ldc8ee
	vpor ymm0, ymm8, ymm0
	vpor ymm0, ymm9, ymm0
	vpor ymm0, ymm10, ymm0
	vextracti128 xmm5, ymm0, 1
	vpor xmm0, xmm0, xmm5
	vpshufd xmm5, xmm0, 238
	vpor xmm0, xmm0, xmm5
	vpshufd xmm5, xmm0, 85
	vpor xmm0, xmm0, xmm5
	vmovd ecx, xmm0
	vpor ymm0, ymm2, ymm1
	vpor ymm0, ymm3, ymm0
	vpor ymm0, ymm4, ymm0
	vextracti128 xmm1, ymm0, 1
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vmovd edx, xmm0
	cmp eax, r14d
	je .Ldcd91
	test r14b, 28
	je .Ldcd54
.Ldcc88:
	vpbroadcastd xmm4, dword ptr [rip + int_aedf08]
	mov rsi, rax
	mov eax, r14d
	vmovd xmm1, ecx
	vmovd xmm0, edx
	vpxor xmm2, xmm2, xmm2
	vpcmpeqd xmm3, xmm3, xmm3
	mov rcx, rsi
	and eax, -4
	shl rcx, 5
	sub rsi, rax
	lea rcx, [rcx + r8 + 98480]
	.byte 0x0f,0x1f,0x40,0x00
.Ldccc0:
	movzx edx, word ptr [rcx - 98]
	vmovd xmm5, edx
	vpinsrw xmm5, xmm5, word ptr [rcx - 66], 1
	vpinsrw xmm5, xmm5, word ptr [rcx - 34], 2
	vpinsrw xmm5, xmm5, word ptr [rcx - 2], 3
	vpcmpeqw xmm5, xmm5, xmm2
	vpxor xmm5, xmm5, xmm3
	vpmovzxwd xmm5, xmm5
	vpand xmm5, xmm5, xmm4
	vpor xmm1, xmm1, xmm5
	vmovd xmm5, dword ptr [rcx - 96]
	vpinsrb xmm5, xmm5, byte ptr [rcx - 64], 1
	vpinsrb xmm5, xmm5, byte ptr [rcx - 32], 2
	vpinsrb xmm5, xmm5, byte ptr [rcx], 3
	sub rcx, -128
	add rsi, 4
	vpcmpeqb xmm5, xmm5, xmm2
	vpmovzxbd xmm5, xmm5
	vpand xmm5, xmm5, xmm4
	vpor xmm0, xmm0, xmm5
	jne .Ldccc0
	vpshufd xmm2, xmm1, 238
	vpor xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 85
	vpor xmm1, xmm1, xmm2
	vmovd ecx, xmm1
	vpshufd xmm1, xmm0, 238
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vmovd edx, xmm0
	cmp eax, r14d
	je .Ldcd91
.Ldcd54:
	mov rsi, r14
	sub rsi, rax
	shl rax, 5
	lea rax, [rax + r8 + 98384]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldcd70:
	xor edi, edi
	cmp word ptr [rax - 2], 0
	setne dil
	or ecx, edi
	xor edi, edi
	cmp byte ptr [rax], 0
	sete dil
	add rax, 32
	or edx, edi
	dec rsi
	jne .Ldcd70
.Ldcd91:
	lea rax, [r8 + 98376]
	mov r8d, 4294967295
	xor esi, esi
	jmp .Ldcdca
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldcdb0:
	mov r8d, edi
.Ldcdb3:
	mov rbx, qword ptr [rbp - 160]
	inc rsi
	add rax, 32
	cmp r14, rsi
	je .Ldcebd
.Ldcdca:
	mov edi, r8d
	test edx, edx
	je .Ldcdd7
	cmp byte ptr [rax + 8], 0
	jne .Ldcdb0
.Ldcdd7:
	cmp dword ptr [rbp - 56], 0
	je .Ldcde3
	cmp byte ptr [rax + 9], 0
	jne .Ldcdb0
.Ldcde3:
	movsxd r9, edi
	shl r9, 5
	add r9, r15
	test ecx, ecx
	je .Ldce54
	movzx r10d, word ptr [rax + 6]
	test edi, edi
	mov r8d, esi
	cmovns r8d, edi
	test r10d, r10d
	cmovne r8d, esi
	je .Ldcdb3
	test edi, edi
	js .Ldcdb3
	movzx r11d, word ptr [r9 + 22]
	cmp r12d, r10d
	setle bl
	test r11d, r11d
	je .Ldceb5
	cmp r12d, r10d
	setle r8b
	cmp r12d, r11d
	setg r14b
	cmp r8b, r14b
	mov r14, qword ptr [rbp - 72]
	je .Ldce90
	cmp r12d, r10d
	jle .Ldce42
	cmp r10w, r11w
	jne .Ldcea8
.Ldce42:
	mov r8d, edi
	mov r10d, dword ptr [rax]
	cmp r10d, dword ptr [r9 + 16]
	jae .Ldcdb3
	jmp .Ldceb5
.Ldce54:
	test edi, edi
	js .Ldceb5
	mov r10d, dword ptr [rax]
	mov r9d, dword ptr [r9 + 16]
	cmp r10d, 700000
	setae bl
	cmp r9d, 700000
	mov r8d, ebx
	sbb r8b, 0
	je .Ldce90
	mov r8d, edi
	cmp r10d, 700000
	jb .Ldce9d
	cmp r10d, r9d
	jae .Ldcdb3
	jmp .Ldceb5
.Ldce90:
	mov r8d, edi
	test bl, bl
	je .Ldcdb3
	jmp .Ldceb5
.Ldce9d:
	cmp r10d, r9d
	jbe .Ldcdb3
	jmp .Ldceb5
.Ldcea8:
	mov r8d, edi
	cmp r10w, r11w
	jbe .Ldcdb3
.Ldceb5:
	mov r8d, esi
	jmp .Ldcdb3
.Ldcebd:
	test r8d, r8d
	js .Ldbed3
	mov eax, r8d
	shl rax, 5
	add r15, rax
	cmp qword ptr [rbp - 128], 0
	je .Ldcf47
	cmp byte ptr [r15 + 25], 0
	mov r13, qword ptr [rbp - 48]
	je .Ldcf47
	mov r14, qword ptr [r15 + 8]
	xor r12d, r12d
	mov qword ptr [rbp - 56], 0
	jmp .Ldcf0d
.Ldcef3:
	mov rdx, qword ptr [r13 + r12 + 99392]
	mov qword ptr [rbp - 56], rdx
	test al, al
	jne .Ldcf4f
.Ldcf03:
	add r12, 24
	cmp qword ptr [rbp - 64], r12
	je .Ldcf4f
.Ldcf0d:
	mov rdi, qword ptr [r13 + r12 + 99384]
	mov rsi, r14
	vzeroupper
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	jne .Ldcf03
	cmp qword ptr [rbp - 56], 0
	movzx eax, byte ptr [r13 + r12 + 99400]
	je .Ldcef3
	test al, al
	je .Ldcf03
	mov rax, qword ptr [r13 + r12 + 99392]
	mov qword ptr [rbp - 56], rax
	jmp .Ldcf4f
.Ldcf47:
	mov qword ptr [rbp - 56], 0
.Ldcf4f:
	mov rsi, qword ptr [r15]
	mov r14, r15
	mov r15, qword ptr [rbp - 120]
	mov rdx, qword ptr [rbp - 112]
	mov rdi, r15
	vzeroupper
	call resolve_redirect_url
	test eax, eax
	jne .Ldbed3
	mov rsi, qword ptr [rbp - 56]
	test rsi, rsi
	je .Ldcfa2
	lea rdx, [rbx + 82344]
	mov rdi, r15
	call resolve_redirect_url
	test eax, eax
	lea rax, [rip + byte_a816a4]
	lea r9, [rip + aItsSoundIsASep]
	cmovne r9, rax
	setne byte ptr [rbp - 64]
	jmp .Ldcfad
.Ldcfa2:
	lea r9, [rip + byte_a816a4]
	mov byte ptr [rbp - 64], 1
.Ldcfad:
	mov r13, qword ptr [rbp - 48]
	mov eax, dword ptr [r14 + 16]
	movzx edx, word ptr [r14 + 20]
	movzx ecx, word ptr [r14 + 22]
	mov r12, qword ptr [rbp - 144]
	lea rdi, [rip + aHlsUVariantsTo]
	imul r8, rax, 274877907
	mov esi, dword ptr [r13 + 98352]
	xor eax, eax
	shr r8, 38
	call log_tv_message_947f0
	vpxor xmm0, xmm0, xmm0
	mov r8, qword ptr [rbx + 73952]
	mov rdi, rbx
	mov rdx, r15
	xor ecx, ecx
	xor r9d, r9d
	vmovdqu xmmword ptr [rsp], xmm0
	mov rsi, qword ptr [rbp - 112]
	call fetch_url_to_buffer
	mov r15d, eax
	test eax, eax
	jne .Ldb996
	mov rdi, qword ptr [rbx + 73952]
	mov rsi, r13
	call parse_hls_playlist_dd230
	test eax, eax
	jne .Ldbed3
	mov eax, dword ptr [r13]
	test eax, eax
	setne cl
	or byte ptr [rbp - 64], cl
	je .Ldd098
	test eax, eax
	jne .Ldbed3
	jmp .Ldbffb
.Ldd047:
	lea rsi, [rip + aDrmSegmentsSam]
	jmp .Ldd07f
.Ldd050:
	mov rax, qword ptr [rbp - 64]
	lea rsi, [rip + aByteRanges]
	test rax, rax
	je .Ldd07f
	cmp dword ptr [rax + 8], 0
	lea rax, [rip + aByteRanges]
	lea rsi, [rip + aDrmSegmentsSam]
	cmove rsi, rax
	jmp .Ldd07f
.Ldd078:
	lea rsi, [rip + aByteRanges]
.Ldd07f:
	lea rdi, [rip + aHlsSNotSupport]
	xor eax, eax
	call log_tv_message_947f0
	mov r15d, 4
	jmp .Ldb996
.Ldd098:
	mov edi, 1048576
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rbx + 74112], rax
	test rax, rax
	je .Ldbffb
	mov edi, 524288
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rbx + 74136], rax
	test rax, rax
	je .Ldbffb
	mov edi, 99768
	mov r14, rax
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rbx + 74144], rax
	test rax, rax
	je .Ldbffb
	vpxor xmm0, xmm0, xmm0
	lea rsi, [rbx + 82344]
	lea rdx, [rbx + 90536]
	mov rdi, rbx
	xor ecx, ecx
	mov r8, r14
	xor r9d, r9d
	mov r15, rax
	vmovdqu xmmword ptr [rsp], xmm0
	call fetch_url_to_buffer
	mov r14d, eax
	test eax, eax
	jne .Ldd136
	mov rdi, qword ptr [rbx + 74136]
	mov rsi, r15
	call parse_hls_playlist_dd230
	test eax, eax
	jne .Ldd136
	cmp dword ptr [r15], 0
	je .Ldd154
.Ldd136:
	lea rdi, [rip + aHlsTheSoundPla]
	mov esi, r14d
	xor eax, eax
	mov qword ptr [rbp - 64], 0
	call log_tv_message_947f0
	jmp .Ldc003
.Ldd154:
	cmp dword ptr [r15 + 24], 0
	je .Ldd136
	mov qword ptr [rbp - 64], r15
	lock
	or dword ptr [rsp - 64], 0
	mov dword ptr [rbx + 74132], 1
	jmp .Ldc003
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size tv_fetch_thread, . - tv_fetch_thread
.endif

// Thread that runs the decoder on a TV stream.
.ifndef FROM_C_tv_decode_thread
	.section .text.tv_decode_thread,"ax",@progbits
	.globl tv_decode_thread
	.type tv_decode_thread,@function
tv_decode_thread:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 88
	mov rbx, rdi
	lea rdi, [rip + aDiagDecodeThre]
	xor eax, eax
	call log_tv_message_947f0
	lea rax, [rip + read_picture_stream_ring]
	lea rdi, [rip + is_stream_stop_requested]
	lea rcx, [rip + on_stream_format_known]
	mov qword ptr [rbp - 96], rbx
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 80], rdi
	mov qword ptr [rbp - 72], rcx
	lea rdi, [rip + get_free_video_frame_db780]
	lea rcx, [rip + commit_video_frame]
	lea rax, [rip + read_sound_stream_ring]
	mov qword ptr [rbp - 64], rdi
	mov qword ptr [rbp - 56], rcx
	lea rdi, [rip + get_free_audio_space]
	lea rcx, [rip + write_decoded_audio]
	mov qword ptr [rbp - 48], rdi
	mov qword ptr [rbp - 40], rcx
	vmovups xmmword ptr [rbp - 32], xmm0
	mov qword ptr [rbp - 16], rax
	lea rdi, [rbp - 96]
	mov esi, dword ptr [rbx + 48]
	mov edx, dword ptr [rbx + 52]
	.byte 0x67,0xe8,0x41,0x18,0x05,0x00
	mov dword ptr [rbx + 36], eax
	mov dword ptr [rbx + 24], 1
	xor eax, eax
	add rsp, 88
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
	int3
	int3
	int3
	.size tv_decode_thread, . - tv_decode_thread
.endif

// Parses an m3u8 playlist into variants, segments and keys.
.ifndef FROM_C_parse_hls_playlist_dd230
	.section .text.parse_hls_playlist_dd230,"ax",@progbits
	.globl parse_hls_playlist_dd230
	.type parse_hls_playlist_dd230,@function
parse_hls_playlist_dd230:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	vxorpd xmm0, xmm0, xmm0
	mov r14, rsi
	vmovupd ymmword ptr [rsi + 16], ymm0
	vmovupd ymmword ptr [rsi], ymm0
	mov dword ptr [rsi + 98352], 0
	cmp byte ptr [rdi], -17
	jne .Ldd278
	cmp byte ptr [rdi + 1], -69
	jne .Ldd278
	xor eax, eax
	cmp byte ptr [rdi + 2], -65
	sete al
	lea rax, [rax + 2*rax]
	jmp .Ldd27a
.Ldd278:
	xor eax, eax
.Ldd27a:
	lea r15, [rax + rdi - 1]
	nop
.Ldd280:
	movzx ebx, byte ptr [r15 + 1]
	inc r15
	lea eax, [rbx - 1]
	cmp al, 32
	jb .Ldd280
	lea rsi, [rip + aExtm3u]
	mov edx, 7
	mov rdi, r15
	vzeroupper
	call qword ptr [rip + strncmp_ptr]
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .Lddf8c
	vxorpd xmm0, xmm0, xmm0
	mov dword ptr [rbp - 85], 0
	mov qword ptr [rbp - 64], r14
	mov dword ptr [rbp - 88], 0
	vmovapd xmmword ptr [rbp - 208], xmm0
	test bl, bl
	je .Lddf8a
	mov rax, qword ptr [rbp - 64]
	lea r12, [rip + jpt_DD401]
	xor r13d, r13d
	xor edx, edx
	mov qword ptr [rbp - 144], 0
	mov qword ptr [rbp - 128], 0
	mov qword ptr [rbp - 112], 0
	mov dword ptr [rbp - 52], 0
	mov dword ptr [rbp - 80], 0
	mov qword ptr [rbp - 120], 0
	mov qword ptr [rbp - 136], 0
	mov qword ptr [rbp - 104], 0
	mov qword ptr [rbp - 96], 0
	lea rcx, [rax + 99384]
	lea rsi, [rax + 98360]
	add rax, 48
	mov qword ptr [rbp - 160], rcx
	mov qword ptr [rbp - 176], rsi
	mov qword ptr [rbp - 168], rax
	jmp .Ldd39e
.Ldd361:
	add r14, 8
	xor esi, esi
	mov rdi, r14
	call qword ptr [rip + strtod_ptr]
	vmovsd xmm1, qword ptr [rip + long_aee9c0]
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0x27,0x1b,0xa1,0x00
	vcvttsd2si rax, xmm0
	mov qword ptr [rbp - 136], rax
	nop dword ptr [rax]
.Ldd390:
	mov rdx, qword ptr [rbp - 48]
.Ldd394:
	cmp byte ptr [r15], 0
	je .Lddf8a
.Ldd39e:
	mov r14, r15
	mov rdi, r15
	lea r15, [rip + reject]
	mov qword ptr [rbp - 48], rdx
	mov rsi, r15
	call qword ptr [rip + strcspn_ptr]
	mov rbx, rax
	mov rsi, r15
	add rbx, r14
	mov rdi, rbx
	call qword ptr [rip + strspn_ptr]
	mov r15, rax
	add r15, rbx
.Ldd3d0:
	mov rax, rbx
	cmp rbx, r14
	jbe .Ldd3e2
	cmp byte ptr [rax - 1], 33
	lea rbx, [rax - 1]
	jb .Ldd3d0
.Ldd3e2:
	mov rbx, qword ptr [rip + strncmp_ptr]
	mov byte ptr [rax], 0
	.byte 0x0f,0x1f,0x40,0x00
.Ldd3f0:
	movzx eax, byte ptr [r14]
	cmp rax, 35
	ja .Ldd410
	movsxd rax, dword ptr [r12 + 4*rax]
	add rax, r12
	jmp rax
	inc r14
	jmp .Ldd3f0
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldd410:
	cmp dword ptr [rbp - 80], 0
	jne .Ldd661
	mov rdx, qword ptr [rbp - 64]
	mov dword ptr [rbp - 80], 0
	cmp dword ptr [rdx], 0
	jne .Ldd390
	mov eax, dword ptr [rdx + 40]
	cmp rax, 2047
	ja .Ldd7b9
	lea ecx, [rax + 1]
	mov rsi, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 104]
	lea rax, [rax + 2*rax]
	mov dword ptr [rbp - 80], 0
	mov dword ptr [rdx + 40], ecx
	mov rdx, qword ptr [rbp - 136]
	mov rcx, qword ptr [rbp - 168]
	shl rax, 4
	mov qword ptr [rbp - 136], 0
	mov qword ptr [rcx + rax], r14
	mov qword ptr [rcx + rax + 8], rsi
	mov qword ptr [rcx + rax + 16], rdi
	mov dword ptr [rcx + rax + 24], edx
	mov rdx, qword ptr [rbp - 120]
	mov qword ptr [rbp - 120], 0
	mov byte ptr [rcx + rax + 28], dl
	mov rdx, rsi
	mov rsi, qword ptr [rbp - 96]
	mov byte ptr [rcx + rax + 29], sil
	mov word ptr [rcx + rax + 46], 0
	vmovapd xmm0, xmmword ptr [rbp - 208]
	vmovupd xmmword ptr [rcx + rax + 30], xmm0
	jmp .Ldd394
	.byte 0x0f,0x1f,0x44,0x00,0x00
	mov edx, 18
	mov rdi, r14
	lea rsi, [rip + aExtXStreamInf]
	call rbx
	test eax, eax
	je .Ldd5d8
	mov edx, 13
	mov rdi, r14
	lea rsi, [rip + aExtXMedia]
	call rbx
	test eax, eax
	je .Ldd6d0
.Ldd4f2:
	mov rbx, qword ptr [rip + strncmp_ptr]
	mov edx, 8
	mov rdi, r14
	lea rsi, [rip + aExtinf]
	call rbx
	test eax, eax
	je .Ldd361
	mov edx, 22
	mov rdi, r14
	lea rsi, [rip + aExtXTargetdura]
	call rbx
	test eax, eax
	je .Ldd796
	mov edx, 22
	mov rdi, r14
	lea rsi, [rip + aExtXMediaSeque]
	call rbx
	test eax, eax
	je .Ldd89d
	mov edx, 20
	mov rdi, r14
	lea rsi, [rip + aExtXDiscontinu]
	call rbx
	test eax, eax
	jne .Ldd564
	cmp byte ptr [r14 + 20], 45
	jne .Lddbd7
.Ldd564:
	mov edx, 14
	mov rdi, r14
	lea rsi, [rip + aExtXEndlist]
	call rbx
	test eax, eax
	je .Ldd959
	mov edx, 11
	mov rdi, r14
	lea rsi, [rip + aExtXKey]
	call rbx
	test eax, eax
	je .Lddb69
	mov edx, 11
	mov rdi, r14
	lea rsi, [rip + aExtXMap]
	call rbx
	test eax, eax
	je .Lddbe9
	mov edx, 17
	mov rdi, r14
	lea rsi, [rip + aExtXByterange]
	call rbx
	test eax, eax
	jne .Ldd390
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + 16], 1
	jmp .Ldd390
.Ldd5d8:
	mov rax, qword ptr [rbp - 64]
	mov r13, qword ptr [rip + strstr_ptr]
	add r14, 18
	lea rbx, [rip + aBandwidth]
	mov dword ptr [rbp - 85], 0
	mov dword ptr [rbp - 88], 0
	mov rdi, r14
	mov rsi, rbx
	mov dword ptr [rax], 1
	call r13
	mov qword ptr [rbp - 144], 0
	jmp .Ldd637
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldd620:
	cmp byte ptr [rax + 9], 61
	je .Ldd7df
.Ldd62a:
	add rax, 9
	mov rsi, rbx
	mov rdi, rax
	call r13
.Ldd637:
	test rax, rax
	je .Ldd7fa
	cmp r14, rax
	je .Ldd620
	movzx ecx, byte ptr [rax - 1]
	cmp rcx, 58
	ja .Ldd62a
	movabs rdx, 288247972632723456
	bt rdx, rcx
	jb .Ldd620
	jmp .Ldd62a
.Ldd661:
	mov rdx, qword ptr [rbp - 64]
	mov dword ptr [rbp - 80], 0
	mov eax, dword ptr [rdx + 98352]
	cmp rax, 31
	ja .Ldd390
	lea ecx, [rax + 1]
	mov rsi, qword ptr [rbp - 176]
	shl rax, 5
	mov dword ptr [rdx + 98352], ecx
	mov rcx, qword ptr [rbp - 144]
	mov qword ptr [rsi + rax], r14
	mov qword ptr [rsi + rax + 8], r13
	mov dword ptr [rsi + rax + 16], ecx
	mov rcx, qword ptr [rbp - 128]
	mov word ptr [rsi + rax + 20], cx
	mov rcx, qword ptr [rbp - 112]
	mov word ptr [rsi + rax + 22], cx
	mov ecx, dword ptr [rbp - 52]
	mov byte ptr [rsi + rax + 24], cl
	mov ecx, dword ptr [rbp - 88]
	mov edx, dword ptr [rbp - 85]
	mov dword ptr [rsi + rax + 25], ecx
	mov dword ptr [rsi + rax + 28], edx
	jmp .Ldd390
.Ldd6d0:
	lea rdi, [r14 + 13]
	lea rsi, [rip + aType]
	mov qword ptr [rbp - 72], rdi
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Ldd4f2
	mov rbx, rax
	jmp .Ldd723
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldd700:
	cmp byte ptr [rax + 4], 61
	je .Ldd771
.Ldd706:
	add rax, 4
	lea rsi, [rip + aType]
	mov rdi, rax
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Ldd4f2
.Ldd723:
	lea rcx, [r14 + 13]
	cmp rcx, rax
	je .Ldd700
	movzx ecx, byte ptr [rax - 1]
	cmp rcx, 58
	ja .Ldd706
	movabs rdx, 288247972632723456
	bt rdx, rcx
	jb .Ldd700
	jmp .Ldd706
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldd750:
	cmp byte ptr [rbx + 4], 61
	je .Ldd8be
.Ldd75a:
	add rbx, 4
	lea rsi, [rip + aType]
	mov rdi, rbx
	call qword ptr [rip + strstr_ptr]
	mov rbx, rax
.Ldd771:
	lea rax, [r14 + 13]
	cmp rax, rbx
	je .Ldd750
	movzx eax, byte ptr [rbx - 1]
	cmp rax, 58
	ja .Ldd75a
	movabs rcx, 288247972632723456
	bt rcx, rax
	jb .Ldd750
	jmp .Ldd75a
.Ldd796:
	mov rax, qword ptr [rip + strtoul_ptr]
	add r14, 22
	xor esi, esi
	mov edx, 10
	mov rdi, r14
	call rax
	mov rcx, qword ptr [rbp - 64]
	mov dword ptr [rcx + 24], eax
	jmp .Ldd390
.Ldd7b9:
	mov dword ptr [rdx + 20], 1
	mov qword ptr [rbp - 136], 0
	mov qword ptr [rbp - 120], 0
	mov dword ptr [rbp - 80], 0
	jmp .Ldd390
.Ldd7df:
	add rax, 10
	xor esi, esi
	mov edx, 10
	mov rdi, rax
	call qword ptr [rip + strtoul_ptr]
	mov qword ptr [rbp - 144], rax
.Ldd7fa:
	mov rdi, r14
	jmp .Ldd80d
	nop
.Ldd800:
	cmp byte ptr [rax + 10], 61
	je .Ldd852
.Ldd806:
	add rax, 10
	mov rdi, rax
.Ldd80d:
	lea rsi, [rip + aResolution]
	call r13
	test rax, rax
	je .Ldd83d
	cmp r14, rax
	je .Ldd800
	movzx ecx, byte ptr [rax - 1]
	cmp rcx, 58
	ja .Ldd806
	movabs rdx, 288247972632723456
	bt rdx, rcx
	jb .Ldd800
	jmp .Ldd806
.Ldd83d:
	mov qword ptr [rbp - 112], 0
	mov qword ptr [rbp - 128], 0
	jmp .Ldd971
.Ldd852:
	mov rbx, qword ptr [rip + strtoul_ptr]
	add rax, 11
	lea rsi, [rbp - 184]
	mov edx, 10
	mov rdi, rax
	call rbx
	mov rdi, qword ptr [rbp - 184]
	mov qword ptr [rbp - 128], rax
	movzx eax, byte ptr [rdi]
	or eax, 32
	cmp eax, 120
	jne .Ldd969
	inc rdi
	xor esi, esi
	mov edx, 10
	call rbx
	mov qword ptr [rbp - 112], rax
	jmp .Ldd971
.Ldd89d:
	add r14, 22
	xor esi, esi
	mov edx, 10
	mov rdi, r14
	call qword ptr [rip + strtoull_ptr]
	mov rcx, qword ptr [rbp - 64]
	mov qword ptr [rcx + 32], rax
	jmp .Ldd390
.Ldd8be:
	add rbx, 5
	mov edx, 5
	lea rsi, [rip + aAudio]
	mov rdi, rbx
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	jne .Ldd4f2
	mov rax, qword ptr [rbp - 64]
	cmp dword ptr [rax + 98356], 15
	ja .Ldd4f2
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rip + aDefault_0]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	jne .Ldd937
	jmp .Lddd93
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Ldd910:
	cmp byte ptr [rax + 7], 61
	je .Lddd7d
.Ldd91a:
	add rax, 7
	lea rsi, [rip + aDefault_0]
	mov rdi, rax
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Lddd93
.Ldd937:
	cmp qword ptr [rbp - 72], rax
	je .Ldd910
	movzx ecx, byte ptr [rax - 1]
	cmp rcx, 58
	ja .Ldd91a
	movabs rdx, 288247972632723456
	bt rdx, rcx
	jb .Ldd910
	jmp .Ldd91a
.Ldd959:
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + 4], 1
	jmp .Ldd390
.Ldd969:
	mov qword ptr [rbp - 112], 0
.Ldd971:
	mov rdi, r14
	lea rsi, [rip + aCodecs]
	call r13
	test rax, rax
	jne .Ldd9b0
	jmp .Lddaba
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldd990:
	cmp byte ptr [rax + 6], 61
	je .Ldd9d1
.Ldd996:
	add rax, 6
	lea rsi, [rip + aCodecs]
	mov rdi, rax
	call r13
	test rax, rax
	je .Lddaba
.Ldd9b0:
	cmp r14, rax
	je .Ldd990
	movzx ecx, byte ptr [rax - 1]
	cmp rcx, 58
	ja .Ldd996
	movabs rdx, 288247972632723456
	bt rdx, rcx
	jb .Ldd990
	jmp .Ldd996
.Ldd9d1:
	cmp byte ptr [rax + 7], 34
	jne .Lddaba
	add rax, 8
	mov esi, 34
	mov rdi, rax
	mov rbx, rax
	call qword ptr [rip + strchr_ptr]
	mov rdx, rax
	mov al, 1
	mov dword ptr [rbp - 52], eax
	cmp rbx, rdx
	jae .Lddac1
	mov rcx, rbx
	mov al, 1
	mov qword ptr [rbp - 72], rdx
	mov dword ptr [rbp - 52], eax
	nop dword ptr [rax]
.Ldda10:
	cmp byte ptr [rcx], 32
	lea rcx, [rcx + 1]
	je .Ldda10
	mov r13, qword ptr [rip + strncasecmp_ptr]
	lea rbx, [rcx - 1]
	mov edx, 4
	lea rsi, [rip + aMp4a]
	mov qword ptr [rbp - 80], rcx
	mov rdi, rbx
	call r13
	test eax, eax
	je .Ldda8f
	mov edx, 4
	mov rdi, rbx
	lea rsi, [rip + aAc3]
	call r13
	test eax, eax
	je .Ldda8f
	mov edx, 4
	mov rdi, rbx
	lea rsi, [rip + aEc3]
	call r13
	test eax, eax
	je .Ldda8f
	mov edx, 4
	mov rdi, rbx
	lea rsi, [rip + aOpus]
	call r13
	mov ecx, dword ptr [rbp - 52]
	test eax, eax
	mov eax, 0
	movzx ecx, cl
	cmovne ecx, eax
	mov dword ptr [rbp - 52], ecx
.Ldda8f:
	mov rdi, rbx
	lea rsi, [rip + television_text_a9464a]
	call qword ptr [rip + strcspn_ptr]
	mov rdx, qword ptr [rbp - 72]
	test rdx, rdx
	je .Lddac1
	mov rcx, qword ptr [rbp - 80]
	add rcx, rax
	cmp rcx, rdx
	jb .Ldda10
	jmp .Lddac1
.Lddaba:
	mov dword ptr [rbp - 52], 0
.Lddac1:
	mov rdi, r14
	lea rsi, [rip + aAudio]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Lddb48
	mov r13, rax
	jmp .Lddb03
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lddae0:
	cmp byte ptr [r13 + 5], 61
	je .Lddb25
.Lddae7:
	add r13, 5
	lea rsi, [rip + aAudio]
	mov rdi, r13
	call qword ptr [rip + strstr_ptr]
	mov r13, rax
	test rax, rax
	je .Lddb48
.Lddb03:
	cmp r14, r13
	je .Lddae0
	movzx eax, byte ptr [r13 - 1]
	cmp rax, 58
	ja .Lddae7
	movabs rcx, 288247972632723456
	bt rcx, rax
	jb .Lddae0
	jmp .Lddae7
.Lddb25:
	cmp byte ptr [r13 + 6], 34
	jne .Lddb48
	add r13, 7
	mov esi, 34
	mov rdi, r13
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .Lddb48
	mov byte ptr [rax], 0
	jmp .Lddb4b
.Lddb48:
	xor r13d, r13d
.Lddb4b:
	mov rdx, qword ptr [rbp - 48]
	test r13, r13
	lea rax, [rip + byte_a816a4]
	mov dword ptr [rbp - 80], 1
	cmove r13, rax
	jmp .Ldd394
.Lddb69:
	add r14, 11
	lea rsi, [rip + aMethod]
	mov rdi, r14
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Lddbe2
	mov rbx, rax
	jmp .Lddbb6
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lddb90:
	cmp byte ptr [rbx + 6], 61
	je .Lddc68
.Lddb9a:
	add rbx, 6
	lea rsi, [rip + aMethod]
	mov rdi, rbx
	call qword ptr [rip + strstr_ptr]
	mov rbx, rax
	test rax, rax
	je .Lddbe2
.Lddbb6:
	cmp r14, rbx
	je .Lddb90
	movzx eax, byte ptr [rbx - 1]
	cmp rax, 58
	ja .Lddb9a
	movabs rcx, 288247972632723456
	bt rcx, rax
	jb .Lddb90
	jmp .Lddb9a
.Lddbd7:
	mov al, 1
	mov qword ptr [rbp - 120], rax
	jmp .Ldd390
.Lddbe2:
	xor ebx, ebx
	jmp .Lddc6c
.Lddbe9:
	mov rax, qword ptr [rbp - 64]
	add r14, 11
	lea rsi, [rip + aUri]
	mov rdi, r14
	mov dword ptr [rax + 12], 1
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Lddd76
	mov rdi, rax
	jmp .Lddc47
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lddc20:
	cmp byte ptr [rdi + 3], 61
	je .Lddd4e
.Lddc2a:
	add rdi, 3
	lea rsi, [rip + aUri]
	call qword ptr [rip + strstr_ptr]
	mov rdi, rax
	test rax, rax
	je .Lddd76
.Lddc47:
	cmp r14, rdi
	je .Lddc20
	movzx eax, byte ptr [rdi - 1]
	cmp rax, 58
	ja .Lddc2a
	movabs rcx, 288247972632723456
	bt rcx, rax
	jb .Lddc20
	jmp .Lddc2a
.Lddc68:
	add rbx, 7
.Lddc6c:
	mov rdi, r14
	jmp .Lddc8d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lddc80:
	cmp byte ptr [rax + 2], 61
	je .Lddcc9
.Lddc86:
	add rax, 2
	mov rdi, rax
.Lddc8d:
	lea rsi, [rip + aIv]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Lddcc0
	cmp r14, rax
	je .Lddc80
	movzx ecx, byte ptr [rax - 1]
	cmp rcx, 58
	ja .Lddc86
	movabs rdx, 288247972632723456
	bt rdx, rcx
	jb .Lddc80
	jmp .Lddc86
.Lddcc0:
	xor eax, eax
	test rbx, rbx
	jne .Lddcd2
	jmp .Lddd39
.Lddcc9:
	add rax, 3
	test rbx, rbx
	je .Lddd39
.Lddcd2:
	mov edx, 7
	mov rdi, rbx
	lea rsi, [rip + aAes128]
	mov qword ptr [rbp - 72], rax
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	jne .Lddcf9
	cmp byte ptr [rbx + 7], 45
	jne .Ldde6e
.Lddcf9:
	mov rax, qword ptr [rip + strncmp_ptr]
	mov edx, 4
	mov rdi, rbx
	lea rsi, [rip + aNone]
	call rax
	test eax, eax
	je .Lddd39
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [rbp - 96], 0
.Lddd21:
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rbp - 104], 0
	mov dword ptr [rax + 8], 1
	jmp .Ldd394
.Lddd39:
	mov qword ptr [rbp - 96], 0
	mov qword ptr [rbp - 104], 0
	jmp .Ldd390
.Lddd4e:
	cmp byte ptr [rdi + 4], 34
	jne .Lddd76
	add rdi, 5
	mov esi, 34
	mov rbx, rdi
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .Lddd76
	mov byte ptr [rax], 0
	mov rdx, rbx
	jmp .Ldd394
.Lddd76:
	xor edx, edx
	jmp .Ldd394
.Lddd7d:
	cmp byte ptr [rax + 8], 89
	jne .Lddd93
	cmp byte ptr [rax + 9], 69
	jne .Lddd93
	cmp byte ptr [rax + 10], 83
	sete r14b
	jmp .Lddd96
.Lddd93:
	xor r14d, r14d
.Lddd96:
	mov rdi, qword ptr [rbp - 72]
	jmp .Ldddad
	.byte 0x0f,0x1f,0x40,0x00
.Lddda0:
	cmp byte ptr [rax + 8], 61
	je .Lddde5
.Lddda6:
	add rax, 8
	mov rdi, rax
.Ldddad:
	lea rsi, [rip + aGroupId]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Ldd390
	cmp qword ptr [rbp - 72], rax
	je .Lddda0
	movzx ecx, byte ptr [rax - 1]
	cmp rcx, 58
	ja .Lddda6
	movabs rdx, 288247972632723456
	bt rdx, rcx
	jb .Lddda0
	jmp .Lddda6
.Lddde5:
	cmp byte ptr [rax + 9], 34
	jne .Ldd390
	add rax, 10
	mov esi, 34
	mov rdi, rax
	mov qword ptr [rbp - 152], rax
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .Ldd390
	mov rbx, qword ptr [rbp - 152]
	mov byte ptr [rax], 0
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	lea rbx, [rbx + rax + 1]
	mov rdi, rbx
	jmp .Ldde3b
.Ldde2e:
	cmp byte ptr [rax + 3], 61
	je .Lddeac
.Ldde34:
	add rax, 3
	mov rdi, rax
.Ldde3b:
	lea rsi, [rip + aUri]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Lddecc
	cmp rax, rbx
	je .Ldde2e
	movzx ecx, byte ptr [rax - 1]
	cmp rcx, 58
	ja .Ldde34
	movabs rdx, 288247972632723456
	bt rdx, rcx
	jb .Ldde2e
	jmp .Ldde34
.Ldde6e:
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rbp - 208]
	call parse_hls_key_iv
	test eax, eax
	mov rdi, r14
	lea rsi, [rip + aUri]
	sete al
	mov qword ptr [rbp - 96], rax
	call get_hls_attribute
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [rbp - 104], rax
	test rax, rax
	jne .Ldd394
	jmp .Lddd21
.Lddeac:
	cmp byte ptr [rax + 4], 34
	jne .Lddecc
	add rax, 5
	mov esi, 34
	mov rdi, rax
	mov rbx, rax
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	jne .Lddf3f
.Lddecc:
	mov rdi, qword ptr [rbp - 72]
	jmp .Lddedf
.Ldded2:
	cmp byte ptr [rax + 3], 61
	je .Lddf17
.Ldded8:
	add rax, 3
	mov rdi, rax
.Lddedf:
	lea rsi, [rip + aUri]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Ldd390
	cmp qword ptr [rbp - 72], rax
	je .Ldded2
	movzx ecx, byte ptr [rax - 1]
	cmp rcx, 58
	ja .Ldded8
	movabs rdx, 288247972632723456
	bt rdx, rcx
	jb .Ldded2
	jmp .Ldded8
.Lddf17:
	cmp byte ptr [rax + 4], 34
	jne .Ldd390
	add rax, 5
	mov esi, 34
	mov rdi, rax
	mov rbx, rax
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .Ldd390
.Lddf3f:
	mov rsi, qword ptr [rbp - 64]
	mov byte ptr [rax], 0
	mov rcx, qword ptr [rbp - 160]
	mov eax, dword ptr [rsi + 98356]
	lea edx, [rax + 1]
	mov dword ptr [rsi + 98356], edx
	lea rdx, [rax + 2*rax]
	mov rax, qword ptr [rbp - 152]
	mov qword ptr [rcx + 8*rdx], rax
	mov qword ptr [rcx + 8*rdx + 8], rbx
	mov byte ptr [rcx + 8*rdx + 16], r14b
	mov dword ptr [rcx + 8*rdx + 17], 0
	mov dword ptr [rcx + 8*rdx + 20], 0
	jmp .Ldd390
.Lddf8a:
	xor eax, eax
.Lddf8c:
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size parse_hls_playlist_dd230, . - parse_hls_playlist_dd230
.endif

// Downloads one address fully into a buffer, optionally decrypting it.
.ifndef FROM_C_fetch_url_to_buffer
	.section .text.fetch_url_to_buffer,"ax",@progbits
	.globl fetch_url_to_buffer
	.type fetch_url_to_buffer,@function
fetch_url_to_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 16760
	mov r12, rdi
	mov r13d, ecx
	mov r15, r8
	add rdi, 160
	lea rcx, [rbp - 104]
	mov rbx, r9
	lea r14, [r12 + 16]
	mov r8, r14
	call open_http_request_d8090
	test eax, eax
	je .Lddfe9
	mov ecx, dword ptr [rbp - 104]
	mov dword ptr [r12 + 40], ecx
	jmp .Lde34e
.Lddfe9:
	mov rsi, qword ptr [rbp + 16]
	mov dword ptr [rbp - 56], r13d
	mov qword ptr [rbp - 136], r15
	mov qword ptr [rbp - 144], r14
	mov qword ptr [rbp - 64], rbx
	test rsi, rsi
	je .Lde01a
	lea rdi, [rbp - 400]
	mov edx, 16
	.byte 0x67,0xe8,0x26,0xe6,0x08,0x00
.Lde01a:
	mov esi, dword ptr [rbp - 56]
	mov ecx, 74112
	mov edx, 74120
	test esi, esi
	setne al
	cmp esi, 1
	mov dword ptr [rbp - 52], eax
	mov eax, 73968
	cmove rcx, rax
	mov eax, 4194304
	mov qword ptr [rbp - 120], rcx
	mov ecx, 1048576
	cmove ecx, eax
	mov eax, 73976
	cmove rdx, rax
	mov eax, 73980
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 128], rdx
	mov edx, 74124
	cmove rdx, rax
	lea eax, [rcx - 1]
	mov ecx, esi
	xor r13d, r13d
	mov dword ptr [rbp - 76], eax
	xor eax, eax
	mov qword ptr [rbp - 88], rdx
.Lde07c:
	mov dword ptr [rbp - 48], eax
	mov eax, eax
	lea r14, [rbp + rax - 16800]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lde090:
	lea rax, [r12 + 160]
	cmp dword ptr [rax], 0
	js .Lde25c
	mov esi, r13d
	add rsi, qword ptr [rbp - 136]
	mov eax, 524287
	mov edi, dword ptr [r12 + 160]
	mov edx, 16384
	mov r15d, ecx
	sub eax, r13d
	test ecx, ecx
	cmovne eax, edx
	movsxd rdx, eax
	cmovne rsi, r14
	call qword ptr [rip + data_4df0b60]
	inc dword ptr [r12 + 168]
	mov ebx, eax
	mov dword ptr [r12 + 176], eax
	test eax, eax
	jle .Lde27f
	add dword ptr [r12 + 172], ebx
	add r13d, ebx
	mov ecx, r15d
	test r15d, r15d
	jne .Lde110
	cmp r13d, 524286
	jbe .Lde090
	jmp .Lde28a
.Lde110:
	mov eax, dword ptr [rbp - 48]
	mov edx, eax
	add edx, ebx
	cmp qword ptr [rbp + 16], 0
	je .Lde161
	mov eax, edx
	and eax, -16
	lea r15d, [rax - 16]
	test eax, eax
	cmove r15d, eax
	cmp eax, edx
	cmovne r15d, eax
	mov eax, edx
	test r15d, r15d
	je .Lde07c
	mov rsi, qword ptr [rbp + 24]
	mov r14, rdx
	mov ecx, r15d
	lea rdi, [rbp - 400]
	lea rdx, [rbp - 16800]
	.byte 0x67,0xe8,0x14,0xe5,0x08,0x00
	mov rdx, r14
	jmp .Lde171
.Lde161:
	mov eax, 0
	mov r15d, edx
	test edx, edx
	je .Lde07c
.Lde171:
	lea rax, [r12 + 16]
	cmp dword ptr [rax], 0
	jne .Lde44f
	mov rax, qword ptr [rbp - 120]
	mov dword ptr [rbp - 100], r15d
	mov r14d, r15d
	mov r15, qword ptr [rbp - 72]
	mov qword ptr [rbp - 48], r12
	mov qword ptr [rbp - 112], rdx
	mov rax, qword ptr [r12 + rax]
	lea r12, [rbp - 16800]
	mov qword ptr [rbp - 96], rax
	jmp .Lde1eb
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lde1b0:
	mov r15, qword ptr [rbp - 72]
	sub r15d, eax
	mov edi, eax
	mov rsi, r12
	cmp edx, r15d
	cmovb r15d, edx
	add rdi, qword ptr [rbp - 96]
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 48]
	add r12, r15
	sub r14d, r15d
	add dword ptr [rcx + rax], r15d
	mov r15, qword ptr [rbp - 72]
	test r14d, r14d
	je .Lde22b
.Lde1eb:
	mov rdx, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 48]
	mov eax, dword ptr [rsi + rdx]
	mov rcx, qword ptr [rbp - 128]
	mov ecx, dword ptr [rsi + rcx]
	sub ecx, eax
	mov eax, dword ptr [rsi + rdx]
	and eax, dword ptr [rbp - 76]
	add ecx, r15d
	cmp r14d, ecx
	mov edx, ecx
	cmovb edx, r14d
	cmp dword ptr [rsi + 16], 0
	jne .Lde293
	test ecx, ecx
	jne .Lde1b0
	mov edi, 5000
	call qword ptr [rip + usleep_ptr]
	test r14d, r14d
	jne .Lde1eb
.Lde22b:
	mov ecx, dword ptr [rbp - 100]
	mov rbx, qword ptr [rbp - 112]
	lea rdi, [rbp - 16800]
	mov eax, ecx
	sub ebx, ecx
	lea rsi, [rbp + rax - 16800]
	mov rdx, rbx
	call qword ptr [rip + memmove_ptr]
	mov ecx, dword ptr [rbp - 56]
	mov r12, qword ptr [rbp - 48]
	mov eax, ebx
	jmp .Lde07c
.Lde25c:
	inc dword ptr [r12 + 168]
	mov r14, qword ptr [rbp - 64]
	mov r15d, dword ptr [rbp - 52]
	mov dword ptr [r12 + 176], 4294967295
	mov ebx, 4294967295
	jmp .Lde2e5
.Lde27f:
	mov eax, dword ptr [rbp - 48]
	mov r15d, dword ptr [rbp - 52]
	mov edx, eax
	jmp .Lde29e
.Lde28a:
	xor r15d, r15d
.Lde28d:
	mov r14, qword ptr [rbp - 64]
	jmp .Lde2e5
.Lde293:
	mov rdx, qword ptr [rbp - 112]
	mov r12, qword ptr [rbp - 48]
	mov r15b, 1
.Lde29e:
	cmp qword ptr [rbp + 16], 0
	mov r14, qword ptr [rbp - 64]
	setne cl
	test ebx, ebx
	sete al
	and al, cl
	cmp al, 1
	jne .Lde2cf
	cmp edx, 16
	jne .Lde2cf
	lea rax, [r12 + 16]
	cmp dword ptr [rax], 0
	je .Lde360
	mov edx, 16
	mov al, 1
.Lde2cf:
	test al, al
	je .Lde2e5
	test edx, edx
	je .Lde2e5
	lea rax, [r12 + 16]
	mov eax, dword ptr [rax]
	cmp eax, 1
	sbb eax, eax
	or ebx, eax
.Lde2e5:
	lea rax, [r12 + 160]
	mov edi, dword ptr [rax]
	mov dword ptr [rax], 4294967295
	test edi, edi
	js .Lde30d
	call qword ptr [rip + data_4df0b70]
	mov edi, dword ptr [r12 + 164]
	call qword ptr [rip + http_delete_connection_v1003]
.Lde30d:
	test r15b, r15b
	jne .Lde320
	mov rcx, qword ptr [rbp - 136]
	mov eax, r13d
	mov byte ptr [rcx + rax], 0
.Lde320:
	test r14, r14
	je .Lde328
	mov dword ptr [r14], r13d
.Lde328:
	mov rcx, qword ptr [rbp - 144]
	mov eax, 4294967196
	cmp dword ptr [rcx], 0
	jne .Lde34e
	test ebx, ebx
	sets al
	test r13d, r13d
	sete cl
	or r15b, cl
	and r15b, al
	movzx eax, r15b
.Lde34e:
	add rsp, 16760
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lde360:
	mov rsi, qword ptr [rbp + 24]
	lea rdx, [rbp - 16800]
	lea rdi, [rbp - 400]
	mov ecx, 16
	mov qword ptr [rbp - 48], rdx
	.byte 0x67,0xe8,0xef,0xe2,0x08,0x00
	movzx eax, byte ptr [rbp - 16785]
	xor ebx, ebx
	lea ecx, [rax - 1]
	cmp cl, 15
	ja .Lde2e5
	cmp eax, 16
	je .Lde2e5
	mov rcx, qword ptr [rbp - 120]
	mov r14d, 16
	mov dword ptr [rbp - 52], r15d
	sub r14d, eax
	mov rcx, qword ptr [r12 + rcx]
	mov qword ptr [rbp - 96], rcx
	jmp .Lde405
.Lde3ba:
	mov r15, qword ptr [rbp - 72]
	sub r15d, eax
	mov dword ptr [rbp - 56], r14d
	mov r14, qword ptr [rbp - 48]
	mov edi, eax
	cmp edx, r15d
	cmovb r15d, edx
	add rdi, qword ptr [rbp - 96]
	mov rdx, r15
	mov rsi, r14
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rbp - 88]
	add r14, r15
	add dword ptr [r12 + rax], r15d
	mov qword ptr [rbp - 48], r14
	mov r14d, dword ptr [rbp - 56]
	sub r14d, r15d
	mov r15d, dword ptr [rbp - 52]
	test r14d, r14d
	je .Lde28d
.Lde405:
	mov rdx, qword ptr [rbp - 88]
	mov eax, dword ptr [r12 + rdx]
	mov rcx, qword ptr [rbp - 128]
	mov ecx, dword ptr [r12 + rcx]
	sub ecx, eax
	add ecx, dword ptr [rbp - 72]
	mov eax, dword ptr [r12 + rdx]
	and eax, dword ptr [rbp - 76]
	cmp r14d, ecx
	mov edx, ecx
	cmovb edx, r14d
	cmp dword ptr [r12 + 16], 0
	jne .Lde28d
	test ecx, ecx
	jne .Lde3ba
	mov edi, 5000
	call qword ptr [rip + usleep_ptr]
	test r14d, r14d
	jne .Lde405
	jmp .Lde28d
.Lde44f:
	mov r15b, 1
	jmp .Lde28d
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size fetch_url_to_buffer, . - fetch_url_to_buffer
.endif

// Downloads one media segment into the stream buffer, handling decryption and errors.
.ifndef FROM_C_stream_hls_segment
	.section .text.stream_hls_segment,"ax",@progbits
	.globl stream_hls_segment
	.type stream_hls_segment,@function
stream_hls_segment:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 16504
	mov rbx, qword ptr [r8]
	mov dword ptr [rbp - 44], ecx
	mov qword ptr [rbp - 104], rdx
	mov qword ptr [rbp - 128], r8
	mov qword ptr [rbp - 96], 0
	mov qword ptr [rbp - 136], r9
	cmp rbx, r9
	jae .Lde948
	mov rax, qword ptr [rsi + 32]
	mov ecx, dword ptr [rsi + 40]
	add rcx, rax
	cmp rbx, rcx
	jae .Lde948
	mov ecx, dword ptr [rbp - 44]
	mov r15, rdi
	lea r13, [rdi + 65760]
	mov qword ptr [rbp - 96], 0
	mov qword ptr [rbp - 120], rsi
	shl rcx, 13
	lea rcx, [rdi + rcx + 90536]
	mov qword ptr [rbp - 88], rcx
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lde4e0:
	lea rcx, [r15 + 16]
	cmp dword ptr [rcx], 0
	jne .Lde948
	mov rcx, rbx
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 48], 0
	sub rcx, rax
	vmovaps xmmword ptr [rbp - 80], xmm0
	lea rax, [rcx + 2*rcx]
	lea rcx, [rsi + 48]
	shl rax, 4
	mov rsi, qword ptr [rcx + rax + 8]
	lea r12, [rcx + rax]
	test rsi, rsi
	je .Lde52d
	mov rdi, qword ptr [rbp - 104]
	mov rdx, r13
	call resolve_redirect_url
	test eax, eax
	je .Lde580
.Lde52d:
	mov rsi, qword ptr [r12 + 16]
	test rsi, rsi
	je .Lde6b0
	mov rdi, qword ptr [rbp - 104]
	lea rdx, [rbp - 8352]
	call resolve_redirect_url
	mov r14d, 4
	test eax, eax
	je .Lde600
.Lde559:
	cmp byte ptr [r12 + 29], 0
	je .Lde660
	vmovups xmm0, xmmword ptr [r12 + 30]
	vmovaps xmmword ptr [rbp - 80], xmm0
	test r14d, r14d
	jne .Lde765
	jmp .Lde6b0
	nop
.Lde580:
	mov rsi, qword ptr [rbp - 88]
	mov rdi, r13
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lde52d
	mov rdi, qword ptr [rbp - 88]
	mov esi, 8192
	lea rdx, [rip + aS]
	mov rcx, r13
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	sub rsp, 16
	vxorps xmm0, xmm0, xmm0
	mov rdi, r15
	mov rsi, r13
	mov rdx, r13
	xor r8d, r8d
	lea r9, [rbp - 48]
	vmovups xmmword ptr [rsp], xmm0
	mov ecx, dword ptr [rbp - 44]
	call fetch_url_to_buffer
	add rsp, 16
	test eax, eax
	je .Lde52d
	mov rcx, qword ptr [rbp - 88]
	mov r14d, eax
	mov byte ptr [rcx], 0
	test r14d, r14d
	jne .Lde765
	jmp .Lde6b0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lde600:
	lea r14, [rbp - 8352]
	lea rsi, [r15 + 115112]
	mov rdi, r14
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lde7df
	lea rdi, [r15 + 160]
	mov rsi, r14
	lea rdx, [rbp - 16544]
	lea rcx, [rbp - 108]
	lea r8, [r15 + 16]
	call open_http_request_d8090
	test eax, eax
	je .Lde7e7
	mov ecx, dword ptr [rbp - 108]
	mov r14d, eax
	mov dword ptr [r15 + 40], ecx
	jmp .Lde559
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lde660:
	mov rax, rbx
	mov qword ptr [rbp - 80], 0
	shr rax, 56
	mov byte ptr [rbp - 72], al
	mov rax, rbx
	shr rax, 48
	mov byte ptr [rbp - 71], al
	mov rax, rbx
	shr rax, 40
	mov byte ptr [rbp - 70], al
	mov rax, rbx
	shr rax, 32
	mov byte ptr [rbp - 69], al
	mov eax, ebx
	shr eax, 24
	mov byte ptr [rbp - 68], al
	mov eax, ebx
	shr eax, 16
	mov byte ptr [rbp - 67], al
	mov byte ptr [rbp - 66], bh
	mov byte ptr [rbp - 65], bl
	test r14d, r14d
	jne .Lde765
	nop
.Lde6b0:
	mov rsi, qword ptr [r12]
	mov rdi, qword ptr [rbp - 104]
	mov rdx, r13
	mov r14, r13
	call resolve_redirect_url
	test eax, eax
	jne .Lde93b
	vmovaps xmm0, xmmword ptr [rbp - 80]
	lea rcx, [r15 + 123304]
	lea r10, [rbp - 80]
	mov rdi, r15
	mov rsi, r14
	mov rdx, r14
	lea r9, [rbp - 48]
	vmovaps xmmword ptr [rbp - 160], xmm0
	mov rax, qword ptr [r12 + 16]
	test rax, rax
	cmovne rax, rcx
	mov ecx, dword ptr [rbp - 44]
	xor r8d, r8d
	push r10
	push rax
	call fetch_url_to_buffer
	add rsp, 16
	mov r14d, eax
	mov eax, dword ptr [r15 + 16]
	test r14d, r14d
	je .Lde790
	or eax, dword ptr [rbp - 48]
	jne .Lde765
	vmovaps xmm0, xmmword ptr [rbp - 160]
	lea rcx, [r15 + 123304]
	lea r10, [rbp - 80]
	mov rdi, r15
	mov rdx, r13
	mov rsi, r13
	lea r9, [rbp - 48]
	vmovaps xmmword ptr [rbp - 80], xmm0
	mov rax, qword ptr [r12 + 16]
	test rax, rax
	cmovne rax, rcx
	mov ecx, dword ptr [rbp - 44]
	xor r8d, r8d
	push r10
	push rax
	call fetch_url_to_buffer
	add rsp, 16
	mov r14d, eax
.Lde765:
	lea rax, [r15 + 16]
	cmp dword ptr [rax], 0
	jne .Lde936
	test r14d, r14d
	je .Lde798
	mov rdx, qword ptr [rbp + 16]
	mov eax, dword ptr [rdx]
	lea ecx, [rax + 1]
	mov dword ptr [rdx], ecx
	cmp eax, 1
	jle .Lde7a2
	jmp .Lde941
	.byte 0x0f,0x1f,0x40,0x00
.Lde790:
	test eax, eax
	jne .Lde936
.Lde798:
	mov rax, qword ptr [rbp + 16]
	mov dword ptr [rax], 0
.Lde7a2:
	mov rax, qword ptr [rbp - 128]
	mov rcx, qword ptr [rbp + 24]
	inc rbx
	mov qword ptr [rax], rbx
	mov dword ptr [rcx], 1
	cmp rbx, qword ptr [rbp - 136]
	jae .Lde948
	mov rsi, qword ptr [rbp - 120]
	mov rax, qword ptr [rsi + 32]
	mov ecx, dword ptr [rsi + 40]
	add rcx, rax
	cmp rbx, rcx
	jb .Lde4e0
	jmp .Lde948
.Lde7df:
	xor r14d, r14d
	jmp .Lde559
.Lde7e7:
	xor r14d, r14d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lde7f0:
	lea rax, [r15 + 160]
	cmp dword ptr [rax], 0
	js .Lde89a
	mov edi, dword ptr [r15 + 160]
	mov edx, 16
	mov esi, r14d
	lea rax, [r15 + 123304]
	sub edx, r14d
	add rsi, rax
	call qword ptr [rip + data_4df0b60]
	mov ecx, dword ptr [r15 + 168]
	lea edx, [rcx + 1]
	mov dword ptr [r15 + 168], edx
	mov dword ptr [r15 + 176], eax
	test eax, eax
	jle .Lde8ac
	add dword ptr [r15 + 172], eax
	add r14d, eax
	cmp r14d, 16
	jl .Lde7f0
	mov dl, 1
	jne .Lde8ae
	lea rax, [r15 + 160]
	cmp dword ptr [rax], 0
	js .Lde912
	mov edi, dword ptr [r15 + 160]
	mov edx, 1
	lea rsi, [rbp - 49]
	call qword ptr [rip + data_4df0b60]
	inc dword ptr [r15 + 168]
	mov dword ptr [r15 + 176], eax
	test eax, eax
	jle .Lde92c
	add dword ptr [r15 + 172], eax
	jmp .Lde927
.Lde89a:
	inc dword ptr [r15 + 168]
	mov dword ptr [r15 + 176], 4294967295
.Lde8ac:
	mov dl, 1
.Lde8ae:
	lea rax, [r15 + 160]
	mov edi, dword ptr [rax]
	mov dword ptr [rax], 4294967295
	test edi, edi
	js .Lde8da
	mov r14d, edx
	call qword ptr [rip + data_4df0b70]
	mov edi, dword ptr [r15 + 164]
	call qword ptr [rip + http_delete_connection_v1003]
	mov edx, r14d
.Lde8da:
	mov r14d, 4
	test dl, dl
	jne .Lde559
	mov esi, 8192
	lea rdi, [r15 + 115112]
	lea rdx, [rip + aS]
	lea rcx, [rbp - 8352]
	xor eax, eax
	xor r14d, r14d
	call qword ptr [rip + snprintf_ptr]
	jmp .Lde559
.Lde912:
	add ecx, 2
	mov dword ptr [r15 + 168], ecx
	mov dword ptr [r15 + 176], 4294967295
.Lde927:
	mov eax, 4294967295
.Lde92c:
	test eax, eax
	setne dl
	jmp .Lde8ae
.Lde936:
	xor r14d, r14d
	jmp .Lde941
.Lde93b:
	mov r14d, 4
.Lde941:
	mov eax, r14d
	mov qword ptr [rbp - 96], rax
.Lde948:
	mov rax, qword ptr [rbp - 96]
	add rsp, 16504
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size stream_hls_segment, . - stream_hls_segment
.endif

// Fetches and parses a playlist with a few retries and a fallback address.
.ifndef FROM_C_load_hls_playlist
	.section .text.load_hls_playlist,"ax",@progbits
	.globl load_hls_playlist
	.type load_hls_playlist,@function
load_hls_playlist:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r12, qword ptr [rip + usleep_ptr]
	mov rax, rsi
	mov r15, rdi
	xor r13d, r13d
	mov ebx, 4294967196
	mov qword ptr [rbp - 48], r9
	mov qword ptr [rbp - 72], r8
	mov qword ptr [rbp - 80], rcx
	mov qword ptr [rbp - 64], rdx
	mov qword ptr [rbp - 56], rsi
	jmp .Lde9b6
	.byte 0x0f,0x1f,0x40,0x00
.Lde9a0:
	inc r13d
	cmp dword ptr [r15 + 16], 0
	mov rdx, qword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 56]
	jne .Ldea4e
.Lde9b6:
	vxorps xmm0, xmm0, xmm0
	mov rsi, qword ptr [rbp - 80]
	test r13b, 1
	mov rdi, r15
	vmovups xmmword ptr [rsp], xmm0
	mov r8, qword ptr [rbp - 72]
	cmove rsi, rax
	xor ecx, ecx
	xor r9d, r9d
	call fetch_url_to_buffer
	mov r14d, eax
	test eax, eax
	jne .Ldea00
	mov rdi, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 48]
	call parse_hls_playlist_dd230
	test eax, eax
	jne .Ldea00
	mov rax, qword ptr [rbp - 48]
	cmp dword ptr [rax], 0
	je .Ldea5f
	nop dword ptr [rax]
.Ldea00:
	cmp dword ptr [r15 + 16], 0
	jne .Ldea4e
	cmp r13d, 4
	je .Ldea42
	mov r14d, 1010
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldea20:
	cmp dword ptr [r15 + 16], 0
	jne .Lde9a0
	mov edi, 10000
	call r12
	add r14d, -10
	cmp r14d, 10
	ja .Ldea20
	jmp .Lde9a0
.Ldea42:
	test r14d, r14d
	mov ebx, 4
	cmovne ebx, r14d
.Ldea4e:
	mov eax, ebx
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ldea5f:
	mov rcx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	cmp rdi, rcx
	je .Ldea84
	lea rdx, [rip + aS]
	mov esi, 8192
	xor eax, eax
	xor ebx, ebx
	call qword ptr [rip + snprintf_ptr]
	jmp .Ldea4e
.Ldea84:
	xor ebx, ebx
	jmp .Ldea4e
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size load_hls_playlist, . - load_hls_playlist
.endif

// Returns the quoted value of a named attribute in a playlist line.
.ifndef FROM_C_get_hls_attribute
	.section .text.get_hls_attribute,"ax",@progbits
	.globl get_hls_attribute
	.type get_hls_attribute,@function
get_hls_attribute:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rdi
	mov rdi, rsi
	mov rbx, rsi
	call qword ptr [rip + strlen_ptr]
	mov rdi, r15
	mov rsi, rbx
	mov r14, rax
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Ldeb3c
	mov r12, qword ptr [rip + strstr_ptr]
	movabs r13, 288247972632723456
	jmp .Ldeaf8
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldeae0:
	cmp byte ptr [rax + r14], 61
	je .Ldeb0f
.Ldeae7:
	add rax, r14
	mov rsi, rbx
	mov rdi, rax
	call r12
	test rax, rax
	je .Ldeb3c
.Ldeaf8:
	cmp rax, r15
	je .Ldeae0
	movzx ecx, byte ptr [rax - 1]
	cmp rcx, 58
	ja .Ldeae7
	bt r13, rcx
	jb .Ldeae0
	jmp .Ldeae7
.Ldeb0f:
	cmp byte ptr [rax + r14 + 1], 34
	jne .Ldeb3c
	add rax, r14
	mov esi, 34
	add rax, 2
	mov rdi, rax
	mov rbx, rax
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .Ldeb3c
	mov byte ptr [rax], 0
	mov rax, rbx
	jmp .Ldeb3e
.Ldeb3c:
	xor eax, eax
.Ldeb3e:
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
	.size get_hls_attribute, . - get_hls_attribute
.endif

// Converts a 0x hexadecimal string into 16 bytes.
.ifndef FROM_C_parse_hls_key_iv
	.section .text.parse_hls_key_iv,"ax",@progbits
	.globl parse_hls_key_iv
	.type parse_hls_key_iv,@function
parse_hls_key_iv:
	mov eax, 4294967295
	test rdi, rdi
	je .Ldec0c
	cmp byte ptr [rdi], 48
	jne .Ldec0c
	movzx ecx, byte ptr [rdi + 1]
	and cl, -33
	cmp cl, 88
	jne .Ldec0c
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rsi
	mov rbx, rdi
	add rdi, 2
	lea rsi, [rip + a0123456789abcd_2]
	call qword ptr [rip + strspn_ptr]
	mov rdx, rax
	mov eax, 4294967295
	lea rcx, [rdx - 33]
	cmp rcx, -32
	jb .Ldec08
	vxorps xmm0, xmm0, xmm0
	mov rsi, r14
	xor eax, eax
	xor edi, edi
	xor r8d, r8d
	mov r9, rbx
	vmovups xmmword ptr [r14], xmm0
	nop dword ptr [rax]
.Ldebc0:
	movzx ecx, byte ptr [r9 + rdx + 1]
	mov rbx, r8
	mov r11d, ecx
	lea r10d, [rcx - 48]
	or r11b, 32
	add r11b, -87
	cmp cl, 58
	movzx ecx, r10b
	movzx r10d, r11b
	mov r11, rsi
	cmovl r10d, ecx
	mov ecx, edi
	shr rbx
	inc r8
	add dil, 4
	and cl, 4
	sub r11, rbx
	shl r10b, cl
	or byte ptr [r11 + 15], r10b
	dec rdx
	jne .Ldebc0
.Ldec08:
	pop rbx
	pop r14
	pop rbp
.Ldec0c:
	ret
	int3
	int3
	int3
	.size parse_hls_key_iv, . - parse_hls_key_iv
.endif
