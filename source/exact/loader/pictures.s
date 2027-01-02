// The exact code of loader/pictures.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Stops the header picture thread and frees its buffers.
.ifndef FROM_C_stop_header_picture_thread
	.section .text.stop_header_picture_thread,"ax",@progbits
	.globl stop_header_picture_thread
	.type stop_header_picture_thread,@function
stop_header_picture_thread:
	push rbp
	mov rbp, rsp
	cmp dword ptr [rip + data_36beeac], 0
	je .L25bc0
	mov dword ptr [rip + data_36beea8], 0
	xor esi, esi
	mov rdi, qword ptr [rip + data_36beea0]
	call qword ptr [rip + pthread_join_ptr]
	mov dword ptr [rip + data_36beeac], 0
.L25bc0:
	call reset_header_media_state
	mov qword ptr [rip + header_video_address], 0
	mov dword ptr [rip + is_header_thread_running], 0
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size stop_header_picture_thread, . - stop_header_picture_thread
.endif

// Thread that loads header pictures and videos and feeds their frames to the menu.
.ifndef FROM_C_run_header_picture_thread
	.section .text.run_header_picture_thread,"ax",@progbits
	.globl run_header_picture_thread
	.type run_header_picture_thread,@function
run_header_picture_thread:
	cmp dword ptr [rip + data_36beea8], 0
	je .L2afae
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 456
	mov rbx, qword ptr [rip + clock_gettime_ptr]
	mov r15, qword ptr [rip + usleep_ptr]
	movabs r14, 4835703278458516699
	lea r12, [rbp - 464]
	mov r13d, 65424
	jmp .L27e58
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L27e40:
	mov edi, 250000
.L27e45:
	vzeroupper
	call r15
	cmp dword ptr [rip + data_36beea8], 0
	je .L2af9d
.L27e58:
	mov edi, 4
	lea rsi, [rbp - 384]
	call rbx
	mov rdx, r14
	imul rax, qword ptr [rbp - 384], 1000
	mulx rcx, rcx, qword ptr [rbp - 376]
	shr rcx, 18
	add rcx, rax
	mov qword ptr [rbp - 112], rcx
	cmp rcx, qword ptr [rip + header_next_check_at]
	jae .L27eb0
	mov rsi, qword ptr [rip + header_video_address]
	test rsi, rsi
	jne .L27f82
	jmp .L27e40
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L27eb0:
	lea rax, [rcx + 250]
	mov qword ptr [rip + header_next_check_at], rax
	mov rsi, qword ptr [rip + header_box_address]
	add rsi, r13
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L27ee9
	mov rdi, rsi
	lea rsi, [rbp - 384]
	mov edx, 16
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L27f00
.L27ee9:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 384]
	mov ecx, 16
	call read_game_memory
.L27f00:
	mov ecx, dword ptr [rbp - 384]
	mov rsi, qword ptr [rbp - 376]
	xor ecx, 826429512
	or ecx, eax
	setne al
	cmp rsi, 65536
	setb cl
	or cl, al
	cmp cl, 1
	jne .L27f70
	xor esi, esi
	mov qword ptr [rbp - 376], 0
	cmp rsi, qword ptr [rip + header_video_address]
	je .L27f79
.L27f3f:
	call reset_header_media_state
	mov rsi, qword ptr [rbp - 376]
	mov qword ptr [rip + header_video_address], rsi
	mov dword ptr [rip + is_header_thread_running], 0
	test rsi, rsi
	jne .L27f82
	jmp .L27e40
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L27f70:
	cmp rsi, qword ptr [rip + header_video_address]
	jne .L27f3f
.L27f79:
	test rsi, rsi
	je .L27e40
.L27f82:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L27fa0
	mov rdi, rsi
	mov rsi, r12
	mov edx, 80
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L27fb3
	nop
.L27fa0:
	mov edi, dword ptr [rip + pid]
	mov rdx, r12
	mov ecx, 80
	call read_game_memory
.L27fb3:
	vmovd xmm0, eax
	vpinsrd xmm0, xmm0, dword ptr [rbp - 464], 1
	mov eax, dword ptr [rip + is_header_thread_running]
	vpunpcklqdq xmm0, xmm0, xmmword ptr [rbp - 460]
	vpxor xmm0, xmm0, xmmword ptr [rip + pictures_block_ab7680]
	vptest xmm0, xmm0
	je .L28040
	test eax, eax
	je .L27ff7
	mov rsi, qword ptr [rip + header_video_address]
	lea rdi, [rip + aHdrpicBlock0xL]
	xor eax, eax
	call log_printf
.L27ff7:
	call reset_header_media_state
	mov rax, qword ptr [rbp - 112]
	mov dword ptr [rip + is_header_thread_running], 0
	mov qword ptr [rip + header_video_address], 0
	mov ecx, 250
	add rax, 250
	mov qword ptr [rip + header_next_check_at], rax
.L28027:
	imul edi, ecx, 1000
	jmp .L27e45
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L28040:
	test eax, eax
	je .L280b7
.L28044:
	mov eax, dword ptr [rbp - 452]
	mov rbx, qword ptr [rbp - 112]
	cmp eax, dword ptr [rip + header_last_selection]
	je .L28063
	mov dword ptr [rip + header_last_selection], eax
	mov qword ptr [rip + header_frame_time], rbx
.L28063:
	cmp rbx, qword ptr [rip + pictures_long_36beed0]
	jb .L28131
	lea rax, [rbx + 250]
	mov qword ptr [rip + pictures_long_36beed0], rax
	inc dword ptr [rip + pictures_data_36beef8]
	mov eax, 4104
	mov rsi, qword ptr [rip + header_video_address]
	add rsi, rax
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L2811a
	mov rdi, rsi
	lea rsi, [rip + pictures_data_36beef8]
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L28131
.L280b7:
	vpxor xmm0, xmm0, xmm0
	mov eax, 4096
	vmovdqu ymmword ptr [rip + header_picture_list_state], ymm0
	vmovdqu ymmword ptr [rip + pictures_block_36bef30], ymm0
	vmovdqu ymmword ptr [rip + pictures_block_36bef10], ymm0
	mov dword ptr [rip + pictures_data_36beef4], 1
	mov rsi, qword ptr [rip + header_video_address]
	add rsi, rax
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L28456
	mov rdi, rsi
	lea rsi, [rip + header_picture_list_state]
	mov edx, 96
	mov ecx, 1
	vzeroupper
	call copy_game_memory_direct
	jmp .L28470
.L2811a:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + pictures_data_36beef8]
	mov ecx, 4
	call write_game_memory
.L28131:
	mov eax, dword ptr [rbp - 444]
	cmp eax, dword ptr [rip + header_frame_number]
	je .L28164
	mov dword ptr [rip + header_frame_number], eax
	call publish_header_picture_list
	cmp dword ptr [rip + header_animation_a], 0
	je .L28430
	cmp dword ptr [rip + header_animation_b], 0
	je .L28447
.L28164:
	sub rbx, qword ptr [rip + header_frame_time]
	cmp byte ptr [rbp - 436], 2
	mov dword ptr [rbp - 116], 0
	mov dword ptr [rbp - 92], 0
	mov qword ptr [rbp - 184], rbx
	jne .L2822d
	cmp dword ptr [rbp - 440], 3685898903
	jne .L2822d
	movzx ecx, word ptr [rbp - 432]
	test cx, cx
	je .L2822d
	movzx eax, word ptr [rbp - 430]
	test ax, ax
	je .L2822d
	xor edx, edx
	cmp byte ptr [rip + pictures_data_36c114a], 0
	sete dl
	mov dword ptr [rbp - 200], edx
	jne .L28237
	cmp cx, 3
	mov r14d, 2
	mov esi, 806
	mov r15d, eax
	mov edx, 2
	mov ebx, 1
	cmovae r14d, ecx
	and r14d, -2
	cmp cx, 805
	cmovae r14d, esi
	cmp ax, 3
	cmovb r15d, edx
	mov word ptr [rbp - 116], r14w
	and r15d, -2
	cmp ax, 217
	mov eax, 218
	cmovae r15d, eax
	xor eax, eax
	mov word ptr [rbp - 92], r15w
	cmp byte ptr [rbp - 416], 2
	je .L2824e
	jmp .L282e0
.L2822d:
	mov dword ptr [rbp - 200], 0
.L28237:
	xor r15d, r15d
	mov al, 1
	xor r14d, r14d
	xor ebx, ebx
	cmp byte ptr [rbp - 416], 2
	jne .L282e0
.L2824e:
	cmp dword ptr [rbp - 420], 3737825729
	jne .L282e0
	movzx edx, word ptr [rbp - 412]
	test dx, dx
	je .L282e0
	movzx ecx, word ptr [rbp - 410]
	test cx, cx
	je .L282e0
	xor esi, esi
	cmp byte ptr [rip + pictures_data_36c114b], 0
	sete sil
	mov dword ptr [rbp - 196], esi
	jne .L282ea
	cmp dx, 3
	mov r13d, 2
	mov eax, 806
	mov r12d, ecx
	cmovae r13d, edx
	and r13d, -2
	cmp dx, 805
	cmovae r13d, eax
	cmp cx, 3
	mov eax, 2
	cmovb r12d, eax
	mov eax, 76
	mov word ptr [rbp - 114], r13w
	and r12d, -2
	cmp cx, 75
	mov ecx, 1
	cmovae r12d, eax
	mov word ptr [rbp - 90], r12w
	jmp .L283f8
.L282e0:
	mov dword ptr [rbp - 196], 0
.L282ea:
	xor ecx, ecx
	mov r13d, 0
	mov r12d, 0
	test al, al
	je .L283f8
	movzx eax, byte ptr [rip + data_36c1149]
	or al, byte ptr [rip + header_video_flags]
	setne al
	jne .L2831f
	cmp byte ptr [rip + is_header_video_open], 0
	je .L2875b
.L2831f:
	mov r13d, 250
	mov qword ptr [rbp - 384], 0
	mov dword ptr [rbp - 96], 0
	test al, al
	je .L2834e
	lea rdx, [rbp - 96]
	lea rdi, [rbp - 384]
	mov rsi, rdx
	call publish_video_ring
.L2834e:
	mov rdi, qword ptr [rip + header_video_clock_a]
	lea rbx, [rip + close_memory_video]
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
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rip + header_video_clock_b], 0
	mov byte ptr [rip + data_36c1149], 0
	mov byte ptr [rip + is_header_video_open], 0
	lea r14, [rip + header_ring_slot_count]
	vmovdqu ymmword ptr [rip + header_video_slot_c], ymm0
	vmovdqu ymmword ptr [rip + header_video_ring_header], ymm0
	vmovdqu ymmword ptr [rip + size], ymm0
	vmovdqu ymmword ptr [rip + header_video_slot_a], ymm0
	vmovdqu ymmword ptr [rip + header_video_slot_b], ymm0
	vmovdqu ymmword ptr [rip + data_36c11e8], ymm0
	jmp .L28d3b
.L283f8:
	cmp qword ptr [rip + header_video_tsc_rate], 0
	jne .L28690
	mov rax, qword ptr [rip + sceKernelGetTscFrequency_ptr]
	mov dword ptr [rbp - 72], ecx
	test rax, rax
	je .L284c1
	call rax
	mov qword ptr [rip + header_video_tsc_rate], rax
	test rax, rax
	jne .L2867c
	jmp .L284cc
.L28430:
	mov dword ptr [rip + pictures_data_36c0f5c], 0
	cmp dword ptr [rip + header_animation_b], 0
	jne .L28164
.L28447:
	mov dword ptr [rip + pictures_data_36c103c], 0
	jmp .L28164
.L28456:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + header_picture_list_state]
	mov ecx, 96
	vzeroupper
	call write_game_memory
.L28470:
	mov ecx, 250
	test eax, eax
	jne .L28027
	mov dword ptr [rip + header_picture_list_state], 1398032464
	mov eax, 4096
	mov rsi, qword ptr [rip + header_video_address]
	add rsi, rax
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L285b7
	mov rdi, rsi
	lea rsi, [rip + header_picture_list_state]
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L285ce
.L284c1:
	mov qword ptr [rip + header_video_tsc_rate], 0
.L284cc:
	mov rax, qword ptr [rip + clock_gettime_ptr]
	mov edi, 4
	lea rsi, [rbp - 384]
	mov dword ptr [rbp - 64], ebx
	call rax
	mov rdx, qword ptr [rbp - 376]
	mov rax, qword ptr [rbp - 384]
	mov edi, 50000
	mov qword ptr [rbp - 176], rax
	shr rdx, 3
	movabs rax, 2361183241434822607
	mulx rax, rax, rax
	shr rax, 4
	mov qword ptr [rbp - 152], rax
	rdtsc
	mov ebx, edx
	mov eax, eax
	neg ebx
	mov qword ptr [rbp - 56], rax
	shl rbx, 32
	call qword ptr [rip + usleep_ptr]
	rdtsc
	sub rbx, qword ptr [rbp - 56]
	shl rdx, 32
	mov eax, eax
	mov edi, 4
	lea rsi, [rbp - 384]
	add rax, rdx
	add rbx, rax
	imul rbx, rbx, 1000000
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 376]
	movabs rcx, 2361183241434822607
	mov rax, qword ptr [rbp - 384]
	shr rdx, 3
	mulx rdx, rdx, rcx
	sub rax, qword ptr [rbp - 176]
	shr rdx, 4
	sub rdx, qword ptr [rbp - 152]
	imul rcx, rax, 1000000
	mov rax, rbx
	add rcx, rdx
	or rax, rcx
	shr rax, 32
	je .L2866c
	mov rax, rbx
	xor edx, edx
	div rcx
	jmp .L28672
.L285b7:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + header_picture_list_state]
	mov ecx, 4
	call write_game_memory
.L285ce:
	mov rsi, qword ptr [rip + header_video_address]
	mov eax, 6144
	mov rbx, qword ptr [rbp - 112]
	mov qword ptr [rbp - 384], 1145656904
	add rsi, rax
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L28610
	mov rdi, rsi
	lea rsi, [rbp - 384]
	mov edx, 8
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L28627
.L28610:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 384]
	mov ecx, 8
	call write_game_memory
.L28627:
	mov ecx, dword ptr [rbp - 444]
	mov eax, dword ptr [rbp - 452]
	mov dword ptr [rip + is_header_thread_running], 1
	lea rdi, [rip + aHdrpicBlock0xL_0]
	dec ecx
	mov dword ptr [rip + header_frame_number], ecx
	mov dword ptr [rip + header_last_selection], eax
	mov qword ptr [rip + header_frame_time], rbx
	xor eax, eax
	mov rsi, qword ptr [rip + header_video_address]
	call log_printf
	jmp .L28044
.L2866c:
	mov eax, ebx
	xor edx, edx
	div ecx
.L28672:
	mov ebx, dword ptr [rbp - 64]
	mov qword ptr [rip + header_video_tsc_rate], rax
.L2867c:
	mov rsi, rax
	lea rdi, [rip + aHdrpicTscLuHz]
	xor eax, eax
	call log_printf
	mov ecx, dword ptr [rbp - 72]
.L28690:
	movzx eax, byte ptr [rip + header_video_flags]
	cmp ebx, eax
	jne .L286d6
	vmovq xmm0, qword ptr [rip + data_36c1170]
	vmovd xmm1, r14d
	vpinsrw xmm1, xmm1, r13d, 1
	vpinsrw xmm1, xmm1, r15d, 2
	vpinsrw xmm1, xmm1, r12d, 3
	vpcmpeqw xmm0, xmm1, xmm0
	vpmovsxwd xmm0, xmm0
	vmovmskps eax, xmm0
	cmp al, 15
	jne .L286d6
	movzx eax, byte ptr [rip + data_36c1149]
	cmp ecx, eax
	je .L286f3
.L286d6:
	lea rdi, [rbp - 200]
	lea rsi, [rbp - 116]
	lea rdx, [rbp - 92]
	call publish_video_ring
	cmp dword ptr [rip + data_36c1164], 0
	je .L2875b
.L286f3:
	cmp qword ptr [rbp - 184], 3000
	mov ecx, dword ptr [rbp - 392]
	movzx edx, byte ptr [rip + is_header_video_open]
	movzx edi, byte ptr [rip + is_header_reload_active]
	mov eax, ecx
	setae r14b
	test cl, 1
	sete bl
	shr eax
	test dl, dl
	setne r8b
	test dil, dil
	lea esi, [rax + 1]
	sete r9b
	and r9b, r8b
	mov r8d, dword ptr [rip + header_ring_slot_count]
	cmp r9b, 1
	jne .L2876d
	lea edi, [rcx + 1]
	lea edx, [r8 + r8]
	cmp edi, edx
	js .L28752
	mov byte ptr [rip + is_header_reload_requested], 1
.L28752:
	xor edx, edx
	cmp esi, r8d
	je .L287b6
	jmp .L2877f
.L2875b:
	mov r13d, 250
	lea r14, [rip + header_ring_slot_count]
	jmp .L28d3b
.L2876d:
	test dl, dl
	je .L2877f
	cmp esi, r8d
	jne .L2877f
	xor edx, edx
	test dil, dil
	jne .L287c5
	jmp .L287b2
.L2877f:
	mov dword ptr [rip + header_ring_slot_count], esi
	mov edx, 1
	cmp byte ptr [rip + is_header_reload_requested], 0
	setne byte ptr [rip + is_header_reload_active]
	mov dword ptr [rip + header_ring_position], 0
	setne dil
	mov byte ptr [rip + is_header_video_open], 1
	test dil, dil
	jne .L287c5
.L287b2:
	inc ecx
	mov edi, ecx
.L287b6:
	not eax
	add eax, eax
	add eax, edi
	js .L287c5
	mov byte ptr [rip + is_header_reload_requested], 1
.L287c5:
	test edx, edx
	je .L28875
	mov rsi, qword ptr [rip + header_video_address]
	mov eax, 6184
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + data_36c11e8], ymm0
	vmovups ymmword ptr [rip + data_36c11c8], ymm0
	vmovups ymmword ptr [rip + data_36c11a8], ymm0
	vmovups ymmword ptr [rip + data_36c1188], ymm0
	add rsi, rax
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L28827
	mov rdi, rsi
	lea rsi, [rip + data_36c1188]
	mov edx, 128
	mov ecx, 1
	vzeroupper
	call copy_game_memory_direct
	jmp .L28841
.L28827:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + data_36c1188]
	mov ecx, 128
	vzeroupper
	call write_game_memory
.L28841:
	cmp byte ptr [rip + is_header_reload_active], 0
	mov edx, dword ptr [rip + header_ring_slot_count]
	movzx ecx, byte ptr [rip + is_header_reload_requested]
	lea rsi, [rip + aLoop]
	lea rax, [rip + aIntro]
	lea rdi, [rip + aHdrpicVideoSFo]
	cmove rsi, rax
	xor eax, eax
	call log_printf
.L28875:
	xor r12d, r12d
	or bl, r14b
	je .L28886
	lea r14, [rip + header_ring_slot_count]
	jmp .L288d5
.L28886:
	rdtsc
	mov rcx, qword ptr [rip + header_video_tsc_rate]
	lea r14, [rip + header_ring_slot_count]
	test rcx, rcx
	je .L288d5
	shl rdx, 32
	mov eax, eax
	or rax, rdx
	sub rax, qword ptr [rbp - 400]
	jbe .L288d5
	lea rdx, [rax + rax]
	shl rax, 5
	sub rax, rdx
	mov rdx, rax
	or rdx, rcx
	shr rdx, 32
	je .L288ce
	xor edx, edx
	div rcx
	mov r12, rax
	jmp .L288d5
.L288ce:
	xor edx, edx
	div ecx
	mov r12d, eax
.L288d5:
	mov r13, qword ptr [rip + header_next_frame_at]
	cmp r13, qword ptr [rbp - 112]
	jbe .L288eb
	sub r13d, dword ptr [rbp - 112]
	jmp .L28d3b
.L288eb:
	mov edx, dword ptr [rip + header_ring_position]
	lea eax, [rdx + 900]
	cmp r12d, eax
	jb .L28933
	cmp edx, 899
	ja .L2890d
	cmp byte ptr [rip + is_header_reload_active], 1
	jne .L28933
.L2890d:
	mov eax, r12d
	sub eax, edx
	mov edx, 2443359173
	mov rcx, rax
	imul rcx, rdx
	shr rcx, 41
	imul edx, ecx, 900
	sub edx, eax
	add edx, r12d
	mov dword ptr [rip + header_ring_position], edx
.L28933:
	mov r15d, dword ptr [rip + data_36c1164]
	lea ecx, [r15 + r12 - 2]
	cmp edx, ecx
	jbe .L289cd
.L28947:
	mov edx, dword ptr [rip + header_ring_position]
	mov r13d, 50
	cmp edx, ecx
	mov ecx, 1
	setbe al
	cmovbe r13d, ecx
	or bl, al
	jne .L28d3b
	add r15d, -2
	movabs rax, -8608480567731124087
	sub edx, r15d
	imul rdx, qword ptr [rip + header_video_tsc_rate]
	mulx rcx, rcx, rax
	shr rcx, 4
	add rcx, qword ptr [rbp - 400]
	rdtsc
	neg edx
	mov eax, eax
	shl rdx, 32
	sub rcx, rax
	add rcx, rdx
	imul rax, rcx, 1000
	mov rcx, qword ptr [rip + header_video_tsc_rate]
	mov rdx, rax
	or rdx, rcx
	shr rdx, 32
	je .L28d1a
	cqo
	idiv rcx
	mov r13, rax
	jmp .L28d21
.L289cd:
	mov qword ptr [rbp - 88], 0
	mov qword ptr [rbp - 152], r12
	mov byte ptr [rbp - 144], bl
	mov qword ptr [rbp - 104], r15
	mov dword ptr [rbp - 136], ecx
.L289ec:
	lea rbx, [rbp - 384]
	mov edi, 4
	mov qword ptr [rbp - 64], rdx
	mov rsi, rbx
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 384]
	mov rsi, qword ptr [rbp - 376]
	xor r15d, r15d
	lea ecx, [rdx - 900]
	mov qword ptr [rbp - 128], rax
	mov rax, rbx
	mov qword ptr [rbp - 168], rsi
	mov dword ptr [rbp - 80], ecx
	mov cl, 1
	jmp .L28a94
.L28a35:
	mov rax, qword ptr [r14 + 8*r15 + 16]
.L28a3a:
	lea r14, [rip + header_ring_slot_count]
	mov rsi, qword ptr [rbp - 176]
	mov rdi, rax
	movzx edx, word ptr [r14 + 2*r15 + 88]
	movzx ecx, word ptr [r14 + 2*r15 + 92]
	.byte 0x67,0xe8,0x03,0x8b,0x10,0x00
	cmp eax, 1
	jne .L28c7f
	inc dword ptr [r14 + 4*r15 + 40]
	mov r12, qword ptr [rbp - 152]
	mov rdx, qword ptr [rbp - 64]
	mov ecx, dword ptr [rbp - 72]
.L28a79:
	mov r15d, 1
	lea rax, [rbp - 380]
	test cl, 1
	mov ecx, 0
	je .L28c1c
.L28a94:
	cmp byte ptr [r15 + r14 + 48], 0
	je .L28a79
	mov qword ptr [rbp - 56], rax
	mov dword ptr [rbp - 72], ecx
	cmp edx, r12d
	jae .L28ac0
	mov qword ptr [rbp - 176], 0
	jmp .L28acc
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L28ac0:
	mov rax, qword ptr [r14 + 8*r15 + 56]
	mov qword ptr [rbp - 176], rax
.L28acc:
	movzx eax, byte ptr [rip + is_header_reload_active]
	cmp edx, 900
	mov r12d, edx
	setb cl
	test al, al
	sete bl
	xor r13d, r13d
	and bl, cl
	jne .L28b14
	test al, al
	mov r12d, edx
	mov ecx, 2443359173
	mov r13d, 1
	cmove r12d, dword ptr [rbp - 80]
	mov rax, r12
	imul rax, rcx
	shr rax, 41
	imul eax, eax, 900
	sub r12d, eax
.L28b14:
	lea r14, [rip + header_ring_slot_count]
	mov rax, qword ptr [r14 + 8*r15 + 16]
	test rax, rax
	je .L28b40
	cmp dword ptr [r14 + 4*r15 + 32], r13d
	jne .L28b40
	mov ecx, dword ptr [r14 + 4*r15 + 40]
	cmp ecx, r12d
	jbe .L28bd4
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L28b40:
	mov rdi, rax
	.byte 0x67,0xe8,0xf7,0x86,0x10,0x00
	test byte ptr [rbp - 72], 1
	lea rax, [rip + pictures_data_22bda40]
	lea rcx, [rip + pictures_data_230912c]
	lea rdi, [rip + pictures_data_21c9a50]
	lea rsi, [rip + pictures_data_2217c85]
	mov qword ptr [r14 + 8*r15 + 16], 0
	cmovne rax, qword ptr [rip + pictures_pointer_a72a30]
	cmovne rcx, qword ptr [rip + pictures_pointer_a72a38]
	cmovne rdi, qword ptr [rip + pictures_pointer_a72a40]
	cmovne rsi, qword ptr [rip + pictures_pointer_a72a48]
	test bl, bl
	cmove rdi, rax
	cmove rsi, rcx
	sub rsi, rdi
	je .L28c7f
	lea rdx, [rbp - 384]
	lea rcx, [rbp - 96]
	.byte 0x67,0xe8,0x0a,0x87,0x10,0x00
	mov qword ptr [r14 + 8*r15 + 16], rax
	test rax, rax
	je .L28c7f
	xor ecx, ecx
	mov dword ptr [r14 + 4*r15 + 32], r13d
	mov dword ptr [r14 + 4*r15 + 40], 0
.L28bd4:
	cmp ecx, r12d
	jae .L28a3a
	lea r14, [rip + header_ring_slot_count]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L28bf0:
	mov rdi, qword ptr [r14 + 8*r15 + 16]
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	.byte 0x67,0xe8,0x5f,0x89,0x10,0x00
	cmp eax, 1
	jne .L28c7f
	mov eax, dword ptr [r14 + 4*r15 + 40]
	inc eax
	mov dword ptr [r14 + 4*r15 + 40], eax
	cmp eax, r12d
	jb .L28bf0
	jmp .L28a35
.L28c1c:
	inc dword ptr [rip + header_ring_position]
	mov edi, 4
	lea rsi, [rbp - 384]
	call qword ptr [rip + clock_gettime_ptr]
	mov rsi, qword ptr [rbp - 64]
	cmp esi, r12d
	jae .L2aa34
	inc dword ptr [rip + pictures_data_36c1214]
	mov ecx, dword ptr [rbp - 136]
	movzx ebx, byte ptr [rbp - 144]
	mov r15, qword ptr [rbp - 104]
	mov edx, dword ptr [rip + header_ring_position]
	cmp edx, ecx
	ja .L28947
	mov rax, qword ptr [rbp - 88]
	cmp eax, 59
	lea eax, [rax + 1]
	mov qword ptr [rbp - 88], rax
	jb .L289ec
	jmp .L28947
.L28c7f:
	mov rax, qword ptr [rbp - 64]
	cmp eax, dword ptr [rbp - 152]
	vmovq xmm0, qword ptr [rip + header_video_flags]
	lea rdx, [rip + aDecode]
	lea rax, [rip + aDecodeCatching]
	lea rsi, [rip + aFooter]
	lea rdi, [rip + aHdrpicSVideoFa]
	cmovb rdx, rax
	test byte ptr [rbp - 72], 1
	lea rax, [rip + aHeader]
	vpmovzxbd xmm0, xmm0
	vmovq qword ptr [rbp - 384], xmm0
	cmovne rsi, rax
	xor eax, eax
	call log_printf
	mov byte ptr [r15 + r14 + 50], 1
	mov rax, qword ptr [rbp - 56]
	mov rdi, qword ptr [r14 + 8*r15 + 16]
	mov dword ptr [rax], 0
	.byte 0x67,0xe8,0x51,0x85,0x10,0x00
	lea rdi, [rbp - 384]
	lea rsi, [rip + data_36c1170]
	lea rdx, [rip + data_36c1174]
	mov qword ptr [r14 + 8*r15 + 16], 0
	call publish_video_ring
	mov r13d, 5
	jmp .L28d3b
.L28d1a:
	xor edx, edx
	div ecx
	mov r13d, eax
.L28d21:
	cmp r13, 2
	mov eax, 1
	cmovl r13, rax
	mov eax, 50
	cmp r13, 50
	cmovge r13, rax
.L28d3b:
	mov ecx, dword ptr [rip + header_animation_b]
	test ecx, ecx
	je .L28d86
	mov rax, qword ptr [rip + header_video_info_b]
	test rax, rax
	je .L28d86
	cmp dword ptr [rax + 40], 2
	jl .L28d86
	cmp dword ptr [rip + header_animation_a], ecx
	jne .L28d86
	mov rcx, qword ptr [rip + header_video_info_a]
	test rcx, rcx
	je .L28d86
	cmp dword ptr [rcx + 40], 2
	jl .L28d86
	mov edx, dword ptr [rcx + 32]
	cmp edx, dword ptr [rax + 32]
	jne .L28d86
	mov eax, dword ptr [rax + 36]
	cmp dword ptr [rcx + 36], eax
	mov eax, 0
	je .L28d8c
.L28d86:
	mov eax, dword ptr [rip + pictures_int_36beeb4]
.L28d8c:
	mov rdx, qword ptr [rbp - 112]
	mov rcx, r13
	xor r13d, r13d
	mov bl, 1
	mov dword ptr [rbp - 152], eax
	add rdx, 250
	mov qword ptr [rbp - 488], rdx
	jmp .L28dca
	.byte 0x66,0x90
.L28db0:
	mov eax, dword ptr [rbp - 152]
.L28db6:
	mov r13d, 1
	test bl, 1
	mov ebx, 0
	je .L2a912
.L28dca:
	add r13d, eax
	and r13d, 1
	cmp byte ptr [r13 + r14 + 48], 0
	jne .L28db6
	cmp qword ptr [rbp - 184], 3000
	mov rax, qword ptr [rip + header_next_frame_at]
	mov qword ptr [rbp - 72], rcx
	lea rdx, [rip + data_36beea0]
	mov dword ptr [rbp - 64], ebx
	mov qword ptr [rbp - 176], rax
	lea rax, [r13 + 4*r13]
	setb r8b
	cmp dword ptr [rbp - 448], 0
	setne r10b
	imul rcx, r13, 224
	lea rdi, [rcx + rdx + 8376]
	lea rcx, [rbp - 440]
	cmp byte ptr [rcx + 4*rax + 4], 2
	jne .L28f80
	lea r9, [rcx + 4*rax]
	mov ebx, dword ptr [r9]
	cmp ebx, 609500599
	jne .L28e69
	mov eax, dword ptr [rip + data_3555300]
	cmp eax, dword ptr [rdi + 220]
	je .L28e59
	mov dword ptr [rdi + 4], 0
.L28e59:
	cmp byte ptr [r9 + 4], 2
	jne .L28f80
	mov ebx, dword ptr [r9]
	jmp .L28e81
.L28e69:
	cmp word ptr [r9 + 8], 0
	je .L28f80
	cmp word ptr [r9 + 10], 0
	je .L28f80
.L28e81:
	mov qword ptr [rbp - 56], rdi
	cmp ebx, dword ptr [rdi + 4]
	je .L28f38
	mov dword ptr [rdi + 4], ebx
	test ebx, ebx
	je .L290f6
	lea rax, [rip + pictures_data_b02a50]
	cmp ebx, dword ptr [rax + 4*r13]
	je .L28ef0
	cmp ebx, dword ptr [rax + 4*r13 + 8]
	je .L28ef0
	cmp ebx, dword ptr [rax + 4*r13 + 16]
	je .L28ef0
	cmp ebx, dword ptr [rax + 4*r13 + 24]
	je .L28ef0
	cmp ebx, dword ptr [rax + 4*r13 + 32]
	je .L28ef0
	cmp ebx, dword ptr [rax + 4*r13 + 40]
	je .L28ef0
	cmp ebx, dword ptr [rax + 4*r13 + 48]
	je .L28ef0
	cmp ebx, dword ptr [rax + 4*r13 + 56]
	je .L28ef0
	cmp ebx, dword ptr [rax + 4*r13 + 64]
	je .L28ef0
	cmp ebx, dword ptr [rax + 4*r13 + 72]
	je .L28ef0
	cmp ebx, dword ptr [rax + 4*r13 + 80]
	jne .L2a568
.L28ef0:
	mov dword ptr [rbp - 80], ebx
	mov r15d, r8d
	mov r12, r9
	mov ebx, r10d
	vzeroupper
	call close_gif_animation
	mov rdi, qword ptr [rbp - 56]
	mov eax, dword ptr [rbp - 80]
	movabs rcx, 4294967296
	mov r10d, ebx
	mov r9, r12
	mov r8d, r15d
	lea r14, [rip + header_ring_slot_count]
	mov dword ptr [rdi], eax
	mov dword ptr [rdi + 160], 1
	mov qword ptr [rdi + 204], rcx
.L28f38:
	mov eax, dword ptr [rdi]
	mov r15d, 250
	test eax, eax
	je .L2901e
	mov rcx, qword ptr [rdi + 96]
	test rcx, rcx
	je .L29050
	cmp dword ptr [rcx + 40], 2
	setge cl
	mov dword ptr [rbp - 80], ecx
	cmp eax, 609500599
	jne .L29062
.L28f6a:
	mov r14d, dword ptr [rdi + 88]
	mov ebx, dword ptr [rdi + 92]
	jmp .L291ac
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L28f80:
	cmp dword ptr [rdi], 0
	jne .L28fa0
	cmp dword ptr [rdi + 4], 0
	jne .L28fa0
	cmp dword ptr [rdi + 184], 0
	je .L29018
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L28fa0:
	mov rbx, rdi
	vzeroupper
	call close_gif_animation
	lea eax, [r13 + 8*r13]
	mov dword ptr [rbx + 4], 0
	mov qword ptr [rbx + 184], 0
	mov dword ptr [rbx + 192], 0
	lea rdx, [rbx + 184]
	lea eax, [rax + 2*rax]
	mov rcx, qword ptr [rip + header_video_address]
	add eax, r13d
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rsi, [rax + rcx + 4120]
	je .L29008
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L29018
.L29008:
	mov edi, dword ptr [rip + pid]
	mov ecx, 28
	call write_game_memory
.L29018:
	mov r15d, 250
.L2901e:
	mov rcx, qword ptr [rbp - 72]
	mov ebx, dword ptr [rbp - 64]
.L29025:
	mov rax, qword ptr [rbp - 176]
	cmp r15d, ecx
	cmovl ecx, r15d
	cmp qword ptr [rip + header_next_frame_at], rax
	je .L28db0
	xor r13d, 1
	mov dword ptr [rip + pictures_int_36beeb4], r13d
	jmp .L28db0
.L29050:
	mov dword ptr [rbp - 80], 0
	cmp eax, 609500599
	je .L28f6a
.L29062:
	mov eax, dword ptr [r9 + 8]
	mov edx, 2048
	cmp ax, 2048
	cmovae eax, edx
	movzx ecx, ax
	movzx eax, word ptr [r9 + 10]
	cmp ax, 2048
	cmovae eax, edx
	lea edx, [rcx + 1]
	movzx esi, ax
	shr edx
	lea eax, [rsi + 1]
	shr eax
	cmp byte ptr [rbp - 80], 0
	cmove edx, ecx
	cmove eax, esi
	xor ecx, ecx
	test r13d, r13d
	mov esi, edx
	sete cl
	imul esi, eax
	shl ecx, 19
	or rcx, 327680
	shl esi, 2
	cmp rcx, rsi
	jae .L29199
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L290c0:
	lea r14d, [8*rdx]
	lea ebx, [8*rax]
	sub r14d, edx
	sub ebx, eax
	shr r14d, 3
	shr ebx, 3
	lea esi, [4*r14]
	mov eax, ebx
	mov edx, r14d
	imul rsi, rbx
	cmp rsi, rcx
	ja .L290c0
	jmp .L2919e
.L290f6:
	mov dword ptr [rbp - 96], 4
	mov qword ptr [rbp - 80], 0
.L29105:
	movsxd rax, dword ptr [rip + header_picture_count]
	test rax, rax
	jle .L29134
	lea rdx, [rip + pictures_data_36bef8c]
	xor ecx, ecx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L29120:
	cmp dword ptr [rdx], ebx
	je .L29378
	inc rcx
	add rdx, 64
	cmp rax, rcx
	jne .L29120
.L29134:
	mov r12d, ebx
	mov r14d, r8d
	mov r15, r9
	mov ebx, r10d
	vzeroupper
	call publish_header_picture_list
	mov rdi, qword ptr [rbp - 56]
	movsxd rax, dword ptr [rip + header_picture_count]
	mov r10d, ebx
	mov ebx, r12d
	test rax, rax
	jle .L29445
	mov r9, r15
	mov r8d, r14d
	lea rdx, [rip + pictures_data_36bef8c]
	xor ecx, ecx
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L29180:
	cmp dword ptr [rdx], ebx
	je .L29378
	inc rcx
	add rdx, 64
	cmp rax, rcx
	jne .L29180
	jmp .L29445
.L29199:
	mov r14d, edx
	mov ebx, eax
.L2919e:
	cmp r14d, 1
	adc r14d, 0
	cmp ebx, 1
	adc ebx, 0
.L291ac:
	movzx eax, word ptr [rdi + 200]
	cmp r14d, eax
	jne .L291e4
	movzx eax, word ptr [rdi + 202]
	cmp ebx, eax
	jne .L291e4
	movzx eax, byte ptr [r9 + 5]
	cmp al, byte ptr [rdi + 109]
	jne .L291e4
	movzx eax, byte ptr [r9 + 6]
	cmp al, byte ptr [rdi + 110]
	jne .L291e4
	test al, al
	je .L291ee
	mov eax, dword ptr [r9 + 12]
	cmp eax, dword ptr [rdi + 116]
	je .L291ee
.L291e4:
	mov dword ptr [rdi + 160], 1
.L291ee:
	mov qword ptr [rbp - 144], r9
	mov eax, dword ptr [r9 + 16]
	cmp eax, dword ptr [rdi + 196]
	je .L29217
	mov rax, qword ptr [rbp - 112]
	sub rax, qword ptr [rdi + 176]
	xor r15d, r15d
	cmp rax, 1001
	jb .L29229
.L29217:
	xor r15d, r15d
	mov rax, qword ptr [rbp - 112]
	cmp rax, qword ptr [rip + header_next_frame_at]
	setae r15b
.L29229:
	and r8b, r10b
	mov edi, 4
	lea rsi, [rbp - 384]
	mov r12d, r8d
	vzeroupper
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 376]
	mov rax, qword ptr [rbp - 384]
	movabs rcx, 2361183241434822607
	shr rdx, 3
	mov qword ptr [rbp - 168], rax
	mulx rax, rax, rcx
	mov qword ptr [rbp - 128], rax
	test r13d, r13d
	je .L2935d
	mov r10, qword ptr [rbp - 56]
	mov edi, r12d
	mov edx, dword ptr [r10]
	test edx, edx
	je .L2936e
	mov rcx, qword ptr [r10 + 96]
	mov esi, r15d
	test rcx, rcx
	je .L294b4
	cmp dword ptr [rcx + 40], 2
	mov r15d, 250
	jl .L294b0
	mov eax, 0
	cmp dword ptr [rip + header_animation_a], edx
	jne .L294bc
	mov rax, qword ptr [rip + header_video_info_a]
	test rax, rax
	je .L294b0
	cmp dword ptr [rax + 40], 2
	jl .L294b0
	mov edx, dword ptr [rax + 32]
	cmp edx, dword ptr [rcx + 32]
	jne .L294b0
	mov eax, dword ptr [rax + 36]
	cmp eax, dword ptr [rcx + 36]
	mov eax, 0
	lea rdx, [rip + header_animation_a]
	sete cl
	cmove rax, rdx
	and cl, dil
	cmp cl, 1
	jne .L294bc
	mov eax, dword ptr [rip + pictures_data_36c102c]
	cmp eax, dword ptr [r10 + 216]
	je .L294eb
	mov rax, qword ptr [rbp - 144]
	mov dword ptr [r10 + 160], 1
	mov esi, 1
	mov eax, dword ptr [rax + 16]
	cmp eax, dword ptr [r10 + 196]
	je .L294eb
	mov rax, qword ptr [rbp - 112]
	sub rax, qword ptr [r10 + 176]
	xor esi, esi
	cmp rax, 1001
	setae sil
	jmp .L294eb
.L2935d:
	mov r10, qword ptr [rbp - 56]
	xor eax, eax
	mov edi, r12d
	mov esi, r15d
	jmp .L294b6
.L2936e:
	xor eax, eax
	mov esi, r15d
	jmp .L294b6
.L29378:
	cmp eax, ecx
	jle .L29445
	movsxd rax, ecx
	lea rcx, [rip + data_36beea0]
	xor r14d, r14d
	xor r12d, r12d
	shl rax, 6
	lea r15, [rax + rcx + 176]
	lea rcx, [rip + aDataLeonidaIma_0]
.L293a3:
	mov byte ptr [rbp - 41], r8b
	mov esi, 160
	lea rdi, [rbp - 384]
	lea rdx, [rip + aSS]
	mov r8, r15
	xor eax, eax
	mov byte ptr [rbp - 136], r10b
	mov qword ptr [rbp - 144], r9
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov rdi, qword ptr [rbp - 56]
	cmp dword ptr [rdi + 184], 2
	lea rax, [rdi + 184]
	mov qword ptr [rbp - 88], rax
	je .L29d81
	lea eax, [r13 + 8*r13]
	mov qword ptr [rdi + 184], 1
	mov dword ptr [rdi + 192], ebx
	lea eax, [rax + 2*rax]
	mov rcx, qword ptr [rip + header_video_address]
	add eax, r13d
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rsi, [rax + rcx + 4120]
	je .L29d69
	mov rdi, rsi
	mov rsi, qword ptr [rbp - 88]
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L29d7d
.L29445:
	mov r14, rdi
	vzeroupper
	call close_gif_animation
	movabs rax, 4294967299
	lea rdx, [r14 + 184]
	mov qword ptr [r14 + 184], rax
	lea eax, [r13 + 8*r13]
	mov dword ptr [r14 + 192], ebx
	lea eax, [rax + 2*rax]
	mov rcx, qword ptr [rip + header_video_address]
	add eax, r13d
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rsi, [rax + rcx + 4120]
	je .L29893
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L298a3
.L294b0:
	xor eax, eax
	jmp .L294bc
.L294b4:
	xor eax, eax
.L294b6:
	mov r15d, 250
.L294bc:
	test rax, rax
	mov ecx, edi
	sete al
	and al, byte ptr [rbp - 80]
	test esi, esi
	setne sil
	and cl, sil
	and cl, al
	cmp cl, 1
	jne .L29599
	mov sil, 1
	mov rax, qword ptr [rbp - 112]
	cmp rax, qword ptr [r10 + 168]
	jae .L294f3
.L294eb:
	mov dil, 1
	jmp .L29599
.L294f3:
	xor r15d, r15d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L29500:
	mov rdi, qword ptr [r10 + 96]
	lea rsi, [rbp - 384]
	mov dword ptr [rbp - 384], 0
	mov r12, r10
	call gif_decode_next_frame
	cmp eax, -4
	je .L2971b
	xor ecx, ecx
	cmp eax, 1
	mov eax, dword ptr [rbp - 384]
	mov rsi, qword ptr [rbp - 112]
	mov r10, r12
	sete cl
	or dword ptr [r12 + 160], ecx
	add dword ptr [r12 + 212], ecx
	mov ecx, 33
	mov rdi, qword ptr [r12 + 168]
	cmp eax, 34
	cmovl eax, ecx
	lea rdx, [rdi + 250]
	cmp rdx, rsi
	cmovb rdi, rsi
	add rdi, rax
	mov qword ptr [r12 + 168], rdi
	cmp rsi, rdi
	jb .L2958d
	lea eax, [r15 + 1]
	cmp r15d, 3
	mov r15d, eax
	jb .L29500
.L2958d:
	mov dil, 1
	mov r15d, 250
	mov sil, 1
.L29599:
	mov eax, dword ptr [r10 + 160]
	test eax, eax
	je .L2a173
	test sil, sil
	je .L2a173
	movsxd rax, r14d
	movsxd r12, ebx
	mov byte ptr [rbp - 41], dil
	imul r12, rax
	shl r12, 2
	mov qword ptr [rbp - 88], r12
	cmp r12, qword ptr [r10 + 152]
	jbe .L29697
	mov rdi, qword ptr [r10 + 128]
	mov r15, qword ptr [rip + free_ptr]
	call r15
	mov rax, qword ptr [rbp - 56]
	mov rdi, qword ptr [rax + 136]
	call r15
	mov r15, qword ptr [rip + malloc_ptr]
	mov rdi, r12
	call r15
	mov rdx, qword ptr [rbp - 56]
	mov rcx, r15
	mov r15, rax
	mov rdi, r12
	mov qword ptr [rdx + 128], r15
	call rcx
	mov r10, qword ptr [rbp - 56]
	test r15, r15
	sete cl
	test rax, rax
	sete dl
	or dl, cl
	mov qword ptr [r10 + 136], rax
	mov eax, 0
	cmove rax, r12
	mov qword ptr [r10 + 152], rax
	mov qword ptr [r10 + 144], 0
	mov r12d, dword ptr [r10]
	je .L297a1
	mov rdi, r10
	mov rbx, r10
	call close_gif_animation
	movabs rax, 25769803779
	lea rdx, [rbx + 184]
	mov r15d, 250
	mov qword ptr [rbx + 184], rax
	lea eax, [r13 + 8*r13]
	mov dword ptr [rbx + 192], r12d
	lea eax, [rax + 2*rax]
	mov rcx, qword ptr [rip + header_video_address]
	jmp .L29c2e
.L29697:
	mov r12d, dword ptr [r10]
	test r13d, r13d
	je .L297b0
.L296a3:
	mov rcx, qword ptr [r10 + 96]
	test r12d, r12d
	je .L298d4
	test rcx, rcx
	je .L2978a
	cmp dword ptr [rcx + 40], 2
	jl .L2978a
	cmp dword ptr [rip + header_animation_a], r12d
	jne .L2978a
	mov rax, qword ptr [rip + header_video_info_a]
	test rax, rax
	je .L2978a
	cmp dword ptr [rax + 40], 2
	jl .L2978a
	mov edx, dword ptr [rax + 32]
	cmp edx, dword ptr [rcx + 32]
	jne .L2978a
	mov edx, dword ptr [rax + 36]
	cmp edx, dword ptr [rcx + 36]
	jne .L2978a
	mov edx, dword ptr [rip + pictures_data_36c102c]
	mov rdi, qword ptr [rax + 1080]
	mov dword ptr [r10 + 216], edx
	jmp .L297d2
.L2971b:
	mov ebx, dword ptr [r12]
	mov rdi, r12
	call close_gif_animation
	movabs rax, 25769803779
	lea rdx, [r12 + 184]
	mov qword ptr [r12 + 184], rax
	lea eax, [r13 + 8*r13]
	mov dword ptr [r12 + 192], ebx
	lea eax, [rax + 2*rax]
	mov rcx, qword ptr [rip + header_video_address]
	add eax, r13d
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rsi, [rax + rcx + 4120]
	je .L29bc8
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L29bd8
.L2978a:
	lea rax, [r10 + 80]
	lea rdx, [rcx + 1080]
	test rcx, rcx
	cmove rdx, rax
	mov rdi, qword ptr [rdx]
	jmp .L297d2
.L297a1:
	mov r15d, 250
	test r13d, r13d
	jne .L296a3
.L297b0:
	mov rcx, qword ptr [r10 + 96]
	lea rax, [r10 + 80]
	lea rdx, [rcx + 1080]
	test rcx, rcx
	cmove rdx, rax
	mov rdi, qword ptr [rdx]
	test r12d, r12d
	je .L298e9
.L297d2:
	xor esi, esi
	lea rax, [rip + pictures_data_b02a50]
	cmp r12d, dword ptr [rax + 4*r13]
	je .L2985d
	mov esi, 1
	cmp r12d, dword ptr [rax + 4*r13 + 8]
	je .L2985d
	mov esi, 2
	cmp r12d, dword ptr [rax + 4*r13 + 16]
	je .L2985d
	mov esi, 3
	cmp r12d, dword ptr [rax + 4*r13 + 24]
	je .L2985d
	mov esi, 4
	cmp r12d, dword ptr [rax + 4*r13 + 32]
	je .L2985d
	mov esi, 5
	cmp r12d, dword ptr [rax + 4*r13 + 40]
	je .L2985d
	mov esi, 6
	cmp r12d, dword ptr [rax + 4*r13 + 48]
	je .L2985d
	mov esi, 7
	cmp r12d, dword ptr [rax + 4*r13 + 56]
	je .L2985d
	mov esi, 8
	cmp r12d, dword ptr [rax + 4*r13 + 64]
	je .L2985d
	mov esi, 9
	cmp r12d, dword ptr [rax + 4*r13 + 72]
	je .L2985d
	mov esi, 10
	cmp r12d, dword ptr [rax + 4*r13 + 80]
	jne .L2a5fc
.L2985d:
	mov edi, r13d
	mov edx, r14d
	mov ecx, ebx
	call load_header_picture
	mov r10, qword ptr [rbp - 56]
	test rax, rax
	je .L29b14
.L29877:
	mov rdi, qword ptr [r10 + 128]
	mov rdx, qword ptr [rbp - 88]
	mov rsi, rax
	mov r12, r10
	call qword ptr [rip + memcpy_ptr]
	jmp .L29948
.L29893:
	mov edi, dword ptr [rip + pid]
	mov ecx, 28
	call write_game_memory
.L298a3:
	test r13d, r13d
	lea rsi, [rip + aFooter]
	lea rax, [rip + aHeader]
	lea rdi, [rip + aHdrpicSPicture]
	mov edx, ebx
	lea r14, [rip + header_ring_slot_count]
	cmove rsi, rax
	xor eax, eax
	call log_printf
	jmp .L29018
.L298d4:
	lea rax, [r10 + 80]
	lea rdx, [rcx + 1080]
	test rcx, rcx
	cmove rdx, rax
	mov rdi, qword ptr [rdx]
.L298e9:
	lea r8, [rcx + 36]
	lea r9, [r10 + 92]
	test rcx, rcx
	lea rax, [rcx + 32]
	lea rdx, [r10 + 88]
	mov rcx, qword ptr [r10 + 128]
	mov r12, r10
	cmovne r9, r8
	mov r8, qword ptr [rbp - 144]
	cmove rax, rdx
	mov esi, dword ptr [rax]
	mov edx, dword ptr [r9]
	movzx eax, byte ptr [r8 + 5]
	movzx r10d, byte ptr [r8 + 6]
	mov r11d, dword ptr [r8 + 12]
	sub rsp, 8
	mov r8d, r14d
	mov r9d, ebx
	push r11
	push r10
	push rax
	call resize_picture
	add rsp, 32
	test eax, eax
	je .L29bf1
.L29948:
	or byte ptr [r12 + 196], 1
	lea eax, [r13 + 8*r13]
	lea rcx, [r12 + 184]
	mov rsi, qword ptr [rip + header_video_address]
	lea r12d, [rax + 2*rax]
	mov qword ptr [rbp - 216], rcx
	add r12d, r13d
	lea rax, [r12 + 4120]
	mov qword ptr [rbp - 472], rax
	add rsi, rax
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L299a5
	mov rdi, rsi
	mov rsi, rcx
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L299b8
.L299a5:
	mov edi, dword ptr [rip + pid]
	mov rdx, rcx
	mov ecx, 28
	call write_game_memory
.L299b8:
	mov rcx, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 88]
	test eax, eax
	je .L299d3
	mov ebx, dword ptr [rbp - 64]
	lea r14, [rip + header_ring_slot_count]
	jmp .L29025
.L299d3:
	mov rcx, qword ptr [rip + header_video_address]
	mov r8, qword ptr [rbp - 56]
	test r13d, r13d
	mov qword ptr [rbp - 208], r12
	lea rdx, [rcx + 868352]
	lea rax, [rcx + 16384]
	mov qword ptr [rbp - 104], rcx
	cmove rdx, rax
	mov qword ptr [rbp - 480], rdx
	test r9, r9
	je .L29b46
	xor r10d, r10d
	xor r15d, r15d
	jmp .L29a33
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L29a20:
	mov r8, qword ptr [rbp - 56]
	test cl, cl
	cmovne r10, r15
	cmp r15, r9
	jae .L29b46
.L29a33:
	mov rax, qword ptr [rbp - 104]
	mov r12, r9
	mov ecx, 4096
	sub r12, r15
	add eax, r15d
	and eax, 4095
	sub rcx, rax
	cmp rcx, r12
	cmovb r12, rcx
	cmp qword ptr [r8 + 144], r9
	jne .L29aa0
	mov rdi, qword ptr [r8 + 128]
	mov rsi, qword ptr [r8 + 136]
	mov rdx, r12
	mov qword ptr [rbp - 136], r10
	add rdi, r15
	add rsi, r15
	call qword ptr [rip + memcmp_ptr]
	mov r10, qword ptr [rbp - 136]
	mov r9, qword ptr [rbp - 88]
	add r12, r15
	test eax, eax
	mov rdx, r15
	sete cl
	cmovne rdx, r12
	mov r15, r12
	jmp .L29aa8
.L29aa0:
	add r15, r12
	xor ecx, ecx
	mov rdx, r15
.L29aa8:
	cmp r15, r9
	sete al
	or al, cl
	cmp al, 1
	jne .L29a20
	cmp rdx, r10
	jbe .L29a20
	mov rax, qword ptr [rbp - 480]
	sub edx, r10d
	mov r12, r10
	mov dword ptr [rbp - 136], ecx
	lea rdi, [rax + r10]
	mov rax, qword ptr [rbp - 56]
	mov rsi, qword ptr [rax + 128]
	add rsi, r10
	call write_picture_memory
	mov ecx, dword ptr [rbp - 136]
	mov r9, qword ptr [rbp - 88]
	mov r10, r12
	test eax, eax
	je .L29a20
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rax + 144], 0
	jmp .L29bd8
.L29b14:
	mov ebx, dword ptr [r10]
	mov rdi, r10
	mov r14, r10
	call close_gif_animation
	movabs rax, 17179869187
	lea rdx, [r14 + 184]
	mov qword ptr [r14 + 184], rax
	mov dword ptr [r14 + 192], ebx
	jmp .L29c1f
.L29b46:
	mov rsi, qword ptr [r8 + 128]
	mov rdi, qword ptr [r8 + 136]
	mov rdx, r9
	mov r15, r8
	mov r12, r9
	call qword ptr [rip + memcpy_ptr]
	mov qword ptr [r15 + 144], r12
	mov qword ptr [r15 + 184], 2
	mov rsi, qword ptr [rbp - 472]
	mov eax, dword ptr [r15]
	mov dword ptr [r15 + 192], eax
	mov word ptr [r15 + 200], r14w
	mov word ptr [r15 + 202], bx
	add rsi, qword ptr [rip + header_video_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L29c7f
	mov rdi, rsi
	mov rsi, qword ptr [rbp - 216]
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L29c96
.L29bc8:
	mov edi, dword ptr [rip + pid]
	mov ecx, 28
	call write_game_memory
.L29bd8:
	mov rcx, qword ptr [rbp - 72]
	mov ebx, dword ptr [rbp - 64]
	lea r14, [rip + header_ring_slot_count]
	mov r15d, 250
	jmp .L29025
.L29bf1:
	mov ebx, dword ptr [r12]
	mov rdi, r12
	call close_gif_animation
	lea rdx, [r12 + 184]
	movabs rax, 25769803779
	mov qword ptr [r12 + 184], rax
	mov dword ptr [r12 + 192], ebx
.L29c1f:
	lea eax, [r13 + 8*r13]
	mov rcx, qword ptr [rip + header_video_address]
	lea eax, [rax + 2*rax]
.L29c2e:
	add eax, r13d
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rsi, [rax + rcx + 4120]
	je .L29c63
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct
	lea r14, [rip + header_ring_slot_count]
	jmp .L2901e
.L29c63:
	mov edi, dword ptr [rip + pid]
	mov ecx, 28
	call write_game_memory
	lea r14, [rip + header_ring_slot_count]
	jmp .L2901e
.L29c7f:
	mov edi, dword ptr [rip + pid]
	mov rdx, qword ptr [rbp - 216]
	mov ecx, 28
	call write_game_memory
.L29c96:
	lea r14, [rip + header_ring_slot_count]
	mov ebx, dword ptr [rbp - 64]
	mov r15d, 250
	mov r12, qword ptr [rbp - 208]
	mov rcx, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 56]
	test eax, eax
	mov rax, qword ptr [rbp - 144]
	jne .L29025
	vmovdqu xmm0, xmmword ptr [rax]
	inc dword ptr [rdx + 196]
	mov eax, dword ptr [rax + 16]
	lea rcx, [rdx + 196]
	mov edi, 4
	lea rsi, [rbp - 384]
	mov rbx, rdx
	mov qword ptr [rbp - 88], rcx
	mov dword ptr [rdx + 120], eax
	vmovdqu xmmword ptr [rdx + 104], xmm0
	mov dword ptr [rdx + 160], 0
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 384], 1000
	mulx rcx, rcx, qword ptr [rbp - 376]
	shr rcx, 18
	add rcx, rax
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov qword ptr [rbx + 176], rcx
	mov ecx, r12d
	mov rax, qword ptr [rip + header_video_address]
	lea rsi, [rcx + rax + 4132]
	je .L29fc4
	mov rdi, rsi
	mov rsi, qword ptr [rbp - 88]
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L29fd8
.L29d69:
	mov edi, dword ptr [rip + pid]
	mov rdx, qword ptr [rbp - 88]
	mov ecx, 28
	call write_game_memory
.L29d7d:
	mov rdi, qword ptr [rbp - 56]
.L29d81:
	mov qword ptr [rbp - 104], r15
	test r14b, r14b
	je .L29da2
	cmp r12, 16777216
	jle .L29df1
	mov qword ptr [rbp - 80], r12
	mov r12d, 3
	jmp .L2a3ba
.L29da2:
	lea rdi, [rbp - 384]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L29f62
	mov r15, qword ptr [rip + fseek_ptr]
	mov rdi, rax
	xor esi, esi
	mov edx, 2
	mov r14, rax
	call r15
	mov r12d, 4
	test eax, eax
	je .L29f75
	mov qword ptr [rbp - 80], -1
	jmp .L2a3ad
.L29df1:
	test r12, r12
	jle .L29fb5
	mov rdi, r12
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L2a1e8
	mov rsi, qword ptr [rbp - 80]
	mov rdi, rax
	mov rdx, r12
	mov r14, rax
	call qword ptr [rip + memcpy_ptr]
.L29e1f:
	mov rdi, qword ptr [rbp - 56]
	call close_gif_animation
	mov dword ptr [rbp - 116], 0
	mov dword ptr [rbp - 92], 0
	mov dword ptr [rbp - 156], 0
	cmp r12, 6
	jb .L29e53
	cmp dword ptr [r14], 944130375
	je .L2a2c7
.L29e53:
	mov rdi, r14
	mov rsi, r12
	lea rdx, [rbp - 92]
	lea rcx, [rbp - 156]
	lea r8, [rbp - 96]
	call decode_picture_file
	mov rdi, r14
	mov r14, qword ptr [rbp - 56]
	mov r12, rax
	mov qword ptr [r14 + 80], rax
	call qword ptr [rip + free_ptr]
	test r12, r12
	je .L2a254
	mov r15d, dword ptr [rbp - 92]
	mov r12d, dword ptr [rbp - 156]
	mov eax, 1
	mov dword ptr [r14 + 88], r15d
	mov dword ptr [r14 + 92], r12d
.L29ea2:
	mov rcx, qword ptr [rbp - 104]
	mov dword ptr [r14], ebx
	lea rbx, [r14 + 8]
	mov dword ptr [r14 + 160], 1
	mov word ptr [r14 + 204], r15w
	mov word ptr [r14 + 206], r12w
	mov dword ptr [r14 + 208], eax
	mov r14, rax
	mov esi, 60
	lea rdx, [rip + aS]
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	test r13d, r13d
	lea rsi, [rip + aFooter]
	lea rax, [rip + aHeader]
	mov ecx, dword ptr [rbp - 92]
	mov r8d, dword ptr [rbp - 156]
	lea r9, [rip + aGif]
	cmove rsi, rax
	mov rax, qword ptr [rbp - 56]
	cmp qword ptr [rax + 96], 0
	lea rax, [rip + byte_a816a4]
	cmove r9, rax
	sub rsp, 8
	lea rdi, [rip + aHdrpicSSDxDSDF]
	mov rdx, rbx
	xor eax, eax
	push r14
	call log_printf
	mov rdi, qword ptr [rbp - 56]
	add rsp, 16
.L29f42:
	movzx r8d, byte ptr [rbp - 41]
	mov r9, qword ptr [rbp - 144]
	movzx r10d, byte ptr [rbp - 136]
	lea r14, [rip + header_ring_slot_count]
	jmp .L28f38
.L29f62:
	mov r12d, 4
	mov qword ptr [rbp - 80], -1
	jmp .L2a3b6
.L29f75:
	mov rdi, r14
	call qword ptr [rip + ftell_ptr]
	mov rdi, r14
	xor esi, esi
	xor edx, edx
	mov r14, rax
	mov qword ptr [rbp - 168], rdi
	call r15
	mov qword ptr [rbp - 80], r14
	cmp r14, 16777216
	jle .L2a1f7
	mov r14, qword ptr [rbp - 168]
	mov r12d, 3
	jmp .L2a3ad
.L29fb5:
	mov qword ptr [rbp - 80], r12
	mov r12d, 4
	jmp .L2a3ba
.L29fc4:
	mov edi, dword ptr [rip + pid]
	mov rdx, qword ptr [rbp - 88]
	mov ecx, 4
	call write_game_memory
.L29fd8:
	mov rcx, qword ptr [rbp - 72]
	mov ebx, dword ptr [rbp - 64]
	mov r10, qword ptr [rbp - 56]
	movzx edi, byte ptr [rbp - 41]
	test eax, eax
	jne .L29025
	mov eax, dword ptr [r10]
	test eax, eax
	je .L2a0bf
	lea rcx, [rip + pictures_data_b02a50]
	cmp eax, dword ptr [rcx + 4*r13]
	je .L2a16c
	lea rcx, [rip + pictures_data_b02a50]
	cmp eax, dword ptr [rcx + 4*r13 + 8]
	je .L2a16c
	lea rcx, [rip + pictures_data_b02a50]
	cmp eax, dword ptr [rcx + 4*r13 + 16]
	je .L2a16c
	lea rcx, [rip + pictures_data_b02a50]
	cmp eax, dword ptr [rcx + 4*r13 + 24]
	je .L2a16c
	lea rcx, [rip + pictures_data_b02a50]
	cmp eax, dword ptr [rcx + 4*r13 + 32]
	je .L2a16c
	lea rcx, [rip + pictures_data_b02a50]
	cmp eax, dword ptr [rcx + 4*r13 + 40]
	je .L2a16c
	lea rcx, [rip + pictures_data_b02a50]
	cmp eax, dword ptr [rcx + 4*r13 + 48]
	je .L2a16c
	lea rcx, [rip + pictures_data_b02a50]
	cmp eax, dword ptr [rcx + 4*r13 + 56]
	je .L2a16c
	lea rcx, [rip + pictures_data_b02a50]
	cmp eax, dword ptr [rcx + 4*r13 + 64]
	je .L2a16c
	lea rcx, [rip + pictures_data_b02a50]
	cmp eax, dword ptr [rcx + 4*r13 + 72]
	je .L2a16c
	lea rcx, [rip + pictures_data_b02a50]
	cmp eax, dword ptr [rcx + 4*r13 + 80]
	je .L2a16c
.L2a0bf:
	mov r15, qword ptr [rbp - 128]
	mov r12, qword ptr [rip + clock_gettime_ptr]
	lea r14, [rbp - 384]
	mov edi, 4
	mov rsi, r14
	shr r15, 4
	call r12
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 384], 1000
	mov edi, 4
	mov rsi, r14
	mulx rbx, rbx, qword ptr [rbp - 376]
	shr rbx, 18
	add rbx, rax
	call r12
	mov rdx, qword ptr [rbp - 376]
	movabs rsi, 2361183241434822607
	movzx edi, byte ptr [rbp - 41]
	mov r10, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 384]
	shr rdx, 3
	mulx rcx, rcx, rsi
	sub rax, qword ptr [rbp - 168]
	shr rcx, 4
	sub rcx, r15
	imul rax, rax, 1000000
	add rax, rcx
	lea rdx, [rax + 2*rax]
	shr rdx, 3
	mulx rax, rax, rsi
	shr rax, 4
	add rax, rbx
	mov qword ptr [rip + header_next_frame_at], rax
.L2a16c:
	mov eax, dword ptr [r10 + 160]
.L2a173:
	test eax, eax
	je .L2a18e
	mov r15, qword ptr [rip + header_next_frame_at]
	mov rcx, qword ptr [rbp - 72]
	mov ebx, dword ptr [rbp - 64]
	lea r14, [rip + header_ring_slot_count]
	jmp .L2a1c2
.L2a18e:
	mov eax, dword ptr [rbp - 80]
	mov r15, qword ptr [rbp - 488]
	mov rcx, qword ptr [rbp - 72]
	mov ebx, dword ptr [rbp - 64]
	lea r14, [rip + header_ring_slot_count]
	and al, dil
	cmp al, 1
	jne .L2a1c2
	mov rax, qword ptr [r10 + 168]
	mov r15, qword ptr [rip + header_next_frame_at]
	cmp rax, r15
	cmova r15, rax
.L2a1c2:
	sub r15, qword ptr [rbp - 112]
	mov eax, 5
	cmp r15, 6
	cmovl r15, rax
	mov eax, 250
	cmp r15, 250
	cmovge r15, rax
	jmp .L29025
.L2a1e8:
	mov qword ptr [rbp - 80], r12
	mov r12d, 6
	jmp .L2a3b6
.L2a1f7:
	test r14, r14
	jle .L2a2bb
	mov rdi, r14
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L2a34c
	mov r15, qword ptr [rbp - 168]
	mov esi, 1
	mov rdi, rax
	mov rdx, r14
	mov qword ptr [rbp - 128], rax
	mov rcx, r15
	call qword ptr [rip + fread_ptr]
	cmp rax, r14
	jne .L2a3a0
	mov rdi, r15
	call qword ptr [rip + fclose_ptr]
	mov r15, qword ptr [rbp - 104]
	mov r12, qword ptr [rbp - 80]
	mov r14, qword ptr [rbp - 128]
	jmp .L29e1f
.L2a254:
	mov r12d, dword ptr [rbp - 96]
	mov rdi, r14
	call close_gif_animation
	lea eax, [r13 + 8*r13]
	mov dword ptr [r14 + 184], 3
	mov dword ptr [r14 + 188], r12d
	mov dword ptr [r14 + 192], ebx
	lea eax, [rax + 2*rax]
	mov rcx, qword ptr [rip + header_video_address]
	add eax, r13d
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rsi, [rax + rcx + 4120]
	je .L2a35b
	mov rdi, rsi
	mov rsi, qword ptr [rbp - 88]
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L2a36f
.L2a2bb:
	mov r14, qword ptr [rbp - 168]
	jmp .L2a3ad
.L2a2c7:
	mov edi, 83056
	mov qword ptr [rbp - 128], r14
	call qword ptr [rip + malloc_ptr]
	mov rcx, qword ptr [rbp - 56]
	mov r14, rax
	mov qword ptr [rcx + 96], r14
	test r14, r14
	je .L2a474
	mov rsi, qword ptr [rbp - 128]
	mov rdi, r14
	mov rdx, r12
	call gif_open
	test eax, eax
	je .L2a4cc
	mov r12d, eax
.L2a304:
	mov rdi, r14
	call clear_decoder_frame_fields
	mov r14, qword ptr [rbp - 56]
	mov rdi, qword ptr [r14 + 96]
	call qword ptr [rip + free_ptr]
	mov rdi, qword ptr [rbp - 128]
	mov qword ptr [r14 + 96], 0
	call qword ptr [rip + free_ptr]
	xor eax, eax
	cmp r12d, -4
	mov ecx, 3
	sete al
	cmp r12d, -3
	lea r14d, [rax + rax + 4]
	cmove r14d, ecx
	jmp .L2a484
.L2a34c:
	mov r14, qword ptr [rbp - 168]
	mov r12d, 6
	jmp .L2a3ad
.L2a35b:
	mov edi, dword ptr [rip + pid]
	mov rdx, qword ptr [rbp - 88]
	mov ecx, 28
	call write_game_memory
.L2a36f:
	mov ebx, dword ptr [rbp - 64]
	test r13d, r13d
	lea rsi, [rip + aFooter]
	lea rax, [rip + aHeader]
	lea rdi, [rip + aHdrpicSSRefuse]
	mov rdx, r15
	mov ecx, r12d
	cmove rsi, rax
	xor eax, eax
	call log_printf
	jmp .L2a45e
.L2a3a0:
	mov rdi, qword ptr [rbp - 128]
	call qword ptr [rip + free_ptr]
	mov r14, r15
.L2a3ad:
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
.L2a3b6:
	mov rdi, qword ptr [rbp - 56]
.L2a3ba:
	mov r14, rdi
	call close_gif_animation
	lea eax, [r13 + 8*r13]
	mov dword ptr [r14 + 184], 3
	mov dword ptr [r14 + 188], r12d
	mov dword ptr [r14 + 192], ebx
	mov r15d, r12d
	lea eax, [rax + 2*rax]
	mov rcx, qword ptr [rip + header_video_address]
	add eax, r13d
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rsi, [rax + rcx + 4120]
	je .L2a419
	mov rdi, rsi
	mov rsi, qword ptr [rbp - 88]
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L2a42d
.L2a419:
	mov edi, dword ptr [rip + pid]
	mov rdx, qword ptr [rbp - 88]
	mov ecx, 28
	call write_game_memory
.L2a42d:
	mov rcx, qword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 104]
	mov ebx, dword ptr [rbp - 64]
	test r13d, r13d
	lea rsi, [rip + aFooter]
	lea rax, [rip + aHeader]
	lea rdi, [rip + aHdrpicSSNotRea]
	mov r8d, r15d
	cmove rsi, rax
	xor eax, eax
	call log_printf
.L2a45e:
	mov rcx, qword ptr [rbp - 72]
	mov r15d, 250
	lea r14, [rip + header_ring_slot_count]
	jmp .L29025
.L2a474:
	mov rdi, qword ptr [rbp - 128]
	call qword ptr [rip + free_ptr]
	mov r14d, 6
.L2a484:
	mov edi, r13d
	mov esi, ebx
	mov edx, r14d
	call publish_picture_slot
	test r13d, r13d
	lea rsi, [rip + aFooter]
	lea rax, [rip + aHeader]
	lea rdi, [rip + aHdrpicSSGifRef]
	mov rdx, r15
	mov ecx, r14d
	cmove rsi, rax
	xor eax, eax
	call log_printf
.L2a4ba:
	mov r15d, 250
	lea r14, [rip + header_ring_slot_count]
	jmp .L2901e
.L2a4cc:
	mov rdi, r14
	lea rsi, [rbp - 116]
	call gif_decode_next_frame
	mov rcx, qword ptr [rbp - 56]
	mov r14, qword ptr [rcx + 96]
	cmp eax, 1
	jne .L2a5d8
	mov rax, qword ptr [rbp - 128]
	mov edi, 4
	lea rsi, [rbp - 200]
	mov qword ptr [rcx + 72], rax
	mov r15d, dword ptr [r14 + 32]
	mov dword ptr [rbp - 92], r15d
	mov r12d, dword ptr [r14 + 36]
	mov dword ptr [rbp - 156], r12d
	mov eax, dword ptr [r14 + 40]
	mov qword ptr [rbp - 80], rax
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	mov r14, qword ptr [rbp - 56]
	imul rax, qword ptr [rbp - 200], 1000
	mov esi, 33
	mulx rcx, rcx, qword ptr [rbp - 192]
	mov edx, dword ptr [rbp - 116]
	shr rcx, 18
	cmp edx, 34
	cmovl edx, esi
	add rdx, rax
	mov rax, qword ptr [rbp - 80]
	add rdx, rcx
	mov qword ptr [r14 + 168], rdx
	jmp .L29ea2
.L2a568:
	cmp ebx, 3737825729
	je .L2a57c
	cmp ebx, 3685898903
	jne .L2a61b
.L2a57c:
	cmp ebx, 3737825729
	lea rcx, [rip + pictures_data_2309130]
	lea r12, [rip + pictures_data_2340e7b]
	mov dword ptr [rbp - 96], 4
	cmove rcx, qword ptr [rip + pictures_pointer_a72a58]
	cmove r12, qword ptr [rip + pictures_pointer_a72a60]
	sub r12, rcx
	mov qword ptr [rbp - 80], rcx
	je .L29105
	test r13d, r13d
	lea r15, [rip + aLeonidaFooterP]
	lea rax, [rip + aLeonidaHeaderP]
	mov r14b, 1
	lea rcx, [rip + aDataLeonidaDat_0]
	cmove r15, rax
	jmp .L293a3
.L2a5d8:
	mov r12d, 4294967295
	test r14, r14
	jne .L2a304
	mov rdi, qword ptr [rbp - 128]
	call qword ptr [rip + free_ptr]
	mov r14d, 4
	jmp .L2a484
.L2a5fc:
	cmp r12d, 609500599
	jne .L298e9
	mov rax, qword ptr [r10 + 80]
	test rax, rax
	jne .L29877
	jmp .L298e9
.L2a61b:
	mov dword ptr [rbp - 96], 4
	cmp ebx, 609500599
	je .L2a65d
	lea rcx, [rip + aDataLeonidaDat_0]
	mov r14d, 0
	mov r12d, 0
	lea r15, [rip + aVi2getherHeade]
	mov qword ptr [rbp - 80], 0
	cmp ebx, 1212336161
	je .L293a3
	jmp .L29105
.L2a65d:
	xor r14d, r14d
	test r13d, r13d
	mov byte ptr [rbp - 136], r10b
	mov qword ptr [rbp - 144], r9
	mov byte ptr [rbp - 41], r8b
	sete r14b
	shl r14d, 19
	or r14d, 327680
	mov rdi, r14
	vzeroupper
	call qword ptr [rip + malloc_ptr]
	mov rbx, rax
	test rax, rax
	je .L2a6c3
	lea rdi, [rip + avatar_picture_lock]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov r9d, dword ptr [rip + data_3555304]
	mov ecx, r9d
	add ecx, 8
	je .L2a6ce
	mov eax, 256
	xor edx, edx
	mov esi, ecx
	idiv ecx
	mov ecx, eax
	jmp .L2a6d2
.L2a6c3:
	mov r14d, 6
	jmp .L2a7ca
.L2a6ce:
	mov esi, ecx
	xor ecx, ecx
.L2a6d2:
	mov eax, dword ptr [rip + data_3555300]
	mov r15d, dword ptr [rip + data_3555308]
	mov rdx, qword ptr [rbp - 56]
	test r9d, r9d
	sete dil
	test r15d, r15d
	mov dword ptr [rdx + 220], eax
	setne dl
	and dl, dil
	cmp dl, 1
	jne .L2a791
	mov eax, r15d
	imul eax, r15d
	shl eax, 2
	cmp eax, r14d
	ja .L2a7b7
	movsxd rdx, r15d
	mov rdi, rbx
	lea rsi, [rip + account_avatar_pixels]
	imul rdx, rdx
	shl rdx, 2
	call qword ptr [rip + memcpy_ptr]
	mov dword ptr [rbp - 104], r15d
.L2a734:
	lea rdi, [rip + avatar_picture_lock]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov r14, qword ptr [rbp - 56]
	mov rdi, r14
	call close_gif_animation
	mov eax, dword ptr [rbp - 104]
	mov qword ptr [r14 + 80], rbx
	mov rdi, r14
	mov dword ptr [r14 + 92], eax
	mov dword ptr [r14 + 88], eax
	mov dword ptr [r14], 609500599
	mov dword ptr [r14 + 160], 1
	mov word ptr [r14 + 204], ax
	mov word ptr [r14 + 206], ax
	mov dword ptr [r14 + 208], 1
	jmp .L29f42
.L2a791:
	test r9d, r9d
	sete al
	test ecx, ecx
	sete dl
	or dl, al
	jne .L2a7b7
	mov eax, esi
	imul eax, ecx
	mov dword ptr [rbp - 104], eax
	imul eax, eax
	shl eax, 2
	cmp eax, r14d
	jbe .L2a853
.L2a7b7:
	lea rdi, [rip + avatar_picture_lock]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov r14d, 1
.L2a7ca:
	mov rdi, rbx
	call qword ptr [rip + free_ptr]
	mov rbx, qword ptr [rbp - 56]
	mov rdi, rbx
	call close_gif_animation
	lea eax, [r13 + 8*r13]
	mov dword ptr [rbx + 184], 3
	mov dword ptr [rbx + 188], r14d
	mov dword ptr [rbx + 192], 609500599
	lea rdx, [rbx + 184]
	lea eax, [rax + 2*rax]
	mov rcx, qword ptr [rip + header_video_address]
	add eax, r13d
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rsi, [rax + rcx + 4120]
	je .L2a83e
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L2a4ba
.L2a83e:
	mov edi, dword ptr [rip + pid]
	mov ecx, 28
	call write_game_memory
	jmp .L2a4ba
.L2a853:
	cmp dword ptr [rbp - 104], 0
	jle .L2a734
	mov r10d, dword ptr [rbp - 104]
	xor r14d, r14d
	xor edx, edx
	jmp .L2a887
.L2a868:
	mov rdx, qword ptr [rbp - 88]
	mov r14, qword ptr [rbp - 80]
	lea rax, [4*r10]
	inc rdx
	add r14, rax
	cmp rdx, r10
	je .L2a734
.L2a887:
	mov eax, edx
	mov qword ptr [rbp - 88], rdx
	xor r8d, r8d
	cdq
	idiv ecx
	mov qword ptr [rbp - 80], r14
	mov edi, eax
	lea r15d, [rdi - 4]
	mov eax, r15d
	imul eax, r9d
	mov r11d, eax
	jmp .L2a8cb
.L2a8a9:
	mov eax, r14d
	inc r8
	add r14, 4
	and eax, -4
	mov byte ptr [rbx + rax + 2], dl
	mov byte ptr [rbx + rax + 1], dl
	mov byte ptr [rbx + rax], dl
	mov byte ptr [rbx + rax + 3], -1
	cmp r10, r8
	je .L2a868
.L2a8cb:
	mov eax, r8d
	cmp r15d, r9d
	setl r12b
	cmp edi, 4
	cdq
	setge sil
	idiv ecx
	sub eax, 4
	setge dl
	and dl, sil
	cmp eax, r9d
	setl sil
	and sil, dl
	mov dl, -1
	and sil, r12b
	cmp sil, 1
	jne .L2a8a9
	mov eax, eax
	lea rdx, [rip + avatar_picture_lock]
	add rax, r11
	cmp byte ptr [rdx + rax + 20], 1
	sbb edx, edx
	jmp .L2a8a9
.L2a912:
	cmp qword ptr [rbp - 184], 2999
	ja .L2a99b
	cmp dword ptr [rbp - 448], 0
	mov rbx, qword ptr [rip + clock_gettime_ptr]
	mov r15, qword ptr [rip + usleep_ptr]
	movabs r14, 4835703278458516699
	lea r12, [rbp - 464]
	mov r13d, 65424
	je .L28027
	cmp ecx, 33
	jle .L28027
	movzx eax, byte ptr [rip + data_36c1149]
	or al, byte ptr [rip + header_video_flags]
	mov ecx, 33
	jne .L28027
	mov edx, dword ptr [rip + header_picture_table]
	test edx, edx
	je .L2aba4
	mov ecx, dword ptr [rip + header_picture_flags]
	xor edi, edi
	test cl, 1
	jne .L2a9c5
	lea rax, [rip + header_picture_table]
	xor esi, esi
	jmp .L2ac45
.L2a99b:
	mov rbx, qword ptr [rip + clock_gettime_ptr]
	mov r15, qword ptr [rip + usleep_ptr]
	movabs r14, 4835703278458516699
	lea r12, [rbp - 464]
	mov r13d, 65424
	jmp .L28027
.L2a9c5:
	mov esi, 1
	test cl, 2
	je .L2aa28
	mov esi, 2
	test cl, 4
	je .L2aa28
	mov esi, 3
	test cl, 8
	je .L2aa28
	mov esi, 4
	test cl, 16
	je .L2aa28
	mov esi, 5
	test cl, 32
	je .L2aa28
	mov esi, 6
	test cl, 64
	je .L2aa28
	mov esi, 7
	test cl, cl
	jns .L2aa28
	mov esi, 8
	test ecx, 256
	je .L2aa28
	mov esi, 9
	test ecx, 512
	jne .L2ab87
.L2aa28:
	lea rax, [rip + header_picture_table]
	jmp .L2ac45
.L2aa34:
	mov rdx, qword ptr [rbp - 168]
	mov rax, qword ptr [rbp - 376]
	movabs rcx, 2361183241434822607
	mov r13, qword ptr [rbp - 384]
	shr rdx, 3
	shr rax, 3
	mulx rdx, rdx, rcx
	mov qword ptr [rbp - 176], rdx
	mov rdx, rax
	mulx rax, rax, rcx
	xor edx, edx
	mov qword ptr [rbp - 72], rax
	mov eax, esi
	div dword ptr [rip + data_36c1164]
	mov ebx, edx
	mov r15d, edx
	mov rax, rbx
	shl r15d, 4
	shl rax, 4
	add r15d, 6184
	or dword ptr [rax + r14 + 112], 1
	lea rdx, [rax + r14 + 112]
	mov ecx, dword ptr [rip + header_ring_slot_count]
	mov dword ptr [rax + r14 + 116], ecx
	mov dword ptr [rax + r14 + 120], esi
	mov rsi, qword ptr [rip + header_video_address]
	add rsi, r15
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L2aadc
	mov rdi, rsi
	mov r12, rdx
	mov rsi, rdx
	mov edx, 16
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L2aaef
.L2aadc:
	mov edi, dword ptr [rip + pid]
	mov ecx, 16
	mov r12, rdx
	call write_game_memory
.L2aaef:
	test eax, eax
	je .L2aafe
	mov r13d, 250
	jmp .L28d3b
.L2aafe:
	xor edi, edi
	cmp byte ptr [rip + header_video_flags], 0
	mov rsi, qword ptr [rip + header_video_address]
	mov qword ptr [rbp - 152], r13
	je .L2ac5a
	movzx eax, word ptr [rip + data_36c1170]
	movzx ecx, word ptr [rip + data_36c1174]
	mov r13d, 250
	imul rcx, rax
	mov r14d, ecx
	shr r14d
	add r14, rcx
	je .L2ac5a
	mov eax, dword ptr [rip + size]
	mov edx, r14d
	imul rax, rbx
	lea rdi, [rsi + rax + 16384]
	mov rsi, qword ptr [rip + header_video_buffer]
	call write_picture_memory
	test eax, eax
	jne .L2acc3
	mov rsi, qword ptr [rip + header_video_address]
	add r14d, 4095
	mov rdx, r12
	xor edi, edi
	shr r14d, 12
	jmp .L2ac60
.L2ab87:
	mov esi, 10
	lea rax, [rip + header_picture_table]
	test ecx, 1024
	mov ecx, 33
	je .L2ac45
.L2aba4:
	mov edx, dword ptr [rip + header_picture_table_b]
	test edx, edx
	je .L28027
	mov ecx, dword ptr [rip + header_picture_flags_b]
	test cl, 1
	jne .L2abcd
	xor esi, esi
	mov edi, 1
	lea rax, [rip + header_picture_table_b]
	jmp .L2ac45
.L2abcd:
	mov edi, 1
	test cl, 2
	jne .L2abe5
	lea rax, [rip + header_picture_table_b]
	mov esi, 1
	jmp .L2ac45
.L2abe5:
	mov esi, 2
	test cl, 4
	je .L2ac3e
	mov esi, 3
	test cl, 8
	je .L2ac3e
	mov esi, 4
	test cl, 16
	je .L2ac3e
	mov esi, 5
	test cl, 32
	je .L2ac3e
	mov esi, 6
	test cl, 64
	je .L2ac3e
	mov esi, 7
	test cl, cl
	jns .L2ac3e
	mov esi, 8
	test ecx, 256
	je .L2ac3e
	mov esi, 9
	test ecx, 512
	jne .L2accf
.L2ac3e:
	lea rax, [rip + header_picture_table_b]
.L2ac45:
	mov ecx, dword ptr [rax + 4]
	vzeroupper
	call load_header_picture
	mov ecx, 1
	jmp .L28027
.L2ac5a:
	xor r14d, r14d
	mov rdx, r12
.L2ac60:
	add r14d, dword ptr [rip + header_video_frame_total]
	mov dword ptr [rip + header_video_frame_total], r14d
	cmp byte ptr [rip + data_36c1149], 0
	je .L2acf1
	movzx eax, word ptr [rip + data_36c1172]
	movzx ecx, word ptr [rip + data_36c1176]
	mov r13d, 250
	imul rcx, rax
	mov r12d, ecx
	shr r12d
	add r12, rcx
	je .L2acfd
	mov eax, dword ptr [rip + data_36c117c]
	mov qword ptr [rbp - 64], rdx
	mov edx, r12d
	imul rax, rbx
	lea rdi, [rsi + rax + 868352]
	mov rsi, qword ptr [rip + header_video_ring_header]
	call write_picture_memory
	test eax, eax
	je .L2ad03
.L2acc3:
	lea r14, [rip + header_ring_slot_count]
	jmp .L28d3b
.L2accf:
	mov esi, 10
	lea rax, [rip + header_picture_table_b]
	test ecx, 1024
	mov ecx, 33
	jne .L28027
	jmp .L2ac45
.L2acf1:
	mov rbx, qword ptr [rbp - 72]
	mov r13d, 250
	jmp .L2ad27
.L2acfd:
	mov rbx, qword ptr [rbp - 72]
	jmp .L2ad27
.L2ad03:
	mov r14d, dword ptr [rip + header_video_frame_total]
	mov rsi, qword ptr [rip + header_video_address]
	mov rbx, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 64]
	add r12d, 4095
	shr r12d, 12
	mov edi, r12d
.L2ad27:
	add r14d, edi
	add rsi, r15
	mov dword ptr [rip + header_video_frame_total], r14d
	inc dword ptr [rdx]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L2ad56
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L2ad66
.L2ad56:
	mov edi, dword ptr [rip + pid]
	mov ecx, 4
	call write_game_memory
.L2ad66:
	lea r14, [rip + header_ring_slot_count]
	test eax, eax
	jne .L28d3b
	imul r14, qword ptr [rbp - 128], -1000000
	imul r15, qword ptr [rbp - 152], 1000000
	mov rax, qword ptr [rbp - 176]
	mov r13, qword ptr [rip + clock_gettime_ptr]
	lea r12, [rbp - 384]
	shr rbx, 4
	mov edi, 4
	mov rsi, r12
	mov qword ptr [rbp - 72], rbx
	shr rax, 4
	sub r14, rax
	call r13
	imul rbx, qword ptr [rbp - 384], 1000000
	mov rdx, qword ptr [rbp - 376]
	movabs rax, 2361183241434822607
	add r15d, r14d
	mov edi, 4
	mov rsi, r12
	shr rdx, 3
	mulx rax, rax, rax
	inc dword ptr [rip + header_video_serial]
	vmovq xmm0, qword ptr [rip + pictures_data_36c1218]
	add rbx, r14
	shr rax, 4
	lea r14, [rip + header_ring_slot_count]
	add rbx, rax
	mov rax, qword ptr [rbp - 72]
	vmovd xmm1, ebx
	add eax, r15d
	mov r15, qword ptr [rbp - 104]
	vpinsrd xmm1, xmm1, eax, 1
	vpaddd xmm0, xmm0, xmm1
	vmovq qword ptr [rip + pictures_data_36c1218], xmm0
	call r13
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 384], 1000
	shr rbx, 3
	movabs rsi, 2361183241434822607
	mulx rcx, rcx, qword ptr [rbp - 376]
	mov rdx, rbx
	mulx rdx, rdx, rsi
	mov esi, dword ptr [rip + header_video_serial]
	movzx ebx, byte ptr [rbp - 144]
	shr rdx, 4
	shr rcx, 18
	add rcx, rax
	add rcx, rdx
	mov qword ptr [rip + header_next_frame_at], rcx
	mov ecx, dword ptr [rbp - 136]
	cmp rsi, 300
	jb .L28947
	mov edi, dword ptr [rip + pictures_data_36c1218]
	xor edx, edx
	mov r10d, dword ptr [rip + pictures_data_36c1214]
	mov eax, edi
	div esi
	imul r8, rax, 1374389535
	imul rcx, rax, 274877907
	xor edx, edx
	shr r8, 37
	shr rcx, 38
	imul rax, r8, 429496730
	shr rax, 32
	add eax, eax
	lea r9d, [rax + 4*rax]
	mov eax, dword ptr [rip + pictures_data_36c121c]
	sub r8d, r9d
	div esi
	imul r14, rax, 1374389535
	imul r9, rax, 274877907
	xor edx, edx
	shr r14, 37
	shr r9, 38
	imul rax, r14, 429496730
	shr rax, 32
	add eax, eax
	lea eax, [rax + 4*rax]
	sub r14d, eax
	mov eax, dword ptr [rip + header_video_frame_total]
	div esi
	lea rdx, [rdi + rdi]
	shl rdi, 5
	sub rdi, rdx
	movabs rdx, 133143986176
	mov r11d, eax
	test rdi, rdx
	je .L2af37
	mov rax, rdi
	xor edx, edx
	div rsi
	mov rbx, rax
	jmp .L2af3f
.L2af37:
	mov eax, edi
	xor edx, edx
	div esi
	mov ebx, eax
.L2af3f:
	mov eax, 3518437209
	imul rbx, rax
	shr rbx, 45
	sub rsp, 8
	lea rdi, [rip + aHdrpicVideoUFr]
	mov edx, r10d
	xor eax, eax
	push rbx
	push r11
	push r14
	call log_printf
	add rsp, 32
	movzx ebx, byte ptr [rbp - 144]
	mov r15, qword ptr [rbp - 104]
	mov ecx, dword ptr [rbp - 136]
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rip + header_video_frame_total], 0
	lea r14, [rip + header_ring_slot_count]
	vmovdqu xmmword ptr [rip + header_video_serial], xmm0
	jmp .L28947
.L2af9d:
	add rsp, 456
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L2afae:
	xor eax, eax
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
	.size run_header_picture_thread, . - run_header_picture_thread
.endif

// Frees all buffers and clears the state of the header pictures and video.
.ifndef FROM_C_reset_header_media_state
	.section .text.reset_header_media_state,"ax",@progbits
	.globl reset_header_media_state
	.type reset_header_media_state,@function
reset_header_media_state:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	lea rdi, [rip + header_animation_a]
	call close_gif_animation
	mov rdi, qword ptr [rip + header_video_frames_a]
	mov rbx, qword ptr [rip + free_ptr]
	call rbx
	mov rdi, qword ptr [rip + pictures_data_36c0fe0]
	call rbx
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + header_animation_b]
	vmovups ymmword ptr [rip + header_media_settings], ymm0
	vmovups ymmword ptr [rip + header_video_ring_a], ymm0
	vmovups ymmword ptr [rip + header_video_frames_a], ymm0
	vmovups ymmword ptr [rip + header_video_info_a], ymm0
	vmovups ymmword ptr [rip + pictures_block_36c0f98], ymm0
	vmovups ymmword ptr [rip + pictures_block_36c0f78], ymm0
	vmovups ymmword ptr [rip + header_animation_a], ymm0
	vzeroupper
	call close_gif_animation
	mov rdi, qword ptr [rip + header_video_frames_b]
	call rbx
	mov rdi, qword ptr [rip + pictures_data_36c10c0]
	call rbx
	mov rdi, qword ptr [rip + header_video_clock_a]
	lea r14, [rip + close_memory_video]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + header_media_state_b], ymm0
	vmovups ymmword ptr [rip + header_video_ring_b], ymm0
	vmovups ymmword ptr [rip + header_video_frames_b], ymm0
	vmovups ymmword ptr [rip + header_video_info_b], ymm0
	vmovups ymmword ptr [rip + pictures_block_36c1078], ymm0
	vmovups ymmword ptr [rip + pictures_block_36c1058], ymm0
	vmovups ymmword ptr [rip + header_animation_b], ymm0
	vzeroupper
	call r14
	mov rdi, qword ptr [rip + header_video_buffer]
	call rbx
	mov qword ptr [rip + header_video_clock_a], 0
	mov qword ptr [rip + header_video_buffer], 0
	mov byte ptr [rip + header_video_flags], 0
	mov rdi, qword ptr [rip + header_video_clock_b]
	call r14
	mov rdi, qword ptr [rip + header_video_ring_header]
	call rbx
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
	int3
	.size reset_header_media_state, . - reset_header_media_state
.endif

// Lists the pictures in the images folder and writes the list to the menu.
.ifndef FROM_C_publish_header_picture_list
	.section .text.publish_header_picture_list,"ax",@progbits
	.globl publish_header_picture_list
	.type publish_header_picture_list,@function
publish_header_picture_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	lea rdi, [rip + aDataLeonidaIma_0]
	call qword ptr [rip + opendir_ptr]
	test rax, rax
	je .L2b30d
	mov rdi, rax
	mov rbx, rax
	call qword ptr [rip + readdir_ptr]
	test rax, rax
	je .L2b315
	mov r13, rax
	xor r14d, r14d
	mov dword ptr [rbp - 44], 0
	mov dword ptr [rbp - 48], 0
	mov qword ptr [rbp - 56], rbx
	jmp .L2b1ac
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2b190:
	mov rbx, qword ptr [rbp - 56]
.L2b194:
	mov rdi, rbx
	inc r14d
	call qword ptr [rip + readdir_ptr]
	mov r13, rax
	test rax, rax
	je .L2b323
.L2b1ac:
	cmp r14d, 4096
	je .L2b323
	lea r12, [r13 + 8]
	mov rdi, r12
	call qword ptr [rip + strlen_ptr]
	cmp byte ptr [r13 + 8], 46
	mov r15, rax
	sete al
	cmp r15, 60
	setae cl
	or cl, al
	jne .L2b194
	mov rdi, r12
	mov esi, 46
	call qword ptr [rip + strrchr_ptr]
	test rax, rax
	je .L2b190
	lea r12, [rip + strcasecmp]
	mov rdi, rax
	lea rsi, [rip + aPng]
	mov rbx, rax
	call r12
	test eax, eax
	je .L2b250
	mov rdi, rbx
	lea rsi, [rip + aJpg]
	call r12
	test eax, eax
	je .L2b250
	mov rdi, rbx
	lea rsi, [rip + aJpeg]
	call r12
	test eax, eax
	je .L2b250
	mov rdi, rbx
	lea rsi, [rip + aGif_0]
	call r12
	test eax, eax
	jne .L2b190
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2b250:
	movzx eax, byte ptr [r13 + 6]
	test al, -9
	jne .L2b190
	mov eax, dword ptr [rbp - 48]
	mov rbx, qword ptr [rbp - 56]
	cmp eax, 128
	jne .L2b27e
	mov dword ptr [rbp - 48], 128
	mov dword ptr [rbp - 44], 1
	jmp .L2b194
.L2b27e:
	cdqe
	lea r12, [r13 + 8]
	lea rcx, [rip + data_36beea0]
	vxorps xmm0, xmm0, xmm0
	mov rdx, r15
	shl rax, 6
	mov rsi, r12
	lea rdi, [rax + rcx + 176]
	vmovups ymmword ptr [rax + rcx + 208], ymm0
	vmovups ymmword ptr [rax + rcx + 176], ymm0
	mov qword ptr [rbp - 64], rdi
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	movzx ecx, byte ptr [r12]
	test cl, cl
	je .L2b2f9
	add r13, 9
	mov eax, 2166136261
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2b2e0:
	movzx ecx, cl
	xor ecx, eax
	imul eax, ecx, 16777619
	movzx ecx, byte ptr [r13]
	inc r13
	test cl, cl
	jne .L2b2e0
	jmp .L2b2fe
.L2b2f9:
	mov eax, 2166136261
.L2b2fe:
	mov rcx, qword ptr [rbp - 64]
	inc dword ptr [rbp - 48]
	mov dword ptr [rcx + 60], eax
	jmp .L2b194
.L2b30d:
	xor r14d, r14d
	xor r13d, r13d
	jmp .L2b334
.L2b315:
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 44], 0
.L2b323:
	mov rdi, rbx
	call qword ptr [rip + closedir_ptr]
	mov r14d, dword ptr [rbp - 44]
	mov r13d, dword ptr [rbp - 48]
.L2b334:
	movsxd rbx, r13d
	lea rdi, [rip + pictures_data_36bef50]
	lea rcx, [rip + j_strcasecmp]
	mov edx, 64
	mov rsi, rbx
	call qword ptr [rip + qsort_ptr]
	mov dword ptr [rip + header_picture_count], ebx
	or byte ptr [rip + pictures_data_36beefc], 1
	mov eax, 4108
	mov dword ptr [rbp - 44], r14d
	add rax, qword ptr [rip + header_video_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L2b39c
	lea rsi, [rip + pictures_data_36beefc]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	jne .L2b449
	jmp .L2b3be
.L2b39c:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + pictures_data_36beefc]
	mov rsi, rax
	mov ecx, 4
	call write_game_memory
	test eax, eax
	jne .L2b449
.L2b3be:
	test r13d, r13d
	jle .L2b458
	mov ebx, 8192
	xor r14d, r14d
	lea r15, [rip + data_36beea0]
	mov r12d, r13d
	jmp .L2b403
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L2b3e0:
	mov edi, dword ptr [rip + pid]
	call write_game_memory
	test eax, eax
	jne .L2b449
.L2b3ef:
	add rbx, 4096
	add r12d, -64
	add r14d, 64
	cmp r13d, r14d
	jle .L2b458
.L2b403:
	cmp r12d, 64
	mov ecx, 64
	mov esi, ebx
	lea rdx, [rbx + r15 - 8016]
	cmovl ecx, r12d
	and esi, 4294963200
	add rsi, qword ptr [rip + header_video_address]
	shl ecx, 6
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L2b3e0
	mov rdi, rsi
	mov rsi, rdx
	mov edx, ecx
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	je .L2b3ef
.L2b449:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L2b458:
	mov r14d, dword ptr [rbp - 44]
	mov dword ptr [rip + pictures_data_36bef00], r13d
	mov eax, 4112
	mov dword ptr [rip + pictures_data_36bef04], r14d
	add rax, qword ptr [rip + header_video_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L2b49a
	lea rsi, [rip + pictures_data_36bef00]
	mov rdi, rax
	mov edx, 8
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L2b4b4
.L2b49a:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + pictures_data_36bef00]
	mov rsi, rax
	mov ecx, 8
	call write_game_memory
.L2b4b4:
	inc dword ptr [rip + pictures_data_36beefc]
	mov eax, 4108
	add rax, qword ptr [rip + header_video_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L2b4ea
	lea rsi, [rip + pictures_data_36beefc]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L2b504
.L2b4ea:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + pictures_data_36beefc]
	mov rsi, rax
	mov ecx, 4
	call write_game_memory
.L2b504:
	test r14d, r14d
	lea rax, [rip + byte_a816a4]
	lea rcx, [rip + aMoreNotListed]
	lea rdi, [rip + aHdrpicSDPictur]
	lea rsi, [rip + aDataLeonidaIma_0]
	mov edx, r13d
	cmove rcx, rax
	xor eax, eax
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp log_printf
	int3
	.size publish_header_picture_list, . - publish_header_picture_list
.endif

// Frees the buffers of one animated picture decoder.
.ifndef FROM_C_close_gif_animation
	.section .text.close_gif_animation,"ax",@progbits
	.globl close_gif_animation
	.type close_gif_animation,@function
close_gif_animation:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, qword ptr [rdi + 96]
	mov rbx, rdi
	test r14, r14
	je .L2b592
	mov rdi, qword ptr [r14 + 1080]
	mov r15, qword ptr [rip + free_ptr]
	call r15
	mov rdi, qword ptr [r14 + 1088]
	call r15
	mov rdi, qword ptr [r14 + 1096]
	call r15
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r14 + 1080], ymm0
	mov rdi, qword ptr [rbx + 96]
	vzeroupper
	call r15
.L2b592:
	mov rdi, qword ptr [rbx + 72]
	mov r14, qword ptr [rip + free_ptr]
	call r14
	mov rdi, qword ptr [rbx + 80]
	call r14
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbx + 96], 0
	mov dword ptr [rbx], 0
	vmovups xmmword ptr [rbx + 72], xmm0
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
	.size close_gif_animation, . - close_gif_animation
.endif

// Unsure: zeroes four pointer sized fields inside a decoder object.
.ifndef FROM_C_clear_decoder_frame_fields
	.section .text.clear_decoder_frame_fields,"ax",@progbits
	.globl clear_decoder_frame_fields
	.type clear_decoder_frame_fields,@function
clear_decoder_frame_fields:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 1080]
	mov r14, qword ptr [rip + free_ptr]
	call r14
	mov rdi, qword ptr [rbx + 1088]
	call r14
	mov rdi, qword ptr [rbx + 1096]
	call r14
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 1080], ymm0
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
	int3
	int3
	int3
	int3
	int3
	.size clear_decoder_frame_fields, . - clear_decoder_frame_fields
.endif

// Writes picture data into the game in page pieces, falling back between two write ways.
.ifndef FROM_C_write_picture_memory
	.section .text.write_picture_memory,"ax",@progbits
	.globl write_picture_memory
	.type write_picture_memory,@function
write_picture_memory:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 5176
	mov ebx, edx
	mov r14, rsi
	mov r15, rdi
	lea rdi, [rbp - 1120]
	mov edx, 1064
	xor esi, esi
	xor r12d, r12d
	call qword ptr [rip + memset_ptr]
	test ebx, ebx
	je .L2bf75
	lea rax, [rip + data_aba050]
	mov rax, qword ptr [rax]
	add rax, -12
	mov qword ptr [rbp - 56], rax
	jmp .L2bcb7
	nop
.L2bc50:
	lea rdi, [rip + mutex]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov eax, 4294967295
	lea rsi, [rip + aLong]
.L2bc69:
	cmp qword ptr [rbp - 1096], 0
	mov dword ptr [rip + picture_write_budget], eax
	lea rdx, [rip + aLarge]
	lea rax, [rip + a4Kb]
	lea rdi, [rip + aKioLongWritesT]
	cmove rdx, rax
	xor eax, eax
	call log_printf
	mov qword ptr [rbp - 1104], 0
.L2bca2:
	mov r12d, r13d
.L2bca5:
	mov eax, r12d
	add r15, rax
	add r14, rax
	sub ebx, r12d
	je .L2bf41
.L2bcb7:
	mov eax, r15d
	mov r13d, 4096
	and eax, 4095
	sub r13d, eax
	mov eax, dword ptr [rip + is_direct_memory_access_enabled]
	cmp r13d, ebx
	cmovae r13d, ebx
	test eax, eax
	je .L2bd40
	cmp dword ptr [rip + picture_write_budget], 0
	jle .L2bd40
	lea rdi, [rip + mutex]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	lea rcx, [rbp - 1120]
	call write_game_memory_direct
	lea rdi, [rip + mutex]
	mov r12d, eax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	cmp r12d, -2
	je .L2bf4e
	test r12d, r12d
	jns .L2bca5
	lea rdi, [rip + aKioShortWayFai]
	xor eax, eax
	mov dword ptr [rip + picture_write_budget], 4294967295
	call log_printf
	mov eax, dword ptr [rip + is_direct_memory_access_enabled]
.L2bd40:
	test eax, eax
	je .L2bd60
	mov rdi, r15
	mov rsi, r14
	mov edx, r13d
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	je .L2bd7c
	jmp .L2bf46
.L2bd60:
	mov edi, dword ptr [rip + pid]
	mov rsi, r15
	mov rdx, r14
	mov ecx, r13d
	call write_game_memory
	test eax, eax
	jne .L2bf46
.L2bd7c:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L2bca2
	cmp dword ptr [rip + picture_write_budget], 0
	jne .L2bca2
	cmp r13d, 64
	jb .L2bca2
	lea rsi, [r14 + 8]
	lea edx, [r13 - 8]
	mov rdi, r14
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L2bca2
	lea rdi, [rip + mutex]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov rdi, r15
	mov esi, r13d
	lea rdx, [rbp - 1120]
	call map_game_write_range
	test eax, eax
	jne .L2bc50
	mov rax, qword ptr [rbp - 1112]
	mov r12, qword ptr [rbp - 1096]
	test r12, r12
	je .L2bee4
	add r12, r15
	sub r12, rax
	test r12, r12
	je .L2bc50
.L2be06:
	mov rdi, qword ptr [rbp - 1120]
	add rdi, qword ptr [rbp - 56]
	mov edx, 16
	lea rsi, [rbp - 5216]
	.byte 0x67,0xe8,0xcd,0x6f,0xfd,0xff
	test eax, eax
	jne .L2bc50
	mov eax, dword ptr [rbp - 5204]
	cmp eax, dword ptr [rip + pid]
	jne .L2bc50
	cmp dword ptr [rip + is_direct_write_usable], 0
	jne .L2be66
	cmp dword ptr [rbp - 5208], 1
	jne .L2bc50
	mov eax, dword ptr [rbp - 5216]
	mov ecx, 8192
	and eax, ecx
	jne .L2bc50
.L2be66:
	mov edx, r13d
	mov rdi, r12
	lea rsi, [rbp - 5216]
	mov qword ptr [rbp - 48], rdx
	.byte 0x67,0xe8,0x73,0x6f,0xfd,0xff
	test eax, eax
	jne .L2bc50
	mov rdx, qword ptr [rbp - 48]
	lea rdi, [rbp - 5216]
	mov rsi, r14
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L2bc50
	mov rdx, qword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, r12
	.byte 0x67,0xe8,0x5f,0x6d,0xfd,0xff
	lea rdi, [rip + mutex]
	mov r12d, eax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	xor eax, eax
	test r12d, r12d
	lea rsi, [rip + aLong]
	lea rcx, [rip + aShort]
	sete al
	cmove rsi, rcx
	lea eax, [rax + rax - 1]
	jmp .L2bc69
.L2bee4:
	mov rcx, r15
	sub rcx, rax
	shr rcx, 12
	mov rax, qword ptr [rbp + 8*rcx - 1080]
	test al, 1
	je .L2bc50
	bt rax, 58
	jae .L2bf12
	test byte ptr [rip + is_game_code_locked], 1
	jne .L2bc50
.L2bf12:
	mov r12d, r15d
	movabs rcx, 4503599627366400
	and rax, rcx
	and r12d, 4095
	or r12, rax
	add r12, qword ptr [rbp - 1088]
	test r12, r12
	jne .L2be06
	jmp .L2bc50
.L2bf41:
	xor r12d, r12d
	jmp .L2bf75
.L2bf46:
	mov r12d, 4294967295
	jmp .L2bf75
.L2bf4e:
	mov eax, dword ptr [rip + pictures_int_36c122c]
	mov r12d, 4294967295
	lea ecx, [rax + 1]
	mov dword ptr [rip + pictures_int_36c122c], ecx
	test eax, eax
	jne .L2bf75
	lea rdi, [rip + aKioTheGameIsCl]
	xor eax, eax
	call log_printf
.L2bf75:
	mov eax, r12d
	add rsp, 5176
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
	.size write_picture_memory, . - write_picture_memory
.endif

// Decodes the next frame of an animated picture and returns its delay.
.ifndef FROM_C_gif_decode_next_frame
	.section .text.gif_decode_next_frame,"ax",@progbits
	.globl gif_decode_next_frame
	.type gif_decode_next_frame,@function
gif_decode_next_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 2304
	vpbroadcastd ymm6, dword ptr [rip + pictures_int_aedd88]
	vmovq xmm3, qword ptr [rip + pictures_long_ab8880]
	vmovq xmm4, qword ptr [rip + pictures_long_ab8890]
	mov r14, rdi
	mov al, 1
	mov qword ptr [rsp + 192], rsi
	mov dword ptr [rsp + 64], eax
	vmovdqa ymmword ptr [rsp + 128], ymm6
.L2bfdb:
	mov rax, qword ptr [r14 + 8]
	mov rdi, qword ptr [r14 + 24]
	mov dword ptr [rsp + 40], 4294967295
	mov dword ptr [rsp + 60], 0
	mov dword ptr [rsp + 44], 0
.L2bffb:
	cmp rdi, rax
	jae .L2c2a0
	mov ecx, dword ptr [r14 + 48]
	cmp ecx, dword ptr [r14 + 44]
	jge .L2c2a0
	mov rcx, qword ptr [r14]
	mov rdx, rdi
	lea rsi, [rcx + 12]
	.byte 0x0f,0x1f,0x40,0x00
.L2c020:
	movzx edi, byte ptr [rcx + rdx]
	cmp edi, 44
	jne .L2c1e0
	lea rbx, [rdx + 10]
	cmp rbx, rax
	ja .L2c1f2
	vmovq xmm5, qword ptr [rcx + rdx + 1]
	movzx r12d, byte ptr [rcx + rdx + 9]
	movzx r9d, word ptr [rcx + rdx + 3]
	movzx r11d, word ptr [rcx + rdx + 1]
	mov qword ptr [rsp + 200], r12
	test r12b, r12b
	js .L2c070
	mov r15d, dword ptr [r14 + 1076]
	lea r12, [r14 + 52]
	jmp .L2c189
	nop
.L2c070:
	mov r8d, r12d
	mov edi, 6
	and r8d, 7
	shlx rdi, rdi, r8
	add rdi, rbx
	cmp rdi, rax
	ja .L2c297
	mov r10d, 2
	mov r13, r9
	shlx r15d, r10d, r8d
	cmp r8d, 3
	jae .L2c0a9
	xor r8d, r8d
	jmp .L2c13b
.L2c0a9:
	mov r8, r15
	add rbx, rcx
	xor r9d, r9d
	or r8, -8
	add r8, r15
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L2c0c0:
	movzx r10d, word ptr [rbx]
	vmovdqu xmm1, xmmword ptr [rbx + 2]
	vmovq xmm2, qword ptr [rbx + 18]
	vmovd xmm0, r10d
	vpinsrw xmm0, xmm0, word ptr [rbx + 3], 1
	vpinsrw xmm0, xmm0, word ptr [rbx + 6], 2
	vpshufb xmm1, xmm1, xmm4
	vpshufb xmm2, xmm2, xmm3
	vpor xmm1, xmm1, xmm2
	vpmovzxbd ymm1, xmm1
	vpinsrw xmm0, xmm0, word ptr [rbx + 9], 3
	vpslld ymm1, ymm1, 16
	vpinsrw xmm0, xmm0, word ptr [rbx + 12], 4
	vpinsrw xmm0, xmm0, word ptr [rbx + 15], 5
	vpinsrw xmm0, xmm0, word ptr [rbx + 18], 6
	vpinsrw xmm0, xmm0, word ptr [rbx + 21], 7
	add rbx, 24
	vpmovzxwd ymm0, xmm0
	vpblendw ymm0, ymm0, ymm1, 170
	vpor ymm0, ymm0, ymm6
	vmovdqu ymmword ptr [rsp + 4*r9 + 1248], ymm0
	add r9, 8
	cmp r8, r9
	jne .L2c0c0
.L2c13b:
	lea r9, [r8 + 2*r8]
	add rdx, r9
	add rdx, rsi
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2c150:
	movzx r10d, byte ptr [rdx]
	movzx r9d, word ptr [rdx - 2]
	add rdx, 3
	shl r10d, 16
	or r10d, r9d
	or r10d, 4278190080
	mov dword ptr [rsp + 4*r8 + 1248], r10d
	inc r8
	cmp r15, r8
	jne .L2c150
	mov rbx, rdi
	lea r12, [rsp + 1248]
	mov r9, r13
.L2c189:
	lea r13, [rbx + 1]
	mov rdx, rax
	cmp r13, rax
	jae .L2c1c3
	mov rdi, r13
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2c1a0:
	cmp rdi, rax
	jae .L2c1c0
	movzx r8d, byte ptr [rcx + rdi]
	mov rdx, rdi
	lea rdi, [rdi + r8 + 1]
	test r8, r8
	jne .L2c1a0
	inc rdx
	jmp .L2c1c3
	.byte 0x0f,0x1f,0x40,0x00
.L2c1c0:
	mov rdx, rax
.L2c1c3:
	mov qword ptr [r14 + 24], rdx
	cmp rbx, rax
	jb .L2c31b
	cmp rdx, rax
	jb .L2c020
	jmp .L2c2a0
	.byte 0x66,0x90
.L2c1e0:
	cmp edi, 33
	jne .L2c2a0
	lea rsi, [rdx + 2]
	cmp rsi, rax
	jbe .L2c1fe
.L2c1f2:
	mov qword ptr [r14 + 24], rax
	mov rdi, rax
	jmp .L2bffb
.L2c1fe:
	mov r8, rsi
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2c210:
	cmp r8, rax
	jae .L2c1f2
	movzx r9d, byte ptr [rcx + r8]
	mov rdi, r8
	lea r8, [r8 + r9 + 1]
	test r9, r9
	jne .L2c210
	inc rdi
	lea r8, [rdx + 7]
	mov qword ptr [r14 + 24], rdi
	cmp r8, rax
	jae .L2bffb
	cmp byte ptr [rcx + rdx + 1], -7
	jne .L2bffb
	cmp byte ptr [rcx + rsi], 4
	jb .L2bffb
	movzx esi, byte ptr [rcx + rdx + 3]
	mov r8d, 770
	mov dword ptr [rsp + 40], 4294967295
	bextr r8d, esi, r8d
	mov dword ptr [rsp + 44], r8d
	movzx r8d, word ptr [rcx + rdx + 4]
	add r8d, r8d
	lea r8d, [r8 + 4*r8]
	mov dword ptr [rsp + 60], r8d
	test sil, 1
	je .L2bffb
	movzx ecx, byte ptr [rcx + rdx + 6]
	mov dword ptr [rsp + 40], ecx
	jmp .L2bffb
.L2c297:
	mov qword ptr [r14 + 24], rax
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L2c2a0:
	xor eax, eax
	test byte ptr [rsp + 64], 1
	je .L2d374
	cmp dword ptr [r14 + 48], 0
	je .L2d374
	mov rax, qword ptr [r14 + 16]
	xor esi, esi
	mov dword ptr [rsp + 64], 0
	mov qword ptr [r14 + 24], rax
	mov dword ptr [r14 + 48], 0
	mov dword ptr [r14 + 1112], 0
	movsxd rax, dword ptr [r14 + 32]
	movsxd rdx, dword ptr [r14 + 36]
	mov rdi, qword ptr [r14 + 1080]
	imul rdx, rax
	shl rdx, 2
	vzeroupper
	call qword ptr [rip + memset_ptr]
	vmovq xmm4, qword ptr [rip + pictures_long_ab8890]
	vmovq xmm3, qword ptr [rip + pictures_long_ab8880]
	vmovdqa ymm6, ymmword ptr [rsp + 128]
	jmp .L2bfdb
.L2c31b:
	mov eax, dword ptr [r14 + 1112]
	mov qword ptr [rsp + 176], r9
	mov dword ptr [rsp + 24], r11d
	cmp eax, 3
	je .L2c3c6
	cmp eax, 2
	jne .L2c40c
	movsxd rax, dword ptr [r14 + 1128]
	test rax, rax
	jle .L2c40c
	movsxd rcx, dword ptr [r14 + 1124]
	movsxd rdx, dword ptr [r14 + 1120]
	movsxd rsi, dword ptr [r14 + 1116]
	mov rdi, rcx
	add rax, rdx
	lea r8, [4*rdx]
	add rdi, rsi
	jmp .L2c390
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L2c380:
	inc rdx
	add r8, 4
	cmp rdx, rax
	.byte 0x0f,0x8d,0x7c,0x00,0x00,0x00
.L2c390:
	movsxd r9, dword ptr [r14 + 36]
	cmp rdx, r9
	jge .L2c40c
	test ecx, ecx
	jle .L2c380
	mov r9, rsi
.L2c3a0:
	movsxd r10, dword ptr [r14 + 32]
	cmp r9, r10
	jge .L2c380
	imul r10, r8
	add r10, qword ptr [r14 + 1080]
	mov dword ptr [r10 + 4*r9], 0
	inc r9
	cmp r9, rdi
	jl .L2c3a0
	jmp .L2c380
.L2c3c6:
	mov rsi, qword ptr [r14 + 1088]
	test rsi, rsi
	je .L2c40c
	movsxd rax, dword ptr [r14 + 32]
	movsxd rdx, dword ptr [r14 + 36]
	mov rdi, qword ptr [r14 + 1080]
	vmovdqa xmmword ptr [rsp + 64], xmm5
	imul rdx, rax
	shl rdx, 2
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	vmovdqa xmm5, xmmword ptr [rsp + 64]
	vmovdqa ymm6, ymmword ptr [rsp + 128]
	mov r11d, dword ptr [rsp + 24]
.L2c40c:
	cmp dword ptr [rsp + 44], 3
	jne .L2c482
	movsxd rax, dword ptr [r14 + 32]
	movsxd rdx, dword ptr [r14 + 36]
	mov rdi, qword ptr [r14 + 1088]
	vmovdqa xmmword ptr [rsp + 64], xmm5
	imul rdx, rax
	shl rdx, 2
	test rdi, rdi
	jne .L2c45e
	mov rdi, rdx
	mov qword ptr [rsp + 96], rdx
	vzeroupper
	call qword ptr [rip + malloc_ptr]
	mov rdx, qword ptr [rsp + 96]
	mov rdi, rax
	mov qword ptr [r14 + 1088], rax
	test rax, rax
	je .L2ce7f
.L2c45e:
	mov rsi, qword ptr [r14 + 1080]
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	vmovdqa ymm6, ymmword ptr [rsp + 128]
	vmovdqa xmm5, xmmword ptr [rsp + 64]
	mov r11d, dword ptr [rsp + 24]
.L2c482:
	vpextrw eax, xmm5, 2
	vpextrw ecx, xmm5, 3
	vpmovzxwd xmm0, xmm5
	vmovdqa xmmword ptr [rsp + 208], xmm0
	test eax, eax
	mov dword ptr [rsp + 96], eax
	mov dword ptr [rsp + 56], ecx
	setne al
	test cx, cx
	setne cl
	and cl, al
	cmp cl, 1
	jne .L2d335
	mov rax, qword ptr [r14]
	movzx eax, byte ptr [rax + rbx]
	mov qword ptr [rsp + 104], rax
	add eax, -9
	cmp al, -7
	jb .L2d335
	movsxd rax, r15d
	mov qword ptr [rsp + 112], 0
	vmovq xmm0, rax
	vpbroadcastq ymm0, xmm0
	vpcmpgtq ymm1, ymm0, ymmword ptr [rip + pictures_block_aed720]
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_aeb800]
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_aed480]
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_ae92e0]
	vpcmpgtq ymm5, ymm0, ymmword ptr [rip + pictures_block_aeada0]
	vpackssdw ymm1, ymm2, ymm1
	vextracti128 xmm2, ymm1, 1
	vpackssdw xmm1, xmm1, xmm2
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_aead80]
	vpshufd xmm1, xmm1, 216
	vpmovzxwd ymm1, xmm1
	vpslld ymm1, ymm1, 31
	vpackssdw ymm2, ymm3, ymm2
	vextracti128 xmm3, ymm2, 1
	vpackssdw xmm2, xmm2, xmm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_ae9900]
	vpshufd xmm2, xmm2, 216
	vpmovzxwd ymm2, xmm2
	vpslld ymm2, ymm2, 31
	vpackssdw ymm3, ymm4, ymm3
	vextracti128 xmm4, ymm3, 1
	vpackssdw xmm3, xmm3, xmm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_aecde0]
	vpshufd xmm3, xmm3, 216
	vpmovzxwd ymm3, xmm3
	vpslld ymm3, ymm3, 31
	vpackssdw ymm4, ymm5, ymm4
	vextracti128 xmm5, ymm4, 1
	vpackssdw xmm4, xmm4, xmm5
	vpmaskmovd ymm5, ymm1, ymmword ptr [r12]
	vpshufd xmm4, xmm4, 216
	vpmovzxwd ymm4, xmm4
	vpslld ymm4, ymm4, 31
	vblendvps ymm1, ymm6, ymm5, ymm1
	vpmaskmovd ymm5, ymm2, ymmword ptr [r12 + 32]
	vblendvps ymm2, ymm6, ymm5, ymm2
	vpmaskmovd ymm5, ymm3, ymmword ptr [r12 + 64]
	vblendvps ymm3, ymm6, ymm5, ymm3
	vpmaskmovd ymm5, ymm4, ymmword ptr [r12 + 96]
	vmovups ymmword ptr [rsp + 224], ymm1
	vmovups ymmword ptr [rsp + 256], ymm2
	vpcmpgtq ymm1, ymm0, ymmword ptr [rip + pictures_block_ae7ea0]
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_aea480]
	vmovups ymmword ptr [rsp + 288], ymm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_ae9920]
	vpackssdw ymm1, ymm2, ymm1
	vextracti128 xmm2, ymm1, 1
	vpackssdw xmm1, xmm1, xmm2
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_ae8780]
	vpshufd xmm1, xmm1, 216
	vpmovzxwd ymm1, xmm1
	vpslld ymm1, ymm1, 31
	vpackssdw ymm2, ymm3, ymm2
	vextracti128 xmm3, ymm2, 1
	vpackssdw xmm2, xmm2, xmm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_ae90a0]
	vpshufd xmm2, xmm2, 216
	vpmovzxwd ymm2, xmm2
	vpslld ymm2, ymm2, 31
	vblendvps ymm4, ymm6, ymm5, ymm4
	vpcmpgtq ymm5, ymm0, ymmword ptr [rip + pictures_block_ae8d40]
	vmovups ymmword ptr [rsp + 320], ymm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_aea4a0]
	vpackssdw ymm3, ymm4, ymm3
	vextracti128 xmm4, ymm3, 1
	vpackssdw xmm3, xmm3, xmm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_ae9940]
	vpshufd xmm3, xmm3, 216
	vpmovzxwd ymm3, xmm3
	vpslld ymm3, ymm3, 31
	vpackssdw ymm4, ymm5, ymm4
	vextracti128 xmm5, ymm4, 1
	vpackssdw xmm4, xmm4, xmm5
	vpmaskmovd ymm5, ymm1, ymmword ptr [r12 + 128]
	vpshufd xmm4, xmm4, 216
	vpmovzxwd ymm4, xmm4
	vpslld ymm4, ymm4, 31
	vblendvps ymm1, ymm6, ymm5, ymm1
	vpmaskmovd ymm5, ymm2, ymmword ptr [r12 + 160]
	vblendvps ymm2, ymm6, ymm5, ymm2
	vpmaskmovd ymm5, ymm3, ymmword ptr [r12 + 192]
	vblendvps ymm3, ymm6, ymm5, ymm3
	vpmaskmovd ymm5, ymm4, ymmword ptr [r12 + 224]
	vmovups ymmword ptr [rsp + 352], ymm1
	vmovups ymmword ptr [rsp + 384], ymm2
	vpcmpgtq ymm1, ymm0, ymmword ptr [rip + pictures_block_ae8d60]
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_aec7a0]
	vmovups ymmword ptr [rsp + 416], ymm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_ae8200]
	vpackssdw ymm1, ymm2, ymm1
	vextracti128 xmm2, ymm1, 1
	vpackssdw xmm1, xmm1, xmm2
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_ae8460]
	vpshufd xmm1, xmm1, 216
	vpmovzxwd ymm1, xmm1
	vpslld ymm1, ymm1, 31
	vpackssdw ymm2, ymm3, ymm2
	vextracti128 xmm3, ymm2, 1
	vpackssdw xmm2, xmm2, xmm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_ae9640]
	vpshufd xmm2, xmm2, 216
	vpmovzxwd ymm2, xmm2
	vpslld ymm2, ymm2, 31
	vblendvps ymm4, ymm6, ymm5, ymm4
	vpcmpgtq ymm5, ymm0, ymmword ptr [rip + pictures_block_ae8a20]
	vmovups ymmword ptr [rsp + 448], ymm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_ae9f80]
	vpackssdw ymm3, ymm4, ymm3
	vextracti128 xmm4, ymm3, 1
	vpackssdw xmm3, xmm3, xmm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_ae9660]
	vpshufd xmm3, xmm3, 216
	vpmovzxwd ymm3, xmm3
	vpslld ymm3, ymm3, 31
	vpackssdw ymm4, ymm5, ymm4
	vextracti128 xmm5, ymm4, 1
	vpackssdw xmm4, xmm4, xmm5
	vpmaskmovd ymm5, ymm1, ymmword ptr [r12 + 256]
	vpshufd xmm4, xmm4, 216
	vpmovzxwd ymm4, xmm4
	vpslld ymm4, ymm4, 31
	vblendvps ymm1, ymm6, ymm5, ymm1
	vpmaskmovd ymm5, ymm2, ymmword ptr [r12 + 288]
	vblendvps ymm2, ymm6, ymm5, ymm2
	vpmaskmovd ymm5, ymm3, ymmword ptr [r12 + 320]
	vblendvps ymm3, ymm6, ymm5, ymm3
	vpmaskmovd ymm5, ymm4, ymmword ptr [r12 + 352]
	vmovups ymmword ptr [rsp + 480], ymm1
	vmovups ymmword ptr [rsp + 512], ymm2
	vpcmpgtq ymm1, ymm0, ymmword ptr [rip + pictures_block_ae9fa0]
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_aecb60]
	vmovups ymmword ptr [rsp + 544], ymm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_aed740]
	vpackssdw ymm1, ymm2, ymm1
	vextracti128 xmm2, ymm1, 1
	vpackssdw xmm1, xmm1, xmm2
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_ae87a0]
	vpshufd xmm1, xmm1, 216
	vpmovzxwd ymm1, xmm1
	vpslld ymm1, ymm1, 31
	vpackssdw ymm2, ymm3, ymm2
	vextracti128 xmm3, ymm2, 1
	vpackssdw xmm2, xmm2, xmm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_aeadc0]
	vpshufd xmm2, xmm2, 216
	vpmovzxwd ymm2, xmm2
	vpslld ymm2, ymm2, 31
	vblendvps ymm4, ymm6, ymm5, ymm4
	vpcmpgtq ymm5, ymm0, ymmword ptr [rip + pictures_block_aebdc0]
	vmovups ymmword ptr [rsp + 576], ymm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_aeb3a0]
	vpackssdw ymm3, ymm4, ymm3
	vextracti128 xmm4, ymm3, 1
	vpackssdw xmm3, xmm3, xmm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_aebbc0]
	vpshufd xmm3, xmm3, 216
	vpmovzxwd ymm3, xmm3
	vpslld ymm3, ymm3, 31
	vpackssdw ymm4, ymm5, ymm4
	vextracti128 xmm5, ymm4, 1
	vpackssdw xmm4, xmm4, xmm5
	vpmaskmovd ymm5, ymm1, ymmword ptr [r12 + 384]
	vpshufd xmm4, xmm4, 216
	vpmovzxwd ymm4, xmm4
	vpslld ymm4, ymm4, 31
	vblendvps ymm1, ymm6, ymm5, ymm1
	vpmaskmovd ymm5, ymm2, ymmword ptr [r12 + 416]
	vblendvps ymm2, ymm6, ymm5, ymm2
	vpmaskmovd ymm5, ymm3, ymmword ptr [r12 + 448]
	vblendvps ymm3, ymm6, ymm5, ymm3
	vpmaskmovd ymm5, ymm4, ymmword ptr [r12 + 480]
	vmovups ymmword ptr [rsp + 608], ymm1
	vmovups ymmword ptr [rsp + 640], ymm2
	vpcmpgtq ymm1, ymm0, ymmword ptr [rip + pictures_block_aea820]
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_aec7c0]
	vmovups ymmword ptr [rsp + 672], ymm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_aed760]
	vpackssdw ymm1, ymm2, ymm1
	vextracti128 xmm2, ymm1, 1
	vpackssdw xmm1, xmm1, xmm2
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_ae90c0]
	vpshufd xmm1, xmm1, 216
	vpmovzxwd ymm1, xmm1
	vpslld ymm1, ymm1, 31
	vpackssdw ymm2, ymm3, ymm2
	vextracti128 xmm3, ymm2, 1
	vpackssdw xmm2, xmm2, xmm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_aed4a0]
	vpshufd xmm2, xmm2, 216
	vpmovzxwd ymm2, xmm2
	vpslld ymm2, ymm2, 31
	vblendvps ymm4, ymm6, ymm5, ymm4
	vpcmpgtq ymm5, ymm0, ymmword ptr [rip + pictures_block_aec7e0]
	vmovups ymmword ptr [rsp + 704], ymm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_aed780]
	vpackssdw ymm3, ymm4, ymm3
	vextracti128 xmm4, ymm3, 1
	vpackssdw xmm3, xmm3, xmm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_ae7ec0]
	vpshufd xmm3, xmm3, 216
	vpmovzxwd ymm3, xmm3
	vpslld ymm3, ymm3, 31
	vpackssdw ymm4, ymm5, ymm4
	vextracti128 xmm5, ymm4, 1
	vpackssdw xmm4, xmm4, xmm5
	vpmaskmovd ymm5, ymm1, ymmword ptr [r12 + 512]
	vpshufd xmm4, xmm4, 216
	vpmovzxwd ymm4, xmm4
	vpslld ymm4, ymm4, 31
	vblendvps ymm1, ymm6, ymm5, ymm1
	vpmaskmovd ymm5, ymm2, ymmword ptr [r12 + 544]
	vblendvps ymm2, ymm6, ymm5, ymm2
	vpmaskmovd ymm5, ymm3, ymmword ptr [r12 + 576]
	vblendvps ymm3, ymm6, ymm5, ymm3
	vpmaskmovd ymm5, ymm4, ymmword ptr [r12 + 608]
	vmovups ymmword ptr [rsp + 736], ymm1
	vmovups ymmword ptr [rsp + 768], ymm2
	vpcmpgtq ymm1, ymm0, ymmword ptr [rip + pictures_block_aec080]
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_aeb3c0]
	vmovups ymmword ptr [rsp + 800], ymm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_ae9300]
	vpackssdw ymm1, ymm2, ymm1
	vextracti128 xmm2, ymm1, 1
	vpackssdw xmm1, xmm1, xmm2
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_ae8a40]
	vpshufd xmm1, xmm1, 216
	vpmovzxwd ymm1, xmm1
	vpslld ymm1, ymm1, 31
	vpackssdw ymm2, ymm3, ymm2
	vextracti128 xmm3, ymm2, 1
	vpackssdw xmm2, xmm2, xmm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_aed7a0]
	vpshufd xmm2, xmm2, 216
	vpmovzxwd ymm2, xmm2
	vpslld ymm2, ymm2, 31
	vblendvps ymm4, ymm6, ymm5, ymm4
	vpcmpgtq ymm5, ymm0, ymmword ptr [rip + pictures_block_aea4c0]
	vmovups ymmword ptr [rsp + 832], ymm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_ae8480]
	vpackssdw ymm3, ymm4, ymm3
	vextracti128 xmm4, ymm3, 1
	vpackssdw xmm3, xmm3, xmm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_ae9680]
	vpshufd xmm3, xmm3, 216
	vpmovzxwd ymm3, xmm3
	vpslld ymm3, ymm3, 31
	vpackssdw ymm4, ymm5, ymm4
	vextracti128 xmm5, ymm4, 1
	vpackssdw xmm4, xmm4, xmm5
	vpmaskmovd ymm5, ymm1, ymmword ptr [r12 + 640]
	vpshufd xmm4, xmm4, 216
	vpmovzxwd ymm4, xmm4
	vpslld ymm4, ymm4, 31
	vblendvps ymm1, ymm6, ymm5, ymm1
	vpmaskmovd ymm5, ymm2, ymmword ptr [r12 + 672]
	vblendvps ymm2, ymm6, ymm5, ymm2
	vpmaskmovd ymm5, ymm3, ymmword ptr [r12 + 704]
	vblendvps ymm3, ymm6, ymm5, ymm3
	vpmaskmovd ymm5, ymm4, ymmword ptr [r12 + 736]
	vmovups ymmword ptr [rsp + 864], ymm1
	vmovups ymmword ptr [rsp + 896], ymm2
	vpcmpgtq ymm1, ymm0, ymmword ptr [rip + pictures_block_ae9320]
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_ae8a60]
	vmovups ymmword ptr [rsp + 928], ymm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_ae8a80]
	vpackssdw ymm1, ymm2, ymm1
	vextracti128 xmm2, ymm1, 1
	vpackssdw xmm1, xmm1, xmm2
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_aece00]
	vpshufd xmm1, xmm1, 216
	vpmovzxwd ymm1, xmm1
	vpslld ymm1, ymm1, 31
	vpackssdw ymm2, ymm3, ymm2
	vextracti128 xmm3, ymm2, 1
	vpackssdw xmm2, xmm2, xmm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_aeade0]
	vpshufd xmm2, xmm2, 216
	vpmovzxwd ymm2, xmm2
	vpslld ymm2, ymm2, 31
	vblendvps ymm4, ymm6, ymm5, ymm4
	vpcmpgtq ymm5, ymm0, ymmword ptr [rip + pictures_block_aec0a0]
	vmovups ymmword ptr [rsp + 960], ymm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_ae7ee0]
	vpackssdw ymm3, ymm4, ymm3
	vextracti128 xmm4, ymm3, 1
	vpackssdw xmm3, xmm3, xmm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_aeb3e0]
	vpshufd xmm3, xmm3, 216
	vpmovzxwd ymm3, xmm3
	vpslld ymm3, ymm3, 31
	vpackssdw ymm4, ymm5, ymm4
	vextracti128 xmm5, ymm4, 1
	vpackssdw xmm4, xmm4, xmm5
	vpmaskmovd ymm5, ymm1, ymmword ptr [r12 + 768]
	vpshufd xmm4, xmm4, 216
	vpmovzxwd ymm4, xmm4
	vpslld ymm4, ymm4, 31
	vblendvps ymm1, ymm6, ymm5, ymm1
	vpmaskmovd ymm5, ymm2, ymmword ptr [r12 + 800]
	vblendvps ymm2, ymm6, ymm5, ymm2
	vpmaskmovd ymm5, ymm3, ymmword ptr [r12 + 832]
	vblendvps ymm3, ymm6, ymm5, ymm3
	vpmaskmovd ymm5, ymm4, ymmword ptr [r12 + 864]
	vmovups ymmword ptr [rsp + 992], ymm1
	vmovups ymmword ptr [rsp + 1024], ymm2
	vpcmpgtq ymm1, ymm0, ymmword ptr [rip + pictures_block_ae90e0]
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_ae9fc0]
	vmovups ymmword ptr [rsp + 1056], ymm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_ae96a0]
	vpackssdw ymm1, ymm2, ymm1
	vextracti128 xmm2, ymm1, 1
	vpackssdw xmm1, xmm1, xmm2
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_aebde0]
	vpshufd xmm1, xmm1, 216
	vpmovzxwd ymm1, xmm1
	vpslld ymm1, ymm1, 31
	vpackssdw ymm2, ymm3, ymm2
	vextracti128 xmm3, ymm2, 1
	vpackssdw xmm2, xmm2, xmm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_aed140]
	vpshufd xmm2, xmm2, 216
	vpmovzxwd ymm2, xmm2
	vpslld ymm2, ymm2, 31
	vblendvps ymm4, ymm6, ymm5, ymm4
	vmovups ymmword ptr [rsp + 1088], ymm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_aec800]
	vpmaskmovd ymm7, ymm1, ymmword ptr [r12 + 896]
	vpmaskmovd ymm5, ymm2, ymmword ptr [r12 + 928]
	vpackssdw ymm3, ymm4, ymm3
	vextracti128 xmm4, ymm3, 1
	vpackssdw xmm3, xmm3, xmm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_ae8d80]
	vpcmpgtq ymm0, ymm0, ymmword ptr [rip + pictures_block_aec300]
	vpshufd xmm3, xmm3, 216
	vpmovzxwd ymm3, xmm3
	vpslld ymm3, ymm3, 31
	vpackssdw ymm0, ymm0, ymm4
	vextracti128 xmm4, ymm0, 1
	vpackssdw xmm0, xmm0, xmm4
	vpshufd xmm0, xmm0, 216
	vpmovzxwd ymm0, xmm0
	vpslld ymm0, ymm0, 31
	vblendvps ymm1, ymm6, ymm7, ymm1
	vpmaskmovd ymm7, ymm3, ymmword ptr [r12 + 960]
	vblendvps ymm2, ymm6, ymm5, ymm2
	vpmaskmovd ymm5, ymm0, ymmword ptr [r12 + 992]
	vmovups ymmword ptr [rsp + 1120], ymm1
	vmovups ymmword ptr [rsp + 1152], ymm2
	vblendvps ymm3, ymm6, ymm7, ymm3
	vblendvps ymm0, ymm6, ymm5, ymm0
	vmovups ymmword ptr [rsp + 1184], ymm3
	vmovups ymmword ptr [rsp + 1216], ymm0
	mov r15, qword ptr [r14 + 8]
	cmp r13, r15
	jae .L2ce93
	xor ebx, ebx
	jmp .L2ce1e
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L2cdf0:
	add rax, rbx
	add rsi, r13
	mov rdx, r15
	mov rdi, rax
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov r8, qword ptr [rsp + 88]
	add r13, r15
	mov r15, qword ptr [r14 + 8]
	mov r11d, dword ptr [rsp + 24]
	mov rbx, r8
	cmp r13, r15
	jae .L2ce96
.L2ce1e:
	mov rsi, qword ptr [r14]
	movzx eax, byte ptr [rsi + r13]
	test rax, rax
	je .L2ce89
	inc r13
	sub r15, r13
	cmp r15, rax
	cmovae r15, rax
	mov rax, qword ptr [r14 + 1096]
	lea rcx, [r15 + rbx]
	mov qword ptr [rsp + 88], rcx
	cmp rcx, qword ptr [r14 + 1104]
	jbe .L2cdf0
	lea rsi, [rcx + rcx]
	mov rdi, rax
	mov r12, rsi
	vzeroupper
	call qword ptr [rip + realloc_ptr]
	test rax, rax
	je .L2ce8e
	mov qword ptr [r14 + 1096], rax
	mov qword ptr [r14 + 1104], r12
	mov rsi, qword ptr [r14]
	jmp .L2cdf0
.L2ce7f:
	mov eax, 4294967292
	jmp .L2d374
.L2ce89:
	mov r8, rbx
	jmp .L2ce96
.L2ce8e:
	mov r11d, dword ptr [rsp + 24]
.L2ce93:
	xor r8d, r8d
.L2ce96:
	mov rcx, qword ptr [rsp + 104]
	mov eax, 1
	mov r13d, dword ptr [rsp + 96]
	mov rdx, qword ptr [r14 + 1096]
	mov r10d, 4294967295
	xor r9d, r9d
	xor ebx, ebx
	xor r12d, r12d
	mov dword ptr [rsp + 128], 0
	mov qword ptr [rsp + 88], r8
	shlx eax, eax, ecx
	inc ecx
	mov qword ptr [rsp + 184], rdx
	lea esi, [rax + 1]
	lea edi, [rax + 2]
	mov qword ptr [rsp + 48], rax
	mov eax, r13d
	mov qword ptr [rsp + 104], rcx
	mov r15d, ecx
	xor ecx, ecx
	mov dword ptr [rsp + 124], esi
	mov esi, dword ptr [rsp + 56]
	mov dword ptr [rsp + 120], edi
	mov dword ptr [rsp + 36], edi
	xor edi, edi
	imul rsi, rax
	mov eax, r11d
	mov qword ptr [rsp + 168], rax
	mov qword ptr [rsp + 64], rsi
	xor esi, esi
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L2cf20:
	cmp edi, r15d
	jge .L2cf42
	cmp rcx, r8
	jae .L2d2c0
	movzx eax, byte ptr [rdx + rcx]
	inc rcx
	shlx rax, rax, rdi
	add edi, 8
	or r12, rax
	jmp .L2cf20
.L2cf42:
	bzhi eax, r12d, r15d
	cmp eax, dword ptr [rsp + 124]
	je .L2d2c0
	cmp eax, dword ptr [rsp + 48]
	jne .L2cf7d
	mov eax, dword ptr [rsp + 120]
	mov r10d, dword ptr [rsp + 128]
	mov rdx, rbx
	mov dword ptr [rsp + 36], eax
	mov rax, qword ptr [rsp + 104]
	mov dword ptr [rsp + 28], eax
	mov eax, 4294967295
	jmp .L2d28f
.L2cf7d:
	mov dword ptr [rsp + 32], eax
	test r10d, r10d
	js .L2d0ad
	mov edx, dword ptr [rsp + 36]
	cmp eax, edx
	jg .L2d2c0
	cmp edx, 4096
	jb .L2cfa8
	cmp dword ptr [rsp + 32], edx
	je .L2d2c0
.L2cfa8:
	mov eax, dword ptr [rsp + 32]
	mov dword ptr [rsp + 28], r10d
	xor r8d, r8d
	mov r10d, eax
	cmp eax, edx
	jne .L2cfd4
	mov eax, dword ptr [rsp + 128]
	mov r10d, dword ptr [rsp + 28]
	mov r8d, 1
	mov byte ptr [r14 + 13420], al
.L2cfd4:
	mov dword ptr [rsp + 20], r10d
	cmp r10d, dword ptr [rsp + 48]
	jl .L2d033
	mov edx, dword ptr [rsp + 20]
	mov eax, r8d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2cff0:
	mov edx, edx
	lea r8, [rax + 1]
	movzx r10d, byte ptr [r14 + rdx + 9324]
	mov byte ptr [r14 + rax + 13420], r10b
	movzx edx, word ptr [r14 + 2*rdx + 1132]
	cmp dword ptr [rsp + 48], edx
	ja .L2d021
	cmp rax, 4095
	mov rax, r8
	jb .L2cff0
.L2d021:
	cmp dword ptr [rsp + 48], edx
	jbe .L2d2c0
	mov dword ptr [rsp + 20], edx
	mov edx, dword ptr [rsp + 36]
.L2d033:
	mov r10d, dword ptr [rsp + 20]
	mov eax, r8d
	inc r8d
	mov byte ptr [r14 + rax + 13420], r10b
	cmp edx, 4095
	ja .L2d0c8
	mov eax, edx
	mov dword ptr [rsp + 20], r10d
	inc edx
	mov qword ptr [rsp + 128], rax
	mov eax, dword ptr [rsp + 28]
	mov dword ptr [rsp + 36], edx
	mov r10, qword ptr [rsp + 128]
	mov word ptr [r14 + 2*r10 + 1132], ax
	mov rax, qword ptr [rsp + 128]
	mov r10d, dword ptr [rsp + 20]
	mov byte ptr [r14 + rax + 9324], r10b
	mov eax, 1
	shlx eax, eax, r15d
	cmp edx, eax
	sete al
	cmp r15d, 12
	setl dl
	and dl, al
	movzx eax, dl
	add eax, r15d
	jmp .L2d0cb
.L2d0ad:
	cmp eax, dword ptr [rsp + 48]
	jae .L2d2c0
	mov byte ptr [r14 + 13420], al
	mov dword ptr [rsp + 20], eax
	mov r8d, 1
.L2d0c8:
	mov eax, r15d
.L2d0cb:
	mov qword ptr [rsp + 128], r15
	mov dword ptr [rsp + 28], eax
	jmp .L2d103
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L2d0e0:
	mov r15, qword ptr [rsp + 128]
	inc esi
	xor r9d, r9d
.L2d0ed:
	movsxd rbx, r11d
	mov r11d, dword ptr [rsp + 24]
	add rbx, rdx
	cmp rbx, qword ptr [rsp + 64]
	jae .L2d27e
.L2d103:
	mov rdx, rbx
	test r8d, r8d
	je .L2d281
	mov eax, r13d
	mov r11, qword ptr [rsp + 64]
	sub eax, r9d
	cmp eax, r8d
	cmovge eax, r8d
	cdqe
	sub r11, rdx
	cmp r11, rax
	cmovae r11, rax
	test r11d, r11d
	jle .L2d184
	movsxd rax, r8d
	lea r10, [r14 + 13419]
	mov ebx, r11d
	movsxd r13, r9d
	xor r15d, r15d
	add rax, r10
	lea r10, [r14 + 17520]
	and ebx, 2147483647
	add r13, r10
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2d160:
	movzx r10d, byte ptr [rax]
	dec rax
	mov byte ptr [r13 + r15], r10b
	inc r15
	cmp rbx, r15
	jne .L2d160
	sub r8d, r15d
	mov r13d, dword ptr [rsp + 96]
	mov r15, qword ptr [rsp + 128]
.L2d184:
	add r9d, r11d
	cmp r9d, r13d
	jne .L2d0ed
	movsxd rax, esi
	add rax, qword ptr [rsp + 176]
	cmp eax, dword ptr [r14 + 36]
	jge .L2d210
	mov r9d, dword ptr [r14 + 32]
	cmp r9d, dword ptr [rsp + 24]
	jle .L2d210
	imul rax, r9
	sub r9d, dword ptr [rsp + 24]
	mov r10, qword ptr [rsp + 168]
	shl rax, 2
	add rax, qword ptr [r14 + 1080]
	cmp r13d, r9d
	cmovl r9d, r13d
	xor ebx, ebx
	lea rax, [rax + 4*r10]
	jmp .L2d1e8
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2d1e0:
	inc rbx
	cmp r9, rbx
	je .L2d210
.L2d1e8:
	lea r10, [r14 + 17520]
	movzx r15d, byte ptr [r10 + rbx]
	cmp dword ptr [rsp + 40], r15d
	je .L2d1e0
	mov r10d, dword ptr [rsp + 4*r15 + 224]
	mov dword ptr [rax + 4*rbx], r10d
	jmp .L2d1e0
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L2d210:
	test byte ptr [rsp + 200], 64
	je .L2d0e0
	mov rbx, qword ptr [rsp + 112]
	lea r9, [rip + pictures_data_aee298]
	mov r10d, dword ptr [rsp + 56]
	mov r15, qword ptr [rsp + 128]
	movsxd rax, ebx
	movzx r9d, byte ptr [rax + r9]
	add esi, r9d
	xor r9d, r9d
	cmp esi, r10d
	jl .L2d0ed
	cmp ebx, 2
	jg .L2d0ed
	lea rbx, [rip + pictures_data_aedcb4]
	.byte 0x66,0x90
.L2d260:
	movzx esi, byte ptr [rax + rbx + 1]
	cmp rax, 1
	lea rax, [rax + 1]
	jg .L2d274
	cmp r10d, esi
	jbe .L2d260
.L2d274:
	mov qword ptr [rsp + 112], rax
	jmp .L2d0ed
.L2d27e:
	mov rdx, rbx
.L2d281:
	mov r8, qword ptr [rsp + 88]
	mov eax, dword ptr [rsp + 32]
	mov r10d, dword ptr [rsp + 20]
.L2d28f:
	shrx r12, r12, r15
	sub edi, r15d
	mov r15d, dword ptr [rsp + 28]
	mov dword ptr [rsp + 128], r10d
	mov rbx, rdx
	mov r10d, eax
	mov r15d, r15d
	cmp rdx, qword ptr [rsp + 64]
	mov rdx, qword ptr [rsp + 184]
	jb .L2cf20
.L2d2c0:
	test r9d, r9d
	je .L2d335
	movsxd rax, esi
	add rax, qword ptr [rsp + 176]
	cmp eax, dword ptr [r14 + 36]
	jge .L2d335
	mov ecx, dword ptr [r14 + 32]
	cmp ecx, r11d
	jle .L2d335
	mov edx, ecx
	sub edx, r11d
	cmp r9d, edx
	cmovl edx, r9d
	test edx, edx
	jle .L2d335
	imul rcx, rax
	mov rax, qword ptr [rsp + 168]
	shl rcx, 2
	add rcx, qword ptr [r14 + 1080]
	lea rax, [rcx + 4*rax]
	mov ecx, edx
	xor edx, edx
	jmp .L2d318
.L2d310:
	inc rdx
	cmp rcx, rdx
	je .L2d335
.L2d318:
	lea rsi, [r14 + 17520]
	movzx esi, byte ptr [rsi + rdx]
	cmp dword ptr [rsp + 40], esi
	je .L2d310
	mov esi, dword ptr [rsp + 4*rsi + 224]
	mov dword ptr [rax + 4*rdx], esi
	jmp .L2d310
.L2d335:
	vmovdqa xmm0, xmmword ptr [rsp + 208]
	mov eax, dword ptr [rsp + 44]
	mov ecx, dword ptr [rsp + 60]
	mov rdx, qword ptr [rsp + 192]
	mov dword ptr [r14 + 1112], eax
	mov eax, 100
	vmovdqu xmmword ptr [r14 + 1116], xmm0
	inc dword ptr [r14 + 48]
	cmp ecx, 20
	cmovae eax, ecx
	mov dword ptr [rdx], eax
	mov eax, 1
.L2d374:
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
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
	.size gif_decode_next_frame, . - gif_decode_next_frame
.endif

// Resets one picture slot and writes its new state to the menu.
.ifndef FROM_C_publish_picture_slot
	.section .text.publish_picture_slot,"ax",@progbits
	.globl publish_picture_slot
	.type publish_picture_slot,@function
publish_picture_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov eax, edi
	lea r13, [rip + data_36beea0]
	mov r15d, edi
	mov ebx, edx
	mov r14d, esi
	imul r12, rax, 224
	lea rdi, [r12 + r13 + 8376]
	call close_gif_animation
	lea eax, [r15 + 8*r15]
	mov dword ptr [r12 + r13 + 8560], 3
	mov dword ptr [r12 + r13 + 8564], ebx
	mov dword ptr [r12 + r13 + 8568], r14d
	lea rdx, [r12 + r13 + 8560]
	lea eax, [rax + 2*rax]
	mov rcx, qword ptr [rip + header_video_address]
	add eax, r15d
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rsi, [rax + rcx + 4120]
	je .L2d42c
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 28
	mov ecx, 1
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp copy_game_memory_direct
.L2d42c:
	mov edi, dword ptr [rip + pid]
	mov ecx, 28
	add rsp, 8
	pop rbx
	pop r12
	pop r13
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
	.size publish_picture_slot, . - publish_picture_slot
.endif

// Parses a GIF header and allocates the canvas for decoding.
.ifndef FROM_C_gif_open
	.section .text.gif_open,"ax",@progbits
	.globl gif_open
	.type gif_open,@function
gif_open:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdx
	mov r15, rsi
	mov rbx, rdi
	add rdi, 16
	mov edx, 83040
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov qword ptr [rbx], r15
	mov qword ptr [rbx + 8], r14
	mov dword ptr [rbx + 44], 600
	cmp r14, 13
	jb .L2d491
	cmp dword ptr [r15], 944130375
	je .L2d4a4
.L2d491:
	mov eax, 4294967295
.L2d496:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L2d4a4:
	movzx eax, byte ptr [r15 + 4]
	cmp eax, 57
	je .L2d4b3
	cmp eax, 55
	jne .L2d491
.L2d4b3:
	cmp byte ptr [r15 + 5], 97
	jne .L2d491
	movzx ecx, word ptr [r15 + 6]
	mov edi, 13
	mov dword ptr [rbx + 32], ecx
	movzx edx, word ptr [r15 + 8]
	mov dword ptr [rbx + 36], edx
	movzx r9d, byte ptr [r15 + 10]
	test r9b, r9b
	jns .L2d624
	and r9d, 7
	mov eax, 2
	shlx esi, eax, r9d
	mov eax, 6
	shlx rax, rax, r9
	mov dword ptr [rbx + 1076], esi
	add rax, 13
	cmp r14, rax
	jb .L2d491
	lea rax, [rbx + 52]
	mov esi, esi
	cmp r9b, 3
	jb .L2d535
	inc r9b
	mov edi, 3
	lea r8, [r15 + 13]
	shlx rdi, rdi, r9
	lea rdi, [r15 + rdi + 13]
	cmp rax, rdi
	jae .L2d53c
	lea rdi, [rbx + 4*rsi + 52]
	cmp r8, rdi
	jae .L2d53c
.L2d535:
	xor edi, edi
	jmp .L2d5e2
.L2d53c:
	vmovq xmm0, qword ptr [rip + pictures_long_ab8880]
	vmovq xmm1, qword ptr [rip + pictures_long_ab8890]
	vpbroadcastd ymm2, dword ptr [rip + pictures_int_aedd88]
	mov rdi, rsi
	xor r9d, r9d
	or rdi, -8
	add rdi, rsi
.L2d562:
	movzx r10d, word ptr [r8]
	vmovdqu xmm4, xmmword ptr [r8 + 2]
	vmovq xmm5, qword ptr [r8 + 18]
	vmovd xmm3, r10d
	vpinsrw xmm3, xmm3, word ptr [r8 + 3], 1
	vpinsrw xmm3, xmm3, word ptr [r8 + 6], 2
	vpshufb xmm4, xmm4, xmm1
	vpshufb xmm5, xmm5, xmm0
	vpor xmm4, xmm4, xmm5
	vpmovzxbd ymm4, xmm4
	vpinsrw xmm3, xmm3, word ptr [r8 + 9], 3
	vpslld ymm4, ymm4, 16
	vpinsrw xmm3, xmm3, word ptr [r8 + 12], 4
	vpinsrw xmm3, xmm3, word ptr [r8 + 15], 5
	vpinsrw xmm3, xmm3, word ptr [r8 + 18], 6
	vpinsrw xmm3, xmm3, word ptr [r8 + 21], 7
	add r8, 24
	vpmovzxwd ymm3, xmm3
	vpblendw ymm3, ymm3, ymm4, 170
	vpor ymm3, ymm3, ymm2
	vmovdqu ymmword ptr [rax + 4*r9], ymm3
	add r9, 8
	cmp rdi, r9
	jne .L2d562
.L2d5e2:
	lea r8, [rdi + 2*rdi]
	lea r8, [r15 + r8 + 15]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L2d5f0:
	movzx r10d, byte ptr [r8]
	movzx r9d, word ptr [r8 - 2]
	add r8, 3
	shl r10d, 16
	or r10d, r9d
	or r10d, 4278190080
	mov dword ptr [rax + 4*rdi], r10d
	inc rdi
	cmp rsi, rdi
	jne .L2d5f0
	mov eax, dword ptr [rbx + 1076]
	lea edi, [rax + 2*rax]
	add rdi, 13
.L2d624:
	test ecx, ecx
	je .L2d491
	test dx, dx
	je .L2d491
	mov eax, 4294967293
	cmp cx, 4096
	ja .L2d496
	cmp dx, 4096
	ja .L2d496
	mov esi, edx
	imul esi, ecx
	cmp esi, 8388608
	ja .L2d496
	mov qword ptr [rbx + 24], rdi
	mov qword ptr [rbx + 16], rdi
	cmp rdi, r14
	jae .L2d491
	xor esi, esi
	mov eax, 3
.L2d679:
	cmp esi, 599
	jg .L2d71e
	movzx r8d, byte ptr [r15 + rdi]
	cmp r8d, 44
	je .L2d6be
	cmp r8d, 33
	jne .L2d711
	add rdi, 2
	cmp rdi, r14
	ja .L2d711
.L2d69f:
	cmp rdi, r14
	jae .L2d711
	movzx r9d, byte ptr [r15 + rdi]
	mov r8, rdi
	lea rdi, [rdi + r9 + 1]
	test r9, r9
	jne .L2d69f
	inc r8
	mov rdi, r8
	jmp .L2d708
.L2d6be:
	lea r8, [rdi + 10]
	cmp r8, r14
	ja .L2d711
	movzx edi, byte ptr [r15 + rdi + 9]
	test dil, dil
	jns .L2d6e1
	and dil, 7
	inc dil
	shlx rdi, rax, rdi
	add r8, rdi
.L2d6e1:
	inc r8
	cmp r8, r14
	jae .L2d711
.L2d6e9:
	cmp r8, r14
	jae .L2d711
	movzx r9d, byte ptr [r15 + r8]
	mov rdi, r8
	lea r8, [r8 + r9 + 1]
	test r9, r9
	jne .L2d6e9
	inc esi
	inc rdi
	mov dword ptr [rbx + 40], esi
.L2d708:
	cmp rdi, r14
	jb .L2d679
.L2d711:
	mov eax, 4294967295
	test esi, esi
	je .L2d496
.L2d71e:
	mov eax, ecx
	mov edi, edx
	mov esi, 4
	imul rdi, rax
	vzeroupper
	call qword ptr [rip + calloc_ptr]
	xor ecx, ecx
	test rax, rax
	mov qword ptr [rbx + 1080], rax
	setne cl
	lea eax, [4*rcx - 4]
	jmp .L2d496
	int3
	.size gif_open, . - gif_open
.endif

// Decodes a PNG, JPEG or other picture from memory into RGBA pixels.
.ifndef FROM_C_decode_picture_file
	.section .text.decode_picture_file,"ax",@progbits
	.globl decode_picture_file
	.type decode_picture_file,@function
decode_picture_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 112
	mov rax, rsi
	mov rsi, rdi
	mov dword ptr [r8], 2
	cmp rax, 9
	jb .L2d834
	movabs rdi, 727905341920923785
	cmp qword ptr [rsi], rdi
	jne .L2d83e
	vpxor xmm0, xmm0, xmm0
	mov r12, rdx
	lea rdi, [rbp - 144]
	mov rdx, rax
	mov r15, rcx
	mov qword ptr [rbp - 48], 0
	mov r14, r8
	vmovdqu ymmword ptr [rbp - 144], ymm0
	vmovdqu ymmword ptr [rbp - 80], ymm0
	vmovdqu ymmword ptr [rbp - 112], ymm0
	mov dword ptr [rbp - 136], 1
	mov dword ptr [r8], 4
	vzeroupper
	.byte 0x67,0xe8,0x2c,0x4b,0x11,0x00
	test eax, eax
	je .L2de48
	mov eax, dword ptr [rbp - 132]
	mov edi, dword ptr [rbp - 128]
	lea ecx, [rax - 4097]
	lea edx, [rdi - 4097]
	cmp ecx, 4294963200
	setb cl
	cmp edx, 4294963200
	setb dl
	imul edi, eax
	or dl, cl
	cmp edi, 8388609
	setae al
	or al, dl
	cmp al, 1
	jne .L2d938
	lea rdi, [rbp - 144]
	.byte 0x67,0xe8,0x68,0x2c,0x11,0x00
	mov dword ptr [r14], 3
	jmp .L2de48
.L2d834:
	cmp rax, 4
	jb .L2de48
.L2d83e:
	cmp byte ptr [rsi], -1
	jne .L2de48
	cmp byte ptr [rsi + 1], -40
	jne .L2de48
	mov dword ptr [rbp - 144], 0
	cmp rax, 2147483647
	jae .L2d9a0
	lea r9, [rbp - 144]
	mov rdi, rsi
	mov rbx, r8
	mov esi, eax
	mov r15, rdx
	mov r14, rcx
	mov r8, r9
	.byte 0x67,0xe8,0xab,0x14,0x0d,0x00
	mov edx, dword ptr [rbp - 144]
	xor esi, esi
	mov ecx, 5
	cmp edx, -3
	setne sil
	add esi, 3
	cmp edx, -2
	cmovne ecx, esi
	mov dword ptr [rbx], ecx
	test rax, rax
	je .L2de48
	movsxd rsi, dword ptr [r15]
	mov rcx, rbx
	mov edx, 3
	cmp rsi, 4096
	jg .L2de3d
	movsxd r14, dword ptr [r14]
	cmp r14, 4096
	jg .L2de3d
	imul r14, rsi
	mov r15, rax
	lea rdi, [4*r14]
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L2de32
	mov rdi, r15
	test r14, r14
	je .L2d921
	xor ecx, ecx
	mov rdx, rdi
.L2d900:
	movzx esi, byte ptr [rdx + 2]
	mov byte ptr [rax + 4*rcx + 2], sil
	movzx esi, word ptr [rdx]
	add rdx, 3
	mov word ptr [rax + 4*rcx], si
	mov byte ptr [rax + 4*rcx + 3], -1
	inc rcx
	cmp r14, rcx
	jne .L2d900
.L2d921:
	mov r14, rax
	call qword ptr [rip + free_ptr]
	mov rax, r14
	mov dword ptr [rbx], 0
	jmp .L2de4a
.L2d938:
	shl edi, 2
	mov dword ptr [rbp - 124], 3
	call qword ptr [rip + malloc_ptr]
	lea rdi, [rbp - 144]
	test rax, rax
	je .L2d9ac
	xor esi, esi
	mov rdx, rax
	xor ecx, ecx
	xor r8d, r8d
	mov rbx, rax
	.byte 0x67,0xe8,0xb9,0x4a,0x11,0x00
	test eax, eax
	je .L2d9be
	mov eax, dword ptr [rbp - 132]
	mov rdx, r14
	mov dword ptr [r12], eax
	movsxd rax, dword ptr [rbp - 128]
	mov dword ptr [r15], eax
	movsxd rcx, dword ptr [r12]
	imul rcx, rax
	mov rax, rbx
	test rcx, rcx
	je .L2debd
	cmp rcx, 8
	jae .L2d9c6
	xor esi, esi
	jmp .L2de5a
.L2d9a0:
	mov dword ptr [r8], 4
	jmp .L2de48
.L2d9ac:
	.byte 0x67,0xe8,0xde,0x2a,0x11,0x00
	mov dword ptr [r14], 6
	jmp .L2de48
.L2d9be:
	mov rdi, rbx
	jmp .L2de42
.L2d9c6:
	cmp rcx, 16
	jae .L2db6c
	xor esi, esi
.L2d9d2:
	vmovd xmm0, dword ptr [rip + block_ab7310]
	vmovd xmm1, dword ptr [rip + block_ab8530]
	vmovd xmm2, dword ptr [rip + block_ab6bc0]
	vmovd xmm3, dword ptr [rip + block_ab58d0]
	vmovdqa xmm4, xmmword ptr [rip + pictures_block_ab8540]
	vmovdqa xmm5, xmmword ptr [rip + pictures_block_ab6590]
	mov rdi, rsi
	mov rsi, rcx
	and rsi, -8
.L2da0c:
	vmovdqu xmm7, xmmword ptr [rax + 4*rdi]
	vmovdqu xmm8, xmmword ptr [rax + 4*rdi + 16]
	vpshufb xmm6, xmm8, xmm0
	vpshufb xmm9, xmm7, xmm0
	vpshufb xmm10, xmm7, xmm1
	vpshufb xmm11, xmm7, xmm3
	vpshufb xmm7, xmm7, xmm2
	vpunpckldq xmm9, xmm9, xmm6
	vpshufb xmm6, xmm8, xmm1
	vpunpckldq xmm10, xmm10, xmm6
	vpshufb xmm6, xmm8, xmm2
	vpshufb xmm8, xmm8, xmm3
	vpmovzxbw xmm9, xmm9
	vpunpckldq xmm8, xmm11, xmm8
	vpunpckldq xmm6, xmm7, xmm6
	vpmovzxbw xmm8, xmm8
	vpmovzxbw xmm6, xmm6
	vpmullw xmm9, xmm8, xmm9
	vpmullw xmm6, xmm8, xmm6
	vpaddw xmm9, xmm9, xmm4
	vpaddw xmm6, xmm6, xmm4
	vpmulhuw xmm9, xmm9, xmm5
	vpmulhuw xmm6, xmm6, xmm5
	vpsrlw xmm9, xmm9, 7
	vpsrlw xmm6, xmm6, 7
	vpextrb byte ptr [rax + 4*rdi], xmm9, 0
	vpextrb byte ptr [rax + 4*rdi + 4], xmm9, 2
	vpextrb byte ptr [rax + 4*rdi + 8], xmm9, 4
	vpextrb byte ptr [rax + 4*rdi + 12], xmm9, 6
	vpextrb byte ptr [rax + 4*rdi + 16], xmm9, 8
	vpextrb byte ptr [rax + 4*rdi + 20], xmm9, 10
	vpextrb byte ptr [rax + 4*rdi + 24], xmm9, 12
	vpextrb byte ptr [rax + 4*rdi + 28], xmm9, 14
	vpmovzxbw xmm9, xmm10
	vpmullw xmm9, xmm8, xmm9
	vpaddw xmm9, xmm9, xmm4
	vpmulhuw xmm9, xmm9, xmm5
	vpsrlw xmm9, xmm9, 7
	vpextrb byte ptr [rax + 4*rdi + 1], xmm9, 0
	vpextrb byte ptr [rax + 4*rdi + 5], xmm9, 2
	vpextrb byte ptr [rax + 4*rdi + 9], xmm9, 4
	vpextrb byte ptr [rax + 4*rdi + 13], xmm9, 6
	vpextrb byte ptr [rax + 4*rdi + 17], xmm9, 8
	vpextrb byte ptr [rax + 4*rdi + 21], xmm9, 10
	vpextrb byte ptr [rax + 4*rdi + 25], xmm9, 12
	vpextrb byte ptr [rax + 4*rdi + 29], xmm9, 14
	vpextrb byte ptr [rax + 4*rdi + 2], xmm6, 0
	vpextrb byte ptr [rax + 4*rdi + 6], xmm6, 2
	vpextrb byte ptr [rax + 4*rdi + 10], xmm6, 4
	vpextrb byte ptr [rax + 4*rdi + 14], xmm6, 6
	vpextrb byte ptr [rax + 4*rdi + 18], xmm6, 8
	vpextrb byte ptr [rax + 4*rdi + 22], xmm6, 10
	vpextrb byte ptr [rax + 4*rdi + 26], xmm6, 12
	vpextrb byte ptr [rax + 4*rdi + 30], xmm6, 14
	add rdi, 8
	cmp rsi, rdi
	jne .L2da0c
	jmp .L2deb8
.L2db6c:
	vmovdqa ymm0, ymmword ptr [rip + pictures_block_ae9340]
	vmovdqa xmm1, xmmword ptr [rip + block_ab6580]
	vmovdqa ymm2, ymmword ptr [rip + pictures_block_ae9fe0]
	vmovdqa ymm3, ymmword ptr [rip + pictures_block_ae8da0]
	vmovdqa ymm4, ymmword ptr [rip + pictures_block_ae7f00]
	vmovdqa ymm5, ymmword ptr [rip + pictures_block_aec820]
	vmovdqa ymm6, ymmword ptr [rip + pictures_block_aeb400]
	mov rsi, rcx
	xor edi, edi
	and rsi, -16
.L2dbad:
	vmovdqu ymm7, ymmword ptr [rax + 4*rdi]
	vmovdqu ymm10, ymmword ptr [rax + 4*rdi + 32]
	vpshufb ymm8, ymm7, ymm0
	vextracti128 xmm9, ymm8, 1
	vpunpckldq xmm8, xmm8, xmm9
	vpshufb ymm9, ymm10, ymm0
	vpermd ymm9, ymm1, ymm9
	vpblendd xmm11, xmm8, xmm9, 12
	vpshufb ymm8, ymm7, ymm2
	vextracti128 xmm9, ymm8, 1
	vpunpckldq xmm8, xmm8, xmm9
	vpshufb ymm9, ymm10, ymm2
	vpermd ymm9, ymm1, ymm9
	vpblendd xmm8, xmm8, xmm9, 12
	vpshufb ymm9, ymm7, ymm3
	vpshufb ymm7, ymm7, ymm4
	vextracti128 xmm12, ymm9, 1
	vpmovzxbw ymm8, xmm8
	vpunpckldq xmm9, xmm9, xmm12
	vextracti128 xmm12, ymm7, 1
	vpunpckldq xmm7, xmm7, xmm12
	vpshufb ymm12, ymm10, ymm3
	vpshufb ymm10, ymm10, ymm4
	vpermd ymm10, ymm1, ymm10
	vpblendd xmm7, xmm7, xmm10, 12
	vpmovzxbw ymm10, xmm11
	vpermd ymm11, ymm1, ymm12
	vpmovzxbw ymm7, xmm7
	vpblendd xmm9, xmm9, xmm11, 12
	vpmullw ymm10, ymm10, ymm7
	vpmullw ymm8, ymm8, ymm7
	vpaddw ymm10, ymm10, ymm5
	vpaddw ymm8, ymm8, ymm5
	vpmulhuw ymm10, ymm10, ymm6
	vpmulhuw ymm8, ymm8, ymm6
	vpsrlw ymm10, ymm10, 7
	vpsrlw ymm8, ymm8, 7
	vextracti128 xmm12, ymm10, 1
	vpextrb byte ptr [rax + 4*rdi], xmm10, 0
	vpextrb byte ptr [rax + 4*rdi + 4], xmm10, 2
	vpextrb byte ptr [rax + 4*rdi + 8], xmm10, 4
	vpextrb byte ptr [rax + 4*rdi + 12], xmm10, 6
	vpextrb byte ptr [rax + 4*rdi + 16], xmm10, 8
	vpextrb byte ptr [rax + 4*rdi + 20], xmm10, 10
	vpextrb byte ptr [rax + 4*rdi + 24], xmm10, 12
	vpextrb byte ptr [rax + 4*rdi + 28], xmm10, 14
	vextracti128 xmm10, ymm8, 1
	vpextrb byte ptr [rax + 4*rdi + 32], xmm12, 0
	vpextrb byte ptr [rax + 4*rdi + 36], xmm12, 2
	vpextrb byte ptr [rax + 4*rdi + 40], xmm12, 4
	vpextrb byte ptr [rax + 4*rdi + 44], xmm12, 6
	vpextrb byte ptr [rax + 4*rdi + 48], xmm12, 8
	vpextrb byte ptr [rax + 4*rdi + 52], xmm12, 10
	vpextrb byte ptr [rax + 4*rdi + 56], xmm12, 12
	vpextrb byte ptr [rax + 4*rdi + 60], xmm12, 14
	vpextrb byte ptr [rax + 4*rdi + 1], xmm8, 0
	vpextrb byte ptr [rax + 4*rdi + 5], xmm8, 2
	vpextrb byte ptr [rax + 4*rdi + 9], xmm8, 4
	vpextrb byte ptr [rax + 4*rdi + 13], xmm8, 6
	vpextrb byte ptr [rax + 4*rdi + 17], xmm8, 8
	vpextrb byte ptr [rax + 4*rdi + 21], xmm8, 10
	vpextrb byte ptr [rax + 4*rdi + 25], xmm8, 12
	vpextrb byte ptr [rax + 4*rdi + 29], xmm8, 14
	vpmovzxbw ymm8, xmm9
	vpextrb byte ptr [rax + 4*rdi + 33], xmm10, 0
	vpextrb byte ptr [rax + 4*rdi + 37], xmm10, 2
	vpextrb byte ptr [rax + 4*rdi + 41], xmm10, 4
	vpextrb byte ptr [rax + 4*rdi + 45], xmm10, 6
	vpextrb byte ptr [rax + 4*rdi + 49], xmm10, 8
	vpextrb byte ptr [rax + 4*rdi + 53], xmm10, 10
	vpextrb byte ptr [rax + 4*rdi + 57], xmm10, 12
	vpextrb byte ptr [rax + 4*rdi + 61], xmm10, 14
	vpmullw ymm7, ymm8, ymm7
	vpaddw ymm7, ymm7, ymm5
	vpmulhuw ymm7, ymm7, ymm6
	vpsrlw ymm7, ymm7, 7
	vextracti128 xmm8, ymm7, 1
	vpextrb byte ptr [rax + 4*rdi + 2], xmm7, 0
	vpextrb byte ptr [rax + 4*rdi + 6], xmm7, 2
	vpextrb byte ptr [rax + 4*rdi + 10], xmm7, 4
	vpextrb byte ptr [rax + 4*rdi + 14], xmm7, 6
	vpextrb byte ptr [rax + 4*rdi + 18], xmm7, 8
	vpextrb byte ptr [rax + 4*rdi + 22], xmm7, 10
	vpextrb byte ptr [rax + 4*rdi + 26], xmm7, 12
	vpextrb byte ptr [rax + 4*rdi + 30], xmm7, 14
	vpextrb byte ptr [rax + 4*rdi + 34], xmm8, 0
	vpextrb byte ptr [rax + 4*rdi + 38], xmm8, 2
	vpextrb byte ptr [rax + 4*rdi + 42], xmm8, 4
	vpextrb byte ptr [rax + 4*rdi + 46], xmm8, 6
	vpextrb byte ptr [rax + 4*rdi + 50], xmm8, 8
	vpextrb byte ptr [rax + 4*rdi + 54], xmm8, 10
	vpextrb byte ptr [rax + 4*rdi + 58], xmm8, 12
	vpextrb byte ptr [rax + 4*rdi + 62], xmm8, 14
	add rdi, 16
	cmp rsi, rdi
	jne .L2dbad
	cmp rcx, rsi
	je .L2debd
	test cl, 8
	je .L2de5a
	jmp .L2d9d2
.L2de32:
	mov edx, 6
	mov rcx, rbx
	mov rax, r15
.L2de3d:
	mov rdi, rax
	mov dword ptr [rcx], edx
.L2de42:
	call qword ptr [rip + free_ptr]
.L2de48:
	xor eax, eax
.L2de4a:
	add rsp, 112
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L2de5a:
	movzx edi, byte ptr [rax + 4*rsi]
	movzx r8d, byte ptr [rax + 4*rsi + 3]
	imul edi, r8d
	add edi, 127
	movzx edi, di
	imul edi, edi, 32897
	shr edi, 23
	mov byte ptr [rax + 4*rsi], dil
	movzx edi, byte ptr [rax + 4*rsi + 1]
	imul edi, r8d
	add edi, 127
	movzx edi, di
	imul edi, edi, 32897
	shr edi, 23
	mov byte ptr [rax + 4*rsi + 1], dil
	movzx edi, byte ptr [rax + 4*rsi + 2]
	imul edi, r8d
	add edi, 127
	movzx edi, di
	imul edi, edi, 32897
	shr edi, 23
	mov byte ptr [rax + 4*rsi + 2], dil
	inc rsi
.L2deb8:
	cmp rcx, rsi
	jne .L2de5a
.L2debd:
	mov dword ptr [rdx], 0
	jmp .L2de4a
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size decode_picture_file, . - decode_picture_file
.endif

// Loads, decodes and resizes a header picture for a given size.
.ifndef FROM_C_load_header_picture
	.section .text.load_header_picture,"ax",@progbits
	.globl load_header_picture
	.type load_header_picture,@function
load_header_picture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov eax, edi
	mov r14d, ecx
	lea rcx, [rip + header_picture_table]
	mov r15d, edx
	mov ebx, esi
	mov qword ptr [rbp - 64], rdi
	imul rax, rax, 104
	lea r13, [rcx + rax]
	cmp dword ptr [rax + rcx], edx
	jne .L2df12
	cmp dword ptr [r13 + 4], r14d
	jne .L2df12
	mov eax, dword ptr [r13 + 8]
	jmp .L2df98
.L2df12:
	mov r12, rbx
	mov ebx, r15d
	mov r15d, r14d
	mov rdi, qword ptr [r13 + 16]
	mov r14, qword ptr [rip + free_ptr]
	call r14
	mov rdi, qword ptr [r13 + 24]
	call r14
	mov rdi, qword ptr [r13 + 32]
	call r14
	mov rdi, qword ptr [r13 + 40]
	call r14
	mov rdi, qword ptr [r13 + 48]
	call r14
	mov rdi, qword ptr [r13 + 56]
	call r14
	mov rdi, qword ptr [r13 + 64]
	call r14
	mov rdi, qword ptr [r13 + 72]
	call r14
	mov rdi, qword ptr [r13 + 80]
	call r14
	mov rdi, qword ptr [r13 + 88]
	call r14
	mov rdi, qword ptr [r13 + 96]
	call r14
	vxorps xmm0, xmm0, xmm0
	mov r14d, r15d
	mov r15d, ebx
	mov rbx, r12
	xor eax, eax
	vmovups ymmword ptr [r13 + 72], ymm0
	vmovups ymmword ptr [r13 + 40], ymm0
	vmovups ymmword ptr [r13 + 8], ymm0
	mov dword ptr [r13], r15d
	mov dword ptr [r13 + 4], r14d
.L2df98:
	bt eax, ebx
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 44], 0
	jae .L2dfb8
	movsxd rax, ebx
	mov r12, qword ptr [r13 + 8*rax + 16]
	jmp .L2e2ef
.L2dfb8:
	mov ecx, 1
	shlx ecx, ecx, ebx
	or eax, ecx
	mov dword ptr [r13 + 8], eax
	lea rax, [rip + text_a796d4]
	cmp ebx, 10
	ja .L2e2a7
	mov rcx, qword ptr [rbp - 64]
	lea rdx, [rip + pictures_data_b02a50]
	lea ecx, [rcx + 2*rbx]
	mov edx, dword ptr [rdx + 4*rcx]
	xor ecx, ecx
	cmp edx, 380409812
	jg .L2e03b
	cmp edx, 2766105561
	jle .L2e07f
	cmp edx, 3352816223
	jg .L2e0f7
	cmp edx, 2766105562
	je .L2e1ee
	cmp edx, 3059778480
	je .L2e1ca
	cmp edx, 3250804104
	jne .L2e2a9
	lea rcx, [rip + pictures_data_a34790]
	jmp .L2e210
.L2e03b:
	cmp edx, 1113963714
	jle .L2e0bb
	cmp edx, 1845342795
	jg .L2e127
	cmp edx, 1113963715
	je .L2e1f7
	cmp edx, 1670632338
	je .L2e1d3
	cmp edx, 1765186826
	jne .L2e2a9
	lea rcx, [rip + pictures_data_a34570]
	jmp .L2e210
.L2e07f:
	cmp edx, 2451536631
	jle .L2e157
	cmp edx, 2451536632
	je .L2e1a6
	cmp edx, 2589126295
	je .L2e194
	cmp edx, 2595882314
	jne .L2e2a9
	lea rcx, [rip + pictures_data_a345b0]
	jmp .L2e210
.L2e0bb:
	cmp edx, 491988097
	jle .L2e177
	cmp edx, 491988098
	je .L2e1af
	cmp edx, 532917008
	je .L2e19d
	cmp edx, 786029424
	jne .L2e2a9
	lea rcx, [rip + pictures_data_a347b0]
	jmp .L2e210
.L2e0f7:
	cmp edx, 3352816224
	je .L2e200
	cmp edx, 4209908384
	je .L2e1dc
	cmp edx, 4266547954
	jne .L2e2a9
	lea rcx, [rip + pictures_data_a347d0]
	jmp .L2e210
.L2e127:
	cmp edx, 1845342796
	je .L2e209
	cmp edx, 1899520217
	je .L2e1e5
	cmp edx, 1990948456
	jne .L2e2a9
	lea rcx, [rip + pictures_data_a34530]
	jmp .L2e210
.L2e157:
	cmp edx, 2198311206
	je .L2e1b8
	cmp edx, 2252292658
	jne .L2e2a9
	lea rcx, [rip + pictures_data_a34750]
	jmp .L2e210
.L2e177:
	cmp edx, 380409813
	je .L2e1c1
	cmp edx, 418753338
	jne .L2e2a9
	lea rcx, [rip + pictures_data_a34550]
	jmp .L2e210
.L2e194:
	lea rcx, [rip + pictures_data_a346d0]
	jmp .L2e210
.L2e19d:
	lea rcx, [rip + pictures_data_a34690]
	jmp .L2e210
.L2e1a6:
	lea rcx, [rip + pictures_data_a34650]
	jmp .L2e210
.L2e1af:
	lea rcx, [rip + pictures_data_a34770]
	jmp .L2e210
.L2e1b8:
	lea rcx, [rip + pictures_data_a346f0]
	jmp .L2e210
.L2e1c1:
	lea rcx, [rip + pictures_data_a345f0]
	jmp .L2e210
.L2e1ca:
	lea rcx, [rip + pictures_data_a34730]
	jmp .L2e210
.L2e1d3:
	lea rcx, [rip + pictures_data_a34630]
	jmp .L2e210
.L2e1dc:
	lea rcx, [rip + pictures_data_a345d0]
	jmp .L2e210
.L2e1e5:
	lea rcx, [rip + pictures_data_a346b0]
	jmp .L2e210
.L2e1ee:
	lea rcx, [rip + pictures_data_a34670]
	jmp .L2e210
.L2e1f7:
	lea rcx, [rip + pictures_data_a34610]
	jmp .L2e210
.L2e200:
	lea rcx, [rip + pictures_data_a34590]
	jmp .L2e210
.L2e209:
	lea rcx, [rip + pictures_data_a34710]
.L2e210:
	mov rdi, qword ptr [rcx + 16]
	mov rsi, qword ptr [rcx + 24]
	sub rsi, rdi
	je .L2e2a7
	mov rcx, qword ptr [rcx + 8]
	test rcx, rcx
	je .L2e2a7
	mov qword ptr [rbp - 64], rcx
	lea rdx, [rbp - 48]
	lea rcx, [rbp - 44]
	lea r8, [rbp - 68]
	vzeroupper
	call decode_picture_file
	test rax, rax
	je .L2e304
	mov qword ptr [rbp - 56], rax
	movsxd rax, r15d
	movsxd rdi, r14d
	imul rdi, rax
	shl rdi, 2
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L2e29e
	mov esi, dword ptr [rbp - 48]
	mov edx, dword ptr [rbp - 44]
	mov r12, rax
	sub rsp, 8
	mov rdi, qword ptr [rbp - 56]
	mov rcx, rax
	mov r8d, r15d
	mov r9d, r14d
	push 0
	push 0
	push 1
	call resize_picture
	add rsp, 32
	test eax, eax
	jne .L2e2a1
	mov rdi, r12
	call qword ptr [rip + free_ptr]
.L2e29e:
	xor r12d, r12d
.L2e2a1:
	mov rax, qword ptr [rbp - 56]
	jmp .L2e307
.L2e2a7:
	xor ecx, ecx
.L2e2a9:
	xor edx, edx
	xor r12d, r12d
	mov rsi, rax
.L2e2b1:
	test r12, r12
	lea rax, [rip + aRefused]
	lea r10, [rip + byte_a816a4]
	cmove r10, rax
	sub rsp, 8
	lea rdi, [rip + aHdrpicSDxDDxDS]
	mov r8d, r15d
	mov r9d, r14d
	xor eax, eax
	push r10
	vzeroupper
	call log_printf
	add rsp, 16
	movsxd rax, ebx
	mov qword ptr [r13 + 8*rax + 16], r12
.L2e2ef:
	mov rax, r12
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L2e304:
	xor r12d, r12d
.L2e307:
	mov rdi, rax
	call qword ptr [rip + free_ptr]
	mov edx, dword ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 64]
	jmp .L2e2b1
	int3
	int3
	int3
	int3
	.size load_header_picture, . - load_header_picture
.endif

// Resamples an image to a new size with filter weights.
.ifndef FROM_C_resize_picture
	.section .text.resize_picture,"ax",@progbits
	.globl resize_picture
	.type resize_picture,@function
resize_picture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 456
	movsxd r15, r9d
	movsxd r14, r8d
	mov r13d, esi
	mov qword ptr [rbp - 264], rdi
	mov ebx, edx
	mov rdi, rcx
	xor esi, esi
	mov r12d, r8d
	mov qword ptr [rbp - 176], r9
	mov qword ptr [rbp - 56], rcx
	mov rax, r15
	imul rax, r14
	lea rdx, [4*rax]
	mov qword ptr [rbp - 392], rax
	call qword ptr [rip + memset_ptr]
	vmovd xmm0, r13d
	mov eax, dword ptr [rbp + 16]
	mov ecx, r13d
	mov dword ptr [rbp - 160], ebx
	mov qword ptr [rbp - 232], r14
	mov qword ptr [rbp - 80], r12
	vpinsrd xmm0, xmm0, ebx, 1
	vcvtdq2pd xmm1, xmm0
	vmovd xmm0, r14d
	vpinsrd xmm3, xmm0, r15d, 1
	vshufpd xmm5, xmm1, xmm1, 1
	vpxor xmm0, xmm0, xmm0
	vcvtdq2pd xmm6, xmm3
	vdivpd xmm2, xmm6, xmm1
	vshufpd xmm4, xmm2, xmm2, 1
	test eax, eax
	je .L2e403
	mov r13, qword ptr [rbp - 176]
	vpxor xmm3, xmm3, xmm3
	mov r14d, r12d
	mov r15d, r13d
	cmp eax, 2
	jne .L2e44d
	vmaxsd xmm2, xmm2, xmm4
	mov rax, qword ptr [rbp - 80]
	mov r15d, r13d
	vmovddup xmm2, xmm2
	vdivpd xmm2, xmm6, xmm2
	mov r14d, eax
	vsubpd xmm1, xmm1, xmm2
	vmulpd xmm0, xmm1, xmmword ptr [rip + block_ab6740]
	vshufpd xmm5, xmm2, xmm2, 1
	vmovapd xmm1, xmm2
	jmp .L2e44d
.L2e403:
	vminsd xmm2, xmm2, xmm4
	vmovddup xmm2, xmm2
	.byte 0xc4,0xe2,0xf1,0xa8,0x15,0x2c,0x83,0xa8,0x00
	vcvttpd2dq xmm6, xmm2
	vpbroadcastd xmm2, dword ptr [rip + int_aedf08]
	vpcmpgtd xmm4, xmm2, xmm6
	vpminsd xmm6, xmm3, xmm6
	vblendvps xmm4, xmm6, xmm2, xmm4
	vpsubd xmm2, xmm3, xmm4
	vmovd r14d, xmm4
	vpextrd r15d, xmm4, 1
	vpsrld xmm3, xmm2, 31
	vpaddd xmm2, xmm2, xmm3
	vpsrad xmm3, xmm2, 1
.L2e44d:
	vxorpd xmm2, xmm2, xmm2
	lea rdi, [rbp - 384]
	mov esi, r14d
	mov edx, ecx
	vmovdqa xmmword ptr [rbp - 224], xmm0
	vmovapd xmmword ptr [rbp - 144], xmm5
	vmovdqa xmmword ptr [rbp - 208], xmm3
	mov qword ptr [rbp - 360], 0
	mov ebx, ecx
	vmovupd xmmword ptr [rbp - 376], xmm2
	vxorpd xmm2, xmm2, xmm2
	vmovupd ymmword ptr [rbp - 464], ymm2
	vzeroupper
	call build_resize_filter
	test eax, eax
	je .L2e95d
	vpermilpd xmm0, xmmword ptr [rbp - 224], 1
	vmovaps xmm1, xmmword ptr [rbp - 144]
	mov edx, dword ptr [rbp - 160]
	lea rdi, [rbp - 464]
	mov esi, r15d
	call build_resize_filter
	test eax, eax
	je .L2e95d
	movsxd rdi, ebx
	mov qword ptr [rbp - 88], rdi
	shl rdi, 4
	call qword ptr [rip + malloc_ptr]
	mov r13, rax
	test rax, rax
	setne al
	mov qword ptr [rbp - 168], rax
	je .L2e96b
	test r15d, r15d
	jle .L2e96b
	mov eax, dword ptr [rbp - 380]
	vmovdqa xmm0, xmmword ptr [rbp - 208]
	mov edx, r14d
	mov r14d, dword ptr [rbp - 384]
	shl qword ptr [rbp - 88], 2
	mov qword ptr [rbp - 48], 0
	mov dword ptr [rbp - 248], edx
	lea ecx, [4*rax]
	movsxd r8, r14d
	movsxd rsi, ecx
	mov dword ptr [rbp - 64], ecx
	mov ecx, dword ptr [rbp - 376]
	shl r8, 2
	mov qword ptr [rbp - 144], r8
	lea rbx, [r13 + 4*rsi]
	mov qword ptr [rbp - 320], rsi
	lea edi, [4*rcx + 4]
	sub ecx, eax
	inc ecx
	mov dword ptr [rbp - 60], edi
	movsxd rax, ecx
	vpextrd ecx, xmm0, 1
	shl rax, 4
	mov qword ptr [rbp - 240], rax
	mov eax, r15d
	movsxd r15, edi
	vmovd edi, xmm0
	movsxd rcx, ecx
	mov qword ptr [rbp - 312], rax
	mov qword ptr [rbp - 288], rcx
	mov ecx, dword ptr [rbp - 464]
	mov qword ptr [rbp - 112], r15
	sub r15, rsi
	movsxd rax, edi
	mov rdi, qword ptr [rbp - 440]
	mov qword ptr [rbp - 208], r15
	and r15, -32
	mov qword ptr [rbp - 304], rax
	mov eax, edx
	mov qword ptr [rbp - 184], r15
	mov qword ptr [rbp - 224], rax
	mov rax, qword ptr [rbp - 264]
	movsxd r8, ecx
	mov qword ptr [rbp - 160], rcx
	mov rcx, qword ptr [rbp - 360]
	mov qword ptr [rbp - 128], rdi
	mov rdi, qword ptr [rbp - 448]
	mov qword ptr [rbp - 296], r8
	lea rax, [rsi + rax + 24]
	mov qword ptr [rbp - 96], rcx
	lea rcx, [r15 + rsi]
	mov qword ptr [rbp - 72], rax
	mov qword ptr [rbp - 256], rdi
	mov rdi, qword ptr [rbp - 368]
	mov qword ptr [rbp - 352], rcx
	mov qword ptr [rbp - 120], rdi
	jmp .L2e648
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L2e630:
	mov rcx, qword ptr [rbp - 48]
	inc rcx
	mov qword ptr [rbp - 48], rcx
	cmp rcx, qword ptr [rbp - 312]
	jae .L2f9ae
.L2e648:
	mov rdx, qword ptr [rbp - 240]
	mov rdi, rbx
	xor esi, esi
	vzeroupper
	call qword ptr [rip + memset_ptr]
	cmp dword ptr [rbp - 160], 0
	mov r8, qword ptr [rbp - 128]
	mov r9, qword ptr [rbp - 112]
	vxorpd xmm6, xmm6, xmm6
	jle .L2e800
	mov rax, qword ptr [rbp - 48]
	imul rax, qword ptr [rbp - 296]
	xor ecx, ecx
	jmp .L2e6a0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e690:
	inc rcx
	cmp rcx, qword ptr [rbp - 160]
	je .L2e800
.L2e6a0:
	lea rdx, [rax + rcx]
	vmovss xmm0, dword ptr [r8 + 4*rdx]
	vucomiss xmm0, xmm6
	jbe .L2e690
	mov esi, dword ptr [rbp - 60]
	cmp dword ptr [rbp - 64], esi
	jge .L2e690
	mov rsi, qword ptr [rbp - 256]
	movsxd rsi, dword ptr [rsi + 4*rdx]
	imul rsi, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 264]
	cmp qword ptr [rbp - 208], 32
	lea rdx, [rdx + rsi]
	jae .L2e6f0
	xor esi, esi
	jmp .L2e786
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e6f0:
	add rsi, qword ptr [rbp - 72]
	vbroadcastss ymm1, xmm0
	xor edi, edi
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L2e700:
	vpmovzxbd ymm2, qword ptr [rsi + rdi - 24]
	vpmovzxbd ymm3, qword ptr [rsi + rdi - 16]
	vpmovzxbd ymm4, qword ptr [rsi + rdi - 8]
	vpmovzxbd ymm5, qword ptr [rsi + rdi]
	vcvtdq2ps ymm2, ymm2
	vcvtdq2ps ymm3, ymm3
	vcvtdq2ps ymm4, ymm4
	vcvtdq2ps ymm5, ymm5
	vfmadd213ps ymm2, ymm1, ymmword ptr [rbx + 4*rdi]
	vfmadd213ps ymm3, ymm1, ymmword ptr [rbx + 4*rdi + 32]
	vfmadd213ps ymm4, ymm1, ymmword ptr [rbx + 4*rdi + 64]
	vfmadd213ps ymm5, ymm1, ymmword ptr [rbx + 4*rdi + 96]
	vmovups ymmword ptr [rbx + 4*rdi], ymm2
	vmovups ymmword ptr [rbx + 4*rdi + 32], ymm3
	vmovups ymmword ptr [rbx + 4*rdi + 64], ymm4
	vmovups ymmword ptr [rbx + 4*rdi + 96], ymm5
	add rdi, 32
	cmp r15, rdi
	jne .L2e700
	cmp qword ptr [rbp - 208], r15
	je .L2e690
	test byte ptr [rbp - 208], 28
	mov rdi, qword ptr [rbp - 352]
	mov rsi, r15
	je .L2e7d0
.L2e786:
	add rsi, qword ptr [rbp - 320]
	vbroadcastss xmm0, xmm0
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e7a0:
	vpmovzxbd xmm1, dword ptr [rdx + rsi]
	vcvtdq2ps xmm1, xmm1
	vfmadd213ps xmm1, xmm0, xmmword ptr [r13 + 4*rsi]
	vmovups xmmword ptr [r13 + 4*rsi], xmm1
	add rsi, 4
	cmp r9, rsi
	jne .L2e7a0
	jmp .L2e690
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e7d0:
	movzx esi, byte ptr [rdx + rdi]
	vcvtsi2ss xmm1, xmm15, esi
	vfmadd213ss xmm1, xmm0, dword ptr [r13 + 4*rdi]
	vmovss dword ptr [r13 + 4*rdi], xmm1
	inc rdi
	cmp r9, rdi
	jne .L2e7d0
	jmp .L2e690
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e800:
	vmovss xmm2, dword ptr [rip + int_aedd28]
	cmp dword ptr [rbp - 248], 0
	mov rdx, qword ptr [rbp - 96]
	mov rsi, qword ptr [rbp - 120]
	jle .L2e630
	mov rax, qword ptr [rbp - 288]
	mov rcx, qword ptr [rbp - 48]
	add rax, rcx
	imul rax, qword ptr [rbp - 232]
	mov rcx, qword ptr [rbp - 56]
	add rax, qword ptr [rbp - 304]
	lea r12, [rcx + 4*rax]
	mov rcx, rdx
	mov rdx, rsi
	xor esi, esi
	jmp .L2e88c
	.byte 0x0f,0x1f,0x40,0x00
.L2e850:
	lea rdi, [4*rsi]
	mov byte ptr [r12 + 4*rsi + 3], 0
	mov r8d, edi
	xor edi, edi
	mov word ptr [r12 + r8], 0
.L2e86a:
	mov rax, qword ptr [rbp - 144]
	inc rsi
	mov byte ptr [r12 + r8 + 2], dil
	add rdx, rax
	add rcx, rax
	cmp rsi, qword ptr [rbp - 224]
	je .L2e630
.L2e88c:
	test r14d, r14d
	jle .L2e850
	vpxor xmm0, xmm0, xmm0
	xor edi, edi
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e8a0:
	movsxd rax, dword ptr [rdx + 4*rdi]
	vbroadcastss xmm1, dword ptr [rcx + 4*rdi]
	inc rdi
	shl rax, 4
	vfmadd231ps xmm0, xmm1, xmmword ptr [r13 + rax]
	cmp r14, rdi
	jne .L2e8a0
	vshufps xmm1, xmm0, xmm0, 255
	mov eax, 255
	mov r15d, 0
	vaddss xmm1, xmm1, xmm2
	vcvttss2si edi, xmm1
	vaddss xmm1, xmm0, xmm2
	mov r8d, edi
	sar r8d, 31
	andn edi, r8d, edi
	lea r8, [4*rsi]
	cmp edi, 255
	mov r8d, r8d
	cmovge edi, eax
	vcvttss2si eax, xmm1
	vmovshdup xmm1, xmm0
	vshufpd xmm0, xmm0, xmm0, 1
	vaddss xmm1, xmm1, xmm2
	vaddss xmm0, xmm0, xmm2
	mov byte ptr [r12 + 4*rsi + 3], dil
	cmp edi, eax
	mov r9d, eax
	vcvttss2si r10d, xmm1
	cmovl r9d, edi
	test eax, eax
	vcvttss2si r11d, xmm0
	cmovs r9d, r15d
	mov byte ptr [r12 + r8], r9b
	cmp edi, r10d
	mov eax, r10d
	cmovl eax, edi
	test r10d, r10d
	cmovs eax, r15d
	cmp edi, r11d
	cmovge edi, r11d
	test r11d, r11d
	mov byte ptr [r12 + r8 + 1], al
	cmovs edi, r15d
	mov r15, qword ptr [rbp - 184]
	jmp .L2e86a
.L2e95d:
	mov qword ptr [rbp - 168], 0
	xor r13d, r13d
.L2e96b:
	mov rax, qword ptr [rbp - 440]
	mov r14, qword ptr [rbp - 368]
	mov r15, qword ptr [rbp - 360]
	mov r12, qword ptr [rbp - 448]
	mov qword ptr [rbp - 128], rax
.L2e98b:
	mov rbx, qword ptr [rip + free_ptr]
	mov rdi, r13
	vzeroupper
	call rbx
	mov rdi, r14
	call rbx
	mov rdi, r15
	call rbx
	mov rdi, r12
	call rbx
	mov rdi, qword ptr [rbp - 128]
	call rbx
	xor eax, eax
	cmp byte ptr [rbp - 168], 0
	je .L2ff1e
	cmp dword ptr [rbp + 24], 0
	je .L2f9c2
	mov rbx, qword ptr [rbp - 176]
	mov ecx, 1
	mov eax, ebx
	cmp ebx, 80
	jl .L2e9e8
	mov ecx, 3435973837
	imul rcx, rax
	shr rcx, 37
.L2e9e8:
	mov r13, qword ptr [rbp - 80]
	mov qword ptr [rbp - 112], rax
	mov eax, ebx
	mov qword ptr [rbp - 48], rcx
	cmp r13d, ebx
	cmovg eax, r13d
	movsxd rdi, eax
	shl rdi, 2
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L2f975
	mov r15, qword ptr [rbp - 48]
	mov r12, rax
	lea eax, [4*r13]
	mov r9, rbx
	lea r11d, [r13 - 1]
	mov r8d, r13d
	vmovdqa xmm13, xmmword ptr [rip + pictures_block_ab9340]
	vmovdqa xmm15, xmmword ptr [rip + pictures_block_ab8550]
	vmovdqa xmm10, xmmword ptr [rip + pictures_block_ab65a0]
	vmovdqa xmm3, xmmword ptr [rip + pictures_block_ab9150]
	vmovdqa xmm4, xmmword ptr [rip + pictures_block_ab58f0]
	dec ebx
	shl qword ptr [rbp - 232], 2
	movsxd rcx, eax
	mov rax, qword ptr [rbp - 112]
	and eax, 2147483640
	vmovd xmm0, r11d
	mov qword ptr [rbp - 248], r8
	mov dword ptr [rbp - 160], r11d
	mov dword ptr [rbp - 88], ebx
	mov qword ptr [rbp - 416], rax
	mov qword ptr [rbp - 240], rcx
	mov eax, r15d
	mov edx, r15d
	mov esi, r15d
	mov edi, r15d
	mov r14d, r15d
	vpbroadcastd xmm11, xmm0
	vmovd xmm0, ebx
	lea r10d, [r15 + 1]
	neg eax
	and edx, 67108832
	and esi, 67108856
	and edi, -32
	and r14d, -8
	mov dword ptr [rbp - 72], r10d
	vmovdqa xmmword ptr [rbp - 496], xmm11
	mov qword ptr [rbp - 128], rax
	mov eax, r15d
	mov qword ptr [rbp - 264], rsi
	mov qword ptr [rbp - 256], rdx
	mov qword ptr [rbp - 320], rdi
	mov qword ptr [rbp - 120], r14
	inc rax
	vpbroadcastd xmm12, xmm0
	mov qword ptr [rbp - 312], rax
	mov eax, 7171
	vmovdqa xmmword ptr [rbp - 480], xmm12
	bextr eax, r9d, eax
	mov r9, r15
	lea r15d, [r15 + r15 + 1]
	shl rax, 5
	mov dword ptr [rbp - 96], r15d
	mov qword ptr [rbp - 408], rax
	lea rax, [4*r8]
	mov qword ptr [rbp - 424], rax
	lea eax, [rdx + 1]
	mov dword ptr [rbp - 328], eax
	lea eax, [rsi + 1]
	mov dword ptr [rbp - 304], eax
	lea eax, [rdi + 1]
	mov dword ptr [rbp - 324], eax
	lea eax, [r14 + 1]
	mov dword ptr [rbp - 296], eax
	lea rax, [8*rcx]
	mov qword ptr [rbp - 168], rax
	xor eax, eax
	jmp .L2eb86
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L2eb70:
	mov rax, qword ptr [rbp - 400]
	mov r15d, dword ptr [rbp - 96]
	inc eax
	cmp eax, 3
	je .L2f969
.L2eb86:
	cmp dword ptr [rbp - 176], 0
	mov qword ptr [rbp - 400], rax
	jle .L2f250
	mov r14, qword ptr [rbp - 56]
	mov qword ptr [rbp - 288], 0
	jmp .L2ebda
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L2ebb0:
	mov rcx, qword ptr [rbp - 288]
	mov r14, qword ptr [rbp - 104]
	add r14, qword ptr [rbp - 232]
	mov r13, qword ptr [rbp - 80]
	inc rcx
	mov qword ptr [rbp - 288], rcx
	cmp rcx, qword ptr [rbp - 112]
	je .L2f250
.L2ebda:
	test r13d, r13d
	jle .L2ec4c
	mov rsi, qword ptr [rbp - 232]
	imul rsi, qword ptr [rbp - 288]
	mov rdx, qword ptr [rbp - 424]
	mov rdi, r12
	add rsi, qword ptr [rbp - 56]
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	vmovdqa xmm4, xmmword ptr [rip + pictures_block_ab58f0]
	vmovdqa xmm3, xmmword ptr [rip + pictures_block_ab9150]
	vmovdqa xmm10, xmmword ptr [rip + pictures_block_ab65a0]
	vmovdqa xmm15, xmmword ptr [rip + pictures_block_ab8550]
	vmovdqa xmm13, xmmword ptr [rip + pictures_block_ab9340]
	vmovdqa xmm12, xmmword ptr [rbp - 480]
	vmovdqa xmm11, xmmword ptr [rbp - 496]
	mov r11d, dword ptr [rbp - 160]
	mov r10d, dword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 48]
.L2ec4c:
	mov qword ptr [rbp - 104], r14
	mov r13, r14
	xor r14d, r14d
	jmp .L2ec7b
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2ec60:
	mov r15d, r9d
	mov r9, qword ptr [rbp - 48]
	mov r10d, dword ptr [rbp - 72]
	inc r14
	inc r13
	cmp r14, 4
	je .L2ebb0
.L2ec7b:
	movzx ecx, byte ptr [r12 + r14]
	mov edx, 1
	mov qword ptr [rbp - 184], r13
	imul ecx, r10d
	cmp r9d, 8
	jae .L2eca0
	mov r13, qword ptr [rbp - 80]
	jmp .L2f1b0
	nop
.L2eca0:
	mov r13, qword ptr [rbp - 80]
	vmovd xmm2, r14d
	xor eax, eax
	cmp r9d, 32
	jb .L2f085
	vmovd xmm1, ecx
	vmovdqa xmm0, xmm3
	vmovdqa xmm14, xmm4
	vmovdqa xmmword ptr [rbp - 352], xmm2
	vpbroadcastd xmm3, xmm2
	vpxor xmm2, xmm2, xmm2
	xor eax, eax
	vpxor xmm4, xmm4, xmm4
	vxorpd xmm5, xmm5, xmm5
	.byte 0x0f,0x1f,0x40,0x00
.L2ece0:
	vmovd xmm6, eax
	vpbroadcastd xmm6, xmm6
	vpor xmm8, xmm6, xmmword ptr [rip + pictures_block_ab8010]
	vpor xmm9, xmm13, xmm6
	vpor xmm7, xmm15, xmm6
	vpminsd xmm9, xmm9, xmm11
	vpminsd xmm7, xmm7, xmm11
	vpslld xmm9, xmm9, 2
	vpslld xmm7, xmm7, 2
	vpaddd xmm9, xmm9, xmm3
	vmovd ecx, xmm9
	vpextrd edx, xmm9, 1
	vpextrd esi, xmm9, 2
	vpextrd dword ptr [rbp - 144], xmm9, 3
	vpor xmm9, xmm10, xmm6
	vpaddd xmm10, xmm7, xmm3
	vpminsd xmm7, xmm9, xmm11
	vmovd r8d, xmm10
	vpextrd edi, xmm10, 1
	vpextrd dword ptr [rbp - 224], xmm10, 3
	movsxd r15, ecx
	movsxd rbx, edx
	vpslld xmm7, xmm7, 2
	movsxd rdx, esi
	vpextrd esi, xmm10, 2
	movzx ecx, byte ptr [r12 + r15]
	vpaddd xmm7, xmm7, xmm3
	vpminsd xmm8, xmm8, xmm11
	movsxd r8, r8d
	movsxd rdi, edi
	vmovd dword ptr [rbp - 208], xmm7
	vpextrd r15d, xmm7, 1
	vpextrd dword ptr [rbp - 64], xmm7, 3
	vpslld xmm8, xmm8, 2
	vpaddd xmm8, xmm8, xmm3
	vmovd r9d, xmm8
	vpextrd r10d, xmm8, 1
	vpextrd r11d, xmm8, 2
	vpextrd r13d, xmm8, 3
	vpor xmm8, xmm6, xmm0
	vmovd xmm9, ecx
	vpinsrb xmm9, xmm9, byte ptr [r12 + rbx], 1
	vpextrd ecx, xmm7, 2
	vpor xmm7, xmm14, xmm6
	vpminsd xmm8, xmm8, xmm11
	movsxd rbx, esi
	vpor xmm6, xmm6, xmmword ptr [rip + pictures_block_ab60f0]
	vpminsd xmm7, xmm7, xmm11
	vpslld xmm8, xmm8, 2
	movsxd r9, r9d
	movsxd r10, r10d
	movsxd r11, r11d
	movsxd r13, r13d
	vpslld xmm7, xmm7, 2
	vpaddd xmm8, xmm8, xmm3
	vpaddd xmm10, xmm7, xmm3
	vmovd esi, xmm8
	vpextrd dword ptr [rbp - 60], xmm8, 2
	vpinsrb xmm9, xmm9, byte ptr [r12 + rdx], 2
	movsxd rdx, dword ptr [rbp - 144]
	vpextrd dword ptr [rbp - 144], xmm8, 1
	movsxd rsi, esi
	movzx esi, byte ptr [r12 + rsi]
	vpinsrb xmm7, xmm9, byte ptr [r12 + rdx], 3
	movzx edx, byte ptr [r12 + r8]
	movsxd r8, dword ptr [rbp - 208]
	vpminsd xmm6, xmm6, xmm11
	vpslld xmm6, xmm6, 2
	vpaddd xmm6, xmm6, xmm3
	vpinsrb xmm7, xmm7, byte ptr [r12 + r9], 4
	vpextrd r9d, xmm8, 3
	vmovd xmm8, edx
	vpinsrb xmm8, xmm8, byte ptr [r12 + rdi], 1
	movsxd rdx, dword ptr [rbp - 224]
	vpextrd edi, xmm10, 2
	vpinsrb xmm7, xmm7, byte ptr [r12 + r10], 5
	vpinsrb xmm8, xmm8, byte ptr [r12 + rbx], 2
	movsxd rbx, r15d
	movsxd r15, ecx
	vmovd ecx, xmm6
	vmovd r10d, xmm10
	movsxd rcx, ecx
	movzx ecx, byte ptr [r12 + rcx]
	vpinsrb xmm7, xmm7, byte ptr [r12 + r11], 6
	vpinsrb xmm8, xmm8, byte ptr [r12 + rdx], 3
	vpextrd edx, xmm6, 1
	vpextrd r11d, xmm10, 1
	vpinsrb xmm8, xmm8, byte ptr [r12 + r8], 4
	vpinsrb xmm7, xmm7, byte ptr [r12 + r13], 7
	vpextrd r8d, xmm6, 3
	vpextrd r13d, xmm10, 3
	vmovdqa xmm10, xmmword ptr [rip + pictures_block_ab65a0]
	vpinsrb xmm8, xmm8, byte ptr [r12 + rbx], 5
	vpextrd ebx, xmm6, 2
	vpinsrb xmm8, xmm8, byte ptr [r12 + r15], 6
	vpmovzxbd ymm6, xmm7
	movsxd r15, dword ptr [rbp - 64]
	vpaddd ymm1, ymm1, ymm6
	vpinsrb xmm6, xmm8, byte ptr [r12 + r15], 7
	vpmovzxbd ymm6, xmm6
	vpaddd ymm2, ymm2, ymm6
	vmovd xmm6, esi
	movsxd rsi, dword ptr [rbp - 144]
	vpinsrb xmm6, xmm6, byte ptr [r12 + rsi], 1
	movsxd rsi, dword ptr [rbp - 60]
	vpinsrb xmm6, xmm6, byte ptr [r12 + rsi], 2
	movsxd rsi, r9d
	vpinsrb xmm6, xmm6, byte ptr [r12 + rsi], 3
	movsxd rsi, r10d
	vpinsrb xmm6, xmm6, byte ptr [r12 + rsi], 4
	movsxd rsi, r11d
	mov r11d, dword ptr [rbp - 160]
	vpinsrb xmm6, xmm6, byte ptr [r12 + rsi], 5
	movsxd rsi, edi
	vpinsrb xmm6, xmm6, byte ptr [r12 + rsi], 6
	movsxd rsi, r13d
	vpinsrb xmm6, xmm6, byte ptr [r12 + rsi], 7
	movsxd rsi, r8d
	vpmovzxbd ymm6, xmm6
	vpaddd ymm4, ymm4, ymm6
	vmovd xmm6, ecx
	movsxd rcx, edx
	movsxd rdx, ebx
	vpinsrb xmm6, xmm6, byte ptr [r12 + rcx], 1
	lea ecx, [rax + 29]
	vpinsrb xmm6, xmm6, byte ptr [r12 + rdx], 2
	lea edx, [rax + 30]
	vpinsrb xmm6, xmm6, byte ptr [r12 + rsi], 3
	lea esi, [rax + 31]
	add eax, 32
	cmp ecx, r11d
	cmovge ecx, r11d
	cmp edx, r11d
	lea ecx, [r14 + 4*rcx]
	cmovge edx, r11d
	cmp esi, r11d
	movsxd rcx, ecx
	cmovge esi, r11d
	cmp eax, r11d
	vpinsrb xmm6, xmm6, byte ptr [r12 + rcx], 4
	lea ecx, [r14 + 4*rdx]
	mov rdx, qword ptr [rbp - 256]
	movsxd rcx, ecx
	vpinsrb xmm6, xmm6, byte ptr [r12 + rcx], 5
	lea ecx, [r14 + 4*rsi]
	movsxd rcx, ecx
	vpinsrb xmm6, xmm6, byte ptr [r12 + rcx], 6
	mov ecx, r11d
	cmovl ecx, eax
	lea ecx, [r14 + 4*rcx]
	movsxd rcx, ecx
	vpinsrb xmm6, xmm6, byte ptr [r12 + rcx], 7
	vpmovzxbd ymm6, xmm6
	vpaddd ymm5, ymm5, ymm6
	cmp edx, eax
	jne .L2ece0
	vpaddd ymm1, ymm2, ymm1
	mov r9, qword ptr [rbp - 48]
	vpaddd ymm1, ymm4, ymm1
	vpaddd ymm1, ymm5, ymm1
	vextracti128 xmm2, ymm1, 1
	vpaddd xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 238
	vpaddd xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 85
	vpaddd xmm1, xmm1, xmm2
	vmovd ecx, xmm1
	cmp r9d, edx
	jne .L2f04c
	vmovdqa xmm3, xmmword ptr [rip + pictures_block_ab9150]
	vmovdqa xmm4, xmmword ptr [rip + pictures_block_ab58f0]
	mov r13, qword ptr [rbp - 80]
	mov ebx, dword ptr [rbp - 88]
	mov r15d, dword ptr [rbp - 96]
	jmp .L2f1cd
.L2f04c:
	vmovdqa xmm3, xmmword ptr [rip + pictures_block_ab9150]
	vmovdqa xmm4, xmmword ptr [rip + pictures_block_ab58f0]
	vmovdqa xmm2, xmmword ptr [rbp - 352]
	mov eax, edx
	mov edx, dword ptr [rbp - 328]
	mov r13, qword ptr [rbp - 80]
	mov r10d, dword ptr [rbp - 72]
	mov ebx, dword ptr [rbp - 88]
	mov r15d, dword ptr [rbp - 96]
	test r9b, 24
	je .L2f1b0
.L2f085:
	vmovd xmm1, ecx
	vpbroadcastd xmm0, xmm2
	.byte 0x66,0x90
.L2f090:
	vmovd xmm2, eax
	lea ecx, [rax + 5]
	lea edx, [rax + 6]
	lea esi, [rax + 7]
	add eax, 8
	mov edi, r11d
	cmp ecx, r11d
	cmovge ecx, r11d
	cmp edx, r11d
	vpbroadcastd xmm2, xmm2
	cmovge edx, r11d
	cmp esi, r11d
	lea ecx, [r14 + 4*rcx]
	vpor xmm2, xmm13, xmm2
	cmovge esi, r11d
	cmp eax, r11d
	movsxd rcx, ecx
	lea edx, [r14 + 4*rdx]
	vpminsd xmm2, xmm2, xmm11
	movsxd rdx, edx
	lea esi, [r14 + 4*rsi]
	cmovl edi, eax
	vpslld xmm2, xmm2, 2
	movsxd rsi, esi
	lea edi, [r14 + 4*rdi]
	vpaddd xmm2, xmm2, xmm0
	movsxd rdi, edi
	vmovd r8d, xmm2
	vpextrd r9d, xmm2, 1
	vpextrd r10d, xmm2, 2
	vpextrd r11d, xmm2, 3
	movsxd r8, r8d
	movsxd r9, r9d
	movsxd r10, r10d
	movsxd r11, r11d
	movzx r8d, byte ptr [r12 + r8]
	vmovd xmm2, r8d
	vpinsrb xmm2, xmm2, byte ptr [r12 + r9], 1
	vpinsrb xmm2, xmm2, byte ptr [r12 + r10], 2
	vpinsrb xmm2, xmm2, byte ptr [r12 + r11], 3
	mov r11d, dword ptr [rbp - 160]
	vpinsrb xmm2, xmm2, byte ptr [r12 + rcx], 4
	vpinsrb xmm2, xmm2, byte ptr [r12 + rdx], 5
	vpinsrb xmm2, xmm2, byte ptr [r12 + rsi], 6
	mov rsi, qword ptr [rbp - 264]
	vpinsrb xmm2, xmm2, byte ptr [r12 + rdi], 7
	vpmovzxbd ymm2, xmm2
	vpaddd ymm1, ymm1, ymm2
	cmp esi, eax
	jne .L2f090
	vextracti128 xmm0, ymm1, 1
	mov edx, dword ptr [rbp - 304]
	mov r9, qword ptr [rbp - 48]
	mov r10d, dword ptr [rbp - 72]
	vpaddd xmm0, xmm1, xmm0
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd ecx, xmm0
	cmp r9d, esi
	je .L2f1cd
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2f1b0:
	cmp edx, r11d
	mov eax, r11d
	cmovl eax, edx
	inc edx
	lea eax, [r14 + 4*rax]
	cdqe
	movzx eax, byte ptr [r12 + rax]
	add ecx, eax
	cmp r10d, edx
	jne .L2f1b0
.L2f1cd:
	mov r9d, r15d
	mov r15, qword ptr [rbp - 312]
	mov rdi, qword ptr [rbp - 248]
	mov r10, qword ptr [rbp - 128]
	test r13d, r13d
	mov r13, qword ptr [rbp - 184]
	jle .L2ec60
	lea rsi, [r12 + r14]
	xor r8d, r8d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L2f200:
	mov eax, ecx
	xor edx, edx
	div r9d
	mov byte ptr [r13 + 4*r8], al
	lea eax, [r15 + r8]
	cmp eax, r11d
	cmovge eax, r11d
	lea eax, [r14 + 4*rax]
	cdqe
	movzx eax, byte ptr [r12 + rax]
	add eax, ecx
	lea ecx, [r10 + r8]
	inc r8
	mov edx, ecx
	sar edx, 31
	andn ecx, edx, ecx
	shl ecx, 2
	movzx ecx, byte ptr [rsi + rcx]
	sub eax, ecx
	mov ecx, eax
	cmp rdi, r8
	jne .L2f200
	jmp .L2ec60
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L2f250:
	mov r14, qword ptr [rbp - 120]
	test r13d, r13d
	jle .L2eb70
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 104], rax
	xor eax, eax
	jmp .L2f293
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L2f270:
	mov rax, qword ptr [rbp - 432]
	add qword ptr [rbp - 104], 4
	mov rcx, qword ptr [rbp - 248]
	mov r13, qword ptr [rbp - 80]
	inc rax
	cmp rax, rcx
	je .L2eb70
.L2f293:
	mov qword ptr [rbp - 432], rax
	mov rax, qword ptr [rbp - 176]
	mov r15, qword ptr [rbp - 112]
	mov r11, qword ptr [rbp - 240]
	test eax, eax
	jle .L2f371
	cmp eax, 8
	jae .L2f2c0
	xor eax, eax
	jmp .L2f34b
.L2f2c0:
	mov rax, qword ptr [rbp - 104]
	mov r13, qword ptr [rbp - 408]
	xor ecx, ecx
	nop dword ptr [rax]
.L2f2d0:
	lea rdx, [rax + r11]
	vmovd xmm0, dword ptr [rax]
	lea rsi, [rdx + r11]
	lea rdi, [rsi + r11]
	vmovd xmm1, dword ptr [r11 + rdi]
	lea r8, [rdi + r11]
	vpinsrd xmm0, xmm0, dword ptr [rax + r11], 1
	lea r9, [r8 + r11]
	add rax, qword ptr [rbp - 168]
	vpinsrd xmm1, xmm1, dword ptr [r11 + r8], 1
	vpinsrd xmm0, xmm0, dword ptr [r11 + rdx], 2
	vpinsrd xmm1, xmm1, dword ptr [r11 + r9], 2
	add r9, r11
	vpinsrd xmm0, xmm0, dword ptr [r11 + rsi], 3
	vpinsrd xmm1, xmm1, dword ptr [r11 + r9], 3
	vmovdqu xmmword ptr [r12 + rcx], xmm0
	vmovdqu xmmword ptr [r12 + rcx + 16], xmm1
	add rcx, 32
	cmp r13, rcx
	jne .L2f2d0
	mov rcx, qword ptr [rbp - 416]
	mov r9, qword ptr [rbp - 48]
	mov rax, rcx
	cmp ecx, r15d
	je .L2f371
.L2f34b:
	mov rcx, r11
	imul rcx, rax
	add rcx, qword ptr [rbp - 104]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2f360:
	mov edx, dword ptr [rcx]
	add rcx, r11
	mov dword ptr [r12 + 4*rax], edx
	inc rax
	cmp r15, rax
	jne .L2f360
.L2f371:
	mov rax, qword ptr [rbp - 104]
	xor r13d, r13d
	mov qword ptr [rbp - 352], rax
	jmp .L2f3b6
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2f390:
	inc qword ptr [rbp - 352]
	mov r10d, dword ptr [rbp - 72]
	mov r11d, dword ptr [rbp - 160]
	mov r14, qword ptr [rbp - 120]
	inc r13
	mov r9, r15
	cmp r13, 4
	je .L2f270
.L2f3b6:
	movzx ecx, byte ptr [r12 + r13]
	mov edx, 1
	imul ecx, r10d
	cmp r9d, 8
	jb .L2f8c0
	vmovd xmm2, r13d
	xor eax, eax
	cmp r9d, 32
	jb .L2f7ab
	vmovd xmm1, ecx
	vmovdqa xmm0, xmm3
	vmovdqa xmm14, xmm4
	vmovdqa xmmword ptr [rbp - 288], xmm2
	vpbroadcastd xmm3, xmm2
	vpxor xmm2, xmm2, xmm2
	xor eax, eax
	vpxor xmm4, xmm4, xmm4
	vxorpd xmm5, xmm5, xmm5
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2f410:
	vmovd xmm6, eax
	vpbroadcastd xmm6, xmm6
	vpor xmm8, xmm6, xmmword ptr [rip + pictures_block_ab8010]
	vpor xmm9, xmm13, xmm6
	vpor xmm7, xmm15, xmm6
	vpminsd xmm9, xmm9, xmm12
	vpminsd xmm7, xmm7, xmm12
	vpslld xmm9, xmm9, 2
	vpslld xmm7, xmm7, 2
	vpaddd xmm9, xmm9, xmm3
	vmovd ecx, xmm9
	vpextrd edx, xmm9, 1
	vpextrd r8d, xmm9, 2
	vpextrd r14d, xmm9, 3
	vpor xmm9, xmm10, xmm6
	vpaddd xmm10, xmm7, xmm3
	vpminsd xmm7, xmm9, xmm12
	vmovd ebx, xmm10
	vpextrd dword ptr [rbp - 144], xmm10, 3
	movsxd rcx, ecx
	movsxd r9, edx
	vpslld xmm7, xmm7, 2
	movsxd r15, r8d
	vpextrd edx, xmm10, 1
	vpextrd r8d, xmm10, 2
	movzx ecx, byte ptr [r12 + rcx]
	vpaddd xmm7, xmm7, xmm3
	vpminsd xmm8, xmm8, xmm12
	movsxd rbx, ebx
	vmovd dword ptr [rbp - 224], xmm7
	vpextrd dword ptr [rbp - 208], xmm7, 3
	vpslld xmm8, xmm8, 2
	movsxd rdx, edx
	vpaddd xmm8, xmm8, xmm3
	vmovd r11d, xmm8
	vpextrd r10d, xmm8, 1
	vpextrd edi, xmm8, 2
	vpextrd esi, xmm8, 3
	vpor xmm8, xmm6, xmm0
	vmovd xmm9, ecx
	vpinsrb xmm9, xmm9, byte ptr [r12 + r9], 1
	vpextrd r9d, xmm7, 2
	vpextrd ecx, xmm7, 1
	vpor xmm7, xmm14, xmm6
	vpminsd xmm8, xmm8, xmm12
	vpor xmm6, xmm6, xmmword ptr [rip + pictures_block_ab60f0]
	vpminsd xmm7, xmm7, xmm12
	movsxd r11, r11d
	movsxd r10, r10d
	movsxd rdi, edi
	movsxd rsi, esi
	vpslld xmm8, xmm8, 2
	vpslld xmm7, xmm7, 2
	vpaddd xmm8, xmm8, xmm3
	movsxd r9, r9d
	vpaddd xmm10, xmm7, xmm3
	vpextrd dword ptr [rbp - 64], xmm8, 1
	vpextrd dword ptr [rbp - 60], xmm8, 2
	vpextrd dword ptr [rbp - 184], xmm8, 3
	vpinsrb xmm9, xmm9, byte ptr [r12 + r15], 2
	movsxd r15, r14d
	movsxd r14, r8d
	vmovd r8d, xmm10
	movsxd r8, r8d
	vpinsrb xmm7, xmm9, byte ptr [r12 + r15], 3
	vmovd r15d, xmm8
	vpminsd xmm6, xmm6, xmm12
	vpslld xmm6, xmm6, 2
	vpaddd xmm6, xmm6, xmm3
	vpinsrb xmm7, xmm7, byte ptr [r12 + r11], 4
	vpextrd r11d, xmm10, 1
	vpinsrb xmm7, xmm7, byte ptr [r12 + r10], 5
	movsxd r10, ecx
	vmovd ecx, xmm6
	movsxd rcx, ecx
	movzx ecx, byte ptr [r12 + rcx]
	vpinsrb xmm7, xmm7, byte ptr [r12 + rdi], 6
	vpextrd edi, xmm10, 2
	movsxd rdi, edi
	vpinsrb xmm7, xmm7, byte ptr [r12 + rsi], 7
	movzx esi, byte ptr [r12 + rbx]
	vpextrd ebx, xmm10, 3
	vmovdqa xmm10, xmmword ptr [rip + pictures_block_ab65a0]
	vmovd xmm8, esi
	vpinsrb xmm8, xmm8, byte ptr [r12 + rdx], 1
	movsxd rdx, dword ptr [rbp - 144]
	movsxd rsi, dword ptr [rbp - 224]
	vpinsrb xmm8, xmm8, byte ptr [r12 + r14], 2
	vpinsrb xmm8, xmm8, byte ptr [r12 + rdx], 3
	vpextrd edx, xmm6, 1
	vpinsrb xmm8, xmm8, byte ptr [r12 + rsi], 4
	vpextrd esi, xmm6, 3
	movsxd rsi, esi
	vpinsrb xmm8, xmm8, byte ptr [r12 + r10], 5
	vpextrd r10d, xmm6, 2
	vpmovzxbd ymm6, xmm7
	vpinsrb xmm8, xmm8, byte ptr [r12 + r9], 6
	movsxd r9, dword ptr [rbp - 208]
	vpaddd ymm1, ymm1, ymm6
	vpinsrb xmm6, xmm8, byte ptr [r12 + r9], 7
	movsxd r9, r15d
	movzx r9d, byte ptr [r12 + r9]
	vpmovzxbd ymm6, xmm6
	vpaddd ymm2, ymm2, ymm6
	vmovd xmm6, r9d
	movsxd r9, dword ptr [rbp - 64]
	vpinsrb xmm6, xmm6, byte ptr [r12 + r9], 1
	movsxd r9, dword ptr [rbp - 60]
	vpinsrb xmm6, xmm6, byte ptr [r12 + r9], 2
	movsxd r9, dword ptr [rbp - 184]
	vpinsrb xmm6, xmm6, byte ptr [r12 + r9], 3
	vpinsrb xmm6, xmm6, byte ptr [r12 + r8], 4
	movsxd r8, r11d
	vpinsrb xmm6, xmm6, byte ptr [r12 + r8], 5
	mov r8d, dword ptr [rbp - 88]
	vpinsrb xmm6, xmm6, byte ptr [r12 + rdi], 6
	movsxd rdi, ebx
	vpinsrb xmm6, xmm6, byte ptr [r12 + rdi], 7
	mov rdi, qword ptr [rbp - 320]
	vpmovzxbd ymm6, xmm6
	vpaddd ymm4, ymm4, ymm6
	vmovd xmm6, ecx
	movsxd rcx, edx
	movsxd rdx, r10d
	vpinsrb xmm6, xmm6, byte ptr [r12 + rcx], 1
	lea ecx, [rax + 29]
	vpinsrb xmm6, xmm6, byte ptr [r12 + rdx], 2
	lea edx, [rax + 30]
	vpinsrb xmm6, xmm6, byte ptr [r12 + rsi], 3
	lea esi, [rax + 31]
	add eax, 32
	cmp ecx, r8d
	cmovge ecx, r8d
	cmp edx, r8d
	lea ecx, [r13 + 4*rcx]
	cmovge edx, r8d
	cmp esi, r8d
	movsxd rcx, ecx
	cmovge esi, r8d
	cmp eax, r8d
	vpinsrb xmm6, xmm6, byte ptr [r12 + rcx], 4
	lea ecx, [r13 + 4*rdx]
	movsxd rcx, ecx
	vpinsrb xmm6, xmm6, byte ptr [r12 + rcx], 5
	lea ecx, [r13 + 4*rsi]
	movsxd rcx, ecx
	vpinsrb xmm6, xmm6, byte ptr [r12 + rcx], 6
	mov ecx, r8d
	cmovl ecx, eax
	lea ecx, [r13 + 4*rcx]
	movsxd rcx, ecx
	vpinsrb xmm6, xmm6, byte ptr [r12 + rcx], 7
	vpmovzxbd ymm6, xmm6
	vpaddd ymm5, ymm5, ymm6
	cmp edi, eax
	jne .L2f410
	vpaddd ymm1, ymm2, ymm1
	mov r9, qword ptr [rbp - 48]
	vpaddd ymm1, ymm4, ymm1
	vpaddd ymm1, ymm5, ymm1
	vextracti128 xmm2, ymm1, 1
	vpaddd xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 238
	vpaddd xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 85
	vpaddd xmm1, xmm1, xmm2
	vmovd ecx, xmm1
	cmp r9d, edi
	jne .L2f776
	vmovdqa xmm3, xmmword ptr [rip + pictures_block_ab9150]
	vmovdqa xmm4, xmmword ptr [rip + pictures_block_ab58f0]
	mov ebx, dword ptr [rbp - 88]
	jmp .L2f8dc
.L2f776:
	vmovdqa xmm3, xmmword ptr [rip + pictures_block_ab9150]
	vmovdqa xmm4, xmmword ptr [rip + pictures_block_ab58f0]
	vmovdqa xmm2, xmmword ptr [rbp - 288]
	mov edx, dword ptr [rbp - 324]
	mov r10d, dword ptr [rbp - 72]
	mov ebx, dword ptr [rbp - 88]
	mov r14, qword ptr [rbp - 120]
	mov eax, edi
	test r9b, 24
	je .L2f8c0
.L2f7ab:
	vmovd xmm1, ecx
	vpbroadcastd xmm0, xmm2
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2f7c0:
	vmovd xmm2, eax
	lea ecx, [rax + 5]
	lea edx, [rax + 6]
	lea esi, [rax + 7]
	add eax, 8
	mov edi, ebx
	cmp ecx, ebx
	cmovge ecx, ebx
	cmp edx, ebx
	vpbroadcastd xmm2, xmm2
	lea ecx, [r13 + 4*rcx]
	cmovge edx, ebx
	cmp esi, ebx
	vpor xmm2, xmm13, xmm2
	movsxd rcx, ecx
	lea edx, [r13 + 4*rdx]
	cmovge esi, ebx
	cmp eax, ebx
	vpminsd xmm2, xmm2, xmm12
	movsxd rdx, edx
	lea esi, [r13 + 4*rsi]
	cmovl edi, eax
	vpslld xmm2, xmm2, 2
	movsxd rsi, esi
	lea edi, [r13 + 4*rdi]
	vpaddd xmm2, xmm2, xmm0
	movsxd rdi, edi
	vmovd r8d, xmm2
	vpextrd r9d, xmm2, 1
	vpextrd r10d, xmm2, 2
	vpextrd r11d, xmm2, 3
	movsxd r8, r8d
	movsxd r9, r9d
	movsxd r10, r10d
	movsxd r11, r11d
	movzx r8d, byte ptr [r12 + r8]
	vmovd xmm2, r8d
	vpinsrb xmm2, xmm2, byte ptr [r12 + r9], 1
	vpinsrb xmm2, xmm2, byte ptr [r12 + r10], 2
	vpinsrb xmm2, xmm2, byte ptr [r12 + r11], 3
	vpinsrb xmm2, xmm2, byte ptr [r12 + rcx], 4
	vpinsrb xmm2, xmm2, byte ptr [r12 + rdx], 5
	vpinsrb xmm2, xmm2, byte ptr [r12 + rsi], 6
	vpinsrb xmm2, xmm2, byte ptr [r12 + rdi], 7
	vpmovzxbd ymm2, xmm2
	vpaddd ymm1, ymm1, ymm2
	cmp r14d, eax
	jne .L2f7c0
	vextracti128 xmm0, ymm1, 1
	mov edx, dword ptr [rbp - 296]
	mov r9, qword ptr [rbp - 48]
	mov r10d, dword ptr [rbp - 72]
	vpaddd xmm0, xmm1, xmm0
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd ecx, xmm0
	cmp r9d, r14d
	je .L2f8dc
.L2f8c0:
	cmp edx, ebx
	mov eax, ebx
	cmovl eax, edx
	inc edx
	lea eax, [r13 + 4*rax]
	cdqe
	movzx eax, byte ptr [r12 + rax]
	add ecx, eax
	cmp r10d, edx
	jne .L2f8c0
.L2f8dc:
	cmp dword ptr [rbp - 176], 0
	mov r15, r9
	mov r14, qword ptr [rbp - 240]
	mov r9d, dword ptr [rbp - 96]
	jle .L2f390
	mov rax, qword ptr [rbp - 128]
	mov rdi, qword ptr [rbp - 352]
	mov r8d, dword ptr [rbp - 72]
	mov r11, qword ptr [rbp - 112]
	lea rsi, [r12 + r13]
	mov r10d, eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2f920:
	mov eax, ecx
	xor edx, edx
	div r9d
	cmp r8d, ebx
	mov byte ptr [rdi], al
	mov eax, ebx
	cmovl eax, r8d
	inc r8d
	add rdi, r14
	lea eax, [r13 + 4*rax]
	cdqe
	movzx eax, byte ptr [r12 + rax]
	add eax, ecx
	mov ecx, r10d
	sar ecx, 31
	andn ecx, ecx, r10d
	inc r10d
	shl ecx, 2
	movzx ecx, byte ptr [rsi + rcx]
	sub eax, ecx
	dec r11
	mov ecx, eax
	jne .L2f920
	jmp .L2f390
.L2f969:
	mov rdi, r12
	vzeroupper
	call qword ptr [rip + free_ptr]
.L2f975:
	mov r14, qword ptr [rbp - 392]
	mov eax, 1
	test r14, r14
	je .L2ff1e
	mov ebx, dword ptr [rbp + 32]
	mov ecx, 2064
	bextr r11d, ebx, ecx
	movzx edx, bh
	movzx esi, bl
	cmp r14, 4
	jae .L2f9cc
	mov r10, qword ptr [rbp - 56]
	xor edi, edi
	jmp .L2fe7c
.L2f9ae:
	mov r12, qword ptr [rbp - 256]
	mov r15, qword ptr [rbp - 96]
	mov r14, qword ptr [rbp - 120]
	jmp .L2e98b
.L2f9c2:
	mov eax, 1
	jmp .L2ff1e
.L2f9cc:
	mov r10, qword ptr [rbp - 56]
	vmovd xmm0, r11d
	vmovd xmm1, edx
	vmovd xmm2, esi
	cmp r14, 16
	jae .L2f9ea
	xor edi, edi
	jmp .L2fd3e
.L2f9ea:
	vmovdqa xmm4, xmmword ptr [rip + block_ab6580]
	vmovdqa ymm5, ymmword ptr [rip + pictures_block_ae9fe0]
	vmovdqa ymm6, ymmword ptr [rip + pictures_block_ae8da0]
	vmovdqa ymm7, ymmword ptr [rip + pictures_block_ae7f00]
	vmovdqa ymm9, ymmword ptr [rip + pictures_block_aeb400]
	vmovdqa ymm10, ymmword ptr [rip + pictures_block_ae9c40]
	vmovdqa ymm11, ymmword ptr [rip + pictures_block_ae9960]
	vmovdqa xmmword ptr [rbp - 160], xmm0
	vpbroadcastd ymm0, xmm0
	vmovdqa xmmword ptr [rbp - 144], xmm1
	vpbroadcastd ymm1, xmm1
	vpbroadcastd ymm13, xmm2
	mov rdi, r14
	xor r8d, r8d
	vmovdqa xmmword ptr [rbp - 224], xmm2
	and rdi, -16
	vpackusdw ymm0, ymm0, ymm0
	vpermq ymm8, ymm0, 216
	vpackusdw ymm0, ymm1, ymm1
	vpermq ymm12, ymm0, 216
	vpackusdw ymm0, ymm13, ymm13
	vpermq ymm13, ymm0, 216
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2fa80:
	vmovdqu ymm1, ymmword ptr [r10 + 4*r8]
	vmovdqa ymm2, ymmword ptr [rip + pictures_block_ae9340]
	vmovdqu ymm14, ymmword ptr [r10 + 4*r8 + 32]
	vpshufb ymm0, ymm1, ymm2
	vextracti128 xmm15, ymm0, 1
	vpunpckldq xmm0, xmm0, xmm15
	vpshufb ymm15, ymm14, ymm2
	vpermd ymm15, ymm4, ymm15
	vpblendd xmm2, xmm0, xmm15, 12
	vpshufb ymm0, ymm1, ymm5
	vextracti128 xmm15, ymm0, 1
	vpmovzxbw ymm2, xmm2
	vpunpckldq xmm0, xmm0, xmm15
	vpshufb ymm15, ymm14, ymm5
	vpermd ymm15, ymm4, ymm15
	vpblendd xmm0, xmm0, xmm15, 12
	vpshufb ymm15, ymm1, ymm7
	vpmullw ymm2, ymm10, ymm2
	vpshufb ymm1, ymm1, ymm6
	vextracti128 xmm3, ymm15, 1
	vpmovzxbw ymm0, xmm0
	vpunpckldq xmm3, xmm15, xmm3
	vpshufb ymm15, ymm14, ymm7
	vpermd ymm15, ymm4, ymm15
	vpblendd xmm3, xmm3, xmm15, 12
	vpmullw ymm0, ymm10, ymm0
	vpmovzxbw ymm15, xmm3
	vpmullw ymm3, ymm8, ymm15
	vpmulhuw ymm3, ymm9, ymm3
	vpsrlw ymm3, ymm3, 7
	vpmullw ymm3, ymm11, ymm3
	vpaddw ymm2, ymm3, ymm2
	vextracti128 xmm3, ymm1, 1
	vpextrb byte ptr [r10 + 4*r8], xmm2, 1
	vpextrb byte ptr [r10 + 4*r8 + 4], xmm2, 3
	vpextrb byte ptr [r10 + 4*r8 + 8], xmm2, 5
	vpextrb byte ptr [r10 + 4*r8 + 12], xmm2, 7
	vpextrb byte ptr [r10 + 4*r8 + 16], xmm2, 9
	vpextrb byte ptr [r10 + 4*r8 + 20], xmm2, 11
	vpextrb byte ptr [r10 + 4*r8 + 24], xmm2, 13
	vpextrb byte ptr [r10 + 4*r8 + 28], xmm2, 15
	vextracti128 xmm2, ymm2, 1
	vpunpckldq xmm1, xmm1, xmm3
	vpextrb byte ptr [r10 + 4*r8 + 32], xmm2, 1
	vpextrb byte ptr [r10 + 4*r8 + 36], xmm2, 3
	vpextrb byte ptr [r10 + 4*r8 + 40], xmm2, 5
	vpextrb byte ptr [r10 + 4*r8 + 44], xmm2, 7
	vpextrb byte ptr [r10 + 4*r8 + 48], xmm2, 9
	vpextrb byte ptr [r10 + 4*r8 + 52], xmm2, 11
	vpextrb byte ptr [r10 + 4*r8 + 56], xmm2, 13
	vpextrb byte ptr [r10 + 4*r8 + 60], xmm2, 15
	vpmullw ymm2, ymm12, ymm15
	vpmulhuw ymm2, ymm9, ymm2
	vpsrlw ymm2, ymm2, 7
	vpmullw ymm2, ymm11, ymm2
	vpaddw ymm0, ymm2, ymm0
	vpshufb ymm2, ymm14, ymm6
	vpextrb byte ptr [r10 + 4*r8 + 1], xmm0, 1
	vpextrb byte ptr [r10 + 4*r8 + 5], xmm0, 3
	vpextrb byte ptr [r10 + 4*r8 + 9], xmm0, 5
	vpextrb byte ptr [r10 + 4*r8 + 13], xmm0, 7
	vpextrb byte ptr [r10 + 4*r8 + 17], xmm0, 9
	vpextrb byte ptr [r10 + 4*r8 + 21], xmm0, 11
	vpextrb byte ptr [r10 + 4*r8 + 25], xmm0, 13
	vpextrb byte ptr [r10 + 4*r8 + 29], xmm0, 15
	vextracti128 xmm0, ymm0, 1
	vpermd ymm2, ymm4, ymm2
	vpextrb byte ptr [r10 + 4*r8 + 33], xmm0, 1
	vpextrb byte ptr [r10 + 4*r8 + 37], xmm0, 3
	vpextrb byte ptr [r10 + 4*r8 + 41], xmm0, 5
	vpextrb byte ptr [r10 + 4*r8 + 45], xmm0, 7
	vpextrb byte ptr [r10 + 4*r8 + 49], xmm0, 9
	vpextrb byte ptr [r10 + 4*r8 + 53], xmm0, 11
	vpextrb byte ptr [r10 + 4*r8 + 57], xmm0, 13
	vpextrb byte ptr [r10 + 4*r8 + 61], xmm0, 15
	vpmullw ymm0, ymm13, ymm15
	vpblendd xmm1, xmm1, xmm2, 12
	vpmovzxbw ymm1, xmm1
	vpmulhuw ymm0, ymm9, ymm0
	vpmullw ymm1, ymm10, ymm1
	vpsrlw ymm0, ymm0, 7
	vpmullw ymm0, ymm11, ymm0
	vpaddw ymm0, ymm0, ymm1
	vpextrb byte ptr [r10 + 4*r8 + 2], xmm0, 1
	vpextrb byte ptr [r10 + 4*r8 + 6], xmm0, 3
	vpextrb byte ptr [r10 + 4*r8 + 10], xmm0, 5
	vpextrb byte ptr [r10 + 4*r8 + 14], xmm0, 7
	vpextrb byte ptr [r10 + 4*r8 + 18], xmm0, 9
	vpextrb byte ptr [r10 + 4*r8 + 22], xmm0, 11
	vpextrb byte ptr [r10 + 4*r8 + 26], xmm0, 13
	vpextrb byte ptr [r10 + 4*r8 + 30], xmm0, 15
	vextracti128 xmm0, ymm0, 1
	vpextrb byte ptr [r10 + 4*r8 + 34], xmm0, 1
	vpextrb byte ptr [r10 + 4*r8 + 38], xmm0, 3
	vpextrb byte ptr [r10 + 4*r8 + 42], xmm0, 5
	vpextrb byte ptr [r10 + 4*r8 + 46], xmm0, 7
	vpextrb byte ptr [r10 + 4*r8 + 50], xmm0, 9
	vpextrb byte ptr [r10 + 4*r8 + 54], xmm0, 11
	vpextrb byte ptr [r10 + 4*r8 + 58], xmm0, 13
	vpextrb byte ptr [r10 + 4*r8 + 62], xmm0, 15
	add r8, 16
	cmp rdi, r8
	jne .L2fa80
	cmp r14, rdi
	je .L2ff1e
	vmovdqa xmm0, xmmword ptr [rbp - 160]
	vmovdqa xmm1, xmmword ptr [rbp - 144]
	vmovdqa xmm2, xmmword ptr [rbp - 224]
	test r14b, 12
	je .L2fe7c
.L2fd3e:
	vmovdqa xmm3, xmmword ptr [rip + pictures_block_ab6590]
	vmovdqa xmm4, xmmword ptr [rip + pictures_block_ab88a0]
	vmovdqa xmm5, xmmword ptr [rip + pictures_block_ab9350]
	vmovdqa xmm6, xmmword ptr [rip + pictures_block_ab6360]
	vmovdqa xmm7, xmmword ptr [rip + pictures_block_ab8d90]
	vmovdqa xmm8, xmmword ptr [rip + pictures_block_ab7490]
	mov r8, rdi
	mov rdi, r14
	vpbroadcastd xmm0, xmm0
	vpbroadcastd xmm1, xmm1
	vpbroadcastd xmm2, xmm2
	and rdi, -4
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2fd90:
	vmovdqu xmm9, xmmword ptr [r10 + 4*r8]
	vpsrld xmm10, xmm9, 24
	vpshufb xmm12, xmm9, xmm4
	vpmaddwd xmm11, xmm10, xmm0
	vpmullw xmm12, xmm12, xmm5
	vpackusdw xmm11, xmm11, xmm11
	vpmulhuw xmm11, xmm11, xmm3
	vpsrlw xmm11, xmm11, 7
	vpmullw xmm11, xmm11, xmm6
	vpaddw xmm11, xmm11, xmm12
	vpshufb xmm12, xmm9, xmm7
	vpshufb xmm9, xmm9, xmm8
	vpextrb byte ptr [r10 + 4*r8], xmm11, 1
	vpextrb byte ptr [r10 + 4*r8 + 4], xmm11, 3
	vpextrb byte ptr [r10 + 4*r8 + 8], xmm11, 5
	vpextrb byte ptr [r10 + 4*r8 + 12], xmm11, 7
	vpmaddwd xmm11, xmm10, xmm1
	vpmaddwd xmm10, xmm10, xmm2
	vpmullw xmm12, xmm12, xmm5
	vpmullw xmm9, xmm9, xmm5
	vpackusdw xmm11, xmm11, xmm11
	vpackusdw xmm10, xmm10, xmm10
	vpmulhuw xmm11, xmm11, xmm3
	vpmulhuw xmm10, xmm10, xmm3
	vpsrlw xmm11, xmm11, 7
	vpsrlw xmm10, xmm10, 7
	vpmullw xmm11, xmm11, xmm6
	vpmullw xmm10, xmm10, xmm6
	vpaddw xmm11, xmm11, xmm12
	vpaddw xmm9, xmm10, xmm9
	vpextrb byte ptr [r10 + 4*r8 + 1], xmm11, 1
	vpextrb byte ptr [r10 + 4*r8 + 5], xmm11, 3
	vpextrb byte ptr [r10 + 4*r8 + 9], xmm11, 5
	vpextrb byte ptr [r10 + 4*r8 + 13], xmm11, 7
	vpextrb byte ptr [r10 + 4*r8 + 2], xmm9, 1
	vpextrb byte ptr [r10 + 4*r8 + 6], xmm9, 3
	vpextrb byte ptr [r10 + 4*r8 + 10], xmm9, 5
	vpextrb byte ptr [r10 + 4*r8 + 14], xmm9, 7
	add r8, 4
	cmp rdi, r8
	jne .L2fd90
	jmp .L2ff15
.L2fe7c:
	movzx r8d, byte ptr [r10 + 4*rdi + 3]
	mov r9d, r11d
	movzx r10d, byte ptr [r10 + 4*rdi]
	mov rcx, qword ptr [rbp - 56]
	imul r9d, r8d
	imul r10d, r10d, 154
	imul r9d, r9d, 32897
	shr r9d, 23
	imul ebx, r9d, 102
	add ebx, r10d
	mov byte ptr [rcx + 4*rdi], bh
	mov ebx, edx
	mov rcx, qword ptr [rbp - 56]
	imul ebx, r8d
	imul r8d, esi
	movzx r10d, byte ptr [rcx + 4*rdi + 1]
	imul r9d, ebx, 32897
	mov rcx, qword ptr [rbp - 56]
	imul r8d, r8d, 32897
	shr r9d, 23
	shr r8d, 23
	imul r10d, r10d, 154
	imul ebx, r9d, 102
	add ebx, r10d
	mov r10, qword ptr [rbp - 56]
	mov byte ptr [rcx + 4*rdi + 1], bh
	imul ebx, r8d, 102
	mov rcx, qword ptr [rbp - 56]
	movzx r9d, byte ptr [r10 + 4*rdi + 2]
	mov r10, qword ptr [rbp - 56]
	imul r9d, r9d, 154
	add ebx, r9d
	mov byte ptr [rcx + 4*rdi + 2], bh
	inc rdi
.L2ff15:
	cmp r14, rdi
	jne .L2fe7c
.L2ff1e:
	add rsp, 456
	pop rbx
	pop r12
	pop r13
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
	.size resize_picture, . - resize_picture
.endif

// Computes the filter weights for one resize direction.
.ifndef FROM_C_build_resize_filter
	.section .text.build_resize_filter,"ax",@progbits
	.globl build_resize_filter
	.type build_resize_filter,@function
build_resize_filter:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	vmovsd qword ptr [rbp - 72], xmm0
	vcvtsi2sd xmm0, xmm15, esi
	mov r15, qword ptr [rip + malloc_ptr]
	mov r14, rdi
	mov ebx, edx
	mov r12d, esi
	vdivsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 64], xmm0
	vmaxsd xmm0, xmm0, qword ptr [rip + long_aee840]
	vmovsd qword ptr [rbp - 56], xmm0
	vaddsd xmm0, xmm0, xmm0
	vcvttsd2si eax, xmm0
	lea ecx, [rax + 2]
	mov qword ptr [rbp - 96], rax
	movsxd rax, esi
	movsxd r13, ecx
	mov dword ptr [rdi], ecx
	mov dword ptr [rdi + 4], edx
	mov dword ptr [rdi + 8], 0
	mov dword ptr [rbp - 44], ecx
	imul r13, rax
	shl r13, 2
	mov rdi, r13
	call r15
	mov rcx, r15
	mov rdi, r13
	mov r15, rax
	mov qword ptr [r14 + 16], rax
	call rcx
	mov rcx, rax
	mov qword ptr [r14 + 24], rax
	xor eax, eax
	mov qword ptr [rbp - 112], r14
	test r15, r15
	je .L302a0
	test rcx, rcx
	je .L302a0
	mov eax, 1
	test r12d, r12d
	jle .L302a0
	mov esi, dword ptr [rbp - 44]
	vmovq xmm0, qword ptr [rip + pictures_block_ab6350]
	vmovapd xmm1, xmmword ptr [rip + block_ab58e0]
	vmovsd xmm2, qword ptr [rip + long_aee9c0]
	vmovsd xmm3, qword ptr [rip + long_aee918]
	vmovapd xmm4, xmmword ptr [rip + block_ab8b60]
	vmovsd xmm5, qword ptr [rip + long_aee840]
	vmovss xmm7, dword ptr [rip + int_aedad8]
	vmovsd xmm13, qword ptr [rbp - 72]
	vmovsd xmm14, qword ptr [rbp - 64]
	vmovsd xmm15, qword ptr [rbp - 56]
	mov r8d, r12d
	lea edx, [rbx - 1]
	xor r11d, r11d
	vxorpd xmm6, xmm6, xmm6
	vpxor xmm10, xmm10, xmm10
	xor r13d, r13d
	xor r12d, r12d
	mov qword ptr [rbp - 88], r8
	mov edi, esi
	mov r10d, esi
	mov eax, edi
	shr r10d, 3
	and eax, -8
	shl r10, 5
	mov qword ptr [rbp - 104], rax
	movsxd rax, dword ptr [rbp - 96]
	lea rax, [4*rax + 8]
	mov qword ptr [rbp - 80], rax
	jmp .L30096
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L30080:
	mov rax, qword ptr [rbp - 80]
.L30084:
	inc r12
	add rcx, rax
	add r15, rax
	cmp r12, r8
	je .L3029b
.L30096:
	vmovq xmm8, r12
	cmp dword ptr [rbp - 96], -1
	vpunpckldq xmm8, xmm8, xmm0
	vsubpd xmm8, xmm8, xmm1
	vshufpd xmm11, xmm8, xmm8, 1
	vaddsd xmm8, xmm11, xmm8
	vaddsd xmm8, xmm8, xmm2
	vfmadd213sd xmm8, xmm14, xmm13
	vaddsd xmm12, xmm8, xmm3
	jl .L30084
	vsubsd xmm8, xmm12, xmm15
	xor eax, eax
	vroundsd xmm11, xmm8, xmm8, 11
	vcvttsd2si r8d, xmm8
	vucomisd xmm11, xmm8
	vxorpd xmm11, xmm11, xmm11
	seta al
	xor esi, esi
	sub r8d, eax
	inc r8d
	movsxd r9, r8d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L300f0:
	mov r14d, r13d
	lea r13d, [r8 + rsi]
	mov rax, r9
	vcvtsi2sd xmm8, xmm0, r13d
	cmp r13d, edx
	cmovge r13d, edx
	add rax, rsi
	cmovs r13d, r11d
	vsubsd xmm8, xmm8, xmm12
	cmp r13d, ebx
	mov dword ptr [r15 + 4*rsi], r13d
	cmovl ebx, r13d
	cmp r13d, r14d
	cmovle r13d, r14d
	vdivsd xmm8, xmm8, xmm15
	vxorpd xmm9, xmm8, xmm4
	vmaxsd xmm8, xmm9, xmm8
	vsubsd xmm8, xmm5, xmm8
	vmaxsd xmm8, xmm8, xmm6
	vcvtsd2ss xmm8, xmm8, xmm8
	vmovss dword ptr [rcx + 4*rsi], xmm8
	vcvtss2sd xmm8, xmm8, xmm8
	inc rsi
	vaddsd xmm11, xmm11, xmm8
	cmp rdi, rsi
	jne .L300f0
	cmp dword ptr [rbp - 44], 8
	mov rax, qword ptr [rbp - 112]
	mov dword ptr [rax + 4], ebx
	mov dword ptr [rax + 8], r13d
	jae .L30180
	mov r8, qword ptr [rbp - 88]
	xor eax, eax
	jmp .L30285
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L30180:
	vucomisd xmm11, xmm6
	vmovdqa ymm14, ymmword ptr [rip + pictures_block_aeb800]
	vmovdqa ymm15, ymmword ptr [rip + pictures_block_aed720]
	mov r8, qword ptr [rbp - 88]
	vbroadcastsd ymm12, xmm11
	seta al
	vmovd xmm8, eax
	xor eax, eax
	vpbroadcastb xmm8, xmm8
	vpmovzxwd ymm8, xmm8
	vpslld ymm13, ymm8, 31
	jmp .L30204
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L301c0:
	vpcmpeqq ymm8, ymm14, ymm10
	vpcmpeqq ymm9, ymm15, ymm10
	vpackssdw ymm8, ymm8, ymm9
	vpbroadcastd ymm9, dword ptr [rip + int_aedad8]
	vpermq ymm8, ymm8, 216
	vpand ymm8, ymm8, ymm9
.L301e3:
	vpbroadcastq ymm9, qword ptr [rip + pictures_long_aee360]
	vmovdqu ymmword ptr [rcx + rax], ymm8
	add rax, 32
	vpaddq ymm14, ymm14, ymm9
	vpaddq ymm15, ymm15, ymm9
	cmp r10, rax
	je .L30240
.L30204:
	vucomisd xmm11, xmm6
	jbe .L301c0
	vmaskmovps ymm8, ymm13, ymmword ptr [rcx + rax]
	vcvtps2pd ymm9, xmm8
	vextractf128 xmm8, ymm8, 1
	vcvtps2pd ymm8, xmm8
	vdivpd ymm9, ymm9, ymm12
	vdivpd ymm8, ymm8, ymm12
	vcvtpd2ps xmm9, ymm9
	vcvtpd2ps xmm8, ymm8
	vinsertf128 ymm8, ymm9, xmm8, 1
	jmp .L301e3
	.byte 0x0f,0x1f,0x40,0x00
.L30240:
	vmovsd xmm13, qword ptr [rbp - 72]
	vmovsd xmm14, qword ptr [rbp - 64]
	vmovsd xmm15, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 104]
	mov rax, rsi
	cmp esi, edi
	jne .L30285
	jmp .L30080
	nop
.L30260:
	vmovss xmm8, dword ptr [rcx + 4*rax]
	vcvtss2sd xmm8, xmm8, xmm8
	vdivsd xmm8, xmm8, xmm11
	vcvtsd2ss xmm12, xmm8, xmm8
.L30274:
	vmovss dword ptr [rcx + 4*rax], xmm12
	inc rax
	cmp rdi, rax
	je .L30080
.L30285:
	vucomisd xmm11, xmm6
	ja .L30260
	vmovaps xmm12, xmm7
	test rax, rax
	je .L30274
	vxorps xmm12, xmm12, xmm12
	jmp .L30274
.L3029b:
	mov eax, 1
.L302a0:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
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
	.size build_resize_filter, . - build_resize_filter
.endif

// Shrinks an RGB image to RGBA by averaging source pixels.
.ifndef FROM_C_downscale_image
	.section .text.downscale_image,"ax",@progbits
	.globl downscale_image
	.type downscale_image,@function
downscale_image:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	mov qword ptr [rsp + 8], r9
	mov dword ptr [rsp - 116], ecx
	mov dword ptr [rsp - 60], edx
	mov dword ptr [rsp - 96], esi
	mov dword ptr [rsp - 100], r8d
	test r8d, r8d
	jle .L4a7c3
	movsxd rax, dword ptr [rsp - 96]
	mov ecx, dword ptr [rsp - 116]
	vmovdqa xmm2, xmmword ptr [rip + pictures_block_ab6370]
	vmovdqa xmm3, xmmword ptr [rip + pictures_block_ab78e0]
	vmovdqa xmm4, xmmword ptr [rip + pictures_block_ab5f50]
	vmovq xmm5, qword ptr [rip + pictures_long_ab8880]
	vmovq xmm8, qword ptr [rip + pictures_long_ab8890]
	vmovq xmm7, qword ptr [rip + pictures_long_ab76b0]
	mov r8, rdi
	mov qword ptr [rsp - 80], rdi
	lea r9, [rax + 2*rax]
	mov qword ptr [rsp - 40], rax
	lea rax, [rdi + 3]
	mov qword ptr [rsp - 48], rcx
	mov ecx, dword ptr [rsp - 100]
	mov qword ptr [rsp], rax
	mov rax, r9
	mov qword ptr [rsp - 112], r9
	neg rax
	mov qword ptr [rsp + 72], rax
	mov rax, -3
	sub rax, rdi
	mov qword ptr [rsp - 24], rcx
	mov qword ptr [rsp - 8], rax
	xor eax, eax
	jmp .L4a240
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4a230:
	mov rax, qword ptr [rsp - 16]
	cmp rax, qword ptr [rsp - 24]
	je .L4a7c3
.L4a240:
	mov esi, dword ptr [rsp - 60]
	mov rdi, rax
	mov ecx, dword ptr [rsp - 100]
	mov eax, esi
	imul eax, edi
	cdq
	idiv ecx
	mov qword ptr [rsp - 88], rdi
	mov r11d, eax
	lea rax, [rdi + 1]
	mov qword ptr [rsp - 16], rax
	imul eax, esi
	cdq
	idiv ecx
	lea ecx, [r11 + 1]
	cmp eax, ecx
	cmovg ecx, eax
	cmp dword ptr [rsp - 116], 0
	mov dword ptr [rsp - 92], ecx
	jle .L4a230
	mov rcx, qword ptr [rsp - 88]
	imul rcx, qword ptr [rsp - 48]
	mov eax, dword ptr [rsp - 92]
	movsxd rdx, r11d
	xor edi, edi
	mov qword ptr [rsp + 24], rdx
	sub eax, r11d
	mov dword ptr [rsp - 56], eax
	mov qword ptr [rsp - 88], rcx
	mov rcx, qword ptr [rsp - 40]
	imul rcx, rdx
	mov qword ptr [rsp + 16], rcx
	jmp .L4a307
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4a2c0:
	mov edi, dword ptr [rsp - 52]
	xor edx, edx
	mov rsi, qword ptr [rsp + 40]
	add rsi, qword ptr [rsp - 88]
	div edi
	mov rcx, qword ptr [rsp + 8]
	xor edx, edx
	mov byte ptr [rcx + 4*rsi], al
	mov eax, ebx
	div edi
	xor edx, edx
	mov byte ptr [rcx + 4*rsi + 1], al
	mov eax, r11d
	div edi
	mov byte ptr [rcx + 4*rsi + 2], al
	mov byte ptr [rcx + 4*rsi + 3], -1
	mov rcx, qword ptr [rsp + 32]
	mov rdi, rcx
	cmp rcx, qword ptr [rsp - 48]
	je .L4a230
.L4a307:
	mov esi, dword ptr [rsp - 96]
	mov ecx, dword ptr [rsp - 116]
	mov eax, esi
	imul eax, edi
	cdq
	idiv ecx
	mov qword ptr [rsp + 40], rdi
	mov r11d, eax
	lea rax, [rdi + 1]
	mov qword ptr [rsp + 32], rax
	imul eax, esi
	cdq
	idiv ecx
	lea ecx, [r11 + 1]
	movsxd rdx, r11d
	mov rdi, qword ptr [rsp]
	mov r13, qword ptr [rsp + 24]
	mov qword ptr [rsp + 64], rdx
	cmp eax, ecx
	cmovg ecx, eax
	xor r10d, r10d
	xor ebx, ebx
	sub ecx, r11d
	xor r11d, r11d
	mov eax, ecx
	imul eax, dword ptr [rsp - 56]
	mov qword ptr [rsp + 104], rcx
	mov dword ptr [rsp - 52], eax
	lea eax, [rcx + 2*rcx]
	movsxd rcx, eax
	mov rax, qword ptr [rsp + 16]
	mov qword ptr [rsp + 48], rcx
	add rax, rdx
	mov rdx, qword ptr [rsp - 8]
	lea rax, [rax + 2*rax]
	lea r15, [rax + r8]
	lea r14, [rdi + rax]
	lea rsi, [r15 + rcx]
	mov qword ptr [rsp + 96], r15
	mov qword ptr [rsp + 80], r14
	sub rdx, rax
	xor eax, eax
	mov qword ptr [rsp + 88], rsi
	mov qword ptr [rsp - 72], rdx
	jmp .L4a3f4
.L4a3a6:
	vmovdqa xmm2, xmmword ptr [rip + pictures_block_ab6370]
	vmovdqa xmm3, xmmword ptr [rip + pictures_block_ab78e0]
	vmovdqa xmm4, xmmword ptr [rip + pictures_block_ab5f50]
	mov r8, qword ptr [rsp - 80]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4a3d0:
	mov r9, qword ptr [rsp - 112]
.L4a3d5:
	sub qword ptr [rsp - 72], r9
	inc r13
	inc r10
	add rsi, r9
	add r14, r9
	add r15, r9
	cmp dword ptr [rsp - 92], r13d
	je .L4a2c0
.L4a3f4:
	cmp rsi, r14
	mov r12, r14
	mov rcx, r9
	mov rdx, qword ptr [rsp + 88]
	cmova r12, rsi
	imul rcx, r10
	add rdx, rcx
	add rcx, qword ptr [rsp + 80]
	cmp rdx, rcx
	cmova rcx, rdx
	mov rdx, qword ptr [rsp + 72]
	xor edi, edi
	imul rdx, r10
	sub rdx, qword ptr [rsp + 96]
	lea rdx, [rdx + rcx - 3]
	movabs rcx, -6148914691236517205
	test rdx, rdx
	setne dil
	sub rdx, rdi
	mulx rcx, rcx, rcx
	cmp dword ptr [rsp + 104], 0
	jle .L4a3d0
	mov rdx, r13
	imul rdx, qword ptr [rsp - 40]
	shr rcx
	add rdx, qword ptr [rsp + 64]
	lea rbp, [rdx + 2*rdx]
	lea rdx, [rdi + rcx + 1]
	add rbp, r8
	cmp rdx, 4
	jae .L4a480
	mov rcx, rbp
.L4a474:
	mov r9, qword ptr [rsp - 112]
	jmp .L4a78b
	.byte 0x66,0x90
.L4a480:
	mov r9, rdi
	inc rdi
	mov qword ptr [rsp - 32], rdx
	neg r9
	mov qword ptr [rsp + 56], r9
	cmp rdx, 16
	jae .L4a4a1
	xor r8d, r8d
	jmp .L4a6a7
.L4a4a1:
	vmovd xmm10, eax
	mov rax, qword ptr [rsp - 72]
	mov r8, rdx
	vmovd xmm11, r11d
	vmovd xmm3, ebx
	movabs rcx, 9223372036854775792
	vpxor xmm14, xmm14, xmm14
	vpxor xmm13, xmm13, xmm13
	vpxor xmm12, xmm12, xmm12
	and r8, rcx
	mov rcx, r15
	lea rdx, [r12 + rax]
	movabs rax, -6148914691236517205
	add rdx, r9
	mulx rax, rax, rax
	shr rax
	add rax, rdi
	and rax, -16
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4a500:
	vmovq xmm15, qword ptr [rcx + 16]
	vmovdqu xmm1, xmmword ptr [rcx]
	vmovq xmm6, qword ptr [rip + pictures_long_ab7320]
	vmovdqu ymmword ptr [rsp + 160], ymm3
	vmovdqu xmm2, xmmword ptr [rcx + 24]
	vmovdqa xmm9, xmm7
	vpshufb xmm0, xmm15, xmm5
	vpshufb xmm3, xmm1, xmm8
	vpshufb xmm4, xmm1, xmm6
	vpshufb xmm6, xmm2, xmm6
	vpor xmm0, xmm3, xmm0
	vpshufb xmm3, xmm15, xmm7
	vmovdqa xmm7, xmm5
	vmovdqa xmmword ptr [rsp + 112], xmm0
	vpor xmm0, xmm4, xmm3
	vmovq xmm3, qword ptr [rip + pictures_long_ab6770]
	vmovdqa xmmword ptr [rsp + 128], xmm0
	vmovq xmm0, qword ptr [rip + pictures_long_ab7cd0]
	vpshufb xmm4, xmm15, xmm3
	vpshufb xmm1, xmm1, xmm0
	vpor xmm1, xmm1, xmm4
	vmovq xmm4, qword ptr [rcx + 40]
	add rcx, 48
	add rax, -16
	vmovdqa xmmword ptr [rsp + 144], xmm1
	vpmovzxbd ymm1, qword ptr [rsp + 112]
	vpshufb xmm15, xmm4, xmm5
	vpshufb xmm5, xmm2, xmm8
	vpshufb xmm2, xmm2, xmm0
	vpor xmm5, xmm15, xmm5
	vpshufb xmm15, xmm4, xmm9
	vpshufb xmm4, xmm4, xmm3
	vmovdqu ymm3, ymmword ptr [rsp + 160]
	vpaddd ymm10, ymm10, ymm1
	vpor xmm2, xmm2, xmm4
	vpmovzxbd ymm4, xmm5
	vpor xmm6, xmm15, xmm6
	vmovdqa xmm5, xmm7
	vmovdqa xmm7, xmm9
	vpmovzxbd ymm1, xmm6
	vpaddd ymm12, ymm12, ymm4
	vpmovzxbd ymm4, qword ptr [rsp + 128]
	vpaddd ymm13, ymm13, ymm1
	vpmovzxbd ymm1, xmm2
	vpaddd ymm14, ymm14, ymm1
	vpaddd ymm3, ymm3, ymm4
	vpmovzxbd ymm4, qword ptr [rsp + 144]
	vpaddd ymm11, ymm11, ymm4
	jne .L4a500
	vpaddd ymm0, ymm14, ymm11
	mov rdx, qword ptr [rsp - 32]
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd r11d, xmm0
	vpaddd ymm0, ymm13, ymm3
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd ebx, xmm0
	vpaddd ymm0, ymm12, ymm10
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd eax, xmm0
	cmp rdx, r8
	je .L4a3a6
	vmovdqa xmm2, xmmword ptr [rip + pictures_block_ab6370]
	vmovdqa xmm3, xmmword ptr [rip + pictures_block_ab78e0]
	vmovdqa xmm4, xmmword ptr [rip + pictures_block_ab5f50]
	test dl, 12
	je .L4a7b2
.L4a6a7:
	add r12, qword ptr [rsp - 72]
	movabs rcx, 9223372036854775792
	vmovd xmm9, eax
	movabs rax, -6148914691236517205
	vmovd xmm11, r11d
	vmovd xmm10, ebx
	add r12, qword ptr [rsp + 56]
	lea r9, [rcx + 12]
	and r9, rdx
	lea rcx, [r9 + 2*r9]
	add rcx, rbp
	mov rdx, r12
	mulx rax, rax, rax
	shr rax
	add rdi, rax
	lea rax, [r8 + 2*r8]
	and rdi, -4
	add rax, r15
	sub r8, rdi
	.byte 0x0f,0x1f,0x40,0x00
.L4a700:
	vmovq xmm0, qword ptr [rax]
	vpinsrd xmm0, xmm0, dword ptr [rax + 8], 2
	add rax, 12
	add r8, 4
	vpshufb xmm1, xmm0, xmm2
	vpshufb xmm6, xmm0, xmm3
	vpshufb xmm0, xmm0, xmm4
	vpaddd xmm9, xmm9, xmm1
	vpaddd xmm10, xmm10, xmm6
	vpaddd xmm11, xmm11, xmm0
	jne .L4a700
	vpshufd xmm0, xmm11, 238
	mov r8, qword ptr [rsp - 80]
	vpaddd xmm0, xmm11, xmm0
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd r11d, xmm0
	vpshufd xmm0, xmm10, 238
	vpaddd xmm0, xmm10, xmm0
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd ebx, xmm0
	vpshufd xmm0, xmm9, 238
	vpaddd xmm0, xmm9, xmm0
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd eax, xmm0
	cmp qword ptr [rsp - 32], r9
	mov r9, qword ptr [rsp - 112]
	je .L4a3d5
.L4a78b:
	add rbp, qword ptr [rsp + 48]
.L4a790:
	movzx edx, byte ptr [rcx]
	movzx r12d, byte ptr [rcx + 1]
	movzx edi, byte ptr [rcx + 2]
	add rcx, 3
	add eax, edx
	add ebx, r12d
	add r11d, edi
	cmp rcx, rbp
	jb .L4a790
	jmp .L4a3d5
.L4a7b2:
	lea rcx, [r8 + 2*r8]
	mov r8, qword ptr [rsp - 80]
	add rcx, rbp
	jmp .L4a474
.L4a7c3:
	add rsp, 200
	pop rbx
	pop r12
	pop r13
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
	.size downscale_image, . - downscale_image
.endif

// Unsure: adjusts the corner pixels of a square picture, apparently to round them.
.ifndef FROM_C_round_picture_corners
	.section .text.round_picture_corners,"ax",@progbits
	.globl round_picture_corners
	.type round_picture_corners,@function
round_picture_corners:
	vcvtsi2ss xmm1, xmm15, esi
	vdivss xmm0, xmm1, dword ptr [rip + pictures_int_aedfcc]
	vmovss xmm3, dword ptr [rip + int_aedd28]
	vmovss xmm4, dword ptr [rip + int_aeddd0]
	vmovss xmm6, dword ptr [rip + int_aedad8]
	vmovd xmm7, dword ptr [rip + block_ab7310]
	mov eax, esi
	xor edx, edx
	vxorps xmm5, xmm5, xmm5
	xor esi, esi
	lea rcx, [4*rax]
	vaddss xmm2, xmm0, dword ptr [rip + int_aedc74]
	vsubss xmm1, xmm1, xmm0
	vmulss xmm2, xmm2, xmm2
	jmp .L6c15f
.L6c150:
	inc rsi
	add rdx, rcx
	cmp rsi, rax
	je .L6c274
.L6c15f:
	test rsi, rsi
	js .L6c170
	vcvtsi2ss xmm8, xmm15, rsi
	jmp .L6c18a
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L6c170:
	mov r9d, esi
	mov r8, rsi
	shr r8
	and r9d, 1
	or r9, r8
	vcvtsi2ss xmm8, xmm15, r9
	vaddss xmm8, xmm8, xmm8
.L6c18a:
	vaddss xmm9, xmm8, xmm3
	vsubss xmm8, xmm0, xmm8
	vucomiss xmm9, xmm1
	vaddss xmm8, xmm8, xmm4
	seta r9b
	vucomiss xmm0, xmm9
	seta r8b
	ja .L6c1ae
	vsubss xmm8, xmm9, xmm1
.L6c1ae:
	vmulss xmm9, xmm8, xmm8
	or r8b, r9b
	mov r9, rdx
	xor r10d, r10d
	jmp .L6c200
.L6c1be:
	mov r11d, r9d
	vbroadcastss xmm10, xmm10
	and r11d, -4
	vpmovzxbd xmm11, dword ptr [rdi + r11]
	vcvtdq2ps xmm11, xmm11
	vmulps xmm10, xmm10, xmm11
	vcvttps2dq xmm10, xmm10
	vpshufb xmm10, xmm10, xmm7
	vmovd dword ptr [rdi + r11], xmm10
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L6c1f0:
	inc r10
	add r9, 4
	cmp rax, r10
	je .L6c150
.L6c200:
	vcvtsi2ss xmm10, xmm15, r10d
	vaddss xmm11, xmm10, xmm3
	vucomiss xmm0, xmm11
	jbe .L6c220
	vsubss xmm10, xmm0, xmm10
	vaddss xmm10, xmm10, xmm4
	jmp .L6c22f
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L6c220:
	vucomiss xmm11, xmm1
	vxorps xmm10, xmm10, xmm10
	jbe .L6c22f
	vsubss xmm10, xmm11, xmm1
.L6c22f:
	test r8b, r8b
	je .L6c1f0
	vucomiss xmm10, xmm5
	jbe .L6c1f0
	vucomiss xmm8, xmm5
	jbe .L6c1f0
	vfmadd213ss xmm10, xmm10, xmm9
	vucomiss xmm10, xmm2
	jbe .L6c1f0
	vsqrtss xmm11, xmm10, xmm10
	vxorps xmm10, xmm10, xmm10
	vucomiss xmm11, xmm0
	jae .L6c1be
	vsubss xmm10, xmm0, xmm11
	vucomiss xmm6, xmm10
	ja .L6c1be
	jmp .L6c1f0
.L6c274:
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
	.size round_picture_corners, . - round_picture_corners
.endif

// Stops the header picture thread and frees its buffers.
.ifndef FROM_C_stop_header_picture_thread_92750
	.section .text.stop_header_picture_thread_92750,"ax",@progbits
	.globl stop_header_picture_thread_92750
	.type stop_header_picture_thread_92750,@function
stop_header_picture_thread_92750:
	push rbp
	mov rbp, rsp
	cmp dword ptr [rip + data_44953cc], 0
	je .L92780
	mov dword ptr [rip + data_44953c8], 0
	xor esi, esi
	mov rdi, qword ptr [rip + data_44953c0]
	call qword ptr [rip + pthread_join_ptr]
	mov dword ptr [rip + data_44953cc], 0
.L92780:
	call reset_header_media_state_97b80
	mov qword ptr [rip + header_video_address_v1003], 0
	mov dword ptr [rip + is_header_thread_running_v1003], 0
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size stop_header_picture_thread_92750, . - stop_header_picture_thread_92750
.endif

// Thread that loads header pictures and videos and feeds their frames to the menu.
.ifndef FROM_C_run_header_picture_thread_949b0
	.section .text.run_header_picture_thread_949b0,"ax",@progbits
	.globl run_header_picture_thread_949b0
	.type run_header_picture_thread_949b0,@function
run_header_picture_thread_949b0:
	cmp dword ptr [rip + data_44953c8], 0
	je .L97b6e
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 456
	mov rbx, qword ptr [rip + clock_gettime_ptr]
	mov r15, qword ptr [rip + usleep_ptr]
	movabs r14, 4835703278458516699
	lea r12, [rbp - 464]
	mov r13d, 65424
	jmp .L94a18
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L94a00:
	mov edi, 250000
.L94a05:
	vzeroupper
	call r15
	cmp dword ptr [rip + data_44953c8], 0
	je .L97b5d
.L94a18:
	mov edi, 4
	lea rsi, [rbp - 384]
	call rbx
	mov rdx, r14
	imul rax, qword ptr [rbp - 384], 1000
	mulx rcx, rcx, qword ptr [rbp - 376]
	shr rcx, 18
	add rcx, rax
	mov qword ptr [rbp - 112], rcx
	cmp rcx, qword ptr [rip + header_next_check_at_v1003]
	jae .L94a70
	mov rsi, qword ptr [rip + header_video_address_v1003]
	test rsi, rsi
	jne .L94b42
	jmp .L94a00
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L94a70:
	lea rax, [rcx + 250]
	mov qword ptr [rip + header_next_check_at_v1003], rax
	mov rsi, qword ptr [rip + header_box_address_v1003]
	add rsi, r13
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L94aa9
	mov rdi, rsi
	lea rsi, [rbp - 384]
	mov edx, 16
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L94ac0
.L94aa9:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 384]
	mov ecx, 16
	call read_game_memory_81670
.L94ac0:
	mov ecx, dword ptr [rbp - 384]
	mov rsi, qword ptr [rbp - 376]
	xor ecx, 826429512
	or ecx, eax
	setne al
	cmp rsi, 65536
	setb cl
	or cl, al
	cmp cl, 1
	jne .L94b30
	xor esi, esi
	mov qword ptr [rbp - 376], 0
	cmp rsi, qword ptr [rip + header_video_address_v1003]
	je .L94b39
.L94aff:
	call reset_header_media_state_97b80
	mov rsi, qword ptr [rbp - 376]
	mov qword ptr [rip + header_video_address_v1003], rsi
	mov dword ptr [rip + is_header_thread_running_v1003], 0
	test rsi, rsi
	jne .L94b42
	jmp .L94a00
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L94b30:
	cmp rsi, qword ptr [rip + header_video_address_v1003]
	jne .L94aff
.L94b39:
	test rsi, rsi
	je .L94a00
.L94b42:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L94b60
	mov rdi, rsi
	mov rsi, r12
	mov edx, 80
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L94b73
	nop
.L94b60:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rdx, r12
	mov ecx, 80
	call read_game_memory_81670
.L94b73:
	vmovd xmm0, eax
	vpinsrd xmm0, xmm0, dword ptr [rbp - 464], 1
	mov eax, dword ptr [rip + is_header_thread_running_v1003]
	vpunpcklqdq xmm0, xmm0, xmmword ptr [rbp - 460]
	vpxor xmm0, xmm0, xmmword ptr [rip + pictures_block_ab7680]
	vptest xmm0, xmm0
	je .L94c00
	test eax, eax
	je .L94bb7
	mov rsi, qword ptr [rip + header_video_address_v1003]
	lea rdi, [rip + aHdrpicBlock0xL]
	xor eax, eax
	call log_printf_7eef0
.L94bb7:
	call reset_header_media_state_97b80
	mov rax, qword ptr [rbp - 112]
	mov dword ptr [rip + is_header_thread_running_v1003], 0
	mov qword ptr [rip + header_video_address_v1003], 0
	mov ecx, 250
	add rax, 250
	mov qword ptr [rip + header_next_check_at_v1003], rax
.L94be7:
	imul edi, ecx, 1000
	jmp .L94a05
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L94c00:
	test eax, eax
	je .L94c77
.L94c04:
	mov eax, dword ptr [rbp - 452]
	mov rbx, qword ptr [rbp - 112]
	cmp eax, dword ptr [rip + header_last_selection_v1003]
	je .L94c23
	mov dword ptr [rip + header_last_selection_v1003], eax
	mov qword ptr [rip + header_frame_time_v1003], rbx
.L94c23:
	cmp rbx, qword ptr [rip + pictures_long_44953f0]
	jb .L94cf1
	lea rax, [rbx + 250]
	mov qword ptr [rip + pictures_long_44953f0], rax
	inc dword ptr [rip + pictures_data_4495418]
	mov eax, 4104
	mov rsi, qword ptr [rip + header_video_address_v1003]
	add rsi, rax
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L94cda
	mov rdi, rsi
	lea rsi, [rip + pictures_data_4495418]
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L94cf1
.L94c77:
	vpxor xmm0, xmm0, xmm0
	mov eax, 4096
	vmovdqu ymmword ptr [rip + header_picture_list_state_v1003], ymm0
	vmovdqu ymmword ptr [rip + pictures_block_4495450], ymm0
	vmovdqu ymmword ptr [rip + pictures_block_4495430], ymm0
	mov dword ptr [rip + pictures_data_4495414], 1
	mov rsi, qword ptr [rip + header_video_address_v1003]
	add rsi, rax
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L95016
	mov rdi, rsi
	lea rsi, [rip + header_picture_list_state_v1003]
	mov edx, 96
	mov ecx, 1
	vzeroupper
	call copy_game_memory_direct_944a0
	jmp .L95030
.L94cda:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + pictures_data_4495418]
	mov ecx, 4
	call write_game_memory_83b50
.L94cf1:
	mov eax, dword ptr [rbp - 444]
	cmp eax, dword ptr [rip + header_frame_number_v1003]
	je .L94d24
	mov dword ptr [rip + header_frame_number_v1003], eax
	call publish_header_picture_list_97cf0
	cmp dword ptr [rip + header_animation_a_v1003], 0
	je .L94ff0
	cmp dword ptr [rip + header_animation_b_v1003], 0
	je .L95007
.L94d24:
	sub rbx, qword ptr [rip + header_frame_time_v1003]
	cmp byte ptr [rbp - 436], 2
	mov dword ptr [rbp - 116], 0
	mov dword ptr [rbp - 92], 0
	mov qword ptr [rbp - 184], rbx
	jne .L94ded
	cmp dword ptr [rbp - 440], 3685898903
	jne .L94ded
	movzx ecx, word ptr [rbp - 432]
	test cx, cx
	je .L94ded
	movzx eax, word ptr [rbp - 430]
	test ax, ax
	je .L94ded
	xor edx, edx
	cmp byte ptr [rip + pictures_data_449766a], 0
	sete dl
	mov dword ptr [rbp - 200], edx
	jne .L94df7
	cmp cx, 3
	mov r14d, 2
	mov esi, 806
	mov r15d, eax
	mov edx, 2
	mov ebx, 1
	cmovae r14d, ecx
	and r14d, -2
	cmp cx, 805
	cmovae r14d, esi
	cmp ax, 3
	cmovb r15d, edx
	mov word ptr [rbp - 116], r14w
	and r15d, -2
	cmp ax, 217
	mov eax, 218
	cmovae r15d, eax
	xor eax, eax
	mov word ptr [rbp - 92], r15w
	cmp byte ptr [rbp - 416], 2
	je .L94e0e
	jmp .L94ea0
.L94ded:
	mov dword ptr [rbp - 200], 0
.L94df7:
	xor r15d, r15d
	mov al, 1
	xor r14d, r14d
	xor ebx, ebx
	cmp byte ptr [rbp - 416], 2
	jne .L94ea0
.L94e0e:
	cmp dword ptr [rbp - 420], 3737825729
	jne .L94ea0
	movzx edx, word ptr [rbp - 412]
	test dx, dx
	je .L94ea0
	movzx ecx, word ptr [rbp - 410]
	test cx, cx
	je .L94ea0
	xor esi, esi
	cmp byte ptr [rip + pictures_data_449766b], 0
	sete sil
	mov dword ptr [rbp - 196], esi
	jne .L94eaa
	cmp dx, 3
	mov r13d, 2
	mov eax, 806
	mov r12d, ecx
	cmovae r13d, edx
	and r13d, -2
	cmp dx, 805
	cmovae r13d, eax
	cmp cx, 3
	mov eax, 2
	cmovb r12d, eax
	mov eax, 76
	mov word ptr [rbp - 114], r13w
	and r12d, -2
	cmp cx, 75
	mov ecx, 1
	cmovae r12d, eax
	mov word ptr [rbp - 90], r12w
	jmp .L94fb8
.L94ea0:
	mov dword ptr [rbp - 196], 0
.L94eaa:
	xor ecx, ecx
	mov r13d, 0
	mov r12d, 0
	test al, al
	je .L94fb8
	movzx eax, byte ptr [rip + data_4497669]
	or al, byte ptr [rip + header_video_flags_v1003]
	setne al
	jne .L94edf
	cmp byte ptr [rip + is_header_video_open_v1003], 0
	je .L9531b
.L94edf:
	mov r13d, 250
	mov qword ptr [rbp - 384], 0
	mov dword ptr [rbp - 96], 0
	test al, al
	je .L94f0e
	lea rdx, [rbp - 96]
	lea rdi, [rbp - 384]
	mov rsi, rdx
	call publish_video_ring_981f0
.L94f0e:
	mov rdi, qword ptr [rip + header_video_clock_a_v1003]
	lea rbx, [rip + close_memory_video]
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
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rip + header_video_clock_b_v1003], 0
	mov byte ptr [rip + data_4497669], 0
	mov byte ptr [rip + is_header_video_open_v1003], 0
	lea r14, [rip + header_ring_slot_count_v1003]
	vmovdqu ymmword ptr [rip + header_video_slot_c_v1003], ymm0
	vmovdqu ymmword ptr [rip + header_video_ring_header_v1003], ymm0
	vmovdqu ymmword ptr [rip + header_video_ring_size_v1003], ymm0
	vmovdqu ymmword ptr [rip + header_video_slot_a_v1003], ymm0
	vmovdqu ymmword ptr [rip + header_video_slot_b_v1003], ymm0
	vmovdqu ymmword ptr [rip + data_4497708], ymm0
	jmp .L958fb
.L94fb8:
	cmp qword ptr [rip + header_video_tsc_rate_v1003], 0
	jne .L95250
	mov rax, qword ptr [rip + sceKernelGetTscFrequency_ptr]
	mov dword ptr [rbp - 72], ecx
	test rax, rax
	je .L95081
	call rax
	mov qword ptr [rip + header_video_tsc_rate_v1003], rax
	test rax, rax
	jne .L9523c
	jmp .L9508c
.L94ff0:
	mov dword ptr [rip + pictures_data_449747c], 0
	cmp dword ptr [rip + header_animation_b_v1003], 0
	jne .L94d24
.L95007:
	mov dword ptr [rip + pictures_data_449755c], 0
	jmp .L94d24
.L95016:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + header_picture_list_state_v1003]
	mov ecx, 96
	vzeroupper
	call write_game_memory_83b50
.L95030:
	mov ecx, 250
	test eax, eax
	jne .L94be7
	mov dword ptr [rip + header_picture_list_state_v1003], 1398032464
	mov eax, 4096
	mov rsi, qword ptr [rip + header_video_address_v1003]
	add rsi, rax
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L95177
	mov rdi, rsi
	lea rsi, [rip + header_picture_list_state_v1003]
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L9518e
.L95081:
	mov qword ptr [rip + header_video_tsc_rate_v1003], 0
.L9508c:
	mov rax, qword ptr [rip + clock_gettime_ptr]
	mov edi, 4
	lea rsi, [rbp - 384]
	mov dword ptr [rbp - 64], ebx
	call rax
	mov rdx, qword ptr [rbp - 376]
	mov rax, qword ptr [rbp - 384]
	mov edi, 50000
	mov qword ptr [rbp - 176], rax
	shr rdx, 3
	movabs rax, 2361183241434822607
	mulx rax, rax, rax
	shr rax, 4
	mov qword ptr [rbp - 152], rax
	rdtsc
	mov ebx, edx
	mov eax, eax
	neg ebx
	mov qword ptr [rbp - 56], rax
	shl rbx, 32
	call qword ptr [rip + usleep_ptr]
	rdtsc
	sub rbx, qword ptr [rbp - 56]
	shl rdx, 32
	mov eax, eax
	mov edi, 4
	lea rsi, [rbp - 384]
	add rax, rdx
	add rbx, rax
	imul rbx, rbx, 1000000
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 376]
	movabs rcx, 2361183241434822607
	mov rax, qword ptr [rbp - 384]
	shr rdx, 3
	mulx rdx, rdx, rcx
	sub rax, qword ptr [rbp - 176]
	shr rdx, 4
	sub rdx, qword ptr [rbp - 152]
	imul rcx, rax, 1000000
	mov rax, rbx
	add rcx, rdx
	or rax, rcx
	shr rax, 32
	je .L9522c
	mov rax, rbx
	xor edx, edx
	div rcx
	jmp .L95232
.L95177:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + header_picture_list_state_v1003]
	mov ecx, 4
	call write_game_memory_83b50
.L9518e:
	mov rsi, qword ptr [rip + header_video_address_v1003]
	mov eax, 6144
	mov rbx, qword ptr [rbp - 112]
	mov qword ptr [rbp - 384], 1145656904
	add rsi, rax
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L951d0
	mov rdi, rsi
	lea rsi, [rbp - 384]
	mov edx, 8
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L951e7
.L951d0:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 384]
	mov ecx, 8
	call write_game_memory_83b50
.L951e7:
	mov ecx, dword ptr [rbp - 444]
	mov eax, dword ptr [rbp - 452]
	mov dword ptr [rip + is_header_thread_running_v1003], 1
	lea rdi, [rip + aHdrpicBlock0xL_0]
	dec ecx
	mov dword ptr [rip + header_frame_number_v1003], ecx
	mov dword ptr [rip + header_last_selection_v1003], eax
	mov qword ptr [rip + header_frame_time_v1003], rbx
	xor eax, eax
	mov rsi, qword ptr [rip + header_video_address_v1003]
	call log_printf_7eef0
	jmp .L94c04
.L9522c:
	mov eax, ebx
	xor edx, edx
	div ecx
.L95232:
	mov ebx, dword ptr [rbp - 64]
	mov qword ptr [rip + header_video_tsc_rate_v1003], rax
.L9523c:
	mov rsi, rax
	lea rdi, [rip + aHdrpicTscLuHz]
	xor eax, eax
	call log_printf_7eef0
	mov ecx, dword ptr [rbp - 72]
.L95250:
	movzx eax, byte ptr [rip + header_video_flags_v1003]
	cmp ebx, eax
	jne .L95296
	vmovq xmm0, qword ptr [rip + data_4497690]
	vmovd xmm1, r14d
	vpinsrw xmm1, xmm1, r13d, 1
	vpinsrw xmm1, xmm1, r15d, 2
	vpinsrw xmm1, xmm1, r12d, 3
	vpcmpeqw xmm0, xmm1, xmm0
	vpmovsxwd xmm0, xmm0
	vmovmskps eax, xmm0
	cmp al, 15
	jne .L95296
	movzx eax, byte ptr [rip + data_4497669]
	cmp ecx, eax
	je .L952b3
.L95296:
	lea rdi, [rbp - 200]
	lea rsi, [rbp - 116]
	lea rdx, [rbp - 92]
	call publish_video_ring_981f0
	cmp dword ptr [rip + data_4497684], 0
	je .L9531b
.L952b3:
	cmp qword ptr [rbp - 184], 3000
	mov ecx, dword ptr [rbp - 392]
	movzx edx, byte ptr [rip + is_header_video_open_v1003]
	movzx edi, byte ptr [rip + is_header_reload_active_v1003]
	mov eax, ecx
	setae r14b
	test cl, 1
	sete bl
	shr eax
	test dl, dl
	setne r8b
	test dil, dil
	lea esi, [rax + 1]
	sete r9b
	and r9b, r8b
	mov r8d, dword ptr [rip + header_ring_slot_count_v1003]
	cmp r9b, 1
	jne .L9532d
	lea edi, [rcx + 1]
	lea edx, [r8 + r8]
	cmp edi, edx
	js .L95312
	mov byte ptr [rip + is_header_reload_requested_v1003], 1
.L95312:
	xor edx, edx
	cmp esi, r8d
	je .L95376
	jmp .L9533f
.L9531b:
	mov r13d, 250
	lea r14, [rip + header_ring_slot_count_v1003]
	jmp .L958fb
.L9532d:
	test dl, dl
	je .L9533f
	cmp esi, r8d
	jne .L9533f
	xor edx, edx
	test dil, dil
	jne .L95385
	jmp .L95372
.L9533f:
	mov dword ptr [rip + header_ring_slot_count_v1003], esi
	mov edx, 1
	cmp byte ptr [rip + is_header_reload_requested_v1003], 0
	setne byte ptr [rip + is_header_reload_active_v1003]
	mov dword ptr [rip + header_ring_position_v1003], 0
	setne dil
	mov byte ptr [rip + is_header_video_open_v1003], 1
	test dil, dil
	jne .L95385
.L95372:
	inc ecx
	mov edi, ecx
.L95376:
	not eax
	add eax, eax
	add eax, edi
	js .L95385
	mov byte ptr [rip + is_header_reload_requested_v1003], 1
.L95385:
	test edx, edx
	je .L95435
	mov rsi, qword ptr [rip + header_video_address_v1003]
	mov eax, 6184
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + data_4497708], ymm0
	vmovups ymmword ptr [rip + data_44976e8], ymm0
	vmovups ymmword ptr [rip + data_44976c8], ymm0
	vmovups ymmword ptr [rip + data_44976a8], ymm0
	add rsi, rax
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L953e7
	mov rdi, rsi
	lea rsi, [rip + data_44976a8]
	mov edx, 128
	mov ecx, 1
	vzeroupper
	call copy_game_memory_direct_944a0
	jmp .L95401
.L953e7:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + data_44976a8]
	mov ecx, 128
	vzeroupper
	call write_game_memory_83b50
.L95401:
	cmp byte ptr [rip + is_header_reload_active_v1003], 0
	mov edx, dword ptr [rip + header_ring_slot_count_v1003]
	movzx ecx, byte ptr [rip + is_header_reload_requested_v1003]
	lea rsi, [rip + aLoop]
	lea rax, [rip + aIntro]
	lea rdi, [rip + aHdrpicVideoSFo]
	cmove rsi, rax
	xor eax, eax
	call log_printf_7eef0
.L95435:
	xor r12d, r12d
	or bl, r14b
	je .L95446
	lea r14, [rip + header_ring_slot_count_v1003]
	jmp .L95495
.L95446:
	rdtsc
	mov rcx, qword ptr [rip + header_video_tsc_rate_v1003]
	lea r14, [rip + header_ring_slot_count_v1003]
	test rcx, rcx
	je .L95495
	shl rdx, 32
	mov eax, eax
	or rax, rdx
	sub rax, qword ptr [rbp - 400]
	jbe .L95495
	lea rdx, [rax + rax]
	shl rax, 5
	sub rax, rdx
	mov rdx, rax
	or rdx, rcx
	shr rdx, 32
	je .L9548e
	xor edx, edx
	div rcx
	mov r12, rax
	jmp .L95495
.L9548e:
	xor edx, edx
	div ecx
	mov r12d, eax
.L95495:
	mov r13, qword ptr [rip + header_next_frame_at_v1003]
	cmp r13, qword ptr [rbp - 112]
	jbe .L954ab
	sub r13d, dword ptr [rbp - 112]
	jmp .L958fb
.L954ab:
	mov edx, dword ptr [rip + header_ring_position_v1003]
	lea eax, [rdx + 900]
	cmp r12d, eax
	jb .L954f3
	cmp edx, 899
	ja .L954cd
	cmp byte ptr [rip + is_header_reload_active_v1003], 1
	jne .L954f3
.L954cd:
	mov eax, r12d
	sub eax, edx
	mov edx, 2443359173
	mov rcx, rax
	imul rcx, rdx
	shr rcx, 41
	imul edx, ecx, 900
	sub edx, eax
	add edx, r12d
	mov dword ptr [rip + header_ring_position_v1003], edx
.L954f3:
	mov r15d, dword ptr [rip + data_4497684]
	lea ecx, [r15 + r12 - 2]
	cmp edx, ecx
	jbe .L9558d
.L95507:
	mov edx, dword ptr [rip + header_ring_position_v1003]
	mov r13d, 50
	cmp edx, ecx
	mov ecx, 1
	setbe al
	cmovbe r13d, ecx
	or bl, al
	jne .L958fb
	add r15d, -2
	movabs rax, -8608480567731124087
	sub edx, r15d
	imul rdx, qword ptr [rip + header_video_tsc_rate_v1003]
	mulx rcx, rcx, rax
	shr rcx, 4
	add rcx, qword ptr [rbp - 400]
	rdtsc
	neg edx
	mov eax, eax
	shl rdx, 32
	sub rcx, rax
	add rcx, rdx
	imul rax, rcx, 1000
	mov rcx, qword ptr [rip + header_video_tsc_rate_v1003]
	mov rdx, rax
	or rdx, rcx
	shr rdx, 32
	je .L958da
	cqo
	idiv rcx
	mov r13, rax
	jmp .L958e1
.L9558d:
	mov qword ptr [rbp - 88], 0
	mov qword ptr [rbp - 152], r12
	mov byte ptr [rbp - 144], bl
	mov qword ptr [rbp - 104], r15
	mov dword ptr [rbp - 136], ecx
.L955ac:
	lea rbx, [rbp - 384]
	mov edi, 4
	mov qword ptr [rbp - 64], rdx
	mov rsi, rbx
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 384]
	mov rsi, qword ptr [rbp - 376]
	xor r15d, r15d
	lea ecx, [rdx - 900]
	mov qword ptr [rbp - 128], rax
	mov rax, rbx
	mov qword ptr [rbp - 168], rsi
	mov dword ptr [rbp - 80], ecx
	mov cl, 1
	jmp .L95654
.L955f5:
	mov rax, qword ptr [r14 + 8*r15 + 16]
.L955fa:
	lea r14, [rip + header_ring_slot_count_v1003]
	mov rsi, qword ptr [rbp - 176]
	mov rdi, rax
	movzx edx, word ptr [r14 + 2*r15 + 88]
	movzx ecx, word ptr [r14 + 2*r15 + 92]
	.byte 0x67,0xe8,0x43,0xbf,0x09,0x00
	cmp eax, 1
	jne .L9583f
	inc dword ptr [r14 + 4*r15 + 40]
	mov r12, qword ptr [rbp - 152]
	mov rdx, qword ptr [rbp - 64]
	mov ecx, dword ptr [rbp - 72]
.L95639:
	mov r15d, 1
	lea rax, [rbp - 380]
	test cl, 1
	mov ecx, 0
	je .L957dc
.L95654:
	cmp byte ptr [r15 + r14 + 48], 0
	je .L95639
	mov qword ptr [rbp - 56], rax
	mov dword ptr [rbp - 72], ecx
	cmp edx, r12d
	jae .L95680
	mov qword ptr [rbp - 176], 0
	jmp .L9568c
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L95680:
	mov rax, qword ptr [r14 + 8*r15 + 56]
	mov qword ptr [rbp - 176], rax
.L9568c:
	movzx eax, byte ptr [rip + is_header_reload_active_v1003]
	cmp edx, 900
	mov r12d, edx
	setb cl
	test al, al
	sete bl
	xor r13d, r13d
	and bl, cl
	jne .L956d4
	test al, al
	mov r12d, edx
	mov ecx, 2443359173
	mov r13d, 1
	cmove r12d, dword ptr [rbp - 80]
	mov rax, r12
	imul rax, rcx
	shr rax, 41
	imul eax, eax, 900
	sub r12d, eax
.L956d4:
	lea r14, [rip + header_ring_slot_count_v1003]
	mov rax, qword ptr [r14 + 8*r15 + 16]
	test rax, rax
	je .L95700
	cmp dword ptr [r14 + 4*r15 + 32], r13d
	jne .L95700
	mov ecx, dword ptr [r14 + 4*r15 + 40]
	cmp ecx, r12d
	jbe .L95794
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L95700:
	mov rdi, rax
	.byte 0x67,0xe8,0x37,0xbb,0x09,0x00
	test byte ptr [rbp - 72], 1
	lea rax, [rip + pictures_data_22bda40]
	lea rcx, [rip + pictures_data_230912c]
	lea rdi, [rip + pictures_data_21c9a50]
	lea rsi, [rip + pictures_data_2217c85]
	mov qword ptr [r14 + 8*r15 + 16], 0
	cmovne rax, qword ptr [rip + pictures_pointer_a72a30]
	cmovne rcx, qword ptr [rip + pictures_pointer_a72a38]
	cmovne rdi, qword ptr [rip + pictures_pointer_a72a40]
	cmovne rsi, qword ptr [rip + pictures_pointer_a72a48]
	test bl, bl
	cmove rdi, rax
	cmove rsi, rcx
	sub rsi, rdi
	je .L9583f
	lea rdx, [rbp - 384]
	lea rcx, [rbp - 96]
	.byte 0x67,0xe8,0x4a,0xbb,0x09,0x00
	mov qword ptr [r14 + 8*r15 + 16], rax
	test rax, rax
	je .L9583f
	xor ecx, ecx
	mov dword ptr [r14 + 4*r15 + 32], r13d
	mov dword ptr [r14 + 4*r15 + 40], 0
.L95794:
	cmp ecx, r12d
	jae .L955fa
	lea r14, [rip + header_ring_slot_count_v1003]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L957b0:
	mov rdi, qword ptr [r14 + 8*r15 + 16]
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	.byte 0x67,0xe8,0x9f,0xbd,0x09,0x00
	cmp eax, 1
	jne .L9583f
	mov eax, dword ptr [r14 + 4*r15 + 40]
	inc eax
	mov dword ptr [r14 + 4*r15 + 40], eax
	cmp eax, r12d
	jb .L957b0
	jmp .L955f5
.L957dc:
	inc dword ptr [rip + header_ring_position_v1003]
	mov edi, 4
	lea rsi, [rbp - 384]
	call qword ptr [rip + clock_gettime_ptr]
	mov rsi, qword ptr [rbp - 64]
	cmp esi, r12d
	jae .L975f4
	inc dword ptr [rip + pictures_data_4497734]
	mov ecx, dword ptr [rbp - 136]
	movzx ebx, byte ptr [rbp - 144]
	mov r15, qword ptr [rbp - 104]
	mov edx, dword ptr [rip + header_ring_position_v1003]
	cmp edx, ecx
	ja .L95507
	mov rax, qword ptr [rbp - 88]
	cmp eax, 59
	lea eax, [rax + 1]
	mov qword ptr [rbp - 88], rax
	jb .L955ac
	jmp .L95507
.L9583f:
	mov rax, qword ptr [rbp - 64]
	cmp eax, dword ptr [rbp - 152]
	vmovq xmm0, qword ptr [rip + header_video_flags_v1003]
	lea rdx, [rip + aDecode]
	lea rax, [rip + aDecodeCatching]
	lea rsi, [rip + aFooter]
	lea rdi, [rip + aHdrpicSVideoFa]
	cmovb rdx, rax
	test byte ptr [rbp - 72], 1
	lea rax, [rip + aHeader]
	vpmovzxbd xmm0, xmm0
	vmovq qword ptr [rbp - 384], xmm0
	cmovne rsi, rax
	xor eax, eax
	call log_printf_7eef0
	mov byte ptr [r15 + r14 + 50], 1
	mov rax, qword ptr [rbp - 56]
	mov rdi, qword ptr [r14 + 8*r15 + 16]
	mov dword ptr [rax], 0
	.byte 0x67,0xe8,0x91,0xb9,0x09,0x00
	lea rdi, [rbp - 384]
	lea rsi, [rip + data_4497690]
	lea rdx, [rip + data_4497694]
	mov qword ptr [r14 + 8*r15 + 16], 0
	call publish_video_ring_981f0
	mov r13d, 5
	jmp .L958fb
.L958da:
	xor edx, edx
	div ecx
	mov r13d, eax
.L958e1:
	cmp r13, 2
	mov eax, 1
	cmovl r13, rax
	mov eax, 50
	cmp r13, 50
	cmovge r13, rax
.L958fb:
	mov ecx, dword ptr [rip + header_animation_b_v1003]
	test ecx, ecx
	je .L95946
	mov rax, qword ptr [rip + header_video_info_b_v1003]
	test rax, rax
	je .L95946
	cmp dword ptr [rax + 40], 2
	jl .L95946
	cmp dword ptr [rip + header_animation_a_v1003], ecx
	jne .L95946
	mov rcx, qword ptr [rip + header_video_info_a_v1003]
	test rcx, rcx
	je .L95946
	cmp dword ptr [rcx + 40], 2
	jl .L95946
	mov edx, dword ptr [rcx + 32]
	cmp edx, dword ptr [rax + 32]
	jne .L95946
	mov eax, dword ptr [rax + 36]
	cmp dword ptr [rcx + 36], eax
	mov eax, 0
	je .L9594c
.L95946:
	mov eax, dword ptr [rip + pictures_int_44953d4]
.L9594c:
	mov rdx, qword ptr [rbp - 112]
	mov rcx, r13
	xor r13d, r13d
	mov bl, 1
	mov dword ptr [rbp - 152], eax
	add rdx, 250
	mov qword ptr [rbp - 488], rdx
	jmp .L9598a
	.byte 0x66,0x90
.L95970:
	mov eax, dword ptr [rbp - 152]
.L95976:
	mov r13d, 1
	test bl, 1
	mov ebx, 0
	je .L974d2
.L9598a:
	add r13d, eax
	and r13d, 1
	cmp byte ptr [r13 + r14 + 48], 0
	jne .L95976
	cmp qword ptr [rbp - 184], 3000
	mov rax, qword ptr [rip + header_next_frame_at_v1003]
	mov qword ptr [rbp - 72], rcx
	lea rdx, [rip + data_44953c0]
	mov dword ptr [rbp - 64], ebx
	mov qword ptr [rbp - 176], rax
	lea rax, [r13 + 4*r13]
	setb r8b
	cmp dword ptr [rbp - 448], 0
	setne r10b
	imul rcx, r13, 224
	lea rdi, [rcx + rdx + 8376]
	lea rcx, [rbp - 440]
	cmp byte ptr [rcx + 4*rax + 4], 2
	jne .L95b40
	lea r9, [rcx + 4*rax]
	mov ebx, dword ptr [r9]
	cmp ebx, 609500599
	jne .L95a29
	mov eax, dword ptr [rip + data_35e86b0]
	cmp eax, dword ptr [rdi + 220]
	je .L95a19
	mov dword ptr [rdi + 4], 0
.L95a19:
	cmp byte ptr [r9 + 4], 2
	jne .L95b40
	mov ebx, dword ptr [r9]
	jmp .L95a41
.L95a29:
	cmp word ptr [r9 + 8], 0
	je .L95b40
	cmp word ptr [r9 + 10], 0
	je .L95b40
.L95a41:
	mov qword ptr [rbp - 56], rdi
	cmp ebx, dword ptr [rdi + 4]
	je .L95af8
	mov dword ptr [rdi + 4], ebx
	test ebx, ebx
	je .L95cb6
	lea rax, [rip + pictures_data_b48720]
	cmp ebx, dword ptr [rax + 4*r13]
	je .L95ab0
	cmp ebx, dword ptr [rax + 4*r13 + 8]
	je .L95ab0
	cmp ebx, dword ptr [rax + 4*r13 + 16]
	je .L95ab0
	cmp ebx, dword ptr [rax + 4*r13 + 24]
	je .L95ab0
	cmp ebx, dword ptr [rax + 4*r13 + 32]
	je .L95ab0
	cmp ebx, dword ptr [rax + 4*r13 + 40]
	je .L95ab0
	cmp ebx, dword ptr [rax + 4*r13 + 48]
	je .L95ab0
	cmp ebx, dword ptr [rax + 4*r13 + 56]
	je .L95ab0
	cmp ebx, dword ptr [rax + 4*r13 + 64]
	je .L95ab0
	cmp ebx, dword ptr [rax + 4*r13 + 72]
	je .L95ab0
	cmp ebx, dword ptr [rax + 4*r13 + 80]
	jne .L97128
.L95ab0:
	mov dword ptr [rbp - 80], ebx
	mov r15d, r8d
	mov r12, r9
	mov ebx, r10d
	vzeroupper
	call close_gif_animation_98100
	mov rdi, qword ptr [rbp - 56]
	mov eax, dword ptr [rbp - 80]
	movabs rcx, 4294967296
	mov r10d, ebx
	mov r9, r12
	mov r8d, r15d
	lea r14, [rip + header_ring_slot_count_v1003]
	mov dword ptr [rdi], eax
	mov dword ptr [rdi + 160], 1
	mov qword ptr [rdi + 204], rcx
.L95af8:
	mov eax, dword ptr [rdi]
	mov r15d, 250
	test eax, eax
	je .L95bde
	mov rcx, qword ptr [rdi + 96]
	test rcx, rcx
	je .L95c10
	cmp dword ptr [rcx + 40], 2
	setge cl
	mov dword ptr [rbp - 80], ecx
	cmp eax, 609500599
	jne .L95c22
.L95b2a:
	mov r14d, dword ptr [rdi + 88]
	mov ebx, dword ptr [rdi + 92]
	jmp .L95d6c
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L95b40:
	cmp dword ptr [rdi], 0
	jne .L95b60
	cmp dword ptr [rdi + 4], 0
	jne .L95b60
	cmp dword ptr [rdi + 184], 0
	je .L95bd8
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L95b60:
	mov rbx, rdi
	vzeroupper
	call close_gif_animation_98100
	lea eax, [r13 + 8*r13]
	mov dword ptr [rbx + 4], 0
	mov qword ptr [rbx + 184], 0
	mov dword ptr [rbx + 192], 0
	lea rdx, [rbx + 184]
	lea eax, [rax + 2*rax]
	mov rcx, qword ptr [rip + header_video_address_v1003]
	add eax, r13d
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rsi, [rax + rcx + 4120]
	je .L95bc8
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L95bd8
.L95bc8:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov ecx, 28
	call write_game_memory_83b50
.L95bd8:
	mov r15d, 250
.L95bde:
	mov rcx, qword ptr [rbp - 72]
	mov ebx, dword ptr [rbp - 64]
.L95be5:
	mov rax, qword ptr [rbp - 176]
	cmp r15d, ecx
	cmovl ecx, r15d
	cmp qword ptr [rip + header_next_frame_at_v1003], rax
	je .L95970
	xor r13d, 1
	mov dword ptr [rip + pictures_int_44953d4], r13d
	jmp .L95970
.L95c10:
	mov dword ptr [rbp - 80], 0
	cmp eax, 609500599
	je .L95b2a
.L95c22:
	mov eax, dword ptr [r9 + 8]
	mov edx, 2048
	cmp ax, 2048
	cmovae eax, edx
	movzx ecx, ax
	movzx eax, word ptr [r9 + 10]
	cmp ax, 2048
	cmovae eax, edx
	lea edx, [rcx + 1]
	movzx esi, ax
	shr edx
	lea eax, [rsi + 1]
	shr eax
	cmp byte ptr [rbp - 80], 0
	cmove edx, ecx
	cmove eax, esi
	xor ecx, ecx
	test r13d, r13d
	mov esi, edx
	sete cl
	imul esi, eax
	shl ecx, 19
	or rcx, 327680
	shl esi, 2
	cmp rcx, rsi
	jae .L95d59
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L95c80:
	lea r14d, [8*rdx]
	lea ebx, [8*rax]
	sub r14d, edx
	sub ebx, eax
	shr r14d, 3
	shr ebx, 3
	lea esi, [4*r14]
	mov eax, ebx
	mov edx, r14d
	imul rsi, rbx
	cmp rsi, rcx
	ja .L95c80
	jmp .L95d5e
.L95cb6:
	mov dword ptr [rbp - 96], 4
	mov qword ptr [rbp - 80], 0
.L95cc5:
	movsxd rax, dword ptr [rip + header_picture_count_v1003]
	test rax, rax
	jle .L95cf4
	lea rdx, [rip + pictures_data_44954ac]
	xor ecx, ecx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L95ce0:
	cmp dword ptr [rdx], ebx
	je .L95f38
	inc rcx
	add rdx, 64
	cmp rax, rcx
	jne .L95ce0
.L95cf4:
	mov r12d, ebx
	mov r14d, r8d
	mov r15, r9
	mov ebx, r10d
	vzeroupper
	call publish_header_picture_list_97cf0
	mov rdi, qword ptr [rbp - 56]
	movsxd rax, dword ptr [rip + header_picture_count_v1003]
	mov r10d, ebx
	mov ebx, r12d
	test rax, rax
	jle .L96005
	mov r9, r15
	mov r8d, r14d
	lea rdx, [rip + pictures_data_44954ac]
	xor ecx, ecx
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L95d40:
	cmp dword ptr [rdx], ebx
	je .L95f38
	inc rcx
	add rdx, 64
	cmp rax, rcx
	jne .L95d40
	jmp .L96005
.L95d59:
	mov r14d, edx
	mov ebx, eax
.L95d5e:
	cmp r14d, 1
	adc r14d, 0
	cmp ebx, 1
	adc ebx, 0
.L95d6c:
	movzx eax, word ptr [rdi + 200]
	cmp r14d, eax
	jne .L95da4
	movzx eax, word ptr [rdi + 202]
	cmp ebx, eax
	jne .L95da4
	movzx eax, byte ptr [r9 + 5]
	cmp al, byte ptr [rdi + 109]
	jne .L95da4
	movzx eax, byte ptr [r9 + 6]
	cmp al, byte ptr [rdi + 110]
	jne .L95da4
	test al, al
	je .L95dae
	mov eax, dword ptr [r9 + 12]
	cmp eax, dword ptr [rdi + 116]
	je .L95dae
.L95da4:
	mov dword ptr [rdi + 160], 1
.L95dae:
	mov qword ptr [rbp - 144], r9
	mov eax, dword ptr [r9 + 16]
	cmp eax, dword ptr [rdi + 196]
	je .L95dd7
	mov rax, qword ptr [rbp - 112]
	sub rax, qword ptr [rdi + 176]
	xor r15d, r15d
	cmp rax, 1001
	jb .L95de9
.L95dd7:
	xor r15d, r15d
	mov rax, qword ptr [rbp - 112]
	cmp rax, qword ptr [rip + header_next_frame_at_v1003]
	setae r15b
.L95de9:
	and r8b, r10b
	mov edi, 4
	lea rsi, [rbp - 384]
	mov r12d, r8d
	vzeroupper
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 376]
	mov rax, qword ptr [rbp - 384]
	movabs rcx, 2361183241434822607
	shr rdx, 3
	mov qword ptr [rbp - 168], rax
	mulx rax, rax, rcx
	mov qword ptr [rbp - 128], rax
	test r13d, r13d
	je .L95f1d
	mov r10, qword ptr [rbp - 56]
	mov edi, r12d
	mov edx, dword ptr [r10]
	test edx, edx
	je .L95f2e
	mov rcx, qword ptr [r10 + 96]
	mov esi, r15d
	test rcx, rcx
	je .L96074
	cmp dword ptr [rcx + 40], 2
	mov r15d, 250
	jl .L96070
	mov eax, 0
	cmp dword ptr [rip + header_animation_a_v1003], edx
	jne .L9607c
	mov rax, qword ptr [rip + header_video_info_a_v1003]
	test rax, rax
	je .L96070
	cmp dword ptr [rax + 40], 2
	jl .L96070
	mov edx, dword ptr [rax + 32]
	cmp edx, dword ptr [rcx + 32]
	jne .L96070
	mov eax, dword ptr [rax + 36]
	cmp eax, dword ptr [rcx + 36]
	mov eax, 0
	lea rdx, [rip + header_animation_a_v1003]
	sete cl
	cmove rax, rdx
	and cl, dil
	cmp cl, 1
	jne .L9607c
	mov eax, dword ptr [rip + pictures_data_449754c]
	cmp eax, dword ptr [r10 + 216]
	je .L960ab
	mov rax, qword ptr [rbp - 144]
	mov dword ptr [r10 + 160], 1
	mov esi, 1
	mov eax, dword ptr [rax + 16]
	cmp eax, dword ptr [r10 + 196]
	je .L960ab
	mov rax, qword ptr [rbp - 112]
	sub rax, qword ptr [r10 + 176]
	xor esi, esi
	cmp rax, 1001
	setae sil
	jmp .L960ab
.L95f1d:
	mov r10, qword ptr [rbp - 56]
	xor eax, eax
	mov edi, r12d
	mov esi, r15d
	jmp .L96076
.L95f2e:
	xor eax, eax
	mov esi, r15d
	jmp .L96076
.L95f38:
	cmp eax, ecx
	jle .L96005
	movsxd rax, ecx
	lea rcx, [rip + data_44953c0]
	xor r14d, r14d
	xor r12d, r12d
	shl rax, 6
	lea r15, [rax + rcx + 176]
	lea rcx, [rip + aDataLeonidaIma_0]
.L95f63:
	mov byte ptr [rbp - 41], r8b
	mov esi, 160
	lea rdi, [rbp - 384]
	lea rdx, [rip + aSS]
	mov r8, r15
	xor eax, eax
	mov byte ptr [rbp - 136], r10b
	mov qword ptr [rbp - 144], r9
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov rdi, qword ptr [rbp - 56]
	cmp dword ptr [rdi + 184], 2
	lea rax, [rdi + 184]
	mov qword ptr [rbp - 88], rax
	je .L96941
	lea eax, [r13 + 8*r13]
	mov qword ptr [rdi + 184], 1
	mov dword ptr [rdi + 192], ebx
	lea eax, [rax + 2*rax]
	mov rcx, qword ptr [rip + header_video_address_v1003]
	add eax, r13d
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rsi, [rax + rcx + 4120]
	je .L96929
	mov rdi, rsi
	mov rsi, qword ptr [rbp - 88]
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L9693d
.L96005:
	mov r14, rdi
	vzeroupper
	call close_gif_animation_98100
	movabs rax, 4294967299
	lea rdx, [r14 + 184]
	mov qword ptr [r14 + 184], rax
	lea eax, [r13 + 8*r13]
	mov dword ptr [r14 + 192], ebx
	lea eax, [rax + 2*rax]
	mov rcx, qword ptr [rip + header_video_address_v1003]
	add eax, r13d
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rsi, [rax + rcx + 4120]
	je .L96453
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L96463
.L96070:
	xor eax, eax
	jmp .L9607c
.L96074:
	xor eax, eax
.L96076:
	mov r15d, 250
.L9607c:
	test rax, rax
	mov ecx, edi
	sete al
	and al, byte ptr [rbp - 80]
	test esi, esi
	setne sil
	and cl, sil
	and cl, al
	cmp cl, 1
	jne .L96159
	mov sil, 1
	mov rax, qword ptr [rbp - 112]
	cmp rax, qword ptr [r10 + 168]
	jae .L960b3
.L960ab:
	mov dil, 1
	jmp .L96159
.L960b3:
	xor r15d, r15d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L960c0:
	mov rdi, qword ptr [r10 + 96]
	lea rsi, [rbp - 384]
	mov dword ptr [rbp - 384], 0
	mov r12, r10
	call gif_decode_next_frame_98b50
	cmp eax, -4
	je .L962db
	xor ecx, ecx
	cmp eax, 1
	mov eax, dword ptr [rbp - 384]
	mov rsi, qword ptr [rbp - 112]
	mov r10, r12
	sete cl
	or dword ptr [r12 + 160], ecx
	add dword ptr [r12 + 212], ecx
	mov ecx, 33
	mov rdi, qword ptr [r12 + 168]
	cmp eax, 34
	cmovl eax, ecx
	lea rdx, [rdi + 250]
	cmp rdx, rsi
	cmovb rdi, rsi
	add rdi, rax
	mov qword ptr [r12 + 168], rdi
	cmp rsi, rdi
	jb .L9614d
	lea eax, [r15 + 1]
	cmp r15d, 3
	mov r15d, eax
	jb .L960c0
.L9614d:
	mov dil, 1
	mov r15d, 250
	mov sil, 1
.L96159:
	mov eax, dword ptr [r10 + 160]
	test eax, eax
	je .L96d33
	test sil, sil
	je .L96d33
	movsxd rax, r14d
	movsxd r12, ebx
	mov byte ptr [rbp - 41], dil
	imul r12, rax
	shl r12, 2
	mov qword ptr [rbp - 88], r12
	cmp r12, qword ptr [r10 + 152]
	jbe .L96257
	mov rdi, qword ptr [r10 + 128]
	mov r15, qword ptr [rip + free_ptr]
	call r15
	mov rax, qword ptr [rbp - 56]
	mov rdi, qword ptr [rax + 136]
	call r15
	mov r15, qword ptr [rip + malloc_ptr]
	mov rdi, r12
	call r15
	mov rdx, qword ptr [rbp - 56]
	mov rcx, r15
	mov r15, rax
	mov rdi, r12
	mov qword ptr [rdx + 128], r15
	call rcx
	mov r10, qword ptr [rbp - 56]
	test r15, r15
	sete cl
	test rax, rax
	sete dl
	or dl, cl
	mov qword ptr [r10 + 136], rax
	mov eax, 0
	cmove rax, r12
	mov qword ptr [r10 + 152], rax
	mov qword ptr [r10 + 144], 0
	mov r12d, dword ptr [r10]
	je .L96361
	mov rdi, r10
	mov rbx, r10
	call close_gif_animation_98100
	movabs rax, 25769803779
	lea rdx, [rbx + 184]
	mov r15d, 250
	mov qword ptr [rbx + 184], rax
	lea eax, [r13 + 8*r13]
	mov dword ptr [rbx + 192], r12d
	lea eax, [rax + 2*rax]
	mov rcx, qword ptr [rip + header_video_address_v1003]
	jmp .L967ee
.L96257:
	mov r12d, dword ptr [r10]
	test r13d, r13d
	je .L96370
.L96263:
	mov rcx, qword ptr [r10 + 96]
	test r12d, r12d
	je .L96494
	test rcx, rcx
	je .L9634a
	cmp dword ptr [rcx + 40], 2
	jl .L9634a
	cmp dword ptr [rip + header_animation_a_v1003], r12d
	jne .L9634a
	mov rax, qword ptr [rip + header_video_info_a_v1003]
	test rax, rax
	je .L9634a
	cmp dword ptr [rax + 40], 2
	jl .L9634a
	mov edx, dword ptr [rax + 32]
	cmp edx, dword ptr [rcx + 32]
	jne .L9634a
	mov edx, dword ptr [rax + 36]
	cmp edx, dword ptr [rcx + 36]
	jne .L9634a
	mov edx, dword ptr [rip + pictures_data_449754c]
	mov rdi, qword ptr [rax + 1080]
	mov dword ptr [r10 + 216], edx
	jmp .L96392
.L962db:
	mov ebx, dword ptr [r12]
	mov rdi, r12
	call close_gif_animation_98100
	movabs rax, 25769803779
	lea rdx, [r12 + 184]
	mov qword ptr [r12 + 184], rax
	lea eax, [r13 + 8*r13]
	mov dword ptr [r12 + 192], ebx
	lea eax, [rax + 2*rax]
	mov rcx, qword ptr [rip + header_video_address_v1003]
	add eax, r13d
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rsi, [rax + rcx + 4120]
	je .L96788
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L96798
.L9634a:
	lea rax, [r10 + 80]
	lea rdx, [rcx + 1080]
	test rcx, rcx
	cmove rdx, rax
	mov rdi, qword ptr [rdx]
	jmp .L96392
.L96361:
	mov r15d, 250
	test r13d, r13d
	jne .L96263
.L96370:
	mov rcx, qword ptr [r10 + 96]
	lea rax, [r10 + 80]
	lea rdx, [rcx + 1080]
	test rcx, rcx
	cmove rdx, rax
	mov rdi, qword ptr [rdx]
	test r12d, r12d
	je .L964a9
.L96392:
	xor esi, esi
	lea rax, [rip + pictures_data_b48720]
	cmp r12d, dword ptr [rax + 4*r13]
	je .L9641d
	mov esi, 1
	cmp r12d, dword ptr [rax + 4*r13 + 8]
	je .L9641d
	mov esi, 2
	cmp r12d, dword ptr [rax + 4*r13 + 16]
	je .L9641d
	mov esi, 3
	cmp r12d, dword ptr [rax + 4*r13 + 24]
	je .L9641d
	mov esi, 4
	cmp r12d, dword ptr [rax + 4*r13 + 32]
	je .L9641d
	mov esi, 5
	cmp r12d, dword ptr [rax + 4*r13 + 40]
	je .L9641d
	mov esi, 6
	cmp r12d, dword ptr [rax + 4*r13 + 48]
	je .L9641d
	mov esi, 7
	cmp r12d, dword ptr [rax + 4*r13 + 56]
	je .L9641d
	mov esi, 8
	cmp r12d, dword ptr [rax + 4*r13 + 64]
	je .L9641d
	mov esi, 9
	cmp r12d, dword ptr [rax + 4*r13 + 72]
	je .L9641d
	mov esi, 10
	cmp r12d, dword ptr [rax + 4*r13 + 80]
	jne .L971bc
.L9641d:
	mov edi, r13d
	mov edx, r14d
	mov ecx, ebx
	call load_header_picture_9aa90
	mov r10, qword ptr [rbp - 56]
	test rax, rax
	je .L966d4
.L96437:
	mov rdi, qword ptr [r10 + 128]
	mov rdx, qword ptr [rbp - 88]
	mov rsi, rax
	mov r12, r10
	call qword ptr [rip + memcpy_ptr]
	jmp .L96508
.L96453:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov ecx, 28
	call write_game_memory_83b50
.L96463:
	test r13d, r13d
	lea rsi, [rip + aFooter]
	lea rax, [rip + aHeader]
	lea rdi, [rip + aHdrpicSPicture]
	mov edx, ebx
	lea r14, [rip + header_ring_slot_count_v1003]
	cmove rsi, rax
	xor eax, eax
	call log_printf_7eef0
	jmp .L95bd8
.L96494:
	lea rax, [r10 + 80]
	lea rdx, [rcx + 1080]
	test rcx, rcx
	cmove rdx, rax
	mov rdi, qword ptr [rdx]
.L964a9:
	lea r8, [rcx + 36]
	lea r9, [r10 + 92]
	test rcx, rcx
	lea rax, [rcx + 32]
	lea rdx, [r10 + 88]
	mov rcx, qword ptr [r10 + 128]
	mov r12, r10
	cmovne r9, r8
	mov r8, qword ptr [rbp - 144]
	cmove rax, rdx
	mov esi, dword ptr [rax]
	mov edx, dword ptr [r9]
	movzx eax, byte ptr [r8 + 5]
	movzx r10d, byte ptr [r8 + 6]
	mov r11d, dword ptr [r8 + 12]
	sub rsp, 8
	mov r8d, r14d
	mov r9d, ebx
	push r11
	push r10
	push rax
	call resize_picture_9aee0
	add rsp, 32
	test eax, eax
	je .L967b1
.L96508:
	or byte ptr [r12 + 196], 1
	lea eax, [r13 + 8*r13]
	lea rcx, [r12 + 184]
	mov rsi, qword ptr [rip + header_video_address_v1003]
	lea r12d, [rax + 2*rax]
	mov qword ptr [rbp - 216], rcx
	add r12d, r13d
	lea rax, [r12 + 4120]
	mov qword ptr [rbp - 472], rax
	add rsi, rax
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L96565
	mov rdi, rsi
	mov rsi, rcx
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L96578
.L96565:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rdx, rcx
	mov ecx, 28
	call write_game_memory_83b50
.L96578:
	mov rcx, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 88]
	test eax, eax
	je .L96593
	mov ebx, dword ptr [rbp - 64]
	lea r14, [rip + header_ring_slot_count_v1003]
	jmp .L95be5
.L96593:
	mov rcx, qword ptr [rip + header_video_address_v1003]
	mov r8, qword ptr [rbp - 56]
	test r13d, r13d
	mov qword ptr [rbp - 208], r12
	lea rdx, [rcx + 868352]
	lea rax, [rcx + 16384]
	mov qword ptr [rbp - 104], rcx
	cmove rdx, rax
	mov qword ptr [rbp - 480], rdx
	test r9, r9
	je .L96706
	xor r10d, r10d
	xor r15d, r15d
	jmp .L965f3
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L965e0:
	mov r8, qword ptr [rbp - 56]
	test cl, cl
	cmovne r10, r15
	cmp r15, r9
	jae .L96706
.L965f3:
	mov rax, qword ptr [rbp - 104]
	mov r12, r9
	mov ecx, 4096
	sub r12, r15
	add eax, r15d
	and eax, 4095
	sub rcx, rax
	cmp rcx, r12
	cmovb r12, rcx
	cmp qword ptr [r8 + 144], r9
	jne .L96660
	mov rdi, qword ptr [r8 + 128]
	mov rsi, qword ptr [r8 + 136]
	mov rdx, r12
	mov qword ptr [rbp - 136], r10
	add rdi, r15
	add rsi, r15
	call qword ptr [rip + memcmp_ptr]
	mov r10, qword ptr [rbp - 136]
	mov r9, qword ptr [rbp - 88]
	add r12, r15
	test eax, eax
	mov rdx, r15
	sete cl
	cmovne rdx, r12
	mov r15, r12
	jmp .L96668
.L96660:
	add r15, r12
	xor ecx, ecx
	mov rdx, r15
.L96668:
	cmp r15, r9
	sete al
	or al, cl
	cmp al, 1
	jne .L965e0
	cmp rdx, r10
	jbe .L965e0
	mov rax, qword ptr [rbp - 480]
	sub edx, r10d
	mov r12, r10
	mov dword ptr [rbp - 136], ecx
	lea rdi, [rax + r10]
	mov rax, qword ptr [rbp - 56]
	mov rsi, qword ptr [rax + 128]
	add rsi, r10
	call write_picture_memory_987c0
	mov ecx, dword ptr [rbp - 136]
	mov r9, qword ptr [rbp - 88]
	mov r10, r12
	test eax, eax
	je .L965e0
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rax + 144], 0
	jmp .L96798
.L966d4:
	mov ebx, dword ptr [r10]
	mov rdi, r10
	mov r14, r10
	call close_gif_animation_98100
	movabs rax, 17179869187
	lea rdx, [r14 + 184]
	mov qword ptr [r14 + 184], rax
	mov dword ptr [r14 + 192], ebx
	jmp .L967df
.L96706:
	mov rsi, qword ptr [r8 + 128]
	mov rdi, qword ptr [r8 + 136]
	mov rdx, r9
	mov r15, r8
	mov r12, r9
	call qword ptr [rip + memcpy_ptr]
	mov qword ptr [r15 + 144], r12
	mov qword ptr [r15 + 184], 2
	mov rsi, qword ptr [rbp - 472]
	mov eax, dword ptr [r15]
	mov dword ptr [r15 + 192], eax
	mov word ptr [r15 + 200], r14w
	mov word ptr [r15 + 202], bx
	add rsi, qword ptr [rip + header_video_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L9683f
	mov rdi, rsi
	mov rsi, qword ptr [rbp - 216]
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L96856
.L96788:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov ecx, 28
	call write_game_memory_83b50
.L96798:
	mov rcx, qword ptr [rbp - 72]
	mov ebx, dword ptr [rbp - 64]
	lea r14, [rip + header_ring_slot_count_v1003]
	mov r15d, 250
	jmp .L95be5
.L967b1:
	mov ebx, dword ptr [r12]
	mov rdi, r12
	call close_gif_animation_98100
	lea rdx, [r12 + 184]
	movabs rax, 25769803779
	mov qword ptr [r12 + 184], rax
	mov dword ptr [r12 + 192], ebx
.L967df:
	lea eax, [r13 + 8*r13]
	mov rcx, qword ptr [rip + header_video_address_v1003]
	lea eax, [rax + 2*rax]
.L967ee:
	add eax, r13d
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rsi, [rax + rcx + 4120]
	je .L96823
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct_944a0
	lea r14, [rip + header_ring_slot_count_v1003]
	jmp .L95bde
.L96823:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov ecx, 28
	call write_game_memory_83b50
	lea r14, [rip + header_ring_slot_count_v1003]
	jmp .L95bde
.L9683f:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rdx, qword ptr [rbp - 216]
	mov ecx, 28
	call write_game_memory_83b50
.L96856:
	lea r14, [rip + header_ring_slot_count_v1003]
	mov ebx, dword ptr [rbp - 64]
	mov r15d, 250
	mov r12, qword ptr [rbp - 208]
	mov rcx, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 56]
	test eax, eax
	mov rax, qword ptr [rbp - 144]
	jne .L95be5
	vmovdqu xmm0, xmmword ptr [rax]
	inc dword ptr [rdx + 196]
	mov eax, dword ptr [rax + 16]
	lea rcx, [rdx + 196]
	mov edi, 4
	lea rsi, [rbp - 384]
	mov rbx, rdx
	mov qword ptr [rbp - 88], rcx
	mov dword ptr [rdx + 120], eax
	vmovdqu xmmword ptr [rdx + 104], xmm0
	mov dword ptr [rdx + 160], 0
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 384], 1000
	mulx rcx, rcx, qword ptr [rbp - 376]
	shr rcx, 18
	add rcx, rax
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov qword ptr [rbx + 176], rcx
	mov ecx, r12d
	mov rax, qword ptr [rip + header_video_address_v1003]
	lea rsi, [rcx + rax + 4132]
	je .L96b84
	mov rdi, rsi
	mov rsi, qword ptr [rbp - 88]
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L96b98
.L96929:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rdx, qword ptr [rbp - 88]
	mov ecx, 28
	call write_game_memory_83b50
.L9693d:
	mov rdi, qword ptr [rbp - 56]
.L96941:
	mov qword ptr [rbp - 104], r15
	test r14b, r14b
	je .L96962
	cmp r12, 16777216
	jle .L969b1
	mov qword ptr [rbp - 80], r12
	mov r12d, 3
	jmp .L96f7a
.L96962:
	lea rdi, [rbp - 384]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L96b22
	mov r15, qword ptr [rip + fseek_ptr]
	mov rdi, rax
	xor esi, esi
	mov edx, 2
	mov r14, rax
	call r15
	mov r12d, 4
	test eax, eax
	je .L96b35
	mov qword ptr [rbp - 80], -1
	jmp .L96f6d
.L969b1:
	test r12, r12
	jle .L96b75
	mov rdi, r12
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L96da8
	mov rsi, qword ptr [rbp - 80]
	mov rdi, rax
	mov rdx, r12
	mov r14, rax
	call qword ptr [rip + memcpy_ptr]
.L969df:
	mov rdi, qword ptr [rbp - 56]
	call close_gif_animation_98100
	mov dword ptr [rbp - 116], 0
	mov dword ptr [rbp - 92], 0
	mov dword ptr [rbp - 156], 0
	cmp r12, 6
	jb .L96a13
	cmp dword ptr [r14], 944130375
	je .L96e87
.L96a13:
	mov rdi, r14
	mov rsi, r12
	lea rdx, [rbp - 92]
	lea rcx, [rbp - 156]
	lea r8, [rbp - 96]
	call decode_picture_file_9a310
	mov rdi, r14
	mov r14, qword ptr [rbp - 56]
	mov r12, rax
	mov qword ptr [r14 + 80], rax
	call qword ptr [rip + free_ptr]
	test r12, r12
	je .L96e14
	mov r15d, dword ptr [rbp - 92]
	mov r12d, dword ptr [rbp - 156]
	mov eax, 1
	mov dword ptr [r14 + 88], r15d
	mov dword ptr [r14 + 92], r12d
.L96a62:
	mov rcx, qword ptr [rbp - 104]
	mov dword ptr [r14], ebx
	lea rbx, [r14 + 8]
	mov dword ptr [r14 + 160], 1
	mov word ptr [r14 + 204], r15w
	mov word ptr [r14 + 206], r12w
	mov dword ptr [r14 + 208], eax
	mov r14, rax
	mov esi, 60
	lea rdx, [rip + aS]
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	test r13d, r13d
	lea rsi, [rip + aFooter]
	lea rax, [rip + aHeader]
	mov ecx, dword ptr [rbp - 92]
	mov r8d, dword ptr [rbp - 156]
	lea r9, [rip + aGif]
	cmove rsi, rax
	mov rax, qword ptr [rbp - 56]
	cmp qword ptr [rax + 96], 0
	lea rax, [rip + byte_a816a4]
	cmove r9, rax
	sub rsp, 8
	lea rdi, [rip + aHdrpicSSDxDSDF]
	mov rdx, rbx
	xor eax, eax
	push r14
	call log_printf_7eef0
	mov rdi, qword ptr [rbp - 56]
	add rsp, 16
.L96b02:
	movzx r8d, byte ptr [rbp - 41]
	mov r9, qword ptr [rbp - 144]
	movzx r10d, byte ptr [rbp - 136]
	lea r14, [rip + header_ring_slot_count_v1003]
	jmp .L95af8
.L96b22:
	mov r12d, 4
	mov qword ptr [rbp - 80], -1
	jmp .L96f76
.L96b35:
	mov rdi, r14
	call qword ptr [rip + ftell_ptr]
	mov rdi, r14
	xor esi, esi
	xor edx, edx
	mov r14, rax
	mov qword ptr [rbp - 168], rdi
	call r15
	mov qword ptr [rbp - 80], r14
	cmp r14, 16777216
	jle .L96db7
	mov r14, qword ptr [rbp - 168]
	mov r12d, 3
	jmp .L96f6d
.L96b75:
	mov qword ptr [rbp - 80], r12
	mov r12d, 4
	jmp .L96f7a
.L96b84:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rdx, qword ptr [rbp - 88]
	mov ecx, 4
	call write_game_memory_83b50
.L96b98:
	mov rcx, qword ptr [rbp - 72]
	mov ebx, dword ptr [rbp - 64]
	mov r10, qword ptr [rbp - 56]
	movzx edi, byte ptr [rbp - 41]
	test eax, eax
	jne .L95be5
	mov eax, dword ptr [r10]
	test eax, eax
	je .L96c7f
	lea rcx, [rip + pictures_data_b48720]
	cmp eax, dword ptr [rcx + 4*r13]
	je .L96d2c
	lea rcx, [rip + pictures_data_b48720]
	cmp eax, dword ptr [rcx + 4*r13 + 8]
	je .L96d2c
	lea rcx, [rip + pictures_data_b48720]
	cmp eax, dword ptr [rcx + 4*r13 + 16]
	je .L96d2c
	lea rcx, [rip + pictures_data_b48720]
	cmp eax, dword ptr [rcx + 4*r13 + 24]
	je .L96d2c
	lea rcx, [rip + pictures_data_b48720]
	cmp eax, dword ptr [rcx + 4*r13 + 32]
	je .L96d2c
	lea rcx, [rip + pictures_data_b48720]
	cmp eax, dword ptr [rcx + 4*r13 + 40]
	je .L96d2c
	lea rcx, [rip + pictures_data_b48720]
	cmp eax, dword ptr [rcx + 4*r13 + 48]
	je .L96d2c
	lea rcx, [rip + pictures_data_b48720]
	cmp eax, dword ptr [rcx + 4*r13 + 56]
	je .L96d2c
	lea rcx, [rip + pictures_data_b48720]
	cmp eax, dword ptr [rcx + 4*r13 + 64]
	je .L96d2c
	lea rcx, [rip + pictures_data_b48720]
	cmp eax, dword ptr [rcx + 4*r13 + 72]
	je .L96d2c
	lea rcx, [rip + pictures_data_b48720]
	cmp eax, dword ptr [rcx + 4*r13 + 80]
	je .L96d2c
.L96c7f:
	mov r15, qword ptr [rbp - 128]
	mov r12, qword ptr [rip + clock_gettime_ptr]
	lea r14, [rbp - 384]
	mov edi, 4
	mov rsi, r14
	shr r15, 4
	call r12
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 384], 1000
	mov edi, 4
	mov rsi, r14
	mulx rbx, rbx, qword ptr [rbp - 376]
	shr rbx, 18
	add rbx, rax
	call r12
	mov rdx, qword ptr [rbp - 376]
	movabs rsi, 2361183241434822607
	movzx edi, byte ptr [rbp - 41]
	mov r10, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 384]
	shr rdx, 3
	mulx rcx, rcx, rsi
	sub rax, qword ptr [rbp - 168]
	shr rcx, 4
	sub rcx, r15
	imul rax, rax, 1000000
	add rax, rcx
	lea rdx, [rax + 2*rax]
	shr rdx, 3
	mulx rax, rax, rsi
	shr rax, 4
	add rax, rbx
	mov qword ptr [rip + header_next_frame_at_v1003], rax
.L96d2c:
	mov eax, dword ptr [r10 + 160]
.L96d33:
	test eax, eax
	je .L96d4e
	mov r15, qword ptr [rip + header_next_frame_at_v1003]
	mov rcx, qword ptr [rbp - 72]
	mov ebx, dword ptr [rbp - 64]
	lea r14, [rip + header_ring_slot_count_v1003]
	jmp .L96d82
.L96d4e:
	mov eax, dword ptr [rbp - 80]
	mov r15, qword ptr [rbp - 488]
	mov rcx, qword ptr [rbp - 72]
	mov ebx, dword ptr [rbp - 64]
	lea r14, [rip + header_ring_slot_count_v1003]
	and al, dil
	cmp al, 1
	jne .L96d82
	mov rax, qword ptr [r10 + 168]
	mov r15, qword ptr [rip + header_next_frame_at_v1003]
	cmp rax, r15
	cmova r15, rax
.L96d82:
	sub r15, qword ptr [rbp - 112]
	mov eax, 5
	cmp r15, 6
	cmovl r15, rax
	mov eax, 250
	cmp r15, 250
	cmovge r15, rax
	jmp .L95be5
.L96da8:
	mov qword ptr [rbp - 80], r12
	mov r12d, 6
	jmp .L96f76
.L96db7:
	test r14, r14
	jle .L96e7b
	mov rdi, r14
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L96f0c
	mov r15, qword ptr [rbp - 168]
	mov esi, 1
	mov rdi, rax
	mov rdx, r14
	mov qword ptr [rbp - 128], rax
	mov rcx, r15
	call qword ptr [rip + fread_ptr]
	cmp rax, r14
	jne .L96f60
	mov rdi, r15
	call qword ptr [rip + fclose_ptr]
	mov r15, qword ptr [rbp - 104]
	mov r12, qword ptr [rbp - 80]
	mov r14, qword ptr [rbp - 128]
	jmp .L969df
.L96e14:
	mov r12d, dword ptr [rbp - 96]
	mov rdi, r14
	call close_gif_animation_98100
	lea eax, [r13 + 8*r13]
	mov dword ptr [r14 + 184], 3
	mov dword ptr [r14 + 188], r12d
	mov dword ptr [r14 + 192], ebx
	lea eax, [rax + 2*rax]
	mov rcx, qword ptr [rip + header_video_address_v1003]
	add eax, r13d
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rsi, [rax + rcx + 4120]
	je .L96f1b
	mov rdi, rsi
	mov rsi, qword ptr [rbp - 88]
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L96f2f
.L96e7b:
	mov r14, qword ptr [rbp - 168]
	jmp .L96f6d
.L96e87:
	mov edi, 83056
	mov qword ptr [rbp - 128], r14
	call qword ptr [rip + malloc_ptr]
	mov rcx, qword ptr [rbp - 56]
	mov r14, rax
	mov qword ptr [rcx + 96], r14
	test r14, r14
	je .L97034
	mov rsi, qword ptr [rbp - 128]
	mov rdi, r14
	mov rdx, r12
	call gif_open_9a010
	test eax, eax
	je .L9708c
	mov r12d, eax
.L96ec4:
	mov rdi, r14
	call clear_decoder_frame_fields_98190
	mov r14, qword ptr [rbp - 56]
	mov rdi, qword ptr [r14 + 96]
	call qword ptr [rip + free_ptr]
	mov rdi, qword ptr [rbp - 128]
	mov qword ptr [r14 + 96], 0
	call qword ptr [rip + free_ptr]
	xor eax, eax
	cmp r12d, -4
	mov ecx, 3
	sete al
	cmp r12d, -3
	lea r14d, [rax + rax + 4]
	cmove r14d, ecx
	jmp .L97044
.L96f0c:
	mov r14, qword ptr [rbp - 168]
	mov r12d, 6
	jmp .L96f6d
.L96f1b:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rdx, qword ptr [rbp - 88]
	mov ecx, 28
	call write_game_memory_83b50
.L96f2f:
	mov ebx, dword ptr [rbp - 64]
	test r13d, r13d
	lea rsi, [rip + aFooter]
	lea rax, [rip + aHeader]
	lea rdi, [rip + aHdrpicSSRefuse]
	mov rdx, r15
	mov ecx, r12d
	cmove rsi, rax
	xor eax, eax
	call log_printf_7eef0
	jmp .L9701e
.L96f60:
	mov rdi, qword ptr [rbp - 128]
	call qword ptr [rip + free_ptr]
	mov r14, r15
.L96f6d:
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
.L96f76:
	mov rdi, qword ptr [rbp - 56]
.L96f7a:
	mov r14, rdi
	call close_gif_animation_98100
	lea eax, [r13 + 8*r13]
	mov dword ptr [r14 + 184], 3
	mov dword ptr [r14 + 188], r12d
	mov dword ptr [r14 + 192], ebx
	mov r15d, r12d
	lea eax, [rax + 2*rax]
	mov rcx, qword ptr [rip + header_video_address_v1003]
	add eax, r13d
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rsi, [rax + rcx + 4120]
	je .L96fd9
	mov rdi, rsi
	mov rsi, qword ptr [rbp - 88]
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L96fed
.L96fd9:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rdx, qword ptr [rbp - 88]
	mov ecx, 28
	call write_game_memory_83b50
.L96fed:
	mov rcx, qword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 104]
	mov ebx, dword ptr [rbp - 64]
	test r13d, r13d
	lea rsi, [rip + aFooter]
	lea rax, [rip + aHeader]
	lea rdi, [rip + aHdrpicSSNotRea]
	mov r8d, r15d
	cmove rsi, rax
	xor eax, eax
	call log_printf_7eef0
.L9701e:
	mov rcx, qword ptr [rbp - 72]
	mov r15d, 250
	lea r14, [rip + header_ring_slot_count_v1003]
	jmp .L95be5
.L97034:
	mov rdi, qword ptr [rbp - 128]
	call qword ptr [rip + free_ptr]
	mov r14d, 6
.L97044:
	mov edi, r13d
	mov esi, ebx
	mov edx, r14d
	call publish_picture_slot_99f50
	test r13d, r13d
	lea rsi, [rip + aFooter]
	lea rax, [rip + aHeader]
	lea rdi, [rip + aHdrpicSSGifRef]
	mov rdx, r15
	mov ecx, r14d
	cmove rsi, rax
	xor eax, eax
	call log_printf_7eef0
.L9707a:
	mov r15d, 250
	lea r14, [rip + header_ring_slot_count_v1003]
	jmp .L95bde
.L9708c:
	mov rdi, r14
	lea rsi, [rbp - 116]
	call gif_decode_next_frame_98b50
	mov rcx, qword ptr [rbp - 56]
	mov r14, qword ptr [rcx + 96]
	cmp eax, 1
	jne .L97198
	mov rax, qword ptr [rbp - 128]
	mov edi, 4
	lea rsi, [rbp - 200]
	mov qword ptr [rcx + 72], rax
	mov r15d, dword ptr [r14 + 32]
	mov dword ptr [rbp - 92], r15d
	mov r12d, dword ptr [r14 + 36]
	mov dword ptr [rbp - 156], r12d
	mov eax, dword ptr [r14 + 40]
	mov qword ptr [rbp - 80], rax
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	mov r14, qword ptr [rbp - 56]
	imul rax, qword ptr [rbp - 200], 1000
	mov esi, 33
	mulx rcx, rcx, qword ptr [rbp - 192]
	mov edx, dword ptr [rbp - 116]
	shr rcx, 18
	cmp edx, 34
	cmovl edx, esi
	add rdx, rax
	mov rax, qword ptr [rbp - 80]
	add rdx, rcx
	mov qword ptr [r14 + 168], rdx
	jmp .L96a62
.L97128:
	cmp ebx, 3737825729
	je .L9713c
	cmp ebx, 3685898903
	jne .L971db
.L9713c:
	cmp ebx, 3737825729
	lea rcx, [rip + pictures_data_2309130]
	lea r12, [rip + pictures_data_2340e7b]
	mov dword ptr [rbp - 96], 4
	cmove rcx, qword ptr [rip + pictures_pointer_a72a58]
	cmove r12, qword ptr [rip + pictures_pointer_a72a60]
	sub r12, rcx
	mov qword ptr [rbp - 80], rcx
	je .L95cc5
	test r13d, r13d
	lea r15, [rip + aLeonidaFooterP]
	lea rax, [rip + aLeonidaHeaderP]
	mov r14b, 1
	lea rcx, [rip + aDataLeonidaDat_0]
	cmove r15, rax
	jmp .L95f63
.L97198:
	mov r12d, 4294967295
	test r14, r14
	jne .L96ec4
	mov rdi, qword ptr [rbp - 128]
	call qword ptr [rip + free_ptr]
	mov r14d, 4
	jmp .L97044
.L971bc:
	cmp r12d, 609500599
	jne .L964a9
	mov rax, qword ptr [r10 + 80]
	test rax, rax
	jne .L96437
	jmp .L964a9
.L971db:
	mov dword ptr [rbp - 96], 4
	cmp ebx, 609500599
	je .L9721d
	lea rcx, [rip + aDataLeonidaDat_0]
	mov r14d, 0
	mov r12d, 0
	lea r15, [rip + aVi2getherHeade]
	mov qword ptr [rbp - 80], 0
	cmp ebx, 1212336161
	je .L95f63
	jmp .L95cc5
.L9721d:
	xor r14d, r14d
	test r13d, r13d
	mov byte ptr [rbp - 136], r10b
	mov qword ptr [rbp - 144], r9
	mov byte ptr [rbp - 41], r8b
	sete r14b
	shl r14d, 19
	or r14d, 327680
	mov rdi, r14
	vzeroupper
	call qword ptr [rip + malloc_ptr]
	mov rbx, rax
	test rax, rax
	je .L97283
	lea rdi, [rip + avatar_picture_lock_v1003]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov r9d, dword ptr [rip + data_35e86b4]
	mov ecx, r9d
	add ecx, 8
	je .L9728e
	mov eax, 256
	xor edx, edx
	mov esi, ecx
	idiv ecx
	mov ecx, eax
	jmp .L97292
.L97283:
	mov r14d, 6
	jmp .L9738a
.L9728e:
	mov esi, ecx
	xor ecx, ecx
.L97292:
	mov eax, dword ptr [rip + data_35e86b0]
	mov r15d, dword ptr [rip + data_35e86b8]
	mov rdx, qword ptr [rbp - 56]
	test r9d, r9d
	sete dil
	test r15d, r15d
	mov dword ptr [rdx + 220], eax
	setne dl
	and dl, dil
	cmp dl, 1
	jne .L97351
	mov eax, r15d
	imul eax, r15d
	shl eax, 2
	cmp eax, r14d
	ja .L97377
	movsxd rdx, r15d
	mov rdi, rbx
	lea rsi, [rip + account_avatar_pixels_v1003]
	imul rdx, rdx
	shl rdx, 2
	call qword ptr [rip + memcpy_ptr]
	mov dword ptr [rbp - 104], r15d
.L972f4:
	lea rdi, [rip + avatar_picture_lock_v1003]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov r14, qword ptr [rbp - 56]
	mov rdi, r14
	call close_gif_animation_98100
	mov eax, dword ptr [rbp - 104]
	mov qword ptr [r14 + 80], rbx
	mov rdi, r14
	mov dword ptr [r14 + 92], eax
	mov dword ptr [r14 + 88], eax
	mov dword ptr [r14], 609500599
	mov dword ptr [r14 + 160], 1
	mov word ptr [r14 + 204], ax
	mov word ptr [r14 + 206], ax
	mov dword ptr [r14 + 208], 1
	jmp .L96b02
.L97351:
	test r9d, r9d
	sete al
	test ecx, ecx
	sete dl
	or dl, al
	jne .L97377
	mov eax, esi
	imul eax, ecx
	mov dword ptr [rbp - 104], eax
	imul eax, eax
	shl eax, 2
	cmp eax, r14d
	jbe .L97413
.L97377:
	lea rdi, [rip + avatar_picture_lock_v1003]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov r14d, 1
.L9738a:
	mov rdi, rbx
	call qword ptr [rip + free_ptr]
	mov rbx, qword ptr [rbp - 56]
	mov rdi, rbx
	call close_gif_animation_98100
	lea eax, [r13 + 8*r13]
	mov dword ptr [rbx + 184], 3
	mov dword ptr [rbx + 188], r14d
	mov dword ptr [rbx + 192], 609500599
	lea rdx, [rbx + 184]
	lea eax, [rax + 2*rax]
	mov rcx, qword ptr [rip + header_video_address_v1003]
	add eax, r13d
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rsi, [rax + rcx + 4120]
	je .L973fe
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 28
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L9707a
.L973fe:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov ecx, 28
	call write_game_memory_83b50
	jmp .L9707a
.L97413:
	cmp dword ptr [rbp - 104], 0
	jle .L972f4
	mov r10d, dword ptr [rbp - 104]
	xor r14d, r14d
	xor edx, edx
	jmp .L97447
.L97428:
	mov rdx, qword ptr [rbp - 88]
	mov r14, qword ptr [rbp - 80]
	lea rax, [4*r10]
	inc rdx
	add r14, rax
	cmp rdx, r10
	je .L972f4
.L97447:
	mov eax, edx
	mov qword ptr [rbp - 88], rdx
	xor r8d, r8d
	cdq
	idiv ecx
	mov qword ptr [rbp - 80], r14
	mov edi, eax
	lea r15d, [rdi - 4]
	mov eax, r15d
	imul eax, r9d
	mov r11d, eax
	jmp .L9748b
.L97469:
	mov eax, r14d
	inc r8
	add r14, 4
	and eax, -4
	mov byte ptr [rbx + rax + 2], dl
	mov byte ptr [rbx + rax + 1], dl
	mov byte ptr [rbx + rax], dl
	mov byte ptr [rbx + rax + 3], -1
	cmp r10, r8
	je .L97428
.L9748b:
	mov eax, r8d
	cmp r15d, r9d
	setl r12b
	cmp edi, 4
	cdq
	setge sil
	idiv ecx
	sub eax, 4
	setge dl
	and dl, sil
	cmp eax, r9d
	setl sil
	and sil, dl
	mov dl, -1
	and sil, r12b
	cmp sil, 1
	jne .L97469
	mov eax, eax
	lea rdx, [rip + avatar_picture_lock_v1003]
	add rax, r11
	cmp byte ptr [rdx + rax + 20], 1
	sbb edx, edx
	jmp .L97469
.L974d2:
	cmp qword ptr [rbp - 184], 2999
	ja .L9755b
	cmp dword ptr [rbp - 448], 0
	mov rbx, qword ptr [rip + clock_gettime_ptr]
	mov r15, qword ptr [rip + usleep_ptr]
	movabs r14, 4835703278458516699
	lea r12, [rbp - 464]
	mov r13d, 65424
	je .L94be7
	cmp ecx, 33
	jle .L94be7
	movzx eax, byte ptr [rip + data_4497669]
	or al, byte ptr [rip + header_video_flags_v1003]
	mov ecx, 33
	jne .L94be7
	mov edx, dword ptr [rip + header_picture_table_v1003]
	test edx, edx
	je .L97764
	mov ecx, dword ptr [rip + header_picture_flags_v1003]
	xor edi, edi
	test cl, 1
	jne .L97585
	lea rax, [rip + header_picture_table_v1003]
	xor esi, esi
	jmp .L97805
.L9755b:
	mov rbx, qword ptr [rip + clock_gettime_ptr]
	mov r15, qword ptr [rip + usleep_ptr]
	movabs r14, 4835703278458516699
	lea r12, [rbp - 464]
	mov r13d, 65424
	jmp .L94be7
.L97585:
	mov esi, 1
	test cl, 2
	je .L975e8
	mov esi, 2
	test cl, 4
	je .L975e8
	mov esi, 3
	test cl, 8
	je .L975e8
	mov esi, 4
	test cl, 16
	je .L975e8
	mov esi, 5
	test cl, 32
	je .L975e8
	mov esi, 6
	test cl, 64
	je .L975e8
	mov esi, 7
	test cl, cl
	jns .L975e8
	mov esi, 8
	test ecx, 256
	je .L975e8
	mov esi, 9
	test ecx, 512
	jne .L97747
.L975e8:
	lea rax, [rip + header_picture_table_v1003]
	jmp .L97805
.L975f4:
	mov rdx, qword ptr [rbp - 168]
	mov rax, qword ptr [rbp - 376]
	movabs rcx, 2361183241434822607
	mov r13, qword ptr [rbp - 384]
	shr rdx, 3
	shr rax, 3
	mulx rdx, rdx, rcx
	mov qword ptr [rbp - 176], rdx
	mov rdx, rax
	mulx rax, rax, rcx
	xor edx, edx
	mov qword ptr [rbp - 72], rax
	mov eax, esi
	div dword ptr [rip + data_4497684]
	mov ebx, edx
	mov r15d, edx
	mov rax, rbx
	shl r15d, 4
	shl rax, 4
	add r15d, 6184
	or dword ptr [rax + r14 + 112], 1
	lea rdx, [rax + r14 + 112]
	mov ecx, dword ptr [rip + header_ring_slot_count_v1003]
	mov dword ptr [rax + r14 + 116], ecx
	mov dword ptr [rax + r14 + 120], esi
	mov rsi, qword ptr [rip + header_video_address_v1003]
	add rsi, r15
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L9769c
	mov rdi, rsi
	mov r12, rdx
	mov rsi, rdx
	mov edx, 16
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L976af
.L9769c:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov ecx, 16
	mov r12, rdx
	call write_game_memory_83b50
.L976af:
	test eax, eax
	je .L976be
	mov r13d, 250
	jmp .L958fb
.L976be:
	xor edi, edi
	cmp byte ptr [rip + header_video_flags_v1003], 0
	mov rsi, qword ptr [rip + header_video_address_v1003]
	mov qword ptr [rbp - 152], r13
	je .L9781a
	movzx eax, word ptr [rip + data_4497690]
	movzx ecx, word ptr [rip + data_4497694]
	mov r13d, 250
	imul rcx, rax
	mov r14d, ecx
	shr r14d
	add r14, rcx
	je .L9781a
	mov eax, dword ptr [rip + header_video_ring_size_v1003]
	mov edx, r14d
	imul rax, rbx
	lea rdi, [rsi + rax + 16384]
	mov rsi, qword ptr [rip + header_video_buffer_v1003]
	call write_picture_memory_987c0
	test eax, eax
	jne .L97883
	mov rsi, qword ptr [rip + header_video_address_v1003]
	add r14d, 4095
	mov rdx, r12
	xor edi, edi
	shr r14d, 12
	jmp .L97820
.L97747:
	mov esi, 10
	lea rax, [rip + header_picture_table_v1003]
	test ecx, 1024
	mov ecx, 33
	je .L97805
.L97764:
	mov edx, dword ptr [rip + header_picture_table_b_v1003]
	test edx, edx
	je .L94be7
	mov ecx, dword ptr [rip + header_picture_flags_b_v1003]
	test cl, 1
	jne .L9778d
	xor esi, esi
	mov edi, 1
	lea rax, [rip + header_picture_table_b_v1003]
	jmp .L97805
.L9778d:
	mov edi, 1
	test cl, 2
	jne .L977a5
	lea rax, [rip + header_picture_table_b_v1003]
	mov esi, 1
	jmp .L97805
.L977a5:
	mov esi, 2
	test cl, 4
	je .L977fe
	mov esi, 3
	test cl, 8
	je .L977fe
	mov esi, 4
	test cl, 16
	je .L977fe
	mov esi, 5
	test cl, 32
	je .L977fe
	mov esi, 6
	test cl, 64
	je .L977fe
	mov esi, 7
	test cl, cl
	jns .L977fe
	mov esi, 8
	test ecx, 256
	je .L977fe
	mov esi, 9
	test ecx, 512
	jne .L9788f
.L977fe:
	lea rax, [rip + header_picture_table_b_v1003]
.L97805:
	mov ecx, dword ptr [rax + 4]
	vzeroupper
	call load_header_picture_9aa90
	mov ecx, 1
	jmp .L94be7
.L9781a:
	xor r14d, r14d
	mov rdx, r12
.L97820:
	add r14d, dword ptr [rip + header_video_frame_total_v1003]
	mov dword ptr [rip + header_video_frame_total_v1003], r14d
	cmp byte ptr [rip + data_4497669], 0
	je .L978b1
	movzx eax, word ptr [rip + data_4497692]
	movzx ecx, word ptr [rip + data_4497696]
	mov r13d, 250
	imul rcx, rax
	mov r12d, ecx
	shr r12d
	add r12, rcx
	je .L978bd
	mov eax, dword ptr [rip + data_449769c]
	mov qword ptr [rbp - 64], rdx
	mov edx, r12d
	imul rax, rbx
	lea rdi, [rsi + rax + 868352]
	mov rsi, qword ptr [rip + header_video_ring_header_v1003]
	call write_picture_memory_987c0
	test eax, eax
	je .L978c3
.L97883:
	lea r14, [rip + header_ring_slot_count_v1003]
	jmp .L958fb
.L9788f:
	mov esi, 10
	lea rax, [rip + header_picture_table_b_v1003]
	test ecx, 1024
	mov ecx, 33
	jne .L94be7
	jmp .L97805
.L978b1:
	mov rbx, qword ptr [rbp - 72]
	mov r13d, 250
	jmp .L978e7
.L978bd:
	mov rbx, qword ptr [rbp - 72]
	jmp .L978e7
.L978c3:
	mov r14d, dword ptr [rip + header_video_frame_total_v1003]
	mov rsi, qword ptr [rip + header_video_address_v1003]
	mov rbx, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 64]
	add r12d, 4095
	shr r12d, 12
	mov edi, r12d
.L978e7:
	add r14d, edi
	add rsi, r15
	mov dword ptr [rip + header_video_frame_total_v1003], r14d
	inc dword ptr [rdx]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L97916
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L97926
.L97916:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov ecx, 4
	call write_game_memory_83b50
.L97926:
	lea r14, [rip + header_ring_slot_count_v1003]
	test eax, eax
	jne .L958fb
	imul r14, qword ptr [rbp - 128], -1000000
	imul r15, qword ptr [rbp - 152], 1000000
	mov rax, qword ptr [rbp - 176]
	mov r13, qword ptr [rip + clock_gettime_ptr]
	lea r12, [rbp - 384]
	shr rbx, 4
	mov edi, 4
	mov rsi, r12
	mov qword ptr [rbp - 72], rbx
	shr rax, 4
	sub r14, rax
	call r13
	imul rbx, qword ptr [rbp - 384], 1000000
	mov rdx, qword ptr [rbp - 376]
	movabs rax, 2361183241434822607
	add r15d, r14d
	mov edi, 4
	mov rsi, r12
	shr rdx, 3
	mulx rax, rax, rax
	inc dword ptr [rip + header_video_serial_v1003]
	vmovq xmm0, qword ptr [rip + pictures_data_4497738]
	add rbx, r14
	shr rax, 4
	lea r14, [rip + header_ring_slot_count_v1003]
	add rbx, rax
	mov rax, qword ptr [rbp - 72]
	vmovd xmm1, ebx
	add eax, r15d
	mov r15, qword ptr [rbp - 104]
	vpinsrd xmm1, xmm1, eax, 1
	vpaddd xmm0, xmm0, xmm1
	vmovq qword ptr [rip + pictures_data_4497738], xmm0
	call r13
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 384], 1000
	shr rbx, 3
	movabs rsi, 2361183241434822607
	mulx rcx, rcx, qword ptr [rbp - 376]
	mov rdx, rbx
	mulx rdx, rdx, rsi
	mov esi, dword ptr [rip + header_video_serial_v1003]
	movzx ebx, byte ptr [rbp - 144]
	shr rdx, 4
	shr rcx, 18
	add rcx, rax
	add rcx, rdx
	mov qword ptr [rip + header_next_frame_at_v1003], rcx
	mov ecx, dword ptr [rbp - 136]
	cmp rsi, 300
	jb .L95507
	mov edi, dword ptr [rip + pictures_data_4497738]
	xor edx, edx
	mov r10d, dword ptr [rip + pictures_data_4497734]
	mov eax, edi
	div esi
	imul r8, rax, 1374389535
	imul rcx, rax, 274877907
	xor edx, edx
	shr r8, 37
	shr rcx, 38
	imul rax, r8, 429496730
	shr rax, 32
	add eax, eax
	lea r9d, [rax + 4*rax]
	mov eax, dword ptr [rip + pictures_data_449773c]
	sub r8d, r9d
	div esi
	imul r14, rax, 1374389535
	imul r9, rax, 274877907
	xor edx, edx
	shr r14, 37
	shr r9, 38
	imul rax, r14, 429496730
	shr rax, 32
	add eax, eax
	lea eax, [rax + 4*rax]
	sub r14d, eax
	mov eax, dword ptr [rip + header_video_frame_total_v1003]
	div esi
	lea rdx, [rdi + rdi]
	shl rdi, 5
	sub rdi, rdx
	movabs rdx, 133143986176
	mov r11d, eax
	test rdi, rdx
	je .L97af7
	mov rax, rdi
	xor edx, edx
	div rsi
	mov rbx, rax
	jmp .L97aff
.L97af7:
	mov eax, edi
	xor edx, edx
	div esi
	mov ebx, eax
.L97aff:
	mov eax, 3518437209
	imul rbx, rax
	shr rbx, 45
	sub rsp, 8
	lea rdi, [rip + aHdrpicVideoUFr]
	mov edx, r10d
	xor eax, eax
	push rbx
	push r11
	push r14
	call log_printf_7eef0
	add rsp, 32
	movzx ebx, byte ptr [rbp - 144]
	mov r15, qword ptr [rbp - 104]
	mov ecx, dword ptr [rbp - 136]
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rip + header_video_frame_total_v1003], 0
	lea r14, [rip + header_ring_slot_count_v1003]
	vmovdqu xmmword ptr [rip + header_video_serial_v1003], xmm0
	jmp .L95507
.L97b5d:
	add rsp, 456
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L97b6e:
	xor eax, eax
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
	.size run_header_picture_thread_949b0, . - run_header_picture_thread_949b0
.endif

// Frees all buffers and clears the state of the header pictures and video.
.ifndef FROM_C_reset_header_media_state_97b80
	.section .text.reset_header_media_state_97b80,"ax",@progbits
	.globl reset_header_media_state_97b80
	.type reset_header_media_state_97b80,@function
reset_header_media_state_97b80:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	lea rdi, [rip + header_animation_a_v1003]
	call close_gif_animation_98100
	mov rdi, qword ptr [rip + header_video_frames_a_v1003]
	mov rbx, qword ptr [rip + free_ptr]
	call rbx
	mov rdi, qword ptr [rip + pictures_data_4497500]
	call rbx
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + header_animation_b_v1003]
	vmovups ymmword ptr [rip + header_media_settings_v1003], ymm0
	vmovups ymmword ptr [rip + header_video_ring_a_v1003], ymm0
	vmovups ymmword ptr [rip + header_video_frames_a_v1003], ymm0
	vmovups ymmword ptr [rip + header_video_info_a_v1003], ymm0
	vmovups ymmword ptr [rip + pictures_block_44974b8], ymm0
	vmovups ymmword ptr [rip + pictures_block_4497498], ymm0
	vmovups ymmword ptr [rip + header_animation_a_v1003], ymm0
	vzeroupper
	call close_gif_animation_98100
	mov rdi, qword ptr [rip + header_video_frames_b_v1003]
	call rbx
	mov rdi, qword ptr [rip + pictures_data_44975e0]
	call rbx
	mov rdi, qword ptr [rip + header_video_clock_a_v1003]
	lea r14, [rip + close_memory_video]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + header_media_state_b_v1003], ymm0
	vmovups ymmword ptr [rip + header_video_ring_b_v1003], ymm0
	vmovups ymmword ptr [rip + header_video_frames_b_v1003], ymm0
	vmovups ymmword ptr [rip + header_video_info_b_v1003], ymm0
	vmovups ymmword ptr [rip + pictures_block_4497598], ymm0
	vmovups ymmword ptr [rip + pictures_block_4497578], ymm0
	vmovups ymmword ptr [rip + header_animation_b_v1003], ymm0
	vzeroupper
	call r14
	mov rdi, qword ptr [rip + header_video_buffer_v1003]
	call rbx
	mov qword ptr [rip + header_video_clock_a_v1003], 0
	mov qword ptr [rip + header_video_buffer_v1003], 0
	mov byte ptr [rip + header_video_flags_v1003], 0
	mov rdi, qword ptr [rip + header_video_clock_b_v1003]
	call r14
	mov rdi, qword ptr [rip + header_video_ring_header_v1003]
	call rbx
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
	int3
	.size reset_header_media_state_97b80, . - reset_header_media_state_97b80
.endif

// Lists the pictures in the images folder and writes the list to the menu.
.ifndef FROM_C_publish_header_picture_list_97cf0
	.section .text.publish_header_picture_list_97cf0,"ax",@progbits
	.globl publish_header_picture_list_97cf0
	.type publish_header_picture_list_97cf0,@function
publish_header_picture_list_97cf0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	lea rdi, [rip + aDataLeonidaIma_0]
	call qword ptr [rip + opendir_ptr]
	test rax, rax
	je .L97ecd
	mov rdi, rax
	mov rbx, rax
	call qword ptr [rip + readdir_ptr]
	test rax, rax
	je .L97ed5
	mov r13, rax
	xor r14d, r14d
	mov dword ptr [rbp - 44], 0
	mov dword ptr [rbp - 48], 0
	mov qword ptr [rbp - 56], rbx
	jmp .L97d6c
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L97d50:
	mov rbx, qword ptr [rbp - 56]
.L97d54:
	mov rdi, rbx
	inc r14d
	call qword ptr [rip + readdir_ptr]
	mov r13, rax
	test rax, rax
	je .L97ee3
.L97d6c:
	cmp r14d, 4096
	je .L97ee3
	lea r12, [r13 + 8]
	mov rdi, r12
	call qword ptr [rip + strlen_ptr]
	cmp byte ptr [r13 + 8], 46
	mov r15, rax
	sete al
	cmp r15, 60
	setae cl
	or cl, al
	jne .L97d54
	mov rdi, r12
	mov esi, 46
	call qword ptr [rip + strrchr_ptr]
	test rax, rax
	je .L97d50
	lea r12, [rip + strcasecmp]
	mov rdi, rax
	lea rsi, [rip + aPng]
	mov rbx, rax
	call r12
	test eax, eax
	je .L97e10
	mov rdi, rbx
	lea rsi, [rip + aJpg]
	call r12
	test eax, eax
	je .L97e10
	mov rdi, rbx
	lea rsi, [rip + aJpeg]
	call r12
	test eax, eax
	je .L97e10
	mov rdi, rbx
	lea rsi, [rip + aGif_0]
	call r12
	test eax, eax
	jne .L97d50
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L97e10:
	movzx eax, byte ptr [r13 + 6]
	test al, -9
	jne .L97d50
	mov eax, dword ptr [rbp - 48]
	mov rbx, qword ptr [rbp - 56]
	cmp eax, 128
	jne .L97e3e
	mov dword ptr [rbp - 48], 128
	mov dword ptr [rbp - 44], 1
	jmp .L97d54
.L97e3e:
	cdqe
	lea r12, [r13 + 8]
	lea rcx, [rip + data_44953c0]
	vxorps xmm0, xmm0, xmm0
	mov rdx, r15
	shl rax, 6
	mov rsi, r12
	lea rdi, [rax + rcx + 176]
	vmovups ymmword ptr [rax + rcx + 208], ymm0
	vmovups ymmword ptr [rax + rcx + 176], ymm0
	mov qword ptr [rbp - 64], rdi
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	movzx ecx, byte ptr [r12]
	test cl, cl
	je .L97eb9
	add r13, 9
	mov eax, 2166136261
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L97ea0:
	movzx ecx, cl
	xor ecx, eax
	imul eax, ecx, 16777619
	movzx ecx, byte ptr [r13]
	inc r13
	test cl, cl
	jne .L97ea0
	jmp .L97ebe
.L97eb9:
	mov eax, 2166136261
.L97ebe:
	mov rcx, qword ptr [rbp - 64]
	inc dword ptr [rbp - 48]
	mov dword ptr [rcx + 60], eax
	jmp .L97d54
.L97ecd:
	xor r14d, r14d
	xor r13d, r13d
	jmp .L97ef4
.L97ed5:
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 44], 0
.L97ee3:
	mov rdi, rbx
	call qword ptr [rip + closedir_ptr]
	mov r14d, dword ptr [rbp - 44]
	mov r13d, dword ptr [rbp - 48]
.L97ef4:
	movsxd rbx, r13d
	lea rdi, [rip + pictures_data_4495470]
	lea rcx, [rip + j_strcasecmp_981e0]
	mov edx, 64
	mov rsi, rbx
	call qword ptr [rip + qsort_ptr]
	mov dword ptr [rip + header_picture_count_v1003], ebx
	or byte ptr [rip + pictures_data_449541c], 1
	mov eax, 4108
	mov dword ptr [rbp - 44], r14d
	add rax, qword ptr [rip + header_video_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L97f5c
	lea rsi, [rip + pictures_data_449541c]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .L98009
	jmp .L97f7e
.L97f5c:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + pictures_data_449541c]
	mov rsi, rax
	mov ecx, 4
	call write_game_memory_83b50
	test eax, eax
	jne .L98009
.L97f7e:
	test r13d, r13d
	jle .L98018
	mov ebx, 8192
	xor r14d, r14d
	lea r15, [rip + data_44953c0]
	mov r12d, r13d
	jmp .L97fc3
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L97fa0:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	call write_game_memory_83b50
	test eax, eax
	jne .L98009
.L97faf:
	add rbx, 4096
	add r12d, -64
	add r14d, 64
	cmp r13d, r14d
	jle .L98018
.L97fc3:
	cmp r12d, 64
	mov ecx, 64
	mov esi, ebx
	lea rdx, [rbx + r15 - 8016]
	cmovl ecx, r12d
	and esi, 4294963200
	add rsi, qword ptr [rip + header_video_address_v1003]
	shl ecx, 6
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L97fa0
	mov rdi, rsi
	mov rsi, rdx
	mov edx, ecx
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	je .L97faf
.L98009:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L98018:
	mov r14d, dword ptr [rbp - 44]
	mov dword ptr [rip + pictures_data_4495420], r13d
	mov eax, 4112
	mov dword ptr [rip + pictures_data_4495424], r14d
	add rax, qword ptr [rip + header_video_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L9805a
	lea rsi, [rip + pictures_data_4495420]
	mov rdi, rax
	mov edx, 8
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L98074
.L9805a:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + pictures_data_4495420]
	mov rsi, rax
	mov ecx, 8
	call write_game_memory_83b50
.L98074:
	inc dword ptr [rip + pictures_data_449541c]
	mov eax, 4108
	add rax, qword ptr [rip + header_video_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L980aa
	lea rsi, [rip + pictures_data_449541c]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L980c4
.L980aa:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + pictures_data_449541c]
	mov rsi, rax
	mov ecx, 4
	call write_game_memory_83b50
.L980c4:
	test r14d, r14d
	lea rax, [rip + byte_a816a4]
	lea rcx, [rip + aMoreNotListed]
	lea rdi, [rip + aHdrpicSDPictur]
	lea rsi, [rip + aDataLeonidaIma_0]
	mov edx, r13d
	cmove rcx, rax
	xor eax, eax
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp log_printf_7eef0
	int3
	.size publish_header_picture_list_97cf0, . - publish_header_picture_list_97cf0
.endif

// Frees the buffers of one animated picture decoder.
.ifndef FROM_C_close_gif_animation_98100
	.section .text.close_gif_animation_98100,"ax",@progbits
	.globl close_gif_animation_98100
	.type close_gif_animation_98100,@function
close_gif_animation_98100:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, qword ptr [rdi + 96]
	mov rbx, rdi
	test r14, r14
	je .L98152
	mov rdi, qword ptr [r14 + 1080]
	mov r15, qword ptr [rip + free_ptr]
	call r15
	mov rdi, qword ptr [r14 + 1088]
	call r15
	mov rdi, qword ptr [r14 + 1096]
	call r15
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r14 + 1080], ymm0
	mov rdi, qword ptr [rbx + 96]
	vzeroupper
	call r15
.L98152:
	mov rdi, qword ptr [rbx + 72]
	mov r14, qword ptr [rip + free_ptr]
	call r14
	mov rdi, qword ptr [rbx + 80]
	call r14
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbx + 96], 0
	mov dword ptr [rbx], 0
	vmovups xmmword ptr [rbx + 72], xmm0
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
	.size close_gif_animation_98100, . - close_gif_animation_98100
.endif

// Unsure: zeroes four pointer sized fields inside a decoder object.
.ifndef FROM_C_clear_decoder_frame_fields_98190
	.section .text.clear_decoder_frame_fields_98190,"ax",@progbits
	.globl clear_decoder_frame_fields_98190
	.type clear_decoder_frame_fields_98190,@function
clear_decoder_frame_fields_98190:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 1080]
	mov r14, qword ptr [rip + free_ptr]
	call r14
	mov rdi, qword ptr [rbx + 1088]
	call r14
	mov rdi, qword ptr [rbx + 1096]
	call r14
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 1080], ymm0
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
	int3
	int3
	int3
	int3
	int3
	.size clear_decoder_frame_fields_98190, . - clear_decoder_frame_fields_98190
.endif

// Writes picture data into the game in page pieces, falling back between two write ways.
.ifndef FROM_C_write_picture_memory_987c0
	.section .text.write_picture_memory_987c0,"ax",@progbits
	.globl write_picture_memory_987c0
	.type write_picture_memory_987c0,@function
write_picture_memory_987c0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 5176
	mov ebx, edx
	mov r14, rsi
	mov r15, rdi
	lea rdi, [rbp - 1120]
	mov edx, 1064
	xor esi, esi
	xor r12d, r12d
	call qword ptr [rip + memset_ptr]
	test ebx, ebx
	je .L98b35
	lea rax, [rip + data_aba050]
	mov rax, qword ptr [rax]
	add rax, -12
	mov qword ptr [rbp - 56], rax
	jmp .L98877
	nop
.L98810:
	lea rdi, [rip + game_memory_lock_v1003]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov eax, 4294967295
	lea rsi, [rip + aLong]
.L98829:
	cmp qword ptr [rbp - 1096], 0
	mov dword ptr [rip + picture_write_budget_v1003], eax
	lea rdx, [rip + aLarge]
	lea rax, [rip + a4Kb]
	lea rdi, [rip + aKioLongWritesT]
	cmove rdx, rax
	xor eax, eax
	call log_printf_7eef0
	mov qword ptr [rbp - 1104], 0
.L98862:
	mov r12d, r13d
.L98865:
	mov eax, r12d
	add r15, rax
	add r14, rax
	sub ebx, r12d
	je .L98b01
.L98877:
	mov eax, r15d
	mov r13d, 4096
	and eax, 4095
	sub r13d, eax
	mov eax, dword ptr [rip + is_direct_memory_access_enabled_v1003]
	cmp r13d, ebx
	cmovae r13d, ebx
	test eax, eax
	je .L98900
	cmp dword ptr [rip + picture_write_budget_v1003], 0
	jle .L98900
	lea rdi, [rip + game_memory_lock_v1003]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	lea rcx, [rbp - 1120]
	call write_game_memory_direct_93ce0
	lea rdi, [rip + game_memory_lock_v1003]
	mov r12d, eax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	cmp r12d, -2
	je .L98b0e
	test r12d, r12d
	jns .L98865
	lea rdi, [rip + aKioShortWayFai]
	xor eax, eax
	mov dword ptr [rip + picture_write_budget_v1003], 4294967295
	call log_printf_7eef0
	mov eax, dword ptr [rip + is_direct_memory_access_enabled_v1003]
.L98900:
	test eax, eax
	je .L98920
	mov rdi, r15
	mov rsi, r14
	mov edx, r13d
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	je .L9893c
	jmp .L98b06
.L98920:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r15
	mov rdx, r14
	mov ecx, r13d
	call write_game_memory_83b50
	test eax, eax
	jne .L98b06
.L9893c:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L98862
	cmp dword ptr [rip + picture_write_budget_v1003], 0
	jne .L98862
	cmp r13d, 64
	jb .L98862
	lea rsi, [r14 + 8]
	lea edx, [r13 - 8]
	mov rdi, r14
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L98862
	lea rdi, [rip + game_memory_lock_v1003]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov rdi, r15
	mov esi, r13d
	lea rdx, [rbp - 1120]
	call map_game_write_range_93f10
	test eax, eax
	jne .L98810
	mov rax, qword ptr [rbp - 1112]
	mov r12, qword ptr [rbp - 1096]
	test r12, r12
	je .L98aa4
	add r12, r15
	sub r12, rax
	test r12, r12
	je .L98810
.L989c6:
	mov rdi, qword ptr [rbp - 1120]
	add rdi, qword ptr [rbp - 56]
	mov edx, 16
	lea rsi, [rbp - 5216]
	.byte 0x67,0xe8,0x0d,0xa4,0xf6,0xff
	test eax, eax
	jne .L98810
	mov eax, dword ptr [rbp - 5204]
	cmp eax, dword ptr [rip + game_process_pid_v1003]
	jne .L98810
	cmp dword ptr [rip + is_direct_write_usable_v1003], 0
	jne .L98a26
	cmp dword ptr [rbp - 5208], 1
	jne .L98810
	mov eax, dword ptr [rbp - 5216]
	mov ecx, 8192
	and eax, ecx
	jne .L98810
.L98a26:
	mov edx, r13d
	mov rdi, r12
	lea rsi, [rbp - 5216]
	mov qword ptr [rbp - 48], rdx
	.byte 0x67,0xe8,0xb3,0xa3,0xf6,0xff
	test eax, eax
	jne .L98810
	mov rdx, qword ptr [rbp - 48]
	lea rdi, [rbp - 5216]
	mov rsi, r14
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L98810
	mov rdx, qword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, r12
	.byte 0x67,0xe8,0x9f,0xa1,0xf6,0xff
	lea rdi, [rip + game_memory_lock_v1003]
	mov r12d, eax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	xor eax, eax
	test r12d, r12d
	lea rsi, [rip + aLong]
	lea rcx, [rip + aShort]
	sete al
	cmove rsi, rcx
	lea eax, [rax + rax - 1]
	jmp .L98829
.L98aa4:
	mov rcx, r15
	sub rcx, rax
	shr rcx, 12
	mov rax, qword ptr [rbp + 8*rcx - 1080]
	test al, 1
	je .L98810
	bt rax, 58
	jae .L98ad2
	test byte ptr [rip + is_game_code_locked_v1003], 1
	jne .L98810
.L98ad2:
	mov r12d, r15d
	movabs rcx, 4503599627366400
	and rax, rcx
	and r12d, 4095
	or r12, rax
	add r12, qword ptr [rbp - 1088]
	test r12, r12
	jne .L989c6
	jmp .L98810
.L98b01:
	xor r12d, r12d
	jmp .L98b35
.L98b06:
	mov r12d, 4294967295
	jmp .L98b35
.L98b0e:
	mov eax, dword ptr [rip + pictures_int_449774c]
	mov r12d, 4294967295
	lea ecx, [rax + 1]
	mov dword ptr [rip + pictures_int_449774c], ecx
	test eax, eax
	jne .L98b35
	lea rdi, [rip + aKioTheGameIsCl]
	xor eax, eax
	call log_printf_7eef0
.L98b35:
	mov eax, r12d
	add rsp, 5176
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
	.size write_picture_memory_987c0, . - write_picture_memory_987c0
.endif

// Decodes the next frame of an animated picture and returns its delay.
.ifndef FROM_C_gif_decode_next_frame_98b50
	.section .text.gif_decode_next_frame_98b50,"ax",@progbits
	.globl gif_decode_next_frame_98b50
	.type gif_decode_next_frame_98b50,@function
gif_decode_next_frame_98b50:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 2304
	vpbroadcastd ymm6, dword ptr [rip + pictures_int_aedd88]
	vmovq xmm3, qword ptr [rip + pictures_long_ab8880]
	vmovq xmm4, qword ptr [rip + pictures_long_ab8890]
	mov r14, rdi
	mov al, 1
	mov qword ptr [rsp + 192], rsi
	mov dword ptr [rsp + 64], eax
	vmovdqa ymmword ptr [rsp + 128], ymm6
.L98b9b:
	mov rax, qword ptr [r14 + 8]
	mov rdi, qword ptr [r14 + 24]
	mov dword ptr [rsp + 40], 4294967295
	mov dword ptr [rsp + 60], 0
	mov dword ptr [rsp + 44], 0
.L98bbb:
	cmp rdi, rax
	jae .L98e60
	mov ecx, dword ptr [r14 + 48]
	cmp ecx, dword ptr [r14 + 44]
	jge .L98e60
	mov rcx, qword ptr [r14]
	mov rdx, rdi
	lea rsi, [rcx + 12]
	.byte 0x0f,0x1f,0x40,0x00
.L98be0:
	movzx edi, byte ptr [rcx + rdx]
	cmp edi, 44
	jne .L98da0
	lea rbx, [rdx + 10]
	cmp rbx, rax
	ja .L98db2
	vmovq xmm5, qword ptr [rcx + rdx + 1]
	movzx r12d, byte ptr [rcx + rdx + 9]
	movzx r9d, word ptr [rcx + rdx + 3]
	movzx r11d, word ptr [rcx + rdx + 1]
	mov qword ptr [rsp + 200], r12
	test r12b, r12b
	js .L98c30
	mov r15d, dword ptr [r14 + 1076]
	lea r12, [r14 + 52]
	jmp .L98d49
	nop
.L98c30:
	mov r8d, r12d
	mov edi, 6
	and r8d, 7
	shlx rdi, rdi, r8
	add rdi, rbx
	cmp rdi, rax
	ja .L98e57
	mov r10d, 2
	mov r13, r9
	shlx r15d, r10d, r8d
	cmp r8d, 3
	jae .L98c69
	xor r8d, r8d
	jmp .L98cfb
.L98c69:
	mov r8, r15
	add rbx, rcx
	xor r9d, r9d
	or r8, -8
	add r8, r15
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L98c80:
	movzx r10d, word ptr [rbx]
	vmovdqu xmm1, xmmword ptr [rbx + 2]
	vmovq xmm2, qword ptr [rbx + 18]
	vmovd xmm0, r10d
	vpinsrw xmm0, xmm0, word ptr [rbx + 3], 1
	vpinsrw xmm0, xmm0, word ptr [rbx + 6], 2
	vpshufb xmm1, xmm1, xmm4
	vpshufb xmm2, xmm2, xmm3
	vpor xmm1, xmm1, xmm2
	vpmovzxbd ymm1, xmm1
	vpinsrw xmm0, xmm0, word ptr [rbx + 9], 3
	vpslld ymm1, ymm1, 16
	vpinsrw xmm0, xmm0, word ptr [rbx + 12], 4
	vpinsrw xmm0, xmm0, word ptr [rbx + 15], 5
	vpinsrw xmm0, xmm0, word ptr [rbx + 18], 6
	vpinsrw xmm0, xmm0, word ptr [rbx + 21], 7
	add rbx, 24
	vpmovzxwd ymm0, xmm0
	vpblendw ymm0, ymm0, ymm1, 170
	vpor ymm0, ymm0, ymm6
	vmovdqu ymmword ptr [rsp + 4*r9 + 1248], ymm0
	add r9, 8
	cmp r8, r9
	jne .L98c80
.L98cfb:
	lea r9, [r8 + 2*r8]
	add rdx, r9
	add rdx, rsi
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L98d10:
	movzx r10d, byte ptr [rdx]
	movzx r9d, word ptr [rdx - 2]
	add rdx, 3
	shl r10d, 16
	or r10d, r9d
	or r10d, 4278190080
	mov dword ptr [rsp + 4*r8 + 1248], r10d
	inc r8
	cmp r15, r8
	jne .L98d10
	mov rbx, rdi
	lea r12, [rsp + 1248]
	mov r9, r13
.L98d49:
	lea r13, [rbx + 1]
	mov rdx, rax
	cmp r13, rax
	jae .L98d83
	mov rdi, r13
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L98d60:
	cmp rdi, rax
	jae .L98d80
	movzx r8d, byte ptr [rcx + rdi]
	mov rdx, rdi
	lea rdi, [rdi + r8 + 1]
	test r8, r8
	jne .L98d60
	inc rdx
	jmp .L98d83
	.byte 0x0f,0x1f,0x40,0x00
.L98d80:
	mov rdx, rax
.L98d83:
	mov qword ptr [r14 + 24], rdx
	cmp rbx, rax
	jb .L98edb
	cmp rdx, rax
	jb .L98be0
	jmp .L98e60
	.byte 0x66,0x90
.L98da0:
	cmp edi, 33
	jne .L98e60
	lea rsi, [rdx + 2]
	cmp rsi, rax
	jbe .L98dbe
.L98db2:
	mov qword ptr [r14 + 24], rax
	mov rdi, rax
	jmp .L98bbb
.L98dbe:
	mov r8, rsi
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L98dd0:
	cmp r8, rax
	jae .L98db2
	movzx r9d, byte ptr [rcx + r8]
	mov rdi, r8
	lea r8, [r8 + r9 + 1]
	test r9, r9
	jne .L98dd0
	inc rdi
	lea r8, [rdx + 7]
	mov qword ptr [r14 + 24], rdi
	cmp r8, rax
	jae .L98bbb
	cmp byte ptr [rcx + rdx + 1], -7
	jne .L98bbb
	cmp byte ptr [rcx + rsi], 4
	jb .L98bbb
	movzx esi, byte ptr [rcx + rdx + 3]
	mov r8d, 770
	mov dword ptr [rsp + 40], 4294967295
	bextr r8d, esi, r8d
	mov dword ptr [rsp + 44], r8d
	movzx r8d, word ptr [rcx + rdx + 4]
	add r8d, r8d
	lea r8d, [r8 + 4*r8]
	mov dword ptr [rsp + 60], r8d
	test sil, 1
	je .L98bbb
	movzx ecx, byte ptr [rcx + rdx + 6]
	mov dword ptr [rsp + 40], ecx
	jmp .L98bbb
.L98e57:
	mov qword ptr [r14 + 24], rax
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L98e60:
	xor eax, eax
	test byte ptr [rsp + 64], 1
	je .L99f34
	cmp dword ptr [r14 + 48], 0
	je .L99f34
	mov rax, qword ptr [r14 + 16]
	xor esi, esi
	mov dword ptr [rsp + 64], 0
	mov qword ptr [r14 + 24], rax
	mov dword ptr [r14 + 48], 0
	mov dword ptr [r14 + 1112], 0
	movsxd rax, dword ptr [r14 + 32]
	movsxd rdx, dword ptr [r14 + 36]
	mov rdi, qword ptr [r14 + 1080]
	imul rdx, rax
	shl rdx, 2
	vzeroupper
	call qword ptr [rip + memset_ptr]
	vmovq xmm4, qword ptr [rip + pictures_long_ab8890]
	vmovq xmm3, qword ptr [rip + pictures_long_ab8880]
	vmovdqa ymm6, ymmword ptr [rsp + 128]
	jmp .L98b9b
.L98edb:
	mov eax, dword ptr [r14 + 1112]
	mov qword ptr [rsp + 176], r9
	mov dword ptr [rsp + 24], r11d
	cmp eax, 3
	je .L98f86
	cmp eax, 2
	jne .L98fcc
	movsxd rax, dword ptr [r14 + 1128]
	test rax, rax
	jle .L98fcc
	movsxd rcx, dword ptr [r14 + 1124]
	movsxd rdx, dword ptr [r14 + 1120]
	movsxd rsi, dword ptr [r14 + 1116]
	mov rdi, rcx
	add rax, rdx
	lea r8, [4*rdx]
	add rdi, rsi
	jmp .L98f50
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L98f40:
	inc rdx
	add r8, 4
	cmp rdx, rax
	.byte 0x0f,0x8d,0x7c,0x00,0x00,0x00
.L98f50:
	movsxd r9, dword ptr [r14 + 36]
	cmp rdx, r9
	jge .L98fcc
	test ecx, ecx
	jle .L98f40
	mov r9, rsi
.L98f60:
	movsxd r10, dword ptr [r14 + 32]
	cmp r9, r10
	jge .L98f40
	imul r10, r8
	add r10, qword ptr [r14 + 1080]
	mov dword ptr [r10 + 4*r9], 0
	inc r9
	cmp r9, rdi
	jl .L98f60
	jmp .L98f40
.L98f86:
	mov rsi, qword ptr [r14 + 1088]
	test rsi, rsi
	je .L98fcc
	movsxd rax, dword ptr [r14 + 32]
	movsxd rdx, dword ptr [r14 + 36]
	mov rdi, qword ptr [r14 + 1080]
	vmovdqa xmmword ptr [rsp + 64], xmm5
	imul rdx, rax
	shl rdx, 2
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	vmovdqa xmm5, xmmword ptr [rsp + 64]
	vmovdqa ymm6, ymmword ptr [rsp + 128]
	mov r11d, dword ptr [rsp + 24]
.L98fcc:
	cmp dword ptr [rsp + 44], 3
	jne .L99042
	movsxd rax, dword ptr [r14 + 32]
	movsxd rdx, dword ptr [r14 + 36]
	mov rdi, qword ptr [r14 + 1088]
	vmovdqa xmmword ptr [rsp + 64], xmm5
	imul rdx, rax
	shl rdx, 2
	test rdi, rdi
	jne .L9901e
	mov rdi, rdx
	mov qword ptr [rsp + 96], rdx
	vzeroupper
	call qword ptr [rip + malloc_ptr]
	mov rdx, qword ptr [rsp + 96]
	mov rdi, rax
	mov qword ptr [r14 + 1088], rax
	test rax, rax
	je .L99a3f
.L9901e:
	mov rsi, qword ptr [r14 + 1080]
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	vmovdqa ymm6, ymmword ptr [rsp + 128]
	vmovdqa xmm5, xmmword ptr [rsp + 64]
	mov r11d, dword ptr [rsp + 24]
.L99042:
	vpextrw eax, xmm5, 2
	vpextrw ecx, xmm5, 3
	vpmovzxwd xmm0, xmm5
	vmovdqa xmmword ptr [rsp + 208], xmm0
	test eax, eax
	mov dword ptr [rsp + 96], eax
	mov dword ptr [rsp + 56], ecx
	setne al
	test cx, cx
	setne cl
	and cl, al
	cmp cl, 1
	jne .L99ef5
	mov rax, qword ptr [r14]
	movzx eax, byte ptr [rax + rbx]
	mov qword ptr [rsp + 104], rax
	add eax, -9
	cmp al, -7
	jb .L99ef5
	movsxd rax, r15d
	mov qword ptr [rsp + 112], 0
	vmovq xmm0, rax
	vpbroadcastq ymm0, xmm0
	vpcmpgtq ymm1, ymm0, ymmword ptr [rip + pictures_block_aed720]
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_aeb800]
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_aed480]
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_ae92e0]
	vpcmpgtq ymm5, ymm0, ymmword ptr [rip + pictures_block_aeada0]
	vpackssdw ymm1, ymm2, ymm1
	vextracti128 xmm2, ymm1, 1
	vpackssdw xmm1, xmm1, xmm2
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_aead80]
	vpshufd xmm1, xmm1, 216
	vpmovzxwd ymm1, xmm1
	vpslld ymm1, ymm1, 31
	vpackssdw ymm2, ymm3, ymm2
	vextracti128 xmm3, ymm2, 1
	vpackssdw xmm2, xmm2, xmm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_ae9900]
	vpshufd xmm2, xmm2, 216
	vpmovzxwd ymm2, xmm2
	vpslld ymm2, ymm2, 31
	vpackssdw ymm3, ymm4, ymm3
	vextracti128 xmm4, ymm3, 1
	vpackssdw xmm3, xmm3, xmm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_aecde0]
	vpshufd xmm3, xmm3, 216
	vpmovzxwd ymm3, xmm3
	vpslld ymm3, ymm3, 31
	vpackssdw ymm4, ymm5, ymm4
	vextracti128 xmm5, ymm4, 1
	vpackssdw xmm4, xmm4, xmm5
	vpmaskmovd ymm5, ymm1, ymmword ptr [r12]
	vpshufd xmm4, xmm4, 216
	vpmovzxwd ymm4, xmm4
	vpslld ymm4, ymm4, 31
	vblendvps ymm1, ymm6, ymm5, ymm1
	vpmaskmovd ymm5, ymm2, ymmword ptr [r12 + 32]
	vblendvps ymm2, ymm6, ymm5, ymm2
	vpmaskmovd ymm5, ymm3, ymmword ptr [r12 + 64]
	vblendvps ymm3, ymm6, ymm5, ymm3
	vpmaskmovd ymm5, ymm4, ymmword ptr [r12 + 96]
	vmovups ymmword ptr [rsp + 224], ymm1
	vmovups ymmword ptr [rsp + 256], ymm2
	vpcmpgtq ymm1, ymm0, ymmword ptr [rip + pictures_block_ae7ea0]
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_aea480]
	vmovups ymmword ptr [rsp + 288], ymm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_ae9920]
	vpackssdw ymm1, ymm2, ymm1
	vextracti128 xmm2, ymm1, 1
	vpackssdw xmm1, xmm1, xmm2
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_ae8780]
	vpshufd xmm1, xmm1, 216
	vpmovzxwd ymm1, xmm1
	vpslld ymm1, ymm1, 31
	vpackssdw ymm2, ymm3, ymm2
	vextracti128 xmm3, ymm2, 1
	vpackssdw xmm2, xmm2, xmm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_ae90a0]
	vpshufd xmm2, xmm2, 216
	vpmovzxwd ymm2, xmm2
	vpslld ymm2, ymm2, 31
	vblendvps ymm4, ymm6, ymm5, ymm4
	vpcmpgtq ymm5, ymm0, ymmword ptr [rip + pictures_block_ae8d40]
	vmovups ymmword ptr [rsp + 320], ymm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_aea4a0]
	vpackssdw ymm3, ymm4, ymm3
	vextracti128 xmm4, ymm3, 1
	vpackssdw xmm3, xmm3, xmm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_ae9940]
	vpshufd xmm3, xmm3, 216
	vpmovzxwd ymm3, xmm3
	vpslld ymm3, ymm3, 31
	vpackssdw ymm4, ymm5, ymm4
	vextracti128 xmm5, ymm4, 1
	vpackssdw xmm4, xmm4, xmm5
	vpmaskmovd ymm5, ymm1, ymmword ptr [r12 + 128]
	vpshufd xmm4, xmm4, 216
	vpmovzxwd ymm4, xmm4
	vpslld ymm4, ymm4, 31
	vblendvps ymm1, ymm6, ymm5, ymm1
	vpmaskmovd ymm5, ymm2, ymmword ptr [r12 + 160]
	vblendvps ymm2, ymm6, ymm5, ymm2
	vpmaskmovd ymm5, ymm3, ymmword ptr [r12 + 192]
	vblendvps ymm3, ymm6, ymm5, ymm3
	vpmaskmovd ymm5, ymm4, ymmword ptr [r12 + 224]
	vmovups ymmword ptr [rsp + 352], ymm1
	vmovups ymmword ptr [rsp + 384], ymm2
	vpcmpgtq ymm1, ymm0, ymmword ptr [rip + pictures_block_ae8d60]
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_aec7a0]
	vmovups ymmword ptr [rsp + 416], ymm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_ae8200]
	vpackssdw ymm1, ymm2, ymm1
	vextracti128 xmm2, ymm1, 1
	vpackssdw xmm1, xmm1, xmm2
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_ae8460]
	vpshufd xmm1, xmm1, 216
	vpmovzxwd ymm1, xmm1
	vpslld ymm1, ymm1, 31
	vpackssdw ymm2, ymm3, ymm2
	vextracti128 xmm3, ymm2, 1
	vpackssdw xmm2, xmm2, xmm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_ae9640]
	vpshufd xmm2, xmm2, 216
	vpmovzxwd ymm2, xmm2
	vpslld ymm2, ymm2, 31
	vblendvps ymm4, ymm6, ymm5, ymm4
	vpcmpgtq ymm5, ymm0, ymmword ptr [rip + pictures_block_ae8a20]
	vmovups ymmword ptr [rsp + 448], ymm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_ae9f80]
	vpackssdw ymm3, ymm4, ymm3
	vextracti128 xmm4, ymm3, 1
	vpackssdw xmm3, xmm3, xmm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_ae9660]
	vpshufd xmm3, xmm3, 216
	vpmovzxwd ymm3, xmm3
	vpslld ymm3, ymm3, 31
	vpackssdw ymm4, ymm5, ymm4
	vextracti128 xmm5, ymm4, 1
	vpackssdw xmm4, xmm4, xmm5
	vpmaskmovd ymm5, ymm1, ymmword ptr [r12 + 256]
	vpshufd xmm4, xmm4, 216
	vpmovzxwd ymm4, xmm4
	vpslld ymm4, ymm4, 31
	vblendvps ymm1, ymm6, ymm5, ymm1
	vpmaskmovd ymm5, ymm2, ymmword ptr [r12 + 288]
	vblendvps ymm2, ymm6, ymm5, ymm2
	vpmaskmovd ymm5, ymm3, ymmword ptr [r12 + 320]
	vblendvps ymm3, ymm6, ymm5, ymm3
	vpmaskmovd ymm5, ymm4, ymmword ptr [r12 + 352]
	vmovups ymmword ptr [rsp + 480], ymm1
	vmovups ymmword ptr [rsp + 512], ymm2
	vpcmpgtq ymm1, ymm0, ymmword ptr [rip + pictures_block_ae9fa0]
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_aecb60]
	vmovups ymmword ptr [rsp + 544], ymm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_aed740]
	vpackssdw ymm1, ymm2, ymm1
	vextracti128 xmm2, ymm1, 1
	vpackssdw xmm1, xmm1, xmm2
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_ae87a0]
	vpshufd xmm1, xmm1, 216
	vpmovzxwd ymm1, xmm1
	vpslld ymm1, ymm1, 31
	vpackssdw ymm2, ymm3, ymm2
	vextracti128 xmm3, ymm2, 1
	vpackssdw xmm2, xmm2, xmm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_aeadc0]
	vpshufd xmm2, xmm2, 216
	vpmovzxwd ymm2, xmm2
	vpslld ymm2, ymm2, 31
	vblendvps ymm4, ymm6, ymm5, ymm4
	vpcmpgtq ymm5, ymm0, ymmword ptr [rip + pictures_block_aebdc0]
	vmovups ymmword ptr [rsp + 576], ymm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_aeb3a0]
	vpackssdw ymm3, ymm4, ymm3
	vextracti128 xmm4, ymm3, 1
	vpackssdw xmm3, xmm3, xmm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_aebbc0]
	vpshufd xmm3, xmm3, 216
	vpmovzxwd ymm3, xmm3
	vpslld ymm3, ymm3, 31
	vpackssdw ymm4, ymm5, ymm4
	vextracti128 xmm5, ymm4, 1
	vpackssdw xmm4, xmm4, xmm5
	vpmaskmovd ymm5, ymm1, ymmword ptr [r12 + 384]
	vpshufd xmm4, xmm4, 216
	vpmovzxwd ymm4, xmm4
	vpslld ymm4, ymm4, 31
	vblendvps ymm1, ymm6, ymm5, ymm1
	vpmaskmovd ymm5, ymm2, ymmword ptr [r12 + 416]
	vblendvps ymm2, ymm6, ymm5, ymm2
	vpmaskmovd ymm5, ymm3, ymmword ptr [r12 + 448]
	vblendvps ymm3, ymm6, ymm5, ymm3
	vpmaskmovd ymm5, ymm4, ymmword ptr [r12 + 480]
	vmovups ymmword ptr [rsp + 608], ymm1
	vmovups ymmword ptr [rsp + 640], ymm2
	vpcmpgtq ymm1, ymm0, ymmword ptr [rip + pictures_block_aea820]
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_aec7c0]
	vmovups ymmword ptr [rsp + 672], ymm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_aed760]
	vpackssdw ymm1, ymm2, ymm1
	vextracti128 xmm2, ymm1, 1
	vpackssdw xmm1, xmm1, xmm2
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_ae90c0]
	vpshufd xmm1, xmm1, 216
	vpmovzxwd ymm1, xmm1
	vpslld ymm1, ymm1, 31
	vpackssdw ymm2, ymm3, ymm2
	vextracti128 xmm3, ymm2, 1
	vpackssdw xmm2, xmm2, xmm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_aed4a0]
	vpshufd xmm2, xmm2, 216
	vpmovzxwd ymm2, xmm2
	vpslld ymm2, ymm2, 31
	vblendvps ymm4, ymm6, ymm5, ymm4
	vpcmpgtq ymm5, ymm0, ymmword ptr [rip + pictures_block_aec7e0]
	vmovups ymmword ptr [rsp + 704], ymm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_aed780]
	vpackssdw ymm3, ymm4, ymm3
	vextracti128 xmm4, ymm3, 1
	vpackssdw xmm3, xmm3, xmm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_ae7ec0]
	vpshufd xmm3, xmm3, 216
	vpmovzxwd ymm3, xmm3
	vpslld ymm3, ymm3, 31
	vpackssdw ymm4, ymm5, ymm4
	vextracti128 xmm5, ymm4, 1
	vpackssdw xmm4, xmm4, xmm5
	vpmaskmovd ymm5, ymm1, ymmword ptr [r12 + 512]
	vpshufd xmm4, xmm4, 216
	vpmovzxwd ymm4, xmm4
	vpslld ymm4, ymm4, 31
	vblendvps ymm1, ymm6, ymm5, ymm1
	vpmaskmovd ymm5, ymm2, ymmword ptr [r12 + 544]
	vblendvps ymm2, ymm6, ymm5, ymm2
	vpmaskmovd ymm5, ymm3, ymmword ptr [r12 + 576]
	vblendvps ymm3, ymm6, ymm5, ymm3
	vpmaskmovd ymm5, ymm4, ymmword ptr [r12 + 608]
	vmovups ymmword ptr [rsp + 736], ymm1
	vmovups ymmword ptr [rsp + 768], ymm2
	vpcmpgtq ymm1, ymm0, ymmword ptr [rip + pictures_block_aec080]
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_aeb3c0]
	vmovups ymmword ptr [rsp + 800], ymm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_ae9300]
	vpackssdw ymm1, ymm2, ymm1
	vextracti128 xmm2, ymm1, 1
	vpackssdw xmm1, xmm1, xmm2
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_ae8a40]
	vpshufd xmm1, xmm1, 216
	vpmovzxwd ymm1, xmm1
	vpslld ymm1, ymm1, 31
	vpackssdw ymm2, ymm3, ymm2
	vextracti128 xmm3, ymm2, 1
	vpackssdw xmm2, xmm2, xmm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_aed7a0]
	vpshufd xmm2, xmm2, 216
	vpmovzxwd ymm2, xmm2
	vpslld ymm2, ymm2, 31
	vblendvps ymm4, ymm6, ymm5, ymm4
	vpcmpgtq ymm5, ymm0, ymmword ptr [rip + pictures_block_aea4c0]
	vmovups ymmword ptr [rsp + 832], ymm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_ae8480]
	vpackssdw ymm3, ymm4, ymm3
	vextracti128 xmm4, ymm3, 1
	vpackssdw xmm3, xmm3, xmm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_ae9680]
	vpshufd xmm3, xmm3, 216
	vpmovzxwd ymm3, xmm3
	vpslld ymm3, ymm3, 31
	vpackssdw ymm4, ymm5, ymm4
	vextracti128 xmm5, ymm4, 1
	vpackssdw xmm4, xmm4, xmm5
	vpmaskmovd ymm5, ymm1, ymmword ptr [r12 + 640]
	vpshufd xmm4, xmm4, 216
	vpmovzxwd ymm4, xmm4
	vpslld ymm4, ymm4, 31
	vblendvps ymm1, ymm6, ymm5, ymm1
	vpmaskmovd ymm5, ymm2, ymmword ptr [r12 + 672]
	vblendvps ymm2, ymm6, ymm5, ymm2
	vpmaskmovd ymm5, ymm3, ymmword ptr [r12 + 704]
	vblendvps ymm3, ymm6, ymm5, ymm3
	vpmaskmovd ymm5, ymm4, ymmword ptr [r12 + 736]
	vmovups ymmword ptr [rsp + 864], ymm1
	vmovups ymmword ptr [rsp + 896], ymm2
	vpcmpgtq ymm1, ymm0, ymmword ptr [rip + pictures_block_ae9320]
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_ae8a60]
	vmovups ymmword ptr [rsp + 928], ymm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_ae8a80]
	vpackssdw ymm1, ymm2, ymm1
	vextracti128 xmm2, ymm1, 1
	vpackssdw xmm1, xmm1, xmm2
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_aece00]
	vpshufd xmm1, xmm1, 216
	vpmovzxwd ymm1, xmm1
	vpslld ymm1, ymm1, 31
	vpackssdw ymm2, ymm3, ymm2
	vextracti128 xmm3, ymm2, 1
	vpackssdw xmm2, xmm2, xmm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_aeade0]
	vpshufd xmm2, xmm2, 216
	vpmovzxwd ymm2, xmm2
	vpslld ymm2, ymm2, 31
	vblendvps ymm4, ymm6, ymm5, ymm4
	vpcmpgtq ymm5, ymm0, ymmword ptr [rip + pictures_block_aec0a0]
	vmovups ymmword ptr [rsp + 960], ymm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_ae7ee0]
	vpackssdw ymm3, ymm4, ymm3
	vextracti128 xmm4, ymm3, 1
	vpackssdw xmm3, xmm3, xmm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_aeb3e0]
	vpshufd xmm3, xmm3, 216
	vpmovzxwd ymm3, xmm3
	vpslld ymm3, ymm3, 31
	vpackssdw ymm4, ymm5, ymm4
	vextracti128 xmm5, ymm4, 1
	vpackssdw xmm4, xmm4, xmm5
	vpmaskmovd ymm5, ymm1, ymmword ptr [r12 + 768]
	vpshufd xmm4, xmm4, 216
	vpmovzxwd ymm4, xmm4
	vpslld ymm4, ymm4, 31
	vblendvps ymm1, ymm6, ymm5, ymm1
	vpmaskmovd ymm5, ymm2, ymmword ptr [r12 + 800]
	vblendvps ymm2, ymm6, ymm5, ymm2
	vpmaskmovd ymm5, ymm3, ymmword ptr [r12 + 832]
	vblendvps ymm3, ymm6, ymm5, ymm3
	vpmaskmovd ymm5, ymm4, ymmword ptr [r12 + 864]
	vmovups ymmword ptr [rsp + 992], ymm1
	vmovups ymmword ptr [rsp + 1024], ymm2
	vpcmpgtq ymm1, ymm0, ymmword ptr [rip + pictures_block_ae90e0]
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_ae9fc0]
	vmovups ymmword ptr [rsp + 1056], ymm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_ae96a0]
	vpackssdw ymm1, ymm2, ymm1
	vextracti128 xmm2, ymm1, 1
	vpackssdw xmm1, xmm1, xmm2
	vpcmpgtq ymm2, ymm0, ymmword ptr [rip + pictures_block_aebde0]
	vpshufd xmm1, xmm1, 216
	vpmovzxwd ymm1, xmm1
	vpslld ymm1, ymm1, 31
	vpackssdw ymm2, ymm3, ymm2
	vextracti128 xmm3, ymm2, 1
	vpackssdw xmm2, xmm2, xmm3
	vpcmpgtq ymm3, ymm0, ymmword ptr [rip + pictures_block_aed140]
	vpshufd xmm2, xmm2, 216
	vpmovzxwd ymm2, xmm2
	vpslld ymm2, ymm2, 31
	vblendvps ymm4, ymm6, ymm5, ymm4
	vmovups ymmword ptr [rsp + 1088], ymm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_aec800]
	vpmaskmovd ymm7, ymm1, ymmword ptr [r12 + 896]
	vpmaskmovd ymm5, ymm2, ymmword ptr [r12 + 928]
	vpackssdw ymm3, ymm4, ymm3
	vextracti128 xmm4, ymm3, 1
	vpackssdw xmm3, xmm3, xmm4
	vpcmpgtq ymm4, ymm0, ymmword ptr [rip + pictures_block_ae8d80]
	vpcmpgtq ymm0, ymm0, ymmword ptr [rip + pictures_block_aec300]
	vpshufd xmm3, xmm3, 216
	vpmovzxwd ymm3, xmm3
	vpslld ymm3, ymm3, 31
	vpackssdw ymm0, ymm0, ymm4
	vextracti128 xmm4, ymm0, 1
	vpackssdw xmm0, xmm0, xmm4
	vpshufd xmm0, xmm0, 216
	vpmovzxwd ymm0, xmm0
	vpslld ymm0, ymm0, 31
	vblendvps ymm1, ymm6, ymm7, ymm1
	vpmaskmovd ymm7, ymm3, ymmword ptr [r12 + 960]
	vblendvps ymm2, ymm6, ymm5, ymm2
	vpmaskmovd ymm5, ymm0, ymmword ptr [r12 + 992]
	vmovups ymmword ptr [rsp + 1120], ymm1
	vmovups ymmword ptr [rsp + 1152], ymm2
	vblendvps ymm3, ymm6, ymm7, ymm3
	vblendvps ymm0, ymm6, ymm5, ymm0
	vmovups ymmword ptr [rsp + 1184], ymm3
	vmovups ymmword ptr [rsp + 1216], ymm0
	mov r15, qword ptr [r14 + 8]
	cmp r13, r15
	jae .L99a53
	xor ebx, ebx
	jmp .L999de
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L999b0:
	add rax, rbx
	add rsi, r13
	mov rdx, r15
	mov rdi, rax
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov r8, qword ptr [rsp + 88]
	add r13, r15
	mov r15, qword ptr [r14 + 8]
	mov r11d, dword ptr [rsp + 24]
	mov rbx, r8
	cmp r13, r15
	jae .L99a56
.L999de:
	mov rsi, qword ptr [r14]
	movzx eax, byte ptr [rsi + r13]
	test rax, rax
	je .L99a49
	inc r13
	sub r15, r13
	cmp r15, rax
	cmovae r15, rax
	mov rax, qword ptr [r14 + 1096]
	lea rcx, [r15 + rbx]
	mov qword ptr [rsp + 88], rcx
	cmp rcx, qword ptr [r14 + 1104]
	jbe .L999b0
	lea rsi, [rcx + rcx]
	mov rdi, rax
	mov r12, rsi
	vzeroupper
	call qword ptr [rip + realloc_ptr]
	test rax, rax
	je .L99a4e
	mov qword ptr [r14 + 1096], rax
	mov qword ptr [r14 + 1104], r12
	mov rsi, qword ptr [r14]
	jmp .L999b0
.L99a3f:
	mov eax, 4294967292
	jmp .L99f34
.L99a49:
	mov r8, rbx
	jmp .L99a56
.L99a4e:
	mov r11d, dword ptr [rsp + 24]
.L99a53:
	xor r8d, r8d
.L99a56:
	mov rcx, qword ptr [rsp + 104]
	mov eax, 1
	mov r13d, dword ptr [rsp + 96]
	mov rdx, qword ptr [r14 + 1096]
	mov r10d, 4294967295
	xor r9d, r9d
	xor ebx, ebx
	xor r12d, r12d
	mov dword ptr [rsp + 128], 0
	mov qword ptr [rsp + 88], r8
	shlx eax, eax, ecx
	inc ecx
	mov qword ptr [rsp + 184], rdx
	lea esi, [rax + 1]
	lea edi, [rax + 2]
	mov qword ptr [rsp + 48], rax
	mov eax, r13d
	mov qword ptr [rsp + 104], rcx
	mov r15d, ecx
	xor ecx, ecx
	mov dword ptr [rsp + 124], esi
	mov esi, dword ptr [rsp + 56]
	mov dword ptr [rsp + 120], edi
	mov dword ptr [rsp + 36], edi
	xor edi, edi
	imul rsi, rax
	mov eax, r11d
	mov qword ptr [rsp + 168], rax
	mov qword ptr [rsp + 64], rsi
	xor esi, esi
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L99ae0:
	cmp edi, r15d
	jge .L99b02
	cmp rcx, r8
	jae .L99e80
	movzx eax, byte ptr [rdx + rcx]
	inc rcx
	shlx rax, rax, rdi
	add edi, 8
	or r12, rax
	jmp .L99ae0
.L99b02:
	bzhi eax, r12d, r15d
	cmp eax, dword ptr [rsp + 124]
	je .L99e80
	cmp eax, dword ptr [rsp + 48]
	jne .L99b3d
	mov eax, dword ptr [rsp + 120]
	mov r10d, dword ptr [rsp + 128]
	mov rdx, rbx
	mov dword ptr [rsp + 36], eax
	mov rax, qword ptr [rsp + 104]
	mov dword ptr [rsp + 28], eax
	mov eax, 4294967295
	jmp .L99e4f
.L99b3d:
	mov dword ptr [rsp + 32], eax
	test r10d, r10d
	js .L99c6d
	mov edx, dword ptr [rsp + 36]
	cmp eax, edx
	jg .L99e80
	cmp edx, 4096
	jb .L99b68
	cmp dword ptr [rsp + 32], edx
	je .L99e80
.L99b68:
	mov eax, dword ptr [rsp + 32]
	mov dword ptr [rsp + 28], r10d
	xor r8d, r8d
	mov r10d, eax
	cmp eax, edx
	jne .L99b94
	mov eax, dword ptr [rsp + 128]
	mov r10d, dword ptr [rsp + 28]
	mov r8d, 1
	mov byte ptr [r14 + 13420], al
.L99b94:
	mov dword ptr [rsp + 20], r10d
	cmp r10d, dword ptr [rsp + 48]
	jl .L99bf3
	mov edx, dword ptr [rsp + 20]
	mov eax, r8d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L99bb0:
	mov edx, edx
	lea r8, [rax + 1]
	movzx r10d, byte ptr [r14 + rdx + 9324]
	mov byte ptr [r14 + rax + 13420], r10b
	movzx edx, word ptr [r14 + 2*rdx + 1132]
	cmp dword ptr [rsp + 48], edx
	ja .L99be1
	cmp rax, 4095
	mov rax, r8
	jb .L99bb0
.L99be1:
	cmp dword ptr [rsp + 48], edx
	jbe .L99e80
	mov dword ptr [rsp + 20], edx
	mov edx, dword ptr [rsp + 36]
.L99bf3:
	mov r10d, dword ptr [rsp + 20]
	mov eax, r8d
	inc r8d
	mov byte ptr [r14 + rax + 13420], r10b
	cmp edx, 4095
	ja .L99c88
	mov eax, edx
	mov dword ptr [rsp + 20], r10d
	inc edx
	mov qword ptr [rsp + 128], rax
	mov eax, dword ptr [rsp + 28]
	mov dword ptr [rsp + 36], edx
	mov r10, qword ptr [rsp + 128]
	mov word ptr [r14 + 2*r10 + 1132], ax
	mov rax, qword ptr [rsp + 128]
	mov r10d, dword ptr [rsp + 20]
	mov byte ptr [r14 + rax + 9324], r10b
	mov eax, 1
	shlx eax, eax, r15d
	cmp edx, eax
	sete al
	cmp r15d, 12
	setl dl
	and dl, al
	movzx eax, dl
	add eax, r15d
	jmp .L99c8b
.L99c6d:
	cmp eax, dword ptr [rsp + 48]
	jae .L99e80
	mov byte ptr [r14 + 13420], al
	mov dword ptr [rsp + 20], eax
	mov r8d, 1
.L99c88:
	mov eax, r15d
.L99c8b:
	mov qword ptr [rsp + 128], r15
	mov dword ptr [rsp + 28], eax
	jmp .L99cc3
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L99ca0:
	mov r15, qword ptr [rsp + 128]
	inc esi
	xor r9d, r9d
.L99cad:
	movsxd rbx, r11d
	mov r11d, dword ptr [rsp + 24]
	add rbx, rdx
	cmp rbx, qword ptr [rsp + 64]
	jae .L99e3e
.L99cc3:
	mov rdx, rbx
	test r8d, r8d
	je .L99e41
	mov eax, r13d
	mov r11, qword ptr [rsp + 64]
	sub eax, r9d
	cmp eax, r8d
	cmovge eax, r8d
	cdqe
	sub r11, rdx
	cmp r11, rax
	cmovae r11, rax
	test r11d, r11d
	jle .L99d44
	movsxd rax, r8d
	lea r10, [r14 + 13419]
	mov ebx, r11d
	movsxd r13, r9d
	xor r15d, r15d
	add rax, r10
	lea r10, [r14 + 17520]
	and ebx, 2147483647
	add r13, r10
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L99d20:
	movzx r10d, byte ptr [rax]
	dec rax
	mov byte ptr [r13 + r15], r10b
	inc r15
	cmp rbx, r15
	jne .L99d20
	sub r8d, r15d
	mov r13d, dword ptr [rsp + 96]
	mov r15, qword ptr [rsp + 128]
.L99d44:
	add r9d, r11d
	cmp r9d, r13d
	jne .L99cad
	movsxd rax, esi
	add rax, qword ptr [rsp + 176]
	cmp eax, dword ptr [r14 + 36]
	jge .L99dd0
	mov r9d, dword ptr [r14 + 32]
	cmp r9d, dword ptr [rsp + 24]
	jle .L99dd0
	imul rax, r9
	sub r9d, dword ptr [rsp + 24]
	mov r10, qword ptr [rsp + 168]
	shl rax, 2
	add rax, qword ptr [r14 + 1080]
	cmp r13d, r9d
	cmovl r9d, r13d
	xor ebx, ebx
	lea rax, [rax + 4*r10]
	jmp .L99da8
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L99da0:
	inc rbx
	cmp r9, rbx
	je .L99dd0
.L99da8:
	lea r10, [r14 + 17520]
	movzx r15d, byte ptr [r10 + rbx]
	cmp dword ptr [rsp + 40], r15d
	je .L99da0
	mov r10d, dword ptr [rsp + 4*r15 + 224]
	mov dword ptr [rax + 4*rbx], r10d
	jmp .L99da0
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L99dd0:
	test byte ptr [rsp + 200], 64
	je .L99ca0
	mov rbx, qword ptr [rsp + 112]
	lea r9, [rip + pictures_data_aee298]
	mov r10d, dword ptr [rsp + 56]
	mov r15, qword ptr [rsp + 128]
	movsxd rax, ebx
	movzx r9d, byte ptr [rax + r9]
	add esi, r9d
	xor r9d, r9d
	cmp esi, r10d
	jl .L99cad
	cmp ebx, 2
	jg .L99cad
	lea rbx, [rip + pictures_data_aedcb4]
	.byte 0x66,0x90
.L99e20:
	movzx esi, byte ptr [rax + rbx + 1]
	cmp rax, 1
	lea rax, [rax + 1]
	jg .L99e34
	cmp r10d, esi
	jbe .L99e20
.L99e34:
	mov qword ptr [rsp + 112], rax
	jmp .L99cad
.L99e3e:
	mov rdx, rbx
.L99e41:
	mov r8, qword ptr [rsp + 88]
	mov eax, dword ptr [rsp + 32]
	mov r10d, dword ptr [rsp + 20]
.L99e4f:
	shrx r12, r12, r15
	sub edi, r15d
	mov r15d, dword ptr [rsp + 28]
	mov dword ptr [rsp + 128], r10d
	mov rbx, rdx
	mov r10d, eax
	mov r15d, r15d
	cmp rdx, qword ptr [rsp + 64]
	mov rdx, qword ptr [rsp + 184]
	jb .L99ae0
.L99e80:
	test r9d, r9d
	je .L99ef5
	movsxd rax, esi
	add rax, qword ptr [rsp + 176]
	cmp eax, dword ptr [r14 + 36]
	jge .L99ef5
	mov ecx, dword ptr [r14 + 32]
	cmp ecx, r11d
	jle .L99ef5
	mov edx, ecx
	sub edx, r11d
	cmp r9d, edx
	cmovl edx, r9d
	test edx, edx
	jle .L99ef5
	imul rcx, rax
	mov rax, qword ptr [rsp + 168]
	shl rcx, 2
	add rcx, qword ptr [r14 + 1080]
	lea rax, [rcx + 4*rax]
	mov ecx, edx
	xor edx, edx
	jmp .L99ed8
.L99ed0:
	inc rdx
	cmp rcx, rdx
	je .L99ef5
.L99ed8:
	lea rsi, [r14 + 17520]
	movzx esi, byte ptr [rsi + rdx]
	cmp dword ptr [rsp + 40], esi
	je .L99ed0
	mov esi, dword ptr [rsp + 4*rsi + 224]
	mov dword ptr [rax + 4*rdx], esi
	jmp .L99ed0
.L99ef5:
	vmovdqa xmm0, xmmword ptr [rsp + 208]
	mov eax, dword ptr [rsp + 44]
	mov ecx, dword ptr [rsp + 60]
	mov rdx, qword ptr [rsp + 192]
	mov dword ptr [r14 + 1112], eax
	mov eax, 100
	vmovdqu xmmword ptr [r14 + 1116], xmm0
	inc dword ptr [r14 + 48]
	cmp ecx, 20
	cmovae eax, ecx
	mov dword ptr [rdx], eax
	mov eax, 1
.L99f34:
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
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
	.size gif_decode_next_frame_98b50, . - gif_decode_next_frame_98b50
.endif

// Resets one picture slot and writes its new state to the menu.
.ifndef FROM_C_publish_picture_slot_99f50
	.section .text.publish_picture_slot_99f50,"ax",@progbits
	.globl publish_picture_slot_99f50
	.type publish_picture_slot_99f50,@function
publish_picture_slot_99f50:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov eax, edi
	lea r13, [rip + data_44953c0]
	mov r15d, edi
	mov ebx, edx
	mov r14d, esi
	imul r12, rax, 224
	lea rdi, [r12 + r13 + 8376]
	call close_gif_animation_98100
	lea eax, [r15 + 8*r15]
	mov dword ptr [r12 + r13 + 8560], 3
	mov dword ptr [r12 + r13 + 8564], ebx
	mov dword ptr [r12 + r13 + 8568], r14d
	lea rdx, [r12 + r13 + 8560]
	lea eax, [rax + 2*rax]
	mov rcx, qword ptr [rip + header_video_address_v1003]
	add eax, r15d
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rsi, [rax + rcx + 4120]
	je .L99fec
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 28
	mov ecx, 1
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp copy_game_memory_direct_944a0
.L99fec:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov ecx, 28
	add rsp, 8
	pop rbx
	pop r12
	pop r13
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
	.size publish_picture_slot_99f50, . - publish_picture_slot_99f50
.endif

// Parses a GIF header and allocates the canvas for decoding.
.ifndef FROM_C_gif_open_9a010
	.section .text.gif_open_9a010,"ax",@progbits
	.globl gif_open_9a010
	.type gif_open_9a010,@function
gif_open_9a010:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdx
	mov r15, rsi
	mov rbx, rdi
	add rdi, 16
	mov edx, 83040
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov qword ptr [rbx], r15
	mov qword ptr [rbx + 8], r14
	mov dword ptr [rbx + 44], 600
	cmp r14, 13
	jb .L9a051
	cmp dword ptr [r15], 944130375
	je .L9a064
.L9a051:
	mov eax, 4294967295
.L9a056:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L9a064:
	movzx eax, byte ptr [r15 + 4]
	cmp eax, 57
	je .L9a073
	cmp eax, 55
	jne .L9a051
.L9a073:
	cmp byte ptr [r15 + 5], 97
	jne .L9a051
	movzx ecx, word ptr [r15 + 6]
	mov edi, 13
	mov dword ptr [rbx + 32], ecx
	movzx edx, word ptr [r15 + 8]
	mov dword ptr [rbx + 36], edx
	movzx r9d, byte ptr [r15 + 10]
	test r9b, r9b
	jns .L9a1e4
	and r9d, 7
	mov eax, 2
	shlx esi, eax, r9d
	mov eax, 6
	shlx rax, rax, r9
	mov dword ptr [rbx + 1076], esi
	add rax, 13
	cmp r14, rax
	jb .L9a051
	lea rax, [rbx + 52]
	mov esi, esi
	cmp r9b, 3
	jb .L9a0f5
	inc r9b
	mov edi, 3
	lea r8, [r15 + 13]
	shlx rdi, rdi, r9
	lea rdi, [r15 + rdi + 13]
	cmp rax, rdi
	jae .L9a0fc
	lea rdi, [rbx + 4*rsi + 52]
	cmp r8, rdi
	jae .L9a0fc
.L9a0f5:
	xor edi, edi
	jmp .L9a1a2
.L9a0fc:
	vmovq xmm0, qword ptr [rip + pictures_long_ab8880]
	vmovq xmm1, qword ptr [rip + pictures_long_ab8890]
	vpbroadcastd ymm2, dword ptr [rip + pictures_int_aedd88]
	mov rdi, rsi
	xor r9d, r9d
	or rdi, -8
	add rdi, rsi
.L9a122:
	movzx r10d, word ptr [r8]
	vmovdqu xmm4, xmmword ptr [r8 + 2]
	vmovq xmm5, qword ptr [r8 + 18]
	vmovd xmm3, r10d
	vpinsrw xmm3, xmm3, word ptr [r8 + 3], 1
	vpinsrw xmm3, xmm3, word ptr [r8 + 6], 2
	vpshufb xmm4, xmm4, xmm1
	vpshufb xmm5, xmm5, xmm0
	vpor xmm4, xmm4, xmm5
	vpmovzxbd ymm4, xmm4
	vpinsrw xmm3, xmm3, word ptr [r8 + 9], 3
	vpslld ymm4, ymm4, 16
	vpinsrw xmm3, xmm3, word ptr [r8 + 12], 4
	vpinsrw xmm3, xmm3, word ptr [r8 + 15], 5
	vpinsrw xmm3, xmm3, word ptr [r8 + 18], 6
	vpinsrw xmm3, xmm3, word ptr [r8 + 21], 7
	add r8, 24
	vpmovzxwd ymm3, xmm3
	vpblendw ymm3, ymm3, ymm4, 170
	vpor ymm3, ymm3, ymm2
	vmovdqu ymmword ptr [rax + 4*r9], ymm3
	add r9, 8
	cmp rdi, r9
	jne .L9a122
.L9a1a2:
	lea r8, [rdi + 2*rdi]
	lea r8, [r15 + r8 + 15]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L9a1b0:
	movzx r10d, byte ptr [r8]
	movzx r9d, word ptr [r8 - 2]
	add r8, 3
	shl r10d, 16
	or r10d, r9d
	or r10d, 4278190080
	mov dword ptr [rax + 4*rdi], r10d
	inc rdi
	cmp rsi, rdi
	jne .L9a1b0
	mov eax, dword ptr [rbx + 1076]
	lea edi, [rax + 2*rax]
	add rdi, 13
.L9a1e4:
	test ecx, ecx
	je .L9a051
	test dx, dx
	je .L9a051
	mov eax, 4294967293
	cmp cx, 4096
	ja .L9a056
	cmp dx, 4096
	ja .L9a056
	mov esi, edx
	imul esi, ecx
	cmp esi, 8388608
	ja .L9a056
	mov qword ptr [rbx + 24], rdi
	mov qword ptr [rbx + 16], rdi
	cmp rdi, r14
	jae .L9a051
	xor esi, esi
	mov eax, 3
.L9a239:
	cmp esi, 599
	jg .L9a2de
	movzx r8d, byte ptr [r15 + rdi]
	cmp r8d, 44
	je .L9a27e
	cmp r8d, 33
	jne .L9a2d1
	add rdi, 2
	cmp rdi, r14
	ja .L9a2d1
.L9a25f:
	cmp rdi, r14
	jae .L9a2d1
	movzx r9d, byte ptr [r15 + rdi]
	mov r8, rdi
	lea rdi, [rdi + r9 + 1]
	test r9, r9
	jne .L9a25f
	inc r8
	mov rdi, r8
	jmp .L9a2c8
.L9a27e:
	lea r8, [rdi + 10]
	cmp r8, r14
	ja .L9a2d1
	movzx edi, byte ptr [r15 + rdi + 9]
	test dil, dil
	jns .L9a2a1
	and dil, 7
	inc dil
	shlx rdi, rax, rdi
	add r8, rdi
.L9a2a1:
	inc r8
	cmp r8, r14
	jae .L9a2d1
.L9a2a9:
	cmp r8, r14
	jae .L9a2d1
	movzx r9d, byte ptr [r15 + r8]
	mov rdi, r8
	lea r8, [r8 + r9 + 1]
	test r9, r9
	jne .L9a2a9
	inc esi
	inc rdi
	mov dword ptr [rbx + 40], esi
.L9a2c8:
	cmp rdi, r14
	jb .L9a239
.L9a2d1:
	mov eax, 4294967295
	test esi, esi
	je .L9a056
.L9a2de:
	mov eax, ecx
	mov edi, edx
	mov esi, 4
	imul rdi, rax
	vzeroupper
	call qword ptr [rip + calloc_ptr]
	xor ecx, ecx
	test rax, rax
	mov qword ptr [rbx + 1080], rax
	setne cl
	lea eax, [4*rcx - 4]
	jmp .L9a056
	int3
	.size gif_open_9a010, . - gif_open_9a010
.endif

// Decodes a PNG, JPEG or other picture from memory into RGBA pixels.
.ifndef FROM_C_decode_picture_file_9a310
	.section .text.decode_picture_file_9a310,"ax",@progbits
	.globl decode_picture_file_9a310
	.type decode_picture_file_9a310,@function
decode_picture_file_9a310:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 112
	mov rax, rsi
	mov rsi, rdi
	mov dword ptr [r8], 2
	cmp rax, 9
	jb .L9a3f4
	movabs rdi, 727905341920923785
	cmp qword ptr [rsi], rdi
	jne .L9a3fe
	vpxor xmm0, xmm0, xmm0
	mov r12, rdx
	lea rdi, [rbp - 144]
	mov rdx, rax
	mov r15, rcx
	mov qword ptr [rbp - 48], 0
	mov r14, r8
	vmovdqu ymmword ptr [rbp - 144], ymm0
	vmovdqu ymmword ptr [rbp - 80], ymm0
	vmovdqu ymmword ptr [rbp - 112], ymm0
	mov dword ptr [rbp - 136], 1
	mov dword ptr [r8], 4
	vzeroupper
	.byte 0x67,0xe8,0x6c,0x7f,0x0a,0x00
	test eax, eax
	je .L9aa08
	mov eax, dword ptr [rbp - 132]
	mov edi, dword ptr [rbp - 128]
	lea ecx, [rax - 4097]
	lea edx, [rdi - 4097]
	cmp ecx, 4294963200
	setb cl
	cmp edx, 4294963200
	setb dl
	imul edi, eax
	or dl, cl
	cmp edi, 8388609
	setae al
	or al, dl
	cmp al, 1
	jne .L9a4f8
	lea rdi, [rbp - 144]
	.byte 0x67,0xe8,0xa8,0x60,0x0a,0x00
	mov dword ptr [r14], 3
	jmp .L9aa08
.L9a3f4:
	cmp rax, 4
	jb .L9aa08
.L9a3fe:
	cmp byte ptr [rsi], -1
	jne .L9aa08
	cmp byte ptr [rsi + 1], -40
	jne .L9aa08
	mov dword ptr [rbp - 144], 0
	cmp rax, 2147483647
	jae .L9a560
	lea r9, [rbp - 144]
	mov rdi, rsi
	mov rbx, r8
	mov esi, eax
	mov r15, rdx
	mov r14, rcx
	mov r8, r9
	.byte 0x67,0xe8,0xeb,0x48,0x06,0x00
	mov edx, dword ptr [rbp - 144]
	xor esi, esi
	mov ecx, 5
	cmp edx, -3
	setne sil
	add esi, 3
	cmp edx, -2
	cmovne ecx, esi
	mov dword ptr [rbx], ecx
	test rax, rax
	je .L9aa08
	movsxd rsi, dword ptr [r15]
	mov rcx, rbx
	mov edx, 3
	cmp rsi, 4096
	jg .L9a9fd
	movsxd r14, dword ptr [r14]
	cmp r14, 4096
	jg .L9a9fd
	imul r14, rsi
	mov r15, rax
	lea rdi, [4*r14]
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L9a9f2
	mov rdi, r15
	test r14, r14
	je .L9a4e1
	xor ecx, ecx
	mov rdx, rdi
.L9a4c0:
	movzx esi, byte ptr [rdx + 2]
	mov byte ptr [rax + 4*rcx + 2], sil
	movzx esi, word ptr [rdx]
	add rdx, 3
	mov word ptr [rax + 4*rcx], si
	mov byte ptr [rax + 4*rcx + 3], -1
	inc rcx
	cmp r14, rcx
	jne .L9a4c0
.L9a4e1:
	mov r14, rax
	call qword ptr [rip + free_ptr]
	mov rax, r14
	mov dword ptr [rbx], 0
	jmp .L9aa0a
.L9a4f8:
	shl edi, 2
	mov dword ptr [rbp - 124], 3
	call qword ptr [rip + malloc_ptr]
	lea rdi, [rbp - 144]
	test rax, rax
	je .L9a56c
	xor esi, esi
	mov rdx, rax
	xor ecx, ecx
	xor r8d, r8d
	mov rbx, rax
	.byte 0x67,0xe8,0xf9,0x7e,0x0a,0x00
	test eax, eax
	je .L9a57e
	mov eax, dword ptr [rbp - 132]
	mov rdx, r14
	mov dword ptr [r12], eax
	movsxd rax, dword ptr [rbp - 128]
	mov dword ptr [r15], eax
	movsxd rcx, dword ptr [r12]
	imul rcx, rax
	mov rax, rbx
	test rcx, rcx
	je .L9aa7d
	cmp rcx, 8
	jae .L9a586
	xor esi, esi
	jmp .L9aa1a
.L9a560:
	mov dword ptr [r8], 4
	jmp .L9aa08
.L9a56c:
	.byte 0x67,0xe8,0x1e,0x5f,0x0a,0x00
	mov dword ptr [r14], 6
	jmp .L9aa08
.L9a57e:
	mov rdi, rbx
	jmp .L9aa02
.L9a586:
	cmp rcx, 16
	jae .L9a72c
	xor esi, esi
.L9a592:
	vmovd xmm0, dword ptr [rip + block_ab7310]
	vmovd xmm1, dword ptr [rip + block_ab8530]
	vmovd xmm2, dword ptr [rip + block_ab6bc0]
	vmovd xmm3, dword ptr [rip + block_ab58d0]
	vmovdqa xmm4, xmmword ptr [rip + pictures_block_ab8540]
	vmovdqa xmm5, xmmword ptr [rip + pictures_block_ab6590]
	mov rdi, rsi
	mov rsi, rcx
	and rsi, -8
.L9a5cc:
	vmovdqu xmm7, xmmword ptr [rax + 4*rdi]
	vmovdqu xmm8, xmmword ptr [rax + 4*rdi + 16]
	vpshufb xmm6, xmm8, xmm0
	vpshufb xmm9, xmm7, xmm0
	vpshufb xmm10, xmm7, xmm1
	vpshufb xmm11, xmm7, xmm3
	vpshufb xmm7, xmm7, xmm2
	vpunpckldq xmm9, xmm9, xmm6
	vpshufb xmm6, xmm8, xmm1
	vpunpckldq xmm10, xmm10, xmm6
	vpshufb xmm6, xmm8, xmm2
	vpshufb xmm8, xmm8, xmm3
	vpmovzxbw xmm9, xmm9
	vpunpckldq xmm8, xmm11, xmm8
	vpunpckldq xmm6, xmm7, xmm6
	vpmovzxbw xmm8, xmm8
	vpmovzxbw xmm6, xmm6
	vpmullw xmm9, xmm8, xmm9
	vpmullw xmm6, xmm8, xmm6
	vpaddw xmm9, xmm9, xmm4
	vpaddw xmm6, xmm6, xmm4
	vpmulhuw xmm9, xmm9, xmm5
	vpmulhuw xmm6, xmm6, xmm5
	vpsrlw xmm9, xmm9, 7
	vpsrlw xmm6, xmm6, 7
	vpextrb byte ptr [rax + 4*rdi], xmm9, 0
	vpextrb byte ptr [rax + 4*rdi + 4], xmm9, 2
	vpextrb byte ptr [rax + 4*rdi + 8], xmm9, 4
	vpextrb byte ptr [rax + 4*rdi + 12], xmm9, 6
	vpextrb byte ptr [rax + 4*rdi + 16], xmm9, 8
	vpextrb byte ptr [rax + 4*rdi + 20], xmm9, 10
	vpextrb byte ptr [rax + 4*rdi + 24], xmm9, 12
	vpextrb byte ptr [rax + 4*rdi + 28], xmm9, 14
	vpmovzxbw xmm9, xmm10
	vpmullw xmm9, xmm8, xmm9
	vpaddw xmm9, xmm9, xmm4
	vpmulhuw xmm9, xmm9, xmm5
	vpsrlw xmm9, xmm9, 7
	vpextrb byte ptr [rax + 4*rdi + 1], xmm9, 0
	vpextrb byte ptr [rax + 4*rdi + 5], xmm9, 2
	vpextrb byte ptr [rax + 4*rdi + 9], xmm9, 4
	vpextrb byte ptr [rax + 4*rdi + 13], xmm9, 6
	vpextrb byte ptr [rax + 4*rdi + 17], xmm9, 8
	vpextrb byte ptr [rax + 4*rdi + 21], xmm9, 10
	vpextrb byte ptr [rax + 4*rdi + 25], xmm9, 12
	vpextrb byte ptr [rax + 4*rdi + 29], xmm9, 14
	vpextrb byte ptr [rax + 4*rdi + 2], xmm6, 0
	vpextrb byte ptr [rax + 4*rdi + 6], xmm6, 2
	vpextrb byte ptr [rax + 4*rdi + 10], xmm6, 4
	vpextrb byte ptr [rax + 4*rdi + 14], xmm6, 6
	vpextrb byte ptr [rax + 4*rdi + 18], xmm6, 8
	vpextrb byte ptr [rax + 4*rdi + 22], xmm6, 10
	vpextrb byte ptr [rax + 4*rdi + 26], xmm6, 12
	vpextrb byte ptr [rax + 4*rdi + 30], xmm6, 14
	add rdi, 8
	cmp rsi, rdi
	jne .L9a5cc
	jmp .L9aa78
.L9a72c:
	vmovdqa ymm0, ymmword ptr [rip + pictures_block_ae9340]
	vmovdqa xmm1, xmmword ptr [rip + block_ab6580]
	vmovdqa ymm2, ymmword ptr [rip + pictures_block_ae9fe0]
	vmovdqa ymm3, ymmword ptr [rip + pictures_block_ae8da0]
	vmovdqa ymm4, ymmword ptr [rip + pictures_block_ae7f00]
	vmovdqa ymm5, ymmword ptr [rip + pictures_block_aec820]
	vmovdqa ymm6, ymmword ptr [rip + pictures_block_aeb400]
	mov rsi, rcx
	xor edi, edi
	and rsi, -16
.L9a76d:
	vmovdqu ymm7, ymmword ptr [rax + 4*rdi]
	vmovdqu ymm10, ymmword ptr [rax + 4*rdi + 32]
	vpshufb ymm8, ymm7, ymm0
	vextracti128 xmm9, ymm8, 1
	vpunpckldq xmm8, xmm8, xmm9
	vpshufb ymm9, ymm10, ymm0
	vpermd ymm9, ymm1, ymm9
	vpblendd xmm11, xmm8, xmm9, 12
	vpshufb ymm8, ymm7, ymm2
	vextracti128 xmm9, ymm8, 1
	vpunpckldq xmm8, xmm8, xmm9
	vpshufb ymm9, ymm10, ymm2
	vpermd ymm9, ymm1, ymm9
	vpblendd xmm8, xmm8, xmm9, 12
	vpshufb ymm9, ymm7, ymm3
	vpshufb ymm7, ymm7, ymm4
	vextracti128 xmm12, ymm9, 1
	vpmovzxbw ymm8, xmm8
	vpunpckldq xmm9, xmm9, xmm12
	vextracti128 xmm12, ymm7, 1
	vpunpckldq xmm7, xmm7, xmm12
	vpshufb ymm12, ymm10, ymm3
	vpshufb ymm10, ymm10, ymm4
	vpermd ymm10, ymm1, ymm10
	vpblendd xmm7, xmm7, xmm10, 12
	vpmovzxbw ymm10, xmm11
	vpermd ymm11, ymm1, ymm12
	vpmovzxbw ymm7, xmm7
	vpblendd xmm9, xmm9, xmm11, 12
	vpmullw ymm10, ymm10, ymm7
	vpmullw ymm8, ymm8, ymm7
	vpaddw ymm10, ymm10, ymm5
	vpaddw ymm8, ymm8, ymm5
	vpmulhuw ymm10, ymm10, ymm6
	vpmulhuw ymm8, ymm8, ymm6
	vpsrlw ymm10, ymm10, 7
	vpsrlw ymm8, ymm8, 7
	vextracti128 xmm12, ymm10, 1
	vpextrb byte ptr [rax + 4*rdi], xmm10, 0
	vpextrb byte ptr [rax + 4*rdi + 4], xmm10, 2
	vpextrb byte ptr [rax + 4*rdi + 8], xmm10, 4
	vpextrb byte ptr [rax + 4*rdi + 12], xmm10, 6
	vpextrb byte ptr [rax + 4*rdi + 16], xmm10, 8
	vpextrb byte ptr [rax + 4*rdi + 20], xmm10, 10
	vpextrb byte ptr [rax + 4*rdi + 24], xmm10, 12
	vpextrb byte ptr [rax + 4*rdi + 28], xmm10, 14
	vextracti128 xmm10, ymm8, 1
	vpextrb byte ptr [rax + 4*rdi + 32], xmm12, 0
	vpextrb byte ptr [rax + 4*rdi + 36], xmm12, 2
	vpextrb byte ptr [rax + 4*rdi + 40], xmm12, 4
	vpextrb byte ptr [rax + 4*rdi + 44], xmm12, 6
	vpextrb byte ptr [rax + 4*rdi + 48], xmm12, 8
	vpextrb byte ptr [rax + 4*rdi + 52], xmm12, 10
	vpextrb byte ptr [rax + 4*rdi + 56], xmm12, 12
	vpextrb byte ptr [rax + 4*rdi + 60], xmm12, 14
	vpextrb byte ptr [rax + 4*rdi + 1], xmm8, 0
	vpextrb byte ptr [rax + 4*rdi + 5], xmm8, 2
	vpextrb byte ptr [rax + 4*rdi + 9], xmm8, 4
	vpextrb byte ptr [rax + 4*rdi + 13], xmm8, 6
	vpextrb byte ptr [rax + 4*rdi + 17], xmm8, 8
	vpextrb byte ptr [rax + 4*rdi + 21], xmm8, 10
	vpextrb byte ptr [rax + 4*rdi + 25], xmm8, 12
	vpextrb byte ptr [rax + 4*rdi + 29], xmm8, 14
	vpmovzxbw ymm8, xmm9
	vpextrb byte ptr [rax + 4*rdi + 33], xmm10, 0
	vpextrb byte ptr [rax + 4*rdi + 37], xmm10, 2
	vpextrb byte ptr [rax + 4*rdi + 41], xmm10, 4
	vpextrb byte ptr [rax + 4*rdi + 45], xmm10, 6
	vpextrb byte ptr [rax + 4*rdi + 49], xmm10, 8
	vpextrb byte ptr [rax + 4*rdi + 53], xmm10, 10
	vpextrb byte ptr [rax + 4*rdi + 57], xmm10, 12
	vpextrb byte ptr [rax + 4*rdi + 61], xmm10, 14
	vpmullw ymm7, ymm8, ymm7
	vpaddw ymm7, ymm7, ymm5
	vpmulhuw ymm7, ymm7, ymm6
	vpsrlw ymm7, ymm7, 7
	vextracti128 xmm8, ymm7, 1
	vpextrb byte ptr [rax + 4*rdi + 2], xmm7, 0
	vpextrb byte ptr [rax + 4*rdi + 6], xmm7, 2
	vpextrb byte ptr [rax + 4*rdi + 10], xmm7, 4
	vpextrb byte ptr [rax + 4*rdi + 14], xmm7, 6
	vpextrb byte ptr [rax + 4*rdi + 18], xmm7, 8
	vpextrb byte ptr [rax + 4*rdi + 22], xmm7, 10
	vpextrb byte ptr [rax + 4*rdi + 26], xmm7, 12
	vpextrb byte ptr [rax + 4*rdi + 30], xmm7, 14
	vpextrb byte ptr [rax + 4*rdi + 34], xmm8, 0
	vpextrb byte ptr [rax + 4*rdi + 38], xmm8, 2
	vpextrb byte ptr [rax + 4*rdi + 42], xmm8, 4
	vpextrb byte ptr [rax + 4*rdi + 46], xmm8, 6
	vpextrb byte ptr [rax + 4*rdi + 50], xmm8, 8
	vpextrb byte ptr [rax + 4*rdi + 54], xmm8, 10
	vpextrb byte ptr [rax + 4*rdi + 58], xmm8, 12
	vpextrb byte ptr [rax + 4*rdi + 62], xmm8, 14
	add rdi, 16
	cmp rsi, rdi
	jne .L9a76d
	cmp rcx, rsi
	je .L9aa7d
	test cl, 8
	je .L9aa1a
	jmp .L9a592
.L9a9f2:
	mov edx, 6
	mov rcx, rbx
	mov rax, r15
.L9a9fd:
	mov rdi, rax
	mov dword ptr [rcx], edx
.L9aa02:
	call qword ptr [rip + free_ptr]
.L9aa08:
	xor eax, eax
.L9aa0a:
	add rsp, 112
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L9aa1a:
	movzx edi, byte ptr [rax + 4*rsi]
	movzx r8d, byte ptr [rax + 4*rsi + 3]
	imul edi, r8d
	add edi, 127
	movzx edi, di
	imul edi, edi, 32897
	shr edi, 23
	mov byte ptr [rax + 4*rsi], dil
	movzx edi, byte ptr [rax + 4*rsi + 1]
	imul edi, r8d
	add edi, 127
	movzx edi, di
	imul edi, edi, 32897
	shr edi, 23
	mov byte ptr [rax + 4*rsi + 1], dil
	movzx edi, byte ptr [rax + 4*rsi + 2]
	imul edi, r8d
	add edi, 127
	movzx edi, di
	imul edi, edi, 32897
	shr edi, 23
	mov byte ptr [rax + 4*rsi + 2], dil
	inc rsi
.L9aa78:
	cmp rcx, rsi
	jne .L9aa1a
.L9aa7d:
	mov dword ptr [rdx], 0
	jmp .L9aa0a
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size decode_picture_file_9a310, . - decode_picture_file_9a310
.endif

// Loads, decodes and resizes a header picture for a given size.
.ifndef FROM_C_load_header_picture_9aa90
	.section .text.load_header_picture_9aa90,"ax",@progbits
	.globl load_header_picture_9aa90
	.type load_header_picture_9aa90,@function
load_header_picture_9aa90:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov eax, edi
	mov r14d, ecx
	lea rcx, [rip + header_picture_table_v1003]
	mov r15d, edx
	mov ebx, esi
	mov qword ptr [rbp - 64], rdi
	imul rax, rax, 104
	lea r13, [rcx + rax]
	cmp dword ptr [rax + rcx], edx
	jne .L9aad2
	cmp dword ptr [r13 + 4], r14d
	jne .L9aad2
	mov eax, dword ptr [r13 + 8]
	jmp .L9ab58
.L9aad2:
	mov r12, rbx
	mov ebx, r15d
	mov r15d, r14d
	mov rdi, qword ptr [r13 + 16]
	mov r14, qword ptr [rip + free_ptr]
	call r14
	mov rdi, qword ptr [r13 + 24]
	call r14
	mov rdi, qword ptr [r13 + 32]
	call r14
	mov rdi, qword ptr [r13 + 40]
	call r14
	mov rdi, qword ptr [r13 + 48]
	call r14
	mov rdi, qword ptr [r13 + 56]
	call r14
	mov rdi, qword ptr [r13 + 64]
	call r14
	mov rdi, qword ptr [r13 + 72]
	call r14
	mov rdi, qword ptr [r13 + 80]
	call r14
	mov rdi, qword ptr [r13 + 88]
	call r14
	mov rdi, qword ptr [r13 + 96]
	call r14
	vxorps xmm0, xmm0, xmm0
	mov r14d, r15d
	mov r15d, ebx
	mov rbx, r12
	xor eax, eax
	vmovups ymmword ptr [r13 + 72], ymm0
	vmovups ymmword ptr [r13 + 40], ymm0
	vmovups ymmword ptr [r13 + 8], ymm0
	mov dword ptr [r13], r15d
	mov dword ptr [r13 + 4], r14d
.L9ab58:
	bt eax, ebx
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 44], 0
	jae .L9ab78
	movsxd rax, ebx
	mov r12, qword ptr [r13 + 8*rax + 16]
	jmp .L9aeaf
.L9ab78:
	mov ecx, 1
	shlx ecx, ecx, ebx
	or eax, ecx
	mov dword ptr [r13 + 8], eax
	lea rax, [rip + text_a796d4]
	cmp ebx, 10
	ja .L9ae67
	mov rcx, qword ptr [rbp - 64]
	lea rdx, [rip + pictures_data_b48720]
	lea ecx, [rcx + 2*rbx]
	mov edx, dword ptr [rdx + 4*rcx]
	xor ecx, ecx
	cmp edx, 380409812
	jg .L9abfb
	cmp edx, 2766105561
	jle .L9ac3f
	cmp edx, 3352816223
	jg .L9acb7
	cmp edx, 2766105562
	je .L9adae
	cmp edx, 3059778480
	je .L9ad8a
	cmp edx, 3250804104
	jne .L9ae69
	lea rcx, [rip + pictures_data_a37be0]
	jmp .L9add0
.L9abfb:
	cmp edx, 1113963714
	jle .L9ac7b
	cmp edx, 1845342795
	jg .L9ace7
	cmp edx, 1113963715
	je .L9adb7
	cmp edx, 1670632338
	je .L9ad93
	cmp edx, 1765186826
	jne .L9ae69
	lea rcx, [rip + pictures_data_a379c0]
	jmp .L9add0
.L9ac3f:
	cmp edx, 2451536631
	jle .L9ad17
	cmp edx, 2451536632
	je .L9ad66
	cmp edx, 2589126295
	je .L9ad54
	cmp edx, 2595882314
	jne .L9ae69
	lea rcx, [rip + pictures_data_a37a00]
	jmp .L9add0
.L9ac7b:
	cmp edx, 491988097
	jle .L9ad37
	cmp edx, 491988098
	je .L9ad6f
	cmp edx, 532917008
	je .L9ad5d
	cmp edx, 786029424
	jne .L9ae69
	lea rcx, [rip + pictures_data_a37c00]
	jmp .L9add0
.L9acb7:
	cmp edx, 3352816224
	je .L9adc0
	cmp edx, 4209908384
	je .L9ad9c
	cmp edx, 4266547954
	jne .L9ae69
	lea rcx, [rip + pictures_data_a37c20]
	jmp .L9add0
.L9ace7:
	cmp edx, 1845342796
	je .L9adc9
	cmp edx, 1899520217
	je .L9ada5
	cmp edx, 1990948456
	jne .L9ae69
	lea rcx, [rip + pictures_data_a37980]
	jmp .L9add0
.L9ad17:
	cmp edx, 2198311206
	je .L9ad78
	cmp edx, 2252292658
	jne .L9ae69
	lea rcx, [rip + pictures_data_a37ba0]
	jmp .L9add0
.L9ad37:
	cmp edx, 380409813
	je .L9ad81
	cmp edx, 418753338
	jne .L9ae69
	lea rcx, [rip + pictures_data_a379a0]
	jmp .L9add0
.L9ad54:
	lea rcx, [rip + pictures_data_a37b20]
	jmp .L9add0
.L9ad5d:
	lea rcx, [rip + pictures_data_a37ae0]
	jmp .L9add0
.L9ad66:
	lea rcx, [rip + pictures_data_a37aa0]
	jmp .L9add0
.L9ad6f:
	lea rcx, [rip + pictures_data_a37bc0]
	jmp .L9add0
.L9ad78:
	lea rcx, [rip + pictures_data_a37b40]
	jmp .L9add0
.L9ad81:
	lea rcx, [rip + pictures_data_a37a40]
	jmp .L9add0
.L9ad8a:
	lea rcx, [rip + pictures_data_a37b80]
	jmp .L9add0
.L9ad93:
	lea rcx, [rip + pictures_data_a37a80]
	jmp .L9add0
.L9ad9c:
	lea rcx, [rip + pictures_data_a37a20]
	jmp .L9add0
.L9ada5:
	lea rcx, [rip + pictures_data_a37b00]
	jmp .L9add0
.L9adae:
	lea rcx, [rip + pictures_data_a37ac0]
	jmp .L9add0
.L9adb7:
	lea rcx, [rip + pictures_data_a37a60]
	jmp .L9add0
.L9adc0:
	lea rcx, [rip + pictures_data_a379e0]
	jmp .L9add0
.L9adc9:
	lea rcx, [rip + pictures_data_a37b60]
.L9add0:
	mov rdi, qword ptr [rcx + 16]
	mov rsi, qword ptr [rcx + 24]
	sub rsi, rdi
	je .L9ae67
	mov rcx, qword ptr [rcx + 8]
	test rcx, rcx
	je .L9ae67
	mov qword ptr [rbp - 64], rcx
	lea rdx, [rbp - 48]
	lea rcx, [rbp - 44]
	lea r8, [rbp - 68]
	vzeroupper
	call decode_picture_file_9a310
	test rax, rax
	je .L9aec4
	mov qword ptr [rbp - 56], rax
	movsxd rax, r15d
	movsxd rdi, r14d
	imul rdi, rax
	shl rdi, 2
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L9ae5e
	mov esi, dword ptr [rbp - 48]
	mov edx, dword ptr [rbp - 44]
	mov r12, rax
	sub rsp, 8
	mov rdi, qword ptr [rbp - 56]
	mov rcx, rax
	mov r8d, r15d
	mov r9d, r14d
	push 0
	push 0
	push 1
	call resize_picture_9aee0
	add rsp, 32
	test eax, eax
	jne .L9ae61
	mov rdi, r12
	call qword ptr [rip + free_ptr]
.L9ae5e:
	xor r12d, r12d
.L9ae61:
	mov rax, qword ptr [rbp - 56]
	jmp .L9aec7
.L9ae67:
	xor ecx, ecx
.L9ae69:
	xor edx, edx
	xor r12d, r12d
	mov rsi, rax
.L9ae71:
	test r12, r12
	lea rax, [rip + aRefused]
	lea r10, [rip + byte_a816a4]
	cmove r10, rax
	sub rsp, 8
	lea rdi, [rip + aHdrpicSDxDDxDS]
	mov r8d, r15d
	mov r9d, r14d
	xor eax, eax
	push r10
	vzeroupper
	call log_printf_7eef0
	add rsp, 16
	movsxd rax, ebx
	mov qword ptr [r13 + 8*rax + 16], r12
.L9aeaf:
	mov rax, r12
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L9aec4:
	xor r12d, r12d
.L9aec7:
	mov rdi, rax
	call qword ptr [rip + free_ptr]
	mov edx, dword ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 64]
	jmp .L9ae71
	int3
	int3
	int3
	int3
	.size load_header_picture_9aa90, . - load_header_picture_9aa90
.endif

// Resamples an image to a new size with filter weights.
.ifndef FROM_C_resize_picture_9aee0
	.section .text.resize_picture_9aee0,"ax",@progbits
	.globl resize_picture_9aee0
	.type resize_picture_9aee0,@function
resize_picture_9aee0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 456
	movsxd r15, r9d
	movsxd r14, r8d
	mov r13d, esi
	mov qword ptr [rbp - 264], rdi
	mov ebx, edx
	mov rdi, rcx
	xor esi, esi
	mov r12d, r8d
	mov qword ptr [rbp - 176], r9
	mov qword ptr [rbp - 56], rcx
	mov rax, r15
	imul rax, r14
	lea rdx, [4*rax]
	mov qword ptr [rbp - 392], rax
	call qword ptr [rip + memset_ptr]
	vmovd xmm0, r13d
	mov eax, dword ptr [rbp + 16]
	mov ecx, r13d
	mov dword ptr [rbp - 160], ebx
	mov qword ptr [rbp - 232], r14
	mov qword ptr [rbp - 80], r12
	vpinsrd xmm0, xmm0, ebx, 1
	vcvtdq2pd xmm1, xmm0
	vmovd xmm0, r14d
	vpinsrd xmm3, xmm0, r15d, 1
	vshufpd xmm5, xmm1, xmm1, 1
	vpxor xmm0, xmm0, xmm0
	vcvtdq2pd xmm6, xmm3
	vdivpd xmm2, xmm6, xmm1
	vshufpd xmm4, xmm2, xmm2, 1
	test eax, eax
	je .L9afc3
	mov r13, qword ptr [rbp - 176]
	vpxor xmm3, xmm3, xmm3
	mov r14d, r12d
	mov r15d, r13d
	cmp eax, 2
	jne .L9b00d
	vmaxsd xmm2, xmm2, xmm4
	mov rax, qword ptr [rbp - 80]
	mov r15d, r13d
	vmovddup xmm2, xmm2
	vdivpd xmm2, xmm6, xmm2
	mov r14d, eax
	vsubpd xmm1, xmm1, xmm2
	vmulpd xmm0, xmm1, xmmword ptr [rip + block_ab6740]
	vshufpd xmm5, xmm2, xmm2, 1
	vmovapd xmm1, xmm2
	jmp .L9b00d
.L9afc3:
	vminsd xmm2, xmm2, xmm4
	vmovddup xmm2, xmm2
	.byte 0xc4,0xe2,0xf1,0xa8,0x15,0x6c,0xb7,0xa1,0x00
	vcvttpd2dq xmm6, xmm2
	vpbroadcastd xmm2, dword ptr [rip + int_aedf08]
	vpcmpgtd xmm4, xmm2, xmm6
	vpminsd xmm6, xmm3, xmm6
	vblendvps xmm4, xmm6, xmm2, xmm4
	vpsubd xmm2, xmm3, xmm4
	vmovd r14d, xmm4
	vpextrd r15d, xmm4, 1
	vpsrld xmm3, xmm2, 31
	vpaddd xmm2, xmm2, xmm3
	vpsrad xmm3, xmm2, 1
.L9b00d:
	vxorpd xmm2, xmm2, xmm2
	lea rdi, [rbp - 384]
	mov esi, r14d
	mov edx, ecx
	vmovdqa xmmword ptr [rbp - 224], xmm0
	vmovapd xmmword ptr [rbp - 144], xmm5
	vmovdqa xmmword ptr [rbp - 208], xmm3
	mov qword ptr [rbp - 360], 0
	mov ebx, ecx
	vmovupd xmmword ptr [rbp - 376], xmm2
	vxorpd xmm2, xmm2, xmm2
	vmovupd ymmword ptr [rbp - 464], ymm2
	vzeroupper
	call build_resize_filter_9cb00
	test eax, eax
	je .L9b51d
	vpermilpd xmm0, xmmword ptr [rbp - 224], 1
	vmovaps xmm1, xmmword ptr [rbp - 144]
	mov edx, dword ptr [rbp - 160]
	lea rdi, [rbp - 464]
	mov esi, r15d
	call build_resize_filter_9cb00
	test eax, eax
	je .L9b51d
	movsxd rdi, ebx
	mov qword ptr [rbp - 88], rdi
	shl rdi, 4
	call qword ptr [rip + malloc_ptr]
	mov r13, rax
	test rax, rax
	setne al
	mov qword ptr [rbp - 168], rax
	je .L9b52b
	test r15d, r15d
	jle .L9b52b
	mov eax, dword ptr [rbp - 380]
	vmovdqa xmm0, xmmword ptr [rbp - 208]
	mov edx, r14d
	mov r14d, dword ptr [rbp - 384]
	shl qword ptr [rbp - 88], 2
	mov qword ptr [rbp - 48], 0
	mov dword ptr [rbp - 248], edx
	lea ecx, [4*rax]
	movsxd r8, r14d
	movsxd rsi, ecx
	mov dword ptr [rbp - 64], ecx
	mov ecx, dword ptr [rbp - 376]
	shl r8, 2
	mov qword ptr [rbp - 144], r8
	lea rbx, [r13 + 4*rsi]
	mov qword ptr [rbp - 320], rsi
	lea edi, [4*rcx + 4]
	sub ecx, eax
	inc ecx
	mov dword ptr [rbp - 60], edi
	movsxd rax, ecx
	vpextrd ecx, xmm0, 1
	shl rax, 4
	mov qword ptr [rbp - 240], rax
	mov eax, r15d
	movsxd r15, edi
	vmovd edi, xmm0
	movsxd rcx, ecx
	mov qword ptr [rbp - 312], rax
	mov qword ptr [rbp - 288], rcx
	mov ecx, dword ptr [rbp - 464]
	mov qword ptr [rbp - 112], r15
	sub r15, rsi
	movsxd rax, edi
	mov rdi, qword ptr [rbp - 440]
	mov qword ptr [rbp - 208], r15
	and r15, -32
	mov qword ptr [rbp - 304], rax
	mov eax, edx
	mov qword ptr [rbp - 184], r15
	mov qword ptr [rbp - 224], rax
	mov rax, qword ptr [rbp - 264]
	movsxd r8, ecx
	mov qword ptr [rbp - 160], rcx
	mov rcx, qword ptr [rbp - 360]
	mov qword ptr [rbp - 128], rdi
	mov rdi, qword ptr [rbp - 448]
	mov qword ptr [rbp - 296], r8
	lea rax, [rsi + rax + 24]
	mov qword ptr [rbp - 96], rcx
	lea rcx, [r15 + rsi]
	mov qword ptr [rbp - 72], rax
	mov qword ptr [rbp - 256], rdi
	mov rdi, qword ptr [rbp - 368]
	mov qword ptr [rbp - 352], rcx
	mov qword ptr [rbp - 120], rdi
	jmp .L9b208
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L9b1f0:
	mov rcx, qword ptr [rbp - 48]
	inc rcx
	mov qword ptr [rbp - 48], rcx
	cmp rcx, qword ptr [rbp - 312]
	jae .L9c56e
.L9b208:
	mov rdx, qword ptr [rbp - 240]
	mov rdi, rbx
	xor esi, esi
	vzeroupper
	call qword ptr [rip + memset_ptr]
	cmp dword ptr [rbp - 160], 0
	mov r8, qword ptr [rbp - 128]
	mov r9, qword ptr [rbp - 112]
	vxorpd xmm6, xmm6, xmm6
	jle .L9b3c0
	mov rax, qword ptr [rbp - 48]
	imul rax, qword ptr [rbp - 296]
	xor ecx, ecx
	jmp .L9b260
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9b250:
	inc rcx
	cmp rcx, qword ptr [rbp - 160]
	je .L9b3c0
.L9b260:
	lea rdx, [rax + rcx]
	vmovss xmm0, dword ptr [r8 + 4*rdx]
	vucomiss xmm0, xmm6
	jbe .L9b250
	mov esi, dword ptr [rbp - 60]
	cmp dword ptr [rbp - 64], esi
	jge .L9b250
	mov rsi, qword ptr [rbp - 256]
	movsxd rsi, dword ptr [rsi + 4*rdx]
	imul rsi, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 264]
	cmp qword ptr [rbp - 208], 32
	lea rdx, [rdx + rsi]
	jae .L9b2b0
	xor esi, esi
	jmp .L9b346
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9b2b0:
	add rsi, qword ptr [rbp - 72]
	vbroadcastss ymm1, xmm0
	xor edi, edi
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L9b2c0:
	vpmovzxbd ymm2, qword ptr [rsi + rdi - 24]
	vpmovzxbd ymm3, qword ptr [rsi + rdi - 16]
	vpmovzxbd ymm4, qword ptr [rsi + rdi - 8]
	vpmovzxbd ymm5, qword ptr [rsi + rdi]
	vcvtdq2ps ymm2, ymm2
	vcvtdq2ps ymm3, ymm3
	vcvtdq2ps ymm4, ymm4
	vcvtdq2ps ymm5, ymm5
	vfmadd213ps ymm2, ymm1, ymmword ptr [rbx + 4*rdi]
	vfmadd213ps ymm3, ymm1, ymmword ptr [rbx + 4*rdi + 32]
	vfmadd213ps ymm4, ymm1, ymmword ptr [rbx + 4*rdi + 64]
	vfmadd213ps ymm5, ymm1, ymmword ptr [rbx + 4*rdi + 96]
	vmovups ymmword ptr [rbx + 4*rdi], ymm2
	vmovups ymmword ptr [rbx + 4*rdi + 32], ymm3
	vmovups ymmword ptr [rbx + 4*rdi + 64], ymm4
	vmovups ymmword ptr [rbx + 4*rdi + 96], ymm5
	add rdi, 32
	cmp r15, rdi
	jne .L9b2c0
	cmp qword ptr [rbp - 208], r15
	je .L9b250
	test byte ptr [rbp - 208], 28
	mov rdi, qword ptr [rbp - 352]
	mov rsi, r15
	je .L9b390
.L9b346:
	add rsi, qword ptr [rbp - 320]
	vbroadcastss xmm0, xmm0
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9b360:
	vpmovzxbd xmm1, dword ptr [rdx + rsi]
	vcvtdq2ps xmm1, xmm1
	vfmadd213ps xmm1, xmm0, xmmword ptr [r13 + 4*rsi]
	vmovups xmmword ptr [r13 + 4*rsi], xmm1
	add rsi, 4
	cmp r9, rsi
	jne .L9b360
	jmp .L9b250
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9b390:
	movzx esi, byte ptr [rdx + rdi]
	vcvtsi2ss xmm1, xmm15, esi
	vfmadd213ss xmm1, xmm0, dword ptr [r13 + 4*rdi]
	vmovss dword ptr [r13 + 4*rdi], xmm1
	inc rdi
	cmp r9, rdi
	jne .L9b390
	jmp .L9b250
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9b3c0:
	vmovss xmm2, dword ptr [rip + int_aedd28]
	cmp dword ptr [rbp - 248], 0
	mov rdx, qword ptr [rbp - 96]
	mov rsi, qword ptr [rbp - 120]
	jle .L9b1f0
	mov rax, qword ptr [rbp - 288]
	mov rcx, qword ptr [rbp - 48]
	add rax, rcx
	imul rax, qword ptr [rbp - 232]
	mov rcx, qword ptr [rbp - 56]
	add rax, qword ptr [rbp - 304]
	lea r12, [rcx + 4*rax]
	mov rcx, rdx
	mov rdx, rsi
	xor esi, esi
	jmp .L9b44c
	.byte 0x0f,0x1f,0x40,0x00
.L9b410:
	lea rdi, [4*rsi]
	mov byte ptr [r12 + 4*rsi + 3], 0
	mov r8d, edi
	xor edi, edi
	mov word ptr [r12 + r8], 0
.L9b42a:
	mov rax, qword ptr [rbp - 144]
	inc rsi
	mov byte ptr [r12 + r8 + 2], dil
	add rdx, rax
	add rcx, rax
	cmp rsi, qword ptr [rbp - 224]
	je .L9b1f0
.L9b44c:
	test r14d, r14d
	jle .L9b410
	vpxor xmm0, xmm0, xmm0
	xor edi, edi
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9b460:
	movsxd rax, dword ptr [rdx + 4*rdi]
	vbroadcastss xmm1, dword ptr [rcx + 4*rdi]
	inc rdi
	shl rax, 4
	vfmadd231ps xmm0, xmm1, xmmword ptr [r13 + rax]
	cmp r14, rdi
	jne .L9b460
	vshufps xmm1, xmm0, xmm0, 255
	mov eax, 255
	mov r15d, 0
	vaddss xmm1, xmm1, xmm2
	vcvttss2si edi, xmm1
	vaddss xmm1, xmm0, xmm2
	mov r8d, edi
	sar r8d, 31
	andn edi, r8d, edi
	lea r8, [4*rsi]
	cmp edi, 255
	mov r8d, r8d
	cmovge edi, eax
	vcvttss2si eax, xmm1
	vmovshdup xmm1, xmm0
	vshufpd xmm0, xmm0, xmm0, 1
	vaddss xmm1, xmm1, xmm2
	vaddss xmm0, xmm0, xmm2
	mov byte ptr [r12 + 4*rsi + 3], dil
	cmp edi, eax
	mov r9d, eax
	vcvttss2si r10d, xmm1
	cmovl r9d, edi
	test eax, eax
	vcvttss2si r11d, xmm0
	cmovs r9d, r15d
	mov byte ptr [r12 + r8], r9b
	cmp edi, r10d
	mov eax, r10d
	cmovl eax, edi
	test r10d, r10d
	cmovs eax, r15d
	cmp edi, r11d
	cmovge edi, r11d
	test r11d, r11d
	mov byte ptr [r12 + r8 + 1], al
	cmovs edi, r15d
	mov r15, qword ptr [rbp - 184]
	jmp .L9b42a
.L9b51d:
	mov qword ptr [rbp - 168], 0
	xor r13d, r13d
.L9b52b:
	mov rax, qword ptr [rbp - 440]
	mov r14, qword ptr [rbp - 368]
	mov r15, qword ptr [rbp - 360]
	mov r12, qword ptr [rbp - 448]
	mov qword ptr [rbp - 128], rax
.L9b54b:
	mov rbx, qword ptr [rip + free_ptr]
	mov rdi, r13
	vzeroupper
	call rbx
	mov rdi, r14
	call rbx
	mov rdi, r15
	call rbx
	mov rdi, r12
	call rbx
	mov rdi, qword ptr [rbp - 128]
	call rbx
	xor eax, eax
	cmp byte ptr [rbp - 168], 0
	je .L9cade
	cmp dword ptr [rbp + 24], 0
	je .L9c582
	mov rbx, qword ptr [rbp - 176]
	mov ecx, 1
	mov eax, ebx
	cmp ebx, 80
	jl .L9b5a8
	mov ecx, 3435973837
	imul rcx, rax
	shr rcx, 37
.L9b5a8:
	mov r13, qword ptr [rbp - 80]
	mov qword ptr [rbp - 112], rax
	mov eax, ebx
	mov qword ptr [rbp - 48], rcx
	cmp r13d, ebx
	cmovg eax, r13d
	movsxd rdi, eax
	shl rdi, 2
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L9c535
	mov r15, qword ptr [rbp - 48]
	mov r12, rax
	lea eax, [4*r13]
	mov r9, rbx
	lea r11d, [r13 - 1]
	mov r8d, r13d
	vmovdqa xmm13, xmmword ptr [rip + pictures_block_ab9340]
	vmovdqa xmm15, xmmword ptr [rip + pictures_block_ab8550]
	vmovdqa xmm10, xmmword ptr [rip + pictures_block_ab65a0]
	vmovdqa xmm3, xmmword ptr [rip + pictures_block_ab9150]
	vmovdqa xmm4, xmmword ptr [rip + pictures_block_ab58f0]
	dec ebx
	shl qword ptr [rbp - 232], 2
	movsxd rcx, eax
	mov rax, qword ptr [rbp - 112]
	and eax, 2147483640
	vmovd xmm0, r11d
	mov qword ptr [rbp - 248], r8
	mov dword ptr [rbp - 160], r11d
	mov dword ptr [rbp - 88], ebx
	mov qword ptr [rbp - 416], rax
	mov qword ptr [rbp - 240], rcx
	mov eax, r15d
	mov edx, r15d
	mov esi, r15d
	mov edi, r15d
	mov r14d, r15d
	vpbroadcastd xmm11, xmm0
	vmovd xmm0, ebx
	lea r10d, [r15 + 1]
	neg eax
	and edx, 67108832
	and esi, 67108856
	and edi, -32
	and r14d, -8
	mov dword ptr [rbp - 72], r10d
	vmovdqa xmmword ptr [rbp - 496], xmm11
	mov qword ptr [rbp - 128], rax
	mov eax, r15d
	mov qword ptr [rbp - 264], rsi
	mov qword ptr [rbp - 256], rdx
	mov qword ptr [rbp - 320], rdi
	mov qword ptr [rbp - 120], r14
	inc rax
	vpbroadcastd xmm12, xmm0
	mov qword ptr [rbp - 312], rax
	mov eax, 7171
	vmovdqa xmmword ptr [rbp - 480], xmm12
	bextr eax, r9d, eax
	mov r9, r15
	lea r15d, [r15 + r15 + 1]
	shl rax, 5
	mov dword ptr [rbp - 96], r15d
	mov qword ptr [rbp - 408], rax
	lea rax, [4*r8]
	mov qword ptr [rbp - 424], rax
	lea eax, [rdx + 1]
	mov dword ptr [rbp - 328], eax
	lea eax, [rsi + 1]
	mov dword ptr [rbp - 304], eax
	lea eax, [rdi + 1]
	mov dword ptr [rbp - 324], eax
	lea eax, [r14 + 1]
	mov dword ptr [rbp - 296], eax
	lea rax, [8*rcx]
	mov qword ptr [rbp - 168], rax
	xor eax, eax
	jmp .L9b746
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L9b730:
	mov rax, qword ptr [rbp - 400]
	mov r15d, dword ptr [rbp - 96]
	inc eax
	cmp eax, 3
	je .L9c529
.L9b746:
	cmp dword ptr [rbp - 176], 0
	mov qword ptr [rbp - 400], rax
	jle .L9be10
	mov r14, qword ptr [rbp - 56]
	mov qword ptr [rbp - 288], 0
	jmp .L9b79a
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L9b770:
	mov rcx, qword ptr [rbp - 288]
	mov r14, qword ptr [rbp - 104]
	add r14, qword ptr [rbp - 232]
	mov r13, qword ptr [rbp - 80]
	inc rcx
	mov qword ptr [rbp - 288], rcx
	cmp rcx, qword ptr [rbp - 112]
	je .L9be10
.L9b79a:
	test r13d, r13d
	jle .L9b80c
	mov rsi, qword ptr [rbp - 232]
	imul rsi, qword ptr [rbp - 288]
	mov rdx, qword ptr [rbp - 424]
	mov rdi, r12
	add rsi, qword ptr [rbp - 56]
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	vmovdqa xmm4, xmmword ptr [rip + pictures_block_ab58f0]
	vmovdqa xmm3, xmmword ptr [rip + pictures_block_ab9150]
	vmovdqa xmm10, xmmword ptr [rip + pictures_block_ab65a0]
	vmovdqa xmm15, xmmword ptr [rip + pictures_block_ab8550]
	vmovdqa xmm13, xmmword ptr [rip + pictures_block_ab9340]
	vmovdqa xmm12, xmmword ptr [rbp - 480]
	vmovdqa xmm11, xmmword ptr [rbp - 496]
	mov r11d, dword ptr [rbp - 160]
	mov r10d, dword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 48]
.L9b80c:
	mov qword ptr [rbp - 104], r14
	mov r13, r14
	xor r14d, r14d
	jmp .L9b83b
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9b820:
	mov r15d, r9d
	mov r9, qword ptr [rbp - 48]
	mov r10d, dword ptr [rbp - 72]
	inc r14
	inc r13
	cmp r14, 4
	je .L9b770
.L9b83b:
	movzx ecx, byte ptr [r12 + r14]
	mov edx, 1
	mov qword ptr [rbp - 184], r13
	imul ecx, r10d
	cmp r9d, 8
	jae .L9b860
	mov r13, qword ptr [rbp - 80]
	jmp .L9bd70
	nop
.L9b860:
	mov r13, qword ptr [rbp - 80]
	vmovd xmm2, r14d
	xor eax, eax
	cmp r9d, 32
	jb .L9bc45
	vmovd xmm1, ecx
	vmovdqa xmm0, xmm3
	vmovdqa xmm14, xmm4
	vmovdqa xmmword ptr [rbp - 352], xmm2
	vpbroadcastd xmm3, xmm2
	vpxor xmm2, xmm2, xmm2
	xor eax, eax
	vpxor xmm4, xmm4, xmm4
	vxorpd xmm5, xmm5, xmm5
	.byte 0x0f,0x1f,0x40,0x00
.L9b8a0:
	vmovd xmm6, eax
	vpbroadcastd xmm6, xmm6
	vpor xmm8, xmm6, xmmword ptr [rip + pictures_block_ab8010]
	vpor xmm9, xmm13, xmm6
	vpor xmm7, xmm15, xmm6
	vpminsd xmm9, xmm9, xmm11
	vpminsd xmm7, xmm7, xmm11
	vpslld xmm9, xmm9, 2
	vpslld xmm7, xmm7, 2
	vpaddd xmm9, xmm9, xmm3
	vmovd ecx, xmm9
	vpextrd edx, xmm9, 1
	vpextrd esi, xmm9, 2
	vpextrd dword ptr [rbp - 144], xmm9, 3
	vpor xmm9, xmm10, xmm6
	vpaddd xmm10, xmm7, xmm3
	vpminsd xmm7, xmm9, xmm11
	vmovd r8d, xmm10
	vpextrd edi, xmm10, 1
	vpextrd dword ptr [rbp - 224], xmm10, 3
	movsxd r15, ecx
	movsxd rbx, edx
	vpslld xmm7, xmm7, 2
	movsxd rdx, esi
	vpextrd esi, xmm10, 2
	movzx ecx, byte ptr [r12 + r15]
	vpaddd xmm7, xmm7, xmm3
	vpminsd xmm8, xmm8, xmm11
	movsxd r8, r8d
	movsxd rdi, edi
	vmovd dword ptr [rbp - 208], xmm7
	vpextrd r15d, xmm7, 1
	vpextrd dword ptr [rbp - 64], xmm7, 3
	vpslld xmm8, xmm8, 2
	vpaddd xmm8, xmm8, xmm3
	vmovd r9d, xmm8
	vpextrd r10d, xmm8, 1
	vpextrd r11d, xmm8, 2
	vpextrd r13d, xmm8, 3
	vpor xmm8, xmm6, xmm0
	vmovd xmm9, ecx
	vpinsrb xmm9, xmm9, byte ptr [r12 + rbx], 1
	vpextrd ecx, xmm7, 2
	vpor xmm7, xmm14, xmm6
	vpminsd xmm8, xmm8, xmm11
	movsxd rbx, esi
	vpor xmm6, xmm6, xmmword ptr [rip + pictures_block_ab60f0]
	vpminsd xmm7, xmm7, xmm11
	vpslld xmm8, xmm8, 2
	movsxd r9, r9d
	movsxd r10, r10d
	movsxd r11, r11d
	movsxd r13, r13d
	vpslld xmm7, xmm7, 2
	vpaddd xmm8, xmm8, xmm3
	vpaddd xmm10, xmm7, xmm3
	vmovd esi, xmm8
	vpextrd dword ptr [rbp - 60], xmm8, 2
	vpinsrb xmm9, xmm9, byte ptr [r12 + rdx], 2
	movsxd rdx, dword ptr [rbp - 144]
	vpextrd dword ptr [rbp - 144], xmm8, 1
	movsxd rsi, esi
	movzx esi, byte ptr [r12 + rsi]
	vpinsrb xmm7, xmm9, byte ptr [r12 + rdx], 3
	movzx edx, byte ptr [r12 + r8]
	movsxd r8, dword ptr [rbp - 208]
	vpminsd xmm6, xmm6, xmm11
	vpslld xmm6, xmm6, 2
	vpaddd xmm6, xmm6, xmm3
	vpinsrb xmm7, xmm7, byte ptr [r12 + r9], 4
	vpextrd r9d, xmm8, 3
	vmovd xmm8, edx
	vpinsrb xmm8, xmm8, byte ptr [r12 + rdi], 1
	movsxd rdx, dword ptr [rbp - 224]
	vpextrd edi, xmm10, 2
	vpinsrb xmm7, xmm7, byte ptr [r12 + r10], 5
	vpinsrb xmm8, xmm8, byte ptr [r12 + rbx], 2
	movsxd rbx, r15d
	movsxd r15, ecx
	vmovd ecx, xmm6
	vmovd r10d, xmm10
	movsxd rcx, ecx
	movzx ecx, byte ptr [r12 + rcx]
	vpinsrb xmm7, xmm7, byte ptr [r12 + r11], 6
	vpinsrb xmm8, xmm8, byte ptr [r12 + rdx], 3
	vpextrd edx, xmm6, 1
	vpextrd r11d, xmm10, 1
	vpinsrb xmm8, xmm8, byte ptr [r12 + r8], 4
	vpinsrb xmm7, xmm7, byte ptr [r12 + r13], 7
	vpextrd r8d, xmm6, 3
	vpextrd r13d, xmm10, 3
	vmovdqa xmm10, xmmword ptr [rip + pictures_block_ab65a0]
	vpinsrb xmm8, xmm8, byte ptr [r12 + rbx], 5
	vpextrd ebx, xmm6, 2
	vpinsrb xmm8, xmm8, byte ptr [r12 + r15], 6
	vpmovzxbd ymm6, xmm7
	movsxd r15, dword ptr [rbp - 64]
	vpaddd ymm1, ymm1, ymm6
	vpinsrb xmm6, xmm8, byte ptr [r12 + r15], 7
	vpmovzxbd ymm6, xmm6
	vpaddd ymm2, ymm2, ymm6
	vmovd xmm6, esi
	movsxd rsi, dword ptr [rbp - 144]
	vpinsrb xmm6, xmm6, byte ptr [r12 + rsi], 1
	movsxd rsi, dword ptr [rbp - 60]
	vpinsrb xmm6, xmm6, byte ptr [r12 + rsi], 2
	movsxd rsi, r9d
	vpinsrb xmm6, xmm6, byte ptr [r12 + rsi], 3
	movsxd rsi, r10d
	vpinsrb xmm6, xmm6, byte ptr [r12 + rsi], 4
	movsxd rsi, r11d
	mov r11d, dword ptr [rbp - 160]
	vpinsrb xmm6, xmm6, byte ptr [r12 + rsi], 5
	movsxd rsi, edi
	vpinsrb xmm6, xmm6, byte ptr [r12 + rsi], 6
	movsxd rsi, r13d
	vpinsrb xmm6, xmm6, byte ptr [r12 + rsi], 7
	movsxd rsi, r8d
	vpmovzxbd ymm6, xmm6
	vpaddd ymm4, ymm4, ymm6
	vmovd xmm6, ecx
	movsxd rcx, edx
	movsxd rdx, ebx
	vpinsrb xmm6, xmm6, byte ptr [r12 + rcx], 1
	lea ecx, [rax + 29]
	vpinsrb xmm6, xmm6, byte ptr [r12 + rdx], 2
	lea edx, [rax + 30]
	vpinsrb xmm6, xmm6, byte ptr [r12 + rsi], 3
	lea esi, [rax + 31]
	add eax, 32
	cmp ecx, r11d
	cmovge ecx, r11d
	cmp edx, r11d
	lea ecx, [r14 + 4*rcx]
	cmovge edx, r11d
	cmp esi, r11d
	movsxd rcx, ecx
	cmovge esi, r11d
	cmp eax, r11d
	vpinsrb xmm6, xmm6, byte ptr [r12 + rcx], 4
	lea ecx, [r14 + 4*rdx]
	mov rdx, qword ptr [rbp - 256]
	movsxd rcx, ecx
	vpinsrb xmm6, xmm6, byte ptr [r12 + rcx], 5
	lea ecx, [r14 + 4*rsi]
	movsxd rcx, ecx
	vpinsrb xmm6, xmm6, byte ptr [r12 + rcx], 6
	mov ecx, r11d
	cmovl ecx, eax
	lea ecx, [r14 + 4*rcx]
	movsxd rcx, ecx
	vpinsrb xmm6, xmm6, byte ptr [r12 + rcx], 7
	vpmovzxbd ymm6, xmm6
	vpaddd ymm5, ymm5, ymm6
	cmp edx, eax
	jne .L9b8a0
	vpaddd ymm1, ymm2, ymm1
	mov r9, qword ptr [rbp - 48]
	vpaddd ymm1, ymm4, ymm1
	vpaddd ymm1, ymm5, ymm1
	vextracti128 xmm2, ymm1, 1
	vpaddd xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 238
	vpaddd xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 85
	vpaddd xmm1, xmm1, xmm2
	vmovd ecx, xmm1
	cmp r9d, edx
	jne .L9bc0c
	vmovdqa xmm3, xmmword ptr [rip + pictures_block_ab9150]
	vmovdqa xmm4, xmmword ptr [rip + pictures_block_ab58f0]
	mov r13, qword ptr [rbp - 80]
	mov ebx, dword ptr [rbp - 88]
	mov r15d, dword ptr [rbp - 96]
	jmp .L9bd8d
.L9bc0c:
	vmovdqa xmm3, xmmword ptr [rip + pictures_block_ab9150]
	vmovdqa xmm4, xmmword ptr [rip + pictures_block_ab58f0]
	vmovdqa xmm2, xmmword ptr [rbp - 352]
	mov eax, edx
	mov edx, dword ptr [rbp - 328]
	mov r13, qword ptr [rbp - 80]
	mov r10d, dword ptr [rbp - 72]
	mov ebx, dword ptr [rbp - 88]
	mov r15d, dword ptr [rbp - 96]
	test r9b, 24
	je .L9bd70
.L9bc45:
	vmovd xmm1, ecx
	vpbroadcastd xmm0, xmm2
	.byte 0x66,0x90
.L9bc50:
	vmovd xmm2, eax
	lea ecx, [rax + 5]
	lea edx, [rax + 6]
	lea esi, [rax + 7]
	add eax, 8
	mov edi, r11d
	cmp ecx, r11d
	cmovge ecx, r11d
	cmp edx, r11d
	vpbroadcastd xmm2, xmm2
	cmovge edx, r11d
	cmp esi, r11d
	lea ecx, [r14 + 4*rcx]
	vpor xmm2, xmm13, xmm2
	cmovge esi, r11d
	cmp eax, r11d
	movsxd rcx, ecx
	lea edx, [r14 + 4*rdx]
	vpminsd xmm2, xmm2, xmm11
	movsxd rdx, edx
	lea esi, [r14 + 4*rsi]
	cmovl edi, eax
	vpslld xmm2, xmm2, 2
	movsxd rsi, esi
	lea edi, [r14 + 4*rdi]
	vpaddd xmm2, xmm2, xmm0
	movsxd rdi, edi
	vmovd r8d, xmm2
	vpextrd r9d, xmm2, 1
	vpextrd r10d, xmm2, 2
	vpextrd r11d, xmm2, 3
	movsxd r8, r8d
	movsxd r9, r9d
	movsxd r10, r10d
	movsxd r11, r11d
	movzx r8d, byte ptr [r12 + r8]
	vmovd xmm2, r8d
	vpinsrb xmm2, xmm2, byte ptr [r12 + r9], 1
	vpinsrb xmm2, xmm2, byte ptr [r12 + r10], 2
	vpinsrb xmm2, xmm2, byte ptr [r12 + r11], 3
	mov r11d, dword ptr [rbp - 160]
	vpinsrb xmm2, xmm2, byte ptr [r12 + rcx], 4
	vpinsrb xmm2, xmm2, byte ptr [r12 + rdx], 5
	vpinsrb xmm2, xmm2, byte ptr [r12 + rsi], 6
	mov rsi, qword ptr [rbp - 264]
	vpinsrb xmm2, xmm2, byte ptr [r12 + rdi], 7
	vpmovzxbd ymm2, xmm2
	vpaddd ymm1, ymm1, ymm2
	cmp esi, eax
	jne .L9bc50
	vextracti128 xmm0, ymm1, 1
	mov edx, dword ptr [rbp - 304]
	mov r9, qword ptr [rbp - 48]
	mov r10d, dword ptr [rbp - 72]
	vpaddd xmm0, xmm1, xmm0
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd ecx, xmm0
	cmp r9d, esi
	je .L9bd8d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9bd70:
	cmp edx, r11d
	mov eax, r11d
	cmovl eax, edx
	inc edx
	lea eax, [r14 + 4*rax]
	cdqe
	movzx eax, byte ptr [r12 + rax]
	add ecx, eax
	cmp r10d, edx
	jne .L9bd70
.L9bd8d:
	mov r9d, r15d
	mov r15, qword ptr [rbp - 312]
	mov rdi, qword ptr [rbp - 248]
	mov r10, qword ptr [rbp - 128]
	test r13d, r13d
	mov r13, qword ptr [rbp - 184]
	jle .L9b820
	lea rsi, [r12 + r14]
	xor r8d, r8d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L9bdc0:
	mov eax, ecx
	xor edx, edx
	div r9d
	mov byte ptr [r13 + 4*r8], al
	lea eax, [r15 + r8]
	cmp eax, r11d
	cmovge eax, r11d
	lea eax, [r14 + 4*rax]
	cdqe
	movzx eax, byte ptr [r12 + rax]
	add eax, ecx
	lea ecx, [r10 + r8]
	inc r8
	mov edx, ecx
	sar edx, 31
	andn ecx, edx, ecx
	shl ecx, 2
	movzx ecx, byte ptr [rsi + rcx]
	sub eax, ecx
	mov ecx, eax
	cmp rdi, r8
	jne .L9bdc0
	jmp .L9b820
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L9be10:
	mov r14, qword ptr [rbp - 120]
	test r13d, r13d
	jle .L9b730
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 104], rax
	xor eax, eax
	jmp .L9be53
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L9be30:
	mov rax, qword ptr [rbp - 432]
	add qword ptr [rbp - 104], 4
	mov rcx, qword ptr [rbp - 248]
	mov r13, qword ptr [rbp - 80]
	inc rax
	cmp rax, rcx
	je .L9b730
.L9be53:
	mov qword ptr [rbp - 432], rax
	mov rax, qword ptr [rbp - 176]
	mov r15, qword ptr [rbp - 112]
	mov r11, qword ptr [rbp - 240]
	test eax, eax
	jle .L9bf31
	cmp eax, 8
	jae .L9be80
	xor eax, eax
	jmp .L9bf0b
.L9be80:
	mov rax, qword ptr [rbp - 104]
	mov r13, qword ptr [rbp - 408]
	xor ecx, ecx
	nop dword ptr [rax]
.L9be90:
	lea rdx, [rax + r11]
	vmovd xmm0, dword ptr [rax]
	lea rsi, [rdx + r11]
	lea rdi, [rsi + r11]
	vmovd xmm1, dword ptr [r11 + rdi]
	lea r8, [rdi + r11]
	vpinsrd xmm0, xmm0, dword ptr [rax + r11], 1
	lea r9, [r8 + r11]
	add rax, qword ptr [rbp - 168]
	vpinsrd xmm1, xmm1, dword ptr [r11 + r8], 1
	vpinsrd xmm0, xmm0, dword ptr [r11 + rdx], 2
	vpinsrd xmm1, xmm1, dword ptr [r11 + r9], 2
	add r9, r11
	vpinsrd xmm0, xmm0, dword ptr [r11 + rsi], 3
	vpinsrd xmm1, xmm1, dword ptr [r11 + r9], 3
	vmovdqu xmmword ptr [r12 + rcx], xmm0
	vmovdqu xmmword ptr [r12 + rcx + 16], xmm1
	add rcx, 32
	cmp r13, rcx
	jne .L9be90
	mov rcx, qword ptr [rbp - 416]
	mov r9, qword ptr [rbp - 48]
	mov rax, rcx
	cmp ecx, r15d
	je .L9bf31
.L9bf0b:
	mov rcx, r11
	imul rcx, rax
	add rcx, qword ptr [rbp - 104]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9bf20:
	mov edx, dword ptr [rcx]
	add rcx, r11
	mov dword ptr [r12 + 4*rax], edx
	inc rax
	cmp r15, rax
	jne .L9bf20
.L9bf31:
	mov rax, qword ptr [rbp - 104]
	xor r13d, r13d
	mov qword ptr [rbp - 352], rax
	jmp .L9bf76
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9bf50:
	inc qword ptr [rbp - 352]
	mov r10d, dword ptr [rbp - 72]
	mov r11d, dword ptr [rbp - 160]
	mov r14, qword ptr [rbp - 120]
	inc r13
	mov r9, r15
	cmp r13, 4
	je .L9be30
.L9bf76:
	movzx ecx, byte ptr [r12 + r13]
	mov edx, 1
	imul ecx, r10d
	cmp r9d, 8
	jb .L9c480
	vmovd xmm2, r13d
	xor eax, eax
	cmp r9d, 32
	jb .L9c36b
	vmovd xmm1, ecx
	vmovdqa xmm0, xmm3
	vmovdqa xmm14, xmm4
	vmovdqa xmmword ptr [rbp - 288], xmm2
	vpbroadcastd xmm3, xmm2
	vpxor xmm2, xmm2, xmm2
	xor eax, eax
	vpxor xmm4, xmm4, xmm4
	vxorpd xmm5, xmm5, xmm5
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9bfd0:
	vmovd xmm6, eax
	vpbroadcastd xmm6, xmm6
	vpor xmm8, xmm6, xmmword ptr [rip + pictures_block_ab8010]
	vpor xmm9, xmm13, xmm6
	vpor xmm7, xmm15, xmm6
	vpminsd xmm9, xmm9, xmm12
	vpminsd xmm7, xmm7, xmm12
	vpslld xmm9, xmm9, 2
	vpslld xmm7, xmm7, 2
	vpaddd xmm9, xmm9, xmm3
	vmovd ecx, xmm9
	vpextrd edx, xmm9, 1
	vpextrd r8d, xmm9, 2
	vpextrd r14d, xmm9, 3
	vpor xmm9, xmm10, xmm6
	vpaddd xmm10, xmm7, xmm3
	vpminsd xmm7, xmm9, xmm12
	vmovd ebx, xmm10
	vpextrd dword ptr [rbp - 144], xmm10, 3
	movsxd rcx, ecx
	movsxd r9, edx
	vpslld xmm7, xmm7, 2
	movsxd r15, r8d
	vpextrd edx, xmm10, 1
	vpextrd r8d, xmm10, 2
	movzx ecx, byte ptr [r12 + rcx]
	vpaddd xmm7, xmm7, xmm3
	vpminsd xmm8, xmm8, xmm12
	movsxd rbx, ebx
	vmovd dword ptr [rbp - 224], xmm7
	vpextrd dword ptr [rbp - 208], xmm7, 3
	vpslld xmm8, xmm8, 2
	movsxd rdx, edx
	vpaddd xmm8, xmm8, xmm3
	vmovd r11d, xmm8
	vpextrd r10d, xmm8, 1
	vpextrd edi, xmm8, 2
	vpextrd esi, xmm8, 3
	vpor xmm8, xmm6, xmm0
	vmovd xmm9, ecx
	vpinsrb xmm9, xmm9, byte ptr [r12 + r9], 1
	vpextrd r9d, xmm7, 2
	vpextrd ecx, xmm7, 1
	vpor xmm7, xmm14, xmm6
	vpminsd xmm8, xmm8, xmm12
	vpor xmm6, xmm6, xmmword ptr [rip + pictures_block_ab60f0]
	vpminsd xmm7, xmm7, xmm12
	movsxd r11, r11d
	movsxd r10, r10d
	movsxd rdi, edi
	movsxd rsi, esi
	vpslld xmm8, xmm8, 2
	vpslld xmm7, xmm7, 2
	vpaddd xmm8, xmm8, xmm3
	movsxd r9, r9d
	vpaddd xmm10, xmm7, xmm3
	vpextrd dword ptr [rbp - 64], xmm8, 1
	vpextrd dword ptr [rbp - 60], xmm8, 2
	vpextrd dword ptr [rbp - 184], xmm8, 3
	vpinsrb xmm9, xmm9, byte ptr [r12 + r15], 2
	movsxd r15, r14d
	movsxd r14, r8d
	vmovd r8d, xmm10
	movsxd r8, r8d
	vpinsrb xmm7, xmm9, byte ptr [r12 + r15], 3
	vmovd r15d, xmm8
	vpminsd xmm6, xmm6, xmm12
	vpslld xmm6, xmm6, 2
	vpaddd xmm6, xmm6, xmm3
	vpinsrb xmm7, xmm7, byte ptr [r12 + r11], 4
	vpextrd r11d, xmm10, 1
	vpinsrb xmm7, xmm7, byte ptr [r12 + r10], 5
	movsxd r10, ecx
	vmovd ecx, xmm6
	movsxd rcx, ecx
	movzx ecx, byte ptr [r12 + rcx]
	vpinsrb xmm7, xmm7, byte ptr [r12 + rdi], 6
	vpextrd edi, xmm10, 2
	movsxd rdi, edi
	vpinsrb xmm7, xmm7, byte ptr [r12 + rsi], 7
	movzx esi, byte ptr [r12 + rbx]
	vpextrd ebx, xmm10, 3
	vmovdqa xmm10, xmmword ptr [rip + pictures_block_ab65a0]
	vmovd xmm8, esi
	vpinsrb xmm8, xmm8, byte ptr [r12 + rdx], 1
	movsxd rdx, dword ptr [rbp - 144]
	movsxd rsi, dword ptr [rbp - 224]
	vpinsrb xmm8, xmm8, byte ptr [r12 + r14], 2
	vpinsrb xmm8, xmm8, byte ptr [r12 + rdx], 3
	vpextrd edx, xmm6, 1
	vpinsrb xmm8, xmm8, byte ptr [r12 + rsi], 4
	vpextrd esi, xmm6, 3
	movsxd rsi, esi
	vpinsrb xmm8, xmm8, byte ptr [r12 + r10], 5
	vpextrd r10d, xmm6, 2
	vpmovzxbd ymm6, xmm7
	vpinsrb xmm8, xmm8, byte ptr [r12 + r9], 6
	movsxd r9, dword ptr [rbp - 208]
	vpaddd ymm1, ymm1, ymm6
	vpinsrb xmm6, xmm8, byte ptr [r12 + r9], 7
	movsxd r9, r15d
	movzx r9d, byte ptr [r12 + r9]
	vpmovzxbd ymm6, xmm6
	vpaddd ymm2, ymm2, ymm6
	vmovd xmm6, r9d
	movsxd r9, dword ptr [rbp - 64]
	vpinsrb xmm6, xmm6, byte ptr [r12 + r9], 1
	movsxd r9, dword ptr [rbp - 60]
	vpinsrb xmm6, xmm6, byte ptr [r12 + r9], 2
	movsxd r9, dword ptr [rbp - 184]
	vpinsrb xmm6, xmm6, byte ptr [r12 + r9], 3
	vpinsrb xmm6, xmm6, byte ptr [r12 + r8], 4
	movsxd r8, r11d
	vpinsrb xmm6, xmm6, byte ptr [r12 + r8], 5
	mov r8d, dword ptr [rbp - 88]
	vpinsrb xmm6, xmm6, byte ptr [r12 + rdi], 6
	movsxd rdi, ebx
	vpinsrb xmm6, xmm6, byte ptr [r12 + rdi], 7
	mov rdi, qword ptr [rbp - 320]
	vpmovzxbd ymm6, xmm6
	vpaddd ymm4, ymm4, ymm6
	vmovd xmm6, ecx
	movsxd rcx, edx
	movsxd rdx, r10d
	vpinsrb xmm6, xmm6, byte ptr [r12 + rcx], 1
	lea ecx, [rax + 29]
	vpinsrb xmm6, xmm6, byte ptr [r12 + rdx], 2
	lea edx, [rax + 30]
	vpinsrb xmm6, xmm6, byte ptr [r12 + rsi], 3
	lea esi, [rax + 31]
	add eax, 32
	cmp ecx, r8d
	cmovge ecx, r8d
	cmp edx, r8d
	lea ecx, [r13 + 4*rcx]
	cmovge edx, r8d
	cmp esi, r8d
	movsxd rcx, ecx
	cmovge esi, r8d
	cmp eax, r8d
	vpinsrb xmm6, xmm6, byte ptr [r12 + rcx], 4
	lea ecx, [r13 + 4*rdx]
	movsxd rcx, ecx
	vpinsrb xmm6, xmm6, byte ptr [r12 + rcx], 5
	lea ecx, [r13 + 4*rsi]
	movsxd rcx, ecx
	vpinsrb xmm6, xmm6, byte ptr [r12 + rcx], 6
	mov ecx, r8d
	cmovl ecx, eax
	lea ecx, [r13 + 4*rcx]
	movsxd rcx, ecx
	vpinsrb xmm6, xmm6, byte ptr [r12 + rcx], 7
	vpmovzxbd ymm6, xmm6
	vpaddd ymm5, ymm5, ymm6
	cmp edi, eax
	jne .L9bfd0
	vpaddd ymm1, ymm2, ymm1
	mov r9, qword ptr [rbp - 48]
	vpaddd ymm1, ymm4, ymm1
	vpaddd ymm1, ymm5, ymm1
	vextracti128 xmm2, ymm1, 1
	vpaddd xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 238
	vpaddd xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 85
	vpaddd xmm1, xmm1, xmm2
	vmovd ecx, xmm1
	cmp r9d, edi
	jne .L9c336
	vmovdqa xmm3, xmmword ptr [rip + pictures_block_ab9150]
	vmovdqa xmm4, xmmword ptr [rip + pictures_block_ab58f0]
	mov ebx, dword ptr [rbp - 88]
	jmp .L9c49c
.L9c336:
	vmovdqa xmm3, xmmword ptr [rip + pictures_block_ab9150]
	vmovdqa xmm4, xmmword ptr [rip + pictures_block_ab58f0]
	vmovdqa xmm2, xmmword ptr [rbp - 288]
	mov edx, dword ptr [rbp - 324]
	mov r10d, dword ptr [rbp - 72]
	mov ebx, dword ptr [rbp - 88]
	mov r14, qword ptr [rbp - 120]
	mov eax, edi
	test r9b, 24
	je .L9c480
.L9c36b:
	vmovd xmm1, ecx
	vpbroadcastd xmm0, xmm2
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9c380:
	vmovd xmm2, eax
	lea ecx, [rax + 5]
	lea edx, [rax + 6]
	lea esi, [rax + 7]
	add eax, 8
	mov edi, ebx
	cmp ecx, ebx
	cmovge ecx, ebx
	cmp edx, ebx
	vpbroadcastd xmm2, xmm2
	lea ecx, [r13 + 4*rcx]
	cmovge edx, ebx
	cmp esi, ebx
	vpor xmm2, xmm13, xmm2
	movsxd rcx, ecx
	lea edx, [r13 + 4*rdx]
	cmovge esi, ebx
	cmp eax, ebx
	vpminsd xmm2, xmm2, xmm12
	movsxd rdx, edx
	lea esi, [r13 + 4*rsi]
	cmovl edi, eax
	vpslld xmm2, xmm2, 2
	movsxd rsi, esi
	lea edi, [r13 + 4*rdi]
	vpaddd xmm2, xmm2, xmm0
	movsxd rdi, edi
	vmovd r8d, xmm2
	vpextrd r9d, xmm2, 1
	vpextrd r10d, xmm2, 2
	vpextrd r11d, xmm2, 3
	movsxd r8, r8d
	movsxd r9, r9d
	movsxd r10, r10d
	movsxd r11, r11d
	movzx r8d, byte ptr [r12 + r8]
	vmovd xmm2, r8d
	vpinsrb xmm2, xmm2, byte ptr [r12 + r9], 1
	vpinsrb xmm2, xmm2, byte ptr [r12 + r10], 2
	vpinsrb xmm2, xmm2, byte ptr [r12 + r11], 3
	vpinsrb xmm2, xmm2, byte ptr [r12 + rcx], 4
	vpinsrb xmm2, xmm2, byte ptr [r12 + rdx], 5
	vpinsrb xmm2, xmm2, byte ptr [r12 + rsi], 6
	vpinsrb xmm2, xmm2, byte ptr [r12 + rdi], 7
	vpmovzxbd ymm2, xmm2
	vpaddd ymm1, ymm1, ymm2
	cmp r14d, eax
	jne .L9c380
	vextracti128 xmm0, ymm1, 1
	mov edx, dword ptr [rbp - 296]
	mov r9, qword ptr [rbp - 48]
	mov r10d, dword ptr [rbp - 72]
	vpaddd xmm0, xmm1, xmm0
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd ecx, xmm0
	cmp r9d, r14d
	je .L9c49c
.L9c480:
	cmp edx, ebx
	mov eax, ebx
	cmovl eax, edx
	inc edx
	lea eax, [r13 + 4*rax]
	cdqe
	movzx eax, byte ptr [r12 + rax]
	add ecx, eax
	cmp r10d, edx
	jne .L9c480
.L9c49c:
	cmp dword ptr [rbp - 176], 0
	mov r15, r9
	mov r14, qword ptr [rbp - 240]
	mov r9d, dword ptr [rbp - 96]
	jle .L9bf50
	mov rax, qword ptr [rbp - 128]
	mov rdi, qword ptr [rbp - 352]
	mov r8d, dword ptr [rbp - 72]
	mov r11, qword ptr [rbp - 112]
	lea rsi, [r12 + r13]
	mov r10d, eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9c4e0:
	mov eax, ecx
	xor edx, edx
	div r9d
	cmp r8d, ebx
	mov byte ptr [rdi], al
	mov eax, ebx
	cmovl eax, r8d
	inc r8d
	add rdi, r14
	lea eax, [r13 + 4*rax]
	cdqe
	movzx eax, byte ptr [r12 + rax]
	add eax, ecx
	mov ecx, r10d
	sar ecx, 31
	andn ecx, ecx, r10d
	inc r10d
	shl ecx, 2
	movzx ecx, byte ptr [rsi + rcx]
	sub eax, ecx
	dec r11
	mov ecx, eax
	jne .L9c4e0
	jmp .L9bf50
.L9c529:
	mov rdi, r12
	vzeroupper
	call qword ptr [rip + free_ptr]
.L9c535:
	mov r14, qword ptr [rbp - 392]
	mov eax, 1
	test r14, r14
	je .L9cade
	mov ebx, dword ptr [rbp + 32]
	mov ecx, 2064
	bextr r11d, ebx, ecx
	movzx edx, bh
	movzx esi, bl
	cmp r14, 4
	jae .L9c58c
	mov r10, qword ptr [rbp - 56]
	xor edi, edi
	jmp .L9ca3c
.L9c56e:
	mov r12, qword ptr [rbp - 256]
	mov r15, qword ptr [rbp - 96]
	mov r14, qword ptr [rbp - 120]
	jmp .L9b54b
.L9c582:
	mov eax, 1
	jmp .L9cade
.L9c58c:
	mov r10, qword ptr [rbp - 56]
	vmovd xmm0, r11d
	vmovd xmm1, edx
	vmovd xmm2, esi
	cmp r14, 16
	jae .L9c5aa
	xor edi, edi
	jmp .L9c8fe
.L9c5aa:
	vmovdqa xmm4, xmmword ptr [rip + block_ab6580]
	vmovdqa ymm5, ymmword ptr [rip + pictures_block_ae9fe0]
	vmovdqa ymm6, ymmword ptr [rip + pictures_block_ae8da0]
	vmovdqa ymm7, ymmword ptr [rip + pictures_block_ae7f00]
	vmovdqa ymm9, ymmword ptr [rip + pictures_block_aeb400]
	vmovdqa ymm10, ymmword ptr [rip + pictures_block_ae9c40]
	vmovdqa ymm11, ymmword ptr [rip + pictures_block_ae9960]
	vmovdqa xmmword ptr [rbp - 160], xmm0
	vpbroadcastd ymm0, xmm0
	vmovdqa xmmword ptr [rbp - 144], xmm1
	vpbroadcastd ymm1, xmm1
	vpbroadcastd ymm13, xmm2
	mov rdi, r14
	xor r8d, r8d
	vmovdqa xmmword ptr [rbp - 224], xmm2
	and rdi, -16
	vpackusdw ymm0, ymm0, ymm0
	vpermq ymm8, ymm0, 216
	vpackusdw ymm0, ymm1, ymm1
	vpermq ymm12, ymm0, 216
	vpackusdw ymm0, ymm13, ymm13
	vpermq ymm13, ymm0, 216
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9c640:
	vmovdqu ymm1, ymmword ptr [r10 + 4*r8]
	vmovdqa ymm2, ymmword ptr [rip + pictures_block_ae9340]
	vmovdqu ymm14, ymmword ptr [r10 + 4*r8 + 32]
	vpshufb ymm0, ymm1, ymm2
	vextracti128 xmm15, ymm0, 1
	vpunpckldq xmm0, xmm0, xmm15
	vpshufb ymm15, ymm14, ymm2
	vpermd ymm15, ymm4, ymm15
	vpblendd xmm2, xmm0, xmm15, 12
	vpshufb ymm0, ymm1, ymm5
	vextracti128 xmm15, ymm0, 1
	vpmovzxbw ymm2, xmm2
	vpunpckldq xmm0, xmm0, xmm15
	vpshufb ymm15, ymm14, ymm5
	vpermd ymm15, ymm4, ymm15
	vpblendd xmm0, xmm0, xmm15, 12
	vpshufb ymm15, ymm1, ymm7
	vpmullw ymm2, ymm10, ymm2
	vpshufb ymm1, ymm1, ymm6
	vextracti128 xmm3, ymm15, 1
	vpmovzxbw ymm0, xmm0
	vpunpckldq xmm3, xmm15, xmm3
	vpshufb ymm15, ymm14, ymm7
	vpermd ymm15, ymm4, ymm15
	vpblendd xmm3, xmm3, xmm15, 12
	vpmullw ymm0, ymm10, ymm0
	vpmovzxbw ymm15, xmm3
	vpmullw ymm3, ymm8, ymm15
	vpmulhuw ymm3, ymm9, ymm3
	vpsrlw ymm3, ymm3, 7
	vpmullw ymm3, ymm11, ymm3
	vpaddw ymm2, ymm3, ymm2
	vextracti128 xmm3, ymm1, 1
	vpextrb byte ptr [r10 + 4*r8], xmm2, 1
	vpextrb byte ptr [r10 + 4*r8 + 4], xmm2, 3
	vpextrb byte ptr [r10 + 4*r8 + 8], xmm2, 5
	vpextrb byte ptr [r10 + 4*r8 + 12], xmm2, 7
	vpextrb byte ptr [r10 + 4*r8 + 16], xmm2, 9
	vpextrb byte ptr [r10 + 4*r8 + 20], xmm2, 11
	vpextrb byte ptr [r10 + 4*r8 + 24], xmm2, 13
	vpextrb byte ptr [r10 + 4*r8 + 28], xmm2, 15
	vextracti128 xmm2, ymm2, 1
	vpunpckldq xmm1, xmm1, xmm3
	vpextrb byte ptr [r10 + 4*r8 + 32], xmm2, 1
	vpextrb byte ptr [r10 + 4*r8 + 36], xmm2, 3
	vpextrb byte ptr [r10 + 4*r8 + 40], xmm2, 5
	vpextrb byte ptr [r10 + 4*r8 + 44], xmm2, 7
	vpextrb byte ptr [r10 + 4*r8 + 48], xmm2, 9
	vpextrb byte ptr [r10 + 4*r8 + 52], xmm2, 11
	vpextrb byte ptr [r10 + 4*r8 + 56], xmm2, 13
	vpextrb byte ptr [r10 + 4*r8 + 60], xmm2, 15
	vpmullw ymm2, ymm12, ymm15
	vpmulhuw ymm2, ymm9, ymm2
	vpsrlw ymm2, ymm2, 7
	vpmullw ymm2, ymm11, ymm2
	vpaddw ymm0, ymm2, ymm0
	vpshufb ymm2, ymm14, ymm6
	vpextrb byte ptr [r10 + 4*r8 + 1], xmm0, 1
	vpextrb byte ptr [r10 + 4*r8 + 5], xmm0, 3
	vpextrb byte ptr [r10 + 4*r8 + 9], xmm0, 5
	vpextrb byte ptr [r10 + 4*r8 + 13], xmm0, 7
	vpextrb byte ptr [r10 + 4*r8 + 17], xmm0, 9
	vpextrb byte ptr [r10 + 4*r8 + 21], xmm0, 11
	vpextrb byte ptr [r10 + 4*r8 + 25], xmm0, 13
	vpextrb byte ptr [r10 + 4*r8 + 29], xmm0, 15
	vextracti128 xmm0, ymm0, 1
	vpermd ymm2, ymm4, ymm2
	vpextrb byte ptr [r10 + 4*r8 + 33], xmm0, 1
	vpextrb byte ptr [r10 + 4*r8 + 37], xmm0, 3
	vpextrb byte ptr [r10 + 4*r8 + 41], xmm0, 5
	vpextrb byte ptr [r10 + 4*r8 + 45], xmm0, 7
	vpextrb byte ptr [r10 + 4*r8 + 49], xmm0, 9
	vpextrb byte ptr [r10 + 4*r8 + 53], xmm0, 11
	vpextrb byte ptr [r10 + 4*r8 + 57], xmm0, 13
	vpextrb byte ptr [r10 + 4*r8 + 61], xmm0, 15
	vpmullw ymm0, ymm13, ymm15
	vpblendd xmm1, xmm1, xmm2, 12
	vpmovzxbw ymm1, xmm1
	vpmulhuw ymm0, ymm9, ymm0
	vpmullw ymm1, ymm10, ymm1
	vpsrlw ymm0, ymm0, 7
	vpmullw ymm0, ymm11, ymm0
	vpaddw ymm0, ymm0, ymm1
	vpextrb byte ptr [r10 + 4*r8 + 2], xmm0, 1
	vpextrb byte ptr [r10 + 4*r8 + 6], xmm0, 3
	vpextrb byte ptr [r10 + 4*r8 + 10], xmm0, 5
	vpextrb byte ptr [r10 + 4*r8 + 14], xmm0, 7
	vpextrb byte ptr [r10 + 4*r8 + 18], xmm0, 9
	vpextrb byte ptr [r10 + 4*r8 + 22], xmm0, 11
	vpextrb byte ptr [r10 + 4*r8 + 26], xmm0, 13
	vpextrb byte ptr [r10 + 4*r8 + 30], xmm0, 15
	vextracti128 xmm0, ymm0, 1
	vpextrb byte ptr [r10 + 4*r8 + 34], xmm0, 1
	vpextrb byte ptr [r10 + 4*r8 + 38], xmm0, 3
	vpextrb byte ptr [r10 + 4*r8 + 42], xmm0, 5
	vpextrb byte ptr [r10 + 4*r8 + 46], xmm0, 7
	vpextrb byte ptr [r10 + 4*r8 + 50], xmm0, 9
	vpextrb byte ptr [r10 + 4*r8 + 54], xmm0, 11
	vpextrb byte ptr [r10 + 4*r8 + 58], xmm0, 13
	vpextrb byte ptr [r10 + 4*r8 + 62], xmm0, 15
	add r8, 16
	cmp rdi, r8
	jne .L9c640
	cmp r14, rdi
	je .L9cade
	vmovdqa xmm0, xmmword ptr [rbp - 160]
	vmovdqa xmm1, xmmword ptr [rbp - 144]
	vmovdqa xmm2, xmmword ptr [rbp - 224]
	test r14b, 12
	je .L9ca3c
.L9c8fe:
	vmovdqa xmm3, xmmword ptr [rip + pictures_block_ab6590]
	vmovdqa xmm4, xmmword ptr [rip + pictures_block_ab88a0]
	vmovdqa xmm5, xmmword ptr [rip + pictures_block_ab9350]
	vmovdqa xmm6, xmmword ptr [rip + pictures_block_ab6360]
	vmovdqa xmm7, xmmword ptr [rip + pictures_block_ab8d90]
	vmovdqa xmm8, xmmword ptr [rip + pictures_block_ab7490]
	mov r8, rdi
	mov rdi, r14
	vpbroadcastd xmm0, xmm0
	vpbroadcastd xmm1, xmm1
	vpbroadcastd xmm2, xmm2
	and rdi, -4
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9c950:
	vmovdqu xmm9, xmmword ptr [r10 + 4*r8]
	vpsrld xmm10, xmm9, 24
	vpshufb xmm12, xmm9, xmm4
	vpmaddwd xmm11, xmm10, xmm0
	vpmullw xmm12, xmm12, xmm5
	vpackusdw xmm11, xmm11, xmm11
	vpmulhuw xmm11, xmm11, xmm3
	vpsrlw xmm11, xmm11, 7
	vpmullw xmm11, xmm11, xmm6
	vpaddw xmm11, xmm11, xmm12
	vpshufb xmm12, xmm9, xmm7
	vpshufb xmm9, xmm9, xmm8
	vpextrb byte ptr [r10 + 4*r8], xmm11, 1
	vpextrb byte ptr [r10 + 4*r8 + 4], xmm11, 3
	vpextrb byte ptr [r10 + 4*r8 + 8], xmm11, 5
	vpextrb byte ptr [r10 + 4*r8 + 12], xmm11, 7
	vpmaddwd xmm11, xmm10, xmm1
	vpmaddwd xmm10, xmm10, xmm2
	vpmullw xmm12, xmm12, xmm5
	vpmullw xmm9, xmm9, xmm5
	vpackusdw xmm11, xmm11, xmm11
	vpackusdw xmm10, xmm10, xmm10
	vpmulhuw xmm11, xmm11, xmm3
	vpmulhuw xmm10, xmm10, xmm3
	vpsrlw xmm11, xmm11, 7
	vpsrlw xmm10, xmm10, 7
	vpmullw xmm11, xmm11, xmm6
	vpmullw xmm10, xmm10, xmm6
	vpaddw xmm11, xmm11, xmm12
	vpaddw xmm9, xmm10, xmm9
	vpextrb byte ptr [r10 + 4*r8 + 1], xmm11, 1
	vpextrb byte ptr [r10 + 4*r8 + 5], xmm11, 3
	vpextrb byte ptr [r10 + 4*r8 + 9], xmm11, 5
	vpextrb byte ptr [r10 + 4*r8 + 13], xmm11, 7
	vpextrb byte ptr [r10 + 4*r8 + 2], xmm9, 1
	vpextrb byte ptr [r10 + 4*r8 + 6], xmm9, 3
	vpextrb byte ptr [r10 + 4*r8 + 10], xmm9, 5
	vpextrb byte ptr [r10 + 4*r8 + 14], xmm9, 7
	add r8, 4
	cmp rdi, r8
	jne .L9c950
	jmp .L9cad5
.L9ca3c:
	movzx r8d, byte ptr [r10 + 4*rdi + 3]
	mov r9d, r11d
	movzx r10d, byte ptr [r10 + 4*rdi]
	mov rcx, qword ptr [rbp - 56]
	imul r9d, r8d
	imul r10d, r10d, 154
	imul r9d, r9d, 32897
	shr r9d, 23
	imul ebx, r9d, 102
	add ebx, r10d
	mov byte ptr [rcx + 4*rdi], bh
	mov ebx, edx
	mov rcx, qword ptr [rbp - 56]
	imul ebx, r8d
	imul r8d, esi
	movzx r10d, byte ptr [rcx + 4*rdi + 1]
	imul r9d, ebx, 32897
	mov rcx, qword ptr [rbp - 56]
	imul r8d, r8d, 32897
	shr r9d, 23
	shr r8d, 23
	imul r10d, r10d, 154
	imul ebx, r9d, 102
	add ebx, r10d
	mov r10, qword ptr [rbp - 56]
	mov byte ptr [rcx + 4*rdi + 1], bh
	imul ebx, r8d, 102
	mov rcx, qword ptr [rbp - 56]
	movzx r9d, byte ptr [r10 + 4*rdi + 2]
	mov r10, qword ptr [rbp - 56]
	imul r9d, r9d, 154
	add ebx, r9d
	mov byte ptr [rcx + 4*rdi + 2], bh
	inc rdi
.L9cad5:
	cmp r14, rdi
	jne .L9ca3c
.L9cade:
	add rsp, 456
	pop rbx
	pop r12
	pop r13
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
	.size resize_picture_9aee0, . - resize_picture_9aee0
.endif

// Computes the filter weights for one resize direction.
.ifndef FROM_C_build_resize_filter_9cb00
	.section .text.build_resize_filter_9cb00,"ax",@progbits
	.globl build_resize_filter_9cb00
	.type build_resize_filter_9cb00,@function
build_resize_filter_9cb00:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	vmovsd qword ptr [rbp - 72], xmm0
	vcvtsi2sd xmm0, xmm15, esi
	mov r15, qword ptr [rip + malloc_ptr]
	mov r14, rdi
	mov ebx, edx
	mov r12d, esi
	vdivsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 64], xmm0
	vmaxsd xmm0, xmm0, qword ptr [rip + long_aee840]
	vmovsd qword ptr [rbp - 56], xmm0
	vaddsd xmm0, xmm0, xmm0
	vcvttsd2si eax, xmm0
	lea ecx, [rax + 2]
	mov qword ptr [rbp - 96], rax
	movsxd rax, esi
	movsxd r13, ecx
	mov dword ptr [rdi], ecx
	mov dword ptr [rdi + 4], edx
	mov dword ptr [rdi + 8], 0
	mov dword ptr [rbp - 44], ecx
	imul r13, rax
	shl r13, 2
	mov rdi, r13
	call r15
	mov rcx, r15
	mov rdi, r13
	mov r15, rax
	mov qword ptr [r14 + 16], rax
	call rcx
	mov rcx, rax
	mov qword ptr [r14 + 24], rax
	xor eax, eax
	mov qword ptr [rbp - 112], r14
	test r15, r15
	je .L9ce60
	test rcx, rcx
	je .L9ce60
	mov eax, 1
	test r12d, r12d
	jle .L9ce60
	mov esi, dword ptr [rbp - 44]
	vmovq xmm0, qword ptr [rip + pictures_block_ab6350]
	vmovapd xmm1, xmmword ptr [rip + block_ab58e0]
	vmovsd xmm2, qword ptr [rip + long_aee9c0]
	vmovsd xmm3, qword ptr [rip + long_aee918]
	vmovapd xmm4, xmmword ptr [rip + block_ab8b60]
	vmovsd xmm5, qword ptr [rip + long_aee840]
	vmovss xmm7, dword ptr [rip + int_aedad8]
	vmovsd xmm13, qword ptr [rbp - 72]
	vmovsd xmm14, qword ptr [rbp - 64]
	vmovsd xmm15, qword ptr [rbp - 56]
	mov r8d, r12d
	lea edx, [rbx - 1]
	xor r11d, r11d
	vxorpd xmm6, xmm6, xmm6
	vpxor xmm10, xmm10, xmm10
	xor r13d, r13d
	xor r12d, r12d
	mov qword ptr [rbp - 88], r8
	mov edi, esi
	mov r10d, esi
	mov eax, edi
	shr r10d, 3
	and eax, -8
	shl r10, 5
	mov qword ptr [rbp - 104], rax
	movsxd rax, dword ptr [rbp - 96]
	lea rax, [4*rax + 8]
	mov qword ptr [rbp - 80], rax
	jmp .L9cc56
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L9cc40:
	mov rax, qword ptr [rbp - 80]
.L9cc44:
	inc r12
	add rcx, rax
	add r15, rax
	cmp r12, r8
	je .L9ce5b
.L9cc56:
	vmovq xmm8, r12
	cmp dword ptr [rbp - 96], -1
	vpunpckldq xmm8, xmm8, xmm0
	vsubpd xmm8, xmm8, xmm1
	vshufpd xmm11, xmm8, xmm8, 1
	vaddsd xmm8, xmm11, xmm8
	vaddsd xmm8, xmm8, xmm2
	vfmadd213sd xmm8, xmm14, xmm13
	vaddsd xmm12, xmm8, xmm3
	jl .L9cc44
	vsubsd xmm8, xmm12, xmm15
	xor eax, eax
	vroundsd xmm11, xmm8, xmm8, 11
	vcvttsd2si r8d, xmm8
	vucomisd xmm11, xmm8
	vxorpd xmm11, xmm11, xmm11
	seta al
	xor esi, esi
	sub r8d, eax
	inc r8d
	movsxd r9, r8d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L9ccb0:
	mov r14d, r13d
	lea r13d, [r8 + rsi]
	mov rax, r9
	vcvtsi2sd xmm8, xmm0, r13d
	cmp r13d, edx
	cmovge r13d, edx
	add rax, rsi
	cmovs r13d, r11d
	vsubsd xmm8, xmm8, xmm12
	cmp r13d, ebx
	mov dword ptr [r15 + 4*rsi], r13d
	cmovl ebx, r13d
	cmp r13d, r14d
	cmovle r13d, r14d
	vdivsd xmm8, xmm8, xmm15
	vxorpd xmm9, xmm8, xmm4
	vmaxsd xmm8, xmm9, xmm8
	vsubsd xmm8, xmm5, xmm8
	vmaxsd xmm8, xmm8, xmm6
	vcvtsd2ss xmm8, xmm8, xmm8
	vmovss dword ptr [rcx + 4*rsi], xmm8
	vcvtss2sd xmm8, xmm8, xmm8
	inc rsi
	vaddsd xmm11, xmm11, xmm8
	cmp rdi, rsi
	jne .L9ccb0
	cmp dword ptr [rbp - 44], 8
	mov rax, qword ptr [rbp - 112]
	mov dword ptr [rax + 4], ebx
	mov dword ptr [rax + 8], r13d
	jae .L9cd40
	mov r8, qword ptr [rbp - 88]
	xor eax, eax
	jmp .L9ce45
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9cd40:
	vucomisd xmm11, xmm6
	vmovdqa ymm14, ymmword ptr [rip + pictures_block_aeb800]
	vmovdqa ymm15, ymmword ptr [rip + pictures_block_aed720]
	mov r8, qword ptr [rbp - 88]
	vbroadcastsd ymm12, xmm11
	seta al
	vmovd xmm8, eax
	xor eax, eax
	vpbroadcastb xmm8, xmm8
	vpmovzxwd ymm8, xmm8
	vpslld ymm13, ymm8, 31
	jmp .L9cdc4
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9cd80:
	vpcmpeqq ymm8, ymm14, ymm10
	vpcmpeqq ymm9, ymm15, ymm10
	vpackssdw ymm8, ymm8, ymm9
	vpbroadcastd ymm9, dword ptr [rip + int_aedad8]
	vpermq ymm8, ymm8, 216
	vpand ymm8, ymm8, ymm9
.L9cda3:
	vpbroadcastq ymm9, qword ptr [rip + pictures_long_aee360]
	vmovdqu ymmword ptr [rcx + rax], ymm8
	add rax, 32
	vpaddq ymm14, ymm14, ymm9
	vpaddq ymm15, ymm15, ymm9
	cmp r10, rax
	je .L9ce00
.L9cdc4:
	vucomisd xmm11, xmm6
	jbe .L9cd80
	vmaskmovps ymm8, ymm13, ymmword ptr [rcx + rax]
	vcvtps2pd ymm9, xmm8
	vextractf128 xmm8, ymm8, 1
	vcvtps2pd ymm8, xmm8
	vdivpd ymm9, ymm9, ymm12
	vdivpd ymm8, ymm8, ymm12
	vcvtpd2ps xmm9, ymm9
	vcvtpd2ps xmm8, ymm8
	vinsertf128 ymm8, ymm9, xmm8, 1
	jmp .L9cda3
	.byte 0x0f,0x1f,0x40,0x00
.L9ce00:
	vmovsd xmm13, qword ptr [rbp - 72]
	vmovsd xmm14, qword ptr [rbp - 64]
	vmovsd xmm15, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 104]
	mov rax, rsi
	cmp esi, edi
	jne .L9ce45
	jmp .L9cc40
	nop
.L9ce20:
	vmovss xmm8, dword ptr [rcx + 4*rax]
	vcvtss2sd xmm8, xmm8, xmm8
	vdivsd xmm8, xmm8, xmm11
	vcvtsd2ss xmm12, xmm8, xmm8
.L9ce34:
	vmovss dword ptr [rcx + 4*rax], xmm12
	inc rax
	cmp rdi, rax
	je .L9cc40
.L9ce45:
	vucomisd xmm11, xmm6
	ja .L9ce20
	vmovaps xmm12, xmm7
	test rax, rax
	je .L9ce34
	vxorps xmm12, xmm12, xmm12
	jmp .L9ce34
.L9ce5b:
	mov eax, 1
.L9ce60:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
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
	.size build_resize_filter_9cb00, . - build_resize_filter_9cb00
.endif

// Shrinks an RGB image to RGBA by averaging source pixels.
.ifndef FROM_C_downscale_image_b6d30
	.section .text.downscale_image_b6d30,"ax",@progbits
	.globl downscale_image_b6d30
	.type downscale_image_b6d30,@function
downscale_image_b6d30:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	mov qword ptr [rsp + 8], r9
	mov dword ptr [rsp - 116], ecx
	mov dword ptr [rsp - 60], edx
	mov dword ptr [rsp - 96], esi
	mov dword ptr [rsp - 100], r8d
	test r8d, r8d
	jle .Lb7383
	movsxd rax, dword ptr [rsp - 96]
	mov ecx, dword ptr [rsp - 116]
	vmovdqa xmm2, xmmword ptr [rip + pictures_block_ab6370]
	vmovdqa xmm3, xmmword ptr [rip + pictures_block_ab78e0]
	vmovdqa xmm4, xmmword ptr [rip + pictures_block_ab5f50]
	vmovq xmm5, qword ptr [rip + pictures_long_ab8880]
	vmovq xmm8, qword ptr [rip + pictures_long_ab8890]
	vmovq xmm7, qword ptr [rip + pictures_long_ab76b0]
	mov r8, rdi
	mov qword ptr [rsp - 80], rdi
	lea r9, [rax + 2*rax]
	mov qword ptr [rsp - 40], rax
	lea rax, [rdi + 3]
	mov qword ptr [rsp - 48], rcx
	mov ecx, dword ptr [rsp - 100]
	mov qword ptr [rsp], rax
	mov rax, r9
	mov qword ptr [rsp - 112], r9
	neg rax
	mov qword ptr [rsp + 72], rax
	mov rax, -3
	sub rax, rdi
	mov qword ptr [rsp - 24], rcx
	mov qword ptr [rsp - 8], rax
	xor eax, eax
	jmp .Lb6e00
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb6df0:
	mov rax, qword ptr [rsp - 16]
	cmp rax, qword ptr [rsp - 24]
	je .Lb7383
.Lb6e00:
	mov esi, dword ptr [rsp - 60]
	mov rdi, rax
	mov ecx, dword ptr [rsp - 100]
	mov eax, esi
	imul eax, edi
	cdq
	idiv ecx
	mov qword ptr [rsp - 88], rdi
	mov r11d, eax
	lea rax, [rdi + 1]
	mov qword ptr [rsp - 16], rax
	imul eax, esi
	cdq
	idiv ecx
	lea ecx, [r11 + 1]
	cmp eax, ecx
	cmovg ecx, eax
	cmp dword ptr [rsp - 116], 0
	mov dword ptr [rsp - 92], ecx
	jle .Lb6df0
	mov rcx, qword ptr [rsp - 88]
	imul rcx, qword ptr [rsp - 48]
	mov eax, dword ptr [rsp - 92]
	movsxd rdx, r11d
	xor edi, edi
	mov qword ptr [rsp + 24], rdx
	sub eax, r11d
	mov dword ptr [rsp - 56], eax
	mov qword ptr [rsp - 88], rcx
	mov rcx, qword ptr [rsp - 40]
	imul rcx, rdx
	mov qword ptr [rsp + 16], rcx
	jmp .Lb6ec7
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb6e80:
	mov edi, dword ptr [rsp - 52]
	xor edx, edx
	mov rsi, qword ptr [rsp + 40]
	add rsi, qword ptr [rsp - 88]
	div edi
	mov rcx, qword ptr [rsp + 8]
	xor edx, edx
	mov byte ptr [rcx + 4*rsi], al
	mov eax, ebx
	div edi
	xor edx, edx
	mov byte ptr [rcx + 4*rsi + 1], al
	mov eax, r11d
	div edi
	mov byte ptr [rcx + 4*rsi + 2], al
	mov byte ptr [rcx + 4*rsi + 3], -1
	mov rcx, qword ptr [rsp + 32]
	mov rdi, rcx
	cmp rcx, qword ptr [rsp - 48]
	je .Lb6df0
.Lb6ec7:
	mov esi, dword ptr [rsp - 96]
	mov ecx, dword ptr [rsp - 116]
	mov eax, esi
	imul eax, edi
	cdq
	idiv ecx
	mov qword ptr [rsp + 40], rdi
	mov r11d, eax
	lea rax, [rdi + 1]
	mov qword ptr [rsp + 32], rax
	imul eax, esi
	cdq
	idiv ecx
	lea ecx, [r11 + 1]
	movsxd rdx, r11d
	mov rdi, qword ptr [rsp]
	mov r13, qword ptr [rsp + 24]
	mov qword ptr [rsp + 64], rdx
	cmp eax, ecx
	cmovg ecx, eax
	xor r10d, r10d
	xor ebx, ebx
	sub ecx, r11d
	xor r11d, r11d
	mov eax, ecx
	imul eax, dword ptr [rsp - 56]
	mov qword ptr [rsp + 104], rcx
	mov dword ptr [rsp - 52], eax
	lea eax, [rcx + 2*rcx]
	movsxd rcx, eax
	mov rax, qword ptr [rsp + 16]
	mov qword ptr [rsp + 48], rcx
	add rax, rdx
	mov rdx, qword ptr [rsp - 8]
	lea rax, [rax + 2*rax]
	lea r15, [rax + r8]
	lea r14, [rdi + rax]
	lea rsi, [r15 + rcx]
	mov qword ptr [rsp + 96], r15
	mov qword ptr [rsp + 80], r14
	sub rdx, rax
	xor eax, eax
	mov qword ptr [rsp + 88], rsi
	mov qword ptr [rsp - 72], rdx
	jmp .Lb6fb4
.Lb6f66:
	vmovdqa xmm2, xmmword ptr [rip + pictures_block_ab6370]
	vmovdqa xmm3, xmmword ptr [rip + pictures_block_ab78e0]
	vmovdqa xmm4, xmmword ptr [rip + pictures_block_ab5f50]
	mov r8, qword ptr [rsp - 80]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb6f90:
	mov r9, qword ptr [rsp - 112]
.Lb6f95:
	sub qword ptr [rsp - 72], r9
	inc r13
	inc r10
	add rsi, r9
	add r14, r9
	add r15, r9
	cmp dword ptr [rsp - 92], r13d
	je .Lb6e80
.Lb6fb4:
	cmp rsi, r14
	mov r12, r14
	mov rcx, r9
	mov rdx, qword ptr [rsp + 88]
	cmova r12, rsi
	imul rcx, r10
	add rdx, rcx
	add rcx, qword ptr [rsp + 80]
	cmp rdx, rcx
	cmova rcx, rdx
	mov rdx, qword ptr [rsp + 72]
	xor edi, edi
	imul rdx, r10
	sub rdx, qword ptr [rsp + 96]
	lea rdx, [rdx + rcx - 3]
	movabs rcx, -6148914691236517205
	test rdx, rdx
	setne dil
	sub rdx, rdi
	mulx rcx, rcx, rcx
	cmp dword ptr [rsp + 104], 0
	jle .Lb6f90
	mov rdx, r13
	imul rdx, qword ptr [rsp - 40]
	shr rcx
	add rdx, qword ptr [rsp + 64]
	lea rbp, [rdx + 2*rdx]
	lea rdx, [rdi + rcx + 1]
	add rbp, r8
	cmp rdx, 4
	jae .Lb7040
	mov rcx, rbp
.Lb7034:
	mov r9, qword ptr [rsp - 112]
	jmp .Lb734b
	.byte 0x66,0x90
.Lb7040:
	mov r9, rdi
	inc rdi
	mov qword ptr [rsp - 32], rdx
	neg r9
	mov qword ptr [rsp + 56], r9
	cmp rdx, 16
	jae .Lb7061
	xor r8d, r8d
	jmp .Lb7267
.Lb7061:
	vmovd xmm10, eax
	mov rax, qword ptr [rsp - 72]
	mov r8, rdx
	vmovd xmm11, r11d
	vmovd xmm3, ebx
	movabs rcx, 9223372036854775792
	vpxor xmm14, xmm14, xmm14
	vpxor xmm13, xmm13, xmm13
	vpxor xmm12, xmm12, xmm12
	and r8, rcx
	mov rcx, r15
	lea rdx, [r12 + rax]
	movabs rax, -6148914691236517205
	add rdx, r9
	mulx rax, rax, rax
	shr rax
	add rax, rdi
	and rax, -16
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb70c0:
	vmovq xmm15, qword ptr [rcx + 16]
	vmovdqu xmm1, xmmword ptr [rcx]
	vmovq xmm6, qword ptr [rip + pictures_long_ab7320]
	vmovdqu ymmword ptr [rsp + 160], ymm3
	vmovdqu xmm2, xmmword ptr [rcx + 24]
	vmovdqa xmm9, xmm7
	vpshufb xmm0, xmm15, xmm5
	vpshufb xmm3, xmm1, xmm8
	vpshufb xmm4, xmm1, xmm6
	vpshufb xmm6, xmm2, xmm6
	vpor xmm0, xmm3, xmm0
	vpshufb xmm3, xmm15, xmm7
	vmovdqa xmm7, xmm5
	vmovdqa xmmword ptr [rsp + 112], xmm0
	vpor xmm0, xmm4, xmm3
	vmovq xmm3, qword ptr [rip + pictures_long_ab6770]
	vmovdqa xmmword ptr [rsp + 128], xmm0
	vmovq xmm0, qword ptr [rip + pictures_long_ab7cd0]
	vpshufb xmm4, xmm15, xmm3
	vpshufb xmm1, xmm1, xmm0
	vpor xmm1, xmm1, xmm4
	vmovq xmm4, qword ptr [rcx + 40]
	add rcx, 48
	add rax, -16
	vmovdqa xmmword ptr [rsp + 144], xmm1
	vpmovzxbd ymm1, qword ptr [rsp + 112]
	vpshufb xmm15, xmm4, xmm5
	vpshufb xmm5, xmm2, xmm8
	vpshufb xmm2, xmm2, xmm0
	vpor xmm5, xmm15, xmm5
	vpshufb xmm15, xmm4, xmm9
	vpshufb xmm4, xmm4, xmm3
	vmovdqu ymm3, ymmword ptr [rsp + 160]
	vpaddd ymm10, ymm10, ymm1
	vpor xmm2, xmm2, xmm4
	vpmovzxbd ymm4, xmm5
	vpor xmm6, xmm15, xmm6
	vmovdqa xmm5, xmm7
	vmovdqa xmm7, xmm9
	vpmovzxbd ymm1, xmm6
	vpaddd ymm12, ymm12, ymm4
	vpmovzxbd ymm4, qword ptr [rsp + 128]
	vpaddd ymm13, ymm13, ymm1
	vpmovzxbd ymm1, xmm2
	vpaddd ymm14, ymm14, ymm1
	vpaddd ymm3, ymm3, ymm4
	vpmovzxbd ymm4, qword ptr [rsp + 144]
	vpaddd ymm11, ymm11, ymm4
	jne .Lb70c0
	vpaddd ymm0, ymm14, ymm11
	mov rdx, qword ptr [rsp - 32]
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd r11d, xmm0
	vpaddd ymm0, ymm13, ymm3
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd ebx, xmm0
	vpaddd ymm0, ymm12, ymm10
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd eax, xmm0
	cmp rdx, r8
	je .Lb6f66
	vmovdqa xmm2, xmmword ptr [rip + pictures_block_ab6370]
	vmovdqa xmm3, xmmword ptr [rip + pictures_block_ab78e0]
	vmovdqa xmm4, xmmword ptr [rip + pictures_block_ab5f50]
	test dl, 12
	je .Lb7372
.Lb7267:
	add r12, qword ptr [rsp - 72]
	movabs rcx, 9223372036854775792
	vmovd xmm9, eax
	movabs rax, -6148914691236517205
	vmovd xmm11, r11d
	vmovd xmm10, ebx
	add r12, qword ptr [rsp + 56]
	lea r9, [rcx + 12]
	and r9, rdx
	lea rcx, [r9 + 2*r9]
	add rcx, rbp
	mov rdx, r12
	mulx rax, rax, rax
	shr rax
	add rdi, rax
	lea rax, [r8 + 2*r8]
	and rdi, -4
	add rax, r15
	sub r8, rdi
	.byte 0x0f,0x1f,0x40,0x00
.Lb72c0:
	vmovq xmm0, qword ptr [rax]
	vpinsrd xmm0, xmm0, dword ptr [rax + 8], 2
	add rax, 12
	add r8, 4
	vpshufb xmm1, xmm0, xmm2
	vpshufb xmm6, xmm0, xmm3
	vpshufb xmm0, xmm0, xmm4
	vpaddd xmm9, xmm9, xmm1
	vpaddd xmm10, xmm10, xmm6
	vpaddd xmm11, xmm11, xmm0
	jne .Lb72c0
	vpshufd xmm0, xmm11, 238
	mov r8, qword ptr [rsp - 80]
	vpaddd xmm0, xmm11, xmm0
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd r11d, xmm0
	vpshufd xmm0, xmm10, 238
	vpaddd xmm0, xmm10, xmm0
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd ebx, xmm0
	vpshufd xmm0, xmm9, 238
	vpaddd xmm0, xmm9, xmm0
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd eax, xmm0
	cmp qword ptr [rsp - 32], r9
	mov r9, qword ptr [rsp - 112]
	je .Lb6f95
.Lb734b:
	add rbp, qword ptr [rsp + 48]
.Lb7350:
	movzx edx, byte ptr [rcx]
	movzx r12d, byte ptr [rcx + 1]
	movzx edi, byte ptr [rcx + 2]
	add rcx, 3
	add eax, edx
	add ebx, r12d
	add r11d, edi
	cmp rcx, rbp
	jb .Lb7350
	jmp .Lb6f95
.Lb7372:
	lea rcx, [r8 + 2*r8]
	mov r8, qword ptr [rsp - 80]
	add rcx, rbp
	jmp .Lb7034
.Lb7383:
	add rsp, 200
	pop rbx
	pop r12
	pop r13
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
	.size downscale_image_b6d30, . - downscale_image_b6d30
.endif

// Scales a fetched picture into a player's avatar slot and schedules a retry if it failed.
.ifndef FROM_C_store_player_avatar_d7980
	.section .text.store_player_avatar_d7980,"ax",@progbits
	.globl store_player_avatar_d7980
	.type store_player_avatar_d7980,@function
store_player_avatar_d7980:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	test rsi, rsi
	mov qword ptr [rbp - 88], rdi
	mov qword ptr [rbp - 56], r8
	setne al
	test edx, edx
	setg dil
	test ecx, ecx
	setg r8b
	and r8b, dil
	and r8b, al
	mov byte ptr [rbp - 41], r8b
	cmp r8b, 1
	jne .Ld7b81
	cmp edx, ecx
	mov edi, ecx
	mov r8d, edx
	cmovb edi, edx
	shl r8, 2
	sub edx, edi
	sub ecx, edi
	mov dword ptr [rbp - 48], edi
	mov qword ptr [rbp - 64], r8
	mov eax, edx
	mov edi, ecx
	shr eax, 31
	shr edi, 31
	add eax, edx
	add edi, ecx
	sar eax
	sar edi
	cdqe
	movsxd rcx, edi
	lea rax, [rsi + 4*rax + 3]
	xor esi, esi
	mov qword ptr [rbp - 80], rcx
	mov qword ptr [rbp - 72], rax
	.byte 0x66,0x90
.Ld7a00:
	mov edx, dword ptr [rbp - 48]
	mov eax, edx
	imul eax, esi
	lea ecx, [rax + 63]
	test eax, eax
	cmovns ecx, eax
	lea rax, [rsi + 1]
	mov qword ptr [rbp - 96], rax
	imul eax, edx
	sar ecx, 6
	movsxd r15, ecx
	mov rcx, qword ptr [rbp - 80]
	lea edx, [rax + 63]
	test eax, eax
	cmovns edx, eax
	shl rsi, 8
	add rsi, qword ptr [rbp - 56]
	sar edx, 6
	movsxd rax, edx
	mov qword ptr [rbp - 136], rax
	lea rax, [rcx + r15]
	imul rax, qword ptr [rbp - 64]
	mov qword ptr [rbp - 112], rsi
	xor esi, esi
	add rax, qword ptr [rbp - 72]
	mov qword ptr [rbp - 104], rax
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Ld7a60:
	mov edx, dword ptr [rbp - 48]
	mov qword ptr [rbp - 128], rsi
	mov r13, r15
	mov eax, edx
	imul eax, esi
	lea ecx, [rax + 63]
	test eax, eax
	cmovns ecx, eax
	lea rax, [rsi + 1]
	mov qword ptr [rbp - 120], rax
	imul eax, edx
	sar ecx, 6
	movsxd rdx, ecx
	lea esi, [rax + 63]
	test eax, eax
	cmovns esi, eax
	mov rax, qword ptr [rbp - 104]
	xor edi, edi
	xor ecx, ecx
	xor r10d, r10d
	sar esi, 6
	movsxd r14, esi
	xor esi, esi
	lea r8, [rax + 4*rdx]
	inc rdx
	xor eax, eax
	.byte 0x0f,0x1f,0x40,0x00
.Ld7ab0:
	mov r12d, r10d
	xor r11d, r11d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld7ac0:
	movzx r10d, byte ptr [r8 + 4*r11 - 3]
	movzx ebx, byte ptr [r8 + 4*r11]
	add eax, r10d
	movzx r10d, byte ptr [r8 + 4*r11 - 2]
	add ecx, ebx
	add edi, r10d
	movzx r10d, byte ptr [r8 + 4*r11 - 1]
	add esi, r10d
	lea r10, [rdx + r11]
	cmp r10, r14
	setl r10b
	inc r11
	sete r9b
	or r9b, r10b
	jne .Ld7ac0
	inc r13
	cmp r13, qword ptr [rbp - 136]
	lea r10d, [r12 + r11]
	setl r9b
	cmp r13, r15
	sete bl
	add r8, qword ptr [rbp - 64]
	or bl, r9b
	test bl, bl
	jne .Ld7ab0
	add r12d, r11d
	xor edx, edx
	div r12d
	mov r8, qword ptr [rbp - 112]
	mov r9, qword ptr [rbp - 128]
	xor edx, edx
	mov byte ptr [r8 + 4*r9], al
	mov eax, edi
	div r12d
	xor edx, edx
	mov byte ptr [r8 + 4*r9 + 1], al
	mov eax, esi
	div r12d
	xor edx, edx
	mov byte ptr [r8 + 4*r9 + 2], al
	mov eax, ecx
	div r12d
	mov rcx, qword ptr [rbp - 120]
	mov rsi, rcx
	mov byte ptr [r8 + 4*r9 + 3], al
	cmp rcx, 64
	jne .Ld7a60
	mov rsi, qword ptr [rbp - 96]
	cmp rsi, 64
	jne .Ld7a00
	mov rdi, qword ptr [rbp - 56]
	mov esi, 64
	call round_avatar_corners
.Ld7b81:
	lea r15, [rip + online_state_lock_v1003]
	mov rdi, r15
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov rbx, qword ptr [rip + strncmp_ptr]
	movabs r12, 4835703278458516699
	mov r13d, 2000
	xor r14d, r14d
	jmp .Ld7c30
.Ld7bb0:
	mov edi, 4
	lea rsi, [rbp - 152]
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, r12
	imul rax, qword ptr [rbp - 152], 1000
	mov edi, 5
	mulx rcx, rcx, qword ptr [rbp - 144]
	mov edx, dword ptr [r14 + r15 + 100]
	mov esi, edx
	shr rcx, 18
	cmp dl, 5
	cmovae edx, edi
	shlx rdx, r13, rdx
	add rdx, rax
	add rdx, rcx
	cmp sil, -1
	setne al
	mov qword ptr [r14 + r15 + 136], rdx
	add al, sil
	mov byte ptr [r14 + r15 + 100], al
	mov byte ptr [r14 + r15 + 99], 0
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld7c20:
	add r14, 16448
	cmp r14, 526336
	je .Ld7cab
.Ld7c30:
	movzx eax, byte ptr [r14 + r15 + 99]
	or eax, 2
	cmp eax, 3
	jne .Ld7c20
	mov rdi, qword ptr [rbp - 88]
	lea rsi, [r14 + r15 + 116]
	mov edx, 12
	call rbx
	test eax, eax
	jne .Ld7c20
	cmp byte ptr [rbp - 41], 0
	je .Ld7bb0
	mov rsi, qword ptr [rbp - 56]
	lea rdi, [r14 + r15 + 160]
	mov edx, 16384
	call qword ptr [rip + memcpy_ptr]
	mov eax, dword ptr [rip + pictures_int_35f967c]
	inc eax
	mov dword ptr [rip + pictures_int_35f967c], eax
	mov dword ptr [r14 + r15 + 108], eax
	mov byte ptr [r14 + r15 + 99], 2
	movzx esi, byte ptr [r14 + r15 + 100]
	test esi, esi
	je .Ld7c20
	inc esi
	lea rdi, [rip + aVi2getherAPlay]
	xor eax, eax
	call log_printf_7eef0
	jmp .Ld7c20
.Ld7cab:
	lea rdi, [rip + online_state_lock_v1003]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	add rsp, 120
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
	.size store_player_avatar_d7980, . - store_player_avatar_d7980
.endif

// Softens the alpha of a square picture's corners with a radius of one fifth of its side.
.ifndef FROM_C_round_avatar_corners
	.section .text.round_avatar_corners,"ax",@progbits
	.globl round_avatar_corners
	.type round_avatar_corners,@function
round_avatar_corners:
	vcvtsi2ss xmm1, xmm15, esi
	vdivss xmm0, xmm1, dword ptr [rip + pictures_int_aedfcc]
	vmovss xmm3, dword ptr [rip + int_aedd28]
	vmovss xmm4, dword ptr [rip + int_aeddd0]
	vmovss xmm6, dword ptr [rip + int_aedad8]
	vmovd xmm7, dword ptr [rip + block_ab7310]
	mov eax, esi
	xor edx, edx
	vxorps xmm5, xmm5, xmm5
	xor esi, esi
	lea rcx, [4*rax]
	vaddss xmm2, xmm0, dword ptr [rip + int_aedc74]
	vsubss xmm1, xmm1, xmm0
	vmulss xmm2, xmm2, xmm2
	jmp .Ld8d1f
.Ld8d10:
	inc rsi
	add rdx, rcx
	cmp rsi, rax
	je .Ld8e34
.Ld8d1f:
	test rsi, rsi
	js .Ld8d30
	vcvtsi2ss xmm8, xmm15, rsi
	jmp .Ld8d4a
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Ld8d30:
	mov r9d, esi
	mov r8, rsi
	shr r8
	and r9d, 1
	or r9, r8
	vcvtsi2ss xmm8, xmm15, r9
	vaddss xmm8, xmm8, xmm8
.Ld8d4a:
	vaddss xmm9, xmm8, xmm3
	vsubss xmm8, xmm0, xmm8
	vucomiss xmm9, xmm1
	vaddss xmm8, xmm8, xmm4
	seta r9b
	vucomiss xmm0, xmm9
	seta r8b
	ja .Ld8d6e
	vsubss xmm8, xmm9, xmm1
.Ld8d6e:
	vmulss xmm9, xmm8, xmm8
	or r8b, r9b
	mov r9, rdx
	xor r10d, r10d
	jmp .Ld8dc0
.Ld8d7e:
	mov r11d, r9d
	vbroadcastss xmm10, xmm10
	and r11d, -4
	vpmovzxbd xmm11, dword ptr [rdi + r11]
	vcvtdq2ps xmm11, xmm11
	vmulps xmm10, xmm10, xmm11
	vcvttps2dq xmm10, xmm10
	vpshufb xmm10, xmm10, xmm7
	vmovd dword ptr [rdi + r11], xmm10
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Ld8db0:
	inc r10
	add r9, 4
	cmp rax, r10
	je .Ld8d10
.Ld8dc0:
	vcvtsi2ss xmm10, xmm15, r10d
	vaddss xmm11, xmm10, xmm3
	vucomiss xmm0, xmm11
	jbe .Ld8de0
	vsubss xmm10, xmm0, xmm10
	vaddss xmm10, xmm10, xmm4
	jmp .Ld8def
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Ld8de0:
	vucomiss xmm11, xmm1
	vxorps xmm10, xmm10, xmm10
	jbe .Ld8def
	vsubss xmm10, xmm11, xmm1
.Ld8def:
	test r8b, r8b
	je .Ld8db0
	vucomiss xmm10, xmm5
	jbe .Ld8db0
	vucomiss xmm8, xmm5
	jbe .Ld8db0
	vfmadd213ss xmm10, xmm10, xmm9
	vucomiss xmm10, xmm2
	jbe .Ld8db0
	vsqrtss xmm11, xmm10, xmm10
	vxorps xmm10, xmm10, xmm10
	vucomiss xmm11, xmm0
	jae .Ld8d7e
	vsubss xmm10, xmm0, xmm11
	vucomiss xmm6, xmm10
	ja .Ld8d7e
	jmp .Ld8db0
.Ld8e34:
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
	.size round_avatar_corners, . - round_avatar_corners
.endif

// Decodes a received JPEG cover into the icon buffer and logs the result.
.ifndef FROM_C_set_airplay_cover_art
	.section .text.set_airplay_cover_art,"ax",@progbits
	.globl set_airplay_cover_art
	.type set_airplay_cover_art,@function
set_airplay_cover_art:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r15d, esi
	mov r14, rdi
	lea rsi, [rbp - 64]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	mov rax, qword ptr [rbp - 64]
	movabs rdx, 4835703278458516699
	mov qword ptr [rbp - 72], rax
	mulx r12, r12, qword ptr [rbp - 56]
	test r14, r14
	je .Leffee
	lea rcx, [rip + pictures_data_53b01c0]
	mov rdi, r14
	mov esi, r15d
	mov edx, 128
	mov dword ptr [rbp - 44], r15d
	.byte 0x67,0xe8,0x51,0xfd,0x00,0x00
	lea rdi, [rip + media_audio_lock]
	mov r15d, eax
	call qword ptr [rip + pthread_mutex_lock_ptr]
	xor r13d, r13d
	test r15d, r15d
	je .Lf0005
	xor ebx, ebx
	mov r13d, r15d
	jmp .Lf0020
.Leffee:
	lea rdi, [rip + media_audio_lock]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov r13d, 1
	xor ebx, ebx
	jmp .Lf0024
.Lf0005:
	lea rdi, [rip + data_53c01c0]
	lea rsi, [rip + pictures_data_53b01c0]
	mov edx, 65536
	call qword ptr [rip + memcpy_ptr]
	mov bl, 1
.Lf0020:
	mov r15d, dword ptr [rbp - 44]
.Lf0024:
	mov eax, dword ptr [rip + cover_art_serial]
	lea rdi, [rip + media_audio_lock]
	lea ecx, [rax + 1]
	cmp ecx, 1
	adc eax, 1
	mov dword ptr [rip + cover_art_serial], eax
	movzx eax, bl
	mov dword ptr [rip + cover_art_size], eax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	test r14, r14
	je .Lf00c3
	shr r12, 18
	cmp r13d, -2
	lea rax, [rip + aUnsupportedJpe]
	lea rcx, [rip + aNotDecodableIc]
	lea r14, [rip + aDecoded]
	lea rsi, [rbp - 64]
	mov edi, 4
	cmove rcx, rax
	test bl, bl
	cmove r14, rcx
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	mov eax, dword ptr [rbp - 64]
	lea rdi, [rip + aAirplayCoverDB]
	mov esi, r15d
	mulx rcx, rcx, qword ptr [rbp - 56]
	sub eax, dword ptr [rbp - 72]
	mov rdx, r14
	imul eax, eax, 1000
	shr rcx, 18
	sub ecx, r12d
	add ecx, eax
	xor eax, eax
	call write_airplay_logf
.Lf00c3:
	add rsp, 40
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
	.size set_airplay_cover_art, . - set_airplay_cover_art
.endif

// Finds the cover of a song or folder and decodes it.
.ifndef FROM_C_load_song_cover_art
	.section .text.load_song_cover_art,"ax",@progbits
	.globl load_song_cover_art
	.type load_song_cover_art,@function
load_song_cover_art:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 856
	vxorps xmm0, xmm0, xmm0
	mov r14d, esi
	mov r15, rdi
	lea rsi, [rbp - 56]
	mov edi, 4
	mov rbx, rdx
	mov dword ptr [rbp - 80], 0
	mov qword ptr [rbp - 64], 0
	vmovups ymmword ptr [rbp - 528], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 176], ymm0
	vmovups ymmword ptr [rbp - 208], ymm0
	vmovups ymmword ptr [rbp - 240], ymm0
	vmovups ymmword ptr [rbp - 272], ymm0
	vmovups ymmword ptr [rbp - 304], ymm0
	vmovups ymmword ptr [rbp - 336], ymm0
	vmovups ymmword ptr [rbp - 368], ymm0
	vmovups ymmword ptr [rbp - 400], ymm0
	vmovups ymmword ptr [rbp - 432], ymm0
	vmovups ymmword ptr [rbp - 464], ymm0
	vmovups ymmword ptr [rbp - 496], ymm0
	vmovups ymmword ptr [rbp - 544], ymm0
	vmovups ymmword ptr [rbp - 576], ymm0
	vmovups ymmword ptr [rbp - 608], ymm0
	vmovups ymmword ptr [rbp - 640], ymm0
	vmovups ymmword ptr [rbp - 672], ymm0
	vmovups ymmword ptr [rbp - 704], ymm0
	vmovups ymmword ptr [rbp - 736], ymm0
	vmovups ymmword ptr [rbp - 768], ymm0
	vmovups ymmword ptr [rbp - 800], ymm0
	vmovups ymmword ptr [rbp - 832], ymm0
	vmovups ymmword ptr [rbp - 864], ymm0
	vmovups ymmword ptr [rbp - 896], ymm0
	vzeroupper
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	mov r13, qword ptr [rbp - 56]
	mulx r12, r12, qword ptr [rbp - 48]
	test r15, r15
	je .Lf4abb
	lea rdx, [rip + aSS]
	lea rdi, [rbp - 896]
	mov esi, 400
	mov rcx, r15
	mov r8, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	lea rcx, [rbp - 496]
	mov r8d, 420
	mov rdi, r15
	mov esi, r14d
	mov rdx, rbx
	.byte 0x67,0xe8,0x77,0x4d,0x02,0x00
	test eax, eax
	je .Lf4ac5
	lea rsi, [rip + pictures_byte_54a1410]
	lea rdi, [rbp - 496]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lf4c3f
	lea rdi, [rbp - 496]
	lea rdx, [rbp - 56]
	mov esi, 16777216
	mov qword ptr [rbp - 56], 0
	call read_small_file
	test rax, rax
	je .Lf4acc
	mov rsi, qword ptr [rbp - 56]
	lea rdx, [rip + song_cover_icon]
	mov rdi, rax
	mov r14, rax
	call decode_picture_to_icon
	mov rdi, r14
	mov ebx, eax
	call qword ptr [rip + free_ptr]
	cmp ebx, -3
	je .Lf4ada
	test ebx, ebx
	je .Lf4b73
	cmp ebx, -2
	jne .Lf4ad1
	lea rdx, [rip + aUnsupportedJpe]
	jmp .Lf4ae1
.Lf4abb:
	mov ebx, 4294967292
	jmp .Lf4b73
.Lf4ac5:
	mov ebx, 4294967292
	jmp .Lf4af6
.Lf4acc:
	mov ebx, 4294967292
.Lf4ad1:
	lea rdx, [rip + aNotReadableIco]
	jmp .Lf4ae1
.Lf4ada:
	lea rdx, [rip + aOver2048x2048O]
.Lf4ae1:
	lea rdi, [rip + aPlayerCoverSS]
	lea rsi, [rbp - 496]
	xor eax, eax
	call write_airplay_logf
.Lf4af6:
	lea r14, [rbp - 496]
	lea rdx, [rip + aTagS]
	lea rcx, [rbp - 896]
	mov esi, 420
	xor eax, eax
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rip + pictures_byte_54a1410]
	mov rdi, r14
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lf4c3f
	lea rdi, [rbp - 896]
	lea rdx, [rbp - 64]
	mov esi, 16777216
	.byte 0x67,0xe8,0x07,0x4f,0x02,0x00
	test rax, rax
	je .Lf4c51
	mov rsi, qword ptr [rbp - 64]
	lea rdx, [rip + song_cover_icon]
	mov rdi, rax
	mov r14, rax
	call decode_picture_to_icon
	mov rdi, r14
	mov ebx, eax
	call qword ptr [rip + free_ptr]
.Lf4b73:
	movzx r14d, byte ptr [rbp - 496]
.Lf4b7b:
	movzx eax, byte ptr [rip + pictures_byte_54a1410]
	or al, r14b
	je .Lf4c3f
	test r14b, r14b
	lea rdi, [rip + pictures_byte_54a1410]
	lea rsi, [rbp - 496]
	setne r15b
	call qword ptr [rip + strcpy_ptr]
	test ebx, ebx
	sete al
	and al, r15b
	movzx eax, al
	mov dword ptr [rip + has_song_cover_art], eax
	test r14b, r14b
	je .Lf4c2a
	shr r12, 18
	add ebx, 3
	cmp ebx, 3
	ja .Lf4bd7
	mov eax, ebx
	lea rcx, [rip + pointer_a3a6b0]
	mov rbx, qword ptr [rcx + 8*rax]
	jmp .Lf4bde
.Lf4bd7:
	lea rbx, [rip + aNotReadableIco]
.Lf4bde:
	lea rsi, [rbp - 56]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	mov eax, dword ptr [rbp - 56]
	lea rdi, [rip + aPlayerCoverSSD]
	lea rsi, [rbp - 496]
	mulx rcx, rcx, qword ptr [rbp - 48]
	mov rdx, rbx
	sub eax, r13d
	imul eax, eax, 1000
	shr rcx, 18
	sub ecx, r12d
	add ecx, eax
	xor eax, eax
	call write_airplay_logf
.Lf4c2a:
	mov eax, dword ptr [rip + song_cover_art_result]
	lea ecx, [rax + 1]
	cmp ecx, 1
	adc eax, 1
	mov dword ptr [rip + song_cover_art_result], eax
.Lf4c3f:
	add rsp, 856
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf4c51:
	mov byte ptr [rbp - 496], 0
	xor r14d, r14d
	jmp .Lf4b7b
	.size load_song_cover_art, . - load_song_cover_art
.endif

// Decodes a PNG or JPEG and scales it to a 128 pixel icon.
.ifndef FROM_C_decode_picture_to_icon
	.section .text.decode_picture_to_icon,"ax",@progbits
	.globl decode_picture_to_icon
	.type decode_picture_to_icon,@function
decode_picture_to_icon:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 112
	mov rbx, rdx
	mov rdx, rsi
	mov rsi, rdi
	cmp rdx, 9
	jl .Lf5092
	cmp dword ptr [rsi], 1196314761
	je .Lf50ad
.Lf5092:
	mov rdi, rsi
	mov esi, edx
	mov edx, 128
	mov rcx, rbx
	add rsp, 112
	pop rbx
	pop r14
	pop rbp
	jmp decode_jpeg_thumbnail
	nop
.Lf50ad:
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 128]
	mov qword ptr [rbp - 32], 0
	vmovups ymmword ptr [rbp - 128], ymm0
	vmovups ymmword ptr [rbp - 64], ymm0
	vmovups ymmword ptr [rbp - 96], ymm0
	mov dword ptr [rbp - 120], 1
	vzeroupper
	.byte 0x67,0xe8,0x24,0xd2,0x04,0x00
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	je .Lf516c
	mov eax, dword ptr [rbp - 116]
	mov ecx, dword ptr [rbp - 112]
	cmp eax, 2049
	setb dl
	cmp ecx, 2049
	setb sil
	and sil, dl
	cmp sil, 1
	jne .Lf515d
	imul eax, ecx
	lea edi, [rax + 2*rax]
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .Lf515d
	lea rsi, [rip + pictures_data_3480364]
	lea rdi, [rbp - 128]
	mov rdx, rax
	xor ecx, ecx
	xor r8d, r8d
	mov r14, rax
	mov dword ptr [rbp - 108], 2
	.byte 0x67,0xe8,0xe0,0xd2,0x04,0x00
	test eax, eax
	je .Lf5175
	mov esi, dword ptr [rbp - 116]
	mov edx, dword ptr [rbp - 112]
	mov rdi, r14
	mov ecx, 128
	mov r8, rbx
	.byte 0x67,0xe8,0x15,0xac,0x00,0x00
	jmp .Lf516c
.Lf515d:
	lea rdi, [rbp - 128]
	.byte 0x67,0xe8,0x29,0xb3,0x04,0x00
	mov eax, 4294967293
.Lf516c:
	add rsp, 112
	pop rbx
	pop r14
	pop rbp
	ret
.Lf5175:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
	mov eax, 4294967295
	jmp .Lf516c
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size decode_picture_to_icon, . - decode_picture_to_icon
.endif

// Decodes a baseline JPEG into an RGB picture.
.ifndef FROM_C_decode_jpeg
	.section .text.decode_jpeg,"ax",@progbits
	.globl decode_jpeg
	.type decode_jpeg,@function
decode_jpeg:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov r12d, esi
	mov r14, rdi
	mov edi, 1
	mov esi, 4464
	mov rbx, r8
	mov r15, rcx
	mov qword ptr [rbp - 160], rdx
	call qword ptr [rip + calloc_ptr]
	test rax, rax
	je .Lfee79
	vmovss xmm0, dword ptr [rip + jpeg_dct_table]
	vxorps xmm1, xmm1, xmm1
	mov r13, rax
	mov qword ptr [rbp - 168], rbx
	vucomiss xmm0, xmm1
	jne .Lfee17
	jp .Lfee17
	vmovaps ymm1, ymmword ptr [rip + pictures_block_aea580]
	vmovaps ymm2, ymmword ptr [rip + pictures_block_ae7d20]
	vmovaps ymm0, ymmword ptr [rip + pictures_block_aeae20]
	vmovaps ymmword ptr [rip + pictures_block_54b12c0], ymm1
	vmovaps ymm1, ymmword ptr [rip + pictures_block_ae8260]
	vmovaps ymmword ptr [rip + pictures_block_54b12a0], ymm2
	vmovaps ymm2, ymmword ptr [rip + pictures_block_aeb4e0]
	vmovaps ymmword ptr [rip + pictures_block_54b12e0], ymm0
	vmovaps ymmword ptr [rip + pictures_block_54b1280], ymm1
	vmovaps ymm1, ymmword ptr [rip + pictures_block_aea040]
	vmovaps ymmword ptr [rip + pictures_block_54b1260], ymm2
	vmovaps ymm2, ymmword ptr [rip + pictures_block_aecba0]
	vmovaps ymmword ptr [rip + pictures_block_54b1240], ymm1
	vbroadcastss ymm1, dword ptr [rip + pictures_int_aedd30]
	vmovaps ymmword ptr [rip + pictures_block_54b1220], ymm2
	vmovaps ymmword ptr [rip + jpeg_dct_table], ymm1
.Lfee17:
	mov ebx, 4294967295
	mov qword ptr [r13], r14
	mov dword ptr [r13 + 8], r12d
	cmp r12d, 4
	jl .Lfee30
	cmp byte ptr [r14], -1
	je .Lfee98
.Lfee30:
	xor r15d, r15d
.Lfee33:
	mov rdi, qword ptr [r13 + 4328]
	mov r14, qword ptr [rip + free_ptr]
	vzeroupper
	call r14
	mov rdi, qword ptr [r13 + 4376]
	call r14
	mov rdi, qword ptr [r13 + 4424]
	call r14
	mov rdi, r13
	call r14
	mov rax, qword ptr [rbp - 168]
	mov dword ptr [rax], ebx
	test ebx, ebx
	je .Lfee83
	mov rdi, r15
	call qword ptr [rip + free_ptr]
	jmp .Lfee7f
.Lfee79:
	mov dword ptr [rbx], 4294967293
.Lfee7f:
	xor eax, eax
	jmp .Lfee86
.Lfee83:
	mov rax, r15
.Lfee86:
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lfee98:
	mov qword ptr [rbp - 136], r15
	xor r15d, r15d
	cmp byte ptr [r14 + 1], -40
	jne .Lfee33
	mov r10d, r12d
	lea rax, [r13 + 4300]
	lea rcx, [r13 + 4328]
	lea r8, [r13 + 28]
	lea r9, [r14 + 1]
	movabs r11, 4294967296
	xor edi, edi
	mov dword ptr [r13 + 12], 2
	mov dword ptr [rbp - 56], 0
	mov qword ptr [rbp - 96], r13
	neg r10d
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], rcx
.Lfeeec:
	mov ecx, dword ptr [r13 + 12]
	cmp ecx, r12d
	jge .Lfef2a
	movsxd rax, ecx
	cmp byte ptr [r14 + rax], -1
	je .Lfef2a
	add rax, r9
	inc ecx
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfef10:
	cmp r12d, ecx
	je .Lff45c
	inc ecx
	cmp byte ptr [rax], -1
	lea rax, [rax + 1]
	jne .Lfef10
	dec ecx
	mov dword ptr [r13 + 12], ecx
.Lfef2a:
	cmp ecx, r12d
	jge .Lff460
	movsxd rsi, ecx
	inc ecx
	lea rax, [r14 + rsi]
	shl rsi, 32
.Lfef40:
	cmp byte ptr [rax], -1
	jne .Lfef62
	mov edx, ecx
	mov dword ptr [r13 + 12], ecx
	add rsi, r11
	inc rax
	inc ecx
	lea edx, [r10 + rdx + 1]
	cmp edx, 1
	jne .Lfef40
	jmp .Lff460
.Lfef62:
	mov dword ptr [r13 + 12], ecx
	sar rsi, 32
	movzx edx, byte ptr [r14 + rsi]
	cmp edx, 217
	je .Lff460
	lea eax, [rdx + 48]
	cmp al, 9
	jb .Lfeeec
	lea eax, [rcx + 2]
	cmp eax, r12d
	jg .Lfee33
	movsxd rax, ecx
	mov dword ptr [rbp - 44], edi
	movzx esi, byte ptr [r14 + rsi + 2]
	movzx edi, byte ptr [r14 + rax]
	shl edi, 8
	or esi, edi
	mov edi, esi
	sub edi, 2
	mov dword ptr [rbp - 72], edi
	jb .Lfee33
	add ecx, esi
	cmp ecx, r12d
	jg .Lfee33
	lea rdi, [r14 + rax]
	mov dword ptr [r13 + 12], ecx
	cmp edx, 221
	je .Lff1a9
	lea rcx, [r14 + rax + 2]
	mov qword ptr [rbp - 88], rcx
	cmp edx, 219
	je .Lff0cb
	cmp edx, 196
	jne .Lff1ca
	mov edi, dword ptr [rbp - 44]
	cmp esi, 2
	je .Lfeeec
	xor r15d, r15d
	mov qword ptr [rbp - 64], r8
	mov qword ptr [rbp - 80], r10
.Lff00d:
	mov r9, qword ptr [rbp - 88]
	mov eax, r15d
	movzx edx, byte ptr [r9 + rax]
	cmp dl, 31
	ja .Lfee30
	mov esi, edx
	and esi, 15
	cmp sil, 3
	ja .Lfee30
	mov edi, dword ptr [rbp - 72]
	add r15d, 17
	cmp r15d, edi
	jg .Lfee30
	vxorps xmm0, xmm0, xmm0
	vpsadbw xmm0, xmm0, xmmword ptr [rax + r9 + 1]
	vpshufd xmm1, xmm0, 238
	vpaddq xmm0, xmm0, xmm1
	vmovd ecx, xmm0
	add r15d, ecx
	cmp r15d, edi
	jg .Lfee30
	cmp dl, 16
	lea rdi, [r13 + 2412]
	lea r8, [r13 + 540]
	lea rdx, [r9 + rax]
	cmovae r8, rdi
	imul rdi, rsi, 468
	lea rsi, [rdx + 1]
	add rdx, 17
	add rdi, r8
	vzeroupper
	call jpeg_build_huffman_table
	test eax, eax
	jne .Lfee30
	mov r8, qword ptr [rbp - 64]
	mov r10, qword ptr [rbp - 80]
	mov edi, dword ptr [rbp - 44]
	lea r9, [r14 + 1]
	movabs r11, 4294967296
	cmp r15d, dword ptr [rbp - 72]
	jl .Lff00d
	xor r15d, r15d
	jmp .Lfeeec
.Lff0cb:
	mov edi, dword ptr [rbp - 44]
	cmp esi, 2
	je .Lfeeec
	mov qword ptr [rbp - 64], r8
	mov r8d, dword ptr [rbp - 72]
	lea rcx, [r14 + 2]
	mov qword ptr [rbp - 80], r10
	add rax, rcx
	xor ecx, ecx
	jmp .Lff108
.Lff0ee:
	mov r8d, dword ptr [rbp - 72]
	mov ecx, edi
	lea r9, [r14 + 1]
	mov r10, qword ptr [rbp - 80]
	cmp edi, r8d
	mov edi, dword ptr [rbp - 44]
	jge .Lff3ad
.Lff108:
	mov rsi, qword ptr [rbp - 88]
	mov edx, ecx
	movzx edx, byte ptr [rsi + rdx]
	cmp dl, 31
	ja .Lfee33
	mov r9, qword ptr [rbp - 64]
	mov esi, edx
	and esi, 15
	cmp sil, 3
	ja .Lfee33
	xor edi, edi
	cmp dl, 16
	setae dil
	shl edi, 6
	lea edi, [rdi + rcx + 65]
	cmp edi, r8d
	jg .Lfee33
	lea r8d, [rcx + 1]
	shl esi, 7
	add ecx, 2
	mov r8d, r8d
	add rsi, r9
	add rcx, rax
	xor r9d, r9d
	add r8, rax
	jmp .Lff187
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lff170:
	movzx r10d, byte ptr [r8 + r9]
.Lff175:
	mov word ptr [rsi + 2*r9], r10w
	inc r9
	cmp r9, 64
	je .Lff0ee
.Lff187:
	cmp dl, 16
	jb .Lff170
	movzx r11d, byte ptr [r8 + 2*r9]
	movzx r10d, byte ptr [rcx + 2*r9]
	shl r11d, 8
	or r10d, r11d
	movabs r11, 4294967296
	jmp .Lff175
.Lff1a9:
	cmp esi, 4
	jb .Lfee33
	movbe ax, word ptr [rdi + 2]
	mov edi, dword ptr [rbp - 44]
	movzx eax, ax
	mov dword ptr [r13 + 4460], eax
	jmp .Lfeeec
.Lff1ca:
	mov ecx, edx
	and cl, -2
	cmp cl, -64
	jne .Lff330
	mov ecx, dword ptr [rbp - 56]
	test ecx, ecx
	jne .Lff8b0
	cmp esi, 8
	jb .Lff8b0
	lea rcx, [r14 + rax + 2]
	cmp byte ptr [rcx], 8
	jne .Lff8a6
	movbe cx, word ptr [rdi + 3]
	movzx esi, cx
	mov dword ptr [r13 + 4440], esi
	movbe cx, word ptr [rdi + 5]
	movzx ecx, cx
	mov dword ptr [r13 + 4436], ecx
	movzx edx, byte ptr [rdi + 7]
	mov edi, edx
	mov dword ptr [r13 + 4432], edx
	or edi, 2
	cmp edi, 3
	jne .Lff8a6
	lea edi, [rdx + 2*rdx + 6]
	cmp dword ptr [rbp - 72], edi
	jb .Lfee33
	test ecx, ecx
	je .Lfee33
	test esi, esi
	je .Lfee33
	cmp esi, 4096
	ja .Lff8c6
	cmp ecx, 4096
	ja .Lff8c6
	mov edi, ecx
	mov qword ptr [rbp - 80], r10
	mov qword ptr [rbp - 64], r8
	imul edi, esi
	cmp edi, 4194304
	ja .Lff88e
	mov rdi, qword ptr [rbp - 112]
	mov r15d, edx
	lea rdx, [r14 + 10]
	add rax, rdx
	mov rdx, r15
	jmp .Lff2a5
.Lff294:
	add rax, 3
	add rdi, 48
	dec rdx
	je .Lff3b6
.Lff2a5:
	movzx r8d, byte ptr [rax - 2]
	mov dword ptr [rdi - 12], r8d
	movzx r11d, byte ptr [rax - 1]
	mov r8d, r11d
	mov r9d, r11d
	shr r9d, 4
	and r8d, 15
	mov dword ptr [rdi - 8], r9d
	mov dword ptr [rdi - 4], r8d
	movzx r10d, byte ptr [rax]
	mov dword ptr [rdi], r10d
	cmp r11d, 79
	ja .Lfee30
	test r9b, r9b
	je .Lfee30
	lea r11d, [r8 - 5]
	cmp r11b, -4
	jb .Lfee30
	cmp r10b, 3
	ja .Lfee30
	mov r10d, dword ptr [r13 + 4444]
	cmp r10d, r9d
	jge .Lff311
	mov r10d, r9d
	mov dword ptr [r13 + 4444], r9d
.Lff311:
	mov r9d, dword ptr [r13 + 4448]
	cmp r9d, r8d
	jge .Lff294
	mov r9d, r8d
	mov dword ptr [r13 + 4448], r8d
	jmp .Lff294
.Lff330:
	lea eax, [rdx + 62]
	mov ecx, edx
	mov edi, dword ptr [rbp - 44]
	cmp al, 14
	setb al
	and cl, -5
	cmp cl, -56
	setne cl
	test al, cl
	jne .Lff8a6
	cmp edx, 218
	jne .Lfeeec
	cmp dword ptr [rbp - 56], 0
	mov qword ptr [rbp - 80], r10
	mov qword ptr [rbp - 64], r8
	je .Lfee33
	mov rsi, qword ptr [rbp - 88]
	mov edx, dword ptr [rbp - 72]
	mov rdi, r13
	vzeroupper
	call jpeg_decode_scan
	test eax, eax
	jne .Lff8bf
	mov edi, dword ptr [rbp - 44]
	mov r8, qword ptr [rbp - 64]
	mov r10, qword ptr [rbp - 80]
	mov dword ptr [rbp - 56], 1
	lea r9, [r14 + 1]
	movabs r11, 4294967296
	inc edi
	jmp .Lfeeec
.Lff3ad:
	mov r8, qword ptr [rbp - 64]
	jmp .Lfeeec
.Lff3b6:
	mov edi, r10d
	lea eax, [rcx + 8*r10 - 1]
	shl edi, 3
	cdq
	idiv edi
	mov edi, r9d
	shl edi, 3
	mov ecx, eax
	mov dword ptr [r13 + 4452], eax
	lea eax, [rsi + 8*r9 - 1]
	cdq
	movsxd rcx, ecx
	idiv edi
	mov qword ptr [rbp - 56], rcx
	mov dword ptr [r13 + 4456], eax
	mov r13, qword ptr [rbp - 104]
	cdqe
	mov qword ptr [rbp - 72], rax
.Lff3f3:
	movsxd rdi, dword ptr [r13 - 36]
	imul rdi, qword ptr [rbp - 56]
	mov dword ptr [r13 - 16], edi
	shl rdi, 6
	movsxd rsi, dword ptr [r13 - 32]
	imul rsi, qword ptr [rbp - 72]
	mov dword ptr [r13 - 12], esi
	vzeroupper
	call qword ptr [rip + calloc_ptr]
	mov qword ptr [r13], rax
	test rax, rax
	je .Lff898
	add r13, 48
	dec r15
	jne .Lff3f3
	mov r13, qword ptr [rbp - 96]
	mov r8, qword ptr [rbp - 64]
	mov r10, qword ptr [rbp - 80]
	mov edi, dword ptr [rbp - 44]
	mov dword ptr [rbp - 56], 1
	xor r15d, r15d
	lea r9, [r14 + 1]
	movabs r11, 4294967296
	jmp .Lfeeec
.Lff45c:
	mov dword ptr [r13 + 12], ecx
.Lff460:
	cmp dword ptr [rbp - 56], 0
	setne al
	test edi, edi
	setne cl
	and cl, al
	cmp cl, 1
	jne .Lfee30
	mov ebx, dword ptr [r13 + 4436]
	movsxd r12, dword ptr [r13 + 4440]
	movsxd rax, ebx
	mov qword ptr [rbp - 144], rax
	imul rax, r12
	lea rdi, [rax + 2*rax]
	vzeroupper
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .Lff88e
	test r12d, r12d
	jle .Lff871
	vmovss xmm0, dword ptr [rip + int_aedd28]
	vmovss xmm1, dword ptr [rip + pictures_int_aede10]
	vmovss xmm2, dword ptr [rip + pictures_int_aedf0c]
	vmovss xmm3, dword ptr [rip + pictures_int_aedd8c]
	vmovss xmm4, dword ptr [rip + pictures_int_aee050]
	vmovss xmm5, dword ptr [rip + pictures_int_aedcc0]
	vmovss xmm7, dword ptr [rip + pictures_int_aee01c]
	mov r15, r13
	xor r14d, r14d
	vxorps xmm6, xmm6, xmm6
	mov qword ptr [rbp - 184], rax
	mov qword ptr [rbp - 64], rbx
	mov qword ptr [rbp - 152], r12
	add r15, 4292
	mov qword ptr [rbp - 176], r15
	jmp .Lff533
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lff520:
	mov r12, qword ptr [rbp - 152]
	inc r14
	cmp r14, r12
	je .Lff871
.Lff533:
	test ebx, ebx
	jle .Lff520
	mov r9d, dword ptr [r13 + 4432]
	mov r8, r14
	imul r8, qword ptr [rbp - 144]
	mov ecx, 4
	mov edx, r9d
	mov rsi, r9
	mov qword ptr [rbp - 80], r9
	and edx, 3
	cmove rdx, rcx
	sub rsi, rdx
	xor edx, edx
	mov qword ptr [rbp - 88], rsi
	mov qword ptr [rbp - 192], r8
	jmp .Lff58d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lff580:
	xor ecx, ecx
.Lff582:
	mov byte ptr [rsi + 2], cl
.Lff585:
	inc rdx
	cmp rdx, rbx
	je .Lff520
.Lff58d:
	test r9d, r9d
	jle .Lff5c0
	mov r11d, dword ptr [r13 + 4444]
	mov edi, dword ptr [r13 + 4448]
	mov qword ptr [rbp - 112], rdx
	mov dword ptr [rbp - 56], r11d
	cmp r9d, 5
	jae .Lff5d0
	mov r13, rax
	xor ecx, ecx
	jmp .Lff72d
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lff5c0:
	lea rcx, [r8 + rdx]
	lea rsi, [rcx + 2*rcx]
	add rsi, rax
	jmp .Lff7db
.Lff5d0:
	xor r12d, r12d
	mov dword ptr [rbp - 104], edi
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lff5e0:
	mov eax, dword ptr [r15 + 4]
	mov ebx, dword ptr [rbp - 104]
	mov ecx, dword ptr [r15 + 52]
	mov esi, dword ptr [r15 + 100]
	mov edi, dword ptr [r15 + 148]
	imul eax, r14d
	imul ecx, r14d
	imul esi, r14d
	imul edi, r14d
	cdq
	idiv ebx
	mov r8d, eax
	mov eax, ecx
	cdq
	idiv ebx
	mov r9d, eax
	mov eax, esi
	cdq
	movsxd rcx, r9d
	idiv ebx
	mov dword ptr [rbp - 72], eax
	mov eax, edi
	cdq
	idiv ebx
	movsxd r13, dword ptr [r15 + 20]
	mov r10, qword ptr [rbp - 112]
	movsxd rbx, dword ptr [r15 + 68]
	mov edi, dword ptr [r15 + 48]
	mov r9d, dword ptr [r15 + 144]
	movsxd rsi, dword ptr [r15 + 116]
	imul rbx, rcx
	movsxd rcx, dword ptr [r15 + 164]
	imul edi, r10d
	imul r9d, r10d
	shl rbx, 3
	mov dword ptr [rbp - 44], eax
	movsxd rax, r8d
	mov r8d, dword ptr [r15 + 96]
	imul r13, rax
	mov eax, dword ptr [r15]
	imul r8d, r10d
	imul eax, r10d
	shl r13, 3
	cdq
	idiv r11d
	mov r11d, eax
	mov eax, edi
	cdq
	idiv dword ptr [rbp - 56]
	mov edi, eax
	mov eax, r8d
	cdq
	movsxd r10, edi
	idiv dword ptr [rbp - 56]
	mov r8d, eax
	mov eax, r9d
	cdq
	idiv dword ptr [rbp - 56]
	movsxd rdi, dword ptr [rbp - 72]
	add r13, qword ptr [r15 + 36]
	movsxd rdx, r11d
	add rbx, qword ptr [r15 + 84]
	mov r9, qword ptr [rbp - 88]
	mov r11d, dword ptr [rbp - 56]
	imul rsi, rdi
	movzx edx, byte ptr [rdx + r13]
	shl rsi, 3
	add rsi, qword ptr [r15 + 132]
	vmovd xmm8, edx
	vpinsrb xmm8, xmm8, byte ptr [r10 + rbx], 4
	movsxd rdx, r8d
	vpinsrb xmm8, xmm8, byte ptr [rdx + rsi], 8
	movsxd rsi, dword ptr [rbp - 44]
	imul rcx, rsi
	shl rcx, 3
	add rcx, qword ptr [r15 + 180]
	add r15, 192
	cdqe
	vpinsrb xmm8, xmm8, byte ptr [rax + rcx], 12
	vmovdqu xmmword ptr [rbp + 4*r12 - 124], xmm8
	add r12, 4
	cmp r9, r12
	jne .Lff5e0
	mov rcx, qword ptr [rbp - 88]
	mov r13, qword ptr [rbp - 184]
	mov r15, qword ptr [rbp - 176]
	mov r9, qword ptr [rbp - 80]
	mov r8, qword ptr [rbp - 192]
	mov edi, dword ptr [rbp - 104]
.Lff72d:
	lea rsi, [rcx + 2*rcx]
	mov r11, r15
	mov r12d, dword ptr [rbp - 56]
	shl rsi, 4
	add rsi, r15
	mov r15, qword ptr [rbp - 112]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lff750:
	mov eax, dword ptr [rsi + 4]
	mov ebx, edi
	imul eax, r14d
	cdq
	idiv edi
	movsxd rdi, dword ptr [rsi + 20]
	cdqe
	imul rdi, rax
	mov eax, dword ptr [rsi]
	imul eax, r15d
	shl rdi, 3
	cdq
	idiv r12d
	add rdi, qword ptr [rsi + 36]
	add rsi, 48
	cdqe
	movzx eax, byte ptr [rax + rdi]
	mov edi, ebx
	mov dword ptr [rbp + 4*rcx - 124], eax
	inc rcx
	cmp r9, rcx
	jne .Lff750
	lea rax, [r8 + r15]
	mov rdx, r15
	lea rsi, [rax + 2*rax]
	mov rax, r13
	add rsi, r13
	cmp r9d, 1
	jne .Lff7d0
	movzx ecx, byte ptr [rbp - 124]
	mov r13, qword ptr [rbp - 96]
	mov rbx, qword ptr [rbp - 64]
	mov r15, r11
	mov byte ptr [rsi + 2], cl
	mov byte ptr [rsi + 1], cl
	mov byte ptr [rsi], cl
	jmp .Lff585
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lff7d0:
	mov r13, qword ptr [rbp - 96]
	mov rbx, qword ptr [rbp - 64]
	mov r15, r11
.Lff7db:
	vcvtsi2ss xmm9, xmm15, dword ptr [rbp - 120]
	vcvtsi2ss xmm8, xmm15, dword ptr [rbp - 124]
	vaddss xmm11, xmm9, xmm1
	vcvtsi2ss xmm9, xmm15, dword ptr [rbp - 116]
	vaddss xmm8, xmm8, xmm0
	vmovaps xmm10, xmm8
	vaddss xmm12, xmm9, xmm1
	vmovaps xmm9, xmm8
	vfmadd231ss xmm8, xmm11, xmm5
	vfmadd231ss xmm9, xmm11, xmm3
	vfmadd231ss xmm10, xmm12, xmm2
	vfmadd231ss xmm9, xmm12, xmm4
	vucomiss xmm6, xmm10
	jbe .Lff820
	xor ecx, ecx
	jmp .Lff82d
	nop
.Lff820:
	vucomiss xmm10, xmm7
	mov cl, -1
	ja .Lff82d
	vcvttss2si ecx, xmm10
.Lff82d:
	vucomiss xmm6, xmm9
	mov byte ptr [rsi], cl
	jbe .Lff840
	xor ecx, ecx
	jmp .Lff84d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lff840:
	vucomiss xmm9, xmm7
	mov cl, -1
	ja .Lff84d
	vcvttss2si ecx, xmm9
.Lff84d:
	vucomiss xmm6, xmm8
	mov byte ptr [rsi + 1], cl
	ja .Lff580
	vucomiss xmm8, xmm7
	mov cl, -1
	ja .Lff582
	vcvttss2si ecx, xmm8
	jmp .Lff582
.Lff871:
	mov rdx, qword ptr [rbp - 160]
	mov rcx, qword ptr [rbp - 136]
	mov r15, rax
	mov dword ptr [rdx], ebx
	mov dword ptr [rcx], r12d
	xor ebx, ebx
	jmp .Lfee33
.Lff88e:
	mov ebx, 4294967293
	jmp .Lfee30
.Lff898:
	mov r13, qword ptr [rbp - 96]
	mov ebx, 4294967293
	jmp .Lfee30
.Lff8a6:
	mov ebx, 4294967294
	jmp .Lfee33
.Lff8b0:
	xor ebx, ebx
	test ecx, ecx
	setne bl
	or ebx, -2
	jmp .Lfee30
.Lff8bf:
	mov ebx, eax
	jmp .Lfee33
.Lff8c6:
	mov ebx, 4294967293
	jmp .Lfee33
	.size decode_jpeg, . - decode_jpeg
.endif

// Builds a Huffman decoding table from code counts.
.ifndef FROM_C_jpeg_build_huffman_table
	.section .text.jpeg_build_huffman_table,"ax",@progbits
	.globl jpeg_build_huffman_table
	.type jpeg_build_huffman_table,@function
jpeg_build_huffman_table:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor r9d, r9d
	mov r10d, 1
	xor r11d, r11d
	xor r8d, r8d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lff8f0:
	mov dword ptr [rdi + 4*r11 + 76], r8d
	mov dword ptr [rdi + 4*r11 + 144], r9d
	mov eax, r9d
	movzx ebx, byte ptr [rsi + r11]
	add r9d, ebx
	cmp ebx, 1
	lea eax, [rax + rbx - 1]
	sbb r14d, r14d
	or r14d, eax
	lea eax, [r11 + 1]
	mov dword ptr [rdi + 4*r11 + 4], r14d
	shlx r14d, r10d, eax
	mov eax, 4294967295
	cmp r9d, r14d
	jg .Lff978
	add r8d, ebx
	add r9d, r9d
	inc r11
	cmp r11, 16
	jne .Lff8f0
	cmp ecx, 256
	jg .Lff978
	cmp r8d, ecx
	jne .Lff978
	lea rax, [rdi + 208]
	movsxd rcx, ecx
	mov rbx, rdi
	mov rsi, rdx
	mov rdi, rax
	mov rdx, rcx
	call qword ptr [rip + memcpy_ptr]
	xor eax, eax
	mov dword ptr [rbx + 464], 1
	mov dword ptr [rbx + 68], 2147483647
.Lff978:
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	int3
	.size jpeg_build_huffman_table, . - jpeg_build_huffman_table
.endif

// Decodes the image scan of a JPEG.
.ifndef FROM_C_jpeg_decode_scan
	.section .text.jpeg_decode_scan,"ax",@progbits
	.globl jpeg_decode_scan
	.type jpeg_decode_scan,@function
jpeg_decode_scan:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	movzx r12d, byte ptr [rsi]
	test r12d, r12d
	je .Lff9ae
	mov eax, dword ptr [rdi + 4432]
	cmp eax, r12d
	jl .Lff9ae
	lea ecx, [r12 + r12 + 4]
	cmp edx, ecx
	jge .Lff9c2
.Lff9ae:
	mov eax, 4294967295
.Lff9b3:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lff9c2:
	lea ecx, [r12 + r12]
	lea rdx, [rdi + 4288]
	mov r13d, r12d
	xor r8d, r8d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lff9e0:
	mov qword ptr [rbp + 8*r8 - 128], 0
	mov r11, rax
	mov rbx, rdx
	xor r9d, r9d
	movzx r10d, byte ptr [rsi + 2*r8 + 1]
	jmp .Lffa09
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lffa00:
	add rbx, 48
	dec r11
	je .Lffa20
.Lffa09:
	cmp dword ptr [rbx], r10d
	jne .Lffa00
	mov r9, rbx
	mov qword ptr [rbp + 8*r8 - 128], rbx
	jmp .Lffa00
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lffa20:
	test r9, r9
	je .Lff9ae
	movzx ebx, byte ptr [rsi + 2*r8 + 2]
	mov r11d, ebx
	shr r11d, 4
	mov dword ptr [r9 + 16], r11d
	movzx r10d, byte ptr [rsi + 2*r8 + 2]
	and r10d, 15
	mov dword ptr [r9 + 20], r10d
	mov dword ptr [r9 + 32], 0
	cmp ebx, 63
	ja .Lff9ae
	cmp r10b, 3
	ja .Lff9ae
	imul r9, r11, 468
	cmp dword ptr [rdi + r9 + 1004], 0
	je .Lff9ae
	imul r9, r10, 468
	cmp dword ptr [rdi + r9 + 2876], 0
	je .Lff9ae
	inc r8
	cmp r8, r13
	jne .Lff9e0
	cmp byte ptr [rsi + rcx + 1], 0
	mov eax, 4294967294
	jne .Lff9b3
	cmp byte ptr [rsi + rcx + 2], 63
	jne .Lff9b3
	cmp byte ptr [rsi + rcx + 3], 0
	jne .Lff9b3
	mov qword ptr [rdi + 20], 0
	cmp r12, 1
	jne .Lffb0e
	mov rax, qword ptr [rbp - 128]
	mov edx, dword ptr [rdi + 4444]
	mov r8d, dword ptr [rdi + 4448]
	mov ecx, dword ptr [rax + 4]
	imul ecx, dword ptr [rdi + 4436]
	mov esi, dword ptr [rax + 8]
	lea eax, [rcx + 8*rdx - 1]
	mov ecx, edx
	shl ecx, 3
	cdq
	idiv ecx
	imul esi, dword ptr [rdi + 4440]
	mov ecx, r8d
	shl ecx, 3
	mov ebx, eax
	lea eax, [rsi + 8*r8 - 1]
	cdq
	idiv ecx
	jmp .Lffb1a
.Lffb0e:
	mov ebx, dword ptr [rdi + 4452]
	mov eax, dword ptr [rdi + 4456]
.Lffb1a:
	test eax, eax
	jle .Lffcd3
	mov rcx, qword ptr [rbp - 128]
	xor r14d, r14d
	mov qword ptr [rbp - 56], 0
	mov qword ptr [rbp - 64], rdi
	mov dword ptr [rbp - 68], eax
	mov qword ptr [rbp - 96], rcx
.Lffb3c:
	test ebx, ebx
	jle .Lffcc1
	lea eax, [rbx + r14]
	mov dword ptr [rbp - 44], 0
	mov dword ptr [rbp - 72], eax
.Lffb52:
	mov ecx, dword ptr [rdi + 4460]
	test ecx, ecx
	je .Lffb6f
	test r14d, r14d
	je .Lffb6f
	mov eax, r14d
	cdq
	idiv ecx
	test edx, edx
	je .Lffc28
.Lffb6f:
	cmp r12b, 1
	jne .Lffba9
	mov rdi, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 96]
	mov edx, dword ptr [rbp - 44]
	mov rcx, qword ptr [rbp - 56]
	call jpeg_decode_block
	mov rdi, qword ptr [rbp - 64]
	test eax, eax
	jne .Lff9ae
.Lffb95:
	mov eax, dword ptr [rbp - 44]
	inc r14d
	inc eax
	mov dword ptr [rbp - 44], eax
	cmp eax, ebx
	jne .Lffb52
	jmp .Lffcb8
.Lffba9:
	xor eax, eax
	mov qword ptr [rbp - 88], rbx
	mov qword ptr [rbp - 80], r14
.Lffbb3:
	mov rbx, qword ptr [rbp + 8*rax - 128]
	mov qword ptr [rbp - 104], rax
	mov eax, dword ptr [rbx + 8]
	test eax, eax
	jle .Lffc0f
	mov edx, dword ptr [rbx + 4]
	xor r15d, r15d
	jmp .Lffbd6
.Lffbcb:
	mov eax, dword ptr [rbx + 8]
.Lffbce:
	inc r15d
	cmp r15d, eax
	jge .Lffc0f
.Lffbd6:
	test edx, edx
	jle .Lffbce
	xor r14d, r14d
.Lffbdd:
	imul edx, dword ptr [rbp - 44]
	mov ecx, dword ptr [rbx + 8]
	imul ecx, dword ptr [rbp - 56]
	mov rsi, rbx
	add edx, r14d
	add ecx, r15d
	call jpeg_decode_block
	test eax, eax
	jne .Lff9ae
	mov edx, dword ptr [rbx + 4]
	mov rdi, qword ptr [rbp - 64]
	inc r14d
	cmp r14d, edx
	jl .Lffbdd
	jmp .Lffbcb
.Lffc0f:
	mov rax, qword ptr [rbp - 104]
	mov rbx, qword ptr [rbp - 88]
	mov r14, qword ptr [rbp - 80]
	inc rax
	cmp rax, r13
	jne .Lffbb3
	jmp .Lffb95
.Lffc28:
	mov qword ptr [rdi + 20], 0
	movsxd rsi, dword ptr [rdi + 12]
	mov eax, dword ptr [rdi + 8]
	lea ecx, [rsi + 1]
	cmp ecx, eax
	jge .Lff9ae
	mov rcx, qword ptr [rdi]
	mov rdx, rsi
	add esi, 2
	neg eax
	inc rdx
	jmp .Lffc6c
.Lffc52:
	mov r8d, esi
	mov dword ptr [rdi + 12], edx
	inc rdx
	inc esi
	lea r8d, [rax + r8 + 1]
	cmp r8d, 1
	je .Lff9ae
.Lffc6c:
	cmp byte ptr [rcx + rdx - 1], -1
	jne .Lffc52
	movzx r8d, byte ptr [rcx + rdx]
	add r8b, 40
	cmp r8b, -9
	jbe .Lffc52
	mov dword ptr [rdi + 12], esi
	movsxd rax, dword ptr [rdi + 4432]
	test rax, rax
	jle .Lffb6f
	shl rax, 4
	xor ecx, ecx
	lea rax, [rax + 2*rax]
.Lffc9f:
	mov dword ptr [rdi + rcx + 4320], 0
	add rcx, 48
	cmp rax, rcx
	jne .Lffc9f
	jmp .Lffb6f
.Lffcb8:
	mov eax, dword ptr [rbp - 72]
	mov r14d, eax
	mov eax, dword ptr [rbp - 68]
.Lffcc1:
	mov rcx, qword ptr [rbp - 56]
	inc ecx
	mov qword ptr [rbp - 56], rcx
	cmp ecx, eax
	jne .Lffb3c
.Lffcd3:
	movsxd rsi, dword ptr [rdi + 12]
	mov ecx, dword ptr [rdi + 8]
	xor eax, eax
	lea edx, [rsi + 1]
	cmp edx, ecx
	jge .Lff9b3
	mov r8, qword ptr [rdi]
	lea rsi, [rsi + r8 + 1]
	jmp .Lffd01
.Lffcf1:
	mov dword ptr [rdi + 12], edx
	inc rsi
	inc edx
	cmp ecx, edx
	je .Lff9b3
.Lffd01:
	cmp byte ptr [rsi - 1], -1
	jne .Lffcf1
	movzx r8d, byte ptr [rsi]
	test r8b, r8b
	je .Lffcf1
	and r8b, -8
	cmp r8b, -48
	je .Lffcf1
	jmp .Lff9b3
	int3
	.size jpeg_decode_scan, . - jpeg_decode_scan
.endif

// Decodes a JPEG and scales it to a square icon.
.ifndef FROM_C_decode_jpeg_thumbnail
	.section .text.decode_jpeg_thumbnail,"ax",@progbits
	.globl decode_jpeg_thumbnail
	.type decode_jpeg_thumbnail,@function
decode_jpeg_thumbnail:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rcx
	mov r14d, edx
	lea rdx, [rbp - 28]
	lea rcx, [rbp - 24]
	lea r8, [rbp - 20]
	call decode_jpeg
	test rax, rax
	je .Lffd64
	mov esi, dword ptr [rbp - 28]
	mov edx, dword ptr [rbp - 24]
	mov rdi, rax
	mov ecx, r14d
	mov r8, rbx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	.byte 0xe9,0x0d,0x00,0x00,0x00
	nop
.Lffd64:
	mov eax, dword ptr [rbp - 20]
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size decode_jpeg_thumbnail, . - decode_jpeg_thumbnail
.endif

// Area averages the centre square of an RGB picture to RGBA of a given size.
.ifndef FROM_C_scale_to_square_thumbnail
	.section .text.scale_to_square_thumbnail,"ax",@progbits
	.globl scale_to_square_thumbnail
	.type scale_to_square_thumbnail,@function
scale_to_square_thumbnail:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 288
	cmp esi, edx
	mov eax, edx
	mov rbx, qword ptr [rip + calloc_ptr]
	mov qword ptr [rsp + 56], rdi
	mov dword ptr [rsp + 40], esi
	mov qword ptr [rsp + 32], r8
	mov r14d, ecx
	mov r15d, edx
	cmovl eax, esi
	mov esi, 4
	mov dword ptr [rsp + 16], eax
	movsxd rax, ecx
	lea r13, [rax + 2*rax]
	mov qword ptr [rsp + 24], rax
	mov rdi, r13
	call rbx
	mov esi, 4
	mov rdi, r13
	mov r12, rax
	call rbx
	mov r13, rax
	test r12, r12
	mov edx, 4294967293
	sete al
	test r13, r13
	sete cl
	or cl, al
	jne .L1004c7
	mov r9, qword ptr [rsp + 56]
	test r14d, r14d
	jle .L1004c5
	mov esi, dword ptr [rsp + 16]
	mov r8d, dword ptr [rsp + 40]
	mov rdi, qword ptr [rsp + 24]
	mov rdx, r14
	mov qword ptr [rsp + 152], rdx
	vcvtsi2ss xmm0, xmm15, esi
	mov eax, r8d
	sub r15d, esi
	sub eax, esi
	mov ecx, eax
	shr ecx, 31
	add ecx, eax
	mov eax, r15d
	vcvtsi2ss xmm1, xmm15, edi
	shr eax, 31
	shl rdi, 2
	sar ecx
	add eax, r15d
	mov qword ptr [rsp + 24], rdi
	lea rdi, [rdi + 2*rdi]
	mov r15d, edx
	movsxd rcx, ecx
	sar eax
	mov qword ptr [rsp + 72], rdi
	movsxd rdi, r8d
	lea r8d, [r14 + 2*r14]
	mov qword ptr [rsp + 128], rcx
	movsxd r14, esi
	xor ecx, ecx
	cdqe
	mov qword ptr [rsp + 184], r8
	mov qword ptr [rsp + 136], rdi
	mov qword ptr [rsp + 120], rax
	mov eax, r8d
	and r8d, -4
	vdivss xmm7, xmm0, xmm1
	and eax, -32
	mov qword ptr [rsp + 168], r8
	mov r8, qword ptr [rsp + 32]
	mov qword ptr [rsp + 64], rax
	mov eax, r15d
	and eax, 2147483640
	mov qword ptr [rsp + 112], rax
	lea rax, [r9 + 2]
	mov qword ptr [rsp + 104], rax
	mov eax, 7171
	bextr eax, edx, eax
	shl rax, 5
	mov qword ptr [rsp + 96], rax
	mov rax, r12
	add rax, 8
	mov qword ptr [rsp + 144], rax
	lea rax, [rdi + 2*rdi]
	vmulss xmm0, xmm7, xmm7
	mov qword ptr [rsp + 176], rax
	vmovss dword ptr [rsp + 20], xmm7
	vmovaps xmmword ptr [rsp + 192], xmm0
	vbroadcastss ymm0, xmm0
	vmovaps ymmword ptr [rsp + 224], ymm0
	jmp .Lfff29
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfff10:
	mov rcx, qword ptr [rsp + 160]
	add r8, qword ptr [rsp + 24]
	inc rcx
	cmp rcx, r15
	je .L1004c5
.Lfff29:
	mov qword ptr [rsp + 32], r8
	mov qword ptr [rsp + 160], rcx
	test rcx, rcx
	js .Lfff50
	vxorps xmm5, xmm5, xmm5
	vcvtsi2ss xmm0, xmm5, rcx
	jmp .Lfff69
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfff50:
	mov rax, rcx
	and ecx, 1
	shr rax
	or rcx, rax
	vxorps xmm5, xmm5, xmm5
	vcvtsi2ss xmm0, xmm5, rcx
	vaddss xmm0, xmm0, xmm0
.Lfff69:
	mov rdx, qword ptr [rsp + 72]
	vmulss xmm0, xmm7, xmm0
	mov rdi, r12
	xor esi, esi
	vmovaps xmmword ptr [rsp + 80], xmm0
	vzeroupper
	call qword ptr [rip + memset_ptr]
	vcvttss2si eax, dword ptr [rsp + 80]
	vmovss xmm7, dword ptr [rsp + 20]
	vmovss xmm8, dword ptr [rip + int_aedad8]
	cmp dword ptr [rsp + 16], eax
	jle .L10028f
	vmovaps xmm0, xmmword ptr [rsp + 80]
	vaddss xmm5, xmm7, xmm0
	vcvttps2dq xmm0, xmm0
	vcvtdq2ps xmm0, xmm0
	vucomiss xmm5, xmm0
	jbe .L10028f
	movsxd rcx, eax
	mov rax, qword ptr [rsp + 120]
	vmovss dword ptr [rsp + 52], xmm5
	add rax, rcx
	imul rax, qword ptr [rsp + 136]
	add rax, qword ptr [rsp + 128]
	lea rbx, [rax + 2*rax]
	add rbx, qword ptr [rsp + 104]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lffff0:
	vaddss xmm1, xmm8, xmm0
	vmaxss xmm0, xmm0, dword ptr [rsp + 80]
	mov rdx, qword ptr [rsp + 72]
	mov rdi, r13
	xor esi, esi
	mov qword ptr [rsp + 40], rcx
	vminss xmm1, xmm1, xmm5
	vsubss xmm0, xmm1, xmm0
	vmovaps xmmword ptr [rsp + 208], xmm0
	vzeroupper
	call qword ptr [rip + memset_ptr]
	vmovss xmm8, dword ptr [rip + int_aedad8]
	vmovss xmm7, dword ptr [rsp + 20]
	mov r9d, dword ptr [rsp + 16]
	xor eax, eax
	jmp .L10005a
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L100040:
	vmovlps qword ptr [r13 + 4*rcx], xmm2
	vmovss dword ptr [r13 + 4*rcx + 8], xmm4
.L10004e:
	inc rax
	cmp rax, r15
	je .L100140
.L10005a:
	test rax, rax
	js .L100070
	vxorps xmm9, xmm9, xmm9
	vcvtsi2ss xmm0, xmm9, rax
	jmp .L10008c
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L100070:
	mov edx, eax
	mov rcx, rax
	shr rcx
	and edx, 1
	or rdx, rcx
	vxorps xmm9, xmm9, xmm9
	vcvtsi2ss xmm0, xmm9, rdx
	vaddss xmm0, xmm0, xmm0
.L10008c:
	vmulss xmm0, xmm7, xmm0
	vcvttss2si edx, xmm0
	cmp r9d, edx
	jle .L10004e
	vcvttps2dq xmm2, xmm0
	vaddss xmm1, xmm7, xmm0
	vcvtdq2ps xmm3, xmm2
	vucomiss xmm1, xmm3
	jbe .L10004e
	lea rcx, [rax + 2*rax]
	movsxd rdx, edx
	mov rdi, rbx
	vmovsd xmm2, qword ptr [r13 + 4*rcx]
	vmovss xmm4, dword ptr [r13 + 4*rcx + 8]
	lea rsi, [rdx + 2*rdx]
	inc rdx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L1000d0:
	vmovaps xmm5, xmm2
	vaddss xmm2, xmm8, xmm3
	movzx r8d, word ptr [rdi + rsi - 2]
	vmaxss xmm3, xmm3, xmm0
	vmovaps xmm6, xmm4
	vminss xmm2, xmm2, xmm1
	vsubss xmm3, xmm2, xmm3
	vmovd xmm2, r8d
	movzx r8d, byte ptr [rdi + rsi]
	vpmovzxbd xmm2, xmm2
	vcvtdq2ps xmm4, xmm2
	vbroadcastss xmm2, xmm3
	vfmadd213ps xmm2, xmm4, xmm5
	vcvtsi2ss xmm4, xmm13, r8d
	vfmadd213ss xmm4, xmm3, xmm6
	cmp rdx, r14
	jge .L100040
	mov r8d, edx
	add rdi, 3
	inc rdx
	vcvtsi2ss xmm3, xmm14, r8d
	vucomiss xmm1, xmm3
	ja .L1000d0
	jmp .L100040
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L100140:
	vmovss xmm5, dword ptr [rsp + 52]
	mov rdx, qword ptr [rsp + 184]
	cmp edx, 4
	jae .L100170
	vmovaps xmm6, xmmword ptr [rsp + 208]
	xor eax, eax
	jmp .L100250
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L100170:
	vmovaps xmm6, xmmword ptr [rsp + 208]
	cmp edx, 32
	jae .L100190
	xor ecx, ecx
	jmp .L10020c
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L100190:
	mov rcx, qword ptr [rsp + 64]
	vbroadcastss ymm0, xmm6
	xor eax, eax
	.byte 0x0f,0x1f,0x40,0x00
.L1001a0:
	vmovups ymm1, ymmword ptr [r13 + 4*rax]
	vmovups ymm2, ymmword ptr [r13 + 4*rax + 32]
	vmovups ymm3, ymmword ptr [r13 + 4*rax + 64]
	vmovups ymm4, ymmword ptr [r13 + 4*rax + 96]
	vfmadd213ps ymm1, ymm0, ymmword ptr [r12 + 4*rax]
	vfmadd213ps ymm2, ymm0, ymmword ptr [r12 + 4*rax + 32]
	vfmadd213ps ymm3, ymm0, ymmword ptr [r12 + 4*rax + 64]
	vfmadd213ps ymm4, ymm0, ymmword ptr [r12 + 4*rax + 96]
	vmovups ymmword ptr [r12 + 4*rax], ymm1
	vmovups ymmword ptr [r12 + 4*rax + 32], ymm2
	vmovups ymmword ptr [r12 + 4*rax + 64], ymm3
	vmovups ymmword ptr [r12 + 4*rax + 96], ymm4
	add rax, 32
	cmp rcx, rax
	jne .L1001a0
	cmp ecx, edx
	je .L10026b
	mov rax, qword ptr [rsp + 64]
	mov rcx, rax
	test dl, 28
	je .L100250
.L10020c:
	mov rax, qword ptr [rsp + 168]
	vbroadcastss xmm0, xmm6
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L100220:
	vmovups xmm1, xmmword ptr [r13 + 4*rcx]
	vfmadd213ps xmm1, xmm0, xmmword ptr [r12 + 4*rcx]
	vmovups xmmword ptr [r12 + 4*rcx], xmm1
	add rcx, 4
	cmp rax, rcx
	jne .L100220
	mov rcx, rax
	cmp ecx, edx
	je .L10026b
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L100250:
	vmovss xmm0, dword ptr [r13 + 4*rax]
	vfmadd213ss xmm0, xmm6, dword ptr [r12 + 4*rax]
	vmovss dword ptr [r12 + 4*rax], xmm0
	inc rax
	cmp rdx, rax
	jne .L100250
.L10026b:
	mov rcx, qword ptr [rsp + 40]
	inc rcx
	cmp rcx, r14
	jge .L10028f
	vcvtsi2ss xmm0, xmm9, rcx
	add rbx, qword ptr [rsp + 176]
	vucomiss xmm5, xmm0
	ja .Lffff0
.L10028f:
	vmovaps ymm5, ymmword ptr [rsp + 224]
	vmovss xmm6, dword ptr [rip + int_aedd28]
	vmovaps ymm9, ymmword ptr [rip + pictures_block_ae96c0]
	vmovaps ymm10, ymmword ptr [rip + pictures_block_aec560]
	vmovaps ymm11, ymmword ptr [rip + pictures_block_aed180]
	vbroadcastss ymm12, dword ptr [rip + int_aedd28]
	vbroadcastss ymm13, dword ptr [rip + pictures_int_aee01c]
	cmp dword ptr [rsp + 152], 8
	mov r8, qword ptr [rsp + 32]
	vpcmpeqd xmm14, xmm14, xmm14
	mov r9d, 255
	jae .L100310
	vmovaps xmm2, xmmword ptr [rsp + 192]
	vbroadcastss xmm3, dword ptr [rip + int_aedd28]
	vbroadcastss xmm4, dword ptr [rip + pictures_int_aee01c]
	vmovss xmm8, dword ptr [rip + pictures_int_aee01c]
	xor eax, eax
	jmp .L100432
	.byte 0x66,0x90
.L100310:
	vmovss xmm8, dword ptr [rip + pictures_int_aee01c]
	mov rdx, qword ptr [rsp + 96]
	xor eax, eax
	mov rcx, r12
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L100330:
	vmovups ymm0, ymmword ptr [rcx]
	vmovups ymm1, ymmword ptr [rcx + 32]
	vmovups ymm2, ymmword ptr [rcx + 64]
	add rcx, 96
	vblendps ymm3, ymm0, ymm1, 146
	vblendps ymm4, ymm0, ymm1, 36
	vblendps ymm0, ymm1, ymm0, 36
	vshufps ymm1, ymm2, ymm2, 196
	vpermps ymm0, ymm11, ymm0
	vpermpd ymm1, ymm1, 196
	vblendps ymm3, ymm3, ymm2, 36
	vblendps ymm4, ymm4, ymm2, 73
	vpermps ymm4, ymm10, ymm4
	vpermps ymm3, ymm9, ymm3
	vblendps ymm0, ymm0, ymm1, 224
	vdivps ymm0, ymm0, ymm5
	vdivps ymm1, ymm3, ymm5
	vdivps ymm2, ymm4, ymm5
	vaddps ymm0, ymm12, ymm0
	vaddps ymm1, ymm12, ymm1
	vaddps ymm2, ymm12, ymm2
	vminps ymm0, ymm13, ymm0
	vminps ymm1, ymm13, ymm1
	vminps ymm2, ymm13, ymm2
	vcvttps2dq ymm0, ymm0
	vcvttps2dq ymm2, ymm2
	vcvttps2dq ymm1, ymm1
	vextracti128 xmm3, ymm0, 1
	vextracti128 xmm15, ymm2, 1
	vextracti128 xmm4, ymm1, 1
	vpackssdw xmm0, xmm0, xmm3
	vpackssdw xmm2, xmm2, xmm15
	vpackssdw xmm1, xmm1, xmm4
	vpackuswb xmm0, xmm0, xmm0
	vpunpcklbw xmm0, xmm0, xmm14
	vpackuswb xmm2, xmm2, xmm2
	vpackuswb xmm1, xmm1, xmm1
	vpunpcklbw xmm1, xmm1, xmm2
	vpunpcklwd xmm2, xmm1, xmm0
	vpunpckhwd xmm0, xmm1, xmm0
	vmovdqu xmmword ptr [r8 + rax + 16], xmm0
	vmovdqu xmmword ptr [r8 + rax], xmm2
	add rax, 32
	cmp rdx, rax
	jne .L100330
	vmovaps xmm2, xmmword ptr [rsp + 192]
	vbroadcastss xmm3, dword ptr [rip + int_aedd28]
	vbroadcastss xmm4, dword ptr [rip + pictures_int_aee01c]
	mov rcx, qword ptr [rsp + 112]
	mov rax, rcx
	cmp ecx, r15d
	je .Lfff10
.L100432:
	mov rdx, qword ptr [rsp + 144]
	lea rcx, [rax + 2*rax]
	lea rcx, [rdx + 4*rcx]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L100450:
	vmovsd xmm0, qword ptr [rcx - 8]
	vdivps xmm0, xmm0, xmm5
	vaddps xmm0, xmm0, xmm3
	vcmpltps xmm1, xmm4, xmm0
	vcvttss2si edi, xmm0
	vmovshdup xmm0, xmm0
	vshufps xmm1, xmm1, xmm1, 80
	vmovmskpd edx, xmm1
	mov esi, edx
	and sil, 1
	neg sil
	sbb esi, esi
	or sil, dil
	test dl, 2
	mov byte ptr [r8 + 4*rax], sil
	vcvttss2si esi, xmm0
	cmovne esi, r9d
	mov byte ptr [r8 + 4*rax + 1], sil
	vmovss xmm0, dword ptr [rcx]
	add rcx, 12
	vdivss xmm0, xmm0, xmm2
	vaddss xmm0, xmm0, xmm6
	vminss xmm0, xmm8, xmm0
	vcvttss2si edx, xmm0
	mov byte ptr [r8 + 4*rax + 2], dl
	mov byte ptr [r8 + 4*rax + 3], -1
	inc rax
	cmp r15, rax
	jne .L100450
	jmp .Lfff10
.L1004c5:
	xor edx, edx
.L1004c7:
	mov rbx, qword ptr [rip + free_ptr]
	mov rdi, r12
	mov r14d, edx
	vzeroupper
	call rbx
	mov rdi, r13
	call rbx
	mov rdi, qword ptr [rsp + 56]
	call rbx
	mov eax, r14d
	lea rsp, [rbp - 40]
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
	.size scale_to_square_thumbnail, . - scale_to_square_thumbnail
.endif

// Decodes one 8x8 JPEG block and applies the inverse transform.
.ifndef FROM_C_jpeg_decode_block
	.section .text.jpeg_decode_block,"ax",@progbits
	.globl jpeg_decode_block
	.type jpeg_decode_block,@function
jpeg_decode_block:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 408
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rsp - 116], edx
	xor ebp, ebp
	mov r15, -16
	vmovups ymmword ptr [rsp + 112], ymm0
	vmovups ymmword ptr [rsp + 80], ymm0
	vmovups ymmword ptr [rsp + 48], ymm0
	vmovups ymmword ptr [rsp + 16], ymm0
	vmovups ymmword ptr [rsp - 16], ymm0
	vmovups ymmword ptr [rsp - 48], ymm0
	vmovups ymmword ptr [rsp - 80], ymm0
	vmovups ymmword ptr [rsp - 112], ymm0
	movsxd rax, dword ptr [rsi + 16]
	movsxd rdx, dword ptr [rsi + 20]
	movsxd r8, dword ptr [rsi + 12]
	mov r11d, dword ptr [rdi + 20]
	imul rbx, rdx, 468
	imul rax, rax, 468
	shl r8, 7
	lea r9, [rdi + r8 + 28]
	lea r14, [rax + rdi + 540]
	lea rdx, [rdi + rbx + 2412]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L100590:
	test r11d, r11d
	je .L1005a0
	mov r10d, dword ptr [rdi + 16]
	dec r11d
	jmp .L1005fa
	.byte 0x66,0x90
.L1005a0:
	mov r12d, dword ptr [rdi + 8]
	mov r11d, dword ptr [rdi + 12]
	xor r10d, r10d
	cmp r11d, r12d
	jge .L1005f0
	cmp dword ptr [rdi + 24], 0
	jne .L1005f0
	mov r13, qword ptr [rdi]
	movsxd r10, r11d
	lea r8, [r10 + 1]
	mov dword ptr [rdi + 12], r8d
	movzx r10d, byte ptr [r13 + r10]
	cmp r10d, 255
	jne .L1005f0
	cmp r8d, r12d
	jge .L1005e0
	cmp byte ptr [r13 + r8], 0
	je .L100624
.L1005e0:
	xor r10d, r10d
	mov dword ptr [rdi + 24], 1
.L1005ea:
	mov dword ptr [rdi + 12], r11d
	.byte 0x66,0x90
.L1005f0:
	mov r11d, 7
	mov dword ptr [rdi + 16], r10d
.L1005fa:
	mov r8d, ebp
	mov dword ptr [rdi + 20], r11d
	add r8d, ebp
	shrx ebp, r10d, r11d
	and ebp, 1
	or ebp, r8d
	cmp ebp, dword ptr [r14 + 4*r15 + 68]
	jle .L100630
	inc r15
	jne .L100590
	jmp .L100b71
.L100624:
	add r11d, 2
	mov r10d, 255
	jmp .L1005ea
.L100630:
	add rax, rdi
	add ebp, dword ptr [rax + 4*r15 + 680]
	sub ebp, dword ptr [rax + 4*r15 + 748]
	movsxd rax, ebp
	movzx r15d, byte ptr [r14 + rax + 208]
	mov eax, 4294967295
	cmp r15d, 11
	ja .L100b76
	xor r14d, r14d
	test r15d, r15d
	je .L10071c
	mov eax, r15d
	jmp .L1006a6
.L10066f:
	xor r10d, r10d
	mov dword ptr [rdi + 24], 1
.L100679:
	mov dword ptr [rdi + 12], r11d
	nop dword ptr [rax]
.L100680:
	mov r11d, 7
	mov dword ptr [rdi + 16], r10d
.L10068a:
	mov r8d, r14d
	dec eax
	mov dword ptr [rdi + 20], r11d
	add r8d, r14d
	shrx r14d, r10d, r11d
	and r14d, 1
	or r14d, r8d
	test eax, eax
	je .L1006f9
.L1006a6:
	test r11d, r11d
	je .L1006b0
	dec r11d
	jmp .L10068a
.L1006b0:
	mov ebp, dword ptr [rdi + 8]
	mov r11d, dword ptr [rdi + 12]
	xor r10d, r10d
	cmp r11d, ebp
	jge .L100680
	cmp dword ptr [rdi + 24], 0
	jne .L100680
	mov r12, qword ptr [rdi]
	movsxd r10, r11d
	lea r8, [r10 + 1]
	mov dword ptr [rdi + 12], r8d
	movzx r10d, byte ptr [r12 + r10]
	cmp r10d, 255
	jne .L100680
	cmp r8d, ebp
	jge .L10066f
	cmp byte ptr [r12 + r8], 0
	jne .L10066f
	add r11d, 2
	mov r10d, 255
	jmp .L100679
.L1006f9:
	lea eax, [r15 - 1]
	mov r8d, 1
	shlx eax, r8d, eax
	cmp r14d, eax
	jge .L10071c
	mov eax, 4294967295
	shlx eax, eax, r15d
	lea r14d, [r14 + rax + 1]
.L10071c:
	add r14d, dword ptr [rsi + 32]
	lea rbx, [rbx + rdi + 2556]
	mov r12d, 1
	mov dword ptr [rsi + 32], r14d
	vcvtsi2ss xmm0, xmm15, r14d
	movzx eax, word ptr [r9]
	vcvtsi2ss xmm1, xmm15, eax
	vmulss xmm0, xmm0, xmm1
	vmovss dword ptr [rsp - 112], xmm0
.L100749:
	xor r13d, r13d
	mov rax, -16
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L100760:
	test r11d, r11d
	je .L100770
	dec r11d
	jmp .L1007ca
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L100770:
	mov ebp, dword ptr [rdi + 8]
	mov r11d, dword ptr [rdi + 12]
	xor r10d, r10d
	cmp r11d, ebp
	jge .L1007c0
	cmp dword ptr [rdi + 24], 0
	jne .L1007c0
	mov r14, qword ptr [rdi]
	movsxd r10, r11d
	lea r8, [r10 + 1]
	mov dword ptr [rdi + 12], r8d
	movzx r10d, byte ptr [r14 + r10]
	cmp r10d, 255
	jne .L1007c0
	cmp r8d, ebp
	jge .L1007ad
	cmp byte ptr [r14 + r8], 0
	je .L1007f5
.L1007ad:
	xor r10d, r10d
	mov dword ptr [rdi + 24], 1
.L1007b7:
	mov dword ptr [rdi + 12], r11d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1007c0:
	mov r11d, 7
	mov dword ptr [rdi + 16], r10d
.L1007ca:
	mov r8d, r13d
	mov dword ptr [rdi + 20], r11d
	add r8d, r13d
	shrx r13d, r10d, r11d
	and r13d, 1
	or r13d, r8d
	cmp r13d, dword ptr [rbx + 4*rax - 76]
	jle .L100810
	inc rax
	jne .L100760
	jmp .L100b71
.L1007f5:
	add r11d, 2
	mov r10d, 255
	jmp .L1007b7
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L100810:
	add r13d, dword ptr [rbx + 4*rax - 4]
	sub r13d, dword ptr [rbx + 4*rax + 64]
	movsxd rax, r13d
	movzx eax, byte ptr [rdx + rax + 208]
	mov r13d, eax
	shr r13d, 4
	and eax, 15
	je .L10093d
	add r13d, r12d
	cmp r13d, 63
	jg .L100b71
	xor r12d, r12d
	mov ebp, eax
	jmp .L100886
.L100849:
	xor r10d, r10d
	mov dword ptr [rdi + 24], 1
.L100853:
	mov dword ptr [rdi + 12], r11d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L100860:
	mov r11d, 7
	mov dword ptr [rdi + 16], r10d
.L10086a:
	mov r8d, r12d
	dec ebp
	mov dword ptr [rdi + 20], r11d
	add r8d, r12d
	shrx r12d, r10d, r11d
	and r12d, 1
	or r12d, r8d
	test ebp, ebp
	je .L1008e1
.L100886:
	test r11d, r11d
	je .L100890
	dec r11d
	jmp .L10086a
.L100890:
	mov r14d, dword ptr [rdi + 8]
	mov r11d, dword ptr [rdi + 12]
	xor r10d, r10d
	cmp r11d, r14d
	jge .L100860
	cmp dword ptr [rdi + 24], 0
	jne .L100860
	mov r15, qword ptr [rdi]
	movsxd r10, r11d
	lea r8, [r10 + 1]
	mov dword ptr [rdi + 12], r8d
	movzx r10d, byte ptr [r15 + r10]
	cmp r10d, 255
	jne .L100860
	cmp r8d, r14d
	jge .L100849
	cmp byte ptr [r15 + r8], 0
	jne .L100849
	add r11d, 2
	mov r10d, 255
	jmp .L100853
.L1008e1:
	lea r8d, [rax - 1]
	mov ebp, 1
	shlx r8d, ebp, r8d
	mov ebp, 4294967295
	shlx eax, ebp, eax
	mov ebp, 0
	or eax, 1
	cmp r12d, r8d
	movsxd r8, r13d
	cmovge eax, ebp
	movzx ebp, word ptr [r9 + 2*r8]
	inc r13d
	add eax, r12d
	mov r12d, r13d
	imul ebp, eax
	lea rax, [rip + pictures_data_3480530]
	movzx eax, byte ptr [r8 + rax]
	vcvtsi2ss xmm0, xmm15, ebp
	vmovss dword ptr [rsp + 4*rax - 112], xmm0
	cmp r12d, 64
	jl .L100749
	jmp .L100951
.L10093d:
	cmp r13d, 15
	jne .L100951
	add r12d, 16
	cmp r12d, 64
	jl .L100749
.L100951:
	vmovaps ymm0, ymmword ptr [rip + jpeg_dct_table]
	vmovaps ymm1, ymmword ptr [rip + pictures_block_54b1220]
	vmovaps ymm2, ymmword ptr [rip + pictures_block_54b1240]
	vmovaps ymm3, ymmword ptr [rip + pictures_block_54b1260]
	vmovaps ymm4, ymmword ptr [rip + pictures_block_54b1280]
	vmovaps ymm5, ymmword ptr [rip + pictures_block_54b12a0]
	vmovaps ymm6, ymmword ptr [rip + pictures_block_54b12c0]
	vmovaps ymm7, ymmword ptr [rip + pictures_block_54b12e0]
	xor eax, eax
	vxorps xmm8, xmm8, xmm8
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1009a0:
	vbroadcastss ymm10, dword ptr [rsp + rax - 112]
	vbroadcastss ymm9, dword ptr [rsp + rax - 108]
	vbroadcastss ymm12, dword ptr [rsp + rax - 104]
	vbroadcastss ymm11, dword ptr [rsp + rax - 100]
	vfmadd213ps ymm10, ymm0, ymm8
	vfmadd231ps ymm10, ymm1, ymm9
	vfmadd231ps ymm10, ymm2, ymm12
	vbroadcastss ymm12, dword ptr [rsp + rax - 96]
	vfmadd231ps ymm10, ymm3, ymm11
	vbroadcastss ymm11, dword ptr [rsp + rax - 92]
	vfmadd231ps ymm10, ymm4, ymm12
	vbroadcastss ymm12, dword ptr [rsp + rax - 88]
	vfmadd231ps ymm10, ymm5, ymm11
	vbroadcastss ymm11, dword ptr [rsp + rax - 84]
	vfmadd231ps ymm10, ymm6, ymm12
	vfmadd231ps ymm10, ymm7, ymm11
	vmovups ymmword ptr [rsp + rax + 144], ymm10
	add rax, 32
	cmp rax, 256
	jne .L1009a0
	movsxd rdx, dword ptr [rsi + 24]
	movsxd rax, ecx
	vmovups ymm0, ymmword ptr [rsp + 144]
	vmovups ymm1, ymmword ptr [rsp + 176]
	vmovups ymm2, ymmword ptr [rsp + 208]
	vmovups ymm3, ymmword ptr [rsp + 240]
	vmovups ymm4, ymmword ptr [rsp + 272]
	vmovups ymm5, ymmword ptr [rsp + 304]
	vmovups ymm6, ymmword ptr [rsp + 336]
	vmovups ymm7, ymmword ptr [rsp + 368]
	vbroadcastss ymm8, dword ptr [rip + pictures_int_aee218]
	vbroadcastss ymm10, dword ptr [rip + pictures_int_aee01c]
	vmovd xmm11, dword ptr [rip + block_ab7310]
	lea rdi, [rip + jpeg_dct_table]
	vxorps xmm9, xmm9, xmm9
	vxorps xmm12, xmm12, xmm12
	imul rdx, rax
	movsxd rax, dword ptr [rsp - 116]
	shl rdx, 6
	add rdx, qword ptr [rsi + 40]
	lea rcx, [rdx + 8*rax]
	mov rdx, -8
	xor eax, eax
	nop dword ptr [rax]
.L100ab0:
	vbroadcastss ymm14, dword ptr [rdi + 4*rdx + 32]
	vbroadcastss ymm13, dword ptr [rdi + 4*rdx + 64]
	vbroadcastss ymm15, dword ptr [rdi + 4*rdx + 128]
	vfmadd213ps ymm14, ymm0, ymm8
	vfmadd231ps ymm14, ymm1, ymm13
	vbroadcastss ymm13, dword ptr [rdi + 4*rdx + 96]
	vfmadd231ps ymm14, ymm2, ymm13
	vbroadcastss ymm13, dword ptr [rdi + 4*rdx + 192]
	vfmadd231ps ymm14, ymm3, ymm15
	vbroadcastss ymm15, dword ptr [rdi + 4*rdx + 160]
	vfmadd231ps ymm14, ymm4, ymm15
	vbroadcastss ymm15, dword ptr [rdi + 4*rdx + 256]
	vfmadd231ps ymm14, ymm5, ymm13
	vbroadcastss ymm13, dword ptr [rdi + 4*rdx + 224]
	inc rdx
	vfmadd231ps ymm14, ymm6, ymm13
	vfmadd231ps ymm14, ymm7, ymm15
	vcmpltps ymm13, ymm14, ymm9
	vminps ymm14, ymm10, ymm14
	vcvttps2dq ymm14, ymm14
	vextractf128 xmm15, ymm13, 1
	vpackssdw xmm13, xmm13, xmm15
	vpacksswb xmm13, xmm13, xmm13
	vextracti128 xmm15, ymm14, 1
	vpshufb xmm14, xmm14, xmm11
	vpshufb xmm15, xmm15, xmm11
	vpunpckldq xmm14, xmm14, xmm15
	vpblendvb xmm13, xmm14, xmm12, xmm13
	vmovq qword ptr [rcx], xmm13
	movsxd r8, dword ptr [rsi + 24]
	lea rcx, [rcx + 8*r8]
	jne .L100ab0
	jmp .L100b76
.L100b71:
	mov eax, 4294967295
.L100b76:
	add rsp, 408
	pop rbx
	pop r12
	pop r13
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
	.size jpeg_decode_block, . - jpeg_decode_block
.endif
