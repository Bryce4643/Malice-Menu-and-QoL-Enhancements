// The exact code of loader/game_process.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Lists the running processes and returns the pid of eboot.bin, optionally logging them.
.ifndef FROM_C_find_game_process_id
	.section .text.find_game_process_id,"ax",@progbits
	.globl find_game_process_id
	.type find_game_process_id,@function
find_game_process_id:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 440
	vmovaps xmm0, xmmword ptr [rip + game_process_block_b00af0]
	mov r13d, edi
	lea rdi, [rbp - 80]
	lea rcx, [rbp - 48]
	mov esi, 4
	xor edx, edx
	xor r8d, r8d
	xor r9d, r9d
	mov qword ptr [rbp - 48], 0
	xor r14d, r14d
	vmovaps xmmword ptr [rbp - 80], xmm0
	call qword ptr [rip + sysctl_ptr]
	test eax, eax
	mov rax, qword ptr [rbp - 48]
	mov r15d, 4294967294
	sete cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L12709
	mov rdi, rax
	shr rdi, 2
	add rdi, rax
	mov qword ptr [rbp - 48], rdi
	call qword ptr [rip + malloc_ptr]
	mov r12, rax
	mov bl, 1
	test rax, rax
	je .L126d1
	lea rdi, [rbp - 80]
	lea rcx, [rbp - 48]
	mov esi, 4
	mov rdx, r12
	xor r8d, r8d
	xor r9d, r9d
	xor r14d, r14d
	call qword ptr [rip + sysctl_ptr]
	test eax, eax
	jne .L126d1
	cmp qword ptr [rbp - 48], 1088
	mov r15d, 4294967295
	jb .L126d1
	mov dword ptr [rbp - 52], r13d
	xor r13d, r13d
	xor r14d, r14d
	mov qword ptr [rbp - 64], 0
	jmp .L125f8
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L125e0:
	movsxd rax, dword ptr [rbx]
	lea rcx, [r13 + rax + 1088]
	add r13, rax
	cmp rcx, qword ptr [rbp - 48]
	ja .L126c3
.L125f8:
	cmp dword ptr [r12 + r13], 1088
	jl .L126c3
	cmp dword ptr [rbp - 52], 0
	lea rbx, [r12 + r13]
	je .L1269e
	cmp r14, 301
	jb .L12650
	lea r14, [rbp - 480]
	lea rdi, [rip + aProcsS]
	xor eax, eax
	mov rsi, r14
	call log_printf
	mov rdi, r14
	mov esi, 400
	xor r14d, r14d
	lea rcx, [rip + byte_a816a4]
	jmp .L12675
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L12650:
	mov esi, 400
	lea rcx, [rip + text_a775e1]
	lea rax, [rip + byte_a816a4]
	lea rdi, [rbp + r14 - 480]
	sub rsi, r14
	test r14, r14
	cmove rcx, rax
.L12675:
	mov r9d, dword ptr [rbx + 72]
	lea r8, [rbx + 447]
	lea rdx, [rip + aSSD]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cdqe
	add r14, rax
	mov rax, qword ptr [rbp - 64]
	inc eax
	mov qword ptr [rbp - 64], rax
.L1269e:
	lea rdi, [rbx + 447]
	lea rsi, [rip + aEbootBin]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	jne .L125e0
	mov r15d, dword ptr [rbx + 72]
	jmp .L125e0
.L126c3:
	test r14, r14
	mov r14, qword ptr [rbp - 64]
	mov r13d, dword ptr [rbp - 52]
	sete bl
.L126d1:
	test r13d, r13d
	je .L12700
	test bl, bl
	jne .L126ef
	lea rdi, [rip + aProcsS]
	lea rsi, [rbp - 480]
	xor eax, eax
	call log_printf
.L126ef:
	lea rdi, [rip + aDProcesses]
	mov esi, r14d
	xor eax, eax
	call log_printf
.L12700:
	mov rdi, r12
	call qword ptr [rip + free_ptr]
.L12709:
	mov eax, r15d
	add rsp, 440
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size find_game_process_id, . - find_game_process_id
.endif

// Waits for ps5debug-NG on port 744 and checks that its version is new enough.
.ifndef FROM_C_wait_for_ps5debug
	.section .text.wait_for_ps5debug,"ax",@progbits
	.globl wait_for_ps5debug
	.type wait_for_ps5debug,@function
wait_for_ps5debug:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 264
	.byte 0x67,0xe8,0x26,0xf9,0xfe,0xff
	cmp eax, 335544320
	lea rax, [rip + aPs5debugNg134O]
	lea r14, [rip + aPs5debugNg]
	cmovae r14, rax
	call connect_ps5debug
	test eax, eax
	je .L12832
	call qword ptr [rip + __error_ptr]
	mov ebx, dword ptr [rax]
	mov edi, ebx
	call qword ptr [rip + strerror_ptr]
	mov rsi, rax
	lea rdi, [rip + aPs5debugPort74]
	lea rcx, [rip + aWaitingUpTo3Mi]
	mov edx, ebx
	xor eax, eax
	call log_printf
	lea rdi, [rip + aWaitingForPs5d]
	mov rsi, r14
	xor eax, eax
	mov qword ptr [rbp - 48], r14
	call notify_and_log
	mov edi, 2
	mov r15d, 2
	call qword ptr [rip + sleep_ptr]
	call connect_ps5debug
	test eax, eax
	je .L12821
	mov r12, qword ptr [rip + __error_ptr]
	mov r13, qword ptr [rip + sleep_ptr]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L127d0:
	mov r14d, ebx
	call r12
	mov ebx, dword ptr [rax]
	cmp ebx, r14d
	je .L127ff
	mov edi, ebx
	call qword ptr [rip + strerror_ptr]
	mov rsi, rax
	lea rdi, [rip + aPs5debugPort74]
	mov edx, ebx
	lea rcx, [rip + byte_a816a4]
	xor eax, eax
	call log_printf
.L127ff:
	cmp r15d, 179
	ja .L1290f
	mov edi, 2
	call r13
	add r15d, 2
	call connect_ps5debug
	test eax, eax
	jne .L127d0
.L12821:
	lea rdi, [rip + aPs5debugPort74_0]
	mov esi, r15d
	xor eax, eax
	call log_printf
.L12832:
	call qword ptr [rip + __error_ptr]
	lea rdi, [rbp - 304]
	mov dword ptr [rax], 0
	call check_debugger_version
	mov eax, eax
	lea rcx, [rip + jpt_1285A]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	lea r14, [rbp - 304]
	lea rsi, [rip + aV132]
	mov rdi, r14
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	lea rax, [rip + aUntestedVersio]
	lea rdx, [rip + byte_a816a4]
	lea rdi, [rip + aDebuggerSS]
	mov rsi, r14
	cmove rdx, rax
	xor eax, eax
	xor ebx, ebx
	call log_printf
	mov byte ptr [rip + is_ps5debug_retry_needed], 1
	jmp .L12997
	.byte 0x67,0xe8,0xb3,0xf7,0xfe,0xff
	cmp eax, 335544320
	lea rax, [rip + a134]
	lea rdx, [rip + a13]
	lea rdi, [rip + aWrongDebugger6]
	lea rsi, [rbp - 304]
	cmovae rdx, rax
	xor eax, eax
	call notify_and_log
	jmp .L1297f
	lea rdi, [rip + aPs5debugDoesNo]
	xor eax, eax
	call notify_and_log
	jmp .L1297f
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	je .L1293f
	call qword ptr [rip + __error_ptr]
	mov edi, dword ptr [rax]
	call qword ptr [rip + strerror_ptr]
	mov rsi, rax
	jmp .L12946
.L1290f:
	mov edi, ebx
	call qword ptr [rip + strerror_ptr]
	mov rdx, qword ptr [rbp - 48]
	mov rsi, rax
	lea rdi, [rip + aPs5debugIsNotR]
	xor eax, eax
	call notify_and_log
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 2
	mov esi, 2
	jmp .L12990
.L1293f:
	lea rsi, [rip + aConnectionClos_0]
.L12946:
	lea rdi, [rip + aPs5debugNoVers]
	xor eax, eax
	call log_printf
	.byte 0x67,0xe8,0x06,0xf7,0xfe,0xff
	cmp eax, 335544320
	lea rax, [rip + a134_0]
	lea rsi, [rip + a13_0]
	lea rdi, [rip + aTheDebuggerOnP]
	cmovae rsi, rax
	xor eax, eax
	call notify_and_log
.L1297f:
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 7
	mov esi, 7
.L12990:
	xor eax, eax
	call log_printf
.L12997:
	mov eax, ebx
	add rsp, 264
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
	.size wait_for_ps5debug, . - wait_for_ps5debug
.endif

// Opens a socket to the local debugger on port 744.
.ifndef FROM_C_connect_ps5debug
	.section .text.connect_ps5debug,"ax",@progbits
	.globl connect_ps5debug
	.type connect_ps5debug,@function
connect_ps5debug:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov edi, dword ptr [rip + fd]
	test edi, edi
	js .L129cb
	call qword ptr [rip + close_ptr]
.L129cb:
	mov edi, 2
	mov esi, 1
	xor edx, edx
	mov byte ptr [rip + is_ps5debug_broken], 0
	call qword ptr [rip + socket_ptr]
	mov dword ptr [rip + fd], eax
	test eax, eax
	js .L12a93
	vmovups xmm0, xmmword ptr [rip + game_process_block_ab6110]
	mov r14, qword ptr [rip + setsockopt_ptr]
	lea rbx, [rbp - 48]
	mov edi, eax
	mov esi, 65535
	mov edx, 4102
	mov r8d, 16
	mov rcx, rbx
	vmovaps xmmword ptr [rbp - 48], xmm0
	call r14
	mov edi, dword ptr [rip + fd]
	mov esi, 65535
	mov edx, 4101
	mov rcx, rbx
	mov r8d, 16
	call r14
	mov edi, dword ptr [rip + fd]
	lea rcx, [rbp - 32]
	mov esi, 6
	mov edx, 1
	mov r8d, 4
	mov dword ptr [rbp - 32], 1
	call r14
	mov edi, dword ptr [rip + fd]
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 32]
	mov edx, 16
	vmovaps xmmword ptr [rbp - 32], xmm0
	mov byte ptr [rbp - 31], 2
	mov word ptr [rbp - 30], 59394
	mov dword ptr [rbp - 28], 16777343
	call qword ptr [rip + connect_ptr]
	jmp .L12a98
.L12a93:
	mov eax, 4294967295
.L12a98:
	add rsp, 32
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
	int3
	int3
	.size connect_ps5debug, . - connect_ps5debug
.endif

// Finds the base of eboot.bin in the game and computes the address slide.
.ifndef FROM_C_locate_game_image
	.section .text.locate_game_image,"ax",@progbits
	.globl locate_game_image
	.type locate_game_image,@function
locate_game_image:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov dword ptr [rbp - 20], 0
	mov eax, dword ptr [rip + pid]
	cmp eax, dword ptr [rip + game_process_int_36a7770]
	je .L130e2
	lea rdi, [rip + mutex]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, dword ptr [rip + pid]
	lea rsi, [rip + aEbootBin]
	lea rdx, [rbp - 20]
	.byte 0x67,0xe8,0x78,0x02,0xff,0xff
	test eax, eax
	je .L1300d
	lea rdi, [rip + mutex]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
.L12fe9:
	.byte 0x67,0xe8,0x71,0xf0,0xfe,0xff
	mov ecx, eax
	xor eax, eax
	cmp ecx, 335544319
	ja .L130e8
	mov ebx, 4194304
	lea r14, [rip + aNoAnswerFromTh]
	jmp .L13038
.L1300d:
	mov edi, dword ptr [rip + pid]
	mov esi, dword ptr [rbp - 20]
	.byte 0x67,0xe8,0xf4,0x03,0xff,0xff
	lea rdi, [rip + mutex]
	mov rbx, rax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	test rbx, rbx
	je .L12fe9
	lea r14, [rip + byte_a816a4]
.L13038:
	mov eax, dword ptr [rip + pid]
	lea rcx, [rbx - 4194304]
	mov byte ptr [rip + is_game_code_locked], 0
	mov dword ptr [rip + game_version_match_count], 0
	mov qword ptr [rip + game_image_base], rcx
	mov dword ptr [rip + game_process_int_36a7770], eax
	lea rax, [rbx + 243039872]
	mov qword ptr [rip + game_display_settings_address], rax
	.byte 0x67,0xe8,0xe9,0xef,0xfe,0xff
	xor ecx, ecx
	cmp eax, 335544320
	lea rsi, [rip + aNotUsable]
	lea r8, [rip + byte_a816a4]
	lea rdi, [rip + aGameImageAt0xL]
	setb cl
	test ebx, 16383
	mov dword ptr [rip + is_game_image_low], ecx
	mov rcx, qword ptr [rip + game_image_base]
	setne al
	lea rdx, [rcx - 1900249088]
	cmp rdx, -2147483648
	setb dl
	or dl, al
	movzx eax, dl
	mov edx, eax
	neg edx
	or edx, 1
	test al, al
	cmovne r8, rsi
	mov dword ptr [rip + game_address_direction], edx
	mov rsi, rbx
	mov rdx, r14
	xor eax, eax
	call log_printf
.L130e2:
	mov eax, dword ptr [rip + game_address_direction]
.L130e8:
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
	int3
	int3
	.size locate_game_image, . - locate_game_image
.endif

// Reads the game's kernel record to see whether its code is locked against reading and writing.
.ifndef FROM_C_check_game_code_lock
	.section .text.check_game_code_lock,"ax",@progbits
	.globl check_game_code_lock
	.type check_game_code_lock,@function
check_game_code_lock:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + mutex]
	vmovaps xmmword ptr [rbp - 48], xmm0
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, dword ptr [rip + pid]
	.byte 0x67,0xe8,0xc1,0xf8,0xfe,0xff
	lea rcx, [rip + data_aba050]
	lea r15, [rip + read_kernel_memory]
	lea rsi, [rbp - 48]
	mov edx, 16
	mov rcx, qword ptr [rcx]
	lea r14, [rax + rcx - 12]
	mov rdi, r14
	call r15
	lea rsi, [rbp - 64]
	mov edx, 16
	mov rdi, r14
	mov ebx, eax
	mov dword ptr [rip + is_direct_write_usable], 0
	call r15
	mov ecx, 1
	test eax, eax
	jne .L137d3
	mov eax, dword ptr [rbp - 52]
	cmp eax, dword ptr [rip + pid]
	jne .L137d3
	xor ecx, ecx
	cmp dword ptr [rip + is_direct_write_usable], 0
	jne .L137d3
	mov eax, dword ptr [rbp - 64]
	mov edx, dword ptr [rbp - 56]
	xor ecx, ecx
	xor edx, 1
	and eax, 8192
	or eax, edx
	setne cl
.L137d3:
	lea rdi, [rip + mutex]
	mov dword ptr [rip + is_direct_write_usable], ecx
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	lea rdi, [rip + aThisCopySCodeI]
	xor eax, eax
	mov byte ptr [rip + is_game_code_locked], 1
	call log_printf
	cmp dword ptr [rip + is_direct_write_usable], 0
	mov esi, dword ptr [rbp - 48]
	mov edx, dword ptr [rbp - 40]
	mov ecx, dword ptr [rbp - 36]
	lea rax, [rip + byte_a816a4]
	lea r9, [rip + aNotAsOnOlderFi]
	lea rdi, [rip + aTheGameSRecord]
	mov r8d, ebx
	cmove r9, rax
	xor eax, eax
	call log_printf
	add rsp, 40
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
	.size check_game_code_lock, . - check_game_code_lock
.endif

// Asks for the game's process information and takes the title id from it.
.ifndef FROM_C_read_game_title_id
	.section .text.read_game_title_id,"ax",@progbits
	.globl read_game_title_id
	.type read_game_title_id,@function
read_game_title_id:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 528
	mov rbx, rdi
	.byte 0x67,0xe8,0x05,0xe8,0xfe,0xff
	cmp eax, 335544320
	jb .L139a3
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + mutex]
	mov byte ptr [rbx + 16], 0
	vmovups xmmword ptr [rbx], xmm0
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, dword ptr [rip + pid]
	.byte 0x67,0xe8,0x95,0xf7,0xfe,0xff
	test rax, rax
	je .L13af0
	add rax, 1088
	lea rsi, [rbp - 560]
	mov edx, 512
	mov rdi, rax
	.byte 0x67,0xe8,0x41,0xf5,0xfe,0xff
	lea rdi, [rip + mutex]
	mov r14d, eax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov eax, 4294967295
	test r14d, r14d
	jne .L13b02
	xor ecx, ecx
	jmp .L138f0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L138e0:
	inc rcx
	cmp rcx, 504
	je .L13b02
.L138f0:
	movzx edx, byte ptr [rbp + rcx - 560]
	add dl, -65
	cmp dl, 25
	ja .L138e0
	movzx edx, byte ptr [rbp + rcx - 559]
	add dl, -65
	cmp dl, 25
	ja .L138e0
	movzx edx, byte ptr [rbp + rcx - 558]
	add dl, -65
	cmp dl, 25
	ja .L138e0
	movzx edx, byte ptr [rbp + rcx - 557]
	add dl, -65
	cmp dl, 25
	ja .L138e0
	movzx edx, byte ptr [rbp + rcx - 556]
	add dl, -48
	cmp dl, 9
	ja .L138e0
	movzx edx, byte ptr [rbp + rcx - 555]
	add dl, -48
	cmp dl, 9
	ja .L138e0
	movzx edx, byte ptr [rbp + rcx - 554]
	add dl, -48
	cmp dl, 9
	ja .L138e0
	movzx edx, byte ptr [rbp + rcx - 553]
	add dl, -48
	cmp dl, 9
	ja .L138e0
	movzx edx, byte ptr [rbp + rcx - 552]
	add dl, -48
	cmp dl, 9
	ja .L138e0
	movzx eax, byte ptr [rbp + rcx - 552]
	mov byte ptr [rbx + 8], al
	mov rax, qword ptr [rbp + rcx - 560]
	mov qword ptr [rbx], rax
	jmp .L13ae3
.L139a3:
	mov eax, dword ptr [rip + pid]
	mov r15, qword ptr [rip + write_ptr]
	movabs rcx, -4780008007261307956
	mov r12d, 12
	lea r14, [rbp - 560]
	mov qword ptr [rbp - 560], rcx
	mov dword ptr [rbp - 552], 4
	mov dword ptr [rbp - 36], eax
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L139e0:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r12d
	mov rsi, r14
	call r15
	test eax, eax
	jle .L13ae7
	mov ecx, eax
	and ecx, 2147483647
	add r14, rcx
	sub r12d, eax
	jne .L139e0
	mov r12d, 4
	lea r14, [rbp - 36]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13a20:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r12d
	mov rsi, r14
	call r15
	test eax, eax
	jle .L13ae7
	mov ecx, eax
	and ecx, 2147483647
	add r14, rcx
	sub r12d, eax
	jne .L13a20
	mov r15, qword ptr [rip + read_ptr]
	mov r12d, 4
	lea r14, [rbp - 560]
	mov dword ptr [rbp - 560], 0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13a70:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r12d
	mov rsi, r14
	call r15
	test eax, eax
	jle .L13ae7
	mov ecx, eax
	and ecx, 2147483647
	add r14, rcx
	sub r12d, eax
	jne .L13a70
	mov eax, 4294967295
	xor ecx, ecx
	cmp ecx, dword ptr [rbp - 560]
	jno .L13b02
	mov r12d, 188
	lea r14, [rbp - 560]
	nop
.L13ab0:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r12d
	mov rsi, r14
	call r15
	test eax, eax
	jle .L13ae7
	mov ecx, eax
	and ecx, 2147483647
	add r14, rcx
	sub r12d, eax
	jne .L13ab0
	vmovups xmm0, xmmword ptr [rbp - 452]
	vmovups xmmword ptr [rbx], xmm0
	mov byte ptr [rbx + 16], 0
.L13ae3:
	xor eax, eax
	jmp .L13b02
.L13ae7:
	mov byte ptr [rip + is_ps5debug_broken], 1
	jmp .L13afd
.L13af0:
	lea rdi, [rip + mutex]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
.L13afd:
	mov eax, 4294967295
.L13b02:
	add rsp, 528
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
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size read_game_title_id, . - read_game_title_id
.endif

// Asks the debugger for the game's memory maps and returns the one holding an address.
.ifndef FROM_C_find_game_memory_map
	.section .text.find_game_memory_map,"ax",@progbits
	.globl find_game_memory_map
	.type find_game_memory_map,@function
find_game_memory_map:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	cmp dword ptr [rip + is_game_image_low], 0
	vxorps xmm0, xmm0, xmm0
	mov rbx, rcx
	mov r15, rsi
	mov dword ptr [rbp - 52], edi
	mov byte ptr [rbp - 44], 0
	mov byte ptr [rbp - 80], 0
	vmovups ymmword ptr [rbp - 112], ymm0
	je .L13ec8
	mov r14, qword ptr [rip + write_ptr]
	movabs rax, -4780008033031111732
	mov r13d, 12
	lea r12, [rbp - 112]
	mov qword ptr [rbp - 128], rdx
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 112], rax
	mov dword ptr [rbp - 104], 4
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L13de0:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r13d
	mov rsi, r12
	vzeroupper
	call r14
	test eax, eax
	jle .L1403d
	mov ecx, eax
	and ecx, 2147483647
	add r12, rcx
	sub r13d, eax
	jne .L13de0
	mov r13d, 4
	lea r12, [rbp - 52]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13e20:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r13d
	mov rsi, r12
	call r14
	test eax, eax
	jle .L1403d
	mov ecx, eax
	and ecx, 2147483647
	add r12, rcx
	sub r13d, eax
	jne .L13e20
	mov r14, qword ptr [rip + read_ptr]
	mov r13d, 4
	lea r12, [rbp - 112]
	mov dword ptr [rbp - 112], 0
	nop
.L13e60:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r13d
	mov rsi, r12
	call r14
	test eax, eax
	jle .L1403d
	mov ecx, eax
	and ecx, 2147483647
	add r12, rcx
	sub r13d, eax
	jne .L13e60
	mov r12d, 4294967295
	xor eax, eax
	cmp eax, dword ptr [rbp - 112]
	jno .L1404a
	lea rdi, [rbp - 44]
	mov esi, 4
	call read_debugger_bytes
	test eax, eax
	jne .L1404a
	mov eax, dword ptr [rbp - 44]
	cmp eax, 200000
	jbe .L13f84
	mov byte ptr [rip + is_ps5debug_broken], 1
	jmp .L1404a
.L13ec8:
	lea rdi, [rip + mutex]
	mov r14, rdx
	vzeroupper
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, dword ptr [rip + pid]
	mov rsi, r15
	.byte 0x67,0xe8,0x86,0xf9,0xfe,0xff
	test rax, rax
	je .L13f36
	lea rdi, [rax + 100]
	lea rsi, [rbp - 44]
	mov edx, 1
	mov r15, rax
	.byte 0x67,0xe8,0xeb,0xee,0xfe,0xff
	mov r12d, 4294967295
	test eax, eax
	jne .L13f39
	add r15, 336
	lea rsi, [rbp - 112]
	mov edx, 32
	mov rdi, r15
	.byte 0x67,0xe8,0xc8,0xee,0xfe,0xff
	xor ecx, ecx
	neg eax
	setae cl
	lea r12d, [rcx + rcx - 1]
	jmp .L13f39
.L13f36:
	xor r12d, r12d
.L13f39:
	lea rdi, [rip + mutex]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	test r14, r14
	je .L13f57
	test r12d, r12d
	jle .L13f57
	movzx eax, byte ptr [rbp - 44]
	mov dword ptr [r14], eax
.L13f57:
	test rbx, rbx
	je .L1404a
	test r12d, r12d
	jle .L1404a
	movzx eax, byte ptr [rbp - 80]
	mov r12d, 1
	mov byte ptr [rbx + 32], al
	vmovups ymm0, ymmword ptr [rbp - 112]
	vmovups ymmword ptr [rbx], ymm0
	jmp .L1404a
.L13f84:
	xor r12d, r12d
	test eax, eax
	je .L1404a
	lea r13, [rbp - 112]
	xor edx, edx
	mov qword ptr [rbp - 120], rbx
.L13f99:
	mov ebx, 58
	mov dword ptr [rbp - 48], edx
.L13fa1:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, ebx
	mov rsi, r13
	vzeroupper
	call r14
	test eax, eax
	jle .L1403d
	mov ecx, eax
	and ecx, 2147483647
	add r13, rcx
	sub ebx, eax
	jne .L13fa1
	mov rbx, qword ptr [rbp - 120]
	test r12d, r12d
	jne .L14029
	mov edx, dword ptr [rbp - 48]
	lea r13, [rbp - 112]
	cmp r15, qword ptr [rbp - 80]
	jb .L14030
	cmp r15, qword ptr [rbp - 72]
	jae .L14030
	movzx esi, byte ptr [rbp - 108]
	mov eax, dword ptr [rbp - 112]
	mov ecx, 2020958504
	xor eax, ecx
	xor esi, 41
	or esi, eax
	je .L14024
	mov rcx, qword ptr [rbp - 128]
	test rcx, rcx
	je .L1400a
	movzx eax, word ptr [rbp - 56]
	mov dword ptr [rcx], eax
.L1400a:
	mov r12d, 1
	test rbx, rbx
	je .L14030
	vmovups ymm0, ymmword ptr [rbp - 112]
	vmovups ymmword ptr [rbx], ymm0
	mov byte ptr [rbx + 32], 0
	jmp .L14030
.L14024:
	xor r12d, r12d
	jmp .L14030
.L14029:
	mov edx, dword ptr [rbp - 48]
	lea r13, [rbp - 112]
.L14030:
	inc edx
	cmp edx, dword ptr [rbp - 44]
	jb .L13f99
	jmp .L1404a
.L1403d:
	mov byte ptr [rip + is_ps5debug_broken], 1
	mov r12d, 4294967295
.L1404a:
	mov eax, r12d
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	int3
	.size find_game_memory_map, . - find_game_memory_map
.endif

// Walks the game's HUD Flash movies and returns the one with enough children.
.ifndef FROM_C_find_hud_movie_object
	.section .text.find_hud_movie_object,"ax",@progbits
	.globl find_hud_movie_object
	.type find_hud_movie_object,@function
find_hud_movie_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov esi, 246871248
	add rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 192]
	mov ecx, 8
	mov qword ptr [rbp - 192], 0
	call read_game_memory
	mov rbx, qword ptr [rbp - 192]
	test rbx, rbx
	je .L14a9c
	mov edi, dword ptr [rip + pid]
	lea rsi, [rbx + 28]
	lea rdx, [rbp - 56]
	mov ecx, 4
	mov dword ptr [rbp - 56], 0
	call read_game_memory
	mov edi, dword ptr [rip + pid]
	add rbx, 32
	lea rdx, [rbp - 192]
	mov ecx, 8
	mov qword ptr [rbp - 192], 0
	mov rsi, rbx
	call read_game_memory
	cmp dword ptr [rbp - 56], 0
	je .L14a92
	mov rbx, qword ptr [rbp - 192]
	lea r14, [rbp - 192]
	xor r13d, r13d
	mov qword ptr [rbp - 64], 0
	mov dword ptr [rbp - 52], 0
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14820:
	mov r15d, dword ptr [rip + pid]
	mov rsi, rbx
	mov rdx, r14
	mov ecx, 8
	mov qword ptr [rbp - 192], 0
	mov edi, r15d
	call read_game_memory
	mov rsi, qword ptr [rbp - 192]
	mov eax, 4936
	mov edi, r15d
	mov rdx, r14
	mov ecx, 8
	mov qword ptr [rbp - 192], 0
	add rsi, rax
	call read_game_memory
	mov r12, qword ptr [rbp - 192]
	test r12, r12
	je .L14a60
	mov edi, dword ptr [rip + pid]
	lea rsi, [r12 + 192]
	mov rdx, r14
	mov ecx, 8
	mov qword ptr [rbp - 192], 0
	call read_game_memory
	mov r15, qword ptr [rbp - 192]
	test r15, r15
	je .L14a60
	mov edi, dword ptr [rip + pid]
	lea rsi, [r15 + 72]
	mov rdx, r14
	mov ecx, 8
	mov qword ptr [rbp - 192], 0
	call read_game_memory
	mov rsi, qword ptr [rbp - 192]
	test rsi, rsi
	je .L14a60
	mov r14d, dword ptr [rip + pid]
	vxorps xmm0, xmm0, xmm0
	add rsi, 104
	lea rdx, [rbp - 48]
	mov ecx, 8
	mov qword ptr [rbp - 48], 0
	vmovups ymmword ptr [rbp - 96], ymm0
	vmovups ymmword ptr [rbp - 128], ymm0
	vmovups ymmword ptr [rbp - 160], ymm0
	vmovups ymmword ptr [rbp - 192], ymm0
	mov edi, r14d
	vzeroupper
	call read_game_memory
	mov rsi, qword ptr [rbp - 48]
	mov edi, r14d
	lea r14, [rbp - 192]
	mov ecx, 128
	mov rdx, r14
	call read_game_memory
	test eax, eax
	jne .L14a60
	mov rdi, r14
	lea rsi, [rip + a824569]
	mov byte ptr [rbp - 65], 0
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L14a60
	mov r14d, dword ptr [rip + pid]
	lea rsi, [r15 + 88]
	lea rdx, [rbp - 48]
	mov ecx, 8
	mov qword ptr [rbp - 48], 0
	mov edi, r14d
	call read_game_memory
	mov rsi, qword ptr [rbp - 48]
	mov eax, 216
	mov edi, r14d
	lea r14, [rbp - 48]
	mov ecx, 8
	mov qword ptr [rbp - 48], 0
	mov rdx, r14
	add rsi, rax
	call read_game_memory
	mov rsi, qword ptr [rbp - 48]
	xor r8d, r8d
	test rsi, rsi
	je .L14a11
	mov edi, dword ptr [rip + pid]
	mov rdx, r14
	mov ecx, 8
	mov qword ptr [rbp - 48], 0
	call read_game_memory
	mov rsi, qword ptr [rbp - 48]
	xor r8d, r8d
	test rsi, rsi
	je .L14a11
	mov edi, dword ptr [rip + pid]
	add rsi, 224
	mov rdx, r14
	mov ecx, 8
	mov qword ptr [rbp - 48], 0
	call read_game_memory
	mov r8d, dword ptr [rbp - 48]
.L14a11:
	cmp byte ptr [rip + is_hud_search_logged], 1
	lea r14, [rbp - 192]
	jne .L14a3e
	mov rcx, r15
	lea rdi, [rip + aHudCopyUHolder]
	mov esi, r13d
	mov rdx, r12
	xor eax, eax
	mov r15d, r8d
	call log_printf
	mov r8d, r15d
.L14a3e:
	mov eax, dword ptr [rbp - 52]
	mov rcx, qword ptr [rbp - 64]
	cmp r8d, eax
	cmova eax, r8d
	cmovae rcx, r12
	mov dword ptr [rbp - 52], eax
	mov qword ptr [rbp - 64], rcx
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14a60:
	mov ecx, dword ptr [rbp - 56]
	lea rax, [r13 + 1]
	cmp rax, rcx
	jae .L14a7d
	add rbx, 8
	cmp r13, 63
	mov r13, rax
	jb .L14820
.L14a7d:
	mov ecx, dword ptr [rbp - 52]
	xor eax, eax
	cmp ecx, 10
	mov dword ptr [rip + hud_movie_child_count], ecx
	cmovae rax, qword ptr [rbp - 64]
	jmp .L14a9e
.L14a92:
	mov dword ptr [rip + hud_movie_child_count], 0
.L14a9c:
	xor eax, eax
.L14a9e:
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_hud_movie_object, . - find_hud_movie_object
.endif

// Reads bytes from the game's process, refusing execute only ranges.
.ifndef FROM_C_read_game_memory
	.section .text.read_game_memory,"ax",@progbits
	.globl read_game_memory
	.type read_game_memory,@function
read_game_memory:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	cmp dword ptr [rip + is_game_image_low], 0
	mov ebx, ecx
	mov r15, rdx
	mov r14, rsi
	je .L14be3
	mov r12, qword ptr [rip + write_ptr]
	mov dword ptr [rbp - 68], edi
	mov qword ptr [rbp - 64], r14
	movabs rax, -4780008041621046324
	mov r13d, 12
	lea r14, [rbp - 52]
	mov dword ptr [rbp - 56], ebx
	mov qword ptr [rbp - 52], rax
	mov dword ptr [rbp - 44], 16
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14b10:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r13d
	mov rsi, r14
	call r12
	test eax, eax
	jle .L14bd2
	mov ecx, eax
	and ecx, 2147483647
	add r14, rcx
	sub r13d, eax
	jne .L14b10
	mov r13d, 16
	lea r14, [rbp - 68]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14b50:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r13d
	mov rsi, r14
	call r12
	test eax, eax
	jle .L14bd2
	mov ecx, eax
	and ecx, 2147483647
	add r14, rcx
	sub r13d, eax
	jne .L14b50
	mov r13, qword ptr [rip + read_ptr]
	mov r12d, 4
	lea r14, [rbp - 52]
	mov dword ptr [rbp - 52], 0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L14b90:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r12d
	mov rsi, r14
	call r13
	test eax, eax
	jle .L14bd2
	mov ecx, eax
	and ecx, 2147483647
	add r14, rcx
	sub r12d, eax
	jne .L14b90
	mov eax, 4294967295
	xor ecx, ecx
	cmp ecx, dword ptr [rbp - 52]
	jno .L14d92
	mov rdi, r15
	mov esi, ebx
	call read_debugger_bytes
	jmp .L14d92
.L14bd2:
	mov byte ptr [rip + is_ps5debug_broken], 1
	mov eax, 4294967295
	jmp .L14d92
.L14be3:
	lea rdi, [rip + mutex]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	movabs rax, 34359738368
	mov r12d, ebx
	lea rcx, [rax + 16384]
	lea r13, [r14 + r12]
	cmp r14, rcx
	setae cl
	cmp r13, rax
	setbe al
	or al, cl
	jne .L14c25
	.byte 0x67,0xe8,0x42,0xd4,0xfe,0xff
	cmp eax, 335544319
	ja .L14c56
.L14c25:
	cmp dword ptr [rip + is_game_image_low], 0
	jne .L14cbb
	mov rax, qword ptr [rip + game_image_base]
	lea rcx, [rax + 154583040]
	cmp r14, rcx
	setae cl
	add rax, 4194304
	cmp r13, rax
	setbe al
	or al, cl
	jne .L14cbb
.L14c56:
	mov eax, dword ptr [rip + memory_access_log_index]
	test rax, rax
	je .L14d46
	lea edx, [rax - 1]
	mov esi, 63
	cmp edx, 63
	cmovb esi, edx
	cmp eax, 4
	jae .L14ce8
	xor ecx, ecx
.L14c7a:
	mov esi, edx
	mov edx, 63
	lea rdi, [rip + memory_access_address_log]
	cmp rsi, 63
	cmovb rdx, rsi
	xor esi, esi
	sub rdx, rcx
	shl ecx, 3
	inc rdx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L14ca0:
	lea r8, [rcx + 8*rsi]
	cmp qword ptr [rdi + r8], r14
	je .L14d77
	inc rsi
	cmp rdx, rsi
	jne .L14ca0
	jmp .L14d3b
.L14cbb:
	mov rdi, r15
	xor esi, esi
	mov rdx, r12
	call qword ptr [rip + memset_ptr]
	mov edi, dword ptr [rip + pid]
	mov rsi, r14
	mov rdx, r15
	mov rcx, r12
	.byte 0x67,0xe8,0x12,0x1d,0xff,0xff
	neg eax
	sbb r8d, r8d
	jmp .L14d7d
.L14ce8:
	inc esi
	vmovq xmm0, r14
	xor r8d, r8d
	lea r9, [rip + memory_access_address_log]
	mov edi, esi
	mov ecx, esi
	shr edi, 2
	and ecx, 124
	shl rdi, 5
	vpbroadcastq ymm0, xmm0
	add rdi, -32
.L14d10:
	vpcmpeqq ymm1, ymm0, ymmword ptr [r8 + r9]
	vmovmskpd r10d, ymm1
	test r10d, r10d
	jne .L14d28
	cmp rdi, r8
	lea r8, [r8 + 32]
	jne .L14d10
.L14d28:
	mov r8d, 4294967295
	test r10b, r10b
	jne .L14d7d
	cmp ecx, esi
	jne .L14c7a
.L14d3b:
	mov r8d, 4294967295
	cmp eax, 63
	ja .L14d7d
.L14d46:
	lea ecx, [rax + 1]
	lea rdi, [rip + aGuardS0xLxUByt]
	lea rsi, [rip + aReadOf]
	mov rdx, r14
	mov dword ptr [rip + memory_access_log_index], ecx
	lea rcx, [rip + memory_access_address_log]
	mov qword ptr [rcx + 8*rax], r14
	mov ecx, ebx
	xor eax, eax
	vzeroupper
	call log_printf
.L14d77:
	mov r8d, 4294967295
.L14d7d:
	lea rdi, [rip + mutex]
	mov ebx, r8d
	vzeroupper
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov eax, ebx
.L14d92:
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
	int3
	.size read_game_memory, . - read_game_memory
.endif

// Looks up a symbol NID in one of the game's modules.
.ifndef FROM_C_resolve_game_symbol
	.section .text.resolve_game_symbol,"ax",@progbits
	.globl resolve_game_symbol
	.type resolve_game_symbol,@function
resolve_game_symbol:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, dword ptr [rip + pid]
	mov esi, 1
	mov rdx, rbx
	.byte 0x67,0xe8,0x13,0xe2,0xfe,0xff
	test rax, rax
	je .L15239
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L15239:
	mov edi, dword ptr [rip + pid]
	mov esi, 8193
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp resolve_nid_in_process
	nop
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size resolve_game_symbol, . - resolve_game_symbol
.endif

// Sends the debugger request that allocates memory in the game.
.ifndef FROM_C_allocate_game_memory
	.section .text.allocate_game_memory,"ax",@progbits
	.globl allocate_game_memory
	.type allocate_game_memory,@function
allocate_game_memory:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov r14, qword ptr [rip + write_ptr]
	movabs rax, -4780007990081438772
	mov r15d, 12
	lea rbx, [rbp - 48]
	mov dword ptr [rbp - 64], edi
	mov qword ptr [rbp - 60], rsi
	mov dword ptr [rbp - 52], edx
	mov qword ptr [rbp - 48], rax
	mov dword ptr [rbp - 40], 16
	nop
.L164b0:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r15d
	mov rsi, rbx
	call r14
	test eax, eax
	jle .L1655e
	mov ecx, eax
	and ecx, 2147483647
	add rbx, rcx
	sub r15d, eax
	jne .L164b0
	mov r15d, 16
	lea rbx, [rbp - 64]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L164f0:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r15d
	mov rsi, rbx
	call r14
	test eax, eax
	jle .L1655e
	mov ecx, eax
	and ecx, 2147483647
	add rbx, rcx
	sub r15d, eax
	jne .L164f0
	mov r14, qword ptr [rip + read_ptr]
	mov r15d, 4
	lea rbx, [rbp - 48]
	mov dword ptr [rbp - 48], 0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L16530:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r15d
	mov rsi, rbx
	call r14
	test eax, eax
	jle .L16574
	mov ecx, eax
	and ecx, 2147483647
	add rbx, rcx
	sub r15d, eax
	jne .L16530
	xor eax, eax
	cmp eax, dword ptr [rbp - 48]
	seto r15b
	jmp .L1657e
.L1655e:
	mov byte ptr [rip + is_ps5debug_broken], 1
.L16565:
	xor eax, eax
.L16567:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L16574:
	mov byte ptr [rip + is_ps5debug_broken], 1
	xor r15d, r15d
.L1657e:
	mov r12d, 8
	lea rbx, [rbp - 48]
	mov qword ptr [rbp - 48], 0
.L16590:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r12d
	mov rsi, rbx
	call r14
	test eax, eax
	jle .L165ba
	mov ecx, eax
	and ecx, 2147483647
	add rbx, rcx
	sub r12d, eax
	jne .L16590
	test r15b, r15b
	je .L16565
	jmp .L165c6
.L165ba:
	mov byte ptr [rip + is_ps5debug_broken], 1
	test r15b, r15b
	je .L16565
.L165c6:
	mov rax, qword ptr [rbp - 48]
	jmp .L16567
	int3
	int3
	int3
	int3
	.size allocate_game_memory, . - allocate_game_memory
.endif

// Changes the access rights of a memory range in the game.
.ifndef FROM_C_set_game_memory_protection
	.section .text.set_game_memory_protection,"ax",@progbits
	.globl set_game_memory_protection
	.type set_game_memory_protection,@function
set_game_memory_protection:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	cmp dword ptr [rip + is_game_image_low], 0
	je .L1672a
	mov r13, qword ptr [rip + write_ptr]
	mov r15, qword ptr [rip + read_ptr]
	mov dword ptr [rbp - 72], edi
	mov qword ptr [rbp - 68], rsi
	mov dword ptr [rbp - 60], edx
	mov dword ptr [rbp - 56], ecx
	xor r14d, r14d
	movabs rbx, -4780008015851242548
	lea rcx, [rbp - 52]
.L1661a:
	mov qword ptr [rbp - 52], rbx
	mov r12d, 12
	mov rbx, rcx
	mov dword ptr [rbp - 44], 20
	.byte 0x66,0x90
.L16630:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r12d
	mov rsi, rbx
	call r13
	test eax, eax
	jle .L1671c
	mov ecx, eax
	and ecx, 2147483647
	add rbx, rcx
	sub r12d, eax
	jne .L16630
	mov r12d, 20
	lea rbx, [rbp - 72]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16670:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r12d
	mov rsi, rbx
	call r13
	test eax, eax
	jle .L1671c
	mov ecx, eax
	and ecx, 2147483647
	add rbx, rcx
	sub r12d, eax
	jne .L16670
	mov r12d, 4
	lea rbx, [rbp - 52]
	mov dword ptr [rbp - 52], 0
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L166b0:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r12d
	mov rsi, rbx
	call r15
	test eax, eax
	jle .L1671c
	mov ecx, eax
	and ecx, 2147483647
	add rbx, rcx
	sub r12d, eax
	jne .L166b0
	xor eax, eax
	movabs rbx, -4780008015851242548
	cmp eax, dword ptr [rbp - 52]
	jo .L16769
	cmp byte ptr [rip + is_ps5debug_broken], 0
	mov eax, 4294967295
	jne .L16769
	mov edi, 3000
	call qword ptr [rip + usleep_ptr]
	lea rcx, [rbp - 52]
	mov eax, 4294967295
	inc r14d
	cmp r14d, 300
	jne .L1661a
	jmp .L16769
.L1671c:
	mov byte ptr [rip + is_ps5debug_broken], 1
	mov eax, 4294967295
	jmp .L16769
.L1672a:
	lea rbx, [rip + mutex]
	mov r14d, ecx
	mov r15, rsi
	mov r12d, edx
	mov rdi, rbx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, dword ptr [rip + pid]
	mov edx, r12d
	mov rsi, r15
	mov ecx, r14d
	.byte 0x67,0xe8,0x28,0xd2,0xfe,0xff
	mov rdi, rbx
	mov r14d, eax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	neg r14d
	sbb eax, eax
.L16769:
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
	.size set_game_memory_protection, . - set_game_memory_protection
.endif

// Sends the debugger request that frees memory in the game.
.ifndef FROM_C_free_game_memory
	.section .text.free_game_memory,"ax",@progbits
	.globl free_game_memory
	.type free_game_memory,@function
free_game_memory:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov r14, qword ptr [rip + write_ptr]
	movabs rax, -4780007998671373364
	mov r15d, 12
	lea rbx, [rbp - 36]
	mov dword ptr [rbp - 52], edi
	mov qword ptr [rbp - 48], rsi
	mov dword ptr [rbp - 40], edx
	mov qword ptr [rbp - 36], rax
	mov dword ptr [rbp - 28], 16
	nop dword ptr [rax]
.L167c0:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r15d
	mov rsi, rbx
	call r14
	test eax, eax
	jle .L16865
	mov ecx, eax
	and ecx, 2147483647
	add rbx, rcx
	sub r15d, eax
	jne .L167c0
	mov r15d, 16
	lea rbx, [rbp - 52]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16800:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r15d
	mov rsi, rbx
	call r14
	test eax, eax
	jle .L16865
	mov ecx, eax
	and ecx, 2147483647
	add rbx, rcx
	sub r15d, eax
	jne .L16800
	mov r15, qword ptr [rip + read_ptr]
	mov r14d, 4
	lea rbx, [rbp - 36]
	mov dword ptr [rbp - 36], 0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L16840:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r14d
	mov rsi, rbx
	call r15
	test eax, eax
	jle .L16865
	mov ecx, eax
	and ecx, 2147483647
	add rbx, rcx
	sub r14d, eax
	jne .L16840
	jmp .L1686c
.L16865:
	mov byte ptr [rip + is_ps5debug_broken], 1
.L1686c:
	add rsp, 40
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
	.size free_game_memory, . - free_game_memory
.endif

// Writes bytes into the game's process, refusing execute only ranges.
.ifndef FROM_C_write_game_memory
	.section .text.write_game_memory,"ax",@progbits
	.globl write_game_memory
	.type write_game_memory,@function
write_game_memory:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1096
	cmp dword ptr [rip + is_game_image_low], 0
	mov r14d, ecx
	mov r15, rdx
	mov rbx, rsi
	je .L1717a
	test r14d, r14d
	je .L1725b
	movabs rcx, -4780008037326079028
	lea r12, [rbp - 52]
	mov dword ptr [rbp - 60], edi
.L16fd4:
	mov eax, ebx
	mov edx, 4096
	mov r13d, 12
	mov dword ptr [rbp - 1128], edi
	mov qword ptr [rbp - 52], rcx
	mov qword ptr [rbp - 1124], rbx
	mov dword ptr [rbp - 44], 16
	and eax, 4095
	sub edx, eax
	cmp edx, r14d
	cmovae edx, r14d
	mov dword ptr [rbp - 56], edx
	mov dword ptr [rbp - 1116], edx
.L17010:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r13d
	mov rsi, r12
	call qword ptr [rip + write_ptr]
	test eax, eax
	jle .L17169
	mov ecx, eax
	and ecx, 2147483647
	add r12, rcx
	sub r13d, eax
	jne .L17010
	mov r13d, 16
	lea r12, [rbp - 1128]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L17050:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r13d
	mov rsi, r12
	call qword ptr [rip + write_ptr]
	test eax, eax
	jle .L17169
	mov ecx, eax
	and ecx, 2147483647
	add r12, rcx
	sub r13d, eax
	jne .L17050
	mov r13d, 4
	lea r12, [rbp - 52]
	mov dword ptr [rbp - 52], 0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L17090:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r13d
	mov rsi, r12
	call qword ptr [rip + read_ptr]
	test eax, eax
	jle .L17169
	mov ecx, eax
	and ecx, 2147483647
	add r12, rcx
	sub r13d, eax
	jne .L17090
	xor eax, eax
	cmp eax, dword ptr [rbp - 52]
	jno .L17170
	mov r13d, dword ptr [rbp - 56]
	mov r12, r15
	.byte 0x0f,0x1f,0x40,0x00
.L170d0:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r13d
	mov rsi, r12
	call qword ptr [rip + write_ptr]
	test eax, eax
	.byte 0x0f,0x8e,0x7f,0x00,0x00,0x00
	mov ecx, eax
	and ecx, 2147483647
	add r12, rcx
	sub r13d, eax
	jne .L170d0
	mov r13d, 4
	lea r12, [rbp - 52]
	mov dword ptr [rbp - 52], 0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L17110:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r13d
	mov rsi, r12
	call qword ptr [rip + read_ptr]
	test eax, eax
	jle .L17169
	mov ecx, eax
	and ecx, 2147483647
	add r12, rcx
	sub r13d, eax
	jne .L17110
	xor eax, eax
	cmp eax, dword ptr [rbp - 52]
	jno .L17170
	mov ecx, dword ptr [rbp - 56]
	mov edi, dword ptr [rbp - 60]
	lea r12, [rbp - 52]
	mov eax, ecx
	add rbx, rax
	add r15, rax
	xor eax, eax
	sub r14d, ecx
	movabs rcx, -4780008037326079028
	jne .L16fd4
	jmp .L17373
.L17169:
	mov byte ptr [rip + is_ps5debug_broken], 1
.L17170:
	mov eax, 4294967295
	jmp .L17373
.L1717a:
	lea rdi, [rip + mutex]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	movabs rax, 34359738368
	mov r12d, r14d
	lea rcx, [rax + 16384]
	cmp rbx, rcx
	setae cl
	add r12, rbx
	cmp r12, rax
	setbe al
	or al, cl
	jne .L171bb
	.byte 0x67,0xe8,0xac,0xae,0xfe,0xff
	cmp eax, 335544319
	ja .L171ec
.L171bb:
	cmp dword ptr [rip + is_game_image_low], 0
	jne .L17262
	mov rax, qword ptr [rip + game_image_base]
	lea rcx, [rax + 154583040]
	cmp rbx, rcx
	setae cl
	add rax, 4194304
	cmp r12, rax
	setbe al
	or al, cl
	jne .L17262
.L171ec:
	mov eax, dword ptr [rip + memory_access_log_index]
	test rax, rax
	je .L17326
	lea edx, [rax - 1]
	mov esi, 63
	cmp edx, 63
	cmovb esi, edx
	cmp eax, 4
	jae .L172c6
	xor ecx, ecx
.L17214:
	mov esi, edx
	mov edx, 63
	lea rdi, [rip + memory_access_address_log]
	cmp rsi, 63
	cmovb rdx, rsi
	xor esi, esi
	sub rdx, rcx
	shl ecx, 3
	inc rdx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L17240:
	lea r8, [rcx + 8*rsi]
	cmp qword ptr [rdi + r8], rbx
	je .L17358
	inc rsi
	cmp rdx, rsi
	jne .L17240
	jmp .L1731b
.L1725b:
	xor eax, eax
	jmp .L17373
.L17262:
	cmp byte ptr [rip + is_game_code_locked], 1
	mov r8d, 4294967295
	jne .L1735e
	lea r12, [rbp - 1128]
	mov edx, 1064
	xor esi, esi
	mov rdi, r12
	call qword ptr [rip + memset_ptr]
	.byte 0x0f,0x1f,0x40,0x00
.L17290:
	mov r13d, r14d
	test r14d, r14d
	je .L172bb
	mov rdi, rbx
	mov rsi, r15
	mov edx, r13d
	mov rcx, r12
	call write_game_memory_direct
	mov ecx, eax
	mov r14d, r13d
	add rbx, rcx
	add r15, rcx
	sub r14d, eax
	test eax, eax
	jg .L17290
.L172bb:
	neg r13d
	sbb r8d, r8d
	jmp .L1735e
.L172c6:
	inc esi
	vmovq xmm0, rbx
	xor r8d, r8d
	lea r9, [rip + memory_access_address_log]
	mov edi, esi
	mov ecx, esi
	shr edi, 2
	and ecx, 124
	shl rdi, 5
	vpbroadcastq ymm0, xmm0
	add rdi, -32
	.byte 0x66,0x90
.L172f0:
	vpcmpeqq ymm1, ymm0, ymmword ptr [r8 + r9]
	vmovmskpd r10d, ymm1
	test r10d, r10d
	jne .L17308
	cmp rdi, r8
	lea r8, [r8 + 32]
	jne .L172f0
.L17308:
	mov r8d, 4294967295
	test r10b, r10b
	jne .L1735e
	cmp ecx, esi
	jne .L17214
.L1731b:
	mov r8d, 4294967295
	cmp eax, 63
	ja .L1735e
.L17326:
	lea ecx, [rax + 1]
	lea rdi, [rip + aGuardS0xLxUByt]
	lea rsi, [rip + aWriteTo]
	mov rdx, rbx
	mov dword ptr [rip + memory_access_log_index], ecx
	lea rcx, [rip + memory_access_address_log]
	mov qword ptr [rcx + 8*rax], rbx
	mov ecx, r14d
	xor eax, eax
	vzeroupper
	call log_printf
.L17358:
	mov r8d, 4294967295
.L1735e:
	lea rdi, [rip + mutex]
	mov ebx, r8d
	vzeroupper
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov eax, ebx
.L17373:
	add rsp, 1096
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
	.size write_game_memory, . - write_game_memory
.endif

// Checks once a second whether the game process is gone three times in a row.
.ifndef FROM_C_is_game_closed
	.section .text.is_game_closed,"ax",@progbits
	.globl is_game_closed
	.type is_game_closed,@function
is_game_closed:
	xor eax, eax
	cmp rdi, qword ptr [rip + game_process_long_4439ef0]
	jb .L23c7d
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	add rdi, 1000
	xor ebx, ebx
	mov qword ptr [rip + game_process_long_4439ef0], rdi
	xor edi, edi
	call find_game_process_id
	mov ecx, dword ptr [rip + game_process_int_4439ef8]
	mov edx, 3
	inc ecx
	test eax, eax
	cmovle edx, ecx
	cmp eax, dword ptr [rip + pid]
	cmove edx, ebx
	cmp eax, -2
	cmove edx, ebx
	xor eax, eax
	cmp edx, 3
	mov dword ptr [rip + game_process_int_4439ef8], edx
	setge al
	add rsp, 8
	pop rbx
	pop rbp
.L23c7d:
	ret
	int3
	int3
	.size is_game_closed, . - is_game_closed
.endif

// Reads game memory by kernel copy or by the debugger, whichever is in use.
.ifndef FROM_C_read_menu_memory
	.section .text.read_menu_memory,"ax",@progbits
	.globl read_menu_memory
	.type read_menu_memory,@function
read_menu_memory:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov ecx, edx
	mov rdx, rsi
	mov rsi, rdi
	je .L23d20
	mov rdi, rsi
	mov rsi, rdx
	mov edx, ecx
	xor ecx, ecx
	jmp copy_game_memory_direct
.L23d20:
	mov edi, dword ptr [rip + pid]
	jmp read_game_memory
	int3
	int3
	int3
	int3
	int3
	.size read_menu_memory, . - read_menu_memory
.endif

// Asks the debugger for its version and platform and classifies the answer.
.ifndef FROM_C_check_debugger_version
	.section .text.check_debugger_version,"ax",@progbits
	.globl check_debugger_version
	.type check_debugger_version,@function
check_debugger_version:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 536
	mov r12, qword ptr [rip + write_ptr]
	movabs rax, -4827853294398686260
	mov rbx, rdi
	mov r15d, 12
	lea r14, [rbp - 576]
	mov dword ptr [rbp - 56], 0
	mov dword ptr [rbp - 52], 0
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 576], rax
	mov dword ptr [rbp - 568], 0
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L265c0:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r15d
	mov rsi, r14
	call r12
	test eax, eax
	jle .L26635
	mov ecx, eax
	and ecx, 2147483647
	add r14, rcx
	sub r15d, eax
	jne .L265c0
	mov r13, qword ptr [rip + read_ptr]
	mov r15d, 4
	lea r14, [rbp - 44]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L26600:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r15d
	mov rsi, r14
	call r13
	test eax, eax
	jle .L26635
	mov ecx, eax
	and ecx, 2147483647
	add r14, rcx
	sub r15d, eax
	jne .L26600
	mov r15d, dword ptr [rbp - 44]
	lea eax, [r15 - 513]
	cmp eax, 4294966783
	ja .L26653
.L26635:
	mov byte ptr [rip + is_ps5debug_broken], 1
	mov eax, 1
.L26641:
	add rsp, 536
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L26653:
	lea r14, [rbp - 576]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L26660:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r15d
	mov rsi, r14
	call r13
	test eax, eax
	jle .L26635
	mov ecx, eax
	and ecx, 2147483647
	add r14, rcx
	sub r15d, eax
	jne .L26660
	mov eax, dword ptr [rbp - 44]
	lea r14, [rbp - 576]
	mov edx, 255
	mov rdi, rbx
	mov rsi, r14
	mov byte ptr [rbp + rax - 576], 0
	call qword ptr [rip + strncpy_ptr]
	mov r15, qword ptr [rip + strstr_ptr]
	lea rsi, [rip + aV_2]
	mov rdi, rbx
	mov byte ptr [rbx + 255], 0
	call r15
	mov rcx, r15
	lea rsi, [rip + aPs5debugNg]
	mov rdi, rbx
	mov r15, rax
	call rcx
	test rax, rax
	setne al
	test r15, r15
	setne cl
	and cl, al
	mov eax, 2
	cmp cl, 1
	jne .L26641
	add r15, 2
	lea rsi, [rip + aDDD]
	lea rdx, [rbp - 56]
	lea rcx, [rbp - 52]
	lea r8, [rbp - 48]
	xor eax, eax
	mov rdi, r15
	call qword ptr [rip + sscanf_ptr]
	cmp eax, 2
	jge .L26720
	mov eax, 2
	jmp .L26641
.L26720:
	imul eax, dword ptr [rbp - 56], 10000
	imul ebx, dword ptr [rbp - 52], 100
	add ebx, eax
	add ebx, dword ptr [rbp - 48]
	.byte 0x67,0xe8,0x2a,0xb9,0xfd,0xff
	xor ecx, ecx
	cmp eax, 335544320
	setae cl
	lea eax, [4*rcx + 10300]
	cmp ebx, eax
	mov eax, 2
	jl .L26641
	movabs rax, -4827853290103718964
	mov ebx, 12
	mov word ptr [rbp - 44], 0
	mov qword ptr [rbp - 576], rax
	mov dword ptr [rbp - 568], 0
.L2677a:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, ebx
	mov rsi, r14
	call r12
	test eax, eax
	jle .L267db
	mov ecx, eax
	and ecx, 2147483647
	add r14, rcx
	sub ebx, eax
	jne .L2677a
	mov r14d, 2
	lea rbx, [rbp - 44]
.L267a6:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r14d
	mov rsi, rbx
	call r13
	test eax, eax
	jle .L267db
	mov ecx, eax
	and ecx, 2147483647
	add rbx, rcx
	sub r14d, eax
	jne .L267a6
	xor eax, eax
	cmp word ptr [rbp - 44], 5
	setne al
	lea eax, [rax + 2*rax]
	jmp .L26641
.L267db:
	mov byte ptr [rip + is_ps5debug_broken], 1
	mov eax, 3
	jmp .L26641
	int3
	int3
	int3
	int3
	.size check_debugger_version, . - check_debugger_version
.endif

// Reads an exact number of bytes from the debugger socket.
.ifndef FROM_C_read_debugger_bytes
	.section .text.read_debugger_bytes,"ax",@progbits
	.globl read_debugger_bytes
	.type read_debugger_bytes,@function
read_debugger_bytes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	xor ebx, ebx
	test esi, esi
	je .L26841
	mov r12, qword ptr [rip + read_ptr]
	mov r14d, esi
	mov r15, rdi
	.byte 0x66,0x90
.L26810:
	mov edi, dword ptr [rip + fd]
	movsxd rdx, r14d
	mov rsi, r15
	call r12
	test eax, eax
	jle .L26835
	mov ecx, eax
	and ecx, 2147483647
	add r15, rcx
	sub r14d, eax
	jne .L26810
	jmp .L26841
.L26835:
	mov byte ptr [rip + is_ps5debug_broken], 1
	mov ebx, 4294967295
.L26841:
	mov eax, ebx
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
	.size read_debugger_bytes, . - read_debugger_bytes
.endif

// Reads game memory with the debugger or the locked ptrace path.
.ifndef FROM_C_read_game_memory_locked
	.section .text.read_game_memory_locked,"ax",@progbits
	.globl read_game_memory_locked
	.type read_game_memory_locked,@function
read_game_memory_locked:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	cmp dword ptr [rip + is_game_image_low], 0
	mov r15d, edx
	mov rbx, rsi
	mov r14, rdi
	je .L26a09
	mov edi, dword ptr [rip + pid]
	mov rsi, r14
	mov rdx, rbx
	mov ecx, r15d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp read_game_memory
.L26a09:
	lea r12, [rip + mutex]
	mov rdi, r12
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, dword ptr [rip + pid]
	mov ecx, r15d
	mov rsi, r14
	mov rdx, rbx
	.byte 0x67,0xe8,0xc2,0xff,0xfd,0xff
	mov rdi, r12
	mov ebx, eax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	neg ebx
	sbb eax, eax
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
	int3
	int3
	int3
	.size read_game_memory_locked, . - read_game_memory_locked
.endif

// Changes the protection of a range in the game when the kernel path is used.
.ifndef FROM_C_protect_game_range
	.section .text.protect_game_range,"ax",@progbits
	.globl protect_game_range
	.type protect_game_range,@function
protect_game_range:
	cmp dword ptr [rip + is_game_image_low], 0
	mov eax, 2
	je .L26f1f
	ret
.L26f1f:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	lea r12, [rip + mutex]
	mov r14, rdi
	mov ebx, edx
	mov r15d, esi
	mov rdi, r12
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, dword ptr [rip + pid]
	mov edx, r15d
	mov rsi, r14
	mov ecx, ebx
	.byte 0x67,0xe8,0x2a,0xca,0xfd,0xff
	mov rdi, r12
	mov ebx, eax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	neg ebx
	sbb eax, eax
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size protect_game_range, . - protect_game_range
.endif

// Reads or writes game memory through the kernel with range guards.
.ifndef FROM_C_copy_game_memory_direct
	.section .text.copy_game_memory_direct,"ax",@progbits
	.globl copy_game_memory_direct
	.type copy_game_memory_direct,@function
copy_game_memory_direct:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1080
	mov r14, rdi
	lea rdi, [rip + mutex]
	mov dword ptr [rbp - 44], ecx
	mov r15d, edx
	mov rbx, rsi
	call qword ptr [rip + pthread_mutex_lock_ptr]
	movabs rax, 34359738368
	mov edx, r15d
	mov r11d, dword ptr [rip + is_game_image_low]
	lea rcx, [rax + 16384]
	lea r13, [r14 + rdx]
	mov qword ptr [rbp - 56], rdx
	cmp r14, rcx
	setae cl
	cmp r13, rax
	setbe al
	or al, cl
	mov eax, r11d
	jne .L2795c
	mov r12d, r11d
	.byte 0x67,0xe8,0x14,0xa7,0xfd,0xff
	mov r11d, r12d
	cmp eax, 335544319
	ja .L2798f
	mov eax, dword ptr [rip + is_game_image_low]
.L2795c:
	mov r12b, 1
	test eax, eax
	jne .L27a99
	mov rax, qword ptr [rip + game_image_base]
	lea rcx, [rax + 154583040]
	cmp r14, rcx
	setae cl
	add rax, 4194304
	cmp r13, rax
	setbe al
	or al, cl
	jne .L27a99
.L2798f:
	mov eax, dword ptr [rip + memory_access_log_index]
	test rax, rax
	je .L27a4a
	lea edx, [rax - 1]
	mov esi, 63
	cmp edx, 63
	cmovb esi, edx
	cmp eax, 4
	jae .L279f8
	xor ecx, ecx
.L279b3:
	mov esi, edx
	mov edx, 63
	lea rdi, [rip + memory_access_address_log]
	cmp rsi, 63
	cmovb rdx, rsi
	xor esi, esi
	sub rdx, rcx
	shl ecx, 3
	inc rdx
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L279e0:
	lea r8, [rcx + 8*rsi]
	cmp qword ptr [rdi + r8], r14
	je .L27a96
	inc rsi
	cmp rdx, rsi
	jne .L279e0
	jmp .L27a45
.L279f8:
	inc esi
	vmovq xmm0, r14
	xor r8d, r8d
	lea r9, [rip + memory_access_address_log]
	mov edi, esi
	mov ecx, esi
	shr edi, 2
	and ecx, 124
	shl rdi, 5
	vpbroadcastq ymm0, xmm0
	add rdi, -32
.L27a20:
	vpcmpeqq ymm1, ymm0, ymmword ptr [r8 + r9]
	vmovmskpd r10d, ymm1
	test r10d, r10d
	jne .L27a38
	cmp rdi, r8
	lea r8, [r8 + 32]
	jne .L27a20
.L27a38:
	test r10b, r10b
	jne .L27a96
	cmp ecx, esi
	jne .L279b3
.L27a45:
	cmp eax, 63
	ja .L27a96
.L27a4a:
	cmp dword ptr [rbp - 44], 0
	lea ecx, [rax + 1]
	lea rsi, [rip + aWriteTo]
	lea rdi, [rip + aGuardS0xLxUByt]
	mov rdx, r14
	mov r13d, r11d
	mov dword ptr [rip + memory_access_log_index], ecx
	lea rcx, [rip + memory_access_address_log]
	mov qword ptr [rcx + 8*rax], r14
	lea rax, [rip + aReadOf]
	mov ecx, r15d
	cmove rsi, rax
	xor eax, eax
	xor r12d, r12d
	vzeroupper
	call log_printf
	mov r11d, r13d
	jmp .L27a99
.L27a96:
	xor r12d, r12d
.L27a99:
	mov r13d, 4294967295
	test r11d, r11d
	je .L27b30
	test r12b, r12b
	je .L27bcf
	test r15d, r15d
	je .L27b28
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L27ac0:
	mov eax, r14d
	mov r12d, 4096
	mov edi, dword ptr [rip + pid]
	and eax, 4095
	sub r12d, eax
	cmp r12d, r15d
	cmovae r12d, r15d
	cmp dword ptr [rbp - 44], 0
	je .L27b00
	mov rsi, rbx
	mov rdx, r14
	mov rcx, r12
	vzeroupper
	.byte 0x67,0xe8,0x4a,0xf3,0xfd,0xff
	jmp .L27b12
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L27b00:
	mov rsi, r14
	mov rdx, rbx
	mov rcx, r12
	vzeroupper
	.byte 0x67,0xe8,0xee,0xf3,0xfd,0xff
.L27b12:
	mov r13d, eax
	test eax, eax
	jne .L27bcf
	add r14, r12
	add rbx, r12
	sub r15d, r12d
	jne .L27ac0
.L27b28:
	xor r13d, r13d
	jmp .L27bcf
.L27b30:
	test r12b, r12b
	je .L27bcf
	cmp dword ptr [rbp - 44], 0
	je .L27b4c
	test byte ptr [rip + is_game_code_locked], 1
	je .L27bcf
.L27b4c:
	cmp dword ptr [rbp - 44], 0
	je .L27ba0
	lea r12, [rbp - 1120]
	mov edx, 1064
	xor esi, esi
	mov rdi, r12
	vzeroupper
	call qword ptr [rip + memset_ptr]
	.byte 0x0f,0x1f,0x40,0x00
.L27b70:
	mov r13d, r15d
	test r15d, r15d
	je .L27b9b
	mov rdi, r14
	mov rsi, rbx
	mov edx, r13d
	mov rcx, r12
	call write_game_memory_direct
	mov ecx, eax
	mov r15d, r13d
	add r14, rcx
	add rbx, rcx
	sub r15d, eax
	test eax, eax
	jg .L27b70
.L27b9b:
	neg r13d
	jmp .L27bcc
.L27ba0:
	mov r15, qword ptr [rbp - 56]
	mov rdi, rbx
	xor esi, esi
	mov rdx, r15
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov edi, dword ptr [rip + pid]
	mov rsi, r14
	mov rdx, rbx
	mov rcx, r15
	.byte 0x67,0xe8,0x26,0xee,0xfd,0xff
	neg eax
.L27bcc:
	sbb r13d, r13d
.L27bcf:
	lea rdi, [rip + mutex]
	vzeroupper
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov eax, r13d
	add rsp, 1080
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
	.size copy_game_memory_direct, . - copy_game_memory_direct
.endif

// Writes game memory by kernel copy or by the debugger, whichever is in use.
.ifndef FROM_C_write_menu_memory
	.section .text.write_menu_memory,"ax",@progbits
	.globl write_menu_memory
	.type write_menu_memory,@function
write_menu_memory:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov ecx, edx
	mov rdx, rsi
	mov rsi, rdi
	je .L27c23
	mov rdi, rsi
	mov rsi, rdx
	mov edx, ecx
	mov ecx, 1
	jmp copy_game_memory_direct
.L27c23:
	mov edi, dword ptr [rip + pid]
	jmp write_game_memory
	int3
	int3
	.size write_menu_memory, . - write_menu_memory
.endif

// Writes a buffer into the game without crossing 4 KB pages.
.ifndef FROM_C_write_game_memory_paged
	.section .text.write_game_memory_paged,"ax",@progbits
	.globl write_game_memory_paged
	.type write_game_memory_paged,@function
write_game_memory_paged:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	xor ebx, ebx
	test edx, edx
	je .L4356d
	mov r14d, edx
	mov r15, rsi
	mov r12, rdi
	nop dword ptr [rax]
.L43500:
	mov eax, r12d
	mov r13d, 4096
	and eax, 4095
	sub r13d, eax
	cmp r13d, r14d
	cmovae r13d, r14d
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L43540
	mov rdi, r12
	mov rsi, r15
	mov edx, r13d
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	je .L43558
	jmp .L43568
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L43540:
	mov edi, dword ptr [rip + pid]
	mov rsi, r12
	mov rdx, r15
	mov ecx, r13d
	call write_game_memory
	test eax, eax
	jne .L43568
.L43558:
	mov eax, r13d
	add r12, rax
	add r15, rax
	sub r14d, r13d
	jne .L43500
	jmp .L4356d
.L43568:
	mov ebx, 4294967295
.L4356d:
	mov eax, ebx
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
	.size write_game_memory_paged, . - write_game_memory_paged
.endif

// Lists the running processes and returns the pid of eboot.bin, optionally logging them.
.ifndef FROM_C_find_game_process_id_7f0c0
	.section .text.find_game_process_id_7f0c0,"ax",@progbits
	.globl find_game_process_id_7f0c0
	.type find_game_process_id_7f0c0,@function
find_game_process_id_7f0c0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 440
	vmovaps xmm0, xmmword ptr [rip + game_process_block_b00af0]
	mov r13d, edi
	lea rdi, [rbp - 80]
	lea rcx, [rbp - 48]
	mov esi, 4
	xor edx, edx
	xor r8d, r8d
	xor r9d, r9d
	mov qword ptr [rbp - 48], 0
	xor r14d, r14d
	vmovaps xmmword ptr [rbp - 80], xmm0
	call qword ptr [rip + sysctl_ptr]
	test eax, eax
	mov rax, qword ptr [rbp - 48]
	mov r15d, 4294967294
	sete cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L7f2c9
	mov rdi, rax
	shr rdi, 2
	add rdi, rax
	mov qword ptr [rbp - 48], rdi
	call qword ptr [rip + malloc_ptr]
	mov r12, rax
	mov bl, 1
	test rax, rax
	je .L7f291
	lea rdi, [rbp - 80]
	lea rcx, [rbp - 48]
	mov esi, 4
	mov rdx, r12
	xor r8d, r8d
	xor r9d, r9d
	xor r14d, r14d
	call qword ptr [rip + sysctl_ptr]
	test eax, eax
	jne .L7f291
	cmp qword ptr [rbp - 48], 1088
	mov r15d, 4294967295
	jb .L7f291
	mov dword ptr [rbp - 52], r13d
	xor r13d, r13d
	xor r14d, r14d
	mov qword ptr [rbp - 64], 0
	jmp .L7f1b8
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L7f1a0:
	movsxd rax, dword ptr [rbx]
	lea rcx, [r13 + rax + 1088]
	add r13, rax
	cmp rcx, qword ptr [rbp - 48]
	ja .L7f283
.L7f1b8:
	cmp dword ptr [r12 + r13], 1088
	jl .L7f283
	cmp dword ptr [rbp - 52], 0
	lea rbx, [r12 + r13]
	je .L7f25e
	cmp r14, 301
	jb .L7f210
	lea r14, [rbp - 480]
	lea rdi, [rip + aProcsS]
	xor eax, eax
	mov rsi, r14
	call log_printf_7eef0
	mov rdi, r14
	mov esi, 400
	xor r14d, r14d
	lea rcx, [rip + byte_a816a4]
	jmp .L7f235
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L7f210:
	mov esi, 400
	lea rcx, [rip + text_a775e1]
	lea rax, [rip + byte_a816a4]
	lea rdi, [rbp + r14 - 480]
	sub rsi, r14
	test r14, r14
	cmove rcx, rax
.L7f235:
	mov r9d, dword ptr [rbx + 72]
	lea r8, [rbx + 447]
	lea rdx, [rip + aSSD]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cdqe
	add r14, rax
	mov rax, qword ptr [rbp - 64]
	inc eax
	mov qword ptr [rbp - 64], rax
.L7f25e:
	lea rdi, [rbx + 447]
	lea rsi, [rip + aEbootBin]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	jne .L7f1a0
	mov r15d, dword ptr [rbx + 72]
	jmp .L7f1a0
.L7f283:
	test r14, r14
	mov r14, qword ptr [rbp - 64]
	mov r13d, dword ptr [rbp - 52]
	sete bl
.L7f291:
	test r13d, r13d
	je .L7f2c0
	test bl, bl
	jne .L7f2af
	lea rdi, [rip + aProcsS]
	lea rsi, [rbp - 480]
	xor eax, eax
	call log_printf_7eef0
.L7f2af:
	lea rdi, [rip + aDProcesses]
	mov esi, r14d
	xor eax, eax
	call log_printf_7eef0
.L7f2c0:
	mov rdi, r12
	call qword ptr [rip + free_ptr]
.L7f2c9:
	mov eax, r15d
	add rsp, 440
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size find_game_process_id_7f0c0, . - find_game_process_id_7f0c0
.endif

// Waits for ps5debug-NG on port 744 and checks that its version is new enough.
.ifndef FROM_C_wait_for_ps5debug_7f2e0
	.section .text.wait_for_ps5debug_7f2e0,"ax",@progbits
	.globl wait_for_ps5debug_7f2e0
	.type wait_for_ps5debug_7f2e0,@function
wait_for_ps5debug_7f2e0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 264
	.byte 0x67,0xe8,0x66,0x2d,0xf8,0xff
	cmp eax, 335544320
	lea rax, [rip + aPs5debugNg134O]
	lea r14, [rip + aPs5debugNg]
	cmovae r14, rax
	call connect_ps5debug_7f570
	test eax, eax
	je .L7f3f2
	call qword ptr [rip + __error_ptr]
	mov ebx, dword ptr [rax]
	mov edi, ebx
	call qword ptr [rip + strerror_ptr]
	mov rsi, rax
	lea rdi, [rip + aPs5debugPort74]
	lea rcx, [rip + aWaitingUpTo3Mi]
	mov edx, ebx
	xor eax, eax
	call log_printf_7eef0
	lea rdi, [rip + aWaitingForPs5d]
	mov rsi, r14
	xor eax, eax
	mov qword ptr [rbp - 48], r14
	call notify_and_log_7efb0
	mov edi, 2
	mov r15d, 2
	call qword ptr [rip + sleep_ptr]
	call connect_ps5debug_7f570
	test eax, eax
	je .L7f3e1
	mov r12, qword ptr [rip + __error_ptr]
	mov r13, qword ptr [rip + sleep_ptr]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7f390:
	mov r14d, ebx
	call r12
	mov ebx, dword ptr [rax]
	cmp ebx, r14d
	je .L7f3bf
	mov edi, ebx
	call qword ptr [rip + strerror_ptr]
	mov rsi, rax
	lea rdi, [rip + aPs5debugPort74]
	mov edx, ebx
	lea rcx, [rip + byte_a816a4]
	xor eax, eax
	call log_printf_7eef0
.L7f3bf:
	cmp r15d, 179
	ja .L7f4cf
	mov edi, 2
	call r13
	add r15d, 2
	call connect_ps5debug_7f570
	test eax, eax
	jne .L7f390
.L7f3e1:
	lea rdi, [rip + aPs5debugPort74_0]
	mov esi, r15d
	xor eax, eax
	call log_printf_7eef0
.L7f3f2:
	call qword ptr [rip + __error_ptr]
	lea rdi, [rbp - 304]
	mov dword ptr [rax], 0
	call check_debugger_version_93110
	mov eax, eax
	lea rcx, [rip + jpt_7F41A]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	lea r14, [rbp - 304]
	lea rsi, [rip + aV132]
	mov rdi, r14
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	lea rax, [rip + aUntestedVersio]
	lea rdx, [rip + byte_a816a4]
	lea rdi, [rip + aDebuggerSS]
	mov rsi, r14
	cmove rdx, rax
	xor eax, eax
	xor ebx, ebx
	call log_printf_7eef0
	mov byte ptr [rip + is_ps5debug_retry_needed_v1003], 1
	jmp .L7f557
	.byte 0x67,0xe8,0xf3,0x2b,0xf8,0xff
	cmp eax, 335544320
	lea rax, [rip + a134]
	lea rdx, [rip + a13]
	lea rdi, [rip + aWrongDebugger6]
	lea rsi, [rbp - 304]
	cmovae rdx, rax
	xor eax, eax
	call notify_and_log_7efb0
	jmp .L7f53f
	lea rdi, [rip + aPs5debugDoesNo]
	xor eax, eax
	call notify_and_log_7efb0
	jmp .L7f53f
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	je .L7f4ff
	call qword ptr [rip + __error_ptr]
	mov edi, dword ptr [rax]
	call qword ptr [rip + strerror_ptr]
	mov rsi, rax
	jmp .L7f506
.L7f4cf:
	mov edi, ebx
	call qword ptr [rip + strerror_ptr]
	mov rdx, qword ptr [rbp - 48]
	mov rsi, rax
	lea rdi, [rip + aPs5debugIsNotR]
	xor eax, eax
	call notify_and_log_7efb0
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 2
	mov esi, 2
	jmp .L7f550
.L7f4ff:
	lea rsi, [rip + aConnectionClos_0]
.L7f506:
	lea rdi, [rip + aPs5debugNoVers]
	xor eax, eax
	call log_printf_7eef0
	.byte 0x67,0xe8,0x46,0x2b,0xf8,0xff
	cmp eax, 335544320
	lea rax, [rip + a134_0]
	lea rsi, [rip + a13_0]
	lea rdi, [rip + aTheDebuggerOnP]
	cmovae rsi, rax
	xor eax, eax
	call notify_and_log_7efb0
.L7f53f:
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 7
	mov esi, 7
.L7f550:
	xor eax, eax
	call log_printf_7eef0
.L7f557:
	mov eax, ebx
	add rsp, 264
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
	.size wait_for_ps5debug_7f2e0, . - wait_for_ps5debug_7f2e0
.endif

// Opens a socket to the local debugger on port 744.
.ifndef FROM_C_connect_ps5debug_7f570
	.section .text.connect_ps5debug_7f570,"ax",@progbits
	.globl connect_ps5debug_7f570
	.type connect_ps5debug_7f570,@function
connect_ps5debug_7f570:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	test edi, edi
	js .L7f58b
	call qword ptr [rip + close_ptr]
.L7f58b:
	mov edi, 2
	mov esi, 1
	xor edx, edx
	mov byte ptr [rip + is_ps5debug_broken_v1003], 0
	call qword ptr [rip + socket_ptr]
	mov dword ptr [rip + ps5debug_socket_v1003], eax
	test eax, eax
	js .L7f653
	vmovups xmm0, xmmword ptr [rip + game_process_block_ab6110]
	mov r14, qword ptr [rip + setsockopt_ptr]
	lea rbx, [rbp - 48]
	mov edi, eax
	mov esi, 65535
	mov edx, 4102
	mov r8d, 16
	mov rcx, rbx
	vmovaps xmmword ptr [rbp - 48], xmm0
	call r14
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	mov esi, 65535
	mov edx, 4101
	mov rcx, rbx
	mov r8d, 16
	call r14
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	lea rcx, [rbp - 32]
	mov esi, 6
	mov edx, 1
	mov r8d, 4
	mov dword ptr [rbp - 32], 1
	call r14
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 32]
	mov edx, 16
	vmovaps xmmword ptr [rbp - 32], xmm0
	mov byte ptr [rbp - 31], 2
	mov word ptr [rbp - 30], 59394
	mov dword ptr [rbp - 28], 16777343
	call qword ptr [rip + connect_ptr]
	jmp .L7f658
.L7f653:
	mov eax, 4294967295
.L7f658:
	add rsp, 32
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
	int3
	int3
	.size connect_ps5debug_7f570, . - connect_ps5debug_7f570
.endif

// Finds the base of eboot.bin in the game and computes the address slide.
.ifndef FROM_C_locate_game_image_7fb50
	.section .text.locate_game_image_7fb50,"ax",@progbits
	.globl locate_game_image_7fb50
	.type locate_game_image_7fb50,@function
locate_game_image_7fb50:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov dword ptr [rbp - 20], 0
	mov eax, dword ptr [rip + game_process_pid_v1003]
	cmp eax, dword ptr [rip + game_process_int_447dc90]
	je .L7fca2
	lea rdi, [rip + game_memory_lock_v1003]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [rip + aEbootBin]
	lea rdx, [rbp - 20]
	.byte 0x67,0xe8,0xb8,0x36,0xf8,0xff
	test eax, eax
	je .L7fbcd
	lea rdi, [rip + game_memory_lock_v1003]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
.L7fba9:
	.byte 0x67,0xe8,0xb1,0x24,0xf8,0xff
	mov ecx, eax
	xor eax, eax
	cmp ecx, 335544319
	ja .L7fca8
	mov ebx, 4194304
	lea r14, [rip + aNoAnswerFromTh]
	jmp .L7fbf8
.L7fbcd:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov esi, dword ptr [rbp - 20]
	.byte 0x67,0xe8,0x34,0x38,0xf8,0xff
	lea rdi, [rip + game_memory_lock_v1003]
	mov rbx, rax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	test rbx, rbx
	je .L7fba9
	lea r14, [rip + byte_a816a4]
.L7fbf8:
	mov eax, dword ptr [rip + game_process_pid_v1003]
	lea rcx, [rbx - 4194304]
	mov byte ptr [rip + is_game_code_locked_v1003], 0
	mov dword ptr [rip + game_version_match_count_v1003], 0
	mov qword ptr [rip + game_image_base_v1003], rcx
	mov dword ptr [rip + game_process_int_447dc90], eax
	lea rax, [rbx + 242105984]
	mov qword ptr [rip + game_display_settings_address_v1003], rax
	.byte 0x67,0xe8,0x29,0x24,0xf8,0xff
	xor ecx, ecx
	cmp eax, 335544320
	lea rsi, [rip + aNotUsable]
	lea r8, [rip + byte_a816a4]
	lea rdi, [rip + aGameImageAt0xL]
	setb cl
	test ebx, 16383
	mov dword ptr [rip + is_game_image_low_v1003], ecx
	mov rcx, qword ptr [rip + game_image_base_v1003]
	setne al
	lea rdx, [rcx - 1901182976]
	cmp rdx, -2147483648
	setb dl
	or dl, al
	movzx eax, dl
	mov edx, eax
	neg edx
	or edx, 1
	test al, al
	cmovne r8, rsi
	mov dword ptr [rip + game_address_direction_v1003], edx
	mov rsi, rbx
	mov rdx, r14
	xor eax, eax
	call log_printf_7eef0
.L7fca2:
	mov eax, dword ptr [rip + game_address_direction_v1003]
.L7fca8:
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
	int3
	int3
	.size locate_game_image_7fb50, . - locate_game_image_7fb50
.endif

// Reads the game's kernel record to see whether its code is locked against reading and writing.
.ifndef FROM_C_check_game_code_lock_802f0
	.section .text.check_game_code_lock_802f0,"ax",@progbits
	.globl check_game_code_lock_802f0
	.type check_game_code_lock_802f0,@function
check_game_code_lock_802f0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + game_memory_lock_v1003]
	vmovaps xmmword ptr [rbp - 48], xmm0
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	.byte 0x67,0xe8,0x01,0x2d,0xf8,0xff
	lea rcx, [rip + data_aba050]
	lea r15, [rip + read_kernel_memory]
	lea rsi, [rbp - 48]
	mov edx, 16
	mov rcx, qword ptr [rcx]
	lea r14, [rax + rcx - 12]
	mov rdi, r14
	call r15
	lea rsi, [rbp - 64]
	mov edx, 16
	mov rdi, r14
	mov ebx, eax
	mov dword ptr [rip + is_direct_write_usable_v1003], 0
	call r15
	mov ecx, 1
	test eax, eax
	jne .L80393
	mov eax, dword ptr [rbp - 52]
	cmp eax, dword ptr [rip + game_process_pid_v1003]
	jne .L80393
	xor ecx, ecx
	cmp dword ptr [rip + is_direct_write_usable_v1003], 0
	jne .L80393
	mov eax, dword ptr [rbp - 64]
	mov edx, dword ptr [rbp - 56]
	xor ecx, ecx
	xor edx, 1
	and eax, 8192
	or eax, edx
	setne cl
.L80393:
	lea rdi, [rip + game_memory_lock_v1003]
	mov dword ptr [rip + is_direct_write_usable_v1003], ecx
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	lea rdi, [rip + aThisCopySCodeI_0]
	xor eax, eax
	mov byte ptr [rip + is_game_code_locked_v1003], 1
	call log_printf_7eef0
	cmp dword ptr [rip + is_direct_write_usable_v1003], 0
	mov esi, dword ptr [rbp - 48]
	mov edx, dword ptr [rbp - 40]
	mov ecx, dword ptr [rbp - 36]
	lea rax, [rip + byte_a816a4]
	lea r9, [rip + aNotAsOnOlderFi]
	lea rdi, [rip + aTheGameSRecord]
	mov r8d, ebx
	cmove r9, rax
	xor eax, eax
	call log_printf_7eef0
	add rsp, 40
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
	.size check_game_code_lock_802f0, . - check_game_code_lock_802f0
.endif

// Asks for the game's process information and takes the title id from it.
.ifndef FROM_C_read_game_title_id_80400
	.section .text.read_game_title_id_80400,"ax",@progbits
	.globl read_game_title_id_80400
	.type read_game_title_id_80400,@function
read_game_title_id_80400:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 528
	mov rbx, rdi
	.byte 0x67,0xe8,0x45,0x1c,0xf8,0xff
	cmp eax, 335544320
	jb .L80563
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + game_memory_lock_v1003]
	mov byte ptr [rbx + 16], 0
	vmovups xmmword ptr [rbx], xmm0
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	.byte 0x67,0xe8,0xd5,0x2b,0xf8,0xff
	test rax, rax
	je .L806b0
	add rax, 1088
	lea rsi, [rbp - 560]
	mov edx, 512
	mov rdi, rax
	.byte 0x67,0xe8,0x81,0x29,0xf8,0xff
	lea rdi, [rip + game_memory_lock_v1003]
	mov r14d, eax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov eax, 4294967295
	test r14d, r14d
	jne .L806c2
	xor ecx, ecx
	jmp .L804b0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L804a0:
	inc rcx
	cmp rcx, 504
	je .L806c2
.L804b0:
	movzx edx, byte ptr [rbp + rcx - 560]
	add dl, -65
	cmp dl, 25
	ja .L804a0
	movzx edx, byte ptr [rbp + rcx - 559]
	add dl, -65
	cmp dl, 25
	ja .L804a0
	movzx edx, byte ptr [rbp + rcx - 558]
	add dl, -65
	cmp dl, 25
	ja .L804a0
	movzx edx, byte ptr [rbp + rcx - 557]
	add dl, -65
	cmp dl, 25
	ja .L804a0
	movzx edx, byte ptr [rbp + rcx - 556]
	add dl, -48
	cmp dl, 9
	ja .L804a0
	movzx edx, byte ptr [rbp + rcx - 555]
	add dl, -48
	cmp dl, 9
	ja .L804a0
	movzx edx, byte ptr [rbp + rcx - 554]
	add dl, -48
	cmp dl, 9
	ja .L804a0
	movzx edx, byte ptr [rbp + rcx - 553]
	add dl, -48
	cmp dl, 9
	ja .L804a0
	movzx edx, byte ptr [rbp + rcx - 552]
	add dl, -48
	cmp dl, 9
	ja .L804a0
	movzx eax, byte ptr [rbp + rcx - 552]
	mov byte ptr [rbx + 8], al
	mov rax, qword ptr [rbp + rcx - 560]
	mov qword ptr [rbx], rax
	jmp .L806a3
.L80563:
	mov eax, dword ptr [rip + game_process_pid_v1003]
	mov r15, qword ptr [rip + write_ptr]
	movabs rcx, -4780008007261307956
	mov r12d, 12
	lea r14, [rbp - 560]
	mov qword ptr [rbp - 560], rcx
	mov dword ptr [rbp - 552], 4
	mov dword ptr [rbp - 36], eax
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L805a0:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r12d
	mov rsi, r14
	call r15
	test eax, eax
	jle .L806a7
	mov ecx, eax
	and ecx, 2147483647
	add r14, rcx
	sub r12d, eax
	jne .L805a0
	mov r12d, 4
	lea r14, [rbp - 36]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L805e0:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r12d
	mov rsi, r14
	call r15
	test eax, eax
	jle .L806a7
	mov ecx, eax
	and ecx, 2147483647
	add r14, rcx
	sub r12d, eax
	jne .L805e0
	mov r15, qword ptr [rip + read_ptr]
	mov r12d, 4
	lea r14, [rbp - 560]
	mov dword ptr [rbp - 560], 0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L80630:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r12d
	mov rsi, r14
	call r15
	test eax, eax
	jle .L806a7
	mov ecx, eax
	and ecx, 2147483647
	add r14, rcx
	sub r12d, eax
	jne .L80630
	mov eax, 4294967295
	xor ecx, ecx
	cmp ecx, dword ptr [rbp - 560]
	jno .L806c2
	mov r12d, 188
	lea r14, [rbp - 560]
	nop
.L80670:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r12d
	mov rsi, r14
	call r15
	test eax, eax
	jle .L806a7
	mov ecx, eax
	and ecx, 2147483647
	add r14, rcx
	sub r12d, eax
	jne .L80670
	vmovups xmm0, xmmword ptr [rbp - 452]
	vmovups xmmword ptr [rbx], xmm0
	mov byte ptr [rbx + 16], 0
.L806a3:
	xor eax, eax
	jmp .L806c2
.L806a7:
	mov byte ptr [rip + is_ps5debug_broken_v1003], 1
	jmp .L806bd
.L806b0:
	lea rdi, [rip + game_memory_lock_v1003]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
.L806bd:
	mov eax, 4294967295
.L806c2:
	add rsp, 528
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
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size read_game_title_id_80400, . - read_game_title_id_80400
.endif

// Asks the debugger for the game's memory maps and returns the one holding an address.
.ifndef FROM_C_find_game_memory_map_80930
	.section .text.find_game_memory_map_80930,"ax",@progbits
	.globl find_game_memory_map_80930
	.type find_game_memory_map_80930,@function
find_game_memory_map_80930:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	cmp dword ptr [rip + is_game_image_low_v1003], 0
	vxorps xmm0, xmm0, xmm0
	mov rbx, rcx
	mov r15, rsi
	mov dword ptr [rbp - 52], edi
	mov byte ptr [rbp - 44], 0
	mov byte ptr [rbp - 80], 0
	vmovups ymmword ptr [rbp - 112], ymm0
	je .L80a88
	mov r14, qword ptr [rip + write_ptr]
	movabs rax, -4780008033031111732
	mov r13d, 12
	lea r12, [rbp - 112]
	mov qword ptr [rbp - 128], rdx
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 112], rax
	mov dword ptr [rbp - 104], 4
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L809a0:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r13d
	mov rsi, r12
	vzeroupper
	call r14
	test eax, eax
	jle .L80bfd
	mov ecx, eax
	and ecx, 2147483647
	add r12, rcx
	sub r13d, eax
	jne .L809a0
	mov r13d, 4
	lea r12, [rbp - 52]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L809e0:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r13d
	mov rsi, r12
	call r14
	test eax, eax
	jle .L80bfd
	mov ecx, eax
	and ecx, 2147483647
	add r12, rcx
	sub r13d, eax
	jne .L809e0
	mov r14, qword ptr [rip + read_ptr]
	mov r13d, 4
	lea r12, [rbp - 112]
	mov dword ptr [rbp - 112], 0
	nop
.L80a20:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r13d
	mov rsi, r12
	call r14
	test eax, eax
	jle .L80bfd
	mov ecx, eax
	and ecx, 2147483647
	add r12, rcx
	sub r13d, eax
	jne .L80a20
	mov r12d, 4294967295
	xor eax, eax
	cmp eax, dword ptr [rbp - 112]
	jno .L80c0a
	lea rdi, [rbp - 44]
	mov esi, 4
	call read_debugger_bytes_933b0
	test eax, eax
	jne .L80c0a
	mov eax, dword ptr [rbp - 44]
	cmp eax, 200000
	jbe .L80b44
	mov byte ptr [rip + is_ps5debug_broken_v1003], 1
	jmp .L80c0a
.L80a88:
	lea rdi, [rip + game_memory_lock_v1003]
	mov r14, rdx
	vzeroupper
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r15
	.byte 0x67,0xe8,0xc6,0x2d,0xf8,0xff
	test rax, rax
	je .L80af6
	lea rdi, [rax + 100]
	lea rsi, [rbp - 44]
	mov edx, 1
	mov r15, rax
	.byte 0x67,0xe8,0x2b,0x23,0xf8,0xff
	mov r12d, 4294967295
	test eax, eax
	jne .L80af9
	add r15, 336
	lea rsi, [rbp - 112]
	mov edx, 32
	mov rdi, r15
	.byte 0x67,0xe8,0x08,0x23,0xf8,0xff
	xor ecx, ecx
	neg eax
	setae cl
	lea r12d, [rcx + rcx - 1]
	jmp .L80af9
.L80af6:
	xor r12d, r12d
.L80af9:
	lea rdi, [rip + game_memory_lock_v1003]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	test r14, r14
	je .L80b17
	test r12d, r12d
	jle .L80b17
	movzx eax, byte ptr [rbp - 44]
	mov dword ptr [r14], eax
.L80b17:
	test rbx, rbx
	je .L80c0a
	test r12d, r12d
	jle .L80c0a
	movzx eax, byte ptr [rbp - 80]
	mov r12d, 1
	mov byte ptr [rbx + 32], al
	vmovups ymm0, ymmword ptr [rbp - 112]
	vmovups ymmword ptr [rbx], ymm0
	jmp .L80c0a
.L80b44:
	xor r12d, r12d
	test eax, eax
	je .L80c0a
	lea r13, [rbp - 112]
	xor edx, edx
	mov qword ptr [rbp - 120], rbx
.L80b59:
	mov ebx, 58
	mov dword ptr [rbp - 48], edx
.L80b61:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, ebx
	mov rsi, r13
	vzeroupper
	call r14
	test eax, eax
	jle .L80bfd
	mov ecx, eax
	and ecx, 2147483647
	add r13, rcx
	sub ebx, eax
	jne .L80b61
	mov rbx, qword ptr [rbp - 120]
	test r12d, r12d
	jne .L80be9
	mov edx, dword ptr [rbp - 48]
	lea r13, [rbp - 112]
	cmp r15, qword ptr [rbp - 80]
	jb .L80bf0
	cmp r15, qword ptr [rbp - 72]
	jae .L80bf0
	movzx esi, byte ptr [rbp - 108]
	mov eax, dword ptr [rbp - 112]
	mov ecx, 2020958504
	xor eax, ecx
	xor esi, 41
	or esi, eax
	je .L80be4
	mov rcx, qword ptr [rbp - 128]
	test rcx, rcx
	je .L80bca
	movzx eax, word ptr [rbp - 56]
	mov dword ptr [rcx], eax
.L80bca:
	mov r12d, 1
	test rbx, rbx
	je .L80bf0
	vmovups ymm0, ymmword ptr [rbp - 112]
	vmovups ymmword ptr [rbx], ymm0
	mov byte ptr [rbx + 32], 0
	jmp .L80bf0
.L80be4:
	xor r12d, r12d
	jmp .L80bf0
.L80be9:
	mov edx, dword ptr [rbp - 48]
	lea r13, [rbp - 112]
.L80bf0:
	inc edx
	cmp edx, dword ptr [rbp - 44]
	jb .L80b59
	jmp .L80c0a
.L80bfd:
	mov byte ptr [rip + is_ps5debug_broken_v1003], 1
	mov r12d, 4294967295
.L80c0a:
	mov eax, r12d
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	int3
	.size find_game_memory_map_80930, . - find_game_memory_map_80930
.endif

// Walks the game's HUD Flash movies and returns the one with enough children.
.ifndef FROM_C_find_hud_movie_object_81310
	.section .text.find_hud_movie_object_81310,"ax",@progbits
	.globl find_hud_movie_object_81310
	.type find_hud_movie_object_81310,@function
find_hud_movie_object_81310:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov esi, 245939200
	add rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 192]
	mov ecx, 8
	mov qword ptr [rbp - 192], 0
	call read_game_memory_81670
	mov rbx, qword ptr [rbp - 192]
	test rbx, rbx
	je .L8165c
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [rbx + 28]
	lea rdx, [rbp - 56]
	mov ecx, 4
	mov dword ptr [rbp - 56], 0
	call read_game_memory_81670
	mov edi, dword ptr [rip + game_process_pid_v1003]
	add rbx, 32
	lea rdx, [rbp - 192]
	mov ecx, 8
	mov qword ptr [rbp - 192], 0
	mov rsi, rbx
	call read_game_memory_81670
	cmp dword ptr [rbp - 56], 0
	je .L81652
	mov rbx, qword ptr [rbp - 192]
	lea r14, [rbp - 192]
	xor r13d, r13d
	mov qword ptr [rbp - 64], 0
	mov dword ptr [rbp - 52], 0
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L813e0:
	mov r15d, dword ptr [rip + game_process_pid_v1003]
	mov rsi, rbx
	mov rdx, r14
	mov ecx, 8
	mov qword ptr [rbp - 192], 0
	mov edi, r15d
	call read_game_memory_81670
	mov rsi, qword ptr [rbp - 192]
	mov eax, 4936
	mov edi, r15d
	mov rdx, r14
	mov ecx, 8
	mov qword ptr [rbp - 192], 0
	add rsi, rax
	call read_game_memory_81670
	mov r12, qword ptr [rbp - 192]
	test r12, r12
	je .L81620
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [r12 + 192]
	mov rdx, r14
	mov ecx, 8
	mov qword ptr [rbp - 192], 0
	call read_game_memory_81670
	mov r15, qword ptr [rbp - 192]
	test r15, r15
	je .L81620
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [r15 + 72]
	mov rdx, r14
	mov ecx, 8
	mov qword ptr [rbp - 192], 0
	call read_game_memory_81670
	mov rsi, qword ptr [rbp - 192]
	test rsi, rsi
	je .L81620
	mov r14d, dword ptr [rip + game_process_pid_v1003]
	vxorps xmm0, xmm0, xmm0
	add rsi, 104
	lea rdx, [rbp - 48]
	mov ecx, 8
	mov qword ptr [rbp - 48], 0
	vmovups ymmword ptr [rbp - 96], ymm0
	vmovups ymmword ptr [rbp - 128], ymm0
	vmovups ymmword ptr [rbp - 160], ymm0
	vmovups ymmword ptr [rbp - 192], ymm0
	mov edi, r14d
	vzeroupper
	call read_game_memory_81670
	mov rsi, qword ptr [rbp - 48]
	mov edi, r14d
	lea r14, [rbp - 192]
	mov ecx, 128
	mov rdx, r14
	call read_game_memory_81670
	test eax, eax
	jne .L81620
	mov rdi, r14
	lea rsi, [rip + a824569]
	mov byte ptr [rbp - 65], 0
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L81620
	mov r14d, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [r15 + 88]
	lea rdx, [rbp - 48]
	mov ecx, 8
	mov qword ptr [rbp - 48], 0
	mov edi, r14d
	call read_game_memory_81670
	mov rsi, qword ptr [rbp - 48]
	mov eax, 216
	mov edi, r14d
	lea r14, [rbp - 48]
	mov ecx, 8
	mov qword ptr [rbp - 48], 0
	mov rdx, r14
	add rsi, rax
	call read_game_memory_81670
	mov rsi, qword ptr [rbp - 48]
	xor r8d, r8d
	test rsi, rsi
	je .L815d1
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rdx, r14
	mov ecx, 8
	mov qword ptr [rbp - 48], 0
	call read_game_memory_81670
	mov rsi, qword ptr [rbp - 48]
	xor r8d, r8d
	test rsi, rsi
	je .L815d1
	mov edi, dword ptr [rip + game_process_pid_v1003]
	add rsi, 224
	mov rdx, r14
	mov ecx, 8
	mov qword ptr [rbp - 48], 0
	call read_game_memory_81670
	mov r8d, dword ptr [rbp - 48]
.L815d1:
	cmp byte ptr [rip + is_hud_search_logged_v1003], 1
	lea r14, [rbp - 192]
	jne .L815fe
	mov rcx, r15
	lea rdi, [rip + aHudCopyUHolder]
	mov esi, r13d
	mov rdx, r12
	xor eax, eax
	mov r15d, r8d
	call log_printf_7eef0
	mov r8d, r15d
.L815fe:
	mov eax, dword ptr [rbp - 52]
	mov rcx, qword ptr [rbp - 64]
	cmp r8d, eax
	cmova eax, r8d
	cmovae rcx, r12
	mov dword ptr [rbp - 52], eax
	mov qword ptr [rbp - 64], rcx
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L81620:
	mov ecx, dword ptr [rbp - 56]
	lea rax, [r13 + 1]
	cmp rax, rcx
	jae .L8163d
	add rbx, 8
	cmp r13, 63
	mov r13, rax
	jb .L813e0
.L8163d:
	mov ecx, dword ptr [rbp - 52]
	xor eax, eax
	cmp ecx, 10
	mov dword ptr [rip + hud_movie_child_count_v1003], ecx
	cmovae rax, qword ptr [rbp - 64]
	jmp .L8165e
.L81652:
	mov dword ptr [rip + hud_movie_child_count_v1003], 0
.L8165c:
	xor eax, eax
.L8165e:
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_hud_movie_object_81310, . - find_hud_movie_object_81310
.endif

// Reads bytes from the game's process, refusing execute only ranges.
.ifndef FROM_C_read_game_memory_81670
	.section .text.read_game_memory_81670,"ax",@progbits
	.globl read_game_memory_81670
	.type read_game_memory_81670,@function
read_game_memory_81670:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	cmp dword ptr [rip + is_game_image_low_v1003], 0
	mov ebx, ecx
	mov r15, rdx
	mov r14, rsi
	je .L817a3
	mov r12, qword ptr [rip + write_ptr]
	mov dword ptr [rbp - 68], edi
	mov qword ptr [rbp - 64], r14
	movabs rax, -4780008041621046324
	mov r13d, 12
	lea r14, [rbp - 52]
	mov dword ptr [rbp - 56], ebx
	mov qword ptr [rbp - 52], rax
	mov dword ptr [rbp - 44], 16
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L816d0:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r13d
	mov rsi, r14
	call r12
	test eax, eax
	jle .L81792
	mov ecx, eax
	and ecx, 2147483647
	add r14, rcx
	sub r13d, eax
	jne .L816d0
	mov r13d, 16
	lea r14, [rbp - 68]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L81710:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r13d
	mov rsi, r14
	call r12
	test eax, eax
	jle .L81792
	mov ecx, eax
	and ecx, 2147483647
	add r14, rcx
	sub r13d, eax
	jne .L81710
	mov r13, qword ptr [rip + read_ptr]
	mov r12d, 4
	lea r14, [rbp - 52]
	mov dword ptr [rbp - 52], 0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L81750:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r12d
	mov rsi, r14
	call r13
	test eax, eax
	jle .L81792
	mov ecx, eax
	and ecx, 2147483647
	add r14, rcx
	sub r12d, eax
	jne .L81750
	mov eax, 4294967295
	xor ecx, ecx
	cmp ecx, dword ptr [rbp - 52]
	jno .L81952
	mov rdi, r15
	mov esi, ebx
	call read_debugger_bytes_933b0
	jmp .L81952
.L81792:
	mov byte ptr [rip + is_ps5debug_broken_v1003], 1
	mov eax, 4294967295
	jmp .L81952
.L817a3:
	lea rdi, [rip + game_memory_lock_v1003]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	movabs rax, 34359738368
	mov r12d, ebx
	lea rcx, [rax + 16384]
	lea r13, [r14 + r12]
	cmp r14, rcx
	setae cl
	cmp r13, rax
	setbe al
	or al, cl
	jne .L817e5
	.byte 0x67,0xe8,0x82,0x08,0xf8,0xff
	cmp eax, 335544319
	ja .L81816
.L817e5:
	cmp dword ptr [rip + is_game_image_low_v1003], 0
	jne .L8187b
	mov rax, qword ptr [rip + game_image_base_v1003]
	lea rcx, [rax + 153927680]
	cmp r14, rcx
	setae cl
	add rax, 4194304
	cmp r13, rax
	setbe al
	or al, cl
	jne .L8187b
.L81816:
	mov eax, dword ptr [rip + memory_access_log_index_v1003]
	test rax, rax
	je .L81906
	lea edx, [rax - 1]
	mov esi, 63
	cmp edx, 63
	cmovb esi, edx
	cmp eax, 4
	jae .L818a8
	xor ecx, ecx
.L8183a:
	mov esi, edx
	mov edx, 63
	lea rdi, [rip + memory_access_address_log_v1003]
	cmp rsi, 63
	cmovb rdx, rsi
	xor esi, esi
	sub rdx, rcx
	shl ecx, 3
	inc rdx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L81860:
	lea r8, [rcx + 8*rsi]
	cmp qword ptr [rdi + r8], r14
	je .L81937
	inc rsi
	cmp rdx, rsi
	jne .L81860
	jmp .L818fb
.L8187b:
	mov rdi, r15
	xor esi, esi
	mov rdx, r12
	call qword ptr [rip + memset_ptr]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r14
	mov rdx, r15
	mov rcx, r12
	.byte 0x67,0xe8,0x52,0x51,0xf8,0xff
	neg eax
	sbb r8d, r8d
	jmp .L8193d
.L818a8:
	inc esi
	vmovq xmm0, r14
	xor r8d, r8d
	lea r9, [rip + memory_access_address_log_v1003]
	mov edi, esi
	mov ecx, esi
	shr edi, 2
	and ecx, 124
	shl rdi, 5
	vpbroadcastq ymm0, xmm0
	add rdi, -32
.L818d0:
	vpcmpeqq ymm1, ymm0, ymmword ptr [r8 + r9]
	vmovmskpd r10d, ymm1
	test r10d, r10d
	jne .L818e8
	cmp rdi, r8
	lea r8, [r8 + 32]
	jne .L818d0
.L818e8:
	mov r8d, 4294967295
	test r10b, r10b
	jne .L8193d
	cmp ecx, esi
	jne .L8183a
.L818fb:
	mov r8d, 4294967295
	cmp eax, 63
	ja .L8193d
.L81906:
	lea ecx, [rax + 1]
	lea rdi, [rip + aGuardS0xLxUByt]
	lea rsi, [rip + aReadOf]
	mov rdx, r14
	mov dword ptr [rip + memory_access_log_index_v1003], ecx
	lea rcx, [rip + memory_access_address_log_v1003]
	mov qword ptr [rcx + 8*rax], r14
	mov ecx, ebx
	xor eax, eax
	vzeroupper
	call log_printf_7eef0
.L81937:
	mov r8d, 4294967295
.L8193d:
	lea rdi, [rip + game_memory_lock_v1003]
	mov ebx, r8d
	vzeroupper
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov eax, ebx
.L81952:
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
	int3
	.size read_game_memory_81670, . - read_game_memory_81670
.endif

// Looks up a symbol NID in one of the game's modules.
.ifndef FROM_C_resolve_game_symbol_81dd0
	.section .text.resolve_game_symbol_81dd0,"ax",@progbits
	.globl resolve_game_symbol_81dd0
	.type resolve_game_symbol_81dd0,@function
resolve_game_symbol_81dd0:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov esi, 1
	mov rdx, rbx
	.byte 0x67,0xe8,0x53,0x16,0xf8,0xff
	test rax, rax
	je .L81df9
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L81df9:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov esi, 8193
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp resolve_nid_in_process
	nop
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size resolve_game_symbol_81dd0, . - resolve_game_symbol_81dd0
.endif

// Sends the debugger request that allocates memory in the game.
.ifndef FROM_C_allocate_game_memory_83030
	.section .text.allocate_game_memory_83030,"ax",@progbits
	.globl allocate_game_memory_83030
	.type allocate_game_memory_83030,@function
allocate_game_memory_83030:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov r14, qword ptr [rip + write_ptr]
	movabs rax, -4780007990081438772
	mov r15d, 12
	lea rbx, [rbp - 48]
	mov dword ptr [rbp - 64], edi
	mov qword ptr [rbp - 60], rsi
	mov dword ptr [rbp - 52], edx
	mov qword ptr [rbp - 48], rax
	mov dword ptr [rbp - 40], 16
	nop
.L83070:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r15d
	mov rsi, rbx
	call r14
	test eax, eax
	jle .L8311e
	mov ecx, eax
	and ecx, 2147483647
	add rbx, rcx
	sub r15d, eax
	jne .L83070
	mov r15d, 16
	lea rbx, [rbp - 64]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L830b0:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r15d
	mov rsi, rbx
	call r14
	test eax, eax
	jle .L8311e
	mov ecx, eax
	and ecx, 2147483647
	add rbx, rcx
	sub r15d, eax
	jne .L830b0
	mov r14, qword ptr [rip + read_ptr]
	mov r15d, 4
	lea rbx, [rbp - 48]
	mov dword ptr [rbp - 48], 0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L830f0:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r15d
	mov rsi, rbx
	call r14
	test eax, eax
	jle .L83134
	mov ecx, eax
	and ecx, 2147483647
	add rbx, rcx
	sub r15d, eax
	jne .L830f0
	xor eax, eax
	cmp eax, dword ptr [rbp - 48]
	seto r15b
	jmp .L8313e
.L8311e:
	mov byte ptr [rip + is_ps5debug_broken_v1003], 1
.L83125:
	xor eax, eax
.L83127:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L83134:
	mov byte ptr [rip + is_ps5debug_broken_v1003], 1
	xor r15d, r15d
.L8313e:
	mov r12d, 8
	lea rbx, [rbp - 48]
	mov qword ptr [rbp - 48], 0
.L83150:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r12d
	mov rsi, rbx
	call r14
	test eax, eax
	jle .L8317a
	mov ecx, eax
	and ecx, 2147483647
	add rbx, rcx
	sub r12d, eax
	jne .L83150
	test r15b, r15b
	je .L83125
	jmp .L83186
.L8317a:
	mov byte ptr [rip + is_ps5debug_broken_v1003], 1
	test r15b, r15b
	je .L83125
.L83186:
	mov rax, qword ptr [rbp - 48]
	jmp .L83127
	int3
	int3
	int3
	int3
	.size allocate_game_memory_83030, . - allocate_game_memory_83030
.endif

// Changes the access rights of a memory range in the game.
.ifndef FROM_C_set_game_memory_protection_83190
	.section .text.set_game_memory_protection_83190,"ax",@progbits
	.globl set_game_memory_protection_83190
	.type set_game_memory_protection_83190,@function
set_game_memory_protection_83190:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	cmp dword ptr [rip + is_game_image_low_v1003], 0
	je .L832ea
	mov r13, qword ptr [rip + write_ptr]
	mov r15, qword ptr [rip + read_ptr]
	mov dword ptr [rbp - 72], edi
	mov qword ptr [rbp - 68], rsi
	mov dword ptr [rbp - 60], edx
	mov dword ptr [rbp - 56], ecx
	xor r14d, r14d
	movabs rbx, -4780008015851242548
	lea rcx, [rbp - 52]
.L831da:
	mov qword ptr [rbp - 52], rbx
	mov r12d, 12
	mov rbx, rcx
	mov dword ptr [rbp - 44], 20
	.byte 0x66,0x90
.L831f0:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r12d
	mov rsi, rbx
	call r13
	test eax, eax
	jle .L832dc
	mov ecx, eax
	and ecx, 2147483647
	add rbx, rcx
	sub r12d, eax
	jne .L831f0
	mov r12d, 20
	lea rbx, [rbp - 72]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L83230:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r12d
	mov rsi, rbx
	call r13
	test eax, eax
	jle .L832dc
	mov ecx, eax
	and ecx, 2147483647
	add rbx, rcx
	sub r12d, eax
	jne .L83230
	mov r12d, 4
	lea rbx, [rbp - 52]
	mov dword ptr [rbp - 52], 0
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L83270:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r12d
	mov rsi, rbx
	call r15
	test eax, eax
	jle .L832dc
	mov ecx, eax
	and ecx, 2147483647
	add rbx, rcx
	sub r12d, eax
	jne .L83270
	xor eax, eax
	movabs rbx, -4780008015851242548
	cmp eax, dword ptr [rbp - 52]
	jo .L83329
	cmp byte ptr [rip + is_ps5debug_broken_v1003], 0
	mov eax, 4294967295
	jne .L83329
	mov edi, 3000
	call qword ptr [rip + usleep_ptr]
	lea rcx, [rbp - 52]
	mov eax, 4294967295
	inc r14d
	cmp r14d, 300
	jne .L831da
	jmp .L83329
.L832dc:
	mov byte ptr [rip + is_ps5debug_broken_v1003], 1
	mov eax, 4294967295
	jmp .L83329
.L832ea:
	lea rbx, [rip + game_memory_lock_v1003]
	mov r14d, ecx
	mov r15, rsi
	mov r12d, edx
	mov rdi, rbx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov edx, r12d
	mov rsi, r15
	mov ecx, r14d
	.byte 0x67,0xe8,0x68,0x06,0xf8,0xff
	mov rdi, rbx
	mov r14d, eax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	neg r14d
	sbb eax, eax
.L83329:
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
	.size set_game_memory_protection_83190, . - set_game_memory_protection_83190
.endif

// Sends the debugger request that frees memory in the game.
.ifndef FROM_C_free_game_memory_83340
	.section .text.free_game_memory_83340,"ax",@progbits
	.globl free_game_memory_83340
	.type free_game_memory_83340,@function
free_game_memory_83340:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov r14, qword ptr [rip + write_ptr]
	movabs rax, -4780007998671373364
	mov r15d, 12
	lea rbx, [rbp - 36]
	mov dword ptr [rbp - 52], edi
	mov qword ptr [rbp - 48], rsi
	mov dword ptr [rbp - 40], edx
	mov qword ptr [rbp - 36], rax
	mov dword ptr [rbp - 28], 16
	nop dword ptr [rax]
.L83380:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r15d
	mov rsi, rbx
	call r14
	test eax, eax
	jle .L83425
	mov ecx, eax
	and ecx, 2147483647
	add rbx, rcx
	sub r15d, eax
	jne .L83380
	mov r15d, 16
	lea rbx, [rbp - 52]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L833c0:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r15d
	mov rsi, rbx
	call r14
	test eax, eax
	jle .L83425
	mov ecx, eax
	and ecx, 2147483647
	add rbx, rcx
	sub r15d, eax
	jne .L833c0
	mov r15, qword ptr [rip + read_ptr]
	mov r14d, 4
	lea rbx, [rbp - 36]
	mov dword ptr [rbp - 36], 0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L83400:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r14d
	mov rsi, rbx
	call r15
	test eax, eax
	jle .L83425
	mov ecx, eax
	and ecx, 2147483647
	add rbx, rcx
	sub r14d, eax
	jne .L83400
	jmp .L8342c
.L83425:
	mov byte ptr [rip + is_ps5debug_broken_v1003], 1
.L8342c:
	add rsp, 40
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
	.size free_game_memory_83340, . - free_game_memory_83340
.endif

// Writes bytes into the game's process, refusing execute only ranges.
.ifndef FROM_C_write_game_memory_83b50
	.section .text.write_game_memory_83b50,"ax",@progbits
	.globl write_game_memory_83b50
	.type write_game_memory_83b50,@function
write_game_memory_83b50:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1096
	cmp dword ptr [rip + is_game_image_low_v1003], 0
	mov r14d, ecx
	mov r15, rdx
	mov rbx, rsi
	je .L83d3a
	test r14d, r14d
	je .L83e1b
	movabs rcx, -4780008037326079028
	lea r12, [rbp - 52]
	mov dword ptr [rbp - 60], edi
.L83b94:
	mov eax, ebx
	mov edx, 4096
	mov r13d, 12
	mov dword ptr [rbp - 1128], edi
	mov qword ptr [rbp - 52], rcx
	mov qword ptr [rbp - 1124], rbx
	mov dword ptr [rbp - 44], 16
	and eax, 4095
	sub edx, eax
	cmp edx, r14d
	cmovae edx, r14d
	mov dword ptr [rbp - 56], edx
	mov dword ptr [rbp - 1116], edx
.L83bd0:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r13d
	mov rsi, r12
	call qword ptr [rip + write_ptr]
	test eax, eax
	jle .L83d29
	mov ecx, eax
	and ecx, 2147483647
	add r12, rcx
	sub r13d, eax
	jne .L83bd0
	mov r13d, 16
	lea r12, [rbp - 1128]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L83c10:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r13d
	mov rsi, r12
	call qword ptr [rip + write_ptr]
	test eax, eax
	jle .L83d29
	mov ecx, eax
	and ecx, 2147483647
	add r12, rcx
	sub r13d, eax
	jne .L83c10
	mov r13d, 4
	lea r12, [rbp - 52]
	mov dword ptr [rbp - 52], 0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L83c50:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r13d
	mov rsi, r12
	call qword ptr [rip + read_ptr]
	test eax, eax
	jle .L83d29
	mov ecx, eax
	and ecx, 2147483647
	add r12, rcx
	sub r13d, eax
	jne .L83c50
	xor eax, eax
	cmp eax, dword ptr [rbp - 52]
	jno .L83d30
	mov r13d, dword ptr [rbp - 56]
	mov r12, r15
	.byte 0x0f,0x1f,0x40,0x00
.L83c90:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r13d
	mov rsi, r12
	call qword ptr [rip + write_ptr]
	test eax, eax
	.byte 0x0f,0x8e,0x7f,0x00,0x00,0x00
	mov ecx, eax
	and ecx, 2147483647
	add r12, rcx
	sub r13d, eax
	jne .L83c90
	mov r13d, 4
	lea r12, [rbp - 52]
	mov dword ptr [rbp - 52], 0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L83cd0:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r13d
	mov rsi, r12
	call qword ptr [rip + read_ptr]
	test eax, eax
	jle .L83d29
	mov ecx, eax
	and ecx, 2147483647
	add r12, rcx
	sub r13d, eax
	jne .L83cd0
	xor eax, eax
	cmp eax, dword ptr [rbp - 52]
	jno .L83d30
	mov ecx, dword ptr [rbp - 56]
	mov edi, dword ptr [rbp - 60]
	lea r12, [rbp - 52]
	mov eax, ecx
	add rbx, rax
	add r15, rax
	xor eax, eax
	sub r14d, ecx
	movabs rcx, -4780008037326079028
	jne .L83b94
	jmp .L83f33
.L83d29:
	mov byte ptr [rip + is_ps5debug_broken_v1003], 1
.L83d30:
	mov eax, 4294967295
	jmp .L83f33
.L83d3a:
	lea rdi, [rip + game_memory_lock_v1003]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	movabs rax, 34359738368
	mov r12d, r14d
	lea rcx, [rax + 16384]
	cmp rbx, rcx
	setae cl
	add r12, rbx
	cmp r12, rax
	setbe al
	or al, cl
	jne .L83d7b
	.byte 0x67,0xe8,0xec,0xe2,0xf7,0xff
	cmp eax, 335544319
	ja .L83dac
.L83d7b:
	cmp dword ptr [rip + is_game_image_low_v1003], 0
	jne .L83e22
	mov rax, qword ptr [rip + game_image_base_v1003]
	lea rcx, [rax + 153927680]
	cmp rbx, rcx
	setae cl
	add rax, 4194304
	cmp r12, rax
	setbe al
	or al, cl
	jne .L83e22
.L83dac:
	mov eax, dword ptr [rip + memory_access_log_index_v1003]
	test rax, rax
	je .L83ee6
	lea edx, [rax - 1]
	mov esi, 63
	cmp edx, 63
	cmovb esi, edx
	cmp eax, 4
	jae .L83e86
	xor ecx, ecx
.L83dd4:
	mov esi, edx
	mov edx, 63
	lea rdi, [rip + memory_access_address_log_v1003]
	cmp rsi, 63
	cmovb rdx, rsi
	xor esi, esi
	sub rdx, rcx
	shl ecx, 3
	inc rdx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L83e00:
	lea r8, [rcx + 8*rsi]
	cmp qword ptr [rdi + r8], rbx
	je .L83f18
	inc rsi
	cmp rdx, rsi
	jne .L83e00
	jmp .L83edb
.L83e1b:
	xor eax, eax
	jmp .L83f33
.L83e22:
	cmp byte ptr [rip + is_game_code_locked_v1003], 1
	mov r8d, 4294967295
	jne .L83f1e
	lea r12, [rbp - 1128]
	mov edx, 1064
	xor esi, esi
	mov rdi, r12
	call qword ptr [rip + memset_ptr]
	.byte 0x0f,0x1f,0x40,0x00
.L83e50:
	mov r13d, r14d
	test r14d, r14d
	je .L83e7b
	mov rdi, rbx
	mov rsi, r15
	mov edx, r13d
	mov rcx, r12
	call write_game_memory_direct_93ce0
	mov ecx, eax
	mov r14d, r13d
	add rbx, rcx
	add r15, rcx
	sub r14d, eax
	test eax, eax
	jg .L83e50
.L83e7b:
	neg r13d
	sbb r8d, r8d
	jmp .L83f1e
.L83e86:
	inc esi
	vmovq xmm0, rbx
	xor r8d, r8d
	lea r9, [rip + memory_access_address_log_v1003]
	mov edi, esi
	mov ecx, esi
	shr edi, 2
	and ecx, 124
	shl rdi, 5
	vpbroadcastq ymm0, xmm0
	add rdi, -32
	.byte 0x66,0x90
.L83eb0:
	vpcmpeqq ymm1, ymm0, ymmword ptr [r8 + r9]
	vmovmskpd r10d, ymm1
	test r10d, r10d
	jne .L83ec8
	cmp rdi, r8
	lea r8, [r8 + 32]
	jne .L83eb0
.L83ec8:
	mov r8d, 4294967295
	test r10b, r10b
	jne .L83f1e
	cmp ecx, esi
	jne .L83dd4
.L83edb:
	mov r8d, 4294967295
	cmp eax, 63
	ja .L83f1e
.L83ee6:
	lea ecx, [rax + 1]
	lea rdi, [rip + aGuardS0xLxUByt]
	lea rsi, [rip + aWriteTo]
	mov rdx, rbx
	mov dword ptr [rip + memory_access_log_index_v1003], ecx
	lea rcx, [rip + memory_access_address_log_v1003]
	mov qword ptr [rcx + 8*rax], rbx
	mov ecx, r14d
	xor eax, eax
	vzeroupper
	call log_printf_7eef0
.L83f18:
	mov r8d, 4294967295
.L83f1e:
	lea rdi, [rip + game_memory_lock_v1003]
	mov ebx, r8d
	vzeroupper
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov eax, ebx
.L83f33:
	add rsp, 1096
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
	.size write_game_memory_83b50, . - write_game_memory_83b50
.endif

// Checks once a second whether the game process is gone three times in a row.
.ifndef FROM_C_is_game_closed_907e0
	.section .text.is_game_closed_907e0,"ax",@progbits
	.globl is_game_closed_907e0
	.type is_game_closed_907e0,@function
is_game_closed_907e0:
	xor eax, eax
	cmp rdi, qword ptr [rip + game_process_long_5210410]
	jb .L9083d
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	add rdi, 1000
	xor ebx, ebx
	mov qword ptr [rip + game_process_long_5210410], rdi
	xor edi, edi
	call find_game_process_id_7f0c0
	mov ecx, dword ptr [rip + game_process_int_5210418]
	mov edx, 3
	inc ecx
	test eax, eax
	cmovle edx, ecx
	cmp eax, dword ptr [rip + game_process_pid_v1003]
	cmove edx, ebx
	cmp eax, -2
	cmove edx, ebx
	xor eax, eax
	cmp edx, 3
	mov dword ptr [rip + game_process_int_5210418], edx
	setge al
	add rsp, 8
	pop rbx
	pop rbp
.L9083d:
	ret
	int3
	int3
	.size is_game_closed_907e0, . - is_game_closed_907e0
.endif

// Reads game memory by kernel copy or by the debugger, whichever is in use.
.ifndef FROM_C_read_menu_memory_908c0
	.section .text.read_menu_memory_908c0,"ax",@progbits
	.globl read_menu_memory_908c0
	.type read_menu_memory_908c0,@function
read_menu_memory_908c0:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov ecx, edx
	mov rdx, rsi
	mov rsi, rdi
	je .L908e0
	mov rdi, rsi
	mov rsi, rdx
	mov edx, ecx
	xor ecx, ecx
	jmp copy_game_memory_direct_944a0
.L908e0:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	jmp read_game_memory_81670
	int3
	int3
	int3
	int3
	int3
	.size read_menu_memory_908c0, . - read_menu_memory_908c0
.endif

// Asks the debugger for its version and platform and classifies the answer.
.ifndef FROM_C_check_debugger_version_93110
	.section .text.check_debugger_version_93110,"ax",@progbits
	.globl check_debugger_version_93110
	.type check_debugger_version_93110,@function
check_debugger_version_93110:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 536
	mov r12, qword ptr [rip + write_ptr]
	movabs rax, -4827853294398686260
	mov rbx, rdi
	mov r15d, 12
	lea r14, [rbp - 576]
	mov dword ptr [rbp - 56], 0
	mov dword ptr [rbp - 52], 0
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 576], rax
	mov dword ptr [rbp - 568], 0
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L93180:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r15d
	mov rsi, r14
	call r12
	test eax, eax
	jle .L931f5
	mov ecx, eax
	and ecx, 2147483647
	add r14, rcx
	sub r15d, eax
	jne .L93180
	mov r13, qword ptr [rip + read_ptr]
	mov r15d, 4
	lea r14, [rbp - 44]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L931c0:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r15d
	mov rsi, r14
	call r13
	test eax, eax
	jle .L931f5
	mov ecx, eax
	and ecx, 2147483647
	add r14, rcx
	sub r15d, eax
	jne .L931c0
	mov r15d, dword ptr [rbp - 44]
	lea eax, [r15 - 513]
	cmp eax, 4294966783
	ja .L93213
.L931f5:
	mov byte ptr [rip + is_ps5debug_broken_v1003], 1
	mov eax, 1
.L93201:
	add rsp, 536
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L93213:
	lea r14, [rbp - 576]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L93220:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r15d
	mov rsi, r14
	call r13
	test eax, eax
	jle .L931f5
	mov ecx, eax
	and ecx, 2147483647
	add r14, rcx
	sub r15d, eax
	jne .L93220
	mov eax, dword ptr [rbp - 44]
	lea r14, [rbp - 576]
	mov edx, 255
	mov rdi, rbx
	mov rsi, r14
	mov byte ptr [rbp + rax - 576], 0
	call qword ptr [rip + strncpy_ptr]
	mov r15, qword ptr [rip + strstr_ptr]
	lea rsi, [rip + aV_2]
	mov rdi, rbx
	mov byte ptr [rbx + 255], 0
	call r15
	mov rcx, r15
	lea rsi, [rip + aPs5debugNg]
	mov rdi, rbx
	mov r15, rax
	call rcx
	test rax, rax
	setne al
	test r15, r15
	setne cl
	and cl, al
	mov eax, 2
	cmp cl, 1
	jne .L93201
	add r15, 2
	lea rsi, [rip + aDDD]
	lea rdx, [rbp - 56]
	lea rcx, [rbp - 52]
	lea r8, [rbp - 48]
	xor eax, eax
	mov rdi, r15
	call qword ptr [rip + sscanf_ptr]
	cmp eax, 2
	jge .L932e0
	mov eax, 2
	jmp .L93201
.L932e0:
	imul eax, dword ptr [rbp - 56], 10000
	imul ebx, dword ptr [rbp - 52], 100
	add ebx, eax
	add ebx, dword ptr [rbp - 48]
	.byte 0x67,0xe8,0x6a,0xed,0xf6,0xff
	xor ecx, ecx
	cmp eax, 335544320
	setae cl
	lea eax, [4*rcx + 10300]
	cmp ebx, eax
	mov eax, 2
	jl .L93201
	movabs rax, -4827853290103718964
	mov ebx, 12
	mov word ptr [rbp - 44], 0
	mov qword ptr [rbp - 576], rax
	mov dword ptr [rbp - 568], 0
.L9333a:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, ebx
	mov rsi, r14
	call r12
	test eax, eax
	jle .L9339b
	mov ecx, eax
	and ecx, 2147483647
	add r14, rcx
	sub ebx, eax
	jne .L9333a
	mov r14d, 2
	lea rbx, [rbp - 44]
.L93366:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r14d
	mov rsi, rbx
	call r13
	test eax, eax
	jle .L9339b
	mov ecx, eax
	and ecx, 2147483647
	add rbx, rcx
	sub r14d, eax
	jne .L93366
	xor eax, eax
	cmp word ptr [rbp - 44], 5
	setne al
	lea eax, [rax + 2*rax]
	jmp .L93201
.L9339b:
	mov byte ptr [rip + is_ps5debug_broken_v1003], 1
	mov eax, 3
	jmp .L93201
	int3
	int3
	int3
	int3
	.size check_debugger_version_93110, . - check_debugger_version_93110
.endif

// Reads an exact number of bytes from the debugger socket.
.ifndef FROM_C_read_debugger_bytes_933b0
	.section .text.read_debugger_bytes_933b0,"ax",@progbits
	.globl read_debugger_bytes_933b0
	.type read_debugger_bytes_933b0,@function
read_debugger_bytes_933b0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	xor ebx, ebx
	test esi, esi
	je .L93401
	mov r12, qword ptr [rip + read_ptr]
	mov r14d, esi
	mov r15, rdi
	.byte 0x66,0x90
.L933d0:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	movsxd rdx, r14d
	mov rsi, r15
	call r12
	test eax, eax
	jle .L933f5
	mov ecx, eax
	and ecx, 2147483647
	add r15, rcx
	sub r14d, eax
	jne .L933d0
	jmp .L93401
.L933f5:
	mov byte ptr [rip + is_ps5debug_broken_v1003], 1
	mov ebx, 4294967295
.L93401:
	mov eax, ebx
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
	.size read_debugger_bytes_933b0, . - read_debugger_bytes_933b0
.endif

// Reads game memory with the debugger or the locked ptrace path.
.ifndef FROM_C_read_game_memory_locked_93590
	.section .text.read_game_memory_locked_93590,"ax",@progbits
	.globl read_game_memory_locked_93590
	.type read_game_memory_locked_93590,@function
read_game_memory_locked_93590:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	cmp dword ptr [rip + is_game_image_low_v1003], 0
	mov r15d, edx
	mov rbx, rsi
	mov r14, rdi
	je .L935c9
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r14
	mov rdx, rbx
	mov ecx, r15d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp read_game_memory_81670
.L935c9:
	lea r12, [rip + game_memory_lock_v1003]
	mov rdi, r12
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov ecx, r15d
	mov rsi, r14
	mov rdx, rbx
	.byte 0x67,0xe8,0x02,0x34,0xf7,0xff
	mov rdi, r12
	mov ebx, eax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	neg ebx
	sbb eax, eax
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
	int3
	int3
	int3
	.size read_game_memory_locked_93590, . - read_game_memory_locked_93590
.endif

// Changes the protection of a range in the game when the kernel path is used.
.ifndef FROM_C_protect_game_range_93ad0
	.section .text.protect_game_range_93ad0,"ax",@progbits
	.globl protect_game_range_93ad0
	.type protect_game_range_93ad0,@function
protect_game_range_93ad0:
	cmp dword ptr [rip + is_game_image_low_v1003], 0
	mov eax, 2
	je .L93adf
	ret
.L93adf:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	lea r12, [rip + game_memory_lock_v1003]
	mov r14, rdi
	mov ebx, edx
	mov r15d, esi
	mov rdi, r12
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov edx, r15d
	mov rsi, r14
	mov ecx, ebx
	.byte 0x67,0xe8,0x6a,0xfe,0xf6,0xff
	mov rdi, r12
	mov ebx, eax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	neg ebx
	sbb eax, eax
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size protect_game_range_93ad0, . - protect_game_range_93ad0
.endif

// Reads or writes game memory through the kernel with range guards.
.ifndef FROM_C_copy_game_memory_direct_944a0
	.section .text.copy_game_memory_direct_944a0,"ax",@progbits
	.globl copy_game_memory_direct_944a0
	.type copy_game_memory_direct_944a0,@function
copy_game_memory_direct_944a0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1080
	mov r14, rdi
	lea rdi, [rip + game_memory_lock_v1003]
	mov dword ptr [rbp - 44], ecx
	mov r15d, edx
	mov rbx, rsi
	call qword ptr [rip + pthread_mutex_lock_ptr]
	movabs rax, 34359738368
	mov edx, r15d
	mov r11d, dword ptr [rip + is_game_image_low_v1003]
	lea rcx, [rax + 16384]
	lea r13, [r14 + rdx]
	mov qword ptr [rbp - 56], rdx
	cmp r14, rcx
	setae cl
	cmp r13, rax
	setbe al
	or al, cl
	mov eax, r11d
	jne .L9451c
	mov r12d, r11d
	.byte 0x67,0xe8,0x54,0xdb,0xf6,0xff
	mov r11d, r12d
	cmp eax, 335544319
	ja .L9454f
	mov eax, dword ptr [rip + is_game_image_low_v1003]
.L9451c:
	mov r12b, 1
	test eax, eax
	jne .L94659
	mov rax, qword ptr [rip + game_image_base_v1003]
	lea rcx, [rax + 153927680]
	cmp r14, rcx
	setae cl
	add rax, 4194304
	cmp r13, rax
	setbe al
	or al, cl
	jne .L94659
.L9454f:
	mov eax, dword ptr [rip + memory_access_log_index_v1003]
	test rax, rax
	je .L9460a
	lea edx, [rax - 1]
	mov esi, 63
	cmp edx, 63
	cmovb esi, edx
	cmp eax, 4
	jae .L945b8
	xor ecx, ecx
.L94573:
	mov esi, edx
	mov edx, 63
	lea rdi, [rip + memory_access_address_log_v1003]
	cmp rsi, 63
	cmovb rdx, rsi
	xor esi, esi
	sub rdx, rcx
	shl ecx, 3
	inc rdx
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L945a0:
	lea r8, [rcx + 8*rsi]
	cmp qword ptr [rdi + r8], r14
	je .L94656
	inc rsi
	cmp rdx, rsi
	jne .L945a0
	jmp .L94605
.L945b8:
	inc esi
	vmovq xmm0, r14
	xor r8d, r8d
	lea r9, [rip + memory_access_address_log_v1003]
	mov edi, esi
	mov ecx, esi
	shr edi, 2
	and ecx, 124
	shl rdi, 5
	vpbroadcastq ymm0, xmm0
	add rdi, -32
.L945e0:
	vpcmpeqq ymm1, ymm0, ymmword ptr [r8 + r9]
	vmovmskpd r10d, ymm1
	test r10d, r10d
	jne .L945f8
	cmp rdi, r8
	lea r8, [r8 + 32]
	jne .L945e0
.L945f8:
	test r10b, r10b
	jne .L94656
	cmp ecx, esi
	jne .L94573
.L94605:
	cmp eax, 63
	ja .L94656
.L9460a:
	cmp dword ptr [rbp - 44], 0
	lea ecx, [rax + 1]
	lea rsi, [rip + aWriteTo]
	lea rdi, [rip + aGuardS0xLxUByt]
	mov rdx, r14
	mov r13d, r11d
	mov dword ptr [rip + memory_access_log_index_v1003], ecx
	lea rcx, [rip + memory_access_address_log_v1003]
	mov qword ptr [rcx + 8*rax], r14
	lea rax, [rip + aReadOf]
	mov ecx, r15d
	cmove rsi, rax
	xor eax, eax
	xor r12d, r12d
	vzeroupper
	call log_printf_7eef0
	mov r11d, r13d
	jmp .L94659
.L94656:
	xor r12d, r12d
.L94659:
	mov r13d, 4294967295
	test r11d, r11d
	je .L946f0
	test r12b, r12b
	je .L9478f
	test r15d, r15d
	je .L946e8
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L94680:
	mov eax, r14d
	mov r12d, 4096
	mov edi, dword ptr [rip + game_process_pid_v1003]
	and eax, 4095
	sub r12d, eax
	cmp r12d, r15d
	cmovae r12d, r15d
	cmp dword ptr [rbp - 44], 0
	je .L946c0
	mov rsi, rbx
	mov rdx, r14
	mov rcx, r12
	vzeroupper
	.byte 0x67,0xe8,0x8a,0x27,0xf7,0xff
	jmp .L946d2
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L946c0:
	mov rsi, r14
	mov rdx, rbx
	mov rcx, r12
	vzeroupper
	.byte 0x67,0xe8,0x2e,0x28,0xf7,0xff
.L946d2:
	mov r13d, eax
	test eax, eax
	jne .L9478f
	add r14, r12
	add rbx, r12
	sub r15d, r12d
	jne .L94680
.L946e8:
	xor r13d, r13d
	jmp .L9478f
.L946f0:
	test r12b, r12b
	je .L9478f
	cmp dword ptr [rbp - 44], 0
	je .L9470c
	test byte ptr [rip + is_game_code_locked_v1003], 1
	je .L9478f
.L9470c:
	cmp dword ptr [rbp - 44], 0
	je .L94760
	lea r12, [rbp - 1120]
	mov edx, 1064
	xor esi, esi
	mov rdi, r12
	vzeroupper
	call qword ptr [rip + memset_ptr]
	.byte 0x0f,0x1f,0x40,0x00
.L94730:
	mov r13d, r15d
	test r15d, r15d
	je .L9475b
	mov rdi, r14
	mov rsi, rbx
	mov edx, r13d
	mov rcx, r12
	call write_game_memory_direct_93ce0
	mov ecx, eax
	mov r15d, r13d
	add r14, rcx
	add rbx, rcx
	sub r15d, eax
	test eax, eax
	jg .L94730
.L9475b:
	neg r13d
	jmp .L9478c
.L94760:
	mov r15, qword ptr [rbp - 56]
	mov rdi, rbx
	xor esi, esi
	mov rdx, r15
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r14
	mov rdx, rbx
	mov rcx, r15
	.byte 0x67,0xe8,0x66,0x22,0xf7,0xff
	neg eax
.L9478c:
	sbb r13d, r13d
.L9478f:
	lea rdi, [rip + game_memory_lock_v1003]
	vzeroupper
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov eax, r13d
	add rsp, 1080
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
	.size copy_game_memory_direct_944a0, . - copy_game_memory_direct_944a0
.endif

// Writes game memory by kernel copy or by the debugger, whichever is in use.
.ifndef FROM_C_write_menu_memory_947c0
	.section .text.write_menu_memory_947c0,"ax",@progbits
	.globl write_menu_memory_947c0
	.type write_menu_memory_947c0,@function
write_menu_memory_947c0:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov ecx, edx
	mov rdx, rsi
	mov rsi, rdi
	je .L947e3
	mov rdi, rsi
	mov rsi, rdx
	mov edx, ecx
	mov ecx, 1
	jmp copy_game_memory_direct_944a0
.L947e3:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	jmp write_game_memory_83b50
	int3
	int3
	.size write_menu_memory_947c0, . - write_menu_memory_947c0
.endif

// Writes a buffer into the game without crossing 4 KB pages.
.ifndef FROM_C_write_game_memory_paged_b00a0
	.section .text.write_game_memory_paged_b00a0,"ax",@progbits
	.globl write_game_memory_paged_b00a0
	.type write_game_memory_paged_b00a0,@function
write_game_memory_paged_b00a0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	xor ebx, ebx
	test edx, edx
	je .Lb012d
	mov r14d, edx
	mov r15, rsi
	mov r12, rdi
	nop dword ptr [rax]
.Lb00c0:
	mov eax, r12d
	mov r13d, 4096
	and eax, 4095
	sub r13d, eax
	cmp r13d, r14d
	cmovae r13d, r14d
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lb0100
	mov rdi, r12
	mov rsi, r15
	mov edx, r13d
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	je .Lb0118
	jmp .Lb0128
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lb0100:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r12
	mov rdx, r15
	mov ecx, r13d
	call write_game_memory_83b50
	test eax, eax
	jne .Lb0128
.Lb0118:
	mov eax, r13d
	add r12, rax
	add r15, rax
	sub r14d, r13d
	jne .Lb00c0
	jmp .Lb012d
.Lb0128:
	mov ebx, 4294967295
.Lb012d:
	mov eax, ebx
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
	.size write_game_memory_paged_b00a0, . - write_game_memory_paged_b00a0
.endif

// Writes a block to game memory in pieces that do not cross a 4 KB page.
.ifndef FROM_C_write_game_memory_paged_dfe60
	.section .text.write_game_memory_paged_dfe60,"ax",@progbits
	.globl write_game_memory_paged_dfe60
	.type write_game_memory_paged_dfe60,@function
write_game_memory_paged_dfe60:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, edx
	mov r14, rsi
	mov r15, rdi
	jmp .Ldfea4
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldfe80:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r15
	mov rdx, r14
	mov ecx, r12d
	call write_game_memory_83b50
.Ldfe94:
	mov ecx, r12d
	sub ebx, r12d
	add r15, rcx
	add r14, rcx
	test eax, eax
	jne .Ldfee2
.Ldfea4:
	test ebx, ebx
	je .Ldfede
	mov eax, r15d
	mov r12d, 4096
	and eax, 4095
	sub r12d, eax
	cmp r12d, ebx
	cmovae r12d, ebx
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Ldfe80
	mov rdi, r15
	mov rsi, r14
	mov edx, r12d
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .Ldfe94
.Ldfede:
	xor eax, eax
	jmp .Ldfee7
.Ldfee2:
	mov eax, 4294967295
.Ldfee7:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size write_game_memory_paged_dfe60, . - write_game_memory_paged_dfe60
.endif
