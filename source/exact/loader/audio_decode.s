// The exact code of loader/audio_decode.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Thread that plays the MP3 files of the music folder as a radio station.
.ifndef FROM_C_folder_station_thread
	.section .text.folder_station_thread,"ax",@progbits
	.globl folder_station_thread
	.type folder_station_thread,@function
folder_station_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 864
	mov eax, dword ptr [rip + is_media_helper_stopping]
	xor r15d, r15d
	test eax, eax
	je .Lf1611
	xor ebx, ebx
.Lf15f7:
	mov rdi, rbx
	call qword ptr [rip + free_ptr]
	xor eax, eax
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf1611:
	vpbroadcastd xmm0, dword ptr [rip + audio_decode_int_aee138]
	vpbroadcastd xmm3, dword ptr [rip + audio_decode_int_aede64]
	vpbroadcastd ymm2, dword ptr [rip + audio_decode_int_aee138]
	vpbroadcastd ymm1, dword ptr [rip + audio_decode_int_aede64]
	mov r13, qword ptr [rip + pthread_mutex_lock_ptr]
	mov r14, qword ptr [rip + pthread_mutex_unlock_ptr]
	lea r12, [rip + media_audio_lock]
	xor edx, edx
	xor ecx, ecx
	vmovdqa xmmword ptr [rsp + 80], xmm0
	vmovdqa xmmword ptr [rsp + 64], xmm3
	vmovdqa ymmword ptr [rsp + 320], ymm2
	vmovdqa ymmword ptr [rsp + 288], ymm1
	jmp .Lf169d
	.byte 0x66,0x90
.Lf1670:
	mov rdi, r12
	call r13
	mov rdi, r12
	mov byte ptr [rip + station_stream_format], 0
	call r14
.Lf1683:
	mov rbx, qword ptr [rsp + 32]
	mov ecx, dword ptr [rsp + 28]
.Lf168c:
	mov eax, dword ptr [rip + is_media_helper_stopping]
	mov rdx, rbx
	test eax, eax
	jne .Lf15f7
.Lf169d:
	mov qword ptr [rsp + 32], rdx
	xor eax, eax
	mov rdi, r12
	xchg dword ptr [rip + pending_station_command], eax
	cmp eax, 6
	cmove ecx, r15d
	mov dword ptr [rsp + 28], ecx
	vzeroupper
	call r13
	vmovdqu ymm0, ymmword ptr [rip + station_stream_format]
	vmovdqu ymm1, ymmword ptr [rip + audio_decode_block_53ffc80]
	mov rdi, r12
	vmovdqu ymmword ptr [rsp + 96], ymm0
	vmovdqu ymmword ptr [rsp + 128], ymm1
	vzeroupper
	call r14
	cmp byte ptr [rsp + 96], 0
	lea rdx, [rip + aDataLeonidaMus]
	lea rax, [rip + aDataLeonidaMus_0]
	mov esi, 160
	lea rdi, [rsp + 368]
	lea rcx, [rsp + 96]
	cmove rdx, rax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov eax, dword ptr [rip + is_airplay_streaming]
	test eax, eax
	je .Lf1840
.Lf1725:
	xor eax, eax
	xchg dword ptr [rip + has_music_skip_request], eax
	test eax, eax
	je .Lf173f
	mov eax, dword ptr [rip + is_airplay_streaming]
	test eax, eax
	je .Lf1a20
.Lf173f:
	cmp byte ptr [rsp + 96], 0
	je .Lf1754
.Lf1746:
	mov eax, dword ptr [rip + is_airplay_streaming]
	test eax, eax
	je .Lf1670
.Lf1754:
	mov eax, dword ptr [rip + is_media_helper_stopping]
	test eax, eax
	jne .Lf1683
	mov rbx, qword ptr [rip + usleep_ptr]
	mov edi, 100000
	call rbx
	mov eax, dword ptr [rip + is_media_helper_stopping]
	test eax, eax
	jne .Lf1683
	mov edi, 100000
	call rbx
	mov eax, dword ptr [rip + is_media_helper_stopping]
	test eax, eax
	jne .Lf1683
	mov edi, 100000
	call rbx
	mov eax, dword ptr [rip + is_media_helper_stopping]
	test eax, eax
	jne .Lf1683
	mov edi, 100000
	call rbx
	mov eax, dword ptr [rip + is_media_helper_stopping]
	test eax, eax
	jne .Lf1683
	mov edi, 100000
	call rbx
	mov eax, dword ptr [rip + is_media_helper_stopping]
	test eax, eax
	jne .Lf1683
	mov edi, 100000
	call rbx
	mov eax, dword ptr [rip + is_media_helper_stopping]
	test eax, eax
	jne .Lf1683
	mov edi, 100000
	call rbx
	mov eax, dword ptr [rip + is_media_helper_stopping]
	test eax, eax
	jne .Lf1683
	mov edi, 100000
	call rbx
	mov eax, dword ptr [rip + is_media_helper_stopping]
	test eax, eax
	jne .Lf1683
	mov edi, 100000
	call rbx
	mov eax, dword ptr [rip + is_media_helper_stopping]
	test eax, eax
	jne .Lf1683
	mov edi, 100000
	call rbx
	jmp .Lf1683
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf1840:
	lea rdi, [rsp + 368]
	call qword ptr [rip + opendir_ptr]
	test rax, rax
	je .Lf1725
	mov rdi, rax
	mov rbx, rax
	call qword ptr [rip + readdir_ptr]
	test rax, rax
	je .Lf1c01
	lea rcx, [rip + audio_decode_data_53e2190]
	mov r14, rax
	xor r13d, r13d
	mov qword ptr [rsp + 48], rcx
.Lf187e:
	mov eax, r13d
	mov qword ptr [rsp + 40], rax
	jmp .Lf18a5
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf1890:
	mov rdi, rbx
	call qword ptr [rip + readdir_ptr]
	mov r14, rax
	test rax, rax
	je .Lf1ab1
.Lf18a5:
	cmp byte ptr [r14 + 6], 4
	je .Lf1890
	lea r15, [r14 + 8]
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	cmp rax, 5
	jb .Lf1890
	lea rdi, [r15 + rax - 4]
	lea rsi, [rip + aMp3]
	mov r12, rax
	.byte 0x67,0xe8,0x2c,0x21,0xf8,0xff
	test eax, eax
	movzx eax, byte ptr [r15]
	setne cl
	cmp al, 46
	sete dl
	cmp r12, 127
	seta sil
	or sil, dl
	or sil, cl
	jne .Lf1890
	test al, al
	je .Lf192d
	add r14, 9
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lf1900:
	cmp al, 32
	jb .Lf1890
	movsx esi, al
	mov edx, 10
	lea rdi, [rip + text_aafbc2]
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	jne .Lf1890
	movzx eax, byte ptr [r14]
	inc r14
	test al, al
	jne .Lf1900
.Lf192d:
	cmp dword ptr [rsp + 40], 0
	je .Lf19a0
	mov r14, qword ptr [rsp + 48]
	mov r12, r13
	.byte 0x0f,0x1f,0x40,0x00
.Lf1940:
	mov rdi, r14
	mov rsi, r15
	vzeroupper
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	jle .Lf1990
	vmovdqu ymm0, ymmword ptr [r14]
	vmovdqu ymm1, ymmword ptr [r14 + 32]
	vmovdqu ymm2, ymmword ptr [r14 + 64]
	vmovdqu ymm3, ymmword ptr [r14 + 96]
	lea rax, [r14 + 128]
	add r14, -128
	dec r12
	vmovdqu ymmword ptr [rax + 96], ymm3
	vmovdqu ymmword ptr [rax + 64], ymm2
	vmovdqu ymmword ptr [rax + 32], ymm1
	vmovdqu ymmword ptr [rax], ymm0
	jne .Lf1940
	xor r12d, r12d
.Lf1990:
	movsxd rdi, r12d
	jmp .Lf19a2
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf19a0:
	xor edi, edi
.Lf19a2:
	shl rdi, 7
	lea rax, [rip + station_file_names]
	mov esi, 128
	lea rdx, [rip + aS]
	mov rcx, r15
	inc r13
	add rdi, rax
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	call qword ptr [rip + readdir_ptr]
	test rax, rax
	je .Lf19f2
	sub qword ptr [rsp + 48], -128
	cmp dword ptr [rsp + 40], 255
	mov r14, rax
	jb .Lf187e
.Lf19f2:
	mov rdi, rbx
	call qword ptr [rip + closedir_ptr]
	mov qword ptr [rsp + 40], r13
	mov r13, qword ptr [rip + pthread_mutex_lock_ptr]
	xor r15d, r15d
	lea r12, [rip + media_audio_lock]
	jmp .Lf1ae0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf1a20:
	mov rdi, r12
	call r13
	vpxor xmm0, xmm0, xmm0
	mov rdi, r12
	vmovdqu ymmword ptr [rip + media_track_text_k], ymm0
	vmovdqu ymmword ptr [rip + media_track_title], ymm0
	vmovdqu ymmword ptr [rip + media_track_text_a], ymm0
	vmovdqu ymmword ptr [rip + media_track_text_b], ymm0
	vmovdqu ymmword ptr [rip + media_track_text_c], ymm0
	vmovdqu ymmword ptr [rip + media_track_artist], ymm0
	vmovdqu ymmword ptr [rip + media_track_text_e], ymm0
	vmovdqu ymmword ptr [rip + media_track_text_f], ymm0
	vmovdqu ymmword ptr [rip + media_track_text_g], ymm0
	vmovdqu ymmword ptr [rip + airplay_sender_name], ymm0
	vmovdqu ymmword ptr [rip + media_track_text_i], ymm0
	vmovdqu ymmword ptr [rip + media_track_text_j], ymm0
	vmovdqu ymmword ptr [rip + data_53b0194], ymm0
	inc dword ptr [rip + media_track_change_count]
	vzeroupper
	call r14
	cmp byte ptr [rsp + 96], 0
	jne .Lf1746
	jmp .Lf1754
.Lf1ab1:
	mov rdi, rbx
	call qword ptr [rip + closedir_ptr]
	cmp dword ptr [rsp + 40], 0
	mov r13, qword ptr [rip + pthread_mutex_lock_ptr]
	mov r14, qword ptr [rip + pthread_mutex_unlock_ptr]
	mov r15d, 0
	lea r12, [rip + media_audio_lock]
	je .Lf1725
.Lf1ae0:
	mov eax, 1
	xchg dword ptr [rip + has_music_skip_request], eax
	test eax, eax
	jne .Lf1b17
	cmp byte ptr [rsp + 96], 0
	lea rsi, [rsp + 96]
	lea rax, [rip + aMusic]
	lea rdi, [rip + aMusicStationSD]
	mov rdx, qword ptr [rsp + 40]
	cmove rsi, rax
	xor eax, eax
	call write_airplay_logf
.Lf1b17:
	mov eax, dword ptr [rsp + 28]
	mov rcx, qword ptr [rsp + 40]
	lea rbx, [rsp + 528]
	mov esi, 300
	mov rdi, rbx
	cdq
	idiv ecx
	lea eax, [rdx + rcx]
	cdq
	idiv ecx
	lea rax, [rip + station_file_names]
	lea rcx, [rsp + 368]
	movsxd r8, edx
	mov dword ptr [rsp + 28], edx
	lea rdx, [rip + aSS]
	shl r8, 7
	add r8, rax
	xor eax, eax
	mov qword ptr [rsp + 48], r8
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .Lf1bc7
	mov rdi, rax
	xor esi, esi
	mov edx, 2
	mov r14, rax
	call qword ptr [rip + fseek_ptr]
	test eax, eax
	jne .Lf1bbe
	mov rdi, r14
	call qword ptr [rip + ftell_ptr]
	mov rbx, rax
	dec rax
	cmp rax, 67108863
	ja .Lf1bbe
	mov rdi, r14
	xor esi, esi
	xor edx, edx
	call qword ptr [rip + fseek_ptr]
	test eax, eax
	je .Lf1c16
.Lf1bbe:
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
.Lf1bc7:
	lea rdi, [rip + aMusicSNotReada]
	lea rsi, [rsp + 528]
	xor eax, eax
	call write_airplay_logf
	mov ebx, dword ptr [rsp + 28]
	mov edi, 1
	inc ebx
	call qword ptr [rip + sleep_ptr]
	mov ecx, ebx
	mov rbx, qword ptr [rsp + 32]
	mov r14, qword ptr [rip + pthread_mutex_unlock_ptr]
	jmp .Lf168c
.Lf1c01:
	mov rdi, rbx
	call qword ptr [rip + closedir_ptr]
	mov r14, qword ptr [rip + pthread_mutex_unlock_ptr]
	jmp .Lf1725
.Lf1c16:
	mov rdi, qword ptr [rsp + 32]
	lea rsi, [rbx + 8]
	call qword ptr [rip + realloc_ptr]
	test rax, rax
	je .Lf1bbe
	mov rcx, rbx
	mov esi, 1
	mov rdi, rax
	mov rbx, rax
	mov qword ptr [rsp + 32], rcx
	mov rcx, r14
	mov rdx, qword ptr [rsp + 32]
	call qword ptr [rip + fread_ptr]
	mov rcx, qword ptr [rsp + 32]
	cmp rax, rcx
	jne .Lf1d1a
	mov rdi, r14
	mov r14, rcx
	call qword ptr [rip + fclose_ptr]
	mov rsi, r14
	cmp r14, 11
	jb .Lf1c86
	movzx eax, word ptr [rbx]
	movzx ecx, byte ptr [rbx + 2]
	xor eax, 17481
	xor ecx, 51
	or cx, ax
	je .Lf1df8
.Lf1c86:
	xor r14d, r14d
.Lf1c89:
	cmp r14, rsi
	mov r13, rsi
	mov qword ptr [rbx + rsi], 0
	cmovae r14, r15
	lea r15, [rip + mp3_stream_state]
	mov rdi, r15
	.byte 0x67,0xe8,0x35,0x87,0x04,0x00
	lea rdi, [rip + mp3_frame_state]
	.byte 0x67,0xe8,0xe8,0xfb,0x03,0x00
	lea rdi, [rip + mp3_synth_state]
	.byte 0x67,0xe8,0x6b,0x89,0x04,0x00
	mov rsi, rbx
	sub r13, r14
	mov rdi, r15
	add rsi, r14
	lea rdx, [r13 + 8]
	mov qword ptr [rsp + 32], r13
	.byte 0x67,0xe8,0x90,0x87,0x04,0x00
	mov r15, qword ptr [rsp + 48]
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	mov r14, rax
	add r14, -4
	cmp r14, 128
	jb .Lf1d27
	mov eax, 128
.Lf1d03:
	cmp rax, 1
	je .Lf1d24
	cmp byte ptr [r15 + rax - 1], -64
	lea r14, [rax - 1]
	mov rax, r14
	jl .Lf1d03
	jmp .Lf1d27
.Lf1d1a:
	mov qword ptr [rsp + 32], rbx
	jmp .Lf1bbe
.Lf1d24:
	xor r14d, r14d
.Lf1d27:
	lea r13, [rsp + 160]
	mov rsi, r15
	mov rdx, r14
	mov rdi, r13
	call qword ptr [rip + memcpy_ptr]
	mov rdi, r13
	lea rsi, [rip + audio_decode_text_a880d1]
	mov byte ptr [rsp + r14 + 160], 0
	call qword ptr [rip + strstr_ptr]
	cmp byte ptr [rsp + 96], 0
	mov r14, rax
	mov rdi, r12
	lea r13, [rsp + 96]
	lea rax, [rip + aMusic]
	cmove r13, rax
	call qword ptr [rip + pthread_mutex_lock_ptr]
	test r14, r14
	je .Lf1dbd
	mov r15, r14
	lea rax, [rsp + 160]
	sub r15, rax
	cmp r15, 128
	jb .Lf1e3e
	mov eax, 128
.Lf1d9d:
	cmp rax, 1
	je .Lf1e3b
	cmp byte ptr [rsp + rax + 159], -64
	lea r15, [rax - 1]
	mov rax, r15
	jl .Lf1d9d
	jmp .Lf1e3e
.Lf1dbd:
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	mov r14, rax
	cmp rax, 128
	jb .Lf1eb6
	mov eax, 128
.Lf1dda:
	cmp rax, 1
	je .Lf1eb3
	cmp byte ptr [r13 + rax - 1], -64
	lea r14, [rax - 1]
	mov rax, r14
	jl .Lf1dda
	jmp .Lf1eb6
.Lf1df8:
	movzx eax, byte ptr [rbx + 6]
	movzx ecx, byte ptr [rbx + 7]
	and eax, 127
	and ecx, 127
	shl eax, 21
	shl ecx, 14
	or ecx, eax
	movzx eax, byte ptr [rbx + 8]
	and eax, 127
	shl eax, 7
	or eax, ecx
	movzx ecx, byte ptr [rbx + 9]
	and ecx, 127
	test byte ptr [rbx + 5], 16
	lea rdx, [rcx + rax]
	lea r14, [rcx + rax + 10]
	cmove r14, rdx
	add r14, 10
	jmp .Lf1c89
.Lf1e3b:
	xor r15d, r15d
.Lf1e3e:
	lea rdi, [rip + media_track_artist]
	lea rsi, [rsp + 160]
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	lea rdi, [r14 + 3]
	lea rax, [rip + media_track_title]
	mov byte ptr [r15 + rax + 128], 0
	mov qword ptr [rsp + 56], rdi
	call qword ptr [rip + strlen_ptr]
	mov r15, rax
	cmp rax, 128
	jb .Lf1ea2
	mov eax, 130
.Lf1e85:
	cmp rax, 3
	je .Lf1e9f
	cmp byte ptr [r14 + rax], -64
	lea r15, [rax - 1]
	mov rax, r15
	jl .Lf1e85
	add r15, -2
	jmp .Lf1ea2
.Lf1e9f:
	xor r15d, r15d
.Lf1ea2:
	mov rsi, qword ptr [rsp + 56]
	lea r14, [rip + media_track_title]
	mov rdi, r14
	jmp .Lf1f23
.Lf1eb3:
	xor r14d, r14d
.Lf1eb6:
	lea rdi, [rip + media_track_artist]
	mov rsi, r13
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	lea rax, [rip + media_track_title]
	mov byte ptr [r14 + rax + 128], 0
	lea r14, [rsp + 160]
	mov rdi, r14
	call qword ptr [rip + strlen_ptr]
	mov r15, rax
	cmp rax, 128
	jb .Lf1f16
	mov eax, 128
.Lf1efa:
	cmp rax, 1
	je .Lf1f13
	cmp byte ptr [rsp + rax + 159], -64
	lea r15, [rax - 1]
	mov rax, r15
	jl .Lf1efa
	jmp .Lf1f16
.Lf1f13:
	xor r15d, r15d
.Lf1f16:
	lea rdi, [rip + media_track_title]
	mov rsi, r14
	mov r14, rdi
.Lf1f23:
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	mov rdi, r13
	mov byte ptr [r15 + r14], 0
	call qword ptr [rip + strlen_ptr]
	mov r15, qword ptr [rip + usleep_ptr]
	mov r14, rax
	cmp rax, 128
	jb .Lf1f6b
	mov eax, 128
.Lf1f51:
	cmp rax, 1
	je .Lf1f68
	cmp byte ptr [r13 + rax - 1], -64
	lea r14, [rax - 1]
	mov rax, r14
	jl .Lf1f51
	jmp .Lf1f6b
.Lf1f68:
	xor r14d, r14d
.Lf1f6b:
	lea rdi, [rip + airplay_sender_name]
	mov rsi, r13
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	lea rax, [rip + media_track_title]
	mov rdi, r12
	mov byte ptr [r14 + rax + 256], 0
	mov dword ptr [rip + has_media_track_info], 1
	mov qword ptr [rip + media_track_progress], 0
	mov qword ptr [rip + media_progress_updated_at], 0
	inc dword ptr [rip + media_track_change_count]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov esi, dword ptr [rsp + 28]
	mov rcx, qword ptr [rsp + 48]
	lea rdi, [rip + aMusicDDS]
	xor eax, eax
	mov rdx, qword ptr [rsp + 40]
	mov qword ptr [rsp + 56], 0
	inc esi
	call write_airplay_logf
	imul rax, qword ptr [rsp + 32], 8000
	xor r12d, r12d
	xor r14d, r14d
	mov qword ptr [rsp + 40], 0
	mov qword ptr [rsp + 32], 0
	mov qword ptr [rsp + 48], rax
.Lf200a:
	xor r13d, r13d
	xchg dword ptr [rip + pending_station_command], r13d
	cmp r13d, 1
	je .Lf24e9
	cmp r13d, 6
	je .Lf24de
	cmp r13d, 2
	je .Lf24c8
	lea eax, [r13 - 3]
	cmp eax, 2
	ja .Lf208b
	xor eax, eax
	test r14d, r14d
	lea r15, [rip + media_audio_lock]
	sete al
	xor ecx, ecx
	cmp r13d, 5
	mov rdi, r15
	sete cl
	cmp r13d, 3
	cmove ecx, eax
	movzx r14d, cl
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov eax, r14d
	mov rdi, r15
	mov r15, qword ptr [rip + usleep_ptr]
	xor al, 1
	movzx eax, al
	mov dword ptr [rip + has_media_track_info], eax
	inc dword ptr [rip + media_track_change_count]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
.Lf208b:
	mov eax, dword ptr [rip + is_media_helper_stopping]
	test eax, eax
	jne .Lf24c3
	mov eax, dword ptr [rip + is_airplay_streaming]
	test eax, eax
	jne .Lf24c3
	test r14d, r14d
	je .Lf20b9
.Lf20ac:
	mov edi, 50000
.Lf20b1:
	call r15
	jmp .Lf200a
.Lf20b9:
	mov eax, dword ptr [rip + int_53e2200]
	test eax, eax
	je .Lf20ac
	mov rdi, qword ptr [rip + game_audio_ring_address]
	mov r13d, dword ptr [rip + game_audio_ring_size]
	test rdi, rdi
	je .Lf20ac
	mov rax, qword ptr [rip + game_audio_data_address]
	test rax, rax
	je .Lf20ac
	add rdi, 96
	lea rsi, [rsp + 160]
	mov edx, 12
	xor ecx, ecx
	call qword ptr [rip + game_memory_read_function]
	test eax, eax
	jne .Lf20ac
	cmp dword ptr [rsp + 164], 0
	je .Lf20ac
	lea rdi, [rip + data_5305d48]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov eax, dword ptr [rsp + 168]
	cmp eax, dword ptr [rip + audio_ring_generation]
	jne .Lf2139
	mov r15d, dword ptr [rip + game_audio_write_position]
	sub r15d, dword ptr [rsp + 160]
	cmp r15d, r13d
	jbe .Lf2177
.Lf2139:
	lea rdi, [rip + data_5305d48]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
.Lf2146:
	lea rdi, [rip + mp3_frame_state]
	lea rsi, [rip + mp3_stream_state]
	.byte 0x67,0xe8,0x16,0xff,0x03,0x00
	test eax, eax
	je .Lf21a7
	cmp byte ptr [rip + audio_decode_byte_53fa401], 0
	mov r15, qword ptr [rip + usleep_ptr]
	jne .Lf200a
	jmp .Lf2571
.Lf2177:
	lea rdi, [rip + data_5305d48]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	cmp r15d, 28801
	jb .Lf2146
	mov edi, 10000
	test r15d, r15d
	mov r15, qword ptr [rip + usleep_ptr]
	jns .Lf20b1
	jmp .Lf20ac
.Lf21a7:
	lea r15, [rip + mp3_synth_state]
	lea rsi, [rip + mp3_frame_state]
	mov rdi, r15
	.byte 0x67,0xe8,0xa2,0x88,0x04,0x00
	movzx r13d, word ptr [rip + station_channel_count]
	lea r9, [rip + station_sample_buffer]
	test r13d, r13d
	je .Lf22fe
	xor eax, eax
	cmp word ptr [rip + audio_decode_short_53fd858], 2
	setae al
	cmp r13w, 8
	jae .Lf21fd
	vmovdqa xmm1, xmmword ptr [rsp + 80]
	vmovdqa xmm2, xmmword ptr [rsp + 64]
	xor ecx, ecx
	jmp .Lf22a2
.Lf21fd:
	vmovdqa ymm3, ymmword ptr [rsp + 320]
	vmovdqa ymm4, ymmword ptr [rsp + 288]
	mov edx, r13d
	lea rsi, [rax + 8*rax]
	mov ecx, r13d
	xor edi, edi
	vpxor xmm5, xmm5, xmm5
	shr edx, 3
	shl esi, 9
	and ecx, -8
	shl edx, 5
	lea rsi, [rsi + r15 + 4108]
.Lf2233:
	vpmaxsd ymm0, ymm3, ymmword ptr [rdi + r15 + 4108]
	vpmaxsd ymm1, ymm3, ymmword ptr [rsi + rdi]
	vpminsd ymm0, ymm0, ymm4
	vpminsd ymm1, ymm1, ymm4
	vpsrld ymm0, ymm0, 13
	vpsrld ymm1, ymm1, 13
	vpunpckhdq ymm2, ymm0, ymm1
	vpunpckldq ymm0, ymm0, ymm1
	vperm2i128 ymm1, ymm0, ymm2, 32
	vperm2i128 ymm0, ymm0, ymm2, 49
	vpblendw ymm0, ymm0, ymm5, 170
	vpblendw ymm1, ymm1, ymm5, 170
	vpackusdw ymm0, ymm1, ymm0
	vpermq ymm0, ymm0, 216
	vmovdqu ymmword ptr [rdi + r9], ymm0
	add rdi, 32
	cmp rdx, rdi
	jne .Lf2233
	vmovdqa xmm1, xmmword ptr [rsp + 80]
	vmovdqa xmm2, xmmword ptr [rsp + 64]
	cmp ecx, r13d
	je .Lf22fe
.Lf22a2:
	lea rax, [rax + 8*rax]
	lea edx, [4*rcx]
	lea rdi, [r15 + rdx]
	shl eax, 9
	lea rsi, [rdx + r15 + 4108]
	lea rax, [rax + rdi + 4108]
	mov rdi, r13
	sub rdi, rcx
	xor ecx, ecx
.Lf22cc:
	vmovd xmm0, dword ptr [rsi + 4*rcx]
	lea r8, [rdx + 4*rcx]
	vpinsrd xmm0, xmm0, dword ptr [rax + 4*rcx], 1
	inc rcx
	vpmaxsd xmm0, xmm0, xmm1
	vpminsd xmm0, xmm0, xmm2
	vpsrld xmm0, xmm0, 13
	vpshuflw xmm0, xmm0, 232
	vmovd dword ptr [r9 + r8], xmm0
	cmp rdi, rcx
	jne .Lf22cc
.Lf22fe:
	mov r15d, dword ptr [rip + station_sample_rate]
	cmp r15d, dword ptr [rsp + 32]
	je .Lf233f
	mov eax, 48000
	mov qword ptr [rsp + 32], rax
	cmp r15d, 48000
	je .Lf233f
	lea rdi, [rip + audio_decode_data_53ea210]
	mov esi, r15d
	mov edx, 48000
	vzeroupper
	.byte 0x67,0xe8,0xa9,0xc3,0x00,0x00
	mov eax, r15d
	mov qword ptr [rsp + 32], rax
.Lf233f:
	cmp dword ptr [rsp + 56], 0
	mov rcx, qword ptr [rip + station_stream_length]
	sete al
	test rcx, rcx
	setne dl
	and dl, al
	cmp dl, 1
	jne .Lf2383
	mov rax, qword ptr [rsp + 48]
	or rax, rcx
	shr rax, 32
	je .Lf2375
	mov rax, qword ptr [rsp + 48]
	xor edx, edx
	div rcx
	jmp .Lf237e
.Lf2375:
	xor edx, edx
	mov rax, qword ptr [rsp + 48]
	div ecx
.Lf237e:
	mov qword ptr [rsp + 56], rax
.Lf2383:
	cmp dword ptr [rsp + 32], 48000
	jne .Lf2399
	mov esi, r13d
	lea rdi, [rip + station_sample_buffer]
	jmp .Lf23c8
.Lf2399:
	lea r15, [rip + audio_decode_data_53f3630]
	lea rdi, [rip + audio_decode_data_53ea210]
	lea rsi, [rip + station_sample_buffer]
	mov edx, r13d
	mov r8d, 7000
	mov rcx, r15
	vzeroupper
	.byte 0x67,0xe8,0x6d,0xc7,0x00,0x00
	mov esi, eax
	mov rdi, r15
.Lf23c8:
	shl esi, 2
	vzeroupper
	call write_game_audio_ring
	mov edi, 4
	lea rsi, [rsp + 160]
	add r12, r13
	call qword ptr [rip + clock_gettime_ptr]
	imul rax, qword ptr [rsp + 160], 1000
	movabs rdx, 4835703278458516699
	mov r15, qword ptr [rip + usleep_ptr]
	mulx rcx, rcx, qword ptr [rsp + 168]
	sub rax, qword ptr [rsp + 40]
	shr rcx, 18
	add rax, rcx
	cmp rax, 1000
	jb .Lf200a
	mov edi, 4
	lea rsi, [rsp + 160]
	call qword ptr [rip + clock_gettime_ptr]
	imul r13, qword ptr [rsp + 160], 1000
	movabs rdx, 4835703278458516699
	lea rdi, [rip + media_audio_lock]
	mulx r15, r15, qword ptr [rsp + 168]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	imul rax, r12, 1000
	movsxd rcx, dword ptr [rsp + 32]
	mov rdx, rax
	or rdx, rcx
	shr rdx, 32
	je .Lf2487
	xor edx, edx
	div rcx
	jmp .Lf248d
.Lf2487:
	xor edx, edx
	div dword ptr [rsp + 32]
.Lf248d:
	mov dword ptr [rip + data_53b01ac], eax
	mov rax, qword ptr [rsp + 56]
	shr r15, 18
	lea rdi, [rip + media_audio_lock]
	add r15, r13
	mov qword ptr [rsp + 40], r15
	mov dword ptr [rip + media_track_progress], eax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov r15, qword ptr [rip + usleep_ptr]
	jmp .Lf200a
.Lf24c3:
	xor r13d, r13d
	jmp .Lf24e9
.Lf24c8:
	mov rax, qword ptr [rsp + 32]
	cmp eax, 1
	adc eax, 0
	lea eax, [rax + 2*rax]
	cmp r12, rax
	sbb r13d, r13d
	jmp .Lf24e9
.Lf24de:
	xor r13d, r13d
	mov dword ptr [rsp + 28], 0
.Lf24e9:
	lea rdi, [rip + mp3_frame_state]
	.byte 0x67,0xe8,0xea,0xf3,0x03,0x00
	lea rdi, [rip + mp3_stream_state]
	.byte 0x67,0xe8,0x3d,0x7f,0x04,0x00
	test r12, r12
	jne .Lf254d
	cmp r13d, 1
	jne .Lf254d
	movsxd r14, dword ptr [rsp + 28]
	lea rdi, [rip + mp3_stream_state]
	lea rax, [rip + station_file_names]
	shl r14, 7
	add r14, rax
	.byte 0x67,0xe8,0xe2,0x7f,0x04,0x00
	mov rdx, rax
	lea rdi, [rip + aMusicSNoMpegAu]
	mov rsi, r14
	xor eax, eax
	call write_airplay_logf
	mov edi, 1
	call qword ptr [rip + sleep_ptr]
.Lf254d:
	mov ecx, dword ptr [rsp + 28]
	mov r14, qword ptr [rip + pthread_mutex_unlock_ptr]
	xor r15d, r15d
	lea r12, [rip + media_audio_lock]
	add ecx, r13d
	mov r13, qword ptr [rip + pthread_mutex_lock_ptr]
	jmp .Lf168c
.Lf2571:
	mov r13d, 1
	jmp .Lf24e9
	int3
	int3
	int3
	int3
	.size folder_station_thread, . - folder_station_thread
.endif

// Thread that plays the player and radio station folders into the game.
.ifndef FROM_C_music_player_thread
	.section .text.music_player_thread,"ax",@progbits
	.globl music_player_thread
	.type music_player_thread,@function
music_player_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2120
	mov edi, 384000
	call qword ptr [rip + malloc_ptr]
	lea rsi, [rbp - 1136]
	mov edi, 4
	mov r12, rax
	mov dword ptr [rbp - 132], 0
	mov dword ptr [rbp - 108], 4294967295
	call qword ptr [rip + clock_gettime_ptr]
	mov r15, qword ptr [rip + mkdir_ptr]
	mov r14, qword ptr [rbp - 1136]
	mov rbx, qword ptr [rbp - 1128]
	lea rdi, [rip + aDataLeonidaPla]
	mov esi, 511
	call r15
	lea rdi, [rip + aDataLeonidaMod_4]
	mov esi, 511
	call r15
	lea rdi, [rip + aDataLeonidaMod_9]
	mov esi, 511
	call r15
	lea rdi, [rip + aDataLeonidaMod_10]
	mov esi, 511
	call r15
	mov qword ptr [rbp - 160], r12
	test r12, r12
	je .Lf264e
	mov eax, dword ptr [rip + is_media_helper_stopping]
	test eax, eax
	je .Lf266f
	xor r14d, r14d
.Lf262f:
	test r14, r14
	je .Lf264e
	lea rsi, [rip + audio_decode_data_3480330]
	mov rdi, r14
	mov edx, 52
	mov ecx, 1
	call qword ptr [rip + game_memory_read_function]
.Lf264e:
	mov rdi, qword ptr [rbp - 160]
	call qword ptr [rip + free_ptr]
	xor eax, eax
	add rsp, 2120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf266f:
	movabs rax, 4835703278458516699
	mov rdx, rbx
	imul r15, r14, 1000
	mov r13d, 4294967295
	xor r12d, r12d
	mulx rax, rax, rax
	mov dword ptr [rbp - 124], 4294967295
	mov qword ptr [rbp - 96], 0
	mov qword ptr [rbp - 56], 0
	mov qword ptr [rbp - 144], 0
	mov dword ptr [rbp - 100], 0
	mov dword ptr [rbp - 80], 0
	mov dword ptr [rbp - 44], 4294967295
	shr rax, 18
	add r15, rax
	xor eax, eax
	or r15, 1
	jmp .Lf26fc
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf26e0:
	mov edi, 200000
	call qword ptr [rip + usleep_ptr]
.Lf26eb:
	mov ecx, dword ptr [rip + is_media_helper_stopping]
	mov rax, r14
	test ecx, ecx
	jne .Lf262f
.Lf26fc:
	mov r14, qword ptr [rip + music_control_address]
	mov dword ptr [rbp - 128], 0
	cmp r14, rax
	jne .Lf2720
	mov r14, rax
	test r14, r14
	.byte 0x0f,0x85,0x7f,0x00,0x00,0x00
	jmp .Lf26e0
	nop dword ptr [rax]
.Lf2720:
	mov dword ptr [rbp - 108], 4294967295
	test r14, r14
	je .Lf2780
	lea rdi, [r14 + 64]
	lea rsi, [rbp - 1072]
	mov edx, 64
	xor ecx, ecx
	call qword ptr [rip + game_memory_read_function]
	test eax, eax
	jne .Lf2780
	lea rdi, [r14 + 28]
	lea rsi, [rbp - 128]
	mov edx, 4
	xor ecx, ecx
	call qword ptr [rip + game_memory_read_function]
	test eax, eax
	jne .Lf2780
	mov ecx, dword ptr [rbp - 128]
	mov eax, dword ptr [rbp - 1060]
	and ecx, -2
	mov dword ptr [rbp - 100], eax
	add ecx, 2
	mov dword ptr [rip + music_track_sequence], ecx
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lf2780:
	lea rdi, [rip + aPlayerBox0xLx]
	mov rsi, r14
	xor eax, eax
	call write_airplay_logf
	test r14, r14
	je .Lf26e0
	lea rbx, [r14 + 64]
	lea rsi, [rbp - 1072]
	mov edx, 64
	xor ecx, ecx
	mov rdi, rbx
	call qword ptr [rip + game_memory_read_function]
	test eax, eax
	jne .Lf26e0
	lea rdi, [rbp - 1136]
	mov dword ptr [rbp - 88], r13d
	mov qword ptr [rbp - 208], rbx
	mov qword ptr [rbp - 72], r14
	call publish_radio_stations
	vmovups ymm2, ymmword ptr [rip + audio_decode_block_34802f0]
	vmovups ymm1, ymmword ptr [rip + audio_decode_block_34802d0]
	vmovdqu ymm0, ymmword ptr [rip + audio_decode_block_3480310]
	movzx r13d, byte ptr [rbp - 1019]
	mov eax, 0
	lea r14, [rbp - 496]
	cmp r13d, 9
	cmovae r13d, eax
	mov ebx, r13d
	mov dword ptr [rip + current_song_id], r13d
	vmovups ymmword ptr [rbp - 400], ymm2
	vmovups ymmword ptr [rbp - 432], ymm1
	vmovdqu ymm2, ymmword ptr [rip + audio_decode_block_34802b0]
	vmovdqu ymm1, ymmword ptr [rip + audio_decode_block_3480290]
	vmovdqu ymmword ptr [rbp - 368], ymm0
	vmovdqu ymmword ptr [rbp - 464], ymm2
	vmovdqu ymmword ptr [rbp - 496], ymm1
	test r13d, r13d
	je .Lf2892
	cmp r13d, dword ptr [rip + radio_station_count]
	lea rax, [rbx + 8*rbx]
	lea rcx, [rip + radio_station_table]
	mov esi, 160
	mov rdi, r14
	lea rdx, [rip + aDataLeonidaMod_11]
	lea rcx, [rcx + 8*rax + 240]
	lea rax, [rip + audio_decode_data_aaf859]
	cmovg rcx, rax
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
.Lf2892:
	mov rsi, qword ptr [rbp - 160]
	mov rdi, r14
	mov edx, 2000
	vzeroupper
	.byte 0x67,0xe8,0xb6,0x6d,0x02,0x00
	mov esi, eax
	mov eax, dword ptr [rbp - 124]
	mov dword ptr [rbp - 104], r13d
	cmp r13d, eax
	jne .Lf28ee
	vmovdqa xmm4, xmmword ptr [rip + audio_decode_block_ab5b70]
	vmovdqa ymm5, ymmword ptr [rip + block_ae8240]
	vmovdqa ymm6, ymmword ptr [rip + block_ae9120]
	vmovdqa ymm7, ymmword ptr [rip + block_aed7e0]
	vmovdqa ymm8, ymmword ptr [rip + block_aece20]
	mov r14, qword ptr [rbp - 72]
	mov r8d, dword ptr [rbp - 88]
	mov r9d, dword ptr [rbp - 44]
	jmp .Lf2959
.Lf28ee:
	vmovdqa xmm4, xmmword ptr [rip + audio_decode_block_ab5b70]
	vmovdqa ymm5, ymmword ptr [rip + block_ae8240]
	vmovdqa ymm6, ymmword ptr [rip + block_ae9120]
	vmovdqa ymm7, ymmword ptr [rip + block_aed7e0]
	vmovdqa ymm8, ymmword ptr [rip + block_aece20]
	mov r14, qword ptr [rbp - 72]
	mov r9d, dword ptr [rbp - 44]
	lea rcx, [rip + audio_decode_data_5400c40]
	lea rdx, [rip + audio_decode_data_5410de0]
	test eax, eax
	js .Lf2941
	mov rdi, qword ptr [rbp - 144]
	mov eax, eax
	mov dword ptr [rcx + 4*rax], r12d
	mov qword ptr [rdx + 8*rax], rdi
.Lf2941:
	mov r12d, dword ptr [rcx + 4*rbx]
	mov rax, qword ptr [rdx + 8*rbx]
	mov ecx, dword ptr [rbp - 104]
	mov r8d, 4294967295
	mov qword ptr [rbp - 56], rax
	mov dword ptr [rbp - 124], ecx
.Lf2959:
	mov edi, dword ptr [rbp - 1020]
	mov eax, esi
	mov dword ptr [rbp - 44], esi
	xor eax, r8d
	and edi, 1
	mov ecx, edi
	xor ecx, r9d
	or ecx, eax
	jne .Lf2aae
	mov dword ptr [rbp - 76], r9d
	lea rbx, [rip + music_output_samples]
	test esi, esi
	je .Lf2c6f
.Lf298a:
	mov eax, r12d
	cdq
	idiv esi
	mov eax, esi
	add eax, edx
	cdq
	idiv esi
	movsxd rax, edx
	mov qword ptr [rbp - 200], rdx
	movzx eax, word ptr [rbx + 2*rax]
	lea rbx, [rbp - 1328]
	mov rdi, rbx
	lea rsi, [rax + 2*rax]
	shl esi, 6
	add rsi, qword ptr [rbp - 160]
	vzeroupper
	call qword ptr [rip + strcpy_ptr]
	mov r13, qword ptr [rip + strrchr_ptr]
	mov rdi, rbx
	mov esi, 47
	call r13
	lea r14, [rax + 1]
	test rax, rax
	mov esi, 46
	mov qword ptr [rbp - 120], rax
	cmove r14, rbx
	mov rdi, r14
	call r13
	lea r12, [rbp - 2128]
	mov r13, rax
	mov esi, 400
	lea rdx, [rip + aSS]
	lea rcx, [rbp - 496]
	mov r8, rbx
	xor eax, eax
	mov rdi, r12
	call qword ptr [rip + snprintf_ptr]
	mov ecx, 128
	mov rdi, r12
	lea rsi, [rbp - 336]
	lea rdx, [rbp - 624]
	lea r8, [rbp - 60]
	lea r9, [rbp - 152]
	mov dword ptr [rbp - 60], 0
	mov qword ptr [rbp - 152], 0
	.byte 0x67,0xe8,0xfa,0x17,0x02,0x00
	mov qword ptr [rbp - 88], rax
	test rax, rax
	.byte 0x0f,0x84,0x7f,0x00,0x00,0x00
	cmp byte ptr [rbp - 336], 0
	jne .Lf2df8
	sub r13, r14
	cmp r13, 128
	jb .Lf2ccc
	mov eax, 128
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf2a90:
	cmp rax, 1
	je .Lf2cc9
	cmp byte ptr [r14 + rax - 1], -64
	lea r13, [rax - 1]
	mov rax, r13
	jl .Lf2a90
	jmp .Lf2ccc
.Lf2aae:
	movabs r10, 6364136223846793005
	movabs r11, 1442695040888963407
	test esi, esi
	jle .Lf2afc
	mov ecx, esi
	lea r9, [rbp - 496]
	lea rbx, [rip + music_output_samples]
	cmp esi, 8
	jae .Lf2b0f
	xor eax, eax
	jmp .Lf2bd5
	lea rdi, [rip + aPlayerSNotRead]
	mov rsi, r12
	xor eax, eax
	call write_airplay_logf
	mov r14, qword ptr [rbp - 72]
	jmp .Lf3456
.Lf2afc:
	lea r9, [rbp - 496]
	lea rbx, [rip + music_output_samples]
	jmp .Lf2c2e
.Lf2b0f:
	cmp esi, 64
	jae .Lf2b18
	xor eax, eax
	jmp .Lf2b7c
.Lf2b18:
	vmovdqa ymm0, ymmword ptr [rip + block_aead60]
	mov edx, ecx
	mov eax, ecx
	xor esi, esi
	shr edx, 6
	and eax, 2147483584
	shl edx, 7
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf2b40:
	vpaddw ymm1, ymm0, ymm5
	vpaddw ymm2, ymm0, ymm6
	vpaddw ymm3, ymm0, ymm7
	vmovdqu ymmword ptr [rsi + rbx], ymm0
	vpaddw ymm0, ymm8, ymm0
	vmovdqu ymmword ptr [rsi + rbx + 32], ymm1
	vmovdqu ymmword ptr [rsi + rbx + 64], ymm2
	vmovdqu ymmword ptr [rsi + rbx + 96], ymm3
	sub rsi, -128
	cmp rdx, rsi
	jne .Lf2b40
	mov esi, dword ptr [rbp - 44]
	cmp eax, ecx
	je .Lf2bef
	test cl, 56
	je .Lf2bd5
.Lf2b7c:
	mov rdx, rax
	mov eax, ecx
	mov r13d, edi
	xor edi, edi
	mov dword ptr [rbp - 88], r8d
	vmovd xmm0, edx
	and eax, 2147483640
	mov rsi, rax
	sub rsi, rdx
	add edx, edx
	vpbroadcastw xmm0, xmm0
	vpor xmm0, xmm0, xmmword ptr [rip + audio_decode_block_ab70a0]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf2bb0:
	lea r8, [rdx + 2*rdi]
	add rdi, 8
	vmovdqa xmmword ptr [rbx + r8], xmm0
	vpaddw xmm0, xmm0, xmm4
	cmp rsi, rdi
	jne .Lf2bb0
	mov esi, dword ptr [rbp - 44]
	mov r8d, dword ptr [rbp - 88]
	mov edi, r13d
	cmp eax, ecx
	je .Lf2bef
.Lf2bd5:
	lea rdx, [rbx + 2*rax]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lf2be0:
	mov word ptr [rdx], ax
	inc rax
	add rdx, 2
	cmp rcx, rax
	jne .Lf2be0
.Lf2bef:
	cmp esi, 1
	setne al
	and al, dil
	cmp al, 1
	jne .Lf2c2e
	.byte 0x0f,0x1f,0x40,0x00
.Lf2c00:
	imul r15, r10
	xor edx, edx
	add r15, r11
	mov rax, r15
	shr rax, 33
	div ecx
	movzx eax, word ptr [rbx + 2*rcx - 2]
	movzx esi, word ptr [rbx + 2*rdx]
	mov word ptr [rbx + 2*rcx - 2], si
	mov word ptr [rbx + 2*rdx], ax
	cmp rcx, 2
	lea rcx, [rcx - 1]
	ja .Lf2c00
.Lf2c2e:
	mov esi, dword ptr [rbp - 44]
	sar r8d, 31
	lea rcx, [rip + byte_a816a4]
	lea rax, [rip + aShuffled]
	mov dword ptr [rbp - 76], edi
	mov rdx, r9
	and r12d, r8d
	test dil, dil
	lea rdi, [rip + aPlayerDSongsIn]
	cmovne rcx, rax
	xor eax, eax
	vzeroupper
	call write_airplay_logf
	mov esi, dword ptr [rbp - 44]
	test esi, esi
	jne .Lf298a
.Lf2c6f:
	lea r9, [rip + byte_a816a4]
	mov rdi, r14
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	mov qword ptr [rsp], r9
	vzeroupper
	call publish_track_info
	xor edi, edi
	xor esi, esi
	xor edx, edx
	mov dword ptr [rip + selected_radio_station], 0
	call load_song_cover_art
	mov rdi, r14
	lea rsi, [rbp - 1136]
	call publish_cover_art
	mov edi, 200000
	call qword ptr [rip + usleep_ptr]
	mov eax, dword ptr [rbp - 44]
	mov r13d, dword ptr [rbp - 76]
	jmp .Lf3475
.Lf2cc9:
	xor r13d, r13d
.Lf2ccc:
	lea r12, [rbp - 1728]
	mov rsi, r14
	mov rdx, r13
	mov rdi, r12
	call qword ptr [rip + memcpy_ptr]
	mov rdi, r12
	lea rsi, [rip + audio_decode_text_a880d1]
	mov byte ptr [rbp + r13 - 1728], 0
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Lf2d39
	mov rbx, rax
	mov r13, rax
	sub rbx, r12
	cmp rbx, 128
	jb .Lf2d7b
	mov eax, 128
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf2d20:
	cmp rax, 1
	je .Lf2d79
	cmp byte ptr [rbp + rax - 1729], -64
	lea rbx, [rax - 1]
	mov rax, rbx
	jl .Lf2d20
	jmp .Lf2d7b
.Lf2d39:
	mov rdi, r12
	mov byte ptr [rbp - 624], 0
	call qword ptr [rip + strlen_ptr]
	mov rbx, rax
	cmp rax, 128
	jb .Lf2ddd
	mov eax, 128
	nop dword ptr [rax]
.Lf2d60:
	cmp rax, 1
	je .Lf2ddb
	cmp byte ptr [rbp + rax - 1729], -64
	lea rbx, [rax - 1]
	mov rax, rbx
	jl .Lf2d60
	jmp .Lf2ddd
.Lf2d79:
	xor ebx, ebx
.Lf2d7b:
	lea rdi, [rbp - 624]
	lea rsi, [rbp - 1728]
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	lea r12, [r13 + 3]
	mov byte ptr [rbp + rbx - 624], 0
	mov rdi, r12
	call qword ptr [rip + strlen_ptr]
	mov rbx, rax
	cmp rax, 128
	jb .Lf2ddd
	mov eax, 130
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf2dc0:
	cmp rax, 3
	je .Lf2ddb
	cmp byte ptr [r13 + rax], -64
	lea rbx, [rax - 1]
	mov rax, rbx
	jl .Lf2dc0
	add rbx, -2
	jmp .Lf2ddd
.Lf2ddb:
	xor ebx, ebx
.Lf2ddd:
	lea rdi, [rbp - 336]
	mov rsi, r12
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbp + rbx - 336], 0
.Lf2df8:
	lea r12, [rbp - 1728]
	lea rbx, [rbp - 496]
	mov esi, 400
	lea rdx, [rip + aS]
	xor eax, eax
	mov rdi, r12
	mov rcx, rbx
	call qword ptr [rip + snprintf_ptr]
	mov rax, qword ptr [rbp - 120]
	lea r13, [rbp - 2128]
	test rax, rax
	je .Lf2ec5
	mov rcx, rbx
	mov rbx, qword ptr [rip + snprintf_ptr]
	mov r8d, eax
	lea r9, [rbp - 1328]
	mov esi, 400
	mov rdi, r12
	lea rdx, [rip + aSS_9]
	xor eax, eax
	mov qword ptr [rbp - 192], 0
	sub r8d, r9d
	call rbx
	mov esi, 400
	mov rdi, r13
	lea rdx, [rip + aSInfoJson]
	mov rcx, r12
	xor eax, eax
	call rbx
	mov esi, 65536
	mov rdi, r13
	lea rdx, [rbp - 192]
	call read_small_file
	test rax, rax
	je .Lf2ec1
	mov rsi, qword ptr [rbp - 192]
	mov rdi, rax
	lea rdx, [rbp - 336]
	lea rcx, [rbp - 624]
	mov rbx, rax
	call parse_song_info_json
	mov rdi, rbx
	call qword ptr [rip + free_ptr]
.Lf2ec1:
	mov rax, qword ptr [rbp - 120]
.Lf2ec5:
	xor esi, esi
	test rax, rax
	mov rdi, r12
	mov rdx, r14
	setne sil
	call load_song_cover_art
	mov rcx, qword ptr [rbp - 152]
	movsxd rsi, dword ptr [rbp - 60]
	imul rax, rcx, 1000
	mov rdx, rax
	or rdx, rsi
	shr rdx, 32
	je .Lf2efe
	xor edx, edx
	div rsi
	jmp .Lf2f02
.Lf2efe:
	xor edx, edx
	div esi
.Lf2f02:
	mov rbx, qword ptr [rbp - 72]
	mov r14, qword ptr [rbp - 56]
	mov r12, qword ptr [rbp - 96]
	mov qword ptr [rbp - 120], rax
	cmp esi, 48000
	je .Lf2f33
	lea rdi, [rip + music_resampler_state]
	mov edx, 48000
	.byte 0x67,0xe8,0xb4,0xb7,0x00,0x00
	mov rcx, qword ptr [rbp - 152]
.Lf2f33:
	test r14, r14
	je .Lf2f55
	cmp r14, rcx
	jae .Lf2f55
	mov rdi, qword ptr [rbp - 88]
	mov rsi, r14
	.byte 0x67,0xe8,0x66,0x54,0x02,0x00
	lea rcx, [rip + aResumed]
	test eax, eax
	jne .Lf2f5f
.Lf2f55:
	xor r14d, r14d
	lea rcx, [rip + byte_a816a4]
.Lf2f5f:
	mov edx, dword ptr [rbp - 120]
	mov rax, qword ptr [rbp - 200]
	mov qword ptr [rsp + 16], rcx
	lea rdi, [rip + aPlayerDDSSSDHz]
	lea rcx, [rbp - 1328]
	lea r8, [rbp - 624]
	lea r9, [rbp - 336]
	imul rdx, rdx, 274877907
	lea esi, [rax + 1]
	mov eax, dword ptr [rbp - 60]
	shr rdx, 38
	mov dword ptr [rsp], eax
	xor eax, eax
	mov dword ptr [rsp + 8], edx
	mov edx, dword ptr [rbp - 44]
	call write_airplay_logf
	lea rax, [rbx + 96]
	xor ebx, ebx
	mov qword ptr [rbp - 144], rax
	jmp .Lf2fdc
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lf2fc0:
	test ebx, ebx
	mov edi, 10000
	mov eax, 50000
	cmovs edi, eax
	call qword ptr [rip + usleep_ptr]
.Lf2fd5:
	mov r12, qword ptr [rbp - 96]
	mov rbx, r13
.Lf2fdc:
	mov edi, 4
	lea rsi, [rbp - 192]
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 192], 1000
	mulx r13, r13, qword ptr [rbp - 184]
	shr r13, 18
	add r13, rax
	mov rax, r13
	sub rax, rbx
	cmp rax, 100
	jb .Lf3130
	mov qword ptr [rbp - 96], r12
	mov qword ptr [rbp - 56], r14
	xor r12d, r12d
	mov rax, qword ptr [rip + music_control_address]
	mov r14, qword ptr [rbp - 72]
	cmp rax, r14
	jne .Lf33e5
	mov rdi, qword ptr [rbp - 208]
	lea rsi, [rbp - 1072]
	mov edx, 64
	xor ecx, ecx
	call qword ptr [rip + game_memory_read_function]
	test eax, eax
	jne .Lf33e5
	movzx eax, byte ptr [rbp - 1019]
	mov rcx, qword ptr [rbp - 96]
	mov ebx, dword ptr [rbp - 104]
	xor r12d, r12d
	mov rsi, r13
	lea rdi, [rbp - 1136]
	cmp eax, 9
	mov rdx, rcx
	cmovae eax, r12d
	cmp eax, ebx
	cmove rdx, r13
	cmp dword ptr [rbp - 1068], 0
	cmove rdx, rcx
	sub rsi, rdx
	mov qword ptr [rbp - 96], rdx
	mov edx, 0
	cmp rsi, 3000
	cmovb edx, ebx
	cmp eax, ebx
	mov eax, dword ptr [rip + has_song_cover_art]
	cmovne edx, r12d
	test eax, eax
	cmove edx, eax
	test ebx, ebx
	cmove edx, ebx
	mov dword ptr [rip + selected_radio_station], edx
	call publish_radio_stations
	test ebx, ebx
	je .Lf30de
	test eax, eax
	jne .Lf33e5
.Lf30de:
	mov eax, dword ptr [rbp - 1060]
	cmp eax, dword ptr [rbp - 100]
	je .Lf31d0
	mov r14d, dword ptr [rbp - 1056]
	mov dword ptr [rbp - 100], eax
	lea rdi, [rip + aPlayerCommandU]
	xor eax, eax
	mov ebx, r14d
	movzx r12d, r14b
	shr ebx, 8
	mov esi, r12d
	mov edx, ebx
	call write_airplay_logf
	cmp r12b, 3
	je .Lf313c
	cmp r12d, 1
	je .Lf34db
	cmp r12d, 2
	jne .Lf3148
	jmp .Lf34eb
	nop
.Lf3130:
	mov qword ptr [rbp - 96], r12
	mov r13, rbx
	jmp .Lf323c
.Lf313c:
	xor eax, eax
	cmp dword ptr [rbp - 80], 0
	sete al
	mov dword ptr [rbp - 80], eax
.Lf3148:
	and r14d, 254
	cmp r14d, 6
	jne .Lf31d0
	movsxd rcx, dword ptr [rbp - 60]
	mov rax, rbx
	neg rax
	cmp r12d, 6
	cmove rax, rbx
	mov rbx, qword ptr [rbp - 56]
	imul rcx, rax
	add rcx, rbx
	mov rax, rcx
	sar rax, 63
	andn r14, rax, rcx
	mov rax, qword ptr [rbp - 152]
	test rax, rax
	je .Lf3193
	cmp r14, rax
	jge .Lf34fd
.Lf3193:
	mov rdi, qword ptr [rbp - 88]
	mov rsi, r14
	.byte 0x67,0xe8,0x10,0x52,0x02,0x00
	test eax, eax
	je .Lf33dd
	mov esi, dword ptr [rbp - 60]
	cmp esi, 48000
	je .Lf31d4
	lea rdi, [rip + music_resampler_state]
	mov edx, 48000
	.byte 0x67,0xe8,0x1b,0xb5,0x00,0x00
	jmp .Lf31d4
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf31d0:
	mov r14, qword ptr [rbp - 56]
.Lf31d4:
	xor ecx, ecx
	cmp dword ptr [rbp - 80], 0
	movsxd rdi, dword ptr [rbp - 60]
	sete sil
	imul rax, r14, 1000
	mov rdx, rax
	or rdx, rdi
	shr rdx, 32
	je .Lf31fc
	xor edx, edx
	div rdi
	jmp .Lf3200
.Lf31fc:
	xor edx, edx
	div edi
.Lf3200:
	mov rbx, qword ptr [rbp - 72]
	mov cl, sil
	mov esi, dword ptr [rbp - 44]
	lea rdx, [rbp - 624]
	mov r8d, eax
	lea r9, [rbp - 336]
	mov qword ptr [rsp], rdx
	mov edx, ecx
	mov rcx, qword ptr [rbp - 120]
	mov rdi, rbx
	call publish_track_info
	mov rdi, rbx
	lea rsi, [rbp - 1136]
	call publish_cover_art
.Lf323c:
	mov eax, dword ptr [rip + is_media_helper_stopping]
	test eax, eax
	jne .Lf33ee
	cmp dword ptr [rbp - 80], 0
	mov ebx, 4294967295
	jne .Lf32e0
	cmp dword ptr [rbp - 1068], 0
	.byte 0x0f,0x84,0x7a,0x00,0x00,0x00
	mov r12d, dword ptr [rbp - 1052]
	mov rax, qword ptr [rbp - 1048]
	test rax, rax
	lea edx, [r12 - 1048577]
	sete cl
	cmp edx, 4293922815
	setb dl
	or dl, cl
	blsr ecx, r12d
	setne cl
	add rax, r12
	or cl, dl
	shr rax, 40
	setne al
	or al, cl
	jne .Lf32e0
	mov eax, dword ptr [rbp - 132]
	mov rdi, qword ptr [rbp - 144]
	lea rsi, [rbp - 192]
	mov edx, 24
	xor ecx, ecx
	mov dword ptr [rbp - 56], eax
	mov eax, dword ptr [rbp - 108]
	mov dword ptr [rbp - 164], eax
	call qword ptr [rip + game_memory_read_function]
	test eax, eax
	je .Lf3395
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lf32e0:
	movzx eax, byte ptr [rbp - 1019]
	xor r12d, r12d
	cmp eax, 9
	cmovae eax, r12d
	cmp eax, dword ptr [rbp - 104]
	jne .Lf33f1
	cmp ebx, 28801
	jae .Lf2fc0
	mov rdi, qword ptr [rbp - 88]
	lea rsi, [rip + song_decode_samples]
	mov edx, 1152
	.byte 0x67,0xe8,0xd4,0x2d,0x02,0x00
	test eax, eax
	jle .Lf3495
	cmp dword ptr [rbp - 60], 48000
	mov ebx, eax
	jne .Lf3340
	mov r9d, ebx
	lea r8, [rip + song_decode_samples]
	jmp .Lf336c
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lf3340:
	lea r12, [rip + audio_decode_data_540a080]
	lea rdi, [rip + music_resampler_state]
	lea rsi, [rip + song_decode_samples]
	mov edx, ebx
	mov r8d, 7000
	mov rcx, r12
	.byte 0x67,0xe8,0xca,0xb7,0x00,0x00
	mov r9d, eax
	mov r8, r12
.Lf336c:
	mov rdi, qword ptr [rbp - 72]
	shl r9d, 2
	lea rsi, [rbp - 1136]
	lea rdx, [rbp - 132]
	lea rcx, [rbp - 108]
	call write_station_audio_ring
	mov eax, ebx
	add r14, rax
	jmp .Lf2fd5
.Lf3395:
	cmp dword ptr [rbp - 188], 0
	mov eax, dword ptr [rbp - 172]
	mov edx, dword ptr [rbp - 164]
	mov ecx, dword ptr [rbp - 56]
	mov dword ptr [rbp - 1020], eax
	je .Lf32e0
	xor ebx, ebx
	cmp dword ptr [rbp - 184], edx
	jne .Lf32e0
	mov ebx, ecx
	sub ebx, dword ptr [rbp - 192]
	mov eax, 0
	cmp ebx, r12d
	cmova ebx, eax
	jmp .Lf32e0
.Lf33dd:
	mov r14, rbx
	jmp .Lf31d4
.Lf33e5:
	mov rbx, qword ptr [rbp - 56]
	xor r13d, r13d
	jmp .Lf33fb
.Lf33ee:
	xor r12d, r12d
.Lf33f1:
	xor r13d, r13d
.Lf33f4:
	mov rbx, r14
	mov r14, qword ptr [rbp - 72]
.Lf33fb:
	mov rdi, qword ptr [rbp - 88]
	.byte 0x67,0xe8,0x3b,0x2b,0x02,0x00
	test r13b, r13b
	mov rcx, rbx
	mov eax, 0
	cmovne rcx, rax
	test r12d, r12d
	cmovne rcx, rax
	mov qword ptr [rbp - 144], rcx
	test r13b, r13b
	jne .Lf3481
	mov eax, dword ptr [rbp - 44]
	mov r13d, dword ptr [rbp - 76]
	test rbx, rbx
	jne .Lf348b
	cmp r12d, 1
	jne .Lf348b
	lea rdi, [rip + aPlayerSNoAudio]
	lea rsi, [rbp - 1328]
	xor eax, eax
	call write_airplay_logf
	mov qword ptr [rbp - 56], 0
.Lf3456:
	mov edi, 200000
	call qword ptr [rip + usleep_ptr]
	mov r12d, 1
.Lf3467:
	mov eax, dword ptr [rbp - 44]
	mov r13d, dword ptr [rbp - 76]
.Lf346e:
	add r12d, dword ptr [rbp - 200]
.Lf3475:
	mov dword ptr [rbp - 44], r13d
	mov r13d, eax
	jmp .Lf26eb
.Lf3481:
	mov qword ptr [rbp - 56], 0
	jmp .Lf3467
.Lf348b:
	mov qword ptr [rbp - 56], 0
	jmp .Lf346e
.Lf3495:
	mov r12d, 1
	xor r13d, r13d
	test r14, r14
	je .Lf34d0
	test byte ptr [rbp - 1020], 2
	je .Lf33f4
	lea rdi, [rip + aPlayerRepeatOn]
	lea rsi, [rbp - 1328]
	xor eax, eax
	call write_airplay_logf
	mov r13b, 1
	xor r12d, r12d
	jmp .Lf33f4
.Lf34d0:
	mov r14, qword ptr [rbp - 72]
	xor ebx, ebx
	jmp .Lf33fb
.Lf34db:
	mov r14, qword ptr [rbp - 72]
	mov rbx, qword ptr [rbp - 56]
	mov r13b, 1
	jmp .Lf33fb
.Lf34eb:
	mov eax, dword ptr [rbp - 60]
	mov rbx, qword ptr [rbp - 56]
	lea eax, [rax + 2*rax]
	cmp rbx, rax
	sbb r12d, r12d
	jmp .Lf350b
.Lf34fd:
	xor r12d, r12d
	test byte ptr [rbp - 1020], 2
	sete r12b
.Lf350b:
	mov r14, qword ptr [rbp - 72]
	mov r13b, 1
	jmp .Lf33fb
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size music_player_thread, . - music_player_thread
.endif

// Checks and stores the ALAC stream parameters.
.ifndef FROM_C_alac_init
	.section .text.alac_init,"ax",@progbits
	.globl alac_init
	.type alac_init,@function
alac_init:
	test rdi, rdi
	je .Lfd61c
	lea r10d, [rsi - 4097]
	mov eax, 4294967294
	cmp r10d, 4294963200
	jb .Lfd621
	lea eax, [rdx - 16]
	rorx r10d, eax, 2
	mov eax, 4294967293
	cmp r10d, 4
	ja .Lfd621
	cmp r10d, 3
	je .Lfd621
	push rbp
	push rbx
	mov r10d, dword ptr [rsp + 24]
	mov eax, 4294967292
	lea r11d, [r10 - 3]
	cmp r11d, -2
	jb .Lfd619
	mov eax, r8d
	lea r11d, [r9 - 31]
	or eax, ecx
	cmp eax, 256
	setae al
	cmp r11d, -30
	setb r11b
	or r11b, al
	mov eax, 4294967291
	jne .Lfd619
	mov eax, dword ptr [rsp + 56]
	mov r11d, dword ptr [rsp + 48]
	mov ebx, dword ptr [rsp + 40]
	mov ebp, dword ptr [rsp + 32]
	mov dword ptr [rdi], esi
	mov dword ptr [rdi + 4], edx
	mov dword ptr [rdi + 8], ecx
	mov dword ptr [rdi + 12], r8d
	mov dword ptr [rdi + 16], r9d
	mov dword ptr [rdi + 20], r10d
	mov dword ptr [rdi + 24], ebp
	mov dword ptr [rdi + 28], ebx
	mov dword ptr [rdi + 32], r11d
	mov dword ptr [rdi + 36], eax
	xor eax, eax
.Lfd619:
	pop rbx
	pop rbp
	ret
.Lfd61c:
	mov eax, 4294967295
.Lfd621:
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
	.size alac_init, . - alac_init
.endif

// Decodes one Apple Lossless frame to samples.
.ifndef FROM_C_alac_decode_frame
	.section .text.alac_decode_frame,"ax",@progbits
	.globl alac_decode_frame
	.type alac_decode_frame,@function
alac_decode_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 440
	test rdi, rdi
	mov r13d, 4294967295
	mov qword ptr [rbp - 320], rcx
	sete al
	test rsi, rsi
	sete r10b
	or r10b, al
	test edx, edx
	setle al
	test rcx, rcx
	sete r9b
	or r9b, al
	or r9b, r10b
	jne .Lfe53d
	cmp dword ptr [rdi], 0
	mov dword ptr [rbp - 208], r8d
	mov qword ptr [rbp - 96], rdi
	jle .Lfe53d
	mov qword ptr [rbp - 72], rsi
	mov rsi, qword ptr [rbp - 96]
	mov eax, edx
	mov ebx, 3
	lea r12, [rbp - 72]
	mov r14d, 4294967295
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 64], rax
	shl rax, 3
	mov qword ptr [rbp - 56], 0
	mov qword ptr [rbp - 192], rax
	lea rcx, [rsi + 40]
	lea rdx, [rsi + 16424]
	lea r15, [rsi + 32808]
	mov qword ptr [rbp - 304], rcx
	mov qword ptr [rbp - 136], rdx
	mov qword ptr [rbp - 216], r15
.Lfd6ec:
	mov rdi, r12
	mov esi, 3
	vzeroupper
	call alac_peek_bits
	mov r13d, 4294967292
	mov qword ptr [rbp - 56], rbx
	cmp eax, 7
	ja .Lfe53d
	mov ebx, eax
	mov eax, eax
	lea rcx, [rip + jpt_FD721]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	test r14d, r14d
	jns .Lfe555
	mov rax, qword ptr [rbp - 304]
	mov r14, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 136]
	cmp ebx, 1
	mov rdi, r12
	mov esi, 12
	sete r15b
	mov qword ptr [rbp - 256], rax
	lea rax, [r14 + 7]
	mov qword ptr [rbp - 248], rcx
	mov qword ptr [rbp - 56], rax
	call alac_peek_bits
	lea rcx, [r14 + 19]
	mov qword ptr [rbp - 56], rcx
	test eax, eax
	jne .Lfe55d
	mov rdi, r12
	mov esi, 4
	mov dword ptr [rbp - 124], ebx
	call alac_peek_bits
	mov ebx, eax
	mov rax, qword ptr [rbp - 96]
	lea rcx, [r14 + 23]
	mov qword ptr [rbp - 56], rcx
	mov qword ptr [rbp - 88], rcx
	mov r13d, dword ptr [rax]
	cmp ebx, 8
	jb .Lfd7cf
	mov rdi, r12
	mov esi, 32
	call alac_peek_bits
	mov ecx, eax
	add r14, 55
	dec ecx
	mov qword ptr [rbp - 56], r14
	mov qword ptr [rbp - 88], r14
	cmp ecx, r13d
	mov r13d, eax
	mov rax, qword ptr [rbp - 96]
	jae .Lfe56d
.Lfd7cf:
	cmp r13d, dword ptr [rbp - 208]
	jg .Lfe565
	xor ecx, ecx
	mov cl, r15b
	mov r15d, dword ptr [rax + 4]
	mov qword ptr [rbp - 144], r13
	inc ecx
	mov qword ptr [rbp - 224], rcx
	test bl, 1
	jne .Lfd970
	mov eax, 513
	bextr edx, ebx, eax
	lea r14d, [8*rdx]
	sub r15d, r14d
	lea eax, [rcx + r15 - 34]
	cmp eax, -32
	jb .Lfe57d
	mov rdi, r12
	mov esi, 8
	mov rbx, rcx
	mov qword ptr [rbp - 264], rdx
	call alac_peek_bits
	mov r13, qword ptr [rbp - 88]
	mov dword ptr [rbp - 120], eax
	mov rdi, r12
	mov esi, 8
	lea rax, [r13 + 8]
	mov qword ptr [rbp - 56], rax
	call alac_peek_bits
	add r13, 16
	cmp dword ptr [rbp - 120], 31
	mov qword ptr [rbp - 56], r13
	jg .Lfe585
	movsx eax, al
	lea ecx, [rbx + r15 - 1]
	xor r15d, r15d
	mov qword ptr [rbp - 88], r13
	mov dword ptr [rbp - 76], r14d
	mov dword ptr [rbp - 168], eax
	mov eax, ebx
	lea rbx, [rbp - 480]
	mov dword ptr [rbp - 164], ecx
	mov qword ptr [rbp - 240], rax
	jmp .Lfd8c3
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfd8a0:
	lea r13, [rbp - 72]
.Lfd8a4:
	mov qword ptr [rbp - 88], r15
	mov r15, qword ptr [rbp - 48]
	add rbx, 64
	mov r12, r13
	inc r15
	cmp r15, qword ptr [rbp - 240]
	je .Lfdb40
.Lfd8c3:
	mov rdi, r12
	mov esi, 8
	call alac_peek_bits
	mov r14, qword ptr [rbp - 88]
	mov edx, eax
	and eax, 15
	mov rdi, r12
	mov esi, 8
	sar edx, 4
	mov dword ptr [rbp + 4*r15 - 344], eax
	mov dword ptr [rbp + 4*r15 - 352], edx
	lea rcx, [r14 + 8]
	mov qword ptr [rbp - 56], rcx
	call alac_peek_bits
	mov ecx, eax
	add r14, 16
	mov rdx, r15
	sar ecx, 5
	and eax, 31
	mov r15, r14
	mov qword ptr [rbp - 56], r14
	mov qword ptr [rbp - 48], rdx
	mov dword ptr [rbp + 4*rdx - 336], ecx
	mov dword ptr [rbp + 4*rdx - 328], eax
	je .Lfd8a0
	mov r14d, eax
	xor r12d, r12d
	lea r13, [rbp - 72]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lfd940:
	mov rdi, r13
	mov esi, 16
	call alac_peek_bits
	add r15, 16
	mov word ptr [rbx + 2*r12], ax
	inc r12
	mov qword ptr [rbp - 56], r15
	cmp r14, r12
	jne .Lfd940
	jmp .Lfd8a4
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfd970:
	test r13d, r13d
	jle .Lfd9f0
	mov eax, r13d
	mov r13d, dword ptr [rbp - 224]
	mov ebx, 32
	xor r12d, r12d
	sub ebx, r15d
	mov qword ptr [rbp - 48], rax
	jmp .Lfd999
.Lfd990:
	inc r12
	cmp r12, qword ptr [rbp - 48]
	je .Lfd9f0
.Lfd999:
	xor r14d, r14d
	jmp .Lfd9d9
	.byte 0x66,0x90
.Lfd9a0:
	lea rdi, [rbp - 72]
	mov esi, r15d
	call alac_peek_bits
	mov rcx, qword ptr [rbp - 88]
	add rcx, r15
	mov qword ptr [rbp - 88], rcx
	mov qword ptr [rbp - 56], rcx
.Lfd9bb:
	mov rcx, qword ptr [rbp + 8*r14 - 256]
	shlx eax, eax, ebx
	inc r14
	sarx eax, eax, ebx
	mov dword ptr [rcx + 4*r12], eax
	cmp r13, r14
	je .Lfd990
.Lfd9d9:
	test r15d, r15d
	jg .Lfd9a0
	xor eax, eax
	jmp .Lfd9bb
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfd9f0:
	mov rcx, qword ptr [rbp - 88]
	cmp rcx, qword ptr [rbp - 192]
	ja .Lfe575
	mov r14, qword ptr [rbp - 96]
	mov rbx, qword ptr [rbp - 136]
	mov r13, qword ptr [rbp - 144]
	mov dword ptr [rbp - 120], 0
	mov al, 1
	mov qword ptr [rbp - 48], rcx
	mov dword ptr [rbp - 168], 0
	mov dword ptr [rbp - 76], 0
	lea r12, [rbp - 72]
.Lfda35:
	mov r15, qword ptr [rbp - 216]
	test r13d, r13d
	jle .Lfdb30
	mov ecx, dword ptr [r14 + 4]
	xor edx, edx
	mov edi, dword ptr [rbp - 224]
	mov esi, r13d
	add ecx, -16
	cmp dword ptr [rbp - 124], 1
	lea rdi, [r15 + 2*rdi]
	sete dl
	xor r8d, r8d
	jmp .Lfda98
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfda70:
	mov r11, qword ptr [rbp - 320]
	sarx r9d, r9d, ecx
	mov word ptr [r11 + 4*r8], r9w
	sarx r9d, r10d, ecx
	mov word ptr [r11 + 4*r8 + 2], r9w
	inc r8
	cmp rsi, r8
	je .Lfdb30
.Lfda98:
	cmp dword ptr [rbp - 124], 1
	mov r9d, dword ptr [rbx + 4*r8 - 16384]
	jne .Lfdaf0
	mov r10d, dword ptr [rbx + 4*r8]
	mov r14d, dword ptr [rbp - 168]
	test r14d, r14d
	je .Lfdade
	mov r11d, r10d
	mov ebx, dword ptr [rbp - 120]
	imul r11d, r14d
	sarx r11d, r11d, ebx
	mov ebx, r9d
	sub r10d, r11d
	sub ebx, r11d
	add r10d, r9d
	mov r9d, r10d
	mov r10d, ebx
	mov rbx, qword ptr [rbp - 136]
.Lfdade:
	test al, al
	jne .Lfda70
	jmp .Lfdafb
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfdaf0:
	mov r10d, r9d
	test al, al
	jne .Lfda70
.Lfdafb:
	mov r14d, dword ptr [rbp - 76]
	shlx rbx, r8, rdx
	shlx r11d, r9d, r14d
	movzx r9d, word ptr [r15 + 2*rbx]
	shlx r14d, r10d, r14d
	movzx r10d, word ptr [rdi + 2*rbx - 2]
	mov rbx, qword ptr [rbp - 136]
	or r9d, r11d
	or r10d, r14d
	jmp .Lfda70
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lfdb30:
	test r13d, r13d
	jns .Lfe470
	jmp .Lfe53d
	.byte 0x66,0x90
.Lfdb40:
	cmp dword ptr [rbp - 124], 1
	mov r13, qword ptr [rbp - 144]
	mov edx, 32
	mov r14, qword ptr [rbp - 96]
	movsxd rcx, r13d
	sete al
	mov dword ptr [rbp - 196], eax
	shlx eax, dword ptr [rbp - 76], eax
	imul rcx, rax
	add rcx, qword ptr [rbp - 88]
	mov eax, dword ptr [rbp - 164]
	sub edx, eax
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbp - 56], rcx
	mov ecx, eax
	mov eax, r13d
	mov dword ptr [rbp - 128], edx
	mov qword ptr [rbp - 288], rax
	lea eax, [r13 - 1]
	mov qword ptr [rbp - 312], rcx
	lea rcx, [rbp - 480]
	mov dword ptr [rbp - 204], eax
	lea eax, [r13 - 2]
	mov dword ptr [rbp - 200], eax
	lea rax, [rbp - 432]
	mov qword ptr [rbp - 232], rax
	xor eax, eax
	jmp .Lfdbfa
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfdbd0:
	mov rax, qword ptr [rbp - 176]
	mov rcx, qword ptr [rbp - 152]
	add qword ptr [rbp - 232], 64
	inc rax
	add rcx, 64
	cmp rax, qword ptr [rbp - 240]
	je .Lfe493
.Lfdbfa:
	mov rdx, qword ptr [rbp + 8*rax - 256]
	mov qword ptr [rbp - 152], rcx
	mov qword ptr [rbp - 176], rax
	mov qword ptr [rbp - 104], rdx
	test r13d, r13d
	jle .Lfdf60
	mov eax, dword ptr [rbp + 4*rax - 336]
	imul eax, dword ptr [r14 + 8]
	mov edx, dword ptr [r14 + 16]
	mov r13d, dword ptr [r14 + 12]
	xor r14d, r14d
	xor ecx, ecx
	mov dword ptr [rbp - 184], edx
	shr eax, 2
	mov dword ptr [rbp - 160], eax
	mov eax, 4294967295
	shlx eax, eax, edx
	mov dword ptr [rbp - 116], eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfdc60:
	mov eax, r13d
	mov rdi, r12
	mov esi, 32
	mov qword ptr [rbp - 112], rcx
	shr eax, 9
	add eax, 3
	lzcnt ebx, eax
	mov eax, dword ptr [rbp - 184]
	xor ebx, 31
	cmp ebx, eax
	cmovge ebx, eax
	vzeroupper
	call alac_peek_bits
	cmp eax, 4286578688
	jb .Lfdcd0
	mov rbx, qword ptr [rbp - 48]
	mov esi, dword ptr [rbp - 164]
	mov rdi, r12
	lea rax, [rbx + 9]
	mov qword ptr [rbp - 56], rax
	call alac_peek_bits
	mov r15d, eax
	mov rax, qword ptr [rbp - 312]
	lea rbx, [rbx + rax + 9]
	mov qword ptr [rbp - 48], rbx
	mov qword ptr [rbp - 56], rbx
	jmp .Lfdd55
	.byte 0x0f,0x1f,0x40,0x00
.Lfdcd0:
	mov ecx, 4294967295
	not eax
	shlx r12d, ecx, ebx
	mov rcx, qword ptr [rbp - 48]
	lzcnt r15d, eax
	mov eax, r15d
	not r12d
	lea rcx, [rax + rcx + 1]
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbp - 56], rcx
	cmp ebx, 1
	jg .Lfdd10
	imul r15d, r12d
	jmp .Lfdd51
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfdd10:
	lea rdi, [rbp - 72]
	mov esi, ebx
	call alac_peek_bits
	cmp eax, 1
	ja .Lfdd37
	mov rcx, qword ptr [rbp - 48]
	dec ebx
	imul r15d, r12d
	add rcx, rbx
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbp - 56], rcx
	jmp .Lfdd51
.Lfdd37:
	mov rdx, qword ptr [rbp - 48]
	imul r15d, r12d
	mov ecx, ebx
	lea r15d, [r15 + rax - 1]
	add rdx, rcx
	mov qword ptr [rbp - 48], rdx
	mov qword ptr [rbp - 56], rdx
.Lfdd51:
	lea r12, [rbp - 72]
.Lfdd55:
	mov rcx, qword ptr [rbp - 112]
	mov rsi, qword ptr [rbp - 104]
	lea eax, [r15 + rcx]
	lea ecx, [r15 + rcx + 1]
	shr ecx
	mov edx, eax
	neg ecx
	shr edx
	test al, 1
	cmovne edx, ecx
	movsxd rcx, r14d
	inc r14d
	mov dword ptr [rsi + 4*rcx], edx
	mov edx, dword ptr [rbp - 160]
	mov ecx, r13d
	imul ecx, edx
	imul eax, edx
	mov edx, 65535
	shr ecx, 9
	sub r13d, ecx
	add r13d, eax
	cmp r15d, 65536
	cmovae r13d, edx
	xor ecx, ecx
	test r13d, 1073741696
	jne .Lfded9
	mov rax, qword ptr [rbp - 144]
	mov ebx, eax
	sub ebx, r14d
	jle .Lfded9
	mov rdi, r12
	mov esi, 32
	call alac_peek_bits
	cmp eax, 4286578688
	jb .Lfde10
	mov r13, qword ptr [rbp - 48]
	mov rdi, r12
	mov esi, 16
	lea rax, [r13 + 9]
	mov qword ptr [rbp - 56], rax
	call alac_peek_bits
	add r13, 25
	mov r15d, eax
	mov qword ptr [rbp - 48], r13
	mov qword ptr [rbp - 56], r13
	jmp .Lfdea2
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfde10:
	lzcnt ecx, r13d
	add r13d, 16
	mov edx, 4294967295
	not eax
	shr r13d, 6
	lzcnt r15d, eax
	lea r12d, [rcx + r13 - 24]
	mov rcx, qword ptr [rbp - 48]
	mov eax, r15d
	shlx r13d, edx, r12d
	or r13d, dword ptr [rbp - 116]
	lea rcx, [rax + rcx + 1]
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbp - 56], rcx
	not r13d
	cmp r12d, 1
	jg .Lfde5a
	imul r15d, r13d
	jmp .Lfde9e
.Lfde5a:
	lea rdi, [rbp - 72]
	mov esi, r12d
	call alac_peek_bits
	cmp eax, 1
	ja .Lfde83
	mov rcx, qword ptr [rbp - 48]
	dec r12d
	imul r15d, r13d
	add rcx, r12
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbp - 56], rcx
	jmp .Lfde9e
.Lfde83:
	mov rdx, qword ptr [rbp - 48]
	imul r15d, r13d
	mov ecx, r12d
	lea r15d, [r15 + rax - 1]
	add rdx, rcx
	mov qword ptr [rbp - 48], rdx
	mov qword ptr [rbp - 56], rdx
.Lfde9e:
	lea r12, [rbp - 72]
.Lfdea2:
	mov eax, r14d
	cmp r15d, ebx
	ja .Lfe537
	mov rcx, qword ptr [rbp - 104]
	mov edx, r15d
	cdqe
	xor esi, esi
	xor r13d, r13d
	shl rdx, 2
	lea rdi, [rcx + 4*rax]
	call qword ptr [rip + memset_ptr]
	add r14d, r15d
	xor ecx, ecx
	cmp r15d, 65535
	setb cl
.Lfded9:
	mov edx, dword ptr [rbp - 128]
	mov rax, qword ptr [rbp - 48]
	cmp rax, qword ptr [rbp - 192]
	ja .Lfe537
	cmp r14d, dword ptr [rbp - 144]
	jl .Lfdc60
	mov r13, qword ptr [rbp - 144]
	cmp r13d, 2
	jl .Lfdf51
	mov rax, qword ptr [rbp - 176]
	mov rsi, qword ptr [rbp - 288]
	mov r14, qword ptr [rbp - 96]
	cmp dword ptr [rbp + 4*rax - 352], 0
	je .Lfdf60
	mov rdi, qword ptr [rbp - 104]
	mov ecx, 1
	mov eax, dword ptr [rdi]
	.byte 0x66,0x90
.Lfdf30:
	add eax, dword ptr [rdi + 4*rcx]
	shlx eax, eax, edx
	sarx eax, eax, edx
	mov dword ptr [rdi + 4*rcx], eax
	inc rcx
	cmp rsi, rcx
	jne .Lfdf30
	mov rax, qword ptr [rbp - 176]
	jmp .Lfdf60
.Lfdf51:
	mov rax, qword ptr [rbp - 176]
	mov r14, qword ptr [rbp - 96]
	.byte 0x0f,0x1f,0x40,0x00
.Lfdf60:
	mov ecx, dword ptr [rbp + 4*rax - 344]
	movsxd r10, dword ptr [rbp + 4*rax - 328]
	mov edx, 1
	mov eax, ecx
	sub eax, 1
	shlx edx, edx, eax
	mov eax, 0
	cmovb edx, eax
	cmp r10, 31
	mov eax, r10d
	cmove eax, dword ptr [rbp - 204]
	mov dword ptr [rbp - 116], edx
	test r10, r10
	je .Lfdbd0
	mov edi, dword ptr [rbp - 128]
	mov r8, qword ptr [rbp - 104]
	cmp r13d, 2
	jl .Lfdfea
	test eax, eax
	jle .Lfdfea
	mov edx, dword ptr [rbp - 200]
	dec eax
	mov esi, 1
	cmp eax, edx
	cmovae eax, edx
	mov edx, dword ptr [r8]
	add eax, 2
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lfdfd0:
	add edx, dword ptr [r8 + 4*rsi]
	shlx edx, edx, edi
	sarx edx, edx, edi
	mov dword ptr [r8 + 4*rsi], edx
	inc rsi
	cmp rax, rsi
	jne .Lfdfd0
.Lfdfea:
	cmp r10d, 31
	je .Lfdbd0
	lea r9, [r10 + 1]
	cmp r9d, r13d
	jge .Lfdbd0
	mov rdi, qword ptr [rbp - 104]
	mov esi, r10d
	mov qword ptr [rbp - 112], r10
	mov eax, esi
	mov ebx, esi
	and eax, 2147483616
	and ebx, 2147483644
	mov qword ptr [rbp - 280], rax
	neg rax
	mov qword ptr [rbp - 296], rbx
	neg rbx
	lea rdx, [rdi + 4*r9 - 4]
	mov qword ptr [rbp - 272], rax
	lea rax, [rdi + 4*r9]
	lea r11, [rdi + 4*r9 - 32]
	lea r15, [rdi + 4*r9 - 16]
	mov qword ptr [rbp - 184], rdx
	mov rdx, r10
	shl rdx, 2
	sub rax, rdx
	mov edx, r10d
	mov qword ptr [rbp - 160], rax
	jmp .Lfe0b0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfe070:
	js .Lfe35e
.Lfe076:
	add qword ptr [rbp - 184], 4
	add qword ptr [rbp - 160], 4
	mov r13, qword ptr [rbp - 144]
	mov r14, qword ptr [rbp - 96]
	mov r10, qword ptr [rbp - 112]
	mov edx, r9d
	inc r9
	add r11, 4
	add r15, 4
	lea r12, [rbp - 72]
	cmp r13d, r9d
	je .Lfdbd0
.Lfe0b0:
	mov rax, qword ptr [rbp - 104]
	sub edx, r10d
	movsxd rdx, edx
	mov edx, dword ptr [rax + 4*rdx]
	test r10d, r10d
	jle .Lfe0e0
	mov rax, qword ptr [rbp - 152]
	cmp r10d, 4
	jae .Lfe0f0
	xor r12d, r12d
	xor r13d, r13d
	jmp .Lfe29b
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lfe0e0:
	xor r13d, r13d
	jmp .Lfe2ce
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfe0f0:
	vmovd xmm0, edx
	cmp r10d, 32
	jae .Lfe105
	xor r8d, r8d
	xor r13d, r13d
	jmp .Lfe239
.Lfe105:
	mov r12, qword ptr [rbp - 232]
	mov rdi, qword ptr [rbp - 272]
	vpbroadcastd ymm2, xmm0
	vpxor xmm1, xmm1, xmm1
	xor r13d, r13d
	vpxor xmm3, xmm3, xmm3
	vpxor xmm4, xmm4, xmm4
	vpxor xmm5, xmm5, xmm5
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lfe130:
	vpshufd ymm10, ymmword ptr [r11 + 4*r13], 27
	vpshufd ymm11, ymmword ptr [r11 + 4*r13 - 32], 27
	vpshufd ymm12, ymmword ptr [r11 + 4*r13 - 64], 27
	vpmovsxwd ymm6, xmmword ptr [r12 - 48]
	vpshufd ymm13, ymmword ptr [r11 + 4*r13 - 96], 27
	vpmovsxwd ymm7, xmmword ptr [r12 - 32]
	vpmovsxwd ymm8, xmmword ptr [r12 - 16]
	vpmovsxwd ymm9, xmmword ptr [r12]
	add r13, -32
	add r12, 64
	vpermq ymm10, ymm10, 78
	vpermq ymm11, ymm11, 78
	vpermq ymm12, ymm12, 78
	vpermq ymm13, ymm13, 78
	vpsubd ymm10, ymm10, ymm2
	vpmulld ymm6, ymm10, ymm6
	vpsubd ymm10, ymm11, ymm2
	vpmulld ymm7, ymm10, ymm7
	vpsubd ymm10, ymm12, ymm2
	vpmulld ymm8, ymm10, ymm8
	vpsubd ymm10, ymm13, ymm2
	vpmulld ymm9, ymm10, ymm9
	vextracti128 xmm10, ymm6, 1
	vphaddd xmm6, xmm6, xmm10
	vpaddd ymm1, ymm6, ymm1
	vextracti128 xmm6, ymm7, 1
	vphaddd xmm6, xmm7, xmm6
	vpaddd ymm3, ymm6, ymm3
	vextracti128 xmm6, ymm8, 1
	vphaddd xmm6, xmm8, xmm6
	vpaddd ymm4, ymm6, ymm4
	vextracti128 xmm6, ymm9, 1
	vphaddd xmm6, xmm9, xmm6
	vpaddd ymm5, ymm6, ymm5
	cmp rdi, r13
	jne .Lfe130
	vpaddd ymm1, ymm3, ymm1
	mov r12, qword ptr [rbp - 280]
	vpaddd ymm1, ymm4, ymm1
	vpaddd ymm1, ymm5, ymm1
	vextracti128 xmm2, ymm1, 1
	vpaddd xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 238
	vpaddd xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 85
	vpaddd xmm1, xmm1, xmm2
	vmovd r13d, xmm1
	cmp r12d, esi
	je .Lfe2ce
	mov r8, r12
	test sil, 28
	je .Lfe29b
.Lfe239:
	vmovd xmm1, r13d
	lea r14, [rax + 2*r8]
	vpbroadcastd xmm0, xmm0
	neg r8
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lfe250:
	vpshufd xmm3, xmmword ptr [r15 + 4*r8], 27
	vpmovsxwd xmm2, qword ptr [r14]
	add r8, -4
	add r14, 8
	vpsubd xmm3, xmm3, xmm0
	vpmulld xmm2, xmm3, xmm2
	vpaddd xmm1, xmm2, xmm1
	cmp rbx, r8
	jne .Lfe250
	vpshufd xmm0, xmm1, 238
	mov rdi, qword ptr [rbp - 296]
	vpaddd xmm0, xmm1, xmm0
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd r13d, xmm0
	mov r12, rdi
	cmp edi, esi
	je .Lfe2ce
.Lfe29b:
	mov r8, qword ptr [rbp - 184]
	lea r14, [4*r12]
	sub r8, r14
	nop dword ptr [rax]
.Lfe2b0:
	mov r10d, dword ptr [r8]
	movsx r14d, word ptr [rax + 2*r12]
	inc r12
	add r8, -4
	sub r10d, edx
	imul r10d, r14d
	add r13d, r10d
	cmp rsi, r12
	jne .Lfe2b0
.Lfe2ce:
	mov rdi, qword ptr [rbp - 104]
	add r13d, dword ptr [rbp - 116]
	mov eax, dword ptr [rbp - 128]
	mov r12d, dword ptr [rdi + 4*r9]
	sarx r10d, r13d, ecx
	add r10d, r12d
	add r10d, edx
	shlx r8d, r10d, eax
	sarx r8d, r8d, eax
	mov dword ptr [rdi + 4*r9], r8d
	test r12d, r12d
	jle .Lfe070
	mov r8, qword ptr [rbp - 160]
	mov r14, qword ptr [rbp - 112]
	mov r13d, 4294967295
.Lfe310:
	test r14, r14
	jle .Lfe076
	xor r10d, r10d
	mov eax, edx
	sub eax, dword ptr [r8]
	setne r10b
	add r8, 4
	mov edi, eax
	sar edi, 31
	or r10d, edi
	mov rdi, qword ptr [rbp - 152]
	sub word ptr [rdi + 2*r14 - 2], r10w
	imul r10d, eax
	dec r14
	sarx eax, r10d, ecx
	imul eax, r13d
	dec r13d
	add r12d, eax
	test r12d, r12d
	jg .Lfe310
	jmp .Lfe076
.Lfe35e:
	mov r8, qword ptr [rbp - 160]
	mov r14, qword ptr [rbp - 112]
	mov r13d, 4294967295
	nop
.Lfe370:
	test r14, r14
	jle .Lfe076
	xor eax, eax
	mov edi, edx
	sub edi, dword ptr [r8]
	setne al
	add r8, 4
	mov r10d, edi
	sar r10d, 31
	or eax, r10d
	mov r10, qword ptr [rbp - 152]
	add word ptr [r10 + 2*r14 - 2], ax
	imul eax, edi
	dec r14
	neg eax
	sarx eax, eax, ecx
	imul eax, r13d
	dec r13d
	add r12d, eax
	js .Lfe370
	jmp .Lfe076
	mov rdi, r12
	mov esi, 4
	call alac_peek_bits
	mov rbx, qword ptr [rbp - 48]
	lea rcx, [rbx + 7]
	mov qword ptr [rbp - 56], rcx
	cmp eax, 15
	jne .Lfe3f1
	mov rdi, r12
	mov esi, 8
	call alac_peek_bits
	add rbx, 15
	add eax, 14
	mov rcx, rbx
.Lfe3f1:
	cdqe
	lea rax, [rcx + 8*rax]
	jmp .Lfe465
	mov r13, qword ptr [rbp - 48]
	mov rdi, r12
	mov esi, 1
	lea rax, [r13 + 7]
	mov qword ptr [rbp - 56], rax
	call alac_peek_bits
	mov ebx, eax
	lea rax, [r13 + 8]
	mov rdi, r12
	mov esi, 8
	mov qword ptr [rbp - 56], rax
	call alac_peek_bits
	lea rcx, [r13 + 16]
	mov qword ptr [rbp - 56], rcx
	cmp eax, 255
	jne .Lfe451
	mov rdi, r12
	mov esi, 8
	call alac_peek_bits
	add r13, 24
	add eax, 255
	mov rcx, r13
.Lfe451:
	lea rdx, [rcx + 7]
	cdqe
	and rdx, -8
	test ebx, ebx
	cmove rdx, rcx
	lea rax, [rdx + 8*rax]
.Lfe465:
	mov r13d, r14d
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rbp - 56], rax
.Lfe470:
	mov rax, qword ptr [rbp - 48]
	mov r14d, r13d
	mov r13d, 4294967294
	lea rbx, [rax + 3]
	cmp rbx, qword ptr [rbp - 192]
	jbe .Lfd6ec
	jmp .Lfe53d
.Lfe493:
	mov rbx, qword ptr [rbp - 136]
	mov rax, qword ptr [rbp - 48]
	cmp rax, qword ptr [rbp - 192]
	ja .Lfe575
	cmp dword ptr [rbp - 264], 0
	je .Lfe529
	mov eax, dword ptr [rbp - 196]
	mov rbx, qword ptr [rbp - 88]
	mov r14, qword ptr [rbp - 216]
	shlx eax, r13d, eax
	mov qword ptr [rbp - 56], rbx
	test eax, eax
	jle .Lfe50f
	mov edx, dword ptr [rbp - 76]
	mov eax, eax
	xor r15d, r15d
	mov qword ptr [rbp - 104], rax
	add rbx, rdx
	mov qword ptr [rbp - 152], rdx
.Lfe4e8:
	mov esi, dword ptr [rbp - 76]
	mov rdi, r12
	vzeroupper
	call alac_peek_bits
	mov qword ptr [rbp - 56], rbx
	add rbx, qword ptr [rbp - 152]
	mov word ptr [r14 + 2*r15], ax
	inc r15
	cmp qword ptr [rbp - 104], r15
	jne .Lfe4e8
.Lfe50f:
	mov rax, qword ptr [rbp - 48]
	mov r14, qword ptr [rbp - 96]
	mov rbx, qword ptr [rbp - 136]
	mov qword ptr [rbp - 56], rax
	xor eax, eax
	jmp .Lfda35
.Lfe529:
	mov dword ptr [rbp - 76], 0
	mov al, 1
	jmp .Lfda35
.Lfe537:
	mov r13d, 4294967281
.Lfe53d:
	mov eax, r13d
.Lfe540:
	add rsp, 440
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.Lfe555:
	mov r13d, 4294967293
	jmp .Lfe53d
.Lfe55d:
	mov r13d, 4294967286
	jmp .Lfe53d
.Lfe565:
	mov r13d, 4294967284
	jmp .Lfe53d
.Lfe56d:
	mov r13d, 4294967285
	jmp .Lfe53d
.Lfe575:
	mov r13d, 4294967280
	jmp .Lfe53d
.Lfe57d:
	mov r13d, 4294967283
	jmp .Lfe53d
.Lfe585:
	mov r13d, 4294967282
	jmp .Lfe53d
	mov eax, r14d
	sar eax, 31
	andn eax, eax, r14d
	jmp .Lfe540
	int3
	int3
	int3
	int3
	int3
	int3
	.size alac_decode_frame, . - alac_decode_frame
.endif

// Reads the next bits of the ALAC bit stream.
.ifndef FROM_C_alac_peek_bits
	.section .text.alac_peek_bits,"ax",@progbits
	.globl alac_peek_bits
	.type alac_peek_bits,@function
alac_peek_bits:
	mov rax, qword ptr [rdi + 16]
	mov r8, qword ptr [rdi + 8]
	mov rcx, rax
	shr rcx, 3
	lea rdx, [rcx + 8]
	cmp rdx, r8
	jbe .Lfe5c9
	cmp rcx, r8
	jae .Lfe62b
	mov rdx, qword ptr [rdi]
	movzx edx, byte ptr [rdx + rcx]
	shl edx, 8
	jmp .Lfe62d
.Lfe5c9:
	mov rdx, qword ptr [rdi]
	movzx edi, byte ptr [rdx + rcx]
	movzx r8d, byte ptr [rdx + rcx + 1]
	shl edi, 16
	shl r8d, 8
	or r8d, edi
	movzx edi, byte ptr [rdx + rcx + 2]
	or edi, r8d
	movzx r8d, byte ptr [rdx + rcx + 3]
	shl rdi, 16
	shl r8d, 8
	or r8, rdi
	movzx edi, byte ptr [rdx + rcx + 4]
	or rdi, r8
	movzx r8d, byte ptr [rdx + rcx + 5]
	shl rdi, 16
	shl r8d, 8
	or r8, rdi
	movzx edi, byte ptr [rdx + rcx + 6]
	movzx edx, byte ptr [rdx + rcx + 7]
	or rdi, r8
	shl rdi, 8
	or rdx, rdi
	jmp .Lfe6ce
.Lfe62b:
	xor edx, edx
.Lfe62d:
	lea r9, [rcx + 1]
	cmp r9, r8
	jae .Lfe641
	mov r10, qword ptr [rdi]
	movzx r9d, byte ptr [r10 + r9]
	or rdx, r9
.Lfe641:
	shl edx, 8
	lea r9, [rcx + 2]
	cmp r9, r8
	jae .Lfe658
	mov r10, qword ptr [rdi]
	movzx r9d, byte ptr [r10 + r9]
	or rdx, r9
.Lfe658:
	shl edx, 8
	lea r9, [rcx + 3]
	cmp r9, r8
	jae .Lfe66f
	mov r10, qword ptr [rdi]
	movzx r9d, byte ptr [r10 + r9]
	or rdx, r9
.Lfe66f:
	shl rdx, 8
	lea r9, [rcx + 4]
	cmp r9, r8
	jae .Lfe687
	mov r10, qword ptr [rdi]
	movzx r9d, byte ptr [r10 + r9]
	or rdx, r9
.Lfe687:
	shl rdx, 8
	lea r9, [rcx + 5]
	cmp r9, r8
	jae .Lfe69f
	mov r10, qword ptr [rdi]
	movzx r9d, byte ptr [r10 + r9]
	or rdx, r9
.Lfe69f:
	shl rdx, 8
	lea r9, [rcx + 6]
	cmp r9, r8
	jae .Lfe6b7
	mov r10, qword ptr [rdi]
	movzx r9d, byte ptr [r10 + r9]
	or rdx, r9
.Lfe6b7:
	shl rdx, 8
	add rcx, 7
	cmp rcx, r8
	jae .Lfe6ce
	mov rdi, qword ptr [rdi]
	movzx ecx, byte ptr [rdi + rcx]
	or rdx, rcx
.Lfe6ce:
	and al, 7
	neg sil
	shlx rax, rdx, rax
	shrx rax, rax, rsi
	ret
	int3
	int3
	.size alac_peek_bits, . - alac_peek_bits
.endif

// Returns a code for mp3, flac, wav or ogg by extension.
.ifndef FROM_C_get_song_file_type
	.section .text.get_song_file_type,"ax",@progbits
	.globl get_song_file_type
	.type get_song_file_type,@function
get_song_file_type:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov esi, 46
	mov r14, rdi
	call qword ptr [rip + strrchr_ptr]
	mov rbx, rax
	xor eax, eax
	test rbx, rbx
	je .L114241
	cmp rbx, r14
	je .L114241
	lea rsi, [rip + aMp3]
	mov rdi, rbx
	.byte 0x67,0xe8,0x1c,0xf8,0xf5,0xff
	test eax, eax
	je .L11422e
	lea rsi, [rip + aFlac]
	mov rdi, rbx
	.byte 0x67,0xe8,0x08,0xf8,0xf5,0xff
	test eax, eax
	je .L114235
	lea rsi, [rip + aWav]
	mov rdi, rbx
	.byte 0x67,0xe8,0xf4,0xf7,0xf5,0xff
	test eax, eax
	je .L11423c
	lea rsi, [rip + aOgg]
	mov rdi, rbx
	.byte 0x67,0xe8,0xe0,0xf7,0xf5,0xff
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	sete al
	shl eax, 2
	jmp .L114241
.L11422e:
	mov eax, 1
	jmp .L114241
.L114235:
	mov eax, 2
	jmp .L114241
.L11423c:
	mov eax, 3
.L114241:
	pop rbx
	pop r14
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
	.size get_song_file_type, . - get_song_file_type
.endif

// Opens a song with the matching decoder and reads its title and artist.
.ifndef FROM_C_open_song_decoder
	.section .text.open_song_decoder,"ax",@progbits
	.globl open_song_decoder
	.type open_song_decoder,@function
open_song_decoder:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 4584
	mov r13, rsi
	mov rbx, rdi
	mov edi, 1
	mov esi, 32840
	mov qword ptr [rbp - 152], r9
	mov qword ptr [rbp - 464], r8
	mov r14, rcx
	mov r12, rdx
	call qword ptr [rip + calloc_ptr]
	mov qword ptr [rbp - 496], r13
	mov qword ptr [rbp - 488], r12
	mov qword ptr [rbp - 480], r14
	mov byte ptr [r12], 0
	mov qword ptr [rbp - 112], r14
	mov byte ptr [r13], 0
	test rax, rax
	je .L115aa8
	mov rdi, rbx
	mov r15, rax
	call get_song_file_type
	mov dword ptr [r15], eax
	dec eax
	cmp eax, 3
	ja .L115a9f
	lea rcx, [rip + jpt_1142E1]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	test rbx, rbx
	je .L115a9f
	mov r12, qword ptr [rbp - 152]
	lea rsi, [rip + aRb]
	mov rdi, rbx
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L114929
	mov rbx, r15
	mov r14, rax
	lea rax, [rbp - 496]
	lea rsi, [rip + drmp3__on_read_stdio]
	lea rdx, [rip + drmp3__on_seek_stdio]
	lea rcx, [rip + drmp3__on_tell_stdio]
	lea r8, [rip + read_mp3_tag_callback]
	add rbx, 432
	mov r9, r14
	mov rdi, rbx
	push 0
	push rax
	call drmp3_init_internal
	add rsp, 16
	test eax, eax
	je .L114934
	mov eax, dword ptr [r15 + 23360]
	mov ecx, dword ptr [r15 + 23364]
	mov dword ptr [r15 + 4], eax
	mov dword ptr [r15 + 32832], ecx
	mov cl, 1
	mov rax, qword ptr [r15 + 32728]
	cmp rax, -1
	jne .L114391
	mov rdi, rbx
	call drmp3_get_pcm_frame_count
	cmp qword ptr [r15 + 32728], -1
	setne cl
.L114391:
	mov r13, r12
	mov qword ptr [r15 + 32824], rax
	test cl, cl
	je .L11494d
	mov edx, dword ptr [r15 + 32716]
	mov ecx, dword ptr [r15 + 32720]
	mov r12, r15
	add rcx, rdx
	mov rdx, rax
	sub rdx, rcx
	jbe .L1148f3
	mov qword ptr [r12 + 32824], rdx
	mov rax, rdx
	jmp .L1148f3
	lea rdx, [rip + aRb]
	lea rdi, [rbp - 4624]
	mov rsi, rbx
	call drwav_fopen
	test eax, eax
	jne .L115a9f
	mov r14, qword ptr [rbp - 4624]
	vpxor xmm0, xmm0, xmm0
	mov r13, qword ptr [rbp - 152]
	lea rbx, [r15 + 24]
	mov r12, r15
	lea rax, [rip + drwav__on_seek_stdio]
	lea rdi, [rip + drwav__on_tell_stdio]
	lea r8, [rip + malloc_thunk_wav]
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	vmovdqu ymmword ptr [r15 + 400], ymm0
	vmovdqu ymmword ptr [r15 + 32], ymm0
	vmovdqu ymmword ptr [r15 + 64], ymm0
	vmovdqu ymmword ptr [r15 + 384], ymm0
	vmovdqu ymmword ptr [r15 + 352], ymm0
	vmovdqu ymmword ptr [r15 + 320], ymm0
	vmovdqu ymmword ptr [r15 + 288], ymm0
	vmovdqu ymmword ptr [r15 + 256], ymm0
	vmovdqu ymmword ptr [r15 + 224], ymm0
	vmovdqu ymmword ptr [r15 + 192], ymm0
	vmovdqu ymmword ptr [r15 + 160], ymm0
	vmovdqu ymmword ptr [r15 + 128], ymm0
	vmovdqu ymmword ptr [r15 + 96], ymm0
	lea r15, [rip + drwav__on_read_stdio]
	mov qword ptr [r12 + 24], r15
	mov qword ptr [r12 + 40], rax
	mov qword ptr [r12 + 48], rdi
	lea rdi, [rip + realloc_thunk_wav]
	lea rax, [rip + drwav_free_thunk]
	mov qword ptr [r12 + 56], r14
	mov qword ptr [r12 + 72], r8
	mov qword ptr [r12 + 80], rdi
	mov rdi, rbx
	mov qword ptr [r12 + 88], rax
	vzeroupper
	call drwav_init__internal
	test eax, eax
	je .L11493c
	movzx edx, word ptr [r12 + 144]
	mov dword ptr [r12 + 4], edx
	add edx, -9
	mov ecx, dword ptr [r12 + 140]
	mov dword ptr [r12 + 32832], ecx
	mov rax, qword ptr [r12 + 152]
	mov qword ptr [r12 + 32824], rax
	cmp dx, -9
	ja .L1148f3
	mov r14, r12
	add r14, 32
	mov rax, qword ptr [r14]
	test rax, rax
	je .L115585
	cmp dword ptr [r12 + 200], 0
	je .L1155a3
	mov edx, dword ptr [r12 + 96]
	mov esi, 1
	mov ecx, 7
	test edx, edx
	cmove ecx, esi
	cmp edx, 3
	cmove ecx, esi
	and ecx, dword ptr [r12 + 160]
	je .L1155a3
	mov rdi, qword ptr [r12 + 56]
	mov edx, ecx
	lea rsi, [rbp - 4624]
	mov qword ptr [rbp - 4624], 0
	call rax
	jmp .L1155a3
	lea rsi, [rbp - 4624]
	mov rdi, rbx
	xor edx, edx
	call stb_vorbis_open_filename
	mov qword ptr [r15 + 16], rax
	test rax, rax
	je .L115a9f
	mov rdx, qword ptr [rax + 40]
	mov ecx, dword ptr [rax]
	movsxd rbx, dword ptr [rax + 32]
	mov rdi, rax
	mov dword ptr [r15 + 4], 2
	mov qword ptr [rbp - 120], r12
	mov qword ptr [rbp - 48], rdx
	mov dword ptr [r15 + 32832], ecx
	.byte 0x67,0xe8,0xb7,0xa4,0xff,0xff
	mov ecx, 4294967295
	mov r12, r15
	mov qword ptr [rbp - 72], rbx
	cmp rax, rcx
	cmovl rcx, rax
	mov eax, ecx
	mov qword ptr [rbp - 128], rax
	mov qword ptr [r15 + 32824], rax
	test rbx, rbx
	jle .L1148e8
	mov rax, qword ptr [rbp - 112]
	mov r15, qword ptr [rip + strncasecmp_ptr]
	xor r14d, r14d
	mov qword ptr [rbp - 104], r12
	dec eax
	mov dword ptr [rbp - 136], eax
	jmp .L114624
	.byte 0x66,0x90
.L114610:
	mov r15, qword ptr [rip + strncasecmp_ptr]
	inc r14
	cmp r14, qword ptr [rbp - 72]
	je .L1148e8
.L114624:
	mov rax, qword ptr [rbp - 48]
	mov edx, 6
	lea rsi, [rip + aTitle]
	mov rbx, qword ptr [rax + 8*r14]
	mov rdi, rbx
	call r15
	test eax, eax
	jne .L114649
	cmp byte ptr [r13], 0
	je .L1146aa
.L114649:
	mov edx, 7
	mov rdi, rbx
	lea rsi, [rip + aArtist]
	call r15
	test eax, eax
	jne .L114610
	mov rax, qword ptr [rbp - 120]
	cmp byte ptr [rax], 0
	jne .L114610
	add rbx, 7
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	mov r12, qword ptr [rbp - 120]
	mov r15d, eax
	cmp qword ptr [rbp - 112], r15
	ja .L11473c
	mov ecx, dword ptr [rbp - 136]
	mov eax, ecx
	.byte 0x66,0x90
.L114690:
	sub eax, 1
	jb .L114739
	mov r15d, ecx
	mov ecx, eax
	cmp byte ptr [rbx + r15], -64
	jl .L114690
	jmp .L11473c
.L1146aa:
	add rbx, 6
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	mov r15d, eax
	cmp qword ptr [rbp - 112], r15
	ja .L1146e6
	mov ecx, dword ptr [rbp - 136]
	mov eax, ecx
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1146d0:
	sub eax, 1
	jb .L1146e3
	mov r15d, ecx
	mov ecx, eax
	cmp byte ptr [rbx + r15], -64
	jl .L1146d0
	jmp .L1146e6
.L1146e3:
	xor r15d, r15d
.L1146e6:
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [r13 + r15], 0
	mov r12, qword ptr [rbp - 104]
	movzx ecx, byte ptr [r13]
	test cl, cl
	je .L114610
	lea rax, [r13 + 1]
	jmp .L11472e
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L114720:
	movzx ecx, byte ptr [rax]
	inc rax
	test cl, cl
	je .L114610
.L11472e:
	cmp cl, 31
	ja .L114720
	mov byte ptr [rax - 1], 32
	jmp .L114720
.L114739:
	xor r15d, r15d
.L11473c:
	mov rdi, r12
	mov rsi, rbx
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [r12 + r15], 0
	movzx ecx, byte ptr [r12]
	mov r12, qword ptr [rbp - 104]
	test cl, cl
	je .L114610
	mov rax, qword ptr [rbp - 120]
	inc rax
	jmp .L11477e
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L114770:
	movzx ecx, byte ptr [rax]
	inc rax
	test cl, cl
	je .L114610
.L11477e:
	cmp cl, 31
	ja .L114770
	mov byte ptr [rax - 1], 32
	jmp .L114770
	mov rax, qword ptr [rbp - 112]
	mov qword ptr [rbp - 176], r13
	mov qword ptr [rbp - 168], r12
	mov qword ptr [rbp - 160], rax
	mov byte ptr [r12], 0
	mov byte ptr [r13], 0
	test rbx, rbx
	je .L115a9f
	lea rsi, [rip + aRb]
	mov rdi, rbx
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L114929
	lea rdi, [rbp - 4624]
	mov edx, 4112
	xor esi, esi
	mov r12, rax
	mov qword ptr [rbp - 104], r15
	call qword ptr [rip + memset_ptr]
	vpxor xmm0, xmm0, xmm0
	lea rdi, [rbp - 76]
	mov esi, 1
	mov edx, 4
	mov rcx, r12
	vmovdqa xmmword ptr [rbp - 512], xmm0
	call qword ptr [rip + fread_ptr]
	cmp rax, 4
	jne .L115a92
	mov r15, qword ptr [rip + fread_ptr]
	mov r13, qword ptr [rip + fseek_ptr]
	lea rbx, [rbp - 376]
	lea r14, [rbp - 76]
	nop
.L114830:
	movzx edx, byte ptr [rbp - 76]
	movzx ecx, byte ptr [rbp - 75]
	movzx eax, byte ptr [rbp - 74]
	cmp dl, 73
	jne .L114952
	cmp cl, 68
	jne .L114952
	cmp al, 51
	jne .L114952
	mov esi, 1
	mov edx, 6
	mov rdi, rbx
	mov rcx, r12
	call r15
	cmp rax, 6
	jne .L115a92
	movbe eax, dword ptr [rbp - 374]
	mov rdi, r12
	mov edx, eax
	mov ecx, eax
	mov esi, eax
	and eax, 127
	shr edx, 2
	shr ecx, 3
	shr esi
	and edx, 2080768
	and ecx, 266338304
	and esi, 16256
	or eax, edx
	mov edx, 1
	or eax, ecx
	test byte ptr [rbp - 375], 16
	lea ecx, [rax + rsi]
	lea esi, [rsi + rax + 10]
	cmove esi, ecx
	call r13
	test eax, eax
	jne .L115a92
	mov esi, 1
	mov edx, 4
	mov rdi, r14
	mov rcx, r12
	call r15
	cmp rax, 4
	je .L114830
	jmp .L115a92
.L1148e8:
	mov r13, qword ptr [rbp - 152]
	mov rax, qword ptr [rbp - 128]
.L1148f3:
	mov edx, dword ptr [r12 + 32832]
	lea ecx, [rdx - 384001]
	cmp ecx, 4294591294
	ja .L114917
	mov rdi, r12
	.byte 0x67,0xe8,0x2e,0x16,0x00,0x00
	jmp .L115aa8
.L114917:
	mov rcx, qword ptr [rbp - 464]
	mov dword ptr [rcx], edx
	mov qword ptr [r13], rax
	jmp .L115aab
.L114929:
	call qword ptr [rip + __error_ptr]
	jmp .L115a9f
.L114934:
	mov rdi, r14
	jmp .L1155bf
.L11493c:
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
	mov r15, r12
	jmp .L115a9f
.L11494d:
	mov r12, r15
	jmp .L1148f3
.L114952:
	cmp dl, 102
	jne .L115a92
	cmp cl, 76
	jne .L115a92
	cmp al, 97
	jne .L115a92
	cmp byte ptr [rbp - 73], 67
	jne .L115a92
	lea rdi, [rbp - 192]
	mov esi, 1
	mov edx, 4
	mov rcx, r12
	call qword ptr [rip + fread_ptr]
	cmp rax, 4
	jne .L115a92
	movbe ebx, dword ptr [rbp - 192]
	mov eax, ebx
	and eax, 2147483647
	cmp eax, 34
	jne .L115a92
	lea rdi, [rbp - 196]
	mov esi, 1
	mov edx, 4
	mov rcx, r12
	mov qword ptr [rbp - 416], 0
	call qword ptr [rip + fread_ptr]
	cmp rax, 4
	jne .L115a92
	lea rdi, [rbp - 416]
	mov esi, 1
	mov edx, 6
	mov rcx, r12
	call qword ptr [rip + fread_ptr]
	cmp rax, 6
	jne .L115a92
	lea rdi, [rbp - 472]
	mov esi, 1
	mov edx, 8
	mov rcx, r12
	call qword ptr [rip + fread_ptr]
	cmp rax, 8
	jne .L115a92
	lea rdi, [rbp - 400]
	mov esi, 1
	mov edx, 16
	mov rcx, r12
	call qword ptr [rip + fread_ptr]
	cmp rax, 16
	jne .L115a92
	movbe rsi, qword ptr [rbp - 472]
	vmovdqa xmm0, xmmword ptr [rbp - 400]
	movbe edx, dword ptr [rbp - 196]
	movbe rax, qword ptr [rbp - 416]
	mov dil, 36
	mov r8, rsi
	mov r14, rsi
	mov ecx, edx
	mov r9d, edx
	mov dword ptr [rbp - 120], edx
	mov rdx, rax
	shr rax, 16
	bzhi rdi, rsi, rdi
	shr rsi, 44
	shr r8, 41
	shr r14, 36
	shr ecx, 16
	shr rdx, 40
	and eax, 16777215
	mov qword ptr [rbp - 440], rsi
	mov qword ptr [rbp - 448], rdi
	and r8b, 7
	and r14b, 31
	inc r8b
	inc r14b
	vmovdqu xmmword ptr [rbp - 320], xmm0
	mov qword ptr [rbp - 376], 0
	mov qword ptr [rbp - 360], 0
	mov word ptr [rbp - 352], cx
	mov word ptr [rbp - 350], r9w
	mov dword ptr [rbp - 348], edx
	mov dword ptr [rbp - 344], eax
	mov dword ptr [rbp - 340], esi
	lea rsi, [rbp - 376]
	mov byte ptr [rbp - 336], r8b
	mov byte ptr [rbp - 335], r14b
	mov qword ptr [rbp - 328], rdi
	lea rdi, [rbp - 176]
	mov qword ptr [rbp - 136], r8
	call read_flac_comment_tags
	mov esi, dword ptr [rbp - 120]
	xor eax, eax
	cmp r14b, 32
	mov qword ptr [rbp - 456], r14
	setne al
	sete cl
	lea eax, [8*rax + 7]
	movzx edx, si
	and eax, esi
	mov sil, 4
	sub sil, cl
	cmp eax, 1
	movzx eax, byte ptr [rbp - 136]
	shrx ecx, edx, esi
	sbb ecx, -1
	imul eax, ecx
	shl eax, 6
	mov qword ptr [rbp - 432], rax
	add eax, 4576
	mov qword ptr [rbp - 128], rax
	test ebx, ebx
	js .L1155ca
	mov rdi, r12
	xor esi, esi
	mov edx, 2
	mov qword ptr [rbp - 408], 0
	call qword ptr [rip + fseek_ptr]
	mov dword ptr [rbp - 188], eax
	test eax, eax
	je .L1155e2
.L114baf:
	lea rdi, [rbp - 400]
	mov esi, 1
	mov edx, 4
	mov rcx, r12
	call qword ptr [rip + fread_ptr]
	cmp rax, 4
	jne .L115a92
	mov eax, 42
	mov qword ptr [rbp - 96], 0
	mov dword ptr [rbp - 140], 0
	mov qword ptr [rbp - 72], rax
.L114bee:
	movbe eax, dword ptr [rbp - 400]
	add qword ptr [rbp - 72], 4
	mov dword ptr [rbp - 112], eax
	and eax, 16777215
	cmp dword ptr [rbp - 188], 0
	mov qword ptr [rbp - 48], rax
	jne .L114c2d
	mov rax, qword ptr [rbp - 408]
	sub rax, qword ptr [rbp - 72]
	jb .L11561c
	mov ecx, dword ptr [rbp - 48]
	cmp rax, rcx
	jb .L11561c
.L114c2d:
	mov eax, dword ptr [rbp - 112]
	mov rdx, qword ptr [rbp - 72]
	shr eax, 24
	mov ecx, eax
	and eax, 127
	and cl, 127
	mov dword ptr [rbp - 376], eax
	mov dword ptr [rbp - 372], 0
	mov qword ptr [rbp - 368], rdx
	mov qword ptr [rbp - 360], 0
	movzx eax, cl
	lea ecx, [rax - 1]
	cmp ecx, 5
	ja .L114ca1
	lea rdx, [rip + jpt_114C7A]
	movsxd rax, dword ptr [rdx + 4*rcx]
	add rax, rdx
	jmp rax
	mov esi, dword ptr [rbp - 48]
	mov rdi, r12
	mov edx, 1
	mov dword ptr [rbp - 352], 0
	call r13
	test eax, eax
	je .L1152cc
	jmp .L115a92
.L114ca1:
	cmp eax, 127
	je .L11561c
	mov r14d, dword ptr [rbp - 48]
	mov rdi, r14
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L1152a1
	mov esi, 1
	mov rdi, rax
	mov rdx, r14
	mov rcx, r12
	mov rbx, rax
	call r15
	cmp rax, r14
	jne .L11582b
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 360], rbx
	mov dword ptr [rbp - 372], eax
	jmp .L115033
	cmp dword ptr [rbp - 48], 396
	jb .L11561c
	mov ebx, dword ptr [rbp - 48]
	mov rdi, rbx
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rbp - 56], rax
	test rax, rax
	je .L115a92
	mov rdi, qword ptr [rbp - 56]
	mov esi, 1
	mov rdx, rbx
	mov rcx, r12
	call r15
	cmp rax, rbx
	jne .L115add
	mov rcx, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 48]
	vmovdqu ymm0, ymmword ptr [rcx]
	vmovups ymm1, ymmword ptr [rcx + 32]
	vmovups ymm2, ymmword ptr [rcx + 64]
	vmovups ymm3, ymmword ptr [rcx + 96]
	movzx edx, byte ptr [rcx + 136]
	mov qword ptr [rbp - 360], rcx
	mov rsi, qword ptr [rcx + 128]
	movzx ecx, byte ptr [rcx + 395]
	mov dword ptr [rbp - 372], eax
	lea rax, [rbp - 352]
	shr edx, 7
	mov qword ptr [rbp - 88], rcx
	vmovups ymmword ptr [rax + 96], ymm3
	vmovups ymmword ptr [rax + 64], ymm2
	vmovups ymmword ptr [rax + 32], ymm1
	vmovdqu ymmword ptr [rax], ymm0
	lea eax, [8*rcx]
	movbe qword ptr [rbp - 224], rsi
	mov dword ptr [rbp - 216], edx
	mov byte ptr [rbp - 212], cl
	mov qword ptr [rbp - 208], 0
	lea rdi, [rax + 4*rax]
	test rcx, rcx
	je .L1152e4
	mov rax, qword ptr [rbp - 56]
	lea r14, [rax + 396]
	add rbx, rax
	mov rax, qword ptr [rbp - 88]
	mov rcx, r14
.L114ddb:
	mov rdx, rbx
	sub rdx, rcx
	cmp rdx, 36
	jl .L11560f
	movzx edx, byte ptr [rcx + 35]
	add rcx, 36
	mov r8, rbx
	sub r8, rcx
	lea esi, [4*rdx]
	lea rsi, [rsi + 2*rsi]
	cmp r8, rsi
	jl .L11560f
	shl edx, 4
	add rcx, rsi
	add rdi, rdx
	dec al
	jne .L114ddb
	vzeroupper
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L115add
	mov rbx, rax
	xor eax, eax
	mov rcx, rbx
	jmp .L114e41
.L114e36:
	inc al
	cmp al, byte ptr [rbp - 88]
	jae .L1152f9
.L114e41:
	vmovdqu ymm0, ymmword ptr [r14]
	mov edx, dword ptr [r14 + 32]
	mov dword ptr [rcx + 32], edx
	movzx edx, byte ptr [r14 + 35]
	add r14, 36
	vmovdqu ymmword ptr [rcx], ymm0
	add rcx, 40
	test dl, dl
	je .L114e36
.L114e62:
	mov rsi, qword ptr [r14]
	mov edi, dword ptr [r14 + 8]
	add r14, 12
	mov qword ptr [rcx], rsi
	mov dword ptr [rcx + 8], edi
	movbe qword ptr [rcx], rsi
	add rcx, 16
	dec dl
	jne .L114e62
	movzx edx, byte ptr [rbp - 212]
	mov qword ptr [rbp - 88], rdx
	jmp .L114e36
	imul eax, dword ptr [rbp - 48], 954437177
	rorx eax, eax, 1
	cmp eax, 238609294
	ja .L11561c
	mov eax, dword ptr [rbp - 48]
	imul rax, rax, 238609295
	shr rax, 32
	lea r14d, [8*rax]
	mov qword ptr [rbp - 96], rax
	lea edi, [r14 + 2*r14]
	mov qword ptr [rbp - 56], rdi
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L115a92
	cmp dword ptr [rbp - 48], 18
	mov rbx, rax
	jb .L114f35
	lea rax, [r14 + 2*r14]
	xor r14d, r14d
	mov qword ptr [rbp - 88], rax
.L114eea:
	lea rdi, [rbx + r14]
	mov esi, 1
	mov edx, 18
	mov rcx, r12
	call r15
	cmp rax, 18
	jne .L11582b
	vmovdqu xmm0, xmmword ptr [rbx + r14]
	vpshufb xmm0, xmm0, xmmword ptr [rip + block_ab5b90]
	vmovdqu xmmword ptr [rbx + r14], xmm0
	movzx eax, word ptr [rbx + r14 + 16]
	movbe word ptr [rbx + r14 + 16], ax
	add r14, 24
	cmp qword ptr [rbp - 88], r14
	jne .L114eea
.L114f35:
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 360], rbx
	lea rdi, [rbp - 176]
	lea rsi, [rbp - 376]
	mov dword ptr [rbp - 372], eax
	mov rax, qword ptr [rbp - 96]
	mov dword ptr [rbp - 352], eax
	mov qword ptr [rbp - 344], rbx
	call read_flac_comment_tags
	mov rdi, rbx
	call qword ptr [rip + free_ptr]
	mov rcx, qword ptr [rbp - 72]
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rbp - 140], eax
	mov qword ptr [rbp - 96], rcx
	jmp .L1154f6
	cmp dword ptr [rbp - 48], 7
	ja .L1151d7
	cmp dword ptr [rbp - 48], 0
	je .L1154f6
	mov ebx, dword ptr [rbp - 48]
	mov esi, 1
	lea rdi, [rbp - 400]
	mov rcx, r12
	mov rdx, rbx
	call r15
	cmp rax, rbx
	je .L1154f6
	jmp .L115a92
	cmp dword ptr [rbp - 48], 4
	jb .L11561c
	mov r14d, dword ptr [rbp - 48]
	mov rdi, r14
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L115a92
	mov esi, 1
	mov rdi, rax
	mov rdx, r14
	mov rcx, r12
	mov rbx, rax
	call r15
	cmp rax, r14
	jne .L11582b
	mov rcx, qword ptr [rbp - 48]
	mov eax, dword ptr [rbx]
	mov qword ptr [rbp - 360], rbx
	mov dword ptr [rbp - 372], ecx
	movbe dword ptr [rbp - 352], eax
	mov rax, rbx
	add rax, 4
	mov qword ptr [rbp - 344], rax
	lea eax, [rcx - 4]
	mov dword ptr [rbp - 336], eax
.L115033:
	lea rdi, [rbp - 176]
	lea rsi, [rbp - 376]
	call read_flac_comment_tags
.L115046:
	mov rdi, rbx
	call qword ptr [rip + free_ptr]
	jmp .L1154f6
	cmp dword ptr [rbp - 48], 32
	jb .L11561c
	mov esi, 1
	mov edx, 4
	lea rdi, [rbp - 352]
	mov rcx, r12
	call r15
	cmp rax, 4
	jne .L115a92
	mov eax, dword ptr [rbp - 352]
	mov esi, 1
	mov edx, 4
	lea rdi, [rbp - 348]
	mov rcx, r12
	movbe dword ptr [rbp - 352], eax
	call r15
	cmp rax, 4
	jne .L115a92
	mov ebx, dword ptr [rbp - 348]
	mov rax, qword ptr [rbp - 48]
	movbe dword ptr [rbp - 348], ebx
	lea r14d, [rax - 8]
	bswap ebx
	sub r14d, ebx
	jb .L11561c
	lea edi, [rbx + 1]
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rbp - 88], rax
	test rax, rax
	je .L115a92
	mov rdi, qword ptr [rbp - 88]
	mov ebx, ebx
	mov esi, 1
	mov rcx, r12
	mov rdx, rbx
	call r15
	cmp rax, rbx
	jne .L115ac0
	mov rax, qword ptr [rbp - 88]
	mov dword ptr [rbp - 56], 4294967263
	mov byte ptr [rax + rbx], 0
	mov qword ptr [rbp - 344], rax
	cmp r14d, 4
	jb .L115ac7
	mov esi, 1
	mov edx, 4
	lea rdi, [rbp - 336]
	mov rcx, r12
	call r15
	cmp rax, 4
	jne .L115ac0
	mov ebx, dword ptr [rbp - 336]
	add r14d, -4
	movbe dword ptr [rbp - 336], ebx
	bswap ebx
	sub r14d, ebx
	jb .L115ac7
	lea edi, [rbx + 1]
	call qword ptr [rip + malloc_ptr]
	mov dword ptr [rbp - 56], 4294967295
	mov qword ptr [rbp - 184], rax
	test rax, rax
	je .L115ac7
	mov rdi, qword ptr [rbp - 184]
	mov ebx, ebx
	mov esi, 1
	mov rcx, r12
	mov rdx, rbx
	call r15
	mov dword ptr [rbp - 56], 4294967295
	cmp rax, rbx
	jne .L1154bc
	mov rax, qword ptr [rbp - 184]
	mov byte ptr [rax + rbx], 0
	mov qword ptr [rbp - 328], rax
	cmp r14d, 4
	jae .L11532f
.L1151c3:
	mov qword ptr [rbp - 64], 0
	mov dword ptr [rbp - 56], 4294967263
	jmp .L1154c4
.L1151d7:
	mov r14d, dword ptr [rbp - 48]
	mov rdi, r14
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L115a92
	mov esi, 1
	mov rdi, rax
	mov rdx, r14
	mov rcx, r12
	mov rbx, rax
	call r15
	cmp rax, r14
	jne .L11582b
	mov ecx, dword ptr [rbx]
	mov rax, qword ptr [rbp - 48]
	lea rdx, [r14 - 8]
	mov qword ptr [rbp - 360], rbx
	sub rdx, rcx
	mov dword ptr [rbp - 372], eax
	mov dword ptr [rbp - 352], ecx
	jb .L115046
	lea rax, [rbx + 4]
	shr rdx, 2
	mov qword ptr [rbp - 344], rax
	mov eax, dword ptr [rbx + rcx + 4]
	mov dword ptr [rbp - 336], eax
	cmp rdx, rax
	jb .L115046
	lea rcx, [rbx + rcx + 4]
	add rcx, 4
	mov qword ptr [rbp - 328], rcx
	test eax, eax
	je .L115033
	mov rdx, rbx
	add rdx, r14
.L115270:
	mov rsi, rdx
	sub rsi, rcx
	cmp rsi, 4
	jl .L115046
	mov esi, dword ptr [rcx]
	add rcx, 4
	mov rdi, rdx
	sub rdi, rcx
	cmp rdi, rsi
	jl .L115046
	add rcx, rsi
	dec eax
	jne .L115270
	jmp .L115033
.L1152a1:
	mov rdi, r12
	mov rsi, r14
	mov edx, 1
	call r13
	test eax, eax
	jne .L115a92
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 360], 0
	mov dword ptr [rbp - 372], eax
.L1152cc:
	lea rdi, [rbp - 176]
	lea rsi, [rbp - 376]
	call read_flac_comment_tags
	jmp .L1154f6
.L1152e4:
	vzeroupper
	call qword ptr [rip + malloc_ptr]
	mov rbx, rax
	test rax, rax
	je .L115add
.L1152f9:
	lea rdi, [rbp - 176]
	lea rsi, [rbp - 376]
	mov qword ptr [rbp - 208], rbx
	vzeroupper
	call read_flac_comment_tags
	mov rdi, qword ptr [rbp - 56]
	mov r14, qword ptr [rip + free_ptr]
	call r14
	mov rdi, rbx
	call r14
	jmp .L1154f6
.L11532f:
	mov esi, 1
	mov edx, 4
	lea rdi, [rbp - 320]
	mov rcx, r12
	call r15
	cmp rax, 4
	jne .L1154bc
	mov eax, dword ptr [rbp - 320]
	mov ebx, r14d
	and ebx, -4
	movbe dword ptr [rbp - 320], eax
	cmp ebx, 4
	je .L1151c3
	mov esi, 1
	mov edx, 4
	lea rdi, [rbp - 316]
	mov rcx, r12
	call r15
	cmp rax, 4
	jne .L1154bc
	mov eax, dword ptr [rbp - 316]
	movbe dword ptr [rbp - 316], eax
	cmp ebx, 8
	je .L1151c3
	mov esi, 1
	mov edx, 4
	lea rdi, [rbp - 312]
	mov rcx, r12
	call r15
	cmp rax, 4
	jne .L1154bc
	mov eax, dword ptr [rbp - 312]
	movbe dword ptr [rbp - 312], eax
	cmp ebx, 12
	je .L1151c3
	mov esi, 1
	mov edx, 4
	lea rdi, [rbp - 308]
	mov rcx, r12
	call r15
	cmp rax, 4
	jne .L1154bc
	mov eax, dword ptr [rbp - 308]
	movbe dword ptr [rbp - 308], eax
	cmp ebx, 16
	je .L1151c3
	mov esi, 1
	mov edx, 4
	lea rdi, [rbp - 304]
	mov rcx, r12
	call r15
	cmp rax, 4
	jne .L1154bc
	mov eax, dword ptr [rbp - 304]
	add r14d, -20
	movbe dword ptr [rbp - 304], eax
	bswap eax
	mov dword ptr [rbp - 64], eax
	cmp r14d, eax
	jb .L1151c3
	mov rax, qword ptr [rbp - 48]
	sub eax, r14d
	add rax, qword ptr [rbp - 72]
	mov edi, dword ptr [rbp - 64]
	mov r14, rdi
	mov qword ptr [rbp - 424], rax
	mov qword ptr [rbp - 296], rax
	call qword ptr [rip + malloc_ptr]
	mov rbx, rax
	test rax, rax
	je .L1154a9
	mov esi, 1
	mov rdi, rbx
	mov rdx, r14
	mov rcx, r12
	call r15
	cmp rax, r14
	jne .L11552d
	mov qword ptr [rbp - 288], rbx
	jmp .L11554c
.L1154a9:
	movsxd rsi, dword ptr [rbp - 64]
	mov rdi, r12
	mov edx, 1
	call r13
	test eax, eax
	je .L115537
.L1154bc:
	mov qword ptr [rbp - 64], 0
.L1154c4:
	xor ebx, ebx
.L1154c6:
	mov rdi, qword ptr [rbp - 88]
	mov r14, qword ptr [rip + free_ptr]
	call r14
	mov rdi, qword ptr [rbp - 184]
	call r14
	test rbx, rbx
	je .L1154ec
	mov rdi, rbx
	call qword ptr [rip + free_ptr]
.L1154ec:
	cmp byte ptr [rbp - 64], 0
	je .L115ad1
.L1154f6:
	mov eax, dword ptr [rbp - 48]
	add qword ptr [rbp - 72], rax
	cmp dword ptr [rbp - 112], 0
	js .L115833
	mov esi, 1
	mov edx, 4
	lea rdi, [rbp - 400]
	mov rcx, r12
	call r15
	cmp rax, 4
	je .L114bee
	jmp .L115a92
.L11552d:
	mov qword ptr [rbp - 64], 0
	jmp .L1154c6
.L115537:
	cmp qword ptr [rbp - 424], 0
	mov qword ptr [rbp - 288], 0
	je .L115571
.L11554c:
	lea rdi, [rbp - 176]
	lea rsi, [rbp - 376]
	call read_flac_comment_tags
	mov al, 1
	mov dword ptr [rbp - 56], 0
	mov qword ptr [rbp - 64], rax
	jmp .L1154c6
.L115571:
	mov al, 1
	mov dword ptr [rbp - 56], 0
	xor ebx, ebx
	mov qword ptr [rbp - 64], rax
	jmp .L1154c6
.L115585:
	mov rdi, qword ptr [r12 + 208]
	test rdi, rdi
	je .L1155a3
	mov rax, qword ptr [r12 + 88]
	test rax, rax
	je .L1155a3
	mov rsi, qword ptr [r12 + 64]
	call rax
.L1155a3:
	cmp qword ptr [rbx], r15
	mov r15, r12
	je .L1155bb
	lea rax, [rip + drwav__on_write_stdio]
	cmp qword ptr [r14], rax
	jne .L115a9f
.L1155bb:
	mov rdi, qword ptr [r15 + 56]
.L1155bf:
	call qword ptr [rip + fclose_ptr]
	jmp .L115a9f
.L1155ca:
	mov eax, 42
	mov qword ptr [rbp - 96], 0
	mov r15b, 1
	xor ebx, ebx
	mov qword ptr [rbp - 72], rax
	jmp .L115640
.L1155e2:
	mov rdi, r12
	call qword ptr [rip + ftell_ptr]
	mov esi, 42
	mov rdi, r12
	xor edx, edx
	mov qword ptr [rbp - 408], rax
	call qword ptr [rip + fseek_ptr]
	test eax, eax
	jne .L115a92
	jmp .L114baf
.L11560f:
	mov rdi, qword ptr [rbp - 56]
	vzeroupper
	call qword ptr [rip + free_ptr]
.L11561c:
	mov eax, 42
	xor ebx, ebx
	xor r15d, r15d
	mov qword ptr [rbp - 96], 0
	mov qword ptr [rbp - 72], rax
.L115632:
	mov rcx, qword ptr [rbp - 128]
	lea eax, [rbx + 2*rbx]
	lea ecx, [rcx + 8*rax]
	mov qword ptr [rbp - 128], rcx
.L115640:
	mov edi, dword ptr [rbp - 128]
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L115a92
	lea rdi, [rax + 64]
	mov edx, 4448
	xor esi, esi
	mov r13, rax
	call qword ptr [rip + memset_ptr]
	vmovdqa xmm0, xmmword ptr [rbp - 512]
	lea rax, [rip + drflac__on_read_stdio]
	lea rdi, [r13 + 376]
	lea rsi, [rbp - 4624]
	mov edx, 4112
	mov qword ptr [r13 + 320], rax
	lea rax, [rip + drflac__on_seek_stdio]
	mov qword ptr [r13 + 328], rax
	lea rax, [rip + drflac__on_tell_stdio]
	mov qword ptr [r13 + 336], rax
	movabs rax, 274877907456
	mov qword ptr [r13 + 344], r12
	vmovdqu xmmword ptr [r13 + 352], xmm0
	mov qword ptr [r13 + 368], rax
	call qword ptr [rip + memcpy_ptr]
	vpxor xmm0, xmm0, xmm0
	lea rax, [rip + read_flac_comment_tags]
	mov rcx, qword ptr [rbp - 72]
	vmovdqu xmmword ptr [r13 + 4488], xmm0
	mov qword ptr [r13], rax
	lea rax, [rbp - 176]
	mov qword ptr [r13 + 8], rax
	mov eax, dword ptr [rbp - 120]
	mov word ptr [r13 + 54], ax
	mov word ptr [r13 + 288], ax
	mov rax, qword ptr [rbp - 440]
	mov dword ptr [r13 + 48], eax
	mov rax, qword ptr [rbp - 136]
	mov byte ptr [r13 + 52], al
	mov rax, qword ptr [rbp - 456]
	mov byte ptr [r13 + 53], al
	mov rax, qword ptr [rbp - 448]
	mov qword ptr [r13 + 56], rax
	lea rax, [rip + malloc_thunk_flac]
	mov qword ptr [r13 + 16], 0
	mov qword ptr [r13 + 24], rax
	lea rax, [rip + realloc_thunk_flac]
	mov qword ptr [r13 + 32], rax
	lea rax, [rip + free_thunk_flac]
	mov qword ptr [r13 + 40], rax
	lea rax, [r13 + 4567]
	and rax, -64
	cmp qword ptr [rbp - 96], 0
	mov qword ptr [r13 + 272], rax
	mov qword ptr [r13 + 240], rcx
	je .L11587e
	mov ecx, dword ptr [rbp - 432]
	movsxd rsi, dword ptr [rbp - 96]
	mov rdi, r12
	xor edx, edx
	mov dword ptr [r13 + 68], ebx
	add rax, rcx
	mov qword ptr [r13 + 296], rax
	call qword ptr [rip + fseek_ptr]
	test eax, eax
	je .L1157c1
	mov qword ptr [r13 + 296], 0
	mov dword ptr [r13 + 68], 0
	jmp .L11587e
.L1157c1:
	test ebx, ebx
	je .L11585f
	mov rsi, qword ptr [r13 + 296]
	shl ebx, 3
	xor r14d, r14d
	lea rbx, [rbx + 2*rbx]
.L1157da:
	mov rdi, qword ptr [r13 + 344]
	add rsi, r14
	mov edx, 18
	call qword ptr [r13 + 320]
	cmp rax, 18
	jne .L11584c
	mov rsi, qword ptr [r13 + 296]
	vmovdqu xmm0, xmmword ptr [rsi + r14]
	vpshufb xmm0, xmm0, xmmword ptr [rip + block_ab5b90]
	vmovdqu xmmword ptr [rsi + r14], xmm0
	movzx eax, word ptr [rsi + r14 + 16]
	movbe word ptr [rsi + r14 + 16], ax
	add r14, 24
	cmp rbx, r14
	jne .L1157da
	jmp .L11585f
.L11582b:
	mov rdi, rbx
	jmp .L115a89
.L115833:
	mov eax, dword ptr [rbp - 140]
	mov r15b, 1
	imul rbx, rax, 954437177
	shr rbx, 34
	jmp .L115632
.L11584c:
	mov qword ptr [r13 + 296], 0
	mov dword ptr [r13 + 68], 0
.L11585f:
	mov rdi, qword ptr [r13 + 344]
	mov esi, dword ptr [r13 + 240]
	xor edx, edx
	call qword ptr [r13 + 328]
	test eax, eax
	je .L115a71
.L11587e:
	lea rbx, [r13 + 320]
	test r15b, r15b
	je .L1158dd
.L11588a:
	mov eax, dword ptr [r13 + 48]
	lea ecx, [rax - 384001]
	cmp ecx, 4294591295
	jb .L11594b
	cmp byte ptr [r13 + 52], 0
	je .L11594b
	mov r12, qword ptr [rbp - 104]
	mov dword ptr [r12 + 32832], eax
	mov qword ptr [r12 + 8], r13
	mov rax, qword ptr [r13 + 56]
	mov r13, qword ptr [rbp - 152]
	mov dword ptr [r12 + 4], 2
	mov qword ptr [r12 + 32824], rax
	jmp .L1148f3
.L1158dd:
	mov rax, qword ptr [rbp - 72]
	mov rdi, qword ptr [r13 + 344]
	shr rax, 31
	mov rax, qword ptr [r13 + 328]
	je .L1159a6
	mov esi, 2147483647
	xor edx, edx
	call rax
	test eax, eax
	je .L115a71
	add qword ptr [rbp - 72], -2147483647
.L115912:
	test qword ptr [rbp - 72], -2147483648
	mov rax, qword ptr [r13 + 328]
	mov rdi, qword ptr [r13 + 344]
	je .L1159ae
	mov esi, 2147483647
	mov edx, 1
	call rax
	add qword ptr [rbp - 72], -2147483647
	test eax, eax
	jne .L115912
	jmp .L115a71
.L11594b:
	lea rax, [rip + drflac__on_read_stdio]
	cmp qword ptr [rbx], rax
	jne .L115964
	mov rdi, qword ptr [r13 + 344]
	call qword ptr [rip + fclose_ptr]
.L115964:
	mov rax, qword ptr [r13 + 40]
	mov rdi, qword ptr [r13 + 280]
	test rdi, rdi
	je .L11598b
	mov r15, qword ptr [rbp - 104]
	test rax, rax
	je .L115a9f
	mov rsi, qword ptr [r13 + 16]
	call rax
	mov rax, qword ptr [r13 + 40]
.L11598b:
	mov r15, qword ptr [rbp - 104]
	test rax, rax
	je .L115a9f
	mov rsi, qword ptr [r13 + 16]
	mov rdi, r13
	call rax
	jmp .L115a9f
.L1159a6:
	xor edx, edx
	mov rsi, qword ptr [rbp - 72]
	jmp .L1159b7
.L1159ae:
	mov rsi, qword ptr [rbp - 72]
	mov edx, 1
.L1159b7:
	call rax
	test eax, eax
	je .L115a71
	mov r15, r13
	movabs rcx, 274877907456
	lea rax, [r13 + 352]
	vpxor xmm0, xmm0, xmm0
	lea r14, [r13 + 72]
	add r15, 104
	mov qword ptr [r13 + 368], rcx
	mov qword ptr [r13 + 4472], 0
	mov qword ptr [r13 + 4488], 0
	mov dword ptr [r13 + 4496], 0
	vmovdqu xmmword ptr [rax], xmm0
.L115a0d:
	movzx esi, byte ptr [r13 + 53]
	mov rdi, rbx
	mov rdx, r14
	vzeroupper
	call drflac__read_next_flac_frame_header
	test eax, eax
	je .L115a56
	mov rdi, r13
	call drflac__decode_flac_frame
	test eax, eax
	je .L11588a
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [r15 + 96], ymm0
	vmovdqu ymmword ptr [r15 + 64], ymm0
	vmovdqu ymmword ptr [r15 + 32], ymm0
	vmovdqu ymmword ptr [r15], ymm0
	cmp eax, -100
	je .L115a0d
	jmp .L115a71
.L115a56:
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [r15 + 96], ymm0
	vmovdqu ymmword ptr [r15 + 64], ymm0
	vmovdqu ymmword ptr [r15 + 32], ymm0
	vmovdqu ymmword ptr [r15], ymm0
.L115a71:
	mov rdi, qword ptr [r13 + 280]
	test rdi, rdi
	je .L115a86
	vzeroupper
	call qword ptr [rip + free_ptr]
.L115a86:
	mov rdi, r13
.L115a89:
	vzeroupper
	call qword ptr [rip + free_ptr]
.L115a92:
	mov rdi, r12
	call qword ptr [rip + fclose_ptr]
	mov r15, qword ptr [rbp - 104]
.L115a9f:
	mov rdi, r15
	call qword ptr [rip + free_ptr]
.L115aa8:
	xor r12d, r12d
.L115aab:
	mov rax, r12
	add rsp, 4584
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L115ac0:
	mov dword ptr [rbp - 56], 4294967295
.L115ac7:
	mov rdi, qword ptr [rbp - 88]
	call qword ptr [rip + free_ptr]
.L115ad1:
	cmp dword ptr [rbp - 56], -33
	je .L11561c
	jmp .L115a92
.L115add:
	mov rdi, qword ptr [rbp - 56]
	jmp .L115a89
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size open_song_decoder, . - open_song_decoder
.endif

// Takes title and artist from ID3 metadata.
.ifndef FROM_C_read_mp3_tag_callback
	.section .text.read_mp3_tag_callback,"ax",@progbits
	.globl read_mp3_tag_callback
	.type read_mp3_tag_callback,@function
read_mp3_tag_callback:
	cmp dword ptr [rsi], 1
	ja .L115dc6
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 360
	mov r9, qword ptr [rdi]
	cmp byte ptr [r9], 0
	jne .L115db5
	mov rax, qword ptr [rdi + 16]
	mov r8, qword ptr [rsi + 8]
	mov rsi, qword ptr [rsi + 16]
	mov r13d, 128
	mov byte ptr [rbp - 400], 0
	mov byte ptr [rbp - 272], 0
	cmp rax, 128
	cmovb r13, rax
	cmp rsi, 11
	jb .L115db5
	movzx eax, word ptr [r8]
	movzx ecx, byte ptr [r8 + 2]
	xor eax, 17481
	xor ecx, 51
	or cx, ax
	jne .L115c71
	movzx r10d, byte ptr [r8 + 3]
	lea eax, [r10 - 2]
	cmp al, 2
	ja .L115c71
	movzx ecx, byte ptr [r8 + 7]
	movzx eax, byte ptr [r8 + 6]
	movzx edx, byte ptr [r8 + 9]
	mov r14d, 10
	and ecx, 127
	and eax, 127
	and edx, 127
	shl eax, 21
	shl ecx, 14
	or ecx, eax
	movzx eax, byte ptr [r8 + 8]
	or rcx, rdx
	and eax, 127
	shl eax, 7
	lea rbx, [rax + rcx + 10]
	cmp rbx, rsi
	cmovae rbx, rsi
	xor eax, eax
	cmp r10b, 2
	setne al
	lea rax, [4*rax + 6]
	mov qword ptr [rbp - 56], rax
	je .L115c61
	movzx eax, byte ptr [r8 + 5]
	and al, 64
	je .L115c61
	cmp rbx, 14
	jb .L115c61
	movzx eax, byte ptr [r8 + 10]
	cmp r10b, 3
	jne .L115c15
	movzx ecx, byte ptr [r8 + 11]
	shl eax, 24
	shl ecx, 16
	or ecx, eax
	movzx eax, byte ptr [r8 + 12]
	shl eax, 8
	or eax, ecx
	movzx ecx, byte ptr [r8 + 13]
	lea r14, [rax + rcx + 4]
	jmp .L115c5d
.L115c15:
	movzx ecx, word ptr [r8 + 11]
	vmovd xmm0, ecx
	vpmovzxbw xmm0, xmm0
	vpinsrb xmm0, xmm0, eax, 1
	vpinsrb xmm0, xmm0, byte ptr [r8 + 13], 3
	vpand xmm0, xmm0, xmmword ptr [rip + audio_decode_block_ab6c10]
	vpmovzxbd xmm0, xmm0
	vpsllvd xmm0, xmm0, xmmword ptr [rip + audio_decode_block_ab65e0]
	vpshufd xmm1, xmm0, 238
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vmovd r14d, xmm0
.L115c5d:
	add r14, 10
.L115c61:
	mov rax, qword ptr [rbp - 56]
	add rax, r14
	cmp rax, rbx
	jbe .L115dc7
.L115c71:
	xor eax, eax
.L115c73:
	test al, al
	setne cl
	cmp rsi, 128
	setb dl
	or dl, cl
	jne .L115d8c
	movzx eax, word ptr [r8 + rsi - 128]
	movzx ecx, byte ptr [r8 + rsi - 126]
	xor eax, 16724
	xor ecx, 71
	or cx, ax
	jne .L115db5
	vpxor xmm0, xmm0, xmm0
	add r8, rsi
	lea r12, [rbp - 272]
	mov r14, rdi
	lea rdx, [rbp - 144]
	mov ecx, 31
	mov rsi, r13
	mov qword ptr [rbp - 48], r9
	lea r15, [rbp - 143]
	vmovdqa xmmword ptr [rbp - 144], xmm0
	mov rdi, r12
	mov rbx, r8
	vmovups xmm0, xmmword ptr [r8 - 125]
	vmovups xmm1, xmmword ptr [r8 - 111]
	vmovups xmmword ptr [rbp - 129], xmm1
	vmovups xmmword ptr [rbp - 143], xmm0
	call decode_id3_text
	mov rdi, r12
	call qword ptr [rip + strlen_ptr]
	test rax, rax
	je .L115d26
.L115d0f:
	cmp byte ptr [rbp + rax - 273], 32
	jne .L115d26
	mov byte ptr [rbp + rax - 273], 0
	dec rax
	jne .L115d0f
.L115d26:
	vmovdqu xmm0, xmmword ptr [rbx - 95]
	vmovdqu xmm1, xmmword ptr [rbx - 81]
	lea rdx, [rbp - 144]
	mov ecx, 31
	mov rsi, r13
	vmovdqu xmmword ptr [r15 + 14], xmm1
	vmovdqu xmmword ptr [r15], xmm0
	lea r15, [rbp - 400]
	mov rdi, r15
	call decode_id3_text
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	test rax, rax
	je .L115d7e
.L115d67:
	cmp byte ptr [rbp + rax - 401], 32
	jne .L115d7e
	mov byte ptr [rbp + rax - 401], 0
	dec rax
	jne .L115d67
.L115d7e:
	movzx eax, byte ptr [rbp - 272]
	mov r9, qword ptr [rbp - 48]
	mov rdi, r14
.L115d8c:
	test al, al
	je .L115db5
	mov r14, qword ptr [rip + strcpy_ptr]
	mov r15, rdi
	lea rsi, [rbp - 272]
	mov rdi, r9
	call r14
	mov rdi, qword ptr [r15 + 8]
	lea rsi, [rbp - 400]
	call r14
.L115db5:
	add rsp, 360
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L115dc6:
	ret
.L115dc7:
	xor edx, edx
	cmp r10b, 2
	lea rcx, [rip + aTt2]
	lea r11, [rip + aTit2]
	mov qword ptr [rbp - 48], r9
	lea r9, [rip + aTpe1]
	mov qword ptr [rbp - 80], rsi
	mov qword ptr [rbp - 64], r13
	mov qword ptr [rbp - 112], r10
	mov qword ptr [rbp - 104], r8
	cmove r11, rcx
	lea rcx, [rip + aTp1]
	setne dl
	cmove r9, rcx
	add rdx, 3
	mov qword ptr [rbp - 96], r11
	mov qword ptr [rbp - 88], r9
	mov qword ptr [rbp - 72], rdx
	jmp .L115e4e
.L115e1a:
	add r13, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 64]
	mov rcx, r12
	mov rdx, r13
	call decode_id3_text
.L115e2d:
	mov rax, qword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 104]
	mov r10, qword ptr [rbp - 112]
	mov rdi, r15
	add r14, rax
	add r14, r12
	add rax, r14
	cmp rax, rbx
	ja .L115f27
.L115e4e:
	cmp byte ptr [r8 + r14], 0
	je .L115f27
	lea r13, [r8 + r14]
	cmp r10b, 2
	jne .L115e7c
	movzx ecx, byte ptr [r13 + 4]
	movzx edx, byte ptr [r13 + 3]
	shl edx, 16
	shl ecx, 8
	or ecx, edx
	movzx edx, byte ptr [r13 + 5]
	jmp .L115ecd
.L115e7c:
	movzx ecx, byte ptr [r13 + 4]
	cmp r10b, 3
	jne .L115ea5
	movzx edx, byte ptr [r13 + 5]
	shl ecx, 24
	shl edx, 16
	or edx, ecx
	movzx ecx, byte ptr [r13 + 6]
	shl ecx, 8
	or ecx, edx
	movzx edx, byte ptr [r13 + 7]
	jmp .L115ecd
.L115ea5:
	movzx edx, byte ptr [r13 + 5]
	and ecx, 127
	shl ecx, 21
	and edx, 127
	shl edx, 14
	or edx, ecx
	movzx ecx, byte ptr [r13 + 6]
	and ecx, 127
	shl ecx, 7
	or ecx, edx
	movzx edx, byte ptr [r13 + 7]
	and dl, 127
.L115ecd:
	movzx r12d, dl
	mov rdx, rbx
	or r12, rcx
	sub rdx, rax
	cmp r12, rdx
	ja .L115f27
	mov rsi, qword ptr [rbp - 96]
	mov rdx, qword ptr [rbp - 72]
	mov r15, rdi
	mov rdi, r13
	call qword ptr [rip + memcmp_ptr]
	lea rdi, [rbp - 272]
	test eax, eax
	je .L115e1a
	mov rsi, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 72]
	mov rdi, r13
	call qword ptr [rip + memcmp_ptr]
	lea rdi, [rbp - 400]
	test eax, eax
	jne .L115e2d
	jmp .L115e1a
.L115f27:
	movzx eax, byte ptr [rbp - 272]
	mov r13, qword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 80]
	jmp .L115c73
	int3
	.size read_mp3_tag_callback, . - read_mp3_tag_callback
.endif

// Closes and frees a song decoder of any format.
.ifndef FROM_C_close_song_decoder
	.section .text.close_song_decoder,"ax",@progbits
	.globl close_song_decoder
	.type close_song_decoder,@function
close_song_decoder:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov eax, dword ptr [rdi]
	mov rbx, rdi
	cmp eax, 3
	je .L116027
	cmp eax, 2
	je .L115fc7
	cmp eax, 1
	jne .L11606f
	lea rax, [rip + drmp3__on_read_stdio]
	cmp qword ptr [rbx + 23368], rax
	jne .L115f94
	mov rdi, qword ptr [rbx + 23392]
	test rdi, rdi
	je .L115f94
	call qword ptr [rip + fclose_ptr]
	mov qword ptr [rbx + 23392], 0
.L115f94:
	mov rdi, qword ptr [rbx + 32768]
	test rdi, rdi
	je .L115fb5
	mov rax, qword ptr [rbx + 23432]
	test rax, rax
	je .L115fb5
	mov rsi, qword ptr [rbx + 23408]
	call rax
.L115fb5:
	mov rdi, qword ptr [rbx + 32808]
.L115fbc:
	call qword ptr [rip + free_ptr]
	jmp .L1160d1
.L115fc7:
	mov r14, qword ptr [rbx + 8]
	test r14, r14
	je .L1160d1
	lea rax, [rip + drflac__on_read_stdio]
	cmp qword ptr [r14 + 320], rax
	jne .L115ff1
	mov rdi, qword ptr [r14 + 344]
	call qword ptr [rip + fclose_ptr]
.L115ff1:
	mov rdi, qword ptr [r14 + 280]
	test rdi, rdi
	je .L11600c
	mov rax, qword ptr [r14 + 40]
	test rax, rax
	je .L11600c
	mov rsi, qword ptr [r14 + 16]
	call rax
.L11600c:
	mov rax, qword ptr [r14 + 40]
	test rax, rax
	je .L1160d1
	mov rsi, qword ptr [r14 + 16]
	mov rdi, r14
	call rax
	jmp .L1160d1
.L116027:
	mov rax, qword ptr [rbx + 32]
	test rax, rax
	je .L116092
	cmp dword ptr [rbx + 200], 0
	je .L1160ad
	mov edx, dword ptr [rbx + 96]
	mov esi, 1
	mov ecx, 7
	test edx, edx
	cmove ecx, esi
	cmp edx, 3
	cmove ecx, esi
	and ecx, dword ptr [rbx + 160]
	je .L1160ad
	mov qword ptr [rbp - 24], 0
	mov edx, ecx
	lea rsi, [rbp - 24]
	mov rdi, qword ptr [rbx + 56]
	call rax
	jmp .L1160ad
.L11606f:
	mov r14, qword ptr [rbx + 16]
	test r14, r14
	je .L1160d1
	mov rdi, r14
	call vorbis_deinit
	cmp qword ptr [r14 + 152], 0
	jne .L1160d1
	mov rdi, r14
	jmp .L115fbc
.L116092:
	mov rdi, qword ptr [rbx + 208]
	test rdi, rdi
	je .L1160ad
	mov rax, qword ptr [rbx + 88]
	test rax, rax
	je .L1160ad
	mov rsi, qword ptr [rbx + 64]
	call rax
.L1160ad:
	lea rax, [rip + drwav__on_read_stdio]
	cmp qword ptr [rbx + 24], rax
	je .L1160c7
	lea rax, [rip + drwav__on_write_stdio]
	cmp qword ptr [rbx + 32], rax
	jne .L1160d1
.L1160c7:
	mov rdi, qword ptr [rbx + 56]
	call qword ptr [rip + fclose_ptr]
.L1160d1:
	mov rdi, rbx
	call qword ptr [rip + free_ptr]
	add rsp, 16
	pop rbx
	pop r14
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
	.size close_song_decoder, . - close_song_decoder
.endif

// Decodes the next 16 bit samples from any supported format.
.ifndef FROM_C_read_song_samples
	.section .text.read_song_samples,"ax",@progbits
	.globl read_song_samples
	.type read_song_samples,@function
read_song_samples:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 4640
	mov eax, dword ptr [rdi]
	mov r14, rsi
	mov rbx, rdi
	mov dword ptr [rsp + 20], edx
	cmp eax, 4
	je .L118093
	cmp eax, 2
	jne .L1180b2
	mov r13, qword ptr [rbx + 8]
	vpbroadcastq ymm7, qword ptr [rip + long_aee580]
	vpbroadcastq ymm8, qword ptr [rip + audio_decode_long_aeec30]
	vpbroadcastq ymm9, qword ptr [rip + long_aeebd8]
	vpbroadcastq ymm6, qword ptr [rip + audio_decode_long_aee460]
	vmovdqa xmm11, xmmword ptr [rip + audio_decode_block_ab7b50]
	xor r8d, r8d
	mov qword ptr [rsp + 328], rbx
	movzx edi, byte ptr [r13 + 52]
	cmp edi, 2
	mov byte ptr [rsp + 19], dil
	vmovdqa ymmword ptr [rsp + 448], ymm7
	vmovdqa ymmword ptr [rsp + 416], ymm8
	vmovdqa ymmword ptr [rsp + 384], ymm9
	vmovdqa ymmword ptr [rsp + 32], ymm6
	setae r8b
	add edi, edi
	xor r12d, r12d
	add r8d, r8d
	mov qword ptr [rsp + 352], rdi
	lea r9, [rsp + r8 + 512]
	mov qword ptr [rsp + 344], r8
	mov qword ptr [rsp + 336], r9
	jmp .L1161cd
	nop dword ptr [rax]
.L1161c0:
	cmp r10d, 256
	jb .L1180e8
.L1161cd:
	mov eax, dword ptr [rsp + 20]
	mov r10d, eax
	sub r10d, r12d
	jle .L1180e8
	cmp byte ptr [r13 + 53], 32
	ja .L11833b
	cmp r10d, 256
	mov eax, 256
	lea rbx, [rsp + 512]
	mov qword ptr [rsp + 152], 0
	cmovge r10d, eax
.L11620c:
	mov r9d, dword ptr [r13 + 96]
	test r9, r9
	je .L116330
	movsx rcx, byte ptr [r13 + 90]
	cmp rcx, 11
	jge .L1182cc
	movzx r8d, word ptr [r13 + 88]
	mov rdx, r9
	lea rax, [rip + data_3483a9a]
	mov qword ptr [rsp + 376], r10
	mov qword ptr [rsp + 368], r9
	movzx esi, byte ptr [rcx + rax]
	sub r8d, r9d
	cmp r10, r9
	cmovb rdx, r10
	cmp byte ptr [r13 + 53], 32
	mov qword ptr [rsp + 360], rsi
	jne .L1163a0
	movzx eax, byte ptr [r13 + 52]
	cmp rax, 2
	jne .L11643e
	lea eax, [rcx - 1]
	cmp al, 9
	ja .L118316
	movzx eax, al
	mov esi, 897
	bt esi, eax
	jae .L118316
	movzx esi, byte ptr [r13 + 105]
	movzx edi, byte ptr [r13 + 121]
	lea r9, [rbx + 2]
	mov r10, rdx
	jmp .L1162d3
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1162b0:
	add rax, r11
.L1162b3:
	shr eax, 16
	shr r11d, 16
	inc r8
	mov word ptr [r9 - 2], ax
	mov word ptr [r9], r11w
	add r9, 4
	dec r10
	je .L116530
.L1162d3:
	mov rax, qword ptr [r13 + 112]
	mov r11, qword ptr [r13 + 128]
	shlx rax, qword ptr [rax + 8*r8], rsi
	shlx r11, qword ptr [r11 + 8*r8], rdi
	cmp cl, 10
	je .L116310
	movzx r15d, cl
	cmp r15d, 9
	je .L1162b0
	cmp r15d, 8
	jne .L1162b3
	mov r15, rax
	sub r15, r11
	mov r11, r15
	jmp .L1162b3
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L116310:
	mov r15d, r11d
	and r15d, 1
	lea r15, [r15 + 2*rax]
	lea rax, [r15 + r11]
	sub r15, r11
	shr r15
	shr rax
	mov r11, r15
	jmp .L1162b3
	nop dword ptr [rax]
.L116330:
	mov r15, r10
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L116340:
	movzx esi, byte ptr [r13 + 53]
	lea rdi, [r13 + 320]
	lea rdx, [r13 + 72]
	vzeroupper
	call drflac__read_next_flac_frame_header
	test eax, eax
	je .L117f70
	mov rdi, r13
	call drflac__decode_flac_frame
	test eax, eax
	je .L11649d
	lea rcx, [r13 + 104]
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rcx + 96], ymm0
	vmovdqu ymmword ptr [rcx + 64], ymm0
	vmovdqu ymmword ptr [rcx + 32], ymm0
	vmovdqu ymmword ptr [rcx], ymm0
	cmp eax, -100
	je .L116340
	jmp .L117f8b
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1163a0:
	movzx eax, byte ptr [r13 + 91]
	cmp eax, 32
	jae .L1182f1
	mov r11d, 32
	sub r11d, eax
	mov eax, 1794
	bt rax, rcx
	jae .L1164bc
	movzx eax, cl
	dec eax
	cmp eax, 9
	ja .L118385
	lea r9, [rip + jpt_1163FA]
	mov rcx, qword ptr [r13 + 128]
	mov r15, qword ptr [r13 + 112]
	movsxd rax, dword ptr [r9 + 4*rax]
	lea rsi, [r15 + 4*r8]
	mov qword ptr [rsp + 24], rcx
	lea rdi, [rcx + 4*r8]
	add rax, r9
	jmp rax
	movzx eax, byte ptr [r13 + 105]
	vmovd xmm1, r11d
	mov rcx, rdx
	shr rcx, 2
	vpbroadcastd xmm1, xmm1
	vmovd xmm0, eax
	vpinsrb xmm0, xmm0, byte ptr [r13 + 121], 1
	vpmovzxbd xmm0, xmm0
	vpaddd xmm4, xmm1, xmm0
	je .L117060
	cmp rdx, 32
	jae .L116c23
	xor r11d, r11d
	jmp .L11700f
.L11643e:
	lea ecx, [rax + rax]
	mov rsi, rbx
	xor edi, edi
	jmp .L11645f
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L116450:
	inc rdi
	add rsi, rcx
	cmp rdi, rdx
	je .L116530
.L11645f:
	test rax, rax
	je .L116450
	xor r9d, r9d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L116470:
	lea r10, [8*r8]
	add r10, qword ptr [r13 + 8*r9 + 112]
	movzx r11d, byte ptr [r13 + 8*r9 + 105]
	shlx r10, qword ptr [r10 + 8*rdi], r11
	shr r10d, 16
	mov word ptr [rsi + r9], r10w
	add r9, 2
	cmp rcx, r9
	jne .L116470
	jmp .L116450
.L11649d:
	vmovdqa ymm6, ymmword ptr [rsp + 32]
	vmovdqa xmm11, xmmword ptr [rip + audio_decode_block_ab7b50]
	mov r10, r15
	test r10, r10
	jne .L11620c
	jmp .L117f99
.L1164bc:
	cmp sil, 2
	mov eax, 1
	lea ecx, [rsi + rsi]
	cmovae eax, esi
	mov rsi, rbx
	xor edi, edi
	add eax, eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1164e0:
	xor r9d, r9d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1164f0:
	lea r10, [4*r8]
	movzx r15d, byte ptr [r13 + 8*r9 + 105]
	add r10, qword ptr [r13 + 8*r9 + 112]
	add r15d, r11d
	shlx r10d, dword ptr [r10 + 4*rdi], r15d
	shr r10d, 16
	mov word ptr [rsi + r9], r10w
	add r9, 2
	cmp rax, r9
	jne .L1164f0
	inc rdi
	add rsi, rcx
	cmp rdi, rdx
	jne .L1164e0
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L116530:
	mov rax, qword ptr [rsp + 360]
	mov r10, qword ptr [rsp + 376]
	add qword ptr [rsp + 152], rdx
	add qword ptr [r13 + 232], rdx
	imul rax, rdx
	sub r10, rdx
	lea rbx, [rbx + 2*rax]
	mov rax, qword ptr [rsp + 368]
	sub eax, edx
	mov dword ptr [r13 + 96], eax
	test r10, r10
	jne .L11620c
	jmp .L117f99
	movzx eax, byte ptr [r13 + 105]
	add eax, r11d
	mov dword ptr [rsp + 64], eax
	cmp eax, 32
	jne .L116619
	movzx ecx, byte ptr [r13 + 121]
	add ecx, r11d
	cmp ecx, 31
	ja .L118360
	cmp rdx, 4
	jae .L11726b
	xor esi, esi
	jmp .L117f59
	mov r10, rdx
	shr r10, 2
	je .L116be0
	movzx eax, byte ptr [r13 + 105]
	movzx ecx, byte ptr [r13 + 121]
	lea r9d, [r11 - 1]
	vmovd xmm2, r9d
	vmovd xmm0, eax
	vmovd xmm1, ecx
	cmp rdx, 32
	jae .L1166a1
	xor ecx, ecx
	jmp .L116b52
	movzx eax, byte ptr [r13 + 121]
	add eax, r11d
	mov dword ptr [rsp + 64], eax
	cmp eax, 32
	jne .L11665d
	movzx ecx, byte ptr [r13 + 105]
	add ecx, r11d
	cmp ecx, 31
	ja .L118360
	cmp rdx, 4
	jae .L117280
	xor edi, edi
	jmp .L117f39
.L116619:
	movzx eax, byte ptr [r13 + 121]
	mov r10d, dword ptr [rsp + 64]
	mov rcx, rdx
	shr rcx, 2
	add eax, r11d
	mov dword ptr [rsp + 160], eax
	test rcx, rcx
	je .L1176f7
	vmovd xmm1, dword ptr [rsp + 160]
	vmovd xmm0, r10d
	cmp rdx, 32
	jae .L117295
	xor r11d, r11d
	jmp .L11769b
.L11665d:
	movzx eax, byte ptr [r13 + 105]
	mov r10d, dword ptr [rsp + 64]
	mov rcx, rdx
	shr rcx, 2
	add eax, r11d
	mov dword ptr [rsp + 160], eax
	test rcx, rcx
	je .L117c47
	vmovd xmm0, dword ptr [rsp + 160]
	vmovd xmm1, r10d
	cmp rdx, 32
	jae .L1177ec
	xor r11d, r11d
	jmp .L117bea
.L1166a1:
	mov r9, rdx
	mov ecx, r10d
	vmovdqa xmmword ptr [rsp + 128], xmm0
	vpbroadcastd ymm0, xmm0
	vpbroadcastd ymm3, xmm1
	vmovdqa xmmword ptr [rsp + 112], xmm1
	vpbroadcastd ymm1, xmm2
	mov rax, r10
	xor r10d, r10d
	vmovdqa xmmword ptr [rsp + 496], xmm2
	shr r9, 5
	and ecx, 1073741816
	shl r9, 7
	vmovdqa ymmword ptr [rsp + 192], ymm0
	vmovdqa ymmword ptr [rsp + 64], ymm3
	vmovdqa ymmword ptr [rsp + 160], ymm1
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L116700:
	vmovdqu ymm10, ymmword ptr [rsi + r10 + 64]
	vmovdqa ymm3, ymmword ptr [rsp + 448]
	vmovdqu ymm11, ymmword ptr [rsi + r10 + 96]
	vmovdqu ymm9, ymmword ptr [rsi + r10 + 32]
	vmovdqu xmm12, xmmword ptr [rsi + r10]
	vmovdqu xmm13, xmmword ptr [rsi + r10 + 16]
	vmovdqa ymm5, ymmword ptr [rsp + 416]
	vmovdqu ymm7, ymmword ptr [rsi + r10]
	vmovdqu xmm15, xmmword ptr [rsi + r10 + 48]
	vpermd ymm6, ymm3, ymm11
	vpermd ymm8, ymm3, ymm10
	vpermd ymm14, ymm3, ymm9
	vpermd ymm1, ymm5, ymm7
	vpblendd ymm6, ymm8, ymm6, 192
	vpunpckldq xmm8, xmm12, xmm13
	vpblendd xmm8, xmm8, xmm14, 12
	vpermd ymm14, ymm5, ymm10
	vpblendd ymm0, ymm8, ymm6, 240
	vpermd ymm8, ymm5, ymm11
	vmovdqa ymmword ptr [rsp + 288], ymm0
	vpblendd ymm8, ymm14, ymm8, 192
	vmovdqu xmm14, xmmword ptr [rsi + r10 + 32]
	vpunpckldq xmm0, xmm14, xmm15
	vpblendd xmm0, xmm1, xmm0, 12
	vpblendd ymm0, ymm0, ymm8, 240
	vmovdqa ymm8, ymmword ptr [rsp + 32]
	vmovdqa ymmword ptr [rsp + 224], ymm0
	vmovdqa ymm0, ymmword ptr [rsp + 384]
	vpermd ymm7, ymm8, ymm7
	vpermd ymm2, ymm0, ymm11
	vpermd ymm1, ymm0, ymm10
	vpermd ymm9, ymm0, ymm9
	vpblendd ymm2, ymm1, ymm2, 192
	vpunpckhdq xmm1, xmm12, xmm13
	vpblendd xmm1, xmm1, xmm9, 12
	vpblendd ymm9, ymm1, ymm2, 240
	vpermd ymm2, ymm8, ymm11
	vpermd ymm1, ymm8, ymm10
	vmovdqu ymm11, ymmword ptr [rdi + r10 + 64]
	vmovdqu ymm10, ymmword ptr [rdi + r10]
	vpblendd ymm2, ymm1, ymm2, 192
	vpunpckhdq xmm1, xmm14, xmm15
	vmovdqu xmm14, xmmword ptr [rdi + r10 + 16]
	vmovdqu xmm15, xmmword ptr [rdi + r10 + 32]
	vpblendd xmm1, xmm7, xmm1, 12
	vmovdqu ymm7, ymmword ptr [rdi + r10 + 32]
	vpblendd ymm1, ymm1, ymm2, 240
	vmovdqa ymmword ptr [rsp + 256], ymm1
	vmovdqu ymm1, ymmword ptr [rdi + r10 + 96]
	vpermd ymm13, ymm3, ymm11
	vpermd ymm6, ymm5, ymm10
	vpermd ymm10, ymm8, ymm10
	vpermd ymm12, ymm3, ymm1
	vpermd ymm3, ymm3, ymm7
	vpblendd ymm12, ymm13, ymm12, 192
	vmovdqu xmm13, xmmword ptr [rdi + r10]
	vpunpckldq xmm2, xmm13, xmm14
	vpblendd xmm2, xmm2, xmm3, 12
	vpermd ymm3, ymm5, ymm1
	vpblendd ymm2, ymm2, ymm12, 240
	vpermd ymm12, ymm5, ymm11
	vmovdqa ymm5, ymmword ptr [rsp + 288]
	vpblendd ymm3, ymm12, ymm3, 192
	vmovdqu xmm12, xmmword ptr [rdi + r10 + 48]
	vpunpckldq xmm4, xmm15, xmm12
	vpblendd xmm4, xmm6, xmm4, 12
	vpermd ymm6, ymm0, ymm11
	vpblendd ymm3, ymm4, ymm3, 240
	vpermd ymm4, ymm0, ymm1
	vpermd ymm0, ymm0, ymm7
	vpermd ymm1, ymm8, ymm1
	vpblendd ymm4, ymm6, ymm4, 192
	vpunpckhdq xmm6, xmm13, xmm14
	vmovdqa xmm13, xmmword ptr [rip + audio_decode_block_ab83b0]
	vmovdqa xmm14, xmmword ptr [rip + audio_decode_block_ab6130]
	vpblendd xmm0, xmm6, xmm0, 12
	vpblendd ymm0, ymm0, ymm4, 240
	vpermd ymm4, ymm8, ymm11
	vmovdqa ymm11, ymmword ptr [rip + audio_decode_block_ae8b00]
	vpblendd ymm1, ymm4, ymm1, 192
	vpunpckhdq xmm4, xmm15, xmm12
	vmovdqa ymm15, ymmword ptr [rsp + 192]
	vmovdqa ymm12, ymmword ptr [rip + audio_decode_block_aebc00]
	vpblendd xmm4, xmm10, xmm4, 12
	vpblendd ymm1, ymm4, ymm1, 240
	vpsllvd ymm6, ymm5, ymm15
	vmovdqa ymm5, ymmword ptr [rsp + 224]
	vpsllvd ymm9, ymm9, ymm15
	vpaddd ymm4, ymm6, ymm6
	vpbroadcastd ymm6, dword ptr [rip + int_aedf08]
	vpaddd ymm9, ymm9, ymm9
	vpsllvd ymm7, ymm5, ymm15
	vmovdqa ymm5, ymmword ptr [rsp + 64]
	vpaddd ymm8, ymm7, ymm7
	vmovdqa ymm7, ymmword ptr [rsp + 256]
	vpsllvd ymm2, ymm2, ymm5
	vpsllvd ymm3, ymm3, ymm5
	vpsllvd ymm0, ymm0, ymm5
	vpsllvd ymm1, ymm1, ymm5
	vmovdqa ymm5, ymmword ptr [rsp + 160]
	vpsllvd ymm7, ymm7, ymm15
	vpand ymm10, ymm2, ymm6
	vpor ymm4, ymm10, ymm4
	vpand ymm10, ymm3, ymm6
	vpor ymm8, ymm10, ymm8
	vpand ymm10, ymm0, ymm6
	vpand ymm6, ymm1, ymm6
	vpaddd ymm7, ymm7, ymm7
	vpor ymm9, ymm10, ymm9
	vmovdqa ymm10, ymmword ptr [rip + audio_decode_block_aea2c0]
	vpor ymm6, ymm6, ymm7
	vpaddd ymm7, ymm4, ymm2
	vpsubd ymm2, ymm4, ymm2
	vpaddd ymm4, ymm8, ymm3
	vpsubd ymm3, ymm8, ymm3
	vpaddd ymm8, ymm9, ymm0
	vpsubd ymm0, ymm9, ymm0
	vpsllvd ymm4, ymm4, ymm5
	vpsllvd ymm3, ymm3, ymm5
	vpsllvd ymm2, ymm2, ymm5
	vpsllvd ymm7, ymm7, ymm5
	vpaddd ymm9, ymm6, ymm1
	vpsubd ymm1, ymm6, ymm1
	vpsllvd ymm0, ymm0, ymm5
	vpsllvd ymm1, ymm1, ymm5
	vpsrld ymm3, ymm3, 16
	vpsrld ymm4, ymm4, 16
	vpsrld ymm2, ymm2, 16
	vpsrld ymm0, ymm0, 16
	vpackusdw ymm6, ymm4, ymm3
	vpsrld ymm3, ymm7, 16
	vpsrld ymm1, ymm1, 16
	vpackusdw ymm7, ymm3, ymm2
	vpsllvd ymm3, ymm9, ymm5
	vpsllvd ymm2, ymm8, ymm5
	vmovdqa ymm5, ymmword ptr [rip + audio_decode_block_aed800]
	vpshufb xmm9, xmm7, xmm13
	vpsrld ymm3, ymm3, 16
	vpsrld ymm2, ymm2, 16
	vpackusdw ymm0, ymm2, ymm0
	vpackusdw ymm1, ymm3, ymm1
	vpermq ymm2, ymm1, 68
	vpermq ymm4, ymm0, 68
	vpermq ymm0, ymm0, 238
	vpermq ymm1, ymm1, 238
	vpshufb ymm3, ymm2, ymm11
	vpshufb ymm8, ymm4, ymm12
	vpshufb ymm2, ymm2, ymm10
	vpblendd ymm3, ymm8, ymm3, 136
	vpshufb xmm8, xmm6, xmm13
	vpshufb ymm4, ymm4, ymm5
	vpunpckldq xmm8, xmm9, xmm8
	vpblendd ymm2, ymm4, ymm2, 136
	vpshufb xmm4, xmm6, xmm14
	vmovdqa ymm9, ymmword ptr [rip + audio_decode_block_aebc20]
	vpermq ymm8, ymm8, 212
	vpblendd ymm3, ymm8, ymm3, 204
	vpshufb xmm8, xmm7, xmm14
	vpunpckldq xmm4, xmm8, xmm4
	vpshufb ymm8, ymm0, ymm5
	vmovdqa ymm5, ymmword ptr [rip + audio_decode_block_aeb120]
	vpshufb ymm0, ymm0, ymm12
	vmovdqu ymmword ptr [rbx + r10 + 32], ymm3
	vpermq ymm4, ymm4, 212
	vpblendd ymm2, ymm4, ymm2, 204
	vpshufb ymm4, ymm1, ymm10
	vpshufb ymm1, ymm1, ymm11
	vpblendd ymm4, ymm8, ymm4, 136
	vpshufb ymm8, ymm6, ymm9
	vpshufb ymm9, ymm7, ymm9
	vpblendd ymm0, ymm0, ymm1, 136
	vmovdqu ymmword ptr [rbx + r10], ymm2
	vpblendd ymm8, ymm9, ymm8, 170
	vpermq ymm8, ymm8, 246
	vpshufb ymm1, ymm6, ymm5
	vpshufb ymm5, ymm7, ymm5
	vpblendd ymm4, ymm8, ymm4, 204
	vpblendd ymm1, ymm5, ymm1, 170
	vmovdqu ymmword ptr [rbx + r10 + 64], ymm4
	vpermq ymm1, ymm1, 246
	vpblendd ymm0, ymm1, ymm0, 204
	vmovdqu ymmword ptr [rbx + r10 + 96], ymm0
	sub r10, -128
	cmp r9, r10
	jne .L116700
	vmovdqa ymm6, ymmword ptr [rsp + 32]
	vmovdqa xmm11, xmmword ptr [rip + audio_decode_block_ab7b50]
	vmovdqa xmm0, xmmword ptr [rsp + 128]
	vmovdqa xmm1, xmmword ptr [rsp + 112]
	vmovdqa xmm2, xmmword ptr [rsp + 496]
	mov r10, rax
	cmp rax, rcx
	je .L116be0
.L116b52:
	mov rax, r10
	vpbroadcastd ymm2, xmm2
	vpbroadcastd xmm0, xmm0
	vpbroadcastd xmm1, xmm1
	sub rax, rcx
	shl rcx, 4
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L116b70:
	vmovdqu xmm3, xmmword ptr [rsi + rcx]
	vmovdqu xmm4, xmmword ptr [rdi + rcx]
	vpbroadcastd xmm5, dword ptr [rip + int_aedf08]
	vpsllvd xmm3, xmm3, xmm0
	vpsllvd xmm4, xmm4, xmm1
	vpand xmm5, xmm4, xmm5
	vpaddd xmm3, xmm3, xmm3
	vpermq ymm4, ymm4, 216
	vpor xmm3, xmm5, xmm3
	vpermq ymm3, ymm3, 216
	vpshufd ymm4, ymm4, 80
	vpshufd ymm3, ymm3, 80
	vpaddd ymm5, ymm3, ymm4
	vpsubd ymm3, ymm3, ymm4
	vpblendd ymm3, ymm5, ymm3, 170
	vpsllvd ymm3, ymm3, ymm2
	vpsrld ymm3, ymm3, 16
	vextracti128 xmm4, ymm3, 1
	vpackusdw xmm3, xmm3, xmm4
	vmovdqu xmmword ptr [rbx + rcx], xmm3
	add rcx, 16
	dec rax
	jne .L116b70
.L116be0:
	mov ecx, edx
	and ecx, -4
	cmp rcx, rdx
	je .L116530
	mov rax, rcx
	mov qword ptr [rsp + 288], r15
	movzx r9d, byte ptr [r13 + 105]
	movzx r15d, byte ptr [r13 + 121]
	or rax, 1
	cmp rdx, rax
	cmova rax, rdx
	sub rax, rcx
	cmp rax, 8
	jae .L11713c
	mov r10d, r15d
	jmp .L117220
.L116c23:
	mov r9, rdx
	vpshufd xmm2, xmm4, 85
	mov r11d, ecx
	vpbroadcastd ymm0, xmm4
	xor r10d, r10d
	vmovdqa xmmword ptr [rsp + 64], xmm4
	shr r9, 5
	vpbroadcastd ymm1, xmm2
	and r11d, 1073741816
	shl r9, 7
	vmovdqa ymmword ptr [rsp + 224], ymm0
	vmovdqa ymmword ptr [rsp + 192], ymm1
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L116c70:
	vmovdqu ymm7, ymmword ptr [rsi + r10 + 64]
	vmovdqa ymm0, ymmword ptr [rsp + 448]
	vmovdqu ymm8, ymmword ptr [rsi + r10 + 96]
	vmovdqu ymm5, ymmword ptr [rsi + r10 + 32]
	vmovdqu xmm9, xmmword ptr [rsi + r10]
	vmovdqu xmm10, xmmword ptr [rsi + r10 + 16]
	vmovdqu ymm6, ymmword ptr [rsi + r10]
	vmovdqu xmm11, xmmword ptr [rsi + r10 + 32]
	vmovdqa ymm2, ymmword ptr [rsp + 32]
	vpermd ymm3, ymm0, ymm8
	vpermd ymm4, ymm0, ymm7
	vpermd ymm12, ymm0, ymm5
	vpblendd ymm3, ymm4, ymm3, 192
	vpunpckldq xmm4, xmm9, xmm10
	vpunpckhdq xmm9, xmm9, xmm10
	vmovdqu ymm10, ymmword ptr [rdi + r10 + 32]
	vpblendd xmm4, xmm4, xmm12, 12
	vpblendd ymm1, ymm4, ymm3, 240
	vmovdqa ymm3, ymmword ptr [rsp + 416]
	vmovdqa ymmword ptr [rsp + 288], ymm1
	vpermd ymm4, ymm3, ymm8
	vpermd ymm12, ymm3, ymm7
	vpermd ymm14, ymm3, ymm6
	vpermd ymm6, ymm2, ymm6
	vpblendd ymm4, ymm12, ymm4, 192
	vmovdqu xmm12, xmmword ptr [rsi + r10 + 48]
	vpunpckldq xmm13, xmm11, xmm12
	vpblendd xmm13, xmm14, xmm13, 12
	vpblendd ymm1, ymm13, ymm4, 240
	vmovdqa ymm4, ymmword ptr [rsp + 384]
	vmovdqa ymmword ptr [rsp + 256], ymm1
	vpermd ymm13, ymm4, ymm8
	vpermd ymm14, ymm4, ymm7
	vpermd ymm8, ymm2, ymm8
	vpermd ymm7, ymm2, ymm7
	vpermd ymm5, ymm4, ymm5
	vpblendd ymm7, ymm7, ymm8, 192
	vpunpckhdq xmm8, xmm11, xmm12
	vmovdqu ymm11, ymmword ptr [rdi + r10 + 96]
	vpblendd xmm5, xmm9, xmm5, 12
	vpblendd ymm13, ymm14, ymm13, 192
	vmovdqu xmm14, xmmword ptr [rdi + r10 + 32]
	vpblendd xmm6, xmm6, xmm8, 12
	vmovdqu ymm8, ymmword ptr [rdi + r10 + 64]
	vpblendd ymm5, ymm5, ymm13, 240
	vmovdqu xmm13, xmmword ptr [rdi + r10 + 16]
	vpblendd ymm6, ymm6, ymm7, 240
	vmovdqu ymm7, ymmword ptr [rdi + r10]
	vpermd ymm9, ymm0, ymm11
	vpermd ymm12, ymm0, ymm8
	vpermd ymm0, ymm0, ymm10
	vpermd ymm10, ymm4, ymm10
	vpblendd ymm9, ymm12, ymm9, 192
	vmovdqu xmm12, xmmword ptr [rdi + r10]
	vpunpckldq xmm15, xmm12, xmm13
	vpblendd xmm0, xmm15, xmm0, 12
	vpermd ymm15, ymm3, ymm8
	vpblendd ymm9, ymm0, ymm9, 240
	vpermd ymm0, ymm3, ymm11
	vpermd ymm3, ymm3, ymm7
	vpermd ymm7, ymm2, ymm7
	vpblendd ymm0, ymm15, ymm0, 192
	vmovdqu xmm15, xmmword ptr [rdi + r10 + 48]
	vpunpckldq xmm1, xmm14, xmm15
	vpblendd xmm1, xmm3, xmm1, 12
	vpermd ymm3, ymm4, ymm8
	vpermd ymm8, ymm2, ymm8
	vpblendd ymm0, ymm1, ymm0, 240
	vpermd ymm1, ymm4, ymm11
	vpblendd ymm1, ymm3, ymm1, 192
	vpunpckhdq xmm3, xmm12, xmm13
	vmovdqa ymm12, ymmword ptr [rip + audio_decode_block_aebc00]
	vmovdqa xmm13, xmmword ptr [rip + audio_decode_block_ab83b0]
	vpblendd xmm3, xmm3, xmm10, 12
	vmovdqa ymm10, ymmword ptr [rip + audio_decode_block_ae8b00]
	vpblendd ymm1, ymm3, ymm1, 240
	vpermd ymm3, ymm2, ymm11
	vmovdqa ymm11, ymmword ptr [rsp + 224]
	vmovdqa ymm2, ymmword ptr [rsp + 288]
	vpblendd ymm3, ymm8, ymm3, 192
	vpunpckhdq xmm8, xmm14, xmm15
	vmovdqa ymm15, ymmword ptr [rip + audio_decode_block_aed800]
	vmovdqa xmm14, xmmword ptr [rip + audio_decode_block_ab6130]
	vpblendd xmm7, xmm7, xmm8, 12
	vpblendd ymm3, ymm7, ymm3, 240
	vpsllvd ymm8, ymm2, ymm11
	vmovdqa ymm2, ymmword ptr [rsp + 256]
	vpsllvd ymm5, ymm5, ymm11
	vpsllvd ymm6, ymm6, ymm11
	vpsrld ymm5, ymm5, 16
	vpsrld ymm6, ymm6, 16
	vpsllvd ymm4, ymm2, ymm11
	vmovdqa ymm11, ymmword ptr [rsp + 192]
	vmovdqa ymm2, ymmword ptr [rip + audio_decode_block_aeb120]
	vpsrld ymm4, ymm4, 16
	vpsllvd ymm0, ymm0, ymm11
	vpsllvd ymm7, ymm9, ymm11
	vpsllvd ymm9, ymm3, ymm11
	vpsllvd ymm1, ymm1, ymm11
	vmovdqa ymm11, ymmword ptr [rip + audio_decode_block_aea2c0]
	vpsrld ymm3, ymm8, 16
	vpsrld ymm0, ymm0, 16
	vpsrld ymm7, ymm7, 16
	vpackusdw ymm4, ymm4, ymm0
	vpsrld ymm0, ymm1, 16
	vpsrld ymm1, ymm9, 16
	vpackusdw ymm3, ymm3, ymm7
	vpackusdw ymm0, ymm5, ymm0
	vpackusdw ymm1, ymm6, ymm1
	vpshufb xmm9, xmm3, xmm13
	vpermq ymm5, ymm1, 68
	vpermq ymm7, ymm0, 68
	vpermq ymm1, ymm1, 238
	vpermq ymm0, ymm0, 238
	vpshufb ymm6, ymm5, ymm10
	vpshufb ymm8, ymm7, ymm12
	vpshufb ymm5, ymm5, ymm11
	vpshufb ymm7, ymm7, ymm15
	vpblendd ymm6, ymm8, ymm6, 136
	vpshufb xmm8, xmm4, xmm13
	vpblendd ymm5, ymm7, ymm5, 136
	vpshufb xmm7, xmm4, xmm14
	vpunpckldq xmm8, xmm9, xmm8
	vmovdqa ymm9, ymmword ptr [rip + audio_decode_block_aebc20]
	vpermq ymm8, ymm8, 212
	vpblendd ymm6, ymm8, ymm6, 204
	vpshufb xmm8, xmm3, xmm14
	vpunpckldq xmm7, xmm8, xmm7
	vpshufb ymm8, ymm0, ymm15
	vpshufb ymm0, ymm0, ymm12
	vmovdqu ymmword ptr [rbx + r10 + 32], ymm6
	vpermq ymm7, ymm7, 212
	vpblendd ymm5, ymm7, ymm5, 204
	vpshufb ymm7, ymm1, ymm11
	vpshufb ymm1, ymm1, ymm10
	vpblendd ymm7, ymm8, ymm7, 136
	vpshufb ymm8, ymm4, ymm9
	vpshufb ymm9, ymm3, ymm9
	vpblendd ymm0, ymm0, ymm1, 136
	vpshufb ymm1, ymm4, ymm2
	vpshufb ymm3, ymm3, ymm2
	vmovdqu ymmword ptr [rbx + r10], ymm5
	vpblendd ymm8, ymm9, ymm8, 170
	vpblendd ymm1, ymm3, ymm1, 170
	vpermq ymm8, ymm8, 246
	vpermq ymm1, ymm1, 246
	vpblendd ymm7, ymm8, ymm7, 204
	vpblendd ymm0, ymm1, ymm0, 204
	vmovdqu ymmword ptr [rbx + r10 + 96], ymm0
	vmovdqu ymmword ptr [rbx + r10 + 64], ymm7
	sub r10, -128
	cmp r9, r10
	jne .L116c70
	vmovdqa ymm6, ymmword ptr [rsp + 32]
	vmovdqa xmm11, xmmword ptr [rip + audio_decode_block_ab7b50]
	vmovdqa xmm4, xmmword ptr [rsp + 64]
	cmp rcx, r11
	je .L117060
.L11700f:
	mov rax, rcx
	vpbroadcastq ymm1, xmm4
	sub rax, r11
	shl r11, 4
	.byte 0x66,0x90
.L117020:
	vbroadcasti128 ymm0, xmmword ptr [rdi + r11]
	vbroadcasti128 ymm2, xmmword ptr [rsi + r11]
	vpermq ymm0, ymm0, 216
	vpermq ymm2, ymm2, 216
	vpunpckldq ymm0, ymm2, ymm0
	vpsllvd ymm0, ymm0, ymm1
	vpsrld ymm0, ymm0, 16
	vextracti128 xmm2, ymm0, 1
	vpackusdw xmm0, xmm0, xmm2
	vmovdqu xmmword ptr [rbx + r11], xmm0
	add r11, 16
	dec rax
	jne .L117020
.L117060:
	mov r9d, edx
	and r9d, -4
	cmp r9, rdx
	je .L116530
	mov rax, r9
	or rax, 1
	cmp rdx, rax
	cmova rax, rdx
	sub rax, r9
	cmp rax, 8
	jb .L1170f9
	mov r11, qword ptr [rsp + 24]
	mov r10, rax
	vpshufd xmm0, xmm4, 85
	shl rcx, 4
	vpbroadcastd ymm1, xmm4
	lea r8, [rcx + 4*r8]
	and r10, -8
	vpbroadcastd ymm2, xmm0
	add rcx, rbx
	add r9, r10
	add r15, r8
	add r11, r8
	xor r8d, r8d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1170c0:
	vmovdqu ymm0, ymmword ptr [r15 + 4*r8]
	vmovdqu ymm3, ymmword ptr [r11 + 4*r8]
	vpsllvd ymm0, ymm0, ymm1
	vpsllvd ymm3, ymm3, ymm2
	vpsrld ymm0, ymm0, 16
	vpblendw ymm0, ymm0, ymm3, 170
	vmovdqu ymmword ptr [rcx + 4*r8], ymm0
	add r8, 8
	cmp r10, r8
	jne .L1170c0
	cmp rax, r10
	je .L116530
.L1170f9:
	vmovd eax, xmm4
	vpextrd ecx, xmm4, 1
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L117110:
	shlx r8d, dword ptr [rsi + 4*r9], eax
	shr r8d, 16
	mov word ptr [rbx + 4*r9], r8w
	shlx r8d, dword ptr [rdi + 4*r9], ecx
	shr r8d, 16
	mov word ptr [rbx + 4*r9 + 2], r8w
	inc r9
	cmp r9, rdx
	jb .L117110
	jmp .L116530
.L11713c:
	shl r10, 4
	vmovd xmm0, r9d
	vmovd xmm1, r15d
	vmovd xmm2, r11d
	mov dword ptr [rsp + 256], r9d
	mov dword ptr [rsp + 224], r15d
	mov r15, qword ptr [rsp + 288]
	mov qword ptr [rsp + 192], rax
	and rax, -8
	lea r8, [r10 + 4*r8]
	lea r9, [rbx + r10]
	mov r10, qword ptr [rsp + 24]
	add rcx, rax
	vpbroadcastd ymm0, xmm0
	vpbroadcastd ymm1, xmm1
	vpbroadcastd ymm2, xmm2
	add r15, r8
	add r10, r8
	xor r8d, r8d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1171a0:
	vmovdqu ymm3, ymmword ptr [r15 + 4*r8]
	vmovdqu ymm4, ymmword ptr [r10 + 4*r8]
	vpbroadcastd ymm5, dword ptr [rip + int_aedf08]
	vpsllvd ymm3, ymm3, ymm0
	vpsllvd ymm4, ymm4, ymm1
	vpaddd ymm3, ymm3, ymm3
	vpand ymm5, ymm4, ymm5
	vpor ymm3, ymm5, ymm3
	vpaddd ymm5, ymm3, ymm4
	vpsubd ymm3, ymm3, ymm4
	vpsrad ymm5, ymm5, 1
	vpsrad ymm3, ymm3, 1
	vpsllvd ymm5, ymm5, ymm2
	vpsllvd ymm3, ymm3, ymm2
	vpsrld ymm5, ymm5, 16
	vpblendw ymm3, ymm5, ymm3, 170
	vmovdqu ymmword ptr [r9 + 4*r8], ymm3
	add r8, 8
	cmp rax, r8
	jne .L1171a0
	mov r9d, dword ptr [rsp + 256]
	mov r10d, dword ptr [rsp + 224]
	cmp qword ptr [rsp + 192], rax
	je .L116530
	nop
.L117220:
	shlx r8d, dword ptr [rdi + 4*rcx], r10d
	shlx eax, dword ptr [rsi + 4*rcx], r9d
	mov r15d, r8d
	and r15d, 1
	lea eax, [r15 + 2*rax]
	lea r15d, [rax + r8]
	sub eax, r8d
	sar eax
	sar r15d
	shlx r15d, r15d, r11d
	shlx eax, eax, r11d
	shr r15d, 16
	shr eax, 16
	mov word ptr [rbx + 4*rcx], r15w
	mov word ptr [rbx + 4*rcx + 2], ax
	inc rcx
	cmp rcx, rdx
	jb .L117220
	jmp .L116530
.L11726b:
	vmovd xmm0, ecx
	cmp rdx, 32
	jae .L117d41
	xor esi, esi
	jmp .L117e05
.L117280:
	vmovd xmm0, ecx
	cmp rdx, 32
	jae .L117e42
	xor edi, edi
	jmp .L117f01
.L117295:
	mov r9, rdx
	mov r11d, ecx
	vmovdqa xmmword ptr [rsp + 128], xmm0
	vpbroadcastd ymm0, xmm0
	vmovdqa xmmword ptr [rsp + 112], xmm1
	vpbroadcastd ymm1, xmm1
	xor r10d, r10d
	shr r9, 5
	and r11d, 1073741816
	shl r9, 7
	vmovdqa ymmword ptr [rsp + 224], ymm0
	vmovdqa ymmword ptr [rsp + 192], ymm1
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1172e0:
	vmovdqu ymm8, ymmword ptr [rsi + r10 + 64]
	vmovdqa ymm1, ymmword ptr [rsp + 448]
	vmovdqu ymm9, ymmword ptr [rsi + r10 + 96]
	vmovdqu ymm6, ymmword ptr [rsi + r10 + 32]
	vmovdqu xmm10, xmmword ptr [rsi + r10]
	vmovdqu xmm11, xmmword ptr [rsi + r10 + 16]
	vmovdqu ymm7, ymmword ptr [rsi + r10]
	vmovdqu xmm12, xmmword ptr [rsi + r10 + 32]
	vmovdqa ymm3, ymmword ptr [rsp + 32]
	vpermd ymm4, ymm1, ymm9
	vpermd ymm5, ymm1, ymm8
	vpermd ymm13, ymm1, ymm6
	vpblendd ymm4, ymm5, ymm4, 192
	vpunpckldq xmm5, xmm10, xmm11
	vpunpckhdq xmm10, xmm10, xmm11
	vmovdqu ymm11, ymmword ptr [rdi + r10 + 32]
	vpblendd xmm5, xmm5, xmm13, 12
	vpblendd ymm0, ymm5, ymm4, 240
	vmovdqa ymm4, ymmword ptr [rsp + 416]
	vmovdqa ymmword ptr [rsp + 288], ymm0
	vpermd ymm5, ymm4, ymm9
	vpermd ymm13, ymm4, ymm8
	vpermd ymm15, ymm4, ymm7
	vpermd ymm7, ymm3, ymm7
	vpblendd ymm5, ymm13, ymm5, 192
	vmovdqu xmm13, xmmword ptr [rsi + r10 + 48]
	vpunpckldq xmm14, xmm12, xmm13
	vpblendd xmm14, xmm15, xmm14, 12
	vpblendd ymm0, ymm14, ymm5, 240
	vmovdqa ymm5, ymmword ptr [rsp + 384]
	vmovdqa ymmword ptr [rsp + 256], ymm0
	vpermd ymm14, ymm5, ymm9
	vpermd ymm15, ymm5, ymm8
	vpermd ymm9, ymm3, ymm9
	vpermd ymm8, ymm3, ymm8
	vpermd ymm6, ymm5, ymm6
	vpblendd ymm8, ymm8, ymm9, 192
	vpunpckhdq xmm9, xmm12, xmm13
	vmovdqu ymm12, ymmword ptr [rdi + r10 + 96]
	vpblendd xmm6, xmm10, xmm6, 12
	vpblendd ymm14, ymm15, ymm14, 192
	vmovdqu xmm15, xmmword ptr [rdi + r10 + 32]
	vpblendd xmm7, xmm7, xmm9, 12
	vmovdqu ymm9, ymmword ptr [rdi + r10 + 64]
	vpblendd ymm6, ymm6, ymm14, 240
	vmovdqu xmm14, xmmword ptr [rdi + r10 + 16]
	vpblendd ymm7, ymm7, ymm8, 240
	vmovdqu ymm8, ymmword ptr [rdi + r10]
	vpermd ymm10, ymm1, ymm12
	vpermd ymm13, ymm1, ymm9
	vpermd ymm1, ymm1, ymm11
	vpermd ymm11, ymm5, ymm11
	vpblendd ymm10, ymm13, ymm10, 192
	vmovdqu xmm13, xmmword ptr [rdi + r10]
	vpunpckldq xmm0, xmm13, xmm14
	vpblendd xmm0, xmm0, xmm1, 12
	vpermd ymm1, ymm4, ymm9
	vpblendd ymm10, ymm0, ymm10, 240
	vpermd ymm0, ymm4, ymm12
	vpermd ymm4, ymm4, ymm8
	vpermd ymm8, ymm3, ymm8
	vpblendd ymm0, ymm1, ymm0, 192
	vmovdqu xmm1, xmmword ptr [rdi + r10 + 48]
	vpunpckldq xmm2, xmm15, xmm1
	vpunpckhdq xmm1, xmm15, xmm1
	vpblendd xmm2, xmm4, xmm2, 12
	vpermd ymm4, ymm5, ymm9
	vpermd ymm9, ymm3, ymm9
	vpblendd xmm1, xmm8, xmm1, 12
	vpblendd ymm0, ymm2, ymm0, 240
	vpermd ymm2, ymm5, ymm12
	vpblendd ymm2, ymm4, ymm2, 192
	vpunpckhdq xmm4, xmm13, xmm14
	vmovdqa xmm13, xmmword ptr [rip + audio_decode_block_ab83b0]
	vmovdqa xmm14, xmmword ptr [rip + audio_decode_block_ab6130]
	vpblendd xmm4, xmm4, xmm11, 12
	vmovdqa ymm11, ymmword ptr [rip + audio_decode_block_ae8b00]
	vpblendd ymm2, ymm4, ymm2, 240
	vpermd ymm4, ymm3, ymm12
	vmovdqa ymm3, ymmword ptr [rsp + 288]
	vmovdqa ymm12, ymmword ptr [rip + audio_decode_block_aebc00]
	vpblendd ymm4, ymm9, ymm4, 192
	vmovdqa ymm9, ymmword ptr [rsp + 224]
	vpblendd ymm1, ymm1, ymm4, 240
	vmovdqa ymm4, ymmword ptr [rsp + 192]
	vpsllvd ymm8, ymm3, ymm9
	vmovdqa ymm3, ymmword ptr [rsp + 256]
	vpsllvd ymm6, ymm6, ymm9
	vpsllvd ymm7, ymm7, ymm9
	vpsllvd ymm0, ymm0, ymm4
	vpsllvd ymm1, ymm1, ymm4
	vpsllvd ymm2, ymm2, ymm4
	vpaddd ymm7, ymm1, ymm7
	vpaddd ymm6, ymm2, ymm6
	vpsrld ymm1, ymm1, 16
	vpsrld ymm6, ymm6, 16
	vpsllvd ymm5, ymm3, ymm9
	vpsllvd ymm9, ymm10, ymm4
	vmovdqa ymm3, ymmword ptr [rip + audio_decode_block_aed800]
	vmovdqa ymm10, ymmword ptr [rip + audio_decode_block_aea2c0]
	vpaddd ymm5, ymm0, ymm5
	vpaddd ymm4, ymm9, ymm8
	vpsrld ymm0, ymm0, 16
	vpsrld ymm5, ymm5, 16
	vpsrld ymm8, ymm4, 16
	vpackusdw ymm4, ymm5, ymm0
	vpsrld ymm0, ymm9, 16
	vpackusdw ymm5, ymm8, ymm0
	vpsrld ymm0, ymm7, 16
	vpackusdw ymm0, ymm0, ymm1
	vpsrld ymm1, ymm2, 16
	vpshufb xmm9, xmm5, xmm13
	vpackusdw ymm1, ymm6, ymm1
	vpermq ymm2, ymm0, 68
	vpermq ymm0, ymm0, 238
	vpermq ymm7, ymm1, 68
	vpermq ymm1, ymm1, 238
	vpshufb ymm6, ymm2, ymm11
	vpshufb ymm2, ymm2, ymm10
	vpshufb ymm8, ymm7, ymm12
	vpshufb ymm7, ymm7, ymm3
	vpblendd ymm6, ymm8, ymm6, 136
	vpshufb xmm8, xmm4, xmm13
	vpblendd ymm2, ymm7, ymm2, 136
	vpshufb xmm7, xmm4, xmm14
	vpunpckldq xmm8, xmm9, xmm8
	vmovdqa ymm9, ymmword ptr [rip + audio_decode_block_aebc20]
	vpermq ymm8, ymm8, 212
	vpblendd ymm6, ymm8, ymm6, 204
	vpshufb xmm8, xmm5, xmm14
	vpunpckldq xmm7, xmm8, xmm7
	vpshufb ymm8, ymm1, ymm3
	vmovdqa ymm3, ymmword ptr [rip + audio_decode_block_aeb120]
	vpshufb ymm1, ymm1, ymm12
	vmovdqu ymmword ptr [rbx + r10 + 32], ymm6
	vpermq ymm7, ymm7, 212
	vpblendd ymm2, ymm7, ymm2, 204
	vpshufb ymm7, ymm0, ymm10
	vpshufb ymm0, ymm0, ymm11
	vpblendd ymm7, ymm8, ymm7, 136
	vpshufb ymm8, ymm4, ymm9
	vpshufb ymm9, ymm5, ymm9
	vpblendd ymm0, ymm1, ymm0, 136
	vmovdqu ymmword ptr [rbx + r10], ymm2
	vpblendd ymm8, ymm9, ymm8, 170
	vpermq ymm8, ymm8, 246
	vpshufb ymm1, ymm4, ymm3
	vpshufb ymm3, ymm5, ymm3
	vpblendd ymm7, ymm8, ymm7, 204
	vpblendd ymm1, ymm3, ymm1, 170
	vmovdqu ymmword ptr [rbx + r10 + 64], ymm7
	vpermq ymm1, ymm1, 246
	vpblendd ymm0, ymm1, ymm0, 204
	vmovdqu ymmword ptr [rbx + r10 + 96], ymm0
	sub r10, -128
	cmp r9, r10
	jne .L1172e0
	vmovdqa ymm6, ymmword ptr [rsp + 32]
	vmovdqa xmm11, xmmword ptr [rip + audio_decode_block_ab7b50]
	vmovdqa xmm0, xmmword ptr [rsp + 128]
	vmovdqa xmm1, xmmword ptr [rsp + 112]
	mov r10d, dword ptr [rsp + 64]
	cmp rcx, r11
	je .L1176f7
.L11769b:
	mov rax, rcx
	vpbroadcastd xmm0, xmm0
	vpbroadcastd xmm1, xmm1
	sub rax, r11
	shl r11, 4
	nop
.L1176b0:
	vmovdqu xmm2, xmmword ptr [rsi + r11]
	vmovdqu xmm3, xmmword ptr [rdi + r11]
	vpsllvd xmm2, xmm2, xmm0
	vpsllvd xmm3, xmm3, xmm1
	vpaddd xmm2, xmm3, xmm2
	vpunpckhdq xmm4, xmm2, xmm3
	vpunpckldq xmm2, xmm2, xmm3
	vinserti128 ymm2, ymm2, xmm4, 1
	vpsrld ymm2, ymm2, 16
	vextracti128 xmm3, ymm2, 1
	vpackusdw xmm2, xmm2, xmm3
	vmovdqu xmmword ptr [rbx + r11], xmm2
	add r11, 16
	dec rax
	jne .L1176b0
.L1176f7:
	mov r11d, dword ptr [rsp + 160]
	mov r9d, edx
	and r9d, -4
	cmp r9, rdx
	je .L116530
	mov rax, r9
	or rax, 1
	cmp rdx, rax
	cmova rax, rdx
	sub rax, r9
	cmp rax, 8
	jb .L1177c0
	vmovd xmm1, dword ptr [rsp + 160]
	mov r11d, r10d
	shl rcx, 4
	mov r10, rax
	vmovd xmm0, r11d
	lea r11, [rbx + rcx]
	lea rcx, [rcx + 4*r8]
	mov r8, qword ptr [rsp + 24]
	and r10, -8
	add r9, r10
	add r15, rcx
	vpbroadcastd ymm0, xmm0
	add r8, rcx
	xor ecx, ecx
	vpbroadcastd ymm1, xmm1
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L117770:
	vmovdqu ymm2, ymmword ptr [r15 + 4*rcx]
	vmovdqu ymm3, ymmword ptr [r8 + 4*rcx]
	vpsllvd ymm2, ymm2, ymm0
	vpsllvd ymm3, ymm3, ymm1
	vpaddd ymm2, ymm3, ymm2
	vpsrld ymm2, ymm2, 16
	vpblendw ymm2, ymm2, ymm3, 170
	vmovdqu ymmword ptr [r11 + 4*rcx], ymm2
	add rcx, 8
	cmp r10, rcx
	jne .L117770
	mov r11d, dword ptr [rsp + 160]
	cmp rax, r10
	mov r10d, dword ptr [rsp + 64]
	je .L116530
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L1177c0:
	shlx eax, dword ptr [rsi + 4*r9], r10d
	shlx ecx, dword ptr [rdi + 4*r9], r11d
	add eax, ecx
	shr ecx, 16
	shr eax, 16
	mov word ptr [rbx + 4*r9], ax
	mov word ptr [rbx + 4*r9 + 2], cx
	inc r9
	cmp r9, rdx
	jb .L1177c0
	jmp .L116530
.L1177ec:
	mov r9, rdx
	mov r11d, ecx
	vmovdqa xmmword ptr [rsp + 128], xmm0
	vpbroadcastd ymm0, xmm0
	vmovdqa xmmword ptr [rsp + 112], xmm1
	vpbroadcastd ymm1, xmm1
	xor r10d, r10d
	shr r9, 5
	and r11d, 1073741816
	shl r9, 7
	vmovdqa ymmword ptr [rsp + 224], ymm0
	vmovdqa ymmword ptr [rsp + 192], ymm1
	nop
.L117830:
	vmovdqu ymm8, ymmword ptr [rsi + r10 + 64]
	vmovdqa ymm1, ymmword ptr [rsp + 448]
	vmovdqu ymm9, ymmword ptr [rsi + r10 + 96]
	vmovdqu ymm6, ymmword ptr [rsi + r10 + 32]
	vmovdqu xmm10, xmmword ptr [rsi + r10]
	vmovdqu xmm11, xmmword ptr [rsi + r10 + 16]
	vmovdqu ymm7, ymmword ptr [rsi + r10]
	vmovdqu xmm12, xmmword ptr [rsi + r10 + 32]
	vmovdqa ymm3, ymmword ptr [rsp + 32]
	vpermd ymm4, ymm1, ymm9
	vpermd ymm5, ymm1, ymm8
	vpermd ymm13, ymm1, ymm6
	vpblendd ymm4, ymm5, ymm4, 192
	vpunpckldq xmm5, xmm10, xmm11
	vpunpckhdq xmm10, xmm10, xmm11
	vmovdqu ymm11, ymmword ptr [rdi + r10 + 32]
	vpblendd xmm5, xmm5, xmm13, 12
	vpblendd ymm0, ymm5, ymm4, 240
	vmovdqa ymm4, ymmword ptr [rsp + 416]
	vmovdqa ymmword ptr [rsp + 288], ymm0
	vpermd ymm5, ymm4, ymm9
	vpermd ymm13, ymm4, ymm8
	vpermd ymm15, ymm4, ymm7
	vpermd ymm7, ymm3, ymm7
	vpblendd ymm5, ymm13, ymm5, 192
	vmovdqu xmm13, xmmword ptr [rsi + r10 + 48]
	vpunpckldq xmm14, xmm12, xmm13
	vpblendd xmm14, xmm15, xmm14, 12
	vpblendd ymm0, ymm14, ymm5, 240
	vmovdqa ymm5, ymmword ptr [rsp + 384]
	vmovdqa ymmword ptr [rsp + 256], ymm0
	vpermd ymm14, ymm5, ymm9
	vpermd ymm15, ymm5, ymm8
	vpermd ymm9, ymm3, ymm9
	vpermd ymm8, ymm3, ymm8
	vpermd ymm6, ymm5, ymm6
	vpblendd ymm8, ymm8, ymm9, 192
	vpunpckhdq xmm9, xmm12, xmm13
	vmovdqu ymm12, ymmword ptr [rdi + r10 + 96]
	vpblendd xmm6, xmm10, xmm6, 12
	vpblendd ymm14, ymm15, ymm14, 192
	vmovdqu xmm15, xmmword ptr [rdi + r10 + 32]
	vpblendd xmm7, xmm7, xmm9, 12
	vmovdqu ymm9, ymmword ptr [rdi + r10 + 64]
	vpblendd ymm6, ymm6, ymm14, 240
	vmovdqu xmm14, xmmword ptr [rdi + r10 + 16]
	vpblendd ymm7, ymm7, ymm8, 240
	vmovdqu ymm8, ymmword ptr [rdi + r10]
	vpermd ymm10, ymm1, ymm12
	vpermd ymm13, ymm1, ymm9
	vpermd ymm1, ymm1, ymm11
	vpermd ymm11, ymm5, ymm11
	vpblendd ymm10, ymm13, ymm10, 192
	vmovdqu xmm13, xmmword ptr [rdi + r10]
	vpunpckldq xmm0, xmm13, xmm14
	vpblendd xmm0, xmm0, xmm1, 12
	vpermd ymm1, ymm4, ymm9
	vpblendd ymm10, ymm0, ymm10, 240
	vpermd ymm0, ymm4, ymm12
	vpermd ymm4, ymm4, ymm8
	vpermd ymm8, ymm3, ymm8
	vpblendd ymm0, ymm1, ymm0, 192
	vmovdqu xmm1, xmmword ptr [rdi + r10 + 48]
	vpunpckldq xmm2, xmm15, xmm1
	vpunpckhdq xmm1, xmm15, xmm1
	vpblendd xmm2, xmm4, xmm2, 12
	vpermd ymm4, ymm5, ymm9
	vpermd ymm9, ymm3, ymm9
	vpblendd xmm1, xmm8, xmm1, 12
	vpblendd ymm0, ymm2, ymm0, 240
	vpermd ymm2, ymm5, ymm12
	vpblendd ymm2, ymm4, ymm2, 192
	vpunpckhdq xmm4, xmm13, xmm14
	vmovdqa xmm13, xmmword ptr [rip + audio_decode_block_ab83b0]
	vmovdqa xmm14, xmmword ptr [rip + audio_decode_block_ab6130]
	vpblendd xmm4, xmm4, xmm11, 12
	vmovdqa ymm11, ymmword ptr [rip + audio_decode_block_ae8b00]
	vpblendd ymm2, ymm4, ymm2, 240
	vpermd ymm4, ymm3, ymm12
	vmovdqa ymm3, ymmword ptr [rsp + 288]
	vmovdqa ymm12, ymmword ptr [rip + audio_decode_block_aebc00]
	vpblendd ymm4, ymm9, ymm4, 192
	vmovdqa ymm9, ymmword ptr [rsp + 224]
	vpblendd ymm1, ymm1, ymm4, 240
	vpsllvd ymm8, ymm3, ymm9
	vmovdqa ymm3, ymmword ptr [rsp + 256]
	vpsllvd ymm6, ymm6, ymm9
	vpsllvd ymm7, ymm7, ymm9
	vpsllvd ymm5, ymm3, ymm9
	vmovdqa ymm9, ymmword ptr [rsp + 192]
	vmovdqa ymm3, ymmword ptr [rip + audio_decode_block_aed800]
	vpsllvd ymm4, ymm10, ymm9
	vpsllvd ymm0, ymm0, ymm9
	vpsllvd ymm2, ymm2, ymm9
	vpsllvd ymm1, ymm1, ymm9
	vmovdqa ymm10, ymmword ptr [rip + audio_decode_block_aea2c0]
	vpsubd ymm0, ymm5, ymm0
	vpsubd ymm4, ymm8, ymm4
	vpsubd ymm2, ymm6, ymm2
	vpsubd ymm1, ymm7, ymm1
	vpsrld ymm9, ymm4, 16
	vpsrld ymm0, ymm0, 16
	vpsrld ymm4, ymm5, 16
	vpackusdw ymm4, ymm4, ymm0
	vpsrld ymm0, ymm8, 16
	vpackusdw ymm5, ymm0, ymm9
	vpsrld ymm0, ymm1, 16
	vpsrld ymm1, ymm2, 16
	vpsrld ymm2, ymm7, 16
	vpackusdw ymm0, ymm2, ymm0
	vpsrld ymm2, ymm6, 16
	vpshufb xmm9, xmm5, xmm13
	vpackusdw ymm1, ymm2, ymm1
	vpermq ymm2, ymm0, 68
	vpermq ymm0, ymm0, 238
	vpermq ymm7, ymm1, 68
	vpermq ymm1, ymm1, 238
	vpshufb ymm6, ymm2, ymm11
	vpshufb ymm2, ymm2, ymm10
	vpshufb ymm8, ymm7, ymm12
	vpshufb ymm7, ymm7, ymm3
	vpblendd ymm6, ymm8, ymm6, 136
	vpshufb xmm8, xmm4, xmm13
	vpblendd ymm2, ymm7, ymm2, 136
	vpshufb xmm7, xmm4, xmm14
	vpunpckldq xmm8, xmm9, xmm8
	vmovdqa ymm9, ymmword ptr [rip + audio_decode_block_aebc20]
	vpermq ymm8, ymm8, 212
	vpblendd ymm6, ymm8, ymm6, 204
	vpshufb xmm8, xmm5, xmm14
	vpunpckldq xmm7, xmm8, xmm7
	vpshufb ymm8, ymm1, ymm3
	vmovdqa ymm3, ymmword ptr [rip + audio_decode_block_aeb120]
	vpshufb ymm1, ymm1, ymm12
	vmovdqu ymmword ptr [rbx + r10 + 32], ymm6
	vpermq ymm7, ymm7, 212
	vpblendd ymm2, ymm7, ymm2, 204
	vpshufb ymm7, ymm0, ymm10
	vpshufb ymm0, ymm0, ymm11
	vpblendd ymm7, ymm8, ymm7, 136
	vpshufb ymm8, ymm4, ymm9
	vpshufb ymm9, ymm5, ymm9
	vpblendd ymm0, ymm1, ymm0, 136
	vmovdqu ymmword ptr [rbx + r10], ymm2
	vpblendd ymm8, ymm9, ymm8, 170
	vpermq ymm8, ymm8, 246
	vpshufb ymm1, ymm4, ymm3
	vpshufb ymm3, ymm5, ymm3
	vpblendd ymm7, ymm8, ymm7, 204
	vpblendd ymm1, ymm3, ymm1, 170
	vmovdqu ymmword ptr [rbx + r10 + 64], ymm7
	vpermq ymm1, ymm1, 246
	vpblendd ymm0, ymm1, ymm0, 204
	vmovdqu ymmword ptr [rbx + r10 + 96], ymm0
	sub r10, -128
	cmp r9, r10
	jne .L117830
	vmovdqa ymm6, ymmword ptr [rsp + 32]
	vmovdqa xmm11, xmmword ptr [rip + audio_decode_block_ab7b50]
	vmovdqa xmm0, xmmword ptr [rsp + 128]
	vmovdqa xmm1, xmmword ptr [rsp + 112]
	mov r10d, dword ptr [rsp + 64]
	cmp rcx, r11
	je .L117c47
.L117bea:
	mov rax, rcx
	vpbroadcastd xmm0, xmm0
	vpbroadcastd xmm1, xmm1
	sub rax, r11
	shl r11, 4
	.byte 0x66,0x90
.L117c00:
	vmovdqu xmm2, xmmword ptr [rsi + r11]
	vmovdqu xmm3, xmmword ptr [rdi + r11]
	vpsllvd xmm2, xmm2, xmm0
	vpsllvd xmm3, xmm3, xmm1
	vpsubd xmm3, xmm2, xmm3
	vpunpckhdq xmm4, xmm2, xmm3
	vpunpckldq xmm2, xmm2, xmm3
	vinserti128 ymm2, ymm2, xmm4, 1
	vpsrld ymm2, ymm2, 16
	vextracti128 xmm3, ymm2, 1
	vpackusdw xmm2, xmm2, xmm3
	vmovdqu xmmword ptr [rbx + r11], xmm2
	add r11, 16
	dec rax
	jne .L117c00
.L117c47:
	mov r11d, dword ptr [rsp + 160]
	mov r9d, edx
	and r9d, -4
	cmp r9, rdx
	je .L116530
	mov rax, r9
	or rax, 1
	cmp rdx, rax
	cmova rax, rdx
	sub rax, r9
	cmp rax, 8
	jb .L117d10
	vmovd xmm1, dword ptr [rsp + 64]
	shl rcx, 4
	vmovd xmm0, r11d
	mov r10, rax
	lea r11, [rbx + rcx]
	lea rcx, [rcx + 4*r8]
	mov r8, qword ptr [rsp + 24]
	and r10, -8
	add r9, r10
	add r15, rcx
	vpbroadcastd ymm0, xmm0
	add r8, rcx
	xor ecx, ecx
	vpbroadcastd ymm1, xmm1
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L117cc0:
	vmovdqu ymm2, ymmword ptr [r15 + 4*rcx]
	vmovdqu ymm3, ymmword ptr [r8 + 4*rcx]
	vpsllvd ymm2, ymm2, ymm0
	vpsllvd ymm3, ymm3, ymm1
	vpsubd ymm3, ymm2, ymm3
	vpsrld ymm2, ymm2, 16
	vpblendw ymm2, ymm2, ymm3, 170
	vmovdqu ymmword ptr [r11 + 4*rcx], ymm2
	add rcx, 8
	cmp r10, rcx
	jne .L117cc0
	mov r11d, dword ptr [rsp + 160]
	cmp rax, r10
	mov r10d, dword ptr [rsp + 64]
	je .L116530
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L117d10:
	shlx eax, dword ptr [rsi + 4*r9], r11d
	shlx ecx, dword ptr [rdi + 4*r9], r10d
	mov r8d, eax
	shr eax, 16
	sub r8d, ecx
	mov word ptr [rbx + 4*r9], ax
	shr r8d, 16
	mov word ptr [rbx + 4*r9 + 2], r8w
	inc r9
	cmp r9, rdx
	jb .L117d10
	jmp .L116530
.L117d41:
	mov r9, qword ptr [rsp + 24]
	mov rax, rdx
	mov esi, edx
	vpbroadcastd ymm1, xmm0
	vmovdqa ymm10, ymm6
	shr rax, 5
	and esi, -32
	shl rax, 7
	lea r8, [r9 + 4*r8 + 96]
	xor r9d, r9d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L117d70:
	vmovdqu ymm2, ymmword ptr [r8 + r9 - 96]
	vmovdqu ymm3, ymmword ptr [r8 + r9 - 64]
	vmovdqu ymm4, ymmword ptr [r8 + r9 - 32]
	vmovdqu ymm5, ymmword ptr [r8 + r9]
	vpsllvd ymm2, ymm2, ymm1
	vpsrld ymm6, ymm2, 16
	vpblendw ymm2, ymm6, ymm2, 170
	vmovdqu ymmword ptr [rbx + r9], ymm2
	vpsllvd ymm2, ymm3, ymm1
	vpsrld ymm3, ymm2, 16
	vpblendw ymm2, ymm3, ymm2, 170
	vmovdqu ymmword ptr [rbx + r9 + 32], ymm2
	vpsllvd ymm2, ymm4, ymm1
	vpsrld ymm3, ymm2, 16
	vpblendw ymm2, ymm3, ymm2, 170
	vmovdqu ymmword ptr [rbx + r9 + 64], ymm2
	vpsllvd ymm2, ymm5, ymm1
	vpsrld ymm3, ymm2, 16
	vpblendw ymm2, ymm3, ymm2, 170
	vmovdqu ymmword ptr [rbx + r9 + 96], ymm2
	sub r9, -128
	cmp rax, r9
	jne .L117d70
	vmovdqa ymm6, ymm10
	cmp rdx, rsi
	je .L116530
	test dl, 28
	je .L117f59
.L117e05:
	mov rax, rsi
	mov esi, edx
	vpbroadcastd xmm0, xmm0
	and esi, -4
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L117e20:
	vmovdqu xmm1, xmmword ptr [rdi + 4*rax]
	vpsllvd xmm1, xmm1, xmm0
	vpshufb xmm1, xmm1, xmm11
	vmovdqu xmmword ptr [rbx + 4*rax], xmm1
	add rax, 4
	cmp rsi, rax
	jne .L117e20
	jmp .L117f50
.L117e42:
	mov rax, rdx
	mov edi, edx
	vpbroadcastd ymm1, xmm0
	vmovdqa ymm10, ymm6
	lea r8, [r15 + 4*r8 + 96]
	xor r9d, r9d
	shr rax, 5
	and edi, -32
	shl rax, 7
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L117e70:
	vmovdqu ymm2, ymmword ptr [r8 + r9 - 96]
	vmovdqu ymm3, ymmword ptr [r8 + r9 - 64]
	vmovdqu ymm4, ymmword ptr [r8 + r9 - 32]
	vmovdqu ymm5, ymmword ptr [r8 + r9]
	vpsllvd ymm2, ymm2, ymm1
	vpsrld ymm6, ymm2, 16
	vpblendw ymm2, ymm6, ymm2, 170
	vmovdqu ymmword ptr [rbx + r9], ymm2
	vpsllvd ymm2, ymm3, ymm1
	vpsrld ymm3, ymm2, 16
	vpblendw ymm2, ymm3, ymm2, 170
	vmovdqu ymmword ptr [rbx + r9 + 32], ymm2
	vpsllvd ymm2, ymm4, ymm1
	vpsrld ymm3, ymm2, 16
	vpblendw ymm2, ymm3, ymm2, 170
	vmovdqu ymmword ptr [rbx + r9 + 64], ymm2
	vpsllvd ymm2, ymm5, ymm1
	vpsrld ymm3, ymm2, 16
	vpblendw ymm2, ymm3, ymm2, 170
	vmovdqu ymmword ptr [rbx + r9 + 96], ymm2
	sub r9, -128
	cmp rax, r9
	jne .L117e70
	vmovdqa ymm6, ymm10
	cmp rdx, rdi
	je .L116530
	test dl, 28
	je .L117f39
.L117f01:
	mov rax, rdi
	mov edi, edx
	vpbroadcastd xmm0, xmm0
	and edi, -4
	.byte 0x66,0x90
.L117f10:
	vmovdqu xmm1, xmmword ptr [rsi + 4*rax]
	vpsllvd xmm1, xmm1, xmm0
	vpshufb xmm1, xmm1, xmm11
	vmovdqu xmmword ptr [rbx + 4*rax], xmm1
	add rax, 4
	cmp rdi, rax
	jne .L117f10
	nop dword ptr [rax]
.L117f30:
	cmp rdx, rdi
	je .L116530
.L117f39:
	shlx eax, dword ptr [rsi + 4*rdi], ecx
	shr eax, 16
	mov word ptr [rbx + 4*rdi], ax
	mov word ptr [rbx + 4*rdi + 2], ax
	inc rdi
	jmp .L117f30
.L117f50:
	cmp rdx, rsi
	je .L116530
.L117f59:
	shlx eax, dword ptr [rdi + 4*rsi], ecx
	shr eax, 16
	mov word ptr [rbx + 4*rsi], ax
	mov word ptr [rbx + 4*rsi + 2], ax
	inc rsi
	jmp .L117f50
.L117f70:
	lea rax, [r13 + 104]
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rax + 96], ymm0
	vmovdqu ymmword ptr [rax + 64], ymm0
	vmovdqu ymmword ptr [rax + 32], ymm0
	vmovdqu ymmword ptr [rax], ymm0
.L117f8b:
	vmovdqa ymm6, ymmword ptr [rsp + 32]
	vmovdqa xmm11, xmmword ptr [rip + audio_decode_block_ab7b50]
.L117f99:
	mov r10, qword ptr [rsp + 152]
	mov rdi, qword ptr [rsp + 352]
	mov r8, qword ptr [rsp + 344]
	mov r9, qword ptr [rsp + 336]
	test r10d, r10d
	jle .L1180e8
	cmp byte ptr [rsp + 19], 1
	mov eax, r10d
	movsxd rdx, r12d
	sete cl
	and eax, 2147483647
	cmp rax, 16
	setae sil
	and sil, cl
	cmp sil, 1
	jne .L118050
	mov ecx, r10d
	xor esi, esi
	and ecx, 2147483632
	lea r12, [rcx + rdx]
	lea rdx, [r14 + 4*rdx]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L118000:
	vmovdqu ymm0, ymmword ptr [rsp + 2*rsi + 512]
	vmovdqu ymm1, ymmword ptr [r9 + 2*rsi]
	vpunpckhwd ymm2, ymm0, ymm1
	vpunpcklwd ymm0, ymm0, ymm1
	vperm2i128 ymm1, ymm0, ymm2, 32
	vperm2i128 ymm0, ymm0, ymm2, 49
	vmovdqu ymmword ptr [rdx + 4*rsi + 32], ymm0
	vmovdqu ymmword ptr [rdx + 4*rsi], ymm1
	add rsi, 16
	cmp rcx, rsi
	jne .L118000
	cmp eax, ecx
	je .L1161c0
	jmp .L118055
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L118050:
	mov r12, rdx
	xor ecx, ecx
.L118055:
	sub rax, rcx
	imul rcx, rdi
	lea rcx, [rsp + rcx + 512]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L118070:
	movzx edx, word ptr [rcx]
	mov word ptr [r14 + 4*r12], dx
	movzx edx, word ptr [rcx + r8]
	add rcx, rdi
	mov word ptr [r14 + 4*r12 + 2], dx
	inc r12
	dec rax
	jne .L118070
	jmp .L1161c0
.L118093:
	mov ecx, dword ptr [rsp + 20]
	mov rdi, qword ptr [rbx + 16]
	mov esi, 2
	mov rdx, r14
	add ecx, ecx
	call stb_vorbis_get_samples_short_interleaved
	mov r12d, eax
	jmp .L1182b0
.L1180b2:
	cmp dword ptr [rbx + 4], 2
	jg .L1180f5
	cmp eax, 1
	jne .L11825b
	cmp qword ptr [rbx + 23368], 0
	je .L1182ad
	movsxd rsi, dword ptr [rsp + 20]
	lea rdi, [rbx + 432]
	mov rdx, r14
	call drmp3_read_pcm_frames_raw
	jmp .L11826c
.L1180e8:
	mov rbx, qword ptr [rsp + 328]
	jmp .L1182b0
.L1180f5:
	lea rax, [rbx + 24]
	mov r13, rbx
	xor r12d, r12d
	mov ebx, 256
	lea r15, [rsp + 512]
	mov qword ptr [rsp + 32], rax
	jmp .L11812b
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L118120:
	cmp eax, 256
	jb .L118256
.L11812b:
	mov eax, dword ptr [rsp + 20]
	mov esi, eax
	sub esi, r12d
	jle .L118256
	mov rdi, qword ptr [rsp + 32]
	cmp esi, 256
	mov rdx, r15
	cmovge esi, ebx
	vzeroupper
	call drwav_read_pcm_frames_s16
	test eax, eax
	jle .L118256
	mov edx, dword ptr [r13 + 4]
	mov ecx, eax
	movsxd rdi, r12d
	and ecx, 2147483647
	cmp rcx, 32
	setae sil
	cmp edx, 1
	sete r8b
	and r8b, sil
	cmp r8b, 1
	jne .L118220
	mov esi, eax
	lea r8, [r14 + 64]
	and esi, 2147483616
	lea r12, [rsi + rdi]
	lea rdi, [r8 + 4*rdi]
	xor r8d, r8d
	nop dword ptr [rax]
.L1181a0:
	vmovdqu ymm0, ymmword ptr [rsp + 2*r8 + 512]
	vmovdqu ymm1, ymmword ptr [rsp + 2*r8 + 514]
	vmovdqu ymm2, ymmword ptr [rsp + 2*r8 + 544]
	vmovdqu ymm3, ymmword ptr [rsp + 2*r8 + 546]
	vpunpckhwd ymm4, ymm0, ymm1
	vpunpcklwd ymm0, ymm0, ymm1
	vperm2i128 ymm1, ymm0, ymm4, 32
	vperm2i128 ymm0, ymm0, ymm4, 49
	vmovdqu ymmword ptr [rdi + 4*r8 - 32], ymm0
	vpunpckhwd ymm0, ymm2, ymm3
	vpunpcklwd ymm3, ymm2, ymm3
	vmovdqu ymmword ptr [rdi + 4*r8 - 64], ymm1
	vperm2i128 ymm2, ymm3, ymm0, 32
	vperm2i128 ymm0, ymm3, ymm0, 49
	vmovdqu ymmword ptr [rdi + 4*r8 + 32], ymm0
	vmovdqu ymmword ptr [rdi + 4*r8], ymm2
	add r8, 32
	cmp rsi, r8
	jne .L1181a0
	cmp ecx, esi
	je .L118120
	jmp .L118225
	.byte 0x66,0x90
.L118220:
	mov r12, rdi
	xor esi, esi
.L118225:
	movsxd rdx, edx
	lea edi, [rsi + rsi]
	sub rcx, rsi
	imul rdi, rdx
	add rdx, rdx
	lea rdi, [rsp + rdi + 512]
	nop dword ptr [rax]
.L118240:
	mov esi, dword ptr [rdi]
	add rdi, rdx
	mov dword ptr [r14 + 4*r12], esi
	inc r12
	dec rcx
	jne .L118240
	jmp .L118120
.L118256:
	mov rbx, r13
	jmp .L1182b0
.L11825b:
	movsxd rsi, dword ptr [rsp + 20]
	lea rdi, [rbx + 24]
	mov rdx, r14
	call drwav_read_pcm_frames_s16
.L11826c:
	cmp dword ptr [rbx + 4], 1
	mov r12, rax
	sete al
	test r12d, r12d
	setg cl
	and cl, al
	cmp cl, 1
	jne .L1182b0
	mov eax, r12d
	and eax, 2147483647
	inc rax
	.byte 0x66,0x90
.L118290:
	movzx ecx, word ptr [r14 + 2*rax - 4]
	mov word ptr [r14 + 4*rax - 6], cx
	mov word ptr [r14 + 4*rax - 8], cx
	dec rax
	cmp rax, 1
	ja .L118290
	jmp .L1182b0
.L1182ad:
	xor r12d, r12d
.L1182b0:
	movsxd rax, r12d
	add qword ptr [rbx + 32816], rax
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L1182cc:
	lea rdi, [rip + aDrflacGetChann]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aChannelassignm]
	mov edx, 5770
	vzeroupper
	.byte 0x67,0xe8,0x01,0xb2,0xf5,0xff
	ud2
.L1182f1:
	lea rdi, [rip + aDrflacReadPcmF]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aPflacCurrentfl]
	mov edx, 11534
	vzeroupper
	.byte 0x67,0xe8,0xdc,0xb1,0xf5,0xff
	ud2
.L118316:
	lea rdi, [rip + aDrflacDecodeSt]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aInvalidStereoC]
	mov edx, 10431
	vzeroupper
	.byte 0x67,0xe8,0xb7,0xb1,0xf5,0xff
	ud2
.L11833b:
	lea rdi, [rip + aDrflacReadPcmF_0]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aPflacBitspersa]
	mov edx, 11596
	vzeroupper
	.byte 0x67,0xe8,0x92,0xb1,0xf5,0xff
	ud2
.L118360:
	lea rdi, [rip + aDrflacReadPcmF_1]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aShift32]
	mov edx, 10822
	vzeroupper
	.byte 0x67,0xe8,0x6d,0xb1,0xf5,0xff
	ud2
.L118385:
	lea rdi, [rip + aDrflacReadPcmF]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aInvalidStereoC]
	mov edx, 11565
	vzeroupper
	.byte 0x67,0xe8,0x48,0xb1,0xf5,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	.size read_song_samples, . - read_song_samples
.endif

// Seeks a song of any format to a frame.
.ifndef FROM_C_seek_song_decoder
	.section .text.seek_song_decoder,"ax",@progbits
	.globl seek_song_decoder
	.type seek_song_decoder,@function
seek_song_decoder:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov eax, dword ptr [rdi]
	mov rbx, rsi
	mov r14, rdi
	cmp eax, 3
	je .L11840c
	cmp eax, 2
	je .L1183fa
	cmp eax, 1
	jne .L11842c
	cmp rbx, qword ptr [r14 + 32816]
	jae .L1183e5
	cmp qword ptr [r14 + 32808], 0
	je .L11843e
.L1183e5:
	lea rdi, [r14 + 432]
	mov rsi, rbx
	call drmp3_seek_to_pcm_frame
	test eax, eax
	jne .L11841c
	jmp .L118423
.L1183fa:
	mov rdi, qword ptr [r14 + 8]
	mov rsi, rbx
	call drflac_seek_to_pcm_frame
	test eax, eax
	jne .L11841c
	jmp .L118423
.L11840c:
	lea rdi, [r14 + 24]
	mov rsi, rbx
	call drwav_seek_to_pcm_frame
	test eax, eax
	je .L118423
.L11841c:
	mov qword ptr [r14 + 32816], rbx
.L118423:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.L11842c:
	mov rdi, qword ptr [r14 + 16]
	mov esi, ebx
	.byte 0x67,0xe8,0xf8,0x62,0xff,0xff
	test eax, eax
	jne .L11841c
	jmp .L118423
.L11843e:
	movsxd rcx, dword ptr [r14 + 32832]
	mov rax, qword ptr [r14 + 32824]
	add rcx, rcx
	mov rdx, rax
	lea rcx, [rcx + 4*rcx]
	or rdx, rcx
	shr rdx, 32
	je .L118466
	xor edx, edx
	div rcx
	jmp .L11846a
.L118466:
	xor edx, edx
	div ecx
.L11846a:
	inc eax
	mov ecx, 2048
	cmp eax, 2048
	cmovb ecx, eax
	mov dword ptr [rbp - 20], ecx
	shl ecx, 3
	lea edi, [rcx + 2*rcx]
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [r14 + 32808], rax
	test rax, rax
	je .L1183e5
	lea rdi, [r14 + 432]
	lea rsi, [rbp - 20]
	mov rdx, rax
	call drmp3_calculate_seek_points
	test eax, eax
	je .L1183e5
	mov eax, dword ptr [rbp - 20]
	mov rcx, qword ptr [r14 + 32808]
	xor edx, edx
	test rcx, rcx
	mov esi, eax
	cmove esi, edx
	test eax, eax
	cmovne rdx, rcx
	mov dword ptr [r14 + 32712], esi
	mov qword ptr [r14 + 32704], rdx
	jmp .L1183e5
	.size seek_song_decoder, . - seek_song_decoder
.endif

// Extracts the cover picture from a song file's tags.
.ifndef FROM_C_read_embedded_cover
	.section .text.read_embedded_cover,"ax",@progbits
	.globl read_embedded_cover
	.type read_embedded_cover,@function
read_embedded_cover:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 376
	mov rbx, rsi
	lea rsi, [rip + aRb]
	mov r15, rdx
	mov r14, rdi
	call qword ptr [rip + fopen_ptr]
	vxorps xmm0, xmm0, xmm0
	mov rdi, r14
	mov r12, rax
	vmovups ymmword ptr [rbp - 144], ymm0
	mov qword ptr [rbp - 128], rbx
	vzeroupper
	call get_song_file_type
	mov qword ptr [rbp - 48], r12
	test r12, r12
	je .L119ce9
	mov qword ptr [rbp - 160], r15
	cmp eax, 3
	je .L119cf0
	cmp eax, 4
	jne .L119dcd
	movabs rax, -6148914691236517205
	mov rdx, rbx
	xor esi, esi
	xor r15d, r15d
	mulx rbx, rbx, rax
	mov rdi, qword ptr [rbp - 48]
	xor edx, edx
	call qword ptr [rip + fseek_ptr]
	test eax, eax
	jne .L119fc5
	mov r12, qword ptr [rip + fread_ptr]
	shr rbx
	xor edi, edi
	xor r13d, r13d
	xor edx, edx
	lea rax, [4*rbx + 1048576]
	mov qword ptr [rbp - 152], rax
	lea rax, [rbp - 112]
.L119b0d:
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [rbp - 56], rdx
	mov rbx, rdi
	mov esi, 1
	mov edx, 27
	mov rdi, rax
	call r12
	cmp rax, 27
	jne .L119fbc
	cmp dword ptr [rbp - 112], 1399285583
	jne .L119fbc
	movzx r14d, byte ptr [rbp - 86]
	mov rcx, qword ptr [rbp - 48]
	mov esi, 1
	lea rdi, [rbp - 416]
	mov rdx, r14
	call r12
	cmp rax, r14
	jne .L119fbc
	mov rax, r14
	mov rdi, rbx
	test r14, r14
	je .L119c6d
	mov r14, qword ptr [rbp - 56]
	mov r12d, 1
	mov qword ptr [rbp - 72], rax
.L119b80:
	movzx ebx, byte ptr [rbp + r12 - 417]
	test r15d, r15d
	je .L119be0
	lea rcx, [r14 + rbx]
	cmp rcx, r13
	jbe .L119c10
	mov rdx, qword ptr [rbp - 152]
	test r13, r13
	lea r13, [r13 + r13]
	mov eax, 65536
	cmove r13, rax
	cmp r13, rdx
	cmovae r13, rdx
	cmp rcx, r13
	ja .L119fbf
	mov rsi, r13
	mov r15, rdi
	call qword ptr [rip + realloc_ptr]
	mov rdi, r15
	lea rcx, [r14 + rbx]
	mov r15, rax
	test rax, rax
	jne .L119c13
	jmp .L119fbf
	nop
.L119be0:
	mov r15, rdi
	mov rdi, qword ptr [rbp - 48]
	mov rsi, rbx
	mov edx, 1
	call qword ptr [rip + fseek_ptr]
	xor ecx, ecx
	test eax, eax
	mov rdi, r15
	mov rdx, r14
	setne cl
	lea ecx, [rcx + 2*rcx]
	jmp .L119c42
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L119c10:
	mov r15, rdi
.L119c13:
	add r14, r15
	mov esi, 1
	mov rdx, rbx
	mov rdi, r14
	mov r14, rcx
	mov rcx, qword ptr [rbp - 48]
	call qword ptr [rip + fread_ptr]
	mov rdx, r14
	mov ecx, 1
	mov rdi, r15
	cmp rax, rbx
	jne .L119fbf
.L119c42:
	mov rax, qword ptr [rbp - 72]
	xor r15d, r15d
	cmp ebx, 255
	setne r15b
	add r15d, ecx
	cmp r12, rax
	jae .L119c71
	inc r12
	mov r14, rdx
	cmp r15d, 2
	jb .L119b80
	jmp .L119c71
.L119c6d:
	mov rdx, qword ptr [rbp - 56]
.L119c71:
	mov r12, qword ptr [rip + fread_ptr]
	lea rax, [rbp - 112]
	cmp r15d, 2
	jl .L119b0d
	jne .L119fbf
	cmp rdx, 16
	jb .L119fbf
	mov eax, 1919907331
	mov ecx, 1936286322
	xor eax, dword ptr [rdi]
	xor ecx, dword ptr [rdi + 3]
	or ecx, eax
	jne .L119fbf
	mov r14d, dword ptr [rdi + 7]
	lea rax, [rdx - 15]
	cmp rax, r14
	jb .L119fbf
	add r14d, 4
	mov r15d, dword ptr [rdi + r14 + 7]
	test r15d, r15d
	je .L119fbf
	add r14, 11
	lea rax, [rdx - 4]
	mov qword ptr [rbp - 64], rdi
	mov qword ptr [rbp - 56], rdx
	mov qword ptr [rbp - 72], rax
	jmp .L11a045
.L119ce9:
	xor eax, eax
	jmp .L119fe7
.L119cf0:
	mov rcx, qword ptr [rbp - 48]
	lea rdi, [rbp - 416]
	mov esi, 1
	mov edx, 12
	call qword ptr [rip + fread_ptr]
	cmp rax, 12
	jne .L119fc5
	cmp dword ptr [rbp - 416], 1179011410
	jne .L119fc5
	cmp dword ptr [rbp - 408], 1163280727
	jne .L119fc5
	mov rdi, qword ptr [rbp - 48]
	mov esi, 12
	xor edx, edx
	mov ebx, 12
	call qword ptr [rip + fseek_ptr]
	test eax, eax
	jne .L119fc5
	mov r12, qword ptr [rip + fread_ptr]
	mov r13, qword ptr [rip + strncasecmp_ptr]
	mov r15, qword ptr [rip + fseek_ptr]
	lea r14, [rbp - 416]
.L119d6f:
	mov rcx, qword ptr [rbp - 48]
	mov esi, 1
	mov edx, 8
	mov rdi, r14
	call r12
	cmp rax, 8
	jne .L119fc5
	mov edx, 4
	mov rdi, r14
	lea rsi, [rip + aId3]
	call r13
	test eax, eax
	je .L119ff9
	mov eax, dword ptr [rbp - 412]
	mov rdi, qword ptr [rbp - 48]
	xor edx, edx
	add rbx, rax
	and eax, 1
	lea rbx, [rax + rbx + 8]
	mov rsi, rbx
	call r15
	test eax, eax
	je .L119d6f
	jmp .L119fc5
.L119dcd:
	mov rcx, qword ptr [rbp - 48]
	lea rdi, [rbp - 416]
	mov esi, 1
	mov edx, 10
	mov ebx, eax
	call qword ptr [rip + fread_ptr]
	cmp rax, 10
	jne .L119e0f
	movzx eax, word ptr [rbp - 416]
	movzx ecx, byte ptr [rbp - 414]
	xor eax, 17481
	xor ecx, 51
	or cx, ax
	je .L119f6a
.L119e0f:
	xor r15d, r15d
.L119e12:
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [rbp - 144]
	xor esi, esi
	call read_id3_cover_picture
	cmp ebx, 2
	jne .L119fc5
	cmp dword ptr [rbp - 120], 0
	jne .L119fc5
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r15
	xor edx, edx
	call qword ptr [rip + fseek_ptr]
	test eax, eax
	jne .L119fc5
	mov rcx, qword ptr [rbp - 48]
	lea rdi, [rbp - 112]
	mov esi, 1
	mov edx, 4
	call qword ptr [rip + fread_ptr]
	cmp rax, 4
	jne .L119fc5
	cmp dword ptr [rbp - 112], 1130450022
	jne .L119fc5
	mov r13, qword ptr [rip + fseek_ptr]
	add r15, 4
.L119e88:
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r15
	xor edx, edx
	call r13
	test eax, eax
	jne .L119fc5
	mov rcx, qword ptr [rbp - 48]
	mov esi, 1
	mov edx, 4
	lea rdi, [rbp - 112]
	call qword ptr [rip + fread_ptr]
	cmp rax, 4
	jne .L119fc5
	movzx eax, byte ptr [rbp - 111]
	movzx ecx, byte ptr [rbp - 110]
	movzx r12d, byte ptr [rbp - 112]
	movzx ebx, byte ptr [rbp - 109]
	shl eax, 16
	shl ecx, 8
	or ecx, eax
	or ebx, ecx
	mov ecx, r12d
	and cl, 127
	cmp cl, 6
	jne .L119f54
	mov rax, qword ptr [rbp - 128]
	mov ecx, 65536
	add rax, rcx
	cmp rax, rbx
	jb .L119f54
	cmp rbx, 1
	mov rdi, rbx
	adc rdi, 0
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L119f54
	mov rdi, qword ptr [rbp - 48]
	lea rsi, [r15 + 4]
	xor edx, edx
	mov r14, rax
	call r13
	test eax, eax
	jne .L119f4b
	mov rcx, qword ptr [rbp - 48]
	mov esi, 1
	mov rdi, r14
	mov rdx, rbx
	call qword ptr [rip + fread_ptr]
	cmp rax, rbx
	jne .L119f4b
	mov rdi, r14
	mov rsi, rbx
	lea rdx, [rbp - 144]
	call read_flac_picture_block
.L119f4b:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
.L119f54:
	test r12b, r12b
	js .L119fc5
	cmp dword ptr [rbp - 120], 0
	lea r15, [rbx + r15 + 4]
	je .L119e88
	jmp .L119fc5
.L119f6a:
	movzx eax, byte ptr [rbp - 410]
	movzx ecx, byte ptr [rbp - 409]
	and eax, 127
	and ecx, 127
	shl eax, 21
	shl ecx, 14
	or ecx, eax
	movzx eax, byte ptr [rbp - 408]
	and eax, 127
	shl eax, 7
	or eax, ecx
	movzx ecx, byte ptr [rbp - 407]
	and ecx, 127
	test byte ptr [rbp - 411], 16
	lea rdx, [rcx + rax]
	lea r15, [rcx + rax + 10]
	cmove r15, rdx
	add r15, 10
	jmp .L119e12
.L119fbc:
	mov rdi, rbx
.L119fbf:
	call qword ptr [rip + free_ptr]
.L119fc5:
	mov rdi, qword ptr [rbp - 48]
	call qword ptr [rip + fclose_ptr]
	mov rax, qword ptr [rbp - 136]
	mov rcx, qword ptr [rbp - 160]
	mov qword ptr [rcx], rax
	mov rax, qword ptr [rbp - 144]
.L119fe7:
	add rsp, 376
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L119ff9:
	mov rdi, qword ptr [rbp - 48]
	add rbx, 8
	lea rdx, [rbp - 144]
	mov rsi, rbx
	call read_id3_cover_picture
	jmp .L119fc5
.L11a012:
	mov rdi, r13
	lea rdx, [rbp - 144]
	call read_flac_picture_block
	mov rdi, r13
	call qword ptr [rip + free_ptr]
	mov ebx, dword ptr [r12]
.L11a02e:
	mov rdi, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 56]
.L11a036:
	add ebx, 4
	add r14, rbx
	dec r15d
	je .L119fbf
.L11a045:
	cmp dword ptr [rbp - 120], 0
	jne .L119fbf
	lea rax, [r14 + 4]
	cmp rax, rdx
	ja .L119fbf
	mov rax, qword ptr [rbp - 72]
	mov ebx, dword ptr [rdi + r14]
	sub rax, r14
	cmp rax, rbx
	jb .L119fbf
	cmp ebx, 24
	jb .L11a036
	lea r12, [rdi + r14]
	mov edx, 23
	lea rsi, [rip + aMetadataBlockP]
	lea rdi, [r12 + 4]
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	jne .L11a02e
	mov rdi, rbx
	call qword ptr [rip + malloc_ptr]
	mov rdi, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 56]
	test rax, rax
	je .L11a036
	mov r13, rax
	lea rax, [rbx - 23]
	xor esi, esi
	xor ecx, ecx
	xor edx, edx
	xor edi, edi
	jmp .L11a0d7
.L11a0bb:
	add edx, -2
	shrx r8d, ecx, edx
	mov byte ptr [r13 + rsi], r8b
	inc rsi
.L11a0cb:
	inc rdi
	cmp rax, rdi
	je .L11a012
.L11a0d7:
	movzx r8d, byte ptr [r12 + rdi + 27]
	lea r9d, [r8 - 65]
	cmp r9b, 25
	ja .L11a0ed
	add r8d, -65
	jmp .L11a127
.L11a0ed:
	lea r9d, [r8 - 97]
	cmp r9b, 25
	ja .L11a0fd
	add r8d, -71
	jmp .L11a127
.L11a0fd:
	lea r9d, [r8 - 48]
	cmp r9b, 9
	ja .L11a10d
	add r8d, 4
	jmp .L11a127
.L11a10d:
	cmp r8d, 43
	je .L11a121
	cmp r8d, 47
	jne .L11a0cb
	mov r8d, 63
	jmp .L11a127
.L11a121:
	mov r8d, 62
.L11a127:
	shl ecx, 6
	or ecx, r8d
	cmp edx, 2
	jge .L11a0bb
	add edx, 6
	jmp .L11a0cb
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size read_embedded_cover, . - read_embedded_cover
.endif

// Finds the picture frame of an ID3 tag.
.ifndef FROM_C_read_id3_cover_picture
	.section .text.read_id3_cover_picture,"ax",@progbits
	.globl read_id3_cover_picture
	.type read_id3_cover_picture,@function
read_id3_cover_picture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov rbx, rdx
	xor edx, edx
	mov r13, rsi
	mov r15, rdi
	call qword ptr [rip + fseek_ptr]
	test eax, eax
	jne .L11a280
	lea rdi, [rbp - 82]
	mov esi, 1
	mov edx, 10
	mov rcx, r15
	call qword ptr [rip + fread_ptr]
	cmp rax, 10
	jne .L11a280
	movzx eax, word ptr [rbp - 82]
	movzx ecx, byte ptr [rbp - 80]
	movzx r14d, byte ptr [rbp - 79]
	xor eax, 17481
	xor ecx, 51
	or cx, ax
	lea ecx, [r14 - 5]
	setne al
	cmp cl, -3
	setb cl
	or cl, al
	jne .L11a280
	vmovd xmm0, dword ptr [rbp - 76]
	xor eax, eax
	cmp r14b, 2
	vpand xmm0, xmm0, xmmword ptr [rip + audio_decode_block_ab6c10]
	setne al
	lea rcx, [4*rax + 6]
	mov qword ptr [rbp - 96], rcx
	vpmovzxbd xmm0, xmm0
	vpsllvd xmm0, xmm0, xmmword ptr [rip + audio_decode_block_ab8dc0]
	vpshufd xmm1, xmm0, 238
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vmovd r12d, xmm0
	cmp rcx, r12
	ja .L11a280
	mov eax, 1048576
	add rax, qword ptr [rbx + 16]
	cmp rax, r12
	jb .L11a280
	mov rdi, r12
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L11a280
	add r13, 10
	mov rdi, r15
	xor edx, edx
	mov qword ptr [rbp - 64], rax
	mov rsi, r13
	call qword ptr [rip + fseek_ptr]
	mov rdi, qword ptr [rbp - 64]
	test eax, eax
	jne .L11a301
	mov esi, 1
	mov rdx, r12
	mov rcx, r15
	call qword ptr [rip + fread_ptr]
	mov rdi, qword ptr [rbp - 64]
	cmp rax, r12
	jne .L11a301
	movzx r13d, byte ptr [rbp - 77]
	test r13b, r13b
	sets al
	cmp r14b, 4
	setb cl
	and cl, al
	cmp cl, 1
	jne .L11a2bb
	xor r15d, r15d
	xor eax, eax
	jmp .L11a29a
.L11a280:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L11a28f:
	inc rax
	inc r15
	cmp rax, r12
	jae .L11a2be
.L11a29a:
	movzx ecx, byte ptr [rdi + rax]
	mov byte ptr [rdi + r15], cl
	cmp cl, -1
	jne .L11a28f
	lea rcx, [rax + 1]
	cmp rcx, r12
	jae .L11a28f
	cmp byte ptr [rdi + rax + 1], 0
	cmove rax, rcx
	jmp .L11a28f
.L11a2bb:
	mov r15, r12
.L11a2be:
	xor r12d, r12d
	test r13b, 64
	je .L11a2f0
	cmp r14b, 3
	jb .L11a2f0
	cmp r15, 4
	jb .L11a2f0
	cmp r14b, 3
	jne .L11a2e4
	movbe r12d, dword ptr [rdi]
	add r12, 4
	jmp .L11a2f0
.L11a2e4:
	call decode_id3_syncsafe_size
	mov rdi, qword ptr [rbp - 64]
	mov r12, rax
.L11a2f0:
	mov byte ptr [rbp - 41], r13b
	mov rax, qword ptr [rbp - 96]
	lea r9, [r12 + rax]
	cmp r9, r15
	jbe .L11a315
.L11a301:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp qword ptr [rip + free_ptr]
.L11a315:
	xor ecx, ecx
	cmp r14b, 2
	lea rax, [rip + aPic]
	lea rdx, [rip + aApic]
	cmove rdx, rax
	setne cl
	mov eax, 12
	mov qword ptr [rbp - 120], rdx
	add rcx, 3
	cmp r14b, 4
	mov edx, 192
	cmove edx, eax
	mov qword ptr [rbp - 128], rcx
	mov dword ptr [rbp - 100], edx
	jmp .L11a379
.L11a352:
	mov rdi, rbx
	call keep_cover_picture
	mov r10, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 64]
.L11a362:
	mov rax, qword ptr [rbp - 96]
	mov r12, qword ptr [rbp - 56]
	add r12, rax
	add r12, r10
	lea r9, [r12 + rax]
	cmp r9, r15
	ja .L11a301
.L11a379:
	cmp byte ptr [rdi + r12], 0
	je .L11a301
	cmp dword ptr [rbx + 24], 0
	jne .L11a301
	lea r13, [rdi + r12]
	cmp r14b, 2
	jne .L11a3bf
	movzx eax, byte ptr [r13 + 4]
	movzx ecx, byte ptr [r13 + 3]
	movzx edx, byte ptr [r13 + 6]
	movzx esi, byte ptr [r13 + 7]
	mov r11d, eax
	shl ecx, 16
	shl r11d, 8
	or r11d, ecx
	movzx ecx, byte ptr [r13 + 5]
	or r11, rcx
	jmp .L11a3ec
.L11a3bf:
	movzx eax, byte ptr [r13 + 4]
	movzx ecx, byte ptr [r13 + 5]
	mov edx, eax
	mov esi, ecx
	shl edx, 24
	shl esi, 16
	or esi, edx
	movzx edx, byte ptr [r13 + 6]
	mov r11d, edx
	shl r11d, 8
	or r11d, esi
	movzx esi, byte ptr [r13 + 7]
	or r11, rsi
.L11a3ec:
	cmp r14b, 4
	jne .L11a4e9
	mov r8d, ecx
	or r8b, dl
	or r8b, sil
	or r8b, al
	js .L11a4e9
	and al, 127
	and cl, 127
	and dl, 127
	and sil, 127
	movzx r10d, al
	movzx r8d, cl
	mov rax, r9
	movzx r9d, dl
	movzx esi, sil
	shl r10d, 21
	shl r8d, 14
	shl r9d, 7
	mov qword ptr [rbp - 56], rax
	lea rcx, [r8 + r10]
	or rcx, r9
	or rcx, rsi
	add rax, rcx
	mov qword ptr [rbp - 112], rcx
	lea rcx, [rax + 4]
	mov rdx, rax
	cmp rcx, r15
	setbe cl
	sub rdx, -4
	jae .L11a49a
	cmp rdx, r15
	ja .L11a49a
	add r10, qword ptr [rbp - 56]
	add r8, r9
	add r8, r10
	lea rsi, [rsi + r8 + 1]
.L11a46f:
	movzx ecx, byte ptr [rdi + rsi - 1]
	lea r8d, [rcx - 65]
	cmp r8b, 26
	setb r8b
	add cl, -48
	cmp cl, 10
	setb cl
	or cl, r8b
	cmp cl, 1
	jne .L11a49a
	cmp rsi, rdx
	lea rsi, [rsi + 1]
	jb .L11a46f
.L11a49a:
	cmp rax, r15
	jae .L11a4b7
	mov r9, qword ptr [rbp - 56]
	test cl, cl
	jne .L11a4bb
.L11a4a7:
	cmp byte ptr [rdi + rax], 0
	jne .L11a4bb
	inc rax
	cmp rax, r15
	jb .L11a4a7
	jmp .L11a4e5
.L11a4b7:
	mov r9, qword ptr [rbp - 56]
.L11a4bb:
	cmp rax, r15
	sete al
	or cl, al
	jne .L11a4e5
	lea rsi, [r11 + r9]
	mov rdx, r15
	mov qword ptr [rbp - 72], r11
	call is_id3_frame_or_padding
	mov r9, qword ptr [rbp - 56]
	mov r11, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 64]
	test eax, eax
	jne .L11a4e9
.L11a4e5:
	mov r11, qword ptr [rbp - 112]
.L11a4e9:
	mov rax, r15
	sub rax, r9
	cmp r11, rax
	ja .L11a301
	mov qword ptr [rbp - 72], r11
	mov qword ptr [rbp - 56], r12
	xor r12d, r12d
	cmp r14b, 3
	jb .L11a50e
	movzx r12d, byte ptr [r13 + 9]
.L11a50e:
	mov rsi, qword ptr [rbp - 120]
	mov rdx, qword ptr [rbp - 128]
	mov rdi, r13
	call qword ptr [rip + memcmp_ptr]
	mov ecx, r12d
	and ecx, dword ptr [rbp - 100]
	mov rdi, qword ptr [rbp - 64]
	mov r10, qword ptr [rbp - 72]
	or ecx, eax
	jne .L11a362
	add r13, qword ptr [rbp - 96]
	cmp r14b, 4
	jne .L11a5ac
	cmp byte ptr [rbp - 41], 0
	mov rax, r10
	setns cl
	sub rax, 4
	setae dl
	and dl, r12b
	movzx edx, dl
	test dl, dl
	lea r13, [r13 + 4*rdx]
	cmove rax, r10
	test r12b, 2
	sete dl
	test dl, cl
	jne .L11a5bd
	test rax, rax
	je .L11a667
	xor edx, edx
	xor ecx, ecx
	jmp .L11a586
.L11a57b:
	inc rdx
	inc rcx
	cmp rdx, rax
	jae .L11a5af
.L11a586:
	movzx esi, byte ptr [r13 + rdx]
	mov byte ptr [r13 + rcx], sil
	cmp sil, -1
	jne .L11a57b
	lea rsi, [rdx + 1]
	cmp rsi, rax
	jae .L11a57b
	cmp byte ptr [r13 + rdx + 1], 0
	cmove rdx, rsi
	jmp .L11a57b
.L11a5ac:
	mov rcx, r10
.L11a5af:
	mov edx, 4
	mov rax, rcx
	cmp r14b, 2
	je .L11a5e3
.L11a5bd:
	mov edx, 2
	cmp rax, 2
	jb .L11a5e3
	mov edx, 1
.L11a5cd:
	cmp byte ptr [r13 + rdx], 0
	je .L11a5e0
	inc rdx
	cmp rax, rdx
	jne .L11a5cd
	mov rdx, rax
.L11a5e0:
	inc rdx
.L11a5e3:
	xor ecx, ecx
	cmp rdx, rax
	jae .L11a5f5
	xor ecx, ecx
	cmp byte ptr [r13 + rdx], 3
	sete cl
.L11a5f5:
	lea r9, [rdx + 1024]
	lea rsi, [rdx + 1]
	cmp rax, r9
	cmovb r9, rax
	cmp rsi, r9
	jae .L11a362
	lea rsi, [r13 + rdx + 1]
	not rdx
	add r9, rdx
	add rdx, rax
	jmp .L11a62f
.L11a620:
	inc rsi
	dec rdx
	dec r9
	je .L11a362
.L11a62f:
	cmp rdx, 9
	jb .L11a620
	movzx eax, word ptr [rsi]
	movzx r8d, byte ptr [rsi + 2]
	xor eax, 55551
	xor r8d, 255
	or r8w, ax
	je .L11a352
	movabs rax, 727905341920923785
	cmp qword ptr [rsi], rax
	jne .L11a620
	jmp .L11a352
.L11a667:
	xor eax, eax
	mov edx, 2
	xor ecx, ecx
	jmp .L11a5f5
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size read_id3_cover_picture, . - read_id3_cover_picture
.endif

// Turns a four byte syncsafe number into an integer.
.ifndef FROM_C_decode_id3_syncsafe_size
	.section .text.decode_id3_syncsafe_size,"ax",@progbits
	.globl decode_id3_syncsafe_size
	.type decode_id3_syncsafe_size,@function
decode_id3_syncsafe_size:
	vmovd xmm0, dword ptr [rdi]
	vpand xmm0, xmm0, xmmword ptr [rip + audio_decode_block_ab6c10]
	vpmovzxbd xmm0, xmm0
	vpsllvd xmm0, xmm0, xmmword ptr [rip + audio_decode_block_ab8dc0]
	vpshufd xmm1, xmm0, 238
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vmovd eax, xmm0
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
	.size decode_id3_syncsafe_size, . - decode_id3_syncsafe_size
.endif

// Converts an ID3 text field of any encoding to UTF-8.
.ifndef FROM_C_decode_id3_text
	.section .text.decode_id3_text,"ax",@progbits
	.globl decode_id3_text
	.type decode_id3_text,@function
decode_id3_text:
	test rcx, rcx
	je .L1226ee
	push rbp
	push r15
	push r14
	push rbx
	movzx eax, byte ptr [rdx]
	lea r8, [rcx - 1]
	cmp al, 2
	sete r9b
	cmp al, 1
	sete r10b
	cmp rcx, 3
	setae cl
	and cl, r10b
	cmp cl, 1
	jne .L1226f5
	movzx ecx, byte ptr [rdx + 1]
	cmp ecx, 254
	je .L122703
	cmp ecx, 255
	jne .L122709
	cmp byte ptr [rdx + 2], -2
	jne .L122709
.L1226d7:
	cmp cl, -2
	mov r14d, 2
	sete r9b
	cmp r14, r8
	jb .L122718
	jmp .L122874
.L1226ee:
	xor ecx, ecx
	mov byte ptr [rdi + rcx], 0
	ret
.L1226f5:
	xor r14d, r14d
	cmp r14, r8
	jae .L122874
	jmp .L122718
.L122703:
	cmp byte ptr [rdx + 2], -1
	je .L1226d7
.L122709:
	xor r14d, r14d
	xor r9d, r9d
	cmp r14, r8
	jae .L122874
.L122718:
	lea r10d, [rax - 1]
	xor ecx, ecx
	jmp .L12272f
.L122720:
	mov r14, rbx
	mov rcx, r11
	cmp rbx, r8
	jae .L12284a
.L12272f:
	lea rbx, [r14 + 1]
	cmp r10b, 1
	ja .L122760
	cmp rbx, r8
	jae .L1228a7
	movzx r11d, byte ptr [rdx + r14 + 1]
	test r9b, r9b
	je .L122770
	movzx ebp, byte ptr [rdx + rbx + 1]
	shl r11d, 8
	jmp .L122778
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L122760:
	movzx ebp, byte ptr [rdx + r14 + 1]
	jmp .L12279b
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L122770:
	movzx ebp, byte ptr [rdx + rbx + 1]
	shl ebp, 8
.L122778:
	or ebp, r11d
	add r14, 2
	mov r15d, 63
	mov r11d, ebp
	mov rbx, r14
	and r11d, 63488
	cmp r11d, 55296
	je .L1227f3
.L12279b:
	test ebp, ebp
	je .L122847
	cmp al, 3
	je .L1227f0
	cmp ebp, 127
	jbe .L1227f0
	cmp ebp, 2047
	ja .L122805
	lea r11, [rcx + 2]
	cmp r11, rsi
	jae .L1228a7
	mov r14d, ebp
	and bpl, 63
	shr r14d, 6
	or bpl, -128
	or r14b, -64
	mov byte ptr [rdi + rcx], r14b
	mov byte ptr [rdi + rcx + 1], bpl
	jmp .L122720
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1227f0:
	mov r15d, ebp
.L1227f3:
	lea r11, [rcx + 1]
	cmp r11, rsi
	jae .L122850
	mov byte ptr [rdi + rcx], r15b
	jmp .L122720
.L122805:
	lea r11, [rcx + 3]
	cmp r11, rsi
	jae .L1228a7
	mov r14d, ebp
	shr r14d, 12
	or r14b, -32
	mov byte ptr [rdi + rcx], r14b
	mov r14d, ebp
	and bpl, 63
	shr r14d, 6
	or bpl, -128
	and r14b, 63
	or r14b, -128
	mov byte ptr [rdi + rcx + 1], r14b
	mov byte ptr [rdi + rcx + 2], bpl
	jmp .L122720
.L122847:
	mov r11, rcx
.L12284a:
	cmp al, 3
	je .L122857
	jmp .L1228a4
.L122850:
	mov r11, rcx
	cmp al, 3
	jne .L1228a4
.L122857:
	test r11, r11
	je .L122874
	lea rdx, [r11 - 1]
.L122860:
	mov rax, rdx
	sub rdx, 1
	jb .L122878
	movzx ecx, byte ptr [rdi + rax]
	cmp cl, -64
	jl .L122860
	jmp .L12287b
.L122874:
	xor ecx, ecx
	jmp .L1228a7
.L122878:
	movzx ecx, byte ptr [rdi]
.L12287b:
	mov edx, 1
	test cl, cl
	jns .L12289a
	mov edx, 4
	cmp cl, -17
	ja .L12289a
	cmp cl, -32
	mov edx, 2
	sbb rdx, -1
.L12289a:
	add rdx, rax
	cmp rdx, r11
	cmova r11, rax
.L1228a4:
	mov rcx, r11
.L1228a7:
	pop rbx
	pop r14
	pop r15
	pop rbp
	mov byte ptr [rdi + rcx], 0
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
	.size decode_id3_text, . - decode_id3_text
.endif

// Takes TITLE and ARTIST from FLAC comment metadata.
.ifndef FROM_C_read_flac_comment_tags
	.section .text.read_flac_comment_tags,"ax",@progbits
	.globl read_flac_comment_tags
	.type read_flac_comment_tags,@function
read_flac_comment_tags:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp dword ptr [rsi], 4
	mov qword ptr [rbp - 48], rdi
	jne .L1228e9
	mov r15d, dword ptr [rsi + 40]
	test r15d, r15d
	je .L1228e9
	mov r14, qword ptr [rsi + 48]
	test r14, r14
	jne .L12290a
.L1228e9:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L122900:
	dec r15d
	lea r14, [r14 + rbx + 4]
	je .L1228e9
.L12290a:
	movsxd rbx, dword ptr [r14]
	cmp rbx, 7
	jb .L122900
	lea r13, [r14 + 4]
	mov edx, 6
	lea rsi, [rip + aTitle]
	mov rdi, r13
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	jne .L12293e
	mov rax, qword ptr [rbp - 48]
	mov r12, qword ptr [rax]
	cmp byte ptr [r12], 0
	je .L1229a7
.L12293e:
	cmp ebx, 7
	je .L122900
	mov edx, 7
	mov rdi, r13
	lea rsi, [rip + aArtist]
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	jne .L122900
	mov rax, qword ptr [rbp - 48]
	mov r12, qword ptr [rax + 8]
	cmp byte ptr [r12], 0
	jne .L122900
	mov rax, qword ptr [rbp - 48]
	lea rsi, [r14 + 11]
	lea r13d, [rbx - 7]
	mov rax, qword ptr [rax + 16]
	cmp rax, r13
	ja .L122a1f
	dec eax
	mov ecx, eax
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L122990:
	sub ecx, 1
	jb .L122a1c
	mov r13d, eax
	mov eax, ecx
	cmp byte ptr [rsi + r13], -64
	jl .L122990
	jmp .L122a1f
.L1229a7:
	mov rax, qword ptr [rbp - 48]
	lea rsi, [r14 + 10]
	lea r13d, [rbx - 6]
	mov rax, qword ptr [rax + 16]
	cmp rax, r13
	ja .L1229d6
	dec eax
	mov ecx, eax
.L1229c0:
	sub ecx, 1
	jb .L1229d3
	mov r13d, eax
	mov eax, ecx
	cmp byte ptr [rsi + r13], -64
	jl .L1229c0
	jmp .L1229d6
.L1229d3:
	xor r13d, r13d
.L1229d6:
	mov rdi, r12
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [r12 + r13], 0
	movzx eax, byte ptr [r12]
	test al, al
	je .L122900
	inc r12
	jmp .L122a10
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L122a00:
	movzx eax, byte ptr [r12]
	inc r12
	test al, al
	je .L122900
.L122a10:
	cmp al, 31
	ja .L122a00
	mov byte ptr [r12 - 1], 32
	jmp .L122a00
.L122a1c:
	xor r13d, r13d
.L122a1f:
	mov rdi, r12
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [r12 + r13], 0
	movzx eax, byte ptr [r12]
	test al, al
	je .L122900
	inc r12
	jmp .L122a60
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L122a50:
	movzx eax, byte ptr [r12]
	inc r12
	test al, al
	je .L122900
.L122a60:
	cmp al, 31
	ja .L122a50
	mov byte ptr [r12 - 1], 32
	jmp .L122a50
	int3
	int3
	int3
	int3
	.size read_flac_comment_tags, . - read_flac_comment_tags
.endif

// Copies a JPEG or PNG cover if it fits and ranks high enough.
.ifndef FROM_C_keep_cover_picture
	.section .text.keep_cover_picture,"ax",@progbits
	.globl keep_cover_picture
	.type keep_cover_picture,@function
keep_cover_picture:
	cmp rdx, 9
	jb .L12e93f
	movzx eax, word ptr [rsi]
	movzx r8d, byte ptr [rsi + 2]
	xor eax, 55551
	xor r8d, 255
	or r8w, ax
	je .L12e940
	movabs rax, 727905341920923785
	cmp qword ptr [rsi], rax
	je .L12e940
.L12e93f:
	ret
.L12e940:
	cmp rdx, qword ptr [rdi + 16]
	ja .L12e93f
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, qword ptr [rdi]
	test rbx, rbx
	setne al
	test ecx, ecx
	sete r8b
	test r8b, al
	jne .L12e9b7
	mov r14, rdi
	mov rdi, rdx
	mov r15d, ecx
	mov r13, rdx
	mov r12, rsi
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L12e9b7
	mov rdx, r14
	mov ecx, r15d
	mov rsi, r12
	mov rdi, rax
	mov r14, r13
	mov r15, rdx
	mov rdx, r13
	mov r12d, ecx
	mov r13, rax
	call qword ptr [rip + memcpy_ptr]
	mov rdi, rbx
	call qword ptr [rip + free_ptr]
	mov qword ptr [r15], r13
	mov qword ptr [r15 + 8], r14
	mov dword ptr [r15 + 24], r12d
.L12e9b7:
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
	.size keep_cover_picture, . - keep_cover_picture
.endif

// Checks that a position holds a frame ID, zero padding or the tag's end.
.ifndef FROM_C_is_id3_frame_or_padding
	.section .text.is_id3_frame_or_padding,"ax",@progbits
	.globl is_id3_frame_or_padding
	.type is_id3_frame_or_padding,@function
is_id3_frame_or_padding:
	mov rcx, rsi
	sub rcx, -4
	setb r8b
	cmp rcx, rdx
	setbe al
	and r8b, al
	cmp r8b, 1
	jne .L12ea19
	lea r8, [rsi + 1]
	.byte 0x66,0x90
.L12e9f0:
	movzx eax, byte ptr [rdi + r8 - 1]
	lea r9d, [rax - 65]
	cmp r9b, 26
	setb r9b
	add al, -48
	cmp al, 10
	setb al
	or al, r9b
	cmp al, 1
	jne .L12ea19
	cmp r8, rcx
	lea r8, [r8 + 1]
	jb .L12e9f0
.L12ea19:
	cmp rsi, rdx
	setae cl
	or cl, al
	jne .L12ea3e
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12ea30:
	cmp byte ptr [rdi + rsi], 0
	jne .L12ea3e
	inc rsi
	cmp rsi, rdx
	jb .L12ea30
.L12ea3e:
	cmp rsi, rdx
	sete cl
	or al, cl
	movzx eax, al
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size is_id3_frame_or_padding, . - is_id3_frame_or_padding
.endif

// Decodes an audio packet, resamples it and hands it to the caller.
.ifndef FROM_C_decode_audio_packet
	.section .text.decode_audio_packet,"ax",@progbits
	.globl decode_audio_packet
	.type decode_audio_packet,@function
decode_audio_packet:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 40]
	.byte 0x67,0xe8,0x12,0xb0,0x0c,0x00
	test eax, eax
	js .L131090
	mov r14, qword ptr [rbx + 80]
	mov rdi, qword ptr [rbx + 40]
	mov rsi, r14
	.byte 0x67,0xe8,0xf9,0x84,0x0c,0x00
	test eax, eax
	jne .L1310ec
	lea r15, [rbx + 8352]
	lea r12, [r14 + 384]
	xor r13d, r13d
	jmp .L130cae
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L130c90:
	mov rdi, r14
	.byte 0x67,0xe8,0xc7,0x1a,0x70,0x00
.L130c99:
	mov rdi, qword ptr [rbx + 40]
	mov rsi, r14
	.byte 0x67,0xe8,0xba,0x84,0x0c,0x00
	test eax, eax
	jne .L1310ec
.L130cae:
	inc dword ptr [rbx + 8528]
	cmp r13, qword ptr [r14 + 136]
	jo .L130c90
	mov esi, dword ptr [r14 + 112]
	test esi, esi
	jle .L130c90
	mov eax, dword ptr [r14 + 180]
	test eax, eax
	jle .L130c90
	mov rdi, qword ptr [r15]
	test rdi, rdi
	je .L130cff
	cmp dword ptr [rbx + 8360], eax
	jne .L130cff
	mov eax, dword ptr [rbx + 8364]
	cmp eax, dword ptr [r14 + 116]
	jne .L130cff
	mov eax, dword ptr [rbx + 8368]
	cmp eax, dword ptr [r14 + 388]
	je .L130d9a
.L130cff:
	mov rdi, r15
	.byte 0x67,0xe8,0xa7,0xac,0x6d,0x00
	vmovups xmm0, xmmword ptr [rip + audio_decode_block_34842a8]
	mov rax, qword ptr [rip + audio_decode_long_34842b8]
	mov qword ptr [rbp - 64], rax
	vmovaps xmmword ptr [rbp - 80], xmm0
	mov r9d, dword ptr [r14 + 116]
	mov eax, dword ptr [r14 + 180]
	sub rsp, 8
	mov rdi, r15
	lea rsi, [rbp - 80]
	mov edx, 1
	mov ecx, 48000
	mov r8, r12
	push 0
	push 0
	push rax
	.byte 0x67,0xe8,0x52,0xaa,0x6d,0x00
	add rsp, 32
	test eax, eax
	js .L130ed5
	mov rdi, qword ptr [r15]
	.byte 0x67,0xe8,0x52,0xaf,0x6d,0x00
	test eax, eax
	js .L130ed5
	mov eax, dword ptr [r14 + 180]
	mov dword ptr [rbx + 8360], eax
	mov eax, dword ptr [r14 + 116]
	mov dword ptr [rbx + 8364], eax
	mov eax, dword ptr [r14 + 388]
	mov dword ptr [rbx + 8368], eax
	mov rdi, qword ptr [rbx + 8352]
	mov esi, dword ptr [r14 + 112]
.L130d9a:
	.byte 0x67,0xe8,0x80,0xdb,0x6d,0x00
	mov r12d, eax
	mov rax, qword ptr [rbx + 8376]
	cmp r12d, dword ptr [rbx + 8384]
	jle .L130dda
	movsxd rsi, r12d
	mov rdi, rax
	shl rsi, 2
	call qword ptr [rip + realloc_ptr]
	test rax, rax
	je .L131069
	mov qword ptr [rbx + 8376], rax
	mov dword ptr [rbx + 8384], r12d
.L130dda:
	mov qword ptr [rbp - 80], rax
	lea rsi, [rbp - 80]
	mov edx, r12d
	mov rdi, qword ptr [rbx + 8352]
	mov rcx, qword ptr [r14 + 96]
	mov r8d, dword ptr [r14 + 112]
	.byte 0x67,0xe8,0x46,0xbb,0x6d,0x00
	mov dword ptr [rbp - 44], eax
	mov rdi, qword ptr [r14 + 136]
	mov rax, qword ptr [rbx + 56]
	test rax, rax
	jne .L130e11
	mov rax, qword ptr [rbx + 16]
.L130e11:
	mov rax, qword ptr [rax + 48]
	movsxd rcx, dword ptr [rbx + 52]
	mov r15d, dword ptr [rbx + 8472]
	mov rax, qword ptr [rax + 8*rcx]
	mov rcx, qword ptr [rbx + 8464]
	lea rcx, [rcx + 4*rcx]
	mov rsi, qword ptr [rax + 32]
	lea rdx, [rcx + 2*rcx]
	lea r13, [rcx + 2*rcx + 7]
	test rdx, rdx
	cmovns r13, rdx
	movabs rdx, 386547056640001
	sar r13, 3
	add r13, qword ptr [rbx + 8424]
	.byte 0x67,0xe8,0xa2,0x91,0x70,0x00
	mov rcx, qword ptr [rbx + 8400]
	lea r12, [rcx + rax]
	test r15d, r15d
	je .L130f3a
	mov rdx, r12
	lea r15, [rbx + 8352]
	sub rdx, r13
	lea rsi, [rdx - 90001]
	cmp rsi, -135002
	ja .L130f41
	mov rsi, qword ptr [rbx + 8392]
	mov rdi, rax
	mov r8, rcx
	sub rdi, r13
	sub r8, rdx
	mov r12, r8
	lea rdi, [rdi + rsi + 179999]
	cmp rdi, 359999
	cmovb r12, rsi
	cmp rsi, rcx
	cmove r12, r8
	mov qword ptr [rbx + 8400], r12
	inc dword ptr [rbx + 8408]
	add r12, rax
	jmp .L130f41
.L130ed5:
	mov rdi, r15
	.byte 0x67,0xe8,0xd1,0xaa,0x6d,0x00
	mov rdi, r14
	.byte 0x67,0xe8,0x79,0x18,0x70,0x00
	mov eax, dword ptr [rbx + 8536]
	lea ecx, [rax + 1]
	cmp eax, 3
	mov dword ptr [rbx + 8536], ecx
	lea rcx, [rip + ffmpeg_log_function]
	setb al
	mov r8, qword ptr [rcx]
	test r8, r8
	setne cl
	and cl, al
	cmp cl, 1
	jne .L130c99
	mov esi, dword ptr [rbx + 8360]
	mov edx, dword ptr [rbx + 8364]
	mov ecx, dword ptr [rbx + 8368]
	lea rdi, [rip + aDecSwrInitFail]
	xor eax, eax
	call r8
	jmp .L130c99
.L130f3a:
	lea r15, [rbx + 8352]
.L130f41:
	mov rdi, r14
	.byte 0x67,0xe8,0x16,0x18,0x70,0x00
	mov r8d, dword ptr [rbp - 44]
	mov r13d, 0
	test r8d, r8d
	jle .L13105d
	sub r12, qword ptr [rbx + 8424]
	movabs rcx, -8608480567731124087
	mov rsi, qword ptr [rbx + 8376]
	lea rax, [8*r12]
	imul rcx
	lea r12, [rdx + 8*r12]
	mov rax, r12
	sar r12, 3
	shr rax, 63
	add r12, rax
	sub r12, qword ptr [rbx + 8464]
	mov eax, 0
	cmp r12, 96001
	cmovl rax, r12
	cmp dword ptr [rbx + 8472], 0
	cmovne rax, r12
	cmp rax, 2401
	jl .L131012
	test r12, r12
	jle .L13102f
	mov qword ptr [rbp - 56], rsi
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L130fd0:
	mov rax, qword ptr [rbx]
	cmp r12, 2048
	mov r13d, 2048
	lea rsi, [rip + audio_decode_data_34842c0]
	cmovb r13, r12
	mov edx, r13d
	mov rdi, qword ptr [rax]
	call qword ptr [rax + 56]
	test eax, eax
	js .L1310fd
	add qword ptr [rbx + 8464], r13
	sub r12, r13
	jg .L130fd0
	mov r8d, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 56]
	jmp .L13102f
.L131012:
	cmp rax, -2401
	jg .L13102f
	mov rcx, rax
	mov edx, r8d
	neg rcx
	cmp rcx, rdx
	jae .L13107e
	lea rsi, [rsi + 4*rcx]
	add r8d, eax
.L13102f:
	mov dword ptr [rbx + 8472], 1
	mov edx, r8d
	mov r12d, r8d
	mov rax, qword ptr [rbx]
	mov rdi, qword ptr [rax]
	call qword ptr [rax + 56]
	test eax, eax
	js .L1310fd
	movsxd rax, r12d
	xor r13d, r13d
	add qword ptr [rbx + 8464], rax
.L13105d:
	lea r12, [r14 + 384]
	jmp .L130c99
.L131069:
	mov rdi, r14
	.byte 0x67,0xe8,0xee,0x16,0x70,0x00
	lea r12, [r14 + 384]
	jmp .L130c99
.L13107e:
	inc dword ptr [rbx + 8540]
	lea r12, [r14 + 384]
	jmp .L130c99
.L131090:
	mov ecx, dword ptr [rbx + 8532]
	lea edx, [rcx + 1]
	cmp ecx, 5
	mov dword ptr [rbx + 8532], edx
	lea rdx, [rip + ffmpeg_log_function]
	setb cl
	mov r15, qword ptr [rdx]
	test r15, r15
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L1310ec
	lea rbx, [rip + media_decoder_error_text]
	mov edx, 80
	mov edi, eax
	mov r14d, eax
	mov rsi, rbx
	.byte 0x67,0xe8,0xaa,0xfd,0x6f,0x00
	lea rdi, [rip + aDecAudioSendPa]
	mov esi, r14d
	mov rdx, rbx
	xor eax, eax
	call r15
	xor eax, eax
	jmp .L1310ee
.L1310ec:
	xor eax, eax
.L1310ee:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1310fd:
	mov eax, 4294967295
	jmp .L1310ee
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size decode_audio_packet, . - decode_audio_packet
.endif
