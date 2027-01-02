// The exact code of menu/phone_browser.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Finds the in-game phone's screen and draws the menu's content into it.
.ifndef FROM_C_draw_phone_browser_overlay
	.section .text.draw_phone_browser_overlay,"ax",@progbits
	.globl draw_phone_browser_overlay
	.type draw_phone_browser_overlay,@function
draw_phone_browser_overlay:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2600
	movabs rax, 627065227264
	cmp qword ptr [rax], 0
	je .Ld4a37
	mov ebx, 16640
	add rbx, qword ptr [rax]
	jmp .Ld4a39
.Ld4a37:
	xor ebx, ebx
.Ld4a39:
	mov r14, qword ptr [rdi + 192]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Ld753c
	mov rax, qword ptr [r14 + 24]
	test rbx, rbx
	je .Ld753c
	test rax, rax
	je .Ld753c
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rbp - 56], rbx
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + phone_browser_int_31d6c0], eax
	mov qword ptr [rbp - 112], r14
	mov rax, qword ptr [r14 + 88]
	mov rdx, qword ptr [rip + browser_view_shared_block]
	and qword ptr [rdx], 0
	and dword ptr [rdx + 392], 0
	lea rcx, [rdx + 392]
	mov qword ptr [rbp - 72], rdx
	mov qword ptr [rbp - 64], rcx
	lea rcx, [rdx + 400]
	mov qword ptr [rbp - 104], rcx
	mov ecx, 4294967295
	mov qword ptr [rdx + 400], rcx
	mov qword ptr [rbp - 2640], rax
	push 1
	pop r8
	push 64
	pop rax
	xor r13d, r13d
	xor edi, edi
	mov qword ptr [rbp - 184], rax
.Ld4ad4:
	test r13d, r13d
	jne .Ld4d43
	test r8d, r8d
	je .Ld4d43
	cmp edi, 2999
	ja .Ld4d43
	movsxd rax, r8d
	mov dword ptr [rbp - 160], edi
	dec r8d
	lea rsi, [rbp - 192]
	mov rdi, qword ptr [rbp + 8*rax - 2648]
	mov dword ptr [rbp - 96], r8d
	mov qword ptr [rbp - 208], rdi
	call read_game_text_line
	cmp eax, 64
	push 64
	pop r12
	mov rbx, qword ptr [rbp - 192]
	cmovb r12d, eax
	mov dword ptr [rbp - 176], eax
	mov r14, rbx
.Ld4b38:
	sub r12, 1
	jb .Ld4c99
	mov r13, qword ptr [r14]
	mov rax, qword ptr [rbp - 64]
	cmp dword ptr [rax], 47
	jg .Ld4c90
	mov rdi, r13
	lea rsi, [rbp - 1456]
	call read_game_text_line
	cmp eax, 3
	jne .Ld4c90
	mov rax, qword ptr [rbp - 1456]
	mov r15, qword ptr [rax]
	mov rax, qword ptr [rax + 16]
	mov rdi, r15
	mov qword ptr [rbp - 144], rax
	call is_valid_pointer
	test eax, eax
	je .Ld4c90
	mov rax, qword ptr [r15]
	cmp rax, GAME_A7E1258
	je .Ld4c90
	mov rdi, qword ptr [rbp - 144]
	lea rsi, [rbp - 432]
	call read_game_text_line
	cmp eax, 2
	jne .Ld4c90
	movzx eax, word ptr [r15 + 106]
	mov rdi, r13
	lea rsi, [rbp - 1456]
	call read_game_text_line
	test eax, eax
	je .Ld4c90
	mov rax, qword ptr [rbp - 1456]
	mov r15, qword ptr [rax]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Ld4bf2
	mov r15, qword ptr [r15 + 72]
	jmp .Ld4bf5
.Ld4bf2:
	xor r15d, r15d
.Ld4bf5:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Ld4c4a
	mov eax, r15d
	and eax, 4095
	cmp rax, 48
	jb .Ld4c4a
	mov qword ptr [rbp - 144], rax
	and r15, -4096
	mov r15, qword ptr [r15 + 32]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Ld4c4a
	mov rax, qword ptr [rbp - 144]
	xor edx, edx
	mov cx, 72
	add eax, -48
	div cx
	movzx eax, ax
	mov r15, qword ptr [r15 + 8*rax + 40]
	jmp .Ld4c4d
.Ld4c4a:
	xor r15d, r15d
.Ld4c4d:
	mov rdi, r15
	call is_valid_pointer
	mov rdx, qword ptr [rbp - 104]
	mov rcx, rdx
	test eax, eax
	je .Ld4c6f
	movzx eax, word ptr [r15 + 10]
	mov rcx, qword ptr [rbp - 64]
	test al, 1
	cmove rcx, rdx
.Ld4c6f:
	mov eax, dword ptr [rcx]
	mov rdx, qword ptr [rbp - 72]
	mov dword ptr [rdx + 400], eax
	movsxd rax, dword ptr [rdx + 392]
	lea ecx, [rax + 1]
	mov dword ptr [rdx + 392], ecx
	mov qword ptr [rdx + 8*rax + 8], r13
.Ld4c90:
	add r14, 16
	jmp .Ld4b38
.Ld4c99:
	mov rax, qword ptr [rbp - 64]
	mov r15, qword ptr [rbp - 208]
	mov r13d, dword ptr [rax]
	test r13d, r13d
	je .Ld4cf3
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rax], r15
	push 1
	pop r14
.Ld4cb7:
	cmp r14d, 32
	je .Ld4cf3
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Ld4cf3
	mov rax, qword ptr [r15]
	cmp rax, GAME_A7E1AD8
	je .Ld4cf3
	movzx eax, word ptr [r15 + 106]
	bt eax, 14
	jae .Ld4ce8
	mov r15, qword ptr [r15 + 56]
	inc r14d
	jmp .Ld4cb7
.Ld4ce8:
	mov rax, qword ptr [rbp - 72]
	mov dword ptr [rax + 404], r14d
.Ld4cf3:
	mov edi, dword ptr [rbp - 160]
	mov eax, dword ptr [rbp - 176]
	mov r8d, dword ptr [rbp - 96]
	xor ecx, ecx
	inc edi
.Ld4d07:
	cmp rcx, rax
	jae .Ld4ad4
	cmp r8d, 127
	jg .Ld4ad4
	mov rdx, qword ptr [rbx]
	mov rdx, qword ptr [rdx]
	cmp rdx, GAME_A7E1258
	jne .Ld4d3a
	mov rdx, qword ptr [rbx]
	movsxd rsi, r8d
	inc r8d
	mov qword ptr [rbp + 8*rsi - 2640], rdx
.Ld4d3a:
	inc rcx
	add rbx, 16
	jmp .Ld4d07
.Ld4d43:
	mov eax, r13d
	lea r12, [rbp - 272]
	xor r14d, r14d
	sar eax, 31
	andn ebx, eax, r13d
.Ld4d58:
	cmp rbx, r14
	je .Ld4d77
	mov rax, qword ptr [rbp - 72]
	mov rsi, r12
	mov rdi, qword ptr [rax + 8*r14 + 8]
	call read_text_line_metrics
	test eax, eax
	jne .Ld4d8a
	inc r14
	jmp .Ld4d58
.Ld4d77:
	mov qword ptr [rbp - 216], 0
	mov r15b, 1
	jmp .Ld51ef
.Ld4d8a:
	push 2
	pop r15
	mov rax, qword ptr [rbp - 72]
	xor ebx, ebx
	mov r12, qword ptr [rax]
.Ld4d97:
	cmp rbx, 256
	je .Ld4dcb
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .Ld4dcb
	mov rax, qword ptr [r12]
	cmp rax, GAME_A7E1AD8
	je .Ld4dcb
	mov qword ptr [rbp + rbx - 1456], r12
	add rbx, 8
	mov r12, qword ptr [r12 + 56]
	jmp .Ld4d97
.Ld4dcb:
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovsd xmm6, qword ptr [rip + block_242250]
	vbroadcastss xmm5, dword ptr [rip + int_23fd10]
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rbp - 216], r15
	vxorpd xmm0, xmm0, xmm0
	mov r15b, 1
	lea r12, [rbp - 432]
	vmovapd xmmword ptr [rbp - 144], xmm0
	vmovups xmmword ptr [rax + 440], xmm1
	vmovlps qword ptr [rax + 456], xmm1
.Ld4e15:
	test rbx, rbx
	je .Ld4f2c
	mov rdi, qword ptr [rbp + rbx - 1464]
	mov rsi, r12
	vmovaps xmmword ptr [rbp - 96], xmm1
	vmovapd xmmword ptr [rbp - 160], xmm6
	call read_text_line_metrics
	test eax, eax
	je .Ld51e1
	vmovsd xmm0, qword ptr [rbp - 420]
	vmovaps xmm4, xmmword ptr [rbp - 160]
	vmovsd xmm1, qword ptr [rbp - 432]
	vbroadcastss xmm8, dword ptr [rbp - 424]
	vmovaps xmm7, xmmword ptr [rbp - 96]
	vbroadcastss xmm2, xmm0
	vmulps xmm5, xmm4, xmm0
	vmovshdup xmm0, xmm0
	vmovshdup xmm6, xmm1
	vmulps xmm3, xmm4, xmm0
	vbroadcastss xmm0, dword ptr [rbp - 412]
	vmulps xmm2, xmm4, xmm2
	vfmadd231ps xmm5, xmm7, xmm1
	vfmadd213ps xmm6, xmm7, xmm3
	vmulps xmm0, xmm4, xmm0
	vfmadd213ps xmm8, xmm7, xmm0
	vbroadcastss xmm0, xmm1
	vmovaps xmm1, xmmword ptr [rbp - 144]
	vfmadd213ps xmm0, xmm7, xmm2
	vaddps xmm1, xmm8, xmm1
	vmovaps xmmword ptr [rbp - 144], xmm1
	test r15b, 1
	je .Ld4f17
	vmovaps xmm3, xmmword ptr [rip + phone_browser_block_241a10]
	vmovddup xmm1, xmm5
	vcmpltps xmm2, xmm3, xmm1
	vcmpltps xmm1, xmm1, xmm3
	vmovsd xmm1, xmm1, xmm2
	vtestps xmm1, xmm1
	je .Ld4f27
	vmovaps xmm2, xmmword ptr [rbp - 144]
	mov rax, qword ptr [rbp - 72]
	vmovss dword ptr [rax + 440], xmm5
	vmovss dword ptr [rax + 444], xmm6
	vshufps xmm1, xmm0, xmm2, 1
	vshufps xmm1, xmm1, xmm2, 98
	vinsertps xmm1, xmm1, xmm5, 96
	vmovups xmmword ptr [rax + 448], xmm1
.Ld4f17:
	xor r15d, r15d
.Ld4f1a:
	add rbx, -8
	vmovaps xmm1, xmm0
	jmp .Ld4e15
.Ld4f27:
	mov r15b, 1
	jmp .Ld4f1a
.Ld4f2c:
	vmovss xmm0, dword ptr [rbp - 264]
	mov rax, qword ptr [rbp - 72]
	mov rdx, r14
	neg rdx
	add rax, 16
	mov qword ptr [rbp - 280], rax
	vmovaps xmmword ptr [rbp - 320], xmm0
	vmovss xmm0, dword ptr [rbp - 252]
	vmovaps xmmword ptr [rbp - 208], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 240], xmm0
	push 1
	pop rax
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 120], eax
	mov rax, r14
	vmovapd xmmword ptr [rbp - 96], xmm5
	mov qword ptr [rbp - 248], rdx
	vmovaps xmmword ptr [rbp - 304], xmm0
	vmovaps xmmword ptr [rbp - 176], xmm0
.Ld4f96:
	mov rcx, qword ptr [rbp - 280]
	mov r12, rax
	xor ebx, ebx
	lea r15d, [rdx + r12]
	lea rax, [rcx + 8*r12]
	mov qword ptr [rbp - 160], rax
.Ld4fb1:
	lea eax, [r12 + rbx + 1]
	cmp r13d, eax
	jle .Ld512f
	mov rax, qword ptr [rbp - 160]
	lea rsi, [rbp - 1456]
	mov rdi, qword ptr [rax + 8*rbx]
	call read_text_line_metrics
	test eax, eax
	je .Ld5009
	vmovss xmm0, dword ptr [rbp - 1436]
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vsubss xmm0, xmm0, dword ptr [rbp - 208]
	vandps xmm0, xmm0, xmm1
	vucomiss xmm2, xmm0
	ja .Ld50a6
.Ld5009:
	mov rax, qword ptr [rbp - 160]
	lea rsi, [rbp - 1456]
	mov rdi, qword ptr [rax + 8*rbx]
	call read_text_line_metrics
	vmovaps xmm5, xmmword ptr [rbp - 96]
	lea rcx, [rbx + 1]
	lea edx, [r15 + rbx + 1]
	mov rbx, rcx
	test eax, eax
	je .Ld4fb1
	vmovapd xmm1, xmmword ptr [rbp - 176]
	vxorps xmm0, xmm0, xmm0
	mov rbx, rcx
	vucomisd xmm1, xmm0
	jne .Ld4fb1
	jp .Ld4fb1
	mov rbx, rcx
	cmp edx, dword ptr [rbp - 120]
	jl .Ld4fb1
	vmovss xmm0, dword ptr [rbp - 1436]
	mov rdx, qword ptr [rbp - 248]
	add r12, rcx
	vsubss xmm0, xmm0, dword ptr [rbp - 208]
	mov rax, r12
	vcvtss2sd xmm1, xmm0, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 240]
	vmovaps xmmword ptr [rbp - 176], xmm1
	vmovlhps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 240], xmm0
	jmp .Ld4f96
.Ld50a6:
	vmovapd xmm1, xmmword ptr [rbp - 304]
	vmovaps xmm5, xmmword ptr [rbp - 96]
	mov rdx, qword ptr [rbp - 248]
	vxorps xmm0, xmm0, xmm0
	lea rax, [r12 + rbx + 1]
	lea ecx, [rdx + r12]
	lea ecx, [rbx + rcx + 2]
	mov dword ptr [rbp - 120], ecx
	vucomisd xmm1, xmm0
	jne .Ld4f96
	jp .Ld4f96
	vmovss xmm0, dword ptr [rbp - 1448]
	lea ecx, [rdx + r12]
	vsubss xmm0, xmm0, dword ptr [rbp - 320]
	lea eax, [rbx + rcx + 1]
	lea ecx, [rbx + rcx + 2]
	mov dword ptr [rbp - 120], ecx
	vcvtsi2ss xmm1, xmm15, eax
	lea rax, [r12 + rbx + 1]
	vdivss xmm0, xmm0, xmm1
	vcvtss2sd xmm1, xmm0, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 240]
	vmovaps xmmword ptr [rbp - 304], xmm1
	vmovsd xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 240], xmm0
	jmp .Ld4f96
.Ld512f:
	test r14, r14
	push 4
	pop rax
	mov r8d, dword ptr [rbp - 120]
	mov rdi, qword ptr [rbp - 72]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x35,0xb3,0xde,0x16,0x00
.else
	.byte 0xc5,0xfb,0x12,0x35,0xee,0xe0,0x16,0x00
.endif
	vcvtps2pd xmm1, xmm5
	vxorpd xmm2, xmm2, xmm2
	cmovne r8d, eax
	mov eax, r14d
	xor r15d, r15d
	cdq
	mov dword ptr [rdi + 396], r8d
	idiv r8d
	mov ecx, edx
	mov esi, eax
	mov eax, r13d
	cdq
	idiv r8d
	vcvtps2pd xmm0, qword ptr [rbp - 144]
	vmovaps xmm3, xmmword ptr [rbp - 320]
	vmovapd xmm7, xmmword ptr [rbp - 240]
	vinsertps xmm3, xmm3, dword ptr [rbp - 208], 16
	vcmpneqpd xmm2, xmm7, xmm2
	vcvtps2pd xmm3, xmm3
	vblendvpd xmm2, xmm6, xmm7, xmm2
	vcvtsi2sd xmm4, xmm15, ecx
	vcvtsi2sd xmm5, xmm15, esi
	vunpcklpd xmm4, xmm4, xmm5
	vfnmadd213pd xmm4, xmm2, xmm3
	vmovd xmm3, edx
	vpinsrd xmm3, xmm3, eax, 1
	vcvtdq2pd xmm3, xmm3
	vfmadd213pd xmm3, xmm2, xmm4
	vfmadd213pd xmm3, xmm1, xmm0
	vmovupd xmmword ptr [rdi + 408], xmm3
	vmovupd xmmword ptr [rdi + 424], xmm1
	vmovupd xmmword ptr [rdi + 464], xmm0
	jmp .Ld51ef
.Ld51e1:
	mov r15b, 1
	mov qword ptr [rbp - 216], 0
.Ld51ef:
	mov rax, qword ptr [rbp - 56]
	movabs rcx, 3622387577712036933
	cmp qword ptr [rax + 8], rcx
	mov rcx, qword ptr [rbp - 112]
	jne .Ld5210
	cmp qword ptr [rax + 16], rcx
	sete bl
	jmp .Ld5212
.Ld5210:
	xor ebx, ebx
.Ld5212:
	mov rcx, qword ptr [rbp - 104]
	push -1
	pop r12
	xor r13d, r13d
	lea r14, [rbp - 272]
	mov dword ptr [rbp - 144], r12d
.Ld522b:
	test bl, bl
	je .Ld5287
	mov rax, qword ptr [rbp - 56]
	cmp qword ptr [rax + 1992], 0
	je .Ld5280
	mov rax, qword ptr [rbp - 64]
	movsxd rax, dword ptr [rax]
	cmp r13, rax
	jge .Ld5280
	mov rax, qword ptr [rbp - 72]
	mov rsi, r14
	mov rdi, qword ptr [rax + 8*r13 + 8]
	call read_game_text_line
	test eax, eax
	je .Ld5277
	mov rax, qword ptr [rbp - 272]
	mov rax, qword ptr [rax]
	mov rcx, qword ptr [rbp - 56]
	cmp rax, qword ptr [rcx + 1992]
	cmove r12d, r13d
.Ld5277:
	mov rcx, qword ptr [rbp - 104]
	inc r13
	jmp .Ld522b
.Ld5280:
	mov dword ptr [rbp - 144], r12d
.Ld5287:
	movsxd r9, dword ptr [rcx]
	push 1
	pop rax
	mov rdi, qword ptr [rbp - 112]
	xor edx, edx
	test r15b, r15b
	je .Ld52ab
	mov rsi, qword ptr [rbp - 216]
	mov dword ptr [rbp - 160], 0
	jmp .Ld531d
.Ld52ab:
	mov rsi, qword ptr [rbp - 216]
	test r9d, r9d
	jns .Ld52cc
	xor edx, edx
	cmp dword ptr [rbp - 144], 0
	mov dword ptr [rbp - 160], 0
	js .Ld531d
.Ld52cc:
	mov ecx, dword ptr [rbp - 144]
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + phone_browser_int_3035d0], eax
	mov qword ptr [rip + browser_shown_movie], rdi
	test ecx, ecx
	mov rdx, qword ptr [rbp - 72]
	mov eax, dword ptr [rdx + 392]
	mov dword ptr [rip + browser_scroll_max_value], eax
	mov eax, dword ptr [rdx + 396]
	mov edx, r9d
	cmovns edx, ecx
	mov dword ptr [rip + browser_view_value], eax
	mov dword ptr [rip + browser_scroll_position], edx
	push 2
	pop rax
	mov cl, 1
	mov dword ptr [rbp - 160], ecx
	push 1
	pop rdx
.Ld531d:
	mov r10, qword ptr [rbp - 72]
	add rax, rsi
	lea rax, [rax + 4*r9]
	movsxd r8, dword ptr [r10 + 392]
	movsxd r11, dword ptr [r10 + 404]
	mov rcx, r8
	mov rsi, r11
	shl rcx, 9
	shl rsi, 16
	add rcx, rax
	mov rax, qword ptr [rip + phone_browser_long_31d6e0]
	lea r10, [rsi + rcx + 4]
	cmp rdi, rax
	jne .Ld5364
	lea r13, [rip + phone_browser_long_31d6e0]
	xor r15d, r15d
	jmp .Ld538d
.Ld5364:
	cmp rdi, qword ptr [rip + phone_browser_long_31d6e8]
	lea rcx, [rip + phone_browser_long_31d6e0]
	sete sil
	test rax, rax
	setne al
	or al, sil
	movzx r15d, al
	lea r13, [rcx + 8*r15]
	cmp qword ptr [r13], rdi
	jne .Ld539e
.Ld538d:
	lea rax, [rip + browser_applied_properties]
	cmp r10, qword ptr [rax + 8*r15]
	je .Ld545f
.Ld539e:
	mov r12, qword ptr [rbp - 112]
	lea rax, [rip + browser_applied_properties]
	mov qword ptr [rbp - 104], r11
	mov qword ptr [rbp - 64], r10
	mov qword ptr [rbp - 96], r9
	lea rdi, [rip + aPhoneMovieXHom]
	mov qword ptr [rax + 8*r15], r10
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [r13], r12
	vcvttsd2si esi, qword ptr [rax + 408]
	vmovsd xmm0, qword ptr [rax + 424]
	vcvttss2si r10d, dword ptr [rax + 460]
	mov rcx, qword ptr [rax]
	mov r9d, dword ptr [rax + 396]
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a8]
	mov qword ptr [rbp - 176], rsi
	vcvttsd2si esi, qword ptr [rax + 416]
	vcvttsd2si r11d, xmm0
	vmovss xmm0, dword ptr [rax + 440]
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
	mov qword ptr [rbp - 208], rsi
	vcvttss2si esi, dword ptr [rax + 448]
	vcvttss2si r14d, xmm0
	xor eax, eax
	mov qword ptr [rbp - 120], rsi
	mov rsi, r12
	push r14
	push r10
	push qword ptr [rbp - 120]
	push r11
	push qword ptr [rbp - 208]
	push qword ptr [rbp - 176]
	push qword ptr [rbp - 104]
	push qword ptr [rbp - 96]
	call write_log_line
	mov r10, qword ptr [rbp - 64]
	add rsp, 64
	cmp qword ptr [r13], r12
	jne .Ld54d6
.Ld545f:
	lea rax, [rip + browser_applied_properties]
	cmp r10, qword ptr [rax + 8*r15]
	jne .Ld54d6
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp eax, dword ptr [rip + phone_browser_int_31d6c0]
	jne .Ld54d6
	mov eax, dword ptr [rip + menu_frame_counter]
	mov ecx, 600
	xor edx, edx
	div ecx
	test edx, edx
	jne .Ld54d6
	mov rax, qword ptr [rip + browser_view_shared_block]
	vmovsd xmm0, qword ptr [rip + long_2443d0]
	lea rdi, [rip + aPhoneListScale]
	vmulsd xmm1, xmm0, qword ptr [rax + 424]
	vmulsd xmm0, xmm0, qword ptr [rax + 432]
	vcvttsd2si edx, xmm0
	vmovss xmm0, dword ptr [rax + 456]
	vcvttsd2si esi, xmm1
	xor eax, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_23fc90]
	vcvttss2si ecx, xmm0
	call write_log_line
.Ld54d6:
	mov r14d, dword ptr [rip + phone_browser_state]
	mov rax, qword ptr [rip + browser_shown_movie]
	mov r13, qword ptr [rbp - 56]
	test rax, rax
	sete cl
	cmp qword ptr [rbp - 112], rax
	sete al
	or al, cl
	or bl, al
	cmp bl, 1
	jne .Ld753c
	mov rbx, qword ptr [r13 + 8]
	movabs rax, 3622387577712036933
	cmp rbx, rax
	jne .Ld5526
	lea rdi, [r13 + 72]
	call is_flash_object_valid
	test eax, eax
	jne .Ld58f5
.Ld5526:
	test r14d, r14d
	mov ecx, dword ptr [rbp - 160]
	sete al
	xor cl, 1
	or cl, al
	jne .Ld753c
	mov rax, qword ptr [rbp - 112]
	cmp rax, qword ptr [rip + phone_browser_long_31d700]
	je .Ld753c
	movabs rax, 3550329983674108997
	cmp rbx, rax
	jne .Ld5587
	lea rdi, [r13 + 72]
	call is_flash_object_valid
	test eax, eax
	je .Ld5587
	lea rsi, [r13 + 168]
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov rdi, qword ptr [rbp - 48]
	xor r8d, r8d
	call set_caption_member
.Ld5587:
	lea rdi, [r13 + 24]
	mov ecx, 2504
	xor eax, eax
	mov qword ptr [rbp - 64], rdi
	rep stosb byte ptr es:[rdi], al
	movabs rax, 3622387577712036933
	mov qword ptr [r13 + 8], rax
	mov rax, qword ptr [rbp - 112]
	mov qword ptr [r13 + 16], rax
	and dword ptr [rip + browser_text_overlay_state], 0
	push 24
	pop rbx
.Ld55b8:
	cmp rbx, 1992
	je .Ld55d1
	lea rdi, [r13 + rbx]
	call clear_flash_value
	add rbx, 48
	jmp .Ld55b8
.Ld55d1:
	mov r15, qword ptr [rbp - 48]
	mov qword ptr [rbp - 72], r14
	lea r14, [r13 + 72]
	lea rdx, [rip + aRoot]
	mov eax, GAME_CODE_91DF110
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov rsi, r14
	mov rdi, r15
	call rax
	mov r12, r13
	test al, al
	je .Ld58c8
	lea rbx, [r12 + 168]
	lea rdx, [rip + aFlashDisplaySp]
	mov rdi, r15
	mov rcx, r14
	mov rsi, rbx
	call create_and_add_child
	test eax, eax
	je .Ld58c8
	lea rcx, [r12 + 120]
	lea rdx, [rip + aStage]
	mov rdi, r15
	mov rsi, r14
	call get_flash_member
	lea rsi, [r12 + 216]
	lea rdx, [r12 + 264]
	mov rdi, r15
	mov rcx, rbx
	call create_child_with_graphics
	test eax, eax
	je .Ld58c8
	lea r14, [r12 + 312]
	lea rdx, [rip + aFlashDisplaySp]
	mov rdi, r15
	mov rcx, rbx
	mov rsi, r14
	call create_and_add_child
	test eax, eax
	je .Ld58c8
	lea rsi, [r12 + 360]
	lea rdx, [r12 + 408]
	mov rdi, r15
	mov rcx, r14
	call create_child_with_graphics
	test eax, eax
	je .Ld58c8
	lea rsi, [r12 + 456]
	lea rdx, [rip + aFlashDisplaySp]
	mov rdi, r15
	mov rcx, r14
	mov r13, rsi
	call create_and_add_child
	test eax, eax
	je .Ld58c8
	lea rsi, [r12 + 504]
	lea rdx, [rip + aFlashGeomRecta]
	mov rdi, r15
	xor ecx, ecx
	call create_and_add_child
	test eax, eax
	je .Ld58c8
	lea rsi, [r12 + 552]
	lea rdx, [r12 + 600]
	mov rdi, r15
	mov rcx, r13
	call create_child_with_graphics
	test eax, eax
	je .Ld58c8
	lea rsi, [r12 + 840]
	lea rdx, [rip + aFlashNetUrlreq]
	mov rdi, r15
	xor ecx, ecx
	call create_and_add_child
	test eax, eax
	je .Ld58c8
	lea rsi, [r12 + 2000]
	lea rdx, [rip + aFlashDisplayLo]
	mov rdi, r15
	mov rcx, rbx
	call create_and_add_child
	test eax, eax
	je .Ld58c8
	lea rdx, [rip + aUrl]
	lea r8, [rip + aImg01938065536]
	push 6
	pop rcx
	lea rbx, [r12 + 840]
	mov rdi, r15
	mov rsi, rbx
	call set_caption_member
	lea rdx, [rip + data_25a855]
	push 1
	pop r8
	mov rdi, r15
	lea rsi, [r12 + 2000]
	mov rcx, rbx
	call invoke_flash_method
	lea rax, [r12 + 1176]
	mov r12, qword ptr [rbp - 56]
	xor edx, edx
	mov qword ptr [rbp - 96], rax
.Ld57ab:
	lea rbx, [rdx + 48]
	cmp rbx, 480
	je .Ld57d8
	add rdx, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 64]
	mov rsi, r13
	call create_flash_text_field
	mov rdx, rbx
	test eax, eax
	jne .Ld57ab
	jmp .Ld58c8
.Ld57d8:
	mov rax, qword ptr [rbp - 56]
	xor esi, esi
	lea rbx, [rip + aFlashDisplayLo]
	lea r15, [rax + 1608]
.Ld57ec:
	lea r12, [rsi + 48]
	cmp r12, 432
	je .Ld581b
	mov rdi, qword ptr [rbp - 48]
	add rsi, r15
	mov rdx, rbx
	mov rcx, r13
	call create_and_add_child
	mov rsi, r12
	mov r12, qword ptr [rbp - 56]
	test eax, eax
	jne .Ld57ec
	jmp .Ld58c8
.Ld581b:
	mov r12, qword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 48]
	mov rcx, r14
	lea rsi, [r12 + 648]
	lea rdx, [r12 + 696]
	mov rdi, rbx
	call create_child_with_graphics
	test eax, eax
	je .Ld58c8
	mov rcx, qword ptr [rbp - 64]
	lea rdx, [r12 + 888]
	mov rdi, rbx
	mov rsi, r14
	mov qword ptr [rbp - 208], rdx
	call create_flash_text_field
	test eax, eax
	je .Ld58c8
	lea rsi, [r12 + 744]
	lea rdx, [r12 + 792]
	mov rdi, rbx
	mov rcx, r14
	mov qword ptr [rbp - 104], rsi
	mov qword ptr [rbp - 120], rdx
	call create_child_with_graphics
	test eax, eax
	je .Ld58c8
	lea r15, [r12 + 936]
	mov r12, qword ptr [rbp - 56]
	xor edx, edx
.Ld589d:
	lea rbx, [rdx + 48]
	cmp rbx, 288
	je .Ld7551
	mov rdi, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 64]
	add rdx, r15
	mov rsi, r14
	call create_flash_text_field
	mov rdx, rbx
	test eax, eax
	jne .Ld589d
.Ld58c8:
	and qword ptr [r12 + 8], 0
	mov rsi, qword ptr [rbp - 112]
	lea rdx, [rip + data_25de59]
	mov r13, r12
	mov qword ptr [rip + phone_browser_long_31d700], rsi
.Ld58e3:
	lea rdi, [rip + aPhoneDrawingIn]
	xor eax, eax
	call write_log_line
	mov r14, qword ptr [rbp - 72]
.Ld58f5:
	mov rax, qword ptr [rbp - 112]
	cmp qword ptr [r13 + 16], rax
	jne .Ld753c
	movabs rax, 3622387577712036933
	cmp qword ptr [r13 + 8], rax
	jne .Ld753c
	cmp dword ptr [rip + browser_text_overlay_state], 0
	jne .Ld595e
	movabs rax, -4294967295
	mov qword ptr [rip + browser_text_overlay_state], rax
	or dword ptr [rip + phone_browser_int_31d718], -1
	or dword ptr [rip + phone_browser_int_31d710], -1
	and dword ptr [rip + phone_browser_int_31d724], 0
	and dword ptr [rip + browser_overlay_scroll_position], 0
	movabs rax, 8589934592
	mov qword ptr [rip + phone_browser_long_31d728], rax
.Ld595e:
	cmp qword ptr [r13 + 2048], 843204183
	mov qword ptr [rbp - 72], r14
	je .Ld5b79
	mov ebx, 2056
	mov qword ptr [r13 + 2048], 843204183
.Ld5983:
	cmp rbx, 2441
	jae .Ld599c
	lea rdi, [r13 + rbx]
	call clear_flash_value
	add rbx, 48
	jmp .Ld5983
.Ld599c:
	mov r12, qword ptr [rbp - 48]
	lea rbx, [r13 + 2056]
	lea r14, [r13 + 312]
	lea rdx, [rip + aFlashDisplayLo]
	mov rsi, rbx
	mov rcx, r14
	mov rdi, r12
	call create_and_add_child
	mov r15, r13
	xor r13d, r13d
	test eax, eax
	je .Ld5a74
	lea rsi, [r15 + 2104]
	lea rdx, [rip + aFlashDisplayLo]
	mov rdi, r12
	mov rcx, r14
	call create_and_add_child
	test eax, eax
	je .Ld5a74
	lea rsi, [r15 + 2248]
	lea rdx, [r15 + 2296]
	mov rdi, r12
	mov rcx, r14
	call create_child_with_graphics
	test eax, eax
	je .Ld5a74
	lea rsi, [r15 + 2152]
	lea rdx, [r15 + 2200]
	mov rdi, r12
	mov rcx, r14
	call create_child_with_graphics
	test eax, eax
	je .Ld5a74
	lea r14, [r15 + 168]
	lea rsi, [r15 + 2344]
	lea rdx, [r15 + 2392]
	mov rdi, r12
	mov rcx, r14
	call create_child_with_graphics
	test eax, eax
	je .Ld5a74
	mov rax, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r14
	lea rdx, [rax + 2440]
	lea rcx, [rax + 24]
	call create_flash_text_field
	xor r13d, r13d
	test eax, eax
	setne r13b
.Ld5a74:
	mov rax, qword ptr [rbp - 56]
	mov r15d, 2056
	lea r14, [rip + data_25812e]
	mov dword ptr [rax + 2520], r13d
	push 2
	pop r12
.Ld5a90:
	test r13d, r13d
	je .Ld5ae1
	cmp r15, 2441
	jae .Ld5ae1
	cmp r15, 2200
	je .Ld5adb
	cmp r15, 2296
	je .Ld5adb
	cmp r15, 2392
	je .Ld5adb
	mov r13, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 48]
	mov rdx, r14
	mov ecx, r12d
	xor r8d, r8d
	lea rsi, [r13 + r15]
	call set_caption_member
	mov r13d, dword ptr [r13 + 2520]
.Ld5adb:
	add r15, 48
	jmp .Ld5a90
.Ld5ae1:
	xor r15d, r15d
	lea r14, [rip + data_2476bd]
.Ld5aeb:
	test r13d, r13d
	je .Ld5b21
	cmp r15, 1
	ja .Ld5b21
	vmovsd xmm0, qword ptr [rip + long_242ff8]
	mov rdi, qword ptr [rbp - 48]
	mov rsi, rbx
	mov rdx, r14
	call set_caption_number
	mov rax, qword ptr [rbp - 56]
	inc r15
	add rbx, 48
	mov r13d, dword ptr [rax + 2520]
	jmp .Ld5aeb
.Ld5b21:
	or qword ptr [rip + browser_last_shown_page], -1
	and qword ptr [rip + browser_drawn_page_key], 0
	xor eax, eax
	mov qword ptr [rip + long_2fe5c8], rax
	mov dword ptr [rip + browser_last_cursor_x], 3212836864
	call release_loader_pointer_state
	mov r13, qword ptr [rbp - 56]
	lea rax, [rip + data_25de59]
	lea rsi, [rip + data_25414b]
	lea rdi, [rip + aPhoneEngineFra_0]
	cmp dword ptr [r13 + 2520], 0
	cmove rsi, rax
	xor eax, eax
	call write_log_line
	mov r14, qword ptr [rbp - 72]
.Ld5b79:
	cmp dword ptr [r13 + 2520], 0
	je .Ld5f4e
	cmp r14d, 3
	mov r14, qword ptr [rip + browser_view_shared_block]
	sete bl
	and bl, byte ptr [rbp - 160]
	cmp bl, 1
	jne .Ld5bc5
	mov rdi, qword ptr [r14]
	lea rsi, [rbp - 1456]
	call read_game_text_line
	mov rcx, qword ptr [rbp - 184]
	cmp eax, 64
	cmovb ecx, eax
	mov qword ptr [rbp - 184], rcx
	jmp .Ld5bd0
.Ld5bc5:
	mov qword ptr [rbp - 184], 0
.Ld5bd0:
	movzx eax, bl
	vxorps xmm0, xmm0, xmm0
	xor r15d, r15d
	lea rbx, [rbp - 2640]
	mov dword ptr [rbp - 176], eax
	vmovsd qword ptr [rbp - 64], xmm0
.Ld5bec:
	movsxd rax, dword ptr [r14 + 392]
	cmp r15, rax
	jge .Ld5c2e
	mov rdi, qword ptr [r14 + 8*r15 + 8]
	mov rsi, rbx
	call read_text_line_metrics
	test eax, eax
	je .Ld5c29
	vmovss xmm0, dword ptr [rip + int_23fd88]
	vaddss xmm0, xmm0, dword ptr [rbp - 2620]
	vcvtss2sd xmm0, xmm0, xmm0
	vucomisd xmm0, qword ptr [rbp - 64]
	jbe .Ld5c29
	vmovsd qword ptr [rbp - 64], xmm0
.Ld5c29:
	inc r15
	jmp .Ld5bec
.Ld5c2e:
	vmovsd xmm0, qword ptr [rip + phone_browser_long_243dc8]
	mov rbx, qword ptr [rbp - 1456]
	add r13, 2488
	xor r15d, r15d
	xor r14d, r14d
	vmovsd qword ptr [rbp - 96], xmm0
.Ld5c4f:
	cmp r14, qword ptr [rbp - 184]
	jae .Ld5cf6
	cmp r15d, 4
	jae .Ld5cf6
	mov r12, qword ptr [rbx]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .Ld5cea
	mov rax, qword ptr [r12]
	cmp rax, GAME_A7E1258
	je .Ld5cea
	mov rdi, r12
	lea rsi, [rbp - 2640]
	call read_text_line_metrics
	test eax, eax
	je .Ld5cea
	vmovsd xmm0, qword ptr [rbp - 64]
	vxorps xmm1, xmm1, xmm1
	vucomisd xmm0, xmm1
	jbe .Ld5cea
	vmovss xmm0, dword ptr [rbp - 2620]
	vmovss xmm1, dword ptr [rip + phone_browser_int_240174]
	vucomiss xmm1, xmm0
	jbe .Ld5cea
	vcvtss2sd xmm0, xmm0, xmm0
	vucomisd xmm0, qword ptr [rbp - 64]
	jb .Ld5cea
	test r15d, r15d
	je .Ld5cce
	vmovsd xmm0, qword ptr [rbp - 96]
.Ld5cce:
	mov eax, r15d
	mov rdi, r12
	xor esi, esi
	vmovsd qword ptr [rbp - 96], xmm0
	inc r15d
	mov qword ptr [r13 + 8*rax], r12
	mov eax, GAME_CODE_158C720
	call rax
.Ld5cea:
	inc r14
	add rbx, 16
	jmp .Ld5c4f
.Ld5cf6:
	mov ebx, dword ptr [rbp - 176]
	test ebx, ebx
	jne .Ld5d7d
	xor r15d, r15d
	lea rbx, [rbp - 1456]
.Ld5d0a:
	cmp r15, 4
	je .Ld5d67
	xor r14d, r14d
	xor r12d, r12d
.Ld5d16:
	cmp qword ptr [r13 + 8*r15], 0
	je .Ld5d62
	mov rax, qword ptr [rip + browser_view_shared_block]
	mov rsi, rbx
	mov rdi, qword ptr [rax]
	call read_game_text_line
	mov eax, eax
	cmp r12, rax
	jae .Ld5d62
	cmp r12, 64
	jae .Ld5d62
	mov rax, qword ptr [rbp - 1456]
	mov rdi, qword ptr [r14 + rax]
	cmp rdi, qword ptr [r13 + 8*r15]
	jne .Ld5d59
	push 1
	pop rsi
	mov eax, GAME_CODE_158C720
	call rax
.Ld5d59:
	inc r12
	add r14, 16
	jmp .Ld5d16
.Ld5d62:
	inc r15
	jmp .Ld5d0a
.Ld5d67:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r13], ymm0
	push 4
	pop rax
	mov ebx, dword ptr [rbp - 176]
	mov r15d, eax
.Ld5d7d:
	mov r13, qword ptr [rbp - 56]
	cmp dword ptr [rip + phone_browser_data_31d72c], ebx
	je .Ld5f4a
	mov r12, r15
	mov dword ptr [rip + phone_browser_data_31d72c], ebx
	lea rsi, [r13 + 2344]
	mov r15d, ebx
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov r14, qword ptr [rbp - 48]
	mov r8, r15
	mov rdi, r14
	vzeroupper
	call set_caption_member
	lea rsi, [r13 + 2440]
	mov rdi, r14
	lea rdx, [rip + data_25812e]
	mov r14, rsi
	push 2
	pop rcx
	mov r8, r15
	call set_caption_member
	test ebx, ebx
	je .Ld5f4a
	mov rax, qword ptr [rip + browser_view_shared_block]
	vmovsd xmm1, qword ptr [rbp - 96]
	vxorpd xmm2, xmm2, xmm2
	mov rbx, r14
	vmovsd xmm0, qword ptr [rax + 432]
	vfmadd213sd xmm1, xmm0, qword ptr [rax + 472]
	vcvtss2sd xmm0, xmm15, dword ptr [rax + 460]
	vsubsd xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rax + 456]
	vucomiss xmm2, xmm1
	vcvtss2sd xmm1, xmm1, xmm1
	jne .Ld5e2f
	jp .Ld5e2f
	vmovsd xmm1, qword ptr [rip + long_243370]
.Ld5e2f:
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm2, qword ptr [rip + long_2429e8]
	mov r14, qword ptr [rbp - 48]
	lea rdx, [rip + aPAlignCenterFo_1]
	mov rsi, rbx
	mov rdi, r14
	vaddsd xmm1, xmm0, qword ptr [rip + long_2436e0]
	vmovsd qword ptr [rbp - 96], xmm0
	vmovsd xmm0, qword ptr [rip + phone_browser_long_242be0]
	call set_caption_text_box
	movabs rdx, 627065227264
	mov ecx, 16664
	mov rdi, r14
	mov rsi, rbx
	mov rax, qword ptr [rdx]
	add rcx, qword ptr [rdx]
	lea rdx, [rip + aTextwidth]
	call read_flash_number_member
	vcmpltsd xmm1, xmm0, qword ptr [rip + long_2429e8]
	vmovsd xmm2, qword ptr [rip + long_2434b8]
	vmovsd xmm3, qword ptr [rip + long_243d80]
	lea rbx, [r13 + 2392]
	lea rdx, [rip + data_250b2d]
	mov rdi, r14
	xor ecx, ecx
	xor r8d, r8d
	mov rsi, rbx
	vblendvpd xmm1, xmm2, xmm0, xmm1
	vcmpltsd xmm0, xmm3, xmm0
	vblendvpd xmm0, xmm2, xmm1, xmm0
	vmovapd xmmword ptr [rbp - 176], xmm0
	call invoke_flash_method
	vmovapd xmm2, xmmword ptr [rbp - 176]
	vmovsd xmm4, qword ptr [rip + long_2429d8]
	vmovsd xmm5, qword ptr [rip + long_243c88]
	mov rdi, r14
	mov rsi, rbx
	xor edx, edx
	vmulsd xmm0, xmm2, qword ptr [rip + long_2435c8]
	vaddsd xmm3, xmm2, qword ptr [rip + long_242c98]
	vmovsd xmm2, qword ptr [rbp - 96]
	vaddsd xmm0, xmm0, qword ptr [rip + phone_browser_long_244628]
	vaddsd xmm1, xmm0, qword ptr [rip + long_244560]
	vmovsd xmm0, qword ptr [rip + long_244018]
	call draw_filled_round_rect
	vcvttsd2si esi, qword ptr [rbp - 96]
	vcvttsd2si ecx, qword ptr [rbp - 64]
	lea rdi, [rip + aPhoneOurAppNam]
	mov edx, r12d
	xor eax, eax
	call write_log_line
.Ld5f4a:
	mov r14, qword ptr [rbp - 72]
.Ld5f4e:
	mov rdi, qword ptr [r13 + 1992]
	mov eax, r14d
	and eax, -2
	cmp eax, 2
	jne .Ld5fac
	test rdi, rdi
	jne .Ld5fcf
	mov rax, qword ptr [rip + browser_view_shared_block]
	movsxd rcx, dword ptr [rax + 400]
	test rcx, rcx
	js .Ld5fcf
	mov rdi, qword ptr [rax + 8*rcx + 8]
	lea rsi, [rbp - 272]
	vzeroupper
	call read_game_text_line
	test eax, eax
	je .Ld5fcf
	mov rax, qword ptr [rbp - 272]
	xor esi, esi
	mov rdi, qword ptr [rax]
	mov eax, GAME_CODE_158C720
	mov qword ptr [r13 + 1992], rdi
	call rax
	jmp .Ld5fcf
.Ld5fac:
	test rdi, rdi
	je .Ld5fcf
	cmp dword ptr [rbp - 144], 0
	js .Ld5fc7
	push 1
	pop rsi
	mov eax, GAME_CODE_158C720
	vzeroupper
	call rax
.Ld5fc7:
	and qword ptr [r13 + 1992], 0
.Ld5fcf:
	lea eax, [r14 + 1]
	cmp eax, dword ptr [rip + phone_browser_int_31d724]
	je .Ld6169
	xor r14d, r14d
	cmp dword ptr [rbp - 72], 2
	lea rsi, [r13 + 168]
	lea r13, [rip + data_25812e]
	mov dword ptr [rip + phone_browser_int_31d724], eax
	sete r14b
	xor r8d, r8d
	cmp dword ptr [rbp - 72], 0
	setne r8b
	push 2
	pop r12
	mov rbx, qword ptr [rbp - 48]
	mov rdx, r13
	mov ecx, r12d
	mov qword ptr [rbp - 64], rsi
	mov rdi, rbx
	vzeroupper
	call set_caption_member
	mov rax, qword ptr [rbp - 56]
	xor r15d, r15d
	mov rdi, rbx
	mov rdx, r13
	mov ecx, r12d
	lea rsi, [rax + 216]
	mov rax, qword ptr [rbp - 72]
	dec eax
	test eax, 4294967293
	sete r15b
	mov r8, r15
	call set_caption_member
	mov rax, qword ptr [rbp - 56]
	mov rdi, rbx
	mov rdx, r13
	mov ecx, r12d
	mov r8, r15
	lea rsi, [rax + 2000]
	call set_caption_member
	mov rax, qword ptr [rbp - 56]
	mov rdx, r13
	mov r8, r14
	mov r13, qword ptr [rbp - 56]
	mov r14, qword ptr [rbp - 72]
	mov rdi, rbx
	mov ecx, r12d
	lea rsi, [rax + 312]
	call set_caption_member
	test r14d, r14d
	je .Ld753c
	lea rsi, [r13 + 72]
	lea rdx, [rip + aAddchild]
	push 1
	pop r8
	mov r15, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 64]
	mov rdi, r15
	call invoke_flash_method
	lea rbx, [r13 + 264]
	lea rdx, [rip + data_250b2d]
	mov rdi, r15
	xor ecx, ecx
	xor r8d, r8d
	mov rsi, rbx
	call invoke_flash_method
	cmp r14d, 3
	jne .Ld6111
	vmovsd xmm1, qword ptr [rip + long_244630]
	vmovsd xmm0, qword ptr [rip + long_2446f0]
	mov rdi, r15
	mov rsi, rbx
	mov edx, 16777215
	vmovaps xmm2, xmm1
	vmovaps xmm3, xmm1
	call draw_overlay_circle
	lea r14, [rip + aTileFocused]
	jmp .Ld6118
.Ld6111:
	lea r14, [rip + aTileDrawn]
.Ld6118:
	vmovsd xmm0, qword ptr [rip + long_244618]
	vmovsd xmm1, qword ptr [rip + long_244630]
	vmovsd xmm2, qword ptr [rip + phone_browser_long_244638]
	vmovsd xmm3, qword ptr [rip + long_242c98]
	mov rdi, r15
	mov rsi, rbx
	xor edx, edx
	call draw_overlay_circle
	mov r12, qword ptr [rbp - 72]
	lea rsi, [rip + aChromeDrawn]
	lea rdi, [rip + aPhoneS]
	cmp r12d, 2
	cmovne rsi, r14
	xor eax, eax
	mov r14, r12
	call write_log_line
.Ld6169:
	mov r15, qword ptr [rip + browser_view_shared_block]
	vmovsd xmm2, qword ptr [rip + long_2439f0]
	vmovss xmm3, dword ptr [rip + browser_overlay_scroll_position]
	vmovsd xmm0, qword ptr [r15 + 416]
	vmovsd xmm1, qword ptr [r15 + 432]
	vfmadd213sd xmm2, xmm0, qword ptr [r15 + 408]
	vmovss xmm0, dword ptr [r15 + 448]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xb9,0x15,0xbb,0xe3,0x16,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xb9,0x15,0xf6,0xe5,0x16,0x00
.endif
	vmulss xmm1, xmm0, dword ptr [rip + int_24066c]
	vcvtss2sd xmm1, xmm1, xmm1
	vaddsd xmm1, xmm2, xmm1
	vmovss xmm2, dword ptr [r15 + 440]
	vmulss xmm2, xmm2, dword ptr [rip + int_23fc90]
	vcvtss2sd xmm2, xmm2, xmm2
	vaddsd xmm1, xmm1, xmm2
	vmovss xmm2, dword ptr [r15 + 456]
	vmulss xmm2, xmm2, dword ptr [rip + int_240608]
	vcvtss2sd xmm2, xmm2, xmm2
	vaddsd xmm1, xmm1, xmm2
	vcvtsd2ss xmm1, xmm1, xmm1
	vucomiss xmm3, xmm1
	setp al
	setne cl
	or cl, al
	mov eax, dword ptr [rbp - 160]
	and al, cl
	cmp al, 1
	jne .Ld647c
	mov r14, qword ptr [rbp - 48]
	vcvtss2sd xmm0, xmm0, xmm0
	lea rbx, [r13 + 168]
	lea r13, [rip + data_248a8d]
	vmovss dword ptr [rip + browser_overlay_scroll_position], xmm1
	mov rsi, rbx
	mov rdx, r13
	mov rdi, r14
	vzeroupper
	call set_caption_number
	vcvtss2sd xmm0, xmm15, dword ptr [r15 + 460]
	lea r12, [rip + data_2476bd]
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r12
	call set_caption_number
	vcvtss2sd xmm0, xmm15, dword ptr [r15 + 440]
	lea rdx, [rip + aScalex]
	mov rdi, r14
	mov rsi, rbx
	call set_caption_number
	vcvtss2sd xmm0, xmm15, dword ptr [r15 + 456]
	lea rdx, [rip + aScaley]
	mov rdi, r14
	mov rsi, rbx
	call set_caption_number
	mov rcx, qword ptr [rip + browser_view_shared_block]
	mov rax, qword ptr [rbp - 56]
	mov rdi, r14
	mov rdx, r13
	vmovsd xmm0, qword ptr [rcx + 408]
	lea rbx, [rax + 216]
	vcvtss2sd xmm1, xmm15, dword ptr [r15 + 448]
	mov rsi, rbx
	vsubsd xmm0, xmm0, xmm1
	vcvtss2sd xmm1, xmm15, dword ptr [r15 + 440]
	vdivsd xmm0, xmm0, xmm1
	call set_caption_number
	mov rax, qword ptr [rip + browser_view_shared_block]
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r12
	vmovsd xmm0, qword ptr [rax + 416]
	vcvtss2sd xmm1, xmm15, dword ptr [r15 + 460]
	vsubsd xmm0, xmm0, xmm1
	vcvtss2sd xmm1, xmm15, dword ptr [r15 + 456]
	vdivsd xmm0, xmm0, xmm1
	call set_caption_number
	mov rax, qword ptr [rip + browser_view_shared_block]
	mov rdi, r14
	mov rsi, rbx
	lea rdx, [rip + aScalex]
	vmovsd xmm0, qword ptr [rax + 424]
	vcvtss2sd xmm1, xmm15, dword ptr [r15 + 440]
	vdivsd xmm0, xmm0, xmm1
	call set_caption_number
	mov rax, qword ptr [rip + browser_view_shared_block]
	mov rdi, r14
	mov rsi, rbx
	lea rdx, [rip + aScaley]
	vmovsd xmm0, qword ptr [rax + 432]
	vcvtss2sd xmm1, xmm15, dword ptr [r15 + 456]
	vdivsd xmm0, xmm0, xmm1
	call set_caption_number
	mov rcx, qword ptr [rip + browser_view_shared_block]
	vmovsd xmm2, qword ptr [rip + long_243230]
	mov rax, qword ptr [rbp - 56]
	mov rdx, r13
	mov r13, qword ptr [rbp - 56]
	mov rdi, r14
	vmovsd xmm0, qword ptr [rcx + 408]
	vmulsd xmm2, xmm2, qword ptr [rcx + 424]
	lea rbx, [rax + 2000]
	vcvtss2sd xmm1, xmm15, dword ptr [r15 + 448]
	mov rsi, rbx
	vsubsd xmm0, xmm0, xmm1
	vcvtss2sd xmm1, xmm15, dword ptr [r15 + 440]
	vunpcklpd xmm0, xmm0, xmm2
	vmovddup xmm1, xmm1
	vdivpd xmm0, xmm0, xmm1
	vhaddpd xmm0, xmm0, xmm0
	call set_caption_number
	mov rax, qword ptr [rip + browser_view_shared_block]
	vmovsd xmm2, qword ptr [rip + long_243230]
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r12
	vmovsd xmm0, qword ptr [rax + 416]
	vmulsd xmm2, xmm2, qword ptr [rax + 432]
	vcvtss2sd xmm1, xmm15, dword ptr [r15 + 460]
	vsubsd xmm0, xmm0, xmm1
	vcvtss2sd xmm1, xmm15, dword ptr [r15 + 456]
	vunpcklpd xmm0, xmm0, xmm2
	vmovddup xmm1, xmm1
	vdivpd xmm0, xmm0, xmm1
	vhaddpd xmm0, xmm0, xmm0
	call set_caption_number
	mov rax, qword ptr [rip + browser_view_shared_block]
	mov rdi, r14
	mov rsi, rbx
	lea rdx, [rip + aScalex]
	vmovsd xmm0, qword ptr [rax + 424]
	vcvtss2sd xmm1, xmm15, dword ptr [r15 + 440]
	vdivsd xmm0, xmm0, xmm1
	call set_caption_number
	mov rax, qword ptr [rip + browser_view_shared_block]
	mov rdi, r14
	mov r14, qword ptr [rbp - 72]
	mov rsi, rbx
	lea rdx, [rip + aScaley]
	vmovsd xmm0, qword ptr [rax + 432]
	vcvtss2sd xmm1, xmm15, dword ptr [r15 + 456]
	vdivsd xmm0, xmm0, xmm1
	call set_caption_number
.Ld647c:
	cmp r14d, 2
	jne .Ld753c
	cmp qword ptr [rip + browser_page_memory], 0
	je .Ld753c
	mov ecx, dword ptr [rip + int_2f3068]
	push 1
	pop rax
	cmp ecx, 2
	jne .Ld64c2
	cmp dword ptr [r13 + 2520], 0
	je .Ld64c2
	xor r12d, r12d
	cmp qword ptr [rip + phone_browser_shared_data], 0
	setne r12b
	mov eax, r12d
	inc eax
	jmp .Ld64c5
.Ld64c2:
	xor r12d, r12d
.Ld64c5:
	cmp eax, dword ptr [rip + phone_browser_long_31d728]
	je .Ld6676
	mov dword ptr [rip + phone_browser_long_31d728], eax
	or dword ptr [rip + phone_browser_int_31d710], -1
	and dword ptr [rip + browser_drawn_page_key], 0
	mov qword ptr [rip + long_2fe5c8], 0
	or qword ptr [rip + browser_last_shown_page], -1
	mov dword ptr [rip + browser_last_cursor_x], 3212836864
	vzeroupper
	call release_loader_pointer_state
	mov eax, r12d
	lea rbx, [rip + data_25812e]
	lea rsi, [r13 + 456]
	mov dword ptr [rbp - 64], r12d
	xor al, 1
	movzx r15d, al
	push 2
	pop r14
	mov r12, qword ptr [rbp - 48]
	mov rdx, rbx
	mov ecx, r14d
	mov r8, r15
	mov rdi, r12
	call set_caption_member
	lea rsi, [r13 + 648]
	mov rdi, r12
	mov rdx, rbx
	mov ecx, r14d
	mov r8, r15
	call set_caption_member
	lea r12, [r13 + 2056]
	xor r15d, r15d
.Ld6560:
	mov eax, dword ptr [r13 + 2520]
	test eax, eax
	je .Ld658f
	cmp r15, 2
	jae .Ld658f
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r12
	mov rdx, rbx
	mov ecx, r14d
	xor r8d, r8d
	call set_caption_member
	inc r15
	add r12, 48
	jmp .Ld6560
.Ld658f:
	mov r15d, dword ptr [rbp - 64]
	test eax, eax
	je .Ld65d6
	lea rsi, [r13 + 2152]
	movzx ebx, r15b
	lea r14, [rip + data_25812e]
	push 2
	pop rcx
	mov r12, qword ptr [rbp - 48]
	mov rdx, r14
	mov r8, rbx
	mov rdi, r12
	call set_caption_member
	lea rsi, [r13 + 2248]
	mov rdi, r12
	mov rdx, r14
	push 2
	pop rcx
	mov r8, rbx
	call set_caption_member
.Ld65d6:
	lea rax, [rip + phone_browser_pointer_23fb20]
	lea r14, [rip + phone_browser_pointer_23fb40]
	test r15b, r15b
	lea rbx, [r13 + 936]
	lea r12, [rbp - 2640]
	cmovne r14, rax
	xor r13d, r13d
.Ld65fc:
	cmp r13, 864
	je .Ld666e
	mov rdi, r12
	lea rsi, [rip + aPAlignCenterFo_2]
	call append_string
	mov rdi, qword ptr [r14]
	mov r15, rax
	call translate_text
	mov rdi, r15
	mov rsi, rax
	call append_string
	mov rdi, rax
	lea rsi, [rip + data_25e280]
	call append_string
	vmovsd xmm1, qword ptr [rip + phone_browser_long_244340]
	vmovsd xmm2, qword ptr [rip + long_2435d0]
	mov rdi, qword ptr [rbp - 48]
	vcvtsi2sd xmm0, xmm15, r13d
	mov rsi, rbx
	mov rdx, r12
	call set_caption_text_box
	add r13, 216
	add r14, 8
	add rbx, 48
	jmp .Ld65fc
.Ld666e:
	mov r13, qword ptr [rbp - 56]
	mov r12d, dword ptr [rbp - 64]
.Ld6676:
	test r12b, r12b
	jne .Ld66a8
	mov eax, dword ptr [rip + browser_page_request_number]
	cmp eax, dword ptr [rip + phone_browser_data_31d70c]
	je .Ld66a8
	cmp dword ptr [rip + browser_page_request_number], 0
	je .Ld66a8
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r13
	vzeroupper
	call build_text_overlay_window
	mov al, 1
	mov dword ptr [rbp - 96], eax
	jmp .Ld66af
.Ld66a8:
	mov dword ptr [rbp - 96], 0
.Ld66af:
	imul ecx, dword ptr [rip + is_browser_page_loading], 2654435769
	xor ecx, dword ptr [rip + browser_page_request_number]
	mov eax, dword ptr [rip + browser_option_flags]
	test r12b, r12b
	je .Ld671b
	mov rcx, qword ptr [rip + phone_browser_shared_data]
	xor edx, edx
	mov eax, dword ptr [rcx + 4140]
	and eax, 1
	shl eax, 20
	xor eax, 2166136261
.Ld66e4:
	cmp rdx, 1023
	je .Ld6700
	cmp rdx, 1024
	je .Ld6720
	mov sil, byte ptr [rcx + rdx + 4172]
	jmp .Ld6702
.Ld6700:
	xor esi, esi
.Ld6702:
	mov byte ptr [rbp + rdx - 1456], sil
	movzx esi, sil
	inc rdx
	xor eax, esi
	imul eax, eax, 16777619
	jmp .Ld66e4
.Ld671b:
	shl eax, 16
	add eax, ecx
.Ld6720:
	cmp eax, dword ptr [rip + phone_browser_int_31d710]
	je .Ld68c8
	lea rcx, [rbp - 2640]
	mov dword ptr [rip + phone_browser_int_31d710], eax
	lea rax, [rip + byte_2f30e4]
	lea rsi, [rip + phone_browser_data_2f30e8]
	lea rdi, [rip + phone_browser_data_2f30e9]
	mov qword ptr [rbp - 432], rcx
	lea rcx, [rbp - 1472]
	mov qword ptr [rbp - 424], rcx
	and qword ptr [rbp - 416], 0
	test r12b, r12b
	lea rcx, [rbp - 1456]
	cmovne rax, rcx
	lea rcx, [rbp - 1452]
	cmovne rsi, rcx
	lea rcx, [rbp - 1451]
	mov dl, byte ptr [rax]
	cmovne rdi, rcx
	mov sil, byte ptr [rsi]
	xor ecx, ecx
	mov dil, byte ptr [rdi]
	mov r8d, esi
	xor r8b, 115
	xor dil, 58
	cmp sil, 58
	push 7
	pop rsi
	cmovne rsi, rcx
	cmp dl, 104
	cmovne rsi, rcx
	or dil, r8b
	push 8
	pop rbx
	cmovne rbx, rsi
	cmp dl, 104
	cmovne rbx, rsi
	add rbx, rax
.Ld67ca:
	cmp byte ptr [rbx + rcx], 0
	lea r14, [rcx + 1]
	je .Ld67dd
	cmp rcx, 120
	mov rcx, r14
	jb .Ld67ca
.Ld67dd:
	dec r14
	test r12b, r12b
	jne .Ld6830
	test dword ptr [rip + browser_option_flags], 4
	je .Ld6830
	lea r15, [rbp - 432]
	lea rsi, [rip + aFontFaceFont14]
	mov rdi, r15
	vzeroupper
	call append_to_bounded_buffer
	lea rdi, [rip + aReader]
	call translate_text
	mov rdi, r15
	mov rsi, rax
	call append_to_bounded_buffer
	lea rsi, [rip + aFont]
	mov rdi, r15
	call append_to_bounded_buffer
.Ld6830:
	lea r15, [rbp - 432]
	lea rsi, [rip + aFontFaceFont15]
	mov rdi, r15
	vzeroupper
	call append_to_bounded_buffer
	mov rdi, r15
	mov rsi, rbx
	mov edx, r14d
	call append_escaped_html
	lea rsi, [rip + data_25e1b2]
	mov rdi, r15
	call append_to_bounded_buffer
	vmovsd xmm0, qword ptr [rip + long_242c98]
	vmovsd xmm1, qword ptr [rip + long_2429b8]
	vmovsd xmm2, qword ptr [rip + phone_browser_long_243f08]
	mov rax, qword ptr [r15]
	mov rdi, qword ptr [rbp - 48]
	lea rsi, [r13 + 888]
	lea rdx, [rbp - 2640]
	mov byte ptr [rax], 0
	call set_caption_text_box
	lea rsi, [r13 + 744]
	xor r8d, r8d
	test r12b, r12b
	jne .Ld68b5
	cmp dword ptr [rip + is_browser_page_loading], 0
	setne r8b
.Ld68b5:
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov rdi, qword ptr [rbp - 48]
	call set_caption_member
.Ld68c8:
	test r12b, r12b
	je .Ld69e1
	mov r15, qword ptr [rip + phone_browser_shared_data]
	mov ebx, dword ptr [rip + phone_browser_data_2fe5b0]
	mov r14, qword ptr [rip + long_2fe5c8]
	mov edx, dword ptr [r15 + 4120]
	mov r12, qword ptr [rip + browser_cursor_picture]
	and dword ptr [rbp - 192], 0
	lea rdi, [r15 + 4096]
	test r12, r12
	setne al
	test edx, edx
	setne cl
	test dl, 1
	sete r13b
	and r13b, cl
	and al, r13b
	cmp al, 1
	jne .Ld6edb
	cmp edx, dword ptr [r15 + 24]
	je .Ld6edb
	mov esi, dword ptr [r15 + 16]
	lea rdi, [r15 + 4096]
	mov dword ptr [rbp - 96], edx
	vzeroupper
	call is_valid_picture_header
	mov edx, dword ptr [rbp - 96]
	lea rdi, [r15 + 4096]
	test eax, eax
	je .Ld6edb
	movzx r14d, word ptr [r15 + 4124]
	movzx ebx, word ptr [r15 + 4126]
	mov eax, dword ptr [r15 + 4128]
	lea rcx, [rbp - 192]
	mov rdi, r12
	mov esi, r14d
	mov edx, ebx
	mov dword ptr [rbp - 64], eax
	call get_texture_data_buffer
	mov qword ptr [rbp - 144], rax
	test rax, rax
	je .Ld72b6
	mov r12d, dword ptr [rbp - 192]
	lea rax, [r15 + 8192]
	mov qword ptr [rbp - 160], r15
	mov r15d, ebx
	shl r14d, 2
	xor r13d, r13d
	xor ebx, ebx
	mov qword ptr [rbp - 72], rax
.Ld69b6:
	sub r15, 1
	jb .Ld7297
	mov edi, r13d
	mov esi, ebx
	add rdi, qword ptr [rbp - 144]
	add rsi, qword ptr [rbp - 72]
	mov rdx, r14
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x5e,0x96,0xf2,0xff
.else
	.byte 0x67,0xe8,0x39,0x94,0xf2,0xff
.endif
	add ebx, dword ptr [rbp - 64]
	add r13d, r12d
	jmp .Ld69b6
.Ld69e1:
	cmp dword ptr [rip + is_browser_page_loading], 0
	je .Ld6a22
	mov eax, dword ptr [rip + menu_frame_counter]
	lea rsi, [r13 + 744]
	push 24
	pop rcx
	xor edx, edx
	div ecx
	mov cl, 3
	movzx eax, dl
	lea rdx, [rip + data_252025]
	div cl
	mov rdi, qword ptr [rbp - 48]
	movzx eax, al
	imul eax, eax, 45
	vcvtsi2sd xmm0, xmm15, eax
	vzeroupper
	call set_caption_number
.Ld6a22:
	xor r12d, r12d
	xchg dword ptr [rip + browser_pending_scroll_steps], r12d
	xor ecx, ecx
	xor eax, eax
	xchg dword ptr [rip + browser_pending_zoom_steps], ecx
	mov dword ptr [rbp - 112], ecx
	xor ecx, ecx
	xchg dword ptr [rip + phone_browser_int_3035e0], ecx
	mov dword ptr [rbp - 120], ecx
	xchg dword ptr [rip + phone_browser_int_3035d4], eax
	vmovss xmm0, dword ptr [rip + browser_overlay_text_offset]
	mov rcx, qword ptr [rip + browser_page_memory]
	mov dword ptr [rbp - 104], eax
	mov eax, dword ptr [rip + phone_browser_int_31d730]
	lea r15, [rcx + 1105920]
	add rcx, 1105952
	mov qword ptr [rbp - 160], rcx
	vmovss dword ptr [rbp - 184], xmm0
	vmovss xmm0, dword ptr [rip + phone_browser_data_31d75c]
	mov dword ptr [rbp - 208], eax
	mov eax, dword ptr [rip + browser_overlay_item_count]
	mov dword ptr [rbp - 144], eax
	cdqe
	mov qword ptr [rbp - 64], rax
	vmovss dword ptr [rbp - 176], xmm0
.Ld6aa7:
	test r12d, r12d
	je .Ld6c80
	setg al
	movzx r13d, al
	mov eax, dword ptr [rip + phone_browser_int_31d730]
	test eax, eax
	js .Ld6acb
	lea ebx, [rax + 2*r13 - 1]
	jmp .Ld6b8d
.Ld6acb:
	mov eax, dword ptr [rbp - 144]
	mov dword ptr [rbp - 72], r12d
	xor ebx, ebx
	mov r12d, eax
.Ld6ada:
	cmp ebx, r12d
	jge .Ld6b1f
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	lea r14d, [r12 + rbx]
	shr r14d
	mov edx, r14d
	vzeroupper
	call measure_item_text_span
	imul rax, r14, 20
	vmovss xmm0, dword ptr [rip + phone_browser_data_31d75c]
	vmovss xmm1, dword ptr [r15 + rax + 16]
	vucomiss xmm1, xmm0
	ja .Ld6b1a
	inc r14d
	mov ebx, r14d
	jmp .Ld6ada
.Ld6b1a:
	mov r12d, r14d
	jmp .Ld6ada
.Ld6b1f:
	mov r12d, dword ptr [rbp - 72]
	test r12d, r12d
	jg .Ld6b8d
	mov ecx, dword ptr [rbp - 144]
	lea eax, [rbx - 1]
	movsxd r14, eax
	cmp ebx, ecx
	cmovle ebx, ecx
	imul r12, r14, 20
	add r12, qword ptr [rbp - 160]
	inc r14
	dec ebx
.Ld6b49:
	cmp r14, qword ptr [rbp - 64]
	jge .Ld6b89
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	mov edx, r14d
	vzeroupper
	call measure_item_text_span
	vmovss xmm0, dword ptr [rip + phone_browser_data_31d75c]
	inc r14
	vaddss xmm1, xmm0, dword ptr [rip + phone_browser_int_23ff1c]
	vucomiss xmm1, dword ptr [r12]
	lea r12, [r12 + 20]
	ja .Ld6b49
	add r14d, -2
	mov ebx, r14d
.Ld6b89:
	mov r12d, dword ptr [rbp - 72]
.Ld6b8d:
	test ebx, ebx
	lea r14d, [r13 + r13 - 1]
	mov r13, qword ptr [rbp - 56]
	setns al
	cmp ebx, dword ptr [rbp - 144]
	setl cl
	and cl, al
	cmp cl, 1
	jne .Ld6c56
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r13
	mov edx, ebx
	vzeroupper
	call measure_item_text_span
	mov eax, ebx
	vmovss xmm0, dword ptr [rip + phone_browser_data_31d75c]
	imul rax, rax, 20
	vaddss xmm2, xmm0, dword ptr [rip + phone_browser_int_23fc44]
	vmovss xmm1, dword ptr [r15 + rax + 12]
	vucomiss xmm2, xmm1
	jbe .Ld6c56
	vaddss xmm3, xmm0, dword ptr [rip + phone_browser_int_240a38]
	add rax, r15
	vmovss xmm2, dword ptr [rax + 16]
	vucomiss xmm2, xmm3
	jbe .Ld6c56
	vcvtss2sd xmm4, xmm0, xmm0
	vaddsd xmm4, xmm4, qword ptr [rip + long_243a28]
	vcvtss2sd xmm3, xmm2, xmm2
	vaddss xmm2, xmm2, dword ptr [rip + phone_browser_int_24059c]
	mov dword ptr [rip + phone_browser_int_31d730], ebx
	vaddsd xmm4, xmm4, qword ptr [rip + long_243240]
	vaddss xmm2, xmm2, dword ptr [rip + int_240870]
	vucomisd xmm3, xmm4
	ja .Ld6c31
	vmovaps xmm2, xmm0
.Ld6c31:
	vaddss xmm0, xmm2, dword ptr [rip + int_240058]
	vaddss xmm3, xmm1, dword ptr [rip + phone_browser_int_23fdac]
	vcmpltss xmm4, xmm1, xmm0
	vblendvps xmm2, xmm2, xmm3, xmm4
	ja .Ld6c6c
	vucomiss xmm0, xmm1
	ja .Ld6c6c
	jmp .Ld6c74
.Ld6c56:
	vcvtsi2ss xmm1, xmm15, r14d
	vmulss xmm2, xmm1, dword ptr [rip + int_240138]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x15,0xb0,0x92,0x16,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x15,0x07,0x95,0x16,0x00
.endif
.Ld6c6c:
	vmovss dword ptr [rip + phone_browser_data_31d75c], xmm2
.Ld6c74:
	sub r12d, r14d
	vmovaps xmm0, xmm2
	jmp .Ld6aa7
.Ld6c80:
	vmovss xmm2, dword ptr [rbp - 184]
	vmovss xmm4, dword ptr [rip + phone_browser_int_23ff1c]
	vcvtsi2ss xmm3, xmm15, dword ptr [rbp - 120]
	vaddss xmm1, xmm2, dword ptr [rip + phone_browser_int_24059c]
	vcmpltss xmm2, xmm4, xmm2
	vandps xmm1, xmm2, xmm1
	vcvtsi2ss xmm2, xmm15, dword ptr [rbp - 112]
	vaddss xmm3, xmm3, xmm3
	vmulss xmm2, xmm2, dword ptr [rip + int_24006c]
	vfmadd231ss xmm3, xmm4, xmm2
	vxorps xmm2, xmm2, xmm2
	vaddss xmm0, xmm3, xmm0
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
	vmovss dword ptr [rip + phone_browser_data_31d75c], xmm0
	movsxd rax, dword ptr [rip + phone_browser_int_31d730]
	test rax, rax
	js .Ld6d18
	imul rax, rax, 20
	vucomiss xmm0, dword ptr [r15 + rax + 16]
	ja .Ld6d11
	add r15, rax
	vcvtss2sd xmm1, xmm15, dword ptr [r15 + 12]
	vcvtss2sd xmm0, xmm0, xmm0
	vaddsd xmm0, xmm0, qword ptr [rip + long_243a28]
	vucomisd xmm1, xmm0
	jbe .Ld7265
.Ld6d11:
	or dword ptr [rip + phone_browser_int_31d730], -1
.Ld6d18:
	cmp dword ptr [rbp - 104], 0
	je .Ld6d47
.Ld6d1e:
	cmp dword ptr [rip + is_browser_page_loading], 0
	lea rax, [rip + aNoLinkSelected]
	lea rdi, [rip + aAPageIsStillLo]
	cmove rdi, rax
	vzeroupper
	call translate_text
	mov rdi, rax
	call show_refusal_message
.Ld6d47:
	mov eax, dword ptr [rbp - 208]
	vmovss xmm0, dword ptr [rip + phone_browser_data_31d75c]
	cmp dword ptr [rip + phone_browser_int_31d730], eax
	setne al
	vucomiss xmm0, dword ptr [rbp - 176]
	setp cl
	setne dl
	or dl, cl
	mov ecx, dword ptr [rbp - 96]
	or cl, al
	or cl, dl
	cmp cl, 1
	jne .Ld753c
	mov r12, qword ptr [rbp - 48]
	lea rbx, [r13 + 600]
	lea rdx, [rip + data_250b2d]
	xor ecx, ecx
	xor r8d, r8d
	mov rsi, rbx
	mov rdi, r12
	vzeroupper
	call invoke_flash_method
	movsxd rax, dword ptr [rip + phone_browser_int_31d730]
	test rax, rax
	js .Ld6e78
	mov r14, qword ptr [rip + browser_page_memory]
	imul r15, rax, 20
	vmovsd xmm3, qword ptr [rip + phone_browser_long_2437f0]
	vmovsd xmm5, qword ptr [rip + long_244730]
	mov edx, dword ptr [rip + phone_browser_int_31d71c]
	mov rdi, r12
	mov rsi, rbx
	vmovss xmm0, dword ptr [r14 + r15 + 1105932]
	vmovss xmm1, dword ptr [r14 + r15 + 1105936]
	vaddss xmm2, xmm0, dword ptr [rip + int_23fc0c]
	vcvtss2sd xmm2, xmm2, xmm2
	vsubss xmm0, xmm1, xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_23fe10]
	vxorps xmm1, xmm1, xmm1
	vcvtss2sd xmm4, xmm0, xmm0
	vmovsd xmm0, qword ptr [rip + long_243b38]
	call draw_filled_round_rect
	vmovss xmm0, dword ptr [r14 + r15 + 1105932]
	vmovss xmm1, dword ptr [r14 + r15 + 1105936]
	vmovsd xmm3, qword ptr [rip + long_242890]
	vmovsd xmm5, qword ptr [rip + long_2439f0]
	mov edx, dword ptr [rip + phone_browser_int_31d71c]
	mov rdi, r12
	mov rsi, rbx
	vaddss xmm2, xmm0, dword ptr [rip + int_23fc0c]
	vcvtss2sd xmm2, xmm2, xmm2
	vsubss xmm0, xmm1, xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_23fe10]
	vxorps xmm1, xmm1, xmm1
	vcvtss2sd xmm4, xmm0, xmm0
	vmovsd xmm0, qword ptr [rip + long_243da8]
	call draw_filled_round_rect
.Ld6e78:
	vcvtss2sd xmm0, xmm15, dword ptr [rip + phone_browser_data_31d75c]
	vmovaps xmm1, xmmword ptr [rip + phone_browser_block_241400]
	and qword ptr [rbp - 2640], 0
	lea rbx, [r13 + 504]
	xor r14d, r14d
	lea r15, [rip + pointer_23fb60]
	vmovsd qword ptr [rbp - 2632], xmm0
	vmovaps xmmword ptr [rbp - 2624], xmm1
.Ld6eb1:
	cmp r14, 32
	je .Ld702b
	vmovsd xmm0, qword ptr [rbp + r14 - 2640]
	mov rdx, qword ptr [r14 + r15]
	mov rdi, qword ptr [rbp - 48]
	mov rsi, rbx
	call set_caption_number
	add r14, 8
	jmp .Ld6eb1
.Ld6edb:
	mov esi, dword ptr [rip + browser_drawn_page_key]
	xor rbx, 1
	mov rcx, qword ptr [rbp - 56]
	imul rax, rbx, 48
	test esi, esi
	setne r8b
	test r14, r14
	lea rbx, [rcx + rax + 2056]
	setne cl
	and cl, r8b
	cmp cl, 1
	jne .Ld70f1
	cmp qword ptr [r14 + 16], 0
	je .Ld70f5
	mov qword ptr [rbp - 160], r15
	mov r15, qword ptr [r14 + 56]
	vmovsd xmm1, qword ptr [rip + phone_browser_long_243f10]
	mov r12, qword ptr [rbp - 48]
	mov r13, qword ptr [rbp - 56]
	lea rdx, [rip + aScalex]
	mov rsi, rbx
	mov eax, dword ptr [r15]
	mov rdi, r12
	vcvtsi2sd xmm0, xmm15, rax
	vdivsd xmm0, xmm1, xmm0
	vzeroupper
	call set_caption_number
	vmovsd xmm1, qword ptr [rip + long_243a28]
	mov eax, dword ptr [r15 + 4]
	lea rdx, [rip + aScaley]
	mov rdi, r12
	mov rsi, rbx
	vcvtsi2sd xmm0, xmm15, rax
	vdivsd xmm0, xmm1, xmm0
	call set_caption_number
	vmovsd xmm0, qword ptr [rip + long_243370]
	lea rdx, [rip + aAlpha]
	mov rdi, r12
	mov rsi, rbx
	call set_caption_number
	mov eax, dword ptr [rip + phone_browser_data_2fe5b0]
	lea rdx, [rip + data_25812e]
	imul rsi, rax, 48
	lea rax, [r13 + 2056]
	add rsi, rax
	push 2
	pop rcx
	mov rdi, r12
	xor r8d, r8d
	call set_caption_member
	xor byte ptr [rip + phone_browser_data_2fe5b0], 1
	and dword ptr [rip + browser_drawn_page_key], 0
	mov qword ptr [rip + long_2fe5c8], 0
	call release_loader_pointer_state
	lock
	inc dword ptr [r14 + 8]
	mov qword ptr [rip + browser_cursor_picture], r14
	lea rcx, [rbp - 192]
	mov rdi, r14
	mov esi, dword ptr [r15]
	mov edx, dword ptr [r15 + 4]
	call get_texture_data_buffer
	mov edx, 0
	test rax, rax
	je .Ld700e
	mov edx, dword ptr [rbp - 192]
.Ld700e:
	lea rdi, [rip + aPhoneFrameImag]
	mov rsi, r14
	xor eax, eax
	call write_log_line
	mov r15, qword ptr [rbp - 160]
	jmp .Ld72d2
.Ld702b:
	mov r14, qword ptr [rbp - 48]
	lea rsi, [r13 + 456]
	lea rdx, [rip + aScrollrect]
	mov rcx, rbx
	mov rdi, r14
	call set_flash_member
	add r13, 696
	lea rdx, [rip + data_250b2d]
	mov rdi, r14
	xor ecx, ecx
	xor r8d, r8d
	mov rsi, r13
	call invoke_flash_method
	vmovss xmm0, dword ptr [rip + browser_overlay_text_offset]
	vucomiss xmm0, dword ptr [rip + phone_browser_int_23ff1c]
	jbe .Ld753c
	vmovsd xmm1, qword ptr [rip + phone_browser_long_242b20]
	vcvtss2sd xmm0, xmm0, xmm0
	vmovsd xmm2, qword ptr [rip + long_243b40]
	vmovsd xmm3, qword ptr [rip + long_242890]
	vmovsd xmm5, qword ptr [rip + long_2439f0]
	mov rdi, r14
	mov rsi, r13
	mov edx, 8423051
	vdivsd xmm1, xmm1, xmm0
	vmaxsd xmm4, xmm2, xmm1
	vcvtss2sd xmm1, xmm15, dword ptr [rip + phone_browser_data_31d75c]
	vaddsd xmm0, xmm0, qword ptr [rip + long_2437d8]
	vdivsd xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rip + long_243a28]
	vsubsd xmm2, xmm1, xmm4
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xa9,0x15,0x1c,0xbf,0x16,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xa9,0x15,0x57,0xc1,0x16,0x00
.endif
	vmovsd xmm0, qword ptr [rip + long_244318]
	vmovsd xmm1, qword ptr [rip + phone_browser_long_2428b8]
	jmp .Ld7537
.Ld70f1:
	test esi, esi
	je .Ld7157
.Ld70f5:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + phone_browser_int_2fe5b4]
	mov r13, qword ptr [rbp - 56]
	cmp eax, 121
	jb .Ld72d2
	lea rdi, [rip + aPhoneEngineFra_1]
	mov rdx, r14
	xor eax, eax
	vzeroupper
	call write_log_line
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov rdi, qword ptr [rbp - 48]
	mov rsi, rbx
	xor r8d, r8d
	call set_caption_member
	and dword ptr [rip + browser_drawn_page_key], 0
	mov qword ptr [rip + long_2fe5c8], 0
	and dword ptr [r15 + 24], 0
	jmp .Ld72d2
.Ld7157:
	test r13b, 1
	mov r13, qword ptr [rbp - 56]
	je .Ld72d2
	cmp edx, dword ptr [r15 + 24]
	je .Ld72d2
	mov esi, dword ptr [r15 + 16]
	vzeroupper
	call is_valid_picture_header
	test eax, eax
	je .Ld72d2
	mov eax, dword ptr [rip + phone_browser_int_2fe5a8]
	mov ecx, 999999
	xor edx, edx
	lea rsi, [rip + aImg0]
	lea rdi, [rbp - 2640]
	div ecx
	mov r14d, edx
	lea eax, [r14 + 1]
	mov dword ptr [rip + phone_browser_int_2fe5a8], eax
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + phone_browser_int_2fe5b4], ecx
	mov qword ptr [rip + long_2fe5c8], 0
	mov dword ptr [rip + browser_drawn_page_key], eax
	call append_string
	add r14d, 1939000001
	mov rdi, rax
	mov esi, r14d
	call append_number
	lea rsi, [rip + data_265828]
	mov rdi, rax
	call append_string
	lea r14, [r13 + 840]
	lea rdx, [rip + aUrl]
	push 6
	pop rcx
	mov r12, qword ptr [rbp - 48]
	mov rsi, r14
	lea r8, [rbp - 2640]
	mov rdi, r12
	call set_caption_member
	vmovsd xmm0, qword ptr [rip + long_2426e0]
	lea rdx, [rip + aAlpha]
	mov rdi, r12
	mov rsi, rbx
	call set_caption_number
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	push 1
	pop r8
	mov rdi, r12
	mov rsi, rbx
	call set_caption_member
	lea rdx, [rip + data_25a855]
	push 1
	pop r8
	mov rdi, r12
	mov rsi, rbx
	mov rcx, r14
	call invoke_flash_method
	jmp .Ld72d2
.Ld7265:
	cmp dword ptr [rbp - 104], 0
	je .Ld6d47
	cmp dword ptr [rip + is_browser_page_loading], 0
	jne .Ld6d1e
	movzx eax, word ptr [r15 + 2]
	mov dword ptr [rip + int_2f3824], eax
	push 3
	pop rdi
	vzeroupper
	call play_ui_sound
	jmp .Ld6d47
.Ld7297:
	mov r15, qword ptr [rbp - 160]
	mov eax, dword ptr [r15 + 4120]
	mov ecx, dword ptr [rbp - 96]
	mov r13, qword ptr [rbp - 56]
	cmp eax, ecx
	jne .Ld72d2
	mov dword ptr [r15 + 24], ecx
	jmp .Ld72d2
.Ld72b6:
	lea rdi, [rip + aPhoneFrameText]
	mov esi, r14d
	mov edx, ebx
	xor eax, eax
	call write_log_line
	call release_loader_pointer_state
	mov r13, qword ptr [rbp - 56]
.Ld72d2:
	vzeroupper
	call get_pointer_x_from_loader
	movzx eax, ax
	vcvtsi2ss xmm0, xmm15, eax
	vmovss dword ptr [rbp - 64], xmm0
	call get_pointer_y_from_loader
	movzx eax, ax
	vcvtsi2ss xmm1, xmm15, eax
	vmovss xmm0, dword ptr [rip + browser_cursor_x]
	vmulss xmm0, xmm0, dword ptr [rip + phone_browser_int_23fe34]
	vdivss xmm0, xmm0, dword ptr [rbp - 64]
	vmovss xmm2, dword ptr [rip + browser_cursor_y]
	vmulss xmm2, xmm2, dword ptr [rip + phone_browser_int_23ff1c]
	vucomiss xmm0, dword ptr [rip + browser_last_cursor_x]
	vdivss xmm1, xmm2, xmm1
	vaddss xmm1, xmm1, dword ptr [rip + phone_browser_int_2402f4]
	jne .Ld733b
	jp .Ld733b
	vucomiss xmm1, dword ptr [rip + browser_last_cursor_y]
	jne .Ld733b
	jnp .Ld7388
.Ld733b:
	mov r14, qword ptr [rbp - 48]
	vmovss dword ptr [rip + browser_last_cursor_x], xmm0
	vcvtss2sd xmm0, xmm0, xmm0
	lea rbx, [r13 + 2152]
	lea rdx, [rip + data_248a8d]
	vmovss dword ptr [rip + browser_last_cursor_y], xmm1
	vmovss dword ptr [rbp - 64], xmm1
	mov rsi, rbx
	mov rdi, r14
	call set_caption_number
	vcvtss2sd xmm0, xmm15, dword ptr [rbp - 64]
	lea rdx, [rip + data_2476bd]
	mov rdi, r14
	mov rsi, rbx
	call set_caption_number
.Ld7388:
	mov eax, dword ptr [r15 + 4148]
	mov edx, dword ptr [r15 + 4144]
	xor ecx, ecx
	cmp eax, 1
	sete cl
	cmp edx, 1000
	jbe .Ld73ac
	push 125
	pop r12
	jmp .Ld73b7
.Ld73ac:
	mov r12d, dword ptr [r15 + 4144]
	shr r12d, 3
.Ld73b7:
	mov r14d, dword ptr [r15 + 4140]
	mov edx, r14d
	and edx, 1
	cmp edx, 1
	sbb r15d, r15d
	or r15d, r12d
	cmp dword ptr [rip + browser_last_shown_page], ecx
	je .Ld74b5
	vmovsd xmm0, qword ptr [rip + long_243b58]
	vmovsd xmm1, qword ptr [rip + phone_browser_long_2436f8]
	mov dword ptr [rip + browser_last_shown_page], ecx
	xor ecx, ecx
	lea rdx, [rip + phone_browser_data_2c5ca4]
	lea rsi, [rip + phone_browser_data_240f80]
.Ld73ff:
	cmp rcx, 14
	je .Ld7437
	movsx edi, byte ptr [rcx + rdx]
	vcvtsi2sd xmm2, xmm15, edi
	xor edi, edi
	test cl, 1
	sete dil
	vmulsd xmm2, xmm2, xmm0
	vmovsd qword ptr [rbp + 8*rcx - 2640], xmm2
	vfmadd213sd xmm2, xmm1, qword ptr [rsi + 8*rdi]
	vmovsd qword ptr [rbp + 8*rcx - 432], xmm2
	inc rcx
	jmp .Ld73ff
.Ld7437:
	cmp eax, 1
	mov eax, 1733608
	mov ebx, 16777215
	mov dword ptr [rbp - 64], r14d
	mov r14, qword ptr [rbp - 48]
	lea rdx, [rip + data_250b2d]
	cmove ebx, eax
	mov rax, qword ptr [rbp - 56]
	xor ecx, ecx
	xor r8d, r8d
	mov rdi, r14
	lea r13, [rax + 2200]
	mov rsi, r13
	call invoke_flash_method
	vmovsd xmm0, qword ptr [rip + long_244318]
	lea rcx, [rbp - 432]
	push 7
	pop r8
	mov rdi, r14
	mov rsi, r13
	xor edx, edx
	call fill_polygon
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov rdi, r14
	mov r14d, dword ptr [rbp - 64]
	lea rcx, [rbp - 2640]
	mov rsi, r13
	mov edx, ebx
	push 7
	pop r8
	call fill_polygon
.Ld74b5:
	cmp r15d, dword ptr [rip + phone_browser_data_2fe5bc]
	je .Ld753c
	mov rsi, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [rip + data_250b2d]
	xor ecx, ecx
	xor r8d, r8d
	mov dword ptr [rip + phone_browser_data_2fe5bc], r15d
	add rsi, 2296
	mov rbx, rsi
	call invoke_flash_method
	test r14b, 1
	je .Ld753c
	vcvtsi2sd xmm0, xmm15, r12d
	vmulsd xmm0, xmm0, qword ptr [rip + phone_browser_long_243ba8]
	vmovsd xmm2, qword ptr [rip + long_244138]
	vmovsd xmm4, qword ptr [rip + long_242890]
	mov rdi, qword ptr [rbp - 48]
	vxorps xmm1, xmm1, xmm1
	vxorpd xmm5, xmm5, xmm5
	mov rsi, rbx
	mov edx, 1733608
	vdivsd xmm0, xmm0, qword ptr [rip + long_244348]
	vaddsd xmm3, xmm0, qword ptr [rip + long_243d80]
	vmovsd xmm0, qword ptr [rip + long_243370]
.Ld7537:
	call draw_filled_round_rect
.Ld753c:
	add rsp, 2600
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.Ld7551:
	mov r12, qword ptr [rbp - 48]
	xor ecx, ecx
	mov qword ptr [rbp - 64], r15
	push 2
	pop r15
	push 1
	pop r14
.Ld7563:
	cmp rcx, 432
	je .Ld760b
	mov rax, qword ptr [rbp - 96]
	mov rdi, r12
	lea rdx, [rip + aMultiline]
	mov qword ptr [rbp - 176], rcx
	mov r8, r14
	lea rbx, [rax + rcx]
	mov ecx, r15d
	mov rsi, rbx
	call set_caption_member
	mov rdi, r12
	mov rsi, rbx
	lea rdx, [rip + aWordwrap]
	mov ecx, r15d
	mov r8, r14
	call set_caption_member
	mov rdi, r12
	mov rsi, rbx
	lea rdx, [rip + aSelectable]
	mov ecx, r15d
	xor r8d, r8d
	call set_caption_member
	vmovsd xmm0, qword ptr [rip + long_243230]
	mov rdi, r12
	mov rsi, rbx
	lea rdx, [rip + data_248a8d]
	call set_caption_number
	vmovsd xmm0, qword ptr [rip + phone_browser_long_243940]
	mov rdi, r12
	mov rsi, rbx
	lea rdx, [rip + data_25497f]
	call set_caption_number
	mov rcx, qword ptr [rbp - 176]
	add rcx, 48
	jmp .Ld7563
.Ld760b:
	vmovsd xmm0, qword ptr [rip + long_242ab0]
	mov r12, qword ptr [rbp - 48]
	lea rdx, [rip + data_248a8d]
	mov rsi, r13
	mov rdi, r12
	call set_caption_number
	vmovsd xmm0, qword ptr [rip + long_242ff8]
	lea rdx, [rip + data_2476bd]
	mov rdi, r12
	mov rsi, r13
	call set_caption_number
	mov r13, qword ptr [rbp - 120]
	xor ebx, ebx
	lea r14, [rip + phone_browser_data_2443c0]
	lea r15, [rip + phone_browser_data_243690]
.Ld7657:
	cmp rbx, 8
	je .Ld76a1
	vmovsd xmm1, qword ptr [rip + long_2429e0]
	vcvtsi2sd xmm0, xmm15, ebx
	vmovsd xmm3, qword ptr [rip + long_244420]
	movsx eax, byte ptr [rbx + r14]
	movsx ecx, byte ptr [rbx + r15]
	mov rdi, r12
	mov rsi, r13
	mov edx, 1733608
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0x21,0xb6,0x16,0x00
.else
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0x5c,0xb8,0x16,0x00
.endif
	vcvtsi2sd xmm1, xmm15, eax
	vcvtsi2sd xmm2, xmm15, ecx
	call draw_overlay_circle
	inc rbx
	jmp .Ld7657
.Ld76a1:
	vmovsd xmm0, qword ptr [rip + phone_browser_long_243ba0]
	mov rbx, qword ptr [rbp - 104]
	lea rdx, [rip + data_248a8d]
	mov rdi, r12
	mov rsi, rbx
	call set_caption_number
	vmovsd xmm0, qword ptr [rip + long_244010]
	lea rdx, [rip + data_2476bd]
	mov rdi, r12
	mov rsi, rbx
	call set_caption_number
	lea r15, [rip + phone_browser_pointer_23fb40]
	xor r13d, r13d
	lea r12, [rip + aPAlignCenterFo_2]
	lea r14, [rbp - 2640]
.Ld76f1:
	cmp r13, 864
	je .Ld7767
	mov rdi, r14
	mov rsi, r12
	call append_string
	mov rdi, qword ptr [r15]
	mov rbx, rax
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	call append_string
	mov rdi, rax
	lea rsi, [rip + data_25e280]
	call append_string
	vmovsd xmm1, qword ptr [rip + phone_browser_long_244340]
	vmovsd xmm2, qword ptr [rip + long_2435d0]
	mov rbx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 48]
	vcvtsi2sd xmm0, xmm15, r13d
	mov rdx, r14
	mov rsi, rbx
	call set_caption_text_box
	add rbx, 48
	add r15, 8
	add r13, 216
	mov qword ptr [rbp - 64], rbx
	jmp .Ld76f1
.Ld7767:
	vmovsd xmm0, qword ptr [rip + phone_browser_long_242eb0]
	vmovsd xmm1, qword ptr [rip + phone_browser_long_244258]
	vmovsd xmm2, qword ptr [rip + long_243c48]
	mov r13, qword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 48]
	lea rdx, [rip + aPAlignCenterFo_3]
	lea rsi, [r13 + 1128]
	mov rdi, rbx
	call set_caption_text_box
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	push 1
	pop r8
	mov rsi, qword ptr [rbp - 208]
	mov rdi, rbx
	call set_caption_member
	cmp qword ptr [r13 + 8], 0
	mov rsi, qword ptr [rbp - 112]
	lea rax, [rip + data_25de59]
	lea rdx, [rip + data_25414b]
	cmove rdx, rax
	jmp .Ld58e3
	.size draw_phone_browser_overlay, . - draw_phone_browser_overlay
.endif

// Records history and asks for a URL, or shows that a page is loading.
.ifndef FROM_C_open_browser_page
	.section .text.open_browser_page,"ax",@progbits
	.globl open_browser_page
	.type open_browser_page,@function
open_browser_page:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14d, edx
	mov r12d, esi
	mov r15, rdi
	call get_browser_shared_block
	mov rbx, rax
	call is_browser_ready
	test eax, eax
	je .L171b83
	mov eax, dword ptr [rip + browser_page_input_kind]
	test r12d, r12d
	je .L171b51
	mov ecx, dword ptr [rip + phone_browser_int_2f30dc]
	inc eax
	test ecx, ecx
	cmove eax, ecx
	cmp eax, 16
	jne .L171b42
	xor ecx, ecx
	push 15
	pop rax
.L171b1d:
	cmp rcx, 15360
	je .L171b42
	mov rdx, qword ptr [rip + browser_page_memory]
	mov sil, byte ptr [rdx + rcx + 1090560]
	mov byte ptr [rdx + rcx + 1089536], sil
	inc rcx
	jmp .L171b1d
.L171b42:
	lea ecx, [rax + 1]
	mov dword ptr [rip + browser_page_input_kind], eax
	mov dword ptr [rip + phone_browser_int_2f30dc], ecx
.L171b51:
	mov rcx, qword ptr [rip + browser_page_memory]
	shl eax, 10
	lea r12, [rcx + rax + 1089536]
	cmp r12, r15
	je .L171bad
	xor eax, eax
.L171b6a:
	cmp rax, 1023
	je .L171ba4
	mov cl, byte ptr [r15 + rax]
	mov byte ptr [r12 + rax], cl
	inc rax
	test cl, cl
	jne .L171b6a
	jmp .L171bad
.L171b83:
	cmp dword ptr [rip + is_browser_page_loading], 0
	je .L171c76
	lea rdi, [rip + aAPageIsStillLo]
	call translate_text
	mov rdi, rax
	jmp .L171c78
.L171ba4:
	mov byte ptr [r12 + 1023], 0
.L171bad:
	mov rdi, r12
	call copy_requested_url
	cmp byte ptr [r12], 97
	jne .L171bd6
	cmp byte ptr [r12 + 1], 98
	jne .L171bd6
	cmp byte ptr [r12 + 5], 58
	jne .L171bd6
	mov rdi, r12
	xor esi, esi
	jmp .L171c69
.L171bd6:
	test rbx, rbx
	je .L171c63
	mov rax, qword ptr [rip + browser_page_memory]
	mov ecx, 1024
	mov rsi, r12
	mov dword ptr [rax], 1364346199
	lea rdi, [rax + 8]
	or r14d, dword ptr [rip + browser_option_flags]
	mov dword ptr [rax + 4], r14d
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	push 1
	pop rcx
	mov dword ptr [rbx + 4], ecx
	mov qword ptr [rbx + 16], rax
	xor eax, eax
	mov dword ptr [rbx + 24], 1048576
	lea rdi, [rip + aPhoneGetS]
	mov rsi, r12
	mov dword ptr [rbx + 28], eax
	mov dword ptr [rbx + 32], eax
	mov dword ptr [rbx + 36], eax
	mov eax, dword ptr [rbx + 8]
	or eax, ecx
	inc eax
	mov dword ptr [rip + int_2f30d0], eax
	mov edx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + int_2f30d4], edx
	mov dword ptr [rip + is_browser_page_loading], ecx
	and dword ptr [rip + int_2f30d8], 0
	mov dword ptr [rbx + 8], eax
	xor eax, eax
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
.L171c63:
	push -100
	pop rsi
	mov rdi, r12
.L171c69:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp build_local_browser_page
.L171c76:
	xor edi, edi
.L171c78:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp show_refusal_message
	.size open_browser_page, . - open_browser_page
.endif

// Returns the browser block in shared memory if its magic matches.
.ifndef FROM_C_get_browser_shared_block
	.section .text.get_browser_shared_block,"ax",@progbits
	.globl get_browser_shared_block
	.type get_browser_shared_block,@function
get_browser_shared_block:
	movabs rax, 627065227264
	mov rcx, qword ptr [rax]
	xor eax, eax
	test rcx, rcx
	je .L171cb0
	add rcx, 65344
	je .L171cb0
	mov edx, dword ptr [rcx]
	xor eax, eax
	cmp edx, 826431304
	cmove rax, rcx
.L171cb0:
	ret
	.size get_browser_shared_block, . - get_browser_shared_block
.endif

// Checks the browser buffer exists and no request is pending.
.ifndef FROM_C_is_browser_ready
	.section .text.is_browser_ready,"ax",@progbits
	.globl is_browser_ready
	.type is_browser_ready,@function
is_browser_ready:
	push rbp
	mov rbp, rsp
	call get_browser_shared_block
	mov rcx, rax
	xor eax, eax
	cmp qword ptr [rip + browser_page_memory], 0
	je .L171cf5
	cmp dword ptr [rip + is_browser_page_loading], 0
	jne .L171cf5
	mov edx, dword ptr [rip + browser_page_built_number]
	cmp edx, dword ptr [rip + browser_page_request_number]
	jne .L171cf5
	test rcx, rcx
	je .L171cf2
	mov edx, dword ptr [rcx + 8]
	xor eax, eax
	cmp edx, dword ptr [rcx + 12]
	sete al
	jmp .L171cf5
.L171cf2:
	push 1
	pop rax
.L171cf5:
	pop rbp
	ret
	.size is_browser_ready, . - is_browser_ready
.endif

// Copies the address into the request buffer.
.ifndef FROM_C_copy_requested_url
	.section .text.copy_requested_url,"ax",@progbits
	.globl copy_requested_url
	.type copy_requested_url,@function
copy_requested_url:
	xor eax, eax
	lea rcx, [rip + browser_page_memory]
.L171d00:
	mov dl, byte ptr [rdi + rax]
	test dl, dl
	je .L171d18
	cmp rax, 1022
	ja .L171d18
	mov byte ptr [rax + rcx + 44], dl
	inc rax
	jmp .L171d00
.L171d18:
	mov byte ptr [rax + rcx + 44], 0
	ret
	.size copy_requested_url, . - copy_requested_url
.endif

// Builds an error, about or demo page in the page buffer.
.ifndef FROM_C_build_local_browser_page
	.section .text.build_local_browser_page,"ax",@progbits
	.globl build_local_browser_page
	.type build_local_browser_page,@function
build_local_browser_page:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1048
	mov rdx, qword ptr [rip + browser_page_memory]
	mov r12, rdi
	mov ecx, 528
	xor eax, eax
	mov r14d, esi
	lea rdi, [rdx + 1048584]
	rep stosd dword ptr es:[rdi], eax
	movabs rax, 5424235607
	lea rdi, [rip + data_265828]
	mov qword ptr [rdx + 1048576], rax
	movabs rax, 9105330669632
	mov dword ptr [rdx + 1048604], 96
	mov dword ptr [rdx + 1048612], 2016
	mov qword ptr [rdx + 1048620], rax
	or dword ptr [rdx + 1048640], -1
	or qword ptr [rdx + 1048632], -1
	push 1
	pop rsi
	call append_page_string
	test r14d, r14d
	je .L171df7
	cmp r14d, -100
	lea rax, [rip + aNoConnection]
	lea rdi, [rip + aThisSiteCanTBe]
	cmove rdi, rax
	call translate_text
	push 2
	pop rdi
	xor esi, esi
	mov rdx, rax
	xor ecx, ecx
	call add_page_element
	push 1
	pop rdi
	mov esi, edi
	mov rdx, r12
	xor ecx, ecx
	call add_page_element
	cmp r14d, -100
	jne .L1720c9
	lea rdi, [rip + aTheBrowserNeed]
	jmp .L1721b7
.L171df7:
	cmp byte ptr [r12 + 6], 100
	jne .L1720eb
	lea rdi, [rip + aDemoPage]
	mov qword ptr [rbp - 48], r12
	call translate_text
	xor r14d, r14d
	push 2
	pop r12
	mov edi, r12d
	xor esi, esi
	mov rdx, rax
	xor ecx, ecx
	call add_page_element
	lea r15, [rip + aAboutHome]
	push 11
	pop rdi
	xor esi, esi
	xor edx, edx
	mov rcx, r15
	call add_page_element
	lea rdi, [rip + aPlainText]
	call translate_text
	push 1
	pop rbx
	mov edi, ebx
	xor esi, esi
	mov rdx, rax
	xor ecx, ecx
	call add_page_element
	lea rdi, [rip + aBold]
	call translate_text
	xor edi, edi
	mov esi, ebx
	mov rdx, rax
	xor ecx, ecx
	call add_page_element
	lea rbx, [rip + data_2656b9]
	xor edi, edi
	xor esi, esi
	xor ecx, ecx
	mov rdx, rbx
	call add_page_element
	lea rdi, [rip + aItalic]
	call translate_text
	xor edi, edi
	mov esi, r12d
	mov rdx, rax
	xor ecx, ecx
	call add_page_element
	xor edi, edi
	xor esi, esi
	mov rdx, rbx
	xor ecx, ecx
	call add_page_element
	lea rdi, [rip + aUnderlined]
	call translate_text
	push 4
	pop r13
	xor edi, edi
	mov esi, r13d
	mov rdx, rax
	xor ecx, ecx
	call add_page_element
	xor edi, edi
	xor esi, esi
	mov rdx, rbx
	xor ecx, ecx
	call add_page_element
	lea rdx, [rip + aCode]
	push 8
	pop r12
	xor edi, edi
	mov esi, r12d
	xor ecx, ecx
	call add_page_element
	lea rdi, [rip + aAnd]
	call translate_text
	xor edi, edi
	xor esi, esi
	mov rdx, rax
	xor ecx, ecx
	call add_page_element
	lea rdi, [rip + aALinkBackToThe]
	call translate_text
	xor edi, edi
	xor esi, esi
	mov rdx, rax
	mov rcx, r15
	call add_page_element
	lea rdi, [rip + aInsideASentenc]
	call translate_text
	xor edi, edi
	xor esi, esi
	mov rdx, rax
	xor ecx, ecx
	call add_page_element
	lea rdi, [rip + aLists]
	call translate_text
	push 3
	pop rdi
	xor esi, esi
	mov rdx, rax
	xor ecx, ecx
	call add_page_element
	lea rdi, [rip + aABulletItem]
	call translate_text
	push 5
	pop rbx
	mov edi, ebx
	xor esi, esi
	mov rdx, rax
	xor ecx, ecx
	call add_page_element
	lea rdi, [rip + aLinkedItemExam]
	call translate_text
	lea rcx, [rip + aHttpExampleCom]
	mov edi, ebx
	xor esi, esi
	mov rdx, rax
	call add_page_element
	lea rdi, [rip + a1ANumberedItem]
	call translate_text
	push 6
	pop rbx
	mov edi, ebx
	xor esi, esi
	mov rdx, rax
	xor ecx, ecx
	call add_page_element
	lea rdi, [rip + a2AnotherOne]
	call translate_text
	mov edi, ebx
	xor esi, esi
	mov rdx, rax
	xor ecx, ecx
	call add_page_element
	lea rdi, [rip + aPreFormattedAn]
	call translate_text
	mov edi, r13d
	xor esi, esi
	mov rdx, rax
	xor ecx, ecx
	call add_page_element
	lea rdx, [rip + aIntMainVoid]
	push 7
	pop rdi
	xor esi, esi
	xor ecx, ecx
	call add_page_element
	lea rdx, [rip + aReturn0]
	push 10
	pop rbx
	mov edi, ebx
	xor esi, esi
	xor ecx, ecx
	call add_page_element
	lea rdx, [rip + phone_browser_text_246b89]
	mov edi, ebx
	xor esi, esi
	xor ecx, ecx
	call add_page_element
	lea rdi, [rip + aAQuotedParagra]
	call translate_text
	mov edi, r12d
	xor esi, esi
	mov rdx, rax
	xor ecx, ecx
	call add_page_element
	push 9
	pop rdi
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	call add_page_element
	lea r12, [rip + aLeonidaWebDraw]
	lea r13, [rip + aUpAndDownGoFro]
	lea r15, [rip + aAboutDemo]
	lea rbx, [rip + aLink]
.L17206f:
	cmp r14d, 12
	je .L17216e
	mov rdi, r12
	call translate_text
	push 1
	pop rdi
	xor esi, esi
	mov rdx, rax
	xor ecx, ecx
	call add_page_element
	mov rdi, r13
	call translate_text
	xor edi, edi
	xor esi, esi
	mov rdx, rax
	xor ecx, ecx
	call add_page_element
	test r14b, 1
	mov rcx, r15
	lea rax, [rip + aAboutHome]
	mov rdx, rbx
	cmove rcx, rax
	xor edi, edi
	xor esi, esi
	call add_page_element
	inc r14d
	jmp .L17206f
.L1720c9:
	cmp r14d, -10
	jb .L1721b0
	mov eax, r14d
	lea rcx, [rip + phone_browser_data_27c840]
	not eax
	movsxd rdi, dword ptr [rcx + 4*rax]
	add rdi, rcx
	jmp .L1721b7
.L1720eb:
	push 11
	pop rdi
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	call add_page_element
	lea rdx, [rip + aWebBroweser]
	push 2
	pop rdi
	xor esi, esi
	xor ecx, ecx
	call add_page_element
	lea rdi, [rip + aTriangleTypeAn]
	call translate_text
	push 1
	pop rdi
	xor esi, esi
	mov rdx, rax
	xor ecx, ecx
	call add_page_element
	lea rdi, [rip + aBookmarks]
	call translate_text
	push 3
	pop rdi
	xor esi, esi
	mov rdx, rax
	xor ecx, ecx
	call add_page_element
	push 8
	pop r14
	lea r15, [rip + phone_browser_pointer_225320]
	push 5
	pop rbx
.L172150:
	cmp r14, 104
	je .L172193
	mov rdx, qword ptr [r14 + r15 - 8]
	mov rcx, qword ptr [r14 + r15]
	mov edi, ebx
	xor esi, esi
	call add_page_element
	add r14, 16
	jmp .L172150
.L17216e:
	lea rdi, [rip + aEndOfTheDemoPa]
	call translate_text
	push 1
	pop rdi
	push 16
	pop rsi
	mov rdx, rax
	xor ecx, ecx
	call add_page_element
	mov r12, qword ptr [rbp - 48]
	jmp .L172234
.L172193:
	lea rdi, [rip + aDemoPageOfflin]
	call translate_text
	lea rcx, [rip + aAboutDemo]
	push 5
	pop rdi
	xor esi, esi
	mov rdx, rax
	jmp .L17222f
.L1721b0:
	lea rdi, [rip + aSomethingWentW]
.L1721b7:
	call translate_text
	push 1
	pop rdi
	xor esi, esi
	mov rdx, rax
	xor ecx, ecx
	call add_page_element
	cmp r14d, -5
	jne .L172218
	lea rbx, [rbp - 48]
	lea r14, [rbp - 1088]
	lea rdx, [rip + aInsecure]
	mov rdi, r14
	mov rsi, rbx
	call copy_utf8_string
	mov rdi, rax
	mov rsi, rbx
	mov rdx, r12
	call copy_utf8_string
	lea rdi, [rip + aOpenAnywayNotS]
	call translate_text
	push 1
	pop rdi
	xor esi, esi
	mov rdx, rax
	mov rcx, r14
	call add_page_element
.L172218:
	lea rdi, [rip + aSquareTryAgain]
	call translate_text
	push 1
	pop rdi
	push 16
	pop rsi
	mov rdx, rax
	xor ecx, ecx
.L17222f:
	call add_page_element
.L172234:
	mov rbx, qword ptr [rip + browser_page_memory]
	push 1
	pop rsi
	mov rdi, r12
	call append_page_string
	mov dword ptr [rbx + 1048592], eax
	mov eax, 2120
	mov edi, 1048576
	mov esi, 8192
	add eax, dword ptr [rbx + 1048628]
	mov dword ptr [rbx + 1048584], eax
	add rdi, qword ptr [rip + browser_page_memory]
	call is_page_data_valid
	test eax, eax
	jne .L172285
	lea rdi, [rip + aPhoneOwnPageIn]
	xor eax, eax
	call write_log_line
.L172285:
	mov dword ptr [rip + is_local_page_built], 1
	inc dword ptr [rip + browser_page_request_number]
	add rsp, 1048
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size build_local_browser_page, . - build_local_browser_page
.endif

// Appends a text or link element to the page being built.
.ifndef FROM_C_add_page_element
	.section .text.add_page_element,"ax",@progbits
	.globl add_page_element
	.type add_page_element,@function
add_page_element:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15, qword ptr [rip + browser_page_memory]
	mov eax, dword ptr [r15 + 1048600]
	cmp rax, 119
	ja .L172393
	mov r14d, edi
	lea edi, [rax + 1]
	shl rax, 4
	mov rbx, rdx
	mov rdx, r15
	lea r12, [r15 + rax + 1048672]
	mov dword ptr [r15 + 1048600], edi
	mov byte ptr [r12 + 14], r14b
	mov byte ptr [r12 + 15], sil
	or dword ptr [r12 + 8], -1
	test rcx, rcx
	je .L172343
	cmp dword ptr [r15 + 1048608], 23
	mov rdx, r15
	ja .L172343
	push 1
	pop rsi
	mov rdi, rcx
	call append_page_string
	mov ecx, dword ptr [r15 + 1048608]
	mov rdx, qword ptr [rip + browser_page_memory]
	lea esi, [rcx + 1]
	mov dword ptr [r15 + 1048608], esi
	mov dword ptr [rdx + 4*rcx + 1050592], eax
	movzx eax, word ptr [r15 + 1048608]
	mov word ptr [r12 + 12], ax
.L172343:
	cmp r14b, 11
	jne .L17236c
	movabs rax, -4286578560
	mov qword ptr [rdx + 1050688], rax
	and dword ptr [r12], 0
	mov dword ptr [r15 + 1048616], 1
	jmp .L172393
.L17236c:
	test rbx, rbx
	lea rdi, [rip + data_265828]
	cmovne rdi, rbx
	xor esi, esi
	call append_page_string
	mov dword ptr [r12], eax
	mov ecx, dword ptr [r15 + 1048628]
	sub ecx, eax
	mov dword ptr [r12 + 4], ecx
.L172393:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size add_page_element, . - add_page_element
.endif

// Appends a string to the page's text pool and returns its offset.
.ifndef FROM_C_append_page_string
	.section .text.append_page_string,"ax",@progbits
	.globl append_page_string
	.type append_page_string,@function
append_page_string:
	mov rcx, qword ptr [rip + browser_page_memory]
	mov eax, dword ptr [rcx + 1048628]
	mov edx, eax
.L1723ab:
	mov r9b, byte ptr [rdi]
	mov r8d, edx
	test r9b, r9b
	je .L1723db
	lea r10d, [rdx + 2120]
	cmp r10d, 8189
	ja .L1723db
	inc edx
	inc rdi
	mov dword ptr [rcx + 1048628], edx
	mov byte ptr [rcx + r8 + 1050696], r9b
	jmp .L1723ab
.L1723db:
	test esi, esi
	je .L1723f0
	inc edx
	mov dword ptr [rcx + 1048628], edx
	mov byte ptr [rcx + r8 + 1050696], 0
.L1723f0:
	ret
	.size append_page_string, . - append_page_string
.endif

// Validates the header and offsets of a page buffer.
.ifndef FROM_C_is_page_data_valid
	.section .text.is_page_data_valid,"ax",@progbits
	.globl is_page_data_valid
	.type is_page_data_valid,@function
is_page_data_valid:
	xor eax, eax
	cmp esi, 72
	jb .L1724bb
	cmp dword ptr [rdi], 1129268311
	jne .L1724bb
	cmp dword ptr [rdi + 4], 1
	jne .L1724bb
	mov ecx, dword ptr [rdi + 8]
	cmp ecx, esi
	ja .L1724bb
	cmp ecx, 72
	jb .L1724bb
	mov r9d, dword ptr [rdi + 24]
	cmp r9, 6000
	ja .L1724bb
	mov esi, dword ptr [rdi + 32]
	cmp rsi, 600
	ja .L1724bb
	mov edx, dword ptr [rdi + 40]
	cmp rdx, 8
	ja .L1724bb
	push rbp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, dword ptr [rdi + 48]
	mov r8d, dword ptr [rdi + 52]
	add rbx, r8
	cmp rbx, rcx
	ja .L1724b3
	mov r14d, dword ptr [rdi + 28]
	test r14b, 3
	jne .L1724b3
	mov r10d, dword ptr [rdi + 36]
	test r10b, 3
	jne .L1724b3
	mov r11d, dword ptr [rdi + 44]
	test r11b, 3
	jne .L1724b3
	shl r9, 4
	lea r15, [r14 + r9]
	cmp r15, rcx
	ja .L1724b3
	lea r15, [r10 + 4*rsi]
	cmp r15, rcx
	ja .L1724b3
	lea r15, [r11 + 8*rdx]
	cmp r15, rcx
	ja .L1724b3
	cmp dword ptr [rdi + 16], r8d
	jae .L1724b3
	cmp dword ptr [rdi + 20], r8d
	jae .L1724b3
	cmp byte ptr [rdi + rbx - 1], 0
	je .L1724bc
.L1724b3:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.L1724bb:
	ret
.L1724bc:
	lea rbx, [r14 + rdi + 14]
	xor r14d, r14d
.L1724c4:
	cmp r9, r14
	je .L172502
	mov bpl, byte ptr [rbx + r14]
	xor eax, eax
	cmp bpl, 11
	ja .L1724b3
	cmp word ptr [rbx + r14 - 2], si
	ja .L1724b3
	mov r15d, dword ptr [rbx + r14 - 14]
	cmp bpl, 11
	jne .L1724ef
	cmp r15d, edx
	jae .L1724b3
	jmp .L1724fc
.L1724ef:
	mov r12d, dword ptr [rbx + r14 - 10]
	add r12, r15
	cmp r12, r8
	ja .L1724b3
.L1724fc:
	add r14, 16
	jmp .L1724c4
.L172502:
	add r10, rdi
	xor eax, eax
.L172507:
	cmp rsi, rax
	je .L17251a
	cmp dword ptr [r10 + 4*rax], r8d
	lea rax, [rax + 1]
	jb .L172507
	xor eax, eax
	jmp .L1724b3
.L17251a:
	lea rax, [r11 + rdi + 4]
	xor esi, esi
	mov edi, 4294967295
.L172526:
	cmp rdx, rsi
	je .L172577
	movzx r8d, word ptr [rax + 8*rsi - 4]
	test r8, r8
	je .L172577
	cmp r8w, 512
	ja .L172577
	movzx r9d, word ptr [rax + 8*rsi - 2]
	lea r10d, [r9 - 513]
	cmp r10w, 65024
	jb .L172577
	mov r10d, dword ptr [rax + 8*rsi]
	cmp r10, rdi
	je .L172572
	test r10b, 3
	jne .L172577
	shl r8d, 2
	imul r8, r9
	add r8, r10
	cmp r8, rcx
	ja .L172577
.L172572:
	inc rsi
	jmp .L172526
.L172577:
	xor eax, eax
	cmp rsi, rdx
	setae al
	jmp .L1724b3
	.size is_page_data_valid, . - is_page_data_valid
.endif

// Returns the current page buffer and its size.
.ifndef FROM_C_get_page_buffer
	.section .text.get_page_buffer,"ax",@progbits
	.globl get_page_buffer
	.type get_page_buffer,@function
get_page_buffer:
	cmp dword ptr [rip + is_local_page_built], 0
	mov eax, 1048576
	mov ecx, 8192
	cmove ecx, eax
	mov dword ptr [rdi], ecx
	mov rax, qword ptr [rip + browser_page_memory]
	test rax, rax
	je .L173500
	xor ecx, ecx
	cmp dword ptr [rip + is_local_page_built], 0
	setne cl
	shl ecx, 20
	add rax, rcx
	ret
.L173500:
	xor eax, eax
	ret
	.size get_page_buffer, . - get_page_buffer
.endif

// Finds the phone interface app and logs its state changes.
.ifndef FROM_C_get_cellphone_ui_state
	.section .text.get_cellphone_ui_state,"ax",@progbits
	.globl get_cellphone_ui_state
	.type get_cellphone_ui_state,@function
get_cellphone_ui_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, qword ptr [GAME_EB6F518]
	mov rdi, r12
	call is_valid_pointer
	push -1
	pop r14
	test eax, eax
	je .L18544c
	mov r15, qword ptr [r12 + 32]
	mov rdi, r15
	call is_valid_pointer
	xor ebx, ebx
	test eax, eax
	je .L185459
	movzx eax, word ptr [r12 + 40]
	xor ecx, ecx
.L18541d:
	cmp eax, 1024
	ja .L185469
	cmp ecx, eax
	jae .L185469
	lea edx, [rcx + rax]
	shr edx
	mov rsi, rdx
	shl rsi, 4
	mov edi, dword ptr [rsi + r15]
	cmp edi, 3293188311
	je .L185464
	jb .L185446
	mov eax, edx
	jmp .L18541d
.L185446:
	inc edx
	mov ecx, edx
	jmp .L18541d
.L18544c:
	xor r13d, r13d
	xor r15d, r15d
	xor ebx, ebx
	jmp .L185522
.L185459:
	xor r13d, r13d
	xor r15d, r15d
	jmp .L185522
.L185464:
	mov rbx, qword ptr [rsi + r15 + 8]
.L185469:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L18547a
	mov r15, qword ptr [rbx]
	jmp .L18547d
.L18547a:
	xor r15d, r15d
.L18547d:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L1854a7
	mov rax, qword ptr [r15 + 56]
	lea rcx, [rax - 4194304]
	cmp rcx, GAME_8F6BFFF
	ja .L1854a7
	mov rdi, rbx
	call rax
	mov r15, rax
	jmp .L1854aa
.L1854a7:
	xor r15d, r15d
.L1854aa:
	mov rdi, r15
	call is_valid_pointer
	xor r13d, r13d
	test eax, eax
	je .L185522
	mov r14, qword ptr [r15 + 8]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L1854fd
	mov r12d, dword ptr [r14 + 4]
	dec r12d
	cmp r12d, 62
	ja .L1854fd
	mov r14, qword ptr [r14 + 8]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L1854fd
	mov eax, r12d
	mov r14, qword ptr [r14 + 8*rax]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L1854fd
	mov r13d, dword ptr [r14 + 8]
.L1854fd:
	mov al, byte ptr [r15 + 34]
	xor r14d, r14d
	cmp al, 2
	jne .L18551e
	cmp word ptr [r15 + 32], 0
	jne .L18551e
	xor r14d, r14d
	cmp r13d, 3740036765
	setne r14b
.L18551e:
	shl r13, 32
.L185522:
	mov rdi, r15
	lea r12d, [r14 + 2]
	call is_valid_pointer
	test eax, eax
	je .L18554e
	movzx eax, byte ptr [r15 + 34]
	shl eax, 4
	or r13, rax
	movzx eax, word ptr [r15 + 32]
	shl eax, 12
	or rax, r12
	or rax, r13
	mov r12, rax
.L18554e:
	cmp r12, qword ptr [rip + phone_browser_long_2f46f8]
	je .L185578
	lea rdi, [rip + aPhoneUiAppCell]
	mov esi, r14d
	mov rdx, rbx
	mov rcx, r15
	mov r8, r12
	xor eax, eax
	mov qword ptr [rip + phone_browser_long_2f46f8], r12
	call write_log_line
.L185578:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_cellphone_ui_state, . - get_cellphone_ui_state
.endif

// Drives the phone browser tile and filters its input.
.ifndef FROM_C_update_phone_browser_input
	.section .text.update_phone_browser_input,"ax",@progbits
	.globl update_phone_browser_input
	.type update_phone_browser_input,@function
update_phone_browser_input:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	test esi, esi
	je .L1c4670
	mov r15d, dword ptr [rbx]
	mov r12d, dword ptr [rip + phone_browser_state]
	mov r13d, dword ptr [rip + phone_browser_int_3035b0]
	cmp dword ptr [rip + phone_browser_int_2f653c], 0
	je .L1c467c
	cmp dword ptr [rip + phone_browser_int_3035c0], 0
	je .L1c4680
	xor eax, eax
	jmp .L1c468a
.L1c4670:
	mov r15d, dword ptr [rip + phone_browser_int_3035b8]
	jmp .L1c484e
.L1c467c:
	mov al, 1
	jmp .L1c468a
.L1c4680:
	call get_cellphone_ui_state
	test eax, eax
	sete al
.L1c468a:
	mov ecx, dword ptr [rip + browser_scroll_max_value]
	cmp dword ptr [rip + browser_view_value], 0
	jle .L1c46a1
	mov esi, dword ptr [rip + browser_view_value]
	jmp .L1c46a4
.L1c46a1:
	push 4
	pop rsi
.L1c46a4:
	mov edi, dword ptr [rip + browser_scroll_position]
	xor r14d, r14d
	test al, al
	jne .L1c46cd
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + phone_browser_int_3035d0]
	cmp eax, 10
	ja .L1c46cd
	cmp r12d, 1
	mov r14d, r12d
	adc r14d, 0
.L1c46cd:
	mov dword ptr [rip + phone_browser_int_3035b0], r15d
	and dword ptr [rip + phone_browser_int_3035b8], 0
	cmp dword ptr [rip + is_menu_open], 0
	je .L1c4736
.L1c46e4:
	mov eax, dword ptr [rip + phone_browser_int_3035b8]
	cmp r14d, r12d
	je .L1c4836
	mov ecx, r14d
	xor r12d, 3
	xor ecx, 1
	or r12d, ecx
	xor ecx, ecx
	or r12d, eax
	cmovne ecx, r15d
	mov dword ptr [rip + phone_browser_int_3035b4], ecx
	mov dword ptr [rip + phone_browser_state], r14d
	cmp r14d, 2
	je .L1c4803
	cmp r14d, 3
	jne .L1c480c
	lea rsi, [rip + aChromeTile]
	jmp .L1c4822
.L1c4736:
	andn r9d, r13d, r15d
	cmp r14d, 1
	sete al
	test ecx, ecx
	setg dl
	test edi, edi
	setns r8b
	and r8b, dl
	and r8b, al
	cmp r8b, 1
	jne .L1c47c0
	mov eax, r9d
	lea edx, [rcx - 1]
	shr al, 5
	cmp edi, edx
	sete dl
	and dl, al
	cmp dl, 1
	jne .L1c4777
	mov eax, ecx
	cdq
	idiv esi
	test edx, edx
	jne .L1c47a5
.L1c4777:
	push 1
	pop r14
	test r9b, 64
	je .L1c46e4
	lea eax, [rdi + rsi]
	cmp eax, ecx
	je .L1c47a5
	mov eax, ecx
	cdq
	idiv esi
	test edx, edx
	setne al
	sub ecx, esi
	cmp edi, ecx
	setl cl
	or cl, al
	jne .L1c46e4
.L1c47a5:
	mov dword ptr [rip + phone_browser_int_3035b8], 96
	push 2
.L1c47b1:
	pop rdi
	call play_ui_sound
.L1c47b7:
	push 3
.L1c47b9:
	pop r14
	jmp .L1c46e4
.L1c47c0:
	push 2
	pop rcx
	cmp r14d, 2
	je .L1c4883
	cmp r14d, 3
	jne .L1c46e4
	bt r9d, 14
	mov dword ptr [rip + phone_browser_int_3035b8], 16624
	jb .L1c48b1
	test r9b, -112
	je .L1c4934
	push 2
	pop rdi
	call play_ui_sound
	jmp .L1c4948
.L1c4803:
	lea rsi, [rip + aChromeOpen]
	jmp .L1c4822
.L1c480c:
	cmp r14d, 1
	lea rax, [rip + data_255a86]
	lea rsi, [rip + aHomeScreen]
	cmovne rsi, rax
.L1c4822:
	lea rdi, [rip + aPhoneS]
	xor eax, eax
	call write_log_line
	mov eax, dword ptr [rip + phone_browser_int_3035b8]
.L1c4836:
	and r15d, dword ptr [rip + phone_browser_int_3035b4]
	mov dword ptr [rip + phone_browser_int_3035b4], r15d
	or r15d, eax
	mov dword ptr [rip + phone_browser_int_3035b8], r15d
.L1c484e:
	test r15d, r15d
	je .L1c4874
	mov eax, r15d
	not eax
	or eax, 4293853192
	and dword ptr [rbx], eax
	test r15d, r15d
	jns .L1c4874
	mov dword ptr [rbx + 4], 2155905152
	and word ptr [rbx + 8], 0
	mov byte ptr [rbx + 52], 0
.L1c4874:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1c4883:
	mov eax, dword ptr [rip + int_2f3068]
	mov dword ptr [rip + phone_browser_int_3035b8], 2148597751
	mov dword ptr [rbp - 44], r9d
	cmp eax, 2
	jne .L1c48c0
	cmp dword ptr [rip + is_ped_control_taken], 0
	je .L1c494f
	mov r14d, ecx
	jmp .L1c46e4
.L1c48b1:
	xor edi, edi
	mov r14d, ecx
	call play_ui_sound
	jmp .L1c46e4
.L1c48c0:
	bt r9d, 13
	jb .L1c48cd
	push 2
	pop r14
	jmp .L1c4900
.L1c48cd:
	push 3
	pop r14
	push 1
	pop rdi
	cmp dword ptr [rip + browser_page_input_kind], 0
	je .L1c48f7
	cmp dword ptr [rip + is_browser_page_loading], 0
	jne .L1c48f7
	mov dword ptr [rip + int_2f3820], 1
	push 2
	pop r14
	push 4
	pop rdi
.L1c48f7:
	call play_ui_sound
	mov r9d, dword ptr [rbp - 44]
.L1c4900:
	test r9w, 39936
	je .L1c4bda
	test r9w, r9w
	js .L1c4bc1
	bt r9d, 12
	jb .L1c4bc5
	xor eax, eax
	bt r9d, 10
	setae al
	lea eax, [rax + rax + 3]
	jmp .L1c4bc8
.L1c4934:
	test r9d, 1097487
	je .L1c47b7
	and dword ptr [rip + phone_browser_int_3035b8], 0
.L1c4948:
	push 1
	jmp .L1c47b9
.L1c494f:
	mov rax, qword ptr [rip + phone_browser_shared_data]
	mov qword ptr [rbp - 64], rax
	call get_pointer_x_from_loader
	mov r14d, eax
	call get_pointer_y_from_loader
	movzx eax, ax
	vcvtsi2ss xmm0, xmm15, eax
	vmovss dword ptr [rbp - 52], xmm0
	vmovss xmm0, dword ptr [rip + browser_cursor_x]
	movzx edi, byte ptr [rbx + 4]
	add edi, -128
	vmovss dword ptr [rbp - 48], xmm0
	call curve_mouse_motion
	vaddss xmm0, xmm0, dword ptr [rbp - 48]
	vmovss dword ptr [rbp - 56], xmm0
	vmovss xmm0, dword ptr [rip + browser_cursor_y]
	movzx edi, byte ptr [rbx + 5]
	add edi, -128
	vmovss dword ptr [rbp - 48], xmm0
	call curve_mouse_motion
	vmovss xmm3, dword ptr [rbp - 56]
	vaddss xmm1, xmm0, dword ptr [rbp - 48]
	vxorps xmm2, xmm2, xmm2
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm2, xmm3
	ja .L1c49db
	movzx eax, r14w
	vcvtsi2ss xmm0, xmm15, eax
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vminss xmm0, xmm0, xmm3
.L1c49db:
	vmovss xmm3, dword ptr [rbp - 52]
	vucomiss xmm0, dword ptr [rip + browser_cursor_x]
	vaddss xmm3, xmm3, dword ptr [rip + int_23ffc8]
	vminss xmm3, xmm3, xmm1
	vcmpltss xmm1, xmm1, xmm2
	vandnps xmm1, xmm1, xmm3
	jne .L1c4a0d
	jp .L1c4a0d
	vucomiss xmm1, dword ptr [rip + browser_cursor_y]
	jne .L1c4a0d
	jnp .L1c4a2e
.L1c4a0d:
	vmovss dword ptr [rip + browser_cursor_x], xmm0
	vmovss dword ptr [rip + browser_cursor_y], xmm1
	push 1
	pop rdi
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	call push_input_event_to_loader
.L1c4a2e:
	bt dword ptr [rbp - 44], 14
	jae .L1c4a46
	push 2
	pop rdi
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	call push_input_event_to_loader
.L1c4a46:
	andn eax, r15d, r13d
	bt eax, 14
	jae .L1c4a62
	push 3
	pop rdi
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	call push_input_event_to_loader
.L1c4a62:
	movzx edi, byte ptr [rbx + 7]
	add edi, -128
	call curve_mouse_motion
	vmulss xmm0, xmm0, dword ptr [rip + int_23fd78]
	movzx edi, byte ptr [rbx + 6]
	add edi, -128
	vcvttss2si r14d, xmm0
	call curve_mouse_motion
	vmulss xmm0, xmm0, dword ptr [rip + int_23fd78]
	mov edi, dword ptr [rbp - 44]
	vcvttss2si edx, xmm0
	test dil, 80
	je .L1c4aba
	vmovss xmm0, dword ptr [rbp - 52]
	vmulss xmm0, xmm0, dword ptr [rip + int_23ffdc]
	vcvttss2si eax, xmm0
	mov ecx, eax
	neg ecx
	test dil, 64
	cmovne ecx, eax
	add r14d, ecx
.L1c4aba:
	mov eax, edx
	or eax, r14d
	je .L1c4ad4
	push 4
	pop rdi
	xor esi, esi
	mov ecx, r14d
	xor r8d, r8d
	call push_input_event_to_loader
	mov edi, dword ptr [rbp - 44]
.L1c4ad4:
	test di, 672
	je .L1c4b00
	test dil, 32
	push 1
	pop rax
	push 7
	pop rsi
	cmove esi, eax
	test dil, dil
	push 5
	pop rdi
	cmovs esi, edi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	call push_input_event_to_loader
	mov edi, dword ptr [rbp - 44]
.L1c4b00:
	mov r14, qword ptr [rbp - 64]
	test di, 35840
	je .L1c4b49
	mov ax, 2
	bt edi, 10
	jb .L1c4b2c
	mov ax, 3
	bt edi, 11
	jb .L1c4b2c
	mov eax, dword ptr [r14 + 4140]
	and eax, 1
	or eax, 4
.L1c4b2c:
	movzx esi, ax
	push 7
	pop rdi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	call push_input_event_to_loader
	push 2
	pop rdi
	call play_ui_sound
	mov edi, dword ptr [rbp - 44]
.L1c4b49:
	bt edi, 12
	jae .L1c4b78
	mov eax, 259
	bextr eax, dword ptr [r14 + 4140], eax
	mov dword ptr [rip + int_2f3088], eax
	mov dword ptr [rip + int_2f3820], 4
	push 3
	pop rdi
	call play_ui_sound
	mov edi, dword ptr [rbp - 44]
.L1c4b78:
	mov eax, dword ptr [rip + browser_pending_input_event]
	test eax, eax
	je .L1c4bac
	mov r8d, dword ptr [r14 + 32]
	xor esi, esi
	cmp eax, 7
	movzx edi, al
	sete sil
	xor edx, edx
	xor ecx, ecx
	call push_input_event_to_loader
	mov edi, dword ptr [rbp - 44]
	test eax, eax
	je .L1c4bac
	mov dword ptr [rip + browser_pending_input_event], 0
.L1c4bac:
	bt edi, 13
	push 2
	pop r14
	jae .L1c46e4
	push 1
	jmp .L1c47b1
.L1c4bc1:
	push 2
	jmp .L1c4bc7
.L1c4bc5:
	push 4
.L1c4bc7:
	pop rax
.L1c4bc8:
	mov dword ptr [rip + int_2f3820], eax
	push 3
	pop rdi
	call play_ui_sound
	mov r9d, dword ptr [rbp - 44]
.L1c4bda:
	bt r9d, 14
	jae .L1c4be7
	inc dword ptr [rip + phone_browser_int_3035d4]
.L1c4be7:
	mov ecx, dword ptr [rip + phone_browser_int_3035bc]
	mov eax, r15d
	and eax, 80
	inc ecx
	test eax, eax
	cmove ecx, eax
	mov dword ptr [rip + phone_browser_int_3035bc], ecx
	cmp ecx, 1
	je .L1c4c17
	push 5
	pop rsi
	mov eax, ecx
	xor edx, edx
	div esi
	cmp ecx, 16
	jb .L1c4c41
	test edx, edx
	jne .L1c4c41
.L1c4c17:
	mov eax, r15d
	xor ecx, ecx
	and eax, 64
	cmp eax, 1
	mov eax, dword ptr [rip + browser_pending_scroll_steps]
	setae cl
	lea eax, [rax + 2*rcx - 1]
	mov dword ptr [rip + browser_pending_scroll_steps], eax
	push 2
	pop rdi
	call play_ui_sound
	mov r9d, dword ptr [rbp - 44]
.L1c4c41:
	test r9b, -96
	je .L1c4c6c
	mov ecx, dword ptr [rip + browser_pending_zoom_steps]
	and r9d, 32
	xor eax, eax
	cmp r9d, 1
	setae al
	lea eax, [rcx + 2*rax - 1]
	mov dword ptr [rip + browser_pending_zoom_steps], eax
	push 2
	pop rdi
	call play_ui_sound
.L1c4c6c:
	movzx ecx, byte ptr [rbx + 5]
	lea eax, [rcx + 103]
	cmp al, -50
	ja .L1c46e4
	movzx eax, cx
	lea edx, [rax + 65512]
	add eax, 24
	cmp cl, -127
	mov cx, 4
	cmovae eax, edx
	add eax, -128
	cwd
	idiv cx
	cwde
	add dword ptr [rip + phone_browser_int_3035e0], eax
	jmp .L1c46e4
	.size update_phone_browser_input, . - update_phone_browser_input
.endif

// Unsure: builds HTML and styled text for a delivered page with fonts and links.
.ifndef FROM_C_build_text_overlay_window
	.section .text.build_text_overlay_window,"ax",@progbits
	.globl build_text_overlay_window
	.type build_text_overlay_window,@function
build_text_overlay_window:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	mov qword ptr [rbp - 104], rsi
	mov r14, rdi
	lea rdi, [rbp - 208]
	mov ebx, dword ptr [rip + browser_page_request_number]
	call get_page_buffer
	mov dword ptr [rip + phone_browser_data_31d70c], ebx
	and dword ptr [rip + browser_overlay_item_count], 0
	or dword ptr [rip + phone_browser_int_31d730], -1
	and qword ptr [rip + browser_overlay_text_offset], 0
	test rax, rax
	je .L22187f
	mov qword ptr [rbp - 64], rax
	mov esi, dword ptr [rbp - 208]
	mov rdi, qword ptr [rbp - 64]
	call is_page_data_valid
	mov rdx, qword ptr [rbp - 64]
	test eax, eax
	je .L22187f
	mov eax, dword ptr [rdx + 56]
	mov ecx, dword ptr [rdx + 60]
	mov esi, dword ptr [rdx + 64]
	mov dword ptr [rbp - 92], ebx
	mov ebx, 16777215
	mov edi, 2105636
	mov qword ptr [rbp - 72], r14
	cmp eax, -1
	cmovne ebx, eax
	cmp ecx, -1
	cmovne edi, ecx
	cmp esi, -1
	mov ecx, 1707435
	cmovne ecx, esi
	mov dword ptr [rbp - 204], edi
	mov dword ptr [rip + phone_browser_int_31d71c], ecx
	cmp ebx, dword ptr [rip + phone_browser_int_31d718]
	jne .L22188a
.L221045:
	mov rax, qword ptr [rip + browser_page_memory]
	mov r8, qword ptr [rbp - 104]
	vmovsd xmm2, qword ptr [rip + long_2430f0]
	mov esi, dword ptr [rdx + 28]
	mov r14d, dword ptr [rdx + 44]
	lea rcx, [rax + 1105920]
	lea r9, [rax + 1056768]
	add rax, 1089472
	add rsi, rdx
	add r14, rdx
	mov qword ptr [rbp - 272], rax
	lea rax, [r8 + 1176]
	mov qword ptr [rbp - 184], rcx
	lea rcx, [r8 + 840]
	mov qword ptr [rbp - 232], r9
	mov qword ptr [rbp - 264], rax
	lea rax, [r8 + 1608]
	mov qword ptr [rbp - 240], rcx
	mov qword ptr [rbp - 256], rax
	mov eax, dword ptr [rbp - 92]
	shl eax, 4
	movzx eax, ax
	add eax, 1938000000
	mov qword ptr [rbp - 248], rax
	push 9
	pop r12
	mov r13, qword ptr [rbp - 72]
	xor edi, edi
	mov qword ptr [rbp - 88], 0
	mov qword ptr [rbp - 216], r12
	mov qword ptr [rbp - 80], rsi
	mov qword ptr [rbp - 224], r14
.L2210f1:
	cmp rdi, 9
	je .L221c79
	mov rax, qword ptr [rbp - 232]
	mov rcx, qword ptr [rbp - 272]
	mov r12, qword ptr [rbp - 88]
	xor r8d, r8d
	mov qword ptr [rbp - 176], rax
	mov qword ptr [rbp - 168], rcx
	and qword ptr [rbp - 160], 0
	mov r12d, r12d
	push -1
	pop rax
	mov dword ptr [rbp - 48], eax
	push 1
	pop r13
	vmovapd xmmword ptr [rbp - 128], xmm2
	mov qword ptr [rbp - 56], rdi
.L22113c:
	mov eax, dword ptr [rdx + 24]
	cmp r12, rax
	jae .L2214e9
	cmp rdi, 8
	mov r14, r12
	setb al
	shl r14, 4
	movzx ebx, byte ptr [rsi + r14 + 14]
	cmp ebx, 11
	sete cl
	test cl, al
	jne .L2214e9
	cmp ebx, 11
	jne .L22117a
	mov r15d, r8d
	mov ebx, r13d
	jmp .L2214db
.L22117a:
	add r14, rsi
	test ebx, ebx
	je .L22124f
	lea rsi, [rip + phone_browser_data_25e1c1]
	push 1
	pop r15
	cmp ebx, 10
	je .L22122f
	lea eax, [rbx - 5]
	lea r15, [rbp - 176]
	cmp al, 2
	jb .L2211e6
	cmp dword ptr [rbp - 156], 0
	je .L2211e6
	cmp ebx, 7
	jne .L2211c9
	mov rcx, qword ptr [rbp - 80]
	lea eax, [r12 - 1]
	shl rax, 4
	cmp byte ptr [rcx + rax + 14], 7
	je .L2211e6
.L2211c9:
	mov rdi, r15
	call start_html_paragraph
	mov rdi, r15
	lea rsi, [rip + aFontSize10Font]
	call append_to_bounded_buffer
	inc dword ptr [rbp - 160]
.L2211e6:
	mov rdi, r15
	call start_html_paragraph
	mov al, byte ptr [r14 + 14]
	cmp al, 5
	jne .L221210
	mov rdi, r15
	lea rsi, [rip + phone_browser_data_25e17c]
	call append_to_bounded_buffer
	add dword ptr [rbp - 160], 5
	mov al, byte ptr [r14 + 14]
.L221210:
	xor r8d, r8d
	lea rsi, [rip + aFontFaceFont15_0]
	push 40
	pop r15
	mov r13d, ebx
	push -1
	pop rcx
	mov rdi, qword ptr [rbp - 56]
	mov dword ptr [rbp - 48], ecx
	cmp al, 9
	jne .L221252
.L22122f:
	lea rdi, [rbp - 176]
	call append_to_bounded_buffer
	mov rdi, qword ptr [rbp - 56]
	add dword ptr [rbp - 160], r15d
	xor r8d, r8d
	push -1
	pop rax
	mov dword ptr [rbp - 48], eax
.L22124f:
	mov ebx, r13d
.L221252:
	cmp dword ptr [r14 + 4], 0
	je .L22129e
	mov al, byte ptr [r14 + 15]
	lea ecx, [rbx - 2]
	lea rsi, [rip + aFontFaceFont15_1]
	mov qword ptr [rbp - 88], r12
	mov dword ptr [rbp - 192], r8d
	cmp ecx, 3
	lea rcx, [rip + aFontFaceFont14_0]
	cmovb rsi, rcx
	test al, 1
	cmovne rsi, rcx
	cmp ebx, 7
	sete r13b
	cmp word ptr [r14 + 12], 0
	je .L2212ae
	mov r15d, dword ptr [rip + phone_browser_int_31d71c]
	jmp .L2212cd
.L22129e:
	mov rdx, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 80]
	mov r15d, r8d
	jmp .L2214db
.L2212ae:
	mov r15d, dword ptr [r14 + 8]
	cmp r15d, -1
	jne .L2212cd
	mov r15d, 6251368
	cmp ebx, 8
	je .L2212cd
	test al, 2
	cmove r15d, dword ptr [rbp - 204]
.L2212cd:
	and al, 8
	lea r12, [rbp - 176]
	shr al, 3
	mov rdi, r12
	or r13b, al
	lea rax, [rip + aFontFaceFont17]
	test r13b, 1
	cmovne rsi, rax
	call append_to_bounded_buffer
	mov rdi, r12
	lea rsi, [rip + phone_browser_data_265242]
	call append_to_bounded_buffer
	mov dl, byte ptr [r14 + 15]
	xor eax, eax
	test dl, 16
	sete cl
	shr dl, 4
	or dl, r13b
	test dl, 1
	je .L221321
	mov al, cl
	lea esi, [rax + rax + 24]
	jmp .L22132e
.L221321:
	mov eax, ebx
	lea rcx, [rip + phone_browser_data_2c5c98]
	movzx esi, byte ptr [rax + rcx]
.L22132e:
	mov rdi, qword ptr [rbp - 176]
	call append_number
	lea r13, [rbp - 176]
	lea rsi, [rip + data_265205]
	mov qword ptr [rbp - 176], rax
	mov rdi, r13
	call append_to_bounded_buffer
	mov qword ptr [rbp - 200], 35
	push 1
	pop rax
	push 20
	pop rcx
	lea rsi, [rip + a0123456789abcd_1]
.L22136f:
	cmp rax, 7
	je .L22138f
	shrx edx, r15d, ecx
	add ecx, -4
	and edx, 15
	mov dl, byte ptr [rdx + rsi]
	mov byte ptr [rbp + rax - 200], dl
	inc rax
	jmp .L22136f
.L22138f:
	mov rdi, r13
	lea rsi, [rbp - 200]
	mov byte ptr [rbp - 193], 0
	call append_to_bounded_buffer
	test byte ptr [r14 + 15], 4
	lea rsi, [rip + aU]
	jne .L2213cb
	cmp word ptr [r14 + 12], 0
	lea rsi, [rip + aU]
	lea rax, [rip + data_25e3e8]
	cmove rsi, rax
.L2213cb:
	mov rdi, r13
	call append_to_bounded_buffer
	movzx eax, word ptr [r14 + 12]
	movzx r15d, ax
	cmp dword ptr [rbp - 192], r15d
	jne .L2213f3
	cmp dword ptr [rbp - 48], 0
	mov rsi, qword ptr [rbp - 64]
	setns r12b
	jmp .L221468
.L2213f3:
	mov edi, dword ptr [rip + browser_overlay_item_count]
	mov rsi, qword ptr [rbp - 64]
	test ax, ax
	setne cl
	cmp edi, 900
	setb dl
	test cl, dl
	je .L22145f
	vbroadcastss xmm0, dword ptr [rip + int_23ffc8]
	mov edx, edi
	mov ecx, edi
	mov dword ptr [rbp - 48], edi
	mov rdi, qword ptr [rbp - 184]
	mov r8, qword ptr [rbp - 56]
	mov r12b, 1
	inc edx
	imul rcx, rcx, 20
	mov dword ptr [rip + browser_overlay_item_count], edx
	mov edx, dword ptr [rbp - 160]
	mov word ptr [rdi + rcx], r8w
	mov word ptr [rdi + rcx + 2], ax
	mov dword ptr [rdi + rcx + 4], edx
	mov dword ptr [rdi + rcx + 8], edx
	vmovlpd qword ptr [rdi + rcx + 12], xmm0
	movzx r15d, word ptr [r14 + 12]
	jmp .L221468
.L22145f:
	xor r12d, r12d
	push -1
	pop rax
	mov dword ptr [rbp - 48], eax
.L221468:
	mov eax, dword ptr [rsi + 48]
	mov edx, dword ptr [r14 + 4]
	mov rdi, r13
	add rax, rsi
	mov esi, dword ptr [r14]
	add rsi, rax
	call append_escaped_html
	test r12b, r12b
	je .L22149d
	mov ecx, dword ptr [rbp - 48]
	mov eax, dword ptr [rbp - 160]
	mov rdx, qword ptr [rbp - 184]
	imul rcx, rcx, 20
	mov dword ptr [rdx + rcx + 8], eax
.L22149d:
	test byte ptr [r14 + 15], 4
	mov r12, qword ptr [rbp - 88]
	lea rsi, [rip + aUFont]
	jne .L2214c7
	cmp word ptr [r14 + 12], 0
	lea rsi, [rip + aUFont]
	lea rax, [rip + data_25e1b2]
	cmove rsi, rax
.L2214c7:
	mov rdi, r13
	call append_to_bounded_buffer
	mov rdx, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 56]
.L2214db:
	inc r12
	mov r8d, r15d
	mov r13d, ebx
	jmp .L22113c
.L2214e9:
	cmp dword ptr [rbp - 156], 0
	mov qword ptr [rbp - 88], r12
	je .L221516
	lea rdi, [rbp - 176]
	lea rsi, [rip + phone_browser_data_25e287]
	call append_to_bounded_buffer
	mov rdi, qword ptr [rbp - 56]
	mov r12d, dword ptr [rbp - 156]
	jmp .L221519
.L221516:
	xor r12d, r12d
.L221519:
	imul r14, rdi, 48
	mov rcx, qword ptr [rbp - 264]
	mov rax, qword ptr [rbp - 176]
	mov r13, qword ptr [rbp - 72]
	lea rdx, [rip + aHtmltext]
	lea rbx, [rcx + r14]
	mov byte ptr [rax], 0
	mov rdi, r13
	mov rsi, rbx
	push 6
	pop rcx
	mov r8, qword ptr [rbp - 232]
	call set_caption_member
	test r12d, r12d
	je .L221583
	movabs rcx, 627065227264
	mov rdi, r13
	mov rsi, rbx
	lea rdx, [rip + aTextheight]
	mov rax, qword ptr [rcx]
	mov rcx, qword ptr [rcx]
	mov eax, 16664
	add rcx, rax
	call read_flash_number_member
	jmp .L221587
.L221583:
	vxorpd xmm0, xmm0, xmm0
.L221587:
	vmovsd qword ptr [rbp - 48], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 128]
	mov rdi, r13
	mov rsi, rbx
	lea rdx, [rip + data_2476bd]
	call set_caption_number
	vmovsd xmm0, qword ptr [rbp - 48]
	mov rdi, r13
	mov rsi, rbx
	lea rdx, [rip + data_24b5b3]
	vaddsd xmm0, xmm0, qword ptr [rip + long_243230]
	call set_caption_number
	movsxd r8, r12d
	mov rdi, r13
	mov rsi, rbx
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	call set_caption_member
	cmp dword ptr [rip + phone_browser_int_31d720], 2
	ja .L22162f
	movabs rcx, 627065227264
	mov rdi, r13
	mov rsi, rbx
	lea rdx, [rip + phone_browser_data_25493f]
	mov rax, qword ptr [rcx]
	mov rcx, qword ptr [rcx]
	mov eax, 16664
	add rcx, rax
	call read_flash_number_member
	vcvttsd2si r8d, qword ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 160]
	lea rdi, [rip + aPhoneFieldUCha]
	xor eax, eax
	vcvttsd2si rdx, xmm0
	mov rsi, qword ptr [rbp - 56]
	call write_log_line
.L22162f:
	vmovaps xmm2, xmmword ptr [rbp - 128]
	mov rsi, qword ptr [rbp - 56]
	lea rax, [rip + browser_text_overlay_state]
	vcvtsd2ss xmm0, xmm2, xmm2
	vmovss dword ptr [rax + 4*rsi + 44], xmm0
	vmovsd xmm0, qword ptr [rbp - 48]
	vaddsd xmm1, xmm0, qword ptr [rip + long_244730]
	vxorpd xmm0, xmm0, xmm0
	test r12d, r12d
	je .L221663
	vmovapd xmm0, xmm1
.L221663:
	mov rax, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 80]
	vaddsd xmm2, xmm2, xmm0
	lea rdi, [rsi + 1]
	cmp dword ptr [rax + 24], edx
	jbe .L221c6d
	mov r15d, edx
	mov rax, qword ptr [rbp - 224]
	vmovsd xmm1, qword ptr [rip + phone_browser_long_243940]
	add r14, qword ptr [rbp - 256]
	lea r12, [rbp - 320]
	mov qword ptr [rbp - 48], rdi
	lea rsi, [rip + aImg0]
	vmovapd xmmword ptr [rbp - 128], xmm2
	shl r15, 4
	mov rdi, r12
	mov edx, dword ptr [rcx + r15]
	movzx eax, word ptr [rax + 8*rdx]
	mov rbx, rdx
	mov qword ptr [rbp - 192], rdx
	vcvtsi2sd xmm0, xmm15, eax
	vdivsd xmm0, xmm1, xmm0
	vminsd xmm0, xmm0, qword ptr [rip + long_242ad0]
	vmovsd qword ptr [rbp - 56], xmm0
	call append_string
	mov rcx, qword ptr [rbp - 248]
	mov rdi, rax
	lea esi, [rcx + rbx]
	call append_number
	mov rdi, rax
	lea rsi, [rip + data_265828]
	call append_string
	mov rbx, qword ptr [rbp - 240]
	mov rdi, r13
	lea rdx, [rip + aUrl]
	mov rsi, rbx
	push 6
	pop rcx
	mov r8, r12
	call set_caption_member
	mov rdi, r13
	mov rsi, r14
	lea rdx, [rip + aUnload]
	xor ecx, ecx
	xor r8d, r8d
	call invoke_flash_method
	mov rdi, r13
	mov rcx, rbx
	mov rsi, r14
	lea rdx, [rip + data_25a855]
	push 1
	pop r8
	call invoke_flash_method
	vmovsd xmm0, qword ptr [rip + long_243230]
	mov rdi, r13
	mov rsi, r14
	lea rdx, [rip + data_248a8d]
	call set_caption_number
	vmovaps xmm0, xmmword ptr [rbp - 128]
	mov rdi, r13
	mov rsi, r14
	lea rdx, [rip + data_2476bd]
	call set_caption_number
	vmovsd xmm0, qword ptr [rbp - 56]
	mov rdi, r13
	mov rsi, r14
	lea rdx, [rip + aScalex]
	call set_caption_number
	vmovsd xmm0, qword ptr [rbp - 56]
	mov rdi, r13
	mov rsi, r14
	lea rdx, [rip + aScaley]
	call set_caption_number
	mov rsi, r14
	mov r14, qword ptr [rbp - 224]
	mov rdi, r13
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	push 1
	pop r8
	call set_caption_member
	mov rax, qword ptr [rbp - 80]
	movzx eax, word ptr [rax + r15 + 12]
	vmovsd xmm1, qword ptr [rbp - 56]
	vmovapd xmm2, xmmword ptr [rbp - 128]
	mov ecx, dword ptr [rip + browser_overlay_item_count]
	mov rdi, qword ptr [rbp - 192]
	test ax, ax
	setne dl
	cmp ecx, 900
	setb sil
	and sil, dl
	cmp sil, 1
	jne .L22184f
	mov ecx, ecx
	mov rsi, qword ptr [rbp - 184]
	lea edx, [rcx + 1]
	imul rcx, rcx, 20
	mov dword ptr [rip + browser_overlay_item_count], edx
	movzx edx, word ptr [r14 + 8*rdi + 2]
	or word ptr [rsi + rcx], -1
	mov word ptr [rsi + rcx + 2], ax
	and qword ptr [rsi + rcx + 4], 0
	vcvtsi2sd xmm0, xmm15, edx
	vfmadd213sd xmm0, xmm1, xmm2
	vunpcklpd xmm0, xmm2, xmm0
	vcvtpd2ps xmm0, xmm0
	vmovlpd qword ptr [rsi + rcx + 12], xmm0
.L22184f:
	movzx eax, word ptr [r14 + 8*rdi + 2]
	inc qword ptr [rbp - 88]
	mov rdi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 64]
	vcvtsi2sd xmm0, xmm15, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0xc2,0x2e,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0xab,0x2e,0x02,0x00
.endif
	vaddsd xmm2, xmm2, xmm1
	push 9
	pop r12
	mov rsi, qword ptr [rbp - 80]
	jmp .L2210f1
.L22187f:
	mov dword ptr [rip + browser_page_built_number], ebx
	jmp .L221d2e
.L22188a:
	mov rax, qword ptr [rbp - 104]
	mov r12, qword ptr [rbp - 72]
	lea rdx, [rip + data_250b2d]
	xor ecx, ecx
	xor r8d, r8d
	mov dword ptr [rip + phone_browser_int_31d718], ebx
	xor r15d, r15d
	lea r14, [rax + 408]
	mov rdi, r12
	mov rsi, r14
	call invoke_flash_method
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm2, qword ptr [rip + long_242ff8]
	vmovsd xmm3, qword ptr [rip + phone_browser_long_243f10]
	vmovsd xmm4, qword ptr [rip + long_243a28]
	vxorps xmm1, xmm1, xmm1
	vxorps xmm5, xmm5, xmm5
	mov rdi, r12
	mov rsi, r14
	mov edx, ebx
	call draw_filled_round_rect
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm3, qword ptr [rip + phone_browser_long_243f10]
	vmovsd xmm4, qword ptr [rip + long_242ff8]
	vxorps xmm1, xmm1, xmm1
	vxorps xmm2, xmm2, xmm2
	vxorps xmm5, xmm5, xmm5
	mov rdi, r12
	mov rsi, r14
	mov edx, 16777215
	call draw_filled_round_rect
	vmovsd xmm1, qword ptr [rip + long_242ab0]
	vmovsd xmm2, qword ptr [rip + long_242c98]
	vmovsd xmm3, qword ptr [rip + phone_browser_long_2437f0]
	vmovsd xmm4, qword ptr [rip + long_2429d8]
	vmovsd xmm5, qword ptr [rip + long_243c88]
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov rdi, r12
	mov rsi, r14
	mov edx, 15856628
	call draw_filled_round_rect
	vmovsd xmm2, qword ptr [rip + phone_browser_long_243208]
	vmovsd xmm4, qword ptr [rip + long_242ad0]
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm3, qword ptr [rip + phone_browser_long_243f10]
	vxorpd xmm1, xmm1, xmm1
	vxorpd xmm5, xmm5, xmm5
	mov rdi, r12
	mov rsi, r14
	mov edx, 14343392
	call draw_filled_round_rect
	vmovsd xmm2, qword ptr [rip + phone_browser_long_243e90]
	vmovsd xmm4, qword ptr [rip + long_2440f8]
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm3, qword ptr [rip + phone_browser_long_243f10]
	vxorpd xmm1, xmm1, xmm1
	vxorpd xmm5, xmm5, xmm5
	mov rdi, r12
	mov rsi, r14
	mov edx, 15856628
	call draw_filled_round_rect
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm2, qword ptr [rip + phone_browser_long_243e90]
	vmovsd xmm3, qword ptr [rip + phone_browser_long_243f10]
	vmovsd xmm4, qword ptr [rip + long_242ad0]
	vxorpd xmm1, xmm1, xmm1
	vxorpd xmm5, xmm5, xmm5
	mov rdi, r12
	mov rsi, r14
	mov edx, 14343392
	mov qword ptr [rbp - 56], r14
	call draw_filled_round_rect
	mov rdx, qword ptr [rbp - 64]
	push 124
	pop rbx
	movabs r12, 4654021614143275008
.L221a1f:
	cmp ebx, 988
	je .L221045
	lea eax, [rbx - 16]
	lea edx, [rbx - 32]
	movabs rcx, 4654039206329319424
	vcvtsi2sd xmm1, xmm15, eax
	vcvtsi2sd xmm0, xmm15, ebx
	movabs rax, 4653920459073519616
	vmovsd qword ptr [rbp - 320], xmm1
	mov qword ptr [rbp - 312], rax
	vmovsd qword ptr [rbp - 304], xmm0
	vcvtsi2sd xmm0, xmm15, edx
	movabs rax, 4653951245399097344
	vmovsd qword ptr [rbp - 176], xmm1
	mov qword ptr [rbp - 296], rcx
	mov qword ptr [rbp - 168], rax
	lea eax, [rbx - 6]
	vmovsd qword ptr [rbp - 288], xmm0
	vcvtsi2sd xmm0, xmm15, eax
	lea eax, [rbx - 26]
	mov qword ptr [rbp - 280], rcx
	vmovsd qword ptr [rbp - 160], xmm0
	vcvtsi2sd xmm0, xmm15, eax
	mov qword ptr [rbp - 152], r12
	vmovsd qword ptr [rbp - 144], xmm0
	mov qword ptr [rbp - 136], r12
	cmp r15d, 2
	je .L221b81
	cmp r15d, 1
	je .L221b43
	test r15d, r15d
	jne .L221bfd
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm2, qword ptr [rip + phone_browser_long_243898]
	vmovsd xmm3, qword ptr [rip + long_2430f0]
	mov r14, qword ptr [rbp - 72]
	mov r13, qword ptr [rbp - 56]
	mov edx, 6251368
	vmovsd qword ptr [rbp - 48], xmm1
	mov rdi, r14
	mov rsi, r13
	call draw_overlay_circle
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rbp - 48]
	vmovsd xmm2, qword ptr [rip + phone_browser_long_243898]
	vmovsd xmm3, qword ptr [rip + long_242d80]
	mov rdi, r14
	mov rsi, r13
	mov edx, 15856628
	call draw_overlay_circle
	jmp .L221c5b
.L221b43:
	lea eax, [rbx - 38]
	vmovsd xmm2, qword ptr [rip + phone_browser_long_243890]
	vmovsd xmm3, qword ptr [rip + long_242e60]
	vmovsd xmm4, qword ptr [rip + long_2426b0]
	vmovsd xmm5, qword ptr [rip + long_243230]
	mov rdi, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 56]
	mov edx, 6251368
	vcvtsi2sd xmm1, xmm15, eax
	vmovsd xmm0, qword ptr [rip + long_243370]
	jmp .L221bf6
.L221b81:
	lea eax, [rbx - 30]
	vmovsd xmm3, qword ptr [rip + long_2446f8]
	vmovsd xmm2, qword ptr [rip + phone_browser_long_2441f8]
	vmovsd xmm5, qword ptr [rip + long_242ad0]
	mov r14, qword ptr [rbp - 72]
	mov r13, qword ptr [rbp - 56]
	mov edx, 6251368
	vcvtsi2sd xmm1, xmm15, eax
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov rdi, r14
	mov rsi, r13
	vmovaps xmm4, xmm3
	call draw_filled_round_rect
	lea eax, [rbx - 25]
	vmovsd xmm3, qword ptr [rip + long_2436e0]
	vmovsd xmm2, qword ptr [rip + phone_browser_long_243558]
	mov rdi, r14
	mov rsi, r13
	mov edx, 15856628
	vcvtsi2sd xmm1, xmm15, eax
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovaps xmm4, xmm3
	vmovapd xmm5, xmm0
.L221bf6:
	call draw_filled_round_rect
	jmp .L221c5b
.L221bfd:
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov r14, qword ptr [rbp - 72]
	mov r13, qword ptr [rbp - 56]
	mov qword ptr [rbp - 48], r15
	mov r15, r12
	mov edx, 6251368
	lea rcx, [rbp - 320]
	mov rdi, r14
	mov rsi, r13
	push 3
	pop r12
	mov r8d, r12d
	call fill_polygon
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov r8d, r12d
	mov r12, r15
	mov r15, qword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, r13
	mov edx, 15856628
	lea rcx, [rbp - 176]
	call fill_polygon
.L221c5b:
	mov rdx, qword ptr [rbp - 64]
	inc r15d
	add ebx, 216
	jmp .L221a1f
.L221c6d:
	mov r12d, edi
	mov eax, esi
	mov qword ptr [rbp - 216], rax
.L221c79:
	imul rax, r12, 48
	mov rcx, qword ptr [rbp - 104]
	lea r14, [rip + data_25812e]
	lea rbx, [rax + rcx + 1176]
	push 2
	pop r15
	vmovapd xmmword ptr [rbp - 128], xmm2
.L221c99:
	cmp r12, 9
	jae .L221cc1
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r14
	mov ecx, r15d
	xor r8d, r8d
	call set_caption_member
	vmovapd xmm2, xmmword ptr [rbp - 128]
	inc r12
	add rbx, 48
	jmp .L221c99
.L221cc1:
	mov r12, qword ptr [rbp - 216]
	mov rcx, qword ptr [rbp - 104]
	lea r14, [rip + data_25812e]
	imul rax, r12, 48
	lea rbx, [rax + rcx + 1608]
	push 2
	pop r15
.L221ce3:
	cmp r12, 8
	jae .L221d0b
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r14
	mov ecx, r15d
	xor r8d, r8d
	call set_caption_member
	vmovapd xmm2, xmmword ptr [rbp - 128]
	inc r12
	add rbx, 48
	jmp .L221ce3
.L221d0b:
	vaddsd xmm0, xmm2, qword ptr [rip + long_242ab0]
	mov eax, dword ptr [rbp - 92]
	vcvtsd2ss xmm0, xmm0, xmm0
	vmovss dword ptr [rip + browser_overlay_text_offset], xmm0
	inc dword ptr [rip + phone_browser_int_31d720]
	mov dword ptr [rip + browser_page_built_number], eax
.L221d2e:
	add rsp, 280
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size build_text_overlay_window, . - build_text_overlay_window
.endif

// Closes the current paragraph and opens a new one.
.ifndef FROM_C_start_html_paragraph
	.section .text.start_html_paragraph,"ax",@progbits
	.globl start_html_paragraph
	.type start_html_paragraph,@function
start_html_paragraph:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp dword ptr [rdi + 20], 0
	mov rbx, rdi
	je .L2220e4
	lea rsi, [rip + phone_browser_data_25e287]
	mov rdi, rbx
	call append_to_bounded_buffer
	inc dword ptr [rbx + 16]
.L2220e4:
	lea rsi, [rip + aP]
	mov rdi, rbx
	call append_to_bounded_buffer
	mov dword ptr [rbx + 20], 1
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size start_html_paragraph, . - start_html_paragraph
.endif

// Unsure: finds the top and bottom of a recorded item's lines in a text field.
.ifndef FROM_C_measure_item_text_span
	.section .text.measure_item_text_span,"ax",@progbits
	.globl measure_item_text_span
	.type measure_item_text_span,@function
measure_item_text_span:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	movsxd rcx, edx
	mov rax, qword ptr [rip + browser_page_memory]
	vxorps xmm1, xmm1, xmm1
	imul rcx, rcx, 20
	vmovss xmm0, dword ptr [rax + rcx + 1105932]
	vucomiss xmm0, xmm1
	jae .L222296
	lea r13, [rax + rcx + 1105920]
	movzx eax, word ptr [r13]
	cmp rax, 8
	ja .L222296
	imul rax, rax, 48
	movabs rdx, 627065227264
	mov rbx, rdi
	mov rcx, qword ptr [rdx]
	mov ecx, 16664
	add rcx, qword ptr [rdx]
	lea rdx, [rip + aTextheight]
	lea r14, [rsi + rax + 1176]
	mov rsi, r14
	call read_flash_number_member
	mov eax, dword ptr [r13 + 4]
	vmovsd qword ptr [rbp - 56], xmm0
	lea r15, [rbp - 104]
	mov rdi, r15
	lea ecx, [rax + 1]
	cmp ecx, dword ptr [r13 + 8]
	adc eax, 0
	vcvtsi2sd xmm0, xmm15, rax
	call set_flash_number
	lea rdx, [rip + aGetlineindexof]
	push 1
	pop r8
	mov rdi, rbx
	mov rsi, r14
	mov rcx, r15
	call call_flash_int_method
	mov r12d, eax
	mov eax, dword ptr [r13 + 4]
	mov ecx, dword ptr [r13 + 8]
	mov rdi, r15
	lea edx, [rax + 1]
	lea esi, [rcx - 2]
	cmp ecx, edx
	cmovbe esi, eax
	vcvtsi2sd xmm0, xmm15, rsi
	call set_flash_number
	mov rdi, rbx
	mov rsi, r14
	lea rdx, [rip + aGetlineindexof]
	mov rcx, r15
	push 1
	pop r8
	call call_flash_int_method
	mov r15d, eax
	movzx eax, word ptr [r13]
	mov ecx, r12d
	mov rdi, rbx
	mov rsi, r14
	sar ecx, 31
	andn edx, ecx, r12d
	lea r12, [rip + browser_text_overlay_state]
	cmp r15d, edx
	vcvtss2sd xmm0, xmm15, dword ptr [r12 + 4*rax + 44]
	cmovle r15d, edx
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rbp - 56]
	call find_line_top_position
	vaddsd xmm0, xmm0, qword ptr [rbp - 48]
	inc r15d
	mov rdi, rbx
	mov rsi, r14
	mov edx, r15d
	vcvtsd2ss xmm0, xmm0, xmm0
	vmovss dword ptr [r13 + 12], xmm0
	movzx eax, word ptr [r13]
	vcvtss2sd xmm0, xmm15, dword ptr [r12 + 4*rax + 44]
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rbp - 56]
	call find_line_top_position
	vaddsd xmm0, xmm0, qword ptr [rbp - 48]
	vcvtsd2ss xmm1, xmm0, xmm0
	vmovss dword ptr [r13 + 16], xmm1
	vmovss xmm0, dword ptr [r13 + 12]
	vucomiss xmm0, xmm1
	jb .L222296
	vaddss xmm0, xmm0, dword ptr [rip + int_2403cc]
	vmovss dword ptr [r13 + 16], xmm0
.L222296:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size measure_item_text_span, . - measure_item_text_span
.endif

// Binary searches the vertical position where a given text line starts.
.ifndef FROM_C_find_line_top_position
	.section .text.find_line_top_position,"ax",@progbits
	.globl find_line_top_position
	.type find_line_top_position,@function
find_line_top_position:
	test edx, edx
	jle .L222450
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	vaddsd xmm0, xmm0, qword ptr [rip + long_2429a0]
	mov ebx, edx
	mov r14, rsi
	mov r15, rdi
	vxorpd xmm2, xmm2, xmm2
	lea r13, [rbp - 160]
	xor r12d, r12d
.L222390:
	cmp r12d, 15
	ja .L222441
	vsubsd xmm1, xmm0, xmm2
	vucomisd xmm1, qword ptr [rip + long_243b58]
	jbe .L222441
	vmovsd qword ptr [rbp - 64], xmm0
	vaddsd xmm0, xmm2, xmm0
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	mov rdi, r13
	vmovsd qword ptr [rbp - 56], xmm2
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rip + long_243d80]
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 48]
	lea rdi, [rbp - 112]
	call set_flash_number
	mov rdi, r15
	mov rsi, r14
	lea rdx, [rip + aGetlineindexat]
	mov rcx, r13
	push 2
	pop r8
	call call_flash_int_method
	vmovsd xmm0, qword ptr [rip + long_2429a0]
	vmovsd xmm1, qword ptr [rbp - 48]
	mov ecx, 32767
	mov edx, 0
	vucomisd xmm0, xmm1
	vmovapd xmm0, xmm1
	cmova ecx, edx
	test eax, eax
	cmovns ecx, eax
	cmp ecx, ebx
	jl .L222430
	vmovsd xmm2, qword ptr [rbp - 56]
	jmp .L222439
.L222430:
	vmovapd xmm2, xmm0
	vmovsd xmm0, qword ptr [rbp - 64]
.L222439:
	inc r12d
	jmp .L222390
.L222441:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L222450:
	vxorps xmm0, xmm0, xmm0
	ret
	.size find_line_top_position, . - find_line_top_position
.endif
