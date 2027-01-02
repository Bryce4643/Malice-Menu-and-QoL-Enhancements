// The exact code of menu/hud.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Unsure: puts one patched game pointer back if it still holds the menu's value.
.ifndef FROM_C_restore_patched_pointer
	.section .text.restore_patched_pointer,"ax",@progbits
	.globl restore_patched_pointer
	.type restore_patched_pointer,@function
restore_patched_pointer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	movsxd rax, edi
	lea r14, [rip + data_2d3ba0]
	mov rcx, rax
	shl rcx, 4
	cmp qword ptr [rcx + r14 + 8], 0
	je .Le07e7
	imul r12, rax, 24
	lea r15, [rip + data_222490]
	mov rbx, rsi
	add r14, rcx
	mov rdi, qword ptr [r12 + r15]
	call read_game_global_pointer
	cmp qword ptr [r14], rax
	jne .Le07e7
	add r15, r12
	mov rcx, qword ptr [r14 + 8]
	mov rax, rbx
	mov rdx, qword ptr [r15 + 8]
	lock
	cmpxchg qword ptr [rcx], rdx
.Le07e7:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size restore_patched_pointer, . - restore_patched_pointer
.endif

// Unsure: restores all three patched game pointers.
.ifndef FROM_C_restore_all_patched_pointers
	.section .text.restore_all_patched_pointers,"ax",@progbits
	.globl restore_all_patched_pointers
	.type restore_all_patched_pointers,@function
restore_all_patched_pointers:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	lea r14, [rip + data_2227e0]
	xor ebx, ebx
.Le0800:
	cmp rbx, 3
	je .Le0819
	mov rsi, qword ptr [r14]
	mov edi, ebx
	call restore_patched_pointer
	inc rbx
	add r14, 8
	jmp .Le0800
.Le0819:
	pop rbx
	pop r14
	pop rbp
	ret
	.globl inside_e081e
inside_e081e:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	movabs r14, 627065228760
	lock
	inc dword ptr [r14]
	cmp byte ptr [GAME_EB99700], 0
	jne .Le085e
	cmp byte ptr [GAME_EB586B2], 0
	jne .Le085e
	cmp byte ptr [GAME_EB99701], 0
	jne .Le085e
	test byte ptr [GAME_C742D72], 1
	jne .Le0888
.Le085e:
	xor r15d, r15d
.Le0861:
	mov eax, GAME_CODE_6EA4F90
	call rax
	mov ebx, eax
	test r15b, r15b
	jne .Le0877
	push 1
	pop rdi
	call update_ped_poses_each_frame
.Le0877:
	lock
	dec dword ptr [r14]
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Le0888:
	test byte ptr [GAME_C742D78], 1
	sete r15b
	jmp .Le0861
	.globl inside_e0896
inside_e0896:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	movabs r14, 627065228760
	mov rbx, rdi
	lock
	inc dword ptr [r14]
	push 2
	pop rdi
	call update_ped_poses_each_frame
	mov eax, GAME_CODE_6658B00
	mov rdi, rbx
	call rax
	lock
	dec dword ptr [r14]
	pop rbx
	pop r14
	pop rbp
	ret
	.globl inside_e08c9
inside_e08c9:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	movabs rax, 627065228760
	mov r13, rdi
	lock
	inc dword ptr [rax]
	cmp dword ptr [rip + int_2d3b90], 0
	je .Le091f
	lea r14, [rbp - 80]
	lea r15, [rbp - 104]
	lea r12, [rbp - 64]
	lea rcx, [rbp - 96]
	mov rdi, r14
	mov rsi, r15
	mov rdx, r12
	call get_game_pool_arrays
	mov rdx, qword ptr [r12]
	mov rsi, qword ptr [r14]
	mov ecx, dword ptr [r15]
	mov eax, eax
	jmp .Le0923
.Le091f:
	xor ecx, ecx
	xor eax, eax
.Le0923:
	add rsi, 24
	shl eax, 2
	xor edi, edi
	lea r9, [rip + hud_data_2d3bd0]
.Le0933:
	cmp rax, rdi
	je .Le0961
	mov r8d, dword ptr [r9 + 4*rdi]
	test r8d, r8d
	je .Le0958
	cmp r8d, dword ptr [rdx + rdi]
	jne .Le0958
	mov r8d, dword ptr [r9 + 4*rdi + 12]
	mov dword ptr [rsi + 8], r8d
	mov r8, qword ptr [r9 + 4*rdi + 4]
	mov qword ptr [rsi], r8
.Le0958:
	add rdi, 4
	add rsi, rcx
	jmp .Le0933
.Le0961:
	cmp dword ptr [rip + int_2d3b90], 0
	je .Le0984
	lea rdi, [rip + hud_data_2d3bd0]
	mov ecx, 256
	xor eax, eax
	rep stosd dword ptr es:[rdi], eax
	mov dword ptr [rip + int_2d3b90], 0
.Le0984:
	xor edi, edi
	movabs r15, 627065228928
	xor r14d, r14d
	call write_game_flag_byte
	mov eax, GAME_CODE_5F202C0
	mov rdi, r13
	call rax
	mov byte ptr [rbp - 41], al
	push 1
	pop rdi
	call write_game_flag_byte
	mov ecx, dword ptr [r15 - 12]
	xor edx, edx
	cmp dword ptr [r15 - 16], 0
	mov eax, 0
	setne dl
	shl edx, 5
	test ecx, ecx
	je .Le09cf
	mov eax, 544
	and eax, dword ptr [r15]
.Le09cf:
	mov esi, eax
	and qword ptr [rbp - 76], 0
	or esi, edx
	mov dword ptr [rbp - 80], esi
	mov esi, dword ptr [r15 - 28]
	test ecx, ecx
	je .Le09e6
	mov r14d, dword ptr [r15]
.Le09e6:
	or esi, r14d
	or esi, edx
	mov dword ptr [rbp - 64], esi
	mov edx, dword ptr [r15 - 24]
	test ecx, ecx
	je .Le09fa
	or edx, dword ptr [r15 + 4]
.Le09fa:
	mov dword ptr [rbp - 60], edx
	or esi, eax
	xor r14d, r14d
	mov ecx, dword ptr [r15 - 20]
	or esi, edx
	mov dword ptr [rbp - 52], edx
	or esi, ecx
	mov dword ptr [rbp - 56], ecx
	mov dword ptr [rbp - 48], ecx
	je .Le0a48
	lea rbx, [rbp - 104]
	lea r15, [rbp - 112]
	lea r12, [rbp - 96]
	lea r13, [rbp - 108]
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r12
	mov rcx, r13
	call get_game_pool_arrays
	mov rdi, qword ptr [r12]
	mov esi, dword ptr [r13]
	mov rdx, qword ptr [rbx]
	mov ecx, dword ptr [r15]
	mov eax, eax
	jmp .Le0a4c
.Le0a48:
	xor ecx, ecx
	xor eax, eax
.Le0a4c:
	mov r8, qword ptr [GAME_E0DBCB0]
	lea r9, [rdx + 24]
	lea r10, [rip + hud_data_2d3bd4]
	mov qword ptr [rbp - 88], r8
.Le0a63:
	cmp r14, rax
	je .Le0b0e
	mov r11d, dword ptr [rdi + 4*r14]
	andn r13d, r11d, esi
	je .Le0a83
.Le0a77:
	inc r14
	add r9, rcx
	add r10, 16
	jmp .Le0a63
.Le0a83:
	mov r12, r14
	mov r8, qword ptr [rbp - 88]
	lea r13, [rbp - 80]
	mov ebx, 0
	imul r12, rcx
	cmp qword ptr [rdx + r12 + 8], r8
	lea r8, [rbp - 64]
	cmove r13, r8
	cmove ebx, dword ptr [rbp - 52]
	mov r8d, 0
	cmove r8d, dword ptr [rbp - 48]
	mov r15d, dword ptr [r13]
	and r15d, dword ptr [rdx + r12 + 24]
	and ebx, dword ptr [rdx + r12 + 28]
	and r8d, dword ptr [rdx + r12 + 32]
	or ebx, r15d
	or r8d, ebx
	je .Le0a77
	mov r8, r14
	lea rbx, [rip + hud_data_2d3bd0]
	shl r8, 4
	mov dword ptr [r8 + rbx], r11d
	xor r11d, r11d
	mov dword ptr [rip + int_2d3b90], 1
.Le0aed:
	cmp r11, 3
	je .Le0a77
	mov r8d, dword ptr [r9 + 4*r11]
	mov ebx, dword ptr [r13 + 4*r11]
	mov dword ptr [r10 + 4*r11], r8d
	andn r8d, ebx, r8d
	mov dword ptr [r9 + 4*r11], r8d
	inc r11
	jmp .Le0aed
.Le0b0e:
	movabs rax, 627065228760
	lock
	dec dword ptr [rax]
	mov al, byte ptr [rbp - 41]
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size restore_all_patched_pointers, . - restore_all_patched_pointers
.endif

// Unsure: fills a few fields and calls a function on a game interface.
.ifndef FROM_C_call_game_hud_method
	.section .text.call_game_hud_method,"ax",@progbits
	.globl call_game_hud_method
	.type call_game_hud_method,@function
call_game_hud_method:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov r12, rdi
	mov edi, GAME_B3B1B18
	vmovss dword ptr [rbp - 36], xmm0
	mov r15d, ecx
	mov r14d, edx
	mov rbx, rsi
	call read_game_global_pointer
	test rax, rax
	je .L11fe31
	cmp byte ptr [GAME_B3A9500], 0
	je .L11fe31
	vmovss xmm0, dword ptr [rbp - 36]
	mov dword ptr [rbx + 44], r15d
	mov dword ptr [rbx + 64], r14d
	mov rdi, rax
	mov rsi, rbx
	mov rax, r12
	vmovss dword ptr [rbx + 68], xmm0
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp rax
.L11fe31:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size call_game_hud_method, . - call_game_hud_method
.endif

// Unsure: returns the first listed slot that is set but not yet active.
.ifndef FROM_C_find_first_idle_slot
	.section .text.find_first_idle_slot,"ax",@progbits
	.globl find_first_idle_slot
	.type find_first_idle_slot,@function
find_first_idle_slot:
	xor ecx, ecx
	push -1
	pop rdx
	lea rsi, [rip + hud_data_26581e]
.L1857c1:
	cmp rcx, 11
	je .L1857fc
	movsx eax, byte ptr [rcx + rsi]
	cmp rcx, 3
	jne .L1857da
	test byte ptr [rdi + 5516], 1
	je .L1857f7
.L1857da:
	movsxd r8, eax
	shl r8, 5
	cmp dword ptr [rdi + r8 + 5128], 0
	je .L1857f7
	cmp byte ptr [rdi + r8 + 5152], 0
	je .L1857fe
.L1857f7:
	inc rcx
	jmp .L1857c1
.L1857fc:
	mov eax, edx
.L1857fe:
	ret
	.size find_first_idle_slot, . - find_first_idle_slot
.endif

// Unsure: waits some frames for the draw object, then clears hook state.
.ifndef FROM_C_finish_render_shutdown
	.section .text.finish_render_shutdown,"ax",@progbits
	.globl finish_render_shutdown
	.type finish_render_shutdown,@function
finish_render_shutdown:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rip + original_portal_phase]
	mov qword ptr [rip + portal_view_phase_pointer], 0
	test rbx, rbx
	je .L1a8995
	cmp dword ptr [rip + is_render_shutdown_started], 0
	jne .L1a8964
	and dword ptr [rip + render_shutdown_wait_frames], 0
.L1a8964:
	cmp qword ptr [rbx + 1888], 0
	je .L1a899c
	mov eax, dword ptr [rip + render_shutdown_wait_frames]
	lea ecx, [rax + 1]
	mov dword ptr [rip + render_shutdown_wait_frames], ecx
	cmp eax, 59
	ja .L1a899c
	cmp dword ptr [rip + is_render_shutdown_started], 0
	jne .L1a8995
	mov dword ptr [rip + is_render_shutdown_started], 1
.L1a8995:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L1a899c:
	cmp dword ptr [rip + int_2cd648], 0
	je .L1a89aa
	call reset_portal_view_globals
.L1a89aa:
	mov dword ptr [rip + int_2cd648], 0
	mov dword ptr [rip + int_2c902c], 4294967295
	mov rdi, rbx
	and qword ptr [rip + long_2cd7c0], 0
	and qword ptr [rip + long_2cd938], 0
	add rsp, 8
	pop rbx
	pop rbp
	jmp remove_portal_view_phase
	.size finish_render_shutdown, . - finish_render_shutdown
.endif

// Restores the hooked function table and clears render callbacks.
.ifndef FROM_C_remove_render_hook
	.section .text.remove_render_hook,"ax",@progbits
	.globl remove_render_hook
	.type remove_render_hook,@function
remove_render_hook:
	mov rax, qword ptr [rip + render_hook_slot]
	test rax, rax
	je .L1a9753
	mov rcx, qword ptr [rax]
	lea rdx, [rip + data_2f61f0]
	cmp rcx, rdx
	jne .L1a9753
	mov rcx, qword ptr [rip + long_2f61c8]
	mov qword ptr [rax], rcx
.L1a9753:
	and qword ptr [rip + render_hook_slot], 0
	xor eax, eax
	mov dword ptr [rip + portal_render_hook_slot], 4294967295
	mov qword ptr [rip + portal_view_phase_pointer], rax
	mov qword ptr [rip + portal_render_callback], rax
	ret
	.size remove_render_hook, . - remove_render_hook
.endif

// Unsure: checks a helper state or a game flag.
.ifndef FROM_C_is_overlay_blocking_screen
	.section .text.is_overlay_blocking_screen,"ax",@progbits
	.globl is_overlay_blocking_screen
	.type is_overlay_blocking_screen,@function
is_overlay_blocking_screen:
	movabs rax, 627065227264
	xor ecx, ecx
	mov rax, qword ptr [rax]
	test rax, rax
	je .L1be03b
	add rax, 64800
	je .L1be03b
	mov edx, dword ptr [rax]
	cmp edx, 827084367
	jne .L1be03b
	mov al, byte ptr [rax + 20]
	xor ecx, ecx
	add al, -3
	cmp al, 6
	setb cl
.L1be03b:
	cmp dword ptr [rip + player_state_flags], 0
	push 1
	pop rax
	cmove eax, ecx
	ret
	.size is_overlay_blocking_screen, . - is_overlay_blocking_screen
.endif

// Draws and updates the speedometer with needle, digits and neon.
.ifndef FROM_C_draw_speedometer
	.section .text.draw_speedometer,"ax",@progbits
	.globl draw_speedometer
	.type draw_speedometer,@function
draw_speedometer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 600
	movabs r14, 627065229320
	cmp qword ptr [r14 - 2056], 0
	je .L1dee59
	mov ebx, 40448
	add rbx, qword ptr [r14 - 2056]
	je .L1dee59
	mov r13, rdi
	mov rax, qword ptr [rbx]
	cmp rax, qword ptr [r14]
	jne .L1db8ab
	cmp dword ptr [rbx + 32], 0
	je .L1db8c0
	lea rdi, [rbx + 8]
	call is_flash_object_valid
	test eax, eax
	jne .L1db8c0
.L1db8ab:
	mov edx, 248
	mov rdi, rbx
	xor esi, esi
	call memset
	mov rax, qword ptr [r14]
	mov qword ptr [rbx], rax
.L1db8c0:
	cmp dword ptr [rip + speedometer_style], 0
	mov r14b, 1
	je .L1db920
	mov eax, dword ptr [rip + speedometer_unit_choice]
	cmp eax, 1
	jne .L1db920
	lea rdi, [rip + aSpeedo]
	lea rdx, [rbp - 184]
	xor esi, esi
	xor r14d, r14d
	call get_data_file_entry
	test rax, rax
	je .L1db920
	mov r12, rax
	cmp rax, qword ptr [rip + speedometer_movie]
	je .L1dc13c
	mov esi, dword ptr [rbp - 184]
	mov rdi, r12
	call is_valid_speedo_font
	xor ecx, ecx
	test eax, eax
	sete r14b
	cmove r12, rcx
	jmp .L1db923
.L1db920:
	xor r12d, r12d
.L1db923:
	mov rax, r12
	mov qword ptr [rbp - 192], rbx
	test r12, r12
	jne .L1db939
	mov rax, qword ptr [rip + speedometer_movie]
.L1db939:
	mov qword ptr [rip + speedometer_movie], rax
	lea rdi, [rbp - 168]
	lea rsi, [rbp - 200]
	vcvtsi2sd xmm0, xmm15, dword ptr [rip + speedometer_position_setting]
	vmulsd xmm0, xmm0, qword ptr [rip + long_2439f0]
	vmovsd qword ptr [rbp - 112], xmm0
	vaddsd xmm0, xmm0, xmm0
	vmovapd xmm1, xmm0
	vmovsd qword ptr [rbp - 80], xmm0
	call get_speedo_position
	xor ebx, ebx
	test r12, r12
	je .L1db9bb
	cmp dword ptr [rip + speedometer_speed_value], 0
	js .L1db9bb
	cmp dword ptr [rip + is_speedometer_suppressed], 0
	jne .L1db9bb
	call is_hud_allowed_now
	test eax, eax
	je .L1db9bb
	push 8
	pop rsi
	vmovsd xmm0, qword ptr [rbp - 80]
	lea rdx, [rbp - 168]
	lea rcx, [rbp - 200]
	mov rdi, r13
	vmovapd xmm1, xmm0
	call track_game_menu_widgets
	mov ebx, eax
.L1db9bb:
	vmovsd xmm2, qword ptr [rbp - 112]
	lea rsi, [rip + hud_pointer_2cc428]
	lea rcx, [rip + hud_data_2c5350]
	vaddsd xmm0, xmm2, qword ptr [rbp - 168]
	vaddsd xmm1, xmm2, qword ptr [rbp - 200]
	vdivsd xmm2, xmm2, qword ptr [rip + hud_long_243e28]
	vcvtsi2sd xmm3, xmm15, dword ptr [rip + speedometer_size_percent]
	vdivsd xmm3, xmm3, qword ptr [rip + long_2436a8]
	push 4
	pop r8
	mov rdi, r13
	mov edx, ebx
	mov r9d, 526864
	call draw_live_overlay_picture
	mov qword ptr [rbp - 48], r13
	test eax, eax
	je .L1dbb40
	mov qword ptr [rbp - 112], r12
	cmp eax, 2
	jne .L1dbb58
	lea rbx, [rip + hud_data_318460]
	push 7
	pop r12
	mov r13, qword ptr [rbp - 48]
	lea r14, [rip + aFlashDisplaySh]
	lea r15, [rip + data_24ec6d]
.L1dba40:
	sub r12, 1
	jb .L1dba8d
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r14
	call create_flash_object
	test eax, eax
	je .L1dba87
	mov rdi, r13
	lea rsi, [rip + hud_data_2cc438]
	lea rdx, [rip + aAddchild]
	mov rcx, rbx
	push 1
	pop r8
	call invoke_flash_method
	lea rcx, [rbx + 48]
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r15
	call get_flash_member
.L1dba87:
	add rbx, 96
	jmp .L1dba40
.L1dba8d:
	mov r14, qword ptr [rbp - 48]
	lea rsi, [rip + hud_data_3184c0]
	lea rdx, [rip + aMask]
	lea rcx, [rip + hud_data_318520]
	mov rdi, r14
	call set_flash_member
	vmovsd xmm0, qword ptr [rip + long_242ba8]
	vmovsd xmm2, qword ptr [rip + hud_long_243628]
	vmovsd xmm3, qword ptr [rip + long_243ed8]
	vmovsd xmm4, qword ptr [rip + hud_long_2432c0]
	lea rbx, [rip + hud_data_3185b0]
	vxorpd xmm1, xmm1, xmm1
	mov rdi, r14
	xor edx, edx
	mov rsi, rbx
	call draw_rotated_quad
	vmovq xmm0, qword ptr [rip + long_243370]
	vmovsd xmm2, qword ptr [rip + hud_long_243510]
	vmovsd xmm3, qword ptr [rip + hud_long_243f60]
	vmovsd xmm4, qword ptr [rip + hud_long_243028]
	vxorpd xmm1, xmm1, xmm1
	mov rdi, r14
	mov rsi, rbx
	mov edx, 16777215
	call draw_rotated_quad
	vpcmpeqd xmm0, xmm0, xmm0
	or qword ptr [rip + hud_long_318710], -1
	mov r12, qword ptr [rbp - 112]
	vmovdqu xmmword ptr [rip + hud_block_318700], xmm0
	and qword ptr [rip + hud_long_318718], 0
	push -1
	pop r14
	jmp .L1dbb5f
.L1dbb40:
	test r12, r12
	setne al
	or al, r14b
	je .L1dc101
	xor r14b, 1
	jmp .L1dc587
.L1dbb58:
	mov r14d, dword ptr [rip + hud_block_318700]
.L1dbb5f:
	mov eax, dword ptr [rip + speedometer_values_block]
	mov dword ptr [rbp - 316], eax
	xor eax, eax
	mov r13d, dword ptr [rip + data_2ff8b4]
	mov dword ptr [rbp - 220], r13d
	mov r10d, dword ptr [rip + data_2ff8b8]
	mov dword ptr [rbp - 336], r10d
	mov r9d, dword ptr [rip + data_2ff8bc]
	mov dword ptr [rbp - 216], r9d
	cmp r9d, 99
	mov ecx, dword ptr [rip + data_2ff8c0]
	setne al
	mov dword ptr [rbp - 212], ecx
	not ecx
	mov edx, dword ptr [rip + data_2ff8c4]
	shr ecx, 31
	lea eax, [rcx + 4*rax]
	xor ecx, ecx
	mov dword ptr [rbp - 208], edx
	not edx
	mov esi, dword ptr [rip + data_2ff8c8]
	shr edx, 31
	lea r8d, [rax + 2*rdx]
	mov dword ptr [rbp - 204], esi
	mov esi, dword ptr [rip + data_2ff8cc]
	mov dword ptr [rbp - 332], esi
	vcvtsi2sd xmm0, xmm15, esi
	mov esi, 1000000
	mov rdi, qword ptr [rip + speedometer_extra_values]
	mov qword ptr [rbp - 304], rdi
	mov edi, 500
	mov eax, dword ptr [rip + speedometer_style]
	cmp eax, 2
	lea rax, [rip + hud_data_240ff0]
	sete cl
	vdivsd xmm0, xmm0, qword ptr [rax + 8*rcx]
	vcvttsd2si eax, xmm0
	cdq
	idiv esi
	mov eax, r10d
	mov esi, r13d
	mov dword ptr [rbp - 144], r10d
	mov dword ptr [rbp - 176], edx
	cdq
	shl esi, 10
	idiv edi
	shl eax, 4
	mov qword ptr [rbp - 80], r8
	mov dword ptr [rbp - 56], r14d
	or eax, esi
	lea eax, [rax + 2*r8]
	or eax, ecx
	mov dword ptr [rbp - 88], eax
	cmp eax, r14d
	je .L1dbf52
	mov r14, qword ptr [rbp - 48]
	lea rbx, [rip + data_250b2d]
	lea rsi, [rip + speedometer_dial_shape]
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	vxorpd xmm2, xmm2, xmm2
	xor ecx, ecx
	mov dword ptr [rbp - 256], r9d
	xor r15d, r15d
	mov rdx, rbx
	mov rdi, r14
	call call_shape_method
	lea rsi, [rip + hud_data_3184f0]
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r14
	mov rdx, rbx
	xor ecx, ecx
	call call_shape_method
	test r13d, r13d
	jle .L1dbe4d
	lea rbx, [rbp - 224]
	mov edi, r13d
	mov rsi, rbx
	call get_gauge_scale_steps
	mov ebx, dword ptr [rbx]
	and dword ptr [rsp], 0
	mov r9d, dword ptr [rbp - 144]
	lea rsi, [rip + speedometer_dial_shape]
	mov rdi, r14
	mov rdx, r12
	mov ecx, eax
	mov r13d, eax
	mov r8d, ebx
	call draw_dial_face
	mov r9d, dword ptr [rbp - 144]
	lea rsi, [rip + hud_data_3184f0]
	mov rdi, r14
	mov rdx, r12
	mov ecx, r13d
	mov r8d, ebx
	mov dword ptr [rsp], 1
	call draw_dial_face
	vcvtsi2sd xmm0, xmm15, r13d
	imul ecx, ebx, 1000
	lea rax, [r12 + 184]
	mov r12d, r13d
	mov r14d, ebx
	lea rbx, [rbp - 624]
	xor r13d, r13d
	mov qword ptr [rbp - 64], rax
	vmovsd qword ptr [rbp - 120], xmm0
	mov dword ptr [rbp - 160], ecx
.L1dbd43:
	cmp r15d, r12d
	jg .L1dbe2c
	mov rax, qword ptr [rbp - 64]
	lea rdi, [rbp - 288]
	lea rsi, [rbp - 240]
	vmovupd xmm0, xmmword ptr [rax]
	vmovups xmm1, xmmword ptr [rax + 12]
	vmovups xmmword ptr [rbp - 548], xmm1
	vmovapd xmmword ptr [rbp - 560], xmm0
	vcvtsi2sd xmm0, xmm15, r15d
	vmulsd xmm0, xmm0, qword ptr [rip + long_242f08]
	vdivsd xmm0, xmm0, qword ptr [rbp - 120]
	vaddsd xmm0, xmm0, qword ptr [rip + long_2435b0]
	call compute_sin_cos_degrees
	vmovsd xmm2, qword ptr [rip + hud_long_244188]
	vmovsd xmm1, qword ptr [rbp - 288]
	cmp r13d, dword ptr [rbp - 144]
	mov eax, 16735326
	mov ecx, 15263985
	mov rdi, rbx
	mov esi, r15d
	mov dword ptr [rbp - 552], 1107296256
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xa9,0x0d,0x20,0x73,0x06,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xa9,0x0d,0x09,0x73,0x06,0x00
.endif
	vmulsd xmm0, xmm2, qword ptr [rbp - 240]
	cmovl eax, ecx
	vunpcklpd xmm0, xmm0, xmm1
	vcvtpd2ps xmm0, xmm0
	vmovlpd qword ptr [rbp - 560], xmm0
	mov word ptr [rbp - 546], 1
	mov dword ptr [rbp - 544], eax
	call append_number
	mov rdi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 112]
	lea rsi, [rip + speedometer_dial_shape]
	lea rcx, [rbp - 560]
	mov r8, rbx
	call draw_centered_vector_text
	add r13d, dword ptr [rbp - 160]
	add r15d, r14d
	jmp .L1dbd43
.L1dbe2c:
	mov r14, qword ptr [rbp - 48]
	mov r12, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 64]
	lea rsi, [rip + speedometer_dial_shape]
	xor r8d, r8d
	mov rdi, r14
	mov rdx, r12
	call draw_centered_vector_text
.L1dbe4d:
	cmp dword ptr [rbp - 256], 99
	mov r13, r14
	je .L1dbe96
	vmovsd xmm0, qword ptr [rip + long_243370]
	lea rbx, [rip + speedometer_dial_shape]
	lea rdx, [r12 + 268]
	mov rdi, r13
	mov rsi, rbx
	call draw_gauge_bar
	vmovsd xmm0, qword ptr [rip + long_243370]
	lea rdx, [r12 + 296]
	mov rdi, r13
	mov rsi, rbx
	call draw_gauge_bar
.L1dbe96:
	lea rbx, [r12 + 212]
	lea r14, [r12 + 352]
	xor r12d, r12d
	lea r15, [rip + speedometer_dial_shape]
.L1dbeb0:
	cmp r12, 2
	je .L1dbf0f
	mov rax, qword ptr [rbp - 80]
	bt eax, r12d
	jae .L1dbf02
	mov rdx, qword ptr [rbp - 112]
	mov rdi, r13
	mov rsi, r15
	mov rcx, rbx
	xor r8d, r8d
	call draw_centered_vector_text
	vmovsd xmm0, qword ptr [rip + long_243370]
	lea rdx, [r14 - 28]
	mov rdi, r13
	mov rsi, r15
	call draw_gauge_bar
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov rdi, r13
	mov rsi, r15
	mov rdx, r14
	call draw_gauge_bar
.L1dbf02:
	inc r12
	add rbx, 28
	add r14, 84
	jmp .L1dbeb0
.L1dbf0f:
	mov r12, qword ptr [rbp - 112]
	mov eax, dword ptr [rip + speedometer_style]
	lea rdx, [rip + aMph]
	lea r8, [rip + hud_data_25db69]
	lea rsi, [rip + speedometer_dial_shape]
	mov rdi, r13
	cmp eax, 2
	lea rcx, [r12 + 44]
	cmove r8, rdx
	mov rdx, r12
	call draw_centered_vector_text
	mov eax, dword ptr [rbp - 88]
	mov r14d, dword ptr [rbp - 56]
	mov dword ptr [rip + hud_block_318700], eax
.L1dbf52:
	mov eax, dword ptr [rip + speedometer_speed_value]
	mov r13, qword ptr [rbp - 48]
	cmp eax, dword ptr [rip + hud_data_31870c]
	je .L1dbfca
	mov eax, dword ptr [rip + speedometer_speed_value]
	lea rbx, [rbp - 560]
	mov rdi, rbx
	mov ecx, eax
	mov dword ptr [rip + hud_data_31870c], eax
	sar ecx, 31
	andn esi, ecx, eax
	call append_number
	lea r14, [rip + hud_data_318670]
	lea rdx, [rip + data_250b2d]
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r13
	xor ecx, ecx
	mov rsi, r14
	call call_shape_method
	mov rsi, r14
	mov r14d, dword ptr [rbp - 56]
	lea rcx, [r12 + 16]
	mov rdi, r13
	mov rdx, r12
	mov r8, rbx
	call draw_centered_vector_text
.L1dbfca:
	mov ecx, dword ptr [rbp - 212]
	mov eax, dword ptr [rbp - 216]
	mov edx, dword ptr [rbp - 208]
	and ecx, 127
	and edx, 127
	and eax, 127
	shl ecx, 7
	shl edx, 14
	or ecx, eax
	or edx, ecx
	cmp dword ptr [rbp - 88], r14d
	jne .L1dc00f
	cmp edx, dword ptr [rip + hud_data_318708]
	jne .L1dc00f
	mov eax, dword ptr [rbp - 176]
	cmp eax, dword ptr [rip + hud_long_318710]
	je .L1dc1f6
.L1dc00f:
	mov dword ptr [rbp - 80], edx
	lea rsi, [rip + speedometer_gauge_shape]
	lea rdx, [rip + data_250b2d]
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r13
	xor ecx, ecx
	call call_shape_method
	mov r15, qword ptr [rbp - 48]
	lea rbx, [r12 + 380]
	mov r14d, 128
.L1dc048:
	cmp r14, 184
	je .L1dc0e1
	cmp r14, 128
	lea rax, [rbp - 208]
	lea rcx, [rbp - 212]
	cmove rax, rcx
	mov r13d, dword ptr [rax]
	test r13d, r13d
	js .L1dc0d0
	vcvtsi2sd xmm0, xmm15, r13d
	vdivsd xmm0, xmm0, qword ptr [rip + long_2436a8]
	mov rdi, r15
	lea rsi, [rip + speedometer_gauge_shape]
	mov rdx, rbx
	call draw_gauge_bar
	lea r12, [rbp - 560]
	mov esi, r13d
	mov rdi, r12
	call append_number
	mov rdi, rax
	lea rsi, [rip + data_265119]
	call append_string
	mov rdx, qword ptr [rbp - 112]
	mov rdi, r15
	lea rsi, [rip + speedometer_gauge_shape]
	mov r8, r12
	lea rcx, [rdx + r14]
	call draw_centered_vector_text
.L1dc0d0:
	mov r13, qword ptr [rbp - 48]
	add r14, 28
	add rbx, 84
	jmp .L1dc048
.L1dc0e1:
	mov esi, dword ptr [rbp - 216]
	lea eax, [rsi - 1]
	cmp eax, 97
	jae .L1dc126
	lea rdi, [rbp - 560]
	call append_number
	mov r14d, dword ptr [rbp - 56]
	jmp .L1dc15b
.L1dc101:
	lea rdi, [rip + aSpeedo]
	call find_data_entry_index
	cmp eax, -1
	setne al
	cmp dword ptr [rip + data_file_error_code], 0
	sete r14b
	and r14b, al
	jmp .L1dc587
.L1dc126:
	mov r14d, dword ptr [rbp - 56]
	cmp esi, 99
	je .L1dc148
	cmp esi, 98
	je .L1dc144
	test esi, esi
	jne .L1dc14c
	mov al, 78
	jmp .L1dc14e
.L1dc13c:
	xor r14d, r14d
	jmp .L1db923
.L1dc144:
	mov al, 68
	jmp .L1dc14e
.L1dc148:
	xor eax, eax
	jmp .L1dc14e
.L1dc14c:
	mov al, 82
.L1dc14e:
	mov byte ptr [rbp - 560], al
	mov byte ptr [rbp - 559], 0
.L1dc15b:
	mov rdx, qword ptr [rbp - 112]
	lea rsi, [rip + speedometer_gauge_shape]
	lea r8, [rbp - 560]
	mov rdi, r13
	lea rcx, [rdx + 72]
	call draw_centered_vector_text
	mov eax, dword ptr [rbp - 176]
	push 10
	pop rsi
	push 5
	pop rdi
.L1dc185:
	test edi, edi
	js .L1dc19c
	cdq
	mov ecx, edi
	dec edi
	idiv esi
	add dl, 48
	mov byte ptr [rbp + rcx - 560], dl
	jmp .L1dc185
.L1dc19c:
	mov eax, dword ptr [rip + speedometer_style]
	lea rcx, [rip + aMi]
	lea rsi, [rip + aKm]
	lea rdi, [rbp - 554]
	cmp eax, 2
	cmove rsi, rcx
	call append_string
	mov rdx, qword ptr [rbp - 112]
	lea rsi, [rip + speedometer_gauge_shape]
	lea r8, [rbp - 560]
	mov rdi, r13
	lea rcx, [rdx + 100]
	call draw_centered_vector_text
	mov eax, dword ptr [rbp - 80]
	mov ecx, dword ptr [rbp - 176]
	mov dword ptr [rip + hud_data_318708], eax
	mov dword ptr [rip + hud_long_318710], ecx
.L1dc1f6:
	mov eax, dword ptr [rbp - 204]
	cmp eax, dword ptr [rip + hud_data_318704]
	je .L1dc2ee
	lea r14, [rip + speedometer_fill_shape]
	lea rdx, [rip + data_250b2d]
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r13
	xor ecx, ecx
	xor ebx, ebx
	mov rsi, r14
	call call_shape_method
	mov r13, qword ptr [rbp - 48]
	lea r15, [rip + hud_data_2c5360]
	lea r12, [rip + aEndfill]
.L1dc243:
	mov eax, dword ptr [rbp - 204]
	cmp rbx, 5
	je .L1dc2e0
	vmovsd xmm1, qword ptr [rip + long_244618]
	vmovsd xmm0, qword ptr [rip + hud_long_242dd0]
	bt eax, ebx
	jae .L1dc278
	vmovsd xmm1, qword ptr [rip + long_243370]
	mov eax, dword ptr [r15]
	vcvtsi2sd xmm0, xmm15, rax
.L1dc278:
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r13
	mov rsi, r14
	lea rdx, [rip + aBeginfill]
	push 2
	pop rcx
	call call_shape_method
	vmovsd xmm2, qword ptr [rip + long_244360]
	mov rdx, qword ptr [rbp - 112]
	mov ecx, ebx
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	mov rdi, r13
	mov rsi, r14
	or ecx, 1792
	call draw_vector_glyph
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r13
	mov rsi, r14
	mov rdx, r12
	xor ecx, ecx
	call call_shape_method
	inc rbx
	add r15, 4
	jmp .L1dc243
.L1dc2e0:
	mov r13, qword ptr [rbp - 48]
	mov r14d, dword ptr [rbp - 56]
	mov dword ptr [rip + hud_data_318704], eax
.L1dc2ee:
	lea rax, [rip + clock_gettime_function]
	vxorpd xmm0, xmm0, xmm0
	vmovapd xmmword ptr [rbp - 624], xmm0
	cmp qword ptr [rax], 0
	je .L1dc323
	mov rax, qword ptr [rax]
	lea rbx, [rbp - 624]
	mov rdi, rbx
	call rax
	imul rax, qword ptr [rbx], 1000000
	add rax, qword ptr [rbx + 8]
	jmp .L1dc325
.L1dc323:
	xor eax, eax
.L1dc325:
	vmovsd xmm0, qword ptr [rip + hud_long_242d10]
	mov rdx, qword ptr [rip + speedometer_shown_since]
	test rdx, rdx
	je .L1dc357
	mov rcx, rax
	sub rcx, rdx
	jle .L1dc357
	cmp rcx, 249999
	jg .L1dc357
	vcvtsi2sd xmm0, xmm15, rcx
	vmulsd xmm0, xmm0, qword ptr [rip + long_242ff0]
.L1dc357:
	mov edi, dword ptr [rbp - 220]
	xor ecx, ecx
	test edi, edi
	jle .L1dc369
	mov ecx, dword ptr [rbp - 316]
.L1dc369:
	vaddsd xmm3, xmm0, qword ptr [rip + long_242d68]
	vmovsd xmm1, qword ptr [rip + hud_long_318718]
	vcvtsi2sd xmm2, xmm15, ecx
	mov qword ptr [rip + speedometer_shown_since], rax
	vsubsd xmm2, xmm2, xmm1
	vdivsd xmm4, xmm0, xmm3
	vfmadd213sd xmm4, xmm2, xmm1
	vmovsd qword ptr [rip + hud_long_318718], xmm4
	cmp dword ptr [rbp - 88], r14d
	jne .L1dc3bf
	vsubsd xmm0, xmm4, xmm1
	vucomisd xmm0, qword ptr [rip + long_2436a0]
	ja .L1dc3bf
	vsubsd xmm0, xmm1, xmm4
	vucomisd xmm0, qword ptr [rip + long_2436a0]
	jbe .L1dc584
.L1dc3bf:
	test edi, edi
	jle .L1dc3e7
	lea rsi, [rbp - 224]
	vmovsd qword ptr [rbp - 112], xmm4
	call get_gauge_scale_steps
	vcvtsi2sd xmm0, xmm15, eax
	vmulsd xmm0, xmm0, qword ptr [rip + long_2443d0]
	vmovsd xmm4, qword ptr [rbp - 112]
	jmp .L1dc3ef
.L1dc3e7:
	vmovsd xmm0, qword ptr [rip + long_2443d0]
.L1dc3ef:
	vmulsd xmm1, xmm4, qword ptr [rip + long_242f08]
	vmovsd xmm2, qword ptr [rip + hud_long_242910]
	lea r15, [rbp - 536]
	xor r12d, r12d
	lea rbx, [rbp - 288]
	lea r14, [rbp - 240]
	vdivsd xmm0, xmm1, xmm0
	vxorpd xmm1, xmm1, xmm1
	vmaxsd xmm1, xmm1, xmm0
	vcmpltsd xmm0, xmm2, xmm0
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x15,0xe0,0x64,0x06,0x00
.else
	.byte 0xc5,0xfb,0x12,0x15,0xc9,0x64,0x06,0x00
.endif
	vblendvpd xmm3, xmm1, xmm2, xmm0
	vxorpd xmm0, xmm0, xmm0
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x0d,0x6e,0x72,0x06,0x00
.else
	.byte 0xc5,0xfb,0x12,0x0d,0x57,0x72,0x06,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x15,0x26,0x6f,0x06,0x00
.else
	.byte 0xc5,0xfb,0x12,0x15,0x0f,0x6f,0x06,0x00
.endif
	vmovupd ymmword ptr [r15 + 56], ymm0
	vmovupd ymmword ptr [r15 + 40], ymm0
	vmovupd ymmword ptr [r15 + 8], ymm0
	vmovupd ymmword ptr [r15 - 24], ymm0
	vmovsd xmm0, qword ptr [rip + long_2426b0]
	vmovapd xmmword ptr [rbp - 144], xmm3
	vcmpltsd xmm0, xmm0, xmm4
	vblendvpd xmm0, xmm2, xmm1, xmm0
	vaddsd xmm1, xmm3, qword ptr [rip + long_2429a0]
	vmovapd xmmword ptr [rbp - 112], xmm0
	vmovsd qword ptr [rbp - 80], xmm1
.L1dc48f:
	cmp r12, 6
	je .L1dc4e6
	vcvtsi2sd xmm0, xmm15, r12d
	vmulsd xmm0, xmm0, qword ptr [rbp - 80]
	mov rdi, rbx
	mov rsi, r14
	vdivsd xmm0, xmm0, qword ptr [rip + long_243570]
	vaddsd xmm0, xmm0, qword ptr [rip + long_242cc8]
	vzeroupper
	call compute_sin_cos_degrees
	vmovapd xmm1, xmmword ptr [rbp - 112]
	inc r12
	vmulsd xmm0, xmm1, qword ptr [rbp - 240]
	vmulsd xmm1, xmm1, qword ptr [rbp - 288]
	vmovsd qword ptr [r15 - 8], xmm0
	vmovsd qword ptr [r15], xmm1
	add r15, 16
	jmp .L1dc48f
.L1dc4e6:
	lea rbx, [rip + hud_data_318550]
	lea rdx, [rip + data_250b2d]
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r13
	xor ecx, ecx
	mov rsi, rbx
	vzeroupper
	call call_shape_method
	vmovsd xmm0, qword ptr [rip + long_243370]
	lea rcx, [rbp - 560]
	push 7
	pop r8
	mov rdi, r13
	mov rsi, rbx
	xor edx, edx
	call fill_polygon
	vmovapd xmm0, xmmword ptr [rbp - 144]
	lea rbx, [rip + hud_data_318580]
	lea rdx, [rip + data_252025]
	vaddsd xmm0, xmm0, qword ptr [rip + long_2435b0]
	vmovq r8, xmm0
	push 5
	pop rcx
	mov rdi, r13
	mov rsi, rbx
	call set_flash_property
	xor r8d, r8d
	cmp dword ptr [rbp - 220], 0
	lea rdx, [rip + data_25812e]
	setg r8b
	push 2
	pop rcx
	mov rdi, r13
	mov rsi, rbx
	call set_flash_property
.L1dc584:
	mov r14b, 1
.L1dc587:
	cmp dword ptr [rip + speedometer_style], 0
	je .L1dc59e
	mov eax, dword ptr [rip + speedometer_unit_choice]
	cmp eax, 2
	sete bl
	jmp .L1dc5a0
.L1dc59e:
	xor ebx, ebx
.L1dc5a0:
	mov edx, dword ptr [rip + menu_frame_counter]
	mov ecx, dword ptr [rip + speedometer_redraw_frame]
	movzx esi, r14b
	movzx eax, bl
	cmp edx, ecx
	jne .L1dc5c3
	cmp dword ptr [rip + hud_int_318728], eax
	je .L1de237
.L1dc5c3:
	mov dword ptr [rbp - 180], esi
	mov edx, dword ptr [rip + menu_frame_counter]
	sub edx, ecx
	mov ecx, dword ptr [rip + frame_time_microseconds]
	vcvtsi2sd xmm0, xmm15, rdx
	mov edx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + hud_int_318728], eax
	mov dword ptr [rip + speedometer_redraw_style], eax
	vcvtsi2sd xmm1, xmm15, rcx
	mov dword ptr [rip + speedometer_redraw_frame], edx
	test eax, eax
	je .L1dc67c
	lea rdi, [rip + aNeon_0]
	lea rdx, [rbp - 184]
	xor esi, esi
	vmovsd qword ptr [rbp - 144], xmm1
	vmovsd qword ptr [rbp - 80], xmm0
	call get_data_file_entry
	lea rdi, [rip + aNeonDigits]
	mov r12, rax
	call get_loaded_texture
	lea rdi, [rip + aNeonGlow]
	mov qword ptr [rbp - 88], rax
	call get_loaded_texture
	lea rdi, [rip + aNeonSheen]
	mov r15, rax
	call get_loaded_texture
	mov r14, qword ptr [rip + hud_long_318758]
	mov qword ptr [rbp - 112], rax
	test r12, r12
	je .L1dc69b
	cmp r12, r14
	je .L1dc6ae
	mov esi, dword ptr [rbp - 184]
	mov rdi, r12
	mov r13, r12
	call is_valid_speedo_font
	test eax, eax
	je .L1dc6a0
	mov r12, r13
	jmp .L1dc6aa
.L1dc67c:
	mov r14, qword ptr [rip + hud_long_318758]
	mov qword ptr [rbp - 112], 0
	xor r15d, r15d
	mov qword ptr [rbp - 88], 0
	xor r12d, r12d
	jmp .L1dc6bb
.L1dc69b:
	xor r12d, r12d
	jmp .L1dc6ae
.L1dc6a0:
	and dword ptr [rip + speedometer_redraw_style], 0
	xor r12d, r12d
.L1dc6aa:
	mov r13, qword ptr [rbp - 48]
.L1dc6ae:
	vmovsd xmm0, qword ptr [rbp - 80]
	vmovsd xmm1, qword ptr [rbp - 144]
.L1dc6bb:
	test r12, r12
	vmulsd xmm0, xmm0, xmm1
	mov qword ptr [rbp - 144], r12
	cmovne r14, r12
	setne al
	xor bl, 1
	or bl, al
	mov qword ptr [rip + hud_long_318758], r14
	jne .L1dc709
	lea rdi, [rip + aNeon_0]
	vmovsd qword ptr [rbp - 80], xmm0
	call find_data_entry_index
	vmovsd xmm0, qword ptr [rbp - 80]
	cmp eax, -1
	je .L1dc702
	cmp dword ptr [rip + data_file_error_code], 0
	je .L1dc709
.L1dc702:
	and dword ptr [rip + speedometer_redraw_style], 0
.L1dc709:
	vmulsd xmm0, xmm0, qword ptr [rip + long_242ff0]
	vmovsd xmm1, qword ptr [rip + long_243568]
	mov r14d, dword ptr [rip + speedometer_speed_value]
	mov r12, qword ptr [rbp - 112]
	test r14d, r14d
	js .L1dc747
	mov rax, qword ptr [rip + speedometer_extra_values]
	mov qword ptr [rip + speedometer_shown_extra_values], rax
	vmovupd ymm2, ymmword ptr [rip + speedometer_values_block]
	vmovupd ymmword ptr [rip + speedometer_shown_values], ymm2
.L1dc747:
	cmp qword ptr [rbp - 144], 0
	vminsd xmm0, xmm1, xmm0
	vxorpd xmm3, xmm3, xmm3
	vmovsd qword ptr [rbp - 64], xmm0
	vxorpd xmm0, xmm0, xmm0
	setne al
	cmp qword ptr [rbp - 88], 0
	setne cl
	and cl, al
	test r15, r15
	setne al
	test r12, r12
	setne dl
	and dl, al
	and dl, cl
	cmp dl, 1
	jne .L1dc7cb
	vzeroupper
	call is_hud_allowed_now
	vxorpd xmm3, xmm3, xmm3
	vxorpd xmm0, xmm0, xmm0
	test eax, eax
	je .L1dc7cb
	vmovsd xmm0, qword ptr [rip + speedometer_digit_drum_state]
	test r14d, r14d
	js .L1dc7ac
	cmp dword ptr [rip + is_speedometer_suppressed], 0
	je .L1dc7b6
.L1dc7ac:
	vmovsd xmm1, qword ptr [rip + hud_long_242d18]
	jmp .L1dc7be
.L1dc7b6:
	vmovsd xmm1, qword ptr [rip + long_244308]
.L1dc7be:
	vmovsd xmm2, qword ptr [rbp - 64]
	vdivsd xmm1, xmm2, xmm1
	vaddsd xmm0, xmm0, xmm1
.L1dc7cb:
	vmovsd xmm1, qword ptr [rip + long_243370]
	lea rbx, [rbp - 304]
	lea rdi, [rbp - 200]
	mov rsi, rbx
	vminsd xmm1, xmm1, xmm0
	vcmpltsd xmm0, xmm0, xmm3
	vandnpd xmm0, xmm0, xmm1
	vmovapd xmmword ptr [rbp - 160], xmm0
	vmovlpd qword ptr [rip + speedometer_digit_drum_state], xmm0
	vcvtsi2sd xmm0, xmm15, dword ptr [rip + speedometer_position_setting]
	vdivsd xmm0, xmm0, qword ptr [rip + long_2436a8]
	vmulsd xmm2, xmm0, qword ptr [rip + hud_long_242a40]
	vmulsd xmm1, xmm0, qword ptr [rip + hud_long_244368]
	vmovsd qword ptr [rbp - 80], xmm0
	vcvtsi2sd xmm0, xmm15, dword ptr [rip + speedometer_size_percent]
	vmovsd qword ptr [rbp - 176], xmm2
	vmovsd qword ptr [rbp - 120], xmm1
	vmovsd qword ptr [rbp - 56], xmm0
	vmovapd xmm0, xmm2
	vzeroupper
	call get_speedo_position
	cmp dword ptr [rip + speedometer_position_choice], 0
	vmovsd xmm2, qword ptr [rbx]
	jle .L1dc863
	vmovsd xmm0, qword ptr [rbp - 176]
	jmp .L1dc887
.L1dc863:
	vmovsd xmm1, qword ptr [rip + hud_long_244470]
	vmovsd xmm0, qword ptr [rbp - 176]
	vaddsd xmm2, xmm2, qword ptr [rip + hud_long_243418]
	vsubsd xmm1, xmm1, xmm0
	vmovsd qword ptr [rbp - 200], xmm1
.L1dc887:
	vmovapd xmm1, xmmword ptr [rbp - 160]
	vmovsd xmm3, qword ptr [rip + long_243380]
	vmovsd xmm4, qword ptr [rip + long_243da0]
	vmovsd xmm5, qword ptr [rip + speedometer_digit_drum_state]
	xor edx, edx
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xa9,0x1d,0x3e,0x71,0x06,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xa9,0x1d,0x27,0x71,0x06,0x00
.endif
	vmulsd xmm6, xmm1, xmm1
	vmovsd xmm1, qword ptr [rbp - 56]
	vdivsd xmm8, xmm1, qword ptr [rip + long_2436a8]
	vmovsd xmm1, qword ptr [rbp - 120]
	vsubsd xmm4, xmm4, xmm1
	vminsd xmm4, xmm4, xmm2
	vxorpd xmm2, xmm2, xmm2
	vucomisd xmm5, xmm2
	vmovsd qword ptr [rbp - 304], xmm4
	jbe .L1dc921
	push 8
	pop rsi
	lea rdx, [rbp - 200]
	mov rdi, r13
	mov rcx, rbx
	vmovsd qword ptr [rbp - 120], xmm3
	vmovsd qword ptr [rbp - 160], xmm6
	vmovsd qword ptr [rbp - 56], xmm8
	call track_game_menu_widgets
	vmovsd xmm8, qword ptr [rbp - 56]
	vmovsd xmm6, qword ptr [rbp - 160]
	vmovsd xmm3, qword ptr [rbp - 120]
	vmovsd xmm4, qword ptr [rbx]
	mov edx, eax
.L1dc921:
	vmovsd xmm1, qword ptr [rip + long_243370]
	vmovsd xmm0, qword ptr [rbp - 200]
	cmp byte ptr [rip + hud_byte_2cc73c], 0
	vmulsd xmm7, xmm6, xmm3
	vsubsd xmm8, xmm1, xmm8
	vunpcklpd xmm0, xmm0, xmm4
	je .L1dc995
	vmovsd xmm3, qword ptr [rbp - 64]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x2d,0x4c,0x6d,0x06,0x00
.else
	.byte 0xc5,0xfb,0x12,0x2d,0x35,0x6d,0x06,0x00
.endif
	vaddsd xmm1, xmm3, qword ptr [rip + long_243718]
	vdivsd xmm1, xmm3, xmm1
	vmovsd xmm3, qword ptr [rip + hud_long_3188a0]
.if GAME_VERSION == 1002
	.byte 0xc5,0xe1,0x16,0x1d,0x38,0xbf,0x13,0x00
.else
	.byte 0xc5,0xe1,0x16,0x1d,0xc1,0xba,0x13,0x00
.endif
	vsubpd xmm6, xmm0, xmm3
	vsubpd xmm4, xmm3, xmm0
	vcmpltpd xmm4, xmm4, xmm5
	vcmpltpd xmm5, xmm6, xmm5
	vmovddup xmm1, xmm1
	vandpd xmm4, xmm4, xmm5
	vfmadd213pd xmm1, xmm6, xmm3
	vblendvpd xmm0, xmm1, xmm0, xmm4
.L1dc995:
	vmovsd xmm4, qword ptr [rip + long_243370]
	vmovsd xmm2, qword ptr [rbp - 80]
	vshufpd xmm3, xmm0, xmm0, 1
	vmovlpd qword ptr [rip + hud_long_3188a0], xmm0
	vmovhpd qword ptr [rip + hud_long_3188a8], xmm0
	vmovsd qword ptr [rbp - 56], xmm7
	lea rsi, [rip + hud_pointer_2cc5b8]
	lea rcx, [rip + hud_data_2c5380]
	vsubsd xmm1, xmm4, xmm7
	vmulsd xmm1, xmm1, qword ptr [rip + long_243900]
	vfmadd213sd xmm1, xmm2, xmm3
	vmulsd xmm3, xmm8, xmm8
	vmulsd xmm3, xmm8, xmm3
	vmulsd xmm3, xmm8, xmm3
	vfnmadd213sd xmm3, xmm8, xmm4
	push 21
	pop r8
	mov rdi, r13
	mov r9d, 1513242
	call draw_live_overlay_picture
	test eax, eax
	je .L1dcd03
	cmp eax, 2
	jne .L1dcd21
	lea rsi, [rip + speedometer_color_transform]
	lea rdx, [rip + aFlashGeomColor]
	mov rdi, r13
	call create_flash_object
	lea rbx, [rip + speedometer_dial_clip]
	push 6
	pop rdx
	vmovsd xmm0, qword ptr [rip + long_244560]
	mov rdi, r13
	mov rsi, rbx
	mov rcx, r12
	vmovapd xmm1, xmm0
	call load_gauge_picture
	xor r12d, r12d
	push 5
	pop r14
.L1dca51:
	cmp r12, 1440
	je .L1dca99
	lea rax, [rip + speedometer_shapes]
	mov rdi, r13
	mov rsi, rbx
	lea rdx, [rax + r12]
	call create_gauge_shape
	cmp r12, 96
	jne .L1dca93
	vmovsd xmm0, qword ptr [rip + long_244560]
	mov rdi, r13
	mov rsi, rbx
	mov edx, r14d
	mov rcx, r15
	vmovapd xmm1, xmm0
	call load_gauge_picture
.L1dca93:
	add r12, 96
	jmp .L1dca51
.L1dca99:
	lea rsi, [rip + hud_data_318980]
	lea rdx, [rip + aMask]
	lea rcx, [rip + hud_data_3189e0]
	mov rdi, r13
	call set_flash_member
	lea rax, [rip + hud_data_318e60]
	xor r13d, r13d
	lea r12, [rip + aScalex]
	lea r14, [rip + aScaley]
	mov qword ptr [rbp - 160], rax
.L1dcad5:
	cmp r13, 5
	je .L1dcc4f
	imul rax, r13, 240
	mov r15, qword ptr [rbp - 48]
	lea rcx, [rip + speedometer_shapes]
	lea rdx, [rip + aFlashDisplaySp]
	mov qword ptr [rbp - 120], r13
	lea rbx, [rax + rcx + 1440]
	mov rdi, r15
	lea r13, [rcx + rax]
	mov rsi, rbx
	call create_flash_object
	test eax, eax
	je .L1dcb7d
	mov rdi, r15
	lea rsi, [rip + speedometer_dial_clip]
	lea rdx, [rip + aAddchild]
	mov rcx, rbx
	push 1
	pop r8
	call invoke_flash_method
	vmovsd xmm1, qword ptr [rip + hud_long_244078]
	mov rcx, qword ptr [rbp - 88]
	vxorpd xmm0, xmm0, xmm0
	mov rdi, r15
	mov rsi, rbx
	mov rdx, qword ptr [rbp - 120]
	call load_gauge_picture
	mov rdi, r15
	mov rsi, rbx
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	xor r8d, r8d
	call set_flash_property
	lea rdx, [r13 + 1488]
	mov rdi, r15
	mov rsi, rbx
	call create_gauge_shape
.L1dcb7d:
	add r13, 1584
	mov rdi, r15
	lea rsi, [rip + speedometer_dial_clip]
	mov rdx, r13
	call create_gauge_shape
	mov rdi, r15
	mov rsi, rbx
	lea rdx, [rip + aMask]
	mov rcx, r13
	call set_flash_member
	xor eax, eax
	cmp qword ptr [rbp - 120], 4
	lea rcx, [rip + hud_data_241470]
	mov rbx, qword ptr [rbp - 160]
	sete al
	xor r15d, r15d
	shl eax, 3
	vmovsd xmm0, qword ptr [rax + rcx]
	lea rcx, [rip + hud_data_241870]
	vmovsd xmm1, qword ptr [rax + rcx]
	vmovsd qword ptr [rbp - 80], xmm0
	vmovsd qword ptr [rbp - 112], xmm1
.L1dcbe4:
	cmp r15, 4
	jae .L1dcc38
	vmovsd xmm0, qword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 48]
	mov rsi, rbx
	lea rdx, [rip + data_2476bd]
	mov rdi, r13
	call set_flash_number_property
	vmovsd xmm0, qword ptr [rbp - 112]
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r12
	call set_flash_number_property
	vmovsd xmm0, qword ptr [rbp - 112]
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r14
	call set_flash_number_property
	add r15, 3
	add rbx, 144
	jmp .L1dcbe4
.L1dcc38:
	mov r13, qword ptr [rbp - 120]
	add qword ptr [rbp - 160], 240
	inc r13
	jmp .L1dcad5
.L1dcc4f:
	mov r13, qword ptr [rbp - 48]
	movabs rax, 627065229320
	xor r15d, r15d
	lea r14, [rip + speedometer_dial_clip]
	lea rbx, [rax + 160]
.L1dcc6e:
	cmp r15, 288
	je .L1dcc9a
	lea rax, [rip + speedometer_shapes]
	mov rdi, r13
	mov rsi, r14
	mov rcx, rbx
	lea rdx, [r15 + rax + 3504]
	call create_flash_text_field
	add r15, 48
	jmp .L1dcc6e
.L1dcc9a:
	lea rdi, [rip + hud_data_318780]
	mov ecx, 280
	mov al, -1
	rep stosb byte ptr es:[rdi], al
	movabs rax, 4621256167635550208
	mov qword ptr [rip + hud_long_318778], rax
	push -7
	pop r15
	lea rbx, [rip + hud_data_318b60]
	lea r12, [rip + speedometer_digit_drum_state]
	lea r14, [rip + aAlpha]
.L1dccd4:
	test r15, r15
	je .L1dcd32
	and qword ptr [r12 + 8*r15 + 144], 0
	and qword ptr [r12 + 8*r15 + 88], 0
	vxorpd xmm0, xmm0, xmm0
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r14
	call set_flash_number_property
	inc r15
	add rbx, 96
	jmp .L1dccd4
.L1dcd03:
	test r14d, r14d
	js .L1de21d
	vcvtsi2sd xmm0, xmm15, dword ptr [rip + speedometer_gear_value]
	vmulsd xmm0, xmm0, qword ptr [rip + long_243568]
	jmp .L1de221
.L1dcd21:
	vmovsd xmm0, qword ptr [rip + hud_long_3188b0]
	vucomisd xmm0, qword ptr [rbp - 56]
	jne .L1dcd32
	jnp .L1dcd55
.L1dcd32:
	vmovsd xmm0, qword ptr [rbp - 56]
	lea rsi, [rip + speedometer_dial_clip]
	lea rdx, [rip + aAlpha]
	mov rdi, r13
	vmovsd qword ptr [rip + hud_long_3188b0], xmm0
	call set_flash_number_property
.L1dcd55:
	lea rbx, [rbp - 224]
	movabs r12, 63977721172066304
	xor esi, esi
	and dword ptr [rbx], 0
	mov eax, dword ptr [rip + speedometer_color_choice]
	cmp eax, 7
	sete sil
	push 1
	pop rdi
	mov rdx, rbx
	call get_theme_color
	mov r14d, dword ptr [rbx]
	lea rbx, [rbp - 560]
	vxorpd xmm0, xmm0, xmm0
	mov r15d, eax
	mov rdi, rbx
	vmovapd xmmword ptr [rbx], xmm0
	mov esi, r14d
	call convert_rgb_to_hsv
	vmovss xmm0, dword ptr [rip + int_2407e0]
	vucomiss xmm0, dword ptr [rbx + 4]
	ja .L1dce02
	vmovss xmm0, dword ptr [rbp - 560]
	vucomiss xmm0, dword ptr [rip + int_23fc14]
	jb .L1dcdd2
	vmovss xmm1, dword ptr [rip + hud_int_240ad8]
	vucomiss xmm1, xmm0
	ja .L1dce02
.L1dcdd2:
	vmovss xmm1, dword ptr [rip + hud_int_2401b8]
	movabs r12, 67160626945851392
	movabs rax, 67489432462163968
	vucomiss xmm1, xmm0
	cmovbe r12, rax
	vucomiss xmm0, dword ptr [rip + hud_int_240ad8]
	cmovb r12, rax
.L1dce02:
	vmovsd xmm0, qword ptr [rip + long_242f10]
	mov edi, r14d
	mov esi, 16777215
	call blend_colors
	vmovsd xmm0, qword ptr [rip + long_243608]
	mov edi, r14d
	mov esi, 16777215
	mov ebx, eax
	call blend_colors
	shl rax, 32
	mov ecx, ebx
	or r12, r14
	or rcx, rax
	mov qword ptr [rbp - 240], rcx
	mov qword ptr [rbp - 232], r12
	test r15d, r15d
	je .L1dce5a
	lea rax, [rbp - 240]
	mov qword ptr [rbp - 112], rax
	jmp .L1dce8b
.L1dce5a:
	cmp dword ptr [rip + speedometer_color_choice], 0
	js .L1dce77
	mov eax, dword ptr [rip + speedometer_color_choice]
	cmp eax, 6
	jg .L1dce77
	movsxd rax, dword ptr [rip + speedometer_color_choice]
	jmp .L1dce79
.L1dce77:
	xor eax, eax
.L1dce79:
	shl rax, 4
	lea rcx, [rip + data_2bf270]
	add rcx, rax
	mov qword ptr [rbp - 112], rcx
.L1dce8b:
	mov ebx, dword ptr [rip + hud_data_318730]
	mov edi, ebx
	call get_tachometer_scale
	mov qword ptr [rbp - 248], rax
	mov qword ptr [rbp - 296], rdx
	test r15d, r15d
	je .L1dceb4
	or r14d, 16777216
	jmp .L1dcebb
.L1dceb4:
	mov r14d, dword ptr [rip + speedometer_color_choice]
.L1dcebb:
	lea rdi, [rbp - 288]
	xor ecx, ecx
	lea rsi, [rip + hud_block_318838]
	mov dword ptr [rdi], r14d
	mov eax, dword ptr [rip + speedometer_style]
	cmp eax, 2
	sete cl
	mov dword ptr [rdi + 4], ecx
	mov rax, qword ptr [rip + active_translation_table]
	xor eax, dword ptr [rip + menu_language_choice]
	mov dword ptr [rdi + 8], eax
	mov eax, dword ptr [rip + hud_data_318734]
	mov dword ptr [rdi + 12], ebx
	mov dword ptr [rdi + 16], eax
	push 12
	pop rdx
	call memcmp
	test eax, eax
	je .L1dd35d
	lea rbx, [rip + data_250b2d]
	lea rsi, [rip + hud_data_3188f0]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r13
	xor ecx, ecx
	xor r15d, r15d
	mov rdx, rbx
	call call_shape_method
	lea rsi, [rip + hud_data_318e30]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r13
	mov rdx, rbx
	xor ecx, ecx
	call call_shape_method
	mov r14, qword ptr [rbp - 48]
	mov r13, qword ptr [rbp - 144]
	lea r12, [rip + hud_data_242190]
	mov dword ptr [rbp - 80], 622
.L1dcf6c:
	cmp r15, 4
	je .L1dcfe6
	vcvtss2sd xmm0, xmm15, dword ptr [r12]
	lea ecx, [r15 + 1811]
	vxorps xmm1, xmm1, xmm1
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r14
	lea rsi, [rip + hud_data_3188f0]
	mov rdx, r13
	mov r8d, 10131112
	call draw_colored_glyph
	mov ebx, dword ptr [rbp - 80]
	vmovsd xmm2, qword ptr [rip + hud_long_242730]
	mov ecx, r15d
	mov rdi, r14
	lea rsi, [rip + hud_data_3188f0]
	mov rdx, r13
	mov r8d, 16777215
	or ecx, 1792
	vcvtsi2sd xmm1, xmm15, ebx
	vmovsd xmm0, qword ptr [rip + long_243918]
	call draw_colored_glyph
	add ebx, 71
	inc r15
	add r12, 4
	mov dword ptr [rbp - 80], ebx
	jmp .L1dcf6c
.L1dcfe6:
	mov r13, qword ptr [rbp - 48]
	xor r14d, r14d
	lea rbx, [rip + hud_data_3188f0]
	xor r15d, r15d
.L1dcff7:
	cmp r15d, 135
	je .L1dd047
	vcvtsi2sd xmm0, xmm15, r15d
	vaddsd xmm2, xmm0, qword ptr [rip + hud_long_244898]
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rip + hud_long_244190]
	mov rdx, qword ptr [rbp - 144]
	mov ecx, r14d
	mov rdi, r13
	mov rsi, rbx
	mov r8d, 15855606
	or ecx, 1796
	call draw_colored_glyph
	inc r14d
	add r15d, 45
	jmp .L1dcff7
.L1dd047:
	xor ebx, ebx
	mov r15b, 20
	lea r14, [rip + hud_data_3188f0]
	xor r12d, r12d
.L1dd056:
	movzx eax, bl
	div r15b
	cmp ebx, 60
	je .L1dd0db
	movzx eax, al
	xor edx, edx
	vmovsd xmm3, qword ptr [rip + long_243230]
	vmovsd xmm4, qword ptr [rip + long_2436d0]
	vmovsd xmm5, qword ptr [rip + long_2447a0]
	mov rdi, r13
	mov rsi, r14
	imul ecx, eax, 36
	imul eax, eax, -20
	movzx eax, al
	add cl, r12b
	add eax, ebx
	cmp al, 3
	mov rax, qword ptr [rbp - 112]
	setb dl
	mov edx, dword ptr [rax + 8*rdx + 4]
	movzx eax, cl
	add eax, 625
	vcvtsi2sd xmm1, xmm15, eax
	movzx eax, bl
	div r15b
	movzx eax, al
	imul eax, eax, 45
	movzx eax, al
	add eax, 235
	vcvtsi2sd xmm2, xmm15, eax
	vmovsd xmm0, qword ptr [rip + long_2433b8]
	call draw_filled_round_rect
	inc ebx
	add r12b, 11
	jmp .L1dd056
.L1dd0db:
	xor r14d, r14d
	push 3
	pop r15
	lea rbx, [rip + hud_data_318e30]
.L1dd0e9:
	sub r15d, 1
	jb .L1dd126
	mov rax, qword ptr [rbp - 112]
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov rdx, qword ptr [rbp - 144]
	mov ecx, r14d
	vxorps xmm1, xmm1, xmm1
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r13
	mov rsi, rbx
	or ecx, 1808
	mov r8d, dword ptr [rax]
	call draw_colored_glyph
	inc r14d
	jmp .L1dd0e9
.L1dd126:
	mov eax, dword ptr [rip + speedometer_style]
	lea rcx, [rip + data_254b3a]
	lea rdi, [rip + data_254cd4]
	cmp eax, 2
	cmove rdi, rcx
	call translate_text
	lea r14, [rip + hud_data_318e30]
	push 1
	pop rcx
	mov rbx, qword ptr [rbp - 144]
	mov rdi, r13
	mov rdx, r14
	mov r8, rax
	mov rsi, rbx
	call draw_speedo_label
	lea rdi, [rip + aGear]
	call translate_text
	push 3
	pop rcx
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r14
	mov r8, rax
	call draw_speedo_label
	lea rdi, [rip + aFuel]
	call translate_text
	push 5
	pop rcx
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r14
	mov r8, rax
	call draw_speedo_label
	lea rdi, [rip + aEngine]
	call translate_text
	push 6
	pop rcx
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r14
	mov r8, rax
	call draw_speedo_label
	lea rdi, [rip + aBody]
	call translate_text
	push 7
	pop rcx
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r14
	mov r8, rax
	call draw_speedo_label
	push 16
	pop r14
	xor r15d, r15d
	lea r12, [rip + pointer_23faa0]
	lea rbx, [rip + speedometer_color_transform]
.L1dd1fd:
	cmp r15, 24
	je .L1dd235
	mov rax, qword ptr [rbp - 112]
	mov rdx, qword ptr [r15 + r12]
	mov rdi, r13
	mov rsi, rbx
	shrx eax, dword ptr [rax + 8], r14d
	movzx eax, al
	vcvtsi2sd xmm0, xmm15, eax
	vdivsd xmm0, xmm0, qword ptr [rip + long_2445f8]
	call set_flash_number_property
	add r15, 8
	add r14d, -8
	jmp .L1dd1fd
.L1dd235:
	xor r15d, r15d
	lea r12, [rip + speedometer_shapes]
	lea rbx, [rip + aColortransform]
	lea r14, [rip + speedometer_color_transform]
.L1dd24d:
	cmp r15, 288
	je .L1dd272
	lea rsi, [r15 + r12 + 2976]
	mov rdi, r13
	mov rdx, rbx
	mov rcx, r14
	call set_flash_member
	add r15, 48
	jmp .L1dd24d
.L1dd272:
	mov r13, qword ptr [rbp - 48]
	lea r14, [rip + hud_data_318f20]
	xor ebx, ebx
	lea r15, [rip + data_250b2d]
.L1dd286:
	cmp rbx, 5
	je .L1dd318
	lea rsi, [r14 - 96]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r13
	mov rdx, r15
	xor ecx, ecx
	call call_shape_method
	lea rax, [rip + speedometer_digit_drum_state]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r13
	mov rsi, r14
	mov rdx, r15
	xor ecx, ecx
	and dword ptr [rax + 4*rbx + 276], 0
	call call_shape_method
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm2, qword ptr [rip + hud_long_244078]
	vmovsd xmm3, qword ptr [rip + long_2426c8]
	vmovsd xmm4, qword ptr [rip + hud_long_242738]
	vxorps xmm1, xmm1, xmm1
	mov rdi, r13
	mov rsi, r14
	xor edx, edx
	call draw_filled_rect
	inc rbx
	add r14, 240
	jmp .L1dd286
.L1dd318:
	and dword ptr [rip + hud_int_318888], 0
	mov r15, qword ptr [rbp - 48]
	xor r14d, r14d
	lea rbx, [rip + data_250b2d]
.L1dd32d:
	cmp r14, 672
	je .L1dd35d
	lea rsi, [r14 + r12 + 720]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r15
	mov rdx, rbx
	xor ecx, ecx
	call call_shape_method
	add r14, 96
	jmp .L1dd32d
.L1dd35d:
	lea rsi, [rip + hud_block_318838]
	lea rdi, [rbp - 288]
	push 20
	pop rdx
	call memcmp
	test eax, eax
	je .L1dd8b2
	mov r14d, dword ptr [rip + hud_data_318730]
	mov ebx, dword ptr [rip + hud_data_318734]
	mov edi, r14d
	call get_tachometer_scale
	vmovsd xmm1, qword ptr [rip + hud_long_242918]
	mov r15, rdx
	mov qword ptr [rbp - 256], rax
	mov dword ptr [rbp - 308], r14d
	mov r13d, 1048576
	mov dword ptr [rbp - 312], ebx
	lea rsi, [rip + speedometer_plate_shape]
	vxorpd xmm2, xmm2, xmm2
	imul eax, r15d
	test r14d, r14d
	mov r14, qword ptr [rbp - 48]
	cmovg r13d, ebx
	lea rbx, [rip + data_250b2d]
	xor ecx, ecx
	xor r12d, r12d
	mov rdx, rbx
	vcvtsi2sd xmm0, xmm15, eax
	mov dword ptr [rbp - 176], eax
	mov rdi, r14
	vdivsd xmm0, xmm1, xmm0
	vxorpd xmm1, xmm1, xmm1
	vmovsd qword ptr [rbp - 56], xmm0
	vxorpd xmm0, xmm0, xmm0
	vmovsd qword ptr [rbp - 80], xmm0
	call call_shape_method
	lea rsi, [rip + speedometer_glow_shape]
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r14
	mov rdx, rbx
	xor ecx, ecx
	call call_shape_method
	lea rsi, [rip + hud_data_318a10]
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r14
	mov rdx, rbx
	xor ecx, ecx
	call call_shape_method
	lea rsi, [rip + hud_data_318a70]
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r14
	mov rdx, rbx
	xor ecx, ecx
	call call_shape_method
	mov rax, qword ptr [rbp - 112]
	vmovsd xmm0, qword ptr [rip + long_242710]
	vmovsd xmm1, qword ptr [rip + long_2436e0]
	vmovsd xmm2, qword ptr [rip + hud_long_242d20]
	vmovsd xmm3, qword ptr [rip + hud_long_244678]
	vmovsd xmm4, qword ptr [rip + hud_long_2448a0]
	vmovsd xmm5, qword ptr [rip + long_2426b0]
	mov rdi, r14
	lea rsi, [rip + speedometer_glow_shape]
	mov edx, dword ptr [rax + 8]
	call draw_glow_rect
	vmovsd xmm0, qword ptr [rbp - 56]
	imul r13d, r15d
	mov rax, r15
	mov qword ptr [rbp - 328], r15
	xor r15d, r15d
	vmulsd xmm0, xmm0, qword ptr [rip + long_244318]
	shr rax, 32
	mov qword ptr [rbp - 88], rax
	mov r14d, r13d
	mov r13, qword ptr [rbp - 48]
	vmovsd qword ptr [rbp - 120], xmm0
.L1dd4de:
	cmp r15d, dword ptr [rbp - 176]
	jg .L1dd578
	vmovsd xmm1, qword ptr [rbp - 56]
	vmovsd xmm0, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 112]
	vmovsd xmm2, qword ptr [rbp - 120]
	xor eax, eax
	cmp r12d, r14d
	mov rdi, r13
	lea rsi, [rip + speedometer_plate_shape]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0x0a,0x54,0x06,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0xf3,0x53,0x06,0x00
.endif
	vmovsd xmm0, qword ptr [rip + long_2433b8]
	setge al
	mov ebx, dword ptr [rcx + 8*rax + 4]
	mov edx, ebx
	vmovsd qword ptr [rbp - 160], xmm1
	call draw_beveled_plate
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rbp - 160]
	vmovsd xmm2, qword ptr [rbp - 120]
	mov rdi, r13
	lea rsi, [rip + speedometer_glow_shape]
	mov edx, ebx
	call draw_beveled_plate
	vmovsd xmm0, qword ptr [rbp - 80]
	add r12d, dword ptr [rbp - 88]
	inc r15d
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rbp - 80], xmm0
	jmp .L1dd4de
.L1dd578:
	cmp dword ptr [rbp - 308], 0
	jle .L1dd663
	mov rax, qword ptr [rbp - 144]
	xor ebx, ebx
	lea r12, [rbp - 624]
	xor r15d, r15d
	lea r14, [rax + 240]
	mov rax, qword ptr [rbp - 256]
	mov r13, rax
	vcvtsi2sd xmm0, xmm15, eax
	mov rax, qword ptr [rbp - 88]
	shr r13, 32
	vmovsd qword ptr [rbp - 80], xmm0
	imul eax, r13d
	mov qword ptr [rbp - 88], rax
.L1dd5c2:
	cmp ebx, dword ptr [rbp - 256]
	jg .L1dd663
	vmovupd xmm0, xmmword ptr [r14]
	vmovups xmm1, xmmword ptr [r14 + 12]
	vmovups xmmword ptr [rbp - 548], xmm1
	vmovapd xmmword ptr [rbp - 560], xmm0
	vcvtsi2sd xmm0, xmm15, ebx
	vmulsd xmm0, xmm0, qword ptr [rip + hud_long_242918]
	vdivsd xmm0, xmm0, qword ptr [rbp - 80]
	vcvtsd2ss xmm0, xmm0, xmm0
	vaddss xmm0, xmm0, dword ptr [rbp - 560]
	vmovss dword ptr [rbp - 560], xmm0
	cmp r15d, dword ptr [rbp - 312]
	jge .L1dd61f
	mov eax, dword ptr [rbp - 544]
	jmp .L1dd626
.L1dd61f:
	mov rax, qword ptr [rbp - 112]
	mov eax, dword ptr [rax + 12]
.L1dd626:
	mov rdi, r12
	mov esi, ebx
	mov dword ptr [rbp - 544], eax
	call append_number
	mov rdi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 144]
	lea rsi, [rip + speedometer_plate_shape]
	lea rcx, [rbp - 560]
	mov r8, r12
	call draw_centered_vector_text
	add r15d, dword ptr [rbp - 88]
	add ebx, r13d
	jmp .L1dd5c2
.L1dd663:
	mov rax, qword ptr [rbp - 328]
	lea rcx, [rip + aRpmX100]
	lea rdi, [rip + aRpmX1000]
	shr rax, 35
	cmp eax, 125
	cmovb rdi, rcx
	call translate_text
	lea rdx, [rip + speedometer_plate_shape]
	push 4
	pop rbx
	mov r14, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 144]
	mov ecx, ebx
	mov r8, rax
	mov rdi, r14
	call draw_speedo_label
	vmovsd xmm0, qword ptr [rbp - 56]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x7d,0x1a,0x15,0x48,0x3b,0x06,0x00
.else
	.byte 0xc4,0xe2,0x7d,0x1a,0x15,0x31,0x3b,0x06,0x00
.endif
	movabs rax, -4576202579175800832
	lea rcx, [rbp - 624]
	lea rsi, [rip + hud_data_318a10]
	mov rdi, r14
	xor edx, edx
	mov r8d, ebx
	vmulsd xmm0, xmm0, qword ptr [rip + hud_long_242f18]
	mov qword ptr [rcx], rax
	movabs rax, 4642577897121382400
	vmovapd xmmword ptr [rbp - 80], xmm0
	vbroadcastsd ymm0, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x7d,0x0d,0x0d,0xff,0x78,0x06,0x00,0x07
.else
	.byte 0xc4,0xe3,0x7d,0x0d,0x0d,0xe8,0x78,0x06,0x00,0x07
.endif
	vunpcklpd xmm0, xmm2, xmm0
	vblendpd ymm0, ymm2, ymm0, 3
	vaddpd ymm0, ymm1, ymm0
	vmovupd ymmword ptr [rcx + 8], ymm0
	vmovaps xmm0, xmmword ptr [rip + hud_block_242500]
	vmovups xmmword ptr [rcx + 40], xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov qword ptr [rcx + 56], rax
	vzeroupper
	call fill_polygon
	push 18
	pop rbx
	push 5
	pop r13
	lea r14, [rip + hud_data_318a70]
	lea r15, [rbp - 560]
	push 6
	pop r12
.L1dd74e:
	cmp r13d, 15
	je .L1dd876
	mov eax, ebx
	xor edx, edx
	mov cx, 140
	vmovsd xmm7, qword ptr [rip + hud_long_242d28]
	vmovsd xmm5, qword ptr [rip + long_2433b8]
	vmovsd xmm2, qword ptr [rip + hud_long_244678]
	mov rsi, r14
	mov r8d, r12d
	imul eax, r13d
	div cx
	movsx ecx, ax
	add eax, 288
	vmovapd xmm6, xmmword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 48]
	vcvtsi2sd xmm0, xmm15, ecx
	cwde
	vmulsd xmm3, xmm0, qword ptr [rip + long_242ea0]
	mov rcx, r15
	vcvtsi2sd xmm1, xmm15, eax
	movabs rax, 4643774165772402688
	vsubsd xmm4, xmm7, xmm1
	vsubsd xmm2, xmm2, xmm0
	vfmadd213sd xmm4, xmm5, xmm6
	vmovsd qword ptr [rbp - 560], xmm4
	vaddsd xmm4, xmm3, xmm4
	vmovsd qword ptr [rbp - 552], xmm1
	vmovsd qword ptr [rbp - 544], xmm4
	vmovsd qword ptr [rbp - 536], xmm1
	vsubsd xmm1, xmm3, xmm1
	vaddsd xmm1, xmm1, xmm7
	vfmadd213sd xmm1, xmm5, xmm6
	vaddsd xmm1, xmm1, xmm0
	vmovsd qword ptr [rbp - 528], xmm1
	vaddsd xmm1, xmm2, xmm3
	mov qword ptr [rbp - 520], rax
	mov rax, qword ptr [rbp - 112]
	vsubsd xmm1, xmm7, xmm1
	mov edx, dword ptr [rax + 8]
	vfmadd213sd xmm1, xmm5, xmm6
	vaddsd xmm1, xmm1, xmm0
	vaddsd xmm0, xmm2, xmm0
	vmovsd qword ptr [rbp - 512], xmm1
	vmovsd qword ptr [rbp - 504], xmm0
	vsubsd xmm0, xmm7, xmm2
	vfmadd213sd xmm0, xmm5, xmm6
	vaddsd xmm1, xmm3, xmm0
	vmovsd qword ptr [rbp - 496], xmm1
	vmovsd qword ptr [rbp - 488], xmm2
	vmovsd qword ptr [rbp - 480], xmm0
	vmovsd xmm0, qword ptr [rip + long_2427e0]
	vmovsd qword ptr [rbp - 472], xmm2
	call fill_polygon
	add ebx, 18
	inc r13d
	jmp .L1dd74e
.L1dd876:
	vmovaps xmm0, xmmword ptr [rbp - 288]
	mov eax, dword ptr [rbp - 272]
	mov dword ptr [rip + hud_int_318848], eax
	movabs rax, 4621256167635550208
	vmovups xmmword ptr [rip + hud_block_318838], xmm0
	or dword ptr [rip + hud_int_31885c], -1
	or qword ptr [rip + hud_long_318854], -1
	mov qword ptr [rip + hud_long_318778], rax
.L1dd8b2:
	vmovsd xmm0, qword ptr [rip + speedometer_needle_smoothing]
	cmp dword ptr [rip + speedometer_gear_value], 0
	vmovapd xmm1, xmm0
	js .L1dd8d7
	vcvtsi2sd xmm1, xmm15, dword ptr [rip + speedometer_gear_value]
	vmulsd xmm1, xmm1, qword ptr [rip + long_243568]
.L1dd8d7:
	vmovsd xmm3, qword ptr [rbp - 64]
	vsubsd xmm1, xmm1, xmm0
	mov r12, qword ptr [rbp - 48]
	mov r13, qword ptr [rbp - 144]
	vaddsd xmm2, xmm3, qword ptr [rip + long_242f20]
	vdivsd xmm2, xmm3, xmm2
	vfmadd213sd xmm2, xmm1, xmm0
	vmovsd qword ptr [rip + speedometer_needle_smoothing], xmm2
	mov ecx, dword ptr [rip + hud_int_31884c]
	mov r14d, dword ptr [rip + hud_int_318850]
	vcvtsi2sd xmm0, xmm15, ecx
	vaddsd xmm1, xmm0, qword ptr [rip + long_2430e0]
	vaddsd xmm0, xmm0, qword ptr [rip + hud_long_243158]
	vcmpnltsd xmm0, xmm2, xmm0
	vcmpnltsd xmm1, xmm1, xmm2
	vandpd xmm0, xmm1, xmm0
	vaddsd xmm1, xmm2, qword ptr [rip + long_2436a0]
	vmovd edx, xmm0
	vcvttsd2si eax, xmm1
	cmp ecx, eax
	sete cl
	or cl, dl
	test cl, 1
	je .L1dda08
.L1dd953:
	mov rax, qword ptr [rbp - 248]
	imul eax, dword ptr [rbp - 296]
	xor ebx, ebx
	mov qword ptr [rbp - 248], rax
	push -1
	pop r15
.L1dd96e:
	cmp rbx, 4
	je .L1dd9d1
	movsxd rax, dword ptr [rip + hud_int_318850]
	mov r8d, r15d
	vxorps xmm0, xmm0, xmm0
	cmp rbx, rax
	jge .L1dd9a4
	lea rcx, [rip + speedometer_digit_drum_state]
	vmovsd xmm0, qword ptr [rcx + 8*rbx + 184]
	movsx r8d, byte ptr [rbx + rcx + 300]
	add r8d, -48
.L1dd9a4:
	vmovsd xmm2, qword ptr [rbp - 64]
	cmp eax, r14d
	je .L1dd9b2
	vxorpd xmm2, xmm2, xmm2
.L1dd9b2:
	vmovsd xmm1, qword ptr [rip + long_243370]
	mov rdi, r12
	mov rsi, r13
	mov edx, 16777215
	mov ecx, ebx
	call animate_digit_drum
	inc rbx
	jmp .L1dd96e
.L1dd9d1:
	mov rax, qword ptr [rbp - 112]
	vmovsd xmm0, qword ptr [rip + long_244318]
	mov edi, 16777215
	mov esi, dword ptr [rax]
	call blend_colors
	mov ecx, dword ptr [rip + hud_data_318738]
	cmp ecx, 98
	je .L1dda97
	cmp ecx, 99
	jne .L1ddbb0
	push 13
	jmp .L1dda99
.L1dda08:
	mov ecx, eax
	mov dword ptr [rip + hud_int_31884c], eax
	mov esi, 9999
	lea rbx, [rip + hud_data_31888c]
	sar ecx, 31
	mov rdi, rbx
	andn eax, ecx, eax
	cmp eax, esi
	cmovl esi, eax
	call append_number
	sub eax, ebx
	lea rdx, [rip + hud_data_241280]
	vmovsd xmm1, qword ptr [rip + long_2435c8]
	movsxd rcx, eax
	mov dword ptr [rip + hud_int_318850], eax
	dec eax
	vcvtss2sd xmm0, xmm15, dword ptr [rdx + 4*rcx - 4]
	lea rcx, [rip + speedometer_digit_drum_state]
	lea rdx, [rip + hud_data_241750]
.L1dda61:
	test eax, eax
	js .L1dd953
	mov esi, eax
	xor edi, edi
	cmp byte ptr [rsi + rcx + 300], 49
	sete dil
	dec eax
	vmovsd xmm2, qword ptr [rdx + 8*rdi]
	vmulsd xmm3, xmm2, xmm1
	vaddsd xmm3, xmm0, xmm3
	vsubsd xmm0, xmm0, xmm2
	vmovsd qword ptr [rcx + 8*rsi + 184], xmm3
	jmp .L1dda61
.L1dda97:
	push 12
.L1dda99:
	pop r8
.L1dda9b:
	vcvtss2sd xmm0, xmm15, dword ptr [r13 + 72]
	push 4
	pop rcx
	vmovsd xmm1, qword ptr [rip + hud_long_243160]
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r12
	mov rsi, r13
	mov edx, eax
	call animate_digit_drum
	vmovsd xmm0, qword ptr [rip + speedometer_bar_smoothing]
	mov ecx, dword ptr [rip + hud_data_318730]
	vxorpd xmm1, xmm1, xmm1
	test ecx, ecx
	jle .L1ddadb
	vcvtsi2sd xmm1, xmm15, dword ptr [rip + speedometer_shown_values]
.L1ddadb:
	vmovsd xmm3, qword ptr [rbp - 64]
	vsubsd xmm1, xmm1, xmm0
	mov rax, qword ptr [rbp - 296]
	vaddsd xmm2, xmm3, qword ptr [rip + long_242d68]
	vdivsd xmm2, xmm3, xmm2
	vfmadd213sd xmm2, xmm1, xmm0
	vcvtsi2sd xmm0, xmm15, eax
	shr rax, 32
	vmulsd xmm0, xmm2, xmm0
	vmovsd qword ptr [rip + speedometer_bar_smoothing], xmm2
	vxorpd xmm2, xmm2, xmm2
	vcvtsi2sd xmm1, xmm15, rax
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + long_2426e0]
	vucomisd xmm1, xmm0
	ja .L1ddb3c
	mov rdx, qword ptr [rbp - 248]
	inc edx
	vcvtsi2sd xmm1, xmm15, edx
	vminsd xmm2, xmm1, xmm0
.L1ddb3c:
	vcvttsd2si r14d, xmm2
	cmp dword ptr [rip + hud_long_318854], r14d
	jne .L1ddb5b
	vmovsd xmm1, qword ptr [rip + hud_long_318778]
	vcvtsi2sd xmm0, xmm15, r14d
	jmp .L1ddd11
.L1ddb5b:
	vmovsd xmm1, qword ptr [rip + hud_long_242918]
	mov rsi, qword ptr [rbp - 248]
	test ecx, ecx
	vmovsd qword ptr [rbp - 120], xmm2
	setle dl
	xor r15d, r15d
	vcvtsi2sd xmm0, xmm15, esi
	cmp esi, r14d
	setl cl
	or dl, cl
	vcvtsi2sd xmm3, xmm15, r14d
	vdivsd xmm1, xmm1, xmm0
	vmovsd xmm0, qword ptr [rip + hud_long_242920]
	vmovsd qword ptr [rbp - 160], xmm3
	vfmadd231sd xmm0, xmm3, xmm1
	vmovsd qword ptr [rbp - 88], xmm1
	je .L1ddbd2
	mov r15b, cl
	add r15d, r15d
	jmp .L1ddbec
.L1ddbb0:
	test ecx, ecx
	push 10
	pop r8
	js .L1dda9b
	je .L1deea7
	cmp ecx, 10
	push 14
	pop r8
	cmovb r8d, ecx
	jmp .L1dda9b
.L1ddbd2:
	mov ecx, dword ptr [rip + hud_data_318734]
	imul ecx, dword ptr [rbp - 296]
	imul eax, r14d
	xor r15d, r15d
	cmp eax, ecx
	setge r15b
.L1ddbec:
	lea rbx, [rip + data_248a8d]
	lea rsi, [rip + hud_data_3189e0]
	mov rdi, r12
	vmovsd qword ptr [rbp - 80], xmm0
	mov rdx, rbx
	call set_flash_number_property
	vmovsd xmm0, qword ptr [rbp - 80]
	lea rsi, [rip + hud_data_318a40]
	mov rdi, r12
	mov rdx, rbx
	call set_flash_number_property
	vmovsd xmm0, qword ptr [rbp - 80]
	lea rsi, [rip + hud_data_318aa0]
	mov rdi, r12
	mov rdx, rbx
	call set_flash_number_property
	mov ecx, dword ptr [rip + hud_long_318854]
	test r14d, r14d
	sete al
	test ecx, ecx
	sete cl
	js .L1ddc4f
	xor al, cl
	je .L1ddc72
.L1ddc4f:
	xor r8d, r8d
	test r14d, r14d
	lea rsi, [rip + hud_data_318a40]
	lea rdx, [rip + data_25812e]
	setg r8b
	push 2
	pop rcx
	mov rdi, r12
	call set_flash_property
.L1ddc72:
	cmp r15d, dword ptr [rip + hud_data_318858]
	je .L1ddcdd
	lea rsi, [rip + hud_data_318ad0]
	lea rdx, [rip + data_250b2d]
	vxorps xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r12
	xor ecx, ecx
	call call_shape_method
	cmp r15d, 1
	ja .L1ddcdd
	vmovsd xmm0, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 112]
	xor eax, eax
	test r15d, r15d
	lea rsi, [rip + hud_data_318ad0]
	vxorpd xmm1, xmm1, xmm1
	mov rdi, r12
	vmulsd xmm2, xmm0, qword ptr [rip + long_244318]
	vmovsd xmm0, qword ptr [rip + long_243370]
	setne al
	mov edx, dword ptr [rcx + 8*rax + 4]
	call draw_beveled_plate
.L1ddcdd:
	vmovsd xmm1, qword ptr [rip + long_242ba0]
	vmovsd xmm2, qword ptr [rbp - 120]
	vmovsd xmm0, qword ptr [rbp - 160]
	movabs rax, 4621256167635550208
	mov dword ptr [rip + hud_long_318854], r14d
	mov dword ptr [rip + hud_data_318858], r15d
	mov qword ptr [rip + hud_long_318778], rax
.L1ddd11:
	vaddsd xmm3, xmm1, qword ptr [rip + long_2429a8]
	vsubsd xmm0, xmm2, xmm0
	vucomisd xmm0, xmm3
	ja .L1ddd31
	vaddsd xmm1, xmm1, qword ptr [rip + hud_long_242a48]
	vucomisd xmm1, xmm0
	jbe .L1ddd4f
.L1ddd31:
	lea rsi, [rip + hud_data_318aa0]
	lea rdx, [rip + aAlpha]
	mov rdi, r12
	vmovsd qword ptr [rip + hud_long_318778], xmm0
	call set_flash_number_property
.L1ddd4f:
	mov edi, dword ptr [rip + hud_data_31873c]
	mov ebx, dword ptr [rip + speedometer_shown_extra_values]
	mov r14d, dword ptr [rip + hud_data_318750]
	mov dword ptr [rbp - 560], edi
	mov dword ptr [rbp - 556], ebx
	mov dword ptr [rbp - 552], r14d
	call get_lit_segment_count
	mov edi, ebx
	mov r15d, eax
	call get_lit_segment_count
	mov ebx, eax
	mov edi, r14d
	shl ebx, 5
	or ebx, r15d
	call get_lit_segment_count
	shl eax, 10
	or eax, ebx
	cmp eax, dword ptr [rip + hud_int_31885c]
	jne .L1de105
.L1ddda5:
	vmovsd xmm1, qword ptr [rbp - 64]
	add qword ptr [rbp - 112], 12
	lea r15, [rip + hud_data_318b90]
	lea rdx, [rip + hud_data_241cb0]
	mov r13d, 4294967116
	mov esi, 622
	xor r14d, r14d
	vaddsd xmm0, xmm1, qword ptr [rip + long_244830]
	vdivsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 80], xmm0
.L1ddddc:
	cmp r14, 3
	je .L1dde25
	cmp r14, 7
	je .L1de0fc
	push 100
	pop rax
	cmp r14, 4
	jb .L1dddfd
	mov eax, dword ptr [rbp + 4*r14 - 576]
.L1dddfd:
	cmp r14d, 2
	je .L1de0e1
	cmp r14d, 1
	je .L1de0d3
	test r14d, r14d
	jne .L1de0ef
	mov ebx, dword ptr [rip + hud_data_318744]
	and ebx, 32
	jmp .L1dde32
.L1dde25:
	mov eax, dword ptr [rip + hud_data_318740]
	xor ebx, ebx
	test eax, eax
	setg bl
.L1dde32:
	vxorpd xmm0, xmm0, xmm0
	test ebx, ebx
	je .L1dde4a
	cmp r14, 1
	je .L1dde53
	cmp eax, 15
	jle .L1dde53
	xor r12d, r12d
	jmp .L1dde69
.L1dde4a:
	xor r12d, r12d
	vxorpd xmm1, xmm1, xmm1
	jmp .L1dde71
.L1dde53:
	vmovsd xmm0, qword ptr [rbp - 64]
	lea rax, [rip + speedometer_digit_drum_state]
	mov r12b, 1
	vaddsd xmm0, xmm0, qword ptr [rax + 8*r14 + 88]
.L1dde69:
	vmovsd xmm1, qword ptr [rip + long_243370]
.L1dde71:
	lea rcx, [rip + speedometer_digit_drum_state]
	test ebx, ebx
	vmovsd qword ptr [rcx + 8*r14 + 88], xmm0
	sete al
	vmovsd xmm3, qword ptr [rcx + 8*r14 + 32]
	mov ecx, r12d
	xor cl, 1
	or cl, al
	jne .L1ddf1e
	vmovsd xmm1, qword ptr [rip + long_2439f0]
	movabs rax, 4607182418800017408
	mov qword ptr [rbp - 168], rax
	vucomisd xmm1, xmm0
	vmovsd xmm1, qword ptr [rip + long_243370]
	jbe .L1ddf1e
	vmulsd xmm0, xmm0, qword ptr [rip + long_2438c8]
	mov dword ptr [rbp - 120], esi
	lea rdi, [rbp - 624]
	lea rsi, [rbp - 168]
	mov qword ptr [rbp - 160], r15
	mov r15d, r13d
	mov r13, rdx
	vmovsd qword ptr [rbp - 88], xmm3
	call compute_sin_cos_degrees
	vmovsd xmm1, qword ptr [rbp - 168]
	vmovsd xmm0, qword ptr [rip + long_244298]
	vmovsd xmm3, qword ptr [rbp - 88]
	mov rdx, r13
	mov r13d, r15d
	mov esi, dword ptr [rbp - 120]
	mov r15, qword ptr [rbp - 160]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0x99,0x0d,0xfa,0x55,0x06,0x00
.else
	.byte 0xc4,0xe2,0xf9,0x99,0x0d,0xe3,0x55,0x06,0x00
.endif
.L1ddf1e:
	vsubsd xmm2, xmm1, xmm3
	vfmadd132sd xmm2, xmm3, qword ptr [rbp - 80]
	test ebx, ebx
	jne .L1ddf42
	vmovsd xmm1, qword ptr [rip + long_2429a8]
	vxorpd xmm0, xmm0, xmm0
	vucomisd xmm1, xmm2
	ja .L1de086
.L1ddf42:
	vucomisd xmm2, qword ptr [rip + long_2432c8]
	setbe al
	test ebx, ebx
	je .L1ddf5e
	vmovsd xmm0, qword ptr [rip + long_243370]
	or r12b, al
	je .L1ddf70
.L1ddf5e:
	vxorpd xmm1, xmm1, xmm1
	vmovapd xmm0, xmm2
	vucomisd xmm2, xmm1
	jbe .L1de082
.L1ddf70:
	mov eax, dword ptr [rip + hud_int_318888]
	bt eax, r14d
	jb .L1de086
	vmovsd qword ptr [rbp - 88], xmm0
	push 1
	pop rcx
	vcvtsi2sd xmm0, xmm15, r13d
	vaddsd xmm0, xmm0, qword ptr [rip + hud_long_244898]
	vmovsd xmm1, qword ptr [rip + hud_long_242730]
	shlx ecx, ecx, r14d
	mov qword ptr [rbp - 160], rdx
	mov r12d, 594
	mov dword ptr [rbp - 120], esi
	or eax, ecx
	cmp r14, 4
	mov dword ptr [rip + hud_int_318888], eax
	mov rax, qword ptr [rbp - 112]
	cmovb r12d, esi
	cmovb rax, rdx
	jb .L1ddfd0
	vmovapd xmm1, xmm0
.L1ddfd0:
	vaddsd xmm3, xmm1, qword ptr [rip + hud_long_244080]
	mov ebx, dword ptr [rax]
	lea eax, [r12 - 12]
	vmovsd qword ptr [rbp - 56], xmm1
	vmovsd xmm1, qword ptr [rip + long_2445e8]
	vmovsd xmm4, qword ptr [rip + long_242ab0]
	vmovsd xmm5, qword ptr [rip + long_2430f0]
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r15
	vcvtsi2sd xmm2, xmm15, eax
	vmovsd xmm0, qword ptr [rip + long_242700]
	mov edx, ebx
	call draw_glow_rect
	cmp r14, 3
	ja .L1de032
	vmovsd xmm0, qword ptr [rip + long_244308]
	mov edi, ebx
	mov esi, 16777215
	call blend_colors
	mov ebx, eax
.L1de032:
	vcvtsi2sd xmm1, xmm15, r12d
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm2, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 144]
	mov ecx, r14d
	mov rsi, r15
	mov r8d, ebx
	or ecx, 1792
	call draw_colored_glyph
	lea rax, [rip + speedometer_digit_drum_state]
	vmovsd xmm0, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 160]
	mov esi, dword ptr [rbp - 120]
	vmovsd xmm3, qword ptr [rax + 8*r14 + 32]
	jmp .L1de086
.L1de082:
	vmovapd xmm0, xmm2
.L1de086:
	vucomisd xmm0, xmm3
	jne .L1de08e
	jnp .L1de0bc
.L1de08e:
	mov rdi, qword ptr [rbp - 48]
	lea rax, [rip + speedometer_digit_drum_state]
	mov r12d, esi
	mov rbx, rdx
	lea rsi, [r15 - 48]
	lea rdx, [rip + aAlpha]
	vmovsd qword ptr [rax + 8*r14 + 32], xmm0
	call set_flash_number_property
	mov esi, r12d
	mov rdx, rbx
.L1de0bc:
	inc r14
	add r15, 96
	add rdx, 4
	add r13d, 45
	add esi, 71
	jmp .L1ddddc
.L1de0d3:
	mov ebx, dword ptr [rip + hud_data_318744]
	and ebx, 64
	jmp .L1dde32
.L1de0e1:
	mov ebx, dword ptr [rip + hud_data_318744]
	and ebx, 5
	jmp .L1dde32
.L1de0ef:
	xor ebx, ebx
	cmp eax, 16
	setb bl
	jmp .L1dde32
.L1de0fc:
	mov r13, qword ptr [rbp - 48]
	jmp .L1de231
.L1de105:
	lea r14, [rip + hud_data_318b30]
	lea rdx, [rip + data_250b2d]
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r12
	xor ecx, ecx
	mov dword ptr [rip + hud_int_31885c], eax
	xor ebx, ebx
	mov rsi, r14
	call call_shape_method
.L1de134:
	cmp rbx, 3
	je .L1ddda5
	mov edi, dword ptr [rbp + 4*rbx - 560]
	call get_lit_segment_count
	mov r15d, eax
	test eax, eax
	je .L1de1a2
	imul esi, ebx, 45
	imul ecx, r15d, 11
	mov rax, qword ptr [rbp - 112]
	vmovsd xmm1, qword ptr [rip + long_2438d8]
	vmovsd xmm2, qword ptr [rip + hud_long_243f68]
	vmovsd xmm5, qword ptr [rip + long_2436d0]
	mov rdi, r12
	add esi, 235
	add ecx, -3
	vcvtsi2sd xmm3, xmm15, esi
	vcvtsi2sd xmm4, xmm15, ecx
	vmovsd xmm0, qword ptr [rip + long_243cf8]
	mov edx, dword ptr [rax + 8]
	mov rsi, r14
	vmovsd qword ptr [rbp - 80], xmm3
	call draw_glow_rect
	jmp .L1de1b3
.L1de1a2:
	imul eax, ebx, 45
	add eax, 235
	vcvtsi2sd xmm0, xmm15, eax
	vmovsd qword ptr [rbp - 80], xmm0
.L1de1b3:
	xor r12d, r12d
	mov r13d, 625
.L1de1bc:
	cmp r15d, r12d
	je .L1de211
	vcvtsi2sd xmm1, xmm15, r13d
	mov rcx, qword ptr [rbp - 112]
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm2, qword ptr [rbp - 80]
	vmovsd xmm3, qword ptr [rip + long_243230]
	vmovsd xmm4, qword ptr [rip + long_2436d0]
	vmovsd xmm5, qword ptr [rip + long_2447a0]
	xor eax, eax
	cmp r12d, 3
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r14
	setb al
	mov edx, dword ptr [rcx + 8*rax + 4]
	call draw_filled_round_rect
	inc r12d
	add r13d, 11
	jmp .L1de1bc
.L1de211:
	mov r12, qword ptr [rbp - 48]
	inc rbx
	jmp .L1de134
.L1de21d:
	vxorpd xmm0, xmm0, xmm0
.L1de221:
	vmovsd qword ptr [rip + speedometer_needle_smoothing], xmm0
	and qword ptr [rip + speedometer_bar_smoothing], 0
.L1de231:
	mov esi, dword ptr [rbp - 180]
.L1de237:
	mov eax, dword ptr [rip + speedometer_redraw_style]
	push -1
	pop r15
	or eax, esi
	jne .L1de267
	cmp dword ptr [rip + is_menu_open], 0
	jne .L1de267
	cmp dword ptr [rip + is_game_input_blocked], 0
	jne .L1de267
	cmp dword ptr [rip + is_emote_wheel_enabled], 0
	jne .L1de267
	mov r15d, dword ptr [rip + speedometer_speed_value]
.L1de267:
	mov r12d, dword ptr [rip + speedometer_style]
	cmp dword ptr [rip + speedometer_position_choice], 0
	js .L1de28b
	mov eax, dword ptr [rip + speedometer_position_choice]
	cmp eax, 4
	jg .L1de28b
	movsxd rax, dword ptr [rip + speedometer_position_choice]
	jmp .L1de28d
.L1de28b:
	xor eax, eax
.L1de28d:
	mov ecx, dword ptr [rip + speedometer_position_nudge]
	cmp ecx, -10
	jge .L1de2a2
	vmovsd xmm2, qword ptr [rip + long_242fe8]
	jmp .L1de2bf
.L1de2a2:
	mov ecx, dword ptr [rip + speedometer_position_nudge]
	cmp ecx, 10
	jle .L1de2b7
	vmovsd xmm2, qword ptr [rip + long_243560]
	jmp .L1de2bf
.L1de2b7:
	vcvtsi2sd xmm2, xmm15, dword ptr [rip + speedometer_position_nudge]
.L1de2bf:
	lea rcx, [rip + hud_data_2c5320]
	vcvtss2sd xmm0, xmm15, dword ptr [rcx + 8*rax]
	vmovsd xmm1, qword ptr [rip + long_243cf0]
	vaddsd xmm0, xmm0, xmm1
	vcvtss2sd xmm3, xmm15, dword ptr [rcx + 8*rax + 4]
	vmovsd qword ptr [rbp - 240], xmm0
	vaddsd xmm1, xmm3, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xb9,0x0d,0x36,0x46,0x06,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xb9,0x0d,0x1f,0x46,0x06,0x00
.endif
	vmovsd qword ptr [rbp - 168], xmm1
	test r15d, r15d
	js .L1de33b
	push 8
	pop rsi
	vmovsd xmm0, qword ptr [rip + long_2429e8]
	lea rbx, [rbp - 240]
	lea r14, [rbp - 168]
	mov rdi, r13
	mov rdx, rbx
	mov rcx, r14
	vmovaps xmm1, xmm0
	call track_game_menu_widgets
	vmovsd xmm0, qword ptr [rbx]
	vmovsd xmm1, qword ptr [r14]
	cmp eax, 1
	sbb eax, eax
	or r15d, eax
.L1de33b:
	vaddsd xmm2, xmm0, qword ptr [rip + hud_long_244590]
	vaddsd xmm1, xmm1, qword ptr [rip + hud_long_243d00]
	mov rbx, qword ptr [rbp - 192]
	lea rax, [rbx + 104]
	lea r14, [rbx + 8]
	lea rsi, [rbx + 56]
	mov qword ptr [rbp - 112], rax
	lea rax, [rbx + 152]
	mov qword ptr [rbp - 80], rax
	lea rax, [rbx + 200]
	mov qword ptr [rbp - 120], rax
	vmovsd qword ptr [rbp - 240], xmm2
	vmovsd qword ptr [rbp - 168], xmm1
	cmp dword ptr [rbx + 32], 0
	je .L1de3bb
	cmp dword ptr [rbx + 80], 0
	je .L1de3a1
	cmp dword ptr [rbx + 176], 0
	jne .L1de5f7
.L1de3a1:
	movabs rcx, 627065229320
	mov rax, qword ptr [rip + hud_long_318428]
	cmp rax, qword ptr [rcx]
	je .L1de5f7
.L1de3bb:
	test r15d, r15d
	js .L1dee59
	movabs rax, 627065229320
	mov qword ptr [rbp - 56], rsi
	vmovsd qword ptr [rbp - 144], xmm1
	vmovsd qword ptr [rbp - 64], xmm2
	mov rax, qword ptr [rax]
	mov qword ptr [rip + hud_long_318428], rax
	cmp dword ptr [rbx + 80], 0
	jne .L1de45e
	lea rdi, [rbx + 56]
	call clear_flash_value
	lea rdx, [rip + aFlashDisplaySh]
	mov eax, GAME_CODE_214F9B0
	mov rdi, r13
	lea rsi, [rbx + 56]
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call rax
	test al, al
	je .L1de45e
	movabs rax, 627065229320
	lea rdx, [rip + aAddchild]
	lea rsi, [rax + 16]
	push 1
	pop r8
	mov rdi, r13
	lea rcx, [rbx + 56]
	call invoke_flash_method
	lea rdi, [rbx + 104]
	call clear_flash_value
	lea rdx, [rip + data_24ec6d]
	mov rdi, r13
	lea rsi, [rbx + 56]
	lea rcx, [rbx + 104]
	call get_flash_member
.L1de45e:
	cmp dword ptr [rbx + 176], 0
	jne .L1de54e
	lea rcx, [rip + aImg52350170813]
	mov rdi, r13
	lea rsi, [rbx + 200]
	lea rdx, [rbx + 152]
	call create_picture_loader
	test eax, eax
	je .L1de54e
	movabs rax, 627065229320
	lea rdx, [rip + aAddchild]
	lea rsi, [rax + 16]
	push 1
	pop r8
	mov rbx, qword ptr [rbp - 80]
	mov rdi, r13
	mov rcx, rbx
	call invoke_flash_method
	vmovsd xmm0, qword ptr [rbp - 64]
	lea rdx, [rip + data_248a8d]
	vaddsd xmm0, xmm0, qword ptr [rip + hud_long_242740]
	vmovq r8, xmm0
	push 5
	pop rcx
	mov rdi, r13
	mov rsi, rbx
	call set_flash_property
	vmovsd xmm0, qword ptr [rbp - 144]
	lea rdx, [rip + data_2476bd]
	mov rdi, r13
	mov rsi, rbx
	vaddsd xmm0, xmm0, qword ptr [rip + hud_long_243030]
	vmovq r8, xmm0
	push 5
	pop rcx
	call set_flash_property
	lea rdx, [rip + aScalex]
	movabs r8, 4605493568939753472
	mov rdi, r13
	mov rsi, rbx
	push 5
	pop rcx
	call set_flash_property
	lea rdx, [rip + aScaley]
	movabs r8, 4612811918334230528
	mov rdi, r13
	mov rsi, rbx
	push 5
	pop rcx
	mov rbx, qword ptr [rbp - 192]
	call set_flash_property
.L1de54e:
	cmp dword ptr [rbx + 32], 0
	je .L1de72a
	movabs rax, 627065229320
	lea rdx, [rip + aAddchild]
	lea rsi, [rax + 16]
	push 1
	pop r8
	mov rdi, r13
	mov rcx, r14
	call invoke_flash_method
.L1de57c:
	movabs rax, 4741671816366391296
	mov dword ptr [rip + speedometer_shown_gear], 4294967294
	or dword ptr [rip + speedometer_shown_speed], -1
	mov byte ptr [rip + is_speedometer_shown], 0
	and dword ptr [rip + speedometer_retry_at], 0
	xor esi, esi
	lea rdi, [rip + aSpeedoGaugeMad]
	mov qword ptr [rip + hud_long_318440], rax
	cmp dword ptr [rbx + 32], 0
	setne sil
	xor edx, edx
	cmp dword ptr [rbx + 128], 0
	setne dl
	xor ecx, ecx
	cmp dword ptr [rbx + 176], 0
	setne cl
	xor eax, eax
	call write_log_line
	vmovsd xmm2, qword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rbp - 144]
	cmp dword ptr [rbx + 32], 0
	mov rsi, qword ptr [rbp - 56]
	je .L1dee59
.L1de5f7:
	mov rax, qword ptr [rbp - 80]
	mov qword ptr [rbp - 624], rsi
	mov qword ptr [rbp - 616], rax
	mov qword ptr [rbp - 608], r14
	test r15d, r15d
	js .L1de6dd
	cmp dword ptr [rbx + 176], 0
	mov qword ptr [rbp - 56], r14
	mov dword ptr [rbp - 160], r12d
	je .L1de7b6
	test byte ptr [rip + is_speedometer_shown], 1
	jne .L1de7b6
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp eax, dword ptr [rip + speedometer_retry_at]
	js .L1de7b6
	vmovsd qword ptr [rbp - 144], xmm1
	vmovsd qword ptr [rbp - 64], xmm2
	mov r14, rsi
	mov r12d, r15d
	movabs r15, 627065229320
	lea rdx, [rip + data_25497f]
	mov rdi, r13
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rsi, qword ptr [rbp - 80]
	lea rcx, [r15 + 160]
	add eax, 30
	mov dword ptr [rip + speedometer_retry_at], eax
	call get_flash_member
	test eax, eax
	je .L1de75e
	cmp dword ptr [r15 + 184], 5
	jne .L1de75e
	cmp qword ptr [r15 + 192], 0
	je .L1de75e
	vmovsd xmm2, qword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rbp - 144]
	mov r15d, r12d
	mov r12d, dword ptr [rbp - 160]
	mov byte ptr [rip + is_speedometer_shown], 1
	jmp .L1de7b3
.L1de6dd:
	cmp dword ptr [rip + speedometer_shown_gear], -1
	je .L1de71e
	xor r15d, r15d
	lea rbx, [rip + data_25812e]
	push 2
	pop r14
.L1de6f4:
	cmp r15, 3
	je .L1de71e
	mov rsi, qword ptr [rbp + 8*r15 - 624]
	cmp dword ptr [rsi + 24], 0
	je .L1de719
	mov rdi, r13
	mov rdx, rbx
	mov ecx, r14d
	xor r8d, r8d
	call set_flash_property
.L1de719:
	inc r15
	jmp .L1de6f4
.L1de71e:
	or dword ptr [rip + speedometer_shown_gear], -1
	jmp .L1dee59
.L1de72a:
	mov rdi, r13
	mov rsi, r14
	call call_flash_on_stage
	cmp dword ptr [rbx + 32], 0
	je .L1de57c
	cmp dword ptr [rip + is_video_theme_playing], 0
	je .L1de57c
	mov rdi, r13
	mov rsi, r14
	xor edx, edx
	call apply_text_filter
	jmp .L1de57c
.L1de75e:
	movabs rdi, -523501708138004287
	call is_game_object_alive
	vmovsd xmm2, qword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rbp - 144]
	mov r15d, r12d
	mov r12d, dword ptr [rbp - 160]
	mov rsi, r14
	test eax, eax
	je .L1de7b6
	lea rdx, [rip + data_25a855]
	push 1
	pop r8
	mov rsi, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 120]
	mov rdi, r13
	call invoke_flash_method
	vmovsd xmm1, qword ptr [rbp - 144]
	vmovsd xmm2, qword ptr [rbp - 64]
.L1de7b3:
	mov rsi, r14
.L1de7b6:
	vmovsd xmm0, qword ptr [rip + hud_long_318440]
	vucomisd xmm0, xmm2
	jne .L1de7da
	jp .L1de7da
	vmovsd xmm0, qword ptr [rip + hud_long_318448]
	vucomisd xmm0, xmm1
	jne .L1de7da
	jnp .L1de8ca
.L1de7da:
	cmp dword ptr [rbx + 80], 0
	vmovsd qword ptr [rbp - 64], xmm2
	vmovsd qword ptr [rbp - 144], xmm1
	je .L1de838
	vmovq rbx, xmm1
	vmovq r8, xmm2
	lea rdx, [rip + data_248a8d]
	push 5
	pop rcx
	mov rdi, r13
	mov r14, rsi
	call set_flash_property
	lea rdx, [rip + data_2476bd]
	mov rdi, r13
	mov rsi, r14
	push 5
	pop rcx
	mov r8, rbx
	mov rbx, qword ptr [rbp - 192]
	call set_flash_property
	vmovsd xmm1, qword ptr [rbp - 144]
	vmovsd xmm2, qword ptr [rbp - 64]
.L1de838:
	cmp dword ptr [rbx + 176], 0
	je .L1de8a6
	vaddsd xmm0, xmm2, qword ptr [rip + hud_long_242740]
	lea rdx, [rip + data_248a8d]
	vmovq r8, xmm0
	push 5
	pop rbx
	mov r14, qword ptr [rbp - 80]
	mov rdi, r13
	mov ecx, ebx
	mov rsi, r14
	call set_flash_property
	vmovsd xmm0, qword ptr [rbp - 144]
	mov ecx, ebx
	mov rbx, qword ptr [rbp - 192]
	lea rdx, [rip + data_2476bd]
	mov rdi, r13
	mov rsi, r14
	vaddsd xmm0, xmm0, qword ptr [rip + hud_long_243030]
	vmovq r8, xmm0
	call set_flash_property
	vmovsd xmm1, qword ptr [rbp - 144]
	vmovsd xmm2, qword ptr [rbp - 64]
.L1de8a6:
	mov eax, dword ptr [rip + speedometer_shown_gear]
	vmovsd qword ptr [rip + hud_long_318440], xmm2
	vmovsd qword ptr [rip + hud_long_318448], xmm1
	test eax, eax
	push -3
	pop rcx
	cmovs ecx, eax
	mov dword ptr [rip + speedometer_shown_gear], ecx
.L1de8ca:
	cmp dword ptr [rip + speedometer_rpm_fraction], 0
	js .L1de8e1
	mov eax, dword ptr [rip + speedometer_rpm_fraction]
	push 5
	pop rcx
	cdq
	idiv ecx
	jmp .L1de8e4
.L1de8e1:
	push -1
	pop rax
.L1de8e4:
	xor edx, edx
	cmp r12d, 2
	mov dword ptr [rbp - 88], r15d
	sete cl
	cmp dword ptr [rbx + 128], 0
	je .L1deb98
	mov dl, cl
	shl edx, 6
	lea ecx, [rdx + rax + 65]
	cmp ecx, dword ptr [rip + speedometer_shown_speed]
	je .L1deb98
	mov r14, qword ptr [rbp - 112]
	mov rbx, r13
	mov dword ptr [rbp - 144], ecx
	lea rdx, [rip + data_250b2d]
	xor ecx, ecx
	xor r8d, r8d
	mov qword ptr [rbp - 64], rax
	xor r13d, r13d
	mov rdi, rbx
	mov rsi, r14
	call invoke_flash_method
	vmovsd xmm0, qword ptr [rip + hud_long_242740]
	vmovsd xmm1, qword ptr [rip + hud_long_243030]
	vmovsd xmm2, qword ptr [rip + long_2446f0]
	vmovsd xmm4, qword ptr [rip + long_244680]
	vmovsd xmm6, qword ptr [rip + long_243b70]
	push 36
	pop rcx
	vxorps xmm3, xmm3, xmm3
	vxorpd xmm5, xmm5, xmm5
	mov rdi, rbx
	mov rsi, r14
	xor edx, edx
	call draw_arc_segment
	vmovsd xmm2, qword ptr [rip + long_244308]
	vmovsd xmm3, qword ptr [rip + long_243eb8]
	vmovsd xmm4, qword ptr [rip + hud_long_242f28]
	vmovsd xmm5, qword ptr [rip + hud_long_242748]
	push 30
	pop rcx
	vmovsd xmm0, qword ptr [rip + hud_long_242740]
	vmovsd xmm1, qword ptr [rip + hud_long_243030]
	vmovsd xmm6, qword ptr [rip + long_243b70]
	mov rdi, rbx
	mov rsi, r14
	mov edx, 16777215
	call draw_arc_segment
	vmovsd xmm2, qword ptr [rip + long_243da8]
	vmovsd xmm3, qword ptr [rip + hud_long_243420]
	vmovsd xmm5, qword ptr [rip + long_242ff8]
	vmovsd xmm6, qword ptr [rip + long_243cc8]
	push 8
	pop rcx
	vmovsd xmm0, qword ptr [rip + hud_long_242740]
	vmovsd xmm1, qword ptr [rip + hud_long_243030]
	vmovsd xmm4, qword ptr [rip + hud_long_242f28]
	mov rdi, rbx
	mov rsi, r14
	mov edx, 14688314
	call draw_arc_segment
	lea r12, [rip + data_242120]
	lea r14, [rip + hud_data_240dc0]
	push 1
	pop rbx
	xor r15d, r15d
.L1dea28:
	cmp r15d, 17
	je .L1deabb
	vcvtsi2sd xmm0, xmm15, r13d
	vmulsd xmm0, xmm0, qword ptr [rip + long_244360]
	xor eax, eax
	test r15b, 1
	sete al
	vaddsd xmm0, xmm0, qword ptr [rip + long_243eb8]
	push 26
	pop rcx
	push 40
	pop rdx
	cmove ecx, edx
	shl eax, 3
	vmovsd xmm6, qword ptr [rip + long_243cc8]
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 112]
	mov edx, 16777215
	vmovsd xmm1, qword ptr [rax + r12]
	vmovsd xmm2, qword ptr [rax + r14]
	vsubsd xmm3, xmm0, xmm1
	vaddsd xmm4, xmm1, xmm0
	vmovsd xmm1, qword ptr [rip + long_243b70]
	vcvtsi2sd xmm0, xmm15, ecx
	mov ecx, ebx
	vsubsd xmm5, xmm1, xmm0
	vmovsd xmm0, qword ptr [rip + hud_long_242740]
	vmovsd xmm1, qword ptr [rip + hud_long_243030]
	call draw_arc_segment
	inc r15d
	add r13d, 270
	jmp .L1dea28
.L1deabb:
	mov rbx, qword ptr [rbp - 64]
	mov r13, qword ptr [rbp - 48]
	test ebx, ebx
	js .L1deb81
	vmovsd xmm0, qword ptr [rip + hud_long_242740]
	vmovsd xmm1, qword ptr [rip + hud_long_243030]
	vmovsd xmm2, qword ptr [rip + long_2443e8]
	vmovsd xmm3, qword ptr [rip + long_2434b8]
	vmovsd xmm4, qword ptr [rip + long_243c48]
	vmovsd xmm5, qword ptr [rip + long_244138]
	vmovsd xmm6, qword ptr [rip + hud_long_2448a8]
	push 10
	pop rcx
	mov rsi, qword ptr [rbp - 112]
	mov rdi, r13
	mov edx, 16777215
	call draw_arc_segment
	test ebx, ebx
	je .L1deb81
	vmovsd xmm0, qword ptr [rip + long_2436a0]
	call sample_theme_gradient
	vcvtsi2sd xmm0, xmm15, ebx
	vmulsd xmm0, xmm0, qword ptr [rip + hud_long_244178]
	vmovsd xmm3, qword ptr [rip + long_2434b8]
	vmovsd xmm1, qword ptr [rip + hud_long_243030]
	vmovsd xmm2, qword ptr [rip + long_2438e8]
	vmovsd xmm5, qword ptr [rip + long_244138]
	vmovsd xmm6, qword ptr [rip + hud_long_2448a8]
	vdivsd xmm0, xmm0, qword ptr [rip + long_2445e8]
	vaddsd xmm4, xmm0, xmm3
	vmovsd xmm0, qword ptr [rip + hud_long_242740]
	push 10
	pop rcx
	mov rsi, qword ptr [rbp - 112]
	mov rdi, r13
	mov edx, eax
	call draw_arc_segment
.L1deb81:
	mov eax, dword ptr [rbp - 144]
	mov r15d, dword ptr [rbp - 88]
	mov r12d, dword ptr [rbp - 160]
	mov dword ptr [rip + speedometer_shown_speed], eax
.L1deb98:
	lea rax, [rip + clock_gettime_function]
	vxorpd xmm0, xmm0, xmm0
	xor r14d, r14d
	cmp r12d, 2
	vmovapd xmmword ptr [rbp - 288], xmm0
	sete r12b
	cmp qword ptr [rax], 0
	je .L1debd8
	mov rax, qword ptr [rax]
	lea rbx, [rbp - 288]
	mov rdi, rbx
	call rax
	imul rax, qword ptr [rbx], 1000000
	add rax, qword ptr [rbx + 8]
	jmp .L1debda
.L1debd8:
	xor eax, eax
.L1debda:
	vmovsd xmm1, qword ptr [rip + hud_long_242d10]
	mov rcx, qword ptr [rip + speedometer_last_time_us]
	mov rdx, rax
	sub rdx, rcx
	jg .L1debf7
	vmovapd xmm0, xmm1
	jmp .L1dec04
.L1debf7:
	vcvtsi2sd xmm0, xmm15, rdx
	vmulsd xmm0, xmm0, qword ptr [rip + long_242ff0]
.L1dec04:
	mov rdx, qword ptr [rbp - 192]
	test rcx, rcx
	jne .L1dec14
	vmovapd xmm0, xmm1
.L1dec14:
	cmp dword ptr [rip + speedometer_gear_value], 0
	js .L1dec2f
	vcvtsi2sd xmm1, xmm15, dword ptr [rip + speedometer_gear_value]
	vmulsd xmm1, xmm1, qword ptr [rip + long_243568]
	jmp .L1dec34
.L1dec2f:
	vcvtsi2sd xmm1, xmm15, r15d
.L1dec34:
	vmovsd xmm2, qword ptr [rip + long_2437a0]
	mov qword ptr [rip + speedometer_last_time_us], rax
	vminsd xmm0, xmm2, xmm0
	vaddsd xmm3, xmm0, qword ptr [rip + long_243568]
	vmovsd xmm2, qword ptr [rip + speedometer_smoothed_speed]
	vsubsd xmm1, xmm1, xmm2
	vdivsd xmm0, xmm0, xmm3
	vfmadd213sd xmm0, xmm1, xmm2
	vmovsd qword ptr [rip + speedometer_smoothed_speed], xmm0
	cmp dword ptr [rdx + 176], 0
	je .L1decde
	mov r14b, r12b
	lea rax, [rip + hud_data_240e90]
	vmovsd xmm1, qword ptr [rax + 8*r14]
	vucomisd xmm0, xmm1
	jbe .L1dec97
	movabs r8, 4645832451539599360
	jmp .L1decc8
.L1dec97:
	vdivsd xmm1, xmm0, xmm1
	vmovsd xmm2, qword ptr [rip + long_2428a8]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0x0d,0x52,0x06,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0xf6,0x51,0x06,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xa9,0x15,0x04,0x52,0x06,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xa9,0x15,0xed,0x51,0x06,0x00
.endif
	vxorpd xmm1, xmm1, xmm1
	vcmpltsd xmm0, xmm0, xmm1
	vblendvpd xmm0, xmm2, xmm3, xmm0
	vmovq r8, xmm0
.L1decc8:
	lea rdx, [rip + data_252025]
	push 5
	pop rcx
	mov rsi, qword ptr [rbp - 80]
	mov rdi, r13
	call set_flash_property
.L1decde:
	cmp r15d, dword ptr [rip + speedometer_shown_gear]
	je .L1dee59
	lea r14, [rbp - 560]
	lea rsi, [rip + aPAlignCenterFo_0]
	mov rdi, r14
	call append_string
	mov rbx, rax
	call get_theme_settings_block
	mov esi, dword ptr [rax + 16]
	mov rdi, rbx
	call append_number
	lea rsi, [rip + aSize96ColorFff]
	mov rdi, rax
	call append_string
	mov rdi, rax
	mov esi, r15d
	call append_number
	lea rsi, [rip + aFontFontFaceFo]
	mov rdi, rax
	call append_string
	mov rbx, rax
	call get_theme_settings_block
	mov esi, dword ptr [rax + 16]
	mov rdi, rbx
	call append_number
	lea rsi, [rip + aSize36ColorBbb]
	mov rdi, rax
	call append_string
	cmp dword ptr [rbp - 160], 2
	mov rbx, rax
	lea rax, [rip + data_254b3a]
	lea rdi, [rip + data_254cd4]
	cmove rdi, rax
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	call append_string
	lea rsi, [rip + data_25e280]
	mov rdi, rax
	call append_string
	vmovsd xmm0, qword ptr [rbp - 240]
	lea rdx, [rip + data_248a8d]
	vaddsd xmm0, xmm0, qword ptr [rip + hud_long_243830]
	vmovq r8, xmm0
	push 5
	pop rbx
	mov r15, qword ptr [rbp - 56]
	mov rdi, r13
	mov ecx, ebx
	mov rsi, r15
	call set_flash_property
	vmovsd xmm0, qword ptr [rbp - 168]
	lea rdx, [rip + data_2476bd]
	mov rdi, r13
	mov rsi, r15
	mov ecx, ebx
	vaddsd xmm0, xmm0, qword ptr [rip + hud_long_243838]
	vmovq r8, xmm0
	call set_flash_property
	lea rdx, [rip + data_25497f]
	movabs r8, 4645744490609377280
	mov rdi, r13
	mov rsi, r15
	mov ecx, ebx
	call set_flash_property
	lea rdx, [rip + data_24b5b3]
	movabs r8, 4638777984935788544
	mov rdi, r13
	mov rsi, r15
	mov ecx, ebx
	call set_flash_property
	lea rdx, [rip + aHtmltext]
	push 6
	pop rcx
	mov rdi, r13
	mov rsi, r15
	mov r8, r14
	call set_flash_property
	cmp dword ptr [rip + speedometer_shown_gear], 0
	js .L1dee6b
.L1dee50:
	mov eax, dword ptr [rbp - 88]
	mov dword ptr [rip + speedometer_shown_gear], eax
.L1dee59:
	add rsp, 600
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1dee6b:
	xor r15d, r15d
	lea rbx, [rip + data_25812e]
	push 2
	pop r14
	push 1
	pop r12
.L1dee7d:
	cmp r15, 3
	je .L1dee50
	mov rsi, qword ptr [rbp + 8*r15 - 624]
	cmp dword ptr [rsi + 24], 0
	je .L1deea2
	mov rdi, r13
	mov rdx, rbx
	mov ecx, r14d
	mov r8, r12
	call set_flash_property
.L1deea2:
	inc r15
	jmp .L1dee7d
.L1deea7:
	push 11
	jmp .L1dda99
	.size draw_speedometer, . - draw_speedometer
.endif

// Says whether no game screen or state forbids drawing the HUD.
.ifndef FROM_C_is_hud_allowed_now
	.section .text.is_hud_allowed_now,"ax",@progbits
	.globl is_hud_allowed_now
	.type is_hud_allowed_now,@function
is_hud_allowed_now:
	xor eax, eax
	cmp dword ptr [rip + is_menu_open], 0
	je .L205cf5
.L205cf4:
	ret
.L205cf5:
	cmp dword ptr [rip + is_menu_hidden_by_layout], 0
	jne .L205cf4
	cmp dword ptr [rip + is_game_input_blocked], 0
	jne .L205cf4
	cmp dword ptr [rip + game_blocking_state_flags], 0
	jne .L205cf4
	xor eax, eax
	cmp dword ptr [rip + int_2f47e0], 0
	sete al
	ret
	.size is_hud_allowed_now, . - is_hud_allowed_now
.endif

// Changes a HUD item's visibility only when it differs.
.ifndef FROM_C_set_item_visible_cached
	.section .text.set_item_visible_cached,"ax",@progbits
	.globl set_item_visible_cached
	.type set_item_visible_cached,@function
set_item_visible_cached:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	lea rax, [rip + hud_picture_item_values]
	mov r15, rsi
	lea rcx, [rip + hud_picture_value_base]
	mov ebx, edx
	mov r14, rsi
	sub r15, rax
	setae al
	cmp rsi, rcx
	setb r13b
	and r13b, al
	push 48
	pop rsi
	cmp r13b, 1
	jne .L205dd4
	mov rax, r15
	cqo
	idiv rsi
	add rax, 25
	jmp .L205de6
.L205dd4:
	lea rcx, [rip + hud_text_item_values]
	mov rax, r14
	sub rax, rcx
	cqo
	idiv rsi
.L205de6:
	cdqe
	lea r12, [rip + hud_item_visibility_cache]
	shl rax, 5
	cmp dword ptr [rax + r12 + 28], ebx
	je .L205e45
	mov r8d, ebx
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov rsi, r14
	call set_flash_property
	test r13b, r13b
	je .L205e25
	mov rax, r15
	cqo
	push 48
	pop rcx
	idiv rcx
	add rax, 25
	jmp .L205e3a
.L205e25:
	lea rax, [rip + hud_text_item_values]
	sub r14, rax
	mov rax, r14
	cqo
	push 48
	pop rcx
	idiv rcx
.L205e3a:
	cdqe
	shl rax, 5
	mov dword ptr [rax + r12 + 28], ebx
.L205e45:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size set_item_visible_cached, . - set_item_visible_cached
.endif

// Draws a HUD text from a style record and returns its width.
.ifndef FROM_C_draw_hud_text_item
	.section .text.draw_hud_text_item,"ax",@progbits
	.globl draw_hud_text_item
	.type draw_hud_text_item,@function
draw_hud_text_item:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r13d, r9d
	mov r12, r8
	mov rbx, rsi
	mov r14, rdi
	vmovsd qword ptr [rbp - 48], xmm1
	vmovsd qword ptr [rbp - 64], xmm0
	push 13
	pop rsi
	mov rdi, rdx
	mov edx, ecx
	call get_data_table_record_1517d9
	movabs rcx, 13563782407139363
	mov r15, rax
	mov qword ptr [rbp - 72], rcx
	test r13d, r13d
	jne .L205ea2
	mov r13d, dword ptr [r15 + 8]
.L205ea2:
	push 6
	pop rcx
	lea rax, [rip + a0123456789abcd_1]
	mov rdx, rcx
.L205eaf:
	sub rdx, 1
	jb .L205ecd
	mov esi, r13d
	shr r13d, 4
	and esi, 15
	mov sil, byte ptr [rsi + rax]
	mov byte ptr [rbp + rcx - 72], sil
	mov rcx, rdx
	jmp .L205eaf
.L205ecd:
	movsx eax, word ptr [r15]
	vcvtsi2sd xmm0, xmm15, eax
	vaddsd xmm1, xmm0, qword ptr [rbp - 64]
	movsx eax, word ptr [r15 + 2]
	vcvtsi2sd xmm0, xmm15, eax
	movzx eax, byte ptr [r15 + 5]
	cmp eax, 1
	je .L205efc
	cmp eax, 2
	jne .L205f20
	vaddsd xmm1, xmm1, qword ptr [rip + hud_long_243fa0]
	jmp .L205f28
.L205efc:
	vaddsd xmm1, xmm1, qword ptr [rip + long_244170]
	mov cl, byte ptr [r15 + 4]
	vaddsd xmm1, xmm1, qword ptr [rip + long_242ad0]
	shr cl, 2
	movzx ecx, cl
	vcvtsi2sd xmm2, xmm15, ecx
	vaddsd xmm1, xmm1, xmm2
	jmp .L205f28
.L205f20:
	vaddsd xmm1, xmm1, qword ptr [rip + long_243380]
.L205f28:
	vmovsd xmm2, qword ptr [rbp - 48]
	test al, al
	lea rcx, [rip + data_24b75c]
	lea r8, [rip + aCenter]
	mov rdi, qword ptr [rip + menu_html_text_buffer]
	lea rdx, [rip + data_24b4a8]
	lea r9, [rbp - 72]
	vmovapd xmmword ptr [rbp - 64], xmm1
	cmove r8, rcx
	cmp al, 1
	movzx ecx, byte ptr [r15 + 6]
	cmovne rdx, r8
	movzx r8d, byte ptr [r15 + 4]
	mov qword ptr [rsp], r12
	lea rsi, [rdi + 1000]
	vaddsd xmm0, xmm2, xmm0
	vmovsd qword ptr [rbp - 48], xmm0
	call build_html_text
	push 1
	pop rdx
	mov rdi, r14
	mov rsi, rbx
	call set_item_visible_cached
	lea rax, [rip + hud_picture_item_values]
	mov r12, rbx
	lea rcx, [rip + hud_picture_value_base]
	sub r12, rax
	setae al
	cmp rbx, rcx
	setb r13b
	and r13b, al
	push 48
	pop rsi
	cmp r13b, 1
	jne .L205fc7
	mov rax, r12
	cqo
	idiv rsi
	add rax, 25
	jmp .L205fd9
.L205fc7:
	lea rcx, [rip + hud_text_item_values]
	mov rax, rbx
	sub rax, rcx
	cqo
	idiv rsi
.L205fd9:
	vcvttpd2dq xmm0, xmmword ptr [rbp - 64]
	movsxd rdx, eax
	lea rax, [rip + hud_item_visibility_cache]
	vmovsd xmm2, qword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, rbx
	shl rdx, 5
	add rdx, rax
	movzx eax, byte ptr [r15 + 4]
	vcvtdq2pd xmm0, xmm0
	vcvtsi2sd xmm1, xmm15, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xb9,0x15,0x80,0xcb,0x03,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xb9,0x15,0x69,0xcb,0x03,0x00
.endif
	vmovsd xmm1, qword ptr [rip + long_243498]
	vcvttsd2si ecx, xmm2
	sub ecx, eax
	add eax, eax
	vcvtsi2sd xmm2, xmm15, ecx
	mov rcx, qword ptr [rip + menu_html_text_buffer]
	vcvtsi2sd xmm3, xmm15, eax
	call update_cached_text_field
	test eax, eax
	je .L20608c
	lea rdx, [rip + aTextwidth]
	mov rdi, r14
	mov rsi, rbx
	call get_flash_number_member
	vcvtsd2ss xmm0, xmm0, xmm0
	test r13b, r13b
	je .L206064
	mov rax, r12
	cqo
	push 48
	pop rcx
	idiv rcx
	add rax, 25
	jmp .L206079
.L206064:
	lea rcx, [rip + hud_text_item_values]
	mov rax, rbx
	sub rax, rcx
	cqo
	push 48
	pop rcx
	idiv rcx
.L206079:
	cdqe
	lea rcx, [rip + hud_item_visibility_cache]
	shl rax, 5
	vmovss dword ptr [rax + rcx + 24], xmm0
.L20608c:
	test r13b, r13b
	push 48
	pop rcx
	je .L2060a2
	mov rax, r12
	cqo
	idiv rcx
	add rax, 25
	jmp .L2060b4
.L2060a2:
	lea rax, [rip + hud_text_item_values]
	sub rbx, rax
	mov rax, rbx
	cqo
	idiv rcx
.L2060b4:
	cdqe
	lea rcx, [rip + hud_item_visibility_cache]
	shl rax, 5
	vcvtss2sd xmm0, xmm15, dword ptr [rax + rcx + 24]
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_hud_text_item, . - draw_hud_text_item
.endif

// Loads a HUD image once, then positions and scales it.
.ifndef FROM_C_draw_hud_picture
	.section .text.draw_hud_picture,"ax",@progbits
	.globl draw_hud_picture
	.type draw_hud_picture,@function
draw_hud_picture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov eax, dword ptr [rsi + 72]
	mov rcx, rdx
	mov r15, rsi
	lea rbx, [rsi + 48]
	mov r14, rdi
	vmovsd qword ptr [rbp - 80], xmm5
	vmovsd qword ptr [rbp - 64], xmm4
	vmovsd qword ptr [rbp - 72], xmm3
	vmovsd qword ptr [rbp - 40], xmm2
	vmovsd qword ptr [rbp - 56], xmm1
	vmovsd qword ptr [rbp - 48], xmm0
	test eax, eax
	setne dl
	test rcx, rcx
	sete sil
	or sil, dl
	jne .L206187
	mov rdi, r14
	mov rsi, r15
	mov rdx, rbx
	call create_picture_loader
	test eax, eax
	je .L206183
	lea rax, [rip + data_317590]
	lea rsi, [rip + data_316e10]
	lea rdx, [rip + aAddchild]
	cmp r15, rax
	lea rax, [rip + hud_picture_value_base]
	cmove rsi, rax
	push 1
	pop r12
	mov rdi, r14
	mov rcx, rbx
	mov r8d, r12d
	call invoke_flash_method
	lea rdx, [rip + data_25a855]
	mov rdi, r14
	mov rsi, rbx
	mov rcx, r15
	mov r8d, r12d
	call invoke_flash_method
.L206183:
	mov eax, dword ptr [r15 + 72]
.L206187:
	test eax, eax
	je .L20624e
	vmovsd xmm1, qword ptr [rbp - 40]
	vxorpd xmm0, xmm0, xmm0
	xor r8d, r8d
	lea rdx, [rip + data_25812e]
	vucomisd xmm1, xmm0
	seta r8b
	push 2
	pop rcx
	mov rdi, r14
	mov rsi, rbx
	call set_flash_property
	vmovq xmm0, qword ptr [rbp - 48]
	lea rdx, [rip + data_248a8d]
	vmovq r8, xmm0
	push 5
	pop r15
	mov rdi, r14
	mov rsi, rbx
	mov ecx, r15d
	call set_flash_property
	vmovq xmm0, qword ptr [rbp - 56]
	lea rdx, [rip + data_2476bd]
	mov rdi, r14
	mov rsi, rbx
	mov ecx, r15d
	vmovq r8, xmm0
	call set_flash_property
	vmovsd xmm0, qword ptr [rbp - 40]
	lea rdx, [rip + aScalex]
	mov rdi, r14
	mov rsi, rbx
	mov ecx, r15d
	vdivsd xmm0, xmm0, qword ptr [rbp - 64]
	vmovq r8, xmm0
	call set_flash_property
	vmovsd xmm0, qword ptr [rbp - 72]
	lea rdx, [rip + aScaley]
	mov rdi, r14
	mov rsi, rbx
	mov ecx, r15d
	vdivsd xmm0, xmm0, qword ptr [rbp - 80]
	vmovq r8, xmm0
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp set_flash_property
.L20624e:
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_hud_picture, . - draw_hud_picture
.endif

// Checks the header and contents of the speedo data file.
.ifndef FROM_C_is_valid_speedo_font
	.section .text.is_valid_speedo_font,"ax",@progbits
	.globl is_valid_speedo_font
	.type is_valid_speedo_font,@function
is_valid_speedo_font:
	xor eax, eax
	cmp esi, 516
	jb .L208e6a
	cmp dword ptr [rdi], 827019347
	jne .L208e6a
	cmp dword ptr [rdi + 4], esi
	jne .L208e6a
	mov ecx, dword ptr [rdi + 8]
	cmp rcx, 256
	ja .L208e6a
	mov edx, dword ptr [rdi + 12]
	mov esi, esi
	lea r8, [rdx + rdx]
	lea r8, [r8 + 8*rcx + 516]
	cmp r8, rsi
	jne .L208e6a
	lea rsi, [rdi + 8*rcx + 516]
	xor r8d, r8d
.L208e33:
	cmp r8, rcx
	je .L208e6b
	mov r9d, dword ptr [rdi + 8*r8 + 520]
.L208e40:
	xor eax, eax
	cmp r9d, edx
	jae .L208e6a
	mov r10d, r9d
	movzx r10d, word ptr [rsi + 2*r10]
	lea r11d, [r10 - 3]
	cmp r11w, 397
	ja .L208e62
	lea r9d, [r9 + 2*r10 + 1]
	jmp .L208e40
.L208e62:
	inc r8
	test r10d, r10d
	je .L208e33
.L208e6a:
	ret
.L208e6b:
	add rdi, 43
	xor eax, eax
.L208e71:
	mov rcx, rax
	cmp rax, 9
	je .L208e87
	cmp byte ptr [rdi], 0
	lea rax, [rcx + 1]
	lea rdi, [rdi + 28]
	je .L208e71
.L208e87:
	xor eax, eax
	cmp rcx, 9
	setae al
	ret
	.size is_valid_speedo_font, . - is_valid_speedo_font
.endif

// Computes the speedometer's position from preset and offset settings.
.ifndef FROM_C_get_speedo_position
	.section .text.get_speedo_position,"ax",@progbits
	.globl get_speedo_position
	.type get_speedo_position,@function
get_speedo_position:
	cmp dword ptr [rip + speedometer_position_choice], 0
	js .L208eae
	mov eax, dword ptr [rip + speedometer_position_choice]
	cmp eax, 4
	jg .L208eae
	movsxd rax, dword ptr [rip + speedometer_position_choice]
	jmp .L208eb0
.L208eae:
	xor eax, eax
.L208eb0:
	mov ecx, dword ptr [rip + speedometer_position_nudge]
	cmp ecx, -10
	jge .L208ec5
	vmovsd xmm2, qword ptr [rip + long_242fe8]
	jmp .L208ee2
.L208ec5:
	mov ecx, dword ptr [rip + speedometer_position_nudge]
	cmp ecx, 10
	jle .L208eda
	vmovsd xmm2, qword ptr [rip + long_243560]
	jmp .L208ee2
.L208eda:
	vcvtsi2sd xmm2, xmm15, dword ptr [rip + speedometer_position_nudge]
.L208ee2:
	vmovsd xmm4, qword ptr [rip + long_2436a0]
	lea rcx, [rip + hud_data_2c5320]
	vcvtss2sd xmm3, xmm15, dword ptr [rcx + 8*rax]
	vmovsd xmm6, qword ptr [rip + long_243cf0]
	lea rdx, [rip + hud_data_2c5374]
	movsx r8d, byte ptr [rdx + 2*rax]
	vmulsd xmm0, xmm0, xmm4
	vmulsd xmm1, xmm1, xmm4
	vsubsd xmm3, xmm3, xmm0
	vcvtsi2sd xmm5, xmm15, r8d
	vaddsd xmm0, xmm0, xmm6
	vfnmadd213sd xmm0, xmm5, xmm3
	vmovsd qword ptr [rdi], xmm0
	vcvtss2sd xmm0, xmm15, dword ptr [rcx + 8*rax + 4]
	movsx eax, byte ptr [rdx + 2*rax + 1]
	vsubsd xmm0, xmm0, xmm1
	vaddsd xmm1, xmm1, xmm6
	vcvtsi2sd xmm3, xmm15, eax
	vfnmadd213sd xmm1, xmm3, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xb9,0x0d,0xdb,0x99,0x03,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xb9,0x0d,0xc4,0x99,0x03,0x00
.endif
	vmovsd qword ptr [rsi], xmm1
	ret
	.size get_speedo_position, . - get_speedo_position
.endif

// Draws a filled rectangle rotated by an angle.
.ifndef FROM_C_draw_rotated_quad
	.section .text.draw_rotated_quad,"ax",@progbits
	.globl draw_rotated_quad
	.type draw_rotated_quad,@function
draw_rotated_quad:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	lea r12, [rbp - 96]
	lea r13, [rbp - 88]
	vmovsd qword ptr [rbp - 64], xmm0
	mov r14, rsi
	mov r15, rdi
	vmovaps xmm0, xmm1
	vmovaps xmmword ptr [rbp - 80], xmm4
	vmovsd qword ptr [rbp - 56], xmm3
	vmovsd qword ptr [rbp - 48], xmm2
	mov ebx, edx
	mov rdi, r12
	mov rsi, r13
	call compute_sin_cos_degrees
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x15,0x22,0xa7,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x15,0x0b,0xa7,0x03,0x00
.endif
	vmovapd xmm7, xmmword ptr [rbp - 80]
	vmovsd xmm1, qword ptr [r12]
	vmovsd xmm6, qword ptr [rbp - 48]
	vmovsd xmm0, qword ptr [r13]
	lea rcx, [rbp - 160]
	vxorpd xmm2, xmm7, xmm2
	vmovapd xmm4, xmm6
	vmovapd xmm5, xmm6
	vmulsd xmm3, xmm1, xmm2
	vmulsd xmm2, xmm0, xmm2
	vfmadd213sd xmm4, xmm0, xmm3
	vmovsd qword ptr [rcx], xmm4
	vmulsd xmm4, xmm7, xmm0
	vmulsd xmm7, xmm7, xmm1
	vfmadd213sd xmm5, xmm1, xmm4
	vmovsd qword ptr [rcx + 8], xmm5
	vmovsd xmm5, qword ptr [rbp - 56]
	vfmadd231sd xmm3, xmm0, xmm5
	vfmadd231sd xmm4, xmm1, xmm5
	vmovsd qword ptr [rcx + 16], xmm3
	vmovsd qword ptr [rcx + 24], xmm4
	vmovapd xmm4, xmm5
	vfmadd213sd xmm5, xmm1, xmm2
	vfmadd213sd xmm4, xmm0, xmm7
	vfmadd213sd xmm0, xmm6, xmm7
	vmovsd qword ptr [rcx + 32], xmm4
	vmovapd xmm4, xmm6
	vmovsd qword ptr [rcx + 40], xmm5
	vmovsd qword ptr [rcx + 48], xmm0
	vfmadd213sd xmm4, xmm1, xmm2
	vmovsd qword ptr [rcx + 56], xmm4
	push 4
	pop r8
	vmovsd xmm0, qword ptr [rbp - 64]
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	call fill_polygon
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_rotated_quad, . - draw_rotated_quad
.endif

// Draws a centred string with the speedometer's vector font.
.ifndef FROM_C_draw_centered_vector_text
	.section .text.draw_centered_vector_text,"ax",@progbits
	.globl draw_centered_vector_text
	.type draw_centered_vector_text,@function
draw_centered_vector_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	vmovss xmm0, dword ptr [rcx + 8]
	lea r13, [rcx + 20]
	test r8, r8
	mov r15, rcx
	mov r12, rdx
	mov rbx, rsi
	mov r14, rdi
	vdivss xmm0, xmm0, dword ptr [rip + int_23fc90]
	cmovne r13, r8
	mov rax, r13
	vcvtss2sd xmm0, xmm0, xmm0
	vmovsd qword ptr [rbp - 56], xmm0
	vxorps xmm0, xmm0, xmm0
.L20909d:
	movzx ecx, byte ptr [rax]
	test ecx, ecx
	je .L2090e7
	mov edx, dword ptr [r12 + 8]
	xor esi, esi
.L2090ab:
	cmp rdx, rsi
	je .L2090e2
	movsx r8d, word ptr [r15 + 14]
	movzx edi, word ptr [r12 + 8*rsi + 516]
	shl r8d, 8
	or r8d, ecx
	cmp r8d, edi
	jne .L2090dd
	movsx edi, word ptr [r12 + 8*rsi + 518]
	vcvtsi2sd xmm1, xmm15, edi
	vfmadd231sd xmm0, xmm1, qword ptr [rbp - 56]
.L2090dd:
	inc rsi
	jmp .L2090ab
.L2090e2:
	inc rax
	jmp .L20909d
.L2090e7:
	movsx eax, word ptr [r15 + 12]
	vcvtss2sd xmm1, xmm15, dword ptr [r15]
	lea rdx, [rip + aBeginfill]
	vcvtsi2sd xmm2, xmm15, eax
	mov eax, dword ptr [r15 + 16]
	vmulsd xmm0, xmm0, xmm2
	vmulsd xmm0, xmm0, qword ptr [rip + long_2435c8]
	vaddsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 48], xmm0
	vcvtsi2sd xmm0, xmm15, rax
	push 2
	pop rcx
	vmovsd xmm1, qword ptr [rip + long_243370]
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r14
	mov rsi, rbx
	call call_shape_method
.L209134:
	movzx eax, byte ptr [r13]
	test eax, eax
	je .L2091b4
	vcvtss2sd xmm1, xmm15, dword ptr [r15 + 4]
	vmovsd xmm0, qword ptr [rbp - 48]
	vmovsd xmm2, qword ptr [rbp - 56]
	movsx ecx, word ptr [r15 + 14]
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r12
	shl ecx, 8
	or ecx, eax
	call draw_vector_glyph
	mov eax, dword ptr [r12 + 8]
	xor ecx, ecx
.L20916c:
	cmp rax, rcx
	je .L2091af
	movsx esi, word ptr [r15 + 14]
	movzx edi, byte ptr [r13]
	movzx edx, word ptr [r12 + 8*rcx + 516]
	shl esi, 8
	or edi, esi
	cmp edi, edx
	jne .L2091aa
	movsx edx, word ptr [r12 + 8*rcx + 518]
	vmovsd xmm1, qword ptr [rbp - 48]
	vcvtsi2sd xmm0, xmm15, edx
	vfmadd231sd xmm1, xmm0, qword ptr [rbp - 56]
	vmovsd qword ptr [rbp - 48], xmm1
.L2091aa:
	inc rcx
	jmp .L20916c
.L2091af:
	inc r13
	jmp .L209134
.L2091b4:
	lea rdx, [rip + aEndfill]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r14
	mov rsi, rbx
	xor ecx, ecx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp call_shape_method
	.size draw_centered_vector_text, . - draw_centered_vector_text
.endif

// Draws one glyph of the vector font as polygons.
.ifndef FROM_C_draw_vector_glyph
	.section .text.draw_vector_glyph,"ax",@progbits
	.globl draw_vector_glyph
	.type draw_vector_glyph,@function
draw_vector_glyph:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov eax, dword ptr [rdx + 8]
	mov rbx, rsi
	mov r14, rdi
	xor r12d, r12d
	xor edi, edi
	vmovsd qword ptr [rbp - 56], xmm2
	vmovsd qword ptr [rbp - 48], xmm1
	vmovsd qword ptr [rbp - 40], xmm0
	lea rsi, [rdx + 8*rax + 516]
.L209216:
	cmp rdi, rax
	jae .L2092cc
	test r12, r12
	jne .L2092cc
	movzx r8d, word ptr [rdx + 8*rdi + 516]
	cmp ecx, r8d
	jne .L209244
	mov r8d, dword ptr [rdx + 8*rdi + 520]
	lea r12, [rsi + 2*r8]
	jmp .L209247
.L209244:
	xor r12d, r12d
.L209247:
	inc rdi
	jmp .L209216
.L20924c:
	movzx eax, word ptr [r12]
	test ax, ax
	je .L2092d5
	xor r15d, r15d
.L209259:
	movsx ecx, ax
	cmp r15d, ecx
	jg .L2092c2
	mov eax, r15d
	cdq
	idiv ecx
	add edx, edx
	test r15d, r15d
	lea rcx, [rip + aMoveto]
	lea rax, [rip + aLineto]
	vmovsd xmm2, qword ptr [rbp - 56]
	cmove rax, rcx
	movsx ecx, word ptr [r12 + 2*rdx + 2]
	vcvtsi2sd xmm0, xmm15, ecx
	vfmadd213sd xmm0, xmm2, qword ptr [rbp - 40]
	movsx ecx, word ptr [r12 + 2*rdx + 4]
	vcvtsi2sd xmm1, xmm15, ecx
	vfmadd213sd xmm1, xmm2, qword ptr [rbp - 48]
	push 2
	pop rcx
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r14
	mov rsi, rbx
	mov rdx, rax
	call call_shape_method
	movzx eax, word ptr [r12]
	inc r15d
	jmp .L209259
.L2092c2:
	add ecx, ecx
	movsxd rax, ecx
	lea r12, [r12 + 2*rax + 2]
.L2092cc:
	test r12, r12
	jne .L20924c
.L2092d5:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_vector_glyph, . - draw_vector_glyph
.endif

// Picks the step and maximum of the dial scale.
.ifndef FROM_C_get_gauge_scale_steps
	.section .text.get_gauge_scale_steps,"ax",@progbits
	.globl get_gauge_scale_steps
	.type get_gauge_scale_steps,@function
get_gauge_scale_steps:
	lea eax, [rdi + 999]
	mov ecx, 1000
	xor edx, edx
	div ecx
	mov ecx, eax
	cmp edi, 15001
	jb .L209309
	lea eax, [rcx + 14]
	push 15
	pop rdi
	xor edx, edx
	div edi
	mov edi, eax
	jmp .L20930c
.L209309:
	push 1
	pop rdi
.L20930c:
	lea ecx, [rdi + rcx - 1]
	xor edx, edx
	mov dword ptr [rsi], edi
	mov eax, ecx
	div edi
	sub ecx, edx
	mov eax, ecx
	ret
	.size get_gauge_scale_steps, . - get_gauge_scale_steps
.endif

// Draws the speedometer dial with arcs, tick marks and labels.
.ifndef FROM_C_draw_dial_face
	.section .text.draw_dial_face,"ax",@progbits
	.globl draw_dial_face
	.type draw_dial_face,@function
draw_dial_face:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	vmovsd xmm1, qword ptr [rip + long_242f08]
	cmp dword ptr [rbp + 16], 0
	vcvtsi2sd xmm0, xmm15, ecx
	mov r12, rdx
	mov r13, rsi
	mov r14, rdi
	mov qword ptr [rbp - 88], r8
	mov dword ptr [rbp - 64], ecx
	je .L209445
	mov eax, dword ptr [r12 + 496]
	vcvtsi2sd xmm2, xmm15, rax
	jmp .L20944d
.L209445:
	vmovsd xmm2, qword ptr [rip + hud_long_2444b8]
.L20944d:
	vdivsd xmm0, xmm1, xmm0
	cmp dword ptr [rbp + 16], 0
	vmovsd qword ptr [rbp - 56], xmm2
	mov dword ptr [rbp - 60], r9d
	sete byte ptr [rbp - 41]
	vmovsd qword ptr [rbp - 104], xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	je .L209475
	vxorpd xmm0, xmm0, xmm0
.L209475:
	vmovsd xmm1, qword ptr [rip + long_2435b0]
	lea r15, [rbp - 144]
	lea rbx, [rbp - 136]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0x74,0x9a,0x03,0x00
.else
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0x5d,0x9a,0x03,0x00
.endif
	mov rdi, r15
	mov rsi, rbx
	call compute_sin_cos_degrees
	lea rdx, [rip + aBeginfill]
	push 2
	pop rcx
	vmovsd xmm0, qword ptr [rbp - 56]
	vmovsd xmm1, qword ptr [rip + long_243370]
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r14
	mov rsi, r13
	call call_shape_method
	vmovsd xmm1, qword ptr [rip + hud_long_2431c8]
	lea rdx, [rip + aDrawcircle]
	vmulsd xmm0, xmm1, qword ptr [rbx]
	vmulsd xmm1, xmm1, qword ptr [r15]
	push 3
	pop rcx
	vmovsd xmm2, qword ptr [rip + long_243b60]
	mov rdi, r14
	mov rsi, r13
	call call_shape_method
	lea rdx, [rip + aEndfill]
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	vxorpd xmm2, xmm2, xmm2
	mov rdi, r14
	mov rsi, r13
	xor ecx, ecx
	xor r15d, r15d
	call call_shape_method
	vcvtsi2sd xmm0, xmm15, dword ptr [rbp - 60]
	imul eax, dword ptr [rbp - 88], 6
	add r12, 492
	mov dword ptr [rbp - 76], eax
	vmovsd qword ptr [rbp - 112], xmm0
	vmulsd xmm0, xmm0, qword ptr [rbp - 104]
	vdivsd xmm0, xmm0, qword ptr [rip + long_2443d0]
	vaddsd xmm5, xmm0, qword ptr [rip + long_2435b0]
	vaddsd xmm0, xmm5, qword ptr [rip + hud_long_2444c0]
	vmovsd qword ptr [rbp - 120], xmm0
	push 1
	pop rbx
	vmovsd qword ptr [rbp - 72], xmm5
.L209558:
	cmp r15d, dword ptr [rbp - 64]
	jge .L209718
	vxorpd xmm0, xmm0, xmm0
	test r15d, r15d
	je .L209573
	vmovsd xmm0, qword ptr [rip + long_2427d0]
.L209573:
	vmovsd xmm1, qword ptr [rip + long_2427d0]
	mov rax, qword ptr [rbp - 88]
	lea ecx, [r15 + rax]
	mov eax, ecx
	cmp ecx, dword ptr [rbp - 64]
	jl .L20958e
	vxorpd xmm1, xmm1, xmm1
.L20958e:
	vmovsd xmm6, qword ptr [rbp - 104]
	vmovsd xmm4, qword ptr [rip + long_2435b0]
	vcvtsi2sd xmm2, xmm15, r15d
	cmp dword ptr [rbp + 16], 0
	mov r15d, eax
	vfmadd213sd xmm2, xmm6, xmm4
	vaddsd xmm3, xmm2, xmm0
	vcvtsi2sd xmm0, xmm15, eax
	vfmadd213sd xmm0, xmm6, xmm4
	vsubsd xmm4, xmm0, xmm1
	je .L209672
	vmovsd qword ptr [rbp - 96], xmm4
.L2095c8:
	vucomisd xmm4, xmm3
	jbe .L20966d
	vucomisd xmm5, xmm3
	jbe .L20966d
	vaddsd xmm0, xmm3, qword ptr [rip + hud_long_242c40]
	mov rdi, r12
	vmovsd qword ptr [rbp - 56], xmm3
	vminsd xmm0, xmm0, xmm4
	vmovsd qword ptr [rbp - 128], xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	vaddsd xmm0, xmm3, xmm0
	vaddsd xmm0, xmm0, qword ptr [rip + hud_long_2444c0]
	vdivsd xmm0, xmm0, qword ptr [rbp - 120]
	call blend_gauge_color
	vmovsd xmm0, qword ptr [rbp - 128]
	vmovsd xmm2, qword ptr [rip + long_243370]
	vmovsd xmm3, qword ptr [rbp - 56]
	vmovsd xmm5, qword ptr [rip + hud_long_243088]
	vmovsd xmm6, qword ptr [rip + hud_long_243af0]
	vxorpd xmm1, xmm1, xmm1
	mov rdi, r14
	mov rsi, r13
	mov edx, eax
	mov ecx, ebx
	vminsd xmm4, xmm0, qword ptr [rbp - 72]
	vxorpd xmm0, xmm0, xmm0
	call draw_arc_segment
	vmovsd xmm3, qword ptr [rbp - 56]
	vmovsd xmm4, qword ptr [rbp - 96]
	vmovsd xmm5, qword ptr [rbp - 72]
	vaddsd xmm3, xmm3, qword ptr [rip + long_242ad0]
	jmp .L2095c8
.L20966d:
	jmp .L209558
.L209672:
	vucomisd xmm5, xmm3
	jbe .L2096cd
	vmovsd qword ptr [rbp - 96], xmm4
	vmovsd xmm2, qword ptr [rip + long_2443e8]
	vmovsd xmm6, qword ptr [rip + hud_long_243af0]
	mov ecx, dword ptr [rbp - 76]
	vxorpd xmm1, xmm1, xmm1
	mov rdi, r14
	mov rsi, r13
	mov edx, 16777215
	vmovsd qword ptr [rbp - 56], xmm3
	vmovsd xmm0, qword ptr [rbp - 96]
	vminsd xmm4, xmm0, xmm5
	vmovsd xmm5, qword ptr [rip + hud_long_243088]
	vxorpd xmm0, xmm0, xmm0
	call draw_arc_segment
	vmovsd xmm3, qword ptr [rbp - 56]
	vmovsd xmm4, qword ptr [rbp - 96]
	vmovsd xmm5, qword ptr [rbp - 72]
.L2096cd:
	vucomisd xmm4, xmm5
	jbe .L209558
	vmaxsd xmm3, xmm3, xmm5
	vmovsd xmm2, qword ptr [rip + long_243370]
	vmovsd xmm5, qword ptr [rip + hud_long_243088]
	vmovsd xmm6, qword ptr [rip + hud_long_243af0]
	mov ecx, dword ptr [rbp - 76]
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	mov rdi, r14
	mov rsi, r13
	mov edx, 16731469
	call draw_arc_segment
	vmovsd xmm5, qword ptr [rbp - 72]
	jmp .L209558
.L209718:
	imul edx, dword ptr [rbp - 88], 1000
	xor byte ptr [rbp - 41], 1
	xor r15d, r15d
	xor ebx, ebx
	mov dword ptr [rbp - 56], edx
.L20972b:
	cmp ebx, dword ptr [rbp - 64]
	jg .L2097fd
	cmp dword ptr [rbp + 16], 0
	setne al
	cmp r15d, dword ptr [rbp - 60]
	setge cl
	test al, cl
	jne .L2097f2
	mov ecx, dword ptr [rbp - 60]
	cmp r15d, ecx
	setl al
	test byte ptr [rbp - 41], al
	jne .L20976e
	cmp r15d, ecx
	mov edx, 16777215
	mov eax, 16731469
	vcvtsi2sd xmm2, xmm15, ebx
	cmovge edx, eax
	jmp .L209796
.L20976e:
	vcvtsi2sd xmm0, xmm15, ebx
	mov rdi, r12
	vmovsd qword ptr [rbp - 72], xmm0
	vmulsd xmm0, xmm0, qword ptr [rip + long_2443d0]
	vdivsd xmm0, xmm0, qword ptr [rbp - 112]
	call blend_gauge_color
	vmovsd xmm2, qword ptr [rbp - 72]
	mov ecx, dword ptr [rbp - 60]
	mov edx, eax
.L209796:
	vmovsd xmm0, qword ptr [rip + long_243370]
	xor eax, eax
	cmp r15d, ecx
	setge cl
	cmp dword ptr [rbp + 16], 0
	jne .L2097ba
	mov al, cl
	lea rsi, [rip + hud_data_241940]
	vmovsd xmm0, qword ptr [rsi + 8*rax]
.L2097ba:
	vmovsd xmm1, qword ptr [rip + long_2435b0]
	vmovsd xmm3, qword ptr [rip + hud_long_242d58]
	vmovsd xmm4, qword ptr [rip + hud_long_2444c8]
	mov rdi, r14
	mov rsi, r13
	vfmadd132sd xmm2, xmm1, qword ptr [rbp - 104]
	vmovapd xmm1, xmm2
	vmovsd xmm2, qword ptr [rip + hud_long_2441c0]
	call draw_rotated_quad
	mov edx, dword ptr [rbp - 56]
.L2097f2:
	add ebx, dword ptr [rbp - 88]
	add r15d, edx
	jmp .L20972b
.L2097fd:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_dial_face, . - draw_dial_face
.endif

// Draws a rounded bar filled to a fraction.
.ifndef FROM_C_draw_gauge_bar
	.section .text.draw_gauge_bar,"ax",@progbits
	.globl draw_gauge_bar
	.type draw_gauge_bar,@function
draw_gauge_bar:
	vcvtss2sd xmm1, xmm15, dword ptr [rdx + 8]
	vmulsd xmm3, xmm0, xmm1
	vucomisd xmm3, qword ptr [rip + long_243370]
	jae .L209820
	ret
.L209820:
	vcvtss2sd xmm0, xmm15, dword ptr [rdx + 16]
	vmulsd xmm1, xmm3, qword ptr [rip + long_2436a0]
	mov eax, dword ptr [rdx + 24]
	vminsd xmm5, xmm1, xmm0
	vcvtss2sd xmm0, xmm15, dword ptr [rdx + 20]
	vcvtss2sd xmm1, xmm15, dword ptr [rdx]
	vcvtss2sd xmm2, xmm15, dword ptr [rdx + 4]
	vcvtss2sd xmm4, xmm15, dword ptr [rdx + 12]
	mov edx, eax
	jmp draw_filled_round_rect
	.size draw_gauge_bar, . - draw_gauge_bar
.endif

// Draws a filled ring segment as a polygon.
.ifndef FROM_C_draw_arc_segment
	.section .text.draw_arc_segment,"ax",@progbits
	.globl draw_arc_segment
	.type draw_arc_segment,@function
draw_arc_segment:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1288
	vmovsd qword ptr [rbp - 128], xmm6
	vmovsd qword ptr [rbp - 120], xmm5
	vmovsd qword ptr [rbp - 72], xmm2
	mov dword ptr [rbp - 48], edx
	vmovsd qword ptr [rbp - 104], xmm1
	vmovsd qword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 64], rsi
	mov qword ptr [rbp - 56], rdi
	cmp ecx, 2
	push 1
	pop rax
	cmovge eax, ecx
	cmp eax, 36
	push 36
	pop r14
	vsubsd xmm0, xmm4, xmm3
	cmovl r14d, eax
	lea r15, [rbp - 1320]
	vmovsd qword ptr [rbp - 112], xmm3
	lea ecx, [r14 + r14]
	mov dword ptr [rbp - 44], ecx
	vmovsd qword ptr [rbp - 88], xmm0
	vcvtsi2sd xmm0, xmm15, r14d
	inc r14d
	cmp rax, 36
	vmovsd qword ptr [rbp - 80], xmm0
	push 36
	pop rcx
	cmovb rcx, rax
	lea rax, [rbp - 1328]
	xor r13d, r13d
	lea rbx, [rbp - 136]
	shl ecx, 5
	lea r12, [rcx + rax + 24]
.L2098e7:
	cmp r14, r13
	je .L209977
	vcvtsi2sd xmm0, xmm15, r13d
	vmulsd xmm0, xmm0, qword ptr [rbp - 88]
	lea rdi, [rbp - 144]
	mov rsi, rbx
	vdivsd xmm0, xmm0, qword ptr [rbp - 80]
	vaddsd xmm0, xmm0, qword ptr [rbp - 112]
	call compute_sin_cos_degrees
	vmovsd xmm2, qword ptr [rbp - 128]
	vmovsd xmm0, qword ptr [rbp - 136]
	vmovsd xmm4, qword ptr [rbp - 96]
	vmovsd xmm6, qword ptr [rbp - 144]
	vmovsd xmm3, qword ptr [rbp - 104]
	vmovsd xmm5, qword ptr [rbp - 120]
	inc r13
	vmovapd xmm1, xmm2
	vfmadd213sd xmm2, xmm6, xmm3
	vfmadd213sd xmm6, xmm5, xmm3
	vfmadd213sd xmm1, xmm0, xmm4
	vfmadd213sd xmm0, xmm5, xmm4
	vmovsd qword ptr [r15 - 8], xmm1
	vmovsd qword ptr [r15], xmm2
	vmovsd qword ptr [r12 - 8], xmm0
	vmovsd qword ptr [r12], xmm6
	add r15, 16
	add r12, -16
	jmp .L2098e7
.L209977:
	vmovsd xmm0, qword ptr [rbp - 72]
	mov r8d, dword ptr [rbp - 44]
	mov rdi, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 64]
	mov edx, dword ptr [rbp - 48]
	lea rcx, [rbp - 1328]
	add r8d, 2
	call fill_polygon
	add rsp, 1288
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_arc_segment, . - draw_arc_segment
.endif

// Picks a colour between gradient stops for a value.
.ifndef FROM_C_blend_gauge_color
	.section .text.blend_gauge_color,"ax",@progbits
	.globl blend_gauge_color
	.type blend_gauge_color,@function
blend_gauge_color:
	vcvtss2sd xmm1, xmm15, dword ptr [rdi + 8]
	xor ecx, ecx
	vucomisd xmm0, xmm1
	seta cl
	shl ecx, 3
	vmovss xmm1, dword ptr [rdi + rcx]
	mov eax, dword ptr [rdi + rcx + 4]
	mov esi, dword ptr [rdi + rcx + 12]
	vcvtss2sd xmm2, xmm1, xmm1
	vsubsd xmm0, xmm0, xmm2
	vmovss xmm2, dword ptr [rdi + rcx + 8]
	mov edi, eax
	vsubss xmm1, xmm2, xmm1
	vxorps xmm2, xmm2, xmm2
	vcvtss2sd xmm1, xmm1, xmm1
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + long_243370]
	vminsd xmm1, xmm1, xmm0
	vcmpltsd xmm0, xmm0, xmm2
	vandnpd xmm0, xmm0, xmm1
	jmp blend_colors
	.size blend_gauge_color, . - blend_gauge_color
.endif

// Creates and places one scaled picture of the gauge.
.ifndef FROM_C_load_gauge_picture
	.section .text.load_gauge_picture,"ax",@progbits
	.globl load_gauge_picture
	.type load_gauge_picture,@function
load_gauge_picture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	movsxd rax, edx
	lea r14, [rip + speedometer_shapes]
	mov rbx, rdi
	vmovsd qword ptr [rbp - 72], xmm1
	vmovsd qword ptr [rbp - 64], xmm0
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbp - 56], rsi
	imul r12, rax, 48
	cmp eax, 5
	lea r15, [r12 + r14 + 2640]
	push 4
	pop r13
	lea rdx, [rip + aFlashDisplayLo]
	mov rsi, r15
	cmovge r13d, eax
	call create_flash_object
	test eax, eax
	je .L209b57
	imul rax, r13, 48
	lea rcx, [r14 + rax]
	lea r13, [rax + r14 + 3120]
	cmp dword ptr [rcx + 3144], 0
	jne .L209a93
	mov rdx, qword ptr [rbp - 48]
	mov rdi, rbx
	mov rsi, r13
	call create_url_request
	test eax, eax
	je .L209b57
.L209a93:
	add r14, r12
	lea rdx, [rip + aAddchild]
	push 1
	pop r12
	mov rsi, qword ptr [rbp - 56]
	mov rdi, rbx
	mov rcx, r15
	mov r8d, r12d
	call invoke_flash_method
	lea rdx, [rip + data_25a855]
	mov rdi, rbx
	mov rsi, r15
	mov rcx, r13
	mov r8d, r12d
	call invoke_flash_method
	vmovsd xmm0, qword ptr [rbp - 64]
	lea rdx, [rip + data_248a8d]
	mov rdi, rbx
	mov rsi, r15
	call set_flash_number_property
	vmovsd xmm0, qword ptr [rbp - 72]
	lea rdx, [rip + data_2476bd]
	mov rdi, rbx
	mov rsi, r15
	call set_flash_number_property
	vmovsd xmm0, qword ptr [rip + long_2439f0]
	lea rdx, [rip + aScalex]
	mov rdi, rbx
	mov rsi, r15
	call set_flash_number_property
	vmovsd xmm0, qword ptr [rip + long_2439f0]
	lea rdx, [rip + aScaley]
	mov rdi, rbx
	mov rsi, r15
	call set_flash_number_property
	add r14, 2976
	lea rdx, [rip + aTransform]
	mov rdi, rbx
	mov rsi, r15
	mov rcx, r14
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp get_flash_member
.L209b57:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size load_gauge_picture, . - load_gauge_picture
.endif

// Creates a shape layer for the gauge.
.ifndef FROM_C_create_gauge_shape
	.section .text.create_gauge_shape,"ax",@progbits
	.globl create_gauge_shape
	.type create_gauge_shape,@function
create_gauge_shape:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdx
	mov r15, rsi
	lea rdx, [rip + aFlashDisplaySh]
	mov r14, rdi
	mov rsi, rbx
	call create_flash_object
	test eax, eax
	je .L209bc5
	lea rdx, [rip + aAddchild]
	push 1
	pop r8
	mov rdi, r14
	mov rsi, r15
	mov rcx, rbx
	call invoke_flash_method
	lea rcx, [rbx + 48]
	lea rdx, [rip + data_24ec6d]
	mov rdi, r14
	mov rsi, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp get_flash_member
.L209bc5:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size create_gauge_shape, . - create_gauge_shape
.endif

// Returns the maximum and label step for an RPM style scale.
.ifndef FROM_C_get_tachometer_scale
	.section .text.get_tachometer_scale,"ax",@progbits
	.globl get_tachometer_scale
	.type get_tachometer_scale,@function
get_tachometer_scale:
	lea eax, [rdi - 1]
	cmp eax, 999
	push 100
	pop rdx
	mov ecx, 1000
	cmovb ecx, edx
	test edi, edi
	jle .L209bf1
	add eax, ecx
	xor edx, edx
	div ecx
	mov esi, eax
	jmp .L209bf4
.L209bf1:
	push 6
	pop rsi
.L209bf4:
	lea eax, [rsi + 9]
	push 10
	pop rdi
	xor edx, edx
	div edi
	mov edi, eax
	lea esi, [rdi + rsi - 1]
	mov eax, esi
	cdq
	idiv edi
	sub esi, edx
	push 2
	pop r8
	mov eax, esi
	shl rdi, 32
	shl rcx, 32
	cdq
	idiv r8d
	add eax, 36
	cdq
	idiv esi
	or rcx, rax
	or rsi, rdi
	mov rax, rsi
	mov rdx, rcx
	ret
	.size get_tachometer_scale, . - get_tachometer_scale
.endif

// Moves a rolling digit column smoothly to its new value.
.ifndef FROM_C_animate_digit_drum
	.section .text.animate_digit_drum,"ax",@progbits
	.globl animate_digit_drum
	.type animate_digit_drum,@function
animate_digit_drum:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	movsxd r13, ecx
	lea rbx, [rip + speedometer_digit_drum_state]
	mov rax, rsi
	lea esi, [rcx + 4*rcx]
	vxorpd xmm3, xmm3, xmm3
	mov r14d, r8d
	lea r9, [rip + speedometer_shapes]
	vmovapd xmm5, xmm0
	mov ecx, dword ptr [rbx + 4*r13 + 256]
	movsxd rsi, esi
	imul r12, rsi, 48
	test ecx, ecx
	sets sil
	vucomisd xmm3, xmm2
	setae r8b
	or r8b, sil
	jne .L209ca4
	vaddsd xmm5, xmm2, qword ptr [rip + long_242f20]
	vmovsd xmm3, qword ptr [rbx + 8*r13 + 144]
	vsubsd xmm4, xmm0, xmm3
	vdivsd xmm5, xmm2, xmm5
	vfmadd213sd xmm5, xmm4, xmm3
.L209ca4:
	vmovsd xmm4, qword ptr [rip + long_243568]
	vsubsd xmm3, xmm0, xmm5
	vsubsd xmm2, xmm5, xmm0
	lea r15, [r9 + r12]
	vmovsd qword ptr [rbp - 48], xmm1
	vcmpltsd xmm3, xmm3, xmm4
	vcmpltsd xmm2, xmm2, xmm4
	vblendvpd xmm0, xmm5, xmm0, xmm3
	vblendvpd xmm2, xmm5, xmm0, xmm2
	vmovapd xmmword ptr [rbp - 64], xmm2
	test r14d, r14d
	js .L209d9d
	mov esi, dword ptr [rbx + 4*r13 + 276]
	bt esi, r14d
	jb .L209d9d
	push 1
	pop rcx
	vcvtsi2sd xmm0, xmm15, r14d
	vaddsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	xor r8d, r8d
	cmp r14d, 14
	lea r10, [rip + hud_data_243af8]
	shlx r11d, ecx, r14d
	lea rcx, [rbp - 100]
	mov r9d, r14d
	sete r8b
	or esi, r11d
	lea r9, [r9 + 2*r9]
	vmovss xmm1, dword ptr [r10 + 4*r8]
	lea r8, [rip + hud_data_2c53e0]
	mov dword ptr [rbx + 4*r13 + 276], esi
	lea rsi, [r15 + 1536]
	mov rbx, rdi
	vmulsd xmm0, xmm0, qword ptr [rip + long_2426c8]
	add r8, r9
	vcvtsd2ss xmm0, xmm0, xmm0
	vmovss dword ptr [rcx], xmm0
	and dword ptr [rcx + 4], 0
	vmovss dword ptr [rcx + 8], xmm1
	mov dword ptr [rcx + 12], 1
	mov dword ptr [rcx + 16], edx
	and qword ptr [rcx + 20], 0
	mov rdx, rax
	call draw_centered_vector_text
	vmovapd xmm2, xmmword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rbp - 48]
	mov rdi, rbx
	lea rbx, [rip + speedometer_digit_drum_state]
	lea r9, [rip + speedometer_shapes]
	mov ecx, dword ptr [rbx + 4*r13 + 256]
.L209d9d:
	lea r12, [r12 + r9 + 1440]
	cmp r14d, ecx
	jne .L209dc6
	test r14d, r14d
	js .L209e89
	vucomisd xmm2, qword ptr [rbx + 8*r13 + 144]
	jne .L209dcb
	jp .L209dcb
	jmp .L209e89
.L209dc6:
	or ecx, r14d
	js .L209ddf
.L209dcb:
	mov dword ptr [rbx + 4*r13 + 256], r14d
	vmovsd qword ptr [rbx + 8*r13 + 144], xmm2
	jmp .L209e24
.L209ddf:
	xor r8d, r8d
	test r14d, r14d
	lea rdx, [rip + data_25812e]
	setns r8b
	push 2
	pop rcx
	mov rsi, r12
	mov qword ptr [rbp - 72], rdi
	call set_flash_property
	vmovapd xmm2, xmmword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 72]
	mov dword ptr [rbx + 4*r13 + 256], r14d
	vmovsd qword ptr [rbx + 8*r13 + 144], xmm2
	test r14d, r14d
	js .L209e89
.L209e24:
	vmovsd xmm0, qword ptr [rip + long_2426e8]
	add r15, 1584
	lea r13, [rip + data_248a8d]
	mov rbx, rdi
	mov rsi, r15
	mov rdx, r13
	vfmadd213sd xmm0, xmm1, xmm2
	call set_flash_number_property
	vcvtsi2sd xmm0, xmm15, r14d
	vaddsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	vmovapd xmm1, xmmword ptr [rbp - 64]
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r13
	vmulsd xmm0, xmm0, qword ptr [rip + hud_long_2445c0]
	vfmadd132sd xmm0, xmm1, qword ptr [rbp - 48]
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_flash_number_property
.L209e89:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size animate_digit_drum, . - animate_digit_drum
.endif

// Draws an eight point beveled shape.
.ifndef FROM_C_draw_beveled_plate
	.section .text.draw_beveled_plate,"ax",@progbits
	.globl draw_beveled_plate
	.type draw_beveled_plate,@function
draw_beveled_plate:
	push rbp
	mov rbp, rsp
	sub rsp, 128
	vaddsd xmm4, xmm1, qword ptr [rip + long_2447a0]
	lea rcx, [rbp - 128]
	vaddsd xmm3, xmm1, qword ptr [rip + long_242890]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x7d,0x1a,0x35,0xc0,0x7d,0x03,0x00
.else
	.byte 0xc4,0xe2,0x7d,0x1a,0x35,0xa9,0x7d,0x03,0x00
.endif
	movabs rax, 4643742499837522739
	vmovsd qword ptr [rcx], xmm4
	vaddsd xmm4, xmm1, xmm2
	vaddsd xmm2, xmm3, xmm2
	vaddsd xmm1, xmm1, qword ptr [rip + hud_long_2439c0]
	vbroadcastsd ymm4, xmm4
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x5d,0x0d,0x2d,0x73,0xad,0x03,0x00,0x07
.else
	.byte 0xc4,0xe3,0x5d,0x0d,0x2d,0x5c,0xad,0x03,0x00,0x07
.endif
	vbroadcastsd ymm2, xmm2
	vunpcklpd xmm4, xmm6, xmm4
	vblendpd ymm4, ymm6, ymm4, 3
	vaddpd ymm4, ymm5, ymm4
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x7d,0x1a,0x2d,0x57,0x87,0x03,0x00
.else
	.byte 0xc4,0xe2,0x7d,0x1a,0x2d,0x40,0x87,0x03,0x00
.endif
	vmovupd ymmword ptr [rcx + 8], ymm4
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x6d,0x0d,0x25,0x68,0xb2,0x03,0x00,0x07
.else
	.byte 0xc4,0xe3,0x6d,0x0d,0x25,0x51,0xb2,0x03,0x00,0x07
.endif
	vunpcklpd xmm2, xmm5, xmm2
	vblendpd ymm2, ymm5, ymm2, 3
	vaddpd ymm2, ymm4, ymm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x7d,0x1a,0x25,0x51,0x80,0x03,0x00
.else
	.byte 0xc4,0xe2,0x7d,0x1a,0x25,0x3a,0x80,0x03,0x00
.endif
	vmovupd ymmword ptr [rcx + 40], ymm2
	vbroadcastsd ymm2, xmm3
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x6d,0x0d,0x1d,0xfd,0xad,0x03,0x00,0x07
.else
	.byte 0xc4,0xe3,0x6d,0x0d,0x1d,0xe6,0xad,0x03,0x00,0x07
.endif
	vunpcklpd xmm2, xmm4, xmm2
	vblendpd ymm2, ymm4, ymm2, 3
	vaddpd ymm2, ymm3, ymm2
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0x4f,0xa0,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0x38,0xa0,0x03,0x00
.endif
	vmovupd ymmword ptr [rcx + 72], ymm2
	vunpcklpd xmm1, xmm3, xmm1
	vmovupd xmmword ptr [rcx + 104], xmm1
	mov qword ptr [rcx + 120], rax
	push 8
	pop r8
	vzeroupper
	call fill_polygon
	add rsp, 128
	pop rbp
	ret
	.size draw_beveled_plate, . - draw_beveled_plate
.endif

// Converts a percentage into 0 to 20 segments.
.ifndef FROM_C_get_lit_segment_count
	.section .text.get_lit_segment_count,"ax",@progbits
	.globl get_lit_segment_count
	.type get_lit_segment_count,@function
get_lit_segment_count:
	test edi, edi
	jle .L209f8d
	cmp edi, 95
	jbe .L209f90
	push 20
	pop rax
	ret
.L209f8d:
	xor eax, eax
	ret
.L209f90:
	add dil, 4
	mov cl, 5
	movzx eax, dil
	div cl
	movzx eax, al
	ret
	.size get_lit_segment_count, . - get_lit_segment_count
.endif

// Draws ten fading rounded rectangles as a glow.
.ifndef FROM_C_draw_glow_rect
	.section .text.draw_glow_rect,"ax",@progbits
	.globl draw_glow_rect
	.type draw_glow_rect,@function
draw_glow_rect:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	vdivsd xmm0, xmm0, qword ptr [rip + long_243560]
	mov ebx, edx
	mov r14, rsi
	mov r15, rdi
	vmovsd qword ptr [rbp - 96], xmm5
	vmovsd qword ptr [rbp - 88], xmm4
	vmovsd qword ptr [rbp - 80], xmm3
	vmovsd qword ptr [rbp - 72], xmm2
	vmovsd qword ptr [rbp - 64], xmm1
	vmovsd qword ptr [rbp - 56], xmm0
	push 1
	pop r12
	vmovsd xmm0, qword ptr [rip + long_243370]
	push 10
	pop r13
.L209fef:
	sub r13d, 1
	jb .L20a06f
	vmovsd qword ptr [rbp - 48], xmm0
	lea eax, [r12 + 4]
	vmovsd xmm4, qword ptr [rip + long_242ad0]
	vmovsd xmm2, qword ptr [rbp - 80]
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	vmovsd xmm0, qword ptr [rbp - 48]
	vmulsd xmm0, xmm0, qword ptr [rbp - 64]
	vmovapd xmm3, xmm4
	vcvtsi2sd xmm1, xmm15, eax
	vmulsd xmm0, xmm0, xmm1
	vdivsd xmm0, xmm0, qword ptr [rip + long_243ef8]
	vmovsd xmm1, qword ptr [rbp - 72]
	vfmadd213sd xmm3, xmm0, qword ptr [rbp - 88]
	vfmadd213sd xmm4, xmm0, qword ptr [rbp - 96]
	vaddsd xmm5, xmm0, qword ptr [rip + long_2439f0]
	vsubsd xmm1, xmm1, xmm0
	vsubsd xmm2, xmm2, xmm0
	vmovsd xmm0, qword ptr [rbp - 56]
	call draw_filled_round_rect
	vmovsd xmm0, qword ptr [rbp - 48]
	inc r12d
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	jmp .L209fef
.L20a06f:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_glow_rect, . - draw_glow_rect
.endif

// Draws one vector glyph in a colour.
.ifndef FROM_C_draw_colored_glyph
	.section .text.draw_colored_glyph,"ax",@progbits
	.globl draw_colored_glyph
	.type draw_colored_glyph,@function
draw_colored_glyph:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov eax, r8d
	vmovsd qword ptr [rbp - 48], xmm2
	vmovsd qword ptr [rbp - 40], xmm1
	vmovapd xmm1, xmm0
	mov r12, rdx
	mov r15d, ecx
	mov rbx, rsi
	mov r14, rdi
	lea rdx, [rip + aBeginfill]
	vcvtsi2sd xmm0, xmm15, rax
	push 2
	pop rcx
	vxorps xmm2, xmm2, xmm2
	call call_shape_method
	vmovsd xmm2, qword ptr [rip + long_2447c8]
	vmovsd xmm0, qword ptr [rbp - 40]
	vmovsd xmm1, qword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r12
	mov ecx, r15d
	call draw_vector_glyph
	lea rdx, [rip + aEndfill]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vxorps xmm2, xmm2, xmm2
	mov rdi, r14
	mov rsi, rbx
	xor ecx, ecx
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp call_shape_method
	.size draw_colored_glyph, . - draw_colored_glyph
.endif

// Draws a text with vector glyphs, or with a text field if glyphs are missing.
.ifndef FROM_C_draw_speedo_label
	.section .text.draw_speedo_label,"ax",@progbits
	.globl draw_speedo_label
	.type draw_speedo_label,@function
draw_speedo_label:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r12d, ecx
	mov ecx, ecx
	mov qword ptr [rbp - 48], rdx
	mov rbx, r8
	mov rdx, rsi
	mov r14, rdi
	imul rcx, rcx, 28
	lea r15, [rsi + rcx + 16]
	push 1
	pop rsi
	xor ecx, ecx
	mov edi, esi
.L20a144:
	test edi, edi
	je .L20a1cc
	mov r8b, byte ptr [rbx + rcx]
	test r8b, r8b
	je .L20a1cc
	movzx r8d, r8b
	xor edi, edi
	xor r9d, r9d
.L20a15e:
	test edi, edi
	jne .L20a1c4
	cmp r9d, 1
	ja .L20a1c4
	mov r10d, dword ptr [rdx + 8]
	xor edi, edi
	xor r11d, r11d
.L20a171:
	test edi, edi
	jne .L20a1a7
	cmp r11, r10
	jae .L20a1a7
	cmp rcx, 31
	jae .L20a1a7
	movsx eax, word ptr [r15 + 14]
	movzx r13d, word ptr [rdx + 8*r11 + 516]
	xor edi, edi
	shl eax, 8
	or eax, r8d
	cmp eax, r13d
	jne .L20a1a2
	mov edi, esi
	mov byte ptr [rbp + rcx - 80], r8b
.L20a1a2:
	inc r11
	jmp .L20a171
.L20a1a7:
	lea r10d, [r8 - 97]
	inc r9d
	xor r11d, r11d
	cmp r10d, 26
	setae r11b
	shl r11d, 5
	lea r8d, [r11 + r8 - 32]
	jmp .L20a15e
.L20a1c4:
	inc rcx
	jmp .L20a144
.L20a1cc:
	mov rsi, qword ptr [rbp - 48]
	xor r13d, r13d
	test edi, edi
	mov eax, ecx
	lea r8, [rbp - 80]
	mov rdi, r14
	mov rcx, r15
	cmove rax, r13
	cmovne rbx, r13
	mov byte ptr [rbp + rax - 80], 0
	call draw_centered_vector_text
	vmovss xmm0, dword ptr [r15 + 8]
	movsx eax, word ptr [r15 + 12]
	vcvttss2si r10d, dword ptr [r15]
	lea rcx, [rip + data_24b4a8]
	lea rsi, [rip + aCenter]
	lea rdx, [rip + data_24b75c]
	lea r11, [rip + aF1eff6]
	vmulss xmm1, xmm0, dword ptr [rip + int_24022c]
	vmulss xmm0, xmm0, dword ptr [rip + int_23ff68]
	vaddss xmm1, xmm1, dword ptr [r15 + 4]
	cmp eax, 2
	cmovge rsi, rcx
	test eax, eax
	cmovne rdx, rsi
	sub r12d, 2
	lea rsi, [rip + speedometer_shapes]
	cmovb r12d, r13d
	imul r9d, eax, -105
	imul rcx, r12, 48
	add r9d, r10d
	vcvttss2si r10d, xmm0
	lea rsi, [rcx + rsi + 3504]
	vcvttss2si eax, xmm1
	push 14
	pop rcx
	mov rdi, r14
	mov r8, rbx
	push r11
	push r10
	push 210
	push rax
	call draw_fitted_session_text
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_speedo_label, . - draw_speedo_label
.endif

// Returns a colour according to where a value lies against two limits.
.ifndef FROM_C_pick_value_status_color
	.section .text.pick_value_status_color,"ax",@progbits
	.globl pick_value_status_color
	.type pick_value_status_color,@function
pick_value_status_color:
	test ecx, ecx
	sete al
	cmp edi, edx
	setl cl
	xor cl, al
	cmp edi, esi
	setl dl
	xor dl, al
	mov eax, 16762940
	mov edx, 6086778
	cmovne edx, eax
	test cl, cl
	mov eax, 16730955
	cmove eax, edx
	ret
	.size pick_value_status_color, . - pick_value_status_color
.endif

// Unsure: fills a layout record of rectangles for one of three shapes.
.ifndef FROM_C_init_shape_bounds
	.section .text.init_shape_bounds,"ax",@progbits
	.globl init_shape_bounds
	.type init_shape_bounds,@function
init_shape_bounds:
	vmovaps xmm3, xmmword ptr [rip + hud_block_241890]
	vmovlhps xmm2, xmm0, xmm1
	mov rax, rdi
	movabs rcx, 5360320512
	vmovups xmmword ptr [rdi], xmm2
	vmovups xmmword ptr [rdi + 16], xmm3
	mov qword ptr [rdi + 32], rcx
	cmp esi, 1
	je .L20a763
	cmp esi, 2
	jne .L20a847
	mov dword ptr [rax + 16], 1074266112
	ret
.L20a763:
	vmovss xmm2, dword ptr [rip + int_24080c]
	vmovss xmm4, dword ptr [rip + int_2404dc]
	vmovss xmm5, dword ptr [rip + int_2400bc]
	vbroadcastss xmm6, dword ptr [rip + int_240940]
	vbroadcastss xmm7, dword ptr [rip + hud_int_23fdfc]
	mov dword ptr [rax + 36], 2
	vaddss xmm3, xmm0, xmm2
	vdivss xmm3, xmm4, xmm3
	vmovshdup xmm4, xmm0
	vaddss xmm2, xmm4, xmm2
	vdivss xmm2, xmm5, xmm2
	vcmpeqss xmm5, xmm4, dword ptr [rip + int_240510]
	vblendvps xmm5, xmm7, xmm6, xmm5
	vmovss xmm7, dword ptr [rip + int_2407fc]
	vmulss xmm2, xmm4, xmm2
	vmulss xmm6, xmm2, dword ptr [rip + int_240138]
	vdivss xmm2, xmm2, xmm3
	vbroadcastss xmm3, dword ptr [rip + int_240138]
	vmovss dword ptr [rax + 16], xmm6
	vmovss dword ptr [rax + 4], xmm4
	vbroadcastss xmm6, xmm5
	vmovss dword ptr [rax], xmm2
	vmovss xmm2, xmm0, xmm2
	vsubps xmm0, xmm0, xmm2
	vdivps xmm2, xmm6, xmm2
	vaddss xmm6, xmm4, xmm7
	vmulps xmm0, xmm0, xmm3
	vaddps xmm0, xmm0, xmm1
	vaddss xmm5, xmm0, xmm7
	vmovlps qword ptr [rax + 8], xmm0
	vmovshdup xmm0, xmm0
	vaddss xmm0, xmm0, xmm7
	vsubss xmm5, xmm5, xmm1
	vmovshdup xmm1, xmm1
	vsubss xmm0, xmm0, xmm1
	vbroadcastss xmm1, dword ptr [rip + int_2407fc]
	vaddss xmm0, xmm4, xmm0
	vinsertps xmm0, xmm5, xmm0, 16
	vinsertps xmm1, xmm1, xmm6, 16
	vfnmadd231ps xmm1, xmm2, xmm0
	vmovlhps xmm0, xmm1, xmm2
	vmovups xmmword ptr [rax + 20], xmm0
.L20a847:
	ret
	.size init_shape_bounds, . - init_shape_bounds
.endif

// Removes the lnHunger child from its parent if present.
.ifndef FROM_C_remove_hunger_sprite
	.section .text.remove_hunger_sprite,"ax",@progbits
	.globl remove_hunger_sprite
	.type remove_hunger_sprite,@function
remove_hunger_sprite:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	vmovaps ymm0, ymmword ptr [rip + block_2450c0]
	lea r15, [rbp - 80]
	lea r12, [rip + hunger_sprite_value]
	mov r14, rdi
	lea rax, [rip + aLnhunger]
	mov rbx, rsi
	mov rdi, r12
	vmovups ymmword ptr [r15], ymm0
	and qword ptr [r15 + 40], 0
	mov qword ptr [r15 + 32], rax
	vzeroupper
	call clear_flash_value
	mov rsi, qword ptr [rbx + 32]
	lea rcx, [rip + aGetchildbyname]
	push 1
	pop r9
	mov eax, GAME_CODE_21516D0
	mov rdi, r14
	mov rdx, r12
	mov r8, r15
	call rax
	test al, al
	je .L20b118
	mov eax, dword ptr [rip + hud_int_319ca0]
	and eax, 63
	cmp eax, 10
	jne .L20b118
	lea rdx, [rip + aRemovechild]
	lea rcx, [rip + hunger_sprite_value]
	push 1
	pop r8
	mov rdi, r14
	mov rsi, rbx
	call invoke_flash_method
.L20b118:
	lea rdi, [rip + hunger_sprite_value]
	call release_flash_value
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size remove_hunger_sprite, . - remove_hunger_sprite
.endif

// Draws one labelled status bar with its fill.
.ifndef FROM_C_draw_status_bar_row
	.section .text.draw_status_bar_row,"ax",@progbits
	.globl draw_status_bar_row
	.type draw_status_bar_row,@function
draw_status_bar_row:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	vmovss dword ptr [rbp - 76], xmm1
	vmovsd xmm7, qword ptr [rip + long_2436a0]
	vmovsd xmm6, qword ptr [rip + long_2437b0]
	mov r14d, esi
	mov ebx, esi
	lea rdx, [rip + status_bar_row_values]
	movabs rcx, 4607182418800017408
	vcvtsi2sd xmm1, xmm15, dword ptr [rip + status_bar_fill_width]
	vcvtsi2sd xmm2, xmm15, dword ptr [rip + hud_int_2cc904]
	mov eax, dword ptr [rip + hud_int_2cc900]
	imul rsi, r14, 96
	lea r9, [rdx + 8*r14 + 1304]
	lea r10, [rdx + 8*r14 + 1320]
	vcvtsi2sd xmm3, xmm15, eax
	mov dword ptr [rbp - 56], eax
	lea rax, [rbp - 240]
	lea r13, [rsi + rdx + 1112]
	lea r15, [rsi + rdx + 728]
	lea r12, [rsi + rdx + 920]
	lea rsi, [rip + data_319ec8]
	mov rdx, r15
	mov r8, r13
	vmovsd qword ptr [rbp - 136], xmm3
	vcvtsi2sd xmm3, xmm15, dword ptr [rip + hud_int_2cc8f4]
	vmulsd xmm5, xmm1, xmm7
	vmovsd qword ptr [rbp - 128], xmm3
	vcvtsi2sd xmm3, xmm15, dword ptr [rip + int_2cc8f8]
	vmovsd qword ptr [rbp - 64], xmm3
	vcvtsi2sd xmm4, xmm15, dword ptr [rip + hud_int_2cc8fc]
	vmovsd qword ptr [rbp - 112], xmm5
	vaddsd xmm5, xmm0, xmm5
	and qword ptr [rax], 0
	vmovsd qword ptr [rax + 8], xmm0
	vmovsd qword ptr [rbp - 48], xmm5
	vmulsd xmm5, xmm1, xmm6
	vsubsd xmm1, xmm1, xmm2
	vmulsd xmm1, xmm1, xmm7
	vmovsd qword ptr [rax + 16], xmm5
	vmovsd qword ptr [rax + 24], xmm5
	mov qword ptr [rax + 32], rcx
	vmovsd qword ptr [rbp - 192], xmm1
	vaddsd xmm0, xmm0, xmm1
	vmulsd xmm1, xmm2, xmm6
	vmovsd qword ptr [rbp - 72], xmm4
	vmulsd xmm4, xmm4, xmm7
	vmovsd qword ptr [rbp - 184], xmm0
	vmovsd qword ptr [rbp - 176], xmm1
	vmovsd qword ptr [rbp - 168], xmm1
	mov qword ptr [rbp - 160], rcx
	mov rcx, r12
	vmovsd qword ptr [rbp - 120], xmm4
	mov qword ptr [rbp - 88], rdi
	mov qword ptr [rbp - 96], r9
	push rax
	push 33554431
	push 524162656
	mov qword ptr [rbp - 104], r10
	push r10
	call update_tinted_picture
	add rsp, 32
	mov qword ptr [rbp - 144], rbx
	test ebx, ebx
	je .L20b36a
	vcvtsi2sd xmm0, xmm15, dword ptr [rip + hud_int_2cc90c]
	vmovsd xmm1, qword ptr [rbp - 48]
	vmovsd xmm3, qword ptr [rip + long_243d40]
	lea rbx, [rbp - 288]
	vmovsd xmm4, qword ptr [rip + long_242ad0]
	lea r15, [rip + data_319e98]
	mov rsi, r15
	vdivsd xmm0, xmm0, qword ptr [rip + long_2437b8]
	vsubsd xmm2, xmm1, xmm0
	vmovsd xmm1, qword ptr [rbp - 112]
	vfmadd213sd xmm3, xmm0, xmm2
	vfmadd213sd xmm4, xmm0, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0xa1,0x75,0x03,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x15,0x8a,0x75,0x03,0x00
.endif
	vmovsd qword ptr [rbx], xmm1
	vmovsd qword ptr [rbx + 8], xmm3
	vmovsd xmm3, qword ptr [rip + long_2447a8]
	vfmadd213sd xmm3, xmm0, xmm1
	vmovsd qword ptr [rbx + 16], xmm3
	vmovsd xmm3, qword ptr [rip + hud_long_243778]
	vmovsd qword ptr [rbx + 24], xmm4
	vfmadd213sd xmm3, xmm0, xmm1
	vmovsd qword ptr [rbx + 32], xmm3
	vmulsd xmm3, xmm0, qword ptr [rip + long_242d80]
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd qword ptr [rbx + 40], xmm4
	mov edx, dword ptr [rip + hud_int_2cc928]
	mov r14, qword ptr [rbp - 88]
	mov rdi, r14
	call draw_filled_circle
	mov edx, dword ptr [rip + hud_int_2cc928]
	push 3
	pop r8
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov rdi, r14
	mov rsi, r15
	mov rcx, rbx
	call fill_polygon
	jmp .L20b3cc
.L20b36a:
	lea rax, [rip + hud_data_2421a0]
	mov r9, qword ptr [rbp - 96]
	mov rbx, qword ptr [rbp - 104]
	mov r10d, 16777216
	add r15, 48
	add r12, 48
	add r13, 48
	lea r11, [rbp - 192]
	lea rsi, [rip + data_319ec8]
	mov eax, dword ptr [rax + 8*r14 + 4]
	or r10d, dword ptr [rip + hud_int_2cc924]
	mov r14, qword ptr [rbp - 88]
	mov rdx, r15
	mov rcx, r12
	mov r8, r13
	add r9, 4
	add rbx, 4
	mov rdi, r14
	push r11
	push r10
	push rax
	push rbx
	call update_tinted_picture
	add rsp, 32
.L20b3cc:
	vmovsd xmm0, qword ptr [rbp - 136]
	vmovsd xmm6, qword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rbp - 48]
	vmovsd xmm5, qword ptr [rbp - 72]
	cmp dword ptr [rbp - 56], 0
	mov r15, qword ptr [rbp - 144]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x35,0x89,0x7f,0x03,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x35,0x72,0x7f,0x03,0x00
.endif
	vaddsd xmm3, xmm0, qword ptr [rbp - 128]
	vsubsd xmm2, xmm1, qword ptr [rbp - 120]
	vmovsd qword ptr [rbp - 48], xmm3
	vmovsd qword ptr [rbp - 56], xmm2
	vmovsd qword ptr [rbp - 64], xmm6
	jle .L20b461
	vmovsd xmm4, qword ptr [rip + long_242ad0]
	vsubsd xmm1, xmm3, xmm0
	vsubsd xmm2, xmm2, xmm0
	mov edx, dword ptr [rip + hud_int_2cc920]
	lea rsi, [rip + status_bar_shape]
	mov rdi, r14
	vmovapd xmm3, xmm4
	vfmadd213sd xmm4, xmm0, xmm5
	vfmadd213sd xmm3, xmm0, xmm6
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_rect
	vmovsd xmm2, qword ptr [rbp - 56]
	vmovsd xmm3, qword ptr [rbp - 48]
	vmovsd xmm6, qword ptr [rbp - 64]
	vmovsd xmm5, qword ptr [rbp - 72]
.L20b461:
	vmovsd xmm0, qword ptr [rip + long_243370]
	add r15d, r15d
	lea rbx, [rip + hud_data_2cc910]
	vmovapd xmm1, xmm3
	lea rsi, [rip + status_bar_shape]
	mov rdi, r14
	vmovapd xmm3, xmm6
	vmovapd xmm4, xmm5
	mov edx, dword ptr [rbx + 4*r15 + 4]
	call draw_filled_rect
	vmovss xmm1, dword ptr [rbp - 76]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .L20b4e6
	mov edx, dword ptr [rbx + 4*r15]
	vcvtss2sd xmm0, xmm1, xmm1
	vmulsd xmm3, xmm0, qword ptr [rbp - 64]
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rbp - 48]
	vmovsd xmm2, qword ptr [rbp - 56]
	vmovsd xmm4, qword ptr [rbp - 72]
	lea rsi, [rip + status_bar_shape]
	mov rdi, r14
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp draw_filled_rect
.L20b4e6:
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_status_bar_row, . - draw_status_bar_row
.endif

// Unsure: draws a mirrored 15 point curved line on the left or right.
.ifndef FROM_C_draw_wing_curve
	.section .text.draw_wing_curve,"ax",@progbits
	.globl draw_wing_curve
	.type draw_wing_curve,@function
draw_wing_curve:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	xor r14d, r14d
	test esi, esi
	vmovsd qword ptr [rbp - 72], xmm0
	mov esi, edx
	mov rbx, rdi
	setne r14b
	lea eax, [r14 + r14 - 1]
	vcvtsi2ss xmm0, xmm15, eax
	vmovss dword ptr [rbp - 48], xmm0
	vmovaps xmm0, xmm1
	vmovaps xmm1, xmm2
	call set_hud_line_style
	vcvtss2sd xmm0, xmm15, dword ptr [rbp - 48]
	shl r14d, 4
	xor r12d, r12d
	lea r13, [rbp - 176]
	add r14d, -8
	vmulsd xmm0, xmm0, qword ptr [rbp - 72]
	vmovsd qword ptr [rbp - 48], xmm0
	vcvtsi2ss xmm0, xmm15, r14d
	lea r14, [rip + data_31a228]
	vmovss dword ptr [rbp - 52], xmm0
	push 2
	pop r15
.L20b570:
	cmp r12d, 15
	je .L20b650
	vcvtsi2ss xmm0, xmm15, r12d
	vdivss xmm0, xmm0, dword ptr [rip + int_23fc10]
	vmovss xmm1, dword ptr [rip + int_23ffc8]
	vxorps xmm2, xmm2, xmm2
	lea rdi, [rbp - 60]
	lea rsi, [rbp - 56]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x30,0x4c,0x03,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x35,0x4c,0x03,0x00
.endif
	vmulss xmm0, xmm0, dword ptr [rip + hud_int_2401c4]
	vaddss xmm1, xmm0, dword ptr [rip + int_23fc04]
	vcmpltss xmm2, xmm0, xmm2
	vblendvps xmm0, xmm0, xmm1, xmm2
	call compute_sine_cosine
	vmovss xmm0, dword ptr [rbp - 60]
	vmovss xmm1, dword ptr [rip + int_23ff30]
	mov rdi, r13
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x4f,0x4a,0x03,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x54,0x4a,0x03,0x00
.endif
	vmovsd xmm1, qword ptr [rip + long_244540]
	vcvtss2sd xmm0, xmm0, xmm0
	vfmadd132sd xmm0, xmm1, qword ptr [rbp - 48]
	call set_flash_number
	vmovss xmm0, dword ptr [rbp - 56]
	vmovss xmm1, dword ptr [rip + int_23ff30]
	lea rdi, [rbp - 128]
	vfmadd213ss xmm0, xmm1, dword ptr [rbp - 52]
	vmovsd xmm1, qword ptr [rip + long_243db0]
	vcvtss2sd xmm0, xmm0, xmm0
	vfmadd132sd xmm0, xmm1, qword ptr [rbp - 72]
	call set_flash_number
	test r12d, r12d
	lea rdx, [rip + aLineto]
	lea rax, [rip + aMoveto]
	mov rdi, rbx
	mov rsi, r14
	mov rcx, r13
	mov r8d, r15d
	cmove rdx, rax
	call invoke_flash_method
	inc r12d
	jmp .L20b570
.L20b650:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_wing_curve, . - draw_wing_curve
.endif

// Calls lineStyle on a HUD shape.
.ifndef FROM_C_set_hud_line_style
	.section .text.set_hud_line_style,"ax",@progbits
	.globl set_hud_line_style
	.type set_hud_line_style,@function
set_hud_line_style:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 168
	lea rbx, [rbp - 192]
	mov r14, rdi
	vmovsd qword ptr [rbp - 40], xmm1
	mov r15d, esi
	vmovsd qword ptr [rbp - 32], xmm0
	mov rdi, rbx
	call set_flash_number
	mov eax, r15d
	lea rdi, [rbp - 144]
	vcvtsi2sd xmm0, xmm15, rax
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 40]
	lea rdi, [rbp - 96]
	call set_flash_number
	vmovsd xmm1, qword ptr [rbp - 32]
	vxorpd xmm0, xmm0, xmm0
	xor eax, eax
	lea rsi, [rip + data_31a228]
	lea rdx, [rip + aLinestyle]
	mov rdi, r14
	mov rcx, rbx
	vucomisd xmm1, xmm0
	seta al
	lea r8d, [rax + 2*rax]
	call invoke_flash_method
	add rsp, 168
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_hud_line_style, . - set_hud_line_style
.endif

// Positions and scales a HUD icon around its centre.
.ifndef FROM_C_scale_hud_icon
	.section .text.scale_hud_icon,"ax",@progbits
	.globl scale_hud_icon
	.type scale_hud_icon,@function
scale_hud_icon:
	cmp dword ptr [rsi + 24], 0
	je .L20b7c9
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	vmovsd xmm2, qword ptr [rip + long_2438e0]
	mov rbx, rsi
	mov r14, rdi
	lea rdx, [rip + data_248a8d]
	vmulsd xmm1, xmm1, xmm2
	vmovsd qword ptr [rbp - 40], xmm1
	vsubsd xmm1, xmm2, xmm1
	vmulsd xmm1, xmm1, qword ptr [rip + long_2436a0]
	vaddsd xmm0, xmm0, xmm1
	vmovq r8, xmm0
	push 5
	pop r15
	mov ecx, r15d
	call set_flash_property
	vmovsd xmm0, qword ptr [rip + long_2436a0]
	vmovsd xmm1, qword ptr [rip + hud_long_243090]
	lea rdx, [rip + data_2476bd]
	mov rdi, r14
	mov rsi, rbx
	mov ecx, r15d
	vmulsd xmm0, xmm0, qword ptr [rbp - 40]
	vsubsd xmm0, xmm1, xmm0
	vmovq r8, xmm0
	call set_flash_property
	vmovsd xmm0, qword ptr [rbp - 40]
	lea rdx, [rip + aScalex]
	mov rdi, r14
	mov rsi, rbx
	mov ecx, r15d
	vmulsd xmm0, xmm0, qword ptr [rip + long_2437b0]
	vmovq r12, xmm0
	mov r8, r12
	call set_flash_property
	lea rdx, [rip + aScaley]
	mov rdi, r14
	mov rsi, rbx
	mov ecx, r15d
	mov r8, r12
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp set_flash_property
.L20b7c9:
	ret
	.size scale_hud_icon, . - scale_hud_icon
.endif

// Stores an icon's position and applies it at normal scale.
.ifndef FROM_C_set_hud_icon_position
	.section .text.set_hud_icon_position,"ax",@progbits
	.globl set_hud_icon_position
	.type set_hud_icon_position,@function
set_hud_icon_position:
	vmovsd xmm1, qword ptr [rip + long_243370]
	vcvttpd2dq xmm0, xmm0
	lea rax, [rip + data_31a398]
	xor ecx, ecx
	cmp rsi, rax
	lea rax, [rip + long_31a260]
	sete cl
	vcvtdq2pd xmm0, xmm0
	vmovlps qword ptr [rax + 8*rcx + 408], xmm0
	jmp scale_hud_icon
	.size set_hud_icon_position, . - set_hud_icon_position
.endif

// Draws a background bar and, if above zero, its filled part.
.ifndef FROM_C_draw_hud_meter
	.section .text.draw_hud_meter,"ax",@progbits
	.globl draw_hud_meter
	.type draw_hud_meter,@function
draw_hud_meter:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	vmovapd xmm4, xmm3
	vmulsd xmm5, xmm4, qword ptr [rip + long_2436a0]
	vmovaps xmm3, xmm2
	vmovaps xmm2, xmm1
	vmovaps xmm1, xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov r12d, edx
	mov ebx, esi
	lea rsi, [rip + data_31a630]
	mov edx, 3359578
	mov r14d, ecx
	mov r15, rdi
	vmovsd qword ptr [rbp - 48], xmm1
	vmovsd qword ptr [rbp - 56], xmm2
	vmovsd qword ptr [rbp - 40], xmm3
	vmovsd qword ptr [rbp - 72], xmm4
	vmovsd qword ptr [rbp - 64], xmm5
	call draw_filled_round_rect
	test r12d, r12d
	jle .L20b8f0
	vcvtsi2sd xmm0, xmm15, r12d
	vmulsd xmm0, xmm0, qword ptr [rbp - 40]
	vmovsd xmm4, qword ptr [rbp - 72]
	vmovsd xmm2, qword ptr [rbp - 56]
	vmovsd xmm5, qword ptr [rbp - 64]
	lea rsi, [rip + data_31a630]
	mov rdi, r15
	mov edx, ebx
	vcvtsi2sd xmm1, xmm15, r14d
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rbp - 48]
	vmaxsd xmm3, xmm4, xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp draw_filled_round_rect
.L20b8f0:
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_hud_meter, . - draw_hud_meter
.endif

// Places a text field and sets its HTML in one of four fonts.
.ifndef FROM_C_draw_hud_html_text
	.section .text.draw_hud_html_text,"ax",@progbits
	.globl draw_hud_html_text
	.type draw_hud_html_text,@function
draw_hud_html_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 616
	vmovsd qword ptr [rbp - 80], xmm0
	vcvtsi2sd xmm0, xmm15, ecx
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x0d,0x35,0x78,0x03,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x0d,0x1e,0x78,0x03,0x00
.endif
	vmulsd xmm0, xmm0, qword ptr [rip + long_2427d0]
	mov rax, r8
	mov r8d, ecx
	mov ecx, edx
	mov r14, rdi
	lea rdi, [rip + hud_data_2c5448]
	xor r12d, r12d
	mov rbx, rsi
	mov qword ptr [rsp], r9
	lea rsi, [rbp - 100]
	and ecx, 3
	mov r9, rax
	movsxd r10, dword ptr [rdi + 4*rcx]
	mov ecx, 0
	vaddsd xmm1, xmm1, qword ptr [rip + long_243380]
	add r10, rdi
	cmp edx, 4
	lea rdi, [rbp - 640]
	adc ecx, 14
	mov rdx, r10
	vmovsd qword ptr [rbp - 72], xmm1
	vmovsd qword ptr [rbp - 64], xmm2
	vmovsd qword ptr [rbp - 56], xmm0
	call build_html_text
	lea r13, [rip + pointer_23fb60]
	push 5
	pop r15
.L20b994:
	cmp r12, 32
	je .L20b9b7
	mov rdx, qword ptr [r12 + r13]
	mov r8, qword ptr [rbp + r12 - 80]
	mov rdi, r14
	mov rsi, rbx
	mov ecx, r15d
	call set_flash_property
	add r12, 8
	jmp .L20b994
.L20b9b7:
	lea rdx, [rip + aHtmltext]
	push 6
	pop rcx
	lea r8, [rbp - 640]
	mov rdi, r14
	mov rsi, rbx
	call set_flash_property
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	push 1
	pop r8
	mov rdi, r14
	mov rsi, rbx
	call set_flash_property
	add rsp, 616
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_hud_html_text, . - draw_hud_html_text
.endif

// Formats one flight value such as speed or flight mode as text.
.ifndef FROM_C_format_drone_hud_value
	.section .text.format_drone_hud_value,"ax",@progbits
	.globl format_drone_hud_value
	.type format_drone_hud_value,@function
format_drone_hud_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rax, qword ptr [rip + drone_physics_parameters]
	vmovss xmm0, dword ptr [rip + data_2d8088]
	vmovss xmm1, dword ptr [rip + drone_position_xy]
	vmovss xmm2, dword ptr [rip + drone_home_position_xy]
	vmovss xmm3, dword ptr [rip + data_2d802c]
	vmovss xmm4, dword ptr [rip + hud_data_2d80e0]
	dec esi
	vdivss xmm0, xmm0, dword ptr [rax + 164]
	mov byte ptr [rdi], 0
	cmp esi, 20
	ja .L20bd1a
	vmovss xmm5, dword ptr [rip + int_23fd10]
	lea rax, [rip + jpt_20BA6A]
	mov rbx, rdi
	movsxd rcx, dword ptr [rax + 4*rsi]
	add rcx, rax
	vsubss xmm0, xmm5, xmm0
	jmp rcx
	vmovss xmm0, dword ptr [rip + drone_position_z]
	vsubss xmm0, xmm0, dword ptr [rip + drone_home_position_z]
	jmp .L20bbbc
	call get_hud_heading_value
	mov rdi, rbx
	mov esi, eax
	xor edx, edx
	call format_fixed_point
	lea rsi, [rip + data_2469fc]
	jmp .L20be16
	push 20
	jmp .L20bd27
	lea rdi, [rip + drone_velocity_xy]
	mov rsi, rdi
	call dot_product_18378e
	vsqrtss xmm0, xmm0, xmm0
	mov rdi, rbx
	vmulss xmm0, xmm0, dword ptr [rip + int_2404e4]
	vcvttss2si esi, xmm0
	call append_number
	lea rsi, [rip + aKmH_0]
	jmp .L20be16
	mov eax, dword ptr [rip + is_drone_hud_alternate]
	cmp eax, 1
	jle .L20be1b
	lea rsi, [rip + aEasy]
	jmp .L20be34
	vmovss xmm0, dword ptr [rip + drone_velocity_z]
	call absolute_value_drone
	jmp .L20bb9e
	vmovss xmm2, dword ptr [rip + int_240a00]
	vminss xmm1, xmm5, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x1e,0x46,0x03,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x23,0x46,0x03,0x00
.endif
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm0, xmm0, xmm1
	vbroadcastss xmm1, dword ptr [rip + int_240138]
	vblendvps xmm0, xmm2, xmm1, xmm0
	vcvttss2si esi, xmm0
	jmp .L20bd28
	vmovss xmm0, dword ptr [rip + data_2d808c]
	vmovss xmm1, dword ptr [rip + int_23ff6c]
	vxorps xmm2, xmm2, xmm2
	vdivss xmm0, xmm0, dword ptr [rip + int_23fe98]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
	vcvttss2si eax, xmm0
	push 100
	pop rsi
	sub esi, eax
	mov rdi, rbx
	call append_number
	lea rsi, [rip + data_265119]
	jmp .L20be16
	vmovss xmm1, dword ptr [rip + data_2d8038]
	vmovss xmm0, dword ptr [rip + drone_velocity_xy]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
.L20bb9e:
	lea rsi, [rip + data_24ee28]
	jmp .L20bbc3
	vsubss xmm0, xmm3, xmm4
	vsubss xmm1, xmm1, xmm2
	vmulss xmm0, xmm0, xmm0
	vfmadd231ss xmm0, xmm1, xmm1
	vsqrtss xmm0, xmm0, xmm0
.L20bbbc:
	lea rsi, [rip + data_2536a3]
.L20bbc3:
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp format_hud_number
	vmovss xmm1, dword ptr [rip + data_2d8088]
	vucomiss xmm1, dword ptr [rip + int_2405d4]
	jbe .L20bda3
	vmovss xmm2, dword ptr [rip + data_2d808c]
	vucomiss xmm2, dword ptr [rip + int_2405d4]
	jbe .L20bda3
	mov rax, qword ptr [rip + drone_physics_parameters]
	vmovss xmm0, dword ptr [rax + 164]
	vsubss xmm0, xmm0, xmm1
	vdivss xmm1, xmm1, xmm2
	vxorps xmm2, xmm2, xmm2
	vdivss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + hud_int_240334]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
	jmp .L20bdab
	vmovss xmm0, dword ptr [rip + drone_throttle_state]
	vmovss xmm1, dword ptr [rip + int_23fd18]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xe5,0x44,0x03,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xea,0x44,0x03,0x00
.endif
	vcvttss2si esi, xmm1
	push 1
	jmp .L20bd68
	vmovss xmm0, dword ptr [rip + drone_hud_distance_value]
	vmovss xmm1, dword ptr [rip + int_23fd18]
	vucomiss xmm1, xmm0
	jbe .L20bd1a
	vmulss xmm0, xmm0, dword ptr [rip + int_23fd18]
	vcvttss2si esi, xmm0
	push 1
	pop rdx
	mov rdi, rbx
	call format_fixed_point
	lea rsi, [rip + data_2536a3]
	jmp .L20be16
	vcvttss2si r14d, dword ptr [rip + data_2d808c]
	test r14d, r14d
	je .L20bd1a
	cmp r14d, 599
	jg .L20bcc3
	lea rsi, [rip + hud_data_25f0b9]
	mov rdi, rbx
	call append_string
	mov rbx, rax
.L20bcc3:
	push 60
	pop rcx
	mov eax, r14d
	mov rdi, rbx
	cdq
	idiv ecx
	mov r15d, edx
	mov esi, eax
	call append_number
	lea rsi, [rip + data_25e553]
	mov rdi, rax
	call append_string
	mov rdi, rax
	movsx eax, r15b
	mov cl, 10
	idiv cl
	movsx esi, al
	call append_number
	lea rsi, [rip + data_265828]
	mov rdi, rax
	call append_string
	mov rdi, rax
	push 10
	pop rcx
	mov eax, r14d
	cdq
	idiv ecx
	mov esi, edx
	jmp .L20bd2b
.L20bd1a:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	push 50
.L20bd27:
	pop rsi
.L20bd28:
	mov rdi, rbx
.L20bd2b:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp append_number
	mov rax, qword ptr [rip + drone_physics_parameters]
	vmovss xmm0, dword ptr [rip + drone_throttle_state]
	vmovss xmm1, dword ptr [rip + int_240a00]
	vdivss xmm0, xmm0, dword ptr [rax + 160]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xd6,0x43,0x03,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xdb,0x43,0x03,0x00
.endif
	vcvttss2si esi, xmm1
	push 2
.L20bd68:
	pop rdx
	mov rdi, rbx
	call format_fixed_point
	lea rsi, [rip + hud_data_25d73b]
	jmp .L20be16
	cmp byte ptr [rip + data_2d80d8], 0
	lea rax, [rip + aDisarmed]
	lea rsi, [rip + data_265828]
	jmp .L20be30
	mov rsi, qword ptr [rip + drone_physics_parameters]
	jmp .L20be34
.L20bda3:
	vmulss xmm0, xmm0, dword ptr [rip + hud_int_23fe78]
.L20bdab:
	vcvttss2si r14d, xmm0
	cmp r14d, 599
	jg .L20bdca
	lea rsi, [rip + hud_data_25f0b9]
	mov rdi, rbx
	call append_string
	mov rbx, rax
.L20bdca:
	push 60
	pop rcx
	mov eax, r14d
	mov rdi, rbx
	cdq
	idiv ecx
	mov r14d, edx
	mov esi, eax
	call append_number
	lea rsi, [rip + data_26501c]
	mov rdi, rax
	call append_string
	cmp r14d, 9
	jg .L20be04
	lea rsi, [rip + hud_data_25f0b9]
	mov rdi, rax
	call append_string
.L20be04:
	mov rdi, rax
	mov esi, r14d
	call append_number
	lea rsi, [rip + data_265287]
.L20be16:
	mov rdi, rax
	jmp .L20be37
.L20be1b:
	cmp dword ptr [rip + is_drone_hud_alternate], 0
	lea rax, [rip + aAcro]
	lea rsi, [rip + aAngl]
.L20be30:
	cmove rsi, rax
.L20be34:
	mov rdi, rbx
.L20be37:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp append_string
	.size format_drone_hud_value, . - format_drone_hud_value
.endif

// Draws one pooled HUD text with alignment and rotation.
.ifndef FROM_C_draw_hud_text_element
	.section .text.draw_hud_text_element,"ax",@progbits
	.globl draw_hud_text_element
	.type draw_hud_text_element,@function
draw_hud_text_element:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	movsxd r15, dword ptr [rip + int_31b710]
	mov r11d, edx
	mov r13, rsi
	xor r10d, r10d
	lea eax, [r15 + 1]
	mov dword ptr [rip + int_31b710], eax
	mov eax, 0
	test edx, edx
	je .L20be8d
	mov eax, ecx
	cmp r11d, 2
	je .L20be8d
	push 2
	pop rsi
	mov eax, ecx
	cdq
	idiv esi
.L20be8d:
	vmovss xmm2, dword ptr [rip + hud_attitude_value]
	and dword ptr [rip + hud_attitude_value], 0
	cmp r15d, 41
	jg .L20c1de
	vcvttsd2si ebx, xmm0
	mov r14d, dword ptr [rbp + 16]
	mov qword ptr [rbp - 72], rcx
	vmovsd qword ptr [rbp - 56], xmm1
	mov dword ptr [rbp - 80], r11d
	mov dword ptr [rbp - 88], r9d
	mov qword ptr [rbp - 64], r8
	vmovss dword ptr [rbp - 44], xmm2
	mov qword ptr [rbp - 104], rdi
	mov ecx, ebx
	sub ecx, eax
	mov dword ptr [rbp - 48], ecx
	push -1
	pop r12
.L20bed7:
	cmp byte ptr [r13 + r12 + 1], 0
	lea r12, [r12 + 1]
	jne .L20bed7
	mov rdi, r13
	mov esi, r12d
	call compute_fnv1a_checksum
	vmovss xmm0, dword ptr [rbp - 44]
	vcvttsd2si r8d, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 64]
	imul ecx, ebx, 31
	lea rdi, [rip + hud_text_last_values]
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
	mov ebx, esi
	shl ebx, 24
	xor ebx, ecx
	vcvttss2si ecx, xmm0
	mov edx, r8d
	shl edx, 12
	xor ebx, edx
	imul edx, ecx, 7
	mov ecx, dword ptr [rip + int_31b714]
	xor ebx, eax
	mov esi, ecx
	shl esi, 30
	xor ebx, esi
	xor ebx, r14d
	xor ebx, edx
	or ebx, 1
	cmp ebx, dword ptr [rdi + 4*r15]
	je .L20c1d6
	test ecx, ecx
	mov qword ptr [rbp - 96], 35
	mov qword ptr [rbp - 56], r8
	setne al
	cmp r12, 80
	setb cl
	and cl, al
	cmp cl, 1
	jne .L20bf9f
	lea r12, [rbp - 208]
	lea rsi, [rip + aI]
	mov rdi, r12
	call append_string
	mov rdi, rax
	mov rsi, r13
	call append_string
	lea rsi, [rip + data_25e2a6]
	mov rdi, rax
	call append_string
	lea rdi, [rip + hud_text_last_values]
	mov r13, r12
.L20bf9f:
	mov r9d, dword ptr [rbp - 48]
	push 20
	pop rax
	push 1
	pop rcx
	lea rdx, [rip + a0123456789abcd_1]
.L20bfb0:
	cmp rcx, 7
	je .L20bfcf
	shrx esi, r14d, eax
	add eax, -4
	and esi, 15
	mov sil, byte ptr [rsi + rdx]
	mov byte ptr [rbp + rcx - 96], sil
	inc rcx
	jmp .L20bfb0
.L20bfcf:
	mov dword ptr [rdi + 4*r15], ebx
	imul rax, r15, 48
	vxorps xmm1, xmm1, xmm1
	mov rbx, qword ptr [rbp - 104]
	lea rcx, [rip + data_31b7c0]
	mov r14, rdi
	mov byte ptr [rbp - 89], 0
	vmovss xmm0, dword ptr [rdi + 4*r15 + 272]
	lea r12, [rax + rcx + 192]
	vucomiss xmm0, xmm1
	jne .L20c007
	jnp .L20c02c
.L20c007:
	and dword ptr [r14 + 4*r15 + 272], 0
	lea rdx, [rip + data_252025]
	push 5
	pop rcx
	mov rdi, rbx
	mov rsi, r12
	xor r8d, r8d
	call set_flash_property
	mov r9d, dword ptr [rbp - 48]
.L20c02c:
	mov edx, dword ptr [rbp - 80]
	lea rax, [rip + data_24b4a8]
	lea rcx, [rip + aCenter]
	cmp edx, 2
	cmove rcx, rax
	mov eax, dword ptr [rbp - 88]
	test edx, edx
	lea rdx, [rip + data_24b75c]
	cmovne rdx, rcx
	test eax, eax
	push 16
	pop rcx
	cmovne ecx, eax
	lea rax, [rbp - 96]
	mov rdi, rbx
	mov rsi, r12
	mov r8, r13
	push rax
	push qword ptr [rbp - 64]
	mov r13, qword ptr [rbp - 72]
	push r13
	push qword ptr [rbp - 56]
	call draw_fitted_session_text
	add rsp, 32
	vmovss xmm1, dword ptr [rbp - 44]
	vxorps xmm0, xmm0, xmm0
	mov rdi, r14
	mov dword ptr [r14 + 4*r15 + 452], eax
	vucomiss xmm1, xmm0
	jne .L20c09f
	jnp .L20c1d6
.L20c09f:
	vcvtsi2sd xmm0, xmm15, r13d
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	lea rdx, [rip + data_24b5b3]
	mov rdi, rbx
	mov rsi, r12
	vmovsd qword ptr [rbp - 56], xmm0
	call get_flash_number_member
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	mov r13, rbx
	lea rbx, [rip + data_2476bd]
	mov rsi, r12
	mov rdi, r13
	mov rdx, rbx
	vmovsd qword ptr [rbp - 64], xmm0
	call get_flash_number_member
	vmovsd qword ptr [rbp - 88], xmm0
	vmovss xmm0, dword ptr [rbp - 44]
	vdivss xmm0, xmm0, dword ptr [rip + int_240344]
	call sine_approximation
	vcvtss2sd xmm0, xmm0, xmm0
	vmovsd qword ptr [rbp - 72], xmm0
	vmovss xmm0, dword ptr [rbp - 44]
	call absolute_value_drone
	vdivss xmm0, xmm0, dword ptr [rip + int_240344]
	vmovss xmm1, dword ptr [rip + int_240348]
	vsubss xmm0, xmm1, xmm0
	call sine_approximation
	vcvtss2sd xmm2, xmm0, xmm0
	vcvtsi2sd xmm0, xmm15, dword ptr [rbp - 48]
	vmovsd xmm1, qword ptr [rbp - 56]
	lea rdx, [rip + data_248a8d]
	vmovsd qword ptr [rbp - 80], xmm2
	vaddsd xmm0, xmm1, xmm0
	vfnmadd231sd xmm0, xmm1, xmm2
	vmovsd xmm2, qword ptr [rbp - 72]
	vfmadd231sd xmm0, xmm2, qword ptr [rbp - 64]
	vmovq r8, xmm0
	push 5
	pop r14
	mov rdi, r13
	mov rsi, r12
	mov ecx, r14d
	call set_flash_property
	vmovsd xmm1, qword ptr [rbp - 64]
	vmovsd xmm2, qword ptr [rbp - 56]
	mov rdi, r13
	mov rsi, r12
	mov rdx, rbx
	mov ecx, r14d
	vaddsd xmm0, xmm1, qword ptr [rbp - 88]
	vfnmadd231sd xmm0, xmm2, qword ptr [rbp - 72]
	vfnmadd231sd xmm0, xmm1, qword ptr [rbp - 80]
	vmovq r8, xmm0
	call set_flash_property
	vcvtss2sd xmm0, xmm15, dword ptr [rbp - 44]
	lea rdx, [rip + data_252025]
	mov rdi, r13
	mov rsi, r12
	mov ecx, r14d
	vmovq r8, xmm0
	call set_flash_property
	vmovss xmm0, dword ptr [rbp - 44]
	lea rdi, [rip + hud_text_last_values]
	vmovss dword ptr [rdi + 4*r15 + 272], xmm0
.L20c1d6:
	mov r10d, dword ptr [rdi + 4*r15 + 452]
.L20c1de:
	mov eax, r10d
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_hud_text_element, . - draw_hud_text_element
.endif

// Draws one glyph from the HUD shape data as filled polygons.
.ifndef FROM_C_draw_hud_vector_glyph
	.section .text.draw_hud_vector_glyph,"ax",@progbits
	.globl draw_hud_vector_glyph
	.type draw_hud_vector_glyph,@function
draw_hud_vector_glyph:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	mov rax, qword ptr [rip + fpv_drone_data]
	mov qword ptr [rbp - 48], rdi
	movsxd r8, esi
	vmovsd qword ptr [rbp - 128], xmm0
	xor r14d, r14d
	vmovsd qword ptr [rbp - 136], xmm1
	vmovsd qword ptr [rbp - 88], xmm3
	mov qword ptr [rbp - 104], r8
	mov edi, dword ptr [rax + 48]
	mov ecx, dword ptr [rax + 56]
	add rdi, rax
	add rcx, rax
	movzx esi, word ptr [rdi + 8*r8]
	mov qword ptr [rbp - 112], rdi
	lea r15, [rcx + 4*rsi]
	mov ecx, dword ptr [rax + 64]
	add rcx, rax
	mov eax, edx
	mov qword ptr [rbp - 120], rcx
	movzx ecx, word ptr [rdi + 8*r8 + 4]
	vcvtsi2sd xmm0, xmm15, ecx
	vdivsd xmm0, xmm2, xmm0
	vmovsd qword ptr [rbp - 64], xmm0
	vmulsd xmm0, xmm3, qword ptr [rip + long_244618]
	vmovsd qword ptr [rbp - 72], xmm0
	vcvtsi2sd xmm0, xmm15, rax
	vmovsd qword ptr [rbp - 80], xmm0
.L20c27d:
	cmp r14, 9
	je .L20c41c
	vmovsd xmm0, qword ptr [rbp - 80]
	vmovsd xmm1, qword ptr [rbp - 88]
	cmp r14, 8
	je .L20c2a0
	vmovsd xmm1, qword ptr [rbp - 72]
	vxorps xmm0, xmm0, xmm0
.L20c2a0:
	lea rbx, [rbp - 256]
	vmovsd qword ptr [rbp - 56], xmm1
	mov rdi, rbx
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 56]
	lea rdi, [rbp - 208]
	call set_flash_number
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [rip + aBeginfill]
	lea rsi, [rip + hud_vector_shape]
	mov rcx, rbx
	push 2
	pop r8
	call invoke_flash_method
	xor edx, edx
	mov qword ptr [rbp - 96], r14
.L20c2e9:
	mov rax, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 104]
	movzx eax, word ptr [rax + 8*rcx + 2]
	cmp rdx, rax
	jae .L20c3f8
	lea rcx, [rip + hud_data_2c54c0]
	mov qword ptr [rbp - 56], rdx
	movsx eax, byte ptr [rcx + 2*r14]
	movsx ecx, byte ptr [rcx + 2*r14 + 1]
	xor r14d, r14d
	vcvtsi2sd xmm0, xmm15, eax
	vmovsd qword ptr [rbp - 152], xmm0
	vcvtsi2sd xmm0, xmm15, ecx
	vmovsd qword ptr [rbp - 144], xmm0
.L20c330:
	movzx ecx, word ptr [r15 + 4*rdx + 2]
	cmp r14d, ecx
	ja .L20c3ec
	movzx r13d, word ptr [r15 + 4*rdx]
	mov eax, r14d
	xor edx, edx
	mov rbx, r15
	lea r12, [rbp - 256]
	div cx
	mov rcx, qword ptr [rbp - 120]
	vmovsd xmm1, qword ptr [rbp - 64]
	mov rdi, r12
	movzx eax, dx
	lea r15, [rcx + 4*rax]
	movsx eax, word ptr [r15 + 4*r13]
	vcvtsi2sd xmm0, xmm15, eax
	vfmadd213sd xmm0, xmm1, qword ptr [rbp - 128]
	vaddsd xmm0, xmm0, qword ptr [rbp - 152]
	call set_flash_number
	movsx eax, word ptr [r15 + 4*r13 + 2]
	vmovsd xmm1, qword ptr [rbp - 64]
	lea rdi, [rbp - 208]
	mov r15, rbx
	vcvtsi2sd xmm0, xmm15, eax
	vfmadd213sd xmm0, xmm1, qword ptr [rbp - 136]
	vaddsd xmm0, xmm0, qword ptr [rbp - 144]
	call set_flash_number
	mov rdi, qword ptr [rbp - 48]
	test r14d, r14d
	lea rdx, [rip + aLineto]
	lea rax, [rip + aMoveto]
	lea rsi, [rip + hud_vector_shape]
	mov rcx, r12
	cmove rdx, rax
	push 2
	pop r8
	call invoke_flash_method
	mov rdx, qword ptr [rbp - 56]
	inc r14d
	jmp .L20c330
.L20c3ec:
	mov r14, qword ptr [rbp - 96]
	inc rdx
	jmp .L20c2e9
.L20c3f8:
	mov rdi, qword ptr [rbp - 48]
	lea rsi, [rip + hud_vector_shape]
	lea rdx, [rip + aEndfill]
	xor ecx, ecx
	xor r8d, r8d
	call invoke_flash_method
	inc r14
	jmp .L20c27d
.L20c41c:
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_hud_vector_glyph, . - draw_hud_vector_glyph
.endif

// Returns a stored whole value, or a rounded float one.
.ifndef FROM_C_get_hud_heading_value
	.section .text.get_hud_heading_value,"ax",@progbits
	.globl get_hud_heading_value
	.type get_hud_heading_value,@function
get_hud_heading_value:
	mov eax, dword ptr [rip + is_drone_hud_alternate]
	cmp eax, 2
	jl .L20c46b
	vmovss xmm0, dword ptr [rip + drone_heading_degrees]
	vbroadcastss xmm2, dword ptr [rip + int_24022c]
	vbroadcastss xmm3, dword ptr [rip + int_240138]
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm1, xmm0, xmm1
	vblendvps xmm1, xmm3, xmm2, xmm1
	vaddss xmm0, xmm0, xmm1
	vcvttss2si eax, xmm0
	ret
.L20c46b:
	mov eax, dword ptr [rip + drone_mode_index]
	ret
	.size get_hud_heading_value, . - get_hud_heading_value
.endif

// Draws a circle given its centre and radius.
.ifndef FROM_C_draw_hud_dot
	.section .text.draw_hud_dot,"ax",@progbits
	.globl draw_hud_dot
	.type draw_hud_dot,@function
draw_hud_dot:
	vmovapd xmm5, xmm3
	vsubsd xmm1, xmm1, xmm3
	vsubsd xmm2, xmm2, xmm3
	vaddsd xmm3, xmm3, xmm3
	vmovapd xmm4, xmm3
	jmp draw_filled_round_rect
	.size draw_hud_dot, . - draw_hud_dot
.endif

// Draws a rectangle's four edges as thin filled bars.
.ifndef FROM_C_draw_rect_outline
	.section .text.draw_rect_outline,"ax",@progbits
	.globl draw_rect_outline
	.type draw_rect_outline,@function
draw_rect_outline:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	mov ebx, esi
	lea r15, [rip + hud_vector_shape]
	vmovsd qword ptr [rbp - 48], xmm5
	vmovsd qword ptr [rbp - 40], xmm4
	vmovaps xmm4, xmm5
	vmovsd qword ptr [rbp - 72], xmm3
	vmovsd qword ptr [rbp - 32], xmm2
	vmovsd qword ptr [rbp - 56], xmm1
	vmovsd qword ptr [rbp - 64], xmm0
	mov r14, rdi
	mov rsi, r15
	mov edx, ebx
	call draw_filled_rect
	vmovsd xmm0, qword ptr [rbp - 32]
	vmovsd xmm4, qword ptr [rbp - 48]
	vmovsd xmm1, qword ptr [rbp - 56]
	vmovsd xmm3, qword ptr [rbp - 72]
	mov rdi, r14
	mov rsi, r15
	mov edx, ebx
	vaddsd xmm0, xmm0, qword ptr [rbp - 40]
	vsubsd xmm2, xmm0, xmm4
	vmovsd xmm0, qword ptr [rbp - 64]
	call draw_filled_rect
	vmovsd xmm3, qword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, r15
	mov edx, ebx
	vaddsd xmm2, xmm3, qword ptr [rbp - 32]
	vmovsd qword ptr [rbp - 32], xmm2
	vmovsd xmm4, qword ptr [rbp - 40]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe1,0xb9,0x25,0x5c,0x6e,0x03,0x00
.else
	.byte 0xc4,0xe2,0xe1,0xb9,0x25,0x45,0x6e,0x03,0x00
.endif
	vmovsd qword ptr [rbp - 40], xmm4
	vmovsd xmm0, qword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rbp - 56]
	call draw_filled_rect
	vmovsd xmm0, qword ptr [rbp - 72]
	vmovsd xmm3, qword ptr [rbp - 48]
	vmovsd xmm2, qword ptr [rbp - 32]
	vmovsd xmm4, qword ptr [rbp - 40]
	mov rdi, r14
	mov rsi, r15
	mov edx, ebx
	vaddsd xmm0, xmm0, qword ptr [rbp - 56]
	vsubsd xmm1, xmm0, xmm3
	vmovsd xmm0, qword ptr [rbp - 64]
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp draw_filled_rect
	.size draw_rect_outline, . - draw_rect_outline
.endif

// Fills a polygon from a list of float points.
.ifndef FROM_C_fill_hud_polygon
	.section .text.fill_hud_polygon,"ax",@progbits
	.globl fill_hud_polygon
	.type fill_hud_polygon,@function
fill_hud_polygon:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	vmovsd qword ptr [rbp - 48], xmm0
	vcvtsi2sd xmm0, xmm15, esi
	lea r12, [rbp - 160]
	mov rbx, rdi
	mov r14d, ecx
	mov r15, rdx
	mov rdi, r12
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 48]
	lea rdi, [rbp - 112]
	call set_flash_number
	lea rsi, [rip + hud_polygon_shape]
	lea rdx, [rip + aBeginfill]
	push 2
	pop r8
	mov rdi, rbx
	mov rcx, r12
	mov qword ptr [rbp - 48], rbx
	call invoke_flash_method
	lea eax, [r14 + 1]
	mov qword ptr [rbp - 64], r14
	xor r14d, r14d
	xor ebx, ebx
	mov dword ptr [rbp - 52], eax
.L20c5e2:
	cmp dword ptr [rbp - 52], ebx
	je .L20c64f
	lea r12d, [r14 + r14]
	lea r13, [rbp - 160]
	vcvtss2sd xmm0, xmm15, dword ptr [r15 + 4*r12]
	mov rdi, r13
	call set_flash_number
	vcvtss2sd xmm0, xmm15, dword ptr [r15 + 4*r12 + 4]
	lea rdi, [rbp - 112]
	call set_flash_number
	mov rdi, qword ptr [rbp - 48]
	test ebx, ebx
	lea rdx, [rip + aLineto]
	lea rax, [rip + aMoveto]
	lea rsi, [rip + hud_polygon_shape]
	mov rcx, r13
	cmove rdx, rax
	push 2
	pop r8
	call invoke_flash_method
	inc r14d
	cmp r14d, dword ptr [rbp - 64]
	mov eax, 0
	cmove r14d, eax
	inc ebx
	jmp .L20c5e2
.L20c64f:
	mov rdi, qword ptr [rbp - 48]
	lea rsi, [rip + hud_polygon_shape]
	lea rdx, [rip + aEndfill]
	xor ecx, ecx
	xor r8d, r8d
	call invoke_flash_method
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size fill_hud_polygon, . - fill_hud_polygon
.endif

// Formats a value with one decimal below about ten, plus a unit.
.ifndef FROM_C_format_hud_number
	.section .text.format_hud_number,"ax",@progbits
	.globl format_hud_number
	.type format_hud_number,@function
format_hud_number:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rsi
	vmovss dword ptr [rbp - 20], xmm0
	mov r14, rdi
	call absolute_value_drone
	vmovss xmm1, dword ptr [rip + hud_int_240134]
	vmovss xmm3, dword ptr [rbp - 20]
	vbroadcastss xmm4, dword ptr [rip + int_24022c]
	vbroadcastss xmm2, dword ptr [rip + int_240138]
	xor edx, edx
	vucomiss xmm1, xmm0
	vxorps xmm0, xmm0, xmm0
	vcmpltss xmm0, xmm3, xmm0
	vblendvps xmm0, xmm2, xmm4, xmm0
	seta al
	ja .L20c6d4
	vaddss xmm0, xmm3, xmm0
	jmp .L20c6dd
.L20c6d4:
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xb9,0x05,0x3b,0x36,0x03,0x00
.else
	.byte 0xc4,0xe2,0x61,0xb9,0x05,0x44,0x36,0x03,0x00
.endif
.L20c6dd:
	vcvttss2si esi, xmm0
	mov dl, al
	mov rdi, r14
	call format_fixed_point
	mov rdi, rax
	mov rsi, rbx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp append_string
	.size format_hud_number, . - format_hud_number
.endif

// Unsure: draws two shaped markers and a rotated text element.
.ifndef FROM_C_draw_attitude_tape
	.section .text.draw_attitude_tape,"ax",@progbits
	.globl draw_attitude_tape
	.type draw_attitude_tape,@function
draw_attitude_tape:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 160
	vmulss xmm5, xmm3, dword ptr [rip + int_240afc]
	vmovss dword ptr [rsp + 12], xmm2
	vaddss xmm2, xmm0, xmm2
	vaddss xmm6, xmm1, xmm3
	vsubss xmm8, xmm1, xmm4
	vmovaps xmmword ptr [rsp + 48], xmm1
	vmovaps xmmword ptr [rsp + 32], xmm0
	mov r12d, esi
	mov r15, rdi
	xor r14d, r14d
	lea r13, [rsp + 96]
	mov dword ptr [rsp + 20], ecx
	mov qword ptr [rsp + 24], rdx
	vmovss dword ptr [rsp + 16], xmm3
	vmovss dword ptr [rsp + 8], xmm4
	vaddss xmm7, xmm0, xmm5
	vaddss xmm9, xmm2, xmm5
	vsubss xmm5, xmm6, xmm4
	vinsertps xmm2, xmm2, xmm5, 16
	vinsertps xmm1, xmm7, xmm1, 16
	vinsertps xmm2, xmm2, xmm0, 32
	vinsertps xmm0, xmm1, xmm9, 32
	vinsertps xmm2, xmm2, xmm6, 48
	vinsertps xmm0, xmm0, xmm8, 48
	vinsertf128 ymm0, ymm0, xmm2, 1
	vmovaps ymmword ptr [rsp + 64], ymm0
	push 4
	pop rbx
.L20c80f:
	cmp r14d, 2
	je .L20c86e
	test r14d, r14d
	mov eax, 0
	push 7
	pop rcx
	cmove eax, ecx
	vmovaps ymm2, ymmword ptr [rsp + 64]
	mov esi, r12d
	mov rdi, r15
	mov rdx, r13
	mov ecx, ebx
	vcvtsi2ss xmm0, xmm15, eax
	mov eax, 919570
	cmove esi, eax
	vbroadcastss ymm0, xmm0
	vsubps ymm1, ymm2, ymm0
	vaddps ymm0, ymm2, ymm0
	vblendps ymm0, ymm1, ymm0, 180
	vmovups ymmword ptr [rsp + 96], ymm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	vzeroupper
	call fill_hud_polygon
	inc r14d
	jmp .L20c80f
.L20c86e:
	vmovss xmm2, dword ptr [rsp + 8]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm2, xmm0
	jbe .L20c89e
	vmovss xmm1, dword ptr [rsp + 12]
	vmovaps xmm0, xmm2
	vzeroupper
	call atan2_approx
	vmulss xmm0, xmm0, dword ptr [rip + int_2401f4]
	vmovss xmm2, dword ptr [rsp + 8]
.L20c89e:
	vmovss xmm3, dword ptr [rsp + 12]
	vmovss xmm1, dword ptr [rip + int_240138]
	vmovss xmm4, dword ptr [rsp + 16]
	vmovss dword ptr [rip + hud_attitude_value], xmm0
	mov dword ptr [rsp], 16777215
	vmulss xmm0, xmm3, xmm1
	vaddss xmm0, xmm0, dword ptr [rsp + 32]
	vsubss xmm2, xmm4, xmm2
	vcvttss2si ecx, xmm3
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0xb9,0x05,0x88,0x3e,0x03,0x00
.else
	.byte 0xc4,0xe2,0x59,0xb9,0x05,0x89,0x3e,0x03,0x00
.endif
	vmulss xmm1, xmm2, xmm1
	vaddss xmm1, xmm1, dword ptr [rsp + 48]
	add ecx, -16
	vcvtss2sd xmm0, xmm0, xmm0
	vcvtss2sd xmm1, xmm1, xmm1
	push 1
	pop rdx
	push 16
	pop r9
	mov rsi, qword ptr [rsp + 24]
	mov r8d, dword ptr [rsp + 20]
	mov rdi, r15
	vzeroupper
	call draw_hud_text_element
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_attitude_tape, . - draw_attitude_tape
.endif

// Sets a numeric property of a HUD object.
.ifndef FROM_C_set_hud_number_property
	.section .text.set_hud_number_property,"ax",@progbits
	.globl set_hud_number_property
	.type set_hud_number_property,@function
set_hud_number_property:
	vmovq r8, xmm0
	push 5
	pop rcx
	jmp set_flash_property
	.size set_hud_number_property, . - set_hud_number_property
.endif
