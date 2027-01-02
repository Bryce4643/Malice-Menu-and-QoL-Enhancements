// The exact code of menu/portals.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Draw job that sets up and renders the extra view through one of up to four portals.
.ifndef FROM_C_draw_portal_view_job
	.section .text.draw_portal_view_job,"ax",@progbits
	.globl draw_portal_view_job
	.type draw_portal_view_job,@function
draw_portal_view_job:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	movzx esi, sil
	mov r15, qword ptr fs:[0]
	xor eax, eax
	mov rbx, rdi
	dec esi
	imul rcx, rsi, 394208
	add rcx, qword ptr [rip + portal_view_buffers]
	cmp esi, 4
	cmovb rax, rcx
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 64], rax
	mov rdi, qword ptr [rip + portal_view_phase_pointer]
	mov r14, qword ptr [rip + portal_draw_job_info]
	movzx ecx, byte ptr [r15 - 324]
	movsxd rax, dword ptr [r14 + 44]
	imul rcx, rcx, 1840
	add rax, rbx
	vmovups ymm0, ymmword ptr [rcx + rax + 192]
	vmovups ymm1, ymmword ptr [rcx + rax + 208]
	lea r12, [rax + rcx]
	vmovups ymmword ptr [rbp - 128], ymm1
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovss xmm1, dword ptr [rcx + rax + 128]
	vmovss xmm0, dword ptr [rcx + rax + 148]
	push 4
	pop rcx
	vmovss xmm2, dword ptr [rip + int_23ffc8]
	vmovss xmm3, dword ptr [rip + int_240918]
.L1cbb:
	cmp rcx, 16
	je .L1d34
	vmovss xmm5, dword ptr [rbp + 4*rcx - 156]
	vmovss xmm4, dword ptr [rbp + 4*rcx - 160]
	vmovss xmm6, dword ptr [rbp + 4*rcx - 152]
	xor eax, eax
	vmulss xmm7, xmm5, xmm5
	vfmadd231ss xmm7, xmm4, xmm4
	vfmadd231ss xmm7, xmm6, xmm6
	vaddss xmm7, xmm7, xmm2
	vmulss xmm7, xmm7, xmm7
	vucomiss xmm3, xmm7
	jbe .L1d6a
	cmp rcx, 12
	mov edx, 0
	cmovne rdx, rcx
	add rcx, 4
	vmulss xmm5, xmm5, dword ptr [rbp + 4*rdx - 140]
	vfmadd231ss xmm5, xmm4, dword ptr [rbp + 4*rdx - 144]
	vfmadd231ss xmm5, xmm6, dword ptr [rbp + 4*rdx - 136]
	vmulss xmm4, xmm5, xmm5
	vucomiss xmm3, xmm4
	ja .L1cbb
	jmp .L1d6a
.L1d34:
	xor eax, eax
	vucomiss xmm1, dword ptr [rip + int_240764]
	jbe .L1d6a
	vmovss xmm2, dword ptr [rip + int_240554]
	vucomiss xmm2, xmm1
	jbe .L1d6a
	vucomiss xmm0, dword ptr [rip + int_240764]
	jbe .L1d6a
	vucomiss xmm2, xmm0
	jbe .L1d6a
	cmp byte ptr [r12 + 1812], 1
	sete al
.L1d6a:
	mov ecx, eax
	xor cl, 1
	movzx ecx, cl
	add dword ptr [rip + portals_int_2cd550], ecx
	mov rcx, qword ptr [rbp - 64]
	or rcx, rdi
	je .L2191
	cmp dword ptr [rip + portal_draw_flags], 0
	setne cl
	and cl, al
	cmp cl, 1
	jne .L215f
	mov qword ptr [rbp - 152], rsi
	mov esi, dword ptr [r14 + 32]
	mov edx, dword ptr [r14 + 40]
	mov qword ptr [rbp - 56], rdi
	mov eax, GAME_CODE_15F6070
	mov rdi, rbx
	vzeroupper
	call rax
	mov eax, GAME_CODE_15E6BB0
	mov rdi, r12
	call rax
	mov rdi, qword ptr [r15 - 40]
	mov esi, dword ptr [r14 + 36]
	mov eax, GAME_CODE_15F5120
	mov qword ptr [rbp - 160], r14
	call rax
	mov eax, GAME_CODE_15EBC30
	xor edi, edi
	call rax
	mov r14, qword ptr [r15 - 40]
	mov r15, qword ptr [r15 - 32]
	test r14, r14
	je .L213e
	cmp r15, r12
	jne .L213e
	lea r12, [r14 + 74216]
	lea r13, [r15 + 1816]
	push 24
	pop rdx
	mov rdi, r12
	mov rsi, r13
	call memcmp
	test eax, eax
	je .L1e66
	mov rax, qword ptr [r13 + 16]
	lea rsi, [r14 + 74328]
	mov qword ptr [r12 + 16], rax
	vmovups xmm0, xmmword ptr [r13]
	vmovups xmmword ptr [r12], xmm0
	push 24
	pop rdx
	mov rdi, r12
	call memcmp
	xor ecx, ecx
	test eax, eax
	mov rax, -134217729
	setne cl
	and rax, qword ptr [r14 + 74672]
	shl ecx, 27
	or rax, rcx
	mov qword ptr [r14 + 74672], rax
.L1e66:
	mov al, byte ptr [r14 + 74268]
	mov byte ptr [rbp - 41], al
	movzx eax, word ptr [r14 + 74270]
	mov word ptr [rbp - 44], ax
	movzx eax, word ptr [r14 + 74280]
	vmovups xmm0, xmmword ptr [r14 + 74176]
	mov word ptr [rbp - 46], ax
	mov rax, qword ptr [rbp - 56]
	vmovaps xmmword ptr [rbp - 224], xmm0
	test rax, rax
	je .L1fc0
	xor r12d, r12d
	lea r13, [rbp - 144]
.L1eb0:
	cmp r12d, 8
	je .L1fc0
	and qword ptr [rbp - 112], 0
	vxorps xmm0, xmm0, xmm0
	mov rdi, r15
	mov esi, r12d
	mov rdx, r13
	vmovups ymmword ptr [rbp - 144], ymm0
	vzeroupper
	call rax
	test eax, eax
	je .L1fc0
	mov eax, dword ptr [rbp - 136]
	cmp eax, 4
	jl .L1fb4
	mov ecx, dword ptr [rbp - 132]
	test cl, 32
	je .L1f57
	mov rdx, qword ptr [rbp - 112]
	movzx eax, word ptr [rdx + 18]
	dec eax
	cmp ax, word ptr [GAME_EBBBC50]
	jae .L1f33
	mov rdi, r14
	xor esi, esi
	movabs rcx, 281474976710655
	mov r8d, 131
	mov eax, GAME_CODE_63F890
	mov byte ptr [r14 + 74020], 1
	call rax
.L1f33:
	mov rsi, qword ptr [GAME_DAFABE0]
	mov rdx, qword ptr [GAME_C31A428]
	mov rdi, r14
	call setup_portal_view_camera
	mov eax, dword ptr [rbp - 136]
	mov ecx, dword ptr [rbp - 132]
.L1f57:
	vmovaps xmm0, xmmword ptr [rbp - 128]
	and dword ptr [rbp - 200], 0
	mov dword ptr [rbp - 196], eax
	mov dword ptr [rbp - 192], ecx
	mov rax, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 144]
	mov rdi, r14
	mov rsi, r15
	lea rdx, [rbp - 200]
	vmovups xmmword ptr [rbp - 188], xmm0
	and dword ptr [rbp - 172], 0
	mov qword ptr [rbp - 168], rax
	call prepare_portal_viewport
	test byte ptr [rbp - 132], 32
	je .L1fb4
	xor edi, edi
	mov eax, GAME_CODE_15EBC30
	call rax
.L1fb4:
	mov rax, qword ptr [rbp - 56]
	inc r12d
	jmp .L1eb0
.L1fc0:
	cmp qword ptr [rbp - 64], 0
	mov r13, r15
	mov qword ptr [rbp - 56], rbx
	je .L2018
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 72]
	xor r15d, r15d
	lea r12, [rax + 32]
	lea rbx, [rcx + 992]
.L1fe4:
	mov rax, qword ptr [rbp - 72]
	mov eax, dword ptr [rax + 4]
	cmp r15, rax
	jae .L2018
	cmp r15, 24
	jae .L2018
	mov eax, dword ptr [r12]
	mov rdi, r14
	mov rsi, r13
	mov rdx, r12
	imul rcx, rax, 24
	add rcx, rbx
	call prepare_portal_viewport
	inc r15
	add r12, 40
	jmp .L1fe4
.L2018:
	mov al, byte ptr [r14 + 74268]
	mov dl, byte ptr [rbp - 41]
	cmp al, dl
	je .L2056
	mov byte ptr [r14 + 74268], dl
	xor ecx, ecx
	mov al, byte ptr [r14 + 74380]
	cmp al, dl
	mov rax, -524289
	setne cl
	and rax, qword ptr [r14 + 74672]
	shl ecx, 19
	or rax, rcx
	mov qword ptr [r14 + 74672], rax
.L2056:
	movzx eax, word ptr [r14 + 74270]
	movzx edx, word ptr [rbp - 44]
	movzx esi, word ptr [rbp - 46]
	mov rbx, qword ptr [rbp - 56]
	cmp ax, dx
	je .L20a2
	mov word ptr [r14 + 74270], dx
	xor ecx, ecx
	movzx eax, word ptr [r14 + 74382]
	cmp ax, dx
	mov rax, -1048577
	setne cl
	and rax, qword ptr [r14 + 74672]
	shl ecx, 20
	or rax, rcx
	mov qword ptr [r14 + 74672], rax
.L20a2:
	movzx ecx, word ptr [r14 + 74280]
	lea rax, [r14 + 74176]
	cmp cx, si
	je .L20e9
	mov word ptr [r14 + 74280], si
	xor edx, edx
	movzx ecx, word ptr [r14 + 74392]
	cmp cx, si
	mov rcx, -2097153
	setne dl
	and rcx, qword ptr [r14 + 74672]
	shl edx, 21
	or rcx, rdx
	mov qword ptr [r14 + 74672], rcx
.L20e9:
	vmovaps xmm0, xmmword ptr [rbp - 224]
	lea r12, [rbp - 144]
	lea rsi, [rip + portals_data_2469b8]
	mov rdi, r12
	vmovups xmmword ptr [rax], xmm0
	or qword ptr [r14 + 74672], 67108864
	call split_position_into_sector
	mov eax, GAME_CODE_1D678A0
	mov rdi, r13
	mov rsi, r12
	call rax
	mov byte ptr [r13 + 1813], 1
	mov al, byte ptr [r14 + 74284]
	cmp al, 1
	jne .L213e
	mov byte ptr [r14 + 74284], 0
.L213e:
	inc dword ptr [rip + portals_int_2cd540]
	mov eax, dword ptr [GAME_EB99614]
	mov dword ptr [rip + portals_int_2cd54c], eax
	mov r14, qword ptr [rbp - 160]
	mov rsi, qword ptr [rbp - 152]
.L215f:
	cmp qword ptr [rbp - 64], 0
	je .L2191
	movsxd rcx, esi
	mov rax, qword ptr [rip + portal_view_buffers]
	imul rcx, rcx, 394208
	mov eax, dword ptr [rax + rcx + 12]
.L217b:
	test eax, eax
	je .L2191
	mov rdx, qword ptr [rip + portal_view_buffers]
	lea esi, [rax - 1]
	lock
	cmpxchg dword ptr [rdx + rcx + 12], esi
	jne .L217b
.L2191:
	mov rdi, rbx
	vzeroupper
	call qword ptr [r14 + 16]
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_portal_view_job, . - draw_portal_view_job
.endif

// Hands camera matrices to a render view and sets its flags.
.ifndef FROM_C_setup_portal_view_camera
	.section .text.setup_portal_view_camera,"ax",@progbits
	.globl setup_portal_view_camera
	.type setup_portal_view_camera,@function
setup_portal_view_camera:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdx
	lea rdx, [rbp - 32]
	xor eax, eax
	test rsi, rsi
	mov r14, rdi
	mov qword ptr [rdx], rsi
	setne al
	push 1
	pop r15
	mov r8d, GAME_CODE_15EBD40
	mov esi, eax
	mov ecx, r15d
	call r8
	mov eax, GAME_CODE_15EB9D0
	mov rdi, r14
	mov rsi, rbx
	mov edx, r15d
	xor ecx, ecx
	call rax
	mov al, 1
	mov byte ptr [r14 + 74284], al
	or byte ptr [r14 + 74674], 64
	mov byte ptr [r14 + 74020], al
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size setup_portal_view_camera, . - setup_portal_view_camera
.endif

// Fills a render viewport from the portal camera position and target data.
.ifndef FROM_C_prepare_portal_viewport
	.section .text.prepare_portal_viewport,"ax",@progbits
	.globl prepare_portal_viewport
	.type prepare_portal_viewport,@function
prepare_portal_viewport:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	lea rbx, [rbp - 144]
	mov r12, rsi
	mov qword ptr [rbp - 48], rdi
	lea rsi, [rdx + 12]
	mov qword ptr [rbp - 72], rcx
	mov r13, rdx
	mov rdi, rbx
	call split_position_into_sector
	mov eax, GAME_CODE_1D678A0
	mov rdi, r12
	mov rsi, rbx
	call rax
	mov byte ptr [r12 + 1813], 0
	mov r14d, GAME_EBBB870
	mov rax, qword ptr [r13 + 32]
	test rax, rax
	je .L22cc
	mov rax, qword ptr [rax + 40]
	mov rbx, qword ptr [rbp - 48]
	test rax, rax
	je .L22d0
	movzx ecx, word ptr [GAME_E7F5192]
	mov r14d, GAME_E7F5190
	test ecx, ecx
	je .L22d0
	mov edx, ecx
	shr edx, 2
	mov rsi, qword ptr [rbx + 8*rdx + 64]
	cmp rsi, rax
	je .L22d0
	mov qword ptr [rbx + 8*rdx + 64], rax
	and cl, 3
	push 1
	pop rax
	shlx rax, rax, rcx
	or qword ptr [rbx + 32], rax
	mov ebx, edx
	mov eax, GAME_CODE_D2E0D0
	xor edx, edx
	mov rdi, qword ptr [rbp - 48]
	mov rsi, rbx
	call rax
	mov rax, qword ptr [rbp - 48]
	mov word ptr [rax + 2*rbx + 25088], 0
.L22cc:
	mov rbx, qword ptr [rbp - 48]
.L22d0:
	mov rdi, qword ptr [GAME_EBBB868]
	movzx edx, byte ptr [r14]
	mov eax, GAME_CODE_15DE090
	mov rsi, rbx
	xor ecx, ecx
	call rax
	mov al, byte ptr [r12 + 1740]
	mov ecx, dword ptr [r13 + 8]
	mov dl, byte ptr [GAME_EB691C6]
	mov sil, byte ptr [rbx + 74268]
	cmp sil, dl
	je .L2338
	mov byte ptr [rbx + 74268], dl
	xor edi, edi
	mov sil, byte ptr [rbx + 74380]
	cmp sil, dl
	mov rdx, -524289
	setne dil
	and rdx, qword ptr [rbx + 74672]
	shl edi, 19
	or rdx, rdi
	mov qword ptr [rbx + 74672], rdx
.L2338:
	xor edx, edx
	test cl, 16
	mov ecx, GAME_E792A52
	mov esi, GAME_EB691C4
	sete dl
	cmove rsi, rcx
	test al, al
	lea rax, [4*rdx + GAME_E792A4C]
	cmovne rax, rsi
	movzx eax, word ptr [rax]
	movzx ecx, word ptr [rbx + 74270]
	cmp cx, ax
	je .L239c
	mov word ptr [rbx + 74270], ax
	xor edx, edx
	movzx ecx, word ptr [rbx + 74382]
	cmp cx, ax
	mov rax, -1048577
	setne dl
	and rax, qword ptr [rbx + 74672]
	shl edx, 20
	or rax, rdx
	mov qword ptr [rbx + 74672], rax
.L239c:
	mov eax, dword ptr [r13 + 8]
	lea rcx, [rip + short_2d0e20]
	and eax, 15
	movzx eax, word ptr [rcx + 2*rax]
	movzx ecx, word ptr [rbx + 74280]
	cmp cx, ax
	je .L23eb
	mov word ptr [rbx + 74280], ax
	xor edx, edx
	movzx ecx, word ptr [rbx + 74392]
	cmp cx, ax
	mov rax, -2097153
	setne dl
	and rax, qword ptr [rbx + 74672]
	shl edx, 21
	or rax, rdx
	mov qword ptr [rbx + 74672], rax
.L23eb:
	mov eax, 18544
.L23f0:
	cmp rax, 18548
	je .L2408
	vmovss xmm0, dword ptr [r13 + 24]
	vmovss dword ptr [rbx + 4*rax], xmm0
	inc rax
	jmp .L23f0
.L2408:
	or qword ptr [rbx + 74672], 67108864
	mov rax, qword ptr [rbx + 74192]
	cmp rax, qword ptr [GAME_EBBB878]
	je .L243a
	mov rax, qword ptr [GAME_EBBB878]
	mov qword ptr [rbx + 74192], rax
	or byte ptr [rbx + 74674], -128
.L243a:
	mov al, byte ptr [rbx + 74285]
	cmp al, 19
	je .L2473
	mov byte ptr [rbx + 74285], 19
	xor ecx, ecx
	mov al, byte ptr [rbx + 74397]
	cmp al, 19
	mov rax, -262145
	setne cl
	and rax, qword ptr [rbx + 74672]
	shl ecx, 18
	or rax, rcx
	mov qword ptr [rbx + 74672], rax
.L2473:
	push 1
	pop rcx
	mov r12, qword ptr [rbp - 48]
	xor r15d, r15d
	mov dword ptr [rbp - 52], 0
	mov qword ptr [rbp - 64], r13
	push 1
	pop r14
.L248c:
	mov ebx, dword ptr [r13 + 4]
	cmp r15d, ebx
	jae .L25e8
	add ebx, dword ptr [rbp - 52]
	mov r13d, dword ptr [r12 + 74000]
	mov eax, 2048
	mov rdi, r12
	cmp ebx, eax
	cmovae ebx, eax
	shl r13d, 2
	mov dword ptr [r13 + GAME_EBBB880], ecx
	mov dword ptr [r13 + GAME_EBBB8B0], ebx
	add r13, GAME_EBBB8E0
	mov dword ptr [r12 + 74688], ecx
	mov esi, ebx
	push 24
	pop rdx
	mov rcx, r13
	mov eax, GAME_CODE_4FC310
	call rax
	test rax, rax
	je .L25e8
	mov ecx, r15d
	imul edx, ebx, 24
	mov rdi, rax
	imul rsi, rcx, 24
	add rsi, qword ptr [rbp - 72]
	.byte 0x67,0xe8,0x36,0xdb,0xff,0xff
	mov ecx, dword ptr [r13]
	mov rdi, r12
	mov esi, ebx
	mov edx, r14d
	mov eax, GAME_CODE_474A50
	call rax
	inc dword ptr [rip + portals_int_2cd544]
	add dword ptr [rip + portals_int_2cd548], ebx
	mov rax, qword ptr [r12 + 75072]
	mov rdx, qword ptr [GAME_E7BED90]
	mov ecx, dword ptr [GAME_E7BEDA4]
	test rax, rax
	setne sil
	test ecx, ecx
	setne dil
	and dil, sil
	cmp dil, 1
	jne .L2595
	mov esi, ecx
	sub rax, rdx
	xor edx, edx
	mov rcx, qword ptr [GAME_E7BED98]
	div rsi
	mov eax, eax
	imul rax, rax, 80
	dec dword ptr [rax + rcx + 32]
	jne .L2595
	add rax, rcx
	mov qword ptr [rax + 64], 0
	mov rcx, qword ptr [r12 + 74112]
	mov qword ptr [rcx], rax
	add rax, 56
	mov qword ptr [r12 + 74112], rax
	inc dword ptr [r12 + 74120]
.L2595:
	xor eax, eax
	and word ptr [r12 + 75060], 61440
	add r15d, 2048
	mov qword ptr [r12 + 75072], rax
	mov qword ptr [r12 + 75112], rax
	mov dword ptr [r12 + 75056], 0
	mov qword ptr [r12 + 74416], rax
	mov qword ptr [r12 + 74696], rax
	add dword ptr [rbp - 52], 4294965248
	mov r13, qword ptr [rbp - 64]
	push 1
	pop rcx
	jmp .L248c
.L25e8:
	mov qword ptr [r12 + 75224], 0
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size prepare_portal_viewport, . - prepare_portal_viewport
.endif

// Builds a matrix with the position split into 32 m sector and offset.
.ifndef FROM_C_split_position_into_sector
	.section .text.split_position_into_sector,"ax",@progbits
	.globl split_position_into_sector
	.type split_position_into_sector,@function
split_position_into_sector:
	vxorps xmm0, xmm0, xmm0
	vmovss xmm1, dword ptr [rip + int_2401d0]
	mov eax, 1065353216
	vmovups ymmword ptr [rdi + 32], ymm0
	vmovups ymmword ptr [rdi + 4], ymm0
	vmovss xmm0, dword ptr [rip + int_240340]
	mov dword ptr [rdi + 40], eax
	mov dword ptr [rdi + 20], eax
	mov dword ptr [rdi], eax
	xor eax, eax
.L2630:
	cmp rax, 2
	je .L265f
	vmovss xmm2, dword ptr [rsi + 4*rax]
	vmulss xmm3, xmm2, xmm0
	vcvttss2si ecx, xmm3
	mov word ptr [rsp + 2*rax - 4], cx
	movsx ecx, cx
	vcvtsi2ss xmm3, xmm15, ecx
	vfmadd132ss xmm3, xmm2, xmm1
	vmovss dword ptr [rdi + 4*rax + 48], xmm3
	inc rax
	jmp .L2630
.L265f:
	vmovss xmm0, dword ptr [rsi + 8]
	vmovss dword ptr [rdi + 56], xmm0
	mov eax, dword ptr [rsp - 4]
	mov dword ptr [rdi + 60], eax
	vzeroupper
	ret
	.size split_position_into_sector, . - split_position_into_sector
.endif

// Finds the game's queued render job and replaces its function with the portal view job.
.ifndef FROM_C_hook_portal_draw_job
	.section .text.hook_portal_draw_job,"ax",@progbits
	.globl hook_portal_draw_job
	.type hook_portal_draw_job,@function
hook_portal_draw_job:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, qword ptr [rip + portal_draw_job_info]
	mov qword ptr [rbp - 48], rdi
	call qword ptr [r12 + 8]
	mov r15, qword ptr [GAME_EAB70A0]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L27d3
	cmp dword ptr [rip + portal_draw_flags], 0
	je .L27d3
	mov r13d, dword ptr [r15 + 1104]
	cmp r13d, 128
	ja .L27d3
	shl r13d, 3
	xor r14d, r14d
.L26d2:
	cmp r14d, -48
	je .L27d3
	lea eax, [r13 + r14]
	and eax, 1016
	mov rbx, qword ptr [r15 + rax + 80]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L2712
	mov rax, qword ptr [rbx + 8]
	cmp rax, qword ptr [r12 + 16]
	jne .L2712
	mov rax, qword ptr [rbx + 16]
	cmp rax, qword ptr [rbp - 48]
	jne .L2712
	cmp dword ptr [rbx + 24], 0
	je .L2718
.L2712:
	add r14d, -8
	jmp .L26d2
.L2718:
	mov ecx, dword ptr [GAME_EB99614]
	mov rax, qword ptr [rip + portal_render_callback]
	mov edx, dword ptr [rip + portal_render_hook_slot]
	mov rdi, qword ptr [rip + portal_view_buffers]
	test edx, edx
	sets sil
	test rdi, rdi
	sete r8b
	or r8b, sil
	jne .L275d
	movsxd rdx, edx
	imul rdx, rdx, 394208
	add rdi, rdx
	mov edx, dword ptr [rdi + 12]
	test edx, edx
	je .L27e2
.L275d:
	push 4
	pop rdx
	mov eax, dword ptr [GAME_EB99614]
.L2767:
	sub edx, 1
	jb .L27b2
	mov ecx, dword ptr [rip + portal_render_hook_slot]
	test ecx, ecx
	js .L27b2
	mov rsi, qword ptr [rip + portal_view_buffers]
	imul rdi, rcx, 394208
	mov dword ptr [rsi + rdi + 16], eax
	lock
	inc dword ptr [rsi + rdi + 12]
	add rsi, rdi
	mov edi, dword ptr [rip + portal_render_hook_slot]
	cmp edi, ecx
	je .L27a0
	lock
	dec dword ptr [rsi + 12]
	jmp .L2767
.L27a0:
	cmp dword ptr [rsi + 4], 0
	je .L27ae
	sub eax, dword ptr [rsi + 8]
	cmp eax, 9
	jb .L27bf
.L27ae:
	lock
	dec dword ptr [rsi + 12]
.L27b2:
	cmp qword ptr [rip + portal_view_phase_pointer], 0
	je .L27d3
	push -1
	pop rcx
.L27bf:
	add ecx, 257
	lea rax, [rip + draw_portal_view_job]
	mov dword ptr [rbx + 24], ecx
	mov qword ptr [rbx + 8], rax
.L27d3:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L27e2:
	mov rdx, qword ptr [rdi + 20]
	mov qword ptr [rdi], rdx
	test rax, rax
	je .L275d
	sub ecx, dword ptr [rip + int_2d0e30]
	cmp ecx, 2
	ja .L275d
	call rax
	jmp .L275d
	.size hook_portal_draw_job, . - hook_portal_draw_job
.endif

// Resets the game's render globals used by the extra portal view.
.ifndef FROM_C_reset_portal_view_globals
	.section .text.reset_portal_view_globals,"ax",@progbits
	.globl reset_portal_view_globals
	.type reset_portal_view_globals,@function
reset_portal_view_globals:
	push -1
	pop rax
	xor ecx, ecx
	mov qword ptr [GAME_C30C078], rax
	mov dword ptr [GAME_C30C110], ecx
	mov qword ptr [GAME_C30C020], rcx
	mov qword ptr [GAME_C30C178], rax
	mov dword ptr [GAME_C30C210], ecx
	mov qword ptr [GAME_C30C120], rcx
	mov dword ptr [GAME_AD1C120], 3
	mov dword ptr [GAME_AD21BF0], 1065353216
	mov qword ptr [GAME_C2D1C70], rcx
	ret
	.size reset_portal_view_globals, . - reset_portal_view_globals
.endif

// Clears portal view buffers and gives the render phase its own table back.
.ifndef FROM_C_remove_portal_view_phase
	.section .text.remove_portal_view_phase,"ax",@progbits
	.globl remove_portal_view_phase
	.type remove_portal_view_phase,@function
remove_portal_view_phase:
	mov eax, GAME_C303ADC
	mov qword ptr [rdi + 1888], 0
.L3a5d:
	lea rcx, [rax - 4]
	cmp rcx, GAME_C3041D9
	jae .L3a80
	mov ecx, dword ptr [rdi + 12]
	shl rcx, 4
	mov dword ptr [rax + rcx], 0
	add rax, 896
	jmp .L3a5d
.L3a80:
	mov rax, qword ptr [rdi]
	lea rcx, [rip + portals_data_2d0e70]
	cmp rax, rcx
	jne .L3a96
	mov qword ptr [rdi], GAME_A5BAFC0
.L3a96:
	and qword ptr [rip + original_portal_phase], 0
	mov dword ptr [rip + is_render_shutdown_started], 0
	ret
	.size remove_portal_view_phase, . - remove_portal_view_phase
.endif

// Copies the camera matrix and clip values out of a viewport structure.
.ifndef FROM_C_copy_viewport_camera_matrix
	.section .text.copy_viewport_camera_matrix,"ax",@progbits
	.globl copy_viewport_camera_matrix
	.type copy_viewport_camera_matrix,@function
copy_viewport_camera_matrix:
	push -3
	pop rax
.L3aac:
	test rax, rax
	je .L3af2
	vmovss xmm0, dword ptr [rdi + 4*rax + 204]
	vmovss dword ptr [rsi + 4*rax + 12], xmm0
	vmovss xmm0, dword ptr [rdi + 4*rax + 220]
	vmovss dword ptr [rsi + 4*rax + 24], xmm0
	vmovss xmm0, dword ptr [rdi + 4*rax + 236]
	vmovss dword ptr [rsi + 4*rax + 36], xmm0
	vmovss xmm0, dword ptr [rdi + 4*rax + 252]
	vmovss dword ptr [rsi + 4*rax + 48], xmm0
	inc rax
	jmp .L3aac
.L3af2:
	vmovss xmm0, dword ptr [rdi + 128]
	vmovss dword ptr [rsi + 48], xmm0
	vmovss xmm0, dword ptr [rdi + 148]
	vmovss dword ptr [rsi + 52], xmm0
	ret
	.size copy_viewport_camera_matrix, . - copy_viewport_camera_matrix
.endif

// Unsure: tests whether two portals face the same way and lie in one plane.
.ifndef FROM_C_are_portals_on_same_plane
	.section .text.are_portals_on_same_plane,"ax",@progbits
	.globl are_portals_on_same_plane
	.type are_portals_on_same_plane,@function
are_portals_on_same_plane:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	vmovss xmm0, dword ptr [rip + int_240138]
	mov rbx, rsi
	mov r15, rdi
	xor eax, eax
.L3b2c:
	cmp rax, 3
	je .L3b5f
	vmovss xmm1, dword ptr [rbx + 4*rax]
	vsubss xmm1, xmm1, dword ptr [r15 + 4*rax]
	vmovss dword ptr [rbp + 4*rax - 76], xmm1
	vmovss xmm1, dword ptr [r15 + 4*rax + 24]
	vaddss xmm1, xmm1, dword ptr [rbx + 4*rax + 24]
	vmulss xmm1, xmm1, xmm0
	vmovss dword ptr [rbp + 4*rax - 64], xmm1
	inc rax
	jmp .L3b2c
.L3b5f:
	vmovss xmm1, dword ptr [rbp - 60]
	vmovss xmm0, dword ptr [rbp - 64]
	lea rdi, [rbp - 76]
	lea r12, [r15 + 36]
	mov rsi, r12
	vmovss dword ptr [rbp - 48], xmm1
	vmulss xmm1, xmm1, dword ptr [rdi + 4]
	vmovss dword ptr [rbp - 52], xmm0
	vfmadd231ss xmm1, xmm0, dword ptr [rdi]
	vmovss xmm0, dword ptr [rbp - 56]
	vfmadd231ss xmm1, xmm0, dword ptr [rdi + 8]
	vmovss dword ptr [rbp - 44], xmm0
	vmovss dword ptr [rbp - 40], xmm1
	call dot_product_3d
	xor r14d, r14d
	cmp byte ptr [r15 + 84], 0
	je .L3c20
	cmp byte ptr [rbx + 84], 0
	je .L3c20
	add rbx, 36
	mov rdi, r12
	vmovss dword ptr [rbp - 36], xmm0
	mov rsi, rbx
	call dot_product_3d
	vucomiss xmm0, dword ptr [rip + int_23fd14]
	jbe .L3c20
	vmovss xmm1, dword ptr [rbp - 48]
	vmovss xmm2, dword ptr [rbp - 52]
	vmovss xmm0, dword ptr [rbp - 40]
	vmulss xmm1, xmm1, xmm1
	vmulss xmm0, xmm0, xmm0
	vfmadd213ss xmm2, xmm2, xmm1
	vmovss xmm1, dword ptr [rbp - 44]
	vfmadd213ss xmm1, xmm1, xmm2
	vmulss xmm1, xmm1, dword ptr [rip + int_240ae8]
	vucomiss xmm1, xmm0
	jbe .L3c20
	vmovss xmm0, dword ptr [rbp - 36]
	vmovss xmm1, dword ptr [rip + int_240ae8]
	xor r14d, r14d
	vmulss xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	seta r14b
.L3c20:
	mov eax, r14d
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size are_portals_on_same_plane, . - are_portals_on_same_plane
.endif

// Projects a portal outline and returns its bounding rectangle on screen.
.ifndef FROM_C_compute_portal_screen_bounds
	.section .text.compute_portal_screen_bounds,"ax",@progbits
	.globl compute_portal_screen_bounds
	.type compute_portal_screen_bounds,@function
compute_portal_screen_bounds:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 936
	lea r13, [rbp - 976]
	mov r14, rsi
	mov r15, rdx
	mov rsi, rdx
	mov r12d, ecx
	mov rbx, rdi
	mov rdx, r13
	call clip_portal_outline_to_screen
	mov rdi, r13
	mov esi, eax
	call get_screen_points_bounds
	vmovaps xmm4, xmm0
	vmovups ymm0, ymmword ptr [rbx]
	vmovups ymm2, ymmword ptr [rbx + 24]
	vmovaps xmm5, xmm1
	vmovups ymmword ptr [rbp - 104], ymm2
	vmovups ymmword ptr [rbp - 128], ymm0
	test r12d, r12d
	je .L3dfc
	xor eax, eax
.L3c92:
	cmp rax, 3
	je .L3cff
	vmovss xmm0, dword ptr [rbx + 4*rax]
	vsubss xmm0, xmm0, dword ptr [r14 + 4*rax]
	vaddss xmm0, xmm0, dword ptr [rbp + 4*rax - 128]
	vmovss dword ptr [rbp + 4*rax - 128], xmm0
	vmovss xmm0, dword ptr [rbx + 4*rax + 12]
	vsubss xmm0, xmm0, dword ptr [r14 + 4*rax + 12]
	vaddss xmm0, xmm0, dword ptr [rbp + 4*rax - 116]
	vmovss dword ptr [rbp + 4*rax - 116], xmm0
	vmovss xmm0, dword ptr [rbx + 4*rax + 24]
	vsubss xmm0, xmm0, dword ptr [r14 + 4*rax + 24]
	vaddss xmm0, xmm0, dword ptr [rbp + 4*rax - 104]
	vmovss dword ptr [rbp + 4*rax - 104], xmm0
	vmovss xmm0, dword ptr [rbx + 4*rax + 36]
	vsubss xmm0, xmm0, dword ptr [r14 + 4*rax + 36]
	vaddss xmm0, xmm0, dword ptr [rbp + 4*rax - 92]
	vmovss dword ptr [rbp + 4*rax - 92], xmm0
	inc rax
	jmp .L3c92
.L3cff:
	lea rdi, [rbp - 128]
	lea rdx, [rbp - 976]
	mov rsi, r15
	vmovaps xmmword ptr [rbp - 144], xmm5
	vmovaps xmmword ptr [rbp - 160], xmm4
	vzeroupper
	call clip_portal_outline_to_screen
	mov ecx, eax
	xor r15d, r15d
	lea r12, [rbp - 60]
	xor r13d, r13d
	sar ecx, 31
	andn r14d, ecx, eax
.L3d39:
	cmp r13, r14
	je .L3db8
	imul rax, r13, 12
	lea rdi, [rbp - 128]
	mov rsi, r12
	vmovss xmm0, dword ptr [rbp + rax - 976]
	vmovss xmm1, dword ptr [rbp + rax - 972]
	call get_ray_from_screen_point
	vmovss xmm1, dword ptr [rip + int_23fc90]
	xor eax, eax
.L3d6a:
	cmp rax, 3
	je .L3d88
	vmovss xmm0, dword ptr [rbp + 4*rax - 60]
	vfmadd213ss xmm0, xmm1, dword ptr [rbp + 4*rax - 92]
	vmovss dword ptr [rbp + 4*rax - 60], xmm0
	inc rax
	jmp .L3d6a
.L3d88:
	mov rdi, rbx
	mov rsi, r12
	lea rdx, [rbp - 48]
	call project_point_to_screen
	test eax, eax
	je .L3db3
	vmovsd xmm0, qword ptr [rbp - 48]
	movsxd r15, r15d
	imul rax, r15, 12
	inc r15d
	vmovsd qword ptr [rbp + rax - 976], xmm0
.L3db3:
	inc r13
	jmp .L3d39
.L3db8:
	lea rdi, [rbp - 976]
	mov esi, r15d
	call get_screen_points_bounds
	vmovaps xmm4, xmmword ptr [rbp - 160]
	vmovaps xmm5, xmmword ptr [rbp - 144]
	test r15d, r15d
	je .L3dfc
	vmovlhps xmm2, xmm0, xmm5
	vmovlhps xmm3, xmm4, xmm1
	vmovlhps xmm0, xmm0, xmm1
	vmovlhps xmm1, xmm4, xmm5
	vcmpltps xmm2, xmm2, xmm3
	vblendvps xmm4, xmm1, xmm0, xmm2
	vshufpd xmm5, xmm4, xmm4, 1
.L3dfc:
	vmovaps xmm0, xmm4
	vmovaps xmm1, xmm5
	add rsp, 936
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size compute_portal_screen_bounds, . - compute_portal_screen_bounds
.endif

// Carries a camera matrix from one portal's frame to the other's.
.ifndef FROM_C_transform_matrix_through_portal
	.section .text.transform_matrix_through_portal,"ax",@progbits
	.globl transform_matrix_through_portal
	.type transform_matrix_through_portal,@function
transform_matrix_through_portal:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rcx
	mov r14, rdx
	mov r15, rsi
	mov r12, rdi
	push 1
	pop r13
	mov ecx, r13d
	mov r8, rbx
	call transform_vector_between_frames
	lea rdx, [r14 + 12]
	lea r8, [rbx + 12]
	mov rdi, r12
	mov rsi, r15
	mov ecx, r13d
	call transform_vector_between_frames
	lea rdx, [r14 + 24]
	lea r8, [rbx + 24]
	mov rdi, r12
	mov rsi, r15
	mov ecx, r13d
	call transform_vector_between_frames
	lea rdx, [r14 + 36]
	lea r8, [rbx + 36]
	mov rdi, r12
	mov rsi, r15
	xor ecx, ecx
	call transform_vector_between_frames
	vmovsd xmm0, qword ptr [r14 + 48]
	vmovsd qword ptr [rbx + 48], xmm0
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size transform_matrix_through_portal, . - transform_matrix_through_portal
.endif

// Turns a 3x4 camera matrix into a full 4x4 matrix.
.ifndef FROM_C_expand_matrix_to_4x4
	.section .text.expand_matrix_to_4x4,"ax",@progbits
	.globl expand_matrix_to_4x4
	.type expand_matrix_to_4x4,@function
expand_matrix_to_4x4:
	push -3
	pop rax
.L3ea0:
	test rax, rax
	je .L3eda
	vmovss xmm0, dword ptr [rdi + 4*rax + 12]
	vmovss dword ptr [rsi + 4*rax + 12], xmm0
	vmovss xmm0, dword ptr [rdi + 4*rax + 24]
	vmovss dword ptr [rsi + 4*rax + 28], xmm0
	vmovss xmm0, dword ptr [rdi + 4*rax + 36]
	vmovss dword ptr [rsi + 4*rax + 44], xmm0
	vmovss xmm0, dword ptr [rdi + 4*rax + 48]
	vmovss dword ptr [rsi + 4*rax + 60], xmm0
	inc rax
	jmp .L3ea0
.L3eda:
	and dword ptr [rsi + 44], 0
	and dword ptr [rsi + 28], 0
	and dword ptr [rsi + 12], 0
	mov dword ptr [rsi + 60], 1065353216
	ret
	.size expand_matrix_to_4x4, . - expand_matrix_to_4x4
.endif

// Thin forwarder to a game function, used in the portal render phase table.
.ifndef FROM_C_forward_portal_phase_step_a
	.section .text.forward_portal_phase_step_a,"ax",@progbits
	.globl forward_portal_phase_step_a
	.type forward_portal_phase_step_a,@function
forward_portal_phase_step_a:
	mov eax, GAME_CODE_289F930
	jmp rax
	.size forward_portal_phase_step_a, . - forward_portal_phase_step_a
.endif

// Second thin forwarder to a game function, used in the portal render phase table.
.ifndef FROM_C_forward_portal_phase_step_b
	.section .text.forward_portal_phase_step_b,"ax",@progbits
	.globl forward_portal_phase_step_b
	.type forward_portal_phase_step_b,@function
forward_portal_phase_step_b:
	mov eax, GAME_CODE_289ED70
	jmp rax
	.size forward_portal_phase_step_b, . - forward_portal_phase_step_b
.endif

// Renders the portal pass, hiding the player body and setting the second camera.
.ifndef FROM_C_execute_portal_render_pass
	.section .text.execute_portal_render_pass,"ax",@progbits
	.globl execute_portal_render_pass
	.type execute_portal_render_pass,@function
execute_portal_render_pass:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, qword ptr [GAME_C30C260]
	mov eax, dword ptr [GAME_EAB6FEC]
	lea rcx, [rip + data_2cd650]
	mov rbx, rdi
	mov r15, qword ptr fs:[0]
	and eax, 1
	imul rax, rax, 376
	mov r12d, dword ptr [rax + rcx + 372]
	test r12d, r12d
	je .L40d7
	mov dword ptr [GAME_DB9C100], 0
	inc dword ptr [rip + portals_int_2cd628]
.L40d7:
	push 43
	pop rsi
	push 1
	pop rdx
	mov eax, GAME_CODE_15F6070
	mov rdi, rbx
	call rax
	mov rdi, qword ptr [r15 - 40]
.if GAME_VERSION == 1002
	push 61
.else
	push 59
.endif
	pop rsi
	mov eax, GAME_CODE_15F5120
	call rax
	mov rdi, qword ptr [rbx + 1888]
	test rdi, rdi
	je .L4111
	cmp byte ptr [rbx + 1877], 1
	jne .L4111
	mov eax, GAME_CODE_15E2EE0
	call rax
.L4111:
	mov r15, qword ptr [r15 - 40]
	test r12d, r12d
	setne al
	test r15, r15
	setne cl
	test r14, r14
	setne dl
	and dl, cl
	and dl, al
	cmp dl, 1
	jne .L4171
	mov rdi, r15
	xor esi, esi
	mov rdx, r14
	call setup_portal_view_camera
	lea rdx, [rip + portals_data_2469d0]
	push 1
	pop rcx
	push 7
	pop r9
	mov eax, GAME_CODE_26EDB90
	vxorps xmm0, xmm0, xmm0
	mov rdi, r15
	xor esi, esi
	mov r8d, ecx
	call rax
	mov al, byte ptr [r15 + 74284]
	cmp al, 1
	jne .L4171
	mov byte ptr [r15 + 74284], 0
.L4171:
	mov eax, GAME_CODE_6859850
	mov rdi, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp rax
	.globl inside_4183
inside_4183:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov eax, GAME_CODE_6859700
	mov rbx, rdi
	call rax
	mov r14, qword ptr [GAME_EAB70A0]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L41c1
	mov eax, dword ptr [r14 + 1104]
	cmp rax, 128
	ja .L41c1
	and eax, 127
	mov r14, qword ptr [r14 + 8*rax + 80]
	jmp .L41c4
.L41c1:
	xor r14d, r14d
.L41c4:
	cmp dword ptr [rip + int_2cd648], 0
	jne .L41d7
	cmp qword ptr [rbx + 1888], 0
	je .L4203
.L41d7:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L4203
	mov rax, qword ptr [r14 + 8]
	cmp rax, GAME_CODE_6859850
	jne .L4203
	mov rax, qword ptr [r14 + 16]
	cmp rax, rbx
	jne .L4203
	lea rax, [rip + execute_portal_render_pass]
	mov qword ptr [r14 + 8], rax
.L4203:
	pop rbx
	pop r14
	pop rbp
	ret
	.size execute_portal_render_pass, . - execute_portal_render_pass
.endif

// Places the two portals, checks their fit and moves things through them.
.ifndef FROM_C_update_portal_gun
	.section .text.update_portal_gun,"ax",@progbits
	.globl update_portal_gun
	.type update_portal_gun,@function
update_portal_gun:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 584
	vmovss xmm0, dword ptr [GAME_EB9961C]
	xor r12d, r12d
	vmovaps xmmword ptr [rbp - 64], xmm0
	xchg dword ptr [rip + portal_shot_request_bits], r12d
	mov al, byte ptr [rip + is_second_portal_open]
	mov cl, byte ptr [rip + is_first_portal_open]
	mov dl, byte ptr [rip + is_portal_gun_armed]
	mov esi, eax
	or sil, cl
	setne sil
	cmp dl, sil
	je .L8eaf8
	xor esi, esi
	test dl, dl
	sete sil
	sete byte ptr [rip + is_portal_gun_armed]
	push 1
	pop rdi
	call set_flag_bits
	mov cl, byte ptr [rip + is_first_portal_open]
	mov al, byte ptr [rip + is_second_portal_open]
.L8eaf8:
	cmp dword ptr [rip + is_portal_gun_enabled], 0
	setne dl
	test cl, cl
	setne sil
	or sil, dl
	test al, al
	setne dl
	or dl, sil
	je .L8ede0
	mov byte ptr [rbp - 112], 1
	cmp dword ptr [rip + is_portal_gun_enabled], 0
	je .L8eb3d
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L8eb3d
	test dword ptr [rip + game_blocking_state_flags], 124
	setne byte ptr [rbp - 112]
.L8eb3d:
	mov dl, byte ptr [GAME_D05CEC0]
	xor r9d, r9d
	test dl, dl
	setne r9b
	xor r8d, r8d
	cmp dword ptr [rip + portals_int_2f2174], r9d
	mov dword ptr [rip + portals_int_2f2174], r9d
	setl r8b
	shl r8d, 2
	or r8d, r12d
	mov ebx, r8d
	and ebx, 4
	shr ebx, 2
	or bl, byte ptr [rbp - 112]
	cmp bl, 1
	jne .L8ebc4
	test cl, cl
	je .L8eb8c
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rip + portals_int_2f1fbc]
	ja .L8eb9e
.L8eb8c:
	test al, al
	je .L8ebc4
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rip + portals_int_2f1fc0]
	jbe .L8ebc4
.L8eb9e:
	mov esi, dword ptr [rip + is_portal_gun_enabled]
	xor edx, edx
	cmp dword ptr [rip + integrity_block_frame], 0
	mov ecx, dword ptr [rip + game_blocking_state_flags]
	lea rdi, [rip + aPortalsShutOnD]
	setne dl
	xor eax, eax
	call write_log_line
.L8ebc4:
	cmp byte ptr [rbp - 112], 0
	je .L8ebde
	xor eax, eax
	mov byte ptr [rip + is_portal_view_passing], al
	mov byte ptr [rip + portal_view_blend_flags], al
	mov byte ptr [rip + portals_byte_2f2028], al
.L8ebde:
	mov eax, dword ptr [rip + teleport_state]
	test eax, eax
	setne cl
	or cl, byte ptr [rbp - 112]
	cmp cl, 1
	jne .L8ec15
	vmovss xmm0, dword ptr [rip + portal_invincibility_time_left]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L8ec15
	lea rdi, [rip + portal_hidden_player]
	call end_portal_invincibility
	mov eax, dword ptr [rip + teleport_state]
.L8ec15:
	test eax, eax
	setne al
	or al, byte ptr [rbp - 112]
	cmp al, 1
	jne .L8ec36
	xor edi, edi
	xor esi, esi
	call hide_player_for_portal_view
	call release_portal_frozen_entity
	mov byte ptr [rip + portals_byte_2f2190], 0
.L8ec36:
	lea rdi, [rbp - 176]
	lea rsi, [rbp - 220]
	call get_player_position
	test eax, eax
	je .L90641
	cmp byte ptr [rbp - 112], 0
	jne .L8ec64
	cmp dword ptr [rip + is_portal_view_blocking], 0
	je .L8fb12
.L8ec64:
	xor r14d, r14d
.L8ec67:
	mov byte ptr [rip + is_portal_shot_held], r14b
	vmovss xmm1, dword ptr [rip + int_240764]
	vxorps xmm2, xmm2, xmm2
	vmovaps xmm3, xmmword ptr [rbp - 64]
	vcmpless xmm0, xmm1, xmm3
	vcmpltss xmm2, xmm2, xmm3
	vandps xmm0, xmm0, xmm1
	vcmpltss xmm1, xmm3, xmm1
	vblendvps xmm1, xmm0, xmm3, xmm1
	vblendvps xmm0, xmm0, xmm1, xmm2
	vmovaps xmmword ptr [rbp - 208], xmm0
	vaddss xmm0, xmm0, dword ptr [rip + portals_int_2f1fc4]
	vmovss dword ptr [rip + portals_int_2f1fc4], xmm0
	test bl, bl
	je .L8ecc9
	xor edi, edi
	call reset_negative_portal_timer
	push 1
	pop rdi
	call reset_negative_portal_timer
.L8ecc9:
	cmp byte ptr [rbp - 112], 0
	je .L8ef2d
.L8ecd3:
	mov al, byte ptr [rbp - 112]
	lea r15, [rip + long_2f1ef8]
	xor ebx, ebx
	mov r14, r15
	xor al, 1
	mov byte ptr [rbp - 73], al
.L8ece7:
	cmp rbx, 2
	je .L8ee06
	cmp byte ptr [r14 + 84], 0
	je .L8edd4
	vmovaps xmm0, xmmword ptr [rbp - 208]
	vaddss xmm0, xmm0, dword ptr [r14 + 80]
	vmovss dword ptr [r14 + 80], xmm0
	cmp dword ptr [rip + portals_int_2f21f8], 0
	je .L8ed34
	vcvtsi2ss xmm1, xmm15, dword ptr [rip + portals_int_2f21f8]
	vucomiss xmm0, xmm1
	jbe .L8ed34
	mov edi, ebx
	call reset_negative_portal_timer
	vmovss xmm0, dword ptr [r14 + 80]
.L8ed34:
	vmovss xmm1, dword ptr [r15 + 4*rbx + 196]
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm1, xmm2
	jae .L8ed57
	call ease_out_with_overshoot
	cmp byte ptr [r14 + 84], 0
	setne al
	jmp .L8ed88
.L8ed57:
	vaddss xmm0, xmm1, dword ptr [rbp - 208]
	vmovss dword ptr [rbp - 64], xmm0
	vmovss dword ptr [r15 + 4*rbx + 196], xmm0
	call compute_portal_pulse
	vmovss xmm1, dword ptr [rip + int_2408d4]
	vucomiss xmm1, dword ptr [rbp - 64]
	seta al
	seta byte ptr [r14 + 84]
.L8ed88:
	vmovsd xmm1, qword ptr [r14 + 56]
	vbroadcastss xmm2, xmm0
	vucomiss xmm0, dword ptr [rip + int_240858]
	vmulps xmm1, xmm2, xmm1
	vxorps xmm2, xmm2, xmm2
	vcmpltss xmm2, xmm0, xmm2
	vmovlps qword ptr [r14 + 48], xmm1
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vminss xmm1, xmm1, xmm0
	vandnps xmm1, xmm2, xmm1
	vmovss dword ptr [r14 + 64], xmm1
	jbe .L8edd4
	test al, al
	je .L8edd4
	mov edi, ebx
	mov rsi, r14
	call draw_portal
.L8edd4:
	inc rbx
	add r14, 92
	jmp .L8ece7
.L8ede0:
	xor edi, edi
	xor esi, esi
	call hide_player_for_portal_view
	call release_portal_frozen_entity
	xor edi, edi
	call set_portal_override_mode
	call clear_both_portals
	mov byte ptr [rip + portal_view_blend_flags], 0
	jmp .L90641
.L8ee06:
	cmp byte ptr [rip + portals_byte_2f2028], 0
	je .L8eee5
	vmovups ymm0, ymmword ptr [rip + portals_data_2f2010]
	vmovups ymmword ptr [rbp - 308], ymm0
	vmovups ymm0, ymmword ptr [rip + portals_block_2f1ff4]
	vmovups ymmword ptr [rbp - 336], ymm0
	vmovups ymm0, ymmword ptr [rip + portals_block_2f1fd4]
	vmovups ymmword ptr [rbp - 368], ymm0
	vmovaps xmm0, xmmword ptr [rbp - 208]
	vaddss xmm1, xmm0, dword ptr [rip + portal_toggle_timer]
	vmovss xmm0, dword ptr [rip + int_240138]
	vucomiss xmm0, xmm1
	vaddss xmm0, xmm1, xmm1
	vmovss dword ptr [rip + portal_toggle_timer], xmm1
	vmovss dword ptr [rbp - 128], xmm1
	vmovss dword ptr [rbp - 288], xmm1
	seta byte ptr [rip + portals_byte_2f2028]
	vzeroupper
	call ease_out_with_overshoot
	vmovss dword ptr [rbp - 64], xmm0
	vmovss xmm0, dword ptr [rbp - 128]
	vmovss xmm1, dword ptr [rip + int_2408d4]
	vaddss xmm0, xmm0, dword ptr [rip + portals_int_240794]
	vmulss xmm0, xmm0, xmm1
	vdivss xmm0, xmm0, xmm1
	call compute_portal_pulse
	vmulss xmm0, xmm0, dword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rbp - 312]
	vucomiss xmm0, dword ptr [rip + int_2403e8]
	vbroadcastss xmm2, xmm0
	vmulps xmm1, xmm1, xmm2
	vmovlps qword ptr [rbp - 320], xmm1
	jbe .L8eee5
	push 2
	pop rdi
	lea rsi, [rbp - 368]
	call draw_portal
.L8eee5:
	cmp byte ptr [rip + is_first_portal_open], 0
	je .L8fa5f
	cmp byte ptr [rip + is_second_portal_open], 0
	je .L8fa5f
	xor eax, eax
	lea r14, [rip + long_2f1ef8]
.L8ef08:
	cmp rax, 3
	je .L8f92f
	vmovss xmm0, dword ptr [r14 + 4*rax]
	vsubss xmm0, xmm0, dword ptr [r14 + 4*rax + 92]
	vmovss dword ptr [rbp + 4*rax - 368], xmm0
	inc rax
	jmp .L8ef08
.L8ef2d:
	push 1
	pop r13
	xor ebx, ebx
	mov dword ptr [rbp - 104], r12d
.L8ef37:
	cmp rbx, 2
	je .L8ecd3
	bt r12d, ebx
	jae .L8f74b
	lea rdi, [rbp - 596]
	lea rsi, [rbp - 528]
	lea rdx, [rbp - 560]
	call get_view_position_and_axes
	vxorps xmm0, xmm0, xmm0
	xor eax, eax
.L8ef6b:
	cmp rax, 3
	je .L8ef92
	vmovss xmm1, dword ptr [rbp + 4*rax - 220]
	vsubss xmm1, xmm1, dword ptr [rbp + 4*rax - 596]
	vfmadd231ss xmm0, xmm1, dword ptr [rbp + 4*rax - 528]
	inc rax
	jmp .L8ef6b
.L8ef92:
	vxorps xmm1, xmm1, xmm1
	xor eax, eax
	vmaxss xmm0, xmm0, xmm1
.L8ef9c:
	cmp rax, 3
	je .L8efc3
	vmovss xmm1, dword ptr [rbp + 4*rax - 528]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rax - 596]
	vmovss dword ptr [rbp + 4*rax - 460], xmm1
	inc rax
	jmp .L8ef9c
.L8efc3:
	xor eax, eax
	test rbx, rbx
	vxorps xmm0, xmm0, xmm0
	vmovsd xmm1, qword ptr [rip + portals_long_241310]
	lea rcx, [rip + portals_data_242d70]
	sete al
	vmovups ymmword ptr [rbp - 308], ymm0
	vmovups ymmword ptr [rbp - 336], ymm0
	vmovups ymmword ptr [rbp - 368], ymm0
	vmovd xmm0, eax
	vpbroadcastb xmm0, xmm0
	vpslld xmm0, xmm0, 31
	vblendvps xmm0, xmm1, xmmword ptr [rip + portals_block_241dc0], xmm0
	vmovlps qword ptr [rbp - 300], xmm0
	vmovss xmm0, dword ptr [rcx + 4*rax]
	vmovss dword ptr [rbp - 292], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 144], xmm0
	mov r14d, dword ptr [rip + portals_int_2cb350]
	mov r15d, dword ptr [rip + portals_int_2cb350]
	vmovsd xmm0, qword ptr [rbp - 560]
	vmovss xmm1, dword ptr [rbp - 552]
	vmovsd qword ptr [rbp - 272], xmm0
	vmovss dword ptr [rbp - 264], xmm1
	vzeroupper
	call get_time_microseconds_16d229
	and dword ptr [rip + portal_raycast_count], 0
	mov dword ptr [rbp - 88], eax
	xor eax, eax
	mov byte ptr [rip + portals_byte_2f2274], 1
.L8f078:
	cmp rax, 3
	je .L8f0a7
	vmovss xmm0, dword ptr [rbp + 4*rax - 528]
	vcvtsi2ss xmm1, xmm15, dword ptr [rip + portals_int_2cb354]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rax - 460]
	vmovss dword ptr [rbp + 4*rax - 244], xmm1
	inc rax
	jmp .L8f078
.L8f0a7:
	vmovd xmm0, r14d
	vpinsrd xmm0, xmm0, r15d, 1
	vcvtdq2ps xmm0, xmm0
	vmulps xmm0, xmm0, xmmword ptr [rip + portals_block_240e30]
	vmovaps xmmword ptr [rbp - 64], xmm0
	call has_free_script_handle_slots
	mov r14d, r13d
	test eax, eax
	je .L8f710
	cmp dword ptr [rip + portals_int_2f2278], 0
	push 31
	pop rdx
	push 17
	pop rax
	cmove edx, eax
	lea rdi, [rbp - 460]
	lea rsi, [rbp - 244]
	lea rcx, [rbp - 176]
	lea r8, [rbp - 192]
	lea r9, [rbp - 144]
	call cast_ray
	mov r14d, r13d
	test eax, eax
	je .L8f710
	vbroadcastss xmm0, dword ptr [rip + int_2403c8]
	lea rdi, [rbp - 144]
	vmulps xmm0, xmm0, xmmword ptr [rbp - 64]
	vmovaps xmmword ptr [rbp - 64], xmm0
	call get_entity_from_handle
	mov r15, rax
	test rax, rax
	je .L8f20f
	mov r14b, byte ptr [r15 + 48]
	mov eax, r14d
	and al, -2
	cmp al, 2
	jne .L8f20f
	mov rdi, r15
	lea rsi, [rbp - 232]
	add rdi, 112
	call get_world_position
	cmp r14b, 2
	jne .L8f1d6
	mov rdi, r15
	lea rsi, [rbp - 448]
	lea rdx, [rbp - 512]
	call get_entity_bounding_box
	test eax, eax
	je .L8f1d6
	lea rcx, [rbp - 436]
	vmovsd xmm0, qword ptr [rbp - 412]
	vbroadcastss xmm1, dword ptr [rip + int_240980]
	mov rax, qword ptr [rcx]
	mov qword ptr [rbp - 272], rax
	mov eax, dword ptr [rcx + 8]
	vaddps xmm0, xmm0, xmm1
	vmovaps xmm1, xmmword ptr [rbp - 64]
	mov dword ptr [rbp - 264], eax
	mov rax, qword ptr [rcx + 36]
	mov qword ptr [rbp - 232], rax
	mov eax, dword ptr [rcx + 44]
	vmaxps xmm1, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 64], xmm1
	mov dword ptr [rbp - 224], eax
.L8f1d6:
	vmovss xmm2, dword ptr [rip + int_23fe10]
	xor eax, eax
.L8f1e0:
	cmp rax, 3
	je .L8f253
	vmovaps xmm0, xmm2
	cmp rax, 2
	je .L8f1f4
	vxorps xmm0, xmm0, xmm0
.L8f1f4:
	vmovss xmm1, dword ptr [rbp + 4*rax - 232]
	vsubss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp + 4*rax - 244], xmm0
	inc rax
	jmp .L8f1e0
.L8f20f:
	vmovsd xmm0, qword ptr [rip + raycast_hit_position_xy]
	vmovss xmm3, dword ptr [rip + int_240138]
	mov qword ptr [rbp - 72], r15
	lea r15, [rbp - 176]
	vmulps xmm1, xmm0, xmm0
	vmovshdup xmm2, xmm1
	vmovss xmm1, dword ptr [rip + raycast_hit_position_z]
	vfmadd231ss xmm2, xmm0, xmm0
	vfmadd231ss xmm2, xmm1, xmm1
	vucomiss xmm3, xmm2
	push 2
	pop r14
	jbe .L8f2b0
	jmp .L8f710
.L8f253:
	vmovshdup xmm0, xmmword ptr [rbp - 64]
	vucomiss xmm0, dword ptr [rip + int_24066c]
	ja .L8f696
	lea rdi, [rbp - 232]
	lea rsi, [rbp - 244]
	push 17
	pop rdx
	lea rcx, [rbp - 144]
	lea r8, [rbp - 192]
	xor r9d, r9d
	call cast_ray
	test eax, eax
	je .L8f696
	vmovsd xmm0, qword ptr [rip + raycast_hit_position_xy]
	vmovss xmm1, dword ptr [rip + raycast_hit_position_z]
	mov qword ptr [rbp - 72], r15
	lea r15, [rbp - 144]
.L8f2b0:
	lea r14, [rbp - 332]
	vmovlps qword ptr [rbp - 332], xmm0
	mov qword ptr [rip + portals_long_2f2280], r15
	vmovss dword ptr [rbp - 324], xmm1
	mov rdi, r14
	call normalize_vector_16d80d
	vmovss xmm0, dword ptr [rbp - 324]
	vmovss xmm1, dword ptr [rip + portals_int_240260]
	lea rdx, [rbp - 272]
	lea rcx, [rip + portals_data_27b830]
	lea rsi, [rbp - 528]
	vucomiss xmm1, xmm0
	seta al
	add al, al
	vucomiss xmm0, dword ptr [rip + portals_int_240a80]
	movzx eax, al
	cmova eax, r13d
	mov r13, r14
	test al, al
	mov byte ptr [rbp - 283], al
	cmove rdx, rcx
	xor r12d, r12d
	mov qword ptr [rbp - 448], rdx
	lea rdx, [rip + data_27d2b8]
	mov qword ptr [rbp - 440], rsi
	mov qword ptr [rbp - 432], rdx
	mov qword ptr [rbp - 424], rcx
.L8f348:
	cmp r12, 4
	je .L8f3df
	mov r14, qword ptr [rbp + 8*r12 - 448]
	mov rsi, r13
	mov rdi, r14
	call dot_product_3d
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	xor eax, eax
	vxorps xmm0, xmm0, xmm1
.L8f374:
	cmp rax, 3
	je .L8f397
	vmovss xmm1, dword ptr [rbp + 4*rax - 332]
	vfmadd213ss xmm1, xmm0, dword ptr [r14 + 4*rax]
	vmovss dword ptr [rbp + 4*rax - 344], xmm1
	inc rax
	jmp .L8f374
.L8f397:
	vmovss xmm1, dword ptr [rbp - 340]
	vmovss xmm0, dword ptr [rbp - 344]
	vmovss xmm2, dword ptr [rbp - 336]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd213ss xmm2, xmm2, xmm1
	vucomiss xmm2, dword ptr [rip + int_240918]
	jbe .L8f3d7
	lea rdi, [rbp - 344]
	call normalize_vector_16d80d
	test eax, eax
	jne .L8f3df
.L8f3d7:
	inc r12
	jmp .L8f348
.L8f3df:
	lea rdi, [rbp - 344]
	mov rsi, r13
	lea rdx, [rbp - 356]
	call cross_product_16d853
	vmovss xmm1, dword ptr [rip + int_240858]
	xor eax, eax
.L8f3ff:
	cmp rax, 3
	je .L8f426
	vmovss xmm0, dword ptr [rbp + 4*rax - 332]
	vfmadd213ss xmm0, xmm1, dword ptr [rbp + 4*rax - 192]
	vmovss dword ptr [rbp + 4*rax - 368], xmm0
	inc rax
	jmp .L8f3ff
.L8f426:
	vmovups ymm1, ymmword ptr [rbp - 352]
	vmovups ymm0, ymmword ptr [rbp - 368]
	xor r12d, r12d
	lea r13, [rip + portals_data_241960]
	xor r14d, r14d
	vmovups ymmword ptr [rbp - 432], ymm1
	vmovups ymmword ptr [rbp - 448], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 128], xmm0
.L8f45c:
	cmp r12, 3
	ja .L8f531
	test r14d, r14d
	jne .L8f531
	vmovups ymm2, ymmword ptr [rbp - 432]
	vmovups ymm3, ymmword ptr [rbp - 448]
	vbroadcastss xmm0, dword ptr [r13]
	xor eax, eax
	lea rcx, [rip + portals_data_242878]
	lea rdi, [rbp - 368]
	vmulps xmm0, xmm0, xmmword ptr [rbp - 64]
	vmovups ymmword ptr [rbp - 352], ymm2
	vmovups ymmword ptr [rbp - 368], ymm3
	movzx esi, byte ptr [rbp - 283]
	vmovshdup xmm1, xmm0
	vmovaps xmmword ptr [rbp - 128], xmm0
	test esi, esi
	sete al
	vmovss xmm2, dword ptr [rcx + 4*rax]
	vzeroupper
	call fit_portal_on_surface
	mov r14d, eax
	lea rcx, [rbp - 176]
	cmp r15, rcx
	je .L8f4e0
	test r14d, r14d
	je .L8f4ec
.L8f4e0:
	inc r12
	add r13, 4
	jmp .L8f45c
.L8f4ec:
	vmovups ymm1, ymmword ptr [rbp - 432]
	vmovups ymm0, ymmword ptr [rbp - 448]
	lea rdi, [rbp - 332]
	lea rsi, [rip + portals_data_27b824]
	vmovups ymmword ptr [rbp - 352], ymm1
	vmovups ymmword ptr [rbp - 368], ymm0
	vzeroupper
	call dot_product_3d
	xor r14d, r14d
	vucomiss xmm0, dword ptr [rip + int_23ffdc]
	seta r14b
.L8f531:
	vzeroupper
	call get_time_microseconds_16d229
	mov r10d, eax
	sub r10d, dword ptr [rbp - 88]
	lea rdx, [rip + portals_data_24af8f]
	lea rax, [rbp - 176]
	mov dword ptr [rip + portals_int_2f1fd0], r10d
	cmp r15, rax
	je .L8f574
	mov rax, qword ptr [rbp - 72]
	lea rdx, [rip + aUnderSomebody]
	cmp byte ptr [rax + 48], 2
	lea rax, [rip + aUnderACar]
	cmove rdx, rax
.L8f574:
	vmovss xmm1, dword ptr [rip + int_240a00]
	movzx r11d, byte ptr [rbp - 283]
	mov r13d, dword ptr [rip + portal_raycast_count]
	lea rdi, [rip + aPortalDSAtDDDC]
	mov esi, ebx
	vmulss xmm3, xmm1, dword ptr [rbp - 188]
	vmulss xmm2, xmm1, dword ptr [rbp - 184]
	vmulss xmm0, xmm1, dword ptr [rbp - 192]
	vcvttss2si r8d, xmm3
	vmulss xmm3, xmm1, dword ptr [rbp - 332]
	vcvttss2si r9d, xmm2
	vmulss xmm2, xmm1, dword ptr [rbp - 328]
	vmulss xmm1, xmm1, dword ptr [rbp - 324]
	vcvttss2si ecx, xmm0
	vcvttss2si eax, xmm3
	mov qword ptr [rbp - 64], rax
	vcvttss2si eax, xmm2
	mov qword ptr [rbp - 88], rax
	vcvttss2si eax, xmm1
	mov qword ptr [rbp - 72], rax
	xor eax, eax
	push r10
	push r13
	push r12
	push r14
	mov r12, r11
	push r11
	push qword ptr [rbp - 72]
	push qword ptr [rbp - 88]
	push qword ptr [rbp - 64]
	call write_log_line
	add rsp, 64
	test r14d, r14d
	je .L8f69c
	lea rax, [rbp - 176]
	cmp r15, rax
	push 1
	pop r13
	je .L8f753
.L8f626:
	vmovaps xmm0, xmmword ptr [rbp - 128]
	mov eax, dword ptr [rip + portals_int_2f1fc8]
	mov r12d, dword ptr [rbp - 104]
	xor r14d, r14d
	lea rcx, [rip + long_2f1ef8]
	inc eax
	mov dword ptr [rip + portals_int_2f1fc8], eax
	vmovlps qword ptr [rbp - 312], xmm0
	mov byte ptr [rbp - 284], 1
	mov dword ptr [rbp - 280], eax
	imul rax, rbx, 92
	vmovups ymm0, ymmword ptr [rbp - 336]
	vmovups ymm2, ymmword ptr [rbp - 368]
	vmovups ymm1, ymmword ptr [rbp - 308]
	vmovups ymmword ptr [rax + rcx + 32], ymm0
	vmovups ymmword ptr [rax + rcx], ymm2
	vmovups ymmword ptr [rax + rcx + 60], ymm1
	mov dword ptr [rcx + 4*rbx + 196], 3212836864
	jmp .L8f710
.L8f696:
	push 2
	pop r14
	jmp .L8f710
.L8f69c:
	vmovups ymm1, ymmword ptr [rbp - 432]
	vmovups ymm0, ymmword ptr [rbp - 448]
	vmovups ymmword ptr [rbp - 352], ymm1
	vmovups ymmword ptr [rbp - 368], ymm0
	vbroadcastss xmm0, dword ptr [rip + int_2407e0]
	vmovlps qword ptr [rbp - 312], xmm0
	mov byte ptr [rbp - 284], 1
	vmovups ymm0, ymmword ptr [rbp - 368]
	vmovups ymm2, ymmword ptr [rbp - 336]
	vmovups ymm1, ymmword ptr [rbp - 308]
	vmovups ymmword ptr [rip + portals_block_2f1ff4], ymm2
	vmovups ymmword ptr [rip + portals_block_2f1fd4], ymm0
	vmovups ymmword ptr [rip + portals_data_2f2010], ymm1
	push 2
	pop r14
	mov r12d, dword ptr [rbp - 104]
	push 1
	pop r13
.L8f710:
	xor eax, eax
	test r14d, r14d
	setne al
	lea edi, [rbx + 2*rax]
	vzeroupper
	call mark_portal_used
	test r14d, r14d
	je .L8f74b
	cmp r14d, 1
	lea rdi, [rip + aNoRoomForAPort]
	lea rax, [rip + aNothingInRange]
	cmove rdi, rax
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L8f74b:
	inc rbx
	jmp .L8ef37
.L8f753:
	test r12b, r12b
	jne .L8f626
	mov eax, ebx
	xor rax, 1
	imul r15, rax, 92
	lea rax, [rip + long_2f1ef8]
	add r15, rax
	cmp byte ptr [r15 + 84], 0
	je .L8f626
	cmp byte ptr [r15 + 85], 0
	jne .L8f626
	lea r14, [r15 + 36]
	lea rdi, [rbp - 332]
	mov rsi, r14
	call dot_product_3d
	vucomiss xmm0, dword ptr [rip + int_240158]
	jbe .L8f626
	vmovsd xmm0, qword ptr [rbp - 368]
	vmovsd xmm1, qword ptr [r15]
	lea r12, [rbp - 232]
	lea rsi, [r15 + 24]
	mov rdi, r12
	vsubps xmm0, xmm0, xmm1
	vmovlps qword ptr [rbp - 232], xmm0
	vmovss xmm0, dword ptr [rbp - 360]
	vsubss xmm0, xmm0, dword ptr [r15 + 8]
	vmovss dword ptr [rbp - 224], xmm0
	call dot_product_3d
	mov rdi, r12
	mov rsi, r14
	vmovaps xmmword ptr [rbp - 64], xmm0
	call dot_product_3d
	vmovups ymm2, ymmword ptr [r15 + 16]
	vmovaps xmm4, xmmword ptr [rbp - 64]
	vmovups ymm1, ymmword ptr [r15]
	xor eax, eax
	vmovups ymmword ptr [rbp - 496], ymm2
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vmovups ymmword ptr [rbp - 512], ymm1
	vxorps xmm1, xmm4, xmm2
	vxorps xmm2, xmm0, xmm2
.L8f82c:
	cmp rax, 3
	je .L8f860
	vmovss xmm3, dword ptr [r14 + 4*rax - 12]
	vfmadd213ss xmm3, xmm1, dword ptr [rbp + 4*rax - 368]
	vfmadd231ss xmm3, xmm2, dword ptr [r14 + 4*rax]
	vmovss dword ptr [rbp + 4*rax - 512], xmm3
	vmovss dword ptr [rbp + 4*rax - 256], xmm3
	inc rax
	jmp .L8f82c
.L8f860:
	vmovss xmm2, dword ptr [rip + int_240694]
	vmulss xmm1, xmm4, xmm4
	vucomiss xmm2, xmm1
	jbe .L8f626
	vmovss xmm1, dword ptr [rip + int_240044]
	vmulss xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .L8f626
	vmovaps xmm0, xmmword ptr [rbp - 128]
	vmovss xmm2, dword ptr [rip + int_2403e8]
	lea rdi, [rbp - 512]
	xor esi, esi
	vmovshdup xmm1, xmm0
	vzeroupper
	call fit_portal_on_surface
	test eax, eax
	je .L8f626
	vmovss xmm0, dword ptr [rbp - 512]
	vucomiss xmm0, dword ptr [rbp - 256]
	jne .L8f626
	jp .L8f626
	vmovss xmm0, dword ptr [rbp - 508]
	vucomiss xmm0, dword ptr [rbp - 252]
	jne .L8f626
	jp .L8f626
	vmovss xmm0, dword ptr [rbp - 504]
	vucomiss xmm0, dword ptr [rbp - 248]
	jne .L8f626
	jp .L8f626
	vmovups ymm1, ymmword ptr [rbp - 496]
	vmovups ymm0, ymmword ptr [rbp - 512]
	vmovups ymmword ptr [rbp - 352], ymm1
	vmovups ymmword ptr [rbp - 368], ymm0
	jmp .L8f626
.L8f92f:
	vmovss xmm1, dword ptr [rbp - 364]
	vmovss xmm0, dword ptr [rbp - 368]
	vmovss xmm2, dword ptr [rbp - 360]
	mov r12d, 150
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd213ss xmm2, xmm2, xmm1
	vucomiss xmm2, dword ptr [rip + portals_int_240074]
	vmovss xmm2, dword ptr [rip + int_23ffe0]
	seta al
	seta byte ptr [rip + is_portal_crossing_enabled]
	xor r15d, r15d
	push 3
	pop rbx
	mov r13, r14
.L8f97e:
	cmp r15, 1
	ja .L8fa5f
	test al, al
	je .L8fa5f
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rip + portals_int_2f21fc]
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov edx, 300
	cmove edx, r12d
	cmp ecx, edx
	jbe .L8fa5f
	xor ecx, ecx
.L8f9b6:
	cmp rcx, 3
	je .L8f9da
	vmovss xmm0, dword ptr [r13 + 4*rcx]
	vsubss xmm0, xmm0, dword ptr [rbp + 4*rcx - 220]
	vmovss dword ptr [rbp + 4*rcx - 448], xmm0
	inc rcx
	jmp .L8f9b6
.L8f9da:
	vmovss xmm1, dword ptr [rbp - 444]
	vmovss xmm0, dword ptr [rbp - 448]
	vmovss xmm3, dword ptr [rbp - 440]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd213ss xmm3, xmm3, xmm1
	vucomiss xmm2, xmm3
	jbe .L8fa53
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rcx, r15
	xor rcx, 1
	mov dword ptr [rip + portals_int_2f21fc], eax
	imul rax, rcx, 92
	mov edx, dword ptr [rax + r14]
	mov ecx, dword ptr [rax + r14 + 4]
	sub rsp, 8
	mov edi, NATIVE_ADD_PREFETCH_AREA
	mov r8d, 1106247680
	mov esi, ebx
	xor r9d, r9d
	push 0
	call call_native_with_arguments
	vmovss xmm2, dword ptr [rip + int_23ffe0]
	add rsp, 16
	mov al, byte ptr [rip + is_portal_crossing_enabled]
.L8fa53:
	inc r15
	add r13, 92
	jmp .L8f97e
.L8fa5f:
	cmp byte ptr [rbp - 112], 0
	jne .L8fb74
	lea rdi, [rbp - 176]
	call get_entity_from_handle
	cmp byte ptr [rip + portals_byte_2f1fb0], 0
	mov qword ptr [rbp - 104], rax
	mov dword ptr [rbp - 560], 2
	je .L8fb74
	cmp dword ptr [rip + teleport_state], 0
	jne .L8fb74
	lea rdi, [rbp - 176]
	lea rsi, [rbp - 192]
	call get_ped_vehicle
	test rax, rax
	je .L8fb5a
	lea rdi, [rbp - 192]
	call get_entity_from_handle
	test rax, rax
	je .L8fb5a
	mov rdi, rax
	mov r15, rax
	call is_entity_vehicle
	mov qword ptr [rbp - 72], r15
	test eax, eax
	je .L8fb67
	cmp byte ptr [rip + is_portal_crossing_enabled], 0
	je .L90927
	push 1
	pop rsi
	vmovaps xmm0, xmmword ptr [rbp - 208]
	lea rdx, [rbp - 560]
	mov rdi, r15
	call teleport_entity_through_portal
	test eax, eax
	je .L8fb67
	jmp .L8fb74
.L8fb12:
	lea rdi, [rbp - 176]
	call get_vehicle_ped_is_in
	mov r14b, 1
	test eax, eax
	je .L8ec67
	lea rdi, [rbp - 176]
	call get_vehicle_ped_is_in
	cmp eax, 1435859023
	je .L8ec67
	lea rdi, [rbp - 176]
	call get_vehicle_ped_is_in
	cmp eax, 2725352035
	sete r14b
	jmp .L8ec67
.L8fb5a:
	call release_portal_frozen_entity
	mov qword ptr [rbp - 72], 0
.L8fb67:
	cmp byte ptr [rip + is_portal_crossing_enabled], 0
	je .L90656
.L8fb74:
	cmp dword ptr [rip + portals_int_2cb34c], 0
	setne al
	cmp byte ptr [rip + is_first_portal_open], 0
	setne cl
	and cl, al
	cmp byte ptr [rip + is_second_portal_open], 0
	setne al
	cmp byte ptr [rip + is_portal_crossing_enabled], 0
	sete dl
	and dl, al
	and dl, cl
	and dl, byte ptr [rbp - 73]
	movzx edi, dl
	call set_portal_override_mode
	cmp byte ptr [rbp - 112], 0
	jne .L8fd14
	lea rdi, [rbp - 176]
	and dword ptr [rbp - 224], 0
	and qword ptr [rbp - 232], 0
	and dword ptr [rbp - 248], 0
	movabs rax, 4575657221408423936
	vmovaps xmm0, xmmword ptr [rdi]
	mov qword ptr [rbp - 256], rax
	vmovaps xmmword ptr [rbp - 448], xmm0
	and qword ptr [rbp - 432], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 368], ymm0
	vzeroupper
	call get_entity_from_handle
	vmovss xmm1, dword ptr [rip + int_240038]
	mov rbx, rax
	mov al, byte ptr [rip + portals_byte_2f1fb0]
	mov rcx, -184
	xor edx, edx
	lea r15, [rip + long_2f1ef8]
	vxorps xmm0, xmm0, xmm0
.L8fc32:
	test rcx, rcx
	je .L8fc6b
	test al, al
	je .L8fc5b
	vucomiss xmm0, dword ptr [r15 + 4*rdx + 196]
	jbe .L8fc5b
	vmovss xmm2, dword ptr [rcx + r15 + 264]
	vucomiss xmm2, xmm1
	setae sil
	jmp .L8fc5d
.L8fc5b:
	xor esi, esi
.L8fc5d:
	mov byte ptr [rbp + rdx - 90], sil
	inc rdx
	add rcx, 92
	jmp .L8fc32
.L8fc6b:
	test rbx, rbx
	setne cl
	test al, al
	setne al
	test cl, al
	je .L8fc95
	mov eax, dword ptr [rip + teleport_state]
	or eax, dword ptr [rip + is_portal_view_blocking]
	jne .L8fc95
	cmp dword ptr [rip + is_map_switch_streaming], 0
	je .L90842
.L8fc95:
	lea rdi, [rbp - 176]
	xor esi, esi
	call hide_player_for_portal_view
	mov byte ptr [rip + portals_byte_2f2190], 0
.L8fcaa:
	cmp dword ptr [rip + portals_int_2f2200], 0
	je .L8fd14
	cmp byte ptr [rip + portals_byte_2f1fb0], 0
	je .L8fd14
	cmp byte ptr [rip + is_portal_crossing_enabled], 0
	jne .L8fd14
	cmp byte ptr [rip + is_portal_shot_held], 0
	jne .L8fd14
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + portals_int_2f23fc]
	xor ecx, ecx
	cmp dword ptr [rip + is_frame_rate_high], 0
	setne cl
	lea ecx, [rcx + 2*rcx + 3]
	cmp eax, ecx
	jb .L8fd14
	xor ebx, ebx
	lea rsi, [rbp - 176]
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_SHOOTING
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L90ad3
.L8fd14:
	cmp byte ptr [rip + portals_byte_2f2190], 0
	lea rcx, [rip + portal_exit_local_position]
	lea rax, [rbp - 220]
	lea rdi, [rbp - 176]
	cmove rcx, rax
	mov qword ptr [rbp - 208], rcx
	call get_entity_from_handle
	mov r15b, byte ptr [rip + portals_byte_2f1fb0]
	lea rbx, [rip + long_2f1ef8]
	mov qword ptr [rbp - 128], rax
	push -1
	pop r12
	vmovss xmm1, dword ptr [rip + int_24003c]
	mov r14b, byte ptr [rip + is_portal_crossing_enabled]
	xor r13d, r13d
.L8fd68:
	cmp r13, 2
	setae al
	or al, byte ptr [rbp - 112]
	jne .L8fde2
	test r15b, r15b
	je .L8fde2
	test r14b, r14b
	jne .L8fde2
	cmp dword ptr [rip + is_portal_view_blocking], 0
	jne .L8fde2
	mov rsi, qword ptr [rbp - 208]
	mov rdi, rbx
	lea rdx, [rbp - 192]
	vmovss dword ptr [rbp - 64], xmm1
	call to_portal_local_coordinates
	vmovss xmm1, dword ptr [rbp - 188]
	vmovss xmm0, dword ptr [rbp - 192]
	vmovss xmm2, dword ptr [rbp - 184]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd213ss xmm2, xmm2, xmm1
	vmovss xmm1, dword ptr [rbp - 64]
	vucomiss xmm1, xmm2
	vminss xmm1, xmm2, xmm1
	cmova r12d, r13d
	inc r13
	add rbx, 92
	jmp .L8fd68
.L8fde2:
	mov eax, dword ptr [rip + portals_int_2f2400]
	mov esi, r12d
	sar esi, 31
	inc eax
	and eax, esi
	mov dword ptr [rip + portals_int_2f2400], eax
	cmp eax, 151
	mov dword ptr [rip + int_2cd9b0], 0
	setb al
	cmp qword ptr [rbp - 128], 0
	mov dl, byte ptr [rbp - 73]
	setne cl
	and dl, cl
	and dl, al
	cmp dl, 1
	jne .L90216
	lea r14, [rip + portal_records]
	xor r15d, r15d
	mov dword ptr [rbp - 88], esi
.L8fe2f:
	cmp r15, 304
	jae .L90220
	lea r13, [r15 + r14 + 8]
	cmp byte ptr [r13 - 4], 2
	jne .L8fe64
	mov rdi, r13
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	jne .L8fe64
	and word ptr [r15 + r14 + 4], 0
	and dword ptr [r15 + r14], 0
.L8fe64:
	test r12d, r12d
	js .L901ff
	mov al, byte ptr [r15 + r14 + 4]
	cmp al, 1
	jg .L901ff
	vmovaps xmm0, xmmword ptr [rbp - 176]
	vxorps xmm1, xmm1, xmm1
	lea rcx, [r14 + r15]
	mov qword ptr [rbp - 64], rcx
	vmovups ymmword ptr [rbp - 368], ymm1
	vmovups ymmword ptr [rbp - 448], ymm1
	vmovaps xmmword ptr [rbp - 512], xmm0
	and qword ptr [rbp - 496], 0
	cmp al, 1
	jne .L8ff92
	lea rdi, [rbp - 176]
	vzeroupper
	call get_entity_from_handle
	mov rdi, qword ptr [r15 + r14 + 24]
	mov qword ptr [rbp - 112], rax
	call find_item_table_index
	mov ebx, eax
	mov rdx, qword ptr [r15 + r14 + 40]
	mov eax, dword ptr [r15 + r14 + 48]
	mov edi, NATIVE_HAS_OUTFIT_REQUEST_LOADED
	lea rsi, [rbp - 512]
	mov qword ptr [rbp - 512], rdx
	mov qword ptr [rbp - 504], rax
	push 2
	pop rdx
	lea rcx, [rbp - 448]
	call call_native_guarded
	test byte ptr [rbp - 448], 1
	je .L900c9
	mov rsi, qword ptr [r15 + r14 + 24]
	mov edi, NATIVE_HAS_MODEL_LOADED
	call call_native_one_argument
	test ebx, ebx
	setne cl
	cmp qword ptr [rbp - 112], 0
	setne dl
	and dl, al
	and dl, cl
	cmp dl, 1
	jne .L900c9
	call has_free_script_handle_slots
	test eax, eax
	je .L900c9
	vmovsd xmm0, qword ptr [rip + long_2f1ef8]
	mov rdx, qword ptr [rbp - 112]
	lea rcx, [r15 + r14 + 40]
	mov edi, ebx
	lea rsi, [rbp - 144]
	vmovsd qword ptr [rbp - 144], xmm0
	vmovss xmm0, dword ptr [rip + int_23fc94]
	vaddss xmm0, xmm0, dword ptr [rip + portals_int_2f1f00]
	vmovss dword ptr [rbp - 136], xmm0
	call create_explosion
	mov rbx, rax
	jmp .L900e1
.L8ff92:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov ecx, dword ptr [r15 + r14 + 36]
	test ecx, ecx
	je .L8ffac
	sub eax, ecx
	cmp eax, 60
	jb .L901ff
.L8ffac:
	mov eax, dword ptr [rip + menu_frame_counter]
	lea rdi, [rbp - 176]
	or eax, 1
	mov dword ptr [r15 + r14 + 36], eax
	vzeroupper
	call get_model_hash_by_handle
	mov qword ptr [r15 + r14 + 24], rax
	test rax, rax
	je .L901ff
	mov rdi, rax
	call is_model_allowed
	test eax, eax
	jne .L901ff
	mov edi, NATIVE_REQUEST_OUTFIT_COLLECTION
	xor esi, esi
	xor edx, edx
	lea rcx, [rbp - 448]
	call call_native_guarded
	mov rax, qword ptr [rbp - 448]
	mov dword ptr [r15 + r14 + 32], eax
	cmp ax, -1
	je .L901ff
	and qword ptr [rbp - 448], 0
	mov eax, eax
	mov byte ptr [r15 + r14 + 6], 1
	mov edi, NATIVE_COPY_PED_OUTFIT_TO_COLLECTION
	lea rsi, [rbp - 512]
	mov qword ptr [rbp - 496], rax
	push 3
	pop rdx
	lea rcx, [rbp - 448]
	call call_native_guarded
	test byte ptr [rbp - 448], 1
	je .L9020b
	mov esi, dword ptr [r15 + r14 + 32]
	lea rdi, [rbp - 176]
	call capture_and_repair_outfit
	test byte ptr [rbp - 448], 1
	je .L9020b
	mov edi, dword ptr [r15 + r14 + 32]
	sub rsp, 64
	vmovups ymm0, ymmword ptr [rbp - 368]
	vmovups ymmword ptr [rsp + 32], ymm0
	vmovups ymmword ptr [rsp], ymm0
	push 6
	pop rsi
	mov eax, GAME_CODE_6048470
	vzeroupper
	call rax
	add rsp, 64
	test al, al
	je .L9020b
	mov eax, dword ptr [r15 + r14 + 32]
	movzx eax, ax
	shl eax, 7
	vmovups xmm0, xmmword ptr [rax + GAME_B506570]
	vmovups xmmword ptr [r15 + r14 + 40], xmm0
	mov byte ptr [r15 + r14 + 4], 1
	jmp .L901ff
.L900c9:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [r15 + r14 + 36]
	cmp eax, 300
	jb .L901ff
	xor ebx, ebx
.L900e1:
	mov rdi, qword ptr [rbp - 64]
	call release_portal_native_handle
	xor esi, esi
	cmp r15, 152
	mov byte ptr [r15 + r14 + 4], 0
	lea rdx, [rip + data_247418]
	lea rax, [rip + portals_data_257320]
	lea rdi, [rip + aPortalDoubleDS]
	setae sil
	test rbx, rbx
	mov ecx, dword ptr [rip + menu_frame_counter]
	cmove rdx, rax
	sub ecx, dword ptr [r15 + r14 + 36]
	xor eax, eax
	call write_log_line
	mov eax, dword ptr [rip + menu_frame_counter]
	or eax, 1
	mov dword ptr [r15 + r14 + 36], eax
	test rbx, rbx
	je .L901ff
	mov rdi, rbx
	mov rsi, r13
	call get_entity_script_handle
	mov byte ptr [r15 + r14 + 4], 2
	mov edi, NATIVE_SET_ENTITY_VISIBLE
	mov rsi, r13
	push 3
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	mov rsi, r13
	push 3
	pop rdx
	push 1
	pop rcx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	mov rsi, r13
	push 3
	pop rdx
	push 1
	pop rcx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rdx, qword ptr [r15 + r14 + 8]
	mov rcx, qword ptr [r15 + r14 + 16]
	sub rsp, 8
	mov edi, NATIVE_SET_ENTITY_COMPLETELY_DISABLE_COLLISION
	push 4
	pop rsi
	xor r8d, r8d
	xor r9d, r9d
	push 0
	call call_native_with_arguments
	pop rcx
	pop rdx
	mov rdx, qword ptr [r15 + r14 + 8]
	mov rcx, qword ptr [r15 + r14 + 16]
	sub rsp, 8
	mov edi, NATIVE_SET_PED_GRAVITY
	push 3
	pop rsi
	xor r8d, r8d
	xor r9d, r9d
	push 0
	call call_native_with_arguments
	pop rcx
	pop rdx
	mov rdi, r13
	call set_ped_hostile_flags
	mov eax, dword ptr [rbx + 156]
	mov dword ptr [r15 + r14], eax
	inc dword ptr [rip + int_2d0db0]
.L901ff:
	add r15, 152
	jmp .L8fe2f
.L9020b:
	lea rdi, [r14 + r15]
	call release_portal_native_handle
	jmp .L901ff
.L90216:
	call clear_both_portals
	jmp .L904b5
.L90220:
	mov eax, dword ptr [rbp - 88]
	mov r15, r14
	lea rcx, [rip + long_2f1ef8]
	mov rsi, qword ptr [rbp - 208]
	lea rbx, [rbp - 192]
	andn r14d, eax, r12d
	imul rax, r14, 92
	mov edx, r14d
	xor edx, 1
	imul rdx, rdx, 92
	vmovups ymm1, ymmword ptr [rax + rcx + 16]
	vmovups ymm0, ymmword ptr [rax + rcx]
	lea r13, [rcx + rax]
	mov rdi, r13
	add rdx, rcx
	mov qword ptr [rbp - 112], rdx
	mov rdx, rbx
	vmovups ymmword ptr [rbp - 352], ymm1
	vmovups ymmword ptr [rbp - 368], ymm0
	vzeroupper
	call to_portal_local_coordinates
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	vmovss xmm1, dword ptr [rbx + 8]
	vmovss xmm2, dword ptr [rip + int_23ffdc]
	vandps xmm0, xmm1, xmm0
	vucomiss xmm2, xmm0
	jbe .L902e3
	vmovss xmm0, dword ptr [rip + int_24005c]
	lea rsi, [rbp - 192]
	mov rdi, r13
	call is_inside_portal_ellipse
	test eax, eax
	je .L902e3
	vmovss xmm0, dword ptr [r13 + 64]
	vucomiss xmm0, dword ptr [rip + int_23fd1c]
	jbe .L902e3
	mov rax, qword ptr [rbp - 112]
	vmovss xmm0, dword ptr [rax + 64]
	vucomiss xmm0, dword ptr [rip + int_23fd1c]
	seta cl
	jmp .L902e5
.L902e3:
	xor ecx, ecx
.L902e5:
	push 3
	pop rax
.L902e8:
	cmp rax, 6
	je .L90303
	xor byte ptr [rbp + 4*rax - 365], -128
	xor byte ptr [rbp + 4*rax - 341], -128
	inc rax
	jmp .L902e8
.L90303:
	movzx eax, cl
	mov dword ptr [rbp - 72], ecx
	imul rcx, r14, 152
	add qword ptr [rbp - 128], 80
	xor r12d, r12d
	mov rbx, r15
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 88], rcx
.L90323:
	cmp r12, 304
	je .L90489
	cmp byte ptr [r12 + rbx + 4], 2
	jne .L9047d
	cmp qword ptr [rbp - 88], r12
	mov r14, qword ptr [rbp - 112]
	mov rdx, qword ptr [rbp - 208]
	lea rax, [rbp - 368]
	mov rdi, r13
	lea r8, [rbp - 448]
	cmove r14, rax
	xor ecx, ecx
	mov rsi, r14
	vzeroupper
	call transform_vector_between_frames
	mov rdx, qword ptr [rbp - 128]
	mov rdi, r13
	mov rsi, r14
	push 1
	pop rcx
	lea r8, [rbp - 512]
	call transform_vector_between_frames
	mov rdi, r13
	mov rsi, r14
	lea rdx, [rip + data_27e408]
	push 1
	pop rcx
	lea r15, [rbp - 144]
	mov r8, r15
	call transform_vector_between_frames
	lea rdi, [rbp - 512]
	mov rsi, r15
	mov rdx, rdi
	call get_flat_exit_direction
	lea r15, [r12 + rbx + 8]
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	mov rsi, r15
	push 8
	pop rdx
	lea rcx, [rbp - 448]
	push 1
	pop r8
	xor r9d, r9d
	call call_native_with_position
	lea rdi, [rbp - 512]
	call get_heading_from_direction
	vmovd ecx, xmm0
	mov edi, NATIVE_SET_ENTITY_HEADING
	mov rsi, r15
	push 3
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	lea rdi, [rip + portal_pair_state]
	call try_lock_spinlock
	test eax, eax
	je .L9044d
	vmovups ymm1, ymmword ptr [r13 + 16]
	vmovups ymm0, ymmword ptr [r13]
	vmovups ymm2, ymmword ptr [r14]
	vmovups ymmword ptr [r12 + rbx + 72], ymm1
	vmovups ymm1, ymmword ptr [r14 + 16]
	vmovups ymmword ptr [r12 + rbx + 56], ymm0
	vmovups ymmword ptr [r12 + rbx + 104], ymm2
	vmovups ymmword ptr [r12 + rbx + 120], ymm1
	mov dword ptr [rip + portal_pair_state], 0
.L9044d:
	movsx eax, byte ptr [r12 + rbx + 5]
	cmp dword ptr [rbp - 64], eax
	je .L9047d
	mov edi, NATIVE_SET_ENTITY_VISIBLE
	mov rsi, r15
	push 3
	pop rdx
	mov r14, qword ptr [rbp - 64]
	xor r8d, r8d
	xor r9d, r9d
	mov rcx, r14
	vzeroupper
	call call_native_int
	mov byte ptr [r12 + rbx + 5], r14b
.L9047d:
	add r12, 152
	jmp .L90323
.L90489:
	cmp byte ptr [rbp - 72], 0
	vxorps xmm0, xmm0, xmm0
	je .L904ad
	vzeroupper
	call are_both_portals_placed
	test eax, eax
	je .L904a5
	vxorps xmm0, xmm0, xmm0
	jmp .L904ad
.L904a5:
	vmovss xmm0, dword ptr [rip + int_23ff64]
.L904ad:
	vmovss dword ptr [rip + int_2cd9b0], xmm0
.L904b5:
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vmovss xmm1, dword ptr [rip + data_2f2040]
	vmovss xmm2, dword ptr [rip + portal_view_forward_axis]
	vmovss xmm3, dword ptr [rbp - 220]
	vmovss xmm4, dword ptr [rbp - 216]
	vmovss xmm6, dword ptr [rbp - 212]
	vbroadcastss xmm9, dword ptr [rip + int_23ffc8]
	vmovss xmm10, dword ptr [rip + int_2402e8]
	vxorps xmm5, xmm5, xmm5
	xor eax, eax
	lea rcx, [rip + long_2f1ef8]
	vxorps xmm11, xmm11, xmm11
	vxorps xmm7, xmm7, xmm7
	vxorps xmm1, xmm1, xmm0
.L90511:
	cmp rax, 184
	je .L905d0
	vmovss xmm12, dword ptr [rax + rcx]
	cmp byte ptr [rax + rcx + 84], 0
	vsubss xmm13, xmm12, xmm3
	vmovss xmm12, dword ptr [rax + rcx + 4]
	vsubss xmm14, xmm12, xmm4
	vmovss xmm12, dword ptr [rax + rcx + 8]
	vmulss xmm15, xmm14, xmm14
	vfmadd231ss xmm15, xmm13, xmm13
	vsubss xmm12, xmm12, xmm6
	vfmadd231ss xmm15, xmm12, xmm12
	vsqrtss xmm15, xmm15, xmm15
	je .L90583
	vdivss xmm12, xmm15, xmm10
	vmovss xmm8, dword ptr [rip + int_23fd10]
	vaddss xmm12, xmm12, xmm8
	vminss xmm8, xmm8, xmm12
	vcmpltss xmm12, xmm12, xmm5
	vandnps xmm8, xmm12, xmm8
	vmulss xmm8, xmm8, dword ptr [rax + rcx + 64]
	vmulss xmm12, xmm8, xmm8
	jmp .L90588
.L90583:
	vxorps xmm12, xmm12, xmm12
.L90588:
	vucomiss xmm12, xmm7
	jbe .L905c7
	vaddss xmm8, xmm15, dword ptr [rip + int_240138]
	vmulss xmm7, xmm14, xmm2
	vfmadd213ss xmm13, xmm1, xmm7
	vxorps xmm7, xmm13, xmm0
	vdivss xmm7, xmm7, xmm8
	vmovss xmm8, dword ptr [rip + int_23fd10]
	vminss xmm8, xmm8, xmm7
	vcmpltss xmm7, xmm7, dword ptr [rip + int_23ffc8]
	vblendvps xmm11, xmm8, xmm9, xmm7
	vmovaps xmm7, xmm12
.L905c7:
	add rax, 92
	jmp .L90511
.L905d0:
	vmovss dword ptr [rip + portal_hum_volume], xmm7
	vmovss dword ptr [rip + int_2d8ecc], xmm11
	lea rsi, [rip + long_2f1ef8]
	lea rdi, [rip + data_2d0f3c]
	inc dword ptr [rip + portals_int_2f1fb8]
	cmp byte ptr [rip + is_first_portal_open], 0
	setne al
	cmp byte ptr [rip + is_second_portal_open], 0
	setne cl
	and cl, al
	mov byte ptr [rip + portals_byte_2f1fb0], cl
	mov ecx, 196
	cmp dword ptr [rip + is_portal_teleport_forced], 0
	setne byte ptr [rip + portals_byte_2f1fb2]
	mov eax, dword ptr [rip + int_2d0f38]
	inc eax
	mov dword ptr [rip + int_2d0f38], eax
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov eax, dword ptr [rip + int_2d0f38]
	inc eax
	mov dword ptr [rip + int_2d0f38], eax
.L90641:
	add rsp, 584
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L90656:
	cmp dword ptr [rip + portals_int_2f2200], 0
	je .L8fb74
	xor eax, eax
	lea r14, [rip + portals_data_2226a0]
	push -2
	pop rbx
.L9066f:
	cmp rax, 3
	je .L9079f
	mov qword ptr [rbp - 64], rax
	shl rax, 4
	mov rdi, qword ptr [rax + r14]
	mov r12, rax
	call read_game_global_pointer
	mov rsi, rax
	test rax, rax
	je .L9069a
	mov edi, dword ptr [rsi + 12]
	jmp .L9069c
.L9069a:
	xor edi, edi
.L9069c:
	add r12, r14
	mov eax, edi
	xor edx, edx
	movzx ecx, byte ptr [r12 + 9]
	mov qword ptr [rbp - 88], r12
	div ecx
	lea ecx, [rdi - 1]
	mov dword ptr [rbp - 128], eax
	cmp ecx, 131070
	ja .L9078c
	inc dword ptr [rbp - 128]
	xor r13d, r13d
.L906c7:
	cmp r13d, dword ptr [rbp - 128]
	jae .L9078c
	mov r8, qword ptr [rbp - 64]
	lea rcx, [rip + portals_data_2f22b8]
	xor edx, edx
	mov r15, rdi
	mov r12, rsi
	mov eax, dword ptr [rcx + 4*r8]
	inc eax
	div edi
	mov rax, qword ptr [rbp - 88]
	mov rdi, rsi
	mov dword ptr [rcx + 4*r8], edx
	mov esi, edx
	movzx eax, byte ptr [rax + 8]
	mov edx, eax
	call get_typed_pool_entry
	test rax, rax
	je .L9077e
	mov r14, rax
	cmp rax, qword ptr [rbp - 72]
	je .L9077e
	cmp r14, qword ptr [rbp - 104]
	je .L9077e
	vmovss xmm0, dword ptr [rip + int_24066c]
	mov rdi, r14
	call is_entity_portal_candidate
	test eax, eax
	je .L9077e
	mov eax, dword ptr [r14 + 156]
	lea rcx, [rip + portal_effect_slots]
	xor edx, edx
	push -1
	pop rsi
.L9073f:
	cmp rdx, 23
	ja .L9076e
	cmp esi, -2
	je .L9076e
	mov edi, dword ptr [rcx]
	mov r8d, esi
	not r8d
	or r8d, edi
	mov r8d, edx
	cmovne r8d, esi
	cmp edi, eax
	cmove r8d, ebx
	inc rdx
	add rcx, 4
	mov esi, r8d
	jmp .L9073f
.L9076e:
	test esi, esi
	js .L9077e
	mov ecx, esi
	lea rdx, [rip + portal_effect_slots]
	mov dword ptr [rdx + 4*rcx], eax
.L9077e:
	inc r13d
	mov rsi, r12
	mov rdi, r15
	jmp .L906c7
.L9078c:
	mov rax, qword ptr [rbp - 64]
	lea r14, [rip + portals_data_2226a0]
	inc rax
	jmp .L9066f
.L9079f:
	xor r14d, r14d
	lea r12, [rip + portal_effect_slots]
	lea rbx, [rbp - 368]
	lea r15, [rbp - 560]
.L907b7:
	cmp r14, 96
	je .L8fb74
	mov edi, dword ptr [r14 + r12]
	test edi, edi
	je .L90834
	call get_entity_by_script_index
	test rax, rax
	je .L90834
	mov r13, rax
	cmp rax, qword ptr [rbp - 72]
	je .L90834
	vmovss xmm0, dword ptr [rip + int_2403d0]
	mov rdi, r13
	call is_entity_portal_candidate
	test eax, eax
	je .L90834
	cmp byte ptr [r13 + 48], 3
	jne .L9081d
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r15
	call get_entity_handle_limited
	test eax, eax
	je .L90839
	mov rdi, rbx
	lea rsi, [rbp - 448]
	call get_ped_vehicle
	test rax, rax
	jne .L90839
.L9081d:
	vmovaps xmm0, xmmword ptr [rbp - 208]
	mov rdi, r13
	xor esi, esi
	mov rdx, r15
	call teleport_entity_through_portal
	jmp .L90839
.L90834:
	and dword ptr [r14 + r12], 0
.L90839:
	add r14, 4
	jmp .L907b7
.L90842:
	lea rsi, [rbp - 448]
	push 3
	pop rdx
	lea r15, [rbp - 368]
	mov edi, NATIVE_GET_ENTITY_SPEED_VECTOR
	mov rcx, r15
	call call_native_guarded
	vmovaps xmm0, xmmword ptr [r15]
	vmovss xmm1, dword ptr [rip + portal_invincibility_time_left]
	vmovaps xmmword ptr [rbp - 512], xmm0
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .L90cc5
	vmovaps xmm3, xmmword ptr [rbp - 208]
	vmovss xmm2, dword ptr [rip + int_240774]
	vsubss xmm1, xmm1, xmm3
	vmovss dword ptr [rip + portal_invincibility_time_left], xmm1
	vucomiss xmm1, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x15,0x44,0x19,0x26,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x15,0x0d,0x18,0x26,0x00
.endif
	vmovss dword ptr [rip + portals_int_2f21f0], xmm2
	jbe .L90916
	vmovss xmm2, dword ptr [rbp - 212]
	vmovss xmm0, dword ptr [rbp - 220]
	vmovss xmm1, dword ptr [rbp - 216]
	lea rdi, [rbp - 144]
	vmovss dword ptr [rbp - 64], xmm2
	vaddss xmm2, xmm2, dword ptr [rip + int_2402c0]
	call get_ground_height_at
	test eax, eax
	je .L90c8b
	vmovss xmm0, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rip + int_240234]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vsubss xmm0, xmm0, dword ptr [rbp - 144]
	vucomiss xmm1, xmm0
	jbe .L90c8b
.L90916:
	lea rdi, [rbp - 176]
	call end_portal_invincibility
	jmp .L90cc5
.L90927:
	push -3
	pop r14
	push 8
	pop r13
	and qword ptr [rbp - 496], 0
	vxorps xmm0, xmm0, xmm0
	mov edi, GAME_E0DBCB0
	mov dword ptr [rbp - 528], 1
	vmovaps xmmword ptr [rbp - 512], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 448], ymm0
	vzeroupper
	call read_game_global_pointer
	mov rbx, rax
	push -46
	pop rax
	vmovss xmm1, dword ptr [rip + int_240038]
	mov dl, byte ptr [rip + portal_frozen_stage]
	xor ecx, ecx
	lea r12, [rip + long_2f1ef8]
	vxorps xmm0, xmm0, xmm0
.L90987:
	cmp rcx, 2
	je .L909dc
	vucomiss xmm0, dword ptr [r12 + 4*rcx + 196]
	jbe .L909a9
	vmovss xmm2, dword ptr [r12 + 4*rax + 264]
	vucomiss xmm2, xmm1
	jae .L909ad
.L909a9:
	xor esi, esi
	jmp .L909cb
.L909ad:
	test dl, dl
	setne dil
	cmp dword ptr [rip + is_portal_teleport_forced], 0
	setne r8b
	test rcx, rcx
	sete sil
	or sil, dil
	or sil, r8b
.L909cb:
	mov byte ptr [rbp + rcx - 460], sil
	inc rcx
	add rax, 23
	jmp .L90987
.L909dc:
	test rbx, rbx
	je .L90ac9
	lea rsi, [rbp - 368]
	lea rdx, [rbp - 272]
	mov rdi, r15
	call get_entity_bounding_box
	test eax, eax
	je .L90ac9
	lea rsi, [rbp - 144]
	lea rdx, [rbp - 528]
	mov rdi, r15
	call get_entity_handle_limited
	test eax, eax
	je .L90ac9
	vmovaps xmm0, xmmword ptr [rbp - 144]
	lea rsi, [rbp - 512]
	vmovaps xmmword ptr [rsi], xmm0
	push 3
	pop rdx
	lea rcx, [rbp - 448]
	mov edi, NATIVE_GET_ENTITY_SPEED_VECTOR
	call call_native_guarded
	movzx edx, byte ptr [rip + portal_frozen_stage]
	test edx, edx
	je .L91d4e
	dec edx
	cmp byte ptr [rbp + rdx - 460], 0
	je .L91d42
	mov ecx, edx
	xor rcx, 1
	cmp byte ptr [rbp + rcx - 460], 0
	je .L91d42
	vmovss xmm2, dword ptr [rbp - 448]
	vmovss xmm4, dword ptr [rbp - 444]
	vmovss xmm3, dword ptr [rbp - 440]
	vmovaps xmm1, xmmword ptr [rbp - 208]
	mov qword ptr [rbp - 88], rbx
	lea rbx, [rip + portal_frozen_stage]
.L90aa6:
	test r14, r14
	je .L91e8e
	vmovss xmm0, dword ptr [rbx + 4*r14 + 76]
	vfmadd213ss xmm0, xmm1, dword ptr [rbx + 4*r14 + 64]
	vmovss dword ptr [rbx + 4*r14 + 64], xmm0
	inc r14
	jmp .L90aa6
.L90ac9:
	call release_portal_frozen_entity
	jmp .L8fb67
.L90ad3:
	lea rdi, [rbp - 512]
	lea rsi, [rbp - 144]
	lea rdx, [rbp - 192]
	call get_view_position_and_axes
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vmovss xmm1, dword ptr [rip + int_23ffc8]
	vxorps xmm2, xmm2, xmm2
	lea r12, [rbp - 368]
	vmovaps xmmword ptr [rbp - 208], xmm0
	vmovaps xmm0, xmm1
.L90b15:
	mov r14d, ebx
	cmp ebx, 1
	ja .L90c1c
	vucomiss xmm2, xmm0
	jbe .L90c1c
	mov eax, dword ptr [rip + is_portal_teleport_forced]
	test ebx, ebx
	je .L90b41
	vmovaps xmm0, xmm1
	test eax, eax
	je .L90c0c
.L90b41:
	imul rax, r14, 92
	lea rdi, [rbp - 144]
	lea rsi, [rax + r15 + 36]
	lea r13, [r15 + rax]
	call dot_product_3d
	mov rdi, r13
	lea rsi, [rbp - 512]
	mov rdx, r12
	vmovss dword ptr [rbp - 64], xmm0
	call to_portal_local_coordinates
	vmovss xmm2, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rip + int_23ffc8]
	vucomiss xmm2, dword ptr [rip + int_23fe94]
	vmovaps xmm0, xmm1
	ja .L90c08
	vmovss xmm0, dword ptr [rbp - 360]
	xor eax, eax
	vxorps xmm0, xmm0, xmmword ptr [rbp - 208]
	vdivss xmm1, xmm0, xmm2
.L90ba2:
	cmp rax, 3
	je .L90bc9
	vmovss xmm0, dword ptr [rbp + 4*rax - 144]
	vfmadd213ss xmm0, xmm1, dword ptr [rbp + 4*rax - 512]
	vmovss dword ptr [rbp + 4*rax - 448], xmm0
	inc rax
	jmp .L90ba2
.L90bc9:
	mov rdi, r13
	lea rsi, [rbp - 448]
	mov rdx, r12
	vmovss dword ptr [rbp - 64], xmm1
	call to_portal_local_coordinates
	vmovss xmm0, dword ptr [rip + int_240470]
	mov rdi, r13
	mov rsi, r12
	call is_inside_portal_ellipse
	vmovss xmm1, dword ptr [rip + int_23ffc8]
	vmovaps xmm0, xmm1
	test eax, eax
	je .L90c08
	vmovss xmm0, dword ptr [rbp - 64]
.L90c08:
	vxorps xmm2, xmm2, xmm2
.L90c0c:
	xor eax, eax
	vucomiss xmm2, xmm0
	seta al
	add ebx, eax
	jmp .L90b15
.L90c1c:
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm0
	ja .L8fd14
	vucomiss xmm0, dword ptr [rip + int_2407ec]
	ja .L8fd14
	vaddss xmm0, xmm0, dword ptr [rip + int_2407e4]
	vmovss xmm1, dword ptr [rip + int_240138]
	xor eax, eax
.L90c4a:
	cmp rax, 3
	je .L914fb
	vmovss xmm2, dword ptr [rbp + 4*rax - 512]
	vmovss xmm3, dword ptr [rbp + 4*rax - 144]
	vmovaps xmm4, xmm2
	vfmadd231ss xmm4, xmm3, xmm1
	vfmadd213ss xmm3, xmm0, xmm2
	vmovss dword ptr [rbp + 4*rax - 448], xmm4
	vmovss dword ptr [rbp + 4*rax - 244], xmm3
	inc rax
	jmp .L90c4a
.L90c8b:
	vmovss xmm2, dword ptr [rip + portals_int_2f21f0]
	vmovss xmm0, dword ptr [rbp - 504]
	vaddss xmm1, xmm2, dword ptr [rip + int_23fd10]
	vucomiss xmm0, xmm1
	jbe .L90cc5
	vmovss xmm0, dword ptr [rip + portal_exit_velocity_x]
	vmovss xmm1, dword ptr [rip + portal_exit_velocity_y]
	lea rdi, [rbp - 176]
	call set_entity_velocity_14ed36
.L90cc5:
	lea r15, [rbp - 528]
	lea rdi, [rbp - 596]
	lea rdx, [rbp - 560]
	mov rsi, r15
	call get_view_position_and_axes
	vmovsd xmm0, qword ptr [r15]
	mov rax, qword ptr [rbx + 80]
	mov qword ptr [rbp - 256], rax
	and dword ptr [rbp - 248], 0
	movzx eax, byte ptr [rip + left_stick_x]
	movzx ecx, byte ptr [rip + left_stick_y]
	vmulps xmm1, xmm0, xmm0
	vmovshdup xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm1, xmm1, xmm1
	vucomiss xmm1, dword ptr [rip + int_2403e8]
	jbe .L90d7b
	vmovss xmm3, dword ptr [rip + int_2403d8]
	mov edx, 128
	add eax, -128
	vshufps xmm5, xmm0, xmm0, 225
	sub edx, ecx
	vcvtsi2ss xmm4, xmm15, eax
	vcvtsi2ss xmm2, xmm15, edx
	vdivss xmm2, xmm2, xmm3
	vdivss xmm3, xmm4, xmm3
	vbroadcastss xmm4, dword ptr [rip + int_2402b4]
	vxorps xmm4, xmm3, xmm4
	vbroadcastss xmm2, xmm2
	vinsertps xmm3, xmm3, xmm4, 28
	vmulps xmm3, xmm5, xmm3
	vfmadd213ps xmm2, xmm0, xmm3
	vbroadcastss xmm0, xmm1
	vdivps xmm0, xmm2, xmm0
	vmovlps qword ptr [rbp - 232], xmm0
.L90d7b:
	cmp dword ptr [rip + is_portal_teleport_forced], 0
	mov bl, byte ptr [rip + portals_byte_2f2190]
	setne al
	test bl, bl
	setne cl
	or cl, al
	jne .L90d98
	mov byte ptr [rbp - 89], 0
.L90d98:
	mov dword ptr [rip + portals_int_2f21bc], 1057803469
	call are_both_portals_placed
	vxorps xmm0, xmm0, xmm0
	test eax, eax
	je .L90db7
	vmovss xmm0, dword ptr [rip + int_240138]
.L90db7:
	cmp byte ptr [rip + portal_view_blend_flags], 0
	vmovss dword ptr [rip + portals_int_2f21c0], xmm0
	je .L90ebc
	cmp byte ptr [rip + data_2f20ba], 0
	jne .L90ebc
	vmovss xmm1, dword ptr [rip + data_2f20ac]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .L90ebc
	vmovss xmm1, dword ptr [rip + data_2f20a8]
	vucomiss xmm1, xmm0
	ja .L90ebc
	lea rdi, [rip + portal_exit_frame]
	lea rsi, [rbp - 220]
	lea rdx, [rbp - 144]
	call to_portal_local_coordinates
	cmp byte ptr [rip + byte_2f216d], 0
	jne .L90e3a
	vmovss xmm0, dword ptr [rip + int_240078]
	vucomiss xmm0, dword ptr [rbp - 136]
	ja .L90ebc
.L90e3a:
	lea rbx, [rbp - 192]
	lea rdi, [rip + portal_view_forward_axis]
	lea rsi, [rip + portal_view_right_axis]
	mov rdx, rbx
	call get_flat_exit_direction
	mov rdi, rbx
	call get_heading_from_direction
	vmovd edx, xmm0
	sub rsp, 16
	and qword ptr [rsp], 0
	push 3
	pop rsi
	push 1
	pop r8
	mov edi, NATIVE_CAM_SET_GAMEPLAY_WORLD_HEADING
	xor ecx, ecx
	xor r9d, r9d
	call call_native_with_arguments
	pop rcx
	pop rdx
	mov dword ptr [rip + portal_view_roll_amount], 0
	vbroadcastss xmm2, dword ptr [rip + int_240a60]
	vxorps xmm1, xmm1, xmm1
	vmovss xmm0, dword ptr [rip + data_2f20a8]
	mov bl, byte ptr [rip + portals_byte_2f2190]
	vcmpltss xmm1, xmm1, xmm0
	vblendvps xmm0, xmm2, xmm0, xmm1
	vmovss dword ptr [rip + data_2f20a8], xmm0
.L90ebc:
	test bl, bl
	je .L90f3b
	movzx r14d, bl
	dec r14d
	cmp byte ptr [rbp + r14 - 90], 0
	je .L90f1d
	mov eax, r14d
	xor rax, 1
	cmp byte ptr [rbp + rax - 90], 0
	je .L90f1d
	mov qword ptr [rbp - 64], rax
	push -3
	pop rax
	vmovaps xmm1, xmmword ptr [rbp - 208]
	lea r12, [rip + portal_view_spring_state]
	lea rcx, [rip + long_2f1ef8]
.L90efa:
	test rax, rax
	je .L912fe
	vmovss xmm0, dword ptr [r12 + 4*rax + 52]
	vfmadd213ss xmm0, xmm1, dword ptr [r12 + 4*rax + 40]
	vmovss dword ptr [r12 + 4*rax + 40], xmm0
	inc rax
	jmp .L90efa
.L90f1d:
	mov byte ptr [rip + portals_byte_2f2190], 0
	push 8
.L90f26:
	pop r12
	lea r15, [rip + long_2f1ef8]
.L90f2f:
	mov r13b, byte ptr [rip + portals_byte_2f2193]
	jmp .L91827
.L90f3b:
	vmovaps xmm3, xmmword ptr [rbp - 208]
	vmovss xmm0, dword ptr [rip + portals_int_2f21b8]
	vmovss xmm2, dword ptr [rip + int_23fc94]
	xor r15d, r15d
	lea r13, [rip + portals_data_2f2180]
	lea r14, [rbp - 220]
	lea rbx, [rip + long_2f1ef8]
	xor r12d, r12d
	vmulss xmm1, xmm3, dword ptr [rip + int_23ffcc]
	vfmadd213ss xmm2, xmm3, xmm0
	vcmpltss xmm0, xmm1, xmm0
	vmulss xmm1, xmm3, dword ptr [rip + int_240568]
	vandps xmm0, xmm0, xmm2
	vmovss dword ptr [rip + portals_int_2f21b8], xmm0
	vmovaps xmmword ptr [rbp - 544], xmm0
	vmovss xmm2, dword ptr [rip + portals_int_2f21bc]
	vmovss dword ptr [rbp - 584], xmm1
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovss dword ptr [rbp - 580], xmm2
	vmovaps xmmword ptr [rbp - 624], xmm1
.L90fc5:
	cmp r15, 2
	je .L9180f
	cmp byte ptr [rbp + r15 - 90], 0
	je .L911d7
	mov dword ptr [rbp - 104], r12d
	lea r12, [rbx + 36]
	lea rdi, [rbp - 512]
	mov rsi, r12
	call dot_product_3d
	mov rdi, rbx
	mov rsi, r14
	lea rdx, [rbp - 192]
	vmovaps xmmword ptr [rbp - 64], xmm0
	call to_portal_local_coordinates
	vmovss xmm0, dword ptr [rbp - 184]
	vmovss dword ptr [rbp - 148], xmm0
	call absolute_float_16da5d
	vmovss xmm1, dword ptr [rip + int_2401d4]
	mov qword ptr [rbp - 72], r15
	vucomiss xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmmword ptr [rbp - 624]
	jbe .L91057
	vucomiss xmm0, dword ptr [rbp - 544]
	jbe .L91057
	vmovss dword ptr [rip + portals_int_2f21b8], xmm0
	vmovaps xmmword ptr [rbp - 544], xmm0
.L91057:
	lea rdi, [rbp - 232]
	mov rsi, r12
	vmovaps xmmword ptr [rbp - 576], xmm0
	call dot_product_3d
	vmovss dword ptr [rbp - 376], xmm0
	vmovss xmm0, dword ptr [rip + int_23ffc8]
	lea rdi, [rip + portals_data_27b97c]
	mov rsi, r12
	call get_extent_toward_exit_normal
	lea r15, [rbp - 144]
	mov rdi, rbx
	mov rsi, r14
	vmovss dword ptr [rbp - 88], xmm0
	mov rdx, r15
	call to_portal_local_coordinates
	vmovss xmm0, dword ptr [rbp - 136]
	mov r14b, byte ptr [rbx + 85]
	mov rdi, rbx
	mov rsi, r15
	vmovaps xmmword ptr [rbp - 128], xmm0
	test r14b, r14b
	je .L91103
	vmovss xmm0, dword ptr [rip + int_24006c]
	call is_inside_portal_ellipse
	vmovss xmm0, dword ptr [rbp - 88]
	vmovaps xmm1, xmmword ptr [rbp - 128]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ff68]
	test eax, eax
	je .L911b0
	vucomiss xmm0, xmm1
	jbe .L911b0
	vucomiss xmm1, dword ptr [rip + int_24022c]
	ja .L91139
	jmp .L911b0
.L91103:
	vmovss xmm0, dword ptr [rip + int_2402cc]
	call is_inside_portal_ellipse
	vmovaps xmm1, xmmword ptr [rbp - 128]
	test eax, eax
	je .L911b0
	vmovss xmm0, dword ptr [rip + int_240840]
	vucomiss xmm0, xmm1
	jbe .L911b0
	vucomiss xmm1, dword ptr [rip + int_2400c8]
	jbe .L911b0
.L91139:
	vsubss xmm0, xmm1, dword ptr [r13]
	call absolute_float_16da5d
	vmovss xmm2, dword ptr [rbp - 584]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm2, xmm0
	jbe .L91164
	vmovaps xmm0, xmmword ptr [rbp - 208]
	vaddss xmm1, xmm0, dword ptr [r13 - 4]
.L91164:
	vmovaps xmm5, xmmword ptr [rbp - 128]
	vmovaps xmm4, xmmword ptr [rbp - 576]
	vmovss xmm6, dword ptr [rbp - 88]
	vmovss dword ptr [r13 - 4], xmm1
	mov r15, qword ptr [rbp - 72]
	vmovss dword ptr [r13], xmm5
	cmp byte ptr [r13 - 8], 0
	je .L911f9
	test r14b, r14b
	je .L911e7
	vaddss xmm0, xmm6, dword ptr [rip + int_24099c]
	vucomiss xmm5, xmm0
	push 1
	pop rax
	jbe .L911c9
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rbp - 64]
	ja .L911f4
	jmp .L911c9
.L911b0:
	mov r15, qword ptr [rbp - 72]
	vxorps xmm0, xmm0, xmm0
	xor eax, eax
	vunpcklps xmm0, xmm0, xmm1
	vmovlps qword ptr [r13 - 4], xmm0
	mov byte ptr [r13 - 8], 0
.L911c9:
	mov r12d, dword ptr [rbp - 104]
	lea r14, [rbp - 220]
	or r12d, eax
.L911d7:
	inc r15
	add rbx, 92
	add r13, 12
	jmp .L90fc5
.L911e7:
	vucomiss xmm5, dword ptr [rip + int_23fd1c]
	push 1
	pop rax
	jbe .L911c9
.L911f4:
	mov byte ptr [r13 - 8], 0
.L911f9:
	vmulss xmm0, xmm4, dword ptr [rbp - 208]
	vmovaps xmm3, xmmword ptr [rbp - 64]
	vxorps xmm2, xmm2, xmm2
	vcmpltss xmm2, xmm3, xmm2
	vandps xmm0, xmm2, xmm0
	test r14b, r14b
	je .L91240
	vaddss xmm1, xmm6, dword ptr [rip + int_2405e4]
	xor eax, eax
	vaddss xmm0, xmm0, xmm1
	vucomiss xmm0, xmm5
	jbe .L911c9
	vmovss xmm0, dword ptr [rip + int_240138]
	vucomiss xmm0, dword ptr [rbp - 64]
	jbe .L911c9
	jmp .L91d9e
.L91240:
	vaddss xmm0, xmm0, dword ptr [rip + int_2400e0]
	lea r14, [rbp - 220]
	vucomiss xmm0, xmm5
	jbe .L91268
	vmovss xmm0, dword ptr [rip + int_2407e4]
	vucomiss xmm0, dword ptr [rbp - 64]
	ja .L91d17
.L91268:
	vmovss xmm0, dword ptr [rip + int_23fd90]
	vucomiss xmm0, dword ptr [rbp - 376]
	jbe .L9129a
	vmovss xmm0, dword ptr [rip + int_240778]
	vucomiss xmm0, xmm5
	jbe .L9129a
	vmovss xmm0, dword ptr [rip + int_240764]
	vucomiss xmm1, xmm0
	ja .L91d17
.L9129a:
	vmovss xmm0, dword ptr [rip + int_24022c]
	vucomiss xmm0, dword ptr [rbp - 64]
	jbe .L912f5
	vmovaps xmm0, xmmword ptr [rbp - 208]
	vfmadd213ss xmm0, xmm4, dword ptr [rbp - 580]
	vucomiss xmm0, dword ptr [rbp - 148]
	jbe .L912f5
	vmovss xmm0, dword ptr [rip + int_23fd1c]
	mov rdi, rbx
	lea rsi, [rbp - 192]
	call is_inside_portal_ellipse
	test eax, eax
	je .L912f5
	vmovss xmm0, dword ptr [rip + int_240848]
	vucomiss xmm0, dword ptr [rbp - 376]
	ja .L91d17
.L912f5:
	push 1
	pop r12
	jmp .L911d7
.L912fe:
	cmp byte ptr [rip + portals_byte_2f2192], 0
	je .L91328
	vmovss xmm0, dword ptr [rip + int_240774]
	vmovaps xmm1, xmmword ptr [rbp - 208]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x88,0x0e,0x26,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x51,0x0d,0x26,0x00
.endif
	vmovss dword ptr [rip + portal_fall_speed], xmm0
.L91328:
	imul r13, r14, 92
	lea r15, [rbp - 192]
	lea rsi, [rip + portal_exit_local_position]
	mov rdx, r15
	lea rbx, [rcx + r13]
	mov rdi, rbx
	call to_portal_local_coordinates
	vmovss xmm1, dword ptr [r15 + 4]
	lea rdx, [rip + long_2f1ef8]
	vmovss xmm0, dword ptr [r15]
	vdivss xmm3, xmm1, dword ptr [r13 + rdx + 60]
	vdivss xmm2, xmm0, dword ptr [r13 + rdx + 56]
	vmulss xmm3, xmm3, xmm3
	vfmadd231ss xmm3, xmm2, xmm2
	vsqrtss xmm2, xmm3, xmm3
	vmovss xmm3, dword ptr [rip + int_2402cc]
	vucomiss xmm2, xmm3
	jbe .L913c9
	vdivss xmm2, xmm3, xmm2
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vbroadcastss xmm4, dword ptr [rip + int_2402b4]
	xor eax, eax
	vsubss xmm2, xmm3, xmm2
	vxorps xmm2, xmm2, xmm4
.L913a3:
	cmp rax, 3
	je .L913c9
	vmulss xmm3, xmm1, dword ptr [rbx + 4*rax + 24]
	vfmadd231ss xmm3, xmm0, dword ptr [rbx + 4*rax + 12]
	vfmadd213ss xmm3, xmm2, dword ptr [r12 + 4*rax + 28]
	vmovss dword ptr [r12 + 4*rax + 28], xmm3
	inc rax
	jmp .L913a3
.L913c9:
	mov al, byte ptr [rbx + 85]
	vxorps xmm0, xmm0, xmm0
	test al, al
	jne .L913e8
	imul rcx, qword ptr [rbp - 64], 92
	cmp byte ptr [rcx + rdx + 85], 0
	jne .L913e8
	vmovss xmm0, dword ptr [rip + portals_int_2f21c0]
.L913e8:
	mov r15b, byte ptr [rip + portals_byte_2f2191]
	vmovss dword ptr [rbp - 128], xmm0
	test r15b, r15b
	jne .L915e6
	vucomiss xmm0, dword ptr [rbp - 184]
	jb .L915e6
	test al, al
	lea rax, [rip + long_2f1ef8]
	lea rdx, [rip + portal_exit_local_position]
	mov rdi, rbx
	setne byte ptr [rbp - 72]
	imul rcx, qword ptr [rbp - 64], 92
	mov r8, rdx
	xor r13d, r13d
	lea r15, [rax + rcx]
	mov qword ptr [rbp - 104], rcx
	xor ecx, ecx
	mov rsi, r15
	call transform_vector_between_frames
	lea rdx, [rip + portal_exit_velocity_x]
	push 1
	pop rcx
	mov rdi, rbx
	mov rsi, r15
	mov r8, rdx
	mov qword ptr [rbp - 88], r15
	call transform_vector_between_frames
	mov rcx, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 104]
	mov byte ptr [rip + portals_byte_2f2193], r14b
	lea rdi, [rip + portal_exit_velocity_x]
	lea eax, [rcx + 1]
	mov byte ptr [rip + portals_byte_2f2190], al
	lea rax, [rip + long_2f1ef8]
	mov byte ptr [rip + portals_byte_2f2191], 1
	lea r15, [rdx + rax + 36]
	movzx r14d, byte ptr [r15 + 49]
	mov rsi, r15
	test r14, r14
	setne al
	or al, byte ptr [rbp - 72]
	imul rcx, rcx, 12
	or byte ptr [rip + portals_byte_2f2192], al
	mov byte ptr [rcx + r12], r14b
	and qword ptr [rcx + r12 + 1], 0
	and dword ptr [rcx + r12 + 8], 0
	call dot_product_3d
	lea rax, [rip + portals_data_27b988]
.L914c4:
	cmp r13, 3
	je .L915ef
	vmovss xmm1, dword ptr [rax + 4*r14]
	vucomiss xmm1, xmm0
	jbe .L915ef
	vmovss xmm2, dword ptr [r15 + 4*r13]
	vsubss xmm1, xmm1, xmm0
	vfmadd213ss xmm2, xmm1, dword ptr [r12 + 4*r13 + 40]
	vmovss dword ptr [r12 + 4*r13 + 40], xmm2
	inc r13
	jmp .L914c4
.L914fb:
	vmovss xmm0, dword ptr [rip + int_23ffe0]
	lea rdi, [rbp - 176]
	call get_weapon_allowed_for_effect
	test eax, eax
	je .L8fd14
	mov r13d, eax
	lea rdi, [rbp - 448]
	lea rsi, [rbp - 244]
	push 31
	pop rdx
	lea rcx, [rbp - 176]
	lea r8, [rbp - 368]
	xor r9d, r9d
	call cast_ray
	test eax, eax
	jne .L8fd14
	mov eax, ebx
	mov rcx, r15
	imul r15, r14, 92
	lea rdx, [rbp - 244]
	lea r8, [rbp - 448]
	xor r14d, r14d
	xor eax, 1
	imul r12, rax, 92
	add r15, rcx
	mov rdi, r15
	add r12, rcx
	xor ecx, ecx
	mov rsi, r12
	call transform_vector_between_frames
	push 1
	pop rcx
	lea rdx, [rbp - 144]
	mov rdi, r15
	mov rsi, r12
	mov r8, rdx
	call transform_vector_between_frames
	vmovss xmm0, dword ptr [rip + int_240568]
	vmovss xmm1, dword ptr [rip + int_2405f0]
.L915a5:
	cmp r14, 3
	je .L91e4c
	vmovss xmm2, dword ptr [rbp + 4*r14 - 144]
	vmovss xmm3, dword ptr [rbp + 4*r14 - 448]
	vfmadd231ss xmm3, xmm2, xmm0
	vmovss dword ptr [rbp + 4*r14 - 448], xmm3
	vfmadd231ss xmm3, xmm2, xmm1
	vmovss dword ptr [rbp + 4*r14 - 244], xmm3
	inc r14
	jmp .L915a5
.L915e6:
	push 3
	pop r12
	jmp .L91796
.L915ef:
	lea rdx, [rbp - 256]
	push 1
	pop rcx
	mov r13, qword ptr [rbp - 88]
	lea r8, [rbp - 144]
	mov rdi, rbx
	mov rsi, r13
	call transform_vector_between_frames
	lea rdx, [rip + portals_data_27b994]
	lea r15, [rbp - 244]
	mov rdi, rbx
	mov rsi, r13
	push 1
	pop rcx
	mov r8, r15
	call transform_vector_between_frames
	lea rdx, [rip + portal_exit_flat_direction]
	lea rdi, [rbp - 144]
	mov rsi, r15
	call get_flat_exit_direction
	lea rsi, [rip + portal_exit_local_position]
	lea rdx, [rbp - 192]
	mov rdi, r13
	call to_portal_local_coordinates
	cmp r14b, 1
	jne .L91787
	lea rbx, [rip + portal_exit_flat_direction]
	lea rsi, [r13 + 12]
	mov rdi, rbx
	call dot_product_3d
	lea rsi, [r13 + 24]
	mov rdi, rbx
	vmovss dword ptr [rbp - 72], xmm0
	call dot_product_3d
	vmovss dword ptr [rbp - 104], xmm0
	vmovss xmm0, dword ptr [r13 + 56]
	vmovss dword ptr [rbp - 576], xmm0
	vmovss xmm0, dword ptr [rbp - 72]
	call absolute_float_16da5d
	vmovss dword ptr [rbp - 544], xmm0
	vmovss xmm0, dword ptr [r13 + 60]
	vmovss dword ptr [rbp - 88], xmm0
	vmovss xmm0, dword ptr [rbp - 104]
	call absolute_float_16da5d
	vmulss xmm0, xmm0, dword ptr [rbp - 88]
	vmovss xmm1, dword ptr [rbp - 544]
	vmovss xmm2, dword ptr [rip + portals_int_240504]
	vmovss xmm3, dword ptr [rip + int_2404f4]
	vxorps xmm4, xmm4, xmm4
	lea rdi, [rip + portal_exit_velocity_x]
	mov rsi, rbx
	vfmadd231ss xmm0, xmm1, dword ptr [rbp - 576]
	vmovss xmm1, dword ptr [rbp - 72]
	vfnmadd231ss xmm0, xmm1, dword ptr [rbp - 192]
	vmovss xmm1, dword ptr [rbp - 104]
	vfnmadd231ss xmm0, xmm1, dword ptr [rbp - 188]
	vmovss xmm1, dword ptr [rip + portal_fall_speed]
	vaddss xmm0, xmm0, dword ptr [rip + int_240138]
	vfmadd231ss xmm2, xmm1, xmm1
	vminss xmm3, xmm3, xmm2
	vcmpltss xmm2, xmm2, xmm4
	vsqrtss xmm3, xmm3, xmm3
	vandnps xmm2, xmm2, xmm3
	vaddss xmm1, xmm1, xmm2
	vdivss xmm1, xmm1, dword ptr [rip + int_23fe0c]
	vdivss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 88], xmm0
	call dot_product_3d
	vmovss xmm1, dword ptr [rbp - 88]
	vsubss xmm0, xmm1, xmm0
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L91787
	xor eax, eax
.L91767:
	cmp rax, 2
	je .L91787
	vmovss xmm1, dword ptr [r12 + 4*rax + 52]
	vfmadd213ss xmm1, xmm0, dword ptr [r12 + 4*rax + 40]
	vmovss dword ptr [r12 + 4*rax + 40], xmm1
	inc rax
	jmp .L91767
.L91787:
	push 7
	pop r12
	mov r15b, byte ptr [rip + portals_byte_2f2191]
	mov r14, qword ptr [rbp - 64]
.L91796:
	cmp r15b, 3
	jb .L917fe
	vmovss xmm0, dword ptr [rbp - 184]
	mov eax, r14d
	lea rcx, [rip + long_2f1ef8]
	lea rdi, [rip + portals_data_27b97c]
	imul rax, rax, 92
	lea rsi, [rax + rcx + 36]
	vmovss dword ptr [rbp - 64], xmm0
	vmovss xmm0, dword ptr [rip + int_23ffc8]
	call get_extent_toward_exit_normal
	vaddss xmm0, xmm0, dword ptr [rip + int_240af0]
	vmovss xmm1, dword ptr [rbp - 64]
	vucomiss xmm1, xmm0
	jae .L91d02
	vmovss xmm0, dword ptr [rip + int_240848]
	vsubss xmm0, xmm0, dword ptr [rbp - 128]
	vucomiss xmm0, xmm1
	ja .L91d02
.L917fe:
	lea eax, [r15 - 1]
	cmp al, -57
	adc r15b, 0
	mov byte ptr [rip + portals_byte_2f2191], r15b
.L9180f:
	mov r13b, byte ptr [rip + portals_byte_2f2193]
	lea r15, [rip + long_2f1ef8]
	test r12b, 4
	jne .L919f0
.L91827:
	xor eax, eax
.L91829:
	test r12b, 2
	je .L92478
	cmp byte ptr [rip + portals_byte_2f2191], 0
	setne cl
	or al, cl
	jne .L92443
	test byte ptr [rip + portals_byte_2f23f4], 1
	jne .L92443
	movzx r14d, byte ptr [rip + portals_byte_2f2190]
	lea rsi, [rip + portal_exit_local_position]
	lea rdx, [rbp - 460]
	dec r14
	imul rbx, r14, 92
	add rbx, r15
	mov rdi, rbx
	call to_portal_local_coordinates
	test dword ptr [rip + portals_int_2c9048], 1
	je .L9243c
	cmp byte ptr [rbx + 85], 0
	jne .L9243c
	xor r14d, 1
	movsxd rax, r14d
	imul r15, rax, 92
	lea rax, [rip + long_2f1ef8]
	add r15, rax
	mov al, byte ptr [rip + is_portal_crossing_enabled]
	or al, byte ptr [r15 + 85]
	jne .L9243c
	vmovss xmm0, dword ptr [rbp - 452]
	lea rsi, [rbx + 36]
	lea rdi, [rip + portal_exit_velocity_x]
	vmovss dword ptr [rbp - 64], xmm0
	call dot_product_3d
	vmulss xmm0, xmm0, dword ptr [rbp - 208]
	vmovss xmm1, dword ptr [rbp - 64]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x70,0xe7,0x1a,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xb5,0xea,0x1a,0x00
.endif
	vmovss xmm1, dword ptr [rip + portals_int_2f21c0]
	vucomiss xmm1, xmm0
	jb .L9243c
	vmovq xmm0, qword ptr [r15 + 36]
	vpbroadcastd xmm1, dword ptr [rip + int_2402b4]
	lea rax, [rbp - 272]
	mov byte ptr [rbp - 148], r13b
	mov dword ptr [rbp - 104], r12d
	lea rdx, [rip + portal_view_forward_axis]
	vpxor xmm0, xmm0, xmm1
	vmovq qword ptr [rax], xmm0
	and dword ptr [rax + 8], 0
	push 1
	pop r13
	lea r14, [rbp - 144]
	mov rdi, rbx
	mov rsi, r15
	mov ecx, r13d
	mov r8, r14
	call transform_vector_between_frames
	lea r12, [rbp - 192]
	lea rdx, [rip + portal_view_right_axis]
	mov rdi, rbx
	mov rsi, r15
	mov ecx, r13d
	mov r8, r12
	call transform_vector_between_frames
	lea rbx, [rbp - 244]
	mov rdi, r14
	mov rsi, r12
	mov rdx, rbx
	call get_flat_exit_direction
	mov rdi, rbx
	call get_heading_from_direction
	lea rdi, [rbp - 272]
	vmovd dword ptr [rbp - 64], xmm0
	call get_heading_from_direction
	vmovss xmm1, dword ptr [rbp - 64]
	vmovd edx, xmm0
	vsubss xmm1, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 64], xmm1
	sub rsp, 16
	and qword ptr [rsp], 0
	push 3
	pop rsi
	push 1
	pop r8
	mov edi, NATIVE_CAM_SET_GAMEPLAY_WORLD_HEADING
	xor ecx, ecx
	xor r9d, r9d
	call call_native_with_arguments
	vmovaps xmm2, xmmword ptr [rbp - 64]
	add rsp, 16
	vucomiss xmm2, dword ptr [rip + int_240844]
	jbe .L9240b
	vaddss xmm0, xmm2, dword ptr [rip + int_240700]
	jmp .L92422
.L919f0:
	movzx eax, r13b
	lea rbx, [rbp - 144]
	lea rdi, [rip + portal_exit_velocity_x]
	mov qword ptr [rbp - 64], rax
	xor rax, 1
	mov dword ptr [rbx], 3379831808
	imul rax, rax, 92
	lea r14, [r15 + rax]
	lea r15, [rax + r15 + 36]
	mov rsi, r15
	call dot_product_3d
	vmovss dword ptr [rbp - 128], xmm0
	vmovss xmm0, dword ptr [r15]
	vmovss xmm2, dword ptr [rip + int_23fd1c]
	vmovss xmm1, dword ptr [r15 + 4]
	mov rdi, rbx
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0x4b,0x07,0x26,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0x14,0x06,0x26,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0x46,0x07,0x26,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0x0f,0x06,0x26,0x00
.endif
	vmovss xmm2, dword ptr [rip + portals_int_2f219c]
	vaddss xmm2, xmm2, dword ptr [rip + int_240980]
	call get_ground_height_at
	vmovss xmm3, dword ptr [rbp - 128]
	cmp eax, 2
	jne .L91ab8
	vmovss xmm0, dword ptr [rbp - 144]
	vmovss xmm1, dword ptr [rip + portals_int_2f219c]
	vaddss xmm2, xmm0, dword ptr [rip + int_23fd10]
	vucomiss xmm2, xmm1
	jbe .L91aa2
	cmp byte ptr [r14 + 85], 0
	jne .L91aa2
	vmovaps xmm1, xmm2
	vmovss dword ptr [rip + portals_int_2f219c], xmm2
.L91aa2:
	vaddss xmm1, xmm1, dword ptr [rip + int_23ffc8]
	vsubss xmm0, xmm1, xmm0
	vucomiss xmm0, dword ptr [rip + int_24091c]
	jbe .L91b09
.L91ab8:
	vmovss xmm0, dword ptr [rip + int_23ff68]
	xor eax, eax
	lea rcx, [rip + portal_view_spring_state]
	mov byte ptr [rip + portals_byte_2f2192], 1
	mov dword ptr [rip + portal_invincibility_time_left], 1086324736
	vsubss xmm1, xmm0, xmm3
.L91ade:
	cmp rax, 3
	je .L91b09
	cmp byte ptr [r14 + 85], 0
	jne .L91b09
	vucomiss xmm0, xmm3
	jbe .L91b09
	vmovss xmm2, dword ptr [r15 + 4*rax]
	vfmadd213ss xmm2, xmm1, dword ptr [rcx + 4*rax + 40]
	vmovss dword ptr [rcx + 4*rax + 40], xmm2
	inc rax
	jmp .L91ade
.L91b09:
	lea r14, [rip + portal_exit_flat_direction]
	mov byte ptr [rbp - 148], r13b
	mov dword ptr [rbp - 104], r12d
	mov rdi, r14
	call get_heading_from_direction
	vmovd ecx, xmm0
	lea rbx, [rbp - 176]
	push 3
	pop r12
	mov edi, NATIVE_SET_ENTITY_HEADING
	mov rsi, rbx
	mov edx, r12d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rdi, r14
	call get_heading_from_direction
	vmovd ecx, xmm0
	mov edi, NATIVE_SET_PED_DESIRED_HEADING
	mov rsi, rbx
	mov edx, r12d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov r14, qword ptr [rbp - 64]
	lea rsi, [rip + portal_exit_local_position]
	mov edi, r14d
	call pass_player_view_through_portal
	vmovss xmm0, dword ptr [rip + int_240a00]
	mov eax, dword ptr [rip + portals_int_2f21dc]
	lea rdi, [rip + portal_exit_flat_direction]
	vmulss xmm2, xmm0, dword ptr [rbp - 216]
	vmulss xmm3, xmm0, dword ptr [rbp - 212]
	vmulss xmm1, xmm0, dword ptr [rbp - 220]
	mov dword ptr [rbp - 576], eax
	vcvttss2si ebx, xmm2
	vmulss xmm2, xmm0, dword ptr [rip + portal_exit_local_position]
	vcvttss2si eax, xmm1
	vcvttss2si r15d, xmm3
	vmulss xmm3, xmm0, dword ptr [rip + portals_int_2f2198]
	mov dword ptr [rbp - 544], eax
	vcvttss2si eax, xmm2
	vmulss xmm2, xmm0, dword ptr [rip + portals_int_2f219c]
	mov qword ptr [rbp - 128], rax
	vcvttss2si eax, xmm3
	vmulss xmm3, xmm0, dword ptr [rip + portal_exit_velocity_x]
	mov qword ptr [rbp - 88], rax
	vcvttss2si eax, xmm2
	vmulss xmm2, xmm0, dword ptr [rip + portal_exit_velocity_y]
	vmulss xmm0, xmm0, dword ptr [rip + portal_fall_speed]
	mov qword ptr [rbp - 72], rax
	vcvttss2si eax, xmm3
	mov qword ptr [rbp - 376], rax
	vcvttss2si r12d, xmm2
	vcvttss2si r13d, xmm0
	call get_heading_from_direction
	vmulss xmm0, xmm0, dword ptr [rip + int_23fea8]
	vcvttss2si r10d, xmm0
	sub rsp, 8
	mov esi, dword ptr [rbp - 576]
	mov ecx, dword ptr [rbp - 544]
	lea rdi, [rip + aPortalDInAtDDD]
	mov edx, r14d
	mov r8d, ebx
	mov r9d, r15d
	xor eax, eax
	push r10
	push r13
	push r12
	push qword ptr [rbp - 376]
	push qword ptr [rbp - 72]
	push qword ptr [rbp - 88]
	push qword ptr [rbp - 128]
	call write_log_line
	add rsp, 64
	cmp byte ptr [rip + is_portal_crossing_enabled], 0
	je .L91ce9
	lea rdi, [rbp - 176]
	xor esi, esi
	call hide_player_for_portal_view
	mov byte ptr [rip + portals_byte_2f2190], 0
	lea rdi, [rip + portal_exit_flat_direction]
	vmovss xmm0, dword ptr [rip + portal_exit_local_position]
	vmovss dword ptr [rbp - 64], xmm0
	vmovss xmm0, dword ptr [rip + portals_int_2f2198]
	vmovss dword ptr [rbp - 208], xmm0
	vmovss xmm0, dword ptr [rip + portals_int_2f219c]
	vmovss dword ptr [rbp - 128], xmm0
	call get_heading_from_direction
	vmovaps xmm3, xmm0
	vmovss xmm0, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 208]
	vmovss xmm2, dword ptr [rbp - 128]
	call teleport_player_to_coords
	lea r15, [rip + long_2f1ef8]
	jmp .L8fcaa
.L91ce9:
	mov r12d, dword ptr [rbp - 104]
	mov r13b, byte ptr [rbp - 148]
	mov al, 1
	lea r15, [rip + long_2f1ef8]
	jmp .L91829
.L91d02:
	mov byte ptr [rip + portals_byte_2f2190], 0
	and dword ptr [rip + portals_int_2f21b8], 0
	push 9
	jmp .L90f26
.L91d17:
	vmovss xmm0, dword ptr [rbp - 504]
	inc r15b
	mov byte ptr [rip + portals_byte_2f2190], r15b
	mov byte ptr [rip + portals_byte_2f2191], 0
	call absolute_float_16da5d
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	seta al
	jmp .L91db1
.L91d42:
	mov byte ptr [rip + portal_frozen_stage], 0
	jmp .L921ef
.L91d4e:
	xor r14d, r14d
	lea r15, [rbp - 368]
	lea r13, [rbp - 448]
	mov rbx, r12
.L91d62:
	cmp r14, 2
	je .L8fb67
	cmp byte ptr [rbp + r14 - 460], 0
	je .L91d95
	vmovaps xmm0, xmmword ptr [rbp - 208]
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r13
	call is_entity_entering_portal
	test eax, eax
	jne .L91f62
.L91d95:
	inc r14
	add rbx, 92
	jmp .L91d62
.L91d9e:
	inc r15b
	mov al, 1
	mov byte ptr [rip + portals_byte_2f2190], r15b
	mov byte ptr [rip + portals_byte_2f2191], 0
.L91db1:
	vmovss xmm0, dword ptr [rip + int_240238]
	vmovaps xmm1, xmmword ptr [rbp - 544]
	vbroadcastss xmm2, dword ptr [rip + int_240034]
	xor ecx, ecx
	lea rdx, [rip + portal_view_spring_state]
	lea r15, [rip + long_2f1ef8]
	mov byte ptr [rip + portals_byte_2f2192], al
	vminss xmm0, xmm0, xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + int_240034]
	vblendvps xmm0, xmm0, xmm2, xmm1
	vaddss xmm0, xmm0, dword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmmword ptr [rbp - 624]
.L91e00:
	cmp rcx, 3
	je .L91e34
	vmovss xmm2, dword ptr [r12]
	vmovss xmm1, dword ptr [rbp + 4*rcx - 220]
	add r12, 4
	vfmadd213ss xmm2, xmm0, dword ptr [rbp + 4*rcx - 512]
	vmovss dword ptr [rdx + 4*rcx + 28], xmm1
	vmovss dword ptr [rdx + 4*rcx + 40], xmm2
	inc rcx
	jmp .L91e00
.L91e34:
	push 3
	pop r12
	test al, al
	jne .L90f2f
	and dword ptr [rip + portal_fall_speed], 0
	jmp .L90f2f
.L91e4c:
	lea rdi, [rbp - 176]
	lea rsi, [rbp - 448]
	lea rdx, [rbp - 244]
	push 50
	pop r8
	mov ecx, r13d
	call shoot_bullet_between_points
	mov eax, dword ptr [rip + menu_frame_counter]
	lea rdi, [rip + aPortalAShotInt]
	mov esi, ebx
	mov dword ptr [rip + portals_int_2f23fc], eax
	xor eax, eax
	call write_log_line
	jmp .L8fd14
.L91e8e:
	imul rax, rdx, 92
	mov r15b, byte ptr [rip + portals_byte_2f2209]
	vmovss dword ptr [rbp - 576], xmm2
	vmovss dword ptr [rbp - 544], xmm3
	vmovss dword ptr [rbp - 376], xmm4
	mov qword ptr [rbp - 128], rcx
	mov qword ptr [rbp - 104], rdx
	cmp byte ptr [rax + r12 + 85], 0
	lea rsi, [r12 + rax]
	mov qword ptr [rbp - 64], rsi
	je .L921bf
.L91ecd:
	vmovss xmm0, dword ptr [rip + int_240774]
	vmovaps xmm1, xmmword ptr [rbp - 208]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x6a,0x03,0x26,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x33,0x02,0x26,0x00
.endif
	vmovss dword ptr [rip + portals_int_2f2250], xmm0
.L91eee:
	mov rdi, qword ptr [rbp - 64]
	lea r14, [rbp - 244]
	lea rsi, [rip + portals_data_2f223c]
	mov rdx, r14
	call to_portal_local_coordinates
	test r15b, r15b
	vxorps xmm0, xmm0, xmm0
	sete al
	vucomiss xmm0, dword ptr [r14 + 8]
	setae r14b
	and r14b, al
	cmp r14b, 1
	jne .L91fb6
	imul r15, qword ptr [rbp - 128], 92
	mov byte ptr [rbp - 148], r14b
	add r15, r12
	push 4
	pop r13
	push 1
	pop r14
.L91f40:
	cmp r13, 40
	je .L91fc5
	mov rdi, qword ptr [rbp - 64]
	lea rdx, [rbx + r13]
	mov rsi, r15
	mov ecx, r14d
	mov r8, rdx
	call transform_vector_between_frames
	add r13, 12
	jmp .L91f40
.L91f62:
	vmovups ymm0, ymmword ptr [rbp - 368]
	vmovups ymm1, ymmword ptr [rbp - 340]
	mov rax, qword ptr [rbp - 448]
	mov ecx, dword ptr [rbp - 440]
	inc r14b
	mov byte ptr [rip + portal_frozen_stage], r14b
	mov byte ptr [rip + portals_byte_2f2209], 0
	vmovups ymmword ptr [rip + portals_block_2f220c], ymm0
	vmovups ymmword ptr [rip + portals_data_2f2228], ymm1
	mov qword ptr [rip + portals_long_2f2248], rax
	mov dword ptr [rip + portals_int_2f2250], ecx
	push 2
	pop r13
	jmp .L921eb
.L91fb6:
	push 2
	pop rax
	mov rcx, qword ptr [rbp - 104]
	mov dword ptr [rbp - 64], eax
	jmp .L92094
.L91fc5:
	mov r13, qword ptr [rbp - 64]
	lea rdx, [rip + portals_data_2f223c]
	mov rsi, r15
	xor ecx, ecx
	xor r14d, r14d
	mov r8, rdx
	mov rdi, r13
	call transform_vector_between_frames
	lea rdx, [rip + portals_long_2f2248]
	push 1
	pop rcx
	mov rdi, r13
	mov rsi, r15
	mov r8, rdx
	call transform_vector_between_frames
	mov rax, qword ptr [rbp - 104]
	lea r13, [r15 + 36]
	lea rdi, [rip + portals_long_2f2248]
	mov rsi, r13
	mov byte ptr [rip + portal_blend_source_index], al
	mov rax, qword ptr [rbp - 128]
	inc al
	mov byte ptr [rip + portal_frozen_stage], al
	mov byte ptr [rip + portals_byte_2f2209], 1
	call dot_product_3d
	lea rax, [rip + portals_data_27b964]
.L92032:
	cmp r14, 3
	je .L92066
	movzx ecx, byte ptr [r15 + 85]
	vmovss xmm1, dword ptr [rax + 4*rcx]
	vucomiss xmm1, xmm0
	jbe .L92066
	vmovss xmm2, dword ptr [r13 + 4*r14]
	vsubss xmm1, xmm1, xmm0
	vfmadd213ss xmm2, xmm1, dword ptr [rbx + 4*r14 + 64]
	vmovss dword ptr [rbx + 4*r14 + 64], xmm2
	inc r14
	jmp .L92032
.L92066:
	lea rsi, [rip + portals_data_2f223c]
	lea rdx, [rbp - 244]
	mov rdi, r15
	call to_portal_local_coordinates
	push 6
	pop rax
	mov r15b, 1
	mov dword ptr [rbp - 64], eax
	push 8
	pop r13
	mov rcx, qword ptr [rbp - 128]
	mov r14b, byte ptr [rbp - 148]
.L92094:
	mov rbx, qword ptr [rbp - 88]
	test r15b, r15b
	sete al
	or al, r14b
	jne .L920f0
	vmovss xmm0, dword ptr [rbp - 236]
	mov eax, ecx
	lea rdi, [rip + portals_block_2f220c]
	imul rax, rax, 92
	lea rsi, [rax + r12 + 36]
	vmovss dword ptr [rbp - 128], xmm0
	call get_box_extent_along_axis
	vmovss xmm1, dword ptr [rip + int_24022c]
	vmovss xmm2, dword ptr [rbp - 128]
	vucomiss xmm1, xmm2
	ja .L921e4
	vaddss xmm0, xmm0, dword ptr [rip + int_2403e8]
	vucomiss xmm2, xmm0
	jae .L921e4
.L920f0:
	test r14b, r14b
	je .L921b9
	movzx r14d, byte ptr [rip + portal_blend_source_index]
	add rbx, 112
	lea rsi, [rbp - 244]
	mov rdi, rbx
	mov rbx, rsi
	mov rax, r14
	imul r15, r14, 92
	xor rax, 1
	imul r13, rax, 92
	add r15, r12
	add r13, r12
	call get_world_position
	mov rdi, r15
	mov rsi, r13
	mov rdx, rbx
	xor ecx, ecx
	mov r8, rbx
	call transform_vector_between_frames
	mov edi, r14d
	mov rsi, rbx
	call pass_player_view_through_portal
	vmovss xmm0, dword ptr [rbp - 376]
	vmovss xmm1, dword ptr [rbp - 576]
	movzx ebx, byte ptr [rip + portal_blend_source_index]
	lea rdi, [rip + portals_long_2f2248]
	mov rsi, rdi
	vmulss xmm0, xmm0, xmm0
	vfmadd213ss xmm1, xmm1, xmm0
	vmovss xmm0, dword ptr [rbp - 544]
	vfmadd213ss xmm0, xmm0, xmm1
	vsqrtss xmm0, xmm0, xmm0
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
	vcvttss2si r14d, xmm0
	call dot_product_3d
	vsqrtss xmm0, xmm0, xmm0
	lea rdi, [rip + aPortalHisCarIn]
	mov esi, ebx
	mov edx, r14d
	xor eax, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
	vcvttss2si ecx, xmm0
	call write_log_line
.L921b9:
	mov r13d, dword ptr [rbp - 64]
	jmp .L921eb
.L921bf:
	test r15b, r15b
	je .L92536
	movzx eax, byte ptr [rip + portal_blend_source_index]
	imul rax, rax, 92
	cmp byte ptr [rax + r12 + 85], 0
	jne .L91ecd
	jmp .L91eee
.L921e4:
	mov byte ptr [rip + portal_frozen_stage], 0
.L921eb:
	mov r15, qword ptr [rbp - 72]
.L921ef:
	test r13b, 2
	je .L92303
	cmp byte ptr [rip + is_portal_entity_frozen], 0
	jne .L92246
	mov rdx, qword ptr [rbp - 144]
	mov rcx, qword ptr [rbp - 136]
	mov qword ptr [rip + portal_frozen_entity], rdx
	mov qword ptr [rip + portals_long_2f2260], rcx
	mov byte ptr [rip + is_portal_entity_frozen], 1
	sub rsp, 16
	and qword ptr [rsp], 0
	push 4
	pop rsi
	mov edi, NATIVE_SET_ENTITY_COMPLETELY_DISABLE_COLLISION
	xor r8d, r8d
	xor r9d, r9d
	vzeroupper
	call call_native_with_arguments
	pop rcx
	pop rdx
.L92246:
	vmovss xmm0, dword ptr [rbp - 272]
	vmovss xmm1, dword ptr [rbp - 268]
	vmovss xmm2, dword ptr [rbp - 264]
	xor eax, eax
	lea rcx, [rip + portal_frozen_stage]
.L92267:
	cmp rax, 3
	je .L92296
	vmovss xmm3, dword ptr [rcx + 4*rax + 4]
	vfnmadd213ss xmm3, xmm0, dword ptr [rcx + 4*rax + 52]
	vfnmadd231ss xmm3, xmm1, dword ptr [rcx + 4*rax + 16]
	vfnmadd231ss xmm3, xmm2, dword ptr [rcx + 4*rax + 28]
	vmovss dword ptr [rbp + 4*rax - 232], xmm3
	inc rax
	jmp .L92267
.L92296:
	lea rdi, [rip + portals_block_2f220c]
	lea rsi, [rbp - 256]
	vzeroupper
	call get_rotation_from_axes
	call start_portal_view_blend
	lea r14, [rbp - 144]
	push 8
	pop rdx
	mov ebx, r13d
	mov r13, r15
	lea rcx, [rbp - 232]
	push 1
	pop r15
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	mov rsi, r14
	mov r8, r15
	xor r9d, r9d
	call call_native_with_position
	push 6
	pop rdx
	push 2
	pop r8
	mov r9, r15
	mov edi, NATIVE_SET_ENTITY_ROTATION
	mov rsi, r14
	lea rcx, [rbp - 256]
	mov r15, r13
	mov r13d, ebx
	call call_native_with_position
.L92303:
	cmp r13d, 8
	jb .L923dc
	lea rbx, [rbp - 368]
	lea rsi, [rip + portals_data_27b958]
	mov rdi, rbx
	vzeroupper
	call get_box_extent_along_axis
	vmovss dword ptr [rbp - 128], xmm0
	call release_portal_frozen_entity
	movzx eax, byte ptr [rip + portal_blend_source_index]
	imul rax, rax, 92
	add r12, rax
	mov rdi, r12
	call capture_view_for_blend
	vmovss xmm2, dword ptr [rbx + 56]
	vmovss xmm0, dword ptr [rbx + 48]
	vmovss xmm1, dword ptr [rbx + 52]
	lea rdi, [rbp - 596]
	vmovss dword ptr [rbp - 64], xmm2
	vaddss xmm2, xmm2, dword ptr [rip + int_240138]
	call get_ground_height_at
	cmp eax, 2
	jne .L923dc
	vmovss xmm0, dword ptr [rbp - 128]
	vaddss xmm0, xmm0, dword ptr [rbp - 596]
	vucomiss xmm0, dword ptr [rbp - 64]
	jbe .L923dc
	add r15, 112
	lea rbx, [rbp - 232]
	vmovss dword ptr [rbp - 128], xmm0
	mov rdi, r15
	mov rsi, rbx
	call get_world_position
	vmovss xmm0, dword ptr [rbp - 128]
	lea rsi, [rbp - 144]
	vaddss xmm0, xmm0, dword ptr [rip + int_240858]
	vsubss xmm0, xmm0, dword ptr [rbp - 64]
	vaddss xmm0, xmm0, dword ptr [rbx + 8]
	vmovss dword ptr [rbx + 8], xmm0
	push 8
	pop rdx
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	mov rcx, rbx
	xor r9d, r9d
	call call_native_with_position
.L923dc:
	vmovss xmm0, dword ptr [rip + portals_long_2f2248]
	vmovss xmm1, dword ptr [rip + portals_data_2f224c]
	vmovss xmm2, dword ptr [rip + portals_int_2f2250]
	lea rdi, [rbp - 144]
	push 1
	pop rsi
	vzeroupper
	call set_entity_velocity
	jmp .L8fb74
.L9240b:
	vaddss xmm0, xmm2, dword ptr [rip + int_23fc04]
	vcmpltss xmm1, xmm2, dword ptr [rip + int_240560]
	vblendvps xmm0, xmm2, xmm0, xmm1
.L92422:
	vmovss dword ptr [rip + portal_view_roll_amount], xmm0
	mov byte ptr [rip + portals_byte_2f23f4], 1
	mov r12d, dword ptr [rbp - 104]
	mov r13b, byte ptr [rbp - 148]
.L9243c:
	lea r15, [rip + long_2f1ef8]
.L92443:
	call start_portal_view_blend
	lea rbx, [rbp - 176]
	push 1
	pop rsi
	mov rdi, rbx
	call hide_player_for_portal_view
	lea rcx, [rip + portal_exit_local_position]
	push 8
	pop rdx
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	mov rsi, rbx
	xor r9d, r9d
	call call_native_with_position
.L92478:
	test r12b, 8
	je .L924dd
	lea rdi, [rbp - 176]
	xor esi, esi
	call hide_player_for_portal_view
	movzx eax, r13b
	imul rdi, rax, 92
	add rdi, r15
	call capture_view_for_blend
	vmovss xmm0, dword ptr [rip + portal_invincibility_time_left]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L924dd
	vmovss xmm0, dword ptr [rip + portal_fall_speed]
	vmovss dword ptr [rip + portals_int_2f21f0], xmm0
	cmp dword ptr [rip + is_player_control_blocked], 0
	jne .L924dd
	lea rdi, [rbp - 176]
	push 1
	pop rsi
	call set_player_invincible
	mov byte ptr [rip + is_portal_invincibility_on], 1
.L924dd:
	test r12b, 10
	je .L92509
	vmovss xmm0, dword ptr [rip + portal_exit_velocity_x]
	vmovss xmm1, dword ptr [rip + portal_exit_velocity_y]
	vmovss xmm2, dword ptr [rip + portal_fall_speed]
	lea rdi, [rbp - 176]
	call set_entity_velocity_14ed36
	jmp .L92512
.L92509:
	test r12d, r12d
	je .L8fcaa
.L92512:
	lea rsi, [rbp - 176]
	push 4
	pop rdx
	mov edi, NATIVE_SET_PED_CAPSULE
	mov ecx, 1036831949
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	jmp .L8fcaa
.L92536:
	xor r15d, r15d
	jmp .L91eee
	.size update_portal_gun, . - update_portal_gun
.endif

// Hooks or removes the render phase that draws the view through portals.
.ifndef FROM_C_install_portal_view_phase
	.section .text.install_portal_view_phase,"ax",@progbits
	.globl install_portal_view_phase
	.type install_portal_view_phase,@function
install_portal_view_phase:
.if GAME_VERSION == 1002
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14d, edi
	mov edi, 204282984
	call read_game_global_pointer
	test rax, rax
	mov rbx, rax
	movabs r13, 6288513089504826096
	sete al
	or al, byte ptr [rip + is_portal_view_phase_installed]
	test al, 1
	jne .Lac1ac
	mov r15, qword ptr [rbx]
	mov byte ptr [rip + is_portal_view_phase_installed], 1
	lea rax, [r15 - 177799168]
	cmp rax, -23216129
	ja .Lac1ac
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Lac1ac
	cmp qword ptr [r15 - 48], r13
	jne .Lac1ac
	call reset_portal_view_globals
	mov rdi, rbx
	call remove_portal_view_phase
	lea rdi, [rip + aPortalViewTheP]
	xor eax, eax
	mov qword ptr [rbx], GAME_A5BAFC0
	call write_log_line
.Lac1ac:
	test r14d, r14d
	je .Lac212
	cmp dword ptr [rip + portal_override_mode], 0
	je .Lac212
	mov eax, dword ptr [rip + portal_override_mode]
	xor ecx, ecx
	lea rdx, [rip + draw_portal_view]
	cmp eax, 3
	cmovge rcx, rdx
	mov qword ptr [rip + portal_view_phase_pointer], rcx
	mov r14, qword ptr [rip + original_portal_phase]
	test r14, r14
	je .Lac328
	cmp qword ptr [rip + long_2cd940], 0
	jne .Lac328
	mov r15, qword ptr [GAME_EAB70A0]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Lac25a
	mov r15, qword ptr [r15 + 1312]
	jmp .Lac25d
.Lac212:
	cmp qword ptr [rip + original_portal_phase], 0
	je .Lac336
	cmp dword ptr [rip + is_render_shutdown_started], 0
	jne .Lac336
	call finish_render_shutdown
	mov esi, dword ptr [rip + int_2cd624]
	mov edx, dword ptr [rip + int_2cd620]
	lea rdi, [rip + aPortalViewOffU]
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
.Lac25a:
	xor r15d, r15d
.Lac25d:
	movabs rax, 627065227072
	mov r12, qword ptr [rax]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .Lac291
	mov rax, qword ptr [r12]
	cmp rax, r14
	jne .Lac291
	mov eax, dword ptr [r12 + 396]
	cmp eax, dword ptr [r14 + 12]
	je .Lac31a
.Lac291:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Lac321
	mov eax, 4634368
	mov edi, 432
	call rax
	test rax, rax
	je .Lac321
	mov r8d, dword ptr [r14 + 12]
	mov r12, rax
	lea rax, [rip + portals_data_2cb80c]
	lea rcx, [r14 + 1952]
	lea r9, [rip + portals_data_2cb808]
	mov qword ptr [rsp], rax
	push 41
	pop rdx
	mov eax, 63140288
	mov rdi, r12
	mov rsi, r14
	call rax
	mov eax, dword ptr [r15 + 172]
	movabs r14, 627065227072
	lea rdi, [rip + aPortalViewAPic]
	mov rsi, r12
	mov dword ptr [r12 + 400], eax
	mov qword ptr [r14], r12
	xor eax, eax
	mov edx, dword ptr [r12 + 396]
	call write_log_line
	mov r12, qword ptr [r14]
.Lac31a:
	mov qword ptr [rip + long_2cd940], r12
.Lac321:
	mov r14, qword ptr [rip + original_portal_phase]
.Lac328:
	test r14, r14
	jne .Lac336
	cmp dword ptr [rip + portals_int_2cd638], 0
	je .Lac345
.Lac336:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lac345:
	test rbx, rbx
	je .Lac3ae
	mov rax, qword ptr [rbx]
	cmp rax, GAME_A5BAFC0
	jne .Lac39f
	cmp byte ptr [rbx + 1873], 0
	jne .Lac39f
	cmp byte ptr [rbx + 1875], 1
	jne .Lac39f
	mov ecx, 173780896
	lea rax, [rip + portal_phase_vtable_copy]
	mov qword ptr [rip + portal_phase_vtable_copy], r13
	mov qword ptr [rip + portals_long_2d0e48], GAME_A5BAFC0
.Lac385:
	cmp rcx, 173781120
	je .Lac3d9
	mov rdx, qword ptr [rcx]
	mov qword ptr [rcx + rax - 173780880], rdx
	add rcx, 8
	jmp .Lac385
.Lac39f:
	mov dword ptr [rip + portals_int_2cd638], 1
	mov rdx, qword ptr [rbx]
	jmp .Lac3ba
.Lac3ae:
	mov dword ptr [rip + portals_int_2cd638], 1
	xor edx, edx
.Lac3ba:
	lea rdi, [rip + aPortalViewTheS]
	mov rsi, rbx
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
.Lac3d9:
	xor ecx, ecx
	lea rdi, [rip + portals_data_2226e0]
	lea r8, [rip + portals_data_225d30]
.Lac3e9:
	cmp rcx, 32
	je .Lac412
	movzx esi, byte ptr [rdi + 2*rcx]
	mov rdx, qword ptr [rax + 8*rsi + 48]
	cmp rdx, qword ptr [rdi + 2*rcx + 8]
	jne .Lac49f
	mov rdx, qword ptr [rcx + r8]
	add rcx, 8
	mov qword ptr [rax + 8*rsi + 48], rdx
	jmp .Lac3e9
.Lac412:
	cmp qword ptr [rip + portals_long_2d0ef0], 4199120
	jne .Lac4c5
	cmp qword ptr [rip + portals_long_2d0f08], 4199120
	jne .Lac4c5
	cmp qword ptr [rip + portals_long_2d0f10], 4199120
	jne .Lac4c5
	lea rax, [rip + inside_4062]
	mov qword ptr [rip + original_portal_phase], rbx
	lea rdi, [rip + aPortalViewOnPh]
	mov rsi, rbx
	mov qword ptr [rip + portals_long_2d0ef0], rax
	lea rax, [rip + forward_portal_phase_step_a]
	mov qword ptr [rip + portals_long_2d0f08], rax
	lea rax, [rip + forward_portal_phase_step_b]
	mov qword ptr [rip + portals_long_2d0f10], rax
	lea rax, [rip + portals_data_2d0e70]
	mov qword ptr [rbx], rax
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
.Lac49f:
	mov dword ptr [rip + portals_int_2cd638], 2
	lea rdi, [rip + aPortalViewFunc]
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
.Lac4c5:
	mov dword ptr [rip + portals_int_2cd638], 3
	lea rdi, [rip + aPortalViewTheP_0]
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
.else
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14d, edi
	mov edi, 203614728
	call read_game_global_pointer
	test rax, rax
	mov rbx, rax
	movabs r13, 6288513089504826096
	sete al
	or al, byte ptr [rip + data_2f6078_v3]
	test al, 1
	jne .Lv3_ac2e3
	mov r15, qword ptr [rbx]
	mov byte ptr [rip + data_2f6078_v3], 1
	lea rax, [r15 - 177127424]
	cmp rax, -23199745
	ja .Lv3_ac2e3
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Lv3_ac2e3
	cmp qword ptr [r15 - 48], r13
	jne .Lv3_ac2e3
	call reset_portal_view_globals
	mov rdi, rbx
	call remove_portal_view_phase
	lea rdi, [rip + data_254bdc_v3]
	xor eax, eax
	mov qword ptr [rbx], GAME_A5BAFC0
	call write_log_line
.Lv3_ac2e3:
	test r14d, r14d
	je .Lv3_ac3ca
	cmp dword ptr [rip + portal_override_mode], 0
	je .Lv3_ac3ca
	mov eax, dword ptr [rip + portal_override_mode]
	xor ecx, ecx
	lea rdx, [rip + draw_portal_view]
	cmp eax, 3
	cmovge rcx, rdx
	mov qword ptr [rip + portal_view_phase_pointer], rcx
	cmp byte ptr [rip + data_2cd988_v3], 0
	je .Lv3_ac346
	mov al, byte ptr [rip + data_2f6079_v3]
	test al, 1
	jne .Lv3_ac346
	or al, 1
	lea rdi, [rip + data_250862_v3]
	mov byte ptr [rip + data_2f6079_v3], al
	xor eax, eax
	movzx esi, byte ptr [rip + data_2cd988_v3]
	call write_log_line
.Lv3_ac346:
	cmp dword ptr [rip + data_2cd624_v3], 0
	je .Lv3_ac38f
	mov al, byte ptr [rip + data_2f6079_v3]
	test al, 2
	jne .Lv3_ac38f
	or al, 2
	lea rdi, [rip + data_25b23c_v3]
	mov byte ptr [rip + data_2f6079_v3], al
	xor eax, eax
	vcvttss2si esi, dword ptr [rip + data_2c9030_v3]
	vcvttss2si edx, dword ptr [rip + data_2c9034_v3]
	vcvttss2si ecx, dword ptr [rip + data_2c9038_v3]
	vcvttss2si r8d, dword ptr [rip + data_2c903c_v3]
	call write_log_line
.Lv3_ac38f:
	mov r14, qword ptr [rip + original_portal_phase]
	test r14, r14
	je .Lv3_ac4e0
	cmp qword ptr [rip + data_2cd940_v3], 0
	jne .Lv3_ac4e0
	mov r15, qword ptr [GAME_EAB70A0]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Lv3_ac412
	mov r15, qword ptr [r15 + 1312]
	jmp .Lv3_ac415
.Lv3_ac3ca:
	cmp qword ptr [rip + original_portal_phase], 0
	je .Lv3_ac4ee
	cmp dword ptr [rip + is_render_shutdown_started], 0
	jne .Lv3_ac4ee
	call finish_render_shutdown
	mov esi, dword ptr [rip + data_2cd624_v3]
	mov edx, dword ptr [rip + data_2cd620_v3]
	lea rdi, [rip + data_2563b7_v3]
.Lv3_ac3fd:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
.Lv3_ac412:
	xor r15d, r15d
.Lv3_ac415:
	movabs rax, 627065227072
	mov r12, qword ptr [rax]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .Lv3_ac449
	mov rax, qword ptr [r12]
	cmp rax, r14
	jne .Lv3_ac449
	mov eax, dword ptr [r12 + 396]
	cmp eax, dword ptr [r14 + 12]
	je .Lv3_ac4d2
.Lv3_ac449:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Lv3_ac4d9
	mov eax, 26633920
	mov edi, 432
	call rax
	test rax, rax
	je .Lv3_ac4d9
	mov r8d, dword ptr [r14 + 12]
	mov r12, rax
	lea rax, [rip + data_2cb81c_v3]
	lea rcx, [r14 + 1952]
	lea r9, [rip + data_2cb818_v3]
	mov qword ptr [rsp], rax
	push 41
	pop rdx
	mov eax, 62126864
	mov rdi, r12
	mov rsi, r14
	call rax
	mov eax, dword ptr [r15 + 172]
	movabs r14, 627065227072
	lea rdi, [rip + data_25b33d_v3]
	mov rsi, r12
	mov dword ptr [r12 + 400], eax
	mov qword ptr [r14], r12
	xor eax, eax
	mov edx, dword ptr [r12 + 396]
	call write_log_line
	mov r12, qword ptr [r14]
.Lv3_ac4d2:
	mov qword ptr [rip + data_2cd940_v3], r12
.Lv3_ac4d9:
	mov r14, qword ptr [rip + original_portal_phase]
.Lv3_ac4e0:
	test r14, r14
	jne .Lv3_ac4ee
	cmp dword ptr [rip + data_2cd638_v3], 0
	je .Lv3_ac4fd
.Lv3_ac4ee:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lv3_ac4fd:
	test rbx, rbx
	je .Lv3_ac593
	mov rax, qword ptr [rbx]
	cmp rax, GAME_A5BAFC0
	jne .Lv3_ac55b
	cmp byte ptr [rbx + 1873], 0
	jne .Lv3_ac55b
	cmp byte ptr [rbx + 1875], 1
	jne .Lv3_ac55b
	mov ecx, 173108800
	lea rax, [rip + data_2d0e40_v3]
	mov qword ptr [rip + data_2d0e40_v3], r13
	mov qword ptr [rip + data_2d0e48_v3], GAME_A5BAFC0
.Lv3_ac541:
	cmp rcx, 173109024
	je .Lv3_ac5bd
	mov rdx, qword ptr [rcx]
	mov qword ptr [rcx + rax - 173108784], rdx
	add rcx, 8
	jmp .Lv3_ac541
.Lv3_ac55b:
	mov dword ptr [rip + data_2cd638_v3], 1
	lea rdi, [rip + data_260b79_v3]
	mov rsi, rbx
	xor eax, eax
	mov rdx, qword ptr [rbx]
	call write_log_line
	movzx esi, byte ptr [rbx + 1873]
	movzx edx, byte ptr [rbx + 1875]
	lea rdi, [rip + data_25ca39_v3]
	jmp .Lv3_ac3fd
.Lv3_ac593:
	mov dword ptr [rip + data_2cd638_v3], 1
	lea rdi, [rip + data_260b79_v3]
	xor esi, esi
	xor edx, edx
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
.Lv3_ac5bd:
	xor ecx, ecx
	lea rdi, [rip + data_222b50_v3]
	lea r8, [rip + data_2261a0_v3]
.Lv3_ac5cd:
	cmp rcx, 32
	je .Lv3_ac5f6
	movzx esi, byte ptr [rdi + 2*rcx]
	mov rdx, qword ptr [rax + 8*rsi + 48]
	cmp rdx, qword ptr [rdi + 2*rcx + 8]
	jne .Lv3_ac683
	mov rdx, qword ptr [rcx + r8]
	add rcx, 8
	mov qword ptr [rax + 8*rsi + 48], rdx
	jmp .Lv3_ac5cd
.Lv3_ac5f6:
	cmp qword ptr [rip + data_2d0ef0_v3], 4205072
	jne .Lv3_ac6a9
	cmp qword ptr [rip + data_2d0f08_v3], 4205072
	jne .Lv3_ac6a9
	cmp qword ptr [rip + data_2d0f10_v3], 4205072
	jne .Lv3_ac6a9
	lea rax, [rip + inside_4062]
	mov qword ptr [rip + original_portal_phase], rbx
	lea rdi, [rip + data_24890b_v3]
	mov rsi, rbx
	mov qword ptr [rip + data_2d0ef0_v3], rax
	lea rax, [rip + forward_portal_phase_step_a]
	mov qword ptr [rip + data_2d0f08_v3], rax
	lea rax, [rip + forward_portal_phase_step_b]
	mov qword ptr [rip + data_2d0f10_v3], rax
	lea rax, [rip + portals_data_2d0e70]
	mov qword ptr [rbx], rax
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
.Lv3_ac683:
	mov dword ptr [rip + data_2cd638_v3], 2
	lea rdi, [rip + data_248188_v3]
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
.Lv3_ac6a9:
	mov dword ptr [rip + data_2cd638_v3], 3
	lea rdi, [rip + data_25329e_v3]
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
.endif
	.size install_portal_view_phase, . - install_portal_view_phase
.endif

// Builds a portal's oval outline, clips it and projects it to screen points.
.ifndef FROM_C_clip_portal_outline_to_screen
	.section .text.clip_portal_outline_to_screen,"ax",@progbits
	.globl clip_portal_outline_to_screen
	.type clip_portal_outline_to_screen,@function
clip_portal_outline_to_screen:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 840
	xor r12d, r12d
	cmp byte ptr [rsi + 84], 0
	je .Ld7bea
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rsi + 48]
	mov r15, rsi
	jae .Ld7bea
	vucomiss xmm0, dword ptr [r15 + 52]
	jae .Ld7bea
	mov r14, rdi
	lea rsi, [rdi + 36]
	mov rdi, r15
	mov rbx, rdx
	call get_distance_from_camera_plane
	vxorps xmm3, xmm3, xmm3
	vucomiss xmm3, xmm0
	jae .Ld7bea
	vmovss xmm4, dword ptr [rip + int_23fd10]
	xor r13d, r13d
	lea r12, [rbp - 880]
.Ld7968:
	cmp r13, 64
	je .Ld7a06
	vmulss xmm0, xmm4, dword ptr [r15 + 48]
	vmulss xmm1, xmm3, dword ptr [r15 + 52]
	xor eax, eax
.Ld7980:
	cmp rax, 3
	je .Ld79a8
	vmulss xmm2, xmm1, dword ptr [r15 + 4*rax + 24]
	vfmadd231ss xmm2, xmm0, dword ptr [r15 + 4*rax + 12]
	vaddss xmm2, xmm2, dword ptr [r15 + 4*rax]
	vmovss dword ptr [rbp + 4*rax - 880], xmm2
	inc rax
	jmp .Ld7980
.Ld79a8:
	vmulss xmm1, xmm3, dword ptr [rip + portals_int_240948]
	vmovss xmm0, dword ptr [rip + portals_int_23ff20]
	imul rdx, r13, 12
	mov rdi, r14
	mov rsi, r12
	vmovss dword ptr [rbp - 64], xmm3
	vmovss dword ptr [rbp - 44], xmm4
	add rdx, rbx
	vfmadd231ss xmm1, xmm4, xmm0
	vmovss dword ptr [rbp - 48], xmm1
	call transform_point_to_view_space
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm3, dword ptr [rbp - 64]
	vmovss xmm4, dword ptr [rbp - 48]
	inc r13
	vmulss xmm0, xmm0, dword ptr [rip + portals_int_23fe38]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x1d,0x1f,0x85,0x16,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x1d,0x76,0x87,0x16,0x00
.endif
	jmp .Ld7968
.Ld7a06:
	xor r12d, r12d
	push 64
	pop rsi
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	lea r13, [rip + jpt_D7A42]
	vxorps xmm5, xmm5, xmm5
	vmovaps xmmword ptr [rbp - 64], xmm0
.Ld7a25:
	test esi, esi
	je .Ld7b85
	cmp r12d, 4
	jae .Ld7b85
	mov eax, r12d
	movsxd rax, dword ptr [r13 + 4*rax]
	add rax, r13
	jmp rax
	vmovss xmm0, dword ptr [r14 + 48]
	vxorps xmm1, xmm1, xmm1
	jmp .Ld7a78
	vmovss xmm1, dword ptr [r14 + 52]
	jmp .Ld7a63
	vmovss xmm0, dword ptr [r14 + 52]
	vxorps xmm1, xmm0, xmmword ptr [rbp - 64]
.Ld7a63:
	vxorps xmm0, xmm0, xmm0
	jmp .Ld7a78
	vmovss xmm0, dword ptr [r14 + 48]
	vxorps xmm1, xmm1, xmm1
	vxorps xmm0, xmm0, xmmword ptr [rbp - 64]
.Ld7a78:
	mov eax, esi
	xor ecx, ecx
	mov r8, rbx
	xor r15d, r15d
	sar eax, 31
	andn edi, eax, esi
.Ld7a8a:
	cmp rcx, rdi
	je .Ld7b62
	imul r9, rcx, 12
	inc rcx
	mov eax, ecx
	cdq
	idiv esi
	vmulss xmm2, xmm1, dword ptr [rbx + r9 + 4]
	vfmadd231ss xmm2, xmm0, dword ptr [rbx + r9]
	vaddss xmm2, xmm2, dword ptr [rbx + r9 + 8]
	vucomiss xmm2, xmm5
	jb .Ld7ae3
	cmp r15d, 67
	jg .Ld7ae3
	movsxd rax, r15d
	add r9, rbx
	inc r15d
	imul rax, rax, 12
	mov r10d, dword ptr [r9 + 8]
	mov dword ptr [rbp + rax - 872], r10d
	mov r9, qword ptr [r9]
	mov qword ptr [rbp + rax - 880], r9
.Ld7ae3:
	imul rax, rdx, 12
	vucomiss xmm2, xmm5
	setae dl
	vmulss xmm3, xmm1, dword ptr [rbx + rax + 4]
	vfmadd231ss xmm3, xmm0, dword ptr [rbx + rax]
	vaddss xmm3, xmm3, dword ptr [rbx + rax + 8]
	vucomiss xmm3, xmm5
	setae r9b
	cmp dl, r9b
	je .Ld7b59
	cmp r15d, 67
	jg .Ld7b59
	vsubss xmm3, xmm2, xmm3
	movsxd rdx, r15d
	add rax, rbx
	xor r9d, r9d
	imul rdx, rdx, 12
	vdivss xmm2, xmm2, xmm3
	lea rdx, [rbp + rdx - 880]
.Ld7b30:
	cmp r9, 3
	je .Ld7b56
	vmovss xmm3, dword ptr [r8 + 4*r9]
	vmovss xmm4, dword ptr [rax + 4*r9]
	vsubss xmm4, xmm4, xmm3
	vfmadd213ss xmm4, xmm2, xmm3
	vmovss dword ptr [rdx + 4*r9], xmm4
	inc r9
	jmp .Ld7b30
.Ld7b56:
	inc r15d
.Ld7b59:
	add r8, 12
	jmp .Ld7a8a
.Ld7b62:
	imul edx, r15d, 12
	mov rdi, rbx
	lea rsi, [rbp - 880]
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xc1,0x84,0xf2,0xff
.else
	.byte 0x67,0xe8,0x9c,0x82,0xf2,0xff
.endif
	vxorps xmm5, xmm5, xmm5
	inc r12d
	mov esi, r15d
	jmp .Ld7a25
.Ld7b85:
	vmovss xmm0, dword ptr [rip + int_240138]
	mov eax, esi
	xor ecx, ecx
	sar eax, 31
	andn eax, eax, esi
	imul rax, rax, 12
.Ld7b9d:
	cmp rax, rcx
	je .Ld7be0
	vmulss xmm1, xmm0, dword ptr [rbx + rcx]
	vmovss xmm2, dword ptr [rbx + rcx + 8]
	vmulss xmm1, xmm1, dword ptr [r14 + 48]
	vdivss xmm1, xmm1, xmm2
	vaddss xmm1, xmm1, xmm0
	vmovss dword ptr [rbx + rcx], xmm1
	vmulss xmm1, xmm0, dword ptr [rbx + rcx + 4]
	vmulss xmm1, xmm1, dword ptr [r14 + 52]
	vdivss xmm1, xmm1, xmm2
	vsubss xmm1, xmm0, xmm1
	vmovss dword ptr [rbx + rcx + 4], xmm1
	add rcx, 12
	jmp .Ld7b9d
.Ld7be0:
	xor r12d, r12d
	cmp esi, 3
	cmovge r12d, esi
.Ld7bea:
	mov eax, r12d
	add rsp, 840
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size clip_portal_outline_to_screen, . - clip_portal_outline_to_screen
.endif

// Returns how far a point lies in front of a view along its axis.
.ifndef FROM_C_get_distance_from_camera_plane
	.section .text.get_distance_from_camera_plane,"ax",@progbits
	.globl get_distance_from_camera_plane
	.type get_distance_from_camera_plane,@function
get_distance_from_camera_plane:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovsd xmm0, qword ptr [rsi]
	vmovsd xmm1, qword ptr [rdi]
	lea rax, [rbp - 16]
	vsubps xmm0, xmm0, xmm1
	vmovlps qword ptr [rax], xmm0
	vmovss xmm0, dword ptr [rsi + 8]
	lea rsi, [rdi + 36]
	vsubss xmm0, xmm0, dword ptr [rdi + 8]
	mov rdi, rax
	vmovss dword ptr [rax + 8], xmm0
	call dot_product_3d
	add rsp, 16
	pop rbp
	ret
	.size get_distance_from_camera_plane, . - get_distance_from_camera_plane
.endif

// Converts a world point into camera coordinates.
.ifndef FROM_C_transform_point_to_view_space
	.section .text.transform_point_to_view_space,"ax",@progbits
	.globl transform_point_to_view_space
	.type transform_point_to_view_space,@function
transform_point_to_view_space:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	vmovsd xmm0, qword ptr [rsi]
	vmovsd xmm1, qword ptr [rdi + 36]
	lea r15, [rbp - 40]
	mov r14, rdi
	mov rbx, rdx
	vsubps xmm0, xmm0, xmm1
	vmovlps qword ptr [r15], xmm0
	vmovss xmm0, dword ptr [rsi + 8]
	mov rsi, r14
	vsubss xmm0, xmm0, dword ptr [rdi + 44]
	mov rdi, r15
	vmovss dword ptr [r15 + 8], xmm0
	call dot_product_3d
	lea rsi, [r14 + 12]
	mov rdi, r15
	vmovss dword ptr [rbx], xmm0
	call dot_product_3d
	add r14, 24
	mov rdi, r15
	vmovss dword ptr [rbx + 4], xmm0
	mov rsi, r14
	call dot_product_3d
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm0, xmm1
	vmovss dword ptr [rbx + 8], xmm0
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size transform_point_to_view_space, . - transform_point_to_view_space
.endif

// Returns the clamped bounding box of a list of screen points.
.ifndef FROM_C_get_screen_points_bounds
	.section .text.get_screen_points_bounds,"ax",@progbits
	.globl get_screen_points_bounds
	.type get_screen_points_bounds,@function
get_screen_points_bounds:
	vbroadcastss xmm1, dword ptr [rip + int_23fd10]
	mov eax, esi
	vxorps xmm0, xmm0, xmm0
	xor ecx, ecx
	sar eax, 31
	andn eax, eax, esi
	imul rax, rax, 12
.Ld7cde:
	cmp rax, rcx
	je .Ld7cf6
	vmovsd xmm2, qword ptr [rdi + rcx]
	add rcx, 12
	vmaxps xmm0, xmm2, xmm0
	vminps xmm1, xmm2, xmm1
	jmp .Ld7cde
.Ld7cf6:
	vmovlhps xmm0, xmm1, xmm0
	vaddps xmm0, xmm0, xmmword ptr [rip + portals_block_2417e0]
	vmovaps xmm1, xmmword ptr [rip + portals_block_240d50]
	vcmpltps xmm2, xmm1, xmm0
	vcmpltps xmm3, xmm0, xmm1
	vmovsd xmm2, xmm3, xmm2
	vblendvps xmm0, xmm1, xmm0, xmm2
	vshufpd xmm1, xmm0, xmm0, 1
	ret
	.size get_screen_points_bounds, . - get_screen_points_bounds
.endif

// Turns a screen position into a view direction.
.ifndef FROM_C_get_ray_from_screen_point
	.section .text.get_ray_from_screen_point,"ax",@progbits
	.globl get_ray_from_screen_point
	.type get_ray_from_screen_point,@function
get_ray_from_screen_point:
	vmovss xmm2, dword ptr [rip + int_2401d4]
	vmovss xmm3, dword ptr [rip + int_23fd6c]
	xor eax, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x89,0x82,0x16,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0xe0,0x84,0x16,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x1d,0xc8,0x7f,0x16,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x1d,0x23,0x82,0x16,0x00
.endif
	vdivss xmm0, xmm2, dword ptr [rdi + 48]
	vdivss xmm1, xmm3, dword ptr [rdi + 52]
.Ld7d52:
	cmp rax, 3
	je .Ld7d74
	vmulss xmm2, xmm1, dword ptr [rdi + 4*rax + 12]
	vfmadd231ss xmm2, xmm0, dword ptr [rdi + 4*rax]
	vsubss xmm2, xmm2, dword ptr [rdi + 4*rax + 24]
	vmovss dword ptr [rsi + 4*rax], xmm2
	inc rax
	jmp .Ld7d52
.Ld7d74:
	ret
	.size get_ray_from_screen_point, . - get_ray_from_screen_point
.endif

// Projects a world point to screen coordinates if it is in front.
.ifndef FROM_C_project_point_to_screen
	.section .text.project_point_to_screen,"ax",@progbits
	.globl project_point_to_screen
	.type project_point_to_screen,@function
project_point_to_screen:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	lea r15, [rbp - 36]
	mov rbx, rdx
	mov r14, rdi
	mov rdx, r15
	call transform_point_to_view_space
	vmovss xmm0, dword ptr [r15 + 8]
	vmovss xmm1, dword ptr [rip + int_240918]
	xor eax, eax
	vucomiss xmm1, xmm0
	ja .Ld7de4
	vmovss xmm1, dword ptr [rip + int_240138]
	vmulss xmm2, xmm1, dword ptr [rbp - 36]
	vmulss xmm2, xmm2, dword ptr [r14 + 48]
	vdivss xmm2, xmm2, xmm0
	vaddss xmm2, xmm2, xmm1
	vmovss dword ptr [rbx], xmm2
	vmulss xmm2, xmm1, dword ptr [rbp - 32]
	vmulss xmm2, xmm2, dword ptr [r14 + 52]
	vdivss xmm0, xmm2, xmm0
	vsubss xmm0, xmm1, xmm0
	vmovss dword ptr [rbx + 4], xmm0
	push 1
	pop rax
.Ld7de4:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size project_point_to_screen, . - project_point_to_screen
.endif

// Expresses a point or direction of one frame in another frame.
.ifndef FROM_C_transform_vector_between_frames
	.section .text.transform_vector_between_frames,"ax",@progbits
	.globl transform_vector_between_frames
	.type transform_vector_between_frames,@function
transform_vector_between_frames:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, r8
	mov r14d, ecx
	mov r15, rsi
	mov r12, rdi
	xor eax, eax
.Ld7e0e:
	cmp rax, 3
	je .Ld7e37
	vxorps xmm0, xmm0, xmm0
	test r14d, r14d
	jne .Ld7e23
	vmovss xmm0, dword ptr [r12 + 4*rax]
.Ld7e23:
	vmovss xmm1, dword ptr [rdx + 4*rax]
	vsubss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp + 4*rax - 56], xmm0
	inc rax
	jmp .Ld7e0e
.Ld7e37:
	lea r13, [rbp - 56]
	lea rsi, [r12 + 12]
	mov rdi, r13
	call dot_product_3d
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	lea rsi, [r12 + 24]
	mov rdi, r13
	vxorps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 80], xmm0
	call dot_product_3d
	add r12, 36
	mov rdi, r13
	vmovss dword ptr [rbp - 44], xmm0
	mov rsi, r12
	call dot_product_3d
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovss xmm3, dword ptr [rbp - 44]
	vmovaps xmm2, xmmword ptr [rbp - 80]
	xor eax, eax
	vxorps xmm0, xmm0, xmm1
.Ld7e94:
	cmp rax, 3
	je .Ld7ec8
	vxorps xmm1, xmm1, xmm1
	test r14d, r14d
	jne .Ld7ea9
	vmovss xmm1, dword ptr [r15 + 4*rax]
.Ld7ea9:
	vfmadd231ss xmm1, xmm2, dword ptr [r15 + 4*rax + 12]
	vfmadd231ss xmm1, xmm3, dword ptr [r15 + 4*rax + 24]
	vfmadd231ss xmm1, xmm0, dword ptr [r15 + 4*rax + 36]
	vmovss dword ptr [rbx + 4*rax], xmm1
	inc rax
	jmp .Ld7e94
.Ld7ec8:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size transform_vector_between_frames, . - transform_vector_between_frames
.endif

// Sets or clears bits in a global flag word.
.ifndef FROM_C_set_flag_bits
	.section .text.set_flag_bits,"ax",@progbits
	.globl set_flag_bits
	.type set_flag_bits,@function
set_flag_bits:
	mov eax, dword ptr [rip + portal_draw_flags]
	andn ecx, edi, eax
	or eax, edi
	test esi, esi
	cmovne ecx, eax
	mov dword ptr [rip + portal_draw_flags], ecx
	ret
	.size set_flag_bits, . - set_flag_bits
.endif

// Freezes and hides the stored entity when a state turns on and restores it after.
.ifndef FROM_C_hide_player_for_portal_view
	.section .text.hide_player_for_portal_view,"ax",@progbits
	.globl hide_player_for_portal_view
	.type hide_player_for_portal_view,@function
hide_player_for_portal_view:
	movsx eax, byte ptr [rip + portals_byte_2f21d8]
	cmp esi, eax
	je .L16c5be
	cmp dword ptr [rip + is_player_model_hidden], 0
	jne .L16c5be
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov ebx, esi
	test esi, esi
	je .L16c53d
	mov rax, qword ptr [rdi]
	mov qword ptr [rip + portal_hidden_player], rax
	mov rax, qword ptr [rdi + 8]
	mov qword ptr [rip + portals_long_2f21d0], rax
.L16c53d:
	lea rdi, [rip + portal_hidden_player]
	call get_entity_from_handle
	test rax, rax
	je .L16c5b0
	lea rdi, [rip + portal_hidden_player]
	mov esi, ebx
	call freeze_ped_without_collision
	test ebx, ebx
	jne .L16c5b0
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rip + portal_hidden_player]
	mov rcx, qword ptr [rip + portals_long_2f21d0]
	push 4
	pop rsi
	push 1
	pop r14
	mov edi, NATIVE_SET_ENTITY_COMPLETELY_DISABLE_COLLISION
	mov r8, r14
	xor r9d, r9d
	call call_native_with_arguments
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rip + portal_hidden_player]
	mov rcx, qword ptr [rip + portals_long_2f21d0]
	push 3
	pop rsi
	mov edi, NATIVE_SET_PED_GRAVITY
	mov r8, r14
	xor r9d, r9d
	call call_native_with_arguments
.L16c5b0:
	mov byte ptr [rip + portals_byte_2f21d8], bl
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
.L16c5be:
	ret
	.size hide_player_for_portal_view, . - hide_player_for_portal_view
.endif

// Unfreezes a stored entity and clears two portal flags.
.ifndef FROM_C_release_portal_frozen_entity
	.section .text.release_portal_frozen_entity,"ax",@progbits
	.globl release_portal_frozen_entity
	.type release_portal_frozen_entity,@function
release_portal_frozen_entity:
	cmp byte ptr [rip + is_portal_entity_frozen], 0
	je .L16c60d
	push rbp
	mov rbp, rsp
	sub rsp, 16
	lea rdi, [rip + portal_frozen_entity]
	call get_entity_from_handle
	test rax, rax
	je .L16c608
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rip + portal_frozen_entity]
	mov rcx, qword ptr [rip + portals_long_2f2260]
	push 4
	pop rsi
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_COMPLETELY_DISABLE_COLLISION
	xor r9d, r9d
	call call_native_with_arguments
.L16c608:
	add rsp, 16
	pop rbp
.L16c60d:
	xor eax, eax
	mov byte ptr [rip + is_portal_entity_frozen], al
	mov byte ptr [rip + portal_frozen_stage], al
	ret
	.size release_portal_frozen_entity, . - release_portal_frozen_entity
.endif

// Sets a mode word to 3 or 0 when the switch changes.
.ifndef FROM_C_set_portal_override_mode
	.section .text.set_portal_override_mode,"ax",@progbits
	.globl set_portal_override_mode
	.type set_portal_override_mode,@function
set_portal_override_mode:
	movzx eax, byte ptr [rip + portals_byte_2f2270]
	cmp edi, eax
	je .L16c63e
	xor eax, eax
	test edi, edi
	mov byte ptr [rip + portals_byte_2f2270], dil
	setne al
	lea eax, [rax + 2*rax]
	mov dword ptr [rip + portal_override_mode], eax
.L16c63e:
	ret
	.size set_portal_override_mode, . - set_portal_override_mode
.endif

// Removes both portal records, their sounds and attached objects.
.ifndef FROM_C_clear_both_portals
	.section .text.clear_both_portals,"ax",@progbits
	.globl clear_both_portals
	.type clear_both_portals,@function
clear_both_portals:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	xor r15d, r15d
	lea r12, [rip + portal_records]
	lea rbx, [rip + portal_pair_state]
.L16c65b:
	cmp r15, 304
	jae .L16c6d2
	cmp byte ptr [r15 + r12 + 4], 0
	je .L16c6c9
	mov rdi, rbx
	call try_lock_spinlock
	mov byte ptr [r15 + r12 + 5], 0
	and dword ptr [r15 + r12], 0
	test eax, eax
	je .L16c68d
	mov dword ptr [rip + portal_pair_state], 0
.L16c68d:
	cmp byte ptr [r15 + r12 + 4], 2
	jne .L16c6af
	lea r14, [r15 + r12 + 8]
	mov rdi, r14
	call get_entity_from_handle
	test rax, rax
	je .L16c6af
	mov rdi, r14
	call delete_entity_by_handle
.L16c6af:
	lea rdi, [r12 + r15]
	call release_portal_native_handle
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [r15 + r12 + 8], xmm0
	mov byte ptr [r15 + r12 + 4], 0
.L16c6c9:
	add r15, 152
	jmp .L16c65b
.L16c6d2:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size clear_both_portals, . - clear_both_portals
.endif

// Turns off the temporary invincibility given by the portals.
.ifndef FROM_C_end_portal_invincibility
	.section .text.end_portal_invincibility,"ax",@progbits
	.globl end_portal_invincibility
	.type end_portal_invincibility,@function
end_portal_invincibility:
	cmp byte ptr [rip + is_portal_invincibility_on], 0
	je .L16c6f9
	cmp dword ptr [rip + is_player_control_blocked], 0
	jne .L16c6f9
	push rbp
	mov rbp, rsp
	xor esi, esi
	call set_player_invincible
	pop rbp
.L16c6f9:
	and dword ptr [rip + portal_invincibility_time_left], 0
	mov byte ptr [rip + is_portal_invincibility_on], 0
	ret
	.size end_portal_invincibility, . - end_portal_invincibility
.endif

// Zeroes a portal's timer when it has gone negative.
.ifndef FROM_C_reset_negative_portal_timer
	.section .text.reset_negative_portal_timer,"ax",@progbits
	.globl reset_negative_portal_timer
	.type reset_negative_portal_timer,@function
reset_negative_portal_timer:
	mov eax, edi
	lea rcx, [rip + long_2f1ef8]
	imul rdx, rax, 92
	cmp byte ptr [rdx + rcx + 84], 0
	je .L16c733
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rcx + 4*rax + 196]
	jbe .L16c733
	and dword ptr [rcx + 4*rax + 196], 0
.L16c733:
	ret
	.size reset_negative_portal_timer, . - reset_negative_portal_timer
.endif

// Returns a short decaying curve value from elapsed time.
.ifndef FROM_C_compute_portal_pulse
	.section .text.compute_portal_pulse,"ax",@progbits
	.globl compute_portal_pulse
	.type compute_portal_pulse,@function
compute_portal_pulse:
	vdivss xmm0, xmm0, dword ptr [rip + int_2408d4]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vxorps xmm3, xmm3, xmm3
	vminss xmm2, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm3
	vandnps xmm0, xmm0, xmm2
	vsubss xmm2, xmm1, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0xaf,0x37,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x35,0x38,0x0d,0x00
.endif
	vmulss xmm0, xmm2, xmm1
	ret
	.size compute_portal_pulse, . - compute_portal_pulse
.endif

// Draws one portal's surface, rim and light.
.ifndef FROM_C_draw_portal
	.section .text.draw_portal,"ax",@progbits
	.globl draw_portal
	.type draw_portal,@function
draw_portal:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 424
	vmovups ymm0, ymmword ptr [rsi]
	vmovups ymm1, ymmword ptr [rsi + 32]
	vmovups ymm2, ymmword ptr [rsi + 60]
	mov rax, qword ptr [rip + portal_draw_data]
	mov qword ptr [rbp - 80], rsi
	mov qword ptr [rbp - 120], rax
	vmovups ymmword ptr [rbp - 356], ymm2
	vmovups ymmword ptr [rbp - 384], ymm1
	vmovups ymmword ptr [rbp - 416], ymm0
	test rax, rax
	je .L16d134
	mov ebx, edi
	lea rsi, [rbp - 212]
	mov edi, GAME_DC269A0
	vzeroupper
	call get_world_position
	mov rcx, qword ptr [rbp - 80]
	xor eax, eax
.L16c828:
	cmp rax, 3
	je .L16c852
	vmovss xmm0, dword ptr [rbp + 4*rax - 212]
	vsubss xmm0, xmm0, dword ptr [rcx + 4*rax]
	and dword ptr [rbp + 4*rax - 416], 0
	vmovss dword ptr [rbp + 4*rax - 212], xmm0
	inc rax
	jmp .L16c828
.L16c852:
	vbroadcastss xmm0, dword ptr [rcx + 80]
	vmovss xmm2, dword ptr [rip + int_2406a0]
	lea rdx, [rbp - 380]
	mov ecx, ebx
	xor r13d, r13d
	xor r12d, r12d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0xec,0x36,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x72,0x37,0x0d,0x00
.endif
	vcvtsi2ss xmm1, xmm15, dword ptr [rip + portals_int_2c9040]
	vmovss xmm3, dword ptr [rdx + 12]
	imul rax, rcx, 36
	mov dword ptr [rbp - 124], ebx
	lea rbx, [rip + portals_data_27b8b0]
	mov qword ptr [rbp - 224], rcx
	add rbx, rax
	mov rax, qword ptr [rbp - 120]
	vmulss xmm1, xmm1, dword ptr [rip + int_2403c8]
	vmovaps xmmword ptr [rbp - 320], xmm3
	add rax, 12
	mov qword ptr [rbp - 184], rax
	vmovss dword ptr [rbp - 132], xmm2
	vmovss xmm2, dword ptr [rip + portals_int_23fcd4]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x2f,0x33,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0xb9,0x33,0x0d,0x00
.endif
	vmulps xmm0, xmm0, xmmword ptr [rip + portals_block_241600]
	vaddss xmm2, xmm2, dword ptr [rip + int_2408e4]
	vmovaps xmmword ptr [rbp - 464], xmm0
	vaddss xmm0, xmm1, dword ptr [rip + int_23ffc8]
	vmovss xmm1, dword ptr [rip + int_240840]
	vmovss dword ptr [rbp - 128], xmm2
	vbroadcastss xmm2, dword ptr [rip + int_2407e0]
	vmovss dword ptr [rbp - 64], xmm0
	vmovss xmm0, dword ptr [rdx + 16]
	vmovss dword ptr [rbp - 84], xmm0
	vdivss xmm0, xmm3, dword ptr [rip + int_2402cc]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_2407e0]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vxorps xmm2, xmm2, xmm2
	vmovaps xmmword ptr [rbp - 448], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm3, xmm0
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vmovaps xmmword ptr [rbp - 432], xmm0
.L16c95e:
	cmp r12d, 65
	je .L16cdb7
	vmovss dword ptr [rbp - 112], xmm2
	vmovss xmm0, dword ptr [rbp - 132]
	vmovss xmm2, dword ptr [rbp - 128]
	vmovaps xmm1, xmmword ptr [rbp - 464]
	lea r15, [rbp - 304]
	xor r14d, r14d
	vmovss dword ptr [rbp - 44], xmm3
	vmovss dword ptr [rbp - 160], xmm0
	vmovss dword ptr [rbp - 156], xmm2
	vmovlps qword ptr [rbp - 152], xmm1
.L16c9a9:
	cmp r14, 4
	je .L16c9ef
	vmovss xmm1, dword ptr [rbp + 4*r14 - 160]
	vmovss xmm2, dword ptr [rip + int_23fc04]
	lea rsi, [r15 + 4]
	mov rdi, r15
	vdivss xmm0, xmm1, xmm2
	vroundss xmm0, xmm0, xmm0, 9
	vfnmadd213ss xmm0, xmm2, xmm1
	vmovss dword ptr [rbp + 4*r14 - 160], xmm0
	call compute_sine_cosine
	inc r14
	add r15, 8
	jmp .L16c9a9
.L16c9ef:
	vxorps xmm8, xmm8, xmm8
	cmp r12d, 64
	je .L16c9ff
	vmovss xmm8, dword ptr [rbp - 112]
.L16c9ff:
	vmovss xmm1, dword ptr [rip + int_23fd10]
	lea r14, [rbp - 160]
	lea r15, [rbp - 236]
	je .L16ca1c
	vmovss xmm1, dword ptr [rbp - 44]
.L16ca1c:
	vmulss xmm0, xmm8, xmm8
	vmovaps xmm9, xmm1
	vmovss xmm7, dword ptr [rip + int_240810]
	xor eax, eax
	vmovss dword ptr [rbp - 60], xmm8
	vaddss xmm2, xmm9, xmm9
	vmovss dword ptr [rbp - 56], xmm9
	vfmsub231ss xmm0, xmm1, xmm1
	vmulss xmm2, xmm8, xmm2
	vmulss xmm4, xmm2, xmm2
	vmulss xmm3, xmm8, xmm2
	vmulss xmm5, xmm8, xmm0
	vaddss xmm1, xmm0, xmm0
	vfmsub231ss xmm4, xmm0, xmm0
	vfmsub231ss xmm3, xmm0, xmm9
	vfmadd231ss xmm5, xmm2, xmm9
	vmulss xmm1, xmm2, xmm1
	vmulss xmm2, xmm2, dword ptr [rbp - 292]
	vfmsub231ss xmm2, xmm0, dword ptr [rbp - 296]
	vmulss xmm0, xmm5, dword ptr [rbp - 284]
	vmulss xmm6, xmm5, xmm4
	vfmadd231ss xmm0, xmm3, dword ptr [rbp - 288]
	vfmadd231ss xmm6, xmm1, xmm3
	vmulss xmm1, xmm1, xmm5
	vmulss xmm10, xmm6, dword ptr [rbp - 276]
	vfmsub231ss xmm1, xmm3, xmm4
	vmulss xmm4, xmm8, dword ptr [rbp - 300]
	vfmadd231ss xmm10, xmm1, dword ptr [rbp - 280]
	vmulss xmm3, xmm8, dword ptr [rbp - 432]
	vfmadd231ss xmm4, xmm9, dword ptr [rbp - 304]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x41,0xa9,0x25,0x3f,0x32,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x41,0xa9,0x25,0xc9,0x32,0x0d,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0x99,0x15,0x1e,0x3b,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x59,0x99,0x15,0xa4,0x3b,0x0d,0x00
.endif
	vmovss xmm4, dword ptr [rbp - 84]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0x99,0x05,0x00,0x39,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x69,0x99,0x05,0x86,0x39,0x0d,0x00
.endif
	vmulss xmm1, xmm8, xmm4
	vmulss xmm4, xmm9, xmm4
.if GAME_VERSION == 1002
	.byte 0xc4,0x62,0x79,0x99,0x15,0xab,0x39,0x0d,0x00
.else
	.byte 0xc4,0x62,0x79,0x99,0x15,0x31,0x3a,0x0d,0x00
.endif
	vmulss xmm0, xmm10, dword ptr [rip + int_240a70]
	vmulss xmm2, xmm0, dword ptr [rbp - 448]
	vmulss xmm0, xmm9, dword ptr [rbp - 320]
	vmovss dword ptr [rbp - 68], xmm2
	vmulss xmm2, xmm2, dword ptr [rip + int_23ff64]
.L16cb1e:
	cmp rax, 12
	je .L16cb8a
	vmovss xmm5, dword ptr [rbp + rax - 404]
	vmovss xmm7, dword ptr [rbp + rax - 416]
	vmovss xmm6, dword ptr [rbp + rax - 392]
	vfmadd231ss xmm7, xmm0, xmm5
	vfmadd231ss xmm7, xmm1, xmm6
	vfmadd231ss xmm7, xmm2, dword ptr [rbp + rax - 380]
	vmulss xmm6, xmm4, xmm6
	vfmadd231ss xmm6, xmm3, xmm5
	vmovss xmm5, dword ptr [rbp + rax - 212]
	vmovss dword ptr [rbp + rax - 160], xmm6
	vsubss xmm5, xmm5, xmm7
	vmovss dword ptr [rbp + rax - 304], xmm7
	vmovss dword ptr [rbp + rax - 236], xmm5
	add rax, 4
	jmp .L16cb1e
.L16cb8a:
	vmovss xmm0, dword ptr [rip + int_23fd1c]
	mov rdi, r14
	mov dword ptr [rbp - 48], r12d
.if GAME_VERSION == 1002
	.byte 0xc4,0x62,0x79,0x99,0x15,0xc2,0x3b,0x0d,0x00
.else
	.byte 0xc4,0x62,0x79,0x99,0x15,0x44,0x3c,0x0d,0x00
.endif
	vmovss dword ptr [rbp - 52], xmm10
	call normalize_vector_16d80d
	lea r12, [rbp - 200]
	mov rdi, r14
	mov rsi, r15
	mov rdx, r12
	call cross_product_16d853
	mov rdi, r12
	call normalize_vector_16d80d
	test eax, eax
	jne .L16cbe7
	lea rcx, [rbp - 380]
	mov eax, dword ptr [rcx + 8]
	mov rcx, qword ptr [rcx]
	mov dword ptr [rbp - 192], eax
	mov qword ptr [rbp - 200], rcx
.L16cbe7:
	mov rdi, r12
	mov rsi, r14
	mov rdx, r15
	call cross_product_16d853
	movsxd r13, r13d
	mov r12d, dword ptr [rbp - 48]
	xor r14d, r14d
	imul r15, r13, 24
	add r15, qword ptr [rbp - 184]
.L16cc0a:
	cmp r14d, 9
	je .L16cd83
	vcvtsi2ss xmm0, xmm15, r14d
	vmovss xmm1, dword ptr [rip + int_24022c]
	vxorps xmm2, xmm2, xmm2
	vaddss xmm0, xmm0, xmm0
	vmulss xmm0, xmm0, dword ptr [rip + int_240710]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vmulss xmm1, xmm0, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x22,0x33,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xa8,0x33,0x0d,0x00
.endif
	vmulss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovaps xmm3, xmm0
	vmovss dword ptr [rbp - 44], xmm0
	vfnmadd213ss xmm3, xmm0, xmm1
	vminss xmm1, xmm1, xmm3
	vcmpltss xmm2, xmm3, xmm2
	vsqrtss xmm1, xmm1, xmm1
	vandnps xmm1, xmm2, xmm1
	vmovaps xmmword ptr [rbp - 112], xmm1
	call absolute_float_16da5d
	vaddss xmm2, xmm0, dword ptr [rip + int_24022c]
	vmovss xmm1, dword ptr [rip + int_240138]
	vmovaps xmmword ptr [rbp - 176], xmm0
	vcmpltss xmm1, xmm0, xmm1
	vblendvps xmm1, xmm2, xmm0, xmm1
	vaddss xmm0, xmm1, xmm1
	call smoothstep_clamped
	vmovaps xmm9, xmmword ptr [rbp - 176]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vmovss xmm8, dword ptr [rbp - 68]
	vmovss xmm7, dword ptr [rbp - 52]
	vmovss xmm6, dword ptr [rip + int_2403c8]
	vmovss xmm5, dword ptr [rip + int_240138]
	xor eax, eax
	vsubss xmm2, xmm3, xmm9
	vmulss xmm1, xmm2, dword ptr [rbp - 64]
	vfmadd213ss xmm1, xmm2, xmm3
.L16cce2:
	cmp rax, 12
	je .L16cd74
	vmovaps xmm2, xmmword ptr [rbp - 112]
	vmovss xmm3, dword ptr [rbp - 44]
	vucomiss xmm5, xmm9
	vmulss xmm2, xmm2, dword ptr [rbp + rax - 236]
	vfmadd231ss xmm2, xmm3, dword ptr [rbp + rax - 200]
	vfmadd213ss xmm2, xmm8, dword ptr [rbp + rax - 304]
	vmovss dword ptr [r15 + rax - 12], xmm2
	vmovss xmm3, dword ptr [rbx + rax]
	vmovss xmm2, dword ptr [rbx + rax + 12]
	mov ecx, dword ptr [rip + portals_int_2c9034]
	jbe .L16cd4e
	vsubss xmm3, xmm3, xmm2
	vcvtsi2ss xmm4, xmm15, ecx
	vmulss xmm3, xmm3, xmm6
	vfmadd213ss xmm4, xmm3, xmm2
	vsubss xmm3, xmm2, xmm4
	vfmadd213ss xmm3, xmm0, xmm4
	jmp .L16cd5d
.L16cd4e:
	vmovss xmm3, dword ptr [rbx + rax + 24]
	vsubss xmm3, xmm3, xmm2
	vfmadd213ss xmm3, xmm0, xmm2
.L16cd5d:
	vmulss xmm2, xmm1, xmm3
	vmulss xmm2, xmm7, xmm2
	vmovss dword ptr [r15 + rax], xmm2
	add rax, 4
	jmp .L16cce2
.L16cd74:
	inc r14d
	inc r13
	add r15, 24
	jmp .L16cc0a
.L16cd83:
	vmovss xmm1, dword ptr [rbp - 60]
	vmovss xmm0, dword ptr [rip + portals_int_23ff20]
	vmovss xmm2, dword ptr [rbp - 56]
	inc r12d
	vmulss xmm3, xmm1, dword ptr [rip + portals_int_24042c]
	vfmadd231ss xmm3, xmm2, xmm0
	vmulss xmm2, xmm2, dword ptr [rip + portals_int_23fed0]
	vfmadd231ss xmm2, xmm0, xmm1
	jmp .L16c95e
.L16cdb7:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm1, dword ptr [rip + int_240680]
	mov rdi, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 120]
	lea rcx, [rip + get_quad_indices_row_eight]
	mov edx, 512
	call submit_portal_geometry
	mov edi, dword ptr [rbp - 124]
	cmp edi, 2
	jae .L16d134
	call is_portal_seen_recently
	test eax, eax
	jne .L16d07b
	mov rax, qword ptr [rbp - 80]
	xor r14d, r14d
	vmovss xmm0, dword ptr [rax + 80]
	vmovss dword ptr [rbp - 52], xmm0
	push -3
	pop r15
	vmovss xmm5, dword ptr [rip + int_23fd10]
	xor eax, eax
.L16ce18:
	cmp eax, 7
	je .L16d052
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm1, xmm0, dword ptr [rip + int_23ffcc]
	movsxd r14, r14d
	xor r12d, r12d
	mov dword ptr [rbp - 56], eax
	imul r13, r14, 24
	add r13, qword ptr [rbp - 184]
	vmulss xmm0, xmm1, dword ptr [rip + int_24091c]
	vmovss dword ptr [rbp - 176], xmm1
	vmulss xmm0, xmm1, xmm0
	vmulss xmm0, xmm1, xmm0
	vmulss xmm0, xmm1, xmm0
	vmulss xmm0, xmm1, xmm0
	vxorps xmm1, xmm1, xmm1
	vmovss dword ptr [rbp - 60], xmm0
	vmovaps xmm0, xmm5
.L16ce6e:
	cmp r12d, 33
	je .L16d048
	vxorps xmm2, xmm2, xmm2
	cmp r12d, 32
	je .L16ce86
	vmovaps xmm2, xmm1
.L16ce86:
	je .L16ce8c
	vmovaps xmm5, xmm0
.L16ce8c:
	vmovss xmm1, dword ptr [rbp - 176]
	vmovss dword ptr [rbp - 64], xmm5
	vmovss dword ptr [rbp - 68], xmm2
	vmulss xmm0, xmm1, xmm5
	vmovss dword ptr [rbp - 44], xmm0
	vmulss xmm0, xmm1, xmm2
	vmovss dword ptr [rbp - 112], xmm0
	vcvtsi2ss xmm0, xmm15, r12d
	vmulss xmm0, xmm0, dword ptr [rip + int_240340]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x56,0x2e,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0xe0,0x2e,0x0d,0x00
.endif
	vmovss xmm1, dword ptr [rbp - 52]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0xdc,0x3b,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x5e,0x3c,0x0d,0x00
.endif
	call compute_triangle_wave
	vmovss dword ptr [rbp - 48], xmm0
	vmovss xmm0, dword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rbp - 44]
	vmulss xmm0, xmm0, dword ptr [rip + int_240568]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0xc7,0x39,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x49,0x3a,0x0d,0x00
.endif
	vmovss xmm1, dword ptr [rbp - 52]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x69,0x3b,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0xeb,0x3b,0x0d,0x00
.endif
	call compute_triangle_wave
	vmulss xmm0, xmm0, dword ptr [rip + int_23ff64]
	vmovss xmm1, dword ptr [rbp - 48]
	vfmadd231ss xmm0, xmm1, dword ptr [rbp - 176]
	vmovss xmm1, dword ptr [rbp - 112]
	vmovss dword ptr [rbp - 48], xmm0
	vmovss xmm0, dword ptr [rbp - 44]
	vmulss xmm0, xmm0, dword ptr [rip + int_240848]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x9a,0x30,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x20,0x31,0x0d,0x00
.endif
	vmovss xmm1, dword ptr [rbp - 52]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x58,0x37,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0xda,0x37,0x0d,0x00
.endif
	call compute_triangle_wave
	vmovss xmm1, dword ptr [rbp - 48]
	vmovss xmm2, dword ptr [rbp - 112]
	vmovss xmm5, dword ptr [rip + int_23fd10]
	vmovss xmm6, dword ptr [rip + int_240778]
	vmovss xmm7, dword ptr [rip + int_240038]
	mov rax, r15
	vxorps xmm8, xmm8, xmm8
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xf8,0x39,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x7a,0x3a,0x0d,0x00
.endif
	vmulss xmm2, xmm2, dword ptr [rbp - 84]
	vmulss xmm1, xmm0, dword ptr [rip + int_2402c0]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xc6,0x37,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x48,0x38,0x0d,0x00
.endif
	vmovss xmm0, dword ptr [rbp - 176]
	vfmadd231ss xmm1, xmm0, dword ptr [rbp - 60]
	vmovss xmm0, dword ptr [rbp - 44]
	vmulss xmm0, xmm0, dword ptr [rbp - 320]
.L16cfb9:
	test rax, rax
	je .L16d00d
	vmovss xmm3, dword ptr [rbp + 4*rax - 392]
	vfmadd213ss xmm3, xmm0, dword ptr [rbp + 4*rax - 404]
	vfmadd231ss xmm3, xmm2, dword ptr [rbp + 4*rax - 380]
	vmovss dword ptr [r13 + 4*rax], xmm3
	vmulss xmm3, xmm6, dword ptr [rbx + 4*rax + 36]
	vfmadd231ss xmm3, xmm7, dword ptr [rbx + 4*rax + 24]
	vmulss xmm3, xmm1, xmm3
	vminss xmm4, xmm5, xmm3
	vcmpltss xmm3, xmm3, xmm8
	vandnps xmm3, xmm3, xmm4
	vmovss dword ptr [r13 + 4*rax + 12], xmm3
	inc rax
	jmp .L16cfb9
.L16d00d:
	vmovss xmm3, dword ptr [rbp - 68]
	vmovss xmm2, dword ptr [rip + portals_int_240ab8]
	vmovss xmm1, dword ptr [rbp - 64]
	inc r12d
	inc r14
	add r13, 24
	vmulss xmm0, xmm3, dword ptr [rip + int_240ab4]
	vfmadd231ss xmm0, xmm1, xmm2
	vmulss xmm1, xmm1, dword ptr [rip + int_23fffc]
	vfmadd231ss xmm1, xmm2, xmm3
	jmp .L16ce6e
.L16d048:
	mov eax, dword ptr [rbp - 56]
	inc eax
	jmp .L16ce18
.L16d052:
	vmovss xmm0, dword ptr [rip + int_240afc]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	mov rdi, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 120]
	lea rcx, [rip + get_quad_indices_row_32]
	mov edx, 192
	call submit_portal_geometry
.L16d07b:
	mov rax, qword ptr [rbp - 224]
	lea rcx, [rip + portals_data_27b8a0]
	lea rsi, [rbp - 304]
	vmovss xmm2, dword ptr [rip + int_24099c]
	vbroadcastss xmm5, dword ptr [rip + int_24099c]
	lea rax, [rax + 2*rax]
	movzx edx, byte ptr [rcx + rax]
	movzx eax, byte ptr [rcx + rax + 2]
	mov rcx, qword ptr [rbp - 80]
	mov qword ptr [rsi + 16], rdx
	mov qword ptr [rsi + 24], 110
	mov qword ptr [rsi + 32], rax
	mov qword ptr [rsi + 40], 1085276160
	vmovss xmm0, dword ptr [rcx + 64]
	vmulss xmm0, xmm0, dword ptr [rip + int_2405d4]
	vmovd eax, xmm0
	mov qword ptr [rsi + 48], rax
	vmovss xmm1, dword ptr [rcx + 44]
	vmovsd xmm6, qword ptr [rcx]
	vmovsd xmm4, qword ptr [rcx + 36]
	vmovss xmm0, dword ptr [rcx + 52]
	vmovsd xmm3, qword ptr [rcx + 24]
	vfmadd213ss xmm2, xmm1, dword ptr [rcx + 8]
	vmulss xmm0, xmm0, dword ptr [rip + int_23fd90]
	vfmadd231ss xmm2, xmm0, dword ptr [rcx + 32]
	vfmadd213ps xmm5, xmm4, xmm6
	vbroadcastss xmm0, xmm0
	vfmadd213ps xmm0, xmm3, xmm5
	vmovlps qword ptr [rsi], xmm0
	vmovss dword ptr [rsi + 8], xmm2
	and dword ptr [rsi + 12], 0
	push 7
	pop rdx
	mov edi, NATIVE_DRAW_LIGHT_WITH_RANGE
	call call_native_no_result_buffer
.L16d134:
	add rsp, 424
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size draw_portal, . - draw_portal
.endif

// Releases a portal record's native handle if one is held.
.ifndef FROM_C_release_portal_native_handle
	.section .text.release_portal_native_handle,"ax",@progbits
	.globl release_portal_native_handle
	.type release_portal_native_handle,@function
release_portal_native_handle:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov eax, dword ptr [rdi + 32]
	vxorps xmm0, xmm0, xmm0
	mov rbx, rdi
	vmovups ymmword ptr [rbp - 48], ymm0
	mov qword ptr [rbp - 16], rax
	cmp byte ptr [rdi + 6], 0
	je .L16d183
	lea rsi, [rbp - 16]
	push 1
	pop rdx
	lea rcx, [rbp - 48]
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	vzeroupper
	call call_native_guarded
.L16d183:
	mov byte ptr [rbx + 6], 0
	add rsp, 40
	pop rbx
	pop rbp
	vzeroupper
	ret
	.size release_portal_native_handle, . - release_portal_native_handle
.endif

// Returns the camera position and direction from the blended view or the live camera.
.ifndef FROM_C_get_view_position_and_axes
	.section .text.get_view_position_and_axes,"ax",@progbits
	.globl get_view_position_and_axes
	.type get_view_position_and_axes,@function
get_view_position_and_axes:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp byte ptr [rip + portal_view_blend_flags], 0
	mov rbx, rdx
	je .L16d1de
	mov eax, dword ptr [rip + portals_int_2f205c]
	mov dword ptr [rdi + 8], eax
	mov rax, qword ptr [rip + portal_view_position]
	mov qword ptr [rdi], rax
	mov eax, dword ptr [rip + portals_int_2f2044]
	mov dword ptr [rsi + 8], eax
	mov rax, qword ptr [rip + portal_view_forward_axis]
	mov qword ptr [rsi], rax
	mov eax, dword ptr [rip + portals_int_2f2050]
	mov dword ptr [rbx + 8], eax
	mov rax, qword ptr [rip + portal_view_right_axis]
	mov qword ptr [rbx], rax
	jmp .L16d20c
.L16d1de:
	call get_camera_position_rotation
	vmovss xmm0, dword ptr [GAME_DC26990]
	vmovss dword ptr [rbx], xmm0
	vmovss xmm0, dword ptr [GAME_DC26994]
	vmovss dword ptr [rbx + 4], xmm0
	vmovss xmm0, dword ptr [GAME_DC26998]
	vmovss dword ptr [rbx + 8], xmm0
.L16d20c:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_view_position_and_axes, . - get_view_position_and_axes
.endif

// Stores the current frame for a portal.
.ifndef FROM_C_mark_portal_used
	.section .text.mark_portal_used,"ax",@progbits
	.globl mark_portal_used
	.type mark_portal_used,@function
mark_portal_used:
	mov edx, dword ptr [rip + menu_frame_counter]
	mov eax, edi
	lea rcx, [rip + data_2f2290]
	or edx, 1
	mov dword ptr [rcx + 4*rax], edx
	ret
	.size mark_portal_used, . - mark_portal_used
.endif

// Probes around a hit point to find a flat spot large enough for a portal.
.ifndef FROM_C_fit_portal_on_surface
	.section .text.fit_portal_on_surface,"ax",@progbits
	.globl fit_portal_on_surface
	.type fit_portal_on_surface,@function
fit_portal_on_surface:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	vaddss xmm3, xmm2, dword ptr [rip + int_2403e8]
	mov ecx, dword ptr [rdi + 8]
	xor eax, eax
	test esi, esi
	mov r14, rdi
	lea rbx, [rbp - 332]
	mov dword ptr [rbp - 80], esi
	sete al
	mov dword ptr [rbp - 192], ecx
	mov rcx, qword ptr [rdi]
	mov qword ptr [rbp - 200], rcx
	lea rcx, [rip + portals_data_243f18]
	vmovss dword ptr [rbp - 88], xmm3
	vmovss xmm3, dword ptr [rip + int_240a94]
	vmovss xmm6, dword ptr [rcx + 4*rax]
	xor eax, eax
	vaddss xmm4, xmm0, xmm3
	vaddss xmm3, xmm1, xmm3
	vinsertps xmm0, xmm0, xmm1, 16
	vbroadcastss xmm1, dword ptr [rip + int_23ff64]
	vmovss dword ptr [rbp - 64], xmm6
	vmovss dword ptr [rbp - 84], xmm3
	vmovss xmm3, dword ptr [rip + int_2401d4]
	vmovaps xmmword ptr [rbp - 224], xmm4
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0x29,0x33,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0xab,0x33,0x0d,0x00
.endif
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vaddps xmm0, xmm0, xmm1
	vmulps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 272], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 144], xmm0
	vxorps xmm5, xmm3, xmm2
	vxorps xmm2, xmm4, xmm2
	vmovaps xmmword ptr [rbp - 288], xmm2
	vmovaps xmmword ptr [rbp - 160], xmm5
.L16d478:
	cmp eax, 16
	je .L16d780
	vmovshdup xmm0, xmmword ptr [rbp - 144]
	and qword ptr [rbp - 56], 0
	and qword ptr [rbp - 48], 0
	mov dword ptr [rbp - 60], eax
	xor eax, eax
.L16d498:
	cmp rax, 3
	je .L16d4db
	vmovss xmm1, dword ptr [r14 + 4*rax + 12]
	vmovaps xmm2, xmmword ptr [rbp - 144]
	vfmadd213ss xmm1, xmm2, dword ptr [rbp + 4*rax - 200]
	vmovss xmm2, dword ptr [rbp - 88]
	vfmadd231ss xmm1, xmm0, dword ptr [r14 + 4*rax + 24]
	vmovss dword ptr [r14 + 4*rax], xmm1
	vfmadd231ss xmm1, xmm2, dword ptr [r14 + 4*rax + 36]
	vmovss dword ptr [rbp + 4*rax - 100], xmm1
	inc rax
	jmp .L16d498
.L16d4db:
	vmovss xmm0, dword ptr [rbp - 100]
	vmovss xmm2, dword ptr [rbp - 96]
	vmovss xmm1, dword ptr [rbp - 92]
	xor r12d, r12d
	mov qword ptr [rbp - 112], 0
	vmovss dword ptr [rbp - 76], xmm0
	vmovss dword ptr [rbp - 72], xmm2
	vmovss dword ptr [rbp - 68], xmm1
.L16d504:
	cmp r12, 12
	je .L16d714
	lea rax, [rip + data_27b840]
	vmovsd xmm4, qword ptr [rax + 8*r12]
	lea eax, [r12 - 7]
	vmovshdup xmm0, xmm4
	vmulss xmm1, xmm0, dword ptr [rip + int_23feb0]
	cmp eax, 5
	jb .L16d535
	vxorps xmm1, xmm1, xmm1
.L16d535:
	cmp dword ptr [rbp - 80], 0
	je .L16d53f
	vxorps xmm1, xmm1, xmm1
.L16d53f:
	vaddss xmm6, xmm1, dword ptr [rbp - 84]
	vmulss xmm1, xmm4, dword ptr [rbp - 224]
	xor eax, eax
	vmulss xmm2, xmm0, xmm6
.L16d552:
	cmp rax, 3
	je .L16d58b
	vmovss xmm3, dword ptr [r14 + 4*rax + 12]
	vfmadd213ss xmm3, xmm1, dword ptr [rbp + 4*rax - 100]
	vfmadd231ss xmm3, xmm2, dword ptr [r14 + 4*rax + 24]
	vmovss dword ptr [rbp + 4*rax - 248], xmm3
	vfmadd231ss xmm3, xmm5, dword ptr [r14 + 4*rax + 36]
	vmovss dword ptr [rbp + 4*rax - 236], xmm3
	inc rax
	jmp .L16d552
.L16d58b:
	vmulss xmm1, xmm1, dword ptr [rbp - 224]
	vmulss xmm2, xmm6, xmm2
	lea r13, [rbp - 248]
	lea r15, [rbp - 124]
	lea rdi, [rbp - 100]
	mov rcx, rbx
	vmovaps xmmword ptr [rbp - 304], xmm6
	vmovaps xmmword ptr [rbp - 320], xmm4
	mov rsi, r13
	mov rdx, r15
	vmulss xmm0, xmm0, xmm2
	vfmadd231ss xmm0, xmm4, xmm1
	vsqrtss xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 176], xmm0
	call raycast_portal_surface
	test eax, eax
	je .L16d638
	vmovss xmm1, dword ptr [rbp - 120]
	vmovss xmm0, dword ptr [rbp - 124]
	vmovss xmm2, dword ptr [rbp - 116]
	vmovaps xmm3, xmmword ptr [rbp - 176]
	vmovaps xmm5, xmmword ptr [rbp - 160]
	vsubss xmm1, xmm1, dword ptr [rbp - 72]
	vsubss xmm0, xmm0, dword ptr [rbp - 76]
	vsubss xmm2, xmm2, dword ptr [rbp - 68]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm2, xmm2
	vsqrtss xmm0, xmm1, xmm1
	vxorps xmm1, xmm1, xmm1
	vsubss xmm0, xmm3, xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_240858]
	vucomiss xmm0, xmm1
	ja .L16d698
	jmp .L16d70c
.L16d638:
	mov rdi, r13
	lea rsi, [rbp - 236]
	mov rdx, r15
	mov rcx, rbx
	call raycast_portal_surface
	vmovss xmm0, dword ptr [rip + int_2400e0]
	vmovaps xmm5, xmmword ptr [rbp - 160]
	vmovaps xmm3, xmmword ptr [rbp - 176]
	test eax, eax
	je .L16d698
	mov rdi, rbx
	lea rsi, [r14 + 36]
	call dot_product_3d
	vmovss xmm1, dword ptr [rbp - 64]
	vmovaps xmm3, xmmword ptr [rbp - 176]
	vmovaps xmm5, xmmword ptr [rbp - 160]
	vucomiss xmm1, xmm0
	vmovss xmm0, dword ptr [rip + int_2400e0]
	jbe .L16d70c
.L16d698:
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovaps xmm2, xmmword ptr [rbp - 288]
	vbroadcastss xmm0, xmm0
	xor eax, eax
	vxorps xmm1, xmm1, xmmword ptr [rbp - 304]
	vunpcklps xmm1, xmm2, xmm1
	vmulps xmm1, xmm1, xmmword ptr [rbp - 320]
	vbroadcastss xmm2, xmm3
	vdivps xmm1, xmm1, xmm2
	vmulps xmm0, xmm1, xmm0
	vmovlps qword ptr [rbp - 184], xmm0
.L16d6d9:
	cmp rax, 2
	je .L16d705
	vmovss xmm0, dword ptr [rbp + 4*rax - 184]
	vminss xmm1, xmm0, dword ptr [rbp + 4*rax - 56]
	vmaxss xmm0, xmm0, dword ptr [rbp + 4*rax - 48]
	vmovss dword ptr [rbp + 4*rax - 56], xmm1
	vmovss dword ptr [rbp + 4*rax - 48], xmm0
	inc rax
	jmp .L16d6d9
.L16d705:
	push 1
	pop rax
	mov qword ptr [rbp - 112], rax
.L16d70c:
	inc r12
	jmp .L16d504
.L16d714:
	cmp dword ptr [rbp - 112], 0
	je .L16d784
	vmovsd xmm0, qword ptr [rbp - 56]
	vmovsd xmm1, qword ptr [rbp - 48]
	vmovss xmm2, dword ptr [rip + int_240a20]
	xor eax, eax
	vaddps xmm0, xmm0, xmm1
	vmulps xmm1, xmm0, xmm0
	vmovshdup xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm2, xmm1
	ja .L16d787
	vmovaps xmm1, xmmword ptr [rbp - 144]
	vmovaps xmm2, xmmword ptr [rbp - 272]
	vaddps xmm1, xmm1, xmm0
	vmulps xmm0, xmm1, xmm1
	vmovaps xmmword ptr [rbp - 144], xmm1
	vcmpltps xmm0, xmm2, xmm0
	vshufps xmm0, xmm0, xmm0, 80
	vtestpd xmm0, xmm0
	jne .L16d787
	mov eax, dword ptr [rbp - 60]
	inc eax
	jmp .L16d478
.L16d780:
	xor eax, eax
	jmp .L16d787
.L16d784:
	push 1
	pop rax
.L16d787:
	add rsp, 296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size fit_portal_on_surface, . - fit_portal_on_surface
.endif

// Raycasts and returns the hit point and surface normal.
.ifndef FROM_C_raycast_portal_surface
	.section .text.raycast_portal_surface,"ax",@progbits
	.globl raycast_portal_surface
	.type raycast_portal_surface,@function
raycast_portal_surface:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	inc dword ptr [rip + portal_raycast_count]
	xor r15d, r15d
	cmp byte ptr [rip + portals_byte_2f2274], 0
	mov rbx, rcx
	mov r14, rdx
	push 17
	pop rdx
	mov rcx, qword ptr [rip + portals_long_2f2280]
	cmove edx, r15d
	lea r8, [rbp - 48]
	xor r9d, r9d
	call cast_ray
	test eax, eax
	je .L16d7ff
	mov eax, dword ptr [rbp - 40]
	mov dword ptr [r14 + 8], eax
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [r14], rax
	mov eax, dword ptr [rip + raycast_hit_position_z]
	mov dword ptr [rbx + 8], eax
	mov rax, qword ptr [rip + raycast_hit_position_xy]
	mov qword ptr [rbx], rax
	push 1
	pop r15
.L16d7ff:
	mov eax, r15d
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size raycast_portal_surface, . - raycast_portal_surface
.endif

// Fills a vertex batch from a callback and adds it to the draw list.
.ifndef FROM_C_submit_portal_geometry
	.section .text.submit_portal_geometry,"ax",@progbits
	.globl submit_portal_geometry
	.type submit_portal_geometry,@function
submit_portal_geometry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	vmovss dword ptr [rbp - 44], xmm1
	mov rbx, rcx
	mov r14d, edx
	mov r15, rsi
	xor r12d, r12d
	mov rdx, rdi
	vmovss xmm4, dword ptr [GAME_DB9B164]
	vcvtsi2ss xmm2, xmm15, dword ptr [rip + portals_int_2c9044]
	movsxd rax, dword ptr [rip + portal_geometry_buffer_index]
	lea esi, [4*r14]
	vcmpltss xmm3, xmm4, dword ptr [rip + int_240554]
	imul rcx, rax, 394208
	add rcx, qword ptr [rip + portal_view_buffers]
	sar rax, 63
	vmulss xmm2, xmm2, dword ptr [rip + int_240a60]
	andn rdi, rax, rcx
	vmulss xmm0, xmm0, xmm2
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmulss xmm0, xmm1, xmm0
	vblendvps xmm3, xmm2, xmm4, xmm3
	vcmpltss xmm1, xmm2, xmm4
	vblendvps xmm1, xmm2, xmm3, xmm1
	vmulss xmm0, xmm1, xmm0
	push 16
	pop r8
	xor ecx, ecx
	call allocate_vertex_batch
	mov r13, rax
.L16d935:
	test r13, r13
	je .L16d9e3
	cmp r12d, r14d
	jae .L16d9e3
	mov edi, r12d
	lea rsi, [rbp - 64]
	call rbx
	vmovss xmm4, dword ptr [rip + int_240138]
	vmovss xmm3, dword ptr [rip + int_240660]
	vmovss xmm2, dword ptr [rbp - 44]
	xor eax, eax
.L16d967:
	cmp rax, 4
	je .L16d9db
	movsxd rcx, dword ptr [rbp + 4*rax - 64]
	xor edi, edi
	imul rcx, rcx, 24
	lea rdx, [r15 + rcx]
	lea rsi, [r15 + rcx + 12]
	mov ecx, 4278190080
.L16d986:
	cmp rdi, 24
	je .L16d9b4
	vmovss xmm0, dword ptr [rsi]
	add rsi, 4
	vdivss xmm0, xmm0, xmm2
	vfmadd213ss xmm0, xmm3, xmm4
	vminss xmm0, xmm3, xmm0
	vcvttss2si r8, xmm0
	shlx r8d, r8d, edi
	add rdi, 8
	or ecx, r8d
	jmp .L16d986
.L16d9b4:
	vmovss xmm0, dword ptr [rdx + 8]
	vmovsd xmm1, qword ptr [rdx]
	inc rax
	vmovsd qword ptr [r13], xmm1
	vmovss dword ptr [r13 + 8], xmm0
	mov dword ptr [r13 + 12], ecx
	and qword ptr [r13 + 16], 0
	add r13, 24
	jmp .L16d967
.L16d9db:
	inc r12d
	jmp .L16d935
.L16d9e3:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size submit_portal_geometry, . - submit_portal_geometry
.endif

// Returns the four vertex indices of a grid cell with rows of eight.
.ifndef FROM_C_get_quad_indices_row_eight
	.section .text.get_quad_indices_row_eight,"ax",@progbits
	.globl get_quad_indices_row_eight
	.type get_quad_indices_row_eight,@function
get_quad_indices_row_eight:
	push 8
	pop rcx
	mov eax, edi
	cdq
	idiv ecx
	lea ecx, [rax + rdi]
	mov dword ptr [rsi], ecx
	lea ecx, [rax + rdi + 1]
	mov dword ptr [rsi + 4], ecx
	lea ecx, [rax + rdi + 10]
	lea eax, [rax + rdi + 9]
	mov dword ptr [rsi + 8], ecx
	mov dword ptr [rsi + 12], eax
	ret
	.size get_quad_indices_row_eight, . - get_quad_indices_row_eight
.endif

// Checks a portal was touched within the last four frames.
.ifndef FROM_C_is_portal_seen_recently
	.section .text.is_portal_seen_recently,"ax",@progbits
	.globl is_portal_seen_recently
	.type is_portal_seen_recently,@function
is_portal_seen_recently:
	mov eax, edi
	lea rcx, [rip + portals_data_2f22b0]
	cmp dword ptr [rcx + 4*rax], 0
	je .L16da37
	mov edx, dword ptr [GAME_EB99614]
	sub edx, dword ptr [rcx + 4*rax]
	xor eax, eax
	cmp edx, 4
	setb al
	ret
.L16da37:
	xor eax, eax
	ret
	.size is_portal_seen_recently, . - is_portal_seen_recently
.endif

// Returns the four vertex indices of a grid cell with rows of 32.
.ifndef FROM_C_get_quad_indices_row_32
	.section .text.get_quad_indices_row_32,"ax",@progbits
	.globl get_quad_indices_row_32
	.type get_quad_indices_row_32,@function
get_quad_indices_row_32:
	push 32
	pop rcx
	mov eax, edi
	cdq
	idiv ecx
	lea ecx, [rax + rdi]
	mov dword ptr [rsi], ecx
	lea ecx, [rax + rdi + 1]
	mov dword ptr [rsi + 4], ecx
	lea ecx, [rax + rdi + 34]
	lea eax, [rax + rdi + 33]
	mov dword ptr [rsi + 8], ecx
	mov dword ptr [rsi + 12], eax
	ret
	.size get_quad_indices_row_32, . - get_quad_indices_row_32
.endif

// Moves an entity that enters one portal out of the other, keeping speed, and logs it.
.ifndef FROM_C_teleport_entity_through_portal
	.section .text.teleport_entity_through_portal,"ax",@progbits
	.globl teleport_entity_through_portal
	.type teleport_entity_through_portal,@function
teleport_entity_through_portal:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 456
	vmovss dword ptr [rbp - 128], xmm0
	vxorps xmm0, xmm0, xmm0
	mov r14, rdx
	mov r12d, esi
	mov r15, rdi
	vmovups ymmword ptr [rbp - 464], ymm0
	mov eax, dword ptr [rdi + 156]
	mov bl, byte ptr [rdi + 48]
	mov qword ptr [rbp - 88], rax
	cmp bl, 3
	jne .L16dd13
	lea rdi, [r15 + 112]
	mov r13, r15
	lea r15, [rbp - 220]
	mov rsi, r15
	vzeroupper
	call get_world_position
	vmovaps xmm1, xmmword ptr [rip + portals_block_242610]
	vxorps xmm0, xmm0, xmm0
	mov eax, 1065353216
	vmovups xmmword ptr [r15 - 32], xmm0
	vmovups xmmword ptr [r15 - 44], xmm0
	mov dword ptr [r15 - 32], eax
	mov dword ptr [r15 - 48], eax
	vmovups xmmword ptr [r15 - 16], xmm1
	mov r15, r13
	jmp .L16dd34
.L16dd13:
	lea rsi, [rbp - 268]
	lea rdx, [rbp - 332]
	mov rdi, r15
	vzeroupper
	call get_entity_bounding_box
	test eax, eax
	je .L16df18
.L16dd34:
	lea rdi, [rip + long_2f1ef8]
	lea rsi, [rbp - 268]
	call is_box_crossing_portal
	test eax, eax
	jne .L16dd66
	lea rdi, [rip + portals_data_2f1f54]
	lea rsi, [rbp - 268]
	call is_box_crossing_portal
	test eax, eax
	je .L16df18
.L16dd66:
	lea rsi, [rbp - 352]
	mov rdi, r15
	mov rdx, r14
	call get_entity_handle_limited
	test eax, eax
	je .L16df18
	vmovaps xmm0, xmmword ptr [rbp - 352]
	lea rsi, [rbp - 496]
	mov qword ptr [rbp - 80], r15
	mov dword ptr [rbp - 132], r12d
	mov byte ptr [rbp - 41], bl
	vmovaps xmmword ptr [rsi], xmm0
	and qword ptr [rsi + 16], 0
	push 3
	pop rdx
	lea rbx, [rbp - 464]
	mov edi, NATIVE_GET_ENTITY_SPEED_VECTOR
	mov rcx, rbx
	call call_native_guarded
	vmovaps xmm0, xmmword ptr [rbx]
	mov rcx, qword ptr [rbp - 88]
	lea r12, [rip + portal_crossing_entities]
	lea r14, [rbp - 144]
	xor r15d, r15d
	lea rdx, [rip + long_2f1ef8]
	vmovaps xmmword ptr [rbp - 208], xmm0
.L16dde5:
	cmp r15, 2
	je .L16df18
	vmovss xmm0, dword ptr [rdx + 4*r15 + 196]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jae .L16df03
	imul r13, r15, 92
	vmovss xmm0, dword ptr [rip + int_240038]
	add r13, rdx
	vucomiss xmm0, dword ptr [r13 + 80]
	ja .L16df03
	mov eax, dword ptr [rip + is_portal_teleport_forced]
	test r15, r15
	je .L16de35
	test eax, eax
	je .L16df03
.L16de35:
	xor ebx, ebx
.L16de37:
	cmp rbx, 192
	je .L16ded9
	cmp dword ptr [rbx + r12], ecx
	jne .L16ded0
	mov eax, dword ptr [rbx + r12 + 8]
	cmp r15, rax
	jne .L16ded0
	mov rdi, r13
	lea rsi, [rbp - 220]
	mov rdx, r14
	call to_portal_local_coordinates
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rbx + r12 + 4]
	cmp eax, 299
	ja .L16dec7
	vmovss xmm0, dword ptr [rip + int_240840]
	mov rdi, r13
	mov rsi, r14
	call is_inside_portal_ellipse
	test eax, eax
	je .L16dec7
	vmovss xmm0, dword ptr [rbp - 136]
	lea rdi, [rbp - 268]
	lea rsi, [r13 + 36]
	vmovss dword ptr [rbp - 56], xmm0
	call get_box_extent_along_axis
	vmovss xmm1, dword ptr [rbp - 56]
	vmovss xmm2, dword ptr [rip + int_24099c]
	vsubss xmm0, xmm1, xmm0
	vucomiss xmm2, xmm0
	ja .L16df0b
.L16dec7:
	and dword ptr [rbx + r12], 0
	mov rcx, qword ptr [rbp - 88]
.L16ded0:
	add rbx, 12
	jmp .L16de37
.L16ded9:
	vmovss xmm0, dword ptr [rbp - 128]
	mov rdi, r13
	lea rsi, [rbp - 268]
	lea rdx, [rbp - 464]
	call is_entity_entering_portal
	mov rcx, qword ptr [rbp - 88]
	lea rdx, [rip + long_2f1ef8]
	test eax, eax
	jne .L16df30
.L16df03:
	inc r15
	jmp .L16dde5
.L16df0b:
	mov rcx, qword ptr [rbp - 88]
	lea rdx, [rip + long_2f1ef8]
	jmp .L16df03
.L16df18:
	xor r12d, r12d
.L16df1b:
	mov eax, r12d
	add rsp, 456
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L16df30:
	mov ecx, r15d
	xor ecx, 1
	imul rax, rcx, 92
	mov qword ptr [rbp - 296], rcx
	add rdx, rax
	cmp dword ptr [rbp - 132], 0
	mov qword ptr [rbp - 56], rdx
	je .L16df60
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov r14, rax
	jmp .L16df63
.L16df60:
	xor r14d, r14d
.L16df63:
	mov rbx, qword ptr [rbp - 80]
	lea rsi, [rbp - 396]
	lea rdi, [rbx + 112]
	call get_world_position
	test r14, r14
	lea rsi, [rbp - 320]
	cmove r14, rbx
	add r14, 112
	mov rdi, r14
	mov r14, rsi
	call get_world_position
	mov rbx, qword ptr [rbp - 56]
	lea rdx, [rbp - 396]
	mov rdi, r13
	xor ecx, ecx
	mov r8, rdx
	mov rsi, rbx
	call transform_vector_between_frames
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r14
	xor ecx, ecx
	mov r8, r14
	call transform_vector_between_frames
	cmp byte ptr [rbp - 41], 3
	jne .L16e07a
	mov rax, qword ptr [rbp - 80]
	lea r14, [rbp - 144]
	mov rdi, r13
	mov rsi, rbx
	lea rdx, [rbp - 220]
	xor ecx, ecx
	mov r8, r14
	mov rax, qword ptr [rax + 80]
	mov qword ptr [rbp - 384], rax
	and dword ptr [rbp - 376], 0
	call transform_vector_between_frames
	lea rdx, [rbp - 172]
	mov rdi, rbx
	mov rsi, r14
	call to_portal_local_coordinates
	vmovss xmm0, dword ptr [rbx + 56]
	vmovss xmm1, dword ptr [rbx + 60]
	lea r14, [rip + portals_data_27b91c]
	lea rsi, [rbx + 24]
	mov rdi, r14
	mov qword ptr [rbp - 80], rsi
	vmovss dword ptr [rbp - 160], xmm0
	vaddss xmm0, xmm0, dword ptr [rip + portals_int_23ff40]
	vmovss dword ptr [rbp - 128], xmm1
	vmovss dword ptr [rbp - 192], xmm0
	vmovss xmm0, dword ptr [rip + int_23ffc8]
	call get_extent_toward_exit_normal
	vsubss xmm0, xmm0, dword ptr [rbp - 128]
	movzx eax, byte ptr [rbx + 85]
	mov qword ptr [rbp - 152], rax
	test rax, rax
	je .L16e13c
	vxorps xmm1, xmm1, xmm1
	jmp .L16e144
.L16e07a:
	mov eax, dword ptr [rbp - 200]
	mov rcx, qword ptr [rbp - 208]
	xor ebx, ebx
	mov dword ptr [rbp - 64], eax
	mov qword ptr [rbp - 72], rcx
	push 1
	pop r14
.L16e094:
	cmp rbx, 36
	je .L16e0ba
	mov rsi, qword ptr [rbp - 56]
	lea rdx, [rbp + rbx - 268]
	mov rdi, r13
	mov ecx, r14d
	mov r8, rdx
	call transform_vector_between_frames
	add rbx, 12
	jmp .L16e094
.L16e0ba:
	mov rbx, qword ptr [rbp - 56]
	lea rdx, [rbp - 220]
	mov rdi, r13
	xor ecx, ecx
	xor r14d, r14d
	mov r8, rdx
	mov rsi, rbx
	call transform_vector_between_frames
	push 1
	pop rcx
	lea rdx, [rbp - 72]
	mov rdi, r13
	mov rsi, rbx
	mov r8, rdx
	call transform_vector_between_frames
	lea rdx, [rbp - 144]
	mov rdi, rbx
	lea rsi, [rbp - 220]
	call to_portal_local_coordinates
	lea r13, [rbp - 268]
	lea rsi, [rbx + 12]
	mov rdi, r13
	call get_box_extent_along_axis
	lea rsi, [rbx + 24]
	mov rdi, r13
	vmovaps xmmword ptr [rbp - 128], xmm0
	call get_box_extent_along_axis
	movzx ebx, byte ptr [rbx + 85]
	test ebx, ebx
	je .L16e1d7
	vxorps xmm1, xmm1, xmm1
	jmp .L16e1df
.L16e13c:
	vmovss xmm1, dword ptr [rip + int_240568]
.L16e144:
	vsubss xmm0, xmm0, xmm1
	mov rsi, qword ptr [rbp - 80]
	mov rdi, r14
	vmovaps xmmword ptr [rbp - 288], xmm0
	vmovss xmm0, dword ptr [rip + int_23fd10]
	call get_extent_toward_exit_normal
	vmovss xmm1, dword ptr [rbp - 128]
	vxorps xmm2, xmm2, xmm2
	vbroadcastss xmm3, dword ptr [rip + int_2402b4]
	vsubss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rbp - 192]
	vmaxss xmm1, xmm1, xmm2
	vmovss xmm2, dword ptr [rbp - 172]
	vxorps xmm3, xmm1, xmm3
	vminss xmm1, xmm1, xmm2
	vcmpltss xmm2, xmm2, xmm3
	vblendvps xmm1, xmm1, xmm3, xmm2
	vmovaps xmm2, xmmword ptr [rbp - 288]
	vmovaps xmmword ptr [rbp - 192], xmm1
	vucomiss xmm0, xmm2
	jbe .L16e426
	vmovss xmm1, dword ptr [rbp - 168]
	vminss xmm0, xmm0, xmm1
	vcmpltss xmm1, xmm1, xmm2
	vblendvps xmm0, xmm0, xmm2, xmm1
	jmp .L16e432
.L16e1d7:
	vmovss xmm1, dword ptr [rip + int_240568]
.L16e1df:
	mov rax, qword ptr [rbp - 56]
	vmovaps xmm3, xmmword ptr [rbp - 128]
	vmovsd xmm2, qword ptr [rax + 56]
	vinsertps xmm0, xmm3, xmm0, 16
	vmovsd xmm3, qword ptr [rbp - 144]
	vsubps xmm0, xmm2, xmm0
	vxorps xmm2, xmm2, xmm2
	vmaxps xmm0, xmm0, xmm2
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vcmpltps xmm5, xmm0, xmm3
	vshufps xmm5, xmm5, xmm5, 80
	vmovmskpd eax, xmm5
	vmovaps xmm5, xmm0
	vxorps xmm4, xmm0, xmm2
	test al, 1
	jne .L16e22e
	vmovaps xmm5, xmm3
.L16e22e:
	vmovshdup xmm0, xmm0
	vcmpltss xmm6, xmm3, xmm4
	vxorps xmm2, xmm0, xmm2
	vblendvps xmm4, xmm5, xmm4, xmm6
	vsubss xmm1, xmm2, xmm1
	vmovshdup xmm2, xmm3
	vmovaps xmmword ptr [rbp - 192], xmm4
	test al, 2
	jne .L16e259
	vmovaps xmm0, xmm2
.L16e259:
	mov rax, qword ptr [rbp - 56]
	vcmpltss xmm2, xmm2, xmm1
	lea rdi, [rbp - 268]
	vblendvps xmm0, xmm0, xmm1, xmm2
	vmovaps xmmword ptr [rbp - 128], xmm0
	lea r13, [rax + 36]
	mov rsi, r13
	call get_box_extent_along_axis
	vaddss xmm0, xmm0, dword ptr [rip + int_240764]
	vmovss xmm1, dword ptr [rbp - 136]
	lea rdi, [rbp - 72]
	mov rsi, r13
	vmaxss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 80], xmm0
	call dot_product_3d
	lea rax, [rip + portals_data_27b94c]
	vmovaps xmm5, xmmword ptr [rbp - 192]
	vmovaps xmm6, xmmword ptr [rbp - 128]
	mov r13, rbx
	vmovss xmm1, dword ptr [rax + 4*rbx]
	mov rbx, qword ptr [rbp - 296]
	mov rax, qword ptr [rbp - 56]
	vsubss xmm2, xmm1, xmm0
.L16e2d0:
	cmp r14, 3
	je .L16e31a
	vmovss xmm4, dword ptr [rax + 4*r14 + 12]
	vmovss xmm3, dword ptr [rax + 4*r14 + 36]
	vucomiss xmm1, xmm0
	vfmadd213ss xmm4, xmm5, dword ptr [rax + 4*r14]
	vfmadd231ss xmm4, xmm6, dword ptr [rax + 4*r14 + 24]
	vfmadd231ss xmm4, xmm3, dword ptr [rbp - 80]
	vmovss dword ptr [rbp + 4*r14 - 220], xmm4
	jbe .L16e315
	vfmadd213ss xmm3, xmm2, dword ptr [rbp + 4*r14 - 72]
	vmovss dword ptr [rbp + 4*r14 - 72], xmm3
.L16e315:
	inc r14
	jmp .L16e2d0
.L16e31a:
	lea rsi, [rip + portals_data_27b928]
	lea rdi, [rbp - 268]
	call get_box_extent_along_axis
	cmp r13b, 2
	je .L16e392
	vmovss xmm2, dword ptr [rbp - 212]
	vmovss dword ptr [rbp - 56], xmm0
	vmovss xmm0, dword ptr [rbp - 220]
	vmovss xmm1, dword ptr [rbp - 216]
	lea rdi, [rbp - 172]
	vmovss dword ptr [rbp - 128], xmm2
	vaddss xmm2, xmm2, dword ptr [rip + int_240138]
	call get_ground_height_at
	vmovss xmm0, dword ptr [rbp - 56]
	cmp eax, 2
	jne .L16e392
	vaddss xmm0, xmm0, dword ptr [rbp - 172]
	vaddss xmm0, xmm0, dword ptr [rip + int_2403e8]
	vucomiss xmm0, dword ptr [rbp - 128]
	jbe .L16e392
	vmovss dword ptr [rbp - 212], xmm0
.L16e392:
	vmovss xmm0, dword ptr [rbp - 332]
	vmovss xmm1, dword ptr [rbp - 328]
	vmovss xmm2, dword ptr [rbp - 324]
	xor eax, eax
.L16e3ac:
	cmp rax, 3
	je .L16e3e4
	vmovss xmm3, dword ptr [rbp + 4*rax - 268]
	vfnmadd213ss xmm3, xmm0, dword ptr [rbp + 4*rax - 220]
	vfnmadd231ss xmm3, xmm1, dword ptr [rbp + 4*rax - 256]
	vfnmadd231ss xmm3, xmm2, dword ptr [rbp + 4*rax - 244]
	vmovss dword ptr [rbp + 4*rax - 100], xmm3
	inc rax
	jmp .L16e3ac
.L16e3e4:
	lea r14, [rbp - 144]
	lea rdi, [rbp - 268]
	mov rsi, r14
	call get_rotation_from_axes
	vmovss xmm0, dword ptr [rbp - 100]
	vmovss xmm1, dword ptr [rbp - 96]
	vmovss xmm2, dword ptr [rbp - 92]
	vmovss xmm3, dword ptr [r14 + 8]
	cmp byte ptr [rip + is_portal_crossing_enabled], 0
	je .L16e6d2
	call teleport_player_to_coords
	jmp .L16e700
.L16e426:
	vaddss xmm0, xmm0, xmm2
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
.L16e432:
	vmovaps xmmword ptr [rbp - 288], xmm0
	vmovss xmm0, dword ptr [rip + int_23ffc8]
	mov rbx, qword ptr [rbp - 56]
	lea rdi, [rip + portals_data_27b91c]
	lea r14, [rbx + 36]
	mov rsi, r14
	call get_extent_toward_exit_normal
	vaddss xmm0, xmm0, dword ptr [rip + int_240864]
	vmovss xmm1, dword ptr [rbp - 164]
	vmovaps xmm2, xmmword ptr [rbp - 192]
	vmovaps xmm3, xmmword ptr [rbp - 288]
	mov rcx, qword ptr [rbp - 56]
	lea rax, [rbx + 12]
	mov qword ptr [rbp - 368], rax
	xor eax, eax
	vmaxss xmm0, xmm1, xmm0
.L16e48e:
	cmp rax, 3
	je .L16e4b9
	vmovss xmm1, dword ptr [rcx + 4*rax + 12]
	vfmadd213ss xmm1, xmm2, dword ptr [rcx + 4*rax]
	vfmadd231ss xmm1, xmm3, dword ptr [rcx + 4*rax + 24]
	vfmadd231ss xmm1, xmm0, dword ptr [rcx + 4*rax + 36]
	vmovss dword ptr [rbp + 4*rax - 100], xmm1
	inc rax
	jmp .L16e48e
.L16e4b9:
	lea rdx, [rbp - 384]
	push 1
	pop rcx
	mov rbx, qword ptr [rbp - 56]
	lea r8, [rbp - 420]
	mov rdi, r13
	mov rsi, rbx
	call transform_vector_between_frames
	lea rdx, [rip + portals_data_27b934]
	lea r8, [rbp - 408]
	mov rdi, r13
	mov rsi, rbx
	push 1
	pop rcx
	call transform_vector_between_frames
	lea rdx, [rbp - 308]
	lea rdi, [rbp - 420]
	lea rsi, [rbp - 408]
	call get_flat_exit_direction
	lea rax, [rbp - 72]
	lea rdx, [rbp - 208]
	mov rdi, r13
	mov rsi, rbx
	push 1
	pop rcx
	mov r8, rax
	mov rbx, rax
	call transform_vector_between_frames
	mov rdi, rbx
	mov rsi, r14
	call dot_product_3d
	mov rcx, qword ptr [rbp - 152]
	lea rax, [rip + portals_data_27b940]
	mov rbx, qword ptr [rbp - 296]
	vmovss xmm2, dword ptr [rax + 4*rcx]
	xor eax, eax
	vsubss xmm1, xmm2, xmm0
	vcmpltss xmm2, xmm0, xmm2
	vandps xmm2, xmm2, xmm1
.L16e562:
	cmp rax, 3
	je .L16e580
	vmovss xmm1, dword ptr [r14 + 4*rax]
	vfmadd213ss xmm1, xmm2, dword ptr [rbp + 4*rax - 72]
	vmovss dword ptr [rbp + 4*rax - 72], xmm1
	inc rax
	jmp .L16e562
.L16e580:
	cmp ecx, 1
	jne .L16e688
	mov rsi, qword ptr [rbp - 368]
	lea r14, [rbp - 308]
	vmovss dword ptr [rbp - 152], xmm0
	vmovaps xmmword ptr [rbp - 368], xmm2
	mov rdi, r14
	call dot_product_3d
	mov rsi, qword ptr [rbp - 80]
	mov rdi, r14
	vmovss dword ptr [rbp - 56], xmm0
	call dot_product_3d
	vmovss dword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [rbp - 56]
	call absolute_float_16da5d
	vmovss dword ptr [rbp - 156], xmm0
	vmovss xmm0, dword ptr [rbp - 80]
	call absolute_float_16da5d
	vmulss xmm0, xmm0, dword ptr [rbp - 128]
	vmovss xmm1, dword ptr [rbp - 156]
	vmovss xmm2, dword ptr [rbp - 68]
	vmulss xmm2, xmm2, dword ptr [r14 + 4]
	vfmadd231ss xmm0, xmm1, dword ptr [rbp - 160]
	vmovss xmm1, dword ptr [rbp - 56]
	vfnmadd231ss xmm0, xmm1, dword ptr [rbp - 192]
	vmovaps xmm1, xmmword ptr [rbp - 288]
	vfnmadd132ss xmm1, xmm0, dword ptr [rbp - 80]
	vmovss xmm0, dword ptr [rbp - 72]
	vfmadd231ss xmm2, xmm0, dword ptr [r14]
	vmovss xmm0, dword ptr [rbp - 64]
	vaddss xmm1, xmm1, dword ptr [rip + int_240138]
	vfmadd132ss xmm0, xmm2, dword ptr [r14 + 8]
	vmovaps xmm2, xmmword ptr [rbp - 368]
	vaddss xmm2, xmm2, dword ptr [rbp - 152]
	vmulss xmm1, xmm1, dword ptr [rip + int_23fe0c]
	vaddss xmm2, xmm2, xmm2
	vdivss xmm1, xmm1, xmm2
	vucomiss xmm1, xmm0
	jbe .L16e688
	vsubss xmm0, xmm1, xmm0
	xor eax, eax
.L16e667:
	cmp rax, 2
	je .L16e688
	vmovss xmm1, dword ptr [rbp + 4*rax - 308]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rax - 72]
	vmovss dword ptr [rbp + 4*rax - 72], xmm1
	inc rax
	jmp .L16e667
.L16e688:
	lea r14, [rbp - 352]
	push 8
	pop rdx
	lea rcx, [rbp - 100]
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	mov rsi, r14
	xor r9d, r9d
	call call_native_with_position
	lea rdi, [rbp - 308]
	call get_heading_from_direction
	vmovd ecx, xmm0
	push 3
	pop rdx
	mov edi, NATIVE_SET_ENTITY_HEADING
	mov rsi, r14
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	jmp .L16e700
.L16e6d2:
	lea r14, [rbp - 352]
	mov rdi, r14
	call set_entity_position
	push 6
	pop rdx
	lea rcx, [rbp - 144]
	push 2
	pop r8
	push 1
	pop r9
	mov edi, NATIVE_SET_ENTITY_ROTATION
	mov rsi, r14
	call call_native_with_position
.L16e700:
	cmp byte ptr [rip + is_portal_crossing_enabled], 0
	mov rdx, qword ptr [rbp - 88]
	jne .L16e736
	vmovss xmm0, dword ptr [rbp - 72]
	vmovss xmm1, dword ptr [rbp - 68]
	vmovss xmm2, dword ptr [rbp - 64]
	xor esi, esi
	cmp byte ptr [rbp - 41], 3
	lea rdi, [rbp - 352]
	setne sil
	call set_entity_velocity
	mov rdx, qword ptr [rbp - 88]
.L16e736:
	mov eax, dword ptr [rip + portals_int_2f23f0]
	lea ecx, [rax + 1]
	and eax, 15
	mov dword ptr [rip + portals_int_2f23f0], ecx
	imul rax, rax, 12
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + r12], edx
	mov dword ptr [rax + r12 + 4], ecx
	mov dword ptr [rax + r12 + 8], ebx
	mov bl, byte ptr [rbp - 41]
	mov ecx, dword ptr [rbp - 132]
	xor eax, eax
.L16e76b:
	cmp rax, 3
	je .L16e797
	vmovss xmm0, dword ptr [rbp + 4*rax - 100]
	vsubss xmm0, xmm0, dword ptr [rbp + 4*rax - 396]
	vaddss xmm0, xmm0, dword ptr [rbp + 4*rax - 320]
	vmovss dword ptr [rbp + 4*rax - 320], xmm0
	inc rax
	jmp .L16e76b
.L16e797:
	test ecx, ecx
	je .L16e7b7
	lea rsi, [rbp - 320]
	mov edi, r15d
	call pass_player_view_through_portal
	mov rdx, qword ptr [rbp - 88]
	lea rax, [rip + portals_data_250c42]
	jmp .L16e7be
.L16e7b7:
	lea rax, [rip + portals_data_250d1c]
.L16e7be:
	vmovss xmm0, dword ptr [rip + int_240a00]
	xor r12d, r12d
	cmp r15, 2
	lea rcx, [rip + portals_data_2472fc]
	lea rsi, [rip + aAThing]
	vcvttss2si r14d, dword ptr [rbp - 92]
	vcvttss2si r11d, dword ptr [rbp - 100]
	lea rdi, [rip + aPortalSXInAtDW]
	setb r12b
	cmp bl, 3
	vmulss xmm1, xmm0, dword ptr [rbp - 208]
	vmulss xmm2, xmm0, dword ptr [rbp - 204]
	vmulss xmm0, xmm0, dword ptr [rbp - 200]
	cmove rsi, rcx
	cmp bl, 2
	vcvttss2si ebx, dword ptr [rbp - 96]
	mov ecx, r15d
	cmove rsi, rax
	xor eax, eax
	vcvttss2si r8d, xmm1
	vcvttss2si r9d, xmm2
	vcvttss2si r10d, xmm0
	push r14
	push rbx
	push r11
	push r10
	call write_log_line
	add rsp, 32
	jmp .L16df1b
	.size teleport_entity_through_portal, . - teleport_entity_through_portal
.endif

// Checks an entity is close enough and of a kind that may use portals.
.ifndef FROM_C_is_entity_portal_candidate
	.section .text.is_entity_portal_candidate,"ax",@progbits
	.globl is_entity_portal_candidate
	.type is_entity_portal_candidate,@function
is_entity_portal_candidate:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rbx, rdi
	add rdi, 112
	lea rsi, [rbp - 40]
	vmovss dword ptr [rbp - 28], xmm0
	call get_world_position
	movzx r15d, byte ptr [rbx + 48]
	cmp r15d, 2
	je .L16e875
	vmovss xmm0, dword ptr [rbp - 28]
	jmp .L16e87d
.L16e875:
	vmovss xmm0, dword ptr [rip + int_24014c]
.L16e87d:
	vmovss xmm1, dword ptr [rbp - 40]
	vmovss xmm2, dword ptr [rbp - 36]
	vmulss xmm0, xmm0, xmm0
	push 8
	pop rcx
	vmovss xmm3, dword ptr [rbp - 32]
	lea rax, [rip + long_2f1ef8]
	xor r14d, r14d
.L16e89d:
	lea rdx, [rcx + 92]
	cmp rdx, 284
	je .L16e8de
	vsubss xmm5, xmm2, dword ptr [rcx + rax - 4]
	vsubss xmm4, xmm1, dword ptr [rcx + rax - 8]
	vsubss xmm6, xmm3, dword ptr [rcx + rax]
	mov rcx, rdx
	vmulss xmm5, xmm5, xmm5
	vfmadd231ss xmm5, xmm4, xmm4
	vfmadd231ss xmm5, xmm6, xmm6
	vucomiss xmm0, xmm5
	jbe .L16e89d
	mov rdi, rbx
	call is_entity_type_state_three
	test eax, eax
	je .L16e8ec
.L16e8de:
	mov eax, r14d
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L16e8ec:
	mov eax, dword ptr [rbx + 156]
	test eax, eax
	je .L16e906
	cmp eax, dword ptr [rip + portal_records]
	je .L16e8de
	cmp eax, dword ptr [rip + portals_int_2d10b8]
	je .L16e8de
.L16e906:
	cmp r15d, 3
	je .L16e92c
	cmp r15d, 2
	jne .L16e949
	mov rdi, rbx
	call is_entity_vehicle
	test eax, eax
	je .L16e8de
	mov rdi, rbx
	call is_known_vehicle_model
	test eax, eax
	jne .L16e8de
	jmp .L16e938
.L16e92c:
	mov rdi, rbx
	call is_ped_safe_to_use
	test eax, eax
	je .L16e8de
.L16e938:
	mov rdi, rbx
	call is_entity_owned_by_online
	mov r14d, eax
	xor r14d, 1
	jmp .L16e8de
.L16e949:
	mov rdi, rbx
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp can_control_entity
	.size is_entity_portal_candidate, . - is_entity_portal_candidate
.endif

// Checks whether an entity box reaches through a portal's opening.
.ifndef FROM_C_is_box_crossing_portal
	.section .text.is_box_crossing_portal,"ax",@progbits
	.globl is_box_crossing_portal
	.type is_box_crossing_portal,@function
is_box_crossing_portal:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	lea r15, [rbp - 40]
	mov r14, rsi
	add rsi, 48
	mov rbx, rdi
	mov rdx, r15
	call to_portal_local_coordinates
	vmovss xmm0, dword ptr [r15 + 8]
	lea rsi, [rbx + 36]
	mov rdi, r14
	vmovss dword ptr [rbp - 28], xmm0
	call get_box_extent_along_axis
	vmovss xmm1, dword ptr [r14 + 40]
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	xor eax, eax
	vxorps xmm1, xmm1, xmm2
	vmovss xmm2, dword ptr [rbp - 28]
	vucomiss xmm2, xmm1
	jbe .L16e9db
	vmovss xmm1, dword ptr [rip + int_23fd78]
	vsubss xmm0, xmm2, xmm0
	vucomiss xmm1, xmm0
	jbe .L16e9db
	vmovss xmm0, dword ptr [rip + int_23fd10]
	lea rsi, [rbp - 40]
	mov rdi, rbx
	call is_inside_portal_ellipse
.L16e9db:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size is_box_crossing_portal, . - is_box_crossing_portal
.endif

// Checks an entity's speed and position will carry it into a portal.
.ifndef FROM_C_is_entity_entering_portal
	.section .text.is_entity_entering_portal,"ax",@progbits
	.globl is_entity_entering_portal
	.type is_entity_entering_portal,@function
is_entity_entering_portal:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	lea r14, [rdi + 36]
	mov r12, rsi
	mov rbx, rdi
	mov rdi, rdx
	vmovss dword ptr [rbp - 44], xmm0
	mov rsi, r14
	call dot_product_3d
	lea r15, [r12 + 48]
	lea r13, [rbp - 96]
	mov rdi, rbx
	vmovss dword ptr [rbp - 56], xmm0
	mov rsi, r15
	mov rdx, r13
	call to_portal_local_coordinates
	vmovss xmm0, dword ptr [r13 + 8]
	mov rdi, r12
	mov rsi, r14
	vmovss dword ptr [rbp - 52], xmm0
	call get_box_extent_along_axis
	vmovss xmm1, dword ptr [r12 + 40]
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	xor r14d, r14d
	vxorps xmm1, xmm1, xmm2
	vmovss xmm2, dword ptr [rbp - 52]
	vucomiss xmm1, xmm2
	ja .L16ebee
	vmovss xmm3, dword ptr [rbp - 56]
	vsubss xmm0, xmm2, xmm0
	vxorps xmm2, xmm2, xmm2
	vmulss xmm1, xmm3, dword ptr [rbp - 44]
	vmulss xmm1, xmm1, dword ptr [rip + int_23fc18]
	vaddss xmm1, xmm1, dword ptr [rip + int_2400cc]
	vcmpltss xmm2, xmm3, xmm2
	vbroadcastss xmm3, dword ptr [rip + int_2400cc]
	vblendvps xmm1, xmm3, xmm1, xmm2
	vucomiss xmm0, xmm1
	ja .L16ebee
	lea r13, [rbx + 12]
	mov rdi, r12
	mov rsi, r13
	call get_box_extent_along_axis
	lea rsi, [rbx + 24]
	mov rdi, r12
	vmovss dword ptr [rbp - 52], xmm0
	call get_box_extent_along_axis
	mov al, byte ptr [rbx + 85]
	mov byte ptr [rbp - 45], al
	test al, al
	jne .L16eb68
	mov rdi, r12
	mov rsi, r13
	call dot_product_3d
	call absolute_float_16da5d
	vmovss dword ptr [rbp - 52], xmm0
	vmovss xmm0, dword ptr [r12 + 36]
	lea rdi, [r12 + 24]
	mov rsi, r13
	mov qword ptr [rbp - 72], rdi
	vmovss dword ptr [rbp - 44], xmm0
	call dot_product_3d
	call absolute_float_16da5d
	vmovss xmm1, dword ptr [r12 + 44]
	vmovss xmm2, dword ptr [rbp - 52]
	mov rdi, r12
	lea r12, [rbx + 24]
	mov rsi, r12
	vmulss xmm0, xmm0, xmm1
	vfmadd231ss xmm0, xmm2, dword ptr [rbp - 44]
	vmovss dword ptr [rbp - 64], xmm1
	vmovss dword ptr [rbp - 52], xmm0
	call dot_product_3d
	call absolute_float_16da5d
	mov rdi, qword ptr [rbp - 72]
	mov rsi, r12
	vmovss dword ptr [rbp - 60], xmm0
	call dot_product_3d
	call absolute_float_16da5d
	vmulss xmm0, xmm0, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 60]
	vfmadd231ss xmm0, xmm1, dword ptr [rbp - 44]
.L16eb68:
	lea rdx, [rbp - 84]
	mov rdi, rbx
	mov rsi, r15
	vmovss dword ptr [rbp - 44], xmm0
	call to_portal_local_coordinates
	vmovss xmm0, dword ptr [rbx + 56]
	vmulss xmm0, xmm0, dword ptr [rip + int_2406d0]
	vucomiss xmm0, dword ptr [rbp - 52]
	jbe .L16ebee
	vmovss xmm0, dword ptr [rbx + 60]
	vmulss xmm0, xmm0, dword ptr [rip + int_240aec]
	vucomiss xmm0, dword ptr [rbp - 44]
	jbe .L16ebee
	vmovss xmm0, dword ptr [rip + int_24006c]
	lea rsi, [rbp - 84]
	mov rdi, rbx
	call is_inside_portal_ellipse
	test eax, eax
	je .L16ebee
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm1, dword ptr [rbp - 56]
	vmovss xmm2, dword ptr [rip + int_23fd90]
	xor eax, eax
	vucomiss xmm0, xmm1
	seta al
	xor ecx, ecx
	vucomiss xmm2, xmm1
	seta cl
	cmp byte ptr [rbp - 45], 1
	cmove ecx, eax
	movzx r14d, cl
.L16ebee:
	mov eax, r14d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size is_entity_entering_portal, . - is_entity_entering_portal
.endif

// Projects a box's half sizes onto a direction.
.ifndef FROM_C_get_box_extent_along_axis
	.section .text.get_box_extent_along_axis,"ax",@progbits
	.globl get_box_extent_along_axis
	.type get_box_extent_along_axis,@function
get_box_extent_along_axis:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov rbx, rsi
	mov r14, rdi
	vxorps xmm0, xmm0, xmm0
	xor r12d, r12d
	mov r15, rdi
.L16ec3a:
	cmp r12, 3
	je .L16ec74
	mov rdi, r15
	mov rsi, rbx
	vmovss dword ptr [rbp - 36], xmm0
	call dot_product_3d
	call absolute_float_16da5d
	vmovss xmm1, dword ptr [rbp - 36]
	add r15, 12
	vfmadd231ss xmm1, xmm0, dword ptr [r14 + 4*r12 + 36]
	inc r12
	vmovss dword ptr [rbp - 36], xmm1
	vmovss xmm0, dword ptr [rbp - 36]
	jmp .L16ec3a
.L16ec74:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_box_extent_along_axis, . - get_box_extent_along_axis
.endif

// Converts orientation axes to pitch, roll and yaw angles.
.ifndef FROM_C_get_rotation_from_axes
	.section .text.get_rotation_from_axes,"ax",@progbits
	.globl get_rotation_from_axes
	.type get_rotation_from_axes,@function
get_rotation_from_axes:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	vmovss xmm0, dword ptr [rdi + 20]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vbroadcastss xmm3, dword ptr [rip + int_23ffc8]
	mov rbx, rsi
	mov r14, rdi
	vminss xmm2, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vblendvps xmm0, xmm2, xmm3, xmm0
	vmovaps xmm2, xmm0
	vfnmadd213ss xmm2, xmm0, xmm1
	vsqrtss xmm1, xmm2, xmm2
	vmovss dword ptr [rbp - 20], xmm1
	call compute_atan2_fast
	vmovss xmm1, dword ptr [rbp - 20]
	vmovss dword ptr [rbx], xmm0
	vucomiss xmm1, dword ptr [rip + int_240a60]
	jbe .L16ed23
	vmovss xmm0, dword ptr [r14 + 8]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [r14 + 32]
	call compute_atan2_fast
	vmovss dword ptr [rbx + 4], xmm0
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovss xmm0, dword ptr [r14 + 12]
	vxorps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [r14 + 16]
	jmp .L16ed32
.L16ed23:
	and dword ptr [rbx + 4], 0
	vmovss xmm1, dword ptr [r14]
	vmovss xmm0, dword ptr [r14 + 4]
.L16ed32:
	call compute_atan2_fast
	vmovss dword ptr [rbx + 8], xmm0
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_rotation_from_axes, . - get_rotation_from_axes
.endif

// Turns the player's camera and view to match the exit portal.
.ifndef FROM_C_pass_player_view_through_portal
	.section .text.pass_player_view_through_portal,"ax",@progbits
	.globl pass_player_view_through_portal
	.type pass_player_view_through_portal,@function
pass_player_view_through_portal:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	inc dword ptr [rip + portals_int_2f21dc]
	mov r12, rsi
	mov ebx, edi
	push 4
	pop rdi
	call mark_portal_used
	mov eax, dword ptr [r12 + 8]
	cmp byte ptr [rip + is_portal_crossing_enabled], 0
	mov dword ptr [rip + int_2f21e8], eax
	mov rax, qword ptr [r12]
	mov qword ptr [rip + long_2f21e0], rax
	jne .L16efa6
	mov ecx, ebx
	mov eax, ebx
	xor ecx, 1
	imul r14, rax, 92
	lea rax, [rip + long_2f1ef8]
	imul r15, rcx, 92
	lea rcx, [rip + portal_view_frame]
	mov rdx, rcx
	add r14, rax
	add r15, rax
	mov rdi, r14
	mov rsi, r15
	call map_frame_through_portals
	lea rdx, [rip + portal_blend_offset]
	mov rdi, r14
	mov rsi, r15
	xor ecx, ecx
	mov r8, rdx
	call transform_vector_between_frames
	vmovss xmm1, dword ptr [r12 + 4]
	vmovss xmm0, dword ptr [r12]
	vmovss xmm2, dword ptr [r12 + 8]
	vsubss xmm1, xmm1, dword ptr [rip + data_2f2088]
	vsubss xmm0, xmm0, dword ptr [rip + portal_blend_offset]
	vsubss xmm2, xmm2, dword ptr [rip + int_2f208c]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm2, xmm2
	vucomiss xmm1, dword ptr [rip + int_23fd10]
	jbe .L16ee2c
	mov eax, dword ptr [r12 + 8]
	mov dword ptr [rip + int_2f208c], eax
	mov rax, qword ptr [r12]
	mov qword ptr [rip + portal_blend_offset], rax
.L16ee2c:
	lea rdi, [rip + portal_blend_offset]
	call store_offset_in_view_frame
	vmovups ymm0, ymmword ptr [r14]
	vmovups ymm2, ymmword ptr [r14 + 60]
	vmovups ymm1, ymmword ptr [r14 + 32]
	lea rdi, [rip + portal_view_forward_axis]
	lea rsi, [rip + portal_view_right_axis]
	lea rdx, [rbp - 44]
	vmovups ymmword ptr [rip + portal_blend_start_view], ymm0
	vmovups ymm0, ymmword ptr [r15]
	vmovups ymmword ptr [rip + portals_data_2f20f8], ymm2
	vmovups ymmword ptr [rip + portals_block_2f20dc], ymm1
	vmovups ymm1, ymmword ptr [r15 + 32]
	vmovups ymm2, ymmword ptr [r15 + 60]
	vmovups ymmword ptr [rip + portal_exit_frame], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + portals_block_2f2138], ymm1
	vmovups ymmword ptr [rip + data_2f2154], ymm2
	vmovups xmmword ptr [rip + block_2f20a4], xmm0
	mov dword ptr [rip + portal_view_blend_flags], 1
	vzeroupper
	call get_flat_exit_direction
	vmovss xmm0, dword ptr [rip + portals_int_2f2044]
	vmovss xmm1, dword ptr [rip + int_23fd1c]
	vbroadcastss xmm2, dword ptr [rip + int_24084c]
	xor eax, eax
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_24084c]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
.L16eef1:
	cmp rax, 3
	je .L16ef1e
	cmp byte ptr [r15 + 85], 0
	jne .L16ef1e
	vxorps xmm1, xmm1, xmm1
	cmp rax, 2
	je .L16ef13
	vmovss xmm1, dword ptr [r15 + 4*rax + 36]
	vxorps xmm1, xmm1, xmm2
.L16ef13:
	vmovss dword ptr [rbp + 4*rax - 44], xmm1
	inc rax
	jmp .L16eef1
.L16ef1e:
	cmp byte ptr [rip + portals_byte_2f23f4], 0
	jne .L16ef59
	lea rdi, [rbp - 44]
	vmovaps xmmword ptr [rbp - 64], xmm0
	call get_heading_from_direction
	and qword ptr [rsp], 0
	vmovd edx, xmm0
	push 3
	pop rsi
	push 1
	pop r8
	mov edi, NATIVE_CAM_SET_GAMEPLAY_WORLD_HEADING
	xor ecx, ecx
	xor r9d, r9d
	call call_native_with_arguments
	vmovaps xmm0, xmmword ptr [rbp - 64]
.L16ef59:
	cmp byte ptr [r14 + 85], 0
	mov byte ptr [rip + portals_byte_2f23f4], 0
	jne .L16ef6e
	cmp byte ptr [r15 + 85], 0
	je .L16ef99
.L16ef6e:
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vfnmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm1, xmm1, xmm1
	call atan2_approx
	vmulss xmm0, xmm0, dword ptr [rip + int_2407e0]
	mov eax, GAME_CODE_4FCDC50
	vxorps xmm1, xmm1, xmm1
	xor edi, edi
	call rax
.L16ef99:
	mov byte ptr [rip + is_portal_view_passing], 1
	mov byte ptr [rip + portal_view_exit_index], bl
.L16efa6:
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size pass_player_view_through_portal, . - pass_player_view_through_portal
.endif

// Expresses a world point in a portal's axes.
.ifndef FROM_C_to_portal_local_coordinates
	.section .text.to_portal_local_coordinates,"ax",@progbits
	.globl to_portal_local_coordinates
	.type to_portal_local_coordinates,@function
to_portal_local_coordinates:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	vmovsd xmm0, qword ptr [rsi]
	vmovsd xmm1, qword ptr [rdi]
	lea r15, [rbp - 40]
	mov r14, rdi
	mov rbx, rdx
	vsubps xmm0, xmm0, xmm1
	vmovlps qword ptr [r15], xmm0
	vmovss xmm0, dword ptr [rsi + 8]
	lea rsi, [rdi + 12]
	vsubss xmm0, xmm0, dword ptr [rdi + 8]
	mov rdi, r15
	vmovss dword ptr [r15 + 8], xmm0
	call dot_product_3d
	lea rsi, [r14 + 24]
	mov rdi, r15
	vmovss dword ptr [rbx], xmm0
	call dot_product_3d
	add r14, 36
	mov rdi, r15
	vmovss dword ptr [rbx + 4], xmm0
	mov rsi, r14
	call dot_product_3d
	vmovss dword ptr [rbx + 8], xmm0
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size to_portal_local_coordinates, . - to_portal_local_coordinates
.endif

// Checks a local point lies within the portal's oval.
.ifndef FROM_C_is_inside_portal_ellipse
	.section .text.is_inside_portal_ellipse,"ax",@progbits
	.globl is_inside_portal_ellipse
	.type is_inside_portal_ellipse,@function
is_inside_portal_ellipse:
	vmulss xmm1, xmm0, dword ptr [rdi + 56]
	vmovss xmm2, dword ptr [rsi]
	vmulss xmm0, xmm0, dword ptr [rdi + 60]
	xor eax, eax
	vdivss xmm1, xmm2, xmm1
	vmovss xmm2, dword ptr [rsi + 4]
	vdivss xmm0, xmm2, xmm0
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmulss xmm0, xmm0, xmm0
	vfmadd231ss xmm0, xmm1, xmm1
	vucomiss xmm2, xmm0
	seta al
	ret
	.size is_inside_portal_ellipse, . - is_inside_portal_ellipse
.endif

// Unsure: blends a half size and height by the exit normal's tilt.
.ifndef FROM_C_get_extent_toward_exit_normal
	.section .text.get_extent_toward_exit_normal,"ax",@progbits
	.globl get_extent_toward_exit_normal
	.type get_extent_toward_exit_normal,@function
get_extent_toward_exit_normal:
	vmulss xmm0, xmm0, dword ptr [rsi + 8]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vbroadcastss xmm2, dword ptr [rip + int_23ffc8]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovss xmm1, dword ptr [rdi]
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm0, xmm2
	jbe .L16f09f
	vmovss xmm2, dword ptr [rdi + 4]
	jmp .L16f0b1
.L16f09f:
	vmovss xmm2, dword ptr [rdi + 8]
	vbroadcastss xmm3, dword ptr [rip + int_2402b4]
	vxorps xmm2, xmm2, xmm3
.L16f0b1:
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vmulss xmm2, xmm0, xmm2
	vfnmadd231ss xmm3, xmm0, xmm0
	vsqrtss xmm0, xmm3, xmm3
	vfmadd213ss xmm0, xmm1, xmm2
	ret
	.size get_extent_toward_exit_normal, . - get_extent_toward_exit_normal
.endif

// Projects a direction onto the ground for the exit heading.
.ifndef FROM_C_get_flat_exit_direction
	.section .text.get_flat_exit_direction,"ax",@progbits
	.globl get_flat_exit_direction
	.type get_flat_exit_direction,@function
get_flat_exit_direction:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	vmovss xmm0, dword ptr [rsi + 8]
	mov rbx, rdx
	vaddss xmm1, xmm0, dword ptr [rip + int_23fd10]
	vucomiss xmm1, dword ptr [rip + int_240858]
	vxorps xmm0, xmm0, xmm0
	jbe .L16f106
	vmovss xmm0, dword ptr [rdi + 8]
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm0, xmm2
	vdivss xmm0, xmm0, xmm1
.L16f106:
	vmovss xmm1, dword ptr [rsi]
	vfmadd213ss xmm1, xmm0, dword ptr [rdi]
	vmovss dword ptr [rbx], xmm1
	vmovss xmm1, dword ptr [rsi + 4]
	vfmadd213ss xmm1, xmm0, dword ptr [rdi + 4]
	mov rdi, rbx
	vmovss dword ptr [rbx + 4], xmm1
	and dword ptr [rbx + 8], 0
	call normalize_vector_16d80d
	test eax, eax
	jne .L16f13f
	vmovsd xmm0, qword ptr [rip + block_242250]
	vmovsd qword ptr [rbx], xmm0
.L16f13f:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_flat_exit_direction, . - get_flat_exit_direction
.endif

// Transforms three axes and a position from one portal to the other.
.ifndef FROM_C_map_frame_through_portals
	.section .text.map_frame_through_portals,"ax",@progbits
	.globl map_frame_through_portals
	.type map_frame_through_portals,@function
map_frame_through_portals:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r14, rdx
	mov r15, rsi
	mov r12, rdi
	xor ebx, ebx
	mov qword ptr [rbp - 48], rcx
	push 1
	pop r13
.L16f22e:
	cmp rbx, 36
	je .L16f251
	lea rdx, [r14 + rbx]
	lea r8, [rbp + rbx - 96]
	mov rdi, r12
	mov rsi, r15
	mov ecx, r13d
	call transform_vector_between_frames
	add rbx, 12
	jmp .L16f22e
.L16f251:
	add r14, 36
	lea r13, [rbp - 60]
	mov rdi, r12
	mov rsi, r15
	xor ecx, ecx
	mov rdx, r14
	mov r8, r13
	call transform_vector_between_frames
	vmovups ymm0, ymmword ptr [r13 - 36]
	vmovups ymm1, ymmword ptr [r13 - 20]
	mov rax, qword ptr [rbp - 48]
	vmovups ymmword ptr [rax + 16], ymm1
	vmovups ymmword ptr [rax], ymm0
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size map_frame_through_portals, . - map_frame_through_portals
.endif

// Expresses the difference from a stored position in local axes.
.ifndef FROM_C_store_offset_in_view_frame
	.section .text.store_offset_in_view_frame,"ax",@progbits
	.globl store_offset_in_view_frame
	.type store_offset_in_view_frame,@function
store_offset_in_view_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	vmovsd xmm0, qword ptr [rip + portal_view_position]
	vmovsd xmm1, qword ptr [rdi]
	lea rbx, [rbp - 48]
	lea r15, [rip + portal_view_frame]
	xor r12d, r12d
	mov r14, r15
	vsubps xmm0, xmm0, xmm1
	vmovlps qword ptr [rbx], xmm0
	vmovss xmm0, dword ptr [rip + portals_int_2f205c]
	vsubss xmm0, xmm0, dword ptr [rdi + 8]
	vmovss dword ptr [rbx + 8], xmm0
.L16f2dd:
	cmp r12, 3
	je .L16f2fe
	mov rdi, rbx
	mov rsi, r14
	call dot_product_3d
	vmovss dword ptr [r15 + 4*r12 + 96], xmm0
	inc r12
	add r14, 12
	jmp .L16f2dd
.L16f2fe:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovlps qword ptr [rip + long_2f209c], xmm0
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size store_offset_in_view_frame, . - store_offset_in_view_frame
.endif

// Starts the camera blend after a pass if not already running.
.ifndef FROM_C_start_portal_view_blend
	.section .text.start_portal_view_blend,"ax",@progbits
	.globl start_portal_view_blend
	.type start_portal_view_blend,@function
start_portal_view_blend:
	cmp byte ptr [rip + portal_view_blend_flags], 0
	je .L16f325
	ret
.L16f325:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + portal_blend_offset]
	call store_offset_in_view_frame
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rip + block_2f20a4], xmm0
	mov dword ptr [rip + portal_view_blend_flags], 65537
	pop rbp
	ret
	.size start_portal_view_blend, . - start_portal_view_blend
.endif

// Saves the current camera state once while blending.
.ifndef FROM_C_capture_view_for_blend
	.section .text.capture_view_for_blend,"ax",@progbits
	.globl capture_view_for_blend
	.type capture_view_for_blend,@function
capture_view_for_blend:
	cmp byte ptr [rip + portal_view_blend_flags], 0
	je .L16f3b8
	cmp byte ptr [rip + data_2f20ba], 0
	je .L16f3b8
	push rbp
	mov rbp, rsp
	vmovups ymm0, ymmword ptr [rdi]
	vmovups ymm1, ymmword ptr [rdi + 32]
	vmovups ymm2, ymmword ptr [rdi + 60]
	mov rsi, rdi
	lea rdi, [rip + portal_blend_start_view]
	vmovups ymmword ptr [rip + data_2f2154], ymm2
	vmovups ymmword ptr [rip + portals_block_2f2138], ymm1
	vmovups ymmword ptr [rip + portal_exit_frame], ymm0
	push 92
	pop rdx
	vzeroupper
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xef,0x0c,0xe9,0xff
.else
	.byte 0x67,0xe8,0xf9,0x08,0xe9,0xff
.endif
	vbroadcastss xmm0, dword ptr [rip + int_240a60]
	mov byte ptr [rip + data_2f20ba], 0
	vmovlps qword ptr [rip + data_2f20a8], xmm0
	pop rbp
.L16f3b8:
	ret
	.size capture_view_for_blend, . - capture_view_for_blend
.endif

// Checks both portal records are in the placed state.
.ifndef FROM_C_are_both_portals_placed
	.section .text.are_both_portals_placed,"ax",@progbits
	.globl are_both_portals_placed
	.type are_both_portals_placed,@function
are_both_portals_placed:
	mov cl, byte ptr [rip + portals_byte_2d1024]
	mov dl, byte ptr [rip + portals_byte_2d10bc]
	xor eax, eax
	xor cl, 2
	xor dl, 2
	or dl, cl
	sete al
	ret
	.size are_both_portals_placed, . - are_both_portals_placed
.endif

// Unsure: creates the indexed portal object at a raised position if it does not exist yet.
.ifndef FROM_C_ensure_portal_object
	.section .text.ensure_portal_object,"ax",@progbits
	.globl ensure_portal_object
	.type ensure_portal_object,@function
ensure_portal_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov r12d, edi
	lea r15, [rip + preview_object_handles]
	mov ebx, edi
	mov rax, r12
	shl rax, 4
	add r15, rax
	test esi, esi
	je .L1900f2
	mov rdi, r15
	mov r14, rdx
	call get_entity_from_handle
	test rax, rax
	je .L19010e
	push 1
	pop r14
	jmp .L1901c8
.L1900f2:
	mov rax, qword ptr [r15 + 8]
	xor r14d, r14d
	or rax, qword ptr [r15]
	je .L1901c8
	mov edi, ebx
	call delete_preview_object
	jmp .L1901c8
.L19010e:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [r15], xmm0
	vmovsd xmm1, qword ptr [r14]
	cmp dword ptr [rip + portal_object_index], 0
	vmovsd qword ptr [rbp - 48], xmm1
	vmovss xmm0, dword ptr [r14 + 8]
	vaddss xmm0, xmm0, dword ptr [rip + int_240a00]
	vmovss dword ptr [rbp - 40], xmm0
	jne .L1901c5
	lea rax, [rip + portals_data_2403c4]
	lea rsi, [rip + data_279520]
	movzx ecx, byte ptr [r12 + rax]
	shl ecx, 4
	mov r14, qword ptr [rcx + rsi]
	mov eax, dword ptr [rip + menu_frame_counter]
	push 15
	pop rdi
	xor edx, edx
	div edi
	test edx, edx
	jne .L1901c5
	add rsi, rcx
	lea r8, [rip + data_2792d0]
	mov rdi, r14
	xor edx, edx
	xor ecx, ecx
	vmovaps xmmword ptr [rbp - 64], xmm1
	movzx eax, word ptr [rsi + 8]
	lea rsi, [rbp - 48]
	add r8, rax
	call queue_object_spawn
	vmovaps xmm0, xmmword ptr [rbp - 64]
	test eax, eax
	je .L1901c5
	mov eax, dword ptr [rip + spooner_slot_cursor]
	inc ebx
	mov dword ptr [rip + portal_object_index], ebx
	mov qword ptr [rip + long_2f4a28], r14
	mov dword ptr [rip + portal_object_slot_cursor], eax
	and dword ptr [rip + int_2f4a34], 0
	vmovlps qword ptr [rip + portal_object_position], xmm0
.L1901c5:
	xor r14d, r14d
.L1901c8:
	mov eax, r14d
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size ensure_portal_object, . - ensure_portal_object
.endif

// Unsure: gathers entities around the player within a height limit into a list.
.ifndef FROM_C_collect_nearby_portal_entities
	.section .text.collect_nearby_portal_entities,"ax",@progbits
	.globl collect_nearby_portal_entities
	.type collect_nearby_portal_entities,@function
collect_nearby_portal_entities:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	mov qword ptr [rbp - 112], rdi
	mov edi, GAME_E0DBCB0
	mov dword ptr [rbp - 44], edx
	mov qword ptr [rbp - 104], rsi
	vmovss dword ptr [rbp - 60], xmm0
	call read_game_global_pointer
	mov edi, GAME_DC27180
	mov r14, rax
	call read_game_global_pointer
	vxorps xmm0, xmm0, xmm0
	lea r13, [rbp - 208]
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	mov qword ptr [rbp - 56], rax
	xor r12d, r12d
	vmovaps xmmword ptr [rbp - 96], xmm0
	vxorps xmm0, xmm0, xmm0
	mov rcx, r13
	vmovups ymmword ptr [r13], ymm0
	vzeroupper
	call call_native_guarded
	lea r15, [rbp - 176]
	lea rbx, [rbp - 240]
.L190494:
	test r12, r12
	je .L1904be
	cmp r12, 2
	je .L1904eb
	mov rdi, r13
	call get_entity_from_handle
	test rax, rax
	je .L1904e6
	vmovaps xmm0, xmmword ptr [rbp - 208]
	vmovaps xmmword ptr [rbp - 176], xmm0
	jmp .L1904ce
.L1904be:
	test r14, r14
	je .L1904e6
	mov rdi, r14
	mov rsi, r15
	call get_entity_script_handle
.L1904ce:
	mov rdi, r15
	mov rsi, rbx
	call get_ped_vehicle
	mov rdi, rbx
	call get_entity_from_handle
	mov qword ptr [rbp + 8*r12 - 96], rax
.L1904e6:
	inc r12
	jmp .L190494
.L1904eb:
	mov rdx, qword ptr [rbp - 56]
	xor r13d, r13d
	test rdx, rdx
	je .L190515
	mov rbx, qword ptr [rdx + 32]
	mov ecx, dword ptr [rbp - 44]
	test rbx, rbx
	je .L190518
	mov eax, dword ptr [rdx + 12]
	mov r15d, 700
	cmp eax, r15d
	cmovb r15d, eax
	jmp .L19051d
.L190515:
	mov ecx, dword ptr [rbp - 44]
.L190518:
	xor ebx, ebx
	xor r15d, r15d
.L19051d:
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	mov rax, qword ptr [rbp - 96]
	mov rsi, qword ptr [rbp - 88]
	xor r12d, r12d
	mov qword ptr [rbp - 128], rax
	mov qword ptr [rbp - 120], rsi
	vmovaps xmmword ptr [rbp - 144], xmm0
.L190541:
	cmp r12, r15
	jae .L190620
	cmp r13d, ecx
	jge .L190620
	mov eax, dword ptr [rbx + 4*r12]
	not eax
	test eax, 131071
	jne .L1905e4
	mov r14d, dword ptr [rdx + 8]
	imul r14, r12
	add r14, qword ptr [rdx]
	cmp byte ptr [r14 + 48], 2
	jne .L1905e4
	cmp r14, qword ptr [rbp - 128]
	je .L1905e4
	cmp r14, qword ptr [rbp - 120]
	je .L1905e4
	mov rdi, r14
	call is_entity_vehicle
	test eax, eax
	je .L1905dd
	mov rdi, r14
	call is_entity_type_state_three
	test eax, eax
	jne .L1905dd
	mov rdi, r14
	call is_known_vehicle_model
	test eax, eax
	jne .L1905dd
	mov rdi, r14
	lea rsi, [rbp - 68]
	call get_entity_coords_2d
	mov rax, qword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rbp - 64]
	vmovss xmm0, dword ptr [rbp - 68]
	vmovss xmm2, dword ptr [rbp - 60]
	vsubss xmm1, xmm1, dword ptr [rax + 4]
	vsubss xmm0, xmm0, dword ptr [rax]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm2, xmm1
	jae .L1905ec
.L1905dd:
	mov ecx, dword ptr [rbp - 44]
.L1905e0:
	mov rdx, qword ptr [rbp - 56]
.L1905e4:
	inc r12
	jmp .L190541
.L1905ec:
	vmovss xmm0, dword ptr [r14 + 120]
	vmovss xmm1, dword ptr [rip + int_23fc14]
	mov ecx, dword ptr [rbp - 44]
	vsubss xmm0, xmm0, dword ptr [rax + 8]
	vandps xmm0, xmm0, xmmword ptr [rbp - 144]
	vucomiss xmm1, xmm0
	jb .L1905e0
	mov rdx, qword ptr [rbp - 104]
	movsxd rax, r13d
	inc r13d
	mov qword ptr [rdx + 8*rax], r14
	jmp .L1905e0
.L190620:
	mov eax, r13d
	add rsp, 200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size collect_nearby_portal_entities, . - collect_nearby_portal_entities
.endif

// Positions one of the two portals at a mirrored offset and heading from the player.
.ifndef FROM_C_place_portal_beside_player
	.section .text.place_portal_beside_player,"ax",@progbits
	.globl place_portal_beside_player
	.type place_portal_beside_player,@function
place_portal_beside_player:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	vmovss dword ptr [rbp - 32], xmm1
	vmovss dword ptr [rbp - 28], xmm0
	vmovss xmm0, dword ptr [rip + portal_forward_vector]
	vmovss xmm1, dword ptr [rip + portals_data_2cb5d0]
	cmp byte ptr [rip + byte_2cb5da], 0
	mov ebx, edi
	je .L19067f
	vmulss xmm4, xmm1, xmm3
	vmulss xmm1, xmm2, xmm1
	vfmsub231ss xmm4, xmm0, xmm2
	vfmadd231ss xmm1, xmm3, xmm0
	vmovss xmm0, dword ptr [rip + int_240148]
	jmp .L190695
.L19067f:
	vmulss xmm4, xmm2, xmm1
	vmulss xmm1, xmm3, xmm1
	vfmadd231ss xmm4, xmm0, xmm3
	vfnmadd231ss xmm1, xmm2, xmm0
	vxorps xmm0, xmm0, xmm0
.L190695:
	vmovss dword ptr [rbp - 20], xmm4
	vmovss dword ptr [rbp - 16], xmm1
	vmovss dword ptr [rbp - 12], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vmovaps xmm1, xmm3
	vmovss dword ptr [rbp - 24], xmm3
	vmovaps xmmword ptr [rbp - 48], xmm2
	vxorps xmm0, xmm2, xmm0
	call atan2_approx
	vaddss xmm3, xmm0, dword ptr [rbp - 12]
	vmovss xmm0, dword ptr [rbp - 28]
	vmovss xmm1, dword ptr [rbp - 32]
	mov eax, ebx
	lea rcx, [rip + portal_placement_data]
	vmovaps xmm4, xmmword ptr [rbp - 48]
	vmovss xmm5, dword ptr [rbp - 24]
	lea rdi, [rip + preview_object_handles]
	vmovss dword ptr [rcx + 4*rax], xmm0
	vmovss dword ptr [rcx + 4*rax + 8], xmm1
	vsubss xmm0, xmm0, dword ptr [rbp - 20]
	vsubss xmm1, xmm1, dword ptr [rbp - 16]
	vmovss xmm2, dword ptr [rip + portal_base_height]
	vmovss dword ptr [rcx + 4*rax + 16], xmm2
	vmovss dword ptr [rcx + 4*rax + 24], xmm4
	vmovss dword ptr [rcx + 4*rax + 32], xmm5
	mov byte ptr [rax + rcx + 64], 1
	shl rax, 4
	vsubss xmm2, xmm2, dword ptr [rip + int_2cb5c8]
	add rdi, rax
	add rsp, 40
	pop rbx
	pop rbp
	jmp set_entity_position
	.size place_portal_beside_player, . - place_portal_beside_player
.endif

// Reads an entity's velocity and re-aims it along the exit direction.
.ifndef FROM_C_transform_velocity_through_portal
	.section .text.transform_velocity_through_portal,"ax",@progbits
	.globl transform_velocity_through_portal
	.type transform_velocity_through_portal,@function
transform_velocity_through_portal:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 80
	vmovups xmm1, xmmword ptr [rdi]
	mov rbx, rsi
	vxorps xmm6, xmm6, xmm6
	vmovaps xmmword ptr [rbp - 64], xmm1
	vxorps xmm1, xmm1, xmm1
	vmovaps xmmword ptr [rbp - 48], xmm6
	vmovups ymmword ptr [rbp - 96], ymm1
	test edx, edx
	je .L190a53
	lea rsi, [rbp - 64]
	push 2
	pop rdx
	lea r14, [rbp - 96]
	mov edi, NATIVE_GET_ENTITY_ROTATION_VELOCITY
	vmovss dword ptr [rbp - 20], xmm0
	mov rcx, r14
	vzeroupper
	call call_native_with_result
	vmovss xmm0, dword ptr [rbp - 20]
	vmovsd xmm6, qword ptr [r14]
	vmovss xmm1, dword ptr [r14 + 8]
	jmp .L190a57
.L190a53:
	vxorps xmm1, xmm1, xmm1
.L190a57:
	vmovsd xmm3, qword ptr [rbx]
	vmovss xmm2, dword ptr [rbx + 8]
	lea rsi, [rbp - 64]
	vmulps xmm4, xmm6, xmm3
	vmovshdup xmm4, xmm4
	vfmadd231ss xmm4, xmm6, xmm3
	vfmadd231ss xmm4, xmm1, xmm2
	vsubss xmm4, xmm0, xmm4
	vbroadcastss xmm5, xmm4
	vfmadd213ss xmm4, xmm2, xmm1
	vfmadd213ps xmm5, xmm3, xmm6
	vmovlps qword ptr [rsi + 16], xmm5
	vmovss dword ptr [rsi + 24], xmm4
	and dword ptr [rsi + 28], 0
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_ANGULAR_VELOCITY
	xor ecx, ecx
	vzeroupper
	call call_native_with_result
	add rsp, 80
	pop rbx
	pop r14
	pop rbp
	ret
	.size transform_velocity_through_portal, . - transform_velocity_through_portal
.endif

// Saves the alpha of two entities and sets them fully visible for a few frames.
.ifndef FROM_C_force_portal_entities_opaque
	.section .text.force_portal_entities_opaque,"ax",@progbits
	.globl force_portal_entities_opaque
	.type force_portal_entities_opaque,@function
force_portal_entities_opaque:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	xor r14d, r14d
	cmp dword ptr [rip + is_player_control_blocked], 0
	lea rcx, [rip + portals_data_2f4e20]
	mov r12, rsi
	mov r15, rdi
	setne r14b
	imul rax, r14, 24
	lea r13, [rax + rcx + 20]
.L190ae4:
	cmp r14, 2
	je .L190b80
	test r14, r14
	mov rbx, r12
	cmove rbx, r15
	cmp dword ptr [r13], 0
	mov rax, qword ptr [rbx]
	je .L190b24
	cmp qword ptr [r13 - 20], rax
	jne .L190b12
	mov rax, qword ptr [r13 - 12]
	cmp rax, qword ptr [rbx + 8]
	je .L190b67
.L190b12:
	mov edi, r14d
	call restore_entity_alpha
	cmp dword ptr [r13], 0
	jne .L190b67
	mov rax, qword ptr [rbx]
.L190b24:
	mov qword ptr [r13 - 20], rax
	mov edi, NATIVE_GET_ENTITY_PROOFS
	mov rsi, rbx
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [r13 - 12], rax
	push 2
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov dword ptr [r13 - 4], eax
	mov edi, NATIVE_SET_ENTITY_PROOFS
	mov ecx, 255
	mov rsi, rbx
	push 4
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L190b67:
	mov eax, dword ptr [rip + menu_frame_counter]
	inc r14
	or eax, 1
	mov dword ptr [r13], eax
	add r13, 24
	jmp .L190ae4
.L190b80:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size force_portal_entities_opaque, . - force_portal_entities_opaque
.endif

// Adds a scaled local offset, using the portal's axes, to a point.
.ifndef FROM_C_offset_point_by_portal_matrix
	.section .text.offset_point_by_portal_matrix,"ax",@progbits
	.globl offset_point_by_portal_matrix
	.type offset_point_by_portal_matrix,@function
offset_point_by_portal_matrix:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov rbx, rsi
	vmovss dword ptr [rbp - 36], xmm3
	vmovss dword ptr [rbp - 32], xmm2
	vmovss dword ptr [rbp - 28], xmm1
	vmovss dword ptr [rbp - 24], xmm0
	mov r14, rdi
	call get_portal_scale
	mov rdi, r14
	mov rsi, rbx
	vmovss dword ptr [rbp - 20], xmm0
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [r14 + 120]
	vmovss xmm6, dword ptr [rbp - 20]
	vmovss xmm5, dword ptr [rbp - 24]
	vmovss xmm4, dword ptr [rbp - 28]
	vmovss xmm3, dword ptr [rbp - 32]
	vmovss xmm2, dword ptr [rbp - 36]
	xor eax, eax
	vmovss dword ptr [rbx + 8], xmm0
.L190c38:
	cmp rax, 3
	je .L190c6f
	vmovss xmm0, dword ptr [r14 + 4*rax + 80]
	vmulss xmm1, xmm4, xmm0
	vfmadd231ss xmm1, xmm5, dword ptr [r14 + 4*rax + 64]
	vmulss xmm0, xmm2, xmm0
	vfmadd231ss xmm1, xmm3, dword ptr [r14 + 4*rax + 96]
	vfmadd231ss xmm0, xmm6, xmm1
	vaddss xmm0, xmm0, dword ptr [rbx + 4*rax]
	vmovss dword ptr [rbx + 4*rax], xmm0
	inc rax
	jmp .L190c38
.L190c6f:
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size offset_point_by_portal_matrix, . - offset_point_by_portal_matrix
.endif

// Computes the exit point in front of a portal, shifted sideways by which side was chosen.
.ifndef FROM_C_get_portal_exit_position
	.section .text.get_portal_exit_position,"ax",@progbits
	.globl get_portal_exit_position
	.type get_portal_exit_position,@function
get_portal_exit_position:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rdi
	mov rdi, qword ptr [rdi]
	mov rbx, rdx
	test esi, esi
	je .L190cc3
	setg cl
	vmovaps xmm3, xmm0
	vcvtsi2ss xmm0, xmm15, esi
	vmulss xmm0, xmm0, dword ptr [rip + portal_effect_radius]
	lea rax, [rip + portal_effect_center]
	vmovss xmm2, dword ptr [rip + portal_effect_half_height]
	mov rsi, rbx
	movzx ecx, cl
	vmovss xmm1, dword ptr [rax + 4*rcx + 16]
	pop rbx
	pop r14
	pop rbp
	jmp offset_point_by_portal_matrix
.L190cc3:
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vxorps xmm2, xmm2, xmm2
	vxorps xmm3, xmm3, xmm3
	mov rsi, rbx
	call offset_point_by_portal_matrix
	mov rdi, qword ptr [r14]
	call get_portal_scale
	vmovss xmm1, dword ptr [rip + portal_effect_vertical_offset]
	vfmadd213ss xmm1, xmm0, dword ptr [rbx + 8]
	vmovss dword ptr [rbx + 8], xmm1
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_portal_exit_position, . - get_portal_exit_position
.endif

// Returns a clamped size factor derived from a value in the portal record.
.ifndef FROM_C_get_portal_scale
	.section .text.get_portal_scale,"ax",@progbits
	.globl get_portal_scale
	.type get_portal_scale,@function
get_portal_scale:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm3, dword ptr [rip + int_240858]
	vaddss xmm1, xmm0, dword ptr [rdi + 92]
	vcmpltss xmm2, xmm1, dword ptr [rip + int_2400c4]
	vblendvps xmm2, xmm0, xmm1, xmm2
	vcmpltss xmm1, xmm3, xmm1
	vblendvps xmm0, xmm0, xmm2, xmm1
	ret
	.size get_portal_scale, . - get_portal_scale
.endif

// Draws the effect for a type 2 object using the portal drawing callback.
.ifndef FROM_C_draw_portal_effect
	.section .text.draw_portal_effect,"ax",@progbits
	.globl draw_portal_effect
	.type draw_portal_effect,@function
draw_portal_effect:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	mov rdi, qword ptr [rip + portal_effect_entity]
	cmp byte ptr [rdi + 48], 2
	jne .L190da1
	lea r14, [rbp - 28]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vxorps xmm2, xmm2, xmm2
	vxorps xmm3, xmm3, xmm3
	mov rsi, r14
	call offset_point_by_portal_matrix
	vmovss xmm0, dword ptr [rip + int_23fd10]
	lea rdx, [rip + draw_portal_geometry]
	mov rdi, rbx
	mov rsi, r14
	call draw_effect_at_object
.L190da1:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size draw_portal_effect, . - draw_portal_effect
.endif

// Computes a point of the portal ring from a table of radius and angle.
.ifndef FROM_C_get_portal_ring_point
	.section .text.get_portal_ring_point,"ax",@progbits
	.globl get_portal_ring_point
	.type get_portal_ring_point,@function
get_portal_ring_point:
	movsxd rax, edi
	lea r9, [rip + data_27d740]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	shl rax, 5
	vmovss xmm1, dword ptr [rax + r9 + 12]
	vmovss xmm0, dword ptr [rax + r9 + 8]
	xor eax, eax
	vfnmadd231ss xmm2, xmm1, xmm1
	vsqrtss xmm2, xmm2, xmm2
.L190dee:
	cmp rax, 3
	je .L190e10
	vmulss xmm3, xmm1, dword ptr [rdx + 4*rax]
	vfmadd231ss xmm3, xmm2, dword ptr [rsi + 4*rax]
	vfmadd213ss xmm3, xmm0, dword ptr [rcx + 4*rax]
	vmovss dword ptr [r8 + 4*rax], xmm3
	inc rax
	jmp .L190dee
.L190e10:
	cmp edi, 5
	jne .L190e2c
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	and qword ptr [r8], 0
	vxorps xmm0, xmm0, xmm1
	vmovss dword ptr [r8 + 8], xmm0
.L190e2c:
	ret
	.size get_portal_ring_point, . - get_portal_ring_point
.endif

// Builds the animated glowing geometry of a portal from rings, beams and discs.
.ifndef FROM_C_draw_portal_geometry
	.section .text.draw_portal_geometry,"ax",@progbits
	.globl draw_portal_geometry
	.type draw_portal_geometry,@function
draw_portal_geometry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	movsxd rbx, dword ptr [rip + portal_effect_color_choice]
	mov qword ptr [rbp - 88], rdi
	mov rdi, qword ptr [rip + portal_effect_entity]
	lea r14, [rip + portals_data_27d820]
	mov r15, rsi
	imul rax, rbx, 12
	lea r12, [rdi + 80]
	lea r13, [rdi + 96]
	add r14, rax
	call get_portal_scale
	vmovss xmm1, dword ptr [rip + int_23ff68]
	vbroadcastss xmm2, dword ptr [rip + int_240038]
	vmovss dword ptr [rbp - 76], xmm0
	lea rcx, [rip + portal_effect_normal]
	lea r8, [rbp - 152]
	mov edi, ebx
	mov rsi, r12
	mov rdx, r13
	mov qword ptr [rbp - 120], r12
	vminss xmm3, xmm1, xmm0
	vcmpltss xmm1, xmm0, dword ptr [rip + int_240038]
	vblendvps xmm0, xmm3, xmm2, xmm1
	vmovaps xmmword ptr [rbp - 176], xmm0
	call get_portal_ring_point
	vmovss xmm8, dword ptr [rip + int_240af0]
	mov r8, r14
	lea rbx, [rip + portals_data_2f50f8]
	xor r12d, r12d
	mov qword ptr [rbp - 56], r14
.L1910b9:
	mov eax, dword ptr [rip + portal_effect_line_style]
	cmp r12, 1
	ja .L1912d0
	cmp eax, 2
	jge .L1912d0
	mov rax, r12
	lea rcx, [rip + portal_effect_color_choice]
	vmovss xmm3, dword ptr [rip + portal_effect_half_height]
	vmovss xmm7, dword ptr [rbp - 76]
	shl rax, 5
	lea rcx, [rax + rcx + 40]
	xor eax, eax
	test r12, r12
	vmovss xmm0, dword ptr [rcx + 4]
	mov qword ptr [rbp - 128], rcx
	sete al
	lea rcx, [rip + data_243ea0]
	vmovss xmm1, dword ptr [rcx + 4*rax]
	lea rax, [rip + portal_effect_center]
	vmovss xmm2, dword ptr [rax + 4*r12 + 16]
	xor eax, eax
	vmovss dword ptr [rbp - 44], xmm0
	vmovss xmm0, dword ptr [rip + portal_effect_radius]
.L19112c:
	cmp rax, 12
	je .L19117f
	vmovss xmm5, dword ptr [r13 + rax - 16]
	vmulss xmm4, xmm0, dword ptr [r13 + rax - 32]
	vmulss xmm6, xmm5, xmm2
	vfmadd231ss xmm6, xmm1, xmm4
	vfmadd231ss xmm6, xmm3, dword ptr [r13 + rax]
	vmulss xmm4, xmm7, xmm6
	vmovss xmm6, dword ptr [rbx + rax]
	vmovss dword ptr [rbp + rax - 72], xmm4
	vfmadd231ss xmm4, xmm5, xmm8
	vsubss xmm6, xmm6, dword ptr [r15 + rax]
	vmovss dword ptr [rbp + rax - 108], xmm4
	vmovss dword ptr [rbp + rax - 140], xmm6
	add rax, 4
	jmp .L19112c
.L19117f:
	mov r14, qword ptr [rbp - 88]
	xor eax, eax
	vmovaps xmm0, xmmword ptr [rbp - 176]
	lea rcx, [rip + portals_data_242ed8]
	lea rsi, [rbp - 108]
	mov rdx, r8
	mov qword ptr [rbp - 96], r12
	mov r12, r8
	cmp dword ptr [r14 + 16], 0
	mov rdi, r14
	sete al
	shl eax, 2
	vmulss xmm0, xmm0, dword ptr [rax + rcx]
	lea rcx, [rip + data_242ee0]
	vmovss xmm1, dword ptr [rax + rcx]
	call draw_glow_line
	cmp dword ptr [rip + portal_effect_line_style], 0
	je .L1911f1
	mov rdi, r14
	lea rsi, [rbp - 72]
	lea rdx, [rbp - 152]
	mov rcx, r12
	call draw_glow_line_layers
	mov r8, r12
	mov r12, qword ptr [rbp - 96]
	jmp .L1912bc
.L1911f1:
	mov rax, qword ptr [rbp - 128]
	vmovss xmm0, dword ptr [rip + int_240664]
	mov r14d, dword ptr [rax]
	test r14d, r14d
	je .L191222
	vmovss xmm0, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 120]
	lea rcx, [rax + 20]
	lea rdi, [rbp - 72]
	lea rdx, [rbp - 140]
	call clip_length_at_plane
.L191222:
	mov rcx, qword ptr [rbp - 120]
	mov r12, qword ptr [rbp - 96]
	xor eax, eax
.L19122c:
	cmp rax, 3
	je .L191249
	vmovss xmm1, dword ptr [rcx + 4*rax]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rax - 72]
	vmovss dword ptr [rbp + 4*rax - 108], xmm1
	inc rax
	jmp .L19122c
.L191249:
	mov rdi, qword ptr [rbp - 88]
	mov r8, qword ptr [rbp - 56]
	lea rsi, [rbp - 72]
	lea rdx, [rbp - 108]
	mov ecx, r14d
	vmovss dword ptr [rbp - 44], xmm0
	call draw_beam_between_points
	mov r14, qword ptr [rbp - 128]
	mov r8, qword ptr [rbp - 56]
	cmp dword ptr [r14], 0
	je .L1912bc
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm1, dword ptr [rbp - 44]
	mov edi, r12d
	add r14, 20
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0xc7,0xf5,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x08,0xf6,0x0a,0x00
.endif
	vmovss dword ptr [rbp - 44], xmm1
	call get_flicker_factor
	vmovaps xmm1, xmm0
	vmovss xmm0, dword ptr [rbp - 44]
	mov rdi, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 56]
	lea rsi, [rbp - 108]
	mov rdx, r14
	call draw_beam_impact
	mov r8, qword ptr [rbp - 56]
.L1912bc:
	vmovss xmm8, dword ptr [rip + int_240af0]
	inc r12
	add rbx, 32
	jmp .L1910b9
.L1912d0:
	vmovss xmm0, dword ptr [rbp - 76]
	mov r12, qword ptr [rbp - 88]
	cmp eax, 2
	jne .L19130b
	vmulss xmm0, xmm0, dword ptr [rip + portal_effect_vertical_offset]
	lea rsi, [rbp - 72]
	lea rdx, [rbp - 152]
	mov rdi, r12
	mov rcx, r8
	and qword ptr [rsi], 0
	vmovss dword ptr [rsi + 8], xmm0
	call draw_glow_line_layers
	mov eax, dword ptr [rip + portal_effect_line_style]
.L19130b:
	test eax, eax
	je .L19146a
	cmp dword ptr [rip + is_glow_line_override_on], 0
	je .L19146a
	vmovss xmm0, dword ptr [rip + portal_effect_animation_phase]
	xor eax, eax
	lea rcx, [rip + portal_effect_color_choice]
	vmovss dword ptr [rbp - 96], xmm0
	vmovss xmm0, dword ptr [rip + int_240070]
.L19133e:
	cmp rax, 3
	je .L191365
	vmovss xmm1, dword ptr [rcx + 4*rax + 116]
	vsubss xmm1, xmm1, dword ptr [r15 + 4*rax]
	vfmadd231ss xmm1, xmm0, dword ptr [rcx + 4*rax + 128]
	vmovss dword ptr [rbp + 4*rax - 72], xmm1
	inc rax
	jmp .L19133e
.L191365:
	lea rbx, [rbp - 108]
	lea r14, [rbp - 140]
	lea rdi, [rip + data_2f5148]
	mov rsi, rbx
	mov rdx, r14
	call build_perpendicular_axes
	xor eax, eax
	cmp dword ptr [r12 + 16], 0
	lea rcx, [rip + portals_data_243de0]
	vmovss xmm0, dword ptr [rip + int_23ff68]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	mov r13, qword ptr [rbp - 56]
	lea rsi, [rbp - 72]
	mov rdi, r12
	mov rdx, rbx
	mov r8, r13
	sete al
	vmovss xmm1, dword ptr [rcx + 4*rax]
	mov rcx, r14
	call draw_glow_ring
	cmp dword ptr [r12 + 16], 0
	jne .L19146a
	vmovss xmm0, dword ptr [rip + int_23fd1c]
	vmovss xmm2, dword ptr [rbp - 96]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	lea rbx, [rbp - 72]
	lea r14, [rbp - 108]
	lea r15, [rbp - 140]
	mov rdi, r12
	mov r8, r13
	mov rsi, rbx
	mov rdx, r14
	mov rcx, r15
	vmulss xmm1, xmm2, xmm0
	vroundss xmm1, xmm1, xmm1, 9
	vfmsub231ss xmm1, xmm2, xmm0
	vmulss xmm2, xmm1, dword ptr [rip + int_24099c]
	vmovss xmm0, dword ptr [rip + int_23ffe8]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x3f,0xeb,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x84,0xeb,0x0a,0x00
.endif
	vsubss xmm1, xmm3, xmm1
	vmulss xmm1, xmm2, xmm1
	vmulss xmm2, xmm1, dword ptr [rip + int_24033c]
	vmovss xmm1, dword ptr [rip + int_2400cc]
	call draw_glow_ring
	vmovss xmm0, dword ptr [rip + int_240680]
	vmovss xmm1, dword ptr [rip + int_240234]
	mov rdi, r12
	mov rsi, rbx
	mov rdx, r14
	mov rcx, r15
	mov r8, r13
	call draw_glow_disc
.L19146a:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_portal_geometry, . - draw_portal_geometry
.endif

// Restores the saved transparency of one of two entities.
.ifndef FROM_C_restore_entity_alpha
	.section .text.restore_entity_alpha,"ax",@progbits
	.globl restore_entity_alpha
	.type restore_entity_alpha,@function
restore_entity_alpha:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov eax, edi
	lea rbx, [rip + portals_data_2f4e20]
	imul rax, rax, 24
	add rbx, rax
	mov rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L192529
	push 2
	pop rdx
	mov edi, NATIVE_GET_ENTITY_PROOFS
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	cmp al, -1
	jne .L192529
	movsxd rcx, dword ptr [rbx + 16]
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_PROOFS
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L192529:
	and dword ptr [rbx + 20], 0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size restore_entity_alpha, . - restore_entity_alpha
.endif

// Finds the outline of a portal on the screen and draws what is seen through it.
.ifndef FROM_C_draw_portal_view
	.section .text.draw_portal_view,"ax",@progbits
	.globl draw_portal_view
	.type draw_portal_view,@function
draw_portal_view:
.if GAME_VERSION == 1002
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1016
	mov ecx, dword ptr [GAME_EAB6FEC]
	vmovss xmm0, dword ptr [rdi + 1744]
	mov r15, rdx
	mov r12, qword ptr [rip + long_2f61a8]
	mov edx, dword ptr [rip + portal_override_mode]
	xor eax, eax
	cmp edx, 3
	jl .L1a9113
	mov r13d, esi
	cmp esi, 3
	jg .L1a9113
	and ecx, 1
	lea rdx, [rip + data_2cd650]
	imul rcx, rcx, 376
	mov qword ptr [rbp - 80], rdx
	cmp dword ptr [rcx + rdx + 368], 0
	je .L1a9113
	test r12, r12
	je .L1a9113
	vmulss xmm0, xmm0, dword ptr [rip + int_24092c]
	add qword ptr [rbp - 80], rcx
	mov r14d, 204922240
	mov qword ptr [rbp - 88], rdi
	vmovss dword ptr [rbp - 44], xmm0
.L1a8a6d:
	cmp r14, 204922256
	je .L1a8a9b
	mov rbx, qword ptr [r14]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1a8a8b
	mov rax, qword ptr [rbx + 8]
	jmp .L1a8a8d
.L1a8a8b:
	xor eax, eax
.L1a8a8d:
	mov qword ptr [rbp + r14 - 204922384], rax
	add r14, 8
	jmp .L1a8a6d
.L1a8a9b:
	mov qword ptr [r15], r12
	mov dword ptr [r15 + 28], 1065353216
	mov dword ptr [r15 + 12], 16
	test r13d, r13d
	je .L1a8ae5
	movsxd rcx, dword ptr [rip + portals_int_2f61a0]
	test rcx, rcx
	setns dl
	cmp r13d, 2
	setge al
	and al, dl
	cmp al, 1
	jne .L1a8b08
	imul rax, rcx, 116
	lea rdx, [rip + portals_data_2f6080]
	cmp dword ptr [rax + rdx + 4], 0
	mov dl, 1
	setne sil
	jmp .L1a8b0a
.L1a8ae5:
	mov rdi, qword ptr [rbp - 88]
	lea rsi, [rip + data_2f6168]
	call copy_viewport_camera_matrix
	or dword ptr [rip + portals_int_2f61a0], -1
	and dword ptr [rip + portals_int_2f61a4], 0
	push -1
	pop rcx
	xor edx, edx
.L1a8b08:
	xor esi, esi
.L1a8b0a:
	movzx eax, sil
	mov qword ptr [rbp - 96], r15
	and eax, 1
	cmp r13d, 2
	sete dil
	test r13d, r13d
	je .L1a8b91
	and dil, sil
	jne .L1a8b91
	cmp r13d, 1
	je .L1a8b3f
	cmp r13d, 3
	jne .L1a8e21
	test al, al
	je .L1a8e21
.L1a8b3f:
	mov rdx, qword ptr [204522984]
	mov qword ptr [r15 + 32], rdx
	mov edx, dword ptr [rip + portals_int_2f61a4]
	test edx, edx
	je .L1a90e2
	and ecx, 1
	lea rdi, [rip + portals_data_2f6080]
	mov esi, dword ptr [GAME_EB99614]
	imul rcx, rcx, 116
	mov ecx, dword ptr [rcx + rdi]
	lea rdi, [rip + portals_data_2f22b0]
	and ecx, 1
	xor ecx, eax
	mov dword ptr [rdi + 4*rcx], esi
	inc dword ptr [rip + portals_int_2cd62c]
	mov dword ptr [rip + portals_int_2cd634], edx
	jmp .L1a90e2
.L1a8b91:
	mov rcx, qword ptr [rbp - 80]
	mov qword ptr [rbp - 64], r12
	cmp dword ptr [rcx + 372], 0
	je .L1a90e2
	mov rcx, qword ptr [rbp - 136]
	cmp qword ptr [rbp - 144], rcx
	je .L1a90e2
	mov rdx, qword ptr [204522048]
	xor esi, esi
	lea r13, [rip + data_2f6168]
	mov rdi, r13
	mov qword ptr [rbp - 160], rdx
	mov rdx, qword ptr [204522984]
	mov rbx, qword ptr [rbp - 80]
	vmovups ymm0, ymmword ptr [rbx + 196]
	cmp rdx, rcx
	lea rdx, [rip + portals_data_2f6080]
	vmovups ymm1, ymmword ptr [rbx + 228]
	vmovups ymm2, ymmword ptr [rbx + 260]
	vmovups ymm3, ymmword ptr [rbx + 280]
	sete sil
	imul rcx, rsi, 116
	mov dword ptr [rip + portals_int_2f61a0], esi
	lea r15, [rdx + rcx]
	vmovups ymmword ptr [rcx + rdx], ymm0
	vmovups ymmword ptr [rcx + rdx + 84], ymm3
	vmovups ymmword ptr [rcx + rdx + 64], ymm2
	vmovups ymmword ptr [rcx + rdx + 32], ymm1
	xor eax, dword ptr [rcx + rdx]
	lea rdx, [rbp - 1056]
	cdqe
	imul rsi, rax, 92
	add rsi, rbx
	mov qword ptr [rbp - 152], rsi
	vzeroupper
	call clip_portal_outline_to_screen
	mov ecx, eax
	add rbx, 312
	vxorps xmm0, xmm0, xmm0
	xor r14d, r14d
	mov dword ptr [rbp - 116], eax
	sar ecx, 31
	mov qword ptr [rbp - 80], rbx
	lea rbx, [rbp - 236]
	andn r12d, ecx, eax
.L1a8c7c:
	cmp r14, r12
	je .L1a8d40
	imul rax, r14, 12
	vmovss dword ptr [rbp - 52], xmm0
	mov rdi, r13
	mov rsi, rbx
	vmovss xmm0, dword ptr [rbp + rax - 1056]
	vmovss xmm1, dword ptr [rbp + rax - 1052]
	vmovss dword ptr [rbp - 104], xmm0
	vmovss dword ptr [rbp - 48], xmm1
	call get_ray_from_screen_point
	vmovss xmm1, dword ptr [rip + int_2402c8]
	xor eax, eax
.L1a8cbf:
	cmp rax, 3
	je .L1a8ce3
	vmovss xmm0, dword ptr [rbp + 4*rax - 236]
	vfmadd213ss xmm0, xmm1, dword ptr [r13 + 4*rax + 36]
	vmovss dword ptr [rbp + 4*rax - 236], xmm0
	inc rax
	jmp .L1a8cbf
.L1a8ce3:
	mov rdi, qword ptr [rbp - 80]
	mov rsi, rbx
	lea rdx, [rbp - 128]
	call project_point_to_screen
	test eax, eax
	je .L1a8d33
	vmovss xmm1, dword ptr [rbp - 124]
	vmovss xmm0, dword ptr [rbp - 128]
	vsubss xmm1, xmm1, dword ptr [rbp - 48]
	vsubss xmm0, xmm0, dword ptr [rbp - 104]
	vmulss xmm1, xmm1, dword ptr [rip + portals_int_23fdf8]
	vmulss xmm0, xmm0, dword ptr [rip + portals_int_240648]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	vmovss xmm1, dword ptr [rbp - 52]
	vmaxss xmm0, xmm0, xmm1
	jmp .L1a8d38
.L1a8d33:
	vmovss xmm0, dword ptr [rbp - 52]
.L1a8d38:
	inc r14
	jmp .L1a8c7c
.L1a8d40:
	vmovss dword ptr [rip + portals_int_2cd990], xmm0
	vucomiss xmm0, dword ptr [rip + portals_int_2cd994]
	ja .L1a8d5a
	vmovss xmm0, dword ptr [rip + portals_int_2cd994]
.L1a8d5a:
	vmovss dword ptr [rip + portals_int_2cd994], xmm0
	lea rsi, [rbp - 1056]
	mov rax, qword ptr [rbp - 88]
	vmovss xmm0, dword ptr [rax + 1800]
	vmovss dword ptr [rip + portals_int_2cd9a0], xmm0
	vmovss xmm0, dword ptr [rax + 1804]
	vmovss dword ptr [rip + portals_int_2cd9a4], xmm0
	vmovss xmm0, dword ptr [rbp - 44]
	mov r14, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 152]
	mov edx, dword ptr [rbp - 116]
	mov rcx, r14
	call draw_filled_polygon
	mov ecx, eax
	mov dword ptr [rip + portals_int_2f61a4], eax
	mov rbx, qword ptr [rbp - 96]
	sar ecx, 31
	andn eax, ecx, eax
	xor ecx, ecx
	imul rax, rax, 24
.L1a8dc2:
	cmp rax, rcx
	je .L1a8e01
	vmovss xmm0, dword ptr [r15 + 100]
	vmovss xmm1, dword ptr [r14 + rcx + 16]
	vmovss xmm2, dword ptr [r14 + rcx + 20]
	vfmadd213ss xmm1, xmm0, dword ptr [r15 + 108]
	vmovss dword ptr [r14 + rcx + 16], xmm1
	vmovss xmm0, dword ptr [r15 + 104]
	vfmadd213ss xmm0, xmm2, dword ptr [r15 + 112]
	vmovss dword ptr [r14 + rcx + 20], xmm0
	add rcx, 24
	jmp .L1a8dc2
.L1a8e01:
	mov r14, qword ptr [rbp - 160]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L1a90c2
	mov rax, qword ptr [r14 + 8]
	jmp .L1a90c4
.L1a8e21:
	xor eax, eax
	cmp r13d, 3
	je .L1a9113
	test dl, dl
	je .L1a9125
	movsxd rdx, ecx
	xor ecx, 1
	mov qword ptr [rbp - 64], r12
	lea r13, [rip + portals_data_2f6080]
	and dword ptr [rip + portals_int_2f61a4], 0
	movsxd rax, ecx
	imul rcx, rdx, 116
	imul r12, rax, 116
	lea rax, [r13 + r12]
	mov qword ptr [rbp - 88], rax
	mov eax, dword ptr [rax]
	cmp eax, dword ptr [rcx + r13]
	je .L1a90e2
	and eax, 1
	imul rbx, rax, 92
	add rbx, qword ptr [rbp - 80]
	cmp byte ptr [rbx + 84], 0
	je .L1a90e2
	xor eax, 1
	mov rcx, qword ptr [rbp - 80]
	imul rax, rax, 92
	add rcx, rax
	cmp byte ptr [rcx + 84], 0
	je .L1a90e2
	imul eax, dword ptr [rcx + 88], 65537
	mov r14, rcx
	lea rcx, [r13 + r12]
	add eax, dword ptr [rbx + 88]
	cmp dword ptr [rcx + 8], eax
	jne .L1a90e2
	lea rdi, [rip + data_2f6168]
	lea rdx, [rbp - 1056]
	mov rsi, rbx
	call clip_portal_outline_to_screen
	mov dword ptr [rip + portals_int_2f61a4], eax
	test eax, eax
	je .L1a90e2
	lea rdx, [rip + data_2f6168]
	lea rcx, [rbp - 236]
	mov rdi, rbx
	mov rsi, r14
	mov r15d, eax
	call transform_matrix_through_portal
	vmovss xmm0, dword ptr [rbp - 44]
	mov rcx, qword ptr [rbp - 64]
	lea rsi, [rbp - 1056]
	mov rdi, rbx
	mov edx, r15d
	call draw_filled_polygon
	lea rdx, [r13 + r12]
	vbroadcastss xmm1, dword ptr [rip + int_240138]
	mov ecx, eax
	mov dword ptr [rip + portals_int_2f61a4], eax
	lea rbx, [r12 + r13 + 108]
	xor r13d, r13d
	vmovsd xmm0, qword ptr [rdx + 92]
	lea rax, [rdx + 12]
	mov dword ptr [rbp - 44], ecx
	mov qword ptr [rbp - 104], rax
	lea rax, [rbp - 236]
	vcvtdq2ps xmm0, xmm0
	vmulps xmm0, xmm0, xmm1
	vdivps xmm0, xmm0, xmmword ptr [rip + portals_block_240e60]
	vaddps xmm0, xmm0, xmm1
	vaddps xmm0, xmm0, xmmword ptr [rip + portals_block_240d90]
	vmovss xmm1, dword ptr [rax + 44]
	mov eax, ecx
	sar eax, 31
	andn r15d, eax, ecx
	mov rax, qword ptr [rbp - 64]
	lea r12, [rax + 16]
	vmovss dword ptr [rbp - 48], xmm1
	vmovlps qword ptr [rbp - 168], xmm0
.L1a8f85:
	cmp r13, r15
	je .L1a912e
	vmovss xmm0, dword ptr [rip + int_2408d0]
	cmp byte ptr [r14 + 85], 0
	jne .L1a8fa9
	vmovss xmm0, dword ptr [r14 + 8]
	vsubss xmm0, xmm0, dword ptr [r14 + 52]
.L1a8fa9:
	imul rax, r13, 24
	mov rcx, qword ptr [rbp - 64]
	vmovss dword ptr [rbp - 52], xmm0
	lea rdi, [rbp - 236]
	lea rsi, [rbp - 128]
	vmovsd xmm0, qword ptr [rcx + rax + 16]
	vmovshdup xmm1, xmm0
	vmovaps xmmword ptr [rbp - 80], xmm0
	call get_ray_from_screen_point
	vmovss xmm1, dword ptr [rbp - 120]
	vmovss xmm0, dword ptr [rip + portals_int_2404c8]
	vmovss xmm2, dword ptr [rip + int_23ff6c]
	vmovss xmm3, dword ptr [rbp - 52]
	vucomiss xmm0, xmm1
	vmovaps xmm0, xmm2
	jbe .L1a901f
	vmovss xmm0, dword ptr [rbp - 48]
	vucomiss xmm0, xmm3
	vmovaps xmm0, xmm2
	jbe .L1a901f
	vsubss xmm0, xmm3, dword ptr [rbp - 48]
	vdivss xmm1, xmm0, xmm1
	vmovaps xmm0, xmm2
	vucomiss xmm2, xmm1
	jbe .L1a901f
	vmovaps xmm0, xmm1
.L1a901f:
	xor eax, eax
.L1a9021:
	cmp rax, 3
	je .L1a9045
	vmovss xmm1, dword ptr [rbp + 4*rax - 128]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rax - 200]
	vmovss dword ptr [rbp + 4*rax - 180], xmm1
	inc rax
	jmp .L1a9021
.L1a9045:
	mov rdi, qword ptr [rbp - 104]
	lea rsi, [rbp - 180]
	lea rdx, [rbp - 112]
	call project_point_to_screen
	test eax, eax
	jne .L1a9067
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovlps qword ptr [rbp - 112], xmm0
.L1a9067:
	vmovss xmm3, dword ptr [rip + int_23fd10]
	xor eax, eax
.L1a9071:
	cmp rax, 2
	je .L1a90b6
	vmovss xmm0, dword ptr [rbp + 4*rax - 112]
	vmovss xmm1, dword ptr [rbx + 4*rax - 8]
	vfmadd213ss xmm1, xmm0, dword ptr [rbx + 4*rax]
	vmovss xmm0, dword ptr [rbp + 4*rax - 168]
	vsubss xmm2, xmm3, xmm0
	vmovss dword ptr [rbp + 4*rax - 112], xmm1
	vminss xmm2, xmm2, xmm1
	vcmpltss xmm1, xmm1, xmm0
	vblendvps xmm0, xmm2, xmm0, xmm1
	vmovss dword ptr [r12 + 4*rax], xmm0
	inc rax
	jmp .L1a9071
.L1a90b6:
	inc r13
	add r12, 24
	jmp .L1a8f85
.L1a90c2:
	xor eax, eax
.L1a90c4:
	mov qword ptr [rbx + 32], rax
	mov dword ptr [rbx + 12], 32
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vdivss xmm0, xmm0, dword ptr [r15 + 100]
	vmovss dword ptr [rbx + 28], xmm0
.L1a90e2:
	mov rbx, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbx + 32]
	call is_valid_pointer
	test eax, eax
	je .L1a90f9
	mov eax, dword ptr [rip + portals_int_2f61a4]
.L1a90f9:
	mov dword ptr [rbx + 8], eax
	mov eax, dword ptr [rip + portals_int_2f6194]
	mov dword ptr [rbx + 24], eax
	mov rax, qword ptr [rip + long_2f618c]
	mov qword ptr [rbx + 16], rax
	push 1
	pop rax
.L1a9113:
	add rsp, 1016
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1a9125:
	and dword ptr [rip + portals_int_2f61a4], 0
	jmp .L1a90e2
.L1a912e:
	movsxd rax, dword ptr [rip + portals_int_2f61a0]
	mov rcx, qword ptr [rbp - 96]
	xor rax, 1
	cmp dword ptr [rbp - 44], 0
	mov rax, qword ptr [rbp + 8*rax - 144]
	mov qword ptr [rcx + 32], rax
	je .L1a90e2
	mov eax, dword ptr [GAME_EB99614]
	mov rcx, qword ptr [rbp - 88]
	lea rdx, [rip + portals_data_2f22b0]
	mov ecx, dword ptr [rcx]
	and ecx, 1
	mov dword ptr [rdx + 4*rcx], eax
	inc dword ptr [rip + portals_int_2cd63c]
	jmp .L1a90e2
.else
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1016
	mov ecx, dword ptr [GAME_EAB6FEC]
	vmovss xmm0, dword ptr [rdi + 1744]
	mov r15, rdx
	mov r12, qword ptr [rip + data_2f61a8_v3]
	mov edx, dword ptr [rip + portal_override_mode]
	xor eax, eax
	cmp edx, 3
	jl .Lv3_1a9560
	mov r13d, esi
	cmp esi, 3
	jg .Lv3_1a9560
	and ecx, 1
	lea rdx, [rip + data_2cd650]
	imul rcx, rcx, 376
	mov qword ptr [rbp - 80], rdx
	cmp dword ptr [rcx + rdx + 368], 0
	je .Lv3_1a9560
	test r12, r12
	je .Lv3_1a9560
	vmulss xmm0, xmm0, dword ptr [rip + int_24092c]
	add qword ptr [rbp - 80], rcx
	mov r14d, 204254208
	mov qword ptr [rbp - 88], rdi
	vmovss dword ptr [rbp - 44], xmm0
.Lv3_1a8ea4:
	cmp r14, 204254224
	je .Lv3_1a8ed2
	mov rbx, qword ptr [r14]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Lv3_1a8ec2
	mov rax, qword ptr [rbx + 8]
	jmp .Lv3_1a8ec4
.Lv3_1a8ec2:
	xor eax, eax
.Lv3_1a8ec4:
	mov qword ptr [rbp + r14 - 204254352], rax
	add r14, 8
	jmp .Lv3_1a8ea4
.Lv3_1a8ed2:
	mov qword ptr [r15], r12
	mov dword ptr [r15 + 28], 1065353216
	mov dword ptr [r15 + 12], 16
	test r13d, r13d
	je .Lv3_1a8f1c
	movsxd rcx, dword ptr [rip + data_2f61a0_v3]
	test rcx, rcx
	setns dl
	cmp r13d, 2
	setge al
	and al, dl
	cmp al, 1
	jne .Lv3_1a8f3f
	imul rax, rcx, 116
	lea rdx, [rip + data_2f6080_v3]
	cmp dword ptr [rax + rdx + 4], 0
	mov dl, 1
	setne sil
	jmp .Lv3_1a8f41
.Lv3_1a8f1c:
	mov rdi, qword ptr [rbp - 88]
	lea rsi, [rip + data_2f6168]
	call copy_viewport_camera_matrix
	or dword ptr [rip + data_2f61a0_v3], -1
	and dword ptr [rip + data_2f61a4_v3], 0
	push -1
	pop rcx
	xor edx, edx
.Lv3_1a8f3f:
	xor esi, esi
.Lv3_1a8f41:
	movzx eax, sil
	mov qword ptr [rbp - 96], r15
	and eax, 1
	cmp r13d, 2
	sete dil
	test r13d, r13d
	je .Lv3_1a8fc8
	and dil, sil
	jne .Lv3_1a8fc8
	cmp r13d, 1
	je .Lv3_1a8f76
	cmp r13d, 3
	jne .Lv3_1a9258
	test al, al
	je .Lv3_1a9258
.Lv3_1a8f76:
	mov rdx, qword ptr [203854952]
	mov qword ptr [r15 + 32], rdx
	mov edx, dword ptr [rip + data_2f61a4_v3]
	test edx, edx
	je .Lv3_1a952f
	and ecx, 1
	lea rdi, [rip + data_2f6080_v3]
	mov esi, dword ptr [GAME_EB99614]
	imul rcx, rcx, 116
	mov ecx, dword ptr [rcx + rdi]
	lea rdi, [rip + portals_data_2f22b0]
	and ecx, 1
	xor ecx, eax
	mov dword ptr [rdi + 4*rcx], esi
	inc dword ptr [rip + data_2cd62c_v3]
	mov dword ptr [rip + data_2cd634_v3], edx
	jmp .Lv3_1a952f
.Lv3_1a8fc8:
	mov rcx, qword ptr [rbp - 80]
	mov qword ptr [rbp - 64], r12
	cmp dword ptr [rcx + 372], 0
	je .Lv3_1a952f
	mov rcx, qword ptr [rbp - 136]
	cmp qword ptr [rbp - 144], rcx
	je .Lv3_1a952f
	mov rdx, qword ptr [203854016]
	xor esi, esi
	lea r13, [rip + data_2f6168]
	mov rdi, r13
	mov qword ptr [rbp - 160], rdx
	mov rdx, qword ptr [203854952]
	mov rbx, qword ptr [rbp - 80]
	vmovups ymm0, ymmword ptr [rbx + 196]
	cmp rdx, rcx
	lea rdx, [rip + data_2f6080_v3]
	vmovups ymm1, ymmword ptr [rbx + 228]
	vmovups ymm2, ymmword ptr [rbx + 260]
	vmovups ymm3, ymmword ptr [rbx + 280]
	sete sil
	imul rcx, rsi, 116
	mov dword ptr [rip + data_2f61a0_v3], esi
	lea r15, [rdx + rcx]
	vmovups ymmword ptr [rcx + rdx], ymm0
	vmovups ymmword ptr [rcx + rdx + 84], ymm3
	vmovups ymmword ptr [rcx + rdx + 64], ymm2
	vmovups ymmword ptr [rcx + rdx + 32], ymm1
	xor eax, dword ptr [rcx + rdx]
	lea rdx, [rbp - 1056]
	cdqe
	imul rsi, rax, 92
	add rsi, rbx
	mov qword ptr [rbp - 152], rsi
	vzeroupper
	call clip_portal_outline_to_screen
	mov ecx, eax
	add rbx, 312
	vxorps xmm0, xmm0, xmm0
	xor r14d, r14d
	mov dword ptr [rbp - 116], eax
	sar ecx, 31
	mov qword ptr [rbp - 80], rbx
	lea rbx, [rbp - 236]
	andn r12d, ecx, eax
.Lv3_1a90b3:
	cmp r14, r12
	je .Lv3_1a9177
	imul rax, r14, 12
	vmovss dword ptr [rbp - 52], xmm0
	mov rdi, r13
	mov rsi, rbx
	vmovss xmm0, dword ptr [rbp + rax - 1056]
	vmovss xmm1, dword ptr [rbp + rax - 1052]
	vmovss dword ptr [rbp - 104], xmm0
	vmovss dword ptr [rbp - 48], xmm1
	call get_ray_from_screen_point
	vmovss xmm1, dword ptr [rip + int_2402c8]
	xor eax, eax
.Lv3_1a90f6:
	cmp rax, 3
	je .Lv3_1a911a
	vmovss xmm0, dword ptr [rbp + 4*rax - 236]
	vfmadd213ss xmm0, xmm1, dword ptr [r13 + 4*rax + 36]
	vmovss dword ptr [rbp + 4*rax - 236], xmm0
	inc rax
	jmp .Lv3_1a90f6
.Lv3_1a911a:
	mov rdi, qword ptr [rbp - 80]
	mov rsi, rbx
	lea rdx, [rbp - 128]
	call project_point_to_screen
	test eax, eax
	je .Lv3_1a916a
	vmovss xmm0, dword ptr [rbp - 128]
	vmovss xmm1, dword ptr [rbp - 124]
	vsubss xmm0, xmm0, dword ptr [rbp - 104]
	vmulss xmm0, xmm0, dword ptr [rip + data_2c9030_v3]
	vsubss xmm1, xmm1, dword ptr [rbp - 48]
	vmulss xmm1, xmm1, dword ptr [rip + data_2c9034_v3]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	vmovss xmm1, dword ptr [rbp - 52]
	vmaxss xmm0, xmm0, xmm1
	jmp .Lv3_1a916f
.Lv3_1a916a:
	vmovss xmm0, dword ptr [rbp - 52]
.Lv3_1a916f:
	inc r14
	jmp .Lv3_1a90b3
.Lv3_1a9177:
	vmovss dword ptr [rip + data_2cd990_v3], xmm0
	vucomiss xmm0, dword ptr [rip + data_2cd994_v3]
	ja .Lv3_1a9191
	vmovss xmm0, dword ptr [rip + data_2cd994_v3]
.Lv3_1a9191:
	vmovss dword ptr [rip + data_2cd994_v3], xmm0
	lea rsi, [rbp - 1056]
	mov rax, qword ptr [rbp - 88]
	vmovss xmm0, dword ptr [rax + 1800]
	vmovss dword ptr [rip + data_2cd9a0_v3], xmm0
	vmovss xmm0, dword ptr [rax + 1804]
	vmovss dword ptr [rip + data_2cd9a4_v3], xmm0
	vmovss xmm0, dword ptr [rbp - 44]
	mov r14, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 152]
	mov edx, dword ptr [rbp - 116]
	mov rcx, r14
	call draw_filled_polygon
	mov ecx, eax
	mov dword ptr [rip + data_2f61a4_v3], eax
	mov rbx, qword ptr [rbp - 96]
	sar ecx, 31
	andn eax, ecx, eax
	xor ecx, ecx
	imul rax, rax, 24
.Lv3_1a91f9:
	cmp rax, rcx
	je .Lv3_1a9238
	vmovss xmm0, dword ptr [r15 + 100]
	vmovss xmm1, dword ptr [r14 + rcx + 16]
	vmovss xmm2, dword ptr [r14 + rcx + 20]
	vfmadd213ss xmm1, xmm0, dword ptr [r15 + 108]
	vmovss dword ptr [r14 + rcx + 16], xmm1
	vmovss xmm0, dword ptr [r15 + 104]
	vfmadd213ss xmm0, xmm2, dword ptr [r15 + 112]
	vmovss dword ptr [r14 + rcx + 20], xmm0
	add rcx, 24
	jmp .Lv3_1a91f9
.Lv3_1a9238:
	mov r14, qword ptr [rbp - 160]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lv3_1a9507
	mov rax, qword ptr [r14 + 8]
	jmp .Lv3_1a9509
.Lv3_1a9258:
	xor eax, eax
	cmp r13d, 3
	je .Lv3_1a9560
	test dl, dl
	je .Lv3_1a9572
	movsxd rdx, ecx
	xor ecx, 1
	mov qword ptr [rbp - 64], r12
	lea r13, [rip + data_2f6080_v3]
	and dword ptr [rip + data_2f61a4_v3], 0
	movsxd rax, ecx
	imul rcx, rdx, 116
	imul r12, rax, 116
	lea rax, [r13 + r12]
	mov qword ptr [rbp - 88], rax
	mov eax, dword ptr [rax]
	cmp eax, dword ptr [rcx + r13]
	je .Lv3_1a952f
	and eax, 1
	imul rbx, rax, 92
	add rbx, qword ptr [rbp - 80]
	cmp byte ptr [rbx + 84], 0
	je .Lv3_1a952f
	xor eax, 1
	mov rcx, qword ptr [rbp - 80]
	imul rax, rax, 92
	add rcx, rax
	cmp byte ptr [rcx + 84], 0
	je .Lv3_1a952f
	imul eax, dword ptr [rcx + 88], 65537
	mov r14, rcx
	lea rcx, [r13 + r12]
	add eax, dword ptr [rbx + 88]
	cmp dword ptr [rcx + 8], eax
	jne .Lv3_1a952f
	lea rdi, [rip + data_2f6168]
	lea rdx, [rbp - 1056]
	mov rsi, rbx
	call clip_portal_outline_to_screen
	mov dword ptr [rip + data_2f61a4_v3], eax
	test eax, eax
	je .Lv3_1a952f
	lea rdx, [rip + data_2f6168]
	lea rcx, [rbp - 236]
	mov rdi, rbx
	mov rsi, r14
	mov r15d, eax
	call transform_matrix_through_portal
	vmovss xmm0, dword ptr [rbp - 44]
	mov rcx, qword ptr [rbp - 64]
	lea rsi, [rbp - 1056]
	mov rdi, rbx
	mov edx, r15d
	call draw_filled_polygon
	mov dword ptr [rip + data_2f61a4_v3], eax
	mov ecx, eax
	lea rax, [r13 + r12]
	vbroadcastss xmm2, dword ptr [rip + int_240138]
	lea rbx, [r12 + r13 + 108]
	xor r13d, r13d
	vmovss xmm0, dword ptr [rip + data_2c9030_v3]
	.byte 0xc4,0xe3,0x79,0x21,0x05,0xbd,0xfc,0x11,0x00,0x10
	vmovsd xmm1, qword ptr [rax + 92]
	add rax, 12
	mov dword ptr [rbp - 44], ecx
	mov qword ptr [rbp - 104], rax
	lea rax, [rbp - 236]
	vcvtdq2ps xmm1, xmm1
	vmulps xmm1, xmm1, xmm2
	vdivps xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rax + 44]
	mov eax, ecx
	sar eax, 31
	andn r15d, eax, ecx
	mov rax, qword ptr [rbp - 64]
	lea r12, [rax + 16]
	vmovss dword ptr [rbp - 48], xmm1
	vsubps xmm0, xmm2, xmm0
	vaddps xmm0, xmm0, xmmword ptr [rip + data_241200_v3]
	vmovlps qword ptr [rbp - 168], xmm0
.Lv3_1a93ca:
	cmp r13, r15
	je .Lv3_1a957b
	vmovss xmm0, dword ptr [rip + int_2408d0]
	cmp byte ptr [r14 + 85], 0
	jne .Lv3_1a93ee
	vmovss xmm0, dword ptr [r14 + 8]
	vsubss xmm0, xmm0, dword ptr [r14 + 52]
.Lv3_1a93ee:
	imul rax, r13, 24
	mov rcx, qword ptr [rbp - 64]
	vmovss dword ptr [rbp - 52], xmm0
	lea rdi, [rbp - 236]
	lea rsi, [rbp - 128]
	vmovsd xmm0, qword ptr [rcx + rax + 16]
	vmovshdup xmm1, xmm0
	vmovaps xmmword ptr [rbp - 80], xmm0
	call get_ray_from_screen_point
	vmovss xmm1, dword ptr [rbp - 120]
	vmovss xmm0, dword ptr [rip + data_240944_v3]
	vmovss xmm2, dword ptr [rip + int_23ff6c]
	vmovss xmm3, dword ptr [rbp - 52]
	vucomiss xmm0, xmm1
	vmovaps xmm0, xmm2
	jbe .Lv3_1a9464
	vmovss xmm0, dword ptr [rbp - 48]
	vucomiss xmm0, xmm3
	vmovaps xmm0, xmm2
	jbe .Lv3_1a9464
	vsubss xmm0, xmm3, dword ptr [rbp - 48]
	vdivss xmm1, xmm0, xmm1
	vmovaps xmm0, xmm2
	vucomiss xmm2, xmm1
	jbe .Lv3_1a9464
	vmovaps xmm0, xmm1
.Lv3_1a9464:
	xor eax, eax
.Lv3_1a9466:
	cmp rax, 3
	je .Lv3_1a948a
	vmovss xmm1, dword ptr [rbp + 4*rax - 128]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rax - 200]
	vmovss dword ptr [rbp + 4*rax - 180], xmm1
	inc rax
	jmp .Lv3_1a9466
.Lv3_1a948a:
	mov rdi, qword ptr [rbp - 104]
	lea rsi, [rbp - 180]
	lea rdx, [rbp - 112]
	call project_point_to_screen
	test eax, eax
	jne .Lv3_1a94ac
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovlps qword ptr [rbp - 112], xmm0
.Lv3_1a94ac:
	vmovss xmm3, dword ptr [rip + int_23fd10]
	xor eax, eax
.Lv3_1a94b6:
	cmp rax, 2
	je .Lv3_1a94fb
	vmovss xmm0, dword ptr [rbp + 4*rax - 112]
	vmovss xmm1, dword ptr [rbx + 4*rax - 8]
	vfmadd213ss xmm1, xmm0, dword ptr [rbx + 4*rax]
	vmovss xmm0, dword ptr [rbp + 4*rax - 168]
	vsubss xmm2, xmm3, xmm0
	vmovss dword ptr [rbp + 4*rax - 112], xmm1
	vminss xmm2, xmm2, xmm1
	vcmpltss xmm1, xmm1, xmm0
	vblendvps xmm0, xmm2, xmm0, xmm1
	vmovss dword ptr [r12 + 4*rax], xmm0
	inc rax
	jmp .Lv3_1a94b6
.Lv3_1a94fb:
	inc r13
	add r12, 24
	jmp .Lv3_1a93ca
.Lv3_1a9507:
	xor eax, eax
.Lv3_1a9509:
	mov qword ptr [rbx + 32], rax
	mov dword ptr [rbx + 12], 32
	vmovss xmm0, dword ptr [rip + data_2c9038_v3]
	vdivss xmm0, xmm0, dword ptr [rip + data_2c9030_v3]
	vdivss xmm0, xmm0, dword ptr [r15 + 100]
	vmovss dword ptr [rbx + 28], xmm0
.Lv3_1a952f:
	mov rbx, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbx + 32]
	call is_valid_pointer
	test eax, eax
	je .Lv3_1a9546
	mov eax, dword ptr [rip + data_2f61a4_v3]
.Lv3_1a9546:
	mov dword ptr [rbx + 8], eax
	mov eax, dword ptr [rip + data_2f6194_v3]
	mov dword ptr [rbx + 24], eax
	mov rax, qword ptr [rip + long_2f618c]
	mov qword ptr [rbx + 16], rax
	push 1
	pop rax
.Lv3_1a9560:
	add rsp, 1016
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lv3_1a9572:
	and dword ptr [rip + data_2f61a4_v3], 0
	jmp .Lv3_1a952f
.Lv3_1a957b:
	movsxd rax, dword ptr [rip + data_2f61a0_v3]
	mov rcx, qword ptr [rbp - 96]
	xor rax, 1
	cmp dword ptr [rbp - 44], 0
	mov rax, qword ptr [rbp + 8*rax - 144]
	mov qword ptr [rcx + 32], rax
	je .Lv3_1a952f
	mov eax, dword ptr [GAME_EB99614]
	mov rcx, qword ptr [rbp - 88]
	lea rdx, [rip + portals_data_2f22b0]
	mov ecx, dword ptr [rcx]
	and ecx, 1
	mov dword ptr [rdx + 4*rcx], eax
	inc dword ptr [rip + data_2cd63c_v3]
	jmp .Lv3_1a952f
.endif
	.size draw_portal_view, . - draw_portal_view
.endif

// Only in the menu for game version 1.003.001.
.if GAME_VERSION == 1003
	.section .text.function_3b94_v3,"ax",@progbits
	.globl function_3b94_v3
	.type function_3b94_v3,@function
function_3b94_v3:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15, qword ptr [rdi]
	mov rbx, rsi
	mov rdi, r15
	call is_valid_pointer
	xor r14d, r14d
	test eax, eax
	je .Lv3_3bb9
	mov r15, qword ptr [r15 + 8]
	jmp .Lv3_3bbc
.Lv3_3bb9:
	xor r15d, r15d
.Lv3_3bbc:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Lv3_3bf7
	cmp word ptr [r15 + 56], 0
	je .Lv3_3bf7
	cmp word ptr [r15 + 58], 0
	je .Lv3_3bf7
	movzx eax, word ptr [r15 + 56]
	vcvtsi2ss xmm0, xmm15, eax
	vmovss dword ptr [rbx], xmm0
	movzx eax, word ptr [r15 + 58]
	vcvtsi2ss xmm0, xmm15, eax
	vmovss dword ptr [rbx + 4], xmm0
	push 1
	pop r14
.Lv3_3bf7:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.endif
