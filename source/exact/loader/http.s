// The exact code of loader/http.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Loads the network, SSL and HTTP modules and resolves their functions.
.ifndef FROM_C_init_web_libraries
	.section .text.init_web_libraries,"ax",@progbits
	.globl init_web_libraries
	.type init_web_libraries,@function
init_web_libraries:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	lea rdi, [rip + header_picture_lock]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	cmp dword ptr [rip + is_web_library_ready], 0
	jns .L45803
	mov rbx, qword ptr [rip + pthread_mutex_lock_ptr]
	lea r12, [rip + mutex]
	mov rdi, r12
	call rbx
	lea r14, [rip + dlopen]
	lea rdi, [rip + aLibscenetSprx_0]
	mov esi, 1
	call r14
	mov r15, qword ptr [rip + pthread_mutex_unlock_ptr]
	mov rdi, r12
	mov r13, rax
	call r15
	mov rdi, r12
	call rbx
	lea rdi, [rip + aLibscesslSprx]
	mov esi, 1
	call r14
	mov rdi, r12
	mov r14, rax
	call r15
	mov rdi, r12
	call rbx
	lea rdi, [rip + aLibscehttpSprx]
	mov esi, 1
	.byte 0x67,0xe8,0x15,0xeb,0x02,0x00
	mov rdi, r12
	mov rbx, rax
	call r15
	lea rcx, [rip + aMissing]
	test r13, r13
	lea rax, [rip + aOk]
	mov qword ptr [rbp - 64], r13
	lea rdi, [rip + aWebLibscenetSL]
	mov qword ptr [rbp - 72], r14
	mov rsi, rcx
	setne r13b
	mov rdx, rcx
	cmovne rsi, rax
	test r14, r14
	setne r15b
	cmovne rdx, rax
	test rbx, rbx
	setne r12b
	cmovne rcx, rax
	xor eax, eax
	call log_printf
	and r15b, r13b
	test r12b, r15b
	je .L452c2
	mov r14, qword ptr [rbp - 64]
	lea r12, [rip + dlsym]
	lea rsi, [rip + aScenetinit]
	mov rdi, r14
	call r12
	lea rsi, [rip + aScenetpoolcrea_0]
	mov rdi, r14
	mov qword ptr [rip + http_setup_functions], rax
	call r12
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rip + aScesslinit]
	mov qword ptr [rip + http_data_401a5a8], rax
	call r12
	lea rsi, [rip + aScehttpinit]
	mov rdi, rbx
	mov qword ptr [rip + http_data_401a5b0], rax
	call r12
	lea rsi, [rip + aScehttpcreatet]
	mov rdi, rbx
	mov qword ptr [rip + http_data_401a5b8], rax
	call r12
	lea rsi, [rip + aScehttpcreatec]
	mov rdi, rbx
	mov qword ptr [rip + http_request_functions], rax
	call r12
	lea rsi, [rip + aScehttpcreater]
	mov rdi, rbx
	mov qword ptr [rip + http_data_401a5c8], rax
	call r12
	lea rsi, [rip + aScehttpaddrequ]
	mov rdi, rbx
	mov qword ptr [rip + http_create_request], rax
	call r12
	lea rsi, [rip + aScehttpsetauto]
	mov rdi, rbx
	mov qword ptr [rip + http_option_function_a], rax
	call r12
	lea rsi, [rip + aScehttpsetreso]
	mov rdi, rbx
	mov qword ptr [rip + http_delete_request], rax
	call r12
	lea rsi, [rip + aScehttpsetconn]
	mov rdi, rbx
	mov qword ptr [rip + http_option_function_b], rax
	call r12
	lea rsi, [rip + aScehttpsetsend]
	mov rdi, rbx
	mov qword ptr [rip + http_option_function_c], rax
	call r12
	lea rsi, [rip + aScehttpsetrecv]
	mov rdi, rbx
	mov qword ptr [rip + http_option_function_d], rax
	call r12
	lea rsi, [rip + aScehttpsetinfl]
	mov rdi, rbx
	mov qword ptr [rip + http_option_function_e], rax
	call r12
	lea rsi, [rip + aScehttpsetacce]
	mov rdi, rbx
	mov qword ptr [rip + http_option_function_f], rax
	call r12
	lea rsi, [rip + aScehttpsetcook]
	mov rdi, rbx
	mov qword ptr [rip + http_option_function_g], rax
	call r12
	lea rsi, [rip + aScehttpssetssl]
	mov rdi, rbx
	mov qword ptr [rip + http_option_function_h], rax
	call r12
	lea rsi, [rip + aScehttpsendreq]
	mov rdi, rbx
	mov qword ptr [rip + http_option_function_i], rax
	call r12
	lea rsi, [rip + aScehttpgetstat]
	mov rdi, rbx
	mov qword ptr [rip + http_send_request], rax
	call r12
	lea rsi, [rip + aScehttpgetallr]
	mov rdi, rbx
	mov qword ptr [rip + http_get_status_code], rax
	call r12
	lea rsi, [rip + aScehttpreaddat]
	mov rdi, rbx
	mov qword ptr [rip + http_response_functions], rax
	call r12
	lea rsi, [rip + aScehttpabortre]
	mov rdi, rbx
	mov qword ptr [rip + data_401a640], rax
	call r12
	lea rsi, [rip + aScehttpdeleter]
	mov rdi, rbx
	mov qword ptr [rip + data_401a648], rax
	call r12
	lea rsi, [rip + aScehttpdeletec]
	mov rdi, rbx
	mov qword ptr [rip + data_401a650], rax
	call r12
	lea rsi, [rip + aScehttpterm]
	mov rdi, rbx
	mov qword ptr [rip + http_delete_connection], rax
	call r12
	lea rsi, [rip + aScehttpsgetssl]
	mov rdi, rbx
	mov qword ptr [rip + http_delete_template], rax
	call r12
	mov qword ptr [rip + http_certificate_hook], rax
	vmovq xmm1, qword ptr [rip + http_send_request]
	vmovq xmm2, qword ptr [rip + http_create_request]
	vmovdqa xmm0, xmmword ptr [rip + http_request_functions]
	vmovq xmm4, qword ptr [rip + http_get_status_code]
	cmp qword ptr [rip + http_delete_connection], 0
	setne al
	vpunpcklqdq xmm1, xmm2, xmm1
	vinserti128 ymm0, ymm0, xmm1, 1
	vpxor xmm1, xmm1, xmm1
	vpcmpeqq ymm2, ymm1, ymmword ptr [rip + http_setup_functions]
	vpcmpeqq ymm0, ymm0, ymm1
	vpackssdw ymm0, ymm2, ymm0
	vpcmpeqd ymm2, ymm2, ymm2
	vpxor ymm0, ymm0, ymm2
	vextracti128 xmm3, ymm0, 1
	vpackssdw xmm0, xmm0, xmm3
	vmovq xmm3, qword ptr [rip + data_401a640]
	vpunpcklqdq xmm3, xmm4, xmm3
	.byte 0xc4,0xe3,0xfd,0x00,0x25,0xe6,0x54,0xfd,0x03,0xec
	vinserti128 ymm3, ymm3, xmm4, 1
	vpcmpeqq ymm1, ymm3, ymm1
	vpxor ymm1, ymm1, ymm2
	vextracti128 xmm2, ymm1, 1
	vpackssdw xmm1, xmm1, xmm2
	vpshufb xmm1, xmm1, xmmword ptr [rip + block_ab88b0]
	vpshufd xmm2, xmm0, 232
	vpshufd xmm0, xmm0, 237
	vpand xmm1, xmm2, xmm1
	vpunpcklqdq xmm0, xmm1, xmm0
	vpsllw xmm0, xmm0, 15
	vpacksswb xmm0, xmm0, xmm0
	vpmovmskb ecx, xmm0
	cmp cl, -1
	sete cl
	and cl, al
	cmp cl, 1
	jne .L452d3
	cmp qword ptr [rip + http_delete_request], 0
	je .L452d3
	vzeroupper
	call qword ptr [rip + http_setup_functions]
	lea rdi, [rip + aLeonidaWeb]
	mov esi, 65536
	xor edx, edx
	mov r13d, eax
	call qword ptr [rip + http_data_401a5a8]
	mov r14d, eax
	mov r15d, 4294967295
	mov eax, 4294967295
	test r14d, r14d
	js .L452f3
	mov edi, 4194304
	call qword ptr [rip + http_data_401a5b0]
	test eax, eax
	jns .L4520b
	mov edi, 1048576
	call qword ptr [rip + http_data_401a5b0]
	test eax, eax
	js .L452f3
.L4520b:
	mov edx, 4194304
	mov edi, r14d
	mov esi, eax
	mov dword ptr [rbp - 48], eax
	call qword ptr [rip + http_data_401a5b8]
	mov r8d, eax
	mov dword ptr [rip + net_memory_pool_id], eax
	test eax, eax
	jns .L4524d
	mov esi, dword ptr [rbp - 48]
	mov edx, 1048576
	mov edi, r14d
	call qword ptr [rip + http_data_401a5b8]
	mov r8d, eax
	mov dword ptr [rip + net_memory_pool_id], eax
	test eax, eax
	js .L4570e
.L4524d:
	lea rsi, [rip + aScehttpsgetcal]
	mov rdi, rbx
	mov dword ptr [rbp - 64], r8d
	mov dword ptr [rbp - 52], r14d
	call r12
	lea rsi, [rip + aScehttpsfreeca]
	mov rdi, rbx
	mov r14, rax
	call r12
	lea rsi, [rip + aScehttpsloadce]
	mov rdi, rbx
	mov r15, rax
	call r12
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbp - 72], rax
	mov qword ptr [rbp - 96], 0
	mov qword ptr [rbp - 88], rbx
	vmovdqu ymmword ptr [rbp - 160], ymm0
	vmovdqu ymmword ptr [rbp - 128], ymm0
	test r14, r14
	je .L45308
	mov edi, dword ptr [rbp - 64]
	lea rsi, [rbp - 160]
	vzeroupper
	call r14
	mov esi, eax
	mov eax, dword ptr [rbp - 152]
	jmp .L4530f
.L452c2:
	mov dword ptr [rip + http_version_setting], 1
	xor ebx, ebx
	jmp .L457fd
.L452d3:
	lea rdi, [rip + aWebANeededLibs]
	vzeroupper
	call log_line
	mov dword ptr [rip + http_version_setting], 2
	xor ebx, ebx
	jmp .L457fd
.L452f3:
	mov dword ptr [rip + net_memory_pool_id], 4294967295
	mov r8d, 4294967295
	jmp .L45711
.L45308:
	mov esi, 4294967295
	xor eax, eax
.L4530f:
	test esi, esi
	mov ecx, esi
	lea rdi, [rip + aWebTheSystemCa]
	mov dword ptr [rbp - 44], r13d
	sete bl
	neg ecx
	sbb edx, edx
	or edx, eax
	xor eax, eax
	vzeroupper
	call log_printf
	test r15, r15
	setne al
	and al, bl
	cmp al, 1
	jne .L4534a
	mov edi, dword ptr [rbp - 64]
	lea rsi, [rbp - 160]
	call r15
.L4534a:
	lea rax, [rip + aWebHTrustRoots]
	mov rbx, qword ptr [rip + strstr_ptr]
	lea r13, [rip + certificate_context]
	lea r12, [rip + http_data_4075620]
	xor r15d, r15d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L45370:
	mov rdi, rax
	lea rsi, [rip + aBeginCertifica]
	call rbx
	test rax, rax
	je .L453d5
	mov rdi, rax
	lea rsi, [rip + aEndCertificate]
	mov r14, rax
	call rbx
	test rax, rax
	je .L453d5
	mov rcx, rax
	lea rdx, [rax + 25]
	add rax, 26
	cmp byte ptr [rcx + 25], 10
	mov qword ptr [r12], r14
	mov qword ptr [r13], r12
	cmovne rax, rdx
	inc r15
	add r13, 8
	mov rcx, rax
	sub rcx, r14
	mov qword ptr [r12 + 8], rcx
	add r12, 16
	cmp r15, 256
	jne .L45370
	mov r15d, 256
.L453d5:
	cmp qword ptr [rbp - 72], 0
	mov edi, dword ptr [rbp - 64]
	setne al
	cmp r15d, 4
	setge cl
	and cl, al
	cmp cl, 1
	jne .L45449
	mov ebx, 32
	mov r13d, r15d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L45400:
	mov esi, r13d
	lea rdx, [rip + certificate_context]
	xor ecx, ecx
	xor r8d, r8d
	call qword ptr [rbp - 72]
	mov r12d, eax
	test eax, eax
	jns .L45454
	lea rdi, [rip + aWebScehttpsloa]
	mov esi, r13d
	mov edx, r12d
	xor eax, eax
	xor r14d, r14d
	call log_printf
	mov eax, r13d
	mov edi, dword ptr [rbp - 64]
	shr eax
	cmp r13d, 33
	cmovae eax, ebx
	mov r13d, eax
	cmp eax, 3
	ja .L45400
	jmp .L45457
.L45449:
	xor r14d, r14d
	mov r12d, 4294967295
	jmp .L45457
.L45454:
	mov r14d, r13d
.L45457:
	cmp qword ptr [rbp - 72], 0
	lea rax, [rip + byte_a816a4]
	lea r8, [rip + aMissing_0]
	cmovne r8, rax
	cmp r15d, 13
	jb .L45508
	mov rsi, qword ptr [rip + http_long_40756e0]
	lea rcx, [rip + aWebHTrustRoots]
	mov rbx, qword ptr [rbp - 88]
	mov r13d, dword ptr [rbp - 44]
	cmp rcx, rsi
	sbb rsi, 0
	xor edi, edi
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L454a0:
	mov rax, rsi
	mov edx, edi
	cmp rsi, rcx
	jbe .L454b7
	cmp byte ptr [rax - 1], 10
	lea rsi, [rax - 1]
	lea edi, [rdx - 1]
	jne .L454a0
.L454b7:
	cmp byte ptr [rax], 35
	jne .L45519
	xor ecx, ecx
	cmp byte ptr [rax + 1], 32
	mov r13, rbx
	lea rdi, [rbp - 256]
	mov esi, 96
	mov rbx, r8
	sete cl
	lea rax, [rax + rcx + 1]
	inc rcx
	add ecx, edx
	mov r8, rax
	lea rdx, [rip + aS_1]
	xor eax, eax
	neg ecx
	call qword ptr [rip + snprintf_ptr]
	mov r8, rbx
	mov rbx, r13
	mov r13d, dword ptr [rbp - 44]
	lea r9, [rbp - 256]
	jmp .L45529
.L45508:
	mov rbx, qword ptr [rbp - 88]
	mov r13d, dword ptr [rbp - 44]
	lea r9, [rip + text_aa52dc]
	jmp .L45529
.L45519:
	lea r9, [rbp - 256]
	mov word ptr [rbp - 256], 63
.L45529:
	lea rdi, [rip + aWebTrustRootsD]
	mov esi, r14d
	mov edx, r15d
	mov ecx, r12d
	xor eax, eax
	call log_printf
	cmp qword ptr [rbp - 72], 0
	mov edi, 4294967295
	je .L456b4
	cmp qword ptr [rip + http_delete_template], 0
	mov r14d, dword ptr [rbp - 52]
	je .L456c6
	mov esi, dword ptr [rbp - 48]
	mov edx, 262144
	mov edi, r14d
	call qword ptr [rip + http_data_401a5b8]
	test eax, eax
	mov edi, eax
	mov dword ptr [rbp - 76], 0
	setns al
	test r15d, r15d
	setne cl
	and cl, al
	cmp cl, 1
	jne .L4567f
	lea r14, [rip + aWebHTrustRoots]
	mov eax, r15d
	xor r13d, r13d
	mov dword ptr [rbp - 76], 0
	mov qword ptr [rbp - 64], rax
	jmp .L455d8
.L455ac:
	mov word ptr [rbp - 256], 63
.L455b5:
	lea rdi, [rip + aWebRootDSRefus]
	mov esi, r13d
	mov ecx, r12d
	xor eax, eax
	call log_printf
.L455c9:
	inc r13
	mov edi, ebx
	cmp r13, qword ptr [rbp - 64]
	je .L4567f
.L455d8:
	lea rax, [rip + certificate_context]
	mov esi, 1
	xor ecx, ecx
	xor r8d, r8d
	mov ebx, edi
	lea rdx, [rax + 8*r13]
	call qword ptr [rbp - 72]
	test eax, eax
	jns .L455c9
	mov rdx, r13
	lea rcx, [rip + http_data_4075620]
	inc dword ptr [rbp - 76]
	mov r12d, eax
	shl rdx, 4
	mov rcx, qword ptr [rdx + rcx]
	cmp r14, rcx
	sbb rcx, 0
	xor esi, esi
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L45620:
	mov rdi, rcx
	mov eax, esi
	cmp rcx, r14
	jbe .L45637
	cmp byte ptr [rdi - 1], 10
	lea rcx, [rdi - 1]
	lea esi, [rax - 1]
	jne .L45620
.L45637:
	cmp byte ptr [rdi], 35
	lea rdx, [rbp - 256]
	jne .L455ac
	xor ecx, ecx
	cmp byte ptr [rdi + 1], 32
	mov esi, 96
	sete cl
	lea r8, [rdi + rcx + 1]
	inc rcx
	mov rdi, rdx
	lea rdx, [rip + aS_1]
	add ecx, eax
	xor eax, eax
	neg ecx
	call qword ptr [rip + snprintf_ptr]
	lea rdx, [rbp - 256]
	jmp .L455b5
.L4567f:
	test edi, edi
	js .L456ba
	mov r14d, edi
	call qword ptr [rip + http_delete_template]
	mov esi, dword ptr [rbp - 76]
	mov r8d, eax
	lea rdi, [rip + aWebRootsTested]
	mov edx, r15d
	mov ecx, r14d
	xor eax, eax
	call log_printf
	mov r14d, dword ptr [rbp - 52]
	mov r13d, dword ptr [rbp - 44]
	mov rbx, qword ptr [rbp - 88]
	jmp .L456d6
.L456b4:
	mov r14d, dword ptr [rbp - 52]
	jmp .L456c6
.L456ba:
	mov r14d, dword ptr [rbp - 52]
	mov r13d, dword ptr [rbp - 44]
	mov rbx, qword ptr [rbp - 88]
.L456c6:
	mov esi, edi
	lea rdi, [rip + aWebRootsNotTes]
	xor eax, eax
	call log_printf
.L456d6:
	mov r8d, dword ptr [rip + net_memory_pool_id]
	test r8d, r8d
	js .L45708
	lea rsi, [rip + aMozilla50Linux]
	mov edi, r8d
	mov edx, 2
	mov ecx, 1
	call qword ptr [rip + http_request_functions]
	mov r8d, dword ptr [rip + net_memory_pool_id]
	mov r15d, eax
	jmp .L4570e
.L45708:
	mov r15d, 4294967295
.L4570e:
	mov eax, dword ptr [rbp - 48]
.L45711:
	lea rdi, [rip + aWebScenetinit0]
	mov esi, r13d
	mov edx, r14d
	mov r12d, eax
	mov ecx, eax
	mov r9d, r15d
	xor eax, eax
	mov dword ptr [rip + http_context_id], r15d
	call log_printf
	mov edi, dword ptr [rip + http_context_id]
	test edi, edi
	js .L45777
	mov rax, qword ptr [rip + http_option_function_h]
	test rax, rax
	je .L45751
	mov esi, 1
	call rax
.L45751:
	lea rsi, [rip + aScehttpsetresp]
	mov rdi, rbx
	.byte 0x67,0xe8,0x3f,0xe2,0x02,0x00
	test rax, rax
	je .L4579d
	mov edi, dword ptr [rip + http_context_id]
	mov esi, 65536
	call rax
	mov esi, eax
	jmp .L457a2
.L45777:
	test r14d, r14d
	js .L45792
	mov r14d, r12d
	test r12d, r12d
	js .L45792
	mov eax, dword ptr [rip + net_memory_pool_id]
	test eax, eax
	cmovs edi, eax
	mov r14d, edi
.L45792:
	mov dword ptr [rip + http_version_setting], r14d
	xor ebx, ebx
	jmp .L457fd
.L4579d:
	mov esi, 4294967295
.L457a2:
	lea rdi, [rip + aWebResponseHea]
	xor eax, eax
	call log_printf
	lea rdi, [rip + key]
	xor esi, esi
	call qword ptr [rip + pthread_key_create_ptr]
	xor ecx, ecx
	test eax, eax
	lea rdi, [rip + certificate_lock]
	sete cl
	xor esi, esi
	mov dword ptr [rip + has_certificate_thread_key], ecx
	call qword ptr [rip + pthread_mutex_init_ptr]
	mov rax, qword ptr [rip + http_option_function_i]
	mov ebx, 1
	test rax, rax
	je .L457fd
	mov edi, dword ptr [rip + http_context_id]
	lea rsi, [rip + record_certificate_status]
	xor edx, edx
	call rax
.L457fd:
	mov dword ptr [rip + is_web_library_ready], ebx
.L45803:
	lea rdi, [rip + header_picture_lock]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov eax, dword ptr [rip + is_web_library_ready]
	add rsp, 216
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
	.size init_web_libraries, . - init_web_libraries
.endif

// Downloads one URL with redirects, headers and certificate checks.
.ifndef FROM_C_http_fetch_url
	.section .text.http_fetch_url,"ax",@progbits
	.globl http_fetch_url
	.type http_fetch_url,@function
http_fetch_url:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 8552
	mov rbx, rdi
	lea r12, [rip + aS]
	mov r15, rcx
	mov dword ptr [rbp - 48], edx
	mov qword ptr [rbp - 104], rsi
	lea rdi, [rbp - 3472]
	mov esi, 1024
	xor eax, eax
	mov r13, r9
	mov r14, r8
	mov rdx, r12
	mov rcx, rbx
	call qword ptr [rip + snprintf_ptr]
	mov rdi, qword ptr [rbp + 24]
	mov esi, 1024
	mov rdx, r12
	mov rcx, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rax, qword ptr [rbp + 32]
	mov dword ptr [r15], 0
	cmp dword ptr [rbp + 56], 0
	lea rcx, [rip + aImageJpegImage]
	mov qword ptr [rbp - 96], r15
	mov qword ptr [rbp - 112], r13
	lea r15, [rbp - 3471]
	lea rsi, [rip + text_a987b6]
	lea r12, [rip + a0123456789abcd_1]
	mov qword ptr [rbp - 88], r14
	mov dword ptr [rax], 0
	mov rax, qword ptr [rbp + 40]
	mov dword ptr [r14], 0
	mov dword ptr [rax], 0
	lea rax, [rip + aTextHtmlApplic]
	mov byte ptr [r13], 0
	lea r13, [rip + text_a9ab94]
	cmove rcx, rax
	xor eax, eax
	mov qword ptr [rbp - 136], rcx
	mov rcx, qword ptr [rip + strstr_ptr]
.L45904:
	cmp dword ptr [rip + is_web_fetch_cancelled], 0
	jne .L4627f
	lea r14, [rbp - 3472]
	mov dword ptr [rbp - 60], eax
	mov rdi, r14
	call rcx
	lea rbx, [rax + 3]
	test rax, rax
	mov rsi, r13
	cmove rbx, r14
	mov rdi, rbx
	call qword ptr [rip + strcspn_ptr]
	cmp rax, 255
	mov ecx, 255
	mov esi, 256
	lea rdi, [rbp - 400]
	lea rdx, [rip + aS_1]
	mov r8, rbx
	cmovae rax, rcx
	xor r14d, r14d
	mov ecx, eax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cmp dword ptr [rbp + 56], 0
	jne .L459e9
	vxorps xmm0, xmm0, xmm0
	movabs rax, 4294967298
	lea rdi, [rbp - 400]
	xor esi, esi
	lea rdx, [rbp - 2448]
	lea rcx, [rbp - 56]
	mov qword ptr [rbp - 56], 0
	vmovups ymmword ptr [rbp - 2432], ymm0
	vmovups ymmword ptr [rbp - 2448], ymm0
	mov qword ptr [rbp - 2444], rax
	vzeroupper
	.byte 0x67,0xe8,0x17,0xe2,0x02,0x00
	mov rdi, qword ptr [rbp - 56]
	mov ebx, eax
	test rdi, rdi
	je .L459ca
	.byte 0x67,0xe8,0x36,0xe6,0x02,0x00
.L459ca:
	test ebx, ebx
	setne r14b
	je .L459e9
	lea rdi, [rip + aWebSHostNotFou]
	lea rsi, [rbp - 400]
	mov edx, ebx
	xor eax, eax
	call log_printf
.L459e9:
	movzx r13d, byte ptr [rbp - 3472]
	mov dword ptr [rbp - 76], r14d
	xor r14d, r14d
	test r13b, r13b
	je .L45a90
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L45a10:
	movzx ebx, r13b
	lea eax, [rbx - 127]
	cmp al, -94
	jb .L45a34
	mov edx, 10
	lea rdi, [rip + http_text_a8e298]
	mov esi, ebx
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	je .L45a7d
.L45a34:
	mov eax, ebx
	and ebx, 15
	mov byte ptr [rbp + r14 - 6544], 37
	shr eax, 4
	movzx ecx, byte ptr [rbx + r12]
	movzx eax, byte ptr [rax + r12]
	mov byte ptr [rbp + r14 - 6543], al
	mov byte ptr [rbp + r14 - 6542], cl
	add r14, 3
.L45a63:
	movzx r13d, byte ptr [r15]
	test r13b, r13b
	je .L45a90
	lea rax, [r14 + 4]
	inc r15
	cmp rax, 3072
	jb .L45a10
	jmp .L45a90
.L45a7d:
	mov byte ptr [rbp + r14 - 6544], r13b
	inc r14
	jmp .L45a63
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L45a90:
	mov edx, 6
	lea rdi, [rbp - 3472]
	lea rsi, [rip + aHttps_0]
	mov byte ptr [rbp + r14 - 6544], 0
	call qword ptr [rip + strncasecmp_ptr]
	lea r13, [rbp - 2448]
	test eax, eax
	mov edi, 4
	mov dword ptr [rbp - 64], eax
	mov rsi, r13
	setne bl
	call qword ptr [rip + clock_gettime_ptr]
	mov rax, qword ptr [rbp - 2448]
	mov edi, dword ptr [rip + http_context_id]
	lea r14, [rbp - 6544]
	mov edx, 1
	mov dword ptr [rip + http_data_401af34], 0
	mov dword ptr [rbp - 44], 0
	mov rsi, r14
	mov qword ptr [rbp - 128], rax
	mov rax, qword ptr [rbp - 2440]
	mov qword ptr [rbp - 120], rax
	call qword ptr [rip + http_data_401a5c8]
	mov r15d, eax
	test eax, eax
	js .L45f60
	.byte 0x0f,0x1f,0x40,0x00
.L45b20:
	mov edi, r15d
	xor esi, esi
	mov rdx, r14
	xor ecx, ecx
	call qword ptr [rip + http_create_request]
	mov r14d, eax
	test eax, eax
	js .L45f54
	mov edi, r14d
	xor esi, esi
	call qword ptr [rip + http_delete_request]
	mov edi, 4
	mov rsi, r13
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 2448], 1000
	mov r13d, 1000
	mulx rcx, rcx, qword ptr [rbp - 2440]
	shr rcx, 18
	add rcx, rax
	cmp qword ptr [rbp + 48], rcx
	jbe .L45bd7
	mov edi, 4
	lea rsi, [rbp - 2448]
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	mulx rax, rax, qword ptr [rbp - 2440]
	imul rcx, qword ptr [rbp - 2448], -1000
	add rcx, qword ptr [rbp + 48]
	shr rax, 18
	sub rcx, rax
	mov eax, 10000
	cmp rcx, 10000
	cmovae rcx, rax
	imul r13d, ecx, 1000
.L45bd7:
	mov rax, qword ptr [rip + http_option_function_b]
	test rax, rax
	je .L45beb
	mov edi, r14d
	mov esi, r13d
	call rax
.L45beb:
	mov rax, qword ptr [rip + http_option_function_c]
	test rax, rax
	je .L45bff
	mov edi, r14d
	mov esi, r13d
	call rax
.L45bff:
	mov rax, qword ptr [rip + http_option_function_d]
	test rax, rax
	je .L45c13
	mov edi, r14d
	mov esi, r13d
	call rax
.L45c13:
	mov rax, qword ptr [rip + http_option_function_e]
	test rax, rax
	je .L45c27
	mov edi, r14d
	mov esi, r13d
	call rax
.L45c27:
	mov rax, qword ptr [rip + http_option_function_f]
	test rax, rax
	je .L45c3d
	mov edi, r14d
	mov esi, 1
	call rax
.L45c3d:
	mov rax, qword ptr [rip + http_option_function_g]
	test rax, rax
	je .L45c53
	mov edi, r14d
	mov esi, 1
	call rax
.L45c53:
	mov rax, qword ptr [rip + http_option_function_a]
	test rax, rax
	je .L45c8d
	mov rdx, qword ptr [rbp - 136]
	mov edi, r14d
	lea rsi, [rip + aAccept_0]
	xor ecx, ecx
	call rax
	mov edi, r14d
	lea rsi, [rip + aAcceptLanguage]
	lea rdx, [rip + aEnUsEnQ09PlQ08]
	xor ecx, ecx
	call qword ptr [rip + http_option_function_a]
.L45c8d:
	mov dword ptr [rip + web_fetch_connection_id], r14d
	mov dword ptr [rip + http_certificate_error], 0
	mov dword ptr [rip + web_redirect_value], 4294967295
	cmp dword ptr [rip + has_certificate_thread_key], 0
	je .L45cc4
	mov edi, dword ptr [rip + key]
	lea rsi, [rip + http_certificate_error]
	call qword ptr [rip + pthread_setspecific_ptr]
.L45cc4:
	mov rax, qword ptr [rip + http_option_function_i]
	test rax, rax
	je .L45de0
	mov edi, r14d
	lea rsi, [rip + record_certificate_status]
	lea rdx, [rip + http_certificate_error]
	call rax
	cmp byte ptr [rip + is_http_certificate_rejected], 0
	jne .L45d07
.L45cf0:
	mov esi, eax
	lea rdi, [rip + aWebCertificate]
	xor eax, eax
	mov byte ptr [rip + is_http_certificate_rejected], 1
	call log_printf
.L45d07:
	mov edi, r14d
	xor esi, esi
	xor edx, edx
	call qword ptr [rip + http_send_request]
	mov dword ptr [rbp - 44], 0
	test eax, eax
	je .L45df7
	cmp dword ptr [rip + is_web_certificate_unchecked], 0
	mov r13d, eax
	setne al
	or bl, al
	xor eax, eax
	test bl, 1
	jne .L45f8c
	cmp dword ptr [rip + is_web_fetch_cancelled], 0
	jne .L45f8c
	cmp r13d, 2157309964
	je .L45d60
	cmp dword ptr [rip + http_certificate_error], 32
	jne .L45f8c
.L45d60:
	mov rsi, qword ptr [rbp + 48]
	lea rdi, [rbp - 400]
	call verify_server_certificate
	test eax, eax
	je .L45f89
	mov edi, r14d
	mov dword ptr [rip + http_data_401af34], 1
	mov dword ptr [rip + web_fetch_connection_id], 4294967295
	call qword ptr [rip + data_401a650]
	mov edi, r15d
	call qword ptr [rip + http_delete_connection]
	mov edi, dword ptr [rip + http_context_id]
	lea r14, [rbp - 6544]
	mov edx, 1
	mov rsi, r14
	call qword ptr [rip + http_data_401a5c8]
	mov r15d, eax
	mov bl, 1
	lea r13, [rbp - 2448]
	test eax, eax
	jns .L45b20
	jmp .L45f60
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L45de0:
	mov eax, 4294967295
	cmp byte ptr [rip + is_http_certificate_rejected], 0
	je .L45cf0
	jmp .L45d07
.L45df7:
	mov edi, r14d
	lea rsi, [rbp - 44]
	call qword ptr [rip + http_get_status_code]
	mov r13d, eax
	mov eax, dword ptr [rbp - 44]
	mov rcx, qword ptr [rbp - 88]
	mov dword ptr [rcx], eax
	test r13d, r13d
	jne .L45f92
	mov edi, r14d
	lea rsi, [rbp - 56]
	lea rdx, [rbp - 72]
	mov qword ptr [rbp - 56], 0
	mov qword ptr [rbp - 72], 0
	call qword ptr [rip + http_response_functions]
	mov rbx, qword ptr [rbp - 56]
	test eax, eax
	sete al
	test rbx, rbx
	setne cl
	and cl, al
	cmp cl, 1
	jne .L45e56
	mov r13, qword ptr [rbp - 72]
	jmp .L45e61
.L45e56:
	xor r13d, r13d
	mov qword ptr [rbp - 72], 0
.L45e61:
	mov rcx, qword ptr [rbp - 112]
	mov r8, qword ptr [rbp + 16]
	mov rdi, rbx
	mov rsi, r13
	lea rdx, [rip + aContentType]
	call find_header_value
	mov eax, dword ptr [rbp - 44]
	cmp eax, 304
	je .L4629c
	add eax, 4294966996
	cmp eax, 100
	jae .L4629c
	mov rsi, r13
	lea r13, [rbp - 2448]
	mov r8d, 2048
	mov rdi, rbx
	lea rdx, [rip + aLocation]
	mov rcx, r13
	call find_header_value
	mov edi, r14d
	mov dword ptr [rip + web_fetch_connection_id], 4294967295
	call qword ptr [rip + data_401a650]
	mov edi, r15d
	call qword ptr [rip + http_delete_connection]
	cmp byte ptr [rbp - 2448], 0
	lea rbx, [rbp - 3472]
	lea r14, [rbp - 8592]
	je .L46289
	mov rdi, rbx
	mov rsi, r13
	mov rdx, r14
	call resolve_link_url
	test eax, eax
	jne .L46289
	mov esi, 1024
	mov rdi, rbx
	lea rdx, [rip + aS]
	mov rcx, r14
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov eax, dword ptr [rbp - 60]
	mov rcx, qword ptr [rip + strstr_ptr]
	lea r15, [rbp - 3471]
	lea rsi, [rip + text_a987b6]
	lea r13, [rip + text_a9ab94]
	inc eax
	cmp eax, 9
	jne .L45904
	mov eax, 4294967290
	jmp .L46449
.L45f54:
	mov edi, r15d
	call qword ptr [rip + http_delete_connection]
	mov r15d, r14d
.L45f60:
	mov rax, qword ptr [rbp + 40]
	lea rdi, [rip + aWebRequestForS]
	lea rsi, [rbp - 6544]
	mov edx, r15d
	mov dword ptr [rax], r15d
	xor eax, eax
	call log_printf
	mov eax, 4294967295
	jmp .L46449
.L45f89:
	mov eax, dword ptr [rbp - 44]
.L45f8c:
	mov rcx, qword ptr [rbp - 88]
	mov dword ptr [rcx], eax
.L45f92:
	mov rdx, qword ptr [rbp - 120]
	cmp dword ptr [rbp - 64], 0
	movabs rax, 4835703278458516699
	mulx r12, r12, rax
	mov rax, qword ptr [rip + http_certificate_hook]
	mov dword ptr [rbp - 56], 0
	mov dword ptr [rbp - 72], 0
	setne cl
	test rax, rax
	sete dl
	or dl, cl
	jne .L45ffe
	lea rsi, [rbp - 56]
	lea rdx, [rbp - 72]
	mov edi, r14d
	call rax
	test eax, eax
	jne .L45ffe
	mov edx, dword ptr [rbp - 56]
	mov ecx, dword ptr [rbp - 72]
	mov r8d, dword ptr [rip + web_redirect_value]
	lea rdi, [rip + aWebSSslError0x]
	lea rsi, [rbp - 6544]
	xor eax, eax
	call log_printf
.L45ffe:
	mov edi, r14d
	shr r12, 18
	mov dword ptr [rip + web_fetch_connection_id], 4294967295
	call qword ptr [rip + data_401a650]
	mov edi, r15d
	call qword ptr [rip + http_delete_connection]
	mov rax, qword ptr [rbp + 40]
	mov dword ptr [rax], r13d
	cmp r13d, 2151886943
	jg .L4605a
	lea eax, [r13 + 2143088541]
	cmp eax, 29
	ja .L460db
	lea rcx, [rip + jpt_4604C]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	lea rbx, [rip + aNetwork]
	jmp .L46114
.L4605a:
	cmp r13d, 2151895136
	jg .L46081
	cmp r13d, 2151886944
	je .L460c9
	cmp r13d, 2151895136
	jne .L460db
	lea rbx, [rip + aHttpsCertifica]
	jmp .L46114
.L46081:
	cmp r13d, 2151895137
	je .L460d2
	cmp r13d, 2157309964
	jne .L460db
	lea rbx, [rip + aSslUnknownCa]
	jmp .L46114
	lea rbx, [rip + aTimeout]
	jmp .L46114
	lea rbx, [rip + aAborted]
	jmp .L46114
	lea rbx, [rip + aBadResponse]
	jmp .L46114
	lea rbx, [rip + aSsl]
	jmp .L46114
	lea rbx, [rip + aResponseHeader]
	jmp .L46114
.L460c9:
	lea rbx, [rip + aInvalidUrl]
	jmp .L46114
.L460d2:
	lea rbx, [rip + aHttpsHandshake]
	jmp .L46114
.L460db:
	mov ecx, r13d
	mov eax, r13d
	lea rsi, [rip + aSsl]
	lea rdx, [rip + text_a796d4]
	lea rbx, [rip + aDns]
	and ecx, 4294901760
	and eax, 4294963200
	cmp ecx, 2157248512
	cmove rdx, rsi
	cmp eax, 2151899136
	cmovne rbx, rdx
.L46114:
	lea rsi, [rbp - 2448]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	mov eax, dword ptr [rbp - 2448]
	mulx r8, r8, qword ptr [rbp - 2440]
	sub eax, dword ptr [rbp - 128]
	mov r10d, dword ptr [rip + http_certificate_error]
	imul eax, eax, 1000
	shr r8, 18
	sub r8d, r12d
	add r8d, eax
	cmp dword ptr [rbp - 64], 0
	je .L4616c
	mov r9d, dword ptr [rbp - 60]
	lea r11, [rip + text_aa52dc]
	jmp .L46197
.L4616c:
	mov r9d, dword ptr [rbp - 60]
	test r10d, r10d
	je .L46190
	cmp dword ptr [rip + is_web_certificate_unchecked], 0
	lea rax, [rip + aNotVerified]
	lea r11, [rip + aNotVerifiedOpe]
	cmove r11, rax
	jmp .L46197
.L46190:
	lea r11, [rip + aOk]
.L46197:
	xor eax, eax
	lea rdi, [rip + aWebSSend0xXSAf]
	lea rsi, [rbp - 6544]
	mov edx, r13d
	mov rcx, rbx
	push r10
	push r11
	call log_printf
	add rsp, 16
	cmp dword ptr [rip + is_web_fetch_cancelled], 0
	mov eax, 4294967196
	jne .L46449
	mov eax, dword ptr [rbp - 64]
	or eax, dword ptr [rip + is_web_certificate_unchecked]
	je .L4624c
.L461d7:
	mov eax, r13d
	mov ecx, dword ptr [rbp - 76]
	and eax, 4294963200
	cmp eax, 2151899136
	sete al
	or cl, al
	mov eax, 4294967294
	jne .L46449
	lea rsi, [rbp - 2448]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 2448], 1000
	mulx rcx, rcx, qword ptr [rbp - 2440]
	shr rcx, 18
	add rcx, rax
	cmp rcx, qword ptr [rbp + 48]
	setae al
	cmp r13d, 2151878760
	sete cl
	or cl, al
	movzx eax, cl
	xor eax, -3
	jmp .L46449
.L4624c:
	mov eax, dword ptr [rip + http_certificate_error]
	test eax, eax
	jne .L4626f
	cmp r13d, 2157309964
	je .L4626c
	cmp r13d, 2151895136
	jne .L461d7
.L4626c:
	mov eax, r13d
.L4626f:
	mov rcx, qword ptr [rbp + 40]
	mov dword ptr [rcx], eax
	mov eax, 4294967291
	jmp .L46449
.L4627f:
	mov eax, 4294967196
	jmp .L46449
.L46289:
	mov eax, dword ptr [rbp - 44]
	mov rcx, qword ptr [rbp + 40]
	mov dword ptr [rcx], eax
	mov eax, 4294967293
	jmp .L46449
.L4629c:
	mov eax, dword ptr [rbp - 48]
	xor r12d, r12d
	movabs r13, 4835703278458516699
.L462ac:
	mov esi, r12d
	add rsi, qword ptr [rbp - 104]
	mov edx, eax
	mov edi, r14d
	sub edx, r12d
	call qword ptr [rip + data_401a640]
	mov ebx, eax
	test eax, eax
	jle .L46320
	add r12d, ebx
	cmp dword ptr [rbp + 56], 0
	jne .L462d7
	mov dword ptr [rip + http_last_status], r12d
.L462d7:
	cmp dword ptr [rip + is_web_fetch_cancelled], 0
	jne .L46320
	mov edi, 4
	lea rsi, [rbp - 2448]
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, r13
	imul rax, qword ptr [rbp - 2448], 1000
	mulx rcx, rcx, qword ptr [rbp - 2440]
	shr rcx, 18
	add rcx, rax
	cmp rcx, qword ptr [rbp + 48]
	ja .L46320
	mov eax, dword ptr [rbp - 48]
	cmp r12d, eax
	jb .L462ac
	jmp .L46323
.L46320:
	mov eax, dword ptr [rbp - 48]
.L46323:
	cmp r12d, eax
	jb .L4634a
	lea rsi, [rbp - 2448]
	mov edx, 1
	mov edi, r14d
	call qword ptr [rip + data_401a640]
	mov rdx, qword ptr [rbp + 32]
	xor ecx, ecx
	test eax, eax
	setg cl
	mov dword ptr [rdx], ecx
.L4634a:
	mov edi, r14d
	mov dword ptr [rip + web_fetch_connection_id], 4294967295
	call qword ptr [rip + data_401a650]
	mov edi, r15d
	call qword ptr [rip + http_delete_connection]
	cmp dword ptr [rip + is_web_fetch_cancelled], 0
	mov eax, 4294967196
	jne .L46449
	test ebx, ebx
	setns al
	test r12d, r12d
	setne cl
	or cl, al
	je .L46400
	test ebx, ebx
	js .L463cc
	lea rsi, [rbp - 2448]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	mulx rax, rax, qword ptr [rbp - 2440]
	test ebx, ebx
	je .L463d6
	imul rcx, qword ptr [rbp - 2448], 1000
	shr rax, 18
	add rax, rcx
	cmp rax, qword ptr [rbp + 48]
	jbe .L463d6
.L463cc:
	mov rax, qword ptr [rbp + 32]
	mov dword ptr [rax], 1
.L463d6:
	mov rax, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp + 24]
	lea rdx, [rip + aS]
	lea rcx, [rbp - 3472]
	mov esi, 1024
	mov dword ptr [rax], r12d
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	xor eax, eax
	jmp .L46449
.L46400:
	mov rax, qword ptr [rbp + 40]
	lea rsi, [rbp - 2448]
	mov edi, 4
	mov dword ptr [rax], ebx
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 2448], 1000
	mulx rcx, rcx, qword ptr [rbp - 2440]
	shr rcx, 18
	add rcx, rax
	xor eax, eax
	cmp rcx, qword ptr [rbp + 48]
	setb al
	or eax, -4
.L46449:
	add rsp, 8552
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
	.size http_fetch_url, . - http_fetch_url
.endif

// Unsure: callback that records certificate verification flags.
.ifndef FROM_C_record_certificate_status
	.section .text.record_certificate_status,"ax",@progbits
	.globl record_certificate_status
	.type record_certificate_status,@function
record_certificate_status:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	test r8, r8
	je .L4a813
.L4a7ec:
	inc dword ptr [r8 + 8]
	xor eax, eax
	mov dword ptr [r8 + 12], ecx
	test esi, esi
	je .L4a845
	or dword ptr [r8], esi
	cmp esi, 32
	jne .L4a83e
	cmp dword ptr [r8 + 20], 0
	je .L4a83e
	mov dword ptr [r8 + 16], 1
	jmp .L4a845
.L4a813:
	cmp dword ptr [rip + has_certificate_thread_key], 0
	je .L4a83a
	mov edi, dword ptr [rip + key]
	mov ebx, esi
	mov r14d, ecx
	call qword ptr [rip + pthread_getspecific_ptr]
	mov ecx, r14d
	mov esi, ebx
	mov r8, rax
	test rax, rax
	jne .L4a7ec
.L4a83a:
	neg esi
	jmp .L4a843
.L4a83e:
	cmp dword ptr [r8 + 4], 1
.L4a843:
	sbb eax, eax
.L4a845:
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
	.size record_certificate_status, . - record_certificate_status
.endif

// Verifies a server's certificate chain against built in roots and caches the result.
.ifndef FROM_C_verify_server_certificate
	.section .text.verify_server_certificate,"ax",@progbits
	.globl verify_server_certificate
	.type verify_server_certificate,@function
verify_server_certificate:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 20168
	mov r15, rdi
	lea rdi, [rip + certificate_lock]
	mov rbx, rsi
	call qword ptr [rip + pthread_mutex_lock_ptr]
	movsxd r12, dword ptr [rip + certificate_cache_count]
	test r12, r12
	jle .L4a8e1
	mov qword ptr [rbp - 56], rbx
	mov r13, r15
	mov r14d, 4294967295
	lea r15, [rip + certificate_cache]
	mov ebx, 1
	.byte 0x0f,0x1f,0x40,0x00
.L4a8a0:
	mov edx, 127
	mov rdi, r15
	mov rsi, r13
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	jne .L4a8bd
	movsx r14d, byte ptr [r15 + 128]
.L4a8bd:
	cmp rbx, r12
	jae .L4a8d1
	add r15, 129
	inc rbx
	test r14d, r14d
	js .L4a8a0
.L4a8d1:
	mov rbx, qword ptr [rbp - 56]
	mov r15, r13
	test r14d, r14d
	jns .L4b6a5
.L4a8e1:
	lea rsi, [rbp - 20208]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 20208], 1000
	mulx rcx, rcx, qword ptr [rbp - 20200]
	shr rcx, 18
	lea rax, [rax + rcx + 8000]
	cmp rbx, rax
	cmovb rax, rbx
	xor edi, edi
	mov qword ptr [rbp - 56], rax
	call qword ptr [rip + time_ptr]
	mov r12, rax
	vpxor xmm0, xmm0, xmm0
	lea r14, [rbp - 152]
	movabs rax, 4294967298
	lea rdx, [rip + aD_0]
	mov esi, 8
	mov ecx, 443
	mov qword ptr [rbp - 120], 0
	vmovdqu ymmword ptr [rbp - 192], ymm0
	vmovdqu ymmword ptr [rbp - 208], ymm0
	mov qword ptr [rbp - 204], rax
	mov rdi, r14
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	lea rdx, [rbp - 208]
	lea rcx, [rbp - 120]
	mov rdi, r15
	mov rsi, r14
	.byte 0x67,0xe8,0x33,0x92,0x02,0x00
	mov rdi, qword ptr [rbp - 120]
	test eax, eax
	sete al
	test rdi, rdi
	setne cl
	test al, cl
	je .L4ac43
	mov eax, dword ptr [rdi + 4]
	mov esi, dword ptr [rdi + 8]
	mov edx, dword ptr [rdi + 12]
	mov edi, eax
	call qword ptr [rip + socket_ptr]
	test eax, eax
	js .L4ac60
	mov r13d, eax
	mov rax, qword ptr [rbp - 120]
	mov edi, r13d
	mov rsi, qword ptr [rax + 32]
	mov edx, dword ptr [rax + 16]
	call qword ptr [rip + connect_ptr]
	mov dword ptr [rbp - 48], 4294967295
	test eax, eax
	jne .L4b5f4
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	cmp rax, 256
	jae .L4b5f4
	mov qword ptr [rbp - 144], r12
	mov qword ptr [rbp - 88], r15
	mov rbx, rax
	mov r14d, 13
	xor r15d, r15d
	movabs r12, 4835703278458516699
	mov word ptr [rbp - 20199], 771
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4aa40:
	mov edi, 4
	lea rsi, [rbp - 112]
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, r12
	imul rax, qword ptr [rbp - 112], 1000
	mulx rcx, rcx, qword ptr [rbp - 104]
	shr rcx, 18
	add rcx, rax
	mov eax, r15d
	and al, 7
	shrx rax, rcx, rax
	mov ecx, r14d
	add r14, 77
	xor ecx, eax
	mov byte ptr [rbp + r15 - 20197], cl
	inc r15
	cmp r14, 2477
	jne .L4aa40
	vmovaps xmm0, xmmword ptr [rip + http_block_b05130]
	mov rsi, qword ptr [rbp - 88]
	movabs rax, 3819104163690748928
	mov word ptr [rbp - 20165], 0
	mov byte ptr [rbp - 20163], 24
	lea rdi, [rbp - 20125]
	mov rdx, rbx
	mov qword ptr [rbp - 20146], rax
	lea rax, [rbx + 5]
	vmovups xmmword ptr [rbp - 20162], xmm0
	mov word ptr [rbp - 20138], 1
	mov word ptr [rbp - 20134], 0
	mov byte ptr [rbp - 20132], ah
	mov byte ptr [rbp - 20131], al
	lea rax, [rbx + 3]
	mov byte ptr [rbp - 20130], ah
	mov byte ptr [rbp - 20129], al
	mov word ptr [rbp - 20128], 0
	mov byte ptr [rbp - 20126], bl
	call qword ptr [rip + memcpy_ptr]
	vmovdqa xmm0, xmmword ptr [rip + http_block_b05150]
	movabs rax, 1657331260076329472
	lea rcx, [rbp - 20199]
	mov r14, qword ptr [rbp - 56]
	xor r15d, r15d
	mov qword ptr [rcx + rbx + 74], rax
	movabs rax, 144127283190306816
	mov qword ptr [rcx + rbx + 82], rax
	mov word ptr [rcx + rbx + 90], 1
	mov word ptr [rcx + rbx + 108], 262
	lea rax, [rbx + 110]
	vmovdqu xmmword ptr [rcx + rbx + 92], xmm0
	lea ecx, [rbx + 45]
	movbe word ptr [rbp - 20136], cx
	mov word ptr [rbp - 20203], 1
	mov byte ptr [rbp - 20201], ah
	mov byte ptr [rbp - 20200], al
	lea rax, [rbx + 114]
	add rbx, 119
	mov word ptr [rbp - 20208], 790
	mov byte ptr [rbp - 20206], 1
	mov qword ptr [rbp - 72], rbx
	lea rbx, [rbp - 112]
	mov byte ptr [rbp - 20205], ah
	mov byte ptr [rbp - 20204], al
	nop dword ptr [rax]
.L4abb0:
	mov r12, qword ptr [rbp - 72]
	sub r12, r15
	jbe .L4ac6b
	mov edi, 4
	mov rsi, rbx
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 112], 1000
	mulx rcx, rcx, qword ptr [rbp - 104]
	shr rcx, 18
	add rcx, rax
	cmp rcx, r14
	jae .L4ac3a
	vmovdqu xmm0, xmmword ptr [rip + block_ab7330]
	mov edi, r13d
	mov esi, 65535
	mov edx, 4101
	mov rcx, rbx
	mov r8d, 16
	vmovdqa xmmword ptr [rbp - 112], xmm0
	call qword ptr [rip + setsockopt_ptr]
	lea rsi, [rbp + r15 - 20208]
	mov edi, r13d
	mov rdx, r12
	xor ecx, ecx
	call qword ptr [rip + send_ptr]
	add r15, rax
	test rax, rax
	jg .L4abb0
.L4ac3a:
	mov r15, qword ptr [rbp - 88]
	jmp .L4b5f4
.L4ac43:
	test rdi, rdi
	je .L4ac4e
	.byte 0x67,0xe8,0xb2,0x93,0x02,0x00
.L4ac4e:
	lea rdx, [rip + aProbeFailedDns]
	mov r14d, 4294967295
	jmp .L4b62e
.L4ac60:
	mov r14d, 4294967295
	jmp .L4b604
.L4ac6b:
	mov dword ptr [rbp - 72], r13d
	mov r13, qword ptr [rip + clock_gettime_ptr]
	lea r12, [rbp - 20208]
	mov qword ptr [rbp - 64], 0
	mov dword ptr [rbp - 80], 0
.L4ac8c:
	xor r14d, r14d
.L4ac8f:
	cmp r14, 4
	ja .L4ad58
	mov edi, 4
	mov rsi, r12
	call r13
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 20208], 1000
	mulx rcx, rcx, qword ptr [rbp - 20200]
	shr rcx, 18
	add rcx, rax
	mov rax, qword ptr [rbp - 56]
	sub rax, rcx
	jbe .L4b5ec
	mov rdx, rax
	movabs rcx, 2361183241434822607
	mov esi, 65535
	mov r8d, 16
	shr rdx, 3
	mulx rcx, rcx, rcx
	mov r15d, dword ptr [rbp - 72]
	mov edx, 4102
	shr rcx, 4
	mov qword ptr [rbp - 20208], rcx
	imul rcx, rcx, 1000
	mov edi, r15d
	sub rax, rcx
	mov rcx, r12
	imul rax, rax, 1000
	mov qword ptr [rbp - 20200], rax
	call qword ptr [rip + setsockopt_ptr]
	mov edx, 5
	lea rsi, [rbp + r14 - 125]
	mov edi, r15d
	xor ecx, ecx
	sub rdx, r14
	call qword ptr [rip + recv_ptr]
	add r14, rax
	test rax, rax
	jg .L4ac8f
	jmp .L4b5ec
.L4ad58:
	movbe ax, word ptr [rbp - 122]
	movzx eax, ax
	mov rbx, rax
	add eax, 4294947295
	cmp eax, 4294947296
	jb .L4b5ec
	movzx eax, byte ptr [rbp - 125]
	cmp eax, 22
	je .L4ae56
	cmp eax, 21
	je .L4b0f6
	mov r13d, dword ptr [rbp - 72]
	xor r14d, r14d
	lea rsi, [rbp - 112]
.L4ad95:
	mov r15, rbx
	sub r15, r14
	jbe .L4af4e
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 112], 1000
	lea r8, [rbp - 112]
	mulx rcx, rcx, qword ptr [rbp - 104]
	shr rcx, 18
	add rcx, rax
	mov rax, qword ptr [rbp - 56]
	sub rax, rcx
	jbe .L4b5ec
	mov rdx, rax
	movabs rcx, 2361183241434822607
	mov edi, r13d
	mov esi, 65535
	shr rdx, 3
	mulx rcx, rcx, rcx
	mov edx, 4102
	shr rcx, 4
	mov qword ptr [rbp - 112], rcx
	imul rcx, rcx, 1000
	sub rax, rcx
	mov rcx, r8
	mov r8d, 16
	imul rax, rax, 1000
	mov qword ptr [rbp - 104], rax
	call qword ptr [rip + setsockopt_ptr]
	lea rsi, [rbp + r14 - 20208]
	mov edi, r13d
	mov rdx, r15
	xor ecx, ecx
	call qword ptr [rip + recv_ptr]
	lea rsi, [rbp - 112]
	add r14, rax
	test rax, rax
	jg .L4ad95
	jmp .L4b5ec
.L4ae56:
	mov rax, qword ptr [rbp - 64]
	add rax, rbx
	mov qword ptr [rbp - 136], rax
	cmp rax, 80000
	ja .L4b5ec
	lea rax, [rip + certificate_chain_data]
	xor r14d, r14d
	add qword ptr [rbp - 64], rax
.L4ae7e:
	mov r15, rbx
	sub r15, r14
	jbe .L4af57
	mov edi, 4
	mov rsi, r12
	call r13
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 20208], 1000
	mulx rcx, rcx, qword ptr [rbp - 20200]
	shr rcx, 18
	add rcx, rax
	mov rax, qword ptr [rbp - 56]
	sub rax, rcx
	jbe .L4b5ec
	mov rdx, rax
	movabs rcx, 2361183241434822607
	mov esi, 65535
	mov r8d, 16
	shr rdx, 3
	mulx rcx, rcx, rcx
	mov r13d, dword ptr [rbp - 72]
	mov edx, 4102
	shr rcx, 4
	mov qword ptr [rbp - 20208], rcx
	imul rcx, rcx, 1000
	mov edi, r13d
	sub rax, rcx
	mov rcx, r12
	imul rax, rax, 1000
	mov qword ptr [rbp - 20200], rax
	call qword ptr [rip + setsockopt_ptr]
	mov rax, qword ptr [rbp - 64]
	mov edi, r13d
	mov r13, qword ptr [rip + clock_gettime_ptr]
	mov rdx, r15
	xor ecx, ecx
	lea rsi, [rax + r14]
	call qword ptr [rip + recv_ptr]
	add r14, rax
	test rax, rax
	jg .L4ae7e
	jmp .L4b5ec
.L4af4e:
	mov r13, qword ptr [rip + clock_gettime_ptr]
	jmp .L4afb2
.L4af57:
	mov r8, qword ptr [rbp - 136]
	cmp r8, 4
	jb .L4afae
	mov ecx, 4
	xor eax, eax
	lea rdi, [rip + certificate_chain_data]
.L4af72:
	movzx esi, byte ptr [rax + rdi + 2]
	movzx edx, byte ptr [rax + rdi + 1]
	movzx r15d, byte ptr [rax + rdi + 3]
	shl edx, 16
	shl esi, 8
	or esi, edx
	or r15, rsi
	add rcx, r15
	cmp rcx, r8
	ja .L4afae
	lea r14, [rdi + rax]
	cmp byte ptr [r14], 11
	je .L4afc8
	lea rcx, [rax + r15 + 8]
	lea rax, [rax + r15 + 4]
	cmp rcx, r8
	jbe .L4af72
.L4afae:
	mov qword ptr [rbp - 64], r8
.L4afb2:
	mov eax, dword ptr [rbp - 80]
	inc eax
	mov dword ptr [rbp - 80], eax
	cmp eax, 64
	jne .L4ac8c
	jmp .L4b5ec
.L4afc8:
	cmp r15d, 3
	jb .L4b5ec
	movzx ecx, byte ptr [r14 + 5]
	movzx eax, byte ptr [r14 + 4]
	shl eax, 16
	shl ecx, 8
	or ecx, eax
	movzx eax, byte ptr [r14 + 6]
	or rax, rcx
	mov qword ptr [rbp - 136], rax
	cmp rax, 3
	jb .L4b5ec
	add r14, 4
	mov edx, 3
	mov esi, 6
	xor eax, eax
	xor ecx, ecx
	xor edi, edi
.L4b011:
	mov qword ptr [rbp - 80], rcx
	movzx ecx, byte ptr [r14 + rdx + 1]
	mov qword ptr [rbp - 64], rax
	movzx eax, byte ptr [r14 + rdx]
	movzx r12d, byte ptr [r14 + rdx + 2]
	shl eax, 16
	shl ecx, 8
	or ecx, eax
	or r12, rcx
	lea rax, [r12 + rsi]
	mov qword ptr [rbp - 56], rax
	cmp rax, r15
	ja .L4b5ec
	lea r13, [r12 + rdi]
	cmp r13, 98304
	ja .L4b5ec
	lea rax, [rip + http_data_4077e50]
	add rsi, r14
	mov rdx, r12
	add rdi, rax
	mov rbx, rdi
	call qword ptr [rip + memcpy_ptr]
	mov rcx, qword ptr [rbp - 80]
	lea rax, [rip + http_data_408fe50]
	mov rdx, qword ptr [rbp - 56]
	mov qword ptr [rcx + rax], rbx
	mov rbx, qword ptr [rbp - 64]
	lea rax, [rip + certificate_name_buffer]
	mov qword ptr [rcx + rax], r12
	lea r12, [rbx + 1]
	cmp rdx, qword ptr [rbp - 136]
	ja .L4b0b7
	lea rsi, [rdx + 3]
	add rcx, 8
	mov rdi, r13
	mov rax, r12
	cmp rbx, 11
	jb .L4b011
.L4b0b7:
	mov eax, dword ptr [rip + certificate_chain_count]
	test eax, eax
	jne .L4b503
	mov ecx, dword ptr [rip + certificate_chain_length]
	mov eax, 1
	mov dword ptr [rbp - 48], ecx
	cmp ecx, 159
	jg .L4b4fd
	lea rax, [rip + aWebHTrustRoots]
	lea r15, [rip + certificate_byte_table]
	mov qword ptr [rbp - 56], rax
	jmp .L4b216
.L4b0f6:
	mov r13d, dword ptr [rbp - 72]
	cmp rbx, 4
	mov r12d, 2
	mov dword ptr [rbp - 112], 0
	cmovb r12, rbx
	xor r15d, r15d
	lea rbx, [rbp - 20208]
.L4b119:
	mov r14, r12
	sub r14, r15
	jbe .L4b5ec
	mov edi, 4
	mov rsi, rbx
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 20208], 1000
	mulx rcx, rcx, qword ptr [rbp - 20200]
	shr rcx, 18
	add rcx, rax
	mov rax, qword ptr [rbp - 56]
	sub rax, rcx
	jbe .L4b5ec
	mov rdx, rax
	movabs rcx, 2361183241434822607
	mov edi, r13d
	mov esi, 65535
	mov r8d, 16
	shr rdx, 3
	mulx rcx, rcx, rcx
	mov edx, 4102
	shr rcx, 4
	mov qword ptr [rbp - 20208], rcx
	imul rcx, rcx, 1000
	sub rax, rcx
	mov rcx, rbx
	imul rax, rax, 1000
	mov qword ptr [rbp - 20200], rax
	call qword ptr [rip + setsockopt_ptr]
	lea rsi, [rbp + r15 - 112]
	mov edi, r13d
	mov rdx, r14
	xor ecx, ecx
	call qword ptr [rip + recv_ptr]
	add r15, rax
	test rax, rax
	jg .L4b119
	jmp .L4b5ec
.L4b1de:
	mov r14, qword ptr [rip + free_ptr]
	call r14
	mov rdi, qword ptr [rbp - 48]
	call r14
.L4b1ef:
	mov rdi, r13
	vzeroupper
	call qword ptr [rip + free_ptr]
	mov eax, dword ptr [rip + certificate_chain_length]
	mov dword ptr [rbp - 48], eax
.L4b204:
	add qword ptr [rbp - 56], 25
	cmp dword ptr [rbp - 48], 160
	jge .L4b4f0
.L4b216:
	mov rdi, qword ptr [rbp - 56]
	lea rsi, [rip + aBeginCertifica]
	vzeroupper
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L4b4f0
	mov rdi, rax
	lea rsi, [rip + aEndCertificate]
	mov r13, rax
	call qword ptr [rip + strstr_ptr]
	mov qword ptr [rbp - 56], rax
	test rax, rax
	je .L4b4f0
	cmp byte ptr [rip + http_byte_40a70a0], 0
	jne .L4b2c1
	vpcmpeqd ymm0, ymm0, ymm0
	xor eax, eax
	lea rdx, [rip + aAbcdefghijklmn_1]
	vmovdqu ymmword ptr [rip + http_block_40a7080], ymm0
	vmovdqu ymmword ptr [rip + http_block_40a7060], ymm0
	vmovdqu ymmword ptr [rip + http_block_40a7040], ymm0
	vmovdqu ymmword ptr [rip + http_block_40a7020], ymm0
	vmovdqu ymmword ptr [rip + http_block_40a7000], ymm0
	vmovdqu ymmword ptr [rip + http_block_40a6fe0], ymm0
	vmovdqu ymmword ptr [rip + http_block_40a6fc0], ymm0
	vmovdqu ymmword ptr [rip + certificate_byte_table], ymm0
.L4b2a9:
	movzx ecx, byte ptr [rax + rdx]
	mov byte ptr [rcx + r15], al
	inc rax
	cmp rax, 64
	jne .L4b2a9
	mov byte ptr [rip + http_byte_40a70a0], 1
.L4b2c1:
	lea rax, [r13 + 27]
	cmp qword ptr [rbp - 56], rax
	je .L4b204
	mov rax, qword ptr [rbp - 56]
	xor r14d, r14d
	mov ecx, 27
	xor edx, edx
	xor esi, esi
	sub rax, r13
	jmp .L4b2ef
.L4b2e4:
	add edx, 6
.L4b2e7:
	inc rcx
	cmp rax, rcx
	je .L4b32d
.L4b2ef:
	movzx edi, byte ptr [r13 + rcx]
	movsx edi, byte ptr [rdi + r15]
	test edi, edi
	js .L4b2e7
	shl esi, 6
	or esi, edi
	cmp edx, 2
	jl .L4b2e4
	cmp r14, 4095
	ja .L4b204
	add edx, -2
	lea r8, [rip + http_data_40a5fa0]
	shrx edi, esi, edx
	mov byte ptr [r14 + r8], dil
	inc r14
	jmp .L4b2e7
.L4b32d:
	cmp r14, 33
	jb .L4b204
	lea r13, [rbp - 20208]
	vpxor xmm0, xmm0, xmm0
	lea rsi, [rip + append_to_buffer]
	lea rdx, [rbp - 112]
	mov qword ptr [rbp - 96], 0
	mov rdi, r13
	vmovdqa xmmword ptr [rbp - 112], xmm0
	vzeroupper
	.byte 0x67,0xe8,0xca,0x6b,0x12,0x00
	mov rdi, r13
	lea rsi, [rip + http_data_40a5fa0]
	mov rdx, r14
	.byte 0x67,0xe8,0x37,0x72,0x12,0x00
	cmp byte ptr [rbp - 19628], 0
	mov r13, qword ptr [rbp - 112]
	sete al
	cmp dword ptr [rbp - 19888], 0
	setne cl
	test r13, r13
	sete dl
	or dl, al
	or dl, cl
	jne .L4b1ef
	movsxd r14, dword ptr [rbp - 48]
	lea rax, [rip + http_data_40a3790]
	vpxor xmm0, xmm0, xmm0
	shl r14, 6
	add r14, rax
	mov rax, qword ptr [rbp - 104]
	vmovdqu ymmword ptr [r14 + 32], ymm0
	vmovdqu ymmword ptr [r14 + 16], ymm0
	mov qword ptr [r14], r13
	mov qword ptr [r14 + 8], rax
	xor eax, eax
	cmp byte ptr [rbp - 19608], 0
	setne al
	mov dword ptr [r14 + 16], eax
	movzx eax, byte ptr [rbp - 20208]
	mov byte ptr [r14 + 24], al
	cmp eax, 2
	je .L4b480
	cmp eax, 1
	jne .L4b1ef
	mov rdi, qword ptr [rbp - 20192]
	mov rbx, qword ptr [rip + malloc_ptr]
	mov qword ptr [rbp - 80], rdi
	vzeroupper
	call rbx
	mov rdi, qword ptr [rbp - 20176]
	mov rcx, rbx
	mov rbx, rax
	mov qword ptr [rbp - 64], rdi
	call rcx
	test rbx, rbx
	mov rdi, rbx
	mov qword ptr [rbp - 48], rax
	sete dl
	test rax, rax
	sete cl
	or cl, dl
	jne .L4b1de
	mov r13, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 20200]
	mov rbx, rdi
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	mov rsi, qword ptr [rbp - 20184]
	mov rdi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 64]
	call qword ptr [rip + memcpy_ptr]
	mov qword ptr [r14 + 32], rbx
	mov qword ptr [r14 + 40], r13
	mov eax, 56
	mov ecx, 48
	jmp .L4b4ca
.L4b480:
	mov rdi, qword ptr [rbp - 20184]
	mov qword ptr [rbp - 64], rdi
	vzeroupper
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rbp - 48], rax
	test rax, rax
	je .L4b1ef
	mov rsi, qword ptr [rbp - 20192]
	mov rdi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 64]
	call qword ptr [rip + memcpy_ptr]
	mov eax, dword ptr [rbp - 20200]
	mov ecx, 40
	mov dword ptr [r14 + 32], eax
	mov eax, 48
.L4b4ca:
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [r14 + rcx], rdx
	mov rdx, qword ptr [rbp - 64]
	mov qword ptr [r14 + rax], rdx
	mov eax, dword ptr [rip + certificate_chain_length]
	inc eax
	mov dword ptr [rbp - 48], eax
	mov dword ptr [rip + certificate_chain_length], eax
	jmp .L4b204
.L4b4f0:
	xor eax, eax
	cmp dword ptr [rbp - 48], 0
	setg al
	lea eax, [rax + rax - 1]
.L4b4fd:
	mov dword ptr [rip + certificate_chain_count], eax
.L4b503:
	test eax, eax
	js .L4b5e5
	movsxd rdx, dword ptr [rip + certificate_chain_length]
	lea r14, [rbp - 20208]
	lea rsi, [rip + http_data_40a3790]
	mov rdi, r14
	vzeroupper
	.byte 0x67,0xe8,0x14,0x84,0x12,0x00
	mov rdx, qword ptr [rbp - 144]
	movabs rax, -4454547087429121353
	mov rdi, r14
	mulx rax, rax, rax
	mov rsi, qword ptr [rbp - 88]
	shr rax, 16
	imul ecx, eax, 86400
	add eax, 719528
	mov dword ptr [rbp - 19868], eax
	sub edx, ecx
	mov dword ptr [rbp - 19864], edx
	mov qword ptr [rbp - 17064], 0
	mov rax, qword ptr [rbp - 20208]
	call qword ptr [rax + 8]
	xor r15d, r15d
	lea rbx, [rip + http_data_408fe50]
	lea r13, [rip + certificate_name_buffer]
.L4b58c:
	mov rax, qword ptr [rbp - 20208]
	mov esi, dword ptr [r15 + r13]
	mov rdi, r14
	call qword ptr [rax + 16]
	mov rax, qword ptr [rbp - 20208]
	mov rsi, qword ptr [r15 + rbx]
	mov rdx, qword ptr [r15 + r13]
	mov rdi, r14
	call qword ptr [rax + 24]
	mov rax, qword ptr [rbp - 20208]
	mov rdi, r14
	call qword ptr [rax + 32]
	add r15, 8
	dec r12
	jne .L4b58c
	mov rax, qword ptr [rbp - 20208]
	lea rdi, [rbp - 20208]
	call qword ptr [rax + 40]
	xor ecx, ecx
	test eax, eax
	sete cl
	mov dword ptr [rbp - 48], ecx
	jmp .L4b5ec
.L4b5e5:
	mov dword ptr [rbp - 48], 0
.L4b5ec:
	mov r15, qword ptr [rbp - 88]
	mov r13d, dword ptr [rbp - 72]
.L4b5f4:
	mov edi, r13d
	vzeroupper
	call qword ptr [rip + close_ptr]
	mov r14d, dword ptr [rbp - 48]
.L4b604:
	mov rdi, qword ptr [rbp - 120]
	.byte 0x67,0xe8,0xf2,0x89,0x02,0x00
	test r14d, r14d
	lea rax, [rip + aNotTrustedByOu]
	lea rcx, [rip + aProbeFailedDns]
	lea rdx, [rip + aTrustedByOurRo]
	cmove rcx, rax
	cmovle rdx, rcx
.L4b62e:
	lea rdi, [rip + aWebOwnTlsVerif]
	mov rsi, r15
	xor eax, eax
	call log_printf
	mov eax, dword ptr [rip + certificate_cache_count]
	test r14d, r14d
	setns cl
	cmp eax, 32
	setl dl
	and dl, cl
	cmp dl, 1
	jne .L4b6a5
	movsxd rdi, eax
	lea rbx, [rip + certificate_cache]
	lea rdx, [rip + aS]
	mov esi, 128
	mov rcx, r15
	lea rax, [rbx + rdi]
	shl rdi, 7
	add rdi, rax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	movsxd rax, dword ptr [rip + certificate_cache_count]
	mov rcx, rax
	shl rcx, 7
	add rcx, rax
	inc eax
	mov byte ptr [rbx + rcx + 128], r14b
	mov dword ptr [rip + certificate_cache_count], eax
.L4b6a5:
	lea rdi, [rip + certificate_lock]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	xor eax, eax
	test r14d, r14d
	setg al
	add rsp, 20168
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
	.size verify_server_certificate, . - verify_server_certificate
.endif

// Copies the value of a named line from a header block.
.ifndef FROM_C_find_header_value
	.section .text.find_header_value,"ax",@progbits
	.globl find_header_value
	.type find_header_value,@function
find_header_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, rdi
	mov rdi, rdx
	mov qword ptr [rbp - 48], r8
	mov r12, rcx
	mov r15, rsi
	mov qword ptr [rbp - 64], rdx
	call qword ptr [rip + strlen_ptr]
	mov qword ptr [rbp - 56], r12
	mov byte ptr [r12], 0
	test r15, r15
	je .L4b80f
	xor r13d, r13d
	mov rbx, rax
	mov r12, r13
	jmp .L4b72f
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4b720:
	inc r12
	mov r13, r12
	cmp r12, r15
	jae .L4b80f
.L4b72f:
	lea rax, [r13 + 1]
	cmp r15, rax
	cmova rax, r15
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L4b740:
	cmp byte ptr [r14 + r12], 10
	je .L4b752
	inc r12
	cmp rax, r12
	jne .L4b740
	mov r12, rax
.L4b752:
	mov rax, r12
	sub rax, r13
	cmp rax, rbx
	jbe .L4b720
	mov rsi, qword ptr [rbp - 64]
	lea rdi, [r14 + r13]
	mov rdx, rbx
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	jne .L4b720
	add r13, rbx
	cmp byte ptr [r14 + r13], 58
	jne .L4b720
	lea rax, [r13 + 1]
	cmp rax, r12
	jae .L4b7b0
	lea r13, [r12 - 1]
	jmp .L4b798
	.byte 0x0f,0x1f,0x40,0x00
.L4b790:
	inc rax
	cmp rax, r12
	jae .L4b7ad
.L4b798:
	movzx ecx, byte ptr [r14 + rax]
	cmp ecx, 32
	je .L4b790
	cmp ecx, 9
	je .L4b790
	lea r13, [rax - 1]
	jmp .L4b7b0
.L4b7ad:
	mov rax, r12
.L4b7b0:
	cmp r12, rax
	ja .L4b7c8
	jmp .L4b7dd
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4b7c0:
	dec r12
	cmp r12, rax
	jbe .L4b7da
.L4b7c8:
	movzx ecx, byte ptr [r14 + r12 - 1]
	cmp ecx, 32
	je .L4b7c0
	cmp ecx, 13
	je .L4b7c0
	jmp .L4b7dd
.L4b7da:
	mov r12, rax
.L4b7dd:
	mov rdx, qword ptr [rbp - 48]
	mov rcx, r12
	mov rbx, qword ptr [rbp - 56]
	sub rcx, rax
	add r13, rdx
	cmp rcx, rdx
	mov rdi, rbx
	cmovb r13, r12
	add r14, rax
	sub r13, rax
	mov rsi, r14
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbx + r13], 0
.L4b80f:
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
	.size find_header_value, . - find_header_value
.endif

// Downloads one HTTPS address into a buffer and describes any failure.
.ifndef FROM_C_download_https_file
	.section .text.download_https_file,"ax",@progbits
	.globl download_https_file
	.type download_https_file,@function
download_https_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 8248
	mov r13d, esi
	mov qword ptr [rbp - 56], rdi
	lea rsi, [rbp - 8288]
	mov edi, 4
	mov rbx, rcx
	mov r12, rdx
	call qword ptr [rip + clock_gettime_ptr]
	mov rax, qword ptr [rbp - 8288]
	movabs rdx, 4835703278458516699
	mov r15, qword ptr [rip + malloc_ptr]
	mov edi, 41024
	mov qword ptr [rbp - 72], rax
	mulx rax, rax, qword ptr [rbp - 8280]
	mov qword ptr [rbp - 64], rax
	call r15
	mov edi, r13d
	mov r14, rax
	call r15
	test rax, rax
	mov rdi, rax
	mov rcx, rbx
	mov dword ptr [r12], 0
	mov dword ptr [rbx], 0
	setne al
	test r14, r14
	setne dl
	test dl, al
	je .L6b24c
	mov rsi, qword ptr [rbp - 56]
	mov qword ptr [rbp - 48], rdi
	lea r8, [rip + http_data_4429dac]
	lea rdx, [rbp - 8288]
	mov rdi, r14
	mov rbx, r12
	mov r12, rcx
	call open_http_request
	test eax, eax
	je .L6b258
	mov rbx, qword ptr [rbp - 56]
	lea rsi, [rip + text_a987b6]
	mov r15d, eax
	mov rdi, rbx
	call qword ptr [rip + strstr_ptr]
	lea r13, [rax + 3]
	test rax, rax
	mov eax, dword ptr [rip + http_int_4429db0]
	cmove r13, rbx
	lea ecx, [rax + 1]
	mov dword ptr [rip + http_int_4429db0], ecx
	cmp eax, 19
	jg .L6b4a1
	lea rsi, [rip + http_text_a75783]
	mov rdi, r13
	call qword ptr [rip + strcspn_ptr]
	cmp dword ptr [rip + is_web_library_ready], 0
	je .L6b2f3
	add r15d, -2
	cmp r15d, 2
	ja .L6b2fc
	mov ecx, r15d
	lea rdx, [rip + http_data_b0726c]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp .L6b303
.L6b24c:
	mov rbx, qword ptr [rip + free_ptr]
	jmp .L6b4ac
.L6b258:
	shr qword ptr [rbp - 64], 18
	xor r15d, r15d
.L6b260:
	mov edi, 4
	lea rsi, [rbp - 88]
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	mov rax, qword ptr [rbp - 88]
	mov r12b, 1
	mulx rcx, rcx, qword ptr [rbp - 80]
	sub rax, qword ptr [rbp - 72]
	imul rax, rax, 1000
	shr rcx, 18
	sub rcx, qword ptr [rbp - 64]
	add rax, rcx
	cmp rax, 14999
	ja .L6b37a
	cmp dword ptr [r14], 0
	js .L6b36e
	mov esi, r15d
	add rsi, qword ptr [rbp - 48]
	mov edi, dword ptr [r14]
	mov eax, r13d
	sub eax, r15d
	movsxd rdx, eax
	call qword ptr [rip + data_401a640]
	inc dword ptr [r14 + 8]
	mov dword ptr [r14 + 16], eax
	test eax, eax
	jle .L6b37a
	add dword ptr [r14 + 12], eax
	add r15d, eax
	cmp r15d, r13d
	jl .L6b260
	xor r12d, r12d
	jmp .L6b37a
.L6b2f3:
	lea rcx, [rip + aHttpLibraryNot]
	jmp .L6b303
.L6b2fc:
	lea rcx, [rip + aNetwork]
.L6b303:
	mov r8d, dword ptr [r14 + 41016]
	cmp r8d, 2151886943
	jg .L6b33f
	lea edx, [r8 + 2143088541]
	cmp edx, 29
	ja .L6b421
	lea rsi, [rip + jpt_6B331]
	movsxd rdx, dword ptr [rsi + 4*rdx]
	add rdx, rsi
	jmp rdx
	lea r9, [rip + aNetwork]
	jmp .L6b45c
.L6b33f:
	cmp r8d, 2151895136
	jg .L6b3c7
	cmp r8d, 2151886944
	je .L6b40f
	cmp r8d, 2151895136
	jne .L6b421
	lea r9, [rip + aHttpsCertifica]
	jmp .L6b45c
.L6b36e:
	inc dword ptr [r14 + 8]
	mov dword ptr [r14 + 16], 4294967295
.L6b37a:
	mov edi, dword ptr [r14]
	mov dword ptr [r14], 4294967295
	test edi, edi
	js .L6b398
	call qword ptr [rip + data_401a650]
	mov edi, dword ptr [r14 + 4]
	call qword ptr [rip + http_delete_connection]
.L6b398:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
	test r15d, r15d
	setg al
	test al, r12b
	je .L6b3b8
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rbx], r15d
	jmp .L6b4b5
.L6b3b8:
	mov rdi, qword ptr [rbp - 48]
	call qword ptr [rip + free_ptr]
	jmp .L6b4b3
.L6b3c7:
	cmp r8d, 2151895137
	je .L6b418
	cmp r8d, 2157309964
	jne .L6b421
	lea r9, [rip + aSslUnknownCa]
	jmp .L6b45c
	lea r9, [rip + aTimeout]
	jmp .L6b45c
	lea r9, [rip + aAborted]
	jmp .L6b45c
	lea r9, [rip + aBadResponse]
	jmp .L6b45c
	lea r9, [rip + aSsl]
	jmp .L6b45c
	lea r9, [rip + aResponseHeader]
	jmp .L6b45c
.L6b40f:
	lea r9, [rip + aInvalidUrl]
	jmp .L6b45c
.L6b418:
	lea r9, [rip + aHttpsHandshake]
	jmp .L6b45c
.L6b421:
	mov esi, r8d
	mov edx, r8d
	lea r9, [rip + aSsl]
	lea rdi, [rip + text_a796d4]
	and esi, 4294901760
	and edx, 4294963200
	cmp esi, 2157248512
	cmove rdi, r9
	cmp edx, 2151899136
	lea r9, [rip + aDns]
	cmovne r9, rdi
.L6b45c:
	cmp dword ptr [r14 + 41012], 0
	mov r10d, dword ptr [r14 + 40992]
	mov ebx, dword ptr [r12]
	lea rdx, [rip + byte_a816a4]
	lea r11, [rip + aOurRootsTruste]
	cmove r11, rdx
	sub rsp, 8
	mov esi, eax
	lea rdi, [rip + aVi2getherAvata_1]
	mov rdx, r13
	xor eax, eax
	push rbx
	push r11
	push r10
	call log_printf
	add rsp, 32
.L6b4a1:
	mov rbx, qword ptr [rip + free_ptr]
	mov rdi, qword ptr [rbp - 48]
.L6b4ac:
	call rbx
	mov rdi, r14
	call rbx
.L6b4b3:
	xor eax, eax
.L6b4b5:
	add rsp, 8248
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
	.size download_https_file, . - download_https_file
.endif

// Opens a GET request, checks the certificate and follows redirects up to a limit.
.ifndef FROM_C_open_http_request
	.section .text.open_http_request,"ax",@progbits
	.globl open_http_request
	.type open_http_request,@function
open_http_request:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 376
	mov qword ptr [rbp - 96], r8
	mov dword ptr [rdi], 4294967295
	mov dword ptr [rcx], 0
	mov r15, rcx
	mov r12, rdx
	mov r14, rsi
	mov rbx, rdi
	mov dword ptr [rdi + 41016], 0
	call init_web_libraries
	test eax, eax
	je .L6ba99
	mov qword ptr [rbp - 128], r15
	cmp r12, r14
	je .L6b53a
	lea rdx, [rip + aS]
	mov esi, 8192
	mov rdi, r12
	mov rcx, r14
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
.L6b53a:
	lea rcx, [r12 + 1]
	lea rsi, [rbx + 32800]
	lea r14, [rbx + 40992]
	lea rax, [r12 + 8]
	lea r13, [rbx + 24608]
	lea r15, [rbx + 32]
	xor edx, edx
	mov qword ptr [rbp - 152], rbx
	mov qword ptr [rbp - 56], r12
	mov qword ptr [rbp - 144], rcx
	mov rcx, qword ptr [rip + strncasecmp_ptr]
	mov qword ptr [rbp - 120], rsi
	lea rsi, [rip + aHttps_0]
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 104], r14
	mov qword ptr [rbp - 136], r13
.L6b592:
	mov dword ptr [rbp - 108], edx
	mov edx, 6
	mov rdi, r12
	call rcx
	test eax, eax
	mov dword ptr [rbp - 60], eax
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 48], 0
	mov qword ptr [r14 + 16], 0
	sete al
	vmovups xmmword ptr [r14], xmm0
	mov dword ptr [rbp - 44], eax
	jmp .L6b5f9
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6b5d0:
	mov rax, qword ptr [rbp - 104]
	mov r12, qword ptr [rbp - 56]
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 44], 0
	vmovups xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
	mov dword ptr [rbx + 41012], 1
.L6b5f9:
	movzx r12d, byte ptr [r12]
	test r12b, r12b
	je .L6b6a0
	mov rbx, qword ptr [rbp - 144]
	xor r13d, r13d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6b620:
	movzx r14d, r12b
	lea eax, [r14 - 127]
	cmp al, -94
	jb .L6b646
	mov edx, 10
	lea rdi, [rip + http_text_a8e298]
	mov esi, r14d
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	je .L6b68d
.L6b646:
	mov eax, r14d
	mov byte ptr [r15 + r13], 37
	lea rcx, [rip + a0123456789abcd_1]
	and r14d, 15
	shr eax, 4
	movzx eax, byte ptr [rax + rcx]
	mov byte ptr [r15 + r13 + 1], al
	movzx eax, byte ptr [r14 + rcx]
	mov byte ptr [r15 + r13 + 2], al
	add r13, 3
.L6b673:
	movzx r12d, byte ptr [rbx]
	test r12b, r12b
	je .L6b6a3
	lea rax, [r13 + 4]
	inc rbx
	cmp rax, 24576
	jb .L6b620
	jmp .L6b6a3
.L6b68d:
	mov byte ptr [r15 + r13], r12b
	inc r13
	jmp .L6b673
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6b6a0:
	xor r13d, r13d
.L6b6a3:
	mov byte ptr [r15 + r13], 0
	mov rsi, r15
	mov edx, 1
	mov edi, dword ptr [rip + http_context_id]
	call qword ptr [rip + http_data_401a5c8]
	mov rbx, qword ptr [rbp - 152]
	mov r13d, eax
	test eax, eax
	js .L6baaf
	mov edi, r13d
	xor esi, esi
	mov rdx, r15
	xor ecx, ecx
	call qword ptr [rip + http_create_request]
	mov r14d, eax
	test eax, eax
	js .L6bab4
	mov edi, r14d
	xor esi, esi
	call qword ptr [rip + http_delete_request]
	mov rax, qword ptr [rip + http_option_function_b]
	test rax, rax
	je .L6b70a
	mov edi, r14d
	mov esi, 8000000
	call rax
.L6b70a:
	mov rax, qword ptr [rip + http_option_function_c]
	mov r12, qword ptr [rbp - 104]
	test rax, rax
	je .L6b724
	mov edi, r14d
	mov esi, 8000000
	call rax
.L6b724:
	mov rax, qword ptr [rip + http_option_function_d]
	test rax, rax
	je .L6b73a
	mov edi, r14d
	mov esi, 8000000
	call rax
.L6b73a:
	mov rax, qword ptr [rip + http_option_function_e]
	test rax, rax
	je .L6b750
	mov edi, r14d
	mov esi, 8000000
	call rax
.L6b750:
	mov rax, qword ptr [rip + http_option_function_a]
	test rax, rax
	je .L6b771
	mov edi, r14d
	lea rsi, [rip + aAccept_0]
	lea rdx, [rip + http_text_a9ad65]
	xor ecx, ecx
	call rax
.L6b771:
	mov edi, 4
	lea rsi, [rbp - 416]
	mov dword ptr [rbx + 4], r13d
	mov dword ptr [rbx], r14d
	mov qword ptr [rbx + 8], 0
	mov dword ptr [rbx + 16], 0
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 408]
	imul rax, qword ptr [rbp - 416], 1000000
	movabs rcx, 2361183241434822607
	shr rdx, 3
	mulx rcx, rcx, rcx
	shr rcx, 4
	add rcx, rax
	mov qword ptr [rbx + 24], rcx
	cmp dword ptr [rip + has_certificate_thread_key], 0
	je .L6b7e1
	mov edi, dword ptr [rip + key]
	mov rsi, r12
	call qword ptr [rip + pthread_setspecific_ptr]
.L6b7e1:
	mov rax, qword ptr [rip + http_option_function_i]
	test rax, rax
	je .L6b920
	mov edi, r14d
	lea rsi, [rip + record_certificate_status]
	mov rdx, r12
	call rax
	cmp byte ptr [rip + is_http_certificate_rejected], 0
	jne .L6b820
.L6b809:
	mov esi, eax
	lea rdi, [rip + aWebCertificate]
	xor eax, eax
	mov byte ptr [rip + is_http_certificate_rejected], 1
	call log_printf
.L6b820:
	mov edi, r14d
	xor esi, esi
	xor edx, edx
	call qword ptr [rip + http_send_request]
	mov dword ptr [rbp - 48], 0
	test eax, eax
	je .L6b937
	test byte ptr [rbp - 44], 1
	mov r13d, eax
	je .L6bad5
	mov rax, qword ptr [rbp - 96]
	cmp dword ptr [rax], 0
	jne .L6bad5
	cmp r13d, 2157309964
	je .L6b86a
	cmp dword ptr [r12], 32
	jne .L6bad5
.L6b86a:
	mov r12, qword ptr [rbp - 88]
	lea rsi, [rip + text_a9ab94]
	mov dword ptr [rbp - 44], r14d
	mov r14, r13
	mov rdi, r12
	call qword ptr [rip + strcspn_ptr]
	cmp rax, 255
	mov ecx, 255
	lea r13, [rbp - 416]
	mov esi, 256
	lea rdx, [rip + aS_1]
	mov r8, r12
	cmovae rax, rcx
	mov rdi, r13
	mov ecx, eax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov edi, 4
	lea rsi, [rbp - 80]
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 80], 1000
	mov rdi, r13
	mulx rcx, rcx, qword ptr [rbp - 72]
	shr rcx, 18
	lea rsi, [rax + rcx + 8000]
	call verify_server_certificate
	test eax, eax
	je .L6bace
	mov edi, dword ptr [rbx]
	mov dword ptr [rbx], 4294967295
	test edi, edi
	js .L6b5d0
	call qword ptr [rip + data_401a650]
	mov edi, dword ptr [rbx + 4]
	call qword ptr [rip + http_delete_connection]
	jmp .L6b5d0
	.byte 0x66,0x90
.L6b920:
	mov eax, 4294967295
	cmp byte ptr [rip + is_http_certificate_rejected], 0
	je .L6b809
	jmp .L6b820
.L6b937:
	mov edi, r14d
	lea rsi, [rbp - 48]
	call qword ptr [rip + http_get_status_code]
	test eax, eax
	jne .L6bcf0
	cmp dword ptr [rbx + 41008], 0
	je .L6b97b
	mov rdi, qword ptr [rbp - 88]
	lea rsi, [rip + http_text_a75783]
	call qword ptr [rip + strcspn_ptr]
	mov rdx, qword ptr [rbp - 56]
	lea esi, [rax + 8]
	lea rdi, [rip + aHttpSCertifica]
	xor eax, eax
	call log_tv_message
.L6b97b:
	mov rax, qword ptr [rbp - 96]
	cmp dword ptr [rax], 0
	mov r13, qword ptr [rbp - 136]
	jne .L6bade
	mov eax, dword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 128]
	mov dword ptr [rcx], eax
	lea ecx, [rax - 300]
	cmp eax, 304
	je .L6bcf8
	cmp ecx, 99
	ja .L6bcf8
	mov edi, r14d
	lea rsi, [rbp - 416]
	lea rdx, [rbp - 80]
	mov qword ptr [rbp - 416], 0
	mov qword ptr [rbp - 80], 0
	call qword ptr [rip + http_response_functions]
	mov rdi, qword ptr [rbp - 416]
	test eax, eax
	sete al
	test rdi, rdi
	setne cl
	and cl, al
	cmp cl, 1
	jne .L6b9f8
	mov rsi, qword ptr [rbp - 80]
	jmp .L6ba02
.L6b9f8:
	xor esi, esi
	mov qword ptr [rbp - 80], 0
.L6ba02:
	mov r14, qword ptr [rbp - 120]
	mov r12, qword ptr [rbp - 56]
	mov r8d, 8192
	lea rdx, [rip + aLocation]
	mov rcx, r14
	call find_header_value
	mov edi, dword ptr [rbx]
	mov dword ptr [rbx], 4294967295
	test edi, edi
	js .L6ba3a
	call qword ptr [rip + data_401a650]
	mov edi, dword ptr [rbx + 4]
	call qword ptr [rip + http_delete_connection]
.L6ba3a:
	cmp byte ptr [r14], 0
	mov rsi, r14
	mov r14d, dword ptr [rbp - 108]
	je .L6bd1f
	mov rdi, r12
	mov rdx, r13
	call resolve_redirect_location
	test eax, eax
	jne .L6bd1f
	mov edx, 8192
	mov rdi, r12
	mov rsi, r13
	call qword ptr [rip + memcpy_ptr]
	mov edx, r14d
	mov r14, qword ptr [rbp - 104]
	mov rcx, qword ptr [rip + strncasecmp_ptr]
	mov eax, 2
	lea rsi, [rip + aHttps_0]
	inc edx
	cmp edx, 7
	jne .L6b592
	jmp .L6bd24
.L6ba99:
	mov eax, dword ptr [rip + http_version_setting]
	mov dword ptr [rbx + 41016], eax
	mov eax, 1
	jmp .L6bd24
.L6baaf:
	mov r14d, r13d
	jmp .L6babd
.L6bab4:
	mov edi, r13d
	call qword ptr [rip + http_delete_connection]
.L6babd:
	mov dword ptr [rbx + 41016], r14d
	mov eax, 4
	jmp .L6bd24
.L6bace:
	mov r13, r14
	mov r14d, dword ptr [rbp - 44]
.L6bad5:
	mov rax, qword ptr [rbp - 96]
	cmp dword ptr [rax], 0
	je .L6bb0c
.L6bade:
	mov edi, dword ptr [rbx]
	mov eax, 4294967196
	mov dword ptr [rbx], 4294967295
	test edi, edi
	js .L6bd24
	call qword ptr [rip + data_401a650]
	mov edi, dword ptr [rbx + 4]
	call qword ptr [rip + http_delete_connection]
	mov eax, 4294967196
	jmp .L6bd24
.L6bb0c:
	cmp dword ptr [rbp - 60], 0
	mov rax, qword ptr [rip + http_certificate_hook]
	mov r15d, 1
	mov dword ptr [rbp - 416], 0
	mov dword ptr [rbp - 80], 0
	sete cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L6bb51
	lea rsi, [rbp - 416]
	lea rdx, [rbp - 80]
	mov edi, r14d
	call rax
	mov r15d, eax
.L6bb51:
	mov edi, dword ptr [rbx]
	mov dword ptr [rbx], 4294967295
	test edi, edi
	js .L6bb6c
	call qword ptr [rip + data_401a650]
	mov edi, dword ptr [rbx + 4]
	call qword ptr [rip + http_delete_connection]
.L6bb6c:
	mov rdi, qword ptr [rbp - 88]
	lea rsi, [rip + http_text_a75783]
	mov dword ptr [rbx + 41016], r13d
	call qword ptr [rip + strcspn_ptr]
	add eax, 8
	cmp r13d, 2151886943
	jg .L6bbbc
	lea ecx, [r13 + 2143088541]
	cmp ecx, 29
	ja .L6bc3d
	lea rdx, [rip + jpt_6BBAE]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	lea r8, [rip + aNetwork]
	jmp .L6bc78
.L6bbbc:
	cmp r13d, 2151895136
	jg .L6bbe3
	cmp r13d, 2151886944
	je .L6bc2b
	cmp r13d, 2151895136
	jne .L6bc3d
	lea r8, [rip + aHttpsCertifica]
	jmp .L6bc78
.L6bbe3:
	cmp r13d, 2151895137
	je .L6bc34
	cmp r13d, 2157309964
	jne .L6bc3d
	lea r8, [rip + aSslUnknownCa]
	jmp .L6bc78
	lea r8, [rip + aTimeout]
	jmp .L6bc78
	lea r8, [rip + aAborted]
	jmp .L6bc78
	lea r8, [rip + aBadResponse]
	jmp .L6bc78
	lea r8, [rip + aSsl]
	jmp .L6bc78
	lea r8, [rip + aResponseHeader]
	jmp .L6bc78
.L6bc2b:
	lea r8, [rip + aInvalidUrl]
	jmp .L6bc78
.L6bc34:
	lea r8, [rip + aHttpsHandshake]
	jmp .L6bc78
.L6bc3d:
	mov edx, r13d
	mov ecx, r13d
	lea rdi, [rip + aSsl]
	lea rsi, [rip + text_a796d4]
	lea r8, [rip + aDns]
	and edx, 4294901760
	and ecx, 4294963200
	cmp edx, 2157248512
	cmove rsi, rdi
	cmp ecx, 2151899136
	cmovne r8, rsi
.L6bc78:
	mov r11d, dword ptr [rbx + 40992]
	mov ebx, dword ptr [rbx + 41004]
	mov r9d, dword ptr [rbp - 416]
	mov r10d, dword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 56]
	mov esi, eax
	xor eax, eax
	lea rdi, [rip + aHttpS0xXSSslEr]
	mov ecx, r13d
	push rbx
	push r11
	push r15
	push r10
	call log_tv_message
	add rsp, 32
	cmp dword ptr [rbp - 60], 0
	mov eax, 1
	jne .L6bd24
	mov eax, 3
	lea ecx, [r13 + 2143072160]
	cmp ecx, 2
	jb .L6bd24
	cmp r13d, 2157309964
	je .L6bd24
	and r13d, 4294901760
	xor eax, eax
	cmp r13d, 2157248512
	sete al
	lea eax, [rax + rax + 1]
	jmp .L6bd24
.L6bcf0:
	mov r13d, eax
	jmp .L6bad5
.L6bcf8:
	xor eax, eax
	cmp ecx, -101
	ja .L6bd24
	mov edi, dword ptr [rbx]
	mov eax, 2
	mov dword ptr [rbx], 4294967295
	test edi, edi
	js .L6bd24
	call qword ptr [rip + data_401a650]
	mov edi, dword ptr [rbx + 4]
	call qword ptr [rip + http_delete_connection]
.L6bd1f:
	mov eax, 2
.L6bd24:
	add rsp, 376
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
	.size open_http_request, . - open_http_request
.endif

// Builds an absolute address from a redirect or relative link.
.ifndef FROM_C_resolve_redirect_location
	.section .text.resolve_redirect_location,"ax",@progbits
	.globl resolve_redirect_location
	.type resolve_redirect_location,@function
resolve_redirect_location:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rdx
	mov r14, rsi
	mov r13, rdi
	jmp .L6bd63
	.byte 0x0f,0x1f,0x40,0x00
.L6bd60:
	inc r14
.L6bd63:
	movzx r12d, byte ptr [r14]
	cmp r12d, 32
	je .L6bd60
	cmp r12d, 9
	je .L6bd60
	mov rdi, r14
	call qword ptr [rip + strlen_ptr]
	test rax, rax
	je .L6bd9d
	mov r15, rax
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6bd90:
	cmp byte ptr [r14 + r15 - 1], 32
	ja .L6bda0
	dec r15
	jne .L6bd90
.L6bd9d:
	xor r15d, r15d
.L6bda0:
	lea rsi, [rip + aHttp]
	mov edx, 7
	mov rdi, r14
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .L6be2c
	lea rsi, [rip + aHttps]
	mov edx, 8
	mov rdi, r14
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .L6be2c
	lea rsi, [rip + text_a987b6]
	mov rdi, r13
	call qword ptr [rip + strstr_ptr]
	mov rcx, rax
	mov eax, 4294967295
	mov qword ptr [rbp - 48], rcx
	test rcx, rcx
	je .L6be50
	lea rsi, [rip + aHttp]
	mov edx, 7
	mov rdi, r13
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .L6be5f
	lea rsi, [rip + aHttps]
	mov edx, 8
	mov rdi, r13
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .L6be5f
	mov eax, 4294967295
	jmp .L6be50
.L6be2c:
	mov eax, 4294967295
	cmp r15, 8191
	ja .L6be50
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbx + r15], 0
.L6be4e:
	xor eax, eax
.L6be50:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L6be5f:
	mov qword ptr [rbp - 72], rbx
	mov rbx, qword ptr [rbp - 48]
	mov qword ptr [rbp - 56], r13
	mov r13, qword ptr [rip + strcspn_ptr]
	lea rsi, [rip + text_aa71e0]
	lea rdi, [rbx + 3]
	call r13
	lea rbx, [rbx + rax + 3]
	lea rsi, [rip + text_aa71e4]
	mov qword ptr [rbp - 64], rax
	mov rdi, rbx
	call r13
	cmp r12d, 47
	je .L6bec0
	mov rcx, rax
	lea rdx, [rbx + rax]
	mov eax, 4294967295
	cmp r12d, 63
	jne .L6bee2
	mov rsi, qword ptr [rbp - 56]
	xor r12d, r12d
	sub rdx, rsi
	mov r13, rdx
	.byte 0xe9,0x7e,0x00,0x00,0x00
.L6bec0:
	cmp byte ptr [r14 + 1], 47
	mov eax, 4294967295
	jne .L6bf31
	mov rsi, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 48]
	xor r12d, r12d
	sub rcx, rsi
	inc rcx
	mov r13, rcx
	jmp .L6bf3e
.L6bee2:
	mov rsi, -3
	sub rsi, rcx
	.byte 0x0f,0x1f,0x40,0x00
.L6bef0:
	mov rcx, rsi
	cmp rdx, rbx
	jbe .L6bf06
	cmp byte ptr [rdx - 1], 47
	lea rdx, [rdx - 1]
	lea rsi, [rcx + 1]
	jne .L6bef0
.L6bf06:
	mov r13, qword ptr [rbp - 64]
	add r13, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	or r12d, 16
	sub r13, rsi
	sub r13, rcx
	cmp r12d, 63
	je .L6bf2c
	cmp rcx, -3
	je .L6c0e1
.L6bf2c:
	xor r12d, r12d
	jmp .L6bf3e
.L6bf31:
	mov rsi, qword ptr [rbp - 56]
	xor r12d, r12d
	sub rbx, rsi
	mov r13, rbx
.L6bf3e:
	mov rbx, qword ptr [rbp - 72]
	movzx ecx, r12b
	add rcx, r15
	add rcx, r13
	cmp rcx, 8191
	ja .L6be50
	mov rdi, rbx
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	test r12b, r12b
	je .L6bf72
	mov byte ptr [rbx + r13], 47
	inc r13
.L6bf72:
	add r13, rbx
	mov rsi, r14
	mov rdx, r15
	mov rdi, r13
	call qword ptr [rip + memcpy_ptr]
	lea rsi, [rip + text_a987b6]
	mov rdi, rbx
	mov byte ptr [r15 + r13], 0
	call qword ptr [rip + strstr_ptr]
	lea rdi, [rax + 3]
	lea rsi, [rip + text_aa71e0]
	mov rbx, rax
	call qword ptr [rip + strcspn_ptr]
	mov rcx, rax
	xor eax, eax
	cmp byte ptr [rbx + rcx + 3], 47
	jne .L6be50
	lea rbx, [rbx + rcx + 3]
	lea rsi, [rip + text_aa71e4]
	mov rdi, rbx
	call qword ptr [rip + strcspn_ptr]
	lea r14, [rbx + rax]
	mov r12, rax
	mov rdi, r14
	call qword ptr [rip + strlen_ptr]
	test r12, r12
	je .L6c0c1
	mov r13, rbx
	mov r12, rbx
	mov qword ptr [rbp - 48], rax
	jmp .L6c018
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6c000:
	mov rdi, r12
	mov rdx, r15
	call qword ptr [rip + memmove_ptr]
	add r12, r15
.L6c00f:
	cmp r13, r14
	jae .L6c0b8
.L6c018:
	lea rax, [r13 + 1]
	mov rsi, r13
	mov r13, rax
	cmp rax, r14
	jae .L6c03f
	mov r13, rax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L6c030:
	cmp byte ptr [r13], 47
	je .L6c03f
	inc r13
	cmp r13, r14
	jb .L6c030
.L6c03f:
	mov r15, r13
	sub r15, rsi
	cmp r15, 3
	je .L6c070
	cmp r15, 2
	jne .L6c000
	cmp byte ptr [rax], 46
	jne .L6c000
	cmp r13, r14
	jne .L6c00f
	mov byte ptr [r12], 47
	inc r12
	jmp .L6c00f
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6c070:
	cmp byte ptr [rax], 46
	jne .L6c000
	cmp byte ptr [rsi + 2], 46
	jne .L6c000
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L6c080:
	cmp r12, rbx
	jbe .L6c0a2
	cmp byte ptr [r12 - 1], 47
	lea rax, [r12 - 1]
	mov r12, rax
	jne .L6c080
	cmp r13, r14
	je .L6c0aa
.L6c09a:
	mov r12, rax
	jmp .L6c00f
.L6c0a2:
	mov rax, r12
	cmp r13, r14
	jne .L6c09a
.L6c0aa:
	mov byte ptr [rax], 47
	inc rax
	mov r12, rax
	jmp .L6c00f
.L6c0b8:
	mov rax, qword ptr [rbp - 48]
	cmp r12, rbx
	jne .L6c0ca
.L6c0c1:
	mov byte ptr [rbx], 47
	inc rbx
	mov r12, rbx
.L6c0ca:
	inc rax
	mov rdi, r12
	mov rsi, r14
	mov rdx, rax
	call qword ptr [rip + memmove_ptr]
	jmp .L6be4e
.L6c0e1:
	mov r13, rbx
	sub r13, rsi
	cmp byte ptr [rbx], 47
	setne r12b
	jmp .L6bf3e
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size resolve_redirect_location, . - resolve_redirect_location
.endif

// Resolves a host name with the console's network resolver.
.ifndef FROM_C_resolve_host_address
	.section .text.resolve_host_address,"ax",@progbits
	.globl resolve_host_address
	.type resolve_host_address,@function
resolve_host_address:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, rsi
	mov r13, rdi
	lea rdi, [rip + byte_a816a4]
	mov esi, 16384
	xor edx, edx
	call qword ptr [rip + sceNetPoolCreate_ptr]
	mov ebx, eax
	test eax, eax
	js .L73b6b
	lea rdi, [rip + byte_a816a4]
	xor r14d, r14d
	mov esi, ebx
	xor edx, edx
	call qword ptr [rip + sceNetResolverCreate_ptr]
	mov r15d, eax
	test eax, eax
	js .L73b71
	mov edi, r15d
	mov rsi, r13
	mov rdx, r12
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call qword ptr [rip + sceNetResolverStartNtoa_ptr]
	test eax, eax
	js .L73b71
	test r15d, r15d
	jns .L73b7f
	jmp .L73b9a
.L73b6b:
	mov r15d, 4294967295
.L73b71:
	call qword ptr [rip + sceNetErrnoLoc_ptr]
	mov r14d, dword ptr [rax]
	test r15d, r15d
	js .L73b9a
.L73b7f:
	mov edi, r15d
	call qword ptr [rip + sceNetResolverDestroy_ptr]
	test eax, eax
	jns .L73b9a
	test r14d, r14d
	jne .L73b9a
	call qword ptr [rip + sceNetErrnoLoc_ptr]
	mov r14d, dword ptr [rax]
.L73b9a:
	test ebx, ebx
	js .L73bb8
	mov edi, ebx
	call qword ptr [rip + sceNetPoolDestroy_ptr]
	test eax, eax
	je .L73bb8
	test r14d, r14d
	jne .L73bb8
	call qword ptr [rip + sceNetErrnoLoc_ptr]
	mov r14d, dword ptr [rax]
.L73bb8:
	mov eax, r14d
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
	.size resolve_host_address, . - resolve_host_address
.endif

// Loads the network, SSL and HTTP modules and resolves their functions.
.ifndef FROM_C_init_web_libraries_b1990
	.section .text.init_web_libraries_b1990,"ax",@progbits
	.globl init_web_libraries_b1990
	.type init_web_libraries_b1990,@function
init_web_libraries_b1990:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	lea rdi, [rip + header_picture_lock_v1003]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	cmp dword ptr [rip + is_web_library_ready_v1003], 0
	jns .Lb23c3
	mov rbx, qword ptr [rip + pthread_mutex_lock_ptr]
	lea r12, [rip + game_memory_lock_v1003]
	mov rdi, r12
	call rbx
	lea r14, [rip + dlopen]
	lea rdi, [rip + aLibscenetSprx_0]
	mov esi, 1
	call r14
	mov r15, qword ptr [rip + pthread_mutex_unlock_ptr]
	mov rdi, r12
	mov r13, rax
	call r15
	mov rdi, r12
	call rbx
	lea rdi, [rip + aLibscesslSprx]
	mov esi, 1
	call r14
	mov rdi, r12
	mov r14, rax
	call r15
	mov rdi, r12
	call rbx
	lea rdi, [rip + aLibscehttpSprx]
	mov esi, 1
	.byte 0x67,0xe8,0x55,0x1f,0xfc,0xff
	mov rdi, r12
	mov rbx, rax
	call r15
	lea rcx, [rip + aMissing]
	test r13, r13
	lea rax, [rip + aOk]
	mov qword ptr [rbp - 64], r13
	lea rdi, [rip + aWebLibscenetSL]
	mov qword ptr [rbp - 72], r14
	mov rsi, rcx
	setne r13b
	mov rdx, rcx
	cmovne rsi, rax
	test r14, r14
	setne r15b
	cmovne rdx, rax
	test rbx, rbx
	setne r12b
	cmovne rcx, rax
	xor eax, eax
	call log_printf_7eef0
	and r15b, r13b
	test r12b, r15b
	je .Lb1e82
	mov r14, qword ptr [rbp - 64]
	lea r12, [rip + dlsym]
	lea rsi, [rip + aScenetinit]
	mov rdi, r14
	call r12
	lea rsi, [rip + aScenetpoolcrea_0]
	mov rdi, r14
	mov qword ptr [rip + http_setup_functions_v1003], rax
	call r12
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rip + aScesslinit]
	mov qword ptr [rip + http_data_4df0ac8], rax
	call r12
	lea rsi, [rip + aScehttpinit]
	mov rdi, rbx
	mov qword ptr [rip + http_data_4df0ad0], rax
	call r12
	lea rsi, [rip + aScehttpcreatet]
	mov rdi, rbx
	mov qword ptr [rip + http_data_4df0ad8], rax
	call r12
	lea rsi, [rip + aScehttpcreatec]
	mov rdi, rbx
	mov qword ptr [rip + http_request_functions_v1003], rax
	call r12
	lea rsi, [rip + aScehttpcreater]
	mov rdi, rbx
	mov qword ptr [rip + http_data_4df0ae8], rax
	call r12
	lea rsi, [rip + aScehttpaddrequ]
	mov rdi, rbx
	mov qword ptr [rip + http_create_request_v1003], rax
	call r12
	lea rsi, [rip + aScehttpsetauto]
	mov rdi, rbx
	mov qword ptr [rip + http_option_function_a_v1003], rax
	call r12
	lea rsi, [rip + aScehttpsetreso]
	mov rdi, rbx
	mov qword ptr [rip + http_delete_request_v1003], rax
	call r12
	lea rsi, [rip + aScehttpsetconn]
	mov rdi, rbx
	mov qword ptr [rip + http_option_function_b_v1003], rax
	call r12
	lea rsi, [rip + aScehttpsetsend]
	mov rdi, rbx
	mov qword ptr [rip + http_option_function_c_v1003], rax
	call r12
	lea rsi, [rip + aScehttpsetrecv]
	mov rdi, rbx
	mov qword ptr [rip + http_option_function_d_v1003], rax
	call r12
	lea rsi, [rip + aScehttpsetinfl]
	mov rdi, rbx
	mov qword ptr [rip + http_option_function_e_v1003], rax
	call r12
	lea rsi, [rip + aScehttpsetacce]
	mov rdi, rbx
	mov qword ptr [rip + http_option_function_f_v1003], rax
	call r12
	lea rsi, [rip + aScehttpsetcook]
	mov rdi, rbx
	mov qword ptr [rip + http_option_function_g_v1003], rax
	call r12
	lea rsi, [rip + aScehttpssetssl]
	mov rdi, rbx
	mov qword ptr [rip + http_option_function_h_v1003], rax
	call r12
	lea rsi, [rip + aScehttpsendreq]
	mov rdi, rbx
	mov qword ptr [rip + http_option_function_i_v1003], rax
	call r12
	lea rsi, [rip + aScehttpgetstat]
	mov rdi, rbx
	mov qword ptr [rip + http_send_request_v1003], rax
	call r12
	lea rsi, [rip + aScehttpgetallr]
	mov rdi, rbx
	mov qword ptr [rip + http_get_status_code_v1003], rax
	call r12
	lea rsi, [rip + aScehttpreaddat]
	mov rdi, rbx
	mov qword ptr [rip + http_response_functions_v1003], rax
	call r12
	lea rsi, [rip + aScehttpabortre]
	mov rdi, rbx
	mov qword ptr [rip + data_4df0b60], rax
	call r12
	lea rsi, [rip + aScehttpdeleter]
	mov rdi, rbx
	mov qword ptr [rip + data_4df0b68], rax
	call r12
	lea rsi, [rip + aScehttpdeletec]
	mov rdi, rbx
	mov qword ptr [rip + data_4df0b70], rax
	call r12
	lea rsi, [rip + aScehttpterm]
	mov rdi, rbx
	mov qword ptr [rip + http_delete_connection_v1003], rax
	call r12
	lea rsi, [rip + aScehttpsgetssl]
	mov rdi, rbx
	mov qword ptr [rip + http_delete_template_v1003], rax
	call r12
	mov qword ptr [rip + http_certificate_hook_v1003], rax
	vmovq xmm1, qword ptr [rip + http_send_request_v1003]
	vmovq xmm2, qword ptr [rip + http_create_request_v1003]
	vmovdqa xmm0, xmmword ptr [rip + http_request_functions_v1003]
	vmovq xmm4, qword ptr [rip + http_get_status_code_v1003]
	cmp qword ptr [rip + http_delete_connection_v1003], 0
	setne al
	vpunpcklqdq xmm1, xmm2, xmm1
	vinserti128 ymm0, ymm0, xmm1, 1
	vpxor xmm1, xmm1, xmm1
	vpcmpeqq ymm2, ymm1, ymmword ptr [rip + http_setup_functions_v1003]
	vpcmpeqq ymm0, ymm0, ymm1
	vpackssdw ymm0, ymm2, ymm0
	vpcmpeqd ymm2, ymm2, ymm2
	vpxor ymm0, ymm0, ymm2
	vextracti128 xmm3, ymm0, 1
	vpackssdw xmm0, xmm0, xmm3
	vmovq xmm3, qword ptr [rip + data_4df0b60]
	vpunpcklqdq xmm3, xmm4, xmm3
	.byte 0xc4,0xe3,0xfd,0x00,0x25,0x46,0xee,0xd3,0x04,0xec
	vinserti128 ymm3, ymm3, xmm4, 1
	vpcmpeqq ymm1, ymm3, ymm1
	vpxor ymm1, ymm1, ymm2
	vextracti128 xmm2, ymm1, 1
	vpackssdw xmm1, xmm1, xmm2
	vpshufb xmm1, xmm1, xmmword ptr [rip + block_ab88b0]
	vpshufd xmm2, xmm0, 232
	vpshufd xmm0, xmm0, 237
	vpand xmm1, xmm2, xmm1
	vpunpcklqdq xmm0, xmm1, xmm0
	vpsllw xmm0, xmm0, 15
	vpacksswb xmm0, xmm0, xmm0
	vpmovmskb ecx, xmm0
	cmp cl, -1
	sete cl
	and cl, al
	cmp cl, 1
	jne .Lb1e93
	cmp qword ptr [rip + http_delete_request_v1003], 0
	je .Lb1e93
	vzeroupper
	call qword ptr [rip + http_setup_functions_v1003]
	lea rdi, [rip + aLeonidaWeb]
	mov esi, 65536
	xor edx, edx
	mov r13d, eax
	call qword ptr [rip + http_data_4df0ac8]
	mov r14d, eax
	mov r15d, 4294967295
	mov eax, 4294967295
	test r14d, r14d
	js .Lb1eb3
	mov edi, 4194304
	call qword ptr [rip + http_data_4df0ad0]
	test eax, eax
	jns .Lb1dcb
	mov edi, 1048576
	call qword ptr [rip + http_data_4df0ad0]
	test eax, eax
	js .Lb1eb3
.Lb1dcb:
	mov edx, 4194304
	mov edi, r14d
	mov esi, eax
	mov dword ptr [rbp - 48], eax
	call qword ptr [rip + http_data_4df0ad8]
	mov r8d, eax
	mov dword ptr [rip + net_memory_pool_id_v1003], eax
	test eax, eax
	jns .Lb1e0d
	mov esi, dword ptr [rbp - 48]
	mov edx, 1048576
	mov edi, r14d
	call qword ptr [rip + http_data_4df0ad8]
	mov r8d, eax
	mov dword ptr [rip + net_memory_pool_id_v1003], eax
	test eax, eax
	js .Lb22ce
.Lb1e0d:
	lea rsi, [rip + aScehttpsgetcal]
	mov rdi, rbx
	mov dword ptr [rbp - 64], r8d
	mov dword ptr [rbp - 52], r14d
	call r12
	lea rsi, [rip + aScehttpsfreeca]
	mov rdi, rbx
	mov r14, rax
	call r12
	lea rsi, [rip + aScehttpsloadce]
	mov rdi, rbx
	mov r15, rax
	call r12
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbp - 72], rax
	mov qword ptr [rbp - 96], 0
	mov qword ptr [rbp - 88], rbx
	vmovdqu ymmword ptr [rbp - 160], ymm0
	vmovdqu ymmword ptr [rbp - 128], ymm0
	test r14, r14
	je .Lb1ec8
	mov edi, dword ptr [rbp - 64]
	lea rsi, [rbp - 160]
	vzeroupper
	call r14
	mov esi, eax
	mov eax, dword ptr [rbp - 152]
	jmp .Lb1ecf
.Lb1e82:
	mov dword ptr [rip + http_version_setting_v1003], 1
	xor ebx, ebx
	jmp .Lb23bd
.Lb1e93:
	lea rdi, [rip + aWebANeededLibs]
	vzeroupper
	call log_line_7ede0
	mov dword ptr [rip + http_version_setting_v1003], 2
	xor ebx, ebx
	jmp .Lb23bd
.Lb1eb3:
	mov dword ptr [rip + net_memory_pool_id_v1003], 4294967295
	mov r8d, 4294967295
	jmp .Lb22d1
.Lb1ec8:
	mov esi, 4294967295
	xor eax, eax
.Lb1ecf:
	test esi, esi
	mov ecx, esi
	lea rdi, [rip + aWebTheSystemCa]
	mov dword ptr [rbp - 44], r13d
	sete bl
	neg ecx
	sbb edx, edx
	or edx, eax
	xor eax, eax
	vzeroupper
	call log_printf_7eef0
	test r15, r15
	setne al
	and al, bl
	cmp al, 1
	jne .Lb1f0a
	mov edi, dword ptr [rbp - 64]
	lea rsi, [rbp - 160]
	call r15
.Lb1f0a:
	lea rax, [rip + aWebHTrustRoots_0]
	mov rbx, qword ptr [rip + strstr_ptr]
	lea r13, [rip + certificate_context_v1003]
	lea r12, [rip + http_data_4e4bb40]
	xor r15d, r15d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lb1f30:
	mov rdi, rax
	lea rsi, [rip + aBeginCertifica]
	call rbx
	test rax, rax
	je .Lb1f95
	mov rdi, rax
	lea rsi, [rip + aEndCertificate]
	mov r14, rax
	call rbx
	test rax, rax
	je .Lb1f95
	mov rcx, rax
	lea rdx, [rax + 25]
	add rax, 26
	cmp byte ptr [rcx + 25], 10
	mov qword ptr [r12], r14
	mov qword ptr [r13], r12
	cmovne rax, rdx
	inc r15
	add r13, 8
	mov rcx, rax
	sub rcx, r14
	mov qword ptr [r12 + 8], rcx
	add r12, 16
	cmp r15, 256
	jne .Lb1f30
	mov r15d, 256
.Lb1f95:
	cmp qword ptr [rbp - 72], 0
	mov edi, dword ptr [rbp - 64]
	setne al
	cmp r15d, 4
	setge cl
	and cl, al
	cmp cl, 1
	jne .Lb2009
	mov ebx, 32
	mov r13d, r15d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb1fc0:
	mov esi, r13d
	lea rdx, [rip + certificate_context_v1003]
	xor ecx, ecx
	xor r8d, r8d
	call qword ptr [rbp - 72]
	mov r12d, eax
	test eax, eax
	jns .Lb2014
	lea rdi, [rip + aWebScehttpsloa]
	mov esi, r13d
	mov edx, r12d
	xor eax, eax
	xor r14d, r14d
	call log_printf_7eef0
	mov eax, r13d
	mov edi, dword ptr [rbp - 64]
	shr eax
	cmp r13d, 33
	cmovae eax, ebx
	mov r13d, eax
	cmp eax, 3
	ja .Lb1fc0
	jmp .Lb2017
.Lb2009:
	xor r14d, r14d
	mov r12d, 4294967295
	jmp .Lb2017
.Lb2014:
	mov r14d, r13d
.Lb2017:
	cmp qword ptr [rbp - 72], 0
	lea rax, [rip + byte_a816a4]
	lea r8, [rip + aMissing_0]
	cmovne r8, rax
	cmp r15d, 13
	jb .Lb20c8
	mov rsi, qword ptr [rip + http_long_4e4bc00]
	lea rcx, [rip + aWebHTrustRoots_0]
	mov rbx, qword ptr [rbp - 88]
	mov r13d, dword ptr [rbp - 44]
	cmp rcx, rsi
	sbb rsi, 0
	xor edi, edi
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb2060:
	mov rax, rsi
	mov edx, edi
	cmp rsi, rcx
	jbe .Lb2077
	cmp byte ptr [rax - 1], 10
	lea rsi, [rax - 1]
	lea edi, [rdx - 1]
	jne .Lb2060
.Lb2077:
	cmp byte ptr [rax], 35
	jne .Lb20d9
	xor ecx, ecx
	cmp byte ptr [rax + 1], 32
	mov r13, rbx
	lea rdi, [rbp - 256]
	mov esi, 96
	mov rbx, r8
	sete cl
	lea rax, [rax + rcx + 1]
	inc rcx
	add ecx, edx
	mov r8, rax
	lea rdx, [rip + aS_1]
	xor eax, eax
	neg ecx
	call qword ptr [rip + snprintf_ptr]
	mov r8, rbx
	mov rbx, r13
	mov r13d, dword ptr [rbp - 44]
	lea r9, [rbp - 256]
	jmp .Lb20e9
.Lb20c8:
	mov rbx, qword ptr [rbp - 88]
	mov r13d, dword ptr [rbp - 44]
	lea r9, [rip + text_aa52dc]
	jmp .Lb20e9
.Lb20d9:
	lea r9, [rbp - 256]
	mov word ptr [rbp - 256], 63
.Lb20e9:
	lea rdi, [rip + aWebTrustRootsD]
	mov esi, r14d
	mov edx, r15d
	mov ecx, r12d
	xor eax, eax
	call log_printf_7eef0
	cmp qword ptr [rbp - 72], 0
	mov edi, 4294967295
	je .Lb2274
	cmp qword ptr [rip + http_delete_template_v1003], 0
	mov r14d, dword ptr [rbp - 52]
	je .Lb2286
	mov esi, dword ptr [rbp - 48]
	mov edx, 262144
	mov edi, r14d
	call qword ptr [rip + http_data_4df0ad8]
	test eax, eax
	mov edi, eax
	mov dword ptr [rbp - 76], 0
	setns al
	test r15d, r15d
	setne cl
	and cl, al
	cmp cl, 1
	jne .Lb223f
	lea r14, [rip + aWebHTrustRoots_0]
	mov eax, r15d
	xor r13d, r13d
	mov dword ptr [rbp - 76], 0
	mov qword ptr [rbp - 64], rax
	jmp .Lb2198
.Lb216c:
	mov word ptr [rbp - 256], 63
.Lb2175:
	lea rdi, [rip + aWebRootDSRefus]
	mov esi, r13d
	mov ecx, r12d
	xor eax, eax
	call log_printf_7eef0
.Lb2189:
	inc r13
	mov edi, ebx
	cmp r13, qword ptr [rbp - 64]
	je .Lb223f
.Lb2198:
	lea rax, [rip + certificate_context_v1003]
	mov esi, 1
	xor ecx, ecx
	xor r8d, r8d
	mov ebx, edi
	lea rdx, [rax + 8*r13]
	call qword ptr [rbp - 72]
	test eax, eax
	jns .Lb2189
	mov rdx, r13
	lea rcx, [rip + http_data_4e4bb40]
	inc dword ptr [rbp - 76]
	mov r12d, eax
	shl rdx, 4
	mov rcx, qword ptr [rdx + rcx]
	cmp r14, rcx
	sbb rcx, 0
	xor esi, esi
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb21e0:
	mov rdi, rcx
	mov eax, esi
	cmp rcx, r14
	jbe .Lb21f7
	cmp byte ptr [rdi - 1], 10
	lea rcx, [rdi - 1]
	lea esi, [rax - 1]
	jne .Lb21e0
.Lb21f7:
	cmp byte ptr [rdi], 35
	lea rdx, [rbp - 256]
	jne .Lb216c
	xor ecx, ecx
	cmp byte ptr [rdi + 1], 32
	mov esi, 96
	sete cl
	lea r8, [rdi + rcx + 1]
	inc rcx
	mov rdi, rdx
	lea rdx, [rip + aS_1]
	add ecx, eax
	xor eax, eax
	neg ecx
	call qword ptr [rip + snprintf_ptr]
	lea rdx, [rbp - 256]
	jmp .Lb2175
.Lb223f:
	test edi, edi
	js .Lb227a
	mov r14d, edi
	call qword ptr [rip + http_delete_template_v1003]
	mov esi, dword ptr [rbp - 76]
	mov r8d, eax
	lea rdi, [rip + aWebRootsTested]
	mov edx, r15d
	mov ecx, r14d
	xor eax, eax
	call log_printf_7eef0
	mov r14d, dword ptr [rbp - 52]
	mov r13d, dword ptr [rbp - 44]
	mov rbx, qword ptr [rbp - 88]
	jmp .Lb2296
.Lb2274:
	mov r14d, dword ptr [rbp - 52]
	jmp .Lb2286
.Lb227a:
	mov r14d, dword ptr [rbp - 52]
	mov r13d, dword ptr [rbp - 44]
	mov rbx, qword ptr [rbp - 88]
.Lb2286:
	mov esi, edi
	lea rdi, [rip + aWebRootsNotTes]
	xor eax, eax
	call log_printf_7eef0
.Lb2296:
	mov r8d, dword ptr [rip + net_memory_pool_id_v1003]
	test r8d, r8d
	js .Lb22c8
	lea rsi, [rip + aMozilla50Linux]
	mov edi, r8d
	mov edx, 2
	mov ecx, 1
	call qword ptr [rip + http_request_functions_v1003]
	mov r8d, dword ptr [rip + net_memory_pool_id_v1003]
	mov r15d, eax
	jmp .Lb22ce
.Lb22c8:
	mov r15d, 4294967295
.Lb22ce:
	mov eax, dword ptr [rbp - 48]
.Lb22d1:
	lea rdi, [rip + aWebScenetinit0]
	mov esi, r13d
	mov edx, r14d
	mov r12d, eax
	mov ecx, eax
	mov r9d, r15d
	xor eax, eax
	mov dword ptr [rip + http_context_id_v1003], r15d
	call log_printf_7eef0
	mov edi, dword ptr [rip + http_context_id_v1003]
	test edi, edi
	js .Lb2337
	mov rax, qword ptr [rip + http_option_function_h_v1003]
	test rax, rax
	je .Lb2311
	mov esi, 1
	call rax
.Lb2311:
	lea rsi, [rip + aScehttpsetresp]
	mov rdi, rbx
	.byte 0x67,0xe8,0x7f,0x16,0xfc,0xff
	test rax, rax
	je .Lb235d
	mov edi, dword ptr [rip + http_context_id_v1003]
	mov esi, 65536
	call rax
	mov esi, eax
	jmp .Lb2362
.Lb2337:
	test r14d, r14d
	js .Lb2352
	mov r14d, r12d
	test r12d, r12d
	js .Lb2352
	mov eax, dword ptr [rip + net_memory_pool_id_v1003]
	test eax, eax
	cmovs edi, eax
	mov r14d, edi
.Lb2352:
	mov dword ptr [rip + http_version_setting_v1003], r14d
	xor ebx, ebx
	jmp .Lb23bd
.Lb235d:
	mov esi, 4294967295
.Lb2362:
	lea rdi, [rip + aWebResponseHea]
	xor eax, eax
	call log_printf_7eef0
	lea rdi, [rip + certificate_thread_key_v1003]
	xor esi, esi
	call qword ptr [rip + pthread_key_create_ptr]
	xor ecx, ecx
	test eax, eax
	lea rdi, [rip + certificate_lock_v1003]
	sete cl
	xor esi, esi
	mov dword ptr [rip + has_certificate_thread_key_v1003], ecx
	call qword ptr [rip + pthread_mutex_init_ptr]
	mov rax, qword ptr [rip + http_option_function_i_v1003]
	mov ebx, 1
	test rax, rax
	je .Lb23bd
	mov edi, dword ptr [rip + http_context_id_v1003]
	lea rsi, [rip + record_certificate_status_b73a0]
	xor edx, edx
	call rax
.Lb23bd:
	mov dword ptr [rip + is_web_library_ready_v1003], ebx
.Lb23c3:
	lea rdi, [rip + header_picture_lock_v1003]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov eax, dword ptr [rip + is_web_library_ready_v1003]
	add rsp, 216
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
	.size init_web_libraries_b1990, . - init_web_libraries_b1990
.endif

// Downloads one URL with redirects, headers and certificate checks.
.ifndef FROM_C_http_fetch_url_b23f0
	.section .text.http_fetch_url_b23f0,"ax",@progbits
	.globl http_fetch_url_b23f0
	.type http_fetch_url_b23f0,@function
http_fetch_url_b23f0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 8552
	mov rbx, rdi
	lea r12, [rip + aS]
	mov r15, rcx
	mov dword ptr [rbp - 48], edx
	mov qword ptr [rbp - 104], rsi
	lea rdi, [rbp - 3472]
	mov esi, 1024
	xor eax, eax
	mov r13, r9
	mov r14, r8
	mov rdx, r12
	mov rcx, rbx
	call qword ptr [rip + snprintf_ptr]
	mov rdi, qword ptr [rbp + 24]
	mov esi, 1024
	mov rdx, r12
	mov rcx, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rax, qword ptr [rbp + 32]
	mov dword ptr [r15], 0
	cmp dword ptr [rbp + 56], 0
	lea rcx, [rip + aImageJpegImage]
	mov qword ptr [rbp - 96], r15
	mov qword ptr [rbp - 112], r13
	lea r15, [rbp - 3471]
	lea rsi, [rip + text_a987b6]
	lea r12, [rip + a0123456789abcd_1]
	mov qword ptr [rbp - 88], r14
	mov dword ptr [rax], 0
	mov rax, qword ptr [rbp + 40]
	mov dword ptr [r14], 0
	mov dword ptr [rax], 0
	lea rax, [rip + aTextHtmlApplic]
	mov byte ptr [r13], 0
	lea r13, [rip + text_a9ab94]
	cmove rcx, rax
	xor eax, eax
	mov qword ptr [rbp - 136], rcx
	mov rcx, qword ptr [rip + strstr_ptr]
.Lb24c4:
	cmp dword ptr [rip + is_web_fetch_cancelled_v1003], 0
	jne .Lb2e3f
	lea r14, [rbp - 3472]
	mov dword ptr [rbp - 60], eax
	mov rdi, r14
	call rcx
	lea rbx, [rax + 3]
	test rax, rax
	mov rsi, r13
	cmove rbx, r14
	mov rdi, rbx
	call qword ptr [rip + strcspn_ptr]
	cmp rax, 255
	mov ecx, 255
	mov esi, 256
	lea rdi, [rbp - 400]
	lea rdx, [rip + aS_1]
	mov r8, rbx
	cmovae rax, rcx
	xor r14d, r14d
	mov ecx, eax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cmp dword ptr [rbp + 56], 0
	jne .Lb25a9
	vxorps xmm0, xmm0, xmm0
	movabs rax, 4294967298
	lea rdi, [rbp - 400]
	xor esi, esi
	lea rdx, [rbp - 2448]
	lea rcx, [rbp - 56]
	mov qword ptr [rbp - 56], 0
	vmovups ymmword ptr [rbp - 2432], ymm0
	vmovups ymmword ptr [rbp - 2448], ymm0
	mov qword ptr [rbp - 2444], rax
	vzeroupper
	.byte 0x67,0xe8,0x57,0x16,0xfc,0xff
	mov rdi, qword ptr [rbp - 56]
	mov ebx, eax
	test rdi, rdi
	je .Lb258a
	.byte 0x67,0xe8,0x76,0x1a,0xfc,0xff
.Lb258a:
	test ebx, ebx
	setne r14b
	je .Lb25a9
	lea rdi, [rip + aWebSHostNotFou]
	lea rsi, [rbp - 400]
	mov edx, ebx
	xor eax, eax
	call log_printf_7eef0
.Lb25a9:
	movzx r13d, byte ptr [rbp - 3472]
	mov dword ptr [rbp - 76], r14d
	xor r14d, r14d
	test r13b, r13b
	je .Lb2650
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb25d0:
	movzx ebx, r13b
	lea eax, [rbx - 127]
	cmp al, -94
	jb .Lb25f4
	mov edx, 10
	lea rdi, [rip + http_text_a8e298]
	mov esi, ebx
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	je .Lb263d
.Lb25f4:
	mov eax, ebx
	and ebx, 15
	mov byte ptr [rbp + r14 - 6544], 37
	shr eax, 4
	movzx ecx, byte ptr [rbx + r12]
	movzx eax, byte ptr [rax + r12]
	mov byte ptr [rbp + r14 - 6543], al
	mov byte ptr [rbp + r14 - 6542], cl
	add r14, 3
.Lb2623:
	movzx r13d, byte ptr [r15]
	test r13b, r13b
	je .Lb2650
	lea rax, [r14 + 4]
	inc r15
	cmp rax, 3072
	jb .Lb25d0
	jmp .Lb2650
.Lb263d:
	mov byte ptr [rbp + r14 - 6544], r13b
	inc r14
	jmp .Lb2623
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lb2650:
	mov edx, 6
	lea rdi, [rbp - 3472]
	lea rsi, [rip + aHttps_0]
	mov byte ptr [rbp + r14 - 6544], 0
	call qword ptr [rip + strncasecmp_ptr]
	lea r13, [rbp - 2448]
	test eax, eax
	mov edi, 4
	mov dword ptr [rbp - 64], eax
	mov rsi, r13
	setne bl
	call qword ptr [rip + clock_gettime_ptr]
	mov rax, qword ptr [rbp - 2448]
	mov edi, dword ptr [rip + http_context_id_v1003]
	lea r14, [rbp - 6544]
	mov edx, 1
	mov dword ptr [rip + http_data_4df1454], 0
	mov dword ptr [rbp - 44], 0
	mov rsi, r14
	mov qword ptr [rbp - 128], rax
	mov rax, qword ptr [rbp - 2440]
	mov qword ptr [rbp - 120], rax
	call qword ptr [rip + http_data_4df0ae8]
	mov r15d, eax
	test eax, eax
	js .Lb2b20
	.byte 0x0f,0x1f,0x40,0x00
.Lb26e0:
	mov edi, r15d
	xor esi, esi
	mov rdx, r14
	xor ecx, ecx
	call qword ptr [rip + http_create_request_v1003]
	mov r14d, eax
	test eax, eax
	js .Lb2b14
	mov edi, r14d
	xor esi, esi
	call qword ptr [rip + http_delete_request_v1003]
	mov edi, 4
	mov rsi, r13
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 2448], 1000
	mov r13d, 1000
	mulx rcx, rcx, qword ptr [rbp - 2440]
	shr rcx, 18
	add rcx, rax
	cmp qword ptr [rbp + 48], rcx
	jbe .Lb2797
	mov edi, 4
	lea rsi, [rbp - 2448]
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	mulx rax, rax, qword ptr [rbp - 2440]
	imul rcx, qword ptr [rbp - 2448], -1000
	add rcx, qword ptr [rbp + 48]
	shr rax, 18
	sub rcx, rax
	mov eax, 10000
	cmp rcx, 10000
	cmovae rcx, rax
	imul r13d, ecx, 1000
.Lb2797:
	mov rax, qword ptr [rip + http_option_function_b_v1003]
	test rax, rax
	je .Lb27ab
	mov edi, r14d
	mov esi, r13d
	call rax
.Lb27ab:
	mov rax, qword ptr [rip + http_option_function_c_v1003]
	test rax, rax
	je .Lb27bf
	mov edi, r14d
	mov esi, r13d
	call rax
.Lb27bf:
	mov rax, qword ptr [rip + http_option_function_d_v1003]
	test rax, rax
	je .Lb27d3
	mov edi, r14d
	mov esi, r13d
	call rax
.Lb27d3:
	mov rax, qword ptr [rip + http_option_function_e_v1003]
	test rax, rax
	je .Lb27e7
	mov edi, r14d
	mov esi, r13d
	call rax
.Lb27e7:
	mov rax, qword ptr [rip + http_option_function_f_v1003]
	test rax, rax
	je .Lb27fd
	mov edi, r14d
	mov esi, 1
	call rax
.Lb27fd:
	mov rax, qword ptr [rip + http_option_function_g_v1003]
	test rax, rax
	je .Lb2813
	mov edi, r14d
	mov esi, 1
	call rax
.Lb2813:
	mov rax, qword ptr [rip + http_option_function_a_v1003]
	test rax, rax
	je .Lb284d
	mov rdx, qword ptr [rbp - 136]
	mov edi, r14d
	lea rsi, [rip + aAccept_0]
	xor ecx, ecx
	call rax
	mov edi, r14d
	lea rsi, [rip + aAcceptLanguage]
	lea rdx, [rip + aEnUsEnQ09PlQ08]
	xor ecx, ecx
	call qword ptr [rip + http_option_function_a_v1003]
.Lb284d:
	mov dword ptr [rip + web_fetch_connection_id_v1003], r14d
	mov dword ptr [rip + http_certificate_error_v1003], 0
	mov dword ptr [rip + web_redirect_value_v1003], 4294967295
	cmp dword ptr [rip + has_certificate_thread_key_v1003], 0
	je .Lb2884
	mov edi, dword ptr [rip + certificate_thread_key_v1003]
	lea rsi, [rip + http_certificate_error_v1003]
	call qword ptr [rip + pthread_setspecific_ptr]
.Lb2884:
	mov rax, qword ptr [rip + http_option_function_i_v1003]
	test rax, rax
	je .Lb29a0
	mov edi, r14d
	lea rsi, [rip + record_certificate_status_b73a0]
	lea rdx, [rip + http_certificate_error_v1003]
	call rax
	cmp byte ptr [rip + is_http_certificate_rejected_v1003], 0
	jne .Lb28c7
.Lb28b0:
	mov esi, eax
	lea rdi, [rip + aWebCertificate]
	xor eax, eax
	mov byte ptr [rip + is_http_certificate_rejected_v1003], 1
	call log_printf_7eef0
.Lb28c7:
	mov edi, r14d
	xor esi, esi
	xor edx, edx
	call qword ptr [rip + http_send_request_v1003]
	mov dword ptr [rbp - 44], 0
	test eax, eax
	je .Lb29b7
	cmp dword ptr [rip + is_web_certificate_unchecked_v1003], 0
	mov r13d, eax
	setne al
	or bl, al
	xor eax, eax
	test bl, 1
	jne .Lb2b4c
	cmp dword ptr [rip + is_web_fetch_cancelled_v1003], 0
	jne .Lb2b4c
	cmp r13d, 2157309964
	je .Lb2920
	cmp dword ptr [rip + http_certificate_error_v1003], 32
	jne .Lb2b4c
.Lb2920:
	mov rsi, qword ptr [rbp + 48]
	lea rdi, [rbp - 400]
	call verify_server_certificate_b7410
	test eax, eax
	je .Lb2b49
	mov edi, r14d
	mov dword ptr [rip + http_data_4df1454], 1
	mov dword ptr [rip + web_fetch_connection_id_v1003], 4294967295
	call qword ptr [rip + data_4df0b70]
	mov edi, r15d
	call qword ptr [rip + http_delete_connection_v1003]
	mov edi, dword ptr [rip + http_context_id_v1003]
	lea r14, [rbp - 6544]
	mov edx, 1
	mov rsi, r14
	call qword ptr [rip + http_data_4df0ae8]
	mov r15d, eax
	mov bl, 1
	lea r13, [rbp - 2448]
	test eax, eax
	jns .Lb26e0
	jmp .Lb2b20
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb29a0:
	mov eax, 4294967295
	cmp byte ptr [rip + is_http_certificate_rejected_v1003], 0
	je .Lb28b0
	jmp .Lb28c7
.Lb29b7:
	mov edi, r14d
	lea rsi, [rbp - 44]
	call qword ptr [rip + http_get_status_code_v1003]
	mov r13d, eax
	mov eax, dword ptr [rbp - 44]
	mov rcx, qword ptr [rbp - 88]
	mov dword ptr [rcx], eax
	test r13d, r13d
	jne .Lb2b52
	mov edi, r14d
	lea rsi, [rbp - 56]
	lea rdx, [rbp - 72]
	mov qword ptr [rbp - 56], 0
	mov qword ptr [rbp - 72], 0
	call qword ptr [rip + http_response_functions_v1003]
	mov rbx, qword ptr [rbp - 56]
	test eax, eax
	sete al
	test rbx, rbx
	setne cl
	and cl, al
	cmp cl, 1
	jne .Lb2a16
	mov r13, qword ptr [rbp - 72]
	jmp .Lb2a21
.Lb2a16:
	xor r13d, r13d
	mov qword ptr [rbp - 72], 0
.Lb2a21:
	mov rcx, qword ptr [rbp - 112]
	mov r8, qword ptr [rbp + 16]
	mov rdi, rbx
	mov rsi, r13
	lea rdx, [rip + aContentType]
	call find_header_value_b8290
	mov eax, dword ptr [rbp - 44]
	cmp eax, 304
	je .Lb2e5c
	add eax, 4294966996
	cmp eax, 100
	jae .Lb2e5c
	mov rsi, r13
	lea r13, [rbp - 2448]
	mov r8d, 2048
	mov rdi, rbx
	lea rdx, [rip + aLocation]
	mov rcx, r13
	call find_header_value_b8290
	mov edi, r14d
	mov dword ptr [rip + web_fetch_connection_id_v1003], 4294967295
	call qword ptr [rip + data_4df0b70]
	mov edi, r15d
	call qword ptr [rip + http_delete_connection_v1003]
	cmp byte ptr [rbp - 2448], 0
	lea rbx, [rbp - 3472]
	lea r14, [rbp - 8592]
	je .Lb2e49
	mov rdi, rbx
	mov rsi, r13
	mov rdx, r14
	call resolve_link_url_b83e0
	test eax, eax
	jne .Lb2e49
	mov esi, 1024
	mov rdi, rbx
	lea rdx, [rip + aS]
	mov rcx, r14
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov eax, dword ptr [rbp - 60]
	mov rcx, qword ptr [rip + strstr_ptr]
	lea r15, [rbp - 3471]
	lea rsi, [rip + text_a987b6]
	lea r13, [rip + text_a9ab94]
	inc eax
	cmp eax, 9
	jne .Lb24c4
	mov eax, 4294967290
	jmp .Lb3009
.Lb2b14:
	mov edi, r15d
	call qword ptr [rip + http_delete_connection_v1003]
	mov r15d, r14d
.Lb2b20:
	mov rax, qword ptr [rbp + 40]
	lea rdi, [rip + aWebRequestForS]
	lea rsi, [rbp - 6544]
	mov edx, r15d
	mov dword ptr [rax], r15d
	xor eax, eax
	call log_printf_7eef0
	mov eax, 4294967295
	jmp .Lb3009
.Lb2b49:
	mov eax, dword ptr [rbp - 44]
.Lb2b4c:
	mov rcx, qword ptr [rbp - 88]
	mov dword ptr [rcx], eax
.Lb2b52:
	mov rdx, qword ptr [rbp - 120]
	cmp dword ptr [rbp - 64], 0
	movabs rax, 4835703278458516699
	mulx r12, r12, rax
	mov rax, qword ptr [rip + http_certificate_hook_v1003]
	mov dword ptr [rbp - 56], 0
	mov dword ptr [rbp - 72], 0
	setne cl
	test rax, rax
	sete dl
	or dl, cl
	jne .Lb2bbe
	lea rsi, [rbp - 56]
	lea rdx, [rbp - 72]
	mov edi, r14d
	call rax
	test eax, eax
	jne .Lb2bbe
	mov edx, dword ptr [rbp - 56]
	mov ecx, dword ptr [rbp - 72]
	mov r8d, dword ptr [rip + web_redirect_value_v1003]
	lea rdi, [rip + aWebSSslError0x]
	lea rsi, [rbp - 6544]
	xor eax, eax
	call log_printf_7eef0
.Lb2bbe:
	mov edi, r14d
	shr r12, 18
	mov dword ptr [rip + web_fetch_connection_id_v1003], 4294967295
	call qword ptr [rip + data_4df0b70]
	mov edi, r15d
	call qword ptr [rip + http_delete_connection_v1003]
	mov rax, qword ptr [rbp + 40]
	mov dword ptr [rax], r13d
	cmp r13d, 2151886943
	jg .Lb2c1a
	lea eax, [r13 + 2143088541]
	cmp eax, 29
	ja .Lb2c9b
	lea rcx, [rip + jpt_B2C0C]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	lea rbx, [rip + aNetwork]
	jmp .Lb2cd4
.Lb2c1a:
	cmp r13d, 2151895136
	jg .Lb2c41
	cmp r13d, 2151886944
	je .Lb2c89
	cmp r13d, 2151895136
	jne .Lb2c9b
	lea rbx, [rip + aHttpsCertifica]
	jmp .Lb2cd4
.Lb2c41:
	cmp r13d, 2151895137
	je .Lb2c92
	cmp r13d, 2157309964
	jne .Lb2c9b
	lea rbx, [rip + aSslUnknownCa]
	jmp .Lb2cd4
	lea rbx, [rip + aTimeout]
	jmp .Lb2cd4
	lea rbx, [rip + aAborted]
	jmp .Lb2cd4
	lea rbx, [rip + aBadResponse]
	jmp .Lb2cd4
	lea rbx, [rip + aSsl]
	jmp .Lb2cd4
	lea rbx, [rip + aResponseHeader]
	jmp .Lb2cd4
.Lb2c89:
	lea rbx, [rip + aInvalidUrl]
	jmp .Lb2cd4
.Lb2c92:
	lea rbx, [rip + aHttpsHandshake]
	jmp .Lb2cd4
.Lb2c9b:
	mov ecx, r13d
	mov eax, r13d
	lea rsi, [rip + aSsl]
	lea rdx, [rip + text_a796d4]
	lea rbx, [rip + aDns]
	and ecx, 4294901760
	and eax, 4294963200
	cmp ecx, 2157248512
	cmove rdx, rsi
	cmp eax, 2151899136
	cmovne rbx, rdx
.Lb2cd4:
	lea rsi, [rbp - 2448]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	mov eax, dword ptr [rbp - 2448]
	mulx r8, r8, qword ptr [rbp - 2440]
	sub eax, dword ptr [rbp - 128]
	mov r10d, dword ptr [rip + http_certificate_error_v1003]
	imul eax, eax, 1000
	shr r8, 18
	sub r8d, r12d
	add r8d, eax
	cmp dword ptr [rbp - 64], 0
	je .Lb2d2c
	mov r9d, dword ptr [rbp - 60]
	lea r11, [rip + text_aa52dc]
	jmp .Lb2d57
.Lb2d2c:
	mov r9d, dword ptr [rbp - 60]
	test r10d, r10d
	je .Lb2d50
	cmp dword ptr [rip + is_web_certificate_unchecked_v1003], 0
	lea rax, [rip + aNotVerified]
	lea r11, [rip + aNotVerifiedOpe]
	cmove r11, rax
	jmp .Lb2d57
.Lb2d50:
	lea r11, [rip + aOk]
.Lb2d57:
	xor eax, eax
	lea rdi, [rip + aWebSSend0xXSAf]
	lea rsi, [rbp - 6544]
	mov edx, r13d
	mov rcx, rbx
	push r10
	push r11
	call log_printf_7eef0
	add rsp, 16
	cmp dword ptr [rip + is_web_fetch_cancelled_v1003], 0
	mov eax, 4294967196
	jne .Lb3009
	mov eax, dword ptr [rbp - 64]
	or eax, dword ptr [rip + is_web_certificate_unchecked_v1003]
	je .Lb2e0c
.Lb2d97:
	mov eax, r13d
	mov ecx, dword ptr [rbp - 76]
	and eax, 4294963200
	cmp eax, 2151899136
	sete al
	or cl, al
	mov eax, 4294967294
	jne .Lb3009
	lea rsi, [rbp - 2448]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 2448], 1000
	mulx rcx, rcx, qword ptr [rbp - 2440]
	shr rcx, 18
	add rcx, rax
	cmp rcx, qword ptr [rbp + 48]
	setae al
	cmp r13d, 2151878760
	sete cl
	or cl, al
	movzx eax, cl
	xor eax, -3
	jmp .Lb3009
.Lb2e0c:
	mov eax, dword ptr [rip + http_certificate_error_v1003]
	test eax, eax
	jne .Lb2e2f
	cmp r13d, 2157309964
	je .Lb2e2c
	cmp r13d, 2151895136
	jne .Lb2d97
.Lb2e2c:
	mov eax, r13d
.Lb2e2f:
	mov rcx, qword ptr [rbp + 40]
	mov dword ptr [rcx], eax
	mov eax, 4294967291
	jmp .Lb3009
.Lb2e3f:
	mov eax, 4294967196
	jmp .Lb3009
.Lb2e49:
	mov eax, dword ptr [rbp - 44]
	mov rcx, qword ptr [rbp + 40]
	mov dword ptr [rcx], eax
	mov eax, 4294967293
	jmp .Lb3009
.Lb2e5c:
	mov eax, dword ptr [rbp - 48]
	xor r12d, r12d
	movabs r13, 4835703278458516699
.Lb2e6c:
	mov esi, r12d
	add rsi, qword ptr [rbp - 104]
	mov edx, eax
	mov edi, r14d
	sub edx, r12d
	call qword ptr [rip + data_4df0b60]
	mov ebx, eax
	test eax, eax
	jle .Lb2ee0
	add r12d, ebx
	cmp dword ptr [rbp + 56], 0
	jne .Lb2e97
	mov dword ptr [rip + http_last_status_v1003], r12d
.Lb2e97:
	cmp dword ptr [rip + is_web_fetch_cancelled_v1003], 0
	jne .Lb2ee0
	mov edi, 4
	lea rsi, [rbp - 2448]
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, r13
	imul rax, qword ptr [rbp - 2448], 1000
	mulx rcx, rcx, qword ptr [rbp - 2440]
	shr rcx, 18
	add rcx, rax
	cmp rcx, qword ptr [rbp + 48]
	ja .Lb2ee0
	mov eax, dword ptr [rbp - 48]
	cmp r12d, eax
	jb .Lb2e6c
	jmp .Lb2ee3
.Lb2ee0:
	mov eax, dword ptr [rbp - 48]
.Lb2ee3:
	cmp r12d, eax
	jb .Lb2f0a
	lea rsi, [rbp - 2448]
	mov edx, 1
	mov edi, r14d
	call qword ptr [rip + data_4df0b60]
	mov rdx, qword ptr [rbp + 32]
	xor ecx, ecx
	test eax, eax
	setg cl
	mov dword ptr [rdx], ecx
.Lb2f0a:
	mov edi, r14d
	mov dword ptr [rip + web_fetch_connection_id_v1003], 4294967295
	call qword ptr [rip + data_4df0b70]
	mov edi, r15d
	call qword ptr [rip + http_delete_connection_v1003]
	cmp dword ptr [rip + is_web_fetch_cancelled_v1003], 0
	mov eax, 4294967196
	jne .Lb3009
	test ebx, ebx
	setns al
	test r12d, r12d
	setne cl
	or cl, al
	je .Lb2fc0
	test ebx, ebx
	js .Lb2f8c
	lea rsi, [rbp - 2448]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	mulx rax, rax, qword ptr [rbp - 2440]
	test ebx, ebx
	je .Lb2f96
	imul rcx, qword ptr [rbp - 2448], 1000
	shr rax, 18
	add rax, rcx
	cmp rax, qword ptr [rbp + 48]
	jbe .Lb2f96
.Lb2f8c:
	mov rax, qword ptr [rbp + 32]
	mov dword ptr [rax], 1
.Lb2f96:
	mov rax, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp + 24]
	lea rdx, [rip + aS]
	lea rcx, [rbp - 3472]
	mov esi, 1024
	mov dword ptr [rax], r12d
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	xor eax, eax
	jmp .Lb3009
.Lb2fc0:
	mov rax, qword ptr [rbp + 40]
	lea rsi, [rbp - 2448]
	mov edi, 4
	mov dword ptr [rax], ebx
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 2448], 1000
	mulx rcx, rcx, qword ptr [rbp - 2440]
	shr rcx, 18
	add rcx, rax
	xor eax, eax
	cmp rcx, qword ptr [rbp + 48]
	setb al
	or eax, -4
.Lb3009:
	add rsp, 8552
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
	.size http_fetch_url_b23f0, . - http_fetch_url_b23f0
.endif

// Unsure: callback that records certificate verification flags.
.ifndef FROM_C_record_certificate_status_b73a0
	.section .text.record_certificate_status_b73a0,"ax",@progbits
	.globl record_certificate_status_b73a0
	.type record_certificate_status_b73a0,@function
record_certificate_status_b73a0:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	test r8, r8
	je .Lb73d3
.Lb73ac:
	inc dword ptr [r8 + 8]
	xor eax, eax
	mov dword ptr [r8 + 12], ecx
	test esi, esi
	je .Lb7405
	or dword ptr [r8], esi
	cmp esi, 32
	jne .Lb73fe
	cmp dword ptr [r8 + 20], 0
	je .Lb73fe
	mov dword ptr [r8 + 16], 1
	jmp .Lb7405
.Lb73d3:
	cmp dword ptr [rip + has_certificate_thread_key_v1003], 0
	je .Lb73fa
	mov edi, dword ptr [rip + certificate_thread_key_v1003]
	mov ebx, esi
	mov r14d, ecx
	call qword ptr [rip + pthread_getspecific_ptr]
	mov ecx, r14d
	mov esi, ebx
	mov r8, rax
	test rax, rax
	jne .Lb73ac
.Lb73fa:
	neg esi
	jmp .Lb7403
.Lb73fe:
	cmp dword ptr [r8 + 4], 1
.Lb7403:
	sbb eax, eax
.Lb7405:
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
	.size record_certificate_status_b73a0, . - record_certificate_status_b73a0
.endif

// Verifies a server's certificate chain against built in roots and caches the result.
.ifndef FROM_C_verify_server_certificate_b7410
	.section .text.verify_server_certificate_b7410,"ax",@progbits
	.globl verify_server_certificate_b7410
	.type verify_server_certificate_b7410,@function
verify_server_certificate_b7410:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 20168
	mov r15, rdi
	lea rdi, [rip + certificate_lock_v1003]
	mov rbx, rsi
	call qword ptr [rip + pthread_mutex_lock_ptr]
	movsxd r12, dword ptr [rip + certificate_cache_count_v1003]
	test r12, r12
	jle .Lb74a1
	mov qword ptr [rbp - 56], rbx
	mov r13, r15
	mov r14d, 4294967295
	lea r15, [rip + certificate_cache_v1003]
	mov ebx, 1
	.byte 0x0f,0x1f,0x40,0x00
.Lb7460:
	mov edx, 127
	mov rdi, r15
	mov rsi, r13
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	jne .Lb747d
	movsx r14d, byte ptr [r15 + 128]
.Lb747d:
	cmp rbx, r12
	jae .Lb7491
	add r15, 129
	inc rbx
	test r14d, r14d
	js .Lb7460
.Lb7491:
	mov rbx, qword ptr [rbp - 56]
	mov r15, r13
	test r14d, r14d
	jns .Lb8265
.Lb74a1:
	lea rsi, [rbp - 20208]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 20208], 1000
	mulx rcx, rcx, qword ptr [rbp - 20200]
	shr rcx, 18
	lea rax, [rax + rcx + 8000]
	cmp rbx, rax
	cmovb rax, rbx
	xor edi, edi
	mov qword ptr [rbp - 56], rax
	call qword ptr [rip + time_ptr]
	mov r12, rax
	vpxor xmm0, xmm0, xmm0
	lea r14, [rbp - 152]
	movabs rax, 4294967298
	lea rdx, [rip + aD_0]
	mov esi, 8
	mov ecx, 443
	mov qword ptr [rbp - 120], 0
	vmovdqu ymmword ptr [rbp - 192], ymm0
	vmovdqu ymmword ptr [rbp - 208], ymm0
	mov qword ptr [rbp - 204], rax
	mov rdi, r14
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	lea rdx, [rbp - 208]
	lea rcx, [rbp - 120]
	mov rdi, r15
	mov rsi, r14
	.byte 0x67,0xe8,0x73,0xc6,0xfb,0xff
	mov rdi, qword ptr [rbp - 120]
	test eax, eax
	sete al
	test rdi, rdi
	setne cl
	test al, cl
	je .Lb7803
	mov eax, dword ptr [rdi + 4]
	mov esi, dword ptr [rdi + 8]
	mov edx, dword ptr [rdi + 12]
	mov edi, eax
	call qword ptr [rip + socket_ptr]
	test eax, eax
	js .Lb7820
	mov r13d, eax
	mov rax, qword ptr [rbp - 120]
	mov edi, r13d
	mov rsi, qword ptr [rax + 32]
	mov edx, dword ptr [rax + 16]
	call qword ptr [rip + connect_ptr]
	mov dword ptr [rbp - 48], 4294967295
	test eax, eax
	jne .Lb81b4
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	cmp rax, 256
	jae .Lb81b4
	mov qword ptr [rbp - 144], r12
	mov qword ptr [rbp - 88], r15
	mov rbx, rax
	mov r14d, 13
	xor r15d, r15d
	movabs r12, 4835703278458516699
	mov word ptr [rbp - 20199], 771
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb7600:
	mov edi, 4
	lea rsi, [rbp - 112]
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, r12
	imul rax, qword ptr [rbp - 112], 1000
	mulx rcx, rcx, qword ptr [rbp - 104]
	shr rcx, 18
	add rcx, rax
	mov eax, r15d
	and al, 7
	shrx rax, rcx, rax
	mov ecx, r14d
	add r14, 77
	xor ecx, eax
	mov byte ptr [rbp + r15 - 20197], cl
	inc r15
	cmp r14, 2477
	jne .Lb7600
	vmovaps xmm0, xmmword ptr [rip + http_block_b4add0]
	mov rsi, qword ptr [rbp - 88]
	movabs rax, 3819104163690748928
	mov word ptr [rbp - 20165], 0
	mov byte ptr [rbp - 20163], 24
	lea rdi, [rbp - 20125]
	mov rdx, rbx
	mov qword ptr [rbp - 20146], rax
	lea rax, [rbx + 5]
	vmovups xmmword ptr [rbp - 20162], xmm0
	mov word ptr [rbp - 20138], 1
	mov word ptr [rbp - 20134], 0
	mov byte ptr [rbp - 20132], ah
	mov byte ptr [rbp - 20131], al
	lea rax, [rbx + 3]
	mov byte ptr [rbp - 20130], ah
	mov byte ptr [rbp - 20129], al
	mov word ptr [rbp - 20128], 0
	mov byte ptr [rbp - 20126], bl
	call qword ptr [rip + memcpy_ptr]
	vmovdqa xmm0, xmmword ptr [rip + http_block_b4adf0]
	movabs rax, 1657331260076329472
	lea rcx, [rbp - 20199]
	mov r14, qword ptr [rbp - 56]
	xor r15d, r15d
	mov qword ptr [rcx + rbx + 74], rax
	movabs rax, 144127283190306816
	mov qword ptr [rcx + rbx + 82], rax
	mov word ptr [rcx + rbx + 90], 1
	mov word ptr [rcx + rbx + 108], 262
	lea rax, [rbx + 110]
	vmovdqu xmmword ptr [rcx + rbx + 92], xmm0
	lea ecx, [rbx + 45]
	movbe word ptr [rbp - 20136], cx
	mov word ptr [rbp - 20203], 1
	mov byte ptr [rbp - 20201], ah
	mov byte ptr [rbp - 20200], al
	lea rax, [rbx + 114]
	add rbx, 119
	mov word ptr [rbp - 20208], 790
	mov byte ptr [rbp - 20206], 1
	mov qword ptr [rbp - 72], rbx
	lea rbx, [rbp - 112]
	mov byte ptr [rbp - 20205], ah
	mov byte ptr [rbp - 20204], al
	nop dword ptr [rax]
.Lb7770:
	mov r12, qword ptr [rbp - 72]
	sub r12, r15
	jbe .Lb782b
	mov edi, 4
	mov rsi, rbx
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 112], 1000
	mulx rcx, rcx, qword ptr [rbp - 104]
	shr rcx, 18
	add rcx, rax
	cmp rcx, r14
	jae .Lb77fa
	vmovdqu xmm0, xmmword ptr [rip + block_ab7330]
	mov edi, r13d
	mov esi, 65535
	mov edx, 4101
	mov rcx, rbx
	mov r8d, 16
	vmovdqa xmmword ptr [rbp - 112], xmm0
	call qword ptr [rip + setsockopt_ptr]
	lea rsi, [rbp + r15 - 20208]
	mov edi, r13d
	mov rdx, r12
	xor ecx, ecx
	call qword ptr [rip + send_ptr]
	add r15, rax
	test rax, rax
	jg .Lb7770
.Lb77fa:
	mov r15, qword ptr [rbp - 88]
	jmp .Lb81b4
.Lb7803:
	test rdi, rdi
	je .Lb780e
	.byte 0x67,0xe8,0xf2,0xc7,0xfb,0xff
.Lb780e:
	lea rdx, [rip + aProbeFailedDns]
	mov r14d, 4294967295
	jmp .Lb81ee
.Lb7820:
	mov r14d, 4294967295
	jmp .Lb81c4
.Lb782b:
	mov dword ptr [rbp - 72], r13d
	mov r13, qword ptr [rip + clock_gettime_ptr]
	lea r12, [rbp - 20208]
	mov qword ptr [rbp - 64], 0
	mov dword ptr [rbp - 80], 0
.Lb784c:
	xor r14d, r14d
.Lb784f:
	cmp r14, 4
	ja .Lb7918
	mov edi, 4
	mov rsi, r12
	call r13
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 20208], 1000
	mulx rcx, rcx, qword ptr [rbp - 20200]
	shr rcx, 18
	add rcx, rax
	mov rax, qword ptr [rbp - 56]
	sub rax, rcx
	jbe .Lb81ac
	mov rdx, rax
	movabs rcx, 2361183241434822607
	mov esi, 65535
	mov r8d, 16
	shr rdx, 3
	mulx rcx, rcx, rcx
	mov r15d, dword ptr [rbp - 72]
	mov edx, 4102
	shr rcx, 4
	mov qword ptr [rbp - 20208], rcx
	imul rcx, rcx, 1000
	mov edi, r15d
	sub rax, rcx
	mov rcx, r12
	imul rax, rax, 1000
	mov qword ptr [rbp - 20200], rax
	call qword ptr [rip + setsockopt_ptr]
	mov edx, 5
	lea rsi, [rbp + r14 - 125]
	mov edi, r15d
	xor ecx, ecx
	sub rdx, r14
	call qword ptr [rip + recv_ptr]
	add r14, rax
	test rax, rax
	jg .Lb784f
	jmp .Lb81ac
.Lb7918:
	movbe ax, word ptr [rbp - 122]
	movzx eax, ax
	mov rbx, rax
	add eax, 4294947295
	cmp eax, 4294947296
	jb .Lb81ac
	movzx eax, byte ptr [rbp - 125]
	cmp eax, 22
	je .Lb7a16
	cmp eax, 21
	je .Lb7cb6
	mov r13d, dword ptr [rbp - 72]
	xor r14d, r14d
	lea rsi, [rbp - 112]
.Lb7955:
	mov r15, rbx
	sub r15, r14
	jbe .Lb7b0e
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 112], 1000
	lea r8, [rbp - 112]
	mulx rcx, rcx, qword ptr [rbp - 104]
	shr rcx, 18
	add rcx, rax
	mov rax, qword ptr [rbp - 56]
	sub rax, rcx
	jbe .Lb81ac
	mov rdx, rax
	movabs rcx, 2361183241434822607
	mov edi, r13d
	mov esi, 65535
	shr rdx, 3
	mulx rcx, rcx, rcx
	mov edx, 4102
	shr rcx, 4
	mov qword ptr [rbp - 112], rcx
	imul rcx, rcx, 1000
	sub rax, rcx
	mov rcx, r8
	mov r8d, 16
	imul rax, rax, 1000
	mov qword ptr [rbp - 104], rax
	call qword ptr [rip + setsockopt_ptr]
	lea rsi, [rbp + r14 - 20208]
	mov edi, r13d
	mov rdx, r15
	xor ecx, ecx
	call qword ptr [rip + recv_ptr]
	lea rsi, [rbp - 112]
	add r14, rax
	test rax, rax
	jg .Lb7955
	jmp .Lb81ac
.Lb7a16:
	mov rax, qword ptr [rbp - 64]
	add rax, rbx
	mov qword ptr [rbp - 136], rax
	cmp rax, 80000
	ja .Lb81ac
	lea rax, [rip + certificate_chain_data_v1003]
	xor r14d, r14d
	add qword ptr [rbp - 64], rax
.Lb7a3e:
	mov r15, rbx
	sub r15, r14
	jbe .Lb7b17
	mov edi, 4
	mov rsi, r12
	call r13
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 20208], 1000
	mulx rcx, rcx, qword ptr [rbp - 20200]
	shr rcx, 18
	add rcx, rax
	mov rax, qword ptr [rbp - 56]
	sub rax, rcx
	jbe .Lb81ac
	mov rdx, rax
	movabs rcx, 2361183241434822607
	mov esi, 65535
	mov r8d, 16
	shr rdx, 3
	mulx rcx, rcx, rcx
	mov r13d, dword ptr [rbp - 72]
	mov edx, 4102
	shr rcx, 4
	mov qword ptr [rbp - 20208], rcx
	imul rcx, rcx, 1000
	mov edi, r13d
	sub rax, rcx
	mov rcx, r12
	imul rax, rax, 1000
	mov qword ptr [rbp - 20200], rax
	call qword ptr [rip + setsockopt_ptr]
	mov rax, qword ptr [rbp - 64]
	mov edi, r13d
	mov r13, qword ptr [rip + clock_gettime_ptr]
	mov rdx, r15
	xor ecx, ecx
	lea rsi, [rax + r14]
	call qword ptr [rip + recv_ptr]
	add r14, rax
	test rax, rax
	jg .Lb7a3e
	jmp .Lb81ac
.Lb7b0e:
	mov r13, qword ptr [rip + clock_gettime_ptr]
	jmp .Lb7b72
.Lb7b17:
	mov r8, qword ptr [rbp - 136]
	cmp r8, 4
	jb .Lb7b6e
	mov ecx, 4
	xor eax, eax
	lea rdi, [rip + certificate_chain_data_v1003]
.Lb7b32:
	movzx esi, byte ptr [rax + rdi + 2]
	movzx edx, byte ptr [rax + rdi + 1]
	movzx r15d, byte ptr [rax + rdi + 3]
	shl edx, 16
	shl esi, 8
	or esi, edx
	or r15, rsi
	add rcx, r15
	cmp rcx, r8
	ja .Lb7b6e
	lea r14, [rdi + rax]
	cmp byte ptr [r14], 11
	je .Lb7b88
	lea rcx, [rax + r15 + 8]
	lea rax, [rax + r15 + 4]
	cmp rcx, r8
	jbe .Lb7b32
.Lb7b6e:
	mov qword ptr [rbp - 64], r8
.Lb7b72:
	mov eax, dword ptr [rbp - 80]
	inc eax
	mov dword ptr [rbp - 80], eax
	cmp eax, 64
	jne .Lb784c
	jmp .Lb81ac
.Lb7b88:
	cmp r15d, 3
	jb .Lb81ac
	movzx ecx, byte ptr [r14 + 5]
	movzx eax, byte ptr [r14 + 4]
	shl eax, 16
	shl ecx, 8
	or ecx, eax
	movzx eax, byte ptr [r14 + 6]
	or rax, rcx
	mov qword ptr [rbp - 136], rax
	cmp rax, 3
	jb .Lb81ac
	add r14, 4
	mov edx, 3
	mov esi, 6
	xor eax, eax
	xor ecx, ecx
	xor edi, edi
.Lb7bd1:
	mov qword ptr [rbp - 80], rcx
	movzx ecx, byte ptr [r14 + rdx + 1]
	mov qword ptr [rbp - 64], rax
	movzx eax, byte ptr [r14 + rdx]
	movzx r12d, byte ptr [r14 + rdx + 2]
	shl eax, 16
	shl ecx, 8
	or ecx, eax
	or r12, rcx
	lea rax, [r12 + rsi]
	mov qword ptr [rbp - 56], rax
	cmp rax, r15
	ja .Lb81ac
	lea r13, [r12 + rdi]
	cmp r13, 98304
	ja .Lb81ac
	lea rax, [rip + http_data_4e4e370]
	add rsi, r14
	mov rdx, r12
	add rdi, rax
	mov rbx, rdi
	call qword ptr [rip + memcpy_ptr]
	mov rcx, qword ptr [rbp - 80]
	lea rax, [rip + http_data_4e66370]
	mov rdx, qword ptr [rbp - 56]
	mov qword ptr [rcx + rax], rbx
	mov rbx, qword ptr [rbp - 64]
	lea rax, [rip + certificate_name_buffer_v1003]
	mov qword ptr [rcx + rax], r12
	lea r12, [rbx + 1]
	cmp rdx, qword ptr [rbp - 136]
	ja .Lb7c77
	lea rsi, [rdx + 3]
	add rcx, 8
	mov rdi, r13
	mov rax, r12
	cmp rbx, 11
	jb .Lb7bd1
.Lb7c77:
	mov eax, dword ptr [rip + certificate_chain_count_v1003]
	test eax, eax
	jne .Lb80c3
	mov ecx, dword ptr [rip + certificate_chain_length_v1003]
	mov eax, 1
	mov dword ptr [rbp - 48], ecx
	cmp ecx, 159
	jg .Lb80bd
	lea rax, [rip + aWebHTrustRoots_0]
	lea r15, [rip + certificate_byte_table_v1003]
	mov qword ptr [rbp - 56], rax
	jmp .Lb7dd6
.Lb7cb6:
	mov r13d, dword ptr [rbp - 72]
	cmp rbx, 4
	mov r12d, 2
	mov dword ptr [rbp - 112], 0
	cmovb r12, rbx
	xor r15d, r15d
	lea rbx, [rbp - 20208]
.Lb7cd9:
	mov r14, r12
	sub r14, r15
	jbe .Lb81ac
	mov edi, 4
	mov rsi, rbx
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 20208], 1000
	mulx rcx, rcx, qword ptr [rbp - 20200]
	shr rcx, 18
	add rcx, rax
	mov rax, qword ptr [rbp - 56]
	sub rax, rcx
	jbe .Lb81ac
	mov rdx, rax
	movabs rcx, 2361183241434822607
	mov edi, r13d
	mov esi, 65535
	mov r8d, 16
	shr rdx, 3
	mulx rcx, rcx, rcx
	mov edx, 4102
	shr rcx, 4
	mov qword ptr [rbp - 20208], rcx
	imul rcx, rcx, 1000
	sub rax, rcx
	mov rcx, rbx
	imul rax, rax, 1000
	mov qword ptr [rbp - 20200], rax
	call qword ptr [rip + setsockopt_ptr]
	lea rsi, [rbp + r15 - 112]
	mov edi, r13d
	mov rdx, r14
	xor ecx, ecx
	call qword ptr [rip + recv_ptr]
	add r15, rax
	test rax, rax
	jg .Lb7cd9
	jmp .Lb81ac
.Lb7d9e:
	mov r14, qword ptr [rip + free_ptr]
	call r14
	mov rdi, qword ptr [rbp - 48]
	call r14
.Lb7daf:
	mov rdi, r13
	vzeroupper
	call qword ptr [rip + free_ptr]
	mov eax, dword ptr [rip + certificate_chain_length_v1003]
	mov dword ptr [rbp - 48], eax
.Lb7dc4:
	add qword ptr [rbp - 56], 25
	cmp dword ptr [rbp - 48], 160
	jge .Lb80b0
.Lb7dd6:
	mov rdi, qword ptr [rbp - 56]
	lea rsi, [rip + aBeginCertifica]
	vzeroupper
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Lb80b0
	mov rdi, rax
	lea rsi, [rip + aEndCertificate]
	mov r13, rax
	call qword ptr [rip + strstr_ptr]
	mov qword ptr [rbp - 56], rax
	test rax, rax
	je .Lb80b0
	cmp byte ptr [rip + http_byte_4e7d5c0], 0
	jne .Lb7e81
	vpcmpeqd ymm0, ymm0, ymm0
	xor eax, eax
	lea rdx, [rip + aAbcdefghijklmn_1]
	vmovdqu ymmword ptr [rip + http_block_4e7d5a0], ymm0
	vmovdqu ymmword ptr [rip + http_block_4e7d580], ymm0
	vmovdqu ymmword ptr [rip + http_block_4e7d560], ymm0
	vmovdqu ymmword ptr [rip + http_block_4e7d540], ymm0
	vmovdqu ymmword ptr [rip + http_block_4e7d520], ymm0
	vmovdqu ymmword ptr [rip + http_block_4e7d500], ymm0
	vmovdqu ymmword ptr [rip + http_block_4e7d4e0], ymm0
	vmovdqu ymmword ptr [rip + certificate_byte_table_v1003], ymm0
.Lb7e69:
	movzx ecx, byte ptr [rax + rdx]
	mov byte ptr [rcx + r15], al
	inc rax
	cmp rax, 64
	jne .Lb7e69
	mov byte ptr [rip + http_byte_4e7d5c0], 1
.Lb7e81:
	lea rax, [r13 + 27]
	cmp qword ptr [rbp - 56], rax
	je .Lb7dc4
	mov rax, qword ptr [rbp - 56]
	xor r14d, r14d
	mov ecx, 27
	xor edx, edx
	xor esi, esi
	sub rax, r13
	jmp .Lb7eaf
.Lb7ea4:
	add edx, 6
.Lb7ea7:
	inc rcx
	cmp rax, rcx
	je .Lb7eed
.Lb7eaf:
	movzx edi, byte ptr [r13 + rcx]
	movsx edi, byte ptr [rdi + r15]
	test edi, edi
	js .Lb7ea7
	shl esi, 6
	or esi, edi
	cmp edx, 2
	jl .Lb7ea4
	cmp r14, 4095
	ja .Lb7dc4
	add edx, -2
	lea r8, [rip + http_data_4e7c4c0]
	shrx edi, esi, edx
	mov byte ptr [r14 + r8], dil
	inc r14
	jmp .Lb7ea7
.Lb7eed:
	cmp r14, 33
	jb .Lb7dc4
	lea r13, [rbp - 20208]
	vpxor xmm0, xmm0, xmm0
	lea rsi, [rip + append_to_buffer_b8a10]
	lea rdx, [rbp - 112]
	mov qword ptr [rbp - 96], 0
	mov rdi, r13
	vmovdqa xmmword ptr [rbp - 112], xmm0
	vzeroupper
	.byte 0x67,0xe8,0x0a,0xa0,0x0b,0x00
	mov rdi, r13
	lea rsi, [rip + http_data_4e7c4c0]
	mov rdx, r14
	.byte 0x67,0xe8,0x77,0xa6,0x0b,0x00
	cmp byte ptr [rbp - 19628], 0
	mov r13, qword ptr [rbp - 112]
	sete al
	cmp dword ptr [rbp - 19888], 0
	setne cl
	test r13, r13
	sete dl
	or dl, al
	or dl, cl
	jne .Lb7daf
	movsxd r14, dword ptr [rbp - 48]
	lea rax, [rip + http_data_4e79cb0]
	vpxor xmm0, xmm0, xmm0
	shl r14, 6
	add r14, rax
	mov rax, qword ptr [rbp - 104]
	vmovdqu ymmword ptr [r14 + 32], ymm0
	vmovdqu ymmword ptr [r14 + 16], ymm0
	mov qword ptr [r14], r13
	mov qword ptr [r14 + 8], rax
	xor eax, eax
	cmp byte ptr [rbp - 19608], 0
	setne al
	mov dword ptr [r14 + 16], eax
	movzx eax, byte ptr [rbp - 20208]
	mov byte ptr [r14 + 24], al
	cmp eax, 2
	je .Lb8040
	cmp eax, 1
	jne .Lb7daf
	mov rdi, qword ptr [rbp - 20192]
	mov rbx, qword ptr [rip + malloc_ptr]
	mov qword ptr [rbp - 80], rdi
	vzeroupper
	call rbx
	mov rdi, qword ptr [rbp - 20176]
	mov rcx, rbx
	mov rbx, rax
	mov qword ptr [rbp - 64], rdi
	call rcx
	test rbx, rbx
	mov rdi, rbx
	mov qword ptr [rbp - 48], rax
	sete dl
	test rax, rax
	sete cl
	or cl, dl
	jne .Lb7d9e
	mov r13, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 20200]
	mov rbx, rdi
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	mov rsi, qword ptr [rbp - 20184]
	mov rdi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 64]
	call qword ptr [rip + memcpy_ptr]
	mov qword ptr [r14 + 32], rbx
	mov qword ptr [r14 + 40], r13
	mov eax, 56
	mov ecx, 48
	jmp .Lb808a
.Lb8040:
	mov rdi, qword ptr [rbp - 20184]
	mov qword ptr [rbp - 64], rdi
	vzeroupper
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rbp - 48], rax
	test rax, rax
	je .Lb7daf
	mov rsi, qword ptr [rbp - 20192]
	mov rdi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 64]
	call qword ptr [rip + memcpy_ptr]
	mov eax, dword ptr [rbp - 20200]
	mov ecx, 40
	mov dword ptr [r14 + 32], eax
	mov eax, 48
.Lb808a:
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [r14 + rcx], rdx
	mov rdx, qword ptr [rbp - 64]
	mov qword ptr [r14 + rax], rdx
	mov eax, dword ptr [rip + certificate_chain_length_v1003]
	inc eax
	mov dword ptr [rbp - 48], eax
	mov dword ptr [rip + certificate_chain_length_v1003], eax
	jmp .Lb7dc4
.Lb80b0:
	xor eax, eax
	cmp dword ptr [rbp - 48], 0
	setg al
	lea eax, [rax + rax - 1]
.Lb80bd:
	mov dword ptr [rip + certificate_chain_count_v1003], eax
.Lb80c3:
	test eax, eax
	js .Lb81a5
	movsxd rdx, dword ptr [rip + certificate_chain_length_v1003]
	lea r14, [rbp - 20208]
	lea rsi, [rip + http_data_4e79cb0]
	mov rdi, r14
	vzeroupper
	.byte 0x67,0xe8,0x54,0xb8,0x0b,0x00
	mov rdx, qword ptr [rbp - 144]
	movabs rax, -4454547087429121353
	mov rdi, r14
	mulx rax, rax, rax
	mov rsi, qword ptr [rbp - 88]
	shr rax, 16
	imul ecx, eax, 86400
	add eax, 719528
	mov dword ptr [rbp - 19868], eax
	sub edx, ecx
	mov dword ptr [rbp - 19864], edx
	mov qword ptr [rbp - 17064], 0
	mov rax, qword ptr [rbp - 20208]
	call qword ptr [rax + 8]
	xor r15d, r15d
	lea rbx, [rip + http_data_4e66370]
	lea r13, [rip + certificate_name_buffer_v1003]
.Lb814c:
	mov rax, qword ptr [rbp - 20208]
	mov esi, dword ptr [r15 + r13]
	mov rdi, r14
	call qword ptr [rax + 16]
	mov rax, qword ptr [rbp - 20208]
	mov rsi, qword ptr [r15 + rbx]
	mov rdx, qword ptr [r15 + r13]
	mov rdi, r14
	call qword ptr [rax + 24]
	mov rax, qword ptr [rbp - 20208]
	mov rdi, r14
	call qword ptr [rax + 32]
	add r15, 8
	dec r12
	jne .Lb814c
	mov rax, qword ptr [rbp - 20208]
	lea rdi, [rbp - 20208]
	call qword ptr [rax + 40]
	xor ecx, ecx
	test eax, eax
	sete cl
	mov dword ptr [rbp - 48], ecx
	jmp .Lb81ac
.Lb81a5:
	mov dword ptr [rbp - 48], 0
.Lb81ac:
	mov r15, qword ptr [rbp - 88]
	mov r13d, dword ptr [rbp - 72]
.Lb81b4:
	mov edi, r13d
	vzeroupper
	call qword ptr [rip + close_ptr]
	mov r14d, dword ptr [rbp - 48]
.Lb81c4:
	mov rdi, qword ptr [rbp - 120]
	.byte 0x67,0xe8,0x32,0xbe,0xfb,0xff
	test r14d, r14d
	lea rax, [rip + aNotTrustedByOu]
	lea rcx, [rip + aProbeFailedDns]
	lea rdx, [rip + aTrustedByOurRo]
	cmove rcx, rax
	cmovle rdx, rcx
.Lb81ee:
	lea rdi, [rip + aWebOwnTlsVerif]
	mov rsi, r15
	xor eax, eax
	call log_printf_7eef0
	mov eax, dword ptr [rip + certificate_cache_count_v1003]
	test r14d, r14d
	setns cl
	cmp eax, 32
	setl dl
	and dl, cl
	cmp dl, 1
	jne .Lb8265
	movsxd rdi, eax
	lea rbx, [rip + certificate_cache_v1003]
	lea rdx, [rip + aS]
	mov esi, 128
	mov rcx, r15
	lea rax, [rbx + rdi]
	shl rdi, 7
	add rdi, rax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	movsxd rax, dword ptr [rip + certificate_cache_count_v1003]
	mov rcx, rax
	shl rcx, 7
	add rcx, rax
	inc eax
	mov byte ptr [rbx + rcx + 128], r14b
	mov dword ptr [rip + certificate_cache_count_v1003], eax
.Lb8265:
	lea rdi, [rip + certificate_lock_v1003]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	xor eax, eax
	test r14d, r14d
	setg al
	add rsp, 20168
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
	.size verify_server_certificate_b7410, . - verify_server_certificate_b7410
.endif

// Copies the value of a named line from a header block.
.ifndef FROM_C_find_header_value_b8290
	.section .text.find_header_value_b8290,"ax",@progbits
	.globl find_header_value_b8290
	.type find_header_value_b8290,@function
find_header_value_b8290:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, rdi
	mov rdi, rdx
	mov qword ptr [rbp - 48], r8
	mov r12, rcx
	mov r15, rsi
	mov qword ptr [rbp - 64], rdx
	call qword ptr [rip + strlen_ptr]
	mov qword ptr [rbp - 56], r12
	mov byte ptr [r12], 0
	test r15, r15
	je .Lb83cf
	xor r13d, r13d
	mov rbx, rax
	mov r12, r13
	jmp .Lb82ef
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb82e0:
	inc r12
	mov r13, r12
	cmp r12, r15
	jae .Lb83cf
.Lb82ef:
	lea rax, [r13 + 1]
	cmp r15, rax
	cmova rax, r15
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lb8300:
	cmp byte ptr [r14 + r12], 10
	je .Lb8312
	inc r12
	cmp rax, r12
	jne .Lb8300
	mov r12, rax
.Lb8312:
	mov rax, r12
	sub rax, r13
	cmp rax, rbx
	jbe .Lb82e0
	mov rsi, qword ptr [rbp - 64]
	lea rdi, [r14 + r13]
	mov rdx, rbx
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	jne .Lb82e0
	add r13, rbx
	cmp byte ptr [r14 + r13], 58
	jne .Lb82e0
	lea rax, [r13 + 1]
	cmp rax, r12
	jae .Lb8370
	lea r13, [r12 - 1]
	jmp .Lb8358
	.byte 0x0f,0x1f,0x40,0x00
.Lb8350:
	inc rax
	cmp rax, r12
	jae .Lb836d
.Lb8358:
	movzx ecx, byte ptr [r14 + rax]
	cmp ecx, 32
	je .Lb8350
	cmp ecx, 9
	je .Lb8350
	lea r13, [rax - 1]
	jmp .Lb8370
.Lb836d:
	mov rax, r12
.Lb8370:
	cmp r12, rax
	ja .Lb8388
	jmp .Lb839d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb8380:
	dec r12
	cmp r12, rax
	jbe .Lb839a
.Lb8388:
	movzx ecx, byte ptr [r14 + r12 - 1]
	cmp ecx, 32
	je .Lb8380
	cmp ecx, 13
	je .Lb8380
	jmp .Lb839d
.Lb839a:
	mov r12, rax
.Lb839d:
	mov rdx, qword ptr [rbp - 48]
	mov rcx, r12
	mov rbx, qword ptr [rbp - 56]
	sub rcx, rax
	add r13, rdx
	cmp rcx, rdx
	mov rdi, rbx
	cmovb r13, r12
	add r14, rax
	sub r13, rax
	mov rsi, r14
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbx + r13], 0
.Lb83cf:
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
	.size find_header_value_b8290, . - find_header_value_b8290
.endif

// Downloads an address over HTTP or HTTPS into a buffer and reports failures.
.ifndef FROM_C_download_url_body
	.section .text.download_url_body,"ax",@progbits
	.globl download_url_body
	.type download_url_body,@function
download_url_body:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 8248
	mov r13d, esi
	mov qword ptr [rbp - 56], rdi
	lea rsi, [rbp - 8288]
	mov edi, 4
	mov rbx, rcx
	mov r12, rdx
	call qword ptr [rip + clock_gettime_ptr]
	mov rax, qword ptr [rbp - 8288]
	movabs rdx, 4835703278458516699
	mov r15, qword ptr [rip + malloc_ptr]
	mov edi, 41024
	mov qword ptr [rbp - 72], rax
	mulx rax, rax, qword ptr [rbp - 8280]
	mov qword ptr [rbp - 64], rax
	call r15
	mov edi, r13d
	mov r14, rax
	call r15
	test rax, rax
	mov rdi, rax
	mov rcx, rbx
	mov dword ptr [r12], 0
	mov dword ptr [rbx], 0
	setne al
	test r14, r14
	setne dl
	test dl, al
	je .Ld7e0c
	mov rsi, qword ptr [rbp - 56]
	mov qword ptr [rbp - 48], rdi
	lea r8, [rip + http_data_52002cc]
	lea rdx, [rbp - 8288]
	mov rdi, r14
	mov rbx, r12
	mov r12, rcx
	call open_http_request_d8090
	test eax, eax
	je .Ld7e18
	mov rbx, qword ptr [rbp - 56]
	lea rsi, [rip + text_a987b6]
	mov r15d, eax
	mov rdi, rbx
	call qword ptr [rip + strstr_ptr]
	lea r13, [rax + 3]
	test rax, rax
	mov eax, dword ptr [rip + http_int_52002d0]
	cmove r13, rbx
	lea ecx, [rax + 1]
	mov dword ptr [rip + http_int_52002d0], ecx
	cmp eax, 19
	jg .Ld8061
	lea rsi, [rip + http_text_a75783]
	mov rdi, r13
	call qword ptr [rip + strcspn_ptr]
	cmp dword ptr [rip + is_web_library_ready_v1003], 0
	je .Ld7eb3
	add r15d, -2
	cmp r15d, 2
	ja .Ld7ebc
	mov ecx, r15d
	lea rdx, [rip + http_data_b4cf0c]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp .Ld7ec3
.Ld7e0c:
	mov rbx, qword ptr [rip + free_ptr]
	jmp .Ld806c
.Ld7e18:
	shr qword ptr [rbp - 64], 18
	xor r15d, r15d
.Ld7e20:
	mov edi, 4
	lea rsi, [rbp - 88]
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	mov rax, qword ptr [rbp - 88]
	mov r12b, 1
	mulx rcx, rcx, qword ptr [rbp - 80]
	sub rax, qword ptr [rbp - 72]
	imul rax, rax, 1000
	shr rcx, 18
	sub rcx, qword ptr [rbp - 64]
	add rax, rcx
	cmp rax, 14999
	ja .Ld7f3a
	cmp dword ptr [r14], 0
	js .Ld7f2e
	mov esi, r15d
	add rsi, qword ptr [rbp - 48]
	mov edi, dword ptr [r14]
	mov eax, r13d
	sub eax, r15d
	movsxd rdx, eax
	call qword ptr [rip + data_4df0b60]
	inc dword ptr [r14 + 8]
	mov dword ptr [r14 + 16], eax
	test eax, eax
	jle .Ld7f3a
	add dword ptr [r14 + 12], eax
	add r15d, eax
	cmp r15d, r13d
	jl .Ld7e20
	xor r12d, r12d
	jmp .Ld7f3a
.Ld7eb3:
	lea rcx, [rip + aHttpLibraryNot]
	jmp .Ld7ec3
.Ld7ebc:
	lea rcx, [rip + aNetwork]
.Ld7ec3:
	mov r8d, dword ptr [r14 + 41016]
	cmp r8d, 2151886943
	jg .Ld7eff
	lea edx, [r8 + 2143088541]
	cmp edx, 29
	ja .Ld7fe1
	lea rsi, [rip + jpt_D7EF1]
	movsxd rdx, dword ptr [rsi + 4*rdx]
	add rdx, rsi
	jmp rdx
	lea r9, [rip + aNetwork]
	jmp .Ld801c
.Ld7eff:
	cmp r8d, 2151895136
	jg .Ld7f87
	cmp r8d, 2151886944
	je .Ld7fcf
	cmp r8d, 2151895136
	jne .Ld7fe1
	lea r9, [rip + aHttpsCertifica]
	jmp .Ld801c
.Ld7f2e:
	inc dword ptr [r14 + 8]
	mov dword ptr [r14 + 16], 4294967295
.Ld7f3a:
	mov edi, dword ptr [r14]
	mov dword ptr [r14], 4294967295
	test edi, edi
	js .Ld7f58
	call qword ptr [rip + data_4df0b70]
	mov edi, dword ptr [r14 + 4]
	call qword ptr [rip + http_delete_connection_v1003]
.Ld7f58:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
	test r15d, r15d
	setg al
	test al, r12b
	je .Ld7f78
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rbx], r15d
	jmp .Ld8075
.Ld7f78:
	mov rdi, qword ptr [rbp - 48]
	call qword ptr [rip + free_ptr]
	jmp .Ld8073
.Ld7f87:
	cmp r8d, 2151895137
	je .Ld7fd8
	cmp r8d, 2157309964
	jne .Ld7fe1
	lea r9, [rip + aSslUnknownCa]
	jmp .Ld801c
	lea r9, [rip + aTimeout]
	jmp .Ld801c
	lea r9, [rip + aAborted]
	jmp .Ld801c
	lea r9, [rip + aBadResponse]
	jmp .Ld801c
	lea r9, [rip + aSsl]
	jmp .Ld801c
	lea r9, [rip + aResponseHeader]
	jmp .Ld801c
.Ld7fcf:
	lea r9, [rip + aInvalidUrl]
	jmp .Ld801c
.Ld7fd8:
	lea r9, [rip + aHttpsHandshake]
	jmp .Ld801c
.Ld7fe1:
	mov esi, r8d
	mov edx, r8d
	lea r9, [rip + aSsl]
	lea rdi, [rip + text_a796d4]
	and esi, 4294901760
	and edx, 4294963200
	cmp esi, 2157248512
	cmove rdi, r9
	cmp edx, 2151899136
	lea r9, [rip + aDns]
	cmovne r9, rdi
.Ld801c:
	cmp dword ptr [r14 + 41012], 0
	mov r10d, dword ptr [r14 + 40992]
	mov ebx, dword ptr [r12]
	lea rdx, [rip + byte_a816a4]
	lea r11, [rip + aOurRootsTruste]
	cmove r11, rdx
	sub rsp, 8
	mov esi, eax
	lea rdi, [rip + aVi2getherAvata_1]
	mov rdx, r13
	xor eax, eax
	push rbx
	push r11
	push r10
	call log_printf_7eef0
	add rsp, 32
.Ld8061:
	mov rbx, qword ptr [rip + free_ptr]
	mov rdi, qword ptr [rbp - 48]
.Ld806c:
	call rbx
	mov rdi, r14
	call rbx
.Ld8073:
	xor eax, eax
.Ld8075:
	add rsp, 8248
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
	.size download_url_body, . - download_url_body
.endif

// Opens a web request with certificate checks and follows redirects.
.ifndef FROM_C_open_http_request_d8090
	.section .text.open_http_request_d8090,"ax",@progbits
	.globl open_http_request_d8090
	.type open_http_request_d8090,@function
open_http_request_d8090:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 376
	mov qword ptr [rbp - 96], r8
	mov dword ptr [rdi], 4294967295
	mov dword ptr [rcx], 0
	mov r15, rcx
	mov r12, rdx
	mov r14, rsi
	mov rbx, rdi
	mov dword ptr [rdi + 41016], 0
	call init_web_libraries_b1990
	test eax, eax
	je .Ld8659
	mov qword ptr [rbp - 128], r15
	cmp r12, r14
	je .Ld80fa
	lea rdx, [rip + aS]
	mov esi, 8192
	mov rdi, r12
	mov rcx, r14
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
.Ld80fa:
	lea rcx, [r12 + 1]
	lea rsi, [rbx + 32800]
	lea r14, [rbx + 40992]
	lea rax, [r12 + 8]
	lea r13, [rbx + 24608]
	lea r15, [rbx + 32]
	xor edx, edx
	mov qword ptr [rbp - 152], rbx
	mov qword ptr [rbp - 56], r12
	mov qword ptr [rbp - 144], rcx
	mov rcx, qword ptr [rip + strncasecmp_ptr]
	mov qword ptr [rbp - 120], rsi
	lea rsi, [rip + aHttps_0]
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 104], r14
	mov qword ptr [rbp - 136], r13
.Ld8152:
	mov dword ptr [rbp - 108], edx
	mov edx, 6
	mov rdi, r12
	call rcx
	test eax, eax
	mov dword ptr [rbp - 60], eax
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 48], 0
	mov qword ptr [r14 + 16], 0
	sete al
	vmovups xmmword ptr [r14], xmm0
	mov dword ptr [rbp - 44], eax
	jmp .Ld81b9
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld8190:
	mov rax, qword ptr [rbp - 104]
	mov r12, qword ptr [rbp - 56]
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 44], 0
	vmovups xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
	mov dword ptr [rbx + 41012], 1
.Ld81b9:
	movzx r12d, byte ptr [r12]
	test r12b, r12b
	je .Ld8260
	mov rbx, qword ptr [rbp - 144]
	xor r13d, r13d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld81e0:
	movzx r14d, r12b
	lea eax, [r14 - 127]
	cmp al, -94
	jb .Ld8206
	mov edx, 10
	lea rdi, [rip + http_text_a8e298]
	mov esi, r14d
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	je .Ld824d
.Ld8206:
	mov eax, r14d
	mov byte ptr [r15 + r13], 37
	lea rcx, [rip + a0123456789abcd_1]
	and r14d, 15
	shr eax, 4
	movzx eax, byte ptr [rax + rcx]
	mov byte ptr [r15 + r13 + 1], al
	movzx eax, byte ptr [r14 + rcx]
	mov byte ptr [r15 + r13 + 2], al
	add r13, 3
.Ld8233:
	movzx r12d, byte ptr [rbx]
	test r12b, r12b
	je .Ld8263
	lea rax, [r13 + 4]
	inc rbx
	cmp rax, 24576
	jb .Ld81e0
	jmp .Ld8263
.Ld824d:
	mov byte ptr [r15 + r13], r12b
	inc r13
	jmp .Ld8233
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld8260:
	xor r13d, r13d
.Ld8263:
	mov byte ptr [r15 + r13], 0
	mov rsi, r15
	mov edx, 1
	mov edi, dword ptr [rip + http_context_id_v1003]
	call qword ptr [rip + http_data_4df0ae8]
	mov rbx, qword ptr [rbp - 152]
	mov r13d, eax
	test eax, eax
	js .Ld866f
	mov edi, r13d
	xor esi, esi
	mov rdx, r15
	xor ecx, ecx
	call qword ptr [rip + http_create_request_v1003]
	mov r14d, eax
	test eax, eax
	js .Ld8674
	mov edi, r14d
	xor esi, esi
	call qword ptr [rip + http_delete_request_v1003]
	mov rax, qword ptr [rip + http_option_function_b_v1003]
	test rax, rax
	je .Ld82ca
	mov edi, r14d
	mov esi, 8000000
	call rax
.Ld82ca:
	mov rax, qword ptr [rip + http_option_function_c_v1003]
	mov r12, qword ptr [rbp - 104]
	test rax, rax
	je .Ld82e4
	mov edi, r14d
	mov esi, 8000000
	call rax
.Ld82e4:
	mov rax, qword ptr [rip + http_option_function_d_v1003]
	test rax, rax
	je .Ld82fa
	mov edi, r14d
	mov esi, 8000000
	call rax
.Ld82fa:
	mov rax, qword ptr [rip + http_option_function_e_v1003]
	test rax, rax
	je .Ld8310
	mov edi, r14d
	mov esi, 8000000
	call rax
.Ld8310:
	mov rax, qword ptr [rip + http_option_function_a_v1003]
	test rax, rax
	je .Ld8331
	mov edi, r14d
	lea rsi, [rip + aAccept_0]
	lea rdx, [rip + http_text_a9ad65]
	xor ecx, ecx
	call rax
.Ld8331:
	mov edi, 4
	lea rsi, [rbp - 416]
	mov dword ptr [rbx + 4], r13d
	mov dword ptr [rbx], r14d
	mov qword ptr [rbx + 8], 0
	mov dword ptr [rbx + 16], 0
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, qword ptr [rbp - 408]
	imul rax, qword ptr [rbp - 416], 1000000
	movabs rcx, 2361183241434822607
	shr rdx, 3
	mulx rcx, rcx, rcx
	shr rcx, 4
	add rcx, rax
	mov qword ptr [rbx + 24], rcx
	cmp dword ptr [rip + has_certificate_thread_key_v1003], 0
	je .Ld83a1
	mov edi, dword ptr [rip + certificate_thread_key_v1003]
	mov rsi, r12
	call qword ptr [rip + pthread_setspecific_ptr]
.Ld83a1:
	mov rax, qword ptr [rip + http_option_function_i_v1003]
	test rax, rax
	je .Ld84e0
	mov edi, r14d
	lea rsi, [rip + record_certificate_status_b73a0]
	mov rdx, r12
	call rax
	cmp byte ptr [rip + is_http_certificate_rejected_v1003], 0
	jne .Ld83e0
.Ld83c9:
	mov esi, eax
	lea rdi, [rip + aWebCertificate]
	xor eax, eax
	mov byte ptr [rip + is_http_certificate_rejected_v1003], 1
	call log_printf_7eef0
.Ld83e0:
	mov edi, r14d
	xor esi, esi
	xor edx, edx
	call qword ptr [rip + http_send_request_v1003]
	mov dword ptr [rbp - 48], 0
	test eax, eax
	je .Ld84f7
	test byte ptr [rbp - 44], 1
	mov r13d, eax
	je .Ld8695
	mov rax, qword ptr [rbp - 96]
	cmp dword ptr [rax], 0
	jne .Ld8695
	cmp r13d, 2157309964
	je .Ld842a
	cmp dword ptr [r12], 32
	jne .Ld8695
.Ld842a:
	mov r12, qword ptr [rbp - 88]
	lea rsi, [rip + text_a9ab94]
	mov dword ptr [rbp - 44], r14d
	mov r14, r13
	mov rdi, r12
	call qword ptr [rip + strcspn_ptr]
	cmp rax, 255
	mov ecx, 255
	lea r13, [rbp - 416]
	mov esi, 256
	lea rdx, [rip + aS_1]
	mov r8, r12
	cmovae rax, rcx
	mov rdi, r13
	mov ecx, eax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov edi, 4
	lea rsi, [rbp - 80]
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 80], 1000
	mov rdi, r13
	mulx rcx, rcx, qword ptr [rbp - 72]
	shr rcx, 18
	lea rsi, [rax + rcx + 8000]
	call verify_server_certificate_b7410
	test eax, eax
	je .Ld868e
	mov edi, dword ptr [rbx]
	mov dword ptr [rbx], 4294967295
	test edi, edi
	js .Ld8190
	call qword ptr [rip + data_4df0b70]
	mov edi, dword ptr [rbx + 4]
	call qword ptr [rip + http_delete_connection_v1003]
	jmp .Ld8190
	.byte 0x66,0x90
.Ld84e0:
	mov eax, 4294967295
	cmp byte ptr [rip + is_http_certificate_rejected_v1003], 0
	je .Ld83c9
	jmp .Ld83e0
.Ld84f7:
	mov edi, r14d
	lea rsi, [rbp - 48]
	call qword ptr [rip + http_get_status_code_v1003]
	test eax, eax
	jne .Ld88b0
	cmp dword ptr [rbx + 41008], 0
	je .Ld853b
	mov rdi, qword ptr [rbp - 88]
	lea rsi, [rip + http_text_a75783]
	call qword ptr [rip + strcspn_ptr]
	mov rdx, qword ptr [rbp - 56]
	lea esi, [rax + 8]
	lea rdi, [rip + aHttpSCertifica]
	xor eax, eax
	call log_tv_message_947f0
.Ld853b:
	mov rax, qword ptr [rbp - 96]
	cmp dword ptr [rax], 0
	mov r13, qword ptr [rbp - 136]
	jne .Ld869e
	mov eax, dword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 128]
	mov dword ptr [rcx], eax
	lea ecx, [rax - 300]
	cmp eax, 304
	je .Ld88b8
	cmp ecx, 99
	ja .Ld88b8
	mov edi, r14d
	lea rsi, [rbp - 416]
	lea rdx, [rbp - 80]
	mov qword ptr [rbp - 416], 0
	mov qword ptr [rbp - 80], 0
	call qword ptr [rip + http_response_functions_v1003]
	mov rdi, qword ptr [rbp - 416]
	test eax, eax
	sete al
	test rdi, rdi
	setne cl
	and cl, al
	cmp cl, 1
	jne .Ld85b8
	mov rsi, qword ptr [rbp - 80]
	jmp .Ld85c2
.Ld85b8:
	xor esi, esi
	mov qword ptr [rbp - 80], 0
.Ld85c2:
	mov r14, qword ptr [rbp - 120]
	mov r12, qword ptr [rbp - 56]
	mov r8d, 8192
	lea rdx, [rip + aLocation]
	mov rcx, r14
	call find_header_value_b8290
	mov edi, dword ptr [rbx]
	mov dword ptr [rbx], 4294967295
	test edi, edi
	js .Ld85fa
	call qword ptr [rip + data_4df0b70]
	mov edi, dword ptr [rbx + 4]
	call qword ptr [rip + http_delete_connection_v1003]
.Ld85fa:
	cmp byte ptr [r14], 0
	mov rsi, r14
	mov r14d, dword ptr [rbp - 108]
	je .Ld88df
	mov rdi, r12
	mov rdx, r13
	call resolve_redirect_url
	test eax, eax
	jne .Ld88df
	mov edx, 8192
	mov rdi, r12
	mov rsi, r13
	call qword ptr [rip + memcpy_ptr]
	mov edx, r14d
	mov r14, qword ptr [rbp - 104]
	mov rcx, qword ptr [rip + strncasecmp_ptr]
	mov eax, 2
	lea rsi, [rip + aHttps_0]
	inc edx
	cmp edx, 7
	jne .Ld8152
	jmp .Ld88e4
.Ld8659:
	mov eax, dword ptr [rip + http_version_setting_v1003]
	mov dword ptr [rbx + 41016], eax
	mov eax, 1
	jmp .Ld88e4
.Ld866f:
	mov r14d, r13d
	jmp .Ld867d
.Ld8674:
	mov edi, r13d
	call qword ptr [rip + http_delete_connection_v1003]
.Ld867d:
	mov dword ptr [rbx + 41016], r14d
	mov eax, 4
	jmp .Ld88e4
.Ld868e:
	mov r13, r14
	mov r14d, dword ptr [rbp - 44]
.Ld8695:
	mov rax, qword ptr [rbp - 96]
	cmp dword ptr [rax], 0
	je .Ld86cc
.Ld869e:
	mov edi, dword ptr [rbx]
	mov eax, 4294967196
	mov dword ptr [rbx], 4294967295
	test edi, edi
	js .Ld88e4
	call qword ptr [rip + data_4df0b70]
	mov edi, dword ptr [rbx + 4]
	call qword ptr [rip + http_delete_connection_v1003]
	mov eax, 4294967196
	jmp .Ld88e4
.Ld86cc:
	cmp dword ptr [rbp - 60], 0
	mov rax, qword ptr [rip + http_certificate_hook_v1003]
	mov r15d, 1
	mov dword ptr [rbp - 416], 0
	mov dword ptr [rbp - 80], 0
	sete cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .Ld8711
	lea rsi, [rbp - 416]
	lea rdx, [rbp - 80]
	mov edi, r14d
	call rax
	mov r15d, eax
.Ld8711:
	mov edi, dword ptr [rbx]
	mov dword ptr [rbx], 4294967295
	test edi, edi
	js .Ld872c
	call qword ptr [rip + data_4df0b70]
	mov edi, dword ptr [rbx + 4]
	call qword ptr [rip + http_delete_connection_v1003]
.Ld872c:
	mov rdi, qword ptr [rbp - 88]
	lea rsi, [rip + http_text_a75783]
	mov dword ptr [rbx + 41016], r13d
	call qword ptr [rip + strcspn_ptr]
	add eax, 8
	cmp r13d, 2151886943
	jg .Ld877c
	lea ecx, [r13 + 2143088541]
	cmp ecx, 29
	ja .Ld87fd
	lea rdx, [rip + jpt_D876E]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	lea r8, [rip + aNetwork]
	jmp .Ld8838
.Ld877c:
	cmp r13d, 2151895136
	jg .Ld87a3
	cmp r13d, 2151886944
	je .Ld87eb
	cmp r13d, 2151895136
	jne .Ld87fd
	lea r8, [rip + aHttpsCertifica]
	jmp .Ld8838
.Ld87a3:
	cmp r13d, 2151895137
	je .Ld87f4
	cmp r13d, 2157309964
	jne .Ld87fd
	lea r8, [rip + aSslUnknownCa]
	jmp .Ld8838
	lea r8, [rip + aTimeout]
	jmp .Ld8838
	lea r8, [rip + aAborted]
	jmp .Ld8838
	lea r8, [rip + aBadResponse]
	jmp .Ld8838
	lea r8, [rip + aSsl]
	jmp .Ld8838
	lea r8, [rip + aResponseHeader]
	jmp .Ld8838
.Ld87eb:
	lea r8, [rip + aInvalidUrl]
	jmp .Ld8838
.Ld87f4:
	lea r8, [rip + aHttpsHandshake]
	jmp .Ld8838
.Ld87fd:
	mov edx, r13d
	mov ecx, r13d
	lea rdi, [rip + aSsl]
	lea rsi, [rip + text_a796d4]
	lea r8, [rip + aDns]
	and edx, 4294901760
	and ecx, 4294963200
	cmp edx, 2157248512
	cmove rsi, rdi
	cmp ecx, 2151899136
	cmovne r8, rsi
.Ld8838:
	mov r11d, dword ptr [rbx + 40992]
	mov ebx, dword ptr [rbx + 41004]
	mov r9d, dword ptr [rbp - 416]
	mov r10d, dword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 56]
	mov esi, eax
	xor eax, eax
	lea rdi, [rip + aHttpS0xXSSslEr]
	mov ecx, r13d
	push rbx
	push r11
	push r15
	push r10
	call log_tv_message_947f0
	add rsp, 32
	cmp dword ptr [rbp - 60], 0
	mov eax, 1
	jne .Ld88e4
	mov eax, 3
	lea ecx, [r13 + 2143072160]
	cmp ecx, 2
	jb .Ld88e4
	cmp r13d, 2157309964
	je .Ld88e4
	and r13d, 4294901760
	xor eax, eax
	cmp r13d, 2157248512
	sete al
	lea eax, [rax + rax + 1]
	jmp .Ld88e4
.Ld88b0:
	mov r13d, eax
	jmp .Ld8695
.Ld88b8:
	xor eax, eax
	cmp ecx, -101
	ja .Ld88e4
	mov edi, dword ptr [rbx]
	mov eax, 2
	mov dword ptr [rbx], 4294967295
	test edi, edi
	js .Ld88e4
	call qword ptr [rip + data_4df0b70]
	mov edi, dword ptr [rbx + 4]
	call qword ptr [rip + http_delete_connection_v1003]
.Ld88df:
	mov eax, 2
.Ld88e4:
	add rsp, 376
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
	.size open_http_request_d8090, . - open_http_request_d8090
.endif

// Turns a redirect location, absolute or relative, into a full address.
.ifndef FROM_C_resolve_redirect_url
	.section .text.resolve_redirect_url,"ax",@progbits
	.globl resolve_redirect_url
	.type resolve_redirect_url,@function
resolve_redirect_url:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rdx
	mov r14, rsi
	mov r13, rdi
	jmp .Ld8923
	.byte 0x0f,0x1f,0x40,0x00
.Ld8920:
	inc r14
.Ld8923:
	movzx r12d, byte ptr [r14]
	cmp r12d, 32
	je .Ld8920
	cmp r12d, 9
	je .Ld8920
	mov rdi, r14
	call qword ptr [rip + strlen_ptr]
	test rax, rax
	je .Ld895d
	mov r15, rax
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld8950:
	cmp byte ptr [r14 + r15 - 1], 32
	ja .Ld8960
	dec r15
	jne .Ld8950
.Ld895d:
	xor r15d, r15d
.Ld8960:
	lea rsi, [rip + aHttp]
	mov edx, 7
	mov rdi, r14
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .Ld89ec
	lea rsi, [rip + aHttps]
	mov edx, 8
	mov rdi, r14
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .Ld89ec
	lea rsi, [rip + text_a987b6]
	mov rdi, r13
	call qword ptr [rip + strstr_ptr]
	mov rcx, rax
	mov eax, 4294967295
	mov qword ptr [rbp - 48], rcx
	test rcx, rcx
	je .Ld8a10
	lea rsi, [rip + aHttp]
	mov edx, 7
	mov rdi, r13
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .Ld8a1f
	lea rsi, [rip + aHttps]
	mov edx, 8
	mov rdi, r13
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .Ld8a1f
	mov eax, 4294967295
	jmp .Ld8a10
.Ld89ec:
	mov eax, 4294967295
	cmp r15, 8191
	ja .Ld8a10
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbx + r15], 0
.Ld8a0e:
	xor eax, eax
.Ld8a10:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ld8a1f:
	mov qword ptr [rbp - 72], rbx
	mov rbx, qword ptr [rbp - 48]
	mov qword ptr [rbp - 56], r13
	mov r13, qword ptr [rip + strcspn_ptr]
	lea rsi, [rip + text_aa71e0]
	lea rdi, [rbx + 3]
	call r13
	lea rbx, [rbx + rax + 3]
	lea rsi, [rip + text_aa71e4]
	mov qword ptr [rbp - 64], rax
	mov rdi, rbx
	call r13
	cmp r12d, 47
	je .Ld8a80
	mov rcx, rax
	lea rdx, [rbx + rax]
	mov eax, 4294967295
	cmp r12d, 63
	jne .Ld8aa2
	mov rsi, qword ptr [rbp - 56]
	xor r12d, r12d
	sub rdx, rsi
	mov r13, rdx
	.byte 0xe9,0x7e,0x00,0x00,0x00
.Ld8a80:
	cmp byte ptr [r14 + 1], 47
	mov eax, 4294967295
	jne .Ld8af1
	mov rsi, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 48]
	xor r12d, r12d
	sub rcx, rsi
	inc rcx
	mov r13, rcx
	jmp .Ld8afe
.Ld8aa2:
	mov rsi, -3
	sub rsi, rcx
	.byte 0x0f,0x1f,0x40,0x00
.Ld8ab0:
	mov rcx, rsi
	cmp rdx, rbx
	jbe .Ld8ac6
	cmp byte ptr [rdx - 1], 47
	lea rdx, [rdx - 1]
	lea rsi, [rcx + 1]
	jne .Ld8ab0
.Ld8ac6:
	mov r13, qword ptr [rbp - 64]
	add r13, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	or r12d, 16
	sub r13, rsi
	sub r13, rcx
	cmp r12d, 63
	je .Ld8aec
	cmp rcx, -3
	je .Ld8ca1
.Ld8aec:
	xor r12d, r12d
	jmp .Ld8afe
.Ld8af1:
	mov rsi, qword ptr [rbp - 56]
	xor r12d, r12d
	sub rbx, rsi
	mov r13, rbx
.Ld8afe:
	mov rbx, qword ptr [rbp - 72]
	movzx ecx, r12b
	add rcx, r15
	add rcx, r13
	cmp rcx, 8191
	ja .Ld8a10
	mov rdi, rbx
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	test r12b, r12b
	je .Ld8b32
	mov byte ptr [rbx + r13], 47
	inc r13
.Ld8b32:
	add r13, rbx
	mov rsi, r14
	mov rdx, r15
	mov rdi, r13
	call qword ptr [rip + memcpy_ptr]
	lea rsi, [rip + text_a987b6]
	mov rdi, rbx
	mov byte ptr [r15 + r13], 0
	call qword ptr [rip + strstr_ptr]
	lea rdi, [rax + 3]
	lea rsi, [rip + text_aa71e0]
	mov rbx, rax
	call qword ptr [rip + strcspn_ptr]
	mov rcx, rax
	xor eax, eax
	cmp byte ptr [rbx + rcx + 3], 47
	jne .Ld8a10
	lea rbx, [rbx + rcx + 3]
	lea rsi, [rip + text_aa71e4]
	mov rdi, rbx
	call qword ptr [rip + strcspn_ptr]
	lea r14, [rbx + rax]
	mov r12, rax
	mov rdi, r14
	call qword ptr [rip + strlen_ptr]
	test r12, r12
	je .Ld8c81
	mov r13, rbx
	mov r12, rbx
	mov qword ptr [rbp - 48], rax
	jmp .Ld8bd8
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld8bc0:
	mov rdi, r12
	mov rdx, r15
	call qword ptr [rip + memmove_ptr]
	add r12, r15
.Ld8bcf:
	cmp r13, r14
	jae .Ld8c78
.Ld8bd8:
	lea rax, [r13 + 1]
	mov rsi, r13
	mov r13, rax
	cmp rax, r14
	jae .Ld8bff
	mov r13, rax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Ld8bf0:
	cmp byte ptr [r13], 47
	je .Ld8bff
	inc r13
	cmp r13, r14
	jb .Ld8bf0
.Ld8bff:
	mov r15, r13
	sub r15, rsi
	cmp r15, 3
	je .Ld8c30
	cmp r15, 2
	jne .Ld8bc0
	cmp byte ptr [rax], 46
	jne .Ld8bc0
	cmp r13, r14
	jne .Ld8bcf
	mov byte ptr [r12], 47
	inc r12
	jmp .Ld8bcf
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ld8c30:
	cmp byte ptr [rax], 46
	jne .Ld8bc0
	cmp byte ptr [rsi + 2], 46
	jne .Ld8bc0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Ld8c40:
	cmp r12, rbx
	jbe .Ld8c62
	cmp byte ptr [r12 - 1], 47
	lea rax, [r12 - 1]
	mov r12, rax
	jne .Ld8c40
	cmp r13, r14
	je .Ld8c6a
.Ld8c5a:
	mov r12, rax
	jmp .Ld8bcf
.Ld8c62:
	mov rax, r12
	cmp r13, r14
	jne .Ld8c5a
.Ld8c6a:
	mov byte ptr [rax], 47
	inc rax
	mov r12, rax
	jmp .Ld8bcf
.Ld8c78:
	mov rax, qword ptr [rbp - 48]
	cmp r12, rbx
	jne .Ld8c8a
.Ld8c81:
	mov byte ptr [rbx], 47
	inc rbx
	mov r12, rbx
.Ld8c8a:
	inc rax
	mov rdi, r12
	mov rsi, r14
	mov rdx, rax
	call qword ptr [rip + memmove_ptr]
	jmp .Ld8a0e
.Ld8ca1:
	mov r13, rbx
	sub r13, rsi
	cmp byte ptr [rbx], 47
	setne r12b
	jmp .Ld8afe
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size resolve_redirect_url, . - resolve_redirect_url
.endif
