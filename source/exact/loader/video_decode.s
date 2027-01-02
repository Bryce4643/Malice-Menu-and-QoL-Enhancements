// The exact code of loader/video_decode.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Sets up and announces the ring of I420 video frames for the menu.
.ifndef FROM_C_publish_video_ring
	.section .text.publish_video_ring,"ax",@progbits
	.globl publish_video_ring
	.type publish_video_ring,@function
publish_video_ring:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp byte ptr [rip + header_video_flags], 0
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	je .L2b68b
	cmp dword ptr [r15], 0
	jne .L2b68b
	or byte ptr [rip + video_decode_data_36c101c], 1
	mov eax, 4120
	add rax, qword ptr [rip + header_video_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L2b6d2
	lea rsi, [rip + video_decode_data_36c1010]
	mov rdi, rax
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct
.L2b68b:
	cmp byte ptr [rip + data_36c1149], 0
	je .L2b711
.L2b694:
	cmp dword ptr [r15 + 4], 0
	jne .L2b711
	or byte ptr [rip + video_decode_data_36c10fc], 1
	mov eax, 4148
	add rax, qword ptr [rip + header_video_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L2b6f7
	lea rsi, [rip + video_decode_data_36c10f0]
	mov rdi, rax
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L2b711
.L2b6d2:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + video_decode_data_36c1010]
	mov rsi, rax
	mov ecx, 28
	call write_game_memory
	cmp byte ptr [rip + data_36c1149], 0
	jne .L2b694
	jmp .L2b711
.L2b6f7:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + video_decode_data_36c10f0]
	mov rsi, rax
	mov ecx, 28
	call write_game_memory
.L2b711:
	mov eax, 6144
	add rax, qword ptr [rip + header_video_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov qword ptr [rip + video_decode_data_36c1160], 1145656904
	je .L2b74c
	lea rsi, [rip + video_decode_data_36c1160]
	mov rdi, rax
	mov edx, 8
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L2b766
.L2b74c:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + video_decode_data_36c1160]
	mov rsi, rax
	mov ecx, 8
	call write_game_memory
.L2b766:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + data_36c11e8], ymm0
	vmovups ymmword ptr [rip + data_36c11c8], ymm0
	vmovups ymmword ptr [rip + data_36c11a8], ymm0
	vmovups ymmword ptr [rip + data_36c1188], ymm0
	movzx eax, byte ptr [r15]
	mov byte ptr [rip + header_video_flags], al
	mov eax, dword ptr [r15]
	mov dword ptr [rip + video_decode_data_36c1180], eax
	test eax, eax
	je .L2b7d0
	movzx eax, word ptr [r14]
	mov word ptr [rip + data_36c1170], ax
	movzx eax, word ptr [rbx]
	mov word ptr [rip + data_36c1174], ax
	movzx ecx, word ptr [r14]
	imul ecx, eax
	lea ecx, [rcx + 2*rcx]
	shr ecx
	add ecx, 4095
	and ecx, 4294963200
	jmp .L2b7e4
.L2b7d0:
	mov word ptr [rip + data_36c1170], 0
	mov word ptr [rip + data_36c1174], 0
	xor ecx, ecx
.L2b7e4:
	mov dword ptr [rip + size], ecx
	cmp dword ptr [r15], 0
	je .L2b855
	mov eax, 851968
	xor edx, edx
	mov qword ptr [rip + video_decode_data_36c0fe8], 0
	mov qword ptr [rip + video_decode_data_36c1008], 0
	mov dword ptr [rip + header_video_ring_a], 1
	xor r13d, r13d
	mov r12d, 8
	div ecx
	mov rdi, qword ptr [rip + header_video_buffer]
	cmp eax, 8
	cmovb r12d, eax
	vzeroupper
	call qword ptr [rip + free_ptr]
	mov edi, dword ptr [rip + size]
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	mov qword ptr [rip + header_video_buffer], rax
	cmove r12d, r13d
	jmp .L2b85b
.L2b855:
	mov r12d, 8
.L2b85b:
	movzx eax, byte ptr [r15 + 4]
	mov byte ptr [rip + data_36c1149], al
	mov eax, dword ptr [r15 + 4]
	mov dword ptr [rip + video_decode_data_36c1184], eax
	test eax, eax
	je .L2b8a6
	movzx eax, word ptr [r14 + 2]
	mov word ptr [rip + data_36c1172], ax
	movzx eax, word ptr [rbx + 2]
	mov word ptr [rip + data_36c1176], ax
	movzx ecx, word ptr [r14 + 2]
	imul ecx, eax
	lea ecx, [rcx + 2*rcx]
	shr ecx
	add ecx, 4095
	and ecx, 4294963200
	jmp .L2b8ba
.L2b8a6:
	xor ecx, ecx
	mov word ptr [rip + data_36c1172], 0
	mov word ptr [rip + data_36c1176], 0
.L2b8ba:
	mov dword ptr [rip + data_36c117c], ecx
	cmp dword ptr [r15 + 4], 0
	je .L2b924
	mov eax, 327680
	xor edx, edx
	mov qword ptr [rip + video_decode_data_36c10c8], 0
	mov qword ptr [rip + video_decode_data_36c10e8], 0
	mov dword ptr [rip + header_video_ring_b], 1
	xor r13d, r13d
	div ecx
	mov rdi, qword ptr [rip + header_video_ring_header]
	cmp eax, r12d
	cmovb r12d, eax
	vzeroupper
	call qword ptr [rip + free_ptr]
	mov edi, dword ptr [rip + data_36c117c]
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	mov qword ptr [rip + header_video_ring_header], rax
	cmove r12d, r13d
.L2b924:
	cmp dword ptr [r15], 0
	je .L2b9d0
	cmp r12d, 2
	jbe .L2b9e1
	mov eax, dword ptr [rip + video_decode_data_36c101c]
	movzx ecx, word ptr [r14]
	movzx edx, word ptr [rbx]
	mov qword ptr [rip + video_decode_data_36c1010], 2
	mov dword ptr [rip + header_media_settings], 3685898903
	or eax, 1
	inc eax
	mov dword ptr [rip + video_decode_data_36c101c], eax
	mov word ptr [rip + video_decode_data_36c1020], cx
	mov word ptr [rip + video_decode_data_36c1022], dx
	mov word ptr [rip + video_decode_data_36c1024], cx
	mov word ptr [rip + video_decode_data_36c1026], dx
	mov dword ptr [rip + video_decode_data_36c1028], 900
	mov eax, 4120
	add rax, qword ptr [rip + header_video_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L2ba94
	lea rsi, [rip + video_decode_data_36c1010]
	mov rdi, rax
	mov edx, 28
	mov ecx, 1
	vzeroupper
	call copy_game_memory_direct
	cmp dword ptr [r15 + 4], 0
	jne .L2babc
	jmp .L2bb61
.L2b9d0:
	cmp dword ptr [r15 + 4], 0
	je .L2b9e1
	cmp r12d, 3
	jae .L2babc
.L2b9e1:
	mov rdi, qword ptr [rip + header_video_clock_a]
	lea rbx, [rip + close_memory_video]
	vzeroupper
	call rbx
	mov rdi, qword ptr [rip + header_video_buffer]
	mov r14, qword ptr [rip + free_ptr]
	call r14
	mov qword ptr [rip + header_video_clock_a], 0
	mov qword ptr [rip + header_video_buffer], 0
	mov byte ptr [rip + header_video_flags], 0
	mov rdi, qword ptr [rip + header_video_clock_b]
	call rbx
	mov rdi, qword ptr [rip + header_video_ring_header]
	call r14
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rip + header_video_clock_b], 0
	mov byte ptr [rip + data_36c1149], 0
	mov byte ptr [rip + is_header_video_open], 0
	vmovups ymmword ptr [rip + header_video_slot_c], ymm0
	vmovups ymmword ptr [rip + header_video_ring_header], ymm0
	vmovups ymmword ptr [rip + size], ymm0
	vmovups ymmword ptr [rip + header_video_slot_a], ymm0
	vmovups ymmword ptr [rip + header_video_slot_b], ymm0
	vmovups ymmword ptr [rip + data_36c11e8], ymm0
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L2ba94:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + video_decode_data_36c1010]
	mov rsi, rax
	mov ecx, 28
	vzeroupper
	call write_game_memory
	cmp dword ptr [r15 + 4], 0
	je .L2bb61
.L2babc:
	mov eax, dword ptr [rip + video_decode_data_36c10fc]
	movzx ecx, word ptr [r14 + 2]
	movzx edx, word ptr [rbx + 2]
	mov qword ptr [rip + video_decode_data_36c10f0], 2
	mov dword ptr [rip + header_media_state_b], 3737825729
	or eax, 1
	inc eax
	mov dword ptr [rip + video_decode_data_36c10fc], eax
	mov word ptr [rip + video_decode_data_36c1100], cx
	mov word ptr [rip + video_decode_data_36c1102], dx
	mov word ptr [rip + video_decode_data_36c1104], cx
	mov word ptr [rip + video_decode_data_36c1106], dx
	mov dword ptr [rip + video_decode_data_36c1108], 900
	mov eax, 4148
	add rax, qword ptr [rip + header_video_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L2bb44
	lea rsi, [rip + video_decode_data_36c10f0]
	mov rdi, rax
	mov edx, 28
	mov ecx, 1
	vzeroupper
	call copy_game_memory_direct
	jmp .L2bb61
.L2bb44:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + video_decode_data_36c10f0]
	mov rsi, rax
	mov ecx, 28
	vzeroupper
	call write_game_memory
.L2bb61:
	mov rax, qword ptr [rip + header_video_tsc_rate]
	mov qword ptr [rip + video_decode_data_36c1168], rax
	mov eax, 6144
	add rax, qword ptr [rip + header_video_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov dword ptr [rip + data_36c1164], r12d
	je .L2bba6
	lea rsi, [rip + video_decode_data_36c1160]
	mov rdi, rax
	mov edx, 168
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L2bbc0
.L2bba6:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + video_decode_data_36c1160]
	mov rsi, rax
	mov ecx, 168
	call write_game_memory
.L2bbc0:
	movzx edx, word ptr [rip + data_36c1170]
	movzx ecx, word ptr [rip + data_36c1174]
	movzx r8d, word ptr [rip + data_36c1172]
	movzx r9d, word ptr [rip + data_36c1176]
	lea rdi, [rip + aHdrpicVideoRin]
	mov esi, r12d
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp log_printf
	int3
	int3
	int3
	.size publish_video_ring, . - publish_video_ring
.endif

// Decoder callback that keeps the stream's format information.
.ifndef FROM_C_store_video_format
	.section .text.store_video_format,"ax",@progbits
	.globl store_video_format
	.type store_video_format,@function
store_video_format:
	mov rax, qword ptr [rsi + 96]
	mov qword ptr [rdi + 152], rax
	vmovups ymm0, ymmword ptr [rsi]
	vmovups ymm1, ymmword ptr [rsi + 32]
	vmovups ymm2, ymmword ptr [rsi + 64]
	vmovups ymmword ptr [rdi + 120], ymm2
	vmovups ymmword ptr [rdi + 88], ymm1
	vmovups ymmword ptr [rdi + 56], ymm0
	mov dword ptr [rdi + 28], 1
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
	.size store_video_format, . - store_video_format
.endif

// Decoder callback that returns a frame buffer if one is free and large enough.
.ifndef FROM_C_get_free_video_frame
	.section .text.get_free_video_frame,"ax",@progbits
	.globl get_free_video_frame
	.type get_free_video_frame,@function
get_free_video_frame:
	mov eax, dword ptr [rdi + 74092]
	sub eax, dword ptr [rdi + 74088]
	cmp eax, 3
	jbe .L6ebd4
	xor eax, eax
	ret
.L6ebd4:
	cmp esi, dword ptr [rdi + 48]
	jle .L6ebdc
	xor eax, eax
	ret
.L6ebdc:
	cmp edx, dword ptr [rdi + 52]
	jle .L6ebe4
	xor eax, eax
	ret
.L6ebe4:
	mov eax, dword ptr [rdi + 74092]
	and eax, 3
	lea rax, [rax + 2*rax]
	mov dword ptr [rdi + 8*rax + 74000], esi
	mov dword ptr [rdi + 8*rax + 74004], edx
	mov rax, qword ptr [rdi + 8*rax + 73992]
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size get_free_video_frame, . - get_free_video_frame
.endif

// Decoder callback that queues a finished frame.
.ifndef FROM_C_submit_video_frame
	.section .text.submit_video_frame,"ax",@progbits
	.globl submit_video_frame
	.type submit_video_frame,@function
submit_video_frame:
	mov eax, dword ptr [rdi + 74092]
	and eax, 3
	lea rax, [rax + 2*rax]
	mov qword ptr [rdi + 8*rax + 74008], rsi
	inc dword ptr [rdi + 74092]
	ret
	int3
	int3
	int3
	int3
	.size submit_video_frame, . - submit_video_frame
.endif

// Thread that starts the decoder on the downloaded stream.
.ifndef FROM_C_run_stream_decode_thread
	.section .text.run_stream_decode_thread,"ax",@progbits
	.globl run_stream_decode_thread
	.type run_stream_decode_thread,@function
run_stream_decode_thread:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 88
	mov rbx, rdi
	lea rdi, [rip + aDiagDecodeThre]
	xor eax, eax
	call log_tv_message
	lea rax, [rip + read_video_stream_buffer]
	lea rdi, [rip + is_playback_cancelled]
	lea rcx, [rip + store_video_format]
	mov qword ptr [rbp - 96], rbx
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 80], rdi
	mov qword ptr [rbp - 72], rcx
	lea rdi, [rip + get_free_video_frame]
	lea rcx, [rip + submit_video_frame]
	lea rax, [rip + read_sound_stream_buffer]
	mov qword ptr [rbp - 64], rdi
	mov qword ptr [rbp - 56], rcx
	lea rdi, [rip + get_audio_queue_space]
	lea rcx, [rip + write_audio_queue]
	mov qword ptr [rbp - 48], rdi
	mov qword ptr [rbp - 40], rcx
	vmovups xmmword ptr [rbp - 32], xmm0
	mov qword ptr [rbp - 16], rax
	lea rdi, [rbp - 96]
	mov esi, dword ptr [rbx + 48]
	mov edx, dword ptr [rbx + 52]
	.byte 0x67,0xe8,0x01,0xe4,0x0b,0x00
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
	.size run_stream_decode_thread, . - run_stream_decode_thread
.endif

// Sets up and announces the ring of I420 video frames for the menu.
.ifndef FROM_C_publish_video_ring_981f0
	.section .text.publish_video_ring_981f0,"ax",@progbits
	.globl publish_video_ring_981f0
	.type publish_video_ring_981f0,@function
publish_video_ring_981f0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp byte ptr [rip + header_video_flags_v1003], 0
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	je .L9824b
	cmp dword ptr [r15], 0
	jne .L9824b
	or byte ptr [rip + video_decode_data_449753c], 1
	mov eax, 4120
	add rax, qword ptr [rip + header_video_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L98292
	lea rsi, [rip + video_decode_data_4497530]
	mov rdi, rax
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct_944a0
.L9824b:
	cmp byte ptr [rip + data_4497669], 0
	je .L982d1
.L98254:
	cmp dword ptr [r15 + 4], 0
	jne .L982d1
	or byte ptr [rip + video_decode_data_449761c], 1
	mov eax, 4148
	add rax, qword ptr [rip + header_video_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L982b7
	lea rsi, [rip + video_decode_data_4497610]
	mov rdi, rax
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L982d1
.L98292:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + video_decode_data_4497530]
	mov rsi, rax
	mov ecx, 28
	call write_game_memory_83b50
	cmp byte ptr [rip + data_4497669], 0
	jne .L98254
	jmp .L982d1
.L982b7:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + video_decode_data_4497610]
	mov rsi, rax
	mov ecx, 28
	call write_game_memory_83b50
.L982d1:
	mov eax, 6144
	add rax, qword ptr [rip + header_video_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov qword ptr [rip + video_decode_data_4497680], 1145656904
	je .L9830c
	lea rsi, [rip + video_decode_data_4497680]
	mov rdi, rax
	mov edx, 8
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L98326
.L9830c:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + video_decode_data_4497680]
	mov rsi, rax
	mov ecx, 8
	call write_game_memory_83b50
.L98326:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + data_4497708], ymm0
	vmovups ymmword ptr [rip + data_44976e8], ymm0
	vmovups ymmword ptr [rip + data_44976c8], ymm0
	vmovups ymmword ptr [rip + data_44976a8], ymm0
	movzx eax, byte ptr [r15]
	mov byte ptr [rip + header_video_flags_v1003], al
	mov eax, dword ptr [r15]
	mov dword ptr [rip + video_decode_data_44976a0], eax
	test eax, eax
	je .L98390
	movzx eax, word ptr [r14]
	mov word ptr [rip + data_4497690], ax
	movzx eax, word ptr [rbx]
	mov word ptr [rip + data_4497694], ax
	movzx ecx, word ptr [r14]
	imul ecx, eax
	lea ecx, [rcx + 2*rcx]
	shr ecx
	add ecx, 4095
	and ecx, 4294963200
	jmp .L983a4
.L98390:
	mov word ptr [rip + data_4497690], 0
	mov word ptr [rip + data_4497694], 0
	xor ecx, ecx
.L983a4:
	mov dword ptr [rip + header_video_ring_size_v1003], ecx
	cmp dword ptr [r15], 0
	je .L98415
	mov eax, 851968
	xor edx, edx
	mov qword ptr [rip + video_decode_data_4497508], 0
	mov qword ptr [rip + video_decode_data_4497528], 0
	mov dword ptr [rip + header_video_ring_a_v1003], 1
	xor r13d, r13d
	mov r12d, 8
	div ecx
	mov rdi, qword ptr [rip + header_video_buffer_v1003]
	cmp eax, 8
	cmovb r12d, eax
	vzeroupper
	call qword ptr [rip + free_ptr]
	mov edi, dword ptr [rip + header_video_ring_size_v1003]
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	mov qword ptr [rip + header_video_buffer_v1003], rax
	cmove r12d, r13d
	jmp .L9841b
.L98415:
	mov r12d, 8
.L9841b:
	movzx eax, byte ptr [r15 + 4]
	mov byte ptr [rip + data_4497669], al
	mov eax, dword ptr [r15 + 4]
	mov dword ptr [rip + video_decode_data_44976a4], eax
	test eax, eax
	je .L98466
	movzx eax, word ptr [r14 + 2]
	mov word ptr [rip + data_4497692], ax
	movzx eax, word ptr [rbx + 2]
	mov word ptr [rip + data_4497696], ax
	movzx ecx, word ptr [r14 + 2]
	imul ecx, eax
	lea ecx, [rcx + 2*rcx]
	shr ecx
	add ecx, 4095
	and ecx, 4294963200
	jmp .L9847a
.L98466:
	xor ecx, ecx
	mov word ptr [rip + data_4497692], 0
	mov word ptr [rip + data_4497696], 0
.L9847a:
	mov dword ptr [rip + data_449769c], ecx
	cmp dword ptr [r15 + 4], 0
	je .L984e4
	mov eax, 327680
	xor edx, edx
	mov qword ptr [rip + video_decode_data_44975e8], 0
	mov qword ptr [rip + video_decode_data_4497608], 0
	mov dword ptr [rip + header_video_ring_b_v1003], 1
	xor r13d, r13d
	div ecx
	mov rdi, qword ptr [rip + header_video_ring_header_v1003]
	cmp eax, r12d
	cmovb r12d, eax
	vzeroupper
	call qword ptr [rip + free_ptr]
	mov edi, dword ptr [rip + data_449769c]
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	mov qword ptr [rip + header_video_ring_header_v1003], rax
	cmove r12d, r13d
.L984e4:
	cmp dword ptr [r15], 0
	je .L98590
	cmp r12d, 2
	jbe .L985a1
	mov eax, dword ptr [rip + video_decode_data_449753c]
	movzx ecx, word ptr [r14]
	movzx edx, word ptr [rbx]
	mov qword ptr [rip + video_decode_data_4497530], 2
	mov dword ptr [rip + header_media_settings_v1003], 3685898903
	or eax, 1
	inc eax
	mov dword ptr [rip + video_decode_data_449753c], eax
	mov word ptr [rip + video_decode_data_4497540], cx
	mov word ptr [rip + video_decode_data_4497542], dx
	mov word ptr [rip + video_decode_data_4497544], cx
	mov word ptr [rip + video_decode_data_4497546], dx
	mov dword ptr [rip + video_decode_data_4497548], 900
	mov eax, 4120
	add rax, qword ptr [rip + header_video_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L98654
	lea rsi, [rip + video_decode_data_4497530]
	mov rdi, rax
	mov edx, 28
	mov ecx, 1
	vzeroupper
	call copy_game_memory_direct_944a0
	cmp dword ptr [r15 + 4], 0
	jne .L9867c
	jmp .L98721
.L98590:
	cmp dword ptr [r15 + 4], 0
	je .L985a1
	cmp r12d, 3
	jae .L9867c
.L985a1:
	mov rdi, qword ptr [rip + header_video_clock_a_v1003]
	lea rbx, [rip + close_memory_video]
	vzeroupper
	call rbx
	mov rdi, qword ptr [rip + header_video_buffer_v1003]
	mov r14, qword ptr [rip + free_ptr]
	call r14
	mov qword ptr [rip + header_video_clock_a_v1003], 0
	mov qword ptr [rip + header_video_buffer_v1003], 0
	mov byte ptr [rip + header_video_flags_v1003], 0
	mov rdi, qword ptr [rip + header_video_clock_b_v1003]
	call rbx
	mov rdi, qword ptr [rip + header_video_ring_header_v1003]
	call r14
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rip + header_video_clock_b_v1003], 0
	mov byte ptr [rip + data_4497669], 0
	mov byte ptr [rip + is_header_video_open_v1003], 0
	vmovups ymmword ptr [rip + header_video_slot_c_v1003], ymm0
	vmovups ymmword ptr [rip + header_video_ring_header_v1003], ymm0
	vmovups ymmword ptr [rip + header_video_ring_size_v1003], ymm0
	vmovups ymmword ptr [rip + header_video_slot_a_v1003], ymm0
	vmovups ymmword ptr [rip + header_video_slot_b_v1003], ymm0
	vmovups ymmword ptr [rip + data_4497708], ymm0
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L98654:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + video_decode_data_4497530]
	mov rsi, rax
	mov ecx, 28
	vzeroupper
	call write_game_memory_83b50
	cmp dword ptr [r15 + 4], 0
	je .L98721
.L9867c:
	mov eax, dword ptr [rip + video_decode_data_449761c]
	movzx ecx, word ptr [r14 + 2]
	movzx edx, word ptr [rbx + 2]
	mov qword ptr [rip + video_decode_data_4497610], 2
	mov dword ptr [rip + header_media_state_b_v1003], 3737825729
	or eax, 1
	inc eax
	mov dword ptr [rip + video_decode_data_449761c], eax
	mov word ptr [rip + video_decode_data_4497620], cx
	mov word ptr [rip + video_decode_data_4497622], dx
	mov word ptr [rip + video_decode_data_4497624], cx
	mov word ptr [rip + video_decode_data_4497626], dx
	mov dword ptr [rip + video_decode_data_4497628], 900
	mov eax, 4148
	add rax, qword ptr [rip + header_video_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L98704
	lea rsi, [rip + video_decode_data_4497610]
	mov rdi, rax
	mov edx, 28
	mov ecx, 1
	vzeroupper
	call copy_game_memory_direct_944a0
	jmp .L98721
.L98704:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + video_decode_data_4497610]
	mov rsi, rax
	mov ecx, 28
	vzeroupper
	call write_game_memory_83b50
.L98721:
	mov rax, qword ptr [rip + header_video_tsc_rate_v1003]
	mov qword ptr [rip + video_decode_data_4497688], rax
	mov eax, 6144
	add rax, qword ptr [rip + header_video_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov dword ptr [rip + data_4497684], r12d
	je .L98766
	lea rsi, [rip + video_decode_data_4497680]
	mov rdi, rax
	mov edx, 168
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L98780
.L98766:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + video_decode_data_4497680]
	mov rsi, rax
	mov ecx, 168
	call write_game_memory_83b50
.L98780:
	movzx edx, word ptr [rip + data_4497690]
	movzx ecx, word ptr [rip + data_4497694]
	movzx r8d, word ptr [rip + data_4497692]
	movzx r9d, word ptr [rip + data_4497696]
	lea rdi, [rip + aHdrpicVideoRin]
	mov esi, r12d
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp log_printf_7eef0
	int3
	int3
	int3
	.size publish_video_ring_981f0, . - publish_video_ring_981f0
.endif

// Decoder callback that reads bytes from the movie file.
.ifndef FROM_C_read_movie_file_db700
	.section .text.read_movie_file_db700,"ax",@progbits
	.globl read_movie_file_db700
	.type read_movie_file_db700,@function
read_movie_file_db700:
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
	.size read_movie_file_db700, . - read_movie_file_db700
.endif

// Decoder callback that returns the stream's stop flag.
.ifndef FROM_C_is_stream_stop_requested
	.section .text.is_stream_stop_requested,"ax",@progbits
	.globl is_stream_stop_requested
	.type is_stream_stop_requested,@function
is_stream_stop_requested:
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
	.size is_stream_stop_requested, . - is_stream_stop_requested
.endif

// Decoder callback that stores the stream's format data and marks it ready.
.ifndef FROM_C_on_stream_format_known
	.section .text.on_stream_format_known,"ax",@progbits
	.globl on_stream_format_known
	.type on_stream_format_known,@function
on_stream_format_known:
	mov rax, qword ptr [rsi + 96]
	mov qword ptr [rdi + 152], rax
	vmovups ymm0, ymmword ptr [rsi]
	vmovups ymm1, ymmword ptr [rsi + 32]
	vmovups ymm2, ymmword ptr [rsi + 64]
	vmovups ymmword ptr [rdi + 120], ymm2
	vmovups ymmword ptr [rdi + 88], ymm1
	vmovups ymmword ptr [rdi + 56], ymm0
	mov dword ptr [rdi + 28], 1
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
	.size on_stream_format_known, . - on_stream_format_known
.endif

// Returns a free picture buffer of the four frame queue if the size fits.
.ifndef FROM_C_get_free_video_frame_db780
	.section .text.get_free_video_frame_db780,"ax",@progbits
	.globl get_free_video_frame_db780
	.type get_free_video_frame_db780,@function
get_free_video_frame_db780:
	mov eax, dword ptr [rdi + 74092]
	sub eax, dword ptr [rdi + 74088]
	cmp eax, 3
	jbe .Ldb794
	xor eax, eax
	ret
.Ldb794:
	cmp esi, dword ptr [rdi + 48]
	jle .Ldb79c
	xor eax, eax
	ret
.Ldb79c:
	cmp edx, dword ptr [rdi + 52]
	jle .Ldb7a4
	xor eax, eax
	ret
.Ldb7a4:
	mov eax, dword ptr [rdi + 74092]
	and eax, 3
	lea rax, [rax + 2*rax]
	mov dword ptr [rdi + 8*rax + 74000], esi
	mov dword ptr [rdi + 8*rax + 74004], edx
	mov rax, qword ptr [rdi + 8*rax + 73992]
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size get_free_video_frame_db780, . - get_free_video_frame_db780
.endif

// Stores the time of the filled frame and advances the queue.
.ifndef FROM_C_commit_video_frame
	.section .text.commit_video_frame,"ax",@progbits
	.globl commit_video_frame
	.type commit_video_frame,@function
commit_video_frame:
	mov eax, dword ptr [rdi + 74092]
	and eax, 3
	lea rax, [rax + 2*rax]
	mov qword ptr [rdi + 8*rax + 74008], rsi
	inc dword ptr [rdi + 74092]
	ret
	int3
	int3
	int3
	int3
	.size commit_video_frame, . - commit_video_frame
.endif

// Returns the free room in the decoded sound ring.
.ifndef FROM_C_get_free_audio_space
	.section .text.get_free_audio_space,"ax",@progbits
	.globl get_free_audio_space
	.type get_free_audio_space,@function
get_free_audio_space:
	mov ecx, dword ptr [rdi + 74108]
	mov eax, dword ptr [rdi + 74104]
	sub eax, ecx
	add eax, 65536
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
	.size get_free_audio_space, . - get_free_audio_space
.endif

// Copies decoded sound into the ring, waiting until there is room.
.ifndef FROM_C_write_decoded_audio
	.section .text.write_decoded_audio,"ax",@progbits
	.globl write_decoded_audio
	.type write_decoded_audio,@function
write_decoded_audio:
	xor eax, eax
	test edx, edx
	je .Ldb8dd
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14d, edx
	mov r15, rsi
	mov r12, rdi
	jmp .Ldb881
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldb840:
	movzx edi, cx
	mov ebx, 65536
	mov rsi, r15
	sub ebx, edi
	cmp eax, ebx
	cmovb ebx, eax
	shl edi, 2
	add rdi, qword ptr [r12 + 74096]
	lea r13d, [4*rbx]
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	add dword ptr [r12 + 74108], ebx
	add r15, r13
	sub r14d, ebx
	test r14d, r14d
	je .Ldb8c6
.Ldb881:
	mov eax, dword ptr [r12 + 74108]
	mov edx, dword ptr [r12 + 74104]
	mov ecx, dword ptr [r12 + 74108]
	sub edx, eax
	add edx, 65536
	cmp r14d, edx
	mov eax, edx
	cmovb eax, r14d
	cmp dword ptr [r12 + 16], 0
	jne .Ldb8ca
	test edx, edx
	jne .Ldb840
	mov edi, 3000
	call qword ptr [rip + usleep_ptr]
	test r14d, r14d
	jne .Ldb881
.Ldb8c6:
	xor eax, eax
	jmp .Ldb8cf
.Ldb8ca:
	mov eax, 4294967295
.Ldb8cf:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.Ldb8dd:
	ret
	int3
	int3
	.size write_decoded_audio, . - write_decoded_audio
.endif

// Decoder callback that seeks in the movie file or returns its size.
.ifndef FROM_C_seek_movie_file_db8e0
	.section .text.seek_movie_file_db8e0,"ax",@progbits
	.globl seek_movie_file_db8e0
	.type seek_movie_file_db8e0,@function
seek_movie_file_db8e0:
	mov edi, dword ptr [rdi + 123320]
	cmp edx, 65536
	jne .Ldb915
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
.Ldb915:
	jmp qword ptr [rip + lseek_ptr]
	int3
	int3
	int3
	int3
	int3
	.size seek_movie_file_db8e0, . - seek_movie_file_db8e0
.endif

// Decoder read callback that takes bytes from the main stream ring.
.ifndef FROM_C_read_picture_stream_ring
	.section .text.read_picture_stream_ring,"ax",@progbits
	.globl read_picture_stream_ring
	.type read_picture_stream_ring,@function
read_picture_stream_ring:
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
	js .Ldec85
	mov eax, dword ptr [r14 + 73980]
	mov r15, rsi
	mov ecx, dword ptr [r14 + 73976]
	mov esi, dword ptr [r14 + 73976]
	cmp dword ptr [r14 + 16], 0
	mov ebx, 4294967295
	jne .Ldeca2
	sub eax, ecx
	mov r12d, edx
	cmp edx, eax
	cmovb eax, edx
	test eax, eax
	je .Ldecb3
.Ldec57:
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
	jmp .Ldeca2
.Ldec85:
	cmp dword ptr [r14 + 73984], 0
	mov ebx, 1073741824
	jne .Ldeca2
	mov ebx, dword ptr [r14 + 73980]
	sub ebx, dword ptr [r14 + 73976]
.Ldeca2:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ldecb3:
	mov r13, qword ptr [rip + usleep_ptr]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Ldecc0:
	cmp dword ptr [r14 + 73984], 0
	je .Ldecda
	mov eax, dword ptr [r14 + 73980]
	cmp eax, dword ptr [r14 + 73976]
	je .Lded10
.Ldecda:
	mov edi, 3000
	call r13
	mov eax, dword ptr [r14 + 73980]
	mov ecx, dword ptr [r14 + 73976]
	mov esi, dword ptr [r14 + 73976]
	cmp dword ptr [r14 + 16], 0
	jne .Ldeca2
	sub eax, ecx
	cmp r12d, eax
	cmovb eax, r12d
	test eax, eax
	je .Ldecc0
	jmp .Ldec57
.Lded10:
	xor ebx, ebx
	jmp .Ldeca2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size read_picture_stream_ring, . - read_picture_stream_ring
.endif

// Decoder read callback that takes bytes from the second, sound only ring.
.ifndef FROM_C_read_sound_stream_ring
	.section .text.read_sound_stream_ring,"ax",@progbits
	.globl read_sound_stream_ring
	.type read_sound_stream_ring,@function
read_sound_stream_ring:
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
	je .Ldedfa
	js .Ldee03
	mov eax, dword ptr [rbx + 74124]
	mov r15, rsi
	mov ecx, dword ptr [rbx + 74120]
	mov esi, dword ptr [rbx + 74120]
	cmp dword ptr [rbx + 16], 0
	mov r14d, 4294967295
	jne .Ldee20
	mov r12d, edx
	cmp eax, ecx
	jne .Ldedbf
	mov r13, qword ptr [rip + usleep_ptr]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lded80:
	cmp dword ptr [rbx + 74128], 0
	je .Lded9b
	mov eax, dword ptr [rbx + 74124]
	cmp eax, dword ptr [rbx + 74120]
	je .Ldee32
.Lded9b:
	mov edi, 3000
	call r13
	mov eax, dword ptr [rbx + 74124]
	mov ecx, dword ptr [rbx + 74120]
	mov esi, dword ptr [rbx + 74120]
	cmp dword ptr [rbx + 16], 0
	jne .Ldee20
	cmp eax, ecx
	je .Lded80
.Ldedbf:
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
	jmp .Ldee20
.Ldedfa:
	mov r14d, dword ptr [rbx + 74132]
	jmp .Ldee20
.Ldee03:
	cmp dword ptr [rbx + 74128], 0
	mov r14d, 1073741824
	jne .Ldee20
	mov r14d, dword ptr [rbx + 74124]
	sub r14d, dword ptr [rbx + 74120]
.Ldee20:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ldee32:
	xor r14d, r14d
	jmp .Ldee20
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size read_sound_stream_ring, . - read_sound_stream_ring
.endif

// Opens a stream with FFmpeg and decodes its picture and sound.
.ifndef FROM_C_run_media_decoder
	.section .text.run_media_decoder,"ax",@progbits
	.globl run_media_decoder
	.type run_media_decoder,@function
run_media_decoder:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 312
	mov r15d, esi
	mov rbx, rdi
	mov edi, 1
	mov esi, 8552
	mov r14d, edx
	call qword ptr [rip + calloc_ptr]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbp - 256], 0
	vmovdqu ymmword ptr [rbp - 288], ymm0
	vmovdqu ymmword ptr [rbp - 320], ymm0
	vmovdqu ymmword ptr [rbp - 352], ymm0
	test rax, rax
	je .L12edba
	mov edi, 4294967288
	mov r12, rax
	vzeroupper
	.byte 0x67,0xe8,0xa2,0xa9,0x70,0x00
	lea r13, [rip + ffmpeg_log_function]
	mov qword ptr [rbp - 48], r12
	mov qword ptr [rbp - 56], rbx
	cmp qword ptr [r13], 0
	je .L12eb18
	mov edi, 24
	.byte 0x67,0xe8,0x81,0xa9,0x70,0x00
	lea rdi, [rip + log_ffmpeg_message]
	.byte 0x67,0xe8,0x84,0xa9,0x70,0x00
	mov rbx, qword ptr [r13]
	.byte 0x67,0xe8,0x7a,0xfd,0x6f,0x00
	mov r12d, eax
	.byte 0x67,0xe8,0x21,0x64,0x37,0x00
	mov esi, r12d
	mov r12, qword ptr [rbp - 48]
	mov rdx, rax
	lea rdi, [rip + aDecCpuFlags0xX]
	xor eax, eax
	call rbx
	mov rbx, qword ptr [rbp - 56]
.L12eb18:
	mov qword ptr [r12], rbx
	lea rbx, [rip + library_832640]
	mov dword ptr [r12 + 8], r15d
	mov dword ptr [r12 + 12], r14d
	mov qword ptr [r12 + 48], -1
	call rbx
	mov qword ptr [r12 + 80], rax
	call rbx
	lea r14, [r12 + 88]
	mov qword ptr [r12 + 88], rax
	.byte 0x67,0xe8,0x71,0xa3,0x33,0x00
	cmp qword ptr [r12 + 80], 0
	mov ebx, 5
	mov qword ptr [rbp - 136], rax
	mov qword ptr [rbp - 192], r14
	je .L12eb7b
	cmp qword ptr [r14], 0
	je .L12eb7b
	xor ecx, ecx
	test rax, rax
	sete cl
	lea ebx, [rcx + 4*rcx]
.L12eb7b:
	.byte 0x67,0xe8,0x8f,0x63,0x37,0x00
	and eax, 4294901760
	cmp eax, 4128768
	jne .L12ebb5
	.byte 0x67,0xe8,0xbd,0x1e,0x09,0x00
	and eax, 4294901760
	cmp eax, 4128768
	jne .L12ebb5
	.byte 0x67,0xe8,0xcb,0x3b,0x74,0x00
	and eax, 4294901760
	cmp eax, 3997696
	sete r12b
	jmp .L12ebb8
.L12ebb5:
	xor r12d, r12d
.L12ebb8:
	mov r13, qword ptr [r13]
	test r13, r13
	je .L12ec26
	.byte 0x67,0xe8,0x49,0x63,0x37,0x00
	mov r14d, eax
	shr r14d, 16
	.byte 0x67,0xe8,0x7c,0x1e,0x09,0x00
	mov r15d, eax
	shr r15d, 16
	.byte 0x67,0xe8,0x8f,0x3b,0x74,0x00
	mov r10d, eax
	lea rax, [rip + aOk]
	lea r11, [rip + aMismatchNotDec]
	lea rdi, [rip + aDecHeadersAvco]
	mov esi, 63
	mov edx, 63
	mov ecx, 61
	mov r8d, r14d
	mov r9d, r15d
	shr r10d, 16
	test r12b, r12b
	cmovne r11, rax
	xor eax, eax
	push r11
	push r10
	call r13
	add rsp, 16
.L12ec26:
	lea rax, [rip + media_decoder_stage]
	test r12b, r12b
	mov r13d, 5
	cmovne r13d, ebx
	mov dword ptr [rax], 1
	mov r12, qword ptr [rbp - 48]
	mov rbx, qword ptr [rbp - 56]
	test r13d, r13d
	jne .L12f9c7
	mov edi, 32768
	.byte 0x67,0xe8,0x54,0xc3,0x70,0x00
	mov r14, rax
	mov qword ptr [rbp - 200], 0
	.byte 0x67,0xe8,0x50,0xcd,0x08,0x00
	mov qword ptr [r12 + 16], rax
	test r14, r14
	je .L12edc5
	test rax, rax
	je .L12edc5
	mov rax, qword ptr [r12]
	lea r10, [rip + seek_media_input]
	mov rax, qword ptr [rax + 64]
	test rax, rax
	cmove r10, rax
	sub rsp, 8
	lea r8, [rip + read_media_input]
	mov rdi, r14
	mov esi, 32768
	xor edx, edx
	mov rcx, r12
	xor r9d, r9d
	push r10
	.byte 0x67,0xe8,0x70,0x67,0x04,0x00
	add rsp, 16
	mov qword ptr [r12 + 24], rax
	test rax, rax
	je .L12edc5
	lea rcx, [r12 + 16]
	lea rdx, [rip + check_media_interrupt]
	lea rsi, [rip + aMergePmtVersio]
	lea rdi, [rbp - 200]
	mov qword ptr [rbp - 64], rcx
	mov rcx, qword ptr [r12 + 16]
	mov qword ptr [rcx + 32], rax
	mov qword ptr [rcx + 216], rdx
	mov qword ptr [rcx + 224], r12
	lea rdx, [rip + a1]
	xor ecx, ecx
	mov rax, qword ptr [r12 + 16]
	mov qword ptr [rax + 136], 2097152
	mov qword ptr [rax + 144], 2000000
	.byte 0x67,0xe8,0x3f,0x0f,0x70,0x00
	lea rax, [rip + media_decoder_stage]
	lea r13, [rip + ffmpeg_log_function]
	mov dword ptr [rax], 2
	mov rcx, qword ptr [r13]
	test rcx, rcx
	je .L12ed59
	lea rdi, [rip + aDiagDecOpenInp]
	xor eax, eax
	call rcx
.L12ed59:
	lea r15, [rbp - 200]
	lea rdi, [r12 + 16]
	xor esi, esi
	xor edx, edx
	mov rcx, r15
	.byte 0x67,0xe8,0xde,0x8d,0x04,0x00
	mov rdi, r15
	mov r14d, eax
	.byte 0x67,0xe8,0xf2,0x13,0x70,0x00
	test r14d, r14d
	js .L12edd9
	lea rax, [rip + media_decoder_stage]
	mov dword ptr [rax], 3
	mov rcx, qword ptr [r13]
	test rcx, rcx
	je .L12ee6a
	lea rax, [r12 + 16]
	mov rax, qword ptr [rax]
	mov rax, qword ptr [rax + 8]
	test rax, rax
	je .L12ee58
	mov rsi, qword ptr [rax]
	jmp .L12ee5f
.L12edba:
	mov r13d, 5
	jmp .L12fb7e
.L12edc5:
	mov rdi, r14
	.byte 0x67,0xe8,0xc2,0xc2,0x70,0x00
.L12edce:
	mov r13d, 5
	jmp .L12f9c0
.L12edd9:
	mov rax, qword ptr [r12]
	cmp qword ptr [rax + 64], 0
	je .L12ee21
	lea r12, [rip + media_decoder_error_text]
	mov edx, 80
	mov edi, r14d
	lea r15, [rbp - 332]
	mov rsi, r12
	.byte 0x67,0xe8,0x7d,0x20,0x70,0x00
	mov rcx, r12
	mov r12, qword ptr [rbp - 48]
	lea rdx, [rip + aFormatNotSuppo]
	mov esi, 64
	mov rdi, r15
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
.L12ee21:
	mov rbx, qword ptr [r13]
	test rbx, rbx
	je .L12ef76
	lea r15, [rip + media_decoder_error_text]
	mov edx, 80
	mov edi, r14d
	mov rsi, r15
	.byte 0x67,0xe8,0x3a,0x20,0x70,0x00
	lea rdi, [rip + aDecOpenInputDS]
	mov esi, r14d
	mov rdx, r15
	jmp .L12ef72
.L12ee58:
	lea rsi, [rip + text_a796d4]
.L12ee5f:
	lea rdi, [rip + aDiagDecFindStr]
	xor eax, eax
	call rcx
.L12ee6a:
	lea rax, [r12 + 16]
	xor esi, esi
	mov rdi, qword ptr [rax]
	.byte 0x67,0xe8,0xc6,0xba,0x04,0x00
	test eax, eax
	js .L12ef42
	mov rax, qword ptr [r12]
	cmp qword ptr [rax + 64], 0
	je .L12efe6
	lea rcx, [r12 + 16]
	mov rax, qword ptr [rax + 72]
	xor r14d, r14d
	mov rdi, qword ptr [rcx]
	mov rcx, qword ptr [rdi + 96]
	mov rdx, qword ptr [rdi + 104]
	mov rsi, rcx
	neg rsi
	mov rsi, rdx
	cmovno r14, rcx
	sar rsi, 63
	andn rcx, rsi, rdx
	mov qword ptr [rbp - 264], rcx
	test rax, rax
	jle .L12efe6
	add r14, rax
	movabs rdx, -9223372036854775808
	mov esi, 4294967295
	xor r9d, r9d
	mov rcx, r14
	mov r8, r14
	.byte 0x67,0xe8,0xe1,0x0d,0x09,0x00
	mov rbx, qword ptr [r12]
	test eax, eax
	js .L12ef96
	movabs rsi, 4294967296000001
	movabs rdx, 386547056640001
	mov rdi, r14
	.byte 0x67,0xe8,0xe8,0xb0,0x70,0x00
	movabs rcx, 4294967297
	mov qword ptr [r12 + 8424], rax
	mov qword ptr [r12 + 8416], rcx
	mov rax, qword ptr [rbx + 72]
	mov qword ptr [rbp - 256], rax
	jmp .L12efe6
.L12ef42:
	mov rbx, qword ptr [r13]
	test rbx, rbx
	je .L12ef76
	lea r14, [rip + media_decoder_error_text]
	mov edx, 80
	mov edi, eax
	mov r15d, eax
	mov rsi, r14
	.byte 0x67,0xe8,0x1b,0x1f,0x70,0x00
	lea rdi, [rip + aDecFindStreamI]
	mov esi, r15d
	mov rdx, r14
.L12ef72:
	xor eax, eax
	call rbx
.L12ef76:
	mov rax, qword ptr [r12]
	mov rdi, qword ptr [rax]
	call qword ptr [rax + 16]
	mov rbx, qword ptr [rbp - 56]
	xor r13d, r13d
	test eax, eax
	sete r13b
	shl r13d, 2
	jmp .L12f9c0
.L12ef96:
	mov r14, qword ptr [rbx + 72]
	mov rbx, qword ptr [r13]
	test r14, r14
	setg cl
	test rbx, rbx
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L12efe6
	lea r15, [rip + media_decoder_error_text]
	mov edx, 80
	mov edi, eax
	mov r13d, eax
	mov rsi, r15
	.byte 0x67,0xe8,0xb5,0x1e,0x70,0x00
	mov edx, r13d
	lea r13, [rip + ffmpeg_log_function]
	lea rdi, [rip + aDecSeekToLldUs]
	mov rsi, r14
	mov rcx, r15
	xor eax, eax
	call rbx
.L12efe6:
	lea rax, [r12 + 16]
	mov rdi, qword ptr [rax]
	cmp dword ptr [rdi + 44], 0
	je .L12f0b3
	mov r12, qword ptr [r13]
	lea r14, [rip + aDecStreamUType]
	xor r15d, r15d
	jmp .L12f07b
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12f010:
	mov rax, qword ptr [rdi + 48]
	mov rax, qword ptr [rax + 8*r15]
	mov rbx, qword ptr [rax + 16]
	mov edi, dword ptr [rbx + 4]
	mov r13d, dword ptr [rbx]
	.byte 0x67,0xe8,0xf8,0x50,0x37,0x00
	mov r10d, dword ptr [rbx + 44]
	mov r8d, dword ptr [rbx + 72]
	mov r9d, dword ptr [rbx + 76]
	mov r11d, dword ptr [rbx + 152]
	mov ebx, dword ptr [rbx + 132]
	sub rsp, 8
	mov rdi, r14
	mov rcx, rax
	mov esi, r15d
	mov edx, r13d
	xor eax, eax
	push r10
	push rbx
	push r11
	call r12
	add rsp, 32
	lea rax, [rip + ffmpeg_log_function]
	mov rcx, qword ptr [rbp - 64]
	mov r12, qword ptr [rax]
	mov rdi, qword ptr [rcx]
.L12f070:
	mov eax, dword ptr [rdi + 44]
	inc r15
	cmp r15, rax
	jae .L12f085
.L12f07b:
	test r12, r12
	jne .L12f010
	xor r12d, r12d
	jmp .L12f070
.L12f085:
	mov r12, qword ptr [rbp - 48]
	mov qword ptr [rbp - 96], 0
	mov qword ptr [rbp - 88], 0
	test rax, rax
	je .L12f0c3
	mov rcx, qword ptr [rdi + 48]
	cmp eax, 4
	jae .L12f0cd
	xor edx, edx
	xor esi, esi
	xor r15d, r15d
	jmp .L12f360
.L12f0b3:
	mov qword ptr [rbp - 96], 0
	mov qword ptr [rbp - 88], 0
.L12f0c3:
	xor r15d, r15d
	xor ebx, ebx
	jmp .L12f38d
.L12f0cd:
	cmp eax, 16
	jae .L12f0de
	xor edx, edx
	xor esi, esi
	xor r15d, r15d
	jmp .L12f2b4
.L12f0de:
	vpbroadcastd xmm5, dword ptr [rip + int_aedf08]
	mov esi, eax
	mov edx, eax
	vpxor xmm1, xmm1, xmm1
	xor r8d, r8d
	vpxor xmm6, xmm6, xmm6
	vpxor xmm7, xmm7, xmm7
	vpxor xmm8, xmm8, xmm8
	vpxor xmm9, xmm9, xmm9
	vpxor xmm0, xmm0, xmm0
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	vpxor xmm4, xmm4, xmm4
	shr esi, 4
	and edx, -16
	shl rsi, 7
.L12f11e:
	mov r9, qword ptr [rcx + r8]
	mov r10, qword ptr [rcx + r8 + 8]
	mov r11, qword ptr [rcx + r8 + 16]
	mov r9, qword ptr [r9 + 16]
	vmovd xmm10, dword ptr [r9]
	mov r9, qword ptr [r10 + 16]
	mov r10, qword ptr [rcx + r8 + 24]
	vpinsrd xmm10, xmm10, dword ptr [r9], 1
	mov r9, qword ptr [r11 + 16]
	mov r11, qword ptr [rcx + r8 + 32]
	vpinsrd xmm10, xmm10, dword ptr [r9], 2
	mov r9, qword ptr [r10 + 16]
	mov r10, qword ptr [rcx + r8 + 40]
	vpinsrd xmm10, xmm10, dword ptr [r9], 3
	mov r9, qword ptr [r11 + 16]
	mov r11, qword ptr [rcx + r8 + 48]
	vmovd xmm11, dword ptr [r9]
	mov r9, qword ptr [r10 + 16]
	mov r10, qword ptr [rcx + r8 + 56]
	vpinsrd xmm11, xmm11, dword ptr [r9], 1
	mov r9, qword ptr [r11 + 16]
	mov r11, qword ptr [rcx + r8 + 64]
	vpcmpeqd xmm14, xmm10, xmm1
	vpcmpeqd xmm10, xmm10, xmm5
	vpsubd xmm6, xmm6, xmm14
	vpsubd xmm0, xmm0, xmm10
	vpinsrd xmm11, xmm11, dword ptr [r9], 2
	mov r9, qword ptr [r10 + 16]
	mov r10, qword ptr [rcx + r8 + 72]
	vpinsrd xmm11, xmm11, dword ptr [r9], 3
	mov r9, qword ptr [r11 + 16]
	mov r11, qword ptr [rcx + r8 + 80]
	vmovd xmm12, dword ptr [r9]
	mov r9, qword ptr [r10 + 16]
	mov r10, qword ptr [rcx + r8 + 88]
	vpinsrd xmm12, xmm12, dword ptr [r9], 1
	mov r9, qword ptr [r11 + 16]
	mov r11, qword ptr [rcx + r8 + 96]
	vpcmpeqd xmm14, xmm11, xmm1
	vpcmpeqd xmm10, xmm11, xmm5
	vpsubd xmm7, xmm7, xmm14
	vpsubd xmm2, xmm2, xmm10
	vpinsrd xmm12, xmm12, dword ptr [r9], 2
	mov r9, qword ptr [r10 + 16]
	mov r10, qword ptr [rcx + r8 + 104]
	vpinsrd xmm12, xmm12, dword ptr [r9], 3
	mov r9, qword ptr [r11 + 16]
	mov r11, qword ptr [rcx + r8 + 112]
	vmovd xmm13, dword ptr [r9]
	mov r9, qword ptr [r10 + 16]
	mov r10, qword ptr [rcx + r8 + 120]
	sub r8, -128
	vpinsrd xmm13, xmm13, dword ptr [r9], 1
	mov r9, qword ptr [r11 + 16]
	vpcmpeqd xmm14, xmm12, xmm1
	vpcmpeqd xmm10, xmm12, xmm5
	vpsubd xmm8, xmm8, xmm14
	vpsubd xmm3, xmm3, xmm10
	vpinsrd xmm13, xmm13, dword ptr [r9], 2
	mov r9, qword ptr [r10 + 16]
	vpinsrd xmm13, xmm13, dword ptr [r9], 3
	vpcmpeqd xmm14, xmm13, xmm1
	vpcmpeqd xmm10, xmm13, xmm5
	vpsubd xmm9, xmm9, xmm14
	vpsubd xmm4, xmm4, xmm10
	cmp rsi, r8
	jne .L12f11e
	vpaddd xmm1, xmm7, xmm6
	vpaddd xmm5, xmm9, xmm8
	vpaddd xmm0, xmm2, xmm0
	vpaddd xmm1, xmm5, xmm1
	vpshufd xmm5, xmm1, 238
	vpaddd xmm1, xmm1, xmm5
	vpshufd xmm5, xmm1, 85
	vpaddd xmm1, xmm1, xmm5
	vmovd esi, xmm1
	vpaddd xmm1, xmm4, xmm3
	vpaddd xmm0, xmm1, xmm0
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd r15d, xmm0
	cmp edx, eax
	je .L12f388
	test al, 12
	je .L12f360
.L12f2b4:
	vpbroadcastd xmm3, dword ptr [rip + int_aedf08]
	vmovd xmm1, esi
	vmovd xmm0, r15d
	mov r8, rdx
	mov edx, eax
	vpxor xmm2, xmm2, xmm2
	and edx, -4
.L12f2d2:
	mov rsi, qword ptr [rcx + 8*r8]
	mov r9, qword ptr [rcx + 8*r8 + 8]
	mov r10, qword ptr [rcx + 8*r8 + 16]
	mov r11, qword ptr [rcx + 8*r8 + 24]
	add r8, 4
	mov rsi, qword ptr [rsi + 16]
	mov r9, qword ptr [r9 + 16]
	mov r10, qword ptr [r10 + 16]
	mov r11, qword ptr [r11 + 16]
	vmovd xmm4, dword ptr [rsi]
	vpinsrd xmm4, xmm4, dword ptr [r9], 1
	vpinsrd xmm4, xmm4, dword ptr [r10], 2
	vpinsrd xmm4, xmm4, dword ptr [r11], 3
	vpcmpeqd xmm5, xmm4, xmm2
	vpcmpeqd xmm4, xmm4, xmm3
	vpsubd xmm1, xmm1, xmm5
	vpsubd xmm0, xmm0, xmm4
	cmp rdx, r8
	jne .L12f2d2
	vpshufd xmm2, xmm1, 238
	vpaddd xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 85
	vpaddd xmm1, xmm1, xmm2
	vmovd esi, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd r15d, xmm0
	cmp edx, eax
	je .L12f388
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12f360:
	mov r8, qword ptr [rcx + 8*rdx]
	mov r8, qword ptr [r8 + 16]
	mov r8d, dword ptr [r8]
	cmp r8d, 1
	adc esi, 0
	xor r9d, r9d
	cmp r8d, 1
	sete r9b
	inc rdx
	add r15d, r9d
	cmp rax, rdx
	jne .L12f360
.L12f388:
	test esi, esi
	setne bl
.L12f38d:
	lea r14, [rip + library_174ad0]
	lea r8, [rbp - 96]
	xor esi, esi
	mov edx, 4294967295
	mov ecx, 4294967295
	xor r9d, r9d
	call r14
	mov dword ptr [r12 + 48], eax
	lea r8, [rbp - 88]
	mov esi, 1
	mov edx, 4294967295
	mov ecx, eax
	xor r9d, r9d
	mov rdi, qword ptr [r12 + 16]
	call r14
	mov dword ptr [r12 + 52], eax
	mov rcx, qword ptr [r12]
	mov rax, qword ptr [rcx + 80]
	test rax, rax
	je .L12f58e
	mov rdi, qword ptr [rcx]
	xor esi, esi
	xor edx, edx
	call rax
	test eax, eax
	jle .L12f58e
	mov edi, 32768
	.byte 0x67,0xe8,0xb4,0xbb,0x70,0x00
	mov r14, rax
	mov qword ptr [rbp - 176], 0
	test rax, rax
	je .L12f4eb
	.byte 0x67,0xe8,0xa7,0xc5,0x08,0x00
	mov qword ptr [r12 + 56], rax
	test rax, rax
	je .L12f4eb
	sub rsp, 8
	lea r8, [rip + read_media_sound_input]
	mov rdi, r14
	mov esi, 32768
	xor edx, edx
	mov rcx, r12
	xor r9d, r9d
	push 0
	.byte 0x67,0xe8,0xe6,0x5f,0x04,0x00
	add rsp, 16
	mov qword ptr [r12 + 64], rax
	test rax, rax
	je .L12f4eb
	mov rcx, qword ptr [r12 + 56]
	lea rdi, [rip + check_media_interrupt]
	lea r13, [r12 + 56]
	xor esi, esi
	xor edx, edx
	mov qword ptr [rcx + 32], rax
	mov qword ptr [rcx + 216], rdi
	mov qword ptr [rcx + 224], r12
	mov rdi, r13
	xor ecx, ecx
	mov rax, qword ptr [r12 + 56]
	mov qword ptr [rax + 136], 1048576
	mov qword ptr [rax + 144], 2000000
	.byte 0x67,0xe8,0xa7,0x86,0x04,0x00
	mov r14d, 4294967295
	test eax, eax
	js .L12f4fa
	mov rdi, qword ptr [r13]
	xor esi, esi
	.byte 0x67,0xe8,0x81,0xb4,0x04,0x00
	test eax, eax
	js .L12f4fa
	mov rdi, qword ptr [r13]
	lea r8, [rbp - 176]
	mov esi, 1
	mov edx, 4294967295
	mov ecx, 4294967295
	xor r9d, r9d
	.byte 0x67,0xe8,0xea,0x55,0x04,0x00
	mov r14d, eax
	jmp .L12f4fa
.L12f4eb:
	mov rdi, r14
	.byte 0x67,0xe8,0x9c,0xbb,0x70,0x00
	mov r14d, 4294967295
.L12f4fa:
	lea rax, [rip + ffmpeg_log_function]
	mov rcx, qword ptr [rax]
	test rcx, rcx
	je .L12f517
	lea rdi, [rip + aDecSeparateSou]
	mov esi, r14d
	xor eax, eax
	call rcx
.L12f517:
	test r14d, r14d
	js .L12f561
	mov rax, qword ptr [rbp - 176]
	mov dword ptr [r12 + 52], r14d
	inc r15d
	mov qword ptr [rbp - 88], rax
	mov rax, qword ptr [r12 + 56]
	mov ecx, dword ptr [rax + 44]
	test rcx, rcx
	je .L12f58e
	mov edx, r14d
	xor esi, esi
	jmp .L12f54b
.L12f543:
	inc rsi
	cmp rcx, rsi
	je .L12f58e
.L12f54b:
	cmp rdx, rsi
	je .L12f543
	mov rdi, qword ptr [rax + 48]
	mov rdi, qword ptr [rdi + 8*rsi]
	mov dword ptr [rdi + 68], 48
	jmp .L12f543
.L12f561:
	lea rdi, [r12 + 56]
	.byte 0x67,0xe8,0x34,0x8d,0x04,0x00
	mov rdi, qword ptr [r12 + 64]
	test rdi, rdi
	je .L12f58e
	add rdi, 8
	lea r14, [r12 + 64]
	.byte 0x67,0xe8,0x7b,0xbb,0x70,0x00
	mov rdi, r14
	.byte 0x67,0xe8,0xf2,0x5f,0x04,0x00
.L12f58e:
	mov rax, qword ptr [r12]
	cmp qword ptr [rax + 64], 0
	je .L12f6b9
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rax]
	mov eax, dword ptr [rcx + 44]
	test rax, rax
	je .L12f6b9
	mov edx, dword ptr [r12 + 48]
	mov rcx, qword ptr [rcx + 48]
	xor edi, edi
	mov esi, edx
	not esi
	shr esi, 31
	jmp .L12f5d0
.L12f5c4:
	inc rdi
	cmp rax, rdi
	je .L12f6b9
.L12f5d0:
	mov r8, qword ptr [rcx + 8*rdi]
	mov r8, qword ptr [r8 + 16]
	cmp dword ptr [r8], esi
	jne .L12f5c4
	test edx, edx
	js .L12f5e9
	cmp dword ptr [r12 + 52], 0
	jns .L12f5c4
.L12f5e9:
	mov eax, dword ptr [r8 + 4]
	lea rdi, [rbp - 332]
	cmp eax, 171
	jle .L12f622
	lea ecx, [rax - 86016]
	cmp ecx, 60
	ja .L12f64e
	lea rdx, [rip + jpt_12F614]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	lea rcx, [rip + aAac]
	jmp .L12f6a5
.L12f622:
	cmp eax, 12
	je .L12f63c
	cmp eax, 27
	je .L12f645
	cmp eax, 166
	jne .L12f65e
	lea rcx, [rip + aVp9]
	jmp .L12f6a5
.L12f63c:
	lea rcx, [rip + aMpeg4]
	jmp .L12f6a5
.L12f645:
	lea rcx, [rip + aH264]
	jmp .L12f6a5
.L12f64e:
	cmp eax, 172
	jne .L12f65e
	lea rcx, [rip + aHevc]
	jmp .L12f6a5
.L12f65e:
	mov r14, rdi
	mov edi, eax
	.byte 0x67,0xe8,0xb7,0x4a,0x37,0x00
	mov rdi, r14
	mov rcx, rax
	jmp .L12f6a5
	lea rcx, [rip + aOpus_0]
	jmp .L12f6a5
	lea rcx, [rip + aEAc3]
	jmp .L12f6a5
	lea rcx, [rip + aMp2]
	jmp .L12f6a5
	lea rcx, [rip + aAc3_0]
	jmp .L12f6a5
	lea rcx, [rip + aMp3_2]
	jmp .L12f6a5
	lea rcx, [rip + aFlac_1]
.L12f6a5:
	lea rdx, [rip + aSNotSupported]
	mov esi, 64
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
.L12f6b9:
	movsxd rax, dword ptr [r12 + 48]
	mov r13d, 5
	test rax, rax
	sets cl
	test cl, bl
	mov rbx, qword ptr [rbp - 56]
	jne .L12f9c0
	test eax, eax
	js .L12f77d
	vmovupd ymm0, ymmword ptr [rip + video_decode_block_3484260]
	vmovapd xmm1, xmmword ptr [rip + video_decode_block_3484290]
	mov rcx, qword ptr [rbp - 64]
	mov qword ptr [rbp - 144], 0
	mov qword ptr [rbp - 112], 0
	mov rcx, qword ptr [rcx]
	vmovupd ymmword ptr [rbp - 176], ymm0
	vmovapd xmmword ptr [rbp - 128], xmm1
	mov rcx, qword ptr [rcx + 48]
	mov r14, qword ptr [rcx + 8*rax]
	mov r13, qword ptr [r14 + 16]
	mov r8d, dword ptr [r13 + 72]
	cmp r8d, 1920
	jg .L12f73c
	cmp dword ptr [r13 + 76], 1089
	jl .L12f918
.L12f73c:
	mov eax, dword ptr [r13 + 4]
	lea rdi, [rbp - 332]
	cmp eax, 171
	jle .L12f8ef
	lea ecx, [rax - 86016]
	cmp ecx, 60
	ja .L1309fa
	lea rdx, [rip + jpt_12F76F]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	lea rcx, [rip + aAac]
	jmp .L130a5c
.L12f77d:
	mov eax, dword ptr [r12 + 52]
	test eax, eax
	js .L12f9b8
	vmovupd ymm0, ymmword ptr [rip + video_decode_block_3484260]
	vmovapd xmm1, xmmword ptr [rip + video_decode_block_3484290]
	mov qword ptr [rbp - 144], 0
	mov qword ptr [rbp - 112], 0
	vmovupd ymmword ptr [rbp - 176], ymm0
	vmovapd xmmword ptr [rbp - 128], xmm1
.L12f7ba:
	mov rcx, qword ptr [r12 + 56]
	test rcx, rcx
	jne .L12f7cb
	mov rcx, qword ptr [rbp - 64]
	mov rcx, qword ptr [rcx]
.L12f7cb:
	mov rcx, qword ptr [rcx + 48]
	mov eax, eax
	mov rdi, qword ptr [rbp - 88]
	mov rbx, qword ptr [rcx + 8*rax]
	vzeroupper
	.byte 0x67,0xe8,0xbe,0x96,0x32,0x00
	lea r14, [r12 + 40]
	mov qword ptr [r12 + 40], rax
	test rax, rax
	je .L12f857
	mov rsi, qword ptr [rbx + 16]
	mov rdi, rax
	.byte 0x67,0xe8,0x82,0xb7,0x0c,0x00
	test eax, eax
	js .L12f857
	mov rax, qword ptr [r14]
	mov rcx, qword ptr [rbx + 32]
	xor edx, edx
	mov qword ptr [rax + 92], rcx
	mov rdi, qword ptr [r14]
	mov rsi, qword ptr [rbp - 88]
	.byte 0x67,0xe8,0x84,0x87,0x0c,0x00
	test eax, eax
	js .L12f857
	mov dword ptr [rbp - 348], 1
	mov rax, qword ptr [rbx + 16]
	mov edi, dword ptr [rax + 4]
	call get_codec_name
	mov rcx, rax
	lea rdx, [rip + aS]
	lea rdi, [rbp - 128]
	mov esi, 24
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rbx, qword ptr [rbp - 56]
	jmp .L12f86d
.L12f857:
	mov rdi, r14
	.byte 0x67,0xe8,0x10,0x98,0x32,0x00
	mov rbx, qword ptr [rbp - 56]
	mov dword ptr [r12 + 52], 4294967295
.L12f86d:
	mov rax, qword ptr [rbp - 64]
	mov rax, qword ptr [rax]
	mov ecx, dword ptr [rax + 44]
	test rcx, rcx
	je .L12f8b5
	mov edx, dword ptr [r12 + 48]
	xor esi, esi
	jmp .L12f89c
.L12f885:
	mov rdi, qword ptr [rax + 48]
	mov rdi, qword ptr [rdi + 8*rsi]
	mov dword ptr [rdi + 68], 48
.L12f894:
	inc rsi
	cmp rcx, rsi
	je .L12f8b5
.L12f89c:
	cmp rdx, rsi
	je .L12f894
	cmp qword ptr [r12 + 56], 0
	jne .L12f885
	mov edi, dword ptr [r12 + 52]
	cmp rsi, rdi
	jne .L12f885
	jmp .L12f894
.L12f8b5:
	lea rdi, [rbp - 332]
	lea rdx, [rip + aSS_8]
	lea rcx, [rbp - 176]
	lea r8, [rbp - 128]
	mov esi, 64
	xor eax, eax
	xor r13d, r13d
	call qword ptr [rip + snprintf_ptr]
	mov qword ptr [r12 + 8440], 3600
	jmp .L12f9c0
.L12f8ef:
	cmp eax, 12
	je .L1309d6
	cmp eax, 27
	je .L1309df
	cmp eax, 166
	jne .L130a0a
	lea rcx, [rip + aVp9]
	jmp .L130a5c
.L12f918:
	mov rdi, qword ptr [rbp - 96]
	mov qword ptr [rbp - 72], r13
	vzeroupper
	.byte 0x67,0xe8,0x77,0x95,0x32,0x00
	mov r13d, 5
	mov qword ptr [r12 + 32], rax
	test rax, rax
	je .L12f9c0
	mov rsi, qword ptr [rbp - 72]
	mov rdi, rax
	.byte 0x67,0xe8,0x36,0xb6,0x0c,0x00
	test eax, eax
	js .L12f9c0
	mov rax, qword ptr [r12 + 32]
	mov dword ptr [rax + 656], 1
	mov rcx, qword ptr [r14 + 32]
	mov qword ptr [rax + 92], rcx
	mov rcx, qword ptr [rbp - 72]
	mov rdi, qword ptr [r12 + 32]
	cmp dword ptr [rcx + 76], 720
	jl .L12f981
	mov dword ptr [rdi + 696], 48
.L12f981:
	mov rsi, qword ptr [rbp - 96]
	xor edx, edx
	.byte 0x67,0xe8,0x13,0x86,0x0c,0x00
	test eax, eax
	js .L12f9c0
	mov rdi, qword ptr [r12 + 16]
	mov rsi, r14
	xor edx, edx
	.byte 0x67,0xe8,0xcf,0x54,0x04,0x00
	mov ecx, eax
	shr rax, 32
	test eax, eax
	jg .L130a7c
	vxorpd xmm1, xmm1, xmm1
	jmp .L130a89
.L12f9b8:
	cmp r15d, 1
	sbb r13d, 0
.L12f9c0:
	lea rax, [rip + media_decoder_stage]
.L12f9c7:
	lea rcx, [rip + ffmpeg_log_function]
	mov dword ptr [rax], 4
	mov rcx, qword ptr [rcx]
	test rcx, rcx
	je .L12f9ea
	lea rdi, [rip + aDiagDecOpenDon]
	mov esi, r13d
	xor eax, eax
	call rcx
.L12f9ea:
	test r13d, r13d
	je .L12f9ff
	cmp qword ptr [rbx + 64], 0
	je .L12fa0c
	cmp byte ptr [rbp - 332], 0
	je .L12fa0c
.L12f9ff:
	mov rdi, qword ptr [rbx]
	lea rsi, [rbp - 352]
	call qword ptr [rbx + 24]
.L12fa0c:
	lea rcx, [rip + ffmpeg_log_function]
	test r13d, r13d
	setne al
	mov rcx, qword ptr [rcx]
	test rcx, rcx
	setne dl
	and dl, al
	cmp dl, 1
	jne .L12fa39
	lea rdi, [rip + aDecOpenFailedE]
	mov esi, r13d
	xor eax, eax
	call rcx
	jmp .L12fa65
.L12fa39:
	test r13d, r13d
	jne .L12fa65
	lea rax, [rip + media_decoder_stage]
	mov dword ptr [rax], 5
	lea rax, [rip + video_decode_data_54b170c]
	inc dword ptr [rax]
	mov rdi, qword ptr [rbx]
	call qword ptr [rbx + 16]
	test eax, eax
	je .L12fb96
.L12fa62:
	xor r13d, r13d
.L12fa65:
	mov eax, dword ptr [r12 + 8304]
	lea r14, [r12 + 80]
	cmp eax, dword ptr [r12 + 8308]
	je .L12fab9
	lea r15, [rip + library_468f10]
	lea rbx, [r12 + 112]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12fa90:
	lea ecx, [rax + 1]
	and eax, 1023
	lea rdi, [rbx + 8*rax]
	mov dword ptr [r12 + 8304], ecx
	call r15
	mov eax, dword ptr [r12 + 8304]
	cmp eax, dword ptr [r12 + 8308]
	jne .L12fa90
.L12fab9:
	lea rdi, [rbp - 136]
	.byte 0x67,0xe8,0x4a,0x94,0x33,0x00
	lea rbx, [rip + library_832730]
	mov rdi, r14
	call rbx
	mov rdi, qword ptr [rbp - 192]
	call rbx
	lea rbx, [rip + library_459070]
	lea rdi, [r12 + 32]
	call rbx
	lea rdi, [r12 + 40]
	call rbx
	mov rdi, qword ptr [r12 + 8320]
	.byte 0x67,0xe8,0x32,0x3f,0x69,0x00
	lea rdi, [r12 + 8352]
	.byte 0x67,0xe8,0xa3,0xbe,0x6d,0x00
	mov rdi, qword ptr [r12 + 8376]
	call qword ptr [rip + free_ptr]
	lea rbx, [rip + library_1782a0]
	lea rdi, [r12 + 16]
	call rbx
	lea rdi, [r12 + 56]
	call rbx
	mov rdi, qword ptr [r12 + 24]
	test rdi, rdi
	je .L12fb51
	add rdi, 8
	lea rbx, [r12 + 24]
	.byte 0x67,0xe8,0xb8,0xb5,0x70,0x00
	mov rdi, rbx
	.byte 0x67,0xe8,0x2f,0x5a,0x04,0x00
.L12fb51:
	mov rdi, qword ptr [r12 + 64]
	test rdi, rdi
	je .L12fb75
	mov rbx, r12
	add rdi, 8
	add rbx, 64
	.byte 0x67,0xe8,0x94,0xb5,0x70,0x00
	mov rdi, rbx
	.byte 0x67,0xe8,0x0b,0x5a,0x04,0x00
.L12fb75:
	mov rdi, r12
	call qword ptr [rip + free_ptr]
.L12fb7e:
	mov eax, r13d
	add rsp, 312
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L12fb96:
	lea r13, [rip + ffmpeg_log_function]
	lea rax, [r12 + 8392]
	mov qword ptr [rbp - 80], 0
	mov qword ptr [rbp - 184], 0
	mov qword ptr [rbp - 208], rax
	nop
.L12fbc0:
	cmp qword ptr [r13], 0
	je .L12fd18
	.byte 0x67,0xe8,0x7f,0x8d,0x71,0x00
	sub rax, qword ptr [rbp - 184]
	cmp rax, 1000000
	jl .L12fd18
	.byte 0x67,0xe8,0x66,0x8d,0x71,0x00
	mov qword ptr [rbp - 184], rax
	mov eax, dword ptr [r12 + 8416]
	mov r9d, dword ptr [r12 + 8308]
	sub r9d, dword ptr [r12 + 8304]
	mov esi, dword ptr [r12 + 8488]
	mov edx, dword ptr [r12 + 8492]
	mov ecx, dword ptr [r12 + 8496]
	mov r8d, dword ptr [r12 + 8500]
	mov qword ptr [rbp - 64], rax
	mov eax, dword ptr [r12 + 8512]
	mov qword ptr [rbp - 72], rax
	mov eax, dword ptr [r12 + 8516]
	mov qword ptr [rbp - 240], rax
	mov eax, dword ptr [r12 + 8520]
	mov qword ptr [rbp - 232], rax
	mov eax, dword ptr [r12 + 96]
	mov qword ptr [rbp - 224], rax
	mov rax, qword ptr [rbp - 48]
	mov eax, dword ptr [rax + 8504]
	mov qword ptr [rbp - 216], rax
	mov rax, qword ptr [rbp - 48]
	mov r13d, dword ptr [rax + 8544]
	mov rax, qword ptr [rbp - 48]
	mov r10d, dword ptr [rax + 8524]
	mov rax, qword ptr [rbp - 48]
	mov r11d, dword ptr [rax + 8528]
	mov rax, qword ptr [rbp - 48]
	mov ebx, dword ptr [rax + 8540]
	mov rax, qword ptr [rbp - 48]
	mov r14d, dword ptr [rax + 8532]
	mov rax, qword ptr [rbp - 48]
	mov r15d, dword ptr [rax + 8536]
	sub rsp, 8
	lea rdi, [rip + aDecPktsVUBefor]
	xor eax, eax
	push qword ptr [rbp - 80]
	mov r12, qword ptr [rbp - 48]
	push qword ptr [r12 + 8464]
	push r15
	push r14
	push rbx
	push r11
	push r10
	push r13
	lea r13, [rip + ffmpeg_log_function]
	push qword ptr [rbp - 216]
	mov r12, qword ptr [rbp - 48]
	push qword ptr [rbp - 224]
	push qword ptr [rbp - 232]
	push qword ptr [rbp - 240]
	push qword ptr [rbp - 72]
	push qword ptr [rbp - 64]
	push qword ptr [r12 + 8312]
	call qword ptr [r13]
	add rsp, 128
.L12fd18:
	cmp qword ptr [r12 + 32], 0
	je .L130500
	xor ebx, ebx
	jmp .L12fd5c
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12fd30:
	mov rdi, qword ptr [r12 + 32]
	mov rsi, qword ptr [rbp - 176]
	.byte 0x67,0xe8,0x1e,0xbf,0x0c,0x00
	lea rdi, [rbp - 176]
	mov r14d, eax
	.byte 0x67,0xe8,0xbe,0x91,0x33,0x00
	test r14d, r14d
	js .L12fdd0
.L12fd57:
	mov ebx, 1
.L12fd5c:
	cmp dword ptr [r12 + 96], 0
	je .L130079
	mov rax, qword ptr [r12]
	mov esi, dword ptr [r12 + 8344]
	mov edx, dword ptr [r12 + 8348]
	mov rdi, qword ptr [rax]
	call qword ptr [rax + 32]
	test rax, rax
	je .L130502
	mov rcx, qword ptr [rbp - 192]
	mov rsi, rax
	mov r14, qword ptr [rcx]
	mov r13d, dword ptr [r14 + 292]
	cmp r13d, 1
	je .L12fe46
	cmp r13d, 2
	jne .L12fe40
	xor eax, eax
	cmp dword ptr [r14 + 108], 720
	setl al
	lea r13d, [4*rax + 1]
	.byte 0xe9,0x79,0x00,0x00,0x00
	nop dword ptr [rax]
.L12fdd0:
	mov dword ptr [r12 + 8544], r14d
	mov rbx, qword ptr [r13]
	mov eax, dword ptr [r12 + 8504]
	cmp eax, 5
	lea ecx, [rax + 1]
	setb al
	test rbx, rbx
	mov dword ptr [r12 + 8504], ecx
	setne cl
	and cl, al
	cmp cl, 1
	jne .L12fd57
	lea r15, [rip + media_decoder_error_text]
	mov edx, 80
	mov edi, r14d
	mov rsi, r15
	.byte 0x67,0xe8,0x62,0x10,0x70,0x00
	lea rdi, [rip + aDecVideoSendPa]
	mov esi, r14d
	mov rdx, r15
	xor eax, eax
	call rbx
	jmp .L12fd57
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12fe40:
	mov r13d, 5
.L12fe46:
	mov rdi, qword ptr [r12 + 8320]
	test rdi, rdi
	je .L12fe90
	mov eax, dword ptr [r12 + 8328]
	cmp eax, dword ptr [r14 + 104]
	jne .L12fe90
	mov r8d, dword ptr [r12 + 8332]
	cmp r8d, dword ptr [r14 + 108]
	jne .L12fe90
	mov eax, dword ptr [r12 + 8336]
	cmp eax, dword ptr [r14 + 116]
	jne .L12fe90
	cmp dword ptr [r12 + 8340], r13d
	je .L12ff72
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L12fe90:
	mov qword ptr [rbp - 64], rsi
	.byte 0x67,0xe8,0x96,0x3b,0x69,0x00
	mov edi, dword ptr [r14 + 104]
	mov esi, dword ptr [r14 + 108]
	mov edx, dword ptr [r14 + 116]
	mov ecx, dword ptr [r12 + 8344]
	mov r8d, dword ptr [r12 + 8348]
	sub rsp, 32
	vpxor xmm0, xmm0, xmm0
	xor r9d, r9d
	vmovdqu xmmword ptr [rsp + 8], xmm0
	mov qword ptr [rsp + 24], 0
	mov dword ptr [rsp], 2
	.byte 0x67,0xe8,0x83,0x36,0x69,0x00
	add rsp, 32
	mov qword ptr [r12 + 8320], rax
	test rax, rax
	je .L130020
	lea rbx, [rip + library_7f2900]
	mov edi, r13d
	mov r15, rax
	call rbx
	mov rcx, rbx
	xor ebx, ebx
	cmp dword ptr [r14 + 280], 2
	mov edi, 1
	mov qword ptr [rbp - 72], rax
	sete bl
	call rcx
	mov rsi, qword ptr [rbp - 72]
	mov rdi, r15
	xor r8d, r8d
	mov edx, ebx
	mov rcx, rax
	xor r9d, r9d
	push 65536
	push 65536
	.byte 0x67,0xe8,0x42,0x05,0x69,0x00
	add rsp, 16
	mov rax, qword ptr [r14 + 104]
	mov r8d, dword ptr [r14 + 108]
	mov rsi, qword ptr [rbp - 64]
	mov qword ptr [r12 + 8328], rax
	mov eax, dword ptr [r14 + 116]
	mov dword ptr [r12 + 8336], eax
	mov dword ptr [r12 + 8340], r13d
	mov rdi, qword ptr [r12 + 8320]
.L12ff72:
	movsxd rax, dword ptr [r12 + 8344]
	movsxd rcx, dword ptr [r12 + 8348]
	mov qword ptr [rbp - 176], rsi
	imul rcx, rax
	mov dword ptr [rbp - 128], eax
	lea r10d, [rcx + 4*rcx]
	lea rdx, [rsi + rcx]
	lea ecx, [rcx + 4*rcx + 3]
	test r10d, r10d
	mov qword ptr [rbp - 168], rdx
	lea rdx, [r14 + 64]
	cmovns ecx, r10d
	sar ecx, 2
	movsxd rcx, ecx
	add rcx, rsi
	mov qword ptr [rbp - 160], rcx
	mov ecx, eax
	mov qword ptr [rbp - 152], 0
	shr ecx, 31
	add ecx, eax
	sar ecx
	mov dword ptr [rbp - 124], ecx
	mov dword ptr [rbp - 120], ecx
	mov dword ptr [rbp - 116], 0
	sub rsp, 8
	lea rax, [rbp - 128]
	mov rsi, r14
	xor ecx, ecx
	lea r9, [rbp - 176]
	push rax
	.byte 0x67,0xe8,0xb6,0x8a,0x57,0x00
	add rsp, 16
	mov rax, qword ptr [r12]
	mov rsi, qword ptr [r12 + 104]
	mov rdi, qword ptr [rax]
	call qword ptr [rax + 40]
	inc dword ptr [r12 + 8520]
	lea r13, [rip + ffmpeg_log_function]
	jmp .L130060
	.byte 0x66,0x90
.L130020:
	lea r13, [rip + ffmpeg_log_function]
	inc dword ptr [r12 + 8524]
	mov r10, qword ptr [r13]
	test r10, r10
	je .L130060
	mov esi, dword ptr [r14 + 104]
	mov edx, dword ptr [r14 + 108]
	mov ecx, dword ptr [r14 + 116]
	mov r8d, dword ptr [r12 + 8344]
	mov r9d, dword ptr [r12 + 8348]
	lea rdi, [rip + aDecSwsGetconte]
	xor eax, eax
	call r10
.L130060:
	mov rdi, qword ptr [r12 + 88]
	.byte 0x67,0xe8,0xf5,0x26,0x70,0x00
	mov ebx, 1
	mov dword ptr [r12 + 96], 0
.L130079:
	mov rdi, qword ptr [r12 + 32]
	mov rsi, qword ptr [r12 + 88]
	.byte 0x67,0xe8,0xd7,0x90,0x0c,0x00
	test eax, eax
	je .L1301d0
	cmp eax, -35
	je .L13010e
	cmp eax, 3753488571
	je .L130502
	mov ecx, dword ptr [r12 + 8508]
	mov r15, qword ptr [r13]
	test ecx, ecx
	lea edx, [rcx + 1]
	sete cl
	test r15, r15
	mov dword ptr [r12 + 8508], edx
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L130105
	mov dword ptr [rbp - 64], ebx
	mov rbx, r13
	lea r13, [rip + media_decoder_error_text]
	mov edx, 80
	mov edi, eax
	mov r14d, eax
	mov rsi, r13
	.byte 0x67,0xe8,0x96,0x0d,0x70,0x00
	mov rdx, r13
	mov r13, rbx
	mov ebx, dword ptr [rbp - 64]
	lea rdi, [rip + aDecVideoReceiv]
	mov esi, r14d
	xor eax, eax
	call r15
	mov eax, r14d
.L130105:
	cmp eax, -35
	jne .L130502
.L13010e:
	mov eax, dword ptr [r12 + 8304]
	cmp eax, dword ptr [r12 + 8308]
	je .L130502
	lea ecx, [rax + 1]
	and eax, 1023
	mov dword ptr [r12 + 8304], ecx
	mov rax, qword ptr [r12 + 8*rax + 112]
	mov qword ptr [rbp - 176], rax
	movsxd rax, dword ptr [rax + 32]
	sub qword ptr [r12 + 8312], rax
	cmp qword ptr [r12 + 40], 0
	je .L12fd30
	cmp qword ptr [r12 + 8464], 48001
	jl .L12fd30
	mov rax, qword ptr [r12]
	mov rdi, qword ptr [rax]
	call qword ptr [rax + 48]
	mov ecx, dword ptr [r12 + 8476]
	cmp eax, ecx
	jle .L13018a
	mov ecx, eax
	mov dword ptr [r12 + 8476], eax
.L13018a:
	sub ecx, eax
	cmp ecx, 36000
	jle .L1302e8
	mov dword ptr [r12 + 8480], 1
	mov rax, qword ptr [r12 + 32]
	cmp dword ptr [rax + 704], 0
	je .L12fd30
	mov dword ptr [rax + 704], 0
	jmp .L12fd30
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1301d0:
	mov rdi, qword ptr [r12 + 88]
	movabs rcx, -9223372036854775808
	mov rax, qword ptr [rdi + 304]
	inc dword ptr [r12 + 8512]
	cmp rax, rcx
	je .L1303f0
	movsxd r14, dword ptr [rdi + 104]
	test r14, r14
	je .L1303f0
	movsxd rcx, dword ptr [rdi + 108]
	test rcx, rcx
	je .L1303f0
	mov rdx, qword ptr [r12 + 16]
	mov qword ptr [rbp - 72], rcx
	mov r15, qword ptr [r12 + 8432]
	mov r13, qword ptr [r12 + 8440]
	mov ebx, dword ptr [r12 + 8456]
	mov qword ptr [rbp - 64], rdi
	mov rdi, rax
	mov rcx, qword ptr [rdx + 48]
	movsxd rdx, dword ptr [r12 + 48]
	add r13, r15
	mov rcx, qword ptr [rcx + 8*rdx]
	movabs rdx, 386547056640001
	mov rsi, qword ptr [rcx + 32]
	.byte 0x67,0xe8,0xa3,0x9d,0x70,0x00
	mov rcx, qword ptr [r12 + 8392]
	lea rdx, [rcx + rax]
	test ebx, ebx
	je .L13032c
	mov rdi, rdx
	sub rdi, r13
	lea rsi, [rdi - 90001]
	cmp rsi, -135002
	ja .L13032c
	mov rdx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rdx + 8400]
	mov rdx, rax
	sub rdx, r13
	lea r8, [rdx + rsi + 179999]
	mov rdx, rcx
	sub rdx, rdi
	mov rdi, rsi
	cmp r8, 359999
	jb .L1302b9
	mov rdi, rdx
.L1302b9:
	mov r12, qword ptr [rbp - 48]
	cmp rsi, rcx
	lea r13, [rip + ffmpeg_log_function]
	mov r8, qword ptr [rbp - 72]
	cmovne rdx, rdi
	mov rdi, qword ptr [rbp - 64]
	mov qword ptr [r12 + 8392], rdx
	inc dword ptr [r12 + 8408]
	add rdx, rax
	jmp .L130343
.L1302e8:
	cmp ecx, 11999
	jg .L12fd30
	cmp dword ptr [r12 + 8480], 0
	je .L12fd30
	mov rax, qword ptr [r12 + 32]
	cmp dword ptr [rax + 704], 8
	je .L12fd30
	mov dword ptr [rax + 704], 8
	inc dword ptr [r12 + 8484]
	jmp .L12fd30
.L13032c:
	mov rdi, qword ptr [rbp - 64]
	mov r12, qword ptr [rbp - 48]
	lea r13, [rip + ffmpeg_log_function]
	mov r8, qword ptr [rbp - 72]
	test ebx, ebx
	je .L13035b
.L130343:
	mov rax, rdx
	sub rax, r15
	jle .L13035b
	cmp rax, 8999
	jg .L13035b
	mov qword ptr [r12 + 8440], rax
.L13035b:
	mov qword ptr [r12 + 8432], rdx
	mov dword ptr [r12 + 8456], 1
	cmp dword ptr [r12 + 8420], 0
	je .L130384
	cmp rdx, qword ptr [r12 + 8424]
	jl .L1303f0
.L130384:
	cmp dword ptr [r12 + 8460], 0
	je .L1303aa
	mov rax, rdx
	sub rax, qword ptr [r12 + 8448]
	setge cl
	cmp rax, 2700
	setl al
	test cl, al
	jne .L1303f0
.L1303aa:
	mov dword ptr [r12 + 8460], 1
	mov qword ptr [r12 + 8448], rdx
	sub rdx, qword ptr [r12 + 8424]
	jle .L130408
	shl rdx, 3
	movabs rax, -8608480567731124087
	mulx rax, rax, rax
	shr rax, 3
	jmp .L13040a
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1303f0:
	inc dword ptr [r12 + 8516]
	.byte 0x67,0xe8,0x62,0x23,0x70,0x00
	mov ebx, 1
	jmp .L12fd5c
.L130408:
	xor eax, eax
.L13040a:
	mov qword ptr [r12 + 104], rax
	movsxd rdx, dword ptr [rdi + 124]
	movsxd rsi, dword ptr [rdi + 128]
	test rdx, rdx
	setle al
	test rsi, rsi
	setle cl
	or cl, al
	mov eax, 1
	mov ecx, 1
	jne .L13043a
	mov rax, rdx
	mov rcx, rsi
.L13043a:
	imul rax, r14
	mov rdx, rax
	shr rdx, 32
	je .L130479
	cqo
	idiv rcx
	mov rsi, rax
	cmp rsi, 2
	jge .L13045a
.L130455:
	mov esi, 1
.L13045a:
	movsxd rcx, dword ptr [r12 + 8]
	mov rax, rcx
	imul rax, r8
	mov rdx, rax
	or rdx, rsi
	shr rdx, 32
	je .L130487
	cqo
	idiv rsi
	jmp .L13048b
.L130479:
	xor edx, edx
	div ecx
	mov esi, eax
	cmp rsi, 2
	jl .L130455
	jmp .L13045a
.L130487:
	xor edx, edx
	div esi
.L13048b:
	mov edi, dword ptr [r12 + 12]
	cmp edi, eax
	jge .L1304bf
	movsxd rax, edi
	imul rsi, rax
	mov rax, rsi
	or rax, r8
	shr rax, 32
	je .L1304b4
	mov rax, rsi
	cqo
	idiv r8
	mov rcx, rax
	jmp .L1304bd
.L1304b4:
	mov eax, esi
	xor edx, edx
	div r8d
	mov ecx, eax
.L1304bd:
	mov eax, edi
.L1304bf:
	and ecx, -2
	cmp ecx, 3
	jge .L1304cc
	mov ecx, 2
.L1304cc:
	and eax, -2
	cmp eax, 3
	jge .L1304d9
	mov eax, 2
.L1304d9:
	mov dword ptr [r12 + 8344], ecx
	mov dword ptr [r12 + 8348], eax
	mov dword ptr [r12 + 96], 1
	mov ebx, 1
	jmp .L12fd5c
	.byte 0x0f,0x1f,0x40,0x00
.L130500:
	xor ebx, ebx
.L130502:
	mov rax, r12
	mov r12d, dword ptr [r12 + 8304]
	cmp qword ptr [rax + 56], 0
	mov r13d, dword ptr [rax + 8308]
	je .L130525
	cmp dword ptr [rax + 72], 0
	je .L1306b0
.L130525:
	cmp dword ptr [rbp - 80], 0
	je .L130550
	mov eax, 1
	mov qword ptr [rbp - 80], rax
	cmp r13d, r12d
	jne .L130840
	mov rax, qword ptr [rbp - 48]
	cmp dword ptr [rax + 96], 0
	jne .L130840
	jmp .L1309c7
.L130550:
	mov eax, r13d
	mov qword ptr [rbp - 80], 0
	sub eax, r12d
	cmp eax, 1022
	ja .L130840
	mov rax, qword ptr [rbp - 48]
	cmp qword ptr [rax + 8312], 12582911
	jg .L130840
	cmp qword ptr [rax + 56], 0
	je .L1305b8
	mov rax, qword ptr [rbp - 48]
	mov rax, qword ptr [rax + 24]
	mov rcx, qword ptr [rax + 32]
	cmp rcx, qword ptr [rax + 24]
	ja .L1305b8
	mov rax, qword ptr [rbp - 56]
	xor esi, esi
	mov edx, 4294967295
	mov qword ptr [rbp - 80], 0
	mov rdi, qword ptr [rax]
	call qword ptr [rax + 8]
	test eax, eax
	jle .L130840
.L1305b8:
	mov rax, qword ptr [rbp - 48]
	cmp qword ptr [rax + 40], 0
	je .L1305ce
	cmp qword ptr [rax + 56], 0
	je .L130814
.L1305ce:
	cmp r13d, r12d
	je .L130618
	mov rdx, qword ptr [rbp - 48]
	mov esi, 1023
	mov eax, dword ptr [rdx + 8308]
	mov ecx, dword ptr [rdx + 8304]
	dec eax
	and ecx, esi
	and eax, 1023
	mov rcx, qword ptr [rdx + 8*rcx + 112]
	mov rax, qword ptr [rdx + 8*rax + 112]
	mov rax, qword ptr [rax + 16]
	sub rax, qword ptr [rcx + 16]
	mov ecx, 0
	mov qword ptr [rbp - 80], rcx
	cmp rax, 269999
	jg .L130840
.L130618:
	mov r12, qword ptr [rbp - 48]
	mov r14, qword ptr [rbp - 136]
	mov rdi, qword ptr [r12 + 16]
	mov rsi, r14
	.byte 0x67,0xe8,0x3f,0x88,0x04,0x00
	test eax, eax
	js .L1307b3
	movsxd rax, dword ptr [r14 + 36]
	mov rbx, qword ptr [rbp - 56]
	lea r13, [rip + ffmpeg_log_function]
	cmp eax, dword ptr [r12 + 48]
	jne .L130887
	inc dword ptr [r12 + 8488]
	cmp dword ptr [r12 + 8416], 0
	je .L1308d3
.L13066a:
	mov rdi, r14
	.byte 0x67,0xe8,0xad,0x91,0x33,0x00
	test rax, rax
	je .L130977
	mov ecx, dword ptr [r12 + 8308]
	lea edx, [rcx + 1]
	and ecx, 1023
	mov dword ptr [r12 + 8308], edx
	mov qword ptr [r12 + 8*rcx + 112], rax
	movsxd rax, dword ptr [rax + 32]
	add qword ptr [r12 + 8312], rax
	jmp .L130977
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1306b0:
	cmp dword ptr [rax + 8416], 0
	je .L130525
	mov rax, qword ptr [rbp - 56]
	mov rdi, qword ptr [rax]
	call qword ptr [rax + 48]
	cmp eax, 4800
	jl .L130525
	mov rax, qword ptr [rbp - 48]
	mov rax, qword ptr [rax + 64]
	mov rcx, qword ptr [rax + 32]
	cmp rcx, qword ptr [rax + 24]
	ja .L1306fd
	mov rax, qword ptr [rbp - 56]
	xor esi, esi
	mov edx, 4294967295
	mov rdi, qword ptr [rax]
	call qword ptr [rax + 80]
	test eax, eax
	jle .L130525
.L1306fd:
	mov r14, qword ptr [rbp - 48]
	mov r15, qword ptr [rbp - 136]
	mov rdi, qword ptr [r14 + 56]
	mov rsi, r15
	.byte 0x67,0xe8,0x5b,0x87,0x04,0x00
	test eax, eax
	js .L130751
	inc dword ptr [r14 + 8496]
	mov eax, dword ptr [r15 + 36]
	cmp eax, dword ptr [r14 + 52]
	jne .L13073e
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r15
	call decode_audio_packet
	test eax, eax
	js .L1309e8
.L13073e:
	mov rdi, r15
	.byte 0x67,0xe8,0xa9,0x88,0x33,0x00
	mov ebx, 1
	jmp .L130525
.L130751:
	mov r14d, eax
	mov rax, qword ptr [rbp - 56]
	mov rdi, qword ptr [rax]
	call qword ptr [rax + 16]
	test eax, eax
	jne .L1309f1
	lea rax, [rip + ffmpeg_log_function]
	mov r15, qword ptr [rax]
	test r15, r15
	je .L1307a3
	mov edi, r14d
	mov dword ptr [rbp - 64], r14d
	lea r14, [rip + media_decoder_error_text]
	mov edx, 80
	mov rsi, r14
	.byte 0x67,0xe8,0xef,0x06,0x70,0x00
	mov esi, dword ptr [rbp - 64]
	lea rdi, [rip + aDecSoundReadFr]
	mov rdx, r14
	xor eax, eax
	call r15
.L1307a3:
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax + 72], 1
	jmp .L130525
.L1307b3:
	mov r15d, eax
	mov rax, qword ptr [rbp - 56]
	mov rdi, qword ptr [rax]
	call qword ptr [rax + 16]
	lea r13, [rip + ffmpeg_log_function]
	test eax, eax
	jne .L12fa62
	mov rbx, qword ptr [r13]
	mov eax, 1
	mov qword ptr [rbp - 80], rax
	test rbx, rbx
	je .L1308cd
	lea r14, [rip + media_decoder_error_text]
	mov edx, 80
	mov edi, r15d
	mov rsi, r14
	.byte 0x67,0xe8,0x83,0x06,0x70,0x00
	lea rdi, [rip + aDecReadFrameDS]
	mov esi, r15d
	mov rdx, r14
	xor eax, eax
	call rbx
	mov rbx, qword ptr [rbp - 56]
	jmp .L13085e
.L130814:
	mov rax, qword ptr [rbp - 56]
	mov rdi, qword ptr [rax]
	call qword ptr [rax + 48]
	mov ecx, 0
	mov qword ptr [rbp - 80], rcx
	cmp eax, 4799
	jg .L130618
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L130840:
	test ebx, ebx
	jne .L13084f
	mov edi, 2000
	call qword ptr [rip + usleep_ptr]
.L13084f:
	mov r12, qword ptr [rbp - 48]
	mov rbx, qword ptr [rbp - 56]
	lea r13, [rip + ffmpeg_log_function]
.L13085e:
	lea rax, [rip + media_decoder_stage]
	mov dword ptr [rax], 5
	lea rax, [rip + video_decode_data_54b170c]
	inc dword ptr [rax]
	mov rdi, qword ptr [rbx]
	call qword ptr [rbx + 16]
	test eax, eax
	je .L12fbc0
	jmp .L12fa62
.L130887:
	cmp qword ptr [r12 + 56], 0
	jne .L130977
	cmp eax, dword ptr [r12 + 52]
	jne .L130977
	inc dword ptr [r12 + 8496]
	cmp dword ptr [r12 + 8416], 0
	je .L130952
.L1308b5:
	mov rdi, r12
	mov rsi, r14
	call decode_audio_packet
	test eax, eax
	jns .L130977
	jmp .L130b88
.L1308cd:
	mov rbx, qword ptr [rbp - 56]
	jmp .L13085e
.L1308d3:
	test byte ptr [r14 + 40], 1
	jne .L1308e7
	inc dword ptr [r12 + 8492]
	jmp .L130977
.L1308e7:
	movabs rcx, -9223372036854775808
	cmp qword ptr [r14 + 8], rcx
	jne .L1308ff
	inc dword ptr [r12 + 8492]
.L1308ff:
	cmp qword ptr [r14 + 8], rcx
	je .L130977
	mov rcx, qword ptr [rbp - 208]
	vpxor xmm0, xmm0, xmm0
	movabs rdx, 386547056640001
	vmovdqu xmmword ptr [rcx], xmm0
	mov rcx, qword ptr [r12 + 16]
	mov rdi, qword ptr [r14 + 8]
	mov rcx, qword ptr [rcx + 48]
	mov rax, qword ptr [rcx + 8*rax]
	mov rsi, qword ptr [rax + 32]
	.byte 0x67,0xe8,0xc7,0x96,0x70,0x00
	mov qword ptr [r12 + 8424], rax
	mov dword ptr [r12 + 8416], 1
	jmp .L13066a
.L130952:
	cmp qword ptr [r12 + 32], 0
	je .L130964
	inc dword ptr [r12 + 8500]
	jmp .L130977
.L130964:
	mov rdi, qword ptr [r14 + 8]
	movabs rcx, -9223372036854775808
	cmp rdi, rcx
	jne .L13098d
.L130977:
	mov rdi, r14
	.byte 0x67,0xe8,0x70,0x86,0x33,0x00
	mov qword ptr [rbp - 80], 0
	jmp .L13085e
.L13098d:
	mov rcx, qword ptr [r12 + 16]
	movabs rdx, 386547056640001
	mov rcx, qword ptr [rcx + 48]
	mov rax, qword ptr [rcx + 8*rax]
	mov rsi, qword ptr [rax + 32]
	.byte 0x67,0xe8,0x52,0x96,0x70,0x00
	mov qword ptr [r12 + 8424], rax
	mov dword ptr [r12 + 8416], 1
	jmp .L1308b5
.L1309c7:
	mov r12, qword ptr [rbp - 48]
	mov r13d, 6
	jmp .L12fa65
.L1309d6:
	lea rcx, [rip + aMpeg4]
	jmp .L130a5c
.L1309df:
	lea rcx, [rip + aH264]
	jmp .L130a5c
.L1309e8:
	mov rdi, r15
	.byte 0x67,0xe8,0xff,0x85,0x33,0x00
.L1309f1:
	mov r12, qword ptr [rbp - 48]
	jmp .L12fa62
.L1309fa:
	cmp eax, 172
	jne .L130a0a
	lea rcx, [rip + aHevc]
	jmp .L130a5c
.L130a0a:
	mov rbx, rdi
	mov edi, eax
	vzeroupper
	.byte 0x67,0xe8,0x08,0x37,0x37,0x00
	mov rdi, rbx
	mov rbx, qword ptr [rbp - 56]
	mov r8d, dword ptr [r13 + 72]
	mov rcx, rax
	jmp .L130a5c
	lea rcx, [rip + aOpus_0]
	jmp .L130a5c
	lea rcx, [rip + aEAc3]
	jmp .L130a5c
	lea rcx, [rip + aMp2]
	jmp .L130a5c
	lea rcx, [rip + aAc3_0]
	jmp .L130a5c
	lea rcx, [rip + aMp3_2]
	jmp .L130a5c
	lea rcx, [rip + aFlac_1]
.L130a5c:
	mov r9d, dword ptr [r13 + 76]
	lea rdx, [rip + aSDxDAbove1920x]
	mov esi, 64
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	jmp .L12edce
.L130a7c:
	vcvtsi2sd xmm0, xmm15, ecx
	vcvtsi2sd xmm1, xmm15, rax
	vdivsd xmm1, xmm0, xmm1
.L130a89:
	mov r14, qword ptr [rbp - 72]
	test ecx, ecx
	jg .L130a95
	vxorpd xmm1, xmm1, xmm1
.L130a95:
	vmovsd xmm0, qword ptr [rip + long_aeeea8]
	mov ebx, dword ptr [r14 + 96]
	mov dword ptr [rbp - 352], 1
	vmovsd qword ptr [rbp - 72], xmm1
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x07,0xdf,0x9b,0x00
	mov rax, qword ptr [r14 + 72]
	mov qword ptr [rbp - 344], rax
	vcvttsd2si eax, xmm0
	mov dword ptr [rbp - 336], eax
	mov edi, dword ptr [r14 + 4]
	call get_codec_name
	vmovsd xmm0, qword ptr [rbp - 72]
	mov r8d, dword ptr [r14 + 72]
	mov r9d, dword ptr [r14 + 76]
	cmp ebx, 2
	lea rcx, [rip + aI]
	lea r11, [rip + aP]
	lea rdx, [rip + aSDxDDS]
	lea rdi, [rbp - 176]
	mov esi, 40
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	cmovae r11, rcx
	mov rcx, rax
	xor eax, eax
	vcvttsd2si r10d, xmm0
	push r11
	push r10
	call qword ptr [rip + snprintf_ptr]
	add rsp, 16
	mov eax, dword ptr [r12 + 52]
	mov rbx, qword ptr [rbp - 56]
	test eax, eax
	jns .L12f7ba
	test r15d, r15d
	je .L12f86d
	cmp byte ptr [rbp - 332], 0
	mov rax, qword ptr [r12]
	lea rcx, [rbp - 332]
	lea rdx, [rip + aSoundNotSuppor]
	lea rdi, [rbp - 128]
	mov esi, 24
	cmove rcx, rdx
	cmp qword ptr [rax + 64], 0
	cmove rcx, rdx
	lea rdx, [rip + aS]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	jmp .L12f86d
.L130b88:
	mov rdi, r14
	.byte 0x67,0xe8,0x5f,0x84,0x33,0x00
	jmp .L12fa62
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size run_media_decoder, . - run_media_decoder
.endif

// FFmpeg read callback that maps end and abort to error codes.
.ifndef FROM_C_read_media_input
	.section .text.read_media_input,"ax",@progbits
	.globl read_media_input
	.type read_media_input,@function
read_media_input:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi]
	mov rdi, qword ptr [rax]
	call qword ptr [rax + 8]
	test eax, eax
	mov ecx, 3753488571
	mov edx, 2880874427
	cmove edx, ecx
	cmovle eax, edx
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
	.size read_media_input, . - read_media_input
.endif

// FFmpeg seek callback that forwards to the source.
.ifndef FROM_C_seek_media_input
	.section .text.seek_media_input,"ax",@progbits
	.globl seek_media_input
	.type seek_media_input,@function
seek_media_input:
	mov rax, qword ptr [rdi]
	and edx, 4294836223
	mov rdi, qword ptr [rax]
	mov rax, qword ptr [rax + 64]
	jmp rax
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size seek_media_input, . - seek_media_input
.endif

// FFmpeg interrupt callback that asks the source whether to stop.
.ifndef FROM_C_check_media_interrupt
	.section .text.check_media_interrupt,"ax",@progbits
	.globl check_media_interrupt
	.type check_media_interrupt,@function
check_media_interrupt:
	mov rax, qword ptr [rdi]
	mov rdi, qword ptr [rax]
	jmp qword ptr [rax + 16]
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size check_media_interrupt, . - check_media_interrupt
.endif

// FFmpeg read callback for the separate sound source.
.ifndef FROM_C_read_media_sound_input
	.section .text.read_media_sound_input,"ax",@progbits
	.globl read_media_sound_input
	.type read_media_sound_input,@function
read_media_sound_input:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi]
	mov rdi, qword ptr [rax]
	call qword ptr [rax + 80]
	test eax, eax
	mov ecx, 3753488571
	mov edx, 2880874427
	cmove edx, ecx
	cmovle eax, edx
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
	.size read_media_sound_input, . - read_media_sound_input
.endif

// Returns a readable name for a codec number.
.ifndef FROM_C_get_codec_name
	.section .text.get_codec_name,"ax",@progbits
	.globl get_codec_name
	.type get_codec_name,@function
get_codec_name:
	cmp edi, 171
	jle .L1311cb
	lea eax, [rdi - 86016]
	cmp eax, 60
	ja .L1311f5
	lea rcx, [rip + jpt_1311C1]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	lea rax, [rip + aAac]
	ret
.L1311cb:
	cmp edi, 12
	je .L1311e5
	cmp edi, 27
	je .L1311ed
	cmp edi, 166
	jne .L131205
	lea rax, [rip + aVp9]
	ret
.L1311e5:
	lea rax, [rip + aMpeg4]
	ret
.L1311ed:
	lea rax, [rip + aH264]
	ret
.L1311f5:
	cmp edi, 172
	jne .L131205
	lea rax, [rip + aHevc]
	ret
.L131205:
	jmp library_4a4120
	nop
	lea rax, [rip + aOpus_0]
	ret
	lea rax, [rip + aEAc3]
	ret
	lea rax, [rip + aMp2]
	ret
	lea rax, [rip + aAc3_0]
	ret
	lea rax, [rip + aMp3_2]
	ret
	lea rax, [rip + aFlac_1]
	ret
	int3
	int3
	int3
	int3
	int3
	.size get_codec_name, . - get_codec_name
.endif

// Frees the contexts of a video decoder reading from memory.
.ifndef FROM_C_close_memory_video
	.section .text.close_memory_video,"ax",@progbits
	.globl close_memory_video
	.type close_memory_video,@function
close_memory_video:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	test rdi, rdi
	je .L1312b5
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 64]
	.byte 0x67,0xe8,0xd7,0x27,0x69,0x00
	lea rdi, [rbx + 56]
	.byte 0x67,0xe8,0xcd,0x14,0x70,0x00
	lea rdi, [rbx + 48]
	.byte 0x67,0xe8,0xa3,0x7c,0x33,0x00
	lea rdi, [rbx + 40]
	.byte 0x67,0xe8,0xf9,0x7d,0x32,0x00
	cmp qword ptr [rbx + 24], 0
	je .L131288
	lea rdi, [rbx + 24]
	.byte 0x67,0xe8,0x18,0x70,0x04,0x00
.L131288:
	mov rdi, qword ptr [rbx + 32]
	test rdi, rdi
	je .L1312a8
	add rdi, 8
	lea r14, [rbx + 32]
	.byte 0x67,0xe8,0x61,0x9e,0x70,0x00
	mov rdi, r14
	.byte 0x67,0xe8,0xd8,0x42,0x04,0x00
.L1312a8:
	mov rdi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp qword ptr [rip + free_ptr]
.L1312b5:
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
	.size close_memory_video, . - close_memory_video
.endif

// Opens a video held in memory and returns its size.
.ifndef FROM_C_open_memory_video
	.section .text.open_memory_video,"ax",@progbits
	.globl open_memory_video
	.type open_memory_video,@function
open_memory_video:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r12, rsi
	mov r13, rdi
	mov edi, 1
	mov esi, 104
	mov qword ptr [rbp - 56], rcx
	mov r15, rdx
	call qword ptr [rip + calloc_ptr]
	mov edi, 32768
	mov rbx, rax
	.byte 0x67,0xe8,0xb4,0x9c,0x70,0x00
	mov r14, rax
	test rbx, rbx
	mov qword ptr [rbp - 48], 0
	sete al
	test r14, r14
	sete cl
	or cl, al
	jne .L131499
	lea rax, [rip + seek_memory_video]
	lea r8, [rip + read_memory_video]
	mov rdi, r14
	mov esi, 32768
	xor edx, edx
	mov rcx, rbx
	xor r9d, r9d
	mov qword ptr [rsp], rax
	.byte 0x67,0xe8,0xed,0x40,0x04,0x00
	mov qword ptr [rbx + 32], rax
	test rax, rax
	je .L131499
	.byte 0x67,0xe8,0x6a,0xa6,0x08,0x00
	mov qword ptr [rbx + 24], rax
	test rax, rax
	je .L13148f
	mov qword ptr [rbx], r13
	mov qword ptr [rbx + 8], r12
	mov r14, rbx
	lea rdi, [rip + aMov]
	mov rcx, qword ptr [rbx + 32]
	add r14, 24
	mov qword ptr [rax + 32], rcx
	or byte ptr [rax + 128], -128
	.byte 0x67,0xe8,0x63,0xfc,0x04,0x00
	mov rdi, r14
	xor esi, esi
	mov rdx, rax
	xor ecx, ecx
	.byte 0x67,0xe8,0xb3,0x67,0x04,0x00
	test eax, eax
	js .L1314a2
	mov rdi, qword ptr [rbx + 24]
	lea r8, [rbp - 48]
	xor esi, esi
	mov edx, 4294967295
	mov ecx, 4294967295
	xor r9d, r9d
	.byte 0x67,0xe8,0x0e,0x37,0x04,0x00
	mov rdi, qword ptr [rbp - 48]
	test eax, eax
	mov dword ptr [rbx + 72], eax
	setns al
	test rdi, rdi
	setne cl
	and cl, al
	cmp cl, 1
	jne .L1314a2
	.byte 0x67,0xe8,0xbb,0x7a,0x32,0x00
	mov qword ptr [rbx + 40], rax
	test rax, rax
	je .L1314a2
	mov rcx, qword ptr [rbx + 24]
	movsxd rdx, dword ptr [rbx + 72]
	mov rdi, rax
	mov rcx, qword ptr [rcx + 48]
	mov rcx, qword ptr [rcx + 8*rdx]
	mov rsi, qword ptr [rcx + 16]
	.byte 0x67,0xe8,0x71,0x9b,0x0c,0x00
	test eax, eax
	js .L1314a2
	mov rax, qword ptr [rbx + 40]
	mov dword ptr [rax + 656], 1
	mov rcx, qword ptr [rbx + 24]
	movsxd rdx, dword ptr [rbx + 72]
	mov rcx, qword ptr [rcx + 48]
	mov rcx, qword ptr [rcx + 8*rdx]
	xor edx, edx
	mov rcx, qword ptr [rcx + 32]
	mov qword ptr [rax + 92], rcx
	mov rdi, qword ptr [rbx + 40]
	mov rsi, qword ptr [rbp - 48]
	.byte 0x67,0xe8,0x53,0x6b,0x0c,0x00
	test eax, eax
	js .L1314a2
	.byte 0x67,0xe8,0x69,0x7a,0x33,0x00
	mov qword ptr [rbx + 48], rax
	test rax, rax
	je .L1314a2
	.byte 0x67,0xe8,0xda,0x11,0x70,0x00
	mov qword ptr [rbx + 56], rax
	test rax, rax
	je .L1314a2
	mov rax, qword ptr [rbx + 40]
	mov ecx, dword ptr [rax + 112]
	cmp ecx, 2
	jl .L1314a2
	cmp dword ptr [rax + 116], 1
	jle .L1314a2
	mov dword ptr [r15], ecx
	mov rcx, qword ptr [rbp - 56]
	mov eax, dword ptr [rax + 116]
	mov dword ptr [rcx], eax
	jmp .L1314ac
.L13148f:
	cmp qword ptr [rbx + 32], 0
	je .L131499
	xor r14d, r14d
.L131499:
	mov rdi, r14
	.byte 0x67,0xe8,0xee,0x9b,0x70,0x00
.L1314a2:
	mov rdi, rbx
	call close_memory_video
	xor ebx, ebx
.L1314ac:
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
	.size open_memory_video, . - open_memory_video
.endif

// FFmpeg read callback over a memory buffer.
.ifndef FROM_C_read_memory_video
	.section .text.read_memory_video,"ax",@progbits
	.globl read_memory_video
	.type read_memory_video,@function
read_memory_video:
	mov r8, qword ptr [rdi + 8]
	mov rcx, qword ptr [rdi + 16]
	mov eax, 3753488571
	sub r8, rcx
	je .L131503
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	movsxd rbx, edx
	mov r14, rdi
	cmp r8, rbx
	cmovb rbx, r8
	add rcx, qword ptr [rdi]
	mov rdi, rsi
	mov rdx, rbx
	mov rsi, rcx
	call qword ptr [rip + memcpy_ptr]
	add qword ptr [r14 + 16], rbx
	mov rax, rbx
	pop rbx
	pop r14
	pop rbp
.L131503:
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
	.size read_memory_video, . - read_memory_video
.endif

// FFmpeg seek callback over a memory buffer.
.ifndef FROM_C_seek_memory_video
	.section .text.seek_memory_video,"ax",@progbits
	.globl seek_memory_video
	.type seek_memory_video,@function
seek_memory_video:
	test edx, 65536
	jne .L131538
	mov rax, -1
	and edx, 4294770687
	je .L131546
	cmp edx, 1
	je .L13153d
	cmp edx, 2
	jne .L131558
	mov ecx, 8
	jmp .L131542
.L131538:
	mov rax, qword ptr [rdi + 8]
	ret
.L13153d:
	mov ecx, 16
.L131542:
	add rsi, qword ptr [rdi + rcx]
.L131546:
	test rsi, rsi
	js .L131558
	cmp rsi, qword ptr [rdi + 8]
	jg .L131558
	mov rax, rsi
	mov qword ptr [rdi + 16], rsi
.L131558:
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size seek_memory_video, . - seek_memory_video
.endif

// Decodes the next frame and converts it into the given buffer.
.ifndef FROM_C_decode_next_video_frame
	.section .text.decode_next_video_frame,"ax",@progbits
	.globl decode_next_video_frame
	.type decode_next_video_frame,@function
decode_next_video_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	lea r13, [rip + library_1f9160]
	lea r14, [rip + library_178e70]
	mov rbx, rdi
	mov dword ptr [rbp - 44], ecx
	mov dword ptr [rbp - 72], edx
	mov qword ptr [rbp - 56], rsi
	jmp .L1315ae
	.byte 0x66,0x90
.L131590:
	mov rdi, rsi
	.byte 0x67,0xe8,0x57,0x7a,0x33,0x00
	test r15d, r15d
	sets al
	cmp r15d, -35
	setne cl
	test al, cl
	jne .L1317a5
.L1315ae:
	mov rdi, qword ptr [rbx + 40]
	mov rsi, qword ptr [rbx + 56]
	call r13
	mov r12d, 4294967295
	cmp eax, -35
	jne .L131627
	cmp dword ptr [rbx + 96], 0
	jne .L131790
	mov rdi, qword ptr [rbx + 24]
	mov rsi, qword ptr [rbx + 48]
	call r14
	test eax, eax
	js .L131600
	mov rsi, qword ptr [rbx + 48]
	xor r15d, r15d
	mov eax, dword ptr [rsi + 36]
	cmp eax, dword ptr [rbx + 72]
	jne .L131590
	mov rdi, qword ptr [rbx + 40]
	.byte 0x67,0xe8,0x6a,0xa6,0x0c,0x00
	mov rsi, qword ptr [rbx + 48]
	mov r15d, eax
	jmp .L131590
	nop
.L131600:
	mov dword ptr [rbx + 96], 1
	xor esi, esi
	xor r12d, r12d
	mov rdi, qword ptr [rbx + 40]
	.byte 0x67,0xe8,0x4a,0xa6,0x0c,0x00
	test eax, eax
	js .L1317a5
	mov dword ptr [rbx + 96], 2
	jmp .L1315ae
.L131627:
	cmp eax, 3753488571
	je .L131790
	test eax, eax
	jne .L1317a5
	mov r15, qword ptr [rbp - 56]
	mov r12d, 1
	test r15, r15
	je .L13179b
	mov r12, qword ptr [rbx + 56]
	mov r13d, dword ptr [rbp - 72]
	mov r14d, dword ptr [rbp - 44]
	mov eax, dword ptr [r12 + 104]
	cmp eax, r13d
	jne .L131676
	cmp dword ptr [r12 + 108], r14d
	jne .L131676
	cmp dword ptr [r12 + 116], 0
	je .L1317b7
.L131676:
	mov rdi, qword ptr [rbx + 64]
	test rdi, rdi
	je .L1316a5
	cmp dword ptr [rbx + 76], eax
	jne .L1316a5
	mov r8d, dword ptr [rbx + 80]
	cmp r8d, dword ptr [r12 + 108]
	jne .L1316a5
	mov eax, dword ptr [rbx + 84]
	cmp eax, dword ptr [r12 + 116]
	jne .L1316a5
	cmp dword ptr [rbx + 88], r13d
	jne .L1316a5
	cmp dword ptr [rbx + 92], r14d
	je .L131711
.L1316a5:
	.byte 0x67,0xe8,0x85,0x23,0x69,0x00
	mov edi, dword ptr [r12 + 104]
	mov esi, dword ptr [r12 + 108]
	mov edx, dword ptr [r12 + 116]
	vxorps xmm0, xmm0, xmm0
	mov ecx, r13d
	mov r8d, r14d
	xor r9d, r9d
	vmovups xmmword ptr [rsp + 8], xmm0
	mov qword ptr [rsp + 24], 0
	mov dword ptr [rsp], 2
	.byte 0x67,0xe8,0x7d,0x1e,0x69,0x00
	mov qword ptr [rbx + 64], rax
	mov rdi, rax
	mov rax, qword ptr [r12 + 104]
	mov r8d, dword ptr [r12 + 108]
	mov qword ptr [rbx + 76], rax
	mov eax, dword ptr [r12 + 116]
	mov dword ptr [rbx + 84], eax
	mov dword ptr [rbx + 88], r13d
	mov dword ptr [rbx + 92], r14d
	test rdi, rdi
	je .L131795
.L131711:
	mov ecx, r13d
	mov edx, r14d
	mov eax, r14d
	mov qword ptr [rbp - 128], r15
	mov dword ptr [rbp - 96], r13d
	lea r9, [rbp - 128]
	mov rsi, r12
	shr ecx, 31
	shr edx, 31
	imul eax, r13d
	add ecx, r13d
	add edx, r14d
	sar ecx
	sar edx
	imul edx, ecx
	cdqe
	mov dword ptr [rbp - 92], ecx
	mov dword ptr [rbp - 88], ecx
	xor ecx, ecx
	mov dword ptr [rbp - 84], 0
	add rax, r15
	mov qword ptr [rbp - 120], rax
	movsxd rdx, edx
	add rdx, rax
	lea rax, [rbp - 96]
	mov qword ptr [rbp - 112], rdx
	lea rdx, [r12 + 64]
	mov qword ptr [rbp - 104], 0
	mov qword ptr [rsp], rax
	.byte 0x67,0xe8,0x33,0x73,0x57,0x00
	mov r12d, 4294967295
	cmp eax, r14d
	jne .L13179b
.L131788:
	mov r12d, 1
	jmp .L13179b
.L131790:
	xor r12d, r12d
	jmp .L1317a5
.L131795:
	mov r12d, 4294967295
.L13179b:
	mov rdi, qword ptr [rbx + 56]
	.byte 0x67,0xe8,0xbb,0x0f,0x70,0x00
.L1317a5:
	mov eax, r12d
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1317b7:
	test r14d, r14d
	jle .L131788
	mov eax, r13d
	mov edx, r14d
	mov rcx, r12
	mov qword ptr [rbp - 64], r12
	shr eax, 31
	shr edx, 31
	add eax, r13d
	add edx, r14d
	movsxd r13, r13d
	sar eax
	sar edx
	mov dword ptr [rbp - 80], eax
	mov eax, r14d
	xor r14d, r14d
	mov dword ptr [rbp - 76], edx
	mov qword ptr [rbp - 72], rax
	mov rax, qword ptr [rip + memcpy_ptr]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L131800:
	movsxd rsi, dword ptr [rcx + 64]
	mov rdi, r15
	mov rdx, r13
	mov r12, rax
	imul rsi, r14
	add rsi, qword ptr [rcx]
	call rax
	mov rcx, qword ptr [rbp - 64]
	mov rax, r12
	inc r14
	add r15, r13
	cmp qword ptr [rbp - 72], r14
	jne .L131800
	cmp dword ptr [rbp - 44], 1
	je .L131788
	mov edx, dword ptr [rbp - 76]
	movsxd rax, dword ptr [rbp - 80]
	xor r13d, r13d
	mov qword ptr [rbp - 56], rdx
.L131841:
	movsxd rsi, dword ptr [rcx + 68]
	mov rdi, r15
	mov rdx, rax
	mov r14, rax
	imul rsi, r13
	add rsi, qword ptr [rcx + 8]
	call r12
	mov rdx, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 64]
	mov rax, r14
	inc r13
	add r15, r14
	cmp rdx, r13
	jne .L131841
	xor r13d, r13d
.L131872:
	movsxd rsi, dword ptr [rcx + 72]
	mov rdi, r15
	mov rdx, r14
	imul rsi, r13
	add rsi, qword ptr [rcx + 16]
	call r12
	mov rcx, qword ptr [rbp - 64]
	inc r13
	add r15, r14
	cmp qword ptr [rbp - 56], r13
	jne .L131872
	jmp .L131788
	int3
	int3
	int3
	int3
	.size decode_next_video_frame, . - decode_next_video_frame
.endif
