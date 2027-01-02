// The exact code of loader/versions.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Reads the system software version with a sysctl.
.ifndef FROM_C_get_firmware_version
	.section .text.get_firmware_version,"ax",@progbits
	.globl get_firmware_version
	.type get_firmware_version,@function
get_firmware_version:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov qword ptr [rbp - 16], 0
	xor ebx, ebx
	lea rcx, [rbp - 16]
	mov edi, 649
	mov esi, 2
	mov edx, 8
	xor eax, eax
	.byte 0x67,0xe8,0x05,0xe3,0xff,0xff
	test rax, rax
	jne .L209c
	mov rax, qword ptr [rbp - 16]
	test rax, rax
	je .L209c
	mov ebx, dword ptr [rax + 20]
.L209c:
	mov eax, ebx
	add rsp, 8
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
	.size get_firmware_version, . - get_firmware_version
.endif

// Finds the version marker in the carried menu image and copies the version text out.
.ifndef FROM_C_read_menu_version_text
	.section .text.read_menu_version_text,"ax",@progbits
	.globl read_menu_version_text
	.type read_menu_version_text,@function
read_menu_version_text:
	lea rax, [rip + data_b4d1c0]
	lea rcx, [rax + 17]
	cmp rcx, qword ptr [rip + versions_pointer_a728a0]
	jae .L12175
	vmovdqa xmm0, xmmword ptr [rip + versions_block_ab8d80]
	lea rcx, [rip + data_e1bab8]
	mov rdx, rax
	lea rsi, [rcx - 18]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L12120:
	vpxor xmm1, xmm0, xmmword ptr [rdx]
	vptest xmm1, xmm1
	je .L12136
	cmp rdx, rsi
	lea rdx, [rdx + 1]
	jne .L12120
	jmp .L12175
.L12136:
	mov esi, 16
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L12140:
	lea r8, [rdx + rsi]
	cmp r8, rcx
	jae .L12166
	movzx r8d, byte ptr [r8]
	cmp r8b, 32
	jb .L12166
	mov byte ptr [rdi + rsi - 16], r8b
	inc rsi
	cmp rsi, 40
	jne .L12140
	mov byte ptr [rdi + 24], 0
	ret
.L12166:
	mov byte ptr [rdi + rsi - 16], 0
	cmp rsi, 16
	jne .L1221e
.L12175:
	lea rcx, [rax + 29]
	cmp rcx, qword ptr [rip + versions_pointer_a728a0]
	jae .L121cd
	vmovdqa xmm0, xmmword ptr [rip + versions_block_ab8870]
	vmovdqa xmm1, xmmword ptr [rip + versions_block_ab8000]
	lea rcx, [rip + data_e1bab8]
	mov rdx, rcx
	sub rdx, rax
	add rax, 28
	add rdx, -29
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L121b0:
	vpxor xmm2, xmm0, xmmword ptr [rax - 16]
	vpxor xmm3, xmm1, xmmword ptr [rax - 28]
	vpor xmm2, xmm3, xmm2
	vptest xmm2, xmm2
	je .L121e8
	inc rax
	dec rdx
	jne .L121b0
.L121cd:
	lea rdx, [rip + aBuildS]
	lea rcx, [rip + aDec292026]
	mov esi, 32
	xor eax, eax
	jmp qword ptr [rip + snprintf_ptr]
.L121e8:
	xor edx, edx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L121f0:
	lea rsi, [rax + rdx]
	cmp rsi, rcx
	jae .L1221a
	movzx esi, byte ptr [rsi]
	cmp sil, 126
	je .L1221a
	cmp sil, 32
	jb .L1221a
	mov byte ptr [rdi + rdx], sil
	inc rdx
	cmp rdx, 24
	jne .L121f0
	mov edx, 24
.L1221a:
	mov byte ptr [rdi + rdx], 0
.L1221e:
	ret
	int3
	.size read_menu_version_text, . - read_menu_version_text
.endif

// Compares regions of the game's memory against known fingerprints of the supported build.
.ifndef FROM_C_check_game_fingerprint
	.section .text.check_game_fingerprint,"ax",@progbits
	.globl check_game_fingerprint
	.type check_game_fingerprint,@function
check_game_fingerprint:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 392
	lea rsi, [rbp - 368]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	mov rax, qword ptr [rbp - 368]
	movabs rdx, 4835703278458516699
	xor r13d, r13d
	lea r14, [rip + versions_data_a34400]
	xor r15d, r15d
	mov qword ptr [rbp - 80], rax
	mulx rax, rax, qword ptr [rbp - 360]
	mov dword ptr [rbp - 60], 0
	mov dword ptr [rbp - 52], 0
	mov dword ptr [rbp - 44], 0
	mov dword ptr [rbp - 56], 0
	mov dword ptr [rbp - 48], 0
	shr rax, 18
	mov qword ptr [rbp - 88], rax
	jmp .L1319c
	.byte 0x66,0x90
.L13180:
	cmp r15, 2
	mov dword ptr [rbp - 60], 1
	adc dword ptr [rbp - 56], 0
.L1318f:
	inc r15
	cmp r15, 6
	je .L13589
.L1319c:
	cmp dword ptr [rip + is_game_image_low], 0
	vpxor xmm0, xmm0, xmm0
	lea rbx, [r15 + 2*r15]
	vmovdqu ymmword ptr [rbp - 128], ymm0
	vmovdqu ymmword ptr [rbp - 160], ymm0
	je .L13200
	mov rax, qword ptr [r14 + 8*rbx]
	mov rsi, qword ptr [rip + game_image_base]
	mov r12d, dword ptr [r14 + 8*rbx + 8]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 160]
	add rsi, rax
	mov ecx, r12d
	mov qword ptr [rbp - 72], rax
	vzeroupper
	call read_game_memory
	test eax, eax
	je .L13267
	jmp .L1357f
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13200:
	mov rax, qword ptr [r14 + 8*rbx]
	mov r14, qword ptr [rip + game_image_base]
	lea rdi, [rip + mutex]
	mov qword ptr [rbp - 72], rax
	add r14, rax
	lea rax, [rip + versions_data_a34400]
	mov r12d, dword ptr [rax + 8*rbx + 8]
	vzeroupper
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, dword ptr [rip + pid]
	mov rsi, r14
	lea rdx, [rbp - 160]
	mov rcx, r12
	.byte 0x67,0xe8,0xa9,0x37,0xff,0xff
	lea rdi, [rip + mutex]
	mov r14d, eax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	test r14d, r14d
	lea r14, [rip + versions_data_a34400]
	jne .L1357f
.L13267:
	mov rsi, qword ptr [r14 + 8*rbx + 16]
	lea rdi, [rbp - 432]
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	cmp r15, 2
	jb .L13290
	mov rax, qword ptr [rip + game_image_base]
	add qword ptr [rbp - 432], rax
.L13290:
	cmp r12d, 1
	mov eax, r12d
	vpxor xmm8, xmm8, xmm8
	vpcmpeqd xmm9, xmm9, xmm9
	adc eax, 0
	cmp r12d, 4
	jae .L132c0
	mov edx, 1
	xor ecx, ecx
	jmp .L133f0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L132c0:
	cmp r12d, 32
	jae .L132e0
	mov edx, 1
	xor ecx, ecx
	jmp .L13399
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L132e0:
	mov ecx, eax
	vpxor xmm0, xmm0, xmm0
	xor edx, edx
	vpxor xmm1, xmm1, xmm1
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	and ecx, -32
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13300:
	vmovq xmm4, qword ptr [rbp + rdx - 160]
	vmovq xmm5, qword ptr [rbp + rdx - 152]
	vmovq xmm6, qword ptr [rbp + rdx - 144]
	vmovq xmm7, qword ptr [rbp + rdx - 136]
	add rdx, 32
	vpcmpeqb xmm4, xmm8, xmm4
	vpxor xmm4, xmm9, xmm4
	vpmovsxbw xmm4, xmm4
	vpor xmm0, xmm0, xmm4
	vpcmpeqb xmm4, xmm8, xmm5
	vpxor xmm4, xmm9, xmm4
	vpmovsxbw xmm4, xmm4
	vpor xmm1, xmm1, xmm4
	vpcmpeqb xmm4, xmm8, xmm6
	vpxor xmm4, xmm9, xmm4
	vpmovsxbw xmm4, xmm4
	vpor xmm2, xmm2, xmm4
	vpcmpeqb xmm4, xmm8, xmm7
	vpxor xmm4, xmm9, xmm4
	vpmovsxbw xmm4, xmm4
	vpor xmm3, xmm3, xmm4
	cmp rcx, rdx
	jne .L13300
	vpor xmm0, xmm1, xmm0
	xor edx, edx
	vpor xmm0, xmm2, xmm0
	vpor xmm0, xmm3, xmm0
	vpsllw xmm0, xmm0, 15
	vpmovmskb esi, xmm0
	test esi, 43690
	sete dl
	cmp ecx, eax
	je .L13404
	test al, 28
	je .L133f0
.L13399:
	test edx, edx
	mov rsi, rcx
	mov ecx, eax
	sete dl
	and ecx, -4
	vmovd xmm0, edx
	vpbroadcastb xmm0, xmm0
	nop
.L133b0:
	vmovd xmm1, dword ptr [rbp + rsi - 160]
	add rsi, 4
	vpcmpeqb xmm1, xmm8, xmm1
	vpxor xmm1, xmm9, xmm1
	vpmovsxbd xmm1, xmm1
	vpor xmm0, xmm0, xmm1
	cmp rcx, rsi
	jne .L133b0
	xor edx, edx
	vptest xmm0, xmmword ptr [rip + versions_block_ab7070]
	sete dl
	cmp ecx, eax
	je .L13404
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L133f0:
	cmp byte ptr [rbp + rcx - 160], 0
	cmovne edx, r13d
	inc rcx
	cmp rax, rcx
	jne .L133f0
.L13404:
	test edx, edx
	jne .L13180
	mov eax, dword ptr [rbp - 48]
	mov edx, dword ptr [rbp - 44]
	cmp r15, 2
	mov ecx, 1
	cmovb eax, ecx
	cmovae edx, ecx
	mov dword ptr [rbp - 48], eax
	mov dword ptr [rbp - 44], edx
	cmp r15, 1
	jne .L13480
	cmp byte ptr [rbp - 160], -23
	jne .L13480
	lea edx, [r12 - 8]
	lea rdi, [rbp - 152]
	lea rsi, [rbp - 424]
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L13480
	movsxd rax, dword ptr [rbp - 159]
	mov rcx, qword ptr [rip + game_image_base]
	lea rsi, [rcx + rax + 117948885]
	add rcx, 247234560
	cmp rsi, rcx
	jae .L1356c
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L13480:
	lea rdi, [rbp - 160]
	lea rsi, [rbp - 432]
	mov rdx, r12
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L1318f
	cmp r12d, 1
	mov qword ptr [rbp - 96], r15
	mov r15, qword ptr [rip + sprintf_ptr]
	mov eax, 16
	vpxor xmm0, xmm0, xmm0
	lea r14, [rbp - 368]
	lea r13, [rip + a02x]
	mov byte ptr [rbp - 176], 0
	adc r12d, 0
	vmovdqu ymmword ptr [rbp - 208], ymm0
	vmovdqu ymmword ptr [rbp - 240], ymm0
	vmovdqu ymmword ptr [rbp - 272], ymm0
	vmovdqu ymmword ptr [rbp - 304], ymm0
	vmovdqu ymmword ptr [rbp - 336], ymm0
	vmovdqu ymmword ptr [rbp - 368], ymm0
	cmp r12d, 16
	cmovae r12d, eax
	xor ebx, ebx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L13510:
	movzx edx, byte ptr [rbp + rbx - 160]
	mov rdi, r14
	mov rsi, r13
	xor eax, eax
	vzeroupper
	call r15
	inc rbx
	add r14, 3
	cmp r12, rbx
	jne .L13510
	mov rsi, qword ptr [rbp - 72]
	add rsi, qword ptr [rip + game_image_base]
	lea rdi, [rip + aFingerprint0xL]
	lea rdx, [rbp - 368]
	xor eax, eax
	call log_printf
	mov r15, qword ptr [rbp - 96]
	lea r14, [rip + versions_data_a34400]
	xor r13d, r13d
	mov dword ptr [rbp - 52], 1
	jmp .L1318f
.L1356c:
	lea rdi, [rip + aPlayerPedIdSta]
	xor eax, eax
	call log_printf
	jmp .L1318f
.L1357f:
	mov eax, 4294967295
	jmp .L13629
.L13589:
	mov eax, dword ptr [rip + game_version_match_count]
	mov edx, dword ptr [rbp - 48]
	mov esi, dword ptr [rbp - 44]
	mov r14d, dword ptr [rbp - 52]
	xor ecx, ecx
	inc eax
	test edx, edx
	mov dword ptr [rip + engine_checksum_mismatch], r14d
	cmove ecx, eax
	test esi, esi
	cmove ecx, esi
	mov dword ptr [rip + game_version_match_count], ecx
	test edx, edx
	je .L135c8
	cmp dword ptr [rbp - 56], 0
	jne .L135c8
	mov dword ptr [rip + is_game_image_low], 1
.L135c8:
	mov ebx, dword ptr [rbp - 60]
	mov eax, ebx
	or eax, r14d
	jne .L13622
	lea rsi, [rbp - 368]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	mov eax, dword ptr [rbp - 368]
	lea rdi, [rip + aFingerprintOkU]
	mov esi, 6
	mulx rdx, rdx, qword ptr [rbp - 360]
	sub eax, dword ptr [rbp - 80]
	imul eax, eax, 1000
	shr rdx, 18
	sub edx, dword ptr [rbp - 88]
	add edx, eax
	xor eax, eax
	call log_printf
.L13622:
	neg ebx
	sbb eax, eax
	or eax, r14d
.L13629:
	add rsp, 392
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
	.size check_game_fingerprint, . - check_game_fingerprint
.endif

// Checks hashes of the game's script handlers, function tables and constants.
.ifndef FROM_C_verify_script_engine_checksums
	.section .text.verify_script_engine_checksums,"ax",@progbits
	.globl verify_script_engine_checksums
	.type verify_script_engine_checksums,@function
verify_script_engine_checksums:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov esi, 170754608
	add rsi, qword ptr [rip + game_image_base]
	movabs rax, -5958328707578349470
	lea rdi, [rip + aTheScriptInter]
	mov edx, 530
	mov ecx, 8
	mov r8d, 139
	mov r9d, 1
	mov qword ptr [rsp], rax
	call verify_data_checksum
	mov esi, 170709960
	add rsi, qword ptr [rip + game_image_base]
	mov rbx, rax
	movabs rax, 7334680132601062071
	lea rdi, [rip + aClassAndFuncti]
	mov edx, 650
	mov ecx, 8192
	mov r8d, 4294967295
	mov r9d, 1
	mov qword ptr [rsp], rax
	call verify_data_checksum
	mov esi, 154583296
	add rsi, qword ptr [rip + game_image_base]
	mov r14, rax
	movabs rax, 8616895166666879510
	lea rdi, [rip + aConstants]
	mov edx, 62
	mov ecx, 262144
	mov r8d, 4294967295
	xor r9d, r9d
	or r14, rbx
	mov qword ptr [rsp], rax
	call verify_data_checksum
	mov edx, dword ptr [rip + engine_checksum_mismatch]
	or rax, r14
	xor ecx, ecx
	or rdx, rax
	sete cl
	mov eax, ecx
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
	.size verify_script_engine_checksums, . - verify_script_engine_checksums
.endif

// Reads the game's param.json and extracts its content version.
.ifndef FROM_C_read_game_content_version
	.section .text.read_game_content_version,"ax",@progbits
	.globl read_game_content_version
	.type read_game_content_version,@function
read_game_content_version:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rdi
	lea rbx, [rip + s]
	mov byte ptr [rsi], 0
	mov qword ptr [rbp - 48], rsi
	lea rdx, [rip + aSystemExAppSSc]
	mov esi, 96
	xor eax, eax
	mov dword ptr [rip + is_game_title_confirmed], 0
	mov rdi, rbx
	mov rcx, r15
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rip + aRb]
	mov rdi, rbx
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L13c3b
	lea r12, [rip + haystack]
	mov esi, 1
	mov edx, 16383
	mov rcx, rax
	mov r13, rax
	mov rdi, r12
	call qword ptr [rip + fread_ptr]
	mov rdi, r13
	mov r14, rax
	call qword ptr [rip + fclose_ptr]
	mov byte ptr [r14 + r12], 0
	mov r14, qword ptr [rip + strstr_ptr]
	lea rsi, [rip + aGrandTheftAuto]
	mov rdi, r12
	call r14
	xor ecx, ecx
	test rax, rax
	lea rsi, [rip + aContentversion]
	mov rdi, r12
	setne cl
	or dword ptr [rip + is_game_title_confirmed], ecx
	call r14
	test rax, rax
	je .L13c26
	add rax, 16
	mov esi, 34
	mov rdi, rax
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L13c26
	mov rdi, rax
	mov r12, rax
	call qword ptr [rip + strlen_ptr]
	cmp rax, 12
	jb .L13c26
	cmp byte ptr [r12 + 3], 46
	jne .L13c26
	cmp byte ptr [r12 + 7], 46
	jne .L13c26
	cmp byte ptr [r12 + 11], 34
	je .L13d1b
.L13c26:
	lea rdi, [rip + aWarnSNoContent]
	lea rsi, [rip + s]
	xor eax, eax
	call log_printf
.L13c3b:
	lea r14, [rip + s]
	lea rdx, [rip + aUserAppmetaSPa]
	mov esi, 96
	mov rcx, r15
	xor eax, eax
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rip + aRb]
	mov rdi, r14
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L13d50
	lea r15, [rip + haystack]
	mov esi, 1
	mov edx, 16383
	mov rcx, rax
	mov r14, rax
	mov rdi, r15
	call qword ptr [rip + fread_ptr]
	mov rdi, r14
	mov r12, rax
	call qword ptr [rip + fclose_ptr]
	mov r14, qword ptr [rip + strstr_ptr]
	lea rsi, [rip + aGrandTheftAuto]
	mov rdi, r15
	mov byte ptr [r12 + r15], 0
	call r14
	xor ecx, ecx
	test rax, rax
	lea rsi, [rip + aContentversion]
	mov rdi, r15
	setne cl
	or dword ptr [rip + is_game_title_confirmed], ecx
	call r14
	test rax, rax
	je .L13d37
	add rax, 16
	mov esi, 34
	mov rdi, rax
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L13d37
	mov rdi, rax
	mov r12, rax
	call qword ptr [rip + strlen_ptr]
	cmp rax, 12
	jb .L13d37
	cmp byte ptr [r12 + 3], 46
	jne .L13d37
	cmp byte ptr [r12 + 7], 46
	jne .L13d37
	cmp byte ptr [r12 + 11], 34
	jne .L13d37
.L13d1b:
	movzx eax, word ptr [r12 + 9]
	mov rcx, qword ptr [rbp - 48]
	mov word ptr [rcx + 8], ax
	mov rax, qword ptr [r12 + 1]
	mov qword ptr [rcx], rax
	mov byte ptr [rcx + 10], 0
	jmp .L13d52
.L13d37:
	lea rdi, [rip + aWarnSNoContent]
	lea rsi, [rip + s]
	xor eax, eax
	xor ebx, ebx
	call log_printf
	jmp .L13d52
.L13d50:
	xor ebx, ebx
.L13d52:
	mov rax, rbx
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
	.size read_game_content_version, . - read_game_content_version
.endif

// Hashes words of a game table and reports whether they differ from the expected value.
.ifndef FROM_C_verify_data_checksum
	.section .text.verify_data_checksum,"ax",@progbits
	.globl verify_data_checksum
	.type verify_data_checksum,@function
verify_data_checksum:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov eax, ecx
	mov ebx, r8d
	mov r13, rsi
	movabs rcx, -3750763034362895579
	xor r12d, r12d
	mov dword ptr [rbp - 56], r9d
	mov qword ptr [rbp - 64], rdi
	mov dword ptr [rbp - 52], edx
	mov qword ptr [rbp - 72], rax
	jmp .L27043
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L26fb0:
	movzx ecx, al
	xor rcx, qword ptr [rbp - 80]
	movabs rsi, 1099511628211
	movzx edx, ah
	imul rcx, rsi
	xor rdx, rcx
	mov ecx, 2064
	imul rdx, rsi
	bextr ecx, eax, ecx
	xor rcx, rdx
	mov edx, eax
	imul rcx, rsi
	shr edx, 24
	xor rdx, rcx
	mov ecx, 2080
	imul rdx, rsi
	bextr rcx, rax, rcx
	xor rcx, rdx
	mov edx, 2088
	imul rcx, rsi
	bextr rdx, rax, rdx
	xor rdx, rcx
	mov ecx, 2096
	imul rdx, rsi
	bextr rcx, rax, rcx
	shr rax, 56
	xor rcx, rdx
	mov edx, dword ptr [rbp - 52]
	imul rcx, rsi
	xor rax, rcx
	imul rax, rsi
	mov rcx, rax
	mov rax, qword ptr [rbp - 72]
.L27034:
	inc r12d
	add r13, rax
	cmp edx, r12d
	je .L270d2
.L27043:
	mov qword ptr [rbp - 48], 0
	cmp ebx, r12d
	je .L27034
	lea r15, [rip + mutex]
	mov qword ptr [rbp - 80], rcx
	mov rdi, r15
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, dword ptr [rip + pid]
	mov ecx, 8
	mov rsi, r13
	lea rdx, [rbp - 48]
	.byte 0x67,0xe8,0x74,0xf9,0xfd,0xff
	mov rdi, r15
	mov r14d, eax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	test r14d, r14d
	jne .L27103
	cmp dword ptr [rbp - 56], 0
	mov rax, qword ptr [rbp - 48]
	je .L26fb0
	mov rcx, qword ptr [rip + game_image_base]
	lea rdx, [rcx + 4194304]
	lea rsi, [rcx + 247234560]
	cmp rax, rdx
	setb dl
	cmp rax, rsi
	setae sil
	or sil, dl
	jne .L26fb0
	sub rax, rcx
	mov qword ptr [rbp - 48], rax
	jmp .L26fb0
.L270d2:
	xor r14d, r14d
	cmp rcx, qword ptr [rbp + 16]
	mov rsi, qword ptr [rbp - 64]
	lea rax, [rip + aOk]
	lea r8, [rip + aDifferent]
	lea rdi, [rip + aVersionByItsDa]
	cmove r8, rax
	setne r14b
	xor eax, eax
	call log_printf
	jmp .L27109
.L27103:
	mov r14d, 1
.L27109:
	mov rax, r14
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
	.size verify_data_checksum, . - verify_data_checksum
.endif

// Finds the version marker in the carried menu image and copies the version text out.
.ifndef FROM_C_read_menu_version_text_7ecb0
	.section .text.read_menu_version_text_7ecb0,"ax",@progbits
	.globl read_menu_version_text_7ecb0
	.type read_menu_version_text_7ecb0,@function
read_menu_version_text_7ecb0:
	lea rax, [rip + data_e1bac0]
	lea rcx, [rax + 17]
	cmp rcx, qword ptr [rip + versions_pointer_a72bb8]
	jae .L7ed35
	vmovdqa xmm0, xmmword ptr [rip + versions_block_ab8d80]
	lea rcx, [rip + data_10ea3c8]
	mov rdx, rax
	lea rsi, [rcx - 18]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L7ece0:
	vpxor xmm1, xmm0, xmmword ptr [rdx]
	vptest xmm1, xmm1
	je .L7ecf6
	cmp rdx, rsi
	lea rdx, [rdx + 1]
	jne .L7ece0
	jmp .L7ed35
.L7ecf6:
	mov esi, 16
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L7ed00:
	lea r8, [rdx + rsi]
	cmp r8, rcx
	jae .L7ed26
	movzx r8d, byte ptr [r8]
	cmp r8b, 32
	jb .L7ed26
	mov byte ptr [rdi + rsi - 16], r8b
	inc rsi
	cmp rsi, 40
	jne .L7ed00
	mov byte ptr [rdi + 24], 0
	ret
.L7ed26:
	mov byte ptr [rdi + rsi - 16], 0
	cmp rsi, 16
	jne .L7edde
.L7ed35:
	lea rcx, [rax + 29]
	cmp rcx, qword ptr [rip + versions_pointer_a72bb8]
	jae .L7ed8d
	vmovdqa xmm0, xmmword ptr [rip + versions_block_ab8870]
	vmovdqa xmm1, xmmword ptr [rip + versions_block_ab8000]
	lea rcx, [rip + data_10ea3c8]
	mov rdx, rcx
	sub rdx, rax
	add rax, 28
	add rdx, -29
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7ed70:
	vpxor xmm2, xmm0, xmmword ptr [rax - 16]
	vpxor xmm3, xmm1, xmmword ptr [rax - 28]
	vpor xmm2, xmm3, xmm2
	vptest xmm2, xmm2
	je .L7eda8
	inc rax
	dec rdx
	jne .L7ed70
.L7ed8d:
	lea rdx, [rip + aBuildS]
	lea rcx, [rip + aDec292026]
	mov esi, 32
	xor eax, eax
	jmp qword ptr [rip + snprintf_ptr]
.L7eda8:
	xor edx, edx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L7edb0:
	lea rsi, [rax + rdx]
	cmp rsi, rcx
	jae .L7edda
	movzx esi, byte ptr [rsi]
	cmp sil, 126
	je .L7edda
	cmp sil, 32
	jb .L7edda
	mov byte ptr [rdi + rdx], sil
	inc rdx
	cmp rdx, 24
	jne .L7edb0
	mov edx, 24
.L7edda:
	mov byte ptr [rdi + rdx], 0
.L7edde:
	ret
	int3
	.size read_menu_version_text_7ecb0, . - read_menu_version_text_7ecb0
.endif

// Compares regions of the game's memory against known fingerprints of the supported build.
.ifndef FROM_C_check_game_fingerprint_7fcc0
	.section .text.check_game_fingerprint_7fcc0,"ax",@progbits
	.globl check_game_fingerprint_7fcc0
	.type check_game_fingerprint_7fcc0,@function
check_game_fingerprint_7fcc0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 392
	lea rsi, [rbp - 368]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	mov rax, qword ptr [rbp - 368]
	movabs rdx, 4835703278458516699
	xor r13d, r13d
	lea r14, [rip + versions_data_a37820]
	xor r15d, r15d
	mov qword ptr [rbp - 80], rax
	mulx rax, rax, qword ptr [rbp - 360]
	mov dword ptr [rbp - 60], 0
	mov dword ptr [rbp - 52], 0
	mov dword ptr [rbp - 44], 0
	mov dword ptr [rbp - 56], 0
	mov dword ptr [rbp - 48], 0
	shr rax, 18
	mov qword ptr [rbp - 88], rax
	jmp .L7fd5c
	.byte 0x66,0x90
.L7fd40:
	cmp r15, 4
	mov dword ptr [rbp - 60], 1
	adc dword ptr [rbp - 56], 0
.L7fd4f:
	inc r15
	cmp r15, 8
	je .L80149
.L7fd5c:
	cmp dword ptr [rip + is_game_image_low_v1003], 0
	vpxor xmm0, xmm0, xmm0
	lea rbx, [r15 + 2*r15]
	vmovdqu ymmword ptr [rbp - 128], ymm0
	vmovdqu ymmword ptr [rbp - 160], ymm0
	je .L7fdc0
	mov rax, qword ptr [r14 + 8*rbx]
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov r12d, dword ptr [r14 + 8*rbx + 8]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 160]
	add rsi, rax
	mov ecx, r12d
	mov qword ptr [rbp - 72], rax
	vzeroupper
	call read_game_memory_81670
	test eax, eax
	je .L7fe27
	jmp .L8013f
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7fdc0:
	mov rax, qword ptr [r14 + 8*rbx]
	mov r14, qword ptr [rip + game_image_base_v1003]
	lea rdi, [rip + game_memory_lock_v1003]
	mov qword ptr [rbp - 72], rax
	add r14, rax
	lea rax, [rip + versions_data_a37820]
	mov r12d, dword ptr [rax + 8*rbx + 8]
	vzeroupper
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r14
	lea rdx, [rbp - 160]
	mov rcx, r12
	.byte 0x67,0xe8,0xe9,0x6b,0xf8,0xff
	lea rdi, [rip + game_memory_lock_v1003]
	mov r14d, eax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	test r14d, r14d
	lea r14, [rip + versions_data_a37820]
	jne .L8013f
.L7fe27:
	mov rsi, qword ptr [r14 + 8*rbx + 16]
	lea rdi, [rbp - 432]
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	cmp r15, 4
	jb .L7fe50
	mov rax, qword ptr [rip + game_image_base_v1003]
	add qword ptr [rbp - 432], rax
.L7fe50:
	cmp r12d, 1
	mov eax, r12d
	vpxor xmm8, xmm8, xmm8
	vpcmpeqd xmm9, xmm9, xmm9
	adc eax, 0
	cmp r12d, 4
	jae .L7fe80
	mov edx, 1
	xor ecx, ecx
	jmp .L7ffb0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7fe80:
	cmp r12d, 32
	jae .L7fea0
	mov edx, 1
	xor ecx, ecx
	jmp .L7ff59
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7fea0:
	mov ecx, eax
	vpxor xmm0, xmm0, xmm0
	xor edx, edx
	vpxor xmm1, xmm1, xmm1
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	and ecx, -32
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7fec0:
	vmovq xmm4, qword ptr [rbp + rdx - 160]
	vmovq xmm5, qword ptr [rbp + rdx - 152]
	vmovq xmm6, qword ptr [rbp + rdx - 144]
	vmovq xmm7, qword ptr [rbp + rdx - 136]
	add rdx, 32
	vpcmpeqb xmm4, xmm8, xmm4
	vpxor xmm4, xmm9, xmm4
	vpmovsxbw xmm4, xmm4
	vpor xmm0, xmm0, xmm4
	vpcmpeqb xmm4, xmm8, xmm5
	vpxor xmm4, xmm9, xmm4
	vpmovsxbw xmm4, xmm4
	vpor xmm1, xmm1, xmm4
	vpcmpeqb xmm4, xmm8, xmm6
	vpxor xmm4, xmm9, xmm4
	vpmovsxbw xmm4, xmm4
	vpor xmm2, xmm2, xmm4
	vpcmpeqb xmm4, xmm8, xmm7
	vpxor xmm4, xmm9, xmm4
	vpmovsxbw xmm4, xmm4
	vpor xmm3, xmm3, xmm4
	cmp rcx, rdx
	jne .L7fec0
	vpor xmm0, xmm1, xmm0
	xor edx, edx
	vpor xmm0, xmm2, xmm0
	vpor xmm0, xmm3, xmm0
	vpsllw xmm0, xmm0, 15
	vpmovmskb esi, xmm0
	test esi, 43690
	sete dl
	cmp ecx, eax
	je .L7ffc4
	test al, 28
	je .L7ffb0
.L7ff59:
	test edx, edx
	mov rsi, rcx
	mov ecx, eax
	sete dl
	and ecx, -4
	vmovd xmm0, edx
	vpbroadcastb xmm0, xmm0
	nop
.L7ff70:
	vmovd xmm1, dword ptr [rbp + rsi - 160]
	add rsi, 4
	vpcmpeqb xmm1, xmm8, xmm1
	vpxor xmm1, xmm9, xmm1
	vpmovsxbd xmm1, xmm1
	vpor xmm0, xmm0, xmm1
	cmp rcx, rsi
	jne .L7ff70
	xor edx, edx
	vptest xmm0, xmmword ptr [rip + versions_block_ab7070]
	sete dl
	cmp ecx, eax
	je .L7ffc4
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7ffb0:
	cmp byte ptr [rbp + rcx - 160], 0
	cmovne edx, r13d
	inc rcx
	cmp rax, rcx
	jne .L7ffb0
.L7ffc4:
	test edx, edx
	jne .L7fd40
	mov eax, dword ptr [rbp - 48]
	mov edx, dword ptr [rbp - 44]
	cmp r15, 4
	mov ecx, 1
	cmovb eax, ecx
	cmovae edx, ecx
	mov dword ptr [rbp - 48], eax
	mov dword ptr [rbp - 44], edx
	cmp r15, 1
	jne .L80040
	cmp byte ptr [rbp - 160], -23
	jne .L80040
	lea edx, [r12 - 8]
	lea rdi, [rbp - 152]
	lea rsi, [rbp - 424]
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L80040
	movsxd rax, dword ptr [rbp - 159]
	mov rcx, qword ptr [rip + game_image_base_v1003]
	lea rsi, [rcx + rax + 117018293]
	add rcx, 246300672
	cmp rsi, rcx
	jae .L8012c
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L80040:
	lea rdi, [rbp - 160]
	lea rsi, [rbp - 432]
	mov rdx, r12
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L7fd4f
	cmp r12d, 1
	mov qword ptr [rbp - 96], r15
	mov r15, qword ptr [rip + sprintf_ptr]
	mov eax, 16
	vpxor xmm0, xmm0, xmm0
	lea r14, [rbp - 368]
	lea r13, [rip + a02x]
	mov byte ptr [rbp - 176], 0
	adc r12d, 0
	vmovdqu ymmword ptr [rbp - 208], ymm0
	vmovdqu ymmword ptr [rbp - 240], ymm0
	vmovdqu ymmword ptr [rbp - 272], ymm0
	vmovdqu ymmword ptr [rbp - 304], ymm0
	vmovdqu ymmword ptr [rbp - 336], ymm0
	vmovdqu ymmword ptr [rbp - 368], ymm0
	cmp r12d, 16
	cmovae r12d, eax
	xor ebx, ebx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L800d0:
	movzx edx, byte ptr [rbp + rbx - 160]
	mov rdi, r14
	mov rsi, r13
	xor eax, eax
	vzeroupper
	call r15
	inc rbx
	add r14, 3
	cmp r12, rbx
	jne .L800d0
	mov rsi, qword ptr [rbp - 72]
	add rsi, qword ptr [rip + game_image_base_v1003]
	lea rdi, [rip + aFingerprint0xL]
	lea rdx, [rbp - 368]
	xor eax, eax
	call log_printf_7eef0
	mov r15, qword ptr [rbp - 96]
	lea r14, [rip + versions_data_a37820]
	xor r13d, r13d
	mov dword ptr [rbp - 52], 1
	jmp .L7fd4f
.L8012c:
	lea rdi, [rip + aPlayerPedIdSta]
	xor eax, eax
	call log_printf_7eef0
	jmp .L7fd4f
.L8013f:
	mov eax, 4294967295
	jmp .L801e9
.L80149:
	mov eax, dword ptr [rip + game_version_match_count_v1003]
	mov edx, dword ptr [rbp - 48]
	mov esi, dword ptr [rbp - 44]
	mov r14d, dword ptr [rbp - 52]
	xor ecx, ecx
	inc eax
	test edx, edx
	mov dword ptr [rip + engine_checksum_mismatch_v1003], r14d
	cmove ecx, eax
	test esi, esi
	cmove ecx, esi
	mov dword ptr [rip + game_version_match_count_v1003], ecx
	test edx, edx
	je .L80188
	cmp dword ptr [rbp - 56], 0
	jne .L80188
	mov dword ptr [rip + is_game_image_low_v1003], 1
.L80188:
	mov ebx, dword ptr [rbp - 60]
	mov eax, ebx
	or eax, r14d
	jne .L801e2
	lea rsi, [rbp - 368]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	mov eax, dword ptr [rbp - 368]
	lea rdi, [rip + aFingerprintOkU]
	mov esi, 8
	mulx rdx, rdx, qword ptr [rbp - 360]
	sub eax, dword ptr [rbp - 80]
	imul eax, eax, 1000
	shr rdx, 18
	sub edx, dword ptr [rbp - 88]
	add edx, eax
	xor eax, eax
	call log_printf_7eef0
.L801e2:
	neg ebx
	sbb eax, eax
	or eax, r14d
.L801e9:
	add rsp, 392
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
	.size check_game_fingerprint_7fcc0, . - check_game_fingerprint_7fcc0
.endif

// Checks hashes of the game's script handlers, function tables and constants.
.ifndef FROM_C_verify_script_engine_checksums_80200
	.section .text.verify_script_engine_checksums_80200,"ax",@progbits
	.globl verify_script_engine_checksums_80200
	.type verify_script_engine_checksums_80200,@function
verify_script_engine_checksums_80200:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov esi, 170082368
	add rsi, qword ptr [rip + game_image_base_v1003]
	movabs rax, 6870546130037051882
	lea rdi, [rip + aTheScriptInter]
	mov edx, 530
	mov ecx, 8
	mov r8d, 139
	mov r9d, 1
	mov qword ptr [rsp], rax
	call verify_data_checksum_93b30
	mov esi, 170038216
	add rsi, qword ptr [rip + game_image_base_v1003]
	mov rbx, rax
	movabs rax, 5227066928263207149
	lea rdi, [rip + aClassAndFuncti]
	mov edx, 652
	mov ecx, 8192
	mov r8d, 4294967295
	mov r9d, 1
	mov qword ptr [rsp], rax
	call verify_data_checksum_93b30
	mov esi, 153927936
	add rsi, qword ptr [rip + game_image_base_v1003]
	mov r14, rax
	movabs rax, 5299829227989805020
	lea rdi, [rip + aConstants]
	mov edx, 62
	mov ecx, 262144
	mov r8d, 4294967295
	xor r9d, r9d
	or r14, rbx
	mov qword ptr [rsp], rax
	call verify_data_checksum_93b30
	mov edx, dword ptr [rip + engine_checksum_mismatch_v1003]
	or rax, r14
	xor ecx, ecx
	or rdx, rax
	sete cl
	mov eax, ecx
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
	.size verify_script_engine_checksums_80200, . - verify_script_engine_checksums_80200
.endif

// Reads the game's param.json and extracts its content version.
.ifndef FROM_C_read_game_content_version_806e0
	.section .text.read_game_content_version_806e0,"ax",@progbits
	.globl read_game_content_version_806e0
	.type read_game_content_version_806e0,@function
read_game_content_version_806e0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rdi
	lea rbx, [rip + content_param_path_v1003]
	mov byte ptr [rsi], 0
	mov qword ptr [rbp - 48], rsi
	lea rdx, [rip + aSystemExAppSSc]
	mov esi, 96
	xor eax, eax
	mov dword ptr [rip + is_game_title_confirmed_v1003], 0
	mov rdi, rbx
	mov rcx, r15
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rip + aRb]
	mov rdi, rbx
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L807fb
	lea r12, [rip + content_param_text_v1003]
	mov esi, 1
	mov edx, 16383
	mov rcx, rax
	mov r13, rax
	mov rdi, r12
	call qword ptr [rip + fread_ptr]
	mov rdi, r13
	mov r14, rax
	call qword ptr [rip + fclose_ptr]
	mov byte ptr [r14 + r12], 0
	mov r14, qword ptr [rip + strstr_ptr]
	lea rsi, [rip + aGrandTheftAuto]
	mov rdi, r12
	call r14
	xor ecx, ecx
	test rax, rax
	lea rsi, [rip + aContentversion]
	mov rdi, r12
	setne cl
	or dword ptr [rip + is_game_title_confirmed_v1003], ecx
	call r14
	test rax, rax
	je .L807e6
	add rax, 16
	mov esi, 34
	mov rdi, rax
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L807e6
	mov rdi, rax
	mov r12, rax
	call qword ptr [rip + strlen_ptr]
	cmp rax, 12
	jb .L807e6
	cmp byte ptr [r12 + 3], 46
	jne .L807e6
	cmp byte ptr [r12 + 7], 46
	jne .L807e6
	cmp byte ptr [r12 + 11], 34
	je .L808db
.L807e6:
	lea rdi, [rip + aWarnSNoContent]
	lea rsi, [rip + content_param_path_v1003]
	xor eax, eax
	call log_printf_7eef0
.L807fb:
	lea r14, [rip + content_param_path_v1003]
	lea rdx, [rip + aUserAppmetaSPa]
	mov esi, 96
	mov rcx, r15
	xor eax, eax
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rip + aRb]
	mov rdi, r14
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L80910
	lea r15, [rip + content_param_text_v1003]
	mov esi, 1
	mov edx, 16383
	mov rcx, rax
	mov r14, rax
	mov rdi, r15
	call qword ptr [rip + fread_ptr]
	mov rdi, r14
	mov r12, rax
	call qword ptr [rip + fclose_ptr]
	mov r14, qword ptr [rip + strstr_ptr]
	lea rsi, [rip + aGrandTheftAuto]
	mov rdi, r15
	mov byte ptr [r12 + r15], 0
	call r14
	xor ecx, ecx
	test rax, rax
	lea rsi, [rip + aContentversion]
	mov rdi, r15
	setne cl
	or dword ptr [rip + is_game_title_confirmed_v1003], ecx
	call r14
	test rax, rax
	je .L808f7
	add rax, 16
	mov esi, 34
	mov rdi, rax
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L808f7
	mov rdi, rax
	mov r12, rax
	call qword ptr [rip + strlen_ptr]
	cmp rax, 12
	jb .L808f7
	cmp byte ptr [r12 + 3], 46
	jne .L808f7
	cmp byte ptr [r12 + 7], 46
	jne .L808f7
	cmp byte ptr [r12 + 11], 34
	jne .L808f7
.L808db:
	movzx eax, word ptr [r12 + 9]
	mov rcx, qword ptr [rbp - 48]
	mov word ptr [rcx + 8], ax
	mov rax, qword ptr [r12 + 1]
	mov qword ptr [rcx], rax
	mov byte ptr [rcx + 10], 0
	jmp .L80912
.L808f7:
	lea rdi, [rip + aWarnSNoContent]
	lea rsi, [rip + content_param_path_v1003]
	xor eax, eax
	xor ebx, ebx
	call log_printf_7eef0
	jmp .L80912
.L80910:
	xor ebx, ebx
.L80912:
	mov rax, rbx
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
	.size read_game_content_version_806e0, . - read_game_content_version_806e0
.endif

// Hashes words of a game table and reports whether they differ from the expected value.
.ifndef FROM_C_verify_data_checksum_93b30
	.section .text.verify_data_checksum_93b30,"ax",@progbits
	.globl verify_data_checksum_93b30
	.type verify_data_checksum_93b30,@function
verify_data_checksum_93b30:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov eax, ecx
	mov ebx, r8d
	mov r13, rsi
	movabs rcx, -3750763034362895579
	xor r12d, r12d
	mov dword ptr [rbp - 56], r9d
	mov qword ptr [rbp - 64], rdi
	mov dword ptr [rbp - 52], edx
	mov qword ptr [rbp - 72], rax
	jmp .L93c03
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L93b70:
	movzx ecx, al
	xor rcx, qword ptr [rbp - 80]
	movabs rsi, 1099511628211
	movzx edx, ah
	imul rcx, rsi
	xor rdx, rcx
	mov ecx, 2064
	imul rdx, rsi
	bextr ecx, eax, ecx
	xor rcx, rdx
	mov edx, eax
	imul rcx, rsi
	shr edx, 24
	xor rdx, rcx
	mov ecx, 2080
	imul rdx, rsi
	bextr rcx, rax, rcx
	xor rcx, rdx
	mov edx, 2088
	imul rcx, rsi
	bextr rdx, rax, rdx
	xor rdx, rcx
	mov ecx, 2096
	imul rdx, rsi
	bextr rcx, rax, rcx
	shr rax, 56
	xor rcx, rdx
	mov edx, dword ptr [rbp - 52]
	imul rcx, rsi
	xor rax, rcx
	imul rax, rsi
	mov rcx, rax
	mov rax, qword ptr [rbp - 72]
.L93bf4:
	inc r12d
	add r13, rax
	cmp edx, r12d
	je .L93c92
.L93c03:
	mov qword ptr [rbp - 48], 0
	cmp ebx, r12d
	je .L93bf4
	lea r15, [rip + game_memory_lock_v1003]
	mov qword ptr [rbp - 80], rcx
	mov rdi, r15
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov ecx, 8
	mov rsi, r13
	lea rdx, [rbp - 48]
	.byte 0x67,0xe8,0xb4,0x2d,0xf7,0xff
	mov rdi, r15
	mov r14d, eax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	test r14d, r14d
	jne .L93cc3
	cmp dword ptr [rbp - 56], 0
	mov rax, qword ptr [rbp - 48]
	je .L93b70
	mov rcx, qword ptr [rip + game_image_base_v1003]
	lea rdx, [rcx + 4194304]
	lea rsi, [rcx + 246300672]
	cmp rax, rdx
	setb dl
	cmp rax, rsi
	setae sil
	or sil, dl
	jne .L93b70
	sub rax, rcx
	mov qword ptr [rbp - 48], rax
	jmp .L93b70
.L93c92:
	xor r14d, r14d
	cmp rcx, qword ptr [rbp + 16]
	mov rsi, qword ptr [rbp - 64]
	lea rax, [rip + aOk]
	lea r8, [rip + aDifferent]
	lea rdi, [rip + aVersionByItsDa]
	cmove r8, rax
	setne r14b
	xor eax, eax
	call log_printf_7eef0
	jmp .L93cc9
.L93cc3:
	mov r14d, 1
.L93cc9:
	mov rax, r14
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
	.size verify_data_checksum_93b30, . - verify_data_checksum_93b30
.endif
