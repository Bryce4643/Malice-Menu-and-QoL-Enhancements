// The exact code of loader/login.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Forgets the saved login and shows a status message.
.ifndef FROM_C_reset_discord_login
	.section .text.reset_discord_login,"ax",@progbits
	.globl reset_discord_login
	.type reset_discord_login,@function
reset_discord_login:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp dword ptr [rip + is_logged_in], 0
	mov rbx, rdi
	je .L53e6f
	lea rdi, [rip + aDataLeonidaCon_11]
	call qword ptr [rip + remove_ptr]
.L53e6f:
	vxorps xmm0, xmm0, xmm0
	mov byte ptr [rip + account_identity_block], 0
	mov byte ptr [rip + data_411e5e9], 0
	mov byte ptr [rip + data_411e5ea], 0
	mov byte ptr [rip + data_411e5eb], 0
	mov byte ptr [rip + data_411e5ec], 0
	mov byte ptr [rip + data_411e5ed], 0
	mov byte ptr [rip + data_411e5ee], 0
	mov byte ptr [rip + data_411e5ef], 0
	mov byte ptr [rip + data_411e5f0], 0
	mov byte ptr [rip + data_411e5f1], 0
	mov byte ptr [rip + data_411e5f2], 0
	mov byte ptr [rip + data_411e5f3], 0
	mov byte ptr [rip + data_411e5f4], 0
	mov byte ptr [rip + data_411e5f5], 0
	mov byte ptr [rip + data_411e5f6], 0
	mov byte ptr [rip + data_411e5f7], 0
	mov qword ptr [rip + account_request_state], 0
	mov dword ptr [rip + is_logged_in], 0
	mov byte ptr [rip + login_file_record], 0
	mov dword ptr [rip + account_request_length], 0
	mov byte ptr [rip + account_avatar_hash], 0
	mov byte ptr [rip + account_display_name], 0
	vmovups xmmword ptr [rip + account_discord_id], xmm0
	call request_account_avatar
	xor edi, edi
	call build_login_qr_code
	test rbx, rbx
	je .L53f86
	lea rdi, [rip + online_status_text]
	lea rdx, [rip + aS]
	mov esi, 96
	mov rcx, rbx
	xor eax, eax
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
.L53f86:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	.size reset_discord_login, . - reset_discord_login
.endif

// Starts the thread that downloads the account avatar.
.ifndef FROM_C_start_avatar_thread
	.section .text.start_avatar_thread,"ax",@progbits
	.globl start_avatar_thread
	.type start_avatar_thread,@function
start_avatar_thread:
	cmp dword ptr [rip + is_avatar_thread_busy], 0
	je .L54374
	mov dword ptr [rip + is_avatar_wanted], 1
	ret
.L54374:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov dword ptr [rip + is_avatar_wanted], 0
	mov dword ptr [rip + is_avatar_thread_busy], 1
	lea rbx, [rbp - 16]
	vmovups ymm0, ymmword ptr [rip + avatar_request_hash]
	mov rdi, rbx
	vmovups ymmword ptr [rip + login_block_411e794], ymm0
	vmovups ymm0, ymmword ptr [rip + login_block_411e734]
	vmovups ymmword ptr [rip + login_block_411e7b4], ymm0
	vmovups ymm0, ymmword ptr [rip + login_block_411e754]
	vmovups ymmword ptr [rip + login_block_411e7d4], ymm0
	vmovups ymm0, ymmword ptr [rip + avatar_request_account]
	vmovups ymmword ptr [rip + login_block_411e7f4], ymm0
	vzeroupper
	call qword ptr [rip + pthread_attr_init_ptr]
	mov rdi, rbx
	mov esi, 1
	call qword ptr [rip + pthread_attr_setdetachstate_ptr]
	mov esi, 1048576
	mov rdi, rbx
	call qword ptr [rip + pthread_attr_setstacksize_ptr]
	mov ecx, dword ptr [rip + arg]
	lea rdx, [rip + load_account_avatar_thread]
	lea rdi, [rbp - 24]
	mov rsi, rbx
	call qword ptr [rip + pthread_create_ptr]
	test eax, eax
	je .L54433
	lea rdi, [rip + aVi2getherAvata]
	xor eax, eax
	mov dword ptr [rip + is_avatar_thread_busy], 0
	call log_printf
.L54433:
	lea rdi, [rbp - 16]
	call qword ptr [rip + pthread_attr_destroy_ptr]
	add rsp, 24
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
	.size start_avatar_thread, . - start_avatar_thread
.endif

// Turns the login code into a QR code for the menu.
.ifndef FROM_C_build_login_qr_code
	.section .text.build_login_qr_code,"ax",@progbits
	.globl build_login_qr_code
	.type build_login_qr_code,@function
build_login_qr_code:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 896
	mov eax, dword ptr [rip + login_state]
	mov dword ptr [rip + login_state], edi
	and edi, 6
	cmp edi, 2
	jne .L60d0f
	xor eax, eax
	lea rcx, [rip + login_state]
	nop
.L60bf0:
	movzx edx, byte ptr [rax + rcx + 164]
	mov byte ptr [rbp + rax - 80], dl
	test dl, dl
	je .L60c22
	lea esi, [rdx - 97]
	lea edi, [rdx - 32]
	movzx edx, dl
	cmp sil, 26
	movzx esi, dil
	cmovae esi, edx
	mov byte ptr [rbp + rax - 80], sil
	inc rax
	cmp rax, 63
	jne .L60bf0
.L60c22:
	mov byte ptr [rbp - 17], 0
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 912]
	lea rdx, [rbp - 496]
	mov ecx, 1
	mov r8d, 1
	mov r9d, 10
	push 1
	push -1
	call qrcodegen_encodeText
	add rsp, 16
	test al, al
	je .L60f38
	movzx ebx, byte ptr [rbp - 496]
	lea eax, [rbx - 21]
	cmp al, -99
	jae .L60f9c
	lea rdi, [rip + avatar_picture_lock]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	movzx eax, byte ptr [rbp - 496]
	mov edx, ebx
	lea rsi, [rip + login_data_355530c]
	xor edi, edi
	xor r8d, r8d
	lea ecx, [rax - 21]
	jmp .L60cb2
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L60ca0:
	inc r8
	add rdi, rax
	add rsi, rdx
	cmp r8, rdx
	je .L60f55
.L60cb2:
	mov r9, rdi
	xor r10d, r10d
	jmp .L60cd2
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L60cc0:
	xor r11d, r11d
.L60cc3:
	mov byte ptr [rsi + r10], r11b
	inc r10
	inc r9
	cmp rdx, r10
	je .L60ca0
.L60cd2:
	cmp r8, rax
	setae r11b
	cmp r10, rax
	setae r14b
	or r14b, r11b
	jne .L60cc0
	cmp cl, -99
	jae .L60f7a
	mov r11d, r9d
	mov r14d, r9d
	shr r11d, 3
	and r14d, 7
	movzx r11d, byte ptr [rbp + r11 - 495]
	bt r11d, r14d
	setb r11b
	jmp .L60cc3
.L60d0f:
	and eax, -2
	mov byte ptr [rip + login_link_code], 0
	mov byte ptr [rip + login_data_411e669], 0
	mov byte ptr [rip + login_data_411e66a], 0
	mov byte ptr [rip + login_data_411e66b], 0
	mov byte ptr [rip + login_data_411e66c], 0
	mov byte ptr [rip + data_411e66d], 0
	mov byte ptr [rip + login_data_411e66e], 0
	mov byte ptr [rip + login_data_411e66f], 0
	mov byte ptr [rip + int_411e670], 0
	mov byte ptr [rip + login_data_411e671], 0
	mov byte ptr [rip + login_data_411e672], 0
	mov byte ptr [rip + login_data_411e673], 0
	mov byte ptr [rip + login_qr_data_a], 0
	mov byte ptr [rip + login_data_411e675], 0
	mov byte ptr [rip + login_data_411e676], 0
	mov byte ptr [rip + login_data_411e677], 0
	mov byte ptr [rip + login_data_411e678], 0
	mov byte ptr [rip + login_data_411e679], 0
	mov byte ptr [rip + login_data_411e67a], 0
	mov byte ptr [rip + login_data_411e67b], 0
	mov byte ptr [rip + login_data_411e67c], 0
	mov byte ptr [rip + login_data_411e67d], 0
	mov byte ptr [rip + login_data_411e67e], 0
	mov byte ptr [rip + login_data_411e67f], 0
	mov byte ptr [rip + login_data_411e680], 0
	mov byte ptr [rip + login_data_411e681], 0
	mov byte ptr [rip + login_data_411e682], 0
	mov byte ptr [rip + login_data_411e683], 0
	mov byte ptr [rip + login_data_411e684], 0
	mov byte ptr [rip + login_data_411e685], 0
	mov byte ptr [rip + login_data_411e686], 0
	mov byte ptr [rip + login_data_411e687], 0
	mov byte ptr [rip + login_data_411e688], 0
	mov byte ptr [rip + login_data_411e689], 0
	mov byte ptr [rip + login_data_411e68a], 0
	mov byte ptr [rip + login_data_411e68b], 0
	mov byte ptr [rip + login_data_411e68c], 0
	mov byte ptr [rip + login_data_411e68d], 0
	mov byte ptr [rip + login_data_411e68e], 0
	mov byte ptr [rip + login_data_411e68f], 0
	mov byte ptr [rip + login_data_411e690], 0
	mov byte ptr [rip + login_data_411e691], 0
	mov byte ptr [rip + login_data_411e692], 0
	mov byte ptr [rip + login_data_411e693], 0
	mov byte ptr [rip + login_qr_data_b], 0
	mov byte ptr [rip + login_data_411e695], 0
	mov byte ptr [rip + login_data_411e696], 0
	mov byte ptr [rip + login_data_411e697], 0
	mov byte ptr [rip + login_data_411e698], 0
	mov byte ptr [rip + login_data_411e699], 0
	mov byte ptr [rip + login_data_411e69a], 0
	mov byte ptr [rip + login_data_411e69b], 0
	mov byte ptr [rip + login_data_411e69c], 0
	mov byte ptr [rip + login_data_411e69d], 0
	mov byte ptr [rip + login_data_411e69e], 0
	mov byte ptr [rip + login_data_411e69f], 0
	mov byte ptr [rip + login_data_411e6a0], 0
	mov byte ptr [rip + login_data_411e6a1], 0
	mov byte ptr [rip + login_data_411e6a2], 0
	mov byte ptr [rip + login_data_411e6a3], 0
	mov byte ptr [rip + login_data_411e6a4], 0
	mov byte ptr [rip + login_data_411e6a5], 0
	mov byte ptr [rip + login_data_411e6a6], 0
	mov byte ptr [rip + login_data_411e6a7], 0
	mov byte ptr [rip + login_data_411e6a8], 0
	mov byte ptr [rip + login_data_411e6a9], 0
	mov byte ptr [rip + login_data_411e6aa], 0
	mov byte ptr [rip + login_data_411e6ab], 0
	mov byte ptr [rip + login_data_411e6ac], 0
	mov byte ptr [rip + login_data_411e6ad], 0
	mov byte ptr [rip + login_data_411e6ae], 0
	mov byte ptr [rip + login_data_411e6af], 0
	mov byte ptr [rip + login_data_411e6b0], 0
	mov byte ptr [rip + login_data_411e6b1], 0
	mov byte ptr [rip + login_data_411e6b2], 0
	mov byte ptr [rip + login_data_411e6b3], 0
	mov qword ptr [rip + login_code_expires_at], 0
	cmp eax, 2
	je .L60f46
	jmp .L60f6e
.L60f38:
	lea rdi, [rip + aVi2getherLogin_0]
	xor eax, eax
	call log_printf
.L60f46:
	lea rdi, [rip + avatar_picture_lock]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	xor ebx, ebx
.L60f55:
	mov dword ptr [rip + data_3555304], ebx
	lea rdi, [rip + avatar_picture_lock]
	inc dword ptr [rip + data_3555300]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
.L60f6e:
	add rsp, 896
	pop rbx
	pop r14
	pop rbp
	ret
.L60f7a:
	lea rdi, [rip + aGetmodulebound]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a21QrsizeQrsize]
	mov edx, 774
	.byte 0x67,0xe8,0x56,0x25,0x01,0x00
	ud2
.L60f9c:
	lea rdi, [rip + aQrcodegenGetsi]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aQrcodegenVersi_0]
	mov edx, 758
	.byte 0x67,0xe8,0x34,0x25,0x01,0x00
	ud2
	int3
	int3
	.size build_login_qr_code, . - build_login_qr_code
.endif

// Builds the Discord avatar address and starts the download if it changed.
.ifndef FROM_C_request_account_avatar
	.section .text.request_account_avatar,"ax",@progbits
	.globl request_account_avatar
	.type request_account_avatar,@function
request_account_avatar:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 128
	mov rcx, qword ptr [rip + account_discord_id]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 48], ymm0
	vmovups ymmword ptr [rbp - 80], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 144], ymm0
	test rcx, rcx
	je .L61025
	cmp byte ptr [rip + account_avatar_hash], 0
	je .L61025
	lea rdx, [rip + aHttpsCdnDiscor]
	lea r8, [rip + account_avatar_hash]
	lea rdi, [rbp - 144]
	mov esi, 128
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	jmp .L61065
.L61025:
	test rcx, rcx
	je .L61065
	shr rcx, 22
	movabs rax, 3074457345618258603
	lea rdi, [rbp - 144]
	mov esi, 128
	mov rdx, rcx
	mulx rax, rax, rax
	lea rdx, [rip + aHttpsCdnDiscor_0]
	add eax, eax
	lea eax, [rax + 2*rax]
	sub ecx, eax
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
.L61065:
	lea rsi, [rip + avatar_request_hash]
	lea rdi, [rbp - 144]
	vzeroupper
	call qword ptr [rip + strcmp_ptr]
	movzx r14d, byte ptr [rbp - 144]
	test eax, eax
	jne .L610a8
	mov eax, dword ptr [rip + data_3555308]
	or eax, dword ptr [rip + is_avatar_thread_busy]
	sete al
	test r14b, r14b
	setne cl
	and cl, al
	cmp cl, 1
	jne .L61130
.L610a8:
	lea rbx, [rip + avatar_picture_lock]
	mov rdi, rbx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	inc dword ptr [rip + arg]
	mov dword ptr [rip + data_3555308], 0
	mov rdi, rbx
	inc dword ptr [rip + data_3555300]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	vmovups ymm0, ymmword ptr [rbp - 144]
	vmovups ymm1, ymmword ptr [rbp - 112]
	vmovups ymm2, ymmword ptr [rbp - 80]
	vmovups ymm3, ymmword ptr [rbp - 48]
	vmovups ymmword ptr [rip + avatar_request_hash], ymm0
	vmovups ymmword ptr [rip + login_block_411e734], ymm1
	vmovups ymmword ptr [rip + login_block_411e754], ymm2
	vmovups ymmword ptr [rip + avatar_request_account], ymm3
	test r14b, r14b
	je .L61126
	add rsp, 128
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	jmp start_avatar_thread
.L61126:
	mov dword ptr [rip + is_avatar_wanted], 0
.L61130:
	add rsp, 128
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	ret
	int3
	.size request_account_avatar, . - request_account_avatar
.endif

// Writes the login file or removes it.
.ifndef FROM_C_save_login_file
	.section .text.save_login_file,"ax",@progbits
	.globl save_login_file
	.type save_login_file,@function
save_login_file:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	test edi, edi
	je .L611a9
	lea rdi, [rip + aDataLeonidaCon_11]
	lea rsi, [rip + aWb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L611ba
	mov r14, qword ptr [rip + fwrite_ptr]
	lea rdi, [rip + account_identity_block]
	mov esi, 1
	mov edx, 16
	mov rcx, rax
	mov rbx, rax
	call r14
	lea rdi, [rip + login_file_record]
	mov esi, 1
	mov edx, 24
	mov rcx, rbx
	call r14
	mov rdi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp qword ptr [rip + fclose_ptr]
.L611a9:
	lea rdi, [rip + aDataLeonidaCon_11]
	pop rbx
	pop r14
	pop rbp
	jmp qword ptr [rip + remove_ptr]
.L611ba:
	lea rdi, [rip + aVi2getherLogin_1]
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	jmp log_printf
	int3
	int3
	int3
	int3
	.size save_login_file, . - save_login_file
.endif

// Builds a numbered account request and sends it to the server.
.ifndef FROM_C_send_account_request
	.section .text.send_account_request,"ax",@progbits
	.globl send_account_request
	.type send_account_request,@function
send_account_request:
	movzx eax, word ptr [rip + login_short_411e6b6]
	xor edx, edx
	inc eax
	mov ecx, eax
	mov word ptr [rip + login_short_411e6b6], ax
	and ecx, 16383
	or ecx, 32768
	mov word ptr [rip + short_411e6b8], cx
	cmp edi, 34
	sete dl
	je .L6a6e5
	vxorps xmm0, xmm0, xmm0
	jmp .L6a6ed
.L6a6e5:
	vmovups xmm0, xmmword ptr [rip + account_identity_block]
.L6a6ed:
	push rbp
	mov rbp, rsp
	sub rsp, 80
	shl edx, 4
	mov byte ptr [rip + account_request_payload], al
	lea rax, [rip + account_request_payload]
	add rsi, 500
	mov byte ptr [rip + account_request_payload_b], ch
	mov word ptr [rip + account_request_payload_c], 0
	vmovups xmmword ptr [rip + account_request_payload_d], xmm0
	mov byte ptr [rip + account_request_type], dil
	or edx, 4
	mov dword ptr [rip + account_request_length], edx
	mov dword ptr [rip + account_request_tries], 5
	mov qword ptr [rip + account_request_next_at], rsi
	mov rsi, rax
	call send_encrypted_packet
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
	.size send_account_request, . - send_account_request
.endif

// Thread that downloads players' avatar pictures and stores them.
.ifndef FROM_C_download_avatars_thread
	.section .text.download_avatars_thread,"ax",@progbits
	.globl download_avatars_thread
	.type download_avatars_thread,@function
download_avatars_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 632
	mov edi, 16384
	call qword ptr [rip + malloc_ptr]
	mov dword ptr [rbp - 56], 0
	mov dword ptr [rbp - 52], 0
	mov qword ptr [rbp - 96], rax
	test rax, rax
	je .L6ad82
	mov r13, qword ptr [rip + clock_gettime_ptr]
	lea r12, [rbp - 80]
	movabs r14, 4835703278458516699
.L6a7ff:
	mov rbx, qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, 4
	mov rsi, r12
	lea r15, [rip + online_state_lock]
	call r13
	mov rdx, r14
	imul rax, qword ptr [rbp - 80], 1000
	mov rdi, r15
	mulx rcx, rcx, qword ptr [rbp - 72]
	shr rcx, 18
	add rcx, rax
	mov qword ptr [rbp - 104], rcx
	call rbx
	xor eax, eax
	xor ebx, ebx
	mov rdi, r15
	jmp .L6a860
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6a850:
	add ebx, ecx
	add rax, 16448
	cmp rax, 526336
	je .L6a8a0
.L6a860:
	xor ecx, ecx
	cmp word ptr [rax + rdi + 96], 0
	je .L6a850
	cmp byte ptr [rax + rdi + 116], 0
	je .L6a850
	cmp byte ptr [rax + rdi + 99], 0
	jne .L6a850
	mov rdx, qword ptr [rbp - 104]
	cmp rdx, qword ptr [rax + rdi + 136]
	jb .L6a850
	xor ecx, ecx
	cmp byte ptr [rax + rdi + 100], 0
	sete cl
	jmp .L6a850
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6a8a0:
	cmp ebx, 3
	jb .L6a980
	cmp dword ptr [rip + avatar_download_hold], 0
	jne .L6a980
	vmovups ymm0, ymmword ptr [rip + block_a9076d]
	xor eax, eax
	mov r14d, 32
	xor r15d, r15d
	mov byte ptr [rbp - 640], 0
	vmovups ymmword ptr [rbp - 672], ymm0
	jmp .L6a8f4
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L6a8e0:
	add r15, 16448
	cmp r15, 526336
	je .L6ab00
.L6a8f4:
	cmp word ptr [r15 + rdi + 96], 0
	je .L6a8e0
	cmp byte ptr [r15 + rdi + 116], 0
	je .L6a8e0
	cmp byte ptr [r15 + rdi + 99], 0
	jne .L6a8e0
	mov rcx, qword ptr [rbp - 104]
	cmp rcx, qword ptr [r15 + rdi + 136]
	jb .L6a8e0
	cmp byte ptr [r15 + rdi + 100], 0
	jne .L6a8e0
	movsxd r14, r14d
	mov esi, 449
	lea r12d, [rax + 1]
	lea rcx, [rip + text_a81c24]
	lea r8, [r15 + rdi + 116]
	mov byte ptr [r15 + rdi + 99], 3
	lea rdx, [rip + aSS_3]
	sub rsi, r14
	test eax, eax
	lea rax, [rip + byte_a816a4]
	lea rdi, [rbp + r14 - 672]
	cmove rcx, rax
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	add r14d, eax
	lea rdi, [rip + online_state_lock]
	mov eax, r12d
	jmp .L6a8e0
	nop dword ptr [rax]
.L6a980:
	mov rbx, rdi
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov rdi, rbx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	xor ebx, ebx
	lea r15, [rbp - 672]
	jmp .L6a9b4
	nop dword ptr [rax]
.L6a9a0:
	add rbx, 16448
	cmp rbx, 526336
	je .L6ad8f
.L6a9b4:
	mov edi, 4
	mov rsi, r15
	call r13
	mov rdx, r14
	mulx rax, rax, qword ptr [rbp - 664]
	lea rdx, [rip + online_state_lock]
	cmp word ptr [rbx + rdx + 96], 0
	je .L6a9a0
	cmp byte ptr [rbx + rdx + 116], 0
	je .L6a9a0
	cmp byte ptr [rbx + rdx + 99], 0
	jne .L6a9a0
	imul rcx, qword ptr [rbp - 672], 1000
	shr rax, 18
	add rax, rcx
	cmp rax, qword ptr [rbx + rdx + 136]
	jb .L6a9a0
	cmp rbx, 526336
	je .L6ad8f
	lea r14, [rip + online_state_lock]
	mov esi, 80
	lea rdx, [rip + aSSPng]
	lea rcx, [rip + aHttpsV2gGoodfe]
	xor eax, eax
	mov byte ptr [rbx + r14 + 99], 1
	lea r8, [rbx + r14 + 116]
	lea rbx, [rbp - 208]
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r14
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov rdi, rbx
	mov esi, 524288
	mov rdx, r15
	mov rcx, r12
	call download_https_file
	mov rbx, rax
	test rax, rax
	je .L6aaba
	mov r14d, dword ptr [rbp - 672]
	mov rdi, rbx
	lea rdx, [rbp - 56]
	lea rcx, [rbp - 52]
	lea r8, [rbp - 60]
	movsxd rsi, r14d
	call decode_picture_file
	mov r15, rax
	test rax, rax
	jne .L6aabd
	mov eax, dword ptr [rip + login_int_4429db4]
	lea ecx, [rax + 1]
	mov dword ptr [rip + login_int_4429db4], ecx
	cmp eax, 19
	jg .L6aaba
	mov edx, dword ptr [rbp - 60]
	lea rdi, [rip + aVi2getherAvata_0]
	mov esi, r14d
	xor eax, eax
	call log_printf
.L6aaba:
	xor r15d, r15d
.L6aabd:
	mov rdi, rbx
	mov rbx, qword ptr [rip + free_ptr]
	call rbx
	mov edx, dword ptr [rbp - 56]
	mov ecx, dword ptr [rbp - 52]
	mov r8, qword ptr [rbp - 96]
	lea rdi, [rbp - 177]
	mov rsi, r15
	call store_player_avatar
	mov rdi, r15
	call rbx
	movabs r14, 4835703278458516699
	jmp .L6ad6f
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6ab00:
	vzeroupper
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	lea rdi, [rbp - 672]
	mov esi, 1048576
	lea rdx, [rbp - 60]
	lea rcx, [rbp - 108]
	call download_https_file
	mov ecx, dword ptr [rbp - 60]
	test rax, rax
	mov r15, rax
	mov dword ptr [rbp - 44], 0
	setne al
	mov qword ptr [rbp - 120], r15
	cmp ecx, 17
	mov dword ptr [rbp - 48], ecx
	setge cl
	and cl, al
	cmp cl, 1
	jne .L6abe0
	mov eax, dword ptr [rbp - 48]
	xor r13d, r13d
	mov dword ptr [rbp - 44], 0
	jmp .L6ab7d
	.byte 0x0f,0x1f,0x40,0x00
.L6ab60:
	mov rdi, r15
	call qword ptr [rip + free_ptr]
	mov eax, dword ptr [rbp - 48]
	mov r15, qword ptr [rbp - 120]
	lea r13d, [r13 + r14 + 16]
	sub eax, r13d
	cmp eax, 16
	jle .L6abe0
.L6ab7d:
	movsxd r12, r13d
	add eax, -16
	mov r14d, dword ptr [r15 + r12 + 12]
	mov dword ptr [rbp - 80], 0
	mov dword ptr [rbp - 84], 0
	cmp r14d, eax
	ja .L6abe0
	add r12, r15
	mov rsi, r14
	lea rdx, [rbp - 80]
	lea rcx, [rbp - 84]
	lea r8, [rbp - 124]
	lea rdi, [r12 + 16]
	call decode_picture_file
	mov r15, rax
	test rax, rax
	je .L6ab60
	mov edx, dword ptr [rbp - 80]
	mov ecx, dword ptr [rbp - 84]
	mov r8, qword ptr [rbp - 96]
	mov rdi, r12
	mov rsi, r15
	call store_player_avatar
	inc dword ptr [rbp - 44]
	jmp .L6ab60
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L6abe0:
	lea rdi, [rip + online_state_lock]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	test r15, r15
	jne .L6ac10
	mov eax, dword ptr [rbp - 108]
	mov ecx, 4294966896
	add eax, ecx
	cmp eax, 100
	jae .L6ac10
	mov cl, 1
	mov dword ptr [rip + avatar_download_hold], 1
	jmp .L6ac1a
	nop
.L6ac10:
	cmp dword ptr [rip + avatar_download_hold], 0
	setne cl
.L6ac1a:
	mov eax, dword ptr [rip + login_data_35e6af4]
	mov r13, qword ptr [rip + clock_gettime_ptr]
	lea r12, [rbp - 80]
	lea rdi, [rip + online_state_lock]
	inc eax
	test cl, 1
	mov ecx, 0
	cmovne eax, ecx
	test r15, r15
	cmovne eax, ecx
	setne r14b
	xor r15d, r15d
	mov dword ptr [rip + login_data_35e6af4], eax
	jmp .L6acc8
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6ac60:
	mov edi, 4
	mov rsi, r12
	call r13
	movabs rdx, 4835703278458516699
	imul rsi, qword ptr [rbp - 80], 1000
	mov ecx, 6
	mov r8d, 500
	lea rdi, [rip + online_state_lock]
	mulx rdx, rdx, qword ptr [rbp - 72]
	mov eax, dword ptr [rip + login_data_35e6af4]
	shr rdx, 18
	cmp eax, 6
	cmovl ecx, eax
	shlx rcx, r8, rcx
	add rcx, rsi
	add rcx, rdx
.L6acb0:
	mov qword ptr [r15 + rdi + 136], rcx
.L6acb8:
	add r15, 16448
	cmp r15, 526336
	je .L6acf0
.L6acc8:
	cmp byte ptr [r15 + rdi + 99], 3
	jne .L6acb8
	mov byte ptr [r15 + rdi + 99], 0
	mov byte ptr [r15 + rdi + 100], r14b
	test eax, eax
	jne .L6ac60
	xor eax, eax
	xor ecx, ecx
	jmp .L6acb0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6acf0:
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	cmp dword ptr [rip + login_data_35e6af4], 4
	movabs r14, 4835703278458516699
	jge .L6ad65
	mov r15d, dword ptr [rbp - 48]
	mov edi, 4
	mov rsi, r12
	sar r15d, 10
	call r13
	mov rdx, r14
	imul eax, dword ptr [rbp - 80], 1000
	lea r9, [rip + aAnOlderServerO]
	lea rdi, [rip + aVi2getherDOfDP]
	mov ecx, r15d
	mulx r8, r8, qword ptr [rbp - 72]
	mov esi, dword ptr [rbp - 44]
	mov edx, ebx
	sub eax, dword ptr [rbp - 104]
	shr r8, 18
	add r8d, eax
	cmp dword ptr [rip + avatar_download_hold], 0
	lea rax, [rip + byte_a816a4]
	cmove r9, rax
	xor eax, eax
	call log_printf
.L6ad65:
	mov rdi, qword ptr [rbp - 120]
	call qword ptr [rip + free_ptr]
.L6ad6f:
	mov dword ptr [rbp - 56], 0
	mov dword ptr [rbp - 52], 0
	jmp .L6a7ff
.L6ad82:
	lea rdi, [rip + online_state_lock]
	call qword ptr [rip + pthread_mutex_lock_ptr]
.L6ad8f:
	dec dword ptr [rip + data_3566298]
	lea rdi, [rip + online_state_lock]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov rdi, qword ptr [rbp - 96]
	call qword ptr [rip + free_ptr]
	xor eax, eax
	add rsp, 632
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size download_avatars_thread, . - download_avatars_thread
.endif

// Crops and scales a downloaded picture into the player's avatar slot.
.ifndef FROM_C_store_player_avatar
	.section .text.store_player_avatar,"ax",@progbits
	.globl store_player_avatar
	.type store_player_avatar,@function
store_player_avatar:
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
	jne .L6afc1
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
.L6ae40:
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
.L6aea0:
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
.L6aef0:
	mov r12d, r10d
	xor r11d, r11d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6af00:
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
	jne .L6af00
	inc r13
	cmp r13, qword ptr [rbp - 136]
	lea r10d, [r12 + r11]
	setl r9b
	cmp r13, r15
	sete bl
	add r8, qword ptr [rbp - 64]
	or bl, r9b
	test bl, bl
	jne .L6aef0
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
	jne .L6aea0
	mov rsi, qword ptr [rbp - 96]
	cmp rsi, 64
	jne .L6ae40
	mov rdi, qword ptr [rbp - 56]
	mov esi, 64
	call round_picture_corners
.L6afc1:
	lea r15, [rip + online_state_lock]
	mov rdi, r15
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov rbx, qword ptr [rip + strncmp_ptr]
	movabs r12, 4835703278458516699
	mov r13d, 2000
	xor r14d, r14d
	jmp .L6b070
.L6aff0:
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
.L6b060:
	add r14, 16448
	cmp r14, 526336
	je .L6b0eb
.L6b070:
	movzx eax, byte ptr [r14 + r15 + 99]
	or eax, 2
	cmp eax, 3
	jne .L6b060
	mov rdi, qword ptr [rbp - 88]
	lea rsi, [r14 + r15 + 116]
	mov edx, 12
	call rbx
	test eax, eax
	jne .L6b060
	cmp byte ptr [rbp - 41], 0
	je .L6aff0
	mov rsi, qword ptr [rbp - 56]
	lea rdi, [r14 + r15 + 160]
	mov edx, 16384
	call qword ptr [rip + memcpy_ptr]
	mov eax, dword ptr [rip + login_int_35662cc]
	inc eax
	mov dword ptr [rip + login_int_35662cc], eax
	mov dword ptr [r14 + r15 + 108], eax
	mov byte ptr [r14 + r15 + 99], 2
	movzx esi, byte ptr [r14 + r15 + 100]
	test esi, esi
	je .L6b060
	inc esi
	lea rdi, [rip + aVi2getherAPlay]
	xor eax, eax
	call log_printf
	jmp .L6b060
.L6b0eb:
	lea rdi, [rip + online_state_lock]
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
	.size store_player_avatar, . - store_player_avatar
.endif

// Thread that downloads and decodes the account avatar picture.
.ifndef FROM_C_load_account_avatar_thread
	.section .text.load_account_avatar_thread,"ax",@progbits
	.globl load_account_avatar_thread
	.type load_account_avatar_thread,@function
load_account_avatar_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rdi
	lea rdi, [rip + login_block_411e794]
	lea rdx, [rbp - 56]
	lea rcx, [rbp - 68]
	mov esi, 524288
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 44], 0
	call download_https_file
	mov r15, rax
	test rax, rax
	je .L6c3d3
	mov r12d, dword ptr [rbp - 56]
	lea rdx, [rbp - 48]
	lea rcx, [rbp - 44]
	lea r8, [rbp - 52]
	mov rdi, r15
	movsxd rsi, r12d
	call decode_picture_file
	mov r14, rax
	test rax, rax
	jne .L6c3d6
	mov eax, dword ptr [rip + login_int_4429db4]
	lea ecx, [rax + 1]
	mov dword ptr [rip + login_int_4429db4], ecx
	cmp eax, 19
	jg .L6c3d3
	mov edx, dword ptr [rbp - 52]
	lea rdi, [rip + aVi2getherAvata_0]
	mov esi, r12d
	xor eax, eax
	xor r14d, r14d
	call log_printf
	jmp .L6c3d6
.L6c3d3:
	xor r14d, r14d
.L6c3d6:
	mov rdi, r15
	call qword ptr [rip + free_ptr]
	mov ecx, dword ptr [rbp - 48]
	mov eax, dword ptr [rbp - 44]
	test r14, r14
	setne dl
	test ecx, ecx
	setg sil
	test eax, eax
	setg dil
	and dil, sil
	and dil, dl
	cmp dil, 1
	jne .L6c51b
	mov esi, ecx
	mov edi, eax
	mov r15d, 128
	lea r11, [rip + own_avatar_pixels]
	mov qword ptr [rbp - 64], rbx
	cmp esi, eax
	mov ecx, esi
	cmovb edi, esi
	cmp edi, 128
	cmovb r15d, edi
	sub ecx, edi
	sub eax, edi
	xor r12d, r12d
	mov edx, ecx
	mov r8d, eax
	lea r10d, [4*r15]
	shr edx, 31
	shr r8d, 31
	add edx, ecx
	add r8d, eax
	sar edx
	sar r8d
	movsxd r9, edx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6c460:
	mov eax, edi
	xor edx, edx
	xor ecx, ecx
	xor ebx, ebx
	imul eax, r12d
	div r15d
	add eax, r8d
	movsxd r13, eax
	imul r13, rsi
	add r13, r9
	.byte 0x0f,0x1f,0x40,0x00
.L6c480:
	mov eax, ecx
	xor edx, edx
	add ecx, edi
	div r15d
	add rax, r13
	mov eax, dword ptr [r14 + 4*rax]
	mov dword ptr [r11 + 4*rbx], eax
	inc rbx
	cmp r15, rbx
	jne .L6c480
	inc r12
	add r11, r10
	cmp r12, r15
	jne .L6c460
	lea rdi, [rip + own_avatar_pixels]
	mov esi, r15d
	call round_picture_corners
	lea rdi, [rip + avatar_picture_lock]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov eax, dword ptr [rip + arg]
	cmp eax, dword ptr [rbp - 64]
	jne .L6c4fa
	mov rdx, r15
	lea rdi, [rip + account_avatar_pixels]
	lea rsi, [rip + own_avatar_pixels]
	imul rdx, r15
	shl rdx, 2
	call qword ptr [rip + memcpy_ptr]
	mov dword ptr [rip + data_3555308], r15d
	inc dword ptr [rip + data_3555300]
.L6c4fa:
	lea rdi, [rip + avatar_picture_lock]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	lea rdi, [rip + aVi2getherAvata_2]
	mov esi, r15d
	mov edx, r15d
	xor eax, eax
	call log_printf
.L6c51b:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
	mov dword ptr [rip + is_avatar_thread_busy], 0
	xor eax, eax
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size load_account_avatar_thread, . - load_account_avatar_thread
.endif

// Forgets the saved login and shows a status message.
.ifndef FROM_C_reset_discord_login_c0a10
	.section .text.reset_discord_login_c0a10,"ax",@progbits
	.globl reset_discord_login_c0a10
	.type reset_discord_login_c0a10,@function
reset_discord_login_c0a10:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp dword ptr [rip + is_logged_in_v1003], 0
	mov rbx, rdi
	je .Lc0a2f
	lea rdi, [rip + aDataLeonidaCon_11]
	call qword ptr [rip + remove_ptr]
.Lc0a2f:
	vxorps xmm0, xmm0, xmm0
	mov byte ptr [rip + account_identity_block_v1003], 0
	mov byte ptr [rip + data_4ef4b09], 0
	mov byte ptr [rip + data_4ef4b0a], 0
	mov byte ptr [rip + data_4ef4b0b], 0
	mov byte ptr [rip + data_4ef4b0c], 0
	mov byte ptr [rip + data_4ef4b0d], 0
	mov byte ptr [rip + data_4ef4b0e], 0
	mov byte ptr [rip + data_4ef4b0f], 0
	mov byte ptr [rip + data_4ef4b10], 0
	mov byte ptr [rip + data_4ef4b11], 0
	mov byte ptr [rip + data_4ef4b12], 0
	mov byte ptr [rip + data_4ef4b13], 0
	mov byte ptr [rip + data_4ef4b14], 0
	mov byte ptr [rip + data_4ef4b15], 0
	mov byte ptr [rip + data_4ef4b16], 0
	mov byte ptr [rip + data_4ef4b17], 0
	mov qword ptr [rip + account_request_state_v1003], 0
	mov dword ptr [rip + is_logged_in_v1003], 0
	mov byte ptr [rip + login_file_record_v1003], 0
	mov dword ptr [rip + account_request_length_v1003], 0
	mov byte ptr [rip + account_avatar_hash_v1003], 0
	mov byte ptr [rip + account_display_name_v1003], 0
	vmovups xmmword ptr [rip + account_discord_id_v1003], xmm0
	call request_account_avatar_cdb80
	xor edi, edi
	call build_login_qr_code_cd780
	test rbx, rbx
	je .Lc0b46
	lea rdi, [rip + online_status_text_v1003]
	lea rdx, [rip + aS]
	mov esi, 96
	mov rcx, rbx
	xor eax, eax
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
.Lc0b46:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	.size reset_discord_login_c0a10, . - reset_discord_login_c0a10
.endif

// Starts the thread that downloads the account avatar.
.ifndef FROM_C_start_avatar_thread_c0f20
	.section .text.start_avatar_thread_c0f20,"ax",@progbits
	.globl start_avatar_thread_c0f20
	.type start_avatar_thread_c0f20,@function
start_avatar_thread_c0f20:
	cmp dword ptr [rip + is_avatar_thread_busy_v1003], 0
	je .Lc0f34
	mov dword ptr [rip + is_avatar_wanted_v1003], 1
	ret
.Lc0f34:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov dword ptr [rip + is_avatar_wanted_v1003], 0
	mov dword ptr [rip + is_avatar_thread_busy_v1003], 1
	lea rbx, [rbp - 16]
	vmovups ymm0, ymmword ptr [rip + avatar_request_hash_v1003]
	mov rdi, rbx
	vmovups ymmword ptr [rip + block_4ef4cb4], ymm0
	vmovups ymm0, ymmword ptr [rip + login_block_4ef4c54]
	vmovups ymmword ptr [rip + login_block_4ef4cd4], ymm0
	vmovups ymm0, ymmword ptr [rip + login_block_4ef4c74]
	vmovups ymmword ptr [rip + login_block_4ef4cf4], ymm0
	vmovups ymm0, ymmword ptr [rip + avatar_request_account_v1003]
	vmovups ymmword ptr [rip + login_block_4ef4d14], ymm0
	vzeroupper
	call qword ptr [rip + pthread_attr_init_ptr]
	mov rdi, rbx
	mov esi, 1
	call qword ptr [rip + pthread_attr_setdetachstate_ptr]
	mov esi, 1048576
	mov rdi, rbx
	call qword ptr [rip + pthread_attr_setstacksize_ptr]
	mov ecx, dword ptr [rip + avatar_request_serial_v1003]
	lea rdx, [rip + fetch_own_avatar_thread]
	lea rdi, [rbp - 24]
	mov rsi, rbx
	call qword ptr [rip + pthread_create_ptr]
	test eax, eax
	je .Lc0ff3
	lea rdi, [rip + aVi2getherAvata]
	xor eax, eax
	mov dword ptr [rip + is_avatar_thread_busy_v1003], 0
	call log_printf_7eef0
.Lc0ff3:
	lea rdi, [rbp - 16]
	call qword ptr [rip + pthread_attr_destroy_ptr]
	add rsp, 24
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
	.size start_avatar_thread_c0f20, . - start_avatar_thread_c0f20
.endif

// Turns the login code into a QR code for the menu.
.ifndef FROM_C_build_login_qr_code_cd780
	.section .text.build_login_qr_code_cd780,"ax",@progbits
	.globl build_login_qr_code_cd780
	.type build_login_qr_code_cd780,@function
build_login_qr_code_cd780:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 896
	mov eax, dword ptr [rip + login_state_v1003]
	mov dword ptr [rip + login_state_v1003], edi
	and edi, 6
	cmp edi, 2
	jne .Lcd8cf
	xor eax, eax
	lea rcx, [rip + login_state_v1003]
	nop
.Lcd7b0:
	movzx edx, byte ptr [rax + rcx + 164]
	mov byte ptr [rbp + rax - 80], dl
	test dl, dl
	je .Lcd7e2
	lea esi, [rdx - 97]
	lea edi, [rdx - 32]
	movzx edx, dl
	cmp sil, 26
	movzx esi, dil
	cmovae esi, edx
	mov byte ptr [rbp + rax - 80], sil
	inc rax
	cmp rax, 63
	jne .Lcd7b0
.Lcd7e2:
	mov byte ptr [rbp - 17], 0
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 912]
	lea rdx, [rbp - 496]
	mov ecx, 1
	mov r8d, 1
	mov r9d, 10
	push 1
	push -1
	call qrcodegen_encodeText_74060
	add rsp, 16
	test al, al
	je .Lcdaf8
	movzx ebx, byte ptr [rbp - 496]
	lea eax, [rbx - 21]
	cmp al, -99
	jae .Lcdb5c
	lea rdi, [rip + avatar_picture_lock_v1003]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	movzx eax, byte ptr [rbp - 496]
	mov edx, ebx
	lea rsi, [rip + login_data_35e86bc]
	xor edi, edi
	xor r8d, r8d
	lea ecx, [rax - 21]
	jmp .Lcd872
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lcd860:
	inc r8
	add rdi, rax
	add rsi, rdx
	cmp r8, rdx
	je .Lcdb15
.Lcd872:
	mov r9, rdi
	xor r10d, r10d
	jmp .Lcd892
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lcd880:
	xor r11d, r11d
.Lcd883:
	mov byte ptr [rsi + r10], r11b
	inc r10
	inc r9
	cmp rdx, r10
	je .Lcd860
.Lcd892:
	cmp r8, rax
	setae r11b
	cmp r10, rax
	setae r14b
	or r14b, r11b
	jne .Lcd880
	cmp cl, -99
	jae .Lcdb3a
	mov r11d, r9d
	mov r14d, r9d
	shr r11d, 3
	and r14d, 7
	movzx r11d, byte ptr [rbp + r11 - 495]
	bt r11d, r14d
	setb r11b
	jmp .Lcd883
.Lcd8cf:
	and eax, -2
	mov byte ptr [rip + login_link_code_v1003], 0
	mov byte ptr [rip + login_data_4ef4b89], 0
	mov byte ptr [rip + login_data_4ef4b8a], 0
	mov byte ptr [rip + login_data_4ef4b8b], 0
	mov byte ptr [rip + login_data_4ef4b8c], 0
	mov byte ptr [rip + data_4ef4b8d], 0
	mov byte ptr [rip + login_data_4ef4b8e], 0
	mov byte ptr [rip + login_data_4ef4b8f], 0
	mov byte ptr [rip + int_4ef4b90], 0
	mov byte ptr [rip + login_data_4ef4b91], 0
	mov byte ptr [rip + login_data_4ef4b92], 0
	mov byte ptr [rip + login_data_4ef4b93], 0
	mov byte ptr [rip + login_qr_data_a_v1003], 0
	mov byte ptr [rip + login_data_4ef4b95], 0
	mov byte ptr [rip + login_data_4ef4b96], 0
	mov byte ptr [rip + login_data_4ef4b97], 0
	mov byte ptr [rip + login_data_4ef4b98], 0
	mov byte ptr [rip + login_data_4ef4b99], 0
	mov byte ptr [rip + login_data_4ef4b9a], 0
	mov byte ptr [rip + login_data_4ef4b9b], 0
	mov byte ptr [rip + login_data_4ef4b9c], 0
	mov byte ptr [rip + login_data_4ef4b9d], 0
	mov byte ptr [rip + login_data_4ef4b9e], 0
	mov byte ptr [rip + login_data_4ef4b9f], 0
	mov byte ptr [rip + login_data_4ef4ba0], 0
	mov byte ptr [rip + login_data_4ef4ba1], 0
	mov byte ptr [rip + login_data_4ef4ba2], 0
	mov byte ptr [rip + login_data_4ef4ba3], 0
	mov byte ptr [rip + login_data_4ef4ba4], 0
	mov byte ptr [rip + login_data_4ef4ba5], 0
	mov byte ptr [rip + login_data_4ef4ba6], 0
	mov byte ptr [rip + login_data_4ef4ba7], 0
	mov byte ptr [rip + login_data_4ef4ba8], 0
	mov byte ptr [rip + login_data_4ef4ba9], 0
	mov byte ptr [rip + login_data_4ef4baa], 0
	mov byte ptr [rip + login_data_4ef4bab], 0
	mov byte ptr [rip + login_data_4ef4bac], 0
	mov byte ptr [rip + login_data_4ef4bad], 0
	mov byte ptr [rip + login_data_4ef4bae], 0
	mov byte ptr [rip + login_data_4ef4baf], 0
	mov byte ptr [rip + login_data_4ef4bb0], 0
	mov byte ptr [rip + login_data_4ef4bb1], 0
	mov byte ptr [rip + login_data_4ef4bb2], 0
	mov byte ptr [rip + login_data_4ef4bb3], 0
	mov byte ptr [rip + login_qr_data_b_v1003], 0
	mov byte ptr [rip + login_data_4ef4bb5], 0
	mov byte ptr [rip + login_data_4ef4bb6], 0
	mov byte ptr [rip + login_data_4ef4bb7], 0
	mov byte ptr [rip + login_data_4ef4bb8], 0
	mov byte ptr [rip + login_data_4ef4bb9], 0
	mov byte ptr [rip + login_data_4ef4bba], 0
	mov byte ptr [rip + login_data_4ef4bbb], 0
	mov byte ptr [rip + login_data_4ef4bbc], 0
	mov byte ptr [rip + login_data_4ef4bbd], 0
	mov byte ptr [rip + login_data_4ef4bbe], 0
	mov byte ptr [rip + login_data_4ef4bbf], 0
	mov byte ptr [rip + login_data_4ef4bc0], 0
	mov byte ptr [rip + login_data_4ef4bc1], 0
	mov byte ptr [rip + login_data_4ef4bc2], 0
	mov byte ptr [rip + login_data_4ef4bc3], 0
	mov byte ptr [rip + login_data_4ef4bc4], 0
	mov byte ptr [rip + login_data_4ef4bc5], 0
	mov byte ptr [rip + login_data_4ef4bc6], 0
	mov byte ptr [rip + login_data_4ef4bc7], 0
	mov byte ptr [rip + login_data_4ef4bc8], 0
	mov byte ptr [rip + login_data_4ef4bc9], 0
	mov byte ptr [rip + login_data_4ef4bca], 0
	mov byte ptr [rip + login_data_4ef4bcb], 0
	mov byte ptr [rip + login_data_4ef4bcc], 0
	mov byte ptr [rip + login_data_4ef4bcd], 0
	mov byte ptr [rip + login_data_4ef4bce], 0
	mov byte ptr [rip + login_data_4ef4bcf], 0
	mov byte ptr [rip + login_data_4ef4bd0], 0
	mov byte ptr [rip + login_data_4ef4bd1], 0
	mov byte ptr [rip + login_data_4ef4bd2], 0
	mov byte ptr [rip + login_data_4ef4bd3], 0
	mov qword ptr [rip + login_code_expires_at_v1003], 0
	cmp eax, 2
	je .Lcdb06
	jmp .Lcdb2e
.Lcdaf8:
	lea rdi, [rip + aVi2getherLogin_0]
	xor eax, eax
	call log_printf_7eef0
.Lcdb06:
	lea rdi, [rip + avatar_picture_lock_v1003]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	xor ebx, ebx
.Lcdb15:
	mov dword ptr [rip + data_35e86b4], ebx
	lea rdi, [rip + avatar_picture_lock_v1003]
	inc dword ptr [rip + data_35e86b0]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
.Lcdb2e:
	add rsp, 896
	pop rbx
	pop r14
	pop rbp
	ret
.Lcdb3a:
	lea rdi, [rip + aGetmodulebound]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a21QrsizeQrsize]
	mov edx, 774
	.byte 0x67,0xe8,0x96,0x59,0xfa,0xff
	ud2
.Lcdb5c:
	lea rdi, [rip + aQrcodegenGetsi]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aQrcodegenVersi_0]
	mov edx, 758
	.byte 0x67,0xe8,0x74,0x59,0xfa,0xff
	ud2
	int3
	int3
	.size build_login_qr_code_cd780, . - build_login_qr_code_cd780
.endif

// Builds the Discord avatar address and starts the download if it changed.
.ifndef FROM_C_request_account_avatar_cdb80
	.section .text.request_account_avatar_cdb80,"ax",@progbits
	.globl request_account_avatar_cdb80
	.type request_account_avatar_cdb80,@function
request_account_avatar_cdb80:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 128
	mov rcx, qword ptr [rip + account_discord_id_v1003]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 48], ymm0
	vmovups ymmword ptr [rbp - 80], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 144], ymm0
	test rcx, rcx
	je .Lcdbe5
	cmp byte ptr [rip + account_avatar_hash_v1003], 0
	je .Lcdbe5
	lea rdx, [rip + aHttpsCdnDiscor]
	lea r8, [rip + account_avatar_hash_v1003]
	lea rdi, [rbp - 144]
	mov esi, 128
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	jmp .Lcdc25
.Lcdbe5:
	test rcx, rcx
	je .Lcdc25
	shr rcx, 22
	movabs rax, 3074457345618258603
	lea rdi, [rbp - 144]
	mov esi, 128
	mov rdx, rcx
	mulx rax, rax, rax
	lea rdx, [rip + aHttpsCdnDiscor_0]
	add eax, eax
	lea eax, [rax + 2*rax]
	sub ecx, eax
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
.Lcdc25:
	lea rsi, [rip + avatar_request_hash_v1003]
	lea rdi, [rbp - 144]
	vzeroupper
	call qword ptr [rip + strcmp_ptr]
	movzx r14d, byte ptr [rbp - 144]
	test eax, eax
	jne .Lcdc68
	mov eax, dword ptr [rip + data_35e86b8]
	or eax, dword ptr [rip + is_avatar_thread_busy_v1003]
	sete al
	test r14b, r14b
	setne cl
	and cl, al
	cmp cl, 1
	jne .Lcdcf0
.Lcdc68:
	lea rbx, [rip + avatar_picture_lock_v1003]
	mov rdi, rbx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	inc dword ptr [rip + avatar_request_serial_v1003]
	mov dword ptr [rip + data_35e86b8], 0
	mov rdi, rbx
	inc dword ptr [rip + data_35e86b0]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	vmovups ymm0, ymmword ptr [rbp - 144]
	vmovups ymm1, ymmword ptr [rbp - 112]
	vmovups ymm2, ymmword ptr [rbp - 80]
	vmovups ymm3, ymmword ptr [rbp - 48]
	vmovups ymmword ptr [rip + avatar_request_hash_v1003], ymm0
	vmovups ymmword ptr [rip + login_block_4ef4c54], ymm1
	vmovups ymmword ptr [rip + login_block_4ef4c74], ymm2
	vmovups ymmword ptr [rip + avatar_request_account_v1003], ymm3
	test r14b, r14b
	je .Lcdce6
	add rsp, 128
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	jmp start_avatar_thread_c0f20
.Lcdce6:
	mov dword ptr [rip + is_avatar_wanted_v1003], 0
.Lcdcf0:
	add rsp, 128
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	ret
	int3
	.size request_account_avatar_cdb80, . - request_account_avatar_cdb80
.endif

// Writes the login file or removes it.
.ifndef FROM_C_save_login_file_cdd00
	.section .text.save_login_file_cdd00,"ax",@progbits
	.globl save_login_file_cdd00
	.type save_login_file_cdd00,@function
save_login_file_cdd00:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	test edi, edi
	je .Lcdd69
	lea rdi, [rip + aDataLeonidaCon_11]
	lea rsi, [rip + aWb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .Lcdd7a
	mov r14, qword ptr [rip + fwrite_ptr]
	lea rdi, [rip + account_identity_block_v1003]
	mov esi, 1
	mov edx, 16
	mov rcx, rax
	mov rbx, rax
	call r14
	lea rdi, [rip + login_file_record_v1003]
	mov esi, 1
	mov edx, 24
	mov rcx, rbx
	call r14
	mov rdi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp qword ptr [rip + fclose_ptr]
.Lcdd69:
	lea rdi, [rip + aDataLeonidaCon_11]
	pop rbx
	pop r14
	pop rbp
	jmp qword ptr [rip + remove_ptr]
.Lcdd7a:
	lea rdi, [rip + aVi2getherLogin_1]
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	jmp log_printf_7eef0
	int3
	int3
	int3
	int3
	.size save_login_file_cdd00, . - save_login_file_cdd00
.endif
