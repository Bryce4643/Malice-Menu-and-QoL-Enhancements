// The exact code of loader/audio_output.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Returns how many samples still fit in the audio ring.
.ifndef FROM_C_get_audio_queue_space
	.section .text.get_audio_queue_space,"ax",@progbits
	.globl get_audio_queue_space
	.type get_audio_queue_space,@function
get_audio_queue_space:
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
	.size get_audio_queue_space, . - get_audio_queue_space
.endif

// Copies decoded sound into the audio ring until all is placed.
.ifndef FROM_C_write_audio_queue
	.section .text.write_audio_queue,"ax",@progbits
	.globl write_audio_queue
	.type write_audio_queue,@function
write_audio_queue:
	xor eax, eax
	test edx, edx
	je .L6ed1d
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
	jmp .L6ecc1
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6ec80:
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
	je .L6ed06
.L6ecc1:
	mov eax, dword ptr [r12 + 74108]
	mov edx, dword ptr [r12 + 74104]
	mov ecx, dword ptr [r12 + 74108]
	sub edx, eax
	add edx, 65536
	cmp r14d, edx
	mov eax, edx
	cmovb eax, r14d
	cmp dword ptr [r12 + 16], 0
	jne .L6ed0a
	test edx, edx
	jne .L6ec80
	mov edi, 3000
	call qword ptr [rip + usleep_ptr]
	test r14d, r14d
	jne .L6ecc1
.L6ed06:
	xor eax, eax
	jmp .L6ed0f
.L6ed0a:
	mov eax, 4294967295
.L6ed0f:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L6ed1d:
	ret
	int3
	int3
	.size write_audio_queue, . - write_audio_queue
.endif

// Copies sound samples into the menu's audio ring in pages.
.ifndef FROM_C_write_menu_audio
	.section .text.write_menu_audio,"ax",@progbits
	.globl write_menu_audio
	.type write_menu_audio,@function
write_menu_audio:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 56], rsi
	lea esi, [4*rsi]
	test esi, esi
	je .L723f9
	mov eax, dword ptr [rip + data_35e7168]
	lea r8d, [rdx - 1]
	mov r12, rdi
	lea r9, [rip + audio_output_data_b06220]
	mov qword ptr [rbp - 64], rdx
	mov dword ptr [rbp - 44], r8d
	jmp .L7230e
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L722d0:
	mov eax, dword ptr [rip + data_35e7168]
.L722d6:
	mov r12, qword ptr [rbp - 72]
	mov esi, dword ptr [rbp - 48]
	mov ecx, r15d
	mov rdx, qword ptr [rbp - 64]
	mov r8d, dword ptr [rbp - 44]
	add eax, r15d
	lea r9, [rip + audio_output_data_b06220]
	and ecx, -2
	mov dword ptr [rip + data_35e7168], eax
	add rcx, r12
	test r12, r12
	cmovne r12, rcx
	sub esi, r15d
	je .L723f9
.L7230e:
	mov ecx, eax
	mov r13, qword ptr [rip + tv_channel_mark_address]
	mov r15d, 4096
	mov qword ptr [rbp - 72], r12
	mov dword ptr [rbp - 48], esi
	and ecx, r8d
	sub edx, ecx
	cmp esi, edx
	cmovb edx, esi
	cmp edx, 4096
	cmovb r15d, edx
	test r12, r12
	cmovne r15d, edx
	cmove r12, r9
	test r13, r13
	je .L72403
	add ecx, 147456
	cmp ecx, 4096
	jb .L72403
	mov esi, r15d
	add esi, ecx
	setb dl
	cmp esi, 1245184
	ja .L72403
	test dl, dl
	jne .L72403
	test r15d, r15d
	je .L722d6
	mov eax, ecx
	mov r14d, r15d
	add r13, rax
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L72390:
	mov eax, r13d
	mov ebx, 4096
	and eax, 4095
	sub ebx, eax
	cmp ebx, r14d
	cmovae ebx, r14d
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L723d0
	mov rdi, r13
	mov rsi, r12
	mov edx, ebx
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	je .L723e7
	jmp .L72403
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L723d0:
	mov edi, dword ptr [rip + pid]
	mov rsi, r13
	mov rdx, r12
	mov ecx, ebx
	call write_game_memory
	test eax, eax
	jne .L72403
.L723e7:
	mov eax, ebx
	add r13, rax
	add r12, rax
	sub r14d, ebx
	jne .L72390
	jmp .L722d0
.L723f9:
	mov eax, dword ptr [rbp - 56]
	add qword ptr [rip + tv_audio_samples_written], rax
.L72403:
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
	.size write_menu_audio, . - write_menu_audio
.endif

// Copies sound samples in page sized pieces into the ring in game memory.
.ifndef FROM_C_write_tv_audio_to_game
	.section .text.write_tv_audio_to_game,"ax",@progbits
	.globl write_tv_audio_to_game
	.type write_tv_audio_to_game,@function
write_tv_audio_to_game:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 56], rsi
	lea esi, [4*rsi]
	test esi, esi
	je .Ldefb9
	mov eax, dword ptr [rip + data_367a518]
	lea r8d, [rdx - 1]
	mov r12, rdi
	lea r9, [rip + audio_output_data_b4bec0]
	mov qword ptr [rbp - 64], rdx
	mov dword ptr [rbp - 44], r8d
	jmp .Ldeece
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldee90:
	mov eax, dword ptr [rip + data_367a518]
.Ldee96:
	mov r12, qword ptr [rbp - 72]
	mov esi, dword ptr [rbp - 48]
	mov ecx, r15d
	mov rdx, qword ptr [rbp - 64]
	mov r8d, dword ptr [rbp - 44]
	add eax, r15d
	lea r9, [rip + audio_output_data_b4bec0]
	and ecx, -2
	mov dword ptr [rip + data_367a518], eax
	add rcx, r12
	test r12, r12
	cmovne r12, rcx
	sub esi, r15d
	je .Ldefb9
.Ldeece:
	mov ecx, eax
	mov r13, qword ptr [rip + tv_channel_mark_address_v1003]
	mov r15d, 4096
	mov qword ptr [rbp - 72], r12
	mov dword ptr [rbp - 48], esi
	and ecx, r8d
	sub edx, ecx
	cmp esi, edx
	cmovb edx, esi
	cmp edx, 4096
	cmovb r15d, edx
	test r12, r12
	cmovne r15d, edx
	cmove r12, r9
	test r13, r13
	je .Ldefc3
	add ecx, 147456
	cmp ecx, 4096
	jb .Ldefc3
	mov esi, r15d
	add esi, ecx
	setb dl
	cmp esi, 1245184
	ja .Ldefc3
	test dl, dl
	jne .Ldefc3
	test r15d, r15d
	je .Ldee96
	mov eax, ecx
	mov r14d, r15d
	add r13, rax
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Ldef50:
	mov eax, r13d
	mov ebx, 4096
	and eax, 4095
	sub ebx, eax
	cmp ebx, r14d
	cmovae ebx, r14d
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Ldef90
	mov rdi, r13
	mov rsi, r12
	mov edx, ebx
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	je .Ldefa7
	jmp .Ldefc3
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldef90:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r13
	mov rdx, r12
	mov ecx, ebx
	call write_game_memory_83b50
	test eax, eax
	jne .Ldefc3
.Ldefa7:
	mov eax, ebx
	add r13, rax
	add r12, rax
	sub r14d, ebx
	jne .Ldef50
	jmp .Ldee90
.Ldefb9:
	mov eax, dword ptr [rbp - 56]
	add qword ptr [rip + tv_audio_samples_written_v1003], rax
.Ldefc3:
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
	.size write_tv_audio_to_game, . - write_tv_audio_to_game
.endif

// Measures incoming sound's loudness and puts it into the jitter buffer.
.ifndef FROM_C_push_airplay_samples
	.section .text.push_airplay_samples,"ax",@progbits
	.globl push_airplay_samples
	.type push_airplay_samples,@function
push_airplay_samples:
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
	lea rsi, [rbp - 104]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 104], 1000
	mulx rcx, rcx, qword ptr [rbp - 96]
	shr rcx, 18
	add rcx, rax
	xchg qword ptr [rip + airplay_last_audio_at], rcx
	test ebx, ebx
	jle .Lef8b1
	vmovss xmm5, dword ptr [rip + int_aedad8]
	lea r15, [rip + data_5305d50]
	jmp .Lef54e
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lef530:
	mov rdi, r15
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	vmovss xmm5, dword ptr [rip + int_aedad8]
	sub ebx, dword ptr [rbp - 88]
	lea r14, [r14 + 2*r12]
	jle .Lef8b1
.Lef54e:
	cmp ebx, 1024
	mov edx, 1024
	vxorps xmm1, xmm1, xmm1
	cmovb edx, ebx
	xor eax, eax
	lea r12d, [rdx + rdx]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lef570:
	movsx ecx, word ptr [r14 + 2*rax]
	inc rax
	vcvtsi2ss xmm0, xmm15, ecx
	vfmadd231ss xmm1, xmm0, xmm0
	cmp r12, rax
	jne .Lef570
	vcvtsi2ss xmm0, xmm15, edx
	vcvtsi2ss xmm2, xmm15, r12d
	vmulss xmm2, xmm2, dword ptr [rip + audio_output_int_aedec8]
	vdivss xmm1, xmm1, xmm2
	vucomiss xmm1, dword ptr [rip + audio_output_int_aee250]
	jbe .Lef5c6
	vmovss xmm2, dword ptr [rip + airplay_level_slow]
	vsubss xmm3, xmm1, xmm2
	vmulss xmm3, xmm3, xmm0
	.byte 0xc4,0xe2,0x69,0x99,0x1d,0x96,0xec,0x9f,0x00
	vmovss dword ptr [rip + airplay_level_slow], xmm3
.Lef5c6:
	vmovss xmm2, dword ptr [rip + airplay_level_fast]
	vsubss xmm1, xmm1, xmm2
	vmulss xmm4, xmm1, xmm0
	.byte 0xc4,0xe2,0x69,0x99,0x25,0xf5,0xe7,0x9f,0x00
	vmovss xmm1, dword ptr [rip + airplay_gain]
	vmulss xmm3, xmm1, xmm1
	vmulss xmm2, xmm4, xmm3
	vucomiss xmm2, dword ptr [rip + audio_output_int_aedbf8]
	vmovss dword ptr [rip + airplay_level_fast], xmm4
	jbe .Lef610
	.byte 0xc4,0xe2,0x51,0x99,0x05,0xae,0xe6,0x9f,0x00
	vdivss xmm1, xmm1, xmm0
	jmp .Lef660
.Lef610:
	vmulss xmm3, xmm3, dword ptr [rip + airplay_level_slow]
	vmovss xmm4, dword ptr [rip + audio_output_int_aeddd8]
	vucomiss xmm3, xmm4
	jbe .Lef640
	.byte 0xc4,0xe2,0x51,0x99,0x05,0x45,0xe5,0x9f,0x00
	vdivss xmm1, xmm1, xmm0
	jmp .Lef660
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lef640:
	vucomiss xmm4, xmm2
	jbe .Lef660
	.byte 0xc4,0xe2,0x51,0x99,0x05,0x25,0xe5,0x9f,0x00
	vmulss xmm1, xmm0, xmm1
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lef660:
	vmovss xmm0, dword ptr [rip + audio_output_int_aede60]
	vbroadcastss xmm2, dword ptr [rip + int_aedad8]
	lea rdi, [rip + data_53a7e10]
	mov rsi, r14
	lea rcx, [rip + audio_output_data_53a5e10]
	mov r8d, 2048
	mov qword ptr [rbp - 88], rdx
	vminss xmm0, xmm0, xmm1
	vcmpltss xmm1, xmm1, xmm5
	vblendvps xmm0, xmm0, xmm2, xmm1
	vmovss dword ptr [rip + airplay_gain], xmm0
	.byte 0x67,0xe8,0x87,0xf4,0x00,0x00
	lock
	add dword ptr [rip + airplay_frames_received], eax
	mov rdi, r15
	mov r13d, eax
	call qword ptr [rip + pthread_mutex_lock_ptr]
	test r13d, r13d
	jle .Lef821
	mov rcx, qword ptr [rip + airplay_output_stats]
	mov dword ptr [rbp - 44], ebx
	mov r8, qword ptr [rip + data_5305d58]
	mov rax, qword ptr [rip + audio_output_data_5305da8]
	mov rdx, qword ptr [rip + audio_output_data_5305dc8]
	mov rsi, qword ptr [rip + data_5305d78]
	mov rbx, qword ptr [rip + airplay_ring_positions]
	mov rdi, qword ptr [rip + airplay_ring_state]
	movsxd r10, dword ptr [rip + data_5305d88]
	mov r9d, r13d
	xor r15d, r15d
	shl r9, 2
	mov qword ptr [rbp - 56], rcx
	mov ecx, dword ptr [rip + data_5305d60]
	mov qword ptr [rbp - 80], r8
	mov qword ptr [rbp - 72], rcx
	dec ecx
	mov qword ptr [rbp - 64], rcx
	jmp .Lef74e
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lef730:
	inc rax
	add rdi, -1000000
	mov qword ptr [rip + audio_output_data_5305da8], rax
.Lef741:
	add r15, 4
	cmp r9, r15
	je .Lef810
.Lef74e:
	add rdi, r10
	cmp rdi, 1000000
	jge .Lef730
	mov r8, rbx
	sub r8, rsi
	cmp r8, qword ptr [rbp - 72]
	jb .Lef77a
	inc rsi
	inc rdx
	mov qword ptr [rip + data_5305d78], rsi
	mov qword ptr [rip + audio_output_data_5305dc8], rdx
.Lef77a:
	lea rcx, [rip + audio_output_data_53a5e10]
	mov r13, qword ptr [rbp - 80]
	lea r11, [rbx + 1]
	mov r8d, dword ptr [r15 + rcx]
	mov ecx, ebx
	and ecx, dword ptr [rbp - 64]
	mov qword ptr [rip + airplay_ring_positions], r11
	mov dword ptr [r13 + 4*rcx], r8d
	cmp rdi, -1000000
	jg .Lef800
	mov rcx, qword ptr [rbp - 56]
	mov r13, r11
	sub r13, rsi
	inc rcx
	mov qword ptr [rbp - 56], rcx
	mov qword ptr [rip + airplay_output_stats], rcx
	cmp r13, qword ptr [rbp - 72]
	jb .Lef7d9
	inc rsi
	inc rdx
	mov qword ptr [rip + data_5305d78], rsi
	mov qword ptr [rip + audio_output_data_5305dc8], rdx
.Lef7d9:
	and r11d, dword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 80]
	add rbx, 2
	add rdi, 1000000
	mov qword ptr [rip + airplay_ring_positions], rbx
	mov dword ptr [rcx + 4*r11], r8d
	jmp .Lef741
	.byte 0x0f,0x1f,0x40,0x00
.Lef800:
	mov rbx, r11
	jmp .Lef741
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lef810:
	mov ebx, dword ptr [rbp - 44]
	lea r15, [rip + data_5305d50]
	mov qword ptr [rip + airplay_ring_state], rdi
.Lef821:
	mov rax, qword ptr [rip + airplay_ring_positions]
	mov ecx, dword ptr [rip + data_5305d78]
	mov edx, eax
	sub edx, ecx
	cmp dword ptr [rip + data_5305d80], 0
	mov ecx, dword ptr [rip + data_5305d64]
	jne .Lef873
	mov esi, dword ptr [rip + audio_output_data_5305d6c]
	add esi, ecx
	cmp esi, edx
	ja .Lef530
	vcvtsi2sd xmm0, xmm15, rcx
	mov dword ptr [rip + data_5305d80], 1
	vmovsd qword ptr [rip + data_5305d98], xmm0
	mov qword ptr [rip + data_5305da0], 0
.Lef873:
	mov esi, dword ptr [rip + audio_output_data_5305d68]
	add esi, ecx
	cmp esi, edx
	jae .Lef530
	sub rax, rcx
	vcvtsi2sd xmm0, xmm15, rcx
	mov qword ptr [rip + data_5305d78], rax
	inc qword ptr [rip + audio_output_data_5305db8]
	vmovsd qword ptr [rip + data_5305d98], xmm0
	mov qword ptr [rip + data_5305da0], 0
	jmp .Lef530
.Lef8b1:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size push_airplay_samples, . - push_airplay_samples
.endif

// Thread that levels buffered sound, corrects drift and writes it to the game.
.ifndef FROM_C_airplay_output_thread
	.section .text.airplay_output_thread,"ax",@progbits
	.globl airplay_output_thread
	.type airplay_output_thread,@function
airplay_output_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	lea rsi, [rbp - 56]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	mov rax, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rip + is_media_helper_stopping]
	test ecx, ecx
	je .Lf0123
.Lf0112:
	xor eax, eax
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf0123:
	vbroadcastss xmm0, dword ptr [rip + int_aede0c]
	movabs r13, 4835703278458516699
	imul rax, rax, 1000
	mov r12, qword ptr [rip + usleep_ptr]
	mov r15d, 4294967295
	mulx rcx, rcx, r13
	mov qword ptr [rbp - 72], 0
	shr rcx, 18
	add rax, rcx
	mov qword ptr [rbp - 64], rax
	vmovapd xmmword ptr [rbp - 144], xmm0
	jmp .Lf0217
	nop
.Lf0170:
	mov r10d, r14d
	imul r10, rax
	shr r10, 39
.Lf017b:
	mov rax, qword ptr [rbp - 96]
	vcvttsd2si edx, xmm0
	add qword ptr [rbp - 64], rax
	sub rsp, 8
	lea rdi, [rip + aAirplayJbFillU]
	mov esi, ebx
	mov ecx, 1850
	mov r8d, r13d
	mov r9, r15
	xor eax, eax
	push qword ptr [rbp - 72]
	push r10
	push qword ptr [rbp - 112]
	push qword ptr [rbp - 104]
	push qword ptr [rbp - 120]
	call write_airplay_logf
	add rsp, 48
	vmovss xmm0, dword ptr [rip + airplay_level_slow]
	vmovss xmm1, dword ptr [rip + airplay_gain]
	lea rdi, [rip + aAirplayLoudnes]
	mov al, 4
	vcvtss2sd xmm0, xmm0, xmm0
	vcvtss2sd xmm2, xmm1, xmm1
	vmovss xmm1, dword ptr [rip + airplay_volume]
	vcvtss2sd xmm3, xmm1, xmm1
	vmovsd xmm1, qword ptr [rip + audio_output_long_aee368]
	call write_airplay_logf
	mov r12, qword ptr [rip + usleep_ptr]
	mov ebx, dword ptr [rbp - 76]
	movabs r13, 4835703278458516699
.Lf0206:
	mov eax, dword ptr [rip + is_media_helper_stopping]
	mov r15d, ebx
	test eax, eax
	jne .Lf0112
.Lf0217:
	mov edi, 5000
	call r12
	mov eax, dword ptr [rip + is_airplay_track_active]
	test eax, eax
	jne .Lf0281
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lf0230:
	mov edi, 4
	lea rsi, [rbp - 56]
	call qword ptr [rip + clock_gettime_ptr]
	mov r14, qword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 48]
	mov eax, dword ptr [rip + is_media_helper_stopping]
	test eax, eax
	jne .Lf0112
	mov edi, 5000
	call r12
	mov eax, dword ptr [rip + is_airplay_track_active]
	test eax, eax
	je .Lf0230
	mov rdx, rbx
	imul rcx, r14, 1000
	mulx rax, rax, r13
	shr rax, 18
	add rcx, rax
	mov qword ptr [rbp - 64], rcx
.Lf0281:
	mov rdi, qword ptr [rip + game_audio_ring_address]
	mov ebx, dword ptr [rip + game_audio_ring_size]
	test rdi, rdi
	je .Lf04b0
	mov rax, qword ptr [rip + game_audio_data_address]
	test rax, rax
	je .Lf04b0
	add rdi, 96
	lea rsi, [rbp - 56]
	mov edx, 12
	xor ecx, ecx
	call qword ptr [rip + game_memory_read_function]
	test eax, eax
	jne .Lf04b0
	cmp dword ptr [rbp - 52], 0
	je .Lf04b0
	lea rdi, [rip + data_5305d48]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov eax, dword ptr [rbp - 48]
	cmp eax, dword ptr [rip + audio_ring_generation]
	jne .Lf02fa
	mov r14d, dword ptr [rip + game_audio_write_position]
	sub r14d, dword ptr [rbp - 56]
	cmp r14d, ebx
	jbe .Lf05c3
.Lf02fa:
	lea rdi, [rip + data_5305d48]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	xor ebx, ebx
.Lf0309:
	cmp r15d, 1024
	lea rdi, [rip + data_5305d50]
	setge al
	cmp ebx, 1024
	setb cl
	and cl, al
	movzx eax, cl
	mov rcx, qword ptr [rbp - 72]
	add ecx, eax
	mov qword ptr [rbp - 72], rcx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	cmp ebx, 30716
	ja .Lf05ae
	cmp dword ptr [rip + data_5305d80], 0
	je .Lf05ae
	mov ecx, 30720
	mov eax, 2048
	mov rdx, qword ptr [rip + data_5305d78]
	sub ecx, ebx
	shr ecx, 2
	cmp ecx, 2048
	cmovae ecx, eax
	mov eax, dword ptr [rip + airplay_ring_positions]
	mov r8d, ecx
	sub eax, edx
	cmp ecx, eax
	jbe .Lf03a6
	mov qword ptr [rip + data_5305d80], 0
	inc qword ptr [rip + audio_output_data_5305dc0]
	mov r8d, eax
	mov dword ptr [rip + data_5305d88], 0
	test eax, eax
	je .Lf05ae
.Lf03a6:
	mov edi, dword ptr [rip + data_5305d60]
	mov rsi, qword ptr [rip + data_5305d58]
	mov r15d, ebx
	mov rbx, r13
	mov r13d, r8d
	lea r14, [rip + airplay_output_samples]
	mov r9, rdx
	mov r8, r14
	mov r10, r13
	dec edi
	.byte 0x66,0x90
.Lf03d0:
	mov r11d, r9d
	inc r9
	and r11d, edi
	mov r11d, dword ptr [rsi + 4*r11]
	mov dword ptr [r8], r11d
	add r8, 4
	dec r10
	jne .Lf03d0
	vmovsd xmm2, qword ptr [rip + audio_output_long_aeef70]
	add rdx, r13
	mov qword ptr [rip + data_5305d78], rdx
	cmp ecx, eax
	ja .Lf0632
	mov ecx, dword ptr [rip + data_5305da0]
	cmp ecx, eax
	jae .Lf0415
	mov ecx, eax
	mov dword ptr [rip + data_5305da0], eax
.Lf0415:
	mov eax, dword ptr [rip + audio_output_data_5305da4]
	add eax, r13d
	mov dword ptr [rip + audio_output_data_5305da4], eax
	cmp eax, 96000
	jb .Lf0632
	vmovsd xmm1, qword ptr [rip + data_5305d98]
	mov eax, ecx
	vcvtsi2sd xmm0, xmm13, rax
	vsubsd xmm0, xmm0, xmm1
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0x05,0xe4,0x9f,0x00
	vmovsd qword ptr [rip + data_5305d98], xmm0
	mov qword ptr [rip + data_5305da0], 0
	mov eax, dword ptr [rip + data_5305d64]
	vcvtsi2sd xmm1, xmm13, rax
	vsubsd xmm0, xmm0, xmm1
	vmulsd xmm0, xmm0, qword ptr [rip + long_aeeea8]
	vdivsd xmm0, xmm0, qword ptr [rip + audio_output_long_aee678]
	vxorpd xmm1, xmm0, xmmword ptr [rip + block_ab8b60]
	vmaxsd xmm1, xmm1, xmm0
	vucomisd xmm1, xmm2
	jbe .Lf05e1
	mov dword ptr [rip + audio_output_data_5305d84], 1
	vmulsd xmm0, xmm0, xmm2
	jmp .Lf060c
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf04b0:
	mov r14d, 4294967295
.Lf04b6:
	mov ebx, r15d
.Lf04b9:
	mov edi, 4
	lea rsi, [rbp - 56]
	call qword ptr [rip + clock_gettime_ptr]
	imul rax, qword ptr [rbp - 56], 1000
	mov rdx, r13
	mulx rcx, rcx, qword ptr [rbp - 48]
	sub rax, qword ptr [rbp - 64]
	shr rcx, 18
	add rax, rcx
	cmp rax, 30000
	jb .Lf0206
	mov edi, 4
	lea rsi, [rbp - 56]
	mov dword ptr [rbp - 76], ebx
	call qword ptr [rip + clock_gettime_ptr]
	imul rax, qword ptr [rbp - 56], 1000
	mov rdx, r13
	lea r12, [rip + data_5305d50]
	mov rdi, r12
	mov qword ptr [rbp - 96], rax
	mulx rax, rax, qword ptr [rbp - 48]
	shr rax, 18
	mov qword ptr [rbp - 64], rax
	call qword ptr [rip + pthread_mutex_lock_ptr]
	vmovsd xmm0, qword ptr [rip + data_5305d98]
	mov rax, qword ptr [rip + airplay_output_stats]
	mov ebx, dword ptr [rip + airplay_ring_positions]
	mov rcx, qword ptr [rip + audio_output_data_5305db8]
	sub ebx, dword ptr [rip + data_5305d78]
	mov r13d, dword ptr [rip + data_5305d88]
	mov r15, qword ptr [rip + audio_output_data_5305da8]
	mov rdi, r12
	mov qword ptr [rbp - 120], rax
	mov rax, qword ptr [rip + audio_output_data_5305dc0]
	mov qword ptr [rbp - 112], rcx
	vmovsd qword ptr [rbp - 88], xmm0
	mov qword ptr [rbp - 104], rax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	vmovsd xmm0, qword ptr [rbp - 88]
	mov eax, 2863311531
	vdivsd xmm0, xmm0, qword ptr [rip + audio_output_long_aeec28]
	imul rbx, rax
	shr rbx, 37
	test r14d, r14d
	jns .Lf0170
	mov r10d, 4294967295
	jmp .Lf017b
.Lf05ae:
	lea rdi, [rip + data_5305d50]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov r14d, ebx
	jmp .Lf04b9
.Lf05c3:
	lea rdi, [rip + data_5305d48]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov ebx, r14d
	test r14d, r14d
	jns .Lf0309
	jmp .Lf04b6
.Lf05e1:
	vmovsd xmm3, qword ptr [rip + long_aee930]
	vucomisd xmm3, xmm1
	jbe .Lf05fb
	mov dword ptr [rip + audio_output_data_5305d84], 0
	jmp .Lf0608
.Lf05fb:
	cmp dword ptr [rip + audio_output_data_5305d84], 0
	vmulsd xmm0, xmm0, xmm2
	jne .Lf060c
.Lf0608:
	vxorpd xmm0, xmm0, xmm0
.Lf060c:
	vmovsd xmm1, qword ptr [rip + audio_output_long_aeee58]
	vucomisd xmm0, qword ptr [rip + long_aeeea8]
	mov ecx, 1000
	vmaxsd xmm0, xmm1, xmm0
	vcvttsd2si eax, xmm0
	cmova eax, ecx
	mov dword ptr [rip + data_5305d88], eax
.Lf0632:
	lea rdi, [rip + data_5305d50]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	vmovss xmm0, dword ptr [rip + airplay_volume]
	vmulss xmm0, xmm0, dword ptr [rip + airplay_gain]
	vucomiss xmm0, dword ptr [rip + audio_output_int_aedecc]
	jbe .Lf06aa
	vmovaps xmm13, xmmword ptr [rbp - 144]
	vmovss xmm14, dword ptr [rip + audio_output_int_aedae4]
	vmovss xmm15, dword ptr [rip + audio_output_int_aedcbc]
	vmovss xmm7, dword ptr [rip + audio_output_int_aee134]
	vbroadcastss xmm9, dword ptr [rip + audio_output_int_aedae4]
	vbroadcastss xmm10, dword ptr [rip + audio_output_int_aedcbc]
	vbroadcastss xmm11, dword ptr [rip + audio_output_int_aee134]
	lea eax, [r13 + r13]
	vxorps xmm8, xmm8, xmm8
	cmp eax, 4
	jae .Lf06ce
	xor ecx, ecx
	jmp .Lf08b7
.Lf06aa:
	vmovss xmm1, dword ptr [rip + audio_output_int_aede94]
	vucomiss xmm1, xmm0
	jbe .Lf0ad2
	lea eax, [r13 + r13]
	cmp r13d, 4
	jae .Lf06da
	xor ecx, ecx
	jmp .Lf0aa3
.Lf06ce:
	cmp eax, 16
	jae .Lf06eb
	xor ecx, ecx
	jmp .Lf082d
.Lf06da:
	cmp r13d, 32
	jae .Lf0937
	xor ecx, ecx
	jmp .Lf0a47
.Lf06eb:
	vbroadcastss ymm11, dword ptr [rip + audio_output_int_aedae4]
	vbroadcastss ymm15, dword ptr [rip + audio_output_int_aedcbc]
	vbroadcastss ymm14, dword ptr [rip + audio_output_int_aee134]
	mov ecx, eax
	vbroadcastss ymm1, xmm0
	mov rdx, r14
	and ecx, -16
	mov rsi, rcx
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf0720:
	vpmovsxwd ymm2, xmmword ptr [rdx]
	vpmovsxwd ymm3, xmmword ptr [rdx + 16]
	vbroadcastss ymm4, dword ptr [rip + int_aede0c]
	vcvtdq2ps ymm3, ymm3
	vcvtdq2ps ymm2, ymm2
	vmulps ymm2, ymm1, ymm2
	vmulps ymm3, ymm1, ymm3
	vxorps ymm5, ymm3, ymm4
	vxorps ymm7, ymm2, ymm4
	vcmpltps ymm6, ymm3, ymm5
	vmaxps ymm3, ymm5, ymm3
	vcmpltps ymm8, ymm2, ymm7
	vmaxps ymm2, ymm7, ymm2
	vaddps ymm9, ymm15, ymm2
	vaddps ymm10, ymm15, ymm3
	vcmpltps ymm5, ymm11, ymm3
	vcmpltps ymm7, ymm11, ymm2
	vmulps ymm11, ymm10, ymm14
	vaddps ymm10, ymm10, ymm14
	vmulps ymm12, ymm9, ymm14
	vaddps ymm9, ymm9, ymm14
	vdivps ymm10, ymm11, ymm10
	vdivps ymm9, ymm12, ymm9
	vbroadcastss ymm11, dword ptr [rip + audio_output_int_aedae4]
	vaddps ymm10, ymm10, ymm11
	vaddps ymm9, ymm9, ymm11
	vblendvps ymm3, ymm3, ymm10, ymm5
	vblendvps ymm2, ymm2, ymm9, ymm7
	vxorps ymm5, ymm3, ymm4
	vxorps ymm4, ymm2, ymm4
	vblendvps ymm2, ymm2, ymm4, ymm8
	vblendvps ymm3, ymm3, ymm5, ymm6
	vcvttps2dq ymm3, ymm3
	vcvttps2dq ymm2, ymm2
	vpackssdw ymm2, ymm2, ymm3
	vpermq ymm2, ymm2, 216
	vmovdqu ymmword ptr [rdx], ymm2
	add rdx, 32
	add rsi, -16
	jne .Lf0720
	vmovss xmm7, dword ptr [rip + audio_output_int_aee134]
	vbroadcastss xmm9, dword ptr [rip + audio_output_int_aedae4]
	vbroadcastss xmm10, dword ptr [rip + audio_output_int_aedcbc]
	vbroadcastss xmm11, dword ptr [rip + audio_output_int_aee134]
	vmovss xmm14, dword ptr [rip + audio_output_int_aedae4]
	vmovss xmm15, dword ptr [rip + audio_output_int_aedcbc]
	vxorps xmm8, xmm8, xmm8
	cmp ecx, eax
	je .Lf0ad2
	test al, 12
	je .Lf08b7
.Lf082d:
	mov rdx, rcx
	mov ecx, eax
	vbroadcastss xmm1, xmm0
	xor edi, edi
	and ecx, -4
	mov rsi, rcx
	sub rsi, rdx
	add rdx, rdx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf0850:
	lea r8, [rdx + 2*rdi]
	add rdi, 4
	vpmovsxwd xmm2, qword ptr [r14 + r8]
	vcvtdq2ps xmm2, xmm2
	vmulps xmm2, xmm1, xmm2
	vxorps xmm3, xmm13, xmm2
	vcmpltps xmm4, xmm2, xmm3
	vmaxps xmm2, xmm3, xmm2
	vaddps xmm5, xmm10, xmm2
	vcmpltps xmm3, xmm9, xmm2
	vmulps xmm6, xmm11, xmm5
	vaddps xmm5, xmm11, xmm5
	vdivps xmm5, xmm6, xmm5
	vaddps xmm5, xmm9, xmm5
	vblendvps xmm2, xmm2, xmm5, xmm3
	vxorps xmm3, xmm13, xmm2
	vblendvps xmm2, xmm2, xmm3, xmm4
	vcvttps2dq xmm2, xmm2
	vpackssdw xmm2, xmm2, xmm2
	vmovq qword ptr [r14 + r8], xmm2
	cmp rsi, rdi
	jne .Lf0850
	cmp ecx, eax
	je .Lf0ad2
.Lf08b7:
	sub rax, rcx
	add rcx, rcx
	xor edx, edx
	jmp .Lf08fc
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf08d0:
	vxorps xmm3, xmm13, xmm2
	vcmpltss xmm1, xmm1, xmm8
	lea rsi, [rdx + rdx]
	inc rdx
	vblendvps xmm1, xmm2, xmm3, xmm1
	add rsi, rcx
	vcvttss2si edi, xmm1
	mov word ptr [r14 + rsi], di
	cmp rax, rdx
	je .Lf0ad2
.Lf08fc:
	lea rsi, [rcx + 2*rdx]
	movsx esi, word ptr [r14 + rsi]
	vxorps xmm12, xmm12, xmm12
	vcvtsi2ss xmm1, xmm12, esi
	vmulss xmm1, xmm0, xmm1
	vxorps xmm2, xmm13, xmm1
	vmaxss xmm2, xmm2, xmm1
	vucomiss xmm2, xmm14
	jbe .Lf08d0
	vaddss xmm2, xmm15, xmm2
	vmulss xmm3, xmm2, xmm7
	vaddss xmm2, xmm2, xmm7
	vdivss xmm2, xmm3, xmm2
	vaddss xmm2, xmm14, xmm2
	jmp .Lf08d0
.Lf0937:
	mov ecx, eax
	vbroadcastss ymm1, xmm0
	xor edx, edx
	and ecx, 2147483584
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf0950:
	vpmovsxwd ymm2, xmmword ptr [r14 + 2*rdx]
	vpmovsxwd ymm3, xmmword ptr [r14 + 2*rdx + 16]
	vpmovsxwd ymm4, xmmword ptr [r14 + 2*rdx + 32]
	vpmovsxwd ymm5, xmmword ptr [r14 + 2*rdx + 48]
	vpmovsxwd ymm6, xmmword ptr [r14 + 2*rdx + 64]
	vpmovsxwd ymm7, xmmword ptr [r14 + 2*rdx + 80]
	vpmovsxwd ymm8, xmmword ptr [r14 + 2*rdx + 96]
	vpmovsxwd ymm9, xmmword ptr [r14 + 2*rdx + 112]
	vcvtdq2ps ymm3, ymm3
	vcvtdq2ps ymm2, ymm2
	vcvtdq2ps ymm5, ymm5
	vcvtdq2ps ymm4, ymm4
	vcvtdq2ps ymm7, ymm7
	vcvtdq2ps ymm6, ymm6
	vcvtdq2ps ymm9, ymm9
	vcvtdq2ps ymm8, ymm8
	vmulps ymm2, ymm1, ymm2
	vmulps ymm3, ymm1, ymm3
	vmulps ymm4, ymm1, ymm4
	vmulps ymm5, ymm1, ymm5
	vmulps ymm6, ymm1, ymm6
	vmulps ymm7, ymm1, ymm7
	vmulps ymm8, ymm8, ymm1
	vmulps ymm9, ymm9, ymm1
	vcvttps2dq ymm3, ymm3
	vcvttps2dq ymm2, ymm2
	vcvttps2dq ymm4, ymm4
	vpackssdw ymm2, ymm2, ymm3
	vcvttps2dq ymm3, ymm5
	vcvttps2dq ymm5, ymm6
	vcvttps2dq ymm6, ymm8
	vpermq ymm2, ymm2, 216
	vmovdqu ymmword ptr [r14 + 2*rdx], ymm2
	vpackssdw ymm3, ymm4, ymm3
	vcvttps2dq ymm4, ymm7
	vpermq ymm3, ymm3, 216
	vmovdqu ymmword ptr [r14 + 2*rdx + 32], ymm3
	vpackssdw ymm4, ymm5, ymm4
	vcvttps2dq ymm5, ymm9
	vpermq ymm4, ymm4, 216
	vmovdqu ymmword ptr [r14 + 2*rdx + 64], ymm4
	vpackssdw ymm5, ymm6, ymm5
	vpermq ymm5, ymm5, 216
	vmovdqu ymmword ptr [r14 + 2*rdx + 96], ymm5
	add rdx, 64
	cmp rcx, rdx
	jne .Lf0950
	cmp ecx, eax
	je .Lf0ad2
	test al, 56
	je .Lf0aa3
.Lf0a47:
	mov rdx, rcx
	mov ecx, eax
	vbroadcastss ymm1, xmm0
	xor edi, edi
	and ecx, 2147483640
	mov rsi, rcx
	sub rsi, rdx
	add edx, edx
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf0a70:
	lea r8, [rdx + 2*rdi]
	add rdi, 8
	vpmovsxwd ymm2, xmmword ptr [r14 + r8]
	vcvtdq2ps ymm2, ymm2
	vmulps ymm2, ymm1, ymm2
	vcvttps2dq ymm2, ymm2
	vextracti128 xmm3, ymm2, 1
	vpackssdw xmm2, xmm2, xmm3
	vmovdqa xmmword ptr [r14 + r8], xmm2
	cmp rsi, rdi
	jne .Lf0a70
	cmp ecx, eax
	je .Lf0ad2
.Lf0aa3:
	lea edx, [rcx + rcx]
	sub rax, rcx
	xor ecx, ecx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lf0ab0:
	lea rsi, [rdx + 2*rcx]
	inc rcx
	movsx edi, word ptr [r14 + rsi]
	vcvtsi2ss xmm1, xmm13, edi
	vmulss xmm1, xmm0, xmm1
	vcvttss2si edi, xmm1
	mov word ptr [r14 + rsi], di
	cmp rax, rcx
	jne .Lf0ab0
.Lf0ad2:
	shl r13d, 2
	mov rdi, r14
	mov esi, r13d
	vzeroupper
	call write_game_audio_ring
	mov r14d, r15d
	mov r13, rbx
	jmp .Lf04b6
	int3
	.size airplay_output_thread, . - airplay_output_thread
.endif

// Writes sound bytes to the audio ring in game memory and advances its position.
.ifndef FROM_C_write_game_audio_ring
	.section .text.write_game_audio_ring,"ax",@progbits
	.globl write_game_audio_ring
	.type write_game_audio_ring,@function
write_game_audio_ring:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r13, rdi
	lea rdi, [rip + data_5305d48]
	mov r14d, esi
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov r15, qword ptr [rip + game_audio_ring_address]
	mov rbx, qword ptr [rip + game_audio_data_address]
	mov r12d, dword ptr [rip + game_audio_ring_size]
	test r15, r15
	sete al
	test rbx, rbx
	sete cl
	or cl, al
	cmp r14d, r12d
	seta al
	or al, cl
	je .Lf3b8d
.Lf3b71:
	lea rdi, [rip + data_5305d48]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf3b8d:
	lea rdi, [r15 + 96]
	lea rsi, [rbp - 52]
	mov edx, 12
	xor ecx, ecx
	call qword ptr [rip + game_memory_read_function]
	test eax, eax
	jne .Lf3b71
	cmp dword ptr [rbp - 48], 0
	je .Lf3b71
	mov edx, dword ptr [rbp - 44]
	cmp edx, dword ptr [rip + audio_ring_generation]
	mov ecx, dword ptr [rip + game_audio_write_position]
	mov esi, dword ptr [rbp - 52]
	mov edi, ecx
	setne al
	sub edi, esi
	cmp edi, r12d
	seta dil
	or dil, al
	cmp dil, 1
	jne .Lf3bf7
	lea rdi, [rip + aRingStartAtRea]
	xor eax, eax
	call write_airplay_logf
	mov esi, dword ptr [rbp - 52]
	mov eax, dword ptr [rbp - 44]
	mov ecx, esi
	mov dword ptr [rip + audio_ring_generation], eax
	mov dword ptr [rip + game_audio_write_position], esi
.Lf3bf7:
	mov eax, r14d
	sub eax, esi
	add eax, ecx
	cmp eax, r12d
	jbe .Lf3c14
	shr r14d, 2
	lock
	add dword ptr [rip + int_53d21ec], r14d
	jmp .Lf3b71
.Lf3c14:
	lea eax, [r12 - 1]
	mov rsi, r13
	mov r13d, r14d
	and ecx, eax
	mov qword ptr [rbp - 80], rsi
	sub r12d, ecx
	cmp r12d, r14d
	cmovb r13d, r12d
	add rcx, rbx
	mov rdi, rcx
	mov edx, r13d
	mov ecx, 1
	call qword ptr [rip + game_memory_read_function]
	test eax, eax
	je .Lf3cd8
.Lf3c4b:
	lea rsi, [rbp - 72]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 72], 1000
	mulx rcx, rcx, qword ptr [rbp - 64]
	shr rcx, 18
	add rcx, rax
	sub rcx, qword ptr [rip + audio_output_long_53d21f0]
	cmp rcx, 5001
	jb .Lf3b71
	lea rsi, [rbp - 72]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 72], 1000
	lea rdi, [rip + aRingWriteTo0xL]
	mov rsi, rbx
	mulx rcx, rcx, qword ptr [rbp - 64]
	shr rcx, 18
	add rcx, rax
	xor eax, eax
	mov qword ptr [rip + audio_output_long_53d21f0], rcx
	call write_airplay_logf
	jmp .Lf3b71
.Lf3cd8:
	cmp r12d, r14d
	jae .Lf3d03
	mov rsi, qword ptr [rbp - 80]
	mov edx, r14d
	mov eax, r13d
	mov rdi, rbx
	mov ecx, 1
	sub edx, r13d
	add rsi, rax
	call qword ptr [rip + game_memory_read_function]
	test eax, eax
	jne .Lf3c4b
.Lf3d03:
	add dword ptr [rip + game_audio_write_position], r14d
	add r15, 52
	lea rsi, [rip + game_audio_write_position]
	mov edx, 4
	mov ecx, 1
	mov rdi, r15
	call qword ptr [rip + game_memory_read_function]
	jmp .Lf3b71
	int3
	int3
	int3
	.size write_game_audio_ring, . - write_game_audio_ring
.endif

// Appends sound to a station's ring in game memory when there is room.
.ifndef FROM_C_write_station_audio_ring
	.section .text.write_station_audio_ring,"ax",@progbits
	.globl write_station_audio_ring
	.type write_station_audio_ring,@function
write_station_audio_ring:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov rax, qword ptr [rsi + 88]
	mov r14d, dword ptr [rsi + 84]
	mov qword ptr [rbp - 56], r8
	mov r8, rdx
	mov r12, rcx
	mov qword ptr [rbp - 104], r9
	test rax, rax
	lea edx, [r14 - 1048577]
	sete cl
	cmp edx, 4293922815
	setb dl
	or dl, cl
	blsr ecx, r14d
	setne cl
	add rax, r14
	or cl, dl
	shr rax, 40
	setne al
	or al, cl
	jne .Lf4f59
	mov r15d, dword ptr [r8]
	mov ebx, dword ptr [r12]
	lea rax, [rdi + 96]
	mov r13, rsi
	mov qword ptr [rbp - 88], rdi
	lea rsi, [rbp - 80]
	mov edx, 24
	xor ecx, ecx
	mov qword ptr [rbp - 48], r8
	mov rdi, rax
	mov qword ptr [rbp - 96], rax
	call qword ptr [rip + game_memory_read_function]
	test eax, eax
	je .Lf4f68
.Lf4f59:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf4f68:
	mov eax, dword ptr [rbp - 60]
	mov dword ptr [r13 + 116], eax
	cmp dword ptr [rbp - 76], 0
	je .Lf4f59
	cmp dword ptr [rbp - 72], ebx
	mov rbx, qword ptr [rbp - 104]
	sete al
	sub r15d, dword ptr [rbp - 80]
	sets cl
	cmp r15d, r14d
	setbe dl
	and dl, cl
	and dl, al
	cmp ebx, r14d
	seta al
	or al, dl
	jne .Lf4f59
	mov rdi, qword ptr [rbp - 96]
	lea rsi, [rbp - 80]
	mov edx, 12
	xor ecx, ecx
	call qword ptr [rip + game_memory_read_function]
	mov rsi, qword ptr [rbp - 48]
	test eax, eax
	jne .Lf4f59
	mov eax, dword ptr [rbp - 80]
	mov ecx, dword ptr [rbp - 72]
	cmp ecx, dword ptr [r12]
	jne .Lf4fce
	mov edi, dword ptr [rsi]
	mov edx, edi
	sub edx, eax
	cmp edx, r14d
	jbe .Lf4fd6
.Lf4fce:
	mov edi, eax
	mov dword ptr [r12], ecx
	mov dword ptr [rsi], eax
.Lf4fd6:
	lea ecx, [rdi + rbx]
	sub ecx, eax
	cmp ecx, r14d
	ja .Lf4f59
	lea eax, [r14 - 1]
	mov r12d, ebx
	mov rsi, qword ptr [rbp - 56]
	mov ecx, 1
	and edi, eax
	sub r14d, edi
	cmp r14d, ebx
	cmovb r12d, r14d
	add rdi, qword ptr [r13 + 88]
	mov edx, r12d
	call qword ptr [rip + game_memory_read_function]
	mov rsi, qword ptr [rbp - 48]
	test eax, eax
	jne .Lf4f59
	cmp r14d, ebx
	jae .Lf5048
	mov rsi, qword ptr [rbp - 56]
	mov rdi, qword ptr [r13 + 88]
	mov edx, ebx
	mov eax, r12d
	mov ecx, 1
	sub edx, r12d
	add rsi, rax
	call qword ptr [rip + game_memory_read_function]
	mov rsi, qword ptr [rbp - 48]
	test eax, eax
	jne .Lf4f59
.Lf5048:
	mov rdi, qword ptr [rbp - 88]
	add dword ptr [rsi], ebx
	mov edx, 4
	mov ecx, 1
	add rdi, 52
	call qword ptr [rip + game_memory_read_function]
	jmp .Lf4f59
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size write_station_audio_ring, . - write_station_audio_ring
.endif

// Builds the windowed filter table for converting one sample rate to another.
.ifndef FROM_C_init_resampler
	.section .text.init_resampler,"ax",@progbits
	.globl init_resampler
	.type init_resampler,@function
init_resampler:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 280
	vmovsd xmm0, qword ptr [rip + long_aee840]
	vmovsd xmm2, qword ptr [rip + audio_output_long_aee7a0]
	mov r14d, edx
	mov r15d, esi
	mov rbx, rdi
	mov eax, 1
	vmovsd qword ptr [rbp - 32], xmm0
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfe720:
	mov ecx, eax
	imul ecx, eax
	vcvtsi2sd xmm1, xmm15, ecx
	vdivsd xmm1, xmm2, xmm1
	vmulsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rbp - 32]
	vaddsd xmm1, xmm1, xmm0
	vmovsd qword ptr [rbp - 32], xmm1
	vmulsd xmm1, xmm1, qword ptr [rip + audio_output_long_aee610]
	cmp eax, 62
	ja .Lfe754
	inc eax
	vucomisd xmm0, xmm1
	ja .Lfe720
.Lfe754:
	lea rdi, [rbx + 12]
	mov edx, 33288
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	test r15d, r15d
	setle al
	test r14d, r14d
	setle cl
	or cl, al
	mov eax, 1
	cmovne r14d, eax
	cmovne r15d, eax
	mov eax, r15d
	mov edx, r14d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfe790:
	mov esi, edx
	xor edx, edx
	div esi
	mov eax, esi
	test edx, edx
	jne .Lfe790
	mov eax, r14d
	xor edx, edx
	div esi
	xor edx, edx
	mov ecx, eax
	mov dword ptr [rbx], eax
	mov eax, r15d
	div esi
	cmp ecx, 256
	mov dword ptr [rbx + 4], eax
	mov eax, 256
	cmovb eax, ecx
	mov dword ptr [rbx + 8], eax
	cmp r14d, r15d
	jae .Lfe7e3
	vcvtsi2sd xmm0, xmm15, r14d
	vcvtsi2sd xmm1, xmm15, r15d
	vdivsd xmm0, xmm0, xmm1
	vmulsd xmm0, xmm0, qword ptr [rip + audio_output_long_aeef18]
	vaddsd xmm0, xmm0, xmm0
	jmp .Lfe7eb
.Lfe7e3:
	vmovsd xmm0, qword ptr [rip + audio_output_long_aeeac8]
.Lfe7eb:
	vmovsd xmm11, qword ptr [rip + audio_output_long_aee610]
	cmp esi, r14d
	jbe .Lfe809
.Lfe7f8:
	add rsp, 280
	pop rbx
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.Lfe809:
	vcvtsi2sd xmm1, xmm15, eax
	vmovsd xmm4, qword ptr [rip + audio_output_long_aeee60]
	vmovapd xmm5, xmmword ptr [rip + block_ab5910]
	vmovsd xmm9, qword ptr [rip + long_aef048]
	vmovapd xmm10, xmmword ptr [rip + block_ab8b60]
	vmovsd xmm12, qword ptr [rip + audio_output_long_aee458]
	add rbx, 532
	mov eax, eax
	xor ecx, ecx
	vxorpd xmm7, xmm7, xmm7
	vmovsd qword ptr [rbp - 40], xmm1
	vmovsd xmm1, qword ptr [rip + long_aee840]
	jmp .Lfe921
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfe860:
	vmovupd ymm3, ymmword ptr [rbp - 304]
	vbroadcastsd ymm2, xmm14
	mov rdx, rcx
	inc rcx
	shl rdx, 7
	vdivpd ymm3, ymm3, ymm2
	vcvtpd2ps xmm3, ymm3
	vmovupd xmmword ptr [rbx + rdx], xmm3
	vmovupd ymm3, ymmword ptr [rbp - 272]
	vdivpd ymm3, ymm3, ymm2
	vcvtpd2ps xmm3, ymm3
	vmovupd xmmword ptr [rbx + rdx + 16], xmm3
	vmovupd ymm3, ymmword ptr [rbp - 240]
	vdivpd ymm3, ymm3, ymm2
	vcvtpd2ps xmm3, ymm3
	vmovupd xmmword ptr [rbx + rdx + 32], xmm3
	vmovupd ymm3, ymmword ptr [rbp - 208]
	vdivpd ymm3, ymm3, ymm2
	vcvtpd2ps xmm3, ymm3
	vmovupd xmmword ptr [rbx + rdx + 48], xmm3
	vmovupd ymm3, ymmword ptr [rbp - 176]
	vdivpd ymm3, ymm3, ymm2
	vcvtpd2ps xmm3, ymm3
	vmovupd xmmword ptr [rbx + rdx + 64], xmm3
	vmovupd ymm3, ymmword ptr [rbp - 144]
	vdivpd ymm3, ymm3, ymm2
	vcvtpd2ps xmm3, ymm3
	vmovupd xmmword ptr [rbx + rdx + 80], xmm3
	vmovupd ymm3, ymmword ptr [rbp - 112]
	vdivpd ymm3, ymm3, ymm2
	vcvtpd2ps xmm3, ymm3
	vmovupd xmmword ptr [rbx + rdx + 96], xmm3
	vmovupd ymm3, ymmword ptr [rbp - 80]
	vdivpd ymm2, ymm3, ymm2
	vcvtpd2ps xmm2, ymm2
	vmovupd xmmword ptr [rbx + rdx + 112], xmm2
	cmp rcx, rax
	jae .Lfe7f8
.Lfe921:
	vmovq xmm2, rcx
	.byte 0xc5,0xe9,0x62,0x15,0x22,0x7a,0x9b,0x00
	xor edx, edx
	vxorpd xmm14, xmm14, xmm14
	vsubpd xmm2, xmm2, xmmword ptr [rip + block_ab58e0]
	vshufpd xmm3, xmm2, xmm2, 1
	vaddsd xmm2, xmm3, xmm2
	vdivsd xmm13, xmm2, qword ptr [rbp - 40]
	jmp .Lfe987
	nop dword ptr [rax]
.Lfe950:
	vdivsd xmm2, xmm6, qword ptr [rbp - 32]
.Lfe955:
	vucomisd xmm15, xmm7
	vmovapd xmm3, xmm0
	jne .Lfea10
	jp .Lfea10
.Lfe969:
	vmulsd xmm2, xmm2, xmm3
	vaddsd xmm14, xmm14, xmm2
	vmovsd qword ptr [rbp + 8*rdx - 304], xmm2
	inc rdx
	cmp rdx, 32
	je .Lfe860
.Lfe987:
	mov esi, 15
	sub esi, edx
	vcvtsi2sd xmm2, xmm0, esi
	vaddsd xmm15, xmm13, xmm2
	vxorpd xmm2, xmm2, xmm2
	vmulsd xmm3, xmm15, xmm4
	vandpd xmm6, xmm3, xmm5
	vucomisd xmm1, xmm6
	jbe .Lfe955
	vfnmadd213sd xmm3, xmm3, xmm1
	vmulsd xmm2, xmm3, qword ptr [rip + audio_output_long_aee7a0]
	mov esi, 1
	vmovapd xmm3, xmm1
	vmovapd xmm6, xmm1
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfe9d0:
	mov edi, esi
	imul edi, esi
	vcvtsi2sd xmm8, xmm0, edi
	vdivsd xmm8, xmm2, xmm8
	vmulsd xmm3, xmm8, xmm3
	vaddsd xmm6, xmm6, xmm3
	vmulsd xmm8, xmm11, xmm6
	cmp esi, 62
	ja .Lfe950
	inc esi
	vucomisd xmm3, xmm8
	ja .Lfe9d0
	jmp .Lfe950
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfea10:
	vmulsd xmm3, xmm15, xmm0
	vcvttsd2si rsi, xmm3
	vcvtsi2sd xmm6, xmm0, rsi
	vsubsd xmm3, xmm3, xmm6
	vucomisd xmm3, qword ptr [rip + long_aee9c0]
	jbe .Lfea32
	vsubsd xmm3, xmm1, xmm3
	jmp .Lfea4c
.Lfea32:
	vmovsd xmm6, qword ptr [rip + long_aee918]
	vucomisd xmm6, xmm3
	jbe .Lfea4c
	vmovsd xmm6, qword ptr [rip + long_aee438]
	vsubsd xmm3, xmm6, xmm3
.Lfea4c:
	vmulsd xmm3, xmm9, xmm3
	vxorpd xmm6, xmm10, xmm3
	vmulsd xmm6, xmm3, xmm6
	vdivsd xmm8, xmm6, qword ptr [rip + audio_output_long_aee448]
	vdivsd xmm11, xmm6, qword ptr [rip + audio_output_long_aeef70]
	vmulsd xmm8, xmm8, xmm3
	vaddsd xmm3, xmm8, xmm3
	vmulsd xmm8, xmm11, xmm8
	vdivsd xmm11, xmm6, qword ptr [rip + audio_output_long_aee7e8]
	vaddsd xmm3, xmm8, xmm3
	vmulsd xmm8, xmm11, xmm8
	vdivsd xmm11, xmm6, qword ptr [rip + audio_output_long_aeef78]
	vaddsd xmm3, xmm8, xmm3
	vmulsd xmm8, xmm11, xmm8
	vdivsd xmm11, xmm6, qword ptr [rip + audio_output_long_aeed90]
	vaddsd xmm3, xmm8, xmm3
	vmulsd xmm8, xmm11, xmm8
	vdivsd xmm11, xmm6, qword ptr [rip + audio_output_long_aeed50]
	vaddsd xmm3, xmm8, xmm3
	vmulsd xmm8, xmm11, xmm8
	vdivsd xmm11, xmm6, qword ptr [rip + audio_output_long_aee6e0]
	vaddsd xmm3, xmm8, xmm3
	vmulsd xmm8, xmm11, xmm8
	vdivsd xmm11, xmm6, qword ptr [rip + audio_output_long_aee4d8]
	vaddsd xmm3, xmm8, xmm3
	vmulsd xmm8, xmm11, xmm8
	vdivsd xmm11, xmm6, qword ptr [rip + audio_output_long_aee450]
	vaddsd xmm3, xmm8, xmm3
	vmulsd xmm8, xmm11, xmm8
	vdivsd xmm11, xmm6, qword ptr [rip + audio_output_long_aeed98]
	vdivsd xmm6, xmm6, xmm12
	vaddsd xmm3, xmm8, xmm3
	vmulsd xmm8, xmm11, xmm8
	vaddsd xmm3, xmm8, xmm3
	vmulsd xmm6, xmm8, xmm6
	vaddsd xmm3, xmm3, xmm6
	test sil, 1
	je .Lfeb18
	vxorpd xmm3, xmm10, xmm3
.Lfeb18:
	vmulsd xmm6, xmm15, xmm9
	vmovsd xmm11, qword ptr [rip + audio_output_long_aee610]
	vdivsd xmm3, xmm3, xmm6
	jmp .Lfe969
	int3
	int3
	.size init_resampler, . - init_resampler
.endif

// Converts sound to the output rate with the filter table.
.ifndef FROM_C_resample_audio
	.section .text.resample_audio,"ax",@progbits
	.globl resample_audio
	.type resample_audio,@function
resample_audio:
	test edx, edx
	jle .Lfed1e
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	vbroadcastss xmm1, dword ptr [rip + int_aedd28]
	vbroadcastss xmm2, dword ptr [rip + int_aeddd0]
	vmovss xmm3, dword ptr [rip + int_aedbf4]
	vmovss xmm4, dword ptr [rip + int_aee174]
	movsxd rbx, dword ptr [rdi]
	mov r11d, dword ptr [rdi + 12]
	mov r15d, dword ptr [rdi + 16]
	mov edx, edx
	lea r14, [rdi + 532]
	xor r9d, r9d
	vxorps xmm0, xmm0, xmm0
	xor r13d, r13d
	mov qword ptr [rsp - 8], rdx
	jmp .Lfeba4
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lfeb90:
	mov rdx, qword ptr [rsp - 8]
.Lfeb95:
	sub r11d, ebx
	inc r13
	cmp r13, rdx
	je .Lfed08
.Lfeba4:
	movsx eax, word ptr [rsi + 4*r13]
	movsxd r15, r15d
	vcvtsi2ss xmm5, xmm15, eax
	vmovss dword ptr [rdi + 4*r15 + 148], xmm5
	vmovss dword ptr [rdi + 4*r15 + 20], xmm5
	movsx eax, word ptr [rsi + 4*r13 + 2]
	vcvtsi2ss xmm5, xmm15, eax
	vmovss dword ptr [rdi + 4*r15 + 404], xmm5
	vmovss dword ptr [rdi + 4*r15 + 276], xmm5
	inc r15d
	and r15d, 31
	cmp r11d, ebx
	jge .Lfeb95
	movsxd r10, dword ptr [rdi + 4]
	mov eax, r15d
	lea rdx, [rdi + 276]
	movsxd r11, r11d
	lea rbp, [rdx + 4*rax]
	jmp .Lfec24
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfec10:
	inc r9d
	mov word ptr [rcx + 2*rdx + 2], ax
.Lfec18:
	add r11, r10
	cmp r11, rbx
	jge .Lfeb90
.Lfec24:
	cmp r9d, r8d
	jge .Lfec18
	movsxd rax, dword ptr [rdi + 8]
	mov rdx, r11
	cmp eax, ebx
	je .Lfec60
	imul rax, r11
	mov rdx, rax
	or rdx, rbx
	shr rdx, 32
	je .Lfec4e
	cqo
	idiv rbx
	mov rdx, rax
	jmp .Lfec60
.Lfec4e:
	xor edx, edx
	div ebx
	mov edx, eax
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfec60:
	movsxd rax, edx
	vxorps xmm5, xmm5, xmm5
	xor edx, edx
	vxorps xmm6, xmm6, xmm6
	shl rax, 7
	add rax, r14
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfec80:
	vmovss xmm7, dword ptr [rax + 4*rdx]
	vfmadd231ss xmm6, xmm7, dword ptr [rbp + 4*rdx - 256]
	vfmadd231ss xmm5, xmm7, dword ptr [rbp + 4*rdx]
	inc rdx
	cmp rdx, 32
	jne .Lfec80
	vcmpless xmm7, xmm0, xmm6
	mov ax, 32767
	mov r12w, 32767
	vblendvps xmm7, xmm2, xmm1, xmm7
	vaddss xmm6, xmm6, xmm7
	vucomiss xmm6, xmm3
	ja .Lfeccc
	vucomiss xmm4, xmm6
	mov r12w, 32768
	ja .Lfeccc
	vcvttss2si r12d, xmm6
.Lfeccc:
	vcmpless xmm6, xmm0, xmm5
	lea edx, [r9 + r9]
	vblendvps xmm6, xmm2, xmm1, xmm6
	movsxd rdx, edx
	vaddss xmm5, xmm5, xmm6
	mov word ptr [rcx + 2*rdx], r12w
	vucomiss xmm5, xmm3
	ja .Lfec10
	vucomiss xmm4, xmm5
	mov ax, 32768
	ja .Lfec10
	vcvttss2si eax, xmm5
	jmp .Lfec10
.Lfed08:
	mov dword ptr [rdi + 16], r15d
	mov dword ptr [rdi + 12], r11d
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	mov eax, r9d
	ret
.Lfed1e:
	xor r9d, r9d
	mov eax, r9d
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
	.size resample_audio, . - resample_audio
.endif
