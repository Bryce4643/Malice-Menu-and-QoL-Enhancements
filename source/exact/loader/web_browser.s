// The exact code of loader/web_browser.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Serves the menu's web view mailbox and writes page frames to its framebuffer block.
.ifndef FROM_C_service_web_browser
	.section .text.service_web_browser,"ax",@progbits
	.globl service_web_browser
	.type service_web_browser,@function
service_web_browser:
	cmp dword ptr [rip + is_web_render_configured], 0
	je .L24d7d
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1704
	mov rbx, rdi
	lea rsi, [rbp - 1744]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	imul r15, qword ptr [rbp - 1744], 1000
	movabs rdx, 4835703278458516699
	add rbx, 65392
	mulx r14, r14, qword ptr [rbp - 1736]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L24d80
	lea rsi, [rbp - 80]
	mov rdi, rbx
	mov edx, 16
	xor ecx, ecx
	call copy_game_memory_direct
	test eax, eax
	jne .L24e01
	jmp .L24d9b
.L24d7d:
	xor eax, eax
	ret
.L24d80:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 80]
	mov rsi, rbx
	mov ecx, 16
	call read_game_memory
	test eax, eax
	jne .L24e01
.L24d9b:
	xor eax, eax
	cmp dword ptr [rbp - 80], 826426952
	jne .L24e06
	mov rcx, qword ptr [rbp - 72]
	cmp rcx, 65536
	jb .L24e06
	mov edx, ecx
	and edx, 4095
	jne .L24e06
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L24dde
	mov rdi, rcx
	lea rsi, [rip + web_menu_box]
	mov edx, 64
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L24df8
.L24dde:
	mov edi, dword ptr [rip + pid]
	mov rsi, rcx
	lea rdx, [rip + web_menu_box]
	mov ecx, 64
	call read_game_memory
.L24df8:
	test eax, eax
	mov eax, 0
	je .L24e18
.L24e01:
	mov eax, 4294967295
.L24e06:
	add rsp, 1704
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L24e18:
	mov ecx, 1128416855
	mov edx, dword ptr [rip + web_browser_int_445e124]
	xor ecx, dword ptr [rip + web_menu_box]
	xor edx, 1
	or edx, ecx
	mov ecx, dword ptr [rip + web_browser_int_445e128]
	xor ecx, 1048576
	or ecx, edx
	mov ecx, dword ptr [rip + web_browser_int_445e130]
	movzx edx, word ptr [rip + web_view_size]
	setne sil
	cmp ecx, 1040385
	setae dil
	cmp dx, 64
	setb r8b
	or r8b, dil
	or r8b, sil
	movzx esi, word ptr [rip + web_browser_data_445e12e]
	cmp si, 64
	setb dil
	cmp dx, 2049
	setae r9b
	or r9b, dil
	cmp si, 2049
	setae dil
	or dil, r9b
	or dil, r8b
	jne .L24e06
	movzx edx, dx
	movzx esi, si
	imul esi, edx
	shl esi, 2
	cmp esi, ecx
	ja .L24e06
	mov rdi, qword ptr [rbp - 72]
	cmp rdi, qword ptr [rip + web_render_game_box]
	jne .L24fd3
.L24eba:
	shr r14, 18
	add r14, r15
	cmp dword ptr [rip + web_browser_int_445e134], 0
	je .L250fa
	cmp dword ptr [rip + web_render_thread_state], 0
	lea rax, [r14 + 1000]
	mov qword ptr [rip + next_service_at], rax
	jne .L25107
	mov edi, 1
	mov esi, 1040384
	call qword ptr [rip + calloc_ptr]
	mov edi, 1040384
	mov qword ptr [rip + data_3554208], rax
	call qword ptr [rip + malloc_ptr]
	vmovd xmm0, dword ptr [rip + web_view_size]
	lea rbx, [rbp - 1744]
	mov qword ptr [rip + data_3554210], rax
	mov rdi, rbx
	vpmovzxwd xmm0, xmm0
	vmovq qword ptr [rip + web_browser_data_3554200], xmm0
	mov dword ptr [rip + is_web_render_running], 1
	call qword ptr [rip + pthread_attr_init_ptr]
	mov esi, 262144
	mov rdi, rbx
	call qword ptr [rip + pthread_attr_setstacksize_ptr]
	xor ecx, ecx
	cmp qword ptr [rip + data_3554208], 0
	je .L24f89
	cmp qword ptr [rip + data_3554210], 0
	je .L24f89
	lea rdi, [rip + newthread]
	lea rdx, [rip + run_web_render_thread]
	lea rsi, [rbp - 1744]
	xor ecx, ecx
	call qword ptr [rip + pthread_create_ptr]
	xor ecx, ecx
	test eax, eax
	sete cl
.L24f89:
	lea rdi, [rbp - 1744]
	mov dword ptr [rip + web_render_thread_state], ecx
	call qword ptr [rip + pthread_attr_destroy_ptr]
	cmp dword ptr [rip + web_render_thread_state], 0
	jne .L25107
	lea rdi, [rip + aWebrenderWorke]
	call log_line
	mov dword ptr [rip + is_web_render_configured], 0
	mov dword ptr [rip + web_render_published_state], 3
	call publish_web_render_status
	jmp .L24e06
.L24fd3:
	add rdi, 4096
	lea rsi, [rbp - 1744]
	mov edx, 1644
	call read_menu_memory
	test eax, eax
	jne .L24e01
	lea rdi, [rip + web_render_status_block]
	mov edx, 1644
	xor esi, esi
	xor ebx, ebx
	call qword ptr [rip + memset_ptr]
	mov eax, dword ptr [rbp - 1720]
	mov ecx, dword ptr [rbp - 1728]
	vmovups xmm1, xmmword ptr [rip + web_browser_block_a9ce83]
	inc eax
	inc ecx
	and eax, -2
	cmp dword ptr [rbp - 1744], 1396852311
	cmovne eax, ebx
	cmovne ecx, ebx
	mov dword ptr [rip + web_render_request_count], eax
	mov eax, 4
	vmovd xmm0, eax
	mov eax, 1
	vpinsrd xmm0, xmm0, eax, 1
	mov rax, qword ptr [rbp - 72]
	vpinsrd xmm0, xmm0, ecx, 2
	vpinsrd xmm0, xmm0, dword ptr [rip + web_menu_request_number], 3
	vmovdqu xmmword ptr [rip + web_browser_data_3554870], xmm0
	mov dword ptr [rip + web_render_send_reset], 0
	vmovups xmmword ptr [rip + web_browser_block_3554eb4], xmm1
	mov word ptr [rip + web_browser_short_3554ec4], 41
	mov qword ptr [rip + web_render_game_box], rax
	call publish_web_render_status
	test eax, eax
	jne .L24e01
	mov edi, 4096
	add rdi, qword ptr [rip + web_render_game_box]
	movabs rbx, 5691819607
	lea rsi, [rbp - 88]
	mov edx, 8
	mov qword ptr [rbp - 88], rbx
	call write_menu_memory
	test eax, eax
	jne .L24e01
	mov qword ptr [rip + web_render_status_block], rbx
	movzx edx, word ptr [rip + web_view_size]
	movzx ecx, word ptr [rip + web_browser_data_445e12e]
	lea rdi, [rip + aWebrenderFrame]
	xor eax, eax
	mov rsi, qword ptr [rip + web_render_game_box]
	call log_printf
	xor eax, eax
	jmp .L24eba
.L250fa:
	cmp dword ptr [rip + web_render_thread_state], 0
	je .L24e06
.L25107:
	mov dword ptr [rip + web_browser_int_35541d8], 1
	movzx eax, word ptr [rip + web_view_size]
	cmp dword ptr [rip + web_browser_data_3554200], eax
	jne .L2512f
	movzx eax, word ptr [rip + web_browser_data_445e12e]
	cmp dword ptr [rip + web_browser_data_3554204], eax
	je .L25186
.L2512f:
	lea rbx, [rip + web_render_lock]
	mov rdi, rbx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	vmovd xmm0, dword ptr [rip + web_view_size]
	mov rdi, rbx
	vpmovzxwd xmm0, xmm0
	vmovq qword ptr [rip + web_browser_data_3554200], xmm0
	mov dword ptr [rip + web_render_frame_counter], 0
	mov dword ptr [rip + web_render_update_count], 0
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov edi, dword ptr [rip + web_render_socket]
	test edi, edi
	js .L25186
	mov esi, 2
	call qword ptr [rip + shutdown_ptr]
.L25186:
	xor r12d, r12d
	mov eax, dword ptr [rip + web_menu_request_number]
	cmp eax, dword ptr [rip + web_render_last_request]
	je .L25323
	mov rdi, qword ptr [rbp - 72]
	lea rbx, [rip + web_menu_box]
	mov edx, 3136
	mov rsi, rbx
	call read_menu_memory
	test eax, eax
	jne .L24e01
	mov edx, dword ptr [rip + web_menu_request_number]
	mov r15d, dword ptr [rip + web_render_last_request]
	mov eax, edx
	sub eax, r15d
	cmp eax, 129
	jb .L251e8
	lea r15d, [rdx - 128]
	mov byte ptr [rip + web_browser_byte_445ed5f], 0
	mov dword ptr [rip + web_render_last_request], r15d
	jmp .L25253
.L251e8:
	mov r12d, 1
	mov byte ptr [rip + web_browser_byte_445ed5f], 0
	cmp edx, r15d
	jne .L25253
	jmp .L25323
.L251ff:
	cmp dword ptr [rip + is_web_render_connected], 0
	mov r12d, 16
	je .L252e3
.L25212:
	mov edi, dword ptr [rip + web_render_socket]
	mov esi, 131
	lea rdx, [rbp - 1744]
	mov ecx, r12d
	call send_web_render_message
	mov r15d, dword ptr [rip + web_render_last_request]
	mov edx, dword ptr [rip + web_menu_request_number]
.L25239:
	lea rbx, [rip + web_menu_box]
.L25240:
	inc r15d
	mov dword ptr [rip + web_render_last_request], r15d
	cmp r15d, edx
	je .L2531d
.L25253:
	mov eax, r15d
	and eax, 127
	shl eax, 4
	movzx r13d, byte ptr [rax + rbx + 64]
	lea ecx, [r13 - 8]
	cmp cl, -7
	jb .L25240
	lea rbx, [rax + rbx + 64]
	vmovdqu xmm0, xmmword ptr [rbx]
	vmovdqa xmmword ptr [rbp - 1744], xmm0
	cmp r13d, 6
	je .L25299
	mov r12d, 16
	cmp r13d, 7
	jne .L252cc
	cmp word ptr [rbx + 2], 1
	jne .L251ff
.L25299:
	lea rdi, [rip + web_input_string]
	mov qword ptr [rbp - 64], rdx
	call qword ptr [rip + strlen_ptr]
	mov r12, rax
	lea rdi, [rbp - 1728]
	lea rsi, [rip + web_input_string]
	mov edx, r12d
	call qword ptr [rip + memcpy_ptr]
	mov rdx, qword ptr [rbp - 64]
	add r12d, 16
.L252cc:
	cmp dword ptr [rip + is_web_render_connected], 0
	jne .L25212
	cmp r13d, 7
	jne .L25239
.L252e3:
	vmovdqu xmm0, xmmword ptr [rbx]
	mov rbx, rdx
	mov edx, 1024
	lea rdi, [rip + web_render_input_text]
	lea rsi, [rip + web_input_string]
	vmovdqu xmmword ptr [rip + web_render_input_event], xmm0
	call qword ptr [rip + memcpy_ptr]
	mov rdx, rbx
	mov dword ptr [rip + is_web_render_input_pending], 1
	jmp .L25239
.L2531d:
	mov r12d, 1
.L25323:
	cmp dword ptr [rip + is_web_render_connected], 0
	je .L2539d
	cmp dword ptr [rip + is_web_render_input_pending], 0
	je .L2539d
	xor ebx, ebx
	cmp word ptr [rip + web_browser_data_3554ee2], 1
	jne .L25351
	lea rdi, [rip + web_render_input_text]
	call qword ptr [rip + strlen_ptr]
	mov rbx, rax
.L25351:
	vmovdqu xmm0, xmmword ptr [rip + web_render_input_event]
	lea rdi, [rbp - 1728]
	mov edx, ebx
	lea rsi, [rip + web_render_input_text]
	vmovdqa xmmword ptr [rbp - 1744], xmm0
	call qword ptr [rip + memcpy_ptr]
	mov dword ptr [rip + is_web_render_input_pending], 0
	add ebx, 16
	lea rdx, [rbp - 1744]
	mov esi, 131
	mov edi, dword ptr [rip + web_render_socket]
	mov ecx, ebx
	call send_web_render_message
.L2539d:
	lea rdi, [rip + web_render_lock]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	cmp dword ptr [rip + has_web_render_update], 0
	je .L254f8
	mov dword ptr [rip + has_web_render_update], 0
	lea rdi, [rip + web_browser_data_35548b4]
	lea rsi, [rip + web_browser_data_355423c]
	mov edx, 1024
	vmovups xmm0, xmmword ptr [rip + web_render_server_info]
	vandps xmm0, xmm0, xmmword ptr [rip + web_browser_block_ab7480]
	vmovups xmmword ptr [rip + web_render_info_masked], xmm0
	call qword ptr [rip + memcpy_ptr]
	vmovups ymm0, ymmword ptr [rip + web_browser_block_355463c]
	mov r12d, 1
	vmovups ymmword ptr [rip + web_browser_block_3554cb4], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_355465c]
	vmovups ymmword ptr [rip + web_browser_block_3554cd4], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_355467c]
	vmovups ymmword ptr [rip + web_browser_block_3554cf4], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_355469c]
	vmovups ymmword ptr [rip + web_browser_block_3554d14], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_35546bc]
	vmovups ymmword ptr [rip + web_browser_block_3554d34], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_35546dc]
	vmovups ymmword ptr [rip + web_browser_block_3554d54], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_35546fc]
	vmovups ymmword ptr [rip + web_browser_block_3554d74], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_355471c]
	vmovups ymmword ptr [rip + web_browser_block_3554d94], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_355473c]
	vmovups ymmword ptr [rip + web_browser_block_3554db4], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_355475c]
	vmovups ymmword ptr [rip + web_browser_block_3554dd4], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_355477c]
	vmovups ymmword ptr [rip + web_browser_block_3554df4], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_355479c]
	vmovups ymmword ptr [rip + web_browser_block_3554e14], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_35547bc]
	vmovups ymmword ptr [rip + web_browser_block_3554e34], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_35547dc]
	vmovups ymmword ptr [rip + web_browser_block_3554e54], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_35547fc]
	vmovups ymmword ptr [rip + web_browser_block_3554e74], ymm0
	vmovdqu ymm0, ymmword ptr [rip + web_browser_block_355481c]
	vmovdqu ymmword ptr [rip + web_browser_block_3554e94], ymm0
.L254f8:
	mov eax, dword ptr [rip + web_browser_data_3554200]
	mov r15d, dword ptr [rip + web_render_update_count]
	mov r13d, dword ptr [rip + web_render_frame_counter]
	mov dword ptr [rbp - 64], r12d
	xor r12d, r12d
	shl eax, 2
	mov dword ptr [rbp - 56], eax
	mov eax, r15d
	sub eax, r13d
	jle .L255bf
	mov ecx, dword ptr [rip + web_browser_int_445e138]
	cmp ecx, dword ptr [rip + web_render_request_count]
	je .L25560
	mov rcx, r14
	sub rcx, qword ptr [rip + web_browser_long_3554858]
	mov ebx, 0
	mov dword ptr [rbp - 52], 0
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 44], 0
	cmp rcx, 250
	jb .L255d6
.L25560:
	mov ecx, dword ptr [rip + web_render_frame_width]
	mov edx, dword ptr [rip + web_browser_int_3554228]
	mov edi, dword ptr [rip + web_browser_int_3554220]
	movsxd rsi, r13d
	mov dword ptr [rbp - 52], ecx
	mov ecx, dword ptr [rbp - 56]
	mov dword ptr [rbp - 44], edx
	movsxd rdx, eax
	mov dword ptr [rbp - 48], edi
	mov rdi, qword ptr [rip + data_3554210]
	imul rsi, rcx
	add rsi, qword ptr [rip + data_3554208]
	imul rdx, rcx
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov r12d, r13d
	mov ebx, r15d
	mov dword ptr [rip + web_render_update_count], 0
	mov dword ptr [rip + web_render_frame_counter], 0
	jmp .L255d6
.L255bf:
	xor ebx, ebx
	mov dword ptr [rbp - 52], 0
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 44], 0
.L255d6:
	lea rdi, [rip + web_render_lock]
	vzeroupper
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	cmp dword ptr [rip + is_web_render_connected], 0
	je .L255fc
	mov eax, dword ptr [rip + web_render_send_reset]
	mov ecx, 2
	jmp .L25607
.L255fc:
	mov eax, dword ptr [rip + web_render_ready_state]
	mov ecx, 3
.L25607:
	test eax, eax
	mov eax, 1
	mov r15d, dword ptr [rbp - 64]
	cmovne eax, ecx
	cmp dword ptr [rip + is_web_render_connected], 0
	je .L25637
	mov ecx, dword ptr [rip + web_browser_data_35548a0]
.L25624:
	cmp dword ptr [rip + is_web_render_connected], 0
	je .L2565a
	cmp eax, dword ptr [rip + web_render_published_state]
	je .L2566c
	jmp .L25674
.L25637:
	cmp dword ptr [rip + web_render_ready_state], 0
	je .L25898
	cmp dword ptr [rip + is_web_render_idle], 0
	mov ecx, 4294967293
	jne .L25624
	mov ecx, dword ptr [rip + web_render_status_code]
	jmp .L25624
.L2565a:
	mov dword ptr [rip + web_render_send_reset], 0
	cmp eax, dword ptr [rip + web_render_published_state]
	jne .L25674
.L2566c:
	cmp ecx, dword ptr [rip + web_browser_data_35548a0]
	je .L25686
.L25674:
	mov r15d, 1
	mov dword ptr [rip + web_render_published_state], eax
	mov dword ptr [rip + web_browser_data_35548a0], ecx
.L25686:
	sub ebx, r12d
	jle .L257e8
	inc dword ptr [rip + web_render_request_count]
	mov edi, 4120
	lea rsi, [rip + web_render_request_count]
	mov edx, 4
	add rdi, qword ptr [rip + web_render_game_box]
	call write_menu_memory
	test eax, eax
	jne .L24e01
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rip + web_menu_box]
	mov edx, 4
	call read_menu_memory
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .L24e06
	cmp dword ptr [rip + web_menu_box], 1128416855
	jne .L24e06
	mov r15d, dword ptr [rbp - 56]
	movsxd rcx, r12d
	mov rax, qword ptr [rip + web_render_game_box]
	mov rsi, qword ptr [rip + data_3554210]
	mov edx, r15d
	imul rdx, rcx
	lea rdi, [rdx + rax + 8192]
	mov edx, ebx
	imul edx, r15d
	call write_web_pixels_paged
	test eax, eax
	jne .L24e01
	vmovq xmm0, qword ptr [rip + web_browser_data_3554200]
	mov eax, dword ptr [rbp - 52]
	mov ecx, dword ptr [rbp - 48]
	sub ecx, eax
	vpshuflw xmm0, xmm0, 232
	vmovd dword ptr [rip + web_browser_int_3554884], xmm0
	mov dword ptr [rip + web_browser_int_3554888], r15d
	mov word ptr [rip + web_browser_short_355488c], ax
	mov word ptr [rip + web_browser_short_355488e], r12w
	mov word ptr [rip + web_browser_short_3554890], cx
	mov word ptr [rip + web_browser_short_3554892], bx
	cmp dword ptr [rip + web_render_send_reset], 0
	jne .L25789
	cmp dword ptr [rip + is_web_render_connected], 0
	je .L25789
	mov dword ptr [rip + web_render_send_reset], 1
	mov dword ptr [rip + web_render_published_state], 2
.L25789:
	inc dword ptr [rip + web_render_state_serial]
	mov qword ptr [rip + web_render_page_address], r14
	call publish_web_render_status
	test eax, eax
	jne .L24e01
	inc dword ptr [rip + web_render_request_count]
	mov edi, 4120
	lea rsi, [rip + web_render_request_count]
	mov edx, 4
	add rdi, qword ptr [rip + web_render_game_box]
	call write_menu_memory
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L24e06
	mov eax, dword ptr [rbp - 44]
	xor r15d, r15d
	mov qword ptr [rip + web_browser_long_3554858], r14
	mov dword ptr [rip + web_render_wanted_setting], eax
.L257e8:
	cmp dword ptr [rip + web_browser_int_445e134], 0
	je .L25834
	cmp dword ptr [rip + is_web_render_connected], 0
	je .L25834
	mov eax, dword ptr [rip + web_browser_int_3554ed8]
	cmp eax, dword ptr [rip + web_render_wanted_setting]
	je .L25834
	mov edi, dword ptr [rip + web_render_socket]
	lea rdx, [rip + web_render_wanted_setting]
	mov esi, 130
	mov ecx, 4
	call send_web_render_message
	test eax, eax
	jne .L25834
	mov eax, dword ptr [rip + web_render_wanted_setting]
	mov dword ptr [rip + web_browser_int_3554ed8], eax
.L25834:
	test r15d, r15d
	je .L25850
	inc dword ptr [rip + web_render_state_serial]
	mov qword ptr [rip + web_render_page_address], r14
	call publish_web_render_status
	jmp .L24e06
.L25850:
	mov rcx, r14
	sub rcx, qword ptr [rip + web_render_page_address]
	xor eax, eax
	cmp rcx, 200
	jb .L24e06
	inc dword ptr [rip + web_render_state_serial]
	mov qword ptr [rip + web_render_page_address], r14
	mov edi, 4112
	lea rsi, [rip + web_render_state_serial]
	mov edx, 4
	add rdi, qword ptr [rip + web_render_game_box]
	call write_menu_memory
	jmp .L24e06
.L25898:
	xor ecx, ecx
	jmp .L25624
	int3
	.size service_web_browser, . - service_web_browser
.endif

// Cancels and joins the web fetch thread.
.ifndef FROM_C_stop_web_fetch_thread
	.section .text.stop_web_fetch_thread,"ax",@progbits
	.globl stop_web_fetch_thread
	.type stop_web_fetch_thread,@function
stop_web_fetch_thread:
	cmp dword ptr [rip + is_web_fetch_started], 0
	je .L25932
	push rbp
	mov rbp, rsp
	mov dword ptr [rip + is_web_fetch_cancelled], 1
	mov edi, dword ptr [rip + web_fetch_connection_id]
	mov rax, qword ptr [rip + data_401a648]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L25918
	call rax
.L25918:
	mov rdi, qword ptr [rip + th]
	xor esi, esi
	call qword ptr [rip + pthread_join_ptr]
	mov dword ptr [rip + is_web_fetch_started], 0
	pop rbp
.L25932:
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
	.size stop_web_fetch_thread, . - stop_web_fetch_thread
.endif

// Starts the thread that loads a web page.
.ifndef FROM_C_start_web_fetch_thread
	.section .text.start_web_fetch_thread,"ax",@progbits
	.globl start_web_fetch_thread
	.type start_web_fetch_thread,@function
start_web_fetch_thread:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	lea rbx, [rbp - 24]
	mov rdi, rbx
	call qword ptr [rip + pthread_attr_init_ptr]
	mov esi, 1048576
	mov rdi, rbx
	call qword ptr [rip + pthread_attr_setstacksize_ptr]
	lea rdi, [rip + th]
	lea rdx, [rip + web_fetch_thread]
	mov rsi, rbx
	xor ecx, ecx
	mov dword ptr [rip + is_web_fetch_done], 0
	mov dword ptr [rip + is_web_fetch_started], 1
	mov dword ptr [rip + is_web_fetch_cancelled], 0
	call qword ptr [rip + pthread_create_ptr]
	mov rdi, rbx
	mov r14d, eax
	call qword ptr [rip + pthread_attr_destroy_ptr]
	test r14d, r14d
	je .L434c8
	mov dword ptr [rip + is_web_fetch_started], 0
.L434c8:
	mov eax, r14d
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
	.size start_web_fetch_thread, . - start_web_fetch_thread
.endif

// Unsure: writes result values of a web request back to the menu.
.ifndef FROM_C_publish_web_result
	.section .text.publish_web_result,"ax",@progbits
	.globl publish_web_result
	.type publish_web_result,@function
publish_web_result:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov rbx, rdi
	lea rax, [rdi + 28]
	mov dword ptr [rbp - 28], esi
	mov dword ptr [rbp - 24], edx
	mov dword ptr [rbp - 20], ecx
	je .L435bc
	lea rsi, [rbp - 20]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L435d3
.L435bc:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 20]
	mov rsi, rax
	mov ecx, 4
	call write_game_memory
.L435d3:
	mov r14d, 4294967295
	test eax, eax
	jne .L43666
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	lea rax, [rbx + 32]
	je .L4360a
	lea rsi, [rbp - 24]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	test eax, eax
	jne .L43666
	jmp .L43625
.L4360a:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 24]
	mov rsi, rax
	mov ecx, 4
	call write_game_memory
	test eax, eax
	jne .L43666
.L43625:
	add rbx, 12
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L4364a
	lea rsi, [rbp - 28]
	mov rdi, rbx
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L43661
.L4364a:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 28]
	mov rsi, rbx
	mov ecx, 4
	call write_game_memory
.L43661:
	neg eax
	sbb r14d, r14d
.L43666:
	mov eax, r14d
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
	.size publish_web_result, . - publish_web_result
.endif

// Loads the requested page or runs probe addresses and logs the results.
.ifndef FROM_C_web_fetch_thread
	.section .text.web_fetch_thread,"ax",@progbits
	.globl web_fetch_thread
	.type web_fetch_thread,@function
web_fetch_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov dword ptr [rip + web_fetch_system_error], 0
	cmp dword ptr [rip + data_401a174], 0
	je .L4373c
	cmp byte ptr [rip + web_request_url], 0
	je .L4375a
	mov r12, qword ptr [rip + strcspn_ptr]
	lea r15, [rip + web_request_url]
	lea rbx, [rip + text_a9ccba]
	lea r14, [rip + aWebProbeSSDSys]
	jmp .L43718
.L436d0:
	mov esi, dword ptr [rip + web_request_type]
	mov edx, dword ptr [rip + web_request_limits]
	mov rdi, r15
	call load_web_page
	mov r8d, dword ptr [rip + web_fetch_system_error]
	test eax, eax
	lea rdx, [rip + aError_1]
	lea rcx, [rip + aOk]
	mov rdi, r14
	mov rsi, r15
	cmove rdx, rcx
	mov ecx, eax
	xor eax, eax
	call log_printf
.L4370e:
	cmp byte ptr [r13], 0
	mov r15, r13
	je .L4375a
.L43718:
	mov rdi, r15
	mov rsi, rbx
	call r12
	cmp byte ptr [r15 + rax], 0
	lea r13, [r15 + rax]
	je .L436d0
	mov byte ptr [r13], 0
	inc r13
	cmp byte ptr [r15], 0
	jne .L436d0
	jmp .L4370e
.L4373c:
	mov esi, dword ptr [rip + web_request_type]
	mov edx, dword ptr [rip + web_request_limits]
	lea rdi, [rip + web_request_url]
	call load_web_page
	mov dword ptr [rip + web_fetch_result], eax
.L4375a:
	mov dword ptr [rip + is_web_fetch_done], 1
	xor eax, eax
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
	.size web_fetch_thread, . - web_fetch_thread
.endif

// Turns an address or search into a fetched, laid out page for the menu.
.ifndef FROM_C_load_web_page
	.section .text.load_web_page,"ax",@progbits
	.globl load_web_page
	.type load_web_page,@function
load_web_page:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1352
	cmp qword ptr [rip + web_text_buffer], 0
	mov r14d, edx
	mov r15d, esi
	mov r13, rdi
	je .L437fa
.L437a7:
	call init_web_libraries
	test eax, eax
	je .L43870
	lea rbx, [r13 - 1]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L437c0:
	cmp byte ptr [rbx + 1], 32
	lea rbx, [rbx + 1]
	je .L437c0
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	test rax, rax
	je .L437f0
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L437e0:
	cmp byte ptr [rbx + rax - 1], 32
	jne .L43890
	dec rax
	jne .L437e0
.L437f0:
	mov eax, 4294967295
	jmp .L43e8a
.L437fa:
	mov edi, 2097153
	call qword ptr [rip + malloc_ptr]
	mov rcx, rax
	mov qword ptr [rip + web_text_buffer], rax
	mov eax, 4294967286
	test rcx, rcx
	je .L43e8a
	mov edi, 6291457
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rip + web_layout_buffer], rax
	test rax, rax
	je .L43886
	mov edi, 3145728
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rip + web_work_buffer], rax
	test rax, rax
	je .L43886
	mov edi, 4194304
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rip + web_page_buffer], rax
	test rax, rax
	mov eax, 4294967286
	jne .L437a7
	jmp .L43e8a
.L43870:
	mov eax, dword ptr [rip + http_version_setting]
	mov dword ptr [rip + web_fetch_system_error], eax
	mov eax, 4294967293
	jmp .L43e8a
.L43886:
	mov eax, 4294967286
	jmp .L43e8a
.L43890:
	lea r12, [rbp - 1328]
	mov dword ptr [rbp - 100], r14d
	lea rdx, [rip + aS_1]
	mov esi, 1024
	mov r14, rax
	mov ecx, eax
	mov r8, rbx
	xor eax, eax
	mov rdi, r12
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rip + text_a987b6]
	mov rdi, r12
	call qword ptr [rip + strstr_ptr]
	mov dword ptr [rbp - 64], r15d
	test rax, rax
	je .L43946
	lea rsi, [rip + aHttp_0]
	lea rdi, [rbp - 1328]
	mov edx, 5
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .L43918
	lea rsi, [rip + aHttps_0]
	lea rdi, [rbp - 1328]
	mov edx, 6
	call qword ptr [rip + strncasecmp_ptr]
	mov ecx, eax
	mov eax, 4294967288
	test ecx, ecx
	jne .L43e8a
.L43918:
	lea rdi, [rip + web_full_url]
	lea rdx, [rip + aS]
	lea rcx, [rbp - 1328]
	mov esi, 1024
	xor eax, eax
	mov qword ptr [rbp - 48], r13
	xor r12d, r12d
	call qword ptr [rip + snprintf_ptr]
	jmp .L43a8f
.L43946:
	lea rdi, [rbp - 1328]
	mov esi, 32
	call qword ptr [rip + strchr_ptr]
	mov qword ptr [rbp - 48], r13
	test rax, rax
	je .L43a4f
.L43965:
	vmovdqu ymm0, ymmword ptr [rip + web_browser_block_a7f88c]
	movzx ebx, byte ptr [rbp - 1328]
	movabs rax, 17294489771863412
	mov r14d, 36
	vmovdqu ymmword ptr [rip + web_full_url], ymm0
	mov qword ptr [rip + web_browser_data_401a6bd], rax
	test bl, bl
	je .L43a3a
	lea r13, [rbp - 1327]
	lea r15, [rip + web_full_url]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L439b0:
	movzx r12d, bl
	mov edi, r12d
	vzeroupper
	call qword ptr [rip + isalnum_ptr]
	test eax, eax
	jne .L439de
	mov edx, 5
	lea rdi, [rip + web_browser_text_a8e25e]
	mov esi, r12d
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	je .L439ff
.L439de:
	mov byte ptr [r14 + r15], bl
.L439e2:
	inc r14
.L439e5:
	movzx ebx, byte ptr [r13]
	test bl, bl
	je .L43a3a
	lea rax, [r14 + 4]
	inc r13
	cmp rax, 1024
	jb .L439b0
	jmp .L43a3a
.L439ff:
	cmp bl, 32
	jne .L43a0b
	mov byte ptr [r14 + r15], 43
	jmp .L439e2
.L43a0b:
	mov eax, r12d
	lea rcx, [rip + a0123456789abcd_1]
	and r12d, 15
	mov byte ptr [r14 + r15], 37
	shr eax, 4
	movzx eax, byte ptr [rax + rcx]
	movzx ecx, byte ptr [r12 + rcx]
	mov byte ptr [r14 + r15 + 1], al
	mov byte ptr [r14 + r15 + 2], cl
	add r14, 3
	jmp .L439e5
.L43a3a:
	mov r15d, dword ptr [rbp - 64]
	lea rax, [rip + web_full_url]
	xor r12d, r12d
	mov byte ptr [r14 + rax], 0
	jmp .L43a8f
.L43a4f:
	lea rdi, [rbp - 1328]
	mov esi, 46
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L43d12
.L43a6a:
	lea rdi, [rip + web_full_url]
	lea rdx, [rip + aHttpsS]
	lea rcx, [rbp - 1328]
	mov esi, 1024
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov r12b, 1
.L43a8f:
	mov eax, 257
	lea rsi, [rbp - 1328]
	mov edi, 4
	bextr eax, r15d, eax
	mov dword ptr [rip + is_web_certificate_unchecked], eax
	mov dword ptr [rip + http_certificate_error], 0
	mov dword ptr [rip + web_browser_int_401af28], 0
	mov qword ptr [rip + web_certificate_state], 0
	vzeroupper
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul r13, qword ptr [rbp - 1328], 1000
	lea rbx, [rip + web_full_url]
	lea rax, [rip + web_fetch_system_error]
	lea r10, [rbp - 112]
	lea r11, [rip + web_final_url]
	lea r9, [rip + web_content_type]
	lea r8, [rbp - 68]
	mulx rcx, rcx, qword ptr [rbp - 1320]
	mov dword ptr [rip + http_last_status], 0
	mov rdi, rbx
	mov edx, 2097152
	mov rsi, qword ptr [rip + web_text_buffer]
	shr rcx, 18
	lea r14, [rcx + r13 + 25000]
	mov qword ptr [rbp - 152], rcx
	lea rcx, [rbp - 52]
	push 0
	push r14
	push rax
	push r10
	push r11
	push 128
	call http_fetch_url
	add rsp, 48
	test r12b, r12b
	je .L43c02
	cmp eax, -3
	jne .L43c02
	cmp dword ptr [rip + is_web_library_ready], 0
	je .L43c02
	mov r15, qword ptr [rbp - 48]
	lea r12, [rip + text_a775e1]
	mov rsi, r12
	mov rdi, r15
	call qword ptr [rip + strspn_ptr]
	lea rcx, [rax + r15]
	lea rdx, [rip + aHttpS]
	mov esi, 1024
	mov rdi, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	mov rsi, r12
	call qword ptr [rip + strcspn_ptr]
	mov rsi, qword ptr [rip + web_text_buffer]
	mov byte ptr [rax + rbx], 0
	lea r9, [rip + web_content_type]
	lea rcx, [rbp - 52]
	lea r8, [rbp - 68]
	mov rdi, rbx
	mov edx, 2097152
	push 0
	push r14
	lea rax, [rip + web_fetch_system_error]
	push rax
	lea rax, [rbp - 112]
	push rax
	lea rax, [rip + web_final_url]
	push rax
	push 128
	call http_fetch_url
	add rsp, 48
.L43c02:
	mov ecx, dword ptr [rbp - 52]
	add qword ptr [rbp - 152], r13
	mov r15d, dword ptr [rbp - 68]
	mov qword ptr [rbp - 96], rcx
	test eax, eax
	jne .L43d4c
	mov r12, qword ptr [rip + web_text_buffer]
	xor eax, eax
	mov byte ptr [r12 + rcx], 0
	cmp r15d, 202
	jne .L43d4c
	lea rbx, [rip + web_final_url]
	lea rsi, [rip + aDuckduckgoComH]
	mov rdi, rbx
	call qword ptr [rip + strstr_ptr]
	mov r15d, 202
	test rax, rax
	je .L43d4a
	lea rsi, [rip + aAnomaly]
	mov rdi, r12
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	mov eax, 0
	je .L43d4c
	lea rdi, [rip + aWebDuckduckgoA]
	xor eax, eax
	call log_printf
	mov rdi, rbx
	mov esi, 61
	call qword ptr [rip + strchr_ptr]
	lea r12, [rip + web_full_url]
	lea rdx, [rax + 1]
	test rax, rax
	lea rcx, [rip + byte_a816a4]
	mov esi, 1024
	cmovne rcx, rdx
	lea rdx, [rip + aHttpsWwwBingCo]
	mov rdi, r12
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rsi, qword ptr [rip + web_text_buffer]
	lea r9, [rip + web_content_type]
	lea rcx, [rbp - 52]
	lea r8, [rbp - 68]
	mov rdi, r12
	mov edx, 2097152
	push 0
	push r14
	lea rax, [rip + web_fetch_system_error]
	push rax
	lea rax, [rbp - 112]
	push rax
	push rbx
	push 128
	call http_fetch_url
	add rsp, 48
	mov r15d, dword ptr [rbp - 68]
	mov ecx, dword ptr [rbp - 52]
	mov qword ptr [rbp - 96], rcx
	jmp .L43d4c
.L43d12:
	lea rsi, [rip + aLocalhost]
	lea rdi, [rbp - 1328]
	mov edx, 9
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .L43a6a
	mov eax, 4294967295
	cmp r14, 256
	jbe .L43965
	jmp .L43e8a
.L43d4a:
	xor eax, eax
.L43d4c:
	mov ecx, dword ptr [rbp - 112]
	mov r12d, eax
	mov dword ptr [rbp - 80], eax
	lea rax, [rip + aHttp_1]
	lea rbx, [rip + aError_1]
	lea r13, [rip + aCut]
	lea rsi, [rbp - 1328]
	mov edi, 4
	mov dword ptr [rbp - 88], r15d
	neg r12d
	cmovae rbx, rax
	cmovae r12d, r15d
	lea rax, [rip + byte_a816a4]
	test ecx, ecx
	mov dword ptr [rbp - 120], ecx
	cmove r13, rax
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul eax, dword ptr [rbp - 1328], 1000
	lea rdi, [rip + web_final_url]
	lea rsi, [rip + aHttps_0]
	mulx r15, r15, qword ptr [rbp - 1320]
	mov r14d, dword ptr [rip + web_redirect_value]
	mov edx, 6
	sub eax, dword ptr [rbp - 152]
	shr r15, 18
	add r15d, eax
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .L43df9
	lea r10, [rip + text_aa52dc]
	lea r11, [rip + web_content_type]
	jmp .L43e4b
.L43df9:
	cmp dword ptr [rip + web_certificate_state], 0
	lea r11, [rip + web_content_type]
	je .L43e12
	lea r10, [rip + aVerifiedByOurR]
	jmp .L43e4b
.L43e12:
	cmp dword ptr [rip + http_certificate_error], 0
	je .L43e32
	cmp dword ptr [rip + is_web_certificate_unchecked], 0
	lea rax, [rip + aNotVerified]
	lea r10, [rip + aNotVerifiedOpe]
	jmp .L43e47
.L43e32:
	cmp dword ptr [rip + web_browser_int_401af28], 0
	lea rax, [rip + aCheckedByTheSy]
	lea r10, [rip + aVerified]
.L43e47:
	cmove r10, rax
.L43e4b:
	sub rsp, 8
	mov rcx, rbx
	mov rbx, qword ptr [rbp - 96]
	mov rsi, qword ptr [rbp - 48]
	xor eax, eax
	lea rdi, [rip + aWebSSSDUBytesS]
	lea rdx, [rip + web_final_url]
	mov r8d, r12d
	mov r9d, ebx
	push r10
	push r14
	push r15
	push r11
	push r13
	call log_printf
	add rsp, 48
	mov eax, dword ptr [rbp - 80]
	test eax, eax
	je .L43e9c
.L43e8a:
	add rsp, 1352
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L43e9c:
	mov r15, qword ptr [rip + web_text_buffer]
	cmp ebx, 3
	jb .L43f0b
	cmp byte ptr [r15], 31
	mov r13d, dword ptr [rbp - 120]
	jne .L43f0f
	cmp byte ptr [r15 + 1], -117
	jne .L43f0f
	lea rdx, [rbp - 1328]
	mov rdi, r15
	mov esi, ebx
	mov dword ptr [rbp - 1328], 0
	call gunzip_http_body
	mov r15, qword ptr [rip + web_text_buffer]
	test rax, rax
	je .L43f0f
	mov r14d, dword ptr [rbp - 1328]
	mov rdi, r15
	mov rsi, rax
	mov rbx, rax
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	mov rdi, rbx
	mov dword ptr [rbp - 52], r14d
	mov rbx, r14
	call qword ptr [rip + free_ptr]
	jmp .L43f0f
.L43f0b:
	mov r13d, dword ptr [rbp - 120]
.L43f0f:
	mov r14, qword ptr [rip + strncasecmp_ptr]
	mov r12d, ebx
	lea rdi, [rip + web_final_url]
	lea rsi, [rip + aHttps_0]
	mov edx, 6
	mov byte ptr [r15 + r12], 0
	call r14
	xor ecx, ecx
	test eax, eax
	lea rbx, [rip + web_content_type]
	lea rsi, [rip + aImage]
	mov edx, 6
	sete cl
	xor eax, eax
	test r13d, r13d
	mov rdi, rbx
	setne al
	mov qword ptr [rbp - 120], rcx
	lea eax, [rax + 2*rcx]
	mov dword ptr [rbp - 96], eax
	call r14
	lea rsi, [rip + aTextPlain]
	mov edx, 10
	mov rdi, rbx
	mov r13d, eax
	call r14
	mov dword ptr [rbp - 80], r13d
	test eax, eax
	je .L43ff6
	lea rdi, [rip + web_content_type]
	lea rsi, [rip + aJson]
	.byte 0x67,0xe8,0x09,0xfb,0x02,0x00
	mov r14d, dword ptr [rbp - 100]
	test rax, rax
	setne cl
	mov dword ptr [rbp - 48], ecx
	test r13d, r13d
	je .L43fff
	test rax, rax
	jne .L43fff
	cmp byte ptr [rip + web_content_type], 0
	je .L43fff
	lea rdi, [rip + web_content_type]
	lea rsi, [rip + aHtml]
	.byte 0x67,0xe8,0xd5,0xfa,0x02,0x00
	test rax, rax
	jne .L43fed
	lea rdi, [rip + web_content_type]
	lea rsi, [rip + aXml_0]
	.byte 0x67,0xe8,0xbc,0xfa,0x02,0x00
	test rax, rax
	je .L44c02
.L43fed:
	mov dword ptr [rbp - 48], 0
	jmp .L44008
.L43ff6:
	mov r14d, dword ptr [rbp - 100]
	mov al, 1
	mov dword ptr [rbp - 48], eax
.L43fff:
	test r13d, r13d
	je .L4423f
.L44008:
	mov rdi, r15
	mov rsi, r12
	call detect_page_charset
	mov rdi, qword ptr [rip + web_layout_buffer]
	mov r13d, eax
	mov rsi, rdi
	test r12, r12
	je .L440e6
	mov eax, r13d
	xor ecx, ecx
	lea rdx, [rip + data_a36000]
	mov rsi, rdi
	jmp .L4404c
.L4403a:
	mov byte ptr [rsi], 32
.L4403d:
	inc rsi
.L44040:
	inc rcx
	cmp r12, rcx
	je .L440e6
.L4404c:
	movzx r8d, byte ptr [r15 + rcx]
	test r8, r8
	je .L4403a
	test r13d, r13d
	setne r9b
	test r8b, r8b
	sets r10b
	test r9b, r10b
	je .L44082
	and r8d, 127
	mov r9, qword ptr [rdx + 8*rax]
	movzx r8d, word ptr [r9 + 2*r8]
	cmp r8w, 127
	ja .L44087
	mov byte ptr [rsi], r8b
	jmp .L4403d
.L44082:
	mov byte ptr [rsi], r8b
	jmp .L4403d
.L44087:
	cmp r8w, 2047
	ja .L440af
	mov r9d, r8d
	and r8b, 63
	shr r9d, 6
	or r8b, -128
	or r9b, -64
	mov byte ptr [rsi], r9b
	mov byte ptr [rsi + 1], r8b
	add rsi, 2
	jmp .L44040
.L440af:
	movzx r9d, r8w
	and r8b, 63
	mov r10d, r9d
	shr r9d, 6
	or r8b, -128
	shr r10d, 12
	and r9b, 63
	or r10b, -32
	or r9b, -128
	mov byte ptr [rsi], r10b
	mov byte ptr [rsi + 1], r9b
	mov byte ptr [rsi + 2], r8b
	add rsi, 3
	jmp .L44040
.L440e6:
	mov r12, qword ptr [rbp - 120]
	mov byte ptr [rsi], 0
	sub rsi, rdi
	add r12d, r12d
	cmp byte ptr [rbp - 48], 0
	je .L44107
	call layout_plain_text
	mov r15d, dword ptr [rbp - 64]
	jmp .L441b7
.L44107:
	mov r15d, dword ptr [rbp - 64]
	mov eax, 258
	bextr ebx, r15d, eax
	mov edx, ebx
	call layout_html_page
	test ebx, ebx
	jne .L4416f
	cmp dword ptr [rip + web_page_item_count], 0
	je .L4416f
	mov esi, dword ptr [rip + web_page_text_length]
	mov edx, dword ptr [rip + web_page_link_count]
	lea rdi, [rip + aWebUBytesOfTex]
	xor eax, eax
	call log_printf
	mov rbx, qword ptr [rip + web_layout_buffer]
	mov rdi, qword ptr [rip + web_text_buffer]
	mov esi, dword ptr [rbp - 52]
	mov edx, r13d
	mov rcx, rbx
	call convert_codepage_to_utf8
	mov rdi, rbx
	mov rsi, rax
	mov edx, 1
	call layout_html_page
.L4416f:
	cmp dword ptr [rip + data_40754ac], 0
	mov eax, dword ptr [rip + web_page_text_length]
	setne cl
	cmp eax, 256
	setb dl
	and dl, cl
	cmp dl, 1
	jne .L441bd
	mov rbx, qword ptr [rip + web_layout_buffer]
	mov rdi, qword ptr [rip + web_text_buffer]
	mov esi, dword ptr [rbp - 52]
	mov edx, r13d
	mov rcx, rbx
	call convert_codepage_to_utf8
	mov rdi, rbx
	mov rsi, rax
	xor edx, edx
	call layout_html_page
.L441b7:
	mov eax, dword ptr [rip + web_page_text_length]
.L441bd:
	or r12d, 1
	cmp dword ptr [rip + web_page_item_count], 0
	movzx ecx, byte ptr [rip + web_page_title]
	cmove r12d, dword ptr [rbp - 96]
	test eax, eax
	jne .L442fe
	test cl, cl
	lea rcx, [rip + web_page_title]
	lea rax, [rip + web_final_url]
	cmove rcx, rax
	movzx edx, byte ptr [rcx]
	test dl, dl
	je .L442b0
	inc rcx
	xor eax, eax
.L44200:
	cmp dl, 123
	jne .L4421d
	mov word ptr [rbp + rax - 1328], 31611
	mov byte ptr [rbp + rax - 1326], 125
	add rax, 3
	jmp .L44227
.L4421d:
	mov byte ptr [rbp + rax - 1328], dl
	inc rax
.L44227:
	movzx edx, byte ptr [rcx]
	test dl, dl
	je .L442b2
	inc rcx
	cmp rax, 252
	jb .L44200
	jmp .L442b2
.L4423f:
	mov eax, dword ptr [rbp - 96]
	mov qword ptr [rip + web_page_link_count], 0
	mov dword ptr [rip + web_page_line_count], 1
	mov byte ptr [rip + web_page_title], 0
	mov dword ptr [rip + web_page_item_count], 0
	mov dword ptr [rip + web_page_output], 809136251
	mov dword ptr [rip + web_browser_data_401af3b], 687408
	mov dword ptr [rip + web_page_text_length], 6
	mov dword ptr [rip + web_browser_int_4074ee4], 0
	mov dword ptr [rip + web_browser_int_4074f44], 4294967295
	mov byte ptr [rip + web_browser_byte_404af3c], 0
	mov dword ptr [rip + is_web_page_truncated], 1
	mov r12d, eax
	jmp .L44302
.L442b0:
	xor eax, eax
.L442b2:
	mov byte ptr [rbp + rax - 1328], 0
	lea rdi, [rip + web_page_output]
	lea rdx, [rip + aSThisPageShows]
	lea rcx, [rbp - 1328]
	mov esi, 196608
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov dword ptr [rip + web_page_text_length], eax
	lea rdi, [rip + aWebSHasNoTextW]
	lea rsi, [rip + web_final_url]
	xor eax, eax
	call log_printf
	movzx ecx, byte ptr [rip + web_page_title]
.L442fe:
	test cl, cl
	jne .L44358
.L44302:
	lea rbx, [rip + web_final_url]
	lea rsi, [rip + text_a987b6]
	mov rdi, rbx
	call qword ptr [rip + strstr_ptr]
	lea r15, [rax + 3]
	test rax, rax
	lea rsi, [rip + text_a9ab94]
	cmove r15, rbx
	mov rdi, r15
	call qword ptr [rip + strcspn_ptr]
	mov r8, r15
	mov r15d, dword ptr [rbp - 64]
	mov ecx, eax
	lea rdi, [rip + web_page_title]
	lea rdx, [rip + aS_1]
	mov esi, 256
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
.L44358:
	mov ebx, dword ptr [rbp - 68]
	cmp r14d, 4194304
	mov eax, 4194304
	vpcmpeqd ymm0, ymm0, ymm0
	mov esi, r12d
	cmovb eax, r14d
	vmovdqu ymmword ptr [rip + web_browser_block_40754f0], ymm0
	vmovdqu ymmword ptr [rip + web_browser_block_40754d0], ymm0
	vmovdqu ymmword ptr [rip + web_page_palette], ymm0
	vpxor xmm0, xmm0, xmm0
	xor ecx, ecx
	xor r13d, r13d
	mov edx, eax
	vmovdqu ymmword ptr [rip + web_page_palette_tail], ymm0
	vmovdqu ymmword ptr [rip + web_browser_block_4075530], ymm0
	vmovdqu ymmword ptr [rip + web_browser_block_4075550], ymm0
	vmovdqu ymmword ptr [rip + web_browser_block_4075570], ymm0
	vmovdqu ymmword ptr [rip + web_browser_block_4075590], ymm0
	vmovdqu ymmword ptr [rip + web_browser_block_40755b0], ymm0
	mov r14d, eax
	mov edi, ebx
	vzeroupper
	call pack_page_document
	mov dword ptr [rbp - 124], r14d
	test eax, eax
	je .L44475
	cmp dword ptr [rbp - 80], 0
	sete al
	cmp dword ptr [rip + data_40754ac], 0
	setne cl
	or al, byte ptr [rbp - 48]
	or al, cl
	test al, 1
	jne .L44475
	mov esi, dword ptr [rip + web_page_text_length]
	mov edx, dword ptr [rip + web_page_link_count]
	mov ecx, r14d
	lea rdi, [rip + aWebUBytesOfTex_0]
	xor eax, eax
	shr ecx, 10
	call log_printf
	mov r14, r12
	mov r12, qword ptr [rip + web_text_buffer]
	mov r13d, dword ptr [rbp - 52]
	mov rdi, r12
	mov rsi, r13
	call detect_page_charset
	mov r15, qword ptr [rip + web_layout_buffer]
	mov rdi, r12
	mov r12, r14
	mov r14d, dword ptr [rbp - 124]
	mov rsi, r13
	mov edx, eax
	xor r13d, r13d
	mov rcx, r15
	call convert_codepage_to_utf8
	mov rdi, r15
	mov r15d, dword ptr [rbp - 64]
	mov rsi, rax
	mov edx, 1
	call layout_html_page
	mov edi, ebx
	mov esi, r12d
	mov edx, r14d
	xor ecx, ecx
	call pack_page_document
.L44475:
	mov rax, qword ptr [rip + web_page_buffer]
	imul ecx, dword ptr [rip + web_page_line_count], 300
	mov ebx, r14d
	lea rsi, [rbp - 1328]
	mov edi, 4
	mov eax, dword ptr [rax + 8]
	lea eax, [rax + rcx + 128]
	sub ebx, eax
	cmovb ebx, r13d
	call qword ptr [rip + clock_gettime_ptr]
	cmp dword ptr [rip + web_page_line_count], 0
	jle .L44ab3
	mov rdx, qword ptr [rbp - 1320]
	movabs rax, 4835703278458516699
	mov qword ptr [rbp - 120], r12
	mov r13, qword ptr [rbp - 1328]
	and r15d, 8
	lea r12, [rip + web_page_palette_tail]
	shr r15d, 3
	mulx rax, rax, rax
	mov dword ptr [rbp - 160], ebx
	lea rdx, [rip + web_page_palette]
	mov qword ptr [rbp - 176], 0
	mov qword ptr [rbp - 88], r13
	shr rax, 18
	cmp ebx, 4096
	mov ebx, dword ptr [rbp - 80]
	mov qword ptr [rbp - 96], rax
	setb al
	xor r14d, r14d
	xor esi, esi
	or al, r15b
	mov r15d, 1
	mov byte ptr [rbp - 64], al
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L44530:
	mov dword ptr [r14 + rdx], 0
	test al, al
	jne .L448c0
	cmp dword ptr [rip + is_web_fetch_cancelled], 0
	jne .L448c0
	mov qword ptr [rbp - 48], rsi
	mov edi, 4
	lea rsi, [rbp - 1328]
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	mov rax, qword ptr [rbp - 1328]
	mulx rcx, rcx, qword ptr [rbp - 1320]
	sub rax, r13
	imul rax, rax, 1000
	shr rcx, 18
	sub rcx, qword ptr [rbp - 96]
	add rax, rcx
	cmp rax, 15000
	jbe .L445ae
.L4459a:
	movzx eax, byte ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 48]
	lea rdx, [rip + web_page_palette]
	jmp .L448c0
.L445ae:
	mov edx, dword ptr [rbp - 52]
	mov r13, qword ptr [rip + web_text_buffer]
	mov dword ptr [rbp - 132], 0
	mov dword ptr [rbp - 128], 0
	mov dword ptr [rbp - 164], 0
	mov dword ptr [rbp - 136], edx
	test ebx, ebx
	je .L446b8
	lea rcx, [rip + web_page_output]
	mov r13, qword ptr [rip + web_work_buffer]
	mov edi, 4
	lea rsi, [rbp - 1328]
	mov eax, dword ptr [r14 + rcx + 368460]
	lea rbx, [rax + rcx + 196612]
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 1328], 1000
	mov rdi, rbx
	mov rsi, r13
	lea r8, [rbp - 132]
	lea r9, [rbp - 1392]
	mulx rcx, rcx, qword ptr [rbp - 1320]
	mov edx, 3145728
	shr rcx, 18
	lea rax, [rax + rcx + 6000]
	lea rcx, [rbp - 136]
	push 1
	push rax
	lea rax, [rbp - 164]
	push rax
	lea rax, [rbp - 128]
	push rax
	lea rax, [rbp - 1328]
	push rax
	push 64
	call http_fetch_url
	add rsp, 48
	test eax, eax
	jne .L44809
	cmp dword ptr [rbp - 132], 200
	movzx eax, byte ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 48]
	lea rdx, [rip + web_page_palette]
	jne .L44815
	cmp dword ptr [rbp - 128], 0
	mov ebx, dword ptr [rbp - 80]
	jne .L44800
	mov edx, dword ptr [rbp - 136]
.L446b8:
	mov dword ptr [rbp - 108], 0
	mov dword ptr [rbp - 104], 0
	cmp edx, 9
	jb .L447b4
	cmp dword ptr [r13], 1196314761
	jne .L447bd
	vpxor xmm0, xmm0, xmm0
	mov ebx, edx
	mov edx, edx
	lea rdi, [rbp - 304]
	mov rsi, r13
	mov qword ptr [rbp - 208], 0
	vmovdqu ymmword ptr [rbp - 304], ymm0
	vmovdqu ymmword ptr [rbp - 240], ymm0
	vmovdqu ymmword ptr [rbp - 272], ymm0
	mov dword ptr [rbp - 296], 1
	vzeroupper
	.byte 0x67,0xe8,0xdb,0xdb,0x0f,0x00
	test eax, eax
	je .L4482e
	mov eax, dword ptr [rbp - 292]
	mov ecx, dword ptr [rbp - 288]
	cmp eax, 4097
	setb dl
	cmp ecx, 4097
	setb sil
	and sil, dl
	cmp sil, 1
	jne .L44821
	imul eax, ecx
	lea edi, [rax + 2*rax]
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L44821
	lea rdi, [rbp - 304]
	lea rsi, [rip + web_browser_data_b0605c]
	mov rdx, rax
	xor ecx, ecx
	xor r8d, r8d
	mov r13, rax
	mov dword ptr [rbp - 284], 2
	.byte 0x67,0xe8,0x8a,0xdc,0x0f,0x00
	test eax, eax
	je .L44a52
	mov eax, dword ptr [rbp - 292]
	mov ecx, dword ptr [rbp - 288]
	mov edx, ebx
	mov dword ptr [rbp - 108], eax
	mov dword ptr [rbp - 104], ecx
	jmp .L44833
.L447b4:
	cmp edx, 4
	jb .L4487c
.L447bd:
	cmp byte ptr [r13], -1
	jne .L4487c
	cmp byte ptr [r13 + 1], -40
	jne .L4487c
	mov rdi, r13
	mov esi, edx
	mov ebx, edx
	lea rdx, [rbp - 108]
	lea rcx, [rbp - 104]
	lea r8, [rbp - 304]
	mov dword ptr [rbp - 304], 0
	.byte 0x67,0xe8,0x37,0xa5,0x0b,0x00
	mov edx, ebx
	mov r13, rax
	jmp .L44833
.L44800:
	mov r13, qword ptr [rbp - 88]
	jmp .L448c0
.L44809:
	mov ebx, dword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 88]
	jmp .L4459a
.L44815:
	mov ebx, dword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 88]
	jmp .L448c0
.L44821:
	lea rdi, [rbp - 304]
	.byte 0x67,0xe8,0x62,0xbc,0x0f,0x00
.L4482e:
	xor r13d, r13d
	mov edx, ebx
.L44833:
	mov ebx, dword ptr [rbp - 80]
	test r13, r13
	je .L4487c
	movsxd rsi, dword ptr [rbp - 108]
	mov eax, dword ptr [rbp - 104]
	cmp rsi, 32
	setl cl
	cmp eax, 32
	setl dl
	or dl, cl
	cmp dl, 1
	jne .L448e9
	mov rdi, r13
	call qword ptr [rip + free_ptr]
	mov r13, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 48]
	lea rdx, [rip + web_page_palette]
	mov dword ptr [r14 + rdx], 4294967295
	jmp .L448bb
.L4487c:
	lea rsi, [rip + web_final_url]
	test ebx, ebx
	je .L4489e
	lea rcx, [rip + web_page_output]
	mov eax, dword ptr [r14 + rcx + 368460]
	lea rsi, [rax + rcx + 196612]
.L4489e:
	lea rdi, [rip + aWebPictureSNot]
	xor eax, eax
	call log_printf
.L448ac:
	mov r13, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 48]
	lea rdx, [rip + web_page_palette]
.L448bb:
	movzx eax, byte ptr [rbp - 64]
	nop
.L448c0:
	movsxd rcx, dword ptr [rip + web_page_line_count]
	cmp r15, rcx
	jge .L44a60
	add r14, 4
	add r12, 8
	inc r15
	cmp esi, 8
	jl .L44530
	jmp .L44a60
.L448e9:
	mov qword ptr [rbp - 144], r13
	cmp esi, 256
	mov r13d, 256
	mov r8d, eax
	movabs rcx, 2194728288256
	cmovb r13d, esi
	mov rax, r13
	imul rax, r8
	test rax, rcx
	je .L44923
	xor edx, edx
	div rsi
	mov rbx, rax
	jmp .L44929
.L44923:
	xor edx, edx
	div esi
	mov ebx, eax
.L44929:
	cmp ebx, 193
	jl .L4494f
	mov rax, rsi
	shl rax, 6
	lea rax, [rax + 2*rax]
	mov rcx, rax
	shr rcx, 32
	je .L44962
	xor edx, edx
	div r8
	mov r13, rax
	jmp .L4496a
.L4494f:
	cmp r13d, 2
	jge .L44975
.L44955:
	mov r13d, 1
	cmp ebx, 2
	jl .L4497a
	jmp .L4497f
.L44962:
	xor edx, edx
	div r8d
	mov r13d, eax
.L4496a:
	mov ebx, 192
	cmp r13d, 2
	jl .L44955
.L44975:
	cmp ebx, 2
	jge .L4497f
.L4497a:
	mov ebx, 1
.L4497f:
	mov eax, r13d
	mov rcx, qword ptr [rbp - 176]
	imul eax, ebx
	lea ecx, [rcx + 4*rax]
	mov dword ptr [rbp - 156], ecx
	cmp ecx, dword ptr [rbp - 160]
	ja .L44a3d
	shl eax, 2
	mov qword ptr [rbp - 192], rsi
	mov qword ptr [rbp - 184], r8
	mov edi, eax
	call qword ptr [rip + malloc_ptr]
	mov rdx, qword ptr [rbp - 184]
	mov rsi, qword ptr [rbp - 192]
	mov qword ptr [r12], rax
	test rax, rax
	je .L44a3d
	mov rdi, qword ptr [rbp - 144]
	mov ecx, r13d
	mov r8d, ebx
	mov r9, rax
	call downscale_image
	mov rdi, qword ptr [rbp - 144]
	call qword ptr [rip + free_ptr]
	mov rsi, qword ptr [rbp - 48]
	lea rax, [rip + web_page_image_sizes]
	lea rdx, [rip + web_page_palette]
	mov dword ptr [r14 + rdx], 1
	movsxd rsi, esi
	mov word ptr [rax + 8*rsi], r13w
	mov word ptr [rax + 8*rsi + 2], bx
	mov ebx, dword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 88]
	mov dword ptr [rax + 8*rsi + 4], 0
	inc esi
	mov eax, dword ptr [rbp - 156]
	mov qword ptr [rbp - 176], rax
	jmp .L448bb
.L44a3d:
	mov rdi, qword ptr [rbp - 144]
	call qword ptr [rip + free_ptr]
	mov ebx, dword ptr [rbp - 80]
	jmp .L448ac
.L44a52:
	mov rdi, r13
	call qword ptr [rip + free_ptr]
	jmp .L4482e
.L44a60:
	cmp dword ptr [rip + is_web_fetch_cancelled], 0
	mov r12, qword ptr [rbp - 120]
	mov r14d, dword ptr [rbp - 124]
	je .L44ac5
	mov eax, 4294967196
	test ecx, ecx
	jle .L43e8a
	mov r15, qword ptr [rip + free_ptr]
	lea rbx, [rip + web_page_palette_tail]
	xor r14d, r14d
	nop
.L44a90:
	mov rdi, qword ptr [rbx]
	call r15
	movsxd rax, dword ptr [rip + web_page_line_count]
	inc r14
	add rbx, 8
	cmp r14, rax
	jl .L44a90
	mov eax, 4294967196
	jmp .L43e8a
.L44ab3:
	cmp dword ptr [rip + is_web_fetch_cancelled], 0
	mov eax, 4294967196
	jne .L43e8a
.L44ac5:
	mov edi, dword ptr [rbp - 68]
	lea rbx, [rip + web_page_palette_tail]
	mov esi, r12d
	mov edx, r14d
	mov rcx, rbx
	call pack_page_document
	mov r13d, dword ptr [rip + web_page_line_count]
	test r13d, r13d
	jle .L44b1c
	mov r15, qword ptr [rip + free_ptr]
	mov r12d, r14d
	xor r14d, r14d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L44b00:
	mov rdi, qword ptr [rbx]
	call r15
	movsxd r13, dword ptr [rip + web_page_line_count]
	inc r14
	add rbx, 8
	cmp r14, r13
	jl .L44b00
	mov r14d, r12d
.L44b1c:
	mov rax, qword ptr [rip + web_page_buffer]
	cmp dword ptr [rbp - 100], 72
	mov r12d, dword ptr [rax + 8]
	mov dword ptr [rip + web_page_size], r12d
	jb .L44bec
	cmp dword ptr [rax], 1129268311
	jne .L44bec
	cmp dword ptr [rax + 4], 1
	setne cl
	cmp r12d, r14d
	seta dl
	or dl, cl
	jne .L44bec
	cmp r12d, 72
	jb .L44bec
	mov ebx, dword ptr [rax + 24]
	cmp rbx, 6000
	ja .L44bec
	mov r14d, dword ptr [rax + 32]
	cmp r14, 600
	ja .L44bec
	mov r15d, dword ptr [rax + 40]
	cmp r15, 8
	ja .L44bec
	mov r11d, dword ptr [rax + 48]
	mov edx, dword ptr [rax + 52]
	lea r10, [rdx + r11]
	cmp r10, r12
	ja .L44bec
	mov r9d, dword ptr [rax + 28]
	test r9b, 3
	jne .L44bec
	mov esi, dword ptr [rax + 36]
	test sil, 3
	jne .L44bec
	mov edi, dword ptr [rax + 44]
	test dil, 3
	jne .L44bec
	mov r8, rbx
	shl r8, 4
	lea rcx, [r9 + r8]
	cmp rcx, r12
	ja .L44bec
	lea rcx, [rsi + 4*r14]
	cmp rcx, r12
	ja .L44bec
	lea rcx, [rdi + 8*r15]
	cmp rcx, r12
	ja .L44bec
	cmp dword ptr [rax + 16], edx
	jae .L44bec
	mov ecx, dword ptr [rax + 20]
	mov qword ptr [rbp - 48], rcx
	cmp ecx, edx
	jae .L44bec
	cmp byte ptr [rax + r10 - 1], 0
	je .L44c31
.L44bec:
	lea rdi, [rip + aWebBugTheDocum]
	call log_line
	mov eax, 4294967287
	jmp .L43e8a
.L44c02:
	mov eax, dword ptr [rbp - 88]
	lea rdi, [rip + aWebSIsSNotShow]
	lea rsi, [rip + web_final_url]
	lea rdx, [rip + web_content_type]
	mov dword ptr [rip + web_fetch_system_error], eax
	xor eax, eax
	call log_printf
	mov eax, 4294967288
	jmp .L43e8a
.L44c31:
	mov qword ptr [rbp - 64], r11
	test rbx, rbx
	je .L44c80
	lea r9, [r9 + rax + 14]
	xor r10d, r10d
	jmp .L44c5a
.L44c44:
	mov ecx, dword ptr [r9 + r10 - 10]
	add rcx, r11
	cmp rcx, rdx
	ja .L44bec
.L44c51:
	add r10, 16
	cmp r8, r10
	je .L44c80
.L44c5a:
	movzx ecx, byte ptr [r9 + r10]
	cmp cl, 11
	ja .L44bec
	cmp word ptr [r9 + r10 - 2], r14w
	ja .L44bec
	mov r11d, dword ptr [r9 + r10 - 14]
	cmp cl, 11
	jne .L44c44
	cmp r11d, r15d
	jb .L44c51
	jmp .L44bec
.L44c80:
	test r14, r14
	je .L44c9d
	add rsi, rax
	xor r8d, r8d
.L44c8b:
	cmp dword ptr [rsi + 4*r8], edx
	jae .L44bec
	inc r8
	cmp r14, r8
	jne .L44c8b
.L44c9d:
	test r15, r15
	je .L44d13
	lea rdx, [rdi + rax + 4]
	xor esi, esi
	mov edi, 4294967295
	jmp .L44cb8
.L44cb0:
	inc rsi
	cmp r15, rsi
	je .L44d13
.L44cb8:
	movzx r8d, word ptr [rdx + 8*rsi - 4]
	test r8, r8
	je .L44bec
	cmp r8w, 512
	ja .L44bec
	movzx r9d, word ptr [rdx + 8*rsi - 2]
	lea ecx, [r9 - 513]
	cmp cx, 65024
	jb .L44bec
	mov r10d, dword ptr [rdx + 8*rsi]
	cmp r10, rdi
	je .L44cb0
	test r10b, 3
	jne .L44bec
	shl r8d, 2
	imul r9, r8
	add r9, r10
	cmp r9, r12
	jbe .L44cb0
	jmp .L44bec
.L44d13:
	mov rcx, qword ptr [rbp - 64]
	lea rdx, [rip + aReadableMode]
	lea rsi, [rip + byte_a816a4]
	mov edi, dword ptr [rip + web_page_link_count]
	add rcx, rax
	add rcx, qword ptr [rbp - 48]
	cmp dword ptr [rip + data_40754ac], 0
	mov dword ptr [rbp - 96], edi
	mov edi, 4
	cmove rdx, rsi
	test byte ptr [rax + 68], 1
	lea rax, [rip + aCut_0]
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 48], rdx
	cmove rax, rsi
	lea rsi, [rbp - 1328]
	mov qword ptr [rbp - 80], rax
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul eax, dword ptr [rbp - 1328], 1000
	mulx r10, r10, qword ptr [rbp - 1320]
	sub eax, dword ptr [rbp - 152]
	shr r10, 18
	add r10d, eax
	sub rsp, 8
	mov rsi, qword ptr [rbp - 64]
	mov r8d, dword ptr [rbp - 96]
	xor eax, eax
	lea rdi, [rip + aWebPageSURunsU]
	mov edx, ebx
	mov ecx, r14d
	mov r9d, r15d
	push r10
	push qword ptr [rbp - 80]
	push qword ptr [rbp - 48]
	push r12
	push r13
	call log_printf
	xor eax, eax
	add rsp, 48
	jmp .L43e8a
	.size load_web_page, . - load_web_page
.endif

// Turns a link into an absolute URL, unwrapping search result redirects.
.ifndef FROM_C_resolve_link_url
	.section .text.resolve_link_url,"ax",@progbits
	.globl resolve_link_url
	.type resolve_link_url,@function
resolve_link_url:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 6152
	mov r13, rdx
	mov r14, rdi
	inc rsi
	movabs rcx, 4294977024
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4b850:
	movzx eax, byte ptr [rsi - 1]
	cmp rax, 32
	ja .L4b86a
	bt rcx, rax
	jae .L4b865
	inc rsi
	jmp .L4b850
.L4b865:
	test rax, rax
	je .L4b8c0
.L4b86a:
	xor r15d, r15d
	mov ecx, 9728
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4b880:
	cmp al, 13
	ja .L4b88c
	movzx edx, al
	bt ecx, edx
	jb .L4b897
.L4b88c:
	mov byte ptr [rbp + r15 - 2096], al
	inc r15
.L4b897:
	movzx eax, byte ptr [rsi]
	test al, al
	je .L4b8aa
	inc rsi
	cmp r15, 2047
	jb .L4b880
.L4b8aa:
	test r15, r15
	je .L4b8c0
	nop
.L4b8b0:
	cmp byte ptr [rbp + r15 - 2097], 32
	jne .L4b8c3
	dec r15
	jne .L4b8b0
.L4b8c0:
	xor r15d, r15d
.L4b8c3:
	lea rdi, [rbp - 2096]
	mov esi, 58
	mov byte ptr [rbp + r15 - 2096], 0
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L4b94e
	lea rsi, [rip + text_aa71e0]
	lea rdi, [rbp - 2096]
	mov r12, rax
	call qword ptr [rip + strpbrk_ptr]
	test rax, rax
	setne cl
	cmp r12, rax
	setae al
	test cl, al
	jne .L4b94e
	lea rsi, [rip + aHttp_0]
	lea rdi, [rbp - 2096]
	mov edx, 5
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .L4b9ff
	lea rsi, [rip + aHttps_0]
	lea rdi, [rbp - 2096]
	mov edx, 6
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	setne cl
	jmp .L4ba01
.L4b94e:
	lea rsi, [rip + aHttp_0]
	mov edx, 5
	mov rdi, r14
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .L4b993
	lea rsi, [rip + aHttps_0]
	mov edx, 6
	mov rdi, r14
	call qword ptr [rip + strncasecmp_ptr]
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L4bb46
	mov r15d, 6
	jmp .L4b999
.L4b993:
	mov r15d, 5
.L4b999:
	mov eax, r15d
	lea rsi, [rip + text_aa71e0]
	lea r12, [r14 + rax + 2]
	mov rdi, r12
	call qword ptr [rip + strpbrk_ptr]
	test rax, rax
	jne .L4b9c2
	mov rdi, r12
	call qword ptr [rip + strlen_ptr]
	add rax, r12
.L4b9c2:
	movzx ecx, byte ptr [rbp - 2096]
	cmp ecx, 47
	jne .L4b9f5
	cmp byte ptr [rbp - 2095], 47
	jne .L4b9f5
	lea rdx, [rip + aSS_5]
	lea r9, [rbp - 2096]
	mov esi, 1024
	mov rdi, r13
	mov ecx, r15d
	jmp .L4ba7b
.L4b9f5:
	cmp ecx, 47
	jne .L4ba38
	sub eax, r14d
	jmp .L4ba63
.L4b9ff:
	xor ecx, ecx
.L4ba01:
	mov eax, 4294967295
	cmp r15, 1023
	ja .L4bb46
	test cl, cl
	jne .L4bb46
	inc r15
	lea rsi, [rbp - 2096]
	mov rdi, r13
	mov rdx, r15
.L4ba2b:
	call qword ptr [rip + memcpy_ptr]
.L4ba31:
	xor eax, eax
	jmp .L4bb46
.L4ba38:
	test ecx, ecx
	je .L4ba4a
	cmp ecx, 63
	je .L4ba53
	cmp ecx, 35
	jne .L4bd59
.L4ba4a:
	lea rsi, [rip + web_browser_text_a83951]
	jmp .L4ba5a
.L4ba53:
	lea rsi, [rip + text_aa71e4]
.L4ba5a:
	mov rdi, r14
	call qword ptr [rip + strcspn_ptr]
.L4ba63:
	lea rdx, [rip + aSS_5]
	lea r9, [rbp - 2096]
	mov esi, 1024
	mov rdi, r13
	mov ecx, eax
.L4ba7b:
	mov r8, r14
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov ecx, eax
	mov eax, 4294967295
	cmp ecx, 1023
	ja .L4bb46
	lea rsi, [rip + aHttp_0]
	mov edx, 5
	mov rdi, r13
	mov ebx, 5
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .L4bada
	lea rsi, [rip + aHttps_0]
	mov edx, 6
	mov rdi, r13
	mov r14d, 6
	call qword ptr [rip + strncasecmp_ptr]
	xor ebx, ebx
	test eax, eax
	cmove rbx, r14
.L4bada:
	lea rdi, [r13 + rbx + 2]
	lea rsi, [rip + text_aa71e0]
	call qword ptr [rip + strpbrk_ptr]
	mov r14, rax
	xor eax, eax
	test r14, r14
	je .L4bb46
	cmp byte ptr [r14], 47
	jne .L4bb46
	lea rsi, [rip + text_aa71e4]
	mov rdi, r14
	call qword ptr [rip + strcspn_ptr]
	lea r15, [r14 + rax]
	mov r12, rax
	lea rdx, [rip + aS]
	lea rdi, [rbp - 6192]
	mov esi, 2048
	xor eax, eax
	mov rcx, r15
	call qword ptr [rip + snprintf_ptr]
	test r12, r12
	je .L4bc21
	mov qword ptr [rbp - 48], r13
	mov r13, r14
	mov r12, r14
	jmp .L4bb78
.L4bb46:
	add rsp, 6152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4bb60:
	mov rdi, r12
	mov rdx, rbx
	call qword ptr [rip + memmove_ptr]
	add r12, rbx
.L4bb6f:
	cmp r13, r15
	jae .L4bc18
.L4bb78:
	lea rax, [r13 + 1]
	mov rsi, r13
	mov r13, rax
	cmp rax, r15
	jae .L4bb9f
	mov r13, rax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L4bb90:
	cmp byte ptr [r13], 47
	je .L4bb9f
	inc r13
	cmp r13, r15
	jb .L4bb90
.L4bb9f:
	mov rbx, r13
	sub rbx, rsi
	cmp rbx, 3
	je .L4bbd0
	cmp rbx, 2
	jne .L4bb60
	cmp byte ptr [rax], 46
	jne .L4bb60
	cmp r13, r15
	jne .L4bb6f
	mov byte ptr [r12], 47
	inc r12
	jmp .L4bb6f
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4bbd0:
	cmp byte ptr [rax], 46
	jne .L4bb60
	cmp byte ptr [rsi + 2], 46
	jne .L4bb60
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L4bbe0:
	cmp r12, r14
	jbe .L4bc02
	cmp byte ptr [r12 - 1], 47
	lea rax, [r12 - 1]
	mov r12, rax
	jne .L4bbe0
	cmp r13, r15
	je .L4bc0a
.L4bbfa:
	mov r12, rax
	jmp .L4bb6f
.L4bc02:
	mov rax, r12
	cmp r13, r15
	jne .L4bbfa
.L4bc0a:
	mov byte ptr [rax], 47
	inc rax
	mov r12, rax
	jmp .L4bb6f
.L4bc18:
	mov r13, qword ptr [rbp - 48]
	cmp r12, r14
	jne .L4bc2b
.L4bc21:
	mov r12, r14
	mov byte ptr [r14], 47
	inc r12
.L4bc2b:
	lea rsi, [rbp - 6192]
	mov rdi, r12
	call qword ptr [rip + strcpy_ptr]
	lea rsi, [rip + aDuckduckgoComL]
	mov rdi, r13
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L4ba31
	lea rsi, [rip + aUddg]
	mov rdi, rax
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L4ba31
	movzx edi, byte ptr [rax + 5]
	test dil, dil
	je .L4bdd4
	add rax, 5
	xor r14d, r14d
	mov ecx, 4294967295
	mov edx, 32
	jmp .L4bcb3
.L4bc8d:
	cmp dil, 43
	movzx esi, dil
	cmove esi, edx
.L4bc98:
	mov byte ptr [rbp + r14 - 4144], sil
	inc r14
	movzx edi, byte ptr [rax + 1]
	inc rax
	test dil, dil
	je .L4bdd7
.L4bcb3:
	cmp dil, 38
	je .L4bdd7
	cmp r14, 2046
	ja .L4bdd7
	cmp dil, 37
	jne .L4bc8d
	movsx r9d, byte ptr [rax + 1]
	lea esi, [r9 - 48]
	cmp esi, 10
	jb .L4bcef
	mov r8d, r9d
	or r8d, 32
	add r8d, -97
	cmp r8d, 5
	ja .L4bc8d
.L4bcef:
	movsx r8d, byte ptr [rax + 2]
	lea r10d, [r8 - 48]
	cmp r10d, 10
	jb .L4bd13
	mov r11d, r8d
	or r11d, 32
	add r11d, -97
	cmp r11d, 5
	ja .L4bc8d
.L4bd13:
	cmp esi, 10
	jb .L4bd2e
	or r9d, 32
	lea esi, [r9 - 97]
	add r9d, -87
	cmp esi, 6
	cmovae r9d, ecx
	mov esi, r9d
.L4bd2e:
	cmp r10d, 10
	jb .L4bd4a
	or r8d, 32
	lea edi, [r8 - 97]
	add r8d, -87
	cmp edi, 6
	cmovae r8d, ecx
	mov r10d, r8d
.L4bd4a:
	shl esi, 4
	add rax, 2
	or esi, r10d
	jmp .L4bc98
.L4bd59:
	lea rsi, [rip + text_aa71e4]
	mov rdi, rax
	mov rbx, rax
	call qword ptr [rip + strcspn_ptr]
	mov rcx, rbx
	test rax, rax
	je .L4bdb6
	add rax, rcx
	mov rdx, rcx
	mov r8, rcx
	nop dword ptr [rax]
.L4bd80:
	cmp byte ptr [rdx], 47
	lea rdx, [rdx + 1]
	cmove r8, rdx
	cmp rdx, rax
	jb .L4bd80
	cmp r8, rcx
	je .L4bdb6
	sub r8d, r14d
	lea rdx, [rip + aSS_5]
	lea r9, [rbp - 2096]
	mov esi, 1024
	mov rdi, r13
	mov ecx, r8d
	jmp .L4ba7b
.L4bdb6:
	sub ecx, r14d
	lea rdx, [rip + aSS_6]
	lea r9, [rbp - 2096]
	mov esi, 1024
	mov rdi, r13
	jmp .L4ba7b
.L4bdd4:
	xor r14d, r14d
.L4bdd7:
	lea rsi, [rip + aHttp_0]
	lea rdi, [rbp - 4144]
	mov edx, 5
	mov byte ptr [rbp + r14 - 4144], 0
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .L4be1d
	lea rsi, [rip + aHttps_0]
	lea rdi, [rbp - 4144]
	mov edx, 6
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	sete al
	jmp .L4be1f
.L4be1d:
	mov al, 1
.L4be1f:
	cmp r14, 1024
	setb cl
	and cl, al
	cmp cl, 1
	jne .L4ba31
	inc r14
	lea rsi, [rbp - 4144]
	mov rdi, r13
	mov rdx, r14
	jmp .L4ba2b
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size resolve_link_url, . - resolve_link_url
.endif

// Writes the web renderer status block to the menu.
.ifndef FROM_C_publish_web_render_status
	.section .text.publish_web_render_status,"ax",@progbits
	.globl publish_web_render_status
	.type publish_web_render_status,@function
publish_web_render_status:
	mov eax, 4096
	add rax, qword ptr [rip + web_render_game_box]
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L7244e
	lea rsi, [rip + web_render_status_block]
	mov rdi, rax
	mov edx, 1644
	mov ecx, 1
	jmp copy_game_memory_direct
.L7244e:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + web_render_status_block]
	mov rsi, rax
	mov ecx, 1644
	jmp write_game_memory
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size publish_web_render_status, . - publish_web_render_status
.endif

// Thread that connects to a remote web render server and receives its frames.
.ifndef FROM_C_run_web_render_thread
	.section .text.run_web_render_thread,"ax",@progbits
	.globl run_web_render_thread
	.type run_web_render_thread,@function
run_web_render_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 488
	mov edi, 4194304
	call qword ptr [rip + malloc_ptr]
	mov ecx, dword ptr [rip + is_web_render_running]
	mov qword ptr [rbp - 56], rax
	test rax, rax
	je .L731a3
	test ecx, ecx
	je .L731a3
	mov rax, qword ptr [rbp - 56]
	mov r12, qword ptr [rip + usleep_ptr]
	mov r14, qword ptr [rip + clock_gettime_ptr]
	lea r13, [rbp - 336]
	movabs r15, 4835703278458516699
	xor ebx, ebx
	mov dword ptr [rbp - 64], 0
	lea rcx, [rax + 4]
	lea rdx, [rax + 8]
	add rax, 20
	mov qword ptr [rbp - 416], rcx
	mov qword ptr [rbp - 424], rdx
	mov qword ptr [rbp - 408], rax
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L72500:
	cmp dword ptr [rip + web_browser_int_35541d8], 0
	je .L72537
	mov edi, 4
	mov rsi, r13
	call r14
	mov rdx, r15
	imul rax, qword ptr [rbp - 336], 1000
	mulx rcx, rcx, qword ptr [rbp - 328]
	shr rcx, 18
	add rcx, rax
	cmp rcx, rbx
	jae .L7254d
.L72537:
	mov edi, 50000
	call r12
.L7253f:
	cmp dword ptr [rip + is_web_render_running], 0
	jne .L72500
	jmp .L731a3
.L7254d:
	mov ecx, dword ptr [rip + web_render_server_port]
	vpxor xmm0, xmm0, xmm0
	lea rbx, [rbp - 528]
	movabs rax, 4294967298
	mov esi, 8
	lea rdx, [rip + aD_0]
	mov qword ptr [rbp - 384], 0
	vmovdqu ymmword ptr [rbp - 336], ymm0
	vmovdqu ymmword ptr [rbp - 320], ymm0
	mov qword ptr [rbp - 332], rax
	mov rdi, rbx
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rip + web_render_server_host]
	mov rsi, rbx
	mov rdx, r13
	lea rcx, [rbp - 384]
	.byte 0x67,0xe8,0x12,0x16,0x00,0x00
	mov rdi, qword ptr [rbp - 384]
	test eax, eax
	sete al
	test rdi, rdi
	setne cl
	test al, cl
	je .L72796
	mov edi, 2
	mov esi, 1
	xor edx, edx
	call qword ptr [rip + socket_ptr]
	mov dword ptr [rbp - 160], 1
	test eax, eax
	js .L727b0
	mov rbx, qword ptr [rip + fcntl_ptr]
	mov edi, eax
	mov esi, 3
	xor edx, edx
	xor eax, eax
	xor r14d, r14d
	mov dword ptr [rbp - 44], edi
	call rbx
	mov edi, dword ptr [rbp - 44]
	mov edx, eax
	mov dword ptr [rbp - 88], eax
	mov esi, 4
	xor eax, eax
	or edx, 4
	call rbx
	mov rax, qword ptr [rbp - 384]
	mov ebx, dword ptr [rbp - 44]
	mov rsi, qword ptr [rax + 32]
	mov edx, dword ptr [rax + 16]
	mov edi, ebx
	call qword ptr [rip + connect_ptr]
	test eax, eax
	je .L726c1
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 36
	mov r14b, 1
	jne .L726c1
	lea rdi, [rbp - 224]
	mov esi, 1
	mov edx, 5000
	mov dword ptr [rbp - 224], ebx
	mov dword ptr [rbp - 220], 4
	mov dword ptr [rbp - 496], 0
	mov dword ptr [rbp - 96], 4
	call qword ptr [rip + poll_ptr]
	mov r14b, 1
	cmp eax, 1
	jne .L726c1
	mov edi, ebx
	mov esi, 65535
	mov edx, 4103
	lea rcx, [rbp - 496]
	lea r8, [rbp - 96]
	call qword ptr [rip + getsockopt_ptr]
	test eax, eax
	jne .L726c1
	cmp dword ptr [rbp - 496], 0
	setne r14b
.L726c1:
	mov edx, dword ptr [rbp - 88]
	mov edi, ebx
	mov esi, 4
	xor eax, eax
	mov dword ptr [rbp - 80], r14d
	call qword ptr [rip + fcntl_ptr]
	vmovdqu xmm0, xmmword ptr [rip + block_ab7ce0]
	vmovups xmm1, xmmword ptr [rip + web_browser_block_ab5d70]
	mov r14, qword ptr [rip + setsockopt_ptr]
	mov edi, ebx
	mov esi, 65535
	mov edx, 4102
	lea rcx, [rbp - 224]
	mov r8d, 16
	vmovdqa xmmword ptr [rbp - 224], xmm0
	vmovaps xmmword ptr [rbp - 496], xmm1
	call r14
	mov edi, ebx
	mov esi, 65535
	mov edx, 4101
	lea rcx, [rbp - 496]
	mov r8d, 16
	call r14
	mov edi, ebx
	mov esi, 6
	mov edx, 1
	lea rcx, [rbp - 160]
	mov r8d, 4
	call r14
	mov edi, ebx
	mov esi, 65535
	mov edx, 2048
	lea rcx, [rbp - 160]
	mov r8d, 4
	call r14
	mov rdi, qword ptr [rbp - 384]
	.byte 0x67,0xe8,0x85,0x18,0x00,0x00
	cmp byte ptr [rbp - 80], 0
	je .L72831
	mov edi, ebx
	call qword ptr [rip + close_ptr]
	mov r14, qword ptr [rip + clock_gettime_ptr]
	jmp .L727bd
.L72796:
	mov dword ptr [rip + web_render_status_code], 4294967294
	mov ebx, dword ptr [rbp - 64]
	test rdi, rdi
	je .L727ca
	.byte 0x67,0xe8,0x52,0x18,0x00,0x00
	jmp .L727ca
.L727b0:
	mov rdi, qword ptr [rbp - 384]
	.byte 0x67,0xe8,0x43,0x18,0x00,0x00
.L727bd:
	mov dword ptr [rip + web_render_status_code], 4294967293
	mov ebx, dword ptr [rbp - 64]
.L727ca:
	mov dword ptr [rip + web_render_ready_state], 1
	test ebx, ebx
	jne .L727f9
	mov edx, dword ptr [rip + web_render_server_port]
	mov ecx, dword ptr [rip + web_render_status_code]
	lea rdi, [rip + aWebrenderSDNot]
	lea rsi, [rip + web_render_server_host]
	xor eax, eax
	call log_printf
.L727f9:
	inc ebx
	mov edi, 4
	mov rsi, r13
	mov dword ptr [rbp - 64], ebx
	call r14
	mov rdx, r15
	imul rax, qword ptr [rbp - 336], 1000
	mulx rcx, rcx, qword ptr [rbp - 328]
	shr rcx, 18
	lea rbx, [rax + rcx + 5000]
	jmp .L7253f
.L72831:
	mov r14, qword ptr [rip + clock_gettime_ptr]
	mov edi, 4
	mov rsi, r13
	mov dword ptr [rip + web_render_socket], ebx
	mov dword ptr [rip + web_render_status_code], 0
	call r14
	mov rdx, r15
	imul rax, qword ptr [rbp - 336], 1000
	mulx rcx, rcx, qword ptr [rbp - 328]
	shr rcx, 18
	add rcx, rax
	mov qword ptr [rbp - 96], rcx
.L72875:
	mov edi, ebx
	lea rsi, [rbp - 120]
	mov edx, 8
	lea rcx, [rbp - 96]
	call receive_web_render_bytes
	test eax, eax
	jne .L730dd
	mov edx, dword ptr [rbp - 116]
	cmp edx, 4194305
	jae .L7317b
	mov rsi, qword ptr [rbp - 56]
	mov edi, ebx
	lea rcx, [rbp - 96]
	call receive_web_render_bytes
	test eax, eax
	jne .L730dd
	mov edi, dword ptr [rbp - 116]
	mov eax, dword ptr [rbp - 120]
	lea ecx, [rdi + 8]
	add qword ptr [rip + web_browser_long_3554840], rcx
	lea ecx, [rax - 1]
	cmp ecx, 3
	ja .L72e08
	lea rdx, [rip + jpt_728E1]
	movsxd rax, dword ptr [rdx + 4*rcx]
	add rax, rdx
	jmp rax
	mov rax, qword ptr [rbp - 56]
	cmp edi, 24
	jb .L730dd
	mov esi, dword ptr [rax]
	mov edx, dword ptr [rax + 4]
	lea rdi, [rip + web_render_auth_token]
	cmp esi, 827479884
	jne .L73190
	cmp edx, 1
	jne .L73190
	mov rax, qword ptr [rbp - 424]
	mov dword ptr [rbp - 160], 827479884
	mov dword ptr [rbp - 384], 1
	mov rbx, rdi
	vmovups xmm0, xmmword ptr [rax]
	lea rax, [rbp - 156]
	vmovups xmmword ptr [rax], xmm0
	vmovq xmm0, qword ptr [rip + web_browser_data_3554200]
	vpshuflw xmm0, xmm0, 232
	vmovd dword ptr [rbp - 380], xmm0
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rbp - 376], 100
	vmovdqu ymmword ptr [rbp - 192], ymm0
	vmovdqu ymmword ptr [rbp - 224], ymm0
	vzeroupper
	call qword ptr [rip + strlen_ptr]
	cmp rax, 65
	jb .L72e61
	vmovdqa ymm0, ymmword ptr [rip + block_ae98e0]
	mov rdi, r13
	mov rsi, rbx
	mov rdx, rax
	mov qword ptr [rbp - 336], 0
	mov dword ptr [rbp - 232], 0
	vmovdqu ymmword ptr [rbp - 328], ymm0
	vzeroupper
	call update_sha256
	mov rdi, r13
	lea rsi, [rbp - 224]
	call finish_sha256
	jmp .L72e74
	mov r8, qword ptr [rbp - 56]
	cmp edi, 8
	jb .L730ce
	movzx ecx, word ptr [r8 + 4]
	mov eax, dword ptr [r8]
	mov dword ptr [rbp - 132], ecx
	test ecx, ecx
	je .L73003
	mov dword ptr [rbp - 104], eax
	mov eax, 8
	xor ebx, ebx
	mov dword ptr [rbp - 100], 0
	mov qword ptr [rbp - 392], rdi
	jmp .L72a57
.L72a0b:
	mov rdi, rax
	call qword ptr [rip + free_ptr]
	mov ebx, dword ptr [rbp - 64]
	mov ecx, dword ptr [rbp - 496]
	mov esi, dword ptr [rbp - 104]
	lea rdi, [rip + aWebrenderFrame_0]
	xor eax, eax
	mov edx, ebx
	call log_printf
	mov dword ptr [rbp - 100], 1
.L72a37:
	mov rax, qword ptr [rbp - 88]
	add eax, dword ptr [rbp - 80]
	mov r8, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 392]
	inc ebx
	cmp ebx, dword ptr [rbp - 132]
	je .L73034
.L72a57:
	lea r9d, [rax + 12]
	mov ecx, edi
	mov dword ptr [rbp - 64], ebx
	sub ecx, r9d
	jb .L730ce
	mov eax, eax
	mov esi, dword ptr [r8 + rax + 8]
	cmp esi, ecx
	ja .L730ce
	movzx edx, word ptr [r8 + rax + 4]
	test dx, dx
	je .L730ce
	movzx ecx, word ptr [r8 + rax + 6]
	test cx, cx
	je .L730ce
	movzx r10d, word ptr [r8 + rax]
	movzx r11d, dx
	lea edx, [r11 + r10]
	cmp edx, dword ptr [rip + web_browser_data_3554200]
	jg .L730ce
	movzx eax, word ptr [r8 + rax + 2]
	movzx ebx, cx
	mov qword ptr [rbp - 128], rax
	add eax, ebx
	cmp eax, dword ptr [rip + web_browser_data_3554204]
	jg .L730ce
	mov edi, r9d
	mov dword ptr [rbp - 112], edx
	mov rdx, r13
	lea rcx, [rbp - 224]
	mov qword ptr [rbp - 88], rsi
	mov qword ptr [rbp - 72], r11
	mov qword ptr [rbp - 400], r10
	mov dword ptr [rbp - 108], eax
	mov dword ptr [rbp - 336], 0
	mov dword ptr [rbp - 224], 0
	mov dword ptr [rbp - 496], 0
	mov dword ptr [rbp - 80], r9d
	add rdi, r8
	lea r8, [rbp - 496]
	.byte 0x67,0xe8,0x12,0xc2,0x08,0x00
	test rax, rax
	je .L72a0b
	mov rcx, qword ptr [rbp - 72]
	cmp dword ptr [rbp - 336], ecx
	jne .L72a0b
	cmp dword ptr [rbp - 224], ebx
	jne .L72a0b
	lea rdi, [rip + web_render_lock]
	mov qword ptr [rbp - 72], rax
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov r11, qword ptr [rbp - 72]
	mov edi, dword ptr [rbp - 224]
	mov r10, qword ptr [rbp - 400]
	mov rbx, qword ptr [rbp - 128]
	test edi, edi
	jle .L72bfc
	mov esi, dword ptr [rbp - 336]
	mov eax, r10d
	mov ecx, ebx
	xor edx, edx
	jmp .L72b8e
.L72b80:
	inc rdx
	movsxd r8, edi
	inc rcx
	cmp rdx, r8
	jge .L72bfc
.L72b8e:
	test esi, esi
	jle .L72b80
	movsxd rdi, dword ptr [rip + web_browser_data_3554200]
	mov esi, esi
	xor r9d, r9d
	imul rsi, rdx
	imul rdi, rcx
	lea r8, [rsi + 2*rsi]
	add r8, r11
	add rdi, rax
	shl rdi, 2
	add rdi, qword ptr [rip + data_3554208]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L72bc0:
	movzx esi, byte ptr [r8]
	mov byte ptr [rdi + 4*r9], sil
	movzx esi, byte ptr [r8 + 1]
	mov byte ptr [rdi + 4*r9 + 1], sil
	movzx esi, byte ptr [r8 + 2]
	add r8, 3
	mov byte ptr [rdi + 4*r9 + 2], sil
	mov byte ptr [rdi + 4*r9 + 3], -1
	inc r9
	mov esi, dword ptr [rbp - 336]
	cmp r9d, esi
	jl .L72bc0
	mov edi, dword ptr [rbp - 224]
	jmp .L72b80
.L72bfc:
	mov eax, dword ptr [rip + web_render_update_count]
	mov ecx, dword ptr [rip + web_render_frame_counter]
	cmp eax, ecx
	jle .L72c48
	mov edx, dword ptr [rbp - 112]
	cmp dword ptr [rip + web_render_frame_width], r10d
	jle .L72c1f
	mov dword ptr [rip + web_render_frame_width], r10d
.L72c1f:
	cmp ecx, ebx
	mov rcx, rbx
	mov ebx, dword ptr [rbp - 64]
	jle .L72c2f
	mov dword ptr [rip + web_render_frame_counter], ecx
.L72c2f:
	cmp edx, dword ptr [rip + web_browser_int_3554220]
	jle .L72c3d
	mov dword ptr [rip + web_browser_int_3554220], edx
.L72c3d:
	mov ecx, dword ptr [rbp - 108]
	cmp ecx, eax
	mov eax, ecx
	jg .L72c64
	jmp .L72c6a
.L72c48:
	mov eax, dword ptr [rbp - 112]
	mov dword ptr [rip + web_render_frame_width], r10d
	mov dword ptr [rip + web_render_frame_counter], ebx
	mov ebx, dword ptr [rbp - 64]
	mov dword ptr [rip + web_browser_int_3554220], eax
	mov eax, dword ptr [rbp - 108]
.L72c64:
	mov dword ptr [rip + web_render_update_count], eax
.L72c6a:
	lea rdi, [rip + web_render_lock]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov rdi, qword ptr [rbp - 72]
	call qword ptr [rip + free_ptr]
	jmp .L72a37
	cmp edi, 20
	jb .L72e59
	mov rax, qword ptr [rbp - 56]
	movzx ebx, word ptr [rax + 12]
	movzx r8d, word ptr [rax + 14]
	movzx ecx, word ptr [rax + 16]
	lea rsi, [rbx + 20]
	lea edx, [rsi + r8]
	lea eax, [rdx + rcx]
	cmp eax, edi
	ja .L72e59
	lea rdi, [rip + web_render_lock]
	mov qword ptr [rbp - 88], rcx
	mov qword ptr [rbp - 64], rdx
	mov qword ptr [rbp - 80], rsi
	mov qword ptr [rbp - 72], r8
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov rcx, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 408]
	cmp bx, 1023
	lea rdi, [rip + web_browser_data_355423c]
	vmovd xmm0, dword ptr [rcx + 4]
	mov eax, dword ptr [rcx]
	mov dword ptr [rip + web_render_server_info], eax
	mov eax, dword ptr [rcx + 8]
	mov ecx, 1023
	cmovae ebx, ecx
	movzx edx, bx
	mov qword ptr [rbp - 128], rdx
	vpmovzxwd xmm0, xmm0
	vmovq qword ptr [rip + web_browser_data_3554230], xmm0
	mov dword ptr [rip + web_browser_data_3554238], eax
	mov rax, qword ptr [rip + memcpy_ptr]
	call rax
	mov rax, qword ptr [rbp - 128]
	lea rbx, [rip + web_render_server_host]
	mov ecx, 255
	mov rsi, qword ptr [rbp - 80]
	lea rdi, [rip + web_browser_block_355463c]
	mov byte ptr [rax + rbx + 508], 0
	mov rax, qword ptr [rbp - 72]
	cmp ax, 255
	cmovae eax, ecx
	add rsi, qword ptr [rbp - 56]
	movzx ebx, ax
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	lea rax, [rip + web_render_server_host]
	mov ecx, 255
	mov esi, dword ptr [rbp - 64]
	lea rdi, [rip + web_browser_block_355473c]
	mov byte ptr [rbx + rax + 1532], 0
	mov rax, qword ptr [rbp - 88]
	cmp ax, 255
	cmovae eax, ecx
	add rsi, qword ptr [rbp - 56]
	movzx edx, ax
	mov rbx, rdx
	call qword ptr [rip + memcpy_ptr]
	lea rax, [rip + web_render_server_host]
	lea rdi, [rip + web_render_lock]
	mov byte ptr [rbx + rax + 1788], 0
	mov dword ptr [rip + has_web_render_update], 1
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov ebx, dword ptr [rbp - 44]
	jmp .L72875
	mov dword ptr [rip + is_web_render_connected], 1
	mov dword ptr [rip + web_render_ready_state], 0
	mov dword ptr [rip + is_web_render_idle], 0
	lea rdi, [rip + aWebrenderConne]
	lea rsi, [rip + web_render_server_host]
	xor eax, eax
	mov edx, dword ptr [rip + web_render_server_port]
	call log_printf
	mov ebx, dword ptr [rbp - 44]
	jmp .L72875
.L72e08:
	cmp eax, 5
	sete al
	cmp edi, 4
	setae cl
	and cl, al
	cmp cl, 1
	jne .L72e59
	mov rax, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 416]
	cmp edi, 4194303
	mov ecx, 4194303
	cmovae edi, ecx
	mov ebx, dword ptr [rax]
	mov byte ptr [rax + rdi], 0
	lea rdi, [rip + aWebrenderServe]
	xor eax, eax
	mov esi, ebx
	call log_printf
	cmp ebx, 1
	jne .L72e59
	mov dword ptr [rip + is_web_render_idle], 1
.L72e59:
	mov ebx, dword ptr [rbp - 44]
	jmp .L72875
.L72e61:
	lea rdi, [rbp - 224]
	mov rsi, rbx
	mov rdx, rax
	call qword ptr [rip + memcpy_ptr]
.L72e74:
	vmovaps ymm1, ymmword ptr [rip + block_aeb480]
	mov edx, 64
	mov rdi, r13
	lea rsi, [rbp - 496]
	mov qword ptr [rbp - 336], 0
	mov dword ptr [rbp - 232], 0
	vxorps ymm0, ymm1, ymmword ptr [rbp - 224]
	vxorps ymm1, ymm1, ymmword ptr [rbp - 192]
	vmovups ymmword ptr [rbp - 496], ymm0
	vmovups ymmword ptr [rbp - 464], ymm1
	vmovaps ymm1, ymmword ptr [rip + block_ae98e0]
	vmovups ymmword ptr [rbp - 328], ymm1
	vzeroupper
	call update_sha256
	mov edx, 20
	mov rdi, r13
	lea rsi, [rbp - 160]
	call update_sha256
	lea rbx, [rbp - 528]
	mov rdi, r13
	mov rsi, rbx
	call finish_sha256
	vmovdqa ymm1, ymmword ptr [rip + block_aea4e0]
	mov edx, 64
	mov rdi, r13
	lea rsi, [rbp - 496]
	mov qword ptr [rbp - 336], 0
	mov dword ptr [rbp - 232], 0
	vpxor ymm0, ymm1, ymmword ptr [rbp - 224]
	vpxor ymm1, ymm1, ymmword ptr [rbp - 192]
	vmovdqu ymmword ptr [rbp - 496], ymm0
	vmovdqu ymmword ptr [rbp - 464], ymm1
	vmovaps ymm1, ymmword ptr [rip + block_ae98e0]
	vmovups ymmword ptr [rbp - 328], ymm1
	vzeroupper
	call update_sha256
	mov edx, 32
	mov rdi, r13
	mov rsi, rbx
	call update_sha256
	mov rdi, r13
	lea rsi, [rbp - 372]
	call finish_sha256
	movabs rax, 188978561153
	lea rdi, [rip + data_35541f8]
	mov qword ptr [rbp - 336], rax
	call qword ptr [rip + pthread_mutex_lock_ptr]
	xor ebx, ebx
.L72fa1:
	cmp rbx, 8
	jge .L72fcf
	mov edi, dword ptr [rbp - 44]
	mov edx, 8
	lea rsi, [rbp + rbx - 336]
	xor ecx, ecx
	sub rdx, rbx
	call qword ptr [rip + send_ptr]
	add rbx, rax
	test rax, rax
	jg .L72fa1
	jmp .L730bf
.L72fcf:
	xor ebx, ebx
.L72fd1:
	cmp rbx, 44
	jge .L730aa
	mov edi, dword ptr [rbp - 44]
	mov edx, 44
	lea rsi, [rbp + rbx - 384]
	xor ecx, ecx
	sub rdx, rbx
	call qword ptr [rip + send_ptr]
	add rbx, rax
	test rax, rax
	jg .L72fd1
	jmp .L730bf
.L73003:
	lea rdi, [rip + web_render_lock]
	mov ebx, eax
	call qword ptr [rip + pthread_mutex_lock_ptr]
	lea rdi, [rip + web_render_lock]
	mov dword ptr [rip + web_browser_int_3554228], ebx
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	inc qword ptr [rip + web_render_message_count]
	mov ebx, dword ptr [rbp - 44]
	jmp .L72875
.L73034:
	lea rbx, [rip + web_render_lock]
	mov rdi, rbx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov eax, dword ptr [rbp - 104]
	mov rdi, rbx
	mov dword ptr [rip + web_browser_int_3554228], eax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	inc qword ptr [rip + web_render_message_count]
	cmp dword ptr [rbp - 100], 0
	je .L72e59
	lea rdi, [rip + data_35541f8]
	mov qword ptr [rbp - 336], 135
	call qword ptr [rip + pthread_mutex_lock_ptr]
	xor ebx, ebx
.L73081:
	cmp rbx, 7
	jg .L730aa
	mov edi, dword ptr [rbp - 44]
	mov edx, 8
	lea rsi, [rbp + rbx - 336]
	xor ecx, ecx
	sub rdx, rbx
	call qword ptr [rip + send_ptr]
	add rbx, rax
	test rax, rax
	jg .L73081
.L730aa:
	lea rdi, [rip + data_35541f8]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov ebx, dword ptr [rbp - 44]
	jmp .L72875
.L730bf:
	lea rdi, [rip + data_35541f8]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	jmp .L730da
.L730ce:
	lea rdi, [rip + aWebrenderBadFr]
	call log_line
.L730da:
	mov ebx, dword ptr [rbp - 44]
.L730dd:
	mov edi, ebx
	mov dword ptr [rip + web_render_socket], 4294967295
	call qword ptr [rip + close_ptr]
	cmp dword ptr [rip + is_web_render_connected], 0
	je .L7311a
	mov rdx, qword ptr [rip + web_browser_long_3554840]
	mov rsi, qword ptr [rip + web_render_message_count]
	lea rdi, [rip + aWebrenderDisco]
	xor eax, eax
	shr rdx, 10
	call log_printf
	jmp .L73124
.L7311a:
	mov dword ptr [rip + web_render_ready_state], 1
.L73124:
	mov edi, 4
	mov rsi, r13
	mov dword ptr [rip + is_web_render_connected], 0
	call r14
	mov rdx, r15
	imul rax, qword ptr [rbp - 336], 1000
	mulx rcx, rcx, qword ptr [rbp - 328]
	shr rcx, 18
	cmp dword ptr [rip + is_web_render_idle], 0
	mov dword ptr [rbp - 64], 0
	lea rdx, [rcx + rax + 2000]
	lea rbx, [rcx + rax + 60000]
	cmove rbx, rdx
	jmp .L7253f
.L7317b:
	lea rdi, [rip + aWebrenderMessa]
	mov esi, edx
	xor eax, eax
	call log_printf
	jmp .L730dd
.L73190:
	lea rdi, [rip + aWebrenderNotAW]
	xor eax, eax
	call log_printf
	jmp .L730dd
.L731a3:
	mov rdi, qword ptr [rbp - 56]
	call qword ptr [rip + free_ptr]
	xor eax, eax
	add rsp, 488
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
	.size run_web_render_thread, . - run_web_render_thread
.endif

// Sends a typed, length prefixed message to the render server.
.ifndef FROM_C_send_web_render_message
	.section .text.send_web_render_message,"ax",@progbits
	.globl send_web_render_message
	.type send_web_render_message,@function
send_web_render_message:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov dword ptr [rbp - 48], esi
	mov dword ptr [rbp - 44], ecx
	test edi, edi
	js .L73235
	mov r14d, edi
	lea rdi, [rip + data_35541f8]
	mov r15d, ecx
	mov rbx, rdx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov r12, qword ptr [rip + send_ptr]
	xor r13d, r13d
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L73210:
	cmp r13, 7
	jg .L7323d
	mov edx, 8
	lea rsi, [rbp + r13 - 48]
	mov edi, r14d
	xor ecx, ecx
	sub rdx, r13
	call r12
	add r13, rax
	test rax, rax
	jg .L73210
	jmp .L7326e
.L73235:
	mov r15d, 4294967295
	jmp .L73281
.L7323d:
	mov r13d, r15d
	xor r15d, r15d
	add r13, rbx
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L73250:
	cmp rbx, r13
	jae .L73274
	mov rdx, r13
	mov edi, r14d
	mov rsi, rbx
	xor ecx, ecx
	sub rdx, rbx
	call r12
	add rbx, rax
	test rax, rax
	jg .L73250
.L7326e:
	mov r15d, 4294967295
.L73274:
	lea rdi, [rip + data_35541f8]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
.L73281:
	mov eax, r15d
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
	int3
	.size send_web_render_message, . - send_web_render_message
.endif

// Writes data into the game in pieces that stay inside 4 KB pages.
.ifndef FROM_C_write_web_pixels_paged
	.section .text.write_web_pixels_paged,"ax",@progbits
	.globl write_web_pixels_paged
	.type write_web_pixels_paged,@function
write_web_pixels_paged:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, edx
	mov r14, rsi
	mov r15, rdi
	jmp .L732e4
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L732c0:
	mov edi, dword ptr [rip + pid]
	mov rsi, r15
	mov rdx, r14
	mov ecx, r12d
	call write_game_memory
.L732d4:
	mov ecx, r12d
	sub ebx, r12d
	add r15, rcx
	add r14, rcx
	test eax, eax
	jne .L73322
.L732e4:
	test ebx, ebx
	je .L7331e
	mov eax, r15d
	mov r12d, 4096
	and eax, 4095
	sub r12d, eax
	cmp r12d, ebx
	cmovae r12d, ebx
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L732c0
	mov rdi, r15
	mov rsi, r14
	mov edx, r12d
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L732d4
.L7331e:
	xor eax, eax
	jmp .L73327
.L73322:
	mov eax, 4294967295
.L73327:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size write_web_pixels_paged, . - write_web_pixels_paged
.endif

// Receives an exact number of bytes from the render server, keeping it alive.
.ifndef FROM_C_receive_web_render_bytes
	.section .text.receive_web_render_bytes,"ax",@progbits
	.globl receive_web_render_bytes
	.type receive_web_render_bytes,@function
receive_web_render_bytes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 80], rcx
	test edx, edx
	je .L734d3
	mov rbx, qword ptr [rip + recv_ptr]
	mov r15, qword ptr [rip + __error_ptr]
	mov r14d, edx
	mov r12, rsi
	mov dword ptr [rbp - 44], edi
	jmp .L733b4
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L73370:
	mov edi, 4
	lea rsi, [rbp - 72]
	add r12, rax
	sub r14d, eax
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 72], 1000
	mulx rcx, rcx, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 80]
	shr rcx, 18
	add rcx, rax
	mov qword ptr [rdx], rcx
	test r14d, r14d
	je .L734d3
.L733b4:
	mov edi, dword ptr [rbp - 44]
	mov edx, r14d
	mov rsi, r12
	xor ecx, ecx
	call rbx
	test rax, rax
	jg .L73370
	mov r13d, 4294967295
	mov qword ptr [rbp - 56], r12
	jns .L734d6
	mov r12, r15
	call r12
	cmp dword ptr [rax], 35
	je .L733f5
	call r15
	cmp dword ptr [rax], 35
	je .L733f5
	call r15
	cmp dword ptr [rax], 4
	jne .L734d6
.L733f5:
	cmp dword ptr [rip + is_web_render_running], 0
	je .L734d6
	mov edi, 4
	lea rsi, [rbp - 72]
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rcx, qword ptr [rbp - 72], 1000
	mulx rax, rax, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 80]
	shr rax, 18
	add rax, rcx
	mov rcx, rax
	sub rcx, qword ptr [rdx]
	cmp rcx, 44999
	ja .L734d6
	cmp rcx, 15000
	jb .L734c3
	mov rcx, rax
	sub rcx, qword ptr [rip + web_browser_long_445ed60]
	cmp rcx, 15000
	jb .L734c3
	lea rdi, [rip + data_35541f8]
	mov qword ptr [rip + web_browser_long_445ed60], rax
	mov qword ptr [rbp - 72], 136
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov r15d, dword ptr [rbp - 44]
	xor r13d, r13d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L73490:
	cmp r13, 7
	jg .L734b6
	mov edx, 8
	lea rsi, [rbp + r13 - 72]
	mov edi, r15d
	xor ecx, ecx
	sub rdx, r13
	call qword ptr [rip + send_ptr]
	add r13, rax
	test rax, rax
	jg .L73490
.L734b6:
	lea rdi, [rip + data_35541f8]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
.L734c3:
	mov r15, r12
	mov r12, qword ptr [rbp - 56]
	test r14d, r14d
	jne .L733b4
.L734d3:
	xor r13d, r13d
.L734d6:
	mov eax, r13d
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
	.size receive_web_render_bytes, . - receive_web_render_bytes
.endif

// Serves the menu's web view mailbox and writes page frames to its framebuffer block.
.ifndef FROM_C_service_web_browser_918c0
	.section .text.service_web_browser_918c0,"ax",@progbits
	.globl service_web_browser_918c0
	.type service_web_browser_918c0,@function
service_web_browser_918c0:
	cmp dword ptr [rip + is_web_render_configured_v1003], 0
	je .L9193d
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1704
	mov rbx, rdi
	lea rsi, [rbp - 1744]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	imul r15, qword ptr [rbp - 1744], 1000
	movabs rdx, 4835703278458516699
	add rbx, 65392
	mulx r14, r14, qword ptr [rbp - 1736]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L91940
	lea rsi, [rbp - 80]
	mov rdi, rbx
	mov edx, 16
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .L919c1
	jmp .L9195b
.L9193d:
	xor eax, eax
	ret
.L91940:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 80]
	mov rsi, rbx
	mov ecx, 16
	call read_game_memory_81670
	test eax, eax
	jne .L919c1
.L9195b:
	xor eax, eax
	cmp dword ptr [rbp - 80], 826426952
	jne .L919c6
	mov rcx, qword ptr [rbp - 72]
	cmp rcx, 65536
	jb .L919c6
	mov edx, ecx
	and edx, 4095
	jne .L919c6
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .L9199e
	mov rdi, rcx
	lea rsi, [rip + web_menu_box_v1003]
	mov edx, 64
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .L919b8
.L9199e:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, rcx
	lea rdx, [rip + web_menu_box_v1003]
	mov ecx, 64
	call read_game_memory_81670
.L919b8:
	test eax, eax
	mov eax, 0
	je .L919d8
.L919c1:
	mov eax, 4294967295
.L919c6:
	add rsp, 1704
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L919d8:
	mov ecx, 1128416855
	mov edx, dword ptr [rip + web_browser_int_5234644]
	xor ecx, dword ptr [rip + web_menu_box_v1003]
	xor edx, 1
	or edx, ecx
	mov ecx, dword ptr [rip + web_browser_int_5234648]
	xor ecx, 1048576
	or ecx, edx
	mov ecx, dword ptr [rip + web_browser_int_5234650]
	movzx edx, word ptr [rip + web_view_size_v1003]
	setne sil
	cmp ecx, 1040385
	setae dil
	cmp dx, 64
	setb r8b
	or r8b, dil
	or r8b, sil
	movzx esi, word ptr [rip + web_browser_data_523464e]
	cmp si, 64
	setb dil
	cmp dx, 2049
	setae r9b
	or r9b, dil
	cmp si, 2049
	setae dil
	or dil, r9b
	or dil, r8b
	jne .L919c6
	movzx edx, dx
	movzx esi, si
	imul esi, edx
	shl esi, 2
	cmp esi, ecx
	ja .L919c6
	mov rdi, qword ptr [rbp - 72]
	cmp rdi, qword ptr [rip + web_render_game_box_v1003]
	jne .L91b93
.L91a7a:
	shr r14, 18
	add r14, r15
	cmp dword ptr [rip + web_browser_int_5234654], 0
	je .L91cba
	cmp dword ptr [rip + web_render_thread_state_v1003], 0
	lea rax, [r14 + 1000]
	mov qword ptr [rip + next_service_at_v1003], rax
	jne .L91cc7
	mov edi, 1
	mov esi, 1040384
	call qword ptr [rip + calloc_ptr]
	mov edi, 1040384
	mov qword ptr [rip + data_35e75b8], rax
	call qword ptr [rip + malloc_ptr]
	vmovd xmm0, dword ptr [rip + web_view_size_v1003]
	lea rbx, [rbp - 1744]
	mov qword ptr [rip + data_35e75c0], rax
	mov rdi, rbx
	vpmovzxwd xmm0, xmm0
	vmovq qword ptr [rip + web_browser_data_35e75b0], xmm0
	mov dword ptr [rip + is_web_render_running_v1003], 1
	call qword ptr [rip + pthread_attr_init_ptr]
	mov esi, 262144
	mov rdi, rbx
	call qword ptr [rip + pthread_attr_setstacksize_ptr]
	xor ecx, ecx
	cmp qword ptr [rip + data_35e75b8], 0
	je .L91b49
	cmp qword ptr [rip + data_35e75c0], 0
	je .L91b49
	lea rdi, [rip + long_35e7578]
	lea rdx, [rip + webrender_client_thread]
	lea rsi, [rbp - 1744]
	xor ecx, ecx
	call qword ptr [rip + pthread_create_ptr]
	xor ecx, ecx
	test eax, eax
	sete cl
.L91b49:
	lea rdi, [rbp - 1744]
	mov dword ptr [rip + web_render_thread_state_v1003], ecx
	call qword ptr [rip + pthread_attr_destroy_ptr]
	cmp dword ptr [rip + web_render_thread_state_v1003], 0
	jne .L91cc7
	lea rdi, [rip + aWebrenderWorke]
	call log_line_7ede0
	mov dword ptr [rip + is_web_render_configured_v1003], 0
	mov dword ptr [rip + web_render_published_state_v1003], 3
	call publish_webrender_status
	jmp .L919c6
.L91b93:
	add rdi, 4096
	lea rsi, [rbp - 1744]
	mov edx, 1644
	call read_menu_memory_908c0
	test eax, eax
	jne .L919c1
	lea rdi, [rip + web_render_status_block_v1003]
	mov edx, 1644
	xor esi, esi
	xor ebx, ebx
	call qword ptr [rip + memset_ptr]
	mov eax, dword ptr [rbp - 1720]
	mov ecx, dword ptr [rbp - 1728]
	vmovups xmm1, xmmword ptr [rip + web_browser_block_a9ce83]
	inc eax
	inc ecx
	and eax, -2
	cmp dword ptr [rbp - 1744], 1396852311
	cmovne eax, ebx
	cmovne ecx, ebx
	mov dword ptr [rip + web_render_request_count_v1003], eax
	mov eax, 4
	vmovd xmm0, eax
	mov eax, 1
	vpinsrd xmm0, xmm0, eax, 1
	mov rax, qword ptr [rbp - 72]
	vpinsrd xmm0, xmm0, ecx, 2
	vpinsrd xmm0, xmm0, dword ptr [rip + web_menu_request_number_v1003], 3
	vmovdqu xmmword ptr [rip + web_browser_data_35e7c20], xmm0
	mov dword ptr [rip + web_render_send_reset_v1003], 0
	vmovups xmmword ptr [rip + web_browser_block_35e8264], xmm1
	mov word ptr [rip + web_browser_short_35e8274], 41
	mov qword ptr [rip + web_render_game_box_v1003], rax
	call publish_webrender_status
	test eax, eax
	jne .L919c1
	mov edi, 4096
	add rdi, qword ptr [rip + web_render_game_box_v1003]
	movabs rbx, 5691819607
	lea rsi, [rbp - 88]
	mov edx, 8
	mov qword ptr [rbp - 88], rbx
	call write_menu_memory_947c0
	test eax, eax
	jne .L919c1
	mov qword ptr [rip + web_render_status_block_v1003], rbx
	movzx edx, word ptr [rip + web_view_size_v1003]
	movzx ecx, word ptr [rip + web_browser_data_523464e]
	lea rdi, [rip + aWebrenderFrame]
	xor eax, eax
	mov rsi, qword ptr [rip + web_render_game_box_v1003]
	call log_printf_7eef0
	xor eax, eax
	jmp .L91a7a
.L91cba:
	cmp dword ptr [rip + web_render_thread_state_v1003], 0
	je .L919c6
.L91cc7:
	mov dword ptr [rip + web_browser_int_35e7588], 1
	movzx eax, word ptr [rip + web_view_size_v1003]
	cmp dword ptr [rip + web_browser_data_35e75b0], eax
	jne .L91cef
	movzx eax, word ptr [rip + web_browser_data_523464e]
	cmp dword ptr [rip + web_browser_data_35e75b4], eax
	je .L91d46
.L91cef:
	lea rbx, [rip + web_render_lock_v1003]
	mov rdi, rbx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	vmovd xmm0, dword ptr [rip + web_view_size_v1003]
	mov rdi, rbx
	vpmovzxwd xmm0, xmm0
	vmovq qword ptr [rip + web_browser_data_35e75b0], xmm0
	mov dword ptr [rip + web_render_frame_counter_v1003], 0
	mov dword ptr [rip + web_render_update_count_v1003], 0
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov edi, dword ptr [rip + web_render_socket_v1003]
	test edi, edi
	js .L91d46
	mov esi, 2
	call qword ptr [rip + shutdown_ptr]
.L91d46:
	xor r12d, r12d
	mov eax, dword ptr [rip + web_menu_request_number_v1003]
	cmp eax, dword ptr [rip + web_render_last_request_v1003]
	je .L91ee3
	mov rdi, qword ptr [rbp - 72]
	lea rbx, [rip + web_menu_box_v1003]
	mov edx, 3136
	mov rsi, rbx
	call read_menu_memory_908c0
	test eax, eax
	jne .L919c1
	mov edx, dword ptr [rip + web_menu_request_number_v1003]
	mov r15d, dword ptr [rip + web_render_last_request_v1003]
	mov eax, edx
	sub eax, r15d
	cmp eax, 129
	jb .L91da8
	lea r15d, [rdx - 128]
	mov byte ptr [rip + web_browser_byte_523527f], 0
	mov dword ptr [rip + web_render_last_request_v1003], r15d
	jmp .L91e13
.L91da8:
	mov r12d, 1
	mov byte ptr [rip + web_browser_byte_523527f], 0
	cmp edx, r15d
	jne .L91e13
	jmp .L91ee3
.L91dbf:
	cmp dword ptr [rip + is_web_render_connected_v1003], 0
	mov r12d, 16
	je .L91ea3
.L91dd2:
	mov edi, dword ptr [rip + web_render_socket_v1003]
	mov esi, 131
	lea rdx, [rbp - 1744]
	mov ecx, r12d
	call send_webrender_message
	mov r15d, dword ptr [rip + web_render_last_request_v1003]
	mov edx, dword ptr [rip + web_menu_request_number_v1003]
.L91df9:
	lea rbx, [rip + web_menu_box_v1003]
.L91e00:
	inc r15d
	mov dword ptr [rip + web_render_last_request_v1003], r15d
	cmp r15d, edx
	je .L91edd
.L91e13:
	mov eax, r15d
	and eax, 127
	shl eax, 4
	movzx r13d, byte ptr [rax + rbx + 64]
	lea ecx, [r13 - 8]
	cmp cl, -7
	jb .L91e00
	lea rbx, [rax + rbx + 64]
	vmovdqu xmm0, xmmword ptr [rbx]
	vmovdqa xmmword ptr [rbp - 1744], xmm0
	cmp r13d, 6
	je .L91e59
	mov r12d, 16
	cmp r13d, 7
	jne .L91e8c
	cmp word ptr [rbx + 2], 1
	jne .L91dbf
.L91e59:
	lea rdi, [rip + web_input_string_v1003]
	mov qword ptr [rbp - 64], rdx
	call qword ptr [rip + strlen_ptr]
	mov r12, rax
	lea rdi, [rbp - 1728]
	lea rsi, [rip + web_input_string_v1003]
	mov edx, r12d
	call qword ptr [rip + memcpy_ptr]
	mov rdx, qword ptr [rbp - 64]
	add r12d, 16
.L91e8c:
	cmp dword ptr [rip + is_web_render_connected_v1003], 0
	jne .L91dd2
	cmp r13d, 7
	jne .L91df9
.L91ea3:
	vmovdqu xmm0, xmmword ptr [rbx]
	mov rbx, rdx
	mov edx, 1024
	lea rdi, [rip + web_render_input_text_v1003]
	lea rsi, [rip + web_input_string_v1003]
	vmovdqu xmmword ptr [rip + web_render_input_event_v1003], xmm0
	call qword ptr [rip + memcpy_ptr]
	mov rdx, rbx
	mov dword ptr [rip + is_web_render_input_pending_v1003], 1
	jmp .L91df9
.L91edd:
	mov r12d, 1
.L91ee3:
	cmp dword ptr [rip + is_web_render_connected_v1003], 0
	je .L91f5d
	cmp dword ptr [rip + is_web_render_input_pending_v1003], 0
	je .L91f5d
	xor ebx, ebx
	cmp word ptr [rip + web_browser_data_35e8292], 1
	jne .L91f11
	lea rdi, [rip + web_render_input_text_v1003]
	call qword ptr [rip + strlen_ptr]
	mov rbx, rax
.L91f11:
	vmovdqu xmm0, xmmword ptr [rip + web_render_input_event_v1003]
	lea rdi, [rbp - 1728]
	mov edx, ebx
	lea rsi, [rip + web_render_input_text_v1003]
	vmovdqa xmmword ptr [rbp - 1744], xmm0
	call qword ptr [rip + memcpy_ptr]
	mov dword ptr [rip + is_web_render_input_pending_v1003], 0
	add ebx, 16
	lea rdx, [rbp - 1744]
	mov esi, 131
	mov edi, dword ptr [rip + web_render_socket_v1003]
	mov ecx, ebx
	call send_webrender_message
.L91f5d:
	lea rdi, [rip + web_render_lock_v1003]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	cmp dword ptr [rip + has_web_render_update_v1003], 0
	je .L920b8
	mov dword ptr [rip + has_web_render_update_v1003], 0
	lea rdi, [rip + web_browser_data_35e7c64]
	lea rsi, [rip + web_browser_data_35e75ec]
	mov edx, 1024
	vmovups xmm0, xmmword ptr [rip + web_render_server_info_v1003]
	vandps xmm0, xmm0, xmmword ptr [rip + web_browser_block_ab7480]
	vmovups xmmword ptr [rip + web_render_info_masked_v1003], xmm0
	call qword ptr [rip + memcpy_ptr]
	vmovups ymm0, ymmword ptr [rip + web_browser_block_35e79ec]
	mov r12d, 1
	vmovups ymmword ptr [rip + web_browser_block_35e8064], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_35e7a0c]
	vmovups ymmword ptr [rip + web_browser_block_35e8084], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_35e7a2c]
	vmovups ymmword ptr [rip + web_browser_block_35e80a4], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_35e7a4c]
	vmovups ymmword ptr [rip + web_browser_block_35e80c4], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_35e7a6c]
	vmovups ymmword ptr [rip + web_browser_block_35e80e4], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_35e7a8c]
	vmovups ymmword ptr [rip + web_browser_block_35e8104], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_35e7aac]
	vmovups ymmword ptr [rip + web_browser_block_35e8124], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_35e7acc]
	vmovups ymmword ptr [rip + web_browser_block_35e8144], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_35e7aec]
	vmovups ymmword ptr [rip + web_browser_block_35e8164], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_35e7b0c]
	vmovups ymmword ptr [rip + web_browser_block_35e8184], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_35e7b2c]
	vmovups ymmword ptr [rip + web_browser_block_35e81a4], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_35e7b4c]
	vmovups ymmword ptr [rip + web_browser_block_35e81c4], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_35e7b6c]
	vmovups ymmword ptr [rip + web_browser_block_35e81e4], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_35e7b8c]
	vmovups ymmword ptr [rip + web_browser_block_35e8204], ymm0
	vmovups ymm0, ymmword ptr [rip + web_browser_block_35e7bac]
	vmovups ymmword ptr [rip + web_browser_block_35e8224], ymm0
	vmovdqu ymm0, ymmword ptr [rip + web_browser_block_35e7bcc]
	vmovdqu ymmword ptr [rip + web_browser_block_35e8244], ymm0
.L920b8:
	mov eax, dword ptr [rip + web_browser_data_35e75b0]
	mov r15d, dword ptr [rip + web_render_update_count_v1003]
	mov r13d, dword ptr [rip + web_render_frame_counter_v1003]
	mov dword ptr [rbp - 64], r12d
	xor r12d, r12d
	shl eax, 2
	mov dword ptr [rbp - 56], eax
	mov eax, r15d
	sub eax, r13d
	jle .L9217f
	mov ecx, dword ptr [rip + web_browser_int_5234658]
	cmp ecx, dword ptr [rip + web_render_request_count_v1003]
	je .L92120
	mov rcx, r14
	sub rcx, qword ptr [rip + web_browser_long_35e7c08]
	mov ebx, 0
	mov dword ptr [rbp - 52], 0
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 44], 0
	cmp rcx, 250
	jb .L92196
.L92120:
	mov ecx, dword ptr [rip + web_render_frame_width_v1003]
	mov edx, dword ptr [rip + web_browser_int_35e75d8]
	mov edi, dword ptr [rip + web_browser_int_35e75d0]
	movsxd rsi, r13d
	mov dword ptr [rbp - 52], ecx
	mov ecx, dword ptr [rbp - 56]
	mov dword ptr [rbp - 44], edx
	movsxd rdx, eax
	mov dword ptr [rbp - 48], edi
	mov rdi, qword ptr [rip + data_35e75c0]
	imul rsi, rcx
	add rsi, qword ptr [rip + data_35e75b8]
	imul rdx, rcx
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov r12d, r13d
	mov ebx, r15d
	mov dword ptr [rip + web_render_update_count_v1003], 0
	mov dword ptr [rip + web_render_frame_counter_v1003], 0
	jmp .L92196
.L9217f:
	xor ebx, ebx
	mov dword ptr [rbp - 52], 0
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 44], 0
.L92196:
	lea rdi, [rip + web_render_lock_v1003]
	vzeroupper
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	cmp dword ptr [rip + is_web_render_connected_v1003], 0
	je .L921bc
	mov eax, dword ptr [rip + web_render_send_reset_v1003]
	mov ecx, 2
	jmp .L921c7
.L921bc:
	mov eax, dword ptr [rip + web_render_ready_state_v1003]
	mov ecx, 3
.L921c7:
	test eax, eax
	mov eax, 1
	mov r15d, dword ptr [rbp - 64]
	cmovne eax, ecx
	cmp dword ptr [rip + is_web_render_connected_v1003], 0
	je .L921f7
	mov ecx, dword ptr [rip + web_browser_data_35e7c50]
.L921e4:
	cmp dword ptr [rip + is_web_render_connected_v1003], 0
	je .L9221a
	cmp eax, dword ptr [rip + web_render_published_state_v1003]
	je .L9222c
	jmp .L92234
.L921f7:
	cmp dword ptr [rip + web_render_ready_state_v1003], 0
	je .L92458
	cmp dword ptr [rip + is_web_render_idle_v1003], 0
	mov ecx, 4294967293
	jne .L921e4
	mov ecx, dword ptr [rip + web_render_status_code_v1003]
	jmp .L921e4
.L9221a:
	mov dword ptr [rip + web_render_send_reset_v1003], 0
	cmp eax, dword ptr [rip + web_render_published_state_v1003]
	jne .L92234
.L9222c:
	cmp ecx, dword ptr [rip + web_browser_data_35e7c50]
	je .L92246
.L92234:
	mov r15d, 1
	mov dword ptr [rip + web_render_published_state_v1003], eax
	mov dword ptr [rip + web_browser_data_35e7c50], ecx
.L92246:
	sub ebx, r12d
	jle .L923a8
	inc dword ptr [rip + web_render_request_count_v1003]
	mov edi, 4120
	lea rsi, [rip + web_render_request_count_v1003]
	mov edx, 4
	add rdi, qword ptr [rip + web_render_game_box_v1003]
	call write_menu_memory_947c0
	test eax, eax
	jne .L919c1
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rip + web_menu_box_v1003]
	mov edx, 4
	call read_menu_memory_908c0
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .L919c6
	cmp dword ptr [rip + web_menu_box_v1003], 1128416855
	jne .L919c6
	mov r15d, dword ptr [rbp - 56]
	movsxd rcx, r12d
	mov rax, qword ptr [rip + web_render_game_box_v1003]
	mov rsi, qword ptr [rip + data_35e75c0]
	mov edx, r15d
	imul rdx, rcx
	lea rdi, [rdx + rax + 8192]
	mov edx, ebx
	imul edx, r15d
	call write_game_memory_paged_dfe60
	test eax, eax
	jne .L919c1
	vmovq xmm0, qword ptr [rip + web_browser_data_35e75b0]
	mov eax, dword ptr [rbp - 52]
	mov ecx, dword ptr [rbp - 48]
	sub ecx, eax
	vpshuflw xmm0, xmm0, 232
	vmovd dword ptr [rip + web_browser_int_35e7c34], xmm0
	mov dword ptr [rip + web_browser_int_35e7c38], r15d
	mov word ptr [rip + web_browser_short_35e7c3c], ax
	mov word ptr [rip + web_browser_short_35e7c3e], r12w
	mov word ptr [rip + web_browser_short_35e7c40], cx
	mov word ptr [rip + web_browser_short_35e7c42], bx
	cmp dword ptr [rip + web_render_send_reset_v1003], 0
	jne .L92349
	cmp dword ptr [rip + is_web_render_connected_v1003], 0
	je .L92349
	mov dword ptr [rip + web_render_send_reset_v1003], 1
	mov dword ptr [rip + web_render_published_state_v1003], 2
.L92349:
	inc dword ptr [rip + web_render_state_serial_v1003]
	mov qword ptr [rip + web_render_page_address_v1003], r14
	call publish_webrender_status
	test eax, eax
	jne .L919c1
	inc dword ptr [rip + web_render_request_count_v1003]
	mov edi, 4120
	lea rsi, [rip + web_render_request_count_v1003]
	mov edx, 4
	add rdi, qword ptr [rip + web_render_game_box_v1003]
	call write_menu_memory_947c0
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L919c6
	mov eax, dword ptr [rbp - 44]
	xor r15d, r15d
	mov qword ptr [rip + web_browser_long_35e7c08], r14
	mov dword ptr [rip + web_render_wanted_setting_v1003], eax
.L923a8:
	cmp dword ptr [rip + web_browser_int_5234654], 0
	je .L923f4
	cmp dword ptr [rip + is_web_render_connected_v1003], 0
	je .L923f4
	mov eax, dword ptr [rip + web_browser_int_35e8288]
	cmp eax, dword ptr [rip + web_render_wanted_setting_v1003]
	je .L923f4
	mov edi, dword ptr [rip + web_render_socket_v1003]
	lea rdx, [rip + web_render_wanted_setting_v1003]
	mov esi, 130
	mov ecx, 4
	call send_webrender_message
	test eax, eax
	jne .L923f4
	mov eax, dword ptr [rip + web_render_wanted_setting_v1003]
	mov dword ptr [rip + web_browser_int_35e8288], eax
.L923f4:
	test r15d, r15d
	je .L92410
	inc dword ptr [rip + web_render_state_serial_v1003]
	mov qword ptr [rip + web_render_page_address_v1003], r14
	call publish_webrender_status
	jmp .L919c6
.L92410:
	mov rcx, r14
	sub rcx, qword ptr [rip + web_render_page_address_v1003]
	xor eax, eax
	cmp rcx, 200
	jb .L919c6
	inc dword ptr [rip + web_render_state_serial_v1003]
	mov qword ptr [rip + web_render_page_address_v1003], r14
	mov edi, 4112
	lea rsi, [rip + web_render_state_serial_v1003]
	mov edx, 4
	add rdi, qword ptr [rip + web_render_game_box_v1003]
	call write_menu_memory_947c0
	jmp .L919c6
.L92458:
	xor ecx, ecx
	jmp .L921e4
	int3
	.size service_web_browser_918c0, . - service_web_browser_918c0
.endif

// Cancels and joins the web fetch thread.
.ifndef FROM_C_stop_web_fetch_thread_924a0
	.section .text.stop_web_fetch_thread_924a0,"ax",@progbits
	.globl stop_web_fetch_thread_924a0
	.type stop_web_fetch_thread_924a0,@function
stop_web_fetch_thread_924a0:
	cmp dword ptr [rip + is_web_fetch_started_v1003], 0
	je .L924f2
	push rbp
	mov rbp, rsp
	mov dword ptr [rip + is_web_fetch_cancelled_v1003], 1
	mov edi, dword ptr [rip + web_fetch_connection_id_v1003]
	mov rax, qword ptr [rip + data_4df0b68]
	test edi, edi
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L924d8
	call rax
.L924d8:
	mov rdi, qword ptr [rip + long_4df0670]
	xor esi, esi
	call qword ptr [rip + pthread_join_ptr]
	mov dword ptr [rip + is_web_fetch_started_v1003], 0
	pop rbp
.L924f2:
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
	.size stop_web_fetch_thread_924a0, . - stop_web_fetch_thread_924a0
.endif

// Starts the thread that loads a web page.
.ifndef FROM_C_start_web_fetch_thread_b0010
	.section .text.start_web_fetch_thread_b0010,"ax",@progbits
	.globl start_web_fetch_thread_b0010
	.type start_web_fetch_thread_b0010,@function
start_web_fetch_thread_b0010:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	lea rbx, [rbp - 24]
	mov rdi, rbx
	call qword ptr [rip + pthread_attr_init_ptr]
	mov esi, 1048576
	mov rdi, rbx
	call qword ptr [rip + pthread_attr_setstacksize_ptr]
	lea rdi, [rip + long_4df0670]
	lea rdx, [rip + web_fetch_thread_b0240]
	mov rsi, rbx
	xor ecx, ecx
	mov dword ptr [rip + is_web_fetch_done_v1003], 0
	mov dword ptr [rip + is_web_fetch_started_v1003], 1
	mov dword ptr [rip + is_web_fetch_cancelled_v1003], 0
	call qword ptr [rip + pthread_create_ptr]
	mov rdi, rbx
	mov r14d, eax
	call qword ptr [rip + pthread_attr_destroy_ptr]
	test r14d, r14d
	je .Lb0088
	mov dword ptr [rip + is_web_fetch_started_v1003], 0
.Lb0088:
	mov eax, r14d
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
	.size start_web_fetch_thread_b0010, . - start_web_fetch_thread_b0010
.endif

// Unsure: writes result values of a web request back to the menu.
.ifndef FROM_C_publish_web_result_b0140
	.section .text.publish_web_result_b0140,"ax",@progbits
	.globl publish_web_result_b0140
	.type publish_web_result_b0140,@function
publish_web_result_b0140:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov rbx, rdi
	lea rax, [rdi + 28]
	mov dword ptr [rbp - 28], esi
	mov dword ptr [rbp - 24], edx
	mov dword ptr [rbp - 20], ecx
	je .Lb017c
	lea rsi, [rbp - 20]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .Lb0193
.Lb017c:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 20]
	mov rsi, rax
	mov ecx, 4
	call write_game_memory_83b50
.Lb0193:
	mov r14d, 4294967295
	test eax, eax
	jne .Lb0226
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	lea rax, [rbx + 32]
	je .Lb01ca
	lea rsi, [rbp - 24]
	mov rdi, rax
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	test eax, eax
	jne .Lb0226
	jmp .Lb01e5
.Lb01ca:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 24]
	mov rsi, rax
	mov ecx, 4
	call write_game_memory_83b50
	test eax, eax
	jne .Lb0226
.Lb01e5:
	add rbx, 12
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Lb020a
	lea rsi, [rbp - 28]
	mov rdi, rbx
	mov edx, 4
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .Lb0221
.Lb020a:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 28]
	mov rsi, rbx
	mov ecx, 4
	call write_game_memory_83b50
.Lb0221:
	neg eax
	sbb r14d, r14d
.Lb0226:
	mov eax, r14d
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
	.size publish_web_result_b0140, . - publish_web_result_b0140
.endif

// Loads the requested page or runs probe addresses and logs the results.
.ifndef FROM_C_web_fetch_thread_b0240
	.section .text.web_fetch_thread_b0240,"ax",@progbits
	.globl web_fetch_thread_b0240
	.type web_fetch_thread_b0240,@function
web_fetch_thread_b0240:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov dword ptr [rip + web_fetch_system_error_v1003], 0
	cmp dword ptr [rip + data_4df0694], 0
	je .Lb02fc
	cmp byte ptr [rip + web_request_url_v1003], 0
	je .Lb031a
	mov r12, qword ptr [rip + strcspn_ptr]
	lea r15, [rip + web_request_url_v1003]
	lea rbx, [rip + text_a9ccba]
	lea r14, [rip + aWebProbeSSDSys]
	jmp .Lb02d8
.Lb0290:
	mov esi, dword ptr [rip + web_request_type_v1003]
	mov edx, dword ptr [rip + web_request_limits_v1003]
	mov rdi, r15
	call load_web_page_b0340
	mov r8d, dword ptr [rip + web_fetch_system_error_v1003]
	test eax, eax
	lea rdx, [rip + aError_1]
	lea rcx, [rip + aOk]
	mov rdi, r14
	mov rsi, r15
	cmove rdx, rcx
	mov ecx, eax
	xor eax, eax
	call log_printf_7eef0
.Lb02ce:
	cmp byte ptr [r13], 0
	mov r15, r13
	je .Lb031a
.Lb02d8:
	mov rdi, r15
	mov rsi, rbx
	call r12
	cmp byte ptr [r15 + rax], 0
	lea r13, [r15 + rax]
	je .Lb0290
	mov byte ptr [r13], 0
	inc r13
	cmp byte ptr [r15], 0
	jne .Lb0290
	jmp .Lb02ce
.Lb02fc:
	mov esi, dword ptr [rip + web_request_type_v1003]
	mov edx, dword ptr [rip + web_request_limits_v1003]
	lea rdi, [rip + web_request_url_v1003]
	call load_web_page_b0340
	mov dword ptr [rip + web_fetch_result_v1003], eax
.Lb031a:
	mov dword ptr [rip + is_web_fetch_done_v1003], 1
	xor eax, eax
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
	.size web_fetch_thread_b0240, . - web_fetch_thread_b0240
.endif

// Turns an address or search into a fetched, laid out page for the menu.
.ifndef FROM_C_load_web_page_b0340
	.section .text.load_web_page_b0340,"ax",@progbits
	.globl load_web_page_b0340
	.type load_web_page_b0340,@function
load_web_page_b0340:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1352
	cmp qword ptr [rip + web_text_buffer_v1003], 0
	mov r14d, edx
	mov r15d, esi
	mov r13, rdi
	je .Lb03ba
.Lb0367:
	call init_web_libraries_b1990
	test eax, eax
	je .Lb0430
	lea rbx, [r13 - 1]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb0380:
	cmp byte ptr [rbx + 1], 32
	lea rbx, [rbx + 1]
	je .Lb0380
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	test rax, rax
	je .Lb03b0
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb03a0:
	cmp byte ptr [rbx + rax - 1], 32
	jne .Lb0450
	dec rax
	jne .Lb03a0
.Lb03b0:
	mov eax, 4294967295
	jmp .Lb0a4a
.Lb03ba:
	mov edi, 2097153
	call qword ptr [rip + malloc_ptr]
	mov rcx, rax
	mov qword ptr [rip + web_text_buffer_v1003], rax
	mov eax, 4294967286
	test rcx, rcx
	je .Lb0a4a
	mov edi, 6291457
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rip + web_layout_buffer_v1003], rax
	test rax, rax
	je .Lb0446
	mov edi, 3145728
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rip + web_work_buffer_v1003], rax
	test rax, rax
	je .Lb0446
	mov edi, 4194304
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rip + web_page_buffer_v1003], rax
	test rax, rax
	mov eax, 4294967286
	jne .Lb0367
	jmp .Lb0a4a
.Lb0430:
	mov eax, dword ptr [rip + http_version_setting_v1003]
	mov dword ptr [rip + web_fetch_system_error_v1003], eax
	mov eax, 4294967293
	jmp .Lb0a4a
.Lb0446:
	mov eax, 4294967286
	jmp .Lb0a4a
.Lb0450:
	lea r12, [rbp - 1328]
	mov dword ptr [rbp - 100], r14d
	lea rdx, [rip + aS_1]
	mov esi, 1024
	mov r14, rax
	mov ecx, eax
	mov r8, rbx
	xor eax, eax
	mov rdi, r12
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rip + text_a987b6]
	mov rdi, r12
	call qword ptr [rip + strstr_ptr]
	mov dword ptr [rbp - 64], r15d
	test rax, rax
	je .Lb0506
	lea rsi, [rip + aHttp_0]
	lea rdi, [rbp - 1328]
	mov edx, 5
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .Lb04d8
	lea rsi, [rip + aHttps_0]
	lea rdi, [rbp - 1328]
	mov edx, 6
	call qword ptr [rip + strncasecmp_ptr]
	mov ecx, eax
	mov eax, 4294967288
	test ecx, ecx
	jne .Lb0a4a
.Lb04d8:
	lea rdi, [rip + web_full_url_v1003]
	lea rdx, [rip + aS]
	lea rcx, [rbp - 1328]
	mov esi, 1024
	xor eax, eax
	mov qword ptr [rbp - 48], r13
	xor r12d, r12d
	call qword ptr [rip + snprintf_ptr]
	jmp .Lb064f
.Lb0506:
	lea rdi, [rbp - 1328]
	mov esi, 32
	call qword ptr [rip + strchr_ptr]
	mov qword ptr [rbp - 48], r13
	test rax, rax
	je .Lb060f
.Lb0525:
	vmovdqu ymm0, ymmword ptr [rip + web_browser_block_a7f88c]
	movzx ebx, byte ptr [rbp - 1328]
	movabs rax, 17294489771863412
	mov r14d, 36
	vmovdqu ymmword ptr [rip + web_full_url_v1003], ymm0
	mov qword ptr [rip + web_browser_data_4df0bdd], rax
	test bl, bl
	je .Lb05fa
	lea r13, [rbp - 1327]
	lea r15, [rip + web_full_url_v1003]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lb0570:
	movzx r12d, bl
	mov edi, r12d
	vzeroupper
	call qword ptr [rip + isalnum_ptr]
	test eax, eax
	jne .Lb059e
	mov edx, 5
	lea rdi, [rip + web_browser_text_a8e25e]
	mov esi, r12d
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	je .Lb05bf
.Lb059e:
	mov byte ptr [r14 + r15], bl
.Lb05a2:
	inc r14
.Lb05a5:
	movzx ebx, byte ptr [r13]
	test bl, bl
	je .Lb05fa
	lea rax, [r14 + 4]
	inc r13
	cmp rax, 1024
	jb .Lb0570
	jmp .Lb05fa
.Lb05bf:
	cmp bl, 32
	jne .Lb05cb
	mov byte ptr [r14 + r15], 43
	jmp .Lb05a2
.Lb05cb:
	mov eax, r12d
	lea rcx, [rip + a0123456789abcd_1]
	and r12d, 15
	mov byte ptr [r14 + r15], 37
	shr eax, 4
	movzx eax, byte ptr [rax + rcx]
	movzx ecx, byte ptr [r12 + rcx]
	mov byte ptr [r14 + r15 + 1], al
	mov byte ptr [r14 + r15 + 2], cl
	add r14, 3
	jmp .Lb05a5
.Lb05fa:
	mov r15d, dword ptr [rbp - 64]
	lea rax, [rip + web_full_url_v1003]
	xor r12d, r12d
	mov byte ptr [r14 + rax], 0
	jmp .Lb064f
.Lb060f:
	lea rdi, [rbp - 1328]
	mov esi, 46
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .Lb08d2
.Lb062a:
	lea rdi, [rip + web_full_url_v1003]
	lea rdx, [rip + aHttpsS]
	lea rcx, [rbp - 1328]
	mov esi, 1024
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov r12b, 1
.Lb064f:
	mov eax, 257
	lea rsi, [rbp - 1328]
	mov edi, 4
	bextr eax, r15d, eax
	mov dword ptr [rip + is_web_certificate_unchecked_v1003], eax
	mov dword ptr [rip + http_certificate_error_v1003], 0
	mov dword ptr [rip + web_browser_int_4df1448], 0
	mov qword ptr [rip + web_certificate_state_v1003], 0
	vzeroupper
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul r13, qword ptr [rbp - 1328], 1000
	lea rbx, [rip + web_full_url_v1003]
	lea rax, [rip + web_fetch_system_error_v1003]
	lea r10, [rbp - 112]
	lea r11, [rip + web_final_url_v1003]
	lea r9, [rip + web_content_type_v1003]
	lea r8, [rbp - 68]
	mulx rcx, rcx, qword ptr [rbp - 1320]
	mov dword ptr [rip + http_last_status_v1003], 0
	mov rdi, rbx
	mov edx, 2097152
	mov rsi, qword ptr [rip + web_text_buffer_v1003]
	shr rcx, 18
	lea r14, [rcx + r13 + 25000]
	mov qword ptr [rbp - 152], rcx
	lea rcx, [rbp - 52]
	push 0
	push r14
	push rax
	push r10
	push r11
	push 128
	call http_fetch_url_b23f0
	add rsp, 48
	test r12b, r12b
	je .Lb07c2
	cmp eax, -3
	jne .Lb07c2
	cmp dword ptr [rip + is_web_library_ready_v1003], 0
	je .Lb07c2
	mov r15, qword ptr [rbp - 48]
	lea r12, [rip + text_a775e1]
	mov rsi, r12
	mov rdi, r15
	call qword ptr [rip + strspn_ptr]
	lea rcx, [rax + r15]
	lea rdx, [rip + aHttpS]
	mov esi, 1024
	mov rdi, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	mov rsi, r12
	call qword ptr [rip + strcspn_ptr]
	mov rsi, qword ptr [rip + web_text_buffer_v1003]
	mov byte ptr [rax + rbx], 0
	lea r9, [rip + web_content_type_v1003]
	lea rcx, [rbp - 52]
	lea r8, [rbp - 68]
	mov rdi, rbx
	mov edx, 2097152
	push 0
	push r14
	lea rax, [rip + web_fetch_system_error_v1003]
	push rax
	lea rax, [rbp - 112]
	push rax
	lea rax, [rip + web_final_url_v1003]
	push rax
	push 128
	call http_fetch_url_b23f0
	add rsp, 48
.Lb07c2:
	mov ecx, dword ptr [rbp - 52]
	add qword ptr [rbp - 152], r13
	mov r15d, dword ptr [rbp - 68]
	mov qword ptr [rbp - 96], rcx
	test eax, eax
	jne .Lb090c
	mov r12, qword ptr [rip + web_text_buffer_v1003]
	xor eax, eax
	mov byte ptr [r12 + rcx], 0
	cmp r15d, 202
	jne .Lb090c
	lea rbx, [rip + web_final_url_v1003]
	lea rsi, [rip + aDuckduckgoComH]
	mov rdi, rbx
	call qword ptr [rip + strstr_ptr]
	mov r15d, 202
	test rax, rax
	je .Lb090a
	lea rsi, [rip + aAnomaly]
	mov rdi, r12
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	mov eax, 0
	je .Lb090c
	lea rdi, [rip + aWebDuckduckgoA]
	xor eax, eax
	call log_printf_7eef0
	mov rdi, rbx
	mov esi, 61
	call qword ptr [rip + strchr_ptr]
	lea r12, [rip + web_full_url_v1003]
	lea rdx, [rax + 1]
	test rax, rax
	lea rcx, [rip + byte_a816a4]
	mov esi, 1024
	cmovne rcx, rdx
	lea rdx, [rip + aHttpsWwwBingCo]
	mov rdi, r12
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rsi, qword ptr [rip + web_text_buffer_v1003]
	lea r9, [rip + web_content_type_v1003]
	lea rcx, [rbp - 52]
	lea r8, [rbp - 68]
	mov rdi, r12
	mov edx, 2097152
	push 0
	push r14
	lea rax, [rip + web_fetch_system_error_v1003]
	push rax
	lea rax, [rbp - 112]
	push rax
	push rbx
	push 128
	call http_fetch_url_b23f0
	add rsp, 48
	mov r15d, dword ptr [rbp - 68]
	mov ecx, dword ptr [rbp - 52]
	mov qword ptr [rbp - 96], rcx
	jmp .Lb090c
.Lb08d2:
	lea rsi, [rip + aLocalhost]
	lea rdi, [rbp - 1328]
	mov edx, 9
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .Lb062a
	mov eax, 4294967295
	cmp r14, 256
	jbe .Lb0525
	jmp .Lb0a4a
.Lb090a:
	xor eax, eax
.Lb090c:
	mov ecx, dword ptr [rbp - 112]
	mov r12d, eax
	mov dword ptr [rbp - 80], eax
	lea rax, [rip + aHttp_1]
	lea rbx, [rip + aError_1]
	lea r13, [rip + aCut]
	lea rsi, [rbp - 1328]
	mov edi, 4
	mov dword ptr [rbp - 88], r15d
	neg r12d
	cmovae rbx, rax
	cmovae r12d, r15d
	lea rax, [rip + byte_a816a4]
	test ecx, ecx
	mov dword ptr [rbp - 120], ecx
	cmove r13, rax
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul eax, dword ptr [rbp - 1328], 1000
	lea rdi, [rip + web_final_url_v1003]
	lea rsi, [rip + aHttps_0]
	mulx r15, r15, qword ptr [rbp - 1320]
	mov r14d, dword ptr [rip + web_redirect_value_v1003]
	mov edx, 6
	sub eax, dword ptr [rbp - 152]
	shr r15, 18
	add r15d, eax
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .Lb09b9
	lea r10, [rip + text_aa52dc]
	lea r11, [rip + web_content_type_v1003]
	jmp .Lb0a0b
.Lb09b9:
	cmp dword ptr [rip + web_certificate_state_v1003], 0
	lea r11, [rip + web_content_type_v1003]
	je .Lb09d2
	lea r10, [rip + aVerifiedByOurR]
	jmp .Lb0a0b
.Lb09d2:
	cmp dword ptr [rip + http_certificate_error_v1003], 0
	je .Lb09f2
	cmp dword ptr [rip + is_web_certificate_unchecked_v1003], 0
	lea rax, [rip + aNotVerified]
	lea r10, [rip + aNotVerifiedOpe]
	jmp .Lb0a07
.Lb09f2:
	cmp dword ptr [rip + web_browser_int_4df1448], 0
	lea rax, [rip + aCheckedByTheSy]
	lea r10, [rip + aVerified]
.Lb0a07:
	cmove r10, rax
.Lb0a0b:
	sub rsp, 8
	mov rcx, rbx
	mov rbx, qword ptr [rbp - 96]
	mov rsi, qword ptr [rbp - 48]
	xor eax, eax
	lea rdi, [rip + aWebSSSDUBytesS]
	lea rdx, [rip + web_final_url_v1003]
	mov r8d, r12d
	mov r9d, ebx
	push r10
	push r14
	push r15
	push r11
	push r13
	call log_printf_7eef0
	add rsp, 48
	mov eax, dword ptr [rbp - 80]
	test eax, eax
	je .Lb0a5c
.Lb0a4a:
	add rsp, 1352
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lb0a5c:
	mov r15, qword ptr [rip + web_text_buffer_v1003]
	cmp ebx, 3
	jb .Lb0acb
	cmp byte ptr [r15], 31
	mov r13d, dword ptr [rbp - 120]
	jne .Lb0acf
	cmp byte ptr [r15 + 1], -117
	jne .Lb0acf
	lea rdx, [rbp - 1328]
	mov rdi, r15
	mov esi, ebx
	mov dword ptr [rbp - 1328], 0
	call gunzip_http_body_b3020
	mov r15, qword ptr [rip + web_text_buffer_v1003]
	test rax, rax
	je .Lb0acf
	mov r14d, dword ptr [rbp - 1328]
	mov rdi, r15
	mov rsi, rax
	mov rbx, rax
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	mov rdi, rbx
	mov dword ptr [rbp - 52], r14d
	mov rbx, r14
	call qword ptr [rip + free_ptr]
	jmp .Lb0acf
.Lb0acb:
	mov r13d, dword ptr [rbp - 120]
.Lb0acf:
	mov r14, qword ptr [rip + strncasecmp_ptr]
	mov r12d, ebx
	lea rdi, [rip + web_final_url_v1003]
	lea rsi, [rip + aHttps_0]
	mov edx, 6
	mov byte ptr [r15 + r12], 0
	call r14
	xor ecx, ecx
	test eax, eax
	lea rbx, [rip + web_content_type_v1003]
	lea rsi, [rip + aImage]
	mov edx, 6
	sete cl
	xor eax, eax
	test r13d, r13d
	mov rdi, rbx
	setne al
	mov qword ptr [rbp - 120], rcx
	lea eax, [rax + 2*rcx]
	mov dword ptr [rbp - 96], eax
	call r14
	lea rsi, [rip + aTextPlain]
	mov edx, 10
	mov rdi, rbx
	mov r13d, eax
	call r14
	mov dword ptr [rbp - 80], r13d
	test eax, eax
	je .Lb0bb6
	lea rdi, [rip + web_content_type_v1003]
	lea rsi, [rip + aJson]
	.byte 0x67,0xe8,0x49,0x2f,0xfc,0xff
	mov r14d, dword ptr [rbp - 100]
	test rax, rax
	setne cl
	mov dword ptr [rbp - 48], ecx
	test r13d, r13d
	je .Lb0bbf
	test rax, rax
	jne .Lb0bbf
	cmp byte ptr [rip + web_content_type_v1003], 0
	je .Lb0bbf
	lea rdi, [rip + web_content_type_v1003]
	lea rsi, [rip + aHtml]
	.byte 0x67,0xe8,0x15,0x2f,0xfc,0xff
	test rax, rax
	jne .Lb0bad
	lea rdi, [rip + web_content_type_v1003]
	lea rsi, [rip + aXml_0]
	.byte 0x67,0xe8,0xfc,0x2e,0xfc,0xff
	test rax, rax
	je .Lb17c2
.Lb0bad:
	mov dword ptr [rbp - 48], 0
	jmp .Lb0bc8
.Lb0bb6:
	mov r14d, dword ptr [rbp - 100]
	mov al, 1
	mov dword ptr [rbp - 48], eax
.Lb0bbf:
	test r13d, r13d
	je .Lb0dff
.Lb0bc8:
	mov rdi, r15
	mov rsi, r12
	call detect_page_charset_b3100
	mov rdi, qword ptr [rip + web_layout_buffer_v1003]
	mov r13d, eax
	mov rsi, rdi
	test r12, r12
	je .Lb0ca6
	mov eax, r13d
	xor ecx, ecx
	lea rdx, [rip + data_a394d0]
	mov rsi, rdi
	jmp .Lb0c0c
.Lb0bfa:
	mov byte ptr [rsi], 32
.Lb0bfd:
	inc rsi
.Lb0c00:
	inc rcx
	cmp r12, rcx
	je .Lb0ca6
.Lb0c0c:
	movzx r8d, byte ptr [r15 + rcx]
	test r8, r8
	je .Lb0bfa
	test r13d, r13d
	setne r9b
	test r8b, r8b
	sets r10b
	test r9b, r10b
	je .Lb0c42
	and r8d, 127
	mov r9, qword ptr [rdx + 8*rax]
	movzx r8d, word ptr [r9 + 2*r8]
	cmp r8w, 127
	ja .Lb0c47
	mov byte ptr [rsi], r8b
	jmp .Lb0bfd
.Lb0c42:
	mov byte ptr [rsi], r8b
	jmp .Lb0bfd
.Lb0c47:
	cmp r8w, 2047
	ja .Lb0c6f
	mov r9d, r8d
	and r8b, 63
	shr r9d, 6
	or r8b, -128
	or r9b, -64
	mov byte ptr [rsi], r9b
	mov byte ptr [rsi + 1], r8b
	add rsi, 2
	jmp .Lb0c00
.Lb0c6f:
	movzx r9d, r8w
	and r8b, 63
	mov r10d, r9d
	shr r9d, 6
	or r8b, -128
	shr r10d, 12
	and r9b, 63
	or r10b, -32
	or r9b, -128
	mov byte ptr [rsi], r10b
	mov byte ptr [rsi + 1], r9b
	mov byte ptr [rsi + 2], r8b
	add rsi, 3
	jmp .Lb0c00
.Lb0ca6:
	mov r12, qword ptr [rbp - 120]
	mov byte ptr [rsi], 0
	sub rsi, rdi
	add r12d, r12d
	cmp byte ptr [rbp - 48], 0
	je .Lb0cc7
	call layout_plain_text_b40f0
	mov r15d, dword ptr [rbp - 64]
	jmp .Lb0d77
.Lb0cc7:
	mov r15d, dword ptr [rbp - 64]
	mov eax, 258
	bextr ebx, r15d, eax
	mov edx, ebx
	call layout_html_page_b4250
	test ebx, ebx
	jne .Lb0d2f
	cmp dword ptr [rip + web_page_item_count_v1003], 0
	je .Lb0d2f
	mov esi, dword ptr [rip + web_page_text_length_v1003]
	mov edx, dword ptr [rip + web_page_link_count_v1003]
	lea rdi, [rip + aWebUBytesOfTex]
	xor eax, eax
	call log_printf_7eef0
	mov rbx, qword ptr [rip + web_layout_buffer_v1003]
	mov rdi, qword ptr [rip + web_text_buffer_v1003]
	mov esi, dword ptr [rbp - 52]
	mov edx, r13d
	mov rcx, rbx
	call convert_codepage_to_utf8_b4010
	mov rdi, rbx
	mov rsi, rax
	mov edx, 1
	call layout_html_page_b4250
.Lb0d2f:
	cmp dword ptr [rip + data_4e4b9cc], 0
	mov eax, dword ptr [rip + web_page_text_length_v1003]
	setne cl
	cmp eax, 256
	setb dl
	and dl, cl
	cmp dl, 1
	jne .Lb0d7d
	mov rbx, qword ptr [rip + web_layout_buffer_v1003]
	mov rdi, qword ptr [rip + web_text_buffer_v1003]
	mov esi, dword ptr [rbp - 52]
	mov edx, r13d
	mov rcx, rbx
	call convert_codepage_to_utf8_b4010
	mov rdi, rbx
	mov rsi, rax
	xor edx, edx
	call layout_html_page_b4250
.Lb0d77:
	mov eax, dword ptr [rip + web_page_text_length_v1003]
.Lb0d7d:
	or r12d, 1
	cmp dword ptr [rip + web_page_item_count_v1003], 0
	movzx ecx, byte ptr [rip + web_page_title_v1003]
	cmove r12d, dword ptr [rbp - 96]
	test eax, eax
	jne .Lb0ebe
	test cl, cl
	lea rcx, [rip + web_page_title_v1003]
	lea rax, [rip + web_final_url_v1003]
	cmove rcx, rax
	movzx edx, byte ptr [rcx]
	test dl, dl
	je .Lb0e70
	inc rcx
	xor eax, eax
.Lb0dc0:
	cmp dl, 123
	jne .Lb0ddd
	mov word ptr [rbp + rax - 1328], 31611
	mov byte ptr [rbp + rax - 1326], 125
	add rax, 3
	jmp .Lb0de7
.Lb0ddd:
	mov byte ptr [rbp + rax - 1328], dl
	inc rax
.Lb0de7:
	movzx edx, byte ptr [rcx]
	test dl, dl
	je .Lb0e72
	inc rcx
	cmp rax, 252
	jb .Lb0dc0
	jmp .Lb0e72
.Lb0dff:
	mov eax, dword ptr [rbp - 96]
	mov qword ptr [rip + web_page_link_count_v1003], 0
	mov dword ptr [rip + web_page_line_count_v1003], 1
	mov byte ptr [rip + web_page_title_v1003], 0
	mov dword ptr [rip + web_page_item_count_v1003], 0
	mov dword ptr [rip + web_page_output_v1003], 809136251
	mov dword ptr [rip + web_browser_data_4df145b], 687408
	mov dword ptr [rip + web_page_text_length_v1003], 6
	mov dword ptr [rip + web_browser_int_4e4b404], 0
	mov dword ptr [rip + web_browser_int_4e4b464], 4294967295
	mov byte ptr [rip + web_browser_byte_4e2145c], 0
	mov dword ptr [rip + is_web_page_truncated_v1003], 1
	mov r12d, eax
	jmp .Lb0ec2
.Lb0e70:
	xor eax, eax
.Lb0e72:
	mov byte ptr [rbp + rax - 1328], 0
	lea rdi, [rip + web_page_output_v1003]
	lea rdx, [rip + aSThisPageShows_0]
	lea rcx, [rbp - 1328]
	mov esi, 196608
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov dword ptr [rip + web_page_text_length_v1003], eax
	lea rdi, [rip + aWebSHasNoTextW]
	lea rsi, [rip + web_final_url_v1003]
	xor eax, eax
	call log_printf_7eef0
	movzx ecx, byte ptr [rip + web_page_title_v1003]
.Lb0ebe:
	test cl, cl
	jne .Lb0f18
.Lb0ec2:
	lea rbx, [rip + web_final_url_v1003]
	lea rsi, [rip + text_a987b6]
	mov rdi, rbx
	call qword ptr [rip + strstr_ptr]
	lea r15, [rax + 3]
	test rax, rax
	lea rsi, [rip + text_a9ab94]
	cmove r15, rbx
	mov rdi, r15
	call qword ptr [rip + strcspn_ptr]
	mov r8, r15
	mov r15d, dword ptr [rbp - 64]
	mov ecx, eax
	lea rdi, [rip + web_page_title_v1003]
	lea rdx, [rip + aS_1]
	mov esi, 256
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
.Lb0f18:
	mov ebx, dword ptr [rbp - 68]
	cmp r14d, 4194304
	mov eax, 4194304
	vpcmpeqd ymm0, ymm0, ymm0
	mov esi, r12d
	cmovb eax, r14d
	vmovdqu ymmword ptr [rip + web_browser_block_4e4ba10], ymm0
	vmovdqu ymmword ptr [rip + web_browser_block_4e4b9f0], ymm0
	vmovdqu ymmword ptr [rip + web_page_palette_v1003], ymm0
	vpxor xmm0, xmm0, xmm0
	xor ecx, ecx
	xor r13d, r13d
	mov edx, eax
	vmovdqu ymmword ptr [rip + web_page_palette_tail_v1003], ymm0
	vmovdqu ymmword ptr [rip + web_browser_block_4e4ba50], ymm0
	vmovdqu ymmword ptr [rip + web_browser_block_4e4ba70], ymm0
	vmovdqu ymmword ptr [rip + web_browser_block_4e4ba90], ymm0
	vmovdqu ymmword ptr [rip + web_browser_block_4e4bab0], ymm0
	vmovdqu ymmword ptr [rip + web_browser_block_4e4bad0], ymm0
	mov r14d, eax
	mov edi, ebx
	vzeroupper
	call pack_page_document_b5f50
	mov dword ptr [rbp - 124], r14d
	test eax, eax
	je .Lb1035
	cmp dword ptr [rbp - 80], 0
	sete al
	cmp dword ptr [rip + data_4e4b9cc], 0
	setne cl
	or al, byte ptr [rbp - 48]
	or al, cl
	test al, 1
	jne .Lb1035
	mov esi, dword ptr [rip + web_page_text_length_v1003]
	mov edx, dword ptr [rip + web_page_link_count_v1003]
	mov ecx, r14d
	lea rdi, [rip + aWebUBytesOfTex_0]
	xor eax, eax
	shr ecx, 10
	call log_printf_7eef0
	mov r14, r12
	mov r12, qword ptr [rip + web_text_buffer_v1003]
	mov r13d, dword ptr [rbp - 52]
	mov rdi, r12
	mov rsi, r13
	call detect_page_charset_b3100
	mov r15, qword ptr [rip + web_layout_buffer_v1003]
	mov rdi, r12
	mov r12, r14
	mov r14d, dword ptr [rbp - 124]
	mov rsi, r13
	mov edx, eax
	xor r13d, r13d
	mov rcx, r15
	call convert_codepage_to_utf8_b4010
	mov rdi, r15
	mov r15d, dword ptr [rbp - 64]
	mov rsi, rax
	mov edx, 1
	call layout_html_page_b4250
	mov edi, ebx
	mov esi, r12d
	mov edx, r14d
	xor ecx, ecx
	call pack_page_document_b5f50
.Lb1035:
	mov rax, qword ptr [rip + web_page_buffer_v1003]
	imul ecx, dword ptr [rip + web_page_line_count_v1003], 300
	mov ebx, r14d
	lea rsi, [rbp - 1328]
	mov edi, 4
	mov eax, dword ptr [rax + 8]
	lea eax, [rax + rcx + 128]
	sub ebx, eax
	cmovb ebx, r13d
	call qword ptr [rip + clock_gettime_ptr]
	cmp dword ptr [rip + web_page_line_count_v1003], 0
	jle .Lb1673
	mov rdx, qword ptr [rbp - 1320]
	movabs rax, 4835703278458516699
	mov qword ptr [rbp - 120], r12
	mov r13, qword ptr [rbp - 1328]
	and r15d, 8
	lea r12, [rip + web_page_palette_tail_v1003]
	shr r15d, 3
	mulx rax, rax, rax
	mov dword ptr [rbp - 160], ebx
	lea rdx, [rip + web_page_palette_v1003]
	mov qword ptr [rbp - 176], 0
	mov qword ptr [rbp - 88], r13
	shr rax, 18
	cmp ebx, 4096
	mov ebx, dword ptr [rbp - 80]
	mov qword ptr [rbp - 96], rax
	setb al
	xor r14d, r14d
	xor esi, esi
	or al, r15b
	mov r15d, 1
	mov byte ptr [rbp - 64], al
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lb10f0:
	mov dword ptr [r14 + rdx], 0
	test al, al
	jne .Lb1480
	cmp dword ptr [rip + is_web_fetch_cancelled_v1003], 0
	jne .Lb1480
	mov qword ptr [rbp - 48], rsi
	mov edi, 4
	lea rsi, [rbp - 1328]
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	mov rax, qword ptr [rbp - 1328]
	mulx rcx, rcx, qword ptr [rbp - 1320]
	sub rax, r13
	imul rax, rax, 1000
	shr rcx, 18
	sub rcx, qword ptr [rbp - 96]
	add rax, rcx
	cmp rax, 15000
	jbe .Lb116e
.Lb115a:
	movzx eax, byte ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 48]
	lea rdx, [rip + web_page_palette_v1003]
	jmp .Lb1480
.Lb116e:
	mov edx, dword ptr [rbp - 52]
	mov r13, qword ptr [rip + web_text_buffer_v1003]
	mov dword ptr [rbp - 132], 0
	mov dword ptr [rbp - 128], 0
	mov dword ptr [rbp - 164], 0
	mov dword ptr [rbp - 136], edx
	test ebx, ebx
	je .Lb1278
	lea rcx, [rip + web_page_output_v1003]
	mov r13, qword ptr [rip + web_work_buffer_v1003]
	mov edi, 4
	lea rsi, [rbp - 1328]
	mov eax, dword ptr [r14 + rcx + 368460]
	lea rbx, [rax + rcx + 196612]
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 1328], 1000
	mov rdi, rbx
	mov rsi, r13
	lea r8, [rbp - 132]
	lea r9, [rbp - 1392]
	mulx rcx, rcx, qword ptr [rbp - 1320]
	mov edx, 3145728
	shr rcx, 18
	lea rax, [rax + rcx + 6000]
	lea rcx, [rbp - 136]
	push 1
	push rax
	lea rax, [rbp - 164]
	push rax
	lea rax, [rbp - 128]
	push rax
	lea rax, [rbp - 1328]
	push rax
	push 64
	call http_fetch_url_b23f0
	add rsp, 48
	test eax, eax
	jne .Lb13c9
	cmp dword ptr [rbp - 132], 200
	movzx eax, byte ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 48]
	lea rdx, [rip + web_page_palette_v1003]
	jne .Lb13d5
	cmp dword ptr [rbp - 128], 0
	mov ebx, dword ptr [rbp - 80]
	jne .Lb13c0
	mov edx, dword ptr [rbp - 136]
.Lb1278:
	mov dword ptr [rbp - 108], 0
	mov dword ptr [rbp - 104], 0
	cmp edx, 9
	jb .Lb1374
	cmp dword ptr [r13], 1196314761
	jne .Lb137d
	vpxor xmm0, xmm0, xmm0
	mov ebx, edx
	mov edx, edx
	lea rdi, [rbp - 304]
	mov rsi, r13
	mov qword ptr [rbp - 208], 0
	vmovdqu ymmword ptr [rbp - 304], ymm0
	vmovdqu ymmword ptr [rbp - 240], ymm0
	vmovdqu ymmword ptr [rbp - 272], ymm0
	mov dword ptr [rbp - 296], 1
	vzeroupper
	.byte 0x67,0xe8,0x1b,0x10,0x09,0x00
	test eax, eax
	je .Lb13ee
	mov eax, dword ptr [rbp - 292]
	mov ecx, dword ptr [rbp - 288]
	cmp eax, 4097
	setb dl
	cmp ecx, 4097
	setb sil
	and sil, dl
	cmp sil, 1
	jne .Lb13e1
	imul eax, ecx
	lea edi, [rax + 2*rax]
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .Lb13e1
	lea rdi, [rbp - 304]
	lea rsi, [rip + web_browser_data_b4bcfc]
	mov rdx, rax
	xor ecx, ecx
	xor r8d, r8d
	mov r13, rax
	mov dword ptr [rbp - 284], 2
	.byte 0x67,0xe8,0xca,0x10,0x09,0x00
	test eax, eax
	je .Lb1612
	mov eax, dword ptr [rbp - 292]
	mov ecx, dword ptr [rbp - 288]
	mov edx, ebx
	mov dword ptr [rbp - 108], eax
	mov dword ptr [rbp - 104], ecx
	jmp .Lb13f3
.Lb1374:
	cmp edx, 4
	jb .Lb143c
.Lb137d:
	cmp byte ptr [r13], -1
	jne .Lb143c
	cmp byte ptr [r13 + 1], -40
	jne .Lb143c
	mov rdi, r13
	mov esi, edx
	mov ebx, edx
	lea rdx, [rbp - 108]
	lea rcx, [rbp - 104]
	lea r8, [rbp - 304]
	mov dword ptr [rbp - 304], 0
	.byte 0x67,0xe8,0x77,0xd9,0x04,0x00
	mov edx, ebx
	mov r13, rax
	jmp .Lb13f3
.Lb13c0:
	mov r13, qword ptr [rbp - 88]
	jmp .Lb1480
.Lb13c9:
	mov ebx, dword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 88]
	jmp .Lb115a
.Lb13d5:
	mov ebx, dword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 88]
	jmp .Lb1480
.Lb13e1:
	lea rdi, [rbp - 304]
	.byte 0x67,0xe8,0xa2,0xf0,0x08,0x00
.Lb13ee:
	xor r13d, r13d
	mov edx, ebx
.Lb13f3:
	mov ebx, dword ptr [rbp - 80]
	test r13, r13
	je .Lb143c
	movsxd rsi, dword ptr [rbp - 108]
	mov eax, dword ptr [rbp - 104]
	cmp rsi, 32
	setl cl
	cmp eax, 32
	setl dl
	or dl, cl
	cmp dl, 1
	jne .Lb14a9
	mov rdi, r13
	call qword ptr [rip + free_ptr]
	mov r13, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 48]
	lea rdx, [rip + web_page_palette_v1003]
	mov dword ptr [r14 + rdx], 4294967295
	jmp .Lb147b
.Lb143c:
	lea rsi, [rip + web_final_url_v1003]
	test ebx, ebx
	je .Lb145e
	lea rcx, [rip + web_page_output_v1003]
	mov eax, dword ptr [r14 + rcx + 368460]
	lea rsi, [rax + rcx + 196612]
.Lb145e:
	lea rdi, [rip + aWebPictureSNot]
	xor eax, eax
	call log_printf_7eef0
.Lb146c:
	mov r13, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 48]
	lea rdx, [rip + web_page_palette_v1003]
.Lb147b:
	movzx eax, byte ptr [rbp - 64]
	nop
.Lb1480:
	movsxd rcx, dword ptr [rip + web_page_line_count_v1003]
	cmp r15, rcx
	jge .Lb1620
	add r14, 4
	add r12, 8
	inc r15
	cmp esi, 8
	jl .Lb10f0
	jmp .Lb1620
.Lb14a9:
	mov qword ptr [rbp - 144], r13
	cmp esi, 256
	mov r13d, 256
	mov r8d, eax
	movabs rcx, 2194728288256
	cmovb r13d, esi
	mov rax, r13
	imul rax, r8
	test rax, rcx
	je .Lb14e3
	xor edx, edx
	div rsi
	mov rbx, rax
	jmp .Lb14e9
.Lb14e3:
	xor edx, edx
	div esi
	mov ebx, eax
.Lb14e9:
	cmp ebx, 193
	jl .Lb150f
	mov rax, rsi
	shl rax, 6
	lea rax, [rax + 2*rax]
	mov rcx, rax
	shr rcx, 32
	je .Lb1522
	xor edx, edx
	div r8
	mov r13, rax
	jmp .Lb152a
.Lb150f:
	cmp r13d, 2
	jge .Lb1535
.Lb1515:
	mov r13d, 1
	cmp ebx, 2
	jl .Lb153a
	jmp .Lb153f
.Lb1522:
	xor edx, edx
	div r8d
	mov r13d, eax
.Lb152a:
	mov ebx, 192
	cmp r13d, 2
	jl .Lb1515
.Lb1535:
	cmp ebx, 2
	jge .Lb153f
.Lb153a:
	mov ebx, 1
.Lb153f:
	mov eax, r13d
	mov rcx, qword ptr [rbp - 176]
	imul eax, ebx
	lea ecx, [rcx + 4*rax]
	mov dword ptr [rbp - 156], ecx
	cmp ecx, dword ptr [rbp - 160]
	ja .Lb15fd
	shl eax, 2
	mov qword ptr [rbp - 192], rsi
	mov qword ptr [rbp - 184], r8
	mov edi, eax
	call qword ptr [rip + malloc_ptr]
	mov rdx, qword ptr [rbp - 184]
	mov rsi, qword ptr [rbp - 192]
	mov qword ptr [r12], rax
	test rax, rax
	je .Lb15fd
	mov rdi, qword ptr [rbp - 144]
	mov ecx, r13d
	mov r8d, ebx
	mov r9, rax
	call downscale_image_b6d30
	mov rdi, qword ptr [rbp - 144]
	call qword ptr [rip + free_ptr]
	mov rsi, qword ptr [rbp - 48]
	lea rax, [rip + web_page_image_sizes_v1003]
	lea rdx, [rip + web_page_palette_v1003]
	mov dword ptr [r14 + rdx], 1
	movsxd rsi, esi
	mov word ptr [rax + 8*rsi], r13w
	mov word ptr [rax + 8*rsi + 2], bx
	mov ebx, dword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 88]
	mov dword ptr [rax + 8*rsi + 4], 0
	inc esi
	mov eax, dword ptr [rbp - 156]
	mov qword ptr [rbp - 176], rax
	jmp .Lb147b
.Lb15fd:
	mov rdi, qword ptr [rbp - 144]
	call qword ptr [rip + free_ptr]
	mov ebx, dword ptr [rbp - 80]
	jmp .Lb146c
.Lb1612:
	mov rdi, r13
	call qword ptr [rip + free_ptr]
	jmp .Lb13ee
.Lb1620:
	cmp dword ptr [rip + is_web_fetch_cancelled_v1003], 0
	mov r12, qword ptr [rbp - 120]
	mov r14d, dword ptr [rbp - 124]
	je .Lb1685
	mov eax, 4294967196
	test ecx, ecx
	jle .Lb0a4a
	mov r15, qword ptr [rip + free_ptr]
	lea rbx, [rip + web_page_palette_tail_v1003]
	xor r14d, r14d
	nop
.Lb1650:
	mov rdi, qword ptr [rbx]
	call r15
	movsxd rax, dword ptr [rip + web_page_line_count_v1003]
	inc r14
	add rbx, 8
	cmp r14, rax
	jl .Lb1650
	mov eax, 4294967196
	jmp .Lb0a4a
.Lb1673:
	cmp dword ptr [rip + is_web_fetch_cancelled_v1003], 0
	mov eax, 4294967196
	jne .Lb0a4a
.Lb1685:
	mov edi, dword ptr [rbp - 68]
	lea rbx, [rip + web_page_palette_tail_v1003]
	mov esi, r12d
	mov edx, r14d
	mov rcx, rbx
	call pack_page_document_b5f50
	mov r13d, dword ptr [rip + web_page_line_count_v1003]
	test r13d, r13d
	jle .Lb16dc
	mov r15, qword ptr [rip + free_ptr]
	mov r12d, r14d
	xor r14d, r14d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb16c0:
	mov rdi, qword ptr [rbx]
	call r15
	movsxd r13, dword ptr [rip + web_page_line_count_v1003]
	inc r14
	add rbx, 8
	cmp r14, r13
	jl .Lb16c0
	mov r14d, r12d
.Lb16dc:
	mov rax, qword ptr [rip + web_page_buffer_v1003]
	cmp dword ptr [rbp - 100], 72
	mov r12d, dword ptr [rax + 8]
	mov dword ptr [rip + web_page_size_v1003], r12d
	jb .Lb17ac
	cmp dword ptr [rax], 1129268311
	jne .Lb17ac
	cmp dword ptr [rax + 4], 1
	setne cl
	cmp r12d, r14d
	seta dl
	or dl, cl
	jne .Lb17ac
	cmp r12d, 72
	jb .Lb17ac
	mov ebx, dword ptr [rax + 24]
	cmp rbx, 6000
	ja .Lb17ac
	mov r14d, dword ptr [rax + 32]
	cmp r14, 600
	ja .Lb17ac
	mov r15d, dword ptr [rax + 40]
	cmp r15, 8
	ja .Lb17ac
	mov r11d, dword ptr [rax + 48]
	mov edx, dword ptr [rax + 52]
	lea r10, [rdx + r11]
	cmp r10, r12
	ja .Lb17ac
	mov r9d, dword ptr [rax + 28]
	test r9b, 3
	jne .Lb17ac
	mov esi, dword ptr [rax + 36]
	test sil, 3
	jne .Lb17ac
	mov edi, dword ptr [rax + 44]
	test dil, 3
	jne .Lb17ac
	mov r8, rbx
	shl r8, 4
	lea rcx, [r9 + r8]
	cmp rcx, r12
	ja .Lb17ac
	lea rcx, [rsi + 4*r14]
	cmp rcx, r12
	ja .Lb17ac
	lea rcx, [rdi + 8*r15]
	cmp rcx, r12
	ja .Lb17ac
	cmp dword ptr [rax + 16], edx
	jae .Lb17ac
	mov ecx, dword ptr [rax + 20]
	mov qword ptr [rbp - 48], rcx
	cmp ecx, edx
	jae .Lb17ac
	cmp byte ptr [rax + r10 - 1], 0
	je .Lb17f1
.Lb17ac:
	lea rdi, [rip + aWebBugTheDocum]
	call log_line_7ede0
	mov eax, 4294967287
	jmp .Lb0a4a
.Lb17c2:
	mov eax, dword ptr [rbp - 88]
	lea rdi, [rip + aWebSIsSNotShow]
	lea rsi, [rip + web_final_url_v1003]
	lea rdx, [rip + web_content_type_v1003]
	mov dword ptr [rip + web_fetch_system_error_v1003], eax
	xor eax, eax
	call log_printf_7eef0
	mov eax, 4294967288
	jmp .Lb0a4a
.Lb17f1:
	mov qword ptr [rbp - 64], r11
	test rbx, rbx
	je .Lb1840
	lea r9, [r9 + rax + 14]
	xor r10d, r10d
	jmp .Lb181a
.Lb1804:
	mov ecx, dword ptr [r9 + r10 - 10]
	add rcx, r11
	cmp rcx, rdx
	ja .Lb17ac
.Lb1811:
	add r10, 16
	cmp r8, r10
	je .Lb1840
.Lb181a:
	movzx ecx, byte ptr [r9 + r10]
	cmp cl, 11
	ja .Lb17ac
	cmp word ptr [r9 + r10 - 2], r14w
	ja .Lb17ac
	mov r11d, dword ptr [r9 + r10 - 14]
	cmp cl, 11
	jne .Lb1804
	cmp r11d, r15d
	jb .Lb1811
	jmp .Lb17ac
.Lb1840:
	test r14, r14
	je .Lb185d
	add rsi, rax
	xor r8d, r8d
.Lb184b:
	cmp dword ptr [rsi + 4*r8], edx
	jae .Lb17ac
	inc r8
	cmp r14, r8
	jne .Lb184b
.Lb185d:
	test r15, r15
	je .Lb18d3
	lea rdx, [rdi + rax + 4]
	xor esi, esi
	mov edi, 4294967295
	jmp .Lb1878
.Lb1870:
	inc rsi
	cmp r15, rsi
	je .Lb18d3
.Lb1878:
	movzx r8d, word ptr [rdx + 8*rsi - 4]
	test r8, r8
	je .Lb17ac
	cmp r8w, 512
	ja .Lb17ac
	movzx r9d, word ptr [rdx + 8*rsi - 2]
	lea ecx, [r9 - 513]
	cmp cx, 65024
	jb .Lb17ac
	mov r10d, dword ptr [rdx + 8*rsi]
	cmp r10, rdi
	je .Lb1870
	test r10b, 3
	jne .Lb17ac
	shl r8d, 2
	imul r9, r8
	add r9, r10
	cmp r9, r12
	jbe .Lb1870
	jmp .Lb17ac
.Lb18d3:
	mov rcx, qword ptr [rbp - 64]
	lea rdx, [rip + aReadableMode]
	lea rsi, [rip + byte_a816a4]
	mov edi, dword ptr [rip + web_page_link_count_v1003]
	add rcx, rax
	add rcx, qword ptr [rbp - 48]
	cmp dword ptr [rip + data_4e4b9cc], 0
	mov dword ptr [rbp - 96], edi
	mov edi, 4
	cmove rdx, rsi
	test byte ptr [rax + 68], 1
	lea rax, [rip + aCut_0]
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 48], rdx
	cmove rax, rsi
	lea rsi, [rbp - 1328]
	mov qword ptr [rbp - 80], rax
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul eax, dword ptr [rbp - 1328], 1000
	mulx r10, r10, qword ptr [rbp - 1320]
	sub eax, dword ptr [rbp - 152]
	shr r10, 18
	add r10d, eax
	sub rsp, 8
	mov rsi, qword ptr [rbp - 64]
	mov r8d, dword ptr [rbp - 96]
	xor eax, eax
	lea rdi, [rip + aWebPageSURunsU]
	mov edx, ebx
	mov ecx, r14d
	mov r9d, r15d
	push r10
	push qword ptr [rbp - 80]
	push qword ptr [rbp - 48]
	push r12
	push r13
	call log_printf_7eef0
	xor eax, eax
	add rsp, 48
	jmp .Lb0a4a
	.size load_web_page_b0340, . - load_web_page_b0340
.endif

// Turns a link into an absolute URL, unwrapping search result redirects.
.ifndef FROM_C_resolve_link_url_b83e0
	.section .text.resolve_link_url_b83e0,"ax",@progbits
	.globl resolve_link_url_b83e0
	.type resolve_link_url_b83e0,@function
resolve_link_url_b83e0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 6152
	mov r13, rdx
	mov r14, rdi
	inc rsi
	movabs rcx, 4294977024
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb8410:
	movzx eax, byte ptr [rsi - 1]
	cmp rax, 32
	ja .Lb842a
	bt rcx, rax
	jae .Lb8425
	inc rsi
	jmp .Lb8410
.Lb8425:
	test rax, rax
	je .Lb8480
.Lb842a:
	xor r15d, r15d
	mov ecx, 9728
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb8440:
	cmp al, 13
	ja .Lb844c
	movzx edx, al
	bt ecx, edx
	jb .Lb8457
.Lb844c:
	mov byte ptr [rbp + r15 - 2096], al
	inc r15
.Lb8457:
	movzx eax, byte ptr [rsi]
	test al, al
	je .Lb846a
	inc rsi
	cmp r15, 2047
	jb .Lb8440
.Lb846a:
	test r15, r15
	je .Lb8480
	nop
.Lb8470:
	cmp byte ptr [rbp + r15 - 2097], 32
	jne .Lb8483
	dec r15
	jne .Lb8470
.Lb8480:
	xor r15d, r15d
.Lb8483:
	lea rdi, [rbp - 2096]
	mov esi, 58
	mov byte ptr [rbp + r15 - 2096], 0
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .Lb850e
	lea rsi, [rip + text_aa71e0]
	lea rdi, [rbp - 2096]
	mov r12, rax
	call qword ptr [rip + strpbrk_ptr]
	test rax, rax
	setne cl
	cmp r12, rax
	setae al
	test cl, al
	jne .Lb850e
	lea rsi, [rip + aHttp_0]
	lea rdi, [rbp - 2096]
	mov edx, 5
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .Lb85bf
	lea rsi, [rip + aHttps_0]
	lea rdi, [rbp - 2096]
	mov edx, 6
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	setne cl
	jmp .Lb85c1
.Lb850e:
	lea rsi, [rip + aHttp_0]
	mov edx, 5
	mov rdi, r14
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .Lb8553
	lea rsi, [rip + aHttps_0]
	mov edx, 6
	mov rdi, r14
	call qword ptr [rip + strncasecmp_ptr]
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .Lb8706
	mov r15d, 6
	jmp .Lb8559
.Lb8553:
	mov r15d, 5
.Lb8559:
	mov eax, r15d
	lea rsi, [rip + text_aa71e0]
	lea r12, [r14 + rax + 2]
	mov rdi, r12
	call qword ptr [rip + strpbrk_ptr]
	test rax, rax
	jne .Lb8582
	mov rdi, r12
	call qword ptr [rip + strlen_ptr]
	add rax, r12
.Lb8582:
	movzx ecx, byte ptr [rbp - 2096]
	cmp ecx, 47
	jne .Lb85b5
	cmp byte ptr [rbp - 2095], 47
	jne .Lb85b5
	lea rdx, [rip + aSS_5]
	lea r9, [rbp - 2096]
	mov esi, 1024
	mov rdi, r13
	mov ecx, r15d
	jmp .Lb863b
.Lb85b5:
	cmp ecx, 47
	jne .Lb85f8
	sub eax, r14d
	jmp .Lb8623
.Lb85bf:
	xor ecx, ecx
.Lb85c1:
	mov eax, 4294967295
	cmp r15, 1023
	ja .Lb8706
	test cl, cl
	jne .Lb8706
	inc r15
	lea rsi, [rbp - 2096]
	mov rdi, r13
	mov rdx, r15
.Lb85eb:
	call qword ptr [rip + memcpy_ptr]
.Lb85f1:
	xor eax, eax
	jmp .Lb8706
.Lb85f8:
	test ecx, ecx
	je .Lb860a
	cmp ecx, 63
	je .Lb8613
	cmp ecx, 35
	jne .Lb8919
.Lb860a:
	lea rsi, [rip + web_browser_text_a83951]
	jmp .Lb861a
.Lb8613:
	lea rsi, [rip + text_aa71e4]
.Lb861a:
	mov rdi, r14
	call qword ptr [rip + strcspn_ptr]
.Lb8623:
	lea rdx, [rip + aSS_5]
	lea r9, [rbp - 2096]
	mov esi, 1024
	mov rdi, r13
	mov ecx, eax
.Lb863b:
	mov r8, r14
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov ecx, eax
	mov eax, 4294967295
	cmp ecx, 1023
	ja .Lb8706
	lea rsi, [rip + aHttp_0]
	mov edx, 5
	mov rdi, r13
	mov ebx, 5
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .Lb869a
	lea rsi, [rip + aHttps_0]
	mov edx, 6
	mov rdi, r13
	mov r14d, 6
	call qword ptr [rip + strncasecmp_ptr]
	xor ebx, ebx
	test eax, eax
	cmove rbx, r14
.Lb869a:
	lea rdi, [r13 + rbx + 2]
	lea rsi, [rip + text_aa71e0]
	call qword ptr [rip + strpbrk_ptr]
	mov r14, rax
	xor eax, eax
	test r14, r14
	je .Lb8706
	cmp byte ptr [r14], 47
	jne .Lb8706
	lea rsi, [rip + text_aa71e4]
	mov rdi, r14
	call qword ptr [rip + strcspn_ptr]
	lea r15, [r14 + rax]
	mov r12, rax
	lea rdx, [rip + aS]
	lea rdi, [rbp - 6192]
	mov esi, 2048
	xor eax, eax
	mov rcx, r15
	call qword ptr [rip + snprintf_ptr]
	test r12, r12
	je .Lb87e1
	mov qword ptr [rbp - 48], r13
	mov r13, r14
	mov r12, r14
	jmp .Lb8738
.Lb8706:
	add rsp, 6152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb8720:
	mov rdi, r12
	mov rdx, rbx
	call qword ptr [rip + memmove_ptr]
	add r12, rbx
.Lb872f:
	cmp r13, r15
	jae .Lb87d8
.Lb8738:
	lea rax, [r13 + 1]
	mov rsi, r13
	mov r13, rax
	cmp rax, r15
	jae .Lb875f
	mov r13, rax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lb8750:
	cmp byte ptr [r13], 47
	je .Lb875f
	inc r13
	cmp r13, r15
	jb .Lb8750
.Lb875f:
	mov rbx, r13
	sub rbx, rsi
	cmp rbx, 3
	je .Lb8790
	cmp rbx, 2
	jne .Lb8720
	cmp byte ptr [rax], 46
	jne .Lb8720
	cmp r13, r15
	jne .Lb872f
	mov byte ptr [r12], 47
	inc r12
	jmp .Lb872f
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb8790:
	cmp byte ptr [rax], 46
	jne .Lb8720
	cmp byte ptr [rsi + 2], 46
	jne .Lb8720
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lb87a0:
	cmp r12, r14
	jbe .Lb87c2
	cmp byte ptr [r12 - 1], 47
	lea rax, [r12 - 1]
	mov r12, rax
	jne .Lb87a0
	cmp r13, r15
	je .Lb87ca
.Lb87ba:
	mov r12, rax
	jmp .Lb872f
.Lb87c2:
	mov rax, r12
	cmp r13, r15
	jne .Lb87ba
.Lb87ca:
	mov byte ptr [rax], 47
	inc rax
	mov r12, rax
	jmp .Lb872f
.Lb87d8:
	mov r13, qword ptr [rbp - 48]
	cmp r12, r14
	jne .Lb87eb
.Lb87e1:
	mov r12, r14
	mov byte ptr [r14], 47
	inc r12
.Lb87eb:
	lea rsi, [rbp - 6192]
	mov rdi, r12
	call qword ptr [rip + strcpy_ptr]
	lea rsi, [rip + aDuckduckgoComL]
	mov rdi, r13
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Lb85f1
	lea rsi, [rip + aUddg]
	mov rdi, rax
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Lb85f1
	movzx edi, byte ptr [rax + 5]
	test dil, dil
	je .Lb8994
	add rax, 5
	xor r14d, r14d
	mov ecx, 4294967295
	mov edx, 32
	jmp .Lb8873
.Lb884d:
	cmp dil, 43
	movzx esi, dil
	cmove esi, edx
.Lb8858:
	mov byte ptr [rbp + r14 - 4144], sil
	inc r14
	movzx edi, byte ptr [rax + 1]
	inc rax
	test dil, dil
	je .Lb8997
.Lb8873:
	cmp dil, 38
	je .Lb8997
	cmp r14, 2046
	ja .Lb8997
	cmp dil, 37
	jne .Lb884d
	movsx r9d, byte ptr [rax + 1]
	lea esi, [r9 - 48]
	cmp esi, 10
	jb .Lb88af
	mov r8d, r9d
	or r8d, 32
	add r8d, -97
	cmp r8d, 5
	ja .Lb884d
.Lb88af:
	movsx r8d, byte ptr [rax + 2]
	lea r10d, [r8 - 48]
	cmp r10d, 10
	jb .Lb88d3
	mov r11d, r8d
	or r11d, 32
	add r11d, -97
	cmp r11d, 5
	ja .Lb884d
.Lb88d3:
	cmp esi, 10
	jb .Lb88ee
	or r9d, 32
	lea esi, [r9 - 97]
	add r9d, -87
	cmp esi, 6
	cmovae r9d, ecx
	mov esi, r9d
.Lb88ee:
	cmp r10d, 10
	jb .Lb890a
	or r8d, 32
	lea edi, [r8 - 97]
	add r8d, -87
	cmp edi, 6
	cmovae r8d, ecx
	mov r10d, r8d
.Lb890a:
	shl esi, 4
	add rax, 2
	or esi, r10d
	jmp .Lb8858
.Lb8919:
	lea rsi, [rip + text_aa71e4]
	mov rdi, rax
	mov rbx, rax
	call qword ptr [rip + strcspn_ptr]
	mov rcx, rbx
	test rax, rax
	je .Lb8976
	add rax, rcx
	mov rdx, rcx
	mov r8, rcx
	nop dword ptr [rax]
.Lb8940:
	cmp byte ptr [rdx], 47
	lea rdx, [rdx + 1]
	cmove r8, rdx
	cmp rdx, rax
	jb .Lb8940
	cmp r8, rcx
	je .Lb8976
	sub r8d, r14d
	lea rdx, [rip + aSS_5]
	lea r9, [rbp - 2096]
	mov esi, 1024
	mov rdi, r13
	mov ecx, r8d
	jmp .Lb863b
.Lb8976:
	sub ecx, r14d
	lea rdx, [rip + aSS_6]
	lea r9, [rbp - 2096]
	mov esi, 1024
	mov rdi, r13
	jmp .Lb863b
.Lb8994:
	xor r14d, r14d
.Lb8997:
	lea rsi, [rip + aHttp_0]
	lea rdi, [rbp - 4144]
	mov edx, 5
	mov byte ptr [rbp + r14 - 4144], 0
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .Lb89dd
	lea rsi, [rip + aHttps_0]
	lea rdi, [rbp - 4144]
	mov edx, 6
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	sete al
	jmp .Lb89df
.Lb89dd:
	mov al, 1
.Lb89df:
	cmp r14, 1024
	setb cl
	and cl, al
	cmp cl, 1
	jne .Lb85f1
	inc r14
	lea rsi, [rbp - 4144]
	mov rdi, r13
	mov rdx, r14
	jmp .Lb85eb
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size resolve_link_url_b83e0, . - resolve_link_url_b83e0
.endif

// Writes the web renderer status block to the game.
.ifndef FROM_C_publish_webrender_status
	.section .text.publish_webrender_status,"ax",@progbits
	.globl publish_webrender_status
	.type publish_webrender_status,@function
publish_webrender_status:
	mov eax, 4096
	add rax, qword ptr [rip + web_render_game_box_v1003]
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .Ldf00e
	lea rsi, [rip + web_render_status_block_v1003]
	mov rdi, rax
	mov edx, 1644
	mov ecx, 1
	jmp copy_game_memory_direct_944a0
.Ldf00e:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + web_render_status_block_v1003]
	mov rsi, rax
	mov ecx, 1644
	jmp write_game_memory_83b50
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size publish_webrender_status, . - publish_webrender_status
.endif

// Thread that connects to a web render server and receives picture frames.
.ifndef FROM_C_webrender_client_thread
	.section .text.webrender_client_thread,"ax",@progbits
	.globl webrender_client_thread
	.type webrender_client_thread,@function
webrender_client_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 488
	mov edi, 4194304
	call qword ptr [rip + malloc_ptr]
	mov ecx, dword ptr [rip + is_web_render_running_v1003]
	mov qword ptr [rbp - 56], rax
	test rax, rax
	je .Ldfd63
	test ecx, ecx
	je .Ldfd63
	mov rax, qword ptr [rbp - 56]
	mov r12, qword ptr [rip + usleep_ptr]
	mov r14, qword ptr [rip + clock_gettime_ptr]
	lea r13, [rbp - 336]
	movabs r15, 4835703278458516699
	xor ebx, ebx
	mov dword ptr [rbp - 64], 0
	lea rcx, [rax + 4]
	lea rdx, [rax + 8]
	add rax, 20
	mov qword ptr [rbp - 416], rcx
	mov qword ptr [rbp - 424], rdx
	mov qword ptr [rbp - 408], rax
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldf0c0:
	cmp dword ptr [rip + web_browser_int_35e7588], 0
	je .Ldf0f7
	mov edi, 4
	mov rsi, r13
	call r14
	mov rdx, r15
	imul rax, qword ptr [rbp - 336], 1000
	mulx rcx, rcx, qword ptr [rbp - 328]
	shr rcx, 18
	add rcx, rax
	cmp rcx, rbx
	jae .Ldf10d
.Ldf0f7:
	mov edi, 50000
	call r12
.Ldf0ff:
	cmp dword ptr [rip + is_web_render_running_v1003], 0
	jne .Ldf0c0
	jmp .Ldfd63
.Ldf10d:
	mov ecx, dword ptr [rip + web_render_server_port_v1003]
	vpxor xmm0, xmm0, xmm0
	lea rbx, [rbp - 528]
	movabs rax, 4294967298
	mov esi, 8
	lea rdx, [rip + aD_0]
	mov qword ptr [rbp - 384], 0
	vmovdqu ymmword ptr [rbp - 336], ymm0
	vmovdqu ymmword ptr [rbp - 320], ymm0
	mov qword ptr [rbp - 332], rax
	mov rdi, rbx
	xor eax, eax
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rip + web_render_server_host_v1003]
	mov rsi, rbx
	mov rdx, r13
	lea rcx, [rbp - 384]
	.byte 0x67,0xe8,0x52,0x4a,0xf9,0xff
	mov rdi, qword ptr [rbp - 384]
	test eax, eax
	sete al
	test rdi, rdi
	setne cl
	test al, cl
	je .Ldf356
	mov edi, 2
	mov esi, 1
	xor edx, edx
	call qword ptr [rip + socket_ptr]
	mov dword ptr [rbp - 160], 1
	test eax, eax
	js .Ldf370
	mov rbx, qword ptr [rip + fcntl_ptr]
	mov edi, eax
	mov esi, 3
	xor edx, edx
	xor eax, eax
	xor r14d, r14d
	mov dword ptr [rbp - 44], edi
	call rbx
	mov edi, dword ptr [rbp - 44]
	mov edx, eax
	mov dword ptr [rbp - 88], eax
	mov esi, 4
	xor eax, eax
	or edx, 4
	call rbx
	mov rax, qword ptr [rbp - 384]
	mov ebx, dword ptr [rbp - 44]
	mov rsi, qword ptr [rax + 32]
	mov edx, dword ptr [rax + 16]
	mov edi, ebx
	call qword ptr [rip + connect_ptr]
	test eax, eax
	je .Ldf281
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 36
	mov r14b, 1
	jne .Ldf281
	lea rdi, [rbp - 224]
	mov esi, 1
	mov edx, 5000
	mov dword ptr [rbp - 224], ebx
	mov dword ptr [rbp - 220], 4
	mov dword ptr [rbp - 496], 0
	mov dword ptr [rbp - 96], 4
	call qword ptr [rip + poll_ptr]
	mov r14b, 1
	cmp eax, 1
	jne .Ldf281
	mov edi, ebx
	mov esi, 65535
	mov edx, 4103
	lea rcx, [rbp - 496]
	lea r8, [rbp - 96]
	call qword ptr [rip + getsockopt_ptr]
	test eax, eax
	jne .Ldf281
	cmp dword ptr [rbp - 496], 0
	setne r14b
.Ldf281:
	mov edx, dword ptr [rbp - 88]
	mov edi, ebx
	mov esi, 4
	xor eax, eax
	mov dword ptr [rbp - 80], r14d
	call qword ptr [rip + fcntl_ptr]
	vmovdqu xmm0, xmmword ptr [rip + block_ab7ce0]
	vmovups xmm1, xmmword ptr [rip + web_browser_block_ab5d70]
	mov r14, qword ptr [rip + setsockopt_ptr]
	mov edi, ebx
	mov esi, 65535
	mov edx, 4102
	lea rcx, [rbp - 224]
	mov r8d, 16
	vmovdqa xmmword ptr [rbp - 224], xmm0
	vmovaps xmmword ptr [rbp - 496], xmm1
	call r14
	mov edi, ebx
	mov esi, 65535
	mov edx, 4101
	lea rcx, [rbp - 496]
	mov r8d, 16
	call r14
	mov edi, ebx
	mov esi, 6
	mov edx, 1
	lea rcx, [rbp - 160]
	mov r8d, 4
	call r14
	mov edi, ebx
	mov esi, 65535
	mov edx, 2048
	lea rcx, [rbp - 160]
	mov r8d, 4
	call r14
	mov rdi, qword ptr [rbp - 384]
	.byte 0x67,0xe8,0xc5,0x4c,0xf9,0xff
	cmp byte ptr [rbp - 80], 0
	je .Ldf3f1
	mov edi, ebx
	call qword ptr [rip + close_ptr]
	mov r14, qword ptr [rip + clock_gettime_ptr]
	jmp .Ldf37d
.Ldf356:
	mov dword ptr [rip + web_render_status_code_v1003], 4294967294
	mov ebx, dword ptr [rbp - 64]
	test rdi, rdi
	je .Ldf38a
	.byte 0x67,0xe8,0x92,0x4c,0xf9,0xff
	jmp .Ldf38a
.Ldf370:
	mov rdi, qword ptr [rbp - 384]
	.byte 0x67,0xe8,0x83,0x4c,0xf9,0xff
.Ldf37d:
	mov dword ptr [rip + web_render_status_code_v1003], 4294967293
	mov ebx, dword ptr [rbp - 64]
.Ldf38a:
	mov dword ptr [rip + web_render_ready_state_v1003], 1
	test ebx, ebx
	jne .Ldf3b9
	mov edx, dword ptr [rip + web_render_server_port_v1003]
	mov ecx, dword ptr [rip + web_render_status_code_v1003]
	lea rdi, [rip + aWebrenderSDNot]
	lea rsi, [rip + web_render_server_host_v1003]
	xor eax, eax
	call log_printf_7eef0
.Ldf3b9:
	inc ebx
	mov edi, 4
	mov rsi, r13
	mov dword ptr [rbp - 64], ebx
	call r14
	mov rdx, r15
	imul rax, qword ptr [rbp - 336], 1000
	mulx rcx, rcx, qword ptr [rbp - 328]
	shr rcx, 18
	lea rbx, [rax + rcx + 5000]
	jmp .Ldf0ff
.Ldf3f1:
	mov r14, qword ptr [rip + clock_gettime_ptr]
	mov edi, 4
	mov rsi, r13
	mov dword ptr [rip + web_render_socket_v1003], ebx
	mov dword ptr [rip + web_render_status_code_v1003], 0
	call r14
	mov rdx, r15
	imul rax, qword ptr [rbp - 336], 1000
	mulx rcx, rcx, qword ptr [rbp - 328]
	shr rcx, 18
	add rcx, rax
	mov qword ptr [rbp - 96], rcx
.Ldf435:
	mov edi, ebx
	lea rsi, [rbp - 120]
	mov edx, 8
	lea rcx, [rbp - 96]
	call receive_webrender_bytes
	test eax, eax
	jne .Ldfc9d
	mov edx, dword ptr [rbp - 116]
	cmp edx, 4194305
	jae .Ldfd3b
	mov rsi, qword ptr [rbp - 56]
	mov edi, ebx
	lea rcx, [rbp - 96]
	call receive_webrender_bytes
	test eax, eax
	jne .Ldfc9d
	mov edi, dword ptr [rbp - 116]
	mov eax, dword ptr [rbp - 120]
	lea ecx, [rdi + 8]
	add qword ptr [rip + web_browser_long_35e7bf0], rcx
	lea ecx, [rax - 1]
	cmp ecx, 3
	ja .Ldf9c8
	lea rdx, [rip + jpt_DF4A1]
	movsxd rax, dword ptr [rdx + 4*rcx]
	add rax, rdx
	jmp rax
	mov rax, qword ptr [rbp - 56]
	cmp edi, 24
	jb .Ldfc9d
	mov esi, dword ptr [rax]
	mov edx, dword ptr [rax + 4]
	lea rdi, [rip + web_render_auth_token_v1003]
	cmp esi, 827479884
	jne .Ldfd50
	cmp edx, 1
	jne .Ldfd50
	mov rax, qword ptr [rbp - 424]
	mov dword ptr [rbp - 160], 827479884
	mov dword ptr [rbp - 384], 1
	mov rbx, rdi
	vmovups xmm0, xmmword ptr [rax]
	lea rax, [rbp - 156]
	vmovups xmmword ptr [rax], xmm0
	vmovq xmm0, qword ptr [rip + web_browser_data_35e75b0]
	vpshuflw xmm0, xmm0, 232
	vmovd dword ptr [rbp - 380], xmm0
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rbp - 376], 100
	vmovdqu ymmword ptr [rbp - 192], ymm0
	vmovdqu ymmword ptr [rbp - 224], ymm0
	vzeroupper
	call qword ptr [rip + strlen_ptr]
	cmp rax, 65
	jb .Ldfa21
	vmovdqa ymm0, ymmword ptr [rip + block_ae98e0]
	mov rdi, r13
	mov rsi, rbx
	mov rdx, rax
	mov qword ptr [rbp - 336], 0
	mov dword ptr [rbp - 232], 0
	vmovdqu ymmword ptr [rbp - 328], ymm0
	vzeroupper
	call update_sha256_836a0
	mov rdi, r13
	lea rsi, [rbp - 224]
	call finish_sha256_839d0
	jmp .Ldfa34
	mov r8, qword ptr [rbp - 56]
	cmp edi, 8
	jb .Ldfc8e
	movzx ecx, word ptr [r8 + 4]
	mov eax, dword ptr [r8]
	mov dword ptr [rbp - 132], ecx
	test ecx, ecx
	je .Ldfbc3
	mov dword ptr [rbp - 104], eax
	mov eax, 8
	xor ebx, ebx
	mov dword ptr [rbp - 100], 0
	mov qword ptr [rbp - 392], rdi
	jmp .Ldf617
.Ldf5cb:
	mov rdi, rax
	call qword ptr [rip + free_ptr]
	mov ebx, dword ptr [rbp - 64]
	mov ecx, dword ptr [rbp - 496]
	mov esi, dword ptr [rbp - 104]
	lea rdi, [rip + aWebrenderFrame_0]
	xor eax, eax
	mov edx, ebx
	call log_printf_7eef0
	mov dword ptr [rbp - 100], 1
.Ldf5f7:
	mov rax, qword ptr [rbp - 88]
	add eax, dword ptr [rbp - 80]
	mov r8, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 392]
	inc ebx
	cmp ebx, dword ptr [rbp - 132]
	je .Ldfbf4
.Ldf617:
	lea r9d, [rax + 12]
	mov ecx, edi
	mov dword ptr [rbp - 64], ebx
	sub ecx, r9d
	jb .Ldfc8e
	mov eax, eax
	mov esi, dword ptr [r8 + rax + 8]
	cmp esi, ecx
	ja .Ldfc8e
	movzx edx, word ptr [r8 + rax + 4]
	test dx, dx
	je .Ldfc8e
	movzx ecx, word ptr [r8 + rax + 6]
	test cx, cx
	je .Ldfc8e
	movzx r10d, word ptr [r8 + rax]
	movzx r11d, dx
	lea edx, [r11 + r10]
	cmp edx, dword ptr [rip + web_browser_data_35e75b0]
	jg .Ldfc8e
	movzx eax, word ptr [r8 + rax + 2]
	movzx ebx, cx
	mov qword ptr [rbp - 128], rax
	add eax, ebx
	cmp eax, dword ptr [rip + web_browser_data_35e75b4]
	jg .Ldfc8e
	mov edi, r9d
	mov dword ptr [rbp - 112], edx
	mov rdx, r13
	lea rcx, [rbp - 224]
	mov qword ptr [rbp - 88], rsi
	mov qword ptr [rbp - 72], r11
	mov qword ptr [rbp - 400], r10
	mov dword ptr [rbp - 108], eax
	mov dword ptr [rbp - 336], 0
	mov dword ptr [rbp - 224], 0
	mov dword ptr [rbp - 496], 0
	mov dword ptr [rbp - 80], r9d
	add rdi, r8
	lea r8, [rbp - 496]
	.byte 0x67,0xe8,0x52,0xf6,0x01,0x00
	test rax, rax
	je .Ldf5cb
	mov rcx, qword ptr [rbp - 72]
	cmp dword ptr [rbp - 336], ecx
	jne .Ldf5cb
	cmp dword ptr [rbp - 224], ebx
	jne .Ldf5cb
	lea rdi, [rip + web_render_lock_v1003]
	mov qword ptr [rbp - 72], rax
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov r11, qword ptr [rbp - 72]
	mov edi, dword ptr [rbp - 224]
	mov r10, qword ptr [rbp - 400]
	mov rbx, qword ptr [rbp - 128]
	test edi, edi
	jle .Ldf7bc
	mov esi, dword ptr [rbp - 336]
	mov eax, r10d
	mov ecx, ebx
	xor edx, edx
	jmp .Ldf74e
.Ldf740:
	inc rdx
	movsxd r8, edi
	inc rcx
	cmp rdx, r8
	jge .Ldf7bc
.Ldf74e:
	test esi, esi
	jle .Ldf740
	movsxd rdi, dword ptr [rip + web_browser_data_35e75b0]
	mov esi, esi
	xor r9d, r9d
	imul rsi, rdx
	imul rdi, rcx
	lea r8, [rsi + 2*rsi]
	add r8, r11
	add rdi, rax
	shl rdi, 2
	add rdi, qword ptr [rip + data_35e75b8]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Ldf780:
	movzx esi, byte ptr [r8]
	mov byte ptr [rdi + 4*r9], sil
	movzx esi, byte ptr [r8 + 1]
	mov byte ptr [rdi + 4*r9 + 1], sil
	movzx esi, byte ptr [r8 + 2]
	add r8, 3
	mov byte ptr [rdi + 4*r9 + 2], sil
	mov byte ptr [rdi + 4*r9 + 3], -1
	inc r9
	mov esi, dword ptr [rbp - 336]
	cmp r9d, esi
	jl .Ldf780
	mov edi, dword ptr [rbp - 224]
	jmp .Ldf740
.Ldf7bc:
	mov eax, dword ptr [rip + web_render_update_count_v1003]
	mov ecx, dword ptr [rip + web_render_frame_counter_v1003]
	cmp eax, ecx
	jle .Ldf808
	mov edx, dword ptr [rbp - 112]
	cmp dword ptr [rip + web_render_frame_width_v1003], r10d
	jle .Ldf7df
	mov dword ptr [rip + web_render_frame_width_v1003], r10d
.Ldf7df:
	cmp ecx, ebx
	mov rcx, rbx
	mov ebx, dword ptr [rbp - 64]
	jle .Ldf7ef
	mov dword ptr [rip + web_render_frame_counter_v1003], ecx
.Ldf7ef:
	cmp edx, dword ptr [rip + web_browser_int_35e75d0]
	jle .Ldf7fd
	mov dword ptr [rip + web_browser_int_35e75d0], edx
.Ldf7fd:
	mov ecx, dword ptr [rbp - 108]
	cmp ecx, eax
	mov eax, ecx
	jg .Ldf824
	jmp .Ldf82a
.Ldf808:
	mov eax, dword ptr [rbp - 112]
	mov dword ptr [rip + web_render_frame_width_v1003], r10d
	mov dword ptr [rip + web_render_frame_counter_v1003], ebx
	mov ebx, dword ptr [rbp - 64]
	mov dword ptr [rip + web_browser_int_35e75d0], eax
	mov eax, dword ptr [rbp - 108]
.Ldf824:
	mov dword ptr [rip + web_render_update_count_v1003], eax
.Ldf82a:
	lea rdi, [rip + web_render_lock_v1003]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov rdi, qword ptr [rbp - 72]
	call qword ptr [rip + free_ptr]
	jmp .Ldf5f7
	cmp edi, 20
	jb .Ldfa19
	mov rax, qword ptr [rbp - 56]
	movzx ebx, word ptr [rax + 12]
	movzx r8d, word ptr [rax + 14]
	movzx ecx, word ptr [rax + 16]
	lea rsi, [rbx + 20]
	lea edx, [rsi + r8]
	lea eax, [rdx + rcx]
	cmp eax, edi
	ja .Ldfa19
	lea rdi, [rip + web_render_lock_v1003]
	mov qword ptr [rbp - 88], rcx
	mov qword ptr [rbp - 64], rdx
	mov qword ptr [rbp - 80], rsi
	mov qword ptr [rbp - 72], r8
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov rcx, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 408]
	cmp bx, 1023
	lea rdi, [rip + web_browser_data_35e75ec]
	vmovd xmm0, dword ptr [rcx + 4]
	mov eax, dword ptr [rcx]
	mov dword ptr [rip + web_render_server_info_v1003], eax
	mov eax, dword ptr [rcx + 8]
	mov ecx, 1023
	cmovae ebx, ecx
	movzx edx, bx
	mov qword ptr [rbp - 128], rdx
	vpmovzxwd xmm0, xmm0
	vmovq qword ptr [rip + web_browser_data_35e75e0], xmm0
	mov dword ptr [rip + web_browser_data_35e75e8], eax
	mov rax, qword ptr [rip + memcpy_ptr]
	call rax
	mov rax, qword ptr [rbp - 128]
	lea rbx, [rip + web_render_server_host_v1003]
	mov ecx, 255
	mov rsi, qword ptr [rbp - 80]
	lea rdi, [rip + web_browser_block_35e79ec]
	mov byte ptr [rax + rbx + 508], 0
	mov rax, qword ptr [rbp - 72]
	cmp ax, 255
	cmovae eax, ecx
	add rsi, qword ptr [rbp - 56]
	movzx ebx, ax
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	lea rax, [rip + web_render_server_host_v1003]
	mov ecx, 255
	mov esi, dword ptr [rbp - 64]
	lea rdi, [rip + web_browser_block_35e7aec]
	mov byte ptr [rbx + rax + 1532], 0
	mov rax, qword ptr [rbp - 88]
	cmp ax, 255
	cmovae eax, ecx
	add rsi, qword ptr [rbp - 56]
	movzx edx, ax
	mov rbx, rdx
	call qword ptr [rip + memcpy_ptr]
	lea rax, [rip + web_render_server_host_v1003]
	lea rdi, [rip + web_render_lock_v1003]
	mov byte ptr [rbx + rax + 1788], 0
	mov dword ptr [rip + has_web_render_update_v1003], 1
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov ebx, dword ptr [rbp - 44]
	jmp .Ldf435
	mov dword ptr [rip + is_web_render_connected_v1003], 1
	mov dword ptr [rip + web_render_ready_state_v1003], 0
	mov dword ptr [rip + is_web_render_idle_v1003], 0
	lea rdi, [rip + aWebrenderConne]
	lea rsi, [rip + web_render_server_host_v1003]
	xor eax, eax
	mov edx, dword ptr [rip + web_render_server_port_v1003]
	call log_printf_7eef0
	mov ebx, dword ptr [rbp - 44]
	jmp .Ldf435
.Ldf9c8:
	cmp eax, 5
	sete al
	cmp edi, 4
	setae cl
	and cl, al
	cmp cl, 1
	jne .Ldfa19
	mov rax, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 416]
	cmp edi, 4194303
	mov ecx, 4194303
	cmovae edi, ecx
	mov ebx, dword ptr [rax]
	mov byte ptr [rax + rdi], 0
	lea rdi, [rip + aWebrenderServe]
	xor eax, eax
	mov esi, ebx
	call log_printf_7eef0
	cmp ebx, 1
	jne .Ldfa19
	mov dword ptr [rip + is_web_render_idle_v1003], 1
.Ldfa19:
	mov ebx, dword ptr [rbp - 44]
	jmp .Ldf435
.Ldfa21:
	lea rdi, [rbp - 224]
	mov rsi, rbx
	mov rdx, rax
	call qword ptr [rip + memcpy_ptr]
.Ldfa34:
	vmovaps ymm1, ymmword ptr [rip + block_aeb480]
	mov edx, 64
	mov rdi, r13
	lea rsi, [rbp - 496]
	mov qword ptr [rbp - 336], 0
	mov dword ptr [rbp - 232], 0
	vxorps ymm0, ymm1, ymmword ptr [rbp - 224]
	vxorps ymm1, ymm1, ymmword ptr [rbp - 192]
	vmovups ymmword ptr [rbp - 496], ymm0
	vmovups ymmword ptr [rbp - 464], ymm1
	vmovaps ymm1, ymmword ptr [rip + block_ae98e0]
	vmovups ymmword ptr [rbp - 328], ymm1
	vzeroupper
	call update_sha256_836a0
	mov edx, 20
	mov rdi, r13
	lea rsi, [rbp - 160]
	call update_sha256_836a0
	lea rbx, [rbp - 528]
	mov rdi, r13
	mov rsi, rbx
	call finish_sha256_839d0
	vmovdqa ymm1, ymmword ptr [rip + block_aea4e0]
	mov edx, 64
	mov rdi, r13
	lea rsi, [rbp - 496]
	mov qword ptr [rbp - 336], 0
	mov dword ptr [rbp - 232], 0
	vpxor ymm0, ymm1, ymmword ptr [rbp - 224]
	vpxor ymm1, ymm1, ymmword ptr [rbp - 192]
	vmovdqu ymmword ptr [rbp - 496], ymm0
	vmovdqu ymmword ptr [rbp - 464], ymm1
	vmovaps ymm1, ymmword ptr [rip + block_ae98e0]
	vmovups ymmword ptr [rbp - 328], ymm1
	vzeroupper
	call update_sha256_836a0
	mov edx, 32
	mov rdi, r13
	mov rsi, rbx
	call update_sha256_836a0
	mov rdi, r13
	lea rsi, [rbp - 372]
	call finish_sha256_839d0
	movabs rax, 188978561153
	lea rdi, [rip + data_35e75a8]
	mov qword ptr [rbp - 336], rax
	call qword ptr [rip + pthread_mutex_lock_ptr]
	xor ebx, ebx
.Ldfb61:
	cmp rbx, 8
	jge .Ldfb8f
	mov edi, dword ptr [rbp - 44]
	mov edx, 8
	lea rsi, [rbp + rbx - 336]
	xor ecx, ecx
	sub rdx, rbx
	call qword ptr [rip + send_ptr]
	add rbx, rax
	test rax, rax
	jg .Ldfb61
	jmp .Ldfc7f
.Ldfb8f:
	xor ebx, ebx
.Ldfb91:
	cmp rbx, 44
	jge .Ldfc6a
	mov edi, dword ptr [rbp - 44]
	mov edx, 44
	lea rsi, [rbp + rbx - 384]
	xor ecx, ecx
	sub rdx, rbx
	call qword ptr [rip + send_ptr]
	add rbx, rax
	test rax, rax
	jg .Ldfb91
	jmp .Ldfc7f
.Ldfbc3:
	lea rdi, [rip + web_render_lock_v1003]
	mov ebx, eax
	call qword ptr [rip + pthread_mutex_lock_ptr]
	lea rdi, [rip + web_render_lock_v1003]
	mov dword ptr [rip + web_browser_int_35e75d8], ebx
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	inc qword ptr [rip + web_render_message_count_v1003]
	mov ebx, dword ptr [rbp - 44]
	jmp .Ldf435
.Ldfbf4:
	lea rbx, [rip + web_render_lock_v1003]
	mov rdi, rbx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov eax, dword ptr [rbp - 104]
	mov rdi, rbx
	mov dword ptr [rip + web_browser_int_35e75d8], eax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	inc qword ptr [rip + web_render_message_count_v1003]
	cmp dword ptr [rbp - 100], 0
	je .Ldfa19
	lea rdi, [rip + data_35e75a8]
	mov qword ptr [rbp - 336], 135
	call qword ptr [rip + pthread_mutex_lock_ptr]
	xor ebx, ebx
.Ldfc41:
	cmp rbx, 7
	jg .Ldfc6a
	mov edi, dword ptr [rbp - 44]
	mov edx, 8
	lea rsi, [rbp + rbx - 336]
	xor ecx, ecx
	sub rdx, rbx
	call qword ptr [rip + send_ptr]
	add rbx, rax
	test rax, rax
	jg .Ldfc41
.Ldfc6a:
	lea rdi, [rip + data_35e75a8]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov ebx, dword ptr [rbp - 44]
	jmp .Ldf435
.Ldfc7f:
	lea rdi, [rip + data_35e75a8]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	jmp .Ldfc9a
.Ldfc8e:
	lea rdi, [rip + aWebrenderBadFr]
	call log_line_7ede0
.Ldfc9a:
	mov ebx, dword ptr [rbp - 44]
.Ldfc9d:
	mov edi, ebx
	mov dword ptr [rip + web_render_socket_v1003], 4294967295
	call qword ptr [rip + close_ptr]
	cmp dword ptr [rip + is_web_render_connected_v1003], 0
	je .Ldfcda
	mov rdx, qword ptr [rip + web_browser_long_35e7bf0]
	mov rsi, qword ptr [rip + web_render_message_count_v1003]
	lea rdi, [rip + aWebrenderDisco]
	xor eax, eax
	shr rdx, 10
	call log_printf_7eef0
	jmp .Ldfce4
.Ldfcda:
	mov dword ptr [rip + web_render_ready_state_v1003], 1
.Ldfce4:
	mov edi, 4
	mov rsi, r13
	mov dword ptr [rip + is_web_render_connected_v1003], 0
	call r14
	mov rdx, r15
	imul rax, qword ptr [rbp - 336], 1000
	mulx rcx, rcx, qword ptr [rbp - 328]
	shr rcx, 18
	cmp dword ptr [rip + is_web_render_idle_v1003], 0
	mov dword ptr [rbp - 64], 0
	lea rdx, [rcx + rax + 2000]
	lea rbx, [rcx + rax + 60000]
	cmove rbx, rdx
	jmp .Ldf0ff
.Ldfd3b:
	lea rdi, [rip + aWebrenderMessa]
	mov esi, edx
	xor eax, eax
	call log_printf_7eef0
	jmp .Ldfc9d
.Ldfd50:
	lea rdi, [rip + aWebrenderNotAW]
	xor eax, eax
	call log_printf_7eef0
	jmp .Ldfc9d
.Ldfd63:
	mov rdi, qword ptr [rbp - 56]
	call qword ptr [rip + free_ptr]
	xor eax, eax
	add rsp, 488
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
	.size webrender_client_thread, . - webrender_client_thread
.endif

// Sends a type and length header plus payload to the render server under a lock.
.ifndef FROM_C_send_webrender_message
	.section .text.send_webrender_message,"ax",@progbits
	.globl send_webrender_message
	.type send_webrender_message,@function
send_webrender_message:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov dword ptr [rbp - 48], esi
	mov dword ptr [rbp - 44], ecx
	test edi, edi
	js .Ldfdf5
	mov r14d, edi
	lea rdi, [rip + data_35e75a8]
	mov r15d, ecx
	mov rbx, rdx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov r12, qword ptr [rip + send_ptr]
	xor r13d, r13d
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldfdd0:
	cmp r13, 7
	jg .Ldfdfd
	mov edx, 8
	lea rsi, [rbp + r13 - 48]
	mov edi, r14d
	xor ecx, ecx
	sub rdx, r13
	call r12
	add r13, rax
	test rax, rax
	jg .Ldfdd0
	jmp .Ldfe2e
.Ldfdf5:
	mov r15d, 4294967295
	jmp .Ldfe41
.Ldfdfd:
	mov r13d, r15d
	xor r15d, r15d
	add r13, rbx
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldfe10:
	cmp rbx, r13
	jae .Ldfe34
	mov rdx, r13
	mov edi, r14d
	mov rsi, rbx
	xor ecx, ecx
	sub rdx, rbx
	call r12
	add rbx, rax
	test rax, rax
	jg .Ldfe10
.Ldfe2e:
	mov r15d, 4294967295
.Ldfe34:
	lea rdi, [rip + data_35e75a8]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
.Ldfe41:
	mov eax, r15d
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
	int3
	.size send_webrender_message, . - send_webrender_message
.endif

// Receives an exact number of bytes, pinging while the server is silent.
.ifndef FROM_C_receive_webrender_bytes
	.section .text.receive_webrender_bytes,"ax",@progbits
	.globl receive_webrender_bytes
	.type receive_webrender_bytes,@function
receive_webrender_bytes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 80], rcx
	test edx, edx
	je .Le0093
	mov rbx, qword ptr [rip + recv_ptr]
	mov r15, qword ptr [rip + __error_ptr]
	mov r14d, edx
	mov r12, rsi
	mov dword ptr [rbp - 44], edi
	jmp .Ldff74
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ldff30:
	mov edi, 4
	lea rsi, [rbp - 72]
	add r12, rax
	sub r14d, eax
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 72], 1000
	mulx rcx, rcx, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 80]
	shr rcx, 18
	add rcx, rax
	mov qword ptr [rdx], rcx
	test r14d, r14d
	je .Le0093
.Ldff74:
	mov edi, dword ptr [rbp - 44]
	mov edx, r14d
	mov rsi, r12
	xor ecx, ecx
	call rbx
	test rax, rax
	jg .Ldff30
	mov r13d, 4294967295
	mov qword ptr [rbp - 56], r12
	jns .Le0096
	mov r12, r15
	call r12
	cmp dword ptr [rax], 35
	je .Ldffb5
	call r15
	cmp dword ptr [rax], 35
	je .Ldffb5
	call r15
	cmp dword ptr [rax], 4
	jne .Le0096
.Ldffb5:
	cmp dword ptr [rip + is_web_render_running_v1003], 0
	je .Le0096
	mov edi, 4
	lea rsi, [rbp - 72]
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rcx, qword ptr [rbp - 72], 1000
	mulx rax, rax, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 80]
	shr rax, 18
	add rax, rcx
	mov rcx, rax
	sub rcx, qword ptr [rdx]
	cmp rcx, 44999
	ja .Le0096
	cmp rcx, 15000
	jb .Le0083
	mov rcx, rax
	sub rcx, qword ptr [rip + web_browser_long_5235280]
	cmp rcx, 15000
	jb .Le0083
	lea rdi, [rip + data_35e75a8]
	mov qword ptr [rip + web_browser_long_5235280], rax
	mov qword ptr [rbp - 72], 136
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov r15d, dword ptr [rbp - 44]
	xor r13d, r13d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le0050:
	cmp r13, 7
	jg .Le0076
	mov edx, 8
	lea rsi, [rbp + r13 - 72]
	mov edi, r15d
	xor ecx, ecx
	sub rdx, r13
	call qword ptr [rip + send_ptr]
	add r13, rax
	test rax, rax
	jg .Le0050
.Le0076:
	lea rdi, [rip + data_35e75a8]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
.Le0083:
	mov r15, r12
	mov r12, qword ptr [rbp - 56]
	test r14d, r14d
	jne .Ldff74
.Le0093:
	xor r13d, r13d
.Le0096:
	mov eax, r13d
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
	.size receive_webrender_bytes, . - receive_webrender_bytes
.endif
