// The exact code of loader/helper_requests.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Answers the menu's animation and emote file requests from its mailbox.
.ifndef FROM_C_serve_emote_requests
	.section .text.serve_emote_requests,"ax",@progbits
	.globl serve_emote_requests
	.type serve_emote_requests,@function
serve_emote_requests:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 360
	mov rbx, qword ptr [rip + menu_mailbox_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea r14, [rbx + 1144]
	je .L1a5a0
	lea rsi, [rbp - 88]
	mov rdi, r14
	mov edx, 40
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L1a5b7
.L1a5a0:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 88]
	mov rsi, r14
	mov ecx, 40
	call read_game_memory
.L1a5b7:
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .L1aa3e
	cmp dword ptr [rbp - 88], 827212104
	jne .L1aa3e
	mov r15d, dword ptr [rbp - 80]
	cmp r15d, dword ptr [rbp - 76]
	mov edx, r15d
	sete cl
	or dl, cl
	test dl, 1
	jne .L1aa3e
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov dword ptr [rbp - 92], r15d
	je .L1a60b
	lea rsi, [rbp - 88]
	mov rdi, r14
	mov edx, 40
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L1a622
.L1a60b:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 88]
	mov rsi, r14
	mov ecx, 40
	call read_game_memory
.L1a622:
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L1aa3e
	xor eax, eax
	cmp dword ptr [rbp - 80], r15d
	jne .L1aa3e
	mov rdi, qword ptr [rbp - 72]
	mov esi, dword ptr [rbp - 64]
	call is_in_menu_arena
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	js .L1aa3e
	mov eax, dword ptr [rbp - 84]
	mov r14d, dword ptr [rbp - 64]
	mov edx, 262144
	mov esi, 16384
	mov dword ptr [rbp - 44], 4294967274
	mov dword ptr [rbp - 48], 0
	cmp eax, 3
	cmove rsi, rdx
	sete dil
	cmp esi, r14d
	setae dl
	test ecx, ecx
	setne sil
	and sil, dl
	mov edx, dword ptr [rbp - 52]
	cmp edx, 1610612736
	setb r8b
	and r8b, dil
	and r8b, sil
	cmp r8b, 1
	jne .L1a715
	mov eax, edx
	lea rdx, [rip + pointer_a344a0]
	mov ecx, eax
	and eax, 268435455
	shr ecx, 28
	lea rcx, [rcx + 2*rcx]
	mov rsi, qword ptr [rdx + 8*rcx + 8]
	mov rcx, qword ptr [rdx + 8*rcx + 16]
	sub rcx, rsi
	sub rcx, rax
	jbe .L1a939
	cmp rcx, r14
	mov dword ptr [rbp - 44], 0
	cmovb r14, rcx
	mov dword ptr [rbp - 48], r14d
	test r14, r14
	je .L1a96a
	mov rdi, qword ptr [rbp - 72]
	add rsi, rax
	mov edx, r14d
	call write_menu_memory
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L1aa3e
	jmp .L1a8ae
.L1a715:
	mov edx, dword ptr [rbp - 60]
	cmp eax, 4
	sete dil
	cmp edx, 65
	setb r8b
	and r8b, dil
	and r8b, sil
	cmp r8b, 1
	jne .L1a889
	mov eax, edx
	shl eax, 5
	add eax, 256
	cmp eax, r14d
	ja .L1a939
	test edx, edx
	je .L1a8a4
	mov rdi, qword ptr [rbp - 72]
	shl edx, 2
	lea rsi, [rbp - 384]
	call read_menu_memory
	test eax, eax
	jne .L1a9d1
	mov r15d, dword ptr [rbp - 60]
	lea rdi, [rip + emote_file_chunk_buffer]
	xor esi, esi
	xor r14d, r14d
	mov edx, r15d
	shl edx, 5
	call qword ptr [rip + memset_ptr]
	test r15d, r15d
	je .L1a8a7
	lea rsi, [rip + helper_requests_int_10ea4a0]
	lea r11, [rip + helper_requests_data_174b415]
	mov edx, r15d
	mov r9d, dword ptr [rsi + 16]
	mov r13d, dword ptr [rsi + 20]
	mov r10d, dword ptr [rsi + 24]
	test r9, r9
	lea rcx, [r13 + 8*r9]
	mov qword ptr [rbp - 120], r9
	mov qword ptr [rbp - 112], r10
	sete al
	sub r11, rsi
	cmp rcx, r11
	mov qword ptr [rbp - 104], r11
	seta cl
	cmp r10, r11
	seta r15b
	add r13, rsi
	add rsi, r10
	xor r14d, r14d
	xor r12d, r12d
	or r15b, al
	mov qword ptr [rbp - 128], rsi
	or r15b, cl
	jmp .L1a7fb
.L1a7ed:
	inc r12
	mov eax, edx
	cmp r12, rax
	jae .L1aa65
.L1a7fb:
	test r15b, 1
	jne .L1a7ed
	mov eax, dword ptr [rbp + 4*r12 - 384]
	xor ecx, ecx
	mov esi, r9d
	jmp .L1a820
.L1a810:
	mov ecx, r8d
	mov r8d, esi
	inc ecx
.L1a818:
	mov esi, r8d
	cmp ecx, r8d
	jae .L1a7ed
.L1a820:
	lea r8d, [rsi + rcx]
	shr r8d
	lea edi, [8*r8]
	cmp dword ptr [r13 + rdi], eax
	jb .L1a810
	ja .L1a818
	mov ecx, dword ptr [r13 + rdi + 4]
	lea eax, [rcx + r10]
	cmp rax, r11
	jae .L1a7ed
	add rcx, qword ptr [rbp - 128]
	mov edi, r12d
	lea rax, [rip + emote_file_chunk_buffer]
	mov esi, 32
	lea rdx, [rip + aS]
	shl edi, 5
	add rdi, rax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov r11, qword ptr [rbp - 104]
	mov r10, qword ptr [rbp - 112]
	mov r9, qword ptr [rbp - 120]
	mov edx, dword ptr [rbp - 60]
	inc r14d
	mov dword ptr [rbp - 48], r14d
	jmp .L1a7ed
.L1a889:
	cmp eax, 5
	jne .L1a939
	test ecx, ecx
	je .L1a8cf
	cmp r14d, 262145
	jb .L1a8e8
	jmp .L1a939
.L1a8a4:
	xor r14d, r14d
.L1a8a7:
	mov dword ptr [rbp - 44], 0
.L1a8ae:
	mov esi, dword ptr [rbp - 84]
.L1a8b1:
	cmp esi, 3
	je .L1a96a
	cmp esi, 5
	je .L1a96a
	xor r13d, r13d
	lea r9, [rip + aOk]
	jmp .L1a94c
.L1a8cf:
	cmp r14d, 1048576
	ja .L1a939
	mov rdi, qword ptr [rbp - 72]
	mov esi, r14d
	call is_in_menu_package_area
	test eax, eax
	je .L1a939
.L1a8e8:
	lea rdi, [rip + aDataLeonidaMod_3]
	mov esi, 260
	xor eax, eax
	xor r14d, r14d
	call qword ptr [rip + open_ptr]
	test eax, eax
	js .L1aa50
	lea rsi, [rbp - 384]
	mov edi, eax
	mov r15d, eax
	call qword ptr [rip + fstat_ptr]
	test eax, eax
	je .L1aa92
.L1a921:
	call qword ptr [rip + __error_ptr]
	xor r13d, r13d
	sub r13d, dword ptr [rax]
	xor r14d, r14d
	mov dword ptr [rbp - 44], r13d
	jmp .L1ab44
.L1a939:
	mov esi, dword ptr [rbp - 84]
	mov r13d, 4294967274
	lea r9, [rip + aFailedErrno]
	xor r14d, r14d
.L1a94c:
	mov ecx, dword ptr [rbp - 64]
	mov edx, dword ptr [rbp - 52]
	neg r13d
	lea rdi, [rip + aHelperAnimsOpU]
	mov r8d, r14d
	xor eax, eax
	mov dword ptr [rsp], r13d
	call log_printf
.L1a96a:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rax, [rbx + 1172]
	je .L1a992
	lea rsi, [rbp - 48]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L1a9a9
.L1a992:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 48]
	mov rsi, rax
	mov ecx, 4
	call write_game_memory
.L1a9a9:
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L1aa3e
	lea rdi, [rbx + 1176]
	lea rsi, [rbp - 44]
	mov edx, 4
	call write_menu_memory
	test eax, eax
	je .L1a9d8
.L1a9d1:
	mov eax, 4294967295
	jmp .L1aa3e
.L1a9d8:
	add rbx, 1156
	lea rsi, [rbp - 92]
	mov edx, 4
	mov rdi, rbx
	call write_menu_memory
	test eax, eax
	mov eax, 4294967295
	jne .L1aa3e
	lea rsi, [rbp - 384]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 384], 1000
	mulx rcx, rcx, qword ptr [rbp - 376]
	shr rcx, 18
	lea rax, [rax + rcx + 3000]
	mov qword ptr [rip + next_service_at], rax
	xor eax, eax
.L1aa3e:
	add rsp, 360
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1aa50:
	call qword ptr [rip + __error_ptr]
	xor r13d, r13d
	sub r13d, dword ptr [rax]
	mov dword ptr [rbp - 44], r13d
	jmp .L1ab4d
.L1aa65:
	test edx, edx
	je .L1a8a7
	mov edi, 256
	add rdi, qword ptr [rbp - 72]
	shl edx, 5
	lea rsi, [rip + emote_file_chunk_buffer]
	call write_menu_memory
	test eax, eax
	jne .L1a9d1
	jmp .L1a8a7
.L1aa92:
	cmp word ptr [rbp - 376], 36863
	jg .L1ab3b
	mov esi, dword ptr [rbp - 52]
	mov edi, r15d
	xor edx, edx
	xor r14d, r14d
	call qword ptr [rip + lseek_ptr]
	test rax, rax
	js .L1a921
	mov edx, dword ptr [rbp - 64]
	mov r13d, 0
	mov dword ptr [rbp - 44], 0
	test edx, edx
	je .L1ab44
	xor r14d, r14d
	lea r12, [rip + emote_file_chunk_buffer]
	jmp .L1aaf5
.L1aadb:
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 4
	jne .L1ab7d
.L1aaea:
	mov edx, dword ptr [rbp - 64]
	xor r13d, r13d
	cmp r14d, edx
	jae .L1ab44
.L1aaf5:
	sub edx, r14d
	mov eax, 262144
	mov edi, r15d
	mov rsi, r12
	cmp edx, 262144
	cmovae edx, eax
	call qword ptr [rip + read_ptr]
	test rax, rax
	js .L1aadb
	je .L1ab65
	mov edi, r14d
	add rdi, qword ptr [rbp - 72]
	mov r13, rax
	mov rsi, r12
	mov edx, r13d
	call write_menu_memory
	test eax, eax
	jne .L1ab6a
	add r14d, r13d
	mov dword ptr [rbp - 48], r14d
	jmp .L1aaea
.L1ab3b:
	mov r13d, 4294967274
	xor r14d, r14d
.L1ab44:
	mov edi, r15d
	call qword ptr [rip + close_ptr]
.L1ab4d:
	mov esi, dword ptr [rbp - 84]
	test r13d, r13d
	je .L1a8b1
	lea r9, [rip + aFailedErrno]
	jmp .L1a94c
.L1ab65:
	xor r13d, r13d
	jmp .L1ab44
.L1ab6a:
	mov edi, r15d
	call qword ptr [rip + close_ptr]
	mov eax, 4294967295
	jmp .L1aa3e
.L1ab7d:
	call qword ptr [rip + __error_ptr]
	xor r13d, r13d
	sub r13d, dword ptr [rax]
	xor r14d, r14d
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 44], r13d
	jmp .L1ab44
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size serve_emote_requests, . - serve_emote_requests
.endif

// Main helper pass: serves the menu's mailboxes for saves, settings, files, logs and sensors.
.ifndef FROM_C_service_menu_requests
	.section .text.service_menu_requests,"ax",@progbits
	.globl service_menu_requests
	.type service_menu_requests,@function
service_menu_requests:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2296
	mov rax, qword ptr [rip + menu_mailbox_address]
	mov r15d, 4294967295
	test rax, rax
	je .L1c4e9
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L1abf2
	lea rsi, [rbp - 2304]
	mov rdi, rax
	mov edx, 1104
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	je .L1ac14
	jmp .L1c4e9
.L1abf2:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 2304]
	mov rsi, rax
	mov ecx, 1104
	call read_game_memory
	test eax, eax
	jne .L1c4e9
.L1ac14:
	cmp dword ptr [rbp - 2304], 827345992
	jne .L1c4e9
	mov rsi, qword ptr [rip + menu_mailbox_address]
	lea rdx, [rbp - 2296]
	add rsi, 4
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L1ac5e
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	jne .L1c4e9
	jmp .L1ac76
.L1ac5e:
	mov edi, dword ptr [rip + pid]
	mov ecx, 4
	call write_game_memory
	test eax, eax
	jne .L1c4e9
.L1ac76:
	mov rdx, qword ptr [rbp - 2288]
	mov ebx, dword ptr [rbp - 2272]
	mov eax, dword ptr [rbp - 2268]
	mov dword ptr [rbp - 76], 0
	mov dword ptr [rbp - 148], 0
	test rdx, rdx
	setne cl
	cmp ebx, 2
	setae sil
	cmp eax, 16
	setae dil
	and dil, sil
	and dil, cl
	cmp dil, 1
	jne .L1ad7d
	mov r14d, eax
	mov r12d, r14d
	imul r12d, ebx
	cmp r12d, 16384
	ja .L1ad7d
	cmp byte ptr [rip + helper_requests_byte_370a1d0], 1
	mov esi, dword ptr [rbp - 2292]
	jne .L1acec
	cmp esi, dword ptr [rip + helper_requests_int_370a1d4]
	je .L1ad16
.L1acec:
	lea rdi, [rip + aHelperMenuImag]
	mov ecx, ebx
	mov r8d, r14d
	xor eax, eax
	mov byte ptr [rip + helper_requests_byte_370a1d0], 1
	mov dword ptr [rip + helper_requests_int_370a1d4], esi
	mov dword ptr [rip + menu_request_serial], 0
	call log_printf
.L1ad16:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov rax, qword ptr [rbp - 2280]
	je .L1ad3b
	lea rsi, [rbp - 76]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L1ad52
.L1ad3b:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 76]
	mov rsi, rax
	mov ecx, 4
	call read_game_memory
.L1ad52:
	test eax, eax
	jne .L1c4e9
	mov eax, dword ptr [rbp - 76]
	mov edx, dword ptr [rip + menu_request_serial]
	cmp eax, edx
	jns .L1ad73
	xor edx, edx
	mov dword ptr [rip + menu_request_serial], 0
.L1ad73:
	mov ecx, eax
	sub ecx, edx
	jne .L1b080
.L1ad7d:
	lea rax, [rip + aOk]
	mov bl, 1
	lea r13, [rbp - 128]
	xor r15d, r15d
	mov qword ptr [rbp - 64], rax
	jmp .L1add4
.L1ad93:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 1200]
	mov ecx, 4
	call write_game_memory
	test eax, eax
	jne .L1af55
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1adc0:
	mov r15d, 1
	test bl, 1
	mov ebx, 0
	je .L1af60
.L1add4:
	mov eax, dword ptr [rbp + 4*r15 - 2256]
	mov ecx, dword ptr [rbp + 4*r15 - 2248]
	mov dword ptr [rbp - 128], 0
	mov dword ptr [rbp - 1200], eax
	test al, 1
	jne .L1adc0
	cmp eax, ecx
	je .L1adc0
	mov rax, qword ptr [rip + menu_mailbox_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rsi, [rax + 4*r15 + 48]
	je .L1ae29
	mov rdi, rsi
	mov rsi, r13
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	je .L1ae44
	jmp .L1af55
.L1ae29:
	mov edi, dword ptr [rip + pid]
	mov rdx, r13
	mov ecx, 4
	call read_game_memory
	test eax, eax
	jne .L1af55
.L1ae44:
	mov eax, dword ptr [rbp - 128]
	cmp eax, dword ptr [rbp - 1200]
	jne .L1adc0
	mov r14d, dword ptr [rbp + 4*r15 - 2240]
	lea rcx, [rip + helper_requests_pointer_a34490]
	mov r12, r13
	mov r8d, 4294967274
	mov r13, qword ptr [rcx + 8*r15]
	lea rcx, [rip + aFailedErrno]
	lea eax, [r14 - 1]
	cmp eax, 511
	ja .L1aeb4
	mov rsi, r15
	lea rax, [rbp - 2224]
	mov rdi, r13
	mov edx, r14d
	shl rsi, 9
	add rsi, rax
	call write_file_atomically
	test eax, eax
	lea rcx, [rip + aFailedErrno]
	lea rdx, [rip + aOk]
	mov r8d, eax
	cmove rcx, rdx
.L1aeb4:
	mov dword ptr [rbp - 52], r8d
	neg r8d
	lea rdi, [rip + aHelperSaveSDBy]
	mov rsi, r13
	mov edx, r14d
	xor eax, eax
	shl r15, 2
	call log_printf
	mov rax, qword ptr [rip + menu_mailbox_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rsi, [rax + r15 + 72]
	je .L1af00
	mov rdi, rsi
	lea rsi, [rbp - 52]
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L1af14
.L1af00:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 52]
	mov ecx, 4
	call write_game_memory
.L1af14:
	mov r13, r12
	test eax, eax
	jne .L1af55
	mov rax, qword ptr [rip + menu_mailbox_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rsi, [rax + r15 + 56]
	je .L1ad93
	mov rdi, rsi
	lea rsi, [rbp - 1200]
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	je .L1adc0
.L1af55:
	mov r15d, 4294967295
	jmp .L1c4e9
.L1af60:
	cmp qword ptr [rip + risky_option_started_at], 0
	mov rbx, qword ptr [rip + menu_mailbox_address]
	je .L1afdc
	lea rsi, [rbp - 1200]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 1200], 1000
	mulx rcx, rcx, qword ptr [rbp - 1192]
	shr rcx, 18
	add rcx, rax
	sub rcx, qword ptr [rip + risky_option_started_at]
	cmp rcx, 60001
	jb .L1afdc
	lea rdi, [rip + aDataLeonidaCon_3]
	call qword ptr [rip + remove_ptr]
	lea rdi, [rip + aHelperSavedSet]
	mov qword ptr [rip + risky_option_started_at], 0
	call log_line
.L1afdc:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea r12, [rbx + 1104]
	je .L1b004
	lea rsi, [rbp - 1200]
	mov rdi, r12
	mov edx, 40
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L1b01e
.L1b004:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 1200]
	mov rsi, r12
	mov ecx, 40
	call read_game_memory
.L1b01e:
	xor r14d, r14d
	test eax, eax
	jne .L1b53a
	cmp dword ptr [rbp - 1200], 826691400
	jne .L1b53a
	mov eax, dword ptr [rbp - 1192]
	cmp eax, dword ptr [rbp - 1188]
	mov edx, eax
	sete cl
	or dl, cl
	test dl, 1
	jne .L1b53a
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov dword ptr [rbp - 52], eax
	je .L1b150
	lea rsi, [rbp - 1200]
	mov rdi, r12
	mov edx, 40
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L1b16a
.L1b080:
	sub ecx, ebx
	jb .L1b09e
	mov edx, dword ptr [rip + handled_request_total]
	sub eax, ebx
	inc eax
	mov dword ptr [rip + menu_request_serial], eax
	lea ecx, [rcx + rdx + 1]
	mov dword ptr [rip + handled_request_total], ecx
.L1b09e:
	mov rdi, qword ptr [rbp - 2288]
	lea rsi, [rip + helper_requests_data_370a1e0]
	mov edx, r12d
	call read_menu_memory
	test eax, eax
	jne .L1c4e9
	mov rdi, qword ptr [rbp - 2280]
	lea rsi, [rbp - 148]
	mov edx, 4
	call read_menu_memory
	test eax, eax
	jne .L1c4e9
	mov r15d, dword ptr [rip + menu_request_serial]
	mov eax, dword ptr [rbp - 76]
	cmp r15d, eax
	jne .L1b3f6
	mov eax, r15d
.L1b0f2:
	mov ecx, dword ptr [rip + handled_request_total]
	mov dword ptr [rip + menu_request_serial], eax
	test ecx, ecx
	je .L1b135
	lea rbx, [rbp - 1200]
	lea rdx, [rip + aHelperULinesLo]
	mov esi, 64
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	movsxd rsi, eax
	mov rdi, rbx
	call append_menu_log
	mov dword ptr [rip + handled_request_total], 0
.L1b135:
	mov rdi, qword ptr [rip + stream]
	test rdi, rdi
	je .L1ad7d
	call qword ptr [rip + fflush_ptr]
	jmp .L1ad7d
.L1b150:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 1200]
	mov rsi, r12
	mov ecx, 40
	call read_game_memory
.L1b16a:
	test eax, eax
	je .L1b179
	mov r15d, 4294967295
	jmp .L1b537
.L1b179:
	xor r15d, r15d
	mov eax, dword ptr [rbp - 1192]
	cmp eax, dword ptr [rbp - 52]
	jne .L1b537
	mov esi, dword ptr [rbp - 1196]
	cmp esi, 5
	jne .L1b253
	mov edx, dword ptr [rbp - 1176]
	mov rsi, qword ptr [rbp - 1184]
	mov dword ptr [rbp - 44], 0
	mov dword ptr [rbp - 48], 0
	mov qword ptr [rbp - 128], 0
	cmp edx, 1048577
	mov edi, edx
	setb al
	cmp rsi, 65536
	setae cl
	add rdi, rsi
	cmp rdi, rsi
	seta dil
	and cl, al
	and cl, dil
	cmp cl, 1
	jne .L1b4b5
	lea rax, [rbp - 44]
	mov rdi, rsi
	mov edx, 4
	mov rsi, rax
	call read_menu_memory
	test eax, eax
	jne .L1b4a8
	cmp dword ptr [rbp - 44], 826753356
	jne .L1b4a8
	mov edi, dword ptr [rbp - 1176]
	lea rsi, [rbp - 128]
	lea rdx, [rbp - 48]
	call load_language_file
	mov ecx, dword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 1184]
	mov dword ptr [rbp - 152], eax
	test eax, eax
	je .L1c6bb
	mov edx, dword ptr [rbp - 1176]
	mov r9d, eax
	lea r8, [rip + aFailedErrno]
	jmp .L1b4ce
.L1b253:
	lea eax, [rsi - 10]
	cmp eax, 2
	ja .L1b309
	cmp dword ptr [rbp - 1176], 16096
	mov rdi, qword ptr [rbp - 1184]
	mov dword ptr [rbp - 128], 0
	mov dword ptr [rbp - 44], 0
	lea rcx, [rdi - 65536]
	sete al
	cmp rcx, -81632
	setb cl
	and cl, al
	cmp cl, 1
	jne .L1b3d4
	lea rsi, [rbp - 128]
	mov edx, 4
	call read_menu_memory
	mov esi, dword ptr [rbp - 1196]
	test eax, eax
	jne .L1b3d4
	cmp dword ptr [rbp - 128], 826753356
	jne .L1b3d4
	mov rax, qword ptr [rbp - 1184]
	mov edx, dword ptr [rbp - 1176]
	mov edi, esi
	lea rcx, [rbp - 44]
	mov rsi, rax
	call handle_teleport_request
	mov esi, dword ptr [rbp - 1196]
	mov edx, dword ptr [rbp - 44]
	mov r8d, eax
	mov dword ptr [rbp - 48], eax
	test eax, eax
	lea rax, [rip + aOk]
	lea rcx, [rip + aFailedErrno]
	cmove rcx, rax
	jmp .L1b3ea
.L1b309:
	lea eax, [rsi - 13]
	cmp eax, 4
	jb .L1b31a
	cmp esi, 19
	jne .L1c768
.L1b31a:
	mov eax, dword ptr [rbp - 1176]
	mov rdi, qword ptr [rbp - 1184]
	mov dword ptr [rbp - 128], 0
	mov dword ptr [rbp - 44], 0
	cmp eax, 19752
	sete cl
	cmp eax, 35176
	mov eax, eax
	sete dl
	or dl, cl
	cmp rdi, 65536
	setae cl
	add rax, rdi
	and cl, dl
	cmp rax, rdi
	seta al
	and al, cl
	cmp al, 1
	jne .L1b451
	lea rsi, [rbp - 128]
	mov edx, 4
	call read_menu_memory
	mov esi, dword ptr [rbp - 1196]
	test eax, eax
	jne .L1b451
	cmp dword ptr [rbp - 128], 826753356
	jne .L1b451
	mov rax, qword ptr [rbp - 1184]
	mov edx, dword ptr [rbp - 1176]
	mov edi, esi
	lea rcx, [rbp - 44]
	mov rsi, rax
	call handle_spooner_file_request
	mov esi, dword ptr [rbp - 1196]
	mov edx, dword ptr [rbp - 44]
	mov r8d, eax
	mov dword ptr [rbp - 48], eax
	test eax, eax
	lea rax, [rip + aOk]
	lea rcx, [rip + aFailedErrno]
	cmove rcx, rax
	jmp .L1b467
.L1b3d4:
	mov dword ptr [rbp - 48], 4294967274
	lea rcx, [rip + aFailedErrno]
	mov r8d, 4294967274
	xor edx, edx
.L1b3ea:
	neg r8d
	lea rdi, [rip + aHelperSavedLoc]
	jmp .L1b471
.L1b3f6:
	lea r13d, [r14 - 1]
	jmp .L1b43b
.L1b3fc:
	mov eax, r15d
	xor edx, edx
	div ebx
	imul rdx, r14
	lea rax, [rip + helper_requests_data_370a1e0]
	lea r12, [rdx + rax]
	mov rdi, r12
	mov byte ptr [r13 + r12], 0
	call qword ptr [rip + strlen_ptr]
	mov rdi, r12
	mov rsi, rax
	call append_menu_log
	mov eax, dword ptr [rbp - 76]
.L1b42f:
	inc r15d
	cmp r15d, eax
	je .L1b0f2
.L1b43b:
	lea ecx, [rbx + r15]
	sub ecx, dword ptr [rbp - 148]
	test ecx, ecx
	jg .L1b3fc
	inc dword ptr [rip + handled_request_total]
	jmp .L1b42f
.L1b451:
	mov dword ptr [rbp - 48], 4294967274
	lea rcx, [rip + aFailedErrno]
	mov r8d, 4294967274
	xor edx, edx
.L1b467:
	neg r8d
	lea rdi, [rip + aHelperXmlRecor]
.L1b471:
	xor eax, eax
	call log_printf
	lea rdi, [rbx + 1132]
	lea rsi, [rbp - 44]
	mov edx, 4
	call write_menu_memory
	mov r15d, 4294967295
	test eax, eax
	jne .L1b537
	lea rdi, [rbx + 1136]
	lea rsi, [rbp - 48]
	jmp .L1b50c
.L1b4a8:
	mov rsi, qword ptr [rbp - 1184]
	mov edx, dword ptr [rbp - 1176]
.L1b4b5:
	mov dword ptr [rbp - 152], 4294967274
	lea r8, [rip + aFailedErrno]
	mov r9d, 4294967274
	xor ecx, ecx
.L1b4ce:
	neg r9d
	lea rdi, [rip + aHelperLanguage]
	xor eax, eax
	call log_printf
	lea rdi, [rbx + 1132]
	lea rsi, [rbp - 48]
	mov edx, 4
	call write_menu_memory
	mov r15d, 4294967295
	test eax, eax
	jne .L1b537
	lea rdi, [rbx + 1136]
	lea rsi, [rbp - 152]
.L1b50c:
	mov edx, 4
	call write_menu_memory
	test eax, eax
	jne .L1b537
	add rbx, 1116
	lea rsi, [rbp - 52]
	mov edx, 4
	mov rdi, rbx
	call write_menu_memory
	neg eax
	sbb r15d, r15d
.L1b537:
	mov r14d, r15d
.L1b53a:
	movabs r12, 627065227324
	call serve_emote_requests
	mov ebx, eax
	call serve_data_file_pages
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov r15d, eax
	mov eax, dword ptr [rip + vipatch_applied_mask]
	mov dword ptr [rbp - 128], 0
	mov dword ptr [rbp - 64], eax
	je .L1b583
	lea rdi, [r12 + 4]
	lea rsi, [rbp - 128]
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L1b59c
.L1b583:
	mov edi, dword ptr [rip + pid]
	lea rsi, [r12 + 4]
	lea rdx, [rbp - 128]
	mov ecx, 4
	call read_game_memory
.L1b59c:
	mov r13d, 4294967295
	test eax, eax
	jne .L1b727
	mov edx, dword ptr [rbp - 128]
	xor r13d, r13d
	mov eax, edx
	mov ecx, edx
	and eax, 100663295
	and ecx, 4194303
	or eax, 33554432
	cmp byte ptr [rip + is_menu_service_allowed], 1
	mov dword ptr [rbp - 128], ecx
	mov dword ptr [rbp - 52], eax
	jne .L1b727
	xor ecx, ecx
	mov dword ptr [rbp - 44], 0
	test edx, edx
	js .L1b710
	cmp eax, dword ptr [rip + vipatch_config_mask]
	je .L1b710
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L1b612
	lea rsi, [rbp - 44]
	mov rdi, r12
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L1b629
.L1b612:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 44]
	mov rsi, r12
	mov ecx, 4
	call read_game_memory
.L1b629:
	xor ecx, ecx
	test eax, eax
	jne .L1b710
	cmp dword ptr [rbp - 44], 1
	jne .L1b710
	mov eax, dword ptr [rbp - 52]
	cmp eax, dword ptr [rip + helper_requests_int_401a0e0]
	jne .L1b6cf
	cmp qword ptr [rip + code_toggle_address], 0
	je .L1b6cf
	lea rsi, [rbp - 1200]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 1200], 1000
	mulx rcx, rcx, qword ptr [rbp - 1192]
	shr rcx, 18
	add rcx, rax
	sub rcx, qword ptr [rip + code_toggle_address]
	cmp rcx, 1500
	jb .L1b717
	mov edi, dword ptr [rbp - 52]
	mov qword ptr [rip + code_toggle_address], 0
	call save_vipatch_config
	lea rdi, [r12 + 16]
	lea rsi, [rbp - 52]
	mov edx, 4
	call write_menu_memory
	mov r13d, 4294967295
	test eax, eax
	jne .L1b727
	jmp .L1b717
.L1b6cf:
	lea rsi, [rbp - 1200]
	mov edi, 4
	mov dword ptr [rip + helper_requests_int_401a0e0], eax
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 1200], 1000
	mulx rcx, rcx, qword ptr [rbp - 1192]
	shr rcx, 18
	add rcx, rax
	or rcx, 1
.L1b710:
	mov qword ptr [rip + code_toggle_address], rcx
.L1b717:
	xor r13d, r13d
	cmp byte ptr [rip + is_game_code_locked], 0
	je .L1bd56
.L1b727:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov dword ptr [rbp - 1200], 0
	je .L1b757
	lea rdi, [r12 + 14236]
	lea rsi, [rbp - 1200]
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L1b776
.L1b757:
	mov edi, dword ptr [rip + pid]
	lea rsi, [r12 + 14236]
	lea rdx, [rbp - 1200]
	mov ecx, 4
	call read_game_memory
.L1b776:
	or ebx, r14d
	mov r14d, 4294967295
	test eax, eax
	je .L1b875
.L1b787:
	lea rsi, [rbp - 1200]
	mov edi, 4
	mov dword ptr [rbp - 64], r14d
	or ebx, r15d
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rcx, qword ptr [rbp - 1200], 1000
	xor r14d, r14d
	mulx rax, rax, qword ptr [rbp - 1192]
	shr rax, 18
	add rax, rcx
	cmp rax, qword ptr [rip + helper_requests_long_401a100]
	jb .L1bb60
	add rax, 500
	cmp byte ptr [rip + helper_requests_byte_401a128], 0
	mov qword ptr [rip + helper_requests_long_401a100], rax
	jne .L1b989
	lea r15, [rip + mutex]
	mov rdi, r15
	call qword ptr [rip + pthread_mutex_lock_ptr]
	lea rdi, [rip + aLibkernelSysSp_0]
	mov esi, 1
	.byte 0x67,0xe8,0x6f,0x81,0x05,0x00
	mov rdi, r15
	mov r14, rax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov byte ptr [rip + helper_requests_byte_401a128], 1
	test r14, r14
	je .L1b941
	lea r15, [rip + dlsym]
	lea rsi, [rip + aScekernelgetcp]
	mov rdi, r14
	call r15
	lea rsi, [rip + aScekernelgetso]
	mov rdi, r14
	mov qword ptr [rip + loader_symbol_a], rax
	call r15
	lea rsi, [rip + aScekernelgetcu]
	mov rdi, r14
	mov qword ptr [rip + loader_symbol_b], rax
	call r15
	mov qword ptr [rip + loader_module_handle], rax
	jmp .L1b948
.L1b875:
	xor eax, eax
	cmp dword ptr [rbp - 1200], 1
	sete al
	xor r14d, r14d
	cmp byte ptr [rip + is_menu_service_allowed], 1
	mov dword ptr [rbp - 1200], eax
	jne .L1b787
	test byte ptr [rip + is_game_code_locked], 1
	jne .L1b787
	cmp dword ptr [rip + code_toggle_value], eax
	je .L1b787
	cmp dword ptr [rip + code_toggle_tries], 2
	jg .L1b787
	mov ecx, dword ptr [rip + fd]
	mov dword ptr [rbp - 64], ecx
	test ecx, ecx
	js .L1bf0f
.L1b8ce:
	xor edx, edx
	xor esi, esi
	test eax, eax
	lea r14, [rip + helper_requests_data_a35f80]
	mov rdi, qword ptr [rip + game_image_base]
	sete sil
	setne dl
	mov eax, esi
	shl eax, 5
	lea eax, [rax + 2*rax]
	lea r8, [r14 + rax]
	add rdi, qword ptr [rax + r14]
	mov ecx, dword ptr [rax + r14 + 8]
	mov rsi, qword ptr [r8 + 8*rsi + 16]
	mov rdx, qword ptr [r8 + 8*rdx + 16]
	call patch_game_code
	mov edx, dword ptr [rbp - 1200]
	xor ecx, ecx
	test eax, eax
	js .L1c085
	cmp eax, 2
	sete cl
	test edx, edx
	setne sil
	test cl, sil
	je .L1c08e
	mov r9d, 2
	xor ecx, ecx
	xor edx, edx
	jmp .L1c602
.L1b941:
	mov rax, qword ptr [rip + loader_module_handle]
.L1b948:
	cmp qword ptr [rip + loader_symbol_a], 0
	lea rcx, [rip + aOk]
	lea rdi, [rip + aMissing]
	mov rsi, rcx
	mov rdx, rcx
	cmove rsi, rdi
	cmp qword ptr [rip + loader_symbol_b], 0
	cmove rdx, rdi
	test rax, rax
	cmove rcx, rdi
	lea rdi, [rip + aHelperSensorFu]
	xor eax, eax
	call log_printf
.L1b989:
	mov dword ptr [rip + request_reply_header], 827216712
	inc dword ptr [rip + helper_requests_int_401a10c]
	mov rcx, qword ptr [rip + loader_symbol_a]
	vxorps xmm0, xmm0, xmm0
	mov r14d, 4294967294
	mov eax, 4294967294
	mov dword ptr [rbp - 128], 4294966296
	mov dword ptr [rbp - 52], 4294966296
	mov word ptr [rbp - 44], 65535
	vmovups ymmword ptr [rbp - 1200], ymm0
	test rcx, rcx
	je .L1b9d9
	lea rdi, [rbp - 128]
	vzeroupper
	call rcx
.L1b9d9:
	mov dword ptr [rip + request_reply_field_a], eax
	mov rax, qword ptr [rip + loader_symbol_b]
	test rax, rax
	je .L1b9f9
	lea rsi, [rbp - 52]
	xor edi, edi
	vzeroupper
	call rax
	mov r14d, eax
.L1b9f9:
	mov rax, qword ptr [rip + loader_module_handle]
	mov dword ptr [rip + request_reply_field_b], r14d
	test rax, rax
	je .L1ba1e
	lea rdi, [rbp - 44]
	lea rsi, [rbp - 1200]
	vzeroupper
	call rax
	jmp .L1ba23
.L1ba1e:
	mov eax, 4294967294
.L1ba23:
	mov dword ptr [rip + helper_requests_int_401a124], eax
	mov edx, dword ptr [rip + request_reply_field_a]
	test edx, edx
	jne .L1ba54
	mov ecx, 4294967165
	add ecx, dword ptr [rbp - 128]
	xor edx, edx
	cmp ecx, 4294967165
	ja .L1ba54
	mov edx, 4294967295
	mov dword ptr [rip + request_reply_field_a], 4294967295
.L1ba54:
	mov r8d, dword ptr [rip + request_reply_field_b]
	test r8d, r8d
	jne .L1ba83
	mov ecx, 4294967165
	add ecx, dword ptr [rbp - 52]
	xor r8d, r8d
	cmp ecx, 4294967165
	ja .L1ba83
	mov r8d, 4294967295
	mov dword ptr [rip + request_reply_field_b], 4294967295
.L1ba83:
	movzx esi, word ptr [rbp - 44]
	test eax, eax
	sete cl
	movzx r9d, si
	cmp r9w, 1025
	setae sil
	and sil, cl
	cmp sil, 1
	jne .L1bab2
	mov eax, 4294967295
	mov dword ptr [rip + helper_requests_int_401a124], 4294967295
.L1bab2:
	mov esi, dword ptr [rbp - 128]
	mov ecx, dword ptr [rbp - 52]
	mov dword ptr [rip + helper_requests_int_401a110], esi
	mov dword ptr [rip + helper_requests_int_401a114], ecx
	mov dword ptr [rip + helper_requests_int_401a118], r9d
	cmp edx, dword ptr [rip + helper_requests_int_3565fc0]
	jne .L1bae4
	cmp r8d, dword ptr [rip + helper_requests_int_3565fc4]
	jne .L1bae4
	cmp eax, dword ptr [rip + helper_requests_int_3565fc8]
	je .L1bb0b
.L1bae4:
	mov dword ptr [rip + helper_requests_int_3565fc8], eax
	mov dword ptr [rsp], eax
	lea rdi, [rip + aHelperSensorsC]
	xor eax, eax
	mov dword ptr [rip + helper_requests_int_3565fc0], edx
	mov dword ptr [rip + helper_requests_int_3565fc4], r8d
	vzeroupper
	call log_printf
.L1bb0b:
	mov eax, 1824
	add rax, qword ptr [rip + menu_mailbox_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L1bb3e
	lea rsi, [rip + request_reply_header]
	mov rdi, rax
	mov edx, 32
	mov ecx, 1
	vzeroupper
	call copy_game_memory_direct
	jmp .L1bb5b
.L1bb3e:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + request_reply_header]
	mov rsi, rax
	mov ecx, 32
	vzeroupper
	call write_game_memory
.L1bb5b:
	neg eax
	sbb r14d, r14d
.L1bb60:
	or ebx, r13d
	cmp byte ptr [rip + helper_requests_byte_401a148], 0
	mov r13, qword ptr [rip + menu_mailbox_address]
	jne .L1bc99
	lea rdi, [rip + aDataLeonidaWeb_1]
	lea rsi, [rip + modes]
	mov byte ptr [rip + helper_requests_byte_401a148], 1
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L1bc99
	lea rdi, [rip + th]
	mov edx, 1064
	xor esi, esi
	mov r15, rax
	call qword ptr [rip + memset_ptr]
	lea r12, [rip + web_request_url]
	movabs rax, 4296015872
	mov esi, 1
	mov edx, 1023
	mov rcx, r15
	mov rdi, r12
	mov qword ptr [rip + web_request_limits], rax
	call qword ptr [rip + fread_ptr]
	lea rcx, [rip + th]
	mov byte ptr [rax + rcx + 40], 0
	jmp .L1bbf8
	.byte 0x66,0x90
.L1bbf0:
	mov byte ptr [r12], 10
.L1bbf5:
	inc r12
.L1bbf8:
	movzx eax, byte ptr [r12]
	cmp eax, 13
	je .L1bbf0
	test eax, eax
	jne .L1bbf5
	mov rdi, r15
	call qword ptr [rip + fclose_ptr]
	lea rdi, [rip + aWebProbeOfTheU]
	xor eax, eax
	call log_printf
	lea r15, [rbp - 1200]
	mov rdi, r15
	call qword ptr [rip + pthread_attr_init_ptr]
	mov esi, 1048576
	mov rdi, r15
	call qword ptr [rip + pthread_attr_setstacksize_ptr]
	lea rdi, [rip + th]
	lea rdx, [rip + web_fetch_thread]
	mov rsi, r15
	xor ecx, ecx
	mov dword ptr [rip + is_web_fetch_done], 0
	mov dword ptr [rip + is_web_fetch_started], 1
	mov dword ptr [rip + is_web_fetch_cancelled], 0
	call qword ptr [rip + pthread_create_ptr]
	mov rdi, r15
	mov r12d, eax
	call qword ptr [rip + pthread_attr_destroy_ptr]
	test r12d, r12d
	je .L1bc99
	lea rdi, [rip + aWebProbeThread]
	mov dword ptr [rip + is_web_fetch_started], 0
	call log_line
.L1bc99:
	or ebx, dword ptr [rbp - 64]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea r15, [r13 + 1856]
	je .L1bcc1
	lea rsi, [rbp - 128]
	mov rdi, r15
	mov edx, 40
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L1bcd8
.L1bcc1:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 128]
	mov rsi, r15
	mov ecx, 40
	call read_game_memory
.L1bcd8:
	mov ecx, eax
	or ebx, r14d
	xor eax, eax
	test ecx, ecx
	jne .L1c4ce
	cmp dword ptr [rbp - 128], 826431304
	jne .L1c4ce
	cmp dword ptr [rip + is_web_fetch_started], 0
	je .L1c2e8
	cmp dword ptr [rip + is_web_fetch_done], 0
	je .L1c2e8
	mov rdi, qword ptr [rip + th]
	xor esi, esi
	call qword ptr [rip + pthread_join_ptr]
	mov dword ptr [rip + is_web_fetch_started], 0
	mov dword ptr [rbp - 1200], 0
	cmp dword ptr [rip + data_401a174], 0
	mov r12d, dword ptr [rip + web_fetch_result]
	je .L1be8e
	lea rdi, [rip + aWebProbeDone]
	call log_line
	jmp .L1c29a
.L1bd56:
	mov eax, 4290787839
	and eax, dword ptr [rbp - 128]
	mov ecx, dword ptr [rip + requested_patch_mask]
	and ecx, eax
	mov dword ptr [rip + requested_patch_mask], ecx
	xor ecx, eax
	mov eax, dword ptr [rip + vipatch_applied_mask]
	mov dword ptr [rbp - 128], ecx
	cmp ecx, eax
	je .L1b727
	cmp dword ptr [rip + ps5debug_reconnect_tries], 2
	jg .L1b727
	mov r13d, dword ptr [rip + fd]
	test r13d, r13d
	js .L1c0f9
	mov dword ptr [rbp - 132], r13d
	mov dword ptr [rbp - 144], r14d
	lea r12, [rip + aHelperConnecti]
.L1bdb1:
	lea r14, [rip + helper_requests_pointer_a349a0]
	xor r13d, r13d
	mov dword ptr [rbp - 72], r15d
	jmp .L1be2f
.L1bdc1:
	lea r9, [rip + aWriteFailed_0]
	lea rcx, [rip + aLeftAsAnotherT]
	cmove r9, rcx
	test eax, eax
	mov eax, dword ptr [rip + vipatch_applied_mask]
	lea rcx, [rip + aWritten]
	cmove r9, rcx
.L1bde6:
	xor eax, r15d
	mov dword ptr [rip + vipatch_applied_mask], eax
.L1bdef:
	mov rax, qword ptr [r14]
	mov rcx, qword ptr [rip + game_image_base]
	mov rsi, qword ptr [r14 - 16]
	lea rdi, [rip + aCodeToggleSSAt]
	lea rdx, [rip + aOff_0]
	mov r8, r12
	add rcx, qword ptr [rax]
	xor eax, eax
	call log_printf
	mov eax, dword ptr [rip + vipatch_applied_mask]
.L1be1e:
	inc r13
	add r14, 48
	cmp r13, 22
	je .L1bf3d
.L1be2f:
	mov ecx, dword ptr [rbp - 128]
	mov edx, ecx
	xor edx, eax
	bt edx, r13d
	jae .L1be1e
	mov edx, 1
	shlx r15d, edx, r13d
	and ecx, r15d
	jne .L1be1e
	lea r9, [rip + aLeftAsAnotherT]
	test dword ptr [rip + vipatch_failed_mask], r15d
	jne .L1bde6
	mov edi, r13d
	xor esi, esi
	call apply_vipatch
	cmp eax, 1
	jbe .L1bdc1
	inc dword ptr [rip + ps5debug_reconnect_tries]
	cmp eax, 2
	lea r9, [rip + aWriteFailed_0]
	lea rax, [rip + aOtherBytesTher_1]
	cmove r9, rax
	jmp .L1bdef
.L1be8e:
	mov eax, dword ptr [rbp - 120]
	cmp eax, dword ptr [rip + web_request_id]
	jne .L1c29a
	test al, 1
	sete al
	cmp r12d, -100
	setne cl
	and cl, al
	cmp cl, 1
	jne .L1c29a
	mov r14, r13
	lea rax, [rip + aError_1]
	xor r13d, r13d
	mov qword ptr [rbp - 64], rax
	test r12d, r12d
	jne .L1beec
	mov rdi, qword ptr [rbp - 112]
	mov r12d, 4294967286
	cmp rdi, 65536
	jb .L1beec
	mov eax, dword ptr [rbp - 104]
	cmp eax, dword ptr [rip + web_page_size]
	jae .L1c82f
.L1beec:
	mov esi, dword ptr [rbp - 120]
	mov rdi, r15
	mov edx, r12d
	mov ecx, r13d
	call publish_web_result
	test eax, eax
	je .L1c275
.L1bf05:
	mov eax, 4294967295
	jmp .L1c4ce
.L1bf0f:
	call connect_ps5debug
	test eax, eax
	je .L1c140
	inc dword ptr [rip + code_toggle_tries]
	mov edi, dword ptr [rip + fd]
	call qword ptr [rip + close_ptr]
	mov dword ptr [rip + fd], 4294967295
	jmp .L1b787
.L1bf3d:
	lea r15, [rip + helper_requests_pointer_a349a0]
	xor r14d, r14d
	jmp .L1bf9a
.L1bf49:
	or dword ptr [rip + vipatch_failed_mask], r13d
	xor dword ptr [rip + vipatch_applied_mask], r13d
	lea r9, [rip + aAlreadyThereAn]
.L1bf5e:
	mov rax, qword ptr [r15]
	mov rcx, qword ptr [rip + game_image_base]
	mov rsi, qword ptr [r15 - 16]
	lea rdi, [rip + aCodeToggleSSAt]
	lea rdx, [rip + aOn_0]
	mov r8, r12
	add rcx, qword ptr [rax]
	xor eax, eax
	call log_printf
	mov eax, dword ptr [rip + vipatch_applied_mask]
.L1bf8d:
	inc r14
	add r15, 48
	cmp r14, 22
	je .L1c00d
.L1bf9a:
	mov ecx, dword ptr [rbp - 128]
	mov edx, ecx
	xor edx, eax
	bt edx, r14d
	jae .L1bf8d
	mov edx, 1
	shlx r13d, edx, r14d
	and ecx, r13d
	je .L1bf8d
	mov edi, r14d
	mov esi, 1
	call apply_vipatch
	test eax, eax
	je .L1bfe8
	cmp eax, 1
	je .L1bf49
	cmp eax, 2
	jne .L1bffb
	or dword ptr [rip + requested_patch_mask], r13d
	lea r9, [rip + aOtherBytesTher_1]
	jmp .L1bf5e
.L1bfe8:
	xor dword ptr [rip + vipatch_applied_mask], r13d
	lea r9, [rip + aWritten]
	jmp .L1bf5e
.L1bffb:
	inc dword ptr [rip + ps5debug_reconnect_tries]
	lea r9, [rip + aWriteFailed_0]
	jmp .L1bf5e
.L1c00d:
	mov ecx, dword ptr [rbp - 64]
	mov r15d, dword ptr [rbp - 72]
	mov r14d, dword ptr [rbp - 144]
	movabs r12, 627065227324
	xor ecx, eax
	test ecx, 1536
	je .L1c189
	mov ecx, 2
	test eax, 1024
	jne .L1c045
	mov ecx, dword ptr [rip + int_36ca1c0]
.L1c045:
	test eax, 512
	mov edx, 1
	cmove edx, ecx
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov dword ptr [rbp - 1200], edx
	je .L1c15f
	lea rdi, [r12 + 12]
	lea rsi, [rbp - 1200]
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L1c17b
.L1c085:
	xor esi, esi
	xor edi, edi
	jmp .L1c58a
.L1c08e:
	mov dword ptr [rbp - 72], eax
	xor eax, eax
	xor esi, esi
	test edx, edx
	mov rdi, qword ptr [rip + game_image_base]
	sete sil
	setne al
	mov ecx, esi
	shl ecx, 5
	lea rdx, [rcx + r14]
	add rdi, qword ptr [rcx + r14 + 32]
	mov ecx, dword ptr [rcx + r14 + 40]
	mov rsi, qword ptr [rdx + 8*rsi + 48]
	mov rdx, qword ptr [rdx + 8*rax + 48]
	call patch_game_code
	mov edx, dword ptr [rbp - 1200]
	test eax, eax
	js .L1c14b
	cmp eax, 2
	sete al
	test edx, edx
	setne cl
	test al, cl
	je .L1c205
	mov esi, 1
	mov edi, 1
.L1c0ee:
	mov r9d, 2
	jmp .L1c59e
.L1c0f9:
	call connect_ps5debug
	test eax, eax
	je .L1c4fe
	mov esi, dword ptr [rip + ps5debug_reconnect_tries]
	lea rdi, [rip + aCodeTogglePs5d]
	xor eax, eax
	xor r13d, r13d
	inc esi
	mov dword ptr [rip + ps5debug_reconnect_tries], esi
	call log_printf
	mov edi, dword ptr [rip + fd]
	call qword ptr [rip + close_ptr]
	mov dword ptr [rip + fd], 4294967295
	jmp .L1b727
.L1c140:
	mov eax, dword ptr [rbp - 1200]
	jmp .L1b8ce
.L1c14b:
	mov edi, 1
	mov esi, 1
.L1c155:
	mov eax, dword ptr [rbp - 72]
	xor ecx, ecx
	jmp .L1c58a
.L1c15f:
	mov edi, dword ptr [rip + pid]
	lea rsi, [r12 + 12]
	lea rdx, [rbp - 1200]
	mov ecx, 4
	call write_game_memory
.L1c17b:
	mov r13d, 4294967295
	test eax, eax
	jne .L1b727
.L1c189:
	cmp dword ptr [rbp - 132], 0
	js .L1c1b1
	cmp byte ptr [rip + is_ps5debug_broken], 1
	mov eax, dword ptr [rip + ps5debug_reconnect_tries]
	jne .L1c1d4
	inc eax
	xor r13d, r13d
	mov dword ptr [rip + ps5debug_reconnect_tries], eax
	jmp .L1b727
.L1c1b1:
	mov edi, dword ptr [rip + fd]
	call qword ptr [rip + close_ptr]
	mov eax, dword ptr [rip + ps5debug_reconnect_tries]
	mov dword ptr [rip + fd], 4294967295
	mov byte ptr [rip + is_ps5debug_broken], 0
.L1c1d4:
	cmp eax, 3
	jl .L1c1e5
	lea rdi, [rip + aCodeToggleGivi]
	call log_line
.L1c1e5:
	lea rdi, [r12 + 8]
	lea rsi, [rip + vipatch_applied_mask]
	mov edx, 4
	call write_menu_memory
	neg eax
	sbb r13d, r13d
	jmp .L1b727
.L1c205:
	xor eax, eax
	xor esi, esi
	test edx, edx
	mov ecx, 2
	mov rdi, qword ptr [rip + game_image_base]
	sete sil
	setne al
	sub ecx, esi
	shl ecx, 5
	lea rdx, [r14 + rcx]
	add rdi, qword ptr [rcx + r14]
	mov ecx, dword ptr [rcx + r14 + 8]
	mov rsi, qword ptr [rdx + 8*rsi + 16]
	mov rdx, qword ptr [rdx + 8*rax + 16]
	call patch_game_code
	mov edx, dword ptr [rbp - 1200]
	test eax, eax
	js .L1c57b
	cmp eax, 2
	mov esi, 2
	mov r9d, 2
	sete al
	test edx, edx
	setne cl
	test al, cl
	je .L1c6fc
	mov edi, 2
	jmp .L1c59e
.L1c275:
	mov esi, dword ptr [rbp - 120]
	mov r8d, dword ptr [rip + web_fetch_system_error]
	mov rdx, qword ptr [rbp - 64]
	lea rdi, [rip + aWebRequestUAns]
	mov ecx, r12d
	mov r9d, r13d
	xor eax, eax
	call log_printf
	mov r13, r14
.L1c29a:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov dword ptr [rip + helper_request_descriptor], 4294967295
	je .L1c2c2
	lea rsi, [rbp - 128]
	mov rdi, r15
	mov edx, 40
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L1c2d9
.L1c2c2:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 128]
	mov rsi, r15
	mov ecx, 40
	call read_game_memory
.L1c2d9:
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L1c4ce
.L1c2e8:
	cmp dword ptr [rip + is_web_fetch_started], 0
	jne .L1c332
	mov r12d, dword ptr [rbp - 120]
	cmp r12d, dword ptr [rbp - 116]
	mov ecx, r12d
	sete al
	or cl, al
	test cl, 1
	jne .L1c332
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov dword ptr [rbp - 52], 0
	je .L1c40e
	lea rsi, [rbp - 128]
	mov rdi, r15
	mov edx, 40
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L1c425
.L1c332:
	cmp dword ptr [rip + is_web_fetch_started], 0
	je .L1c383
	cmp dword ptr [rip + data_401a174], 0
	jne .L1c383
	mov eax, dword ptr [rbp - 120]
	cmp eax, dword ptr [rip + web_request_id]
	je .L1c383
	cmp dword ptr [rip + is_web_fetch_cancelled], 0
	jne .L1c383
	mov dword ptr [rip + is_web_fetch_cancelled], 1
	mov edi, dword ptr [rip + web_fetch_connection_id]
	mov rax, qword ptr [rip + data_401a648]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L1c383
	call rax
.L1c383:
	xor eax, eax
	cmp dword ptr [rip + is_web_fetch_started], 0
	je .L1c39d
	cmp dword ptr [rip + data_401a174], 0
	jne .L1c39d
	mov eax, dword ptr [rip + http_last_status]
.L1c39d:
	mov dword ptr [rbp - 1200], eax
	cmp eax, dword ptr [rip + helper_request_descriptor]
	je .L1c4cc
	add r13, 1892
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov dword ptr [rip + helper_request_descriptor], eax
	je .L1c3e0
	lea rsi, [rbp - 1200]
	mov rdi, r13
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L1c3fa
.L1c3e0:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 1200]
	mov rsi, r13
	mov ecx, 4
	call write_game_memory
.L1c3fa:
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L1c4ce
	jmp .L1c4cc
.L1c40e:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 128]
	mov rsi, r15
	mov ecx, 40
	call read_game_memory
.L1c425:
	test eax, eax
	jne .L1c4cc
	cmp dword ptr [rbp - 120], r12d
	jne .L1c4cc
	xor r9d, r9d
	cmp dword ptr [rbp - 124], 1
	mov rcx, qword ptr [rbp - 112]
	jne .L1c4a0
	cmp rcx, 65536
	jb .L1c4a0
	cmp dword ptr [rbp - 104], 65536
	jb .L1c4a0
	lea rsi, [rbp - 52]
	mov rdi, rcx
	mov edx, 4
	call read_menu_memory
	mov r9d, dword ptr [rbp - 52]
	mov ecx, r9d
	xor ecx, 1364346199
	or ecx, eax
	mov rcx, qword ptr [rbp - 112]
	jne .L1c4a0
	lea rsi, [rbp - 1200]
	mov rdi, rcx
	mov edx, 1032
	call read_menu_memory
	test eax, eax
	je .L1c51e
	mov rcx, qword ptr [rbp - 112]
	mov r9d, dword ptr [rbp - 52]
.L1c4a0:
	mov edx, dword ptr [rbp - 124]
	mov r8d, dword ptr [rbp - 104]
	lea rdi, [rip + aWebRequestURef]
	mov esi, r12d
	xor eax, eax
	call log_printf
	mov edx, 4294967295
.L1c4bd:
	mov rdi, r15
	mov esi, r12d
	xor ecx, ecx
	call publish_web_result
	jmp .L1c4ce
.L1c4cc:
	xor eax, eax
.L1c4ce:
	mov rdi, -63488
	add rdi, qword ptr [rip + menu_mailbox_address]
	or ebx, eax
	call service_web_browser
	mov r15d, eax
	or r15d, ebx
.L1c4e9:
	mov eax, r15d
	add rsp, 2296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1c4fe:
	mov eax, dword ptr [rip + vipatch_applied_mask]
	lea r12, [rip + aReconnected]
	mov dword ptr [rbp - 132], r13d
	mov dword ptr [rbp - 144], r14d
	jmp .L1bdb1
.L1c51e:
	lea rsi, [rbp - 1192]
	lea rdi, [rip + web_request_url]
	mov edx, 1024
	mov byte ptr [rbp - 169], 0
	call qword ptr [rip + memcpy_ptr]
	mov eax, dword ptr [rbp - 1196]
	mov dword ptr [rip + web_request_id], r12d
	mov dword ptr [rip + web_request_type], eax
	mov eax, dword ptr [rbp - 104]
	mov dword ptr [rip + web_request_limits], eax
	mov dword ptr [rip + data_401a174], 0
	call start_web_fetch_thread
	mov edx, 4294967286
	test eax, eax
	jne .L1c4bd
	jmp .L1c383
.L1c57b:
	mov eax, dword ptr [rbp - 72]
	mov esi, 2
	xor ecx, ecx
	mov edi, 2
.L1c58a:
	mov r9d, 4294967295
	test edx, edx
	sete dl
	cmove ecx, edi
	je .L1c602
	test eax, eax
	js .L1c602
.L1c59e:
	mov dword ptr [rbp - 72], r15d
	lea r15, [rsi + 1]
	shl esi, 5
	mov r12d, edi
	mov dword ptr [rbp - 144], r9d
	lea r14, [rsi + r14 - 8]
.L1c5b8:
	mov rdi, qword ptr [rip + game_image_base]
	add rdi, qword ptr [r14 - 24]
	mov rsi, qword ptr [r14]
	mov rdx, qword ptr [r14 - 8]
	mov ecx, dword ptr [r14 - 16]
	call patch_game_code
	dec r15
	add r14, -32
	cmp r15, 1
	ja .L1c5b8
	cmp dword ptr [rbp - 1200], 0
	mov r15d, dword ptr [rbp - 72]
	mov r9d, dword ptr [rbp - 144]
	mov ecx, r12d
	movabs r12, 627065227324
	sete dl
.L1c602:
	inc dword ptr [rip + code_toggle_tries]
	test dl, dl
	lea rax, [rip + aOff_0]
	lea rsi, [rip + aOn_0]
	lea rdx, [rip + aFailedNothingC]
	cmovne rsi, rax
	lea rax, [rip + aFailedTriedAga]
	cmovne rdx, rax
.L1c62e:
	lea rdi, [rip + aNoAltitudeMapL]
	mov r8d, 4
	xor eax, eax
	call log_printf
	cmp dword ptr [rbp - 64], 0
	jns .L1c665
	mov edi, dword ptr [rip + fd]
	call qword ptr [rip + close_ptr]
	mov dword ptr [rip + fd], 4294967295
	mov byte ptr [rip + is_ps5debug_broken], 0
.L1c665:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L1c690
	add r12, 14240
	lea rsi, [rip + code_toggle_value]
	mov edx, 4
	mov ecx, 1
	mov rdi, r12
	call copy_game_memory_direct
	jmp .L1c6b1
.L1c690:
	mov edi, dword ptr [rip + pid]
	add r12, 14240
	lea rdx, [rip + code_toggle_value]
	mov ecx, 4
	mov rsi, r12
	call write_game_memory
.L1c6b1:
	neg eax
	sbb r14d, r14d
	jmp .L1b787
.L1c6bb:
	mov rax, qword ptr [rbp - 128]
	mov rdi, rsi
	mov edx, ecx
	mov r14d, ecx
	mov rsi, rax
	call write_menu_memory
	mov r15d, 4294967295
	test eax, eax
	jne .L1b537
	mov rsi, qword ptr [rbp - 1184]
	mov edx, dword ptr [rbp - 1176]
	lea r8, [rip + aOk]
	xor r9d, r9d
	mov ecx, r14d
	jmp .L1b4ce
.L1c6fc:
	xor eax, eax
	xor r8d, r8d
	test edx, edx
	mov rdi, qword ptr [rip + game_image_base]
	setne r8b
	sete al
	mov ecx, r8d
	shl ecx, 5
	lea ecx, [rcx + 2*rcx]
	lea rdx, [r14 + rcx]
	add rdi, qword ptr [rcx + r14]
	mov ecx, dword ptr [rcx + r14 + 8]
	mov rsi, qword ptr [rdx + 8*rax + 16]
	mov rdx, qword ptr [rdx + 8*r8 + 16]
	call patch_game_code
	mov edx, dword ptr [rbp - 1200]
	test eax, eax
	js .L1c928
	cmp eax, 2
	sete cl
	test edx, edx
	setne sil
	test cl, sil
	je .L1c95c
	mov esi, 3
	mov edi, 3
	jmp .L1c0ee
.L1c768:
	lea eax, [rsi - 6]
	cmp eax, 3
	ja .L1c890
	mov eax, dword ptr [rbp - 1176]
	mov rdi, qword ptr [rbp - 1184]
	mov dword ptr [rbp - 128], 0
	mov dword ptr [rbp - 44], 0
	lea ecx, [rax - 8]
	mov eax, eax
	cmp ecx, 16377
	setb cl
	cmp rdi, 65536
	setae dl
	add rax, rdi
	cmp rax, rdi
	seta al
	and dl, cl
	and dl, al
	cmp dl, 1
	jne .L1c937
	lea rsi, [rbp - 128]
	mov edx, 4
	call read_menu_memory
	mov esi, dword ptr [rbp - 1196]
	test eax, eax
	jne .L1c937
	cmp dword ptr [rbp - 128], 826753356
	jne .L1c937
	mov rax, qword ptr [rbp - 1184]
	mov edx, dword ptr [rbp - 1176]
	mov ecx, dword ptr [rbp - 1172]
	mov edi, esi
	lea r8, [rbp - 44]
	mov rsi, rax
	call handle_config_request
	mov esi, dword ptr [rbp - 1196]
	mov edx, dword ptr [rbp - 44]
	mov r8d, eax
	mov dword ptr [rbp - 48], eax
	test eax, eax
	lea rax, [rip + aOk]
	lea rcx, [rip + aFailedErrno]
	cmove rcx, rax
	jmp .L1c94d
.L1c82f:
	lea rsi, [rbp - 1200]
	mov edx, 4
	call read_menu_memory
	test eax, eax
	jne .L1beec
	cmp dword ptr [rbp - 1200], 1364346199
	jne .L1beec
	mov rdi, qword ptr [rbp - 112]
	mov rsi, qword ptr [rip + web_page_buffer]
	mov edx, dword ptr [rip + web_page_size]
	call write_game_memory_paged
	test eax, eax
	jne .L1bf05
	mov r13d, dword ptr [rip + web_page_size]
	xor r12d, r12d
	lea rax, [rip + aOk]
	mov qword ptr [rbp - 64], rax
	jmp .L1beec
.L1c890:
	mov rdi, qword ptr [rbp - 1184]
	mov esi, dword ptr [rbp - 1176]
	mov r14, qword ptr [rip + menu_mailbox_address]
	call is_in_menu_arena
	mov r15d, 4294967295
	test eax, eax
	js .L1b537
	mov esi, dword ptr [rbp - 1176]
	mov edx, dword ptr [rbp - 1172]
	mov qword ptr [rbp - 72], r13
	cmp esi, 16385
	mov ecx, esi
	setae dil
	cmp edx, esi
	seta sil
	or sil, dil
	jne .L1c8f1
	mov rdi, qword ptr [rbp - 1184]
	mov rsi, rdi
	add rsi, rcx
	jae .L1c98a
.L1c8f1:
	xor esi, esi
.L1c8f3:
	mov eax, dword ptr [rbp - 1196]
	mov dword ptr [rbp - 44], 4294967274
	mov dword ptr [rbp - 48], 0
	lea edi, [rax - 29]
	cmp edi, 2
	jae .L1ca2d
	test sil, sil
	je .L1cad4
	mov rdi, qword ptr [rbp - 1184]
	jmp .L1c9b3
.L1c928:
	mov edi, 3
	mov esi, 3
	jmp .L1c155
.L1c937:
	mov dword ptr [rbp - 48], 4294967274
	lea rcx, [rip + aFailedErrno]
	mov r8d, 4294967274
	xor edx, edx
.L1c94d:
	neg r8d
	lea rdi, [rip + aHelperConfigJs]
	jmp .L1b471
.L1c95c:
	test edx, edx
	lea rcx, [rip + aOff_0]
	lea rsi, [rip + aOn_0]
	mov dword ptr [rip + code_toggle_value], edx
	lea rdx, [rip + aDone]
	mov r9d, eax
	cmove rsi, rcx
	mov ecx, 4
	jmp .L1c62e
.L1c98a:
	test eax, eax
	je .L1cbb5
	mov eax, dword ptr [rbp - 1196]
	mov sil, 1
	mov dword ptr [rbp - 44], 4294967274
	mov dword ptr [rbp - 48], 0
	lea r8d, [rax - 29]
	cmp r8d, 2
	jae .L1ca2d
.L1c9b3:
	lea rsi, [rip + request_payload_buffer]
	mov edx, ecx
	call read_menu_memory
	test eax, eax
	jne .L1b537
	mov edi, dword ptr [rbp - 1196]
	mov esi, dword ptr [rbp - 1176]
	mov edx, dword ptr [rbp - 1172]
	lea rcx, [rbp - 48]
	call save_handling_file
	mov ecx, dword ptr [rbp - 1196]
	mov r8d, dword ptr [rbp - 48]
	mov dword ptr [rbp - 44], eax
	test eax, eax
	je .L1cc40
.L1c9f9:
	mov rdx, qword ptr [rbp - 64]
	test cl, 1
	lea rcx, [rip + aWrite_0]
	lea rsi, [rip + aRead_1]
	cmove rsi, rcx
	test eax, eax
	lea rcx, [rip + aFailedErrno]
	cmovne rdx, rcx
	mov qword ptr [rbp - 64], rdx
	mov edx, 28
	jmp .L1cafd
.L1ca2d:
	lea edi, [rax - 31]
	cmp edi, 2
	ja .L1caa7
	cmp ecx, 9856
	sete cl
	test cl, sil
	je .L1cb1d
	mov rdi, qword ptr [rbp - 1184]
	lea rsi, [rip + request_payload_buffer]
	mov edx, 128
	call read_menu_memory
	test eax, eax
	jne .L1b537
	mov edi, dword ptr [rbp - 1196]
	lea rsi, [rbp - 48]
	call handle_mods_request
	mov edx, dword ptr [rbp - 48]
	mov dword ptr [rbp - 44], eax
	test edx, edx
	je .L1cd7b
	mov rdi, qword ptr [rbp - 1184]
	lea rsi, [rip + request_payload_buffer]
	call write_menu_memory
	test eax, eax
	jne .L1b537
	mov ecx, dword ptr [rbp - 44]
	jmp .L1cd7d
.L1caa7:
	lea rdi, [rip + aGarage]
	lea ecx, [rax - 3]
	mov r12b, 1
	mov qword ptr [rbp - 144], rdi
	cmp ecx, 2
	jae .L1cb70
	lea rcx, [rip + aDataLeonidaCon_7]
	mov qword ptr [rbp - 72], rcx
	jmp .L1cca9
.L1cad4:
	test al, 1
	lea rax, [rip + aWrite_0]
	lea rsi, [rip + aRead_1]
	cmove rsi, rax
	lea rax, [rip + aFailedErrno]
	xor r8d, r8d
	xor edx, edx
	mov qword ptr [rbp - 64], rax
	mov eax, 4294967274
.L1cafd:
	mov r9, qword ptr [rbp - 64]
	neg eax
	lea rdi, [rip + aHelperHandling]
	lea rcx, [rip + request_payload_body]
	mov dword ptr [rsp], eax
	xor eax, eax
	call log_printf
	jmp .L1cb56
.L1cb1d:
	cmp eax, 31
	lea rdx, [rip + aFailedErrno]
	lea rax, [rip + aList]
	lea rsi, [rip + aSwitch]
	mov ecx, 4294967274
	cmove rsi, rax
.L1cb3e:
	mov qword ptr [rbp - 64], rdx
	mov rdx, qword ptr [rbp - 64]
	neg ecx
	lea rdi, [rip + aHelperPcModsSS]
	xor eax, eax
	call log_printf
.L1cb56:
	lea rdi, [rbx + 1132]
	lea rsi, [rbp - 48]
	mov edx, 4
	call write_menu_memory
	jmp .L1cf23
.L1cb70:
	lea ecx, [rax - 35]
	cmp ecx, 18
	jae .L1cbd8
	vmovaps xmm0, xmmword ptr [rip + helper_requests_block_ab6570]
	lea ecx, [rax - 33]
	movabs rdi, 8241982246360802926
	shr ecx
	vmovaps xmmword ptr [rbp - 128], xmm0
	mov qword ptr [rbp - 112], rdi
	mov dword ptr [rbp - 104], 1600481121
	cmp eax, 51
	jb .L1cc82
	lea rdi, [rbp - 99]
	mov byte ptr [rbp - 100], 49
	jmp .L1cc86
.L1cbb5:
	lea rax, [r14 - 63488]
	cmp rdi, rax
	jb .L1c8f1
	add r14, 2048
	cmp rsi, r14
	setbe sil
	jmp .L1c8f3
.L1cbd8:
	cmp eax, 29
	mov r9d, 403046406
	lea edi, [rax - 27]
	lea ecx, [rax - 17]
	lea r11, [rip + aDataLeonidaCon_8]
	lea r10, [rip + aOdometer]
	shrx r12d, r9d, eax
	setb r8b
	lea r9, [rip + aOutfits]
	and r12b, r8b
	cmp edi, 2
	lea rdi, [rip + aDataLeonidaCon_9]
	cmovb r11, rdi
	cmovb r9, r10
	cmp ecx, 2
	lea r10, [rip + aDataLeonidaCon_10]
	lea rdi, [rip + aFavorites]
	cmovae r10, r11
	cmovae rdi, r9
	mov qword ptr [rbp - 72], r10
	mov qword ptr [rbp - 144], rdi
	jmp .L1cca9
.L1cc40:
	test r8d, r8d
	setne al
	test cl, al
	je .L1cd5a
	mov rdi, qword ptr [rbp - 1184]
	lea rsi, [rip + file_transfer_buffer]
	mov edx, r8d
	add rdi, 32
	call write_menu_memory
	test eax, eax
	jne .L1b537
	mov ecx, dword ptr [rbp - 1196]
	mov r8d, dword ptr [rbp - 48]
	mov eax, dword ptr [rbp - 44]
	jmp .L1c9f9
.L1cc82:
	lea rdi, [rbp - 100]
.L1cc86:
	lea r8d, [rcx + 49]
	cmp ecx, 9
	movzx ecx, r8b
	mov r8d, 48
	cmovne r8d, ecx
	mov byte ptr [rdi], r8b
	mov dword ptr [rdi + 1], 1734763310
	mov byte ptr [rdi + 5], 0
.L1cca9:
	and sil, r12b
	cmp sil, 1
	jne .L1ce65
	test al, 1
	jne .L1ccf0
	mov rdi, qword ptr [rbp - 1184]
	lea rsi, [rip + request_payload_buffer]
	call read_menu_memory
	test eax, eax
	jne .L1b537
	mov edx, dword ptr [rbp - 1172]
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rip + request_payload_buffer]
	mov dword ptr [rbp - 48], edx
	call write_file_atomically
	jmp .L1cd52
.L1ccf0:
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L1cd45
	mov edx, dword ptr [rbp - 1176]
	lea rdi, [rip + request_payload_buffer]
	mov esi, 1
	mov rcx, rax
	mov r13, rax
	call qword ptr [rip + fread_ptr]
	mov rcx, qword ptr [rip + __isthreaded_ptr]
	mov dword ptr [rbp - 48], eax
	cmp dword ptr [rcx], 0
	je .L1cdbb
	mov rdi, r13
	call qword ptr [rip + ferror_ptr]
	jmp .L1cdc6
.L1cd45:
	call qword ptr [rip + __error_ptr]
	mov rcx, rax
	xor eax, eax
	sub eax, dword ptr [rcx]
.L1cd52:
	mov dword ptr [rbp - 44], eax
	jmp .L1ce15
.L1cd5a:
	test cl, 1
	lea rax, [rip + aWrite_0]
	lea rsi, [rip + aRead_1]
	mov edx, 28
	cmove rsi, rax
	xor eax, eax
	jmp .L1cafd
.L1cd7b:
	mov ecx, eax
.L1cd7d:
	mov eax, dword ptr [rbp - 1196]
	mov edx, eax
	xor edx, 31
	or edx, ecx
	je .L1cb56
	mov rdx, qword ptr [rbp - 64]
	cmp eax, 31
	lea rax, [rip + aList]
	lea rsi, [rip + aSwitch]
	cmove rsi, rax
	test ecx, ecx
	lea rax, [rip + aFailedErrno]
	cmovne rdx, rax
	jmp .L1cb3e
.L1cdbb:
	mov eax, 262
	bextr eax, dword ptr [r13 + 16], eax
.L1cdc6:
	xor ecx, ecx
	test eax, eax
	mov rdi, r13
	sete cl
	lea eax, [rcx + 4*rcx - 5]
	mov dword ptr [rbp - 44], eax
	call qword ptr [rip + fclose_ptr]
	mov eax, dword ptr [rbp - 44]
	mov edx, dword ptr [rbp - 48]
	test eax, eax
	sete cl
	test edx, edx
	setne sil
	and sil, cl
	cmp sil, 1
	jne .L1ce15
	mov rdi, qword ptr [rbp - 1184]
	lea rsi, [rip + request_payload_buffer]
	call write_menu_memory
	test eax, eax
	jne .L1b537
	mov eax, dword ptr [rbp - 44]
.L1ce15:
	test eax, eax
	mov eax, dword ptr [rbp - 1196]
	sete cl
	lea edx, [rax - 1]
	cmp edx, 2
	setb dl
	and dl, cl
	cmp dl, 1
	jne .L1ce65
	mov edi, dword ptr [rbp - 48]
	xor esi, esi
	cmp eax, 2
	sete sil
	call handle_outfits_file_request
	mov esi, eax
	mov eax, dword ptr [rbp - 1196]
	test esi, esi
	je .L1ce65
	mov edx, eax
	neg esi
	lea rdi, [rip + aHelperOutfitsJ]
	xor eax, eax
	call log_printf
	mov eax, dword ptr [rbp - 1196]
.L1ce65:
	test al, 1
	lea rax, [rip + aWrite_0]
	lea rcx, [rip + aRead_1]
	lea r14, [rip + aOp]
	mov r15d, dword ptr [rbp - 44]
	mov edx, dword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 72]
	mov r13, qword ptr [rbp - 1184]
	mov esi, 47
	cmove rcx, rax
	test r12b, r12b
	lea r12, [rip + aFailedErrno]
	cmovne r14, rcx
	mov ecx, dword ptr [rbp - 1176]
	test r15d, r15d
	mov dword ptr [rbp - 156], edx
	mov dword ptr [rbp - 132], ecx
	lea rcx, [rip + aOk]
	cmove r12, rcx
	neg r15d
	call qword ptr [rip + strrchr_ptr]
	mov rsi, qword ptr [rbp - 144]
	mov r8d, dword ptr [rbp - 132]
	mov r9d, dword ptr [rbp - 156]
	inc rax
	lea rdi, [rip + aHelperSS0xLxCa]
	mov rdx, r14
	mov rcx, r13
	mov dword ptr [rsp + 8], r15d
	mov qword ptr [rsp], r12
	mov qword ptr [rsp + 16], rax
	xor eax, eax
	call log_printf
	lea rdi, [rbx + 1132]
	lea rsi, [rbp - 48]
	mov edx, 4
	call write_menu_memory
	mov r15d, 4294967295
.L1cf23:
	test eax, eax
	jne .L1b537
	lea rdi, [rbx + 1136]
	lea rsi, [rbp - 44]
	jmp .L1b50c
	int3
	int3
	int3
	int3
	int3
	.size service_menu_requests, . - service_menu_requests
.endif

// Unsure: reads the menu's control page and reacts to a flagged condition.
.ifndef FROM_C_handle_menu_control_page
	.section .text.handle_menu_control_page,"ax",@progbits
	.globl handle_menu_control_page
	.type handle_menu_control_page,@function
handle_menu_control_page:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 312
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	movabs rbx, 627065225248
	mov qword ptr [rbp - 48], 0
	je .L23d7b
	lea rdi, [rbx + 352]
	lea rsi, [rbp - 312]
	mov edx, 104
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L23d99
.L23d7b:
	mov edi, dword ptr [rip + pid]
	lea rsi, [rbx + 352]
	lea rdx, [rbp - 312]
	mov ecx, 104
	call read_game_memory
.L23d99:
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .L24058
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L23dc3
	lea rsi, [rbp - 48]
	mov rdi, rbx
	mov edx, 8
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L23dda
.L23dc3:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 48]
	mov rsi, rbx
	mov ecx, 8
	call read_game_memory
.L23dda:
	test eax, eax
	mov eax, 0
	jne .L24058
	mov eax, 1
	mov ecx, dword ptr [rbp - 312]
	cmp ecx, dword ptr [rip + menu_control_header]
	jne .L24058
	xor edi, edi
	xor esi, esi
	lea rcx, [rbp - 304]
	lea rdx, [rip + data_368a928]
.L23e10:
	movzx r8d, byte ptr [rdx + rsi]
	xor r8b, byte ptr [rcx + rsi]
	inc rsi
	movzx r8d, r8b
	or r8d, edi
	mov edi, r8d
	cmp rsi, 32
	jne .L23e10
	test r8d, r8d
	jne .L24058
	mov rcx, qword ptr [rbp - 48]
	cmp rcx, qword ptr [rip + long_369a9d0]
	jne .L24058
	lea rax, [rip + data_b4d1c0]
	vmovaps ymm0, ymmword ptr [rip + block_ae98e0]
	mov qword ptr [rbp - 208], 0
	mov dword ptr [rbp - 104], 0
	movzx edi, word ptr [rax + 60]
	vmovups ymmword ptr [rbp - 200], ymm0
	test edi, edi
	je .L23fbe
	lea r10, [rip + data_e1bab8]
	mov rcx, qword ptr [rax + 40]
	sub r10, qword ptr [rip + pointer_a728a8]
	mov r9d, edi
	xor r13d, r13d
	neg r9d
	lea r8, [rcx + rax + 32]
.L23e9b:
	mov r13d, r13d
	mov rax, r13
	inc r13
	shl rax, 6
	add rax, r8
	jmp .L23ec4
	nop dword ptr [rax]
.L23eb0:
	inc r13
	add rax, 64
	lea ecx, [r9 + r13]
	cmp ecx, 1
	je .L23fbe
.L23ec4:
	mov ecx, dword ptr [rax - 24]
	and ecx, 3
	cmp ecx, 2
	jne .L23eb0
	cmp dword ptr [rax - 28], 8
	mov r14, qword ptr [rax]
	sete cl
	test r14, r14
	sete dl
	or dl, cl
	mov rcx, r10
	sub rcx, qword ptr [rax - 8]
	setb sil
	or sil, dl
	cmp r14, rcx
	seta cl
	or cl, sil
	test cl, 1
	jne .L23eb0
	mov rax, qword ptr [rax - 16]
	mov r15, r14
	xor r12d, r12d
	mov qword ptr [rbp - 64], r10
	mov qword ptr [rbp - 72], r9
	mov qword ptr [rbp - 80], r8
	mov dword ptr [rbp - 52], edi
	mov qword ptr [rbp - 88], rax
.L23f1a:
	mov rax, qword ptr [rbp - 88]
	cmp r15, 16384
	mov ecx, 16384
	cmovb rcx, r15
	mov qword ptr [rbp - 96], rcx
	lea rsi, [rax + r12]
	add rsi, qword ptr [rbp - 48]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L23f5b
	mov rdi, rsi
	mov edx, ecx
	lea rsi, [rip + control_page_copy_buffer]
	xor ecx, ecx
	vzeroupper
	call copy_game_memory_direct
	jmp .L23f70
.L23f5b:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + control_page_copy_buffer]
	vzeroupper
	call read_game_memory
.L23f70:
	test eax, eax
	jne .L24056
	mov rdx, qword ptr [rbp - 96]
	lea rdi, [rbp - 208]
	lea rsi, [rip + control_page_copy_buffer]
	call update_sha256
	add r12, 16384
	add r15, -16384
	cmp r12, r14
	jb .L23f1a
	mov edi, dword ptr [rbp - 52]
	mov r8, qword ptr [rbp - 80]
	mov r9, qword ptr [rbp - 72]
	mov r10, qword ptr [rbp - 64]
	cmp r13d, edi
	jb .L23e9b
.L23fbe:
	lea r14, [rbp - 352]
	lea rdi, [rbp - 208]
	mov rsi, r14
	vzeroupper
	call finish_sha256
	xor edx, edx
	xor ecx, ecx
	lea rax, [rip + data_368a900]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L23ff0:
	movzx esi, byte ptr [r14 + rcx]
	xor sil, byte ptr [rax + rcx]
	inc rcx
	movzx esi, sil
	or esi, edx
	mov edx, esi
	cmp rcx, 32
	jne .L23ff0
	test esi, esi
	je .L24056
	add rbx, 356
	lea rsi, [rbp - 56]
	mov edx, 4
	mov dword ptr [rbp - 56], 0
	mov rdi, rbx
	call write_menu_memory
	test eax, eax
	lea rax, [rip + byte_a816a4]
	lea rsi, [rip + helper_requests_text_a779e7]
	lea rdi, [rip + aHelperE31C2S]
	cmove rsi, rax
	xor eax, eax
	call log_printf
	mov eax, 1
	jmp .L24058
.L24056:
	xor eax, eax
.L24058:
	add rsp, 312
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
	.size handle_menu_control_page, . - handle_menu_control_page
.endif

// Unsure: polls a 64 byte mailbox at a short interval and answers it.
.ifndef FROM_C_service_fast_mailbox
	.section .text.service_fast_mailbox,"ax",@progbits
	.globl service_fast_mailbox
	.type service_fast_mailbox,@function
service_fast_mailbox:
	cmp rdi, qword ptr [rip + fast_mailbox_last_time]
	jb .L24337
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 760
	cmp dword ptr [rip + plugin_output_pending], 0
	mov r12, qword ptr [rip + plugin_output_header]
	mov eax, 200
	mov ecx, 40
	mov r14, qword ptr [rip + menu_mailbox_address]
	mov rbx, rdi
	lea r15, [r14 + 1984]
	cmove rcx, rax
	cmp rdi, r12
	mov eax, 4
	cmovae rax, rcx
	add rax, rdi
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov qword ptr [rip + fast_mailbox_last_time], rax
	je .L240f9
	lea rsi, [rbp - 112]
	mov rdi, r15
	mov edx, 64
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	je .L24118
	jmp .L24326
.L240f9:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 112]
	mov rsi, r15
	mov ecx, 64
	call read_game_memory
	test eax, eax
	jne .L24326
.L24118:
	cmp dword ptr [rbp - 112], 1161909580
	jne .L24326
	mov rax, qword ptr [rip + menu_mailbox_address]
	add rax, 12
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L24156
	lea rsi, [rbp - 44]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	jne .L24326
	jmp .L24175
.L24156:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 44]
	mov rsi, rax
	mov ecx, 4
	call read_game_memory
	test eax, eax
	jne .L24326
.L24175:
	cmp dword ptr [rip + has_fast_mailbox], 0
	mov eax, dword ptr [rbp - 44]
	je .L241db
	cmp eax, dword ptr [rip + helper_requests_int_369a9e0]
	je .L241db
	.byte 0x67,0xe8,0xa1,0xe7,0x0b,0x00
	mov eax, dword ptr [rbp - 44]
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rip + plugin_output_pending], 0
	mov ecx, dword ptr [rbp - 108]
	vmovups xmmword ptr [rip + plugin_output_header], xmm0
	cmp ecx, dword ptr [rbp - 104]
	je .L241db
	cmp dword ptr [rbp - 52], eax
	je .L241db
	lea rsi, [rbp - 108]
	lea rdi, [r14 + 1992]
	mov edx, 4
	call write_menu_memory
	test eax, eax
	jne .L24326
	mov eax, dword ptr [rbp - 108]
	mov dword ptr [rbp - 104], eax
	mov eax, dword ptr [rbp - 44]
.L241db:
	mov r13d, dword ptr [rbp - 108]
	mov dword ptr [rip + has_fast_mailbox], 1
	mov dword ptr [rip + helper_requests_int_369a9e0], eax
	cmp r13d, dword ptr [rbp - 104]
	je .L24326
	lea rax, [rbx + 16]
	lea rcx, [rbx + 2]
	cmp rbx, r12
	cmovb rax, rcx
	mov qword ptr [rip + fast_mailbox_last_time], rax
	cmp dword ptr [rip + helper_requests_data_369aa00], 0
	je .L24311
.L2421c:
	cmp dword ptr [rip + helper_requests_data_369aa04], 0
	jne .L24240
	lea rdi, [rip + plugin_output_buffer]
	.byte 0x67,0xe8,0xbe,0xe6,0x0b,0x00
	mov dword ptr [rip + helper_requests_data_369aa04], eax
	test eax, eax
	je .L24326
.L24240:
	mov eax, dword ptr [rbp - 108]
	cmp eax, dword ptr [rip + helper_requests_int_369a9e4]
	jne .L24304
	mov rdi, qword ptr [rbp - 96]
	cmp rdi, qword ptr [rip + helper_requests_long_369a9e8]
	jne .L24304
	mov esi, 41012
	call is_in_menu_arena
	cmp eax, 1
	jne .L24326
	mov rdi, qword ptr [rbp - 96]
	lea rsi, [rip + plugin_output_buffer]
	mov edx, 41012
	call write_menu_memory
	test eax, eax
	jne .L24326
	add r14, 1992
	lea rsi, [rbp - 108]
	mov edx, 4
	mov rdi, r14
	call write_menu_memory
	test eax, eax
	jne .L24326
	mov qword ptr [rip + helper_requests_data_369aa00], 0
	mov esi, 150
	mov edi, 40
	lea rcx, [rbx + 250]
	cmp byte ptr [rip + helper_requests_byte_369ab14], 0
	setne al
	cmp dword ptr [rip + plugin_output_pending], 0
	setne dl
	cmove rdi, rsi
	xor esi, esi
	test al, dl
	mov eax, 4
	cmove rax, rdi
	cmovne rsi, rcx
	add rax, rbx
	mov qword ptr [rip + plugin_output_header], rsi
	mov qword ptr [rip + fast_mailbox_last_time], rax
	jmp .L24326
.L24304:
	mov qword ptr [rip + helper_requests_data_369aa00], 0
	jmp .L24326
.L24311:
	lea rsi, [rbp - 112]
	mov rdi, r15
	mov edx, 64
	call read_menu_memory
	test eax, eax
	je .L24338
.L24326:
	add rsp, 760
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L24337:
	ret
.L24338:
	mov eax, dword ptr [rbp - 108]
	cmp eax, r13d
	jne .L24326
	cmp eax, dword ptr [rbp - 104]
	je .L24326
	mov rdi, qword ptr [rbp - 96]
	mov esi, 41012
	call is_in_menu_arena
	cmp eax, 1
	jne .L24326
	mov rdi, qword ptr [rbp - 96]
	lea rsi, [rbp - 792]
	mov edx, 680
	call read_menu_memory
	test eax, eax
	jne .L24326
	mov rax, qword ptr [rbp - 96]
	lea rdx, [rip + log_line]
	lea rdi, [rbp - 112]
	lea rsi, [rbp - 792]
	mov dword ptr [rip + helper_requests_int_369a9e4], r13d
	mov qword ptr [rip + helper_requests_long_369a9e8], rax
	mov dword ptr [rip + helper_requests_data_369aa00], 1
	.byte 0x67,0xe8,0x3b,0xc0,0x0b,0x00
	test eax, eax
	je .L2421c
	lea rdi, [rip + plugin_output_buffer]
	mov edx, 41012
	xor esi, esi
	mov r15d, eax
	call qword ptr [rip + memset_ptr]
	mov dword ptr [rip + helper_requests_int_369acf4], r15d
	mov dword ptr [rip + helper_requests_data_369aa04], 1
	jmp .L2421c
	int3
	int3
	int3
	int3
	int3
	int3
	.size service_fast_mailbox, . - service_fast_mailbox
.endif

// Writes requested pages of built in data files into the game.
.ifndef FROM_C_serve_data_file_pages
	.section .text.serve_data_file_pages,"ax",@progbits
	.globl serve_data_file_pages
	.type serve_data_file_pages,@function
serve_data_file_pages:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	mov rbx, qword ptr [rip + menu_mailbox_address]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea r14, [rbx + 1184]
	je .L24923
	lea rsi, [rbp - 192]
	mov rdi, r14
	mov edx, 128
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L2493d
.L24923:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 192]
	mov rsi, r14
	mov ecx, 128
	call read_game_memory
.L2493d:
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .L24cd2
	cmp dword ptr [rbp - 192], 827606088
	jne .L24cd2
	mov r15d, dword ptr [rbp - 188]
	cmp r15d, dword ptr [rbp - 184]
	mov edx, r15d
	sete cl
	or dl, cl
	test dl, 1
	jne .L24cd2
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov dword ptr [rbp - 60], r15d
	je .L2499d
	lea rsi, [rbp - 192]
	mov rdi, r14
	mov edx, 128
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L249b7
.L2499d:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 192]
	mov rsi, r14
	mov ecx, 128
	call read_game_memory
.L249b7:
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L24cd2
	xor eax, eax
	cmp dword ptr [rbp - 188], r15d
	jne .L24cd2
	cmp dword ptr [rbp - 180], 6
	mov edx, dword ptr [rbp - 168]
	mov r8d, 4294967274
	setb al
	cmp edx, 17
	setb sil
	xor ecx, ecx
	and sil, al
	cmovne r8d, ecx
	test edx, edx
	mov byte ptr [rbp - 41], sil
	setne dil
	mov dword ptr [rbp - 48], r8d
	and dil, sil
	cmp dil, 1
	jne .L24be9
	movzx r12d, word ptr [rbp - 96]
	mov esi, dword ptr [rbp - 180]
	shl r12d, 9
	add r12, qword ptr [rbp - 176]
	jae .L24a3a
.L24a2e:
	mov dword ptr [rbp - 48], 4294967274
	jmp .L24bf7
.L24a3a:
	lea rax, [rsi + 2*rsi]
	lea rcx, [rip + pointer_a344a0]
	xor edi, edi
	lea r14, [rip + data_file_page_header]
	mov r13, qword ptr [rcx + 8*rax + 16]
	sub r13, qword ptr [rcx + 8*rax + 8]
	mov eax, dword ptr [rbp - 160]
.L24a5e:
	mov r15d, eax
	mov qword ptr [rbp - 56], rdi
	mov esi, 512
	mov rdi, r12
	shl r15, 9
	call is_in_menu_arena
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	js .L24cd2
	mov esi, dword ptr [rbp - 180]
	je .L24ce4
	sub r13, r15
	jbe .L24ce4
	cmp r13, 512
	mov eax, 512
	lea rcx, [rip + pointer_a344a0]
	vxorps xmm0, xmm0, xmm0
	mov rdi, r14
	cmovae r13, rax
	lea rax, [rsi + 2*rsi]
	vmovups ymmword ptr [rip + helper_requests_block_445e100], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_445e0e0], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_445e0c0], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_445e0a0], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_445e080], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_445e060], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_445e040], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_445e020], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_445e000], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_445dfe0], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_445dfc0], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_445dfa0], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_445df80], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_445df60], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_445df40], ymm0
	vmovups ymmword ptr [rip + data_file_page_header], ymm0
	add r15, qword ptr [rcx + 8*rax + 8]
	mov rdx, r13
	mov rsi, r15
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L24b70
	mov rdi, r12
	mov rsi, r14
	mov edx, 512
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L24b86
.L24b70:
	mov edi, dword ptr [rip + pid]
	mov rsi, r12
	mov rdx, r14
	mov ecx, 512
	call write_game_memory
.L24b86:
	mov rdi, qword ptr [rbp - 56]
	test eax, eax
	mov eax, 4294967295
	jne .L24cd2
	mov edx, dword ptr [rbp - 168]
	lea eax, [rdi + 1]
	cmp eax, edx
	jae .L24be9
	mov esi, dword ptr [rbp - 180]
	movzx r12d, word ptr [rbp + 2*rdi - 94]
	lea rcx, [rip + pointer_a344a0]
	lea rax, [rsi + 2*rsi]
	shl r12d, 9
	mov r13, qword ptr [rcx + 8*rax + 16]
	sub r13, qword ptr [rcx + 8*rax + 8]
	add r12, qword ptr [rbp - 176]
	mov eax, dword ptr [rbp + 4*rdi - 156]
	lea rcx, [rdi + 1]
	mov rdi, rcx
	jae .L24a5e
	jmp .L24a2e
.L24be9:
	cmp byte ptr [rbp - 41], 0
	jne .L24c20
	mov esi, dword ptr [rbp - 180]
	xor ecx, ecx
.L24bf7:
	mov eax, ecx
	lea rdi, [rip + aHelperDataFile]
	mov r8d, dword ptr [rbp + 4*rax - 160]
	movzx r9d, word ptr [rbp + 2*rax - 96]
	mov rax, qword ptr [rbp - 176]
	mov qword ptr [rsp], rax
	xor eax, eax
	call log_printf
.L24c20:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rax, [rbx + 1212]
	je .L24c48
	lea rsi, [rbp - 48]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L24c5f
.L24c48:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 48]
	mov rsi, rax
	mov ecx, 4
	call write_game_memory
.L24c5f:
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L24cd2
	add rbx, 1192
	lea rsi, [rbp - 60]
	mov edx, 4
	mov rdi, rbx
	call write_menu_memory
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L24cd2
	lea rsi, [rbp - 208]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 208], 1000
	mulx rcx, rcx, qword ptr [rbp - 200]
	shr rcx, 18
	lea rax, [rax + rcx + 3000]
	mov qword ptr [rip + next_service_at], rax
	xor eax, eax
.L24cd2:
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L24ce4:
	mov edx, dword ptr [rbp - 168]
	mov rcx, qword ptr [rbp - 56]
	jmp .L24a2e
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size serve_data_file_pages, . - serve_data_file_pages
.endif

// Checks that a range lies inside a tagged arena block of the menu.
.ifndef FROM_C_is_in_menu_arena
	.section .text.is_in_menu_arena,"ax",@progbits
	.globl is_in_menu_arena
	.type is_in_menu_arena,@function
is_in_menu_arena:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	vxorps xmm0, xmm0, xmm0
	mov rbx, rsi
	mov r14, rdi
	movabs r15, 627065225248
	mov qword ptr [rbp - 32], 0
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovaps xmmword ptr [rbp - 48], xmm0
	je .L34bb1
	lea rsi, [rbp - 64]
	mov rdi, r15
	mov edx, 16
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L34bc8
.L34bb1:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 64]
	mov rsi, r15
	mov ecx, 16
	call read_game_memory
.L34bc8:
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L34d48
	xor eax, eax
	add rbx, r14
	jb .L34d48
	mov rcx, qword ptr [rbp - 64]
	cmp r14, rcx
	jb .L34bfd
	add rcx, qword ptr [rbp - 56]
	mov eax, 1
	cmp rbx, rcx
	jbe .L34d48
.L34bfd:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L34c23
	lea rdi, [r15 + 1800]
	lea rsi, [rbp - 88]
	mov edx, 24
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	je .L34c42
	jmp .L34c76
.L34c23:
	mov edi, dword ptr [rip + pid]
	lea rsi, [r15 + 1800]
	lea rdx, [rbp - 88]
	mov ecx, 24
	call read_game_memory
	test eax, eax
	jne .L34c76
.L34c42:
	movabs rax, 3553416295682883920
	cmp qword ptr [rbp - 88], rax
	jne .L34c76
	mov rcx, qword ptr [rbp - 80]
	cmp rcx, 65536
	jb .L34c76
	cmp r14, rcx
	jb .L34c76
	add rcx, qword ptr [rbp - 72]
	mov eax, 1
	cmp rbx, rcx
	jbe .L34d48
.L34c76:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L34c9b
	add r15, 1760
	lea rsi, [rbp - 32]
	mov edx, 8
	xor ecx, ecx
	mov rdi, r15
	call copy_game_memory_direct
	jmp .L34cb9
.L34c9b:
	mov edi, dword ptr [rip + pid]
	add r15, 1760
	lea rdx, [rbp - 32]
	mov ecx, 8
	mov rsi, r15
	call read_game_memory
.L34cb9:
	mov rcx, qword ptr [rbp - 32]
	test eax, eax
	sete al
	test rcx, rcx
	setne dl
	and dl, al
	xor eax, eax
	cmp dl, 1
	jne .L34d48
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L34cef
	mov rdi, rcx
	lea rsi, [rbp - 48]
	mov edx, 16
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L34d06
.L34cef:
	mov edi, dword ptr [rip + pid]
	mov rsi, rcx
	lea rdx, [rbp - 48]
	mov ecx, 16
	call read_game_memory
.L34d06:
	test eax, eax
	mov eax, 0
	jne .L34d48
	movabs rcx, 13864078502085964
	cmp qword ptr [rbp - 48], rcx
	jne .L34d48
	mov rdx, qword ptr [rbp - 32]
	mov rcx, qword ptr [rbp - 40]
	add rcx, rdx
	cmp rcx, rdx
	setbe sil
	add rdx, 64
	cmp r14, rdx
	setb dl
	or dl, sil
	jne .L34d48
	xor eax, eax
	cmp rbx, rcx
	setbe al
.L34d48:
	add rsp, 72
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
	.size is_in_menu_arena, . - is_in_menu_arena
.endif

// Checks that a range lies inside the area described by a tagged header.
.ifndef FROM_C_is_in_menu_package_area
	.section .text.is_in_menu_package_area,"ax",@progbits
	.globl is_in_menu_package_area
	.type is_in_menu_package_area,@function
is_in_menu_package_area:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov r14d, esi
	mov rbx, rdi
	movabs rax, 627065227024
	je .L34d99
	lea rsi, [rbp - 40]
	mov rdi, rax
	mov edx, 24
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L34db0
.L34d99:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 40]
	mov rsi, rax
	mov ecx, 24
	call read_game_memory
.L34db0:
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .L34df6
	movabs rcx, 13887155328599372
	cmp qword ptr [rbp - 40], rcx
	jne .L34df6
	cmp dword ptr [rbp - 20], 0
	jne .L34df6
	mov rcx, qword ptr [rbp - 32]
	cmp rcx, 65536
	jb .L34df6
	cmp rbx, rcx
	jb .L34df6
	mov edx, r14d
	add rbx, rdx
	jb .L34df6
	mov eax, dword ptr [rbp - 24]
	add rcx, rax
	xor eax, eax
	cmp rbx, rcx
	setbe al
.L34df6:
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	.size is_in_menu_package_area, . - is_in_menu_package_area
.endif

// Answers the menu's animation and emote file requests from its mailbox.
.ifndef FROM_C_serve_emote_requests_87120
	.section .text.serve_emote_requests_87120,"ax",@progbits
	.globl serve_emote_requests_87120
	.type serve_emote_requests_87120,@function
serve_emote_requests_87120:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 360
	mov rbx, qword ptr [rip + menu_mailbox_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea r14, [rbx + 1144]
	je .L87160
	lea rsi, [rbp - 88]
	mov rdi, r14
	mov edx, 40
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L87177
.L87160:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 88]
	mov rsi, r14
	mov ecx, 40
	call read_game_memory_81670
.L87177:
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .L875fe
	cmp dword ptr [rbp - 88], 827212104
	jne .L875fe
	mov r15d, dword ptr [rbp - 80]
	cmp r15d, dword ptr [rbp - 76]
	mov edx, r15d
	sete cl
	or dl, cl
	test dl, 1
	jne .L875fe
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov dword ptr [rbp - 92], r15d
	je .L871cb
	lea rsi, [rbp - 88]
	mov rdi, r14
	mov edx, 40
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L871e2
.L871cb:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 88]
	mov rsi, r14
	mov ecx, 40
	call read_game_memory_81670
.L871e2:
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L875fe
	xor eax, eax
	cmp dword ptr [rbp - 80], r15d
	jne .L875fe
	mov rdi, qword ptr [rbp - 72]
	mov esi, dword ptr [rbp - 64]
	call is_in_menu_arena_a1720
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	js .L875fe
	mov eax, dword ptr [rbp - 84]
	mov r14d, dword ptr [rbp - 64]
	mov edx, 262144
	mov esi, 16384
	mov dword ptr [rbp - 44], 4294967274
	mov dword ptr [rbp - 48], 0
	cmp eax, 3
	cmove rsi, rdx
	sete dil
	cmp esi, r14d
	setae dl
	test ecx, ecx
	setne sil
	and sil, dl
	mov edx, dword ptr [rbp - 52]
	cmp edx, 1610612736
	setb r8b
	and r8b, dil
	and r8b, sil
	cmp r8b, 1
	jne .L872d5
	mov eax, edx
	lea rdx, [rip + pointer_a378f0]
	mov ecx, eax
	and eax, 268435455
	shr ecx, 28
	lea rcx, [rcx + 2*rcx]
	mov rsi, qword ptr [rdx + 8*rcx + 8]
	mov rcx, qword ptr [rdx + 8*rcx + 16]
	sub rcx, rsi
	sub rcx, rax
	jbe .L874f9
	cmp rcx, r14
	mov dword ptr [rbp - 44], 0
	cmovb r14, rcx
	mov dword ptr [rbp - 48], r14d
	test r14, r14
	je .L8752a
	mov rdi, qword ptr [rbp - 72]
	add rsi, rax
	mov edx, r14d
	call write_menu_memory_947c0
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L875fe
	jmp .L8746e
.L872d5:
	mov edx, dword ptr [rbp - 60]
	cmp eax, 4
	sete dil
	cmp edx, 65
	setb r8b
	and r8b, dil
	and r8b, sil
	cmp r8b, 1
	jne .L87449
	mov eax, edx
	shl eax, 5
	add eax, 256
	cmp eax, r14d
	ja .L874f9
	test edx, edx
	je .L87464
	mov rdi, qword ptr [rbp - 72]
	shl edx, 2
	lea rsi, [rbp - 384]
	call read_menu_memory_908c0
	test eax, eax
	jne .L87591
	mov r15d, dword ptr [rbp - 60]
	lea rdi, [rip + emote_file_chunk_buffer_v1003]
	xor esi, esi
	xor r14d, r14d
	mov edx, r15d
	shl edx, 5
	call qword ptr [rip + memset_ptr]
	test r15d, r15d
	je .L87467
	lea rsi, [rip + helper_requests_int_10ea4a0]
	lea r11, [rip + helper_requests_data_174b415]
	mov edx, r15d
	mov r9d, dword ptr [rsi + 16]
	mov r13d, dword ptr [rsi + 20]
	mov r10d, dword ptr [rsi + 24]
	test r9, r9
	lea rcx, [r13 + 8*r9]
	mov qword ptr [rbp - 120], r9
	mov qword ptr [rbp - 112], r10
	sete al
	sub r11, rsi
	cmp rcx, r11
	mov qword ptr [rbp - 104], r11
	seta cl
	cmp r10, r11
	seta r15b
	add r13, rsi
	add rsi, r10
	xor r14d, r14d
	xor r12d, r12d
	or r15b, al
	mov qword ptr [rbp - 128], rsi
	or r15b, cl
	jmp .L873bb
.L873ad:
	inc r12
	mov eax, edx
	cmp r12, rax
	jae .L87625
.L873bb:
	test r15b, 1
	jne .L873ad
	mov eax, dword ptr [rbp + 4*r12 - 384]
	xor ecx, ecx
	mov esi, r9d
	jmp .L873e0
.L873d0:
	mov ecx, r8d
	mov r8d, esi
	inc ecx
.L873d8:
	mov esi, r8d
	cmp ecx, r8d
	jae .L873ad
.L873e0:
	lea r8d, [rsi + rcx]
	shr r8d
	lea edi, [8*r8]
	cmp dword ptr [r13 + rdi], eax
	jb .L873d0
	ja .L873d8
	mov ecx, dword ptr [r13 + rdi + 4]
	lea eax, [rcx + r10]
	cmp rax, r11
	jae .L873ad
	add rcx, qword ptr [rbp - 128]
	mov edi, r12d
	lea rax, [rip + emote_file_chunk_buffer_v1003]
	mov esi, 32
	lea rdx, [rip + aS]
	shl edi, 5
	add rdi, rax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov r11, qword ptr [rbp - 104]
	mov r10, qword ptr [rbp - 112]
	mov r9, qword ptr [rbp - 120]
	mov edx, dword ptr [rbp - 60]
	inc r14d
	mov dword ptr [rbp - 48], r14d
	jmp .L873ad
.L87449:
	cmp eax, 5
	jne .L874f9
	test ecx, ecx
	je .L8748f
	cmp r14d, 262145
	jb .L874a8
	jmp .L874f9
.L87464:
	xor r14d, r14d
.L87467:
	mov dword ptr [rbp - 44], 0
.L8746e:
	mov esi, dword ptr [rbp - 84]
.L87471:
	cmp esi, 3
	je .L8752a
	cmp esi, 5
	je .L8752a
	xor r13d, r13d
	lea r9, [rip + aOk]
	jmp .L8750c
.L8748f:
	cmp r14d, 1048576
	ja .L874f9
	mov rdi, qword ptr [rbp - 72]
	mov esi, r14d
	call is_in_menu_package_area_a1920
	test eax, eax
	je .L874f9
.L874a8:
	lea rdi, [rip + aDataLeonidaMod_3]
	mov esi, 260
	xor eax, eax
	xor r14d, r14d
	call qword ptr [rip + open_ptr]
	test eax, eax
	js .L87610
	lea rsi, [rbp - 384]
	mov edi, eax
	mov r15d, eax
	call qword ptr [rip + fstat_ptr]
	test eax, eax
	je .L87652
.L874e1:
	call qword ptr [rip + __error_ptr]
	xor r13d, r13d
	sub r13d, dword ptr [rax]
	xor r14d, r14d
	mov dword ptr [rbp - 44], r13d
	jmp .L87704
.L874f9:
	mov esi, dword ptr [rbp - 84]
	mov r13d, 4294967274
	lea r9, [rip + aFailedErrno]
	xor r14d, r14d
.L8750c:
	mov ecx, dword ptr [rbp - 64]
	mov edx, dword ptr [rbp - 52]
	neg r13d
	lea rdi, [rip + aHelperAnimsOpU]
	mov r8d, r14d
	xor eax, eax
	mov dword ptr [rsp], r13d
	call log_printf_7eef0
.L8752a:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rax, [rbx + 1172]
	je .L87552
	lea rsi, [rbp - 48]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L87569
.L87552:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 48]
	mov rsi, rax
	mov ecx, 4
	call write_game_memory_83b50
.L87569:
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L875fe
	lea rdi, [rbx + 1176]
	lea rsi, [rbp - 44]
	mov edx, 4
	call write_menu_memory_947c0
	test eax, eax
	je .L87598
.L87591:
	mov eax, 4294967295
	jmp .L875fe
.L87598:
	add rbx, 1156
	lea rsi, [rbp - 92]
	mov edx, 4
	mov rdi, rbx
	call write_menu_memory_947c0
	test eax, eax
	mov eax, 4294967295
	jne .L875fe
	lea rsi, [rbp - 384]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 384], 1000
	mulx rcx, rcx, qword ptr [rbp - 376]
	shr rcx, 18
	lea rax, [rax + rcx + 3000]
	mov qword ptr [rip + next_service_at_v1003], rax
	xor eax, eax
.L875fe:
	add rsp, 360
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L87610:
	call qword ptr [rip + __error_ptr]
	xor r13d, r13d
	sub r13d, dword ptr [rax]
	mov dword ptr [rbp - 44], r13d
	jmp .L8770d
.L87625:
	test edx, edx
	je .L87467
	mov edi, 256
	add rdi, qword ptr [rbp - 72]
	shl edx, 5
	lea rsi, [rip + emote_file_chunk_buffer_v1003]
	call write_menu_memory_947c0
	test eax, eax
	jne .L87591
	jmp .L87467
.L87652:
	cmp word ptr [rbp - 376], 36863
	jg .L876fb
	mov esi, dword ptr [rbp - 52]
	mov edi, r15d
	xor edx, edx
	xor r14d, r14d
	call qword ptr [rip + lseek_ptr]
	test rax, rax
	js .L874e1
	mov edx, dword ptr [rbp - 64]
	mov r13d, 0
	mov dword ptr [rbp - 44], 0
	test edx, edx
	je .L87704
	xor r14d, r14d
	lea r12, [rip + emote_file_chunk_buffer_v1003]
	jmp .L876b5
.L8769b:
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 4
	jne .L8773d
.L876aa:
	mov edx, dword ptr [rbp - 64]
	xor r13d, r13d
	cmp r14d, edx
	jae .L87704
.L876b5:
	sub edx, r14d
	mov eax, 262144
	mov edi, r15d
	mov rsi, r12
	cmp edx, 262144
	cmovae edx, eax
	call qword ptr [rip + read_ptr]
	test rax, rax
	js .L8769b
	je .L87725
	mov edi, r14d
	add rdi, qword ptr [rbp - 72]
	mov r13, rax
	mov rsi, r12
	mov edx, r13d
	call write_menu_memory_947c0
	test eax, eax
	jne .L8772a
	add r14d, r13d
	mov dword ptr [rbp - 48], r14d
	jmp .L876aa
.L876fb:
	mov r13d, 4294967274
	xor r14d, r14d
.L87704:
	mov edi, r15d
	call qword ptr [rip + close_ptr]
.L8770d:
	mov esi, dword ptr [rbp - 84]
	test r13d, r13d
	je .L87471
	lea r9, [rip + aFailedErrno]
	jmp .L8750c
.L87725:
	xor r13d, r13d
	jmp .L87704
.L8772a:
	mov edi, r15d
	call qword ptr [rip + close_ptr]
	mov eax, 4294967295
	jmp .L875fe
.L8773d:
	call qword ptr [rip + __error_ptr]
	xor r13d, r13d
	sub r13d, dword ptr [rax]
	xor r14d, r14d
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 44], r13d
	jmp .L87704
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size serve_emote_requests_87120, . - serve_emote_requests_87120
.endif

// Main helper pass: serves the menu's mailboxes for saves, settings, files, logs and sensors.
.ifndef FROM_C_service_menu_requests_87760
	.section .text.service_menu_requests_87760,"ax",@progbits
	.globl service_menu_requests_87760
	.type service_menu_requests_87760,@function
service_menu_requests_87760:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2296
	mov rax, qword ptr [rip + menu_mailbox_address_v1003]
	mov r15d, 4294967295
	test rax, rax
	je .L890a9
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L877b2
	lea rsi, [rbp - 2304]
	mov rdi, rax
	mov edx, 1104
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	je .L877d4
	jmp .L890a9
.L877b2:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 2304]
	mov rsi, rax
	mov ecx, 1104
	call read_game_memory_81670
	test eax, eax
	jne .L890a9
.L877d4:
	cmp dword ptr [rbp - 2304], 827345992
	jne .L890a9
	mov rsi, qword ptr [rip + menu_mailbox_address_v1003]
	lea rdx, [rbp - 2296]
	add rsi, 4
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L8781e
	mov rdi, rsi
	mov rsi, rdx
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .L890a9
	jmp .L87836
.L8781e:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov ecx, 4
	call write_game_memory_83b50
	test eax, eax
	jne .L890a9
.L87836:
	mov rdx, qword ptr [rbp - 2288]
	mov ebx, dword ptr [rbp - 2272]
	mov eax, dword ptr [rbp - 2268]
	mov dword ptr [rbp - 76], 0
	mov dword ptr [rbp - 148], 0
	test rdx, rdx
	setne cl
	cmp ebx, 2
	setae sil
	cmp eax, 16
	setae dil
	and dil, sil
	and dil, cl
	cmp dil, 1
	jne .L8793d
	mov r14d, eax
	mov r12d, r14d
	imul r12d, ebx
	cmp r12d, 16384
	ja .L8793d
	cmp byte ptr [rip + helper_requests_byte_44e06f0], 1
	mov esi, dword ptr [rbp - 2292]
	jne .L878ac
	cmp esi, dword ptr [rip + helper_requests_int_44e06f4]
	je .L878d6
.L878ac:
	lea rdi, [rip + aHelperMenuImag]
	mov ecx, ebx
	mov r8d, r14d
	xor eax, eax
	mov byte ptr [rip + helper_requests_byte_44e06f0], 1
	mov dword ptr [rip + helper_requests_int_44e06f4], esi
	mov dword ptr [rip + menu_request_serial_v1003], 0
	call log_printf_7eef0
.L878d6:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov rax, qword ptr [rbp - 2280]
	je .L878fb
	lea rsi, [rbp - 76]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L87912
.L878fb:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 76]
	mov rsi, rax
	mov ecx, 4
	call read_game_memory_81670
.L87912:
	test eax, eax
	jne .L890a9
	mov eax, dword ptr [rbp - 76]
	mov edx, dword ptr [rip + menu_request_serial_v1003]
	cmp eax, edx
	jns .L87933
	xor edx, edx
	mov dword ptr [rip + menu_request_serial_v1003], 0
.L87933:
	mov ecx, eax
	sub ecx, edx
	jne .L87c40
.L8793d:
	lea rax, [rip + aOk]
	mov bl, 1
	lea r13, [rbp - 128]
	xor r15d, r15d
	mov qword ptr [rbp - 64], rax
	jmp .L87994
.L87953:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 1200]
	mov ecx, 4
	call write_game_memory_83b50
	test eax, eax
	jne .L87b15
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L87980:
	mov r15d, 1
	test bl, 1
	mov ebx, 0
	je .L87b20
.L87994:
	mov eax, dword ptr [rbp + 4*r15 - 2256]
	mov ecx, dword ptr [rbp + 4*r15 - 2248]
	mov dword ptr [rbp - 128], 0
	mov dword ptr [rbp - 1200], eax
	test al, 1
	jne .L87980
	cmp eax, ecx
	je .L87980
	mov rax, qword ptr [rip + menu_mailbox_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rsi, [rax + 4*r15 + 48]
	je .L879e9
	mov rdi, rsi
	mov rsi, r13
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	je .L87a04
	jmp .L87b15
.L879e9:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rdx, r13
	mov ecx, 4
	call read_game_memory_81670
	test eax, eax
	jne .L87b15
.L87a04:
	mov eax, dword ptr [rbp - 128]
	cmp eax, dword ptr [rbp - 1200]
	jne .L87980
	mov r14d, dword ptr [rbp + 4*r15 - 2240]
	lea rcx, [rip + helper_requests_pointer_a378e0]
	mov r12, r13
	mov r8d, 4294967274
	mov r13, qword ptr [rcx + 8*r15]
	lea rcx, [rip + aFailedErrno]
	lea eax, [r14 - 1]
	cmp eax, 511
	ja .L87a74
	mov rsi, r15
	lea rax, [rbp - 2224]
	mov rdi, r13
	mov edx, r14d
	shl rsi, 9
	add rsi, rax
	call write_file_atomically_93410
	test eax, eax
	lea rcx, [rip + aFailedErrno]
	lea rdx, [rip + aOk]
	mov r8d, eax
	cmove rcx, rdx
.L87a74:
	mov dword ptr [rbp - 52], r8d
	neg r8d
	lea rdi, [rip + aHelperSaveSDBy]
	mov rsi, r13
	mov edx, r14d
	xor eax, eax
	shl r15, 2
	call log_printf_7eef0
	mov rax, qword ptr [rip + menu_mailbox_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rsi, [rax + r15 + 72]
	je .L87ac0
	mov rdi, rsi
	lea rsi, [rbp - 52]
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L87ad4
.L87ac0:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 52]
	mov ecx, 4
	call write_game_memory_83b50
.L87ad4:
	mov r13, r12
	test eax, eax
	jne .L87b15
	mov rax, qword ptr [rip + menu_mailbox_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rsi, [rax + r15 + 56]
	je .L87953
	mov rdi, rsi
	lea rsi, [rbp - 1200]
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	je .L87980
.L87b15:
	mov r15d, 4294967295
	jmp .L890a9
.L87b20:
	cmp qword ptr [rip + risky_option_started_at_v1003], 0
	mov rbx, qword ptr [rip + menu_mailbox_address_v1003]
	je .L87b9c
	lea rsi, [rbp - 1200]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 1200], 1000
	mulx rcx, rcx, qword ptr [rbp - 1192]
	shr rcx, 18
	add rcx, rax
	sub rcx, qword ptr [rip + risky_option_started_at_v1003]
	cmp rcx, 60001
	jb .L87b9c
	lea rdi, [rip + aDataLeonidaCon_3]
	call qword ptr [rip + remove_ptr]
	lea rdi, [rip + aHelperSavedSet]
	mov qword ptr [rip + risky_option_started_at_v1003], 0
	call log_line_7ede0
.L87b9c:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea r12, [rbx + 1104]
	je .L87bc4
	lea rsi, [rbp - 1200]
	mov rdi, r12
	mov edx, 40
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L87bde
.L87bc4:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 1200]
	mov rsi, r12
	mov ecx, 40
	call read_game_memory_81670
.L87bde:
	xor r14d, r14d
	test eax, eax
	jne .L880fa
	cmp dword ptr [rbp - 1200], 826691400
	jne .L880fa
	mov eax, dword ptr [rbp - 1192]
	cmp eax, dword ptr [rbp - 1188]
	mov edx, eax
	sete cl
	or dl, cl
	test dl, 1
	jne .L880fa
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov dword ptr [rbp - 52], eax
	je .L87d10
	lea rsi, [rbp - 1200]
	mov rdi, r12
	mov edx, 40
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L87d2a
.L87c40:
	sub ecx, ebx
	jb .L87c5e
	mov edx, dword ptr [rip + handled_request_total_v1003]
	sub eax, ebx
	inc eax
	mov dword ptr [rip + menu_request_serial_v1003], eax
	lea ecx, [rcx + rdx + 1]
	mov dword ptr [rip + handled_request_total_v1003], ecx
.L87c5e:
	mov rdi, qword ptr [rbp - 2288]
	lea rsi, [rip + helper_requests_data_44e0700]
	mov edx, r12d
	call read_menu_memory_908c0
	test eax, eax
	jne .L890a9
	mov rdi, qword ptr [rbp - 2280]
	lea rsi, [rbp - 148]
	mov edx, 4
	call read_menu_memory_908c0
	test eax, eax
	jne .L890a9
	mov r15d, dword ptr [rip + menu_request_serial_v1003]
	mov eax, dword ptr [rbp - 76]
	cmp r15d, eax
	jne .L87fb6
	mov eax, r15d
.L87cb2:
	mov ecx, dword ptr [rip + handled_request_total_v1003]
	mov dword ptr [rip + menu_request_serial_v1003], eax
	test ecx, ecx
	je .L87cf5
	lea rbx, [rbp - 1200]
	lea rdx, [rip + aHelperULinesLo]
	mov esi, 64
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	movsxd rsi, eax
	mov rdi, rbx
	call append_menu_log_a19c0
	mov dword ptr [rip + handled_request_total_v1003], 0
.L87cf5:
	mov rdi, qword ptr [rip + long_447af60]
	test rdi, rdi
	je .L8793d
	call qword ptr [rip + fflush_ptr]
	jmp .L8793d
.L87d10:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 1200]
	mov rsi, r12
	mov ecx, 40
	call read_game_memory_81670
.L87d2a:
	test eax, eax
	je .L87d39
	mov r15d, 4294967295
	jmp .L880f7
.L87d39:
	xor r15d, r15d
	mov eax, dword ptr [rbp - 1192]
	cmp eax, dword ptr [rbp - 52]
	jne .L880f7
	mov esi, dword ptr [rbp - 1196]
	cmp esi, 5
	jne .L87e13
	mov edx, dword ptr [rbp - 1176]
	mov rsi, qword ptr [rbp - 1184]
	mov dword ptr [rbp - 44], 0
	mov dword ptr [rbp - 48], 0
	mov qword ptr [rbp - 128], 0
	cmp edx, 1048577
	mov edi, edx
	setb al
	cmp rsi, 65536
	setae cl
	add rdi, rsi
	cmp rdi, rsi
	seta dil
	and cl, al
	and cl, dil
	cmp cl, 1
	jne .L88075
	lea rax, [rbp - 44]
	mov rdi, rsi
	mov edx, 4
	mov rsi, rax
	call read_menu_memory_908c0
	test eax, eax
	jne .L88068
	cmp dword ptr [rbp - 44], 826753356
	jne .L88068
	mov edi, dword ptr [rbp - 1176]
	lea rsi, [rbp - 128]
	lea rdx, [rbp - 48]
	call load_language_file_a1ac0
	mov ecx, dword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 1184]
	mov dword ptr [rbp - 152], eax
	test eax, eax
	je .L8927b
	mov edx, dword ptr [rbp - 1176]
	mov r9d, eax
	lea r8, [rip + aFailedErrno]
	jmp .L8808e
.L87e13:
	lea eax, [rsi - 10]
	cmp eax, 2
	ja .L87ec9
	cmp dword ptr [rbp - 1176], 16096
	mov rdi, qword ptr [rbp - 1184]
	mov dword ptr [rbp - 128], 0
	mov dword ptr [rbp - 44], 0
	lea rcx, [rdi - 65536]
	sete al
	cmp rcx, -81632
	setb cl
	and cl, al
	cmp cl, 1
	jne .L87f94
	lea rsi, [rbp - 128]
	mov edx, 4
	call read_menu_memory_908c0
	mov esi, dword ptr [rbp - 1196]
	test eax, eax
	jne .L87f94
	cmp dword ptr [rbp - 128], 826753356
	jne .L87f94
	mov rax, qword ptr [rbp - 1184]
	mov edx, dword ptr [rbp - 1176]
	mov edi, esi
	lea rcx, [rbp - 44]
	mov rsi, rax
	call handle_teleport_request_a25d0
	mov esi, dword ptr [rbp - 1196]
	mov edx, dword ptr [rbp - 44]
	mov r8d, eax
	mov dword ptr [rbp - 48], eax
	test eax, eax
	lea rax, [rip + aOk]
	lea rcx, [rip + aFailedErrno]
	cmove rcx, rax
	jmp .L87faa
.L87ec9:
	lea eax, [rsi - 13]
	cmp eax, 4
	jb .L87eda
	cmp esi, 19
	jne .L89328
.L87eda:
	mov eax, dword ptr [rbp - 1176]
	mov rdi, qword ptr [rbp - 1184]
	mov dword ptr [rbp - 128], 0
	mov dword ptr [rbp - 44], 0
	cmp eax, 19752
	sete cl
	cmp eax, 35176
	mov eax, eax
	sete dl
	or dl, cl
	cmp rdi, 65536
	setae cl
	add rax, rdi
	and cl, dl
	cmp rax, rdi
	seta al
	and al, cl
	cmp al, 1
	jne .L88011
	lea rsi, [rbp - 128]
	mov edx, 4
	call read_menu_memory_908c0
	mov esi, dword ptr [rbp - 1196]
	test eax, eax
	jne .L88011
	cmp dword ptr [rbp - 128], 826753356
	jne .L88011
	mov rax, qword ptr [rbp - 1184]
	mov edx, dword ptr [rbp - 1176]
	mov edi, esi
	lea rcx, [rbp - 44]
	mov rsi, rax
	call handle_spooner_file_request_a3100
	mov esi, dword ptr [rbp - 1196]
	mov edx, dword ptr [rbp - 44]
	mov r8d, eax
	mov dword ptr [rbp - 48], eax
	test eax, eax
	lea rax, [rip + aOk]
	lea rcx, [rip + aFailedErrno]
	cmove rcx, rax
	jmp .L88027
.L87f94:
	mov dword ptr [rbp - 48], 4294967274
	lea rcx, [rip + aFailedErrno]
	mov r8d, 4294967274
	xor edx, edx
.L87faa:
	neg r8d
	lea rdi, [rip + aHelperSavedLoc]
	jmp .L88031
.L87fb6:
	lea r13d, [r14 - 1]
	jmp .L87ffb
.L87fbc:
	mov eax, r15d
	xor edx, edx
	div ebx
	imul rdx, r14
	lea rax, [rip + helper_requests_data_44e0700]
	lea r12, [rdx + rax]
	mov rdi, r12
	mov byte ptr [r13 + r12], 0
	call qword ptr [rip + strlen_ptr]
	mov rdi, r12
	mov rsi, rax
	call append_menu_log_a19c0
	mov eax, dword ptr [rbp - 76]
.L87fef:
	inc r15d
	cmp r15d, eax
	je .L87cb2
.L87ffb:
	lea ecx, [rbx + r15]
	sub ecx, dword ptr [rbp - 148]
	test ecx, ecx
	jg .L87fbc
	inc dword ptr [rip + handled_request_total_v1003]
	jmp .L87fef
.L88011:
	mov dword ptr [rbp - 48], 4294967274
	lea rcx, [rip + aFailedErrno]
	mov r8d, 4294967274
	xor edx, edx
.L88027:
	neg r8d
	lea rdi, [rip + aHelperXmlRecor]
.L88031:
	xor eax, eax
	call log_printf_7eef0
	lea rdi, [rbx + 1132]
	lea rsi, [rbp - 44]
	mov edx, 4
	call write_menu_memory_947c0
	mov r15d, 4294967295
	test eax, eax
	jne .L880f7
	lea rdi, [rbx + 1136]
	lea rsi, [rbp - 48]
	jmp .L880cc
.L88068:
	mov rsi, qword ptr [rbp - 1184]
	mov edx, dword ptr [rbp - 1176]
.L88075:
	mov dword ptr [rbp - 152], 4294967274
	lea r8, [rip + aFailedErrno]
	mov r9d, 4294967274
	xor ecx, ecx
.L8808e:
	neg r9d
	lea rdi, [rip + aHelperLanguage]
	xor eax, eax
	call log_printf_7eef0
	lea rdi, [rbx + 1132]
	lea rsi, [rbp - 48]
	mov edx, 4
	call write_menu_memory_947c0
	mov r15d, 4294967295
	test eax, eax
	jne .L880f7
	lea rdi, [rbx + 1136]
	lea rsi, [rbp - 152]
.L880cc:
	mov edx, 4
	call write_menu_memory_947c0
	test eax, eax
	jne .L880f7
	add rbx, 1116
	lea rsi, [rbp - 52]
	mov edx, 4
	mov rdi, rbx
	call write_menu_memory_947c0
	neg eax
	sbb r15d, r15d
.L880f7:
	mov r14d, r15d
.L880fa:
	movabs r12, 627065227324
	call serve_emote_requests_87120
	mov ebx, eax
	call serve_data_file_pages_914a0
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov r15d, eax
	mov eax, dword ptr [rip + vipatch_applied_mask_v1003]
	mov dword ptr [rbp - 128], 0
	mov dword ptr [rbp - 64], eax
	je .L88143
	lea rdi, [r12 + 4]
	lea rsi, [rbp - 128]
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L8815c
.L88143:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [r12 + 4]
	lea rdx, [rbp - 128]
	mov ecx, 4
	call read_game_memory_81670
.L8815c:
	mov r13d, 4294967295
	test eax, eax
	jne .L882e7
	mov edx, dword ptr [rbp - 128]
	xor r13d, r13d
	mov eax, edx
	mov ecx, edx
	and eax, 100663295
	and ecx, 4194303
	or eax, 33554432
	cmp byte ptr [rip + is_menu_service_allowed_v1003], 1
	mov dword ptr [rbp - 128], ecx
	mov dword ptr [rbp - 52], eax
	jne .L882e7
	xor ecx, ecx
	mov dword ptr [rbp - 44], 0
	test edx, edx
	js .L882d0
	cmp eax, dword ptr [rip + vipatch_config_mask_v1003]
	je .L882d0
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L881d2
	lea rsi, [rbp - 44]
	mov rdi, r12
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L881e9
.L881d2:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 44]
	mov rsi, r12
	mov ecx, 4
	call read_game_memory_81670
.L881e9:
	xor ecx, ecx
	test eax, eax
	jne .L882d0
	cmp dword ptr [rbp - 44], 1
	jne .L882d0
	mov eax, dword ptr [rbp - 52]
	cmp eax, dword ptr [rip + helper_requests_int_4df0600]
	jne .L8828f
	cmp qword ptr [rip + code_toggle_address_v1003], 0
	je .L8828f
	lea rsi, [rbp - 1200]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 1200], 1000
	mulx rcx, rcx, qword ptr [rbp - 1192]
	shr rcx, 18
	add rcx, rax
	sub rcx, qword ptr [rip + code_toggle_address_v1003]
	cmp rcx, 1500
	jb .L882d7
	mov edi, dword ptr [rbp - 52]
	mov qword ptr [rip + code_toggle_address_v1003], 0
	call save_vipatch_config_93510
	lea rdi, [r12 + 16]
	lea rsi, [rbp - 52]
	mov edx, 4
	call write_menu_memory_947c0
	mov r13d, 4294967295
	test eax, eax
	jne .L882e7
	jmp .L882d7
.L8828f:
	lea rsi, [rbp - 1200]
	mov edi, 4
	mov dword ptr [rip + helper_requests_int_4df0600], eax
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 1200], 1000
	mulx rcx, rcx, qword ptr [rbp - 1192]
	shr rcx, 18
	add rcx, rax
	or rcx, 1
.L882d0:
	mov qword ptr [rip + code_toggle_address_v1003], rcx
.L882d7:
	xor r13d, r13d
	cmp byte ptr [rip + is_game_code_locked_v1003], 0
	je .L88916
.L882e7:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov dword ptr [rbp - 1200], 0
	je .L88317
	lea rdi, [r12 + 14236]
	lea rsi, [rbp - 1200]
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L88336
.L88317:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [r12 + 14236]
	lea rdx, [rbp - 1200]
	mov ecx, 4
	call read_game_memory_81670
.L88336:
	or ebx, r14d
	mov r14d, 4294967295
	test eax, eax
	je .L88435
.L88347:
	lea rsi, [rbp - 1200]
	mov edi, 4
	mov dword ptr [rbp - 64], r14d
	or ebx, r15d
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rcx, qword ptr [rbp - 1200], 1000
	xor r14d, r14d
	mulx rax, rax, qword ptr [rbp - 1192]
	shr rax, 18
	add rax, rcx
	cmp rax, qword ptr [rip + helper_requests_long_4df0620]
	jb .L88720
	add rax, 500
	cmp byte ptr [rip + helper_requests_byte_4df0648], 0
	mov qword ptr [rip + helper_requests_long_4df0620], rax
	jne .L88549
	lea r15, [rip + game_memory_lock_v1003]
	mov rdi, r15
	call qword ptr [rip + pthread_mutex_lock_ptr]
	lea rdi, [rip + aLibkernelSysSp_0]
	mov esi, 1
	.byte 0x67,0xe8,0xaf,0xb5,0xfe,0xff
	mov rdi, r15
	mov r14, rax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov byte ptr [rip + helper_requests_byte_4df0648], 1
	test r14, r14
	je .L88501
	lea r15, [rip + dlsym]
	lea rsi, [rip + aScekernelgetcp]
	mov rdi, r14
	call r15
	lea rsi, [rip + aScekernelgetso]
	mov rdi, r14
	mov qword ptr [rip + loader_symbol_a_v1003], rax
	call r15
	lea rsi, [rip + aScekernelgetcu]
	mov rdi, r14
	mov qword ptr [rip + loader_symbol_b_v1003], rax
	call r15
	mov qword ptr [rip + loader_module_handle_v1003], rax
	jmp .L88508
.L88435:
	xor eax, eax
	cmp dword ptr [rbp - 1200], 1
	sete al
	xor r14d, r14d
	cmp byte ptr [rip + is_menu_service_allowed_v1003], 1
	mov dword ptr [rbp - 1200], eax
	jne .L88347
	test byte ptr [rip + is_game_code_locked_v1003], 1
	jne .L88347
	cmp dword ptr [rip + code_toggle_value_v1003], eax
	je .L88347
	cmp dword ptr [rip + code_toggle_tries_v1003], 2
	jg .L88347
	mov ecx, dword ptr [rip + ps5debug_socket_v1003]
	mov dword ptr [rbp - 64], ecx
	test ecx, ecx
	js .L88acf
.L8848e:
	xor edx, edx
	xor esi, esi
	test eax, eax
	lea r14, [rip + helper_requests_data_a39450]
	mov rdi, qword ptr [rip + game_image_base_v1003]
	sete sil
	setne dl
	mov eax, esi
	shl eax, 5
	lea eax, [rax + 2*rax]
	lea r8, [r14 + rax]
	add rdi, qword ptr [rax + r14]
	mov ecx, dword ptr [rax + r14 + 8]
	mov rsi, qword ptr [r8 + 8*rsi + 16]
	mov rdx, qword ptr [r8 + 8*rdx + 16]
	call patch_game_code_85c50
	mov edx, dword ptr [rbp - 1200]
	xor ecx, ecx
	test eax, eax
	js .L88c45
	cmp eax, 2
	sete cl
	test edx, edx
	setne sil
	test cl, sil
	je .L88c4e
	mov r9d, 2
	xor ecx, ecx
	xor edx, edx
	jmp .L891c2
.L88501:
	mov rax, qword ptr [rip + loader_module_handle_v1003]
.L88508:
	cmp qword ptr [rip + loader_symbol_a_v1003], 0
	lea rcx, [rip + aOk]
	lea rdi, [rip + aMissing]
	mov rsi, rcx
	mov rdx, rcx
	cmove rsi, rdi
	cmp qword ptr [rip + loader_symbol_b_v1003], 0
	cmove rdx, rdi
	test rax, rax
	cmove rcx, rdi
	lea rdi, [rip + aHelperSensorFu]
	xor eax, eax
	call log_printf_7eef0
.L88549:
	mov dword ptr [rip + request_reply_header_v1003], 827216712
	inc dword ptr [rip + helper_requests_int_4df062c]
	mov rcx, qword ptr [rip + loader_symbol_a_v1003]
	vxorps xmm0, xmm0, xmm0
	mov r14d, 4294967294
	mov eax, 4294967294
	mov dword ptr [rbp - 128], 4294966296
	mov dword ptr [rbp - 52], 4294966296
	mov word ptr [rbp - 44], 65535
	vmovups ymmword ptr [rbp - 1200], ymm0
	test rcx, rcx
	je .L88599
	lea rdi, [rbp - 128]
	vzeroupper
	call rcx
.L88599:
	mov dword ptr [rip + request_reply_field_a_v1003], eax
	mov rax, qword ptr [rip + loader_symbol_b_v1003]
	test rax, rax
	je .L885b9
	lea rsi, [rbp - 52]
	xor edi, edi
	vzeroupper
	call rax
	mov r14d, eax
.L885b9:
	mov rax, qword ptr [rip + loader_module_handle_v1003]
	mov dword ptr [rip + request_reply_field_b_v1003], r14d
	test rax, rax
	je .L885de
	lea rdi, [rbp - 44]
	lea rsi, [rbp - 1200]
	vzeroupper
	call rax
	jmp .L885e3
.L885de:
	mov eax, 4294967294
.L885e3:
	mov dword ptr [rip + helper_requests_int_4df0644], eax
	mov edx, dword ptr [rip + request_reply_field_a_v1003]
	test edx, edx
	jne .L88614
	mov ecx, 4294967165
	add ecx, dword ptr [rbp - 128]
	xor edx, edx
	cmp ecx, 4294967165
	ja .L88614
	mov edx, 4294967295
	mov dword ptr [rip + request_reply_field_a_v1003], 4294967295
.L88614:
	mov r8d, dword ptr [rip + request_reply_field_b_v1003]
	test r8d, r8d
	jne .L88643
	mov ecx, 4294967165
	add ecx, dword ptr [rbp - 52]
	xor r8d, r8d
	cmp ecx, 4294967165
	ja .L88643
	mov r8d, 4294967295
	mov dword ptr [rip + request_reply_field_b_v1003], 4294967295
.L88643:
	movzx esi, word ptr [rbp - 44]
	test eax, eax
	sete cl
	movzx r9d, si
	cmp r9w, 1025
	setae sil
	and sil, cl
	cmp sil, 1
	jne .L88672
	mov eax, 4294967295
	mov dword ptr [rip + helper_requests_int_4df0644], 4294967295
.L88672:
	mov esi, dword ptr [rbp - 128]
	mov ecx, dword ptr [rbp - 52]
	mov dword ptr [rip + helper_requests_int_4df0630], esi
	mov dword ptr [rip + helper_requests_int_4df0634], ecx
	mov dword ptr [rip + helper_requests_int_4df0638], r9d
	cmp edx, dword ptr [rip + helper_requests_int_35f9370]
	jne .L886a4
	cmp r8d, dword ptr [rip + helper_requests_int_35f9374]
	jne .L886a4
	cmp eax, dword ptr [rip + helper_requests_int_35f9378]
	je .L886cb
.L886a4:
	mov dword ptr [rip + helper_requests_int_35f9378], eax
	mov dword ptr [rsp], eax
	lea rdi, [rip + aHelperSensorsC]
	xor eax, eax
	mov dword ptr [rip + helper_requests_int_35f9370], edx
	mov dword ptr [rip + helper_requests_int_35f9374], r8d
	vzeroupper
	call log_printf_7eef0
.L886cb:
	mov eax, 1824
	add rax, qword ptr [rip + menu_mailbox_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L886fe
	lea rsi, [rip + request_reply_header_v1003]
	mov rdi, rax
	mov edx, 32
	mov ecx, 1
	vzeroupper
	call copy_game_memory_direct_944a0
	jmp .L8871b
.L886fe:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + request_reply_header_v1003]
	mov rsi, rax
	mov ecx, 32
	vzeroupper
	call write_game_memory_83b50
.L8871b:
	neg eax
	sbb r14d, r14d
.L88720:
	or ebx, r13d
	cmp byte ptr [rip + helper_requests_byte_4df0668], 0
	mov r13, qword ptr [rip + menu_mailbox_address_v1003]
	jne .L88859
	lea rdi, [rip + aDataLeonidaWeb_1]
	lea rsi, [rip + modes]
	mov byte ptr [rip + helper_requests_byte_4df0668], 1
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L88859
	lea rdi, [rip + long_4df0670]
	mov edx, 1064
	xor esi, esi
	mov r15, rax
	call qword ptr [rip + memset_ptr]
	lea r12, [rip + web_request_url_v1003]
	movabs rax, 4296015872
	mov esi, 1
	mov edx, 1023
	mov rcx, r15
	mov rdi, r12
	mov qword ptr [rip + web_request_limits_v1003], rax
	call qword ptr [rip + fread_ptr]
	lea rcx, [rip + long_4df0670]
	mov byte ptr [rax + rcx + 40], 0
	jmp .L887b8
	.byte 0x66,0x90
.L887b0:
	mov byte ptr [r12], 10
.L887b5:
	inc r12
.L887b8:
	movzx eax, byte ptr [r12]
	cmp eax, 13
	je .L887b0
	test eax, eax
	jne .L887b5
	mov rdi, r15
	call qword ptr [rip + fclose_ptr]
	lea rdi, [rip + aWebProbeOfTheU]
	xor eax, eax
	call log_printf_7eef0
	lea r15, [rbp - 1200]
	mov rdi, r15
	call qword ptr [rip + pthread_attr_init_ptr]
	mov esi, 1048576
	mov rdi, r15
	call qword ptr [rip + pthread_attr_setstacksize_ptr]
	lea rdi, [rip + long_4df0670]
	lea rdx, [rip + web_fetch_thread_b0240]
	mov rsi, r15
	xor ecx, ecx
	mov dword ptr [rip + is_web_fetch_done_v1003], 0
	mov dword ptr [rip + is_web_fetch_started_v1003], 1
	mov dword ptr [rip + is_web_fetch_cancelled_v1003], 0
	call qword ptr [rip + pthread_create_ptr]
	mov rdi, r15
	mov r12d, eax
	call qword ptr [rip + pthread_attr_destroy_ptr]
	test r12d, r12d
	je .L88859
	lea rdi, [rip + aWebProbeThread]
	mov dword ptr [rip + is_web_fetch_started_v1003], 0
	call log_line_7ede0
.L88859:
	or ebx, dword ptr [rbp - 64]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea r15, [r13 + 1856]
	je .L88881
	lea rsi, [rbp - 128]
	mov rdi, r15
	mov edx, 40
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L88898
.L88881:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 128]
	mov rsi, r15
	mov ecx, 40
	call read_game_memory_81670
.L88898:
	mov ecx, eax
	or ebx, r14d
	xor eax, eax
	test ecx, ecx
	jne .L8908e
	cmp dword ptr [rbp - 128], 826431304
	jne .L8908e
	cmp dword ptr [rip + is_web_fetch_started_v1003], 0
	je .L88ea8
	cmp dword ptr [rip + is_web_fetch_done_v1003], 0
	je .L88ea8
	mov rdi, qword ptr [rip + long_4df0670]
	xor esi, esi
	call qword ptr [rip + pthread_join_ptr]
	mov dword ptr [rip + is_web_fetch_started_v1003], 0
	mov dword ptr [rbp - 1200], 0
	cmp dword ptr [rip + data_4df0694], 0
	mov r12d, dword ptr [rip + web_fetch_result_v1003]
	je .L88a4e
	lea rdi, [rip + aWebProbeDone]
	call log_line_7ede0
	jmp .L88e5a
.L88916:
	mov eax, 4290787839
	and eax, dword ptr [rbp - 128]
	mov ecx, dword ptr [rip + requested_patch_mask_v1003]
	and ecx, eax
	mov dword ptr [rip + requested_patch_mask_v1003], ecx
	xor ecx, eax
	mov eax, dword ptr [rip + vipatch_applied_mask_v1003]
	mov dword ptr [rbp - 128], ecx
	cmp ecx, eax
	je .L882e7
	cmp dword ptr [rip + ps5debug_reconnect_tries_v1003], 2
	jg .L882e7
	mov r13d, dword ptr [rip + ps5debug_socket_v1003]
	test r13d, r13d
	js .L88cb9
	mov dword ptr [rbp - 132], r13d
	mov dword ptr [rbp - 144], r14d
	lea r12, [rip + aHelperConnecti]
.L88971:
	lea r14, [rip + helper_requests_pointer_a37df0]
	xor r13d, r13d
	mov dword ptr [rbp - 72], r15d
	jmp .L889ef
.L88981:
	lea r9, [rip + aWriteFailed_0]
	lea rcx, [rip + aLeftAsAnotherT]
	cmove r9, rcx
	test eax, eax
	mov eax, dword ptr [rip + vipatch_applied_mask_v1003]
	lea rcx, [rip + aWritten]
	cmove r9, rcx
.L889a6:
	xor eax, r15d
	mov dword ptr [rip + vipatch_applied_mask_v1003], eax
.L889af:
	mov rax, qword ptr [r14]
	mov rcx, qword ptr [rip + game_image_base_v1003]
	mov rsi, qword ptr [r14 - 16]
	lea rdi, [rip + aCodeToggleSSAt]
	lea rdx, [rip + aOff_0]
	mov r8, r12
	add rcx, qword ptr [rax]
	xor eax, eax
	call log_printf_7eef0
	mov eax, dword ptr [rip + vipatch_applied_mask_v1003]
.L889de:
	inc r13
	add r14, 48
	cmp r13, 22
	je .L88afd
.L889ef:
	mov ecx, dword ptr [rbp - 128]
	mov edx, ecx
	xor edx, eax
	bt edx, r13d
	jae .L889de
	mov edx, 1
	shlx r15d, edx, r13d
	and ecx, r15d
	jne .L889de
	lea r9, [rip + aLeftAsAnotherT]
	test dword ptr [rip + vipatch_failed_mask_v1003], r15d
	jne .L889a6
	mov edi, r13d
	xor esi, esi
	call apply_vipatch_86d50
	cmp eax, 1
	jbe .L88981
	inc dword ptr [rip + ps5debug_reconnect_tries_v1003]
	cmp eax, 2
	lea r9, [rip + aWriteFailed_0]
	lea rax, [rip + aOtherBytesTher_1]
	cmove r9, rax
	jmp .L889af
.L88a4e:
	mov eax, dword ptr [rbp - 120]
	cmp eax, dword ptr [rip + web_request_id_v1003]
	jne .L88e5a
	test al, 1
	sete al
	cmp r12d, -100
	setne cl
	and cl, al
	cmp cl, 1
	jne .L88e5a
	mov r14, r13
	lea rax, [rip + aError_1]
	xor r13d, r13d
	mov qword ptr [rbp - 64], rax
	test r12d, r12d
	jne .L88aac
	mov rdi, qword ptr [rbp - 112]
	mov r12d, 4294967286
	cmp rdi, 65536
	jb .L88aac
	mov eax, dword ptr [rbp - 104]
	cmp eax, dword ptr [rip + web_page_size_v1003]
	jae .L893ef
.L88aac:
	mov esi, dword ptr [rbp - 120]
	mov rdi, r15
	mov edx, r12d
	mov ecx, r13d
	call publish_web_result_b0140
	test eax, eax
	je .L88e35
.L88ac5:
	mov eax, 4294967295
	jmp .L8908e
.L88acf:
	call connect_ps5debug_7f570
	test eax, eax
	je .L88d00
	inc dword ptr [rip + code_toggle_tries_v1003]
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	call qword ptr [rip + close_ptr]
	mov dword ptr [rip + ps5debug_socket_v1003], 4294967295
	jmp .L88347
.L88afd:
	lea r15, [rip + helper_requests_pointer_a37df0]
	xor r14d, r14d
	jmp .L88b5a
.L88b09:
	or dword ptr [rip + vipatch_failed_mask_v1003], r13d
	xor dword ptr [rip + vipatch_applied_mask_v1003], r13d
	lea r9, [rip + aAlreadyThereAn]
.L88b1e:
	mov rax, qword ptr [r15]
	mov rcx, qword ptr [rip + game_image_base_v1003]
	mov rsi, qword ptr [r15 - 16]
	lea rdi, [rip + aCodeToggleSSAt]
	lea rdx, [rip + aOn_0]
	mov r8, r12
	add rcx, qword ptr [rax]
	xor eax, eax
	call log_printf_7eef0
	mov eax, dword ptr [rip + vipatch_applied_mask_v1003]
.L88b4d:
	inc r14
	add r15, 48
	cmp r14, 22
	je .L88bcd
.L88b5a:
	mov ecx, dword ptr [rbp - 128]
	mov edx, ecx
	xor edx, eax
	bt edx, r14d
	jae .L88b4d
	mov edx, 1
	shlx r13d, edx, r14d
	and ecx, r13d
	je .L88b4d
	mov edi, r14d
	mov esi, 1
	call apply_vipatch_86d50
	test eax, eax
	je .L88ba8
	cmp eax, 1
	je .L88b09
	cmp eax, 2
	jne .L88bbb
	or dword ptr [rip + requested_patch_mask_v1003], r13d
	lea r9, [rip + aOtherBytesTher_1]
	jmp .L88b1e
.L88ba8:
	xor dword ptr [rip + vipatch_applied_mask_v1003], r13d
	lea r9, [rip + aWritten]
	jmp .L88b1e
.L88bbb:
	inc dword ptr [rip + ps5debug_reconnect_tries_v1003]
	lea r9, [rip + aWriteFailed_0]
	jmp .L88b1e
.L88bcd:
	mov ecx, dword ptr [rbp - 64]
	mov r15d, dword ptr [rbp - 72]
	mov r14d, dword ptr [rbp - 144]
	movabs r12, 627065227324
	xor ecx, eax
	test ecx, 1536
	je .L88d49
	mov ecx, 2
	test eax, 1024
	jne .L88c05
	mov ecx, dword ptr [rip + int_44a06e0]
.L88c05:
	test eax, 512
	mov edx, 1
	cmove edx, ecx
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov dword ptr [rbp - 1200], edx
	je .L88d1f
	lea rdi, [r12 + 12]
	lea rsi, [rbp - 1200]
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L88d3b
.L88c45:
	xor esi, esi
	xor edi, edi
	jmp .L8914a
.L88c4e:
	mov dword ptr [rbp - 72], eax
	xor eax, eax
	xor esi, esi
	test edx, edx
	mov rdi, qword ptr [rip + game_image_base_v1003]
	sete sil
	setne al
	mov ecx, esi
	shl ecx, 5
	lea rdx, [rcx + r14]
	add rdi, qword ptr [rcx + r14 + 32]
	mov ecx, dword ptr [rcx + r14 + 40]
	mov rsi, qword ptr [rdx + 8*rsi + 48]
	mov rdx, qword ptr [rdx + 8*rax + 48]
	call patch_game_code_85c50
	mov edx, dword ptr [rbp - 1200]
	test eax, eax
	js .L88d0b
	cmp eax, 2
	sete al
	test edx, edx
	setne cl
	test al, cl
	je .L88dc5
	mov esi, 1
	mov edi, 1
.L88cae:
	mov r9d, 2
	jmp .L8915e
.L88cb9:
	call connect_ps5debug_7f570
	test eax, eax
	je .L890be
	mov esi, dword ptr [rip + ps5debug_reconnect_tries_v1003]
	lea rdi, [rip + aCodeTogglePs5d]
	xor eax, eax
	xor r13d, r13d
	inc esi
	mov dword ptr [rip + ps5debug_reconnect_tries_v1003], esi
	call log_printf_7eef0
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	call qword ptr [rip + close_ptr]
	mov dword ptr [rip + ps5debug_socket_v1003], 4294967295
	jmp .L882e7
.L88d00:
	mov eax, dword ptr [rbp - 1200]
	jmp .L8848e
.L88d0b:
	mov edi, 1
	mov esi, 1
.L88d15:
	mov eax, dword ptr [rbp - 72]
	xor ecx, ecx
	jmp .L8914a
.L88d1f:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [r12 + 12]
	lea rdx, [rbp - 1200]
	mov ecx, 4
	call write_game_memory_83b50
.L88d3b:
	mov r13d, 4294967295
	test eax, eax
	jne .L882e7
.L88d49:
	cmp dword ptr [rbp - 132], 0
	js .L88d71
	cmp byte ptr [rip + is_ps5debug_broken_v1003], 1
	mov eax, dword ptr [rip + ps5debug_reconnect_tries_v1003]
	jne .L88d94
	inc eax
	xor r13d, r13d
	mov dword ptr [rip + ps5debug_reconnect_tries_v1003], eax
	jmp .L882e7
.L88d71:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	call qword ptr [rip + close_ptr]
	mov eax, dword ptr [rip + ps5debug_reconnect_tries_v1003]
	mov dword ptr [rip + ps5debug_socket_v1003], 4294967295
	mov byte ptr [rip + is_ps5debug_broken_v1003], 0
.L88d94:
	cmp eax, 3
	jl .L88da5
	lea rdi, [rip + aCodeToggleGivi]
	call log_line_7ede0
.L88da5:
	lea rdi, [r12 + 8]
	lea rsi, [rip + vipatch_applied_mask_v1003]
	mov edx, 4
	call write_menu_memory_947c0
	neg eax
	sbb r13d, r13d
	jmp .L882e7
.L88dc5:
	xor eax, eax
	xor esi, esi
	test edx, edx
	mov ecx, 2
	mov rdi, qword ptr [rip + game_image_base_v1003]
	sete sil
	setne al
	sub ecx, esi
	shl ecx, 5
	lea rdx, [r14 + rcx]
	add rdi, qword ptr [rcx + r14]
	mov ecx, dword ptr [rcx + r14 + 8]
	mov rsi, qword ptr [rdx + 8*rsi + 16]
	mov rdx, qword ptr [rdx + 8*rax + 16]
	call patch_game_code_85c50
	mov edx, dword ptr [rbp - 1200]
	test eax, eax
	js .L8913b
	cmp eax, 2
	mov esi, 2
	mov r9d, 2
	sete al
	test edx, edx
	setne cl
	test al, cl
	je .L892bc
	mov edi, 2
	jmp .L8915e
.L88e35:
	mov esi, dword ptr [rbp - 120]
	mov r8d, dword ptr [rip + web_fetch_system_error_v1003]
	mov rdx, qword ptr [rbp - 64]
	lea rdi, [rip + aWebRequestUAns]
	mov ecx, r12d
	mov r9d, r13d
	xor eax, eax
	call log_printf_7eef0
	mov r13, r14
.L88e5a:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov dword ptr [rip + helper_request_descriptor_v1003], 4294967295
	je .L88e82
	lea rsi, [rbp - 128]
	mov rdi, r15
	mov edx, 40
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L88e99
.L88e82:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 128]
	mov rsi, r15
	mov ecx, 40
	call read_game_memory_81670
.L88e99:
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L8908e
.L88ea8:
	cmp dword ptr [rip + is_web_fetch_started_v1003], 0
	jne .L88ef2
	mov r12d, dword ptr [rbp - 120]
	cmp r12d, dword ptr [rbp - 116]
	mov ecx, r12d
	sete al
	or cl, al
	test cl, 1
	jne .L88ef2
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov dword ptr [rbp - 52], 0
	je .L88fce
	lea rsi, [rbp - 128]
	mov rdi, r15
	mov edx, 40
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L88fe5
.L88ef2:
	cmp dword ptr [rip + is_web_fetch_started_v1003], 0
	je .L88f43
	cmp dword ptr [rip + data_4df0694], 0
	jne .L88f43
	mov eax, dword ptr [rbp - 120]
	cmp eax, dword ptr [rip + web_request_id_v1003]
	je .L88f43
	cmp dword ptr [rip + is_web_fetch_cancelled_v1003], 0
	jne .L88f43
	mov dword ptr [rip + is_web_fetch_cancelled_v1003], 1
	mov edi, dword ptr [rip + web_fetch_connection_id_v1003]
	mov rax, qword ptr [rip + data_4df0b68]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L88f43
	call rax
.L88f43:
	xor eax, eax
	cmp dword ptr [rip + is_web_fetch_started_v1003], 0
	je .L88f5d
	cmp dword ptr [rip + data_4df0694], 0
	jne .L88f5d
	mov eax, dword ptr [rip + http_last_status_v1003]
.L88f5d:
	mov dword ptr [rbp - 1200], eax
	cmp eax, dword ptr [rip + helper_request_descriptor_v1003]
	je .L8908c
	add r13, 1892
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov dword ptr [rip + helper_request_descriptor_v1003], eax
	je .L88fa0
	lea rsi, [rbp - 1200]
	mov rdi, r13
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L88fba
.L88fa0:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 1200]
	mov rsi, r13
	mov ecx, 4
	call write_game_memory_83b50
.L88fba:
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L8908e
	jmp .L8908c
.L88fce:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 128]
	mov rsi, r15
	mov ecx, 40
	call read_game_memory_81670
.L88fe5:
	test eax, eax
	jne .L8908c
	cmp dword ptr [rbp - 120], r12d
	jne .L8908c
	xor r9d, r9d
	cmp dword ptr [rbp - 124], 1
	mov rcx, qword ptr [rbp - 112]
	jne .L89060
	cmp rcx, 65536
	jb .L89060
	cmp dword ptr [rbp - 104], 65536
	jb .L89060
	lea rsi, [rbp - 52]
	mov rdi, rcx
	mov edx, 4
	call read_menu_memory_908c0
	mov r9d, dword ptr [rbp - 52]
	mov ecx, r9d
	xor ecx, 1364346199
	or ecx, eax
	mov rcx, qword ptr [rbp - 112]
	jne .L89060
	lea rsi, [rbp - 1200]
	mov rdi, rcx
	mov edx, 1032
	call read_menu_memory_908c0
	test eax, eax
	je .L890de
	mov rcx, qword ptr [rbp - 112]
	mov r9d, dword ptr [rbp - 52]
.L89060:
	mov edx, dword ptr [rbp - 124]
	mov r8d, dword ptr [rbp - 104]
	lea rdi, [rip + aWebRequestURef]
	mov esi, r12d
	xor eax, eax
	call log_printf_7eef0
	mov edx, 4294967295
.L8907d:
	mov rdi, r15
	mov esi, r12d
	xor ecx, ecx
	call publish_web_result_b0140
	jmp .L8908e
.L8908c:
	xor eax, eax
.L8908e:
	mov rdi, -63488
	add rdi, qword ptr [rip + menu_mailbox_address_v1003]
	or ebx, eax
	call service_web_browser_918c0
	mov r15d, eax
	or r15d, ebx
.L890a9:
	mov eax, r15d
	add rsp, 2296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L890be:
	mov eax, dword ptr [rip + vipatch_applied_mask_v1003]
	lea r12, [rip + aReconnected]
	mov dword ptr [rbp - 132], r13d
	mov dword ptr [rbp - 144], r14d
	jmp .L88971
.L890de:
	lea rsi, [rbp - 1192]
	lea rdi, [rip + web_request_url_v1003]
	mov edx, 1024
	mov byte ptr [rbp - 169], 0
	call qword ptr [rip + memcpy_ptr]
	mov eax, dword ptr [rbp - 1196]
	mov dword ptr [rip + web_request_id_v1003], r12d
	mov dword ptr [rip + web_request_type_v1003], eax
	mov eax, dword ptr [rbp - 104]
	mov dword ptr [rip + web_request_limits_v1003], eax
	mov dword ptr [rip + data_4df0694], 0
	call start_web_fetch_thread_b0010
	mov edx, 4294967286
	test eax, eax
	jne .L8907d
	jmp .L88f43
.L8913b:
	mov eax, dword ptr [rbp - 72]
	mov esi, 2
	xor ecx, ecx
	mov edi, 2
.L8914a:
	mov r9d, 4294967295
	test edx, edx
	sete dl
	cmove ecx, edi
	je .L891c2
	test eax, eax
	js .L891c2
.L8915e:
	mov dword ptr [rbp - 72], r15d
	lea r15, [rsi + 1]
	shl esi, 5
	mov r12d, edi
	mov dword ptr [rbp - 144], r9d
	lea r14, [rsi + r14 - 8]
.L89178:
	mov rdi, qword ptr [rip + game_image_base_v1003]
	add rdi, qword ptr [r14 - 24]
	mov rsi, qword ptr [r14]
	mov rdx, qword ptr [r14 - 8]
	mov ecx, dword ptr [r14 - 16]
	call patch_game_code_85c50
	dec r15
	add r14, -32
	cmp r15, 1
	ja .L89178
	cmp dword ptr [rbp - 1200], 0
	mov r15d, dword ptr [rbp - 72]
	mov r9d, dword ptr [rbp - 144]
	mov ecx, r12d
	movabs r12, 627065227324
	sete dl
.L891c2:
	inc dword ptr [rip + code_toggle_tries_v1003]
	test dl, dl
	lea rax, [rip + aOff_0]
	lea rsi, [rip + aOn_0]
	lea rdx, [rip + aFailedNothingC]
	cmovne rsi, rax
	lea rax, [rip + aFailedTriedAga]
	cmovne rdx, rax
.L891ee:
	lea rdi, [rip + aNoAltitudeMapL]
	mov r8d, 4
	xor eax, eax
	call log_printf_7eef0
	cmp dword ptr [rbp - 64], 0
	jns .L89225
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	call qword ptr [rip + close_ptr]
	mov dword ptr [rip + ps5debug_socket_v1003], 4294967295
	mov byte ptr [rip + is_ps5debug_broken_v1003], 0
.L89225:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L89250
	add r12, 14240
	lea rsi, [rip + code_toggle_value_v1003]
	mov edx, 4
	mov ecx, 1
	mov rdi, r12
	call copy_game_memory_direct_944a0
	jmp .L89271
.L89250:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	add r12, 14240
	lea rdx, [rip + code_toggle_value_v1003]
	mov ecx, 4
	mov rsi, r12
	call write_game_memory_83b50
.L89271:
	neg eax
	sbb r14d, r14d
	jmp .L88347
.L8927b:
	mov rax, qword ptr [rbp - 128]
	mov rdi, rsi
	mov edx, ecx
	mov r14d, ecx
	mov rsi, rax
	call write_menu_memory_947c0
	mov r15d, 4294967295
	test eax, eax
	jne .L880f7
	mov rsi, qword ptr [rbp - 1184]
	mov edx, dword ptr [rbp - 1176]
	lea r8, [rip + aOk]
	xor r9d, r9d
	mov ecx, r14d
	jmp .L8808e
.L892bc:
	xor eax, eax
	xor r8d, r8d
	test edx, edx
	mov rdi, qword ptr [rip + game_image_base_v1003]
	setne r8b
	sete al
	mov ecx, r8d
	shl ecx, 5
	lea ecx, [rcx + 2*rcx]
	lea rdx, [r14 + rcx]
	add rdi, qword ptr [rcx + r14]
	mov ecx, dword ptr [rcx + r14 + 8]
	mov rsi, qword ptr [rdx + 8*rax + 16]
	mov rdx, qword ptr [rdx + 8*r8 + 16]
	call patch_game_code_85c50
	mov edx, dword ptr [rbp - 1200]
	test eax, eax
	js .L894e8
	cmp eax, 2
	sete cl
	test edx, edx
	setne sil
	test cl, sil
	je .L8951c
	mov esi, 3
	mov edi, 3
	jmp .L88cae
.L89328:
	lea eax, [rsi - 6]
	cmp eax, 3
	ja .L89450
	mov eax, dword ptr [rbp - 1176]
	mov rdi, qword ptr [rbp - 1184]
	mov dword ptr [rbp - 128], 0
	mov dword ptr [rbp - 44], 0
	lea ecx, [rax - 8]
	mov eax, eax
	cmp ecx, 16377
	setb cl
	cmp rdi, 65536
	setae dl
	add rax, rdi
	cmp rax, rdi
	seta al
	and dl, cl
	and dl, al
	cmp dl, 1
	jne .L894f7
	lea rsi, [rbp - 128]
	mov edx, 4
	call read_menu_memory_908c0
	mov esi, dword ptr [rbp - 1196]
	test eax, eax
	jne .L894f7
	cmp dword ptr [rbp - 128], 826753356
	jne .L894f7
	mov rax, qword ptr [rbp - 1184]
	mov edx, dword ptr [rbp - 1176]
	mov ecx, dword ptr [rbp - 1172]
	mov edi, esi
	lea r8, [rbp - 44]
	mov rsi, rax
	call handle_config_request_a37b0
	mov esi, dword ptr [rbp - 1196]
	mov edx, dword ptr [rbp - 44]
	mov r8d, eax
	mov dword ptr [rbp - 48], eax
	test eax, eax
	lea rax, [rip + aOk]
	lea rcx, [rip + aFailedErrno]
	cmove rcx, rax
	jmp .L8950d
.L893ef:
	lea rsi, [rbp - 1200]
	mov edx, 4
	call read_menu_memory_908c0
	test eax, eax
	jne .L88aac
	cmp dword ptr [rbp - 1200], 1364346199
	jne .L88aac
	mov rdi, qword ptr [rbp - 112]
	mov rsi, qword ptr [rip + web_page_buffer_v1003]
	mov edx, dword ptr [rip + web_page_size_v1003]
	call write_game_memory_paged_b00a0
	test eax, eax
	jne .L88ac5
	mov r13d, dword ptr [rip + web_page_size_v1003]
	xor r12d, r12d
	lea rax, [rip + aOk]
	mov qword ptr [rbp - 64], rax
	jmp .L88aac
.L89450:
	mov rdi, qword ptr [rbp - 1184]
	mov esi, dword ptr [rbp - 1176]
	mov r14, qword ptr [rip + menu_mailbox_address_v1003]
	call is_in_menu_arena_a1720
	mov r15d, 4294967295
	test eax, eax
	js .L880f7
	mov esi, dword ptr [rbp - 1176]
	mov edx, dword ptr [rbp - 1172]
	mov qword ptr [rbp - 72], r13
	cmp esi, 16385
	mov ecx, esi
	setae dil
	cmp edx, esi
	seta sil
	or sil, dil
	jne .L894b1
	mov rdi, qword ptr [rbp - 1184]
	mov rsi, rdi
	add rsi, rcx
	jae .L8954a
.L894b1:
	xor esi, esi
.L894b3:
	mov eax, dword ptr [rbp - 1196]
	mov dword ptr [rbp - 44], 4294967274
	mov dword ptr [rbp - 48], 0
	lea edi, [rax - 29]
	cmp edi, 2
	jae .L895ed
	test sil, sil
	je .L89694
	mov rdi, qword ptr [rbp - 1184]
	jmp .L89573
.L894e8:
	mov edi, 3
	mov esi, 3
	jmp .L88d15
.L894f7:
	mov dword ptr [rbp - 48], 4294967274
	lea rcx, [rip + aFailedErrno]
	mov r8d, 4294967274
	xor edx, edx
.L8950d:
	neg r8d
	lea rdi, [rip + aHelperConfigJs]
	jmp .L88031
.L8951c:
	test edx, edx
	lea rcx, [rip + aOff_0]
	lea rsi, [rip + aOn_0]
	mov dword ptr [rip + code_toggle_value_v1003], edx
	lea rdx, [rip + aDone]
	mov r9d, eax
	cmove rsi, rcx
	mov ecx, 4
	jmp .L891ee
.L8954a:
	test eax, eax
	je .L89775
	mov eax, dword ptr [rbp - 1196]
	mov sil, 1
	mov dword ptr [rbp - 44], 4294967274
	mov dword ptr [rbp - 48], 0
	lea r8d, [rax - 29]
	cmp r8d, 2
	jae .L895ed
.L89573:
	lea rsi, [rip + request_payload_buffer_v1003]
	mov edx, ecx
	call read_menu_memory_908c0
	test eax, eax
	jne .L880f7
	mov edi, dword ptr [rbp - 1196]
	mov esi, dword ptr [rbp - 1176]
	mov edx, dword ptr [rbp - 1172]
	lea rcx, [rbp - 48]
	call save_handling_file_a3c80
	mov ecx, dword ptr [rbp - 1196]
	mov r8d, dword ptr [rbp - 48]
	mov dword ptr [rbp - 44], eax
	test eax, eax
	je .L89800
.L895b9:
	mov rdx, qword ptr [rbp - 64]
	test cl, 1
	lea rcx, [rip + aWrite_0]
	lea rsi, [rip + aRead_1]
	cmove rsi, rcx
	test eax, eax
	lea rcx, [rip + aFailedErrno]
	cmovne rdx, rcx
	mov qword ptr [rbp - 64], rdx
	mov edx, 28
	jmp .L896bd
.L895ed:
	lea edi, [rax - 31]
	cmp edi, 2
	ja .L89667
	cmp ecx, 9856
	sete cl
	test cl, sil
	je .L896dd
	mov rdi, qword ptr [rbp - 1184]
	lea rsi, [rip + request_payload_buffer_v1003]
	mov edx, 128
	call read_menu_memory_908c0
	test eax, eax
	jne .L880f7
	mov edi, dword ptr [rbp - 1196]
	lea rsi, [rbp - 48]
	call handle_mods_request_a3f20
	mov edx, dword ptr [rbp - 48]
	mov dword ptr [rbp - 44], eax
	test edx, edx
	je .L8993b
	mov rdi, qword ptr [rbp - 1184]
	lea rsi, [rip + request_payload_buffer_v1003]
	call write_menu_memory_947c0
	test eax, eax
	jne .L880f7
	mov ecx, dword ptr [rbp - 44]
	jmp .L8993d
.L89667:
	lea rdi, [rip + aGarage]
	lea ecx, [rax - 3]
	mov r12b, 1
	mov qword ptr [rbp - 144], rdi
	cmp ecx, 2
	jae .L89730
	lea rcx, [rip + aDataLeonidaCon_7]
	mov qword ptr [rbp - 72], rcx
	jmp .L89869
.L89694:
	test al, 1
	lea rax, [rip + aWrite_0]
	lea rsi, [rip + aRead_1]
	cmove rsi, rax
	lea rax, [rip + aFailedErrno]
	xor r8d, r8d
	xor edx, edx
	mov qword ptr [rbp - 64], rax
	mov eax, 4294967274
.L896bd:
	mov r9, qword ptr [rbp - 64]
	neg eax
	lea rdi, [rip + aHelperHandling]
	lea rcx, [rip + request_payload_body_v1003]
	mov dword ptr [rsp], eax
	xor eax, eax
	call log_printf_7eef0
	jmp .L89716
.L896dd:
	cmp eax, 31
	lea rdx, [rip + aFailedErrno]
	lea rax, [rip + aList]
	lea rsi, [rip + aSwitch]
	mov ecx, 4294967274
	cmove rsi, rax
.L896fe:
	mov qword ptr [rbp - 64], rdx
	mov rdx, qword ptr [rbp - 64]
	neg ecx
	lea rdi, [rip + aHelperPcModsSS]
	xor eax, eax
	call log_printf_7eef0
.L89716:
	lea rdi, [rbx + 1132]
	lea rsi, [rbp - 48]
	mov edx, 4
	call write_menu_memory_947c0
	jmp .L89ae3
.L89730:
	lea ecx, [rax - 35]
	cmp ecx, 18
	jae .L89798
	vmovaps xmm0, xmmword ptr [rip + helper_requests_block_ab6570]
	lea ecx, [rax - 33]
	movabs rdi, 8241982246360802926
	shr ecx
	vmovaps xmmword ptr [rbp - 128], xmm0
	mov qword ptr [rbp - 112], rdi
	mov dword ptr [rbp - 104], 1600481121
	cmp eax, 51
	jb .L89842
	lea rdi, [rbp - 99]
	mov byte ptr [rbp - 100], 49
	jmp .L89846
.L89775:
	lea rax, [r14 - 63488]
	cmp rdi, rax
	jb .L894b1
	add r14, 2048
	cmp rsi, r14
	setbe sil
	jmp .L894b3
.L89798:
	cmp eax, 29
	mov r9d, 403046406
	lea edi, [rax - 27]
	lea ecx, [rax - 17]
	lea r11, [rip + aDataLeonidaCon_8]
	lea r10, [rip + aOdometer]
	shrx r12d, r9d, eax
	setb r8b
	lea r9, [rip + aOutfits]
	and r12b, r8b
	cmp edi, 2
	lea rdi, [rip + aDataLeonidaCon_9]
	cmovb r11, rdi
	cmovb r9, r10
	cmp ecx, 2
	lea r10, [rip + aDataLeonidaCon_10]
	lea rdi, [rip + aFavorites]
	cmovae r10, r11
	cmovae rdi, r9
	mov qword ptr [rbp - 72], r10
	mov qword ptr [rbp - 144], rdi
	jmp .L89869
.L89800:
	test r8d, r8d
	setne al
	test cl, al
	je .L8991a
	mov rdi, qword ptr [rbp - 1184]
	lea rsi, [rip + file_transfer_buffer_v1003]
	mov edx, r8d
	add rdi, 32
	call write_menu_memory_947c0
	test eax, eax
	jne .L880f7
	mov ecx, dword ptr [rbp - 1196]
	mov r8d, dword ptr [rbp - 48]
	mov eax, dword ptr [rbp - 44]
	jmp .L895b9
.L89842:
	lea rdi, [rbp - 100]
.L89846:
	lea r8d, [rcx + 49]
	cmp ecx, 9
	movzx ecx, r8b
	mov r8d, 48
	cmovne r8d, ecx
	mov byte ptr [rdi], r8b
	mov dword ptr [rdi + 1], 1734763310
	mov byte ptr [rdi + 5], 0
.L89869:
	and sil, r12b
	cmp sil, 1
	jne .L89a25
	test al, 1
	jne .L898b0
	mov rdi, qword ptr [rbp - 1184]
	lea rsi, [rip + request_payload_buffer_v1003]
	call read_menu_memory_908c0
	test eax, eax
	jne .L880f7
	mov edx, dword ptr [rbp - 1172]
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rip + request_payload_buffer_v1003]
	mov dword ptr [rbp - 48], edx
	call write_file_atomically_93410
	jmp .L89912
.L898b0:
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L89905
	mov edx, dword ptr [rbp - 1176]
	lea rdi, [rip + request_payload_buffer_v1003]
	mov esi, 1
	mov rcx, rax
	mov r13, rax
	call qword ptr [rip + fread_ptr]
	mov rcx, qword ptr [rip + __isthreaded_ptr]
	mov dword ptr [rbp - 48], eax
	cmp dword ptr [rcx], 0
	je .L8997b
	mov rdi, r13
	call qword ptr [rip + ferror_ptr]
	jmp .L89986
.L89905:
	call qword ptr [rip + __error_ptr]
	mov rcx, rax
	xor eax, eax
	sub eax, dword ptr [rcx]
.L89912:
	mov dword ptr [rbp - 44], eax
	jmp .L899d5
.L8991a:
	test cl, 1
	lea rax, [rip + aWrite_0]
	lea rsi, [rip + aRead_1]
	mov edx, 28
	cmove rsi, rax
	xor eax, eax
	jmp .L896bd
.L8993b:
	mov ecx, eax
.L8993d:
	mov eax, dword ptr [rbp - 1196]
	mov edx, eax
	xor edx, 31
	or edx, ecx
	je .L89716
	mov rdx, qword ptr [rbp - 64]
	cmp eax, 31
	lea rax, [rip + aList]
	lea rsi, [rip + aSwitch]
	cmove rsi, rax
	test ecx, ecx
	lea rax, [rip + aFailedErrno]
	cmovne rdx, rax
	jmp .L896fe
.L8997b:
	mov eax, 262
	bextr eax, dword ptr [r13 + 16], eax
.L89986:
	xor ecx, ecx
	test eax, eax
	mov rdi, r13
	sete cl
	lea eax, [rcx + 4*rcx - 5]
	mov dword ptr [rbp - 44], eax
	call qword ptr [rip + fclose_ptr]
	mov eax, dword ptr [rbp - 44]
	mov edx, dword ptr [rbp - 48]
	test eax, eax
	sete cl
	test edx, edx
	setne sil
	and sil, cl
	cmp sil, 1
	jne .L899d5
	mov rdi, qword ptr [rbp - 1184]
	lea rsi, [rip + request_payload_buffer_v1003]
	call write_menu_memory_947c0
	test eax, eax
	jne .L880f7
	mov eax, dword ptr [rbp - 44]
.L899d5:
	test eax, eax
	mov eax, dword ptr [rbp - 1196]
	sete cl
	lea edx, [rax - 1]
	cmp edx, 2
	setb dl
	and dl, cl
	cmp dl, 1
	jne .L89a25
	mov edi, dword ptr [rbp - 48]
	xor esi, esi
	cmp eax, 2
	sete sil
	call handle_outfits_file_request_a5040
	mov esi, eax
	mov eax, dword ptr [rbp - 1196]
	test esi, esi
	je .L89a25
	mov edx, eax
	neg esi
	lea rdi, [rip + aHelperOutfitsJ]
	xor eax, eax
	call log_printf_7eef0
	mov eax, dword ptr [rbp - 1196]
.L89a25:
	test al, 1
	lea rax, [rip + aWrite_0]
	lea rcx, [rip + aRead_1]
	lea r14, [rip + aOp]
	mov r15d, dword ptr [rbp - 44]
	mov edx, dword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 72]
	mov r13, qword ptr [rbp - 1184]
	mov esi, 47
	cmove rcx, rax
	test r12b, r12b
	lea r12, [rip + aFailedErrno]
	cmovne r14, rcx
	mov ecx, dword ptr [rbp - 1176]
	test r15d, r15d
	mov dword ptr [rbp - 156], edx
	mov dword ptr [rbp - 132], ecx
	lea rcx, [rip + aOk]
	cmove r12, rcx
	neg r15d
	call qword ptr [rip + strrchr_ptr]
	mov rsi, qword ptr [rbp - 144]
	mov r8d, dword ptr [rbp - 132]
	mov r9d, dword ptr [rbp - 156]
	inc rax
	lea rdi, [rip + aHelperSS0xLxCa]
	mov rdx, r14
	mov rcx, r13
	mov dword ptr [rsp + 8], r15d
	mov qword ptr [rsp], r12
	mov qword ptr [rsp + 16], rax
	xor eax, eax
	call log_printf_7eef0
	lea rdi, [rbx + 1132]
	lea rsi, [rbp - 48]
	mov edx, 4
	call write_menu_memory_947c0
	mov r15d, 4294967295
.L89ae3:
	test eax, eax
	jne .L880f7
	lea rdi, [rbx + 1136]
	lea rsi, [rbp - 44]
	jmp .L880cc
	int3
	int3
	int3
	int3
	int3
	.size service_menu_requests_87760, . - service_menu_requests_87760
.endif

// Unsure: reads the menu's control page and reacts to a flagged condition.
.ifndef FROM_C_handle_menu_control_page_908f0
	.section .text.handle_menu_control_page_908f0,"ax",@progbits
	.globl handle_menu_control_page_908f0
	.type handle_menu_control_page_908f0,@function
handle_menu_control_page_908f0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 312
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	movabs rbx, 627065225248
	mov qword ptr [rbp - 48], 0
	je .L9093b
	lea rdi, [rbx + 352]
	lea rsi, [rbp - 312]
	mov edx, 104
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L90959
.L9093b:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [rbx + 352]
	lea rdx, [rbp - 312]
	mov ecx, 104
	call read_game_memory_81670
.L90959:
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .L90c18
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L90983
	lea rsi, [rbp - 48]
	mov rdi, rbx
	mov edx, 8
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L9099a
.L90983:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 48]
	mov rsi, rbx
	mov ecx, 8
	call read_game_memory_81670
.L9099a:
	test eax, eax
	mov eax, 0
	jne .L90c18
	mov eax, 1
	mov ecx, dword ptr [rbp - 312]
	cmp ecx, dword ptr [rip + menu_control_header_v1003]
	jne .L90c18
	xor edi, edi
	xor esi, esi
	lea rcx, [rbp - 304]
	lea rdx, [rip + data_4460e48]
.L909d0:
	movzx r8d, byte ptr [rdx + rsi]
	xor r8b, byte ptr [rcx + rsi]
	inc rsi
	movzx r8d, r8b
	or r8d, edi
	mov edi, r8d
	cmp rsi, 32
	jne .L909d0
	test r8d, r8d
	jne .L90c18
	mov rcx, qword ptr [rbp - 48]
	cmp rcx, qword ptr [rip + long_4470ef0]
	jne .L90c18
	lea rax, [rip + data_e1bac0]
	vmovaps ymm0, ymmword ptr [rip + block_ae98e0]
	mov qword ptr [rbp - 208], 0
	mov dword ptr [rbp - 104], 0
	movzx edi, word ptr [rax + 60]
	vmovups ymmword ptr [rbp - 200], ymm0
	test edi, edi
	je .L90b7e
	lea r10, [rip + data_10ea3c8]
	mov rcx, qword ptr [rax + 40]
	sub r10, qword ptr [rip + pointer_a72bc0]
	mov r9d, edi
	xor r13d, r13d
	neg r9d
	lea r8, [rcx + rax + 32]
.L90a5b:
	mov r13d, r13d
	mov rax, r13
	inc r13
	shl rax, 6
	add rax, r8
	jmp .L90a84
	nop dword ptr [rax]
.L90a70:
	inc r13
	add rax, 64
	lea ecx, [r9 + r13]
	cmp ecx, 1
	je .L90b7e
.L90a84:
	mov ecx, dword ptr [rax - 24]
	and ecx, 3
	cmp ecx, 2
	jne .L90a70
	cmp dword ptr [rax - 28], 8
	mov r14, qword ptr [rax]
	sete cl
	test r14, r14
	sete dl
	or dl, cl
	mov rcx, r10
	sub rcx, qword ptr [rax - 8]
	setb sil
	or sil, dl
	cmp r14, rcx
	seta cl
	or cl, sil
	test cl, 1
	jne .L90a70
	mov rax, qword ptr [rax - 16]
	mov r15, r14
	xor r12d, r12d
	mov qword ptr [rbp - 64], r10
	mov qword ptr [rbp - 72], r9
	mov qword ptr [rbp - 80], r8
	mov dword ptr [rbp - 52], edi
	mov qword ptr [rbp - 88], rax
.L90ada:
	mov rax, qword ptr [rbp - 88]
	cmp r15, 16384
	mov ecx, 16384
	cmovb rcx, r15
	mov qword ptr [rbp - 96], rcx
	lea rsi, [rax + r12]
	add rsi, qword ptr [rbp - 48]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L90b1b
	mov rdi, rsi
	mov edx, ecx
	lea rsi, [rip + control_page_copy_buffer_v1003]
	xor ecx, ecx
	vzeroupper
	call copy_game_memory_direct_944a0
	jmp .L90b30
.L90b1b:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + control_page_copy_buffer_v1003]
	vzeroupper
	call read_game_memory_81670
.L90b30:
	test eax, eax
	jne .L90c16
	mov rdx, qword ptr [rbp - 96]
	lea rdi, [rbp - 208]
	lea rsi, [rip + control_page_copy_buffer_v1003]
	call update_sha256_836a0
	add r12, 16384
	add r15, -16384
	cmp r12, r14
	jb .L90ada
	mov edi, dword ptr [rbp - 52]
	mov r8, qword ptr [rbp - 80]
	mov r9, qword ptr [rbp - 72]
	mov r10, qword ptr [rbp - 64]
	cmp r13d, edi
	jb .L90a5b
.L90b7e:
	lea r14, [rbp - 352]
	lea rdi, [rbp - 208]
	mov rsi, r14
	vzeroupper
	call finish_sha256_839d0
	xor edx, edx
	xor ecx, ecx
	lea rax, [rip + data_4460e20]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L90bb0:
	movzx esi, byte ptr [r14 + rcx]
	xor sil, byte ptr [rax + rcx]
	inc rcx
	movzx esi, sil
	or esi, edx
	mov edx, esi
	cmp rcx, 32
	jne .L90bb0
	test esi, esi
	je .L90c16
	add rbx, 356
	lea rsi, [rbp - 56]
	mov edx, 4
	mov dword ptr [rbp - 56], 0
	mov rdi, rbx
	call write_menu_memory_947c0
	test eax, eax
	lea rax, [rip + byte_a816a4]
	lea rsi, [rip + helper_requests_text_a779e7]
	lea rdi, [rip + aHelperE31C2S]
	cmove rsi, rax
	xor eax, eax
	call log_printf_7eef0
	mov eax, 1
	jmp .L90c18
.L90c16:
	xor eax, eax
.L90c18:
	add rsp, 312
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
	.size handle_menu_control_page_908f0, . - handle_menu_control_page_908f0
.endif

// Unsure: polls a 64 byte mailbox at a short interval and answers it.
.ifndef FROM_C_service_fast_mailbox_90c30
	.section .text.service_fast_mailbox_90c30,"ax",@progbits
	.globl service_fast_mailbox_90c30
	.type service_fast_mailbox_90c30,@function
service_fast_mailbox_90c30:
	cmp rdi, qword ptr [rip + fast_mailbox_last_time_v1003]
	jb .L90ef7
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 760
	cmp dword ptr [rip + plugin_output_pending_v1003], 0
	mov r12, qword ptr [rip + plugin_output_header_v1003]
	mov eax, 200
	mov ecx, 40
	mov r14, qword ptr [rip + menu_mailbox_address_v1003]
	mov rbx, rdi
	lea r15, [r14 + 1984]
	cmove rcx, rax
	cmp rdi, r12
	mov eax, 4
	cmovae rax, rcx
	add rax, rdi
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov qword ptr [rip + fast_mailbox_last_time_v1003], rax
	je .L90cb9
	lea rsi, [rbp - 112]
	mov rdi, r15
	mov edx, 64
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	je .L90cd8
	jmp .L90ee6
.L90cb9:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 112]
	mov rsi, r15
	mov ecx, 64
	call read_game_memory_81670
	test eax, eax
	jne .L90ee6
.L90cd8:
	cmp dword ptr [rbp - 112], 1161909580
	jne .L90ee6
	mov rax, qword ptr [rip + menu_mailbox_address_v1003]
	add rax, 12
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L90d16
	lea rsi, [rbp - 44]
	mov rdi, rax
	mov edx, 4
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .L90ee6
	jmp .L90d35
.L90d16:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 44]
	mov rsi, rax
	mov ecx, 4
	call read_game_memory_81670
	test eax, eax
	jne .L90ee6
.L90d35:
	cmp dword ptr [rip + has_fast_mailbox_v1003], 0
	mov eax, dword ptr [rbp - 44]
	je .L90d9b
	cmp eax, dword ptr [rip + helper_requests_int_4470f00]
	je .L90d9b
	.byte 0x67,0xe8,0xe1,0x1b,0x05,0x00
	mov eax, dword ptr [rbp - 44]
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rip + plugin_output_pending_v1003], 0
	mov ecx, dword ptr [rbp - 108]
	vmovups xmmword ptr [rip + plugin_output_header_v1003], xmm0
	cmp ecx, dword ptr [rbp - 104]
	je .L90d9b
	cmp dword ptr [rbp - 52], eax
	je .L90d9b
	lea rsi, [rbp - 108]
	lea rdi, [r14 + 1992]
	mov edx, 4
	call write_menu_memory_947c0
	test eax, eax
	jne .L90ee6
	mov eax, dword ptr [rbp - 108]
	mov dword ptr [rbp - 104], eax
	mov eax, dword ptr [rbp - 44]
.L90d9b:
	mov r13d, dword ptr [rbp - 108]
	mov dword ptr [rip + has_fast_mailbox_v1003], 1
	mov dword ptr [rip + helper_requests_int_4470f00], eax
	cmp r13d, dword ptr [rbp - 104]
	je .L90ee6
	lea rax, [rbx + 16]
	lea rcx, [rbx + 2]
	cmp rbx, r12
	cmovb rax, rcx
	mov qword ptr [rip + fast_mailbox_last_time_v1003], rax
	cmp dword ptr [rip + helper_requests_data_4470f20], 0
	je .L90ed1
.L90ddc:
	cmp dword ptr [rip + helper_requests_data_4470f24], 0
	jne .L90e00
	lea rdi, [rip + plugin_output_buffer_v1003]
	.byte 0x67,0xe8,0xfe,0x1a,0x05,0x00
	mov dword ptr [rip + helper_requests_data_4470f24], eax
	test eax, eax
	je .L90ee6
.L90e00:
	mov eax, dword ptr [rbp - 108]
	cmp eax, dword ptr [rip + helper_requests_int_4470f04]
	jne .L90ec4
	mov rdi, qword ptr [rbp - 96]
	cmp rdi, qword ptr [rip + helper_requests_long_4470f08]
	jne .L90ec4
	mov esi, 41012
	call is_in_menu_arena_a1720
	cmp eax, 1
	jne .L90ee6
	mov rdi, qword ptr [rbp - 96]
	lea rsi, [rip + plugin_output_buffer_v1003]
	mov edx, 41012
	call write_menu_memory_947c0
	test eax, eax
	jne .L90ee6
	add r14, 1992
	lea rsi, [rbp - 108]
	mov edx, 4
	mov rdi, r14
	call write_menu_memory_947c0
	test eax, eax
	jne .L90ee6
	mov qword ptr [rip + helper_requests_data_4470f20], 0
	mov esi, 150
	mov edi, 40
	lea rcx, [rbx + 250]
	cmp byte ptr [rip + helper_requests_byte_4471034], 0
	setne al
	cmp dword ptr [rip + plugin_output_pending_v1003], 0
	setne dl
	cmove rdi, rsi
	xor esi, esi
	test al, dl
	mov eax, 4
	cmove rax, rdi
	cmovne rsi, rcx
	add rax, rbx
	mov qword ptr [rip + plugin_output_header_v1003], rsi
	mov qword ptr [rip + fast_mailbox_last_time_v1003], rax
	jmp .L90ee6
.L90ec4:
	mov qword ptr [rip + helper_requests_data_4470f20], 0
	jmp .L90ee6
.L90ed1:
	lea rsi, [rbp - 112]
	mov rdi, r15
	mov edx, 64
	call read_menu_memory_908c0
	test eax, eax
	je .L90ef8
.L90ee6:
	add rsp, 760
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L90ef7:
	ret
.L90ef8:
	mov eax, dword ptr [rbp - 108]
	cmp eax, r13d
	jne .L90ee6
	cmp eax, dword ptr [rbp - 104]
	je .L90ee6
	mov rdi, qword ptr [rbp - 96]
	mov esi, 41012
	call is_in_menu_arena_a1720
	cmp eax, 1
	jne .L90ee6
	mov rdi, qword ptr [rbp - 96]
	lea rsi, [rbp - 792]
	mov edx, 680
	call read_menu_memory_908c0
	test eax, eax
	jne .L90ee6
	mov rax, qword ptr [rbp - 96]
	lea rdx, [rip + log_line_7ede0]
	lea rdi, [rbp - 112]
	lea rsi, [rbp - 792]
	mov dword ptr [rip + helper_requests_int_4470f04], r13d
	mov qword ptr [rip + helper_requests_long_4470f08], rax
	mov dword ptr [rip + helper_requests_data_4470f20], 1
	.byte 0x67,0xe8,0x7b,0xf4,0x04,0x00
	test eax, eax
	je .L90ddc
	lea rdi, [rip + plugin_output_buffer_v1003]
	mov edx, 41012
	xor esi, esi
	mov r15d, eax
	call qword ptr [rip + memset_ptr]
	mov dword ptr [rip + helper_requests_int_4471214], r15d
	mov dword ptr [rip + helper_requests_data_4470f24], 1
	jmp .L90ddc
	int3
	int3
	int3
	int3
	int3
	int3
	.size service_fast_mailbox_90c30, . - service_fast_mailbox_90c30
.endif

// Writes requested pages of built in data files into the game.
.ifndef FROM_C_serve_data_file_pages_914a0
	.section .text.serve_data_file_pages_914a0,"ax",@progbits
	.globl serve_data_file_pages_914a0
	.type serve_data_file_pages_914a0,@function
serve_data_file_pages_914a0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	mov rbx, qword ptr [rip + menu_mailbox_address_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea r14, [rbx + 1184]
	je .L914e3
	lea rsi, [rbp - 192]
	mov rdi, r14
	mov edx, 128
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L914fd
.L914e3:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 192]
	mov rsi, r14
	mov ecx, 128
	call read_game_memory_81670
.L914fd:
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .L91892
	cmp dword ptr [rbp - 192], 827606088
	jne .L91892
	mov r15d, dword ptr [rbp - 188]
	cmp r15d, dword ptr [rbp - 184]
	mov edx, r15d
	sete cl
	or dl, cl
	test dl, 1
	jne .L91892
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov dword ptr [rbp - 60], r15d
	je .L9155d
	lea rsi, [rbp - 192]
	mov rdi, r14
	mov edx, 128
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L91577
.L9155d:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 192]
	mov rsi, r14
	mov ecx, 128
	call read_game_memory_81670
.L91577:
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L91892
	xor eax, eax
	cmp dword ptr [rbp - 188], r15d
	jne .L91892
	cmp dword ptr [rbp - 180], 6
	mov edx, dword ptr [rbp - 168]
	mov r8d, 4294967274
	setb al
	cmp edx, 17
	setb sil
	xor ecx, ecx
	and sil, al
	cmovne r8d, ecx
	test edx, edx
	mov byte ptr [rbp - 41], sil
	setne dil
	mov dword ptr [rbp - 48], r8d
	and dil, sil
	cmp dil, 1
	jne .L917a9
	movzx r12d, word ptr [rbp - 96]
	mov esi, dword ptr [rbp - 180]
	shl r12d, 9
	add r12, qword ptr [rbp - 176]
	jae .L915fa
.L915ee:
	mov dword ptr [rbp - 48], 4294967274
	jmp .L917b7
.L915fa:
	lea rax, [rsi + 2*rsi]
	lea rcx, [rip + pointer_a378f0]
	xor edi, edi
	lea r14, [rip + data_file_page_header_v1003]
	mov r13, qword ptr [rcx + 8*rax + 16]
	sub r13, qword ptr [rcx + 8*rax + 8]
	mov eax, dword ptr [rbp - 160]
.L9161e:
	mov r15d, eax
	mov qword ptr [rbp - 56], rdi
	mov esi, 512
	mov rdi, r12
	shl r15, 9
	call is_in_menu_arena_a1720
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	js .L91892
	mov esi, dword ptr [rbp - 180]
	je .L918a4
	sub r13, r15
	jbe .L918a4
	cmp r13, 512
	mov eax, 512
	lea rcx, [rip + pointer_a378f0]
	vxorps xmm0, xmm0, xmm0
	mov rdi, r14
	cmovae r13, rax
	lea rax, [rsi + 2*rsi]
	vmovups ymmword ptr [rip + helper_requests_block_5234620], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_5234600], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_52345e0], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_52345c0], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_52345a0], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_5234580], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_5234560], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_5234540], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_5234520], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_5234500], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_52344e0], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_52344c0], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_52344a0], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_5234480], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_5234460], ymm0
	vmovups ymmword ptr [rip + data_file_page_header_v1003], ymm0
	add r15, qword ptr [rcx + 8*rax + 8]
	mov rdx, r13
	mov rsi, r15
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L91730
	mov rdi, r12
	mov rsi, r14
	mov edx, 512
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L91746
.L91730:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r12
	mov rdx, r14
	mov ecx, 512
	call write_game_memory_83b50
.L91746:
	mov rdi, qword ptr [rbp - 56]
	test eax, eax
	mov eax, 4294967295
	jne .L91892
	mov edx, dword ptr [rbp - 168]
	lea eax, [rdi + 1]
	cmp eax, edx
	jae .L917a9
	mov esi, dword ptr [rbp - 180]
	movzx r12d, word ptr [rbp + 2*rdi - 94]
	lea rcx, [rip + pointer_a378f0]
	lea rax, [rsi + 2*rsi]
	shl r12d, 9
	mov r13, qword ptr [rcx + 8*rax + 16]
	sub r13, qword ptr [rcx + 8*rax + 8]
	add r12, qword ptr [rbp - 176]
	mov eax, dword ptr [rbp + 4*rdi - 156]
	lea rcx, [rdi + 1]
	mov rdi, rcx
	jae .L9161e
	jmp .L915ee
.L917a9:
	cmp byte ptr [rbp - 41], 0
	jne .L917e0
	mov esi, dword ptr [rbp - 180]
	xor ecx, ecx
.L917b7:
	mov eax, ecx
	lea rdi, [rip + aHelperDataFile]
	mov r8d, dword ptr [rbp + 4*rax - 160]
	movzx r9d, word ptr [rbp + 2*rax - 96]
	mov rax, qword ptr [rbp - 176]
	mov qword ptr [rsp], rax
	xor eax, eax
	call log_printf_7eef0
.L917e0:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rax, [rbx + 1212]
	je .L91808
	lea rsi, [rbp - 48]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .L9181f
.L91808:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 48]
	mov rsi, rax
	mov ecx, 4
	call write_game_memory_83b50
.L9181f:
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L91892
	add rbx, 1192
	lea rsi, [rbp - 60]
	mov edx, 4
	mov rdi, rbx
	call write_menu_memory_947c0
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L91892
	lea rsi, [rbp - 208]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 208], 1000
	mulx rcx, rcx, qword ptr [rbp - 200]
	shr rcx, 18
	lea rax, [rax + rcx + 3000]
	mov qword ptr [rip + next_service_at_v1003], rax
	xor eax, eax
.L91892:
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L918a4:
	mov edx, dword ptr [rbp - 168]
	mov rcx, qword ptr [rbp - 56]
	jmp .L915ee
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size serve_data_file_pages_914a0, . - serve_data_file_pages_914a0
.endif

// Checks that a range lies inside a tagged arena block of the menu.
.ifndef FROM_C_is_in_menu_arena_a1720
	.section .text.is_in_menu_arena_a1720,"ax",@progbits
	.globl is_in_menu_arena_a1720
	.type is_in_menu_arena_a1720,@function
is_in_menu_arena_a1720:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	vxorps xmm0, xmm0, xmm0
	mov rbx, rsi
	mov r14, rdi
	movabs r15, 627065225248
	mov qword ptr [rbp - 32], 0
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovaps xmmword ptr [rbp - 48], xmm0
	je .La1771
	lea rsi, [rbp - 64]
	mov rdi, r15
	mov edx, 16
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .La1788
.La1771:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 64]
	mov rsi, r15
	mov ecx, 16
	call read_game_memory_81670
.La1788:
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .La1908
	xor eax, eax
	add rbx, r14
	jb .La1908
	mov rcx, qword ptr [rbp - 64]
	cmp r14, rcx
	jb .La17bd
	add rcx, qword ptr [rbp - 56]
	mov eax, 1
	cmp rbx, rcx
	jbe .La1908
.La17bd:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .La17e3
	lea rdi, [r15 + 1800]
	lea rsi, [rbp - 88]
	mov edx, 24
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	je .La1802
	jmp .La1836
.La17e3:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [r15 + 1800]
	lea rdx, [rbp - 88]
	mov ecx, 24
	call read_game_memory_81670
	test eax, eax
	jne .La1836
.La1802:
	movabs rax, 3553416295682883920
	cmp qword ptr [rbp - 88], rax
	jne .La1836
	mov rcx, qword ptr [rbp - 80]
	cmp rcx, 65536
	jb .La1836
	cmp r14, rcx
	jb .La1836
	add rcx, qword ptr [rbp - 72]
	mov eax, 1
	cmp rbx, rcx
	jbe .La1908
.La1836:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .La185b
	add r15, 1760
	lea rsi, [rbp - 32]
	mov edx, 8
	xor ecx, ecx
	mov rdi, r15
	call copy_game_memory_direct_944a0
	jmp .La1879
.La185b:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	add r15, 1760
	lea rdx, [rbp - 32]
	mov ecx, 8
	mov rsi, r15
	call read_game_memory_81670
.La1879:
	mov rcx, qword ptr [rbp - 32]
	test eax, eax
	sete al
	test rcx, rcx
	setne dl
	and dl, al
	xor eax, eax
	cmp dl, 1
	jne .La1908
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .La18af
	mov rdi, rcx
	lea rsi, [rbp - 48]
	mov edx, 16
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .La18c6
.La18af:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, rcx
	lea rdx, [rbp - 48]
	mov ecx, 16
	call read_game_memory_81670
.La18c6:
	test eax, eax
	mov eax, 0
	jne .La1908
	movabs rcx, 13864078502085964
	cmp qword ptr [rbp - 48], rcx
	jne .La1908
	mov rdx, qword ptr [rbp - 32]
	mov rcx, qword ptr [rbp - 40]
	add rcx, rdx
	cmp rcx, rdx
	setbe sil
	add rdx, 64
	cmp r14, rdx
	setb dl
	or dl, sil
	jne .La1908
	xor eax, eax
	cmp rbx, rcx
	setbe al
.La1908:
	add rsp, 72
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
	.size is_in_menu_arena_a1720, . - is_in_menu_arena_a1720
.endif

// Checks that a range lies inside the area described by a tagged header.
.ifndef FROM_C_is_in_menu_package_area_a1920
	.section .text.is_in_menu_package_area_a1920,"ax",@progbits
	.globl is_in_menu_package_area_a1920
	.type is_in_menu_package_area_a1920,@function
is_in_menu_package_area_a1920:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov r14d, esi
	mov rbx, rdi
	movabs rax, 627065227024
	je .La1959
	lea rsi, [rbp - 40]
	mov rdi, rax
	mov edx, 24
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .La1970
.La1959:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 40]
	mov rsi, rax
	mov ecx, 24
	call read_game_memory_81670
.La1970:
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .La19b6
	movabs rcx, 13887155328599372
	cmp qword ptr [rbp - 40], rcx
	jne .La19b6
	cmp dword ptr [rbp - 20], 0
	jne .La19b6
	mov rcx, qword ptr [rbp - 32]
	cmp rcx, 65536
	jb .La19b6
	cmp rbx, rcx
	jb .La19b6
	mov edx, r14d
	add rbx, rdx
	jb .La19b6
	mov eax, dword ptr [rbp - 24]
	add rcx, rax
	xor eax, eax
	cmp rbx, rcx
	setbe al
.La19b6:
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	.size is_in_menu_package_area_a1920, . - is_in_menu_package_area_a1920
.endif

// Thread that finds the game and the menu's mailbox and carries out its commands.
.ifndef FROM_C_game_mailbox_thread
	.section .text.game_mailbox_thread,"ax",@progbits
	.globl game_mailbox_thread
	.type game_mailbox_thread,@function
game_mailbox_thread:
	mov eax, dword ptr [rip + is_media_helper_stopping]
	test eax, eax
	je .Lf0b0f
	xor ecx, ecx
	xchg qword ptr [rip + game_audio_ring_address], rcx
	xor eax, eax
	xchg qword ptr [rip + game_audio_data_address], rax
	xor eax, eax
	ret
.Lf0b0f:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 696
	movabs rbx, 627065225216
	xor r13d, r13d
	xor r12d, r12d
	mov dword ptr [rbp - 68], 4294967295
	mov qword ptr [rbp - 160], 0
	mov qword ptr [rbp - 192], 0
	mov qword ptr [rbp - 168], 0
	mov qword ptr [rbp - 144], 0
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 152], 0
	mov dword ptr [rbp - 72], 4294967295
	mov dword ptr [rbp - 92], 0
	mov dword ptr [rbp - 64], 0
	mov dword ptr [rbp - 52], 0
	mov qword ptr [rbp - 120], 0
	mov dword ptr [rbp - 48], 4294967295
	mov qword ptr [rbp - 128], 0
	mov dword ptr [rbp - 100], 4294967295
	mov dword ptr [rbp - 96], 4294967295
	jmp .Lf0bf0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lf0bc0:
	xchg dword ptr [rip + int_53e2200], r14d
	mov r13, qword ptr [rbp - 136]
	test r13, r13
	je .Lf0c80
.Lf0bd7:
	mov edi, 100000
	call qword ptr [rip + usleep_ptr]
	mov eax, dword ptr [rip + is_media_helper_stopping]
	test eax, eax
	jne .Lf154e
.Lf0bf0:
	mov edi, 4
	lea rsi, [rbp - 720]
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 720], 1000
	mulx r15, r15, qword ptr [rbp - 712]
	mov qword ptr [rbp - 176], 0
	mov qword ptr [rbp - 200], 0
	shr r15, 18
	add r15, rax
	mov rax, r15
	sub rax, qword ptr [rbp - 168]
	cmp rax, 1000
	jb .Lf0cbd
	mov r14d, dword ptr [rip + media_helper_game_pid]
	mov eax, dword ptr [rip + mailbox_last_sequence]
	mov qword ptr [rbp - 168], r15
	cmp r14d, eax
	je .Lf0cbd
	test r14d, r14d
	jle .Lf0c8e
	lea rdi, [rip + aGameEbootBinPi]
	mov esi, r14d
	xor eax, eax
	call write_airplay_logf
	jmp .Lf0c9a
.Lf0c80:
	xor eax, eax
	xchg qword ptr [rip + music_control_address], rax
	jmp .Lf0bd7
.Lf0c8e:
	lea rdi, [rip + aGameNotRunning]
	call write_airplay_log
.Lf0c9a:
	xor eax, eax
	xchg qword ptr [rip + game_audio_ring_address], rax
	xor r13d, r13d
	xor eax, eax
	xchg qword ptr [rip + game_audio_data_address], rax
	xchg dword ptr [rip + mailbox_last_sequence], r14d
	mov qword ptr [rbp - 168], r15
.Lf0cbd:
	mov eax, dword ptr [rip + mailbox_last_sequence]
	test eax, eax
	jle .Lf0d40
	mov rdi, rbx
	lea rsi, [rbp - 200]
	mov edx, 8
	xor ecx, ecx
	call qword ptr [rip + game_memory_read_function]
	test eax, eax
	jne .Lf0d40
	movabs rax, 3624357859683418690
	cmp qword ptr [rbp - 200], rax
	jne .Lf0d40
	lea rdi, [rbx + 2048]
	lea rsi, [rbp - 176]
	mov edx, 8
	xor ecx, ecx
	call qword ptr [rip + game_memory_read_function]
	test eax, eax
	jne .Lf0d40
	mov rsi, qword ptr [rbp - 176]
	test rsi, rsi
	je .Lf0d40
	mov rax, rsi
	movabs rcx, -1099511611393
	and rax, rcx
	jne .Lf0d40
	cmp rsi, r13
	jne .Lf0f96
	mov r14, r13
	jmp .Lf0d66
.Lf0d40:
	test r13, r13
	je .Lf0d63
	lea rdi, [rip + aMailboxLostMen]
	call write_airplay_log
	xor eax, eax
	xchg qword ptr [rip + game_audio_ring_address], rax
	xor eax, eax
	xchg qword ptr [rip + game_audio_data_address], rax
.Lf0d63:
	xor r14d, r14d
.Lf0d66:
	lea rdi, [rip + aDataLeonidaAir_0]
	xor esi, esi
	call qword ptr [rip + access_ptr]
	xor r13d, r13d
	test eax, eax
	sete r13b
	cmp dword ptr [rbp - 96], r13d
	je .Lf0daa
	test eax, eax
	lea rsi, [rip + aOff_0]
	lea rax, [rip + aOnDataLeonidaA]
	lea rdi, [rip + aForceS]
	cmove rsi, rax
	xor eax, eax
	call write_airplay_logf
	mov dword ptr [rbp - 96], r13d
.Lf0daa:
	mov qword ptr [rbp - 136], r14
	test r14, r14
	je .Lf0e20
	lea rdi, [r14 + 20032]
	lea rsi, [rbp - 656]
	mov edx, 64
	xor ecx, ecx
	xor r14d, r14d
	call qword ptr [rip + game_memory_read_function]
	test eax, eax
	jne .Lf0e23
	mov eax, dword ptr [rbp - 656]
	cmp eax, dword ptr [rbp - 44]
	mov edx, dword ptr [rbp - 600]
	mov rsi, qword ptr [rbp - 160]
	mov ecx, dword ptr [rbp - 604]
	mov dword ptr [rbp - 60], eax
	mov rax, rdx
	cmovne rsi, r15
	shl rax, 32
	or rax, rcx
	je .Lf0e59
	test cl, 7
	mov ecx, 0
	cmovne rax, rcx
	cmp edx, 256
	cmovae rax, rcx
	jmp .Lf0e5b
	nop
.Lf0e20:
	xor r14d, r14d
.Lf0e23:
	cmp r14d, dword ptr [rbp - 100]
	je .Lf0bc0
.Lf0e2d:
	test r14d, r14d
	lea rsi, [rip + aTuned]
	lea rax, [rip + aNotTuned]
	lea rdi, [rip + aMenuStationS]
	cmove rsi, rax
	xor eax, eax
	call write_airplay_logf
	mov dword ptr [rbp - 100], r14d
	jmp .Lf0bc0
.Lf0e59:
	xor eax, eax
.Lf0e5b:
	xchg qword ptr [rip + music_control_address], rax
	mov rax, r15
	mov qword ptr [rbp - 160], rsi
	cmp dword ptr [rbp - 652], 0
	mov r14, qword ptr [rbp - 632]
	mov ebx, dword ptr [rbp - 620]
	setne byte ptr [rbp - 54]
	sub rax, rsi
	cmp rax, 1000
	mov eax, dword ptr [rbp - 636]
	setb byte ptr [rbp - 53]
	cmp r14, qword ptr [rbp - 144]
	sete cl
	cmp eax, dword ptr [rbp - 52]
	sete dl
	and dl, cl
	cmp ebx, dword ptr [rbp - 68]
	sete cl
	test dl, cl
	jne .Lf1056
	lea ecx, [rax - 4096]
	mov dword ptr [rbp - 52], eax
	cmp ecx, 1044480
	ja .Lf0f41
	blsr ecx, eax
	sete cl
	test r14, r14
	setne dl
	test dl, cl
	je .Lf0f41
	mov r9d, dword ptr [rbp - 624]
	mov r8d, dword ptr [rbp - 616]
	mov eax, eax
	lea rcx, [rip + aOn_0]
	lea rdx, [rip + aOff_0]
	add rax, r14
	test ebx, ebx
	cmove rcx, rdx
	movabs rdx, 1099511627776
	cmp rax, rdx
	jae .Lf0f6c
	mov edx, dword ptr [rbp - 52]
	lea rax, [rip + byte_a816a4]
	lea rdi, [rip + aRing0xLxSizeUS]
	mov rsi, r14
	mov qword ptr [rsp], rax
	xor eax, eax
	call write_airplay_logf
	mov eax, dword ptr [rbp - 636]
	mov rcx, qword ptr [rbp - 632]
	jmp .Lf1036
.Lf0f41:
	test r14, r14
	je .Lf1031
	mov r9d, dword ptr [rbp - 624]
	mov r8d, dword ptr [rbp - 616]
	test ebx, ebx
	lea rcx, [rip + aOn_0]
	lea rax, [rip + aOff_0]
	cmove rcx, rax
.Lf0f6c:
	mov edx, dword ptr [rbp - 52]
	lea rax, [rip + aRefusedNotAPow]
	lea rdi, [rip + aRing0xLxSizeUS]
	mov rsi, r14
	mov qword ptr [rsp], rax
	xor eax, eax
	call write_airplay_logf
	mov eax, dword ptr [rbp - 636]
	jmp .Lf1034
.Lf0f96:
	lea rdx, [rsi + 19968]
	lea rdi, [rip + aMailboxExt0xLx]
	xor eax, eax
	mov qword ptr [rbp - 120], 0
	call write_airplay_logf
	mov r14, qword ptr [rbp - 176]
	lea rsi, [rbp - 76]
	mov edx, 4
	xor ecx, ecx
	lea rdi, [r14 + 20044]
	call qword ptr [rip + game_memory_read_function]
	test eax, eax
	jne .Lf0fdc
	mov eax, dword ptr [rbp - 76]
	mov dword ptr [rbp - 64], eax
.Lf0fdc:
	xor ecx, ecx
	xchg qword ptr [rip + game_audio_data_address], rcx
	lea rax, [r14 + 19968]
	xor r12d, r12d
	xchg qword ptr [rip + game_audio_ring_address], rax
	mov dword ptr [rbp - 48], 4294967295
	mov qword ptr [rbp - 128], 0
	mov dword ptr [rbp - 68], 4294967295
	mov dword ptr [rbp - 52], 0
	mov dword ptr [rbp - 72], 4294967295
	mov qword ptr [rbp - 144], 0
	mov qword ptr [rbp - 160], r15
	jmp .Lf0d66
.Lf1031:
	mov eax, dword ptr [rbp - 52]
.Lf1034:
	xor ecx, ecx
.Lf1036:
	xor edx, edx
	xchg qword ptr [rip + game_audio_data_address], rdx
	xchg dword ptr [rip + game_audio_ring_size], eax
	xchg qword ptr [rip + game_audio_data_address], rcx
	mov dword ptr [rbp - 68], ebx
	mov qword ptr [rbp - 144], r14
.Lf1056:
	mov ebx, dword ptr [rbp - 644]
	cmp ebx, dword ptr [rbp - 64]
	je .Lf10b4
	mov esi, dword ptr [rbp - 640]
	lea rdx, [rip + text_a796d4]
	lea eax, [rsi - 1]
	cmp eax, 4
	ja .Lf1089
	mov eax, esi
	xchg dword ptr [rip + pending_media_command], eax
	lea rax, [rip + data_a3a680]
	mov rdx, qword ptr [rax + 8*rsi]
.Lf1089:
	mov eax, dword ptr [rip + is_airplay_streaming]
	lea rcx, [rip + byte_a816a4]
	lea rdi, [rip + aCommandUSFromT]
	test eax, eax
	lea rax, [rip + aNotConnectedLa]
	cmove rcx, rax
	xor eax, eax
	call write_airplay_logf
	mov dword ptr [rbp - 64], ebx
.Lf10b4:
	mov esi, dword ptr [rbp - 608]
	mov eax, dword ptr [rbp - 612]
	movabs rdx, 1099511627776
	mov r14d, 0
	shl rsi, 32
	or rsi, rax
	xor r12, rsi
	test rsi, rsi
	lea rdi, [rsi + 65536]
	mov qword ptr [rbp - 112], rsi
	setne cl
	and eax, 3
	or rax, r12
	sete al
	and al, cl
	cmp rdi, rdx
	lea rdi, [rip + media_audio_lock]
	setb r12b
	and r12b, al
	cmovne r14, rsi
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov eax, dword ptr [rip + cover_art_serial]
	mov ebx, dword ptr [rip + cover_art_size]
	mov dword ptr [rbp - 44], eax
	mov eax, dword ptr [rip + is_airplay_track_active]
	mov dword ptr [rbp - 180], eax
	test eax, eax
	je .Lf1202
	mov rax, qword ptr [rip + airplay_last_audio_at]
	mov rcx, r15
	sub rcx, rax
	xor eax, eax
	cmp rcx, 2500
	setb al
	mov qword ptr [rbp - 88], rax
	mov eax, 0
	cmovae ebx, eax
	cmp ebx, dword ptr [rip + mailbox_last_request]
	je .Lf116e
.Lf1161:
	mov dword ptr [rip + mailbox_last_request], ebx
	mov dword ptr [rbp - 48], 4294967295
.Lf116e:
	mov eax, dword ptr [rbp - 44]
	cmp eax, dword ptr [rbp - 48]
	jne .Lf1182
	cmp r14, qword ptr [rbp - 128]
	je .Lf11a3
	test ebx, ebx
	jne .Lf118a
	jmp .Lf11a3
.Lf1182:
	test ebx, ebx
	je .Lf122a
.Lf118a:
	mov edx, 65536
	lea rdi, [rip + helper_requests_data_53d2200]
	lea rsi, [rip + data_53c01c0]
	call qword ptr [rip + memcpy_ptr]
.Lf11a3:
	lea rdi, [rip + media_audio_lock]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov eax, dword ptr [rbp - 44]
	cmp eax, dword ptr [rbp - 48]
	jne .Lf11c2
	cmp r14, qword ptr [rbp - 128]
	je .Lf1259
.Lf11c2:
	test ebx, ebx
	sete al
	xor r12b, 1
	or r12b, al
	jne .Lf121b
	mov rdi, r14
	lea rsi, [rip + helper_requests_data_53d2200]
	mov edx, 65536
	mov ecx, 1
	call qword ptr [rip + game_memory_read_function]
	test eax, eax
	jne .Lf121f
	mov eax, dword ptr [rbp - 44]
	lea rsi, [rip + aCoverOut]
	cmp eax, 1
	mov edx, eax
	adc edx, 0
	jmp .Lf1240
.Lf1202:
	mov qword ptr [rbp - 88], 0
	cmp ebx, dword ptr [rip + mailbox_last_request]
	jne .Lf1161
	jmp .Lf116e
.Lf121b:
	test ebx, ebx
	je .Lf1237
.Lf121f:
	xor edx, edx
	lea rsi, [rip + aCoverWaitsNoMe]
	jmp .Lf1240
.Lf122a:
	lea rdi, [rip + media_audio_lock]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
.Lf1237:
	xor edx, edx
	lea rsi, [rip + aNoneIcon]
.Lf1240:
	lea rdi, [rip + aArtSGenUBuffer]
	mov rcx, r14
	xor eax, eax
	mov qword ptr [rbp - 120], rdx
	call write_airplay_logf
	mov qword ptr [rbp - 128], r14
.Lf1259:
	mov eax, dword ptr [rbp - 620]
	mov r14d, dword ptr [rbp - 624]
	lea rdi, [rip + media_audio_lock]
	mov dword ptr [rbp - 48], eax
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov eax, dword ptr [rbp - 72]
	cmp dword ptr [rip + media_track_change_count], eax
	je .Lf12e3
	mov rbx, qword ptr [rbp - 152]
	mov r12, qword ptr [rbp - 136]
	lea rsi, [rbp - 76]
	mov edx, 4
	mov ecx, 1
	lea eax, [rbx + 1]
	lea rdi, [r12 + 19996]
	mov dword ptr [rbp - 76], eax
	call qword ptr [rip + game_memory_read_function]
	lea rdi, [r12 + 20096]
	lea rsi, [rip + media_track_title]
	mov edx, 384
	mov ecx, 1
	call qword ptr [rip + game_memory_read_function]
	mov eax, dword ptr [rip + media_track_change_count]
	add ebx, 2
	mov qword ptr [rbp - 152], rbx
	mov dword ptr [rbp - 72], eax
.Lf12e3:
	vxorps xmm0, xmm0, xmm0
	mov rsi, qword ptr [rbp - 88]
	movabs rbx, 627065225216
	mov eax, 1
	vmovups ymmword ptr [rbp - 688], ymm0
	vmovups ymmword ptr [rbp - 720], ymm0
	mov ecx, dword ptr [rip + is_airplay_streaming]
	test ecx, ecx
	jne .Lf1321
	mov ecx, dword ptr [rip + has_music_skip_request]
	xor eax, eax
	test ecx, ecx
	setne al
.Lf1321:
	cmp dword ptr [rbp - 180], 0
	mov dword ptr [rbp - 708], eax
	mov edx, dword ptr [rip + has_media_track_info]
	mov eax, dword ptr [rip + media_track_progress]
	mov ecx, dword ptr [rip + data_53b01ac]
	mov dword ptr [rbp - 704], edx
	mov dword ptr [rbp - 700], eax
	mov dword ptr [rbp - 696], ecx
	je .Lf135a
	mov dword ptr [rbp - 704], esi
.Lf135a:
	test edx, edx
	mov rdx, qword ptr [rip + media_progress_updated_at]
	setne sil
	test rdx, rdx
	setne dil
	and dil, sil
	cmp dil, 1
	jne .Lf1393
	mov rsi, r15
	sub rsi, rdx
	add rsi, rcx
	cmp rsi, rax
	mov ecx, esi
	cmova ecx, eax
	test eax, eax
	cmove ecx, esi
	mov dword ptr [rbp - 696], ecx
.Lf1393:
	mov rax, qword ptr [rbp - 136]
	lea rdi, [rip + media_audio_lock]
	add rax, 19968
	mov qword ptr [rbp - 88], rax
	vzeroupper
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	xor r12d, r12d
	cmp dword ptr [rbp - 48], 0
	je .Lf13ed
	mov eax, dword ptr [rip + game_audio_write_position]
	mov ecx, dword ptr [rip + game_audio_ring_size]
	mov rdx, qword ptr [rbp - 120]
	sub eax, r14d
	cmp eax, ecx
	ja .Lf13f1
	mov r12d, dword ptr [rip + game_audio_write_position]
	mov eax, 2863311531
	sub r12d, r14d
	imul r12, rax
	shr r12, 39
	jmp .Lf13f1
.Lf13ed:
	mov rdx, qword ptr [rbp - 120]
.Lf13f1:
	mov eax, dword ptr [rbp - 92]
	mov dword ptr [rbp - 720], 826429523
	mov ecx, 2863311531
	lea rsi, [rbp - 720]
	inc eax
	mov dword ptr [rbp - 92], eax
	mov dword ptr [rbp - 716], eax
	mov eax, dword ptr [rbp - 64]
	mov dword ptr [rbp - 712], eax
	mov rax, qword ptr [rbp - 152]
	mov dword ptr [rbp - 692], eax
	mov dword ptr [rbp - 684], r12d
	mov eax, dword ptr [rip + int_53d21ec]
	mov rdi, qword ptr [rbp - 88]
	imul rax, rcx
	mov ecx, 1
	shr rax, 37
	mov dword ptr [rbp - 676], eax
	mov dword ptr [rbp - 672], 2
	mov dword ptr [rbp - 664], r13d
	mov dword ptr [rbp - 660], edx
	mov edx, 52
	call qword ptr [rip + game_memory_read_function]
	test eax, eax
	jne .Lf149e
	mov rax, qword ptr [rbp - 136]
	lea rsi, [rbp - 664]
	mov edx, 8
	mov ecx, 1
	lea rdi, [rax + 20024]
	call qword ptr [rip + game_memory_read_function]
	test eax, eax
	je .Lf14aa
.Lf149e:
	lea rdi, [rip + aMailboxWriteFa]
	call write_airplay_log
.Lf14aa:
	movzx eax, byte ptr [rbp - 54]
	and al, byte ptr [rbp - 53]
	cmp dword ptr [rbp - 708], 0
	movzx r14d, al
	je .Lf152f
	mov eax, dword ptr [rip + is_airplay_streaming]
	mov rcx, qword ptr [rbp - 192]
	test eax, eax
	setne al
	or al, r14b
	test al, 1
	je .Lf152f
	mov rax, r15
	sub rax, rcx
	cmp rax, 30000
	jb .Lf152f
	cmp dword ptr [rbp - 48], 0
	mov esi, dword ptr [rip + airplay_frames_received]
	mov r8d, dword ptr [rbp - 676]
	lea rdx, [rip + aOn_0]
	lea rax, [rip + aOff_0]
	lea rdi, [rip + aStatsInUFrames]
	mov ecx, r12d
	mov r9d, r14d
	cmove rdx, rax
	xor eax, eax
	call write_airplay_logf
	mov r12, qword ptr [rbp - 112]
	mov eax, dword ptr [rbp - 44]
	mov ecx, dword ptr [rbp - 60]
	mov qword ptr [rbp - 192], r15
	jmp .Lf1539
.Lf152f:
	mov eax, dword ptr [rbp - 44]
	mov ecx, dword ptr [rbp - 60]
	mov r12, qword ptr [rbp - 112]
.Lf1539:
	mov dword ptr [rbp - 48], eax
	mov dword ptr [rbp - 44], ecx
	cmp r14d, dword ptr [rbp - 100]
	je .Lf0bc0
	jmp .Lf0e2d
.Lf154e:
	xor eax, eax
	xchg qword ptr [rip + game_audio_ring_address], rax
	xor eax, eax
	xchg qword ptr [rip + game_audio_data_address], rax
	test r13, r13
	je .Lf15b2
	lea r14, [rip + helper_requests_data_3480250]
	lea rdi, [r13 + 19968]
	mov edx, 52
	mov ecx, 1
	mov rbx, r13
	mov rsi, r14
	call qword ptr [rip + game_memory_read_function]
	add rbx, 20024
	mov rsi, r14
	mov edx, 8
	mov ecx, 1
	mov rdi, rbx
	call qword ptr [rip + game_memory_read_function]
	lea rdi, [rip + aMailboxCleared]
	call write_airplay_log
.Lf15b2:
	add rsp, 696
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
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
	.size game_mailbox_thread, . - game_mailbox_thread
.endif

// Scans the station folders and sends names and pictures to the menu.
.ifndef FROM_C_publish_radio_stations
	.section .text.publish_radio_stations,"ax",@progbits
	.globl publish_radio_stations
	.type publish_radio_stations,@function
publish_radio_stations:
	mov eax, dword ptr [rdi + 124]
	mov ecx, dword ptr [rdi + 120]
	mov r8, rax
	shl r8, 32
	or r8, rcx
	sete dl
	cmp r8, qword ptr [rip + radio_current_station_info]
	setne sil
	or sil, dl
	jne .Lf406c
	test cl, 7
	sete cl
	cmp eax, 256
	setb al
	test al, cl
	je .Lf406c
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 600
	movzx eax, byte ptr [rdi + 118]
	mov qword ptr [rip + radio_current_station_info], r8
	mov qword ptr [rbp - 96], r8
	cmp r8, qword ptr [rip + radio_station_table]
	jne .Lf3dac
	mov dword ptr [rbp - 44], 0
	cmp eax, dword ptr [rip + helper_requests_int_5410f00]
	je .Lf426e
.Lf3dac:
	mov rbx, qword ptr [rip + malloc_ptr]
	mov edi, 49152
	mov dword ptr [rbp - 56], eax
	call rbx
	mov edi, 384000
	mov r14, rax
	call rbx
	test r14, r14
	mov qword ptr [rbp - 64], rax
	sete dl
	test rax, rax
	mov eax, 0
	sete cl
	or cl, dl
	jne .Lf3e05
	lea rdi, [rip + aDataLeonidaMod_10]
	lea rsi, [rip + byte_a816a4]
	mov edx, 1
	mov rcx, r14
	xor r8d, r8d
	mov r9d, 256
	.byte 0x67,0xe8,0xab,0x56,0x02,0x00
.Lf3e05:
	mov dword ptr [rbp - 84], eax
	cdqe
	mov r13d, 312
	lea rcx, [rip + byte_a816a4]
	lea rdi, [rbp - 640]
	lea r15, [rip + radio_station_table]
	xor r12d, r12d
	mov qword ptr [rbp - 112], r14
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 72], rax
	jmp .Lf3e63
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lf3e40:
	mov r13, qword ptr [rbp - 80]
	inc r12
	add r14, 192
	lea r15, [rip + radio_station_table]
	add r13, 72
	cmp r12, 8
	je .Lf4076
.Lf3e63:
	mov rbx, qword ptr [rbp - 72]
	mov esi, 400
	lea rdx, [rip + aDataLeonidaMod_11]
	cmp r12, rbx
	cmovl rcx, r14
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov qword ptr [rbp - 80], r13
	add r13, r15
	cmp r12, rbx
	jge .Lf3fa0
	mov rdi, r13
	mov rsi, r14
	call qword ptr [rip + strcmp_ptr]
	lea r15, [rip + radio_station_table]
	test eax, eax
	je .Lf3edd
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [r13 + 64], 0
	mov dword ptr [rbp - 44], 1
	vmovups ymmword ptr [r13 + 32], ymm0
	vmovups ymmword ptr [r13], ymm0
	mov qword ptr [r15 + 8*r12 + 16], 0
	mov byte ptr [r12 + r15 + 224], 0
.Lf3edd:
	mov rdi, r13
	mov r13, qword ptr [rip + snprintf_ptr]
	mov esi, 64
	lea rdx, [rip + aS]
	mov rcx, r14
	xor eax, eax
	vzeroupper
	call r13
	mov rsi, qword ptr [rbp - 64]
	lea rbx, [rbp - 640]
	mov edx, 2000
	mov rdi, rbx
	.byte 0x67,0xe8,0x49,0x57,0x02,0x00
	mov rcx, qword ptr [rbp - 80]
	mov esi, 400
	mov rdi, rbx
	lea rdx, [rip + aDataLeonidaMod_12]
	lea r8, [rip + aPng_0]
	mov dword ptr [rcx + r15 + 64], eax
	mov rcx, r14
	xor eax, eax
	call r13
	mov rax, qword ptr [rip + stat_ptr]
	mov rdi, rbx
	lea rsi, [rbp - 240]
	call rax
	test eax, eax
	je .Lf3ff6
	mov esi, 400
	mov rdi, rbx
	lea rdx, [rip + aDataLeonidaMod_12]
	mov rcx, r14
	lea r8, [rip + aJpg_0]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	lea rsi, [rbp - 240]
	call qword ptr [rip + stat_ptr]
	test eax, eax
	je .Lf3ffd
	xor eax, eax
	lea rdi, [rbp - 640]
	jmp .Lf4031
	.byte 0x0f,0x1f,0x40,0x00
.Lf3fa0:
	cmp byte ptr [r13], 0
	lea rcx, [rip + byte_a816a4]
	lea rdi, [rbp - 640]
	je .Lf3e40
	vxorps xmm0, xmm0, xmm0
	lea rax, [rip + radio_station_table]
	mov qword ptr [r13 + 64], 0
	mov dword ptr [rbp - 44], 1
	vmovups ymmword ptr [r13 + 32], ymm0
	vmovups ymmword ptr [r13], ymm0
	mov qword ptr [rax + 8*r12 + 16], 0
	mov byte ptr [r12 + rax + 224], 0
	jmp .Lf3e40
.Lf3ff6:
	xor ecx, ecx
	mov rdi, rbx
	jmp .Lf4009
.Lf3ffd:
	mov ecx, 1
	lea rdi, [rbp - 640]
.Lf4009:
	mov rax, qword ptr [rbp - 200]
	mov rdx, qword ptr [rbp - 168]
	shl rdx, 33
	add rax, rax
	xor rax, rdx
	movabs rdx, -9223372036854775808
	or rax, rcx
	or rax, rdx
.Lf4031:
	lea rcx, [rip + byte_a816a4]
	cmp rax, qword ptr [r15 + 8*r12 + 80]
	je .Lf3e40
	mov rdx, qword ptr [rbp - 80]
	mov qword ptr [r15 + 8*r12 + 80], rax
	mov qword ptr [r15 + 8*r12 + 16], 0
	mov byte ptr [r12 + r15 + 224], 0
	mov dword ptr [rdx + r15 + 68], 0
	jmp .Lf3e40
.Lf406c:
	xor eax, eax
	mov qword ptr [rip + radio_current_station_info], r8
	ret
.Lf4076:
	mov eax, dword ptr [rbp - 84]
	mov rbx, qword ptr [rip + free_ptr]
	mov rdi, qword ptr [rbp - 112]
	mov r12d, 8
	cmp eax, 8
	cmovl r12d, eax
	vzeroupper
	call rbx
	mov rdi, qword ptr [rbp - 64]
	call rbx
	mov rbx, qword ptr [rbp - 96]
	cmp rbx, qword ptr [rip + radio_station_table]
	je .Lf410d
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + helper_requests_block_5410e60], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_5410e40], ymm0
	mov dword ptr [rip + helper_requests_int_5410fac], 0
	mov dword ptr [rip + helper_requests_int_5410ff4], 0
	mov dword ptr [rip + helper_requests_int_541103c], 0
	mov dword ptr [rip + helper_requests_int_5411084], 0
	mov dword ptr [rip + helper_requests_int_54110cc], 0
	mov dword ptr [rip + helper_requests_int_5411114], 0
	mov dword ptr [rip + helper_requests_int_541115c], 0
	mov dword ptr [rip + helper_requests_int_54111a4], 0
.Lf410d:
	mov ecx, dword ptr [rbp - 56]
	mov qword ptr [rip + radio_station_table], rbx
	mov rdi, rbx
	lea rsi, [rip + radio_published_sequence]
	mov edx, 4
	lea r14, [rip + helper_requests_int_5410f18]
	lea r13, [rip + helper_requests_int_5410f20]
	or rdi, 4
	mov dword ptr [rip + helper_requests_int_5410f00], ecx
	mov dword ptr [rip + radio_station_count], r12d
	mov eax, dword ptr [rip + radio_list_sequence]
	or eax, 1
	add eax, 2
	mov dword ptr [rip + radio_list_sequence], eax
	mov dword ptr [rip + helper_requests_int_5410f18], 826430293
	mov dword ptr [rip + helper_requests_int_5410f20], r12d
	mov dword ptr [rip + helper_requests_int_5410f24], ecx
	mov ecx, 1
	mov dword ptr [rip + radio_published_sequence], eax
	vzeroupper
	call qword ptr [rip + game_memory_read_function]
	lea r15, [rip + helper_requests_data_5410f68]
	lea rdi, [rbx + 80]
	mov edx, 576
	mov ecx, 1
	mov rsi, r15
	call qword ptr [rip + game_memory_read_function]
	mov eax, dword ptr [rip + radio_list_sequence]
	lea rdi, [rbx + 8]
	mov rsi, r13
	mov edx, 8
	mov ecx, 1
	inc eax
	mov dword ptr [rip + radio_list_sequence], eax
	mov dword ptr [rip + radio_published_sequence], eax
	call qword ptr [rip + game_memory_read_function]
	mov rdi, rbx
	mov rsi, r14
	mov edx, 8
	mov ecx, 1
	call qword ptr [rip + game_memory_read_function]
	mov r14d, dword ptr [rbp - 84]
	mov ecx, dword ptr [rbp - 56]
	lea rdx, [rip + aMoreFoldersOnl]
	lea r13, [rip + byte_a816a4]
	lea rdi, [rip + aStationsDInDat]
	mov esi, r12d
	mov r8, rbx
	cmp r14d, 9
	cmovl rdx, r13
	xor eax, eax
	call write_airplay_logf
	test r14d, r14d
	lea r14, [rip + radio_station_table]
	jle .Lf426a
	mov ebx, r12d
	xor r12d, r12d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf4230:
	cmp qword ptr [r14 + 8*r12 + 80], 0
	mov ecx, dword ptr [r15 + 64]
	lea r12, [r12 + 1]
	mov r8, r13
	lea rax, [rip + aNoStationPng]
	lea rdi, [rip + aStationsDSUSon]
	mov rdx, r15
	mov esi, r12d
	cmove r8, rax
	xor eax, eax
	call write_airplay_logf
	add r15, 72
	cmp rbx, r12
	jne .Lf4230
.Lf426a:
	mov r8, qword ptr [rbp - 96]
.Lf426e:
	lea rdi, [r8 + 16]
	lea rsi, [rbp - 240]
	mov edx, 64
	xor ecx, ecx
	call qword ptr [rip + game_memory_read_function]
	mov esi, dword ptr [rip + radio_station_count]
	test eax, eax
	sete cl
	test esi, esi
	mov dword ptr [rbp - 72], esi
	setg dl
	and dl, cl
	cmp dl, 1
	jne .Lf45ba
	add qword ptr [rbp - 96], 148
	mov ecx, dword ptr [rip + selected_radio_station]
	mov edx, dword ptr [rip + song_cover_art_result]
	movabs r8, -1099511627776
	lea rbx, [rip + helper_requests_data_54111b0]
	lea r9, [rip + helper_requests_data_5421200]
	mov r10d, 1
	xor r14d, r14d
	xor r12d, r12d
	jmp .Lf43e2
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf42f0:
	mov rdi, r13
	mov edx, 65536
	mov ecx, 1
	call qword ptr [rip + game_memory_read_function]
	test eax, eax
	je .Lf452a
.Lf430b:
	mov eax, dword ptr [rbp - 48]
	lea rcx, [rip + radio_station_table]
	lea rsi, [rbp - 48]
	mov edx, 4
	mov dword ptr [r14 + rcx + 380], eax
	mov rax, qword ptr [rbp - 96]
	mov ecx, 1
	lea rdi, [rax + r14]
	call qword ptr [rip + game_memory_read_function]
	mov ecx, dword ptr [rbp - 48]
	lea rdx, [rip + aTheStationSPic]
	lea rax, [rip + aNoneThePlayerS]
	mov qword ptr [rbp - 56], r14
	lea rdi, [rip + aStationsDTileS]
	test ecx, ecx
	cmove rdx, rax
	lea rax, [r12 + 1]
	cmp rax, qword ptr [rbp - 80]
	mov r14, rax
	lea rax, [rip + radio_station_table]
	mov qword ptr [rax + 8*r12 + 16], r13
	mov qword ptr [rax + 8*r12 + 144], r15
	lea rax, [rip + aTheSongSCover]
	cmove rdx, rax
	inc r12d
	xor eax, eax
	mov esi, r12d
	call write_airplay_logf
	mov r11, r14
	mov eax, dword ptr [rip + radio_station_count]
	mov r14, qword ptr [rbp - 56]
	mov ecx, dword ptr [rip + selected_radio_station]
	mov edx, dword ptr [rip + song_cover_art_result]
	mov r9, qword ptr [rbp - 64]
	movabs r8, -1099511627776
	mov r10d, 1
	mov dword ptr [rbp - 72], eax
.Lf43c3:
	movsxd rsi, dword ptr [rbp - 72]
	add r14, 72
	add rbx, 8
	add r9, 65536
	mov r12, r11
	cmp r11, rsi
	jge .Lf45ba
.Lf43e2:
	mov r13, qword ptr [rbp + 8*r12 - 240]
	mov rsi, qword ptr [rbx]
	mov r15d, edx
	mov eax, ecx
	lea r11, [r12 + 1]
	add r15, 2
	cmp r11, rax
	mov qword ptr [rbp - 80], rax
	cmovne r15, r10
	lea rdi, [r8 + r13 + 65536]
	mov qword ptr [rbx], r13
	cmp rdi, r8
	jb .Lf43c3
	mov edi, r13d
	and edi, 3
	jne .Lf43c3
	test r13, r13
	je .Lf43c3
	cmp r13, rsi
	jne .Lf43c3
	lea rsi, [rip + radio_station_table]
	cmp r13, qword ptr [rsi + 8*r12 + 16]
	jne .Lf444b
	lea rsi, [rip + radio_station_table]
	cmp qword ptr [rsi + 8*r12 + 144], r15
	je .Lf43c3
.Lf444b:
	lea rsi, [rip + song_cover_icon]
	mov qword ptr [rbp - 64], r9
	mov dword ptr [rbp - 48], 0
	cmp r11, qword ptr [rbp - 80]
	je .Lf42f0
	lea rax, [rip + radio_station_table]
	movzx ecx, byte ptr [r12 + rax + 224]
	test cl, cl
	jne .Lf45a8
	lea rax, [rip + radio_station_table]
	lea r8, [rip + aJpg_0]
	mov esi, 400
	lea rdi, [rbp - 640]
	lea rdx, [rip + aDataLeonidaMod_12]
	test byte ptr [rax + 8*r12 + 80], 1
	lea rcx, [r14 + rax + 312]
	lea rax, [rip + aPng_0]
	cmove r8, rax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	lea rax, [rip + radio_station_table]
	mov cl, 2
	mov esi, 4294967295
	cmp qword ptr [rax + 8*r12 + 80], 0
	je .Lf454e
	mov esi, 16777216
	lea rdi, [rbp - 640]
	lea rdx, [rbp - 104]
	mov qword ptr [rbp - 104], 0
	call read_small_file
	test rax, rax
	je .Lf4547
	mov rsi, qword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 64]
	mov rdi, rax
	mov qword ptr [rbp - 72], rax
	call decode_picture_to_icon
	mov rdi, qword ptr [rbp - 72]
	mov dword ptr [rbp - 56], eax
	call qword ptr [rip + free_ptr]
	mov esi, dword ptr [rbp - 56]
	mov cl, 2
	cmp esi, 1
	sbb cl, 0
	add esi, 3
	jmp .Lf454e
.Lf452a:
	mov eax, dword ptr [rip + radio_list_serial]
	lea ecx, [rax + 1]
	cmp ecx, 1
	adc eax, 1
	mov dword ptr [rip + radio_list_serial], eax
	mov dword ptr [rbp - 48], eax
	jmp .Lf430b
.Lf4547:
	mov cl, 2
	mov esi, 4294967295
.Lf454e:
	lea rax, [rip + radio_station_table]
	mov byte ptr [r12 + rax + 224], cl
	cmp qword ptr [rax + 8*r12 + 80], 0
	je .Lf45a8
	lea rcx, [rip + aNotReadableIco]
	lea rdx, [rbp - 640]
	cmp esi, 3
	ja .Lf4585
	mov eax, esi
	lea rcx, [rip + pointer_a3a6b0]
	mov rcx, qword ptr [rcx + 8*rax]
.Lf4585:
	lea esi, [r12 + 1]
	lea rdi, [rip + aStationsDTileS_0]
	xor eax, eax
	call write_airplay_logf
	lea rax, [rip + radio_station_table]
	movzx ecx, byte ptr [r12 + rax + 224]
.Lf45a8:
	mov rsi, qword ptr [rbp - 64]
	cmp cl, 1
	je .Lf42f0
	jmp .Lf430b
.Lf45ba:
	mov eax, dword ptr [rbp - 44]
	add rsp, 600
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size publish_radio_stations, . - publish_radio_stations
.endif

// Writes the current song's data to the menu when it changed.
.ifndef FROM_C_publish_track_info
	.section .text.publish_track_info,"ax",@progbits
	.globl publish_track_info
	.type publish_track_info,@function
publish_track_info:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 536
	mov r14, qword ptr [rbp + 16]
	mov r15, r9
	mov r12d, r8d
	mov r13d, ecx
	mov rbx, rdi
	mov dword ptr [rbp - 56], edx
	mov dword ptr [rbp - 52], esi
	cmp rdi, qword ptr [rip + helper_requests_long_54a1300]
	jne .Lf462f
	lea rsi, [rip + helper_requests_block_54a1200]
	mov rdi, r15
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	jne .Lf462f
	lea rsi, [rip + helper_requests_block_54a1280]
	mov rdi, r14
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lf48be
.Lf462f:
	vxorps xmm0, xmm0, xmm0
	mov rdi, r15
	mov dword ptr [rbp - 44], r13d
	vmovups ymmword ptr [rip + track_info_block_h], ymm0
	vmovups ymmword ptr [rip + track_info_block_g], ymm0
	vmovups ymmword ptr [rip + track_info_block_f], ymm0
	vmovups ymmword ptr [rip + track_info_block_e], ymm0
	vmovups ymmword ptr [rip + track_info_block_d], ymm0
	vmovups ymmword ptr [rip + track_info_block_c], ymm0
	vmovups ymmword ptr [rip + track_info_block_b], ymm0
	vmovups ymmword ptr [rip + track_info_block_a], ymm0
	vzeroupper
	call qword ptr [rip + strlen_ptr]
	mov r13, rax
	cmp rax, 128
	jb .Lf46ba
	mov eax, 128
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf46a0:
	cmp rax, 1
	je .Lf46b7
	cmp byte ptr [r15 + rax - 1], -64
	lea r13, [rax - 1]
	mov rax, r13
	jl .Lf46a0
	jmp .Lf46ba
.Lf46b7:
	xor r13d, r13d
.Lf46ba:
	mov dword ptr [rbp - 48], r12d
	lea r12, [rip + track_info_block_a]
	mov rsi, r15
	mov rdx, r13
	mov rdi, r12
	call qword ptr [rip + memcpy_ptr]
	mov rdi, r14
	mov byte ptr [r13 + r12], 0
	call qword ptr [rip + strlen_ptr]
	mov r13d, dword ptr [rbp - 44]
	mov r15, rax
	cmp rax, 128
	jb .Lf471a
	mov eax, 128
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf4700:
	cmp rax, 1
	je .Lf4717
	cmp byte ptr [r14 + rax - 1], -64
	lea r15, [rax - 1]
	mov rax, r15
	jl .Lf4700
	jmp .Lf471a
.Lf4717:
	xor r15d, r15d
.Lf471a:
	lea rdi, [rip + track_info_block_e]
	mov rsi, r14
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	mov eax, dword ptr [rip + music_track_sequence]
	lea rdi, [rbx + 28]
	lea rsi, [rbp - 568]
	mov edx, 4
	mov ecx, 1
	mov byte ptr [r15 + r12 + 128], 0
	or eax, 1
	mov dword ptr [rbp - 568], eax
	call qword ptr [rip + game_memory_read_function]
	lea rdi, [rbx + 128]
	mov rsi, r12
	mov edx, 256
	mov ecx, 1
	call qword ptr [rip + game_memory_read_function]
	vmovups ymm1, ymmword ptr [rip + track_info_block_b]
	vmovups ymm2, ymmword ptr [rip + track_info_block_c]
	vmovups ymm0, ymmword ptr [rip + track_info_block_a]
	mov eax, dword ptr [rbp - 568]
	mov r12d, dword ptr [rbp - 48]
	mov qword ptr [rip + helper_requests_long_54a1300], rbx
	inc eax
	mov dword ptr [rip + music_track_sequence], eax
	vmovups ymmword ptr [rip + helper_requests_block_54a1220], ymm1
	vmovups ymm1, ymmword ptr [rip + track_info_block_d]
	vmovups ymmword ptr [rip + helper_requests_block_54a1240], ymm2
	vmovups ymm2, ymmword ptr [rip + track_info_block_e]
	vmovups ymmword ptr [rip + helper_requests_block_54a1200], ymm0
	vmovups ymmword ptr [rip + helper_requests_block_54a1260], ymm1
	vmovups ymm1, ymmword ptr [rip + track_info_block_f]
	vmovups ymmword ptr [rip + helper_requests_block_54a1280], ymm2
	vmovups ymm2, ymmword ptr [rip + track_info_block_g]
	vmovups ymmword ptr [rip + helper_requests_block_54a12a0], ymm1
	vmovups ymm1, ymmword ptr [rip + track_info_block_h]
	vmovups ymmword ptr [rip + helper_requests_block_54a12c0], ymm2
	vmovups ymmword ptr [rip + helper_requests_block_54a12e0], ymm1
.Lf4813:
	mov ecx, dword ptr [rip + helper_requests_int_54a1308]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 528], 0
	lea rsi, [rbp - 568]
	mov rdi, rbx
	mov edx, 52
	vmovups ymmword ptr [rbp - 560], ymm0
	mov dword ptr [rbp - 568], 826428496
	inc ecx
	mov dword ptr [rip + helper_requests_int_54a1308], ecx
	mov dword ptr [rbp - 564], ecx
	xor ecx, ecx
	cmp dword ptr [rbp - 52], 0
	setg cl
	mov dword ptr [rbp - 556], ecx
	mov ecx, dword ptr [rbp - 56]
	mov dword ptr [rbp - 552], ecx
	mov dword ptr [rbp - 548], r13d
	mov dword ptr [rbp - 544], r12d
	mov dword ptr [rbp - 540], eax
	mov eax, 1543503872
	or eax, dword ptr [rip + current_song_id]
	mov ecx, 1
	mov dword ptr [rbp - 520], 2
	mov dword ptr [rbp - 524], eax
	vzeroupper
	call qword ptr [rip + game_memory_read_function]
	add rsp, 536
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf48be:
	mov eax, dword ptr [rip + music_track_sequence]
	jmp .Lf4813
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size publish_track_info, . - publish_track_info
.endif

// Sends the current cover picture to the menu's buffer and logs it.
.ifndef FROM_C_publish_cover_art
	.section .text.publish_cover_art,"ax",@progbits
	.globl publish_cover_art
	.type publish_cover_art,@function
publish_cover_art:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, dword ptr [rsi + 112]
	mov eax, dword ptr [rsi + 108]
	mov rdx, qword ptr [rip + helper_requests_long_54a15b8]
	shl rbx, 32
	or rbx, rax
	xor rdx, rbx
	test rbx, rbx
	lea r8, [rbx + 65536]
	mov rcx, rbx
	setne sil
	and eax, 3
	shr r8, 40
	mov qword ptr [rip + helper_requests_long_54a15b8], rcx
	or rax, rdx
	or r8, rax
	sete al
	xor r14d, r14d
	and al, sil
	cmove rbx, r14
	cmp dword ptr [rip + current_song_id], 0
	jne .Lf4cc3
	mov r14d, dword ptr [rip + song_cover_art_result]
.Lf4cc3:
	cmp rdi, qword ptr [rip + helper_requests_long_54a15c8]
	jne .Lf4cd9
	mov ecx, dword ptr [rip + cover_art_published_id]
	cmp r14d, ecx
	je .Lf4cf4
	jmp .Lf4d01
.Lf4cd9:
	mov ecx, 4294967295
	mov qword ptr [rip + helper_requests_long_54a15c8], rdi
	mov dword ptr [rip + cover_art_published_id], 4294967295
	cmp r14d, ecx
	jne .Lf4d01
.Lf4cf4:
	cmp rbx, qword ptr [rip + helper_requests_long_54a15c0]
	je .Lf4db1
.Lf4d01:
	test r14d, r14d
	mov dword ptr [rip + cover_art_published_id], r14d
	mov qword ptr [rip + helper_requests_long_54a15c0], rbx
	setne cl
	cmp dword ptr [rip + has_song_cover_art], 0
	setne dl
	and dl, cl
	xor ecx, ecx
	and al, dl
	cmp al, 1
	jne .Lf4d55
	mov r15, rdi
	lea rsi, [rip + song_cover_icon]
	mov rdi, rbx
	mov edx, 65536
	mov ecx, 1
	call qword ptr [rip + game_memory_read_function]
	xor ecx, ecx
	test eax, eax
	jne .Lf4d52
	mov ecx, dword ptr [rip + song_cover_art_result]
.Lf4d52:
	mov rdi, r15
.Lf4d55:
	mov dword ptr [rbp - 28], ecx
	add rdi, 60
	lea rsi, [rbp - 28]
	mov edx, 4
	mov ecx, 1
	call qword ptr [rip + game_memory_read_function]
	cmp dword ptr [rip + has_song_cover_art], 0
	mov edx, dword ptr [rbp - 28]
	lea rax, [rip + aCoverWaitsNoMe]
	lea rcx, [rip + aNoneIcon]
	lea rsi, [rip + aCoverOut]
	lea rdi, [rip + aPlayerArtSGenU]
	cmove rax, rcx
	test r14d, r14d
	cmove rax, rcx
	test edx, edx
	mov rcx, rbx
	cmove rsi, rax
	xor eax, eax
	call write_airplay_logf
.Lf4db1:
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
	.size publish_cover_art, . - publish_cover_art
.endif
