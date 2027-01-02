// The exact code of modhost/web_pages.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Stores the 112-byte table of functions for web pages and resets their state.
.ifndef FROM_C_set_web_page_interfaces
	.section .text.set_web_page_interfaces,"ax",@progbits
	.globl set_web_page_interfaces
	.type set_web_page_interfaces,@function
set_web_page_interfaces:
	push rbp
	mov rbp, rsp
	movups xmm0, xmmword ptr [rdi + 96]
	movups xmmword ptr [rip + web_pages_block_221a70], xmm0
	movups xmm0, xmmword ptr [rdi + 80]
	movups xmmword ptr [rip + web_pages_block_221a60], xmm0
	movups xmm0, xmmword ptr [rdi + 64]
	movups xmmword ptr [rip + web_pages_block_221a50], xmm0
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmm2, xmmword ptr [rdi + 32]
	movups xmm3, xmmword ptr [rdi + 48]
	movups xmmword ptr [rip + web_pages_block_221a40], xmm3
	movups xmmword ptr [rip + web_pages_block_221a30], xmm2
	movups xmmword ptr [rip + web_pages_block_221a20], xmm1
	movups xmmword ptr [rip + web_pages_block_221a10], xmm0
	mov qword ptr [rip + web_pages_long_221a80], 0
	mov qword ptr [rip + web_pages_long_221a88], 0
	mov qword ptr [rip + web_pages_long_221a90], 0
	mov qword ptr [rip + web_pages_long_221a98], 0
	mov dword ptr [rip + web_pages_int_221aa0], 0
	mov dword ptr [rip + web_pages_int_221aa4], 0
	mov byte ptr [rip + web_pages_byte_221aa8], 0
	lea rdi, [rip + aVviiiii]
	mov edx, 512
	xor esi, esi
	pop rbp
	jmp memset
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size set_web_page_interfaces, . - set_web_page_interfaces
.endif

// Checks that the needed function pair exists for the current mode.
.ifndef FROM_C_are_web_page_hooks_available
	.section .text.are_web_page_hooks_available,"ax",@progbits
	.globl are_web_page_hooks_available
	.type are_web_page_hooks_available,@function
are_web_page_hooks_available:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rip + web_pages_block_221a30], 0
	je .L1c022
	cmp qword ptr [rip + web_pages_block_221a20], 0
	setne cl
	cmp qword ptr [rip + web_pages_data_221a28], 0
	jmp .L1c035
.L1c022:
	cmp qword ptr [rip + web_pages_block_221a10], 0
	setne cl
	cmp qword ptr [rip + web_pages_data_221a18], 0
.L1c035:
	setne al
	and al, cl
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size are_web_page_hooks_available, . - are_web_page_hooks_available
.endif

// Stores the handlers and either allocates shared memory or replaces two functions.
.ifndef FROM_C_install_web_page_hooks
	.section .text.install_web_page_hooks,"ax",@progbits
	.globl install_web_page_hooks
	.type install_web_page_hooks,@function
install_web_page_hooks:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	cmp byte ptr [rip + web_pages_block_221a30], 0
	je .L1c0cd
	mov rcx, qword ptr [rip + web_pages_block_221a20]
	xor eax, eax
	test rcx, rcx
	je .L1c1e3
	cmp qword ptr [rip + web_pages_data_221a28], 0
	je .L1c1e3
	mov qword ptr [rip + web_pages_long_221a80], rdi
	mov qword ptr [rip + web_pages_long_221a88], rsi
	cmp qword ptr [rip + web_pages_long_221a90], 0
	je .L1c11e
.L1c094:
	lea rsi, [rip + check_web_frame_object]
	movabs rdi, 972925714940333820
	call add_hook_listener
	test al, al
	je .L1c1e1
	lea rsi, [rip + inside_1cee0]
	movabs rdi, 824501532232113302
	call add_hook_listener
	jmp .L1c1e3
.L1c0cd:
	mov rcx, qword ptr [rip + web_pages_block_221a10]
	xor eax, eax
	test rcx, rcx
	je .L1c1e3
	cmp qword ptr [rip + web_pages_data_221a18], 0
	je .L1c1e3
	mov rbx, rsi
	mov rsi, rdi
	mov rdi, rcx
	call install_hook
	cmp eax, 2
	jne .L1c1e1
	mov rdi, qword ptr [rip + web_pages_data_221a18]
	mov rsi, rbx
	call install_hook
	cmp eax, 2
	sete al
	jmp .L1c1e3
.L1c11e:
	lea rdi, [rip + aMemory]
	mov esi, 1
	call rcx
	mov rbx, rax
	add rax, -65536
	shr rax, 16
	cmp rax, 2147483646
	ja .L1c1e1
	movabs r15, 140737488289792
	lea rdi, [rbp - 40]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov r14, qword ptr [rbp - 40]
	lea rax, [r14 - 65536]
	cmp rax, r15
	jae .L1c1e1
	lea rsi, [r14 + 16]
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov r12, qword ptr [rbp - 40]
	lea rax, [rip + handle_page_memory_message]
	mov qword ptr [rbp - 40], rax
	lea rax, [r12 - 65536]
	cmp rax, r15
	jae .L1c1e1
	add r14, -32
	lea rdi, [rip + aIvvif]
	mov edx, 544
	mov rsi, r14
	call memcpy_import
	lea rdi, [rip + aIiibbbbi]
	lea rsi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov qword ptr [rip + web_pages_long_221a90], r12
	lea rax, [rip + aIibfffb]
	xchg qword ptr [rbx], rax
	jmp .L1c094
.L1c1e1:
	xor eax, eax
.L1c1e3:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size install_web_page_hooks, . - install_web_page_hooks
.endif

// Returns the replacement routine or the original function by mode.
.ifndef FROM_C_get_web_check_routine
	.section .text.get_web_check_routine,"ax",@progbits
	.globl get_web_check_routine
	.type get_web_check_routine,@function
get_web_check_routine:
	cmp byte ptr [rip + web_pages_block_221a30], 0
	je .L1c201
	lea rax, [rip + inside_1c220]
	ret
.L1c201:
	push rbp
	mov rbp, rsp
	mov rdi, qword ptr [rip + web_pages_block_221a10]
	call get_hook_original
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.globl inside_1c220
inside_1c220:
	mov eax, 1
	test rsi, rsi
	je inside_1c50d
	.size get_web_check_routine, . - get_web_check_routine
.endif

// Encodes data as hex in a memory: message and passes it to the page.
.ifndef FROM_C_send_web_memory_message
	.section .text.send_web_memory_message,"ax",@progbits
	.globl send_web_memory_message
	.type send_web_memory_message,@function
send_web_memory_message:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	cmp byte ptr [rdi + 272], 0
	jne .L1c4ff
	mov byte ptr [rbx + 272], 1
	cmp qword ptr [rbx], rsi
	je .L1c4ff
	mov r15d, edx
	mov r13d, 1
	lock
	xadd dword ptr [rip + web_pages_int_221f20], r13d
	and r13d, 3
	shl r13d, 4
	lea rax, [rip + aIiibib]
	lea r12, [rax + r13]
	mov r14d, edx
	cmp dword ptr [r13 + rax + 8], edx
	jae .L1c2c2
	mov qword ptr [rbp - 48], rsi
	mov rdi, r14
	call qword ptr [rip + web_pages_data_221a28]
	test rax, rax
	je .L1c50e
	mov rdi, rax
	lea rax, [rip + aIiibib]
	add rax, r13
	add rax, 8
	mov qword ptr [r12], rdi
	mov dword ptr [rax], r15d
	mov rsi, qword ptr [rbp - 48]
	jmp .L1c2c6
.L1c2c2:
	mov rdi, qword ptr [r12]
.L1c2c6:
	mov rdx, r14
	call memcpy_import
	mov r12, qword ptr [r12]
	lea r14, [rbx + 16]
	lea rsi, [rip + aMemory_0]
	mov edx, 8
	mov rdi, r14
	call memcpy_import
	mov rcx, r12
	shr rcx, 44
	and ecx, 15
	lea rax, [rip + a0123456789abcd]
	movzx ecx, byte ptr [rcx + rax]
	mov byte ptr [rbx + 24], cl
	mov rcx, r12
	shr rcx, 40
	and ecx, 15
	movzx ecx, byte ptr [rcx + rax]
	mov byte ptr [rbx + 25], cl
	mov rcx, r12
	shr rcx, 36
	and ecx, 15
	movzx ecx, byte ptr [rcx + rax]
	mov byte ptr [rbx + 26], cl
	mov rcx, r12
	shr rcx, 32
	and ecx, 15
	movzx ecx, byte ptr [rcx + rax]
	mov byte ptr [rbx + 27], cl
	mov ecx, r12d
	shr ecx, 28
	movzx ecx, byte ptr [rcx + rax]
	mov byte ptr [rbx + 28], cl
	mov ecx, r12d
	shr ecx, 24
	and ecx, 15
	movzx ecx, byte ptr [rcx + rax]
	mov byte ptr [rbx + 29], cl
	mov ecx, r12d
	shr ecx, 20
	and ecx, 15
	movzx ecx, byte ptr [rcx + rax]
	mov byte ptr [rbx + 30], cl
	mov ecx, r12d
	shr ecx, 16
	and ecx, 15
	movzx ecx, byte ptr [rcx + rax]
	mov byte ptr [rbx + 31], cl
	mov ecx, r12d
	shr ecx, 12
	and ecx, 15
	movzx ecx, byte ptr [rcx + rax]
	mov byte ptr [rbx + 32], cl
	mov ecx, r12d
	shr ecx, 8
	and ecx, 15
	movzx ecx, byte ptr [rcx + rax]
	mov byte ptr [rbx + 33], cl
	mov ecx, r12d
	shr ecx, 4
	and ecx, 15
	movzx ecx, byte ptr [rcx + rax]
	mov byte ptr [rbx + 34], cl
	and r12d, 15
	movzx eax, byte ptr [r12 + rax]
	mov byte ptr [rbx + 35], al
	mov byte ptr [rbx + 36], 44
	xor eax, eax
	mov ecx, 3435973837
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1c3c0:
	mov edx, r15d
	imul rdx, rcx
	shr rdx, 35
	lea esi, [rdx + rdx]
	lea esi, [rsi + 4*rsi]
	mov edi, r15d
	sub edi, esi
	or dil, 48
	mov byte ptr [rbp + rax - 60], dil
	inc rax
	cmp r15d, 9
	mov r15d, edx
	ja .L1c3c0
	lea r15, [rbx + 37]
	movsxd rcx, eax
	cmp rax, 32
	jb .L1c4a3
	mov rdx, rax
	and rdx, -32
	sub rcx, rdx
	add r15, rdx
	movsxd rsi, eax
	add rsi, rbp
	add rsi, -76
	xor edi, edi
	pxor xmm0, xmm0
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1c420:
	movdqu xmm1, xmmword ptr [rsi - 16]
	movdqu xmm2, xmmword ptr [rsi]
	movdqa xmm3, xmm2
	punpcklbw xmm3, xmm0
	pshufd xmm3, xmm3, 78
	pshuflw xmm3, xmm3, 27
	pshufhw xmm3, xmm3, 27
	punpckhbw xmm2, xmm0
	pshufd xmm2, xmm2, 78
	pshuflw xmm2, xmm2, 27
	pshufhw xmm2, xmm2, 27
	packuswb xmm2, xmm3
	movdqa xmm3, xmm1
	punpcklbw xmm3, xmm0
	pshufd xmm3, xmm3, 78
	pshuflw xmm3, xmm3, 27
	pshufhw xmm3, xmm3, 27
	punpckhbw xmm1, xmm0
	pshufd xmm1, xmm1, 78
	pshuflw xmm1, xmm1, 27
	pshufhw xmm1, xmm1, 27
	packuswb xmm1, xmm3
	movdqu xmmword ptr [rbx + rdi + 37], xmm2
	movdqu xmmword ptr [rbx + rdi + 53], xmm1
	add rdi, 32
	add rsi, -32
	cmp rdx, rdi
	jne .L1c420
	cmp rax, rdx
	je .L1c4c5
.L1c4a3:
	dec rcx
	mov rax, rcx
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1c4b0:
	movzx edx, byte ptr [rbp + rcx - 60]
	mov byte ptr [r15], dl
	inc r15
	dec rax
	test ecx, ecx
	mov rcx, rax
	jne .L1c4b0
.L1c4c5:
	sub r14, r15
	add r14, 255
	mov rdi, qword ptr [rbx + 8]
	call strlen
	mov rsi, qword ptr [rbx + 8]
	cmp rax, r14
	cmovb r14, rax
	mov rdi, r15
	mov rdx, r14
	call memcpy_import
	mov byte ptr [r15 + r14], 0
	mov byte ptr [rbx + 273], 1
	mov eax, 1
.L1c4ff:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_1c50d
inside_1c50d:
	ret
.L1c50e:
	xor eax, eax
	jmp .L1c4ff
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size send_web_memory_message, . - send_web_memory_message
.endif

// Returns the always-yes routine or the original function by mode.
.ifndef FROM_C_get_web_permission_routine
	.section .text.get_web_permission_routine,"ax",@progbits
	.globl get_web_permission_routine
	.type get_web_permission_routine,@function
get_web_permission_routine:
	cmp byte ptr [rip + web_pages_block_221a30], 0
	je .L1c531
	lea rax, [rip + allow_web_request]
	ret
.L1c531:
	push rbp
	mov rbp, rsp
	mov rdi, qword ptr [rip + web_pages_data_221a18]
	call get_hook_original
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_web_permission_routine, . - get_web_permission_routine
.endif

// Sets the answer to true and returns success.
.ifndef FROM_C_allow_web_request
	.section .text.allow_web_request,"ax",@progbits
	.globl allow_web_request
	.type allow_web_request,@function
allow_web_request:
	push rbp
	mov rbp, rsp
	mov byte ptr [rdi], 1
	mov eax, 1
	pop rbp
	ret
	.byte 0x66,0x90
	.size allow_web_request, . - allow_web_request
.endif

// Sets a flag that a message arrived.
.ifndef FROM_C_mark_web_message_received
	.section .text.mark_web_message_received,"ax",@progbits
	.globl mark_web_message_received
	.type mark_web_message_received,@function
mark_web_message_received:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + web_pages_byte_221cb0], 1
	pop rbp
	ret
	nop dword ptr [rax]
	.size mark_web_message_received, . - mark_web_message_received
.endif

// Walks the game's list of web views and visits each frame with scripts.
.ifndef FROM_C_walk_web_view_frames
	.section .text.walk_web_view_frames,"ax",@progbits
	.globl walk_web_view_frames
	.type walk_web_view_frames,@function
walk_web_view_frames:
	cmp byte ptr [rip + web_pages_block_221a30], 0
	je .L1cbe9
	cmp qword ptr [rip + web_pages_data_221a68], 0
	je .L1cbe9
	mov rax, qword ptr [rip + web_pages_long_221a88]
	test rax, rax
	je .L1cbe9
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1448
	mov rsi, qword ptr [rip + web_pages_data_221a68]
	lea rdi, [rbp - 1488]
	mov edx, 8
	call memcpy_import
	mov rbx, qword ptr [rbp - 1488]
	lea rax, [rbx - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L1cbd8
	movabs r12, 140737488289792
	lea rdi, [rbx + 16]
	mov qword ptr [rbp - 112], rdi
	call qword ptr [rip + web_pages_block_221a70]
	lea rsi, [rbx + 48]
	lea rdi, [rbp - 1488]
	mov edx, 4
	mov qword ptr [rbp - 176], rsi
	call memcpy_import
	mov r14d, dword ptr [rbp - 1488]
	add rbx, 56
	lea rdi, [rbp - 1488]
	mov edx, 8
	mov qword ptr [rbp - 184], rbx
	mov rsi, rbx
	call memcpy_import
	mov qword ptr [rbp - 120], r14
	lea eax, [r14 - 1]
	xor ebx, ebx
	cmp eax, 65535
	ja .L1c8da
	mov rax, qword ptr [rbp - 1488]
	mov qword ptr [rbp - 48], rax
	add rax, -65536
	cmp rax, r12
	jae .L1c8da
	lea r13, [rbp - 96]
	xor ebx, ebx
	xor eax, eax
	jmp .L1c691
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1c680:
	mov rax, qword ptr [rbp - 128]
	inc rax
	cmp rax, qword ptr [rbp - 120]
	je .L1c8da
.L1c691:
	mov qword ptr [rbp - 128], rax
	imul r15, rax, 528
	mov rax, qword ptr [rbp - 48]
	lea rcx, [r15 + rax]
	add rcx, 16
	mov qword ptr [rbp - 104], rcx
	add r15, rax
	xor r14d, r14d
	jmp .L1c6cd
.L1c6b4:
	movabs r12, 140737488289792
	.byte 0x66,0x90
.L1c6c0:
	lea r13, [rbp - 96]
.L1c6c4:
	inc r14
	cmp r14, 16
	je .L1c680
.L1c6cd:
	lea rsi, [r14 + r15]
	mov edx, 1
	mov rdi, r13
	call memcpy_import
	cmp byte ptr [rbp - 96], 0
	js .L1c6c4
	mov rsi, r14
	shl rsi, 5
	add rsi, qword ptr [rbp - 104]
	mov edx, 32
	lea rdi, [rbp - 160]
	call memcpy_import
	mov esi, dword ptr [rbp - 152]
	lea eax, [rsi - 65537]
	cmp eax, 4294901760
	jb .L1c6c4
	mov r13d, dword ptr [rbp - 148]
	cmp r13d, esi
	ja .L1c6c0
	mov ecx, dword ptr [rbp - 144]
	cmp ecx, esi
	jae .L1c6c0
	test r13d, r13d
	je .L1c748
	mov rax, qword ptr [rbp - 136]
	mov rdx, -65536
	add rax, rdx
	cmp rax, r12
	jae .L1c6c0
.L1c748:
	mov edi, dword ptr [rbp - 160]
	movsxd r9, dword ptr [rip + web_pages_int_221aa4]
	test r9, r9
	jle .L1c7a1
	mov r10d, dword ptr [rip + web_pages_int_221aa0]
	inc r10d
	xor r11d, r11d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1c770:
	lea eax, [r10 + r11]
	cdq
	idiv r9d
	movsxd r8, edx
	shl r8, 4
	lea rax, [rip + aIiivffi]
	cmp dword ptr [r8 + rax], edi
	je .L1c7d3
	inc r11d
	cmp r9d, r11d
	jne .L1c770
	cmp r9d, 1024
	je .L1c6c0
.L1c7a1:
	mov rax, r9
	shl rax, 4
	lea rdx, [rip + aIiivffi]
	lea r8, [rdx + rax]
	mov dword ptr [rax + rdx], edi
	mov qword ptr [rax + rdx + 4], 0
	mov dword ptr [rax + rdx + 12], 0
	lea eax, [r9 + 1]
	mov dword ptr [rip + web_pages_int_221aa4], eax
	jmp .L1c7e3
.L1c7d3:
	lea rax, [rip + aIiivffi]
	add r8, rax
	mov dword ptr [rip + web_pages_int_221aa0], edx
.L1c7e3:
	add ecx, r13d
	mov eax, ecx
	xor edx, edx
	div esi
	mov ecx, edx
	cmp dword ptr [r8 + 4], esi
	jne .L1c801
	lea eax, [rcx + rsi]
	sub eax, dword ptr [r8 + 8]
	xor edx, edx
	div esi
	jmp .L1c810
.L1c801:
	mov edx, r13d
	sub edx, dword ptr [r8 + 12]
	mov eax, 0
	cmovb edx, eax
.L1c810:
	mov dword ptr [r8], edi
	mov dword ptr [r8 + 4], esi
	mov dword ptr [r8 + 8], ecx
	mov dword ptr [r8 + 12], r13d
	cmp byte ptr [rip + web_pages_byte_221aa8], 1
	jne .L1c6c0
	sub r13d, edx
	mov eax, 0
	cmovb r13d, eax
	movsxd rbx, ebx
	lea rax, [rbx + 4*rbx]
	lea r12, [8*rax - 1488]
	add r12, rbp
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L1c850:
	cmp r13d, dword ptr [rbp - 148]
	jae .L1c6b4
	cmp rbx, 31
	jg .L1c6b4
	mov eax, dword ptr [rbp - 144]
	add eax, r13d
	xor edx, edx
	div dword ptr [rbp - 152]
	lea rsi, [rdx + 2*rdx]
	shl rsi, 3
	add rsi, qword ptr [rbp - 136]
	mov eax, dword ptr [rbp - 160]
	mov dword ptr [rbp - 96], eax
	mov qword ptr [rbp - 88], rsi
	mov edx, 20
	lea rdi, [rbp - 80]
	call memcpy_import
	inc rbx
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [r12 + 32], rax
	movups xmm0, xmmword ptr [rbp - 96]
	movups xmm1, xmmword ptr [rbp - 80]
	movups xmmword ptr [r12 + 16], xmm1
	movups xmmword ptr [r12], xmm0
	inc r13d
	add r12, 40
	cmp byte ptr [rip + web_pages_byte_221aa8], 0
	jne .L1c850
	jmp .L1c6b4
.L1c8da:
	mov rdi, qword ptr [rbp - 112]
	call qword ptr [rip + web_pages_data_221a78]
	lock
	inc dword ptr [rip + web_pages_int_221cb4]
	mov byte ptr [rip + web_pages_byte_221aa8], 1
	test ebx, ebx
	jle .L1cbd8
	mov eax, ebx
	mov qword ptr [rbp - 192], rax
	xor r13d, r13d
	lea r12, [rbp - 96]
	jmp .L1c931
	.byte 0x0f,0x1f,0x40,0x00
.L1c910:
	mov rdi, qword ptr [rbp - 112]
	call qword ptr [rip + web_pages_data_221a78]
	mov r13, qword ptr [rbp - 168]
.L1c921:
	inc r13
	cmp r13, qword ptr [rbp - 192]
	je .L1cbd8
.L1c931:
	lea rbx, [4*r13]
	add rbx, r13
	cmp dword ptr [rbp + 8*rbx - 1472], 0
	je .L1c921
	lea r14, [8*rbx - 1488]
	add r14, rbp
	lea rax, [rbp + 8*rbx - 1472]
	mov qword ptr [rbp - 48], rax
	mov esi, dword ptr [r14]
	mov rax, qword ptr [rip + web_pages_long_221a88]
	xor r15d, r15d
	test esi, esi
	je .L1c98f
	test rax, rax
	je .L1c98f
	mov byte ptr [rbp - 96], 0
	mov byte ptr [rip + web_pages_byte_221cb0], 0
	mov rdi, r12
	mov rdx, qword ptr [rbp - 48]
	call rax
	cmp byte ptr [rbp - 96], 0
	sete r15b
.L1c98f:
	movzx eax, byte ptr [rip + web_pages_byte_221cb0]
	test al, 1
	mov qword ptr [rbp - 168], r13
	jne .L1ca54
	mov r13d, dword ptr [r14]
	mov edx, 20
	mov rdi, r12
	mov rsi, qword ptr [rbp - 48]
	call memcpy_import
	mov eax, dword ptr [rbp - 96]
	mov ecx, 2166136261
	xor eax, ecx
	imul eax, eax, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, dword ptr [rbp - 92]
	xor ecx, eax
	imul eax, ecx, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, dword ptr [rbp - 88]
	xor ecx, eax
	imul eax, ecx, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, dword ptr [rbp - 84]
	xor ecx, eax
	imul eax, ecx, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, dword ptr [rbp - 80]
	xor ecx, eax
	imul eax, ecx, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, eax
	shl r13, 32
	or rcx, r13
	mov r13, qword ptr [rbp - 168]
	or rcx, 1
	mov eax, dword ptr [rip + web_pages_int_221f24]
	lea edx, [rax + 1]
	mov dword ptr [rip + web_pages_int_221f24], edx
	and eax, 31
	shl eax, 4
	mov edx, dword ptr [rip + web_pages_int_221cb4]
	add edx, 3
	lea rsi, [rip + aVviiiii]
	mov dword ptr [rax + rsi + 8], edx
	mov byte ptr [rax + rsi + 12], r15b
	mov qword ptr [rax + rsi], rcx
.L1ca54:
	test r15b, r15b
	je .L1c921
	mov rdi, qword ptr [rbp - 112]
	call qword ptr [rip + web_pages_block_221a70]
	mov edx, 4
	mov rdi, r12
	mov rsi, qword ptr [rbp - 176]
	call memcpy_import
	mov r15d, dword ptr [rbp - 96]
	mov edx, 8
	mov rdi, r12
	mov rsi, qword ptr [rbp - 184]
	call memcpy_import
	mov qword ptr [rbp - 200], r15
	lea eax, [r15 - 1]
	cmp eax, 65535
	ja .L1c910
	mov r13, qword ptr [rbp - 96]
	lea rax, [r13 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L1c910
	lea rax, [8*rbx - 1480]
	add rax, rbp
	mov qword ptr [rbp - 104], rax
	lea rbx, [r13 + 16]
	xor eax, eax
	jmp .L1cb06
	.byte 0x66,0x90
.L1cae0:
	mov rax, qword ptr [rbp - 120]
	inc rax
	mov rbx, qword ptr [rbp - 128]
	add rbx, 528
	add r13, 528
	cmp rax, qword ptr [rbp - 200]
	je .L1c910
.L1cb06:
	mov qword ptr [rbp - 120], rax
	mov qword ptr [rbp - 128], rbx
	xor r15d, r15d
	jmp .L1cb2d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1cb20:
	inc r15
	add rbx, 32
	cmp r15, 16
	je .L1cae0
.L1cb2d:
	lea rsi, [r15 + r13]
	mov edx, 1
	mov rdi, r12
	call memcpy_import
	cmp byte ptr [rbp - 96], 0
	js .L1cb20
	mov edx, 32
	mov rdi, r12
	mov rsi, rbx
	call memcpy_import
	mov eax, dword ptr [rbp - 96]
	cmp eax, dword ptr [r14]
	jne .L1cb20
	mov rax, qword ptr [rbp - 72]
	lea rcx, [rax - 65536]
	movabs rdx, 140737488289792
	cmp rcx, rdx
	jae .L1cb20
	mov rcx, qword ptr [rbp - 104]
	mov rsi, qword ptr [rcx]
	cmp rsi, rax
	jb .L1cb20
	mov ecx, dword ptr [rbp - 88]
	lea rcx, [rcx + 2*rcx]
	lea rax, [rax + 8*rcx]
	cmp rsi, rax
	jae .L1cb20
	mov edx, 20
	lea rdi, [rbp - 160]
	call memcpy_import
	mov edx, 20
	lea rdi, [rbp - 160]
	mov rsi, qword ptr [rbp - 48]
	call memcmp
	test eax, eax
	jne .L1cb20
	mov rax, qword ptr [rbp - 104]
	mov rdi, qword ptr [rax]
	mov edx, 4
	xor esi, esi
	call memset
	jmp .L1cb20
.L1cbd8:
	add rsp, 1448
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L1cbe9:
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size walk_web_view_frames, . - walk_web_view_frames
.endif

// Hooked call that answers memory requests of the game's pages before the original.
.ifndef FROM_C_hook_web_memory_call
	.section .text.hook_web_memory_call,"ax",@progbits
	.globl hook_web_memory_call
	.type hook_web_memory_call,@function
hook_web_memory_call:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov ebx, esi
	mov r14, rdi
	mov rax, qword ptr [rip + web_pages_block_221a40]
	cmp rax, qword ptr [rbp + 8]
	jne .L1cda6
	lea rdi, [rbp - 64]
	mov edx, 8
	mov rsi, rbp
	call memcpy_import
	mov r12, qword ptr [rbp - 64]
	lea rsi, [r12 + 8]
	lea rdi, [rbp - 64]
	mov edx, 8
	call memcpy_import
	mov r13, qword ptr [rbp - 64]
	mov r15, qword ptr [rip + web_pages_data_221a58]
	cmp r13, qword ptr [rip + web_pages_data_221a48]
	je .L1cc5c
	cmp r13, r15
	jne .L1cda6
.L1cc5c:
	lea rdi, [rbp - 64]
	mov edx, 8
	mov rsi, r12
	call memcpy_import
	mov rsi, qword ptr [rbp - 64]
	lea rax, [rsi - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L1cda6
	mov eax, dword ptr [rip + web_pages_data_221a64]
	mov rcx, rsi
	sub rcx, rax
	add r12, -32
	cmp r13, r15
	cmove r12, rcx
	lea rdi, [rbp - 64]
	mov edx, 8
	mov qword ptr [rbp - 80], r15
	mov r15, rsi
	mov rsi, r12
	call memcpy_import
	mov rsi, r15
	mov r15, qword ptr [rbp - 80]
	mov r12, qword ptr [rbp - 64]
	lea rax, [r12 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L1cda6
	cmp r13, r15
	jne .L1cced
	mov eax, dword ptr [rip + web_pages_block_221a60]
	sub rsi, rax
	jmp .L1cd08
.L1cced:
	mov eax, dword ptr [rip + web_pages_block_221a50]
	sub rsi, rax
	lea rdi, [rbp - 64]
	mov edx, 8
	call memcpy_import
	mov rsi, qword ptr [rbp - 64]
.L1cd08:
	lea rax, [rsi - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L1cda6
	mov qword ptr [rbp - 72], rsi
	add r12, -4
	lea rdi, [rbp - 64]
	mov edx, 4
	mov rsi, r12
	call memcpy_import
	mov r12d, dword ptr [rbp - 64]
	cmp r13, r15
	jne .L1cd6d
	lea r13, [rbp - 64]
	mov edx, 20
	mov rdi, r13
	mov r15, qword ptr [rbp - 72]
	mov rsi, r15
	call memcpy_import
	mov edi, r12d
	mov rsi, r13
	call inject_web_bridge_script
	test al, al
	jne .L1cd9f
	jmp .L1cda6
.L1cd6d:
	mov rax, qword ptr [rip + web_pages_long_221a88]
	test r12d, r12d
	je .L1cda6
	test rax, rax
	je .L1cda6
	mov byte ptr [rbp - 41], 0
	mov byte ptr [rip + web_pages_byte_221cb0], 0
	lea rdi, [rbp - 41]
	mov esi, r12d
	mov r15, qword ptr [rbp - 72]
	mov rdx, r15
	call rax
	cmp byte ptr [rbp - 41], 0
	jne .L1cda6
.L1cd9f:
	mov dword ptr [r15], 0
.L1cda6:
	mov rdi, r14
	mov esi, ebx
	call qword ptr [rip + web_pages_data_221a38]
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size hook_web_memory_call, . - hook_web_memory_call
.endif

// Validates a frame object before attaching to it.
.ifndef FROM_C_check_web_frame_object
	.section .text.check_web_frame_object,"ax",@progbits
	.globl check_web_frame_object
	.type check_web_frame_object,@function
check_web_frame_object:
	cmp dword ptr [rdi + 16], 2
	jb inside_1ced0
	mov rax, qword ptr [rdi + 8]
	cmp byte ptr [rax], 0
	je inside_1ced0
	mov rax, qword ptr [rdi]
	mov rsi, qword ptr [rax + 8]
	lea rcx, [rsi - 65536]
	shr rcx, 16
	cmp rcx, 2147483646
	ja inside_1ced0
	.size check_web_frame_object, . - check_web_frame_object
.endif

// Hashes the frame's name and injects the bridge when it is a new one.
.ifndef FROM_C_attach_web_frame_once
	.section .text.attach_web_frame_once,"ax",@progbits
	.globl attach_web_frame_once
	.type attach_web_frame_once,@function
attach_web_frame_once:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	mov r15, rdi
	mov rbx, qword ptr [rax]
	lea r14, [rbp - 68]
	mov edx, 20
	mov rdi, r14
	call memcpy_import
	lea rdi, [rbp - 48]
	mov edx, 20
	mov rsi, r14
	call memcpy_import
	mov eax, 2166136261
	xor eax, dword ptr [rbp - 48]
	imul eax, eax, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, dword ptr [rbp - 44]
	xor ecx, eax
	imul eax, ecx, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, dword ptr [rbp - 40]
	xor ecx, eax
	imul eax, ecx, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, dword ptr [rbp - 36]
	xor ecx, eax
	imul eax, ecx, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, dword ptr [rbp - 32]
	xor ecx, eax
	imul eax, ecx, 16777619
	mov r14d, eax
	shr r14d, 15
	xor r14d, eax
	mov rax, rbx
	shl rax, 32
	or r14, rax
	or r14, 1
	mov rax, qword ptr [rip + web_pages_long_221a98]
	cmp rax, r14
	je .L1ceac
	lea rsi, [rbp - 68]
	mov edi, ebx
	call inject_web_bridge_script
	test al, al
	je .L1cec6
.L1ceac:
	mov qword ptr [rip + web_pages_long_221a98], r14
	mov rax, qword ptr [r15]
	mov rdi, qword ptr [rax + 8]
	mov edx, 4
	xor esi, esi
	call memset
.L1cec6:
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	.globl inside_1ced0
inside_1ced0:
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.globl inside_1cee0
inside_1cee0:
	mov rax, qword ptr [rip + web_pages_long_221a98]
	cmp dword ptr [rdi + 16], 0
	.byte 0x74,0x21
	.size attach_web_frame_once, . - attach_web_frame_once
.endif

// Clears the stored frame hash when it belongs to the frame going away.
.ifndef FROM_C_forget_attached_web_frame
	.section .text.forget_attached_web_frame,"ax",@progbits
	.globl forget_attached_web_frame
	.type forget_attached_web_frame,@function
forget_attached_web_frame:
	push rbp
	mov rbp, rsp
	mov rcx, rax
	shr rcx, 32
	mov rdx, qword ptr [rdi]
	mov edx, dword ptr [rdx]
	cmp rcx, rdx
	jne .L1cf0d
	xor ecx, ecx
	lock
	cmpxchg qword ptr [rip + web_pages_long_221a98], rcx
.L1cf0d:
	pop rbp
	.globl inside_1cf0e
inside_1cf0e:
	ret
	nop
	.size forget_attached_web_frame, . - forget_attached_web_frame
.endif

// Parses a memory:$0x request of a page and answers it, else forwards it.
.ifndef FROM_C_handle_page_memory_message
	.section .text.handle_page_memory_message,"ax",@progbits
	.globl handle_page_memory_message
	.type handle_page_memory_message,@function
handle_page_memory_message:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	mov r15, qword ptr [rip + web_pages_long_221a80]
	mov word ptr [rbp - 56], 0
	test rsi, rsi
	je .L1d0d3
	test r15, r15
	je .L1d0d3
	cmp byte ptr [rsi], 109
	jne .L1d0d3
	cmp byte ptr [rsi + 1], 101
	jne .L1d0d3
	cmp byte ptr [rsi + 2], 109
	jne .L1d0d3
	cmp byte ptr [rsi + 3], 111
	jne .L1d0d3
	cmp byte ptr [rsi + 4], 114
	jne .L1d0d3
	cmp byte ptr [rsi + 5], 121
	jne .L1d0d3
	cmp byte ptr [rsi + 6], 58
	jne .L1d0d3
	cmp byte ptr [rsi + 7], 36
	jne .L1d0d3
	lea rax, [rsi + 8]
	cmp byte ptr [rsi + 8], 48
	jne .L1cfa8
	lea rcx, [rsi + 10]
	cmp byte ptr [rsi + 9], 120
	cmove rax, rcx
.L1cfa8:
	inc rax
	xor ebx, ebx
	jmp .L1cfbd
	nop
.L1cfb0:
	add r8, rcx
	shl rbx, 4
	or rbx, r8
	inc rax
.L1cfbd:
	movsx rcx, byte ptr [rax - 1]
	lea r9d, [rcx - 48]
	mov r8, -48
	cmp r9b, 10
	jb .L1cfb0
	lea r9d, [rcx - 97]
	mov r8, -87
	cmp r9b, 6
	jb .L1cfb0
	lea r9d, [rcx - 65]
	mov r8, -55
	cmp r9b, 5
	jbe .L1cfb0
	cmp cl, 44
	jne .L1d0d3
	movzx ecx, byte ptr [rax]
	lea r8d, [rcx - 48]
	xor r14d, r14d
	cmp r8b, 9
	ja .L1d036
.L1d00e:
	cmp r14, 1073741823
	ja .L1d040
	add cl, -48
	lea r8, [r14 + 4*r14]
	movzx ecx, cl
	lea r14, [rcx + 2*r8]
	movzx ecx, byte ptr [rax + 1]
	inc rax
	lea r8d, [rcx - 48]
	cmp r8b, 10
	jb .L1d00e
.L1d036:
	lea r8d, [rcx - 97]
	cmp r8b, 6
	jae .L1d04c
.L1d040:
	mov qword ptr [rbp - 320], rax
	jmp .L1d0d3
.L1d04c:
	mov qword ptr [rbp - 320], rax
	cmp cl, 44
	jne .L1d0d3
	lea rax, [rbx - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L1d0d3
	cmp r14, 5
	jb .L1d0d3
	cmp r14, 1073741823
	ja .L1d0d3
	lea rax, [rbp - 48]
	mov dword ptr [rbp - 44], edx
	mov edx, 4
	mov r13, rdi
	mov rdi, rax
	mov r12, rsi
	mov rsi, rbx
	call memcpy_import
	mov rsi, r12
	mov rdi, r13
	mov edx, dword ptr [rbp - 44]
	cmp dword ptr [rbp - 48], 809910866
	jne .L1d0d3
	mov qword ptr [rbp - 328], rbx
	lea rcx, [rip + data_15b0c2]
	lea rdi, [rbp - 328]
	mov rsi, rbx
	mov edx, r14d
	xor r8d, r8d
	call r15
	mov rsi, r12
	mov rdi, r13
	mov edx, dword ptr [rbp - 44]
.L1d0d3:
	cmp byte ptr [rbp - 55], 0
	lea rax, [rbp - 312]
	cmove rax, rsi
	mov rsi, rax
	call qword ptr [rip + web_pages_long_221a90]
	add rsp, 296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	nop dword ptr [rax]
	.size handle_page_memory_message, . - handle_page_memory_message
.endif

// Unsure: hashes the address and runs the bridge script in the page once.
.ifndef FROM_C_inject_web_bridge_script
	.section .text.inject_web_bridge_script,"ax",@progbits
	.globl inject_web_bridge_script
	.type inject_web_bridge_script,@function
inject_web_bridge_script:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov rbx, rsi
	mov r14d, edi
	lea rdi, [rbp - 48]
	mov edx, 20
	call memcpy_import
	mov eax, 2166136261
	xor eax, dword ptr [rbp - 48]
	imul eax, eax, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, dword ptr [rbp - 44]
	xor ecx, eax
	imul eax, ecx, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, dword ptr [rbp - 40]
	xor ecx, eax
	imul eax, ecx, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, dword ptr [rbp - 36]
	xor ecx, eax
	imul eax, ecx, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, dword ptr [rbp - 32]
	xor ecx, eax
	imul eax, ecx, 16777619
	mov ecx, eax
	shr ecx, 15
	xor ecx, eax
	mov rax, r14
	shl rax, 32
	or rcx, rax
	or rcx, 1
	xor edx, edx
	lea rsi, [rip + aVviiiii]
	xor edi, edi
	jmp .L1d19d
	nop
.L1d190:
	add rdi, 32
	cmp rdi, 512
	je .L1d1fd
.L1d19d:
	mov r9d, dword ptr [rdi + rsi + 8]
	mov r10d, dword ptr [rip + web_pages_int_221cb4]
	mov rax, qword ptr [rdi + rsi]
	cmp rax, rcx
	jne .L1d1c8
	movzx r8d, byte ptr [rdi + rsi + 12]
	mov rax, rcx
	lock
	cmpxchg qword ptr [rdi + rsi], rdx
	jne .L1d1c8
	sub r9d, r10d
	jns .L1d1f5
.L1d1c8:
	mov r9d, dword ptr [rdi + rsi + 24]
	mov r10d, dword ptr [rip + web_pages_int_221cb4]
	mov rax, qword ptr [rdi + rsi + 16]
	cmp rax, rcx
	jne .L1d190
	movzx r8d, byte ptr [rdi + rsi + 28]
	mov rax, rcx
	lock
	cmpxchg qword ptr [rdi + rsi + 16], rdx
	jne .L1d190
	sub r9d, r10d
	js .L1d190
.L1d1f5:
	test r8b, r8b
	setne al
	jmp .L1d22e
.L1d1fd:
	mov rcx, qword ptr [rip + web_pages_long_221a88]
	xor eax, eax
	test r14d, r14d
	je .L1d22e
	test rcx, rcx
	je .L1d22e
	mov byte ptr [rbp - 48], 0
	mov byte ptr [rip + web_pages_byte_221cb0], 0
	lea rdi, [rbp - 48]
	mov esi, r14d
	mov rdx, rbx
	call rcx
	cmp byte ptr [rbp - 48], 0
	sete al
.L1d22e:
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
	.size inject_web_bridge_script, . - inject_web_bridge_script
.endif

// Unsure: hands the next part of a string to a consumer callback and advances.
.ifndef FROM_C_read_text_stream_chunk
	.section .text.read_text_stream_chunk,"ax",@progbits
	.globl read_text_stream_chunk
	.type read_text_stream_chunk,@function
read_text_stream_chunk:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rax, rsi
	mov rsi, qword ptr [rdi]
	movsxd rcx, edx
	mov rdx, qword ptr [rdi + 8]
	mov r14, rdi
	movzx ebx, byte ptr [rsi]
	test bl, 1
	je .L131349
	mov rbx, qword ptr [rsi + 8]
	mov rsi, qword ptr [rsi + 16]
	jmp .L13134e
.L131349:
	shr ebx
	inc rsi
.L13134e:
	sub rbx, rdx
	mov rdi, rax
	cmp rbx, rcx
	cmovae rbx, rcx
	add rsi, rdx
	mov rdx, rbx
	call memcpy_import
	add qword ptr [r14 + 8], rbx
	mov rax, qword ptr [r14 + 16]
	test rax, rax
	je .L131375
	call rax
.L131375:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	int3
	int3
	mov rax, qword ptr [rdi + 8]
	test esi, esi
	js .L13139e
	mov rdx, qword ptr [rdi]
	mov ecx, esi
	add rax, rcx
	movzx ecx, byte ptr [rdx]
	test cl, 1
	je .L1313a7
	mov rcx, qword ptr [rdx + 8]
	jmp .L1313a9
.L13139e:
	neg esi
	xor ecx, ecx
	sub rax, rsi
	jmp .L1313ac
.L1313a7:
	shr ecx
.L1313a9:
	cmp rcx, rax
.L1313ac:
	cmovb rax, rcx
	mov qword ptr [rdi + 8], rax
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
	mov rax, qword ptr [rdi]
	mov rcx, qword ptr [rdi + 8]
	movzx edx, byte ptr [rax]
	test dl, 1
	je .L1313d5
	mov rdx, qword ptr [rax + 8]
	jmp .L1313d7
.L1313d5:
	shr edx
.L1313d7:
	xor eax, eax
	cmp rcx, rdx
	setae al
	ret
	.size read_text_stream_chunk, . - read_text_stream_chunk
.endif

// Combines two 2D affine matrices with vector math.
.ifndef FROM_C_multiply_affine_transforms
	.section .text.multiply_affine_transforms,"ax",@progbits
	.globl multiply_affine_transforms
	.type multiply_affine_transforms,@function
multiply_affine_transforms:
	vmovups xmm1, xmmword ptr [rdx + 4]
	vmovss xmm4, dword ptr [rdx + 12]
	vmovddup xmm2, qword ptr [rsi + 8]
	vmovups xmm0, xmmword ptr [rdx]
	vmovddup xmm3, qword ptr [rsi]
	vbroadcastss xmm5, dword ptr [rdx + 20]
	mov rax, rdi
	vshufps xmm1, xmm1, xmm4, 0
	vmovss xmm4, dword ptr [rdx + 8]
	vmulps xmm1, xmm1, xmm2
	vshufps xmm0, xmm0, xmm4, 0
	vbroadcastss xmm4, dword ptr [rdx + 16]
	vfmadd213ps xmm0, xmm3, xmm1
	vmovups xmmword ptr [rdi], xmm0
	vmulps xmm0, xmm2, xmm5
	vmovsd xmm2, qword ptr [rsi + 16]
	vfmadd231ps xmm0, xmm3, xmm4
	vaddps xmm0, xmm2, xmm0
	vmovlps qword ptr [rdi + 16], xmm0
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size multiply_affine_transforms, . - multiply_affine_transforms
.endif

// Returns the square root of a matrix determinant's absolute value.
.ifndef FROM_C_get_transform_scale
	.section .text.get_transform_scale,"ax",@progbits
	.globl get_transform_scale
	.type get_transform_scale,@function
get_transform_scale:
	vmovss xmm1, dword ptr [rdi + 8]
	vmovss xmm0, dword ptr [rdi]
	vmulss xmm1, xmm1, dword ptr [rdi + 4]
	vfmsub231ss xmm1, xmm0, dword ptr [rdi + 12]
	vbroadcastss xmm0, dword ptr [rip + int_16c9d8]
	vandps xmm0, xmm1, xmm0
	vsqrtss xmm0, xmm0, xmm0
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
	.size get_transform_scale, . - get_transform_scale
.endif

// Starts a new contour of a vector path at a point.
.ifndef FROM_C_path_move_to
	.section .text.path_move_to,"ax",@progbits
	.globl path_move_to
	.type path_move_to,@function
path_move_to:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rax, qword ptr [rdi]
	mov r15, qword ptr [rdi + 8]
	mov rbx, rdi
	cmp rax, r15
	je .L139329
	mov r14, qword ptr [rbx + 24]
	mov r12, qword ptr [rbx + 32]
	cmp r14, r12
	je .L139331
	mov r13, r15
	mov ecx, dword ptr [r12 - 4]
	sub r13, rax
	mov rax, r13
	sar rax, 3
	cmp rax, rcx
	jne .L139337
	jmp .L13957a
.L139329:
	mov r15, rax
	jmp .L13957a
.L139331:
	sub r15, rax
	mov r13, r15
.L139337:
	mov rax, qword ptr [rbx + 40]
	shr r13, 3
	vmovaps xmmword ptr [rbp - 64], xmm0
	cmp r12, rax
	jae .L139359
	mov dword ptr [r12], r13d
	add r12, 4
	mov r13, r12
	jmp .L1394e4
.L139359:
	mov r8, r12
	sub r8, r14
	mov r9, r8
	sar r9, 2
	lea rdx, [r9 + 1]
	mov rcx, rdx
	shr rcx, 62
	jne .L139767
	sub rax, r14
	movabs rsi, 9223372036854775776
	movabs rcx, 4611686018427387903
	mov r15, rax
	add rsi, 28
	sar r15
	cmp r15, rdx
	cmovbe r15, rdx
	cmp rax, rsi
	cmovae r15, rcx
	test r15, r15
	je .L1393d8
	mov qword ptr [rbp - 72], r8
	mov qword ptr [rbp - 48], r9
	cmp r15, rcx
	ja .L13975d
	lea rdi, [4*r15]
	call operator_new
	vmovaps xmm0, xmmword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 48]
	mov r8, qword ptr [rbp - 72]
	jmp .L1393da
.L1393d8:
	xor eax, eax
.L1393da:
	mov dword ptr [rax + 4*r9], r13d
	lea rdx, [rax + 4*r9]
	lea rcx, [rax + 4*r15]
	lea r13, [rax + 4*r9 + 4]
	cmp r14, r12
	je .L1394c3
	lea rdi, [r8 - 4]
	cmp rdi, 124
	jae .L139406
	mov rsi, r12
	jmp .L1394b0
.L139406:
	add r8, rax
	mov rsi, r12
	sub rsi, r8
	cmp rsi, 128
	jae .L139420
	mov rsi, r12
	jmp .L1394b0
.L139420:
	shr rdi, 2
	movabs r10, 9223372036854775776
	mov rsi, r12
	lea rax, [rax + 4*r9 - 32]
	xor r9d, r9d
	inc rdi
	and r10, rdi
	lea r8, [4*r10]
	sub rdx, r8
	sub rsi, r8
	mov r8, rdi
	and r8, -32
	neg r8
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L139460:
	vmovups ymm4, ymmword ptr [r12 + 4*r9 - 128]
	vmovups ymm1, ymmword ptr [r12 + 4*r9 - 96]
	vmovups ymm2, ymmword ptr [r12 + 4*r9 - 64]
	vmovups ymm3, ymmword ptr [r12 + 4*r9 - 32]
	vmovups ymmword ptr [rax + 4*r9], ymm3
	vmovups ymmword ptr [rax + 4*r9 - 32], ymm2
	vmovups ymmword ptr [rax + 4*r9 - 64], ymm1
	vmovups ymmword ptr [rax + 4*r9 - 96], ymm4
	add r9, -32
	cmp r8, r9
	jne .L139460
	cmp rdi, r10
	je .L1394c3
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1394b0:
	mov eax, dword ptr [rsi - 4]
	add rsi, -4
	mov dword ptr [rdx - 4], eax
	add rdx, -4
	cmp rsi, r14
	jne .L1394b0
.L1394c3:
	mov qword ptr [rbx + 24], rdx
	mov qword ptr [rbx + 32], r13
	mov qword ptr [rbx + 40], rcx
	test r14, r14
	je .L1394e4
	mov rdi, r14
	vzeroupper
	call operator_delete
	vmovaps xmm0, xmmword ptr [rbp - 64]
.L1394e4:
	mov qword ptr [rbx + 32], r13
	mov rax, qword ptr [rbx + 64]
	mov rcx, qword ptr [rbx + 56]
	mov rdx, rax
	shl rdx, 6
	cmp rcx, rdx
	jne .L139555
	mov rdx, rcx
	lea rdi, [rbx + 48]
	inc rdx
	js .L139775
	movabs rdx, 4611686018427387903
	cmp rcx, rdx
	jae .L139533
	add rdx, -63
	shl rax, 7
	and rcx, rdx
	add rcx, 64
	cmp rax, rcx
	cmova rcx, rax
	jmp .L139541
.L139533:
	movabs rcx, 9223372036854775776
	or rcx, 31
.L139541:
	mov rsi, rcx
	vzeroupper
	call reserve_bit_vector
	vmovaps xmm0, xmmword ptr [rbp - 64]
	mov rcx, qword ptr [rbx + 56]
.L139555:
	lea rax, [rcx + 1]
	mov rdx, rcx
	mov rsi, -2
	mov qword ptr [rbx + 56], rax
	shr rdx, 6
	rol rsi, cl
	mov rax, qword ptr [rbx + 48]
	and qword ptr [rax + 8*rdx], rsi
	mov r15, qword ptr [rbx + 8]
.L13957a:
	mov rax, qword ptr [rbx + 16]
	cmp r15, rax
	jae .L139594
	vmovlps qword ptr [r15], xmm0
	add r15, 8
	mov r11, r15
	jmp .L139739
.L139594:
	mov r14, qword ptr [rbx]
	mov r12, r15
	mov qword ptr [rbp - 48], rbx
	sub r12, r14
	mov r13, r12
	sar r13, 3
	lea rdx, [r13 + 1]
	mov rcx, rdx
	shr rcx, 61
	jne .L13974f
	sub rax, r14
	movabs rsi, 9223372036854775776
	movabs rcx, 2305843009213693951
	mov rbx, rax
	or rsi, 24
	sar rbx, 2
	cmp rbx, rdx
	cmovbe rbx, rdx
	cmp rax, rsi
	cmovae rbx, rcx
	test rbx, rbx
	je .L139613
	vmovaps xmmword ptr [rbp - 64], xmm0
	cmp rbx, rcx
	ja .L13975d
	lea rdi, [8*rbx]
	vzeroupper
	call operator_new
	vmovaps xmm0, xmmword ptr [rbp - 64]
	jmp .L139615
.L139613:
	xor eax, eax
.L139615:
	mov rdi, r15
	lea rdx, [rax + 8*r13]
	lea rcx, [rax + 8*rbx]
	lea r11, [rax + 8*r13 + 8]
	vmovlps qword ptr [rax + 8*r13], xmm0
	sub rdi, r14
	je .L139646
	mov rbx, qword ptr [rbp - 48]
	add rdi, -8
	cmp rdi, 120
	jae .L13964f
	mov rsi, r15
	jmp .L139700
.L139646:
	mov rbx, qword ptr [rbp - 48]
	jmp .L139718
.L13964f:
	add r12, rax
	mov rsi, r15
	sub rsi, r12
	cmp rsi, 128
	jae .L139669
	mov rsi, r15
	jmp .L139700
.L139669:
	shr rdi, 3
	movabs r8, 4611686018427387903
	mov rsi, r15
	lea rax, [rax + 8*r13 - 32]
	xor r10d, r10d
	inc rdi
	add r8, -15
	and r8, rdi
	lea r9, [8*r8]
	sub rdx, r9
	sub rsi, r9
	mov r9, rdi
	and r9, -16
	neg r9
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1396b0:
	vmovups ymm0, ymmword ptr [r15 + 8*r10 - 128]
	vmovups ymm1, ymmword ptr [r15 + 8*r10 - 96]
	vmovups ymm2, ymmword ptr [r15 + 8*r10 - 64]
	vmovups ymm3, ymmword ptr [r15 + 8*r10 - 32]
	vmovups ymmword ptr [rax + 8*r10], ymm3
	vmovups ymmword ptr [rax + 8*r10 - 32], ymm2
	vmovups ymmword ptr [rax + 8*r10 - 64], ymm1
	vmovups ymmword ptr [rax + 8*r10 - 96], ymm0
	add r10, -16
	cmp r9, r10
	jne .L1396b0
	cmp rdi, r8
	je .L139715
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L139700:
	mov rax, qword ptr [rsi - 8]
	add rsi, -8
	mov qword ptr [rdx - 8], rax
	add rdx, -8
	cmp rsi, r14
	jne .L139700
.L139715:
	mov r15, qword ptr [rbx]
.L139718:
	mov qword ptr [rbx], rdx
	mov qword ptr [rbx + 8], r11
	mov qword ptr [rbx + 16], rcx
	test r15, r15
	je .L139739
	mov rdi, r15
	mov r14, r11
	vzeroupper
	call operator_delete
	mov r11, r14
.L139739:
	mov qword ptr [rbx + 8], r11
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L13974f:
	mov rdi, qword ptr [rbp - 48]
	vzeroupper
	call throw_vector_length_error_c4e10
	ud2
.L13975d:
	vzeroupper
	call throw_bad_array_new_length
	ud2
.L139767:
	add rbx, 24
	mov rdi, rbx
	call throw_vector_length_error_u32
	ud2
.L139775:
	vzeroupper
	call fill_graphics_path
	ud2
	int3
	.size path_move_to, . - path_move_to
.endif

// Appends a point to a growing array.
.ifndef FROM_C_push_path_point
	.section .text.push_path_point,"ax",@progbits
	.globl push_path_point
	.type push_path_point,@function
push_path_point:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, qword ptr [rdi + 8]
	mov rax, qword ptr [rdi + 16]
	mov rbx, rdi
	cmp r14, rax
	jae .L1397b2
	vmovlps qword ptr [r14], xmm0
	add r14, 8
	mov r12, r14
	jmp .L139933
.L1397b2:
	mov r15, qword ptr [rbx]
	mov r8, r14
	sub r8, r15
	mov r13, r8
	sar r13, 3
	lea rdx, [r13 + 1]
	mov rcx, rdx
	shr rcx, 61
	jne .L139949
	sub rax, r15
	movabs rsi, 9223372036854775800
	movabs rcx, 2305843009213693951
	mov r12, rax
	sar r12, 2
	cmp r12, rdx
	cmovbe r12, rdx
	cmp rax, rsi
	cmovae r12, rcx
	test r12, r12
	je .L13982e
	vmovaps xmmword ptr [rbp - 64], xmm0
	mov qword ptr [rbp - 48], r8
	cmp r12, rcx
	ja .L139953
	lea rdi, [8*r12]
	call operator_new
	vmovaps xmm0, xmmword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 48]
	jmp .L139830
.L13982e:
	xor eax, eax
.L139830:
	mov rdi, r14
	lea rcx, [rax + 8*r12]
	lea rdx, [rax + 8*r13]
	lea r12, [rax + 8*r13 + 8]
	vmovlps qword ptr [rax + 8*r13], xmm0
	sub rdi, r15
	je .L139918
	add rdi, -8
	cmp rdi, 120
	jae .L139861
	mov rsi, r14
	jmp .L139900
.L139861:
	add r8, rax
	mov rsi, r14
	sub rsi, r8
	cmp rsi, 128
	jae .L13987b
	mov rsi, r14
	jmp .L139900
.L13987b:
	shr rdi, 3
	mov rsi, r14
	lea rax, [rax + 8*r13 - 32]
	xor r10d, r10d
	inc rdi
	mov r8, rdi
	and r8, -16
	lea r9, [8*r8]
	sub rdx, r9
	sub rsi, r9
	mov r9, r8
	neg r9
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1398b0:
	vmovups ymm0, ymmword ptr [r14 + 8*r10 - 128]
	vmovups ymm1, ymmword ptr [r14 + 8*r10 - 96]
	vmovups ymm2, ymmword ptr [r14 + 8*r10 - 64]
	vmovups ymm3, ymmword ptr [r14 + 8*r10 - 32]
	vmovups ymmword ptr [rax + 8*r10], ymm3
	vmovups ymmword ptr [rax + 8*r10 - 32], ymm2
	vmovups ymmword ptr [rax + 8*r10 - 64], ymm1
	vmovups ymmword ptr [rax + 8*r10 - 96], ymm0
	add r10, -16
	cmp r9, r10
	jne .L1398b0
	cmp rdi, r8
	je .L139915
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L139900:
	mov rax, qword ptr [rsi - 8]
	add rsi, -8
	mov qword ptr [rdx - 8], rax
	add rdx, -8
	cmp rsi, r15
	jne .L139900
.L139915:
	mov r14, qword ptr [rbx]
.L139918:
	mov qword ptr [rbx], rdx
	mov qword ptr [rbx + 8], r12
	mov qword ptr [rbx + 16], rcx
	test r14, r14
	je .L139933
	mov rdi, r14
	vzeroupper
	call operator_delete
.L139933:
	mov qword ptr [rbx + 8], r12
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L139949:
	mov rdi, rbx
	call throw_vector_length_error_c4e10
	ud2
.L139953:
	call throw_bad_array_new_length
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	.size push_path_point, . - push_path_point
.endif

// Flattens a quadratic curve into points of the path.
.ifndef FROM_C_add_quadratic_curve
	.section .text.add_quadratic_curve,"ax",@progbits
	.globl add_quadratic_curve
	.type add_quadratic_curve,@function
add_quadratic_curve:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	mov rax, qword ptr [rdi + 8]
	vbroadcastss xmm4, dword ptr [rip + int_16c9d8]
	vinsertps xmm2, xmm1, xmm0, 28
	vmovaps xmmword ptr [rbp - 80], xmm1
	vmovaps xmmword ptr [rbp - 64], xmm0
	mov ecx, 1
	mov r15d, 24
	mov rbx, rdi
	mov r14d, 1
	vmovsd xmm6, qword ptr [rax - 8]
	vinsertps xmm3, xmm0, xmm6, 28
	vmovaps xmmword ptr [rbp - 48], xmm6
	vsubps xmm2, xmm3, xmm2
	vinsertps xmm3, xmm0, xmm1, 76
	vandps xmm5, xmm2, xmm4
	vinsertps xmm2, xmm6, xmm0, 76
	vsubps xmm2, xmm2, xmm3
	vandps xmm1, xmm2, xmm4
	vaddps xmm0, xmm5, xmm1
	vmovshdup xmm1, xmm0
	vaddss xmm0, xmm0, xmm1
	vsqrtss xmm0, xmm0, xmm0
	vmulss xmm0, xmm0, dword ptr [rip + web_pages_int_16c978]
	vcvttss2si eax, xmm0
	cmp eax, 2
	cmovge ecx, eax
	inc ecx
	cmp eax, 23
	cmovl r15d, ecx
	vcvtsi2ss xmm0, xmm7, r15d
	neg r15d
	vmovss dword ptr [rbp - 28], xmm0
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L139a10:
	vcvtsi2ss xmm0, xmm7, r14d
	vdivss xmm0, xmm0, dword ptr [rbp - 28]
	vmovss xmm1, dword ptr [rip + int_16c594]
	mov rdi, rbx
	vsubss xmm1, xmm1, xmm0
	vmulss xmm2, xmm1, xmm1
	vaddss xmm1, xmm1, xmm1
	vmulss xmm1, xmm0, xmm1
	vbroadcastss xmm2, xmm2
	vmulss xmm0, xmm0, xmm0
	vbroadcastss xmm1, xmm1
	vmulps xmm1, xmm1, xmmword ptr [rbp - 64]
	vbroadcastss xmm0, xmm0
	vfmadd132ps xmm2, xmm1, xmmword ptr [rbp - 48]
	vfmadd132ps xmm0, xmm2, xmmword ptr [rbp - 80]
	call push_path_point
	mov ecx, r14d
	lea eax, [r15 + r14 + 1]
	inc ecx
	mov r14d, ecx
	cmp eax, 1
	jne .L139a10
	add rsp, 56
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
	.size add_quadratic_curve, . - add_quadratic_curve
.endif

// Flattens a cubic curve into points of the path.
.ifndef FROM_C_add_cubic_curve
	.section .text.add_cubic_curve,"ax",@progbits
	.globl add_cubic_curve
	.type add_cubic_curve,@function
add_cubic_curve:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	mov rax, qword ptr [rdi + 8]
	vbroadcastss xmm5, dword ptr [rip + int_16c9d8]
	vinsertps xmm3, xmm1, xmm0, 28
	vmovaps xmmword ptr [rbp - 96], xmm2
	vmovaps xmmword ptr [rbp - 64], xmm0
	vsubps xmm2, xmm1, xmm2
	vmovaps xmmword ptr [rbp - 80], xmm1
	mov ecx, 1
	mov r15d, 24
	mov rbx, rdi
	mov r14d, 1
	vmovsd xmm7, qword ptr [rax - 8]
	vinsertps xmm4, xmm0, xmm7, 28
	vmovaps xmmword ptr [rbp - 48], xmm7
	vsubps xmm3, xmm4, xmm3
	vinsertps xmm4, xmm7, xmm0, 76
	vandps xmm6, xmm3, xmm5
	vinsertps xmm3, xmm0, xmm1, 76
	vandps xmm1, xmm2, xmm5
	vsubps xmm3, xmm4, xmm3
	vandps xmm3, xmm3, xmm5
	vaddps xmm0, xmm6, xmm3
	vmovshdup xmm2, xmm0
	vaddss xmm0, xmm0, xmm2
	vshufps xmm2, xmm1, xmm1, 245
	vaddss xmm1, xmm1, xmm2
	vaddss xmm0, xmm1, xmm0
	vsqrtss xmm0, xmm0, xmm0
	vmulss xmm0, xmm0, dword ptr [rip + web_pages_int_16c978]
	vcvttss2si eax, xmm0
	cmp eax, 2
	cmovge ecx, eax
	inc ecx
	cmp eax, 23
	cmovl r15d, ecx
	vcvtsi2ss xmm0, xmm8, r15d
	neg r15d
	vmovss dword ptr [rbp - 28], xmm0
	.byte 0x0f,0x1f,0x40,0x00
.L139b40:
	vcvtsi2ss xmm0, xmm8, r14d
	vdivss xmm0, xmm0, dword ptr [rbp - 28]
	vmovss xmm1, dword ptr [rip + int_16c594]
	mov rdi, rbx
	vsubss xmm1, xmm1, xmm0
	vmulss xmm3, xmm1, dword ptr [rip + int_16c910]
	vmulss xmm4, xmm0, xmm0
	vmulss xmm2, xmm1, xmm1
	vmulss xmm2, xmm1, xmm2
	vbroadcastss xmm2, xmm2
	vmulss xmm1, xmm1, xmm3
	vmulss xmm3, xmm0, xmm3
	vmulss xmm1, xmm0, xmm1
	vmulss xmm3, xmm0, xmm3
	vmulss xmm0, xmm0, xmm4
	vbroadcastss xmm1, xmm1
	vmulps xmm1, xmm1, xmmword ptr [rbp - 64]
	vbroadcastss xmm0, xmm0
	vfmadd132ps xmm2, xmm1, xmmword ptr [rbp - 48]
	vbroadcastss xmm1, xmm3
	vfmadd132ps xmm1, xmm2, xmmword ptr [rbp - 80]
	vfmadd132ps xmm0, xmm1, xmmword ptr [rbp - 96]
	call push_path_point
	mov ecx, r14d
	lea eax, [r15 + r14 + 1]
	inc ecx
	mov r14d, ecx
	cmp eax, 1
	jne .L139b40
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
	int3
	.size add_cubic_curve, . - add_cubic_curve
.endif

// Ends the current contour and records whether it is closed.
.ifndef FROM_C_close_path_contour
	.section .text.close_path_contour,"ax",@progbits
	.globl close_path_contour
	.type close_path_contour,@function
close_path_contour:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rax, qword ptr [rdi]
	mov r12, qword ptr [rdi + 8]
	cmp rax, r12
	je .L139e59
	mov r14, qword ptr [rdi + 24]
	mov r15, qword ptr [rdi + 32]
	mov rbx, rdi
	cmp r14, r15
	je .L139c29
	mov ecx, dword ptr [r15 - 4]
	sub r12, rax
	mov rax, r12
	sar rax, 3
	cmp rax, rcx
	jne .L139c2c
	jmp .L139e59
.L139c29:
	sub r12, rax
.L139c2c:
	mov rax, qword ptr [rbx + 40]
	shr r12, 3
	cmp r15, rax
	jae .L139c48
	mov dword ptr [r15], r12d
	add r15, 4
	mov r12, r15
	jmp .L139dcf
.L139c48:
	mov r8, r15
	sub r8, r14
	mov r9, r8
	sar r9, 2
	lea rdx, [r9 + 1]
	mov rcx, rdx
	shr rcx, 62
	jne .L139e6b
	sub rax, r14
	movabs rsi, 9223372036854775776
	movabs rcx, 4611686018427387903
	mov r13, rax
	add rsi, 28
	sar r13
	cmp r13, rdx
	cmovbe r13, rdx
	cmp rax, rsi
	cmovae r13, rcx
	test r13, r13
	je .L139cc2
	mov qword ptr [rbp - 48], r8
	mov qword ptr [rbp - 56], r9
	cmp r13, rcx
	ja .L139e83
	lea rdi, [4*r13]
	call operator_new
	mov r9, qword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 48]
	jmp .L139cc4
.L139cc2:
	xor eax, eax
.L139cc4:
	mov dword ptr [rax + 4*r9], r12d
	lea rdx, [rax + 4*r9]
	lea rcx, [rax + 4*r13]
	lea r12, [rax + 4*r9 + 4]
	cmp r14, r15
	je .L139db3
	lea rdi, [r8 - 4]
	cmp rdi, 124
	jae .L139cf0
	mov rsi, r15
	jmp .L139da0
.L139cf0:
	add r8, rax
	mov rsi, r15
	sub rsi, r8
	cmp rsi, 128
	jae .L139d0a
	mov rsi, r15
	jmp .L139da0
.L139d0a:
	shr rdi, 2
	movabs r10, 9223372036854775776
	mov rsi, r15
	lea rax, [rax + 4*r9 - 32]
	xor r9d, r9d
	inc rdi
	and r10, rdi
	lea r8, [4*r10]
	sub rdx, r8
	sub rsi, r8
	mov r8, rdi
	and r8, -32
	neg r8
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L139d50:
	vmovups ymm0, ymmword ptr [r15 + 4*r9 - 128]
	vmovups ymm1, ymmword ptr [r15 + 4*r9 - 96]
	vmovups ymm2, ymmword ptr [r15 + 4*r9 - 64]
	vmovups ymm3, ymmword ptr [r15 + 4*r9 - 32]
	vmovups ymmword ptr [rax + 4*r9], ymm3
	vmovups ymmword ptr [rax + 4*r9 - 32], ymm2
	vmovups ymmword ptr [rax + 4*r9 - 64], ymm1
	vmovups ymmword ptr [rax + 4*r9 - 96], ymm0
	add r9, -32
	cmp r8, r9
	jne .L139d50
	cmp rdi, r10
	je .L139db3
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L139da0:
	mov eax, dword ptr [rsi - 4]
	add rsi, -4
	mov dword ptr [rdx - 4], eax
	add rdx, -4
	cmp rsi, r14
	jne .L139da0
.L139db3:
	mov qword ptr [rbx + 24], rdx
	mov qword ptr [rbx + 32], r12
	mov qword ptr [rbx + 40], rcx
	test r14, r14
	je .L139dcf
	mov rdi, r14
	vzeroupper
	call operator_delete
.L139dcf:
	mov qword ptr [rbx + 32], r12
	mov rax, qword ptr [rbx + 64]
	mov rsi, qword ptr [rbx + 56]
	mov rcx, rax
	shl rcx, 6
	cmp rsi, rcx
	jne .L139e38
	mov rcx, rsi
	lea rdi, [rbx + 48]
	inc rcx
	js .L139e79
	movabs rcx, 4611686018427387903
	cmp rsi, rcx
	jae .L139e1e
	add rcx, -63
	shl rax, 7
	and rsi, rcx
	add rsi, 64
	cmp rax, rsi
	cmova rsi, rax
	jmp .L139e2c
.L139e1e:
	movabs rsi, 9223372036854775776
	or rsi, 31
.L139e2c:
	vzeroupper
	call reserve_bit_vector
	mov rsi, qword ptr [rbx + 56]
.L139e38:
	lea rax, [rsi + 1]
	mov rcx, rsi
	mov edx, 1
	mov qword ptr [rbx + 56], rax
	shr rcx, 6
	shlx rdx, rdx, rsi
	mov rax, qword ptr [rbx + 48]
	or qword ptr [rax + 8*rcx], rdx
.L139e59:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L139e6b:
	add rbx, 24
	mov rdi, rbx
	call throw_vector_length_error_u32
	ud2
.L139e79:
	vzeroupper
	call fill_graphics_path
	ud2
.L139e83:
	call throw_bad_array_new_length
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	.size close_path_contour, . - close_path_contour
.endif

// Adds a polygon as contour with a consistent winding direction.
.ifndef FROM_C_append_oriented_polygon
	.section .text.append_oriented_polygon,"ax",@progbits
	.globl append_oriented_polygon
	.type append_oriented_polygon,@function
append_oriented_polygon:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov r14, rdi
	test edx, edx
	jle .L139f6b
	mov eax, edx
	mov ebx, edx
	mov r15, rsi
	vxorps xmm2, xmm2, xmm2
	mov ecx, 1
	xor edx, edx
	neg rax
	nop
.L139ec0:
	mov rsi, rax
	vmovss xmm1, dword ptr [r15 + 8*rcx - 4]
	vmovss xmm0, dword ptr [r15 + 8*rcx - 8]
	add rsi, rcx
	mov rsi, rcx
	cmove rsi, rdx
	vmulss xmm1, xmm1, dword ptr [r15 + 8*rsi]
	vfmsub231ss xmm1, xmm0, dword ptr [r15 + 8*rsi + 4]
	lea rsi, [rax + rcx + 1]
	inc rcx
	vaddss xmm2, xmm2, xmm1
	cmp rsi, 1
	jne .L139ec0
	test ebx, ebx
	jle .L139f6b
	vxorps xmm0, xmm0, xmm0
	xor ecx, ecx
	lea eax, [rbx - 1]
	mov rdi, r14
	vmovss dword ptr [rbp - 36], xmm2
	vucomiss xmm0, xmm2
	cmova rcx, rax
	vmovsd xmm0, qword ptr [r15 + 8*rcx]
	call path_move_to
	vmovss xmm0, dword ptr [rbp - 36]
	cmp ebx, 1
	je .L139f6b
	add ebx, -2
	mov r12d, 1
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L139f40:
	vxorps xmm1, xmm1, xmm1
	mov eax, r12d
	mov rdi, r14
	vucomiss xmm1, xmm0
	cmova eax, ebx
	cdqe
	vmovsd xmm0, qword ptr [r15 + 8*rax]
	call push_path_point
	vmovss xmm0, dword ptr [rbp - 36]
	inc r12d
	add ebx, -1
	jb .L139f40
.L139f6b:
	mov rdi, r14
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp close_path_contour
	int3
	.size append_oriented_polygon, . - append_oriented_polygon
.endif

// Computes the bounding box of all path points.
.ifndef FROM_C_get_path_bounds
	.section .text.get_path_bounds,"ax",@progbits
	.globl get_path_bounds
	.type get_path_bounds,@function
get_path_bounds:
	mov rax, qword ptr [rdi]
	mov rcx, qword ptr [rdi + 8]
	cmp rax, rcx
	je .L139fc2
	vmovsd xmm0, qword ptr [rax]
	vmovaps xmm1, xmm0
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L139fa0:
	vmovsd xmm2, qword ptr [rax]
	add rax, 8
	vminps xmm0, xmm2, xmm0
	vmaxps xmm1, xmm2, xmm1
	cmp rax, rcx
	jne .L139fa0
	vsubps xmm1, xmm1, xmm0
	vmovlhps xmm0, xmm0, xmm1
	vmovups xmmword ptr [rsi], xmm0
	ret
.L139fc2:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rsi], xmm0
	ret
	int3
	int3
	int3
	int3
	int3
	.size get_path_bounds, . - get_path_bounds
.endif

// Fills a path into pixel coverage with a winding rule inside a clip area.
.ifndef FROM_C_rasterize_path
	.section .text.rasterize_path,"ax",@progbits
	.globl rasterize_path
	.type rasterize_path,@function
rasterize_path:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov r13, qword ptr [rdi]
	mov rbx, qword ptr [rdi + 8]
	mov r15, rdi
	cmp r13, rbx
	je .L13a01b
	vmovsd xmm1, qword ptr [r13]
	mov rax, r13
	vmovaps xmm0, xmm1
.L13a000:
	vmovsd xmm2, qword ptr [rax]
	add rax, 8
	vminps xmm0, xmm2, xmm0
	vmaxps xmm1, xmm2, xmm1
	cmp rax, rbx
	jne .L13a000
	vsubps xmm1, xmm1, xmm0
	jmp .L13a023
.L13a01b:
	vxorps xmm1, xmm1, xmm1
	vxorps xmm0, xmm0, xmm0
.L13a023:
	vroundps xmm2, xmm0, 9
	vaddps xmm0, xmm1, xmm0
	vroundps xmm0, xmm0, 10
	vcvttps2dq xmm1, xmm2
	vmovd xmm2, esi
	vcvttps2dq xmm0, xmm0
	vpinsrd xmm2, xmm2, edx, 1
	vpmaxsd xmm2, xmm1, xmm2
	vpcmpeqd xmm1, xmm1, xmm1
	vpsubd xmm0, xmm0, xmm1
	vmovd xmm1, ecx
	vpinsrd xmm1, xmm1, r8d, 1
	vpminsd xmm0, xmm0, xmm1
	vpsubd xmm0, xmm0, xmm2
	vpunpcklqdq xmm1, xmm2, xmm0
	vmovdqu xmmword ptr [r9], xmm1
	vpbroadcastd xmm1, dword ptr [rip + int_16c83c]
	vpcmpgtd xmm1, xmm1, xmm0
	vpmovsxdq xmm1, xmm1
	vtestpd xmm1, xmm1
	je .L13a09c
	mov qword ptr [r9 + 8], 0
	mov rax, qword ptr [r9 + 16]
	mov qword ptr [r9 + 24], rax
	jmp .L13a3e8
.L13a09c:
	vmovd eax, xmm0
	vpextrd ecx, xmm0, 1
	vmovd dword ptr [rbp - 48], xmm0
	vpextrd dword ptr [rbp - 44], xmm0, 1
	vpxor xmm0, xmm0, xmm0
	vmovdqa xmmword ptr [rbp - 208], xmm2
	mov qword ptr [rbp - 112], r9
	mov qword ptr [rbp - 80], 0
	vmovdqa xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 104], rax
	add eax, 2
	imul eax, ecx
	test eax, eax
	js .L13a3fd
	mov r14d, eax
	lea r12, [4*r14]
	mov rdi, r12
	call operator_new
	lea r14, [rax + 4*r14]
	mov rdi, rax
	xor esi, esi
	mov rdx, r12
	mov qword ptr [rbp - 96], rax
	mov qword ptr [rbp - 80], r14
	call memset
	vmovaps xmm1, xmmword ptr [rbp - 208]
	lea rax, [rbp - 64]
	mov qword ptr [rbp - 88], r14
	mov dword ptr [rbp - 52], 0
	mov qword ptr [rbp - 184], rax
	lea rax, [rbp - 60]
	mov qword ptr [rbp - 176], rax
	lea rax, [rbp - 44]
	mov qword ptr [rbp - 168], rax
	lea rax, [rbp - 96]
	mov qword ptr [rbp - 160], rax
	lea rax, [rbp - 48]
	mov qword ptr [rbp - 152], rax
	lea rax, [rbp - 56]
	mov qword ptr [rbp - 144], rax
	lea rax, [rbp - 52]
	mov qword ptr [rbp - 136], rax
	lea rax, [rbp - 184]
	vcvtdq2ps xmm0, xmm1
	mov qword ptr [rbp - 128], rax
	mov qword ptr [rbp - 120], r15
	vmovss dword ptr [rbp - 64], xmm0
	vshufps xmm0, xmm1, xmm1, 85
	vcvtdq2ps xmm0, xmm0
	vmovss dword ptr [rbp - 60], xmm0
	vcvtsi2ss xmm0, xmm3, dword ptr [rbp - 104]
	vmovss dword ptr [rbp - 56], xmm0
	mov r14, qword ptr [r15 + 24]
	mov r12, qword ptr [r15 + 32]
	cmp r14, r12
	je .L13a1e0
	lea rbx, [rbp - 136]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13a1c0:
	mov esi, dword ptr [r14]
	mov rdi, rbx
	call extend_coverage_rows
	add r14, 4
	cmp r14, r12
	jne .L13a1c0
	mov eax, dword ptr [rbp - 52]
	mov r13, qword ptr [r15]
	mov rbx, qword ptr [r15 + 8]
	jmp .L13a1e2
.L13a1e0:
	xor eax, eax
.L13a1e2:
	sub rbx, r13
	sar rbx, 3
	cmp rbx, rax
	jbe .L13a1fc
	lea rdi, [rbp - 136]
	mov esi, ebx
	call extend_coverage_rows
.L13a1fc:
	mov r8, qword ptr [rbp - 112]
	movsxd rax, dword ptr [rbp - 48]
	movsxd rdi, dword ptr [rbp - 44]
	imul rax, rdi
	mov rcx, qword ptr [r8 + 16]
	mov rdx, qword ptr [r8 + 24]
	lea rbx, [r8 + 16]
	sub rdx, rcx
	mov rsi, rax
	sub rsi, rdx
	jbe .L13a230
	mov rdi, rbx
	call vector_append_zero_bytes
	mov edi, dword ptr [rbp - 44]
	jmp .L13a239
.L13a230:
	jae .L13a239
	add rcx, rax
	mov qword ptr [r8 + 24], rcx
.L13a239:
	test edi, edi
	jle .L13a3d3
	vbroadcastss xmm0, dword ptr [rip + int_16c9d8]
	vmovss xmm1, dword ptr [rip + int_16c594]
	vmovss xmm2, dword ptr [rip + int_16c700]
	vmovss xmm3, dword ptr [rip + int_16c5e8]
	vmovss xmm4, dword ptr [rip + int_16c738]
	vmovss xmm5, dword ptr [rip + int_16c898]
	vbroadcastss xmm6, dword ptr [rip + int_16c898]
	movzx eax, byte ptr [rbp + 16]
	mov esi, dword ptr [rbp - 48]
	xor ecx, ecx
	movabs rdx, 72340172838076673
	jmp .L13a29d
.L13a290:
	mov edi, dword ptr [rbp - 44]
.L13a293:
	inc ecx
	cmp ecx, edi
	jge .L13a3d3
.L13a29d:
	test esi, esi
	jle .L13a293
	lea edi, [rsi + 2]
	mov r8, qword ptr [rbp - 96]
	vxorps xmm7, xmm7, xmm7
	xor r11d, r11d
	imul edi, ecx
	movsxd rdi, edi
	lea rdi, [r8 + 4*rdi]
	mov r8d, esi
	imul r8d, ecx
	movsxd r8, r8d
	add r8, qword ptr [rbx]
	jmp .L13a2db
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13a2d0:
	mov esi, dword ptr [rbp - 48]
.L13a2d3:
	mov r11d, r9d
	cmp r9d, esi
	jge .L13a290
.L13a2db:
	lea r9d, [r11 + 8]
	cmp r9d, esi
	jg .L13a2f8
	movsxd r10, r11d
	vmovdqu ymm8, ymmword ptr [rdi + 4*r10]
	vptest ymm8, ymm8
	je .L13a378
.L13a2f8:
	cmp esi, r11d
	jle .L13a370
	cmp r9d, esi
	cmovl esi, r9d
	movsxd r9, r11d
	movsxd rsi, esi
	jmp .L13a336
	.byte 0x0f,0x1f,0x40,0x00
.L13a310:
	vmovaps xmm9, xmm5
	vfmadd213ss xmm9, xmm8, xmm2
	vcmpless xmm8, xmm1, xmm8
	vblendvps xmm8, xmm9, xmm6, xmm8
	vcvttss2si r10d, xmm8
	mov byte ptr [r8 + r9], r10b
	inc r9
	cmp r9, rsi
	jge .L13a2d0
.L13a336:
	vaddss xmm7, xmm7, dword ptr [rdi + 4*r9]
	vandps xmm8, xmm7, xmm0
	test al, al
	je .L13a310
	vucomiss xmm8, xmm1
	jbe .L13a310
	vmulss xmm9, xmm8, xmm2
	vroundss xmm9, xmm9, xmm9, 9
	vfmadd132ss xmm9, xmm8, xmm3
	vsubss xmm8, xmm4, xmm9
	vcmpltss xmm10, xmm1, xmm9
	vblendvps xmm8, xmm9, xmm8, xmm10
	jmp .L13a310
	.byte 0x0f,0x1f,0x40,0x00
.L13a370:
	mov r9d, r11d
	jmp .L13a2d3
.L13a378:
	vandps xmm8, xmm7, xmm0
	test al, al
	je .L13a3a6
	vucomiss xmm8, xmm1
	jbe .L13a3a6
	vmulss xmm9, xmm8, xmm2
	vroundss xmm9, xmm9, xmm9, 9
	vfmadd132ss xmm9, xmm8, xmm3
	vsubss xmm8, xmm4, xmm9
	vcmpltss xmm10, xmm1, xmm9
	vblendvps xmm8, xmm9, xmm8, xmm10
.L13a3a6:
	vmovaps xmm9, xmm5
	add r10, r8
	vfmadd213ss xmm9, xmm8, xmm2
	vcmpless xmm8, xmm1, xmm8
	vblendvps xmm8, xmm9, xmm6, xmm8
	vcvttss2si r11d, xmm8
	movzx r11d, r11b
	imul r11, rdx
	mov qword ptr [r10], r11
	jmp .L13a2d3
.L13a3d3:
	mov rdi, qword ptr [rbp - 96]
	test rdi, rdi
	je .L13a3e8
	mov qword ptr [rbp - 88], rdi
	vzeroupper
	call operator_delete
.L13a3e8:
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L13a3fd:
	lea rdi, [rbp - 96]
	call throw_vector_length_error_int
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size rasterize_path, . - rasterize_path
.endif

// Unsure: computes further entries of a lazily built table up to a given index.
.ifndef FROM_C_extend_coverage_rows
	.section .text.extend_coverage_rows,"ax",@progbits
	.globl extend_coverage_rows
	.type extend_coverage_rows,@function
extend_coverage_rows:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov rax, qword ptr [rdi]
	mov dword ptr [rsp - 112], esi
	mov r15d, dword ptr [rax]
	mov qword ptr [rsp - 80], rax
	cmp r15d, esi
	jae .L13a830
	mov r14, qword ptr [rdi + 8]
	mov rax, qword ptr [rdi + 16]
	vbroadcastss xmm4, dword ptr [rip + int_16c594]
	vbroadcastss xmm0, dword ptr [rip + int_16c684]
	vmovss xmm1, dword ptr [rip + int_16c700]
	mov r9d, dword ptr [rsp - 112]
	vxorps xmm2, xmm2, xmm2
	mov r10, r15
	mov qword ptr [rsp - 96], r15
	mov rsi, qword ptr [rax]
	mov rcx, qword ptr [r14 + 8]
	mov qword ptr [rsp - 48], rcx
	vmovaps xmmword ptr [rsp - 24], xmm0
	mov qword ptr [rsp - 104], rsi
	vmovaps xmmword ptr [rsp - 40], xmm4
	jmp .L13a499
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13a490:
	cmp r10, r9
	je .L13a830
.L13a499:
	vmovsd xmm3, qword ptr [rsi + 8*r10]
	inc r10
	mov rcx, qword ptr [rsp - 48]
	mov eax, r15d
	cmp r10, r9
	cmovb eax, r10d
	vmovsd xmm6, qword ptr [rsi + 8*rax]
	vmovss xmm8, dword ptr [rcx]
	vmovshdup xmm5, xmm3
	vmovshdup xmm7, xmm6
	vsubss xmm5, xmm5, xmm8
	vsubss xmm7, xmm7, xmm8
	vucomiss xmm5, xmm7
	jne .L13a4d4
	jnp .L13a490
.L13a4d4:
	mov rax, qword ptr [r14]
	vmovaps xmm0, xmmword ptr [rsp - 24]
	vmovss xmm8, dword ptr [rax]
	vsubss xmm3, xmm3, xmm8
	vsubss xmm6, xmm6, xmm8
	vinsertps xmm3, xmm3, xmm5, 16
	vcmpltss xmm5, xmm5, xmm7
	vinsertps xmm6, xmm6, xmm7, 16
	vblendvps xmm7, xmm0, xmm4, xmm5
	vucomiss xmm2, xmm7
	ja .L13a50e
	vmovaps xmm5, xmm6
	jmp .L13a516
.L13a50e:
	vmovaps xmm5, xmm3
	vmovaps xmm3, xmm6
.L13a516:
	vmovshdup xmm8, xmm5
	vucomiss xmm2, xmm8
	jae .L13a490
	mov rax, qword ptr [r14 + 16]
	vmovshdup xmm6, xmm3
	mov eax, dword ptr [rax]
	vxorps xmm12, xmm12, xmm12
	vcvtsi2ss xmm9, xmm12, eax
	vucomiss xmm6, xmm9
	jae .L13a490
	vsubss xmm5, xmm5, xmm3
	vsubss xmm9, xmm8, xmm6
	vucomiss xmm2, xmm6
	vdivss xmm0, xmm5, xmm9
	jbe .L13a565
	vfnmadd231ss xmm3, xmm6, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x61,0x0c,0x1d,0xab,0x1a,0x03,0x00,0x0e
.else
	.byte 0xc4,0xe3,0x61,0x0c,0x1d,0x4b,0x1b,0x03,0x00,0x0e
.endif
.L13a565:
	vroundss xmm5, xmm8, xmm8, 10
	vmovss xmm9, dword ptr [rip + int_16c594]
	vmovshdup xmm10, xmm3
	vcvttss2si r11d, xmm5
	cmp eax, r11d
	cmovl r11d, eax
	vcvttss2si eax, xmm10
	cmp r11d, eax
	jle .L13a490
	mov rcx, qword ptr [r14 + 24]
	mov rdi, qword ptr [r14 + 32]
	mov rdx, qword ptr [r14 + 40]
	vmovss dword ptr [rsp - 108], xmm0
	mov qword ptr [rsp - 56], rcx
	mov qword ptr [rsp - 64], rdi
	mov qword ptr [rsp - 72], rdx
	jmp .L13a5fd
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13a5c0:
	vaddss xmm5, xmm13, xmm5
	mov r13d, eax
	vfmsub231ss xmm3, xmm5, xmm1
	vsubss xmm5, xmm9, xmm3
.L13a5d0:
	movsxd rax, edx
	vfmadd213ss xmm5, xmm12, dword ptr [r12 + 4*rax]
	vmovss dword ptr [r12 + 4*rax], xmm5
	movsxd rax, r13d
	vfmadd213ss xmm3, xmm12, dword ptr [r12 + 4*rax]
	vmovss dword ptr [r12 + 4*rax], xmm3
	vmovaps xmm3, xmm11
.L13a5f2:
	mov eax, ebp
	cmp ebp, r11d
	je .L13a490
.L13a5fd:
	lea ebp, [rax + 1]
	vcvtsi2ss xmm5, xmm2, eax
	vcvtsi2ss xmm6, xmm2, ebp
	vmaxss xmm5, xmm10, xmm5
	vminss xmm6, xmm8, xmm6
	vsubss xmm11, xmm6, xmm5
	vucomiss xmm2, xmm11
	jae .L13a5f2
	mov rcx, qword ptr [rsp - 64]
	vmulss xmm12, xmm11, xmm7
	vfmadd213ss xmm11, xmm0, xmm3
	mov ecx, dword ptr [rcx]
	vminss xmm5, xmm11, xmm3
	vmaxss xmm3, xmm11, xmm3
	vmaxss xmm5, xmm2, xmm5
	vmaxss xmm3, xmm2, xmm3
	add ecx, 2
	imul ecx, eax
	mov rax, qword ptr [rsp - 72]
	movsxd r8, ecx
	mov rcx, qword ptr [rsp - 56]
	vmovss xmm6, dword ptr [rax]
	mov rdi, qword ptr [rcx]
	lea r12, [rdi + 4*r8]
	vminss xmm5, xmm6, xmm5
	vminss xmm13, xmm6, xmm3
	vroundss xmm3, xmm5, xmm5, 9
	vroundss xmm6, xmm13, xmm13, 10
	vcvttss2si edx, xmm3
	vcvttss2si r13d, xmm6
	lea eax, [rdx + 1]
	cmp eax, r13d
	jge .L13a5c0
	vsubss xmm6, xmm13, xmm5
	vsubss xmm3, xmm5, xmm3
	movsxd rcx, edx
	vmovss xmm0, dword ptr [r12 + 4*rcx]
	vdivss xmm15, xmm9, xmm6
	vsubss xmm5, xmm9, xmm3
	vmulss xmm14, xmm15, xmm1
	vmulss xmm6, xmm14, xmm5
	vmulss xmm5, xmm5, xmm6
	vfmadd231ss xmm0, xmm12, xmm5
	vmovss dword ptr [r12 + 4*rcx], xmm0
	lea ecx, [rdx + 2]
	cmp ecx, r13d
	je .L13a7fe
	vmovss xmm0, dword ptr [rip + int_16c648]
	cdqe
	vsubss xmm3, xmm0, xmm3
	vmulss xmm3, xmm15, xmm3
	vsubss xmm5, xmm3, xmm5
	vfmadd213ss xmm5, xmm12, dword ptr [r12 + 4*rax]
	vmovss dword ptr [r12 + 4*rax], xmm5
	lea eax, [r13 - 1]
	cmp ecx, eax
	jge .L13a7e9
	mov rsi, r14
	movsxd r14, ecx
	mov ecx, r13d
	sub ecx, edx
	add ecx, -4
	cmp ecx, 31
	jae .L13a70e
	mov rbx, r14
	mov r14, rsi
	mov rsi, qword ptr [rsp - 104]
	jmp .L13a7b8
.L13a70e:
	inc rcx
	vbroadcastss ymm6, xmm12
	vbroadcastss ymm5, xmm15
	mov rbx, rcx
	and rbx, -32
	lea r15, [rbx + r14]
	shl r14, 2
	lea r14, [r14 + 4*r8]
	mov qword ptr [rsp - 88], r15
	xor r15d, r15d
	lea r14, [rdi + r14 + 96]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L13a740:
	vmovups ymm0, ymmword ptr [r14 + 4*r15 - 96]
	vmovups ymm1, ymmword ptr [r14 + 4*r15 - 64]
	vmovups ymm4, ymmword ptr [r14 + 4*r15 - 32]
	vmovups ymm9, ymmword ptr [r14 + 4*r15]
	vfmadd231ps ymm0, ymm6, ymm5
	vfmadd231ps ymm1, ymm6, ymm5
	vfmadd231ps ymm4, ymm6, ymm5
	vfmadd231ps ymm9, ymm6, ymm5
	vmovups ymmword ptr [r14 + 4*r15 - 96], ymm0
	vmovups ymmword ptr [r14 + 4*r15 - 64], ymm1
	vmovups ymmword ptr [r14 + 4*r15 - 32], ymm4
	vmovups ymmword ptr [r14 + 4*r15], ymm9
	add r15, 32
	cmp rbx, r15
	jne .L13a740
	vmovaps xmm4, xmmword ptr [rsp - 40]
	vmovss xmm9, dword ptr [rip + int_16c594]
	mov r14, rsi
	mov r15, qword ptr [rsp - 96]
	mov rsi, qword ptr [rsp - 104]
	cmp rcx, rbx
	mov rbx, qword ptr [rsp - 88]
	je .L13a7e9
.L13a7b8:
	mov ecx, ebx
	shl r8, 2
	not ecx
	lea r8, [r8 + 4*rbx]
	add rdi, r8
	add ecx, r13d
	xor r8d, r8d
	nop dword ptr [rax]
.L13a7d0:
	vmovss xmm0, dword ptr [rdi + 4*r8]
	vfmadd231ss xmm0, xmm12, xmm15
	vmovss dword ptr [rdi + 4*r8], xmm0
	inc r8
	cmp ecx, r8d
	jne .L13a7d0
.L13a7e9:
	mov ecx, r13d
	sub ecx, edx
	add ecx, -3
	vcvtsi2ss xmm0, xmm2, ecx
	vfmadd213ss xmm15, xmm0, xmm3
	vmovaps xmm5, xmm15
.L13a7fe:
	vcvtsi2ss xmm0, xmm2, r13d
	mov edx, eax
	vsubss xmm0, xmm13, xmm0
	vaddss xmm0, xmm9, xmm0
	vmulss xmm1, xmm14, xmm0
	vmulss xmm3, xmm0, xmm1
	vsubss xmm0, xmm9, xmm5
	vmovss xmm1, dword ptr [rip + int_16c700]
	vsubss xmm5, xmm0, xmm3
	vmovss xmm0, dword ptr [rsp - 108]
	jmp .L13a5d0
.L13a830:
	mov rax, qword ptr [rsp - 80]
	mov ecx, dword ptr [rsp - 112]
	mov dword ptr [rax], ecx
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
	.size extend_coverage_rows, . - extend_coverage_rows
.endif

// Prepares per-contour data for outlining a path with a line width.
.ifndef FROM_C_stroke_path_outline
	.section .text.stroke_path_outline,"ax",@progbits
	.globl stroke_path_outline
	.type stroke_path_outline,@function
stroke_path_outline:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	lea rax, [rbp - 28]
	lea rcx, [rbp - 48]
	lea rdx, [rbp - 36]
	vmovss dword ptr [rbp - 36], xmm0
	vmovss dword ptr [rbp - 32], xmm1
	mov qword ptr [rbp - 48], rsi
	mov dword ptr [rbp - 28], 0
	mov rbx, rdi
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 80], rdi
	mov qword ptr [rbp - 72], rcx
	lea rcx, [rbp - 32]
	mov qword ptr [rbp - 64], rdx
	mov qword ptr [rbp - 56], rcx
	mov rax, qword ptr [rdi + 24]
	cmp qword ptr [rdi + 32], rax
	je .L13a8f0
	xor r15d, r15d
	lea r14, [rbp - 88]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L13a8b0:
	mov rdi, qword ptr [rbx + 48]
	mov rcx, r15
	mov esi, dword ptr [rax + 4*r15]
	xor edx, edx
	shr rcx, 6
	mov rax, qword ptr [rdi + 8*rcx]
	mov rdi, r14
	bt rax, r15
	setb dl
	call stroke_contours_up_to
	mov rax, qword ptr [rbx + 24]
	mov rcx, qword ptr [rbx + 32]
	inc r15
	sub rcx, rax
	sar rcx, 2
	cmp r15, rcx
	jb .L13a8b0
	mov eax, dword ptr [rbp - 28]
	jmp .L13a8f2
.L13a8f0:
	xor eax, eax
.L13a8f2:
	mov rsi, qword ptr [rbx + 8]
	sub rsi, qword ptr [rbx]
	sar rsi, 3
	cmp rsi, rax
	jbe .L13a90d
	lea rdi, [rbp - 88]
	xor edx, edx
	call stroke_contours_up_to
.L13a90d:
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
	.size stroke_path_outline, . - stroke_path_outline
.endif

// Unsure: processes further contours of the outline up to a given index.
.ifndef FROM_C_stroke_contours_up_to
	.section .text.stroke_contours_up_to,"ax",@progbits
	.globl stroke_contours_up_to
	.type stroke_contours_up_to,@function
stroke_contours_up_to:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov rax, qword ptr [rdi]
	mov dword ptr [rbp - 64], edx
	mov edx, dword ptr [rax]
	cmp edx, esi
	jae .L13acca
	vbroadcastss xmm0, dword ptr [rip + int_16c9d8]
	mov dword ptr [rbp - 60], esi
	mov esi, esi
	lea r12, [rbp - 44]
	lea r13, [rbp - 72]
	mov qword ptr [rbp - 96], rdi
	mov qword ptr [rbp - 88], rsi
	vmovaps xmmword ptr [rbp - 208], xmm0
	jmp .L13a979
	.byte 0x0f,0x1f,0x40,0x00
.L13a970:
	cmp rdx, rsi
	je .L13acc4
.L13a979:
	mov rax, qword ptr [rdi + 8]
	mov rcx, qword ptr [rdi + 16]
	vmovaps xmm1, xmmword ptr [rbp - 208]
	mov qword ptr [rbp - 56], rdx
	mov rax, qword ptr [rax]
	mov rbx, qword ptr [rcx]
	mov rcx, qword ptr [rdi + 24]
	vmovsd xmm2, qword ptr [rax + 8*rdx]
	mov rax, qword ptr [rdi + 32]
	vmovss xmm0, dword ptr [rcx]
	mov ecx, 1
	vmovss xmm3, dword ptr [rax]
	vmovaps xmmword ptr [rbp - 160], xmm0
	vandps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 128], xmm2
	vandps xmm1, xmm3, xmm1
	vmovaps xmmword ptr [rbp - 144], xmm3
	vaddss xmm0, xmm0, xmm1
	vmulss xmm0, xmm0, dword ptr [rip + int_16c688]
	vsqrtss xmm0, xmm0, xmm0
	vmulss xmm0, xmm0, dword ptr [rip + web_pages_int_16c978]
	vcvttss2si eax, xmm0
	vmovshdup xmm0, xmm2
	vmovaps xmmword ptr [rbp - 112], xmm0
	cmp eax, 2
	cmovge ecx, eax
	cmp eax, 23
	mov eax, 96
	lea r14d, [4*rcx + 4]
	cmovge r14d, eax
	test r14d, r14d
	jle .L13aae7
	vcvtsi2ss xmm0, xmm10, r14d
	vxorps xmm1, xmm1, xmm1
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 76]
	vmovss dword ptr [rbp - 68], xmm0
	vdivss xmm0, xmm1, xmm0
	call compute_sincos_floats
	vmovss xmm1, dword ptr [rbp - 76]
	vmovaps xmm3, xmmword ptr [rbp - 160]
	vmovss xmm0, dword ptr [rbp - 80]
	mov rdi, rbx
	vmovaps xmm2, xmm1
	vfmadd213ss xmm2, xmm3, dword ptr [rbp - 128]
	vxorps xmm3, xmm3, xmm3
	vfmadd213ss xmm1, xmm3, dword ptr [rbp - 112]
	vfmadd231ss xmm1, xmm0, dword ptr [rbp - 144]
	vfmadd231ss xmm2, xmm0, xmm3
	vinsertps xmm0, xmm2, xmm1, 16
	call path_move_to
	mov r15d, 1
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L13aa80:
	vcvtsi2ss xmm0, xmm10, r15d
	vmulss xmm0, xmm0, dword ptr [rip + web_pages_int_16c568]
	mov rdi, r12
	mov rsi, r13
	vdivss xmm0, xmm0, dword ptr [rbp - 68]
	call compute_sincos_floats
	vmovss xmm1, dword ptr [rbp - 72]
	vmovaps xmm3, xmmword ptr [rbp - 160]
	vmovss xmm0, dword ptr [rbp - 44]
	mov rdi, rbx
	vmovaps xmm2, xmm1
	vfmadd213ss xmm2, xmm3, dword ptr [rbp - 128]
	vxorps xmm3, xmm3, xmm3
	vfmadd213ss xmm1, xmm3, dword ptr [rbp - 112]
	vfmadd231ss xmm1, xmm0, dword ptr [rbp - 144]
	vfmadd231ss xmm2, xmm0, xmm3
	vinsertps xmm0, xmm2, xmm1, 16
	call push_path_point
	inc r15d
	cmp r14d, r15d
	jne .L13aa80
.L13aae7:
	mov rdi, rbx
	call close_path_contour
	mov rdx, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 88]
	mov rdi, qword ptr [rbp - 96]
	inc rdx
	cmp rdx, rsi
	jb .L13ab0d
	cmp byte ptr [rbp - 64], 0
	je .L13acc4
.L13ab0d:
	mov eax, edx
	cmp rdx, rsi
	jb .L13ab19
	mov rax, qword ptr [rdi]
	mov eax, dword ptr [rax]
.L13ab19:
	mov rcx, qword ptr [rdi + 8]
	mov r8, qword ptr [rdi + 24]
	mov eax, eax
	vmovaps xmm9, xmmword ptr [rbp - 128]
	vmovss xmm8, dword ptr [rip + int_16c9ac]
	mov rcx, qword ptr [rcx]
	vmovss xmm2, dword ptr [r8]
	vmovss xmm0, dword ptr [rcx + 8*rax]
	vmovss xmm1, dword ptr [rcx + 8*rax + 4]
	mov rcx, qword ptr [rdi + 32]
	vsubss xmm5, xmm1, dword ptr [rbp - 112]
	vsubss xmm3, xmm0, xmm9
	vdivss xmm4, xmm3, xmm2
	vmovss xmm3, dword ptr [rcx]
	vdivss xmm5, xmm5, xmm3
	vmulss xmm6, xmm5, xmm5
	vfmadd231ss xmm6, xmm4, xmm4
	vsqrtss xmm6, xmm6, xmm6
	vucomiss xmm8, xmm6
	ja .L13a970
	vbroadcastss xmm7, dword ptr [rip + int_16c7a0]
	vinsertps xmm2, xmm2, xmm3, 16
	vinsertps xmm0, xmm9, xmm0, 32
	xor r14d, r14d
	xor r15d, r15d
	mov qword ptr [rbp - 56], rdx
	vinsertps xmm0, xmm0, xmm1, 48
	vpermpd ymm0, ymm0, 20
	vxorps xmm5, xmm5, xmm7
	vxorps xmm7, xmm7, xmm7
	vinsertps xmm4, xmm5, xmm4, 28
	vbroadcastss xmm5, xmm6
	vdivps xmm4, xmm4, xmm5
	vmulps xmm2, xmm2, xmm4
	vbroadcastsd ymm2, xmm2
	vaddps ymm1, ymm0, ymm2
	vsubps ymm0, ymm0, ymm2
	vblendps ymm2, ymm1, ymm0, 240
	vmovshdup xmm3, xmm1
	vextractf128 xmm0, ymm0, 1
	vshufps xmm5, xmm1, xmm1, 255
	vmovups ymmword ptr [rbp - 192], ymm2
	vshufpd xmm2, xmm1, xmm1, 1
	vmovshdup xmm6, xmm0
	vmulss xmm4, xmm3, xmm2
	mov rax, qword ptr [rdi + 16]
	vfmsub231ss xmm4, xmm1, xmm5
	vmulss xmm5, xmm5, xmm0
	mov r12, qword ptr [rax]
	vfmsub231ss xmm5, xmm6, xmm2
	vaddss xmm4, xmm4, xmm7
	mov rdi, r12
	vaddss xmm2, xmm4, xmm5
	vshufpd xmm4, xmm0, xmm0, 1
	vmulss xmm5, xmm6, xmm4
	vshufps xmm6, xmm0, xmm0, 255
	vmulss xmm1, xmm6, xmm1
	vfmsub231ss xmm5, xmm6, xmm0
	vfmsub231ss xmm1, xmm4, xmm3
	vaddss xmm0, xmm2, xmm5
	vaddss xmm0, xmm0, xmm1
	vucomiss xmm7, xmm0
	seta r15b
	setbe r14b
	lea ebx, [8*r15]
	lea eax, [rbx + 2*rbx]
	vmovsd xmm0, qword ptr [rbp + rax - 192]
	vzeroupper
	call path_move_to
	lea rax, [rbp - 192]
	mov rdi, r12
	vmovsd xmm0, qword ptr [rbx + rax + 8]
	mov rbx, r12
	lea r12, [rbp - 44]
	call push_path_point
	mov eax, 2
	mov rdi, rbx
	sub eax, r15d
	vmovsd xmm0, qword ptr [rbp + 8*rax - 192]
	call push_path_point
	shl r14d, 3
	mov rdi, rbx
	lea eax, [r14 + 2*r14]
	vmovsd xmm0, qword ptr [rbp + rax - 192]
	call push_path_point
	mov rdi, rbx
	call close_path_contour
	mov rsi, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 96]
	jmp .L13a970
.L13acc4:
	mov rax, qword ptr [rdi]
	mov esi, dword ptr [rbp - 60]
.L13acca:
	mov dword ptr [rax], esi
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size stroke_contours_up_to, . - stroke_contours_up_to
.endif

// Parses SVG path text into path contours and draws it.
.ifndef FROM_C_parse_svg_path
	.section .text.parse_svg_path,"ax",@progbits
	.globl parse_svg_path
	.type parse_svg_path,@function
parse_svg_path:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 344
	test byte ptr [rdi], 1
	mov r12, rdx
	mov r14, rsi
	je .L13ad05
	mov rdi, qword ptr [rdi + 16]
	jmp .L13ad08
.L13ad05:
	inc rdi
.L13ad08:
	vxorps xmm0, xmm0, xmm0
	xor eax, eax
	lea r15, [rip + jpt_13ADC2]
	movabs r13, 17596481025536
	vxorps xmm1, xmm1, xmm1
	xor edx, edx
	mov qword ptr [rbp - 56], rdi
	vmovaps xmmword ptr [rbp - 304], xmm0
	vmovaps xmmword ptr [rbp - 208], xmm0
	jmp .L13ad47
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L13ad40:
	inc rdi
	mov qword ptr [rbp - 56], rdi
.L13ad47:
	movzx ecx, byte ptr [rdi]
	cmp rcx, 44
	ja .L13ad5f
	bt r13, rcx
	jb .L13ad40
	test rcx, rcx
	je .L13c16e
.L13ad5f:
	or cl, 32
	add cl, -97
	cmp cl, 25
	ja .L13ad7a
	lea rcx, [rdi + 1]
	mov qword ptr [rbp - 56], rcx
	movzx edx, byte ptr [rdi]
	mov rdi, rcx
	jmp .L13ad97
.L13ad7a:
	cmp dl, 77
	je .L13aeb5
	movzx ecx, dl
	cmp ecx, 109
	je .L13aeb1
	test ecx, ecx
	je .L13c16e
.L13ad97:
	vmovaps xmm2, xmm1
	cmp dl, 97
	jge .L13ada4
	vxorps xmm2, xmm2, xmm2
.L13ada4:
	mov ebx, edx
	or bl, 32
	movzx ecx, bl
	add ecx, -97
	cmp ecx, 25
	ja .L13c16e
	movsxd rcx, dword ptr [r15 + 4*rcx]
	mov dword ptr [rbp - 60], edx
	add rcx, r15
	jmp rcx
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13add0:
	inc rdi
	movzx eax, byte ptr [rdi - 1]
	cmp rax, 44
	ja .L13b2a8
	bt r13, rax
	jae .L13b2a8
	mov qword ptr [rbp - 56], rdi
	jmp .L13add0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13ae00:
	inc rdi
	movzx eax, byte ptr [rdi - 1]
	cmp rax, 44
	ja .L13afde
	bt r13, rax
	jae .L13afde
	mov qword ptr [rbp - 56], rdi
	jmp .L13ae00
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13ae30:
	inc rdi
	movzx eax, byte ptr [rdi - 1]
	cmp rax, 44
	ja .L13b06e
	bt r13, rax
	jae .L13b06e
	mov qword ptr [rbp - 56], rdi
	jmp .L13ae30
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13ae60:
	inc rdi
	movzx eax, byte ptr [rdi - 1]
	cmp rax, 44
	ja .L13b0f3
	bt r13, rax
	jae .L13b0f3
	mov qword ptr [rbp - 56], rdi
	jmp .L13ae60
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13ae90:
	inc rdi
	movzx eax, byte ptr [rdi - 1]
	cmp rax, 44
	ja .L13b3f1
	bt r13, rax
	jae .L13b3f1
	mov qword ptr [rbp - 56], rdi
	jmp .L13ae90
.L13aeb1:
	mov dl, 108
	jmp .L13aed4
.L13aeb5:
	mov dl, 76
	vxorps xmm1, xmm1, xmm1
	jmp .L13aed4
	vmovaps xmm1, xmm2
	jmp .L13aed4
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13aed0:
	mov qword ptr [rbp - 56], rdi
.L13aed4:
	inc rdi
	movzx eax, byte ptr [rdi - 1]
	cmp rax, 44
	ja .L13aee7
	bt r13, rax
	jb .L13aed0
.L13aee7:
	mov rax, r14
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	mov r14, r12
	vmovaps xmmword ptr [rbp - 112], xmm1
	mov r15d, edx
	mov dword ptr [rbp - 44], 0
	mov r12, rax
	call parse_svg_number
	mov rcx, qword ptr [rbp - 56]
	test al, al
	jne .L13af20
	cmp byte ptr [rcx], 0
	je .L13af20
	inc rcx
	mov qword ptr [rbp - 56], rcx
.L13af20:
	vmovss xmm0, dword ptr [rbp - 44]
	vmovaps xmmword ptr [rbp - 80], xmm0
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L13af30:
	inc rcx
	movzx eax, byte ptr [rcx - 1]
	cmp rax, 44
	ja .L13af49
	bt r13, rax
	jae .L13af49
	mov qword ptr [rbp - 56], rcx
	jmp .L13af30
.L13af49:
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	mov dword ptr [rbp - 44], 0
	call parse_svg_number
	test al, al
	jne .L13af71
	mov rax, qword ptr [rbp - 56]
	cmp byte ptr [rax], 0
	je .L13af71
	inc rax
	mov qword ptr [rbp - 56], rax
.L13af71:
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovsd xmm2, qword ptr [r12 + 8]
	vmovsd xmm1, qword ptr [r12]
	mov rdi, r14
	vinsertps xmm0, xmm0, dword ptr [rbp - 44], 16
	vaddps xmm3, xmm0, xmmword ptr [rbp - 112]
	vmovshdup xmm0, xmm3
	vmovaps xmmword ptr [rbp - 160], xmm3
	vbroadcastss xmm3, xmm3
	vmulps xmm0, xmm0, xmm2
	vmovsd xmm2, qword ptr [r12 + 16]
	vfmadd213ps xmm3, xmm1, xmm0
	vaddps xmm0, xmm2, xmm3
	call push_path_point
	vmovaps xmm1, xmmword ptr [rbp - 160]
	mov rax, r12
	mov edx, r15d
	mov r12, r14
	mov bl, 108
	lea r15, [rip + jpt_13ADC2]
	mov r14, rax
	jmp .L13bce9
.L13afde:
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	vmovaps xmmword ptr [rbp - 80], xmm2
	vmovaps xmmword ptr [rbp - 112], xmm1
	mov dword ptr [rbp - 44], 0
	call parse_svg_number
	test al, al
	jne .L13b010
	mov rax, qword ptr [rbp - 56]
	cmp byte ptr [rax], 0
	je .L13b010
	inc rax
	mov qword ptr [rbp - 56], rax
.L13b010:
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovaps xmm1, xmmword ptr [rbp - 112]
	vmovsd xmm3, qword ptr [r14 + 8]
	vmovsd xmm4, qword ptr [r14]
	mov rdi, r12
	vaddss xmm0, xmm0, dword ptr [rbp - 44]
	vbroadcastss xmm0, xmm0
	vblendps xmm2, xmm1, xmm0, 1
	vmovshdup xmm1, xmm1
	vmulps xmm1, xmm1, xmm3
	vmovsd xmm3, qword ptr [r14 + 16]
	vmovaps xmmword ptr [rbp - 160], xmm2
	vfmadd231ps xmm1, xmm0, xmm4
	vaddps xmm0, xmm3, xmm1
	call push_path_point
	vmovaps xmm1, xmmword ptr [rbp - 160]
	mov edx, dword ptr [rbp - 60]
	mov bl, 104
	jmp .L13bce9
.L13b06e:
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	vmovaps xmmword ptr [rbp - 80], xmm2
	mov dword ptr [rbp - 44], 0
	call parse_svg_number
	mov rcx, qword ptr [rbp - 56]
	test al, al
	jne .L13b09b
	cmp byte ptr [rcx], 0
	je .L13b09b
	inc rcx
	mov qword ptr [rbp - 56], rcx
.L13b09b:
	vmovss xmm0, dword ptr [rbp - 44]
	vmovaps xmmword ptr [rbp - 96], xmm0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13b0b0:
	inc rcx
	movzx eax, byte ptr [rcx - 1]
	cmp rax, 44
	ja .L13b0c9
	bt r13, rax
	jae .L13b0c9
	mov qword ptr [rbp - 56], rcx
	jmp .L13b0b0
.L13b0c9:
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	mov dword ptr [rbp - 44], 0
	call parse_svg_number
	mov rdi, qword ptr [rbp - 56]
	test al, al
	je .L13b6e7
	vmovaps xmm2, xmmword ptr [rbp - 80]
	jmp .L13b6f8
.L13b0f3:
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	vmovaps xmmword ptr [rbp - 80], xmm2
	mov dword ptr [rbp - 44], 0
	call parse_svg_number
	mov rcx, qword ptr [rbp - 56]
	test al, al
	jne .L13b120
	cmp byte ptr [rcx], 0
	je .L13b120
	inc rcx
	mov qword ptr [rbp - 56], rcx
.L13b120:
	vmovss xmm0, dword ptr [rbp - 44]
	vmovaps xmmword ptr [rbp - 96], xmm0
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L13b130:
	inc rcx
	movzx eax, byte ptr [rcx - 1]
	cmp rax, 44
	ja .L13b149
	bt r13, rax
	jae .L13b149
	mov qword ptr [rbp - 56], rcx
	jmp .L13b130
.L13b149:
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	mov dword ptr [rbp - 44], 0
	call parse_svg_number
	test al, al
	jne .L13b171
	mov rax, qword ptr [rbp - 56]
	cmp byte ptr [rax], 0
	je .L13b171
	inc rax
	mov qword ptr [rbp - 56], rax
.L13b171:
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vmovsd xmm2, qword ptr [r14 + 8]
	vmovsd xmm1, qword ptr [r14]
	mov rdi, r12
	vinsertps xmm0, xmm0, dword ptr [rbp - 44], 16
	vaddps xmm3, xmm0, xmmword ptr [rbp - 80]
	vmovshdup xmm0, xmm3
	vmovaps xmmword ptr [rbp - 208], xmm3
	vbroadcastss xmm3, xmm3
	vmulps xmm0, xmm0, xmm2
	vmovsd xmm2, qword ptr [r14 + 16]
	vfmadd213ps xmm3, xmm1, xmm0
	vaddps xmm0, xmm2, xmm3
	call path_move_to
	vmovaps xmm1, xmmword ptr [rbp - 208]
	mov edx, dword ptr [rbp - 60]
	mov bl, 109
	jmp .L13bce9
	vmovshdup xmm0, xmm1
	nop
.L13b1d0:
	inc rdi
	movzx eax, byte ptr [rdi - 1]
	cmp rax, 44
	ja .L13b1e9
	bt r13, rax
	jae .L13b1e9
	mov qword ptr [rbp - 56], rdi
	jmp .L13b1d0
.L13b1e9:
	vmovaps xmmword ptr [rbp - 112], xmm1
	cmp dl, 97
	jge .L13b1f7
	vxorps xmm0, xmm0, xmm0
.L13b1f7:
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	vmovaps xmmword ptr [rbp - 80], xmm0
	mov dword ptr [rbp - 44], 0
	call parse_svg_number
	test al, al
	jne .L13b224
	mov rax, qword ptr [rbp - 56]
	cmp byte ptr [rax], 0
	je .L13b224
	inc rax
	mov qword ptr [rbp - 56], rax
.L13b224:
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovaps xmm4, xmmword ptr [rbp - 112]
	vmovsd xmm2, qword ptr [r14 + 8]
	vmovsd xmm5, qword ptr [r14]
	vmovsd xmm3, qword ptr [r14 + 16]
	mov rdi, r12
	vaddss xmm0, xmm0, dword ptr [rbp - 44]
	vbroadcastss xmm0, xmm0
	vblendps xmm1, xmm4, xmm0, 2
	vmulps xmm0, xmm0, xmm2
	vbroadcastss xmm2, xmm4
	vmovaps xmmword ptr [rbp - 160], xmm1
	vfmadd213ps xmm2, xmm5, xmm0
	vaddps xmm0, xmm3, xmm2
	call push_path_point
	vmovaps xmm1, xmmword ptr [rbp - 160]
	mov edx, dword ptr [rbp - 60]
	mov bl, 118
	jmp .L13bce9
	and al, -17
	cmp al, 99
	jne .L13b714
	vbroadcastss xmm0, dword ptr [rip + int_16c738]
	vfmsub213ps xmm0, xmm1, xmmword ptr [rbp - 304]
	vmovaps xmm1, xmm0
	jmp .L13b714
.L13b2a8:
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	vmovaps xmmword ptr [rbp - 80], xmm2
	vmovaps xmmword ptr [rbp - 112], xmm1
	mov dword ptr [rbp - 44], 0
	call parse_svg_number
	mov rcx, qword ptr [rbp - 56]
	test al, al
	jne .L13b2da
	cmp byte ptr [rcx], 0
	je .L13b2da
	inc rcx
	mov qword ptr [rbp - 56], rcx
.L13b2da:
	vmovss xmm0, dword ptr [rbp - 44]
	vmovaps xmmword ptr [rbp - 144], xmm0
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13b2f0:
	inc rcx
	movzx eax, byte ptr [rcx - 1]
	cmp rax, 44
	ja .L13b309
	bt r13, rax
	jae .L13b309
	mov qword ptr [rbp - 56], rcx
	jmp .L13b2f0
.L13b309:
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	mov dword ptr [rbp - 44], 0
	call parse_svg_number
	mov rcx, qword ptr [rbp - 56]
	test al, al
	jne .L13b331
	cmp byte ptr [rcx], 0
	je .L13b331
	inc rcx
	mov qword ptr [rbp - 56], rcx
.L13b331:
	vmovss xmm0, dword ptr [rbp - 44]
	vmovaps xmmword ptr [rbp - 176], xmm0
	.byte 0x66,0x90
.L13b340:
	inc rcx
	movzx eax, byte ptr [rcx - 1]
	cmp rax, 44
	ja .L13b359
	bt r13, rax
	jae .L13b359
	mov qword ptr [rbp - 56], rcx
	jmp .L13b340
.L13b359:
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	mov dword ptr [rbp - 44], 0
	call parse_svg_number
	mov rcx, qword ptr [rbp - 56]
	test al, al
	jne .L13b381
	cmp byte ptr [rcx], 0
	je .L13b381
	inc rcx
	mov qword ptr [rbp - 56], rcx
.L13b381:
	vmovss xmm0, dword ptr [rip + int_16c96c]
	vmulss xmm0, xmm0, dword ptr [rbp - 44]
	vdivss xmm0, xmm0, dword ptr [rip + int_16c8c0]
	vmovss dword ptr [rbp - 240], xmm0
	.byte 0x66,0x90
.L13b3a0:
	movzx eax, byte ptr [rcx]
	cmp rax, 44
	ja .L13b4cd
	bt r13, rax
	jae .L13b4a8
	inc rcx
	mov qword ptr [rbp - 56], rcx
	jmp .L13b3a0
	mov rdi, r12
	call close_path_contour
	mov edx, dword ptr [rbp - 60]
	mov rcx, qword ptr [rbp - 56]
	nop
.L13b3d0:
	inc rcx
	movzx eax, byte ptr [rcx - 1]
	cmp rax, 44
	ja .L13b67b
	bt r13, rax
	jae .L13b4b5
	mov qword ptr [rbp - 56], rcx
	jmp .L13b3d0
.L13b3f1:
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	vmovaps xmmword ptr [rbp - 80], xmm2
	mov dword ptr [rbp - 44], 0
	call parse_svg_number
	mov rcx, qword ptr [rbp - 56]
	test al, al
	jne .L13b41e
	cmp byte ptr [rcx], 0
	je .L13b41e
	inc rcx
	mov qword ptr [rbp - 56], rcx
.L13b41e:
	vmovss xmm0, dword ptr [rbp - 44]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13b430:
	inc rcx
	movzx eax, byte ptr [rcx - 1]
	cmp rax, 44
	ja .L13b449
	bt r13, rax
	jae .L13b449
	mov qword ptr [rbp - 56], rcx
	jmp .L13b430
.L13b449:
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	vmovaps xmmword ptr [rbp - 96], xmm0
	mov dword ptr [rbp - 44], 0
	call parse_svg_number
	mov rdi, qword ptr [rbp - 56]
	test al, al
	je .L13ba92
	vmovaps xmm2, xmmword ptr [rbp - 80]
	vmovaps xmm0, xmmword ptr [rbp - 96]
	jmp .L13baa8
	cmp al, 116
	je .L13b48d
	movzx eax, al
	cmp eax, 113
	jne .L13bac4
.L13b48d:
	vbroadcastss xmm0, dword ptr [rip + int_16c738]
	vfmsub213ps xmm0, xmm1, xmmword ptr [rbp - 304]
	vmovaps xmm1, xmm0
	jmp .L13bac4
.L13b4a8:
	test rax, rax
	jne .L13b4cd
	mov rbx, r12
	xor r12d, r12d
	jmp .L13b4f7
.L13b4b5:
	test rax, rax
	jne .L13b67b
	mov bl, 122
.L13b4c0:
	vmovaps xmm1, xmmword ptr [rbp - 208]
	jmp .L13bce9
.L13b4cd:
	lea rax, [rcx + 1]
	mov rbx, r12
	mov qword ptr [rbp - 56], rax
	cmp byte ptr [rcx], 49
	mov rcx, rax
	sete r12b
	jmp .L13b4f7
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13b4f0:
	inc rcx
	mov qword ptr [rbp - 56], rcx
.L13b4f7:
	movzx eax, byte ptr [rcx]
	cmp rax, 44
	ja .L13b514
	bt r13, rax
	jb .L13b4f0
	test rax, rax
	jne .L13b514
	mov dword ptr [rbp - 120], 0
	jmp .L13b534
.L13b514:
	lea rax, [rcx + 1]
	mov qword ptr [rbp - 56], rax
	cmp byte ptr [rcx], 49
	sete cl
	mov dword ptr [rbp - 120], ecx
	mov rcx, rax
	jmp .L13b534
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L13b530:
	mov qword ptr [rbp - 56], rcx
.L13b534:
	inc rcx
	movzx eax, byte ptr [rcx - 1]
	cmp rax, 44
	ja .L13b547
	bt r13, rax
	jb .L13b530
.L13b547:
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	mov dword ptr [rbp - 44], 0
	call parse_svg_number
	mov rcx, qword ptr [rbp - 56]
	test al, al
	jne .L13b56f
	cmp byte ptr [rcx], 0
	je .L13b56f
	inc rcx
	mov qword ptr [rbp - 56], rcx
.L13b56f:
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss dword ptr [rbp - 96], xmm0
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L13b580:
	inc rcx
	movzx eax, byte ptr [rcx - 1]
	cmp rax, 44
	ja .L13b599
	bt r13, rax
	jae .L13b599
	mov qword ptr [rbp - 56], rcx
	jmp .L13b580
.L13b599:
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	mov dword ptr [rbp - 44], 0
	call parse_svg_number
	test al, al
	jne .L13b5c1
	mov rax, qword ptr [rbp - 56]
	cmp byte ptr [rax], 0
	je .L13b5c1
	inc rax
	mov qword ptr [rbp - 56], rax
.L13b5c1:
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vmovshdup xmm0, xmm1
	vaddss xmm2, xmm0, dword ptr [rbp - 44]
	vaddss xmm0, xmm1, dword ptr [rbp - 96]
	vmovaps xmmword ptr [rbp - 80], xmm0
	vinsertps xmm0, xmm0, xmm2, 16
	vmovaps xmmword ptr [rbp - 96], xmm2
	vmovaps xmmword ptr [rbp - 160], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 144]
	vucomiss xmm0, dword ptr [rip + int_16c598]
	vmovaps xmm0, xmmword ptr [rbp - 112]
	jne .L13b605
	jnp .L13b63f
.L13b605:
	vmovaps xmm1, xmmword ptr [rbp - 176]
	vucomiss xmm1, dword ptr [rip + int_16c598]
	jne .L13b619
	jnp .L13b63f
.L13b619:
	vucomiss xmm0, dword ptr [rbp - 80]
	vmovshdup xmm0, xmm0
	jne .L13bcf4
	jp .L13bcf4
	vucomiss xmm0, dword ptr [rbp - 96]
	jne .L13bcf4
	jp .L13bcf4
.L13b63f:
	vbroadcastss xmm0, dword ptr [rbp - 96]
	vmovsd xmm2, qword ptr [r14 + 8]
	vmovsd xmm1, qword ptr [r14]
	vbroadcastss xmm3, dword ptr [rbp - 80]
	mov rdi, rbx
	mov r12, rbx
	vmulps xmm0, xmm0, xmm2
	vmovsd xmm2, qword ptr [r14 + 16]
	vfmadd213ps xmm3, xmm1, xmm0
	vaddps xmm0, xmm2, xmm3
	call push_path_point
	mov bl, 97
	jmp .L13bcde
.L13b67b:
	mov ecx, eax
	or cl, 32
	add cl, -97
	cmp cl, 25
	ja .L13c16e
	mov bl, 122
	test eax, eax
	je .L13b4c0
	cmp eax, 77
	je .L13b4c0
	cmp eax, 109
	je .L13b4c0
	vmovaps xmm3, xmmword ptr [rbp - 208]
	vmovsd xmm2, qword ptr [r14 + 8]
	vmovsd xmm1, qword ptr [r14]
	mov rdi, r12
	vmovshdup xmm0, xmm3
	vbroadcastss xmm3, xmm3
	vmulps xmm0, xmm0, xmm2
	vmovsd xmm2, qword ptr [r14 + 16]
	vfmadd213ps xmm3, xmm1, xmm0
	vaddps xmm0, xmm2, xmm3
	call path_move_to
	mov edx, dword ptr [rbp - 60]
	jmp .L13b4c0
.L13b6e7:
	vmovaps xmm2, xmmword ptr [rbp - 80]
	cmp byte ptr [rdi], 0
	je .L13b6f8
	inc rdi
	mov qword ptr [rbp - 56], rdi
.L13b6f8:
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vinsertps xmm0, xmm0, dword ptr [rbp - 44], 16
	vaddps xmm1, xmm2, xmm0
	jmp .L13b714
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L13b710:
	mov qword ptr [rbp - 56], rdi
.L13b714:
	inc rdi
	movzx eax, byte ptr [rdi - 1]
	cmp rax, 44
	ja .L13b727
	bt r13, rax
	jb .L13b710
.L13b727:
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	vmovaps xmmword ptr [rbp - 80], xmm2
	vmovaps xmmword ptr [rbp - 112], xmm1
	mov dword ptr [rbp - 44], 0
	call parse_svg_number
	mov rcx, qword ptr [rbp - 56]
	test al, al
	jne .L13b759
	cmp byte ptr [rcx], 0
	je .L13b759
	inc rcx
	mov qword ptr [rbp - 56], rcx
.L13b759:
	vmovss xmm0, dword ptr [rbp - 44]
	.byte 0x66,0x90
.L13b760:
	inc rcx
	movzx eax, byte ptr [rcx - 1]
	cmp rax, 44
	ja .L13b779
	bt r13, rax
	jae .L13b779
	mov qword ptr [rbp - 56], rcx
	jmp .L13b760
.L13b779:
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	vmovss dword ptr [rbp - 96], xmm0
	mov dword ptr [rbp - 44], 0
	call parse_svg_number
	mov rcx, qword ptr [rbp - 56]
	test al, al
	je .L13b7a6
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovss xmm2, dword ptr [rbp - 96]
	jmp .L13b7bc
.L13b7a6:
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovss xmm2, dword ptr [rbp - 96]
	cmp byte ptr [rcx], 0
	je .L13b7bc
	inc rcx
	mov qword ptr [rbp - 56], rcx
.L13b7bc:
	vmovshdup xmm1, xmm0
	vaddss xmm0, xmm0, xmm2
	vmovaps xmmword ptr [rbp - 176], xmm1
	vaddss xmm1, xmm1, dword ptr [rbp - 44]
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovaps xmmword ptr [rbp - 144], xmm1
	.byte 0x66,0x90
.L13b7e0:
	inc rcx
	movzx eax, byte ptr [rcx - 1]
	cmp rax, 44
	ja .L13b7f9
	bt r13, rax
	jae .L13b7f9
	mov qword ptr [rbp - 56], rcx
	jmp .L13b7e0
.L13b7f9:
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	mov dword ptr [rbp - 44], 0
	call parse_svg_number
	mov rcx, qword ptr [rbp - 56]
	test al, al
	jne .L13b821
	cmp byte ptr [rcx], 0
	je .L13b821
	inc rcx
	mov qword ptr [rbp - 56], rcx
.L13b821:
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vmovss xmm1, dword ptr [rbp - 44]
	vinsertps xmm0, xmm0, dword ptr [rbp - 144], 16
	vmovss dword ptr [rbp - 160], xmm1
	vmovaps xmmword ptr [rbp - 304], xmm0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13b850:
	inc rcx
	movzx eax, byte ptr [rcx - 1]
	cmp rax, 44
	ja .L13b869
	bt r13, rax
	jae .L13b869
	mov qword ptr [rbp - 56], rcx
	jmp .L13b850
.L13b869:
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	mov dword ptr [rbp - 44], 0
	call parse_svg_number
	test al, al
	jne .L13b891
	mov rax, qword ptr [rbp - 56]
	cmp byte ptr [rax], 0
	je .L13b891
	inc rax
	mov qword ptr [rbp - 56], rax
.L13b891:
	vmovaps xmm4, xmmword ptr [rbp - 112]
	vmovsd xmm2, qword ptr [r14 + 8]
	vmovsd xmm1, qword ptr [r14]
	vmovaps xmm0, xmmword ptr [rbp - 176]
	vmovsd xmm3, qword ptr [r14 + 16]
	mov rax, qword ptr [r12 + 8]
	mov qword ptr [rbp - 120], r14
	mov r14d, 1
	mov ecx, 24
	mov r15d, 1
	vaddss xmm5, xmm0, dword ptr [rbp - 44]
	vmovss xmm0, dword ptr [rbp - 160]
	vaddss xmm6, xmm0, dword ptr [rbp - 80]
	vmovshdup xmm0, xmm4
	vbroadcastss xmm4, xmm4
	vmulps xmm0, xmm0, xmm2
	vmovaps xmmword ptr [rbp - 160], xmm5
	vfmadd213ps xmm4, xmm1, xmm0
	vbroadcastss xmm0, dword ptr [rbp - 144]
	vmovaps xmmword ptr [rbp - 240], xmm6
	vaddps xmm7, xmm3, xmm4
	vbroadcastss xmm4, dword ptr [rbp - 96]
	vmulps xmm0, xmm0, xmm2
	vmovaps xmmword ptr [rbp - 80], xmm7
	vfmadd213ps xmm4, xmm1, xmm0
	vbroadcastss xmm0, xmm5
	vmulps xmm0, xmm0, xmm2
	vbroadcastss xmm2, xmm6
	vfmadd213ps xmm2, xmm1, xmm0
	vaddps xmm4, xmm3, xmm4
	vinsertps xmm1, xmm4, xmm7, 28
	vmovaps xmmword ptr [rbp - 96], xmm4
	vaddps xmm5, xmm3, xmm2
	vmovsd xmm2, qword ptr [rax - 8]
	vinsertps xmm3, xmm7, xmm4, 76
	vmovaps xmmword ptr [rbp - 144], xmm5
	vinsertps xmm0, xmm7, xmm2, 28
	vmovaps xmmword ptr [rbp - 176], xmm2
	vinsertps xmm2, xmm2, xmm7, 76
	vsubps xmm0, xmm0, xmm1
	vbroadcastss xmm1, dword ptr [rip + int_16c9d8]
	vsubps xmm2, xmm2, xmm3
	vandps xmm0, xmm0, xmm1
	vandps xmm2, xmm2, xmm1
	vaddps xmm0, xmm0, xmm2
	vsubps xmm2, xmm4, xmm5
	vandps xmm1, xmm2, xmm1
	vmovshdup xmm2, xmm0
	vaddss xmm0, xmm0, xmm2
	vshufps xmm2, xmm1, xmm1, 245
	vaddss xmm1, xmm1, xmm2
	vaddss xmm0, xmm1, xmm0
	vsqrtss xmm0, xmm0, xmm0
	vmulss xmm0, xmm0, dword ptr [rip + web_pages_int_16c978]
	vcvttss2si eax, xmm0
	cmp eax, 2
	cmovge r14d, eax
	inc r14d
	cmp eax, 23
	cmovge r14d, ecx
	vcvtsi2ss xmm0, xmm8, r14d
	neg r14d
	vmovss dword ptr [rbp - 112], xmm0
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13b9e0:
	vcvtsi2ss xmm0, xmm8, r15d
	vdivss xmm0, xmm0, dword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rip + int_16c594]
	mov rdi, r12
	vsubss xmm1, xmm1, xmm0
	vmulss xmm3, xmm1, dword ptr [rip + int_16c910]
	vmulss xmm4, xmm0, xmm0
	vmulss xmm2, xmm1, xmm1
	vmulss xmm2, xmm1, xmm2
	vbroadcastss xmm2, xmm2
	vmulss xmm1, xmm1, xmm3
	vmulss xmm3, xmm0, xmm3
	vmulss xmm1, xmm0, xmm1
	vmulss xmm3, xmm0, xmm3
	vmulss xmm0, xmm0, xmm4
	vbroadcastss xmm1, xmm1
	vmulps xmm1, xmm1, xmmword ptr [rbp - 80]
	vbroadcastss xmm0, xmm0
	vfmadd132ps xmm2, xmm1, xmmword ptr [rbp - 176]
	vbroadcastss xmm1, xmm3
	vfmadd132ps xmm1, xmm2, xmmword ptr [rbp - 96]
	vfmadd132ps xmm0, xmm1, xmmword ptr [rbp - 144]
	call push_path_point
	mov ecx, r15d
	lea eax, [r14 + r15 + 1]
	inc ecx
	mov r15d, ecx
	cmp eax, 1
	jne .L13b9e0
	vmovaps xmm0, xmmword ptr [rbp - 240]
	mov r14, qword ptr [rbp - 120]
	mov edx, dword ptr [rbp - 60]
	lea r15, [rip + jpt_13ADC2]
	vinsertps xmm1, xmm0, dword ptr [rbp - 160], 16
	jmp .L13bce9
.L13ba92:
	vmovaps xmm2, xmmword ptr [rbp - 80]
	vmovaps xmm0, xmmword ptr [rbp - 96]
	cmp byte ptr [rdi], 0
	je .L13baa8
	inc rdi
	mov qword ptr [rbp - 56], rdi
.L13baa8:
	vinsertps xmm0, xmm0, dword ptr [rbp - 44], 16
	vaddps xmm1, xmm2, xmm0
	jmp .L13bac4
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13bac0:
	mov qword ptr [rbp - 56], rdi
.L13bac4:
	inc rdi
	movzx eax, byte ptr [rdi - 1]
	cmp rax, 44
	ja .L13bad7
	bt r13, rax
	jb .L13bac0
.L13bad7:
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	vmovaps xmmword ptr [rbp - 80], xmm2
	vmovaps xmmword ptr [rbp - 112], xmm1
	mov dword ptr [rbp - 44], 0
	call parse_svg_number
	mov rcx, qword ptr [rbp - 56]
	test al, al
	jne .L13bb09
	cmp byte ptr [rcx], 0
	je .L13bb09
	inc rcx
	mov qword ptr [rbp - 56], rcx
.L13bb09:
	vmovss xmm0, dword ptr [rbp - 44]
	vmovaps xmmword ptr [rbp - 96], xmm0
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13bb20:
	inc rcx
	movzx eax, byte ptr [rcx - 1]
	cmp rax, 44
	ja .L13bb39
	bt r13, rax
	jae .L13bb39
	mov qword ptr [rbp - 56], rcx
	jmp .L13bb20
.L13bb39:
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	mov dword ptr [rbp - 44], 0
	call parse_svg_number
	test al, al
	jne .L13bb61
	mov rax, qword ptr [rbp - 56]
	cmp byte ptr [rax], 0
	je .L13bb61
	inc rax
	mov qword ptr [rbp - 56], rax
.L13bb61:
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vmovaps xmm4, xmmword ptr [rbp - 112]
	vmovsd xmm2, qword ptr [r14 + 8]
	vmovsd xmm1, qword ptr [r14]
	vmovsd xmm3, qword ptr [r14 + 16]
	mov rax, qword ptr [r12 + 8]
	mov qword ptr [rbp - 120], r14
	mov r14d, 1
	mov ecx, 24
	mov r15d, 1
	vinsertps xmm0, xmm0, dword ptr [rbp - 44], 16
	vaddps xmm5, xmm0, xmmword ptr [rbp - 80]
	vmovshdup xmm0, xmm4
	vbroadcastss xmm4, xmm4
	vmulps xmm0, xmm0, xmm2
	vfmadd213ps xmm4, xmm1, xmm0
	vmovshdup xmm0, xmm5
	vmovaps xmmword ptr [rbp - 160], xmm5
	vmulps xmm0, xmm0, xmm2
	vbroadcastss xmm2, xmm5
	vfmadd213ps xmm2, xmm1, xmm0
	vaddps xmm4, xmm3, xmm4
	vmovaps xmmword ptr [rbp - 80], xmm4
	vaddps xmm3, xmm3, xmm2
	vmovsd xmm2, qword ptr [rax - 8]
	vinsertps xmm1, xmm3, xmm4, 28
	vmovaps xmmword ptr [rbp - 96], xmm3
	vinsertps xmm3, xmm4, xmm3, 76
	vinsertps xmm0, xmm4, xmm2, 28
	vmovaps xmmword ptr [rbp - 144], xmm2
	vinsertps xmm2, xmm2, xmm4, 76
	vsubps xmm0, xmm0, xmm1
	vbroadcastss xmm1, dword ptr [rip + int_16c9d8]
	vsubps xmm2, xmm2, xmm3
	vandps xmm0, xmm0, xmm1
	vandps xmm1, xmm2, xmm1
	vaddps xmm0, xmm0, xmm1
	vmovshdup xmm1, xmm0
	vaddss xmm0, xmm0, xmm1
	vsqrtss xmm0, xmm0, xmm0
	vmulss xmm0, xmm0, dword ptr [rip + web_pages_int_16c978]
	vcvttss2si eax, xmm0
	cmp eax, 2
	cmovge r14d, eax
	inc r14d
	cmp eax, 23
	cmovge r14d, ecx
	vcvtsi2ss xmm0, xmm6, r14d
	neg r14d
	vmovss dword ptr [rbp - 176], xmm0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L13bc60:
	vcvtsi2ss xmm0, xmm6, r15d
	vdivss xmm0, xmm0, dword ptr [rbp - 176]
	vmovss xmm1, dword ptr [rip + int_16c594]
	mov rdi, r12
	vsubss xmm1, xmm1, xmm0
	vmulss xmm2, xmm1, xmm1
	vaddss xmm1, xmm1, xmm1
	vmulss xmm1, xmm0, xmm1
	vbroadcastss xmm2, xmm2
	vmulss xmm0, xmm0, xmm0
	vbroadcastss xmm1, xmm1
	vmulps xmm1, xmm1, xmmword ptr [rbp - 80]
	vbroadcastss xmm0, xmm0
	vfmadd132ps xmm2, xmm1, xmmword ptr [rbp - 144]
	vfmadd132ps xmm0, xmm2, xmmword ptr [rbp - 96]
	call push_path_point
	mov ecx, r15d
	lea eax, [r14 + r15 + 1]
	inc ecx
	mov r15d, ecx
	cmp eax, 1
	jne .L13bc60
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovaps xmmword ptr [rbp - 304], xmm0
.L13bcd3:
	mov r14, qword ptr [rbp - 120]
	lea r15, [rip + jpt_13ADC2]
.L13bcde:
	vmovaps xmm1, xmmword ptr [rbp - 160]
	mov edx, dword ptr [rbp - 60]
.L13bce9:
	mov rdi, qword ptr [rbp - 56]
	mov eax, ebx
	jmp .L13ad47
.L13bcf4:
	vmovaps xmmword ptr [rbp - 272], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_16c9d8]
	lea rdi, [rbp - 224]
	lea rsi, [rbp - 220]
	vandps xmm1, xmm0, xmmword ptr [rbp - 144]
	vmovaps xmmword ptr [rbp - 384], xmm0
	vandps xmm0, xmm0, xmmword ptr [rbp - 176]
	vmovaps xmmword ptr [rbp - 288], xmm1
	vmovaps xmmword ptr [rbp - 256], xmm0
	vmovss xmm0, dword ptr [rbp - 240]
	call compute_sincos_floats
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovaps xmm1, xmmword ptr [rbp - 272]
	vmovss xmm2, dword ptr [rip + int_16c700]
	vmovss xmm4, dword ptr [rbp - 220]
	vmovss xmm3, dword ptr [rbp - 224]
	vsubss xmm0, xmm0, dword ptr [rbp - 80]
	vsubss xmm1, xmm1, dword ptr [rbp - 96]
	vmovaps xmmword ptr [rbp - 336], xmm3
	vmovaps xmmword ptr [rbp - 240], xmm4
	vmulss xmm1, xmm1, xmm2
	vmulss xmm0, xmm0, xmm2
	vbroadcastss xmm2, dword ptr [rip + int_16c7a0]
	vbroadcastss xmm1, xmm1
	vxorps xmm5, xmm3, xmm2
	vmovaps xmm2, xmmword ptr [rbp - 144]
	vinsertps xmm3, xmm3, xmm4, 16
	vinsertps xmm2, xmm2, dword ptr [rbp - 176], 16
	vmulps xmm1, xmm3, xmm1
	vinsertps xmm3, xmm4, xmm5, 16
	vbroadcastss xmm4, xmm0
	vmovaps xmmword ptr [rbp - 320], xmm5
	vfmadd213ps xmm4, xmm3, xmm1
	vmulps xmm2, xmm2, xmm2
	vmulps xmm0, xmm4, xmm4
	vmovshdup xmm5, xmm4
	vdivps xmm0, xmm0, xmm2
	vmovss xmm2, dword ptr [rip + int_16c594]
	vmovshdup xmm1, xmm0
	vaddss xmm0, xmm0, xmm1
	vsqrtss xmm1, xmm0, xmm0
	vcmpltss xmm0, xmm2, xmm0
	vbroadcastss xmm2, dword ptr [rip + int_16c594]
	vblendvps xmm0, xmm2, xmm1, xmm0
	vmulss xmm2, xmm0, dword ptr [rbp - 256]
	vmulss xmm0, xmm0, dword ptr [rbp - 288]
	vmovss dword ptr [rbp - 144], xmm2
	vmulss xmm2, xmm2, xmm2
	vmulss xmm1, xmm0, xmm0
	vmovss dword ptr [rbp - 176], xmm0
	vmulss xmm2, xmm4, xmm2
	vmulss xmm0, xmm5, xmm1
	vmulss xmm2, xmm4, xmm2
	vfmadd231ss xmm2, xmm5, xmm0
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm2, xmm0
	jbe .L13be71
	vmovss xmm3, dword ptr [rbp - 144]
	vmulss xmm0, xmm3, xmm1
	vfmsub213ss xmm0, xmm3, xmm2
	vdivss xmm0, xmm0, xmm2
	vmaxss xmm0, xmm0, dword ptr [rip + int_16c598]
	vsqrtss xmm0, xmm0, xmm0
.L13be71:
	vbroadcastss xmm2, dword ptr [rip + int_16c7a0]
	mov r15d, dword ptr [rbp - 120]
	xor r12b, r15b
	jne .L13be87
	vxorps xmm0, xmm0, xmm2
.L13be87:
	vmovss xmm3, dword ptr [rbp - 176]
	vmovss xmm7, dword ptr [rbp - 144]
	mov r12, rbx
	vmovaps xmmword ptr [rbp - 256], xmm4
	vmovaps xmmword ptr [rbp - 368], xmm5
	vmovaps xmmword ptr [rbp - 352], xmm2
	vmulss xmm1, xmm3, xmm0
	vxorps xmm0, xmm0, xmm2
	vmulss xmm0, xmm7, xmm0
	vmulss xmm1, xmm5, xmm1
	vmulss xmm0, xmm4, xmm0
	vdivss xmm6, xmm1, xmm7
	vdivss xmm0, xmm0, xmm3
	vsubss xmm1, xmm4, xmm6
	vmovss dword ptr [rbp - 124], xmm6
	vmovss dword ptr [rbp - 180], xmm0
	vsubss xmm0, xmm5, xmm0
	vdivss xmm1, xmm1, xmm3
	vdivss xmm0, xmm0, xmm7
	call import_thunk_math_1c8
	vmovaps xmm1, xmmword ptr [rbp - 352]
	vmovss dword ptr [rbp - 288], xmm0
	vxorps xmm0, xmm1, xmmword ptr [rbp - 368]
	vxorps xmm1, xmm1, xmmword ptr [rbp - 256]
	vsubss xmm0, xmm0, dword ptr [rbp - 180]
	vsubss xmm1, xmm1, dword ptr [rbp - 124]
	vdivss xmm0, xmm0, dword ptr [rbp - 144]
	vdivss xmm1, xmm1, dword ptr [rbp - 176]
	call import_thunk_math_1c8
	vsubss xmm4, xmm0, dword ptr [rbp - 288]
	test r15b, r15b
	je .L13bf56
	vaddss xmm0, xmm4, dword ptr [rip + web_pages_int_16c568]
	vcmpltss xmm1, xmm4, dword ptr [rip + int_16c598]
	vblendvps xmm4, xmm4, xmm0, xmm1
.L13bf56:
	vaddss xmm0, xmm4, dword ptr [rip + web_pages_int_16c8ec]
	vmovaps xmm2, xmmword ptr [rbp - 112]
	jne .L13bf74
	vxorps xmm1, xmm1, xmm1
	vcmpnltss xmm1, xmm1, xmm4
	vblendvps xmm4, xmm0, xmm4, xmm1
.L13bf74:
	vmovss xmm6, dword ptr [rbp - 180]
	vaddss xmm1, xmm2, dword ptr [rbp - 80]
	vmovaps xmm3, xmmword ptr [rbp - 240]
	vmovss xmm5, dword ptr [rbp - 124]
	vmovss xmm2, dword ptr [rip + int_16c700]
	mov ecx, 1
	mov qword ptr [rbp - 120], r14
	vmovaps xmmword ptr [rbp - 112], xmm4
	vmulss xmm0, xmm6, dword ptr [rbp - 320]
	vmulss xmm1, xmm1, xmm2
	vfmadd231ss xmm0, xmm3, xmm5
	vaddss xmm0, xmm1, xmm0
	vmovaps xmm1, xmmword ptr [rbp - 272]
	vaddss xmm1, xmm1, dword ptr [rbp - 96]
	vmovss dword ptr [rbp - 256], xmm0
	vmulss xmm0, xmm3, xmm6
	vfmadd231ss xmm0, xmm5, dword ptr [rbp - 336]
	vmulss xmm1, xmm1, xmm2
	vmovaps xmm2, xmmword ptr [rbp - 384]
	vaddss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [r14 + 8]
	vmulss xmm1, xmm1, dword ptr [r14 + 4]
	vmovss dword ptr [rbp - 272], xmm0
	vmovss xmm0, dword ptr [r14]
	vfmsub231ss xmm1, xmm0, dword ptr [r14 + 12]
	vmovss xmm0, dword ptr [rbp - 176]
	mov r14d, 1
	vaddss xmm0, xmm0, dword ptr [rbp - 144]
	vandps xmm1, xmm1, xmm2
	vsqrtss xmm1, xmm1, xmm1
	vmulss xmm0, xmm0, xmm1
	vandps xmm1, xmm4, xmm2
	vdivss xmm1, xmm1, dword ptr [rip + web_pages_int_16c568]
	vsqrtss xmm0, xmm0, xmm0
	vmulss xmm0, xmm0, dword ptr [rip + web_pages_int_16c978]
	vmulss xmm1, xmm1, dword ptr [rip + int_16c7a8]
	vcvttss2si eax, xmm0
	cmp eax, 2
	cmovge ecx, eax
	inc ecx
	cmp eax, 23
	mov eax, 24
	cmovge ecx, eax
	mov eax, 2
	vcvtsi2ss xmm0, xmm8, ecx
	vmulss xmm0, xmm1, xmm0
	vcvttss2si r15d, xmm0
	cmp r15d, 3
	cmovl r15d, eax
	vcvtsi2ss xmm0, xmm8, r15d
	neg r15d
	vmovss dword ptr [rbp - 124], xmm0
	jmp .L13c0d9
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L13c090:
	mov rax, qword ptr [rbp - 120]
	vbroadcastss xmm1, xmm1
	vbroadcastss xmm0, xmm0
	mov rdi, r12
	vmovsd xmm3, qword ptr [rax + 8]
	vmovsd xmm2, qword ptr [rax]
	vmulps xmm1, xmm1, xmm3
	vmovsd xmm3, qword ptr [rax + 16]
	vfmadd213ps xmm0, xmm2, xmm1
	vaddps xmm0, xmm3, xmm0
	call push_path_point
	mov ecx, r14d
	lea eax, [r15 + r14 + 1]
	mov bl, 97
	inc ecx
	mov r14d, ecx
	cmp eax, 1
	je .L13bcd3
.L13c0d9:
	vmovaps xmm1, xmmword ptr [rbp - 96]
	vmovaps xmm0, xmmword ptr [rbp - 80]
	mov eax, r15d
	add eax, r14d
	je .L13c090
	vcvtsi2ss xmm0, xmm8, r14d
	vmulss xmm0, xmm0, dword ptr [rbp - 112]
	lea rdi, [rbp - 216]
	lea rsi, [rbp - 212]
	vdivss xmm0, xmm0, dword ptr [rbp - 124]
	vaddss xmm0, xmm0, dword ptr [rbp - 288]
	call compute_sincos_floats
	vmovss xmm0, dword ptr [rbp - 144]
	vmovaps xmm3, xmmword ptr [rbp - 240]
	vmovss xmm4, dword ptr [rbp - 272]
	vmulss xmm2, xmm0, dword ptr [rbp - 216]
	vmovss xmm0, dword ptr [rbp - 176]
	vmulss xmm1, xmm0, dword ptr [rbp - 212]
	vmovaps xmm0, xmm1
	vfmadd213ss xmm0, xmm3, dword ptr [rbp - 256]
	vfmadd132ss xmm1, xmm4, dword ptr [rbp - 336]
	vfmadd231ss xmm0, xmm2, dword ptr [rbp - 320]
	vfmadd231ss xmm1, xmm3, xmm2
	jmp .L13c090
.L13c16e:
	add rsp, 344
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size parse_svg_path, . - parse_svg_path
.endif
