// The exact code of loader/online_protocol.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Copies a received name keeping only valid characters.
.ifndef FROM_C_sanitize_player_name
	.section .text.sanitize_player_name,"ax",@progbits
	.globl sanitize_player_name
	.type sanitize_player_name,@function
sanitize_player_name:
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rdi + 16], 0
	vmovups xmmword ptr [rdi], xmm0
	test edx, edx
	jle .L550ba
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	xor ecx, ecx
	movabs rbx, 288230376487256081
	xor r15d, r15d
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L54ef0:
	mov eax, r15d
	movzx r8d, byte ptr [rsi + rax]
	test r8b, r8b
	je .L550bd
	mov r10, rax
	xor r9d, r9d
	inc r10
	cmp r10d, edx
	jge .L54f14
	movzx r9d, byte ptr [rsi + r10]
.L54f14:
	test r8b, r8b
	js .L54f70
	lea r10d, [r8 - 32]
	mov r12d, 1
	cmp r10b, 94
	ja .L550a6
	movzx r10d, r8b
	lea r11d, [r10 - 34]
	cmp r11d, 58
	ja .L54f45
	bt rbx, r11
	jb .L550a6
.L54f45:
	cmp r10d, 126
	je .L550a6
	cmp r8b, 32
	mov r12d, 1
	setne r11b
	test ecx, ecx
	setne r10b
	or r10b, r11b
	jmp .L55031
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L54f70:
	lea r10d, [r8 + 62]
	mov r11d, 2
	cmp r10b, 30
	jb .L54fc0
	mov r10d, r8d
	mov r11d, 3
	and r10b, -16
	cmp r10b, -32
	je .L54fc0
	lea ebx, [r8 + 16]
	xor r12d, r12d
	mov r11d, 4
	mov r10d, 0
	cmp bl, 4
	movabs rbx, 288230376487256081
	ja .L54ffc
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L54fc0:
	lea r10d, [r11 + r15]
	cmp r10d, edx
	jle .L54fce
	xor r10d, r10d
	jmp .L54ff9
.L54fce:
	movsxd r12, r15d
	mov r13d, r11d
	mov r14d, 2
	add r12, rsi
	nop dword ptr [rax]
.L54fe0:
	movzx r10d, byte ptr [r12 + r14 - 1]
	cmp r10b, -64
	setl r10b
	jge .L54ff9
	cmp r14, r13
	lea r14, [r14 + 1]
	jb .L54fe0
.L54ff9:
	mov r12d, r11d
.L54ffc:
	cmp r8b, -32
	jne .L5500f
	cmp r9d, 160
	jb .L550a0
.L5500f:
	cmp r8b, -19
	jne .L55022
	cmp r9d, 159
	.byte 0x0f,0x87,0x7e,0x00,0x00,0x00
.L55022:
	cmp r8b, -16
	jne .L55031
	cmp r9d, 144
	jb .L550a0
.L55031:
	cmp r8b, -12
	setne r8b
	cmp r9d, 144
	setb r9b
	or r9b, r8b
	cmp r9b, 1
	jne .L550a0
	test r10b, r10b
	je .L550a0
	lea r13d, [r12 + rcx]
	cmp r13d, 23
	jg .L550a6
	movsxd rcx, ecx
	add rax, rsi
	mov r8d, r12d
	mov rbx, rsi
	mov r14d, edx
	mov qword ptr [rbp - 48], rdi
	add rcx, rdi
	mov rsi, rax
	mov rdx, r8
	mov rdi, rcx
	call qword ptr [rip + memcpy_ptr]
	mov rdi, qword ptr [rbp - 48]
	mov rsi, rbx
	movabs rbx, 288230376487256081
	mov edx, r14d
	jmp .L550a9
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L550a0:
	mov r12d, 1
.L550a6:
	mov r13d, ecx
.L550a9:
	add r15d, r12d
	mov ecx, r13d
	cmp r15d, edx
	jl .L54ef0
	jmp .L550c0
.L550ba:
	xor eax, eax
	ret
.L550bd:
	mov r13d, ecx
.L550c0:
	xor eax, eax
	test r13d, r13d
	je .L550e5
	movsxd rcx, r13d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L550d0:
	cmp byte ptr [rdi + rcx - 1], 32
	jne .L550e3
	mov byte ptr [rdi + rcx - 1], 0
	dec rcx
	jne .L550d0
	jmp .L550e5
.L550e3:
	mov eax, ecx
.L550e5:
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
	.size sanitize_player_name, . - sanitize_player_name
.endif

// Reads the member list after a rejoin and matches the players.
.ifndef FROM_C_handle_rejoin_member_list
	.section .text.handle_rejoin_member_list,"ax",@progbits
	.globl handle_rejoin_member_list
	.type handle_rejoin_member_list,@function
handle_rejoin_member_list:
	lea ecx, [rdi - 8]
	movzx eax, byte ptr [rip + roster_packet_sequence]
	add edi, 23
	test ecx, ecx
	cmovns edi, ecx
	sar edi, 5
	cmp edi, eax
	jne .L556c2
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1080
	mov r12d, dword ptr [rip + session_member_capacity]
	lea rsi, [rip + data_411f760]
	lea rdi, [rbp - 1120]
	shr r12d, 5
	cmp r12d, eax
	cmovae r12d, eax
	mov ebx, r12d
	shl ebx, 5
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	test r12d, r12d
	je .L5568b
	mov r13d, r12d
	lea r14, [rbp - 1112]
	lea r15, [rbp - 96]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L55660:
	mov rdi, r15
	mov rsi, r14
	mov edx, 24
	call sanitize_player_name
	vmovaps xmm0, xmmword ptr [rbp - 96]
	mov rax, qword ptr [rbp - 80]
	mov qword ptr [r14 + 16], rax
	vmovups xmmword ptr [r14], xmm0
	add r14, 32
	dec r13
	jne .L55660
.L5568b:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	movabs rax, 627065225248
	je .L556d1
	lea rsi, [rbp - 64]
	mov rdi, rax
	mov edx, 16
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	je .L556ec
.L556b5:
	mov qword ptr [rip + menu_arena_size], 0
	jmp .L55734
.L556c2:
	mov edi, 4294967283
	mov esi, 3
	jmp finish_session_rejoin
.L556d1:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 64]
	mov rsi, rax
	mov ecx, 16
	call read_game_memory
	test eax, eax
	jne .L556b5
.L556ec:
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rip + menu_arena_start_address], rax
	xor eax, eax
	cmp rcx, 16777217
	cmovb rax, rcx
	mov qword ptr [rip + menu_arena_size], rax
	jae .L55734
	test r12d, r12d
	je .L55755
	mov rsi, qword ptr [rip + session_member_list_address]
	lea rdx, [rbp - 1120]
	mov edi, 6
	mov ecx, ebx
	call write_online_box
	test eax, eax
	je .L55755
.L55734:
	mov edi, 4294967283
	mov esi, 3
	call finish_session_rejoin
.L55743:
	add rsp, 1080
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L55755:
	movzx eax, word ptr [rip + data_411f75a]
	mov word ptr [rip + online_protocol_data_36c1324], r12w
	mov word ptr [rip + online_protocol_data_36c1326], ax
	inc dword ptr [rip + online_protocol_data_36c1328]
	cmp qword ptr [rip + rejoin_deadline_at], 0
	movzx eax, byte ptr [rip + session_phase]
	setne cl
	test al, al
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L557ba
	lea rdi, [rip + aVi2getherBackI]
	xor eax, eax
	mov word ptr [rip + session_phase], 0
	call log_printf
	and byte ptr [rip + data_36c1306], -33
	mov qword ptr [rip + rejoin_deadline_at], 0
	jmp .L55743
.L557ba:
	cmp dword ptr [rip + data_36c1310], 1
	jne .L55743
	add al, -5
	mov dword ptr [rip + data_36c1310], 0
	cmp al, -3
	ja .L55843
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
.L55843:
	mov word ptr [rip + session_phase], 0
	jmp .L55743
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size handle_rejoin_member_list, . - handle_rejoin_member_list
.endif

// Applies the server's player list and session rules.
.ifndef FROM_C_handle_roster_packet
	.section .text.handle_roster_packet,"ax",@progbits
	.globl handle_roster_packet
	.type handle_roster_packet,@function
handle_roster_packet:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	add edi, -20
	movzx r9d, byte ptr [rip + roster_packet_session]
	movsxd rax, edi
	imul rax, rax, 1321528399
	mov rcx, rax
	sar rax, 35
	shr rcx, 63
	add eax, ecx
	cmp eax, r9d
	jne .L561d0
	cmp dword ptr [rip + data_36c16ec], 0
	je .L561d0
	mov eax, dword ptr [rip + online_session_status]
	cmp eax, 3
	je .L561d0
	test eax, eax
	je .L561d0
	mov eax, dword ptr [rip + online_packet_header]
	cmp eax, dword ptr [rip + own_session_member_id]
	jne .L561d0
	movzx ecx, byte ptr [rip + roster_packet_counts]
	movzx ebx, byte ptr [rip + roster_packet_first_index]
	movzx r14d, byte ptr [rip + server_packet_body]
	cmp bl, cl
	mov byte ptr [rbp - 41], cl
	setae al
	cmp cl, 65
	setae cl
	cmp r14b, 65
	setae dl
	or dl, cl
	or dl, al
	jne .L561d0
	movzx r8d, word ptr [rip + roster_packet_sequence]
	cmp dword ptr [rip + has_roster_sequence], 0
	je .L55b6b
	mov eax, r8d
	sub ax, word ptr [rip + last_roster_sequence]
	test ax, ax
	jle .L561d0
.L55b6b:
	movzx eax, word ptr [rip + session_member_table]
	movzx ecx, byte ptr [rip + online_protocol_byte_42f598a]
	mov qword ptr [rbp - 64], rsi
	mov word ptr [rbp - 44], r8w
	mov qword ptr [rbp - 56], r9
	cmp r8w, ax
	jne .L55bad
	cmp cl, byte ptr [rbp - 41]
	jne .L55bad
	cmp byte ptr [rip + byte_42f598b], r14b
	jne .L55bad
	mov r15, qword ptr [rip + roster_update_stamp]
	bt r15, rbx
	jb .L561d0
	jmp .L55c04
.L55bad:
	test cl, cl
	setne cl
	cmp r8w, ax
	sets al
	test cl, al
	jne .L561d0
	lea rdi, [rip + session_member_table]
	mov edx, 2064
	xor esi, esi
	xor r15d, r15d
	call qword ptr [rip + memset_ptr]
	movzx r8d, word ptr [rbp - 44]
	mov r9, qword ptr [rbp - 56]
	movzx eax, byte ptr [rbp - 41]
	mov word ptr [rip + session_member_table], r8w
	mov byte ptr [rip + online_protocol_byte_42f598a], al
	mov byte ptr [rip + byte_42f598b], r14b
	bt r15, rbx
	jb .L561d0
.L55c04:
	movzx ecx, byte ptr [rbp - 41]
	mov eax, 1
	shlx rax, rax, rbx
	test r9, r9
	je .L55dae
	mov qword ptr [rbp - 72], rax
	mov eax, dword ptr [rip + session_member_count]
	movzx r14d, byte ptr [rip + roster_member_total]
	mov qword ptr [rbp - 80], rcx
	xor ebx, ebx
	lea rdi, [rip + online_receive_buffer]
	lea r15, [rip + session_member_table]
	mov qword ptr [rbp - 96], rax
	shl rax, 5
	mov qword ptr [rbp - 88], rax
	jmp .L55c82
.L55c4f:
	movzx r8d, word ptr [rbp - 44]
	mov r9, qword ptr [rbp - 56]
	lea rdi, [rip + online_receive_buffer]
	lea r15, [rip + session_member_table]
.L55c66:
	movzx r14d, byte ptr [rip + roster_member_total]
	mov rcx, qword ptr [rbp - 112]
	mov word ptr [rcx + 2], ax
.L55c76:
	inc rbx
	cmp rbx, r9
	je .L55d9f
.L55c82:
	lea rax, [rbx + 4*rbx]
	mov edx, 0
	lea rcx, [rax + 4*rax]
	movzx eax, r14b
	add rcx, rbx
	movzx r13d, byte ptr [rdi + rcx + 28]
	test al, al
	je .L55cc1
	mov edx, eax
	shl edx, 5
	lea rsi, [rdx + r15 - 16]
	mov rdx, rax
	nop dword ptr [rax]
.L55cb0:
	cmp word ptr [rsi], r13w
	jb .L55cc1
	add rsi, -32
	dec rdx
	jne .L55cb0
	xor edx, edx
.L55cc1:
	test r13b, r13b
	je .L55c76
	cmp r14b, 64
	je .L55c76
	sub eax, edx
	mov r12d, edx
	jle .L55ce2
	mov rdx, r12
	shl rdx, 5
	cmp word ptr [rdx + r15 + 16], r13w
	je .L55c76
.L55ce2:
	mov rdx, r12
	lea rcx, [rdi + rcx + 28]
	shl r12, 5
	shl rdx, 5
	lea rsi, [r12 + r15 + 16]
	mov qword ptr [rbp - 104], rcx
	lea rdi, [rdx + r15 + 48]
	movsxd rdx, eax
	mov qword ptr [rbp - 112], rsi
	shl rdx, 5
	call qword ptr [rip + memmove_ptr]
	mov rsi, qword ptr [rbp - 104]
	inc r14b
	lea rdi, [r12 + r15 + 24]
	mov edx, 24
	mov byte ptr [rip + roster_member_total], r14b
	mov qword ptr [r12 + r15 + 16], 0
	mov word ptr [r12 + r15 + 16], r13w
	add rsi, 2
	call sanitize_player_name
	cmp dword ptr [rbp - 96], 0
	mov ax, 65535
	jle .L55c4f
	movzx r8d, word ptr [rbp - 44]
	mov r9, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 88]
	xor ecx, ecx
	lea rdi, [rip + online_receive_buffer]
	lea r15, [rip + session_member_table]
	lea rsi, [rip + session_member_slots]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L55d80:
	cmp word ptr [rcx + rsi], r13w
	je .L55d95
	add rcx, 32
	cmp rdx, rcx
	jne .L55d80
	jmp .L55c66
.L55d95:
	movzx eax, word ptr [rcx + rsi + 2]
	jmp .L55c66
.L55d9f:
	mov r15, qword ptr [rip + roster_update_stamp]
	mov rcx, qword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 72]
.L55dae:
	or r15, rax
	cmp byte ptr [rbp - 41], 64
	mov rax, -1
	shlx rcx, rax, rcx
	mov qword ptr [rip + roster_update_stamp], r15
	not rcx
	cmove rcx, rax
	cmp r15, rcx
	jne .L561d0
	movzx r14d, byte ptr [rip + roster_member_total]
	test r14d, r14d
	je .L561df
	movzx eax, word ptr [rip + own_roster_id]
	cmp r14b, 4
	jae .L55dff
	xor ecx, ecx
	xor edx, edx
	jmp .L56086
.L55dff:
	cmp r14b, 32
	jae .L55e0e
	xor ecx, ecx
	xor edx, edx
	jmp .L56007
.L55e0e:
	vpbroadcastd ymm2, dword ptr [rip + int_aedf08]
	vmovd xmm0, eax
	mov edx, r14d
	mov ecx, r14d
	vpxor xmm1, xmm1, xmm1
	xor esi, esi
	lea rdi, [rip + session_member_table]
	vpxor xmm3, xmm3, xmm3
	vpxor xmm4, xmm4, xmm4
	vpxor xmm5, xmm5, xmm5
	shr edx, 5
	and ecx, -32
	shl edx, 10
	vpbroadcastw xmm0, xmm0
.L55e48:
	vmovd xmm6, dword ptr [rsi + rdi + 16]
	vmovd xmm7, dword ptr [rsi + rdi + 272]
	vmovd xmm8, dword ptr [rsi + rdi + 528]
	vmovd xmm9, dword ptr [rsi + rdi + 784]
	vpinsrw xmm6, xmm6, word ptr [rsi + rdi + 48], 1
	vpinsrw xmm7, xmm7, word ptr [rsi + rdi + 304], 1
	vpinsrw xmm8, xmm8, word ptr [rsi + rdi + 560], 1
	vpinsrw xmm9, xmm9, word ptr [rsi + rdi + 816], 1
	vpinsrw xmm6, xmm6, word ptr [rsi + rdi + 80], 2
	vpinsrw xmm7, xmm7, word ptr [rsi + rdi + 336], 2
	vpinsrw xmm8, xmm8, word ptr [rsi + rdi + 592], 2
	vpinsrw xmm9, xmm9, word ptr [rsi + rdi + 848], 2
	vpinsrw xmm6, xmm6, word ptr [rsi + rdi + 112], 3
	vpinsrw xmm7, xmm7, word ptr [rsi + rdi + 368], 3
	vpinsrw xmm8, xmm8, word ptr [rsi + rdi + 624], 3
	vpinsrw xmm9, xmm9, word ptr [rsi + rdi + 880], 3
	vpinsrw xmm6, xmm6, word ptr [rsi + rdi + 144], 4
	vpinsrw xmm7, xmm7, word ptr [rsi + rdi + 400], 4
	vpinsrw xmm8, xmm8, word ptr [rsi + rdi + 656], 4
	vpinsrw xmm9, xmm9, word ptr [rsi + rdi + 912], 4
	vpinsrw xmm6, xmm6, word ptr [rsi + rdi + 176], 5
	vpinsrw xmm7, xmm7, word ptr [rsi + rdi + 432], 5
	vpinsrw xmm8, xmm8, word ptr [rsi + rdi + 688], 5
	vpinsrw xmm9, xmm9, word ptr [rsi + rdi + 944], 5
	vpinsrw xmm6, xmm6, word ptr [rsi + rdi + 208], 6
	vpinsrw xmm7, xmm7, word ptr [rsi + rdi + 464], 6
	vpinsrw xmm8, xmm8, word ptr [rsi + rdi + 720], 6
	vpinsrw xmm9, xmm9, word ptr [rsi + rdi + 976], 6
	vpinsrw xmm6, xmm6, word ptr [rsi + rdi + 240], 7
	vpinsrw xmm7, xmm7, word ptr [rsi + rdi + 496], 7
	vpinsrw xmm8, xmm8, word ptr [rsi + rdi + 752], 7
	vpinsrw xmm9, xmm9, word ptr [rsi + rdi + 1008], 7
	add rsi, 1024
	vpcmpeqw xmm6, xmm6, xmm0
	vpmovzxwd ymm6, xmm6
	vpand ymm6, ymm6, ymm2
	vpor ymm1, ymm1, ymm6
	vpcmpeqw xmm6, xmm7, xmm0
	vpmovzxwd ymm6, xmm6
	vpand ymm6, ymm6, ymm2
	vpor ymm3, ymm3, ymm6
	vpcmpeqw xmm6, xmm8, xmm0
	vpmovzxwd ymm6, xmm6
	vpand ymm6, ymm6, ymm2
	vpor ymm4, ymm4, ymm6
	vpcmpeqw xmm6, xmm9, xmm0
	vpmovzxwd ymm6, xmm6
	vpand ymm6, ymm6, ymm2
	vpor ymm5, ymm5, ymm6
	cmp rdx, rsi
	jne .L55e48
	vpor ymm0, ymm3, ymm1
	vpor ymm0, ymm4, ymm0
	vpor ymm0, ymm5, ymm0
	vextracti128 xmm1, ymm0, 1
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vmovd edx, xmm0
	cmp ecx, r14d
	je .L560b0
	test r14b, 28
	je .L56086
.L56007:
	vpbroadcastd xmm2, dword ptr [rip + int_aedf08]
	vmovd xmm1, eax
	mov rsi, rcx
	mov ecx, r14d
	vmovd xmm0, edx
	lea rdi, [rip + session_member_table]
	mov edx, esi
	and ecx, -4
	shl edx, 5
	sub rsi, rcx
	vpbroadcastw xmm1, xmm1
	lea rdx, [rdx + rdi + 112]
.L5603a:
	vmovd xmm3, dword ptr [rdx - 96]
	vpinsrw xmm3, xmm3, word ptr [rdx - 64], 1
	vpinsrw xmm3, xmm3, word ptr [rdx - 32], 2
	vpinsrw xmm3, xmm3, word ptr [rdx], 3
	sub rdx, -128
	add rsi, 4
	vpcmpeqw xmm3, xmm3, xmm1
	vpmovzxwd xmm3, xmm3
	vpand xmm3, xmm3, xmm2
	vpor xmm0, xmm0, xmm3
	jne .L5603a
	vpshufd xmm1, xmm0, 238
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vmovd edx, xmm0
	cmp ecx, r14d
	je .L560b0
.L56086:
	mov esi, ecx
	lea rdi, [rip + session_member_table]
	shl esi, 5
	lea rsi, [rsi + rdi + 16]
	mov rdi, r14
	sub rdi, rcx
.L5609d:
	xor ecx, ecx
	cmp word ptr [rsi], ax
	sete cl
	add rsi, 32
	or edx, ecx
	dec rdi
	jne .L5609d
.L560b0:
	test edx, edx
	je .L561df
	lea rdi, [rip + session_member_slots]
	lea rsi, [rip + online_protocol_data_42f5998]
	mov edx, 2048
	movzx r15d, r8w
	mov ebx, r8d
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov ecx, dword ptr [rip + data_411f764]
	movzx eax, byte ptr [rip + online_protocol_data_411f763]
	movzx r10d, byte ptr [rip + online_protocol_data_411f765]
	movzx r8d, word ptr [rip + data_411f75e]
	movzx r9d, word ptr [rip + data_411f760]
	xor edx, edx
	mov word ptr [rip + last_roster_sequence], bx
	movzx r11d, byte ptr [rip + online_protocol_data_411f769]
	lea rbx, [rip + aPublic_1]
	mov dword ptr [rip + session_member_count], r14d
	cmp cl, 65
	mov word ptr [rip + data_36c1706], r8w
	mov word ptr [rip + roster_entry_count], r9w
	mov dword ptr [rip + has_roster_sequence], 1
	cmovae ecx, edx
	and r10d, 63
	and al, 1
	mov byte ptr [rip + session_player_counts], al
	movzx eax, byte ptr [rip + online_protocol_data_411f76a]
	mov byte ptr [rip + data_36c170f], cl
	mov byte ptr [rip + data_36c1711], r11b
	movzx ecx, cl
	mov byte ptr [rip + session_voice_state], al
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rip + data_36c1713], r10b
	mov qword ptr [rip + online_next_keepalive_at], rax
	lea rax, [rip + aPrivate_0]
	cmove rbx, rax
	sub rsp, 8
	lea rdi, [rip + aVi2getherRoste]
	mov esi, r15d
	mov edx, r14d
	xor eax, eax
	push r10
	push r11
	push rbx
	call log_printf
	add rsp, 32
	cmp dword ptr [rip + online_session_status], 1
	jne .L561d0
	mov dword ptr [rip + online_session_status], 2
	xor edi, edi
	xor esi, esi
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp finish_session_rejoin
.L561d0:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L561df:
	mov rdx, qword ptr [rbp - 64]
	lea rdi, [rip + aNotInTheRoster]
	mov esi, 11
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	jmp leave_online_session
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size handle_roster_packet, . - handle_roster_packet
.endif

// Parses an incoming realtime sync packet with poses, events and entities.
.ifndef FROM_C_handle_realtime_packet
	.section .text.handle_realtime_packet,"ax",@progbits
	.globl handle_realtime_packet
	.type handle_realtime_packet,@function
handle_realtime_packet:
	test edi, edi
	je .L562ce
	cmp dword ptr [rip + clock_sample_table], 0
	je .L562ce
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1304
	mov r14d, edi
	mov rbx, rsi
	lea rdi, [rip + online_protocol_int_41770f0]
	mov edx, 13464
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbp - 112], xmm0
	cmp r14d, 1172
	ja .L562b6
	cmp r14d, 4
	jae .L5629a
.L5626b:
	mov byte ptr [rip + realtime_room_mode], 0
.L56272:
	mov dword ptr [rip + online_protocol_int_41770f0], 0
	mov word ptr [rip + realtime_receive_gap], 0
.L56285:
	mov word ptr [rip + online_protocol_data_41770f6], 0
.L5628e:
	mov dword ptr [rip + realtime_room_number], 0
	jmp .L562b6
.L5629a:
	cmp dword ptr [rip + online_packet_header], 810964562
	jne .L562b6
	cmp r14d, 6
	jb .L5626b
	cmp word ptr [rip + roster_packet_sequence], 0
	je .L562d2
.L562b6:
	inc qword ptr [rip + realtime_stats]
.L562bd:
	add rsp, 1304
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L562ce:
	vzeroupper
	ret
.L562d2:
	cmp r14d, 6
	je .L5626b
	movzx eax, byte ptr [rip + data_411f75e]
	mov byte ptr [rip + realtime_room_mode], al
	cmp r14d, 7
	jne .L56301
	mov dword ptr [rip + online_protocol_int_41770f0], 0
.L562f5:
	mov dword ptr [rip + realtime_receive_gap], 0
	jmp .L5628e
.L56301:
	cmp r14d, 12
	jb .L56272
	mov edx, dword ptr [rip + data_411f760]
	movzx ecx, byte ptr [rip + online_protocol_data_411f75f]
	mov dword ptr [rip + online_protocol_int_41770f0], edx
	cmp r14d, 14
	jb .L562f5
	movzx edx, word ptr [rip + data_411f764]
	mov word ptr [rip + realtime_receive_gap], dx
	cmp r14d, 16
	jb .L56285
	movzx edx, word ptr [rip + roster_packet_first_index]
	mov word ptr [rip + online_protocol_data_41770f6], dx
	cmp r14d, 19
	jbe .L5628e
	mov edi, dword ptr [rip + server_packet_body]
	lea rsi, [rip + server_packet_login_data]
	mov edx, r14d
	mov qword ptr [rbp - 128], rsi
	lea rsi, [rdx - 20]
	mov qword ptr [rbp - 120], rsi
	mov dword ptr [rip + realtime_room_number], edi
	test cl, 1
	jne .L5640f
.L5637f:
	movzx eax, al
	dec eax
	cmp eax, 14
	ja .L576a3
	lea rcx, [rip + jpt_5639B]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	lea rdx, [rip + realtime_peer_record]
	lea rcx, [rip + online_protocol_data_4178a91]
	lea rdi, [rbp - 128]
	mov esi, 24
	call decode_packet_string
	cmp dword ptr [rbp - 112], 0
	jne .L563f7
	mov rax, qword ptr [rbp - 120]
	cmp rax, 32
	jb .L563f0
	mov rcx, qword ptr [rbp - 128]
	lea rdx, [rax - 32]
	mov qword ptr [rbp - 120], rdx
	test rcx, rcx
	je .L563e6
	vmovups ymm0, ymmword ptr [rcx]
	vmovups ymmword ptr [rip + online_protocol_block_4178aaa], ymm0
.L563e6:
	cmp rdx, 2
	jae .L57ac5
.L563f0:
	mov dword ptr [rbp - 112], 4294967295
.L563f7:
	mov dword ptr [rip + online_protocol_int_4178aca], 0
	mov word ptr [rip + online_protocol_short_4178ace], 0
	jmp .L57f9d
.L5640f:
	test rsi, rsi
	je .L562b6
	lea rax, [rip + online_protocol_data_411f76d]
	add rdx, -21
	mov qword ptr [rbp - 128], rax
	movzx eax, byte ptr [rip + server_packet_login_data]
	mov qword ptr [rbp - 120], rdx
	mov qword ptr [rbp - 152], rax
	add eax, -9
	cmp al, -8
	jb .L562b6
	lea rax, [rip + online_protocol_data_4177120]
	xor r12d, r12d
	mov qword ptr [rbp - 144], rax
.L56455:
	cmp dword ptr [rbp - 112], 0
	jne .L575ae
	mov rax, qword ptr [rbp - 120]
	cmp rax, 2
	jb .L575ae
	mov r15, qword ptr [rbp - 128]
	lea rcx, [r15 + 2]
	mov qword ptr [rbp - 128], rcx
	lea rcx, [rax - 2]
	mov qword ptr [rbp - 120], rcx
	test r15, r15
	je .L5648c
	movzx edx, word ptr [r15]
	jmp .L5648e
.L5648c:
	xor edx, edx
.L5648e:
	lea rsi, [rip + clock_sample_table]
	mov word ptr [rsi + 2*r12 + 357326], dx
	cmp rcx, 2
	jb .L562b6
	lea rcx, [r15 + 4]
	add rax, -4
	mov qword ptr [rbp - 128], rcx
	mov qword ptr [rbp - 120], rax
	movzx r13d, word ptr [r15 + 2]
	sub rax, r13
	jb .L562b6
	imul rdx, r12, 816
	add rcx, r13
	vxorps xmm0, xmm0, xmm0
	xor esi, esi
	mov qword ptr [rbp - 128], rcx
	lea rcx, [rip + clock_sample_table]
	mov qword ptr [rbp - 120], rax
	lea r14, [rdx + rcx + 357344]
	lea rcx, [rbp - 1312]
	mov edx, 816
	mov rdi, r14
	vmovups xmmword ptr [rcx], xmm0
	call qword ptr [rip + memset_ptr]
	test r13, r13
	je .L57780
	lea rax, [r15 + 5]
	mov qword ptr [rbp - 1328], rax
	lea rax, [r13 - 1]
	mov qword ptr [rbp - 1320], rax
	movzx ecx, byte ptr [r15 + 4]
	lea edx, [rcx - 1]
	mov byte ptr [r14], cl
	cmp edx, 26
	ja .L59d12
	lea rsi, [rip + jpt_56547]
	movsxd rcx, dword ptr [rsi + 4*rdx]
	add rcx, rsi
	jmp rcx
	test rax, rax
	je .L56678
	lea rax, [r15 + 6]
	add r13, -2
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, byte ptr [r15 + 5]
	mov byte ptr [r14 + 8], al
	jmp .L57507
	test rax, rax
	je .L56a8d
	lea rax, [r15 + 6]
	add r13, -2
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, byte ptr [r15 + 5]
	jmp .L56aa6
	test rax, rax
	je .L56ac3
	lea rax, [r15 + 6]
	mov qword ptr [rbp - 1328], rax
	mov rax, r13
	add rax, -2
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 5]
	mov byte ptr [r14 + 8], al
	je .L56c5c
	lea rax, [r15 + 7]
	add r13, -3
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, byte ptr [r15 + 6]
	mov byte ptr [r14 + 9], al
	jmp .L57507
	cmp r13w, 2
	jbe .L56a7c
	lea rax, [r15 + 7]
	mov qword ptr [rbp - 1328], rax
	mov rax, r13
	add rax, -3
	mov qword ptr [rbp - 1320], rax
	movzx eax, word ptr [r15 + 5]
	mov word ptr [r14 + 8], ax
	je .L567f4
.L56628:
	lea rax, [r15 + 8]
	add r13, -4
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, byte ptr [r15 + 7]
	mov byte ptr [r14 + 10], al
	jmp .L57507
	test rax, rax
	je .L56678
	lea rax, [r15 + 6]
	add r13, -2
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	cmp byte ptr [r15 + 5], 0
	setne al
	mov byte ptr [r14 + 8], al
	jmp .L57507
.L56678:
	mov eax, 4294967295
	mov qword ptr [rbp - 1312], rax
	xor eax, eax
	mov qword ptr [rbp - 1304], 0
	mov byte ptr [r14 + 8], al
	jmp .L57507
	cmp r13w, 4
	ja .L56ad2
	mov eax, 4294967295
	mov dword ptr [r14 + 8], 0
	jmp .L56b00
	cmp r13w, 2
	ja .L56b21
	mov eax, 4294967295
	mov qword ptr [rbp - 1312], rax
	xor eax, eax
	mov qword ptr [rbp - 1304], 0
	mov word ptr [r14 + 8], ax
	jmp .L57507
	test rax, rax
	je .L56c7e
	lea rax, [r15 + 6]
	add r13, -2
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, byte ptr [r15 + 5]
	jmp .L56c97
	test rax, rax
	je .L56cff
	lea rax, [r15 + 6]
	mov qword ptr [rbp - 1328], rax
	mov rax, r13
	add rax, -2
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 5]
	mov byte ptr [r14 + 8], al
	je .L570bb
	lea rax, [r15 + 7]
	mov qword ptr [rbp - 1328], rax
	mov rax, r13
	add rax, -3
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 6]
	mov byte ptr [r14 + 9], al
	je .L571f1
	lea rax, [r15 + 8]
	lea rcx, [r13 - 4]
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], rcx
	movzx ecx, byte ptr [r15 + 7]
	mov byte ptr [r14 + 10], cl
	cmp r13w, 7
	ja .L57277
	mov eax, 4294967295
	jmp .L570c7
	test rax, rax
	je .L56a7c
	lea rax, [r15 + 6]
	mov qword ptr [rbp - 1328], rax
	mov rax, r13
	add rax, -2
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 5]
	mov byte ptr [r14 + 8], al
	je .L570e6
	lea rax, [r15 + 7]
	mov qword ptr [rbp - 1328], rax
	mov rax, r13
	add rax, -3
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 6]
	mov byte ptr [r14 + 9], al
	jne .L56628
.L567f4:
	mov eax, 4294967295
	jmp .L570f0
	cmp r13w, 2
	ja .L56b46
	mov eax, 4294967295
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	xor eax, eax
	jmp .L56b61
	cmp r13w, 4
	ja .L56b73
	mov eax, 4294967295
	mov qword ptr [r14 + 8], 0
	jmp .L57066
	test rax, rax
	je .L56d10
	lea rax, [r15 + 6]
	add r13, -2
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, byte ptr [r15 + 5]
	jmp .L56d29
	test rax, rax
	je .L56d49
	lea rax, [r15 + 6]
	mov qword ptr [rbp - 1328], rax
	lea rax, [r13 - 2]
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 5]
	mov byte ptr [r14 + 8], al
	cmp r13w, 3
	ja .L56e4c
	mov eax, 4294967295
	jmp .L56d53
	test rax, rax
	je .L56d84
	lea rax, [r15 + 6]
	mov qword ptr [rbp - 1328], rax
	mov rax, r13
	add rax, -2
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 5]
	mov byte ptr [r14 + 8], al
	je .L5710d
	lea rax, [r15 + 7]
	mov qword ptr [rbp - 1328], rax
	lea rax, [r13 - 3]
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 6]
	mov byte ptr [r14 + 9], al
	cmp r13w, 4
	ja .L5714d
	mov eax, 4294967295
	jmp .L57117
	test rax, rax
	je .L56d95
	lea rax, [r15 + 6]
	add r13, -2
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, byte ptr [r15 + 5]
	jmp .L56dae
	test rax, rax
	je .L56dd3
	lea rax, [r15 + 6]
	mov qword ptr [rbp - 1328], rax
	lea rax, [r13 - 2]
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 5]
	mov byte ptr [r14 + 8], al
	cmp r13w, 3
	ja .L56f28
	mov eax, 4294967295
	jmp .L56ddd
	cmp r13w, 2
	ja .L56bae
	mov eax, 4294967295
	mov word ptr [r14 + 8], 0
	mov dword ptr [r14 + 12], 0
.L56994:
	mov word ptr [r14 + 16], 0
.L5699b:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	jmp .L570b0
	test rax, rax
	je .L56e00
	lea rax, [r15 + 6]
	mov qword ptr [rbp - 1328], rax
	lea rax, [r13 - 2]
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 5]
	mov byte ptr [r14 + 8], al
	cmp r13w, 5
	ja .L56fe1
	mov eax, 4294967295
	jmp .L56e0a
	test rax, rax
	je .L56e3b
	lea rax, [r15 + 6]
	mov qword ptr [rbp - 1328], rax
	mov rax, r13
	add rax, -2
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 5]
	mov byte ptr [r14 + 8], al
	je .L57135
	lea rax, [r15 + 7]
	mov qword ptr [rbp - 1328], rax
	mov rax, r13
	add rax, -3
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 6]
	mov byte ptr [r14 + 9], al
	je .L57228
	lea rax, [r15 + 8]
	mov qword ptr [rbp - 1328], rax
	lea rax, [r13 - 4]
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 7]
	mov byte ptr [r14 + 10], al
	cmp r13w, 5
	ja .L572af
	mov eax, 4294967295
	jmp .L57141
.L56a7c:
	mov eax, 4294967295
	mov word ptr [r14 + 8], 0
	jmp .L570f0
.L56a8d:
	mov eax, 4294967295
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	xor eax, eax
.L56aa6:
	mov byte ptr [r14 + 8], al
	lea rdx, [r14 + 9]
	add r14, 10
	lea rdi, [rbp - 1328]
	mov esi, 24
	jmp .L56dc6
.L56ac3:
	mov eax, 4294967295
	mov byte ptr [r14 + 8], 0
	jmp .L56c61
.L56ad2:
	lea rax, [r15 + 9]
	mov qword ptr [rbp - 1328], rax
	lea rax, [r13 - 5]
	mov qword ptr [rbp - 1320], rax
	mov eax, dword ptr [r15 + 5]
	mov dword ptr [r14 + 8], eax
	cmp r13w, 8
	ja .L5701e
	mov eax, 4294967295
.L56b00:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [r14 + 12], xmm0
	jmp .L57507
.L56b21:
	lea rax, [r15 + 7]
	add r13, -3
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, word ptr [r15 + 5]
	mov word ptr [r14 + 8], ax
	jmp .L57507
.L56b46:
	lea rax, [r15 + 7]
	add r13, -3
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, word ptr [r15 + 5]
.L56b61:
	mov word ptr [r14 + 8], ax
	lea rsi, [r14 + 12]
	add r14, 10
	jmp .L56d35
.L56b73:
	lea rax, [r15 + 9]
	lea rcx, [r13 - 5]
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], rcx
	mov ecx, dword ptr [r15 + 5]
	mov dword ptr [r14 + 8], ecx
	cmp r13w, 8
	ja .L57045
	mov eax, 4294967295
	mov dword ptr [r14 + 12], 0
	jmp .L57066
.L56bae:
	lea rax, [r15 + 7]
	mov qword ptr [rbp - 1328], rax
	lea rax, [r13 - 3]
	mov qword ptr [rbp - 1320], rax
	movzx eax, word ptr [r15 + 5]
	mov word ptr [r14 + 8], ax
	cmp r13w, 7
	jb .L57087
	mov rcx, r13
	lea rax, [r15 + 11]
	add rcx, -7
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], rcx
	mov ecx, dword ptr [r15 + 7]
	mov dword ptr [r14 + 12], ecx
	je .L5733a
	mov rcx, r13
	add rcx, -8
	mov qword ptr [rbp - 1320], rcx
	movzx eax, byte ptr [rax]
	mov byte ptr [r14 + 16], al
	je .L5740b
	mov rax, r13
	add rax, -9
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 12]
	mov byte ptr [r14 + 17], al
	je .L574b9
	lea rax, [r15 + 14]
	add r13, -10
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, byte ptr [r15 + 13]
	mov byte ptr [r14 + 18], al
	jmp .L57507
.L56c5c:
	mov eax, 4294967295
.L56c61:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	xor eax, eax
	mov byte ptr [r14 + 9], al
	jmp .L57507
.L56c7e:
	mov eax, 4294967295
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	xor eax, eax
.L56c97:
	lea rsi, [r14 + 16]
	lea rdi, [rbp - 1328]
	mov byte ptr [r14 + 8], al
	call decode_packet_value_group
	cmp dword ptr [rbp - 1312], 0
	jne .L56cdc
	mov rax, qword ptr [rbp - 1320]
	cmp rax, 3
	ja .L57172
	mov eax, 4294967295
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
.L56cdc:
	mov dword ptr [r14 + 40], 0
	mov dword ptr [r14 + 44], 0
.L56cec:
	mov dword ptr [r14 + 48], 0
.L56cf4:
	xor eax, eax
.L56cf6:
	mov dword ptr [r14 + 52], eax
	jmp .L57507
.L56cff:
	mov eax, 4294967295
	mov word ptr [r14 + 8], 0
	jmp .L571f6
.L56d10:
	mov eax, 4294967295
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	xor eax, eax
.L56d29:
	mov byte ptr [r14 + 8], al
	lea rsi, [r14 + 12]
	add r14, 9
.L56d35:
	lea rdi, [rbp - 1328]
	mov rdx, r14
	call decode_packet_value_list
	jmp .L57507
.L56d49:
	mov eax, 4294967295
	mov byte ptr [r14 + 8], 0
.L56d53:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	mov word ptr [r14 + 10], 0
	mov byte ptr [r14 + 12], 0
	mov word ptr [r14 + 13], 0
	mov word ptr [r14 + 15], 0
	jmp .L57501
.L56d84:
	mov eax, 4294967295
	mov word ptr [r14 + 8], 0
	jmp .L57117
.L56d95:
	mov eax, 4294967295
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	xor eax, eax
.L56dae:
	mov byte ptr [r14 + 8], al
	lea rdx, [r14 + 9]
	add r14, 10
	lea rdi, [rbp - 1328]
	mov esi, 200
.L56dc6:
	mov rcx, r14
	call decode_packet_string
	jmp .L57507
.L56dd3:
	mov eax, 4294967295
	mov byte ptr [r14 + 8], 0
.L56ddd:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	mov word ptr [r14 + 10], 0
	mov byte ptr [r14 + 12], 0
	jmp .L57507
.L56e00:
	mov eax, 4294967295
	mov byte ptr [r14 + 8], 0
.L56e0a:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	lea rax, [r14 + 16]
	mov dword ptr [r14 + 12], 0
	mov dword ptr [rax], 0
	mov dword ptr [r14 + 20], 0
	jmp .L571de
.L56e3b:
	mov eax, 4294967295
	mov word ptr [r14 + 8], 0
	jmp .L5722d
.L56e4c:
	mov rcx, r13
	lea rax, [r15 + 8]
	add rcx, -4
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], rcx
	movzx ecx, word ptr [r15 + 6]
	mov word ptr [r14 + 10], cx
	je .L57308
	mov rcx, r13
	add rcx, -5
	mov qword ptr [rbp - 1320], rcx
	movzx eax, byte ptr [rax]
	mov byte ptr [r14 + 12], al
	je .L57370
	mov rax, r13
	add rax, -6
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 9]
	mov byte ptr [r14 + 13], al
	je .L57450
	mov rax, r13
	add rax, -7
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 10]
	mov byte ptr [r14 + 14], al
	je .L574e3
	mov rax, r13
	add rax, -8
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 11]
	mov byte ptr [r14 + 15], al
	je .L5757e
	mov rax, r13
	add rax, -9
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 12]
	mov byte ptr [r14 + 16], al
	je .L575a4
	lea rax, [r15 + 14]
	add r13, -10
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, byte ptr [r15 + 13]
	mov byte ptr [r14 + 17], al
	jmp .L57507
.L56f28:
	mov rcx, r13
	lea rax, [r15 + 8]
	add rcx, -4
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], rcx
	movzx ecx, word ptr [r15 + 6]
	mov word ptr [r14 + 10], cx
	je .L57319
	add r13, -5
	mov qword ptr [rbp - 1320], r13
	movzx ecx, byte ptr [rax]
	mov eax, 200
	cmp cl, -56
	cmovb eax, ecx
	mov byte ptr [r14 + 12], al
	test cl, cl
	je .L57507
	add r15, 9
	movzx eax, al
	xor edx, edx
	xor ecx, ecx
	jmp .L56fb2
.L56f83:
	mov esi, 4294967295
	mov qword ptr [rbp - 1312], rsi
	mov qword ptr [rbp - 1304], 0
.L56f9a:
	xor esi, esi
.L56f9c:
	mov rdi, qword ptr [rbp - 144]
	mov dword ptr [rdi + 4*rcx], esi
	inc rcx
	cmp rax, rcx
	je .L57507
.L56fb2:
	test edx, edx
	mov edx, 4294967295
	jne .L56f9a
	cmp r13, 3
	jbe .L56f83
	lea rdi, [r15 + 4]
	add r13, -4
	xor edx, edx
	mov qword ptr [rbp - 1328], rdi
	mov qword ptr [rbp - 1320], r13
	mov esi, dword ptr [r15]
	mov r15, rdi
	jmp .L56f9c
.L56fe1:
	lea rax, [r15 + 10]
	lea rcx, [r13 - 6]
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], rcx
	mov ecx, dword ptr [r15 + 6]
	mov dword ptr [r14 + 12], ecx
	lea rcx, [r14 + 16]
	cmp r13w, 9
	ja .L571a1
	mov eax, 4294967295
	mov dword ptr [rcx], 0
	jmp .L571c4
.L5701e:
	lea rax, [r15 + 13]
	add r13, -9
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	vmovss xmm0, dword ptr [r15 + 9]
	vmovss dword ptr [r14 + 12], xmm0
	jmp .L57507
.L57045:
	lea rcx, [r13 - 9]
	mov qword ptr [rbp - 1320], rcx
	mov eax, dword ptr [rax]
	mov dword ptr [r14 + 12], eax
	cmp r13w, 12
	ja .L57250
	mov eax, 4294967295
.L57066:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [r14 + 16], xmm0
	jmp .L57507
.L57087:
	mov eax, 4294967295
	mov dword ptr [r14 + 12], 0
	mov byte ptr [r14 + 16], 0
.L57099:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	mov byte ptr [r14 + 17], 0
.L570b0:
	xor eax, eax
	mov byte ptr [r14 + 18], al
	jmp .L57507
.L570bb:
	mov eax, 4294967295
	mov word ptr [r14 + 9], 0
.L570c7:
	mov qword ptr [r14 + 12], 0
.L570cf:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	jmp .L5721d
.L570e6:
	mov eax, 4294967295
	mov byte ptr [r14 + 9], 0
.L570f0:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	xor eax, eax
	mov byte ptr [r14 + 10], al
	jmp .L57507
.L5710d:
	mov eax, 4294967295
	mov byte ptr [r14 + 9], 0
.L57117:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	xor eax, eax
	mov word ptr [r14 + 10], ax
	jmp .L57507
.L57135:
	mov eax, 4294967295
	mov word ptr [r14 + 9], 0
.L57141:
	mov word ptr [r14 + 12], 0
	jmp .L57323
.L5714d:
	lea rax, [r15 + 9]
	add r13, -5
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, word ptr [r15 + 7]
	mov word ptr [r14 + 10], ax
	jmp .L57507
.L57172:
	mov rcx, qword ptr [rbp - 1328]
	lea rdx, [rcx + 4]
	mov qword ptr [rbp - 1328], rdx
	lea rdx, [rax - 4]
	mov qword ptr [rbp - 1320], rdx
	test rcx, rcx
	je .L57381
	vmovss xmm0, dword ptr [rcx]
	jmp .L57385
.L571a1:
	lea rdx, [r13 - 10]
	mov qword ptr [rbp - 1320], rdx
	vmovss xmm0, dword ptr [rax]
	vmovss dword ptr [rcx], xmm0
	cmp r13w, 13
	ja .L57344
	mov eax, 4294967295
.L571c4:
	mov dword ptr [r14 + 20], 0
.L571cc:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
.L571de:
	mov dword ptr [r14 + 24], 0
.L571e6:
	xor eax, eax
	mov byte ptr [r14 + 28], al
	jmp .L57507
.L571f1:
	mov eax, 4294967295
.L571f6:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	mov byte ptr [r14 + 10], 0
	mov dword ptr [r14 + 12], 0
.L57215:
	mov dword ptr [r14 + 16], 0
.L5721d:
	xor eax, eax
	mov dword ptr [r14 + 20], eax
	jmp .L57507
.L57228:
	mov eax, 4294967295
.L5722d:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	mov byte ptr [r14 + 10], 0
	mov word ptr [r14 + 12], 0
	jmp .L57507
.L57250:
	lea rax, [r15 + 17]
	add r13, -13
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	vmovss xmm0, dword ptr [r15 + 13]
	vmovss dword ptr [r14 + 16], xmm0
	jmp .L57507
.L57277:
	lea rcx, [r13 - 8]
	mov qword ptr [rbp - 1320], rcx
	mov eax, dword ptr [rax]
	mov dword ptr [r14 + 12], eax
	cmp r13w, 11
	ja .L573e3
	mov eax, 4294967295
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	jmp .L57215
.L572af:
	add r13, -6
	mov qword ptr [rbp - 1320], r13
	movzx edx, word ptr [r15 + 8]
	mov word ptr [r14 + 12], dx
	cmp rdx, 481
	jae .L5a031
	cmp r13d, edx
	jb .L5a057
	add r15, 10
	add r14, 14
	sub r13, rdx
	lea rax, [r15 + rdx]
	mov rdi, r14
	mov rsi, r15
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	call qword ptr [rip + memcpy_ptr]
	jmp .L57507
.L57308:
	mov eax, 4294967295
	mov word ptr [r14 + 12], 0
	jmp .L57455
.L57319:
	mov eax, 4294967295
	mov byte ptr [r14 + 12], 0
.L57323:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	jmp .L57507
.L5733a:
	mov eax, 4294967295
	jmp .L56994
.L57344:
	lea rax, [r13 - 14]
	mov qword ptr [rbp - 1320], rax
	vmovss xmm0, dword ptr [r15 + 14]
	vmovss dword ptr [r14 + 20], xmm0
	cmp r13w, 17
	ja .L57478
	mov eax, 4294967295
	jmp .L571cc
.L57370:
	mov eax, 4294967295
	mov word ptr [r14 + 13], 0
	jmp .L574e8
.L57381:
	vxorps xmm0, xmm0, xmm0
.L57385:
	vmovss dword ptr [r14 + 40], xmm0
	cmp rdx, 3
	ja .L573a0
	mov eax, 4294967295
	mov dword ptr [r14 + 44], 0
	jmp .L573cc
.L573a0:
	lea rdx, [rcx + 8]
	lea rsi, [rax - 8]
	mov qword ptr [rbp - 1328], rdx
	mov qword ptr [rbp - 1320], rsi
	vmovss xmm0, dword ptr [rcx + 4]
	vmovss dword ptr [r14 + 44], xmm0
	cmp rsi, 3
	ja .L57415
	mov eax, 4294967295
.L573cc:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	jmp .L56cec
.L573e3:
	lea rax, [r13 - 12]
	mov qword ptr [rbp - 1320], rax
	mov eax, dword ptr [r15 + 12]
	mov dword ptr [r14 + 16], eax
	cmp r13w, 15
	ja .L574c3
	mov eax, 4294967295
	jmp .L570cf
.L5740b:
	mov eax, 4294967295
	jmp .L57099
.L57415:
	lea rsi, [rax - 12]
	mov qword ptr [rbp - 1320], rsi
	vmovss xmm0, dword ptr [rdx]
	vmovss dword ptr [r14 + 48], xmm0
	cmp rsi, 3
	ja .L57560
	mov eax, 4294967295
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	jmp .L56cf4
.L57450:
	mov eax, 4294967295
.L57455:
	mov word ptr [r14 + 14], 0
.L5745c:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	mov byte ptr [r14 + 16], 0
	jmp .L57501
.L57478:
	mov rax, r13
	add rax, -18
	mov qword ptr [rbp - 1320], rax
	vmovss xmm0, dword ptr [r15 + 18]
	vmovss dword ptr [r14 + 24], xmm0
	je .L57588
	lea rax, [r15 + 23]
	add r13, -19
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, byte ptr [r15 + 22]
	mov byte ptr [r14 + 28], al
	jmp .L57507
.L574b9:
	mov eax, 4294967295
	jmp .L5699b
.L574c3:
	lea rax, [r15 + 20]
	add r13, -16
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	mov eax, dword ptr [r15 + 16]
	mov dword ptr [r14 + 20], eax
	jmp .L57507
.L574e3:
	mov eax, 4294967295
.L574e8:
	mov word ptr [r14 + 15], 0
.L574ef:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
.L57501:
	xor eax, eax
	mov byte ptr [r14 + 17], al
.L57507:
	mov eax, dword ptr [rbp - 1312]
	mov rcx, qword ptr [rbp - 1320]
	test eax, eax
	sete dl
	test rcx, rcx
	setne sil
	and sil, dl
	cmp sil, 1
	je .L57792
	test eax, eax
	jne .L577ad
	add qword ptr [rbp - 144], 816
	lea eax, [r12 + 1]
	inc r12
	mov byte ptr [rip + realtime_own_slot], al
	cmp r12, qword ptr [rbp - 152]
	jne .L56455
	jmp .L577c8
.L57560:
	lea rdx, [rcx + 16]
	add rax, -16
	mov qword ptr [rbp - 1328], rdx
	mov qword ptr [rbp - 1320], rax
	mov eax, dword ptr [rcx + 12]
	jmp .L56cf6
.L5757e:
	mov eax, 4294967295
	jmp .L5745c
.L57588:
	mov eax, 4294967295
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	jmp .L571e6
.L575a4:
	mov eax, 4294967295
	jmp .L574ef
.L575ae:
	lea rax, [rip + clock_sample_table]
	mov word ptr [rax + 2*r12 + 357326], 0
	jmp .L562b6
	cmp dword ptr [rbp - 112], 0
	jne .L57762
	mov rax, qword ptr [rbp - 120]
	cmp rax, 4
	jb .L57949
	mov rcx, qword ptr [rbp - 128]
	lea rsi, [rax - 4]
	lea rdx, [rcx + 4]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	test rcx, rcx
	je .L57db0
	mov edx, dword ptr [rcx]
	jmp .L57db2
	cmp dword ptr [rbp - 112], 0
	je .L577d4
.L5760b:
	mov byte ptr [rip + realtime_peer_record], 0
	mov qword ptr [rip + online_protocol_data_4178a98], 0
	mov word ptr [rip + online_protocol_short_4178aa0], 0
	jmp .L57f9d
	cmp dword ptr [rbp - 112], 0
	je .L57806
.L57635:
	mov byte ptr [rip + realtime_peer_record], 0
.L5763c:
	lea rdx, [rip + online_protocol_data_4178a91]
	lea rcx, [rip + online_protocol_data_4178a92]
	lea rdi, [rbp - 128]
	mov esi, 200
	call decode_packet_string
	jmp .L57f9d
	cmp dword ptr [rbp - 112], 0
	je .L57847
	xor eax, eax
	jmp .L57e3f
	cmp dword ptr [rbp - 112], 0
	je .L5785c
	xor edx, edx
	jmp .L57ecc
	cmp dword ptr [rbp - 112], 0
	jne .L57f9d
	mov rcx, qword ptr [rbp - 120]
	cmp rcx, 15
	ja .L579de
.L57697:
	mov dword ptr [rbp - 112], 4294967295
	jmp .L57f9d
.L576a3:
	cmp dword ptr [rbp - 112], 0
	jne .L57f9d
	mov dword ptr [rbp - 112], 4294967292
	jmp .L57f9d
	cmp dword ptr [rbp - 112], 0
	je .L57871
.L576c3:
	mov word ptr [rip + realtime_peer_record], 0
.L576cc:
	xor eax, eax
	mov qword ptr [rip + online_protocol_data_4178a98], rax
	mov byte ptr [rip + online_protocol_data_4178a92], 0
	jmp .L57f9d
	cmp dword ptr [rbp - 112], 0
	je .L578a3
	xor eax, eax
	mov qword ptr [rip + realtime_peer_record], rax
	jmp .L57f9d
	cmp dword ptr [rbp - 112], 0
	je .L578b8
	xor eax, eax
	jmp .L57f86
	cmp dword ptr [rbp - 112], 0
	je .L578de
.L57714:
	mov byte ptr [rip + realtime_peer_record], 0
	jmp .L57f9d
	cmp dword ptr [rbp - 112], 0
	jne .L57762
	mov rax, qword ptr [rbp - 120]
	cmp rax, 4
	jb .L57949
	mov rcx, qword ptr [rbp - 128]
	lea rsi, [rax - 4]
	lea rdx, [rcx + 4]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	test rcx, rcx
	je .L58682
	mov edx, dword ptr [rcx]
	jmp .L58684
	cmp dword ptr [rbp - 112], 0
	je .L5793b
.L57762:
	xor edx, edx
	jmp .L57952
	cmp dword ptr [rbp - 112], 0
	je .L5795e
.L57773:
	xor eax, eax
	mov byte ptr [rip + realtime_peer_record], al
	jmp .L57f9d
.L57780:
	mov eax, 4294967295
	mov byte ptr [r14], 0
.L57789:
	mov qword ptr [rbp - 1312], rax
	jmp .L577a2
.L57792:
	mov dword ptr [rbp - 1312], 4294967289
.L5779c:
	mov dword ptr [rbp - 1308], ecx
.L577a2:
	mov qword ptr [rbp - 1304], 0
.L577ad:
	lea rax, [rbp - 1312]
	vmovups xmm0, xmmword ptr [rax]
	lea rax, [rbp - 112]
	vmovups xmmword ptr [rax], xmm0
	mov eax, dword ptr [rbp - 112]
	jmp .L57faf
.L577c8:
	movzx eax, byte ptr [rip + realtime_room_mode]
	jmp .L5637f
.L577d4:
	mov rax, qword ptr [rbp - 120]
	test rax, rax
	je .L57a70
	mov rcx, qword ptr [rbp - 128]
	lea rsi, [rax - 1]
	lea rdx, [rcx + 1]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	test rcx, rcx
	je .L57af8
	movzx edx, byte ptr [rcx]
	jmp .L57afa
.L57806:
	mov rcx, qword ptr [rbp - 120]
	test rcx, rcx
	je .L57a7c
	mov rax, qword ptr [rbp - 128]
	dec rcx
	lea rdx, [rax + 1]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rcx
	test rax, rax
	je .L57b43
	movzx eax, byte ptr [rax]
	mov byte ptr [rip + realtime_peer_record], al
	add al, -6
	cmp al, -6
	ja .L5763c
	jmp .L57b4a
.L57847:
	mov r9, qword ptr [rbp - 120]
	cmp r9, 4
	jae .L57995
	xor eax, eax
	jmp .L57e38
.L5785c:
	mov rax, qword ptr [rbp - 120]
	cmp rax, 4
	jae .L579ba
	xor edx, edx
	jmp .L57ec5
.L57871:
	mov rax, qword ptr [rbp - 120]
	test rax, rax
	je .L57a92
	mov rcx, qword ptr [rbp - 128]
	lea rdx, [rcx + 1]
	mov qword ptr [rbp - 128], rdx
	lea rdx, [rax - 1]
	mov qword ptr [rbp - 120], rdx
	test rcx, rcx
	je .L57b63
	movzx esi, byte ptr [rcx]
	jmp .L57b65
.L578a3:
	mov rcx, qword ptr [rbp - 120]
	cmp rcx, 3
	ja .L57a04
	xor eax, eax
	jmp .L57f1e
.L578b8:
	mov rcx, qword ptr [rbp - 120]
	cmp rcx, 3
	ja .L57a28
	mov eax, 4294967295
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], 0
	xor eax, eax
	jmp .L57f86
.L578de:
	mov rax, qword ptr [rbp - 120]
	test rax, rax
	je .L57a9e
	mov rdx, qword ptr [rbp - 128]
	dec rax
	lea rcx, [rdx + 1]
	mov qword ptr [rbp - 128], rcx
	mov qword ptr [rbp - 120], rax
	test rdx, rdx
	je .L57714
	movzx r14d, byte ptr [rdx]
	mov byte ptr [rip + realtime_peer_record], r14b
	cmp r14, 17
	jb .L57bde
	mov edx, 4294967290
	lea rsi, [rip + aPoseCount]
	mov r13d, 4294967290
	mov qword ptr [rbp - 112], rdx
	mov qword ptr [rbp - 104], rsi
	jmp .L57bea
.L5793b:
	mov rax, qword ptr [rbp - 120]
	cmp rax, 4
	jae .L57a4c
.L57949:
	xor edx, edx
.L5794b:
	mov dword ptr [rbp - 112], 4294967295
.L57952:
	mov qword ptr [rip + realtime_peer_record], rdx
	jmp .L57e46
.L5795e:
	mov rax, qword ptr [rbp - 120]
	test rax, rax
	je .L57ab1
	mov rcx, qword ptr [rbp - 128]
	dec rax
	lea rdx, [rcx + 1]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rax
	test rcx, rcx
	je .L57773
	movzx eax, byte ptr [rcx]
	mov byte ptr [rip + realtime_peer_record], al
	jmp .L57f9d
.L57995:
	mov r8, qword ptr [rbp - 128]
	lea rcx, [r9 - 4]
	lea rax, [r8 + 4]
	mov qword ptr [rbp - 128], rax
	mov qword ptr [rbp - 120], rcx
	test r8, r8
	je .L57e30
	mov eax, dword ptr [r8]
	jmp .L57e32
.L579ba:
	mov rcx, qword ptr [rbp - 128]
	lea rsi, [rax - 4]
	lea rdx, [rcx + 4]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	test rcx, rcx
	je .L57ebd
	mov edx, dword ptr [rcx]
	jmp .L57ebf
.L579de:
	mov rax, qword ptr [rbp - 128]
	add rcx, -16
	mov qword ptr [rbp - 120], rcx
	test rax, rax
	je .L57f9d
	vmovups xmm0, xmmword ptr [rax]
	vmovups xmmword ptr [rip + realtime_peer_record], xmm0
	jmp .L57f9d
.L57a04:
	mov rdx, qword ptr [rbp - 128]
	lea rsi, [rcx - 4]
	lea rax, [rdx + 4]
	mov qword ptr [rbp - 128], rax
	mov qword ptr [rbp - 120], rsi
	test rdx, rdx
	je .L57f16
	mov eax, dword ptr [rdx]
	jmp .L57f18
.L57a28:
	mov rdx, qword ptr [rbp - 128]
	lea rsi, [rcx - 4]
	lea rax, [rdx + 4]
	mov qword ptr [rbp - 128], rax
	mov qword ptr [rbp - 120], rsi
	test rdx, rdx
	je .L57f51
	mov eax, dword ptr [rdx]
	jmp .L57f53
.L57a4c:
	mov rcx, qword ptr [rbp - 128]
	lea rsi, [rax - 4]
	lea rdx, [rcx + 4]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	test rcx, rcx
	je .L587aa
	mov edx, dword ptr [rcx]
	jmp .L587ac
.L57a70:
	mov dword ptr [rbp - 112], 4294967295
	jmp .L5760b
.L57a7c:
	mov eax, 4294967295
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], 0
	jmp .L57635
.L57a92:
	mov dword ptr [rbp - 112], 4294967295
	jmp .L576c3
.L57a9e:
	mov dword ptr [rbp - 112], 4294967295
	mov byte ptr [rip + realtime_peer_record], 0
	jmp .L57f9d
.L57ab1:
	xor eax, eax
	mov dword ptr [rbp - 112], 4294967295
	mov byte ptr [rip + realtime_peer_record], al
	jmp .L57f9d
.L57ac5:
	lea rdx, [rax - 34]
	mov qword ptr [rbp - 120], rdx
	movzx esi, word ptr [rcx + 32]
	mov word ptr [rip + online_protocol_int_4178aca], si
	cmp rdx, 2
	jae .L58eb2
	mov dword ptr [rbp - 112], 4294967295
	mov dword ptr [rip + online_protocol_data_4178acc], 0
	jmp .L57f9d
.L57af8:
	xor edx, edx
.L57afa:
	mov byte ptr [rip + realtime_peer_record], dl
	cmp rax, 5
	jae .L57b0a
	xor edx, edx
	jmp .L57b27
.L57b0a:
	lea rdx, [rcx + 5]
	lea rsi, [rax - 5]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	mov edx, dword ptr [rcx + 1]
	cmp rsi, 4
	jae .L58e23
.L57b27:
	mov qword ptr [rip + online_protocol_data_4178a98], rdx
.L57b2e:
	mov dword ptr [rbp - 112], 4294967295
	mov word ptr [rip + online_protocol_short_4178aa0], 0
	jmp .L57f9d
.L57b43:
	mov byte ptr [rip + realtime_peer_record], 0
.L57b4a:
	mov eax, 4294967290
	lea rcx, [rip + aRefuseReason]
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], rcx
	jmp .L5763c
.L57b63:
	xor esi, esi
.L57b65:
	mov byte ptr [rip + realtime_peer_record], sil
	test rdx, rdx
	je .L57b9e
	lea rdx, [rcx + 2]
	lea rdi, [rax - 2]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rdi
	movzx esi, byte ptr [rcx + 1]
	mov byte ptr [rip + online_protocol_data_4178a91], sil
	cmp rdi, 3
	ja .L57bb5
	mov dword ptr [rbp - 112], 4294967295
	jmp .L576cc
.L57b9e:
	mov byte ptr [rip + online_protocol_data_4178a91], 0
	mov qword ptr [rip + online_protocol_data_4178a98], 0
	jmp .L58f67
.L57bb5:
	lea rdx, [rcx + 6]
	lea rsi, [rax - 6]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	mov edx, dword ptr [rcx + 2]
	cmp rsi, 3
	ja .L58f05
	mov qword ptr [rip + online_protocol_data_4178a98], rdx
	jmp .L58f67
.L57bde:
	xor r13d, r13d
	test r14, r14
	je .L57f9d
.L57bea:
	xor r15d, r15d
	lea r12, [rip + online_protocol_short_4178aa0]
.L57bf4:
	test r13d, r13d
	jne .L57f9d
	test rax, rax
	je .L57c1c
	lea rdx, [rcx + 1]
	lea rdi, [rax - 1]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rdi
	test rcx, rcx
	je .L57c3f
	movzx esi, byte ptr [rcx]
	jmp .L57c41
.L57c1c:
	mov eax, 4294967295
	mov byte ptr [r12 - 8], 0
	mov qword ptr [r12], 0
	xor edi, edi
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], 0
	jmp .L57c81
.L57c3f:
	xor esi, esi
.L57c41:
	mov byte ptr [r12 - 8], sil
	cmp rax, 5
	jae .L57c50
	xor esi, esi
	jmp .L57c69
.L57c50:
	lea rdx, [rcx + 5]
	lea rdi, [rax - 5]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rdi
	mov esi, dword ptr [rcx + 1]
	cmp rdi, 3
	ja .L57cb8
.L57c69:
	mov eax, 4294967295
	mov qword ptr [r12], rsi
.L57c72:
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], 0
	mov rcx, rdx
.L57c81:
	mov word ptr [r12 - 4], 0
	mov word ptr [r12 - 6], r15w
	mov r13d, 4294967295
	xor edx, edx
	mov rsi, rcx
	mov rax, rdi
.L57c9d:
	movzx ecx, dx
	add r12, 16
	add r15d, ecx
	dec r14
	mov rcx, rsi
	jne .L57bf4
	jmp .L57f9d
.L57cb8:
	lea rdx, [rcx + 9]
	lea rdi, [rax - 9]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rdi
	mov r8d, dword ptr [rcx + 5]
	shl r8, 32
	or r8, rsi
	mov qword ptr [r12], r8
	cmp rdi, 1
	ja .L57ce4
	mov eax, 4294967295
	jmp .L57c72
.L57ce4:
	lea rsi, [rcx + 11]
	add rax, -11
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], rax
	movzx edx, word ptr [rcx + 9]
	mov word ptr [r12 - 4], dx
	mov word ptr [r12 - 6], r15w
	cmp edx, 961
	jb .L57d2b
	mov ecx, 4294967290
	lea rdi, [rip + aPoseSize]
	mov r13d, 4294967290
	mov qword ptr [rbp - 112], rcx
	mov qword ptr [rbp - 104], rdi
	jmp .L57c9d
.L57d2b:
	lea ecx, [r15 + rdx]
	xor r13d, r13d
	cmp ecx, 1172
	ja .L57c9d
	mov rcx, rax
	sub rcx, rdx
	jae .L57d62
	mov ecx, 4294967295
	mov r13d, 4294967295
	mov qword ptr [rbp - 112], rcx
	mov qword ptr [rbp - 104], 0
	jmp .L57c9d
.L57d62:
	mov r8, rcx
	mov eax, r15d
	lea rcx, [rip + clock_sample_table]
	lea rdi, [rax + rcx + 364136]
	lea rcx, [rsi + rdx]
	mov qword ptr [rbp - 144], r8
	mov qword ptr [rbp - 128], rcx
	mov qword ptr [rbp - 152], rcx
	mov qword ptr [rbp - 120], r8
	call qword ptr [rip + memcpy_ptr]
	movzx edx, word ptr [r12 - 4]
	mov rsi, qword ptr [rbp - 152]
	mov rax, qword ptr [rbp - 144]
	jmp .L57c9d
.L57db0:
	xor edx, edx
.L57db2:
	cmp rsi, 3
	jbe .L5794b
	lea rsi, [rcx + 8]
	lea rdi, [rax - 8]
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], rdi
	mov rdi, rax
	mov esi, dword ptr [rcx + 4]
	shl rsi, 32
	or rsi, rdx
	add rdi, -8
	mov qword ptr [rip + realtime_peer_record], rsi
	je .L58821
	add rax, -9
	mov qword ptr [rbp - 120], rax
	movzx edx, byte ptr [rcx + 8]
	mov byte ptr [rip + online_protocol_data_4178a98], dl
	mov qword ptr [rbp - 280], rdx
	cmp rdx, 32
	jb .L58fe7
	mov edx, 4294967290
	lea rsi, [rip + aStreetCount]
	mov dword ptr [rbp - 132], 4294967290
	mov qword ptr [rbp - 112], rdx
	mov qword ptr [rbp - 104], rsi
	jmp .L58fff
.L57e30:
	xor eax, eax
.L57e32:
	cmp rcx, 3
	ja .L57e52
.L57e38:
	mov dword ptr [rbp - 112], 4294967295
.L57e3f:
	mov qword ptr [rip + realtime_peer_record], rax
.L57e46:
	mov byte ptr [rip + online_protocol_data_4178a98], 0
	jmp .L57f9d
.L57e52:
	lea rcx, [r8 + 8]
	lea rdx, [r9 - 8]
	mov qword ptr [rbp - 128], rcx
	mov qword ptr [rbp - 120], rdx
	mov rdx, r9
	mov ecx, dword ptr [r8 + 4]
	shl rcx, 32
	or rcx, rax
	add rdx, -8
	mov qword ptr [rip + realtime_peer_record], rcx
	je .L58821
	add r9, -9
	mov qword ptr [rbp - 120], r9
	movzx eax, byte ptr [r8 + 8]
	mov byte ptr [rip + online_protocol_data_4178a98], al
	cmp rax, 65
	jb .L5977f
	mov ecx, 4294967290
	lea rdx, [rip + aCrowdCount]
	mov r14d, 4294967290
	mov qword ptr [rbp - 112], rcx
	mov qword ptr [rbp - 104], rdx
	jmp .L5978b
.L57ebd:
	xor edx, edx
.L57ebf:
	cmp rsi, 3
	ja .L57ee1
.L57ec5:
	mov dword ptr [rbp - 112], 4294967295
.L57ecc:
	mov qword ptr [rip + realtime_peer_record], rdx
.L57ed3:
	xor eax, eax
	mov qword ptr [rip + online_protocol_data_4178a98], rax
	jmp .L57f9d
.L57ee1:
	lea rsi, [rcx + 8]
	lea rdi, [rax - 8]
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], rdi
	mov r8d, dword ptr [rcx + 4]
	shl r8, 32
	or r8, rdx
	mov qword ptr [rip + realtime_peer_record], r8
	cmp rdi, 3
	ja .L58e8b
	mov dword ptr [rbp - 112], 4294967295
	jmp .L57ed3
.L57f16:
	xor eax, eax
.L57f18:
	cmp rsi, 3
	ja .L57f2e
.L57f1e:
	mov dword ptr [rbp - 112], 4294967295
	mov qword ptr [rip + realtime_peer_record], rax
	jmp .L57f9d
.L57f2e:
	lea rsi, [rdx + 8]
	add rcx, -8
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], rcx
	mov ecx, dword ptr [rdx + 4]
	shl rcx, 32
	or rax, rcx
	mov qword ptr [rip + realtime_peer_record], rax
	jmp .L57f9d
.L57f51:
	xor eax, eax
.L57f53:
	cmp rsi, 3
	ja .L57f6c
	mov ecx, 4294967295
	mov qword ptr [rbp - 112], rcx
	mov qword ptr [rbp - 104], 0
	jmp .L57f86
.L57f6c:
	lea rsi, [rdx + 8]
	add rcx, -8
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], rcx
	mov ecx, dword ptr [rdx + 4]
	shl rcx, 32
	or rax, rcx
.L57f86:
	lea rsi, [rip + online_protocol_data_4178a98]
	lea rdi, [rbp - 128]
	mov qword ptr [rip + realtime_peer_record], rax
	call decode_entity_state
.L57f9d:
	mov eax, dword ptr [rbp - 112]
	test eax, eax
	jne .L57faf
	cmp qword ptr [rbp - 120], 0
	jne .L562b6
.L57faf:
	test eax, eax
	jne .L562b6
	mov eax, dword ptr [rip + realtime_leave_state]
	movzx ecx, byte ptr [rip + realtime_room_mode]
	test eax, eax
	sete dl
	cmp cl, 2
	sete sil
	and sil, dl
	cmp sil, 1
	jne .L5800b
	mov qword ptr [rip + realtime_last_packet_at], rbx
	vmovups xmm0, xmmword ptr [rip + realtime_peer_record]
	vmovups xmmword ptr [rip + online_protocol_block_411fe9d], xmm0
	mov byte ptr [rip + online_protocol_byte_411fdd3], 1
	mov qword ptr [rip + long_411feb0], rbx
	vzeroupper
	call send_realtime_join_packet
	jmp .L562bd
.L5800b:
	test eax, eax
	sete dl
	cmp cl, 4
	sete sil
	and sil, dl
	cmp sil, 1
	jne .L58120
	mov dword ptr [rip + realtime_leave_state], 2
	lea rdx, [rip + online_protocol_block_411fdd4]
	movzx eax, byte ptr [rip + realtime_peer_record]
	mov byte ptr [rip + online_protocol_byte_411fdd1], al
	movzx ecx, byte ptr [rip + online_protocol_data_4178a91]
	mov byte ptr [rip + online_protocol_byte_411fdd2], cl
	vmovups ymm0, ymmword ptr [rip + online_protocol_data_4178a92]
	vmovups ymmword ptr [rip + online_protocol_block_411fdd4], ymm0
	vmovups ymm0, ymmword ptr [rip + online_protocol_data_4178ab2]
	vmovups ymmword ptr [rip + online_protocol_block_411fdf4], ymm0
	vmovups ymm0, ymmword ptr [rip + online_protocol_data_4178ad2]
	vmovups ymmword ptr [rip + online_protocol_block_411fe14], ymm0
	vmovups ymm0, ymmword ptr [rip + online_protocol_block_4178af2]
	vmovups ymmword ptr [rip + online_protocol_block_411fe34], ymm0
	vmovups ymm0, ymmword ptr [rip + online_protocol_block_4178b12]
	vmovups ymmword ptr [rip + online_protocol_block_411fe54], ymm0
	vmovups ymm0, ymmword ptr [rip + realtime_packet_names]
	vmovups ymmword ptr [rip + realtime_peer_names], ymm0
	vmovdqu ymm0, ymmword ptr [rip + online_protocol_data_4178b3b]
	vmovdqu ymmword ptr [rip + online_protocol_data_411fe7d], ymm0
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rbp - 1328], ymm0
	vmovdqu ymmword ptr [rbp - 1280], ymm0
	vmovdqu ymmword ptr [rbp - 1296], ymm0
	mov dword ptr [rbp - 1328], 2
	mov byte ptr [rbp - 1322], al
	mov rax, qword ptr [rip + realtime_receive_reply]
	mov byte ptr [rbp - 1321], cl
	mov qword ptr [rbp - 1320], rdx
	test rax, rax
	je .L562bd
	mov rdi, qword ptr [rip + realtime_send_context]
	lea rsi, [rbp - 1328]
.L58116:
	vzeroupper
	call rax
	jmp .L562bd
.L58120:
	cmp cl, 3
	jne .L58141
	cmp eax, 1
	je .L5815e
	test eax, eax
	jne .L562bd
	mov r15d, dword ptr [rip + online_protocol_int_41770f0]
	mov rax, rbx
	jmp .L583fb
.L58141:
	cmp eax, 1
	jne .L562bd
	mov eax, dword ptr [rip + online_protocol_int_41770f0]
	cmp eax, dword ptr [rip + realtime_acknowledged_tick]
	jne .L562bd
	jmp .L58175
.L5815e:
	mov r15d, dword ptr [rip + online_protocol_int_41770f0]
	mov rax, rbx
	cmp r15d, dword ptr [rip + realtime_acknowledged_tick]
	jne .L583fb
.L58175:
	inc qword ptr [rip + realtime_packets_base_count]
	lea r15, [rip + clock_sample_table]
	movzx eax, word ptr [rip + online_protocol_data_41770f6]
	mov ecx, dword ptr [rip + realtime_room_number]
	mov qword ptr [rbp - 144], rax
	movzx eax, al
	mov dword ptr [rbp - 152], ecx
	lea rax, [rax + 4*rax]
	cmp byte ptr [r15 + 4*rax + 2554], 0
	je .L58834
	mov rcx, qword ptr [rbp - 144]
	lea rdx, [r15 + 4*rax + 2552]
	cmp word ptr [rdx], cx
	jne .L58834
	mov byte ptr [rdx + 2], 0
	inc qword ptr [rip + online_protocol_long_4173ba8]
	xor esi, esi
	movzx r9d, byte ptr [rip + reliable_queue_head]
	test r9b, r9b
	je .L5882d
	vpbroadcastd xmm0, dword ptr [rip + int_aedf08]
	vpbroadcastd ymm1, dword ptr [rip + int_aedf08]
	lea rdi, [r15 + 4*rax + 2604]
	xor r8d, r8d
	jmp .L5826b
.L58208:
	movzx eax, word ptr [r15 + 2*r8 + 7674]
	movsxd rcx, esi
	lea esi, [rcx + 1]
	mov word ptr [r15 + 2*rcx + 7674], ax
	movzx eax, byte ptr [r8 + r15 + 7770]
	mov byte ptr [rcx + r15 + 7770], al
	mov rax, qword ptr [r15 + 8*r8 + 7800]
	mov qword ptr [r15 + 8*rcx + 7800], rax
	movzx eax, word ptr [r15 + 2*r8 + 7722]
	mov word ptr [r15 + 2*rcx + 7722], ax
	movzx r9d, byte ptr [rip + reliable_queue_head]
.L5825b:
	inc r8
	movzx eax, r9b
	cmp r8, rax
	jae .L5882d
.L5826b:
	movzx r10d, byte ptr [rdx + 3]
	test r10, r10
	je .L58208
	movzx r11d, word ptr [r15 + 2*r8 + 7722]
	cmp r10b, 4
	jae .L5828f
	xor r14d, r14d
	xor r12d, r12d
	jmp .L583b2
.L5828f:
	cmp r10b, 32
	jae .L582a0
	xor r14d, r14d
	xor r12d, r12d
	jmp .L5835d
.L582a0:
	vmovd xmm2, r11d
	mov eax, r10d
	mov r14d, r10d
	vxorps xmm3, xmm3, xmm3
	xor r12d, r12d
	vxorps xmm4, xmm4, xmm4
	vxorps xmm5, xmm5, xmm5
	vxorps xmm6, xmm6, xmm6
	shr eax, 5
	and r14d, -32
	shl eax, 6
	vpbroadcastw xmm2, xmm2
.L582cd:
	vpcmpeqw xmm7, xmm2, xmmword ptr [rdi + r12 - 48]
	vpmovzxwd ymm7, xmm7
	vpand ymm7, ymm7, ymm1
	vorps ymm3, ymm3, ymm7
	vpcmpeqw xmm7, xmm2, xmmword ptr [rdi + r12 - 32]
	vpmovzxwd ymm7, xmm7
	vpand ymm7, ymm7, ymm1
	vorps ymm4, ymm4, ymm7
	vpcmpeqw xmm7, xmm2, xmmword ptr [rdi + r12 - 16]
	vpmovzxwd ymm7, xmm7
	vpand ymm7, ymm7, ymm1
	vorps ymm5, ymm5, ymm7
	vpcmpeqw xmm7, xmm2, xmmword ptr [rdi + r12]
	add r12, 64
	vpmovzxwd ymm7, xmm7
	vpand ymm7, ymm7, ymm1
	vorps ymm6, ymm6, ymm7
	cmp rax, r12
	jne .L582cd
	vorps ymm2, ymm4, ymm3
	vorps ymm2, ymm5, ymm2
	vorps ymm2, ymm6, ymm2
	vextractf128 xmm3, ymm2, 1
	vorps xmm2, xmm2, xmm3
	vshufps xmm3, xmm2, xmm2, 238
	vorps xmm2, xmm2, xmm3
	vshufps xmm3, xmm2, xmm2, 85
	vorps xmm2, xmm2, xmm3
	vmovd r12d, xmm2
	cmp r14d, r10d
	je .L583c8
	test r10b, 28
	je .L583b2
.L5835d:
	vmovd xmm3, r11d
	vmovd xmm2, r12d
	mov rax, r14
	mov r14d, r10d
	and r14d, -4
	vpbroadcastw xmm3, xmm3
.L58376:
	vmovq xmm4, qword ptr [rdx + 2*rax + 4]
	add rax, 4
	vpcmpeqw xmm4, xmm4, xmm3
	vpmovzxwd xmm4, xmm4
	vpand xmm4, xmm4, xmm0
	vpor xmm2, xmm2, xmm4
	cmp r14, rax
	jne .L58376
	vpshufd xmm3, xmm2, 238
	vpor xmm2, xmm2, xmm3
	vpshufd xmm3, xmm2, 85
	vpor xmm2, xmm2, xmm3
	vmovd r12d, xmm2
	cmp r14d, r10d
	je .L583c8
.L583b2:
	xor eax, eax
	cmp word ptr [rdx + 2*r14 + 4], r11w
	sete al
	inc r14
	or r12d, eax
	cmp r10, r14
	jne .L583b2
.L583c8:
	test r12d, r12d
	je .L58208
	movzx ecx, word ptr [rip + reliable_queue_free_count]
	movzx eax, word ptr [r15 + 2*r8 + 7674]
	lea r10d, [rcx + 1]
	mov word ptr [rip + reliable_queue_free_count], r10w
	mov word ptr [r15 + 2*rcx + 8564], ax
	jmp .L5825b
.L583fb:
	mov r14, qword ptr [rip + memset_ptr]
	lea rdi, [rip + realtime_acknowledged_tick]
	mov edx, 341192
	xor esi, esi
	mov qword ptr [rip + realtime_last_packet_at], rax
	vzeroupper
	call r14
	vmovaps ymm0, ymmword ptr [rip + block_aea840]
	vmovaps ymm3, ymmword ptr [rip + block_aeb420]
	mov dword ptr [rip + realtime_acknowledged_tick], r15d
	mov dword ptr [rip + realtime_acknowledge_base], 4294967295
	vmovaps ymm4, ymmword ptr [rip + block_aebe00]
	vmovaps xmm1, xmmword ptr [rip + block_ab8b70]
	vmovaps xmm2, xmmword ptr [rip + block_ab9590]
	lea rdi, [rip + online_protocol_data_411fed0]
	mov edx, 2048
	mov esi, 255
	vmovups ymmword ptr [rip + block_4121ea4], ymm0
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
	vmovaps ymm4, ymmword ptr [rip + block_aec860]
	vmovups ymmword ptr [rip + block_4122044], ymm3
	vmovaps ymm3, ymmword ptr [rip + block_ae8dc0]
	vmovups ymmword ptr [rip + block_4122064], ymm4
	vmovups ymmword ptr [rip + block_4122084], ymm3
	vmovups xmmword ptr [rip + block_41220a4], xmm1
	vmovaps xmm1, xmmword ptr [rip + block_ab7080]
	vmovups xmmword ptr [rip + block_41220b4], xmm2
	vmovups xmmword ptr [rip + block_41220c4], xmm1
	mov word ptr [rip + reliable_queue_free_count], 280
	vzeroupper
	call r14
	mov dword ptr [rip + realtime_leave_state], 1
	mov dword ptr [rip + is_realtime_room_locked], 0
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rip + online_protocol_short_4178aa0]
	movzx eax, byte ptr [rip + realtime_peer_record]
	vmovups ymmword ptr [rbp - 1328], ymm0
	vmovups ymmword ptr [rbp - 1280], ymm0
	vmovups ymmword ptr [rbp - 1296], ymm0
	mov dword ptr [rbp - 1328], 1
	mov byte ptr [rip + online_protocol_byte_411fdd0], al
	mov byte ptr [rbp - 1324], al
	movzx eax, byte ptr [rip + online_protocol_data_4178a92]
	mov byte ptr [rbp - 1323], al
	mov rax, qword ptr [rip + realtime_receive_reply]
	mov qword ptr [rbp - 1304], rcx
	test rax, rax
	je .L58605
	mov rdi, qword ptr [rip + realtime_send_context]
	lea rsi, [rbp - 1328]
	vzeroupper
	call rax
.L58605:
	lea rdi, [rip + keepalive_packet_buffer]
	mov edx, 13464
	xor esi, esi
	mov qword ptr [rip + long_411feb8], rbx
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov byte ptr [rip + data_4173c64], 7
	mov qword ptr [rip + realtime_join_name], rbx
	call build_keepalive_packet
	lea rdi, [rip + realtime_send_buffer]
	lea rdx, [rbp - 128]
	mov esi, 1172
	call build_realtime_packet
	test eax, eax
	js .L58676
	mov rcx, qword ptr [rip + realtime_send_function]
	test rcx, rcx
	je .L562bd
	mov rdi, qword ptr [rip + realtime_send_context]
	lea rsi, [rip + realtime_send_buffer]
	mov edx, eax
	call rcx
	jmp .L562bd
.L58676:
	inc qword ptr [rip + realtime_change_count]
	jmp .L562bd
.L58682:
	xor edx, edx
.L58684:
	cmp rsi, 3
	jbe .L5794b
	lea rsi, [rcx + 8]
	lea rdi, [rax - 8]
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], rdi
	mov rdi, rax
	mov esi, dword ptr [rcx + 4]
	shl rsi, 32
	or rsi, rdx
	add rdi, -8
	mov qword ptr [rip + realtime_peer_record], rsi
	je .L58821
	lea rdx, [rcx + 9]
	add rax, -9
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rax
	movzx eax, byte ptr [rcx + 8]
	mov byte ptr [rip + online_protocol_data_4178a98], al
	test al, al
	je .L57f9d
	lea r15, [rip + online_protocol_short_4178aa0]
	xor r12d, r12d
	lea r13, [rbp - 1328]
	lea r14, [rbp - 128]
	jmp .L58740
.L586f5:
	mov eax, 4294967295
	mov byte ptr [rcx], 0
.L586fd:
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], 0
	xor eax, eax
.L5870b:
	cmp r12, 20
	mov rsi, r13
	mov rdi, r14
	cmovb rsi, r15
	mov word ptr [rsi + 2], ax
	add rsi, 8
	call decode_entity_state
	movzx eax, byte ptr [rip + online_protocol_data_4178a98]
	inc r12
	add r15, 160
	cmp r12, rax
	jae .L57f9d
.L58740:
	cmp dword ptr [rbp - 112], 0
	jne .L57f9d
	mov rax, qword ptr [rbp - 120]
	cmp r12, 20
	mov rcx, r13
	cmovb rcx, r15
	test rax, rax
	je .L586f5
	mov rdx, qword ptr [rbp - 128]
	lea rdi, [rax - 1]
	lea rsi, [rdx + 1]
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], rdi
	test rdx, rdx
	je .L5877c
	movzx esi, byte ptr [rdx]
	jmp .L5877e
.L5877c:
	xor esi, esi
.L5877e:
	mov byte ptr [rcx], sil
	cmp rax, 2
	ja .L58791
	mov eax, 4294967295
	jmp .L586fd
.L58791:
	lea rcx, [rdx + 3]
	add rax, -3
	mov qword ptr [rbp - 128], rcx
	mov qword ptr [rbp - 120], rax
	movzx eax, word ptr [rdx + 1]
	jmp .L5870b
.L587aa:
	xor edx, edx
.L587ac:
	cmp rsi, 3
	jbe .L5794b
	lea rsi, [rcx + 8]
	lea rdi, [rax - 8]
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], rdi
	mov rdi, rax
	mov esi, dword ptr [rcx + 4]
	shl rsi, 32
	or rsi, rdx
	add rdi, -8
	mov qword ptr [rip + realtime_peer_record], rsi
	je .L58821
	lea rdx, [rcx + 9]
	add rax, -9
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rax
	movzx ecx, byte ptr [rcx + 8]
	mov byte ptr [rip + online_protocol_data_4178a98], cl
	cmp cl, 13
	jb .L59985
	mov eax, 4294967290
	mov qword ptr [rbp - 112], rax
	lea rax, [rip + aAmbientCount]
	mov qword ptr [rbp - 104], rax
	mov eax, 4294967290
	jmp .L5998f
.L58821:
	mov dword ptr [rbp - 112], 4294967295
	jmp .L57e46
.L5882d:
	mov byte ptr [rip + reliable_queue_head], sil
.L58834:
	vpbroadcastd xmm0, dword ptr [rip + int_aedf08]
	vpbroadcastd ymm1, dword ptr [rip + int_aedf08]
	mov rax, qword ptr [rbp - 144]
	xor esi, esi
	lea edx, [rax - 1]
	jmp .L58868
.L58854:
	mov byte ptr [rip + reliable_queue_head], r8b
.L5885b:
	inc esi
	dec dl
	cmp esi, 32
	je .L58ab6
.L58868:
	mov eax, dword ptr [rbp - 152]
	bt eax, esi
	jae .L5885b
	mov eax, esi
	not eax
	add eax, dword ptr [rbp - 144]
	movzx ecx, al
	lea rcx, [rcx + 4*rcx]
	cmp byte ptr [r15 + 4*rcx + 2554], 0
	je .L5885b
	lea rdi, [r15 + 4*rcx + 2552]
	cmp word ptr [rdi], ax
	jne .L5885b
	mov byte ptr [rdi + 2], 0
	inc qword ptr [rip + online_protocol_long_4173ba8]
	xor r8d, r8d
	movzx r11d, byte ptr [rip + reliable_queue_head]
	test r11b, r11b
	je .L58854
	movzx eax, dl
	xor r10d, r10d
	lea rax, [rax + 4*rax]
	lea r9, [r15 + 4*rax + 2556]
	jmp .L5892f
.L588cb:
	movzx eax, word ptr [r15 + 2*r10 + 7674]
	movsxd rcx, r8d
	lea r8d, [rcx + 1]
	mov word ptr [r15 + 2*rcx + 7674], ax
	movzx eax, byte ptr [r10 + r15 + 7770]
	mov byte ptr [rcx + r15 + 7770], al
	mov rax, qword ptr [r15 + 8*r10 + 7800]
	mov qword ptr [r15 + 8*rcx + 7800], rax
	movzx eax, word ptr [r15 + 2*r10 + 7722]
	mov word ptr [r15 + 2*rcx + 7722], ax
	movzx r11d, byte ptr [rip + reliable_queue_head]
.L5891f:
	inc r10
	movzx eax, r11b
	cmp r10, rax
	jae .L58854
.L5892f:
	movzx r14d, byte ptr [rdi + 3]
	test r14, r14
	je .L588cb
	movzx r12d, word ptr [r15 + 2*r10 + 7722]
	cmp r14b, 4
	jae .L58952
	xor r13d, r13d
	xor eax, eax
	jmp .L58a70
.L58952:
	cmp r14b, 32
	jae .L58962
	xor r13d, r13d
	xor eax, eax
	jmp .L58a1d
.L58962:
	vmovd xmm2, r12d
	mov eax, r14d
	mov r13d, r14d
	vxorps xmm3, xmm3, xmm3
	xor ecx, ecx
	vxorps xmm4, xmm4, xmm4
	vxorps xmm5, xmm5, xmm5
	vxorps xmm6, xmm6, xmm6
	shr eax, 5
	and r13d, -32
	shl eax, 6
	vpbroadcastw xmm2, xmm2
.L5898e:
	vpcmpeqw xmm7, xmm2, xmmword ptr [r9 + rcx]
	vpmovzxwd ymm7, xmm7
	vpand ymm7, ymm7, ymm1
	vorps ymm3, ymm3, ymm7
	vpcmpeqw xmm7, xmm2, xmmword ptr [r9 + rcx + 16]
	vpmovzxwd ymm7, xmm7
	vpand ymm7, ymm7, ymm1
	vorps ymm4, ymm4, ymm7
	vpcmpeqw xmm7, xmm2, xmmword ptr [r9 + rcx + 32]
	vpmovzxwd ymm7, xmm7
	vpand ymm7, ymm7, ymm1
	vorps ymm5, ymm5, ymm7
	vpcmpeqw xmm7, xmm2, xmmword ptr [r9 + rcx + 48]
	add rcx, 64
	vpmovzxwd ymm7, xmm7
	vpand ymm7, ymm7, ymm1
	vorps ymm6, ymm6, ymm7
	cmp rax, rcx
	jne .L5898e
	vorps ymm2, ymm4, ymm3
	vorps ymm2, ymm5, ymm2
	vorps ymm2, ymm6, ymm2
	vextractf128 xmm3, ymm2, 1
	vorps xmm2, xmm2, xmm3
	vshufps xmm3, xmm2, xmm2, 238
	vorps xmm2, xmm2, xmm3
	vshufps xmm3, xmm2, xmm2, 85
	vorps xmm2, xmm2, xmm3
	vmovd eax, xmm2
	cmp r13d, r14d
	je .L58a84
	test r14b, 28
	je .L58a70
.L58a1d:
	vmovd xmm3, r12d
	vmovd xmm2, eax
	mov rcx, r13
	mov r13d, r14d
	and r13d, -4
	vpbroadcastw xmm3, xmm3
.L58a35:
	vmovq xmm4, qword ptr [r9 + 2*rcx]
	add rcx, 4
	vpcmpeqw xmm4, xmm4, xmm3
	vpmovzxwd xmm4, xmm4
	vpand xmm4, xmm4, xmm0
	vpor xmm2, xmm2, xmm4
	cmp r13, rcx
	jne .L58a35
	vpshufd xmm3, xmm2, 238
	vpor xmm2, xmm2, xmm3
	vpshufd xmm3, xmm2, 85
	vpor xmm2, xmm2, xmm3
	vmovd eax, xmm2
	cmp r13d, r14d
	je .L58a84
.L58a70:
	xor ecx, ecx
	cmp word ptr [r9 + 2*r13], r12w
	sete cl
	inc r13
	or eax, ecx
	cmp r14, r13
	jne .L58a70
.L58a84:
	test eax, eax
	je .L588cb
	movzx ecx, word ptr [rip + reliable_queue_free_count]
	movzx eax, word ptr [r15 + 2*r10 + 7674]
	lea r14d, [rcx + 1]
	mov word ptr [rip + reliable_queue_free_count], r14w
	mov word ptr [r15 + 2*rcx + 8564], ax
	jmp .L5891f
.L58ab6:
	vzeroupper
	call check_reliable_queue_room
	movzx ecx, word ptr [rip + realtime_receive_gap]
	mov eax, dword ptr [rip + realtime_acknowledge_base]
	test eax, eax
	js .L58b62
	mov esi, ecx
	sub esi, eax
	test si, si
	jle .L58ee4
	mov r8d, dword ptr [rip + realtime_reliable_counters]
	movzx edi, si
	add r8d, edi
	mov dword ptr [rip + realtime_reliable_counters], r8d
	mov edx, dword ptr [rip + online_protocol_data_4120720]
	inc edx
	mov dword ptr [rip + online_protocol_data_4120720], edx
	cmp r8d, 500
	jb .L58b32
	mov r9d, r8d
	xor eax, eax
	sub r9d, edx
	jbe .L58b21
	imul eax, r9d, 1000
	xor edx, edx
	div r8d
.L58b21:
	mov dword ptr [rip + int_4120724], eax
	mov qword ptr [rip + realtime_reliable_counters], 0
.L58b32:
	xor eax, eax
	cmp si, 32
	ja .L58b54
	mov eax, dword ptr [rip + realtime_acknowledge_bits]
	dec dil
	shlx rdx, rax, rsi
	mov eax, 1
	shlx rax, rax, rdi
	or eax, edx
.L58b54:
	mov dword ptr [rip + realtime_acknowledge_bits], eax
	mov dword ptr [rip + realtime_acknowledge_base], ecx
	jmp .L58b72
.L58b62:
	mov dword ptr [rip + realtime_acknowledge_base], ecx
	mov dword ptr [rip + realtime_acknowledge_bits], 0
.L58b72:
	mov al, 1
	mov dword ptr [rbp - 144], eax
.L58b7a:
	movzx eax, word ptr [rip + realtime_last_sequence]
	movzx ecx, byte ptr [rip + realtime_own_slot]
	mov byte ptr [rbp - 152], cl
	test cl, cl
	je .L58cbc
	xor r12d, r12d
	mov r13d, 1
.L58b9f:
	movzx edx, word ptr [r15 + 2*r12 + 357326]
	mov esi, edx
	sub esi, eax
	cmp si, 1023
	ja .L58c9e
	xor r9d, r9d
	mov edi, 4294967295
	lea r10, [rip + online_protocol_data_4159f8a]
	mov r8d, 4294967295
	xor r11d, r11d
	jmp .L58beb
.L58bd1:
	test r8d, r8d
	cmovs r8d, r9d
.L58bd8:
	inc r9
	add r10, 824
	cmp r9, 128
	je .L58c1f
.L58beb:
	cmp byte ptr [r10 - 2], 0
	je .L58bd1
	movzx r14d, word ptr [r10]
	cmp r14w, dx
	cmove r11d, r13d
	test edi, edi
	js .L58c1a
	mov ecx, edi
	imul rcx, rcx, 824
	sub r14w, word ptr [rcx + r15 + 238170]
	test r14w, r14w
	jle .L58bd8
.L58c1a:
	mov edi, r9d
	jmp .L58bd8
.L58c1f:
	test r11d, r11d
	jne .L58c9e
	test r8d, r8d
	js .L58c2e
	mov edi, r8d
	jmp .L58c4f
.L58c2e:
	movsxd rdi, edi
	inc qword ptr [rip + online_protocol_long_4173bc0]
	imul rcx, rdi, 824
	movzx ecx, word ptr [rcx + r15 + 238170]
	sub ecx, eax
	cmp cx, si
	jle .L58c9e
.L58c4f:
	imul rax, rdi, 824
	imul rcx, r12, 816
	mov byte ptr [rax + r15 + 238168], 1
	mov word ptr [rax + r15 + 238170], dx
	lea rdi, [rax + r15 + 238176]
	lea rsi, [rcx + r15 + 357344]
	mov edx, 816
	call qword ptr [rip + memcpy_ptr]
	movzx eax, word ptr [rip + realtime_last_sequence]
	movzx ecx, byte ptr [rip + realtime_own_slot]
	mov byte ptr [rbp - 152], cl
.L58c9e:
	movzx ecx, byte ptr [rbp - 152]
	lea rdx, [r12 + 1]
	cmp rdx, rcx
	jae .L58cbc
	cmp r12, 7
	mov r12, rdx
	jb .L58b9f
.L58cbc:
	xor edx, edx
	lea rsi, [rip + online_protocol_data_4159f90]
	xor ecx, ecx
.L58cc7:
	mov r8d, 128
	mov rdi, rsi
	jmp .L58cde
.L58cd2:
	add rdi, 824
	dec r8
	je .L58d06
.L58cde:
	cmp byte ptr [rdi - 8], 0
	je .L58cd2
	cmp word ptr [rdi - 6], ax
	jne .L58cd2
	inc eax
	mov byte ptr [rdi - 8], 0
	mov qword ptr [rbp + 8*rdx - 1320], rdi
	inc rdx
	inc ecx
	mov word ptr [rip + realtime_last_sequence], ax
	jmp .L58cc7
.L58d06:
	movsxd rax, edx
	add qword ptr [rip + online_protocol_long_4173bb8], rax
	mov qword ptr [rip + realtime_last_packet_at], rbx
	test rdx, rdx
	je .L58d89
	mov r12d, ecx
	xor r13d, r13d
	lea r14, [rbp - 128]
	jmp .L58d30
.L58d28:
	inc r13
	cmp r12, r13
	je .L58d89
.L58d30:
	mov rax, qword ptr [rbp + 8*r13 - 1320]
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rbp - 128], ymm0
	vmovdqu ymmword ptr [rbp - 80], ymm0
	vmovdqu ymmword ptr [rbp - 96], ymm0
	mov dword ptr [rbp - 128], 4
	mov qword ptr [rbp - 80], rax
	cmp byte ptr [rax], 27
	jne .L58d6c
	mov ecx, 258
	bextr eax, dword ptr [rax + 8], ecx
	mov dword ptr [rip + is_realtime_room_locked], eax
.L58d6c:
	mov rax, qword ptr [rip + realtime_receive_reply]
	test rax, rax
	je .L58d28
	mov rdi, qword ptr [rip + realtime_send_context]
	mov rsi, r14
	vzeroupper
	call rax
	jmp .L58d28
.L58d89:
	movzx eax, byte ptr [rip + realtime_room_mode]
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rbp - 224], ymm0
	vmovdqu ymmword ptr [rbp - 240], ymm0
	vmovdqu ymmword ptr [rbp - 272], ymm0
	add eax, -6
	cmp eax, 9
	ja .L562bd
	lea rcx, [rip + jpt_58DC6]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov rcx, qword ptr [rip + realtime_server_clock]
	mov rax, qword ptr [rip + realtime_peer_record]
	cmp rcx, -1
	setne dl
	cmp rax, rcx
	setb cl
	test dl, cl
	jne .L562bd
	mov qword ptr [rip + realtime_server_clock], rax
	mov dword ptr [rbp - 272], 5
	mov qword ptr [rbp - 256], rax
	lea rcx, [rip + online_protocol_short_4178aa0]
	movzx eax, byte ptr [rip + online_protocol_data_4178a98]
	mov byte ptr [rbp - 267], al
	mov qword ptr [rbp - 232], rcx
	jmp .L59fac
.L58e23:
	lea rsi, [rcx + 9]
	lea r8, [rax - 9]
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], r8
	mov edi, dword ptr [rcx + 5]
	shl rdi, 32
	or rdi, rdx
	mov qword ptr [rip + online_protocol_data_4178a98], rdi
	cmp r8, 1
	jbe .L57b2e
	lea rsi, [rcx + 11]
	add rax, -11
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], rax
	movzx edx, word ptr [rcx + 9]
	mov word ptr [rip + online_protocol_short_4178aa0], dx
	cmp rdx, 961
	jb .L59fcf
	mov word ptr [rip + online_protocol_short_4178aa0], 0
	mov dword ptr [rbp - 112], 4294967290
	jmp .L57f9d
.L58e8b:
	lea rdi, [rax - 12]
	mov qword ptr [rbp - 120], rdi
	mov edx, dword ptr [rsi]
	cmp rdi, 3
	ja .L59cb6
	mov dword ptr [rbp - 112], 4294967295
	mov qword ptr [rip + online_protocol_data_4178a98], rdx
	jmp .L57f9d
.L58eb2:
	lea rdx, [rax - 36]
	mov qword ptr [rbp - 120], rdx
	movzx esi, word ptr [rcx + 34]
	mov word ptr [rip + online_protocol_data_4178acc], si
	cmp rdx, 1
	ja .L59cd4
	mov dword ptr [rbp - 112], 4294967295
	mov word ptr [rip + online_protocol_short_4178ace], 0
	jmp .L57f9d
.L58ee4:
	cmp cx, ax
	je .L59ffe
	sub eax, ecx
	cmp ax, 33
	jb .L59fee
	inc qword ptr [rip + online_protocol_long_4173ba0]
	jmp .L562bd
.L58f05:
	lea rsi, [rcx + 10]
	lea rdi, [rax - 10]
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], rdi
	mov rdi, rax
	mov esi, dword ptr [rcx + 6]
	shl rsi, 32
	or rsi, rdx
	add rdi, -10
	mov qword ptr [rip + online_protocol_data_4178a98], rsi
	je .L58f67
	lea rdx, [rcx + 11]
	add rax, -11
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rax
	movzx eax, byte ptr [rcx + 10]
	mov byte ptr [rip + online_protocol_data_4178a92], al
	test al, al
	je .L57f9d
	lea r14, [rip + online_protocol_data_4178aa2]
	xor r12d, r12d
	mov r13d, 4294967295
	lea r15, [rbp - 128]
	jmp .L58fb7
.L58f67:
	mov dword ptr [rbp - 112], 4294967295
	mov byte ptr [rip + online_protocol_data_4178a92], 0
	jmp .L57f9d
.L58f7a:
	mov qword ptr [rbp - 112], r13
	mov qword ptr [rbp - 104], 0
.L58f86:
	xor eax, eax
.L58f88:
	lea rdx, [r14 - 1]
	mov esi, 24
	mov rdi, r15
	mov rcx, r14
	mov byte ptr [r14 - 2], al
	call decode_packet_string
	movzx eax, byte ptr [rip + online_protocol_data_4178a92]
	inc r12
	add r14, 27
	cmp r12, rax
	jae .L57f9d
.L58fb7:
	cmp dword ptr [rbp - 112], 0
	jne .L57f9d
	mov rax, qword ptr [rbp - 120]
	test rax, rax
	je .L58f7a
	mov rcx, qword ptr [rbp - 128]
	dec rax
	lea rdx, [rcx + 1]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rax
	test rcx, rcx
	je .L58f86
	movzx eax, byte ptr [rcx]
	jmp .L58f88
.L58fe7:
	cmp qword ptr [rbp - 280], 0
	mov dword ptr [rbp - 132], 0
	je .L57f9d
.L58fff:
	add rcx, 9
	lea r13, [rip + online_protocol_data_4178adc]
	mov qword ptr [rbp - 288], 0
.L59015:
	cmp dword ptr [rbp - 132], 0
	jne .L57f9d
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r13 - 28], ymm0
	vmovups ymmword ptr [r13 - 60], ymm0
	cmp rax, 2
	jae .L5905b
	mov edx, 4294967295
	xor r15d, r15d
	mov qword ptr [rbp - 152], rcx
	mov qword ptr [rbp - 112], rdx
	mov qword ptr [rbp - 104], 0
	mov rdx, r13
	jmp .L5917e
.L5905b:
	lea rdx, [rcx + 2]
	lea rsi, [rax - 2]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 152], rdx
	mov qword ptr [rbp - 120], rsi
	test rcx, rcx
	je .L5907c
	movzx edi, word ptr [rcx]
	jmp .L5907e
.L5907c:
	xor edi, edi
.L5907e:
	mov rdx, qword ptr [rbp - 288]
	lea r8, [rip + clock_sample_table]
	lea r9, [r13 - 60]
	mov word ptr [r9], di
	shl rdx, 6
	lea rdx, [rdx + r8 + 363888]
	add rdx, 60
	test rsi, rsi
	je .L59168
	lea rsi, [rcx + 3]
	mov qword ptr [rbp - 152], rsi
	mov qword ptr [rbp - 128], rsi
	lea rsi, [rax - 3]
	mov qword ptr [rbp - 120], rsi
	movzx r15d, byte ptr [rcx + 2]
	mov byte ptr [r13], r15b
	cmp rsi, 3
	ja .L590ec
	mov eax, 4294967295
	mov qword ptr [rbp - 112], rax
	mov rax, rsi
	mov qword ptr [rbp - 104], 0
	jmp .L5917e
.L590ec:
	lea rdx, [rcx + 7]
	lea rsi, [rax - 7]
	mov r8d, r15d
	mov edi, r15d
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	mov qword ptr [rbp - 152], rdx
	shr r8b, 7
	and dil, 127
	mov qword ptr [rbp - 144], rsi
	mov edx, dword ptr [rcx + 3]
	mov dword ptr [r13 - 56], edx
	mov byte ptr [r13 - 58], r8b
	mov byte ptr [r13], dil
	cmp rsi, 3
	ja .L5944d
	vxorps xmm0, xmm0, xmm0
	mov eax, 4294967295
	mov dword ptr [rbp - 160], 0
	mov dword ptr [rbp - 132], 4294967295
	vmovss dword ptr [rbp - 156], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], 0
	jmp .L591c5
.L59168:
	mov eax, 4294967295
	xor r15d, r15d
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], 0
	xor eax, eax
.L5917e:
	mov ecx, r15d
	mov esi, r15d
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [r13 - 56], 0
	mov dword ptr [rbp - 160], 0
	mov dword ptr [rbp - 132], 4294967295
	mov qword ptr [rbp - 144], rax
	shr cl, 7
	and sil, 127
	vmovss dword ptr [rbp - 156], xmm0
	vxorps xmm0, xmm0, xmm0
	mov byte ptr [r13 - 58], cl
	mov byte ptr [rdx], sil
.L591c5:
	vxorps xmm1, xmm1, xmm1
	vmovsd qword ptr [rbp - 176], xmm1
	vmovsd qword ptr [rbp - 184], xmm1
.L591d9:
	vmovsd qword ptr [rbp - 168], xmm1
.L591e1:
	xor r14d, r14d
	xor r12d, r12d
.L591e7:
	lea rdi, [rbp - 1344]
	lea rsi, [rbp - 1336]
	vzeroupper
	call qword ptr [rip + sincos_ptr]
	vmovsd xmm0, qword ptr [rbp - 1336]
	vmovsd xmm1, qword ptr [rbp - 1344]
	vmovss xmm3, dword ptr [rbp - 156]
	vcvtsd2ss xmm1, xmm1, xmm1
	vcvtsd2ss xmm0, xmm0, xmm0
	vcvtsi2ss xmm2, xmm15, r14d
	vmovss dword ptr [r13 - 28], xmm2
	vmovss dword ptr [r13 - 24], xmm3
	test r15b, 8
	jne .L5923b
	vmovd eax, xmm1
	jmp .L59297
.L5923b:
	vbroadcastss xmm3, dword ptr [rip + int_aee1b8]
	vmovss xmm4, dword ptr [rip + online_protocol_int_aeddc8]
	mov ecx, r12d
	shr r12d, 12
	and ecx, 4095
	vandps xmm2, xmm1, xmm3
	vcmpltss xmm2, xmm2, xmm4
	vblendvps xmm1, xmm1, xmm4, xmm2
	vextractps eax, xmm1, 0
	vandps xmm1, xmm0, xmm3
	vcmpltss xmm1, xmm1, xmm4
	vblendvps xmm0, xmm0, xmm4, xmm1
	and eax, 4294963200
	vextractps edx, xmm0, 0
	or eax, ecx
	and edx, 4294963200
	or edx, r12d
	vmovd xmm0, edx
.L59297:
	vmovsd xmm1, qword ptr [rbp - 184]
	cmp byte ptr [rbp - 160], 0
	mov dword ptr [r13 - 20], eax
	vmovd dword ptr [r13 - 16], xmm0
	vmovsd qword ptr [r13 - 52], xmm1
	je .L592e1
	cmp qword ptr [rbp - 144], 1
	ja .L5934e
	mov eax, 4294967295
	mov dword ptr [rbp - 132], 4294967295
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], 0
.L592e1:
	vmovsd xmm0, qword ptr [rbp - 176]
	mov dword ptr [r13 - 12], 0
	vmovsd qword ptr [r13 - 44], xmm0
.L592f7:
	vmovsd xmm0, qword ptr [rbp - 168]
	mov rcx, qword ptr [rbp - 152]
	mov rax, qword ptr [rbp - 144]
	mov dword ptr [r13 - 8], 0
	vmovsd qword ptr [r13 - 36], xmm0
	vxorpd xmm0, xmm0, xmm0
.L5931f:
	vdivsd xmm0, xmm0, qword ptr [rip + long_aee9c8]
	inc qword ptr [rbp - 288]
	vcvtsd2ss xmm0, xmm0, xmm0
	vmovss dword ptr [r13 - 4], xmm0
	add r13, 64
	dec qword ptr [rbp - 280]
	jne .L59015
	jmp .L57f9d
.L5934e:
	mov rcx, qword ptr [rbp - 144]
	mov rdx, qword ptr [rbp - 152]
	lea rax, [rdx + 2]
	add rcx, -2
	mov qword ptr [rbp - 128], rax
	mov qword ptr [rbp - 120], rcx
	test rdx, rdx
	je .L59381
	mov rdx, qword ptr [rbp - 152]
	movsx edx, word ptr [rdx]
	vcvtsi2sd xmm0, xmm15, edx
	jmp .L59385
.L59381:
	vxorpd xmm0, xmm0, xmm0
.L59385:
	vdivsd xmm0, xmm0, qword ptr [rip + long_aee9c8]
	vmovsd xmm1, qword ptr [rbp - 176]
	vcvtsd2ss xmm0, xmm0, xmm0
	vmovss dword ptr [r13 - 12], xmm0
	vmovsd qword ptr [r13 - 44], xmm1
	cmp rcx, 1
	ja .L593d9
	mov edx, 4294967295
	mov dword ptr [rbp - 132], 4294967295
	mov qword ptr [rbp - 152], rax
	mov qword ptr [rbp - 144], rcx
	mov qword ptr [rbp - 112], rdx
	mov qword ptr [rbp - 104], 0
	jmp .L592f7
.L593d9:
	mov rax, qword ptr [rbp - 144]
	mov rdx, qword ptr [rbp - 152]
	vmovsd xmm1, qword ptr [rbp - 168]
	lea rcx, [rdx + 4]
	add rax, -4
	mov qword ptr [rbp - 128], rcx
	mov qword ptr [rbp - 120], rax
	movsx edx, word ptr [rdx + 2]
	vcvtsi2sd xmm0, xmm15, edx
	vdivsd xmm0, xmm0, qword ptr [rip + long_aee9c8]
	vcvtsd2ss xmm0, xmm0, xmm0
	vmovss dword ptr [r13 - 8], xmm0
	vmovsd qword ptr [r13 - 36], xmm1
	cmp rax, 2
	jae .L594c8
	mov edx, 4294967295
	vxorpd xmm0, xmm0, xmm0
	mov dword ptr [rbp - 132], 4294967295
	mov qword ptr [rbp - 112], rdx
	mov qword ptr [rbp - 104], 0
	jmp .L5931f
.L5944d:
	lea rdx, [rcx + 11]
	lea rsi, [rax - 11]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	mov qword ptr [rbp - 152], rdx
	mov qword ptr [rbp - 144], rsi
	vmovss xmm0, dword ptr [rcx + 7]
	vcvtss2sd xmm0, xmm0, xmm0
	vmovsd qword ptr [rbp - 184], xmm0
	cmp rsi, 3
	ja .L594f6
	mov eax, 4294967295
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	mov dword ptr [rbp - 160], 0
	mov dword ptr [rbp - 132], 4294967295
	mov qword ptr [rbp - 112], rax
	vmovss dword ptr [rbp - 156], xmm0
	mov qword ptr [rbp - 104], 0
	vxorps xmm0, xmm0, xmm0
	vmovsd qword ptr [rbp - 176], xmm1
	jmp .L591d9
.L594c8:
	mov rdx, qword ptr [rbp - 144]
	mov rax, qword ptr [rbp - 152]
	lea rcx, [rax + 6]
	add rdx, -6
	mov qword ptr [rbp - 128], rcx
	mov qword ptr [rbp - 120], rdx
	movsx eax, word ptr [rax + 4]
	vcvtsi2sd xmm0, xmm15, eax
	mov rax, rdx
	jmp .L5931f
.L594f6:
	lea rdx, [rcx + 15]
	lea rsi, [rax - 15]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	mov qword ptr [rbp - 152], rdx
	mov qword ptr [rbp - 144], rsi
	vmovss xmm0, dword ptr [rcx + 11]
	vcvtss2sd xmm0, xmm0, xmm0
	vmovsd qword ptr [rbp - 176], xmm0
	cmp rsi, 3
	ja .L59569
	mov eax, 4294967295
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 160], 0
	mov dword ptr [rbp - 132], 4294967295
	vxorps xmm1, xmm1, xmm1
	mov qword ptr [rbp - 112], rax
	vmovss dword ptr [rbp - 156], xmm0
	mov qword ptr [rbp - 104], 0
	vxorps xmm0, xmm0, xmm0
	jmp .L591d9
.L59569:
	lea rdx, [rcx + 19]
	lea rsi, [rax - 19]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	mov qword ptr [rbp - 152], rdx
	mov qword ptr [rbp - 144], rsi
	vmovss xmm0, dword ptr [rcx + 15]
	vcvtss2sd xmm0, xmm0, xmm0
	vmovsd qword ptr [rbp - 168], xmm0
	cmp rsi, 1
	ja .L595d8
	mov eax, 4294967295
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 160], 0
	mov dword ptr [rbp - 132], 4294967295
	mov qword ptr [rbp - 112], rax
	vmovss dword ptr [rbp - 156], xmm0
	mov qword ptr [rbp - 104], 0
	vxorps xmm0, xmm0, xmm0
	jmp .L591e1
.L595d8:
	lea rdx, [rcx + 21]
	lea rsi, [rax - 21]
	vmovss xmm2, dword ptr [rip + int_aee0fc]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	mov qword ptr [rbp - 152], rdx
	mov qword ptr [rbp - 144], rsi
	movzx edx, word ptr [rcx + 19]
	vcvtsi2ss xmm0, xmm15, edx
	vmulss xmm0, xmm0, dword ptr [rip + online_protocol_int_aeda78]
	vmulss xmm0, xmm0, dword ptr [rip + int_aeda20]
	vaddss xmm1, xmm0, dword ptr [rip + int_aee04c]
	vcmpltss xmm2, xmm2, xmm0
	vblendvps xmm0, xmm0, xmm1, xmm2
	vcvtss2sd xmm0, xmm0, xmm0
	vmulsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	cmp rsi, 2
	ja .L59671
	mov eax, 4294967295
	vxorps xmm1, xmm1, xmm1
	mov dword ptr [rbp - 160], 0
	mov dword ptr [rbp - 132], 4294967295
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], 0
	vmovss dword ptr [rbp - 156], xmm1
	jmp .L591e1
.L59671:
	lea rdx, [rcx + 24]
	lea rsi, [rax - 24]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	mov qword ptr [rbp - 152], rdx
	mov qword ptr [rbp - 144], rsi
	movzx r12d, byte ptr [rcx + 23]
	movzx edx, word ptr [rcx + 21]
	shl r12d, 16
	or r12d, edx
	cmp rsi, 2
	ja .L596c7
	mov eax, 4294967295
	vxorps xmm1, xmm1, xmm1
	mov dword ptr [rbp - 160], 0
	mov dword ptr [rbp - 132], 4294967295
	xor r14d, r14d
	jmp .L59718
.L596c7:
	lea rdx, [rcx + 27]
	lea rsi, [rax - 27]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	mov qword ptr [rbp - 152], rdx
	mov qword ptr [rbp - 144], rsi
	movzx r14d, byte ptr [rcx + 26]
	movzx edx, word ptr [rcx + 24]
	shl r14d, 16
	or r14d, edx
	cmp rsi, 2
	ja .L59731
	mov eax, 4294967295
	vxorps xmm1, xmm1, xmm1
	mov dword ptr [rbp - 132], 4294967295
	mov dword ptr [rbp - 160], 0
.L59718:
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], 0
	vmovss dword ptr [rbp - 156], xmm1
	jmp .L591e7
.L59731:
	lea rdx, [rcx + 30]
	add rax, -30
	mov dword ptr [rbp - 132], 0
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rax
	mov qword ptr [rbp - 152], rdx
	mov qword ptr [rbp - 144], rax
	movzx edx, word ptr [rcx + 27]
	movzx ecx, byte ptr [rcx + 29]
	shl ecx, 16
	or ecx, edx
	vcvtsi2ss xmm1, xmm15, ecx
	mov cl, 1
	mov dword ptr [rbp - 160], ecx
	vmovss dword ptr [rbp - 156], xmm1
	jmp .L591e7
.L5977f:
	xor r14d, r14d
	test rax, rax
	je .L57f9d
.L5978b:
	vmovss xmm0, dword ptr [rip + online_protocol_int_aeda78]
	vmovss xmm1, dword ptr [rip + int_aeda20]
	vmovss xmm2, dword ptr [rip + int_aee04c]
	vmovss xmm3, dword ptr [rip + int_aee0fc]
	add r8, 9
	lea rcx, [rip + online_protocol_data_4178a9c]
	xor edx, edx
	lea rsi, [rip + clock_sample_table]
	mov edi, 4294967295
.L597c4:
	test r14d, r14d
	jne .L57f9d
	test r9, r9
	je .L597ed
	lea r10, [r8 + 1]
	lea r11, [r9 - 1]
	mov qword ptr [rbp - 128], r10
	mov qword ptr [rbp - 120], r11
	test r8, r8
	je .L59803
	movzx r14d, byte ptr [r8]
	jmp .L59806
.L597ed:
	mov qword ptr [rbp - 112], rdi
	mov qword ptr [rbp - 104], 0
	mov word ptr [rcx], 0
	jmp .L598ba
.L59803:
	xor r14d, r14d
.L59806:
	mov byte ptr [rcx], r14b
	test r11, r11
	je .L598a7
	lea r11, [r8 + 2]
	lea r10, [r9 - 2]
	mov qword ptr [rbp - 128], r11
	mov qword ptr [rbp - 120], r10
	movzx r14d, byte ptr [r8 + 1]
	mov byte ptr [rcx + 1], r14b
	cmp r10, 1
	ja .L59842
	mov r8, r11
	mov qword ptr [rbp - 112], rdi
	mov qword ptr [rbp - 104], 0
	jmp .L598bd
.L59842:
	lea r11, [r8 + 4]
	lea r10, [r9 - 4]
	mov qword ptr [rbp - 128], r11
	mov qword ptr [rbp - 120], r10
	movzx r14d, word ptr [r8 + 2]
	vcvtsi2ss xmm4, xmm15, r14d
	vmulss xmm4, xmm4, xmm0
	vmulss xmm4, xmm4, xmm1
	vaddss xmm5, xmm4, xmm2
	vcmpltss xmm6, xmm3, xmm4
	vblendvps xmm4, xmm4, xmm5, xmm6
	vmovss dword ptr [rcx + 4], xmm4
	cmp r10, 3
	ja .L59903
	lea r8, [rdx + 4*rdx]
	mov qword ptr [rbp - 112], rdi
	mov qword ptr [rbp - 104], 0
	lea r8, [rsi + 4*r8 + 363884]
	add r8, 8
	mov dword ptr [r8], 0
	jmp .L598d2
.L598a7:
	mov qword ptr [rbp - 112], rdi
	mov r8, r10
	mov qword ptr [rbp - 104], 0
	mov byte ptr [rcx + 1], 0
.L598ba:
	xor r10d, r10d
.L598bd:
	lea r9, [rcx + 8]
	mov dword ptr [rcx + 4], 0
	mov r11, r8
	mov dword ptr [r9], 0
.L598d2:
	mov dword ptr [rcx + 12], 0
.L598d9:
	vxorps xmm4, xmm4, xmm4
	mov r14d, 4294967295
.L598e3:
	vmovss dword ptr [rcx + 16], xmm4
	inc rdx
	add rcx, 20
	dec rax
	mov r8, r11
	mov r9, r10
	jne .L597c4
	jmp .L57f9d
.L59903:
	lea r11, [r8 + 8]
	lea r10, [r9 - 8]
	mov qword ptr [rbp - 128], r11
	mov qword ptr [rbp - 120], r10
	vmovss xmm4, dword ptr [r8 + 4]
	vmovss dword ptr [rcx + 8], xmm4
	cmp r10, 3
	ja .L59932
	mov qword ptr [rbp - 112], rdi
	mov qword ptr [rbp - 104], 0
	jmp .L598d2
.L59932:
	lea r11, [r8 + 12]
	lea r10, [r9 - 12]
	mov qword ptr [rbp - 128], r11
	mov qword ptr [rbp - 120], r10
	vmovss xmm4, dword ptr [r8 + 8]
	vmovss dword ptr [rcx + 12], xmm4
	cmp r10, 4
	jae .L59964
	mov qword ptr [rbp - 112], rdi
	mov qword ptr [rbp - 104], 0
	jmp .L598d9
.L59964:
	lea r11, [r8 + 16]
	add r9, -16
	xor r14d, r14d
	mov qword ptr [rbp - 128], r11
	mov qword ptr [rbp - 120], r9
	mov r10, r9
	vmovss xmm4, dword ptr [r8 + 12]
	jmp .L598e3
.L59985:
	xor eax, eax
	test cl, cl
	je .L57f9d
.L5998f:
	lea r15, [rip + online_protocol_data_4178adc]
	xor r12d, r12d
	mov r13d, 4294967295
	lea r14, [rbp - 128]
.L599a3:
	test eax, eax
	jne .L57f9d
	mov rax, qword ptr [rbp - 120]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r15 - 28], ymm0
	vmovups ymmword ptr [r15 - 60], ymm0
	cmp rax, 2
	jb .L59a29
	mov rcx, qword ptr [rbp - 128]
	lea rdx, [rcx + 2]
	mov qword ptr [rbp - 128], rdx
	lea rdx, [rax - 2]
	mov qword ptr [rbp - 120], rdx
	test rcx, rcx
	je .L599e3
	movzx esi, word ptr [rcx]
	jmp .L599e5
.L599e3:
	xor esi, esi
.L599e5:
	lea rdi, [r15 - 60]
	mov word ptr [rdi], si
	test rdx, rdx
	je .L59a29
	lea rdx, [rcx + 3]
	mov qword ptr [rbp - 128], rdx
	lea rdx, [rax - 3]
	mov qword ptr [rbp - 120], rdx
	movzx esi, byte ptr [rcx + 2]
	mov byte ptr [r15 - 58], sil
	cmp sil, 2
	jb .L59b05
	mov eax, 4294967290
	mov qword ptr [rbp - 112], rax
	lea rax, [rip + aAmbientKind]
	mov qword ptr [rbp - 104], rax
	jmp .L59a3a
.L59a29:
	mov qword ptr [rbp - 112], r13
	mov qword ptr [rbp - 104], 0
	mov byte ptr [r15 - 58], 0
.L59a3a:
	xor eax, eax
.L59a3c:
	lea rsi, [r15 - 52]
	mov rdi, r14
	mov dword ptr [r15 - 56], eax
	vzeroupper
	call decode_packet_value_group
	mov eax, dword ptr [rbp - 112]
	test eax, eax
	jne .L59a75
	mov rax, qword ptr [rbp - 120]
	cmp rax, 3
	ja .L59ae6
	mov eax, 4294967295
	mov qword ptr [rbp - 112], r13
	mov qword ptr [rbp - 104], 0
.L59a75:
	mov dword ptr [r15 - 28], 0
.L59a7d:
	mov dword ptr [r15 - 24], 0
.L59a85:
	mov dword ptr [r15 - 20], 0
.L59a8d:
	mov rcx, r12
	lea rdx, [rip + clock_sample_table]
	mov dword ptr [r15 - 16], 0
	shl rcx, 6
	lea rcx, [rcx + rdx + 363888]
	add rcx, 48
	mov dword ptr [rcx], 0
.L59ab5:
	mov dword ptr [r15 - 8], 0
.L59abd:
	mov dword ptr [r15 - 4], 0
.L59ac5:
	xor ecx, ecx
.L59ac7:
	mov byte ptr [r15], cl
	inc r12
	add r15, 64
	movzx ecx, byte ptr [rip + online_protocol_data_4178a98]
	cmp r12, rcx
	jb .L599a3
	jmp .L57f9d
.L59ae6:
	mov rcx, qword ptr [rbp - 128]
	lea rdx, [rcx + 4]
	mov qword ptr [rbp - 128], rdx
	lea rdx, [rax - 4]
	mov qword ptr [rbp - 120], rdx
	test rcx, rcx
	je .L59b34
	vmovss xmm0, dword ptr [rcx]
	jmp .L59b38
.L59b05:
	cmp rdx, 3
	ja .L59b1c
	mov qword ptr [rbp - 112], r13
	mov qword ptr [rbp - 104], 0
	jmp .L59a3a
.L59b1c:
	lea rdx, [rcx + 7]
	add rax, -7
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rax
	mov eax, dword ptr [rcx + 3]
	jmp .L59a3c
.L59b34:
	vxorps xmm0, xmm0, xmm0
.L59b38:
	vmovss dword ptr [r15 - 28], xmm0
	cmp rdx, 3
	ja .L59b5a
	mov qword ptr [rbp - 112], r13
	mov qword ptr [rbp - 104], 0
	mov eax, 4294967295
	jmp .L59a7d
.L59b5a:
	lea rdx, [rcx + 8]
	lea rsi, [rax - 8]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	vmovss xmm0, dword ptr [rcx + 4]
	vmovss dword ptr [r15 - 24], xmm0
	cmp rsi, 3
	ja .L59b91
	mov qword ptr [rbp - 112], r13
	mov qword ptr [rbp - 104], 0
	mov eax, 4294967295
	jmp .L59a85
.L59b91:
	lea rdx, [rcx + 12]
	lea rsi, [rax - 12]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	vmovss xmm0, dword ptr [rcx + 8]
	vmovss dword ptr [r15 - 20], xmm0
	cmp rsi, 3
	ja .L59bc8
	mov eax, 4294967295
	mov qword ptr [rbp - 112], r13
	mov qword ptr [rbp - 104], 0
	jmp .L59a8d
.L59bc8:
	lea rdx, [rcx + 16]
	lea rsi, [rax - 16]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	lea rdx, [r15 - 12]
	vmovss xmm0, dword ptr [rcx + 12]
	vmovss dword ptr [r15 - 16], xmm0
	cmp rsi, 3
	ja .L59bf9
	mov qword ptr [rbp - 112], r13
	mov dword ptr [rdx], 0
	jmp .L59c1c
.L59bf9:
	lea rsi, [rcx + 20]
	lea rdi, [rax - 20]
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], rdi
	vmovss xmm0, dword ptr [rcx + 16]
	vmovss dword ptr [rdx], xmm0
	cmp rdi, 3
	ja .L59c2e
	mov qword ptr [rbp - 112], r13
.L59c1c:
	mov qword ptr [rbp - 104], 0
	mov eax, 4294967295
	jmp .L59ab5
.L59c2e:
	lea rdx, [rcx + 24]
	lea rsi, [rax - 24]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	vmovss xmm0, dword ptr [rcx + 20]
	vmovss dword ptr [r15 - 8], xmm0
	cmp rsi, 3
	ja .L59c65
	mov eax, 4294967295
	mov qword ptr [rbp - 112], r13
	mov qword ptr [rbp - 104], 0
	jmp .L59abd
.L59c65:
	mov rsi, rax
	lea rdx, [rcx + 28]
	add rsi, -28
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	vmovss xmm0, dword ptr [rcx + 24]
	vmovss dword ptr [r15 - 4], xmm0
	je .L59ca0
	lea rdx, [rcx + 29]
	add rax, -29
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rax
	xor eax, eax
	movzx ecx, byte ptr [rcx + 28]
	jmp .L59ac7
.L59ca0:
	mov qword ptr [rbp - 112], r13
	mov qword ptr [rbp - 104], 0
	mov eax, 4294967295
	jmp .L59ac5
.L59cb6:
	add rax, -16
	mov qword ptr [rbp - 120], rax
	mov eax, dword ptr [rcx + 12]
	shl rax, 32
	or rax, rdx
	mov qword ptr [rip + online_protocol_data_4178a98], rax
	jmp .L57f9d
.L59cd4:
	lea rdx, [rcx + 38]
	lea rsi, [rax - 38]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	movzx ecx, word ptr [rcx + 36]
	mov word ptr [rip + online_protocol_short_4178ace], cx
	cmp rsi, 31
	jbe .L57697
	add rax, -70
	mov qword ptr [rbp - 120], rax
	vmovups ymm0, ymmword ptr [rdx]
	vmovups ymmword ptr [rip + online_protocol_block_4178ad0], ymm0
	jmp .L57f9d
.L59d12:
	mov dword ptr [rbp - 1312], 4294967291
	jmp .L5779c
	movzx ecx, word ptr [rip + online_protocol_short_4178aa0]
	movzx eax, byte ptr [rip + realtime_peer_record]
	mov rsi, qword ptr [rip + online_protocol_data_4178a98]
	lea rdx, [rip + online_protocol_data_4178aa2]
	mov dword ptr [rbp - 272], 7
	mov byte ptr [rbp - 268], al
	mov qword ptr [rbp - 256], rsi
	mov qword ptr [rbp - 208], rdx
	mov word ptr [rbp - 200], cx
	jmp .L59fac
	mov dword ptr [rip + realtime_leave_state], 3
	vmovdqu ymmword ptr [rbp - 128], ymm0
	vmovdqu ymmword ptr [rbp - 80], ymm0
	vmovdqu ymmword ptr [rbp - 96], ymm0
	mov dword ptr [rbp - 128], 6
	mov rax, qword ptr [rip + realtime_receive_reply]
	test rax, rax
	je .L562bd
	mov rdi, qword ptr [rip + realtime_send_context]
	lea rsi, [rbp - 128]
	jmp .L58116
	mov rax, qword ptr [rip + realtime_peer_record]
	movzx edx, byte ptr [rip + online_protocol_data_4178a98]
	lea rcx, [rip + online_protocol_data_4178a9c]
	mov dword ptr [rbp - 272], 8
	mov qword ptr [rbp - 256], rax
	mov byte ptr [rbp - 267], dl
	mov qword ptr [rbp - 216], rcx
	jmp .L59fac
	movzx eax, byte ptr [rip + realtime_peer_record]
	mov dword ptr [rbp - 272], 7
	test al, al
	je .L562bd
	mov rcx, qword ptr [rip + realtime_receive_reply]
	lea r14, [rip + online_protocol_short_4178aa0]
	xor r12d, r12d
	lea rbx, [rbp - 272]
	jmp .L59e42
.L59e12:
	mov rdi, qword ptr [rip + realtime_send_context]
	mov rsi, rbx
	vzeroupper
	call rcx
	mov rcx, qword ptr [rip + realtime_receive_reply]
	movzx eax, byte ptr [rip + realtime_peer_record]
.L59e2f:
	inc r12
	movzx edx, al
	add r14, 16
	cmp r12, rdx
	jae .L562bd
.L59e42:
	movzx edx, byte ptr [r14 - 8]
	movzx esi, word ptr [r14 - 4]
	mov rdi, qword ptr [r14]
	mov byte ptr [rbp - 268], dl
	movzx edx, word ptr [r14 - 6]
	mov qword ptr [rbp - 256], rdi
	lea rdx, [rdx + r15 + 364136]
	mov qword ptr [rbp - 208], rdx
	mov word ptr [rbp - 200], si
	test rcx, rcx
	jne .L59e12
	xor ecx, ecx
	jmp .L59e2f
	mov rax, qword ptr [rip + realtime_peer_record]
	movzx edi, byte ptr [rip + online_protocol_data_4178a98]
	xor ecx, ecx
	test dil, dil
	je .L59f73
	lea rdx, [rip + online_protocol_short_4178aa0]
	xor esi, esi
	jmp .L59ebd
.L59ea4:
	inc ecx
.L59ea6:
	inc rsi
	movzx r8d, dil
	add rdx, 160
	cmp rsi, r8
	jae .L59f73
.L59ebd:
	movzx r8d, byte ptr [rdx]
	mov r9, qword ptr [r15 + 8*r8 + 416]
	cmp r9, -1
	sete r10b
	cmp rax, r9
	seta r9b
	or r9b, r10b
	cmp r9b, 1
	jne .L59ea6
	mov qword ptr [r15 + 8*r8 + 416], rax
	mov r8d, ecx
	cmp rsi, r8
	je .L59ea4
	vmovups ymm0, ymmword ptr [rdx + 128]
	movsxd rdi, ecx
	lea rdi, [rdi + 4*rdi]
	shl rdi, 5
	vmovups ymmword ptr [rdi + r15 + 364016], ymm0
	vmovdqu ymm0, ymmword ptr [rdx]
	vmovdqu ymm1, ymmword ptr [rdx + 32]
	vmovups ymm2, ymmword ptr [rdx + 64]
	vmovups ymm3, ymmword ptr [rdx + 96]
	vmovups ymmword ptr [rdi + r15 + 363984], ymm3
	vmovups ymmword ptr [rdi + r15 + 363952], ymm2
	vmovdqu ymmword ptr [rdi + r15 + 363920], ymm1
	vmovdqu ymmword ptr [rdi + r15 + 363888], ymm0
	movzx edi, byte ptr [rip + online_protocol_data_4178a98]
	jmp .L59ea4
	mov rdi, qword ptr [rip + realtime_peer_record]
	mov rsi, qword ptr [rip + online_protocol_data_4178a98]
	mov rdx, rbx
	vzeroupper
	call record_clock_sample
	jmp .L562bd
.L59f73:
	mov esi, dword ptr [rbp - 144]
	test ecx, ecx
	setne dl
	or sil, dl
	je .L562bd
	mov dword ptr [rbp - 272], 3
	mov qword ptr [rbp - 256], rax
	mov byte ptr [rbp - 267], cl
	lea rcx, [rip + online_protocol_short_4178aa0]
	mov qword ptr [rbp - 240], rcx
.L59fac:
	mov rax, qword ptr [rip + realtime_receive_reply]
	test rax, rax
	je .L562bd
	mov rdi, qword ptr [rip + realtime_send_context]
	lea rsi, [rbp - 272]
	jmp .L58116
.L59fcf:
	sub rax, rdx
	jb .L57697
	lea rdi, [rip + online_protocol_data_4178aa2]
	mov qword ptr [rbp - 120], rax
	call qword ptr [rip + memcpy_ptr]
	jmp .L57f9d
.L59fee:
	mov ecx, dword ptr [rip + realtime_acknowledge_bits]
	dec al
	movzx edx, al
	bt ecx, edx
	jae .L5a00a
.L59ffe:
	inc qword ptr [rip + online_protocol_long_4173b98]
	jmp .L562bd
.L5a00a:
	mov edx, 1
	mov dword ptr [rbp - 144], 0
	shlx eax, edx, eax
	or ecx, eax
	mov dword ptr [rip + realtime_acknowledge_bits], ecx
	inc dword ptr [rip + online_protocol_data_4120720]
	jmp .L58b7a
.L5a031:
	mov eax, 4294967290
	lea rcx, [rip + aBlobSize]
	mov word ptr [r14 + 12], 0
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], rcx
	jmp .L577ad
.L5a057:
	mov eax, 4294967295
	jmp .L57789
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size handle_realtime_packet, . - handle_realtime_packet
.endif

// Takes per player values from a server table into the roster.
.ifndef FROM_C_update_player_pings
	.section .text.update_player_pings,"ax",@progbits
	.globl update_player_pings
	.type update_player_pings,@function
update_player_pings:
	cmp dword ptr [rip + online_session_status], 2
	jne .L5a152
	mov eax, dword ptr [rip + online_packet_header]
	cmp eax, dword ptr [rip + own_session_member_id]
	jne .L5a152
	movzx eax, byte ptr [rip + roster_packet_sequence]
	lea eax, [rax + 4*rax]
	lea eax, [4*rax + 8]
	cmp eax, edi
	jne .L5a152
	cmp edi, 9
	jb .L5a152
	mov eax, edi
	lea rcx, [rip + online_receive_buffer]
	lea rsi, [rip + data_411f760]
	lea rdi, [rip + session_member_slots]
	mov r8d, 65535
	lea rax, [rax + rcx + 8]
	mov ecx, dword ptr [rip + session_member_count]
	mov rdx, rcx
	shl rdx, 5
	jmp .L5a115
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5a0f0:
	movzx r9d, byte ptr [rsi + 3]
	mov r11d, r9d
	shl r9d, 2
	cmp r11w, 255
	cmove r9d, r8d
	mov word ptr [r10 + rdi + 2], r9w
.L5a10c:
	add rsi, 20
	cmp rsi, rax
	jae .L5a152
.L5a115:
	movzx r9d, word ptr [rsi]
	test ecx, ecx
	setg r10b
	test r9w, r9w
	setne r11b
	and r11b, r10b
	cmp r11b, 1
	jne .L5a10c
	xor r10d, r10d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5a140:
	cmp word ptr [r10 + rdi], r9w
	je .L5a0f0
	add r10, 32
	cmp rdx, r10
	jne .L5a140
	jmp .L5a10c
.L5a152:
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
	.size update_player_pings, . - update_player_pings
.endif

// Handles server chat, notices, errors and login messages.
.ifndef FROM_C_handle_server_message
	.section .text.handle_server_message,"ax",@progbits
	.globl handle_server_message
	.type handle_server_message,@function
handle_server_message:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	cmp edi, 41
	jne .L5a262
	cmp dword ptr [rip + online_session_status], 2
	jne .L5af62
	mov eax, dword ptr [rip + online_packet_header]
	cmp eax, dword ptr [rip + data_36c1318]
	movzx ebx, byte ptr [rip + roster_packet_sequence]
	setne al
	cmp bl, 33
	setae cl
	or cl, al
	jne .L5af62
	lea eax, [rbx + 4*rbx]
	lea eax, [4*rax + 8]
	cmp eax, esi
	jne .L5af62
	lea rdi, [rip + online_state_lock]
	mov r14, rdx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov r15d, dword ptr [rip + data_36c1318]
	cmp dword ptr [rip + received_roster_version], r15d
	je .L5a206
	lea rdi, [rip + online_player_data]
	mov edx, 526336
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov dword ptr [rip + received_roster_version], r15d
	mov qword ptr [rip + avatar_download_hold], 0
.L5a206:
	mov rax, r14
	sub rax, qword ptr [rip + last_server_message_at]
	mov ecx, 2500
	lea r15, [rip + online_state_lock]
	cmp rax, 2500
	cmovb rcx, rax
	add rcx, qword ptr [rip + server_message_stamp]
	mov qword ptr [rip + server_message_stamp], rcx
	mov qword ptr [rip + last_server_message_at], r14
	mov qword ptr [rbp - 48], rcx
	test ebx, ebx
	je .L5a88e
	mov eax, ebx
	mov r14, rcx
	lea rsi, [rip + online_receive_buffer]
	xor r13d, r13d
	mov qword ptr [rbp - 248], rax
	jmp .L5a542
.L5a262:
	mov eax, edi
	and eax, 254
	cmp eax, 38
	jne .L5a2b8
	cmp edi, 39
	jne .L5a42e
	vmovaps xmm0, xmmword ptr [rip + online_protocol_block_b06060]
	movzx r14d, word ptr [rip + roster_packet_sequence]
	mov qword ptr [rbp - 224], 1852795252
	vmovaps xmmword ptr [rbp - 240], xmm0
	test r14w, r14w
	je .L5a8fc
	xor ebx, ebx
	cmp dword ptr [rip + online_session_status], 2
	je .L5a924
	jmp .L5af62
.L5a2b8:
	cmp edi, 31
	jne .L5a2da
	cmp dword ptr [rip + pending_social_request], 0
	je .L5a2da
	movzx eax, word ptr [rip + online_packet_header]
	cmp ax, word ptr [rip + social_request_token]
	je .L5a43b
.L5a2da:
	cmp dword ptr [rip + account_request_length], 0
	je .L5af62
	movzx eax, word ptr [rip + online_packet_header]
	cmp ax, word ptr [rip + short_411e6b8]
	jne .L5af62
	cmp edi, 31
	jne .L5ab22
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
	lea rax, [rip + aTooManyRequest]
	lea rbx, [rip + aVi2getherError]
	lea rdi, [rip + online_status_text]
	lea rdx, [rip + aS]
	mov esi, 96
	cmp byte ptr [rip + data_411f75a], 16
	cmove rbx, rax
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
.L5a409:
	cmp dword ptr [rip + login_state], 4
	je .L5af62
	xor edi, edi
.L5a418:
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp build_login_qr_code
.L5a42e:
	cmp dword ptr [rip + pending_social_request], 0
	je .L5af62
.L5a43b:
	movzx eax, word ptr [rip + online_packet_header]
	cmp ax, word ptr [rip + social_request_token]
	jne .L5af62
	movzx eax, byte ptr [rip + data_411f75a]
	cmp edi, 38
	mov dword ptr [rip + pending_social_request], 0
	sete cl
	test al, al
	sete dl
	test cl, dl
	jne .L5af62
	cmp al, 5
	lea rcx, [rip + aJoinASessionFi]
	lea rdx, [rip + aMessageNotSent]
	lea rdi, [rip + aTooManyMessage]
	cmove rdx, rcx
	cmp al, 16
	cmovne rdi, rdx
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp show_online_notice
.L5a4aa:
	mov r14, qword ptr [r15 + 56]
.L5a4ae:
	mov edx, 16448
	mov rdi, r15
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov word ptr [r15], bx
	mov qword ptr [r15 + 56], r14
	mov r14, qword ptr [rbp - 48]
.L5a4ca:
	mov rcx, qword ptr [rbp - 203]
	mov rdx, qword ptr [rbp - 256]
	mov rax, qword ptr [rbp - 208]
	mov qword ptr [r15 + 25], rcx
	mov qword ptr [r15 + 20], rax
	movzx eax, byte ptr [rdx + r12 + 18]
	mov ecx, 0
	movzx esi, byte ptr [rdx + r12 + 20]
	mov byte ptr [r15 + 5], 1
	cmp al, 7
	cmovae eax, ecx
	movzx ecx, byte ptr [rdx + r12 + 21]
	movzx edx, byte ptr [rdx + r12 + 22]
	shl esi, 16
	mov byte ptr [r15 + 2], al
	shl ecx, 8
	or ecx, esi
	or edx, ecx
	mov dword ptr [r15 + 8], edx
	mov qword ptr [r15 + 48], r14
	lea r15, [rip + online_state_lock]
.L5a52b:
	inc r13
	lea rsi, [rip + online_receive_buffer]
	cmp r13, qword ptr [rbp - 248]
	je .L5a88e
.L5a542:
	lea rax, [4*r13]
	mov qword ptr [rbp - 203], 0
	mov qword ptr [rbp - 208], 0
	lea rdi, [rax + 4*rax]
	movzx eax, byte ptr [rsi + rdi + 24]
	movzx ebx, word ptr [rsi + rdi + 16]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setb cl
	cmp dl, 26
	setb dl
	or dl, cl
	je .L5a720
	mov byte ptr [rbp - 208], al
	movzx eax, byte ptr [rdi + rsi + 25]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setae cl
	cmp dl, 26
	setae dl
	test cl, dl
	jne .L5a720
	mov byte ptr [rbp - 207], al
	movzx eax, byte ptr [rdi + rsi + 26]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setae cl
	cmp dl, 26
	setae dl
	test cl, dl
	jne .L5a720
	mov byte ptr [rbp - 206], al
	movzx eax, byte ptr [rdi + rsi + 27]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setae cl
	cmp dl, 26
	setae dl
	test cl, dl
	jne .L5a720
	mov byte ptr [rbp - 205], al
	movzx eax, byte ptr [rdi + rsi + 28]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setae cl
	cmp dl, 26
	setae dl
	test cl, dl
	jne .L5a720
	mov byte ptr [rbp - 204], al
	movzx eax, byte ptr [rdi + rsi + 29]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setae cl
	cmp dl, 26
	setae dl
	test cl, dl
	jne .L5a720
	mov byte ptr [rbp - 203], al
	movzx eax, byte ptr [rdi + rsi + 30]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setae cl
	cmp dl, 26
	setae dl
	test cl, dl
	jne .L5a720
	mov byte ptr [rbp - 202], al
	movzx eax, byte ptr [rdi + rsi + 31]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setae cl
	cmp dl, 26
	setae dl
	test cl, dl
	jne .L5a720
	mov byte ptr [rbp - 201], al
	movzx eax, byte ptr [rdi + rsi + 32]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setae cl
	cmp dl, 26
	setae dl
	test cl, dl
	jne .L5a720
	mov byte ptr [rbp - 200], al
	movzx eax, byte ptr [rdi + rsi + 33]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setae cl
	cmp dl, 26
	setae dl
	test cl, dl
	jne .L5a720
	mov byte ptr [rbp - 199], al
	movzx eax, byte ptr [rdi + rsi + 34]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setae cl
	cmp dl, 26
	setae dl
	test cl, dl
	jne .L5a720
	mov byte ptr [rbp - 198], al
	movzx eax, byte ptr [rdi + rsi + 35]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setae cl
	cmp dl, 26
	setae dl
	test cl, dl
	jne .L5a720
	mov byte ptr [rbp - 197], al
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5a720:
	mov qword ptr [rbp - 256], rdi
	lea rdi, [rbp - 208]
	call qword ptr [rip + strlen_ptr]
	cmp rax, 12
	je .L5a741
	mov byte ptr [rbp - 208], 0
.L5a741:
	mov eax, 4294967295
	lea rcx, [rip + online_player_data]
	xor r12d, r12d
	jmp .L5a773
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5a760:
	mov eax, r12d
.L5a763:
	inc r12
	add rcx, 16448
	cmp r12, 32
	je .L5a7e0
.L5a773:
	movzx edx, word ptr [rcx]
	cmp dx, bx
	je .L5a7c0
	test dx, dx
	je .L5a7a0
	test eax, eax
	jns .L5a763
	mov rdx, r14
	sub rdx, qword ptr [rcx + 48]
	cmp rdx, 3001
	jae .L5a760
	jmp .L5a763
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5a7a0:
	test eax, eax
	js .L5a760
	mov edx, eax
	imul rdx, rdx, 16448
	cmp word ptr [rdx + r15 + 96], 0
	jne .L5a760
	jmp .L5a763
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5a7c0:
	test bx, bx
	je .L5a52b
	cmp r12, 32
	je .L5a7e9
	jmp .L5a842
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5a7e0:
	test bx, bx
	je .L5a52b
.L5a7e9:
	test eax, eax
	js .L5a52b
	mov r12d, eax
	mov rcx, r15
	imul rax, r12, 16448
	lea r15, [rax + r15 + 96]
	cmp word ptr [rax + rcx + 96], bx
	jne .L5a810
	mov r14, qword ptr [r15 + 56]
	jmp .L5a813
.L5a810:
	xor r14d, r14d
.L5a813:
	mov edx, 16448
	mov rdi, r15
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov word ptr [r15], bx
	mov dword ptr [r15 + 8], 16777215
	mov qword ptr [r15 + 56], r14
	mov r14, qword ptr [rbp - 48]
	mov qword ptr [r15 + 48], r14
	lea r15, [rip + online_state_lock]
.L5a842:
	imul rax, r12, 16448
	mov rcx, r15
	lea r12, [rip + online_receive_buffer]
	cmp byte ptr [rax + rcx + 101], 0
	lea r15, [rax + r15 + 96]
	je .L5a4ca
	lea rdi, [r15 + 20]
	lea rsi, [rbp - 208]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .L5a4ca
	cmp word ptr [r15], bx
	je .L5a4aa
	xor r14d, r14d
	jmp .L5a4ae
.L5a88e:
	mov r14, qword ptr [rip + memset_ptr]
	xor ebx, ebx
	jmp .L5a8b0
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L5a8a0:
	add rbx, 16448
	cmp rbx, 526336
	je .L5a8de
.L5a8b0:
	cmp word ptr [rbx + r15 + 96], 0
	je .L5a8a0
	mov rax, qword ptr [rbp - 48]
	sub rax, qword ptr [rbx + r15 + 144]
	cmp rax, 7001
	jb .L5a8a0
	lea rdi, [rbx + r15 + 96]
	mov edx, 16448
	xor esi, esi
	call r14
	jmp .L5a8a0
.L5a8de:
	lea rdi, [rip + online_state_lock]
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp qword ptr [rip + pthread_mutex_unlock_ptr]
.L5a8fc:
	mov eax, 1987208531
	mov ecx, 7497078
	xor eax, dword ptr [rip + data_411f764]
	xor ecx, dword ptr [rip + roster_packet_counts]
	or ecx, eax
	sete bl
	cmp dword ptr [rip + online_session_status], 2
	jne .L5af62
.L5a924:
	mov eax, dword ptr [rip + online_packet_header]
	cmp eax, dword ptr [rip + data_36c1318]
	jne .L5af62
	test r14w, r14w
	je .L5a95c
	lea rsi, [rip + data_411f764]
	lea rdi, [rbp - 240]
	mov edx, 24
	call sanitize_player_name
	test eax, eax
	je .L5af62
.L5a95c:
	lea rsi, [rip + online_protocol_data_411f77c]
	lea rdi, [rbp - 208]
	mov edx, 159
	call sanitize_chat_name
	test eax, eax
	je .L5af62
	test bl, bl
	je .L5ad38
	mov r14d, dword ptr [rip + chat_message_count]
	lea rdi, [rbp - 208]
	lea eax, [r14 + 1]
	mov dword ptr [rip + chat_message_count], eax
	mov eax, 3435973837
	imul rax, r14
	shr rax, 35
	add eax, eax
	lea eax, [rax + 4*rax]
	sub r14d, eax
	call qword ptr [rip + strlen_ptr]
	mov rbx, rax
	mov eax, dword ptr [rip + realtime_event_stage]
	cmp eax, 8
	jne .L5a9e3
	lea rdi, [rip + online_protocol_data_41b2472]
	lea rsi, [rip + online_protocol_data_41b253b]
	mov edx, 1407
	call qword ptr [rip + memmove_ptr]
	mov eax, 7
.L5a9e3:
	lea ecx, [rax + 1]
	cdqe
	lea rdx, [rip + aS_1]
	lea r8, [rbp - 208]
	mov esi, 201
	imul rax, rax, 201
	mov dword ptr [rip + realtime_event_stage], ecx
	lea rcx, [rip + clock_sample_table]
	lea rdi, [rax + rcx + 599874]
	mov ecx, ebx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	vmovups ymm1, ymmword ptr [rbp - 176]
	mov eax, r14d
	lea rcx, [rip + server_member_list]
	vmovups ymm0, ymmword ptr [rbp - 208]
	vmovups ymm2, ymmword ptr [rbp - 144]
	vmovups ymm3, ymmword ptr [rbp - 112]
	imul rax, rax, 185
	mov dword ptr [rax + rcx + 212], 1987208531
	mov dword ptr [rax + rcx + 215], 7497078
	vmovups ymmword ptr [rax + rcx + 268], ymm1
	vmovups ymm1, ymmword ptr [rbp - 80]
	vmovups ymmword ptr [rax + rcx + 236], ymm0
	vmovups ymmword ptr [rax + rcx + 300], ymm2
	vmovups ymmword ptr [rax + rcx + 332], ymm3
	vmovups ymmword ptr [rax + rcx + 364], ymm1
	mov byte ptr [rax + rcx + 396], 0
	mov eax, dword ptr [rip + notice_queue_read_count]
	mov ecx, dword ptr [rip + notice_queue_write_count]
	mov edx, eax
	sub edx, ecx
	cmp edx, 6
	jb .L5aabc
	inc ecx
	mov dword ptr [rip + notice_queue_write_count], ecx
.L5aabc:
	mov ecx, eax
	mov edx, 2863311531
	mov edi, eax
	inc eax
	mov esi, 256
	imul rdx, rcx
	shr rdx, 34
	add edx, edx
	lea ecx, [rdx + 2*rdx]
	lea rdx, [rip + aColorGreyServe]
	sub edi, ecx
	lea rcx, [rip + online_notice_queue]
	mov byte ptr [rdi + rcx + 1536], 1
	shl edi, 8
	mov dword ptr [rip + notice_queue_read_count], eax
	xor eax, eax
	add rdi, rcx
	lea rcx, [rbp - 208]
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rip + aVi2getherServe_1]
	xor eax, eax
	call log_printf
	jmp .L5af62
.L5ab22:
	movzx eax, byte ptr [rip + account_request_type]
	cmp edi, 35
	sete cl
	cmp al, 32
	setne sil
	xor sil, cl
	je .L5af62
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
	movzx ecx, byte ptr [rip + data_411f75a]
	cmp edi, 35
	jne .L5aeb5
	test ecx, ecx
	jne .L5aee7
	cmp byte ptr [rip + data_411f760], 0
	je .L5aee7
	cmp byte ptr [rip + online_protocol_data_411f76b], 0
	jne .L5aee7
	cmp dword ptr [rip + server_packet_login_data], 1886680168
	jne .L5aee7
	cmp byte ptr [rip + online_protocol_byte_411f7ab], 0
	jne .L5aee7
	mov ecx, 8
	lea rax, [rip + online_receive_buffer]
.L5ac2f:
	movzx esi, byte ptr [rcx + rax + 8]
	test sil, sil
	je .L5ac6c
	lea edi, [rsi - 48]
	cmp dil, 10
	setb dil
	add sil, -65
	cmp sil, 26
	setb sil
	or sil, dil
	cmp sil, 1
	jne .L5ac63
	cmp rcx, 19
	lea rcx, [rcx + 1]
	jb .L5ac2f
.L5ac63:
	test sil, sil
	je .L5aee7
.L5ac6c:
	mov ecx, 20
.L5ac71:
	movzx esi, byte ptr [rcx + rax + 8]
	test sil, sil
	je .L5ac99
	add sil, -33
	cmp sil, 93
	ja .L5ac8f
	cmp rcx, 83
	lea rcx, [rcx + 1]
	jb .L5ac71
.L5ac8f:
	cmp sil, 94
	jae .L5aee7
.L5ac99:
	vmovups ymm0, ymmword ptr [rip + server_packet_login_data]
	mov eax, dword ptr [rip + server_packet_body]
	mov rcx, qword ptr [rip + data_411f760]
	mov edi, 2
	mov byte ptr [rip + online_status_text], 0
	mov dword ptr [rip + int_411e670], eax
	movzx eax, word ptr [rip + roster_packet_sequence]
	mov qword ptr [rip + login_link_code], rcx
	vmovups ymmword ptr [rip + login_qr_data_a], ymm0
	vmovups ymm0, ymmword ptr [rip + server_packet_name_data]
	imul rcx, rax, 1000
	test rax, rax
	mov eax, 300000
	cmovne rax, rcx
	add rax, rdx
	add rdx, 2000
	vmovups ymmword ptr [rip + login_qr_data_b], ymm0
	mov qword ptr [rip + login_code_expires_at], rax
	mov qword ptr [rip + account_poll_at], rdx
	vzeroupper
	call build_login_qr_code
	lea rdi, [rip + aVi2getherLogin]
	xor eax, eax
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp log_printf
.L5ad38:
	mov eax, dword ptr [rip + chat_message_count]
	mov ecx, 3435973837
	vmovaps xmm0, xmmword ptr [rbp - 240]
	lea r8, [rip + server_member_list]
	vmovups ymm1, ymmword ptr [rbp - 176]
	vmovups ymm2, ymmword ptr [rbp - 144]
	vmovups ymm3, ymmword ptr [rbp - 112]
	vmovups ymm4, ymmword ptr [rbp - 80]
	movzx edi, byte ptr [rip + online_protocol_data_411f761]
	imul rcx, rax
	lea edx, [rax + 1]
	mov dword ptr [rip + chat_message_count], edx
	mov rdx, qword ptr [rbp - 224]
	shr rcx, 35
	add ecx, ecx
	lea ecx, [rcx + 4*rcx]
	sub eax, ecx
	movzx ecx, byte ptr [rip + data_411f760]
	imul rsi, rax, 185
	test r14w, r14w
	movzx eax, byte ptr [rip + roster_packet_session]
	vmovups xmmword ptr [rsi + r8 + 212], xmm0
	vmovups ymm0, ymmword ptr [rbp - 208]
	mov qword ptr [rsi + r8 + 228], rdx
	mov edx, dword ptr [rip + notice_queue_read_count]
	vmovups ymmword ptr [rsi + r8 + 268], ymm1
	vmovups ymmword ptr [rsi + r8 + 364], ymm4
	vmovups ymmword ptr [rsi + r8 + 332], ymm3
	vmovups ymmword ptr [rsi + r8 + 300], ymm2
	vmovups ymmword ptr [rsi + r8 + 236], ymm0
	sete byte ptr [rsi + r8 + 396]
	mov esi, dword ptr [rip + notice_queue_write_count]
	mov r8d, edx
	sub r8d, esi
	cmp r8d, 6
	jb .L5ae20
	inc esi
	mov dword ptr [rip + notice_queue_write_count], esi
.L5ae20:
	test r14w, r14w
	mov r8d, edx
	mov r9d, 2863311531
	mov ebx, edx
	sete sil
	imul r9, r8
	inc edx
	inc sil
	shr r9, 34
	add r9d, r9d
	lea r8d, [r9 + 2*r9]
	sub ebx, r8d
	lea r8, [rip + online_notice_queue]
	mov byte ptr [rbx + r8 + 1536], sil
	shl ebx, 8
	mov dword ptr [rip + notice_queue_read_count], edx
	add rbx, r8
	test r14w, r14w
	je .L5af2c
	shl ecx, 16
	shl edi, 8
	or edi, ecx
	or edi, eax
	vzeroupper
	call pick_game_color_name
	mov rcx, rax
	lea rdx, [rip + aColorSSSS]
	lea r8, [rbp - 240]
	lea r9, [rbp - 208]
	mov esi, 256
	mov rdi, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rip + byte_a816a4]
	jmp .L5af54
.L5aeb5:
	dec ecx
	cmp ecx, 4
	ja .L5b12f
	lea rdx, [rip + jpt_5AECE]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	cmp dword ptr [rip + login_state], 2
	jne .L5af62
	mov edi, 3
	jmp .L5a418
.L5aee7:
	xor edi, edi
	call build_login_qr_code
	movzx eax, byte ptr [rip + data_411f75a]
	lea rcx, [rip + aServerBusyTryA]
	lea rdx, [rip + aVi2getherError]
	lea rdi, [rip + aDiscordLoginIs]
	cmp al, 18
	cmove rdx, rcx
	cmp al, 20
	cmovne rdi, rdx
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_online_status_text
.L5af2c:
	lea rdx, [rip + aColorRedVi2get]
	lea rcx, [rbp - 208]
	mov esi, 256
	mov rdi, rbx
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rip + aModeration]
.L5af54:
	lea rdi, [rip + aVi2getherChatL]
.L5af5b:
	xor eax, eax
	call log_printf
.L5af62:
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	lea rdi, [rip + aDiscordLoginFa]
	jmp .L5b13e
	lea rsi, [rip + online_protocol_data_411f778]
	lea rdi, [rbp - 208]
	mov edx, 24
	call sanitize_player_name
	test eax, eax
	jne .L5afb0
	mov dword ptr [rbp - 205], 7497081
	mov dword ptr [rbp - 208], 2036427856
.L5afb0:
	mov rax, qword ptr [rbp - 192]
	vmovaps xmm0, xmmword ptr [rbp - 208]
	vmovups xmm1, xmmword ptr [rip + server_packet_body]
	xor ecx, ecx
	mov qword ptr [rip + online_protocol_long_411e608], rax
	movzx eax, word ptr [rip + online_session_id]
	vmovups xmmword ptr [rip + login_file_record], xmm0
	vmovups xmmword ptr [rip + account_identity_block], xmm1
	mov dword ptr [rip + is_logged_in], 1
	mov dword ptr [rip + data_411e5d8], 0
	mov word ptr [rip + published_session_id], ax
	lea rax, [rip + online_receive_buffer]
.L5b009:
	movzx edx, byte ptr [rcx + rax + 64]
	test dl, dl
	je .L5b05b
	lea esi, [rdx - 97]
	lea edi, [rdx - 48]
	cmp sil, 26
	setb sil
	cmp dil, 10
	setb dil
	or dil, sil
	mov sil, 1
	jne .L5b041
	cmp dl, 95
	sete dil
	cmp dl, 46
	sete sil
	or sil, dil
.L5b041:
	lea rdx, [rcx + 1]
	test sil, sil
	je .L5b053
	cmp rcx, 31
	mov rcx, rdx
	jb .L5b009
.L5b053:
	xor ecx, ecx
	test sil, sil
	cmovne ecx, edx
.L5b05b:
	lea rdi, [rip + account_display_name]
	lea rdx, [rip + aS_1]
	lea r8, [rip + online_protocol_data_411f790]
	mov esi, 33
	xor eax, eax
	xor ebx, ebx
	call qword ptr [rip + snprintf_ptr]
	movzx eax, byte ptr [rip + server_packet_avatar_hash]
	test al, al
	je .L5b159
	lea ecx, [rax - 48]
	cmp cl, 10
	setae cl
	add al, -97
	cmp al, 6
	setae al
	test cl, al
	jne .L5b159
	movzx ecx, byte ptr [rip + server_packet_hash_next]
	test cl, cl
	je .L5b154
	lea eax, [rcx - 48]
	cmp al, 10
	jb .L5b0d4
	add cl, -95
	mov dl, -3
	cmp cl, 8
	setb al
	shr dl, cl
	and dl, al
	cmp dl, 1
	jne .L5b159
.L5b0d4:
	mov ebx, 2
	lea rax, [rip + online_protocol_data_411f7ba]
.L5b0e0:
	movzx ecx, byte ptr [rax]
	test cl, cl
	je .L5b159
	lea edx, [rcx - 97]
	cmp dl, 6
	setb dl
	add cl, -48
	cmp cl, 10
	setb cl
	or cl, dl
	lea rdx, [rbx + 1]
	cmp cl, 1
	jne .L5b110
	inc rax
	cmp rbx, 33
	mov rbx, rdx
	jb .L5b0e0
.L5b110:
	xor ebx, ebx
	test cl, cl
	cmovne ebx, edx
	jmp .L5b159
	cmp al, 34
	lea rax, [rip + aLogInWithDisco_0]
	lea rdi, [rip + aTheCodeExpired]
	cmove rdi, rax
	jmp .L5b13e
.L5b12f:
	cmp al, 34
	jne .L5a409
	lea rdi, [rip + aLogInWithDisco_0]
.L5b13e:
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp reset_discord_login
.L5b154:
	mov ebx, 1
.L5b159:
	lea rdi, [rip + account_avatar_hash]
	lea rdx, [rip + aS_1]
	lea r8, [rip + server_packet_avatar_hash]
	mov esi, 36
	mov ecx, ebx
	xor eax, eax
	xor r14d, r14d
	call qword ptr [rip + snprintf_ptr]
	cmp word ptr [rip + roster_packet_sequence], 0
	mov rax, qword ptr [rip + data_411f760]
	mov qword ptr [rip + account_discord_id], rax
	je .L5b1b1
	xor edi, edi
	call qword ptr [rip + time_ptr]
	movzx ecx, word ptr [rip + roster_packet_sequence]
	imul r14, rcx, 3600
	add r14, rax
.L5b1b1:
	mov qword ptr [rip + data_411e660], r14
	call request_account_avatar
	mov edi, 1
	call save_login_file
	mov edi, 4
	call build_login_qr_code
	cmp byte ptr [rip + data_36c1316], 19
	mov byte ptr [rip + online_status_text], 0
	jne .L5b1ef
	mov byte ptr [rip + data_36c1316], 0
	mov byte ptr [rip + data_36c1336], 0
.L5b1ef:
	lea rdi, [rip + aVi2getherLogge]
	lea rsi, [rbp - 208]
	jmp .L5af5b
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size handle_server_message, . - handle_server_message
.endif

// Builds a realtime packet and remembers its sequence number.
.ifndef FROM_C_build_keepalive_packet
	.section .text.build_keepalive_packet,"ax",@progbits
	.globl build_keepalive_packet
	.type build_keepalive_packet,@function
build_keepalive_packet:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	movzx ebx, word ptr [rip + online_protocol_short_412070c]
	xor r14d, r14d
	mov ecx, 4294967295
	lea rdi, [rbp - 41]
	lea rdx, [rbp - 128]
	lea eax, [rbx + 1]
	mov word ptr [rip + online_protocol_short_412070c], ax
	mov eax, dword ptr [rip + realtime_acknowledged_tick]
	mov dword ptr [rip + keepalive_packet_buffer], eax
	mov word ptr [rip + online_protocol_data_4173c5c], bx
	mov eax, dword ptr [rip + realtime_acknowledge_base]
	test eax, eax
	cmovns ecx, eax
	mov word ptr [rip + online_protocol_data_4173c5e], cx
	mov eax, dword ptr [rip + realtime_acknowledge_bits]
	cmovs eax, r14d
	xor esi, esi
	mov dword ptr [rip + online_protocol_data_4173c60], eax
	mov byte ptr [rip + online_protocol_data_4173c65], 0
	call build_realtime_packet
	mov ecx, dword ptr [rbp - 124]
	mov eax, 1171
	vxorps xmm0, xmm0, xmm0
	movzx r12d, byte ptr [rip + online_protocol_data_4173c65]
	mov qword ptr [rbp - 112], rbx
	mov qword ptr [rbp - 64], 0
	vmovups xmmword ptr [rbp - 96], xmm0
	mov word ptr [rbp - 100], bx
	movzx ebx, byte ptr [rip + reliable_queue_head]
	mov byte ptr [rbp - 98], 1
	sub eax, ecx
	mov edx, eax
	sar edx, 31
	andn eax, edx, eax
	cmp ecx, 1173
	mov ecx, 0
	mov dl, 1
	cmovge eax, r14d
	cmp dword ptr [rbp - 128], -8
	mov qword ptr [rbp - 80], rcx
	mov rcx, qword ptr [rip + reliable_queue_extra]
	mov qword ptr [rbp - 56], rcx
	mov ecx, r12d
	cmovne eax, r14d
	lea r14, [rip + clock_sample_table]
	jmp .L5ca45
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L5ca20:
	mov edx, ecx
.L5ca22:
	cmp qword ptr [rbp - 56], 0
	mov ecx, 1
	mov qword ptr [rbp - 80], rcx
	mov ecx, edx
	mov edx, 0
	setne sil
	test byte ptr [rbp - 68], sil
	je .L5cb88
.L5ca45:
	mov dword ptr [rbp - 68], edx
	test rbx, rbx
	je .L5ca20
	cmp cl, 7
	ja .L5ca20
	xor r15d, r15d
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5ca60:
	movzx edx, word ptr [r14 + 2*r15 + 7674]
	cmp qword ptr [rbp - 56], 0
	movzx edx, word ptr [r14 + 2*rdx + 9124]
	je .L5cac4
	movzx esi, byte ptr [r15 + r14 + 7770]
	xor edi, edi
	test sil, sil
	sete dil
	cmp dword ptr [rbp - 80], edi
	je .L5cb63
	cmp eax, edx
	jl .L5cb63
	mov rdi, qword ptr [rbp - 56]
	sub rdi, qword ptr [r14 + 8*r15 + 7800]
	cmp sil, 3
	mov esi, 100000
	mov r9d, 15000
	cmovb rsi, r9
	cmp rdi, rsi
	jb .L5cb63
.L5cac4:
	mov r13d, eax
	sub r13d, edx
	jl .L5ca20
	movzx eax, byte ptr [r15 + r14 + 7770]
	mov rdx, qword ptr [rbp - 64]
	cmp al, 3
	movzx ecx, dl
	adc al, 0
	inc dl
	mov byte ptr [r15 + r14 + 7770], al
	mov qword ptr [rbp - 64], rdx
	mov edx, 816
	mov rax, qword ptr [rip + reliable_queue_extra]
	mov qword ptr [r14 + 8*r15 + 7800], rax
	mov qword ptr [rbp - 56], rax
	movzx eax, word ptr [r14 + 2*r15 + 7722]
	mov word ptr [rbp + 2*rcx - 96], ax
	movzx ecx, byte ptr [rip + online_protocol_data_4173c65]
	lea r12d, [rcx + 1]
	mov word ptr [r14 + 2*rcx + 343862], ax
	imul rcx, rcx, 816
	mov byte ptr [rip + online_protocol_data_4173c65], r12b
	movzx eax, word ptr [r14 + 2*r15 + 7674]
	lea rdi, [rcx + r14 + 343880]
	imul rax, rax, 816
	lea rsi, [rax + r14 + 9688]
	call qword ptr [rip + memcpy_ptr]
	mov eax, r13d
.L5cb63:
	inc r15
	cmp r15, rbx
	jae .L5cb80
	mov ecx, r12d
	mov edx, r12d
	cmp r12b, 8
	jb .L5ca60
	jmp .L5ca22
.L5cb80:
	mov edx, r12d
	jmp .L5ca22
.L5cb88:
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rbp - 97], al
	movzx eax, byte ptr [rbp - 112]
	vmovups xmm0, xmmword ptr [rbp - 100]
	mov ecx, dword ptr [rbp - 84]
	lea rax, [rax + 4*rax]
	mov dword ptr [r14 + 4*rax + 2568], ecx
	vmovups xmmword ptr [r14 + 4*rax + 2552], xmm0
	inc qword ptr [rip + online_protocol_long_4173b88]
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
	.size build_keepalive_packet, . - build_keepalive_packet
.endif

// Serialises players, events and entities into an outgoing realtime packet.
.ifndef FROM_C_build_realtime_packet
	.section .text.build_realtime_packet,"ax",@progbits
	.globl build_realtime_packet
	.type build_realtime_packet,@function
build_realtime_packet:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rdx], xmm0
	cmp byte ptr [rip + online_protocol_data_4173c65], 9
	jb .L5cbf8
	lea rax, [rip + aTooManyReliabl]
	mov dword ptr [rdx], 4294967290
	mov qword ptr [rdx + 8], rax
	mov eax, 4294967290
	ret
.L5cbf8:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov qword ptr [rbp - 64], rdi
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [rbp - 120], rdx
	cmp rsi, 4
	jb .L5cc2b
	mov dword ptr [rdi], 810964562
	cmp rsi, 5
	ja .L5ce96
.L5cc2b:
	mov qword ptr [rbp - 48], 6
.L5cc33:
	mov qword ptr [rbp - 48], 12
.L5cc3b:
	movzx ecx, byte ptr [rip + online_protocol_data_4173c65]
	mov rax, rsi
	mov qword ptr [rbp - 96], rdi
	mov qword ptr [rbp - 48], 20
	mov qword ptr [rbp - 72], rsi
	test cl, cl
	je .L5cd40
	mov rax, qword ptr [rbp - 72]
	cmp rax, 20
	ja .L5cc71
	mov qword ptr [rbp - 48], 21
	jmp .L5cc8d
.L5cc71:
	mov rdx, qword ptr [rbp - 96]
	mov byte ptr [rdx + 20], cl
	mov qword ptr [rbp - 48], 21
	cmp byte ptr [rip + online_protocol_data_4173c65], 0
	je .L5cd40
.L5cc8d:
	mov rax, qword ptr [rbp - 72]
	xor ebx, ebx
	lea r13, [rip + clock_sample_table]
	xor r14d, r14d
	jmp .L5ccba
	nop
.L5cca0:
	movzx ecx, byte ptr [rip + online_protocol_data_4173c65]
	inc r14
	add rbx, 816
	cmp r14, rcx
	jae .L5cd40
.L5ccba:
	mov rcx, qword ptr [rbp - 48]
	lea r15, [rcx + 2]
	cmp r15, rax
	ja .L5cce4
	movzx eax, word ptr [r13 + 2*r14 + 343862]
	mov rdx, qword ptr [rbp - 64]
	mov word ptr [rdx + rcx], ax
	mov r15, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add r15, 2
.L5cce4:
	lea r12, [r15 + 2]
	mov qword ptr [rbp - 48], r15
	mov rcx, r12
	cmp r12, rax
	ja .L5cd07
	mov rax, qword ptr [rbp - 64]
	mov word ptr [rax + r15], 0
	mov rcx, qword ptr [rbp - 48]
	add rcx, 2
.L5cd07:
	lea rsi, [rbx + r13 + 343880]
	lea rdi, [rbp - 64]
	mov qword ptr [rbp - 48], rcx
	call encode_realtime_event
	mov rax, qword ptr [rbp - 56]
	cmp r12, rax
	ja .L5cca0
	mov ecx, dword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 96]
	sub ecx, r15d
	add ecx, -2
	mov word ptr [rdx + r15], cx
	jmp .L5cca0
.L5cd40:
	movzx ecx, byte ptr [rip + data_4173c64]
	dec ecx
	cmp ecx, 14
	ja .L5dd0a
	lea rdx, [rip + jpt_5CD60]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	movzx ecx, byte ptr [rip + realtime_join_name]
	mov r15d, 24
	cmp rcx, 24
	cmovb r15, rcx
	jbe .L5cd95
	lea rdx, [rip + clock_sample_table]
.L5cd80:
	cmp byte ptr [r15 + rdx + 350409], -65
	jg .L5cd95
	dec r15
	je .L5cd95
	cmp r15, rcx
	jb .L5cd80
.L5cd95:
	mov rcx, qword ptr [rbp - 48]
	lea rdi, [rcx + 1]
	cmp rdi, rax
	ja .L5cdb5
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rax + rcx], r15b
	mov rdi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	inc rdi
.L5cdb5:
	lea rcx, [rdi + r15]
	mov qword ptr [rbp - 48], rdi
	cmp rcx, rax
	ja .L5cde1
	add rdi, qword ptr [rbp - 64]
	lea rsi, [rip + online_protocol_data_41755f9]
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	add r15, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	mov rcx, r15
.L5cde1:
	lea rdx, [rcx + 32]
	cmp rdx, rax
	ja .L5cdfb
	vmovups ymm0, ymmword ptr [rip + online_protocol_data_4175612]
	mov rsi, qword ptr [rbp - 64]
	vmovups ymmword ptr [rsi + rcx], ymm0
.L5cdfb:
	add rcx, 34
	mov qword ptr [rbp - 48], rdx
	cmp rcx, rax
	ja .L5ce23
	movzx eax, word ptr [rip + online_protocol_data_4175632]
	mov rcx, qword ptr [rbp - 64]
	mov word ptr [rcx + rdx], ax
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rcx, 2
.L5ce23:
	lea rdx, [rcx + 2]
	mov qword ptr [rbp - 48], rcx
	cmp rdx, rax
	ja .L5ce4b
	movzx eax, word ptr [rip + realtime_packet_field]
	mov rdx, qword ptr [rbp - 64]
	mov word ptr [rdx + rcx], ax
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 2
.L5ce4b:
	lea rcx, [rdx + 2]
	mov qword ptr [rbp - 48], rdx
	cmp rcx, rax
	ja .L5ce73
	movzx eax, word ptr [rip + online_protocol_data_4175636]
	mov rcx, qword ptr [rbp - 64]
	mov word ptr [rcx + rdx], ax
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rcx, 2
.L5ce73:
	lea rdx, [rcx + 32]
	cmp rdx, rax
	ja .L5ce8d
	vmovups ymm0, ymmword ptr [rip + online_protocol_data_4175638]
	mov rax, qword ptr [rbp - 64]
	vmovups ymmword ptr [rax + rcx], ymm0
.L5ce8d:
	mov qword ptr [rbp - 48], rdx
	jmp .L5dd0a
.L5ce96:
	mov word ptr [rdi + 4], 0
	cmp rsi, 6
	je .L5cc33
	movzx eax, byte ptr [rip + data_4173c64]
	mov byte ptr [rdi + 6], al
	cmp rsi, 8
	jb .L5cc33
	cmp byte ptr [rip + online_protocol_data_4173c65], 0
	setne byte ptr [rdi + 7]
	cmp rsi, 11
	jbe .L5cc33
	mov eax, dword ptr [rip + keepalive_packet_buffer]
	mov dword ptr [rdi + 8], eax
	cmp rsi, 14
	jb .L5cc3b
	movzx eax, word ptr [rip + online_protocol_data_4173c5c]
	mov word ptr [rdi + 12], ax
	cmp rsi, 16
	jb .L5cc3b
	movzx eax, word ptr [rip + online_protocol_data_4173c5e]
	mov word ptr [rdi + 14], ax
	cmp rsi, 20
	jb .L5cc3b
	mov eax, dword ptr [rip + online_protocol_data_4173c60]
	mov dword ptr [rdi + 16], eax
	jmp .L5cc3b
	mov esi, dword ptr [rip + data_4175600]
	mov r8, qword ptr [rbp - 48]
	mov rcx, qword ptr [rip + realtime_join_name]
	mov edx, 31
	cmp sil, 31
	lea rdi, [r8 + 4]
	cmovb edx, esi
	cmp rdi, rax
	ja .L5cf54
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + r8], ecx
	mov rdi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdi, 4
.L5cf54:
	lea r8, [rdi + 4]
	mov qword ptr [rbp - 48], rdi
	cmp r8, rax
	ja .L5cf78
	mov rax, qword ptr [rbp - 64]
	shr rcx, 32
	mov dword ptr [rax + rdi], ecx
	mov r8, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add r8, 4
.L5cf78:
	lea rcx, [r8 + 1]
	mov qword ptr [rbp - 48], r8
	cmp rcx, rax
	ja .L5cf94
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rax + r8], dl
	mov rcx, qword ptr [rbp - 48]
	inc rcx
.L5cf94:
	mov qword ptr [rbp - 48], rcx
	test sil, sil
	je .L5dd0a
	vbroadcastss xmm0, dword ptr [rip + int_aee1b8]
	movzx eax, dl
	xor r12d, r12d
	lea r13, [rip + clock_sample_table]
	xor ebx, ebx
	shl eax, 6
	mov qword ptr [rbp - 96], rax
	vmovaps xmmword ptr [rbp - 112], xmm0
	jmp .L5cfe2
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5cfd0:
	add rbx, 64
	mov qword ptr [rbp - 48], rcx
	cmp qword ptr [rbp - 96], rbx
	je .L5dd0a
.L5cfe2:
	vmovsd xmm1, qword ptr [rbx + r13 + 350464]
	test byte ptr [rbx + r13 + 350484], 8
	jne .L5d000
	xor r15d, r15d
	jmp .L5d052
	.byte 0x0f,0x1f,0x40,0x00
.L5d000:
	vandps xmm0, xmm1, xmmword ptr [rbp - 112]
	vbroadcastss xmm2, dword ptr [rip + online_protocol_int_aeddc8]
	vextractps eax, xmm1, 0
	vextractps r15d, xmm1, 1
	shl r15d, 12
	and eax, 4095
	and r15d, 16773120
	or r15d, eax
	vcmpltps xmm0, xmm0, xmm2
	vblendvps xmm0, xmm1, xmm2, xmm0
	vbroadcastss xmm1, dword ptr [rip + online_protocol_int_aedb70]
	vandps xmm0, xmm0, xmm1
	vbroadcastss xmm1, dword ptr [rip + online_protocol_int_aee24c]
	vorps xmm1, xmm0, xmm1
.L5d052:
	vmovsd xmm3, qword ptr [rbx + r13 + 350432]
	vmovsd xmm2, qword ptr [rbx + r13 + 350440]
	vmovsd xmm0, qword ptr [rbx + r13 + 350448]
	mov rax, qword ptr [rbp - 56]
	lea rdx, [rcx + 2]
	cmp rdx, rax
	ja .L5d09a
	movzx eax, word ptr [rbx + r13 + 350424]
	mov rdx, qword ptr [rbp - 64]
	mov word ptr [rdx + rcx], ax
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 2
.L5d09a:
	lea rcx, [rdx + 1]
	mov qword ptr [rbp - 48], rdx
	cmp rcx, rax
	ja .L5d0d3
	movzx eax, byte ptr [rbx + r13 + 350426]
	movzx ecx, byte ptr [rbx + r13 + 350484]
	mov rsi, qword ptr [rbp - 64]
	shl al, 7
	and cl, 127
	or cl, al
	mov byte ptr [rsi + rdx], cl
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	inc rcx
.L5d0d3:
	lea rdx, [rcx + 4]
	mov qword ptr [rbp - 48], rcx
	cmp rdx, rax
	ja .L5d0fb
	mov eax, dword ptr [rbx + r13 + 350428]
	mov rdx, qword ptr [rbp - 64]
	mov dword ptr [rdx + rcx], eax
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 4
.L5d0fb:
	lea rcx, [rdx + 4]
	mov qword ptr [rbp - 48], rdx
	cmp rcx, rax
	ja .L5d121
	mov rax, qword ptr [rbp - 64]
	vcvtsd2ss xmm3, xmm3, xmm3
	vmovss dword ptr [rax + rdx], xmm3
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rcx, 4
.L5d121:
	lea rdx, [rcx + 4]
	mov qword ptr [rbp - 48], rcx
	cmp rdx, rax
	ja .L5d147
	mov rax, qword ptr [rbp - 64]
	vcvtsd2ss xmm2, xmm2, xmm2
	vmovss dword ptr [rax + rcx], xmm2
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 4
.L5d147:
	lea r14, [rdx + 4]
	mov qword ptr [rbp - 48], rdx
	cmp r14, rax
	ja .L5d169
	mov rax, qword ptr [rbp - 64]
	vcvtsd2ss xmm0, xmm0, xmm0
	vmovss dword ptr [rax + rdx], xmm0
	mov r14, qword ptr [rbp - 48]
	add r14, 4
.L5d169:
	vcvtss2sd xmm0, xmm1, xmm1
	vmovshdup xmm1, xmm1
	mov qword ptr [rbp - 48], r14
	vcvtss2sd xmm1, xmm1, xmm1
	call qword ptr [rip + atan2_ptr]
	vaddsd xmm0, xmm0, xmm0
	vcvtsd2ss xmm0, xmm0, xmm0
	vmovd eax, xmm0
	and eax, 2147483647
	cmp eax, 2139095039
	jle .L5d1a0
	xor ecx, ecx
	jmp .L5d1fe
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L5d1a0:
	vmovss xmm1, dword ptr [rip + int_aeda20]
	call qword ptr [rip + fmodf_ptr]
	vmovss xmm3, dword ptr [rip + int_aeda20]
	vxorps xmm2, xmm2, xmm2
	vcmpltss xmm2, xmm0, xmm2
	vaddss xmm1, xmm0, xmm3
	vblendvps xmm0, xmm0, xmm1, xmm2
	vbroadcastss xmm1, dword ptr [rip + int_aede0c]
	vbroadcastss xmm2, dword ptr [rip + online_protocol_int_aedc78]
	vdivss xmm0, xmm0, xmm3
	vmulss xmm0, xmm0, dword ptr [rip + online_protocol_int_aedb3c]
	vandps xmm1, xmm0, xmm1
	vorps xmm1, xmm1, xmm2
	vaddss xmm0, xmm0, xmm1
	vroundss xmm0, xmm0, xmm0, 11
	vcvttss2si rcx, xmm0
.L5d1fe:
	vmovsd xmm2, qword ptr [rip + long_aee9c8]
	vmovsd xmm3, qword ptr [rip + long_aee9c0]
	vmovsd xmm4, qword ptr [rip + online_protocol_long_aee668]
	mov rax, qword ptr [rbp - 56]
	lea rdx, [r14 + 2]
	cmp rdx, rax
	ja .L5d238
	mov rax, qword ptr [rbp - 64]
	mov word ptr [rax + r14], cx
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 2
.L5d238:
	lea rcx, [rdx + 3]
	mov qword ptr [rbp - 48], rdx
	cmp rcx, rax
	ja .L5d26a
	mov rcx, qword ptr [rbp - 64]
	mov esi, r15d
	mov eax, r15d
	shr esi, 16
	mov byte ptr [rcx + rdx], al
	mov byte ptr [rcx + rdx + 1], ah
	mov byte ptr [rcx + rdx + 2], sil
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rcx, 3
.L5d26a:
	lea rdx, [rcx + 3]
	mov qword ptr [rbp - 48], rcx
	cmp rdx, rax
	ja .L5d2d2
	vmovss xmm0, dword ptr [rbx + r13 + 350456]
	mov rdx, qword ptr [rbp - 64]
	vroundss xmm1, xmm0, xmm0, 11
	vcvttss2si rax, xmm0
	vucomiss xmm1, xmm0
	vmovss xmm1, dword ptr [rip + online_protocol_int_aedc30]
	cmovne eax, r12d
	cmovp eax, r12d
	vucomiss xmm1, xmm0
	vxorps xmm1, xmm1, xmm1
	cmovbe eax, r12d
	vucomiss xmm0, xmm1
	cmovb eax, r12d
	mov byte ptr [rdx + rcx], al
	mov byte ptr [rdx + rcx + 1], ah
	shr eax, 16
	mov byte ptr [rdx + rcx + 2], al
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 3
.L5d2d2:
	lea rcx, [rdx + 3]
	mov qword ptr [rbp - 48], rdx
	cmp rcx, rax
	ja .L5d336
	vmovss xmm0, dword ptr [rbx + r13 + 350460]
	mov rcx, qword ptr [rbp - 64]
	vroundss xmm1, xmm0, xmm0, 11
	vcvttss2si rax, xmm0
	vucomiss xmm1, xmm0
	vmovss xmm1, dword ptr [rip + online_protocol_int_aedc30]
	cmovne eax, r12d
	cmovp eax, r12d
	vucomiss xmm1, xmm0
	vxorps xmm1, xmm1, xmm1
	cmovbe eax, r12d
	vucomiss xmm0, xmm1
	cmovb eax, r12d
	mov byte ptr [rcx + rdx], al
	mov byte ptr [rcx + rdx + 1], ah
	shr eax, 16
	mov byte ptr [rcx + rdx + 2], al
	mov rcx, qword ptr [rbp - 48]
	add rcx, 3
.L5d336:
	vmovss xmm0, dword ptr [rbx + r13 + 350472]
	mov dx, 32767
	mov qword ptr [rbp - 48], rcx
	vcvtss2sd xmm0, xmm0, xmm0
	vfmadd213sd xmm0, xmm2, xmm3
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm0, xmm4
	jae .L5d37c
	vmovsd xmm1, qword ptr [rip + online_protocol_long_aee7e0]
	mov dx, 32769
	vucomisd xmm1, xmm0
	jae .L5d37c
	vcmpordsd xmm1, xmm0, xmm0
	vandpd xmm0, xmm1, xmm0
	vcvttsd2si edx, xmm0
.L5d37c:
	lea rax, [rcx + 2]
	cmp rax, qword ptr [rbp - 56]
	ja .L5d396
	mov rax, qword ptr [rbp - 64]
	mov word ptr [rax + rcx], dx
	mov rax, qword ptr [rbp - 48]
	add rax, 2
.L5d396:
	vmovss xmm0, dword ptr [rbx + r13 + 350476]
	mov cx, 32767
	mov qword ptr [rbp - 48], rax
	vcvtss2sd xmm0, xmm0, xmm0
	vfmadd213sd xmm0, xmm2, xmm3
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm0, xmm4
	jae .L5d3dc
	vmovsd xmm1, qword ptr [rip + online_protocol_long_aee7e0]
	mov cx, 32769
	vucomisd xmm1, xmm0
	jae .L5d3dc
	vcmpordsd xmm1, xmm0, xmm0
	vandpd xmm0, xmm1, xmm0
	vcvttsd2si ecx, xmm0
.L5d3dc:
	lea rdx, [rax + 2]
	cmp rdx, qword ptr [rbp - 56]
	ja .L5d3f6
	mov rdx, qword ptr [rbp - 64]
	mov word ptr [rdx + rax], cx
	mov rdx, qword ptr [rbp - 48]
	add rdx, 2
.L5d3f6:
	vmovss xmm0, dword ptr [rbx + r13 + 350480]
	mov ax, 32767
	mov qword ptr [rbp - 48], rdx
	vcvtss2sd xmm0, xmm0, xmm0
	vfmadd213sd xmm0, xmm2, xmm3
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm0, xmm4
	jae .L5d43c
	vmovsd xmm1, qword ptr [rip + online_protocol_long_aee7e0]
	mov ax, 32769
	vucomisd xmm1, xmm0
	jae .L5d43c
	vcmpordsd xmm1, xmm0, xmm0
	vandpd xmm0, xmm1, xmm0
	vcvttsd2si eax, xmm0
.L5d43c:
	lea rcx, [rdx + 2]
	cmp rcx, qword ptr [rbp - 56]
	ja .L5cfd0
	mov rcx, qword ptr [rbp - 64]
	mov word ptr [rcx + rdx], ax
	mov rcx, qword ptr [rbp - 48]
	add rcx, 2
	jmp .L5cfd0
	mov edx, dword ptr [rip + realtime_payload_length]
	mov ecx, 960
	cmp dx, 960
	cmovb ecx, edx
	mov rdx, qword ptr [rbp - 48]
	lea rdi, [rdx + 1]
	cmp rdi, rax
	ja .L5d498
	movzx eax, byte ptr [rip + realtime_join_name]
	mov rsi, qword ptr [rbp - 64]
	mov byte ptr [rsi + rdx], al
	mov rdi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	inc rdi
.L5d498:
	mov rdx, qword ptr [rip + data_4175600]
	lea rsi, [rdi + 4]
	mov qword ptr [rbp - 48], rdi
	cmp rsi, rax
	ja .L5d4bf
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + rdi], edx
	mov rsi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rsi, 4
.L5d4bf:
	lea r8, [rsi + 4]
	mov qword ptr [rbp - 48], rsi
	cmp r8, rax
	ja .L5d4e3
	mov rax, qword ptr [rbp - 64]
	shr rdx, 32
	mov dword ptr [rax + rsi], edx
	mov r8, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add r8, 4
.L5d4e3:
	lea rdi, [r8 + 2]
	mov qword ptr [rbp - 48], r8
	cmp rdi, rax
	ja .L5d505
	mov rax, qword ptr [rbp - 64]
	mov word ptr [rax + r8], cx
	mov rdi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdi, 2
.L5d505:
	movzx r15d, cx
	mov qword ptr [rbp - 48], rdi
	lea rcx, [rdi + r15]
	cmp rcx, rax
	ja .L5dd06
	add rdi, qword ptr [rbp - 64]
	lea rsi, [rip + data_417560a]
	jmp .L5daa1
	mov rsi, qword ptr [rbp - 48]
	mov rcx, qword ptr [rip + realtime_join_name]
	lea rdx, [rsi + 4]
	cmp rdx, rax
	ja .L5d551
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + rsi], ecx
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 4
.L5d551:
	lea rsi, [rdx + 4]
	mov qword ptr [rbp - 48], rdx
	cmp rsi, rax
	ja .L5d571
	mov rax, qword ptr [rbp - 64]
	shr rcx, 32
	mov dword ptr [rax + rdx], ecx
	mov rsi, qword ptr [rbp - 48]
	add rsi, 4
.L5d571:
	mov qword ptr [rbp - 48], rsi
	lea rsi, [rip + data_4175600]
	lea rdi, [rbp - 64]
	call encode_entity_state
	jmp .L5dd0a
	mov rsi, qword ptr [rbp - 48]
	movzx edx, byte ptr [rip + realtime_join_name]
	lea rcx, [rsi + 1]
	cmp rcx, rax
	ja .L5d5ac
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rax + rsi], dl
	mov rcx, qword ptr [rbp - 48]
	inc rcx
.L5d5ac:
	mov qword ptr [rbp - 48], rcx
	test dl, dl
	je .L5dd0a
	mov r13, qword ptr [rip + memcpy_ptr]
	lea rbx, [rip + realtime_payload_length]
	xor r12d, r12d
	lea r14, [rip + clock_sample_table]
.L5d5d0:
	mov rax, qword ptr [rbp - 56]
	lea rdx, [rcx + 1]
	cmp rdx, rax
	ja .L5d5f3
	movzx eax, byte ptr [rbx - 8]
	mov rdx, qword ptr [rbp - 64]
	mov byte ptr [rdx + rcx], al
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	inc rdx
.L5d5f3:
	mov rcx, qword ptr [rbx]
	lea rsi, [rdx + 4]
	mov qword ptr [rbp - 48], rdx
	cmp rsi, rax
	ja .L5d616
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + rdx], ecx
	mov rsi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rsi, 4
.L5d616:
	lea rdx, [rsi + 4]
	mov qword ptr [rbp - 48], rsi
	cmp rdx, rax
	ja .L5d63a
	mov rax, qword ptr [rbp - 64]
	shr rcx, 32
	mov dword ptr [rax + rsi], ecx
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 4
.L5d63a:
	lea rdi, [rdx + 2]
	mov qword ptr [rbp - 48], rdx
	cmp rdi, rax
	ja .L5d65f
	movzx eax, word ptr [rbx - 4]
	mov rcx, qword ptr [rbp - 64]
	mov word ptr [rcx + rdx], ax
	mov rdi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdi, 2
.L5d65f:
	movzx r15d, word ptr [rbx - 4]
	mov qword ptr [rbp - 48], rdi
	lea rcx, [rdi + r15]
	cmp rcx, rax
	ja .L5d68e
	movzx eax, word ptr [rbx - 6]
	add rdi, qword ptr [rbp - 64]
	mov rdx, r15
	lea rsi, [rax + r14 + 350672]
	call r13
	add r15, qword ptr [rbp - 48]
	mov rcx, r15
.L5d68e:
	movzx edx, byte ptr [rip + realtime_join_name]
	lea rax, [r12 + 1]
	mov qword ptr [rbp - 48], rcx
	cmp rax, rdx
	jae .L5dd0a
	add rbx, 16
	cmp r12, 15
	mov r12, rax
	jb .L5d5d0
	jmp .L5dd0a
	mov rsi, qword ptr [rbp - 48]
	mov rcx, qword ptr [rip + realtime_join_name]
	lea rdx, [rsi + 4]
	cmp rdx, rax
	ja .L5d6e4
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + rsi], ecx
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 4
.L5d6e4:
	lea rsi, [rdx + 4]
	mov qword ptr [rbp - 48], rdx
	cmp rsi, rax
	ja .L5d708
	mov rax, qword ptr [rbp - 64]
	shr rcx, 32
	mov dword ptr [rax + rdx], ecx
	mov rsi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rsi, 4
.L5d708:
	movzx ecx, byte ptr [rip + data_4175600]
	lea rdx, [rsi + 1]
	mov qword ptr [rbp - 48], rsi
	cmp rdx, rax
	ja .L5d72a
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rax + rsi], cl
	mov rdx, qword ptr [rbp - 48]
	inc rdx
.L5d72a:
	mov qword ptr [rbp - 48], rdx
	test cl, cl
	je .L5dd0a
	lea r15, [rip + online_protocol_data_4175610]
	xor ebx, ebx
	lea r12, [rbp - 64]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5d750:
	mov rdx, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	lea rax, [rdx + 1]
	cmp rax, rcx
	ja .L5d778
	movzx eax, byte ptr [r15 - 8]
	mov rcx, qword ptr [rbp - 64]
	mov byte ptr [rcx + rdx], al
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	inc rax
.L5d778:
	lea rdx, [rax + 2]
	mov qword ptr [rbp - 48], rax
	cmp rdx, rcx
	ja .L5d79a
	movzx ecx, word ptr [r15 - 6]
	mov rdx, qword ptr [rbp - 64]
	mov word ptr [rdx + rax], cx
	mov rdx, qword ptr [rbp - 48]
	add rdx, 2
.L5d79a:
	mov rdi, r12
	mov rsi, r15
	mov qword ptr [rbp - 48], rdx
	call encode_entity_state
	movzx eax, byte ptr [rip + data_4175600]
	lea rcx, [rbx + 1]
	cmp rcx, rax
	jae .L5d7c9
	add r15, 160
	cmp rbx, 19
	mov rbx, rcx
	jb .L5d750
.L5d7c9:
	cmp al, 20
	jbe .L5dd0a
	mov qword ptr [rbp - 48], 1173
	jmp .L5dd0a
	mov rsi, qword ptr [rbp - 48]
	mov rcx, qword ptr [rip + realtime_join_name]
	lea rdx, [rsi + 4]
	cmp rdx, rax
	ja .L5d805
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + rsi], ecx
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 4
.L5d805:
	lea rsi, [rdx + 4]
	mov qword ptr [rbp - 48], rdx
	cmp rsi, rax
	ja .L5d829
	mov rax, qword ptr [rbp - 64]
	shr rcx, 32
	mov dword ptr [rax + rdx], ecx
	mov rsi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rsi, 4
.L5d829:
	movzx edx, byte ptr [rip + data_4175600]
	lea rcx, [rsi + 1]
	mov qword ptr [rbp - 48], rsi
	cmp rcx, rax
	ja .L5d84b
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rax + rsi], dl
	mov rcx, qword ptr [rbp - 48]
	inc rcx
.L5d84b:
	mov qword ptr [rbp - 48], rcx
	test dl, dl
	je .L5dd0a
	vbroadcastss xmm0, dword ptr [rip + int_aede0c]
	vbroadcastss xmm1, dword ptr [rip + online_protocol_int_aedc78]
	mov r15, qword ptr [rip + fmodf_ptr]
	lea rbx, [rip + int_4175614]
	xor r12d, r12d
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovaps xmmword ptr [rbp - 112], xmm1
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5d890:
	mov rdx, qword ptr [rbp - 56]
	lea rax, [rcx + 1]
	cmp rax, rdx
	ja .L5d8b3
	movzx eax, byte ptr [rbx - 16]
	mov rdx, qword ptr [rbp - 64]
	mov byte ptr [rdx + rcx], al
	mov rax, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 56]
	inc rax
.L5d8b3:
	lea r14, [rax + 1]
	mov qword ptr [rbp - 48], rax
	cmp r14, rdx
	ja .L5d8d2
	movzx ecx, byte ptr [rbx - 15]
	mov rdx, qword ptr [rbp - 64]
	mov byte ptr [rdx + rax], cl
	mov r14, qword ptr [rbp - 48]
	inc r14
.L5d8d2:
	vmovd xmm0, dword ptr [rbx - 12]
	mov qword ptr [rbp - 48], r14
	vmovd eax, xmm0
	and eax, 2147483647
	cmp eax, 2139095039
	jle .L5d8f0
	xor edx, edx
	jmp .L5d93b
	nop
.L5d8f0:
	vmovss xmm1, dword ptr [rip + int_aeda20]
	call r15
	vmovss xmm3, dword ptr [rip + int_aeda20]
	vxorps xmm2, xmm2, xmm2
	vcmpltss xmm2, xmm0, xmm2
	vaddss xmm1, xmm0, xmm3
	vblendvps xmm0, xmm0, xmm1, xmm2
	vdivss xmm0, xmm0, xmm3
	vmulss xmm0, xmm0, dword ptr [rip + online_protocol_int_aedb3c]
	vandps xmm1, xmm0, xmmword ptr [rbp - 96]
	vorps xmm1, xmm1, xmmword ptr [rbp - 112]
	vaddss xmm0, xmm0, xmm1
	vroundss xmm0, xmm0, xmm0, 11
	vcvttss2si rdx, xmm0
.L5d93b:
	mov rax, qword ptr [rbp - 56]
	lea rcx, [r14 + 2]
	cmp rcx, rax
	ja .L5d95d
	mov rax, qword ptr [rbp - 64]
	mov word ptr [rax + r14], dx
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rcx, 2
.L5d95d:
	lea rdx, [rcx + 4]
	mov qword ptr [rbp - 48], rcx
	cmp rdx, rax
	ja .L5d984
	vmovss xmm0, dword ptr [rbx - 8]
	mov rax, qword ptr [rbp - 64]
	vmovss dword ptr [rax + rcx], xmm0
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 4
.L5d984:
	lea rsi, [rdx + 4]
	mov qword ptr [rbp - 48], rdx
	cmp rsi, rax
	ja .L5d9ab
	vmovss xmm0, dword ptr [rbx - 4]
	mov rax, qword ptr [rbp - 64]
	vmovss dword ptr [rax + rdx], xmm0
	mov rsi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rsi, 4
.L5d9ab:
	lea rcx, [rsi + 4]
	mov qword ptr [rbp - 48], rsi
	cmp rcx, rax
	ja .L5d9cd
	vmovss xmm0, dword ptr [rbx]
	mov rax, qword ptr [rbp - 64]
	vmovss dword ptr [rax + rsi], xmm0
	mov rcx, qword ptr [rbp - 48]
	add rcx, 4
.L5d9cd:
	movzx edx, byte ptr [rip + data_4175600]
	lea rax, [r12 + 1]
	mov qword ptr [rbp - 48], rcx
	cmp rax, rdx
	jae .L5dd0a
	add rbx, 20
	cmp r12, 63
	mov r12, rax
	jb .L5d890
	jmp .L5dd0a
	mov rdx, qword ptr [rbp - 48]
	lea rcx, [rdx + 1]
	cmp rcx, rax
	ja .L5da1e
	movzx eax, byte ptr [rip + realtime_join_name]
	mov rcx, qword ptr [rbp - 64]
	mov byte ptr [rcx + rdx], al
	mov rcx, qword ptr [rbp - 48]
	inc rcx
.L5da1e:
	movzx eax, byte ptr [rip + online_protocol_data_41755f9]
	mov qword ptr [rbp - 48], rcx
	mov r15d, 200
	cmp rax, 200
	cmovb r15, rax
	jbe .L5da65
	lea rdx, [rip + clock_sample_table]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5da50:
	cmp byte ptr [r15 + rdx + 350410], -65
	jg .L5da65
	dec r15
	je .L5da65
	cmp r15, rax
	jb .L5da50
.L5da65:
	mov rax, qword ptr [rbp - 56]
	lea rdi, [rcx + 1]
	cmp rdi, rax
	ja .L5da85
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rax + rcx], r15b
	mov rdi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	inc rdi
.L5da85:
	lea rcx, [rdi + r15]
	mov qword ptr [rbp - 48], rdi
	cmp rcx, rax
	ja .L5dd06
	add rdi, qword ptr [rbp - 64]
	lea rsi, [rip + online_protocol_data_41755fa]
.L5daa1:
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	add r15, qword ptr [rbp - 48]
	mov rcx, r15
	jmp .L5dd06
	mov rdx, qword ptr [rbp - 48]
	lea rcx, [rdx + 1]
	cmp rcx, rax
	ja .L5dadc
	movzx eax, byte ptr [rip + realtime_join_name]
	mov rcx, qword ptr [rbp - 64]
	mov byte ptr [rcx + rdx], al
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	inc rcx
.L5dadc:
	lea rsi, [rcx + 1]
	mov qword ptr [rbp - 48], rcx
	cmp rsi, rax
	ja .L5db02
	movzx eax, byte ptr [rip + online_protocol_data_41755f9]
	mov rdx, qword ptr [rbp - 64]
	mov byte ptr [rdx + rcx], al
	mov rsi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	inc rsi
.L5db02:
	mov rcx, qword ptr [rip + data_4175600]
	lea rdx, [rsi + 4]
	mov qword ptr [rbp - 48], rsi
	cmp rdx, rax
	ja .L5db29
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + rsi], ecx
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 4
.L5db29:
	lea rsi, [rdx + 4]
	mov qword ptr [rbp - 48], rdx
	cmp rsi, rax
	ja .L5db4d
	mov rax, qword ptr [rbp - 64]
	shr rcx, 32
	mov dword ptr [rax + rdx], ecx
	mov rsi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rsi, 4
.L5db4d:
	movzx edx, byte ptr [rip + online_protocol_data_41755fa]
	lea rcx, [rsi + 1]
	mov qword ptr [rbp - 48], rsi
	cmp rcx, rax
	ja .L5db6f
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rax + rsi], dl
	mov rcx, qword ptr [rbp - 48]
	inc rcx
.L5db6f:
	mov qword ptr [rbp - 48], rcx
	test dl, dl
	je .L5dd0a
	mov r14, qword ptr [rip + memcpy_ptr]
	lea rbx, [rip + data_417560a]
	xor r12d, r12d
	lea r13, [rip + clock_sample_table]
	jmp .L5dbbb
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5dba0:
	movzx eax, byte ptr [rip + online_protocol_data_41755fa]
	inc r12
	add rbx, 27
	mov qword ptr [rbp - 48], rcx
	cmp r12, rax
	jae .L5dd0a
.L5dbbb:
	lea rax, [r12 + 8*r12]
	lea rax, [rax + 2*rax]
	lea rsi, [r13 + rax + 350424]
	lea rax, [rcx + 1]
	cmp rax, qword ptr [rbp - 56]
	ja .L5dbe6
	movzx eax, byte ptr [rsi]
	mov rdx, qword ptr [rbp - 64]
	mov byte ptr [rdx + rcx], al
	mov rax, qword ptr [rbp - 48]
	inc rax
.L5dbe6:
	movzx ecx, byte ptr [rsi + 1]
	mov qword ptr [rbp - 48], rax
	mov r15d, 24
	cmp rcx, 24
	cmovb r15, rcx
	jbe .L5dc20
	.byte 0x66,0x90
.L5dc00:
	cmp byte ptr [rbx + r15], -65
	jg .L5dc20
	dec r15
	je .L5dc20
	cmp r15, rcx
	jb .L5dc00
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5dc20:
	mov rdx, qword ptr [rbp - 56]
	lea rdi, [rax + 1]
	cmp rdi, rdx
	ja .L5dc40
	mov rcx, qword ptr [rbp - 64]
	mov byte ptr [rcx + rax], r15b
	mov rdi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 56]
	inc rdi
.L5dc40:
	lea rcx, [rdi + r15]
	mov qword ptr [rbp - 48], rdi
	cmp rcx, rdx
	ja .L5dba0
	add rdi, qword ptr [rbp - 64]
	add rsi, 2
	mov rdx, r15
	call r14
	add r15, qword ptr [rbp - 48]
	mov rcx, r15
	jmp .L5dba0
	mov rdx, qword ptr [rbp - 48]
	lea rcx, [rdx + 16]
	cmp rcx, rax
	ja .L5dd06
	vmovups xmm0, xmmword ptr [rip + realtime_join_name]
	mov rax, qword ptr [rbp - 64]
	vmovups xmmword ptr [rax + rdx], xmm0
	mov rcx, qword ptr [rbp - 48]
	add rcx, 16
	jmp .L5dd06
	mov rsi, qword ptr [rbp - 48]
	mov rcx, qword ptr [rip + realtime_join_name]
	lea rdx, [rsi + 4]
	cmp rdx, rax
	ja .L5dcbe
.L5dcab:
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + rsi], ecx
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 4
.L5dcbe:
	lea rsi, [rdx + 4]
	mov qword ptr [rbp - 48], rdx
	cmp rsi, rax
	ja .L5dcde
	mov rax, qword ptr [rbp - 64]
	shr rcx, 32
	mov dword ptr [rax + rdx], ecx
	mov rsi, qword ptr [rbp - 48]
	add rsi, 4
.L5dcde:
	mov qword ptr [rbp - 48], rsi
	jmp .L5dd0a
	mov rdx, qword ptr [rbp - 48]
	lea rcx, [rdx + 1]
	cmp rcx, rax
	ja .L5dd06
	movzx eax, byte ptr [rip + realtime_join_name]
	mov rcx, qword ptr [rbp - 64]
	mov byte ptr [rcx + rdx], al
	mov rcx, qword ptr [rbp - 48]
	inc rcx
.L5dd06:
	mov qword ptr [rbp - 48], rcx
.L5dd0a:
	mov rax, qword ptr [rbp - 48]
	cmp rax, qword ptr [rbp - 72]
	jbe .L5dd26
	mov rcx, qword ptr [rbp - 120]
	mov dword ptr [rcx], 4294967288
	mov dword ptr [rcx + 4], eax
	mov eax, 4294967288
.L5dd26:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	mov edx, dword ptr [rip + data_4175600]
	mov r8, qword ptr [rbp - 48]
	mov rsi, qword ptr [rip + realtime_join_name]
	mov ecx, 12
	cmp dl, 12
	lea rdi, [r8 + 4]
	cmovb ecx, edx
	cmp rdi, rax
	ja .L5dd71
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + r8], esi
	mov rdi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdi, 4
.L5dd71:
	lea r8, [rdi + 4]
	mov qword ptr [rbp - 48], rdi
	cmp r8, rax
	ja .L5dd95
	mov rax, qword ptr [rbp - 64]
	shr rsi, 32
	mov dword ptr [rax + rdi], esi
	mov r8, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add r8, 4
.L5dd95:
	lea rdi, [r8 + 1]
	mov qword ptr [rbp - 48], r8
	cmp rdi, rax
	ja .L5ddb1
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rax + r8], cl
	mov rdi, qword ptr [rbp - 48]
	inc rdi
.L5ddb1:
	mov qword ptr [rbp - 48], rdi
	test dl, dl
	je .L5dd0a
	movzx eax, cl
	xor ecx, ecx
	lea rdx, [rip + clock_sample_table]
	shl eax, 6
	jmp .L5dde1
	.byte 0x66,0x90
.L5ddd0:
	add rcx, 64
	mov qword ptr [rbp - 48], rdi
	cmp rax, rcx
	je .L5dd0a
.L5dde1:
	mov rsi, qword ptr [rbp - 56]
	lea r8, [rdi + 2]
	cmp r8, rsi
	ja .L5de0b
	movzx esi, word ptr [rcx + rdx + 350424]
	mov r8, qword ptr [rbp - 64]
	mov word ptr [r8 + rdi], si
	mov r8, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r8, 2
.L5de0b:
	lea rdi, [r8 + 1]
	mov qword ptr [rbp - 48], r8
	cmp rdi, rsi
	ja .L5de33
	movzx esi, byte ptr [rcx + rdx + 350426]
	mov rdi, qword ptr [rbp - 64]
	mov byte ptr [rdi + r8], sil
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	inc rdi
.L5de33:
	lea r9, [rdi + 4]
	mov qword ptr [rbp - 48], rdi
	cmp r9, rsi
	ja .L5de5b
	mov esi, dword ptr [rcx + rdx + 350428]
	mov r8, qword ptr [rbp - 64]
	mov dword ptr [r8 + rdi], esi
	mov r9, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r9, 4
.L5de5b:
	mov rdi, qword ptr [rcx + rdx + 350432]
	lea r8, [r9 + 4]
	mov qword ptr [rbp - 48], r9
	cmp r8, rsi
	ja .L5de84
	mov rsi, qword ptr [rbp - 64]
	mov dword ptr [rsi + r9], edi
	mov r8, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r8, 4
.L5de84:
	lea r9, [r8 + 4]
	mov qword ptr [rbp - 48], r8
	cmp r9, rsi
	ja .L5dea9
	mov rsi, qword ptr [rbp - 64]
	shr rdi, 32
	mov dword ptr [rsi + r8], edi
	mov r9, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r9, 4
.L5dea9:
	mov rdi, qword ptr [rcx + rdx + 350440]
	lea r8, [r9 + 4]
	mov qword ptr [rbp - 48], r9
	cmp r8, rsi
	ja .L5ded2
	mov rsi, qword ptr [rbp - 64]
	mov dword ptr [rsi + r9], edi
	mov r8, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r8, 4
.L5ded2:
	lea r9, [r8 + 4]
	mov qword ptr [rbp - 48], r8
	cmp r9, rsi
	ja .L5def7
	mov rsi, qword ptr [rbp - 64]
	shr rdi, 32
	mov dword ptr [rsi + r8], edi
	mov r9, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r9, 4
.L5def7:
	mov rdi, qword ptr [rcx + rdx + 350448]
	lea r8, [r9 + 4]
	mov qword ptr [rbp - 48], r9
	cmp r8, rsi
	ja .L5df20
	mov rsi, qword ptr [rbp - 64]
	mov dword ptr [rsi + r9], edi
	mov r8, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r8, 4
.L5df20:
	lea r9, [r8 + 4]
	mov qword ptr [rbp - 48], r8
	cmp r9, rsi
	ja .L5df45
	mov rsi, qword ptr [rbp - 64]
	shr rdi, 32
	mov dword ptr [rsi + r8], edi
	mov r9, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r9, 4
.L5df45:
	lea rdi, [r9 + 4]
	mov qword ptr [rbp - 48], r9
	cmp rdi, rsi
	ja .L5df71
	vmovss xmm0, dword ptr [rcx + rdx + 350456]
	mov rsi, qword ptr [rbp - 64]
	vmovss dword ptr [rsi + r9], xmm0
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add rdi, 4
.L5df71:
	lea r8, [rdi + 4]
	mov qword ptr [rbp - 48], rdi
	cmp r8, rsi
	ja .L5df9c
	vmovss xmm0, dword ptr [rcx + rdx + 350460]
	mov rsi, qword ptr [rbp - 64]
	vmovss dword ptr [rsi + rdi], xmm0
	mov r8, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r8, 4
.L5df9c:
	lea rdi, [r8 + 4]
	mov qword ptr [rbp - 48], r8
	cmp rdi, rsi
	ja .L5dfc8
	vmovss xmm0, dword ptr [rcx + rdx + 350464]
	mov rsi, qword ptr [rbp - 64]
	vmovss dword ptr [rsi + r8], xmm0
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add rdi, 4
.L5dfc8:
	lea r8, [rdi + 4]
	mov qword ptr [rbp - 48], rdi
	cmp r8, rsi
	ja .L5dff3
	vmovss xmm0, dword ptr [rcx + rdx + 350468]
	mov rsi, qword ptr [rbp - 64]
	vmovss dword ptr [rsi + rdi], xmm0
	mov r8, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r8, 4
.L5dff3:
	lea rdi, [r8 + 4]
	mov qword ptr [rbp - 48], r8
	cmp rdi, rsi
	ja .L5e01f
	vmovss xmm0, dword ptr [rcx + rdx + 350472]
	mov rsi, qword ptr [rbp - 64]
	vmovss dword ptr [rsi + r8], xmm0
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add rdi, 4
.L5e01f:
	lea r8, [rdi + 4]
	mov qword ptr [rbp - 48], rdi
	cmp r8, rsi
	ja .L5e04a
	vmovss xmm0, dword ptr [rcx + rdx + 350476]
	mov rsi, qword ptr [rbp - 64]
	vmovss dword ptr [rsi + rdi], xmm0
	mov r8, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r8, 4
.L5e04a:
	lea r9, [r8 + 4]
	mov qword ptr [rbp - 48], r8
	cmp r9, rsi
	ja .L5e076
	vmovss xmm0, dword ptr [rcx + rdx + 350480]
	mov rsi, qword ptr [rbp - 64]
	vmovss dword ptr [rsi + r8], xmm0
	mov r9, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r9, 4
.L5e076:
	lea rdi, [r9 + 1]
	mov qword ptr [rbp - 48], r9
	cmp rdi, rsi
	ja .L5ddd0
	movzx esi, byte ptr [rcx + rdx + 350484]
	mov rdi, qword ptr [rbp - 64]
	mov byte ptr [rdi + r9], sil
	mov rdi, qword ptr [rbp - 48]
	inc rdi
	jmp .L5ddd0
	mov rsi, qword ptr [rbp - 48]
	mov rcx, qword ptr [rip + realtime_join_name]
	lea rdx, [rsi + 4]
	cmp rdx, rax
	ja .L5e0ca
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + rsi], ecx
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 4
.L5e0ca:
	lea rsi, [rdx + 4]
	mov qword ptr [rbp - 48], rdx
	cmp rsi, rax
	ja .L5e0ee
	mov rax, qword ptr [rbp - 64]
	shr rcx, 32
	mov dword ptr [rax + rdx], ecx
	mov rsi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rsi, 4
.L5e0ee:
	mov rcx, qword ptr [rip + data_4175600]
	lea rdx, [rsi + 4]
	mov qword ptr [rbp - 48], rsi
	cmp rdx, rax
	ja .L5dcbe
	jmp .L5dcab
	int3
	int3
	int3
	int3
	int3
	.size build_realtime_packet, . - build_realtime_packet
.endif

// Serialises one event according to its type.
.ifndef FROM_C_encode_realtime_event
	.section .text.encode_realtime_event,"ax",@progbits
	.globl encode_realtime_event
	.type encode_realtime_event,@function
encode_realtime_event:
	mov rdx, qword ptr [rdi + 16]
	movzx r8d, byte ptr [rsi]
	lea rax, [rdx + 1]
	movzx ecx, r8b
	cmp rax, qword ptr [rdi + 8]
	ja .L5e134
	mov rax, qword ptr [rdi]
	mov byte ptr [rax + rdx], r8b
	mov rax, qword ptr [rdi + 16]
	inc rax
.L5e134:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	dec ecx
	mov qword ptr [rdi + 16], rax
	cmp ecx, 26
	ja .L5eb5d
	lea rdx, [rip + jpt_5E158]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	lea rcx, [rax + 1]
	cmp rcx, qword ptr [rdi + 8]
	ja .L5eb59
	movzx ecx, byte ptr [rsi + 8]
.L5e16c:
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	jmp .L5eb4d
	mov r8, qword ptr [rdi + 8]
	lea rdx, [rax + 1]
	cmp rdx, r8
	ja .L5e199
	movzx ecx, byte ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rdx, qword ptr [rdi + 16]
	mov r8, qword ptr [rdi + 8]
	inc rdx
.L5e199:
	lea rcx, [rdx + 1]
	mov qword ptr [rdi + 16], rdx
	cmp rcx, r8
	ja .L5eb59
	movzx eax, byte ptr [rsi + 9]
	jmp .L5e92a
	mov rdx, qword ptr [rdi + 8]
	lea rcx, [rax + 2]
	cmp rcx, rdx
	ja .L5e1d7
	movzx ecx, word ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov word ptr [rdx + rax], cx
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rcx, 2
.L5e1d7:
	mov qword ptr [rdi + 16], rcx
	mov r8d, 64
	lea rax, [rcx + 1]
	movzx r9d, byte ptr [rsi + 10]
	cmp r9b, 64
	cmovb r8d, r9d
	cmp rax, rdx
	ja .L5e205
	mov rax, qword ptr [rdi]
	mov byte ptr [rax + rcx], r8b
	mov rax, qword ptr [rdi + 16]
	inc rax
.L5e205:
	mov qword ptr [rdi + 16], rax
	test r9b, r9b
	je .L5eb5d
	movzx ecx, r8b
	xor edx, edx
	jmp .L5e230
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L5e220:
	inc rdx
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	je .L5eb5d
.L5e230:
	mov r9, qword ptr [rdi + 8]
	lea r8, [rax + 4]
	cmp r8, r9
	ja .L5e255
	mov r8d, dword ptr [rsi + 8*rdx + 12]
	mov r9, qword ptr [rdi]
	mov dword ptr [r9 + rax], r8d
	mov r8, qword ptr [rdi + 16]
	mov r9, qword ptr [rdi + 8]
	add r8, 4
.L5e255:
	lea rax, [r8 + 4]
	mov qword ptr [rdi + 16], r8
	cmp rax, r9
	ja .L5e220
	mov eax, dword ptr [rsi + 8*rdx + 16]
	mov r9, qword ptr [rdi]
	mov dword ptr [r9 + r8], eax
	mov rax, qword ptr [rdi + 16]
	add rax, 4
	jmp .L5e220
	mov rdx, qword ptr [rdi + 8]
	lea rcx, [rax + 1]
	cmp rcx, rdx
	ja .L5e299
	movzx ecx, byte ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rcx
.L5e299:
	lea rax, [rcx + 4]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .L5e2bb
	mov eax, dword ptr [rsi + 12]
	mov rdx, qword ptr [rdi]
	mov dword ptr [rdx + rcx], eax
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rax, 4
.L5e2bb:
	lea rcx, [rax + 4]
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	ja .L5e2e1
	vmovss xmm0, dword ptr [rsi + 16]
	mov rcx, qword ptr [rdi]
	vmovss dword ptr [rcx + rax], xmm0
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rcx, 4
.L5e2e1:
	lea rax, [rcx + 4]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .L5e307
	vmovss xmm0, dword ptr [rsi + 20]
	mov rax, qword ptr [rdi]
	vmovss dword ptr [rax + rcx], xmm0
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rax, 4
.L5e307:
	lea r8, [rax + 4]
	mov qword ptr [rdi + 16], rax
	cmp r8, rdx
	ja .L5e32d
	vmovss xmm0, dword ptr [rsi + 24]
	mov rcx, qword ptr [rdi]
	vmovss dword ptr [rcx + rax], xmm0
	mov r8, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add r8, 4
.L5e32d:
	lea rcx, [r8 + 1]
	mov qword ptr [rdi + 16], r8
	cmp rcx, rdx
	ja .L5eb59
	movzx eax, byte ptr [rsi + 28]
	jmp .L5eb46
	lea rcx, [rax + 1]
	cmp rcx, qword ptr [rdi + 8]
	ja .L5e362
	movzx ecx, byte ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	inc rcx
.L5e362:
	mov qword ptr [rdi + 16], rcx
	mov ebx, 24
	movzx eax, byte ptr [rsi + 9]
	add rsi, 10
	cmp rax, 24
	cmovb rbx, rax
	jbe .L5e710
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5e390:
	cmp byte ptr [rsi + rbx], -65
	jg .L5e710
	dec rbx
	je .L5e710
	cmp rbx, rax
	jb .L5e390
	jmp .L5e710
	mov rdx, qword ptr [rdi + 8]
	lea rcx, [rax + 1]
	cmp rcx, rdx
	ja .L5e3cf
	movzx ecx, byte ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rcx
.L5e3cf:
	lea rax, [rcx + 1]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .L5e3f1
	movzx eax, byte ptr [rsi + 9]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rcx], al
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rax
.L5e3f1:
	lea rcx, [rax + 1]
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	ja .L5e413
	movzx ecx, byte ptr [rsi + 10]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rcx
.L5e413:
	lea rax, [rcx + 4]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .L5e435
	mov eax, dword ptr [rsi + 12]
	mov rdx, qword ptr [rdi]
	mov dword ptr [rdx + rcx], eax
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rax, 4
.L5e435:
	lea r8, [rax + 4]
	mov qword ptr [rdi + 16], rax
	cmp r8, rdx
	ja .L5e457
	mov ecx, dword ptr [rsi + 16]
	mov rdx, qword ptr [rdi]
	mov dword ptr [rdx + rax], ecx
	mov r8, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add r8, 4
.L5e457:
	lea rcx, [r8 + 4]
	mov qword ptr [rdi + 16], r8
	cmp rcx, rdx
	ja .L5eb59
	mov eax, dword ptr [rsi + 20]
	jmp .L5e531
	lea rcx, [rax + 1]
	cmp rcx, qword ptr [rdi + 8]
	ja .L5e48b
	movzx ecx, byte ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	inc rcx
.L5e48b:
	lea rax, [rsi + 16]
	mov r14, rsi
	mov qword ptr [rdi + 16], rcx
	mov rbx, rdi
	mov rsi, rax
	call encode_vector_fields
	mov rsi, qword ptr [rbx + 16]
	mov rdx, qword ptr [rbx + 8]
	mov rax, r14
	mov rdi, rbx
	lea rcx, [rsi + 4]
	cmp rcx, rdx
	ja .L5e4d1
	vmovss xmm0, dword ptr [rax + 40]
	mov rcx, qword ptr [rdi]
	vmovss dword ptr [rcx + rsi], xmm0
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rcx, 4
.L5e4d1:
	lea rsi, [rcx + 4]
	mov qword ptr [rdi + 16], rcx
	cmp rsi, rdx
	ja .L5e4f7
	vmovss xmm0, dword ptr [rax + 44]
	mov rdx, qword ptr [rdi]
	vmovss dword ptr [rdx + rcx], xmm0
	mov rsi, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rsi, 4
.L5e4f7:
	lea r8, [rsi + 4]
	mov qword ptr [rdi + 16], rsi
	cmp r8, rdx
	ja .L5e51d
	vmovss xmm0, dword ptr [rax + 48]
	mov rcx, qword ptr [rdi]
	vmovss dword ptr [rcx + rsi], xmm0
	mov r8, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add r8, 4
.L5e51d:
	lea rcx, [r8 + 4]
	mov qword ptr [rdi + 16], r8
	cmp rcx, rdx
	ja .L5eb59
	mov eax, dword ptr [rax + 52]
.L5e531:
	mov rcx, qword ptr [rdi]
	mov ebx, 4
	mov dword ptr [rcx + r8], eax
	jmp .L5eb52
	mov r8, qword ptr [rdi + 8]
	lea rdx, [rax + 4]
	cmp rdx, r8
	ja .L5e564
	mov ecx, dword ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov dword ptr [rdx + rax], ecx
	mov rdx, qword ptr [rdi + 16]
	mov r8, qword ptr [rdi + 8]
	add rdx, 4
.L5e564:
	lea rcx, [rdx + 4]
	mov qword ptr [rdi + 16], rdx
	cmp rcx, r8
	ja .L5eb59
	vmovss xmm0, dword ptr [rsi + 12]
	mov rax, qword ptr [rdi]
	mov ebx, 4
	vmovss dword ptr [rax + rdx], xmm0
	jmp .L5eb52
	mov rdx, qword ptr [rdi + 8]
	lea rcx, [rax + 1]
	cmp rcx, rdx
	ja .L5e5ae
	movzx ecx, byte ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rcx
.L5e5ae:
	lea rax, [rcx + 1]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .L5e5d0
	movzx eax, byte ptr [rsi + 9]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rcx], al
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rax
.L5e5d0:
	lea rcx, [rax + 1]
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	ja .L5eb59
	movzx ecx, byte ptr [rsi + 10]
	jmp .L5e16c
	lea rcx, [rax + 2]
	cmp rcx, qword ptr [rdi + 8]
	ja .L5eb59
	movzx ecx, word ptr [rsi + 8]
	jmp .L5e6b6
	lea rcx, [rax + 1]
	cmp rcx, qword ptr [rdi + 8]
	ja .L5e61c
	movzx ecx, byte ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	inc rcx
.L5e61c:
	mov qword ptr [rdi + 16], rcx
	mov ebx, 24
	movzx eax, byte ptr [rsi + 9]
	add rsi, 10
	cmp rax, 24
	cmovb rbx, rax
	jbe .L5e710
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L5e640:
	cmp byte ptr [rsi + rbx], -65
	jg .L5e710
	dec rbx
	je .L5e710
	cmp rbx, rax
	jb .L5e640
	jmp .L5e710
	mov rdx, qword ptr [rdi + 8]
	lea rcx, [rax + 1]
	cmp rcx, rdx
	ja .L5e67f
	movzx ecx, byte ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rcx
.L5e67f:
	lea rax, [rcx + 1]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .L5e6a1
	movzx eax, byte ptr [rsi + 9]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rcx], al
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rax
.L5e6a1:
	lea rcx, [rax + 2]
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	ja .L5eb59
	movzx ecx, word ptr [rsi + 10]
.L5e6b6:
	mov rdx, qword ptr [rdi]
	mov ebx, 2
	mov word ptr [rdx + rax], cx
	jmp .L5eb52
	lea rcx, [rax + 1]
	cmp rcx, qword ptr [rdi + 8]
	ja .L5e6e2
	movzx ecx, byte ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	inc rcx
.L5e6e2:
	mov qword ptr [rdi + 16], rcx
	mov ebx, 200
	movzx eax, byte ptr [rsi + 9]
	add rsi, 10
	cmp rax, 200
	cmovb rbx, rax
	jbe .L5e710
	nop
.L5e700:
	cmp byte ptr [rsi + rbx], -65
	jg .L5e710
	dec rbx
	je .L5e710
	cmp rbx, rax
	jb .L5e700
.L5e710:
	mov rdx, qword ptr [rdi + 8]
	lea rax, [rcx + 1]
	cmp rax, rdx
	ja .L5e72e
	mov rax, qword ptr [rdi]
	mov byte ptr [rax + rcx], bl
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rax
.L5e72e:
	lea rcx, [rax + rbx]
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	jbe .L5e8b9
	jmp .L5eb59
	mov rdx, qword ptr [rdi + 8]
	lea rcx, [rax + 1]
	cmp rcx, rdx
	ja .L5e766
	movzx ecx, byte ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rcx
.L5e766:
	mov qword ptr [rdi + 16], rcx
	mov r8d, 64
	lea rax, [rcx + 1]
	movzx r9d, byte ptr [rsi + 9]
	cmp r9b, 64
	cmovb r8d, r9d
	cmp rax, rdx
	ja .L5e794
	mov rax, qword ptr [rdi]
	mov byte ptr [rax + rcx], r8b
	mov rax, qword ptr [rdi + 16]
	inc rax
.L5e794:
	mov qword ptr [rdi + 16], rax
	test r9b, r9b
	je .L5eb5d
	movzx ecx, r8b
	xor edx, edx
	jmp .L5e7c0
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L5e7b0:
	inc rdx
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	je .L5eb5d
.L5e7c0:
	mov r9, qword ptr [rdi + 8]
	lea r8, [rax + 4]
	cmp r8, r9
	ja .L5e7e5
	mov r8d, dword ptr [rsi + 8*rdx + 12]
	mov r9, qword ptr [rdi]
	mov dword ptr [r9 + rax], r8d
	mov r8, qword ptr [rdi + 16]
	mov r9, qword ptr [rdi + 8]
	add r8, 4
.L5e7e5:
	lea rax, [r8 + 4]
	mov qword ptr [rdi + 16], r8
	cmp rax, r9
	ja .L5e7b0
	mov eax, dword ptr [rsi + 8*rdx + 16]
	mov r9, qword ptr [rdi]
	mov dword ptr [r9 + r8], eax
	mov rax, qword ptr [rdi + 16]
	add rax, 4
	jmp .L5e7b0
	mov edx, dword ptr [rsi + 12]
	mov ecx, 480
	lea r8, [rax + 1]
	cmp dx, 480
	cmovb ecx, edx
	mov rdx, qword ptr [rdi + 8]
	cmp r8, rdx
	ja .L5e83a
	movzx edx, byte ptr [rsi + 8]
	mov r8, qword ptr [rdi]
	mov byte ptr [r8 + rax], dl
	mov r8, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc r8
.L5e83a:
	lea rax, [r8 + 1]
	mov qword ptr [rdi + 16], r8
	cmp rax, rdx
	ja .L5e85d
	movzx eax, byte ptr [rsi + 9]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + r8], al
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rax
.L5e85d:
	lea r8, [rax + 1]
	mov qword ptr [rdi + 16], rax
	cmp r8, rdx
	ja .L5e880
	movzx edx, byte ptr [rsi + 10]
	mov r8, qword ptr [rdi]
	mov byte ptr [r8 + rax], dl
	mov r8, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc r8
.L5e880:
	lea rax, [r8 + 2]
	mov qword ptr [rdi + 16], r8
	cmp rax, rdx
	ja .L5e8a1
	mov rax, qword ptr [rdi]
	mov word ptr [rax + r8], cx
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rax, 2
.L5e8a1:
	movzx ebx, cx
	mov qword ptr [rdi + 16], rax
	lea rcx, [rax + rbx]
	cmp rcx, rdx
	ja .L5eb59
	add rsi, 14
.L5e8b9:
	add rax, qword ptr [rdi]
	mov r14, rdi
	mov rdx, rbx
	mov rdi, rax
	call qword ptr [rip + memcpy_ptr]
	mov rdi, r14
	jmp .L5eb52
	lea rcx, [rax + 1]
	cmp rcx, qword ptr [rdi + 8]
	ja .L5eb59
	cmp byte ptr [rsi + 8], 0
	mov rcx, qword ptr [rdi]
	setne byte ptr [rcx + rax]
	jmp .L5eb4d
	mov r8, qword ptr [rdi + 8]
	lea rdx, [rax + 2]
	cmp rdx, r8
	ja .L5e915
	movzx ecx, word ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov word ptr [rdx + rax], cx
	mov rdx, qword ptr [rdi + 16]
	mov r8, qword ptr [rdi + 8]
	add rdx, 2
.L5e915:
	lea rcx, [rdx + 1]
	mov qword ptr [rdi + 16], rdx
	cmp rcx, r8
	ja .L5eb59
	movzx eax, byte ptr [rsi + 10]
.L5e92a:
	mov rcx, qword ptr [rdi]
	mov byte ptr [rcx + rdx], al
	jmp .L5eb4d
	mov rdx, qword ptr [rdi + 8]
	lea rcx, [rax + 4]
	cmp rcx, rdx
	ja .L5e957
	mov ecx, dword ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov dword ptr [rdx + rax], ecx
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rcx, 4
.L5e957:
	lea rax, [rcx + 4]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .L5e979
	mov eax, dword ptr [rsi + 12]
	mov rdx, qword ptr [rdi]
	mov dword ptr [rdx + rcx], eax
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rax, 4
.L5e979:
	lea rcx, [rax + 4]
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	ja .L5eb59
	vmovss xmm0, dword ptr [rsi + 16]
	mov rcx, qword ptr [rdi]
	mov ebx, 4
	vmovss dword ptr [rcx + rax], xmm0
	jmp .L5eb52
	mov rdx, qword ptr [rdi + 8]
	lea rcx, [rax + 2]
	cmp rcx, rdx
	ja .L5e9c5
	movzx ecx, word ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov word ptr [rdx + rax], cx
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rcx, 2
.L5e9c5:
	lea rax, [rcx + 4]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .L5e9e7
	mov eax, dword ptr [rsi + 12]
	mov rdx, qword ptr [rdi]
	mov dword ptr [rdx + rcx], eax
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rax, 4
.L5e9e7:
	lea rcx, [rax + 1]
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	ja .L5ea09
	movzx ecx, byte ptr [rsi + 16]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rcx
.L5ea09:
	lea rax, [rcx + 1]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .L5ea2b
	movzx eax, byte ptr [rsi + 17]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rcx], al
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rax
.L5ea2b:
	lea rcx, [rax + 1]
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	ja .L5eb59
	movzx ecx, byte ptr [rsi + 18]
	jmp .L5e16c
	mov rdx, qword ptr [rdi + 8]
	lea rcx, [rax + 1]
	cmp rcx, rdx
	ja .L5ea67
	movzx ecx, byte ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rcx
.L5ea67:
	lea rax, [rcx + 2]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .L5ea8b
	movzx eax, word ptr [rsi + 10]
	mov rdx, qword ptr [rdi]
	mov word ptr [rdx + rcx], ax
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rax, 2
.L5ea8b:
	lea rcx, [rax + 1]
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	ja .L5eaad
	movzx ecx, byte ptr [rsi + 12]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rcx
.L5eaad:
	lea rax, [rcx + 1]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .L5eacf
	movzx eax, byte ptr [rsi + 13]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rcx], al
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rax
.L5eacf:
	lea rcx, [rax + 1]
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	ja .L5eaf1
	movzx ecx, byte ptr [rsi + 14]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rcx
.L5eaf1:
	lea rax, [rcx + 1]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .L5eb13
	movzx eax, byte ptr [rsi + 15]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rcx], al
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rax
.L5eb13:
	lea r8, [rax + 1]
	mov qword ptr [rdi + 16], rax
	cmp r8, rdx
	ja .L5eb35
	movzx ecx, byte ptr [rsi + 16]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov r8, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc r8
.L5eb35:
	lea rcx, [r8 + 1]
	mov qword ptr [rdi + 16], r8
	cmp rcx, rdx
	ja .L5eb59
	movzx eax, byte ptr [rsi + 17]
.L5eb46:
	mov rcx, qword ptr [rdi]
	mov byte ptr [rcx + r8], al
.L5eb4d:
	mov ebx, 1
.L5eb52:
	add rbx, qword ptr [rdi + 16]
	mov rcx, rbx
.L5eb59:
	mov qword ptr [rdi + 16], rcx
.L5eb5d:
	pop rbx
	pop r14
	pop rbp
	ret
	mov edx, dword ptr [rsi + 12]
	mov r8, qword ptr [rdi + 8]
	mov ecx, 200
	lea r9, [rax + 1]
	cmp dl, -56
	cmovb ecx, edx
	cmp r9, r8
	ja .L5eb94
	movzx r8d, byte ptr [rsi + 8]
	mov r9, qword ptr [rdi]
	mov byte ptr [r9 + rax], r8b
	mov r9, qword ptr [rdi + 16]
	mov r8, qword ptr [rdi + 8]
	inc r9
.L5eb94:
	lea r10, [r9 + 2]
	mov qword ptr [rdi + 16], r9
	cmp r10, r8
	ja .L5ebb9
	movzx eax, word ptr [rsi + 10]
	mov r8, qword ptr [rdi]
	mov word ptr [r8 + r9], ax
	mov r10, qword ptr [rdi + 16]
	mov r8, qword ptr [rdi + 8]
	add r10, 2
.L5ebb9:
	lea rax, [r10 + 1]
	mov qword ptr [rdi + 16], r10
	cmp rax, r8
	ja .L5ebd4
	mov rax, qword ptr [rdi]
	mov byte ptr [rax + r10], cl
	mov rax, qword ptr [rdi + 16]
	inc rax
.L5ebd4:
	mov qword ptr [rdi + 16], rax
	test dl, dl
	je .L5eb5d
	movzx ecx, cl
	xor edx, edx
	jmp .L5ec03
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5ebf0:
	inc rdx
	mov rax, r8
	mov qword ptr [rdi + 16], r8
	cmp rcx, rdx
	je .L5eb5d
.L5ec03:
	lea r8, [rax + 4]
	cmp r8, qword ptr [rdi + 8]
	ja .L5ebf0
	mov r8d, dword ptr [rsi + 4*rdx + 16]
	mov r9, qword ptr [rdi]
	mov dword ptr [r9 + rax], r8d
	mov r8, qword ptr [rdi + 16]
	add r8, 4
	jmp .L5ebf0
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size encode_realtime_event, . - encode_realtime_event
.endif

// Appends a group of 32 bit values to a packet.
.ifndef FROM_C_encode_vector_fields
	.section .text.encode_vector_fields,"ax",@progbits
	.globl encode_vector_fields
	.type encode_vector_fields,@function
encode_vector_fields:
	mov r8, qword ptr [rdi + 16]
	mov rcx, qword ptr [rsi]
	mov rax, qword ptr [rdi + 8]
	lea rdx, [r8 + 4]
	cmp rdx, rax
	ja .L5ec57
	mov rax, qword ptr [rdi]
	mov dword ptr [rax + r8], ecx
	mov rdx, qword ptr [rdi + 16]
	mov rax, qword ptr [rdi + 8]
	add rdx, 4
.L5ec57:
	lea r8, [rdx + 4]
	mov qword ptr [rdi + 16], rdx
	cmp r8, rax
	ja .L5ec7a
	mov rax, qword ptr [rdi]
	shr rcx, 32
	mov dword ptr [rax + rdx], ecx
	mov r8, qword ptr [rdi + 16]
	mov rax, qword ptr [rdi + 8]
	add r8, 4
.L5ec7a:
	mov qword ptr [rdi + 16], r8
	lea rdx, [r8 + 4]
	mov rcx, qword ptr [rsi + 8]
	cmp rdx, rax
	ja .L5ec9e
	mov rax, qword ptr [rdi]
	mov dword ptr [rax + r8], ecx
	mov rdx, qword ptr [rdi + 16]
	mov rax, qword ptr [rdi + 8]
	add rdx, 4
.L5ec9e:
	lea r8, [rdx + 4]
	mov qword ptr [rdi + 16], rdx
	cmp r8, rax
	ja .L5ecc1
	mov rax, qword ptr [rdi]
	shr rcx, 32
	mov dword ptr [rax + rdx], ecx
	mov r8, qword ptr [rdi + 16]
	mov rax, qword ptr [rdi + 8]
	add r8, 4
.L5ecc1:
	mov qword ptr [rdi + 16], r8
	lea rdx, [r8 + 4]
	mov rcx, qword ptr [rsi + 16]
	cmp rdx, rax
	ja .L5ece5
	mov rax, qword ptr [rdi]
	mov dword ptr [rax + r8], ecx
	mov rdx, qword ptr [rdi + 16]
	mov rax, qword ptr [rdi + 8]
	add rdx, 4
.L5ece5:
	lea rsi, [rdx + 4]
	mov qword ptr [rdi + 16], rdx
	cmp rsi, rax
	ja .L5ed04
	mov rax, qword ptr [rdi]
	shr rcx, 32
	mov dword ptr [rax + rdx], ecx
	mov rsi, qword ptr [rdi + 16]
	add rsi, 4
.L5ed04:
	mov qword ptr [rdi + 16], rsi
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size encode_vector_fields, . - encode_vector_fields
.endif

// Serialises one entity's state in compact form.
.ifndef FROM_C_encode_entity_state
	.section .text.encode_entity_state,"ax",@progbits
	.globl encode_entity_state
	.type encode_entity_state,@function
encode_entity_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ecx, 4294960894
	and ecx, dword ptr [rsi]
	cmp byte ptr [rsi + 9], 0
	mov r14, rsi
	mov rbx, rdi
	lea eax, [rcx + 2048]
	cmove eax, ecx
	cmp byte ptr [rsi + 7], 0
	je .L5ed60
	xor ecx, ecx
	cmp byte ptr [r14 + 8], 0
	setne cl
	shl ecx, 8
	or eax, ecx
	xor ecx, ecx
	cmp byte ptr [r14 + 138], 0
	setne cl
	shl ecx, 12
	or ecx, eax
	or ecx, 1
	mov eax, ecx
.L5ed60:
	mov rdx, qword ptr [rbx + 16]
	lea rcx, [rdx + 2]
	cmp rcx, qword ptr [rbx + 8]
	ja .L5ed7d
	mov rcx, qword ptr [rbx]
	mov word ptr [rcx + rdx], ax
	mov rcx, qword ptr [rbx + 16]
	add rcx, 2
.L5ed7d:
	lea rsi, [r14 + 24]
	mov rdi, rbx
	mov qword ptr [rbx + 16], rcx
	call encode_vector_fields
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	lea rcx, [rdx + 4]
	cmp rcx, rax
	ja .L5edb8
	vmovss xmm0, dword ptr [r14 + 48]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rdx], xmm0
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rcx, 4
.L5edb8:
	lea rdx, [rcx + 4]
	mov qword ptr [rbx + 16], rcx
	cmp rdx, rax
	ja .L5eddf
	vmovss xmm0, dword ptr [r14 + 52]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rcx], xmm0
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rdx, 4
.L5eddf:
	lea rcx, [rdx + 4]
	mov qword ptr [rbx + 16], rdx
	cmp rcx, rax
	ja .L5ee06
	vmovss xmm0, dword ptr [r14 + 56]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rdx], xmm0
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rcx, 4
.L5ee06:
	lea rdx, [rcx + 4]
	mov qword ptr [rbx + 16], rcx
	cmp rdx, rax
	ja .L5ee2d
	vmovss xmm0, dword ptr [r14 + 60]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rcx], xmm0
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rdx, 4
.L5ee2d:
	lea rcx, [rdx + 1]
	mov qword ptr [rbx + 16], rdx
	cmp rcx, rax
	ja .L5ee50
	movzx eax, byte ptr [r14 + 2]
	mov rcx, qword ptr [rbx]
	mov byte ptr [rcx + rdx], al
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	inc rcx
.L5ee50:
	lea rdx, [rcx + 4]
	mov qword ptr [rbx + 16], rcx
	cmp rdx, rax
	ja .L5ee73
	mov eax, dword ptr [r14 + 12]
	mov rdx, qword ptr [rbx]
	mov dword ptr [rdx + rcx], eax
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rdx, 4
.L5ee73:
	lea rcx, [rdx + 1]
	mov qword ptr [rbx + 16], rdx
	cmp rcx, rax
	ja .L5ee96
	movzx eax, byte ptr [r14 + 3]
	mov rcx, qword ptr [rbx]
	mov byte ptr [rcx + rdx], al
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	inc rcx
.L5ee96:
	lea rdx, [rcx + 1]
	mov qword ptr [rbx + 16], rcx
	cmp rdx, rax
	ja .L5eeb9
	movzx eax, byte ptr [r14 + 4]
	mov rdx, qword ptr [rbx]
	mov byte ptr [rdx + rcx], al
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	inc rdx
.L5eeb9:
	lea r15, [rdx + 4]
	mov qword ptr [rbx + 16], rdx
	cmp r15, rax
	ja .L5eed8
	mov eax, dword ptr [r14 + 16]
	mov rcx, qword ptr [rbx]
	mov dword ptr [rcx + rdx], eax
	mov r15, qword ptr [rbx + 16]
	add r15, 4
.L5eed8:
	mov qword ptr [rbx + 16], r15
	cmp byte ptr [r14 + 7], 0
	je .L5f1be
	mov rax, qword ptr [rbx + 8]
	lea rcx, [r15 + 4]
	cmp rcx, rax
	ja .L5ef0b
	mov eax, dword ptr [r14 + 20]
	mov rcx, qword ptr [rbx]
	mov dword ptr [rcx + r15], eax
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rcx, 4
.L5ef0b:
	lea rdx, [rcx + 1]
	mov qword ptr [rbx + 16], rcx
	cmp rdx, rax
	ja .L5ef2e
	movzx eax, byte ptr [r14 + 5]
	mov rdx, qword ptr [rbx]
	mov byte ptr [rdx + rcx], al
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	inc rdx
.L5ef2e:
	lea rcx, [rdx + 1]
	mov qword ptr [rbx + 16], rdx
	cmp rcx, rax
	ja .L5ef4d
	movzx eax, byte ptr [r14 + 6]
	mov rcx, qword ptr [rbx]
	mov byte ptr [rcx + rdx], al
	mov rcx, qword ptr [rbx + 16]
	inc rcx
.L5ef4d:
	lea rsi, [r14 + 64]
	mov rdi, rbx
	mov qword ptr [rbx + 16], rcx
	call encode_vector_fields
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	lea rcx, [rdx + 4]
	cmp rcx, rax
	ja .L5ef88
	vmovss xmm0, dword ptr [r14 + 88]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rdx], xmm0
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rcx, 4
.L5ef88:
	lea rdx, [rcx + 4]
	mov qword ptr [rbx + 16], rcx
	cmp rdx, rax
	ja .L5efaf
	vmovss xmm0, dword ptr [r14 + 92]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rcx], xmm0
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rdx, 4
.L5efaf:
	lea rcx, [rdx + 4]
	mov qword ptr [rbx + 16], rdx
	cmp rcx, rax
	ja .L5efd6
	vmovss xmm0, dword ptr [r14 + 96]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rdx], xmm0
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rcx, 4
.L5efd6:
	lea rdx, [rcx + 4]
	mov qword ptr [rbx + 16], rcx
	cmp rdx, rax
	ja .L5effd
	vmovss xmm0, dword ptr [r14 + 100]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rcx], xmm0
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rdx, 4
.L5effd:
	lea rcx, [rdx + 4]
	mov qword ptr [rbx + 16], rdx
	cmp rcx, rax
	ja .L5f024
	vmovss xmm0, dword ptr [r14 + 104]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rdx], xmm0
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rcx, 4
.L5f024:
	lea rdx, [rcx + 4]
	mov qword ptr [rbx + 16], rcx
	cmp rdx, rax
	ja .L5f04b
	vmovss xmm0, dword ptr [r14 + 108]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rcx], xmm0
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rdx, 4
.L5f04b:
	lea rcx, [rdx + 4]
	mov qword ptr [rbx + 16], rdx
	cmp rcx, rax
	ja .L5f072
	vmovss xmm0, dword ptr [r14 + 112]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rdx], xmm0
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rcx, 4
.L5f072:
	lea rdx, [rcx + 4]
	mov qword ptr [rbx + 16], rcx
	cmp rdx, rax
	ja .L5f099
	vmovss xmm0, dword ptr [r14 + 116]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rcx], xmm0
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rdx, 4
.L5f099:
	lea rcx, [rdx + 4]
	mov qword ptr [rbx + 16], rdx
	cmp rcx, rax
	ja .L5f0c0
	vmovss xmm0, dword ptr [r14 + 120]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rdx], xmm0
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rcx, 4
.L5f0c0:
	lea rdx, [rcx + 4]
	mov qword ptr [rbx + 16], rcx
	cmp rdx, rax
	ja .L5f0e7
	vmovss xmm0, dword ptr [r14 + 124]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rcx], xmm0
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rdx, 4
.L5f0e7:
	lea rcx, [rdx + 4]
	mov qword ptr [rbx + 16], rdx
	cmp rcx, rax
	ja .L5f111
	vmovss xmm0, dword ptr [r14 + 128]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rdx], xmm0
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rcx, 4
.L5f111:
	lea rdx, [rcx + 1]
	mov qword ptr [rbx + 16], rcx
	cmp rdx, rax
	ja .L5f137
	movzx eax, byte ptr [r14 + 132]
	mov rdx, qword ptr [rbx]
	mov byte ptr [rdx + rcx], al
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	inc rdx
.L5f137:
	lea r15, [rdx + 1]
	mov qword ptr [rbx + 16], rdx
	cmp r15, rax
	ja .L5f159
	movzx eax, byte ptr [r14 + 133]
	mov rcx, qword ptr [rbx]
	mov byte ptr [rcx + rdx], al
	mov r15, qword ptr [rbx + 16]
	inc r15
.L5f159:
	mov qword ptr [rbx + 16], r15
	cmp byte ptr [r14 + 8], 0
	je .L5f18b
	lea rax, [r15 + 4]
	cmp rax, qword ptr [rbx + 8]
	ja .L5f184
	mov rax, qword ptr [rbx]
	mov ecx, dword ptr [r14 + 134]
	mov dword ptr [rax + r15], ecx
	mov rax, qword ptr [rbx + 16]
	add rax, 4
.L5f184:
	mov r15, rax
	mov qword ptr [rbx + 16], rax
.L5f18b:
	cmp byte ptr [r14 + 138], 0
	je .L5f1be
	lea rax, [r15 + 2]
	cmp rax, qword ptr [rbx + 8]
	ja .L5f1b7
	movzx eax, word ptr [r14 + 140]
	mov rcx, qword ptr [rbx]
	mov word ptr [rcx + r15], ax
	mov rax, qword ptr [rbx + 16]
	add rax, 2
.L5f1b7:
	mov r15, rax
	mov qword ptr [rbx + 16], rax
.L5f1be:
	cmp byte ptr [r14 + 9], 0
	je .L5f2ea
	vmovd xmm0, dword ptr [r14 + 144]
	vmovd eax, xmm0
	and eax, 2147483647
	cmp eax, 2139095039
	jle .L5f1e6
	xor ecx, ecx
	jmp .L5f244
.L5f1e6:
	vmovss xmm1, dword ptr [rip + int_aeda20]
	call qword ptr [rip + fmodf_ptr]
	vmovss xmm3, dword ptr [rip + int_aeda20]
	vxorps xmm2, xmm2, xmm2
	vcmpltss xmm2, xmm0, xmm2
	vaddss xmm1, xmm0, xmm3
	vblendvps xmm0, xmm0, xmm1, xmm2
	vbroadcastss xmm1, dword ptr [rip + int_aede0c]
	vbroadcastss xmm2, dword ptr [rip + online_protocol_int_aedc78]
	vdivss xmm0, xmm0, xmm3
	vmulss xmm0, xmm0, dword ptr [rip + online_protocol_int_aedb3c]
	vandps xmm1, xmm0, xmm1
	vorps xmm1, xmm1, xmm2
	vaddss xmm0, xmm0, xmm1
	vroundss xmm0, xmm0, xmm0, 11
	vcvttss2si rcx, xmm0
.L5f244:
	lea rax, [r15 + 2]
	cmp rax, qword ptr [rbx + 8]
	ja .L5f25e
	mov rax, qword ptr [rbx]
	mov word ptr [rax + r15], cx
	mov rax, qword ptr [rbx + 16]
	add rax, 2
.L5f25e:
	mov qword ptr [rbx + 16], rax
	vmovd xmm0, dword ptr [r14 + 148]
	vmovd ecx, xmm0
	and ecx, 2147483647
	cmp ecx, 2139095039
	jle .L5f281
	xor ecx, ecx
	jmp .L5f2cd
.L5f281:
	vmovss xmm1, dword ptr [rip + online_protocol_int_aeddcc]
	vbroadcastss xmm2, dword ptr [rip + online_protocol_int_aedc78]
	vmaxss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + online_protocol_int_aede5c]
	vminss xmm0, xmm1, xmm0
	vdivss xmm0, xmm0, xmm1
	vbroadcastss xmm1, dword ptr [rip + int_aede0c]
	vmulss xmm0, xmm0, dword ptr [rip + int_aedbf4]
	vandps xmm1, xmm0, xmm1
	vorps xmm1, xmm1, xmm2
	vaddss xmm0, xmm0, xmm1
	vroundss xmm0, xmm0, xmm0, 11
	vcvttss2si ecx, xmm0
.L5f2cd:
	lea rdx, [rax + 2]
	cmp rdx, qword ptr [rbx + 8]
	ja .L5f2e6
	mov rdx, qword ptr [rbx]
	mov word ptr [rdx + rax], cx
	mov rdx, qword ptr [rbx + 16]
	add rdx, 2
.L5f2e6:
	mov qword ptr [rbx + 16], rdx
.L5f2ea:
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
	.size encode_entity_state, . - encode_entity_state
.endif

// Reads a length prefixed UTF-8 string from a packet.
.ifndef FROM_C_decode_packet_string
	.section .text.decode_packet_string,"ax",@progbits
	.globl decode_packet_string
	.type decode_packet_string,@function
decode_packet_string:
	cmp dword ptr [rdi + 16], 0
	je .L5f997
	ret
.L5f997:
	mov r8, qword ptr [rdi + 8]
	test r8, r8
	je .L5f9ca
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rax, qword ptr [rdi]
	mov r9, rsi
	dec r8
	lea rsi, [rax + 1]
	mov qword ptr [rdi], rsi
	mov qword ptr [rdi + 8], r8
	test rax, rax
	je .L5f9dc
	movzx r14d, byte ptr [rax]
	jmp .L5f9df
.L5f9ca:
	mov eax, 4294967295
	mov qword ptr [rdi + 16], rax
	mov qword ptr [rdi + 24], 0
	ret
.L5f9dc:
	xor r14d, r14d
.L5f9df:
	movzx ebx, r14b
	cmp r9, rbx
	jae .L5f9f9
	mov eax, 4294967290
	lea rcx, [rip + aStringTooLong]
	jmp .L5fb5e
.L5f9f9:
	sub r8, rbx
	jae .L5fa14
	mov eax, 4294967295
	mov qword ptr [rdi + 16], rax
	mov qword ptr [rdi + 24], 0
	jmp .L5fb66
.L5fa14:
	lea r9, [rsi + rbx]
	mov qword ptr [rdi], r9
	mov qword ptr [rdi + 8], r8
	test r14b, r14b
	je .L5fb6f
	add rax, 3
	xor r8d, r8d
	jmp .L5fa3d
.L5fa31:
	inc r8
	cmp r8, rbx
	jae .L5fb6f
.L5fa3d:
	movzx r12d, byte ptr [rsi + r8]
	test r12b, r12b
	jns .L5fa31
	lea r10d, [r12 + 62]
	mov r9d, 1
	mov r11d, 191
	mov r15d, 128
	cmp r10b, 30
	jae .L5fad6
.L5fa64:
	mov r12, r8
	not r12
	add r12, rbx
	cmp r12, r9
	jb .L5fb52
	movzx r12d, byte ptr [rsi + r8 + 1]
	cmp r15d, r12d
	ja .L5fb52
	cmp r11d, r12d
	jb .L5fb52
	cmp r10b, 30
	jb .L5fac3
	cmp r9, 3
	mov r10d, 2
	lea r11, [rax + r8]
	cmovae r10, r9
	xor r15d, r15d
	dec r10
	.byte 0x0f,0x1f,0x40,0x00
.L5fab0:
	cmp byte ptr [r11 + r15], -64
	jge .L5fb52
	inc r15
	cmp r10, r15
	jne .L5fab0
.L5fac3:
	lea r8, [r8 + r9 + 1]
	cmp r8, rbx
	jb .L5fa3d
	jmp .L5fb6f
.L5fad6:
	mov r9d, r12d
	and r9b, -16
	cmp r9b, -32
	jne .L5fb0a
	mov r9d, 2
	cmp r12d, 224
	je .L5fb3c
	cmp r12d, 237
	jne .L5fa64
	mov r11d, 159
	jmp .L5fa64
.L5fb0a:
	lea r9d, [r12 + 16]
	cmp r9b, 4
	ja .L5fb52
	mov r9d, 3
	cmp r12d, 240
	je .L5fb47
	cmp r12d, 244
	jne .L5fa64
	mov r11d, 143
	jmp .L5fa64
.L5fb3c:
	mov r15d, 160
	jmp .L5fa64
.L5fb47:
	mov r15d, 144
	jmp .L5fa64
.L5fb52:
	mov eax, 4294967290
	lea rcx, [rip + aUtf8]
.L5fb5e:
	mov qword ptr [rdi + 16], rax
	mov qword ptr [rdi + 24], rcx
.L5fb66:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L5fb6f:
	mov r15, rdx
	mov rdi, rcx
	mov rdx, rbx
	mov r12, rcx
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [r12 + rbx], 0
	mov byte ptr [r15], r14b
	jmp .L5fb66
	int3
	int3
	int3
	int3
	int3
	.size decode_packet_string, . - decode_packet_string
.endif

// Reads a group of 32 and 64 bit values from a packet.
.ifndef FROM_C_decode_packet_value_group
	.section .text.decode_packet_value_group,"ax",@progbits
	.globl decode_packet_value_group
	.type decode_packet_value_group,@function
decode_packet_value_group:
	cmp dword ptr [rdi + 16], 0
	je .L5fb9a
	xor ecx, ecx
	jmp .L5fbd8
.L5fb9a:
	mov rax, qword ptr [rdi + 8]
	cmp rax, 4
	jae .L5fba8
	xor ecx, ecx
	jmp .L5fbc7
.L5fba8:
	mov rdx, qword ptr [rdi]
	lea r8, [rax - 4]
	lea rcx, [rdx + 4]
	mov qword ptr [rdi], rcx
	mov qword ptr [rdi + 8], r8
	test rdx, rdx
	je .L5fbe8
	mov ecx, dword ptr [rdx]
	cmp r8, 3
	ja .L5fbf0
.L5fbc7:
	mov eax, 4294967295
	mov qword ptr [rdi + 16], rax
	mov qword ptr [rdi + 24], 0
.L5fbd8:
	mov qword ptr [rsi], rcx
.L5fbdb:
	xor ecx, ecx
.L5fbdd:
	mov qword ptr [rsi + 8], rcx
.L5fbe1:
	xor eax, eax
	mov qword ptr [rsi + 16], rax
	ret
.L5fbe8:
	xor ecx, ecx
	cmp r8, 3
	jbe .L5fbc7
.L5fbf0:
	lea r8, [rdx + 8]
	lea r9, [rax - 8]
	mov qword ptr [rdi], r8
	mov qword ptr [rdi + 8], r9
	mov edx, dword ptr [rdx + 4]
	shl rdx, 32
	or rdx, rcx
	mov qword ptr [rsi], rdx
	cmp r9, 4
	jae .L5fc25
	mov eax, 4294967295
	mov qword ptr [rdi + 16], rax
	mov qword ptr [rdi + 24], 0
	jmp .L5fbdb
.L5fc25:
	mov rdx, qword ptr [rdi]
	lea r8, [rax - 12]
	lea rcx, [rdx + 4]
	mov qword ptr [rdi], rcx
	mov qword ptr [rdi + 8], r8
	test rdx, rdx
	je .L5fc57
	mov ecx, dword ptr [rdx]
	cmp r8, 3
	ja .L5fc5f
.L5fc44:
	mov eax, 4294967295
	mov qword ptr [rdi + 16], rax
	mov qword ptr [rdi + 24], 0
	jmp .L5fbdd
.L5fc57:
	xor ecx, ecx
	cmp r8, 3
	jbe .L5fc44
.L5fc5f:
	lea r8, [rdx + 8]
	add rax, -16
	mov qword ptr [rdi], r8
	mov qword ptr [rdi + 8], rax
	mov eax, dword ptr [rdx + 4]
	shl rax, 32
	or rax, rcx
	mov qword ptr [rsi + 8], rax
	mov rcx, qword ptr [rdi + 8]
	cmp rcx, 4
	jae .L5fc9c
	mov eax, 4294967295
	mov qword ptr [rdi + 16], rax
	mov qword ptr [rdi + 24], 0
	jmp .L5fbe1
.L5fc9c:
	mov rdx, qword ptr [rdi]
	lea r8, [rcx - 4]
	lea rax, [rdx + 4]
	mov qword ptr [rdi], rax
	mov qword ptr [rdi + 8], r8
	test rdx, rdx
	je .L5fcb7
	mov eax, dword ptr [rdx]
	jmp .L5fcb9
.L5fcb7:
	xor eax, eax
.L5fcb9:
	cmp r8, 4
	jae .L5fcd5
	mov ecx, 4294967295
	mov qword ptr [rdi + 16], rcx
	mov qword ptr [rdi + 24], 0
	mov qword ptr [rsi + 16], rax
	ret
.L5fcd5:
	lea r8, [rdx + 8]
	add rcx, -8
	mov qword ptr [rdi], r8
	mov qword ptr [rdi + 8], rcx
	mov ecx, dword ptr [rdx + 4]
	shl rcx, 32
	or rax, rcx
	mov qword ptr [rsi + 16], rax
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
	.size decode_packet_value_group, . - decode_packet_value_group
.endif

// Reads a counted list of typed values from a packet.
.ifndef FROM_C_decode_packet_value_list
	.section .text.decode_packet_value_list,"ax",@progbits
	.globl decode_packet_value_list
	.type decode_packet_value_list,@function
decode_packet_value_list:
	cmp dword ptr [rdi + 16], 0
	je .L5fd0a
.L5fd06:
	mov byte ptr [rdx], 0
.L5fd09:
	ret
.L5fd0a:
	mov rcx, qword ptr [rdi + 8]
	test rcx, rcx
	je .L5fdfe
	mov rax, qword ptr [rdi]
	dec rcx
	lea r8, [rax + 1]
	mov qword ptr [rdi], r8
	mov qword ptr [rdi + 8], rcx
	test rax, rax
	je .L5fd06
	movzx eax, byte ptr [rax]
	mov ecx, 64
	cmp al, 64
	cmovb ecx, eax
	mov byte ptr [rdx], cl
	test al, al
	je .L5fd09
	xor eax, eax
	mov ecx, 4294967295
	jmp .L5fd71
.L5fd49:
	mov qword ptr [rdi + 16], rcx
	mov qword ptr [rdi + 24], 0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5fd60:
	mov dword ptr [rsi + 8*rax + 4], r8d
	inc rax
	movzx r8d, byte ptr [rdx]
	cmp rax, r8
	jae .L5fd09
.L5fd71:
	cmp dword ptr [rdi + 16], 0
	mov r8d, 0
	jne .L5fdc0
	mov r8, qword ptr [rdi + 8]
	cmp r8, 3
	ja .L5fd98
	mov qword ptr [rdi + 16], rcx
	mov qword ptr [rdi + 24], 0
	xor r8d, r8d
	jmp .L5fdc0
.L5fd98:
	mov r9, qword ptr [rdi]
	add r8, -4
	lea r10, [r9 + 4]
	mov qword ptr [rdi], r10
	mov qword ptr [rdi + 8], r8
	mov r8d, 0
	test r9, r9
	je .L5fdc0
	mov r8d, dword ptr [r9]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5fdc0:
	mov dword ptr [rsi + 8*rax], r8d
	xor r8d, r8d
	cmp dword ptr [rdi + 16], 0
	jne .L5fd60
	mov r10, qword ptr [rdi + 8]
	cmp r10, 3
	jbe .L5fd49
	mov r9, qword ptr [rdi]
	add r10, -4
	lea r11, [r9 + 4]
	mov qword ptr [rdi], r11
	mov qword ptr [rdi + 8], r10
	test r9, r9
	je .L5fd60
	mov r8d, dword ptr [r9]
	jmp .L5fd60
.L5fdfe:
	mov eax, 4294967295
	mov qword ptr [rdi + 16], rax
	mov qword ptr [rdi + 24], 0
	jmp .L5fd06
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size decode_packet_value_list, . - decode_packet_value_list
.endif

// Unpacks one entity's state from a packet.
.ifndef FROM_C_decode_entity_state
	.section .text.decode_entity_state,"ax",@progbits
	.globl decode_entity_state
	.type decode_entity_state,@function
decode_entity_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	vxorps xmm0, xmm0, xmm0
	mov rbx, rsi
	mov r14, rdi
	vmovups ymmword ptr [rsi + 120], ymm0
	vmovups ymmword ptr [rsi + 96], ymm0
	vmovups ymmword ptr [rsi + 64], ymm0
	vmovups ymmword ptr [rsi + 32], ymm0
	vmovups ymmword ptr [rsi], ymm0
	cmp dword ptr [rdi + 16], 0
	jne .L5fe8b
	mov rax, qword ptr [r14 + 8]
	cmp rax, 1
	ja .L5fe6f
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .L5fe8b
.L5fe6f:
	mov rcx, qword ptr [r14]
	add rax, -2
	lea rdx, [rcx + 2]
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], rax
	test rcx, rcx
	je .L5fe8b
	movzx eax, word ptr [rcx]
	jmp .L5fe8d
.L5fe8b:
	xor eax, eax
.L5fe8d:
	lea rsi, [rbx + 24]
	mov rdi, r14
	mov word ptr [rbx], ax
	vzeroupper
	call decode_packet_value_group
	cmp dword ptr [r14 + 16], 0
	jne .L5fec5
	mov rax, qword ptr [r14 + 8]
	cmp rax, 3
	ja .L5fff6
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
.L5fec5:
	lea rax, [rbx + 52]
	mov dword ptr [rbx + 48], 0
	lea r15, [r14 + 8]
	mov dword ptr [rax], 0
.L5feda:
	mov dword ptr [rbx + 56], 0
.L5fee1:
	mov dword ptr [rbx + 60], 0
.L5fee8:
	mov byte ptr [rbx + 2], 0
.L5feec:
	mov dword ptr [rbx + 12], 0
	mov byte ptr [rbx + 3], 0
.L5fef7:
	mov byte ptr [rbx + 4], 0
.L5fefb:
	mov dword ptr [rbx + 16], 0
	movzx eax, word ptr [rbx]
	test al, 1
	je .L60107
	mov byte ptr [rbx + 7], 1
.L5ff11:
	mov dword ptr [rbx + 20], 0
.L5ff18:
	mov byte ptr [rbx + 5], 0
.L5ff1c:
	xor eax, eax
.L5ff1e:
	lea rsi, [rbx + 64]
	mov rdi, r14
	mov byte ptr [rbx + 6], al
	call decode_packet_value_group
	cmp dword ptr [r14 + 16], 0
	jne .L5ff52
	mov rax, qword ptr [r15]
	cmp rax, 3
	ja .L60013
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
.L5ff52:
	mov dword ptr [rbx + 88], 0
.L5ff59:
	mov dword ptr [rbx + 92], 0
.L5ff60:
	mov dword ptr [rbx + 96], 0
.L5ff67:
	lea rax, [rbx + 104]
	mov dword ptr [rbx + 100], 0
	mov dword ptr [rax], 0
.L5ff78:
	mov dword ptr [rbx + 108], 0
.L5ff7f:
	lea rax, [rbx + 116]
	mov dword ptr [rbx + 112], 0
	mov dword ptr [rax], 0
.L5ff90:
	mov dword ptr [rbx + 120], 0
.L5ff97:
	mov dword ptr [rbx + 124], 0
.L5ff9e:
	mov dword ptr [rbx + 128], 0
.L5ffa8:
	mov byte ptr [rbx + 132], 0
.L5ffaf:
	xor ecx, ecx
.L5ffb1:
	xor eax, eax
.L5ffb3:
	mov byte ptr [rbx + 133], al
	movzx eax, word ptr [rbx]
	test eax, 256
	je .L600b1
	mov byte ptr [rbx + 8], 1
	test cl, cl
	je .L600b1
	mov rdx, qword ptr [r15]
	cmp rdx, 3
	ja .L60092
	mov ecx, 4294967295
	mov qword ptr [r14 + 16], rcx
	mov qword ptr [r14 + 24], 0
	jmp .L600b1
.L5fff6:
	mov rcx, qword ptr [r14]
	add rax, -4
	lea rdx, [rcx + 4]
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], rax
	test rcx, rcx
	je .L60037
	vmovss xmm0, dword ptr [rcx]
	jmp .L6003b
.L60013:
	mov rdx, qword ptr [r14]
	lea rcx, [rdx + 4]
	mov qword ptr [r14], rcx
	lea rcx, [rax - 4]
	mov qword ptr [r14 + 8], rcx
	test rdx, rdx
	je .L60183
	vmovss xmm0, dword ptr [rdx]
	jmp .L60187
.L60037:
	vxorps xmm0, xmm0, xmm0
.L6003b:
	vmovss dword ptr [rbx + 48], xmm0
	lea rcx, [rbx + 52]
	lea r15, [r14 + 8]
	mov rax, qword ptr [r14 + 8]
	cmp rax, 3
	ja .L6006e
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	mov dword ptr [rcx], 0
	jmp .L5feda
.L6006e:
	mov rsi, qword ptr [r14]
	lea rdx, [rsi + 4]
	mov qword ptr [r14], rdx
	lea rdx, [rax - 4]
	mov qword ptr [r14 + 8], rdx
	test rsi, rsi
	je .L601cc
	vmovss xmm0, dword ptr [rsi]
	jmp .L601d0
.L60092:
	mov rcx, qword ptr [r14]
	add rdx, -4
	lea rsi, [rcx + 4]
	mov qword ptr [r14], rsi
	mov qword ptr [r14 + 8], rdx
	test rcx, rcx
	je .L600b1
	mov ecx, dword ptr [rcx]
	mov dword ptr [rbx + 134], ecx
.L600b1:
	test eax, 4096
	je .L60107
	mov byte ptr [rbx + 138], 1
	cmp dword ptr [r14 + 16], 0
	jne .L600fe
	mov rcx, qword ptr [r15]
	cmp rcx, 1
	ja .L600e2
	mov ecx, 4294967295
	mov qword ptr [r14 + 16], rcx
	mov qword ptr [r14 + 24], 0
	jmp .L600fe
.L600e2:
	mov rdx, qword ptr [r14]
	add rcx, -2
	lea rsi, [rdx + 2]
	mov qword ptr [r14], rsi
	mov qword ptr [r14 + 8], rcx
	test rdx, rdx
	je .L600fe
	movzx ecx, word ptr [rdx]
	jmp .L60100
.L600fe:
	xor ecx, ecx
.L60100:
	mov word ptr [rbx + 140], cx
.L60107:
	test eax, 2048
	je .L6029d
	cmp dword ptr [r14 + 16], 0
	vxorps xmm0, xmm0, xmm0
	je .L60124
	xor ecx, ecx
	jmp .L60247
.L60124:
	mov rdx, qword ptr [r15]
	cmp rdx, 1
	ja .L60145
	mov ecx, 4294967295
	mov qword ptr [r14 + 16], rcx
	mov qword ptr [r14 + 24], 0
	xor ecx, ecx
	jmp .L60247
.L60145:
	mov rsi, qword ptr [r14]
	lea rdi, [rdx - 2]
	lea rcx, [rsi + 2]
	mov qword ptr [r14], rcx
	mov qword ptr [r14 + 8], rdi
	test rsi, rsi
	je .L60214
	movzx ecx, word ptr [rsi]
	cmp rdi, 1
	ja .L60220
.L6016d:
	mov edx, 4294967295
	mov qword ptr [r14 + 16], rdx
	mov qword ptr [r14 + 24], 0
	jmp .L60247
.L60183:
	vxorps xmm0, xmm0, xmm0
.L60187:
	vmovss dword ptr [rbx + 88], xmm0
	cmp rcx, 4
	jae .L601a8
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .L5ff59
.L601a8:
	mov rdx, qword ptr [r14]
	lea rcx, [rdx + 4]
	mov qword ptr [r14], rcx
	lea rcx, [rax - 8]
	mov qword ptr [r14 + 8], rcx
	test rdx, rdx
	je .L602b0
	vmovss xmm0, dword ptr [rdx]
	jmp .L602b4
.L601cc:
	vxorps xmm0, xmm0, xmm0
.L601d0:
	vmovss dword ptr [rcx], xmm0
	cmp rdx, 4
	jae .L601f0
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .L5feda
.L601f0:
	mov rdx, qword ptr [r14]
	lea rcx, [rdx + 4]
	mov qword ptr [r14], rcx
	lea rcx, [rax - 8]
	mov qword ptr [r14 + 8], rcx
	test rdx, rdx
	je .L602f2
	vmovss xmm0, dword ptr [rdx]
	jmp .L602f6
.L60214:
	xor ecx, ecx
	cmp rdi, 1
	jbe .L6016d
.L60220:
	lea rdi, [rsi + 4]
	add rdx, -4
	mov qword ptr [r14], rdi
	mov qword ptr [r14 + 8], rdx
	movzx edx, word ptr [rsi + 2]
	mov esi, 32769
	cmp dx, 32770
	cmovge esi, edx
	movsx edx, si
	vcvtsi2ss xmm0, xmm15, edx
.L60247:
	movzx ecx, cx
	vmovss xmm3, dword ptr [rip + int_aee0fc]
	mov byte ptr [rbx + 9], 1
	vcvtsi2ss xmm1, xmm15, ecx
	vdivss xmm0, xmm0, dword ptr [rip + int_aedbf4]
	vmulss xmm1, xmm1, dword ptr [rip + online_protocol_int_aeda78]
	vmulss xmm1, xmm1, dword ptr [rip + int_aeda20]
	vaddss xmm2, xmm1, dword ptr [rip + int_aee04c]
	vmulss xmm0, xmm0, dword ptr [rip + online_protocol_int_aede5c]
	vcmpltss xmm3, xmm3, xmm1
	vblendvps xmm1, xmm1, xmm2, xmm3
	vmovss dword ptr [rbx + 144], xmm1
	vmovss dword ptr [rbx + 148], xmm0
.L6029d:
	and eax, 59135
	mov word ptr [rbx], ax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L602b0:
	vxorps xmm0, xmm0, xmm0
.L602b4:
	vmovss dword ptr [rbx + 92], xmm0
	cmp rcx, 4
	jae .L602d5
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .L5ff60
.L602d5:
	mov rdx, qword ptr [r14]
	lea rcx, [rdx + 4]
	mov qword ptr [r14], rcx
	lea rcx, [rax - 12]
	mov qword ptr [r14 + 8], rcx
	test rdx, rdx
	je .L60334
	vmovss xmm0, dword ptr [rdx]
	jmp .L60338
.L602f2:
	vxorps xmm0, xmm0, xmm0
.L602f6:
	vmovss dword ptr [rbx + 56], xmm0
	cmp rcx, 4
	jae .L60317
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .L5fee1
.L60317:
	mov rdx, qword ptr [r14]
	lea rcx, [rdx + 4]
	mov qword ptr [r14], rcx
	lea rcx, [rax - 12]
	mov qword ptr [r14 + 8], rcx
	test rdx, rdx
	je .L6037d
	vmovss xmm0, dword ptr [rdx]
	jmp .L60381
.L60334:
	vxorps xmm0, xmm0, xmm0
.L60338:
	vmovss dword ptr [rbx + 96], xmm0
	cmp rcx, 4
	jae .L60359
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .L5ff67
.L60359:
	mov rcx, qword ptr [r14]
	lea rdx, [rcx + 4]
	mov qword ptr [r14], rdx
	lea rdx, [rax - 16]
	mov qword ptr [r14 + 8], rdx
	test rcx, rcx
	je .L6042d
	vmovss xmm0, dword ptr [rcx]
	jmp .L60431
.L6037d:
	vxorps xmm0, xmm0, xmm0
.L60381:
	vmovss dword ptr [rbx + 60], xmm0
	test rcx, rcx
	je .L603d2
	mov rcx, qword ptr [r14]
	add rax, -13
	lea rdx, [rcx + 1]
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], rax
	test rcx, rcx
	je .L603e8
	movzx eax, byte ptr [rcx]
	mov byte ptr [rbx + 2], al
	cmp al, 6
	jbe .L603ec
	mov eax, 4294967290
	lea rcx, [rip + aMove]
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], rcx
	mov dword ptr [rbx + 12], 0
	mov word ptr [rbx + 3], 0
	jmp .L5fefb
.L603d2:
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .L5fee8
.L603e8:
	mov byte ptr [rbx + 2], 0
.L603ec:
	mov rax, qword ptr [r15]
	cmp rax, 3
	ja .L6040b
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .L5feec
.L6040b:
	mov rcx, qword ptr [r14]
	lea rdx, [rcx + 4]
	mov qword ptr [r14], rdx
	lea rdx, [rax - 4]
	mov qword ptr [r14 + 8], rdx
	test rcx, rcx
	je .L604ba
	mov esi, dword ptr [rcx]
	jmp .L604bc
.L6042d:
	vxorps xmm0, xmm0, xmm0
.L60431:
	lea rcx, [rbx + 104]
	vmovss dword ptr [rbx + 100], xmm0
	cmp rdx, 3
	ja .L6045c
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	mov dword ptr [rcx], 0
	jmp .L5ff78
.L6045c:
	mov rsi, qword ptr [r14]
	lea rdx, [rsi + 4]
	mov qword ptr [r14], rdx
	lea rdx, [rax - 20]
	mov qword ptr [r14 + 8], rdx
	test rsi, rsi
	je .L60479
	vmovss xmm0, dword ptr [rsi]
	jmp .L6047d
.L60479:
	vxorps xmm0, xmm0, xmm0
.L6047d:
	vmovss dword ptr [rcx], xmm0
	cmp rdx, 4
	jae .L6049d
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .L5ff78
.L6049d:
	mov rdx, qword ptr [r14]
	lea rcx, [rdx + 4]
	mov qword ptr [r14], rcx
	lea rcx, [rax - 24]
	mov qword ptr [r14 + 8], rcx
	test rdx, rdx
	je .L6052d
	vmovss xmm0, dword ptr [rdx]
	jmp .L60531
.L604ba:
	xor esi, esi
.L604bc:
	mov dword ptr [rbx + 12], esi
	test rdx, rdx
	je .L604fb
	mov rsi, rax
	lea rdx, [rcx + 5]
	add rsi, -5
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], rsi
	movzx ecx, byte ptr [rcx + 4]
	mov byte ptr [rbx + 3], cl
	je .L60517
	mov rcx, qword ptr [r14]
	lea rdx, [rcx + 1]
	mov qword ptr [r14], rdx
	lea rdx, [rax - 6]
	mov qword ptr [r14 + 8], rdx
	test rcx, rcx
	je .L6056f
	movzx esi, byte ptr [rcx]
	jmp .L60571
.L604fb:
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	mov word ptr [rbx + 3], 0
	jmp .L5fefb
.L60517:
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .L5fef7
.L6052d:
	vxorps xmm0, xmm0, xmm0
.L60531:
	vmovss dword ptr [rbx + 108], xmm0
	cmp rcx, 4
	jae .L60552
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .L5ff7f
.L60552:
	mov rcx, qword ptr [r14]
	lea rdx, [rcx + 4]
	mov qword ptr [r14], rdx
	lea rdx, [rax - 28]
	mov qword ptr [r14 + 8], rdx
	test rcx, rcx
	je .L605d8
	vmovss xmm0, dword ptr [rcx]
	jmp .L605dc
.L6056f:
	xor esi, esi
.L60571:
	mov byte ptr [rbx + 4], sil
	cmp rdx, 3
	ja .L60591
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .L5fefb
.L60591:
	lea rdx, [rcx + 5]
	add rax, -10
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], rax
	mov eax, dword ptr [rcx + 1]
	mov dword ptr [rbx + 16], eax
	movzx eax, word ptr [rbx]
	test al, 1
	je .L60107
	mov byte ptr [rbx + 7], 1
	mov rax, qword ptr [r15]
	cmp rax, 3
	ja .L60665
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .L5ff11
.L605d8:
	vxorps xmm0, xmm0, xmm0
.L605dc:
	lea rcx, [rbx + 116]
	vmovss dword ptr [rbx + 112], xmm0
	cmp rdx, 3
	ja .L60607
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	mov dword ptr [rcx], 0
	jmp .L5ff90
.L60607:
	mov rsi, qword ptr [r14]
	lea rdx, [rsi + 4]
	mov qword ptr [r14], rdx
	lea rdx, [rax - 32]
	mov qword ptr [r14 + 8], rdx
	test rsi, rsi
	je .L60624
	vmovss xmm0, dword ptr [rsi]
	jmp .L60628
.L60624:
	vxorps xmm0, xmm0, xmm0
.L60628:
	vmovss dword ptr [rcx], xmm0
	cmp rdx, 4
	jae .L60648
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .L5ff90
.L60648:
	mov rdx, qword ptr [r14]
	lea rcx, [rdx + 4]
	mov qword ptr [r14], rcx
	lea rcx, [rax - 36]
	mov qword ptr [r14 + 8], rcx
	test rdx, rdx
	je .L60680
	vmovss xmm0, dword ptr [rdx]
	jmp .L60684
.L60665:
	mov rcx, qword ptr [r14]
	lea rdx, [rcx + 4]
	mov qword ptr [r14], rdx
	lea rdx, [rax - 4]
	mov qword ptr [r14 + 8], rdx
	test rcx, rcx
	je .L606c2
	mov esi, dword ptr [rcx]
	jmp .L606c4
.L60680:
	vxorps xmm0, xmm0, xmm0
.L60684:
	vmovss dword ptr [rbx + 120], xmm0
	cmp rcx, 4
	jae .L606a5
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .L5ff97
.L606a5:
	mov rdx, qword ptr [r14]
	lea rcx, [rdx + 4]
	mov qword ptr [r14], rcx
	lea rcx, [rax - 40]
	mov qword ptr [r14 + 8], rcx
	test rdx, rdx
	je .L60720
	vmovss xmm0, dword ptr [rdx]
	jmp .L60724
.L606c2:
	xor esi, esi
.L606c4:
	mov dword ptr [rbx + 20], esi
	test rdx, rdx
	je .L6070a
	mov rsi, rax
	lea rdx, [rcx + 5]
	add rsi, -5
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], rsi
	movzx ecx, byte ptr [rcx + 4]
	mov byte ptr [rbx + 5], cl
	je .L60762
	mov rcx, qword ptr [r14]
	add rax, -6
	lea rdx, [rcx + 1]
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], rax
	test rcx, rcx
	je .L5ff1c
	movzx eax, byte ptr [rcx]
	jmp .L5ff1e
.L6070a:
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .L5ff18
.L60720:
	vxorps xmm0, xmm0, xmm0
.L60724:
	vmovss dword ptr [rbx + 124], xmm0
	cmp rcx, 3
	ja .L60745
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .L5ff9e
.L60745:
	mov rcx, qword ptr [r14]
	lea rdx, [rcx + 4]
	mov qword ptr [r14], rdx
	lea rdx, [rax - 44]
	mov qword ptr [r14 + 8], rdx
	test rcx, rcx
	je .L60778
	vmovss xmm0, dword ptr [rcx]
	jmp .L6077c
.L60762:
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .L5ff1c
.L60778:
	vxorps xmm0, xmm0, xmm0
.L6077c:
	vmovss dword ptr [rbx + 128], xmm0
	test rdx, rdx
	je .L607cc
	mov rsi, rax
	lea rdx, [rcx + 5]
	add rsi, -45
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], rsi
	movzx ecx, byte ptr [rcx + 4]
	mov byte ptr [rbx + 132], cl
	je .L607e2
	mov rdx, qword ptr [r14]
	add rax, -46
	lea rcx, [rdx + 1]
	mov qword ptr [r14], rcx
	mov cl, 1
	mov qword ptr [r14 + 8], rax
	test rdx, rdx
	je .L5ffb1
	movzx eax, byte ptr [rdx]
	jmp .L5ffb3
.L607cc:
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .L5ffa8
.L607e2:
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .L5ffaf
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size decode_entity_state, . - decode_entity_state
.endif

// Builds and sends the first realtime packet with the player's name and look.
.ifndef FROM_C_send_realtime_join_packet
	.section .text.send_realtime_join_packet,"ax",@progbits
	.globl send_realtime_join_packet
	.type send_realtime_join_packet,@function
send_realtime_join_packet:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 112
	lea rdi, [rip + keepalive_packet_buffer]
	mov edx, 13464
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov byte ptr [rip + data_4173c64], 1
	lea r14, [rip + clock_sample_table]
	mov ebx, 24
	movzx eax, byte ptr [rip + realtime_room_name_length]
	cmp rax, 24
	cmovb rbx, rax
	jbe .L60862
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L60850:
	cmp byte ptr [rbx + r14 + 26], -65
	jg .L60862
	dec rbx
	je .L60862
	cmp rbx, rax
	jb .L60850
.L60862:
	lea rdi, [rip + online_protocol_data_41755f9]
	lea rsi, [rip + block_411fd4a]
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbx + r14 + 350409], 0
	mov byte ptr [rip + realtime_join_name], bl
	cmp byte ptr [rip + online_protocol_byte_411fdd3], 0
	je .L608ed
	vmovaps ymm0, ymmword ptr [rip + block_ae98e0]
	movzx edx, byte ptr [rip + byte_411fd49]
	lea rbx, [rbp - 128]
	lea rsi, [rip + online_protocol_data_411fd63]
	mov qword ptr [rbp - 128], 0
	mov dword ptr [rbp - 24], 0
	mov rdi, rbx
	vmovups ymmword ptr [rbp - 120], ymm0
	vzeroupper
	call update_sha256
	lea rsi, [rip + online_protocol_block_411fe9d]
	mov edx, 16
	mov rdi, rbx
	call update_sha256
	lea rsi, [rip + online_protocol_data_4175612]
	mov rdi, rbx
	call finish_sha256
.L608ed:
	movzx eax, word ptr [rip + online_protocol_data_411fda8]
	lea rdi, [rip + realtime_send_buffer]
	lea rdx, [rbp - 128]
	mov esi, 1172
	mov word ptr [rip + online_protocol_data_4175636], ax
	mov eax, dword ptr [rip + online_protocol_data_411fda4]
	mov dword ptr [rip + online_protocol_data_4175632], eax
	vmovups ymm0, ymmword ptr [rip + block_411fdaa]
	vmovups ymmword ptr [rip + online_protocol_data_4175638], ymm0
	vzeroupper
	call build_realtime_packet
	test eax, eax
	js .L60959
	mov rcx, qword ptr [rip + realtime_send_function]
	test rcx, rcx
	je .L60960
	mov rdi, qword ptr [rip + realtime_send_context]
	lea rsi, [rip + realtime_send_buffer]
	mov edx, eax
	add rsp, 112
	pop rbx
	pop r14
	pop rbp
	jmp rcx
.L60959:
	inc qword ptr [rip + realtime_change_count]
.L60960:
	add rsp, 112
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
	.size send_realtime_join_packet, . - send_realtime_join_packet
.endif

// Copies received text into a fixed field, dropping bad characters.
.ifndef FROM_C_sanitize_chat_name
	.section .text.sanitize_chat_name,"ax",@progbits
	.globl sanitize_chat_name
	.type sanitize_chat_name,@function
sanitize_chat_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rdi + 128], ymm0
	vmovups ymmword ptr [rdi + 96], ymm0
	vmovups ymmword ptr [rdi + 64], ymm0
	vmovups ymmword ptr [rdi + 32], ymm0
	vmovups ymmword ptr [rdi], ymm0
	test edx, edx
	jle .L613b0
	mov r12, rsi
	xor eax, eax
	xor r13d, r13d
	xor r14d, r14d
	mov qword ptr [rbp - 56], rdi
	mov dword ptr [rbp - 44], edx
	jmp .L61231
	.byte 0x0f,0x1f,0x40,0x00
.L61220:
	mov r15d, eax
.L61223:
	mov eax, r15d
	mov r13d, ecx
	cmp ecx, edx
	jge .L613c2
.L61231:
	movsxd rsi, r13d
	movzx r15d, byte ptr [r12 + rsi]
	test r15b, r15b
	je .L613bf
	cmp r14d, 99
	jg .L613b5
	lea rcx, [rsi + 1]
	xor edi, edi
	cmp ecx, edx
	jge .L6125b
	movzx edi, byte ptr [r12 + rcx]
.L6125b:
	add rsi, r12
	test r15b, r15b
	js .L612e0
	mov edi, r15d
	mov ebx, 1
	sub dil, 32
	setne r9b
	cmp dil, 94
	setb dil
	and r15b, 125
	cmp r15b, 60
	setne r10b
	and r10b, dil
	test eax, eax
	setne r8b
	or r8b, r9b
	and r8b, r10b
.L61296:
	lea r15d, [rbx + rax]
	cmp r15d, 160
	setge dil
	test r8b, dil
	jne .L613b5
	test r8b, r8b
	je .L61220
	movsxd rdi, eax
	add rdi, qword ptr [rbp - 56]
	mov edx, ebx
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov edx, dword ptr [rbp - 44]
	add r13d, ebx
	inc r14d
	mov ecx, r13d
	jmp .L61223
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L612e0:
	lea r8d, [r15 + 62]
	mov r9d, 2
	cmp r8b, 30
	jb .L61320
	mov r8d, r15d
	mov r9d, 3
	and r8b, -16
	cmp r8b, -32
	je .L61320
	lea r10d, [r15 + 16]
	xor ebx, ebx
	mov r9d, 4
	mov r8d, 0
	cmp r10b, 4
	ja .L6132f
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L61320:
	lea r8d, [r9 + r13]
	cmp r8d, edx
	jle .L61337
	xor r8d, r8d
	mov ebx, r9d
.L6132f:
	cmp r15b, -32
	je .L61365
	jmp .L61371
.L61337:
	mov r10d, r9d
	mov r11d, 2
.L61340:
	movzx r8d, byte ptr [rsi + r11 - 1]
	cmp r8b, -64
	setl r8b
	jge .L61359
	cmp r11, r10
	lea r11, [r11 + 1]
	jb .L61340
.L61359:
	mov edx, dword ptr [rbp - 44]
	mov ebx, r9d
	cmp r15b, -32
	jne .L61371
.L61365:
	cmp edi, 160
	jb .L61220
.L61371:
	cmp r15b, -19
	jne .L61383
	cmp edi, 159
	ja .L61220
.L61383:
	cmp r15b, -16
	jne .L61395
	cmp edi, 144
	jb .L61220
.L61395:
	cmp r15b, -12
	jne .L61296
	cmp edi, 143
	ja .L61220
	jmp .L61296
.L613b0:
	xor r14d, r14d
	jmp .L613f7
.L613b5:
	mov r15d, eax
	test r15d, r15d
	jne .L613c7
	jmp .L613f7
.L613bf:
	mov r15d, eax
.L613c2:
	test r15d, r15d
	je .L613f7
.L613c7:
	mov rdx, qword ptr [rbp - 56]
	mov eax, r14d
	movsxd rcx, r15d
	sub eax, r15d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L613e0:
	cmp byte ptr [rdx + rcx - 1], 32
	jne .L613f7
	dec r14d
	mov byte ptr [rdx + rcx - 1], 0
	dec rcx
	jne .L613e0
	mov r14d, eax
.L613f7:
	mov eax, r14d
	add rsp, 24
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
	.size sanitize_chat_name, . - sanitize_chat_name
.endif

// Picks a transport and sends the first handshake packet.
.ifndef FROM_C_send_connect_request
	.section .text.send_connect_request,"ax",@progbits
	.globl send_connect_request
	.type send_connect_request,@function
send_connect_request:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	movzx ecx, byte ptr [rip + data_36c1541]
	movzx r14d, byte ptr [rip + online_connect_server_index]
	mov rbx, rdi
	movzx edx, cl
	bt edx, r14d
	jae .L61f50
	test dl, 2
	jne .L61fab
.L61f0e:
	or cl, 2
	cmp dword ptr [rip + has_server_value_changed], 0
	mov byte ptr [rip + data_36c1541], cl
	jne .L61f2c
	mov eax, dword ptr [rip + connect_expected_server_value]
	mov dword ptr [rip + connect_reply_server_value], eax
.L61f2c:
	mov edi, 1
	call start_server_transport
	mov r15d, 1
	test eax, eax
	jne .L62052
	movzx ecx, byte ptr [rip + data_36c1541]
	movzx edx, cl
	jmp .L61fab
.L61f50:
	mov eax, 1
	shlx eax, eax, r14d
	or cl, al
	cmp dword ptr [rip + has_server_value_changed], 0
	mov byte ptr [rip + data_36c1541], cl
	jne .L61f77
	mov eax, dword ptr [rip + connect_expected_server_value]
	mov dword ptr [rip + connect_reply_server_value], eax
.L61f77:
	mov edi, r14d
	call start_server_transport
	test eax, eax
	je .L61f98
	mov r15d, 1
	cmp r14d, 1
	jne .L62032
	jmp .L62052
.L61f98:
	movzx ecx, byte ptr [rip + data_36c1541]
	movzx edx, cl
	test dl, 2
	je .L61f0e
.L61fab:
	test dl, 4
	jne .L61fec
	or cl, 4
	cmp dword ptr [rip + has_server_value_changed], 0
	mov byte ptr [rip + data_36c1541], cl
	jne .L61fce
	mov eax, dword ptr [rip + connect_expected_server_value]
	mov dword ptr [rip + connect_reply_server_value], eax
.L61fce:
	mov edi, 2
	mov r14d, 2
	call start_server_transport
	test eax, eax
	jne .L62032
	movzx ecx, byte ptr [rip + data_36c1541]
	movzx edx, cl
.L61fec:
	xor eax, eax
	test dl, 8
	jne .L620bc
	or cl, 8
	cmp dword ptr [rip + has_server_value_changed], 0
	mov byte ptr [rip + data_36c1541], cl
	jne .L62015
	mov eax, dword ptr [rip + connect_expected_server_value]
	mov dword ptr [rip + connect_reply_server_value], eax
.L62015:
	mov edi, 3
	mov r14d, 3
	call start_server_transport
	test eax, eax
	mov eax, 0
	je .L620bc
.L62032:
	mov r15d, r14d
	shl r14d, 4
	lea rax, [rip + pointer_a36200]
	lea rdi, [rip + aVi2getherTryin]
	mov rsi, qword ptr [r14 + rax]
	xor eax, eax
	call log_printf
.L62052:
	vmovss xmm1, dword ptr [rip + int_aedf08]
	shl r15d, 4
	lea rax, [rip + pointer_a36200]
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rip + online_connect_packet]
	lea r8, [rip + addr]
	mov edx, 96
	xor ecx, ecx
	mov r9d, 16
	movzx eax, word ptr [r15 + rax + 10]
	vmovups xmmword ptr [rip + online_connect_packet_tail], xmm0
	add rax, rbx
	vmovups xmmword ptr [rip + online_send_sequence], xmm1
	mov qword ptr [rip + online_connect_sent_at], rbx
	mov qword ptr [rip + online_next_connect_at], rax
	mov edi, dword ptr [rip + online_server_socket]
	call qword ptr [rip + sendto_ptr]
	mov eax, 1
.L620bc:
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
	.size send_connect_request, . - send_connect_request
.endif

// Encrypts a message and sends it to the server.
.ifndef FROM_C_send_encrypted_packet
	.section .text.send_encrypted_packet,"ax",@progbits
	.globl send_encrypted_packet
	.type send_encrypted_packet,@function
send_encrypted_packet:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1240
	cmp dword ptr [rip + is_online_connected], 2
	mov ebx, dword ptr [rip + online_server_socket]
	mov r15d, dword ptr [rip + data_36c1620]
	setne al
	test ebx, ebx
	sets cl
	or cl, al
	cmp edx, 1177
	setge al
	cmp r15d, 4294967040
	setae r8b
	or r8b, al
	or r8b, cl
	jne .L621e9
	movzx eax, word ptr [rip + online_session_id]
	lea r13, [rbp - 1256]
	movsxd r12, edx
	mov byte ptr [rbp - 1264], dil
	inc r15d
	mov r14d, edx
	mov byte ptr [rbp - 1263], 3
	mov rdi, r13
	mov rdx, r12
	mov dword ptr [rip + data_36c1620], r15d
	mov word ptr [rbp - 1262], ax
	mov dword ptr [rbp - 1260], r15d
	call qword ptr [rip + memcpy_ptr]
	mov qword ptr [rbp - 56], 0
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 52], r15d
	lea r15, [rbp - 56]
	lea rdx, [rip + online_send_key]
	mov rdi, r13
	mov esi, r14d
	lea r12, [rbp + r12 - 1256]
	mov rcx, r15
	mov r13, rdx
	call chacha20_xor
	lea rcx, [rbp - 1264]
	mov rdx, r15
	mov rdi, r12
	mov rsi, r13
	mov r8d, 8
	lea r9, [rbp - 1256]
	mov dword ptr [rsp], r14d
	mov r15, rcx
	call poly1305_aead_tag
	add r14d, 24
	lea r8, [rip + addr]
	mov edi, ebx
	mov rsi, r15
	xor ecx, ecx
	mov r9d, 16
	movsxd rdx, r14d
	call qword ptr [rip + sendto_ptr]
.L621e9:
	add rsp, 1240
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
	.size send_encrypted_packet, . - send_encrypted_packet
.endif

// Checks that a record's length fits its type.
.ifndef FROM_C_is_menu_record_size_valid
	.section .text.is_menu_record_size_valid,"ax",@progbits
	.globl is_menu_record_size_valid
	.type is_menu_record_size_valid,@function
is_menu_record_size_valid:
	movzx ecx, byte ptr [rdi + 2]
	xor eax, eax
	lea edx, [rcx - 1]
	cmp edx, 67
	ja .L63858
	lea r8, [rip + jpt_63740]
	movsxd rdx, dword ptr [r8 + 4*rdx]
	add rdx, r8
	jmp rdx
	mov eax, 4
	jmp .L6379d
	cmp esi, 1
	mov edx, 4
	jmp .L63795
	xor edx, edx
	cmp esi, 1
	jmp .L63795
	cmp esi, 1
	mov edx, 8
	jmp .L63795
	mov eax, 20
	jmp .L6379d
	cmp esi, 1
	mov edx, 12
	jmp .L63795
	cmp esi, 1
	mov edx, 68
	jmp .L63795
	mov eax, 40
	jmp .L6379d
	mov eax, 16
	jmp .L6379d
	cmp esi, 1
	mov edx, 24
.L63795:
	mov eax, 65535
	cmove eax, edx
.L6379d:
	movzx edx, word ptr [rdi]
	cmp eax, 65535
	sete sil
	lea r8d, [rdx - 817]
	cmp r8w, 64727
	setb r8b
	or r8b, sil
	je .L637c5
	xor eax, eax
	movzx eax, al
	ret
.L637c5:
	movzx edx, dx
	lea esi, [rcx - 10]
	cmp esi, 14
	ja .L637e6
	lea rcx, [rip + jpt_637DE]
	movsxd rsi, dword ptr [rcx + 4*rsi]
	add rsi, rcx
	jmp rsi
	movzx ecx, byte ptr [rdi + 8]
	jmp .L6382b
.L637e6:
	cmp ecx, 64
	jne .L637fb
	movzx ecx, byte ptr [rdi + 8]
	mov esi, 28
	mov edi, 28
	jmp .L63835
.L637fb:
	add eax, 8
	cmp eax, edx
	sete al
	movzx eax, al
	ret
	movzx ecx, word ptr [rdi + 10]
	mov edi, 200
	mov esi, 4
	jmp .L63835
	movzx ecx, word ptr [rdi + 10]
	mov edi, 480
	mov esi, 1
	jmp .L63835
	movzx ecx, byte ptr [rdi + 10]
.L6382b:
	mov edi, 64
	mov esi, 8
.L63835:
	lea r8d, [rax + 8]
	cmp r8d, edx
	setbe r8b
	cmp ecx, edi
	setbe dil
	imul esi, ecx
	and dil, r8b
	lea eax, [rsi + rax + 8]
	cmp eax, edx
	sete al
	and al, dil
.L63858:
	movzx eax, al
	ret
	mov eax, 8
	jmp .L6379d
	mov eax, 12
	jmp .L6379d
	.size is_menu_record_size_valid, . - is_menu_record_size_valid
.endif

// Unsure: sends a server message of type 42.
.ifndef FROM_C_send_packet_type_42
	.section .text.send_packet_type_42,"ax",@progbits
	.globl send_packet_type_42
	.type send_packet_type_42,@function
send_packet_type_42:
	mov edi, 42
	jmp send_encrypted_packet
	int3
	int3
	int3
	int3
	int3
	int3
	.size send_packet_type_42, . - send_packet_type_42
.endif

// Handles join, leave, refusal and role messages of the realtime session.
.ifndef FROM_C_handle_realtime_server_event
	.section .text.handle_realtime_server_event,"ax",@progbits
	.globl handle_realtime_server_event
	.type handle_realtime_server_event,@function
handle_realtime_server_event:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 936
	mov rax, qword ptr [rip + realtime_last_packet_at]
	movabs r9, 2361183241434822607
	xor ecx, ecx
	mov rdx, rax
	shr rdx, 3
	mulx r15, r15, r9
	shr r15, 4
	cmp rax, -1
	mov eax, dword ptr [rsi]
	cmove r15d, ecx
	dec eax
	cmp eax, 7
	ja .L65f3e
	lea rcx, [rip + jpt_638DD]
	mov rbx, rsi
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov r12, qword ptr [rip + memset_ptr]
	lea rdi, [rbp - 975]
	mov edx, 787
	xor esi, esi
	call r12
	lea r14, [rip + realtime_player_table]
	mov edx, 2560
	xor esi, esi
	mov rdi, r14
	call r12
	mov dword ptr [rip + data_411fd34], 2
	lea rdi, [rip + byte_417aa20]
	movzx r12d, byte ptr [rbx + 4]
	mov byte ptr [rip + realtime_session_state], r12b
	mov byte ptr [rip + data_411fd39], 0
	mov word ptr [rip + realtime_event_kind], 3
	call qword ptr [rip + strlen_ptr]
	test r12b, r12b
	je .L63966
	xor ecx, ecx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L63950:
	cmp byte ptr [r14], r12b
	je .L645de
	inc rcx
	add r14, 40
	cmp rcx, 64
	jne .L63950
.L63966:
	lea rdx, [rip + realtime_player_table]
	xor ecx, ecx
	nop
.L63970:
	cmp byte ptr [rdx], 0
	je .L645c7
	inc rcx
	add rdx, 40
	cmp rcx, 64
	jne .L63970
	cmp byte ptr [rbx + 5], 0
	je .L64617
.L63990:
	movzx eax, byte ptr [rip + realtime_session_state]
	mov qword ptr [rbp - 112], r15
	xor r13d, r13d
	lea r12, [rip + clock_sample_table]
	xor r9d, r9d
	xor r15d, r15d
	mov qword ptr [rbp - 80], rbx
	jmp .L639d4
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L639c0:
	mov rbx, qword ptr [rbp - 80]
.L639c4:
	movzx ecx, byte ptr [rbx + 5]
	inc r13
	cmp r13, rcx
	jae .L645be
.L639d4:
	mov rsi, qword ptr [rbx + 24]
	lea rcx, [r13 + 8*r13]
	lea rcx, [rcx + 2*rcx]
	movzx edx, byte ptr [rsi + rcx]
	cmp dl, al
	je .L639c4
	add rsi, rcx
	movzx ecx, byte ptr [rsi + 1]
	test dl, dl
	je .L63a17
	xor edi, edi
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L63a00:
	cmp byte ptr [rdi + r12 + 371976], dl
	je .L63a75
	add rdi, 40
	cmp rdi, 2560
	jne .L63a00
.L63a17:
	xor edi, edi
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L63a20:
	cmp byte ptr [rdi + r12 + 371976], 0
	je .L63a3a
	add rdi, 40
	cmp rdi, 2560
	jne .L63a20
	jmp .L639c4
.L63a3a:
	mov rax, qword ptr [rbp - 112]
	vxorpd xmm0, xmm0, xmm0
	mov rbx, r9
	lea r14, [rdi + r12 + 371976]
	mov qword ptr [rdi + r12 + 372008], 0
	vmovupd ymmword ptr [rdi + r12 + 371976], ymm0
	mov byte ptr [rdi + r12 + 371976], dl
	mov dword ptr [rdi + r12 + 371984], eax
	jmp .L63a80
.L63a75:
	mov rbx, r9
	lea r14, [rdi + r12 + 371976]
.L63a80:
	movzx eax, cl
	add rsi, 2
	mov ecx, 24
	lea rdi, [r14 + 16]
	cmp al, 24
	cmovae eax, ecx
	movzx edx, al
	vzeroupper
	call sanitize_player_name
	movzx eax, byte ptr [rip + realtime_session_state]
	mov r9, rbx
	inc r9b
	cmp r15b, 27
	ja .L639c0
	movzx edx, r15b
	movzx ecx, byte ptr [r14]
	vmovupd xmm0, xmmword ptr [r14 + 16]
	inc r15b
	lea rsi, [rdx + 8*rdx]
	lea rsi, [rsi + 2*rsi]
	add rsi, rdx
	lea rdx, [rbp - 972]
	mov byte ptr [rdx + rsi], cl
	mov rcx, qword ptr [r14 + 32]
	vmovupd xmmword ptr [rdx + rsi + 4], xmm0
	mov qword ptr [rdx + rsi + 20], rcx
	jmp .L639c0
	cmp dword ptr [rip + realtime_player_count], 0
	je .L65f3e
	movzx eax, byte ptr [rip + realtime_local_slot]
	test al, al
	je .L65f3e
	cmp al, byte ptr [rip + realtime_session_state]
	je .L65f3e
	mov r14d, dword ptr [rip + realtime_pending_notice_count]
	cmp r14d, 24
	jl .L63b42
	lea rdi, [rip + data_41a4888]
	lea rsi, [rip + online_protocol_data_41a5058]
	mov edx, 46000
	call qword ptr [rip + memmove_ptr]
	dec r14d
.L63b42:
	lea eax, [r14 + 1]
	movsxd rcx, r14d
	mov dword ptr [rip + realtime_pending_notice_count], eax
	imul rcx, rcx, 2000
	lea rax, [rip + clock_sample_table]
	mov rdx, qword ptr [rbx + 16]
	mov qword ptr [rcx + rax + 543576], rdx
	mov word ptr [rcx + rax + 543584], 0
	movzx edi, byte ptr [rbx + 5]
	test dil, dil
	je .L648c6
	vmovapd xmm0, xmmword ptr [rip + block_ab5910]
	vmovsd xmm1, qword ptr [rip + long_aeea40]
	vbroadcastss xmm2, dword ptr [rip + int_aee1b8]
	vmovss xmm3, dword ptr [rip + online_protocol_int_aedc30]
	vmovss xmm4, dword ptr [rip + online_protocol_int_aedcb0]
	vmovss xmm5, dword ptr [rip + int_aedbe8]
	lea rax, [rcx + rax + 543576]
	mov edx, 56
	xor esi, esi
	xor r8d, r8d
	lea rcx, [rax + 16]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L63bd0:
	mov r9, qword ptr [rbx + 40]
	vmovsd xmm6, qword ptr [r9 + rdx - 48]
	vandpd xmm6, xmm6, xmm0
	vucomisd xmm1, xmm6
	jb .L63cc0
	vmovsd xmm6, qword ptr [r9 + rdx - 40]
	vandpd xmm6, xmm6, xmm0
	vucomisd xmm1, xmm6
	jb .L63cc0
	vmovsd xmm6, qword ptr [r9 + rdx - 32]
	vandpd xmm6, xmm6, xmm0
	vucomisd xmm1, xmm6
	jb .L63cc0
	vmovss xmm6, dword ptr [r9 + rdx - 20]
	vandps xmm6, xmm6, xmm2
	vucomiss xmm3, xmm6
	jb .L63cc0
	vmovss xmm6, dword ptr [r9 + rdx - 24]
	vandps xmm6, xmm6, xmm2
	vucomiss xmm3, xmm6
	jb .L63cc0
	vmovss xmm6, dword ptr [r9 + rdx - 12]
	vandps xmm6, xmm6, xmm2
	vucomiss xmm4, xmm6
	jb .L63cc0
	vmovss xmm6, dword ptr [r9 + rdx - 16]
	vandps xmm6, xmm6, xmm2
	vucomiss xmm4, xmm6
	jb .L63cc0
	vmovss xmm6, dword ptr [r9 + rdx]
	vandps xmm6, xmm6, xmm2
	vucomiss xmm5, xmm6
	jb .L63cc0
	vmovss xmm6, dword ptr [r9 + rdx - 4]
	vandps xmm6, xmm6, xmm2
	vucomiss xmm5, xmm6
	jb .L63cc0
	vmovss xmm6, dword ptr [r9 + rdx - 8]
	vandps xmm6, xmm6, xmm2
	vucomiss xmm5, xmm6
	jb .L63cc0
	lea rdi, [r9 + rdx - 56]
	movzx r9d, sil
	inc esi
	mov byte ptr [rax + 8], sil
	shl r9d, 6
	vmovupd ymm6, ymmword ptr [rdi]
	vmovups ymm7, ymmword ptr [rdi + 32]
	vmovups ymmword ptr [rcx + r9 + 32], ymm7
	vmovupd ymmword ptr [rcx + r9], ymm6
	movzx edi, byte ptr [rbx + 5]
	.byte 0x66,0x90
.L63cc0:
	lea r9, [r8 + 1]
	movzx r10d, dil
	cmp r9, r10
	jae .L63cde
	add rdx, 64
	cmp r8, 30
	mov r8, r9
	jb .L63bd0
.L63cde:
	movzx eax, sil
	jmp .L648c8
	inc qword ptr [rip + data_41a4838]
	cmp byte ptr [rbx + 5], 0
	je .L65f3e
	vmovapd xmm1, xmmword ptr [rip + block_ab5910]
	vmovsd xmm2, qword ptr [rip + long_aeea40]
	vbroadcastss xmm3, dword ptr [rip + int_aee1b8]
	vmovss xmm4, dword ptr [rip + int_aee210]
	vmovss xmm5, dword ptr [rip + int_aedbe8]
	vmovss xmm6, dword ptr [rip + online_protocol_int_aedcb0]
	vmovss xmm7, dword ptr [rip + int_aedae0]
	xor r13d, r13d
	lea r10, [rip + online_protocol_data_417b458]
	lea r11, [rip + clock_sample_table]
	lea rdi, [rip + realtime_marker_positions]
	jmp .L63d60
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L63d50:
	movzx eax, byte ptr [rbx + 5]
	inc r13
	cmp r13, rax
	jae .L65f3e
.L63d60:
	mov rax, qword ptr [rbx + 32]
	lea r12, [r13 + 4*r13]
	mov rcx, qword ptr [rbx + 16]
	mov r14d, 0
	shl r12, 5
	movzx edx, word ptr [rax + r12 + 2]
	movzx r15d, byte ptr [rax + r12]
	imul rdx, rdx, 1000
	sub rcx, rdx
	cmovae r14, rcx
	cmp r15b, byte ptr [rip + realtime_session_state]
	je .L63d50
	lea rcx, [rax + r12]
	vmovsd xmm0, qword ptr [rcx + 32]
	vandpd xmm0, xmm0, xmm1
	vucomisd xmm2, xmm0
	jb .L63d50
	vmovsd xmm0, qword ptr [rcx + 40]
	vandpd xmm0, xmm0, xmm1
	vucomisd xmm2, xmm0
	jb .L63d50
	vmovsd xmm0, qword ptr [rcx + 48]
	vandpd xmm0, xmm0, xmm1
	vucomisd xmm2, xmm0
	jb .L63d50
	vmovss xmm0, dword ptr [rcx + 56]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm4, xmm0
	jb .L63d50
	vmovss xmm0, dword ptr [rcx + 68]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm5, xmm0
	jb .L63d50
	vmovss xmm0, dword ptr [rcx + 64]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm5, xmm0
	jb .L63d50
	vmovss xmm0, dword ptr [rcx + 60]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm5, xmm0
	jb .L63d50
	cmp byte ptr [rcx + 15], 0
	je .L63f33
	vmovsd xmm0, qword ptr [rcx + 72]
	vandpd xmm0, xmm0, xmm1
	vucomisd xmm2, xmm0
	jb .L63d50
	vmovsd xmm0, qword ptr [rcx + 80]
	vandpd xmm0, xmm0, xmm1
	vucomisd xmm2, xmm0
	jb .L63d50
	vmovsd xmm0, qword ptr [rcx + 88]
	vandpd xmm0, xmm0, xmm1
	vucomisd xmm2, xmm0
	jb .L63d50
	vmovss xmm0, dword ptr [rcx + 108]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm6, xmm0
	jb .L63d50
	vmovss xmm0, dword ptr [rcx + 104]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm6, xmm0
	jb .L63d50
	vmovss xmm0, dword ptr [rcx + 100]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm6, xmm0
	jb .L63d50
	vmovss xmm0, dword ptr [rcx + 96]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm6, xmm0
	jb .L63d50
	vmovss xmm0, dword ptr [rcx + 120]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm5, xmm0
	jb .L63d50
	vmovss xmm0, dword ptr [rcx + 116]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm5, xmm0
	jb .L63d50
	vmovss xmm0, dword ptr [rcx + 112]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm5, xmm0
	jb .L63d50
	vmovss xmm0, dword ptr [rcx + 132]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm5, xmm0
	jb .L63d50
	vmovss xmm0, dword ptr [rcx + 128]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm5, xmm0
	jb .L63d50
	vmovss xmm0, dword ptr [rcx + 124]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm5, xmm0
	jb .L63d50
	vmovss xmm0, dword ptr [rcx + 136]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm7, xmm0
	jb .L63d50
.L63f33:
	mov rdx, r14
	shr rdx, 3
	mulx rcx, rcx, r9
	movzx edx, byte ptr [rip + realtime_marker_count]
	test rdx, rdx
	je .L63f7d
	shl edx, 3
	shr rcx, 4
	lea rsi, [rdx + 2*rdx]
	xor edx, edx
.L63f58:
	cmp byte ptr [rdx + r11 + 539416], r15b
	je .L63f6d
	add rdx, 24
	cmp rsi, rdx
	jne .L63f58
	jmp .L63f7d
.L63f6d:
	sub ecx, dword ptr [rdx + r11 + 539436]
	test ecx, ecx
	jle .L63d50
.L63f7d:
	mov rcx, r10
	xor edx, edx
	mov qword ptr [rbp - 80], 0
.L63f8a:
	imul rsi, rdx, 5152
	lea r10, [rsi + r11 + 374536]
	movzx esi, byte ptr [rsi + r11 + 374536]
	cmp sil, r15b
	je .L6402f
	mov r8, qword ptr [rbp - 80]
	test r8, r8
	cmovne r10, r8
	test sil, sil
	cmove r8, r10
	inc rdx
	add rcx, 5152
	mov qword ptr [rbp - 80], r8
	cmp rdx, 32
	jne .L63f8a
	mov rax, qword ptr [rbp - 80]
	lea r10, [rip + online_protocol_data_417b458]
	test rax, rax
	je .L63d50
	lea rdi, [rax + 24]
	mov edx, 5128
	xor esi, esi
	vmovaps xmmword ptr [rbp - 160], xmm3
	mov byte ptr [rax], r15b
	mov qword ptr [rbp - 112], rdi
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov rcx, qword ptr [rbp - 80]
	xor edx, edx
	mov qword ptr [rcx + 8], 100000
	mov qword ptr [rcx + 16], 250000
	mov rax, qword ptr [rbx + 32]
	lea rax, [rax + r12 + 8]
	xor r12d, r12d
	jmp .L641b0
.L6402f:
	mov esi, dword ptr [r10 + 24]
	lea r8, [r10 + 24]
	lea rax, [rax + r12 + 8]
	mov qword ptr [rbp - 112], r8
	mov rdx, rsi
	test esi, esi
	mov rsi, r10
	jle .L64072
	lea r8, [rsi + 32]
	xor r12d, r12d
	lea r10, [rip + online_protocol_data_417b458]
	mov qword ptr [rbp - 80], r8
.L6405c:
	cmp qword ptr [rcx], r14
	jae .L64082
	inc r12
	add rcx, 8
	cmp rdx, r12
	jne .L6405c
	mov r12d, edx
	jmp .L6408b
.L64072:
	vmovaps xmmword ptr [rbp - 160], xmm3
	xor r12d, r12d
	jmp .L641ad
.L64082:
	cmp qword ptr [rcx], r14
	je .L642d8
.L6408b:
	cmp edx, 32
	jne .L641a5
	test r12d, r12d
	je .L642d8
	vmovaps xmmword ptr [rbp - 160], xmm3
	mov dword ptr [rsi + 24], 31
	mov r15, rsi
	add rsi, 40
	mov edx, 248
	mov rdi, qword ptr [rbp - 80]
	mov qword ptr [rbp - 128], rax
	vzeroupper
	call qword ptr [rip + memmove_ptr]
	lea rdi, [r15 + 288]
	lea rsi, [r15 + 440]
	mov edx, 4712
	call qword ptr [rip + memmove_ptr]
	movsxd rax, r12d
	dec rax
	mov qword ptr [rbp - 96], rax
	cdqe
	mov qword ptr [rbp - 88], rax
	mov rcx, qword ptr [rbp - 80]
	lea rsi, [rcx + 8*rax]
	lea rdi, [rcx + 8*rax + 8]
	mov ecx, 32
	sub ecx, r12d
	movsxd rdx, ecx
	shl rdx, 3
	call qword ptr [rip + memmove_ptr]
	imul r12, qword ptr [rbp - 88], 152
	movsxd rax, dword ptr [r15 + 24]
	sub rax, qword ptr [rbp - 96]
	imul rdx, rax, 152
	lea rsi, [r15 + r12 + 288]
	lea rdi, [r15 + r12 + 440]
	call qword ptr [rip + memmove_ptr]
	mov rax, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 128]
	mov qword ptr [r15 + 8*rax + 32], r14
	vmovups ymm0, ymmword ptr [rcx + 120]
	vmovups ymmword ptr [r15 + r12 + 408], ymm0
	vmovups ymm0, ymmword ptr [rcx]
	vmovups ymm1, ymmword ptr [rcx + 32]
	vmovups ymm2, ymmword ptr [rcx + 64]
	vmovups ymm3, ymmword ptr [rcx + 96]
	vmovups ymmword ptr [r15 + r12 + 384], ymm3
	vmovups ymmword ptr [r15 + r12 + 352], ymm2
	vmovups ymmword ptr [r15 + r12 + 320], ymm1
	vmovups ymmword ptr [r15 + r12 + 288], ymm0
	mov ecx, dword ptr [r15 + 24]
	movzx r15d, byte ptr [r15]
	jmp .L64279
.L641a5:
	vmovaps xmmword ptr [rbp - 160], xmm3
.L641ad:
	mov rcx, rsi
.L641b0:
	mov qword ptr [rbp - 128], rax
	mov r8d, edx
	mov eax, r12d
	mov qword ptr [rbp - 88], rdx
	sub r8d, r12d
	mov qword ptr [rbp - 80], rax
	lea rsi, [rcx + 8*rax + 32]
	lea rdi, [rcx + 8*rax + 40]
	mov r12, rcx
	movsxd rax, r8d
	lea rdx, [8*rax]
	mov qword ptr [rbp - 136], rax
	vzeroupper
	call qword ptr [rip + memmove_ptr]
	imul rax, qword ptr [rbp - 80], 152
	mov qword ptr [rbp - 96], rax
	lea rsi, [r12 + rax + 288]
	lea rdi, [r12 + rax + 440]
	imul rdx, qword ptr [rbp - 136], 152
	call qword ptr [rip + memmove_ptr]
	mov rax, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 128]
	mov rdx, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 88]
	mov qword ptr [r12 + 8*rax + 32], r14
	vmovups ymm0, ymmword ptr [rsi]
	vmovups ymm1, ymmword ptr [rsi + 32]
	vmovups ymm2, ymmword ptr [rsi + 64]
	vmovups ymm3, ymmword ptr [rsi + 96]
	vmovups ymmword ptr [r12 + rdx + 288], ymm0
	vmovups ymmword ptr [r12 + rdx + 384], ymm3
	vmovups ymmword ptr [r12 + rdx + 352], ymm2
	vmovups ymmword ptr [r12 + rdx + 320], ymm1
	vmovups ymm0, ymmword ptr [rsi + 120]
	vmovups ymmword ptr [r12 + rdx + 408], ymm0
.L64279:
	vmovapd xmm1, xmmword ptr [rip + block_ab5910]
	vmovsd xmm2, qword ptr [rip + long_aeea40]
	vmovaps xmm3, xmmword ptr [rbp - 160]
	vmovss xmm4, dword ptr [rip + int_aee210]
	vmovss xmm5, dword ptr [rip + int_aedbe8]
	vmovss xmm6, dword ptr [rip + online_protocol_int_aedcb0]
	vmovss xmm7, dword ptr [rip + int_aedae0]
	mov rax, qword ptr [rbp - 112]
	inc ecx
	movabs r9, 2361183241434822607
	lea r10, [rip + online_protocol_data_417b458]
	lea r11, [rip + clock_sample_table]
	lea rdi, [rip + realtime_marker_positions]
	mov dword ptr [rax], ecx
.L642d8:
	movzx eax, byte ptr [rip + realtime_marker_count]
	test al, al
	je .L63d50
	mov rcx, rdi
	xor edx, edx
	jmp .L64337
.L642ee:
	dec al
	mov r12, rdi
	movzx esi, al
	mov byte ptr [rip + realtime_marker_count], al
	lea rdi, [rsi + 2*rsi]
	mov r8, qword ptr [r11 + 8*rdi + 539432]
	mov qword ptr [rcx + 16], r8
	vmovups xmm0, xmmword ptr [r11 + 8*rdi + 539416]
	mov rdi, r12
	vmovups xmmword ptr [rcx], xmm0
	mov dword ptr [rip + has_realtime_markers], 1
.L64327:
	inc rdx
	add rcx, 24
	cmp rdx, rsi
	jae .L63d50
.L64337:
	cmp byte ptr [rcx], r15b
	je .L642ee
	movzx esi, al
	jmp .L64327
	mov rbx, qword ptr [rbx + 48]
	mov byte ptr [rbp - 49], 0
	movzx esi, byte ptr [rbx]
	lea eax, [rsi - 1]
	cmp eax, 26
	ja .L6555e
	lea rcx, [rip + jpt_64366]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	movzx esi, byte ptr [rbx + 8]
	lea rdi, [rip + aRvUJoined]
	xor eax, eax
	call log_printf
	movzx eax, byte ptr [rbx + 8]
	cmp al, byte ptr [rip + realtime_session_state]
	je .L65f3e
	movzx ecx, byte ptr [rbx + 9]
	add rbx, 10
	test al, al
	je .L643b4
	mov edx, 64
	lea rdi, [rip + online_protocol_data_417aa48]
.L643a2:
	cmp byte ptr [rdi - 16], al
	je .L65ee7
	add rdi, 40
	dec rdx
	jne .L643a2
.L643b4:
	xor r14d, r14d
	lea r12, [rip + clock_sample_table]
.L643be:
	cmp byte ptr [r14 + r12 + 371976], 0
	je .L65e22
	add r14, 40
	cmp r14, 2560
	jne .L643be
	jmp .L65f3e
	cmp byte ptr [rbx + 5], 0
	je .L65f3e
	vbroadcastss xmm1, dword ptr [rip + int_aee1b8]
	vmovss xmm2, dword ptr [rip + int_aee0f8]
	xor r13d, r13d
	lea r14, [rip + clock_sample_table]
	lea rdi, [rip + realtime_marker_positions]
	mov r8d, 8
	lea rsi, [rbp - 976]
	jmp .L64950
	movzx esi, byte ptr [rbx + 6]
	lea rdi, [rip + aRvRefusedByThe]
	xor eax, eax
	call log_printf
	movzx esi, byte ptr [rbx + 6]
	mov edi, 1
	jmp .L6444c
	lea rdi, [rip + aRvServerClosed]
	xor eax, eax
	call log_printf
	xor edi, edi
	xor esi, esi
.L6444c:
	add rsp, 936
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp queue_realtime_state_notice
	movzx edi, word ptr [rbx + 72]
	movzx ecx, byte ptr [rbx + 4]
	mov rax, qword ptr [rbx + 16]
	mov rsi, qword ptr [rbx + 64]
	lea r8, [rip + realtime_player_table_dirty]
	xor r14d, r14d
	movzx edx, di
	nop
.L64480:
	cmp byte ptr [r8], cl
	je .L6449b
	inc r14
	add r8, 5152
	cmp r14, 32
	jne .L64480
	mov r14d, 32
.L6449b:
	test cl, cl
	je .L65f3e
	cmp cl, byte ptr [rip + realtime_session_state]
	lea r10d, [rdi - 1]
	mov r15, qword ptr [rip + realtime_box_range]
	setne r8b
	cmp r14d, 32
	setne r9b
	cmp r10w, 960
	setb r10b
	and r10b, r9b
	and r10b, r8b
	test r15, r15
	setne r8b
	and r8b, r10b
	cmp r8b, 1
	jne .L65f3e
	mov r13d, r14d
	lea r9, [rip + clock_sample_table]
	mov ebx, dword ptr [r9 + 4*r13 + 542308]
	lea r8d, [rbx + 1]
	and ebx, 7
	mov dword ptr [r9 + 4*r13 + 542308], r8d
	shl r13, 5
	lea r8, [r9 + r13]
	mov r9d, ebx
	mov r8d, dword ptr [r8 + 4*r9 + 542436]
	mov dword ptr [rip + realtime_event_sequence_word], r8d
	mov word ptr [rip + realtime_event_length], di
	lea rdi, [rip + online_protocol_data_4417070]
	mov byte ptr [rip + online_protocol_byte_4417066], cl
	mov byte ptr [rip + online_protocol_byte_4417067], 0
	mov qword ptr [rip + online_protocol_long_4417068], rax
	call qword ptr [rip + memcpy_ptr]
	lea eax, [rbx + 8*r14]
	mov esi, 4
	imul r14, rax, 976
	lea rax, [r14 + 166864]
	lea r15, [r14 + r15 + 166864]
	mov qword ptr [rbp - 80], rax
	mov rdi, r15
	mov r12d, dword ptr [rip + realtime_event_sequence_word]
	or r12d, 1
	mov dword ptr [rbp - 976], r12d
	inc r12d
	mov dword ptr [rbp - 48], r12d
	call is_realtime_box_write_allowed
	test eax, eax
	je .L65a1e
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L64be1
	lea rsi, [rbp - 976]
	mov rdi, r15
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L64bfb
.L645be:
	mov byte ptr [rbp - 975], r9b
	jmp .L6461a
.L645c7:
	vxorpd xmm0, xmm0, xmm0
	mov qword ptr [rdx + 32], 0
	vmovupd ymmword ptr [rdx], ymm0
	mov byte ptr [rdx], r12b
	mov dword ptr [rdx + 8], r15d
.L645de:
	lea rcx, [rcx + 4*rcx]
	lea rdx, [rip + clock_sample_table]
	cmp rax, 24
	lea rsi, [rip + byte_417aa20]
	lea rdi, [rdx + 8*rcx + 371992]
	mov edx, 24
	cmovb rdx, rax
	vzeroupper
	call sanitize_player_name
	cmp byte ptr [rbx + 5], 0
	jne .L63990
.L64617:
	xor r15d, r15d
.L6461a:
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
	lea rdi, [rip + realtime_event_ring_head]
	mov esi, 67
	mov byte ptr [rbp - 976], r15b
	cmp byte ptr [rip + realtime_marker_count], 0
	setne al
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	or dword ptr [rip + has_realtime_markers], eax
	mov byte ptr [rip + realtime_marker_count], 0
	call drain_shared_ring
	movzx esi, byte ptr [rip + realtime_session_state]
	movzx edx, byte ptr [rbx + 5]
	lea rdi, [rip + aRvJoinedAsUDAl]
	xor eax, eax
	call log_printf
	movzx eax, r15b
	movzx edx, byte ptr [rip + realtime_session_state]
	lea ecx, [rax + 8*rax]
	lea ecx, [rcx + 2*rcx]
	lea esi, [rax + rcx + 12]
	mov word ptr [rbp - 48], si
	mov byte ptr [rbp - 46], 64
	mov byte ptr [rbp - 45], dl
	mov dword ptr [rbp - 44], 0
	cmp al, 28
	ja .L6479f
	mov r14d, dword ptr [rip + realtime_event_ring_head]
	mov edx, dword ptr [rip + realtime_event_ring_positions]
	lea r12d, [rax + rcx + 19]
	and r12d, 16376
	mov esi, r14d
	sub esi, edx
	add esi, dword ptr [rip + data_3565fe8]
	cmp esi, r12d
	jae .L647aa
.L6479f:
	inc dword ptr [rip + realtime_dropped_event_count]
	jmp .L6484b
.L647aa:
	lea edi, [r14 - 1]
	mov r15d, 8
	mov r13, qword ptr [rip + memcpy_ptr]
	lea rsi, [rbp - 48]
	lea ebx, [rax + rcx + 4]
	and edi, edx
	sub r14d, edi
	cmp r14d, 8
	cmovae r14d, r15d
	add rdi, qword ptr [rip + realtime_event_ring_data]
	mov rdx, r14
	call r13
	mov rdi, qword ptr [rip + realtime_event_ring_data]
	sub r15d, r14d
	lea rsi, [rbp + r14 - 48]
	mov rdx, r15
	call r13
	mov eax, dword ptr [rip + realtime_event_ring_positions]
	mov r14d, dword ptr [rip + realtime_event_ring_head]
	lea rsi, [rbp - 976]
	add eax, 8
	lea edi, [r14 - 1]
	and edi, eax
	sub r14d, edi
	cmp r14d, ebx
	cmovae r14d, ebx
	add rdi, qword ptr [rip + realtime_event_ring_data]
	mov rdx, r14
	call r13
	mov rdi, qword ptr [rip + realtime_event_ring_data]
	sub ebx, r14d
	lea rsi, [rbp + r14 - 976]
	mov rdx, rbx
	call r13
	add dword ptr [rip + realtime_event_ring_positions], r12d
	inc dword ptr [rip + realtime_event_counters]
.L6484b:
	mov dword ptr [rip + int_41a487c], 0
	cmp byte ptr [rip + realtime_local_slot], 0
	je .L65f3e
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
	je .L65f3e
	movzx esi, byte ptr [rip + realtime_local_slot]
	mov edi, 12
	xor edx, edx
	xor ecx, ecx
	call push_shared_ring_record
	mov dword ptr [rip + is_realtime_roster_changed], 0
	jmp .L65f3e
.L648c6:
	xor eax, eax
.L648c8:
	add qword ptr [rip + long_41b2430], rax
	jmp .L65f3e
.L648d4:
	xor ecx, ecx
.L648d6:
	cmp ecx, eax
	mov edx, ecx
	sete cl
	lea rdx, [rdx + 2*rdx]
	add al, cl
	mov byte ptr [r14 + 8*rdx + 539416], r12b
	mov byte ptr [r14 + 8*rdx + 539417], r11b
	mov word ptr [r14 + 8*rdx + 539418], 0
	vmovss dword ptr [r14 + 8*rdx + 539420], xmm0
	vmovss dword ptr [r14 + 8*rdx + 539424], xmm5
	vmovss dword ptr [r14 + 8*rdx + 539428], xmm4
	vmovss dword ptr [r14 + 8*rdx + 539432], xmm3
	mov dword ptr [r14 + 8*rdx + 539436], r15d
	mov byte ptr [rip + realtime_marker_count], al
	mov dword ptr [rip + has_realtime_markers], 1
	.byte 0x66,0x90
.L64940:
	movzx eax, byte ptr [rbx + 5]
	inc r13
	cmp r13, rax
	jae .L65f3e
.L64950:
	mov rax, qword ptr [rbx + 56]
	lea rcx, [r13 + 4*r13]
	vmovss xmm3, dword ptr [rax + 4*rcx + 16]
	vandps xmm0, xmm3, xmm1
	vucomiss xmm2, xmm0
	jb .L64940
	lea rax, [rax + 4*rcx]
	vmovss xmm4, dword ptr [rax + 12]
	vandps xmm0, xmm4, xmm1
	vucomiss xmm2, xmm0
	jb .L64940
	vmovss xmm5, dword ptr [rax + 8]
	vandps xmm0, xmm5, xmm1
	vucomiss xmm2, xmm0
	jb .L64940
	mov rdx, qword ptr [rbx + 16]
	vmovss xmm0, dword ptr [rax + 4]
	movzx r11d, byte ptr [rax + 1]
	movzx r12d, byte ptr [rax]
	xor eax, eax
	shr rdx, 3
	and r11b, 3
	mulx r15, r15, r9
	shr r15, 4
.L649b0:
	cmp byte ptr [rax + r14 + 374536], r12b
	je .L649d4
	add rax, 5152
	cmp rax, 164864
	jne .L649b0
	xor eax, eax
	test r12b, r12b
	jne .L649e5
	jmp .L64940
.L649d4:
	lea rax, [rax + r14 + 374536]
	test r12b, r12b
	je .L64940
.L649e5:
	xor ecx, ecx
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L649f0:
	cmp byte ptr [rcx + r14 + 371976], r12b
	je .L64a0c
	add rcx, 40
	cmp rcx, 2560
	jne .L649f0
	jmp .L64940
.L64a0c:
	cmp r12b, byte ptr [rip + realtime_session_state]
	je .L64940
	test rax, rax
	je .L64a42
	movsxd rcx, dword ptr [rax + 24]
	test rcx, rcx
	je .L64a42
	mov rdx, qword ptr [rax + 8*rcx + 24]
	shr rdx, 3
	mulx rcx, rcx, r9
	shr rcx, 4
	cmp r15d, ecx
	js .L64940
.L64a42:
	movzx ecx, byte ptr [rip + realtime_marker_count]
	test rcx, rcx
	je .L64a89
	lea edx, [8*rcx]
	lea r10, [rdx + 2*rdx]
	xor edx, edx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L64a60:
	cmp byte ptr [rdx + r14 + 539416], r12b
	je .L64a75
	add rdx, 24
	cmp r10, rdx
	jne .L64a60
	jmp .L64a89
.L64a75:
	mov r10d, r15d
	sub r10d, dword ptr [rdx + r14 + 539436]
	test r10d, r10d
	jle .L64940
.L64a89:
	test rax, rax
	je .L64ba0
	mov byte ptr [rax], 0
	mov word ptr [rbp - 976], 8
	mov byte ptr [rbp - 974], 68
	mov byte ptr [rbp - 973], r12b
	mov dword ptr [rbp - 972], 0
	mov edx, dword ptr [rip + realtime_event_ring_head]
	mov eax, dword ptr [rip + realtime_event_ring_positions]
	mov r10d, edx
	sub r10d, eax
	add r10d, dword ptr [rip + data_3565fe8]
	cmp r10d, 7
	ja .L64ae0
	inc dword ptr [rip + realtime_dropped_event_count]
	jmp .L64ba0
.L64ae0:
	lea edi, [rdx - 1]
	and edi, eax
	sub edx, edi
	cmp edx, 8
	cmovae edx, r8d
	add rdi, qword ptr [rip + realtime_event_ring_data]
	mov qword ptr [rbp - 136], rdx
	vmovaps xmmword ptr [rbp - 80], xmm1
	vmovaps xmmword ptr [rbp - 112], xmm3
	vmovaps xmmword ptr [rbp - 160], xmm4
	vmovaps xmmword ptr [rbp - 128], xmm5
	mov byte ptr [rbp - 88], r11b
	vmovss dword ptr [rbp - 96], xmm0
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rbp - 136]
	mov rdi, qword ptr [rip + realtime_event_ring_data]
	mov edx, 8
	lea rsi, [rbp + rax - 976]
	sub edx, eax
	call qword ptr [rip + memcpy_ptr]
	vmovss xmm0, dword ptr [rbp - 96]
	vmovaps xmm5, xmmword ptr [rbp - 128]
	vmovaps xmm4, xmmword ptr [rbp - 160]
	vmovaps xmm3, xmmword ptr [rbp - 112]
	vmovss xmm2, dword ptr [rip + int_aee0f8]
	vmovaps xmm1, xmmword ptr [rbp - 80]
	add dword ptr [rip + realtime_event_ring_positions], 8
	movzx r11d, byte ptr [rbp - 88]
	inc dword ptr [rip + online_protocol_data_3566100]
	movzx ecx, byte ptr [rip + realtime_marker_count]
	lea rsi, [rbp - 976]
	mov r8d, 8
	lea rdi, [rip + realtime_marker_positions]
	movabs r9, 2361183241434822607
.L64ba0:
	movzx eax, cl
	test al, al
	je .L648d4
	mov edx, eax
	mov r10, rdi
	xor ecx, ecx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L64bc0:
	cmp byte ptr [r10], r12b
	je .L64bd3
	inc rcx
	add r10, 24
	cmp rdx, rcx
	jne .L64bc0
	mov ecx, eax
.L64bd3:
	cmp ecx, 63
	jbe .L648d6
	jmp .L64940
.L64be1:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 976]
	mov rsi, r15
	mov ecx, 4
	call write_game_memory
.L64bfb:
	test eax, eax
	jne .L65f3e
	mov r15, qword ptr [rip + realtime_box_range]
	movzx esi, word ptr [rip + realtime_event_length]
	add r14, 166868
	add r15, r14
	add rsi, 12
	mov rdi, r15
	mov qword ptr [rbp - 112], rsi
	call is_realtime_box_write_allowed
	test eax, eax
	je .L65954
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L659b2
	lea rsi, [rip + realtime_event_length]
	mov rdi, r15
	mov ecx, 1
	mov rdx, qword ptr [rbp - 112]
	call copy_game_memory_direct
	jmp .L659cb
	movzx eax, byte ptr [rbx + 8]
	test al, al
	je .L65f3e
	mov ecx, 64
	lea r14, [rip + online_protocol_data_417aa48]
.L64c75:
	cmp byte ptr [r14 - 16], al
	je .L65a77
	add r14, 40
	dec rcx
	jne .L64c75
	jmp .L65f3e
	movzx eax, byte ptr [rbx + 8]
	lea rdi, [rip + byte_a816a4]
	lea rsi, [rip + aOurBody]
	lea r8, [rip + aNothing]
	lea rdx, [rip + aAnd]
	test al, 1
	mov ecx, eax
	cmove rsi, rdi
	and ecx, 3
	cmovne r8, rdi
	cmp ecx, 3
	lea rcx, [rip + aTheStreet]
	cmovne rdx, r8
	test al, 2
	lea r8, [rip + aTheStreetIsSha]
	cmove rcx, rdi
	test al, 4
	lea rax, [rip + aTheStreetIsSha_0]
	cmove r8, rax
	cmp byte ptr [rip + online_protocol_data_411fd40], 0
	cmovne r8, rdi
	lea rdi, [rip + aRvTheOthersNee]
	xor eax, eax
	call log_printf
	movzx eax, byte ptr [rbx + 8]
	mov byte ptr [rip + realtime_event_kind], al
	mov qword ptr [rip + long_41b0410], -1
	mov qword ptr [rip + block_41a3e60], -1
	cmp byte ptr [rip + online_protocol_data_411fd40], 0
	jne .L65f3e
	lea rbx, [rbp - 976]
	mov edx, 816
	xor esi, esi
	mov rdi, rbx
	call qword ptr [rip + memset_ptr]
	mov rdi, rbx
	mov byte ptr [rbp - 976], 25
	mov byte ptr [rbp - 968], 32
	call queue_reliable_event
	test eax, eax
	sete byte ptr [rip + online_protocol_data_411fd40]
	jmp .L65f3e
	movzx eax, byte ptr [rbx + 9]
	mov byte ptr [rbp - 48], al
	mov byte ptr [rbp - 47], 0
	mov word ptr [rbp - 46], 0
	movzx ecx, byte ptr [rbx + 8]
	test cl, cl
	je .L65b05
	xor edx, edx
	lea rsi, [rip + clock_sample_table]
.L64d8b:
	cmp byte ptr [rdx + rsi + 371976], cl
	je .L65af6
	add rdx, 40
	cmp rdx, 2560
	jne .L64d8b
	jmp .L65b05
	mov rax, qword ptr [rbx + 8]
	vbroadcastss xmm1, dword ptr [rip + int_aee1b8]
	vmovss xmm2, dword ptr [rip + int_aedad8]
	mov qword ptr [rbp - 976], rax
	vmovss xmm0, dword ptr [rbx + 16]
	vmovss dword ptr [rbp - 968], xmm0
	vandps xmm0, xmm0, xmm1
	vucomiss xmm2, xmm0
	jb .L65f3e
	lea rdx, [rbp - 976]
	mov edi, 15
	xor esi, esi
	mov ecx, 12
	call push_shared_ring_record
	jmp .L65f3e
	cmp dword ptr [rip + realtime_player_count], 0
	je .L65f3e
	movzx eax, byte ptr [rip + realtime_local_slot]
	test al, al
	je .L65f3e
	cmp al, byte ptr [rip + realtime_session_state]
	je .L65f3e
	mov dword ptr [rbp - 968], 0
	cmp dword ptr [rip + online_protocol_data_3566034], 256
	movzx ecx, word ptr [rbx + 8]
	mov word ptr [rbp - 976], cx
	movzx ecx, byte ptr [rbx + 16]
	mov byte ptr [rbp - 974], cl
	movzx ecx, byte ptr [rbx + 17]
	mov byte ptr [rbp - 973], cl
	mov ecx, dword ptr [rbx + 12]
	mov dword ptr [rbp - 972], ecx
	movzx ecx, byte ptr [rbx + 18]
	mov byte ptr [rbp - 968], cl
	jae .L65d83
	mov ebx, dword ptr [rip + realtime_event_ring_head]
	mov word ptr [rbp - 48], 20
	mov byte ptr [rbp - 46], 17
	mov byte ptr [rbp - 45], al
	mov eax, dword ptr [rip + realtime_event_ring_positions]
	mov dword ptr [rbp - 44], 0
	mov ecx, ebx
	sub ecx, eax
	add ecx, dword ptr [rip + data_3565fe8]
	cmp ecx, 23
	jbe .L65d83
	lea edi, [rbx - 1]
	mov r14d, 8
	mov r15, qword ptr [rip + memcpy_ptr]
	lea rsi, [rbp - 48]
	and edi, eax
	sub ebx, edi
	cmp ebx, 8
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data]
	mov rdx, rbx
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 48]
	mov rdx, r14
	call r15
	mov eax, dword ptr [rip + realtime_event_ring_positions]
	mov ebx, dword ptr [rip + realtime_event_ring_head]
	mov r14d, 12
	lea rsi, [rbp - 976]
	add eax, 8
	lea edi, [rbx - 1]
	and edi, eax
	sub ebx, edi
	cmp ebx, 12
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data]
	mov rdx, rbx
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 976]
	mov rdx, r14
	call r15
	add dword ptr [rip + realtime_event_ring_positions], 24
	inc dword ptr [rip + online_protocol_data_3566034]
	jmp .L65f3e
	movzx r15d, byte ptr [rbx + 8]
	test r15b, r15b
	je .L65f3e
	xor eax, eax
	lea rcx, [rip + clock_sample_table]
.L64f5e:
	cmp byte ptr [rax + rcx + 371976], r15b
	je .L65bf7
	add rax, 40
	cmp rax, 2560
	jne .L64f5e
	jmp .L65f3e
	movzx r15d, byte ptr [rbx + 8]
	movzx r14d, byte ptr [rbx + 9]
	mov eax, dword ptr [rip + realtime_event_stage]
	cmp eax, 8
	jne .L64fb0
	lea rdi, [rip + online_protocol_data_41b2472]
	lea rsi, [rip + online_protocol_data_41b253b]
	mov edx, 1407
	call qword ptr [rip + memmove_ptr]
	mov eax, 7
.L64fb0:
	movsxd rcx, eax
	inc eax
	add rbx, 10
	imul rcx, rcx, 201
	mov dword ptr [rip + realtime_event_stage], eax
	lea rax, [rip + clock_sample_table]
	lea rdi, [rcx + rax + 599874]
	test r15d, r15d
	je .L65a51
	lea rdx, [rip + aUS]
	mov esi, 201
	mov ecx, r15d
	mov r8d, r14d
	mov r9, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	jmp .L65f3e
	mov eax, dword ptr [rip + realtime_notification_count]
	mov edi, 9
	xor esi, esi
	inc eax
	mov dword ptr [rip + realtime_notification_count], eax
	movzx ecx, word ptr [rbx + 8]
	imul edx, ecx, 11651
	shr edx, 24
	imul edx, edx, 1440
	sub ecx, edx
	lea rdx, [rbp - 976]
	mov word ptr [rbp - 976], cx
	mov word ptr [rip + realtime_session_seconds], cx
	mov ecx, 8
	mov word ptr [rbp - 974], 0
	mov dword ptr [rbp - 972], eax
	call push_shared_ring_record
	jmp .L65f3e
	movzx eax, word ptr [rbx + 10]
	cmp dword ptr [rip + realtime_event_stats_c], 256
	mov word ptr [rbp - 48], ax
	mov eax, dword ptr [rbx + 12]
	mov dword ptr [rbp - 46], eax
	movzx eax, byte ptr [rbx + 16]
	mov byte ptr [rbp - 42], al
	movzx eax, byte ptr [rbx + 17]
	mov byte ptr [rbp - 41], al
	jae .L65d83
	movzx eax, byte ptr [rbx + 8]
	mov r14d, dword ptr [rip + realtime_event_ring_head]
	mov word ptr [rbp - 976], 16
	mov byte ptr [rbp - 974], 16
	mov byte ptr [rbp - 973], al
	mov eax, dword ptr [rip + realtime_event_ring_positions]
	mov ecx, r14d
	mov dword ptr [rbp - 972], 0
	sub ecx, eax
	add ecx, dword ptr [rip + data_3565fe8]
	cmp ecx, 15
	jbe .L65d83
	lea edi, [r14 - 1]
	mov ebx, 8
	mov r15, qword ptr [rip + memcpy_ptr]
	lea rsi, [rbp - 976]
	and edi, eax
	sub r14d, edi
	cmp r14d, 8
	cmovae r14d, ebx
	add rdi, qword ptr [rip + realtime_event_ring_data]
	mov rdx, r14
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data]
	mov edx, 8
	lea rsi, [rbp + r14 - 976]
	sub edx, r14d
	call r15
	mov eax, dword ptr [rip + realtime_event_ring_positions]
	mov r14d, dword ptr [rip + realtime_event_ring_head]
	lea rsi, [rbp - 48]
	add eax, 8
	lea edi, [r14 - 1]
	and edi, eax
	sub r14d, edi
	cmp r14d, 8
	cmovae r14d, ebx
	add rdi, qword ptr [rip + realtime_event_ring_data]
	mov rdx, r14
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data]
	sub ebx, r14d
	lea rsi, [rbp + r14 - 48]
	mov rdx, rbx
	call r15
	add dword ptr [rip + realtime_event_ring_positions], 16
	inc dword ptr [rip + realtime_event_stats_c]
	jmp .L65f3e
	movzx eax, byte ptr [rbx + 8]
	xor edx, edx
	lea rcx, [rip + clock_sample_table]
	xor esi, esi
	mov byte ptr [rbp - 49], al
.L65184:
	cmp byte ptr [rsi + rcx + 374536], al
	je .L6597e
	add rsi, 5152
	cmp rsi, 164864
	jne .L65184
	jmp .L65986
	lea r14, [rbp - 976]
	mov edx, 516
	xor esi, esi
	mov rdi, r14
	call qword ptr [rip + memset_ptr]
	movzx eax, byte ptr [rbx + 9]
	mov ecx, 64
	lea rdi, [rbp - 972]
	lea rsi, [rbx + 12]
	cmp al, 64
	cmovb ecx, eax
	movzx r15d, cl
	mov byte ptr [rbp - 976], cl
	lea edx, [8*r15]
	call qword ptr [rip + memcpy_ptr]
	movzx esi, byte ptr [rbx + 8]
	lea ecx, [8*r15 + 4]
	mov edi, 10
	jmp .L6584b
	movzx eax, byte ptr [rbx + 8]
	cmp byte ptr [rip + realtime_local_slot], al
	je .L6526a
	lea rdi, [rip + realtime_event_ring_head]
	mov esi, 13
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	mov byte ptr [rip + realtime_local_slot], al
	mov dword ptr [rip + is_realtime_roster_changed], 1
	mov dword ptr [rip + realtime_pending_notice_count], 0
	call drain_shared_ring
	cmp dword ptr [rip + realtime_player_count], 0
	je .L6526a
	movzx esi, byte ptr [rip + realtime_local_slot]
	mov edi, 12
	xor edx, edx
	xor ecx, ecx
	call push_shared_ring_record
	mov dword ptr [rip + is_realtime_roster_changed], 0
.L6526a:
	movzx edx, byte ptr [rbx + 8]
	cmp dl, byte ptr [rip + realtime_session_state]
	lea rax, [rip + aHostIsUs]
	lea rcx, [rip + aHostIs]
	lea rsi, [rip + aNoHost]
	lea rdi, [rip + aRvAmbientSU]
	cmove rcx, rax
	test edx, edx
	cmovne rsi, rcx
	jmp .L65a45
	lea r14, [rbp - 972]
	mov edx, 800
	xor esi, esi
	mov rdi, r14
	call qword ptr [rip + memset_ptr]
	movzx eax, word ptr [rbx + 10]
	mov ecx, 200
	lea rsi, [rbx + 16]
	mov rdi, r14
	mov word ptr [rbp - 976], ax
	mov eax, dword ptr [rbx + 12]
	cmp al, -56
	cmovb ecx, eax
	movzx r15d, cl
	lea edx, [4*r15]
	mov word ptr [rbp - 974], r15w
	call qword ptr [rip + memcpy_ptr]
	movzx esi, byte ptr [rbx + 8]
	lea ecx, [4*r15 + 4]
	lea rdx, [rbp - 976]
	mov edi, 19
	call push_shared_ring_record
	jmp .L65f3e
	vmovss xmm1, dword ptr [rbx + 24]
	vbroadcastss xmm0, dword ptr [rip + int_aee1b8]
	vandps xmm2, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_aee0f8]
	vucomiss xmm1, xmm2
	jb .L65f3e
	vmovss xmm2, dword ptr [rbx + 20]
	vandps xmm2, xmm2, xmm0
	vucomiss xmm1, xmm2
	jb .L65f3e
	lea rax, [rbx + 16]
	vmovss xmm2, dword ptr [rax]
	vandps xmm0, xmm2, xmm0
	vucomiss xmm1, xmm0
	jb .L65f3e
	mov dword ptr [rbp - 960], 0
	cmp dword ptr [rip + online_protocol_data_3566040], 2048
	mov ecx, dword ptr [rbx + 12]
	mov dword ptr [rbp - 976], ecx
	mov rcx, qword ptr [rax]
	mov qword ptr [rbp - 972], rcx
	mov eax, dword ptr [rax + 8]
	mov dword ptr [rbp - 964], eax
	movzx eax, byte ptr [rbx + 28]
	mov byte ptr [rbp - 960], al
	jae .L65d83
	movzx eax, byte ptr [rbx + 8]
	mov ebx, dword ptr [rip + realtime_event_ring_head]
	mov word ptr [rbp - 48], 28
	mov byte ptr [rbp - 46], 20
	mov byte ptr [rbp - 45], al
	mov eax, dword ptr [rip + realtime_event_ring_positions]
	mov ecx, ebx
	mov dword ptr [rbp - 44], 0
	sub ecx, eax
	add ecx, dword ptr [rip + data_3565fe8]
	cmp ecx, 31
	jbe .L65d83
	lea edi, [rbx - 1]
	mov r14d, 8
	mov r15, qword ptr [rip + memcpy_ptr]
	lea rsi, [rbp - 48]
	and edi, eax
	sub ebx, edi
	cmp ebx, 8
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data]
	mov rdx, rbx
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 48]
	mov rdx, r14
	call r15
	mov eax, dword ptr [rip + realtime_event_ring_positions]
	mov ebx, dword ptr [rip + realtime_event_ring_head]
	mov r14d, 20
	lea rsi, [rbp - 976]
	add eax, 8
	lea edi, [rbx - 1]
	and edi, eax
	sub ebx, edi
	cmp ebx, 20
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data]
	mov rdx, rbx
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 976]
	mov rdx, r14
	call r15
	add dword ptr [rip + realtime_event_ring_positions], 32
	inc dword ptr [rip + online_protocol_data_3566040]
	jmp .L65f3e
	vmovsd xmm0, qword ptr [rbx + 16]
	vandpd xmm1, xmm0, xmmword ptr [rip + block_ab5910]
	vmovsd xmm0, qword ptr [rip + long_aeea40]
	vucomisd xmm0, xmm1
	jb .L65f3e
	vmovsd xmm1, qword ptr [rbx + 24]
	vandpd xmm1, xmm1, xmmword ptr [rip + block_ab5910]
	vucomisd xmm0, xmm1
	jb .L65f3e
	vmovsd xmm1, qword ptr [rbx + 32]
	vandpd xmm1, xmm1, xmmword ptr [rip + block_ab5910]
	vucomisd xmm0, xmm1
	jb .L65f3e
	vmovss xmm1, dword ptr [rbx + 48]
	vbroadcastss xmm0, dword ptr [rip + int_aee1b8]
	vandps xmm2, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_aee210]
	vucomiss xmm1, xmm2
	jb .L65f3e
	vmovss xmm2, dword ptr [rbx + 44]
	vandps xmm2, xmm2, xmm0
	vucomiss xmm1, xmm2
	jb .L65f3e
	lea rax, [rbx + 40]
	vmovss xmm2, dword ptr [rax]
	vandps xmm0, xmm2, xmm0
	vucomiss xmm1, xmm0
	jb .L65f3e
	lea rcx, [rbx + 16]
	mov edi, 6
	mov rdx, qword ptr [rcx + 16]
	mov qword ptr [rbp - 960], rdx
	lea rdx, [rbp - 976]
	vmovupd xmm0, xmmword ptr [rcx]
	vmovapd xmmword ptr [rbp - 976], xmm0
	mov rcx, qword ptr [rax]
	mov qword ptr [rbp - 952], rcx
	mov ecx, 40
	mov eax, dword ptr [rax + 8]
	mov dword ptr [rbp - 944], eax
	mov eax, dword ptr [rbx + 52]
	mov dword ptr [rbp - 940], eax
	jmp .L6589b
.L6555e:
	lea rdi, [rip + aRvEventU]
	xor eax, eax
	call log_printf
	jmp .L65f3e
	movzx eax, byte ptr [rbx + 9]
	lea rdi, [rip + aRvHitByUForU]
	mov byte ptr [rbp - 48], al
	mov byte ptr [rbp - 47], 0
	movzx eax, word ptr [rbx + 10]
	inc qword ptr [rip + online_protocol_data_41a4850]
	mov word ptr [rbp - 46], ax
	movzx eax, word ptr [rbx + 10]
	add qword ptr [rip + online_protocol_data_41a4858], rax
	xor eax, eax
	movzx esi, byte ptr [rbx + 8]
	movzx edx, word ptr [rbx + 10]
	call log_printf
	cmp dword ptr [rip + online_protocol_data_356600c], 64
	jae .L65d83
	movzx eax, byte ptr [rbx + 8]
	mov ebx, dword ptr [rip + realtime_event_ring_head]
	mov word ptr [rbp - 976], 12
	mov byte ptr [rbp - 974], 7
	mov byte ptr [rbp - 973], al
	mov eax, dword ptr [rip + realtime_event_ring_positions]
	mov ecx, ebx
	mov dword ptr [rbp - 972], 0
	sub ecx, eax
	add ecx, dword ptr [rip + data_3565fe8]
	cmp ecx, 15
	jbe .L65d83
	lea edi, [rbx - 1]
	mov r14d, 8
	mov r15, qword ptr [rip + memcpy_ptr]
	lea rsi, [rbp - 976]
	and edi, eax
	sub ebx, edi
	cmp ebx, 8
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data]
	mov rdx, rbx
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 976]
	mov rdx, r14
	call r15
	mov eax, dword ptr [rip + realtime_event_ring_positions]
	mov ebx, dword ptr [rip + realtime_event_ring_head]
	mov r14d, 4
	lea rsi, [rbp - 48]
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
	lea rsi, [rbp + rbx - 48]
	mov rdx, r14
	call r15
	add dword ptr [rip + realtime_event_ring_positions], 16
	inc dword ptr [rip + online_protocol_data_356600c]
	jmp .L65f3e
	cmp dword ptr [rip + realtime_player_count], 0
	je .L65f3e
	movzx eax, byte ptr [rip + realtime_local_slot]
	test al, al
	je .L65f3e
	cmp al, byte ptr [rip + realtime_session_state]
	jne .L65f3e
	movzx eax, word ptr [rbx + 8]
	cmp dword ptr [rip + online_protocol_data_3566028], 64
	mov word ptr [rbp - 48], ax
	movzx eax, byte ptr [rbx + 10]
	mov byte ptr [rbp - 46], al
	mov byte ptr [rbp - 45], 0
	jae .L65d83
	mov ebx, dword ptr [rip + realtime_event_ring_head]
	mov eax, dword ptr [rip + realtime_event_ring_positions]
	mov qword ptr [rbp - 976], 917516
	mov ecx, ebx
	sub ecx, eax
	add ecx, dword ptr [rip + data_3565fe8]
	cmp ecx, 15
	jbe .L65d83
	lea edi, [rbx - 1]
	mov r14d, 8
	mov r15, qword ptr [rip + memcpy_ptr]
	lea rsi, [rbp - 976]
	and edi, eax
	sub ebx, edi
	cmp ebx, 8
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data]
	mov rdx, rbx
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 976]
	mov rdx, r14
	call r15
	mov eax, dword ptr [rip + realtime_event_ring_positions]
	mov ebx, dword ptr [rip + realtime_event_ring_head]
	mov r14d, 4
	lea rsi, [rbp - 48]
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
	lea rsi, [rbp + rbx - 48]
	mov rdx, r14
	call r15
	add dword ptr [rip + realtime_event_ring_positions], 16
	inc dword ptr [rip + online_protocol_data_3566028]
	jmp .L65f3e
	cmp dword ptr [rip + realtime_player_count], 0
	je .L65f3e
	movzx r15d, byte ptr [rip + realtime_local_slot]
	test r15b, r15b
	je .L65f3e
	cmp r15b, byte ptr [rip + realtime_session_state]
	je .L65f3e
	lea r14, [rbp - 976]
	mov edx, 516
	xor esi, esi
	mov rdi, r14
	call qword ptr [rip + memset_ptr]
	movzx eax, word ptr [rbx + 8]
	mov ecx, 64
	lea rdi, [rbp - 972]
	mov word ptr [rbp - 976], ax
	movzx eax, byte ptr [rbx + 10]
	cmp al, 64
	cmovb ecx, eax
	add rbx, 12
	movzx r12d, cl
	mov rsi, rbx
	mov byte ptr [rbp - 974], cl
	lea edx, [8*r12]
	call qword ptr [rip + memcpy_ptr]
	inc qword ptr [rip + online_protocol_long_41b2440]
	lea ecx, [8*r12 + 4]
	movzx esi, r15b
	mov edi, 13
.L6584b:
	mov rdx, r14
	call push_shared_ring_record
	jmp .L65f3e
	mov rax, qword ptr [rbx + 12]
	lea rdx, [rbp - 976]
	mov edi, 22
	mov ecx, 16
	mov qword ptr [rbp - 976], rax
	mov eax, dword ptr [rbx + 20]
	mov dword ptr [rbp - 968], eax
	movzx eax, byte ptr [rbx + 9]
	mov byte ptr [rbp - 964], al
	cmp byte ptr [rbx + 10], 0
	setne byte ptr [rbp - 963]
	mov word ptr [rbp - 962], 0
.L6589b:
	movzx esi, byte ptr [rbx + 8]
	call push_shared_ring_record
	jmp .L65f3e
	movzx ecx, byte ptr [rbx + 9]
	mov byte ptr [rbp - 976], cl
	movzx edx, byte ptr [rbx + 10]
	mov byte ptr [rbp - 975], dl
	mov word ptr [rbp - 974], 0
	movzx eax, byte ptr [rbx + 8]
	test al, al
	je .L65a70
	xor esi, esi
	lea rdi, [rip + clock_sample_table]
.L658db:
	cmp byte ptr [rsi + rdi + 371976], al
	je .L65dea
	add rsi, 40
	cmp rsi, 2560
	jne .L658db
	jmp .L65e04
	movzx ecx, byte ptr [rbx + 8]
	cmp cl, byte ptr [rip + realtime_session_state]
	je .L65f3e
	movzx eax, byte ptr [rbx + 9]
	test cl, cl
	je .L65930
	lea rsi, [rip + realtime_player_table]
	xor edx, edx
.L6591b:
	cmp byte ptr [rsi], cl
	je .L65ecb
	inc rdx
	add rsi, 40
	cmp rdx, 64
	jne .L6591b
.L65930:
	lea rsi, [rip + realtime_player_table]
	xor edx, edx
.L65939:
	cmp byte ptr [rsi], 0
	je .L65eb5
	inc rdx
	add rsi, 40
	cmp rdx, 64
	jne .L65939
	jmp .L65f3e
.L65954:
	mov eax, dword ptr [rip + data_36c19b4]
	lea ecx, [rax + 1]
	mov dword ptr [rip + data_36c19b4], ecx
	test eax, eax
	jne .L65f3e
	mov rdx, qword ptr [rbp - 112]
	lea rdi, [rip + aRvWriteRefused]
	mov rsi, r14
	jmp .L65a45
.L6597e:
	lea rdx, [rsi + rcx + 374536]
.L65986:
	xor r12d, r12d
	test al, al
	je .L65c6c
	xor esi, esi
.L65993:
	cmp byte ptr [rsi + rcx + 371976], al
	je .L65c64
	add rsi, 40
	cmp rsi, 2560
	jne .L65993
	jmp .L65c6c
.L659b2:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + realtime_event_length]
	mov rsi, r15
	mov rcx, qword ptr [rbp - 112]
	call write_game_memory
.L659cb:
	test eax, eax
	jne .L65f3e
	mov dword ptr [rip + realtime_event_sequence_word], r12d
	mov esi, 4
	mov r14, qword ptr [rip + realtime_box_range]
	add r14, qword ptr [rbp - 80]
	mov rdi, r14
	call is_realtime_box_write_allowed
	test eax, eax
	je .L65a1e
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L65f04
	lea rsi, [rbp - 48]
	mov rdi, r14
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L65f1b
.L65a1e:
	mov eax, dword ptr [rip + data_36c19b4]
	lea ecx, [rax + 1]
	mov dword ptr [rip + data_36c19b4], ecx
	test eax, eax
	jne .L65f3e
	mov rsi, qword ptr [rbp - 80]
	lea rdi, [rip + aRvWriteRefused]
	mov edx, 4
.L65a45:
	xor eax, eax
	call log_printf
	jmp .L65f3e
.L65a51:
	lea rdx, [rip + aS_1]
	mov esi, 201
	mov ecx, r14d
	mov r8, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	jmp .L65f3e
.L65a70:
	xor eax, eax
	jmp .L65e04
.L65a77:
	cmp al, byte ptr [rip + realtime_session_state]
	je .L65f3e
	vxorpd xmm0, xmm0, xmm0
	mov byte ptr [rbp - 909], 0
	lea rdi, [rbp - 972]
	lea rdx, [rip + aSLeft]
	mov esi, 64
	mov rcx, r14
	vmovupd ymmword ptr [rbp - 941], ymm0
	vmovupd ymmword ptr [rbp - 973], ymm0
	mov byte ptr [rbp - 976], 2
	mov byte ptr [rbp - 975], al
	movzx eax, byte ptr [rbx + 9]
	mov byte ptr [rbp - 974], al
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	movzx esi, byte ptr [r14 - 16]
	lea rdx, [rbp - 976]
	mov edi, 67
	mov ecx, 68
	call push_shared_ring_record
	jmp .L65f3e
.L65af6:
	mov byte ptr [rdx + rsi + 371980], al
	mov dword ptr [rdx + rsi + 371988], r15d
.L65b05:
	cmp dword ptr [rip + online_protocol_data_3566038], 64
	jae .L65d83
	movzx eax, byte ptr [rbx + 8]
	mov ebx, dword ptr [rip + realtime_event_ring_head]
	mov word ptr [rbp - 976], 12
	mov byte ptr [rbp - 974], 18
	mov byte ptr [rbp - 973], al
	mov eax, dword ptr [rip + realtime_event_ring_positions]
	mov ecx, ebx
	mov dword ptr [rbp - 972], 0
	sub ecx, eax
	add ecx, dword ptr [rip + data_3565fe8]
	cmp ecx, 15
	jbe .L65d83
	lea edi, [rbx - 1]
	mov r14d, 8
	mov r15, qword ptr [rip + memcpy_ptr]
	lea rsi, [rbp - 976]
	and edi, eax
	sub ebx, edi
	cmp ebx, 8
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data]
	mov rdx, rbx
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 976]
	mov rdx, r14
	call r15
	mov eax, dword ptr [rip + realtime_event_ring_positions]
	mov ebx, dword ptr [rip + realtime_event_ring_head]
	mov r14d, 4
	lea rsi, [rbp - 48]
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
	lea rsi, [rbp + rbx - 48]
	mov rdx, r14
	call r15
	add dword ptr [rip + realtime_event_ring_positions], 16
	inc dword ptr [rip + online_protocol_data_3566038]
	jmp .L65f3e
.L65bf7:
	cmp r15b, byte ptr [rip + realtime_session_state]
	je .L65f3e
	movzx eax, byte ptr [rbx + 9]
	lea rdi, [rbp - 972]
	mov byte ptr [rbp - 976], al
	movzx eax, byte ptr [rbx + 10]
	mov byte ptr [rbp - 975], al
	movzx r14d, word ptr [rbx + 12]
	add rbx, 14
	mov rsi, rbx
	mov rdx, r14
	mov word ptr [rbp - 974], r14w
	call qword ptr [rip + memcpy_ptr]
	add r14d, 4
	movzx esi, r15b
	lea rdx, [rbp - 976]
	mov edi, 24
	mov ecx, r14d
	call push_shared_ring_record
	inc qword ptr [rip + long_41a4828]
	jmp .L65f3e
.L65c64:
	lea r12, [rsi + rcx + 371976]
.L65c6c:
	test rdx, rdx
	je .L65c74
	mov byte ptr [rdx], 0
.L65c74:
	movzx edx, byte ptr [rip + realtime_marker_count]
	test dl, dl
	je .L65cd4
	lea rsi, [rip + realtime_marker_positions]
	xor edi, edi
	jmp .L65cca
.L65c8a:
	dec dl
	movzx r8d, dl
	mov byte ptr [rip + realtime_marker_count], dl
	lea r9, [r8 + 2*r8]
	mov r10, qword ptr [rcx + 8*r9 + 539432]
	mov qword ptr [rsi + 16], r10
	vmovups xmm0, xmmword ptr [rcx + 8*r9 + 539416]
	vmovups xmmword ptr [rsi], xmm0
	mov dword ptr [rip + has_realtime_markers], 1
.L65cbe:
	inc rdi
	add rsi, 24
	cmp rdi, r8
	jae .L65cd4
.L65cca:
	cmp byte ptr [rsi], al
	je .L65c8a
	movzx r8d, dl
	jmp .L65cbe
.L65cd4:
	lea rbx, [rip + realtime_event_ring_head]
	lea r14, [rip + match_record_type]
	lea r15, [rbp - 49]
	mov esi, 21
	xor r8d, r8d
	mov rdi, rbx
	mov rdx, r14
	mov rcx, r15
	call drain_shared_ring
	mov rdi, rbx
	mov esi, 10
	mov rdx, r14
	mov rcx, r15
	xor r8d, r8d
	call drain_shared_ring
	movzx esi, byte ptr [rbp - 49]
	lea rdi, [rip + aRvULeft]
	xor eax, eax
	call log_printf
	movzx eax, byte ptr [rbp - 49]
	test r12, r12
	je .L65d48
	cmp al, byte ptr [rip + realtime_session_state]
	je .L65d48
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [r12 + 32], 0
	vmovups ymmword ptr [r12], ymm0
.L65d48:
	mov ebx, dword ptr [rip + realtime_event_ring_head]
	mov word ptr [rbp - 976], 8
	mov byte ptr [rbp - 974], 2
	mov byte ptr [rbp - 973], al
	mov eax, dword ptr [rip + realtime_event_ring_positions]
	mov dword ptr [rbp - 972], 0
	mov ecx, ebx
	sub ecx, eax
	add ecx, dword ptr [rip + data_3565fe8]
	cmp ecx, 7
	ja .L65d8e
.L65d83:
	inc dword ptr [rip + realtime_dropped_event_count]
	jmp .L65f3e
.L65d8e:
	lea edi, [rbx - 1]
	mov r14d, 8
	mov r15, qword ptr [rip + memcpy_ptr]
	lea rsi, [rbp - 976]
	and edi, eax
	sub ebx, edi
	cmp ebx, 8
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data]
	mov rdx, rbx
	vzeroupper
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 976]
	mov rdx, r14
	call r15
	add dword ptr [rip + realtime_event_ring_positions], 8
	inc dword ptr [rip + online_protocol_data_3565ff8]
	jmp .L65f3e
.L65dea:
	mov byte ptr [rsi + rdi + 371977], cl
	mov byte ptr [rsi + rdi + 371978], dl
	mov byte ptr [rsi + rdi + 371979], 1
	movzx eax, byte ptr [rbx + 8]
.L65e04:
	movzx esi, al
	lea rdx, [rbp - 976]
	mov edi, 21
	mov ecx, 4
	call push_shared_ring_record
	jmp .L65f3e
.L65e22:
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [r14 + r12 + 372008], 0
	cmp cl, 24
	lea rdi, [r14 + r12 + 371992]
	mov rsi, rbx
	vmovups ymmword ptr [r14 + r12 + 371976], ymm0
	mov byte ptr [r14 + r12 + 371976], al
	movzx eax, cl
	mov ecx, 24
	mov dword ptr [r14 + r12 + 371984], r15d
	cmovb ecx, eax
	movzx edx, cl
	vzeroupper
	call sanitize_player_name
	vmovupd xmm0, xmmword ptr [r14 + r12 + 371992]
	mov rax, qword ptr [r14 + r12 + 372008]
	movzx esi, byte ptr [r14 + r12 + 371976]
	lea rdx, [rbp - 976]
	mov edi, 1
	mov ecx, 24
	mov qword ptr [rbp - 960], rax
	vmovapd xmmword ptr [rbp - 976], xmm0
	call push_shared_ring_record
	jmp .L65f3e
.L65eb5:
	vxorpd xmm0, xmm0, xmm0
	mov qword ptr [rsi + 32], 0
	vmovupd ymmword ptr [rsi], ymm0
	mov byte ptr [rsi], cl
	mov dword ptr [rsi + 8], r15d
.L65ecb:
	lea rcx, [rdx + 4*rdx]
	lea rsi, [rip + clock_sample_table]
	add rbx, 10
	movzx eax, al
	lea rdi, [rsi + 8*rcx + 371992]
	jmp .L65eea
.L65ee7:
	movzx eax, cl
.L65eea:
	cmp al, 24
	mov ecx, 24
	mov rsi, rbx
	cmovb ecx, eax
	movzx edx, cl
	vzeroupper
	call sanitize_player_name
	jmp .L65f3e
.L65f04:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 48]
	mov rsi, r14
	mov ecx, 4
	call write_game_memory
.L65f1b:
	test eax, eax
	jne .L65f3e
	mov ecx, dword ptr [rip + realtime_event_sequence_word]
	lea rax, [rip + clock_sample_table]
	lea rax, [r13 + rax + 542436]
	mov dword ptr [rax + 4*rbx], ecx
	inc qword ptr [rip + online_protocol_data_41a4820]
.L65f3e:
	add rsp, 936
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
	.size handle_realtime_server_event, . - handle_realtime_server_event
.endif

// Copies a received name keeping only valid characters.
.ifndef FROM_C_sanitize_player_name_c1a70
	.section .text.sanitize_player_name_c1a70,"ax",@progbits
	.globl sanitize_player_name_c1a70
	.type sanitize_player_name_c1a70,@function
sanitize_player_name_c1a70:
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rdi + 16], 0
	vmovups xmmword ptr [rdi], xmm0
	test edx, edx
	jle .Lc1c7a
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	xor ecx, ecx
	movabs rbx, 288230376487256081
	xor r15d, r15d
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc1ab0:
	mov eax, r15d
	movzx r8d, byte ptr [rsi + rax]
	test r8b, r8b
	je .Lc1c7d
	mov r10, rax
	xor r9d, r9d
	inc r10
	cmp r10d, edx
	jge .Lc1ad4
	movzx r9d, byte ptr [rsi + r10]
.Lc1ad4:
	test r8b, r8b
	js .Lc1b30
	lea r10d, [r8 - 32]
	mov r12d, 1
	cmp r10b, 94
	ja .Lc1c66
	movzx r10d, r8b
	lea r11d, [r10 - 34]
	cmp r11d, 58
	ja .Lc1b05
	bt rbx, r11
	jb .Lc1c66
.Lc1b05:
	cmp r10d, 126
	je .Lc1c66
	cmp r8b, 32
	mov r12d, 1
	setne r11b
	test ecx, ecx
	setne r10b
	or r10b, r11b
	jmp .Lc1bf1
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lc1b30:
	lea r10d, [r8 + 62]
	mov r11d, 2
	cmp r10b, 30
	jb .Lc1b80
	mov r10d, r8d
	mov r11d, 3
	and r10b, -16
	cmp r10b, -32
	je .Lc1b80
	lea ebx, [r8 + 16]
	xor r12d, r12d
	mov r11d, 4
	mov r10d, 0
	cmp bl, 4
	movabs rbx, 288230376487256081
	ja .Lc1bbc
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc1b80:
	lea r10d, [r11 + r15]
	cmp r10d, edx
	jle .Lc1b8e
	xor r10d, r10d
	jmp .Lc1bb9
.Lc1b8e:
	movsxd r12, r15d
	mov r13d, r11d
	mov r14d, 2
	add r12, rsi
	nop dword ptr [rax]
.Lc1ba0:
	movzx r10d, byte ptr [r12 + r14 - 1]
	cmp r10b, -64
	setl r10b
	jge .Lc1bb9
	cmp r14, r13
	lea r14, [r14 + 1]
	jb .Lc1ba0
.Lc1bb9:
	mov r12d, r11d
.Lc1bbc:
	cmp r8b, -32
	jne .Lc1bcf
	cmp r9d, 160
	jb .Lc1c60
.Lc1bcf:
	cmp r8b, -19
	jne .Lc1be2
	cmp r9d, 159
	.byte 0x0f,0x87,0x7e,0x00,0x00,0x00
.Lc1be2:
	cmp r8b, -16
	jne .Lc1bf1
	cmp r9d, 144
	jb .Lc1c60
.Lc1bf1:
	cmp r8b, -12
	setne r8b
	cmp r9d, 144
	setb r9b
	or r9b, r8b
	cmp r9b, 1
	jne .Lc1c60
	test r10b, r10b
	je .Lc1c60
	lea r13d, [r12 + rcx]
	cmp r13d, 23
	jg .Lc1c66
	movsxd rcx, ecx
	add rax, rsi
	mov r8d, r12d
	mov rbx, rsi
	mov r14d, edx
	mov qword ptr [rbp - 48], rdi
	add rcx, rdi
	mov rsi, rax
	mov rdx, r8
	mov rdi, rcx
	call qword ptr [rip + memcpy_ptr]
	mov rdi, qword ptr [rbp - 48]
	mov rsi, rbx
	movabs rbx, 288230376487256081
	mov edx, r14d
	jmp .Lc1c69
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc1c60:
	mov r12d, 1
.Lc1c66:
	mov r13d, ecx
.Lc1c69:
	add r15d, r12d
	mov ecx, r13d
	cmp r15d, edx
	jl .Lc1ab0
	jmp .Lc1c80
.Lc1c7a:
	xor eax, eax
	ret
.Lc1c7d:
	mov r13d, ecx
.Lc1c80:
	xor eax, eax
	test r13d, r13d
	je .Lc1ca5
	movsxd rcx, r13d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lc1c90:
	cmp byte ptr [rdi + rcx - 1], 32
	jne .Lc1ca3
	mov byte ptr [rdi + rcx - 1], 0
	dec rcx
	jne .Lc1c90
	jmp .Lc1ca5
.Lc1ca3:
	mov eax, ecx
.Lc1ca5:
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
	.size sanitize_player_name_c1a70, . - sanitize_player_name_c1a70
.endif

// Reads the member list after a rejoin and matches the players.
.ifndef FROM_C_handle_rejoin_member_list_c21a0
	.section .text.handle_rejoin_member_list_c21a0,"ax",@progbits
	.globl handle_rejoin_member_list_c21a0
	.type handle_rejoin_member_list_c21a0,@function
handle_rejoin_member_list_c21a0:
	lea ecx, [rdi - 8]
	movzx eax, byte ptr [rip + roster_packet_sequence_v1003]
	add edi, 23
	test ecx, ecx
	cmovns edi, ecx
	sar edi, 5
	cmp edi, eax
	jne .Lc2282
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1080
	mov r12d, dword ptr [rip + session_member_capacity_v1003]
	lea rsi, [rip + data_4ef5c80]
	lea rdi, [rbp - 1120]
	shr r12d, 5
	cmp r12d, eax
	cmovae r12d, eax
	mov ebx, r12d
	shl ebx, 5
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	test r12d, r12d
	je .Lc224b
	mov r13d, r12d
	lea r14, [rbp - 1112]
	lea r15, [rbp - 96]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc2220:
	mov rdi, r15
	mov rsi, r14
	mov edx, 24
	call sanitize_player_name_c1a70
	vmovaps xmm0, xmmword ptr [rbp - 96]
	mov rax, qword ptr [rbp - 80]
	mov qword ptr [r14 + 16], rax
	vmovups xmmword ptr [r14], xmm0
	add r14, 32
	dec r13
	jne .Lc2220
.Lc224b:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	movabs rax, 627065225248
	je .Lc2291
	lea rsi, [rbp - 64]
	mov rdi, rax
	mov edx, 16
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	je .Lc22ac
.Lc2275:
	mov qword ptr [rip + menu_arena_size_v1003], 0
	jmp .Lc22f4
.Lc2282:
	mov edi, 4294967283
	mov esi, 3
	jmp finish_session_rejoin_c2420
.Lc2291:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 64]
	mov rsi, rax
	mov ecx, 16
	call read_game_memory_81670
	test eax, eax
	jne .Lc2275
.Lc22ac:
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rip + menu_arena_start_address_v1003], rax
	xor eax, eax
	cmp rcx, 16777217
	cmovb rax, rcx
	mov qword ptr [rip + menu_arena_size_v1003], rax
	jae .Lc22f4
	test r12d, r12d
	je .Lc2315
	mov rsi, qword ptr [rip + session_member_list_address_v1003]
	lea rdx, [rbp - 1120]
	mov edi, 6
	mov ecx, ebx
	call write_online_box_9ce80
	test eax, eax
	je .Lc2315
.Lc22f4:
	mov edi, 4294967283
	mov esi, 3
	call finish_session_rejoin_c2420
.Lc2303:
	add rsp, 1080
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lc2315:
	movzx eax, word ptr [rip + data_4ef5c7a]
	mov word ptr [rip + online_protocol_data_4497844], r12w
	mov word ptr [rip + online_protocol_data_4497846], ax
	inc dword ptr [rip + online_protocol_data_4497848]
	cmp qword ptr [rip + rejoin_deadline_at_v1003], 0
	movzx eax, byte ptr [rip + session_phase_v1003]
	setne cl
	test al, al
	setne dl
	and dl, cl
	cmp dl, 1
	jne .Lc237a
	lea rdi, [rip + aVi2getherBackI]
	xor eax, eax
	mov word ptr [rip + session_phase_v1003], 0
	call log_printf_7eef0
	and byte ptr [rip + data_4497826], -33
	mov qword ptr [rip + rejoin_deadline_at_v1003], 0
	jmp .Lc2303
.Lc237a:
	cmp dword ptr [rip + data_4497830], 1
	jne .Lc2303
	add al, -5
	mov dword ptr [rip + data_4497830], 0
	cmp al, -3
	ja .Lc2403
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
.Lc2403:
	mov word ptr [rip + session_phase_v1003], 0
	jmp .Lc2303
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size handle_rejoin_member_list_c21a0, . - handle_rejoin_member_list_c21a0
.endif

// Applies the server's player list and session rules.
.ifndef FROM_C_handle_roster_packet_c2660
	.section .text.handle_roster_packet_c2660,"ax",@progbits
	.globl handle_roster_packet_c2660
	.type handle_roster_packet_c2660,@function
handle_roster_packet_c2660:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	add edi, -20
	movzx r9d, byte ptr [rip + roster_packet_session_v1003]
	movsxd rax, edi
	imul rax, rax, 1321528399
	mov rcx, rax
	sar rax, 35
	shr rcx, 63
	add eax, ecx
	cmp eax, r9d
	jne .Lc2d90
	cmp dword ptr [rip + data_4497c0c], 0
	je .Lc2d90
	mov eax, dword ptr [rip + online_session_status_v1003]
	cmp eax, 3
	je .Lc2d90
	test eax, eax
	je .Lc2d90
	mov eax, dword ptr [rip + online_packet_header_v1003]
	cmp eax, dword ptr [rip + own_session_member_id_v1003]
	jne .Lc2d90
	movzx ecx, byte ptr [rip + roster_packet_counts_v1003]
	movzx ebx, byte ptr [rip + roster_packet_first_index_v1003]
	movzx r14d, byte ptr [rip + server_packet_body_v1003]
	cmp bl, cl
	mov byte ptr [rbp - 41], cl
	setae al
	cmp cl, 65
	setae cl
	cmp r14b, 65
	setae dl
	or dl, cl
	or dl, al
	jne .Lc2d90
	movzx r8d, word ptr [rip + roster_packet_sequence_v1003]
	cmp dword ptr [rip + has_roster_sequence_v1003], 0
	je .Lc272b
	mov eax, r8d
	sub ax, word ptr [rip + last_roster_sequence_v1003]
	test ax, ax
	jle .Lc2d90
.Lc272b:
	movzx eax, word ptr [rip + session_member_table_v1003]
	movzx ecx, byte ptr [rip + online_protocol_byte_50cbeaa]
	mov qword ptr [rbp - 64], rsi
	mov word ptr [rbp - 44], r8w
	mov qword ptr [rbp - 56], r9
	cmp r8w, ax
	jne .Lc276d
	cmp cl, byte ptr [rbp - 41]
	jne .Lc276d
	cmp byte ptr [rip + byte_50cbeab], r14b
	jne .Lc276d
	mov r15, qword ptr [rip + roster_update_stamp_v1003]
	bt r15, rbx
	jb .Lc2d90
	jmp .Lc27c4
.Lc276d:
	test cl, cl
	setne cl
	cmp r8w, ax
	sets al
	test cl, al
	jne .Lc2d90
	lea rdi, [rip + session_member_table_v1003]
	mov edx, 2064
	xor esi, esi
	xor r15d, r15d
	call qword ptr [rip + memset_ptr]
	movzx r8d, word ptr [rbp - 44]
	mov r9, qword ptr [rbp - 56]
	movzx eax, byte ptr [rbp - 41]
	mov word ptr [rip + session_member_table_v1003], r8w
	mov byte ptr [rip + online_protocol_byte_50cbeaa], al
	mov byte ptr [rip + byte_50cbeab], r14b
	bt r15, rbx
	jb .Lc2d90
.Lc27c4:
	movzx ecx, byte ptr [rbp - 41]
	mov eax, 1
	shlx rax, rax, rbx
	test r9, r9
	je .Lc296e
	mov qword ptr [rbp - 72], rax
	mov eax, dword ptr [rip + session_member_count_v1003]
	movzx r14d, byte ptr [rip + roster_member_total_v1003]
	mov qword ptr [rbp - 80], rcx
	xor ebx, ebx
	lea rdi, [rip + online_receive_buffer_v1003]
	lea r15, [rip + session_member_table_v1003]
	mov qword ptr [rbp - 96], rax
	shl rax, 5
	mov qword ptr [rbp - 88], rax
	jmp .Lc2842
.Lc280f:
	movzx r8d, word ptr [rbp - 44]
	mov r9, qword ptr [rbp - 56]
	lea rdi, [rip + online_receive_buffer_v1003]
	lea r15, [rip + session_member_table_v1003]
.Lc2826:
	movzx r14d, byte ptr [rip + roster_member_total_v1003]
	mov rcx, qword ptr [rbp - 112]
	mov word ptr [rcx + 2], ax
.Lc2836:
	inc rbx
	cmp rbx, r9
	je .Lc295f
.Lc2842:
	lea rax, [rbx + 4*rbx]
	mov edx, 0
	lea rcx, [rax + 4*rax]
	movzx eax, r14b
	add rcx, rbx
	movzx r13d, byte ptr [rdi + rcx + 28]
	test al, al
	je .Lc2881
	mov edx, eax
	shl edx, 5
	lea rsi, [rdx + r15 - 16]
	mov rdx, rax
	nop dword ptr [rax]
.Lc2870:
	cmp word ptr [rsi], r13w
	jb .Lc2881
	add rsi, -32
	dec rdx
	jne .Lc2870
	xor edx, edx
.Lc2881:
	test r13b, r13b
	je .Lc2836
	cmp r14b, 64
	je .Lc2836
	sub eax, edx
	mov r12d, edx
	jle .Lc28a2
	mov rdx, r12
	shl rdx, 5
	cmp word ptr [rdx + r15 + 16], r13w
	je .Lc2836
.Lc28a2:
	mov rdx, r12
	lea rcx, [rdi + rcx + 28]
	shl r12, 5
	shl rdx, 5
	lea rsi, [r12 + r15 + 16]
	mov qword ptr [rbp - 104], rcx
	lea rdi, [rdx + r15 + 48]
	movsxd rdx, eax
	mov qword ptr [rbp - 112], rsi
	shl rdx, 5
	call qword ptr [rip + memmove_ptr]
	mov rsi, qword ptr [rbp - 104]
	inc r14b
	lea rdi, [r12 + r15 + 24]
	mov edx, 24
	mov byte ptr [rip + roster_member_total_v1003], r14b
	mov qword ptr [r12 + r15 + 16], 0
	mov word ptr [r12 + r15 + 16], r13w
	add rsi, 2
	call sanitize_player_name_c1a70
	cmp dword ptr [rbp - 96], 0
	mov ax, 65535
	jle .Lc280f
	movzx r8d, word ptr [rbp - 44]
	mov r9, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 88]
	xor ecx, ecx
	lea rdi, [rip + online_receive_buffer_v1003]
	lea r15, [rip + session_member_table_v1003]
	lea rsi, [rip + session_member_slots_v1003]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc2940:
	cmp word ptr [rcx + rsi], r13w
	je .Lc2955
	add rcx, 32
	cmp rdx, rcx
	jne .Lc2940
	jmp .Lc2826
.Lc2955:
	movzx eax, word ptr [rcx + rsi + 2]
	jmp .Lc2826
.Lc295f:
	mov r15, qword ptr [rip + roster_update_stamp_v1003]
	mov rcx, qword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 72]
.Lc296e:
	or r15, rax
	cmp byte ptr [rbp - 41], 64
	mov rax, -1
	shlx rcx, rax, rcx
	mov qword ptr [rip + roster_update_stamp_v1003], r15
	not rcx
	cmove rcx, rax
	cmp r15, rcx
	jne .Lc2d90
	movzx r14d, byte ptr [rip + roster_member_total_v1003]
	test r14d, r14d
	je .Lc2d9f
	movzx eax, word ptr [rip + own_roster_id_v1003]
	cmp r14b, 4
	jae .Lc29bf
	xor ecx, ecx
	xor edx, edx
	jmp .Lc2c46
.Lc29bf:
	cmp r14b, 32
	jae .Lc29ce
	xor ecx, ecx
	xor edx, edx
	jmp .Lc2bc7
.Lc29ce:
	vpbroadcastd ymm2, dword ptr [rip + int_aedf08]
	vmovd xmm0, eax
	mov edx, r14d
	mov ecx, r14d
	vpxor xmm1, xmm1, xmm1
	xor esi, esi
	lea rdi, [rip + session_member_table_v1003]
	vpxor xmm3, xmm3, xmm3
	vpxor xmm4, xmm4, xmm4
	vpxor xmm5, xmm5, xmm5
	shr edx, 5
	and ecx, -32
	shl edx, 10
	vpbroadcastw xmm0, xmm0
.Lc2a08:
	vmovd xmm6, dword ptr [rsi + rdi + 16]
	vmovd xmm7, dword ptr [rsi + rdi + 272]
	vmovd xmm8, dword ptr [rsi + rdi + 528]
	vmovd xmm9, dword ptr [rsi + rdi + 784]
	vpinsrw xmm6, xmm6, word ptr [rsi + rdi + 48], 1
	vpinsrw xmm7, xmm7, word ptr [rsi + rdi + 304], 1
	vpinsrw xmm8, xmm8, word ptr [rsi + rdi + 560], 1
	vpinsrw xmm9, xmm9, word ptr [rsi + rdi + 816], 1
	vpinsrw xmm6, xmm6, word ptr [rsi + rdi + 80], 2
	vpinsrw xmm7, xmm7, word ptr [rsi + rdi + 336], 2
	vpinsrw xmm8, xmm8, word ptr [rsi + rdi + 592], 2
	vpinsrw xmm9, xmm9, word ptr [rsi + rdi + 848], 2
	vpinsrw xmm6, xmm6, word ptr [rsi + rdi + 112], 3
	vpinsrw xmm7, xmm7, word ptr [rsi + rdi + 368], 3
	vpinsrw xmm8, xmm8, word ptr [rsi + rdi + 624], 3
	vpinsrw xmm9, xmm9, word ptr [rsi + rdi + 880], 3
	vpinsrw xmm6, xmm6, word ptr [rsi + rdi + 144], 4
	vpinsrw xmm7, xmm7, word ptr [rsi + rdi + 400], 4
	vpinsrw xmm8, xmm8, word ptr [rsi + rdi + 656], 4
	vpinsrw xmm9, xmm9, word ptr [rsi + rdi + 912], 4
	vpinsrw xmm6, xmm6, word ptr [rsi + rdi + 176], 5
	vpinsrw xmm7, xmm7, word ptr [rsi + rdi + 432], 5
	vpinsrw xmm8, xmm8, word ptr [rsi + rdi + 688], 5
	vpinsrw xmm9, xmm9, word ptr [rsi + rdi + 944], 5
	vpinsrw xmm6, xmm6, word ptr [rsi + rdi + 208], 6
	vpinsrw xmm7, xmm7, word ptr [rsi + rdi + 464], 6
	vpinsrw xmm8, xmm8, word ptr [rsi + rdi + 720], 6
	vpinsrw xmm9, xmm9, word ptr [rsi + rdi + 976], 6
	vpinsrw xmm6, xmm6, word ptr [rsi + rdi + 240], 7
	vpinsrw xmm7, xmm7, word ptr [rsi + rdi + 496], 7
	vpinsrw xmm8, xmm8, word ptr [rsi + rdi + 752], 7
	vpinsrw xmm9, xmm9, word ptr [rsi + rdi + 1008], 7
	add rsi, 1024
	vpcmpeqw xmm6, xmm6, xmm0
	vpmovzxwd ymm6, xmm6
	vpand ymm6, ymm6, ymm2
	vpor ymm1, ymm1, ymm6
	vpcmpeqw xmm6, xmm7, xmm0
	vpmovzxwd ymm6, xmm6
	vpand ymm6, ymm6, ymm2
	vpor ymm3, ymm3, ymm6
	vpcmpeqw xmm6, xmm8, xmm0
	vpmovzxwd ymm6, xmm6
	vpand ymm6, ymm6, ymm2
	vpor ymm4, ymm4, ymm6
	vpcmpeqw xmm6, xmm9, xmm0
	vpmovzxwd ymm6, xmm6
	vpand ymm6, ymm6, ymm2
	vpor ymm5, ymm5, ymm6
	cmp rdx, rsi
	jne .Lc2a08
	vpor ymm0, ymm3, ymm1
	vpor ymm0, ymm4, ymm0
	vpor ymm0, ymm5, ymm0
	vextracti128 xmm1, ymm0, 1
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vmovd edx, xmm0
	cmp ecx, r14d
	je .Lc2c70
	test r14b, 28
	je .Lc2c46
.Lc2bc7:
	vpbroadcastd xmm2, dword ptr [rip + int_aedf08]
	vmovd xmm1, eax
	mov rsi, rcx
	mov ecx, r14d
	vmovd xmm0, edx
	lea rdi, [rip + session_member_table_v1003]
	mov edx, esi
	and ecx, -4
	shl edx, 5
	sub rsi, rcx
	vpbroadcastw xmm1, xmm1
	lea rdx, [rdx + rdi + 112]
.Lc2bfa:
	vmovd xmm3, dword ptr [rdx - 96]
	vpinsrw xmm3, xmm3, word ptr [rdx - 64], 1
	vpinsrw xmm3, xmm3, word ptr [rdx - 32], 2
	vpinsrw xmm3, xmm3, word ptr [rdx], 3
	sub rdx, -128
	add rsi, 4
	vpcmpeqw xmm3, xmm3, xmm1
	vpmovzxwd xmm3, xmm3
	vpand xmm3, xmm3, xmm2
	vpor xmm0, xmm0, xmm3
	jne .Lc2bfa
	vpshufd xmm1, xmm0, 238
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vmovd edx, xmm0
	cmp ecx, r14d
	je .Lc2c70
.Lc2c46:
	mov esi, ecx
	lea rdi, [rip + session_member_table_v1003]
	shl esi, 5
	lea rsi, [rsi + rdi + 16]
	mov rdi, r14
	sub rdi, rcx
.Lc2c5d:
	xor ecx, ecx
	cmp word ptr [rsi], ax
	sete cl
	add rsi, 32
	or edx, ecx
	dec rdi
	jne .Lc2c5d
.Lc2c70:
	test edx, edx
	je .Lc2d9f
	lea rdi, [rip + session_member_slots_v1003]
	lea rsi, [rip + online_protocol_data_50cbeb8]
	mov edx, 2048
	movzx r15d, r8w
	mov ebx, r8d
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov ecx, dword ptr [rip + data_4ef5c84]
	movzx eax, byte ptr [rip + online_protocol_data_4ef5c83]
	movzx r10d, byte ptr [rip + online_protocol_data_4ef5c85]
	movzx r8d, word ptr [rip + data_4ef5c7e]
	movzx r9d, word ptr [rip + data_4ef5c80]
	xor edx, edx
	mov word ptr [rip + last_roster_sequence_v1003], bx
	movzx r11d, byte ptr [rip + online_protocol_data_4ef5c89]
	lea rbx, [rip + aPublic_1]
	mov dword ptr [rip + session_member_count_v1003], r14d
	cmp cl, 65
	mov word ptr [rip + data_4497c26], r8w
	mov word ptr [rip + roster_entry_count_v1003], r9w
	mov dword ptr [rip + has_roster_sequence_v1003], 1
	cmovae ecx, edx
	and r10d, 63
	and al, 1
	mov byte ptr [rip + session_player_counts_v1003], al
	movzx eax, byte ptr [rip + online_protocol_data_4ef5c8a]
	mov byte ptr [rip + data_4497c2f], cl
	mov byte ptr [rip + data_4497c31], r11b
	movzx ecx, cl
	mov byte ptr [rip + session_voice_state_v1003], al
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rip + data_4497c33], r10b
	mov qword ptr [rip + online_next_keepalive_at_v1003], rax
	lea rax, [rip + aPrivate_0]
	cmove rbx, rax
	sub rsp, 8
	lea rdi, [rip + aVi2getherRoste]
	mov esi, r15d
	mov edx, r14d
	xor eax, eax
	push r10
	push r11
	push rbx
	call log_printf_7eef0
	add rsp, 32
	cmp dword ptr [rip + online_session_status_v1003], 1
	jne .Lc2d90
	mov dword ptr [rip + online_session_status_v1003], 2
	xor edi, edi
	xor esi, esi
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp finish_session_rejoin_c2420
.Lc2d90:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lc2d9f:
	mov rdx, qword ptr [rbp - 64]
	lea rdi, [rip + aNotInTheRoster]
	mov esi, 11
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	jmp leave_online_session_c1010
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size handle_roster_packet_c2660, . - handle_roster_packet_c2660
.endif

// Parses an incoming realtime sync packet with poses, events and entities.
.ifndef FROM_C_handle_realtime_packet_c2dd0
	.section .text.handle_realtime_packet_c2dd0,"ax",@progbits
	.globl handle_realtime_packet_c2dd0
	.type handle_realtime_packet_c2dd0,@function
handle_realtime_packet_c2dd0:
	test edi, edi
	je .Lc2e8e
	cmp dword ptr [rip + clock_sample_table_v1003], 0
	je .Lc2e8e
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1304
	mov r14d, edi
	mov rbx, rsi
	lea rdi, [rip + online_protocol_int_4f4d610]
	mov edx, 13464
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbp - 112], xmm0
	cmp r14d, 1172
	ja .Lc2e76
	cmp r14d, 4
	jae .Lc2e5a
.Lc2e2b:
	mov byte ptr [rip + realtime_room_mode_v1003], 0
.Lc2e32:
	mov dword ptr [rip + online_protocol_int_4f4d610], 0
	mov word ptr [rip + realtime_receive_gap_v1003], 0
.Lc2e45:
	mov word ptr [rip + online_protocol_data_4f4d616], 0
.Lc2e4e:
	mov dword ptr [rip + realtime_room_number_v1003], 0
	jmp .Lc2e76
.Lc2e5a:
	cmp dword ptr [rip + online_packet_header_v1003], 810964562
	jne .Lc2e76
	cmp r14d, 6
	jb .Lc2e2b
	cmp word ptr [rip + roster_packet_sequence_v1003], 0
	je .Lc2e92
.Lc2e76:
	inc qword ptr [rip + realtime_stats_v1003]
.Lc2e7d:
	add rsp, 1304
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.Lc2e8e:
	vzeroupper
	ret
.Lc2e92:
	cmp r14d, 6
	je .Lc2e2b
	movzx eax, byte ptr [rip + data_4ef5c7e]
	mov byte ptr [rip + realtime_room_mode_v1003], al
	cmp r14d, 7
	jne .Lc2ec1
	mov dword ptr [rip + online_protocol_int_4f4d610], 0
.Lc2eb5:
	mov dword ptr [rip + realtime_receive_gap_v1003], 0
	jmp .Lc2e4e
.Lc2ec1:
	cmp r14d, 12
	jb .Lc2e32
	mov edx, dword ptr [rip + data_4ef5c80]
	movzx ecx, byte ptr [rip + online_protocol_data_4ef5c7f]
	mov dword ptr [rip + online_protocol_int_4f4d610], edx
	cmp r14d, 14
	jb .Lc2eb5
	movzx edx, word ptr [rip + data_4ef5c84]
	mov word ptr [rip + realtime_receive_gap_v1003], dx
	cmp r14d, 16
	jb .Lc2e45
	movzx edx, word ptr [rip + roster_packet_first_index_v1003]
	mov word ptr [rip + online_protocol_data_4f4d616], dx
	cmp r14d, 19
	jbe .Lc2e4e
	mov edi, dword ptr [rip + server_packet_body_v1003]
	lea rsi, [rip + server_packet_login_data_v1003]
	mov edx, r14d
	mov qword ptr [rbp - 128], rsi
	lea rsi, [rdx - 20]
	mov qword ptr [rbp - 120], rsi
	mov dword ptr [rip + realtime_room_number_v1003], edi
	test cl, 1
	jne .Lc2fcf
.Lc2f3f:
	movzx eax, al
	dec eax
	cmp eax, 14
	ja .Lc4263
	lea rcx, [rip + jpt_C2F5B]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	lea rdx, [rip + realtime_peer_record_v1003]
	lea rcx, [rip + online_protocol_data_4f4efb1]
	lea rdi, [rbp - 128]
	mov esi, 24
	call decode_packet_string_cc550
	cmp dword ptr [rbp - 112], 0
	jne .Lc2fb7
	mov rax, qword ptr [rbp - 120]
	cmp rax, 32
	jb .Lc2fb0
	mov rcx, qword ptr [rbp - 128]
	lea rdx, [rax - 32]
	mov qword ptr [rbp - 120], rdx
	test rcx, rcx
	je .Lc2fa6
	vmovups ymm0, ymmword ptr [rcx]
	vmovups ymmword ptr [rip + online_protocol_block_4f4efca], ymm0
.Lc2fa6:
	cmp rdx, 2
	jae .Lc4685
.Lc2fb0:
	mov dword ptr [rbp - 112], 4294967295
.Lc2fb7:
	mov dword ptr [rip + online_protocol_int_4f4efea], 0
	mov word ptr [rip + online_protocol_short_4f4efee], 0
	jmp .Lc4b5d
.Lc2fcf:
	test rsi, rsi
	je .Lc2e76
	lea rax, [rip + online_protocol_data_4ef5c8d]
	add rdx, -21
	mov qword ptr [rbp - 128], rax
	movzx eax, byte ptr [rip + server_packet_login_data_v1003]
	mov qword ptr [rbp - 120], rdx
	mov qword ptr [rbp - 152], rax
	add eax, -9
	cmp al, -8
	jb .Lc2e76
	lea rax, [rip + online_protocol_data_4f4d640]
	xor r12d, r12d
	mov qword ptr [rbp - 144], rax
.Lc3015:
	cmp dword ptr [rbp - 112], 0
	jne .Lc416e
	mov rax, qword ptr [rbp - 120]
	cmp rax, 2
	jb .Lc416e
	mov r15, qword ptr [rbp - 128]
	lea rcx, [r15 + 2]
	mov qword ptr [rbp - 128], rcx
	lea rcx, [rax - 2]
	mov qword ptr [rbp - 120], rcx
	test r15, r15
	je .Lc304c
	movzx edx, word ptr [r15]
	jmp .Lc304e
.Lc304c:
	xor edx, edx
.Lc304e:
	lea rsi, [rip + clock_sample_table_v1003]
	mov word ptr [rsi + 2*r12 + 357326], dx
	cmp rcx, 2
	jb .Lc2e76
	lea rcx, [r15 + 4]
	add rax, -4
	mov qword ptr [rbp - 128], rcx
	mov qword ptr [rbp - 120], rax
	movzx r13d, word ptr [r15 + 2]
	sub rax, r13
	jb .Lc2e76
	imul rdx, r12, 816
	add rcx, r13
	vxorps xmm0, xmm0, xmm0
	xor esi, esi
	mov qword ptr [rbp - 128], rcx
	lea rcx, [rip + clock_sample_table_v1003]
	mov qword ptr [rbp - 120], rax
	lea r14, [rdx + rcx + 357344]
	lea rcx, [rbp - 1312]
	mov edx, 816
	mov rdi, r14
	vmovups xmmword ptr [rcx], xmm0
	call qword ptr [rip + memset_ptr]
	test r13, r13
	je .Lc4340
	lea rax, [r15 + 5]
	mov qword ptr [rbp - 1328], rax
	lea rax, [r13 - 1]
	mov qword ptr [rbp - 1320], rax
	movzx ecx, byte ptr [r15 + 4]
	lea edx, [rcx - 1]
	mov byte ptr [r14], cl
	cmp edx, 26
	ja .Lc68d2
	lea rsi, [rip + jpt_C3107]
	movsxd rcx, dword ptr [rsi + 4*rdx]
	add rcx, rsi
	jmp rcx
	test rax, rax
	je .Lc3238
	lea rax, [r15 + 6]
	add r13, -2
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, byte ptr [r15 + 5]
	mov byte ptr [r14 + 8], al
	jmp .Lc40c7
	test rax, rax
	je .Lc364d
	lea rax, [r15 + 6]
	add r13, -2
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, byte ptr [r15 + 5]
	jmp .Lc3666
	test rax, rax
	je .Lc3683
	lea rax, [r15 + 6]
	mov qword ptr [rbp - 1328], rax
	mov rax, r13
	add rax, -2
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 5]
	mov byte ptr [r14 + 8], al
	je .Lc381c
	lea rax, [r15 + 7]
	add r13, -3
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, byte ptr [r15 + 6]
	mov byte ptr [r14 + 9], al
	jmp .Lc40c7
	cmp r13w, 2
	jbe .Lc363c
	lea rax, [r15 + 7]
	mov qword ptr [rbp - 1328], rax
	mov rax, r13
	add rax, -3
	mov qword ptr [rbp - 1320], rax
	movzx eax, word ptr [r15 + 5]
	mov word ptr [r14 + 8], ax
	je .Lc33b4
.Lc31e8:
	lea rax, [r15 + 8]
	add r13, -4
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, byte ptr [r15 + 7]
	mov byte ptr [r14 + 10], al
	jmp .Lc40c7
	test rax, rax
	je .Lc3238
	lea rax, [r15 + 6]
	add r13, -2
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	cmp byte ptr [r15 + 5], 0
	setne al
	mov byte ptr [r14 + 8], al
	jmp .Lc40c7
.Lc3238:
	mov eax, 4294967295
	mov qword ptr [rbp - 1312], rax
	xor eax, eax
	mov qword ptr [rbp - 1304], 0
	mov byte ptr [r14 + 8], al
	jmp .Lc40c7
	cmp r13w, 4
	ja .Lc3692
	mov eax, 4294967295
	mov dword ptr [r14 + 8], 0
	jmp .Lc36c0
	cmp r13w, 2
	ja .Lc36e1
	mov eax, 4294967295
	mov qword ptr [rbp - 1312], rax
	xor eax, eax
	mov qword ptr [rbp - 1304], 0
	mov word ptr [r14 + 8], ax
	jmp .Lc40c7
	test rax, rax
	je .Lc383e
	lea rax, [r15 + 6]
	add r13, -2
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, byte ptr [r15 + 5]
	jmp .Lc3857
	test rax, rax
	je .Lc38bf
	lea rax, [r15 + 6]
	mov qword ptr [rbp - 1328], rax
	mov rax, r13
	add rax, -2
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 5]
	mov byte ptr [r14 + 8], al
	je .Lc3c7b
	lea rax, [r15 + 7]
	mov qword ptr [rbp - 1328], rax
	mov rax, r13
	add rax, -3
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 6]
	mov byte ptr [r14 + 9], al
	je .Lc3db1
	lea rax, [r15 + 8]
	lea rcx, [r13 - 4]
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], rcx
	movzx ecx, byte ptr [r15 + 7]
	mov byte ptr [r14 + 10], cl
	cmp r13w, 7
	ja .Lc3e37
	mov eax, 4294967295
	jmp .Lc3c87
	test rax, rax
	je .Lc363c
	lea rax, [r15 + 6]
	mov qword ptr [rbp - 1328], rax
	mov rax, r13
	add rax, -2
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 5]
	mov byte ptr [r14 + 8], al
	je .Lc3ca6
	lea rax, [r15 + 7]
	mov qword ptr [rbp - 1328], rax
	mov rax, r13
	add rax, -3
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 6]
	mov byte ptr [r14 + 9], al
	jne .Lc31e8
.Lc33b4:
	mov eax, 4294967295
	jmp .Lc3cb0
	cmp r13w, 2
	ja .Lc3706
	mov eax, 4294967295
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	xor eax, eax
	jmp .Lc3721
	cmp r13w, 4
	ja .Lc3733
	mov eax, 4294967295
	mov qword ptr [r14 + 8], 0
	jmp .Lc3c26
	test rax, rax
	je .Lc38d0
	lea rax, [r15 + 6]
	add r13, -2
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, byte ptr [r15 + 5]
	jmp .Lc38e9
	test rax, rax
	je .Lc3909
	lea rax, [r15 + 6]
	mov qword ptr [rbp - 1328], rax
	lea rax, [r13 - 2]
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 5]
	mov byte ptr [r14 + 8], al
	cmp r13w, 3
	ja .Lc3a0c
	mov eax, 4294967295
	jmp .Lc3913
	test rax, rax
	je .Lc3944
	lea rax, [r15 + 6]
	mov qword ptr [rbp - 1328], rax
	mov rax, r13
	add rax, -2
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 5]
	mov byte ptr [r14 + 8], al
	je .Lc3ccd
	lea rax, [r15 + 7]
	mov qword ptr [rbp - 1328], rax
	lea rax, [r13 - 3]
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 6]
	mov byte ptr [r14 + 9], al
	cmp r13w, 4
	ja .Lc3d0d
	mov eax, 4294967295
	jmp .Lc3cd7
	test rax, rax
	je .Lc3955
	lea rax, [r15 + 6]
	add r13, -2
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, byte ptr [r15 + 5]
	jmp .Lc396e
	test rax, rax
	je .Lc3993
	lea rax, [r15 + 6]
	mov qword ptr [rbp - 1328], rax
	lea rax, [r13 - 2]
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 5]
	mov byte ptr [r14 + 8], al
	cmp r13w, 3
	ja .Lc3ae8
	mov eax, 4294967295
	jmp .Lc399d
	cmp r13w, 2
	ja .Lc376e
	mov eax, 4294967295
	mov word ptr [r14 + 8], 0
	mov dword ptr [r14 + 12], 0
.Lc3554:
	mov word ptr [r14 + 16], 0
.Lc355b:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	jmp .Lc3c70
	test rax, rax
	je .Lc39c0
	lea rax, [r15 + 6]
	mov qword ptr [rbp - 1328], rax
	lea rax, [r13 - 2]
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 5]
	mov byte ptr [r14 + 8], al
	cmp r13w, 5
	ja .Lc3ba1
	mov eax, 4294967295
	jmp .Lc39ca
	test rax, rax
	je .Lc39fb
	lea rax, [r15 + 6]
	mov qword ptr [rbp - 1328], rax
	mov rax, r13
	add rax, -2
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 5]
	mov byte ptr [r14 + 8], al
	je .Lc3cf5
	lea rax, [r15 + 7]
	mov qword ptr [rbp - 1328], rax
	mov rax, r13
	add rax, -3
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 6]
	mov byte ptr [r14 + 9], al
	je .Lc3de8
	lea rax, [r15 + 8]
	mov qword ptr [rbp - 1328], rax
	lea rax, [r13 - 4]
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 7]
	mov byte ptr [r14 + 10], al
	cmp r13w, 5
	ja .Lc3e6f
	mov eax, 4294967295
	jmp .Lc3d01
.Lc363c:
	mov eax, 4294967295
	mov word ptr [r14 + 8], 0
	jmp .Lc3cb0
.Lc364d:
	mov eax, 4294967295
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	xor eax, eax
.Lc3666:
	mov byte ptr [r14 + 8], al
	lea rdx, [r14 + 9]
	add r14, 10
	lea rdi, [rbp - 1328]
	mov esi, 24
	jmp .Lc3986
.Lc3683:
	mov eax, 4294967295
	mov byte ptr [r14 + 8], 0
	jmp .Lc3821
.Lc3692:
	lea rax, [r15 + 9]
	mov qword ptr [rbp - 1328], rax
	lea rax, [r13 - 5]
	mov qword ptr [rbp - 1320], rax
	mov eax, dword ptr [r15 + 5]
	mov dword ptr [r14 + 8], eax
	cmp r13w, 8
	ja .Lc3bde
	mov eax, 4294967295
.Lc36c0:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [r14 + 12], xmm0
	jmp .Lc40c7
.Lc36e1:
	lea rax, [r15 + 7]
	add r13, -3
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, word ptr [r15 + 5]
	mov word ptr [r14 + 8], ax
	jmp .Lc40c7
.Lc3706:
	lea rax, [r15 + 7]
	add r13, -3
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, word ptr [r15 + 5]
.Lc3721:
	mov word ptr [r14 + 8], ax
	lea rsi, [r14 + 12]
	add r14, 10
	jmp .Lc38f5
.Lc3733:
	lea rax, [r15 + 9]
	lea rcx, [r13 - 5]
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], rcx
	mov ecx, dword ptr [r15 + 5]
	mov dword ptr [r14 + 8], ecx
	cmp r13w, 8
	ja .Lc3c05
	mov eax, 4294967295
	mov dword ptr [r14 + 12], 0
	jmp .Lc3c26
.Lc376e:
	lea rax, [r15 + 7]
	mov qword ptr [rbp - 1328], rax
	lea rax, [r13 - 3]
	mov qword ptr [rbp - 1320], rax
	movzx eax, word ptr [r15 + 5]
	mov word ptr [r14 + 8], ax
	cmp r13w, 7
	jb .Lc3c47
	mov rcx, r13
	lea rax, [r15 + 11]
	add rcx, -7
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], rcx
	mov ecx, dword ptr [r15 + 7]
	mov dword ptr [r14 + 12], ecx
	je .Lc3efa
	mov rcx, r13
	add rcx, -8
	mov qword ptr [rbp - 1320], rcx
	movzx eax, byte ptr [rax]
	mov byte ptr [r14 + 16], al
	je .Lc3fcb
	mov rax, r13
	add rax, -9
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 12]
	mov byte ptr [r14 + 17], al
	je .Lc4079
	lea rax, [r15 + 14]
	add r13, -10
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, byte ptr [r15 + 13]
	mov byte ptr [r14 + 18], al
	jmp .Lc40c7
.Lc381c:
	mov eax, 4294967295
.Lc3821:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	xor eax, eax
	mov byte ptr [r14 + 9], al
	jmp .Lc40c7
.Lc383e:
	mov eax, 4294967295
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	xor eax, eax
.Lc3857:
	lea rsi, [r14 + 16]
	lea rdi, [rbp - 1328]
	mov byte ptr [r14 + 8], al
	call decode_packet_value_group_cc750
	cmp dword ptr [rbp - 1312], 0
	jne .Lc389c
	mov rax, qword ptr [rbp - 1320]
	cmp rax, 3
	ja .Lc3d32
	mov eax, 4294967295
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
.Lc389c:
	mov dword ptr [r14 + 40], 0
	mov dword ptr [r14 + 44], 0
.Lc38ac:
	mov dword ptr [r14 + 48], 0
.Lc38b4:
	xor eax, eax
.Lc38b6:
	mov dword ptr [r14 + 52], eax
	jmp .Lc40c7
.Lc38bf:
	mov eax, 4294967295
	mov word ptr [r14 + 8], 0
	jmp .Lc3db6
.Lc38d0:
	mov eax, 4294967295
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	xor eax, eax
.Lc38e9:
	mov byte ptr [r14 + 8], al
	lea rsi, [r14 + 12]
	add r14, 9
.Lc38f5:
	lea rdi, [rbp - 1328]
	mov rdx, r14
	call decode_packet_value_list_cc8c0
	jmp .Lc40c7
.Lc3909:
	mov eax, 4294967295
	mov byte ptr [r14 + 8], 0
.Lc3913:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	mov word ptr [r14 + 10], 0
	mov byte ptr [r14 + 12], 0
	mov word ptr [r14 + 13], 0
	mov word ptr [r14 + 15], 0
	jmp .Lc40c1
.Lc3944:
	mov eax, 4294967295
	mov word ptr [r14 + 8], 0
	jmp .Lc3cd7
.Lc3955:
	mov eax, 4294967295
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	xor eax, eax
.Lc396e:
	mov byte ptr [r14 + 8], al
	lea rdx, [r14 + 9]
	add r14, 10
	lea rdi, [rbp - 1328]
	mov esi, 200
.Lc3986:
	mov rcx, r14
	call decode_packet_string_cc550
	jmp .Lc40c7
.Lc3993:
	mov eax, 4294967295
	mov byte ptr [r14 + 8], 0
.Lc399d:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	mov word ptr [r14 + 10], 0
	mov byte ptr [r14 + 12], 0
	jmp .Lc40c7
.Lc39c0:
	mov eax, 4294967295
	mov byte ptr [r14 + 8], 0
.Lc39ca:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	lea rax, [r14 + 16]
	mov dword ptr [r14 + 12], 0
	mov dword ptr [rax], 0
	mov dword ptr [r14 + 20], 0
	jmp .Lc3d9e
.Lc39fb:
	mov eax, 4294967295
	mov word ptr [r14 + 8], 0
	jmp .Lc3ded
.Lc3a0c:
	mov rcx, r13
	lea rax, [r15 + 8]
	add rcx, -4
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], rcx
	movzx ecx, word ptr [r15 + 6]
	mov word ptr [r14 + 10], cx
	je .Lc3ec8
	mov rcx, r13
	add rcx, -5
	mov qword ptr [rbp - 1320], rcx
	movzx eax, byte ptr [rax]
	mov byte ptr [r14 + 12], al
	je .Lc3f30
	mov rax, r13
	add rax, -6
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 9]
	mov byte ptr [r14 + 13], al
	je .Lc4010
	mov rax, r13
	add rax, -7
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 10]
	mov byte ptr [r14 + 14], al
	je .Lc40a3
	mov rax, r13
	add rax, -8
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 11]
	mov byte ptr [r14 + 15], al
	je .Lc413e
	mov rax, r13
	add rax, -9
	mov qword ptr [rbp - 1320], rax
	movzx eax, byte ptr [r15 + 12]
	mov byte ptr [r14 + 16], al
	je .Lc4164
	lea rax, [r15 + 14]
	add r13, -10
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, byte ptr [r15 + 13]
	mov byte ptr [r14 + 17], al
	jmp .Lc40c7
.Lc3ae8:
	mov rcx, r13
	lea rax, [r15 + 8]
	add rcx, -4
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], rcx
	movzx ecx, word ptr [r15 + 6]
	mov word ptr [r14 + 10], cx
	je .Lc3ed9
	add r13, -5
	mov qword ptr [rbp - 1320], r13
	movzx ecx, byte ptr [rax]
	mov eax, 200
	cmp cl, -56
	cmovb eax, ecx
	mov byte ptr [r14 + 12], al
	test cl, cl
	je .Lc40c7
	add r15, 9
	movzx eax, al
	xor edx, edx
	xor ecx, ecx
	jmp .Lc3b72
.Lc3b43:
	mov esi, 4294967295
	mov qword ptr [rbp - 1312], rsi
	mov qword ptr [rbp - 1304], 0
.Lc3b5a:
	xor esi, esi
.Lc3b5c:
	mov rdi, qword ptr [rbp - 144]
	mov dword ptr [rdi + 4*rcx], esi
	inc rcx
	cmp rax, rcx
	je .Lc40c7
.Lc3b72:
	test edx, edx
	mov edx, 4294967295
	jne .Lc3b5a
	cmp r13, 3
	jbe .Lc3b43
	lea rdi, [r15 + 4]
	add r13, -4
	xor edx, edx
	mov qword ptr [rbp - 1328], rdi
	mov qword ptr [rbp - 1320], r13
	mov esi, dword ptr [r15]
	mov r15, rdi
	jmp .Lc3b5c
.Lc3ba1:
	lea rax, [r15 + 10]
	lea rcx, [r13 - 6]
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], rcx
	mov ecx, dword ptr [r15 + 6]
	mov dword ptr [r14 + 12], ecx
	lea rcx, [r14 + 16]
	cmp r13w, 9
	ja .Lc3d61
	mov eax, 4294967295
	mov dword ptr [rcx], 0
	jmp .Lc3d84
.Lc3bde:
	lea rax, [r15 + 13]
	add r13, -9
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	vmovss xmm0, dword ptr [r15 + 9]
	vmovss dword ptr [r14 + 12], xmm0
	jmp .Lc40c7
.Lc3c05:
	lea rcx, [r13 - 9]
	mov qword ptr [rbp - 1320], rcx
	mov eax, dword ptr [rax]
	mov dword ptr [r14 + 12], eax
	cmp r13w, 12
	ja .Lc3e10
	mov eax, 4294967295
.Lc3c26:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [r14 + 16], xmm0
	jmp .Lc40c7
.Lc3c47:
	mov eax, 4294967295
	mov dword ptr [r14 + 12], 0
	mov byte ptr [r14 + 16], 0
.Lc3c59:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	mov byte ptr [r14 + 17], 0
.Lc3c70:
	xor eax, eax
	mov byte ptr [r14 + 18], al
	jmp .Lc40c7
.Lc3c7b:
	mov eax, 4294967295
	mov word ptr [r14 + 9], 0
.Lc3c87:
	mov qword ptr [r14 + 12], 0
.Lc3c8f:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	jmp .Lc3ddd
.Lc3ca6:
	mov eax, 4294967295
	mov byte ptr [r14 + 9], 0
.Lc3cb0:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	xor eax, eax
	mov byte ptr [r14 + 10], al
	jmp .Lc40c7
.Lc3ccd:
	mov eax, 4294967295
	mov byte ptr [r14 + 9], 0
.Lc3cd7:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	xor eax, eax
	mov word ptr [r14 + 10], ax
	jmp .Lc40c7
.Lc3cf5:
	mov eax, 4294967295
	mov word ptr [r14 + 9], 0
.Lc3d01:
	mov word ptr [r14 + 12], 0
	jmp .Lc3ee3
.Lc3d0d:
	lea rax, [r15 + 9]
	add r13, -5
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, word ptr [r15 + 7]
	mov word ptr [r14 + 10], ax
	jmp .Lc40c7
.Lc3d32:
	mov rcx, qword ptr [rbp - 1328]
	lea rdx, [rcx + 4]
	mov qword ptr [rbp - 1328], rdx
	lea rdx, [rax - 4]
	mov qword ptr [rbp - 1320], rdx
	test rcx, rcx
	je .Lc3f41
	vmovss xmm0, dword ptr [rcx]
	jmp .Lc3f45
.Lc3d61:
	lea rdx, [r13 - 10]
	mov qword ptr [rbp - 1320], rdx
	vmovss xmm0, dword ptr [rax]
	vmovss dword ptr [rcx], xmm0
	cmp r13w, 13
	ja .Lc3f04
	mov eax, 4294967295
.Lc3d84:
	mov dword ptr [r14 + 20], 0
.Lc3d8c:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
.Lc3d9e:
	mov dword ptr [r14 + 24], 0
.Lc3da6:
	xor eax, eax
	mov byte ptr [r14 + 28], al
	jmp .Lc40c7
.Lc3db1:
	mov eax, 4294967295
.Lc3db6:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	mov byte ptr [r14 + 10], 0
	mov dword ptr [r14 + 12], 0
.Lc3dd5:
	mov dword ptr [r14 + 16], 0
.Lc3ddd:
	xor eax, eax
	mov dword ptr [r14 + 20], eax
	jmp .Lc40c7
.Lc3de8:
	mov eax, 4294967295
.Lc3ded:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	mov byte ptr [r14 + 10], 0
	mov word ptr [r14 + 12], 0
	jmp .Lc40c7
.Lc3e10:
	lea rax, [r15 + 17]
	add r13, -13
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	vmovss xmm0, dword ptr [r15 + 13]
	vmovss dword ptr [r14 + 16], xmm0
	jmp .Lc40c7
.Lc3e37:
	lea rcx, [r13 - 8]
	mov qword ptr [rbp - 1320], rcx
	mov eax, dword ptr [rax]
	mov dword ptr [r14 + 12], eax
	cmp r13w, 11
	ja .Lc3fa3
	mov eax, 4294967295
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	jmp .Lc3dd5
.Lc3e6f:
	add r13, -6
	mov qword ptr [rbp - 1320], r13
	movzx edx, word ptr [r15 + 8]
	mov word ptr [r14 + 12], dx
	cmp rdx, 481
	jae .Lc6bf1
	cmp r13d, edx
	jb .Lc6c17
	add r15, 10
	add r14, 14
	sub r13, rdx
	lea rax, [r15 + rdx]
	mov rdi, r14
	mov rsi, r15
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	call qword ptr [rip + memcpy_ptr]
	jmp .Lc40c7
.Lc3ec8:
	mov eax, 4294967295
	mov word ptr [r14 + 12], 0
	jmp .Lc4015
.Lc3ed9:
	mov eax, 4294967295
	mov byte ptr [r14 + 12], 0
.Lc3ee3:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	jmp .Lc40c7
.Lc3efa:
	mov eax, 4294967295
	jmp .Lc3554
.Lc3f04:
	lea rax, [r13 - 14]
	mov qword ptr [rbp - 1320], rax
	vmovss xmm0, dword ptr [r15 + 14]
	vmovss dword ptr [r14 + 20], xmm0
	cmp r13w, 17
	ja .Lc4038
	mov eax, 4294967295
	jmp .Lc3d8c
.Lc3f30:
	mov eax, 4294967295
	mov word ptr [r14 + 13], 0
	jmp .Lc40a8
.Lc3f41:
	vxorps xmm0, xmm0, xmm0
.Lc3f45:
	vmovss dword ptr [r14 + 40], xmm0
	cmp rdx, 3
	ja .Lc3f60
	mov eax, 4294967295
	mov dword ptr [r14 + 44], 0
	jmp .Lc3f8c
.Lc3f60:
	lea rdx, [rcx + 8]
	lea rsi, [rax - 8]
	mov qword ptr [rbp - 1328], rdx
	mov qword ptr [rbp - 1320], rsi
	vmovss xmm0, dword ptr [rcx + 4]
	vmovss dword ptr [r14 + 44], xmm0
	cmp rsi, 3
	ja .Lc3fd5
	mov eax, 4294967295
.Lc3f8c:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	jmp .Lc38ac
.Lc3fa3:
	lea rax, [r13 - 12]
	mov qword ptr [rbp - 1320], rax
	mov eax, dword ptr [r15 + 12]
	mov dword ptr [r14 + 16], eax
	cmp r13w, 15
	ja .Lc4083
	mov eax, 4294967295
	jmp .Lc3c8f
.Lc3fcb:
	mov eax, 4294967295
	jmp .Lc3c59
.Lc3fd5:
	lea rsi, [rax - 12]
	mov qword ptr [rbp - 1320], rsi
	vmovss xmm0, dword ptr [rdx]
	vmovss dword ptr [r14 + 48], xmm0
	cmp rsi, 3
	ja .Lc4120
	mov eax, 4294967295
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	jmp .Lc38b4
.Lc4010:
	mov eax, 4294967295
.Lc4015:
	mov word ptr [r14 + 14], 0
.Lc401c:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	mov byte ptr [r14 + 16], 0
	jmp .Lc40c1
.Lc4038:
	mov rax, r13
	add rax, -18
	mov qword ptr [rbp - 1320], rax
	vmovss xmm0, dword ptr [r15 + 18]
	vmovss dword ptr [r14 + 24], xmm0
	je .Lc4148
	lea rax, [r15 + 23]
	add r13, -19
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	movzx eax, byte ptr [r15 + 22]
	mov byte ptr [r14 + 28], al
	jmp .Lc40c7
.Lc4079:
	mov eax, 4294967295
	jmp .Lc355b
.Lc4083:
	lea rax, [r15 + 20]
	add r13, -16
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], r13
	mov eax, dword ptr [r15 + 16]
	mov dword ptr [r14 + 20], eax
	jmp .Lc40c7
.Lc40a3:
	mov eax, 4294967295
.Lc40a8:
	mov word ptr [r14 + 15], 0
.Lc40af:
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
.Lc40c1:
	xor eax, eax
	mov byte ptr [r14 + 17], al
.Lc40c7:
	mov eax, dword ptr [rbp - 1312]
	mov rcx, qword ptr [rbp - 1320]
	test eax, eax
	sete dl
	test rcx, rcx
	setne sil
	and sil, dl
	cmp sil, 1
	je .Lc4352
	test eax, eax
	jne .Lc436d
	add qword ptr [rbp - 144], 816
	lea eax, [r12 + 1]
	inc r12
	mov byte ptr [rip + realtime_own_slot_v1003], al
	cmp r12, qword ptr [rbp - 152]
	jne .Lc3015
	jmp .Lc4388
.Lc4120:
	lea rdx, [rcx + 16]
	add rax, -16
	mov qword ptr [rbp - 1328], rdx
	mov qword ptr [rbp - 1320], rax
	mov eax, dword ptr [rcx + 12]
	jmp .Lc38b6
.Lc413e:
	mov eax, 4294967295
	jmp .Lc401c
.Lc4148:
	mov eax, 4294967295
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], 0
	jmp .Lc3da6
.Lc4164:
	mov eax, 4294967295
	jmp .Lc40af
.Lc416e:
	lea rax, [rip + clock_sample_table_v1003]
	mov word ptr [rax + 2*r12 + 357326], 0
	jmp .Lc2e76
	cmp dword ptr [rbp - 112], 0
	jne .Lc4322
	mov rax, qword ptr [rbp - 120]
	cmp rax, 4
	jb .Lc4509
	mov rcx, qword ptr [rbp - 128]
	lea rsi, [rax - 4]
	lea rdx, [rcx + 4]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	test rcx, rcx
	je .Lc4970
	mov edx, dword ptr [rcx]
	jmp .Lc4972
	cmp dword ptr [rbp - 112], 0
	je .Lc4394
.Lc41cb:
	mov byte ptr [rip + realtime_peer_record_v1003], 0
	mov qword ptr [rip + online_protocol_data_4f4efb8], 0
	mov word ptr [rip + online_protocol_short_4f4efc0], 0
	jmp .Lc4b5d
	cmp dword ptr [rbp - 112], 0
	je .Lc43c6
.Lc41f5:
	mov byte ptr [rip + realtime_peer_record_v1003], 0
.Lc41fc:
	lea rdx, [rip + online_protocol_data_4f4efb1]
	lea rcx, [rip + online_protocol_data_4f4efb2]
	lea rdi, [rbp - 128]
	mov esi, 200
	call decode_packet_string_cc550
	jmp .Lc4b5d
	cmp dword ptr [rbp - 112], 0
	je .Lc4407
	xor eax, eax
	jmp .Lc49ff
	cmp dword ptr [rbp - 112], 0
	je .Lc441c
	xor edx, edx
	jmp .Lc4a8c
	cmp dword ptr [rbp - 112], 0
	jne .Lc4b5d
	mov rcx, qword ptr [rbp - 120]
	cmp rcx, 15
	ja .Lc459e
.Lc4257:
	mov dword ptr [rbp - 112], 4294967295
	jmp .Lc4b5d
.Lc4263:
	cmp dword ptr [rbp - 112], 0
	jne .Lc4b5d
	mov dword ptr [rbp - 112], 4294967292
	jmp .Lc4b5d
	cmp dword ptr [rbp - 112], 0
	je .Lc4431
.Lc4283:
	mov word ptr [rip + realtime_peer_record_v1003], 0
.Lc428c:
	xor eax, eax
	mov qword ptr [rip + online_protocol_data_4f4efb8], rax
	mov byte ptr [rip + online_protocol_data_4f4efb2], 0
	jmp .Lc4b5d
	cmp dword ptr [rbp - 112], 0
	je .Lc4463
	xor eax, eax
	mov qword ptr [rip + realtime_peer_record_v1003], rax
	jmp .Lc4b5d
	cmp dword ptr [rbp - 112], 0
	je .Lc4478
	xor eax, eax
	jmp .Lc4b46
	cmp dword ptr [rbp - 112], 0
	je .Lc449e
.Lc42d4:
	mov byte ptr [rip + realtime_peer_record_v1003], 0
	jmp .Lc4b5d
	cmp dword ptr [rbp - 112], 0
	jne .Lc4322
	mov rax, qword ptr [rbp - 120]
	cmp rax, 4
	jb .Lc4509
	mov rcx, qword ptr [rbp - 128]
	lea rsi, [rax - 4]
	lea rdx, [rcx + 4]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	test rcx, rcx
	je .Lc5242
	mov edx, dword ptr [rcx]
	jmp .Lc5244
	cmp dword ptr [rbp - 112], 0
	je .Lc44fb
.Lc4322:
	xor edx, edx
	jmp .Lc4512
	cmp dword ptr [rbp - 112], 0
	je .Lc451e
.Lc4333:
	xor eax, eax
	mov byte ptr [rip + realtime_peer_record_v1003], al
	jmp .Lc4b5d
.Lc4340:
	mov eax, 4294967295
	mov byte ptr [r14], 0
.Lc4349:
	mov qword ptr [rbp - 1312], rax
	jmp .Lc4362
.Lc4352:
	mov dword ptr [rbp - 1312], 4294967289
.Lc435c:
	mov dword ptr [rbp - 1308], ecx
.Lc4362:
	mov qword ptr [rbp - 1304], 0
.Lc436d:
	lea rax, [rbp - 1312]
	vmovups xmm0, xmmword ptr [rax]
	lea rax, [rbp - 112]
	vmovups xmmword ptr [rax], xmm0
	mov eax, dword ptr [rbp - 112]
	jmp .Lc4b6f
.Lc4388:
	movzx eax, byte ptr [rip + realtime_room_mode_v1003]
	jmp .Lc2f3f
.Lc4394:
	mov rax, qword ptr [rbp - 120]
	test rax, rax
	je .Lc4630
	mov rcx, qword ptr [rbp - 128]
	lea rsi, [rax - 1]
	lea rdx, [rcx + 1]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	test rcx, rcx
	je .Lc46b8
	movzx edx, byte ptr [rcx]
	jmp .Lc46ba
.Lc43c6:
	mov rcx, qword ptr [rbp - 120]
	test rcx, rcx
	je .Lc463c
	mov rax, qword ptr [rbp - 128]
	dec rcx
	lea rdx, [rax + 1]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rcx
	test rax, rax
	je .Lc4703
	movzx eax, byte ptr [rax]
	mov byte ptr [rip + realtime_peer_record_v1003], al
	add al, -6
	cmp al, -6
	ja .Lc41fc
	jmp .Lc470a
.Lc4407:
	mov r9, qword ptr [rbp - 120]
	cmp r9, 4
	jae .Lc4555
	xor eax, eax
	jmp .Lc49f8
.Lc441c:
	mov rax, qword ptr [rbp - 120]
	cmp rax, 4
	jae .Lc457a
	xor edx, edx
	jmp .Lc4a85
.Lc4431:
	mov rax, qword ptr [rbp - 120]
	test rax, rax
	je .Lc4652
	mov rcx, qword ptr [rbp - 128]
	lea rdx, [rcx + 1]
	mov qword ptr [rbp - 128], rdx
	lea rdx, [rax - 1]
	mov qword ptr [rbp - 120], rdx
	test rcx, rcx
	je .Lc4723
	movzx esi, byte ptr [rcx]
	jmp .Lc4725
.Lc4463:
	mov rcx, qword ptr [rbp - 120]
	cmp rcx, 3
	ja .Lc45c4
	xor eax, eax
	jmp .Lc4ade
.Lc4478:
	mov rcx, qword ptr [rbp - 120]
	cmp rcx, 3
	ja .Lc45e8
	mov eax, 4294967295
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], 0
	xor eax, eax
	jmp .Lc4b46
.Lc449e:
	mov rax, qword ptr [rbp - 120]
	test rax, rax
	je .Lc465e
	mov rdx, qword ptr [rbp - 128]
	dec rax
	lea rcx, [rdx + 1]
	mov qword ptr [rbp - 128], rcx
	mov qword ptr [rbp - 120], rax
	test rdx, rdx
	je .Lc42d4
	movzx r14d, byte ptr [rdx]
	mov byte ptr [rip + realtime_peer_record_v1003], r14b
	cmp r14, 17
	jb .Lc479e
	mov edx, 4294967290
	lea rsi, [rip + aPoseCount]
	mov r13d, 4294967290
	mov qword ptr [rbp - 112], rdx
	mov qword ptr [rbp - 104], rsi
	jmp .Lc47aa
.Lc44fb:
	mov rax, qword ptr [rbp - 120]
	cmp rax, 4
	jae .Lc460c
.Lc4509:
	xor edx, edx
.Lc450b:
	mov dword ptr [rbp - 112], 4294967295
.Lc4512:
	mov qword ptr [rip + realtime_peer_record_v1003], rdx
	jmp .Lc4a06
.Lc451e:
	mov rax, qword ptr [rbp - 120]
	test rax, rax
	je .Lc4671
	mov rcx, qword ptr [rbp - 128]
	dec rax
	lea rdx, [rcx + 1]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rax
	test rcx, rcx
	je .Lc4333
	movzx eax, byte ptr [rcx]
	mov byte ptr [rip + realtime_peer_record_v1003], al
	jmp .Lc4b5d
.Lc4555:
	mov r8, qword ptr [rbp - 128]
	lea rcx, [r9 - 4]
	lea rax, [r8 + 4]
	mov qword ptr [rbp - 128], rax
	mov qword ptr [rbp - 120], rcx
	test r8, r8
	je .Lc49f0
	mov eax, dword ptr [r8]
	jmp .Lc49f2
.Lc457a:
	mov rcx, qword ptr [rbp - 128]
	lea rsi, [rax - 4]
	lea rdx, [rcx + 4]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	test rcx, rcx
	je .Lc4a7d
	mov edx, dword ptr [rcx]
	jmp .Lc4a7f
.Lc459e:
	mov rax, qword ptr [rbp - 128]
	add rcx, -16
	mov qword ptr [rbp - 120], rcx
	test rax, rax
	je .Lc4b5d
	vmovups xmm0, xmmword ptr [rax]
	vmovups xmmword ptr [rip + realtime_peer_record_v1003], xmm0
	jmp .Lc4b5d
.Lc45c4:
	mov rdx, qword ptr [rbp - 128]
	lea rsi, [rcx - 4]
	lea rax, [rdx + 4]
	mov qword ptr [rbp - 128], rax
	mov qword ptr [rbp - 120], rsi
	test rdx, rdx
	je .Lc4ad6
	mov eax, dword ptr [rdx]
	jmp .Lc4ad8
.Lc45e8:
	mov rdx, qword ptr [rbp - 128]
	lea rsi, [rcx - 4]
	lea rax, [rdx + 4]
	mov qword ptr [rbp - 128], rax
	mov qword ptr [rbp - 120], rsi
	test rdx, rdx
	je .Lc4b11
	mov eax, dword ptr [rdx]
	jmp .Lc4b13
.Lc460c:
	mov rcx, qword ptr [rbp - 128]
	lea rsi, [rax - 4]
	lea rdx, [rcx + 4]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	test rcx, rcx
	je .Lc536a
	mov edx, dword ptr [rcx]
	jmp .Lc536c
.Lc4630:
	mov dword ptr [rbp - 112], 4294967295
	jmp .Lc41cb
.Lc463c:
	mov eax, 4294967295
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], 0
	jmp .Lc41f5
.Lc4652:
	mov dword ptr [rbp - 112], 4294967295
	jmp .Lc4283
.Lc465e:
	mov dword ptr [rbp - 112], 4294967295
	mov byte ptr [rip + realtime_peer_record_v1003], 0
	jmp .Lc4b5d
.Lc4671:
	xor eax, eax
	mov dword ptr [rbp - 112], 4294967295
	mov byte ptr [rip + realtime_peer_record_v1003], al
	jmp .Lc4b5d
.Lc4685:
	lea rdx, [rax - 34]
	mov qword ptr [rbp - 120], rdx
	movzx esi, word ptr [rcx + 32]
	mov word ptr [rip + online_protocol_int_4f4efea], si
	cmp rdx, 2
	jae .Lc5a72
	mov dword ptr [rbp - 112], 4294967295
	mov dword ptr [rip + online_protocol_data_4f4efec], 0
	jmp .Lc4b5d
.Lc46b8:
	xor edx, edx
.Lc46ba:
	mov byte ptr [rip + realtime_peer_record_v1003], dl
	cmp rax, 5
	jae .Lc46ca
	xor edx, edx
	jmp .Lc46e7
.Lc46ca:
	lea rdx, [rcx + 5]
	lea rsi, [rax - 5]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	mov edx, dword ptr [rcx + 1]
	cmp rsi, 4
	jae .Lc59e3
.Lc46e7:
	mov qword ptr [rip + online_protocol_data_4f4efb8], rdx
.Lc46ee:
	mov dword ptr [rbp - 112], 4294967295
	mov word ptr [rip + online_protocol_short_4f4efc0], 0
	jmp .Lc4b5d
.Lc4703:
	mov byte ptr [rip + realtime_peer_record_v1003], 0
.Lc470a:
	mov eax, 4294967290
	lea rcx, [rip + aRefuseReason]
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], rcx
	jmp .Lc41fc
.Lc4723:
	xor esi, esi
.Lc4725:
	mov byte ptr [rip + realtime_peer_record_v1003], sil
	test rdx, rdx
	je .Lc475e
	lea rdx, [rcx + 2]
	lea rdi, [rax - 2]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rdi
	movzx esi, byte ptr [rcx + 1]
	mov byte ptr [rip + online_protocol_data_4f4efb1], sil
	cmp rdi, 3
	ja .Lc4775
	mov dword ptr [rbp - 112], 4294967295
	jmp .Lc428c
.Lc475e:
	mov byte ptr [rip + online_protocol_data_4f4efb1], 0
	mov qword ptr [rip + online_protocol_data_4f4efb8], 0
	jmp .Lc5b27
.Lc4775:
	lea rdx, [rcx + 6]
	lea rsi, [rax - 6]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	mov edx, dword ptr [rcx + 2]
	cmp rsi, 3
	ja .Lc5ac5
	mov qword ptr [rip + online_protocol_data_4f4efb8], rdx
	jmp .Lc5b27
.Lc479e:
	xor r13d, r13d
	test r14, r14
	je .Lc4b5d
.Lc47aa:
	xor r15d, r15d
	lea r12, [rip + online_protocol_short_4f4efc0]
.Lc47b4:
	test r13d, r13d
	jne .Lc4b5d
	test rax, rax
	je .Lc47dc
	lea rdx, [rcx + 1]
	lea rdi, [rax - 1]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rdi
	test rcx, rcx
	je .Lc47ff
	movzx esi, byte ptr [rcx]
	jmp .Lc4801
.Lc47dc:
	mov eax, 4294967295
	mov byte ptr [r12 - 8], 0
	mov qword ptr [r12], 0
	xor edi, edi
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], 0
	jmp .Lc4841
.Lc47ff:
	xor esi, esi
.Lc4801:
	mov byte ptr [r12 - 8], sil
	cmp rax, 5
	jae .Lc4810
	xor esi, esi
	jmp .Lc4829
.Lc4810:
	lea rdx, [rcx + 5]
	lea rdi, [rax - 5]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rdi
	mov esi, dword ptr [rcx + 1]
	cmp rdi, 3
	ja .Lc4878
.Lc4829:
	mov eax, 4294967295
	mov qword ptr [r12], rsi
.Lc4832:
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], 0
	mov rcx, rdx
.Lc4841:
	mov word ptr [r12 - 4], 0
	mov word ptr [r12 - 6], r15w
	mov r13d, 4294967295
	xor edx, edx
	mov rsi, rcx
	mov rax, rdi
.Lc485d:
	movzx ecx, dx
	add r12, 16
	add r15d, ecx
	dec r14
	mov rcx, rsi
	jne .Lc47b4
	jmp .Lc4b5d
.Lc4878:
	lea rdx, [rcx + 9]
	lea rdi, [rax - 9]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rdi
	mov r8d, dword ptr [rcx + 5]
	shl r8, 32
	or r8, rsi
	mov qword ptr [r12], r8
	cmp rdi, 1
	ja .Lc48a4
	mov eax, 4294967295
	jmp .Lc4832
.Lc48a4:
	lea rsi, [rcx + 11]
	add rax, -11
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], rax
	movzx edx, word ptr [rcx + 9]
	mov word ptr [r12 - 4], dx
	mov word ptr [r12 - 6], r15w
	cmp edx, 961
	jb .Lc48eb
	mov ecx, 4294967290
	lea rdi, [rip + aPoseSize]
	mov r13d, 4294967290
	mov qword ptr [rbp - 112], rcx
	mov qword ptr [rbp - 104], rdi
	jmp .Lc485d
.Lc48eb:
	lea ecx, [r15 + rdx]
	xor r13d, r13d
	cmp ecx, 1172
	ja .Lc485d
	mov rcx, rax
	sub rcx, rdx
	jae .Lc4922
	mov ecx, 4294967295
	mov r13d, 4294967295
	mov qword ptr [rbp - 112], rcx
	mov qword ptr [rbp - 104], 0
	jmp .Lc485d
.Lc4922:
	mov r8, rcx
	mov eax, r15d
	lea rcx, [rip + clock_sample_table_v1003]
	lea rdi, [rax + rcx + 364136]
	lea rcx, [rsi + rdx]
	mov qword ptr [rbp - 144], r8
	mov qword ptr [rbp - 128], rcx
	mov qword ptr [rbp - 152], rcx
	mov qword ptr [rbp - 120], r8
	call qword ptr [rip + memcpy_ptr]
	movzx edx, word ptr [r12 - 4]
	mov rsi, qword ptr [rbp - 152]
	mov rax, qword ptr [rbp - 144]
	jmp .Lc485d
.Lc4970:
	xor edx, edx
.Lc4972:
	cmp rsi, 3
	jbe .Lc450b
	lea rsi, [rcx + 8]
	lea rdi, [rax - 8]
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], rdi
	mov rdi, rax
	mov esi, dword ptr [rcx + 4]
	shl rsi, 32
	or rsi, rdx
	add rdi, -8
	mov qword ptr [rip + realtime_peer_record_v1003], rsi
	je .Lc53e1
	add rax, -9
	mov qword ptr [rbp - 120], rax
	movzx edx, byte ptr [rcx + 8]
	mov byte ptr [rip + online_protocol_data_4f4efb8], dl
	mov qword ptr [rbp - 280], rdx
	cmp rdx, 32
	jb .Lc5ba7
	mov edx, 4294967290
	lea rsi, [rip + aStreetCount]
	mov dword ptr [rbp - 132], 4294967290
	mov qword ptr [rbp - 112], rdx
	mov qword ptr [rbp - 104], rsi
	jmp .Lc5bbf
.Lc49f0:
	xor eax, eax
.Lc49f2:
	cmp rcx, 3
	ja .Lc4a12
.Lc49f8:
	mov dword ptr [rbp - 112], 4294967295
.Lc49ff:
	mov qword ptr [rip + realtime_peer_record_v1003], rax
.Lc4a06:
	mov byte ptr [rip + online_protocol_data_4f4efb8], 0
	jmp .Lc4b5d
.Lc4a12:
	lea rcx, [r8 + 8]
	lea rdx, [r9 - 8]
	mov qword ptr [rbp - 128], rcx
	mov qword ptr [rbp - 120], rdx
	mov rdx, r9
	mov ecx, dword ptr [r8 + 4]
	shl rcx, 32
	or rcx, rax
	add rdx, -8
	mov qword ptr [rip + realtime_peer_record_v1003], rcx
	je .Lc53e1
	add r9, -9
	mov qword ptr [rbp - 120], r9
	movzx eax, byte ptr [r8 + 8]
	mov byte ptr [rip + online_protocol_data_4f4efb8], al
	cmp rax, 65
	jb .Lc633f
	mov ecx, 4294967290
	lea rdx, [rip + aCrowdCount]
	mov r14d, 4294967290
	mov qword ptr [rbp - 112], rcx
	mov qword ptr [rbp - 104], rdx
	jmp .Lc634b
.Lc4a7d:
	xor edx, edx
.Lc4a7f:
	cmp rsi, 3
	ja .Lc4aa1
.Lc4a85:
	mov dword ptr [rbp - 112], 4294967295
.Lc4a8c:
	mov qword ptr [rip + realtime_peer_record_v1003], rdx
.Lc4a93:
	xor eax, eax
	mov qword ptr [rip + online_protocol_data_4f4efb8], rax
	jmp .Lc4b5d
.Lc4aa1:
	lea rsi, [rcx + 8]
	lea rdi, [rax - 8]
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], rdi
	mov r8d, dword ptr [rcx + 4]
	shl r8, 32
	or r8, rdx
	mov qword ptr [rip + realtime_peer_record_v1003], r8
	cmp rdi, 3
	ja .Lc5a4b
	mov dword ptr [rbp - 112], 4294967295
	jmp .Lc4a93
.Lc4ad6:
	xor eax, eax
.Lc4ad8:
	cmp rsi, 3
	ja .Lc4aee
.Lc4ade:
	mov dword ptr [rbp - 112], 4294967295
	mov qword ptr [rip + realtime_peer_record_v1003], rax
	jmp .Lc4b5d
.Lc4aee:
	lea rsi, [rdx + 8]
	add rcx, -8
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], rcx
	mov ecx, dword ptr [rdx + 4]
	shl rcx, 32
	or rax, rcx
	mov qword ptr [rip + realtime_peer_record_v1003], rax
	jmp .Lc4b5d
.Lc4b11:
	xor eax, eax
.Lc4b13:
	cmp rsi, 3
	ja .Lc4b2c
	mov ecx, 4294967295
	mov qword ptr [rbp - 112], rcx
	mov qword ptr [rbp - 104], 0
	jmp .Lc4b46
.Lc4b2c:
	lea rsi, [rdx + 8]
	add rcx, -8
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], rcx
	mov ecx, dword ptr [rdx + 4]
	shl rcx, 32
	or rax, rcx
.Lc4b46:
	lea rsi, [rip + online_protocol_data_4f4efb8]
	lea rdi, [rbp - 128]
	mov qword ptr [rip + realtime_peer_record_v1003], rax
	call decode_entity_state_cc9e0
.Lc4b5d:
	mov eax, dword ptr [rbp - 112]
	test eax, eax
	jne .Lc4b6f
	cmp qword ptr [rbp - 120], 0
	jne .Lc2e76
.Lc4b6f:
	test eax, eax
	jne .Lc2e76
	mov eax, dword ptr [rip + realtime_leave_state_v1003]
	movzx ecx, byte ptr [rip + realtime_room_mode_v1003]
	test eax, eax
	sete dl
	cmp cl, 2
	sete sil
	and sil, dl
	cmp sil, 1
	jne .Lc4bcb
	mov qword ptr [rip + realtime_last_packet_at_v1003], rbx
	vmovups xmm0, xmmword ptr [rip + realtime_peer_record_v1003]
	vmovups xmmword ptr [rip + online_protocol_block_4ef63bd], xmm0
	mov byte ptr [rip + online_protocol_byte_4ef62f3], 1
	mov qword ptr [rip + long_4ef63d0], rbx
	vzeroupper
	call send_realtime_join_packet_cd3c0
	jmp .Lc2e7d
.Lc4bcb:
	test eax, eax
	sete dl
	cmp cl, 4
	sete sil
	and sil, dl
	cmp sil, 1
	jne .Lc4ce0
	mov dword ptr [rip + realtime_leave_state_v1003], 2
	lea rdx, [rip + online_protocol_block_4ef62f4]
	movzx eax, byte ptr [rip + realtime_peer_record_v1003]
	mov byte ptr [rip + online_protocol_byte_4ef62f1], al
	movzx ecx, byte ptr [rip + online_protocol_data_4f4efb1]
	mov byte ptr [rip + online_protocol_byte_4ef62f2], cl
	vmovups ymm0, ymmword ptr [rip + online_protocol_data_4f4efb2]
	vmovups ymmword ptr [rip + online_protocol_block_4ef62f4], ymm0
	vmovups ymm0, ymmword ptr [rip + online_protocol_data_4f4efd2]
	vmovups ymmword ptr [rip + online_protocol_block_4ef6314], ymm0
	vmovups ymm0, ymmword ptr [rip + online_protocol_data_4f4eff2]
	vmovups ymmword ptr [rip + online_protocol_block_4ef6334], ymm0
	vmovups ymm0, ymmword ptr [rip + online_protocol_block_4f4f012]
	vmovups ymmword ptr [rip + online_protocol_block_4ef6354], ymm0
	vmovups ymm0, ymmword ptr [rip + online_protocol_block_4f4f032]
	vmovups ymmword ptr [rip + online_protocol_block_4ef6374], ymm0
	vmovups ymm0, ymmword ptr [rip + realtime_packet_names_v1003]
	vmovups ymmword ptr [rip + realtime_peer_names_v1003], ymm0
	vmovdqu ymm0, ymmword ptr [rip + online_protocol_data_4f4f05b]
	vmovdqu ymmword ptr [rip + online_protocol_data_4ef639d], ymm0
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rbp - 1328], ymm0
	vmovdqu ymmword ptr [rbp - 1280], ymm0
	vmovdqu ymmword ptr [rbp - 1296], ymm0
	mov dword ptr [rbp - 1328], 2
	mov byte ptr [rbp - 1322], al
	mov rax, qword ptr [rip + realtime_receive_reply_v1003]
	mov byte ptr [rbp - 1321], cl
	mov qword ptr [rbp - 1320], rdx
	test rax, rax
	je .Lc2e7d
	mov rdi, qword ptr [rip + realtime_send_context_v1003]
	lea rsi, [rbp - 1328]
.Lc4cd6:
	vzeroupper
	call rax
	jmp .Lc2e7d
.Lc4ce0:
	cmp cl, 3
	jne .Lc4d01
	cmp eax, 1
	je .Lc4d1e
	test eax, eax
	jne .Lc2e7d
	mov r15d, dword ptr [rip + online_protocol_int_4f4d610]
	mov rax, rbx
	jmp .Lc4fbb
.Lc4d01:
	cmp eax, 1
	jne .Lc2e7d
	mov eax, dword ptr [rip + online_protocol_int_4f4d610]
	cmp eax, dword ptr [rip + realtime_acknowledged_tick_v1003]
	jne .Lc2e7d
	jmp .Lc4d35
.Lc4d1e:
	mov r15d, dword ptr [rip + online_protocol_int_4f4d610]
	mov rax, rbx
	cmp r15d, dword ptr [rip + realtime_acknowledged_tick_v1003]
	jne .Lc4fbb
.Lc4d35:
	inc qword ptr [rip + realtime_packets_base_count_v1003]
	lea r15, [rip + clock_sample_table_v1003]
	movzx eax, word ptr [rip + online_protocol_data_4f4d616]
	mov ecx, dword ptr [rip + realtime_room_number_v1003]
	mov qword ptr [rbp - 144], rax
	movzx eax, al
	mov dword ptr [rbp - 152], ecx
	lea rax, [rax + 4*rax]
	cmp byte ptr [r15 + 4*rax + 2554], 0
	je .Lc53f4
	mov rcx, qword ptr [rbp - 144]
	lea rdx, [r15 + 4*rax + 2552]
	cmp word ptr [rdx], cx
	jne .Lc53f4
	mov byte ptr [rdx + 2], 0
	inc qword ptr [rip + online_protocol_long_4f4a0c8]
	xor esi, esi
	movzx r9d, byte ptr [rip + reliable_queue_head_v1003]
	test r9b, r9b
	je .Lc53ed
	vpbroadcastd xmm0, dword ptr [rip + int_aedf08]
	vpbroadcastd ymm1, dword ptr [rip + int_aedf08]
	lea rdi, [r15 + 4*rax + 2604]
	xor r8d, r8d
	jmp .Lc4e2b
.Lc4dc8:
	movzx eax, word ptr [r15 + 2*r8 + 7674]
	movsxd rcx, esi
	lea esi, [rcx + 1]
	mov word ptr [r15 + 2*rcx + 7674], ax
	movzx eax, byte ptr [r8 + r15 + 7770]
	mov byte ptr [rcx + r15 + 7770], al
	mov rax, qword ptr [r15 + 8*r8 + 7800]
	mov qword ptr [r15 + 8*rcx + 7800], rax
	movzx eax, word ptr [r15 + 2*r8 + 7722]
	mov word ptr [r15 + 2*rcx + 7722], ax
	movzx r9d, byte ptr [rip + reliable_queue_head_v1003]
.Lc4e1b:
	inc r8
	movzx eax, r9b
	cmp r8, rax
	jae .Lc53ed
.Lc4e2b:
	movzx r10d, byte ptr [rdx + 3]
	test r10, r10
	je .Lc4dc8
	movzx r11d, word ptr [r15 + 2*r8 + 7722]
	cmp r10b, 4
	jae .Lc4e4f
	xor r14d, r14d
	xor r12d, r12d
	jmp .Lc4f72
.Lc4e4f:
	cmp r10b, 32
	jae .Lc4e60
	xor r14d, r14d
	xor r12d, r12d
	jmp .Lc4f1d
.Lc4e60:
	vmovd xmm2, r11d
	mov eax, r10d
	mov r14d, r10d
	vxorps xmm3, xmm3, xmm3
	xor r12d, r12d
	vxorps xmm4, xmm4, xmm4
	vxorps xmm5, xmm5, xmm5
	vxorps xmm6, xmm6, xmm6
	shr eax, 5
	and r14d, -32
	shl eax, 6
	vpbroadcastw xmm2, xmm2
.Lc4e8d:
	vpcmpeqw xmm7, xmm2, xmmword ptr [rdi + r12 - 48]
	vpmovzxwd ymm7, xmm7
	vpand ymm7, ymm7, ymm1
	vorps ymm3, ymm3, ymm7
	vpcmpeqw xmm7, xmm2, xmmword ptr [rdi + r12 - 32]
	vpmovzxwd ymm7, xmm7
	vpand ymm7, ymm7, ymm1
	vorps ymm4, ymm4, ymm7
	vpcmpeqw xmm7, xmm2, xmmword ptr [rdi + r12 - 16]
	vpmovzxwd ymm7, xmm7
	vpand ymm7, ymm7, ymm1
	vorps ymm5, ymm5, ymm7
	vpcmpeqw xmm7, xmm2, xmmword ptr [rdi + r12]
	add r12, 64
	vpmovzxwd ymm7, xmm7
	vpand ymm7, ymm7, ymm1
	vorps ymm6, ymm6, ymm7
	cmp rax, r12
	jne .Lc4e8d
	vorps ymm2, ymm4, ymm3
	vorps ymm2, ymm5, ymm2
	vorps ymm2, ymm6, ymm2
	vextractf128 xmm3, ymm2, 1
	vorps xmm2, xmm2, xmm3
	vshufps xmm3, xmm2, xmm2, 238
	vorps xmm2, xmm2, xmm3
	vshufps xmm3, xmm2, xmm2, 85
	vorps xmm2, xmm2, xmm3
	vmovd r12d, xmm2
	cmp r14d, r10d
	je .Lc4f88
	test r10b, 28
	je .Lc4f72
.Lc4f1d:
	vmovd xmm3, r11d
	vmovd xmm2, r12d
	mov rax, r14
	mov r14d, r10d
	and r14d, -4
	vpbroadcastw xmm3, xmm3
.Lc4f36:
	vmovq xmm4, qword ptr [rdx + 2*rax + 4]
	add rax, 4
	vpcmpeqw xmm4, xmm4, xmm3
	vpmovzxwd xmm4, xmm4
	vpand xmm4, xmm4, xmm0
	vpor xmm2, xmm2, xmm4
	cmp r14, rax
	jne .Lc4f36
	vpshufd xmm3, xmm2, 238
	vpor xmm2, xmm2, xmm3
	vpshufd xmm3, xmm2, 85
	vpor xmm2, xmm2, xmm3
	vmovd r12d, xmm2
	cmp r14d, r10d
	je .Lc4f88
.Lc4f72:
	xor eax, eax
	cmp word ptr [rdx + 2*r14 + 4], r11w
	sete al
	inc r14
	or r12d, eax
	cmp r10, r14
	jne .Lc4f72
.Lc4f88:
	test r12d, r12d
	je .Lc4dc8
	movzx ecx, word ptr [rip + reliable_queue_free_count_v1003]
	movzx eax, word ptr [r15 + 2*r8 + 7674]
	lea r10d, [rcx + 1]
	mov word ptr [rip + reliable_queue_free_count_v1003], r10w
	mov word ptr [r15 + 2*rcx + 8564], ax
	jmp .Lc4e1b
.Lc4fbb:
	mov r14, qword ptr [rip + memset_ptr]
	lea rdi, [rip + realtime_acknowledged_tick_v1003]
	mov edx, 341192
	xor esi, esi
	mov qword ptr [rip + realtime_last_packet_at_v1003], rax
	vzeroupper
	call r14
	vmovaps ymm0, ymmword ptr [rip + block_aea840]
	vmovaps ymm3, ymmword ptr [rip + block_aeb420]
	mov dword ptr [rip + realtime_acknowledged_tick_v1003], r15d
	mov dword ptr [rip + realtime_acknowledge_base_v1003], 4294967295
	vmovaps ymm4, ymmword ptr [rip + block_aebe00]
	vmovaps xmm1, xmmword ptr [rip + block_ab8b70]
	vmovaps xmm2, xmmword ptr [rip + block_ab9590]
	lea rdi, [rip + online_protocol_data_4ef63f0]
	mov edx, 2048
	mov esi, 255
	vmovups ymmword ptr [rip + block_4ef83c4], ymm0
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
	vmovaps ymm4, ymmword ptr [rip + block_aec860]
	vmovups ymmword ptr [rip + block_4ef8564], ymm3
	vmovaps ymm3, ymmword ptr [rip + block_ae8dc0]
	vmovups ymmword ptr [rip + block_4ef8584], ymm4
	vmovups ymmword ptr [rip + block_4ef85a4], ymm3
	vmovups xmmword ptr [rip + block_4ef85c4], xmm1
	vmovaps xmm1, xmmword ptr [rip + block_ab7080]
	vmovups xmmword ptr [rip + block_4ef85d4], xmm2
	vmovups xmmword ptr [rip + block_4ef85e4], xmm1
	mov word ptr [rip + reliable_queue_free_count_v1003], 280
	vzeroupper
	call r14
	mov dword ptr [rip + realtime_leave_state_v1003], 1
	mov dword ptr [rip + is_realtime_room_locked_v1003], 0
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rip + online_protocol_short_4f4efc0]
	movzx eax, byte ptr [rip + realtime_peer_record_v1003]
	vmovups ymmword ptr [rbp - 1328], ymm0
	vmovups ymmword ptr [rbp - 1280], ymm0
	vmovups ymmword ptr [rbp - 1296], ymm0
	mov dword ptr [rbp - 1328], 1
	mov byte ptr [rip + online_protocol_byte_4ef62f0], al
	mov byte ptr [rbp - 1324], al
	movzx eax, byte ptr [rip + online_protocol_data_4f4efb2]
	mov byte ptr [rbp - 1323], al
	mov rax, qword ptr [rip + realtime_receive_reply_v1003]
	mov qword ptr [rbp - 1304], rcx
	test rax, rax
	je .Lc51c5
	mov rdi, qword ptr [rip + realtime_send_context_v1003]
	lea rsi, [rbp - 1328]
	vzeroupper
	call rax
.Lc51c5:
	lea rdi, [rip + keepalive_packet_buffer_v1003]
	mov edx, 13464
	xor esi, esi
	mov qword ptr [rip + long_4ef63d8], rbx
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov byte ptr [rip + data_4f4a184], 7
	mov qword ptr [rip + realtime_join_name_v1003], rbx
	call build_keepalive_packet_c94f0
	lea rdi, [rip + realtime_send_buffer_v1003]
	lea rdx, [rbp - 128]
	mov esi, 1172
	call build_realtime_packet_c9790
	test eax, eax
	js .Lc5236
	mov rcx, qword ptr [rip + realtime_send_function_v1003]
	test rcx, rcx
	je .Lc2e7d
	mov rdi, qword ptr [rip + realtime_send_context_v1003]
	lea rsi, [rip + realtime_send_buffer_v1003]
	mov edx, eax
	call rcx
	jmp .Lc2e7d
.Lc5236:
	inc qword ptr [rip + realtime_change_count_v1003]
	jmp .Lc2e7d
.Lc5242:
	xor edx, edx
.Lc5244:
	cmp rsi, 3
	jbe .Lc450b
	lea rsi, [rcx + 8]
	lea rdi, [rax - 8]
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], rdi
	mov rdi, rax
	mov esi, dword ptr [rcx + 4]
	shl rsi, 32
	or rsi, rdx
	add rdi, -8
	mov qword ptr [rip + realtime_peer_record_v1003], rsi
	je .Lc53e1
	lea rdx, [rcx + 9]
	add rax, -9
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rax
	movzx eax, byte ptr [rcx + 8]
	mov byte ptr [rip + online_protocol_data_4f4efb8], al
	test al, al
	je .Lc4b5d
	lea r15, [rip + online_protocol_short_4f4efc0]
	xor r12d, r12d
	lea r13, [rbp - 1328]
	lea r14, [rbp - 128]
	jmp .Lc5300
.Lc52b5:
	mov eax, 4294967295
	mov byte ptr [rcx], 0
.Lc52bd:
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], 0
	xor eax, eax
.Lc52cb:
	cmp r12, 20
	mov rsi, r13
	mov rdi, r14
	cmovb rsi, r15
	mov word ptr [rsi + 2], ax
	add rsi, 8
	call decode_entity_state_cc9e0
	movzx eax, byte ptr [rip + online_protocol_data_4f4efb8]
	inc r12
	add r15, 160
	cmp r12, rax
	jae .Lc4b5d
.Lc5300:
	cmp dword ptr [rbp - 112], 0
	jne .Lc4b5d
	mov rax, qword ptr [rbp - 120]
	cmp r12, 20
	mov rcx, r13
	cmovb rcx, r15
	test rax, rax
	je .Lc52b5
	mov rdx, qword ptr [rbp - 128]
	lea rdi, [rax - 1]
	lea rsi, [rdx + 1]
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], rdi
	test rdx, rdx
	je .Lc533c
	movzx esi, byte ptr [rdx]
	jmp .Lc533e
.Lc533c:
	xor esi, esi
.Lc533e:
	mov byte ptr [rcx], sil
	cmp rax, 2
	ja .Lc5351
	mov eax, 4294967295
	jmp .Lc52bd
.Lc5351:
	lea rcx, [rdx + 3]
	add rax, -3
	mov qword ptr [rbp - 128], rcx
	mov qword ptr [rbp - 120], rax
	movzx eax, word ptr [rdx + 1]
	jmp .Lc52cb
.Lc536a:
	xor edx, edx
.Lc536c:
	cmp rsi, 3
	jbe .Lc450b
	lea rsi, [rcx + 8]
	lea rdi, [rax - 8]
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], rdi
	mov rdi, rax
	mov esi, dword ptr [rcx + 4]
	shl rsi, 32
	or rsi, rdx
	add rdi, -8
	mov qword ptr [rip + realtime_peer_record_v1003], rsi
	je .Lc53e1
	lea rdx, [rcx + 9]
	add rax, -9
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rax
	movzx ecx, byte ptr [rcx + 8]
	mov byte ptr [rip + online_protocol_data_4f4efb8], cl
	cmp cl, 13
	jb .Lc6545
	mov eax, 4294967290
	mov qword ptr [rbp - 112], rax
	lea rax, [rip + aAmbientCount]
	mov qword ptr [rbp - 104], rax
	mov eax, 4294967290
	jmp .Lc654f
.Lc53e1:
	mov dword ptr [rbp - 112], 4294967295
	jmp .Lc4a06
.Lc53ed:
	mov byte ptr [rip + reliable_queue_head_v1003], sil
.Lc53f4:
	vpbroadcastd xmm0, dword ptr [rip + int_aedf08]
	vpbroadcastd ymm1, dword ptr [rip + int_aedf08]
	mov rax, qword ptr [rbp - 144]
	xor esi, esi
	lea edx, [rax - 1]
	jmp .Lc5428
.Lc5414:
	mov byte ptr [rip + reliable_queue_head_v1003], r8b
.Lc541b:
	inc esi
	dec dl
	cmp esi, 32
	je .Lc5676
.Lc5428:
	mov eax, dword ptr [rbp - 152]
	bt eax, esi
	jae .Lc541b
	mov eax, esi
	not eax
	add eax, dword ptr [rbp - 144]
	movzx ecx, al
	lea rcx, [rcx + 4*rcx]
	cmp byte ptr [r15 + 4*rcx + 2554], 0
	je .Lc541b
	lea rdi, [r15 + 4*rcx + 2552]
	cmp word ptr [rdi], ax
	jne .Lc541b
	mov byte ptr [rdi + 2], 0
	inc qword ptr [rip + online_protocol_long_4f4a0c8]
	xor r8d, r8d
	movzx r11d, byte ptr [rip + reliable_queue_head_v1003]
	test r11b, r11b
	je .Lc5414
	movzx eax, dl
	xor r10d, r10d
	lea rax, [rax + 4*rax]
	lea r9, [r15 + 4*rax + 2556]
	jmp .Lc54ef
.Lc548b:
	movzx eax, word ptr [r15 + 2*r10 + 7674]
	movsxd rcx, r8d
	lea r8d, [rcx + 1]
	mov word ptr [r15 + 2*rcx + 7674], ax
	movzx eax, byte ptr [r10 + r15 + 7770]
	mov byte ptr [rcx + r15 + 7770], al
	mov rax, qword ptr [r15 + 8*r10 + 7800]
	mov qword ptr [r15 + 8*rcx + 7800], rax
	movzx eax, word ptr [r15 + 2*r10 + 7722]
	mov word ptr [r15 + 2*rcx + 7722], ax
	movzx r11d, byte ptr [rip + reliable_queue_head_v1003]
.Lc54df:
	inc r10
	movzx eax, r11b
	cmp r10, rax
	jae .Lc5414
.Lc54ef:
	movzx r14d, byte ptr [rdi + 3]
	test r14, r14
	je .Lc548b
	movzx r12d, word ptr [r15 + 2*r10 + 7722]
	cmp r14b, 4
	jae .Lc5512
	xor r13d, r13d
	xor eax, eax
	jmp .Lc5630
.Lc5512:
	cmp r14b, 32
	jae .Lc5522
	xor r13d, r13d
	xor eax, eax
	jmp .Lc55dd
.Lc5522:
	vmovd xmm2, r12d
	mov eax, r14d
	mov r13d, r14d
	vxorps xmm3, xmm3, xmm3
	xor ecx, ecx
	vxorps xmm4, xmm4, xmm4
	vxorps xmm5, xmm5, xmm5
	vxorps xmm6, xmm6, xmm6
	shr eax, 5
	and r13d, -32
	shl eax, 6
	vpbroadcastw xmm2, xmm2
.Lc554e:
	vpcmpeqw xmm7, xmm2, xmmword ptr [r9 + rcx]
	vpmovzxwd ymm7, xmm7
	vpand ymm7, ymm7, ymm1
	vorps ymm3, ymm3, ymm7
	vpcmpeqw xmm7, xmm2, xmmword ptr [r9 + rcx + 16]
	vpmovzxwd ymm7, xmm7
	vpand ymm7, ymm7, ymm1
	vorps ymm4, ymm4, ymm7
	vpcmpeqw xmm7, xmm2, xmmword ptr [r9 + rcx + 32]
	vpmovzxwd ymm7, xmm7
	vpand ymm7, ymm7, ymm1
	vorps ymm5, ymm5, ymm7
	vpcmpeqw xmm7, xmm2, xmmword ptr [r9 + rcx + 48]
	add rcx, 64
	vpmovzxwd ymm7, xmm7
	vpand ymm7, ymm7, ymm1
	vorps ymm6, ymm6, ymm7
	cmp rax, rcx
	jne .Lc554e
	vorps ymm2, ymm4, ymm3
	vorps ymm2, ymm5, ymm2
	vorps ymm2, ymm6, ymm2
	vextractf128 xmm3, ymm2, 1
	vorps xmm2, xmm2, xmm3
	vshufps xmm3, xmm2, xmm2, 238
	vorps xmm2, xmm2, xmm3
	vshufps xmm3, xmm2, xmm2, 85
	vorps xmm2, xmm2, xmm3
	vmovd eax, xmm2
	cmp r13d, r14d
	je .Lc5644
	test r14b, 28
	je .Lc5630
.Lc55dd:
	vmovd xmm3, r12d
	vmovd xmm2, eax
	mov rcx, r13
	mov r13d, r14d
	and r13d, -4
	vpbroadcastw xmm3, xmm3
.Lc55f5:
	vmovq xmm4, qword ptr [r9 + 2*rcx]
	add rcx, 4
	vpcmpeqw xmm4, xmm4, xmm3
	vpmovzxwd xmm4, xmm4
	vpand xmm4, xmm4, xmm0
	vpor xmm2, xmm2, xmm4
	cmp r13, rcx
	jne .Lc55f5
	vpshufd xmm3, xmm2, 238
	vpor xmm2, xmm2, xmm3
	vpshufd xmm3, xmm2, 85
	vpor xmm2, xmm2, xmm3
	vmovd eax, xmm2
	cmp r13d, r14d
	je .Lc5644
.Lc5630:
	xor ecx, ecx
	cmp word ptr [r9 + 2*r13], r12w
	sete cl
	inc r13
	or eax, ecx
	cmp r14, r13
	jne .Lc5630
.Lc5644:
	test eax, eax
	je .Lc548b
	movzx ecx, word ptr [rip + reliable_queue_free_count_v1003]
	movzx eax, word ptr [r15 + 2*r10 + 7674]
	lea r14d, [rcx + 1]
	mov word ptr [rip + reliable_queue_free_count_v1003], r14w
	mov word ptr [r15 + 2*rcx + 8564], ax
	jmp .Lc54df
.Lc5676:
	vzeroupper
	call check_reliable_queue_room_cd5b0
	movzx ecx, word ptr [rip + realtime_receive_gap_v1003]
	mov eax, dword ptr [rip + realtime_acknowledge_base_v1003]
	test eax, eax
	js .Lc5722
	mov esi, ecx
	sub esi, eax
	test si, si
	jle .Lc5aa4
	mov r8d, dword ptr [rip + realtime_reliable_counters_v1003]
	movzx edi, si
	add r8d, edi
	mov dword ptr [rip + realtime_reliable_counters_v1003], r8d
	mov edx, dword ptr [rip + online_protocol_data_4ef6c40]
	inc edx
	mov dword ptr [rip + online_protocol_data_4ef6c40], edx
	cmp r8d, 500
	jb .Lc56f2
	mov r9d, r8d
	xor eax, eax
	sub r9d, edx
	jbe .Lc56e1
	imul eax, r9d, 1000
	xor edx, edx
	div r8d
.Lc56e1:
	mov dword ptr [rip + int_4ef6c44], eax
	mov qword ptr [rip + realtime_reliable_counters_v1003], 0
.Lc56f2:
	xor eax, eax
	cmp si, 32
	ja .Lc5714
	mov eax, dword ptr [rip + realtime_acknowledge_bits_v1003]
	dec dil
	shlx rdx, rax, rsi
	mov eax, 1
	shlx rax, rax, rdi
	or eax, edx
.Lc5714:
	mov dword ptr [rip + realtime_acknowledge_bits_v1003], eax
	mov dword ptr [rip + realtime_acknowledge_base_v1003], ecx
	jmp .Lc5732
.Lc5722:
	mov dword ptr [rip + realtime_acknowledge_base_v1003], ecx
	mov dword ptr [rip + realtime_acknowledge_bits_v1003], 0
.Lc5732:
	mov al, 1
	mov dword ptr [rbp - 144], eax
.Lc573a:
	movzx eax, word ptr [rip + realtime_last_sequence_v1003]
	movzx ecx, byte ptr [rip + realtime_own_slot_v1003]
	mov byte ptr [rbp - 152], cl
	test cl, cl
	je .Lc587c
	xor r12d, r12d
	mov r13d, 1
.Lc575f:
	movzx edx, word ptr [r15 + 2*r12 + 357326]
	mov esi, edx
	sub esi, eax
	cmp si, 1023
	ja .Lc585e
	xor r9d, r9d
	mov edi, 4294967295
	lea r10, [rip + online_protocol_data_4f304aa]
	mov r8d, 4294967295
	xor r11d, r11d
	jmp .Lc57ab
.Lc5791:
	test r8d, r8d
	cmovs r8d, r9d
.Lc5798:
	inc r9
	add r10, 824
	cmp r9, 128
	je .Lc57df
.Lc57ab:
	cmp byte ptr [r10 - 2], 0
	je .Lc5791
	movzx r14d, word ptr [r10]
	cmp r14w, dx
	cmove r11d, r13d
	test edi, edi
	js .Lc57da
	mov ecx, edi
	imul rcx, rcx, 824
	sub r14w, word ptr [rcx + r15 + 238170]
	test r14w, r14w
	jle .Lc5798
.Lc57da:
	mov edi, r9d
	jmp .Lc5798
.Lc57df:
	test r11d, r11d
	jne .Lc585e
	test r8d, r8d
	js .Lc57ee
	mov edi, r8d
	jmp .Lc580f
.Lc57ee:
	movsxd rdi, edi
	inc qword ptr [rip + online_protocol_long_4f4a0e0]
	imul rcx, rdi, 824
	movzx ecx, word ptr [rcx + r15 + 238170]
	sub ecx, eax
	cmp cx, si
	jle .Lc585e
.Lc580f:
	imul rax, rdi, 824
	imul rcx, r12, 816
	mov byte ptr [rax + r15 + 238168], 1
	mov word ptr [rax + r15 + 238170], dx
	lea rdi, [rax + r15 + 238176]
	lea rsi, [rcx + r15 + 357344]
	mov edx, 816
	call qword ptr [rip + memcpy_ptr]
	movzx eax, word ptr [rip + realtime_last_sequence_v1003]
	movzx ecx, byte ptr [rip + realtime_own_slot_v1003]
	mov byte ptr [rbp - 152], cl
.Lc585e:
	movzx ecx, byte ptr [rbp - 152]
	lea rdx, [r12 + 1]
	cmp rdx, rcx
	jae .Lc587c
	cmp r12, 7
	mov r12, rdx
	jb .Lc575f
.Lc587c:
	xor edx, edx
	lea rsi, [rip + online_protocol_data_4f304b0]
	xor ecx, ecx
.Lc5887:
	mov r8d, 128
	mov rdi, rsi
	jmp .Lc589e
.Lc5892:
	add rdi, 824
	dec r8
	je .Lc58c6
.Lc589e:
	cmp byte ptr [rdi - 8], 0
	je .Lc5892
	cmp word ptr [rdi - 6], ax
	jne .Lc5892
	inc eax
	mov byte ptr [rdi - 8], 0
	mov qword ptr [rbp + 8*rdx - 1320], rdi
	inc rdx
	inc ecx
	mov word ptr [rip + realtime_last_sequence_v1003], ax
	jmp .Lc5887
.Lc58c6:
	movsxd rax, edx
	add qword ptr [rip + online_protocol_long_4f4a0d8], rax
	mov qword ptr [rip + realtime_last_packet_at_v1003], rbx
	test rdx, rdx
	je .Lc5949
	mov r12d, ecx
	xor r13d, r13d
	lea r14, [rbp - 128]
	jmp .Lc58f0
.Lc58e8:
	inc r13
	cmp r12, r13
	je .Lc5949
.Lc58f0:
	mov rax, qword ptr [rbp + 8*r13 - 1320]
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rbp - 128], ymm0
	vmovdqu ymmword ptr [rbp - 80], ymm0
	vmovdqu ymmword ptr [rbp - 96], ymm0
	mov dword ptr [rbp - 128], 4
	mov qword ptr [rbp - 80], rax
	cmp byte ptr [rax], 27
	jne .Lc592c
	mov ecx, 258
	bextr eax, dword ptr [rax + 8], ecx
	mov dword ptr [rip + is_realtime_room_locked_v1003], eax
.Lc592c:
	mov rax, qword ptr [rip + realtime_receive_reply_v1003]
	test rax, rax
	je .Lc58e8
	mov rdi, qword ptr [rip + realtime_send_context_v1003]
	mov rsi, r14
	vzeroupper
	call rax
	jmp .Lc58e8
.Lc5949:
	movzx eax, byte ptr [rip + realtime_room_mode_v1003]
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rbp - 224], ymm0
	vmovdqu ymmword ptr [rbp - 240], ymm0
	vmovdqu ymmword ptr [rbp - 272], ymm0
	add eax, -6
	cmp eax, 9
	ja .Lc2e7d
	lea rcx, [rip + jpt_C5986]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov rcx, qword ptr [rip + realtime_server_clock_v1003]
	mov rax, qword ptr [rip + realtime_peer_record_v1003]
	cmp rcx, -1
	setne dl
	cmp rax, rcx
	setb cl
	test dl, cl
	jne .Lc2e7d
	mov qword ptr [rip + realtime_server_clock_v1003], rax
	mov dword ptr [rbp - 272], 5
	mov qword ptr [rbp - 256], rax
	lea rcx, [rip + online_protocol_short_4f4efc0]
	movzx eax, byte ptr [rip + online_protocol_data_4f4efb8]
	mov byte ptr [rbp - 267], al
	mov qword ptr [rbp - 232], rcx
	jmp .Lc6b6c
.Lc59e3:
	lea rsi, [rcx + 9]
	lea r8, [rax - 9]
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], r8
	mov edi, dword ptr [rcx + 5]
	shl rdi, 32
	or rdi, rdx
	mov qword ptr [rip + online_protocol_data_4f4efb8], rdi
	cmp r8, 1
	jbe .Lc46ee
	lea rsi, [rcx + 11]
	add rax, -11
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], rax
	movzx edx, word ptr [rcx + 9]
	mov word ptr [rip + online_protocol_short_4f4efc0], dx
	cmp rdx, 961
	jb .Lc6b8f
	mov word ptr [rip + online_protocol_short_4f4efc0], 0
	mov dword ptr [rbp - 112], 4294967290
	jmp .Lc4b5d
.Lc5a4b:
	lea rdi, [rax - 12]
	mov qword ptr [rbp - 120], rdi
	mov edx, dword ptr [rsi]
	cmp rdi, 3
	ja .Lc6876
	mov dword ptr [rbp - 112], 4294967295
	mov qword ptr [rip + online_protocol_data_4f4efb8], rdx
	jmp .Lc4b5d
.Lc5a72:
	lea rdx, [rax - 36]
	mov qword ptr [rbp - 120], rdx
	movzx esi, word ptr [rcx + 34]
	mov word ptr [rip + online_protocol_data_4f4efec], si
	cmp rdx, 1
	ja .Lc6894
	mov dword ptr [rbp - 112], 4294967295
	mov word ptr [rip + online_protocol_short_4f4efee], 0
	jmp .Lc4b5d
.Lc5aa4:
	cmp cx, ax
	je .Lc6bbe
	sub eax, ecx
	cmp ax, 33
	jb .Lc6bae
	inc qword ptr [rip + online_protocol_long_4f4a0c0]
	jmp .Lc2e7d
.Lc5ac5:
	lea rsi, [rcx + 10]
	lea rdi, [rax - 10]
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], rdi
	mov rdi, rax
	mov esi, dword ptr [rcx + 6]
	shl rsi, 32
	or rsi, rdx
	add rdi, -10
	mov qword ptr [rip + online_protocol_data_4f4efb8], rsi
	je .Lc5b27
	lea rdx, [rcx + 11]
	add rax, -11
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rax
	movzx eax, byte ptr [rcx + 10]
	mov byte ptr [rip + online_protocol_data_4f4efb2], al
	test al, al
	je .Lc4b5d
	lea r14, [rip + online_protocol_data_4f4efc2]
	xor r12d, r12d
	mov r13d, 4294967295
	lea r15, [rbp - 128]
	jmp .Lc5b77
.Lc5b27:
	mov dword ptr [rbp - 112], 4294967295
	mov byte ptr [rip + online_protocol_data_4f4efb2], 0
	jmp .Lc4b5d
.Lc5b3a:
	mov qword ptr [rbp - 112], r13
	mov qword ptr [rbp - 104], 0
.Lc5b46:
	xor eax, eax
.Lc5b48:
	lea rdx, [r14 - 1]
	mov esi, 24
	mov rdi, r15
	mov rcx, r14
	mov byte ptr [r14 - 2], al
	call decode_packet_string_cc550
	movzx eax, byte ptr [rip + online_protocol_data_4f4efb2]
	inc r12
	add r14, 27
	cmp r12, rax
	jae .Lc4b5d
.Lc5b77:
	cmp dword ptr [rbp - 112], 0
	jne .Lc4b5d
	mov rax, qword ptr [rbp - 120]
	test rax, rax
	je .Lc5b3a
	mov rcx, qword ptr [rbp - 128]
	dec rax
	lea rdx, [rcx + 1]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rax
	test rcx, rcx
	je .Lc5b46
	movzx eax, byte ptr [rcx]
	jmp .Lc5b48
.Lc5ba7:
	cmp qword ptr [rbp - 280], 0
	mov dword ptr [rbp - 132], 0
	je .Lc4b5d
.Lc5bbf:
	add rcx, 9
	lea r13, [rip + online_protocol_data_4f4effc]
	mov qword ptr [rbp - 288], 0
.Lc5bd5:
	cmp dword ptr [rbp - 132], 0
	jne .Lc4b5d
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r13 - 28], ymm0
	vmovups ymmword ptr [r13 - 60], ymm0
	cmp rax, 2
	jae .Lc5c1b
	mov edx, 4294967295
	xor r15d, r15d
	mov qword ptr [rbp - 152], rcx
	mov qword ptr [rbp - 112], rdx
	mov qword ptr [rbp - 104], 0
	mov rdx, r13
	jmp .Lc5d3e
.Lc5c1b:
	lea rdx, [rcx + 2]
	lea rsi, [rax - 2]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 152], rdx
	mov qword ptr [rbp - 120], rsi
	test rcx, rcx
	je .Lc5c3c
	movzx edi, word ptr [rcx]
	jmp .Lc5c3e
.Lc5c3c:
	xor edi, edi
.Lc5c3e:
	mov rdx, qword ptr [rbp - 288]
	lea r8, [rip + clock_sample_table_v1003]
	lea r9, [r13 - 60]
	mov word ptr [r9], di
	shl rdx, 6
	lea rdx, [rdx + r8 + 363888]
	add rdx, 60
	test rsi, rsi
	je .Lc5d28
	lea rsi, [rcx + 3]
	mov qword ptr [rbp - 152], rsi
	mov qword ptr [rbp - 128], rsi
	lea rsi, [rax - 3]
	mov qword ptr [rbp - 120], rsi
	movzx r15d, byte ptr [rcx + 2]
	mov byte ptr [r13], r15b
	cmp rsi, 3
	ja .Lc5cac
	mov eax, 4294967295
	mov qword ptr [rbp - 112], rax
	mov rax, rsi
	mov qword ptr [rbp - 104], 0
	jmp .Lc5d3e
.Lc5cac:
	lea rdx, [rcx + 7]
	lea rsi, [rax - 7]
	mov r8d, r15d
	mov edi, r15d
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	mov qword ptr [rbp - 152], rdx
	shr r8b, 7
	and dil, 127
	mov qword ptr [rbp - 144], rsi
	mov edx, dword ptr [rcx + 3]
	mov dword ptr [r13 - 56], edx
	mov byte ptr [r13 - 58], r8b
	mov byte ptr [r13], dil
	cmp rsi, 3
	ja .Lc600d
	vxorps xmm0, xmm0, xmm0
	mov eax, 4294967295
	mov dword ptr [rbp - 160], 0
	mov dword ptr [rbp - 132], 4294967295
	vmovss dword ptr [rbp - 156], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], 0
	jmp .Lc5d85
.Lc5d28:
	mov eax, 4294967295
	xor r15d, r15d
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], 0
	xor eax, eax
.Lc5d3e:
	mov ecx, r15d
	mov esi, r15d
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [r13 - 56], 0
	mov dword ptr [rbp - 160], 0
	mov dword ptr [rbp - 132], 4294967295
	mov qword ptr [rbp - 144], rax
	shr cl, 7
	and sil, 127
	vmovss dword ptr [rbp - 156], xmm0
	vxorps xmm0, xmm0, xmm0
	mov byte ptr [r13 - 58], cl
	mov byte ptr [rdx], sil
.Lc5d85:
	vxorps xmm1, xmm1, xmm1
	vmovsd qword ptr [rbp - 176], xmm1
	vmovsd qword ptr [rbp - 184], xmm1
.Lc5d99:
	vmovsd qword ptr [rbp - 168], xmm1
.Lc5da1:
	xor r14d, r14d
	xor r12d, r12d
.Lc5da7:
	lea rdi, [rbp - 1344]
	lea rsi, [rbp - 1336]
	vzeroupper
	call qword ptr [rip + sincos_ptr]
	vmovsd xmm0, qword ptr [rbp - 1336]
	vmovsd xmm1, qword ptr [rbp - 1344]
	vmovss xmm3, dword ptr [rbp - 156]
	vcvtsd2ss xmm1, xmm1, xmm1
	vcvtsd2ss xmm0, xmm0, xmm0
	vcvtsi2ss xmm2, xmm15, r14d
	vmovss dword ptr [r13 - 28], xmm2
	vmovss dword ptr [r13 - 24], xmm3
	test r15b, 8
	jne .Lc5dfb
	vmovd eax, xmm1
	jmp .Lc5e57
.Lc5dfb:
	vbroadcastss xmm3, dword ptr [rip + int_aee1b8]
	vmovss xmm4, dword ptr [rip + online_protocol_int_aeddc8]
	mov ecx, r12d
	shr r12d, 12
	and ecx, 4095
	vandps xmm2, xmm1, xmm3
	vcmpltss xmm2, xmm2, xmm4
	vblendvps xmm1, xmm1, xmm4, xmm2
	vextractps eax, xmm1, 0
	vandps xmm1, xmm0, xmm3
	vcmpltss xmm1, xmm1, xmm4
	vblendvps xmm0, xmm0, xmm4, xmm1
	and eax, 4294963200
	vextractps edx, xmm0, 0
	or eax, ecx
	and edx, 4294963200
	or edx, r12d
	vmovd xmm0, edx
.Lc5e57:
	vmovsd xmm1, qword ptr [rbp - 184]
	cmp byte ptr [rbp - 160], 0
	mov dword ptr [r13 - 20], eax
	vmovd dword ptr [r13 - 16], xmm0
	vmovsd qword ptr [r13 - 52], xmm1
	je .Lc5ea1
	cmp qword ptr [rbp - 144], 1
	ja .Lc5f0e
	mov eax, 4294967295
	mov dword ptr [rbp - 132], 4294967295
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], 0
.Lc5ea1:
	vmovsd xmm0, qword ptr [rbp - 176]
	mov dword ptr [r13 - 12], 0
	vmovsd qword ptr [r13 - 44], xmm0
.Lc5eb7:
	vmovsd xmm0, qword ptr [rbp - 168]
	mov rcx, qword ptr [rbp - 152]
	mov rax, qword ptr [rbp - 144]
	mov dword ptr [r13 - 8], 0
	vmovsd qword ptr [r13 - 36], xmm0
	vxorpd xmm0, xmm0, xmm0
.Lc5edf:
	vdivsd xmm0, xmm0, qword ptr [rip + long_aee9c8]
	inc qword ptr [rbp - 288]
	vcvtsd2ss xmm0, xmm0, xmm0
	vmovss dword ptr [r13 - 4], xmm0
	add r13, 64
	dec qword ptr [rbp - 280]
	jne .Lc5bd5
	jmp .Lc4b5d
.Lc5f0e:
	mov rcx, qword ptr [rbp - 144]
	mov rdx, qword ptr [rbp - 152]
	lea rax, [rdx + 2]
	add rcx, -2
	mov qword ptr [rbp - 128], rax
	mov qword ptr [rbp - 120], rcx
	test rdx, rdx
	je .Lc5f41
	mov rdx, qword ptr [rbp - 152]
	movsx edx, word ptr [rdx]
	vcvtsi2sd xmm0, xmm15, edx
	jmp .Lc5f45
.Lc5f41:
	vxorpd xmm0, xmm0, xmm0
.Lc5f45:
	vdivsd xmm0, xmm0, qword ptr [rip + long_aee9c8]
	vmovsd xmm1, qword ptr [rbp - 176]
	vcvtsd2ss xmm0, xmm0, xmm0
	vmovss dword ptr [r13 - 12], xmm0
	vmovsd qword ptr [r13 - 44], xmm1
	cmp rcx, 1
	ja .Lc5f99
	mov edx, 4294967295
	mov dword ptr [rbp - 132], 4294967295
	mov qword ptr [rbp - 152], rax
	mov qword ptr [rbp - 144], rcx
	mov qword ptr [rbp - 112], rdx
	mov qword ptr [rbp - 104], 0
	jmp .Lc5eb7
.Lc5f99:
	mov rax, qword ptr [rbp - 144]
	mov rdx, qword ptr [rbp - 152]
	vmovsd xmm1, qword ptr [rbp - 168]
	lea rcx, [rdx + 4]
	add rax, -4
	mov qword ptr [rbp - 128], rcx
	mov qword ptr [rbp - 120], rax
	movsx edx, word ptr [rdx + 2]
	vcvtsi2sd xmm0, xmm15, edx
	vdivsd xmm0, xmm0, qword ptr [rip + long_aee9c8]
	vcvtsd2ss xmm0, xmm0, xmm0
	vmovss dword ptr [r13 - 8], xmm0
	vmovsd qword ptr [r13 - 36], xmm1
	cmp rax, 2
	jae .Lc6088
	mov edx, 4294967295
	vxorpd xmm0, xmm0, xmm0
	mov dword ptr [rbp - 132], 4294967295
	mov qword ptr [rbp - 112], rdx
	mov qword ptr [rbp - 104], 0
	jmp .Lc5edf
.Lc600d:
	lea rdx, [rcx + 11]
	lea rsi, [rax - 11]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	mov qword ptr [rbp - 152], rdx
	mov qword ptr [rbp - 144], rsi
	vmovss xmm0, dword ptr [rcx + 7]
	vcvtss2sd xmm0, xmm0, xmm0
	vmovsd qword ptr [rbp - 184], xmm0
	cmp rsi, 3
	ja .Lc60b6
	mov eax, 4294967295
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	mov dword ptr [rbp - 160], 0
	mov dword ptr [rbp - 132], 4294967295
	mov qword ptr [rbp - 112], rax
	vmovss dword ptr [rbp - 156], xmm0
	mov qword ptr [rbp - 104], 0
	vxorps xmm0, xmm0, xmm0
	vmovsd qword ptr [rbp - 176], xmm1
	jmp .Lc5d99
.Lc6088:
	mov rdx, qword ptr [rbp - 144]
	mov rax, qword ptr [rbp - 152]
	lea rcx, [rax + 6]
	add rdx, -6
	mov qword ptr [rbp - 128], rcx
	mov qword ptr [rbp - 120], rdx
	movsx eax, word ptr [rax + 4]
	vcvtsi2sd xmm0, xmm15, eax
	mov rax, rdx
	jmp .Lc5edf
.Lc60b6:
	lea rdx, [rcx + 15]
	lea rsi, [rax - 15]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	mov qword ptr [rbp - 152], rdx
	mov qword ptr [rbp - 144], rsi
	vmovss xmm0, dword ptr [rcx + 11]
	vcvtss2sd xmm0, xmm0, xmm0
	vmovsd qword ptr [rbp - 176], xmm0
	cmp rsi, 3
	ja .Lc6129
	mov eax, 4294967295
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 160], 0
	mov dword ptr [rbp - 132], 4294967295
	vxorps xmm1, xmm1, xmm1
	mov qword ptr [rbp - 112], rax
	vmovss dword ptr [rbp - 156], xmm0
	mov qword ptr [rbp - 104], 0
	vxorps xmm0, xmm0, xmm0
	jmp .Lc5d99
.Lc6129:
	lea rdx, [rcx + 19]
	lea rsi, [rax - 19]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	mov qword ptr [rbp - 152], rdx
	mov qword ptr [rbp - 144], rsi
	vmovss xmm0, dword ptr [rcx + 15]
	vcvtss2sd xmm0, xmm0, xmm0
	vmovsd qword ptr [rbp - 168], xmm0
	cmp rsi, 1
	ja .Lc6198
	mov eax, 4294967295
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 160], 0
	mov dword ptr [rbp - 132], 4294967295
	mov qword ptr [rbp - 112], rax
	vmovss dword ptr [rbp - 156], xmm0
	mov qword ptr [rbp - 104], 0
	vxorps xmm0, xmm0, xmm0
	jmp .Lc5da1
.Lc6198:
	lea rdx, [rcx + 21]
	lea rsi, [rax - 21]
	vmovss xmm2, dword ptr [rip + int_aee0fc]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	mov qword ptr [rbp - 152], rdx
	mov qword ptr [rbp - 144], rsi
	movzx edx, word ptr [rcx + 19]
	vcvtsi2ss xmm0, xmm15, edx
	vmulss xmm0, xmm0, dword ptr [rip + online_protocol_int_aeda78]
	vmulss xmm0, xmm0, dword ptr [rip + int_aeda20]
	vaddss xmm1, xmm0, dword ptr [rip + int_aee04c]
	vcmpltss xmm2, xmm2, xmm0
	vblendvps xmm0, xmm0, xmm1, xmm2
	vcvtss2sd xmm0, xmm0, xmm0
	vmulsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	cmp rsi, 2
	ja .Lc6231
	mov eax, 4294967295
	vxorps xmm1, xmm1, xmm1
	mov dword ptr [rbp - 160], 0
	mov dword ptr [rbp - 132], 4294967295
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], 0
	vmovss dword ptr [rbp - 156], xmm1
	jmp .Lc5da1
.Lc6231:
	lea rdx, [rcx + 24]
	lea rsi, [rax - 24]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	mov qword ptr [rbp - 152], rdx
	mov qword ptr [rbp - 144], rsi
	movzx r12d, byte ptr [rcx + 23]
	movzx edx, word ptr [rcx + 21]
	shl r12d, 16
	or r12d, edx
	cmp rsi, 2
	ja .Lc6287
	mov eax, 4294967295
	vxorps xmm1, xmm1, xmm1
	mov dword ptr [rbp - 160], 0
	mov dword ptr [rbp - 132], 4294967295
	xor r14d, r14d
	jmp .Lc62d8
.Lc6287:
	lea rdx, [rcx + 27]
	lea rsi, [rax - 27]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	mov qword ptr [rbp - 152], rdx
	mov qword ptr [rbp - 144], rsi
	movzx r14d, byte ptr [rcx + 26]
	movzx edx, word ptr [rcx + 24]
	shl r14d, 16
	or r14d, edx
	cmp rsi, 2
	ja .Lc62f1
	mov eax, 4294967295
	vxorps xmm1, xmm1, xmm1
	mov dword ptr [rbp - 132], 4294967295
	mov dword ptr [rbp - 160], 0
.Lc62d8:
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], 0
	vmovss dword ptr [rbp - 156], xmm1
	jmp .Lc5da7
.Lc62f1:
	lea rdx, [rcx + 30]
	add rax, -30
	mov dword ptr [rbp - 132], 0
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rax
	mov qword ptr [rbp - 152], rdx
	mov qword ptr [rbp - 144], rax
	movzx edx, word ptr [rcx + 27]
	movzx ecx, byte ptr [rcx + 29]
	shl ecx, 16
	or ecx, edx
	vcvtsi2ss xmm1, xmm15, ecx
	mov cl, 1
	mov dword ptr [rbp - 160], ecx
	vmovss dword ptr [rbp - 156], xmm1
	jmp .Lc5da7
.Lc633f:
	xor r14d, r14d
	test rax, rax
	je .Lc4b5d
.Lc634b:
	vmovss xmm0, dword ptr [rip + online_protocol_int_aeda78]
	vmovss xmm1, dword ptr [rip + int_aeda20]
	vmovss xmm2, dword ptr [rip + int_aee04c]
	vmovss xmm3, dword ptr [rip + int_aee0fc]
	add r8, 9
	lea rcx, [rip + online_protocol_data_4f4efbc]
	xor edx, edx
	lea rsi, [rip + clock_sample_table_v1003]
	mov edi, 4294967295
.Lc6384:
	test r14d, r14d
	jne .Lc4b5d
	test r9, r9
	je .Lc63ad
	lea r10, [r8 + 1]
	lea r11, [r9 - 1]
	mov qword ptr [rbp - 128], r10
	mov qword ptr [rbp - 120], r11
	test r8, r8
	je .Lc63c3
	movzx r14d, byte ptr [r8]
	jmp .Lc63c6
.Lc63ad:
	mov qword ptr [rbp - 112], rdi
	mov qword ptr [rbp - 104], 0
	mov word ptr [rcx], 0
	jmp .Lc647a
.Lc63c3:
	xor r14d, r14d
.Lc63c6:
	mov byte ptr [rcx], r14b
	test r11, r11
	je .Lc6467
	lea r11, [r8 + 2]
	lea r10, [r9 - 2]
	mov qword ptr [rbp - 128], r11
	mov qword ptr [rbp - 120], r10
	movzx r14d, byte ptr [r8 + 1]
	mov byte ptr [rcx + 1], r14b
	cmp r10, 1
	ja .Lc6402
	mov r8, r11
	mov qword ptr [rbp - 112], rdi
	mov qword ptr [rbp - 104], 0
	jmp .Lc647d
.Lc6402:
	lea r11, [r8 + 4]
	lea r10, [r9 - 4]
	mov qword ptr [rbp - 128], r11
	mov qword ptr [rbp - 120], r10
	movzx r14d, word ptr [r8 + 2]
	vcvtsi2ss xmm4, xmm15, r14d
	vmulss xmm4, xmm4, xmm0
	vmulss xmm4, xmm4, xmm1
	vaddss xmm5, xmm4, xmm2
	vcmpltss xmm6, xmm3, xmm4
	vblendvps xmm4, xmm4, xmm5, xmm6
	vmovss dword ptr [rcx + 4], xmm4
	cmp r10, 3
	ja .Lc64c3
	lea r8, [rdx + 4*rdx]
	mov qword ptr [rbp - 112], rdi
	mov qword ptr [rbp - 104], 0
	lea r8, [rsi + 4*r8 + 363884]
	add r8, 8
	mov dword ptr [r8], 0
	jmp .Lc6492
.Lc6467:
	mov qword ptr [rbp - 112], rdi
	mov r8, r10
	mov qword ptr [rbp - 104], 0
	mov byte ptr [rcx + 1], 0
.Lc647a:
	xor r10d, r10d
.Lc647d:
	lea r9, [rcx + 8]
	mov dword ptr [rcx + 4], 0
	mov r11, r8
	mov dword ptr [r9], 0
.Lc6492:
	mov dword ptr [rcx + 12], 0
.Lc6499:
	vxorps xmm4, xmm4, xmm4
	mov r14d, 4294967295
.Lc64a3:
	vmovss dword ptr [rcx + 16], xmm4
	inc rdx
	add rcx, 20
	dec rax
	mov r8, r11
	mov r9, r10
	jne .Lc6384
	jmp .Lc4b5d
.Lc64c3:
	lea r11, [r8 + 8]
	lea r10, [r9 - 8]
	mov qword ptr [rbp - 128], r11
	mov qword ptr [rbp - 120], r10
	vmovss xmm4, dword ptr [r8 + 4]
	vmovss dword ptr [rcx + 8], xmm4
	cmp r10, 3
	ja .Lc64f2
	mov qword ptr [rbp - 112], rdi
	mov qword ptr [rbp - 104], 0
	jmp .Lc6492
.Lc64f2:
	lea r11, [r8 + 12]
	lea r10, [r9 - 12]
	mov qword ptr [rbp - 128], r11
	mov qword ptr [rbp - 120], r10
	vmovss xmm4, dword ptr [r8 + 8]
	vmovss dword ptr [rcx + 12], xmm4
	cmp r10, 4
	jae .Lc6524
	mov qword ptr [rbp - 112], rdi
	mov qword ptr [rbp - 104], 0
	jmp .Lc6499
.Lc6524:
	lea r11, [r8 + 16]
	add r9, -16
	xor r14d, r14d
	mov qword ptr [rbp - 128], r11
	mov qword ptr [rbp - 120], r9
	mov r10, r9
	vmovss xmm4, dword ptr [r8 + 12]
	jmp .Lc64a3
.Lc6545:
	xor eax, eax
	test cl, cl
	je .Lc4b5d
.Lc654f:
	lea r15, [rip + online_protocol_data_4f4effc]
	xor r12d, r12d
	mov r13d, 4294967295
	lea r14, [rbp - 128]
.Lc6563:
	test eax, eax
	jne .Lc4b5d
	mov rax, qword ptr [rbp - 120]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r15 - 28], ymm0
	vmovups ymmword ptr [r15 - 60], ymm0
	cmp rax, 2
	jb .Lc65e9
	mov rcx, qword ptr [rbp - 128]
	lea rdx, [rcx + 2]
	mov qword ptr [rbp - 128], rdx
	lea rdx, [rax - 2]
	mov qword ptr [rbp - 120], rdx
	test rcx, rcx
	je .Lc65a3
	movzx esi, word ptr [rcx]
	jmp .Lc65a5
.Lc65a3:
	xor esi, esi
.Lc65a5:
	lea rdi, [r15 - 60]
	mov word ptr [rdi], si
	test rdx, rdx
	je .Lc65e9
	lea rdx, [rcx + 3]
	mov qword ptr [rbp - 128], rdx
	lea rdx, [rax - 3]
	mov qword ptr [rbp - 120], rdx
	movzx esi, byte ptr [rcx + 2]
	mov byte ptr [r15 - 58], sil
	cmp sil, 2
	jb .Lc66c5
	mov eax, 4294967290
	mov qword ptr [rbp - 112], rax
	lea rax, [rip + aAmbientKind]
	mov qword ptr [rbp - 104], rax
	jmp .Lc65fa
.Lc65e9:
	mov qword ptr [rbp - 112], r13
	mov qword ptr [rbp - 104], 0
	mov byte ptr [r15 - 58], 0
.Lc65fa:
	xor eax, eax
.Lc65fc:
	lea rsi, [r15 - 52]
	mov rdi, r14
	mov dword ptr [r15 - 56], eax
	vzeroupper
	call decode_packet_value_group_cc750
	mov eax, dword ptr [rbp - 112]
	test eax, eax
	jne .Lc6635
	mov rax, qword ptr [rbp - 120]
	cmp rax, 3
	ja .Lc66a6
	mov eax, 4294967295
	mov qword ptr [rbp - 112], r13
	mov qword ptr [rbp - 104], 0
.Lc6635:
	mov dword ptr [r15 - 28], 0
.Lc663d:
	mov dword ptr [r15 - 24], 0
.Lc6645:
	mov dword ptr [r15 - 20], 0
.Lc664d:
	mov rcx, r12
	lea rdx, [rip + clock_sample_table_v1003]
	mov dword ptr [r15 - 16], 0
	shl rcx, 6
	lea rcx, [rcx + rdx + 363888]
	add rcx, 48
	mov dword ptr [rcx], 0
.Lc6675:
	mov dword ptr [r15 - 8], 0
.Lc667d:
	mov dword ptr [r15 - 4], 0
.Lc6685:
	xor ecx, ecx
.Lc6687:
	mov byte ptr [r15], cl
	inc r12
	add r15, 64
	movzx ecx, byte ptr [rip + online_protocol_data_4f4efb8]
	cmp r12, rcx
	jb .Lc6563
	jmp .Lc4b5d
.Lc66a6:
	mov rcx, qword ptr [rbp - 128]
	lea rdx, [rcx + 4]
	mov qword ptr [rbp - 128], rdx
	lea rdx, [rax - 4]
	mov qword ptr [rbp - 120], rdx
	test rcx, rcx
	je .Lc66f4
	vmovss xmm0, dword ptr [rcx]
	jmp .Lc66f8
.Lc66c5:
	cmp rdx, 3
	ja .Lc66dc
	mov qword ptr [rbp - 112], r13
	mov qword ptr [rbp - 104], 0
	jmp .Lc65fa
.Lc66dc:
	lea rdx, [rcx + 7]
	add rax, -7
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rax
	mov eax, dword ptr [rcx + 3]
	jmp .Lc65fc
.Lc66f4:
	vxorps xmm0, xmm0, xmm0
.Lc66f8:
	vmovss dword ptr [r15 - 28], xmm0
	cmp rdx, 3
	ja .Lc671a
	mov qword ptr [rbp - 112], r13
	mov qword ptr [rbp - 104], 0
	mov eax, 4294967295
	jmp .Lc663d
.Lc671a:
	lea rdx, [rcx + 8]
	lea rsi, [rax - 8]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	vmovss xmm0, dword ptr [rcx + 4]
	vmovss dword ptr [r15 - 24], xmm0
	cmp rsi, 3
	ja .Lc6751
	mov qword ptr [rbp - 112], r13
	mov qword ptr [rbp - 104], 0
	mov eax, 4294967295
	jmp .Lc6645
.Lc6751:
	lea rdx, [rcx + 12]
	lea rsi, [rax - 12]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	vmovss xmm0, dword ptr [rcx + 8]
	vmovss dword ptr [r15 - 20], xmm0
	cmp rsi, 3
	ja .Lc6788
	mov eax, 4294967295
	mov qword ptr [rbp - 112], r13
	mov qword ptr [rbp - 104], 0
	jmp .Lc664d
.Lc6788:
	lea rdx, [rcx + 16]
	lea rsi, [rax - 16]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	lea rdx, [r15 - 12]
	vmovss xmm0, dword ptr [rcx + 12]
	vmovss dword ptr [r15 - 16], xmm0
	cmp rsi, 3
	ja .Lc67b9
	mov qword ptr [rbp - 112], r13
	mov dword ptr [rdx], 0
	jmp .Lc67dc
.Lc67b9:
	lea rsi, [rcx + 20]
	lea rdi, [rax - 20]
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 120], rdi
	vmovss xmm0, dword ptr [rcx + 16]
	vmovss dword ptr [rdx], xmm0
	cmp rdi, 3
	ja .Lc67ee
	mov qword ptr [rbp - 112], r13
.Lc67dc:
	mov qword ptr [rbp - 104], 0
	mov eax, 4294967295
	jmp .Lc6675
.Lc67ee:
	lea rdx, [rcx + 24]
	lea rsi, [rax - 24]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	vmovss xmm0, dword ptr [rcx + 20]
	vmovss dword ptr [r15 - 8], xmm0
	cmp rsi, 3
	ja .Lc6825
	mov eax, 4294967295
	mov qword ptr [rbp - 112], r13
	mov qword ptr [rbp - 104], 0
	jmp .Lc667d
.Lc6825:
	mov rsi, rax
	lea rdx, [rcx + 28]
	add rsi, -28
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	vmovss xmm0, dword ptr [rcx + 24]
	vmovss dword ptr [r15 - 4], xmm0
	je .Lc6860
	lea rdx, [rcx + 29]
	add rax, -29
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rax
	xor eax, eax
	movzx ecx, byte ptr [rcx + 28]
	jmp .Lc6687
.Lc6860:
	mov qword ptr [rbp - 112], r13
	mov qword ptr [rbp - 104], 0
	mov eax, 4294967295
	jmp .Lc6685
.Lc6876:
	add rax, -16
	mov qword ptr [rbp - 120], rax
	mov eax, dword ptr [rcx + 12]
	shl rax, 32
	or rax, rdx
	mov qword ptr [rip + online_protocol_data_4f4efb8], rax
	jmp .Lc4b5d
.Lc6894:
	lea rdx, [rcx + 38]
	lea rsi, [rax - 38]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	movzx ecx, word ptr [rcx + 36]
	mov word ptr [rip + online_protocol_short_4f4efee], cx
	cmp rsi, 31
	jbe .Lc4257
	add rax, -70
	mov qword ptr [rbp - 120], rax
	vmovups ymm0, ymmword ptr [rdx]
	vmovups ymmword ptr [rip + online_protocol_block_4f4eff0], ymm0
	jmp .Lc4b5d
.Lc68d2:
	mov dword ptr [rbp - 1312], 4294967291
	jmp .Lc435c
	movzx ecx, word ptr [rip + online_protocol_short_4f4efc0]
	movzx eax, byte ptr [rip + realtime_peer_record_v1003]
	mov rsi, qword ptr [rip + online_protocol_data_4f4efb8]
	lea rdx, [rip + online_protocol_data_4f4efc2]
	mov dword ptr [rbp - 272], 7
	mov byte ptr [rbp - 268], al
	mov qword ptr [rbp - 256], rsi
	mov qword ptr [rbp - 208], rdx
	mov word ptr [rbp - 200], cx
	jmp .Lc6b6c
	mov dword ptr [rip + realtime_leave_state_v1003], 3
	vmovdqu ymmword ptr [rbp - 128], ymm0
	vmovdqu ymmword ptr [rbp - 80], ymm0
	vmovdqu ymmword ptr [rbp - 96], ymm0
	mov dword ptr [rbp - 128], 6
	mov rax, qword ptr [rip + realtime_receive_reply_v1003]
	test rax, rax
	je .Lc2e7d
	mov rdi, qword ptr [rip + realtime_send_context_v1003]
	lea rsi, [rbp - 128]
	jmp .Lc4cd6
	mov rax, qword ptr [rip + realtime_peer_record_v1003]
	movzx edx, byte ptr [rip + online_protocol_data_4f4efb8]
	lea rcx, [rip + online_protocol_data_4f4efbc]
	mov dword ptr [rbp - 272], 8
	mov qword ptr [rbp - 256], rax
	mov byte ptr [rbp - 267], dl
	mov qword ptr [rbp - 216], rcx
	jmp .Lc6b6c
	movzx eax, byte ptr [rip + realtime_peer_record_v1003]
	mov dword ptr [rbp - 272], 7
	test al, al
	je .Lc2e7d
	mov rcx, qword ptr [rip + realtime_receive_reply_v1003]
	lea r14, [rip + online_protocol_short_4f4efc0]
	xor r12d, r12d
	lea rbx, [rbp - 272]
	jmp .Lc6a02
.Lc69d2:
	mov rdi, qword ptr [rip + realtime_send_context_v1003]
	mov rsi, rbx
	vzeroupper
	call rcx
	mov rcx, qword ptr [rip + realtime_receive_reply_v1003]
	movzx eax, byte ptr [rip + realtime_peer_record_v1003]
.Lc69ef:
	inc r12
	movzx edx, al
	add r14, 16
	cmp r12, rdx
	jae .Lc2e7d
.Lc6a02:
	movzx edx, byte ptr [r14 - 8]
	movzx esi, word ptr [r14 - 4]
	mov rdi, qword ptr [r14]
	mov byte ptr [rbp - 268], dl
	movzx edx, word ptr [r14 - 6]
	mov qword ptr [rbp - 256], rdi
	lea rdx, [rdx + r15 + 364136]
	mov qword ptr [rbp - 208], rdx
	mov word ptr [rbp - 200], si
	test rcx, rcx
	jne .Lc69d2
	xor ecx, ecx
	jmp .Lc69ef
	mov rax, qword ptr [rip + realtime_peer_record_v1003]
	movzx edi, byte ptr [rip + online_protocol_data_4f4efb8]
	xor ecx, ecx
	test dil, dil
	je .Lc6b33
	lea rdx, [rip + online_protocol_short_4f4efc0]
	xor esi, esi
	jmp .Lc6a7d
.Lc6a64:
	inc ecx
.Lc6a66:
	inc rsi
	movzx r8d, dil
	add rdx, 160
	cmp rsi, r8
	jae .Lc6b33
.Lc6a7d:
	movzx r8d, byte ptr [rdx]
	mov r9, qword ptr [r15 + 8*r8 + 416]
	cmp r9, -1
	sete r10b
	cmp rax, r9
	seta r9b
	or r9b, r10b
	cmp r9b, 1
	jne .Lc6a66
	mov qword ptr [r15 + 8*r8 + 416], rax
	mov r8d, ecx
	cmp rsi, r8
	je .Lc6a64
	vmovups ymm0, ymmword ptr [rdx + 128]
	movsxd rdi, ecx
	lea rdi, [rdi + 4*rdi]
	shl rdi, 5
	vmovups ymmword ptr [rdi + r15 + 364016], ymm0
	vmovdqu ymm0, ymmword ptr [rdx]
	vmovdqu ymm1, ymmword ptr [rdx + 32]
	vmovups ymm2, ymmword ptr [rdx + 64]
	vmovups ymm3, ymmword ptr [rdx + 96]
	vmovups ymmword ptr [rdi + r15 + 363984], ymm3
	vmovups ymmword ptr [rdi + r15 + 363952], ymm2
	vmovdqu ymmword ptr [rdi + r15 + 363920], ymm1
	vmovdqu ymmword ptr [rdi + r15 + 363888], ymm0
	movzx edi, byte ptr [rip + online_protocol_data_4f4efb8]
	jmp .Lc6a64
	mov rdi, qword ptr [rip + realtime_peer_record_v1003]
	mov rsi, qword ptr [rip + online_protocol_data_4f4efb8]
	mov rdx, rbx
	vzeroupper
	call record_clock_sample_cd530
	jmp .Lc2e7d
.Lc6b33:
	mov esi, dword ptr [rbp - 144]
	test ecx, ecx
	setne dl
	or sil, dl
	je .Lc2e7d
	mov dword ptr [rbp - 272], 3
	mov qword ptr [rbp - 256], rax
	mov byte ptr [rbp - 267], cl
	lea rcx, [rip + online_protocol_short_4f4efc0]
	mov qword ptr [rbp - 240], rcx
.Lc6b6c:
	mov rax, qword ptr [rip + realtime_receive_reply_v1003]
	test rax, rax
	je .Lc2e7d
	mov rdi, qword ptr [rip + realtime_send_context_v1003]
	lea rsi, [rbp - 272]
	jmp .Lc4cd6
.Lc6b8f:
	sub rax, rdx
	jb .Lc4257
	lea rdi, [rip + online_protocol_data_4f4efc2]
	mov qword ptr [rbp - 120], rax
	call qword ptr [rip + memcpy_ptr]
	jmp .Lc4b5d
.Lc6bae:
	mov ecx, dword ptr [rip + realtime_acknowledge_bits_v1003]
	dec al
	movzx edx, al
	bt ecx, edx
	jae .Lc6bca
.Lc6bbe:
	inc qword ptr [rip + online_protocol_long_4f4a0b8]
	jmp .Lc2e7d
.Lc6bca:
	mov edx, 1
	mov dword ptr [rbp - 144], 0
	shlx eax, edx, eax
	or ecx, eax
	mov dword ptr [rip + realtime_acknowledge_bits_v1003], ecx
	inc dword ptr [rip + online_protocol_data_4ef6c40]
	jmp .Lc573a
.Lc6bf1:
	mov eax, 4294967290
	lea rcx, [rip + aBlobSize]
	mov word ptr [r14 + 12], 0
	mov qword ptr [rbp - 1312], rax
	mov qword ptr [rbp - 1304], rcx
	jmp .Lc436d
.Lc6c17:
	mov eax, 4294967295
	jmp .Lc4349
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size handle_realtime_packet_c2dd0, . - handle_realtime_packet_c2dd0
.endif

// Takes per player values from a server table into the roster.
.ifndef FROM_C_update_player_pings_c6c30
	.section .text.update_player_pings_c6c30,"ax",@progbits
	.globl update_player_pings_c6c30
	.type update_player_pings_c6c30,@function
update_player_pings_c6c30:
	cmp dword ptr [rip + online_session_status_v1003], 2
	jne .Lc6d12
	mov eax, dword ptr [rip + online_packet_header_v1003]
	cmp eax, dword ptr [rip + own_session_member_id_v1003]
	jne .Lc6d12
	movzx eax, byte ptr [rip + roster_packet_sequence_v1003]
	lea eax, [rax + 4*rax]
	lea eax, [4*rax + 8]
	cmp eax, edi
	jne .Lc6d12
	cmp edi, 9
	jb .Lc6d12
	mov eax, edi
	lea rcx, [rip + online_receive_buffer_v1003]
	lea rsi, [rip + data_4ef5c80]
	lea rdi, [rip + session_member_slots_v1003]
	mov r8d, 65535
	lea rax, [rax + rcx + 8]
	mov ecx, dword ptr [rip + session_member_count_v1003]
	mov rdx, rcx
	shl rdx, 5
	jmp .Lc6cd5
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc6cb0:
	movzx r9d, byte ptr [rsi + 3]
	mov r11d, r9d
	shl r9d, 2
	cmp r11w, 255
	cmove r9d, r8d
	mov word ptr [r10 + rdi + 2], r9w
.Lc6ccc:
	add rsi, 20
	cmp rsi, rax
	jae .Lc6d12
.Lc6cd5:
	movzx r9d, word ptr [rsi]
	test ecx, ecx
	setg r10b
	test r9w, r9w
	setne r11b
	and r11b, r10b
	cmp r11b, 1
	jne .Lc6ccc
	xor r10d, r10d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc6d00:
	cmp word ptr [r10 + rdi], r9w
	je .Lc6cb0
	add r10, 32
	cmp rdx, r10
	jne .Lc6d00
	jmp .Lc6ccc
.Lc6d12:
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
	.size update_player_pings_c6c30, . - update_player_pings_c6c30
.endif

// Handles server chat, notices, errors and login messages.
.ifndef FROM_C_handle_server_message_c6d20
	.section .text.handle_server_message_c6d20,"ax",@progbits
	.globl handle_server_message_c6d20
	.type handle_server_message_c6d20,@function
handle_server_message_c6d20:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	cmp edi, 41
	jne .Lc6e22
	cmp dword ptr [rip + online_session_status_v1003], 2
	jne .Lc7b22
	mov eax, dword ptr [rip + online_packet_header_v1003]
	cmp eax, dword ptr [rip + data_4497838]
	movzx ebx, byte ptr [rip + roster_packet_sequence_v1003]
	setne al
	cmp bl, 33
	setae cl
	or cl, al
	jne .Lc7b22
	lea eax, [rbx + 4*rbx]
	lea eax, [4*rax + 8]
	cmp eax, esi
	jne .Lc7b22
	lea rdi, [rip + online_state_lock_v1003]
	mov r14, rdx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov r15d, dword ptr [rip + data_4497838]
	cmp dword ptr [rip + received_roster_version_v1003], r15d
	je .Lc6dc6
	lea rdi, [rip + online_player_data_v1003]
	mov edx, 526336
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov dword ptr [rip + received_roster_version_v1003], r15d
	mov qword ptr [rip + avatar_download_hold_v1003], 0
.Lc6dc6:
	mov rax, r14
	sub rax, qword ptr [rip + last_server_message_at_v1003]
	mov ecx, 2500
	lea r15, [rip + online_state_lock_v1003]
	cmp rax, 2500
	cmovb rcx, rax
	add rcx, qword ptr [rip + server_message_stamp_v1003]
	mov qword ptr [rip + server_message_stamp_v1003], rcx
	mov qword ptr [rip + last_server_message_at_v1003], r14
	mov qword ptr [rbp - 48], rcx
	test ebx, ebx
	je .Lc744e
	mov eax, ebx
	mov r14, rcx
	lea rsi, [rip + online_receive_buffer_v1003]
	xor r13d, r13d
	mov qword ptr [rbp - 248], rax
	jmp .Lc7102
.Lc6e22:
	mov eax, edi
	and eax, 254
	cmp eax, 38
	jne .Lc6e78
	cmp edi, 39
	jne .Lc6fee
	vmovaps xmm0, xmmword ptr [rip + online_protocol_block_b4bd00]
	movzx r14d, word ptr [rip + roster_packet_sequence_v1003]
	mov qword ptr [rbp - 224], 1852795252
	vmovaps xmmword ptr [rbp - 240], xmm0
	test r14w, r14w
	je .Lc74bc
	xor ebx, ebx
	cmp dword ptr [rip + online_session_status_v1003], 2
	je .Lc74e4
	jmp .Lc7b22
.Lc6e78:
	cmp edi, 31
	jne .Lc6e9a
	cmp dword ptr [rip + pending_social_request_v1003], 0
	je .Lc6e9a
	movzx eax, word ptr [rip + online_packet_header_v1003]
	cmp ax, word ptr [rip + social_request_token_v1003]
	je .Lc6ffb
.Lc6e9a:
	cmp dword ptr [rip + account_request_length_v1003], 0
	je .Lc7b22
	movzx eax, word ptr [rip + online_packet_header_v1003]
	cmp ax, word ptr [rip + online_protocol_short_4ef4bd8]
	jne .Lc7b22
	cmp edi, 31
	jne .Lc76e2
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
	lea rax, [rip + aTooManyRequest]
	lea rbx, [rip + aVi2getherError]
	lea rdi, [rip + online_status_text_v1003]
	lea rdx, [rip + aS]
	mov esi, 96
	cmp byte ptr [rip + data_4ef5c7a], 16
	cmove rbx, rax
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
.Lc6fc9:
	cmp dword ptr [rip + login_state_v1003], 4
	je .Lc7b22
	xor edi, edi
.Lc6fd8:
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp build_login_qr_code_cd780
.Lc6fee:
	cmp dword ptr [rip + pending_social_request_v1003], 0
	je .Lc7b22
.Lc6ffb:
	movzx eax, word ptr [rip + online_packet_header_v1003]
	cmp ax, word ptr [rip + social_request_token_v1003]
	jne .Lc7b22
	movzx eax, byte ptr [rip + data_4ef5c7a]
	cmp edi, 38
	mov dword ptr [rip + pending_social_request_v1003], 0
	sete cl
	test al, al
	sete dl
	test cl, dl
	jne .Lc7b22
	cmp al, 5
	lea rcx, [rip + aJoinASessionFi]
	lea rdx, [rip + aMessageNotSent]
	lea rdi, [rip + aTooManyMessage]
	cmove rdx, rcx
	cmp al, 16
	cmovne rdi, rdx
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp show_online_notice_ce190
.Lc706a:
	mov r14, qword ptr [r15 + 56]
.Lc706e:
	mov edx, 16448
	mov rdi, r15
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov word ptr [r15], bx
	mov qword ptr [r15 + 56], r14
	mov r14, qword ptr [rbp - 48]
.Lc708a:
	mov rcx, qword ptr [rbp - 203]
	mov rdx, qword ptr [rbp - 256]
	mov rax, qword ptr [rbp - 208]
	mov qword ptr [r15 + 25], rcx
	mov qword ptr [r15 + 20], rax
	movzx eax, byte ptr [rdx + r12 + 18]
	mov ecx, 0
	movzx esi, byte ptr [rdx + r12 + 20]
	mov byte ptr [r15 + 5], 1
	cmp al, 7
	cmovae eax, ecx
	movzx ecx, byte ptr [rdx + r12 + 21]
	movzx edx, byte ptr [rdx + r12 + 22]
	shl esi, 16
	mov byte ptr [r15 + 2], al
	shl ecx, 8
	or ecx, esi
	or edx, ecx
	mov dword ptr [r15 + 8], edx
	mov qword ptr [r15 + 48], r14
	lea r15, [rip + online_state_lock_v1003]
.Lc70eb:
	inc r13
	lea rsi, [rip + online_receive_buffer_v1003]
	cmp r13, qword ptr [rbp - 248]
	je .Lc744e
.Lc7102:
	lea rax, [4*r13]
	mov qword ptr [rbp - 203], 0
	mov qword ptr [rbp - 208], 0
	lea rdi, [rax + 4*rax]
	movzx eax, byte ptr [rsi + rdi + 24]
	movzx ebx, word ptr [rsi + rdi + 16]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setb cl
	cmp dl, 26
	setb dl
	or dl, cl
	je .Lc72e0
	mov byte ptr [rbp - 208], al
	movzx eax, byte ptr [rdi + rsi + 25]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setae cl
	cmp dl, 26
	setae dl
	test cl, dl
	jne .Lc72e0
	mov byte ptr [rbp - 207], al
	movzx eax, byte ptr [rdi + rsi + 26]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setae cl
	cmp dl, 26
	setae dl
	test cl, dl
	jne .Lc72e0
	mov byte ptr [rbp - 206], al
	movzx eax, byte ptr [rdi + rsi + 27]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setae cl
	cmp dl, 26
	setae dl
	test cl, dl
	jne .Lc72e0
	mov byte ptr [rbp - 205], al
	movzx eax, byte ptr [rdi + rsi + 28]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setae cl
	cmp dl, 26
	setae dl
	test cl, dl
	jne .Lc72e0
	mov byte ptr [rbp - 204], al
	movzx eax, byte ptr [rdi + rsi + 29]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setae cl
	cmp dl, 26
	setae dl
	test cl, dl
	jne .Lc72e0
	mov byte ptr [rbp - 203], al
	movzx eax, byte ptr [rdi + rsi + 30]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setae cl
	cmp dl, 26
	setae dl
	test cl, dl
	jne .Lc72e0
	mov byte ptr [rbp - 202], al
	movzx eax, byte ptr [rdi + rsi + 31]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setae cl
	cmp dl, 26
	setae dl
	test cl, dl
	jne .Lc72e0
	mov byte ptr [rbp - 201], al
	movzx eax, byte ptr [rdi + rsi + 32]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setae cl
	cmp dl, 26
	setae dl
	test cl, dl
	jne .Lc72e0
	mov byte ptr [rbp - 200], al
	movzx eax, byte ptr [rdi + rsi + 33]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setae cl
	cmp dl, 26
	setae dl
	test cl, dl
	jne .Lc72e0
	mov byte ptr [rbp - 199], al
	movzx eax, byte ptr [rdi + rsi + 34]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setae cl
	cmp dl, 26
	setae dl
	test cl, dl
	jne .Lc72e0
	mov byte ptr [rbp - 198], al
	movzx eax, byte ptr [rdi + rsi + 35]
	lea ecx, [rax - 48]
	lea edx, [rax - 65]
	cmp cl, 10
	setae cl
	cmp dl, 26
	setae dl
	test cl, dl
	jne .Lc72e0
	mov byte ptr [rbp - 197], al
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc72e0:
	mov qword ptr [rbp - 256], rdi
	lea rdi, [rbp - 208]
	call qword ptr [rip + strlen_ptr]
	cmp rax, 12
	je .Lc7301
	mov byte ptr [rbp - 208], 0
.Lc7301:
	mov eax, 4294967295
	lea rcx, [rip + online_player_data_v1003]
	xor r12d, r12d
	jmp .Lc7333
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc7320:
	mov eax, r12d
.Lc7323:
	inc r12
	add rcx, 16448
	cmp r12, 32
	je .Lc73a0
.Lc7333:
	movzx edx, word ptr [rcx]
	cmp dx, bx
	je .Lc7380
	test dx, dx
	je .Lc7360
	test eax, eax
	jns .Lc7323
	mov rdx, r14
	sub rdx, qword ptr [rcx + 48]
	cmp rdx, 3001
	jae .Lc7320
	jmp .Lc7323
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc7360:
	test eax, eax
	js .Lc7320
	mov edx, eax
	imul rdx, rdx, 16448
	cmp word ptr [rdx + r15 + 96], 0
	jne .Lc7320
	jmp .Lc7323
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc7380:
	test bx, bx
	je .Lc70eb
	cmp r12, 32
	je .Lc73a9
	jmp .Lc7402
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc73a0:
	test bx, bx
	je .Lc70eb
.Lc73a9:
	test eax, eax
	js .Lc70eb
	mov r12d, eax
	mov rcx, r15
	imul rax, r12, 16448
	lea r15, [rax + r15 + 96]
	cmp word ptr [rax + rcx + 96], bx
	jne .Lc73d0
	mov r14, qword ptr [r15 + 56]
	jmp .Lc73d3
.Lc73d0:
	xor r14d, r14d
.Lc73d3:
	mov edx, 16448
	mov rdi, r15
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov word ptr [r15], bx
	mov dword ptr [r15 + 8], 16777215
	mov qword ptr [r15 + 56], r14
	mov r14, qword ptr [rbp - 48]
	mov qword ptr [r15 + 48], r14
	lea r15, [rip + online_state_lock_v1003]
.Lc7402:
	imul rax, r12, 16448
	mov rcx, r15
	lea r12, [rip + online_receive_buffer_v1003]
	cmp byte ptr [rax + rcx + 101], 0
	lea r15, [rax + r15 + 96]
	je .Lc708a
	lea rdi, [r15 + 20]
	lea rsi, [rbp - 208]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lc708a
	cmp word ptr [r15], bx
	je .Lc706a
	xor r14d, r14d
	jmp .Lc706e
.Lc744e:
	mov r14, qword ptr [rip + memset_ptr]
	xor ebx, ebx
	jmp .Lc7470
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lc7460:
	add rbx, 16448
	cmp rbx, 526336
	je .Lc749e
.Lc7470:
	cmp word ptr [rbx + r15 + 96], 0
	je .Lc7460
	mov rax, qword ptr [rbp - 48]
	sub rax, qword ptr [rbx + r15 + 144]
	cmp rax, 7001
	jb .Lc7460
	lea rdi, [rbx + r15 + 96]
	mov edx, 16448
	xor esi, esi
	call r14
	jmp .Lc7460
.Lc749e:
	lea rdi, [rip + online_state_lock_v1003]
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp qword ptr [rip + pthread_mutex_unlock_ptr]
.Lc74bc:
	mov eax, 1987208531
	mov ecx, 7497078
	xor eax, dword ptr [rip + data_4ef5c84]
	xor ecx, dword ptr [rip + roster_packet_counts_v1003]
	or ecx, eax
	sete bl
	cmp dword ptr [rip + online_session_status_v1003], 2
	jne .Lc7b22
.Lc74e4:
	mov eax, dword ptr [rip + online_packet_header_v1003]
	cmp eax, dword ptr [rip + data_4497838]
	jne .Lc7b22
	test r14w, r14w
	je .Lc751c
	lea rsi, [rip + data_4ef5c84]
	lea rdi, [rbp - 240]
	mov edx, 24
	call sanitize_player_name_c1a70
	test eax, eax
	je .Lc7b22
.Lc751c:
	lea rsi, [rip + online_protocol_data_4ef5c9c]
	lea rdi, [rbp - 208]
	mov edx, 159
	call sanitize_chat_name_cdd90
	test eax, eax
	je .Lc7b22
	test bl, bl
	je .Lc78f8
	mov r14d, dword ptr [rip + chat_message_count_v1003]
	lea rdi, [rbp - 208]
	lea eax, [r14 + 1]
	mov dword ptr [rip + chat_message_count_v1003], eax
	mov eax, 3435973837
	imul rax, r14
	shr rax, 35
	add eax, eax
	lea eax, [rax + 4*rax]
	sub r14d, eax
	call qword ptr [rip + strlen_ptr]
	mov rbx, rax
	mov eax, dword ptr [rip + realtime_event_stage_v1003]
	cmp eax, 8
	jne .Lc75a3
	lea rdi, [rip + online_protocol_data_4f88992]
	lea rsi, [rip + online_protocol_data_4f88a5b]
	mov edx, 1407
	call qword ptr [rip + memmove_ptr]
	mov eax, 7
.Lc75a3:
	lea ecx, [rax + 1]
	cdqe
	lea rdx, [rip + aS_1]
	lea r8, [rbp - 208]
	mov esi, 201
	imul rax, rax, 201
	mov dword ptr [rip + realtime_event_stage_v1003], ecx
	lea rcx, [rip + clock_sample_table_v1003]
	lea rdi, [rax + rcx + 599874]
	mov ecx, ebx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	vmovups ymm1, ymmword ptr [rbp - 176]
	mov eax, r14d
	lea rcx, [rip + server_member_list_v1003]
	vmovups ymm0, ymmword ptr [rbp - 208]
	vmovups ymm2, ymmword ptr [rbp - 144]
	vmovups ymm3, ymmword ptr [rbp - 112]
	imul rax, rax, 185
	mov dword ptr [rax + rcx + 212], 1987208531
	mov dword ptr [rax + rcx + 215], 7497078
	vmovups ymmword ptr [rax + rcx + 268], ymm1
	vmovups ymm1, ymmword ptr [rbp - 80]
	vmovups ymmword ptr [rax + rcx + 236], ymm0
	vmovups ymmword ptr [rax + rcx + 300], ymm2
	vmovups ymmword ptr [rax + rcx + 332], ymm3
	vmovups ymmword ptr [rax + rcx + 364], ymm1
	mov byte ptr [rax + rcx + 396], 0
	mov eax, dword ptr [rip + notice_queue_read_count_v1003]
	mov ecx, dword ptr [rip + notice_queue_write_count_v1003]
	mov edx, eax
	sub edx, ecx
	cmp edx, 6
	jb .Lc767c
	inc ecx
	mov dword ptr [rip + notice_queue_write_count_v1003], ecx
.Lc767c:
	mov ecx, eax
	mov edx, 2863311531
	mov edi, eax
	inc eax
	mov esi, 256
	imul rdx, rcx
	shr rdx, 34
	add edx, edx
	lea ecx, [rdx + 2*rdx]
	lea rdx, [rip + aColorGreyServe]
	sub edi, ecx
	lea rcx, [rip + online_notice_queue_v1003]
	mov byte ptr [rdi + rcx + 1536], 1
	shl edi, 8
	mov dword ptr [rip + notice_queue_read_count_v1003], eax
	xor eax, eax
	add rdi, rcx
	lea rcx, [rbp - 208]
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rip + aVi2getherServe_1]
	xor eax, eax
	call log_printf_7eef0
	jmp .Lc7b22
.Lc76e2:
	movzx eax, byte ptr [rip + account_request_type_v1003]
	cmp edi, 35
	sete cl
	cmp al, 32
	setne sil
	xor sil, cl
	je .Lc7b22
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
	movzx ecx, byte ptr [rip + data_4ef5c7a]
	cmp edi, 35
	jne .Lc7a75
	test ecx, ecx
	jne .Lc7aa7
	cmp byte ptr [rip + data_4ef5c80], 0
	je .Lc7aa7
	cmp byte ptr [rip + online_protocol_data_4ef5c8b], 0
	jne .Lc7aa7
	cmp dword ptr [rip + server_packet_login_data_v1003], 1886680168
	jne .Lc7aa7
	cmp byte ptr [rip + online_protocol_byte_4ef5ccb], 0
	jne .Lc7aa7
	mov ecx, 8
	lea rax, [rip + online_receive_buffer_v1003]
.Lc77ef:
	movzx esi, byte ptr [rcx + rax + 8]
	test sil, sil
	je .Lc782c
	lea edi, [rsi - 48]
	cmp dil, 10
	setb dil
	add sil, -65
	cmp sil, 26
	setb sil
	or sil, dil
	cmp sil, 1
	jne .Lc7823
	cmp rcx, 19
	lea rcx, [rcx + 1]
	jb .Lc77ef
.Lc7823:
	test sil, sil
	je .Lc7aa7
.Lc782c:
	mov ecx, 20
.Lc7831:
	movzx esi, byte ptr [rcx + rax + 8]
	test sil, sil
	je .Lc7859
	add sil, -33
	cmp sil, 93
	ja .Lc784f
	cmp rcx, 83
	lea rcx, [rcx + 1]
	jb .Lc7831
.Lc784f:
	cmp sil, 94
	jae .Lc7aa7
.Lc7859:
	vmovups ymm0, ymmword ptr [rip + server_packet_login_data_v1003]
	mov eax, dword ptr [rip + server_packet_body_v1003]
	mov rcx, qword ptr [rip + data_4ef5c80]
	mov edi, 2
	mov byte ptr [rip + online_status_text_v1003], 0
	mov dword ptr [rip + int_4ef4b90], eax
	movzx eax, word ptr [rip + roster_packet_sequence_v1003]
	mov qword ptr [rip + login_link_code_v1003], rcx
	vmovups ymmword ptr [rip + login_qr_data_a_v1003], ymm0
	vmovups ymm0, ymmword ptr [rip + server_packet_name_data_v1003]
	imul rcx, rax, 1000
	test rax, rax
	mov eax, 300000
	cmovne rax, rcx
	add rax, rdx
	add rdx, 2000
	vmovups ymmword ptr [rip + login_qr_data_b_v1003], ymm0
	mov qword ptr [rip + login_code_expires_at_v1003], rax
	mov qword ptr [rip + account_poll_at_v1003], rdx
	vzeroupper
	call build_login_qr_code_cd780
	lea rdi, [rip + aVi2getherLogin]
	xor eax, eax
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp log_printf_7eef0
.Lc78f8:
	mov eax, dword ptr [rip + chat_message_count_v1003]
	mov ecx, 3435973837
	vmovaps xmm0, xmmword ptr [rbp - 240]
	lea r8, [rip + server_member_list_v1003]
	vmovups ymm1, ymmword ptr [rbp - 176]
	vmovups ymm2, ymmword ptr [rbp - 144]
	vmovups ymm3, ymmword ptr [rbp - 112]
	vmovups ymm4, ymmword ptr [rbp - 80]
	movzx edi, byte ptr [rip + online_protocol_data_4ef5c81]
	imul rcx, rax
	lea edx, [rax + 1]
	mov dword ptr [rip + chat_message_count_v1003], edx
	mov rdx, qword ptr [rbp - 224]
	shr rcx, 35
	add ecx, ecx
	lea ecx, [rcx + 4*rcx]
	sub eax, ecx
	movzx ecx, byte ptr [rip + data_4ef5c80]
	imul rsi, rax, 185
	test r14w, r14w
	movzx eax, byte ptr [rip + roster_packet_session_v1003]
	vmovups xmmword ptr [rsi + r8 + 212], xmm0
	vmovups ymm0, ymmword ptr [rbp - 208]
	mov qword ptr [rsi + r8 + 228], rdx
	mov edx, dword ptr [rip + notice_queue_read_count_v1003]
	vmovups ymmword ptr [rsi + r8 + 268], ymm1
	vmovups ymmword ptr [rsi + r8 + 364], ymm4
	vmovups ymmword ptr [rsi + r8 + 332], ymm3
	vmovups ymmword ptr [rsi + r8 + 300], ymm2
	vmovups ymmword ptr [rsi + r8 + 236], ymm0
	sete byte ptr [rsi + r8 + 396]
	mov esi, dword ptr [rip + notice_queue_write_count_v1003]
	mov r8d, edx
	sub r8d, esi
	cmp r8d, 6
	jb .Lc79e0
	inc esi
	mov dword ptr [rip + notice_queue_write_count_v1003], esi
.Lc79e0:
	test r14w, r14w
	mov r8d, edx
	mov r9d, 2863311531
	mov ebx, edx
	sete sil
	imul r9, r8
	inc edx
	inc sil
	shr r9, 34
	add r9d, r9d
	lea r8d, [r9 + 2*r9]
	sub ebx, r8d
	lea r8, [rip + online_notice_queue_v1003]
	mov byte ptr [rbx + r8 + 1536], sil
	shl ebx, 8
	mov dword ptr [rip + notice_queue_read_count_v1003], edx
	add rbx, r8
	test r14w, r14w
	je .Lc7aec
	shl ecx, 16
	shl edi, 8
	or edi, ecx
	or edi, eax
	vzeroupper
	call pick_game_color_name_cdfd0
	mov rcx, rax
	lea rdx, [rip + aColorSSSS]
	lea r8, [rbp - 240]
	lea r9, [rbp - 208]
	mov esi, 256
	mov rdi, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rip + byte_a816a4]
	jmp .Lc7b14
.Lc7a75:
	dec ecx
	cmp ecx, 4
	ja .Lc7cef
	lea rdx, [rip + jpt_C7A8E]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	cmp dword ptr [rip + login_state_v1003], 2
	jne .Lc7b22
	mov edi, 3
	jmp .Lc6fd8
.Lc7aa7:
	xor edi, edi
	call build_login_qr_code_cd780
	movzx eax, byte ptr [rip + data_4ef5c7a]
	lea rcx, [rip + aServerBusyTryA]
	lea rdx, [rip + aVi2getherError]
	lea rdi, [rip + aDiscordLoginIs]
	cmp al, 18
	cmove rdx, rcx
	cmp al, 20
	cmovne rdi, rdx
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_online_status_text_c0b50
.Lc7aec:
	lea rdx, [rip + aColorRedVi2get]
	lea rcx, [rbp - 208]
	mov esi, 256
	mov rdi, rbx
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rip + aModeration]
.Lc7b14:
	lea rdi, [rip + aVi2getherChatL]
.Lc7b1b:
	xor eax, eax
	call log_printf_7eef0
.Lc7b22:
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	lea rdi, [rip + aDiscordLoginFa]
	jmp .Lc7cfe
	lea rsi, [rip + online_protocol_data_4ef5c98]
	lea rdi, [rbp - 208]
	mov edx, 24
	call sanitize_player_name_c1a70
	test eax, eax
	jne .Lc7b70
	mov dword ptr [rbp - 205], 7497081
	mov dword ptr [rbp - 208], 2036427856
.Lc7b70:
	mov rax, qword ptr [rbp - 192]
	vmovaps xmm0, xmmword ptr [rbp - 208]
	vmovups xmm1, xmmword ptr [rip + server_packet_body_v1003]
	xor ecx, ecx
	mov qword ptr [rip + online_protocol_long_4ef4b28], rax
	movzx eax, word ptr [rip + online_session_id_v1003]
	vmovups xmmword ptr [rip + login_file_record_v1003], xmm0
	vmovups xmmword ptr [rip + account_identity_block_v1003], xmm1
	mov dword ptr [rip + is_logged_in_v1003], 1
	mov dword ptr [rip + data_4ef4af8], 0
	mov word ptr [rip + published_session_id_v1003], ax
	lea rax, [rip + online_receive_buffer_v1003]
.Lc7bc9:
	movzx edx, byte ptr [rcx + rax + 64]
	test dl, dl
	je .Lc7c1b
	lea esi, [rdx - 97]
	lea edi, [rdx - 48]
	cmp sil, 26
	setb sil
	cmp dil, 10
	setb dil
	or dil, sil
	mov sil, 1
	jne .Lc7c01
	cmp dl, 95
	sete dil
	cmp dl, 46
	sete sil
	or sil, dil
.Lc7c01:
	lea rdx, [rcx + 1]
	test sil, sil
	je .Lc7c13
	cmp rcx, 31
	mov rcx, rdx
	jb .Lc7bc9
.Lc7c13:
	xor ecx, ecx
	test sil, sil
	cmovne ecx, edx
.Lc7c1b:
	lea rdi, [rip + account_display_name_v1003]
	lea rdx, [rip + aS_1]
	lea r8, [rip + online_protocol_data_4ef5cb0]
	mov esi, 33
	xor eax, eax
	xor ebx, ebx
	call qword ptr [rip + snprintf_ptr]
	movzx eax, byte ptr [rip + server_packet_avatar_hash_v1003]
	test al, al
	je .Lc7d19
	lea ecx, [rax - 48]
	cmp cl, 10
	setae cl
	add al, -97
	cmp al, 6
	setae al
	test cl, al
	jne .Lc7d19
	movzx ecx, byte ptr [rip + server_packet_hash_next_v1003]
	test cl, cl
	je .Lc7d14
	lea eax, [rcx - 48]
	cmp al, 10
	jb .Lc7c94
	add cl, -95
	mov dl, -3
	cmp cl, 8
	setb al
	shr dl, cl
	and dl, al
	cmp dl, 1
	jne .Lc7d19
.Lc7c94:
	mov ebx, 2
	lea rax, [rip + online_protocol_data_4ef5cda]
.Lc7ca0:
	movzx ecx, byte ptr [rax]
	test cl, cl
	je .Lc7d19
	lea edx, [rcx - 97]
	cmp dl, 6
	setb dl
	add cl, -48
	cmp cl, 10
	setb cl
	or cl, dl
	lea rdx, [rbx + 1]
	cmp cl, 1
	jne .Lc7cd0
	inc rax
	cmp rbx, 33
	mov rbx, rdx
	jb .Lc7ca0
.Lc7cd0:
	xor ebx, ebx
	test cl, cl
	cmovne ebx, edx
	jmp .Lc7d19
	cmp al, 34
	lea rax, [rip + aLogInWithDisco_0]
	lea rdi, [rip + aTheCodeExpired]
	cmove rdi, rax
	jmp .Lc7cfe
.Lc7cef:
	cmp al, 34
	jne .Lc6fc9
	lea rdi, [rip + aLogInWithDisco_0]
.Lc7cfe:
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp reset_discord_login_c0a10
.Lc7d14:
	mov ebx, 1
.Lc7d19:
	lea rdi, [rip + account_avatar_hash_v1003]
	lea rdx, [rip + aS_1]
	lea r8, [rip + server_packet_avatar_hash_v1003]
	mov esi, 36
	mov ecx, ebx
	xor eax, eax
	xor r14d, r14d
	call qword ptr [rip + snprintf_ptr]
	cmp word ptr [rip + roster_packet_sequence_v1003], 0
	mov rax, qword ptr [rip + data_4ef5c80]
	mov qword ptr [rip + account_discord_id_v1003], rax
	je .Lc7d71
	xor edi, edi
	call qword ptr [rip + time_ptr]
	movzx ecx, word ptr [rip + roster_packet_sequence_v1003]
	imul r14, rcx, 3600
	add r14, rax
.Lc7d71:
	mov qword ptr [rip + data_4ef4b80], r14
	call request_account_avatar_cdb80
	mov edi, 1
	call save_login_file_cdd00
	mov edi, 4
	call build_login_qr_code_cd780
	cmp byte ptr [rip + data_4497836], 19
	mov byte ptr [rip + online_status_text_v1003], 0
	jne .Lc7daf
	mov byte ptr [rip + data_4497836], 0
	mov byte ptr [rip + data_4497856], 0
.Lc7daf:
	lea rdi, [rip + aVi2getherLogge]
	lea rsi, [rbp - 208]
	jmp .Lc7b1b
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size handle_server_message_c6d20, . - handle_server_message_c6d20
.endif

// Builds a realtime packet and remembers its sequence number.
.ifndef FROM_C_build_keepalive_packet_c94f0
	.section .text.build_keepalive_packet_c94f0,"ax",@progbits
	.globl build_keepalive_packet_c94f0
	.type build_keepalive_packet_c94f0,@function
build_keepalive_packet_c94f0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	movzx ebx, word ptr [rip + online_protocol_short_4ef6c2c]
	xor r14d, r14d
	mov ecx, 4294967295
	lea rdi, [rbp - 41]
	lea rdx, [rbp - 128]
	lea eax, [rbx + 1]
	mov word ptr [rip + online_protocol_short_4ef6c2c], ax
	mov eax, dword ptr [rip + realtime_acknowledged_tick_v1003]
	mov dword ptr [rip + keepalive_packet_buffer_v1003], eax
	mov word ptr [rip + online_protocol_data_4f4a17c], bx
	mov eax, dword ptr [rip + realtime_acknowledge_base_v1003]
	test eax, eax
	cmovns ecx, eax
	mov word ptr [rip + online_protocol_data_4f4a17e], cx
	mov eax, dword ptr [rip + realtime_acknowledge_bits_v1003]
	cmovs eax, r14d
	xor esi, esi
	mov dword ptr [rip + online_protocol_data_4f4a180], eax
	mov byte ptr [rip + online_protocol_data_4f4a185], 0
	call build_realtime_packet_c9790
	mov ecx, dword ptr [rbp - 124]
	mov eax, 1171
	vxorps xmm0, xmm0, xmm0
	movzx r12d, byte ptr [rip + online_protocol_data_4f4a185]
	mov qword ptr [rbp - 112], rbx
	mov qword ptr [rbp - 64], 0
	vmovups xmmword ptr [rbp - 96], xmm0
	mov word ptr [rbp - 100], bx
	movzx ebx, byte ptr [rip + reliable_queue_head_v1003]
	mov byte ptr [rbp - 98], 1
	sub eax, ecx
	mov edx, eax
	sar edx, 31
	andn eax, edx, eax
	cmp ecx, 1173
	mov ecx, 0
	mov dl, 1
	cmovge eax, r14d
	cmp dword ptr [rbp - 128], -8
	mov qword ptr [rbp - 80], rcx
	mov rcx, qword ptr [rip + reliable_queue_extra_v1003]
	mov qword ptr [rbp - 56], rcx
	mov ecx, r12d
	cmovne eax, r14d
	lea r14, [rip + clock_sample_table_v1003]
	jmp .Lc9605
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lc95e0:
	mov edx, ecx
.Lc95e2:
	cmp qword ptr [rbp - 56], 0
	mov ecx, 1
	mov qword ptr [rbp - 80], rcx
	mov ecx, edx
	mov edx, 0
	setne sil
	test byte ptr [rbp - 68], sil
	je .Lc9748
.Lc9605:
	mov dword ptr [rbp - 68], edx
	test rbx, rbx
	je .Lc95e0
	cmp cl, 7
	ja .Lc95e0
	xor r15d, r15d
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc9620:
	movzx edx, word ptr [r14 + 2*r15 + 7674]
	cmp qword ptr [rbp - 56], 0
	movzx edx, word ptr [r14 + 2*rdx + 9124]
	je .Lc9684
	movzx esi, byte ptr [r15 + r14 + 7770]
	xor edi, edi
	test sil, sil
	sete dil
	cmp dword ptr [rbp - 80], edi
	je .Lc9723
	cmp eax, edx
	jl .Lc9723
	mov rdi, qword ptr [rbp - 56]
	sub rdi, qword ptr [r14 + 8*r15 + 7800]
	cmp sil, 3
	mov esi, 100000
	mov r9d, 15000
	cmovb rsi, r9
	cmp rdi, rsi
	jb .Lc9723
.Lc9684:
	mov r13d, eax
	sub r13d, edx
	jl .Lc95e0
	movzx eax, byte ptr [r15 + r14 + 7770]
	mov rdx, qword ptr [rbp - 64]
	cmp al, 3
	movzx ecx, dl
	adc al, 0
	inc dl
	mov byte ptr [r15 + r14 + 7770], al
	mov qword ptr [rbp - 64], rdx
	mov edx, 816
	mov rax, qword ptr [rip + reliable_queue_extra_v1003]
	mov qword ptr [r14 + 8*r15 + 7800], rax
	mov qword ptr [rbp - 56], rax
	movzx eax, word ptr [r14 + 2*r15 + 7722]
	mov word ptr [rbp + 2*rcx - 96], ax
	movzx ecx, byte ptr [rip + online_protocol_data_4f4a185]
	lea r12d, [rcx + 1]
	mov word ptr [r14 + 2*rcx + 343862], ax
	imul rcx, rcx, 816
	mov byte ptr [rip + online_protocol_data_4f4a185], r12b
	movzx eax, word ptr [r14 + 2*r15 + 7674]
	lea rdi, [rcx + r14 + 343880]
	imul rax, rax, 816
	lea rsi, [rax + r14 + 9688]
	call qword ptr [rip + memcpy_ptr]
	mov eax, r13d
.Lc9723:
	inc r15
	cmp r15, rbx
	jae .Lc9740
	mov ecx, r12d
	mov edx, r12d
	cmp r12b, 8
	jb .Lc9620
	jmp .Lc95e2
.Lc9740:
	mov edx, r12d
	jmp .Lc95e2
.Lc9748:
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rbp - 97], al
	movzx eax, byte ptr [rbp - 112]
	vmovups xmm0, xmmword ptr [rbp - 100]
	mov ecx, dword ptr [rbp - 84]
	lea rax, [rax + 4*rax]
	mov dword ptr [r14 + 4*rax + 2568], ecx
	vmovups xmmword ptr [r14 + 4*rax + 2552], xmm0
	inc qword ptr [rip + online_protocol_long_4f4a0a8]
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
	.size build_keepalive_packet_c94f0, . - build_keepalive_packet_c94f0
.endif

// Serialises players, events and entities into an outgoing realtime packet.
.ifndef FROM_C_build_realtime_packet_c9790
	.section .text.build_realtime_packet_c9790,"ax",@progbits
	.globl build_realtime_packet_c9790
	.type build_realtime_packet_c9790,@function
build_realtime_packet_c9790:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rdx], xmm0
	cmp byte ptr [rip + online_protocol_data_4f4a185], 9
	jb .Lc97b8
	lea rax, [rip + aTooManyReliabl]
	mov dword ptr [rdx], 4294967290
	mov qword ptr [rdx + 8], rax
	mov eax, 4294967290
	ret
.Lc97b8:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov qword ptr [rbp - 64], rdi
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [rbp - 120], rdx
	cmp rsi, 4
	jb .Lc97eb
	mov dword ptr [rdi], 810964562
	cmp rsi, 5
	ja .Lc9a56
.Lc97eb:
	mov qword ptr [rbp - 48], 6
.Lc97f3:
	mov qword ptr [rbp - 48], 12
.Lc97fb:
	movzx ecx, byte ptr [rip + online_protocol_data_4f4a185]
	mov rax, rsi
	mov qword ptr [rbp - 96], rdi
	mov qword ptr [rbp - 48], 20
	mov qword ptr [rbp - 72], rsi
	test cl, cl
	je .Lc9900
	mov rax, qword ptr [rbp - 72]
	cmp rax, 20
	ja .Lc9831
	mov qword ptr [rbp - 48], 21
	jmp .Lc984d
.Lc9831:
	mov rdx, qword ptr [rbp - 96]
	mov byte ptr [rdx + 20], cl
	mov qword ptr [rbp - 48], 21
	cmp byte ptr [rip + online_protocol_data_4f4a185], 0
	je .Lc9900
.Lc984d:
	mov rax, qword ptr [rbp - 72]
	xor ebx, ebx
	lea r13, [rip + clock_sample_table_v1003]
	xor r14d, r14d
	jmp .Lc987a
	nop
.Lc9860:
	movzx ecx, byte ptr [rip + online_protocol_data_4f4a185]
	inc r14
	add rbx, 816
	cmp r14, rcx
	jae .Lc9900
.Lc987a:
	mov rcx, qword ptr [rbp - 48]
	lea r15, [rcx + 2]
	cmp r15, rax
	ja .Lc98a4
	movzx eax, word ptr [r13 + 2*r14 + 343862]
	mov rdx, qword ptr [rbp - 64]
	mov word ptr [rdx + rcx], ax
	mov r15, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add r15, 2
.Lc98a4:
	lea r12, [r15 + 2]
	mov qword ptr [rbp - 48], r15
	mov rcx, r12
	cmp r12, rax
	ja .Lc98c7
	mov rax, qword ptr [rbp - 64]
	mov word ptr [rax + r15], 0
	mov rcx, qword ptr [rbp - 48]
	add rcx, 2
.Lc98c7:
	lea rsi, [rbx + r13 + 343880]
	lea rdi, [rbp - 64]
	mov qword ptr [rbp - 48], rcx
	call encode_realtime_event_cacd0
	mov rax, qword ptr [rbp - 56]
	cmp r12, rax
	ja .Lc9860
	mov ecx, dword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 96]
	sub ecx, r15d
	add ecx, -2
	mov word ptr [rdx + r15], cx
	jmp .Lc9860
.Lc9900:
	movzx ecx, byte ptr [rip + data_4f4a184]
	dec ecx
	cmp ecx, 14
	ja .Lca8ca
	lea rdx, [rip + jpt_C9920]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	movzx ecx, byte ptr [rip + realtime_join_name_v1003]
	mov r15d, 24
	cmp rcx, 24
	cmovb r15, rcx
	jbe .Lc9955
	lea rdx, [rip + clock_sample_table_v1003]
.Lc9940:
	cmp byte ptr [r15 + rdx + 350409], -65
	jg .Lc9955
	dec r15
	je .Lc9955
	cmp r15, rcx
	jb .Lc9940
.Lc9955:
	mov rcx, qword ptr [rbp - 48]
	lea rdi, [rcx + 1]
	cmp rdi, rax
	ja .Lc9975
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rax + rcx], r15b
	mov rdi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	inc rdi
.Lc9975:
	lea rcx, [rdi + r15]
	mov qword ptr [rbp - 48], rdi
	cmp rcx, rax
	ja .Lc99a1
	add rdi, qword ptr [rbp - 64]
	lea rsi, [rip + online_protocol_data_4f4bb19]
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	add r15, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	mov rcx, r15
.Lc99a1:
	lea rdx, [rcx + 32]
	cmp rdx, rax
	ja .Lc99bb
	vmovups ymm0, ymmword ptr [rip + online_protocol_data_4f4bb32]
	mov rsi, qword ptr [rbp - 64]
	vmovups ymmword ptr [rsi + rcx], ymm0
.Lc99bb:
	add rcx, 34
	mov qword ptr [rbp - 48], rdx
	cmp rcx, rax
	ja .Lc99e3
	movzx eax, word ptr [rip + online_protocol_data_4f4bb52]
	mov rcx, qword ptr [rbp - 64]
	mov word ptr [rcx + rdx], ax
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rcx, 2
.Lc99e3:
	lea rdx, [rcx + 2]
	mov qword ptr [rbp - 48], rcx
	cmp rdx, rax
	ja .Lc9a0b
	movzx eax, word ptr [rip + realtime_packet_field_v1003]
	mov rdx, qword ptr [rbp - 64]
	mov word ptr [rdx + rcx], ax
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 2
.Lc9a0b:
	lea rcx, [rdx + 2]
	mov qword ptr [rbp - 48], rdx
	cmp rcx, rax
	ja .Lc9a33
	movzx eax, word ptr [rip + online_protocol_data_4f4bb56]
	mov rcx, qword ptr [rbp - 64]
	mov word ptr [rcx + rdx], ax
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rcx, 2
.Lc9a33:
	lea rdx, [rcx + 32]
	cmp rdx, rax
	ja .Lc9a4d
	vmovups ymm0, ymmword ptr [rip + online_protocol_data_4f4bb58]
	mov rax, qword ptr [rbp - 64]
	vmovups ymmword ptr [rax + rcx], ymm0
.Lc9a4d:
	mov qword ptr [rbp - 48], rdx
	jmp .Lca8ca
.Lc9a56:
	mov word ptr [rdi + 4], 0
	cmp rsi, 6
	je .Lc97f3
	movzx eax, byte ptr [rip + data_4f4a184]
	mov byte ptr [rdi + 6], al
	cmp rsi, 8
	jb .Lc97f3
	cmp byte ptr [rip + online_protocol_data_4f4a185], 0
	setne byte ptr [rdi + 7]
	cmp rsi, 11
	jbe .Lc97f3
	mov eax, dword ptr [rip + keepalive_packet_buffer_v1003]
	mov dword ptr [rdi + 8], eax
	cmp rsi, 14
	jb .Lc97fb
	movzx eax, word ptr [rip + online_protocol_data_4f4a17c]
	mov word ptr [rdi + 12], ax
	cmp rsi, 16
	jb .Lc97fb
	movzx eax, word ptr [rip + online_protocol_data_4f4a17e]
	mov word ptr [rdi + 14], ax
	cmp rsi, 20
	jb .Lc97fb
	mov eax, dword ptr [rip + online_protocol_data_4f4a180]
	mov dword ptr [rdi + 16], eax
	jmp .Lc97fb
	mov esi, dword ptr [rip + data_4f4bb20]
	mov r8, qword ptr [rbp - 48]
	mov rcx, qword ptr [rip + realtime_join_name_v1003]
	mov edx, 31
	cmp sil, 31
	lea rdi, [r8 + 4]
	cmovb edx, esi
	cmp rdi, rax
	ja .Lc9b14
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + r8], ecx
	mov rdi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdi, 4
.Lc9b14:
	lea r8, [rdi + 4]
	mov qword ptr [rbp - 48], rdi
	cmp r8, rax
	ja .Lc9b38
	mov rax, qword ptr [rbp - 64]
	shr rcx, 32
	mov dword ptr [rax + rdi], ecx
	mov r8, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add r8, 4
.Lc9b38:
	lea rcx, [r8 + 1]
	mov qword ptr [rbp - 48], r8
	cmp rcx, rax
	ja .Lc9b54
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rax + r8], dl
	mov rcx, qword ptr [rbp - 48]
	inc rcx
.Lc9b54:
	mov qword ptr [rbp - 48], rcx
	test sil, sil
	je .Lca8ca
	vbroadcastss xmm0, dword ptr [rip + int_aee1b8]
	movzx eax, dl
	xor r12d, r12d
	lea r13, [rip + clock_sample_table_v1003]
	xor ebx, ebx
	shl eax, 6
	mov qword ptr [rbp - 96], rax
	vmovaps xmmword ptr [rbp - 112], xmm0
	jmp .Lc9ba2
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc9b90:
	add rbx, 64
	mov qword ptr [rbp - 48], rcx
	cmp qword ptr [rbp - 96], rbx
	je .Lca8ca
.Lc9ba2:
	vmovsd xmm1, qword ptr [rbx + r13 + 350464]
	test byte ptr [rbx + r13 + 350484], 8
	jne .Lc9bc0
	xor r15d, r15d
	jmp .Lc9c12
	.byte 0x0f,0x1f,0x40,0x00
.Lc9bc0:
	vandps xmm0, xmm1, xmmword ptr [rbp - 112]
	vbroadcastss xmm2, dword ptr [rip + online_protocol_int_aeddc8]
	vextractps eax, xmm1, 0
	vextractps r15d, xmm1, 1
	shl r15d, 12
	and eax, 4095
	and r15d, 16773120
	or r15d, eax
	vcmpltps xmm0, xmm0, xmm2
	vblendvps xmm0, xmm1, xmm2, xmm0
	vbroadcastss xmm1, dword ptr [rip + online_protocol_int_aedb70]
	vandps xmm0, xmm0, xmm1
	vbroadcastss xmm1, dword ptr [rip + online_protocol_int_aee24c]
	vorps xmm1, xmm0, xmm1
.Lc9c12:
	vmovsd xmm3, qword ptr [rbx + r13 + 350432]
	vmovsd xmm2, qword ptr [rbx + r13 + 350440]
	vmovsd xmm0, qword ptr [rbx + r13 + 350448]
	mov rax, qword ptr [rbp - 56]
	lea rdx, [rcx + 2]
	cmp rdx, rax
	ja .Lc9c5a
	movzx eax, word ptr [rbx + r13 + 350424]
	mov rdx, qword ptr [rbp - 64]
	mov word ptr [rdx + rcx], ax
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 2
.Lc9c5a:
	lea rcx, [rdx + 1]
	mov qword ptr [rbp - 48], rdx
	cmp rcx, rax
	ja .Lc9c93
	movzx eax, byte ptr [rbx + r13 + 350426]
	movzx ecx, byte ptr [rbx + r13 + 350484]
	mov rsi, qword ptr [rbp - 64]
	shl al, 7
	and cl, 127
	or cl, al
	mov byte ptr [rsi + rdx], cl
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	inc rcx
.Lc9c93:
	lea rdx, [rcx + 4]
	mov qword ptr [rbp - 48], rcx
	cmp rdx, rax
	ja .Lc9cbb
	mov eax, dword ptr [rbx + r13 + 350428]
	mov rdx, qword ptr [rbp - 64]
	mov dword ptr [rdx + rcx], eax
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 4
.Lc9cbb:
	lea rcx, [rdx + 4]
	mov qword ptr [rbp - 48], rdx
	cmp rcx, rax
	ja .Lc9ce1
	mov rax, qword ptr [rbp - 64]
	vcvtsd2ss xmm3, xmm3, xmm3
	vmovss dword ptr [rax + rdx], xmm3
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rcx, 4
.Lc9ce1:
	lea rdx, [rcx + 4]
	mov qword ptr [rbp - 48], rcx
	cmp rdx, rax
	ja .Lc9d07
	mov rax, qword ptr [rbp - 64]
	vcvtsd2ss xmm2, xmm2, xmm2
	vmovss dword ptr [rax + rcx], xmm2
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 4
.Lc9d07:
	lea r14, [rdx + 4]
	mov qword ptr [rbp - 48], rdx
	cmp r14, rax
	ja .Lc9d29
	mov rax, qword ptr [rbp - 64]
	vcvtsd2ss xmm0, xmm0, xmm0
	vmovss dword ptr [rax + rdx], xmm0
	mov r14, qword ptr [rbp - 48]
	add r14, 4
.Lc9d29:
	vcvtss2sd xmm0, xmm1, xmm1
	vmovshdup xmm1, xmm1
	mov qword ptr [rbp - 48], r14
	vcvtss2sd xmm1, xmm1, xmm1
	call qword ptr [rip + atan2_ptr]
	vaddsd xmm0, xmm0, xmm0
	vcvtsd2ss xmm0, xmm0, xmm0
	vmovd eax, xmm0
	and eax, 2147483647
	cmp eax, 2139095039
	jle .Lc9d60
	xor ecx, ecx
	jmp .Lc9dbe
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lc9d60:
	vmovss xmm1, dword ptr [rip + int_aeda20]
	call qword ptr [rip + fmodf_ptr]
	vmovss xmm3, dword ptr [rip + int_aeda20]
	vxorps xmm2, xmm2, xmm2
	vcmpltss xmm2, xmm0, xmm2
	vaddss xmm1, xmm0, xmm3
	vblendvps xmm0, xmm0, xmm1, xmm2
	vbroadcastss xmm1, dword ptr [rip + int_aede0c]
	vbroadcastss xmm2, dword ptr [rip + online_protocol_int_aedc78]
	vdivss xmm0, xmm0, xmm3
	vmulss xmm0, xmm0, dword ptr [rip + online_protocol_int_aedb3c]
	vandps xmm1, xmm0, xmm1
	vorps xmm1, xmm1, xmm2
	vaddss xmm0, xmm0, xmm1
	vroundss xmm0, xmm0, xmm0, 11
	vcvttss2si rcx, xmm0
.Lc9dbe:
	vmovsd xmm2, qword ptr [rip + long_aee9c8]
	vmovsd xmm3, qword ptr [rip + long_aee9c0]
	vmovsd xmm4, qword ptr [rip + online_protocol_long_aee668]
	mov rax, qword ptr [rbp - 56]
	lea rdx, [r14 + 2]
	cmp rdx, rax
	ja .Lc9df8
	mov rax, qword ptr [rbp - 64]
	mov word ptr [rax + r14], cx
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 2
.Lc9df8:
	lea rcx, [rdx + 3]
	mov qword ptr [rbp - 48], rdx
	cmp rcx, rax
	ja .Lc9e2a
	mov rcx, qword ptr [rbp - 64]
	mov esi, r15d
	mov eax, r15d
	shr esi, 16
	mov byte ptr [rcx + rdx], al
	mov byte ptr [rcx + rdx + 1], ah
	mov byte ptr [rcx + rdx + 2], sil
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rcx, 3
.Lc9e2a:
	lea rdx, [rcx + 3]
	mov qword ptr [rbp - 48], rcx
	cmp rdx, rax
	ja .Lc9e92
	vmovss xmm0, dword ptr [rbx + r13 + 350456]
	mov rdx, qword ptr [rbp - 64]
	vroundss xmm1, xmm0, xmm0, 11
	vcvttss2si rax, xmm0
	vucomiss xmm1, xmm0
	vmovss xmm1, dword ptr [rip + online_protocol_int_aedc30]
	cmovne eax, r12d
	cmovp eax, r12d
	vucomiss xmm1, xmm0
	vxorps xmm1, xmm1, xmm1
	cmovbe eax, r12d
	vucomiss xmm0, xmm1
	cmovb eax, r12d
	mov byte ptr [rdx + rcx], al
	mov byte ptr [rdx + rcx + 1], ah
	shr eax, 16
	mov byte ptr [rdx + rcx + 2], al
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 3
.Lc9e92:
	lea rcx, [rdx + 3]
	mov qword ptr [rbp - 48], rdx
	cmp rcx, rax
	ja .Lc9ef6
	vmovss xmm0, dword ptr [rbx + r13 + 350460]
	mov rcx, qword ptr [rbp - 64]
	vroundss xmm1, xmm0, xmm0, 11
	vcvttss2si rax, xmm0
	vucomiss xmm1, xmm0
	vmovss xmm1, dword ptr [rip + online_protocol_int_aedc30]
	cmovne eax, r12d
	cmovp eax, r12d
	vucomiss xmm1, xmm0
	vxorps xmm1, xmm1, xmm1
	cmovbe eax, r12d
	vucomiss xmm0, xmm1
	cmovb eax, r12d
	mov byte ptr [rcx + rdx], al
	mov byte ptr [rcx + rdx + 1], ah
	shr eax, 16
	mov byte ptr [rcx + rdx + 2], al
	mov rcx, qword ptr [rbp - 48]
	add rcx, 3
.Lc9ef6:
	vmovss xmm0, dword ptr [rbx + r13 + 350472]
	mov dx, 32767
	mov qword ptr [rbp - 48], rcx
	vcvtss2sd xmm0, xmm0, xmm0
	vfmadd213sd xmm0, xmm2, xmm3
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm0, xmm4
	jae .Lc9f3c
	vmovsd xmm1, qword ptr [rip + online_protocol_long_aee7e0]
	mov dx, 32769
	vucomisd xmm1, xmm0
	jae .Lc9f3c
	vcmpordsd xmm1, xmm0, xmm0
	vandpd xmm0, xmm1, xmm0
	vcvttsd2si edx, xmm0
.Lc9f3c:
	lea rax, [rcx + 2]
	cmp rax, qword ptr [rbp - 56]
	ja .Lc9f56
	mov rax, qword ptr [rbp - 64]
	mov word ptr [rax + rcx], dx
	mov rax, qword ptr [rbp - 48]
	add rax, 2
.Lc9f56:
	vmovss xmm0, dword ptr [rbx + r13 + 350476]
	mov cx, 32767
	mov qword ptr [rbp - 48], rax
	vcvtss2sd xmm0, xmm0, xmm0
	vfmadd213sd xmm0, xmm2, xmm3
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm0, xmm4
	jae .Lc9f9c
	vmovsd xmm1, qword ptr [rip + online_protocol_long_aee7e0]
	mov cx, 32769
	vucomisd xmm1, xmm0
	jae .Lc9f9c
	vcmpordsd xmm1, xmm0, xmm0
	vandpd xmm0, xmm1, xmm0
	vcvttsd2si ecx, xmm0
.Lc9f9c:
	lea rdx, [rax + 2]
	cmp rdx, qword ptr [rbp - 56]
	ja .Lc9fb6
	mov rdx, qword ptr [rbp - 64]
	mov word ptr [rdx + rax], cx
	mov rdx, qword ptr [rbp - 48]
	add rdx, 2
.Lc9fb6:
	vmovss xmm0, dword ptr [rbx + r13 + 350480]
	mov ax, 32767
	mov qword ptr [rbp - 48], rdx
	vcvtss2sd xmm0, xmm0, xmm0
	vfmadd213sd xmm0, xmm2, xmm3
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm0, xmm4
	jae .Lc9ffc
	vmovsd xmm1, qword ptr [rip + online_protocol_long_aee7e0]
	mov ax, 32769
	vucomisd xmm1, xmm0
	jae .Lc9ffc
	vcmpordsd xmm1, xmm0, xmm0
	vandpd xmm0, xmm1, xmm0
	vcvttsd2si eax, xmm0
.Lc9ffc:
	lea rcx, [rdx + 2]
	cmp rcx, qword ptr [rbp - 56]
	ja .Lc9b90
	mov rcx, qword ptr [rbp - 64]
	mov word ptr [rcx + rdx], ax
	mov rcx, qword ptr [rbp - 48]
	add rcx, 2
	jmp .Lc9b90
	mov edx, dword ptr [rip + realtime_payload_length_v1003]
	mov ecx, 960
	cmp dx, 960
	cmovb ecx, edx
	mov rdx, qword ptr [rbp - 48]
	lea rdi, [rdx + 1]
	cmp rdi, rax
	ja .Lca058
	movzx eax, byte ptr [rip + realtime_join_name_v1003]
	mov rsi, qword ptr [rbp - 64]
	mov byte ptr [rsi + rdx], al
	mov rdi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	inc rdi
.Lca058:
	mov rdx, qword ptr [rip + data_4f4bb20]
	lea rsi, [rdi + 4]
	mov qword ptr [rbp - 48], rdi
	cmp rsi, rax
	ja .Lca07f
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + rdi], edx
	mov rsi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rsi, 4
.Lca07f:
	lea r8, [rsi + 4]
	mov qword ptr [rbp - 48], rsi
	cmp r8, rax
	ja .Lca0a3
	mov rax, qword ptr [rbp - 64]
	shr rdx, 32
	mov dword ptr [rax + rsi], edx
	mov r8, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add r8, 4
.Lca0a3:
	lea rdi, [r8 + 2]
	mov qword ptr [rbp - 48], r8
	cmp rdi, rax
	ja .Lca0c5
	mov rax, qword ptr [rbp - 64]
	mov word ptr [rax + r8], cx
	mov rdi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdi, 2
.Lca0c5:
	movzx r15d, cx
	mov qword ptr [rbp - 48], rdi
	lea rcx, [rdi + r15]
	cmp rcx, rax
	ja .Lca8c6
	add rdi, qword ptr [rbp - 64]
	lea rsi, [rip + data_4f4bb2a]
	jmp .Lca661
	mov rsi, qword ptr [rbp - 48]
	mov rcx, qword ptr [rip + realtime_join_name_v1003]
	lea rdx, [rsi + 4]
	cmp rdx, rax
	ja .Lca111
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + rsi], ecx
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 4
.Lca111:
	lea rsi, [rdx + 4]
	mov qword ptr [rbp - 48], rdx
	cmp rsi, rax
	ja .Lca131
	mov rax, qword ptr [rbp - 64]
	shr rcx, 32
	mov dword ptr [rax + rdx], ecx
	mov rsi, qword ptr [rbp - 48]
	add rsi, 4
.Lca131:
	mov qword ptr [rbp - 48], rsi
	lea rsi, [rip + data_4f4bb20]
	lea rdi, [rbp - 64]
	call encode_entity_state_cb8d0
	jmp .Lca8ca
	mov rsi, qword ptr [rbp - 48]
	movzx edx, byte ptr [rip + realtime_join_name_v1003]
	lea rcx, [rsi + 1]
	cmp rcx, rax
	ja .Lca16c
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rax + rsi], dl
	mov rcx, qword ptr [rbp - 48]
	inc rcx
.Lca16c:
	mov qword ptr [rbp - 48], rcx
	test dl, dl
	je .Lca8ca
	mov r13, qword ptr [rip + memcpy_ptr]
	lea rbx, [rip + realtime_payload_length_v1003]
	xor r12d, r12d
	lea r14, [rip + clock_sample_table_v1003]
.Lca190:
	mov rax, qword ptr [rbp - 56]
	lea rdx, [rcx + 1]
	cmp rdx, rax
	ja .Lca1b3
	movzx eax, byte ptr [rbx - 8]
	mov rdx, qword ptr [rbp - 64]
	mov byte ptr [rdx + rcx], al
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	inc rdx
.Lca1b3:
	mov rcx, qword ptr [rbx]
	lea rsi, [rdx + 4]
	mov qword ptr [rbp - 48], rdx
	cmp rsi, rax
	ja .Lca1d6
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + rdx], ecx
	mov rsi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rsi, 4
.Lca1d6:
	lea rdx, [rsi + 4]
	mov qword ptr [rbp - 48], rsi
	cmp rdx, rax
	ja .Lca1fa
	mov rax, qword ptr [rbp - 64]
	shr rcx, 32
	mov dword ptr [rax + rsi], ecx
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 4
.Lca1fa:
	lea rdi, [rdx + 2]
	mov qword ptr [rbp - 48], rdx
	cmp rdi, rax
	ja .Lca21f
	movzx eax, word ptr [rbx - 4]
	mov rcx, qword ptr [rbp - 64]
	mov word ptr [rcx + rdx], ax
	mov rdi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdi, 2
.Lca21f:
	movzx r15d, word ptr [rbx - 4]
	mov qword ptr [rbp - 48], rdi
	lea rcx, [rdi + r15]
	cmp rcx, rax
	ja .Lca24e
	movzx eax, word ptr [rbx - 6]
	add rdi, qword ptr [rbp - 64]
	mov rdx, r15
	lea rsi, [rax + r14 + 350672]
	call r13
	add r15, qword ptr [rbp - 48]
	mov rcx, r15
.Lca24e:
	movzx edx, byte ptr [rip + realtime_join_name_v1003]
	lea rax, [r12 + 1]
	mov qword ptr [rbp - 48], rcx
	cmp rax, rdx
	jae .Lca8ca
	add rbx, 16
	cmp r12, 15
	mov r12, rax
	jb .Lca190
	jmp .Lca8ca
	mov rsi, qword ptr [rbp - 48]
	mov rcx, qword ptr [rip + realtime_join_name_v1003]
	lea rdx, [rsi + 4]
	cmp rdx, rax
	ja .Lca2a4
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + rsi], ecx
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 4
.Lca2a4:
	lea rsi, [rdx + 4]
	mov qword ptr [rbp - 48], rdx
	cmp rsi, rax
	ja .Lca2c8
	mov rax, qword ptr [rbp - 64]
	shr rcx, 32
	mov dword ptr [rax + rdx], ecx
	mov rsi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rsi, 4
.Lca2c8:
	movzx ecx, byte ptr [rip + data_4f4bb20]
	lea rdx, [rsi + 1]
	mov qword ptr [rbp - 48], rsi
	cmp rdx, rax
	ja .Lca2ea
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rax + rsi], cl
	mov rdx, qword ptr [rbp - 48]
	inc rdx
.Lca2ea:
	mov qword ptr [rbp - 48], rdx
	test cl, cl
	je .Lca8ca
	lea r15, [rip + online_protocol_data_4f4bb30]
	xor ebx, ebx
	lea r12, [rbp - 64]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lca310:
	mov rdx, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	lea rax, [rdx + 1]
	cmp rax, rcx
	ja .Lca338
	movzx eax, byte ptr [r15 - 8]
	mov rcx, qword ptr [rbp - 64]
	mov byte ptr [rcx + rdx], al
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	inc rax
.Lca338:
	lea rdx, [rax + 2]
	mov qword ptr [rbp - 48], rax
	cmp rdx, rcx
	ja .Lca35a
	movzx ecx, word ptr [r15 - 6]
	mov rdx, qword ptr [rbp - 64]
	mov word ptr [rdx + rax], cx
	mov rdx, qword ptr [rbp - 48]
	add rdx, 2
.Lca35a:
	mov rdi, r12
	mov rsi, r15
	mov qword ptr [rbp - 48], rdx
	call encode_entity_state_cb8d0
	movzx eax, byte ptr [rip + data_4f4bb20]
	lea rcx, [rbx + 1]
	cmp rcx, rax
	jae .Lca389
	add r15, 160
	cmp rbx, 19
	mov rbx, rcx
	jb .Lca310
.Lca389:
	cmp al, 20
	jbe .Lca8ca
	mov qword ptr [rbp - 48], 1173
	jmp .Lca8ca
	mov rsi, qword ptr [rbp - 48]
	mov rcx, qword ptr [rip + realtime_join_name_v1003]
	lea rdx, [rsi + 4]
	cmp rdx, rax
	ja .Lca3c5
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + rsi], ecx
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 4
.Lca3c5:
	lea rsi, [rdx + 4]
	mov qword ptr [rbp - 48], rdx
	cmp rsi, rax
	ja .Lca3e9
	mov rax, qword ptr [rbp - 64]
	shr rcx, 32
	mov dword ptr [rax + rdx], ecx
	mov rsi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rsi, 4
.Lca3e9:
	movzx edx, byte ptr [rip + data_4f4bb20]
	lea rcx, [rsi + 1]
	mov qword ptr [rbp - 48], rsi
	cmp rcx, rax
	ja .Lca40b
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rax + rsi], dl
	mov rcx, qword ptr [rbp - 48]
	inc rcx
.Lca40b:
	mov qword ptr [rbp - 48], rcx
	test dl, dl
	je .Lca8ca
	vbroadcastss xmm0, dword ptr [rip + int_aede0c]
	vbroadcastss xmm1, dword ptr [rip + online_protocol_int_aedc78]
	mov r15, qword ptr [rip + fmodf_ptr]
	lea rbx, [rip + int_4f4bb34]
	xor r12d, r12d
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovaps xmmword ptr [rbp - 112], xmm1
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lca450:
	mov rdx, qword ptr [rbp - 56]
	lea rax, [rcx + 1]
	cmp rax, rdx
	ja .Lca473
	movzx eax, byte ptr [rbx - 16]
	mov rdx, qword ptr [rbp - 64]
	mov byte ptr [rdx + rcx], al
	mov rax, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 56]
	inc rax
.Lca473:
	lea r14, [rax + 1]
	mov qword ptr [rbp - 48], rax
	cmp r14, rdx
	ja .Lca492
	movzx ecx, byte ptr [rbx - 15]
	mov rdx, qword ptr [rbp - 64]
	mov byte ptr [rdx + rax], cl
	mov r14, qword ptr [rbp - 48]
	inc r14
.Lca492:
	vmovd xmm0, dword ptr [rbx - 12]
	mov qword ptr [rbp - 48], r14
	vmovd eax, xmm0
	and eax, 2147483647
	cmp eax, 2139095039
	jle .Lca4b0
	xor edx, edx
	jmp .Lca4fb
	nop
.Lca4b0:
	vmovss xmm1, dword ptr [rip + int_aeda20]
	call r15
	vmovss xmm3, dword ptr [rip + int_aeda20]
	vxorps xmm2, xmm2, xmm2
	vcmpltss xmm2, xmm0, xmm2
	vaddss xmm1, xmm0, xmm3
	vblendvps xmm0, xmm0, xmm1, xmm2
	vdivss xmm0, xmm0, xmm3
	vmulss xmm0, xmm0, dword ptr [rip + online_protocol_int_aedb3c]
	vandps xmm1, xmm0, xmmword ptr [rbp - 96]
	vorps xmm1, xmm1, xmmword ptr [rbp - 112]
	vaddss xmm0, xmm0, xmm1
	vroundss xmm0, xmm0, xmm0, 11
	vcvttss2si rdx, xmm0
.Lca4fb:
	mov rax, qword ptr [rbp - 56]
	lea rcx, [r14 + 2]
	cmp rcx, rax
	ja .Lca51d
	mov rax, qword ptr [rbp - 64]
	mov word ptr [rax + r14], dx
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rcx, 2
.Lca51d:
	lea rdx, [rcx + 4]
	mov qword ptr [rbp - 48], rcx
	cmp rdx, rax
	ja .Lca544
	vmovss xmm0, dword ptr [rbx - 8]
	mov rax, qword ptr [rbp - 64]
	vmovss dword ptr [rax + rcx], xmm0
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 4
.Lca544:
	lea rsi, [rdx + 4]
	mov qword ptr [rbp - 48], rdx
	cmp rsi, rax
	ja .Lca56b
	vmovss xmm0, dword ptr [rbx - 4]
	mov rax, qword ptr [rbp - 64]
	vmovss dword ptr [rax + rdx], xmm0
	mov rsi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rsi, 4
.Lca56b:
	lea rcx, [rsi + 4]
	mov qword ptr [rbp - 48], rsi
	cmp rcx, rax
	ja .Lca58d
	vmovss xmm0, dword ptr [rbx]
	mov rax, qword ptr [rbp - 64]
	vmovss dword ptr [rax + rsi], xmm0
	mov rcx, qword ptr [rbp - 48]
	add rcx, 4
.Lca58d:
	movzx edx, byte ptr [rip + data_4f4bb20]
	lea rax, [r12 + 1]
	mov qword ptr [rbp - 48], rcx
	cmp rax, rdx
	jae .Lca8ca
	add rbx, 20
	cmp r12, 63
	mov r12, rax
	jb .Lca450
	jmp .Lca8ca
	mov rdx, qword ptr [rbp - 48]
	lea rcx, [rdx + 1]
	cmp rcx, rax
	ja .Lca5de
	movzx eax, byte ptr [rip + realtime_join_name_v1003]
	mov rcx, qword ptr [rbp - 64]
	mov byte ptr [rcx + rdx], al
	mov rcx, qword ptr [rbp - 48]
	inc rcx
.Lca5de:
	movzx eax, byte ptr [rip + online_protocol_data_4f4bb19]
	mov qword ptr [rbp - 48], rcx
	mov r15d, 200
	cmp rax, 200
	cmovb r15, rax
	jbe .Lca625
	lea rdx, [rip + clock_sample_table_v1003]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lca610:
	cmp byte ptr [r15 + rdx + 350410], -65
	jg .Lca625
	dec r15
	je .Lca625
	cmp r15, rax
	jb .Lca610
.Lca625:
	mov rax, qword ptr [rbp - 56]
	lea rdi, [rcx + 1]
	cmp rdi, rax
	ja .Lca645
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rax + rcx], r15b
	mov rdi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	inc rdi
.Lca645:
	lea rcx, [rdi + r15]
	mov qword ptr [rbp - 48], rdi
	cmp rcx, rax
	ja .Lca8c6
	add rdi, qword ptr [rbp - 64]
	lea rsi, [rip + online_protocol_data_4f4bb1a]
.Lca661:
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	add r15, qword ptr [rbp - 48]
	mov rcx, r15
	jmp .Lca8c6
	mov rdx, qword ptr [rbp - 48]
	lea rcx, [rdx + 1]
	cmp rcx, rax
	ja .Lca69c
	movzx eax, byte ptr [rip + realtime_join_name_v1003]
	mov rcx, qword ptr [rbp - 64]
	mov byte ptr [rcx + rdx], al
	mov rcx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	inc rcx
.Lca69c:
	lea rsi, [rcx + 1]
	mov qword ptr [rbp - 48], rcx
	cmp rsi, rax
	ja .Lca6c2
	movzx eax, byte ptr [rip + online_protocol_data_4f4bb19]
	mov rdx, qword ptr [rbp - 64]
	mov byte ptr [rdx + rcx], al
	mov rsi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	inc rsi
.Lca6c2:
	mov rcx, qword ptr [rip + data_4f4bb20]
	lea rdx, [rsi + 4]
	mov qword ptr [rbp - 48], rsi
	cmp rdx, rax
	ja .Lca6e9
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + rsi], ecx
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 4
.Lca6e9:
	lea rsi, [rdx + 4]
	mov qword ptr [rbp - 48], rdx
	cmp rsi, rax
	ja .Lca70d
	mov rax, qword ptr [rbp - 64]
	shr rcx, 32
	mov dword ptr [rax + rdx], ecx
	mov rsi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rsi, 4
.Lca70d:
	movzx edx, byte ptr [rip + online_protocol_data_4f4bb1a]
	lea rcx, [rsi + 1]
	mov qword ptr [rbp - 48], rsi
	cmp rcx, rax
	ja .Lca72f
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rax + rsi], dl
	mov rcx, qword ptr [rbp - 48]
	inc rcx
.Lca72f:
	mov qword ptr [rbp - 48], rcx
	test dl, dl
	je .Lca8ca
	mov r14, qword ptr [rip + memcpy_ptr]
	lea rbx, [rip + data_4f4bb2a]
	xor r12d, r12d
	lea r13, [rip + clock_sample_table_v1003]
	jmp .Lca77b
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lca760:
	movzx eax, byte ptr [rip + online_protocol_data_4f4bb1a]
	inc r12
	add rbx, 27
	mov qword ptr [rbp - 48], rcx
	cmp r12, rax
	jae .Lca8ca
.Lca77b:
	lea rax, [r12 + 8*r12]
	lea rax, [rax + 2*rax]
	lea rsi, [r13 + rax + 350424]
	lea rax, [rcx + 1]
	cmp rax, qword ptr [rbp - 56]
	ja .Lca7a6
	movzx eax, byte ptr [rsi]
	mov rdx, qword ptr [rbp - 64]
	mov byte ptr [rdx + rcx], al
	mov rax, qword ptr [rbp - 48]
	inc rax
.Lca7a6:
	movzx ecx, byte ptr [rsi + 1]
	mov qword ptr [rbp - 48], rax
	mov r15d, 24
	cmp rcx, 24
	cmovb r15, rcx
	jbe .Lca7e0
	.byte 0x66,0x90
.Lca7c0:
	cmp byte ptr [rbx + r15], -65
	jg .Lca7e0
	dec r15
	je .Lca7e0
	cmp r15, rcx
	jb .Lca7c0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lca7e0:
	mov rdx, qword ptr [rbp - 56]
	lea rdi, [rax + 1]
	cmp rdi, rdx
	ja .Lca800
	mov rcx, qword ptr [rbp - 64]
	mov byte ptr [rcx + rax], r15b
	mov rdi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 56]
	inc rdi
.Lca800:
	lea rcx, [rdi + r15]
	mov qword ptr [rbp - 48], rdi
	cmp rcx, rdx
	ja .Lca760
	add rdi, qword ptr [rbp - 64]
	add rsi, 2
	mov rdx, r15
	call r14
	add r15, qword ptr [rbp - 48]
	mov rcx, r15
	jmp .Lca760
	mov rdx, qword ptr [rbp - 48]
	lea rcx, [rdx + 16]
	cmp rcx, rax
	ja .Lca8c6
	vmovups xmm0, xmmword ptr [rip + realtime_join_name_v1003]
	mov rax, qword ptr [rbp - 64]
	vmovups xmmword ptr [rax + rdx], xmm0
	mov rcx, qword ptr [rbp - 48]
	add rcx, 16
	jmp .Lca8c6
	mov rsi, qword ptr [rbp - 48]
	mov rcx, qword ptr [rip + realtime_join_name_v1003]
	lea rdx, [rsi + 4]
	cmp rdx, rax
	ja .Lca87e
.Lca86b:
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + rsi], ecx
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 4
.Lca87e:
	lea rsi, [rdx + 4]
	mov qword ptr [rbp - 48], rdx
	cmp rsi, rax
	ja .Lca89e
	mov rax, qword ptr [rbp - 64]
	shr rcx, 32
	mov dword ptr [rax + rdx], ecx
	mov rsi, qword ptr [rbp - 48]
	add rsi, 4
.Lca89e:
	mov qword ptr [rbp - 48], rsi
	jmp .Lca8ca
	mov rdx, qword ptr [rbp - 48]
	lea rcx, [rdx + 1]
	cmp rcx, rax
	ja .Lca8c6
	movzx eax, byte ptr [rip + realtime_join_name_v1003]
	mov rcx, qword ptr [rbp - 64]
	mov byte ptr [rcx + rdx], al
	mov rcx, qword ptr [rbp - 48]
	inc rcx
.Lca8c6:
	mov qword ptr [rbp - 48], rcx
.Lca8ca:
	mov rax, qword ptr [rbp - 48]
	cmp rax, qword ptr [rbp - 72]
	jbe .Lca8e6
	mov rcx, qword ptr [rbp - 120]
	mov dword ptr [rcx], 4294967288
	mov dword ptr [rcx + 4], eax
	mov eax, 4294967288
.Lca8e6:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	mov edx, dword ptr [rip + data_4f4bb20]
	mov r8, qword ptr [rbp - 48]
	mov rsi, qword ptr [rip + realtime_join_name_v1003]
	mov ecx, 12
	cmp dl, 12
	lea rdi, [r8 + 4]
	cmovb ecx, edx
	cmp rdi, rax
	ja .Lca931
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + r8], esi
	mov rdi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdi, 4
.Lca931:
	lea r8, [rdi + 4]
	mov qword ptr [rbp - 48], rdi
	cmp r8, rax
	ja .Lca955
	mov rax, qword ptr [rbp - 64]
	shr rsi, 32
	mov dword ptr [rax + rdi], esi
	mov r8, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add r8, 4
.Lca955:
	lea rdi, [r8 + 1]
	mov qword ptr [rbp - 48], r8
	cmp rdi, rax
	ja .Lca971
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [rax + r8], cl
	mov rdi, qword ptr [rbp - 48]
	inc rdi
.Lca971:
	mov qword ptr [rbp - 48], rdi
	test dl, dl
	je .Lca8ca
	movzx eax, cl
	xor ecx, ecx
	lea rdx, [rip + clock_sample_table_v1003]
	shl eax, 6
	jmp .Lca9a1
	.byte 0x66,0x90
.Lca990:
	add rcx, 64
	mov qword ptr [rbp - 48], rdi
	cmp rax, rcx
	je .Lca8ca
.Lca9a1:
	mov rsi, qword ptr [rbp - 56]
	lea r8, [rdi + 2]
	cmp r8, rsi
	ja .Lca9cb
	movzx esi, word ptr [rcx + rdx + 350424]
	mov r8, qword ptr [rbp - 64]
	mov word ptr [r8 + rdi], si
	mov r8, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r8, 2
.Lca9cb:
	lea rdi, [r8 + 1]
	mov qword ptr [rbp - 48], r8
	cmp rdi, rsi
	ja .Lca9f3
	movzx esi, byte ptr [rcx + rdx + 350426]
	mov rdi, qword ptr [rbp - 64]
	mov byte ptr [rdi + r8], sil
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	inc rdi
.Lca9f3:
	lea r9, [rdi + 4]
	mov qword ptr [rbp - 48], rdi
	cmp r9, rsi
	ja .Lcaa1b
	mov esi, dword ptr [rcx + rdx + 350428]
	mov r8, qword ptr [rbp - 64]
	mov dword ptr [r8 + rdi], esi
	mov r9, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r9, 4
.Lcaa1b:
	mov rdi, qword ptr [rcx + rdx + 350432]
	lea r8, [r9 + 4]
	mov qword ptr [rbp - 48], r9
	cmp r8, rsi
	ja .Lcaa44
	mov rsi, qword ptr [rbp - 64]
	mov dword ptr [rsi + r9], edi
	mov r8, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r8, 4
.Lcaa44:
	lea r9, [r8 + 4]
	mov qword ptr [rbp - 48], r8
	cmp r9, rsi
	ja .Lcaa69
	mov rsi, qword ptr [rbp - 64]
	shr rdi, 32
	mov dword ptr [rsi + r8], edi
	mov r9, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r9, 4
.Lcaa69:
	mov rdi, qword ptr [rcx + rdx + 350440]
	lea r8, [r9 + 4]
	mov qword ptr [rbp - 48], r9
	cmp r8, rsi
	ja .Lcaa92
	mov rsi, qword ptr [rbp - 64]
	mov dword ptr [rsi + r9], edi
	mov r8, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r8, 4
.Lcaa92:
	lea r9, [r8 + 4]
	mov qword ptr [rbp - 48], r8
	cmp r9, rsi
	ja .Lcaab7
	mov rsi, qword ptr [rbp - 64]
	shr rdi, 32
	mov dword ptr [rsi + r8], edi
	mov r9, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r9, 4
.Lcaab7:
	mov rdi, qword ptr [rcx + rdx + 350448]
	lea r8, [r9 + 4]
	mov qword ptr [rbp - 48], r9
	cmp r8, rsi
	ja .Lcaae0
	mov rsi, qword ptr [rbp - 64]
	mov dword ptr [rsi + r9], edi
	mov r8, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r8, 4
.Lcaae0:
	lea r9, [r8 + 4]
	mov qword ptr [rbp - 48], r8
	cmp r9, rsi
	ja .Lcab05
	mov rsi, qword ptr [rbp - 64]
	shr rdi, 32
	mov dword ptr [rsi + r8], edi
	mov r9, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r9, 4
.Lcab05:
	lea rdi, [r9 + 4]
	mov qword ptr [rbp - 48], r9
	cmp rdi, rsi
	ja .Lcab31
	vmovss xmm0, dword ptr [rcx + rdx + 350456]
	mov rsi, qword ptr [rbp - 64]
	vmovss dword ptr [rsi + r9], xmm0
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add rdi, 4
.Lcab31:
	lea r8, [rdi + 4]
	mov qword ptr [rbp - 48], rdi
	cmp r8, rsi
	ja .Lcab5c
	vmovss xmm0, dword ptr [rcx + rdx + 350460]
	mov rsi, qword ptr [rbp - 64]
	vmovss dword ptr [rsi + rdi], xmm0
	mov r8, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r8, 4
.Lcab5c:
	lea rdi, [r8 + 4]
	mov qword ptr [rbp - 48], r8
	cmp rdi, rsi
	ja .Lcab88
	vmovss xmm0, dword ptr [rcx + rdx + 350464]
	mov rsi, qword ptr [rbp - 64]
	vmovss dword ptr [rsi + r8], xmm0
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add rdi, 4
.Lcab88:
	lea r8, [rdi + 4]
	mov qword ptr [rbp - 48], rdi
	cmp r8, rsi
	ja .Lcabb3
	vmovss xmm0, dword ptr [rcx + rdx + 350468]
	mov rsi, qword ptr [rbp - 64]
	vmovss dword ptr [rsi + rdi], xmm0
	mov r8, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r8, 4
.Lcabb3:
	lea rdi, [r8 + 4]
	mov qword ptr [rbp - 48], r8
	cmp rdi, rsi
	ja .Lcabdf
	vmovss xmm0, dword ptr [rcx + rdx + 350472]
	mov rsi, qword ptr [rbp - 64]
	vmovss dword ptr [rsi + r8], xmm0
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add rdi, 4
.Lcabdf:
	lea r8, [rdi + 4]
	mov qword ptr [rbp - 48], rdi
	cmp r8, rsi
	ja .Lcac0a
	vmovss xmm0, dword ptr [rcx + rdx + 350476]
	mov rsi, qword ptr [rbp - 64]
	vmovss dword ptr [rsi + rdi], xmm0
	mov r8, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r8, 4
.Lcac0a:
	lea r9, [r8 + 4]
	mov qword ptr [rbp - 48], r8
	cmp r9, rsi
	ja .Lcac36
	vmovss xmm0, dword ptr [rcx + rdx + 350480]
	mov rsi, qword ptr [rbp - 64]
	vmovss dword ptr [rsi + r8], xmm0
	mov r9, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	add r9, 4
.Lcac36:
	lea rdi, [r9 + 1]
	mov qword ptr [rbp - 48], r9
	cmp rdi, rsi
	ja .Lca990
	movzx esi, byte ptr [rcx + rdx + 350484]
	mov rdi, qword ptr [rbp - 64]
	mov byte ptr [rdi + r9], sil
	mov rdi, qword ptr [rbp - 48]
	inc rdi
	jmp .Lca990
	mov rsi, qword ptr [rbp - 48]
	mov rcx, qword ptr [rip + realtime_join_name_v1003]
	lea rdx, [rsi + 4]
	cmp rdx, rax
	ja .Lcac8a
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + rsi], ecx
	mov rdx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rdx, 4
.Lcac8a:
	lea rsi, [rdx + 4]
	mov qword ptr [rbp - 48], rdx
	cmp rsi, rax
	ja .Lcacae
	mov rax, qword ptr [rbp - 64]
	shr rcx, 32
	mov dword ptr [rax + rdx], ecx
	mov rsi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	add rsi, 4
.Lcacae:
	mov rcx, qword ptr [rip + data_4f4bb20]
	lea rdx, [rsi + 4]
	mov qword ptr [rbp - 48], rsi
	cmp rdx, rax
	ja .Lca87e
	jmp .Lca86b
	int3
	int3
	int3
	int3
	int3
	.size build_realtime_packet_c9790, . - build_realtime_packet_c9790
.endif

// Serialises one event according to its type.
.ifndef FROM_C_encode_realtime_event_cacd0
	.section .text.encode_realtime_event_cacd0,"ax",@progbits
	.globl encode_realtime_event_cacd0
	.type encode_realtime_event_cacd0,@function
encode_realtime_event_cacd0:
	mov rdx, qword ptr [rdi + 16]
	movzx r8d, byte ptr [rsi]
	lea rax, [rdx + 1]
	movzx ecx, r8b
	cmp rax, qword ptr [rdi + 8]
	ja .Lcacf4
	mov rax, qword ptr [rdi]
	mov byte ptr [rax + rdx], r8b
	mov rax, qword ptr [rdi + 16]
	inc rax
.Lcacf4:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	dec ecx
	mov qword ptr [rdi + 16], rax
	cmp ecx, 26
	ja .Lcb71d
	lea rdx, [rip + jpt_CAD18]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	lea rcx, [rax + 1]
	cmp rcx, qword ptr [rdi + 8]
	ja .Lcb719
	movzx ecx, byte ptr [rsi + 8]
.Lcad2c:
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	jmp .Lcb70d
	mov r8, qword ptr [rdi + 8]
	lea rdx, [rax + 1]
	cmp rdx, r8
	ja .Lcad59
	movzx ecx, byte ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rdx, qword ptr [rdi + 16]
	mov r8, qword ptr [rdi + 8]
	inc rdx
.Lcad59:
	lea rcx, [rdx + 1]
	mov qword ptr [rdi + 16], rdx
	cmp rcx, r8
	ja .Lcb719
	movzx eax, byte ptr [rsi + 9]
	jmp .Lcb4ea
	mov rdx, qword ptr [rdi + 8]
	lea rcx, [rax + 2]
	cmp rcx, rdx
	ja .Lcad97
	movzx ecx, word ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov word ptr [rdx + rax], cx
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rcx, 2
.Lcad97:
	mov qword ptr [rdi + 16], rcx
	mov r8d, 64
	lea rax, [rcx + 1]
	movzx r9d, byte ptr [rsi + 10]
	cmp r9b, 64
	cmovb r8d, r9d
	cmp rax, rdx
	ja .Lcadc5
	mov rax, qword ptr [rdi]
	mov byte ptr [rax + rcx], r8b
	mov rax, qword ptr [rdi + 16]
	inc rax
.Lcadc5:
	mov qword ptr [rdi + 16], rax
	test r9b, r9b
	je .Lcb71d
	movzx ecx, r8b
	xor edx, edx
	jmp .Lcadf0
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lcade0:
	inc rdx
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	je .Lcb71d
.Lcadf0:
	mov r9, qword ptr [rdi + 8]
	lea r8, [rax + 4]
	cmp r8, r9
	ja .Lcae15
	mov r8d, dword ptr [rsi + 8*rdx + 12]
	mov r9, qword ptr [rdi]
	mov dword ptr [r9 + rax], r8d
	mov r8, qword ptr [rdi + 16]
	mov r9, qword ptr [rdi + 8]
	add r8, 4
.Lcae15:
	lea rax, [r8 + 4]
	mov qword ptr [rdi + 16], r8
	cmp rax, r9
	ja .Lcade0
	mov eax, dword ptr [rsi + 8*rdx + 16]
	mov r9, qword ptr [rdi]
	mov dword ptr [r9 + r8], eax
	mov rax, qword ptr [rdi + 16]
	add rax, 4
	jmp .Lcade0
	mov rdx, qword ptr [rdi + 8]
	lea rcx, [rax + 1]
	cmp rcx, rdx
	ja .Lcae59
	movzx ecx, byte ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rcx
.Lcae59:
	lea rax, [rcx + 4]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .Lcae7b
	mov eax, dword ptr [rsi + 12]
	mov rdx, qword ptr [rdi]
	mov dword ptr [rdx + rcx], eax
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rax, 4
.Lcae7b:
	lea rcx, [rax + 4]
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	ja .Lcaea1
	vmovss xmm0, dword ptr [rsi + 16]
	mov rcx, qword ptr [rdi]
	vmovss dword ptr [rcx + rax], xmm0
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rcx, 4
.Lcaea1:
	lea rax, [rcx + 4]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .Lcaec7
	vmovss xmm0, dword ptr [rsi + 20]
	mov rax, qword ptr [rdi]
	vmovss dword ptr [rax + rcx], xmm0
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rax, 4
.Lcaec7:
	lea r8, [rax + 4]
	mov qword ptr [rdi + 16], rax
	cmp r8, rdx
	ja .Lcaeed
	vmovss xmm0, dword ptr [rsi + 24]
	mov rcx, qword ptr [rdi]
	vmovss dword ptr [rcx + rax], xmm0
	mov r8, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add r8, 4
.Lcaeed:
	lea rcx, [r8 + 1]
	mov qword ptr [rdi + 16], r8
	cmp rcx, rdx
	ja .Lcb719
	movzx eax, byte ptr [rsi + 28]
	jmp .Lcb706
	lea rcx, [rax + 1]
	cmp rcx, qword ptr [rdi + 8]
	ja .Lcaf22
	movzx ecx, byte ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	inc rcx
.Lcaf22:
	mov qword ptr [rdi + 16], rcx
	mov ebx, 24
	movzx eax, byte ptr [rsi + 9]
	add rsi, 10
	cmp rax, 24
	cmovb rbx, rax
	jbe .Lcb2d0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lcaf50:
	cmp byte ptr [rsi + rbx], -65
	jg .Lcb2d0
	dec rbx
	je .Lcb2d0
	cmp rbx, rax
	jb .Lcaf50
	jmp .Lcb2d0
	mov rdx, qword ptr [rdi + 8]
	lea rcx, [rax + 1]
	cmp rcx, rdx
	ja .Lcaf8f
	movzx ecx, byte ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rcx
.Lcaf8f:
	lea rax, [rcx + 1]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .Lcafb1
	movzx eax, byte ptr [rsi + 9]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rcx], al
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rax
.Lcafb1:
	lea rcx, [rax + 1]
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	ja .Lcafd3
	movzx ecx, byte ptr [rsi + 10]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rcx
.Lcafd3:
	lea rax, [rcx + 4]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .Lcaff5
	mov eax, dword ptr [rsi + 12]
	mov rdx, qword ptr [rdi]
	mov dword ptr [rdx + rcx], eax
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rax, 4
.Lcaff5:
	lea r8, [rax + 4]
	mov qword ptr [rdi + 16], rax
	cmp r8, rdx
	ja .Lcb017
	mov ecx, dword ptr [rsi + 16]
	mov rdx, qword ptr [rdi]
	mov dword ptr [rdx + rax], ecx
	mov r8, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add r8, 4
.Lcb017:
	lea rcx, [r8 + 4]
	mov qword ptr [rdi + 16], r8
	cmp rcx, rdx
	ja .Lcb719
	mov eax, dword ptr [rsi + 20]
	jmp .Lcb0f1
	lea rcx, [rax + 1]
	cmp rcx, qword ptr [rdi + 8]
	ja .Lcb04b
	movzx ecx, byte ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	inc rcx
.Lcb04b:
	lea rax, [rsi + 16]
	mov r14, rsi
	mov qword ptr [rdi + 16], rcx
	mov rbx, rdi
	mov rsi, rax
	call encode_vector_fields_cb7f0
	mov rsi, qword ptr [rbx + 16]
	mov rdx, qword ptr [rbx + 8]
	mov rax, r14
	mov rdi, rbx
	lea rcx, [rsi + 4]
	cmp rcx, rdx
	ja .Lcb091
	vmovss xmm0, dword ptr [rax + 40]
	mov rcx, qword ptr [rdi]
	vmovss dword ptr [rcx + rsi], xmm0
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rcx, 4
.Lcb091:
	lea rsi, [rcx + 4]
	mov qword ptr [rdi + 16], rcx
	cmp rsi, rdx
	ja .Lcb0b7
	vmovss xmm0, dword ptr [rax + 44]
	mov rdx, qword ptr [rdi]
	vmovss dword ptr [rdx + rcx], xmm0
	mov rsi, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rsi, 4
.Lcb0b7:
	lea r8, [rsi + 4]
	mov qword ptr [rdi + 16], rsi
	cmp r8, rdx
	ja .Lcb0dd
	vmovss xmm0, dword ptr [rax + 48]
	mov rcx, qword ptr [rdi]
	vmovss dword ptr [rcx + rsi], xmm0
	mov r8, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add r8, 4
.Lcb0dd:
	lea rcx, [r8 + 4]
	mov qword ptr [rdi + 16], r8
	cmp rcx, rdx
	ja .Lcb719
	mov eax, dword ptr [rax + 52]
.Lcb0f1:
	mov rcx, qword ptr [rdi]
	mov ebx, 4
	mov dword ptr [rcx + r8], eax
	jmp .Lcb712
	mov r8, qword ptr [rdi + 8]
	lea rdx, [rax + 4]
	cmp rdx, r8
	ja .Lcb124
	mov ecx, dword ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov dword ptr [rdx + rax], ecx
	mov rdx, qword ptr [rdi + 16]
	mov r8, qword ptr [rdi + 8]
	add rdx, 4
.Lcb124:
	lea rcx, [rdx + 4]
	mov qword ptr [rdi + 16], rdx
	cmp rcx, r8
	ja .Lcb719
	vmovss xmm0, dword ptr [rsi + 12]
	mov rax, qword ptr [rdi]
	mov ebx, 4
	vmovss dword ptr [rax + rdx], xmm0
	jmp .Lcb712
	mov rdx, qword ptr [rdi + 8]
	lea rcx, [rax + 1]
	cmp rcx, rdx
	ja .Lcb16e
	movzx ecx, byte ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rcx
.Lcb16e:
	lea rax, [rcx + 1]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .Lcb190
	movzx eax, byte ptr [rsi + 9]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rcx], al
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rax
.Lcb190:
	lea rcx, [rax + 1]
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	ja .Lcb719
	movzx ecx, byte ptr [rsi + 10]
	jmp .Lcad2c
	lea rcx, [rax + 2]
	cmp rcx, qword ptr [rdi + 8]
	ja .Lcb719
	movzx ecx, word ptr [rsi + 8]
	jmp .Lcb276
	lea rcx, [rax + 1]
	cmp rcx, qword ptr [rdi + 8]
	ja .Lcb1dc
	movzx ecx, byte ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	inc rcx
.Lcb1dc:
	mov qword ptr [rdi + 16], rcx
	mov ebx, 24
	movzx eax, byte ptr [rsi + 9]
	add rsi, 10
	cmp rax, 24
	cmovb rbx, rax
	jbe .Lcb2d0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lcb200:
	cmp byte ptr [rsi + rbx], -65
	jg .Lcb2d0
	dec rbx
	je .Lcb2d0
	cmp rbx, rax
	jb .Lcb200
	jmp .Lcb2d0
	mov rdx, qword ptr [rdi + 8]
	lea rcx, [rax + 1]
	cmp rcx, rdx
	ja .Lcb23f
	movzx ecx, byte ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rcx
.Lcb23f:
	lea rax, [rcx + 1]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .Lcb261
	movzx eax, byte ptr [rsi + 9]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rcx], al
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rax
.Lcb261:
	lea rcx, [rax + 2]
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	ja .Lcb719
	movzx ecx, word ptr [rsi + 10]
.Lcb276:
	mov rdx, qword ptr [rdi]
	mov ebx, 2
	mov word ptr [rdx + rax], cx
	jmp .Lcb712
	lea rcx, [rax + 1]
	cmp rcx, qword ptr [rdi + 8]
	ja .Lcb2a2
	movzx ecx, byte ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	inc rcx
.Lcb2a2:
	mov qword ptr [rdi + 16], rcx
	mov ebx, 200
	movzx eax, byte ptr [rsi + 9]
	add rsi, 10
	cmp rax, 200
	cmovb rbx, rax
	jbe .Lcb2d0
	nop
.Lcb2c0:
	cmp byte ptr [rsi + rbx], -65
	jg .Lcb2d0
	dec rbx
	je .Lcb2d0
	cmp rbx, rax
	jb .Lcb2c0
.Lcb2d0:
	mov rdx, qword ptr [rdi + 8]
	lea rax, [rcx + 1]
	cmp rax, rdx
	ja .Lcb2ee
	mov rax, qword ptr [rdi]
	mov byte ptr [rax + rcx], bl
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rax
.Lcb2ee:
	lea rcx, [rax + rbx]
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	jbe .Lcb479
	jmp .Lcb719
	mov rdx, qword ptr [rdi + 8]
	lea rcx, [rax + 1]
	cmp rcx, rdx
	ja .Lcb326
	movzx ecx, byte ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rcx
.Lcb326:
	mov qword ptr [rdi + 16], rcx
	mov r8d, 64
	lea rax, [rcx + 1]
	movzx r9d, byte ptr [rsi + 9]
	cmp r9b, 64
	cmovb r8d, r9d
	cmp rax, rdx
	ja .Lcb354
	mov rax, qword ptr [rdi]
	mov byte ptr [rax + rcx], r8b
	mov rax, qword ptr [rdi + 16]
	inc rax
.Lcb354:
	mov qword ptr [rdi + 16], rax
	test r9b, r9b
	je .Lcb71d
	movzx ecx, r8b
	xor edx, edx
	jmp .Lcb380
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lcb370:
	inc rdx
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	je .Lcb71d
.Lcb380:
	mov r9, qword ptr [rdi + 8]
	lea r8, [rax + 4]
	cmp r8, r9
	ja .Lcb3a5
	mov r8d, dword ptr [rsi + 8*rdx + 12]
	mov r9, qword ptr [rdi]
	mov dword ptr [r9 + rax], r8d
	mov r8, qword ptr [rdi + 16]
	mov r9, qword ptr [rdi + 8]
	add r8, 4
.Lcb3a5:
	lea rax, [r8 + 4]
	mov qword ptr [rdi + 16], r8
	cmp rax, r9
	ja .Lcb370
	mov eax, dword ptr [rsi + 8*rdx + 16]
	mov r9, qword ptr [rdi]
	mov dword ptr [r9 + r8], eax
	mov rax, qword ptr [rdi + 16]
	add rax, 4
	jmp .Lcb370
	mov edx, dword ptr [rsi + 12]
	mov ecx, 480
	lea r8, [rax + 1]
	cmp dx, 480
	cmovb ecx, edx
	mov rdx, qword ptr [rdi + 8]
	cmp r8, rdx
	ja .Lcb3fa
	movzx edx, byte ptr [rsi + 8]
	mov r8, qword ptr [rdi]
	mov byte ptr [r8 + rax], dl
	mov r8, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc r8
.Lcb3fa:
	lea rax, [r8 + 1]
	mov qword ptr [rdi + 16], r8
	cmp rax, rdx
	ja .Lcb41d
	movzx eax, byte ptr [rsi + 9]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + r8], al
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rax
.Lcb41d:
	lea r8, [rax + 1]
	mov qword ptr [rdi + 16], rax
	cmp r8, rdx
	ja .Lcb440
	movzx edx, byte ptr [rsi + 10]
	mov r8, qword ptr [rdi]
	mov byte ptr [r8 + rax], dl
	mov r8, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc r8
.Lcb440:
	lea rax, [r8 + 2]
	mov qword ptr [rdi + 16], r8
	cmp rax, rdx
	ja .Lcb461
	mov rax, qword ptr [rdi]
	mov word ptr [rax + r8], cx
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rax, 2
.Lcb461:
	movzx ebx, cx
	mov qword ptr [rdi + 16], rax
	lea rcx, [rax + rbx]
	cmp rcx, rdx
	ja .Lcb719
	add rsi, 14
.Lcb479:
	add rax, qword ptr [rdi]
	mov r14, rdi
	mov rdx, rbx
	mov rdi, rax
	call qword ptr [rip + memcpy_ptr]
	mov rdi, r14
	jmp .Lcb712
	lea rcx, [rax + 1]
	cmp rcx, qword ptr [rdi + 8]
	ja .Lcb719
	cmp byte ptr [rsi + 8], 0
	mov rcx, qword ptr [rdi]
	setne byte ptr [rcx + rax]
	jmp .Lcb70d
	mov r8, qword ptr [rdi + 8]
	lea rdx, [rax + 2]
	cmp rdx, r8
	ja .Lcb4d5
	movzx ecx, word ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov word ptr [rdx + rax], cx
	mov rdx, qword ptr [rdi + 16]
	mov r8, qword ptr [rdi + 8]
	add rdx, 2
.Lcb4d5:
	lea rcx, [rdx + 1]
	mov qword ptr [rdi + 16], rdx
	cmp rcx, r8
	ja .Lcb719
	movzx eax, byte ptr [rsi + 10]
.Lcb4ea:
	mov rcx, qword ptr [rdi]
	mov byte ptr [rcx + rdx], al
	jmp .Lcb70d
	mov rdx, qword ptr [rdi + 8]
	lea rcx, [rax + 4]
	cmp rcx, rdx
	ja .Lcb517
	mov ecx, dword ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov dword ptr [rdx + rax], ecx
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rcx, 4
.Lcb517:
	lea rax, [rcx + 4]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .Lcb539
	mov eax, dword ptr [rsi + 12]
	mov rdx, qword ptr [rdi]
	mov dword ptr [rdx + rcx], eax
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rax, 4
.Lcb539:
	lea rcx, [rax + 4]
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	ja .Lcb719
	vmovss xmm0, dword ptr [rsi + 16]
	mov rcx, qword ptr [rdi]
	mov ebx, 4
	vmovss dword ptr [rcx + rax], xmm0
	jmp .Lcb712
	mov rdx, qword ptr [rdi + 8]
	lea rcx, [rax + 2]
	cmp rcx, rdx
	ja .Lcb585
	movzx ecx, word ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov word ptr [rdx + rax], cx
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rcx, 2
.Lcb585:
	lea rax, [rcx + 4]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .Lcb5a7
	mov eax, dword ptr [rsi + 12]
	mov rdx, qword ptr [rdi]
	mov dword ptr [rdx + rcx], eax
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rax, 4
.Lcb5a7:
	lea rcx, [rax + 1]
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	ja .Lcb5c9
	movzx ecx, byte ptr [rsi + 16]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rcx
.Lcb5c9:
	lea rax, [rcx + 1]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .Lcb5eb
	movzx eax, byte ptr [rsi + 17]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rcx], al
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rax
.Lcb5eb:
	lea rcx, [rax + 1]
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	ja .Lcb719
	movzx ecx, byte ptr [rsi + 18]
	jmp .Lcad2c
	mov rdx, qword ptr [rdi + 8]
	lea rcx, [rax + 1]
	cmp rcx, rdx
	ja .Lcb627
	movzx ecx, byte ptr [rsi + 8]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rcx
.Lcb627:
	lea rax, [rcx + 2]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .Lcb64b
	movzx eax, word ptr [rsi + 10]
	mov rdx, qword ptr [rdi]
	mov word ptr [rdx + rcx], ax
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	add rax, 2
.Lcb64b:
	lea rcx, [rax + 1]
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	ja .Lcb66d
	movzx ecx, byte ptr [rsi + 12]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rcx
.Lcb66d:
	lea rax, [rcx + 1]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .Lcb68f
	movzx eax, byte ptr [rsi + 13]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rcx], al
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rax
.Lcb68f:
	lea rcx, [rax + 1]
	mov qword ptr [rdi + 16], rax
	cmp rcx, rdx
	ja .Lcb6b1
	movzx ecx, byte ptr [rsi + 14]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov rcx, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rcx
.Lcb6b1:
	lea rax, [rcx + 1]
	mov qword ptr [rdi + 16], rcx
	cmp rax, rdx
	ja .Lcb6d3
	movzx eax, byte ptr [rsi + 15]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rcx], al
	mov rax, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc rax
.Lcb6d3:
	lea r8, [rax + 1]
	mov qword ptr [rdi + 16], rax
	cmp r8, rdx
	ja .Lcb6f5
	movzx ecx, byte ptr [rsi + 16]
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rax], cl
	mov r8, qword ptr [rdi + 16]
	mov rdx, qword ptr [rdi + 8]
	inc r8
.Lcb6f5:
	lea rcx, [r8 + 1]
	mov qword ptr [rdi + 16], r8
	cmp rcx, rdx
	ja .Lcb719
	movzx eax, byte ptr [rsi + 17]
.Lcb706:
	mov rcx, qword ptr [rdi]
	mov byte ptr [rcx + r8], al
.Lcb70d:
	mov ebx, 1
.Lcb712:
	add rbx, qword ptr [rdi + 16]
	mov rcx, rbx
.Lcb719:
	mov qword ptr [rdi + 16], rcx
.Lcb71d:
	pop rbx
	pop r14
	pop rbp
	ret
	mov edx, dword ptr [rsi + 12]
	mov r8, qword ptr [rdi + 8]
	mov ecx, 200
	lea r9, [rax + 1]
	cmp dl, -56
	cmovb ecx, edx
	cmp r9, r8
	ja .Lcb754
	movzx r8d, byte ptr [rsi + 8]
	mov r9, qword ptr [rdi]
	mov byte ptr [r9 + rax], r8b
	mov r9, qword ptr [rdi + 16]
	mov r8, qword ptr [rdi + 8]
	inc r9
.Lcb754:
	lea r10, [r9 + 2]
	mov qword ptr [rdi + 16], r9
	cmp r10, r8
	ja .Lcb779
	movzx eax, word ptr [rsi + 10]
	mov r8, qword ptr [rdi]
	mov word ptr [r8 + r9], ax
	mov r10, qword ptr [rdi + 16]
	mov r8, qword ptr [rdi + 8]
	add r10, 2
.Lcb779:
	lea rax, [r10 + 1]
	mov qword ptr [rdi + 16], r10
	cmp rax, r8
	ja .Lcb794
	mov rax, qword ptr [rdi]
	mov byte ptr [rax + r10], cl
	mov rax, qword ptr [rdi + 16]
	inc rax
.Lcb794:
	mov qword ptr [rdi + 16], rax
	test dl, dl
	je .Lcb71d
	movzx ecx, cl
	xor edx, edx
	jmp .Lcb7c3
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lcb7b0:
	inc rdx
	mov rax, r8
	mov qword ptr [rdi + 16], r8
	cmp rcx, rdx
	je .Lcb71d
.Lcb7c3:
	lea r8, [rax + 4]
	cmp r8, qword ptr [rdi + 8]
	ja .Lcb7b0
	mov r8d, dword ptr [rsi + 4*rdx + 16]
	mov r9, qword ptr [rdi]
	mov dword ptr [r9 + rax], r8d
	mov r8, qword ptr [rdi + 16]
	add r8, 4
	jmp .Lcb7b0
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size encode_realtime_event_cacd0, . - encode_realtime_event_cacd0
.endif

// Appends a group of 32 bit values to a packet.
.ifndef FROM_C_encode_vector_fields_cb7f0
	.section .text.encode_vector_fields_cb7f0,"ax",@progbits
	.globl encode_vector_fields_cb7f0
	.type encode_vector_fields_cb7f0,@function
encode_vector_fields_cb7f0:
	mov r8, qword ptr [rdi + 16]
	mov rcx, qword ptr [rsi]
	mov rax, qword ptr [rdi + 8]
	lea rdx, [r8 + 4]
	cmp rdx, rax
	ja .Lcb817
	mov rax, qword ptr [rdi]
	mov dword ptr [rax + r8], ecx
	mov rdx, qword ptr [rdi + 16]
	mov rax, qword ptr [rdi + 8]
	add rdx, 4
.Lcb817:
	lea r8, [rdx + 4]
	mov qword ptr [rdi + 16], rdx
	cmp r8, rax
	ja .Lcb83a
	mov rax, qword ptr [rdi]
	shr rcx, 32
	mov dword ptr [rax + rdx], ecx
	mov r8, qword ptr [rdi + 16]
	mov rax, qword ptr [rdi + 8]
	add r8, 4
.Lcb83a:
	mov qword ptr [rdi + 16], r8
	lea rdx, [r8 + 4]
	mov rcx, qword ptr [rsi + 8]
	cmp rdx, rax
	ja .Lcb85e
	mov rax, qword ptr [rdi]
	mov dword ptr [rax + r8], ecx
	mov rdx, qword ptr [rdi + 16]
	mov rax, qword ptr [rdi + 8]
	add rdx, 4
.Lcb85e:
	lea r8, [rdx + 4]
	mov qword ptr [rdi + 16], rdx
	cmp r8, rax
	ja .Lcb881
	mov rax, qword ptr [rdi]
	shr rcx, 32
	mov dword ptr [rax + rdx], ecx
	mov r8, qword ptr [rdi + 16]
	mov rax, qword ptr [rdi + 8]
	add r8, 4
.Lcb881:
	mov qword ptr [rdi + 16], r8
	lea rdx, [r8 + 4]
	mov rcx, qword ptr [rsi + 16]
	cmp rdx, rax
	ja .Lcb8a5
	mov rax, qword ptr [rdi]
	mov dword ptr [rax + r8], ecx
	mov rdx, qword ptr [rdi + 16]
	mov rax, qword ptr [rdi + 8]
	add rdx, 4
.Lcb8a5:
	lea rsi, [rdx + 4]
	mov qword ptr [rdi + 16], rdx
	cmp rsi, rax
	ja .Lcb8c4
	mov rax, qword ptr [rdi]
	shr rcx, 32
	mov dword ptr [rax + rdx], ecx
	mov rsi, qword ptr [rdi + 16]
	add rsi, 4
.Lcb8c4:
	mov qword ptr [rdi + 16], rsi
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size encode_vector_fields_cb7f0, . - encode_vector_fields_cb7f0
.endif

// Serialises one entity's state in compact form.
.ifndef FROM_C_encode_entity_state_cb8d0
	.section .text.encode_entity_state_cb8d0,"ax",@progbits
	.globl encode_entity_state_cb8d0
	.type encode_entity_state_cb8d0,@function
encode_entity_state_cb8d0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ecx, 4294960894
	and ecx, dword ptr [rsi]
	cmp byte ptr [rsi + 9], 0
	mov r14, rsi
	mov rbx, rdi
	lea eax, [rcx + 2048]
	cmove eax, ecx
	cmp byte ptr [rsi + 7], 0
	je .Lcb920
	xor ecx, ecx
	cmp byte ptr [r14 + 8], 0
	setne cl
	shl ecx, 8
	or eax, ecx
	xor ecx, ecx
	cmp byte ptr [r14 + 138], 0
	setne cl
	shl ecx, 12
	or ecx, eax
	or ecx, 1
	mov eax, ecx
.Lcb920:
	mov rdx, qword ptr [rbx + 16]
	lea rcx, [rdx + 2]
	cmp rcx, qword ptr [rbx + 8]
	ja .Lcb93d
	mov rcx, qword ptr [rbx]
	mov word ptr [rcx + rdx], ax
	mov rcx, qword ptr [rbx + 16]
	add rcx, 2
.Lcb93d:
	lea rsi, [r14 + 24]
	mov rdi, rbx
	mov qword ptr [rbx + 16], rcx
	call encode_vector_fields_cb7f0
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	lea rcx, [rdx + 4]
	cmp rcx, rax
	ja .Lcb978
	vmovss xmm0, dword ptr [r14 + 48]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rdx], xmm0
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rcx, 4
.Lcb978:
	lea rdx, [rcx + 4]
	mov qword ptr [rbx + 16], rcx
	cmp rdx, rax
	ja .Lcb99f
	vmovss xmm0, dword ptr [r14 + 52]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rcx], xmm0
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rdx, 4
.Lcb99f:
	lea rcx, [rdx + 4]
	mov qword ptr [rbx + 16], rdx
	cmp rcx, rax
	ja .Lcb9c6
	vmovss xmm0, dword ptr [r14 + 56]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rdx], xmm0
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rcx, 4
.Lcb9c6:
	lea rdx, [rcx + 4]
	mov qword ptr [rbx + 16], rcx
	cmp rdx, rax
	ja .Lcb9ed
	vmovss xmm0, dword ptr [r14 + 60]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rcx], xmm0
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rdx, 4
.Lcb9ed:
	lea rcx, [rdx + 1]
	mov qword ptr [rbx + 16], rdx
	cmp rcx, rax
	ja .Lcba10
	movzx eax, byte ptr [r14 + 2]
	mov rcx, qword ptr [rbx]
	mov byte ptr [rcx + rdx], al
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	inc rcx
.Lcba10:
	lea rdx, [rcx + 4]
	mov qword ptr [rbx + 16], rcx
	cmp rdx, rax
	ja .Lcba33
	mov eax, dword ptr [r14 + 12]
	mov rdx, qword ptr [rbx]
	mov dword ptr [rdx + rcx], eax
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rdx, 4
.Lcba33:
	lea rcx, [rdx + 1]
	mov qword ptr [rbx + 16], rdx
	cmp rcx, rax
	ja .Lcba56
	movzx eax, byte ptr [r14 + 3]
	mov rcx, qword ptr [rbx]
	mov byte ptr [rcx + rdx], al
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	inc rcx
.Lcba56:
	lea rdx, [rcx + 1]
	mov qword ptr [rbx + 16], rcx
	cmp rdx, rax
	ja .Lcba79
	movzx eax, byte ptr [r14 + 4]
	mov rdx, qword ptr [rbx]
	mov byte ptr [rdx + rcx], al
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	inc rdx
.Lcba79:
	lea r15, [rdx + 4]
	mov qword ptr [rbx + 16], rdx
	cmp r15, rax
	ja .Lcba98
	mov eax, dword ptr [r14 + 16]
	mov rcx, qword ptr [rbx]
	mov dword ptr [rcx + rdx], eax
	mov r15, qword ptr [rbx + 16]
	add r15, 4
.Lcba98:
	mov qword ptr [rbx + 16], r15
	cmp byte ptr [r14 + 7], 0
	je .Lcbd7e
	mov rax, qword ptr [rbx + 8]
	lea rcx, [r15 + 4]
	cmp rcx, rax
	ja .Lcbacb
	mov eax, dword ptr [r14 + 20]
	mov rcx, qword ptr [rbx]
	mov dword ptr [rcx + r15], eax
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rcx, 4
.Lcbacb:
	lea rdx, [rcx + 1]
	mov qword ptr [rbx + 16], rcx
	cmp rdx, rax
	ja .Lcbaee
	movzx eax, byte ptr [r14 + 5]
	mov rdx, qword ptr [rbx]
	mov byte ptr [rdx + rcx], al
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	inc rdx
.Lcbaee:
	lea rcx, [rdx + 1]
	mov qword ptr [rbx + 16], rdx
	cmp rcx, rax
	ja .Lcbb0d
	movzx eax, byte ptr [r14 + 6]
	mov rcx, qword ptr [rbx]
	mov byte ptr [rcx + rdx], al
	mov rcx, qword ptr [rbx + 16]
	inc rcx
.Lcbb0d:
	lea rsi, [r14 + 64]
	mov rdi, rbx
	mov qword ptr [rbx + 16], rcx
	call encode_vector_fields_cb7f0
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	lea rcx, [rdx + 4]
	cmp rcx, rax
	ja .Lcbb48
	vmovss xmm0, dword ptr [r14 + 88]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rdx], xmm0
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rcx, 4
.Lcbb48:
	lea rdx, [rcx + 4]
	mov qword ptr [rbx + 16], rcx
	cmp rdx, rax
	ja .Lcbb6f
	vmovss xmm0, dword ptr [r14 + 92]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rcx], xmm0
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rdx, 4
.Lcbb6f:
	lea rcx, [rdx + 4]
	mov qword ptr [rbx + 16], rdx
	cmp rcx, rax
	ja .Lcbb96
	vmovss xmm0, dword ptr [r14 + 96]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rdx], xmm0
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rcx, 4
.Lcbb96:
	lea rdx, [rcx + 4]
	mov qword ptr [rbx + 16], rcx
	cmp rdx, rax
	ja .Lcbbbd
	vmovss xmm0, dword ptr [r14 + 100]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rcx], xmm0
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rdx, 4
.Lcbbbd:
	lea rcx, [rdx + 4]
	mov qword ptr [rbx + 16], rdx
	cmp rcx, rax
	ja .Lcbbe4
	vmovss xmm0, dword ptr [r14 + 104]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rdx], xmm0
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rcx, 4
.Lcbbe4:
	lea rdx, [rcx + 4]
	mov qword ptr [rbx + 16], rcx
	cmp rdx, rax
	ja .Lcbc0b
	vmovss xmm0, dword ptr [r14 + 108]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rcx], xmm0
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rdx, 4
.Lcbc0b:
	lea rcx, [rdx + 4]
	mov qword ptr [rbx + 16], rdx
	cmp rcx, rax
	ja .Lcbc32
	vmovss xmm0, dword ptr [r14 + 112]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rdx], xmm0
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rcx, 4
.Lcbc32:
	lea rdx, [rcx + 4]
	mov qword ptr [rbx + 16], rcx
	cmp rdx, rax
	ja .Lcbc59
	vmovss xmm0, dword ptr [r14 + 116]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rcx], xmm0
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rdx, 4
.Lcbc59:
	lea rcx, [rdx + 4]
	mov qword ptr [rbx + 16], rdx
	cmp rcx, rax
	ja .Lcbc80
	vmovss xmm0, dword ptr [r14 + 120]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rdx], xmm0
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rcx, 4
.Lcbc80:
	lea rdx, [rcx + 4]
	mov qword ptr [rbx + 16], rcx
	cmp rdx, rax
	ja .Lcbca7
	vmovss xmm0, dword ptr [r14 + 124]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rcx], xmm0
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rdx, 4
.Lcbca7:
	lea rcx, [rdx + 4]
	mov qword ptr [rbx + 16], rdx
	cmp rcx, rax
	ja .Lcbcd1
	vmovss xmm0, dword ptr [r14 + 128]
	mov rax, qword ptr [rbx]
	vmovss dword ptr [rax + rdx], xmm0
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	add rcx, 4
.Lcbcd1:
	lea rdx, [rcx + 1]
	mov qword ptr [rbx + 16], rcx
	cmp rdx, rax
	ja .Lcbcf7
	movzx eax, byte ptr [r14 + 132]
	mov rdx, qword ptr [rbx]
	mov byte ptr [rdx + rcx], al
	mov rdx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 8]
	inc rdx
.Lcbcf7:
	lea r15, [rdx + 1]
	mov qword ptr [rbx + 16], rdx
	cmp r15, rax
	ja .Lcbd19
	movzx eax, byte ptr [r14 + 133]
	mov rcx, qword ptr [rbx]
	mov byte ptr [rcx + rdx], al
	mov r15, qword ptr [rbx + 16]
	inc r15
.Lcbd19:
	mov qword ptr [rbx + 16], r15
	cmp byte ptr [r14 + 8], 0
	je .Lcbd4b
	lea rax, [r15 + 4]
	cmp rax, qword ptr [rbx + 8]
	ja .Lcbd44
	mov rax, qword ptr [rbx]
	mov ecx, dword ptr [r14 + 134]
	mov dword ptr [rax + r15], ecx
	mov rax, qword ptr [rbx + 16]
	add rax, 4
.Lcbd44:
	mov r15, rax
	mov qword ptr [rbx + 16], rax
.Lcbd4b:
	cmp byte ptr [r14 + 138], 0
	je .Lcbd7e
	lea rax, [r15 + 2]
	cmp rax, qword ptr [rbx + 8]
	ja .Lcbd77
	movzx eax, word ptr [r14 + 140]
	mov rcx, qword ptr [rbx]
	mov word ptr [rcx + r15], ax
	mov rax, qword ptr [rbx + 16]
	add rax, 2
.Lcbd77:
	mov r15, rax
	mov qword ptr [rbx + 16], rax
.Lcbd7e:
	cmp byte ptr [r14 + 9], 0
	je .Lcbeaa
	vmovd xmm0, dword ptr [r14 + 144]
	vmovd eax, xmm0
	and eax, 2147483647
	cmp eax, 2139095039
	jle .Lcbda6
	xor ecx, ecx
	jmp .Lcbe04
.Lcbda6:
	vmovss xmm1, dword ptr [rip + int_aeda20]
	call qword ptr [rip + fmodf_ptr]
	vmovss xmm3, dword ptr [rip + int_aeda20]
	vxorps xmm2, xmm2, xmm2
	vcmpltss xmm2, xmm0, xmm2
	vaddss xmm1, xmm0, xmm3
	vblendvps xmm0, xmm0, xmm1, xmm2
	vbroadcastss xmm1, dword ptr [rip + int_aede0c]
	vbroadcastss xmm2, dword ptr [rip + online_protocol_int_aedc78]
	vdivss xmm0, xmm0, xmm3
	vmulss xmm0, xmm0, dword ptr [rip + online_protocol_int_aedb3c]
	vandps xmm1, xmm0, xmm1
	vorps xmm1, xmm1, xmm2
	vaddss xmm0, xmm0, xmm1
	vroundss xmm0, xmm0, xmm0, 11
	vcvttss2si rcx, xmm0
.Lcbe04:
	lea rax, [r15 + 2]
	cmp rax, qword ptr [rbx + 8]
	ja .Lcbe1e
	mov rax, qword ptr [rbx]
	mov word ptr [rax + r15], cx
	mov rax, qword ptr [rbx + 16]
	add rax, 2
.Lcbe1e:
	mov qword ptr [rbx + 16], rax
	vmovd xmm0, dword ptr [r14 + 148]
	vmovd ecx, xmm0
	and ecx, 2147483647
	cmp ecx, 2139095039
	jle .Lcbe41
	xor ecx, ecx
	jmp .Lcbe8d
.Lcbe41:
	vmovss xmm1, dword ptr [rip + online_protocol_int_aeddcc]
	vbroadcastss xmm2, dword ptr [rip + online_protocol_int_aedc78]
	vmaxss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + online_protocol_int_aede5c]
	vminss xmm0, xmm1, xmm0
	vdivss xmm0, xmm0, xmm1
	vbroadcastss xmm1, dword ptr [rip + int_aede0c]
	vmulss xmm0, xmm0, dword ptr [rip + int_aedbf4]
	vandps xmm1, xmm0, xmm1
	vorps xmm1, xmm1, xmm2
	vaddss xmm0, xmm0, xmm1
	vroundss xmm0, xmm0, xmm0, 11
	vcvttss2si ecx, xmm0
.Lcbe8d:
	lea rdx, [rax + 2]
	cmp rdx, qword ptr [rbx + 8]
	ja .Lcbea6
	mov rdx, qword ptr [rbx]
	mov word ptr [rdx + rax], cx
	mov rdx, qword ptr [rbx + 16]
	add rdx, 2
.Lcbea6:
	mov qword ptr [rbx + 16], rdx
.Lcbeaa:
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
	.size encode_entity_state_cb8d0, . - encode_entity_state_cb8d0
.endif

// Reads a length prefixed UTF-8 string from a packet.
.ifndef FROM_C_decode_packet_string_cc550
	.section .text.decode_packet_string_cc550,"ax",@progbits
	.globl decode_packet_string_cc550
	.type decode_packet_string_cc550,@function
decode_packet_string_cc550:
	cmp dword ptr [rdi + 16], 0
	je .Lcc557
	ret
.Lcc557:
	mov r8, qword ptr [rdi + 8]
	test r8, r8
	je .Lcc58a
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rax, qword ptr [rdi]
	mov r9, rsi
	dec r8
	lea rsi, [rax + 1]
	mov qword ptr [rdi], rsi
	mov qword ptr [rdi + 8], r8
	test rax, rax
	je .Lcc59c
	movzx r14d, byte ptr [rax]
	jmp .Lcc59f
.Lcc58a:
	mov eax, 4294967295
	mov qword ptr [rdi + 16], rax
	mov qword ptr [rdi + 24], 0
	ret
.Lcc59c:
	xor r14d, r14d
.Lcc59f:
	movzx ebx, r14b
	cmp r9, rbx
	jae .Lcc5b9
	mov eax, 4294967290
	lea rcx, [rip + aStringTooLong]
	jmp .Lcc71e
.Lcc5b9:
	sub r8, rbx
	jae .Lcc5d4
	mov eax, 4294967295
	mov qword ptr [rdi + 16], rax
	mov qword ptr [rdi + 24], 0
	jmp .Lcc726
.Lcc5d4:
	lea r9, [rsi + rbx]
	mov qword ptr [rdi], r9
	mov qword ptr [rdi + 8], r8
	test r14b, r14b
	je .Lcc72f
	add rax, 3
	xor r8d, r8d
	jmp .Lcc5fd
.Lcc5f1:
	inc r8
	cmp r8, rbx
	jae .Lcc72f
.Lcc5fd:
	movzx r12d, byte ptr [rsi + r8]
	test r12b, r12b
	jns .Lcc5f1
	lea r10d, [r12 + 62]
	mov r9d, 1
	mov r11d, 191
	mov r15d, 128
	cmp r10b, 30
	jae .Lcc696
.Lcc624:
	mov r12, r8
	not r12
	add r12, rbx
	cmp r12, r9
	jb .Lcc712
	movzx r12d, byte ptr [rsi + r8 + 1]
	cmp r15d, r12d
	ja .Lcc712
	cmp r11d, r12d
	jb .Lcc712
	cmp r10b, 30
	jb .Lcc683
	cmp r9, 3
	mov r10d, 2
	lea r11, [rax + r8]
	cmovae r10, r9
	xor r15d, r15d
	dec r10
	.byte 0x0f,0x1f,0x40,0x00
.Lcc670:
	cmp byte ptr [r11 + r15], -64
	jge .Lcc712
	inc r15
	cmp r10, r15
	jne .Lcc670
.Lcc683:
	lea r8, [r8 + r9 + 1]
	cmp r8, rbx
	jb .Lcc5fd
	jmp .Lcc72f
.Lcc696:
	mov r9d, r12d
	and r9b, -16
	cmp r9b, -32
	jne .Lcc6ca
	mov r9d, 2
	cmp r12d, 224
	je .Lcc6fc
	cmp r12d, 237
	jne .Lcc624
	mov r11d, 159
	jmp .Lcc624
.Lcc6ca:
	lea r9d, [r12 + 16]
	cmp r9b, 4
	ja .Lcc712
	mov r9d, 3
	cmp r12d, 240
	je .Lcc707
	cmp r12d, 244
	jne .Lcc624
	mov r11d, 143
	jmp .Lcc624
.Lcc6fc:
	mov r15d, 160
	jmp .Lcc624
.Lcc707:
	mov r15d, 144
	jmp .Lcc624
.Lcc712:
	mov eax, 4294967290
	lea rcx, [rip + aUtf8]
.Lcc71e:
	mov qword ptr [rdi + 16], rax
	mov qword ptr [rdi + 24], rcx
.Lcc726:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lcc72f:
	mov r15, rdx
	mov rdi, rcx
	mov rdx, rbx
	mov r12, rcx
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [r12 + rbx], 0
	mov byte ptr [r15], r14b
	jmp .Lcc726
	int3
	int3
	int3
	int3
	int3
	.size decode_packet_string_cc550, . - decode_packet_string_cc550
.endif

// Reads a group of 32 and 64 bit values from a packet.
.ifndef FROM_C_decode_packet_value_group_cc750
	.section .text.decode_packet_value_group_cc750,"ax",@progbits
	.globl decode_packet_value_group_cc750
	.type decode_packet_value_group_cc750,@function
decode_packet_value_group_cc750:
	cmp dword ptr [rdi + 16], 0
	je .Lcc75a
	xor ecx, ecx
	jmp .Lcc798
.Lcc75a:
	mov rax, qword ptr [rdi + 8]
	cmp rax, 4
	jae .Lcc768
	xor ecx, ecx
	jmp .Lcc787
.Lcc768:
	mov rdx, qword ptr [rdi]
	lea r8, [rax - 4]
	lea rcx, [rdx + 4]
	mov qword ptr [rdi], rcx
	mov qword ptr [rdi + 8], r8
	test rdx, rdx
	je .Lcc7a8
	mov ecx, dword ptr [rdx]
	cmp r8, 3
	ja .Lcc7b0
.Lcc787:
	mov eax, 4294967295
	mov qword ptr [rdi + 16], rax
	mov qword ptr [rdi + 24], 0
.Lcc798:
	mov qword ptr [rsi], rcx
.Lcc79b:
	xor ecx, ecx
.Lcc79d:
	mov qword ptr [rsi + 8], rcx
.Lcc7a1:
	xor eax, eax
	mov qword ptr [rsi + 16], rax
	ret
.Lcc7a8:
	xor ecx, ecx
	cmp r8, 3
	jbe .Lcc787
.Lcc7b0:
	lea r8, [rdx + 8]
	lea r9, [rax - 8]
	mov qword ptr [rdi], r8
	mov qword ptr [rdi + 8], r9
	mov edx, dword ptr [rdx + 4]
	shl rdx, 32
	or rdx, rcx
	mov qword ptr [rsi], rdx
	cmp r9, 4
	jae .Lcc7e5
	mov eax, 4294967295
	mov qword ptr [rdi + 16], rax
	mov qword ptr [rdi + 24], 0
	jmp .Lcc79b
.Lcc7e5:
	mov rdx, qword ptr [rdi]
	lea r8, [rax - 12]
	lea rcx, [rdx + 4]
	mov qword ptr [rdi], rcx
	mov qword ptr [rdi + 8], r8
	test rdx, rdx
	je .Lcc817
	mov ecx, dword ptr [rdx]
	cmp r8, 3
	ja .Lcc81f
.Lcc804:
	mov eax, 4294967295
	mov qword ptr [rdi + 16], rax
	mov qword ptr [rdi + 24], 0
	jmp .Lcc79d
.Lcc817:
	xor ecx, ecx
	cmp r8, 3
	jbe .Lcc804
.Lcc81f:
	lea r8, [rdx + 8]
	add rax, -16
	mov qword ptr [rdi], r8
	mov qword ptr [rdi + 8], rax
	mov eax, dword ptr [rdx + 4]
	shl rax, 32
	or rax, rcx
	mov qword ptr [rsi + 8], rax
	mov rcx, qword ptr [rdi + 8]
	cmp rcx, 4
	jae .Lcc85c
	mov eax, 4294967295
	mov qword ptr [rdi + 16], rax
	mov qword ptr [rdi + 24], 0
	jmp .Lcc7a1
.Lcc85c:
	mov rdx, qword ptr [rdi]
	lea r8, [rcx - 4]
	lea rax, [rdx + 4]
	mov qword ptr [rdi], rax
	mov qword ptr [rdi + 8], r8
	test rdx, rdx
	je .Lcc877
	mov eax, dword ptr [rdx]
	jmp .Lcc879
.Lcc877:
	xor eax, eax
.Lcc879:
	cmp r8, 4
	jae .Lcc895
	mov ecx, 4294967295
	mov qword ptr [rdi + 16], rcx
	mov qword ptr [rdi + 24], 0
	mov qword ptr [rsi + 16], rax
	ret
.Lcc895:
	lea r8, [rdx + 8]
	add rcx, -8
	mov qword ptr [rdi], r8
	mov qword ptr [rdi + 8], rcx
	mov ecx, dword ptr [rdx + 4]
	shl rcx, 32
	or rax, rcx
	mov qword ptr [rsi + 16], rax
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
	.size decode_packet_value_group_cc750, . - decode_packet_value_group_cc750
.endif

// Reads a counted list of typed values from a packet.
.ifndef FROM_C_decode_packet_value_list_cc8c0
	.section .text.decode_packet_value_list_cc8c0,"ax",@progbits
	.globl decode_packet_value_list_cc8c0
	.type decode_packet_value_list_cc8c0,@function
decode_packet_value_list_cc8c0:
	cmp dword ptr [rdi + 16], 0
	je .Lcc8ca
.Lcc8c6:
	mov byte ptr [rdx], 0
.Lcc8c9:
	ret
.Lcc8ca:
	mov rcx, qword ptr [rdi + 8]
	test rcx, rcx
	je .Lcc9be
	mov rax, qword ptr [rdi]
	dec rcx
	lea r8, [rax + 1]
	mov qword ptr [rdi], r8
	mov qword ptr [rdi + 8], rcx
	test rax, rax
	je .Lcc8c6
	movzx eax, byte ptr [rax]
	mov ecx, 64
	cmp al, 64
	cmovb ecx, eax
	mov byte ptr [rdx], cl
	test al, al
	je .Lcc8c9
	xor eax, eax
	mov ecx, 4294967295
	jmp .Lcc931
.Lcc909:
	mov qword ptr [rdi + 16], rcx
	mov qword ptr [rdi + 24], 0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lcc920:
	mov dword ptr [rsi + 8*rax + 4], r8d
	inc rax
	movzx r8d, byte ptr [rdx]
	cmp rax, r8
	jae .Lcc8c9
.Lcc931:
	cmp dword ptr [rdi + 16], 0
	mov r8d, 0
	jne .Lcc980
	mov r8, qword ptr [rdi + 8]
	cmp r8, 3
	ja .Lcc958
	mov qword ptr [rdi + 16], rcx
	mov qword ptr [rdi + 24], 0
	xor r8d, r8d
	jmp .Lcc980
.Lcc958:
	mov r9, qword ptr [rdi]
	add r8, -4
	lea r10, [r9 + 4]
	mov qword ptr [rdi], r10
	mov qword ptr [rdi + 8], r8
	mov r8d, 0
	test r9, r9
	je .Lcc980
	mov r8d, dword ptr [r9]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lcc980:
	mov dword ptr [rsi + 8*rax], r8d
	xor r8d, r8d
	cmp dword ptr [rdi + 16], 0
	jne .Lcc920
	mov r10, qword ptr [rdi + 8]
	cmp r10, 3
	jbe .Lcc909
	mov r9, qword ptr [rdi]
	add r10, -4
	lea r11, [r9 + 4]
	mov qword ptr [rdi], r11
	mov qword ptr [rdi + 8], r10
	test r9, r9
	je .Lcc920
	mov r8d, dword ptr [r9]
	jmp .Lcc920
.Lcc9be:
	mov eax, 4294967295
	mov qword ptr [rdi + 16], rax
	mov qword ptr [rdi + 24], 0
	jmp .Lcc8c6
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size decode_packet_value_list_cc8c0, . - decode_packet_value_list_cc8c0
.endif

// Unpacks one entity's state from a packet.
.ifndef FROM_C_decode_entity_state_cc9e0
	.section .text.decode_entity_state_cc9e0,"ax",@progbits
	.globl decode_entity_state_cc9e0
	.type decode_entity_state_cc9e0,@function
decode_entity_state_cc9e0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	vxorps xmm0, xmm0, xmm0
	mov rbx, rsi
	mov r14, rdi
	vmovups ymmword ptr [rsi + 120], ymm0
	vmovups ymmword ptr [rsi + 96], ymm0
	vmovups ymmword ptr [rsi + 64], ymm0
	vmovups ymmword ptr [rsi + 32], ymm0
	vmovups ymmword ptr [rsi], ymm0
	cmp dword ptr [rdi + 16], 0
	jne .Lcca4b
	mov rax, qword ptr [r14 + 8]
	cmp rax, 1
	ja .Lcca2f
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .Lcca4b
.Lcca2f:
	mov rcx, qword ptr [r14]
	add rax, -2
	lea rdx, [rcx + 2]
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], rax
	test rcx, rcx
	je .Lcca4b
	movzx eax, word ptr [rcx]
	jmp .Lcca4d
.Lcca4b:
	xor eax, eax
.Lcca4d:
	lea rsi, [rbx + 24]
	mov rdi, r14
	mov word ptr [rbx], ax
	vzeroupper
	call decode_packet_value_group_cc750
	cmp dword ptr [r14 + 16], 0
	jne .Lcca85
	mov rax, qword ptr [r14 + 8]
	cmp rax, 3
	ja .Lccbb6
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
.Lcca85:
	lea rax, [rbx + 52]
	mov dword ptr [rbx + 48], 0
	lea r15, [r14 + 8]
	mov dword ptr [rax], 0
.Lcca9a:
	mov dword ptr [rbx + 56], 0
.Lccaa1:
	mov dword ptr [rbx + 60], 0
.Lccaa8:
	mov byte ptr [rbx + 2], 0
.Lccaac:
	mov dword ptr [rbx + 12], 0
	mov byte ptr [rbx + 3], 0
.Lccab7:
	mov byte ptr [rbx + 4], 0
.Lccabb:
	mov dword ptr [rbx + 16], 0
	movzx eax, word ptr [rbx]
	test al, 1
	je .Lcccc7
	mov byte ptr [rbx + 7], 1
.Lccad1:
	mov dword ptr [rbx + 20], 0
.Lccad8:
	mov byte ptr [rbx + 5], 0
.Lccadc:
	xor eax, eax
.Lccade:
	lea rsi, [rbx + 64]
	mov rdi, r14
	mov byte ptr [rbx + 6], al
	call decode_packet_value_group_cc750
	cmp dword ptr [r14 + 16], 0
	jne .Lccb12
	mov rax, qword ptr [r15]
	cmp rax, 3
	ja .Lccbd3
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
.Lccb12:
	mov dword ptr [rbx + 88], 0
.Lccb19:
	mov dword ptr [rbx + 92], 0
.Lccb20:
	mov dword ptr [rbx + 96], 0
.Lccb27:
	lea rax, [rbx + 104]
	mov dword ptr [rbx + 100], 0
	mov dword ptr [rax], 0
.Lccb38:
	mov dword ptr [rbx + 108], 0
.Lccb3f:
	lea rax, [rbx + 116]
	mov dword ptr [rbx + 112], 0
	mov dword ptr [rax], 0
.Lccb50:
	mov dword ptr [rbx + 120], 0
.Lccb57:
	mov dword ptr [rbx + 124], 0
.Lccb5e:
	mov dword ptr [rbx + 128], 0
.Lccb68:
	mov byte ptr [rbx + 132], 0
.Lccb6f:
	xor ecx, ecx
.Lccb71:
	xor eax, eax
.Lccb73:
	mov byte ptr [rbx + 133], al
	movzx eax, word ptr [rbx]
	test eax, 256
	je .Lccc71
	mov byte ptr [rbx + 8], 1
	test cl, cl
	je .Lccc71
	mov rdx, qword ptr [r15]
	cmp rdx, 3
	ja .Lccc52
	mov ecx, 4294967295
	mov qword ptr [r14 + 16], rcx
	mov qword ptr [r14 + 24], 0
	jmp .Lccc71
.Lccbb6:
	mov rcx, qword ptr [r14]
	add rax, -4
	lea rdx, [rcx + 4]
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], rax
	test rcx, rcx
	je .Lccbf7
	vmovss xmm0, dword ptr [rcx]
	jmp .Lccbfb
.Lccbd3:
	mov rdx, qword ptr [r14]
	lea rcx, [rdx + 4]
	mov qword ptr [r14], rcx
	lea rcx, [rax - 4]
	mov qword ptr [r14 + 8], rcx
	test rdx, rdx
	je .Lccd43
	vmovss xmm0, dword ptr [rdx]
	jmp .Lccd47
.Lccbf7:
	vxorps xmm0, xmm0, xmm0
.Lccbfb:
	vmovss dword ptr [rbx + 48], xmm0
	lea rcx, [rbx + 52]
	lea r15, [r14 + 8]
	mov rax, qword ptr [r14 + 8]
	cmp rax, 3
	ja .Lccc2e
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	mov dword ptr [rcx], 0
	jmp .Lcca9a
.Lccc2e:
	mov rsi, qword ptr [r14]
	lea rdx, [rsi + 4]
	mov qword ptr [r14], rdx
	lea rdx, [rax - 4]
	mov qword ptr [r14 + 8], rdx
	test rsi, rsi
	je .Lccd8c
	vmovss xmm0, dword ptr [rsi]
	jmp .Lccd90
.Lccc52:
	mov rcx, qword ptr [r14]
	add rdx, -4
	lea rsi, [rcx + 4]
	mov qword ptr [r14], rsi
	mov qword ptr [r14 + 8], rdx
	test rcx, rcx
	je .Lccc71
	mov ecx, dword ptr [rcx]
	mov dword ptr [rbx + 134], ecx
.Lccc71:
	test eax, 4096
	je .Lcccc7
	mov byte ptr [rbx + 138], 1
	cmp dword ptr [r14 + 16], 0
	jne .Lcccbe
	mov rcx, qword ptr [r15]
	cmp rcx, 1
	ja .Lccca2
	mov ecx, 4294967295
	mov qword ptr [r14 + 16], rcx
	mov qword ptr [r14 + 24], 0
	jmp .Lcccbe
.Lccca2:
	mov rdx, qword ptr [r14]
	add rcx, -2
	lea rsi, [rdx + 2]
	mov qword ptr [r14], rsi
	mov qword ptr [r14 + 8], rcx
	test rdx, rdx
	je .Lcccbe
	movzx ecx, word ptr [rdx]
	jmp .Lcccc0
.Lcccbe:
	xor ecx, ecx
.Lcccc0:
	mov word ptr [rbx + 140], cx
.Lcccc7:
	test eax, 2048
	je .Lcce5d
	cmp dword ptr [r14 + 16], 0
	vxorps xmm0, xmm0, xmm0
	je .Lccce4
	xor ecx, ecx
	jmp .Lcce07
.Lccce4:
	mov rdx, qword ptr [r15]
	cmp rdx, 1
	ja .Lccd05
	mov ecx, 4294967295
	mov qword ptr [r14 + 16], rcx
	mov qword ptr [r14 + 24], 0
	xor ecx, ecx
	jmp .Lcce07
.Lccd05:
	mov rsi, qword ptr [r14]
	lea rdi, [rdx - 2]
	lea rcx, [rsi + 2]
	mov qword ptr [r14], rcx
	mov qword ptr [r14 + 8], rdi
	test rsi, rsi
	je .Lccdd4
	movzx ecx, word ptr [rsi]
	cmp rdi, 1
	ja .Lccde0
.Lccd2d:
	mov edx, 4294967295
	mov qword ptr [r14 + 16], rdx
	mov qword ptr [r14 + 24], 0
	jmp .Lcce07
.Lccd43:
	vxorps xmm0, xmm0, xmm0
.Lccd47:
	vmovss dword ptr [rbx + 88], xmm0
	cmp rcx, 4
	jae .Lccd68
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .Lccb19
.Lccd68:
	mov rdx, qword ptr [r14]
	lea rcx, [rdx + 4]
	mov qword ptr [r14], rcx
	lea rcx, [rax - 8]
	mov qword ptr [r14 + 8], rcx
	test rdx, rdx
	je .Lcce70
	vmovss xmm0, dword ptr [rdx]
	jmp .Lcce74
.Lccd8c:
	vxorps xmm0, xmm0, xmm0
.Lccd90:
	vmovss dword ptr [rcx], xmm0
	cmp rdx, 4
	jae .Lccdb0
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .Lcca9a
.Lccdb0:
	mov rdx, qword ptr [r14]
	lea rcx, [rdx + 4]
	mov qword ptr [r14], rcx
	lea rcx, [rax - 8]
	mov qword ptr [r14 + 8], rcx
	test rdx, rdx
	je .Lcceb2
	vmovss xmm0, dword ptr [rdx]
	jmp .Lcceb6
.Lccdd4:
	xor ecx, ecx
	cmp rdi, 1
	jbe .Lccd2d
.Lccde0:
	lea rdi, [rsi + 4]
	add rdx, -4
	mov qword ptr [r14], rdi
	mov qword ptr [r14 + 8], rdx
	movzx edx, word ptr [rsi + 2]
	mov esi, 32769
	cmp dx, 32770
	cmovge esi, edx
	movsx edx, si
	vcvtsi2ss xmm0, xmm15, edx
.Lcce07:
	movzx ecx, cx
	vmovss xmm3, dword ptr [rip + int_aee0fc]
	mov byte ptr [rbx + 9], 1
	vcvtsi2ss xmm1, xmm15, ecx
	vdivss xmm0, xmm0, dword ptr [rip + int_aedbf4]
	vmulss xmm1, xmm1, dword ptr [rip + online_protocol_int_aeda78]
	vmulss xmm1, xmm1, dword ptr [rip + int_aeda20]
	vaddss xmm2, xmm1, dword ptr [rip + int_aee04c]
	vmulss xmm0, xmm0, dword ptr [rip + online_protocol_int_aede5c]
	vcmpltss xmm3, xmm3, xmm1
	vblendvps xmm1, xmm1, xmm2, xmm3
	vmovss dword ptr [rbx + 144], xmm1
	vmovss dword ptr [rbx + 148], xmm0
.Lcce5d:
	and eax, 59135
	mov word ptr [rbx], ax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lcce70:
	vxorps xmm0, xmm0, xmm0
.Lcce74:
	vmovss dword ptr [rbx + 92], xmm0
	cmp rcx, 4
	jae .Lcce95
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .Lccb20
.Lcce95:
	mov rdx, qword ptr [r14]
	lea rcx, [rdx + 4]
	mov qword ptr [r14], rcx
	lea rcx, [rax - 12]
	mov qword ptr [r14 + 8], rcx
	test rdx, rdx
	je .Lccef4
	vmovss xmm0, dword ptr [rdx]
	jmp .Lccef8
.Lcceb2:
	vxorps xmm0, xmm0, xmm0
.Lcceb6:
	vmovss dword ptr [rbx + 56], xmm0
	cmp rcx, 4
	jae .Lcced7
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .Lccaa1
.Lcced7:
	mov rdx, qword ptr [r14]
	lea rcx, [rdx + 4]
	mov qword ptr [r14], rcx
	lea rcx, [rax - 12]
	mov qword ptr [r14 + 8], rcx
	test rdx, rdx
	je .Lccf3d
	vmovss xmm0, dword ptr [rdx]
	jmp .Lccf41
.Lccef4:
	vxorps xmm0, xmm0, xmm0
.Lccef8:
	vmovss dword ptr [rbx + 96], xmm0
	cmp rcx, 4
	jae .Lccf19
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .Lccb27
.Lccf19:
	mov rcx, qword ptr [r14]
	lea rdx, [rcx + 4]
	mov qword ptr [r14], rdx
	lea rdx, [rax - 16]
	mov qword ptr [r14 + 8], rdx
	test rcx, rcx
	je .Lccfed
	vmovss xmm0, dword ptr [rcx]
	jmp .Lccff1
.Lccf3d:
	vxorps xmm0, xmm0, xmm0
.Lccf41:
	vmovss dword ptr [rbx + 60], xmm0
	test rcx, rcx
	je .Lccf92
	mov rcx, qword ptr [r14]
	add rax, -13
	lea rdx, [rcx + 1]
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], rax
	test rcx, rcx
	je .Lccfa8
	movzx eax, byte ptr [rcx]
	mov byte ptr [rbx + 2], al
	cmp al, 6
	jbe .Lccfac
	mov eax, 4294967290
	lea rcx, [rip + aMove]
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], rcx
	mov dword ptr [rbx + 12], 0
	mov word ptr [rbx + 3], 0
	jmp .Lccabb
.Lccf92:
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .Lccaa8
.Lccfa8:
	mov byte ptr [rbx + 2], 0
.Lccfac:
	mov rax, qword ptr [r15]
	cmp rax, 3
	ja .Lccfcb
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .Lccaac
.Lccfcb:
	mov rcx, qword ptr [r14]
	lea rdx, [rcx + 4]
	mov qword ptr [r14], rdx
	lea rdx, [rax - 4]
	mov qword ptr [r14 + 8], rdx
	test rcx, rcx
	je .Lcd07a
	mov esi, dword ptr [rcx]
	jmp .Lcd07c
.Lccfed:
	vxorps xmm0, xmm0, xmm0
.Lccff1:
	lea rcx, [rbx + 104]
	vmovss dword ptr [rbx + 100], xmm0
	cmp rdx, 3
	ja .Lcd01c
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	mov dword ptr [rcx], 0
	jmp .Lccb38
.Lcd01c:
	mov rsi, qword ptr [r14]
	lea rdx, [rsi + 4]
	mov qword ptr [r14], rdx
	lea rdx, [rax - 20]
	mov qword ptr [r14 + 8], rdx
	test rsi, rsi
	je .Lcd039
	vmovss xmm0, dword ptr [rsi]
	jmp .Lcd03d
.Lcd039:
	vxorps xmm0, xmm0, xmm0
.Lcd03d:
	vmovss dword ptr [rcx], xmm0
	cmp rdx, 4
	jae .Lcd05d
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .Lccb38
.Lcd05d:
	mov rdx, qword ptr [r14]
	lea rcx, [rdx + 4]
	mov qword ptr [r14], rcx
	lea rcx, [rax - 24]
	mov qword ptr [r14 + 8], rcx
	test rdx, rdx
	je .Lcd0ed
	vmovss xmm0, dword ptr [rdx]
	jmp .Lcd0f1
.Lcd07a:
	xor esi, esi
.Lcd07c:
	mov dword ptr [rbx + 12], esi
	test rdx, rdx
	je .Lcd0bb
	mov rsi, rax
	lea rdx, [rcx + 5]
	add rsi, -5
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], rsi
	movzx ecx, byte ptr [rcx + 4]
	mov byte ptr [rbx + 3], cl
	je .Lcd0d7
	mov rcx, qword ptr [r14]
	lea rdx, [rcx + 1]
	mov qword ptr [r14], rdx
	lea rdx, [rax - 6]
	mov qword ptr [r14 + 8], rdx
	test rcx, rcx
	je .Lcd12f
	movzx esi, byte ptr [rcx]
	jmp .Lcd131
.Lcd0bb:
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	mov word ptr [rbx + 3], 0
	jmp .Lccabb
.Lcd0d7:
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .Lccab7
.Lcd0ed:
	vxorps xmm0, xmm0, xmm0
.Lcd0f1:
	vmovss dword ptr [rbx + 108], xmm0
	cmp rcx, 4
	jae .Lcd112
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .Lccb3f
.Lcd112:
	mov rcx, qword ptr [r14]
	lea rdx, [rcx + 4]
	mov qword ptr [r14], rdx
	lea rdx, [rax - 28]
	mov qword ptr [r14 + 8], rdx
	test rcx, rcx
	je .Lcd198
	vmovss xmm0, dword ptr [rcx]
	jmp .Lcd19c
.Lcd12f:
	xor esi, esi
.Lcd131:
	mov byte ptr [rbx + 4], sil
	cmp rdx, 3
	ja .Lcd151
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .Lccabb
.Lcd151:
	lea rdx, [rcx + 5]
	add rax, -10
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], rax
	mov eax, dword ptr [rcx + 1]
	mov dword ptr [rbx + 16], eax
	movzx eax, word ptr [rbx]
	test al, 1
	je .Lcccc7
	mov byte ptr [rbx + 7], 1
	mov rax, qword ptr [r15]
	cmp rax, 3
	ja .Lcd225
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .Lccad1
.Lcd198:
	vxorps xmm0, xmm0, xmm0
.Lcd19c:
	lea rcx, [rbx + 116]
	vmovss dword ptr [rbx + 112], xmm0
	cmp rdx, 3
	ja .Lcd1c7
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	mov dword ptr [rcx], 0
	jmp .Lccb50
.Lcd1c7:
	mov rsi, qword ptr [r14]
	lea rdx, [rsi + 4]
	mov qword ptr [r14], rdx
	lea rdx, [rax - 32]
	mov qword ptr [r14 + 8], rdx
	test rsi, rsi
	je .Lcd1e4
	vmovss xmm0, dword ptr [rsi]
	jmp .Lcd1e8
.Lcd1e4:
	vxorps xmm0, xmm0, xmm0
.Lcd1e8:
	vmovss dword ptr [rcx], xmm0
	cmp rdx, 4
	jae .Lcd208
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .Lccb50
.Lcd208:
	mov rdx, qword ptr [r14]
	lea rcx, [rdx + 4]
	mov qword ptr [r14], rcx
	lea rcx, [rax - 36]
	mov qword ptr [r14 + 8], rcx
	test rdx, rdx
	je .Lcd240
	vmovss xmm0, dword ptr [rdx]
	jmp .Lcd244
.Lcd225:
	mov rcx, qword ptr [r14]
	lea rdx, [rcx + 4]
	mov qword ptr [r14], rdx
	lea rdx, [rax - 4]
	mov qword ptr [r14 + 8], rdx
	test rcx, rcx
	je .Lcd282
	mov esi, dword ptr [rcx]
	jmp .Lcd284
.Lcd240:
	vxorps xmm0, xmm0, xmm0
.Lcd244:
	vmovss dword ptr [rbx + 120], xmm0
	cmp rcx, 4
	jae .Lcd265
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .Lccb57
.Lcd265:
	mov rdx, qword ptr [r14]
	lea rcx, [rdx + 4]
	mov qword ptr [r14], rcx
	lea rcx, [rax - 40]
	mov qword ptr [r14 + 8], rcx
	test rdx, rdx
	je .Lcd2e0
	vmovss xmm0, dword ptr [rdx]
	jmp .Lcd2e4
.Lcd282:
	xor esi, esi
.Lcd284:
	mov dword ptr [rbx + 20], esi
	test rdx, rdx
	je .Lcd2ca
	mov rsi, rax
	lea rdx, [rcx + 5]
	add rsi, -5
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], rsi
	movzx ecx, byte ptr [rcx + 4]
	mov byte ptr [rbx + 5], cl
	je .Lcd322
	mov rcx, qword ptr [r14]
	add rax, -6
	lea rdx, [rcx + 1]
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], rax
	test rcx, rcx
	je .Lccadc
	movzx eax, byte ptr [rcx]
	jmp .Lccade
.Lcd2ca:
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .Lccad8
.Lcd2e0:
	vxorps xmm0, xmm0, xmm0
.Lcd2e4:
	vmovss dword ptr [rbx + 124], xmm0
	cmp rcx, 3
	ja .Lcd305
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .Lccb5e
.Lcd305:
	mov rcx, qword ptr [r14]
	lea rdx, [rcx + 4]
	mov qword ptr [r14], rdx
	lea rdx, [rax - 44]
	mov qword ptr [r14 + 8], rdx
	test rcx, rcx
	je .Lcd338
	vmovss xmm0, dword ptr [rcx]
	jmp .Lcd33c
.Lcd322:
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .Lccadc
.Lcd338:
	vxorps xmm0, xmm0, xmm0
.Lcd33c:
	vmovss dword ptr [rbx + 128], xmm0
	test rdx, rdx
	je .Lcd38c
	mov rsi, rax
	lea rdx, [rcx + 5]
	add rsi, -45
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], rsi
	movzx ecx, byte ptr [rcx + 4]
	mov byte ptr [rbx + 132], cl
	je .Lcd3a2
	mov rdx, qword ptr [r14]
	add rax, -46
	lea rcx, [rdx + 1]
	mov qword ptr [r14], rcx
	mov cl, 1
	mov qword ptr [r14 + 8], rax
	test rdx, rdx
	je .Lccb71
	movzx eax, byte ptr [rdx]
	jmp .Lccb73
.Lcd38c:
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .Lccb68
.Lcd3a2:
	mov eax, 4294967295
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], 0
	jmp .Lccb6f
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size decode_entity_state_cc9e0, . - decode_entity_state_cc9e0
.endif

// Builds and sends the first realtime packet with the player's name and look.
.ifndef FROM_C_send_realtime_join_packet_cd3c0
	.section .text.send_realtime_join_packet_cd3c0,"ax",@progbits
	.globl send_realtime_join_packet_cd3c0
	.type send_realtime_join_packet_cd3c0,@function
send_realtime_join_packet_cd3c0:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 112
	lea rdi, [rip + keepalive_packet_buffer_v1003]
	mov edx, 13464
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov byte ptr [rip + data_4f4a184], 1
	lea r14, [rip + clock_sample_table_v1003]
	mov ebx, 24
	movzx eax, byte ptr [rip + realtime_room_name_length_v1003]
	cmp rax, 24
	cmovb rbx, rax
	jbe .Lcd422
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lcd410:
	cmp byte ptr [rbx + r14 + 26], -65
	jg .Lcd422
	dec rbx
	je .Lcd422
	cmp rbx, rax
	jb .Lcd410
.Lcd422:
	lea rdi, [rip + online_protocol_data_4f4bb19]
	lea rsi, [rip + block_4ef626a]
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbx + r14 + 350409], 0
	mov byte ptr [rip + realtime_join_name_v1003], bl
	cmp byte ptr [rip + online_protocol_byte_4ef62f3], 0
	je .Lcd4ad
	vmovaps ymm0, ymmword ptr [rip + block_ae98e0]
	movzx edx, byte ptr [rip + byte_4ef6269]
	lea rbx, [rbp - 128]
	lea rsi, [rip + online_protocol_data_4ef6283]
	mov qword ptr [rbp - 128], 0
	mov dword ptr [rbp - 24], 0
	mov rdi, rbx
	vmovups ymmword ptr [rbp - 120], ymm0
	vzeroupper
	call update_sha256_836a0
	lea rsi, [rip + online_protocol_block_4ef63bd]
	mov edx, 16
	mov rdi, rbx
	call update_sha256_836a0
	lea rsi, [rip + online_protocol_data_4f4bb32]
	mov rdi, rbx
	call finish_sha256_839d0
.Lcd4ad:
	movzx eax, word ptr [rip + online_protocol_data_4ef62c8]
	lea rdi, [rip + realtime_send_buffer_v1003]
	lea rdx, [rbp - 128]
	mov esi, 1172
	mov word ptr [rip + online_protocol_data_4f4bb56], ax
	mov eax, dword ptr [rip + online_protocol_data_4ef62c4]
	mov dword ptr [rip + online_protocol_data_4f4bb52], eax
	vmovups ymm0, ymmword ptr [rip + block_4ef62ca]
	vmovups ymmword ptr [rip + online_protocol_data_4f4bb58], ymm0
	vzeroupper
	call build_realtime_packet_c9790
	test eax, eax
	js .Lcd519
	mov rcx, qword ptr [rip + realtime_send_function_v1003]
	test rcx, rcx
	je .Lcd520
	mov rdi, qword ptr [rip + realtime_send_context_v1003]
	lea rsi, [rip + realtime_send_buffer_v1003]
	mov edx, eax
	add rsp, 112
	pop rbx
	pop r14
	pop rbp
	jmp rcx
.Lcd519:
	inc qword ptr [rip + realtime_change_count_v1003]
.Lcd520:
	add rsp, 112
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
	.size send_realtime_join_packet_cd3c0, . - send_realtime_join_packet_cd3c0
.endif

// Copies received text into a fixed field, dropping bad characters.
.ifndef FROM_C_sanitize_chat_name_cdd90
	.section .text.sanitize_chat_name_cdd90,"ax",@progbits
	.globl sanitize_chat_name_cdd90
	.type sanitize_chat_name_cdd90,@function
sanitize_chat_name_cdd90:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rdi + 128], ymm0
	vmovups ymmword ptr [rdi + 96], ymm0
	vmovups ymmword ptr [rdi + 64], ymm0
	vmovups ymmword ptr [rdi + 32], ymm0
	vmovups ymmword ptr [rdi], ymm0
	test edx, edx
	jle .Lcdf70
	mov r12, rsi
	xor eax, eax
	xor r13d, r13d
	xor r14d, r14d
	mov qword ptr [rbp - 56], rdi
	mov dword ptr [rbp - 44], edx
	jmp .Lcddf1
	.byte 0x0f,0x1f,0x40,0x00
.Lcdde0:
	mov r15d, eax
.Lcdde3:
	mov eax, r15d
	mov r13d, ecx
	cmp ecx, edx
	jge .Lcdf82
.Lcddf1:
	movsxd rsi, r13d
	movzx r15d, byte ptr [r12 + rsi]
	test r15b, r15b
	je .Lcdf7f
	cmp r14d, 99
	jg .Lcdf75
	lea rcx, [rsi + 1]
	xor edi, edi
	cmp ecx, edx
	jge .Lcde1b
	movzx edi, byte ptr [r12 + rcx]
.Lcde1b:
	add rsi, r12
	test r15b, r15b
	js .Lcdea0
	mov edi, r15d
	mov ebx, 1
	sub dil, 32
	setne r9b
	cmp dil, 94
	setb dil
	and r15b, 125
	cmp r15b, 60
	setne r10b
	and r10b, dil
	test eax, eax
	setne r8b
	or r8b, r9b
	and r8b, r10b
.Lcde56:
	lea r15d, [rbx + rax]
	cmp r15d, 160
	setge dil
	test r8b, dil
	jne .Lcdf75
	test r8b, r8b
	je .Lcdde0
	movsxd rdi, eax
	add rdi, qword ptr [rbp - 56]
	mov edx, ebx
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov edx, dword ptr [rbp - 44]
	add r13d, ebx
	inc r14d
	mov ecx, r13d
	jmp .Lcdde3
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lcdea0:
	lea r8d, [r15 + 62]
	mov r9d, 2
	cmp r8b, 30
	jb .Lcdee0
	mov r8d, r15d
	mov r9d, 3
	and r8b, -16
	cmp r8b, -32
	je .Lcdee0
	lea r10d, [r15 + 16]
	xor ebx, ebx
	mov r9d, 4
	mov r8d, 0
	cmp r10b, 4
	ja .Lcdeef
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lcdee0:
	lea r8d, [r9 + r13]
	cmp r8d, edx
	jle .Lcdef7
	xor r8d, r8d
	mov ebx, r9d
.Lcdeef:
	cmp r15b, -32
	je .Lcdf25
	jmp .Lcdf31
.Lcdef7:
	mov r10d, r9d
	mov r11d, 2
.Lcdf00:
	movzx r8d, byte ptr [rsi + r11 - 1]
	cmp r8b, -64
	setl r8b
	jge .Lcdf19
	cmp r11, r10
	lea r11, [r11 + 1]
	jb .Lcdf00
.Lcdf19:
	mov edx, dword ptr [rbp - 44]
	mov ebx, r9d
	cmp r15b, -32
	jne .Lcdf31
.Lcdf25:
	cmp edi, 160
	jb .Lcdde0
.Lcdf31:
	cmp r15b, -19
	jne .Lcdf43
	cmp edi, 159
	ja .Lcdde0
.Lcdf43:
	cmp r15b, -16
	jne .Lcdf55
	cmp edi, 144
	jb .Lcdde0
.Lcdf55:
	cmp r15b, -12
	jne .Lcde56
	cmp edi, 143
	ja .Lcdde0
	jmp .Lcde56
.Lcdf70:
	xor r14d, r14d
	jmp .Lcdfb7
.Lcdf75:
	mov r15d, eax
	test r15d, r15d
	jne .Lcdf87
	jmp .Lcdfb7
.Lcdf7f:
	mov r15d, eax
.Lcdf82:
	test r15d, r15d
	je .Lcdfb7
.Lcdf87:
	mov rdx, qword ptr [rbp - 56]
	mov eax, r14d
	movsxd rcx, r15d
	sub eax, r15d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lcdfa0:
	cmp byte ptr [rdx + rcx - 1], 32
	jne .Lcdfb7
	dec r14d
	mov byte ptr [rdx + rcx - 1], 0
	dec rcx
	jne .Lcdfa0
	mov r14d, eax
.Lcdfb7:
	mov eax, r14d
	add rsp, 24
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
	.size sanitize_chat_name_cdd90, . - sanitize_chat_name_cdd90
.endif

// Picks a transport and sends the first handshake packet.
.ifndef FROM_C_send_connect_request_ceaa0
	.section .text.send_connect_request_ceaa0,"ax",@progbits
	.globl send_connect_request_ceaa0
	.type send_connect_request_ceaa0,@function
send_connect_request_ceaa0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	movzx ecx, byte ptr [rip + data_4497a61]
	movzx r14d, byte ptr [rip + online_connect_server_index_v1003]
	mov rbx, rdi
	movzx edx, cl
	bt edx, r14d
	jae .Lceb10
	test dl, 2
	jne .Lceb6b
.Lceace:
	or cl, 2
	cmp dword ptr [rip + has_server_value_changed_v1003], 0
	mov byte ptr [rip + data_4497a61], cl
	jne .Lceaec
	mov eax, dword ptr [rip + connect_expected_server_value_v1003]
	mov dword ptr [rip + connect_reply_server_value_v1003], eax
.Lceaec:
	mov edi, 1
	call start_server_transport_c1cc0
	mov r15d, 1
	test eax, eax
	jne .Lcec12
	movzx ecx, byte ptr [rip + data_4497a61]
	movzx edx, cl
	jmp .Lceb6b
.Lceb10:
	mov eax, 1
	shlx eax, eax, r14d
	or cl, al
	cmp dword ptr [rip + has_server_value_changed_v1003], 0
	mov byte ptr [rip + data_4497a61], cl
	jne .Lceb37
	mov eax, dword ptr [rip + connect_expected_server_value_v1003]
	mov dword ptr [rip + connect_reply_server_value_v1003], eax
.Lceb37:
	mov edi, r14d
	call start_server_transport_c1cc0
	test eax, eax
	je .Lceb58
	mov r15d, 1
	cmp r14d, 1
	jne .Lcebf2
	jmp .Lcec12
.Lceb58:
	movzx ecx, byte ptr [rip + data_4497a61]
	movzx edx, cl
	test dl, 2
	je .Lceace
.Lceb6b:
	test dl, 4
	jne .Lcebac
	or cl, 4
	cmp dword ptr [rip + has_server_value_changed_v1003], 0
	mov byte ptr [rip + data_4497a61], cl
	jne .Lceb8e
	mov eax, dword ptr [rip + connect_expected_server_value_v1003]
	mov dword ptr [rip + connect_reply_server_value_v1003], eax
.Lceb8e:
	mov edi, 2
	mov r14d, 2
	call start_server_transport_c1cc0
	test eax, eax
	jne .Lcebf2
	movzx ecx, byte ptr [rip + data_4497a61]
	movzx edx, cl
.Lcebac:
	xor eax, eax
	test dl, 8
	jne .Lcec7c
	or cl, 8
	cmp dword ptr [rip + has_server_value_changed_v1003], 0
	mov byte ptr [rip + data_4497a61], cl
	jne .Lcebd5
	mov eax, dword ptr [rip + connect_expected_server_value_v1003]
	mov dword ptr [rip + connect_reply_server_value_v1003], eax
.Lcebd5:
	mov edi, 3
	mov r14d, 3
	call start_server_transport_c1cc0
	test eax, eax
	mov eax, 0
	je .Lcec7c
.Lcebf2:
	mov r15d, r14d
	shl r14d, 4
	lea rax, [rip + pointer_a396d0]
	lea rdi, [rip + aVi2getherTryin]
	mov rsi, qword ptr [r14 + rax]
	xor eax, eax
	call log_printf_7eef0
.Lcec12:
	vmovss xmm1, dword ptr [rip + int_aedf08]
	shl r15d, 4
	lea rax, [rip + pointer_a396d0]
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rip + online_connect_packet_v1003]
	lea r8, [rip + online_server_address_v1003]
	mov edx, 96
	xor ecx, ecx
	mov r9d, 16
	movzx eax, word ptr [r15 + rax + 10]
	vmovups xmmword ptr [rip + online_connect_packet_tail_v1003], xmm0
	add rax, rbx
	vmovups xmmword ptr [rip + online_send_sequence_v1003], xmm1
	mov qword ptr [rip + online_connect_sent_at_v1003], rbx
	mov qword ptr [rip + online_next_connect_at_v1003], rax
	mov edi, dword ptr [rip + online_server_socket_v1003]
	call qword ptr [rip + sendto_ptr]
	mov eax, 1
.Lcec7c:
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
	.size send_connect_request_ceaa0, . - send_connect_request_ceaa0
.endif

// Encrypts a message and sends it to the server.
.ifndef FROM_C_send_encrypted_packet_cec90
	.section .text.send_encrypted_packet_cec90,"ax",@progbits
	.globl send_encrypted_packet_cec90
	.type send_encrypted_packet_cec90,@function
send_encrypted_packet_cec90:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1240
	cmp dword ptr [rip + is_online_connected_v1003], 2
	mov ebx, dword ptr [rip + online_server_socket_v1003]
	mov r15d, dword ptr [rip + data_4497b40]
	setne al
	test ebx, ebx
	sets cl
	or cl, al
	cmp edx, 1177
	setge al
	cmp r15d, 4294967040
	setae r8b
	or r8b, al
	or r8b, cl
	jne .Lceda9
	movzx eax, word ptr [rip + online_session_id_v1003]
	lea r13, [rbp - 1256]
	movsxd r12, edx
	mov byte ptr [rbp - 1264], dil
	inc r15d
	mov r14d, edx
	mov byte ptr [rbp - 1263], 3
	mov rdi, r13
	mov rdx, r12
	mov dword ptr [rip + data_4497b40], r15d
	mov word ptr [rbp - 1262], ax
	mov dword ptr [rbp - 1260], r15d
	call qword ptr [rip + memcpy_ptr]
	mov qword ptr [rbp - 56], 0
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 52], r15d
	lea r15, [rbp - 56]
	lea rdx, [rip + online_send_key_v1003]
	mov rdi, r13
	mov esi, r14d
	lea r12, [rbp + r12 - 1256]
	mov rcx, r15
	mov r13, rdx
	call chacha20_xor_a0a80
	lea rcx, [rbp - 1264]
	mov rdx, r15
	mov rdi, r12
	mov rsi, r13
	mov r8d, 8
	lea r9, [rbp - 1256]
	mov dword ptr [rsp], r14d
	mov r15, rcx
	call poly1305_aead_tag_a0cf0
	add r14d, 24
	lea r8, [rip + online_server_address_v1003]
	mov edi, ebx
	mov rsi, r15
	xor ecx, ecx
	mov r9d, 16
	movsxd rdx, r14d
	call qword ptr [rip + sendto_ptr]
.Lceda9:
	add rsp, 1240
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
	.size send_encrypted_packet_cec90, . - send_encrypted_packet_cec90
.endif

// Checks that a record's length fits its type.
.ifndef FROM_C_is_menu_record_size_valid_d02e0
	.section .text.is_menu_record_size_valid_d02e0,"ax",@progbits
	.globl is_menu_record_size_valid_d02e0
	.type is_menu_record_size_valid_d02e0,@function
is_menu_record_size_valid_d02e0:
	movzx ecx, byte ptr [rdi + 2]
	xor eax, eax
	lea edx, [rcx - 1]
	cmp edx, 67
	ja .Ld0418
	lea r8, [rip + jpt_D0300]
	movsxd rdx, dword ptr [r8 + 4*rdx]
	add rdx, r8
	jmp rdx
	mov eax, 4
	jmp .Ld035d
	cmp esi, 1
	mov edx, 4
	jmp .Ld0355
	xor edx, edx
	cmp esi, 1
	jmp .Ld0355
	cmp esi, 1
	mov edx, 8
	jmp .Ld0355
	mov eax, 20
	jmp .Ld035d
	cmp esi, 1
	mov edx, 12
	jmp .Ld0355
	cmp esi, 1
	mov edx, 68
	jmp .Ld0355
	mov eax, 40
	jmp .Ld035d
	mov eax, 16
	jmp .Ld035d
	cmp esi, 1
	mov edx, 24
.Ld0355:
	mov eax, 65535
	cmove eax, edx
.Ld035d:
	movzx edx, word ptr [rdi]
	cmp eax, 65535
	sete sil
	lea r8d, [rdx - 817]
	cmp r8w, 64727
	setb r8b
	or r8b, sil
	je .Ld0385
	xor eax, eax
	movzx eax, al
	ret
.Ld0385:
	movzx edx, dx
	lea esi, [rcx - 10]
	cmp esi, 14
	ja .Ld03a6
	lea rcx, [rip + jpt_D039E]
	movsxd rsi, dword ptr [rcx + 4*rsi]
	add rsi, rcx
	jmp rsi
	movzx ecx, byte ptr [rdi + 8]
	jmp .Ld03eb
.Ld03a6:
	cmp ecx, 64
	jne .Ld03bb
	movzx ecx, byte ptr [rdi + 8]
	mov esi, 28
	mov edi, 28
	jmp .Ld03f5
.Ld03bb:
	add eax, 8
	cmp eax, edx
	sete al
	movzx eax, al
	ret
	movzx ecx, word ptr [rdi + 10]
	mov edi, 200
	mov esi, 4
	jmp .Ld03f5
	movzx ecx, word ptr [rdi + 10]
	mov edi, 480
	mov esi, 1
	jmp .Ld03f5
	movzx ecx, byte ptr [rdi + 10]
.Ld03eb:
	mov edi, 64
	mov esi, 8
.Ld03f5:
	lea r8d, [rax + 8]
	cmp r8d, edx
	setbe r8b
	cmp ecx, edi
	setbe dil
	imul esi, ecx
	and dil, r8b
	lea eax, [rsi + rax + 8]
	cmp eax, edx
	sete al
	and al, dil
.Ld0418:
	movzx eax, al
	ret
	mov eax, 8
	jmp .Ld035d
	mov eax, 12
	jmp .Ld035d
	.size is_menu_record_size_valid_d02e0, . - is_menu_record_size_valid_d02e0
.endif

// Unsure: sends a server message of type 42.
.ifndef FROM_C_send_packet_type_42_d0430
	.section .text.send_packet_type_42_d0430,"ax",@progbits
	.globl send_packet_type_42_d0430
	.type send_packet_type_42_d0430,@function
send_packet_type_42_d0430:
	mov edi, 42
	jmp send_encrypted_packet_cec90
	int3
	int3
	int3
	int3
	int3
	int3
	.size send_packet_type_42_d0430, . - send_packet_type_42_d0430
.endif

// Handles join, leave, refusal and role messages of the realtime session.
.ifndef FROM_C_handle_realtime_server_event_d0440
	.section .text.handle_realtime_server_event_d0440,"ax",@progbits
	.globl handle_realtime_server_event_d0440
	.type handle_realtime_server_event_d0440,@function
handle_realtime_server_event_d0440:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 936
	mov rax, qword ptr [rip + realtime_last_packet_at_v1003]
	movabs r9, 2361183241434822607
	xor ecx, ecx
	mov rdx, rax
	shr rdx, 3
	mulx r15, r15, r9
	shr r15, 4
	cmp rax, -1
	mov eax, dword ptr [rsi]
	cmove r15d, ecx
	dec eax
	cmp eax, 7
	ja .Ld2afe
	lea rcx, [rip + jpt_D049D]
	mov rbx, rsi
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov r12, qword ptr [rip + memset_ptr]
	lea rdi, [rbp - 975]
	mov edx, 787
	xor esi, esi
	call r12
	lea r14, [rip + realtime_player_table_v1003]
	mov edx, 2560
	xor esi, esi
	mov rdi, r14
	call r12
	mov dword ptr [rip + data_4ef6254], 2
	lea rdi, [rip + byte_4f50f40]
	movzx r12d, byte ptr [rbx + 4]
	mov byte ptr [rip + realtime_session_state_v1003], r12b
	mov byte ptr [rip + data_4ef6259], 0
	mov word ptr [rip + realtime_event_kind_v1003], 3
	call qword ptr [rip + strlen_ptr]
	test r12b, r12b
	je .Ld0526
	xor ecx, ecx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld0510:
	cmp byte ptr [r14], r12b
	je .Ld119e
	inc rcx
	add r14, 40
	cmp rcx, 64
	jne .Ld0510
.Ld0526:
	lea rdx, [rip + realtime_player_table_v1003]
	xor ecx, ecx
	nop
.Ld0530:
	cmp byte ptr [rdx], 0
	je .Ld1187
	inc rcx
	add rdx, 40
	cmp rcx, 64
	jne .Ld0530
	cmp byte ptr [rbx + 5], 0
	je .Ld11d7
.Ld0550:
	movzx eax, byte ptr [rip + realtime_session_state_v1003]
	mov qword ptr [rbp - 112], r15
	xor r13d, r13d
	lea r12, [rip + clock_sample_table_v1003]
	xor r9d, r9d
	xor r15d, r15d
	mov qword ptr [rbp - 80], rbx
	jmp .Ld0594
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld0580:
	mov rbx, qword ptr [rbp - 80]
.Ld0584:
	movzx ecx, byte ptr [rbx + 5]
	inc r13
	cmp r13, rcx
	jae .Ld117e
.Ld0594:
	mov rsi, qword ptr [rbx + 24]
	lea rcx, [r13 + 8*r13]
	lea rcx, [rcx + 2*rcx]
	movzx edx, byte ptr [rsi + rcx]
	cmp dl, al
	je .Ld0584
	add rsi, rcx
	movzx ecx, byte ptr [rsi + 1]
	test dl, dl
	je .Ld05d7
	xor edi, edi
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld05c0:
	cmp byte ptr [rdi + r12 + 371976], dl
	je .Ld0635
	add rdi, 40
	cmp rdi, 2560
	jne .Ld05c0
.Ld05d7:
	xor edi, edi
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Ld05e0:
	cmp byte ptr [rdi + r12 + 371976], 0
	je .Ld05fa
	add rdi, 40
	cmp rdi, 2560
	jne .Ld05e0
	jmp .Ld0584
.Ld05fa:
	mov rax, qword ptr [rbp - 112]
	vxorpd xmm0, xmm0, xmm0
	mov rbx, r9
	lea r14, [rdi + r12 + 371976]
	mov qword ptr [rdi + r12 + 372008], 0
	vmovupd ymmword ptr [rdi + r12 + 371976], ymm0
	mov byte ptr [rdi + r12 + 371976], dl
	mov dword ptr [rdi + r12 + 371984], eax
	jmp .Ld0640
.Ld0635:
	mov rbx, r9
	lea r14, [rdi + r12 + 371976]
.Ld0640:
	movzx eax, cl
	add rsi, 2
	mov ecx, 24
	lea rdi, [r14 + 16]
	cmp al, 24
	cmovae eax, ecx
	movzx edx, al
	vzeroupper
	call sanitize_player_name_c1a70
	movzx eax, byte ptr [rip + realtime_session_state_v1003]
	mov r9, rbx
	inc r9b
	cmp r15b, 27
	ja .Ld0580
	movzx edx, r15b
	movzx ecx, byte ptr [r14]
	vmovupd xmm0, xmmword ptr [r14 + 16]
	inc r15b
	lea rsi, [rdx + 8*rdx]
	lea rsi, [rsi + 2*rsi]
	add rsi, rdx
	lea rdx, [rbp - 972]
	mov byte ptr [rdx + rsi], cl
	mov rcx, qword ptr [r14 + 32]
	vmovupd xmmword ptr [rdx + rsi + 4], xmm0
	mov qword ptr [rdx + rsi + 20], rcx
	jmp .Ld0580
	cmp dword ptr [rip + realtime_player_count_v1003], 0
	je .Ld2afe
	movzx eax, byte ptr [rip + realtime_local_slot_v1003]
	test al, al
	je .Ld2afe
	cmp al, byte ptr [rip + realtime_session_state_v1003]
	je .Ld2afe
	mov r14d, dword ptr [rip + realtime_pending_notice_count_v1003]
	cmp r14d, 24
	jl .Ld0702
	lea rdi, [rip + data_4f7ada8]
	lea rsi, [rip + online_protocol_data_4f7b578]
	mov edx, 46000
	call qword ptr [rip + memmove_ptr]
	dec r14d
.Ld0702:
	lea eax, [r14 + 1]
	movsxd rcx, r14d
	mov dword ptr [rip + realtime_pending_notice_count_v1003], eax
	imul rcx, rcx, 2000
	lea rax, [rip + clock_sample_table_v1003]
	mov rdx, qword ptr [rbx + 16]
	mov qword ptr [rcx + rax + 543576], rdx
	mov word ptr [rcx + rax + 543584], 0
	movzx edi, byte ptr [rbx + 5]
	test dil, dil
	je .Ld1486
	vmovapd xmm0, xmmword ptr [rip + block_ab5910]
	vmovsd xmm1, qword ptr [rip + long_aeea40]
	vbroadcastss xmm2, dword ptr [rip + int_aee1b8]
	vmovss xmm3, dword ptr [rip + online_protocol_int_aedc30]
	vmovss xmm4, dword ptr [rip + online_protocol_int_aedcb0]
	vmovss xmm5, dword ptr [rip + int_aedbe8]
	lea rax, [rcx + rax + 543576]
	mov edx, 56
	xor esi, esi
	xor r8d, r8d
	lea rcx, [rax + 16]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld0790:
	mov r9, qword ptr [rbx + 40]
	vmovsd xmm6, qword ptr [r9 + rdx - 48]
	vandpd xmm6, xmm6, xmm0
	vucomisd xmm1, xmm6
	jb .Ld0880
	vmovsd xmm6, qword ptr [r9 + rdx - 40]
	vandpd xmm6, xmm6, xmm0
	vucomisd xmm1, xmm6
	jb .Ld0880
	vmovsd xmm6, qword ptr [r9 + rdx - 32]
	vandpd xmm6, xmm6, xmm0
	vucomisd xmm1, xmm6
	jb .Ld0880
	vmovss xmm6, dword ptr [r9 + rdx - 20]
	vandps xmm6, xmm6, xmm2
	vucomiss xmm3, xmm6
	jb .Ld0880
	vmovss xmm6, dword ptr [r9 + rdx - 24]
	vandps xmm6, xmm6, xmm2
	vucomiss xmm3, xmm6
	jb .Ld0880
	vmovss xmm6, dword ptr [r9 + rdx - 12]
	vandps xmm6, xmm6, xmm2
	vucomiss xmm4, xmm6
	jb .Ld0880
	vmovss xmm6, dword ptr [r9 + rdx - 16]
	vandps xmm6, xmm6, xmm2
	vucomiss xmm4, xmm6
	jb .Ld0880
	vmovss xmm6, dword ptr [r9 + rdx]
	vandps xmm6, xmm6, xmm2
	vucomiss xmm5, xmm6
	jb .Ld0880
	vmovss xmm6, dword ptr [r9 + rdx - 4]
	vandps xmm6, xmm6, xmm2
	vucomiss xmm5, xmm6
	jb .Ld0880
	vmovss xmm6, dword ptr [r9 + rdx - 8]
	vandps xmm6, xmm6, xmm2
	vucomiss xmm5, xmm6
	jb .Ld0880
	lea rdi, [r9 + rdx - 56]
	movzx r9d, sil
	inc esi
	mov byte ptr [rax + 8], sil
	shl r9d, 6
	vmovupd ymm6, ymmword ptr [rdi]
	vmovups ymm7, ymmword ptr [rdi + 32]
	vmovups ymmword ptr [rcx + r9 + 32], ymm7
	vmovupd ymmword ptr [rcx + r9], ymm6
	movzx edi, byte ptr [rbx + 5]
	.byte 0x66,0x90
.Ld0880:
	lea r9, [r8 + 1]
	movzx r10d, dil
	cmp r9, r10
	jae .Ld089e
	add rdx, 64
	cmp r8, 30
	mov r8, r9
	jb .Ld0790
.Ld089e:
	movzx eax, sil
	jmp .Ld1488
	inc qword ptr [rip + data_4f7ad58]
	cmp byte ptr [rbx + 5], 0
	je .Ld2afe
	vmovapd xmm1, xmmword ptr [rip + block_ab5910]
	vmovsd xmm2, qword ptr [rip + long_aeea40]
	vbroadcastss xmm3, dword ptr [rip + int_aee1b8]
	vmovss xmm4, dword ptr [rip + int_aee210]
	vmovss xmm5, dword ptr [rip + int_aedbe8]
	vmovss xmm6, dword ptr [rip + online_protocol_int_aedcb0]
	vmovss xmm7, dword ptr [rip + int_aedae0]
	xor r13d, r13d
	lea r10, [rip + online_protocol_data_4f51978]
	lea r11, [rip + clock_sample_table_v1003]
	lea rdi, [rip + realtime_marker_positions_v1003]
	jmp .Ld0920
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Ld0910:
	movzx eax, byte ptr [rbx + 5]
	inc r13
	cmp r13, rax
	jae .Ld2afe
.Ld0920:
	mov rax, qword ptr [rbx + 32]
	lea r12, [r13 + 4*r13]
	mov rcx, qword ptr [rbx + 16]
	mov r14d, 0
	shl r12, 5
	movzx edx, word ptr [rax + r12 + 2]
	movzx r15d, byte ptr [rax + r12]
	imul rdx, rdx, 1000
	sub rcx, rdx
	cmovae r14, rcx
	cmp r15b, byte ptr [rip + realtime_session_state_v1003]
	je .Ld0910
	lea rcx, [rax + r12]
	vmovsd xmm0, qword ptr [rcx + 32]
	vandpd xmm0, xmm0, xmm1
	vucomisd xmm2, xmm0
	jb .Ld0910
	vmovsd xmm0, qword ptr [rcx + 40]
	vandpd xmm0, xmm0, xmm1
	vucomisd xmm2, xmm0
	jb .Ld0910
	vmovsd xmm0, qword ptr [rcx + 48]
	vandpd xmm0, xmm0, xmm1
	vucomisd xmm2, xmm0
	jb .Ld0910
	vmovss xmm0, dword ptr [rcx + 56]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm4, xmm0
	jb .Ld0910
	vmovss xmm0, dword ptr [rcx + 68]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm5, xmm0
	jb .Ld0910
	vmovss xmm0, dword ptr [rcx + 64]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm5, xmm0
	jb .Ld0910
	vmovss xmm0, dword ptr [rcx + 60]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm5, xmm0
	jb .Ld0910
	cmp byte ptr [rcx + 15], 0
	je .Ld0af3
	vmovsd xmm0, qword ptr [rcx + 72]
	vandpd xmm0, xmm0, xmm1
	vucomisd xmm2, xmm0
	jb .Ld0910
	vmovsd xmm0, qword ptr [rcx + 80]
	vandpd xmm0, xmm0, xmm1
	vucomisd xmm2, xmm0
	jb .Ld0910
	vmovsd xmm0, qword ptr [rcx + 88]
	vandpd xmm0, xmm0, xmm1
	vucomisd xmm2, xmm0
	jb .Ld0910
	vmovss xmm0, dword ptr [rcx + 108]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm6, xmm0
	jb .Ld0910
	vmovss xmm0, dword ptr [rcx + 104]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm6, xmm0
	jb .Ld0910
	vmovss xmm0, dword ptr [rcx + 100]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm6, xmm0
	jb .Ld0910
	vmovss xmm0, dword ptr [rcx + 96]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm6, xmm0
	jb .Ld0910
	vmovss xmm0, dword ptr [rcx + 120]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm5, xmm0
	jb .Ld0910
	vmovss xmm0, dword ptr [rcx + 116]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm5, xmm0
	jb .Ld0910
	vmovss xmm0, dword ptr [rcx + 112]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm5, xmm0
	jb .Ld0910
	vmovss xmm0, dword ptr [rcx + 132]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm5, xmm0
	jb .Ld0910
	vmovss xmm0, dword ptr [rcx + 128]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm5, xmm0
	jb .Ld0910
	vmovss xmm0, dword ptr [rcx + 124]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm5, xmm0
	jb .Ld0910
	vmovss xmm0, dword ptr [rcx + 136]
	vandps xmm0, xmm0, xmm3
	vucomiss xmm7, xmm0
	jb .Ld0910
.Ld0af3:
	mov rdx, r14
	shr rdx, 3
	mulx rcx, rcx, r9
	movzx edx, byte ptr [rip + realtime_marker_count_v1003]
	test rdx, rdx
	je .Ld0b3d
	shl edx, 3
	shr rcx, 4
	lea rsi, [rdx + 2*rdx]
	xor edx, edx
.Ld0b18:
	cmp byte ptr [rdx + r11 + 539416], r15b
	je .Ld0b2d
	add rdx, 24
	cmp rsi, rdx
	jne .Ld0b18
	jmp .Ld0b3d
.Ld0b2d:
	sub ecx, dword ptr [rdx + r11 + 539436]
	test ecx, ecx
	jle .Ld0910
.Ld0b3d:
	mov rcx, r10
	xor edx, edx
	mov qword ptr [rbp - 80], 0
.Ld0b4a:
	imul rsi, rdx, 5152
	lea r10, [rsi + r11 + 374536]
	movzx esi, byte ptr [rsi + r11 + 374536]
	cmp sil, r15b
	je .Ld0bef
	mov r8, qword ptr [rbp - 80]
	test r8, r8
	cmovne r10, r8
	test sil, sil
	cmove r8, r10
	inc rdx
	add rcx, 5152
	mov qword ptr [rbp - 80], r8
	cmp rdx, 32
	jne .Ld0b4a
	mov rax, qword ptr [rbp - 80]
	lea r10, [rip + online_protocol_data_4f51978]
	test rax, rax
	je .Ld0910
	lea rdi, [rax + 24]
	mov edx, 5128
	xor esi, esi
	vmovaps xmmword ptr [rbp - 160], xmm3
	mov byte ptr [rax], r15b
	mov qword ptr [rbp - 112], rdi
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov rcx, qword ptr [rbp - 80]
	xor edx, edx
	mov qword ptr [rcx + 8], 100000
	mov qword ptr [rcx + 16], 250000
	mov rax, qword ptr [rbx + 32]
	lea rax, [rax + r12 + 8]
	xor r12d, r12d
	jmp .Ld0d70
.Ld0bef:
	mov esi, dword ptr [r10 + 24]
	lea r8, [r10 + 24]
	lea rax, [rax + r12 + 8]
	mov qword ptr [rbp - 112], r8
	mov rdx, rsi
	test esi, esi
	mov rsi, r10
	jle .Ld0c32
	lea r8, [rsi + 32]
	xor r12d, r12d
	lea r10, [rip + online_protocol_data_4f51978]
	mov qword ptr [rbp - 80], r8
.Ld0c1c:
	cmp qword ptr [rcx], r14
	jae .Ld0c42
	inc r12
	add rcx, 8
	cmp rdx, r12
	jne .Ld0c1c
	mov r12d, edx
	jmp .Ld0c4b
.Ld0c32:
	vmovaps xmmword ptr [rbp - 160], xmm3
	xor r12d, r12d
	jmp .Ld0d6d
.Ld0c42:
	cmp qword ptr [rcx], r14
	je .Ld0e98
.Ld0c4b:
	cmp edx, 32
	jne .Ld0d65
	test r12d, r12d
	je .Ld0e98
	vmovaps xmmword ptr [rbp - 160], xmm3
	mov dword ptr [rsi + 24], 31
	mov r15, rsi
	add rsi, 40
	mov edx, 248
	mov rdi, qword ptr [rbp - 80]
	mov qword ptr [rbp - 128], rax
	vzeroupper
	call qword ptr [rip + memmove_ptr]
	lea rdi, [r15 + 288]
	lea rsi, [r15 + 440]
	mov edx, 4712
	call qword ptr [rip + memmove_ptr]
	movsxd rax, r12d
	dec rax
	mov qword ptr [rbp - 96], rax
	cdqe
	mov qword ptr [rbp - 88], rax
	mov rcx, qword ptr [rbp - 80]
	lea rsi, [rcx + 8*rax]
	lea rdi, [rcx + 8*rax + 8]
	mov ecx, 32
	sub ecx, r12d
	movsxd rdx, ecx
	shl rdx, 3
	call qword ptr [rip + memmove_ptr]
	imul r12, qword ptr [rbp - 88], 152
	movsxd rax, dword ptr [r15 + 24]
	sub rax, qword ptr [rbp - 96]
	imul rdx, rax, 152
	lea rsi, [r15 + r12 + 288]
	lea rdi, [r15 + r12 + 440]
	call qword ptr [rip + memmove_ptr]
	mov rax, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 128]
	mov qword ptr [r15 + 8*rax + 32], r14
	vmovups ymm0, ymmword ptr [rcx + 120]
	vmovups ymmword ptr [r15 + r12 + 408], ymm0
	vmovups ymm0, ymmword ptr [rcx]
	vmovups ymm1, ymmword ptr [rcx + 32]
	vmovups ymm2, ymmword ptr [rcx + 64]
	vmovups ymm3, ymmword ptr [rcx + 96]
	vmovups ymmword ptr [r15 + r12 + 384], ymm3
	vmovups ymmword ptr [r15 + r12 + 352], ymm2
	vmovups ymmword ptr [r15 + r12 + 320], ymm1
	vmovups ymmword ptr [r15 + r12 + 288], ymm0
	mov ecx, dword ptr [r15 + 24]
	movzx r15d, byte ptr [r15]
	jmp .Ld0e39
.Ld0d65:
	vmovaps xmmword ptr [rbp - 160], xmm3
.Ld0d6d:
	mov rcx, rsi
.Ld0d70:
	mov qword ptr [rbp - 128], rax
	mov r8d, edx
	mov eax, r12d
	mov qword ptr [rbp - 88], rdx
	sub r8d, r12d
	mov qword ptr [rbp - 80], rax
	lea rsi, [rcx + 8*rax + 32]
	lea rdi, [rcx + 8*rax + 40]
	mov r12, rcx
	movsxd rax, r8d
	lea rdx, [8*rax]
	mov qword ptr [rbp - 136], rax
	vzeroupper
	call qword ptr [rip + memmove_ptr]
	imul rax, qword ptr [rbp - 80], 152
	mov qword ptr [rbp - 96], rax
	lea rsi, [r12 + rax + 288]
	lea rdi, [r12 + rax + 440]
	imul rdx, qword ptr [rbp - 136], 152
	call qword ptr [rip + memmove_ptr]
	mov rax, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 128]
	mov rdx, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 88]
	mov qword ptr [r12 + 8*rax + 32], r14
	vmovups ymm0, ymmword ptr [rsi]
	vmovups ymm1, ymmword ptr [rsi + 32]
	vmovups ymm2, ymmword ptr [rsi + 64]
	vmovups ymm3, ymmword ptr [rsi + 96]
	vmovups ymmword ptr [r12 + rdx + 288], ymm0
	vmovups ymmword ptr [r12 + rdx + 384], ymm3
	vmovups ymmword ptr [r12 + rdx + 352], ymm2
	vmovups ymmword ptr [r12 + rdx + 320], ymm1
	vmovups ymm0, ymmword ptr [rsi + 120]
	vmovups ymmword ptr [r12 + rdx + 408], ymm0
.Ld0e39:
	vmovapd xmm1, xmmword ptr [rip + block_ab5910]
	vmovsd xmm2, qword ptr [rip + long_aeea40]
	vmovaps xmm3, xmmword ptr [rbp - 160]
	vmovss xmm4, dword ptr [rip + int_aee210]
	vmovss xmm5, dword ptr [rip + int_aedbe8]
	vmovss xmm6, dword ptr [rip + online_protocol_int_aedcb0]
	vmovss xmm7, dword ptr [rip + int_aedae0]
	mov rax, qword ptr [rbp - 112]
	inc ecx
	movabs r9, 2361183241434822607
	lea r10, [rip + online_protocol_data_4f51978]
	lea r11, [rip + clock_sample_table_v1003]
	lea rdi, [rip + realtime_marker_positions_v1003]
	mov dword ptr [rax], ecx
.Ld0e98:
	movzx eax, byte ptr [rip + realtime_marker_count_v1003]
	test al, al
	je .Ld0910
	mov rcx, rdi
	xor edx, edx
	jmp .Ld0ef7
.Ld0eae:
	dec al
	mov r12, rdi
	movzx esi, al
	mov byte ptr [rip + realtime_marker_count_v1003], al
	lea rdi, [rsi + 2*rsi]
	mov r8, qword ptr [r11 + 8*rdi + 539432]
	mov qword ptr [rcx + 16], r8
	vmovups xmm0, xmmword ptr [r11 + 8*rdi + 539416]
	mov rdi, r12
	vmovups xmmword ptr [rcx], xmm0
	mov dword ptr [rip + has_realtime_markers_v1003], 1
.Ld0ee7:
	inc rdx
	add rcx, 24
	cmp rdx, rsi
	jae .Ld0910
.Ld0ef7:
	cmp byte ptr [rcx], r15b
	je .Ld0eae
	movzx esi, al
	jmp .Ld0ee7
	mov rbx, qword ptr [rbx + 48]
	mov byte ptr [rbp - 49], 0
	movzx esi, byte ptr [rbx]
	lea eax, [rsi - 1]
	cmp eax, 26
	ja .Ld211e
	lea rcx, [rip + jpt_D0F26]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	movzx esi, byte ptr [rbx + 8]
	lea rdi, [rip + aRvUJoined]
	xor eax, eax
	call log_printf_7eef0
	movzx eax, byte ptr [rbx + 8]
	cmp al, byte ptr [rip + realtime_session_state_v1003]
	je .Ld2afe
	movzx ecx, byte ptr [rbx + 9]
	add rbx, 10
	test al, al
	je .Ld0f74
	mov edx, 64
	lea rdi, [rip + online_protocol_data_4f50f68]
.Ld0f62:
	cmp byte ptr [rdi - 16], al
	je .Ld2aa7
	add rdi, 40
	dec rdx
	jne .Ld0f62
.Ld0f74:
	xor r14d, r14d
	lea r12, [rip + clock_sample_table_v1003]
.Ld0f7e:
	cmp byte ptr [r14 + r12 + 371976], 0
	je .Ld29e2
	add r14, 40
	cmp r14, 2560
	jne .Ld0f7e
	jmp .Ld2afe
	cmp byte ptr [rbx + 5], 0
	je .Ld2afe
	vbroadcastss xmm1, dword ptr [rip + int_aee1b8]
	vmovss xmm2, dword ptr [rip + int_aee0f8]
	xor r13d, r13d
	lea r14, [rip + clock_sample_table_v1003]
	lea rdi, [rip + realtime_marker_positions_v1003]
	mov r8d, 8
	lea rsi, [rbp - 976]
	jmp .Ld1510
	movzx esi, byte ptr [rbx + 6]
	lea rdi, [rip + aRvRefusedByThe]
	xor eax, eax
	call log_printf_7eef0
	movzx esi, byte ptr [rbx + 6]
	mov edi, 1
	jmp .Ld100c
	lea rdi, [rip + aRvServerClosed]
	xor eax, eax
	call log_printf_7eef0
	xor edi, edi
	xor esi, esi
.Ld100c:
	add rsp, 936
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp queue_realtime_state_notice_c9260
	movzx edi, word ptr [rbx + 72]
	movzx ecx, byte ptr [rbx + 4]
	mov rax, qword ptr [rbx + 16]
	mov rsi, qword ptr [rbx + 64]
	lea r8, [rip + realtime_player_table_dirty_v1003]
	xor r14d, r14d
	movzx edx, di
	nop
.Ld1040:
	cmp byte ptr [r8], cl
	je .Ld105b
	inc r14
	add r8, 5152
	cmp r14, 32
	jne .Ld1040
	mov r14d, 32
.Ld105b:
	test cl, cl
	je .Ld2afe
	cmp cl, byte ptr [rip + realtime_session_state_v1003]
	lea r10d, [rdi - 1]
	mov r15, qword ptr [rip + realtime_box_range_v1003]
	setne r8b
	cmp r14d, 32
	setne r9b
	cmp r10w, 960
	setb r10b
	and r10b, r9b
	and r10b, r8b
	test r15, r15
	setne r8b
	and r8b, r10b
	cmp r8b, 1
	jne .Ld2afe
	mov r13d, r14d
	lea r9, [rip + clock_sample_table_v1003]
	mov ebx, dword ptr [r9 + 4*r13 + 542308]
	lea r8d, [rbx + 1]
	and ebx, 7
	mov dword ptr [r9 + 4*r13 + 542308], r8d
	shl r13, 5
	lea r8, [r9 + r13]
	mov r9d, ebx
	mov r8d, dword ptr [r8 + 4*r9 + 542436]
	mov dword ptr [rip + realtime_event_sequence_word_v1003], r8d
	mov word ptr [rip + realtime_event_length_v1003], di
	lea rdi, [rip + online_protocol_data_51ed590]
	mov byte ptr [rip + online_protocol_byte_51ed586], cl
	mov byte ptr [rip + online_protocol_byte_51ed587], 0
	mov qword ptr [rip + online_protocol_long_51ed588], rax
	call qword ptr [rip + memcpy_ptr]
	lea eax, [rbx + 8*r14]
	mov esi, 4
	imul r14, rax, 976
	lea rax, [r14 + 166864]
	lea r15, [r14 + r15 + 166864]
	mov qword ptr [rbp - 80], rax
	mov rdi, r15
	mov r12d, dword ptr [rip + realtime_event_sequence_word_v1003]
	or r12d, 1
	mov dword ptr [rbp - 976], r12d
	inc r12d
	mov dword ptr [rbp - 48], r12d
	call is_realtime_box_write_allowed_a1450
	test eax, eax
	je .Ld25de
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Ld17a1
	lea rsi, [rbp - 976]
	mov rdi, r15
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .Ld17bb
.Ld117e:
	mov byte ptr [rbp - 975], r9b
	jmp .Ld11da
.Ld1187:
	vxorpd xmm0, xmm0, xmm0
	mov qword ptr [rdx + 32], 0
	vmovupd ymmword ptr [rdx], ymm0
	mov byte ptr [rdx], r12b
	mov dword ptr [rdx + 8], r15d
.Ld119e:
	lea rcx, [rcx + 4*rcx]
	lea rdx, [rip + clock_sample_table_v1003]
	cmp rax, 24
	lea rsi, [rip + byte_4f50f40]
	lea rdi, [rdx + 8*rcx + 371992]
	mov edx, 24
	cmovb rdx, rax
	vzeroupper
	call sanitize_player_name_c1a70
	cmp byte ptr [rbx + 5], 0
	jne .Ld0550
.Ld11d7:
	xor r15d, r15d
.Ld11da:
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
	lea rdi, [rip + realtime_event_ring_head_v1003]
	mov esi, 67
	mov byte ptr [rbp - 976], r15b
	cmp byte ptr [rip + realtime_marker_count_v1003], 0
	setne al
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	or dword ptr [rip + has_realtime_markers_v1003], eax
	mov byte ptr [rip + realtime_marker_count_v1003], 0
	call drain_shared_ring_cbec0
	movzx esi, byte ptr [rip + realtime_session_state_v1003]
	movzx edx, byte ptr [rbx + 5]
	lea rdi, [rip + aRvJoinedAsUDAl]
	xor eax, eax
	call log_printf_7eef0
	movzx eax, r15b
	movzx edx, byte ptr [rip + realtime_session_state_v1003]
	lea ecx, [rax + 8*rax]
	lea ecx, [rcx + 2*rcx]
	lea esi, [rax + rcx + 12]
	mov word ptr [rbp - 48], si
	mov byte ptr [rbp - 46], 64
	mov byte ptr [rbp - 45], dl
	mov dword ptr [rbp - 44], 0
	cmp al, 28
	ja .Ld135f
	mov r14d, dword ptr [rip + realtime_event_ring_head_v1003]
	mov edx, dword ptr [rip + realtime_event_ring_positions_v1003]
	lea r12d, [rax + rcx + 19]
	and r12d, 16376
	mov esi, r14d
	sub esi, edx
	add esi, dword ptr [rip + data_35f9398]
	cmp esi, r12d
	jae .Ld136a
.Ld135f:
	inc dword ptr [rip + realtime_dropped_event_count_v1003]
	jmp .Ld140b
.Ld136a:
	lea edi, [r14 - 1]
	mov r15d, 8
	mov r13, qword ptr [rip + memcpy_ptr]
	lea rsi, [rbp - 48]
	lea ebx, [rax + rcx + 4]
	and edi, edx
	sub r14d, edi
	cmp r14d, 8
	cmovae r14d, r15d
	add rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	mov rdx, r14
	call r13
	mov rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	sub r15d, r14d
	lea rsi, [rbp + r14 - 48]
	mov rdx, r15
	call r13
	mov eax, dword ptr [rip + realtime_event_ring_positions_v1003]
	mov r14d, dword ptr [rip + realtime_event_ring_head_v1003]
	lea rsi, [rbp - 976]
	add eax, 8
	lea edi, [r14 - 1]
	and edi, eax
	sub r14d, edi
	cmp r14d, ebx
	cmovae r14d, ebx
	add rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	mov rdx, r14
	call r13
	mov rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	sub ebx, r14d
	lea rsi, [rbp + r14 - 976]
	mov rdx, rbx
	call r13
	add dword ptr [rip + realtime_event_ring_positions_v1003], r12d
	inc dword ptr [rip + realtime_event_counters_v1003]
.Ld140b:
	mov dword ptr [rip + int_4f7ad9c], 0
	cmp byte ptr [rip + realtime_local_slot_v1003], 0
	je .Ld2afe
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
	je .Ld2afe
	movzx esi, byte ptr [rip + realtime_local_slot_v1003]
	mov edi, 12
	xor edx, edx
	xor ecx, ecx
	call push_shared_ring_record_cc190
	mov dword ptr [rip + is_realtime_roster_changed_v1003], 0
	jmp .Ld2afe
.Ld1486:
	xor eax, eax
.Ld1488:
	add qword ptr [rip + long_4f88950], rax
	jmp .Ld2afe
.Ld1494:
	xor ecx, ecx
.Ld1496:
	cmp ecx, eax
	mov edx, ecx
	sete cl
	lea rdx, [rdx + 2*rdx]
	add al, cl
	mov byte ptr [r14 + 8*rdx + 539416], r12b
	mov byte ptr [r14 + 8*rdx + 539417], r11b
	mov word ptr [r14 + 8*rdx + 539418], 0
	vmovss dword ptr [r14 + 8*rdx + 539420], xmm0
	vmovss dword ptr [r14 + 8*rdx + 539424], xmm5
	vmovss dword ptr [r14 + 8*rdx + 539428], xmm4
	vmovss dword ptr [r14 + 8*rdx + 539432], xmm3
	mov dword ptr [r14 + 8*rdx + 539436], r15d
	mov byte ptr [rip + realtime_marker_count_v1003], al
	mov dword ptr [rip + has_realtime_markers_v1003], 1
	.byte 0x66,0x90
.Ld1500:
	movzx eax, byte ptr [rbx + 5]
	inc r13
	cmp r13, rax
	jae .Ld2afe
.Ld1510:
	mov rax, qword ptr [rbx + 56]
	lea rcx, [r13 + 4*r13]
	vmovss xmm3, dword ptr [rax + 4*rcx + 16]
	vandps xmm0, xmm3, xmm1
	vucomiss xmm2, xmm0
	jb .Ld1500
	lea rax, [rax + 4*rcx]
	vmovss xmm4, dword ptr [rax + 12]
	vandps xmm0, xmm4, xmm1
	vucomiss xmm2, xmm0
	jb .Ld1500
	vmovss xmm5, dword ptr [rax + 8]
	vandps xmm0, xmm5, xmm1
	vucomiss xmm2, xmm0
	jb .Ld1500
	mov rdx, qword ptr [rbx + 16]
	vmovss xmm0, dword ptr [rax + 4]
	movzx r11d, byte ptr [rax + 1]
	movzx r12d, byte ptr [rax]
	xor eax, eax
	shr rdx, 3
	and r11b, 3
	mulx r15, r15, r9
	shr r15, 4
.Ld1570:
	cmp byte ptr [rax + r14 + 374536], r12b
	je .Ld1594
	add rax, 5152
	cmp rax, 164864
	jne .Ld1570
	xor eax, eax
	test r12b, r12b
	jne .Ld15a5
	jmp .Ld1500
.Ld1594:
	lea rax, [rax + r14 + 374536]
	test r12b, r12b
	je .Ld1500
.Ld15a5:
	xor ecx, ecx
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld15b0:
	cmp byte ptr [rcx + r14 + 371976], r12b
	je .Ld15cc
	add rcx, 40
	cmp rcx, 2560
	jne .Ld15b0
	jmp .Ld1500
.Ld15cc:
	cmp r12b, byte ptr [rip + realtime_session_state_v1003]
	je .Ld1500
	test rax, rax
	je .Ld1602
	movsxd rcx, dword ptr [rax + 24]
	test rcx, rcx
	je .Ld1602
	mov rdx, qword ptr [rax + 8*rcx + 24]
	shr rdx, 3
	mulx rcx, rcx, r9
	shr rcx, 4
	cmp r15d, ecx
	js .Ld1500
.Ld1602:
	movzx ecx, byte ptr [rip + realtime_marker_count_v1003]
	test rcx, rcx
	je .Ld1649
	lea edx, [8*rcx]
	lea r10, [rdx + 2*rdx]
	xor edx, edx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Ld1620:
	cmp byte ptr [rdx + r14 + 539416], r12b
	je .Ld1635
	add rdx, 24
	cmp r10, rdx
	jne .Ld1620
	jmp .Ld1649
.Ld1635:
	mov r10d, r15d
	sub r10d, dword ptr [rdx + r14 + 539436]
	test r10d, r10d
	jle .Ld1500
.Ld1649:
	test rax, rax
	je .Ld1760
	mov byte ptr [rax], 0
	mov word ptr [rbp - 976], 8
	mov byte ptr [rbp - 974], 68
	mov byte ptr [rbp - 973], r12b
	mov dword ptr [rbp - 972], 0
	mov edx, dword ptr [rip + realtime_event_ring_head_v1003]
	mov eax, dword ptr [rip + realtime_event_ring_positions_v1003]
	mov r10d, edx
	sub r10d, eax
	add r10d, dword ptr [rip + data_35f9398]
	cmp r10d, 7
	ja .Ld16a0
	inc dword ptr [rip + realtime_dropped_event_count_v1003]
	jmp .Ld1760
.Ld16a0:
	lea edi, [rdx - 1]
	and edi, eax
	sub edx, edi
	cmp edx, 8
	cmovae edx, r8d
	add rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	mov qword ptr [rbp - 136], rdx
	vmovaps xmmword ptr [rbp - 80], xmm1
	vmovaps xmmword ptr [rbp - 112], xmm3
	vmovaps xmmword ptr [rbp - 160], xmm4
	vmovaps xmmword ptr [rbp - 128], xmm5
	mov byte ptr [rbp - 88], r11b
	vmovss dword ptr [rbp - 96], xmm0
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rbp - 136]
	mov rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	mov edx, 8
	lea rsi, [rbp + rax - 976]
	sub edx, eax
	call qword ptr [rip + memcpy_ptr]
	vmovss xmm0, dword ptr [rbp - 96]
	vmovaps xmm5, xmmword ptr [rbp - 128]
	vmovaps xmm4, xmmword ptr [rbp - 160]
	vmovaps xmm3, xmmword ptr [rbp - 112]
	vmovss xmm2, dword ptr [rip + int_aee0f8]
	vmovaps xmm1, xmmword ptr [rbp - 80]
	add dword ptr [rip + realtime_event_ring_positions_v1003], 8
	movzx r11d, byte ptr [rbp - 88]
	inc dword ptr [rip + online_protocol_data_35f94b0]
	movzx ecx, byte ptr [rip + realtime_marker_count_v1003]
	lea rsi, [rbp - 976]
	mov r8d, 8
	lea rdi, [rip + realtime_marker_positions_v1003]
	movabs r9, 2361183241434822607
.Ld1760:
	movzx eax, cl
	test al, al
	je .Ld1494
	mov edx, eax
	mov r10, rdi
	xor ecx, ecx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld1780:
	cmp byte ptr [r10], r12b
	je .Ld1793
	inc rcx
	add r10, 24
	cmp rdx, rcx
	jne .Ld1780
	mov ecx, eax
.Ld1793:
	cmp ecx, 63
	jbe .Ld1496
	jmp .Ld1500
.Ld17a1:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 976]
	mov rsi, r15
	mov ecx, 4
	call write_game_memory_83b50
.Ld17bb:
	test eax, eax
	jne .Ld2afe
	mov r15, qword ptr [rip + realtime_box_range_v1003]
	movzx esi, word ptr [rip + realtime_event_length_v1003]
	add r14, 166868
	add r15, r14
	add rsi, 12
	mov rdi, r15
	mov qword ptr [rbp - 112], rsi
	call is_realtime_box_write_allowed_a1450
	test eax, eax
	je .Ld2514
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Ld2572
	lea rsi, [rip + realtime_event_length_v1003]
	mov rdi, r15
	mov ecx, 1
	mov rdx, qword ptr [rbp - 112]
	call copy_game_memory_direct_944a0
	jmp .Ld258b
	movzx eax, byte ptr [rbx + 8]
	test al, al
	je .Ld2afe
	mov ecx, 64
	lea r14, [rip + online_protocol_data_4f50f68]
.Ld1835:
	cmp byte ptr [r14 - 16], al
	je .Ld2637
	add r14, 40
	dec rcx
	jne .Ld1835
	jmp .Ld2afe
	movzx eax, byte ptr [rbx + 8]
	lea rdi, [rip + byte_a816a4]
	lea rsi, [rip + aOurBody]
	lea r8, [rip + aNothing]
	lea rdx, [rip + aAnd]
	test al, 1
	mov ecx, eax
	cmove rsi, rdi
	and ecx, 3
	cmovne r8, rdi
	cmp ecx, 3
	lea rcx, [rip + aTheStreet]
	cmovne rdx, r8
	test al, 2
	lea r8, [rip + aTheStreetIsSha]
	cmove rcx, rdi
	test al, 4
	lea rax, [rip + aTheStreetIsSha_0]
	cmove r8, rax
	cmp byte ptr [rip + online_protocol_data_4ef6260], 0
	cmovne r8, rdi
	lea rdi, [rip + aRvTheOthersNee]
	xor eax, eax
	call log_printf_7eef0
	movzx eax, byte ptr [rbx + 8]
	mov byte ptr [rip + realtime_event_kind_v1003], al
	mov qword ptr [rip + long_4f86930], -1
	mov qword ptr [rip + block_4f7a380], -1
	cmp byte ptr [rip + online_protocol_data_4ef6260], 0
	jne .Ld2afe
	lea rbx, [rbp - 976]
	mov edx, 816
	xor esi, esi
	mov rdi, rbx
	call qword ptr [rip + memset_ptr]
	mov rdi, rbx
	mov byte ptr [rbp - 976], 25
	mov byte ptr [rbp - 968], 32
	call queue_reliable_event_d2b20
	test eax, eax
	sete byte ptr [rip + online_protocol_data_4ef6260]
	jmp .Ld2afe
	movzx eax, byte ptr [rbx + 9]
	mov byte ptr [rbp - 48], al
	mov byte ptr [rbp - 47], 0
	mov word ptr [rbp - 46], 0
	movzx ecx, byte ptr [rbx + 8]
	test cl, cl
	je .Ld26c5
	xor edx, edx
	lea rsi, [rip + clock_sample_table_v1003]
.Ld194b:
	cmp byte ptr [rdx + rsi + 371976], cl
	je .Ld26b6
	add rdx, 40
	cmp rdx, 2560
	jne .Ld194b
	jmp .Ld26c5
	mov rax, qword ptr [rbx + 8]
	vbroadcastss xmm1, dword ptr [rip + int_aee1b8]
	vmovss xmm2, dword ptr [rip + int_aedad8]
	mov qword ptr [rbp - 976], rax
	vmovss xmm0, dword ptr [rbx + 16]
	vmovss dword ptr [rbp - 968], xmm0
	vandps xmm0, xmm0, xmm1
	vucomiss xmm2, xmm0
	jb .Ld2afe
	lea rdx, [rbp - 976]
	mov edi, 15
	xor esi, esi
	mov ecx, 12
	call push_shared_ring_record_cc190
	jmp .Ld2afe
	cmp dword ptr [rip + realtime_player_count_v1003], 0
	je .Ld2afe
	movzx eax, byte ptr [rip + realtime_local_slot_v1003]
	test al, al
	je .Ld2afe
	cmp al, byte ptr [rip + realtime_session_state_v1003]
	je .Ld2afe
	mov dword ptr [rbp - 968], 0
	cmp dword ptr [rip + online_protocol_data_35f93e4], 256
	movzx ecx, word ptr [rbx + 8]
	mov word ptr [rbp - 976], cx
	movzx ecx, byte ptr [rbx + 16]
	mov byte ptr [rbp - 974], cl
	movzx ecx, byte ptr [rbx + 17]
	mov byte ptr [rbp - 973], cl
	mov ecx, dword ptr [rbx + 12]
	mov dword ptr [rbp - 972], ecx
	movzx ecx, byte ptr [rbx + 18]
	mov byte ptr [rbp - 968], cl
	jae .Ld2943
	mov ebx, dword ptr [rip + realtime_event_ring_head_v1003]
	mov word ptr [rbp - 48], 20
	mov byte ptr [rbp - 46], 17
	mov byte ptr [rbp - 45], al
	mov eax, dword ptr [rip + realtime_event_ring_positions_v1003]
	mov dword ptr [rbp - 44], 0
	mov ecx, ebx
	sub ecx, eax
	add ecx, dword ptr [rip + data_35f9398]
	cmp ecx, 23
	jbe .Ld2943
	lea edi, [rbx - 1]
	mov r14d, 8
	mov r15, qword ptr [rip + memcpy_ptr]
	lea rsi, [rbp - 48]
	and edi, eax
	sub ebx, edi
	cmp ebx, 8
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	mov rdx, rbx
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 48]
	mov rdx, r14
	call r15
	mov eax, dword ptr [rip + realtime_event_ring_positions_v1003]
	mov ebx, dword ptr [rip + realtime_event_ring_head_v1003]
	mov r14d, 12
	lea rsi, [rbp - 976]
	add eax, 8
	lea edi, [rbx - 1]
	and edi, eax
	sub ebx, edi
	cmp ebx, 12
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	mov rdx, rbx
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 976]
	mov rdx, r14
	call r15
	add dword ptr [rip + realtime_event_ring_positions_v1003], 24
	inc dword ptr [rip + online_protocol_data_35f93e4]
	jmp .Ld2afe
	movzx r15d, byte ptr [rbx + 8]
	test r15b, r15b
	je .Ld2afe
	xor eax, eax
	lea rcx, [rip + clock_sample_table_v1003]
.Ld1b1e:
	cmp byte ptr [rax + rcx + 371976], r15b
	je .Ld27b7
	add rax, 40
	cmp rax, 2560
	jne .Ld1b1e
	jmp .Ld2afe
	movzx r15d, byte ptr [rbx + 8]
	movzx r14d, byte ptr [rbx + 9]
	mov eax, dword ptr [rip + realtime_event_stage_v1003]
	cmp eax, 8
	jne .Ld1b70
	lea rdi, [rip + online_protocol_data_4f88992]
	lea rsi, [rip + online_protocol_data_4f88a5b]
	mov edx, 1407
	call qword ptr [rip + memmove_ptr]
	mov eax, 7
.Ld1b70:
	movsxd rcx, eax
	inc eax
	add rbx, 10
	imul rcx, rcx, 201
	mov dword ptr [rip + realtime_event_stage_v1003], eax
	lea rax, [rip + clock_sample_table_v1003]
	lea rdi, [rcx + rax + 599874]
	test r15d, r15d
	je .Ld2611
	lea rdx, [rip + aUS]
	mov esi, 201
	mov ecx, r15d
	mov r8d, r14d
	mov r9, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	jmp .Ld2afe
	mov eax, dword ptr [rip + realtime_notification_count_v1003]
	mov edi, 9
	xor esi, esi
	inc eax
	mov dword ptr [rip + realtime_notification_count_v1003], eax
	movzx ecx, word ptr [rbx + 8]
	imul edx, ecx, 11651
	shr edx, 24
	imul edx, edx, 1440
	sub ecx, edx
	lea rdx, [rbp - 976]
	mov word ptr [rbp - 976], cx
	mov word ptr [rip + realtime_session_seconds_v1003], cx
	mov ecx, 8
	mov word ptr [rbp - 974], 0
	mov dword ptr [rbp - 972], eax
	call push_shared_ring_record_cc190
	jmp .Ld2afe
	movzx eax, word ptr [rbx + 10]
	cmp dword ptr [rip + realtime_event_stats_c_v1003], 256
	mov word ptr [rbp - 48], ax
	mov eax, dword ptr [rbx + 12]
	mov dword ptr [rbp - 46], eax
	movzx eax, byte ptr [rbx + 16]
	mov byte ptr [rbp - 42], al
	movzx eax, byte ptr [rbx + 17]
	mov byte ptr [rbp - 41], al
	jae .Ld2943
	movzx eax, byte ptr [rbx + 8]
	mov r14d, dword ptr [rip + realtime_event_ring_head_v1003]
	mov word ptr [rbp - 976], 16
	mov byte ptr [rbp - 974], 16
	mov byte ptr [rbp - 973], al
	mov eax, dword ptr [rip + realtime_event_ring_positions_v1003]
	mov ecx, r14d
	mov dword ptr [rbp - 972], 0
	sub ecx, eax
	add ecx, dword ptr [rip + data_35f9398]
	cmp ecx, 15
	jbe .Ld2943
	lea edi, [r14 - 1]
	mov ebx, 8
	mov r15, qword ptr [rip + memcpy_ptr]
	lea rsi, [rbp - 976]
	and edi, eax
	sub r14d, edi
	cmp r14d, 8
	cmovae r14d, ebx
	add rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	mov rdx, r14
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	mov edx, 8
	lea rsi, [rbp + r14 - 976]
	sub edx, r14d
	call r15
	mov eax, dword ptr [rip + realtime_event_ring_positions_v1003]
	mov r14d, dword ptr [rip + realtime_event_ring_head_v1003]
	lea rsi, [rbp - 48]
	add eax, 8
	lea edi, [r14 - 1]
	and edi, eax
	sub r14d, edi
	cmp r14d, 8
	cmovae r14d, ebx
	add rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	mov rdx, r14
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	sub ebx, r14d
	lea rsi, [rbp + r14 - 48]
	mov rdx, rbx
	call r15
	add dword ptr [rip + realtime_event_ring_positions_v1003], 16
	inc dword ptr [rip + realtime_event_stats_c_v1003]
	jmp .Ld2afe
	movzx eax, byte ptr [rbx + 8]
	xor edx, edx
	lea rcx, [rip + clock_sample_table_v1003]
	xor esi, esi
	mov byte ptr [rbp - 49], al
.Ld1d44:
	cmp byte ptr [rsi + rcx + 374536], al
	je .Ld253e
	add rsi, 5152
	cmp rsi, 164864
	jne .Ld1d44
	jmp .Ld2546
	lea r14, [rbp - 976]
	mov edx, 516
	xor esi, esi
	mov rdi, r14
	call qword ptr [rip + memset_ptr]
	movzx eax, byte ptr [rbx + 9]
	mov ecx, 64
	lea rdi, [rbp - 972]
	lea rsi, [rbx + 12]
	cmp al, 64
	cmovb ecx, eax
	movzx r15d, cl
	mov byte ptr [rbp - 976], cl
	lea edx, [8*r15]
	call qword ptr [rip + memcpy_ptr]
	movzx esi, byte ptr [rbx + 8]
	lea ecx, [8*r15 + 4]
	mov edi, 10
	jmp .Ld240b
	movzx eax, byte ptr [rbx + 8]
	cmp byte ptr [rip + realtime_local_slot_v1003], al
	je .Ld1e2a
	lea rdi, [rip + realtime_event_ring_head_v1003]
	mov esi, 13
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	mov byte ptr [rip + realtime_local_slot_v1003], al
	mov dword ptr [rip + is_realtime_roster_changed_v1003], 1
	mov dword ptr [rip + realtime_pending_notice_count_v1003], 0
	call drain_shared_ring_cbec0
	cmp dword ptr [rip + realtime_player_count_v1003], 0
	je .Ld1e2a
	movzx esi, byte ptr [rip + realtime_local_slot_v1003]
	mov edi, 12
	xor edx, edx
	xor ecx, ecx
	call push_shared_ring_record_cc190
	mov dword ptr [rip + is_realtime_roster_changed_v1003], 0
.Ld1e2a:
	movzx edx, byte ptr [rbx + 8]
	cmp dl, byte ptr [rip + realtime_session_state_v1003]
	lea rax, [rip + aHostIsUs]
	lea rcx, [rip + aHostIs]
	lea rsi, [rip + aNoHost]
	lea rdi, [rip + aRvAmbientSU]
	cmove rcx, rax
	test edx, edx
	cmovne rsi, rcx
	jmp .Ld2605
	lea r14, [rbp - 972]
	mov edx, 800
	xor esi, esi
	mov rdi, r14
	call qword ptr [rip + memset_ptr]
	movzx eax, word ptr [rbx + 10]
	mov ecx, 200
	lea rsi, [rbx + 16]
	mov rdi, r14
	mov word ptr [rbp - 976], ax
	mov eax, dword ptr [rbx + 12]
	cmp al, -56
	cmovb ecx, eax
	movzx r15d, cl
	lea edx, [4*r15]
	mov word ptr [rbp - 974], r15w
	call qword ptr [rip + memcpy_ptr]
	movzx esi, byte ptr [rbx + 8]
	lea ecx, [4*r15 + 4]
	lea rdx, [rbp - 976]
	mov edi, 19
	call push_shared_ring_record_cc190
	jmp .Ld2afe
	vmovss xmm1, dword ptr [rbx + 24]
	vbroadcastss xmm0, dword ptr [rip + int_aee1b8]
	vandps xmm2, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_aee0f8]
	vucomiss xmm1, xmm2
	jb .Ld2afe
	vmovss xmm2, dword ptr [rbx + 20]
	vandps xmm2, xmm2, xmm0
	vucomiss xmm1, xmm2
	jb .Ld2afe
	lea rax, [rbx + 16]
	vmovss xmm2, dword ptr [rax]
	vandps xmm0, xmm2, xmm0
	vucomiss xmm1, xmm0
	jb .Ld2afe
	mov dword ptr [rbp - 960], 0
	cmp dword ptr [rip + online_protocol_data_35f93f0], 2048
	mov ecx, dword ptr [rbx + 12]
	mov dword ptr [rbp - 976], ecx
	mov rcx, qword ptr [rax]
	mov qword ptr [rbp - 972], rcx
	mov eax, dword ptr [rax + 8]
	mov dword ptr [rbp - 964], eax
	movzx eax, byte ptr [rbx + 28]
	mov byte ptr [rbp - 960], al
	jae .Ld2943
	movzx eax, byte ptr [rbx + 8]
	mov ebx, dword ptr [rip + realtime_event_ring_head_v1003]
	mov word ptr [rbp - 48], 28
	mov byte ptr [rbp - 46], 20
	mov byte ptr [rbp - 45], al
	mov eax, dword ptr [rip + realtime_event_ring_positions_v1003]
	mov ecx, ebx
	mov dword ptr [rbp - 44], 0
	sub ecx, eax
	add ecx, dword ptr [rip + data_35f9398]
	cmp ecx, 31
	jbe .Ld2943
	lea edi, [rbx - 1]
	mov r14d, 8
	mov r15, qword ptr [rip + memcpy_ptr]
	lea rsi, [rbp - 48]
	and edi, eax
	sub ebx, edi
	cmp ebx, 8
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	mov rdx, rbx
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 48]
	mov rdx, r14
	call r15
	mov eax, dword ptr [rip + realtime_event_ring_positions_v1003]
	mov ebx, dword ptr [rip + realtime_event_ring_head_v1003]
	mov r14d, 20
	lea rsi, [rbp - 976]
	add eax, 8
	lea edi, [rbx - 1]
	and edi, eax
	sub ebx, edi
	cmp ebx, 20
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	mov rdx, rbx
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 976]
	mov rdx, r14
	call r15
	add dword ptr [rip + realtime_event_ring_positions_v1003], 32
	inc dword ptr [rip + online_protocol_data_35f93f0]
	jmp .Ld2afe
	vmovsd xmm0, qword ptr [rbx + 16]
	vandpd xmm1, xmm0, xmmword ptr [rip + block_ab5910]
	vmovsd xmm0, qword ptr [rip + long_aeea40]
	vucomisd xmm0, xmm1
	jb .Ld2afe
	vmovsd xmm1, qword ptr [rbx + 24]
	vandpd xmm1, xmm1, xmmword ptr [rip + block_ab5910]
	vucomisd xmm0, xmm1
	jb .Ld2afe
	vmovsd xmm1, qword ptr [rbx + 32]
	vandpd xmm1, xmm1, xmmword ptr [rip + block_ab5910]
	vucomisd xmm0, xmm1
	jb .Ld2afe
	vmovss xmm1, dword ptr [rbx + 48]
	vbroadcastss xmm0, dword ptr [rip + int_aee1b8]
	vandps xmm2, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_aee210]
	vucomiss xmm1, xmm2
	jb .Ld2afe
	vmovss xmm2, dword ptr [rbx + 44]
	vandps xmm2, xmm2, xmm0
	vucomiss xmm1, xmm2
	jb .Ld2afe
	lea rax, [rbx + 40]
	vmovss xmm2, dword ptr [rax]
	vandps xmm0, xmm2, xmm0
	vucomiss xmm1, xmm0
	jb .Ld2afe
	lea rcx, [rbx + 16]
	mov edi, 6
	mov rdx, qword ptr [rcx + 16]
	mov qword ptr [rbp - 960], rdx
	lea rdx, [rbp - 976]
	vmovupd xmm0, xmmword ptr [rcx]
	vmovapd xmmword ptr [rbp - 976], xmm0
	mov rcx, qword ptr [rax]
	mov qword ptr [rbp - 952], rcx
	mov ecx, 40
	mov eax, dword ptr [rax + 8]
	mov dword ptr [rbp - 944], eax
	mov eax, dword ptr [rbx + 52]
	mov dword ptr [rbp - 940], eax
	jmp .Ld245b
.Ld211e:
	lea rdi, [rip + aRvEventU]
	xor eax, eax
	call log_printf_7eef0
	jmp .Ld2afe
	movzx eax, byte ptr [rbx + 9]
	lea rdi, [rip + aRvHitByUForU]
	mov byte ptr [rbp - 48], al
	mov byte ptr [rbp - 47], 0
	movzx eax, word ptr [rbx + 10]
	inc qword ptr [rip + online_protocol_data_4f7ad70]
	mov word ptr [rbp - 46], ax
	movzx eax, word ptr [rbx + 10]
	add qword ptr [rip + online_protocol_data_4f7ad78], rax
	xor eax, eax
	movzx esi, byte ptr [rbx + 8]
	movzx edx, word ptr [rbx + 10]
	call log_printf_7eef0
	cmp dword ptr [rip + online_protocol_data_35f93bc], 64
	jae .Ld2943
	movzx eax, byte ptr [rbx + 8]
	mov ebx, dword ptr [rip + realtime_event_ring_head_v1003]
	mov word ptr [rbp - 976], 12
	mov byte ptr [rbp - 974], 7
	mov byte ptr [rbp - 973], al
	mov eax, dword ptr [rip + realtime_event_ring_positions_v1003]
	mov ecx, ebx
	mov dword ptr [rbp - 972], 0
	sub ecx, eax
	add ecx, dword ptr [rip + data_35f9398]
	cmp ecx, 15
	jbe .Ld2943
	lea edi, [rbx - 1]
	mov r14d, 8
	mov r15, qword ptr [rip + memcpy_ptr]
	lea rsi, [rbp - 976]
	and edi, eax
	sub ebx, edi
	cmp ebx, 8
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	mov rdx, rbx
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 976]
	mov rdx, r14
	call r15
	mov eax, dword ptr [rip + realtime_event_ring_positions_v1003]
	mov ebx, dword ptr [rip + realtime_event_ring_head_v1003]
	mov r14d, 4
	lea rsi, [rbp - 48]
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
	lea rsi, [rbp + rbx - 48]
	mov rdx, r14
	call r15
	add dword ptr [rip + realtime_event_ring_positions_v1003], 16
	inc dword ptr [rip + online_protocol_data_35f93bc]
	jmp .Ld2afe
	cmp dword ptr [rip + realtime_player_count_v1003], 0
	je .Ld2afe
	movzx eax, byte ptr [rip + realtime_local_slot_v1003]
	test al, al
	je .Ld2afe
	cmp al, byte ptr [rip + realtime_session_state_v1003]
	jne .Ld2afe
	movzx eax, word ptr [rbx + 8]
	cmp dword ptr [rip + online_protocol_data_35f93d8], 64
	mov word ptr [rbp - 48], ax
	movzx eax, byte ptr [rbx + 10]
	mov byte ptr [rbp - 46], al
	mov byte ptr [rbp - 45], 0
	jae .Ld2943
	mov ebx, dword ptr [rip + realtime_event_ring_head_v1003]
	mov eax, dword ptr [rip + realtime_event_ring_positions_v1003]
	mov qword ptr [rbp - 976], 917516
	mov ecx, ebx
	sub ecx, eax
	add ecx, dword ptr [rip + data_35f9398]
	cmp ecx, 15
	jbe .Ld2943
	lea edi, [rbx - 1]
	mov r14d, 8
	mov r15, qword ptr [rip + memcpy_ptr]
	lea rsi, [rbp - 976]
	and edi, eax
	sub ebx, edi
	cmp ebx, 8
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	mov rdx, rbx
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 976]
	mov rdx, r14
	call r15
	mov eax, dword ptr [rip + realtime_event_ring_positions_v1003]
	mov ebx, dword ptr [rip + realtime_event_ring_head_v1003]
	mov r14d, 4
	lea rsi, [rbp - 48]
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
	lea rsi, [rbp + rbx - 48]
	mov rdx, r14
	call r15
	add dword ptr [rip + realtime_event_ring_positions_v1003], 16
	inc dword ptr [rip + online_protocol_data_35f93d8]
	jmp .Ld2afe
	cmp dword ptr [rip + realtime_player_count_v1003], 0
	je .Ld2afe
	movzx r15d, byte ptr [rip + realtime_local_slot_v1003]
	test r15b, r15b
	je .Ld2afe
	cmp r15b, byte ptr [rip + realtime_session_state_v1003]
	je .Ld2afe
	lea r14, [rbp - 976]
	mov edx, 516
	xor esi, esi
	mov rdi, r14
	call qword ptr [rip + memset_ptr]
	movzx eax, word ptr [rbx + 8]
	mov ecx, 64
	lea rdi, [rbp - 972]
	mov word ptr [rbp - 976], ax
	movzx eax, byte ptr [rbx + 10]
	cmp al, 64
	cmovb ecx, eax
	add rbx, 12
	movzx r12d, cl
	mov rsi, rbx
	mov byte ptr [rbp - 974], cl
	lea edx, [8*r12]
	call qword ptr [rip + memcpy_ptr]
	inc qword ptr [rip + online_protocol_long_4f88960]
	lea ecx, [8*r12 + 4]
	movzx esi, r15b
	mov edi, 13
.Ld240b:
	mov rdx, r14
	call push_shared_ring_record_cc190
	jmp .Ld2afe
	mov rax, qword ptr [rbx + 12]
	lea rdx, [rbp - 976]
	mov edi, 22
	mov ecx, 16
	mov qword ptr [rbp - 976], rax
	mov eax, dword ptr [rbx + 20]
	mov dword ptr [rbp - 968], eax
	movzx eax, byte ptr [rbx + 9]
	mov byte ptr [rbp - 964], al
	cmp byte ptr [rbx + 10], 0
	setne byte ptr [rbp - 963]
	mov word ptr [rbp - 962], 0
.Ld245b:
	movzx esi, byte ptr [rbx + 8]
	call push_shared_ring_record_cc190
	jmp .Ld2afe
	movzx ecx, byte ptr [rbx + 9]
	mov byte ptr [rbp - 976], cl
	movzx edx, byte ptr [rbx + 10]
	mov byte ptr [rbp - 975], dl
	mov word ptr [rbp - 974], 0
	movzx eax, byte ptr [rbx + 8]
	test al, al
	je .Ld2630
	xor esi, esi
	lea rdi, [rip + clock_sample_table_v1003]
.Ld249b:
	cmp byte ptr [rsi + rdi + 371976], al
	je .Ld29aa
	add rsi, 40
	cmp rsi, 2560
	jne .Ld249b
	jmp .Ld29c4
	movzx ecx, byte ptr [rbx + 8]
	cmp cl, byte ptr [rip + realtime_session_state_v1003]
	je .Ld2afe
	movzx eax, byte ptr [rbx + 9]
	test cl, cl
	je .Ld24f0
	lea rsi, [rip + realtime_player_table_v1003]
	xor edx, edx
.Ld24db:
	cmp byte ptr [rsi], cl
	je .Ld2a8b
	inc rdx
	add rsi, 40
	cmp rdx, 64
	jne .Ld24db
.Ld24f0:
	lea rsi, [rip + realtime_player_table_v1003]
	xor edx, edx
.Ld24f9:
	cmp byte ptr [rsi], 0
	je .Ld2a75
	inc rdx
	add rsi, 40
	cmp rdx, 64
	jne .Ld24f9
	jmp .Ld2afe
.Ld2514:
	mov eax, dword ptr [rip + data_4497ed4]
	lea ecx, [rax + 1]
	mov dword ptr [rip + data_4497ed4], ecx
	test eax, eax
	jne .Ld2afe
	mov rdx, qword ptr [rbp - 112]
	lea rdi, [rip + aRvWriteRefused]
	mov rsi, r14
	jmp .Ld2605
.Ld253e:
	lea rdx, [rsi + rcx + 374536]
.Ld2546:
	xor r12d, r12d
	test al, al
	je .Ld282c
	xor esi, esi
.Ld2553:
	cmp byte ptr [rsi + rcx + 371976], al
	je .Ld2824
	add rsi, 40
	cmp rsi, 2560
	jne .Ld2553
	jmp .Ld282c
.Ld2572:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + realtime_event_length_v1003]
	mov rsi, r15
	mov rcx, qword ptr [rbp - 112]
	call write_game_memory_83b50
.Ld258b:
	test eax, eax
	jne .Ld2afe
	mov dword ptr [rip + realtime_event_sequence_word_v1003], r12d
	mov esi, 4
	mov r14, qword ptr [rip + realtime_box_range_v1003]
	add r14, qword ptr [rbp - 80]
	mov rdi, r14
	call is_realtime_box_write_allowed_a1450
	test eax, eax
	je .Ld25de
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Ld2ac4
	lea rsi, [rbp - 48]
	mov rdi, r14
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .Ld2adb
.Ld25de:
	mov eax, dword ptr [rip + data_4497ed4]
	lea ecx, [rax + 1]
	mov dword ptr [rip + data_4497ed4], ecx
	test eax, eax
	jne .Ld2afe
	mov rsi, qword ptr [rbp - 80]
	lea rdi, [rip + aRvWriteRefused]
	mov edx, 4
.Ld2605:
	xor eax, eax
	call log_printf_7eef0
	jmp .Ld2afe
.Ld2611:
	lea rdx, [rip + aS_1]
	mov esi, 201
	mov ecx, r14d
	mov r8, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	jmp .Ld2afe
.Ld2630:
	xor eax, eax
	jmp .Ld29c4
.Ld2637:
	cmp al, byte ptr [rip + realtime_session_state_v1003]
	je .Ld2afe
	vxorpd xmm0, xmm0, xmm0
	mov byte ptr [rbp - 909], 0
	lea rdi, [rbp - 972]
	lea rdx, [rip + aSLeft]
	mov esi, 64
	mov rcx, r14
	vmovupd ymmword ptr [rbp - 941], ymm0
	vmovupd ymmword ptr [rbp - 973], ymm0
	mov byte ptr [rbp - 976], 2
	mov byte ptr [rbp - 975], al
	movzx eax, byte ptr [rbx + 9]
	mov byte ptr [rbp - 974], al
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	movzx esi, byte ptr [r14 - 16]
	lea rdx, [rbp - 976]
	mov edi, 67
	mov ecx, 68
	call push_shared_ring_record_cc190
	jmp .Ld2afe
.Ld26b6:
	mov byte ptr [rdx + rsi + 371980], al
	mov dword ptr [rdx + rsi + 371988], r15d
.Ld26c5:
	cmp dword ptr [rip + online_protocol_data_35f93e8], 64
	jae .Ld2943
	movzx eax, byte ptr [rbx + 8]
	mov ebx, dword ptr [rip + realtime_event_ring_head_v1003]
	mov word ptr [rbp - 976], 12
	mov byte ptr [rbp - 974], 18
	mov byte ptr [rbp - 973], al
	mov eax, dword ptr [rip + realtime_event_ring_positions_v1003]
	mov ecx, ebx
	mov dword ptr [rbp - 972], 0
	sub ecx, eax
	add ecx, dword ptr [rip + data_35f9398]
	cmp ecx, 15
	jbe .Ld2943
	lea edi, [rbx - 1]
	mov r14d, 8
	mov r15, qword ptr [rip + memcpy_ptr]
	lea rsi, [rbp - 976]
	and edi, eax
	sub ebx, edi
	cmp ebx, 8
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	mov rdx, rbx
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 976]
	mov rdx, r14
	call r15
	mov eax, dword ptr [rip + realtime_event_ring_positions_v1003]
	mov ebx, dword ptr [rip + realtime_event_ring_head_v1003]
	mov r14d, 4
	lea rsi, [rbp - 48]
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
	lea rsi, [rbp + rbx - 48]
	mov rdx, r14
	call r15
	add dword ptr [rip + realtime_event_ring_positions_v1003], 16
	inc dword ptr [rip + online_protocol_data_35f93e8]
	jmp .Ld2afe
.Ld27b7:
	cmp r15b, byte ptr [rip + realtime_session_state_v1003]
	je .Ld2afe
	movzx eax, byte ptr [rbx + 9]
	lea rdi, [rbp - 972]
	mov byte ptr [rbp - 976], al
	movzx eax, byte ptr [rbx + 10]
	mov byte ptr [rbp - 975], al
	movzx r14d, word ptr [rbx + 12]
	add rbx, 14
	mov rsi, rbx
	mov rdx, r14
	mov word ptr [rbp - 974], r14w
	call qword ptr [rip + memcpy_ptr]
	add r14d, 4
	movzx esi, r15b
	lea rdx, [rbp - 976]
	mov edi, 24
	mov ecx, r14d
	call push_shared_ring_record_cc190
	inc qword ptr [rip + long_4f7ad48]
	jmp .Ld2afe
.Ld2824:
	lea r12, [rsi + rcx + 371976]
.Ld282c:
	test rdx, rdx
	je .Ld2834
	mov byte ptr [rdx], 0
.Ld2834:
	movzx edx, byte ptr [rip + realtime_marker_count_v1003]
	test dl, dl
	je .Ld2894
	lea rsi, [rip + realtime_marker_positions_v1003]
	xor edi, edi
	jmp .Ld288a
.Ld284a:
	dec dl
	movzx r8d, dl
	mov byte ptr [rip + realtime_marker_count_v1003], dl
	lea r9, [r8 + 2*r8]
	mov r10, qword ptr [rcx + 8*r9 + 539432]
	mov qword ptr [rsi + 16], r10
	vmovups xmm0, xmmword ptr [rcx + 8*r9 + 539416]
	vmovups xmmword ptr [rsi], xmm0
	mov dword ptr [rip + has_realtime_markers_v1003], 1
.Ld287e:
	inc rdi
	add rsi, 24
	cmp rdi, r8
	jae .Ld2894
.Ld288a:
	cmp byte ptr [rsi], al
	je .Ld284a
	movzx r8d, dl
	jmp .Ld287e
.Ld2894:
	lea rbx, [rip + realtime_event_ring_head_v1003]
	lea r14, [rip + match_record_type_cc470]
	lea r15, [rbp - 49]
	mov esi, 21
	xor r8d, r8d
	mov rdi, rbx
	mov rdx, r14
	mov rcx, r15
	call drain_shared_ring_cbec0
	mov rdi, rbx
	mov esi, 10
	mov rdx, r14
	mov rcx, r15
	xor r8d, r8d
	call drain_shared_ring_cbec0
	movzx esi, byte ptr [rbp - 49]
	lea rdi, [rip + aRvULeft]
	xor eax, eax
	call log_printf_7eef0
	movzx eax, byte ptr [rbp - 49]
	test r12, r12
	je .Ld2908
	cmp al, byte ptr [rip + realtime_session_state_v1003]
	je .Ld2908
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [r12 + 32], 0
	vmovups ymmword ptr [r12], ymm0
.Ld2908:
	mov ebx, dword ptr [rip + realtime_event_ring_head_v1003]
	mov word ptr [rbp - 976], 8
	mov byte ptr [rbp - 974], 2
	mov byte ptr [rbp - 973], al
	mov eax, dword ptr [rip + realtime_event_ring_positions_v1003]
	mov dword ptr [rbp - 972], 0
	mov ecx, ebx
	sub ecx, eax
	add ecx, dword ptr [rip + data_35f9398]
	cmp ecx, 7
	ja .Ld294e
.Ld2943:
	inc dword ptr [rip + realtime_dropped_event_count_v1003]
	jmp .Ld2afe
.Ld294e:
	lea edi, [rbx - 1]
	mov r14d, 8
	mov r15, qword ptr [rip + memcpy_ptr]
	lea rsi, [rbp - 976]
	and edi, eax
	sub ebx, edi
	cmp ebx, 8
	cmovae ebx, r14d
	add rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	mov rdx, rbx
	vzeroupper
	call r15
	mov rdi, qword ptr [rip + realtime_event_ring_data_v1003]
	sub r14d, ebx
	lea rsi, [rbp + rbx - 976]
	mov rdx, r14
	call r15
	add dword ptr [rip + realtime_event_ring_positions_v1003], 8
	inc dword ptr [rip + online_protocol_data_35f93a8]
	jmp .Ld2afe
.Ld29aa:
	mov byte ptr [rsi + rdi + 371977], cl
	mov byte ptr [rsi + rdi + 371978], dl
	mov byte ptr [rsi + rdi + 371979], 1
	movzx eax, byte ptr [rbx + 8]
.Ld29c4:
	movzx esi, al
	lea rdx, [rbp - 976]
	mov edi, 21
	mov ecx, 4
	call push_shared_ring_record_cc190
	jmp .Ld2afe
.Ld29e2:
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [r14 + r12 + 372008], 0
	cmp cl, 24
	lea rdi, [r14 + r12 + 371992]
	mov rsi, rbx
	vmovups ymmword ptr [r14 + r12 + 371976], ymm0
	mov byte ptr [r14 + r12 + 371976], al
	movzx eax, cl
	mov ecx, 24
	mov dword ptr [r14 + r12 + 371984], r15d
	cmovb ecx, eax
	movzx edx, cl
	vzeroupper
	call sanitize_player_name_c1a70
	vmovupd xmm0, xmmword ptr [r14 + r12 + 371992]
	mov rax, qword ptr [r14 + r12 + 372008]
	movzx esi, byte ptr [r14 + r12 + 371976]
	lea rdx, [rbp - 976]
	mov edi, 1
	mov ecx, 24
	mov qword ptr [rbp - 960], rax
	vmovapd xmmword ptr [rbp - 976], xmm0
	call push_shared_ring_record_cc190
	jmp .Ld2afe
.Ld2a75:
	vxorpd xmm0, xmm0, xmm0
	mov qword ptr [rsi + 32], 0
	vmovupd ymmword ptr [rsi], ymm0
	mov byte ptr [rsi], cl
	mov dword ptr [rsi + 8], r15d
.Ld2a8b:
	lea rcx, [rdx + 4*rdx]
	lea rsi, [rip + clock_sample_table_v1003]
	add rbx, 10
	movzx eax, al
	lea rdi, [rsi + 8*rcx + 371992]
	jmp .Ld2aaa
.Ld2aa7:
	movzx eax, cl
.Ld2aaa:
	cmp al, 24
	mov ecx, 24
	mov rsi, rbx
	cmovb ecx, eax
	movzx edx, cl
	vzeroupper
	call sanitize_player_name_c1a70
	jmp .Ld2afe
.Ld2ac4:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 48]
	mov rsi, r14
	mov ecx, 4
	call write_game_memory_83b50
.Ld2adb:
	test eax, eax
	jne .Ld2afe
	mov ecx, dword ptr [rip + realtime_event_sequence_word_v1003]
	lea rax, [rip + clock_sample_table_v1003]
	lea rax, [r13 + rax + 542436]
	mov dword ptr [rax + 4*rbx], ecx
	inc qword ptr [rip + online_protocol_data_4f7ad40]
.Ld2afe:
	add rsp, 936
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
	.size handle_realtime_server_event_d0440, . - handle_realtime_server_event_d0440
.endif

// Builds a small numbered packet of the given type and sends it.
.ifndef FROM_C_send_vi2gether_packet
	.section .text.send_vi2gether_packet,"ax",@progbits
	.globl send_vi2gether_packet
	.type send_vi2gether_packet,@function
send_vi2gether_packet:
	movzx eax, word ptr [rip + online_protocol_short_4ef4bd6]
	xor edx, edx
	inc eax
	mov ecx, eax
	mov word ptr [rip + online_protocol_short_4ef4bd6], ax
	and ecx, 16383
	or ecx, 32768
	mov word ptr [rip + online_protocol_short_4ef4bd8], cx
	cmp edi, 34
	sete dl
	je .Ld72a5
	vxorps xmm0, xmm0, xmm0
	jmp .Ld72ad
.Ld72a5:
	vmovups xmm0, xmmword ptr [rip + account_identity_block_v1003]
.Ld72ad:
	push rbp
	mov rbp, rsp
	sub rsp, 80
	shl edx, 4
	mov byte ptr [rip + account_request_payload_v1003], al
	lea rax, [rip + account_request_payload_v1003]
	add rsi, 500
	mov byte ptr [rip + account_request_payload_b_v1003], ch
	mov word ptr [rip + account_request_payload_c_v1003], 0
	vmovups xmmword ptr [rip + account_request_payload_d_v1003], xmm0
	mov byte ptr [rip + account_request_type_v1003], dil
	or edx, 4
	mov dword ptr [rip + account_request_length_v1003], edx
	mov dword ptr [rip + account_request_tries_v1003], 5
	mov qword ptr [rip + account_request_next_at_v1003], rsi
	mov rsi, rax
	call send_encrypted_packet_cec90
	mov byte ptr [rbp - 32], 0
	mov byte ptr [rbp - 68], 0
	mov byte ptr [rbp - 58], 0
	mov byte ptr [rbp - 67], 0
	mov byte ptr [rbp - 48], 0
	mov byte ptr [rbp - 66], 0
	mov byte ptr [rbp - 56], 0
	mov byte ptr [rbp - 65], 0
	mov byte ptr [rbp - 40], 0
	mov byte ptr [rbp - 64], 0
	mov byte ptr [rbp - 54], 0
	mov byte ptr [rbp - 63], 0
	mov byte ptr [rbp - 44], 0
	mov byte ptr [rbp - 62], 0
	mov byte ptr [rbp - 52], 0
	mov byte ptr [rbp - 61], 0
	mov byte ptr [rbp - 16], 0
	mov byte ptr [rbp - 60], 0
	mov byte ptr [rbp - 50], 0
	mov byte ptr [rbp - 59], 0
	add rsp, 80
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
	.size send_vi2gether_packet, . - send_vi2gether_packet
.endif
