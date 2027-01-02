// The exact code of menu/notifications.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Plays one of the game's interface sounds.
.ifndef FROM_C_play_frontend_sound
	.section .text.play_frontend_sound,"ax",@progbits
	.globl play_frontend_sound
	.type play_frontend_sound,@function
play_frontend_sound:
	vmovss xmm0, dword ptr [rip + int_24057c]
	mov esi, edi
	mov eax, GAME_CODE_2312970
	mov edi, GAME_D12AD40
	mov edx, 3281748840
	xor ecx, ecx
	xor r8d, r8d
	jmp rax
	.size play_frontend_sound, . - play_frontend_sound
.endif

// Shows and logs why an action was refused and plays the error sound.
.ifndef FROM_C_show_refusal_message
	.section .text.show_refusal_message,"ax",@progbits
	.globl show_refusal_message
	.type show_refusal_message,@function
show_refusal_message:
	push 1
	pop rax
.Le0ce6:
	mov ecx, eax
	xchg dword ptr [rip + notifications_int_2d4420], ecx
	test ecx, ecx
	jne .Le0ce6
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lock
	inc dword ptr [rip + refusal_message_count]
	test rdi, rdi
	lea rbx, [rip + data_265828]
	lea rax, [rip + data_2d42ec]
	lea rsi, [rip + byte_2d43dc]
	cmovne rbx, rdi
	mov rdi, rax
	mov rdx, rbx
	call copy_utf8_string
	mov eax, dword ptr [rip + menu_page_number]
	lea rdi, [rip + notifications_data_24f730]
	mov rsi, rbx
	mov dword ptr [rip + int_2d4424], eax
	mov eax, dword ptr [rip + selected_menu_row]
	mov dword ptr [rip + int_2d4428], eax
	mov eax, dword ptr [rip + is_menu_open]
	mov dword ptr [rip + int_2d442c], eax
	xor eax, eax
	lock
	inc dword ptr [rip + refusal_message_count]
	mov dword ptr [rip + notifications_int_2d4420], 0
	call write_log_line
	push 6
	pop rdi
	add rsp, 8
	pop rbx
	pop rbp
	jmp play_ui_sound
	.size show_refusal_message, . - show_refusal_message
.endif

// Plays a menu sound now or queues it for the next frame.
.ifndef FROM_C_play_ui_sound
	.section .text.play_ui_sound,"ax",@progbits
	.globl play_ui_sound
	.type play_ui_sound,@function
play_ui_sound:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov eax, dword ptr [rip + is_menu_open]
	mov ebx, edi
	cmp edi, 1
	je .Le1194
	test eax, eax
	je .Le11e8
.Le1194:
	call get_active_theme_id
	cmp eax, 16
	jne .Le11e8
	push 1
	pop rcx
	lock
	xadd dword ptr [rip + notifications_int_2d4434], ecx
	inc ecx
	mov eax, ecx
	cmp ebx, 2
	jne .Le11b8
	mov eax, dword ptr [rip + selected_menu_row]
.Le11b8:
	mov edx, dword ptr [rip + menu_frame_counter]
	shl ecx, 5
	shl eax, 4
	movzx ecx, cl
	and eax, 16
	shl edx, 8
	or ecx, edx
	lea rdx, [rip + notifications_data_266558]
	or eax, ecx
	mov ecx, ebx
	movzx ecx, byte ptr [rcx + rdx]
	or ecx, eax
	mov dword ptr [rip + int_2d4438], ecx
	jmp .Le122b
.Le11e8:
	xor edx, edx
	lea rax, [rip + data_2d39e0]
.Le11f1:
	cmp rdx, 4
	je .Le1232
	cmp dword ptr [rax + 4*rdx], 0
	lea rcx, [rdx + 1]
	mov rdx, rcx
	jne .Le11f1
	mov edx, ebx
	lea rsi, [rip + notifications_data_266560]
	mov edx, dword ptr [rsi + 4*rdx]
	mov dword ptr [rax + 4*rcx - 4], edx
	lea rdx, [rip + data_2d39f0]
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, dword ptr [rip + notifications_int_2d443c]
	mov dword ptr [rdx + 4*rcx - 4], eax
.Le122b:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Le1232:
	mov eax, ebx
	lea rcx, [rip + notifications_data_266560]
	mov edi, dword ptr [rcx + 4*rax]
	add rsp, 8
	pop rbx
	pop rbp
	jmp play_frontend_sound
	.size play_ui_sound, . - play_ui_sound
.endif

// Shows one or two converted lines of text through a game display call.
.ifndef FROM_C_show_two_line_text
	.section .text.show_two_line_text,"ax",@progbits
	.globl show_two_line_text
	.type show_two_line_text,@function
show_two_line_text:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp dword ptr [rip + is_game_input_blocked], 0
	mov rbx, rsi
	mov rsi, rdi
	je .L102c5c
	mov eax, dword ptr [rip + phone_browser_state]
	cmp eax, 2
	jne .L102c66
.L102c5c:
	cmp byte ptr [GAME_E465FC8], 0
	je .L102c6a
.L102c66:
	xor eax, eax
	jmp .L102ce7
.L102c6a:
	lea r14, [rip + notifications_data_2e3340]
	movabs rax, -4294967296
	mov rdi, r14
	mov qword ptr [rip + notifications_long_2e33e0], rax
	call convert_utf8_to_wide
	mov qword ptr [rip + notifications_long_2e33e8], r14
	and qword ptr [rip + notifications_long_2e33f0], 0
	test rbx, rbx
	je .L102cb2
	lea r14, [rip + notifications_data_2e3390]
	mov rsi, rbx
	mov rdi, r14
	call convert_utf8_to_wide
	jmp .L102cb5
.L102cb2:
	xor r14d, r14d
.L102cb5:
	vmovaps xmm0, xmmword ptr [rip + notifications_block_2416e0]
	lea rdi, [rip + notifications_long_2e33e0]
	mov eax, GAME_CODE_7355D20
	mov qword ptr [rip + notifications_long_2e33f8], r14
	vmovups xmmword ptr [rip + notifications_block_2e3400], xmm0
	call rax
	xor eax, eax
	cmp dword ptr [GAME_C7757FC], 0
	sete al
.L102ce7:
	pop rbx
	pop r14
	pop rbp
	ret
	.size show_two_line_text, . - show_two_line_text
.endif

// Adds or finds a message in the 16 entry feed with the player's name.
.ifndef FROM_C_add_online_feed_message
	.section .text.add_online_feed_message,"ax",@progbits
	.globl add_online_feed_message
	.type add_online_feed_message,@function
add_online_feed_message:
	movzx r8d, byte ptr [rip + online_feed_status]
	xor r10d, r10d
	lea rax, [rip + online_feed_state]
	imul r9, r8, 28
.L11f9c2:
	cmp r9, r10
	je .L11f9e5
	cmp byte ptr [r10 + rax], dil
	jne .L11f9df
	cmp byte ptr [r10 + rax + 1], sil
	jne .L11f9df
	cmp byte ptr [r10 + rax + 2], dl
	je .L11fa81
.L11f9df:
	add r10, 28
	jmp .L11f9c2
.L11f9e5:
	cmp r8b, 16
	jne .L11fa28
	xor r8d, r8d
.L11f9ee:
	cmp r8, 420
	je .L11fa18
	vmovups xmm0, xmmword ptr [r8 + rax + 28]
	vmovups xmm1, xmmword ptr [r8 + rax + 40]
	vmovups xmmword ptr [r8 + rax + 12], xmm1
	vmovups xmmword ptr [r8 + rax], xmm0
	add r8, 28
	jmp .L11f9ee
.L11fa18:
	mov r8b, byte ptr [rip + online_feed_status]
	inc dword ptr [rip + notifications_int_2ea868]
	dec r8b
.L11fa28:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea r9d, [r8 + 1]
	movzx r8d, r8b
	vxorps xmm0, xmm0, xmm0
	imul r8, r8, 28
	mov byte ptr [rip + online_feed_status], r9b
	lea rbx, [r8 + rax + 4]
	vmovups xmmword ptr [rbx - 4], xmm0
	vmovups xmmword ptr [rbx + 8], xmm0
	mov byte ptr [rbx - 4], dil
	mov byte ptr [rbx - 3], sil
	mov byte ptr [rbx - 2], dl
	test rcx, rcx
	jne .L11fa70
	movzx edi, sil
	call find_player_name_by_id
	mov rcx, rax
.L11fa70:
	mov rdi, rbx
	mov rsi, rcx
	add rsp, 8
	pop rbx
	pop rbp
	.byte 0xe9,0x01,0x00,0x00,0x00
.L11fa81:
	ret
	.globl inside_11fa82
inside_11fa82:
	xor eax, eax
	push 45
	pop rcx
.L11fa87:
	test rsi, rsi
	je .L11faaa
	mov dl, byte ptr [rsi + rax]
	test dl, dl
	je .L11faaa
	cmp rax, 22
	ja .L11faaa
	cmp dl, 126
	movzx edx, dl
	cmove edx, ecx
	mov byte ptr [rdi + rax], dl
	inc rax
	jmp .L11fa87
.L11faaa:
	mov byte ptr [rdi + rax], 0
	ret
	.size add_online_feed_message, . - add_online_feed_message
.endif

// Removes one feed message and shifts the rest.
.ifndef FROM_C_remove_feed_message
	.section .text.remove_feed_message,"ax",@progbits
	.globl remove_feed_message
	.type remove_feed_message,@function
remove_feed_message:
	movsxd rax, edi
	lea rcx, [rip + online_feed_state]
	imul rdx, rax, 28
	add rcx, rdx
.L11fb1b:
	movzx edx, byte ptr [rip + online_feed_status]
	inc rax
	cmp rax, rdx
	jge .L11fb43
	vmovups xmm0, xmmword ptr [rcx + 28]
	vmovups xmm1, xmmword ptr [rcx + 40]
	vmovups xmmword ptr [rcx + 12], xmm1
	vmovups xmmword ptr [rcx], xmm0
	add rcx, 28
	jmp .L11fb1b
.L11fb43:
	dec dl
	mov byte ptr [rip + online_feed_status], dl
	ret
	.size remove_feed_message, . - remove_feed_message
.endif

// Builds a feed line with a color code around the player name.
.ifndef FROM_C_format_feed_message_text
	.section .text.format_feed_message_text,"ax",@progbits
	.globl format_feed_message_text
	.type format_feed_message_text,@function
format_feed_message_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, rdx
	lea rax, [rcx + 16]
	xor r15d, r15d
	lea r13, [rip + notifications_data_2245b0]
	mov r8d, 255
	xor r9d, r9d
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [rbp - 48], rdi
	mov qword ptr [rbp - 64], rdx
.L11fb83:
	test rcx, rcx
	je .L11fc57
	cmp r9, 64
	jae .L11fc57
	imul rdx, r9, 48
	mov r10b, byte ptr [rax + rdx]
	cmp r10b, byte ptr [r14 + 1]
	jne .L11fc4f
	add rdx, rax
	movzx r10d, byte ptr [rdx + 5]
	movzx r11d, byte ptr [rdx + 6]
	movzx r15d, byte ptr [rdx + 7]
	mov r12d, r11d
	mov ebx, r10d
	shl ebx, 16
	shl r12d, 8
	or r12d, ebx
	lea edx, [r15 + r12 - 1]
	cmp edx, 16777213
	ja .L11fc2f
	xor r12d, r12d
	xor ebx, ebx
	push -1
	pop rdx
.L11fbdf:
	cmp rbx, 7
	je .L11fc34
	mov edi, dword ptr [r13]
	mov eax, r10d
	mov r14d, r11d
	mov esi, edi
	shr esi, 16
	sub eax, esi
	mov esi, edi
	and edi, r8d
	shr esi, 8
	imul eax, eax
	and esi, r8d
	sub r14d, esi
	mov esi, r15d
	sub esi, edi
	imul r14d, r14d
	imul esi, esi
	lea esi, [rsi + 2*rsi]
	lea eax, [rsi + 2*rax]
	lea eax, [rax + 4*r14]
	cmp eax, edx
	cmovb edx, eax
	cmovb r12d, ebx
	inc rbx
	add r13, 16
	jmp .L11fbdf
.L11fc2f:
	xor r15d, r15d
	jmp .L11fc4f
.L11fc34:
	mov edx, r12d
	lea r13, [rip + notifications_data_2245b0]
	mov r14, qword ptr [rbp - 64]
	lea rax, [rcx + 16]
	shl rdx, 4
	mov r15, qword ptr [rdx + r13 + 8]
.L11fc4f:
	inc r9
	jmp .L11fb83
.L11fc57:
	test r15, r15
	je .L11fcc1
	mov rbx, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [rip + aColor]
	mov rsi, rbx
	call append_text_bounded
	mov rdi, rax
	mov rsi, rbx
	mov rdx, r15
	call append_text_bounded
	lea rdx, [rip + data_246b87]
	mov rdi, rax
	mov rsi, rbx
	call append_text_bounded
	cmp byte ptr [r14 + 4], 0
	lea rcx, [r14 + 4]
	lea rdx, [rip + data_25e0d0]
	mov rdi, rax
	mov rsi, rbx
	cmovne rdx, rcx
	call append_text_bounded
	lea rdx, [rip + data_246a4e]
	mov rdi, rax
	mov rsi, rbx
	jmp .L11fcdd
.L11fcc1:
	cmp byte ptr [r14 + 4], 0
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	lea rax, [r14 + 4]
	lea rdx, [rip + data_25e0d0]
	cmovne rdx, rax
.L11fcdd:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp append_text_bounded
	.size format_feed_message_text, . - format_feed_message_text
.endif

// Formats a message and shows it.
.ifndef FROM_C_notify_formatted
	.section .text.notify_formatted,"ax",@progbits
	.globl notify_formatted
	.type notify_formatted,@function
notify_formatted:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 440
	mov r10, rdi
	lea rdi, [rbp - 208]
	mov qword ptr [rdi + 8], rsi
	mov qword ptr [rdi + 16], rdx
	mov qword ptr [rdi + 24], rcx
	mov qword ptr [rdi + 32], r8
	mov qword ptr [rdi + 40], r9
	test al, al
	je .L1582eb
	vmovaps xmmword ptr [rbp - 160], xmm0
	vmovaps xmmword ptr [rbp - 144], xmm1
	vmovaps xmmword ptr [rbp - 128], xmm2
	vmovaps xmmword ptr [rbp - 112], xmm3
	vmovaps xmmword ptr [rbp - 96], xmm4
	vmovaps xmmword ptr [rbp - 80], xmm5
	vmovaps xmmword ptr [rbp - 64], xmm6
	vmovaps xmmword ptr [rbp - 48], xmm7
.L1582eb:
	lea rcx, [rbp - 32]
	movabs rdx, 206158430216
	lea rbx, [rbp - 448]
	lea rax, [rbp + 16]
	lea rsi, [rbp - 209]
	mov qword ptr [rcx + 16], rdi
	mov qword ptr [rcx], rdx
	mov rdi, rbx
	mov rdx, r10
	mov qword ptr [rcx + 8], rax
	call format_string_args
	mov rdi, rbx
	mov byte ptr [rax], 0
	call show_refusal_message
	add rsp, 440
	pop rbx
	pop rbp
	ret
	.size notify_formatted, . - notify_formatted
.endif

// Sets up a short synthesized tone with six partials.
.ifndef FROM_C_start_tone_voice
	.section .text.start_tone_voice,"ax",@progbits
	.globl start_tone_voice
	.type start_tone_voice,@function
start_tone_voice:
	vcvtsi2ss xmm0, xmm15, edi
	mov eax, dword ptr [rip + notifications_int_3024a4]
	imul esi, esi, 48
	vmovss xmm3, dword ptr [rip + int_240758]
	vmovss xmm4, dword ptr [rip + int_240ac4]
	vmovss xmm5, dword ptr [rip + int_23fd10]
	imul edx, edx, -48
	lea r8, [rip + tone_voice_slots]
	lea rdi, [rip + notifications_data_244578]
	lea r9d, [rax + 1]
	and eax, 3
	mov dword ptr [rip + notifications_int_3024a4], r9d
	imul r9, rax, 104
	vcvtsi2ss xmm1, xmm15, ecx
	vcvtsi2ss xmm2, xmm15, esi
	xor ecx, ecx
	mov dword ptr [r9 + r8], edx
	mov dword ptr [r9 + r8 + 4], esi
	lea rax, [r8 + r9]
	lea rdx, [rip + notifications_data_2c1320]
	lea rsi, [rip + notifications_data_2c1340]
	xor r8d, r8d
.L1c7991:
	cmp r8, 6
	je .L1c79eb
	vmulss xmm6, xmm0, dword ptr [rcx + rdx]
	and dword ptr [rax + rcx + 8], 0
	xor r9d, r9d
	cmp r8, 4
	setb r10b
	vdivss xmm6, xmm6, xmm3
	vmovss dword ptr [rax + rcx + 32], xmm6
	vmulss xmm6, xmm1, dword ptr [rcx + rsi]
	vmovss dword ptr [rax + rcx + 56], xmm6
	vmovaps xmm6, xmm4
	cmp r8, 2
	jb .L1c79d4
	mov r9b, r10b
	vmovss xmm6, dword ptr [rdi + 4*r9]
.L1c79d4:
	vdivss xmm6, xmm6, xmm2
	inc r8
	vsubss xmm6, xmm5, xmm6
	vmovss dword ptr [rax + rcx + 80], xmm6
	add rcx, 4
	jmp .L1c7991
.L1c79eb:
	ret
	.size start_tone_voice, . - start_tone_voice
.endif

// Builds a message starting with Leonida and shows it.
.ifndef FROM_C_show_leonida_message
	.section .text.show_leonida_message,"ax",@progbits
	.globl show_leonida_message
	.type show_leonida_message,@function
show_leonida_message:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15, rdi
	lea rdi, [rip + aLeonida_0]
	mov ebx, edx
	mov r14, rsi
	call translate_text
	lea rdi, [rip + notifications_data_303450]
	lea rsi, [rip + notifications_data_303548]
	mov rdx, rax
	call copy_utf8_string
	mov rdi, r15
	mov r12, rax
	call translate_text
	lea r15, [rip + notifications_data_303520]
	mov rdi, r12
	mov rdx, rax
	mov rsi, r15
	call expand_button_names_to_icons
	mov rdi, r14
	mov r12, rax
	call translate_text
	mov rdi, r12
	mov rsi, r15
	mov rdx, rax
	call copy_utf8_string
	test ebx, ebx
	js .L1cd8bb
	mov r14, rax
	mov eax, ebx
	lea rcx, [rip + pointer_23a100]
	mov rdi, qword ptr [rcx + 8*rax]
	call translate_text
	lea rsi, [rip + menu_message_text]
	mov rdi, r14
	mov rdx, rax
	call expand_button_names_to_icons
.L1cd8bb:
	lea rdi, [rip + notifications_data_303450]
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp set_game_text_translated
	.size show_leonida_message, . - show_leonida_message
.endif

// Unsure: calls an event helper if a pending flag is set.
.ifndef FROM_C_play_pending_sound_event
	.section .text.play_pending_sound_event,"ax",@progbits
	.globl play_pending_sound_event
	.type play_pending_sound_event,@function
play_pending_sound_event:
	cmp dword ptr [rip + notifications_int_2cb894], 0
	jne play_ui_sound
	ret
	.size play_pending_sound_event, . - play_pending_sound_event
.endif
