// The exact code of modhost/windows_network.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Returns a placeholder connection handle and logs the server.
.ifndef FROM_C_WinHttpConnect
	.section .text.WinHttpConnect,"ax",@progbits
	.globl WinHttpConnect
	.type WinHttpConnect,@function
WinHttpConnect:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 488
	movaps xmmword ptr [rbp - 64], xmm15
	movaps xmmword ptr [rbp - 80], xmm14
	movaps xmmword ptr [rbp - 96], xmm13
	movaps xmmword ptr [rbp - 112], xmm12
	movaps xmmword ptr [rbp - 128], xmm11
	movaps xmmword ptr [rbp - 144], xmm10
	movaps xmmword ptr [rbp - 160], xmm9
	movaps xmmword ptr [rbp - 176], xmm8
	movaps xmmword ptr [rbp - 192], xmm7
	movaps xmmword ptr [rbp - 208], xmm6
	test rcx, rcx
	je .Ldcd94
	lea rbx, [rbp - 328]
	mov rdi, rbx
	mov rsi, rdx
	call convert_wide_name_for_log
	lea rdx, [rip + aNetworkS]
	xor r15d, r15d
	lea r14, [rbp - 528]
	mov esi, 200
	mov rdi, r14
	mov rcx, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, r14
	call log_refused_action_once
	lea rbx, [rip + windows_network_data_3e1ce4]
	jmp .Ldcd9c
.Ldcd94:
	mov r15d, 6
	xor ebx, ebx
.Ldcd9c:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r15d
	mov rax, rbx
	movaps xmm6, xmmword ptr [rbp - 208]
	movaps xmm7, xmmword ptr [rbp - 192]
	movaps xmm8, xmmword ptr [rbp - 176]
	movaps xmm9, xmmword ptr [rbp - 160]
	movaps xmm10, xmmword ptr [rbp - 144]
	movaps xmm11, xmmword ptr [rbp - 128]
	movaps xmm12, xmmword ptr [rbp - 112]
	movaps xmm13, xmmword ptr [rbp - 96]
	movaps xmm14, xmmword ptr [rbp - 80]
	movaps xmm15, xmmword ptr [rbp - 64]
	add rsp, 488
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	lea rax, [rip + fail_internet_cannot_connect]
	jmp inside_434d7
	lea rax, [rip + return_true_internet_stub]
	jmp inside_434d7
	lea rax, [rip + return_zero_network_stub]
	jmp inside_434d7
	lea rax, [rip + fail_internet_read]
	jmp inside_434d7
	.size WinHttpConnect, . - WinHttpConnect
.endif

// Returns a placeholder connection handle and logs the server.
.ifndef FROM_C_InternetConnectA
	.section .text.InternetConnectA,"ax",@progbits
	.globl InternetConnectA
	.type InternetConnectA,@function
InternetConnectA:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 504
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 224], xmm0
	movaps xmmword ptr [rbp - 240], xmm0
	movaps xmmword ptr [rbp - 256], xmm0
	movaps xmmword ptr [rbp - 272], xmm0
	movaps xmmword ptr [rbp - 288], xmm0
	movaps xmmword ptr [rbp - 304], xmm0
	movaps xmmword ptr [rbp - 320], xmm0
	mov qword ptr [rbp - 208], 0
	cmp rdx, 65536
	jb .Ldced9
	mov rcx, rdx
	lea rdx, [rip + a110s]
	lea rdi, [rbp - 320]
	mov esi, 120
	xor eax, eax
	call measure_text_length_import
.Ldced9:
	lea rdx, [rip + aNetworkS]
	lea rbx, [rbp - 520]
	lea rcx, [rbp - 320]
	mov esi, 200
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, rbx
	call log_refused_action_once
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	lea rax, [rip + windows_network_data_3e1ce4]
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 504
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size InternetConnectA, . - InternetConnectA
.endif

// Returns a placeholder connection handle and logs the server.
.ifndef FROM_C_InternetConnectW
	.section .text.InternetConnectW,"ax",@progbits
	.globl InternetConnectW
	.type InternetConnectW,@function
InternetConnectW:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 480
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	lea rbx, [rbp - 312]
	mov rdi, rbx
	mov rsi, rdx
	call convert_wide_name_for_log
	lea rdx, [rip + aNetworkS]
	lea r14, [rbp - 512]
	mov esi, 200
	mov rdi, r14
	mov rcx, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, r14
	call log_refused_action_once
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	lea rax, [rip + windows_network_data_3e1ce4]
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 480
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	.size InternetConnectW, . - InternetConnectW
.endif

// Fails to open an address with cannot connect and logs it.
.ifndef FROM_C_InternetOpenUrlA
	.section .text.InternetOpenUrlA,"ax",@progbits
	.globl InternetOpenUrlA
	.type InternetOpenUrlA,@function
InternetOpenUrlA:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 504
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 224], xmm0
	movaps xmmword ptr [rbp - 240], xmm0
	movaps xmmword ptr [rbp - 256], xmm0
	movaps xmmword ptr [rbp - 272], xmm0
	movaps xmmword ptr [rbp - 288], xmm0
	movaps xmmword ptr [rbp - 304], xmm0
	movaps xmmword ptr [rbp - 320], xmm0
	mov qword ptr [rbp - 208], 0
	cmp rdx, 65536
	jb .Ldd100
	mov rcx, rdx
	lea rdx, [rip + a110s]
	lea rdi, [rbp - 320]
	mov esi, 120
	xor eax, eax
	call measure_text_length_import
.Ldd100:
	lea rdx, [rip + aNetworkS]
	lea rbx, [rbp - 520]
	lea rcx, [rbp - 320]
	mov esi, 200
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, rbx
	call log_refused_action_once
	call get_current_thread_block
	mov dword ptr [rax + 7820], 12029
	xor eax, eax
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 504
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size InternetOpenUrlA, . - InternetOpenUrlA
.endif

// Fails to open an address with cannot connect and logs it.
.ifndef FROM_C_InternetOpenUrlW
	.section .text.InternetOpenUrlW,"ax",@progbits
	.globl InternetOpenUrlW
	.type InternetOpenUrlW,@function
InternetOpenUrlW:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 480
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	lea rbx, [rbp - 312]
	mov rdi, rbx
	mov rsi, rdx
	call convert_wide_name_for_log
	lea rdx, [rip + aNetworkS]
	lea r14, [rbp - 512]
	mov esi, 200
	mov rdi, r14
	mov rcx, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, r14
	call log_refused_action_once
	call get_current_thread_block
	mov dword ptr [rax + 7820], 12029
	xor eax, eax
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 480
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	lea rax, [rip + report_no_network_data]
	jmp inside_434d7
	.size InternetOpenUrlW, . - InternetOpenUrlW
.endif

// Fails a download and logs the address.
.ifndef FROM_C_URLDownloadToFileA
	.section .text.URLDownloadToFileA,"ax",@progbits
	.globl URLDownloadToFileA
	.type URLDownloadToFileA,@function
URLDownloadToFileA:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 504
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 224], xmm0
	movaps xmmword ptr [rbp - 240], xmm0
	movaps xmmword ptr [rbp - 256], xmm0
	movaps xmmword ptr [rbp - 272], xmm0
	movaps xmmword ptr [rbp - 288], xmm0
	movaps xmmword ptr [rbp - 304], xmm0
	movaps xmmword ptr [rbp - 320], xmm0
	mov qword ptr [rbp - 208], 0
	cmp rdx, 65536
	jb .Ldd329
	mov rcx, rdx
	lea rdx, [rip + a110s]
	lea rdi, [rbp - 320]
	mov esi, 120
	xor eax, eax
	call measure_text_length_import
.Ldd329:
	lea rdx, [rip + aNetworkS]
	lea rbx, [rbp - 520]
	lea rcx, [rbp - 320]
	mov esi, 200
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, rbx
	call log_refused_action_once
	mov eax, 2148270084
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 504
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size URLDownloadToFileA, . - URLDownloadToFileA
.endif

// Fails a download and logs the address.
.ifndef FROM_C_URLDownloadToFileW
	.section .text.URLDownloadToFileW,"ax",@progbits
	.globl URLDownloadToFileW
	.type URLDownloadToFileW,@function
URLDownloadToFileW:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 480
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	lea rbx, [rbp - 312]
	mov rdi, rbx
	mov rsi, rdx
	call convert_wide_name_for_log
	lea rdx, [rip + aNetworkS]
	lea r14, [rbp - 512]
	mov esi, 200
	mov rdi, r14
	mov rcx, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, r14
	call log_refused_action_once
	mov eax, 2148270084
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 480
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	int3
	test rdx, rdx
	je inside_dd53d
	.size URLDownloadToFileW, . - URLDownloadToFileW
.endif

// WSAStartup: stores the version and succeeds.
.ifndef FROM_C_start_winsock
	.section .text.start_winsock,"ax",@progbits
	.globl start_winsock
	.type start_winsock,@function
start_winsock:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 160
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov rbx, rdx
	mov r14d, ecx
	mov edx, 408
	mov rdi, rbx
	xor esi, esi
	call memset
	mov word ptr [rbx], r14w
	mov word ptr [rbx + 2], 514
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	.globl inside_dd53d
inside_dd53d:
	xor eax, eax
	ret
	.size start_winsock, . - start_winsock
.endif

// Refuses to create a socket with access denied.
.ifndef FROM_C_socket
	.section .text.socket,"ax",@progbits
	.globl socket
	.type socket,@function
socket:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	mov rsi, qword ptr [rbp + 8]
	lea rdi, [rip + aNetworkASocket]
	call log_refused_action_once
	call get_current_thread_block
	mov dword ptr [rax + 7820], 10013
	mov rax, -1
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size socket, . - socket
.endif

// Refuses to create a socket with access denied.
.ifndef FROM_C_WSASocketW
	.section .text.WSASocketW,"ax",@progbits
	.globl WSASocketW
	.type WSASocketW,@function
WSASocketW:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	mov rsi, qword ptr [rbp + 8]
	lea rdi, [rip + aNetworkASocket]
	call log_refused_action_once
	call get_current_thread_block
	mov dword ptr [rax + 7820], 10013
	mov rax, -1
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	lea rax, [rip + fail_socket_access]
	jmp inside_434d7
	test r9, r9
	.byte 0x74,0x07
	mov qword ptr [r9], 0
	.size WSASocketW, . - WSASocketW
.endif

// Fails a narrow name lookup with host not found.
.ifndef FROM_C_resolve_address_info_ansi
	.section .text.resolve_address_info_ansi,"ax",@progbits
	.globl resolve_address_info_ansi
	.type resolve_address_info_ansi,@function
resolve_address_info_ansi:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 504
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 224], xmm0
	movaps xmmword ptr [rbp - 240], xmm0
	movaps xmmword ptr [rbp - 256], xmm0
	movaps xmmword ptr [rbp - 272], xmm0
	movaps xmmword ptr [rbp - 288], xmm0
	movaps xmmword ptr [rbp - 304], xmm0
	movaps xmmword ptr [rbp - 320], xmm0
	mov qword ptr [rbp - 208], 0
	cmp rcx, 65536
	jb .Ldd764
	lea rdx, [rip + a110s]
	lea rdi, [rbp - 320]
	mov esi, 120
	xor eax, eax
	call measure_text_length_import
.Ldd764:
	lea rdx, [rip + aNetworkS]
	lea rbx, [rbp - 520]
	lea rcx, [rbp - 320]
	mov esi, 200
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, rbx
	call log_refused_action_once
	call get_current_thread_block
	mov dword ptr [rax + 7820], 11001
	mov eax, 11001
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 504
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	test r9, r9
	.byte 0x74,0x07
	mov qword ptr [r9], 0
	.size resolve_address_info_ansi, . - resolve_address_info_ansi
.endif

// Fails a wide name lookup with host not found.
.ifndef FROM_C_resolve_address_info_wide
	.section .text.resolve_address_info_wide,"ax",@progbits
	.globl resolve_address_info_wide
	.type resolve_address_info_wide,@function
resolve_address_info_wide:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 480
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	lea rbx, [rbp - 312]
	mov rdi, rbx
	mov rsi, rcx
	call convert_wide_name_for_log
	lea rdx, [rip + aNetworkS]
	lea r14, [rbp - 512]
	mov esi, 200
	mov rdi, r14
	mov rcx, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, r14
	call log_refused_action_once
	call get_current_thread_block
	mov dword ptr [rax + 7820], 11001
	mov eax, 11001
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 480
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	lea rax, [rip + clean_up_network_stub]
	jmp inside_434d7
	.size resolve_address_info_wide, . - resolve_address_info_wide
.endif

// Fails a host lookup and logs the name.
.ifndef FROM_C_gethostbyname
	.section .text.gethostbyname,"ax",@progbits
	.globl gethostbyname
	.type gethostbyname,@function
gethostbyname:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 504
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 224], xmm0
	movaps xmmword ptr [rbp - 240], xmm0
	movaps xmmword ptr [rbp - 256], xmm0
	movaps xmmword ptr [rbp - 272], xmm0
	movaps xmmword ptr [rbp - 288], xmm0
	movaps xmmword ptr [rbp - 304], xmm0
	movaps xmmword ptr [rbp - 320], xmm0
	mov qword ptr [rbp - 208], 0
	cmp rcx, 65536
	jb .Ldd99c
	lea rdx, [rip + a110s]
	lea rdi, [rbp - 320]
	mov esi, 120
	xor eax, eax
	call measure_text_length_import
.Ldd99c:
	lea rdx, [rip + aNetworkS]
	lea rbx, [rbp - 520]
	lea rcx, [rbp - 320]
	mov esi, 200
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, rbx
	call log_refused_action_once
	call get_current_thread_block
	mov dword ptr [rax + 7820], 11001
	xor eax, eax
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 504
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	int3
	lea rax, [rip + get_host_name]
	jmp inside_434d7
	lea rax, [rip + htonl]
	jmp inside_434d7
	.size gethostbyname, . - gethostbyname
.endif

// Swaps the two bytes of a 16-bit number.
.ifndef FROM_C_htons
	.section .text.htons,"ax",@progbits
	.globl htons
	.type htons,@function
htons:
	push rbp
	mov rbp, rsp
	mov eax, ecx
	rol ax, 8
	pop rbp
	ret
	lea rax, [rip + inet_addr_checked]
	jmp inside_434d7
	.size htons, . - htons
.endif

// Unsure: stub that returns -1.
.ifndef FROM_C_fail_network_call
	.section .text.fail_network_call,"ax",@progbits
	.globl fail_network_call
	.type fail_network_call,@function
fail_network_call:
	push rbp
	mov rbp, rsp
	mov rax, -1
	pop rbp
	ret
	.size fail_network_call, . - fail_network_call
.endif

// Returns a placeholder internet handle.
.ifndef FROM_C_open_internet_session
	.section .text.open_internet_session,"ax",@progbits
	.globl open_internet_session
	.type open_internet_session,@function
open_internet_session:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	lea rax, [rip + windows_network_data_3e1ce4]
	pop rbp
	ret
	.size open_internet_session, . - open_internet_session
.endif

// Sets cannot connect and returns false.
.ifndef FROM_C_fail_internet_cannot_connect
	.section .text.fail_internet_cannot_connect,"ax",@progbits
	.globl fail_internet_cannot_connect
	.type fail_internet_cannot_connect,@function
fail_internet_cannot_connect:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 12029
	xor eax, eax
	pop rbp
	ret
	.size fail_internet_cannot_connect, . - fail_internet_cannot_connect
.endif

// Clears the last error and returns true.
.ifndef FROM_C_return_true_internet_stub
	.section .text.return_true_internet_stub,"ax",@progbits
	.globl return_true_internet_stub
	.type return_true_internet_stub,@function
return_true_internet_stub:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	mov eax, 1
	pop rbp
	ret
	.size return_true_internet_stub, . - return_true_internet_stub
.endif

// Stub that returns zero.
.ifndef FROM_C_return_zero_network_stub
	.section .text.return_zero_network_stub,"ax",@progbits
	.globl return_zero_network_stub
	.type return_zero_network_stub,@function
return_zero_network_stub:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_network_stub, . - return_zero_network_stub
.endif

// Clears the byte count and fails with cannot connect.
.ifndef FROM_C_fail_internet_read
	.section .text.fail_internet_read,"ax",@progbits
	.globl fail_internet_read
	.type fail_internet_read,@function
fail_internet_read:
	test rcx, rcx
	.byte 0x74,0x06
	mov dword ptr [rcx], 0
	.size fail_internet_read, . - fail_internet_read
.endif

// Sets cannot connect and returns false.
.ifndef FROM_C_fail_internet_read_error
	.section .text.fail_internet_read_error,"ax",@progbits
	.globl fail_internet_read_error
	.type fail_internet_read_error,@function
fail_internet_read_error:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 12029
	xor eax, eax
	pop rbp
	ret
	.size fail_internet_read_error, . - fail_internet_read_error
.endif

// Clears an output number and returns zero.
.ifndef FROM_C_report_no_network_data
	.section .text.report_no_network_data,"ax",@progbits
	.globl report_no_network_data
	.type report_no_network_data,@function
report_no_network_data:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Lddd35
	mov dword ptr [rdi], 0
.Lddd35:
	xor eax, eax
	pop rbp
	ret
	.size report_no_network_data, . - report_no_network_data
.endif

// Sets socket access denied and returns -1.
.ifndef FROM_C_fail_socket_access
	.section .text.fail_socket_access,"ax",@progbits
	.globl fail_socket_access
	.type fail_socket_access,@function
fail_socket_access:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 10013
	mov eax, 4294967295
	pop rbp
	ret
	.size fail_socket_access, . - fail_socket_access
.endif

// Empty routine.
.ifndef FROM_C_clean_up_network_stub
	.section .text.clean_up_network_stub,"ax",@progbits
	.globl clean_up_network_stub
	.type clean_up_network_stub,@function
clean_up_network_stub:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.size clean_up_network_stub, . - clean_up_network_stub
.endif

// Returns console as the host name.
.ifndef FROM_C_get_host_name
	.section .text.get_host_name,"ax",@progbits
	.globl get_host_name
	.type get_host_name,@function
get_host_name:
	test rdi, rdi
	.byte 0x74,0x15
	cmp esi, 8
	.byte 0x7c,0x10
	movabs rax, 28548198581563235
	mov qword ptr [rdi], rax
	xor eax, eax
	ret
	.size get_host_name, . - get_host_name
.endif

// Sets a socket error and returns -1.
.ifndef FROM_C_fail_host_name_buffer
	.section .text.fail_host_name_buffer,"ax",@progbits
	.globl fail_host_name_buffer
	.type fail_host_name_buffer,@function
fail_host_name_buffer:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 10013
	mov eax, 4294967295
	pop rbp
	ret
	.size fail_host_name_buffer, . - fail_host_name_buffer
.endif

// Swaps the byte order of a 32-bit number.
.ifndef FROM_C_htonl
	.section .text.htonl,"ax",@progbits
	.globl htonl
	.type htonl,@function
htonl:
	push rbp
	mov rbp, rsp
	mov eax, edi
	bswap eax
	pop rbp
	ret
	.size htonl, . - htonl
.endif

// Parses an address string if the pointer is not null.
.ifndef FROM_C_inet_addr_checked
	.section .text.inet_addr_checked,"ax",@progbits
	.globl inet_addr_checked
	.type inet_addr_checked,@function
inet_addr_checked:
	mov eax, 4294967295
	test rdi, rdi
	je inside_dde4d
	.size inet_addr_checked, . - inet_addr_checked
.endif

// Parses a dotted IPv4 address into a number.
.ifndef FROM_C_parse_ipv4_address
	.section .text.parse_ipv4_address,"ax",@progbits
	.globl parse_ipv4_address
	.type parse_ipv4_address,@function
parse_ipv4_address:
	push rbp
	mov rbp, rsp
	xor ecx, ecx
	mov rdx, rdi
.Ldddae:
	mov sil, byte ptr [rdx]
	add sil, -58
	cmp sil, -10
	jb .Ldde4c
	mov dword ptr [rbp + 4*rcx - 16], 0
	mov sil, byte ptr [rdx]
	lea r8d, [rsi - 48]
	cmp r8b, 9
	ja .Ldde0f
	xor r8d, r8d
.Ldddd7:
	cmp r8d, 255
	ja .Ldde4c
	lea r8d, [r8 + 4*r8]
	add sil, -48
	movzx esi, sil
	lea r8d, [rsi + 2*r8]
	mov dword ptr [rbp + 4*rcx - 16], r8d
	mov sil, byte ptr [rdx + 1]
	inc rdx
	lea r9d, [rsi - 48]
	cmp r9b, 10
	jb .Ldddd7
	cmp r8d, 255
	ja .Ldde4c
.Ldde0f:
	cmp rcx, 2
	ja .Ldde20
	cmp sil, 46
	jne .Ldde4c
	inc rdx
	jmp .Ldde25
.Ldde20:
	test sil, sil
	jne .Ldde4c
.Ldde25:
	inc rcx
	cmp rcx, 4
	jne .Ldddae
	test rdi, rdi
	je .Ldde4c
	mov ecx, dword ptr [rbp - 12]
	mov edx, dword ptr [rbp - 8]
	shl ecx, 8
	or ecx, dword ptr [rbp - 16]
	shl edx, 16
	mov eax, dword ptr [rbp - 4]
	shl eax, 24
	or eax, edx
	or eax, ecx
.Ldde4c:
	pop rbp
	.globl inside_dde4d
inside_dde4d:
	ret
	.size parse_ipv4_address, . - parse_ipv4_address
.endif
