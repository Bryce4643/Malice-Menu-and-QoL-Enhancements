// The exact code of modhost/stb_image.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Tries each picture format to read width, height and channels.
.ifndef FROM_C_stbi__info_main
	.section .text.stbi__info_main,"ax",@progbits
	.globl stbi__info_main
	.type stbi__info_main,@function
stbi__info_main:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 344
	mov qword ptr [rbp - 112], rdx
	lea rdx, [rip + pointer_1bd4d0]
	movabs rax, GAME_FFF0ADC0
	mov qword ptr [rbp - 120], rcx
	lea r12, [rbp - 328]
	mov qword ptr [rbp - 104], rsi
	mov r13, rdi
	vmovups xmm0, xmmword ptr [rdx + rax]
	mov rcx, qword ptr [rdx + rax + 16]
	movabs rax, 549755813889
	mov qword ptr [rbp - 352], rcx
	vmovups xmmword ptr [rbp - 368], xmm0
	mov qword ptr [rbp - 344], rdi
	mov qword ptr [rbp - 336], rax
	mov dword ptr [rbp - 200], 0
	mov qword ptr [rbp - 176], r12
	mov qword ptr [rbp - 192], r12
	mov rsi, qword ptr [rdi]
	mov r14, qword ptr [rdi + 8]
	movzx r15d, byte ptr [rsi]
	test r15b, 1
	je .L127adf
	mov r15, qword ptr [rsi + 8]
	mov rsi, qword ptr [rsi + 16]
	jmp .L127ae5
.L127adf:
	shr r15d
	inc rsi
.L127ae5:
	mov rax, r15
	mov ebx, 128
	mov rdi, r12
	sub rax, r14
	cmp rax, 128
	cmovb rbx, rax
	add rsi, r14
	mov rdx, rbx
	call memcpy_import
	lea rax, [rbx + r14]
	mov qword ptr [r13 + 8], rax
	mov rax, qword ptr [r13 + 16]
	test rax, rax
	je .L127b1b
	call rax
.L127b1b:
	mov eax, dword ptr [rbp - 192]
	sub eax, dword ptr [rbp - 176]
	add dword ptr [rbp - 200], eax
	cmp r15, r14
	jne .L127b4c
	mov dword ptr [rbp - 336], 0
	lea rbx, [rbp - 327]
	mov byte ptr [rbp - 328], 0
	jmp .L127b4f
.L127b4c:
	add rbx, r12
.L127b4f:
	vxorps xmm0, xmm0, xmm0
	mov edi, 1
	mov esi, 18568
	mov qword ptr [rbp - 192], r12
	mov qword ptr [rbp - 184], rbx
	mov qword ptr [rbp - 168], rbx
	vmovups xmmword ptr [rbp - 84], xmm0
	vmovaps xmmword ptr [rbp - 96], xmm0
	call calloc
	test rax, rax
	je .L127bcf
	mov rbx, rax
	lea rax, [rbp - 384]
	mov esi, 2
	mov rdi, rbx
	mov qword ptr [rbx], rax
	call stbi__jpeg_info_raw
	test eax, eax
	je .L127bf3
	mov rax, qword ptr [rbx]
	xor ecx, ecx
	vmovsd xmm0, qword ptr [rax]
	cmp dword ptr [rax + 8], 3
	setge cl
	lea eax, [rcx + rcx + 1]
	mov dword ptr [rbp - 84], eax
.L127bbb:
	vmovaps xmmword ptr [rbp - 64], xmm0
	mov rdi, rbx
	call free
	vmovaps xmm0, xmmword ptr [rbp - 64]
	jmp .L127c48
.L127bcf:
	movabs rax, GAME_FFF0A5B6
	lea rdx, [rip + pointer_1bd4d0]
	movabs rcx, GAME_FFF0AE08
	add rax, rdx
	mov qword ptr [rdx + rcx], rax
	jmp .L127c0e
.L127bf3:
	mov rax, qword ptr [rbx]
	mov rdi, rbx
	vmovups xmm0, xmmword ptr [rax + 208]
	vmovups xmmword ptr [rax + 192], xmm0
	call free
.L127c0e:
	lea rax, [rbp - 384]
	lea rdi, [rbp - 160]
	mov esi, 2
	xor edx, edx
	mov qword ptr [rbp - 160], rax
	call stbi__parse_png_file
	mov rcx, qword ptr [rbp - 160]
	test eax, eax
	je .L127cc1
	vmovsd xmm0, qword ptr [rcx]
	mov eax, dword ptr [rcx + 8]
	mov dword ptr [rbp - 84], eax
.L127c48:
	mov rcx, qword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 120]
	mov rax, qword ptr [rbp - 112]
	test rcx, rcx
	je .L127c5d
	vmovss dword ptr [rcx], xmm0
.L127c5d:
	test rax, rax
	je .L127c68
	vextractps dword ptr [rax], xmm0, 1
.L127c68:
	mov eax, 1
	test rdx, rdx
	je .L127c77
	mov ecx, dword ptr [rbp - 84]
	mov dword ptr [rdx], ecx
.L127c77:
	mov rsi, qword ptr [rbp - 192]
	mov rcx, qword ptr [rbp - 184]
	cmp rsi, rcx
	je .L127caf
	cmp qword ptr [rbp - 368], 0
	je .L127caf
	mov rdx, qword ptr [rbp - 360]
	test rdx, rdx
	je .L127caf
	mov rdi, qword ptr [rbp - 344]
	sub esi, ecx
	mov ebx, eax
	call rdx
	mov eax, ebx
.L127caf:
	add rsp, 344
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L127cc1:
	vmovups xmm0, xmmword ptr [rcx + 208]
	mov edi, 13920
	vmovups xmmword ptr [rcx + 192], xmm0
	call malloc
	test rax, rax
	je .L127d08
	lea rdx, [rbp - 84]
	lea rdi, [rbp - 384]
	mov rsi, rax
	mov ecx, 1
	mov rbx, rax
	call stbi__gif_header
	test eax, eax
	je .L127d2c
	vmovsd xmm0, qword ptr [rbx]
	jmp .L127bbb
.L127d08:
	movabs rax, GAME_FFF0A5B6
	lea rdx, [rip + pointer_1bd4d0]
	movabs rcx, GAME_FFF0AE08
	add rax, rdx
	mov qword ptr [rdx + rcx], rax
	jmp .L127d44
.L127d2c:
	mov rdi, rbx
	call free
	vmovups xmm0, xmmword ptr [rbp - 176]
	vmovups xmmword ptr [rbp - 192], xmm0
.L127d44:
	lea rdi, [rbp - 384]
	lea rsi, [rbp - 160]
	mov dword ptr [rbp - 132], 255
	call stbi__bmp_parse_header
	test rax, rax
	je .L127da3
	mov ecx, dword ptr [rbp - 136]
	mov eax, dword ptr [rbp - 160]
	vmovsd xmm0, qword ptr [rbp - 384]
	mov edx, ecx
	xor eax, 24
	xor edx, 4278190080
	or edx, eax
	mov edx, 4
	sete al
	test ecx, ecx
	sete cl
	or cl, al
	movzx eax, cl
	sub edx, eax
	mov dword ptr [rbp - 84], edx
	jmp .L127c48
.L127da3:
	vmovups xmm0, xmmword ptr [rbp - 176]
	movabs rax, GAME_FFF0A530
	lea rdx, [rip + pointer_1bd4d0]
	movabs rcx, GAME_FFF0AE08
	add rax, rdx
	mov qword ptr [rdx + rcx], rax
	xor eax, eax
	vmovups xmmword ptr [rbp - 192], xmm0
	jmp .L127c77
	int3
	int3
	int3
	int3
	.size stbi__info_main, . - stbi__info_main
.endif

// Returns a picture's size and channels from memory.
.ifndef FROM_C_stbi_info_from_memory
	.section .text.stbi_info_from_memory,"ax",@progbits
	.globl stbi_info_from_memory
	.type stbi_info_from_memory,@function
stbi_info_from_memory:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov qword ptr [rbp - 32], rdi
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 32]
	lea rcx, [rbp - 4]
	vmovups xmmword ptr [rbp - 24], xmm0
	call stbi__info_main
	test eax, eax
	setne al
	add rsp, 32
	pop rbp
	ret
	int3
	int3
	int3
	.size stbi_info_from_memory, . - stbi_info_from_memory
.endif

// Decodes a picture held in memory.
.ifndef FROM_C_stbi_load_from_memory
	.section .text.stbi_load_from_memory,"ax",@progbits
	.globl stbi_load_from_memory
	.type stbi_load_from_memory,@function
stbi_load_from_memory:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov qword ptr [rbp - 32], rdi
	mov qword ptr [rbp - 24], 0
	mov qword ptr [rbp - 16], rcx
	lea rdi, [rbp - 32]
	lea rcx, [rbp - 4]
	mov dword ptr [rbp - 4], 0
	call stbi__load_and_postprocess_8bit
	add rsp, 32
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
	.size stbi_load_from_memory, . - stbi_load_from_memory
.endif

// Loads a picture and converts it to 8 bits per channel.
.ifndef FROM_C_stbi__load_and_postprocess_8bit
	.section .text.stbi__load_and_postprocess_8bit,"ax",@progbits
	.globl stbi__load_and_postprocess_8bit
	.type stbi__load_and_postprocess_8bit,@function
stbi__load_and_postprocess_8bit:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 264
	mov qword ptr [rbp - 56], rdx
	lea rdx, [rip + pointer_1bd4d0]
	movabs rax, GAME_FFF0ADC0
	mov qword ptr [rbp - 64], rcx
	lea r12, [rbp - 248]
	mov qword ptr [rbp - 48], rsi
	mov r13, rdi
	vmovdqu xmm0, xmmword ptr [rdx + rax]
	mov rcx, qword ptr [rdx + rax + 16]
	movabs rax, 549755813889
	mov qword ptr [rbp - 272], rcx
	vmovdqu xmmword ptr [rbp - 288], xmm0
	mov qword ptr [rbp - 264], rdi
	mov qword ptr [rbp - 256], rax
	mov dword ptr [rbp - 120], 0
	mov qword ptr [rbp - 96], r12
	mov qword ptr [rbp - 112], r12
	mov rsi, qword ptr [rdi]
	mov rbx, qword ptr [rdi + 8]
	movzx r14d, byte ptr [rsi]
	test r14b, 1
	je .L127ee6
	mov r14, qword ptr [rsi + 8]
	mov rsi, qword ptr [rsi + 16]
	jmp .L127eec
.L127ee6:
	shr r14d
	inc rsi
.L127eec:
	mov rax, r14
	mov r15d, 128
	mov rdi, r12
	sub rax, rbx
	cmp rax, 128
	cmovb r15, rax
	add rsi, rbx
	mov rdx, r15
	call memcpy_import
	lea rax, [r15 + rbx]
	mov qword ptr [r13 + 8], rax
	mov rax, qword ptr [r13 + 16]
	test rax, rax
	je .L127f23
	call rax
.L127f23:
	mov eax, dword ptr [rbp - 112]
	sub eax, dword ptr [rbp - 96]
	add dword ptr [rbp - 120], eax
	cmp r14, rbx
	jne .L127f4b
	mov dword ptr [rbp - 256], 0
	lea r15, [rbp - 247]
	mov byte ptr [rbp - 248], 0
	jmp .L127f4e
.L127f4b:
	add r15, r12
.L127f4e:
	mov rbx, qword ptr [rbp - 56]
	mov r14, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 64]
	lea rdi, [rbp - 304]
	lea r8, [rbp - 76]
	mov qword ptr [rbp - 112], r12
	mov qword ptr [rbp - 104], r15
	mov qword ptr [rbp - 88], r15
	mov rsi, r14
	mov rdx, rbx
	call stbi__load_main
	test rax, rax
	je .L127fcc
	cmp dword ptr [rbp - 76], 8
	je .L128143
	mov r15d, dword ptr [rbx]
	mov esi, dword ptr [r14]
	mov ecx, r15d
	or ecx, esi
	js .L127fc0
	test r15d, r15d
	je .L127fd3
	mov rdi, rax
	mov eax, 2147483647
	xor edx, edx
	div r15d
	mov ecx, eax
	cmp eax, esi
	jl .L127fc0
	imul r15d, esi
	mov rax, rdi
	cmp r15d, 536870912
	jb .L127fd6
.L127fc0:
	movabs rax, GAME_FFF0A07E
	jmp .L128021
.L127fcc:
	xor eax, eax
	jmp .L128143
.L127fd3:
	xor r15d, r15d
.L127fd6:
	lea ebx, [4*r15]
	mov r14, rax
	mov rdi, rbx
	call malloc
	test rax, rax
	je .L12800f
	test r15d, r15d
	je .L128132
	cmp ebx, 2
	mov ecx, 1
	cmovge ecx, ebx
	cmp r15d, 1
	jne .L128040
	xor edx, edx
	jmp .L128120
.L12800f:
	mov rdi, r14
	call free
	movabs rax, GAME_FFF0A5B6
.L128021:
	lea rdx, [rip + pointer_1bd4d0]
	movabs rcx, GAME_FFF0AE08
	add rax, rdx
	mov qword ptr [rdx + rcx], rax
	xor eax, eax
	jmp .L128143
.L128040:
	cmp r15d, 16
	jae .L12804d
	xor edx, edx
	jmp .L1280e1
.L12804d:
	mov edx, ecx
	xor esi, esi
	and edx, 2147483584
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L128060:
	vmovdqu ymm1, ymmword ptr [r14 + 2*rsi + 32]
	vmovdqu ymm0, ymmword ptr [r14 + 2*rsi]
	vmovdqu ymm2, ymmword ptr [r14 + 2*rsi + 64]
	vmovdqu ymm3, ymmword ptr [r14 + 2*rsi + 96]
	vpsrlw ymm1, ymm1, 8
	vpsrlw ymm0, ymm0, 8
	vpsrlw ymm2, ymm2, 8
	vpsrlw ymm3, ymm3, 8
	vextracti128 xmm5, ymm1, 1
	vextracti128 xmm4, ymm0, 1
	vextracti128 xmm6, ymm2, 1
	vpackuswb xmm1, xmm1, xmm5
	vextracti128 xmm5, ymm3, 1
	vpackuswb xmm0, xmm0, xmm4
	vpackuswb xmm2, xmm2, xmm6
	vpackuswb xmm3, xmm3, xmm5
	vmovdqu xmmword ptr [rax + rsi], xmm0
	vmovdqu xmmword ptr [rax + rsi + 16], xmm1
	vmovdqu xmmword ptr [rax + rsi + 32], xmm2
	vmovdqu xmmword ptr [rax + rsi + 48], xmm3
	add rsi, 64
	cmp rdx, rsi
	jne .L128060
	cmp rdx, rcx
	je .L128132
	test cl, 56
	je .L128120
.L1280e1:
	vpbroadcastq xmm0, qword ptr [rip + stb_image_long_16d290]
	mov rsi, rdx
	mov edx, ecx
	and edx, 2147483640
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L128100:
	vmovdqu xmm1, xmmword ptr [r14 + 2*rsi]
	vpshufb xmm1, xmm1, xmm0
	vmovq qword ptr [rax + rsi], xmm1
	add rsi, 8
	cmp rdx, rsi
	jne .L128100
	cmp rdx, rcx
	je .L128132
	.byte 0x66,0x90
.L128120:
	movzx esi, byte ptr [r14 + 2*rdx + 1]
	mov byte ptr [rax + rdx], sil
	inc rdx
	cmp rcx, rdx
	jne .L128120
.L128132:
	mov rdi, r14
	mov rbx, rax
	vzeroupper
	call free
	mov rax, rbx
.L128143:
	mov rsi, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 104]
	cmp rsi, rcx
	je .L128177
	cmp qword ptr [rbp - 288], 0
	je .L128177
	mov rdx, qword ptr [rbp - 280]
	test rdx, rdx
	je .L128177
	mov rdi, qword ptr [rbp - 264]
	sub esi, ecx
	mov rbx, rax
	call rdx
	mov rax, rbx
.L128177:
	add rsp, 264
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
	.size stbi__load_and_postprocess_8bit, . - stbi__load_and_postprocess_8bit
.endif

// Reads JPEG headers up to the frame header for size information.
.ifndef FROM_C_stbi__jpeg_info_raw
	.section .text.stbi__jpeg_info_raw,"ax",@progbits
	.globl stbi__jpeg_info_raw
	.type stbi__jpeg_info_raw,@function
stbi__jpeg_info_raw:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	movabs rax, -4294967296
	mov ebx, esi
	mov r14, rdi
	lea r15, [rip + pointer_1bd4d0]
	mov qword ptr [rdi + 18504], rax
	mov byte ptr [rdi + 18472], -1
	call stbi__get_marker
	cmp al, -40
	jne .L128261
	mov eax, 1
	cmp ebx, 1
	je .L12827e
	mov rdi, r14
	call stbi__get_marker
.L1281e2:
	cmp al, -62
	sete cl
	je .L128287
	movzx esi, al
	mov eax, esi
	and eax, -2
	cmp eax, 192
	je .L128287
	mov rdi, r14
	call stbi__process_marker
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .L12823a
	jmp .L12827e
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L128220:
	cmp dword ptr [r12 + 48], 0
	je .L1282a3
.L128228:
	mov rax, qword ptr [r12 + 192]
	cmp rax, qword ptr [r12 + 200]
	jae .L1282a3
.L12823a:
	mov rdi, r14
	call stbi__get_marker
	cmp al, -1
	jne .L1281e2
	mov r12, qword ptr [r14]
	cmp qword ptr [r12 + 16], 0
	je .L128228
	mov rdi, qword ptr [r12 + 40]
	call qword ptr [r12 + 32]
	test eax, eax
	jne .L128220
	jmp .L12823a
.L128261:
	movabs rax, GAME_FFF0A508
.L12826b:
	add rax, r15
	movabs rcx, GAME_FFF0AE08
	mov qword ptr [r15 + rcx], rax
	xor eax, eax
.L12827e:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L128287:
	movzx eax, cl
	mov rdi, r14
	mov esi, ebx
	mov dword ptr [r14 + 18480], eax
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp stbi__process_frame_header
.L1282a3:
	movabs rax, GAME_FFF0A06A
	jmp .L12826b
	int3
	.size stbi__jpeg_info_raw, . - stbi__jpeg_info_raw
.endif

// Reads the next JPEG marker byte.
.ifndef FROM_C_stbi__get_marker
	.section .text.stbi__get_marker,"ax",@progbits
	.globl stbi__get_marker
	.type stbi__get_marker,@function
stbi__get_marker:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	movzx eax, byte ptr [rdi + 18472]
	mov rbx, rdi
	cmp al, -1
	je .L1282d4
	mov byte ptr [rbx + 18472], -1
	jmp .L128365
.L1282d4:
	mov r15, qword ptr [rbx]
	mov rax, qword ptr [r15 + 192]
	cmp rax, qword ptr [r15 + 200]
	jae .L1282f7
	lea rcx, [rax + 1]
	mov qword ptr [r15 + 192], rcx
	movzx ecx, byte ptr [rax]
	jmp .L12835e
.L1282f7:
	cmp dword ptr [r15 + 48], 0
	je .L128335
	mov rdi, qword ptr [r15 + 40]
	mov edx, dword ptr [r15 + 52]
	lea r14, [r15 + 56]
	mov rsi, r14
	call qword ptr [r15 + 16]
	mov ecx, dword ptr [r15 + 192]
	sub ecx, dword ptr [r15 + 208]
	add dword ptr [r15 + 184], ecx
	test eax, eax
	je .L128339
	movzx ecx, byte ptr [r14]
	cdqe
	add rax, r14
	jmp .L12834c
.L128335:
	mov al, -1
	jmp .L128365
.L128339:
	mov dword ptr [r15 + 48], 0
	lea rax, [r15 + 57]
	mov byte ptr [r15 + 56], 0
	xor ecx, ecx
.L12834c:
	lea rdx, [r15 + 57]
	mov qword ptr [r15 + 200], rax
	mov qword ptr [r15 + 192], rdx
.L12835e:
	mov al, -1
	cmp cl, -1
	je .L128382
.L128365:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L128370:
	lea rcx, [rax + 1]
	mov qword ptr [r15 + 192], rcx
	movzx eax, byte ptr [rax]
	cmp al, -1
	jne .L128365
.L128382:
	mov r15, qword ptr [rbx]
	mov rax, qword ptr [r15 + 192]
	cmp rax, qword ptr [r15 + 200]
	jb .L128370
	cmp dword ptr [r15 + 48], 0
	je .L128402
	mov rdi, qword ptr [r15 + 40]
	mov edx, dword ptr [r15 + 52]
	lea r14, [r15 + 56]
	mov rsi, r14
	call qword ptr [r15 + 16]
	mov ecx, dword ptr [r15 + 192]
	sub ecx, dword ptr [r15 + 208]
	add dword ptr [r15 + 184], ecx
	test eax, eax
	je .L1283d4
	movsxd rcx, eax
	movzx eax, byte ptr [r14]
	add rcx, r14
	jmp .L1283e7
.L1283d4:
	mov dword ptr [r15 + 48], 0
	lea rcx, [r15 + 57]
	mov byte ptr [r15 + 56], 0
	xor eax, eax
.L1283e7:
	lea rdx, [r15 + 57]
	mov qword ptr [r15 + 200], rcx
	mov qword ptr [r15 + 192], rdx
	cmp al, -1
	je .L128382
	jmp .L128365
.L128402:
	xor eax, eax
	jmp .L128365
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size stbi__get_marker, . - stbi__get_marker
.endif

// Handles one JPEG marker segment such as tables or application data.
.ifndef FROM_C_stbi__process_marker
	.section .text.stbi__process_marker,"ax",@progbits
	.globl stbi__process_marker
	.type stbi__process_marker,@function
stbi__process_marker:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	lea r13, [rip + pointer_1bd4d0]
	mov qword ptr [rbp - 48], rdi
	cmp esi, 220
	jg .L12864c
	cmp esi, 196
	je .L12869a
	cmp esi, 219
	jne .L12866f
	mov rdi, qword ptr [rdi]
	call stbi__get16be
	lea r15d, [rax - 2]
	cmp eax, 3
	jb .L128a93
	mov rdx, qword ptr [rbp - 48]
	movabs rax, GAME_FFF0A6F0
	add rax, r13
	mov qword ptr [rbp - 72], rax
	jmp .L1284a0
	.byte 0x0f,0x1f,0x40,0x00
.L128480:
	mov r15, qword ptr [rbp - 64]
	xor r14b, 1
	movzx eax, r14b
	shl eax, 6
	lea r15d, [rax + r15 - 129]
	test r15d, r15d
	jle .L128a93
.L1284a0:
	mov rbx, qword ptr [rdx]
	mov rax, qword ptr [rbx + 192]
	cmp rax, qword ptr [rbx + 200]
	jae .L1284d0
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 192], rcx
	movzx eax, byte ptr [rax]
	jmp .L128537
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1284d0:
	cmp dword ptr [rbx + 48], 0
	je .L128509
	mov rdi, qword ptr [rbx + 40]
	mov edx, dword ptr [rbx + 52]
	lea r14, [rbx + 56]
	mov rsi, r14
	call qword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 192]
	sub ecx, dword ptr [rbx + 208]
	add dword ptr [rbx + 184], ecx
	test eax, eax
	je .L128510
	movsxd rcx, eax
	movzx eax, byte ptr [r14]
	add rcx, r14
	jmp .L128521
.L128509:
	xor r14d, r14d
	xor eax, eax
	jmp .L12855c
.L128510:
	mov dword ptr [rbx + 48], 0
	lea rcx, [rbx + 57]
	mov byte ptr [rbx + 56], 0
	xor eax, eax
.L128521:
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [rbx + 200], rcx
	lea rcx, [rbx + 57]
	mov qword ptr [rbx + 192], rcx
.L128537:
	movzx eax, al
	cmp al, 16
	setae r14b
	jb .L128550
	mov ecx, eax
	and ecx, -16
	cmp ecx, 16
	jne .L128be7
.L128550:
	and eax, 15
	cmp eax, 3
	ja .L128bf3
.L12855c:
	mov rbx, qword ptr [rbp - 72]
	mov r12d, eax
	mov qword ptr [rbp - 64], r15
	mov r15d, 64
	mov dword ptr [rbp - 56], r14d
	shl r12d, 7
	add r12, rdx
	jmp .L1285a1
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L128580:
	call stbi__get16be
	mov rdx, qword ptr [rbp - 48]
.L128589:
	movzx ecx, byte ptr [rbx]
	inc rbx
	dec r15
	mov word ptr [r12 + 2*rcx + 13448], ax
	je .L128480
.L1285a1:
	mov rdi, qword ptr [rdx]
	test r14b, r14b
	jne .L128580
	mov rax, qword ptr [rdi + 192]
	cmp rax, qword ptr [rdi + 200]
	jae .L1285d0
	lea rcx, [rax + 1]
	mov qword ptr [rdi + 192], rcx
	movzx eax, byte ptr [rax]
	jmp .L128644
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1285d0:
	cmp dword ptr [rdi + 48], 0
	je .L128613
	mov rax, qword ptr [rdi + 40]
	mov edx, dword ptr [rdi + 52]
	lea r14, [rdi + 56]
	mov r13, rdi
	mov rsi, r14
	mov rdi, rax
	call qword ptr [r13 + 16]
	mov edx, dword ptr [r13 + 192]
	sub edx, dword ptr [r13 + 208]
	add dword ptr [r13 + 184], edx
	test eax, eax
	je .L128617
	movsxd rdx, eax
	movzx eax, byte ptr [r14]
	add rdx, r14
	jmp .L12862a
.L128613:
	xor eax, eax
	jmp .L128644
.L128617:
	mov dword ptr [r13 + 48], 0
	lea rdx, [r13 + 57]
	mov byte ptr [r13 + 56], 0
	xor eax, eax
.L12862a:
	mov qword ptr [r13 + 200], rdx
	mov rdx, qword ptr [rbp - 48]
	mov r14d, dword ptr [rbp - 56]
	lea rcx, [r13 + 57]
	mov qword ptr [r13 + 192], rcx
.L128644:
	movzx eax, al
	jmp .L128589
.L12864c:
	cmp esi, 221
	je .L128a6e
	cmp esi, 255
	jne .L12866f
	movabs rax, GAME_FFF0A543
	jmp .L128ad9
.L12866f:
	cmp esi, 254
	je .L128aa8
	mov eax, esi
	and eax, -16
	cmp eax, 224
	je .L128aa8
	movabs rax, GAME_FFF0A5DE
	jmp .L128ad9
.L12869a:
	mov rbx, rdi
	mov rdi, qword ptr [rdi]
	call stbi__get16be
	lea ecx, [rax - 2]
	cmp eax, 3
	jb .L128a9e
	lea rax, [rbx + 6728]
	lea rdx, [rbx + 8]
	mov r11, rbx
	mov qword ptr [rbp - 80], rax
	mov qword ptr [rbp - 88], rdx
	jmp .L1286e1
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1286d0:
	mov ecx, dword ptr [rbp - 72]
	add ecx, -17
	sub ecx, r14d
	test ecx, ecx
	jle .L128a9e
.L1286e1:
	mov rbx, qword ptr [r11]
	mov dword ptr [rbp - 72], ecx
	mov rax, qword ptr [rbx + 192]
	cmp rax, qword ptr [rbx + 200]
	jae .L128710
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 192], rcx
	movzx ecx, byte ptr [rax]
	jmp .L128773
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L128710:
	cmp dword ptr [rbx + 48], 0
	je .L128748
	mov rdi, qword ptr [rbx + 40]
	mov edx, dword ptr [rbx + 52]
	lea r15, [rbx + 56]
	mov rsi, r15
	call qword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 192]
	sub ecx, dword ptr [rbx + 208]
	add dword ptr [rbx + 184], ecx
	test eax, eax
	je .L12874c
	movzx ecx, byte ptr [r15]
	cdqe
	add rax, r15
	jmp .L12875d
.L128748:
	xor ecx, ecx
	jmp .L128773
.L12874c:
	mov dword ptr [rbx + 48], 0
	lea rax, [rbx + 57]
	mov byte ptr [rbx + 56], 0
	xor ecx, ecx
.L12875d:
	mov r11, qword ptr [rbp - 48]
	mov qword ptr [rbx + 200], rax
	lea rax, [rbx + 57]
	mov qword ptr [rbx + 192], rax
.L128773:
	cmp cl, 31
	ja .L128af0
	mov ebx, ecx
	and bl, 15
	cmp bl, 3
	ja .L128af0
	xor r12d, r12d
	xor r14d, r14d
	mov dword ptr [rbp - 64], ecx
	jmp .L1287c9
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1287a0:
	lea rcx, [rax + 1]
	mov qword ptr [r13 + 192], rcx
	movzx eax, byte ptr [rax]
.L1287ae:
	movzx eax, al
	mov dword ptr [rbp + 4*r12 - 160], eax
	add r14d, eax
	inc r12
	cmp r12, 16
	je .L128850
.L1287c9:
	mov r13, qword ptr [r11]
	mov rax, qword ptr [r13 + 192]
	cmp rax, qword ptr [r13 + 200]
	jb .L1287a0
	cmp dword ptr [r13 + 48], 0
	je .L12881b
	mov rdi, qword ptr [r13 + 40]
	mov edx, dword ptr [r13 + 52]
	lea r15, [r13 + 56]
	mov rsi, r15
	call qword ptr [r13 + 16]
	mov ecx, dword ptr [r13 + 192]
	sub ecx, dword ptr [r13 + 208]
	add dword ptr [r13 + 184], ecx
	test eax, eax
	je .L12881f
	movsxd rcx, eax
	movzx eax, byte ptr [r15]
	add rcx, r15
	jmp .L128832
.L12881b:
	xor eax, eax
	jmp .L1287ae
.L12881f:
	mov dword ptr [r13 + 48], 0
	lea rcx, [r13 + 57]
	mov byte ptr [r13 + 56], 0
	xor eax, eax
.L128832:
	mov r11, qword ptr [rbp - 48]
	mov qword ptr [r13 + 200], rcx
	lea rcx, [r13 + 57]
	mov qword ptr [r13 + 192], rcx
	jmp .L1287ae
	nop dword ptr [rax]
.L128850:
	mov eax, dword ptr [rbp - 64]
	cmp r14d, 256
	ja .L128af0
	movzx r15d, bl
	mov qword ptr [rbp - 96], r15
	cmp al, 15
	ja .L1288b0
	imul rbx, r15, 1680
	mov rax, qword ptr [rbp - 88]
	lea rsi, [rbp - 160]
	lea rdi, [rax + rbx]
	call stbi__build_huffman
	test eax, eax
	je .L128c15
	mov r11, qword ptr [rbp - 48]
	lea r12, [r11 + rbx + 1032]
	test r14d, r14d
	jne .L1288e8
	jmp .L1289a0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1288b0:
	imul rbx, r15, 1680
	mov rax, qword ptr [rbp - 80]
	lea rsi, [rbp - 160]
	lea rdi, [rax + rbx]
	call stbi__build_huffman
	test eax, eax
	je .L128c15
	mov r11, qword ptr [rbp - 48]
	lea r12, [r11 + rbx + 7752]
	test r14d, r14d
	je .L1289a0
.L1288e8:
	mov esi, r14d
	xor r13d, r13d
	mov qword ptr [rbp - 56], rsi
	jmp .L12891e
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L128900:
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 192], rcx
	movzx eax, byte ptr [rax]
.L12890e:
	mov byte ptr [r12 + r13], al
	inc r13
	cmp rsi, r13
	je .L1289a0
.L12891e:
	mov rbx, qword ptr [r11]
	mov rax, qword ptr [rbx + 192]
	cmp rax, qword ptr [rbx + 200]
	jb .L128900
	cmp dword ptr [rbx + 48], 0
	je .L12896a
	mov rdi, qword ptr [rbx + 40]
	mov edx, dword ptr [rbx + 52]
	lea r15, [rbx + 56]
	mov rsi, r15
	call qword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 192]
	sub ecx, dword ptr [rbx + 208]
	add dword ptr [rbx + 184], ecx
	test eax, eax
	je .L12896e
	movsxd rcx, eax
	movzx eax, byte ptr [r15]
	add rcx, r15
	jmp .L12897f
.L12896a:
	xor eax, eax
	jmp .L12890e
.L12896e:
	mov dword ptr [rbx + 48], 0
	lea rcx, [rbx + 57]
	mov byte ptr [rbx + 56], 0
	xor eax, eax
.L12897f:
	mov rsi, qword ptr [rbp - 56]
	mov r11, qword ptr [rbp - 48]
	mov qword ptr [rbx + 200], rcx
	lea rcx, [rbx + 57]
	mov qword ptr [rbx + 192], rcx
	jmp .L12890e
	.byte 0x66,0x90
.L1289a0:
	cmp byte ptr [rbp - 64], 16
	mov ebx, 0
	jb .L1286d0
	mov rcx, qword ptr [rbp - 96]
	xor edx, edx
	mov eax, ecx
	imul rcx, rcx, 1680
	add rcx, qword ptr [rbp - 80]
	shl eax, 10
	lea rax, [r11 + rax + 13960]
	jmp .L1289e0
	nop
.L1289d0:
	inc rdx
	cmp rdx, 512
	je .L1286d0
.L1289e0:
	movzx edi, byte ptr [rcx + rdx]
	mov word ptr [rax + 2*rdx], 0
	cmp rdi, 255
	je .L1289d0
	movzx esi, byte ptr [rdi + rcx + 1024]
	mov r8d, esi
	and r8d, 15
	je .L1289d0
	movzx r9d, byte ptr [rdi + rcx + 1280]
	lea edi, [r8 + r9]
	cmp edi, 9
	ja .L1289d0
	mov r10b, 9
	shlx r9d, edx, r9d
	mov r15d, 4294967295
	sub r10b, r8b
	shlx r8d, r15d, r8d
	and r9d, 511
	or r8d, 1
	cmp r9d, 256
	shrx r10d, r9d, r10d
	cmovae r8d, ebx
	add r8d, r10d
	movsx r9d, r8b
	cmp r9d, r8d
	jne .L1289d0
	and esi, -16
	shl r8d, 8
	or r8d, esi
	or r8d, edi
	mov word ptr [rax + 2*rdx], r8w
	jmp .L1289d0
.L128a6e:
	mov rbx, rdi
	mov rdi, qword ptr [rdi]
	call stbi__get16be
	cmp eax, 4
	jne .L128acf
	mov rdi, qword ptr [rbx]
	call stbi__get16be
	mov dword ptr [rbx + 18536], eax
	mov bl, 1
	jmp .L128c17
.L128a93:
	test r15d, r15d
	sete bl
	jmp .L128c17
.L128a9e:
	test ecx, ecx
	sete bl
	jmp .L128c17
.L128aa8:
	mov rdi, qword ptr [rdi]
	mov ebx, esi
	call stbi__get16be
	cmp eax, 1
	ja .L128aff
	cmp ebx, 254
	jne .L128d0d
	movabs rax, GAME_FFF09DB0
	jmp .L128ad9
.L128acf:
	movabs rax, GAME_FFF09E4D
.L128ad9:
	add rax, r13
	movabs rcx, GAME_FFF0AE08
	mov qword ptr [r13 + rcx], rax
	jmp .L128c15
.L128af0:
	movabs rax, GAME_FFF0A15E
	jmp .L128bfd
.L128aff:
	cmp ebx, 224
	jne .L128c29
	cmp eax, 7
	jb .L128c29
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [rbp - 56], rax
	movabs rax, GAME_FFF0A627
	mov ebx, 1
	mov r12d, 5
	xor esi, esi
	add r13, rax
	jmp .L128b61
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L128b40:
	lea rcx, [rax + 1]
	mov qword ptr [r14 + 192], rcx
	movzx eax, byte ptr [rax]
.L128b4e:
	cmp al, byte ptr [r13]
	cmovne ebx, esi
	inc r13
	dec r12
	je .L128d1c
.L128b61:
	mov r14, qword ptr [rdx]
	mov rax, qword ptr [r14 + 192]
	cmp rax, qword ptr [r14 + 200]
	jb .L128b40
	cmp dword ptr [r14 + 48], 0
	je .L128bb3
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea r15, [r14 + 56]
	mov rsi, r15
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L128bb7
	movsxd rcx, eax
	movzx eax, byte ptr [r15]
	add rcx, r15
	jmp .L128bca
.L128bb3:
	xor eax, eax
	jmp .L128b4e
.L128bb7:
	mov dword ptr [r14 + 48], 0
	lea rcx, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor eax, eax
.L128bca:
	mov rdx, qword ptr [rbp - 48]
	xor esi, esi
	mov qword ptr [r14 + 200], rcx
	lea rcx, [r14 + 57]
	mov qword ptr [r14 + 192], rcx
	jmp .L128b4e
.L128be7:
	movabs rax, GAME_FFF0A071
	jmp .L128bfd
.L128bf3:
	movabs rax, GAME_FFF0A30D
.L128bfd:
	lea rdx, [rip + pointer_1bd4d0]
	movabs rcx, GAME_FFF0AE08
	add rax, rdx
	mov qword ptr [rdx + rcx], rax
.L128c15:
	xor ebx, ebx
.L128c17:
	movzx eax, bl
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L128c29:
	mov rdx, qword ptr [rbp - 48]
	lea r9d, [rax - 2]
	cmp ebx, 238
	jne .L128d83
	cmp eax, 14
	jb .L128d83
	movabs rcx, GAME_FFF09E6A
	mov ebx, 1
	mov r12d, 6
	xor esi, esi
	mov qword ptr [rbp - 56], rax
	add r13, rcx
	jmp .L128c87
.L128c66:
	lea rcx, [rax + 1]
	mov qword ptr [r14 + 192], rcx
	movzx eax, byte ptr [rax]
.L128c74:
	cmp al, byte ptr [r13]
	cmovne ebx, esi
	inc r13
	dec r12
	je .L128d33
.L128c87:
	mov r14, qword ptr [rdx]
	mov rax, qword ptr [r14 + 192]
	cmp rax, qword ptr [r14 + 200]
	jb .L128c66
	cmp dword ptr [r14 + 48], 0
	je .L128cd9
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea r15, [r14 + 56]
	mov rsi, r15
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L128cdd
	movsxd rcx, eax
	movzx eax, byte ptr [r15]
	add rcx, r15
	jmp .L128cf0
.L128cd9:
	xor eax, eax
	jmp .L128c74
.L128cdd:
	mov dword ptr [r14 + 48], 0
	lea rcx, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor eax, eax
.L128cf0:
	mov rdx, qword ptr [rbp - 48]
	xor esi, esi
	mov qword ptr [r14 + 200], rcx
	lea rcx, [r14 + 57]
	mov qword ptr [r14 + 192], rcx
	jmp .L128c74
.L128d0d:
	movabs rax, GAME_FFF0A49F
	jmp .L128ad9
.L128d1c:
	mov rax, qword ptr [rbp - 56]
	add eax, -7
	test ebx, ebx
	je .L128d80
	mov dword ptr [rdx + 18504], 1
	jmp .L128d80
.L128d33:
	test ebx, ebx
	je .L128d79
	mov rdi, qword ptr [rdx]
	call stbi__get8
	mov rax, qword ptr [rbp - 48]
	mov rdi, qword ptr [rax]
	call stbi__get16be
	mov rax, qword ptr [rbp - 48]
	mov rdi, qword ptr [rax]
	call stbi__get16be
	mov rax, qword ptr [rbp - 48]
	mov rdi, qword ptr [rax]
	call stbi__get8
	mov rdx, qword ptr [rbp - 48]
	movzx eax, al
	mov dword ptr [rdx + 18508], eax
	mov rax, qword ptr [rbp - 56]
	add eax, -14
	jmp .L128d80
.L128d79:
	mov rax, qword ptr [rbp - 56]
	add eax, -8
.L128d80:
	mov r9d, eax
.L128d83:
	mov bl, 1
	test r9d, r9d
	je .L128c17
	mov rcx, qword ptr [rdx]
	js .L128dc9
	cmp qword ptr [rcx + 16], 0
	je .L128ddc
	mov rdi, qword ptr [rcx + 200]
	mov rdx, qword ptr [rcx + 192]
	mov esi, r9d
	mov r8d, edi
	sub r8d, edx
	sub esi, r8d
	jle .L128de3
	mov qword ptr [rcx + 192], rdi
	mov rdi, qword ptr [rcx + 40]
	call qword ptr [rcx + 24]
	jmp .L128c17
.L128dc9:
	mov rax, qword ptr [rcx + 200]
	mov qword ptr [rcx + 192], rax
	jmp .L128c17
.L128ddc:
	mov rdx, qword ptr [rcx + 192]
.L128de3:
	mov eax, r9d
	add rax, rdx
	mov qword ptr [rcx + 192], rax
	jmp .L128c17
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
	.size stbi__process_marker, . - stbi__process_marker
.endif

// Reads the JPEG frame header and allocates the component buffers.
.ifndef FROM_C_stbi__process_frame_header
	.section .text.stbi__process_frame_header,"ax",@progbits
	.globl stbi__process_frame_header
	.type stbi__process_frame_header,@function
stbi__process_frame_header:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r14, qword ptr [rdi]
	mov rbx, rdi
	mov r12d, esi
	lea r13, [rip + pointer_1bd4d0]
	mov rdi, r14
	call stbi__get16be
	cmp eax, 10
	ja .L128e3d
.L128e2e:
	movabs rax, GAME_FFF09DBC
	jmp .L128f3f
.L128e3d:
	mov rcx, qword ptr [r14 + 192]
	cmp rcx, qword ptr [r14 + 200]
	jae .L128e65
	lea rdx, [rcx + 1]
	mov qword ptr [r14 + 192], rdx
	movzx ecx, byte ptr [rcx]
	cmp cl, 8
	je .L128ede
	jmp .L128f1d
.L128e65:
	cmp dword ptr [r14 + 48], 0
	je .L128f1d
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea r15, [r14 + 56]
	mov r13d, eax
	mov rsi, r15
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L128eaa
	movzx ecx, byte ptr [r15]
	cdqe
	add rax, r15
	jmp .L128ebd
.L128eaa:
	mov dword ptr [r14 + 48], 0
	lea rax, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor ecx, ecx
.L128ebd:
	mov qword ptr [r14 + 200], rax
	lea rax, [r14 + 57]
	mov qword ptr [r14 + 192], rax
	mov eax, r13d
	lea r13, [rip + pointer_1bd4d0]
	cmp cl, 8
	jne .L128f1d
.L128ede:
	mov rdi, r14
	mov r15d, eax
	call stbi__get16be
	mov dword ptr [r14 + 4], eax
	test eax, eax
	je .L128f29
	mov rdi, r14
	call stbi__get16be
	mov dword ptr [r14], eax
	test eax, eax
	je .L128f35
	cmp dword ptr [r14 + 4], 4097
	jae .L128f11
	cmp eax, 4097
	jb .L128f65
.L128f11:
	movabs rax, GAME_FFF0A07E
	jmp .L128f3f
.L128f1d:
	movabs rax, GAME_FFF0A5ED
	jmp .L128f3f
.L128f29:
	movabs rax, GAME_FFF0A5BF
	jmp .L128f3f
.L128f35:
	movabs rax, GAME_FFF0A64F
.L128f3f:
	add rax, r13
	movabs rcx, GAME_FFF0AE08
	mov qword ptr [r13 + rcx], rax
.L128f51:
	xor eax, eax
.L128f53:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L128f65:
	mov rdx, qword ptr [r14 + 192]
	mov rax, qword ptr [r14 + 200]
	cmp rdx, rax
	jae .L128f88
	lea rcx, [rdx + 1]
	mov qword ptr [r14 + 192], rcx
	movzx edx, byte ptr [rdx]
	jmp .L128ff3
.L128f88:
	cmp dword ptr [r14 + 48], 0
	je .L1292a5
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea rsi, [r14 + 56]
	mov qword ptr [rbp - 48], rsi
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L128fce
	mov rcx, qword ptr [rbp - 48]
	cdqe
	movzx edx, byte ptr [rcx]
	add rax, rcx
	jmp .L128fe1
.L128fce:
	mov dword ptr [r14 + 48], 0
	lea rax, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor edx, edx
.L128fe1:
	lea rcx, [r14 + 57]
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], rcx
.L128ff3:
	cmp dl, 4
	ja .L1292a5
	movzx edx, dl
	mov esi, 26
	bt esi, edx
	jae .L1292a5
	mov edi, edx
	lea rsi, [rbx + 18128]
	mov dword ptr [r14 + 8], edx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L129020:
	mov qword ptr [rsi], 0
	mov qword ptr [rsi + 24], 0
	add rsi, 96
	dec rdi
	jne .L129020
	lea esi, [rdx + 2*rdx + 8]
	cmp r15d, esi
	jne .L128e2e
	mov dword ptr [rbx + 18512], 0
	test edx, edx
	je .L1292b4
	movabs r9, GAME_FFF0A73F
	lea r11, [r14 + 57]
	lea r15, [r14 + 56]
	lea r10, [rbx + 18092]
	xor edi, edi
	add r9, r13
	mov qword ptr [rbp - 56], r11
.L129079:
	mov qword ptr [rbp - 48], r9
	mov qword ptr [rbp - 64], r10
	mov qword ptr [rbp - 72], rdi
	cmp rcx, rax
	jae .L12909d
	lea r8, [rcx + 1]
	mov qword ptr [r14 + 192], r8
	movzx edi, byte ptr [rcx]
	mov rcx, r8
	jmp .L12911a
.L12909d:
	cmp dword ptr [r14 + 48], 0
	je .L1290e3
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	mov rsi, r15
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L1290e7
	movzx edi, byte ptr [r15]
	mov r9, qword ptr [rbp - 48]
	mov r10, qword ptr [rbp - 64]
	mov r11, qword ptr [rbp - 56]
	cdqe
	add rax, r15
	jmp .L129105
.L1290e3:
	xor edi, edi
	jmp .L12911a
.L1290e7:
	mov r11, qword ptr [rbp - 56]
	mov r9, qword ptr [rbp - 48]
	mov r10, qword ptr [rbp - 64]
	mov dword ptr [r14 + 48], 0
	mov byte ptr [r14 + 56], 0
	xor edi, edi
	mov rax, r11
.L129105:
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], r11
	mov rcx, r11
	mov edx, dword ptr [r14 + 8]
.L12911a:
	movzx r8d, dil
	mov dword ptr [r10 - 12], r8d
	cmp edx, 3
	jne .L129132
	cmp dil, byte ptr [r9]
	jne .L129132
	inc dword ptr [rbx + 18512]
.L129132:
	cmp rcx, rax
	jae .L12914a
	lea rdi, [rcx + 1]
	mov qword ptr [r14 + 192], rdi
	movzx edx, byte ptr [rcx]
	mov rcx, rdi
	jmp .L1291bb
.L12914a:
	cmp dword ptr [r14 + 48], 0
	je .L129327
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	mov rsi, r15
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L12918c
	movzx edx, byte ptr [r15]
	mov rdi, qword ptr [rbp - 56]
	cdqe
	add rax, r15
	jmp .L1291a2
.L12918c:
	mov rdi, qword ptr [rbp - 56]
	mov dword ptr [r14 + 48], 0
	mov byte ptr [r14 + 56], 0
	xor edx, edx
	mov rax, rdi
.L1291a2:
	mov r9, qword ptr [rbp - 48]
	mov r10, qword ptr [rbp - 64]
	mov rcx, rdi
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], rdi
.L1291bb:
	movzx edx, dl
	mov edi, edx
	shr edi, 4
	mov dword ptr [r10 - 8], edi
	lea edi, [rdx - 80]
	cmp dil, -65
	jbe .L129912
	and edx, 15
	mov dword ptr [r10 - 4], edx
	add edx, -5
	cmp edx, -5
	jbe .L129921
	cmp rcx, rax
	jae .L1291ff
	lea rdi, [rcx + 1]
	mov qword ptr [r14 + 192], rdi
	movzx edx, byte ptr [rcx]
	mov rcx, rdi
	jmp .L129279
.L1291ff:
	cmp dword ptr [r14 + 48], 0
	je .L12923d
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	mov rsi, r15
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L12924a
	movzx edx, byte ptr [r15]
	mov rdi, qword ptr [rbp - 56]
	cdqe
	add rax, r15
	jmp .L129260
.L12923d:
	mov rdi, qword ptr [rbp - 72]
	mov dword ptr [r10], 0
	jmp .L12928c
.L12924a:
	mov rdi, qword ptr [rbp - 56]
	mov dword ptr [r14 + 48], 0
	mov byte ptr [r14 + 56], 0
	xor edx, edx
	mov rax, rdi
.L129260:
	mov r9, qword ptr [rbp - 48]
	mov r10, qword ptr [rbp - 64]
	mov rcx, rdi
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], rdi
.L129279:
	mov rdi, qword ptr [rbp - 72]
	movzx edx, dl
	mov dword ptr [r10], edx
	cmp dl, 4
	jae .L129318
.L12928c:
	movsxd rdx, dword ptr [r14 + 8]
	inc rdi
	add r10, 96
	inc r9
	cmp rdi, rdx
	jl .L129079
	jmp .L1292b6
.L1292a5:
	movabs rax, GAME_FFF0A24F
	jmp .L128f3f
.L1292b4:
	xor edx, edx
.L1292b6:
	mov eax, 1
	test r12d, r12d
	jne .L128f53
	mov r12d, dword ptr [r14 + 4]
	mov edi, dword ptr [r14]
	xor ecx, ecx
	mov r15, rdx
	mov esi, r12d
	mov qword ptr [rbp - 48], rdi
	call stbi__mad3sizes_valid
	test eax, eax
	je .L128f11
	mov r9d, 1
	mov r10d, 1
	mov r8, r15
	test r15d, r15d
	jle .L12975c
	mov eax, r8d
	cmp r8d, 32
	jae .L12933e
	mov r9d, 1
	xor ecx, ecx
	mov r10d, 1
	jmp .L1296ec
.L129318:
	movabs rax, GAME_FFF09EE5
	jmp .L128f3f
.L129327:
	mov dword ptr [r10 - 8], 0
	movabs rax, GAME_FFF0A2D9
	jmp .L128f3f
.L12933e:
	vpbroadcastd ymm4, dword ptr [rip + int_16c83c]
	mov esi, 6661
	mov ecx, eax
	lea rdx, [rbx + 21064]
	xor edi, edi
	bextr esi, eax, esi
	and ecx, 2147483616
	shl rsi, 10
	lea rsi, [rsi + 2*rsi]
	vmovdqa ymm5, ymm4
	vmovdqa ymm6, ymm4
	vmovdqa ymm7, ymm4
	vmovdqa ymm0, ymm4
	vmovdqa ymm1, ymm4
	vmovdqa ymm2, ymm4
	vmovdqa ymm3, ymm4
.L129386:
	vmovd xmm8, dword ptr [rdx + rdi - 2596]
	vmovd xmm9, dword ptr [rdx + rdi - 2980]
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 2500], 1
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 2884], 1
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 2404], 2
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 2788], 2
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 2308], 3
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 2692], 3
	vinserti128 ymm8, ymm9, xmm8, 1
	vmovd xmm9, dword ptr [rdx + rdi - 2212]
	vpmaxsd ymm0, ymm8, ymm0
	vmovd xmm8, dword ptr [rdx + rdi - 1828]
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 2116], 1
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 1732], 1
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 2020], 2
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 1636], 2
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 1924], 3
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 1540], 3
	vinserti128 ymm8, ymm9, xmm8, 1
	vmovd xmm9, dword ptr [rdx + rdi - 1444]
	vpmaxsd ymm1, ymm8, ymm1
	vmovd xmm8, dword ptr [rdx + rdi - 1060]
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 1348], 1
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 964], 1
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 1252], 2
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 868], 2
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 1156], 3
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 772], 3
	vinserti128 ymm8, ymm9, xmm8, 1
	vmovd xmm9, dword ptr [rdx + rdi - 676]
	vpmaxsd ymm2, ymm8, ymm2
	vmovd xmm8, dword ptr [rdx + rdi - 292]
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 580], 1
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 196], 1
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 484], 2
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 100], 2
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 388], 3
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 4], 3
	vinserti128 ymm8, ymm9, xmm8, 1
	vmovd xmm9, dword ptr [rdx + rdi - 2976]
	vpmaxsd ymm3, ymm8, ymm3
	vmovd xmm8, dword ptr [rdx + rdi - 2592]
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 2880], 1
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 2496], 1
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 2784], 2
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 2400], 2
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 2688], 3
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 2304], 3
	vinserti128 ymm8, ymm9, xmm8, 1
	vmovd xmm9, dword ptr [rdx + rdi - 2208]
	vpmaxsd ymm4, ymm8, ymm4
	vmovd xmm8, dword ptr [rdx + rdi - 1824]
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 2112], 1
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 1728], 1
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 2016], 2
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 1632], 2
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 1920], 3
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 1536], 3
	vinserti128 ymm8, ymm9, xmm8, 1
	vmovd xmm9, dword ptr [rdx + rdi - 1440]
	vpmaxsd ymm5, ymm8, ymm5
	vmovd xmm8, dword ptr [rdx + rdi - 1056]
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 1344], 1
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 960], 1
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 1248], 2
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 864], 2
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 1152], 3
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 768], 3
	vinserti128 ymm8, ymm9, xmm8, 1
	vmovd xmm9, dword ptr [rdx + rdi - 672]
	vpmaxsd ymm6, ymm8, ymm6
	vmovd xmm8, dword ptr [rdx + rdi - 288]
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 576], 1
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 192], 1
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 480], 2
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 96], 2
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 384], 3
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi], 3
	add rdi, 3072
	vinserti128 ymm8, ymm9, xmm8, 1
	vpmaxsd ymm7, ymm8, ymm7
	cmp rsi, rdi
	jne .L129386
	vpmaxsd ymm4, ymm4, ymm5
	vpmaxsd ymm5, ymm6, ymm7
	vpmaxsd ymm0, ymm0, ymm1
	vpmaxsd ymm1, ymm2, ymm3
	vpmaxsd ymm4, ymm4, ymm5
	vpmaxsd ymm0, ymm0, ymm1
	vextracti128 xmm5, ymm4, 1
	vextracti128 xmm1, ymm0, 1
	vpmaxsd xmm4, xmm4, xmm5
	vpmaxsd xmm0, xmm0, xmm1
	vpshufd xmm5, xmm4, 238
	vpshufd xmm1, xmm0, 238
	vpmaxsd xmm4, xmm4, xmm5
	vpmaxsd xmm0, xmm0, xmm1
	vpshufd xmm5, xmm4, 85
	vpshufd xmm1, xmm0, 85
	vpmaxsd xmm4, xmm4, xmm5
	vpmaxsd xmm0, xmm0, xmm1
	vmovd r9d, xmm4
	vmovd r10d, xmm0
	cmp rcx, rax
	je .L12971e
.L1296ec:
	lea rdx, [rcx + 2*rcx]
	mov rsi, rax
	shl rdx, 5
	sub rsi, rcx
	lea rdx, [rdx + rbx + 18088]
.L129702:
	mov ecx, dword ptr [rdx - 4]
	mov edi, dword ptr [rdx]
	cmp ecx, r10d
	cmovg r10d, ecx
	cmp edi, r9d
	cmovg r9d, edi
	add rdx, 96
	dec rsi
	jne .L129702
.L12971e:
	test r8d, r8d
	jle .L12975c
	shl rax, 5
	xor esi, esi
	lea rcx, [rax + 2*rax]
.L12972d:
	mov eax, r10d
	cdq
	idiv dword ptr [rbx + rsi + 18084]
	test edx, edx
	jne .L129912
	mov eax, r9d
	cdq
	idiv dword ptr [rbx + rsi + 18088]
	test edx, edx
	jne .L129921
	add rsi, 96
	cmp rcx, rsi
	jne .L12972d
.L12975c:
	mov rax, qword ptr [rbp - 48]
	lea esi, [8*r10]
	xor edx, edx
	lea edi, [8*r9]
	lea eax, [rax + 8*r10 - 1]
	div esi
	xor edx, edx
	mov ecx, eax
	lea eax, [r12 + 8*r9 - 1]
	div edi
	mov dword ptr [rbx + 18056], r10d
	mov dword ptr [rbx + 18060], r9d
	mov dword ptr [rbx + 18072], esi
	mov dword ptr [rbx + 18076], edi
	mov dword ptr [rbx + 18064], ecx
	mov dword ptr [rbx + 18068], eax
	test r8d, r8d
	jle .L129930
	lea edx, [r9 - 1]
	lea eax, [r10 - 1]
	xor ecx, ecx
	mov qword ptr [rbp - 104], r9
	mov qword ptr [rbp - 96], r10
	mov dword ptr [rbp - 76], edx
	lea rdx, [rbx + 18172]
	mov dword ptr [rbp - 80], eax
	jmp .L1297f3
.L1297d4:
	mov rcx, qword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 104]
	mov r10, qword ptr [rbp - 96]
	movsxd rax, r8d
	add rdx, 96
	inc rcx
	cmp rcx, rax
	jge .L129930
.L1297f3:
	mov r12d, dword ptr [rdx - 88]
	mov eax, dword ptr [r14]
	mov qword ptr [rbp - 48], rdx
	mov r15d, dword ptr [rdx - 84]
	xor edx, edx
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 72], r8
	imul eax, r12d
	add eax, dword ptr [rbp - 80]
	div r10d
	mov rcx, qword ptr [rbp - 48]
	xor edx, edx
	mov dword ptr [rcx - 64], eax
	mov eax, dword ptr [r14 + 4]
	imul eax, r15d
	add eax, dword ptr [rbp - 76]
	div r9d
	mov rcx, qword ptr [rbp - 48]
	mov edx, 15
	mov dword ptr [rcx - 60], eax
	mov rax, qword ptr [rbp - 48]
	imul r12d, dword ptr [rbx + 18064]
	lea edi, [8*r12]
	mov dword ptr [rax - 56], edi
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rbp - 56], edi
	imul r15d, dword ptr [rbx + 18068]
	lea esi, [8*r15]
	mov dword ptr [rax - 52], esi
	mov dword ptr [rbp - 84], esi
	vzeroupper
	call stbi__malloc_mad2
	mov rdx, qword ptr [rbp - 48]
	vpxor xmm0, xmm0, xmm0
	vmovdqu xmmword ptr [rdx - 28], xmm0
	mov qword ptr [rdx - 12], 0
	mov qword ptr [rdx - 36], rax
	test rax, rax
	je .L12993a
	add rax, 15
	mov r8, qword ptr [rbp - 72]
	and rax, -16
	mov qword ptr [rdx - 44], rax
	cmp dword ptr [rbx + 18480], 0
	je .L1297d4
	mov dword ptr [rdx - 4], r12d
	mov dword ptr [rdx], r15d
	mov r15d, dword ptr [rbp - 56]
	mov r12d, dword ptr [rbp - 84]
	mov edx, 2
	mov ecx, 15
	mov edi, r15d
	mov esi, r12d
	call stbi__malloc_mad3
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [rcx - 28], rax
	test rax, rax
	je .L12993a
	imul r12d, r15d
	add rax, 15
	xor esi, esi
	and rax, -16
	mov rdi, rax
	mov qword ptr [rcx - 12], rax
	movsxd rdx, r12d
	add rdx, rdx
	call memset
	mov rdx, qword ptr [rbp - 48]
	mov r8d, dword ptr [r14 + 8]
	jmp .L1297d4
.L129912:
	movabs rax, GAME_FFF0A2D9
	jmp .L128f3f
.L129921:
	movabs rax, GAME_FFF0A088
	jmp .L128f3f
.L129930:
	mov eax, 1
	jmp .L128f53
.L12993a:
	mov rsi, qword ptr [rbp - 64]
	movabs rax, GAME_FFF0A5B6
	movabs rcx, GAME_FFF0AE08
	mov rdi, rbx
	add rax, r13
	mov qword ptr [r13 + rcx], rax
	inc esi
	call stbi__free_jpeg_components
	jmp .L128f51
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size stbi__process_frame_header, . - stbi__process_frame_header
.endif

// Reads one byte from the picture stream, refilling the buffer.
.ifndef FROM_C_stbi__get8
	.section .text.stbi__get8,"ax",@progbits
	.globl stbi__get8
	.type stbi__get8,@function
stbi__get8:
	mov rax, qword ptr [rdi + 192]
	cmp rax, qword ptr [rdi + 200]
	jae .L12998f
	lea rcx, [rax + 1]
	mov qword ptr [rdi + 192], rcx
	movzx eax, byte ptr [rax]
	ret
.L12998f:
	cmp dword ptr [rdi + 48], 0
	je .L1299db
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rax, qword ptr [rdi + 40]
	mov edx, dword ptr [rdi + 52]
	lea rbx, [rdi + 56]
	mov r14, rdi
	mov rsi, rbx
	mov rdi, rax
	call qword ptr [r14 + 16]
	mov edx, dword ptr [r14 + 192]
	sub edx, dword ptr [r14 + 208]
	mov rcx, r14
	add dword ptr [r14 + 184], edx
	test eax, eax
	je .L1299de
	movsxd rdx, eax
	movzx eax, byte ptr [rbx]
	add rdx, rbx
	jmp .L1299ef
.L1299db:
	xor eax, eax
	ret
.L1299de:
	mov dword ptr [rcx + 48], 0
	lea rdx, [rcx + 57]
	mov byte ptr [rcx + 56], 0
	xor eax, eax
.L1299ef:
	lea rsi, [rcx + 57]
	mov qword ptr [rcx + 200], rdx
	mov qword ptr [rcx + 192], rsi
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
	.size stbi__get8, . - stbi__get8
.endif

// Reads a big-endian 16-bit value from the stream.
.ifndef FROM_C_stbi__get16be
	.section .text.stbi__get16be,"ax",@progbits
	.globl stbi__get16be
	.type stbi__get16be,@function
stbi__get16be:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rcx, qword ptr [rdi + 192]
	mov rax, qword ptr [rdi + 200]
	mov rbx, rdi
	cmp rcx, rax
	jae .L129a4c
	lea rdx, [rcx + 1]
	mov qword ptr [rbx + 192], rdx
	movzx r15d, byte ptr [rcx]
	mov rcx, rdx
	cmp rcx, rax
	jae .L129a8c
	jmp .L129af2
.L129a4c:
	cmp dword ptr [rbx + 48], 0
	je .L129a84
	mov rdi, qword ptr [rbx + 40]
	mov edx, dword ptr [rbx + 52]
	lea r14, [rbx + 56]
	mov rsi, r14
	call qword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 192]
	sub ecx, dword ptr [rbx + 208]
	add dword ptr [rbx + 184], ecx
	test eax, eax
	je .L129ac9
	movzx r15d, byte ptr [r14]
	cdqe
	add rax, r14
	jmp .L129adb
.L129a84:
	xor r15d, r15d
	cmp rcx, rax
	jb .L129af2
.L129a8c:
	cmp dword ptr [rbx + 48], 0
	je .L129ac5
	mov rdi, qword ptr [rbx + 40]
	mov edx, dword ptr [rbx + 52]
	lea r14, [rbx + 56]
	mov rsi, r14
	call qword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 192]
	sub ecx, dword ptr [rbx + 208]
	add dword ptr [rbx + 184], ecx
	test eax, eax
	je .L129b02
	movsxd rcx, eax
	movzx eax, byte ptr [r14]
	add rcx, r14
	jmp .L129b13
.L129ac5:
	xor eax, eax
	jmp .L129b25
.L129ac9:
	mov dword ptr [rbx + 48], 0
	lea rax, [rbx + 57]
	mov byte ptr [rbx + 56], 0
	xor r15d, r15d
.L129adb:
	lea rcx, [rbx + 57]
	mov qword ptr [rbx + 200], rax
	mov qword ptr [rbx + 192], rcx
	cmp rcx, rax
	jae .L129a8c
.L129af2:
	lea rax, [rcx + 1]
	mov qword ptr [rbx + 192], rax
	movzx eax, byte ptr [rcx]
	jmp .L129b25
.L129b02:
	mov dword ptr [rbx + 48], 0
	lea rcx, [rbx + 57]
	mov byte ptr [rbx + 56], 0
	xor eax, eax
.L129b13:
	lea rdx, [rbx + 57]
	mov qword ptr [rbx + 200], rcx
	mov qword ptr [rbx + 192], rdx
.L129b25:
	movzx ecx, r15b
	movzx eax, al
	shl ecx, 8
	or eax, ecx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size stbi__get16be, . - stbi__get16be
.endif

// Builds JPEG Huffman decoding tables from code length counts.
.ifndef FROM_C_stbi__build_huffman
	.section .text.stbi__build_huffman,"ax",@progbits
	.globl stbi__build_huffman
	.type stbi__build_huffman,@function
stbi__build_huffman:
	push rbp
	push r14
	push rbx
	lea rax, [rip + pointer_1bd4d0]
	movabs rcx, GAME_FFF0A241
	lea rdx, [rdi + 1280]
	xor r8d, r8d
	xor r9d, r9d
	add rcx, rax
	jmp .L129b7c
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L129b70:
	add r9d, r14d
.L129b73:
	inc r8
	cmp r8, 16
	je .L129bcb
.L129b7c:
	cmp dword ptr [rsi + 4*r8], 0
	jle .L129b73
	movsxd rbx, r9d
	mov r11d, 256
	lea r10d, [r8 + 1]
	cmp ebx, 257
	mov r14d, ebx
	cmovge r11d, ebx
	add rbx, rdx
	neg r11d
	add r11, r14
	xor r14d, r14d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L129bb0:
	mov ebp, r11d
	mov byte ptr [rbx + r14], r10b
	add ebp, r14d
	je .L129c77
	inc r14
	cmp r14d, dword ptr [rsi + 4*r8]
	jl .L129bb0
	jmp .L129b70
.L129bcb:
	movsxd rcx, r9d
	lea rsi, [rdi + 512]
	lea r8, [rdi + 1281]
	xor r10d, r10d
	mov r9d, 1
	xor edx, edx
	mov byte ptr [rdi + rcx + 1280], 0
	movabs rcx, GAME_FFF09D6B
	add rcx, rax
	jmp .L129c1f
	.byte 0x66,0x90
.L129c00:
	mov r11b, 16
	sub r11b, r9b
	shlx r11d, r10d, r11d
	add r10d, r10d
	mov dword ptr [rdi + 4*r9 + 1540], r11d
	inc r9
	cmp r9, 17
	je .L129c8f
.L129c1f:
	mov r11d, edx
	sub r11d, r10d
	mov dword ptr [rdi + 4*r9 + 1612], r11d
	movsxd r11, edx
	movzx ebx, byte ptr [rdi + r11 + 1280]
	cmp r9, rbx
	jne .L129c00
	lea rbx, [rsi + 2*r11]
	add r11, r8
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L129c50:
	mov word ptr [rbx], r10w
	inc r10d
	add rbx, 2
	inc edx
	movzx r14d, byte ptr [r11]
	inc r11
	cmp r9, r14
	je .L129c50
	lea r11d, [r10 - 1]
	shrx r11d, r11d, r9d
	test r11d, r11d
	je .L129c00
.L129c77:
	movabs rdx, GAME_FFF0AE08
	mov qword ptr [rax + rdx], rcx
	xor eax, eax
.L129c87:
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	ret
.L129c8f:
	vpcmpeqd ymm0, ymm0, ymm0
	mov eax, 1
	mov dword ptr [rdi + 1608], 4294967295
	vmovdqu ymmword ptr [rdi], ymm0
	vmovdqu ymmword ptr [rdi + 32], ymm0
	vmovdqu ymmword ptr [rdi + 64], ymm0
	vmovdqu ymmword ptr [rdi + 96], ymm0
	vmovdqu ymmword ptr [rdi + 128], ymm0
	vmovdqu ymmword ptr [rdi + 160], ymm0
	vmovdqu ymmword ptr [rdi + 192], ymm0
	vmovdqu ymmword ptr [rdi + 224], ymm0
	vmovdqu ymmword ptr [rdi + 256], ymm0
	vmovdqu ymmword ptr [rdi + 288], ymm0
	vmovdqu ymmword ptr [rdi + 320], ymm0
	vmovdqu ymmword ptr [rdi + 352], ymm0
	vmovdqu ymmword ptr [rdi + 384], ymm0
	vmovdqu ymmword ptr [rdi + 416], ymm0
	vmovdqu ymmword ptr [rdi + 448], ymm0
	vmovdqu ymmword ptr [rdi + 480], ymm0
	test edx, edx
	jle .L129c87
	mov ecx, edx
	xor edx, edx
	jmp .L129d3c
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L129d30:
	inc rdx
	cmp rdx, rcx
	je .L129c87
.L129d3c:
	movzx r8d, byte ptr [rdi + rdx + 1280]
	cmp r8, 9
	ja .L129d30
	movzx r9d, word ptr [rdi + 2*rdx + 512]
	mov esi, 9
	sub rsi, r8
	shlx r8, r9, rsi
	xor r9d, r9d
	add r8, rdi
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L129d70:
	mov byte ptr [r8 + r9], dl
	inc r9
	shrx r10d, r9d, esi
	test r10d, r10d
	je .L129d70
	jmp .L129d30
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
	.size stbi__build_huffman, . - stbi__build_huffman
.endif

// Skips bytes of the picture stream.
.ifndef FROM_C_stbi__skip
	.section .text.stbi__skip,"ax",@progbits
	.globl stbi__skip
	.type stbi__skip,@function
stbi__skip:
	test esi, esi
	je .L129de7
	js .L129dcb
	cmp qword ptr [rdi + 16], 0
	je .L129dd4
	mov rdx, qword ptr [rdi + 200]
	mov rcx, qword ptr [rdi + 192]
	mov eax, esi
	mov r8d, edx
	sub r8d, ecx
	sub eax, r8d
	jle .L129ddb
	mov qword ptr [rdi + 192], rdx
	mov esi, eax
	mov rcx, qword ptr [rdi + 24]
	mov rdi, qword ptr [rdi + 40]
	jmp rcx
.L129dcb:
	mov rax, qword ptr [rdi + 200]
	jmp .L129de0
.L129dd4:
	mov rcx, qword ptr [rdi + 192]
.L129ddb:
	mov eax, esi
	add rax, rcx
.L129de0:
	mov qword ptr [rdi + 192], rax
.L129de7:
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size stbi__skip, . - stbi__skip
.endif

// Checks that a product of three sizes plus one does not overflow.
.ifndef FROM_C_stbi__mad3sizes_valid
	.section .text.stbi__mad3sizes_valid,"ax",@progbits
	.globl stbi__mad3sizes_valid
	.type stbi__mad3sizes_valid,@function
stbi__mad3sizes_valid:
	mov eax, esi
	xor r9d, r9d
	or eax, edi
	js .L129e49
	mov r8d, edx
	test esi, esi
	je .L129e10
	mov eax, 2147483647
	xor edx, edx
	xor r9d, r9d
	div esi
	cmp eax, edi
	jl .L129e49
.L129e10:
	imul esi, edi
	mov r9d, 0
	mov eax, esi
	or eax, r8d
	js .L129e49
	test r8d, r8d
	je .L129e36
	mov eax, 2147483647
	xor edx, edx
	xor r9d, r9d
	div r8d
	cmp eax, esi
	jl .L129e49
.L129e36:
	imul esi, r8d
	xor ecx, 2147483647
	xor r9d, r9d
	cmp ecx, esi
	setge r9b
.L129e49:
	mov eax, r9d
	ret
	int3
	int3
	int3
	.size stbi__mad3sizes_valid, . - stbi__mad3sizes_valid
.endif

// Allocates two sizes multiplied plus an extra after overflow checks.
.ifndef FROM_C_stbi__malloc_mad2
	.section .text.stbi__malloc_mad2,"ax",@progbits
	.globl stbi__malloc_mad2
	.type stbi__malloc_mad2,@function
stbi__malloc_mad2:
	mov eax, esi
	or eax, edi
	js .L129e77
	mov ecx, edx
	test esi, esi
	je .L129e69
	mov eax, 2147483647
	xor edx, edx
	div esi
	cmp eax, edi
	jl .L129e77
.L129e69:
	imul esi, edi
	mov eax, ecx
	xor eax, 2147483647
	cmp eax, esi
	jge .L129e7a
.L129e77:
	xor eax, eax
	ret
.L129e7a:
	add esi, ecx
	movsxd rdi, esi
	jmp malloc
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
	.size stbi__malloc_mad2, . - stbi__malloc_mad2
.endif

// Frees the buffers of the JPEG components.
.ifndef FROM_C_stbi__free_jpeg_components
	.section .text.stbi__free_jpeg_components,"ax",@progbits
	.globl stbi__free_jpeg_components
	.type stbi__free_jpeg_components,@function
stbi__free_jpeg_components:
	test esi, esi
	jle .L129f27
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov eax, esi
	mov rbx, rdi
	xor r15d, r15d
	shl rax, 5
	add rbx, 18160
	lea r14, [rax + 2*rax]
	jmp .L129ec9
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L129ec0:
	add r15, 96
	cmp r14, r15
	je .L129f1d
.L129ec9:
	mov rdi, qword ptr [rbx + r15 - 24]
	test rdi, rdi
	je .L129ee3
	call free
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx + r15 - 32], xmm0
.L129ee3:
	mov rdi, qword ptr [rbx + r15 - 16]
	test rdi, rdi
	je .L129f03
	call free
	mov qword ptr [rbx + r15 - 16], 0
	mov qword ptr [rbx + r15], 0
.L129f03:
	mov rdi, qword ptr [rbx + r15 - 8]
	test rdi, rdi
	je .L129ec0
	call free
	mov qword ptr [rbx + r15 - 8], 0
	jmp .L129ec0
.L129f1d:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
.L129f27:
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size stbi__free_jpeg_components, . - stbi__free_jpeg_components
.endif

// Allocates three sizes multiplied plus an extra after overflow checks.
.ifndef FROM_C_stbi__malloc_mad3
	.section .text.stbi__malloc_mad3,"ax",@progbits
	.globl stbi__malloc_mad3
	.type stbi__malloc_mad3,@function
stbi__malloc_mad3:
	mov eax, esi
	or eax, edi
	js .L129f76
	mov r8d, edx
	test esi, esi
	je .L129f4a
	mov eax, 2147483647
	xor edx, edx
	div esi
	cmp eax, edi
	jl .L129f76
.L129f4a:
	imul esi, edi
	mov eax, esi
	or eax, r8d
	js .L129f76
	test r8d, r8d
	je .L129f67
	mov eax, 2147483647
	xor edx, edx
	div r8d
	cmp eax, esi
	jl .L129f76
.L129f67:
	imul esi, r8d
	mov eax, ecx
	xor eax, 2147483647
	cmp eax, esi
	jge .L129f79
.L129f76:
	xor eax, eax
	ret
.L129f79:
	add esi, ecx
	movsxd rdi, esi
	jmp malloc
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
	.size stbi__malloc_mad3, . - stbi__malloc_mad3
.endif

// Walks the PNG chunks and decodes the picture.
.ifndef FROM_C_stbi__parse_png_file
	.section .text.stbi__parse_png_file,"ax",@progbits
	.globl stbi__parse_png_file
	.type stbi__parse_png_file,@function
stbi__parse_png_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 5368
	mov byte ptr [rbp - 74], 0
	mov word ptr [rbp - 76], 0
	lea rax, [rdi + 8]
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rbp - 176], edx
	lea rdx, [rip + pointer_1bd4d0]
.if GAME_VERSION == 1002
	movabs r14, -328464
.else
	movabs r14, -328512
.endif
	mov dword ptr [rbp - 96], esi
	mov r12, rdi
	mov r15d, 8
	mov rbx, qword ptr [rdi]
	mov qword ptr [rbp - 88], rax
	mov dword ptr [rdi + 36], 0
	vmovdqu xmmword ptr [rdi + 8], xmm0
	mov qword ptr [rdi + 24], 0
	add r14, rdx
	lea rax, [rbx + 56]
	lea rcx, [rbx + 57]
	mov qword ptr [rbp - 120], rax
	mov qword ptr [rbp - 64], rcx
	mov rcx, qword ptr [rbx + 192]
	mov rax, qword ptr [rbx + 200]
	mov r13, qword ptr [rbp - 120]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L12a020:
	cmp rcx, rax
	jae .L12a040
	lea rsi, [rcx + 1]
	mov qword ptr [rbx + 192], rsi
	movzx edx, byte ptr [rcx]
	mov rcx, rsi
	jmp .L12a09f
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12a040:
	cmp dword ptr [rbx + 48], 0
	je .L12a079
	mov rdi, qword ptr [rbx + 40]
	mov edx, dword ptr [rbx + 52]
	mov rsi, r13
	call qword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 192]
	sub ecx, dword ptr [rbx + 208]
	add dword ptr [rbx + 184], ecx
	test eax, eax
	je .L12a07d
	movzx edx, byte ptr [r13]
	mov rcx, qword ptr [rbp - 64]
	cdqe
	add rax, r13
	jmp .L12a091
.L12a079:
	xor edx, edx
	jmp .L12a09f
.L12a07d:
	mov rcx, qword ptr [rbp - 64]
	mov dword ptr [rbx + 48], 0
	mov byte ptr [rbx + 56], 0
	xor edx, edx
	mov rax, rcx
.L12a091:
	mov qword ptr [rbx + 200], rax
	mov qword ptr [rbx + 192], rcx
.L12a09f:
	cmp dl, byte ptr [r14]
	jne .L12a120
	inc r14
	dec r15
	jne .L12a020
	cmp dword ptr [rbp - 96], 1
	mov qword ptr [rbp - 72], r12
	mov r12d, 1
	je .L12a145
	xor eax, eax
	movabs rcx, GAME_FFF0A742
	mov dword ptr [rbp - 56], 1
	mov dword ptr [rbp - 144], 0
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 128], rax
	lea rax, [rip + pointer_1bd4d0]
	add rcx, rax
	xor eax, eax
	mov qword ptr [rbp - 136], rax
	xor eax, eax
	mov qword ptr [rbp - 160], rcx
	mov qword ptr [rbp - 152], rax
	xor eax, eax
	mov qword ptr [rbp - 104], rax
	xor eax, eax
	mov qword ptr [rbp - 184], rax
	jmp .L12a180
.L12a120:
	movabs rax, GAME_FFF09E70
.L12a12a:
	lea rdx, [rip + pointer_1bd4d0]
	movabs rcx, GAME_FFF0AE08
	add rax, rdx
	mov qword ptr [rdx + rcx], rax
.L12a142:
	xor r12d, r12d
.L12a145:
	mov eax, r12d
	add rsp, 5368
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L12a15a:
	mov dword ptr [rbp - 56], 0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12a170:
	mov rdi, rbx
	call stbi__get16be
	mov rdi, rbx
	call stbi__get16be
.L12a180:
	mov rdi, rbx
	call stbi__get16be
	mov r12d, eax
	mov rdi, rbx
	shl r12d, 16
	call stbi__get16be
	mov r15d, eax
	mov eax, r12d
	mov rdi, rbx
	or eax, r15d
	mov qword ptr [rbp - 112], rax
	call stbi__get16be
	mov r14d, eax
	mov rdi, rbx
	mov r13d, eax
	shl r14d, 16
	call stbi__get16be
	or eax, r14d
	cmp eax, 1229472849
	jle .L12a310
	cmp eax, 1229472850
	je .L12a407
	mov ecx, dword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 112]
	cmp eax, 1347179589
	je .L12a4a4
	cmp eax, 1951551059
	jne .L12a717
	test ecx, ecx
	jne .L12abb1
	mov rax, qword ptr [rbp - 88]
	cmp qword ptr [rax], 0
	jne .L12abde
	cmp byte ptr [rbp - 44], 0
	je .L12a833
	cmp dword ptr [rbp - 96], 2
	mov r13, qword ptr [rbp - 120]
	je .L12ac6f
	mov rax, qword ptr [rbp - 152]
	test eax, eax
	je .L12ac81
	cmp eax, edi
	jb .L12ac33
	mov al, 4
	mov dword ptr [rbp - 44], eax
	test edi, edi
	je .L12a15a
	mov rcx, qword ptr [rbx + 192]
	mov rax, qword ptr [rbx + 200]
	add r15d, r12d
	xor r14d, r14d
	mov dword ptr [rbp - 56], 0
	shl r15, 2
	jmp .L12a29b
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12a270:
	lea rsi, [rcx + 1]
	mov qword ptr [rbx + 192], rsi
	movzx edx, byte ptr [rcx]
	mov rcx, rsi
.L12a281:
	mov esi, r14d
	add r14, 4
	and esi, -4
	mov byte ptr [rbp + rsi - 1293], dl
	cmp r15, r14
	je .L12a170
.L12a29b:
	cmp rcx, rax
	jb .L12a270
	cmp dword ptr [rbx + 48], 0
	je .L12a2d9
	mov rdi, qword ptr [rbx + 40]
	mov edx, dword ptr [rbx + 52]
	mov rsi, r13
	call qword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 192]
	sub ecx, dword ptr [rbx + 208]
	add dword ptr [rbx + 184], ecx
	test eax, eax
	je .L12a2dd
	movzx edx, byte ptr [r13]
	mov rcx, qword ptr [rbp - 64]
	cdqe
	add rax, r13
	jmp .L12a2f1
.L12a2d9:
	xor edx, edx
	jmp .L12a281
.L12a2dd:
	mov rcx, qword ptr [rbp - 64]
	mov dword ptr [rbx + 48], 0
	mov byte ptr [rbx + 56], 0
	xor edx, edx
	mov rax, rcx
.L12a2f1:
	mov qword ptr [rbx + 200], rax
	mov qword ptr [rbx + 192], rcx
	jmp .L12a281
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12a310:
	cmp eax, 1130840649
	je .L12a6bd
	mov ecx, dword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 112]
	cmp eax, 1229209940
	jne .L12a70c
	mov eax, dword ptr [rbp - 44]
	test ecx, ecx
	mov rcx, qword ptr [rbp - 104]
	jne .L12abb1
	test al, al
	je .L12a34d
	cmp dword ptr [rbp - 152], 0
	je .L12abed
.L12a34d:
	cmp dword ptr [rbp - 96], 2
	je .L12ac0b
	cmp edi, 1073741825
	jae .L12ac24
	mov eax, edi
	xor r12d, r12d
	xor eax, 2147483647
	cmp eax, ecx
	jl .L12a145
	mov eax, dword ptr [rbp - 144]
	lea r15d, [rdi + rcx]
	cmp r15d, eax
	jbe .L12a7ac
	cmp edi, 4097
	mov r14d, 4096
	cmovae r14d, edi
	test eax, eax
	cmovne r14d, eax
	cmp r15d, r14d
	jbe .L12a3c5
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12a3b0:
	cmp r14d, 1073741824
	jae .L12ab55
	add r14d, r14d
	cmp r15d, r14d
	ja .L12a3b0
.L12a3c5:
	mov r13, qword ptr [rbp - 88]
	mov esi, eax
	mov edx, r14d
	mov rdi, qword ptr [r13]
	call stbi__realloc_sized
	test rax, rax
	je .L12b269
	mov rcx, qword ptr [rbp - 104]
	mov rdi, qword ptr [rbp - 112]
	mov qword ptr [r13], rax
	mov dword ptr [rbp - 144], r14d
	test edi, edi
	jne .L12a7bb
.L12a3fb:
	mov dword ptr [rbp - 56], 0
	jmp .L12a8ca
.L12a407:
	cmp dword ptr [rbp - 56], 0
	mov rax, qword ptr [rbp - 112]
	je .L12abc0
	cmp eax, 13
	jne .L12abcf
	mov rdi, rbx
	call stbi__get16be
	mov r14d, eax
	mov rdi, rbx
	shl r14d, 16
	call stbi__get16be
	or eax, r14d
	mov rdi, rbx
	mov dword ptr [rbx], eax
	call stbi__get16be
	mov r14d, eax
	mov rdi, rbx
	shl r14d, 16
	call stbi__get16be
	or eax, r14d
	mov dword ptr [rbx + 4], eax
	cmp eax, 4097
	jae .L12ab46
	cmp dword ptr [rbx], 4097
	jae .L12ab46
	mov rax, qword ptr [rbx + 192]
	mov rcx, qword ptr [rbx + 200]
	cmp rax, rcx
	jae .L12a760
	lea rdx, [rax + 1]
	mov r15, qword ptr [rbp - 72]
	mov r14, qword ptr [rbp - 120]
	mov r12, qword ptr [rbp - 64]
	mov qword ptr [rbx + 192], rdx
	movzx eax, byte ptr [rax]
	jmp .L12a911
.L12a4a4:
	mov r12, qword ptr [rbp - 120]
	test ecx, ecx
	jne .L12abb1
	cmp edi, 769
	jae .L12ab7c
	movzx eax, r15w
	imul eax, eax, 43691
	shr eax, 17
	mov qword ptr [rbp - 152], rax
	lea eax, [rax + 2*rax]
	cmp eax, edi
	jne .L12ab7c
	cmp r15w, 3
	jb .L12a15a
	mov r14, qword ptr [rbp - 152]
	mov rcx, qword ptr [rbx + 192]
	mov rax, qword ptr [rbx + 200]
	mov r13, qword ptr [rbp - 64]
	mov dword ptr [rbp - 56], 0
	cmp r14d, 1
	adc r14d, 0
	xor r15d, r15d
	jmp .L12a54e
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12a520:
	lea rsi, [rcx + 1]
	mov qword ptr [rbx + 192], rsi
	movzx edx, byte ptr [rcx]
	mov rcx, rsi
.L12a531:
	mov byte ptr [rbp + 4*r15 - 1294], dl
	mov byte ptr [rbp + 4*r15 - 1293], -1
	inc r15
	cmp r14, r15
	je .L12a170
.L12a54e:
	cmp rcx, rax
	jae .L12a570
	lea rsi, [rcx + 1]
	mov qword ptr [rbx + 192], rsi
	movzx edx, byte ptr [rcx]
	mov rcx, rsi
	jmp .L12a5ca
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12a570:
	cmp dword ptr [rbx + 48], 0
	je .L12a5a5
	mov rdi, qword ptr [rbx + 40]
	mov edx, dword ptr [rbx + 52]
	mov rsi, r12
	call qword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 192]
	sub ecx, dword ptr [rbx + 208]
	add dword ptr [rbx + 184], ecx
	test eax, eax
	je .L12a5a9
	movzx edx, byte ptr [r12]
	cdqe
	add rax, r12
	jmp .L12a5b9
.L12a5a5:
	xor edx, edx
	jmp .L12a5ca
.L12a5a9:
	mov dword ptr [rbx + 48], 0
	mov byte ptr [rbx + 56], 0
	xor edx, edx
	mov rax, r13
.L12a5b9:
	mov rcx, r13
	mov qword ptr [rbx + 200], rax
	mov qword ptr [rbx + 192], r13
.L12a5ca:
	mov byte ptr [rbp + 4*r15 - 1296], dl
	cmp rcx, rax
	jae .L12a5f0
	lea rsi, [rcx + 1]
	mov qword ptr [rbx + 192], rsi
	movzx edx, byte ptr [rcx]
	mov rcx, rsi
	jmp .L12a64a
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L12a5f0:
	cmp dword ptr [rbx + 48], 0
	je .L12a625
	mov rdi, qword ptr [rbx + 40]
	mov edx, dword ptr [rbx + 52]
	mov rsi, r12
	call qword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 192]
	sub ecx, dword ptr [rbx + 208]
	add dword ptr [rbx + 184], ecx
	test eax, eax
	je .L12a629
	movzx edx, byte ptr [r12]
	cdqe
	add rax, r12
	jmp .L12a639
.L12a625:
	xor edx, edx
	jmp .L12a64a
.L12a629:
	mov dword ptr [rbx + 48], 0
	mov byte ptr [rbx + 56], 0
	xor edx, edx
	mov rax, r13
.L12a639:
	mov rcx, r13
	mov qword ptr [rbx + 200], rax
	mov qword ptr [rbx + 192], r13
.L12a64a:
	mov byte ptr [rbp + 4*r15 - 1295], dl
	cmp rcx, rax
	jb .L12a520
	cmp dword ptr [rbx + 48], 0
	je .L12a690
	mov rdi, qword ptr [rbx + 40]
	mov edx, dword ptr [rbx + 52]
	mov rsi, r12
	call qword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 192]
	sub ecx, dword ptr [rbx + 208]
	add dword ptr [rbx + 184], ecx
	test eax, eax
	je .L12a697
	movzx edx, byte ptr [r12]
	cdqe
	add rax, r12
	jmp .L12a6a7
.L12a690:
	xor edx, edx
	jmp .L12a531
.L12a697:
	mov dword ptr [rbx + 48], 0
	mov byte ptr [rbx + 56], 0
	xor edx, edx
	mov rax, r13
.L12a6a7:
	mov rcx, r13
	mov qword ptr [rbx + 200], rax
	mov qword ptr [rbx + 192], r13
	jmp .L12a531
.L12a6bd:
	mov rax, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 112]
	mov dword ptr [rax + 36], 1
	test edi, edi
	je .L12a170
	js .L12a8dd
	cmp qword ptr [rbx + 16], 0
	je .L12a748
.L12a6e1:
	mov rcx, qword ptr [rbx + 200]
	mov rax, qword ptr [rbx + 192]
	mov esi, edi
	mov edx, ecx
	sub edx, eax
	sub esi, edx
	jle .L12a74f
	mov qword ptr [rbx + 192], rcx
	mov rdi, qword ptr [rbx + 40]
	call qword ptr [rbx + 24]
	jmp .L12a170
.L12a70c:
	cmp eax, 1229278788
	je .L12aba9
.L12a717:
	test ecx, ecx
	jne .L12abb1
	test r13d, 8192
	je .L12abfc
	test edi, edi
	je .L12a15a
	js .L12a8d6
	mov dword ptr [rbp - 56], 0
	cmp qword ptr [rbx + 16], 0
	jne .L12a6e1
.L12a748:
	mov rax, qword ptr [rbx + 192]
.L12a74f:
	mov ecx, edi
	add rcx, rax
	mov qword ptr [rbx + 192], rcx
	jmp .L12a170
.L12a760:
	cmp dword ptr [rbx + 48], 0
	mov r15, qword ptr [rbp - 72]
	mov r14, qword ptr [rbp - 120]
	mov r12, qword ptr [rbp - 64]
	je .L12ac9f
	mov rdi, qword ptr [rbx + 40]
	mov edx, dword ptr [rbx + 52]
	mov rsi, r14
	call qword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 192]
	sub ecx, dword ptr [rbx + 208]
	add dword ptr [rbx + 184], ecx
	test eax, eax
	je .L12a8f0
	movsxd rcx, eax
	movzx eax, byte ptr [r14]
	add rcx, r14
	jmp .L12a900
.L12a7ac:
	mov rax, qword ptr [rbp - 88]
	mov rax, qword ptr [rax]
	test edi, edi
	je .L12a3fb
.L12a7bb:
	mov ecx, ecx
	mov rsi, qword ptr [rbx + 192]
	mov dword ptr [rbp - 56], 0
	add rax, rcx
	mov rcx, qword ptr [rbx + 200]
	sub rcx, rsi
	cmp qword ptr [rbx + 16], 0
	je .L12a8ac
	mov r14d, edi
	sub r14d, ecx
	jle .L12a8ac
	movsxd r13, ecx
	mov rdi, rax
	mov r12, rax
	mov rdx, r13
	call memcpy_import
	mov rdi, qword ptr [rbx + 40]
	add r12, r13
	mov edx, r14d
	mov rsi, r12
	call qword ptr [rbx + 16]
	mov rcx, qword ptr [rbx + 200]
	mov qword ptr [rbx + 192], rcx
	mov ecx, r15d
	mov qword ptr [rbp - 104], rcx
	cmp eax, r14d
	je .L12a170
	jmp .L12ac90
.L12a833:
	mov eax, dword ptr [rbx + 8]
	test al, 1
	je .L12aed2
	lea ecx, [rax + rax]
	cmp ecx, edi
	jne .L12ac33
	cmp dword ptr [rbp - 96], 2
	je .L12aee1
	mov r15, qword ptr [rbp - 72]
	cmp dword ptr [r15 + 32], 16
	jne .L12a999
	mov cl, 1
	mov qword ptr [rbp - 184], rcx
	test eax, eax
	jle .L12a9e2
	xor r14d, r14d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12a880:
	mov rdi, rbx
	call stbi__get16be
	mov word ptr [rbp + 2*r14 - 214], ax
	cmp r14, 1
	ja .L12a9e2
	movsxd rax, dword ptr [rbx + 8]
	inc r14
	cmp r14, rax
	jl .L12a880
	jmp .L12a9e2
.L12a8ac:
	mov r14d, edi
	cmp rcx, r14
	jl .L12ac90
	mov rdi, rax
	mov rdx, r14
	call memcpy_import
	add qword ptr [rbx + 192], r14
.L12a8ca:
	mov eax, r15d
	mov qword ptr [rbp - 104], rax
	jmp .L12a170
.L12a8d6:
	mov dword ptr [rbp - 56], 0
.L12a8dd:
	mov rax, qword ptr [rbx + 200]
	mov qword ptr [rbx + 192], rax
	jmp .L12a170
.L12a8f0:
	mov dword ptr [rbx + 48], 0
	mov byte ptr [rbx + 56], 0
	xor eax, eax
	mov rcx, r12
.L12a900:
	mov rdx, r12
	mov qword ptr [rbx + 200], rcx
	mov qword ptr [rbx + 192], r12
.L12a911:
	movzx eax, al
	mov dword ptr [r15 + 32], eax
	cmp al, 16
	ja .L12aef1
	mov esi, 65814
	bt esi, eax
	jae .L12aef1
	cmp rdx, rcx
	jae .L12a951
	lea rax, [rdx + 1]
	mov qword ptr [rbx + 192], rax
	movzx r14d, byte ptr [rdx]
	cmp r14b, 7
	jb .L12aa1e
	jmp .L12ab8b
.L12a951:
	cmp dword ptr [rbx + 48], 0
	je .L12a988
	mov rdi, qword ptr [rbx + 40]
	mov edx, dword ptr [rbx + 52]
	mov rsi, r14
	call qword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 192]
	sub ecx, dword ptr [rbx + 208]
	add dword ptr [rbx + 184], ecx
	test eax, eax
	je .L12a9f5
	cdqe
	add rax, r14
	movzx r14d, byte ptr [r14]
	.byte 0xe9,0x7e,0x00,0x00,0x00
.L12a988:
	xor ecx, ecx
	xor r14d, r14d
	mov qword ptr [rbp - 136], rcx
	jmp .L12aa63
.L12a999:
	mov cl, 1
	mov qword ptr [rbp - 184], rcx
	test eax, eax
	jle .L12a9e2
	xor r14d, r14d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L12a9b0:
	mov rdi, rbx
	call stbi__get16be
	mov ecx, eax
	movsxd rax, dword ptr [r15 + 32]
	mov rdx, qword ptr [rbp - 160]
	movzx eax, byte ptr [rax + rdx]
	mul cl
	mov byte ptr [rbp + r14 - 76], al
	cmp r14, 1
	ja .L12a9e2
	movsxd rax, dword ptr [rbx + 8]
	inc r14
	cmp r14, rax
	jl .L12a9b0
.L12a9e2:
	mov dword ptr [rbp - 56], 0
	mov dword ptr [rbp - 44], 0
	jmp .L12a170
.L12a9f5:
	mov dword ptr [rbx + 48], 0
	mov byte ptr [rbx + 56], 0
	xor r14d, r14d
	mov rax, r12
	mov qword ptr [rbx + 200], rax
	mov qword ptr [rbx + 192], r12
	cmp r14b, 7
	jae .L12ab8b
.L12aa1e:
	cmp r14b, 3
	jne .L12aa4a
	mov eax, dword ptr [r15 + 32]
	cmp eax, 16
	je .L12ab8b
	mov ecx, 3
	mov r14b, 3
	mov r15b, 3
	mov qword ptr [rbp - 136], rcx
	cmp eax, 7
	jle .L12aa6c
	jmp .L12aa7e
.L12aa4a:
	test r14b, 1
	jne .L12ab8b
	movzx eax, r14b
	mov qword ptr [rbp - 136], rax
	mov eax, dword ptr [r15 + 32]
.L12aa63:
	mov r15d, dword ptr [rbp - 44]
	cmp eax, 7
	jg .L12aa7e
.L12aa6c:
	test r14b, r14b
	je .L12aa7e
	movzx eax, r14b
	cmp eax, 3
	jne .L12ab8b
.L12aa7e:
	mov rdi, rbx
	call stbi__get8
	test al, al
	jne .L12ac42
	mov rdi, rbx
	call stbi__get8
	test al, al
	jne .L12ac51
	mov rdi, rbx
	call stbi__get8
	cmp al, 2
	jae .L12ac60
	mov esi, dword ptr [rbx]
	test esi, esi
	je .L12ab9a
	mov ecx, dword ptr [rbx + 4]
	test ecx, ecx
	je .L12ab9a
	movzx edi, al
	mov qword ptr [rbp - 128], rdi
	test r15b, r15b
	je .L12ab09
	mov eax, 1073741824
	xor edx, edx
	mov dword ptr [rbx + 8], 1
	div esi
	shr eax, 2
	cmp eax, ecx
	jb .L12ab46
	mov edx, 1024
	lea rdi, [rbp - 1296]
	xor esi, esi
	mov dword ptr [rbp - 44], r15d
	mov dword ptr [rbp - 56], 0
	call memset
	jmp .L12a170
.L12ab09:
	mov rax, qword ptr [rbp - 136]
	and eax, 2
	xor edx, edx
	cmp r14b, 4
	setae dl
	lea edi, [rdx + rax + 1]
	mov eax, 1073741824
	xor edx, edx
	mov dword ptr [rbx + 8], edi
	div esi
	xor edx, edx
	div edi
	mov dword ptr [rbp - 56], 0
	mov dword ptr [rbp - 44], 0
	cmp eax, ecx
	jae .L12a170
.L12ab46:
	movabs rax, GAME_FFF0A07E
	jmp .L12a12a
.L12ab55:
	movabs rax, GAME_FFF0A35C
.L12ab5f:
	lea rdx, [rip + pointer_1bd4d0]
	movabs rcx, GAME_FFF0AE08
	add rax, rdx
	mov qword ptr [rdx + rcx], rax
	jmp .L12a145
.L12ab7c:
	movabs rax, GAME_FFF09FF8
	jmp .L12a12a
.L12ab8b:
	movabs rax, GAME_FFF09DC8
	jmp .L12a12a
.L12ab9a:
	movabs rax, GAME_FFF09D7C
	jmp .L12a12a
.L12aba9:
	test ecx, ecx
	je .L12acb6
.L12abb1:
	movabs rax, GAME_FFF09EFE
	jmp .L12a12a
.L12abc0:
	movabs rax, GAME_FFF0A5D0
	jmp .L12a12a
.L12abcf:
	movabs rax, GAME_FFF0A657
	jmp .L12a12a
.L12abde:
	movabs rax, GAME_FFF0A31B
	jmp .L12a12a
.L12abed:
	movabs rax, GAME_FFF0A13E
	jmp .L12a12a
.L12abfc:
	movabs rax, GAME_FFF0A08E
	jmp .L12a12a
.L12ac0b:
	mov r12d, 1
	test al, al
	je .L12a145
	movzx eax, al
	mov dword ptr [rbx + 8], eax
	jmp .L12a145
.L12ac24:
	movabs rax, GAME_FFF0A35C
	jmp .L12a12a
.L12ac33:
	movabs rax, GAME_FFF0A1FB
	jmp .L12a12a
.L12ac42:
	movabs rax, GAME_FFF0A16D
	jmp .L12a12a
.L12ac51:
	movabs rax, GAME_FFF09EEC
	jmp .L12a12a
.L12ac60:
	movabs rax, GAME_FFF0A129
	jmp .L12a12a
.L12ac6f:
	mov dword ptr [rbx + 8], 4
	mov r12d, 1
	jmp .L12a145
.L12ac81:
	movabs rax, GAME_FFF09E59
	jmp .L12a12a
.L12ac90:
	movabs rax, GAME_FFF09DD2
	jmp .L12a12a
.L12ac9f:
	mov dword ptr [r15 + 32], 0
	movabs rax, GAME_FFF0A19F
	jmp .L12a12a
.L12acb6:
	cmp dword ptr [rbp - 96], 0
	mov r13d, dword ptr [rbp - 176]
	mov r12d, 1
	jne .L12a145
	mov rax, qword ptr [rbp - 88]
	mov r15, qword ptr [rax]
	test r15, r15
	je .L12af00
	mov rcx, qword ptr [rbp - 72]
	mov r14d, dword ptr [rbx + 8]
	mov eax, dword ptr [rcx + 32]
	imul eax, dword ptr [rbx]
	mov r12d, dword ptr [rcx + 36]
	mov ecx, dword ptr [rbx + 4]
	imul r14d, ecx
	add eax, 7
	shr eax, 3
	imul r14d, eax
	add r14d, ecx
	movsxd rdi, r14d
	call malloc
	test rax, rax
	je .L12af1b
	movsxd rcx, dword ptr [rbp - 104]
	xor r8d, r8d
	test r12d, r12d
	mov qword ptr [rbp - 5400], r15
	lea rdi, [rbp - 5400]
	mov rsi, rax
	mov edx, r14d
	sete r8b
	add rcx, r15
	mov qword ptr [rbp - 5392], rcx
	mov ecx, 1
	call stbi__do_zlib
	test eax, eax
	je .L12af0f
	mov r15d, dword ptr [rbp - 5368]
	mov rax, qword ptr [rbp - 5360]
	mov r14, qword ptr [rbp - 72]
	xor r12d, r12d
	mov qword ptr [r14 + 16], rax
	test rax, rax
	je .L12a145
	mov rdi, qword ptr [r14 + 8]
	sub r15d, eax
	call free
	mov qword ptr [r14 + 8], 0
	cmp byte ptr [rbp - 184], 0
	mov eax, dword ptr [rbx + 8]
	lea edx, [rax + 1]
	cmovne eax, edx
	cmp r13d, 3
	mov ecx, edx
	cmove ecx, eax
	cmp byte ptr [rbp - 44], 0
	cmovne ecx, eax
	cmp edx, r13d
	cmovne ecx, eax
	mov dword ptr [rbx + 12], ecx
	mov r10d, dword ptr [r14 + 32]
	mov rax, qword ptr [r14]
	mov rsi, qword ptr [r14 + 16]
	cmp r10d, 16
	mov r8d, dword ptr [rax]
	mov r9d, dword ptr [rax + 4]
	sete dil
	cmp dword ptr [rbp - 128], 0
	je .L12b134
	mov eax, r9d
	mov dword ptr [rbp - 172], r15d
	mov qword ptr [rbp - 208], rsi
	mov qword ptr [rbp - 240], r10
	or eax, r8d
	js .L12b269
	test r9d, r9d
	je .L12ae0e
	mov eax, 2147483647
	xor edx, edx
	div r9d
	cmp eax, r8d
	jl .L12b269
.L12ae0e:
	imul r9d, r8d
	shlx esi, ecx, edi
	mov eax, r9d
	or eax, esi
	js .L12b269
	test esi, esi
	je .L12ae38
	mov eax, 2147483647
	xor edx, edx
	div esi
	cmp eax, r9d
	jl .L12b269
.L12ae38:
	imul r9d, esi
	mov dword ptr [rbp - 168], ecx
	mov dword ptr [rbp - 164], esi
	movsxd rdi, r9d
	call malloc
	mov edx, dword ptr [rbp - 164]
	mov ecx, dword ptr [rbp - 168]
	mov qword ptr [rbp - 192], rax
	test rax, rax
	je .L12b269
	movsxd rax, edx
	movabs r10, GAME_FFF0AAB0
	lea rdi, [rip + pointer_1bd4d0]
	movabs r11, GAME_FFF0AAF0
	movabs rdx, GAME_FFF0AAD0
	movabs rsi, GAME_FFF0AB10
	xor r9d, r9d
	add r10, rdi
	add r11, rdi
	add rdx, rdi
	add rsi, rdi
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 264], rdx
	mov qword ptr [rbp - 256], rsi
	mov qword ptr [rbp - 232], r10
	mov qword ptr [rbp - 224], r11
	jmp .L12af89
.L12aed2:
	movabs rax, GAME_FFF0A02D
	jmp .L12a12a
.L12aee1:
	inc eax
	mov r12d, 1
	mov dword ptr [rbx + 8], eax
	jmp .L12a145
.L12aef1:
	movabs rax, GAME_FFF0A19F
	jmp .L12a12a
.L12af00:
	movabs rax, GAME_FFF09DDC
	jmp .L12a12a
.L12af0f:
	mov rdi, qword ptr [rbp - 5360]
	call free
.L12af1b:
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rax + 16], 0
	jmp .L12a142
.L12af2c:
	mov r14d, dword ptr [rbp - 196]
	mov rax, qword ptr [rbp - 72]
	add r14d, 7
	mov rdi, qword ptr [rax + 24]
	sar r14d, 3
	inc r14d
	imul r14d, dword ptr [rbp - 128]
	call free
	mov eax, r14d
	sub dword ptr [rbp - 172], r14d
	mov ecx, dword ptr [rbp - 168]
	mov r9, qword ptr [rbp - 248]
	mov r10, qword ptr [rbp - 232]
	mov r11, qword ptr [rbp - 224]
	add qword ptr [rbp - 208], rax
.L12af7c:
	inc r9
	cmp r9, 7
	je .L12b197
.L12af89:
	mov rax, qword ptr [rbp - 72]
	movsxd r13, dword ptr [r11 + 4*r9]
	xor edx, edx
	mov rdi, qword ptr [rax]
	movsxd rax, dword ptr [r10 + 4*r9]
	mov esi, eax
	mov qword ptr [rbp - 144], rax
	not esi
	add esi, dword ptr [rdi]
	add esi, r13d
	mov eax, esi
	div r13d
	mov r15, qword ptr [rbp - 264]
	xor edx, edx
	mov r8d, dword ptr [r15 + 4*r9]
	mov dword ptr [rbp - 88], r8d
	not r8d
	add r8d, dword ptr [rdi + 4]
	mov dword ptr [rbp - 160], eax
	mov rax, qword ptr [rbp - 256]
	mov r14d, dword ptr [rax + 4*r9]
	add r8d, r14d
	mov eax, r8d
	div r14d
	mov dword ptr [rbp - 128], eax
	cmp r13d, esi
	ja .L12af7c
	cmp r14d, r8d
	ja .L12af7c
	mov r8d, dword ptr [rbp - 160]
	mov rax, qword ptr [rbp - 240]
	mov r15, r13
	mov r13d, dword ptr [rbp - 128]
	mov rsi, qword ptr [rbp - 208]
	mov qword ptr [rbp - 248], r9
	mov edx, r8d
	mov r9d, r13d
	imul edx, eax
	imul edx, dword ptr [rdi + 8]
	mov rdi, qword ptr [rbp - 72]
	mov dword ptr [rbp - 196], edx
	mov edx, dword ptr [rbp - 172]
	push qword ptr [rbp - 136]
	push rax
	call stbi__create_png_image
	add rsp, 16
	test eax, eax
	je .L12b278
	mov rdx, qword ptr [rbp - 64]
	test r13d, r13d
	jle .L12af2c
	mov eax, dword ptr [rbp - 128]
	mov ecx, dword ptr [rbp - 88]
	mov r13, r15
	movsxd rsi, dword ptr [rbp - 160]
	imul r13, rdx
	mov qword ptr [rbp - 104], rax
	mov rax, qword ptr [rbp - 144]
	mov qword ptr [rbp - 56], rsi
	imul rax, rdx
	add rax, qword ptr [rbp - 192]
	mov qword ptr [rbp - 144], rax
	mov eax, dword ptr [rbp - 164]
	imul ecx, eax
	imul r14d, eax
	xor eax, eax
	mov qword ptr [rbp - 96], rax
	mov dword ptr [rbp - 88], ecx
	mov dword ptr [rbp - 152], r14d
	jmp .L12b0ca
.L12b0a7:
	mov r14d, dword ptr [rbp - 152]
	mov rcx, qword ptr [rbp - 96]
	add dword ptr [rbp - 88], r14d
	inc rcx
	mov rax, rcx
	mov qword ptr [rbp - 96], rcx
	cmp rcx, qword ptr [rbp - 104]
	jae .L12af2c
.L12b0ca:
	cmp dword ptr [rbp - 160], 0
	jle .L12b0a7
	mov rcx, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 96]
	xor r15d, r15d
	mov rax, qword ptr [rcx]
	mov rcx, qword ptr [rcx + 24]
	imul rdi, rsi
	mov r14d, dword ptr [rax]
	imul r14d, dword ptr [rbp - 88]
	mov qword ptr [rbp - 120], rcx
	mov qword ptr [rbp - 112], rdi
	add r14, qword ptr [rbp - 144]
.L12b100:
	mov rax, qword ptr [rbp - 112]
	mov rdi, r14
	lea rsi, [r15 + rax]
	imul rsi, rdx
	add rsi, qword ptr [rbp - 120]
	mov rdx, qword ptr [rbp - 64]
	call memcpy_import
	mov rsi, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 64]
	inc r15
	add r14, r13
	cmp r15, rsi
	jl .L12b100
	jmp .L12b0a7
.L12b134:
	mov rdi, qword ptr [rbp - 72]
	mov edx, r15d
	push qword ptr [rbp - 136]
	push r10
	call stbi__create_png_image
	add rsp, 16
	test eax, eax
	je .L12a145
	cmp byte ptr [rbp - 184], 0
	je .L12b1af
.L12b15d:
	mov rax, qword ptr [rbp - 72]
	mov edx, dword ptr [rbx + 12]
	cmp dword ptr [rax + 32], 16
	jne .L12b17c
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rbp - 214]
	call stbi__compute_transparency16
	jmp .L12b189
.L12b17c:
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rbp - 76]
	call stbi__compute_transparency
.L12b189:
	cmp byte ptr [rbp - 44], 0
	jne .L12b1b9
	inc dword ptr [rbx + 8]
	jmp .L12b2ea
.L12b197:
	mov rax, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 192]
	mov qword ptr [rax + 24], rcx
	cmp byte ptr [rbp - 184], 0
	jne .L12b15d
.L12b1af:
	cmp byte ptr [rbp - 44], 0
	je .L12b2ea
.L12b1b9:
	mov eax, dword ptr [rbp - 176]
	movzx r14d, byte ptr [rbp - 44]
	mov rcx, qword ptr [rbp - 72]
	cmp eax, 3
	mov dword ptr [rbx + 8], r14d
	cmovge r14d, eax
	mov dword ptr [rbx + 12], r14d
	mov rax, qword ptr [rcx]
	mov r15d, dword ptr [rax + 4]
	imul r15d, dword ptr [rax]
	mov eax, r15d
	or eax, r14d
	js .L12b269
	mov eax, 2147483647
	xor edx, edx
	div r14d
	cmp eax, r15d
	jl .L12b269
	mov rax, qword ptr [rbp - 72]
	mov ecx, r15d
	imul ecx, r14d
	mov r13, qword ptr [rax + 24]
	movsxd rdi, ecx
	call malloc
	mov qword ptr [rbp - 64], rax
	test rax, rax
	je .L12b269
	cmp r14d, 3
	jne .L12b289
	test r15d, r15d
	je .L12b2d3
	mov rdx, qword ptr [rbp - 64]
	mov eax, r15d
	xor ecx, ecx
.L12b231:
	movzx esi, byte ptr [r13 + rcx]
	inc rcx
	movzx edi, byte ptr [rbp + 4*rsi - 1296]
	movzx r8d, byte ptr [rbp + 4*rsi - 1295]
	movzx esi, byte ptr [rbp + 4*rsi - 1294]
	mov byte ptr [rdx], dil
	mov byte ptr [rdx + 1], r8b
	mov byte ptr [rdx + 2], sil
	add rdx, 3
	cmp rax, rcx
	jne .L12b231
	jmp .L12b2d3
.L12b269:
	movabs rax, GAME_FFF0A5B6
	jmp .L12ab5f
.L12b278:
	mov rdi, qword ptr [rbp - 192]
	call free
	jmp .L12a142
.L12b289:
	test r15d, r15d
	je .L12b2d3
	mov eax, r15d
	cmp r15d, 16
	jb .L12b2af
	lea rcx, [r13 + rax]
	cmp qword ptr [rbp - 64], rcx
	jae .L12b31a
	mov rcx, qword ptr [rbp - 64]
	lea rcx, [rcx + 4*rax]
	cmp r13, rcx
	jae .L12b31a
.L12b2af:
	mov rdx, qword ptr [rbp - 64]
	xor ecx, ecx
.L12b2b5:
	sub rax, rcx
	add rcx, r13
	xor esi, esi
.L12b2bd:
	movzx edi, byte ptr [rcx + rsi]
	mov edi, dword ptr [rbp + 4*rdi - 1296]
	mov dword ptr [rdx + 4*rsi], edi
	inc rsi
	cmp rax, rsi
	jne .L12b2bd
.L12b2d3:
	mov rdi, r13
	vzeroupper
	call free
	mov rax, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 64]
	mov qword ptr [rax + 24], rcx
.L12b2ea:
	mov r14, qword ptr [rbp - 72]
	mov rdi, qword ptr [r14 + 16]
	call free
	mov rdi, rbx
	mov qword ptr [r14 + 16], 0
	call stbi__get16be
	mov rdi, rbx
	call stbi__get16be
	mov r12d, 1
	jmp .L12a145
.L12b31a:
	cmp r15d, 32
	jae .L12b6b1
	xor ecx, ecx
.L12b326:
	mov rdx, qword ptr [rbp - 64]
	mov rsi, rcx
	mov ecx, eax
	and ecx, -16
	lea rdx, [rdx + 4*rcx]
.L12b336:
	movzx edi, byte ptr [r13 + rsi]
	movzx r8d, byte ptr [rbp + 4*rdi - 1295]
	movzx r9d, byte ptr [rbp + 4*rdi - 1294]
	vmovd xmm2, dword ptr [rbp + 4*rdi - 1296]
	movzx edi, byte ptr [rbp + 4*rdi - 1293]
	vmovd xmm3, edi
	movzx edi, byte ptr [r13 + rsi + 1]
	vmovd xmm0, r8d
	vmovd xmm1, r9d
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1296], 1
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1295], 1
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1294], 1
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1293], 1
	movzx edi, byte ptr [r13 + rsi + 2]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1296], 2
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1295], 2
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1294], 2
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1293], 2
	movzx edi, byte ptr [r13 + rsi + 3]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1296], 3
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1295], 3
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1294], 3
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1293], 3
	movzx edi, byte ptr [r13 + rsi + 4]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1296], 4
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1295], 4
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1294], 4
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1293], 4
	movzx edi, byte ptr [r13 + rsi + 5]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1296], 5
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1295], 5
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1294], 5
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1293], 5
	movzx edi, byte ptr [r13 + rsi + 6]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1296], 6
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1295], 6
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1294], 6
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1293], 6
	movzx edi, byte ptr [r13 + rsi + 7]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1296], 7
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1295], 7
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1294], 7
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1293], 7
	movzx edi, byte ptr [r13 + rsi + 8]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1296], 8
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1295], 8
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1294], 8
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1293], 8
	movzx edi, byte ptr [r13 + rsi + 9]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1296], 9
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1295], 9
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1294], 9
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1293], 9
	movzx edi, byte ptr [r13 + rsi + 10]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1296], 10
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1295], 10
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1294], 10
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1293], 10
	movzx edi, byte ptr [r13 + rsi + 11]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1296], 11
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1295], 11
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1294], 11
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1293], 11
	movzx edi, byte ptr [r13 + rsi + 12]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1296], 12
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1295], 12
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1294], 12
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1293], 12
	movzx edi, byte ptr [r13 + rsi + 13]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1296], 13
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1295], 13
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1294], 13
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1293], 13
	movzx edi, byte ptr [r13 + rsi + 14]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1296], 14
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1295], 14
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1294], 14
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1293], 14
	movzx edi, byte ptr [r13 + rsi + 15]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1296], 15
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1295], 15
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1294], 15
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1293], 15
	mov rdi, qword ptr [rbp - 64]
	vpunpcklbw xmm4, xmm2, xmm0
	vpunpckhbw xmm0, xmm2, xmm0
	vpunpcklbw xmm2, xmm1, xmm3
	vpunpckhbw xmm1, xmm1, xmm3
	vpunpcklwd xmm3, xmm4, xmm2
	vpunpcklwd xmm5, xmm0, xmm1
	vpunpckhwd xmm2, xmm4, xmm2
	vpunpckhwd xmm0, xmm0, xmm1
	vmovdqu xmmword ptr [rdi + 4*rsi + 48], xmm0
	vmovdqu xmmword ptr [rdi + 4*rsi + 32], xmm5
	vmovdqu xmmword ptr [rdi + 4*rsi + 16], xmm2
	vmovdqu xmmword ptr [rdi + 4*rsi], xmm3
	add rsi, 16
	cmp rcx, rsi
	jne .L12b336
	cmp rcx, rax
	jne .L12b2b5
	jmp .L12b2d3
.L12b6b1:
	mov ecx, eax
	xor edx, edx
	and ecx, -32
.L12b6b8:
	movzx edi, byte ptr [r13 + rdx + 16]
	movzx esi, byte ptr [r13 + rdx]
	movzx r8d, byte ptr [rbp + 4*rdi - 1295]
	vmovd xmm4, dword ptr [rbp + 4*rdi - 1296]
	vmovd xmm2, r8d
	movzx r8d, byte ptr [rbp + 4*rsi - 1295]
	vmovd xmm0, r8d
	movzx r8d, byte ptr [rbp + 4*rdi - 1294]
	movzx edi, byte ptr [rbp + 4*rdi - 1293]
	vmovd xmm5, edi
	movzx edi, byte ptr [r13 + rdx + 17]
	vmovd xmm3, r8d
	movzx r8d, byte ptr [rbp + 4*rsi - 1294]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1296], 1
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1295], 1
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1294], 1
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1293], 1
	movzx edi, byte ptr [r13 + rdx + 18]
	vmovd xmm1, r8d
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1296], 2
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1295], 2
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1294], 2
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1293], 2
	movzx edi, byte ptr [r13 + rdx + 19]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1296], 3
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1295], 3
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1294], 3
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1293], 3
	movzx edi, byte ptr [r13 + rdx + 20]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1296], 4
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1295], 4
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1294], 4
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1293], 4
	movzx edi, byte ptr [r13 + rdx + 21]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1296], 5
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1295], 5
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1294], 5
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1293], 5
	movzx edi, byte ptr [r13 + rdx + 22]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1296], 6
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1295], 6
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1294], 6
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1293], 6
	movzx edi, byte ptr [r13 + rdx + 23]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1296], 7
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1295], 7
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1294], 7
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1293], 7
	movzx edi, byte ptr [r13 + rdx + 24]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1296], 8
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1295], 8
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1294], 8
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1293], 8
	movzx edi, byte ptr [r13 + rdx + 25]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1296], 9
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1295], 9
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1294], 9
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1293], 9
	movzx edi, byte ptr [r13 + rdx + 26]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1296], 10
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1295], 10
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1294], 10
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1293], 10
	movzx edi, byte ptr [r13 + rdx + 27]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1296], 11
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1295], 11
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1294], 11
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1293], 11
	movzx edi, byte ptr [r13 + rdx + 28]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1296], 12
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1295], 12
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1294], 12
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1293], 12
	movzx edi, byte ptr [r13 + rdx + 29]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1296], 13
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1295], 13
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1294], 13
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1293], 13
	movzx edi, byte ptr [r13 + rdx + 30]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1296], 14
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1295], 14
	vpinsrb xmm6, xmm3, byte ptr [rbp + 4*rdi - 1294], 14
	vpinsrb xmm7, xmm5, byte ptr [rbp + 4*rdi - 1293], 14
	movzx edi, byte ptr [r13 + rdx + 31]
	vpinsrb xmm5, xmm6, byte ptr [rbp + 4*rdi - 1294], 15
	vmovd xmm6, dword ptr [rbp + 4*rsi - 1296]
	movzx esi, byte ptr [rbp + 4*rsi - 1293]
	vpinsrb xmm3, xmm4, byte ptr [rbp + 4*rdi - 1296], 15
	vpinsrb xmm4, xmm2, byte ptr [rbp + 4*rdi - 1295], 15
	vpinsrb xmm2, xmm7, byte ptr [rbp + 4*rdi - 1293], 15
	vmovd xmm7, esi
	movzx esi, byte ptr [r13 + rdx + 1]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1296], 1
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1295], 1
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1294], 1
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1293], 1
	movzx esi, byte ptr [r13 + rdx + 2]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1296], 2
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1295], 2
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1294], 2
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1293], 2
	movzx esi, byte ptr [r13 + rdx + 3]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1296], 3
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1295], 3
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1294], 3
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1293], 3
	movzx esi, byte ptr [r13 + rdx + 4]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1296], 4
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1295], 4
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1294], 4
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1293], 4
	movzx esi, byte ptr [r13 + rdx + 5]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1296], 5
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1295], 5
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1294], 5
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1293], 5
	movzx esi, byte ptr [r13 + rdx + 6]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1296], 6
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1295], 6
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1294], 6
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1293], 6
	movzx esi, byte ptr [r13 + rdx + 7]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1296], 7
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1295], 7
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1294], 7
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1293], 7
	movzx esi, byte ptr [r13 + rdx + 8]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1296], 8
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1295], 8
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1294], 8
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1293], 8
	movzx esi, byte ptr [r13 + rdx + 9]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1296], 9
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1295], 9
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1294], 9
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1293], 9
	movzx esi, byte ptr [r13 + rdx + 10]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1296], 10
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1295], 10
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1294], 10
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1293], 10
	movzx esi, byte ptr [r13 + rdx + 11]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1296], 11
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1295], 11
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1294], 11
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1293], 11
	movzx esi, byte ptr [r13 + rdx + 12]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1296], 12
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1295], 12
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1294], 12
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1293], 12
	movzx esi, byte ptr [r13 + rdx + 13]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1296], 13
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1295], 13
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1294], 13
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1293], 13
	movzx esi, byte ptr [r13 + rdx + 14]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1296], 14
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1295], 14
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1294], 14
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1293], 14
	movzx esi, byte ptr [r13 + rdx + 15]
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1295], 15
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1294], 15
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1296], 15
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1293], 15
	mov rsi, qword ptr [rbp - 64]
	vinserti128 ymm3, ymm6, xmm3, 1
	vinserti128 ymm0, ymm0, xmm4, 1
	vinserti128 ymm1, ymm1, xmm5, 1
	vinserti128 ymm2, ymm7, xmm2, 1
	vpunpcklbw ymm4, ymm3, ymm0
	vpunpckhbw ymm0, ymm3, ymm0
	vpunpcklbw ymm3, ymm1, ymm2
	vpunpckhbw ymm1, ymm1, ymm2
	vpunpcklwd ymm2, ymm4, ymm3
	vpunpcklwd ymm6, ymm0, ymm1
	vpunpckhwd ymm0, ymm0, ymm1
	vpunpckhwd ymm3, ymm4, ymm3
	vinserti128 ymm1, ymm2, xmm3, 1
	vinserti128 ymm5, ymm6, xmm0, 1
	vperm2i128 ymm2, ymm2, ymm3, 49
	vperm2i128 ymm0, ymm6, ymm0, 49
	vmovdqu ymmword ptr [rsi + 4*rdx + 32], ymm5
	vmovdqu ymmword ptr [rsi + 4*rdx], ymm1
	vmovdqu ymmword ptr [rsi + 4*rdx + 96], ymm0
	vmovdqu ymmword ptr [rsi + 4*rdx + 64], ymm2
	add rdx, 32
	cmp rcx, rdx
	jne .L12b6b8
	cmp rcx, rax
	je .L12b2d3
	test al, 16
	jne .L12b326
	mov rdx, qword ptr [rbp - 64]
	lea rdx, [rdx + 4*rcx]
	jmp .L12b2b5
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size stbi__parse_png_file, . - stbi__parse_png_file
.endif

// Allocates a new block, copies the old data and frees it.
.ifndef FROM_C_stbi__realloc_sized
	.section .text.stbi__realloc_sized,"ax",@progbits
	.globl stbi__realloc_sized
	.type stbi__realloc_sized,@function
stbi__realloc_sized:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	mov rdi, rdx
	mov r15, rdx
	mov r12, rsi
	call malloc
	mov r14, rax
	test rbx, rbx
	je .L12bde0
	test r14, r14
	je .L12bde0
	cmp r12, r15
	mov rdi, r14
	mov rsi, rbx
	cmovb r15, r12
	mov rdx, r15
	call memcpy_import
	jmp .L12bde5
.L12bde0:
	test r14, r14
	je .L12bded
.L12bde5:
	mov rdi, rbx
	call free
.L12bded:
	mov rax, r14
	pop rbx
	pop r12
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
	.size stbi__realloc_sized, . - stbi__realloc_sized
.endif

// Sets alpha to zero where a 16-bit pixel equals the transparent color.
.ifndef FROM_C_stbi__compute_transparency16
	.section .text.stbi__compute_transparency16,"ax",@progbits
	.globl stbi__compute_transparency16
	.type stbi__compute_transparency16,@function
stbi__compute_transparency16:
	mov r8, qword ptr [rdi]
	mov rax, qword ptr [rdi + 24]
	mov ecx, dword ptr [r8 + 4]
	imul ecx, dword ptr [r8]
	cmp edx, 2
	jne .L12be4f
	test ecx, ecx
	je .L12c05e
	xor edx, edx
	cmp ecx, 9
	jb .L12c038
	lea rdi, [rsi + 2]
	cmp rax, rdi
	jae .L12be41
	lea edi, [rcx - 1]
	lea rdi, [rax + 4*rdi + 4]
	cmp rdi, rsi
	ja .L12c038
.L12be41:
	mov edx, ecx
	cmp ecx, 17
	jae .L12be93
	xor edi, edi
	jmp .L12bf9f
.L12be4f:
	test ecx, ecx
	je .L12c05e
	mov ecx, ecx
	xor edx, edx
	jmp .L12be6b
	nop dword ptr [rax]
.L12be60:
	inc rdx
	cmp ecx, edx
	je .L12c05e
.L12be6b:
	movzx edi, word ptr [rax + 8*rdx]
	cmp di, word ptr [rsi]
	jne .L12be60
	movzx edi, word ptr [rax + 8*rdx + 2]
	cmp di, word ptr [rsi + 2]
	jne .L12be60
	movzx edi, word ptr [rax + 8*rdx + 4]
	cmp di, word ptr [rsi + 4]
	jne .L12be60
	mov word ptr [rax + 8*rdx + 6], 0
	jmp .L12be60
.L12be93:
	vpbroadcastw ymm0, word ptr [rsi]
	vmovdqa ymm1, ymmword ptr [rip + stb_image_block_186760]
	vmovdqa ymm2, ymmword ptr [rip + stb_image_block_186880]
	mov edi, edx
	mov r8d, 16
	vpcmpeqd ymm3, ymm3, ymm3
	and edi, 15
	cmovne r8, rdi
	mov rdi, rdx
	xor r9d, r9d
	sub rdi, r8
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12bed0:
	vmovdqu ymm4, ymmword ptr [rax + 4*r9]
	vmovdqu ymm5, ymmword ptr [rax + 4*r9 + 32]
	vpshufb ymm4, ymm4, ymm2
	vpshufb ymm5, ymm5, ymm1
	vpblendd ymm4, ymm4, ymm5, 204
	vpermq ymm4, ymm4, 216
	vpcmpeqw ymm4, ymm4, ymm0
	vpxor ymm4, ymm4, ymm3
	vpextrw word ptr [rax + 4*r9 + 2], xmm4, 0
	vpextrw word ptr [rax + 4*r9 + 6], xmm4, 1
	vpextrw word ptr [rax + 4*r9 + 10], xmm4, 2
	vpextrw word ptr [rax + 4*r9 + 14], xmm4, 3
	vpextrw word ptr [rax + 4*r9 + 18], xmm4, 4
	vpextrw word ptr [rax + 4*r9 + 22], xmm4, 5
	vpextrw word ptr [rax + 4*r9 + 26], xmm4, 6
	vpextrw word ptr [rax + 4*r9 + 30], xmm4, 7
	vextracti128 xmm4, ymm4, 1
	vpextrw word ptr [rax + 4*r9 + 34], xmm4, 0
	vpextrw word ptr [rax + 4*r9 + 38], xmm4, 1
	vpextrw word ptr [rax + 4*r9 + 42], xmm4, 2
	vpextrw word ptr [rax + 4*r9 + 46], xmm4, 3
	vpextrw word ptr [rax + 4*r9 + 50], xmm4, 4
	vpextrw word ptr [rax + 4*r9 + 54], xmm4, 5
	vpextrw word ptr [rax + 4*r9 + 58], xmm4, 6
	vpextrw word ptr [rax + 4*r9 + 62], xmm4, 7
	add r9, 16
	cmp rdi, r9
	jne .L12bed0
	cmp r8d, 9
	jae .L12bf9f
	lea rax, [rax + 4*rdi]
	mov edx, edi
	jmp .L12c038
.L12bf9f:
	vpbroadcastw xmm0, word ptr [rsi]
	mov r8d, edx
	mov r9d, 8
	vpxor xmm1, xmm1, xmm1
	vpcmpeqd xmm2, xmm2, xmm2
	and r8d, 7
	cmovne r9, r8
	sub rdx, r9
	lea r8, [rax + 4*rdx]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12bfd0:
	vpblendw xmm3, xmm1, xmmword ptr [rax + 4*rdi + 16], 85
	vpblendw xmm4, xmm1, xmmword ptr [rax + 4*rdi], 85
	vpackusdw xmm3, xmm4, xmm3
	vpcmpeqw xmm3, xmm3, xmm0
	vpxor xmm3, xmm3, xmm2
	vpextrw word ptr [rax + 4*rdi + 2], xmm3, 0
	vpextrw word ptr [rax + 4*rdi + 6], xmm3, 1
	vpextrw word ptr [rax + 4*rdi + 10], xmm3, 2
	vpextrw word ptr [rax + 4*rdi + 14], xmm3, 3
	vpextrw word ptr [rax + 4*rdi + 18], xmm3, 4
	vpextrw word ptr [rax + 4*rdi + 22], xmm3, 5
	vpextrw word ptr [rax + 4*rdi + 26], xmm3, 6
	vpextrw word ptr [rax + 4*rdi + 30], xmm3, 7
	add rdi, 8
	cmp rdx, rdi
	jne .L12bfd0
	mov rax, r8
.L12c038:
	sub ecx, edx
	xor edx, edx
	.byte 0x0f,0x1f,0x40,0x00
.L12c040:
	movzx edi, word ptr [rax + 4*rdx]
	xor r8d, r8d
	cmp di, word ptr [rsi]
	setne r8b
	neg r8d
	mov word ptr [rax + 4*rdx + 2], r8w
	inc rdx
	cmp ecx, edx
	jne .L12c040
.L12c05e:
	vzeroupper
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
	.size stbi__compute_transparency16, . - stbi__compute_transparency16
.endif

// Sets alpha to zero where an 8-bit pixel equals the transparent color.
.ifndef FROM_C_stbi__compute_transparency
	.section .text.stbi__compute_transparency,"ax",@progbits
	.globl stbi__compute_transparency
	.type stbi__compute_transparency,@function
stbi__compute_transparency:
	mov r8, qword ptr [rdi]
	mov rax, qword ptr [rdi + 24]
	mov ecx, dword ptr [r8 + 4]
	imul ecx, dword ptr [r8]
	cmp edx, 2
	jne .L12c0bf
	test ecx, ecx
	je .L12c38a
	xor edx, edx
	cmp ecx, 17
	jb .L12c367
	lea rdi, [rsi + 1]
	cmp rax, rdi
	jae .L12c0b1
	lea edi, [rcx - 1]
	lea rdi, [rax + 2*rdi + 2]
	cmp rdi, rsi
	ja .L12c367
.L12c0b1:
	mov edx, ecx
	cmp ecx, 33
	jae .L12c101
	xor edi, edi
	jmp .L12c28f
.L12c0bf:
	test ecx, ecx
	je .L12c38a
	mov ecx, ecx
	xor edx, edx
	jmp .L12c0db
	nop dword ptr [rax]
.L12c0d0:
	inc rdx
	cmp ecx, edx
	je .L12c38a
.L12c0db:
	movzx edi, byte ptr [rax + 4*rdx]
	cmp dil, byte ptr [rsi]
	jne .L12c0d0
	movzx edi, byte ptr [rax + 4*rdx + 1]
	cmp dil, byte ptr [rsi + 1]
	jne .L12c0d0
	movzx edi, byte ptr [rax + 4*rdx + 2]
	cmp dil, byte ptr [rsi + 2]
	jne .L12c0d0
	mov byte ptr [rax + 4*rdx + 3], 0
	jmp .L12c0d0
.L12c101:
	vpbroadcastb ymm0, byte ptr [rsi]
	vpbroadcastq ymm1, qword ptr [rip + stb_image_long_16d030]
	vpbroadcastq ymm2, qword ptr [rip + stb_image_long_16d030]
	mov edi, edx
	mov r8d, 32
	vpcmpeqd ymm3, ymm3, ymm3
	and edi, 31
	cmovne r8, rdi
	mov rdi, rdx
	xor r9d, r9d
	sub rdi, r8
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12c140:
	vmovdqu ymm4, ymmword ptr [rax + 2*r9]
	vmovdqu ymm5, ymmword ptr [rax + 2*r9 + 32]
	vpshufb ymm4, ymm4, ymm2
	vpshufb ymm5, ymm5, ymm1
	vpblendd ymm4, ymm4, ymm5, 204
	vpermq ymm4, ymm4, 216
	vpcmpeqb ymm4, ymm4, ymm0
	vpxor ymm4, ymm4, ymm3
	vpextrb byte ptr [rax + 2*r9 + 1], xmm4, 0
	vpextrb byte ptr [rax + 2*r9 + 3], xmm4, 1
	vpextrb byte ptr [rax + 2*r9 + 5], xmm4, 2
	vpextrb byte ptr [rax + 2*r9 + 7], xmm4, 3
	vpextrb byte ptr [rax + 2*r9 + 9], xmm4, 4
	vpextrb byte ptr [rax + 2*r9 + 11], xmm4, 5
	vpextrb byte ptr [rax + 2*r9 + 13], xmm4, 6
	vpextrb byte ptr [rax + 2*r9 + 15], xmm4, 7
	vpextrb byte ptr [rax + 2*r9 + 17], xmm4, 8
	vpextrb byte ptr [rax + 2*r9 + 19], xmm4, 9
	vpextrb byte ptr [rax + 2*r9 + 21], xmm4, 10
	vpextrb byte ptr [rax + 2*r9 + 23], xmm4, 11
	vpextrb byte ptr [rax + 2*r9 + 25], xmm4, 12
	vpextrb byte ptr [rax + 2*r9 + 27], xmm4, 13
	vpextrb byte ptr [rax + 2*r9 + 29], xmm4, 14
	vpextrb byte ptr [rax + 2*r9 + 31], xmm4, 15
	vextracti128 xmm4, ymm4, 1
	vpextrb byte ptr [rax + 2*r9 + 33], xmm4, 0
	vpextrb byte ptr [rax + 2*r9 + 35], xmm4, 1
	vpextrb byte ptr [rax + 2*r9 + 37], xmm4, 2
	vpextrb byte ptr [rax + 2*r9 + 39], xmm4, 3
	vpextrb byte ptr [rax + 2*r9 + 41], xmm4, 4
	vpextrb byte ptr [rax + 2*r9 + 43], xmm4, 5
	vpextrb byte ptr [rax + 2*r9 + 45], xmm4, 6
	vpextrb byte ptr [rax + 2*r9 + 47], xmm4, 7
	vpextrb byte ptr [rax + 2*r9 + 49], xmm4, 8
	vpextrb byte ptr [rax + 2*r9 + 51], xmm4, 9
	vpextrb byte ptr [rax + 2*r9 + 53], xmm4, 10
	vpextrb byte ptr [rax + 2*r9 + 55], xmm4, 11
	vpextrb byte ptr [rax + 2*r9 + 57], xmm4, 12
	vpextrb byte ptr [rax + 2*r9 + 59], xmm4, 13
	vpextrb byte ptr [rax + 2*r9 + 61], xmm4, 14
	vpextrb byte ptr [rax + 2*r9 + 63], xmm4, 15
	add r9, 32
	cmp rdi, r9
	jne .L12c140
	cmp r8d, 17
	jae .L12c28f
	lea rax, [rax + 2*rdi]
	mov edx, edi
	jmp .L12c367
.L12c28f:
	vpbroadcastb xmm0, byte ptr [rsi]
	vpbroadcastw xmm1, word ptr [rip + stb_image_short_1bce18]
	mov r8d, edx
	mov r9d, 16
	vpcmpeqd xmm2, xmm2, xmm2
	and r8d, 15
	cmovne r9, r8
	sub rdx, r9
	lea r8, [rax + 2*rdx]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L12c2c0:
	vpand xmm3, xmm1, xmmword ptr [rax + 2*rdi + 16]
	vpand xmm4, xmm1, xmmword ptr [rax + 2*rdi]
	vpackuswb xmm3, xmm4, xmm3
	vpcmpeqb xmm3, xmm3, xmm0
	vpxor xmm3, xmm3, xmm2
	vpextrb byte ptr [rax + 2*rdi + 1], xmm3, 0
	vpextrb byte ptr [rax + 2*rdi + 3], xmm3, 1
	vpextrb byte ptr [rax + 2*rdi + 5], xmm3, 2
	vpextrb byte ptr [rax + 2*rdi + 7], xmm3, 3
	vpextrb byte ptr [rax + 2*rdi + 9], xmm3, 4
	vpextrb byte ptr [rax + 2*rdi + 11], xmm3, 5
	vpextrb byte ptr [rax + 2*rdi + 13], xmm3, 6
	vpextrb byte ptr [rax + 2*rdi + 15], xmm3, 7
	vpextrb byte ptr [rax + 2*rdi + 17], xmm3, 8
	vpextrb byte ptr [rax + 2*rdi + 19], xmm3, 9
	vpextrb byte ptr [rax + 2*rdi + 21], xmm3, 10
	vpextrb byte ptr [rax + 2*rdi + 23], xmm3, 11
	vpextrb byte ptr [rax + 2*rdi + 25], xmm3, 12
	vpextrb byte ptr [rax + 2*rdi + 27], xmm3, 13
	vpextrb byte ptr [rax + 2*rdi + 29], xmm3, 14
	vpextrb byte ptr [rax + 2*rdi + 31], xmm3, 15
	add rdi, 16
	cmp rdx, rdi
	jne .L12c2c0
	mov rax, r8
.L12c367:
	sub ecx, edx
	xor edx, edx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L12c370:
	movzx edi, byte ptr [rax + 2*rdx]
	cmp dil, byte ptr [rsi]
	setne dil
	neg dil
	mov byte ptr [rax + 2*rdx + 1], dil
	inc rdx
	cmp ecx, edx
	jne .L12c370
.L12c38a:
	vzeroupper
	ret
	int3
	int3
	.size stbi__compute_transparency, . - stbi__compute_transparency
.endif

// Inflates a zlib stream into an output buffer.
.ifndef FROM_C_stbi__do_zlib
	.section .text.stbi__do_zlib,"ax",@progbits
	.globl stbi__do_zlib
	.type stbi__do_zlib,@function
stbi__do_zlib:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2696
	movsxd rax, edx
	mov r14, rsi
	mov rbx, rdi
	lea r9, [rip + pointer_1bd4d0]
	mov qword ptr [rdi + 40], rsi
	mov qword ptr [rdi + 32], rsi
	add rax, rsi
	mov qword ptr [rdi + 48], rax
	mov dword ptr [rdi + 56], ecx
	test r8d, r8d
	je .L12c448
	mov rsi, qword ptr [rbx]
	mov rdx, qword ptr [rbx + 8]
	xor ecx, ecx
	cmp rsi, rdx
	jae .L12c3ed
	lea rdi, [rsi + 1]
	mov qword ptr [rbx], rdi
	movzx eax, byte ptr [rsi]
	mov rsi, rdi
	cmp rsi, rdx
	jb .L12c3f4
	jmp .L12c401
.L12c3ed:
	xor eax, eax
	cmp rsi, rdx
	jae .L12c401
.L12c3f4:
	lea rdi, [rsi + 1]
	mov qword ptr [rbx], rdi
	movzx ecx, byte ptr [rsi]
	mov rsi, rdi
.L12c401:
	movabs rdi, GAME_FFF0A146
	add rdi, r9
	cmp rsi, rdx
	jae .L12d68b
	mov edx, eax
	shl edx, 8
	or edx, ecx
	imul edx, edx, 31711
	movzx edx, dx
	cmp edx, 2114
	ja .L12d68b
	test cl, 32
	jne .L12d672
	and eax, 15
	cmp eax, 8
	jne .L12d67e
.L12c448:
	lea rax, [rbx + 60]
	mov qword ptr [rbx + 16], 0
	mov dword ptr [rbx + 24], 0
	xor edi, edi
	mov qword ptr [rbp - 128], rax
	movabs rax, GAME_FFF0A36C
	add rax, r9
	mov qword ptr [rbp - 88], rax
	movabs rax, GAME_FFF0A005
	add rax, r9
	mov qword ptr [rbp - 160], rax
	movabs rax, GAME_FFF0A750
	add rax, r9
	mov qword ptr [rbp - 192], rax
	movabs rax, GAME_FFF0A870
	add rax, r9
	mov qword ptr [rbp - 184], rax
	movabs rax, GAME_FFF0A553
	add rax, r9
	mov qword ptr [rbp - 48], rax
	movabs rax, GAME_FFF0A5A7
	add rax, r9
	mov qword ptr [rbp - 144], rax
	movabs rax, GAME_FFF0A8B0
	add rax, r9
	mov qword ptr [rbp - 216], rax
	movabs rax, GAME_FFF0A9B0
	add rax, r9
	mov qword ptr [rbp - 208], rax
	movabs rax, GAME_FFF0A32B
	add rax, r9
	mov qword ptr [rbp - 168], rax
	movabs rax, GAME_FFF0AA30
	add rax, r9
	mov qword ptr [rbp - 176], rax
	movabs rax, GAME_FFF0A930
	add rax, r9
	mov qword ptr [rbp - 200], rax
	movabs rax, GAME_FFF0A890
	add rax, r9
	mov qword ptr [rbp - 120], rax
	lea rax, [rbx + 2080]
	mov qword ptr [rbp - 104], rax
	movabs rax, GAME_FFF0A63B
	add rax, r9
	mov qword ptr [rbp - 152], rax
	movabs rax, GAME_FFF0A5B6
	add rax, r9
	mov qword ptr [rbp - 96], rax
	xor eax, eax
	test eax, eax
	jg .L12d51b
	jmp .L12d4f4
.L12c587:
	mov r14, qword ptr [rbx + 32]
	mov r10, qword ptr [rbp - 72]
	jmp .L12c639
.L12c594:
	mov ecx, eax
	and ecx, 7
	je .L12d2ec
	cmp eax, ecx
	jl .L12c5da
	jmp .L12d2da
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12c5b0:
	lea rsi, [rdx + 1]
	mov qword ptr [rbx], rsi
	movzx edx, byte ptr [rdx]
.L12c5ba:
	movzx edx, dl
	shlx edx, edx, eax
	or r15d, edx
	lea edx, [rax + 8]
	mov dword ptr [rbx + 24], r15d
	mov dword ptr [rbx + 16], edx
	cmp eax, 17
	mov eax, edx
	jge .L12d2dc
.L12c5da:
	shrx edx, r15d, eax
	test edx, edx
	jne .L12d2d3
	mov rdx, qword ptr [rbx]
	cmp rdx, qword ptr [rbx + 8]
	jb .L12c5b0
	xor edx, edx
	jmp .L12c5ba
.L12c5f4:
	mov r9, qword ptr [rbp - 120]
	jmp .L12cd61
.L12c5fd:
	mov rdx, qword ptr [rbp - 64]
	mov r13, qword ptr [rbp - 56]
	test rax, rax
	je .L12d65b
.L12c60e:
	mov rdi, r12
	call free
	mov rax, qword ptr [rbp - 80]
	mov r10, qword ptr [rbp - 72]
	mov r14d, r14d
	add r14, rax
	add r13, rax
	mov qword ptr [rbx + 40], rax
	mov qword ptr [rbx + 32], r14
	mov qword ptr [rbx + 48], r13
.L12c633:
	mov byte ptr [r14], r15b
	inc r14
.L12c639:
	mov eax, dword ptr [rbx + 16]
	cmp eax, 15
	jg .L12c6c0
	mov rsi, qword ptr [rbx]
	mov rdx, qword ptr [rbx + 8]
	cmp rsi, rdx
	jae .L12c6a0
	mov edi, dword ptr [rbx + 24]
	jmp .L12c687
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12c660:
	lea r8, [rsi + 1]
	mov qword ptr [rbx], r8
	movzx ecx, byte ptr [rsi]
	mov rsi, r8
.L12c66d:
	movzx ecx, cl
	shlx ecx, ecx, eax
	or edi, ecx
	lea ecx, [rax + 8]
	mov dword ptr [rbx + 24], edi
	mov dword ptr [rbx + 16], ecx
	cmp eax, 17
	mov eax, ecx
	jge .L12c6c2
.L12c687:
	shrx ecx, edi, eax
	test ecx, ecx
	jne .L12c6b9
	cmp rsi, rdx
	jb .L12c660
	xor ecx, ecx
	jmp .L12c66d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L12c6a0:
	cmp dword ptr [rbx + 20], 0
	jne .L12d657
	add eax, 16
	mov dword ptr [rbx + 20], 1
	mov dword ptr [rbx + 16], eax
	jmp .L12c6c0
.L12c6b9:
	mov qword ptr [rbx], rdx
	.byte 0x0f,0x1f,0x40,0x00
.L12c6c0:
	mov ecx, eax
.L12c6c2:
	mov eax, dword ptr [rbx + 24]
	mov edx, eax
	and edx, 511
	movzx r15d, word ptr [rbx + 2*rdx + 60]
	test r15d, r15d
	je .L12c7c0
	mov edx, r15d
	and r15d, 511
	shr edx, 9
	shrx eax, eax, edx
	sub ecx, edx
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], ecx
	cmp r15d, 255
	ja .L12c898
.L12c703:
	mov r13, qword ptr [rbx + 48]
	cmp r14, r13
	jb .L12c633
	mov qword ptr [rbx + 32], r14
	cmp dword ptr [rbx + 56], 0
	je .L12d6bd
	mov r12, qword ptr [rbx + 40]
	lea rax, [rip + pointer_1bd4d0]
	movabs rcx, GAME_FFF0A5B6
	lea rdx, [rax + rcx]
	sub r14, r12
	cmp r14d, -1
	je .L12d65b
	sub r13, r12
	mov eax, 1
	cmp r13d, 2
	cmovae eax, r13d
	cmp eax, r14d
	ja .L12c76f
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L12c760:
	test eax, eax
	js .L12d65b
	add eax, eax
	cmp eax, r14d
	jbe .L12c760
.L12c76f:
	mov edi, eax
	mov qword ptr [rbp - 64], rdx
	mov qword ptr [rbp - 56], rdi
	vzeroupper
	call malloc
	mov qword ptr [rbp - 80], rax
	test r12, r12
	je .L12c5fd
	test rax, rax
	je .L12c5fd
	mov edx, r13d
	mov r13, qword ptr [rbp - 56]
	mov rdi, rax
	mov rsi, r12
	cmp rdx, r13
	cmovae rdx, r13
	call memcpy_import
	jmp .L12c60e
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12c7c0:
	mov edx, eax
	rol dx, 8
	mov esi, edx
	shr edx, 4
	and esi, 3855
	and edx, 3855
	shl esi, 4
	or edx, esi
	mov esi, edx
	shr edx, 2
	and esi, 13107
	and edx, 13107
	lea edx, [rdx + 4*rsi]
	mov esi, edx
	shr edx
	and esi, 21845
	and edx, 21845
	lea edi, [rdx + 2*rsi]
	xor edx, edx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12c810:
	mov rsi, rdx
	inc rdx
	cmp dword ptr [rbx + 4*rsi + 1156], edi
	jle .L12c810
	lea rsi, [rdx + 9]
	cmp esi, 15
	ja .L12d657
	mov r8b, 7
	sub r8b, dl
	shrx r8d, edi, r8d
	movzx edi, word ptr [rbx + 2*rdx + 1102]
	sub r8, rdi
	movzx edi, word ptr [rbx + 2*rdx + 1202]
	add rdi, r8
	cmp edi, 287
	jg .L12d657
	movzx r8d, byte ptr [rbx + rdi + 1216]
	mov r9d, edx
	sub r9d, r8d
	cmp r9d, -9
	jne .L12d657
	sub ecx, edx
	shrx eax, eax, esi
	add ecx, -9
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], ecx
	movzx r15d, word ptr [rbx + 2*rdi + 1504]
	cmp r15d, 255
	jbe .L12c703
.L12c898:
	cmp r15d, 256
	je .L12d4b9
	cmp r15d, 285
	ja .L12d657
	mov rdx, qword ptr [rbp - 216]
	add r15d, 4294967039
	mov r11d, dword ptr [rdx + 4*r15]
	lea rdx, [r15 - 28]
	cmp rdx, -20
	jb .L12c93b
	mov rdx, qword ptr [rbp - 200]
	mov edx, dword ptr [rdx + 4*r15]
	cmp ecx, edx
	jl .L12c905
	jmp .L12c922
	nop
.L12c8e0:
	lea rdi, [rsi + 1]
	mov qword ptr [rbx], rdi
	movzx esi, byte ptr [rsi]
.L12c8ea:
	movzx esi, sil
	shlx esi, esi, ecx
	or eax, esi
	lea esi, [rcx + 8]
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], esi
	cmp ecx, 17
	mov ecx, esi
	jge .L12c924
.L12c905:
	shrx esi, eax, ecx
	test esi, esi
	jne .L12c91b
	mov rsi, qword ptr [rbx]
	cmp rsi, qword ptr [rbx + 8]
	jb .L12c8e0
	xor esi, esi
	jmp .L12c8ea
.L12c91b:
	mov rsi, qword ptr [rbx + 8]
	mov qword ptr [rbx], rsi
.L12c922:
	mov esi, ecx
.L12c924:
	bzhi ecx, eax, edx
	sub esi, edx
	shrx eax, eax, edx
	add r11d, ecx
	mov ecx, esi
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], esi
.L12c93b:
	cmp ecx, 15
	jg .L12c9b0
	mov rdi, qword ptr [rbx]
	mov rsi, qword ptr [rbx + 8]
	cmp rdi, rsi
	jb .L12c997
	cmp dword ptr [rbx + 20], 0
	jne .L12d657
	add ecx, 16
	mov dword ptr [rbx + 20], 1
	mov dword ptr [rbx + 16], ecx
	jmp .L12c9b0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12c970:
	lea r8, [rdi + 1]
	mov qword ptr [rbx], r8
	movzx edx, byte ptr [rdi]
	mov rdi, r8
.L12c97d:
	movzx edx, dl
	shlx edx, edx, ecx
	or eax, edx
	lea edx, [rcx + 8]
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], edx
	cmp ecx, 17
	mov ecx, edx
	jge .L12c9b2
.L12c997:
	shrx edx, eax, ecx
	test edx, edx
	jne .L12c9a9
	cmp rdi, rsi
	jb .L12c970
	xor edx, edx
	jmp .L12c97d
.L12c9a9:
	mov qword ptr [rbx], rsi
	.byte 0x0f,0x1f,0x40,0x00
.L12c9b0:
	mov edx, ecx
.L12c9b2:
	mov rsi, qword ptr [rbp - 104]
	mov ecx, eax
	and ecx, 511
	movzx ecx, word ptr [rsi + 2*rcx]
	test ecx, ecx
	je .L12c9ec
	mov esi, ecx
	and ecx, 511
	shr esi, 9
	shrx eax, eax, esi
	sub edx, esi
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], edx
	cmp ecx, 29
	jbe .L12cac3
	jmp .L12d657
.L12c9ec:
	mov ecx, eax
	rol cx, 8
	mov esi, ecx
	shr ecx, 4
	and esi, 3855
	and ecx, 3855
	shl esi, 4
	or ecx, esi
	mov esi, ecx
	shr ecx, 2
	and esi, 13107
	and ecx, 13107
	lea ecx, [rcx + 4*rsi]
	mov esi, ecx
	shr ecx
	and esi, 21845
	and ecx, 21845
	lea edi, [rcx + 2*rsi]
	xor ecx, ecx
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12ca40:
	mov rsi, rcx
	inc rcx
	cmp dword ptr [rbx + 4*rsi + 3176], edi
	jle .L12ca40
	lea rsi, [rcx + 9]
	cmp esi, 15
	ja .L12d657
	mov r8b, 7
	sub r8b, cl
	shrx r8d, edi, r8d
	movzx edi, word ptr [rbx + 2*rcx + 3122]
	sub r8, rdi
	movzx edi, word ptr [rbx + 2*rcx + 3222]
	add rdi, r8
	cmp edi, 287
	jg .L12d657
	movzx r8d, byte ptr [rbx + rdi + 3236]
	mov r9d, ecx
	sub r9d, r8d
	cmp r9d, -9
	jne .L12d657
	sub edx, ecx
	shrx eax, eax, esi
	add edx, -9
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], edx
	movzx ecx, word ptr [rbx + 2*rdi + 3524]
	cmp ecx, 29
	ja .L12d657
.L12cac3:
	mov rdi, qword ptr [rbp - 208]
	mov esi, ecx
	mov r8d, dword ptr [rdi + 4*rsi]
	cmp ecx, 4
	jb .L12cb49
	mov rcx, qword ptr [rbp - 176]
	mov ecx, dword ptr [rcx + 4*rsi]
	cmp edx, ecx
	jl .L12cb15
	jmp .L12cb32
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12caf0:
	lea rdi, [rsi + 1]
	mov qword ptr [rbx], rdi
	movzx esi, byte ptr [rsi]
.L12cafa:
	movzx esi, sil
	shlx esi, esi, edx
	or eax, esi
	lea esi, [rdx + 8]
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], esi
	cmp edx, 17
	mov edx, esi
	jge .L12cb34
.L12cb15:
	shrx esi, eax, edx
	test esi, esi
	jne .L12cb2b
	mov rsi, qword ptr [rbx]
	cmp rsi, qword ptr [rbx + 8]
	jb .L12caf0
	xor esi, esi
	jmp .L12cafa
.L12cb2b:
	mov rsi, qword ptr [rbx + 8]
	mov qword ptr [rbx], rsi
.L12cb32:
	mov esi, edx
.L12cb34:
	bzhi edx, eax, ecx
	shrx eax, eax, ecx
	sub esi, ecx
	add r8d, edx
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], esi
.L12cb49:
	mov r12, qword ptr [rbx + 40]
	mov r13, r14
	movsxd rdi, r8d
	sub r13, r12
	cmp r13, rdi
	jl .L12d6dc
	mov r15, qword ptr [rbx + 48]
	movsxd rax, r11d
	mov rcx, r15
	sub rcx, r14
	cmp rcx, rax
	jge .L12cc5e
	mov qword ptr [rbx + 32], r14
	cmp dword ptr [rbx + 56], 0
	je .L12d6bd
	lea rax, [rip + pointer_1bd4d0]
	movabs rcx, GAME_FFF0A5B6
	lea rdx, [rax + rcx]
	mov eax, r13d
	add eax, r11d
	jb .L12d65b
	sub r15, r12
	mov ecx, 1
	cmp r15d, 2
	cmovae ecx, r15d
	cmp eax, ecx
	jbe .L12cbce
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12cbc0:
	test ecx, ecx
	js .L12d65b
	add ecx, ecx
	cmp eax, ecx
	ja .L12cbc0
.L12cbce:
	mov qword ptr [rbp - 136], rdi
	mov edi, ecx
	mov qword ptr [rbp - 64], rdx
	mov dword ptr [rbp - 108], r8d
	mov qword ptr [rbp - 80], r11
	mov qword ptr [rbp - 56], rdi
	vzeroupper
	call malloc
	test r12, r12
	je .L12cc17
	test rax, rax
	je .L12cc17
	mov edx, r15d
	mov r15, qword ptr [rbp - 56]
	mov rdi, rax
	mov rsi, r12
	mov r14, rax
	cmp rdx, r15
	cmovae rdx, r15
	call memcpy_import
	jmp .L12cc2b
.L12cc17:
	mov rdx, qword ptr [rbp - 64]
	mov r15, qword ptr [rbp - 56]
	mov r14, rax
	test rax, rax
	je .L12d65b
.L12cc2b:
	mov rdi, r12
	call free
	mov r10, qword ptr [rbp - 72]
	mov r11, qword ptr [rbp - 80]
	mov r8d, dword ptr [rbp - 108]
	mov rdi, qword ptr [rbp - 136]
	mov rax, r14
	mov qword ptr [rbx + 40], r14
	mov r14d, r13d
	add r14, rax
	add r15, rax
	mov qword ptr [rbx + 32], r14
	mov qword ptr [rbx + 48], r15
.L12cc5e:
	mov rax, r14
	sub rax, rdi
	cmp r8d, 1
	jne .L12cc98
	test r11d, r11d
	je .L12c639
	movzx esi, byte ptr [rax]
	mov edx, r11d
	mov rdi, r14
	mov r15, r11
	vzeroupper
	call memset
	mov r10, qword ptr [rbp - 72]
	dec r15d
	lea r14, [r14 + r15 + 1]
	jmp .L12c639
.L12cc98:
	test r11d, r11d
	je .L12c639
	cmp r11d, 128
	.byte 0x0f,0x82,0x7f,0x00,0x00,0x00
	cmp r8d, 128
	jb .L12cd2d
	mov edx, r11d
	neg rdi
	xor r8d, r8d
	mov esi, edx
	lea rdi, [r14 + rdi + 96]
	and esi, -128
	lea rcx, [r14 + rsi]
	add rax, rsi
	sub r11d, esi
	add r14, 96
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12cce0:
	vmovups ymm0, ymmword ptr [rdi + r8 - 96]
	vmovups ymm1, ymmword ptr [rdi + r8 - 64]
	vmovups ymm2, ymmword ptr [rdi + r8 - 32]
	vmovups ymm3, ymmword ptr [rdi + r8]
	vmovups ymmword ptr [r14 + r8 - 96], ymm0
	vmovups ymmword ptr [r14 + r8 - 64], ymm1
	vmovups ymmword ptr [r14 + r8 - 32], ymm2
	vmovups ymmword ptr [r14 + r8], ymm3
	sub r8, -128
	cmp rsi, r8
	jne .L12cce0
	mov r14, rcx
	cmp rsi, rdx
	je .L12c639
	jmp .L12cd30
.L12cd2d:
	mov rcx, r14
.L12cd30:
	mov edx, r11d
	xor esi, esi
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12cd40:
	movzx edi, byte ptr [rax + rsi]
	mov byte ptr [rcx + rsi], dil
	inc rsi
	cmp edx, esi
	jne .L12cd40
	add rcx, rsi
	mov r14, rcx
	jmp .L12c639
.L12cd5a:
	mov rcx, qword ptr [rbx + 8]
	mov qword ptr [rbx], rcx
.L12cd61:
	mov ecx, eax
.L12cd63:
	mov r14d, r15d
	lea eax, [rcx - 5]
	shr r14d, 5
	mov dword ptr [rbx + 24], r14d
	mov dword ptr [rbx + 16], eax
	cmp ecx, 9
	jle .L12cda6
	mov edx, eax
	jmp .L12cdc5
	nop dword ptr [rax]
.L12cd80:
	lea rdx, [rcx + 1]
	mov qword ptr [rbx], rdx
	movzx ecx, byte ptr [rcx]
.L12cd8a:
	movzx ecx, cl
	lea edx, [rax + 8]
	shlx ecx, ecx, eax
	or r14d, ecx
	mov dword ptr [rbx + 24], r14d
	mov dword ptr [rbx + 16], edx
	cmp eax, 17
	mov eax, edx
	jge .L12cdc5
.L12cda6:
	shrx ecx, r14d, eax
	test ecx, ecx
	jne .L12cdbc
	mov rcx, qword ptr [rbx]
	cmp rcx, qword ptr [rbx + 8]
	jb .L12cd80
	xor ecx, ecx
	jmp .L12cd8a
.L12cdbc:
	mov rcx, qword ptr [rbx + 8]
	mov edx, eax
	mov qword ptr [rbx], rcx
.L12cdc5:
	mov eax, r14d
	lea ecx, [rdx - 5]
	shr eax, 5
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], ecx
	cmp edx, 8
	jle .L12ce04
	jmp .L12ce21
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L12cde0:
	lea rsi, [rdx + 1]
	mov qword ptr [rbx], rsi
	movzx edx, byte ptr [rdx]
.L12cdea:
	movzx edx, dl
	shlx edx, edx, ecx
	or eax, edx
	lea edx, [rcx + 8]
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], edx
	cmp ecx, 17
	mov ecx, edx
	jge .L12ce23
.L12ce04:
	shrx edx, eax, ecx
	test edx, edx
	jne .L12ce1a
	mov rdx, qword ptr [rbx]
	cmp rdx, qword ptr [rbx + 8]
	jb .L12cde0
	xor edx, edx
	jmp .L12cdea
.L12ce1a:
	mov rdx, qword ptr [rbx + 8]
	mov qword ptr [rbx], rdx
.L12ce21:
	mov edx, ecx
.L12ce23:
	mov ecx, eax
	and r15d, 31
	and r14d, 31
	shr eax, 4
	add edx, -4
	vxorps xmm0, xmm0, xmm0
	xor esi, esi
	and ecx, 15
	add r15d, 257
	inc r14d
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], edx
	vmovaps xmmword ptr [rbp - 240], xmm0
	mov dword ptr [rbp - 225], 0
	add ecx, 4
	jmp .L12cea5
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12ce70:
	mov rdi, qword ptr [rbx + 8]
	mov qword ptr [rbx], rdi
.L12ce77:
	mov edi, edx
.L12ce79:
	mov r8d, eax
	add edi, -3
	and al, 7
	shr r8d, 3
	mov dword ptr [rbx + 24], r8d
	mov dword ptr [rbx + 16], edi
	movzx edx, byte ptr [rsi + r9]
	inc rsi
	mov byte ptr [rbp + rdx - 240], al
	mov edx, edi
	mov eax, r8d
	cmp rsi, rcx
	je .L12ceeb
.L12cea5:
	cmp edx, 2
	jle .L12ced5
	jmp .L12ce77
	.byte 0x0f,0x1f,0x40,0x00
.L12ceb0:
	lea r8, [rdi + 1]
	mov qword ptr [rbx], r8
	movzx edi, byte ptr [rdi]
.L12ceba:
	movzx edi, dil
	shlx edi, edi, edx
	or eax, edi
	lea edi, [rdx + 8]
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], edi
	cmp edx, 17
	mov edx, edi
	jge .L12ce79
.L12ced5:
	shrx edi, eax, edx
	test edi, edi
	jne .L12ce70
	mov rdi, qword ptr [rbx]
	cmp rdi, qword ptr [rbx + 8]
	jb .L12ceb0
	xor edi, edi
	jmp .L12ceba
.L12ceeb:
	lea rdi, [rbp - 2724]
	lea rsi, [rbp - 240]
	mov edx, 19
	vzeroupper
	call stbi__zbuild_huffman
	test eax, eax
	je .L12d699
	mov qword ptr [rbp - 56], r15
	lea r13d, [r14 + r15]
	mov r15d, dword ptr [rbx + 16]
	xor r12d, r12d
	mov qword ptr [rbp - 64], r14
	jmp .L12cf46
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12cf30:
	movsxd rax, r12d
	inc r12d
	mov byte ptr [rbp + rax - 704], dl
	cmp r12d, r13d
	jge .L12d296
.L12cf46:
	cmp r15d, 15
	jg .L12cfc0
	mov rdx, qword ptr [rbx]
	mov rax, qword ptr [rbx + 8]
	cmp rdx, rax
	jae .L12cfa0
	mov esi, dword ptr [rbx + 24]
	jmp .L12cf8a
	nop dword ptr [rax]
.L12cf60:
	lea rdi, [rdx + 1]
	mov qword ptr [rbx], rdi
	movzx ecx, byte ptr [rdx]
	mov rdx, rdi
.L12cf6d:
	movzx ecx, cl
	shlx ecx, ecx, r15d
	or esi, ecx
	lea ecx, [r15 + 8]
	mov dword ptr [rbx + 24], esi
	mov dword ptr [rbx + 16], ecx
	cmp r15d, 17
	mov r15d, ecx
	jge .L12cfc3
.L12cf8a:
	shrx ecx, esi, r15d
	test ecx, ecx
	jne .L12cfbb
	cmp rdx, rax
	jb .L12cf60
	xor ecx, ecx
	jmp .L12cf6d
	.byte 0x0f,0x1f,0x40,0x00
.L12cfa0:
	cmp dword ptr [rbx + 20], 0
	jne .L12d633
	add r15d, 16
	mov dword ptr [rbx + 20], 1
	mov dword ptr [rbx + 16], r15d
	jmp .L12cfc0
.L12cfbb:
	mov qword ptr [rbx], rax
	.byte 0x66,0x90
.L12cfc0:
	mov ecx, r15d
.L12cfc3:
	mov eax, dword ptr [rbx + 24]
	mov edx, eax
	and edx, 511
	movzx edx, word ptr [rbp + 2*rdx - 2724]
	test edx, edx
	je .L12d000
	mov esi, edx
	and edx, 511
	shr esi, 9
	shrx eax, eax, esi
	sub ecx, esi
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], ecx
	jmp .L12d0ca
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12d000:
	mov edx, eax
	rol dx, 8
	mov esi, edx
	shr edx, 4
	and esi, 3855
	and edx, 3855
	shl esi, 4
	or edx, esi
	mov esi, edx
	shr edx, 2
	and esi, 13107
	and edx, 13107
	lea edx, [rdx + 4*rsi]
	mov esi, edx
	shr edx
	and esi, 21845
	and edx, 21845
	lea edi, [rdx + 2*rsi]
	xor edx, edx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12d050:
	mov rsi, rdx
	inc rdx
	cmp dword ptr [rbp + 4*rsi - 1628], edi
	jle .L12d050
	lea rsi, [rdx + 9]
	cmp esi, 15
	ja .L12d633
	mov r8b, 7
	sub r8b, dl
	shrx r8d, edi, r8d
	movzx edi, word ptr [rbp + 2*rdx - 1682]
	sub r8, rdi
	movzx edi, word ptr [rbp + 2*rdx - 1582]
	add rdi, r8
	cmp edi, 287
	jg .L12d633
	movzx r8d, byte ptr [rbp + rdi - 1568]
	mov r9d, edx
	sub r9d, r8d
	cmp r9d, -9
	jne .L12d633
	sub ecx, edx
	shrx eax, eax, esi
	add ecx, -9
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], ecx
	movzx edx, word ptr [rbp + 2*rdi - 1280]
.L12d0ca:
	mov r15d, ecx
	cmp edx, 18
	ja .L12d633
	cmp edx, 15
	jbe .L12cf30
	movsxd rcx, r12d
	cmp edx, 17
	je .L12d145
	cmp edx, 16
	jne .L12d195
	cmp r15d, 1
	jle .L12d12b
	jmp .L12d1e8
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L12d100:
	lea rsi, [rdx + 1]
	mov qword ptr [rbx], rsi
	movzx edx, byte ptr [rdx]
.L12d10a:
	movzx edx, dl
	shlx edx, edx, r15d
	or eax, edx
	lea edx, [r15 + 8]
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], edx
	cmp r15d, 17
	mov r15d, edx
	jge .L12d1eb
.L12d12b:
	shrx edx, eax, r15d
	test edx, edx
	jne .L12d1e1
	mov rdx, qword ptr [rbx]
	cmp rdx, qword ptr [rbx + 8]
	jb .L12d100
	xor edx, edx
	jmp .L12d10a
.L12d145:
	cmp r15d, 2
	jle .L12d17b
	jmp .L12d225
.L12d150:
	lea rsi, [rdx + 1]
	mov qword ptr [rbx], rsi
	movzx edx, byte ptr [rdx]
.L12d15a:
	movzx edx, dl
	shlx edx, edx, r15d
	or eax, edx
	lea edx, [r15 + 8]
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], edx
	cmp r15d, 17
	mov r15d, edx
	jge .L12d228
.L12d17b:
	shrx edx, eax, r15d
	test edx, edx
	jne .L12d21e
	mov rdx, qword ptr [rbx]
	cmp rdx, qword ptr [rbx + 8]
	jb .L12d150
	xor edx, edx
	jmp .L12d15a
.L12d195:
	cmp r15d, 6
	jle .L12d1cb
	jmp .L12d248
.L12d1a0:
	lea rsi, [rdx + 1]
	mov qword ptr [rbx], rsi
	movzx edx, byte ptr [rdx]
.L12d1aa:
	movzx edx, dl
	shlx edx, edx, r15d
	or eax, edx
	lea edx, [r15 + 8]
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], edx
	cmp r15d, 17
	mov r15d, edx
	jge .L12d24b
.L12d1cb:
	shrx edx, eax, r15d
	test edx, edx
	jne .L12d241
	mov rdx, qword ptr [rbx]
	cmp rdx, qword ptr [rbx + 8]
	jb .L12d1a0
	xor edx, edx
	jmp .L12d1aa
.L12d1e1:
	mov rdx, qword ptr [rbx + 8]
	mov qword ptr [rbx], rdx
.L12d1e8:
	mov edx, r15d
.L12d1eb:
	mov r15d, edx
	mov esi, eax
	shr esi, 2
	add r15d, -2
	mov dword ptr [rbx + 24], esi
	mov dword ptr [rbx + 16], r15d
	test r12d, r12d
	je .L12d633
	lea rdx, [rbp - 704]
	and eax, 3
	movzx esi, byte ptr [rcx + rdx - 1]
	add eax, 3
	mov r14d, eax
	jmp .L12d267
.L12d21e:
	mov rdx, qword ptr [rbx + 8]
	mov qword ptr [rbx], rdx
.L12d225:
	mov edx, r15d
.L12d228:
	mov r14d, eax
	shr eax, 3
	add edx, -3
	and r14d, 7
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], edx
	add r14d, 3
	jmp .L12d262
.L12d241:
	mov rdx, qword ptr [rbx + 8]
	mov qword ptr [rbx], rdx
.L12d248:
	mov edx, r15d
.L12d24b:
	mov r14d, eax
	shr eax, 7
	add edx, -7
	and r14d, 127
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], edx
	add r14d, 11
.L12d262:
	xor esi, esi
	mov r15d, edx
.L12d267:
	mov eax, r13d
	sub eax, r12d
	cmp eax, r14d
	jl .L12d633
	lea rdi, [rbp + rcx - 704]
	mov edx, r14d
	movzx esi, sil
	call memset
	add r12d, r14d
	cmp r12d, r13d
	jl .L12cf46
.L12d296:
	jne .L12d633
	mov r14, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 128]
	lea rsi, [rbp - 704]
	mov edx, r14d
	call stbi__zbuild_huffman
	mov rdx, qword ptr [rbp - 64]
	test eax, eax
	je .L12d699
	mov rdi, qword ptr [rbp - 104]
	mov eax, r14d
	lea rsi, [rbp + rax - 704]
	jmp .L12d624
.L12d2d3:
	mov rdx, qword ptr [rbx + 8]
	mov qword ptr [rbx], rdx
.L12d2da:
	mov edx, eax
.L12d2dc:
	sub edx, ecx
	shrx r15d, r15d, ecx
	mov eax, edx
	mov dword ptr [rbx + 24], r15d
	mov dword ptr [rbx + 16], edx
.L12d2ec:
	test eax, eax
	jle .L12d405
	lea edx, [rax - 1]
	xor esi, esi
	mov ecx, edx
	and edx, -8
	shr ecx, 3
	inc ecx
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12d310:
	mov byte ptr [rbp + rsi - 2724], r15b
	inc rsi
	shr r15d, 8
	cmp rcx, rsi
	jne .L12d310
	mov esi, eax
	mov dword ptr [rbx + 24], r15d
	sub esi, edx
	lea edx, [rsi - 8]
	mov dword ptr [rbx + 16], edx
	cmp esi, 8
	jne .L12d6d6
	cmp eax, 24
	jbe .L12d40d
.L12d344:
	movzx eax, word ptr [rbp - 2724]
	movzx ecx, word ptr [rbp - 2722]
	xor ecx, eax
	cmp ecx, 65535
	jne .L12d6d6
	mov rsi, qword ptr [rbx]
	mov r12d, eax
	lea rcx, [rsi + r12]
	cmp rcx, qword ptr [rbx + 8]
	ja .L12d6e8
	mov r13, qword ptr [rbx + 48]
	lea rcx, [r14 + r12]
	cmp rcx, r13
	jbe .L12d47c
	cmp dword ptr [rbx + 56], 0
	je .L12d706
	mov r15, qword ptr [rbx + 40]
	sub r14, r15
	add eax, r14d
	jb .L12d6b0
	sub r13, r15
	mov ecx, 1
	cmp r13d, 2
	cmovae ecx, r13d
	cmp eax, ecx
	jbe .L12d3ce
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12d3c0:
	test ecx, ecx
	js .L12d6b0
	add ecx, ecx
	cmp eax, ecx
	ja .L12d3c0
.L12d3ce:
	mov edi, ecx
	mov qword ptr [rbp - 64], rdi
	vzeroupper
	call malloc
	mov qword ptr [rbp - 56], rax
	test r15, r15
	je .L12d44b
	test rax, rax
	je .L12d44b
	mov edx, r13d
	mov r13, qword ptr [rbp - 64]
	mov rdi, rax
	mov rsi, r15
	cmp rdx, r13
	cmovae rdx, r13
	call memcpy_import
	jmp .L12d458
.L12d405:
	js .L12d6d6
	xor ecx, ecx
.L12d40d:
	mov rdx, qword ptr [rbx]
	mov rax, qword ptr [rbx + 8]
	jmp .L12d442
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12d420:
	lea rdi, [rdx + 1]
	mov qword ptr [rbx], rdi
	movzx esi, byte ptr [rdx]
	mov rdx, rdi
.L12d42d:
	mov byte ptr [rbp + rcx - 2724], sil
	inc rcx
	cmp rcx, 4
	je .L12d344
.L12d442:
	cmp rdx, rax
	jb .L12d420
	xor esi, esi
	jmp .L12d42d
.L12d44b:
	mov r13, qword ptr [rbp - 64]
	test rax, rax
	je .L12d6b0
.L12d458:
	mov rdi, r15
	call free
	mov rax, qword ptr [rbp - 56]
	mov r14d, r14d
	add r14, rax
	add r13, rax
	mov qword ptr [rbx + 40], rax
	mov qword ptr [rbx + 32], r14
	mov qword ptr [rbx + 48], r13
	mov rsi, qword ptr [rbx]
.L12d47c:
	mov rdi, r14
	mov rdx, r12
	vzeroupper
	call memcpy_import
	add qword ptr [rbx], r12
	mov r10, qword ptr [rbp - 72]
	add r12, qword ptr [rbx + 32]
	mov r14, r12
	mov qword ptr [rbx + 32], r12
.L12d49c:
	test r10b, 1
	jne .L12d6ff
	mov eax, dword ptr [rbx + 16]
	mov edi, dword ptr [rbx + 24]
	lea r9, [rip + pointer_1bd4d0]
	test eax, eax
	jg .L12d51b
	jmp .L12d4f4
.L12d4b9:
	mov qword ptr [rbx + 32], r14
	cmp dword ptr [rbx + 20], 0
	je .L12d49c
	cmp ecx, 16
	jge .L12d49c
	jmp .L12d70f
	nop dword ptr [rax]
.L12d4d0:
	lea rdx, [rcx + 1]
	mov qword ptr [rbx], rdx
	movzx ecx, byte ptr [rcx]
.L12d4da:
	movzx ecx, cl
	shlx ecx, ecx, eax
	or edi, ecx
	lea ecx, [rax + 8]
	mov dword ptr [rbx + 24], edi
	mov dword ptr [rbx + 16], ecx
	cmp eax, 17
	mov eax, ecx
	jge .L12d513
.L12d4f4:
	shrx ecx, edi, eax
	test ecx, ecx
	jne .L12d50a
	mov rcx, qword ptr [rbx]
	cmp rcx, qword ptr [rbx + 8]
	jb .L12d4d0
	xor ecx, ecx
	jmp .L12d4da
.L12d50a:
	mov rcx, qword ptr [rbx + 8]
	mov qword ptr [rbx], rcx
	jmp .L12d51b
.L12d513:
	mov edx, edi
	dec ecx
	shr edx
	jmp .L12d575
.L12d51b:
	mov edx, edi
	lea ecx, [rax - 1]
	shr edx
	mov dword ptr [rbx + 24], edx
	mov dword ptr [rbx + 16], ecx
	cmp eax, 2
	jle .L12d554
	jmp .L12d575
	nop
.L12d530:
	lea rsi, [rax + 1]
	mov qword ptr [rbx], rsi
	movzx eax, byte ptr [rax]
.L12d53a:
	movzx eax, al
	shlx eax, eax, ecx
	or edx, eax
	lea eax, [rcx + 8]
	mov dword ptr [rbx + 24], edx
	mov dword ptr [rbx + 16], eax
	cmp ecx, 17
	mov ecx, eax
	jge .L12d573
.L12d554:
	shrx eax, edx, ecx
	test eax, eax
	jne .L12d56a
	mov rax, qword ptr [rbx]
	cmp rax, qword ptr [rbx + 8]
	jb .L12d530
	xor eax, eax
	jmp .L12d53a
.L12d56a:
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rbx], rax
	jmp .L12d575
.L12d573:
	mov ecx, eax
.L12d575:
	mov r15d, edx
	lea eax, [rcx - 2]
	mov qword ptr [rbp - 72], rdi
	shr r15d, 2
	and edx, 3
	mov dword ptr [rbx + 24], r15d
	mov dword ptr [rbx + 16], eax
	je .L12c594
	cmp edx, 1
	je .L12d5f4
	cmp edx, 3
	je .L12d699
	cmp ecx, 6
	jg .L12c5f4
	mov r9, qword ptr [rbp - 120]
	jmp .L12d5da
.L12d5b0:
	lea rdx, [rcx + 1]
	mov qword ptr [rbx], rdx
	movzx ecx, byte ptr [rcx]
.L12d5ba:
	movzx ecx, cl
	shlx ecx, ecx, eax
	or r15d, ecx
	lea ecx, [rax + 8]
	mov dword ptr [rbx + 24], r15d
	mov dword ptr [rbx + 16], ecx
	cmp eax, 17
	mov eax, ecx
	jge .L12cd63
.L12d5da:
	shrx ecx, r15d, eax
	test ecx, ecx
	jne .L12cd5a
	mov rcx, qword ptr [rbx]
	cmp rcx, qword ptr [rbx + 8]
	jb .L12d5b0
	xor ecx, ecx
	jmp .L12d5ba
.L12d5f4:
	mov rdi, qword ptr [rbp - 128]
	mov rsi, qword ptr [rbp - 192]
	mov edx, 288
	vzeroupper
	call stbi__zbuild_huffman
	test eax, eax
	je .L12d699
	mov rdi, qword ptr [rbp - 104]
	mov rsi, qword ptr [rbp - 184]
	mov edx, 32
.L12d624:
	call stbi__zbuild_huffman
	test eax, eax
	jne .L12c587
	jmp .L12d699
.L12d633:
	movabs rax, GAME_FFF09F0D
	lea rdx, [rip + pointer_1bd4d0]
	movabs rcx, GAME_FFF0AE08
	add rax, rdx
	mov qword ptr [rdx + rcx], rax
	jmp .L12d699
.L12d657:
	mov rdx, qword ptr [rbp - 48]
.L12d65b:
	movabs rax, GAME_FFF0AE08
	lea rcx, [rip + pointer_1bd4d0]
	mov qword ptr [rcx + rax], rdx
	jmp .L12d699
.L12d672:
	movabs rdi, GAME_FFF0A62C
	jmp .L12d688
.L12d67e:
	movabs rdi, GAME_FFF09E7C
.L12d688:
	add rdi, r9
.L12d68b:
	movabs rax, GAME_FFF0AE08
	mov qword ptr [r9 + rax], rdi
.L12d699:
	xor eax, eax
.L12d69b:
	add rsp, 2696
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L12d6b0:
	mov rcx, qword ptr [rbp - 96]
.L12d6b4:
	lea r9, [rip + pointer_1bd4d0]
	jmp .L12d6ef
.L12d6bd:
	lea rax, [rip + pointer_1bd4d0]
	movabs rcx, GAME_FFF0A63B
	add rcx, rax
	mov rdx, rcx
	jmp .L12d65b
.L12d6d6:
	mov rcx, qword ptr [rbp - 88]
	jmp .L12d6ef
.L12d6dc:
	mov rdx, qword ptr [rbp - 168]
	jmp .L12d65b
.L12d6e8:
	mov rcx, qword ptr [rbp - 160]
.L12d6ef:
	movabs rax, GAME_FFF0AE08
	mov qword ptr [r9 + rax], rcx
	jmp .L12d699
.L12d6ff:
	mov eax, 1
	jmp .L12d69b
.L12d706:
	mov rcx, qword ptr [rbp - 152]
	jmp .L12d6b4
.L12d70f:
	mov rdx, qword ptr [rbp - 144]
	jmp .L12d65b
	int3
	int3
	int3
	int3
	int3
	.size stbi__do_zlib, . - stbi__do_zlib
.endif

// Builds a deflate Huffman table from code lengths.
.ifndef FROM_C_stbi__zbuild_huffman
	.section .text.stbi__zbuild_huffman,"ax",@progbits
	.globl stbi__zbuild_huffman
	.type stbi__zbuild_huffman,@function
stbi__zbuild_huffman:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 144
	vxorps xmm0, xmm0, xmm0
	mov r15d, edx
	mov rbx, rsi
	mov edx, 1024
	xor esi, esi
	mov r14, rdi
	lea r12, [rip + pointer_1bd4d0]
	mov dword ptr [rbp - 48], 0
	vmovups ymmword ptr [rbp - 80], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	vzeroupper
	call memset
	test r15d, r15d
	jle .L12d7a2
	mov eax, r15d
	xor ecx, ecx
.L12d770:
	movzx edx, byte ptr [rbx + rcx]
	inc rcx
	inc dword ptr [rbp + 4*rdx - 112]
	cmp rax, rcx
	jne .L12d770
	movabs rax, GAME_FFF09D8A
	add rax, r12
	cmp dword ptr [rbp - 108], 2
	jg .L12d873
	cmp dword ptr [rbp - 104], 4
	jle .L12d7ba
	jmp .L12d873
.L12d7a2:
	cmp dword ptr [rbp - 104], 4
	jle .L12d7ba
	movabs rax, GAME_FFF09D8A
	add rax, r12
	jmp .L12d873
.L12d7ba:
	vmovdqu ymm0, ymmword ptr [rbp - 100]
	movabs rax, GAME_FFF09D8A
	vpcmpgtd ymm0, ymm0, ymmword ptr [rip + stb_image_block_1868a0]
	add rax, r12
	vtestps ymm0, ymm0
	jne .L12d873
	vmovdqu xmm0, xmmword ptr [rbp - 68]
	vpcmpgtd xmm0, xmm0, xmmword ptr [rip + stb_image_block_16bdc0]
	vmovmskps ecx, xmm0
	test cl, cl
	jne .L12d873
	cmp dword ptr [rbp - 52], 32768
	jg .L12d873
	movabs rax, GAME_FFF09F0D
	xor ecx, ecx
	mov edx, 15
	mov esi, 1
	xor edi, edi
	xor r8d, r8d
	add rax, r12
	jmp .L12d83e
	nop dword ptr [rax]
.L12d820:
	shlx r10d, r8d, edx
	add r8d, r8d
	add edi, r9d
	dec edx
	mov dword ptr [r14 + 4*rcx + 1060], r10d
	inc rcx
	cmp rcx, 15
	je .L12d896
.L12d83e:
	mov dword ptr [rbp + 4*rcx - 172], r8d
	mov word ptr [r14 + 2*rcx + 1026], r8w
	mov word ptr [r14 + 2*rcx + 1126], di
	mov r9d, dword ptr [rbp + 4*rcx - 108]
	add r8d, r9d
	test r9d, r9d
	je .L12d820
	lea r10d, [rcx + 1]
	shlx r10d, esi, r10d
	cmp r8d, r10d
	jle .L12d820
.L12d873:
	movabs rcx, GAME_FFF0AE08
	mov qword ptr [r12 + rcx], rax
	xor eax, eax
.L12d883:
	add rsp, 144
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L12d896:
	mov eax, 1
	mov dword ptr [r14 + 1120], 65536
	test r15d, r15d
	jle .L12d883
	mov ecx, r15d
	xor edx, edx
	mov esi, 1
	jmp .L12d8d3
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12d8c0:
	inc r8d
	mov dword ptr [rbp + 4*rdi - 176], r8d
.L12d8cb:
	inc rdx
	cmp rdx, rcx
	je .L12d883
.L12d8d3:
	movzx edi, byte ptr [rbx + rdx]
	test edi, edi
	je .L12d8cb
	mov r8d, dword ptr [rbp + 4*rdi - 176]
	movzx r9d, word ptr [r14 + 2*rdi + 1024]
	mov r10d, r8d
	sub r10d, r9d
	movzx r9d, word ptr [r14 + 2*rdi + 1124]
	movsxd r10, r10d
	add r10, r9
	mov byte ptr [r14 + r10 + 1156], dil
	mov word ptr [r14 + 2*r10 + 1444], dx
	cmp dil, 9
	ja .L12d8c0
	mov r9d, r8d
	rol r9w, 8
	mov r10d, r9d
	shr r9d, 4
	and r10d, 3855
	and r9d, 3855
	shl r10d, 4
	or r9d, r10d
	mov r10d, r9d
	shr r9d, 2
	and r10d, 13107
	and r9d, 13107
	lea r9d, [r9 + 4*r10]
	mov r10d, r9d
	shr r9d
	and r10d, 21845
	and r9d, 21845
	lea r9d, [r9 + 2*r10]
	mov r10b, 16
	sub r10b, dil
	shrx r10d, r9d, r10d
	cmp r10d, 511
	ja .L12d8c0
	mov r11d, edi
	mov r9d, edx
	mov r10d, r10d
	shl r11d, 9
	or r9d, r11d
	shlx r11, rsi, rdi
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L12d9a0:
	mov word ptr [r14 + 2*r10], r9w
	add r10, r11
	cmp r10, 512
	jb .L12d9a0
	jmp .L12d8c0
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
	.size stbi__zbuild_huffman, . - stbi__zbuild_huffman
.endif

// Unfilters PNG rows and expands them into the output picture.
.ifndef FROM_C_stbi__create_png_image
	.section .text.stbi__create_png_image,"ax",@progbits
	.globl stbi__create_png_image
	.type stbi__create_png_image,@function
stbi__create_png_image:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 744
	cmp dword ptr [rbp + 16], 16
	mov eax, r9d
	lea r10, [rip + pointer_1bd4d0]
	sete r13b
	or eax, r8d
	js .L12da33
	mov rax, qword ptr [rdi]
	mov ebx, r8d
	mov r15d, edx
	mov r14, rsi
	mov r11d, dword ptr [rax + 8]
	test r9d, r9d
	je .L12da0e
	mov eax, 2147483647
	xor edx, edx
	div r9d
	cmp eax, ebx
	jl .L12da33
.L12da0e:
	mov r8d, r9d
	shlx esi, ecx, r13d
	imul r8d, ebx
	mov eax, esi
	or eax, r8d
	js .L12da33
	test esi, esi
	je .L12da6a
	mov eax, 2147483647
	xor edx, edx
	div esi
	cmp eax, r8d
	jge .L12da6a
.L12da33:
	mov qword ptr [rdi + 24], 0
.L12da3b:
	movabs rax, GAME_FFF0A5B6
.L12da45:
	add rax, r10
	movabs rcx, GAME_FFF0AE08
	mov qword ptr [r10 + rcx], rax
.L12da56:
	xor eax, eax
.L12da58:
	add rsp, 744
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L12da6a:
	imul esi, r8d
	mov qword ptr [rbp - 456], rdi
	mov dword ptr [rbp - 112], r11d
	mov r12d, r9d
	mov dword ptr [rbp - 108], ecx
	movsxd rax, esi
	mov rdi, rax
	call malloc
	mov rcx, qword ptr [rbp - 456]
	lea r10, [rip + pointer_1bd4d0]
	mov qword ptr [rcx + 24], rax
	test rax, rax
	je .L12da3b
	mov esi, dword ptr [rbp - 112]
	mov ecx, dword ptr [rbp + 16]
	mov eax, esi
	or eax, ebx
	js .L12db1f
	test ebx, ebx
	je .L12dabe
	mov eax, 2147483647
	xor edx, edx
	div ebx
	cmp eax, esi
	jl .L12db1f
.L12dabe:
	imul esi, ebx
	mov eax, esi
	or eax, ecx
	js .L12db1f
	test ecx, ecx
	je .L12dae7
	mov eax, 2147483647
	xor edx, edx
	div ecx
	cmp eax, esi
	jl .L12db1f
	mov edi, esi
	imul edi, ecx
	cmp edi, 2147483641
	jl .L12dae9
	jmp .L12db1f
.L12dae7:
	xor edi, edi
.L12dae9:
	mov r8d, ebx
	imul r8d, dword ptr [rbp - 108]
	add edi, 7
	shr edi, 3
	test r12d, r12d
	js .L12db1f
	mov ecx, r12d
	je .L12db0e
	mov eax, 2147483647
	xor edx, edx
	div ecx
	cmp eax, edi
	jb .L12db1f
.L12db0e:
	mov eax, edi
	mov edx, edi
	imul eax, ecx
	xor edx, 2147483647
	cmp edx, eax
	jge .L12db2e
.L12db1f:
	movabs rax, GAME_FFF0A07E
	jmp .L12da45
.L12db2e:
	lea eax, [rdi + 1]
	imul eax, ecx
	cmp eax, r15d
	jbe .L12db48
	movabs rax, GAME_FFF0A016
	jmp .L12da45
.L12db48:
	mov qword ptr [rbp - 240], rdi
	add edi, edi
	mov r15d, r8d
	mov qword ptr [rbp - 128], rsi
	call malloc
	mov qword ptr [rbp - 160], rax
	test rax, rax
	je .L130364
	mov edx, dword ptr [rbp + 16]
	mov esi, dword ptr [rbp - 112]
	mov rax, qword ptr [rbp - 240]
	test r12d, r12d
	je .L13034b
	shlx edi, r15d, r13d
	shlx esi, esi, r13d
	cmp edx, 8
	mov r8d, ebx
	vmovd xmm0, ebx
	lea r10d, [rbx - 1]
	mov dword ptr [rbp - 48], r12d
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x25,0x39,0xf7,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x25,0xd9,0xf7,0x03,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0xf9,0xf5,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0x99,0xf6,0x03,0x00
.endif
	vpbroadcastq xmm7, qword ptr [rip + stb_image_long_16d100]
.if GAME_VERSION == 1002
	.byte 0xc5,0x7b,0x12,0x05,0x50,0xf6,0x03,0x00
.else
	.byte 0xc5,0x7b,0x12,0x05,0xf0,0xf6,0x03,0x00
.endif
	vpbroadcastq xmm9, qword ptr [rip + stb_image_long_16d038]
	vmovdqa xmm11, xmmword ptr [rip + stb_image_block_16c000]
	vmovdqa ymm13, ymmword ptr [rip + stb_image_block_186720]
	vmovdqa ymm14, ymmword ptr [rip + stb_image_block_186700]
	vpbroadcastb xmm15, byte ptr [rip + stb_image_byte_1bce1a]
	vpcmpeqd xmm10, xmm10, xmm10
	mov byte ptr [rbp - 58], 1
	mov qword ptr [rbp - 296], rbx
	mov dword ptr [rbp - 196], edi
	mov edi, 1
	cmovl r8d, eax
	lea r12, [4*r10]
	vmovd xmm1, r10d
	mov qword ptr [rbp - 80], r10
	cmovge edi, esi
	lea esi, [4*rbx - 4]
	mov qword ptr [rbp - 616], r12
	imul r8d, edi
	movsxd r9, edi
	vpbroadcastd xmm0, xmm0
	mov qword ptr [rbp - 280], rsi
	sub rsi, r12
	mov qword ptr [rbp - 176], rdi
	vpslld xmm0, xmm0, 2
	vpaddd xmm0, xmm0, xmmword ptr [rip + stb_image_block_16b4b0]
	mov qword ptr [rbp - 608], rsi
	vpslld xmm1, xmm1, 2
	mov qword ptr [rbp - 88], r9
	vpbroadcastd xmm1, xmm1
	movsxd r15, r8d
	mov qword ptr [rbp - 104], r8
	mov r13, r15
	sub r13, r9
	cmp r13, 16
	mov rax, r13
	mov qword ptr [rbp - 72], r13
	setb sil
	cmp r9d, 128
	setb cl
	and rax, -128
	or cl, sil
	mov esi, edi
	and edi, 2147483632
	mov qword ptr [rbp - 192], rax
	mov rax, r13
	vpminud xmm2, xmm1, xmm0
	and esi, 2147483520
	mov qword ptr [rbp - 424], rdi
	mov rdi, qword ptr [rbp - 128]
	and rax, -16
	vpxor xmm1, xmm1, xmm2
	mov byte ptr [rbp - 57], cl
	lea ecx, [rbx + rbx - 2]
	vpbroadcastq xmm2, qword ptr [rip + stb_image_long_16d1b0]
	mov qword ptr [rbp - 440], rsi
	mov rsi, r13
	mov esi, r8d
	and r13, -32
	mov qword ptr [rbp - 120], rax
	and r8d, 2147483632
	mov qword ptr [rbp - 432], rcx
	and esi, 2147483520
	mov qword ptr [rbp - 184], r13
	mov qword ptr [rbp - 696], r8
	mov r8, r12
	mov qword ptr [rbp - 400], rsi
	mov esi, ebx
	mov r11d, esi
	mov edx, esi
	mov qword ptr [rbp - 208], rsi
	mov esi, edi
	mov eax, esi
	mov r13d, esi
	and r11d, -8
	and edx, -16
	mov qword ptr [rbp - 312], rsi
	and eax, -64
	and r13d, -8
	cmp r10d, 1073741824
	mov qword ptr [rbp - 352], r11
	mov qword ptr [rbp - 256], rdx
	setae sil
	neg r12
	vptest xmm1, xmm1
	mov qword ptr [rbp - 224], rax
	vpbroadcastq xmm1, qword ptr [rip + stb_image_long_16d390]
	mov qword ptr [rbp - 584], r13
	mov qword ptr [rbp - 272], r12
	mov r12, r10
	setne r8b
	or r8b, sil
	mov byte ptr [rbp - 90], r8b
	lea r8, [r10 + 1]
	mov esi, r8d
	mov qword ptr [rbp - 168], r8
	and esi, -32
	sub r12, rsi
	mov qword ptr [rbp - 264], rsi
	mov rsi, r10
	mov qword ptr [rbp - 488], r12
	mov r12d, r8d
	and r12d, -16
	sub rsi, r12
	mov qword ptr [rbp - 384], r12
	mov qword ptr [rbp - 376], rsi
	lea esi, [rbx + rbx - 1]
	cmp ecx, esi
	seta sil
	cmp ecx, ecx
	seta al
	neg r12
	or al, sil
	mov qword ptr [rbp - 368], r12
	xor r12d, r12d
	mov byte ptr [rbp - 89], al
	mov eax, dword ptr [rbp - 48]
	mov qword ptr [rbp - 768], rax
	lea eax, [rdi - 1]
	lea rsi, [rax + rax + 2]
	mov qword ptr [rbp - 656], rsi
	mov rsi, qword ptr [rbp - 160]
	lea rax, [rsi + 2*rax + 2]
	mov rdi, rsi
	mov qword ptr [rbp - 688], rax
	lea rax, [r10 + r10]
	sub rdi, r9
	neg rax
	mov qword ptr [rbp - 232], rdi
	mov qword ptr [rbp - 408], rax
	mov rax, r8
	and r8d, -128
	mov rax, r10
	sub rax, r8
	mov qword ptr [rbp - 344], r8
	neg r8
	mov qword ptr [rbp - 504], rax
	mov rax, qword ptr [rbp - 120]
	mov qword ptr [rbp - 560], r8
	lea r8, [rip + pointer_1bd4d0]
	neg rax
	mov qword ptr [rbp - 416], rax
	lea rax, [r10 + 2*r10]
	lea rdi, [rsi + rax + 3]
	mov qword ptr [rbp - 600], rdi
	lea rdi, [rsi + 2*rax + 6]
	mov qword ptr [rbp - 632], rdi
	lea rdi, [rsi + rax - 93]
	lea rax, [rsi + rax - 45]
	mov qword ptr [rbp - 528], rax
	movabs rax, GAME_FFF0AB2C
	mov qword ptr [rbp - 496], rdi
	vpextrd edi, xmm0, 3
	vmovaps xmm0, xmm4
	vpbroadcastb ymm4, byte ptr [rip + stb_image_byte_1bce1a]
	add rax, r8
	mov qword ptr [rbp - 736], rax
	movabs rax, GAME_FFF0A742
	mov qword ptr [rbp - 680], rdi
	add rax, r8
	lea r8, [rcx + 1]
	lea rcx, [rdi + 1]
	mov qword ptr [rbp - 728], rax
	movsxd rax, dword ptr [rbp + 16]
	mov qword ptr [rbp - 664], rcx
	lea rcx, [rsi + 2*r10 + 2]
	mov qword ptr [rbp - 672], r8
	lea r8, [rdi + 2]
	mov qword ptr [rbp - 624], rcx
	mov rcx, qword ptr [rbp - 192]
	mov qword ptr [rbp - 648], r8
	lea r8, [rsi + r9]
	mov qword ptr [rbp - 304], r8
	lea r8, [r10 + rsi - 31]
	mov qword ptr [rbp - 536], r8
	mov qword ptr [rbp - 720], rax
	mov rax, rdi
	lea rax, [rdi + 3]
	lea rdi, [8*r10]
	mov qword ptr [rbp - 592], rdi
	mov rdi, qword ptr [rbp - 120]
	mov qword ptr [rbp - 640], rax
	lea rax, [rcx + r9]
	mov rcx, qword ptr [rbp - 184]
	mov qword ptr [rbp - 392], rax
	lea rax, [rdi + r9]
	lea rdi, [8*r11]
	mov qword ptr [rbp - 216], rax
	lea rax, [rcx + r9]
	lea rcx, [rdx + rdx]
	mov qword ptr [rbp - 552], rdi
	lea rdx, [4*rdx]
	mov rdi, qword ptr [rbp - 240]
	mov qword ptr [rbp - 360], rax
	lea rax, [r11 + r11]
	mov qword ptr [rbp - 472], rcx
	lea rcx, [4*r11]
	lea r11, [rsi + 2]
	mov qword ptr [rbp - 464], rdx
	lea rdx, [r13 + r13]
	lea r13, [r14 + 1]
	mov qword ptr [rbp - 520], rax
	lea rax, [rax + 2*rax]
	mov qword ptr [rbp - 512], rcx
	lea rcx, [rsi + 96]
	lea rsi, [r10 + rsi - 15]
	mov qword ptr [rbp - 576], rdx
	lea rdx, [r15 + 1]
	mov qword ptr [rbp - 704], r11
	lea r11, [4*r10 + 4]
	mov qword ptr [rbp - 544], rax
	mov rax, qword ptr [rbp - 224]
	mov qword ptr [rbp - 568], rsi
	mov rsi, qword ptr [rbp - 280]
	mov qword ptr [rbp - 144], rcx
	mov qword ptr [rbp - 760], rdx
	lea rcx, [r9 + r14 + 97]
	lea rdx, [r14 + r9 + 1]
	lea r9d, [rbx + rbx - 194]
	mov qword ptr [rbp - 752], r11
	mov dword ptr [rbp - 332], r9d
	add rax, rax
	lea r8, [rsi + 3]
	mov qword ptr [rbp - 480], rax
	lea rax, [r10 + 2*r10 + 2]
	mov qword ptr [rbp - 776], r8
	mov qword ptr [rbp - 712], rax
	lea rax, [rsi + 1]
	xor esi, esi
	mov qword ptr [rbp - 744], rax
	jmp .L12e146
.L12e07f:
	mov rsi, qword ptr [rbp - 48]
	vzeroupper
	call memcpy_import
	vpbroadcastb ymm4, byte ptr [rip + stb_image_byte_1bce1a]
	vpbroadcastq xmm9, qword ptr [rip + stb_image_long_16d038]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0x3b,0xf2,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0xdb,0xf2,0x03,0x00
.endif
	vpbroadcastq xmm1, qword ptr [rip + stb_image_long_16d390]
	vpbroadcastq xmm2, qword ptr [rip + stb_image_long_16d1b0]
	vpbroadcastb xmm15, byte ptr [rip + stb_image_byte_1bce1a]
.if GAME_VERSION == 1002
	.byte 0xc5,0x7b,0x12,0x05,0x48,0xf1,0x03,0x00
.else
	.byte 0xc5,0x7b,0x12,0x05,0xe8,0xf1,0x03,0x00
.endif
	vmovdqa ymm14, ymmword ptr [rip + stb_image_block_186700]
	vpbroadcastq xmm7, qword ptr [rip + stb_image_long_16d100]
	vmovdqa ymm13, ymmword ptr [rip + stb_image_block_186720]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0xbf,0xf0,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0x5f,0xf1,0x03,0x00
.endif
	vmovdqa xmm11, xmmword ptr [rip + stb_image_block_16c000]
	vpcmpeqd xmm10, xmm10, xmm10
.L12e0f6:
	mov r14, qword ptr [rbp - 248]
	mov rsi, qword ptr [rbp - 328]
	mov rax, qword ptr [rbp - 760]
	mov rcx, qword ptr [rbp - 320]
	mov rdx, qword ptr [rbp - 152]
	add r12d, dword ptr [rbp - 196]
	inc byte ptr [rbp - 58]
	mov rdi, qword ptr [rbp - 240]
	add r14, r15
	inc rsi
	add rcx, rax
	add rdx, rax
	add r13, rax
	cmp rsi, qword ptr [rbp - 768]
	je .L13034b
.L12e146:
	movzx r10d, byte ptr [r14]
	cmp r10, 4
	ja .L13038b
	mov qword ptr [rbp - 152], rdx
	mov qword ptr [rbp - 320], rcx
	test rsi, rsi
	jne .L12e173
	mov rax, qword ptr [rbp - 736]
	movzx r10d, byte ptr [r10 + rax]
.L12e173:
	mov rax, qword ptr [rbp - 160]
	mov qword ptr [rbp - 328], rsi
	and esi, 1
	mov rdx, qword ptr [rbp - 456]
	lea rcx, [r14 + 1]
	neg esi
	mov qword ptr [rbp - 248], rcx
	and esi, edi
	mov qword ptr [rbp - 56], rsi
	add rax, rsi
	mov qword ptr [rbp - 48], rax
	mov rax, qword ptr [rdx + 24]
	mov qword ptr [rbp - 136], rax
	cmp r10b, 5
	ja .L12ef62
	movzx esi, byte ptr [rbp - 58]
	mov rcx, qword ptr [rbp - 240]
	mov r8, qword ptr [rbp - 328]
	not r8d
	mov rdx, qword ptr [rbp - 144]
	movzx r10d, r10b
	mov rax, qword ptr [rbp - 160]
	and r8d, 1
	and esi, 1
	imul r8d, ecx
	imul esi, ecx
	lea rcx, [rip + jpt_12E210]
	movsxd r10, dword ptr [rcx + 4*r10]
	lea r9, [rdx + rsi]
	mov rdx, qword ptr [rbp - 304]
	lea r11, [rax + rsi]
	add r10, rcx
	lea rdi, [rdx + rsi]
	jmp r10
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 248]
	mov rdx, r15
	vzeroupper
	call memcpy_import
	vpbroadcastb ymm4, byte ptr [rip + stb_image_byte_1bce1a]
	vpbroadcastq xmm9, qword ptr [rip + stb_image_long_16d038]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0x9d,0xf0,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0x3d,0xf1,0x03,0x00
.endif
	vpbroadcastq xmm1, qword ptr [rip + stb_image_long_16d390]
	vpbroadcastq xmm2, qword ptr [rip + stb_image_long_16d1b0]
	vpbroadcastb xmm15, byte ptr [rip + stb_image_byte_1bce1a]
.if GAME_VERSION == 1002
	.byte 0xc5,0x7b,0x12,0x05,0xaa,0xef,0x03,0x00
.else
	.byte 0xc5,0x7b,0x12,0x05,0x4a,0xf0,0x03,0x00
.endif
	vmovdqa ymm14, ymmword ptr [rip + stb_image_block_186700]
	vpbroadcastq xmm7, qword ptr [rip + stb_image_long_16d100]
	vmovdqa ymm13, ymmword ptr [rip + stb_image_block_186720]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0x21,0xef,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0xc1,0xef,0x03,0x00
.endif
	vmovdqa xmm11, xmmword ptr [rip + stb_image_block_16c000]
	vpcmpeqd xmm10, xmm10, xmm10
	jmp .L12ef62
	mov rcx, qword ptr [rbp - 176]
	mov rdx, qword ptr [rbp - 440]
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 288], rsi
	test ecx, ecx
	jle .L12e63c
	cmp ecx, 16
	jb .L12e50b
	mov rax, qword ptr [rbp - 56]
	mov rsi, r11
	mov r10d, 0
	mov r11, rsi
	sub rax, r8
	cmp rax, 128
	mov rax, qword ptr [rbp - 48]
	jb .L12e626
	cmp ecx, 128
	jae .L12e513
	xor r9d, r9d
	jmp .L12e5f3
	cmp dword ptr [rbp - 104], 0
	jle .L12ef62
	cmp dword ptr [rbp - 104], 16
	mov rdx, r11
	jb .L12e891
	mov rdi, qword ptr [rbp - 56]
	mov esi, 0
	sub rdi, r8
	mov r8, rdx
	cmp rdi, 128
	jb .L12e9bf
	cmp dword ptr [rbp - 104], 128
	jae .L12e89b
	xor edi, edi
	mov r8, rdx
	jmp .L12e984
	mov rcx, qword ptr [rbp - 176]
	mov rdx, qword ptr [rbp - 440]
	mov rax, qword ptr [rbp - 48]
	mov r14, rsi
	test ecx, ecx
	jle .L12eb40
	cmp ecx, 16
	jb .L12e9df
	mov rax, qword ptr [rbp - 56]
	mov rsi, r11
	mov r10d, 0
	mov r11, rsi
	sub rax, r8
	cmp rax, 128
	mov rax, qword ptr [rbp - 48]
	jb .L12eb27
	cmp ecx, 128
	jae .L12e9e7
	xor r9d, r9d
	jmp .L12eaeb
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 248]
	mov rdx, qword ptr [rbp - 88]
	vzeroupper
	call memcpy_import
	vpbroadcastb ymm4, byte ptr [rip + stb_image_byte_1bce1a]
	vpbroadcastq xmm9, qword ptr [rip + stb_image_long_16d038]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0x0e,0xef,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0xae,0xef,0x03,0x00
.endif
	vpbroadcastq xmm1, qword ptr [rip + stb_image_long_16d390]
	vpbroadcastq xmm2, qword ptr [rip + stb_image_long_16d1b0]
	vpbroadcastb xmm15, byte ptr [rip + stb_image_byte_1bce1a]
.if GAME_VERSION == 1002
	.byte 0xc5,0x7b,0x12,0x05,0x1b,0xee,0x03,0x00
.else
	.byte 0xc5,0x7b,0x12,0x05,0xbb,0xee,0x03,0x00
.endif
	vmovdqa ymm14, ymmword ptr [rip + stb_image_block_186700]
	vpbroadcastq xmm7, qword ptr [rip + stb_image_long_16d100]
	vmovdqa ymm13, ymmword ptr [rip + stb_image_block_186720]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0x92,0xed,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0x32,0xee,0x03,0x00
.endif
	vmovdqa xmm11, xmmword ptr [rip + stb_image_block_16c000]
	mov rax, qword ptr [rbp - 104]
	vpcmpeqd xmm10, xmm10, xmm10
	cmp dword ptr [rbp - 176], eax
	jge .L12ef62
	cmp byte ptr [rbp - 57], 0
	mov rsi, qword ptr [rbp - 88]
	jne .L12ed99
	cmp qword ptr [rbp - 72], 128
	jae .L12ec4d
	xor eax, eax
	jmp .L12ed3c
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 248]
	mov rdx, qword ptr [rbp - 88]
	vzeroupper
	call memcpy_import
	vpbroadcastb ymm4, byte ptr [rip + stb_image_byte_1bce1a]
	vpbroadcastq xmm9, qword ptr [rip + stb_image_long_16d038]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0x59,0xee,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0xf9,0xee,0x03,0x00
.endif
	vpbroadcastq xmm1, qword ptr [rip + stb_image_long_16d390]
	vpbroadcastq xmm2, qword ptr [rip + stb_image_long_16d1b0]
	vpbroadcastb xmm15, byte ptr [rip + stb_image_byte_1bce1a]
.if GAME_VERSION == 1002
	.byte 0xc5,0x7b,0x12,0x05,0x66,0xed,0x03,0x00
.else
	.byte 0xc5,0x7b,0x12,0x05,0x06,0xee,0x03,0x00
.endif
	vmovdqa ymm14, ymmword ptr [rip + stb_image_block_186700]
	vpbroadcastq xmm7, qword ptr [rip + stb_image_long_16d100]
	vmovdqa ymm13, ymmword ptr [rip + stb_image_block_186720]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0xdd,0xec,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0x7d,0xed,0x03,0x00
.endif
	vmovdqa xmm11, xmmword ptr [rip + stb_image_block_16c000]
	mov rax, qword ptr [rbp - 104]
	vpcmpeqd xmm10, xmm10, xmm10
	cmp dword ptr [rbp - 176], eax
	jge .L12ef62
	cmp byte ptr [rbp - 57], 0
	mov rsi, qword ptr [rbp - 88]
	jne .L12ef3a
	cmp qword ptr [rbp - 72], 128
	jae .L12edc5
	xor eax, eax
	jmp .L12eed8
.L12e50b:
	xor r10d, r10d
	jmp .L12e626
.L12e513:
	mov r10, qword ptr [rbp - 144]
	mov rax, qword ptr [rbp - 56]
	vmovaps xmm12, xmm8
	vmovdqa ymm8, ymm14
	vmovdqa xmm14, xmm11
	vmovdqa ymm11, ymm13
	vmovdqa xmm13, xmm7
	vmovdqa xmm7, xmm9
	vmovaps xmm9, xmm0
	vmovdqa xmm10, xmm1
	vmovdqa xmm6, xmm2
	vmovaps xmm5, xmm3
	xor r11d, r11d
	add r10, rax
.L12e550:
	vmovdqu ymm0, ymmword ptr [r9 + r11 - 96]
	vmovdqu ymm1, ymmword ptr [r9 + r11 - 64]
	vmovdqu ymm2, ymmword ptr [r9 + r11 - 32]
	vmovdqu ymm3, ymmword ptr [r9 + r11]
	vpaddb ymm0, ymm0, ymmword ptr [r14 + r11 + 1]
	vpaddb ymm1, ymm1, ymmword ptr [r14 + r11 + 33]
	vpaddb ymm2, ymm2, ymmword ptr [r14 + r11 + 65]
	vpaddb ymm3, ymm3, ymmword ptr [r14 + r11 + 97]
	vmovdqu ymmword ptr [r10 + r11 - 96], ymm0
	vmovdqu ymmword ptr [r10 + r11 - 64], ymm1
	vmovdqu ymmword ptr [r10 + r11 - 32], ymm2
	vmovdqu ymmword ptr [r10 + r11], ymm3
	sub r11, -128
	cmp rdx, r11
	jne .L12e550
	mov rax, qword ptr [rbp - 48]
	vmovdqa xmm1, xmm10
	vmovaps xmm0, xmm9
	vmovdqa xmm9, xmm7
	vmovdqa xmm7, xmm13
	vmovdqa ymm13, ymm11
	vmovdqa xmm11, xmm14
	vmovdqa ymm14, ymm8
	vmovaps xmm3, xmm5
	vmovdqa xmm2, xmm6
	vpcmpeqd xmm10, xmm10, xmm10
	vmovaps xmm8, xmm12
	mov r11, rsi
	cmp rdx, rcx
	je .L12e63c
	mov r9, rdx
	mov r10, rdx
	test cl, 112
	je .L12e626
.L12e5f3:
	mov rdx, qword ptr [rbp - 424]
	vmovaps xmm5, xmm0
.L12e5fe:
	vmovdqu xmm0, xmmword ptr [r11 + r9]
	vpaddb xmm0, xmm0, xmmword ptr [r14 + r9 + 1]
	vmovdqu xmmword ptr [rax + r9], xmm0
	add r9, 16
	cmp rdx, r9
	jne .L12e5fe
	mov r10, rdx
	vmovaps xmm0, xmm5
	cmp rdx, rcx
	je .L12e63c
.L12e626:
	movzx r9d, byte ptr [r11 + r10]
	add r9b, byte ptr [r14 + r10 + 1]
	mov byte ptr [rax + r10], r9b
	inc r10
	cmp rcx, r10
	jne .L12e626
.L12e63c:
	mov rbx, qword ptr [rbp - 288]
	cmp ecx, dword ptr [rbp - 104]
	jge .L12ef62
	cmp qword ptr [rbp - 72], 16
	mov r9, qword ptr [rbp - 88]
	mov rsi, r11
	mov qword ptr [rbp - 448], r12
	jae .L12e6e7
.L12e665:
	mov rcx, qword ptr [rbp - 232]
	mov rax, qword ptr [rbp - 56]
	mov r10, qword ptr [rbp - 48]
	mov r8, r15
	mov r11, r13
	add rbx, rcx
	lea rdi, [rcx + rax]
.L12e681:
	mov rax, r13
	movzx r13d, byte ptr [rbx + r9]
	movzx r14d, byte ptr [rdi + r9]
	movzx r12d, byte ptr [rsi + r9]
	lea ecx, [r13 + 2*r13]
	sub ecx, r12d
	sub ecx, r14d
	cmp r14d, r12d
	mov edx, r12d
	cmovg r12d, r14d
	cmovl edx, r14d
	cmp r12d, ecx
	cmovle r13d, edx
	cmp ecx, edx
	cmovle r13d, r12d
	add r13b, byte ptr [r11 + r9]
	mov r12, qword ptr [rbp - 448]
	inc rdi
	inc rbx
	inc r11
	inc rsi
	dec r8
	mov byte ptr [r10 + r9], r13b
	mov r13, rax
	inc r10
	cmp r9, r8
	jne .L12e681
	jmp .L12ef62
.L12e6e7:
	cmp dword ptr [rbp - 176], 32
	mov r9, qword ptr [rbp - 88]
	jb .L12e665
	mov r10, qword ptr [rbp - 56]
	mov r9, qword ptr [rbp - 88]
	sub r10, r8
	cmp r10, 32
	jb .L12e665
	mov r9, qword ptr [rbp - 88]
	mov rax, qword ptr [rbp - 56]
	lea r10, [r9 + rax]
	sub r10, r8
	cmp r10, 32
	jb .L12e665
	cmp qword ptr [rbp - 72], 32
	mov rdx, rsi
	jae .L12f63c
	xor r8d, r8d
	mov rsi, rdx
.L12e73a:
	mov rcx, qword ptr [rbp - 304]
	mov rax, qword ptr [rbp - 56]
	mov r10, qword ptr [rbp - 152]
	mov r11, qword ptr [rbp - 120]
	mov r12, qword ptr [rbp - 48]
	lea r9, [rcx + rax]
.L12e758:
	vpmovzxbd ymm5, qword ptr [rsi + r8 + 8]
	vpbroadcastd ymm6, dword ptr [rip + stb_image_int_16c73c]
	vpmovzxbd ymm4, qword ptr [rsi + r8]
	vpmovzxbd ymm1, qword ptr [r12 + r8 + 8]
	vpmovzxbd ymm3, qword ptr [rdi + r8 + 8]
	vpmovzxbd ymm0, qword ptr [r12 + r8]
	vpmovzxbd ymm2, qword ptr [rdi + r8]
	add r12, 16
	add rsi, 16
	add r11, -16
	add rdi, 16
	vpmaddwd ymm7, ymm5, ymm6
	vpmaddwd ymm6, ymm4, ymm6
	vpaddd ymm8, ymm3, ymm1
	vpminsd ymm9, ymm0, ymm2
	vpsubd ymm7, ymm7, ymm8
	vpaddd ymm8, ymm2, ymm0
	vpmaxsd ymm0, ymm0, ymm2
	vpsubd ymm6, ymm6, ymm8
	vpminsd ymm8, ymm1, ymm3
	vpmaxsd ymm1, ymm1, ymm3
	vpcmpgtd ymm3, ymm0, ymm6
	vpcmpgtd ymm2, ymm1, ymm7
	vpcmpgtd ymm6, ymm6, ymm9
	vblendvps ymm3, ymm9, ymm4, ymm3
	vblendvps ymm2, ymm8, ymm5, ymm2
	vpcmpgtd ymm5, ymm7, ymm8
	vblendvps ymm1, ymm1, ymm2, ymm5
	vblendvps ymm0, ymm0, ymm3, ymm6
	vpackusdw ymm0, ymm0, ymm1
	vextracti128 xmm1, ymm0, 1
	vpackuswb xmm0, xmm0, xmm1
	vpshufd xmm0, xmm0, 216
	vpaddb xmm0, xmm0, xmmword ptr [r10 + r8]
	add r10, 16
	vmovdqu xmmword ptr [r9 + r8], xmm0
	add r9, 16
	cmp r8, r11
	jne .L12e758
	vpbroadcastq xmm1, qword ptr [rip + stb_image_long_16d390]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0xae,0xea,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0x4e,0xeb,0x03,0x00
.endif
	vpbroadcastq xmm9, qword ptr [rip + stb_image_long_16d038]
	vpbroadcastb ymm4, byte ptr [rip + stb_image_byte_1bce1a]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0x5c,0xe9,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0xfc,0xe9,0x03,0x00
.endif
	vpbroadcastq xmm7, qword ptr [rip + stb_image_long_16d100]
.if GAME_VERSION == 1002
	.byte 0xc5,0x7b,0x12,0x05,0xb3,0xe9,0x03,0x00
.else
	.byte 0xc5,0x7b,0x12,0x05,0x53,0xea,0x03,0x00
.endif
	vpbroadcastq xmm2, qword ptr [rip + stb_image_long_16d1b0]
	mov r9, qword ptr [rbp - 216]
	mov rcx, qword ptr [rbp - 120]
	mov r12, qword ptr [rbp - 448]
	mov rbx, qword ptr [rbp - 288]
	mov rsi, rdx
	cmp qword ptr [rbp - 72], rcx
	jne .L12e665
	jmp .L12ef62
.L12e891:
	xor esi, esi
	mov r8, rdx
	jmp .L12e9bf
.L12e89b:
	mov rcx, qword ptr [rbp - 144]
	mov rax, qword ptr [rbp - 56]
	vmovaps xmm12, xmm8
	vmovdqa ymm8, ymm14
	vmovdqa xmm14, xmm11
	vmovdqa ymm11, ymm13
	vmovdqa xmm13, xmm7
	vmovdqa xmm7, xmm9
	vmovaps xmm9, xmm0
	vmovdqa xmm10, xmm1
	vmovdqa xmm6, xmm2
	vmovaps xmm5, xmm3
	xor edi, edi
	lea rsi, [rcx + rax]
	mov rcx, qword ptr [rbp - 400]
.L12e8df:
	vmovdqu ymm0, ymmword ptr [r9 + rdi - 96]
	vmovdqu ymm1, ymmword ptr [r9 + rdi - 64]
	vmovdqu ymm2, ymmword ptr [r9 + rdi - 32]
	vmovdqu ymm3, ymmword ptr [r9 + rdi]
	vpaddb ymm0, ymm0, ymmword ptr [r13 + rdi]
	vpaddb ymm1, ymm1, ymmword ptr [r13 + rdi + 32]
	vpaddb ymm2, ymm2, ymmword ptr [r13 + rdi + 64]
	vpaddb ymm3, ymm3, ymmword ptr [r13 + rdi + 96]
	vmovdqu ymmword ptr [rsi + rdi - 96], ymm0
	vmovdqu ymmword ptr [rsi + rdi - 64], ymm1
	vmovdqu ymmword ptr [rsi + rdi - 32], ymm2
	vmovdqu ymmword ptr [rsi + rdi], ymm3
	sub rdi, -128
	cmp rcx, rdi
	jne .L12e8df
	vmovdqa xmm1, xmm10
	vmovaps xmm0, xmm9
	vmovdqa xmm9, xmm7
	vmovdqa xmm7, xmm13
	vmovdqa ymm13, ymm11
	vmovdqa xmm11, xmm14
	vmovdqa ymm14, ymm8
	vmovaps xmm3, xmm5
	vmovdqa xmm2, xmm6
	vpcmpeqd xmm10, xmm10, xmm10
	vmovaps xmm8, xmm12
	cmp rcx, qword ptr [rbp - 104]
	je .L12ef62
	mov rsi, qword ptr [rbp - 400]
	test byte ptr [rbp - 104], 112
	mov r8, rdx
	mov rdi, rsi
	je .L12e9bf
.L12e984:
	mov rcx, qword ptr [rbp - 696]
	mov rax, qword ptr [rbp - 48]
	vmovaps xmm5, xmm0
.L12e993:
	vmovdqu xmm0, xmmword ptr [r8 + rdi]
	vpaddb xmm0, xmm0, xmmword ptr [r13 + rdi]
	vmovdqu xmmword ptr [rax + rdi], xmm0
	add rdi, 16
	cmp rcx, rdi
	jne .L12e993
	mov rsi, rcx
	vmovaps xmm0, xmm5
	cmp rcx, qword ptr [rbp - 104]
	je .L12ef62
.L12e9bf:
	movzx edi, byte ptr [r8 + rsi]
	add dil, byte ptr [r13 + rsi]
	mov rax, qword ptr [rbp - 48]
	mov byte ptr [rax + rsi], dil
	inc rsi
	cmp qword ptr [rbp - 104], rsi
	jne .L12e9bf
	jmp .L12ef62
.L12e9df:
	xor r10d, r10d
	jmp .L12eb27
.L12e9e7:
	mov r10, qword ptr [rbp - 144]
	mov rax, qword ptr [rbp - 56]
	vmovaps xmm12, xmm8
	vmovdqa ymm8, ymm14
	vmovdqa xmm14, xmm11
	vmovdqa ymm11, ymm13
	vmovdqa xmm13, xmm7
	vmovdqa xmm7, xmm9
	vmovaps xmm9, xmm0
	vmovdqa xmm10, xmm1
	vmovdqa xmm6, xmm2
	vmovaps xmm5, xmm3
	xor r11d, r11d
	add r10, rax
.L12ea24:
	vmovdqu ymm0, ymmword ptr [r9 + r11 - 96]
	vmovdqu ymm1, ymmword ptr [r9 + r11 - 64]
	vmovdqu ymm2, ymmword ptr [r9 + r11 - 32]
	vmovdqu ymm3, ymmword ptr [r9 + r11]
	vpsrlw ymm0, ymm0, 1
	vpsrlw ymm1, ymm1, 1
	vpsrlw ymm2, ymm2, 1
	vpsrlw ymm3, ymm3, 1
	vpand ymm0, ymm0, ymm4
	vpand ymm1, ymm1, ymm4
	vpand ymm2, ymm2, ymm4
	vpand ymm3, ymm3, ymm4
	vpaddb ymm0, ymm0, ymmword ptr [r13 + r11]
	vpaddb ymm1, ymm1, ymmword ptr [r13 + r11 + 32]
	vpaddb ymm2, ymm2, ymmword ptr [r13 + r11 + 64]
	vpaddb ymm3, ymm3, ymmword ptr [r13 + r11 + 96]
	vmovdqu ymmword ptr [r10 + r11 - 96], ymm0
	vmovdqu ymmword ptr [r10 + r11 - 64], ymm1
	vmovdqu ymmword ptr [r10 + r11 - 32], ymm2
	vmovdqu ymmword ptr [r10 + r11], ymm3
	sub r11, -128
	cmp rdx, r11
	jne .L12ea24
	mov rax, qword ptr [rbp - 48]
	vmovdqa xmm1, xmm10
	vmovaps xmm0, xmm9
	vmovdqa xmm9, xmm7
	vmovdqa xmm7, xmm13
	vmovdqa ymm13, ymm11
	vmovdqa xmm11, xmm14
	vmovdqa ymm14, ymm8
	vmovaps xmm3, xmm5
	vmovdqa xmm2, xmm6
	vpcmpeqd xmm10, xmm10, xmm10
	vmovaps xmm8, xmm12
	mov r11, rsi
	cmp rdx, rcx
	je .L12eb40
	mov r9, rdx
	mov r10, rdx
	test cl, 112
	je .L12eb27
.L12eaeb:
	mov rdx, qword ptr [rbp - 424]
	vmovaps xmm5, xmm0
.L12eaf6:
	vmovdqu xmm0, xmmword ptr [r11 + r9]
	vpsrlw xmm0, xmm0, 1
	vpand xmm0, xmm15, xmm0
	vpaddb xmm0, xmm0, xmmword ptr [r13 + r9]
	vmovdqu xmmword ptr [rax + r9], xmm0
	add r9, 16
	cmp rdx, r9
	jne .L12eaf6
	mov r10, rdx
	vmovaps xmm0, xmm5
	cmp rdx, rcx
	je .L12eb40
.L12eb27:
	movzx r9d, byte ptr [r11 + r10]
	shr r9b
	add r9b, byte ptr [r13 + r10]
	mov byte ptr [rax + r10], r9b
	inc r10
	cmp rcx, r10
	jne .L12eb27
.L12eb40:
	cmp ecx, dword ptr [rbp - 104]
	jge .L12ef62
	cmp qword ptr [rbp - 72], 16
	mov r9, qword ptr [rbp - 88]
	jae .L12eb8d
.L12eb54:
	mov rcx, qword ptr [rbp - 232]
	mov rax, qword ptr [rbp - 56]
	lea rsi, [rcx + rax]
.L12eb63:
	movzx edi, byte ptr [r11 + r9]
	movzx r8d, byte ptr [rsi + r9]
	mov rax, qword ptr [rbp - 48]
	add r8d, edi
	shr r8d
	add r8b, byte ptr [r13 + r9]
	mov byte ptr [rax + r9], r8b
	inc r9
	cmp r15, r9
	jne .L12eb63
	jmp .L12ef62
.L12eb8d:
	mov r10, qword ptr [rbp - 56]
	mov r9, qword ptr [rbp - 88]
	sub r10, r8
	cmp r10, 32
	jb .L12eb54
	cmp dword ptr [rbp - 176], 32
	mov r9, qword ptr [rbp - 88]
	jb .L12eb54
	cmp qword ptr [rbp - 72], 32
	mov rsi, r11
	jae .L12f80f
	xor edi, edi
.L12ebbb:
	mov rcx, qword ptr [rbp - 304]
	mov rax, qword ptr [rbp - 56]
	mov r9, qword ptr [rbp - 152]
	mov r10, qword ptr [rbp - 120]
	mov r11, qword ptr [rbp - 48]
	vmovaps xmm6, xmm0
	vmovdqa xmm5, xmm1
	add r14, rcx
	lea r8, [rcx + rax]
.L12ebe4:
	vpmovzxbw ymm0, xmmword ptr [r14 + rdi]
	vpmovzxbw ymm1, xmmword ptr [r11 + rdi]
	add r11, 16
	add r10, -16
	add r14, 16
	vpaddw ymm0, ymm1, ymm0
	vpsrlw ymm0, ymm0, 1
	vextracti128 xmm1, ymm0, 1
	vpackuswb xmm0, xmm0, xmm1
	vpaddb xmm0, xmm0, xmmword ptr [r9 + rdi]
	add r9, 16
	vmovdqu xmmword ptr [r8 + rdi], xmm0
	add r8, 16
	cmp rdi, r10
	jne .L12ebe4
	mov r9, qword ptr [rbp - 216]
	mov rcx, qword ptr [rbp - 120]
	vmovdqa xmm1, xmm5
	vmovaps xmm0, xmm6
	mov r11, rsi
	cmp qword ptr [rbp - 72], rcx
	jne .L12eb54
	jmp .L12ef62
.L12ec4d:
	mov rax, qword ptr [rbp - 144]
	mov rcx, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 320]
	vmovaps xmm12, xmm8
	vmovdqa ymm8, ymm14
	vmovdqa xmm14, xmm11
	vmovdqa ymm11, ymm13
	vmovdqa xmm13, xmm7
	vmovdqa xmm7, xmm9
	vmovaps xmm9, xmm0
	vmovdqa xmm10, xmm1
	vmovdqa xmm6, xmm2
	vmovaps xmm5, xmm3
	xor edi, edi
	add rax, rcx
	mov rcx, qword ptr [rbp - 88]
	lea rsi, [rax + rcx]
	mov rcx, qword ptr [rbp - 192]
.L12ec9f:
	vmovdqu ymm0, ymmword ptr [rax + rdi - 96]
	vmovdqu ymm1, ymmword ptr [rax + rdi - 64]
	vmovdqu ymm2, ymmword ptr [rax + rdi - 32]
	vmovdqu ymm3, ymmword ptr [rax + rdi]
	vpaddb ymm0, ymm0, ymmword ptr [rdx + rdi - 96]
	vpaddb ymm1, ymm1, ymmword ptr [rdx + rdi - 64]
	vpaddb ymm2, ymm2, ymmword ptr [rdx + rdi - 32]
	vpaddb ymm3, ymm3, ymmword ptr [rdx + rdi]
	vmovdqu ymmword ptr [rsi + rdi - 96], ymm0
	vmovdqu ymmword ptr [rsi + rdi - 64], ymm1
	vmovdqu ymmword ptr [rsi + rdi - 32], ymm2
	vmovdqu ymmword ptr [rsi + rdi], ymm3
	sub rdi, -128
	cmp rcx, rdi
	jne .L12ec9f
	vmovdqa xmm1, xmm10
	vmovaps xmm0, xmm9
	vmovdqa xmm9, xmm7
	vmovdqa xmm7, xmm13
	vmovdqa ymm13, ymm11
	vmovdqa xmm11, xmm14
	vmovdqa ymm14, ymm8
	vmovaps xmm3, xmm5
	vmovdqa xmm2, xmm6
	vpcmpeqd xmm10, xmm10, xmm10
	vmovaps xmm8, xmm12
	cmp qword ptr [rbp - 72], rcx
	je .L12ef62
	test byte ptr [rbp - 72], 112
	mov rax, qword ptr [rbp - 192]
	mov rsi, qword ptr [rbp - 392]
	je .L12ed99
.L12ed3c:
	mov rcx, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 416]
	vmovaps xmm5, xmm0
	lea rsi, [rax + rcx]
	lea rdi, [rdx + rax]
	add rsi, qword ptr [rbp - 160]
	add rax, qword ptr [rbp - 152]
	mov rcx, qword ptr [rbp - 88]
.L12ed65:
	vmovdqu xmm0, xmmword ptr [rsi]
	vpaddb xmm0, xmm0, xmmword ptr [rax]
	add rax, 16
	vmovdqu xmmword ptr [rsi + rcx], xmm0
	add rsi, 16
	add rdi, 16
	jne .L12ed65
	mov rsi, qword ptr [rbp - 216]
	mov rax, qword ptr [rbp - 120]
	vmovaps xmm0, xmm5
	cmp qword ptr [rbp - 72], rax
	je .L12ef62
.L12ed99:
	mov rax, qword ptr [rbp - 232]
	mov rcx, qword ptr [rbp - 56]
	add rax, rcx
.L12eda7:
	movzx edi, byte ptr [rax + rsi]
	add dil, byte ptr [r13 + rsi]
	mov rcx, qword ptr [rbp - 48]
	mov byte ptr [rcx + rsi], dil
	inc rsi
	cmp r15, rsi
	jne .L12eda7
	jmp .L12ef62
.L12edc5:
	mov rax, qword ptr [rbp - 144]
	mov rcx, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 320]
	vmovaps xmm12, xmm8
	vmovdqa ymm8, ymm14
	vmovdqa xmm14, xmm11
	vmovdqa ymm11, ymm13
	vmovdqa xmm13, xmm7
	vmovdqa xmm7, xmm9
	vmovaps xmm9, xmm0
	vmovdqa xmm10, xmm1
	vmovdqa xmm6, xmm2
	vmovaps xmm5, xmm3
	xor edi, edi
	add rax, rcx
	mov rcx, qword ptr [rbp - 88]
	lea rsi, [rax + rcx]
	mov rcx, qword ptr [rbp - 192]
.L12ee17:
	vmovdqu ymm0, ymmword ptr [rax + rdi - 96]
	vmovdqu ymm1, ymmword ptr [rax + rdi - 64]
	vmovdqu ymm2, ymmword ptr [rax + rdi - 32]
	vmovdqu ymm3, ymmword ptr [rax + rdi]
	vpsrlw ymm0, ymm0, 1
	vpsrlw ymm1, ymm1, 1
	vpsrlw ymm2, ymm2, 1
	vpsrlw ymm3, ymm3, 1
	vpand ymm0, ymm0, ymm4
	vpand ymm1, ymm1, ymm4
	vpand ymm2, ymm2, ymm4
	vpand ymm3, ymm3, ymm4
	vpaddb ymm0, ymm0, ymmword ptr [rdx + rdi - 96]
	vpaddb ymm1, ymm1, ymmword ptr [rdx + rdi - 64]
	vpaddb ymm2, ymm2, ymmword ptr [rdx + rdi - 32]
	vpaddb ymm3, ymm3, ymmword ptr [rdx + rdi]
	vmovdqu ymmword ptr [rsi + rdi - 96], ymm0
	vmovdqu ymmword ptr [rsi + rdi - 64], ymm1
	vmovdqu ymmword ptr [rsi + rdi - 32], ymm2
	vmovdqu ymmword ptr [rsi + rdi], ymm3
	sub rdi, -128
	cmp rcx, rdi
	jne .L12ee17
	vmovdqa xmm1, xmm10
	vmovaps xmm0, xmm9
	vmovdqa xmm9, xmm7
	vmovdqa xmm7, xmm13
	vmovdqa ymm13, ymm11
	vmovdqa xmm11, xmm14
	vmovdqa ymm14, ymm8
	vmovaps xmm3, xmm5
	vmovdqa xmm2, xmm6
	vpcmpeqd xmm10, xmm10, xmm10
	vmovaps xmm8, xmm12
	cmp qword ptr [rbp - 72], rcx
	je .L12ef62
	test byte ptr [rbp - 72], 112
	mov rax, qword ptr [rbp - 192]
	mov rsi, qword ptr [rbp - 392]
	je .L12ef3a
.L12eed8:
	mov rcx, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 416]
	vmovaps xmm5, xmm0
	lea rsi, [rax + rcx]
	lea rdi, [rdx + rax]
	add rsi, qword ptr [rbp - 160]
	add rax, qword ptr [rbp - 152]
	mov rcx, qword ptr [rbp - 88]
.L12ef01:
	vmovdqu xmm0, xmmword ptr [rsi]
	vpsrlw xmm0, xmm0, 1
	vpand xmm0, xmm15, xmm0
	vpaddb xmm0, xmm0, xmmword ptr [rax]
	add rax, 16
	vmovdqu xmmword ptr [rsi + rcx], xmm0
	add rsi, 16
	add rdi, 16
	jne .L12ef01
	mov rsi, qword ptr [rbp - 216]
	mov rax, qword ptr [rbp - 120]
	vmovaps xmm0, xmm5
	cmp qword ptr [rbp - 72], rax
	je .L12ef62
.L12ef3a:
	mov rax, qword ptr [rbp - 232]
	mov rcx, qword ptr [rbp - 56]
	add rax, rcx
.L12ef48:
	movzx ecx, byte ptr [rax + rsi]
	mov rdx, qword ptr [rbp - 48]
	shr cl
	add cl, byte ptr [r14 + rsi + 1]
	mov byte ptr [rdx + rsi], cl
	inc rsi
	cmp r15, rsi
	jne .L12ef48
.L12ef62:
	mov eax, dword ptr [rbp - 196]
	imul eax, dword ptr [rbp - 328]
	mov r8, qword ptr [rbp - 136]
	mov ecx, dword ptr [rbp + 16]
	mov r12d, r12d
	lea rdi, [r8 + rax]
	cmp ecx, 7
	jg .L12f018
	cmp dword ptr [rbp + 24], 0
	mov edx, dword ptr [rbp - 112]
	mov r11, qword ptr [rbp - 312]
	mov r14, qword ptr [rbp - 744]
	mov sil, 1
	jne .L12efb5
	mov rax, qword ptr [rbp - 728]
	mov rsi, qword ptr [rbp - 720]
	movzx esi, byte ptr [rsi + rax]
.L12efb5:
	cmp ecx, 4
	je .L12f0f5
	cmp ecx, 2
	jne .L12f142
	cmp dword ptr [rbp - 128], 0
	je .L12f189
	mov rax, qword ptr [rbp - 136]
	xor r9d, r9d
	xor r10d, r10d
	lea r8, [rax + r12]
	jmp .L12f001
.L12efe4:
	mov eax, r10d
	shl r10b, 2
	shr al, 6
	mul sil
	mov byte ptr [r8 + r9], al
	inc r9
	cmp r11d, r9d
	je .L12f189
.L12f001:
	test r9b, 3
	jne .L12efe4
	mov rax, qword ptr [rbp - 48]
	movzx r10d, byte ptr [rax]
	inc rax
	mov qword ptr [rbp - 48], rax
	jmp .L12efe4
.L12f018:
	mov esi, dword ptr [rbp - 112]
	mov rdx, qword ptr [rbp - 312]
	mov rbx, qword ptr [rbp - 296]
	cmp ecx, 8
	jne .L12f07f
	cmp esi, dword ptr [rbp - 108]
	je .L12e07f
	cmp esi, 1
	jne .L12f240
	cmp dword ptr [rbp - 80], 0
	js .L12e0f6
	mov rcx, qword ptr [rbp - 80]
	mov rsi, rcx
	cmp ecx, 15
	jae .L12f391
.L12f05a:
	lea eax, [rsi + rsi]
.L12f05d:
	lea ecx, [rax + 1]
	mov edx, eax
	add eax, -2
	mov byte ptr [rdi + rcx], -1
	mov rcx, qword ptr [rbp - 48]
	movzx ecx, byte ptr [rcx + rsi]
	add rsi, -1
	mov byte ptr [rdi + rdx], cl
	jb .L12f05d
	jmp .L12e0f6
.L12f07f:
	cmp ecx, 16
	jne .L12e0f6
	cmp esi, dword ptr [rbp - 108]
	jne .L12f2a7
	cmp dword ptr [rbp - 128], 0
	je .L12e0f6
	xor esi, esi
	cmp dword ptr [rbp - 128], 8
	jb .L12f0d1
	mov rcx, qword ptr [rbp - 688]
	mov r9, qword ptr [rbp - 56]
	add rcx, r9
	cmp rdi, rcx
	jae .L12f628
	mov rcx, qword ptr [rbp - 656]
	add rcx, r8
	add rax, rcx
	cmp qword ptr [rbp - 48], rax
	jae .L12f628
.L12f0d1:
	mov rax, qword ptr [rbp - 48]
.L12f0d5:
	mov r8, qword ptr [rbp - 128]
	sub r8d, esi
	xor esi, esi
.L12f0de:
	movzx ecx, word ptr [rax + 2*rsi]
	movbe word ptr [rdi + 2*rsi], cx
	inc rsi
	cmp r8d, esi
	jne .L12f0de
	jmp .L12e0f6
.L12f0f5:
	cmp dword ptr [rbp - 128], 0
	je .L12f189
	mov rax, qword ptr [rbp - 136]
	xor r9d, r9d
	xor r10d, r10d
	lea r8, [rax + r12]
	jmp .L12f12b
.L12f112:
	mov eax, r10d
	shl r10b, 4
	shr al, 4
	mul sil
	mov byte ptr [r8 + r9], al
	inc r9
	cmp r11d, r9d
	je .L12f189
.L12f12b:
	test r9b, 1
	jne .L12f112
	mov rax, qword ptr [rbp - 48]
	movzx r10d, byte ptr [rax]
	inc rax
	mov qword ptr [rbp - 48], rax
	jmp .L12f112
.L12f142:
	cmp dword ptr [rbp - 128], 0
	je .L12f189
	mov rax, qword ptr [rbp - 136]
	xor r8d, r8d
	xor r9d, r9d
	add rax, r12
	jmp .L12f172
.L12f15a:
	mov ecx, r9d
	add r9b, r9b
	sar cl, 7
	and cl, sil
	mov byte ptr [rax + r8], cl
	inc r8
	cmp r11d, r8d
	je .L12f189
.L12f172:
	test r8b, 7
	jne .L12f15a
	mov rcx, qword ptr [rbp - 48]
	movzx r9d, byte ptr [rcx]
	inc rcx
	mov qword ptr [rbp - 48], rcx
	jmp .L12f15a
.L12f189:
	mov r11, qword ptr [rbp - 752]
	mov r8, qword ptr [rbp - 136]
	cmp edx, dword ptr [rbp - 108]
	je .L12e0f6
	cmp edx, 1
	jne .L12f1dc
	cmp dword ptr [rbp - 80], 0
	js .L12e0f6
	mov rsi, qword ptr [rbp - 80]
	add r8, r12
	mov rax, qword ptr [rbp - 432]
.L12f1bd:
	lea ecx, [rax + 1]
	mov edx, eax
	add eax, -2
	mov byte ptr [rdi + rcx], -1
	movzx ecx, byte ptr [r8 + rsi]
	add rsi, -1
	mov byte ptr [rdi + rdx], cl
	jb .L12f1bd
	jmp .L12e0f6
.L12f1dc:
	cmp dword ptr [rbp - 80], 0
	js .L12e0f6
	add r8, qword ptr [rbp - 712]
	xor eax, eax
	add r8, r12
.L12f1f2:
	mov rsi, qword ptr [rbp - 776]
	lea rcx, [r14 + rax]
	mov r9, r8
	lea edx, [rcx - 1]
	add esi, eax
	add rax, -4
	mov byte ptr [rdi + rsi], -1
	movzx esi, byte ptr [r8]
	lea r8d, [rcx + 1]
	mov ecx, ecx
	mov byte ptr [rdi + r8], sil
	mov r8, r9
	movzx esi, byte ptr [r9 - 1]
	add r8, -3
	mov byte ptr [rdi + rcx], sil
	movzx ecx, byte ptr [r9 - 2]
	mov byte ptr [rdi + rdx], cl
	mov rdx, r11
	add rdx, rax
	jne .L12f1f2
	jmp .L12e0f6
.L12f240:
	cmp dword ptr [rbp - 80], 0
	js .L12e0f6
	mov rcx, qword ptr [rbp - 80]
	mov rsi, rcx
	cmp ecx, 15
	jae .L12f3ed
.L12f25a:
	lea r8, [rsi + 2*rsi]
	add r8, qword ptr [rbp - 56]
	lea rax, [rsi + 1]
	shl esi, 2
	add r8, qword ptr [rbp - 704]
.L12f270:
	lea ecx, [rsi + 3]
	lea edx, [rsi + 2]
	mov byte ptr [rdi + rcx], -1
	movzx ecx, byte ptr [r8]
	mov byte ptr [rdi + rdx], cl
	lea edx, [rsi + 1]
	movzx ecx, byte ptr [r8 - 1]
	mov byte ptr [rdi + rdx], cl
	mov edx, esi
	add esi, -4
	movzx ecx, byte ptr [r8 - 2]
	add r8, -3
	dec rax
	mov byte ptr [rdi + rdx], cl
	jne .L12f270
	jmp .L12e0f6
.L12f2a7:
	cmp esi, 1
	jne .L12f312
	test ebx, ebx
	je .L12e0f6
	xor esi, esi
	cmp ebx, 8
	jb .L12f2e8
	mov rcx, qword ptr [rbp - 56]
	add rcx, qword ptr [rbp - 624]
	cmp rdi, rcx
	jae .L12f8f1
	mov rcx, qword ptr [rbp - 616]
	add rcx, r8
	lea rax, [rax + rcx + 4]
	cmp qword ptr [rbp - 48], rax
	jae .L12f8f1
.L12f2e8:
	mov rax, qword ptr [rbp - 48]
.L12f2ec:
	mov r8d, ebx
	sub r8d, esi
	xor esi, esi
.L12f2f4:
	movzx ecx, word ptr [rax + 2*rsi]
	movbe word ptr [rdi + 4*rsi], cx
	mov word ptr [rdi + 4*rsi + 2], 65535
	inc rsi
	cmp r8d, esi
	jne .L12f2f4
	jmp .L12e0f6
.L12f312:
	test ebx, ebx
	je .L12e0f6
	xor esi, esi
	cmp ebx, 8
	jb .L12f34e
	mov rcx, qword ptr [rbp - 56]
	add rcx, qword ptr [rbp - 632]
	cmp rdi, rcx
	jae .L12f9ed
	mov rcx, qword ptr [rbp - 592]
	add rcx, r8
	lea rax, [rax + rcx + 8]
	cmp qword ptr [rbp - 48], rax
	jae .L12f9ed
.L12f34e:
	mov rax, qword ptr [rbp - 48]
.L12f352:
	mov r8d, ebx
	sub r8d, esi
	xor esi, esi
.L12f35a:
	movzx ecx, word ptr [rax]
	movbe word ptr [rdi + 8*rsi], cx
	movzx ecx, word ptr [rax + 2]
	movbe word ptr [rdi + 8*rsi + 2], cx
	movzx ecx, word ptr [rax + 4]
	add rax, 6
	movbe word ptr [rdi + 8*rsi + 4], cx
	mov word ptr [rdi + 8*rsi + 6], 65535
	inc rsi
	cmp r8d, esi
	jne .L12f35a
	jmp .L12e0f6
.L12f391:
	mov rcx, qword ptr [rbp - 672]
	mov rdx, qword ptr [rbp - 408]
	mov rsi, qword ptr [rbp - 80]
	add rcx, r8
	add rcx, rax
	add rdx, rcx
	cmp rdx, rcx
	seta cl
	or cl, byte ptr [rbp - 89]
	jne .L12f05a
	add r8, qword ptr [rbp - 432]
	mov rsi, qword ptr [rbp - 80]
	add r8, rax
	mov rax, qword ptr [rbp - 408]
	add rax, r8
	cmp rax, r8
	ja .L12f05a
	cmp dword ptr [rbp - 80], 127
	jae .L12fdae
	xor eax, eax
	jmp .L12fef0
.L12f3ed:
	mov rcx, qword ptr [rbp - 664]
	mov rsi, qword ptr [rbp - 272]
	add rcx, r8
	add rcx, rax
	lea rdx, [rcx + rsi]
	cmp rdx, rcx
	mov rdx, qword ptr [rbp - 680]
	seta cl
	add rdx, r8
	add rdx, rax
	add rsi, rdx
	cmp rsi, rdx
	mov rsi, qword ptr [rbp - 80]
	seta dl
	or dl, cl
	or dl, byte ptr [rbp - 90]
	jne .L12f25a
	mov rcx, qword ptr [rbp - 648]
	mov rdx, qword ptr [rbp - 272]
	mov rsi, qword ptr [rbp - 80]
	add rcx, r8
	add rcx, rax
	add rdx, rcx
	cmp rdx, rcx
	ja .L12f25a
	mov rcx, qword ptr [rbp - 640]
	mov rdx, qword ptr [rbp - 272]
	mov rsi, qword ptr [rbp - 80]
	add rcx, r8
	add rcx, rax
	add rdx, rcx
	cmp rdx, rcx
	ja .L12f25a
	mov rcx, qword ptr [rbp - 280]
	add rcx, r8
	lea rcx, [rax + rcx + 4]
	cmp qword ptr [rbp - 48], rcx
	jae .L12f4b2
	add r8, qword ptr [rbp - 608]
	mov rcx, qword ptr [rbp - 600]
	mov rdx, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 80]
	add rcx, rdx
	add r8, rax
	cmp r8, rcx
	jb .L12f25a
.L12f4b2:
	cmp dword ptr [rbp - 80], 31
	mov r14, r12
	mov r10, r13
	mov r9, r15
	jae .L12ff69
	vmovdqa xmm5, xmmword ptr [rip + stb_image_block_16c2a0]
	vmovdqa xmm6, xmmword ptr [rip + stb_image_block_16b750]
	xor r8d, r8d
	vpcmpeqd xmm10, xmm10, xmm10
.L12f4dd:
	mov rdx, qword ptr [rbp - 56]
	lea rsi, [r8 + 2*r8]
	mov rcx, qword ptr [rbp - 368]
	mov rax, qword ptr [rbp - 80]
	sub eax, r8d
	shl eax, 2
	sub rdx, rsi
	add rdx, qword ptr [rbp - 528]
	add rcx, r8
.L12f503:
	vmovdqu xmm0, xmmword ptr [rdx]
	vmovdqu xmm1, xmmword ptr [rdx + 16]
	vmovdqu xmm2, xmmword ptr [rdx + 32]
	mov esi, eax
	add eax, -64
	add rdx, -48
	add rcx, 16
	vpshufb xmm0, xmm0, xmm5
	vpshufb xmm2, xmm2, xmm5
	vpshufb xmm1, xmm1, xmm5
	vpalignr xmm3, xmm0, xmm2, 11
	vpalignr xmm0, xmm1, xmm0, 11
	vpalignr xmm1, xmm2, xmm1, 11
	vpalignr xmm2, xmm1, xmm3, 11
	vpalignr xmm3, xmm3, xmm0, 11
	vpblendvb xmm1, xmm1, xmm0, xmm6
	vpalignr xmm3, xmm3, xmm3, 10
	vpunpcklbw xmm8, xmm2, xmm10
	vpunpckhbw xmm2, xmm2, xmm10
	vpunpcklbw xmm0, xmm3, xmm0
	vpunpckhbw xmm1, xmm3, xmm1
	vpunpcklwd xmm4, xmm0, xmm8
	vpunpcklwd xmm7, xmm1, xmm2
	vpunpckhwd xmm0, xmm0, xmm8
	vpunpckhwd xmm1, xmm1, xmm2
	vmovdqu xmmword ptr [rdi + rsi - 12], xmm1
	vmovdqu xmmword ptr [rdi + rsi - 28], xmm7
	vmovdqu xmmword ptr [rdi + rsi - 44], xmm0
	vmovdqu xmmword ptr [rdi + rsi - 60], xmm4
	jne .L12f503
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0x07,0xdc,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0xa7,0xdc,0x03,0x00
.endif
	vpbroadcastq xmm7, qword ptr [rip + stb_image_long_16d100]
.if GAME_VERSION == 1002
	.byte 0xc5,0x7b,0x12,0x05,0x5e,0xdc,0x03,0x00
.else
	.byte 0xc5,0x7b,0x12,0x05,0xfe,0xdc,0x03,0x00
.endif
	vpbroadcastq xmm2, qword ptr [rip + stb_image_long_16d1b0]
	vpbroadcastq xmm1, qword ptr [rip + stb_image_long_16d390]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0x14,0xdd,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0xb4,0xdd,0x03,0x00
.endif
	vpbroadcastq xmm9, qword ptr [rip + stb_image_long_16d038]
	vmovdqa xmm11, xmmword ptr [rip + stb_image_block_16c000]
	vmovdqa ymm13, ymmword ptr [rip + stb_image_block_186720]
	vmovdqa ymm14, ymmword ptr [rip + stb_image_block_186700]
	vpbroadcastb xmm15, byte ptr [rip + stb_image_byte_1bce1a]
	vpbroadcastb ymm4, byte ptr [rip + stb_image_byte_1bce1a]
	mov rsi, qword ptr [rbp - 376]
	mov rax, qword ptr [rbp - 384]
	mov r15, r9
	mov r13, r10
	mov r12, r14
	cmp qword ptr [rbp - 168], rax
	je .L12e0f6
	jmp .L12f25a
.L12f628:
	cmp dword ptr [rbp - 128], 64
	jae .L12fb7f
	mov r8, r13
	xor ecx, ecx
	jmp .L12fce9
.L12f63c:
	mov rax, qword ptr [rbp - 184]
	mov r8, qword ptr [rbp - 152]
	mov r11, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 88]
	mov r10, rdx
	mov r9, rax
.L12f658:
	vpmovzxbd ymm7, qword ptr [r10 + 8]
	vpbroadcastd ymm2, dword ptr [rip + stb_image_int_16c73c]
	vpmovzxbd ymm5, qword ptr [r11 + 8]
	vpmovzxbd ymm6, qword ptr [r10 + rcx + 8]
	vpmovzxbd ymm4, qword ptr [r11]
	vpmovzxbd ymm12, qword ptr [r10 + 24]
	vpmovzxbd ymm1, qword ptr [r11 + 24]
	vpmovzxbd ymm3, qword ptr [r10 + rcx + 24]
	vpmovzxbd ymm0, qword ptr [r11 + 16]
	vpmaddwd ymm8, ymm7, ymm2
	vpaddd ymm9, ymm6, ymm5
	vpsubd ymm8, ymm8, ymm9
	vpminsd ymm9, ymm5, ymm6
	vpmaxsd ymm5, ymm5, ymm6
	vpcmpgtd ymm6, ymm5, ymm8
	vpcmpgtd ymm8, ymm8, ymm9
	vblendvps ymm6, ymm9, ymm7, ymm6
	vpmovzxbd ymm9, qword ptr [r10]
	vpmovzxbd ymm7, qword ptr [r10 + rcx]
	vblendvps ymm5, ymm5, ymm6, ymm8
	vpmaddwd ymm6, ymm9, ymm2
	vpaddd ymm8, ymm7, ymm4
	vpsubd ymm6, ymm6, ymm8
	vpminsd ymm8, ymm4, ymm7
	vpmaxsd ymm4, ymm4, ymm7
	vpcmpgtd ymm7, ymm4, ymm6
	vpcmpgtd ymm6, ymm6, ymm8
	vblendvps ymm7, ymm8, ymm9, ymm7
	vblendvps ymm4, ymm4, ymm7, ymm6
	vpmaddwd ymm6, ymm12, ymm2
	vpaddd ymm7, ymm3, ymm1
	vpsubd ymm6, ymm6, ymm7
	vpminsd ymm7, ymm1, ymm3
	vpmaxsd ymm1, ymm1, ymm3
	vpcmpgtd ymm3, ymm1, ymm6
	vpcmpgtd ymm6, ymm6, ymm7
	vblendvps ymm3, ymm7, ymm12, ymm3
	vpmovzxbd ymm7, qword ptr [r10 + rcx + 16]
	vblendvps ymm1, ymm1, ymm3, ymm6
	vpmovzxbd ymm3, qword ptr [r10 + 16]
	add r10, 32
	vpaddd ymm6, ymm7, ymm0
	vpminsd ymm8, ymm0, ymm7
	vpmaxsd ymm0, ymm0, ymm7
	vpmaddwd ymm2, ymm3, ymm2
	vpsubd ymm2, ymm2, ymm6
	vpcmpgtd ymm7, ymm0, ymm2
	vpcmpgtd ymm2, ymm2, ymm8
	vblendvps ymm3, ymm8, ymm3, ymm7
	vblendvps ymm0, ymm0, ymm3, ymm2
	vpackusdw ymm2, ymm4, ymm5
	vpackusdw ymm0, ymm0, ymm1
	vpermq ymm1, ymm2, 216
	vpermq ymm0, ymm0, 216
	vpackuswb ymm0, ymm1, ymm0
	vpermq ymm0, ymm0, 216
	vpaddb ymm0, ymm0, ymmword ptr [r8]
	add r8, 32
	vmovdqu ymmword ptr [r11 + rcx], ymm0
	add r11, 32
	add r9, -32
	jne .L12f658
	vpbroadcastq xmm1, qword ptr [rip + stb_image_long_16d390]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0x36,0xdb,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0xd6,0xdb,0x03,0x00
.endif
	vpbroadcastq xmm9, qword ptr [rip + stb_image_long_16d038]
	vpbroadcastb ymm4, byte ptr [rip + stb_image_byte_1bce1a]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0xe4,0xd9,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0x84,0xda,0x03,0x00
.endif
	vpbroadcastq xmm7, qword ptr [rip + stb_image_long_16d100]
.if GAME_VERSION == 1002
	.byte 0xc5,0x7b,0x12,0x05,0x3b,0xda,0x03,0x00
.else
	.byte 0xc5,0x7b,0x12,0x05,0xdb,0xda,0x03,0x00
.endif
	vpbroadcastq xmm2, qword ptr [rip + stb_image_long_16d1b0]
	mov rbx, qword ptr [rbp - 288]
	cmp qword ptr [rbp - 72], rax
	je .L12ef62
	test byte ptr [rbp - 72], 16
	mov r8, qword ptr [rbp - 184]
	mov r9, qword ptr [rbp - 360]
	mov rsi, rdx
	je .L12e665
	jmp .L12e73a
.L12f80f:
	mov rcx, qword ptr [rbp - 88]
	mov rax, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 152]
	vmovaps xmm12, xmm8
	vmovdqa ymm8, ymm14
	vmovdqa xmm14, xmm11
	vmovdqa ymm11, ymm13
	vmovdqa xmm13, xmm7
	vmovdqa xmm7, xmm9
	vmovaps xmm9, xmm0
	vmovdqa xmm6, xmm1
	vmovdqa xmm5, xmm2
	xor r9d, r9d
	lea r8, [rax + rcx]
	mov rcx, qword ptr [rbp - 184]
.L12f854:
	vpmovzxbw ymm0, xmmword ptr [rdi + r9 + 16]
	vpmovzxbw ymm2, xmmword ptr [rax + r9 + 16]
	vpmovzxbw ymm1, xmmword ptr [rdi + r9]
	vpaddw ymm0, ymm2, ymm0
	vpmovzxbw ymm2, xmmword ptr [rax + r9]
	vpsrlw ymm0, ymm0, 1
	vpaddw ymm1, ymm2, ymm1
	vpsrlw ymm1, ymm1, 1
	vpackuswb ymm0, ymm1, ymm0
	vpermq ymm0, ymm0, 216
	vpaddb ymm0, ymm0, ymmword ptr [rdx + r9]
	vmovdqu ymmword ptr [r8 + r9], ymm0
	add r9, 32
	cmp rcx, r9
	jne .L12f854
	vmovaps xmm0, xmm9
	vmovdqa xmm9, xmm7
	vmovdqa xmm7, xmm13
	vmovdqa ymm13, ymm11
	vmovdqa xmm11, xmm14
	vmovdqa ymm14, ymm8
	vmovdqa xmm2, xmm5
	vmovdqa xmm1, xmm6
	vmovaps xmm8, xmm12
	cmp qword ptr [rbp - 72], rcx
	je .L12ef62
	test byte ptr [rbp - 72], 16
	mov rdi, qword ptr [rbp - 184]
	mov r9, qword ptr [rbp - 360]
	mov r11, rsi
	je .L12eb54
	jmp .L12ebbb
.L12f8f1:
	mov r10, r12
	mov r9, r13
	mov rdx, r15
	cmp ebx, 16
	jae .L130112
	xor ecx, ecx
.L12f905:
	vmovdqa xmm2, xmmword ptr [rip + stb_image_block_16b610]
	mov r11, qword ptr [rbp - 136]
	add rdi, qword ptr [rbp - 512]
	mov rax, qword ptr [rbp - 520]
	mov rsi, qword ptr [rbp - 48]
	mov r8, qword ptr [rbp - 352]
	vpcmpeqd xmm10, xmm10, xmm10
	add rax, rsi
	add r11, r10
.L12f938:
	vmovdqu xmm0, xmmword ptr [rsi + 2*rcx]
	vpshufb xmm0, xmm0, xmm2
	vpunpcklwd xmm1, xmm0, xmm10
	vpunpckhwd xmm0, xmm0, xmm10
	vmovdqu xmmword ptr [r11 + 4*rcx + 16], xmm0
	vmovdqu xmmword ptr [r11 + 4*rcx], xmm1
	add rcx, 8
	cmp r8, rcx
	jne .L12f938
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0x3e,0xd8,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0xde,0xd8,0x03,0x00
.endif
	vpbroadcastq xmm7, qword ptr [rip + stb_image_long_16d100]
.if GAME_VERSION == 1002
	.byte 0xc5,0x7b,0x12,0x05,0x95,0xd8,0x03,0x00
.else
	.byte 0xc5,0x7b,0x12,0x05,0x35,0xd9,0x03,0x00
.endif
	vpbroadcastq xmm2, qword ptr [rip + stb_image_long_16d1b0]
	vpbroadcastq xmm1, qword ptr [rip + stb_image_long_16d390]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0x4b,0xd9,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0xeb,0xd9,0x03,0x00
.endif
	vpbroadcastq xmm9, qword ptr [rip + stb_image_long_16d038]
	vmovdqa xmm11, xmmword ptr [rip + stb_image_block_16c000]
	vmovdqa ymm13, ymmword ptr [rip + stb_image_block_186720]
	vmovdqa ymm14, ymmword ptr [rip + stb_image_block_186700]
	vpbroadcastb xmm15, byte ptr [rip + stb_image_byte_1bce1a]
	vpbroadcastb ymm4, byte ptr [rip + stb_image_byte_1bce1a]
	mov rbx, qword ptr [rbp - 296]
	mov esi, r8d
	mov r15, rdx
	mov r13, r9
	mov r12, r10
	cmp r8, qword ptr [rbp - 208]
	je .L12e0f6
	jmp .L12f2ec
.L12f9ed:
	vmovdqa xmm15, xmmword ptr [rip + stb_image_block_16bbc0]
	add rdi, qword ptr [rbp - 552]
	mov rax, qword ptr [rbp - 544]
	mov rdx, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 352]
	add r8, r12
	xor esi, esi
	vmovdqa xmm12, xmm2
	vmovdqa xmm7, xmm1
	vmovaps xmm10, xmm0
	add rax, rdx
.L12fa22:
	vmovdqu ymm0, ymmword ptr [rdx]
	vmovdqu xmm1, xmmword ptr [rdx + 32]
	vpxor xmm11, xmm11, xmm11
	vpblendw ymm2, ymm0, ymm1, 36
	vpshufb xmm5, xmm2, xmmword ptr [rip + stb_image_block_16bfe0]
	vpblendw ymm0, ymm0, ymm1, 73
	vpblendw xmm1, xmm1, xmmword ptr [rdx], 109
	vextracti128 xmm3, ymm2, 1
	vpshufb xmm4, xmm3, xmmword ptr [rip + stb_image_block_16b550]
	vpshufb xmm3, xmm3, xmmword ptr [rip + stb_image_block_16bff0]
	vpshufb xmm2, xmm2, xmm8
	vpshufb xmm6, xmm0, xmm7
	vpshufb xmm1, xmm1, xmmword ptr [rip + stb_image_block_16c000]
	vpor xmm2, xmm2, xmm3
	vextracti128 xmm3, ymm0, 1
	vpor xmm4, xmm5, xmm4
	vpshufb xmm0, xmm0, xmm9
	vpshufb xmm5, xmm3, xmm12
	vpshufb xmm3, xmm3, xmm10
	vpmovzxbw xmm2, xmm2
	vpor xmm0, xmm0, xmm3
	vmovdqu xmm3, xmmword ptr [rdx + 16]
	vpor xmm5, xmm6, xmm5
	add rdx, 48
	vpmovzxbw xmm0, xmm0
	vinserti128 ymm0, ymm2, xmm0, 1
	vpunpcklbw xmm2, xmm11, xmm4
	vpshufb xmm3, xmm3, xmm15
	vpor xmm1, xmm1, xmm3
	vpxor xmm3, xmm3, xmm3
	vinserti128 ymm1, ymm1, xmmword ptr [rip + block_16b0f0], 1
	vpunpcklbw xmm3, xmm3, xmm5
	vinserti128 ymm2, ymm2, xmm3, 1
	vpor ymm0, ymm2, ymm0
	vpermq ymm2, ymm0, 136
	vpermq ymm0, ymm0, 221
	vpshufb ymm2, ymm2, ymm13
	vpshufb ymm0, ymm0, ymm13
	vpermq ymm3, ymm1, 136
	vpermq ymm1, ymm1, 221
	vpshufb ymm3, ymm3, ymm14
	vpshufb ymm1, ymm1, ymm14
	vpblendd ymm2, ymm2, ymm3, 170
	vpblendd ymm0, ymm0, ymm1, 170
	vmovdqu ymmword ptr [r8 + 8*rsi + 32], ymm0
	vmovdqu ymmword ptr [r8 + 8*rsi], ymm2
	add rsi, 8
	cmp rcx, rsi
	jne .L12fa22
	vmovdqa xmm1, xmm7
	vmovdqa xmm11, xmmword ptr [rip + stb_image_block_16c000]
	vpbroadcastb xmm15, byte ptr [rip + stb_image_byte_1bce1a]
	vpbroadcastb ymm4, byte ptr [rip + stb_image_byte_1bce1a]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0x53,0xd6,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0xf3,0xd6,0x03,0x00
.endif
	vpbroadcastq xmm7, qword ptr [rip + stb_image_long_16d100]
	vmovaps xmm0, xmm10
	mov esi, ecx
	vmovdqa xmm2, xmm12
	vpcmpeqd xmm10, xmm10, xmm10
	cmp rcx, qword ptr [rbp - 208]
	je .L12e0f6
	jmp .L12f352
.L12fb7f:
	vpbroadcastq xmm8, qword ptr [rip + stb_image_long_16d290]
	add r9, qword ptr [rbp - 144]
	mov rcx, qword ptr [rbp - 224]
	vmovaps xmm9, xmm3
	lea rax, [r8 + r12 + 96]
	xor esi, esi
.L12fba1:
	vmovdqu xmm0, xmmword ptr [r9 + 2*rsi - 96]
	vmovdqu xmm1, xmmword ptr [r9 + 2*rsi - 80]
	vmovdqu xmm2, xmmword ptr [r9 + 2*rsi - 64]
	vmovdqu xmm3, xmmword ptr [r9 + 2*rsi - 32]
	vmovdqu xmm4, xmmword ptr [r9 + 2*rsi]
	vmovdqu ymm5, ymmword ptr [r9 + 2*rsi - 64]
	vmovdqu ymm6, ymmword ptr [r9 + 2*rsi - 32]
	vmovdqu ymm7, ymmword ptr [r9 + 2*rsi]
	vpshufb xmm1, xmm1, xmm8
	vpshufb xmm0, xmm0, xmm8
	vpshufb xmm2, xmm2, xmm8
	vpshufb xmm3, xmm3, xmm8
	vpshufb xmm4, xmm4, xmm8
	vpsllw ymm5, ymm5, 8
	vpsllw ymm6, ymm6, 8
	vpsllw ymm7, ymm7, 8
	vpunpcklqdq xmm0, xmm0, xmm1
	vmovdqu xmm1, xmmword ptr [r9 + 2*rsi - 48]
	vpmovzxbw ymm0, xmm0
	vpshufb xmm1, xmm1, xmm8
	vpunpcklqdq xmm1, xmm2, xmm1
	vmovdqu xmm2, xmmword ptr [r9 + 2*rsi - 16]
	vpmovzxbw ymm1, xmm1
	vpor ymm1, ymm5, ymm1
	vpshufb xmm2, xmm2, xmm8
	vpunpcklqdq xmm2, xmm3, xmm2
	vmovdqu xmm3, xmmword ptr [r9 + 2*rsi + 16]
	vpmovzxbw ymm2, xmm2
	vpor ymm2, ymm6, ymm2
	vpshufb xmm3, xmm3, xmm8
	vpunpcklqdq xmm3, xmm4, xmm3
	vmovdqu ymm4, ymmword ptr [r9 + 2*rsi - 96]
	vpmovzxbw ymm3, xmm3
	vpor ymm3, ymm7, ymm3
	vpsllw ymm4, ymm4, 8
	vpor ymm0, ymm4, ymm0
	vmovdqu ymmword ptr [rax + 2*rsi - 96], ymm0
	vmovdqu ymmword ptr [rax + 2*rsi - 64], ymm1
	vmovdqu ymmword ptr [rax + 2*rsi - 32], ymm2
	vmovdqu ymmword ptr [rax + 2*rsi], ymm3
	add rsi, 64
	cmp rcx, rsi
	jne .L12fba1
	vpbroadcastq xmm8, qword ptr [rip + stb_image_long_16d038]
	vmovaps xmm3, xmm9
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0x44,0xd6,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0xe4,0xd6,0x03,0x00
.endif
	vpbroadcastb ymm4, byte ptr [rip + stb_image_byte_1bce1a]
	vpbroadcastq xmm7, qword ptr [rip + stb_image_long_16d100]
	vpbroadcastq xmm2, qword ptr [rip + stb_image_long_16d1b0]
	vpbroadcastq xmm1, qword ptr [rip + stb_image_long_16d390]
	vmovdqa xmm9, xmm8
.if GAME_VERSION == 1002
	.byte 0xc5,0x7b,0x12,0x05,0x43,0xd5,0x03,0x00
.else
	.byte 0xc5,0x7b,0x12,0x05,0xe3,0xd5,0x03,0x00
.endif
	cmp rcx, rdx
	je .L12e0f6
	mov rcx, qword ptr [rbp - 224]
	mov r8, r13
	test dl, 56
	je .L1302bb
.L12fce9:
	vmovdqa xmm1, xmmword ptr [rip + stb_image_block_16b610]
	mov r9, qword ptr [rbp - 136]
	mov rax, qword ptr [rbp - 576]
	mov rsi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 584]
	add rdi, rax
	add rax, rsi
	add r9, r12
.L12fd13:
	vmovdqu xmm0, xmmword ptr [rsi + 2*rcx]
	vpshufb xmm0, xmm0, xmm1
	vmovdqu xmmword ptr [r9 + 2*rcx], xmm0
	add rcx, 8
	cmp rdx, rcx
	jne .L12fd13
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0x74,0xd4,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0x14,0xd5,0x03,0x00
.endif
	vpbroadcastq xmm7, qword ptr [rip + stb_image_long_16d100]
.if GAME_VERSION == 1002
	.byte 0xc5,0x7b,0x12,0x05,0xcb,0xd4,0x03,0x00
.else
	.byte 0xc5,0x7b,0x12,0x05,0x6b,0xd5,0x03,0x00
.endif
	vpbroadcastq xmm2, qword ptr [rip + stb_image_long_16d1b0]
	vpbroadcastq xmm1, qword ptr [rip + stb_image_long_16d390]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0x81,0xd5,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0x21,0xd6,0x03,0x00
.endif
	vpbroadcastq xmm9, qword ptr [rip + stb_image_long_16d038]
	vmovdqa xmm11, xmmword ptr [rip + stb_image_block_16c000]
	vmovdqa ymm13, ymmword ptr [rip + stb_image_block_186720]
	vmovdqa ymm14, ymmword ptr [rip + stb_image_block_186700]
	vpbroadcastb xmm15, byte ptr [rip + stb_image_byte_1bce1a]
	vpbroadcastb ymm4, byte ptr [rip + stb_image_byte_1bce1a]
	mov esi, edx
	vpcmpeqd xmm10, xmm10, xmm10
	mov r13, r8
	cmp rdx, qword ptr [rbp - 312]
	je .L12e0f6
	jmp .L12f0d5
.L12fdae:
	mov edx, dword ptr [rbp - 332]
	mov rax, qword ptr [rbp - 536]
	mov rcx, qword ptr [rbp - 56]
	mov r11, qword ptr [rbp - 560]
	vmovaps xmm6, xmm3
	xor esi, esi
	vpcmpeqd ymm5, ymm5, ymm5
	add rax, rcx
	mov r8d, edx
.L12fdd6:
	vmovdqu ymm3, ymmword ptr [rax + rsi]
	vmovdqu ymm2, ymmword ptr [rax + rsi - 32]
	vmovdqu ymm1, ymmword ptr [rax + rsi - 64]
	vmovdqu ymm0, ymmword ptr [rax + rsi - 96]
	lea ecx, [r8 + 192]
	lea edx, [r8 + 128]
	lea r9d, [r8 + 64]
	mov r10d, r8d
	add r8d, 4294967040
	add rsi, -128
	vpermq ymm4, ymm3, 212
	vpermq ymm3, ymm3, 246
	vpunpcklbw ymm3, ymm3, ymm5
	vpunpcklbw ymm4, ymm4, ymm5
	vmovdqu ymmword ptr [rdi + rcx - 30], ymm3
	vpermq ymm3, ymm2, 212
	vpermq ymm2, ymm2, 246
	vmovdqu ymmword ptr [rdi + rcx - 62], ymm4
	vpunpcklbw ymm2, ymm2, ymm5
	vpunpcklbw ymm3, ymm3, ymm5
	vmovdqu ymmword ptr [rdi + rdx - 30], ymm2
	vpermq ymm2, ymm1, 212
	vpermq ymm1, ymm1, 246
	vmovdqu ymmword ptr [rdi + rdx - 62], ymm3
	vpunpcklbw ymm1, ymm1, ymm5
	vpunpcklbw ymm2, ymm2, ymm5
	vmovdqu ymmword ptr [rdi + r9 - 30], ymm1
	vpermq ymm1, ymm0, 212
	vpermq ymm0, ymm0, 246
	vmovdqu ymmword ptr [rdi + r9 - 62], ymm2
	vpunpcklbw ymm1, ymm1, ymm5
	vpunpcklbw ymm0, ymm0, ymm5
	vmovdqu ymmword ptr [rdi + r10 - 30], ymm0
	vmovdqu ymmword ptr [rdi + r10 - 62], ymm1
	cmp r11, rsi
	jne .L12fdd6
	vpbroadcastb ymm4, byte ptr [rip + stb_image_byte_1bce1a]
	vpbroadcastq xmm2, qword ptr [rip + stb_image_long_16d1b0]
	vpbroadcastq xmm1, qword ptr [rip + stb_image_long_16d390]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0x23,0xd4,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0xc3,0xd4,0x03,0x00
.endif
	mov rax, qword ptr [rbp - 344]
	vmovaps xmm3, xmm6
	cmp qword ptr [rbp - 168], rax
	je .L12e0f6
	test byte ptr [rbp - 168], 112
	mov rax, qword ptr [rbp - 344]
	mov rsi, qword ptr [rbp - 504]
	je .L12f05a
.L12fef0:
	mov rcx, qword ptr [rbp - 80]
	mov r8, qword ptr [rbp - 56]
	add r8, qword ptr [rbp - 568]
	mov rdx, qword ptr [rbp - 368]
	vmovaps xmm6, xmm0
	vmovdqa xmm5, xmm1
	mov esi, ecx
	sub esi, eax
	neg rax
	add esi, esi
.L12ff17:
	vmovdqu xmm0, xmmword ptr [r8 + rax]
	mov ecx, esi
	add esi, -32
	add rax, -16
	vpunpcklbw xmm1, xmm0, xmm10
	vpunpckhbw xmm0, xmm0, xmm10
	vmovdqu xmmword ptr [rdi + rcx - 14], xmm0
	vmovdqu xmmword ptr [rdi + rcx - 30], xmm1
	cmp rdx, rax
	jne .L12ff17
	mov rsi, qword ptr [rbp - 376]
	mov rax, qword ptr [rbp - 384]
	vmovdqa xmm1, xmm5
	vmovaps xmm0, xmm6
	cmp qword ptr [rbp - 168], rax
	je .L12e0f6
	jmp .L12f05a
.L12ff69:
	mov rax, qword ptr [rbp - 496]
	mov rcx, qword ptr [rbp - 56]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x7d,0x5a,0x3d,0x23,0xc3,0x03,0x00
.else
	.byte 0xc4,0xe2,0x7d,0x5a,0x3d,0xc3,0xc3,0x03,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0x62,0x7d,0x5a,0x05,0xca,0xb7,0x03,0x00
.else
	.byte 0xc4,0x62,0x7d,0x5a,0x05,0x6a,0xb8,0x03,0x00
.endif
	vpcmpeqd ymm6, ymm6, ymm6
	mov rdx, qword ptr [rbp - 280]
	add rax, rcx
	mov rcx, qword ptr [rbp - 264]
.L12ff9b:
	vmovdqu xmm0, xmmword ptr [rax]
	vmovdqu xmm1, xmmword ptr [rax + 16]
	vmovdqu xmm2, xmmword ptr [rax + 32]
	mov esi, edx
	add edx, -128
	vinserti128 ymm0, ymm0, xmmword ptr [rax + 48], 1
	vinserti128 ymm1, ymm1, xmmword ptr [rax + 64], 1
	vinserti128 ymm2, ymm2, xmmword ptr [rax + 80], 1
	add rax, -96
	add rcx, -32
	vpshufb ymm0, ymm0, ymm7
	vpshufb ymm2, ymm2, ymm7
	vpshufb ymm1, ymm1, ymm7
	vpalignr ymm3, ymm0, ymm2, 11
	vpalignr ymm0, ymm1, ymm0, 11
	vpalignr ymm1, ymm2, ymm1, 11
	vpalignr ymm2, ymm1, ymm3, 11
	vpalignr ymm3, ymm3, ymm0, 11
	vpblendvb ymm1, ymm1, ymm0, ymm8
	vpalignr ymm3, ymm3, ymm3, 10
	vpunpcklbw ymm4, ymm2, ymm6
	vpunpckhbw ymm2, ymm2, ymm6
	vpunpckhbw ymm1, ymm3, ymm1
	vpunpcklbw ymm0, ymm3, ymm0
	vpunpcklwd ymm3, ymm0, ymm4
	vpunpcklwd ymm9, ymm1, ymm2
	vpunpckhwd ymm1, ymm1, ymm2
	vpunpckhwd ymm0, ymm0, ymm4
	vinserti128 ymm2, ymm3, xmm0, 1
	vinserti128 ymm5, ymm9, xmm1, 1
	vperm2i128 ymm0, ymm3, ymm0, 49
	vperm2i128 ymm1, ymm9, ymm1, 49
	vmovdqu ymmword ptr [rdi + rsi - 92], ymm5
	vmovdqu ymmword ptr [rdi + rsi - 124], ymm2
	vmovdqu ymmword ptr [rdi + rsi - 28], ymm1
	vmovdqu ymmword ptr [rdi + rsi - 60], ymm0
	jne .L12ff9b
	vmovdqa xmm5, xmmword ptr [rip + stb_image_block_16c2a0]
	vmovdqa xmm6, xmmword ptr [rip + stb_image_block_16b750]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0x36,0xd1,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0xd6,0xd1,0x03,0x00
.endif
	vpbroadcastq xmm7, qword ptr [rip + stb_image_long_16d100]
.if GAME_VERSION == 1002
	.byte 0xc5,0x7b,0x12,0x05,0x8d,0xd1,0x03,0x00
.else
	.byte 0xc5,0x7b,0x12,0x05,0x2d,0xd2,0x03,0x00
.endif
	vpbroadcastq xmm2, qword ptr [rip + stb_image_long_16d1b0]
	vpbroadcastq xmm1, qword ptr [rip + stb_image_long_16d390]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0x43,0xd2,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0xe3,0xd2,0x03,0x00
.endif
	vpbroadcastq xmm9, qword ptr [rip + stb_image_long_16d038]
	vmovdqa xmm11, xmmword ptr [rip + stb_image_block_16c000]
	vmovdqa ymm13, ymmword ptr [rip + stb_image_block_186720]
	vmovdqa ymm14, ymmword ptr [rip + stb_image_block_186700]
	vpbroadcastb xmm15, byte ptr [rip + stb_image_byte_1bce1a]
	vpbroadcastb ymm4, byte ptr [rip + stb_image_byte_1bce1a]
	mov rax, qword ptr [rbp - 264]
	mov r15, r9
	vpcmpeqd xmm10, xmm10, xmm10
	mov r13, r10
	mov r12, r14
	cmp qword ptr [rbp - 168], rax
	je .L12e0f6
	test byte ptr [rbp - 168], 16
	mov r8, qword ptr [rbp - 264]
	mov rsi, qword ptr [rbp - 488]
	je .L12f25a
	jmp .L12f4dd
.L130112:
	vpbroadcastq xmm3, qword ptr [rip + stb_image_long_16d290]
	mov rax, qword ptr [rbp - 136]
	mov rsi, qword ptr [rbp - 256]
	mov r8, qword ptr [rbp - 48]
	xor ecx, ecx
	vpcmpeqd ymm2, ymm2, ymm2
	add rax, r10
.L130136:
	vmovdqu xmm0, xmmword ptr [r8 + 2*rcx]
	vmovdqu xmm1, xmmword ptr [r8 + 2*rcx + 16]
	vpshufb xmm1, xmm1, xmm3
	vpshufb xmm0, xmm0, xmm3
	vpunpcklqdq xmm0, xmm0, xmm1
	vmovdqu ymm1, ymmword ptr [r8 + 2*rcx]
	vpmovzxbw ymm0, xmm0
	vpsllw ymm1, ymm1, 8
	vpor ymm0, ymm1, ymm0
	vpermq ymm1, ymm0, 212
	vpermq ymm0, ymm0, 246
	vpunpcklwd ymm1, ymm1, ymm2
	vpunpcklwd ymm0, ymm0, ymm2
	vmovdqu ymmword ptr [rax + 4*rcx + 32], ymm0
	vmovdqu ymmword ptr [rax + 4*rcx], ymm1
	add rcx, 16
	cmp rsi, rcx
	jne .L130136
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0x13,0xd0,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0xb3,0xd0,0x03,0x00
.endif
	vpbroadcastq xmm7, qword ptr [rip + stb_image_long_16d100]
.if GAME_VERSION == 1002
	.byte 0xc5,0x7b,0x12,0x05,0x6a,0xd0,0x03,0x00
.else
	.byte 0xc5,0x7b,0x12,0x05,0x0a,0xd1,0x03,0x00
.endif
	vpbroadcastq xmm2, qword ptr [rip + stb_image_long_16d1b0]
	vpbroadcastq xmm1, qword ptr [rip + stb_image_long_16d390]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0x20,0xd1,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0xc0,0xd1,0x03,0x00
.endif
	vpbroadcastq xmm9, qword ptr [rip + stb_image_long_16d038]
	vmovdqa xmm11, xmmword ptr [rip + stb_image_block_16c000]
	vmovdqa ymm13, ymmword ptr [rip + stb_image_block_186720]
	vmovdqa ymm14, ymmword ptr [rip + stb_image_block_186700]
	vpbroadcastb xmm15, byte ptr [rip + stb_image_byte_1bce1a]
	vpbroadcastb ymm4, byte ptr [rip + stb_image_byte_1bce1a]
	mov r15, rdx
	vpcmpeqd xmm10, xmm10, xmm10
	mov r13, r9
	mov r12, r10
	cmp rsi, qword ptr [rbp - 208]
	je .L12e0f6
	test byte ptr [rbp - 208], 8
	mov rcx, qword ptr [rbp - 256]
	jne .L12f905
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0x7e,0xcf,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0x1e,0xd0,0x03,0x00
.endif
	vpbroadcastq xmm7, qword ptr [rip + stb_image_long_16d100]
.if GAME_VERSION == 1002
	.byte 0xc5,0x7b,0x12,0x05,0xd5,0xcf,0x03,0x00
.else
	.byte 0xc5,0x7b,0x12,0x05,0x75,0xd0,0x03,0x00
.endif
	vpbroadcastq xmm2, qword ptr [rip + stb_image_long_16d1b0]
	vpbroadcastq xmm1, qword ptr [rip + stb_image_long_16d390]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0x8b,0xd0,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0x2b,0xd1,0x03,0x00
.endif
	vpbroadcastq xmm9, qword ptr [rip + stb_image_long_16d038]
	vmovdqa xmm11, xmmword ptr [rip + stb_image_block_16c000]
	vmovdqa ymm13, ymmword ptr [rip + stb_image_block_186720]
	vmovdqa ymm14, ymmword ptr [rip + stb_image_block_186700]
	vpbroadcastb xmm15, byte ptr [rip + stb_image_byte_1bce1a]
	vpbroadcastb ymm4, byte ptr [rip + stb_image_byte_1bce1a]
	mov rcx, qword ptr [rbp - 48]
	add rcx, qword ptr [rbp - 472]
	mov rax, qword ptr [rbp - 256]
	add rdi, qword ptr [rbp - 464]
	mov rbx, qword ptr [rbp - 296]
	mov r15, rdx
	mov r13, r9
	mov r12, r10
	mov esi, eax
	mov rax, rcx
	jmp .L12f2ec
.L1302bb:
	mov rax, qword ptr [rbp - 480]
	mov rcx, qword ptr [rbp - 48]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0xda,0xce,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0x7a,0xcf,0x03,0x00
.endif
	vpbroadcastq xmm7, qword ptr [rip + stb_image_long_16d100]
.if GAME_VERSION == 1002
	.byte 0xc5,0x7b,0x12,0x05,0x31,0xcf,0x03,0x00
.else
	.byte 0xc5,0x7b,0x12,0x05,0xd1,0xcf,0x03,0x00
.endif
	vpbroadcastq xmm2, qword ptr [rip + stb_image_long_16d1b0]
	vpbroadcastq xmm1, qword ptr [rip + stb_image_long_16d390]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0xe7,0xcf,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0x87,0xd0,0x03,0x00
.endif
	vpbroadcastq xmm9, qword ptr [rip + stb_image_long_16d038]
	vmovdqa xmm11, xmmword ptr [rip + stb_image_block_16c000]
	vmovdqa ymm13, ymmword ptr [rip + stb_image_block_186720]
	vmovdqa ymm14, ymmword ptr [rip + stb_image_block_186700]
	vpbroadcastb xmm15, byte ptr [rip + stb_image_byte_1bce1a]
	vpbroadcastb ymm4, byte ptr [rip + stb_image_byte_1bce1a]
	vpcmpeqd xmm10, xmm10, xmm10
	mov r13, r8
	add rcx, rax
	add rdi, rax
	mov rax, qword ptr [rbp - 224]
	mov esi, eax
	mov rax, rcx
	jmp .L12f0d5
.L13034b:
	mov rdi, qword ptr [rbp - 160]
	vzeroupper
	call free
	mov eax, 1
	jmp .L12da58
.L130364:
	movabs rax, GAME_FFF0A5B6
	lea rdx, [rip + pointer_1bd4d0]
	movabs rcx, GAME_FFF0AE08
	add rax, rdx
	mov qword ptr [rdx + rcx], rax
	jmp .L12da56
.L13038b:
	mov rdi, qword ptr [rbp - 160]
	movabs rax, GAME_FFF09D94
	lea rdx, [rip + pointer_1bd4d0]
	movabs rcx, GAME_FFF0AE08
	add rax, rdx
	mov qword ptr [rdx + rcx], rax
	vzeroupper
	call free
	jmp .L12da56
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
	.size stbi__create_png_image, . - stbi__create_png_image
.endif

// Reads the GIF header and global color table.
.ifndef FROM_C_stbi__gif_header
	.section .text.stbi__gif_header,"ax",@progbits
	.globl stbi__gif_header
	.type stbi__gif_header,@function
stbi__gif_header:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, rdx
	mov rdx, qword ptr [rdi + 192]
	mov rax, qword ptr [rdi + 200]
	mov rbx, rsi
	mov r14, rdi
	lea r15, [rip + pointer_1bd4d0]
	mov dword ptr [rbp - 44], ecx
	cmp rdx, rax
	jae .L13041c
	lea rcx, [rdx + 1]
	mov qword ptr [r14 + 192], rcx
	movzx edx, byte ptr [rdx]
	cmp dl, 71
	je .L13048d
	jmp .L1307a3
.L13041c:
	cmp dword ptr [r14 + 48], 0
	je .L1307a3
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea r13, [r14 + 56]
	mov rsi, r13
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L13045f
	movzx edx, byte ptr [r13]
	cdqe
	add rax, r13
	jmp .L130472
.L13045f:
	mov dword ptr [r14 + 48], 0
	lea rax, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor edx, edx
.L130472:
	lea rcx, [r14 + 57]
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], rcx
	cmp dl, 71
	jne .L1307a3
.L13048d:
	cmp rcx, rax
	jae .L1304ab
	lea rdx, [rcx + 1]
	mov qword ptr [r14 + 192], rdx
	movzx ecx, byte ptr [rcx]
	cmp cl, 73
	jne .L1307a3
	jmp .L13051c
.L1304ab:
	cmp dword ptr [r14 + 48], 0
	je .L1307a3
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea r13, [r14 + 56]
	mov rsi, r13
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L1304ee
	movzx ecx, byte ptr [r13]
	cdqe
	add rax, r13
	jmp .L130501
.L1304ee:
	mov dword ptr [r14 + 48], 0
	lea rax, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor ecx, ecx
.L130501:
	lea rdx, [r14 + 57]
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], rdx
	cmp cl, 73
	jne .L1307a3
.L13051c:
	cmp rdx, rax
	jae .L13053a
	lea rcx, [rdx + 1]
	mov qword ptr [r14 + 192], rcx
	movzx edx, byte ptr [rdx]
	cmp dl, 70
	jne .L1307a3
	jmp .L1305ab
.L13053a:
	cmp dword ptr [r14 + 48], 0
	je .L1307a3
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea r13, [r14 + 56]
	mov rsi, r13
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L13057d
	movzx edx, byte ptr [r13]
	cdqe
	add rax, r13
	jmp .L130590
.L13057d:
	mov dword ptr [r14 + 48], 0
	lea rax, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor edx, edx
.L130590:
	lea rcx, [r14 + 57]
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], rcx
	cmp dl, 70
	jne .L1307a3
.L1305ab:
	cmp rcx, rax
	jae .L1305c9
	lea rdx, [rcx + 1]
	mov qword ptr [r14 + 192], rdx
	movzx ecx, byte ptr [rcx]
	cmp cl, 56
	jne .L1307a3
	jmp .L13063a
.L1305c9:
	cmp dword ptr [r14 + 48], 0
	je .L1307a3
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea r13, [r14 + 56]
	mov rsi, r13
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L13060c
	movzx ecx, byte ptr [r13]
	cdqe
	add rax, r13
	jmp .L13061f
.L13060c:
	mov dword ptr [r14 + 48], 0
	lea rax, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor ecx, ecx
.L13061f:
	lea rdx, [r14 + 57]
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], rdx
	cmp cl, 56
	jne .L1307a3
.L13063a:
	cmp rdx, rax
	jae .L13064f
	lea rcx, [rdx + 1]
	mov qword ptr [r14 + 192], rcx
	movzx edx, byte ptr [rdx]
	jmp .L1306b7
.L13064f:
	cmp dword ptr [r14 + 48], 0
	je .L1307a3
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea r13, [r14 + 56]
	mov rsi, r13
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L130692
	movzx edx, byte ptr [r13]
	cdqe
	add rax, r13
	jmp .L1306a5
.L130692:
	mov dword ptr [r14 + 48], 0
	lea rax, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor edx, edx
.L1306a5:
	lea rcx, [r14 + 57]
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], rcx
.L1306b7:
	cmp dl, 55
	je .L1306c8
	movzx edx, dl
	cmp edx, 57
	jne .L1307a3
.L1306c8:
	cmp rcx, rax
	jae .L1306dd
	lea rax, [rcx + 1]
	mov qword ptr [r14 + 192], rax
	movzx eax, byte ptr [rcx]
	jmp .L130746
.L1306dd:
	cmp dword ptr [r14 + 48], 0
	je .L1307a3
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea r13, [r14 + 56]
	mov rsi, r13
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L130721
	movsxd rcx, eax
	movzx eax, byte ptr [r13]
	add rcx, r13
	jmp .L130734
.L130721:
	mov dword ptr [r14 + 48], 0
	lea rcx, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor eax, eax
.L130734:
	lea rdx, [r14 + 57]
	mov qword ptr [r14 + 200], rcx
	mov qword ptr [r14 + 192], rdx
.L130746:
	cmp al, 97
	jne .L1307a3
	movabs rax, GAME_FFF0A054
	mov rdi, r14
	movabs r13, GAME_FFF0AE08
	add rax, r15
	mov qword ptr [r15 + r13], rax
	call stbi__get16le
	mov rdi, r14
	mov dword ptr [rbx], eax
	call stbi__get16le
	mov dword ptr [rbx + 4], eax
	mov rcx, qword ptr [r14 + 192]
	mov rax, qword ptr [r14 + 200]
	cmp rcx, rax
	jae .L1307cf
	lea rsi, [rcx + 1]
	mov qword ptr [r14 + 192], rsi
	movzx edx, byte ptr [rcx]
	mov rcx, rsi
	jmp .L130841
.L1307a3:
	movabs rax, GAME_FFF0A334
	movabs rcx, GAME_FFF0AE08
	add rax, r15
	mov qword ptr [r15 + rcx], rax
.L1307be:
	xor eax, eax
.L1307c0:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1307cf:
	cmp dword ptr [r14 + 48], 0
	je .L13080e
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea r13, [r14 + 56]
	mov rsi, r13
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L130812
	movzx edx, byte ptr [r13]
	cdqe
	add rax, r13
	jmp .L130825
.L13080e:
	xor edx, edx
	jmp .L130841
.L130812:
	mov dword ptr [r14 + 48], 0
	lea rax, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor edx, edx
.L130825:
	lea rcx, [r14 + 57]
	movabs r13, GAME_FFF0AE08
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], rcx
.L130841:
	movzx edx, dl
	mov dword ptr [rbx + 16], edx
	cmp rcx, rax
	jae .L13085f
	lea rsi, [rcx + 1]
	mov qword ptr [r14 + 192], rsi
	movzx edx, byte ptr [rcx]
	mov rcx, rsi
	jmp .L1308d1
.L13085f:
	cmp dword ptr [r14 + 48], 0
	je .L13089e
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea r13, [r14 + 56]
	mov rsi, r13
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L1308a2
	movzx edx, byte ptr [r13]
	cdqe
	add rax, r13
	jmp .L1308b5
.L13089e:
	xor edx, edx
	jmp .L1308d1
.L1308a2:
	mov dword ptr [r14 + 48], 0
	lea rax, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor edx, edx
.L1308b5:
	lea rcx, [r14 + 57]
	movabs r13, GAME_FFF0AE08
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], rcx
.L1308d1:
	movzx edx, dl
	mov dword ptr [rbx + 20], edx
	cmp rcx, rax
	jae .L1308ec
	lea rax, [rcx + 1]
	mov qword ptr [r14 + 192], rax
	movzx eax, byte ptr [rcx]
	jmp .L13095f
.L1308ec:
	cmp dword ptr [r14 + 48], 0
	je .L13092c
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea r13, [r14 + 56]
	mov rsi, r13
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L130930
	movsxd rcx, eax
	movzx eax, byte ptr [r13]
	add rcx, r13
	jmp .L130943
.L13092c:
	xor eax, eax
	jmp .L13095f
.L130930:
	mov dword ptr [r14 + 48], 0
	lea rcx, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor eax, eax
.L130943:
	movabs r13, GAME_FFF0AE08
	lea rdx, [r14 + 57]
	mov qword ptr [r14 + 200], rcx
	mov qword ptr [r14 + 192], rdx
.L13095f:
	movzx eax, al
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 28], 4294967295
	mov eax, dword ptr [rbx]
	cmp eax, 4096
	jg .L130980
	mov ecx, dword ptr [rbx + 4]
	cmp ecx, 4097
	jl .L130996
.L130980:
	movabs rax, GAME_FFF0A07E
.L13098a:
	add rax, r15
	mov qword ptr [r15 + r13], rax
	jmp .L1307be
.L130996:
	test eax, eax
	je .L1309cd
	test ecx, ecx
	je .L1309cd
	test r12, r12
	je .L1309ab
	mov dword ptr [r12], 4
.L1309ab:
	cmp dword ptr [rbp - 44], 0
	mov eax, 1
	jne .L1307c0
	mov ecx, dword ptr [rbx + 16]
	test cl, cl
	js .L1309d9
	mov dword ptr [rbx + 20], 4294967295
	jmp .L1307c0
.L1309cd:
	movabs rax, GAME_FFF0A33C
	jmp .L13098a
.L1309d9:
	add rbx, 12384
	and cl, 7
	mov eax, 2
	mov rdi, r14
	shlx edx, eax, ecx
	mov rsi, rbx
	call stbi__gif_parse_colortable
	mov eax, 1
	jmp .L1307c0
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
	.size stbi__gif_header, . - stbi__gif_header
.endif

// Reads a little-endian 16-bit value from the stream.
.ifndef FROM_C_stbi__get16le
	.section .text.stbi__get16le,"ax",@progbits
	.globl stbi__get16le
	.type stbi__get16le,@function
stbi__get16le:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rcx, qword ptr [rdi + 192]
	mov rax, qword ptr [rdi + 200]
	mov rbx, rdi
	cmp rcx, rax
	jae .L130a4c
	lea rdx, [rcx + 1]
	mov qword ptr [rbx + 192], rdx
	movzx r15d, byte ptr [rcx]
	mov rcx, rdx
	cmp rcx, rax
	jae .L130a8c
	jmp .L130af2
.L130a4c:
	cmp dword ptr [rbx + 48], 0
	je .L130a84
	mov rdi, qword ptr [rbx + 40]
	mov edx, dword ptr [rbx + 52]
	lea r14, [rbx + 56]
	mov rsi, r14
	call qword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 192]
	sub ecx, dword ptr [rbx + 208]
	add dword ptr [rbx + 184], ecx
	test eax, eax
	je .L130ac9
	movzx r15d, byte ptr [r14]
	cdqe
	add rax, r14
	jmp .L130adb
.L130a84:
	xor r15d, r15d
	cmp rcx, rax
	jb .L130af2
.L130a8c:
	cmp dword ptr [rbx + 48], 0
	je .L130ac5
	mov rdi, qword ptr [rbx + 40]
	mov edx, dword ptr [rbx + 52]
	lea r14, [rbx + 56]
	mov rsi, r14
	call qword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 192]
	sub ecx, dword ptr [rbx + 208]
	add dword ptr [rbx + 184], ecx
	test eax, eax
	je .L130b02
	movsxd rcx, eax
	movzx eax, byte ptr [r14]
	add rcx, r14
	jmp .L130b13
.L130ac5:
	xor eax, eax
	jmp .L130b25
.L130ac9:
	mov dword ptr [rbx + 48], 0
	lea rax, [rbx + 57]
	mov byte ptr [rbx + 56], 0
	xor r15d, r15d
.L130adb:
	lea rcx, [rbx + 57]
	mov qword ptr [rbx + 200], rax
	mov qword ptr [rbx + 192], rcx
	cmp rcx, rax
	jae .L130a8c
.L130af2:
	lea rax, [rcx + 1]
	mov qword ptr [rbx + 192], rax
	movzx eax, byte ptr [rcx]
	jmp .L130b25
.L130b02:
	mov dword ptr [rbx + 48], 0
	lea rcx, [rbx + 57]
	mov byte ptr [rbx + 56], 0
	xor eax, eax
.L130b13:
	lea rdx, [rbx + 57]
	mov qword ptr [rbx + 200], rcx
	mov qword ptr [rbx + 192], rdx
.L130b25:
	movzx eax, al
	movzx ecx, r15b
	shl eax, 8
	or eax, ecx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size stbi__get16le, . - stbi__get16le
.endif

// Reads a GIF color table into the palette.
.ifndef FROM_C_stbi__gif_parse_colortable
	.section .text.stbi__gif_parse_colortable,"ax",@progbits
	.globl stbi__gif_parse_colortable
	.type stbi__gif_parse_colortable,@function
stbi__gif_parse_colortable:
	test edx, edx
	jle .L130d4d
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov eax, edx
	mov rbx, rsi
	mov r14, rdi
	lea r15, [rdi + 56]
	lea r12, [rdi + 57]
	xor r13d, r13d
	lea rax, [rax + 2*rax]
	mov qword ptr [rbp - 48], rax
	jmp .L130ba1
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L130b80:
	lea rcx, [rax + 1]
	mov qword ptr [r14 + 192], rcx
	movzx eax, byte ptr [rax]
.L130b8e:
	mov byte ptr [rbx + r13 + 2], al
	add r13, 3
	cmp qword ptr [rbp - 48], r13
	je .L130d3f
.L130ba1:
	mov rax, qword ptr [r14 + 192]
	cmp rax, qword ptr [r14 + 200]
	jae .L130bd0
	lea rcx, [rax + 1]
	mov qword ptr [r14 + 192], rcx
	movzx eax, byte ptr [rax]
	jmp .L130c2f
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L130bd0:
	cmp dword ptr [r14 + 48], 0
	je .L130c0b
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	mov rsi, r15
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L130c0f
	movsxd rcx, eax
	movzx eax, byte ptr [r15]
	add rcx, r15
	jmp .L130c21
.L130c0b:
	xor eax, eax
	jmp .L130c2f
.L130c0f:
	mov dword ptr [r14 + 48], 0
	mov byte ptr [r14 + 56], 0
	xor eax, eax
	mov rcx, r12
.L130c21:
	mov qword ptr [r14 + 200], rcx
	mov qword ptr [r14 + 192], r12
.L130c2f:
	mov byte ptr [rbx + r13], al
	mov rax, qword ptr [r14 + 192]
	cmp rax, qword ptr [r14 + 200]
	jae .L130c60
	lea rcx, [rax + 1]
	mov qword ptr [r14 + 192], rcx
	movzx eax, byte ptr [rax]
	jmp .L130cbf
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L130c60:
	cmp dword ptr [r14 + 48], 0
	je .L130c9b
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	mov rsi, r15
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L130c9f
	movsxd rcx, eax
	movzx eax, byte ptr [r15]
	add rcx, r15
	jmp .L130cb1
.L130c9b:
	xor eax, eax
	jmp .L130cbf
.L130c9f:
	mov dword ptr [r14 + 48], 0
	mov byte ptr [r14 + 56], 0
	xor eax, eax
	mov rcx, r12
.L130cb1:
	mov qword ptr [r14 + 200], rcx
	mov qword ptr [r14 + 192], r12
.L130cbf:
	mov byte ptr [rbx + r13 + 1], al
	mov rax, qword ptr [r14 + 192]
	cmp rax, qword ptr [r14 + 200]
	jb .L130b80
	cmp dword ptr [r14 + 48], 0
	je .L130d13
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	mov rsi, r15
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L130d1a
	movsxd rcx, eax
	movzx eax, byte ptr [r15]
	add rcx, r15
	jmp .L130d2c
.L130d13:
	xor eax, eax
	jmp .L130b8e
.L130d1a:
	mov dword ptr [r14 + 48], 0
	mov byte ptr [r14 + 56], 0
	xor eax, eax
	mov rcx, r12
.L130d2c:
	mov qword ptr [r14 + 200], rcx
	mov qword ptr [r14 + 192], r12
	jmp .L130b8e
.L130d3f:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L130d4d:
	ret
	int3
	int3
	.size stbi__gif_parse_colortable, . - stbi__gif_parse_colortable
.endif

// Reads the BMP file and info headers.
.ifndef FROM_C_stbi__bmp_parse_header
	.section .text.stbi__bmp_parse_header,"ax",@progbits
	.globl stbi__bmp_parse_header
	.type stbi__bmp_parse_header,@function
stbi__bmp_parse_header:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rdx, qword ptr [rdi + 192]
	mov rax, qword ptr [rdi + 200]
	mov r14, rsi
	mov rbx, rdi
	lea r13, [rip + pointer_1bd4d0]
	cmp rdx, rax
	jae .L130d96
	lea rcx, [rdx + 1]
	mov qword ptr [rbx + 192], rcx
	movzx edx, byte ptr [rdx]
	cmp dl, 66
	je .L130dfe
	jmp .L130fa8
.L130d96:
	cmp dword ptr [rbx + 48], 0
	je .L130fa8
	mov rdi, qword ptr [rbx + 40]
	mov edx, dword ptr [rbx + 52]
	lea r15, [rbx + 56]
	mov rsi, r15
	call qword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 192]
	sub ecx, dword ptr [rbx + 208]
	add dword ptr [rbx + 184], ecx
	test eax, eax
	je .L130dd2
	movzx edx, byte ptr [r15]
	cdqe
	add rax, r15
	jmp .L130de3
.L130dd2:
	mov dword ptr [rbx + 48], 0
	lea rax, [rbx + 57]
	mov byte ptr [rbx + 56], 0
	xor edx, edx
.L130de3:
	lea rcx, [rbx + 57]
	mov qword ptr [rbx + 200], rax
	mov qword ptr [rbx + 192], rcx
	cmp dl, 66
	jne .L130fa8
.L130dfe:
	cmp rcx, rax
	jae .L130e1b
	lea rax, [rcx + 1]
	mov qword ptr [rbx + 192], rax
	movzx eax, byte ptr [rcx]
	cmp al, 77
	jne .L130fa8
	jmp .L130e83
.L130e1b:
	cmp dword ptr [rbx + 48], 0
	je .L130fa8
	mov rdi, qword ptr [rbx + 40]
	mov edx, dword ptr [rbx + 52]
	lea r15, [rbx + 56]
	mov rsi, r15
	call qword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 192]
	sub ecx, dword ptr [rbx + 208]
	add dword ptr [rbx + 184], ecx
	test eax, eax
	je .L130e58
	movsxd rcx, eax
	movzx eax, byte ptr [r15]
	add rcx, r15
	jmp .L130e69
.L130e58:
	mov dword ptr [rbx + 48], 0
	lea rcx, [rbx + 57]
	mov byte ptr [rbx + 56], 0
	xor eax, eax
.L130e69:
	lea rdx, [rbx + 57]
	mov qword ptr [rbx + 200], rcx
	mov qword ptr [rbx + 192], rdx
	cmp al, 77
	jne .L130fa8
.L130e83:
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	mov r15d, eax
	call stbi__get16le
	shl eax, 16
	mov rdi, rbx
	or eax, r15d
	mov dword ptr [r14 + 4], eax
	call stbi__get16le
	mov rdi, rbx
	mov r12d, eax
	call stbi__get16le
	mov r15d, eax
	vxorps xmm0, xmm0, xmm0
	shl r15d, 16
	or r15d, r12d
	mov dword ptr [r14 + 8], r15d
	vmovups xmmword ptr [r14 + 12], xmm0
	mov dword ptr [r14 + 32], 14
	cmp dword ptr [r14 + 4], 0
	js .L13124e
	cmp r15d, 55
	jle .L130fd5
	cmp r15d, 56
	je .L130f1e
	cmp r15d, 108
	je .L130f1e
	cmp r15d, 124
	jne .L130fe5
.L130f1e:
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	mov r12d, eax
	call stbi__get16le
	shl eax, 16
	mov rdi, rbx
	or eax, r12d
	mov dword ptr [rbx], eax
	call stbi__get16le
	mov rdi, rbx
	mov r12d, eax
	call stbi__get16le
	shl eax, 16
	or eax, r12d
.L130f52:
	mov rdi, rbx
	mov dword ptr [rbx + 4], eax
	call stbi__get16le
	cmp eax, 1
	jne .L13124e
	mov rdi, rbx
	call stbi__get16le
	mov dword ptr [r14], eax
	mov eax, 1
	cmp r15d, 12
	je .L130fc6
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	mov r12d, eax
	call stbi__get16le
	shl eax, 16
	lea ecx, [rax + r12 - 1]
	cmp ecx, 1
	ja .L131008
	movabs rax, GAME_FFF0A354
	jmp .L130fb2
.L130fa8:
	movabs rax, GAME_FFF0A156
.L130fb2:
	add rax, r13
	movabs rcx, GAME_FFF0AE08
	mov qword ptr [r13 + rcx], rax
.L130fc4:
	xor eax, eax
.L130fc6:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L130fd5:
	cmp r15d, 12
	je .L130ff1
	cmp r15d, 40
	je .L130f1e
.L130fe5:
	movabs rax, GAME_FFF0A348
	jmp .L130fb2
.L130ff1:
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	mov dword ptr [rbx], eax
	call stbi__get16le
	jmp .L130f52
.L131008:
	or eax, r12d
	cmp eax, 4
	jl .L13101c
	movabs rax, GAME_FFF0A6C0
	jmp .L130fb2
.L13101c:
	cmp eax, 3
	jne .L131032
	mov ecx, dword ptr [r14]
	cmp ecx, 16
	je .L131032
	cmp ecx, 32
	jne .L13124e
.L131032:
	mov rdi, rbx
	mov r12, rax
	call stbi__get32le
	mov rdi, rbx
	call stbi__get32le
	mov rdi, rbx
	call stbi__get32le
	mov rdi, rbx
	call stbi__get32le
	mov rdi, rbx
	call stbi__get32le
	cmp r15d, 107
	jg .L131078
	cmp r15d, 40
	je .L1311e7
	cmp r15d, 56
	je .L131088
	jmp .L13124e
.L131078:
	cmp r15d, 108
	je .L131088
	cmp r15d, 124
	jne .L13124e
.L131088:
	mov rdi, rbx
	call stbi__get32le
	mov rdi, rbx
	mov dword ptr [r14 + 12], eax
	call stbi__get32le
	mov rdi, rbx
	mov dword ptr [r14 + 16], eax
	call stbi__get32le
	mov rdi, rbx
	mov dword ptr [r14 + 20], eax
	call stbi__get32le
	mov rsi, r12
	mov dword ptr [r14 + 24], eax
	cmp esi, 3
	je .L1310c8
	mov rdi, r14
	call stbi__bmp_set_mask_defaults
.L1310c8:
	cmp r15d, 108
	jb .L13119a
	mov rdi, rbx
	call stbi__get32le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
	mov rdi, rbx
	call stbi__get16le
.L13119a:
	mov eax, 1
	cmp r15d, 56
	je .L130fc6
	cmp r15d, 108
	je .L130fc6
	cmp r15d, 124
	jne .L130fc4
	mov rdi, rbx
	call stbi__get32le
	mov rdi, rbx
	call stbi__get32le
	mov rdi, rbx
	call stbi__get32le
	mov rdi, rbx
	call stbi__get32le
	mov eax, 1
	jmp .L130fc6
.L1311e7:
	mov ecx, dword ptr [r14]
	mov eax, 1
	cmp ecx, 32
	je .L1311fd
	cmp ecx, 16
	jne .L130fc6
.L1311fd:
	test r12d, r12d
	je .L13125d
	cmp r12d, 3
	jne .L13124e
	mov rdi, rbx
	call stbi__get32le
	mov rdi, rbx
	mov dword ptr [r14 + 12], eax
	call stbi__get32le
	mov rdi, rbx
	mov dword ptr [r14 + 16], eax
	call stbi__get32le
	mov ecx, eax
	mov eax, 1
	mov dword ptr [r14 + 20], ecx
	add dword ptr [r14 + 32], 12
	mov edx, dword ptr [r14 + 16]
	cmp dword ptr [r14 + 12], edx
	jne .L130fc6
	cmp edx, ecx
	jne .L130fc6
.L13124e:
	movabs rax, GAME_FFF0A263
	jmp .L130fb2
.L13125d:
	cmp ecx, 32
	je .L13127d
	add r14, 12
	cmp ecx, 16
	jne .L131298
	vmovaps xmm0, xmmword ptr [rip + stb_image_block_16bf40]
	vmovups xmmword ptr [r14], xmm0
	jmp .L130fc6
.L13127d:
	vmovaps xmm0, xmmword ptr [rip + stb_image_block_16bf30]
	vmovups xmmword ptr [r14 + 12], xmm0
	mov dword ptr [r14 + 28], 0
	jmp .L130fc6
.L131298:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [r14], xmm0
	jmp .L130fc6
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
	.size stbi__bmp_parse_header, . - stbi__bmp_parse_header
.endif

// Reads a little-endian 32-bit value from the stream.
.ifndef FROM_C_stbi__get32le
	.section .text.stbi__get32le,"ax",@progbits
	.globl stbi__get32le
	.type stbi__get32le,@function
stbi__get32le:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	call stbi__get16le
	mov rdi, rbx
	mov r14d, eax
	call stbi__get16le
	shl eax, 16
	or eax, r14d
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
	.size stbi__get32le, . - stbi__get32le
.endif

// Sets the default color masks for a BMP bit depth.
.ifndef FROM_C_stbi__bmp_set_mask_defaults
	.section .text.stbi__bmp_set_mask_defaults,"ax",@progbits
	.globl stbi__bmp_set_mask_defaults
	.type stbi__bmp_set_mask_defaults,@function
stbi__bmp_set_mask_defaults:
	test esi, esi
	je .L1312e5
	ret
.L1312e5:
	mov eax, dword ptr [rdi]
	cmp eax, 32
	je .L131302
	add rdi, 12
	cmp eax, 16
	jne .L131317
	vmovaps xmm0, xmmword ptr [rip + stb_image_block_16bf40]
	vmovups xmmword ptr [rdi], xmm0
	ret
.L131302:
	vmovaps xmm0, xmmword ptr [rip + stb_image_block_16bf30]
	vmovups xmmword ptr [rdi + 12], xmm0
	mov dword ptr [rdi + 28], 0
	ret
.L131317:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rdi], xmm0
	ret
	.size stbi__bmp_set_mask_defaults, . - stbi__bmp_set_mask_defaults
.endif

// Detects the picture format and decodes it, with the decoders inlined.
.ifndef FROM_C_stbi__load_main
	.section .text.stbi__load_main,"ax",@progbits
	.globl stbi__load_main
	.type stbi__load_main,@function
stbi__load_main:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 4456
	mov qword ptr [r8], 8
	lea rax, [rdi + 57]
	mov dword ptr [r8 + 8], 0
	mov qword ptr [rbp - 216], rcx
	mov qword ptr [rbp - 352], rdx
	lea rdx, [rip + pointer_1bd4d0]
.if GAME_VERSION == 1002
	movabs r14, -328464
.else
	movabs r14, -328512
.endif
	mov rbx, r8
	mov qword ptr [rbp - 344], rsi
	mov r12, rdi
	lea r15, [rdi + 56]
	mov r13d, 8
	mov qword ptr [rbp - 48], rax
	mov rcx, qword ptr [rdi + 192]
	mov rax, qword ptr [rdi + 200]
	add r14, rdx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L131460:
	cmp rcx, rax
	jae .L131480
	lea rdi, [rcx + 1]
	mov qword ptr [r12 + 192], rdi
	movzx edx, byte ptr [rcx]
	mov rcx, rdi
	jmp .L1314f1
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L131480:
	cmp dword ptr [r12 + 48], 0
	je .L1314c5
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, r15
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L1314c9
	movzx edx, byte ptr [r15]
	mov rcx, qword ptr [rbp - 48]
	cdqe
	add rax, r15
	jmp .L1314e1
.L1314c5:
	xor edx, edx
	jmp .L1314f1
.L1314c9:
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor edx, edx
	mov rax, rcx
.L1314e1:
	mov qword ptr [r12 + 200], rax
	mov qword ptr [r12 + 192], rcx
.L1314f1:
	cmp dl, byte ptr [r14]
	jne .L131784
	inc r14
	dec r13
	jne .L131460
	vmovdqu xmm0, xmmword ptr [r12 + 208]
	lea rdi, [rbp - 4480]
	xor esi, esi
	mov edx, 4
	vmovdqu xmmword ptr [r12 + 192], xmm0
	mov qword ptr [rbp - 4480], r12
	call stbi__parse_png_file
	test eax, eax
	je .L13183a
	mov eax, dword ptr [rbp - 4448]
	cmp eax, 9
	jge .L131846
	mov dword ptr [rbx], 8
	mov r14, qword ptr [rbp - 4480]
	mov r12, qword ptr [rbp - 4456]
	mov r15d, dword ptr [r14 + 12]
	cmp r15d, 4
	je .L13186d
	test r12, r12
	je .L132974
	mov ecx, dword ptr [r14]
	movabs r13, GAME_FFF0A5B6
	lea rax, [rip + pointer_1bd4d0]
	add r13, rax
	mov rax, rcx
	mov qword ptr [rbp - 48], rcx
	cmp ecx, 536870911
	ja .L132957
	mov ecx, dword ptr [r14 + 4]
	test ecx, ecx
	js .L132957
	test rcx, rcx
	je .L132b6e
	mov rax, qword ptr [rbp - 48]
	xor edx, edx
	lea esi, [4*rax]
	mov eax, 2147483647
	div ecx
	cmp eax, esi
	jb .L132957
	mov edi, esi
	mov dword ptr [rbp - 80], esi
	mov qword ptr [rbp - 64], rcx
	imul edi, ecx
	call malloc
	test rax, rax
	je .L132957
	mov rbx, rax
	lea ecx, [8*r15 + 4]
	cmp ecx, 28
	ja .L134b69
	mov eax, 269488128
	bt eax, ecx
	jae .L134b69
	mov rdx, qword ptr [rbp - 48]
	mov dword ptr [rbp - 112], ecx
	mov ecx, 4294967295
	vpbroadcastd xmm0, dword ptr [rip + stb_image_int_16c5c8]
	vpbroadcastw xmm1, word ptr [rip + stb_image_short_1bce1c]
	vpbroadcastq ymm13, qword ptr [rip + stb_image_long_16d030]
	vpbroadcastq ymm14, qword ptr [rip + stb_image_long_16d030]
	vpbroadcastq ymm15, qword ptr [rip + stb_image_long_16d290]
	vpbroadcastq ymm10, qword ptr [rip + stb_image_long_16d290]
	vmovdqa xmm6, xmmword ptr [rip + stb_image_block_16c2a0]
	vmovdqa xmm7, xmmword ptr [rip + stb_image_block_16b750]
.if GAME_VERSION == 1002
	.byte 0xc4,0x62,0x7d,0x5a,0x0d,0x38,0xac,0x03,0x00
.else
	.byte 0xc4,0x62,0x7d,0x5a,0x0d,0xd8,0xac,0x03,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x7d,0x5a,0x1d,0xdf,0xa0,0x03,0x00
.else
	.byte 0xc4,0xe2,0x7d,0x5a,0x1d,0x7f,0xa1,0x03,0x00
.endif
	vpbroadcastb xmm12, byte ptr [rip + stb_image_byte_1bce1e]
	movabs rdi, 8589934560
	mov r11d, r15d
	vpcmpeqd xmm8, xmm8, xmm8
	vpcmpeqd ymm11, ymm11, ymm11
	mov qword ptr [rbp - 56], rbx
	mov qword ptr [rbp - 72], r12
	lea r8, [rdi + 16]
	lea eax, [rdx - 2]
	lea esi, [rdx - 1]
	cmp eax, -1
	mov dword ptr [rbp - 128], esi
	cmovl ecx, eax
	add rdi, -96
	imul r11d, edx
	neg ecx
	lea eax, [rdx + rcx - 2]
	mov qword ptr [rbp - 144], rax
	inc rax
	mov dword ptr [rbp - 104], r11d
	mov r9, rax
	and r8, rax
	and rdi, rax
	mov qword ptr [rbp - 88], rax
	and r9, -32
	lea r10, [r8 + 2*r8]
	mov qword ptr [rbp - 208], rdi
	lea rcx, [r9 + 2*r9]
	lea rdx, [r9 + r9]
	mov qword ptr [rbp - 120], r10
	lea r10, [r8 + r8]
	mov qword ptr [rbp - 240], rcx
	lea rcx, [4*r9]
	mov qword ptr [rbp - 232], rdx
	lea rdx, [4*rdi]
	mov qword ptr [rbp - 200], r10
	lea r10, [r12 + 96]
	mov qword ptr [rbp - 136], rcx
	mov ecx, esi
	mov qword ptr [rbp - 288], rdx
	lea rdx, [rbx + 384]
	mov qword ptr [rbp - 96], r10
	sub ecx, r9d
	mov qword ptr [rbp - 184], rdx
	mov dword ptr [rbp - 176], ecx
	mov ecx, esi
	sub esi, edi
	mov rdi, r9
	xor r9d, r9d
	sub ecx, r8d
	mov dword ptr [rbp - 264], esi
	xor esi, esi
	mov qword ptr [rbp - 272], rdi
	mov dword ptr [rbp - 168], ecx
	lea rcx, [4*r8]
	mov qword ptr [rbp - 152], rcx
	mov rcx, rax
	xor ecx, ecx
	jmp .L1318f7
.L131784:
	movabs rax, GAME_FFF09E70
	lea rcx, [rip + pointer_1bd4d0]
	movabs r14, GAME_FFF0AE08
	add rax, rcx
	mov qword ptr [rcx + r14], rax
	mov rcx, qword ptr [r12 + 208]
	mov rax, qword ptr [r12 + 216]
	mov qword ptr [r12 + 192], rcx
	mov qword ptr [r12 + 200], rax
	cmp rcx, rax
	jae .L1317e8
	lea rdi, [rcx + 1]
	mov qword ptr [r12 + 192], rdi
	movzx edx, byte ptr [rcx]
	cmp dl, 66
	je .L132070
	jmp .L132830
.L1317e8:
	cmp dword ptr [r12 + 48], 0
	je .L132830
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, r15
	call qword ptr [r12 + 16]
	mov edx, dword ptr [r12 + 192]
	mov rcx, qword ptr [r12 + 208]
	sub edx, ecx
	add dword ptr [r12 + 184], edx
	test eax, eax
	je .L13203f
	movzx edx, byte ptr [r15]
	mov rdi, qword ptr [rbp - 48]
	cdqe
	add rax, r15
	jmp .L132057
.L13183a:
	mov rdi, qword ptr [rbp - 4456]
	xor r12d, r12d
	jmp .L13189a
.L131846:
	cmp eax, 16
	jne .L1318bc
	mov dword ptr [rbx], 16
	mov r14, qword ptr [rbp - 4480]
	mov r12, qword ptr [rbp - 4456]
	mov r15d, dword ptr [r14 + 12]
	cmp r15d, 4
	jne .L1320e4
.L13186d:
	mov eax, dword ptr [r14]
	mov rcx, qword ptr [rbp - 344]
	mov dword ptr [rcx], eax
	mov rcx, qword ptr [rbp - 352]
	mov eax, dword ptr [r14 + 4]
	mov dword ptr [rcx], eax
	mov rcx, qword ptr [rbp - 216]
	test rcx, rcx
	je .L131898
	mov eax, dword ptr [r14 + 8]
	mov dword ptr [rcx], eax
.L131898:
	xor edi, edi
.L13189a:
	call free
	mov rdi, qword ptr [rbp - 4464]
	call free
	mov rdi, qword ptr [rbp - 4472]
	call free
	jmp .L1346c7
.L1318bc:
	movabs rax, GAME_FFF0A664
	lea rdx, [rip + pointer_1bd4d0]
	movabs rcx, GAME_FFF0AE08
	add rax, rdx
	mov qword ptr [rdx + rcx], rax
	jmp .L1346c4
.L1318e3:
	add ecx, dword ptr [rbp - 104]
	add r9d, dword ptr [rbp - 80]
	inc rsi
	cmp rsi, qword ptr [rbp - 64]
	je .L132ccd
.L1318f7:
	mov r13, qword ptr [rbp - 48]
	imul r13d, esi
	mov r11, qword ptr [rbp - 56]
	mov ebx, r9d
	mov ecx, ecx
	lea rax, [r12 + rcx]
	mov edx, r13d
	shl r13d, 2
	imul edx, r15d
	lea r10, [r11 + rbx]
	add r13, r11
	mov r11d, dword ptr [rbp - 112]
	add rdx, r12
	cmp r11d, 20
	je .L13194c
	cmp r11d, 28
	jne .L13196b
	cmp dword ptr [rbp - 48], 0
	je .L1318e3
	mov r11, qword ptr [rbp - 144]
	cmp r11d, 15
	jae .L13198e
	mov eax, dword ptr [rbp - 128]
	jmp .L131c30
.L13194c:
	cmp dword ptr [rbp - 48], 0
	je .L1318e3
	mov r11, qword ptr [rbp - 144]
	cmp r11d, 15
	jae .L131a6d
	mov eax, dword ptr [rbp - 128]
	jmp .L131d41
.L13196b:
	cmp dword ptr [rbp - 48], 0
	je .L1318e3
	mov r11, qword ptr [rbp - 144]
	cmp r11d, 15
	jae .L131b03
	mov eax, dword ptr [rbp - 128]
	jmp .L13200f
.L13198e:
	cmp r11d, 31
	jae .L131b15
	xor eax, eax
.L13199a:
	add r13, qword ptr [rbp - 152]
	add rdx, qword ptr [rbp - 120]
	lea r11, [rax + 2*rax]
	add r11, rcx
	add r11, r12
.L1319af:
	vmovdqu xmm2, xmmword ptr [r11]
	vmovdqu xmm3, xmmword ptr [r11 + 16]
	vmovdqu xmm4, xmmword ptr [r11 + 32]
	add r11, 48
	vpshufb xmm2, xmm2, xmm6
	vpshufb xmm4, xmm4, xmm6
	vpshufb xmm3, xmm3, xmm6
	vpalignr xmm5, xmm2, xmm4, 11
	vpalignr xmm2, xmm3, xmm2, 11
	vpalignr xmm3, xmm4, xmm3, 11
	vpalignr xmm4, xmm3, xmm5, 11
	vpalignr xmm5, xmm5, xmm2, 11
	vpblendvb xmm3, xmm3, xmm2, xmm7
	vpalignr xmm5, xmm5, xmm5, 10
	vpunpcklbw xmm2, xmm5, xmm2
	vpunpckhbw xmm3, xmm5, xmm3
	vpunpcklbw xmm5, xmm4, xmm8
	vpunpckhbw xmm4, xmm4, xmm8
	vpunpcklwd xmm7, xmm2, xmm5
	vpunpckhwd xmm2, xmm2, xmm5
	vpunpcklwd xmm5, xmm3, xmm4
	vpunpckhwd xmm3, xmm3, xmm4
	vmovdqu xmmword ptr [r10 + 4*rax], xmm7
	vmovdqa xmm7, xmmword ptr [rip + stb_image_block_16b750]
	vmovdqu xmmword ptr [r10 + 4*rax + 48], xmm3
	vmovdqu xmmword ptr [r10 + 4*rax + 32], xmm5
	vmovdqu xmmword ptr [r10 + 4*rax + 16], xmm2
	add rax, 16
	cmp r8, rax
	jne .L1319af
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x7d,0x5a,0x1d,0xf8,0x9c,0x03,0x00
.else
	.byte 0xc4,0xe2,0x7d,0x5a,0x1d,0x98,0x9d,0x03,0x00
.endif
	mov eax, dword ptr [rbp - 168]
	cmp qword ptr [rbp - 88], r8
	jne .L131c30
	jmp .L1318e3
.L131a6d:
	cmp r11d, 31
	jae .L131c60
	xor r11d, r11d
.L131a7a:
	add r13, qword ptr [rbp - 152]
	add rdx, qword ptr [rbp - 200]
.L131a88:
	vmovdqu xmm2, xmmword ptr [rax + 2*r11]
	vmovdqu xmm3, xmmword ptr [rax + 2*r11 + 16]
	vpand xmm4, xmm3, xmm1
	vpand xmm5, xmm2, xmm1
	vpackuswb xmm4, xmm5, xmm4
	vpunpcklbw xmm5, xmm4, xmm4
	vpunpckhbw xmm4, xmm4, xmm4
	vpunpcklwd xmm7, xmm5, xmm2
	vpunpckhwd xmm2, xmm5, xmm2
	vpunpcklwd xmm5, xmm4, xmm3
	vpunpckhwd xmm3, xmm4, xmm3
	vmovdqu xmmword ptr [r10 + 4*r11 + 32], xmm5
	vmovdqu xmmword ptr [r10 + 4*r11 + 48], xmm3
	vmovdqu xmmword ptr [r10 + 4*r11], xmm7
	vmovdqu xmmword ptr [r10 + 4*r11 + 16], xmm2
	add r11, 16
	cmp r8, r11
	jne .L131a88
	vmovdqa xmm7, xmmword ptr [rip + stb_image_block_16b750]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x7d,0x5a,0x1d,0x62,0x9c,0x03,0x00
.else
	.byte 0xc4,0xe2,0x7d,0x5a,0x1d,0x02,0x9d,0x03,0x00
.endif
	mov eax, dword ptr [rbp - 168]
	cmp qword ptr [rbp - 88], r8
	je .L1318e3
	jmp .L131d41
.L131b03:
	cmp r11d, 127
	jae .L131d73
	xor r11d, r11d
	jmp .L131f82
.L131b15:
	xor r11d, r11d
	vmovdqa ymm1, ymm3
.L131b1c:
	vmovdqu xmm2, xmmword ptr [rax]
	vmovdqu xmm3, xmmword ptr [rax + 16]
	vmovdqu xmm4, xmmword ptr [rax + 32]
	vinserti128 ymm2, ymm2, xmmword ptr [rax + 48], 1
	vinserti128 ymm3, ymm3, xmmword ptr [rax + 64], 1
	vinserti128 ymm4, ymm4, xmmword ptr [rax + 80], 1
	add rax, 96
	vpshufb ymm2, ymm2, ymm9
	vpshufb ymm4, ymm4, ymm9
	vpshufb ymm3, ymm3, ymm9
	vpalignr ymm5, ymm2, ymm4, 11
	vpalignr ymm2, ymm3, ymm2, 11
	vpalignr ymm3, ymm4, ymm3, 11
	vpalignr ymm4, ymm3, ymm5, 11
	vpalignr ymm5, ymm5, ymm2, 11
	vpblendvb ymm3, ymm3, ymm2, ymm1
	vpalignr ymm5, ymm5, ymm5, 10
	vpunpcklbw ymm7, ymm4, ymm11
	vpunpckhbw ymm4, ymm4, ymm11
	vpunpcklbw ymm2, ymm5, ymm2
	vpunpckhbw ymm3, ymm5, ymm3
	vpunpcklwd ymm5, ymm2, ymm7
	vpunpckhwd ymm2, ymm2, ymm7
	vpunpcklwd ymm7, ymm3, ymm4
	vpunpckhwd ymm3, ymm3, ymm4
	vinserti128 ymm4, ymm5, xmm2, 1
	vinserti128 ymm10, ymm7, xmm3, 1
	vperm2i128 ymm2, ymm5, ymm2, 49
	vperm2i128 ymm3, ymm7, ymm3, 49
	vmovdqu ymmword ptr [r10 + 4*r11 + 32], ymm10
	vmovdqu ymmword ptr [r10 + 4*r11], ymm4
	vmovdqu ymmword ptr [r10 + 4*r11 + 96], ymm3
	vmovdqu ymmword ptr [r10 + 4*r11 + 64], ymm2
	add r11, 32
	cmp rdi, r11
	jne .L131b1c
	vmovdqa ymm3, ymm1
	vpbroadcastq ymm10, qword ptr [rip + stb_image_long_16d290]
	vmovdqa xmm7, xmmword ptr [rip + stb_image_block_16b750]
	vpbroadcastw xmm1, word ptr [rip + stb_image_short_1bce1c]
	cmp qword ptr [rbp - 88], rdi
	je .L1318e3
	test byte ptr [rbp - 88], 16
	mov rax, rdi
	jne .L13199a
	add rdx, qword ptr [rbp - 240]
	add r13, qword ptr [rbp - 136]
	mov eax, dword ptr [rbp - 176]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L131c30:
	movzx r10d, byte ptr [rdx]
	mov byte ptr [r13], r10b
	movzx r10d, byte ptr [rdx + 1]
	mov byte ptr [r13 + 1], r10b
	movzx r10d, byte ptr [rdx + 2]
	add rdx, 3
	mov byte ptr [r13 + 2], r10b
	mov byte ptr [r13 + 3], -1
	add r13, 4
	dec eax
	jns .L131c30
	jmp .L1318e3
.L131c60:
	xor r11d, r11d
.L131c63:
	vmovdqu ymm2, ymmword ptr [rax + 2*r11]
	vmovdqu ymm3, ymmword ptr [rax + 2*r11 + 32]
	vpshufb ymm4, ymm3, ymm13
	vpshufb ymm5, ymm2, ymm14
	vpshufb ymm3, ymm3, ymm15
	vpshufb ymm2, ymm2, ymm10
	vpblendd ymm2, ymm2, ymm3, 204
	vpblendd ymm4, ymm5, ymm4, 204
	vpermq ymm3, ymm4, 216
	vpermq ymm2, ymm2, 216
	vpunpcklbw ymm7, ymm3, ymm2
	vpunpcklbw ymm4, ymm3, ymm3
	vpunpckhbw ymm5, ymm3, ymm3
	vpunpckhbw ymm2, ymm3, ymm2
	vpunpcklwd ymm3, ymm4, ymm7
	vpunpckhwd ymm4, ymm4, ymm7
	vpunpcklwd ymm7, ymm5, ymm2
	vpunpckhwd ymm2, ymm5, ymm2
	vinserti128 ymm5, ymm3, xmm4, 1
	vinserti128 ymm10, ymm7, xmm2, 1
	vperm2i128 ymm3, ymm3, ymm4, 49
	vperm2i128 ymm2, ymm7, ymm2, 49
	vmovdqu ymmword ptr [r10 + 4*r11 + 32], ymm10
	vpbroadcastq ymm10, qword ptr [rip + stb_image_long_16d290]
	vmovdqu ymmword ptr [r10 + 4*r11], ymm5
	vmovdqu ymmword ptr [r10 + 4*r11 + 96], ymm2
	vmovdqu ymmword ptr [r10 + 4*r11 + 64], ymm3
	add r11, 32
	cmp rdi, r11
	jne .L131c63
	vmovdqa xmm7, xmmword ptr [rip + stb_image_block_16b750]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x7d,0x5a,0x1d,0x3a,0x9a,0x03,0x00
.else
	.byte 0xc4,0xe2,0x7d,0x5a,0x1d,0xda,0x9a,0x03,0x00
.endif
	cmp qword ptr [rbp - 88], rdi
	je .L1318e3
	test byte ptr [rbp - 88], 16
	mov r11, rdi
	jne .L131a7a
	add rdx, qword ptr [rbp - 232]
	add r13, qword ptr [rbp - 136]
	mov eax, dword ptr [rbp - 176]
.L131d41:
	xor r10d, r10d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L131d50:
	movzx r11d, word ptr [rdx + r10]
	vmovd xmm2, r11d
	vpshufb xmm2, xmm2, xmm0
	vmovd dword ptr [r13 + 2*r10], xmm2
	add r10, 2
	dec eax
	jns .L131d50
	jmp .L1318e3
.L131d73:
	mov rdi, qword ptr [rbp - 96]
	add rbx, qword ptr [rbp - 184]
	xor r12d, r12d
	lea r11, [rdi + rcx]
	mov rdi, qword ptr [rbp - 208]
.L131d8c:
	vmovdqu ymm15, ymmword ptr [r11 + r12 - 96]
	vmovdqu ymm2, ymmword ptr [r11 + r12 - 64]
	vmovdqu ymm14, ymmword ptr [r11 + r12 - 32]
	vmovdqu ymm13, ymmword ptr [r11 + r12]
	vpunpcklbw ymm3, ymm15, ymm15
	vpunpcklbw ymm5, ymm15, ymm11
	vpunpckhbw ymm4, ymm15, ymm15
	vpunpckhbw ymm15, ymm15, ymm11
	vpunpcklwd ymm10, ymm3, ymm5
	vpunpckhwd ymm3, ymm3, ymm5
	vpunpcklwd ymm5, ymm4, ymm15
	vpunpckhwd ymm4, ymm4, ymm15
	vinserti128 ymm15, ymm10, xmm3, 1
	vinserti128 ymm7, ymm5, xmm4, 1
	vperm2i128 ymm4, ymm5, ymm4, 49
	vperm2i128 ymm3, ymm10, ymm3, 49
	vpunpcklbw ymm5, ymm2, ymm11
	vmovdqu ymmword ptr [rbx + 4*r12 - 352], ymm7
	vmovdqu ymmword ptr [rbx + 4*r12 - 384], ymm15
	vmovdqu ymmword ptr [rbx + 4*r12 - 288], ymm4
	vmovdqu ymmword ptr [rbx + 4*r12 - 320], ymm3
	vpunpcklbw ymm3, ymm2, ymm2
	vpunpckhbw ymm4, ymm2, ymm2
	vpunpckhbw ymm2, ymm2, ymm11
	vpunpcklwd ymm7, ymm3, ymm5
	vpunpckhwd ymm3, ymm3, ymm5
	vpunpcklwd ymm5, ymm4, ymm2
	vpunpckhwd ymm2, ymm4, ymm2
	vinserti128 ymm4, ymm7, xmm3, 1
	vinserti128 ymm10, ymm5, xmm2, 1
	vperm2i128 ymm2, ymm5, ymm2, 49
	vperm2i128 ymm3, ymm7, ymm3, 49
	vpunpckhbw ymm5, ymm14, ymm11
	vmovdqu ymmword ptr [rbx + 4*r12 - 256], ymm4
	vpunpcklbw ymm4, ymm14, ymm11
	vmovdqu ymmword ptr [rbx + 4*r12 - 224], ymm10
	vmovdqu ymmword ptr [rbx + 4*r12 - 160], ymm2
	vmovdqu ymmword ptr [rbx + 4*r12 - 192], ymm3
	vpunpcklbw ymm2, ymm14, ymm14
	vpunpckhbw ymm3, ymm14, ymm14
	vpunpcklwd ymm7, ymm2, ymm4
	vpunpckhwd ymm2, ymm2, ymm4
	vpunpcklwd ymm4, ymm3, ymm5
	vpunpckhwd ymm3, ymm3, ymm5
	vinserti128 ymm5, ymm7, xmm2, 1
	vinserti128 ymm10, ymm4, xmm3, 1
	vperm2i128 ymm3, ymm4, ymm3, 49
	vperm2i128 ymm2, ymm7, ymm2, 49
	vpunpcklbw ymm4, ymm13, ymm11
	vmovdqu ymmword ptr [rbx + 4*r12 - 128], ymm5
	vpunpckhbw ymm5, ymm13, ymm11
	vmovdqu ymmword ptr [rbx + 4*r12 - 96], ymm10
	vmovdqu ymmword ptr [rbx + 4*r12 - 32], ymm3
	vmovdqu ymmword ptr [rbx + 4*r12 - 64], ymm2
	vpunpcklbw ymm2, ymm13, ymm13
	vpunpckhbw ymm3, ymm13, ymm13
	vpunpcklwd ymm7, ymm2, ymm4
	vpunpcklwd ymm13, ymm3, ymm5
	vpunpckhwd ymm3, ymm3, ymm5
	vpunpckhwd ymm2, ymm2, ymm4
	vinserti128 ymm5, ymm7, xmm2, 1
	vinserti128 ymm10, ymm13, xmm3, 1
	vperm2i128 ymm2, ymm7, ymm2, 49
	vperm2i128 ymm3, ymm13, ymm3, 49
	vmovdqu ymmword ptr [rbx + 4*r12 + 32], ymm10
	vmovdqu ymmword ptr [rbx + 4*r12], ymm5
	vmovdqu ymmword ptr [rbx + 4*r12 + 96], ymm3
	vmovdqu ymmword ptr [rbx + 4*r12 + 64], ymm2
	sub r12, -128
	cmp rdi, r12
	jne .L131d8c
	vpbroadcastq ymm13, qword ptr [rip + stb_image_long_16d030]
	vpbroadcastq ymm14, qword ptr [rip + stb_image_long_16d030]
	vpbroadcastq ymm15, qword ptr [rip + stb_image_long_16d290]
	vpbroadcastq ymm10, qword ptr [rip + stb_image_long_16d290]
	vmovdqa xmm7, xmmword ptr [rip + stb_image_block_16b750]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x7d,0x5a,0x1d,0xf0,0x97,0x03,0x00
.else
	.byte 0xc4,0xe2,0x7d,0x5a,0x1d,0x90,0x98,0x03,0x00
.endif
	mov r12, qword ptr [rbp - 72]
	cmp qword ptr [rbp - 88], rdi
	mov rdi, qword ptr [rbp - 272]
	je .L1318e3
	test byte ptr [rbp - 88], 112
	mov r11, qword ptr [rbp - 208]
	je .L131ffb
.L131f82:
	add r13, qword ptr [rbp - 152]
	add rdx, r8
.L131f8c:
	vmovdqu xmm2, xmmword ptr [rax + r11]
	vpunpcklbw xmm3, xmm2, xmm2
	vpunpcklbw xmm5, xmm2, xmm8
	vpunpckhbw xmm4, xmm2, xmm2
	vpunpckhbw xmm2, xmm2, xmm8
	vpunpcklwd xmm7, xmm3, xmm5
	vpunpckhwd xmm3, xmm3, xmm5
	vpunpcklwd xmm5, xmm4, xmm2
	vpunpckhwd xmm2, xmm4, xmm2
	vmovdqu xmmword ptr [r10 + 4*r11 + 48], xmm2
	vmovdqu xmmword ptr [r10 + 4*r11 + 32], xmm5
	vmovdqu xmmword ptr [r10 + 4*r11 + 16], xmm3
	vmovdqu xmmword ptr [r10 + 4*r11], xmm7
	add r11, 16
	cmp r8, r11
	jne .L131f8c
	vmovdqa xmm7, xmmword ptr [rip + stb_image_block_16b750]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x7d,0x5a,0x1d,0x67,0x97,0x03,0x00
.else
	.byte 0xc4,0xe2,0x7d,0x5a,0x1d,0x07,0x98,0x03,0x00
.endif
	mov eax, dword ptr [rbp - 168]
	cmp qword ptr [rbp - 88], r8
	je .L1318e3
	jmp .L13200f
.L131ffb:
	add rdx, qword ptr [rbp - 208]
	add r13, qword ptr [rbp - 288]
	mov eax, dword ptr [rbp - 264]
.L13200f:
	xor r10d, r10d
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L132020:
	vpinsrb xmm2, xmm12, byte ptr [rdx + r10], 0
	vpshufb xmm2, xmm2, xmm0
	vmovd dword ptr [r13 + 4*r10], xmm2
	inc r10
	dec eax
	jns .L132020
	jmp .L1318e3
.L13203f:
	mov rdi, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor edx, edx
	mov rax, rdi
.L132057:
	mov qword ptr [r12 + 200], rax
	mov qword ptr [r12 + 192], rdi
	cmp dl, 66
	jne .L132830
.L132070:
	cmp rdi, rax
	jae .L132091
	lea rax, [rdi + 1]
	mov qword ptr [r12 + 192], rax
	movzx eax, byte ptr [rdi]
	cmp al, 77
	jne .L132830
	jmp .L13275f
.L132091:
	cmp dword ptr [r12 + 48], 0
	je .L132830
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, r15
	call qword ptr [r12 + 16]
	mov edx, dword ptr [r12 + 192]
	mov rcx, qword ptr [r12 + 208]
	sub edx, ecx
	add dword ptr [r12 + 184], edx
	test eax, eax
	je .L13272f
	movsxd rdx, eax
	movzx eax, byte ptr [r15]
	mov rdi, qword ptr [rbp - 48]
	add rdx, r15
	jmp .L132747
.L1320e4:
	test r12, r12
	je .L132974
	mov ecx, dword ptr [r14]
	movabs r13, GAME_FFF0A5B6
	lea rax, [rip + pointer_1bd4d0]
	mov qword ptr [rbp - 72], r12
	add r13, rax
	mov rax, rcx
	mov qword ptr [rbp - 48], rcx
	cmp ecx, 536870911
	ja .L132953
	mov r12d, dword ptr [r14 + 4]
	test r12d, r12d
	js .L132953
	mov rax, qword ptr [rbp - 48]
	lea ecx, [4*rax]
	test r12, r12
	je .L13215b
	mov eax, 2147483647
	xor edx, edx
	div r12d
	cmp eax, ecx
	jb .L132953
	mov eax, ecx
	imul eax, r12d
	cmp eax, 1073741823
	ja .L132953
.L13215b:
	mov rdi, qword ptr [rbp - 48]
	imul edi, r12d
	mov dword ptr [rbp - 64], ecx
	shl edi, 3
	call malloc
	test rax, rax
	je .L132953
	mov rbx, rax
	test r12, r12
	je .L134902
	lea ecx, [8*r15 + 4]
	cmp ecx, 28
	ja .L134b65
	mov eax, 269488128
	mov dword ptr [rbp - 80], ecx
	bt eax, ecx
	jae .L134b65
	mov rdx, qword ptr [rbp - 48]
	mov ecx, 4294967295
	movabs rdi, 8589934560
	vmovdqa ymm0, ymmword ptr [rip + stb_image_block_186820]
	vmovdqa ymm1, ymmword ptr [rip + stb_image_block_186700]
	vpbroadcastq xmm2, qword ptr [rip + stb_image_long_16d1b8]
	vmovdqa ymm3, ymmword ptr [rip + stb_image_block_186720]
	vpbroadcastq ymm4, qword ptr [rip + stb_image_long_16d2e8]
	vpbroadcastb xmm6, byte ptr [rip + stb_image_byte_1bce1e]
	mov r10d, r15d
	vpcmpeqd xmm5, xmm5, xmm5
	mov qword ptr [rbp - 112], r15
	mov qword ptr [rbp - 56], rbx
	lea eax, [rdx - 2]
	lea esi, [rdx - 1]
	cmp eax, -1
	mov dword ptr [rbp - 88], esi
	cmovl ecx, eax
	or rdi, 24
	imul r10d, edx
	xor r9d, r9d
	xor r8d, r8d
	neg ecx
	lea eax, [rdx + rcx - 2]
	lea rdx, [rbx + 192]
	lea rcx, [rax + 1]
	mov qword ptr [rbp - 144], rax
	mov eax, esi
	mov dword ptr [rbp - 104], r10d
	mov qword ptr [rbp - 176], rdx
	and rdi, rcx
	mov qword ptr [rbp - 128], rcx
	and rcx, -32
	sub esi, ecx
	sub eax, edi
	lea r11, [4*rdi]
	lea r13, [8*rdi]
	mov qword ptr [rbp - 200], rcx
	mov dword ptr [rbp - 272], esi
	lea rsi, [8*rcx]
	mov dword ptr [rbp - 168], eax
	lea rax, [rdi + rdi]
	mov qword ptr [rbp - 120], r11
	lea r11, [rcx + rcx]
	xor ecx, ecx
	mov qword ptr [rbp - 152], r13
	mov qword ptr [rbp - 96], rsi
	mov rsi, qword ptr [rbp - 72]
	lea rax, [rax + 2*rax]
	mov qword ptr [rbp - 184], r11
	mov qword ptr [rbp - 208], rax
	lea rax, [rsi + 48]
	mov qword ptr [rbp - 136], rax
	jmp .L1322c5
.L1322b2:
	add r8d, dword ptr [rbp - 104]
	inc rcx
	add r9d, esi
	cmp rcx, r12
	je .L132cf1
.L1322c5:
	mov rdx, qword ptr [rbp - 48]
	imul edx, ecx
	mov r15, qword ptr [rbp - 56]
	mov rsi, r12
	mov eax, r9d
	mov r12, qword ptr [rbp - 72]
	mov ebx, r8d
	mov r10d, edx
	imul r10d, dword ptr [rbp - 112]
	shl edx, 2
	lea r11, [r15 + 2*rax]
	lea rdx, [r15 + 2*rdx]
	mov r15d, dword ptr [rbp - 80]
	lea r13, [r12 + 2*rbx]
	lea r10, [r12 + 2*r10]
	cmp r15d, 20
	je .L132326
	cmp r15d, 28
	jne .L132348
	cmp dword ptr [rbp - 48], 0
	mov r12, rsi
	mov esi, dword ptr [rbp - 64]
	je .L1322b2
	cmp dword ptr [rbp - 144], 7
	jae .L13236e
	mov r11d, dword ptr [rbp - 88]
	jmp .L1324a0
.L132326:
	cmp dword ptr [rbp - 48], 0
	mov r12, rsi
	mov esi, dword ptr [rbp - 64]
	je .L1322b2
	cmp dword ptr [rbp - 144], 7
	jae .L1324c6
	mov r11d, dword ptr [rbp - 88]
	jmp .L13254e
.L132348:
	cmp dword ptr [rbp - 48], 0
	mov r12, rsi
	mov esi, dword ptr [rbp - 64]
	je .L1322b2
	cmp dword ptr [rbp - 144], 31
	jae .L13256e
	mov r11d, dword ptr [rbp - 88]
	jmp .L132707
.L13236e:
	add rdx, qword ptr [rbp - 152]
	add r10, qword ptr [rbp - 208]
	xor ebx, ebx
.L13237e:
	vmovdqu xmm9, xmmword ptr [r13 + 16]
	vmovdqu xmm7, xmmword ptr [r13]
	vmovdqu xmm8, xmmword ptr [r13 + 32]
	add r13, 48
	vmovd eax, xmm9
	vpshufd xmm10, xmm7, 255
	vpshufd xmm11, xmm8, 89
	vpextrw r15d, xmm7, 5
	vpblendw xmm11, xmm11, xmm5, 8
	vpinsrw xmm10, xmm10, eax, 2
	vpextrw eax, xmm9, 1
	vpblendw xmm10, xmm10, xmm5, 8
	vpinsrw xmm10, xmm10, eax, 4
	vpextrw eax, xmm9, 2
	vpinsrw xmm10, xmm10, eax, 5
	vpextrw eax, xmm9, 3
	vpinsrw xmm10, xmm10, eax, 6
	vpextrw eax, xmm8, 5
	vpinsrw xmm11, xmm11, eax, 4
	vpextrw eax, xmm8, 6
	vpinsrw xmm11, xmm11, eax, 5
	vpextrw eax, xmm8, 7
	vpinsrw xmm11, xmm11, eax, 6
	vpextrw eax, xmm9, 7
	vpshufd xmm9, xmm9, 238
	vpblendw xmm9, xmm9, xmm5, 8
	vpinsrw xmm9, xmm9, eax, 4
	vmovd eax, xmm8
	vpinsrw xmm9, xmm9, eax, 5
	vpextrw eax, xmm8, 1
	vpinsrw xmm8, xmm9, eax, 6
	vpextrw eax, xmm7, 3
	vpblendw xmm9, xmm7, xmm5, 8
	vpblendw xmm8, xmm8, xmm5, 128
	vpinsrw xmm9, xmm9, eax, 4
	vpextrw eax, xmm7, 4
	vmovdqu xmmword ptr [r11 + 8*rbx + 32], xmm8
	vpinsrw xmm9, xmm9, eax, 5
	vpinsrw xmm7, xmm9, r15d, 6
	vpblendw xmm9, xmm10, xmm5, 128
	vpblendw xmm10, xmm11, xmm5, 128
	vpblendw xmm7, xmm7, xmm5, 128
	vmovdqu xmmword ptr [r11 + 8*rbx + 48], xmm10
	vmovdqu xmmword ptr [r11 + 8*rbx + 16], xmm9
	vmovdqu xmmword ptr [r11 + 8*rbx], xmm7
	add rbx, 8
	cmp rdi, rbx
	jne .L13237e
	mov r11d, dword ptr [rbp - 168]
	cmp qword ptr [rbp - 128], rdi
	je .L1322b2
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1324a0:
	mov eax, dword ptr [r10]
	mov dword ptr [rdx], eax
	movzx eax, word ptr [r10 + 4]
	add r10, 6
	mov word ptr [rdx + 4], ax
	mov word ptr [rdx + 6], 65535
	add rdx, 8
	dec r11d
	jns .L1324a0
	jmp .L1322b2
.L1324c6:
	add rdx, qword ptr [rbp - 152]
	add r10, qword ptr [rbp - 120]
	xor eax, eax
.L1324d3:
	vmovdqu xmm10, xmmword ptr [r13 + 4*rax]
	vmovdqu ymm7, ymmword ptr [r13 + 4*rax]
	vpshufb ymm8, ymm7, ymm0
	vpshufb xmm10, xmm10, xmm2
	vpshufb ymm7, ymm7, ymm4
	vpermq ymm9, ymm8, 68
	vpbroadcastq ymm10, xmm10
	vpermq ymm8, ymm8, 238
	vpermq ymm7, ymm7, 170
	vpshufb ymm9, ymm9, ymm1
	vpshufb ymm10, ymm10, ymm3
	vpshufb ymm8, ymm8, ymm1
	vpshufb ymm7, ymm7, ymm3
	vpblendd ymm9, ymm10, ymm9, 170
	vpblendd ymm7, ymm7, ymm8, 170
	vmovdqu ymmword ptr [r11 + 8*rax + 32], ymm7
	vmovdqu ymmword ptr [r11 + 8*rax], ymm9
	add rax, 8
	cmp rdi, rax
	jne .L1324d3
	mov r11d, dword ptr [rbp - 168]
	cmp qword ptr [rbp - 128], rdi
	je .L1322b2
.L13254e:
	xor eax, eax
.L132550:
	vmovd xmm7, dword ptr [r10 + rax]
	vpshuflw xmm7, xmm7, 64
	vmovq qword ptr [rdx + 2*rax], xmm7
	add rax, 4
	dec r11d
	jns .L132550
	jmp .L1322b2
.L13256e:
	mov r11, qword ptr [rbp - 136]
	mov r15, qword ptr [rbp - 176]
	add rdx, qword ptr [rbp - 96]
	add r10, qword ptr [rbp - 184]
	xor r13d, r13d
	lea r11, [r11 + 2*rbx]
	lea rbx, [r15 + 2*rax]
	mov rax, qword ptr [rbp - 200]
.L132599:
	vbroadcasti128 ymm7, xmmword ptr [r11 + 2*r13 - 48]
	vbroadcasti128 ymm11, xmmword ptr [r11 + 2*r13 - 16]
	vinserti128 ymm8, ymm7, xmm5, 1
	vpermq ymm9, ymm7, 136
	vpermq ymm7, ymm7, 221
	vpermq ymm10, ymm8, 136
	vpshufb ymm9, ymm9, ymm3
	vpermq ymm8, ymm8, 221
	vpshufb ymm7, ymm7, ymm3
	vpshufb ymm10, ymm10, ymm1
	vpshufb ymm8, ymm8, ymm1
	vpblendd ymm9, ymm9, ymm10, 170
	vbroadcasti128 ymm10, xmmword ptr [r11 + 2*r13 - 32]
	vpblendd ymm8, ymm7, ymm8, 170
	vbroadcasti128 ymm7, xmmword ptr [r11 + 2*r13]
	vmovdqu ymmword ptr [rbx + 8*r13 - 160], ymm8
	vmovdqu ymmword ptr [rbx + 8*r13 - 192], ymm9
	vinserti128 ymm8, ymm10, xmm5, 1
	vpermq ymm9, ymm10, 136
	vpermq ymm10, ymm10, 221
	vpermq ymm12, ymm8, 136
	vpermq ymm8, ymm8, 221
	vpshufb ymm10, ymm10, ymm3
	vpshufb ymm9, ymm9, ymm3
	vpshufb ymm8, ymm8, ymm1
	vpshufb ymm12, ymm12, ymm1
	vpblendd ymm8, ymm10, ymm8, 170
	vpermq ymm10, ymm11, 136
	vpblendd ymm9, ymm9, ymm12, 170
	vmovdqu ymmword ptr [rbx + 8*r13 - 96], ymm8
	vinserti128 ymm8, ymm11, xmm5, 1
	vpermq ymm11, ymm11, 221
	vmovdqu ymmword ptr [rbx + 8*r13 - 128], ymm9
	vpermq ymm9, ymm7, 136
	vpshufb ymm10, ymm10, ymm3
	vpermq ymm12, ymm8, 136
	vpermq ymm8, ymm8, 221
	vpshufb ymm11, ymm11, ymm3
	vpshufb ymm9, ymm9, ymm3
	vpshufb ymm8, ymm8, ymm1
	vpshufb ymm12, ymm12, ymm1
	vpblendd ymm8, ymm11, ymm8, 170
	vpblendd ymm10, ymm10, ymm12, 170
	vmovdqu ymmword ptr [rbx + 8*r13 - 32], ymm8
	vinserti128 ymm8, ymm7, xmm5, 1
	vpermq ymm7, ymm7, 221
	vmovdqu ymmword ptr [rbx + 8*r13 - 64], ymm10
	vpermq ymm10, ymm8, 136
	vpermq ymm8, ymm8, 221
	vpshufb ymm7, ymm7, ymm3
	vpshufb ymm10, ymm10, ymm1
	vpshufb ymm8, ymm8, ymm1
	vpblendd ymm9, ymm9, ymm10, 170
	vpblendd ymm7, ymm7, ymm8, 170
	vmovdqu ymmword ptr [rbx + 8*r13 + 32], ymm7
	vmovdqu ymmword ptr [rbx + 8*r13], ymm9
	add r13, 32
	cmp rax, r13
	jne .L132599
	mov r11d, dword ptr [rbp - 272]
	cmp qword ptr [rbp - 128], rax
	je .L1322b2
.L132707:
	xor eax, eax
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L132710:
	vpinsrw xmm7, xmm6, word ptr [r10 + rax], 0
	vpshuflw xmm7, xmm7, 64
	vmovq qword ptr [rdx + 4*rax], xmm7
	add rax, 2
	dec r11d
	jns .L132710
	jmp .L1322b2
.L13272f:
	mov rdi, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor eax, eax
	mov rdx, rdi
.L132747:
	mov qword ptr [r12 + 200], rdx
	mov qword ptr [r12 + 192], rdi
	cmp al, 77
	jne .L132830
.L13275f:
	mov rdi, r12
	mov qword ptr [rbp - 56], r15
	call stbi__get16le
	mov rdi, r12
	call stbi__get16le
	mov rdi, r12
	call stbi__get16le
	mov rdi, r12
	call stbi__get16le
	mov rdi, r12
	call stbi__get16le
	mov rdi, r12
	call stbi__get16le
	mov rdi, r12
	call stbi__get16le
	mov rdi, r12
	mov ebx, eax
	call stbi__get16le
	shl eax, 16
	or eax, ebx
	cmp eax, 56
	ja .L1327bf
	movabs rcx, 72058693549559808
	bt rcx, rax
	jb .L1327c8
.L1327bf:
	cmp eax, 108
	jne .L132a25
.L1327c8:
	vmovdqu xmm0, xmmword ptr [r12 + 208]
	vmovdqu xmmword ptr [r12 + 192], xmm0
.L1327dc:
	lea rsi, [rbp - 336]
	mov rdi, r12
	mov dword ptr [rbp - 308], 255
	call stbi__bmp_parse_header
	test rax, rax
	je .L1346c4
	mov ecx, dword ptr [r12 + 4]
	mov eax, 4294963199
	add ecx, eax
	cmp ecx, 4294963200
	jb .L132821
	add eax, dword ptr [r12]
	cmp eax, 4294963199
	ja .L132a57
.L132821:
	movabs rax, GAME_FFF0A1B3
	jmp .L1346b6
.L132830:
	mov qword ptr [r12 + 192], rcx
	mov rdx, qword ptr [r12 + 216]
	mov qword ptr [r12 + 200], rdx
.L132848:
	cmp rcx, rdx
	jae .L132869
	lea r8, [rcx + 1]
	mov qword ptr [r12 + 192], r8
	movzx eax, byte ptr [rcx]
	cmp al, 71
	je .L1328e5
	jmp .L132d91
.L132869:
	cmp dword ptr [r12 + 48], 0
	je .L132d91
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, r15
	call qword ptr [r12 + 16]
	mov edx, dword ptr [r12 + 192]
	mov rcx, qword ptr [r12 + 208]
	sub edx, ecx
	add dword ptr [r12 + 184], edx
	test eax, eax
	je .L1328b5
	movsxd rdx, eax
	movzx eax, byte ptr [r15]
	mov r8, qword ptr [rbp - 48]
	add rdx, r15
	jmp .L1328cd
.L1328b5:
	mov r8, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor eax, eax
	mov rdx, r8
.L1328cd:
	mov qword ptr [r12 + 200], rdx
	mov qword ptr [r12 + 192], r8
	cmp al, 71
	jne .L132d91
.L1328e5:
	cmp r8, rdx
	jae .L132907
	lea rdi, [r8 + 1]
	mov qword ptr [r12 + 192], rdi
	movzx eax, byte ptr [r8]
	cmp al, 73
	jne .L132d91
	jmp .L1329b1
.L132907:
	cmp dword ptr [r12 + 48], 0
	je .L132d91
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, r15
	call qword ptr [r12 + 16]
	mov edx, dword ptr [r12 + 192]
	mov rcx, qword ptr [r12 + 208]
	sub edx, ecx
	add dword ptr [r12 + 184], edx
	test eax, eax
	je .L132981
	movsxd rdx, eax
	movzx eax, byte ptr [r15]
	mov rdi, qword ptr [rbp - 48]
	add rdx, r15
	jmp .L132999
.L132953:
	mov r12, qword ptr [rbp - 72]
.L132957:
	mov rdi, r12
	call free
	movabs rax, GAME_FFF0AE08
	lea rcx, [rip + pointer_1bd4d0]
	mov qword ptr [rcx + rax], r13
.L132974:
	mov dword ptr [r14 + 12], 4
	jmp .L1346c4
.L132981:
	mov rdi, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor eax, eax
	mov rdx, rdi
.L132999:
	mov qword ptr [r12 + 200], rdx
	mov qword ptr [r12 + 192], rdi
	cmp al, 73
	jne .L132d91
.L1329b1:
	cmp rdi, rdx
	jae .L1329d2
	lea r8, [rdi + 1]
	mov qword ptr [r12 + 192], r8
	movzx eax, byte ptr [rdi]
	cmp al, 70
	jne .L132d91
	jmp .L132b08
.L1329d2:
	cmp dword ptr [r12 + 48], 0
	je .L132d91
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, r15
	call qword ptr [r12 + 16]
	mov edx, dword ptr [r12 + 192]
	mov rcx, qword ptr [r12 + 208]
	sub edx, ecx
	add dword ptr [r12 + 184], edx
	test eax, eax
	je .L132ad8
	movsxd rdx, eax
	movzx eax, byte ptr [r15]
	mov r8, qword ptr [rbp - 48]
	add rdx, r15
	jmp .L132af0
.L132a25:
	mov rcx, qword ptr [r12 + 208]
	mov rdx, qword ptr [r12 + 216]
	mov r15, qword ptr [rbp - 56]
	mov qword ptr [r12 + 192], rcx
	mov qword ptr [r12 + 200], rdx
	cmp eax, 124
	jne .L132848
	jmp .L1327dc
.L132a57:
	mov ebx, dword ptr [rbp - 328]
	mov eax, dword ptr [rbp - 304]
	mov esi, dword ptr [rbp - 332]
	add eax, ebx
	sub esi, eax
	jl .L132cbe
	mov ecx, dword ptr [rbp - 324]
	mov edi, dword ptr [rbp - 320]
	mov edx, dword ptr [rbp - 316]
	mov r9d, dword ptr [rbp - 312]
	mov r15d, dword ptr [rbp - 308]
	mov r13d, dword ptr [rbp - 336]
	mov dword ptr [rbp - 112], ecx
	mov dword ptr [rbp - 104], edi
	mov dword ptr [rbp - 144], edx
	cmp ebx, 12
	jne .L132c22
	cmp r13d, 23
	jg .L132cb2
	movsxd rcx, esi
	imul rdx, rcx, 1431655766
	mov rcx, rdx
	shr rdx, 32
	shr rcx, 63
	add edx, ecx
	mov rcx, rdx
	jmp .L132c31
.L132ad8:
	mov r8, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor eax, eax
	mov rdx, r8
.L132af0:
	mov qword ptr [r12 + 200], rdx
	mov qword ptr [r12 + 192], r8
	cmp al, 70
	jne .L132d91
.L132b08:
	cmp r8, rdx
	jae .L132b22
	lea rdi, [r8 + 1]
	mov qword ptr [r12 + 192], rdi
	movzx eax, byte ptr [r8]
	jmp .L132bae
.L132b22:
	cmp dword ptr [r12 + 48], 0
	je .L132d91
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, r15
	call qword ptr [r12 + 16]
	mov edx, dword ptr [r12 + 192]
	mov rcx, qword ptr [r12 + 208]
	sub edx, ecx
	add dword ptr [r12 + 184], edx
	test eax, eax
	je .L132b86
	movsxd rdx, eax
	movzx eax, byte ptr [r15]
	mov rdi, qword ptr [rbp - 48]
	add rdx, r15
	jmp .L132b9e
.L132b6e:
	xor edi, edi
	call malloc
	mov rbx, rax
	test rax, rax
	jne .L134906
	jmp .L132957
.L132b86:
	mov rdi, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor eax, eax
	mov rdx, rdi
.L132b9e:
	mov qword ptr [r12 + 200], rdx
	mov qword ptr [r12 + 192], rdi
.L132bae:
	cmp al, 56
	jne .L132d91
	cmp rdi, rdx
	jae .L132bcf
	lea r8, [rdi + 1]
	mov qword ptr [r12 + 192], r8
	movzx eax, byte ptr [rdi]
	jmp .L132d26
.L132bcf:
	cmp dword ptr [r12 + 48], 0
	je .L132d91
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, r15
	call qword ptr [r12 + 16]
	mov edx, dword ptr [r12 + 192]
	mov rcx, qword ptr [r12 + 208]
	sub edx, ecx
	add dword ptr [r12 + 184], edx
	test eax, eax
	je .L132cfe
	movsxd rdx, eax
	movzx eax, byte ptr [r15]
	mov r8, qword ptr [rbp - 48]
	add rdx, r15
	jmp .L132d16
.L132c22:
	cmp r13d, 15
	jg .L132cb2
	mov ecx, esi
	sar ecx, 2
.L132c31:
	test ecx, ecx
	je .L132cb2
	xor r10d, r10d
.L132c38:
	cmp r9d, 1
	mov eax, 4
	mov dword ptr [rbp - 80], r13d
	mov dword ptr [rbp - 156], r15d
	sbb eax, 0
.L132c4f:
	mov dword ptr [r12 + 8], eax
	mov r13d, dword ptr [r12]
	cmp r13d, 536870911
	ja .L132c8b
	mov r14d, dword ptr [r12 + 4]
	lea edi, [4*r13]
	test r14d, r14d
	js .L132c8b
	je .L134b01
	mov eax, 2147483647
	xor edx, edx
	div r14d
	cmp eax, edi
	jae .L134b01
.L132c8b:
	movabs rax, GAME_FFF0A07E
.L132c95:
	lea rcx, [rip + pointer_1bd4d0]
	movabs rdx, GAME_FFF0AE08
	add rax, rcx
	mov qword ptr [rcx + rdx], rax
	jmp .L1346c4
.L132cb2:
	add eax, 4294966271
	cmp eax, 4294966271
	ja .L132cd6
.L132cbe:
	movabs rax, GAME_FFF0A5F8
	jmp .L1346b6
.L132ccd:
	mov rbx, qword ptr [rbp - 56]
	jmp .L134906
.L132cd6:
	cmp esi, 1025
	jl .L134921
	movabs rax, GAME_FFF0A03D
	jmp .L1346b6
.L132cf1:
	mov r12, qword ptr [rbp - 72]
	mov rbx, qword ptr [rbp - 56]
	jmp .L134906
.L132cfe:
	mov r8, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor eax, eax
	mov rdx, r8
.L132d16:
	mov qword ptr [r12 + 200], rdx
	mov qword ptr [r12 + 192], r8
.L132d26:
	cmp al, 57
	je .L132d32
	movzx eax, al
	cmp eax, 55
	jne .L132d91
.L132d32:
	cmp r8, rdx
	jae .L132d4c
	lea rax, [r8 + 1]
	mov qword ptr [r12 + 192], rax
	movzx eax, byte ptr [r8]
	jmp .L13497a
.L132d4c:
	cmp dword ptr [r12 + 48], 0
	je .L132d91
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, r15
	call qword ptr [r12 + 16]
	mov edx, dword ptr [r12 + 192]
	mov rcx, qword ptr [r12 + 208]
	sub edx, ecx
	add dword ptr [r12 + 184], edx
	test eax, eax
	je .L134969
	movzx eax, byte ptr [r15]
	jmp .L13497a
.L132d91:
	mov qword ptr [r12 + 192], rcx
	mov rax, qword ptr [r12 + 216]
	mov qword ptr [r12 + 200], rax
.L132da9:
	mov edi, 1
	mov esi, 18568
	call calloc
	test rax, rax
	je .L1346ac
	mov rbx, rax
	mov qword ptr [rax], r12
	lea rax, [rip + stbi__idct_simd]
	lea r13, [rip + stbi__YCbCr_to_RGB_simd]
	lea r15, [rip + inside_137d10]
	mov rdi, rbx
	mov qword ptr [rbx + 18544], rax
	mov qword ptr [rbx + 18552], r13
	mov qword ptr [rbx + 18560], r15
	mov dword ptr [rbx + 18508], 4294967295
	mov byte ptr [rbx + 18472], -1
	call stbi__get_marker
	vmovdqu xmm0, xmmword ptr [r12 + 208]
	mov rdi, rbx
	mov r14d, eax
	vmovdqu xmmword ptr [r12 + 192], xmm0
	call free
	cmp r14b, -40
	movabs r14, GAME_FFF0AE08
	jne .L1346ac
	mov edi, 1
	mov esi, 18568
	call calloc
	test rax, rax
	je .L134a3a
	lea rcx, [rip + stbi__idct_simd]
	mov rdi, rax
	xor esi, esi
	mov qword ptr [rax], r12
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rax + 18544], rcx
	mov qword ptr [rax + 18552], r13
	mov qword ptr [rax + 18560], r15
	mov dword ptr [r12 + 8], 0
	xor r15d, r15d
	call stbi__jpeg_info_raw
	mov r9, qword ptr [rbp - 48]
	test eax, eax
	je .L134a6d
	mov rdi, r9
	call stbi__get_marker
	lea r8, [rip + pointer_1bd4d0]
	movabs rsi, GAME_FFF0A2DF
	movabs rdi, GAME_FFF09E8C
	mov r9, qword ptr [rbp - 48]
	movabs rdx, GAME_FFF0A214
	add rsi, r8
	add rdi, r8
	add rdx, r8
	mov qword ptr [rbp - 104], rsi
	movabs rsi, GAME_FFF0A6D7
	mov qword ptr [rbp - 152], rdi
	movabs rdi, GAME_FFF0A048
	mov qword ptr [rbp - 80], rdx
	add rsi, r8
	add rdi, r8
	mov qword ptr [rbp - 200], rsi
	movabs rsi, GAME_FFF0ABA0
	mov qword ptr [rbp - 144], rdi
	movabs rdi, GAME_FFF0A553
	lea rdx, [r9 + 6728]
	lea rcx, [r9 + 8]
	add rsi, r8
	add rdi, r8
	mov qword ptr [rbp - 64], rdx
	lea rdx, [r9 + 8376]
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 88], rsi
	movabs rsi, GAME_FFF0ABF0
	mov qword ptr [rbp - 120], rdi
	movabs rdi, GAME_FFF0A6F0
	mov qword ptr [rbp - 208], rdx
	add rsi, r8
	add rdi, r8
	mov qword ptr [rbp - 272], rsi
	movabs rsi, GAME_FFF0A57B
	mov qword ptr [rbp - 112], rdi
	movabs rdi, GAME_FFF0A208
	add rsi, r8
	add rdi, r8
	mov qword ptr [rbp - 168], rsi
	lea rsi, [r9 + 18080]
	mov qword ptr [rbp - 128], rdi
	mov qword ptr [rbp - 56], rsi
.L132fa3:
	cmp al, -38
	je .L13300e
	movzx esi, al
	cmp esi, 220
	je .L132fd3
	cmp esi, 217
	je .L134705
	mov rdi, r9
	call stbi__process_marker
	mov r9, qword ptr [rbp - 48]
	test eax, eax
	jne .L133000
	jmp .L134a6d
.L132fd3:
	mov rdi, qword ptr [r9]
	mov r14, r9
	call stbi__get16be
	mov rdi, qword ptr [r14]
	mov ebx, eax
	call stbi__get16be
	cmp ebx, 4
	jne .L1348ca
	mov rcx, qword ptr [r14]
	mov r9, r14
	cmp eax, dword ptr [rcx + 4]
	jne .L1348e0
.L133000:
	mov rdi, r9
	call stbi__get_marker
	mov r9, qword ptr [rbp - 48]
	jmp .L132fa3
.L13300e:
	mov rdi, qword ptr [r9]
	call stbi__get16be
	mov r9, qword ptr [rbp - 48]
	mov ebx, eax
	mov r15, qword ptr [r9]
	mov rax, qword ptr [r15 + 192]
	cmp rax, qword ptr [r15 + 200]
	jae .L133049
	lea rcx, [rax + 1]
	movabs rdx, GAME_FFF0AE08
	mov qword ptr [r15 + 192], rcx
	movzx eax, byte ptr [rax]
	jmp .L1330bf
.L133049:
	cmp dword ptr [r15 + 48], 0
	je .L134a49
	mov rdi, qword ptr [r15 + 40]
	mov edx, dword ptr [r15 + 52]
	lea r14, [r15 + 56]
	mov rsi, r14
	call qword ptr [r15 + 16]
	mov ecx, dword ptr [r15 + 192]
	sub ecx, dword ptr [r15 + 208]
	add dword ptr [r15 + 184], ecx
	test eax, eax
	je .L13308c
	movsxd rcx, eax
	movzx eax, byte ptr [r14]
	add rcx, r14
	jmp .L13309f
.L13308c:
	mov dword ptr [r15 + 48], 0
	lea rcx, [r15 + 57]
	mov byte ptr [r15 + 56], 0
	xor eax, eax
.L13309f:
	mov r9, qword ptr [rbp - 48]
	mov qword ptr [r15 + 200], rcx
	lea rcx, [r15 + 57]
	movabs rdx, GAME_FFF0AE08
	mov qword ptr [r15 + 192], rcx
.L1330bf:
	movzx eax, al
	lea ecx, [rax - 5]
	mov dword ptr [r9 + 18516], eax
	cmp cl, -4
	jb .L134a5e
	mov r14, qword ptr [r9]
	cmp dword ptr [r14 + 8], eax
	jl .L134a5e
	lea eax, [rax + rax + 6]
	cmp ebx, eax
	jne .L1348f6
	xor r15d, r15d
.L1330f1:
	mov rax, qword ptr [r14 + 192]
	mov rcx, qword ptr [r14 + 200]
	cmp rax, rcx
	jae .L133132
	lea rdx, [rax + 1]
	mov qword ptr [r14 + 192], rdx
	movzx r12d, byte ptr [rax]
	mov rax, rdx
	cmp rax, rcx
	jae .L1331be
.L13311f:
	lea rcx, [rax + 1]
	mov qword ptr [r14 + 192], rcx
	movzx eax, byte ptr [rax]
	jmp .L13322c
.L133132:
	cmp dword ptr [r14 + 48], 0
	je .L133170
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea rbx, [r14 + 56]
	mov rsi, rbx
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L13317a
	movzx r12d, byte ptr [rbx]
	cdqe
	add rax, rbx
	jmp .L13318e
.L133170:
	xor r12d, r12d
	cmp rax, rcx
	jb .L13311f
	jmp .L1331be
.L13317a:
	mov dword ptr [r14 + 48], 0
	lea rax, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor r12d, r12d
.L13318e:
	mov r9, qword ptr [rbp - 48]
	mov qword ptr [r14 + 200], rax
	lea rax, [r14 + 57]
	mov qword ptr [r14 + 192], rax
	mov r14, qword ptr [r9]
	mov rax, qword ptr [r14 + 192]
	mov rcx, qword ptr [r14 + 200]
	cmp rax, rcx
	jb .L13311f
.L1331be:
	cmp dword ptr [r14 + 48], 0
	je .L1331fc
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea rbx, [r14 + 56]
	mov rsi, rbx
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L133200
	movsxd rcx, eax
	movzx eax, byte ptr [rbx]
	add rcx, rbx
	jmp .L133213
.L1331fc:
	xor eax, eax
	jmp .L13322c
.L133200:
	mov dword ptr [r14 + 48], 0
	lea rcx, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor eax, eax
.L133213:
	mov r9, qword ptr [rbp - 48]
	mov qword ptr [r14 + 200], rcx
	lea rcx, [r14 + 57]
	mov qword ptr [r14 + 192], rcx
	mov r14, qword ptr [r9]
.L13322c:
	mov edx, dword ptr [r14 + 8]
	test edx, edx
	jle .L133255
	mov rdi, qword ptr [rbp - 56]
	movzx esi, r12b
	xor ecx, ecx
	.byte 0x66,0x90
.L133240:
	cmp dword ptr [rdi], esi
	je .L133257
	inc rcx
	add rdi, 96
	cmp rdx, rcx
	jne .L133240
	jmp .L134a6d
.L133255:
	xor ecx, ecx
.L133257:
	cmp ecx, edx
	je .L134a6d
	mov edx, ecx
	movzx eax, al
	mov esi, eax
	lea rdx, [rdx + 2*rdx]
	shr esi, 4
	shl rdx, 5
	mov dword ptr [r9 + rdx + 18096], esi
	cmp al, 63
	ja .L1346dc
	and eax, 15
	mov dword ptr [r9 + rdx + 18100], eax
	cmp eax, 3
	ja .L1346ef
	mov dword ptr [r9 + 4*r15 + 18520], ecx
	inc r15
	movsxd rax, dword ptr [r9 + 18516]
	cmp r15, rax
	jl .L1330f1
	mov rax, qword ptr [r14 + 192]
	mov rcx, qword ptr [r14 + 200]
	cmp rax, rcx
	jae .L1332d6
	lea rsi, [rax + 1]
	mov qword ptr [r14 + 192], rsi
	movzx edx, byte ptr [rax]
	mov rax, rsi
	jmp .L133351
.L1332d6:
	cmp dword ptr [r14 + 48], 0
	je .L133313
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea rbx, [r14 + 56]
	mov rsi, rbx
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L133317
	movzx edx, byte ptr [rbx]
	cdqe
	add rax, rbx
	jmp .L13332a
.L133313:
	xor edx, edx
	jmp .L133351
.L133317:
	mov dword ptr [r14 + 48], 0
	lea rax, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor edx, edx
.L13332a:
	mov r9, qword ptr [rbp - 48]
	mov qword ptr [r14 + 200], rax
	lea rax, [r14 + 57]
	mov qword ptr [r14 + 192], rax
	mov r14, qword ptr [r9]
	mov rax, qword ptr [r14 + 192]
	mov rcx, qword ptr [r14 + 200]
.L133351:
	movzx edx, dl
	mov dword ptr [r9 + 18484], edx
	cmp rax, rcx
	jae .L133373
	lea rsi, [rax + 1]
	mov qword ptr [r14 + 192], rsi
	movzx edx, byte ptr [rax]
	mov rax, rsi
	jmp .L1333ee
.L133373:
	cmp dword ptr [r14 + 48], 0
	je .L1333b0
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea rbx, [r14 + 56]
	mov rsi, rbx
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L1333b4
	movzx edx, byte ptr [rbx]
	cdqe
	add rax, rbx
	jmp .L1333c7
.L1333b0:
	xor edx, edx
	jmp .L1333ee
.L1333b4:
	mov dword ptr [r14 + 48], 0
	lea rax, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor edx, edx
.L1333c7:
	mov r9, qword ptr [rbp - 48]
	mov qword ptr [r14 + 200], rax
	lea rax, [r14 + 57]
	mov qword ptr [r14 + 192], rax
	mov r14, qword ptr [r9]
	mov rax, qword ptr [r14 + 192]
	mov rcx, qword ptr [r14 + 200]
.L1333ee:
	movzx edx, dl
	mov dword ptr [r9 + 18488], edx
	cmp rax, rcx
	jae .L13340d
	lea rcx, [rax + 1]
	mov qword ptr [r14 + 192], rcx
	movzx eax, byte ptr [rax]
	jmp .L133478
.L13340d:
	cmp dword ptr [r14 + 48], 0
	je .L13344b
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea rbx, [r14 + 56]
	mov rsi, rbx
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L13344f
	movsxd rcx, eax
	movzx eax, byte ptr [rbx]
	add rcx, rbx
	jmp .L133462
.L13344b:
	xor eax, eax
	jmp .L133478
.L13344f:
	mov dword ptr [r14 + 48], 0
	lea rcx, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor eax, eax
.L133462:
	mov r9, qword ptr [rbp - 48]
	mov qword ptr [r14 + 200], rcx
	lea rcx, [r14 + 57]
	mov qword ptr [r14 + 192], rcx
.L133478:
	movzx edx, al
	mov ecx, edx
	and edx, 15
	shr ecx, 4
	mov dword ptr [r9 + 18492], ecx
	mov dword ptr [r9 + 18496], edx
	mov ecx, dword ptr [r9 + 18480]
	mov esi, dword ptr [r9 + 18484]
	test ecx, ecx
	je .L1334d6
	cmp esi, 63
	jg .L1350c1
	mov edi, dword ptr [r9 + 18488]
	cmp edi, 63
	jg .L1350c1
	cmp esi, edi
	jg .L1350c1
	cmp al, -33
	ja .L1350c1
	cmp edx, 13
	jbe .L1334f9
	jmp .L1350c1
.L1334d6:
	test esi, esi
	jne .L1350c1
	cmp al, 15
	ja .L1350c1
	test edx, edx
	jne .L1350c1
	mov dword ptr [r9 + 18488], 63
.L1334f9:
	mov eax, dword ptr [r9 + 18536]
	mov edx, dword ptr [r9 + 18516]
	mov esi, 2147483647
	mov qword ptr [r9 + 18464], 0
	mov dword ptr [r9 + 18476], 0
	mov dword ptr [r9 + 18392], 0
	mov dword ptr [r9 + 18296], 0
	mov dword ptr [r9 + 18200], 0
	mov dword ptr [r9 + 18104], 0
	mov byte ptr [r9 + 18472], -1
	test eax, eax
	cmove eax, esi
	mov dword ptr [r9 + 18540], eax
	mov dword ptr [r9 + 18500], 0
	test ecx, ecx
	je .L1335de
	cmp edx, 1
	jne .L13365f
	movsxd rax, dword ptr [r9 + 18520]
	mov qword ptr [rbp - 360], rax
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov ecx, dword ptr [r9 + rax + 18112]
	add ecx, 7
	sar ecx, 3
	mov dword ptr [rbp - 220], ecx
	test ecx, ecx
	jle .L1344c0
	mov ecx, dword ptr [r9 + rax + 18108]
	lea rax, [r9 + rax + 18160]
	mov dword ptr [rbp - 264], 0
	mov qword ptr [rbp - 368], rax
	add ecx, 7
	sar ecx, 3
	mov dword ptr [rbp - 176], ecx
	jmp .L133860
.L1335de:
	cmp edx, 1
	jne .L1340cd
	movsxd rax, dword ptr [r9 + 18520]
	mov ecx, 1
	mov qword ptr [rbp - 96], rax
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov edx, dword ptr [r9 + rax + 18112]
	add edx, 7
	sar edx, 3
	mov dword ptr [rbp - 240], edx
	test edx, edx
	jle .L1344b8
	mov ecx, dword ptr [r9 + rax + 18108]
	lea r15, [r9 + rax + 18100]
	xor ebx, ebx
	lea rsi, [rbp - 4480]
	mov dword ptr [rbp - 136], 0
	add ecx, 7
	sar ecx, 3
	lea rax, [8*rcx]
	mov qword ptr [rbp - 176], rcx
	mov qword ptr [rbp - 184], rax
	jmp .L13435c
.L13365f:
	mov edx, dword ptr [r9 + 18068]
	test edx, edx
	jle .L1344c0
	mov ecx, dword ptr [r9 + 18064]
	mov dword ptr [rbp - 96], 0
.L13367c:
	test ecx, ecx
	jle .L133831
	xor r15d, r15d
.L133687:
	mov edx, dword ptr [r9 + 18516]
	test edx, edx
	jle .L133769
	xor esi, esi
.L133698:
	movsxd rbx, dword ptr [r9 + 4*rsi + 18520]
	lea rax, [rbx + 2*rbx]
	shl rax, 5
	mov ecx, dword ptr [r9 + rax + 18088]
	test ecx, ecx
	jle .L133753
	lea r12, [r9 + rax + 18088]
	mov eax, dword ptr [r9 + rax + 18084]
	xor r14d, r14d
	mov qword ptr [rbp - 184], rsi
	jmp .L1336e0
.L1336d4:
	mov ecx, dword ptr [r12]
.L1336d8:
	inc r14d
	cmp r14d, ecx
	jge .L133745
.L1336e0:
	test eax, eax
	jle .L1336d8
	xor r13d, r13d
.L1336e7:
	mov ecx, dword ptr [r12]
	imul ecx, dword ptr [rbp - 96]
	imul eax, r15d
	movsxd rdx, dword ptr [r12 + 8]
	mov rdi, r9
	add eax, r13d
	add ecx, r14d
	imul ecx, dword ptr [r12 + 80]
	add eax, ecx
	mov ecx, ebx
	shl eax, 6
	movsxd rsi, eax
	imul rax, rdx, 1680
	add rsi, rsi
	add rsi, qword ptr [r12 + 72]
	lea rdx, [r9 + rax + 8]
	call stbi__jpeg_decode_block_prog_dc
	mov r9, qword ptr [rbp - 48]
	test eax, eax
	je .L134a6d
	mov eax, dword ptr [r12 - 4]
	inc r13d
	cmp r13d, eax
	jl .L1336e7
	jmp .L1336d4
.L133745:
	mov edx, dword ptr [r9 + 18516]
	mov rsi, qword ptr [rbp - 184]
.L133753:
	inc rsi
	movsxd rax, edx
	cmp rsi, rax
	jl .L133698
	mov eax, dword ptr [r9 + 18540]
.L133769:
	lea ecx, [rax - 1]
	mov dword ptr [r9 + 18540], ecx
	cmp eax, 1
	mov eax, ecx
	jg .L133817
	cmp dword ptr [r9 + 18468], 23
	jg .L133794
	mov rdi, r9
	call stbi__grow_buffer_unsafe
	mov r9, qword ptr [rbp - 48]
.L133794:
	movzx eax, byte ptr [r9 + 18472]
	mov ecx, eax
	and cl, -8
	cmp cl, -48
	jne .L1344c8
	mov qword ptr [r9 + 18464], 0
	mov dword ptr [r9 + 18476], 0
	mov dword ptr [r9 + 18392], 0
	mov dword ptr [r9 + 18296], 0
	mov dword ptr [r9 + 18200], 0
	mov dword ptr [r9 + 18104], 0
	mov byte ptr [r9 + 18472], -1
	mov ecx, 2147483647
	mov eax, dword ptr [r9 + 18536]
	test eax, eax
	cmove eax, ecx
	mov dword ptr [r9 + 18540], eax
	mov dword ptr [r9 + 18500], 0
.L133817:
	mov ecx, dword ptr [r9 + 18064]
	inc r15d
	cmp r15d, ecx
	jl .L133687
	mov edx, dword ptr [r9 + 18068]
.L133831:
	mov esi, dword ptr [rbp - 96]
	inc esi
	mov dword ptr [rbp - 96], esi
	cmp esi, edx
	jl .L13367c
	jmp .L1344c0
.L133846:
	mov eax, dword ptr [rbp - 264]
	inc eax
	mov dword ptr [rbp - 264], eax
	cmp eax, dword ptr [rbp - 220]
	je .L1344c0
.L133860:
	cmp dword ptr [rbp - 176], 0
	jle .L133846
	mov dword ptr [rbp - 184], 0
	jmp .L133915
.L133878:
	movzx eax, byte ptr [r9 + 18472]
	mov ecx, eax
	and cl, -8
	cmp cl, -48
	jne .L1344c8
	mov qword ptr [r9 + 18464], 0
	mov dword ptr [r9 + 18476], 0
	mov dword ptr [r9 + 18392], 0
	mov dword ptr [r9 + 18296], 0
	mov dword ptr [r9 + 18200], 0
	mov dword ptr [r9 + 18104], 0
	mov byte ptr [r9 + 18472], -1
	mov ecx, 2147483647
	mov eax, dword ptr [r9 + 18536]
	test eax, eax
	cmove eax, ecx
	mov dword ptr [r9 + 18540], eax
	mov dword ptr [r9 + 18500], 0
.L1338fb:
	mov eax, dword ptr [rbp - 184]
	inc eax
	mov dword ptr [rbp - 184], eax
	cmp eax, dword ptr [rbp - 176]
	je .L133846
.L133915:
	cmp dword ptr [r9 + 18476], 0
	je .L133954
.L13391f:
	mov eax, dword ptr [r9 + 18540]
	lea ecx, [rax - 1]
	mov dword ptr [r9 + 18540], ecx
	cmp eax, 1
	jg .L1338fb
	cmp dword ptr [r9 + 18468], 23
	jg .L133878
	mov rdi, r9
	call stbi__grow_buffer_unsafe
	mov r9, qword ptr [rbp - 48]
	jmp .L133878
.L133954:
	mov rcx, qword ptr [rbp - 368]
	movsxd r14, dword ptr [r9 + 18484]
	mov eax, dword ptr [rcx + 8]
	imul eax, dword ptr [rbp - 264]
	add eax, dword ptr [rbp - 184]
	shl eax, 6
	movsxd r10, eax
	add r10, r10
	add r10, qword ptr [rcx]
	test r14, r14
	je .L133a84
	movsxd rax, dword ptr [rcx - 60]
	mov ebx, dword ptr [r9 + 18496]
	mov edx, dword ptr [r9 + 18500]
	mov qword ptr [rbp - 96], r10
	imul r13, rax, 1680
	cmp dword ptr [r9 + 18492], 0
	lea rcx, [r9 + r13 + 6728]
	mov qword ptr [rbp - 240], rcx
	je .L133ab7
	test edx, edx
	je .L133acd
	dec edx
	mov dword ptr [r9 + 18500], edx
	cmp r14d, dword ptr [r9 + 18488]
	jg .L13391f
	mov eax, 65536
	mov rcx, qword ptr [rbp - 112]
	shlx ebx, eax, ebx
	sar ebx, 16
	mov r15d, ebx
	lea r12, [rcx + r14]
	neg r15d
	dec r14
	jmp .L133a15
.L1339ff:
	movsxd rax, dword ptr [r9 + 18488]
	inc r14
	inc r12
	cmp r14, rax
	jge .L13391f
.L133a15:
	movzx r13d, byte ptr [r12]
	cmp word ptr [r10 + 2*r13], 0
	je .L1339ff
	mov eax, dword ptr [r9 + 18468]
	test eax, eax
	jg .L133a48
	mov rdi, r9
	call stbi__grow_buffer_unsafe
	mov r9, qword ptr [rbp - 48]
	mov r10, qword ptr [rbp - 96]
	mov eax, dword ptr [r9 + 18468]
	test eax, eax
	jle .L1339ff
.L133a48:
	mov ecx, dword ptr [r9 + 18464]
	dec eax
	lea edx, [rcx + rcx]
	mov dword ptr [r9 + 18464], edx
	mov dword ptr [r9 + 18468], eax
	test ecx, ecx
	jns .L1339ff
	movsx eax, word ptr [r10 + 2*r13]
	test ebx, eax
	jne .L1339ff
	test ax, ax
	mov ecx, r15d
	cmovg ecx, ebx
	add ecx, eax
	mov word ptr [r10 + 2*r13], cx
	jmp .L1339ff
.L133a84:
	movsxd rax, dword ptr [rcx - 64]
	mov rdi, r9
	mov rsi, r10
	mov rcx, qword ptr [rbp - 360]
	imul rax, rax, 1680
	lea rdx, [r9 + rax + 8]
	call stbi__jpeg_decode_block_prog_dc
	mov r9, qword ptr [rbp - 48]
	test eax, eax
	jne .L13391f
	jmp .L134a6d
.L133ab7:
	test edx, edx
	je .L133de8
.L133abf:
	dec edx
	mov dword ptr [r9 + 18500], edx
	jmp .L13391f
.L133acd:
	mov eax, 65536
	mov rcx, qword ptr [rbp - 208]
	mov qword ptr [rbp - 288], r13
	shlx eax, eax, ebx
	sar eax, 16
	mov dword ptr [rbp - 136], eax
	neg eax
	mov dword ptr [rbp - 252], eax
	mov eax, dword ptr [r9 + 18468]
	lea r15, [rcx + r13]
	mov qword ptr [rbp - 248], r15
	jmp .L133b2f
.L133b0a:
	mov edx, dword ptr [rbp - 232]
	inc r14d
	mov word ptr [r10 + 2*r13], dx
.L133b18:
	mov r13, qword ptr [rbp - 288]
	mov r15, qword ptr [rbp - 248]
	cmp r14d, ecx
	jg .L13391f
.L133b2f:
	cmp eax, 15
	jg .L133b44
	mov rdi, r9
	call stbi__grow_buffer_unsafe
	mov r10, qword ptr [rbp - 96]
	mov r9, qword ptr [rbp - 48]
.L133b44:
	mov ecx, dword ptr [r9 + 18464]
	mov rdx, qword ptr [rbp - 240]
	mov eax, ecx
	shr eax, 23
	movzx edx, byte ptr [rdx + rax]
	cmp rdx, 255
	je .L133b94
	lea rax, [r9 + r13]
	movzx esi, byte ptr [rdx + rax + 8008]
	mov eax, dword ptr [r9 + 18468]
	sub eax, esi
	jl .L135b74
	shlx ecx, ecx, esi
	mov dword ptr [r9 + 18464], ecx
	mov dword ptr [r9 + 18468], eax
	jmp .L133c02
.L133b94:
	mov eax, ecx
	xor edx, edx
	shr eax, 16
.L133b9b:
	mov rsi, rdx
	inc rdx
	cmp eax, dword ptr [r15 + 4*rsi - 68]
	jae .L133b9b
	mov eax, dword ptr [r9 + 18468]
	cmp edx, 8
	je .L135b6a
	lea rsi, [rdx + 9]
	cmp eax, esi
	jl .L135b74
	mov r8, qword ptr [rbp - 88]
	mov dil, 23
	sub dil, dl
	shrx edi, ecx, edi
	and edi, dword ptr [r8 + 4*rdx + 36]
	add edi, dword ptr [r15 + 4*rdx]
	cmp edi, 255
	ja .L135b74
	sub eax, edx
	shlx ecx, ecx, esi
	mov edx, edi
	add eax, -9
	mov dword ptr [r9 + 18468], eax
	mov dword ptr [r9 + 18464], ecx
.L133c02:
	lea rsi, [r9 + r13]
	movzx edx, byte ptr [rdx + rsi + 7752]
	mov ebx, edx
	mov esi, edx
	and esi, 15
	shr ebx, 4
	cmp esi, 1
	je .L133cc6
	test esi, esi
	jne .L135b74
	mov r12d, 15
	mov dword ptr [rbp - 232], 0
	cmp dl, -17
	ja .L133d1b
	mov ecx, 4294967295
	mov r12d, 64
	shlx ecx, ecx, ebx
	not ecx
	mov dword ptr [r9 + 18500], ecx
	cmp dl, 16
	jb .L133d1b
	cmp eax, ebx
	jge .L133c7f
	mov rdi, r9
	call stbi__grow_buffer_unsafe
	mov r9, qword ptr [rbp - 48]
	mov r10, qword ptr [rbp - 96]
	mov eax, dword ptr [r9 + 18468]
.L133c7f:
	mov edx, eax
	mov esi, 0
	mov dword ptr [rbp - 232], 0
	sub edx, ebx
	jl .L133cbd
	mov rax, qword ptr [rbp - 88]
	mov esi, dword ptr [r9 + 18464]
	mov ecx, ebx
	mov eax, dword ptr [rax + 4*rbx]
	rol esi, cl
	andn ecx, eax, esi
	and esi, eax
	mov eax, edx
	mov dword ptr [r9 + 18464], ecx
	mov dword ptr [r9 + 18468], edx
.L133cbd:
	add dword ptr [r9 + 18500], esi
	jmp .L133d1b
.L133cc6:
	test eax, eax
	jg .L133cf0
	mov rdi, r9
	call stbi__grow_buffer_unsafe
	mov r9, qword ptr [rbp - 48]
	mov eax, dword ptr [r9 + 18468]
	test eax, eax
	jle .L133dd6
	mov ecx, dword ptr [r9 + 18464]
	mov r10, qword ptr [rbp - 96]
.L133cf0:
	dec eax
	test ecx, ecx
	lea edx, [rcx + rcx]
	mov ecx, dword ptr [rbp - 252]
	mov r12d, ebx
	cmovs ecx, dword ptr [rbp - 136]
	mov dword ptr [r9 + 18464], edx
	mov dword ptr [r9 + 18468], eax
.L133d15:
	mov dword ptr [rbp - 232], ecx
.L133d1b:
	mov ecx, dword ptr [r9 + 18488]
	cmp r14d, ecx
	jg .L133b18
	mov rdx, qword ptr [rbp - 112]
	movsxd rbx, r14d
	lea r15, [rdx + rbx]
	dec rbx
	jmp .L133d5f
.L133d3b:
	sub ecx, dword ptr [rbp - 136]
.L133d41:
	mov word ptr [r10 + 2*r13], cx
.L133d46:
	movsxd rcx, dword ptr [r9 + 18488]
	inc rbx
	inc r15
	inc r14d
	cmp rbx, rcx
	jge .L133b18
.L133d5f:
	movzx r13d, byte ptr [r15]
	cmp word ptr [r10 + 2*r13], 0
	je .L133dc5
	test eax, eax
	jg .L133d8a
	mov rdi, r9
	call stbi__grow_buffer_unsafe
	mov r9, qword ptr [rbp - 48]
	mov r10, qword ptr [rbp - 96]
	mov eax, dword ptr [r9 + 18468]
	test eax, eax
	jle .L133d46
.L133d8a:
	mov ecx, dword ptr [r9 + 18464]
	dec eax
	lea edx, [rcx + rcx]
	mov dword ptr [r9 + 18464], edx
	mov dword ptr [r9 + 18468], eax
	test ecx, ecx
	jns .L133d46
	movsx ecx, word ptr [r10 + 2*r13]
	test dword ptr [rbp - 136], ecx
	jne .L133d46
	test cx, cx
	jle .L133d3b
	add ecx, dword ptr [rbp - 136]
	jmp .L133d41
.L133dc5:
	test r12d, r12d
	je .L133b0a
	dec r12d
	jmp .L133d46
.L133dd6:
	mov ecx, dword ptr [rbp - 252]
	mov r10, qword ptr [rbp - 96]
	mov r12d, ebx
	jmp .L133d15
.L133de8:
	shl rax, 10
	mov rcx, qword ptr [rbp - 208]
	mov dword ptr [rbp - 136], ebx
	lea r12, [r9 + rax + 13960]
	mov eax, dword ptr [r9 + 18468]
	mov qword ptr [rbp - 232], r12
	lea r15, [rcx + r13]
	jmp .L133e44
.L133e15:
	and edx, eax
	mov eax, esi
	add edx, ecx
.L133e1b:
	mov ebx, dword ptr [rbp - 136]
	lea r14d, [r8 + r14 + 1]
	shlx ecx, edx, ebx
	mov word ptr [r10 + 2*r12], cx
	mov r12, qword ptr [rbp - 232]
.L133e37:
	cmp r14d, dword ptr [r9 + 18488]
	jg .L13391f
.L133e44:
	cmp eax, 15
	jg .L133e59
	mov rdi, r9
	call stbi__grow_buffer_unsafe
	mov r10, qword ptr [rbp - 96]
	mov r9, qword ptr [rbp - 48]
.L133e59:
	mov ecx, dword ptr [r9 + 18464]
	mov eax, ecx
	shr eax, 23
	movsx edx, word ptr [r12 + 2*rax]
	test edx, edx
	je .L133ec5
	mov eax, dword ptr [r9 + 18468]
	mov esi, edx
	and esi, 15
	sub eax, esi
	jl .L135b74
	mov edi, 1028
	shlx ecx, ecx, esi
	mov rsi, qword ptr [rbp - 112]
	bextr edi, edx, edi
	mov dword ptr [r9 + 18464], ecx
	shr edx, 8
	mov dword ptr [r9 + 18468], eax
	lea r8d, [rdi + r14]
	shlx edx, edx, ebx
	lea r14d, [rdi + r14 + 1]
	movsxd rcx, r8d
	movzx ecx, byte ptr [rcx + rsi]
	mov word ptr [r10 + 2*rcx], dx
	jmp .L133e37
.L133ec5:
	cmp dword ptr [r9 + 18468], 15
	jg .L133eeb
	mov rdi, r9
	call stbi__grow_buffer_unsafe
	mov r9, qword ptr [rbp - 48]
	mov r10, qword ptr [rbp - 96]
	mov ecx, dword ptr [r9 + 18464]
	mov eax, ecx
	shr eax, 23
.L133eeb:
	mov rdx, qword ptr [rbp - 240]
	movzx edx, byte ptr [rdx + rax]
	cmp rdx, 255
	je .L133f2f
	lea rax, [r9 + r13]
	movzx esi, byte ptr [rdx + rax + 8008]
	mov eax, dword ptr [r9 + 18468]
	sub eax, esi
	jl .L135b74
	shlx ecx, ecx, esi
	mov dword ptr [r9 + 18464], ecx
	mov dword ptr [r9 + 18468], eax
	jmp .L133f9d
.L133f2f:
	mov eax, ecx
	xor edx, edx
	shr eax, 16
.L133f36:
	mov rsi, rdx
	inc rdx
	cmp eax, dword ptr [r15 + 4*rsi - 68]
	jae .L133f36
	mov eax, dword ptr [r9 + 18468]
	cmp edx, 8
	je .L135b6a
	lea rsi, [rdx + 9]
	cmp eax, esi
	jl .L135b74
	mov r8, qword ptr [rbp - 88]
	mov dil, 23
	sub dil, dl
	shrx edi, ecx, edi
	and edi, dword ptr [r8 + 4*rdx + 36]
	add edi, dword ptr [r15 + 4*rdx]
	cmp edi, 255
	ja .L135b74
	sub eax, edx
	shlx ecx, ecx, esi
	mov edx, edi
	add eax, -9
	mov dword ptr [r9 + 18468], eax
	mov dword ptr [r9 + 18464], ecx
.L133f9d:
	lea rcx, [r9 + r13]
	movzx ecx, byte ptr [rdx + rcx + 7752]
	mov ebx, ecx
	mov r8d, ecx
	and ebx, 15
	shr r8d, 4
	test ebx, ebx
	je .L134042
	mov rdx, qword ptr [rbp - 112]
	lea ecx, [r8 + r14]
	movsxd rcx, ecx
	movzx r12d, byte ptr [rcx + rdx]
	cmp eax, ebx
	jge .L133ff6
	mov rdi, r9
	mov qword ptr [rbp - 248], r8
	call stbi__grow_buffer_unsafe
	mov r9, qword ptr [rbp - 48]
	mov r8, qword ptr [rbp - 248]
	mov r10, qword ptr [rbp - 96]
	mov eax, dword ptr [r9 + 18468]
.L133ff6:
	mov esi, eax
	xor edx, edx
	sub esi, ebx
	jl .L133e1b
	mov rax, qword ptr [rbp - 88]
	mov edi, dword ptr [r9 + 18464]
	mov ecx, ebx
	mov eax, dword ptr [rax + 4*rbx]
	mov edx, edi
	rol edx, cl
	andn ecx, eax, edx
	mov dword ptr [r9 + 18464], ecx
	xor ecx, ecx
	mov dword ptr [r9 + 18468], esi
	test edi, edi
	js .L133e15
	mov rcx, qword ptr [rbp - 272]
	mov ecx, dword ptr [rcx + 4*rbx]
	jmp .L133e15
.L134042:
	cmp cl, -17
	jbe .L134056
	mov ebx, dword ptr [rbp - 136]
	add r14d, 16
	jmp .L133e37
.L134056:
	mov edx, 1
	shlx edx, edx, r8d
	mov dword ptr [r9 + 18500], edx
	cmp cl, 16
	jb .L133abf
	mov r14, r8
	cmp eax, r14d
	jge .L13408a
	mov rbx, qword ptr [rbp - 48]
	mov rdi, rbx
	call stbi__grow_buffer_unsafe
	mov eax, dword ptr [rbx + 18468]
.L13408a:
	xor edx, edx
	sub eax, r14d
	jl .L1340bd
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r14
	mov ecx, esi
	mov edx, dword ptr [rdi + 18464]
	rol edx, cl
	mov rcx, qword ptr [rbp - 88]
	mov ecx, dword ptr [rcx + 4*r14]
	andn esi, ecx, edx
	and edx, ecx
	mov dword ptr [rdi + 18464], esi
	mov dword ptr [rdi + 18468], eax
.L1340bd:
	mov r9, qword ptr [rbp - 48]
	add edx, dword ptr [r9 + 18500]
	jmp .L133abf
.L1340cd:
	mov edx, dword ptr [r9 + 18068]
	mov ecx, 1
	test edx, edx
	jle .L1344b8
	mov ecx, dword ptr [r9 + 18064]
	mov dword ptr [rbp - 136], 0
.L1340f2:
	test ecx, ecx
	jle .L134323
	mov dword ptr [rbp - 176], 0
.L134104:
	mov ecx, dword ptr [r9 + 18516]
	test ecx, ecx
	jle .L134255
	xor esi, esi
.L134115:
	movsxd rax, dword ptr [r9 + 4*rsi + 18520]
	lea rdx, [rax + 2*rax]
	mov qword ptr [rbp - 184], rax
	shl rdx, 5
	mov eax, dword ptr [r9 + rdx + 18088]
	test eax, eax
	jle .L13423f
	mov r15d, dword ptr [r9 + rdx + 18084]
	lea rbx, [r9 + rdx + 18088]
	mov qword ptr [rbp - 240], rsi
	mov dword ptr [rbp - 96], 0
	jmp .L13416e
.L13415c:
	mov eax, dword ptr [rbx]
.L13415e:
	mov ecx, dword ptr [rbp - 96]
	inc ecx
	mov dword ptr [rbp - 96], ecx
	cmp ecx, eax
	jge .L134231
.L13416e:
	test r15d, r15d
	jle .L13415e
	xor r13d, r13d
.L134176:
	movsxd rcx, dword ptr [rbx + 8]
	movsxd rax, dword ptr [rbx + 12]
	mov r12d, dword ptr [rbx]
	mov rdi, r9
	lea rsi, [rbp - 4480]
	mov r14, r9
	imul rdx, rcx, 1680
	imul rcx, rax, 1680
	shl rax, 10
	add rdx, qword ptr [rbp - 72]
	add rcx, qword ptr [rbp - 64]
	lea r8, [r9 + rax + 13960]
	movsxd rax, dword ptr [rbx + 4]
	shl rax, 7
	lea rax, [r9 + rax + 13448]
	mov r9, qword ptr [rbp - 184]
	mov qword ptr [rsp], rax
	call stbi__jpeg_decode_block
	test eax, eax
	je .L1344ac
	imul r12d, dword ptr [rbp - 136]
	mov esi, dword ptr [rbx + 28]
	imul r15d, dword ptr [rbp - 176]
	lea rdx, [rbp - 4480]
	add r12d, dword ptr [rbp - 96]
	add r15d, r13d
	imul r12d, esi
	shl r15d, 3
	movsxd rdi, r15d
	shl r12d, 3
	movsxd rax, r12d
	add rax, qword ptr [rbx + 40]
	add rdi, rax
	call qword ptr [r14 + 18544]
	mov r15d, dword ptr [rbx - 4]
	inc r13d
	mov r9, r14
	cmp r13d, r15d
	jl .L134176
	jmp .L13415c
.L134231:
	mov ecx, dword ptr [r9 + 18516]
	mov rsi, qword ptr [rbp - 240]
.L13423f:
	inc rsi
	movsxd rax, ecx
	cmp rsi, rax
	jl .L134115
	mov eax, dword ptr [r9 + 18540]
.L134255:
	lea ecx, [rax - 1]
	mov dword ptr [r9 + 18540], ecx
	cmp eax, 1
	mov eax, ecx
	jg .L1342ff
	cmp dword ptr [r9 + 18468], 23
	jg .L134280
	mov rdi, r9
	call stbi__grow_buffer_unsafe
	mov r9, qword ptr [rbp - 48]
.L134280:
	movzx eax, byte ptr [r9 + 18472]
	and al, -8
	cmp al, -48
	jne .L134339
	mov qword ptr [r9 + 18464], 0
	mov dword ptr [r9 + 18476], 0
	mov dword ptr [r9 + 18392], 0
	mov dword ptr [r9 + 18296], 0
	mov dword ptr [r9 + 18200], 0
	mov dword ptr [r9 + 18104], 0
	mov byte ptr [r9 + 18472], -1
	mov ecx, 2147483647
	mov eax, dword ptr [r9 + 18536]
	test eax, eax
	cmove eax, ecx
	mov dword ptr [r9 + 18540], eax
	mov dword ptr [r9 + 18500], 0
.L1342ff:
	mov edx, dword ptr [rbp - 176]
	mov ecx, dword ptr [r9 + 18064]
	inc edx
	mov dword ptr [rbp - 176], edx
	cmp edx, ecx
	jl .L134104
	mov edx, dword ptr [r9 + 18068]
.L134323:
	mov esi, dword ptr [rbp - 136]
	inc esi
	mov dword ptr [rbp - 136], esi
	cmp esi, edx
	jl .L1340f2
.L134339:
	mov ecx, 1
	jmp .L1344b8
.L134343:
	mov eax, dword ptr [rbp - 136]
	add ebx, 8
	inc eax
	mov dword ptr [rbp - 136], eax
	cmp eax, dword ptr [rbp - 240]
	je .L134339
.L13435c:
	cmp dword ptr [rbp - 176], 0
	jle .L134343
	xor r14d, r14d
	jmp .L134400
.L13436d:
	movzx eax, byte ptr [r9 + 18472]
	and al, -8
	cmp al, -48
	jne .L134339
	mov qword ptr [r9 + 18464], 0
	mov dword ptr [r9 + 18476], 0
	mov dword ptr [r9 + 18392], 0
	mov dword ptr [r9 + 18296], 0
	mov dword ptr [r9 + 18200], 0
	mov dword ptr [r9 + 18104], 0
	mov byte ptr [r9 + 18472], -1
	mov ecx, 2147483647
	mov eax, dword ptr [r9 + 18536]
	test eax, eax
	cmove eax, ecx
	mov dword ptr [r9 + 18540], eax
	mov dword ptr [r9 + 18500], 0
.L1343e8:
	add r14, 8
	lea rsi, [rbp - 4480]
	cmp qword ptr [rbp - 184], r14
	je .L134343
.L134400:
	movsxd rcx, dword ptr [r15 - 4]
	movsxd rax, dword ptr [r15]
	mov rdi, r9
	mov r12, rsi
	mov r13, r9
	imul rdx, rcx, 1680
	imul rcx, rax, 1680
	shl rax, 10
	add rdx, qword ptr [rbp - 72]
	add rcx, qword ptr [rbp - 64]
	lea r8, [r9 + rax + 13960]
	movsxd rax, dword ptr [r15 - 8]
	shl rax, 7
	lea rax, [r9 + rax + 13448]
	mov r9, qword ptr [rbp - 96]
	mov qword ptr [rsp], rax
	call stbi__jpeg_decode_block
	test eax, eax
	je .L1344b3
	mov esi, dword ptr [r15 + 16]
	mov eax, ebx
	mov rdx, r12
	imul eax, esi
	movsxd rdi, eax
	add rdi, qword ptr [r15 + 28]
	add rdi, r14
	call qword ptr [r13 + 18544]
	mov eax, dword ptr [r13 + 18540]
	mov r9, r13
	lea ecx, [rax - 1]
	mov dword ptr [r13 + 18540], ecx
	cmp eax, 1
	jg .L1343e8
	cmp dword ptr [r9 + 18468], 23
	jg .L13436d
	mov rdi, r9
	call stbi__grow_buffer_unsafe
	mov r9, qword ptr [rbp - 48]
	jmp .L13436d
.L1344ac:
	xor ecx, ecx
	mov r9, r14
	jmp .L1344b8
.L1344b3:
	xor ecx, ecx
	mov r9, r13
.L1344b8:
	test ecx, ecx
	je .L134a6d
.L1344c0:
	movzx eax, byte ptr [r9 + 18472]
.L1344c8:
	cmp al, -1
	jne .L134687
	jmp .L134647
.L1344d5:
	mov r14, qword ptr [r9]
	mov rax, qword ptr [r14 + 192]
	cmp rax, qword ptr [r14 + 200]
	jae .L1344fb
	lea rcx, [rax + 1]
	mov qword ptr [r14 + 192], rcx
	movzx eax, byte ptr [rax]
	jmp .L134582
.L1344fb:
	cmp dword ptr [r14 + 48], 0
	je .L134539
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea rbx, [r14 + 56]
	mov rsi, rbx
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L13453d
	movsxd rcx, eax
	movzx eax, byte ptr [rbx]
	add rcx, rbx
	jmp .L134550
.L134539:
	xor eax, eax
	jmp .L134582
.L13453d:
	mov dword ptr [r14 + 48], 0
	lea rcx, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor eax, eax
.L134550:
	mov r9, qword ptr [rbp - 48]
	mov qword ptr [r14 + 200], rcx
	lea rcx, [r14 + 57]
	mov qword ptr [r14 + 192], rcx
	jmp .L134582
.L134568:
	lea rcx, [rax + 1]
	mov qword ptr [r14 + 192], rcx
	movzx eax, byte ptr [rax]
.L134576:
	lea ecx, [rax - 1]
	cmp cl, -3
	jbe .L134680
.L134582:
	cmp al, -1
	jne .L134647
	mov rbx, qword ptr [r9]
	cmp qword ptr [rbx + 16], 0
	je .L1345ad
	mov rdi, qword ptr [rbx + 40]
	call qword ptr [rbx + 32]
	mov r9, qword ptr [rbp - 48]
	test eax, eax
	je .L1345c1
	cmp dword ptr [rbx + 48], 0
	je .L13467e
.L1345ad:
	mov rax, qword ptr [rbx + 192]
	cmp rax, qword ptr [rbx + 200]
	jae .L13467e
.L1345c1:
	mov r14, qword ptr [r9]
	mov rax, qword ptr [r14 + 192]
	cmp rax, qword ptr [r14 + 200]
	jb .L134568
	cmp dword ptr [r14 + 48], 0
	je .L134612
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea rbx, [r14 + 56]
	mov rsi, rbx
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L134619
	movsxd rcx, eax
	movzx eax, byte ptr [rbx]
	add rcx, rbx
	jmp .L13462c
.L134612:
	xor eax, eax
	jmp .L134576
.L134619:
	mov dword ptr [r14 + 48], 0
	lea rcx, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor eax, eax
.L13462c:
	mov r9, qword ptr [rbp - 48]
	mov qword ptr [r14 + 200], rcx
	lea rcx, [r14 + 57]
	mov qword ptr [r14 + 192], rcx
	jmp .L134576
.L134647:
	mov rbx, qword ptr [r9]
	cmp qword ptr [rbx + 16], 0
	je .L13466a
	mov rdi, qword ptr [rbx + 40]
	call qword ptr [rbx + 32]
	mov r9, qword ptr [rbp - 48]
	test eax, eax
	je .L1344d5
	cmp dword ptr [rbx + 48], 0
	je .L13467e
.L13466a:
	mov rax, qword ptr [rbx + 192]
	cmp rax, qword ptr [rbx + 200]
	jb .L1344d5
.L13467e:
	mov al, -1
.L134680:
	mov byte ptr [r9 + 18472], al
.L134687:
	mov rdi, r9
	call stbi__get_marker
	mov r9, qword ptr [rbp - 48]
	mov ecx, eax
	mov r15d, 1
	and cl, -8
	cmp cl, -48
	jne .L132fa3
	jmp .L133000
.L1346ac:
	movabs rax, GAME_FFF0A530
.L1346b6:
	lea rcx, [rip + pointer_1bd4d0]
	add rax, rcx
	mov qword ptr [rcx + r14], rax
.L1346c4:
	xor r12d, r12d
.L1346c7:
	mov rax, r12
	add rsp, 4456
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1346dc:
	mov rcx, qword ptr [rbp - 104]
	movabs rdx, GAME_FFF0AE08
	jmp .L134a62
.L1346ef:
	mov rcx, qword ptr [rbp - 144]
	movabs rdx, GAME_FFF0AE08
	jmp .L134a62
.L134705:
	cmp dword ptr [r9 + 18480], 0
	je .L13488b
	mov rax, qword ptr [r9]
	cmp dword ptr [rax + 8], 0
	jle .L13488b
	lea rcx, [r9 + 13576]
	xor edx, edx
	mov qword ptr [rbp - 96], r15
	mov qword ptr [rbp - 56], rcx
	jmp .L13474e
.L134733:
	mov rax, qword ptr [r9]
	mov r15, qword ptr [rbp - 96]
	mov rdx, qword ptr [rbp - 64]
.L13473e:
	movsxd rcx, dword ptr [rax + 8]
	inc rdx
	cmp rdx, rcx
	jge .L13488b
.L13474e:
	lea rcx, [rdx + 2*rdx]
	shl rcx, 5
	mov esi, dword ptr [r9 + rcx + 18112]
	add esi, 7
	sar esi, 3
	mov dword ptr [rbp - 72], esi
	test esi, esi
	jle .L13473e
	mov r14d, dword ptr [r9 + rcx + 18108]
	lea r15, [r9 + rcx + 18160]
	xor r12d, r12d
	mov qword ptr [rbp - 64], rdx
	add r14d, 7
	sar r14d, 3
	jmp .L134799
	.byte 0x0f,0x1f,0x40,0x00
.L134790:
	inc r12d
	cmp r12d, dword ptr [rbp - 72]
	je .L134733
.L134799:
	test r14d, r14d
	jle .L134790
	lea r13d, [8*r12]
	xor ebx, ebx
	jmp .L13481a
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L1347b0:
	vmovdqu ymm0, ymmword ptr [rdx]
	vmovdqu ymm1, ymmword ptr [rdx + 32]
	vmovdqu ymm2, ymmword ptr [rdx + 64]
	vmovdqu ymm3, ymmword ptr [rdx + 96]
	vpmullw ymm0, ymm0, ymmword ptr [rax]
	vmovdqu ymmword ptr [rdx], ymm0
	vpmullw ymm0, ymm1, ymmword ptr [rax + 32]
	vmovdqu ymmword ptr [rdx + 32], ymm0
	vpmullw ymm0, ymm2, ymmword ptr [rax + 64]
	vmovdqu ymmword ptr [rdx + 64], ymm0
	vpmullw ymm0, ymm3, ymmword ptr [rax + 96]
	vmovdqu ymmword ptr [rdx + 96], ymm0
.L1347e9:
	mov esi, dword ptr [r15 - 44]
	mov eax, r13d
	imul eax, esi
	cdqe
	add rax, qword ptr [r15 - 32]
	lea rdi, [rax + 8*rbx]
	mov rax, qword ptr [rbp - 48]
	vzeroupper
	call qword ptr [rax + 18544]
	mov r9, qword ptr [rbp - 48]
	inc rbx
	cmp rbx, r14
	je .L134790
.L13481a:
	mov eax, dword ptr [r15 + 8]
	movsxd rdi, dword ptr [r15 - 68]
	mov rcx, qword ptr [r15]
	imul eax, r12d
	shl rdi, 7
	add eax, ebx
	shl eax, 6
	movsxd rsi, eax
	lea rax, [r9 + rdi + 13448]
	add rdi, qword ptr [rbp - 56]
	lea rdx, [rcx + 2*rsi]
	cmp rdx, rdi
	jae .L1347b0
	lea rcx, [rcx + 2*rsi + 128]
	cmp rax, rcx
	jae .L1347b0
	xor ecx, ecx
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L134870:
	movzx esi, word ptr [rdx + 2*rcx]
	imul si, word ptr [rax + 2*rcx]
	mov word ptr [rdx + 2*rcx], si
	inc rcx
	cmp rcx, 64
	jne .L134870
	jmp .L1347e9
.L13488b:
	test r15d, r15d
	je .L134a6d
	mov rax, qword ptr [r9]
	mov r13d, dword ptr [rax + 8]
	cmp r13, 3
	jne .L134b8d
	cmp dword ptr [r9 + 18512], 3
	mov bl, 1
	je .L13546d
	cmp dword ptr [r9 + 18508], 0
	je .L135462
	xor ebx, ebx
	jmp .L13546d
.L1348ca:
	mov rcx, qword ptr [rbp - 128]
	movabs rdx, GAME_FFF0AE08
	mov r9, r14
	jmp .L134a62
.L1348e0:
	mov rcx, qword ptr [rbp - 168]
	movabs rdx, GAME_FFF0AE08
	jmp .L134a62
.L1348f6:
	mov rcx, qword ptr [rbp - 152]
	jmp .L134a62
.L134902:
	mov r12, qword ptr [rbp - 72]
.L134906:
	mov rdi, r12
	vzeroupper
	call free
	mov r12, rbx
	mov dword ptr [r14 + 12], 4
	jmp .L13186d
.L134921:
	mov rdi, r12
	mov r14d, r9d
	mov dword ptr [rbp - 88], esi
	call stbi__skip
	xor ecx, ecx
	mov r10b, 1
	cmp r13d, 24
	jne .L134ba8
	mov r9d, r14d
	cmp r14d, 4278190080
	jne .L134ba0
	mov esi, dword ptr [rbp - 88]
	mov dword ptr [rbp - 156], r15d
	mov eax, 3
	mov dword ptr [rbp - 80], 24
	jmp .L132c4f
.L134969:
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor eax, eax
.L13497a:
	mov qword ptr [r12 + 192], rcx
	mov rcx, qword ptr [r12 + 216]
	mov qword ptr [r12 + 200], rcx
	cmp al, 97
	jne .L132da9
	mov edi, 1
	mov esi, 13920
	mov rbx, r15
	call calloc
	test rax, rax
	je .L134a3a
	mov rdx, qword ptr [rbp - 216]
	mov rdi, r12
	mov rsi, rax
	xor ecx, ecx
	mov r13, rax
	call stbi__gif_header
	test eax, eax
	je .L134a16
	mov esi, dword ptr [r13]
	cmp esi, 536870911
	ja .L1349fe
	mov ecx, dword ptr [r13 + 4]
	shl esi, 2
	test ecx, ecx
	js .L1349fe
	je .L134bc2
	mov eax, 2147483647
	xor edx, edx
	div ecx
	cmp eax, esi
	jae .L134bc2
.L1349fe:
	movabs rax, GAME_FFF0A07E
.L134a08:
	lea rcx, [rip + pointer_1bd4d0]
	add rax, rcx
	mov qword ptr [rcx + r14], rax
.L134a16:
	mov rdi, qword ptr [r13 + 8]
	test rdi, rdi
	je .L134a27
.L134a1f:
	vzeroupper
	call free
.L134a27:
	xor r12d, r12d
.L134a2a:
	mov rdi, r13
	vzeroupper
	call free
	jmp .L1346c7
.L134a3a:
	movabs rax, GAME_FFF0A5B6
	jmp .L1346b6
.L134a49:
	movabs rdx, GAME_FFF0AE08
	mov dword ptr [r9 + 18516], 0
.L134a5e:
	mov rcx, qword ptr [rbp - 80]
.L134a62:
	lea rax, [rip + pointer_1bd4d0]
	mov qword ptr [rax + rdx], rcx
.L134a6d:
	mov rax, qword ptr [r9]
	mov eax, dword ptr [rax + 8]
	test eax, eax
	jle .L134b98
	mov r14, r9
	shl rax, 5
	xor r12d, r12d
	xor r15d, r15d
	lea rbx, [rax + 2*rax]
	add r14, 18160
	jmp .L134aad
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L134aa0:
	add r15, 96
	cmp rbx, r15
	je .L1356fb
.L134aad:
	mov rdi, qword ptr [r14 + r15 - 24]
	test rdi, rdi
	je .L134ac7
	call free
	vpxor xmm0, xmm0, xmm0
	vmovdqu xmmword ptr [r14 + r15 - 32], xmm0
.L134ac7:
	mov rdi, qword ptr [r14 + r15 - 16]
	test rdi, rdi
	je .L134ae7
	call free
	mov qword ptr [r14 + r15 - 16], 0
	mov qword ptr [r14 + r15], 0
.L134ae7:
	mov rdi, qword ptr [r14 + r15 - 8]
	test rdi, rdi
	je .L134aa0
	call free
	mov qword ptr [r14 + r15 - 8], 0
	jmp .L134aa0
.L134b01:
	imul edi, r14d
	mov r15d, r10d
	mov dword ptr [rbp - 120], r9d
	mov qword ptr [rbp - 128], rcx
	mov dword ptr [rbp - 64], ebx
	mov dword ptr [rbp - 88], esi
	call malloc
	mov qword ptr [rbp - 72], rax
	test rax, rax
	je .L134bb3
	mov eax, dword ptr [rbp - 80]
	cmp eax, 15
	jg .L135062
	mov rbx, qword ptr [rbp - 128]
	not r15b
	cmp ebx, 257
	setl al
	test r15b, al
	jne .L135164
	mov rdi, qword ptr [rbp - 72]
	call free
	movabs rax, GAME_FFF0A679
	jmp .L132c95
.L134b65:
	mov r12, qword ptr [rbp - 72]
.L134b69:
	mov rdi, r12
	call free
	movabs r13, GAME_FFF0A26B
	lea rax, [rip + pointer_1bd4d0]
	mov r12, rbx
	add r13, rax
	jmp .L132957
.L134b8d:
	xor ebx, ebx
	test r13d, r13d
	jg .L13546d
.L134b98:
	xor r12d, r12d
	jmp .L1356ff
.L134ba0:
	mov esi, dword ptr [rbp - 88]
	jmp .L132c38
.L134ba8:
	mov esi, dword ptr [rbp - 88]
	mov r9d, r14d
	jmp .L132c38
.L134bb3:
	movabs rax, GAME_FFF0A5B6
	jmp .L132c95
.L134bc2:
	imul esi, ecx
	mov edi, 1
	call calloc
	mov qword ptr [r13 + 8], rax
	test rax, rax
	je .L135a65
	mov r8, rbx
	mov qword ptr [rbp - 56], r13
.L134be3:
	mov rdx, qword ptr [r12 + 192]
	mov rax, qword ptr [r12 + 200]
	cmp rdx, rax
	jae .L134c09
	lea rcx, [rdx + 1]
	mov qword ptr [r12 + 192], rcx
	movzx edx, byte ptr [rdx]
	jmp .L134c83
.L134c09:
	cmp dword ptr [r12 + 48], 0
	je .L135a85
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, r8
	mov r15, r8
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L134c58
	movzx edx, byte ptr [r15]
	mov rcx, qword ptr [rbp - 48]
	cdqe
	mov r8, r15
	add rax, r15
	jmp .L134c73
.L134c58:
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor edx, edx
	mov r8, r15
	mov rax, rcx
.L134c73:
	mov qword ptr [r12 + 200], rax
	mov qword ptr [r12 + 192], rcx
.L134c83:
	cmp dl, 33
	jne .L1350d7
	cmp rcx, rax
	jae .L134ca5
	lea rsi, [rcx + 1]
	mov qword ptr [r12 + 192], rsi
	movzx edx, byte ptr [rcx]
	mov rcx, rsi
	jmp .L134d1f
.L134ca5:
	cmp dword ptr [r12 + 48], 0
	je .L134f77
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, r8
	mov r15, r8
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L134cf4
	movzx edx, byte ptr [r15]
	mov rcx, qword ptr [rbp - 48]
	cdqe
	mov r8, r15
	add rax, r15
	jmp .L134d0f
.L134cf4:
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor edx, edx
	mov r8, r15
	mov rax, rcx
.L134d0f:
	mov qword ptr [r12 + 200], rax
	mov qword ptr [r12 + 192], rcx
.L134d1f:
	cmp dl, -7
	jne .L134f77
	cmp rcx, rax
	jae .L134d3e
	lea rdx, [rcx + 1]
	mov qword ptr [r12 + 192], rdx
	movzx ecx, byte ptr [rcx]
	jmp .L134db8
.L134d3e:
	cmp dword ptr [r12 + 48], 0
	je .L134be3
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, r8
	mov r15, r8
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L134d8d
	movzx ecx, byte ptr [r15]
	mov rdx, qword ptr [rbp - 48]
	cdqe
	mov r8, r15
	add rax, r15
	jmp .L134da8
.L134d8d:
	mov rdx, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor ecx, ecx
	mov r8, r15
	mov rax, rdx
.L134da8:
	mov qword ptr [r12 + 200], rax
	mov qword ptr [r12 + 192], rdx
.L134db8:
	cmp cl, 4
	jne .L134dd6
	cmp rdx, rax
	jae .L134e0d
	lea rax, [rdx + 1]
	mov qword ptr [r12 + 192], rax
	movzx eax, byte ptr [rdx]
	jmp .L134e92
.L134dd6:
	test cl, cl
	je .L134be3
	cmp qword ptr [r12 + 16], 0
	movzx ecx, cl
	je .L134e51
	mov edi, eax
	mov esi, ecx
	sub edi, edx
	sub esi, edi
	jle .L134e51
	mov qword ptr [r12 + 192], rax
	mov rdi, qword ptr [r12 + 40]
	call qword ptr [r12 + 24]
	mov r8, rbx
	jmp .L134be3
.L134e0d:
	cmp dword ptr [r12 + 48], 0
	je .L134e61
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, r8
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L134e65
	movsxd rcx, eax
	mov rax, rbx
	movzx eax, byte ptr [rbx]
	add rcx, rbx
	jmp .L134e7a
.L134e51:
	add rdx, rcx
	mov qword ptr [r12 + 192], rdx
	jmp .L134be3
.L134e61:
	xor eax, eax
	jmp .L134e92
.L134e65:
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor eax, eax
.L134e7a:
	mov r13, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [r12 + 200], rcx
	mov qword ptr [r12 + 192], rdx
.L134e92:
	movzx eax, al
	mov rdi, r12
	mov dword ptr [r13 + 32], eax
	call stbi__get16le
	add eax, eax
	lea eax, [rax + 4*rax]
	mov dword ptr [r13 + 88], eax
	mov rcx, qword ptr [r12 + 192]
	mov rax, qword ptr [r12 + 200]
	cmp rcx, rax
	jae .L134ed6
	lea rsi, [rcx + 1]
	mov r8, rbx
	mov qword ptr [r12 + 192], rsi
	movzx edx, byte ptr [rcx]
	mov rcx, rsi
	jmp .L134f50
.L134ed6:
	cmp dword ptr [r12 + 48], 0
	je .L134f19
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, rbx
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L134f20
	movzx edx, byte ptr [rbx]
	cdqe
	mov rcx, rbx
	add rax, rbx
	jmp .L134f35
.L134f19:
	xor edx, edx
	mov r8, rbx
	jmp .L134f50
.L134f20:
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor edx, edx
.L134f35:
	mov rcx, qword ptr [rbp - 48]
	mov r13, qword ptr [rbp - 56]
	mov r8, rbx
	mov qword ptr [r12 + 200], rax
	mov qword ptr [r12 + 192], rcx
.L134f50:
	mov esi, dword ptr [r13 + 32]
	movzx edx, dl
	and esi, 1
	cmp esi, 1
	sbb esi, esi
	or esi, edx
	mov dword ptr [r13 + 28], esi
	cmp rcx, rax
	jb .L134f7c
	jmp .L134f90
.L134f6c:
	add rcx, rdx
	mov qword ptr [r12 + 192], rcx
.L134f77:
	cmp rcx, rax
	jae .L134f90
.L134f7c:
	lea rsi, [rcx + 1]
	mov qword ptr [r12 + 192], rsi
	movzx edx, byte ptr [rcx]
	mov rcx, rsi
	jmp .L13500a
.L134f90:
	cmp dword ptr [r12 + 48], 0
	je .L134be3
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, r8
	mov r15, r8
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L134fdf
	movzx edx, byte ptr [r15]
	mov rcx, qword ptr [rbp - 48]
	cdqe
	mov r8, r15
	add rax, r15
	jmp .L134ffa
.L134fdf:
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor edx, edx
	mov r8, r15
	mov rax, rcx
.L134ffa:
	mov qword ptr [r12 + 200], rax
	mov qword ptr [r12 + 192], rcx
.L13500a:
	test dl, dl
	je .L134be3
	cmp qword ptr [r12 + 16], 0
	movzx edx, dl
	je .L134f6c
	mov edi, eax
	mov esi, edx
	sub edi, ecx
	sub esi, edi
	jle .L134f6c
	mov qword ptr [r12 + 192], rax
	mov rdi, qword ptr [r12 + 40]
	call qword ptr [r12 + 24]
	mov rcx, qword ptr [r12 + 192]
	mov rax, qword ptr [r12 + 200]
	mov r8, rbx
	cmp rcx, rax
	jae .L134f90
	jmp .L134f7c
.L135062:
	cmp eax, 16
	je .L135b54
	cmp eax, 32
	je .L135a94
	mov dword ptr [rbp - 188], 0
	cmp eax, 24
	jne .L135c88
	mov eax, dword ptr [rbp - 120]
	and r13d, 3
	mov dword ptr [rbp - 220], 0
	mov dword ptr [rbp - 208], 0
	mov dword ptr [rbp - 276], 0
	mov dword ptr [rbp - 188], r13d
	mov dword ptr [rbp - 152], eax
	mov eax, r13d
	jmp .L135b1e
.L1350c1:
	mov rcx, qword ptr [rbp - 200]
	movabs rdx, GAME_FFF0AE08
	jmp .L134a62
.L1350d7:
	movzx eax, dl
	cmp eax, 59
	je .L134a16
	cmp eax, 44
	jne .L135a85
	mov rdi, r12
	call stbi__get16le
	mov rdi, r12
	mov r15, r13
	mov r13d, eax
	call stbi__get16le
	mov rdi, r12
	mov dword ptr [rbp - 216], eax
	call stbi__get16le
	mov rdi, r12
	mov r14d, eax
	call stbi__get16le
	mov ecx, dword ptr [r15]
	lea edx, [r14 + r13]
	cmp edx, ecx
	jg .L135139
	add eax, dword ptr [rbp - 216]
	mov rsi, qword ptr [rbp - 56]
	cmp eax, dword ptr [rsi + 4]
	jle .L13698e
.L135139:
	movabs rax, GAME_FFF0A603
.L135143:
	lea rcx, [rip + pointer_1bd4d0]
	movabs rdx, GAME_FFF0AE08
	add rax, rcx
	mov qword ptr [rcx + rdx], rax
.L13515b:
	mov r13, qword ptr [rbp - 56]
	jmp .L134a16
.L135164:
	lea rdi, [rbp - 4480]
	mov edx, 1024
	xor esi, esi
	call memset
	mov rsi, qword ptr [rbp - 56]
	mov r8d, dword ptr [rbp - 64]
	test ebx, ebx
	jle .L135416
	mov r13d, dword ptr [rbp - 128]
	mov rcx, qword ptr [r12 + 192]
	mov rax, qword ptr [r12 + 200]
	xor r14d, r14d
	jmp .L1351c0
.L1351a0:
	inc rcx
.L1351a3:
	mov qword ptr [r12 + 192], rcx
.L1351ab:
	mov byte ptr [rbp + 4*r14 - 4477], -1
	inc r14
	cmp r13, r14
	je .L135416
.L1351c0:
	cmp rcx, rax
	jae .L1351d9
	lea rdi, [rcx + 1]
	mov qword ptr [r12 + 192], rdi
	movzx edx, byte ptr [rcx]
	mov rcx, rdi
	jmp .L135253
.L1351d9:
	cmp dword ptr [r12 + 48], 0
	je .L135220
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rbx, rsi
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L135224
	movzx edx, byte ptr [rbx]
	mov rcx, qword ptr [rbp - 48]
	cdqe
	mov rsi, rbx
	add rax, rbx
	jmp .L13523f
.L135220:
	xor edx, edx
	jmp .L135253
.L135224:
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor edx, edx
	mov rsi, rbx
	mov rax, rcx
.L13523f:
	mov r8d, dword ptr [rbp - 64]
	mov qword ptr [r12 + 200], rax
	mov qword ptr [r12 + 192], rcx
.L135253:
	mov byte ptr [rbp + 4*r14 - 4478], dl
	cmp rcx, rax
	jae .L135274
	lea rdi, [rcx + 1]
	mov qword ptr [r12 + 192], rdi
	movzx edx, byte ptr [rcx]
	mov rcx, rdi
	jmp .L1352ee
.L135274:
	cmp dword ptr [r12 + 48], 0
	je .L1352bb
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rbx, rsi
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L1352bf
	movzx edx, byte ptr [rbx]
	mov rcx, qword ptr [rbp - 48]
	cdqe
	mov rsi, rbx
	add rax, rbx
	jmp .L1352da
.L1352bb:
	xor edx, edx
	jmp .L1352ee
.L1352bf:
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor edx, edx
	mov rsi, rbx
	mov rax, rcx
.L1352da:
	mov r8d, dword ptr [rbp - 64]
	mov qword ptr [r12 + 200], rax
	mov qword ptr [r12 + 192], rcx
.L1352ee:
	mov byte ptr [rbp + 4*r14 - 4479], dl
	cmp rcx, rax
	jae .L13530f
	lea rdi, [rcx + 1]
	mov qword ptr [r12 + 192], rdi
	movzx edx, byte ptr [rcx]
	mov rcx, rdi
	jmp .L135389
.L13530f:
	cmp dword ptr [r12 + 48], 0
	je .L135356
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rbx, rsi
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L13535a
	movzx edx, byte ptr [rbx]
	mov rcx, qword ptr [rbp - 48]
	cdqe
	mov rsi, rbx
	add rax, rbx
	jmp .L135375
.L135356:
	xor edx, edx
	jmp .L135389
.L13535a:
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor edx, edx
	mov rsi, rbx
	mov rax, rcx
.L135375:
	mov r8d, dword ptr [rbp - 64]
	mov qword ptr [r12 + 200], rax
	mov qword ptr [r12 + 192], rcx
.L135389:
	mov byte ptr [rbp + 4*r14 - 4480], dl
	cmp r8d, 12
	je .L1351ab
	cmp rcx, rax
	jb .L1351a0
	cmp dword ptr [r12 + 48], 0
	je .L1351ab
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rbx, rsi
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L1353ec
	mov rcx, qword ptr [rbp - 48]
	cdqe
	mov rsi, rbx
	add rax, rbx
	jmp .L135405
.L1353ec:
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	mov rsi, rbx
	mov rax, rcx
.L135405:
	mov r8d, dword ptr [rbp - 64]
	mov qword ptr [r12 + 200], rax
	jmp .L1351a3
.L135416:
	mov rcx, qword ptr [rbp - 128]
	xor eax, eax
	cmp r8d, 12
	mov esi, dword ptr [rbp - 88]
	mov rdi, r12
	sete al
	or eax, -4
	imul ecx, eax
	add esi, ecx
	call stbi__skip
	mov eax, dword ptr [rbp - 80]
	cmp eax, 1
	je .L136697
	cmp eax, 8
	je .L136393
	cmp dword ptr [rbp - 80], 4
	jne .L136976
	mov eax, dword ptr [r12]
	inc eax
	shr eax
	jmp .L136397
.L135462:
	cmp dword ptr [r9 + 18504], 0
	sete bl
.L13546d:
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbp - 80], rax
	xor r15d, r15d
	mov r14, r13
	vmovdqu ymmword ptr [rbp - 336], ymm0
	mov eax, dword ptr [rax]
	lea r12d, [rax + 3]
	mov qword ptr [rbp - 72], rax
	dec eax
	mov qword ptr [rbp - 56], rax
	jmp .L1354b1
.L135495:
	lea rax, [rip + inside_138690]
.L13549c:
	mov qword ptr [rbp + r15 - 4480], rax
	add r15, 48
	dec r14
	je .L135604
.L1354b1:
	mov rdi, r12
	vzeroupper
	call malloc
	mov rdi, qword ptr [rbp - 48]
	mov qword ptr [rdi + 2*r15 + 18152], rax
	test rax, rax
	je .L13559e
	mov eax, dword ptr [rdi + 18056]
	cdq
	idiv dword ptr [rdi + 2*r15 + 18084]
	mov esi, eax
	mov dword ptr [rbp + r15 - 4456], eax
	mov eax, dword ptr [rdi + 18060]
	cdq
	idiv dword ptr [rdi + 2*r15 + 18088]
	xor edx, edx
	mov ecx, eax
	mov dword ptr [rbp + r15 - 4452], eax
	sar eax
	mov dword ptr [rbp + r15 - 4444], eax
	mov rax, qword ptr [rbp - 56]
	add eax, esi
	div esi
	mov rdx, qword ptr [rdi + 2*r15 + 18128]
	mov dword ptr [rbp + r15 - 4448], eax
	mov dword ptr [rbp + r15 - 4440], 0
	mov qword ptr [rbp + r15 - 4464], rdx
	mov qword ptr [rbp + r15 - 4472], rdx
	cmp esi, 2
	je .L135579
	cmp esi, 1
	jne .L135495
	cmp ecx, 2
	lea rax, [rip + inside_138690]
	lea rdx, [rip + inside_1381c0]
	cmove rax, rdx
	cmp ecx, 1
	lea rdx, [rip + resample_row_1]
	cmove rax, rdx
	jmp .L13549c
.L135579:
	lea rax, [rip + inside_138340]
	cmp ecx, 1
	je .L13549c
	cmp ecx, 2
	jne .L135495
	mov rax, qword ptr [rdi + 18560]
	jmp .L13549c
.L13559e:
	mov r14, rdi
	add r14, 18160
	jmp .L1355b7
.L1355aa:
	add r14, 96
	dec r13
	je .L1356d6
.L1355b7:
	mov rdi, qword ptr [r14 - 24]
	test rdi, rdi
	je .L1355cf
	call free
	vpxor xmm0, xmm0, xmm0
	vmovdqu xmmword ptr [r14 - 32], xmm0
.L1355cf:
	mov rdi, qword ptr [r14 - 16]
	test rdi, rdi
	je .L1355ec
	call free
	mov qword ptr [r14 - 16], 0
	mov qword ptr [r14], 0
.L1355ec:
	mov rdi, qword ptr [r14 - 8]
	test rdi, rdi
	je .L1355aa
	call free
	mov qword ptr [r14 - 8], 0
	jmp .L1355aa
.L135604:
	mov rdi, qword ptr [rbp - 72]
	mov qword ptr [rbp - 88], rbx
	cmp edi, 536870912
	jae .L135673
	mov rax, qword ptr [rbp - 80]
	shl edi, 2
	mov ebx, dword ptr [rax + 4]
	test ebx, ebx
	js .L135673
	je .L135631
	mov eax, 2147483647
	xor edx, edx
	div ebx
	cmp eax, edi
	jb .L135673
.L135631:
	imul edi, ebx
	or edi, 1
	call malloc
	mov qword ptr [rbp - 72], rax
	test rax, rax
	je .L135673
	mov qword ptr [rbp - 56], r13
	test ebx, ebx
	je .L135b93
	mov rax, qword ptr [rbp - 48]
	mov r11, qword ptr [rbp - 80]
	add rax, 18112
	mov qword ptr [rbp - 144], rax
	xor eax, eax
	mov qword ptr [rbp - 64], rax
	xor eax, eax
	jmp .L13574b
.L135673:
	mov r14, qword ptr [rbp - 48]
	add r14, 18160
	jmp .L135689
.L135680:
	add r14, 96
	dec r13
	je .L1356d6
.L135689:
	mov rdi, qword ptr [r14 - 24]
	test rdi, rdi
	je .L1356a1
	call free
	vpxor xmm0, xmm0, xmm0
	vmovdqu xmmword ptr [r14 - 32], xmm0
.L1356a1:
	mov rdi, qword ptr [r14 - 16]
	test rdi, rdi
	je .L1356be
	call free
	mov qword ptr [r14 - 16], 0
	mov qword ptr [r14], 0
.L1356be:
	mov rdi, qword ptr [r14 - 8]
	test rdi, rdi
	je .L135680
	call free
	mov qword ptr [r14 - 8], 0
	jmp .L135680
.L1356d6:
	movabs rax, GAME_FFF0A5B6
	lea rcx, [rip + pointer_1bd4d0]
	movabs rdx, GAME_FFF0AE08
	xor r12d, r12d
	add rax, rcx
	mov qword ptr [rcx + rdx], rax
.L1356fb:
	mov r9, qword ptr [rbp - 48]
.L1356ff:
	mov rdi, r9
	call free
	jmp .L1346c7
.L13570c:
	mov rdx, qword ptr [rbp - 328]
	mov rcx, qword ptr [rbp - 320]
	mov r8d, dword ptr [r11]
	mov rax, qword ptr [rbp - 48]
	mov r9d, 4
	call qword ptr [rax + 18552]
	mov rax, qword ptr [rbp - 48]
	mov r11, qword ptr [rax]
.L135734:
	mov eax, dword ptr [rbp - 80]
	add r14d, 4
	mov qword ptr [rbp - 64], r14
	inc eax
	cmp eax, dword ptr [r11 + 4]
	jae .L135b87
.L13574b:
	mov ecx, dword ptr [r11]
	mov dword ptr [rbp - 80], eax
	mov r13, qword ptr [rbp - 144]
	lea r15, [rbp - 4440]
	xor r12d, r12d
	imul eax, ecx
	mov qword ptr [rbp - 104], rcx
	shl eax, 2
	mov dword ptr [rbp - 112], eax
	jmp .L135786
.L135771:
	inc r12
	add r13, 96
	add r15, 48
	cmp qword ptr [rbp - 56], r12
	je .L13580b
.L135786:
	mov ebx, dword ptr [r15 - 12]
	mov r14d, dword ptr [r15 - 4]
	xor ecx, ecx
	xor edx, edx
	mov r8d, dword ptr [r15 - 16]
	mov rdi, qword ptr [r13 + 40]
	mov eax, ebx
	sar eax
	cmp r14d, eax
	setl cl
	setge dl
	shl edx, 3
	shl ecx, 3
	or rdx, -32
	or rcx, -32
	mov rsi, qword ptr [r15 + rdx]
	mov rdx, qword ptr [r15 + rcx]
	mov ecx, dword ptr [r15 - 8]
	call qword ptr [r15 - 40]
	inc r14d
	mov qword ptr [rbp + 8*r12 - 336], rax
	mov dword ptr [r15 - 4], r14d
	cmp r14d, ebx
	jl .L135771
	mov dword ptr [r15 - 4], 0
	mov rax, qword ptr [r15 - 24]
	mov qword ptr [r15 - 32], rax
	mov ecx, dword ptr [r15]
	inc ecx
	mov dword ptr [r15], ecx
	cmp ecx, dword ptr [r13]
	jge .L135771
	movsxd rcx, dword ptr [r13 + 4]
	add rax, rcx
	mov qword ptr [r15 - 24], rax
	jmp .L135771
.L13580b:
	mov rcx, qword ptr [rbp - 48]
	mov edi, dword ptr [rbp - 112]
	mov rbx, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 336]
	mov r11, qword ptr [rcx]
	add rdi, rbx
	mov eax, dword ptr [r11 + 8]
	cmp eax, 3
	je .L13590b
	vpbroadcastb xmm1, byte ptr [rip + stb_image_byte_1bce1e]
	vpbroadcastd xmm2, dword ptr [rip + stb_image_int_16c5c8]
	mov r14, qword ptr [rbp - 64]
	cmp eax, 4
	jne .L13596e
	mov eax, dword ptr [rcx + 18508]
	cmp eax, 2
	je .L1359a6
	test eax, eax
	jne .L13570c
	cmp dword ptr [r11], 0
	je .L135734
	mov rax, qword ptr [rbp - 104]
	mov r15, qword ptr [rbp - 312]
	mov rcx, qword ptr [rbp - 328]
	mov rdx, qword ptr [rbp - 320]
	xor edi, edi
	imul eax, r14d
	add rax, rbx
.L135892:
	movzx r8d, byte ptr [r15 + rdi]
	movzx r9d, byte ptr [rsi + rdi]
	imul r9d, r8d
	lea r10d, [r9 + 128]
	shr r10d, 8
	lea ebx, [r10 + r9 + 128]
	mov byte ptr [rax + 4*rdi], bh
	movzx r9d, byte ptr [rcx + rdi]
	imul r9d, r8d
	lea r10d, [r9 + 128]
	shr r10d, 8
	lea ebx, [r10 + r9 + 128]
	mov byte ptr [rax + 4*rdi + 1], bh
	movzx r9d, byte ptr [rdx + rdi]
	imul r9d, r8d
	lea r8d, [r9 + 128]
	shr r8d, 8
	lea ebx, [r8 + r9 + 128]
	mov byte ptr [rax + 4*rdi + 2], bh
	mov byte ptr [rax + 4*rdi + 3], -1
	inc rdi
	mov r8d, dword ptr [r11]
	cmp rdi, r8
	jb .L135892
	jmp .L135734
.L13590b:
	cmp byte ptr [rbp - 88], 0
	mov r14, qword ptr [rbp - 64]
	je .L13570c
	cmp dword ptr [r11], 0
	je .L135734
	mov r8, qword ptr [rbp - 104]
	mov rax, qword ptr [rbp - 328]
	mov rcx, qword ptr [rbp - 320]
	xor edx, edx
	imul r8d, r14d
	add r8, rbx
.L13593e:
	movzx edi, byte ptr [rsi + rdx]
	mov byte ptr [r8 + 4*rdx], dil
	movzx edi, byte ptr [rax + rdx]
	mov byte ptr [r8 + 4*rdx + 1], dil
	movzx edi, byte ptr [rcx + rdx]
	mov byte ptr [r8 + 4*rdx + 2], dil
	mov byte ptr [r8 + 4*rdx + 3], -1
	inc rdx
	mov edi, dword ptr [r11]
	cmp rdx, rdi
	jb .L13593e
	jmp .L135734
.L13596e:
	cmp dword ptr [r11], 0
	je .L135734
	mov rdx, qword ptr [rbp - 104]
	xor eax, eax
	imul edx, r14d
	add rdx, rbx
.L135985:
	vpinsrb xmm0, xmm1, byte ptr [rsi + rax], 0
	vpshufb xmm0, xmm0, xmm2
	vmovd dword ptr [rdx + 4*rax], xmm0
	inc rax
	mov ecx, dword ptr [r11]
	cmp rax, rcx
	jb .L135985
	jmp .L135734
.L1359a6:
	mov rdx, qword ptr [rbp - 328]
	mov rcx, qword ptr [rbp - 320]
	mov r8d, dword ptr [r11]
	mov rax, qword ptr [rbp - 48]
	mov r9d, 4
	call qword ptr [rax + 18552]
	mov rax, qword ptr [rbp - 48]
	mov r11, qword ptr [rax]
	cmp dword ptr [r11], 0
	je .L135734
	mov rax, qword ptr [rbp - 104]
	mov r8, qword ptr [rbp - 312]
	xor ecx, ecx
	imul eax, r14d
	add rax, rbx
.L1359ec:
	movzx esi, byte ptr [rax + 4*rcx]
	movzx edx, byte ptr [r8 + rcx]
	xor esi, 255
	imul esi, edx
	lea edi, [rsi + 128]
	shr edi, 8
	lea ebx, [rdi + rsi + 128]
	mov byte ptr [rax + 4*rcx], bh
	movzx esi, byte ptr [rax + 4*rcx + 1]
	xor esi, 255
	imul esi, edx
	lea edi, [rsi + 128]
	shr edi, 8
	lea ebx, [rdi + rsi + 128]
	mov byte ptr [rax + 4*rcx + 1], bh
	movzx esi, byte ptr [rax + 4*rcx + 2]
	xor esi, 255
	imul esi, edx
	lea edx, [rsi + 128]
	shr edx, 8
	lea edx, [rdx + rsi + 128]
	mov byte ptr [rax + 4*rcx + 2], dh
	inc rcx
	mov edx, dword ptr [r11]
	cmp rcx, rdx
	jb .L1359ec
	jmp .L135734
.L135a65:
	movabs rax, GAME_FFF0A5B6
	lea rcx, [rip + pointer_1bd4d0]
	xor r12d, r12d
	add rax, rcx
	mov qword ptr [rcx + r14], rax
	jmp .L134a2a
.L135a85:
	movabs rax, GAME_FFF09DA3
	jmp .L134a08
.L135a94:
	xor eax, eax
	cmp dword ptr [rbp - 64], 56
	mov ecx, dword ptr [rbp - 120]
	mov dword ptr [rbp - 188], 0
	cmovl ecx, eax
	cmp dword ptr [rbp - 144], 255
	mov dword ptr [rbp - 152], ecx
	jne .L135c7f
	cmp dword ptr [rbp - 104], 65280
	jne .L135c7f
	cmp dword ptr [rbp - 112], 16711680
	jne .L135c7f
	cmp dword ptr [rbp - 152], 0
	je .L135af3
	cmp dword ptr [rbp - 152], 4278190080
	jne .L135c88
.L135af3:
	cmp dword ptr [rbp - 152], 1
	mov dword ptr [rbp - 276], 0
	mov dword ptr [rbp - 188], 0
	sbb eax, eax
	mov dword ptr [rbp - 220], eax
	mov al, 1
	mov dword ptr [rbp - 208], eax
.L135b1e:
	mov dword ptr [rbp - 88], 0
	mov dword ptr [rbp - 128], 0
	mov dword ptr [rbp - 168], 0
	mov dword ptr [rbp - 248], 0
	xor r15d, r15d
	xor r13d, r13d
	mov dword ptr [rbp - 64], 0
	xor eax, eax
	jmp .L135d6d
.L135b54:
	add r13d, r13d
	and r13d, 2
	mov eax, r13d
	mov dword ptr [rbp - 188], r13d
	jmp .L135c88
.L135b6a:
	add eax, -16
	mov dword ptr [r9 + 18468], eax
.L135b74:
	mov rcx, qword ptr [rbp - 120]
	movabs rdx, GAME_FFF0AE08
	jmp .L134a62
.L135b87:
	mov eax, dword ptr [r11 + 8]
	mov qword ptr [rbp - 80], r11
	mov qword ptr [rbp - 56], rax
.L135b93:
	cmp dword ptr [rbp - 56], 0
	jle .L135c37
	mov eax, dword ptr [rbp - 56]
	xor r14d, r14d
	shl rax, 5
	lea rbx, [rax + 2*rax]
	mov rax, qword ptr [rbp - 48]
	jmp .L135bba
.L135bb1:
	add r14, 96
	cmp rbx, r14
	je .L135c30
.L135bba:
	mov rdi, qword ptr [rax + r14 + 18136]
	test rdi, rdi
	je .L135bde
	call free
	mov rax, qword ptr [rbp - 48]
	vpxor xmm0, xmm0, xmm0
	vmovdqu xmmword ptr [rax + r14 + 18128], xmm0
.L135bde:
	mov rdi, qword ptr [rax + r14 + 18144]
	test rdi, rdi
	je .L135c0c
	call free
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rax + r14 + 18144], 0
	mov qword ptr [rax + r14 + 18160], 0
.L135c0c:
	mov rdi, qword ptr [rax + r14 + 18152]
	test rdi, rdi
	je .L135bb1
	call free
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rax + r14 + 18152], 0
	jmp .L135bb1
.L135c30:
	mov rax, qword ptr [rax]
	mov qword ptr [rbp - 80], rax
.L135c37:
	mov rdx, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 344]
	cmp qword ptr [rbp - 216], 0
	mov eax, dword ptr [rdx]
	mov dword ptr [rcx], eax
	mov rcx, qword ptr [rbp - 352]
	mov eax, dword ptr [rdx + 4]
	mov dword ptr [rcx], eax
	je .L135c76
	mov rcx, qword ptr [rbp - 80]
	xor eax, eax
	cmp dword ptr [rcx + 8], 3
	mov rcx, qword ptr [rbp - 216]
	setge al
	lea eax, [rax + rax + 1]
	mov dword ptr [rcx], eax
.L135c76:
	mov r12, qword ptr [rbp - 72]
	jmp .L1356fb
.L135c7f:
	mov eax, dword ptr [rbp - 152]
	mov dword ptr [rbp - 120], eax
.L135c88:
	cmp dword ptr [rbp - 112], 0
	je .L13636d
	cmp dword ptr [rbp - 104], 0
	je .L13636d
	cmp dword ptr [rbp - 144], 0
	je .L13636d
	mov ebx, dword ptr [rbp - 112]
	mov edi, ebx
	call stbi__high_bit
	mov edi, ebx
	mov dword ptr [rbp - 88], eax
	call stbi__bitcount
	mov ebx, dword ptr [rbp - 104]
	mov r15d, eax
	mov edi, ebx
	call stbi__high_bit
	mov edi, ebx
	mov dword ptr [rbp - 128], eax
	call stbi__bitcount
	mov ebx, dword ptr [rbp - 144]
	mov r13d, eax
	mov edi, ebx
	call stbi__high_bit
	mov edi, ebx
	mov dword ptr [rbp - 168], eax
	call stbi__bitcount
	mov ebx, dword ptr [rbp - 120]
	mov dword ptr [rbp - 64], eax
	mov edi, ebx
	call stbi__high_bit
	mov edi, ebx
	mov dword ptr [rbp - 248], eax
	call stbi__bitcount
	cmp r15d, 8
	ja .L13636d
	cmp r13d, 8
	ja .L13636d
	cmp dword ptr [rbp - 64], 8
	ja .L13636d
	cmp eax, 9
	jae .L13636d
	mov edx, dword ptr [rbp - 120]
	add dword ptr [rbp - 88], -7
	add dword ptr [rbp - 128], -7
	add dword ptr [rbp - 168], -7
	add dword ptr [rbp - 248], -7
	mov cl, 1
	mov dword ptr [rbp - 220], 0
	mov dword ptr [rbp - 208], 0
	mov dword ptr [rbp - 276], ecx
	mov dword ptr [rbp - 152], edx
.L135d6d:
	test r14d, r14d
	je .L136385
	mov edx, dword ptr [rbp - 128]
	mov ecx, dword ptr [rbp - 88]
	mov edi, 8
	mov esi, 8
	mov r8, qword ptr [rbp - 56]
	xor ebx, ebx
	sub esi, r15d
	mov dword ptr [rbp - 200], esi
	mov esi, 8
	sub esi, r13d
	neg edx
	neg ecx
	mov dword ptr [rbp - 184], esi
	mov esi, dword ptr [rbp - 248]
	mov dword ptr [rbp - 96], edx
	mov edx, dword ptr [rbp - 168]
	mov dword ptr [rbp - 120], ecx
	mov ecx, r15d
	mov r15d, dword ptr [rbp - 156]
	mov qword ptr [rbp - 272], rcx
	mov ecx, r13d
	mov qword ptr [rbp - 136], rcx
	neg esi
	neg edx
	mov dword ptr [rbp - 368], esi
	mov dword ptr [rbp - 176], edx
	mov edx, dword ptr [rbp - 64]
	sub edi, edx
	mov ecx, edx
	movabs rdx, GAME_FFF0AB40
	mov dword ptr [rbp - 240], edi
	lea rdi, [rip + pointer_1bd4d0]
	mov qword ptr [rbp - 232], rcx
	add rdx, rdi
	mov qword ptr [rbp - 264], rdx
	movabs rdx, GAME_FFF0AB70
	add rdx, rdi
	mov qword ptr [rbp - 288], rdx
	mov edx, 8
	sub edx, eax
	mov eax, eax
	mov qword ptr [rbp - 360], rax
	mov rax, qword ptr [rbp - 72]
	mov dword ptr [rbp - 252], edx
	add rax, 3
	mov qword ptr [rbp - 376], rax
	mov eax, dword ptr [rbp - 188]
	mov qword ptr [rbp - 384], rax
	xor eax, eax
	mov qword ptr [rbp - 64], rax
	jmp .L135e87
.L135e61:
	mov rax, qword ptr [r12 + 192]
.L135e69:
	add rax, qword ptr [rbp - 384]
	mov qword ptr [r12 + 192], rax
.L135e78:
	mov edx, dword ptr [r12 + 4]
	inc ebx
	cmp ebx, edx
	jge .L136909
.L135e87:
	cmp byte ptr [rbp - 276], 0
	mov eax, dword ptr [r12]
	mov dword ptr [rbp - 156], ebx
	je .L136030
	test eax, eax
	jle .L136311
	movsxd r13, dword ptr [rbp - 64]
	add r13, qword ptr [rbp - 376]
	xor ebx, ebx
	jmp .L136001
.L135eb8:
	mov eax, r14d
	and eax, dword ptr [rbp - 112]
	mov ecx, dword ptr [rbp - 120]
	mov edx, dword ptr [rbp - 88]
	mov r8, qword ptr [rbp - 272]
	mov r10, qword ptr [rbp - 264]
	mov esi, dword ptr [rbp - 128]
	mov r9, qword ptr [rbp - 136]
	mov edi, dword ptr [rbp - 168]
	test edx, edx
	shlx ecx, eax, ecx
	shrx eax, eax, edx
	mov edx, dword ptr [rbp - 96]
	cmovs eax, ecx
	mov ecx, dword ptr [rbp - 200]
	shrx eax, eax, ecx
	mov ecx, r14d
	and ecx, dword ptr [rbp - 104]
	imul eax, dword ptr [r10 + 4*r8]
	test esi, esi
	shlx edx, ecx, edx
	shrx ecx, ecx, esi
	mov esi, dword ptr [rbp - 176]
	cmovs ecx, edx
	mov edx, dword ptr [rbp - 184]
	shrx ecx, ecx, edx
	mov edx, r14d
	and edx, dword ptr [rbp - 144]
	imul ecx, dword ptr [r10 + 4*r9]
	test edi, edi
	shlx esi, edx, esi
	shrx edx, edx, edi
	mov rdi, qword ptr [rbp - 288]
	cmovs edx, esi
	movzx esi, byte ptr [rdi + 4*r8]
	sarx eax, eax, esi
	mov byte ptr [r13 + 4*rbx - 3], al
	movzx eax, byte ptr [rdi + 4*r9]
	sarx eax, ecx, eax
	mov ecx, dword ptr [rbp - 240]
	mov byte ptr [r13 + 4*rbx - 2], al
	shrx ecx, edx, ecx
	mov rdx, qword ptr [rbp - 232]
	imul ecx, dword ptr [r10 + 4*rdx]
	movzx eax, byte ptr [rdi + 4*rdx]
	sarx eax, ecx, eax
	mov byte ptr [r13 + 4*rbx - 1], al
	mov eax, dword ptr [rbp - 152]
	test eax, eax
	je .L136029
	and r14d, eax
	mov eax, dword ptr [rbp - 368]
	mov ecx, dword ptr [rbp - 248]
	test ecx, ecx
	shlx eax, r14d, eax
	shrx ecx, r14d, ecx
	cmovs ecx, eax
	mov eax, dword ptr [rbp - 252]
	shrx eax, ecx, eax
	mov rcx, qword ptr [rbp - 360]
	imul eax, dword ptr [r10 + 4*rcx]
	movzx ecx, byte ptr [rdi + 4*rcx]
	sarx eax, eax, ecx
.L135fdd:
	mov byte ptr [r13 + 4*rbx], al
	or r15d, eax
	mov rax, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 56]
	inc rbx
	add eax, 4
	mov qword ptr [rbp - 64], rax
	cmp ebx, dword ptr [r12]
	jge .L136311
.L136001:
	mov rdi, r12
	call stbi__get16le
	cmp dword ptr [rbp - 80], 16
	mov r14d, eax
	je .L135eb8
	mov rdi, r12
	call stbi__get16le
	shl eax, 16
	or r14d, eax
	jmp .L135eb8
.L136029:
	mov eax, 255
	jmp .L135fdd
.L136030:
	test eax, eax
	jle .L136311
	movsxd rdi, dword ptr [rbp - 64]
	add rdi, qword ptr [rbp - 376]
	mov rcx, qword ptr [r12 + 192]
	mov rax, qword ptr [r12 + 200]
	xor r14d, r14d
	mov rdx, rcx
	mov r13, rdi
	jmp .L13609d
.L13605e:
	lea rdx, [rcx + 1]
	mov qword ptr [r12 + 192], rdx
	movzx esi, byte ptr [rcx]
	mov rcx, rdx
.L136070:
	or sil, byte ptr [rbp - 220]
	mov rdx, rcx
.L13607a:
	movzx esi, sil
	mov byte ptr [rdi + 4*r14], sil
	or r15d, esi
	mov rsi, qword ptr [rbp - 64]
	inc r14
	add esi, 4
	mov qword ptr [rbp - 64], rsi
	cmp r14d, dword ptr [r12]
	jge .L136311
.L13609d:
	cmp rdx, rax
	jae .L1360b6
	lea rcx, [rdx + 1]
	mov qword ptr [r12 + 192], rcx
	movzx esi, byte ptr [rdx]
	mov rdx, rcx
	jmp .L136135
.L1360b6:
	cmp dword ptr [r12 + 48], 0
	je .L136100
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, r8
	mov rbx, r8
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L136104
	movzx esi, byte ptr [rbx]
	mov rdx, qword ptr [rbp - 48]
	cdqe
	mov r8, rbx
	add rax, rbx
	jmp .L13611f
.L136100:
	xor esi, esi
	jmp .L136135
.L136104:
	mov rdx, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor esi, esi
	mov r8, rbx
	mov rax, rdx
.L13611f:
	mov rdi, r13
	mov rcx, rdx
	mov qword ptr [r12 + 200], rax
	mov qword ptr [r12 + 192], rdx
.L136135:
	mov byte ptr [rdi + 4*r14 - 1], sil
	cmp rdx, rax
	jae .L136153
	lea rcx, [rdx + 1]
	mov qword ptr [r12 + 192], rcx
	movzx esi, byte ptr [rdx]
	mov rdx, rcx
	jmp .L1361d2
.L136153:
	cmp dword ptr [r12 + 48], 0
	je .L13619d
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, r8
	mov rbx, r8
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L1361a1
	movzx esi, byte ptr [rbx]
	mov rdx, qword ptr [rbp - 48]
	cdqe
	mov r8, rbx
	add rax, rbx
	jmp .L1361bc
.L13619d:
	xor esi, esi
	jmp .L1361d2
.L1361a1:
	mov rdx, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor esi, esi
	mov r8, rbx
	mov rax, rdx
.L1361bc:
	mov rdi, r13
	mov rcx, rdx
	mov qword ptr [r12 + 200], rax
	mov qword ptr [r12 + 192], rdx
.L1361d2:
	mov byte ptr [rdi + 4*r14 - 2], sil
	cmp rdx, rax
	jae .L1361f0
	lea rcx, [rdx + 1]
	mov qword ptr [r12 + 192], rcx
	movzx esi, byte ptr [rdx]
	mov rdx, rcx
	jmp .L13626f
.L1361f0:
	cmp dword ptr [r12 + 48], 0
	je .L13623a
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, r8
	mov rbx, r8
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L13623e
	movzx esi, byte ptr [rbx]
	mov rdx, qword ptr [rbp - 48]
	cdqe
	mov r8, rbx
	add rax, rbx
	jmp .L136259
.L13623a:
	xor esi, esi
	jmp .L13626f
.L13623e:
	mov rdx, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor esi, esi
	mov r8, rbx
	mov rax, rdx
.L136259:
	mov rdi, r13
	mov rcx, rdx
	mov qword ptr [r12 + 200], rax
	mov qword ptr [r12 + 192], rdx
.L13626f:
	cmp byte ptr [rbp - 208], 0
	mov byte ptr [rdi + 4*r14 - 3], sil
	mov sil, -1
	je .L13607a
	cmp rcx, rax
	jb .L13605e
	cmp dword ptr [r12 + 48], 0
	je .L1362d7
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, r8
	mov rbx, r8
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L1362de
	movzx esi, byte ptr [rbx]
	mov rcx, qword ptr [rbp - 48]
	cdqe
	mov r8, rbx
	add rax, rbx
	jmp .L1362f9
.L1362d7:
	xor esi, esi
	jmp .L136070
.L1362de:
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor esi, esi
	mov r8, rbx
	mov rax, rcx
.L1362f9:
	mov rdi, r13
	mov qword ptr [r12 + 200], rax
	mov qword ptr [r12 + 192], rcx
	jmp .L136070
.L136311:
	cmp dword ptr [rbp - 188], 0
	mov ebx, dword ptr [rbp - 156]
	je .L135e78
	cmp qword ptr [r12 + 16], 0
	je .L135e61
	mov rcx, qword ptr [r12 + 200]
	mov rax, qword ptr [r12 + 192]
	mov esi, dword ptr [rbp - 188]
	mov edx, ecx
	sub edx, eax
	sub esi, edx
	jle .L135e69
	mov qword ptr [r12 + 192], rcx
	mov rdi, qword ptr [r12 + 40]
	call qword ptr [r12 + 24]
	mov r8, qword ptr [rbp - 56]
	jmp .L135e78
.L13636d:
	mov rdi, qword ptr [rbp - 72]
	call free
	movabs rax, GAME_FFF0A6CD
	jmp .L132c95
.L136385:
	mov r15d, dword ptr [rbp - 156]
	xor edx, edx
	jmp .L136909
.L136393:
	mov eax, dword ptr [r12]
.L136397:
	mov edx, dword ptr [r12 + 4]
	test edx, edx
	jle .L136902
	mov rcx, qword ptr [rbp - 72]
	mov r10, qword ptr [rbp - 56]
	mov r13d, dword ptr [rbp - 80]
	neg eax
	xor ebx, ebx
	xor r14d, r14d
	xor r15d, r15d
	and eax, 3
	mov dword ptr [rbp - 64], eax
	mov eax, eax
	mov qword ptr [rbp - 88], rax
	add rcx, 7
	mov qword ptr [rbp - 144], rcx
	jmp .L1363fa
.L1363d3:
	mov qword ptr [r12 + 192], rcx
	mov rdi, qword ptr [r12 + 40]
	call qword ptr [r12 + 24]
	mov r10, qword ptr [rbp - 56]
.L1363e9:
	mov edx, dword ptr [r12 + 4]
	inc r15d
	cmp r15d, edx
	jge .L136902
.L1363fa:
	mov ecx, dword ptr [r12]
	test ecx, ecx
	jle .L13664b
	mov dword ptr [rbp - 104], r15d
	movsxd r15, r14d
	mov rdx, qword ptr [r12 + 192]
	add r15, qword ptr [rbp - 144]
	mov rax, qword ptr [r12 + 200]
	mov dword ptr [rbp - 112], r14d
	xor r14d, r14d
	xor r11d, r11d
	mov rsi, rdx
	jmp .L13648d
.L136433:
	lea rdi, [rdx + 1]
	mov qword ptr [r12 + 192], rdi
	movzx esi, byte ptr [rdx]
	mov rdx, rdi
.L136445:
	movzx edi, sil
	mov rsi, rdx
.L13644c:
	mov edi, edi
	add r11d, -8
	movzx r8d, byte ptr [rbp + 4*rdi - 4480]
	movzx r9d, byte ptr [rbp + 4*rdi - 4479]
	movzx edi, byte ptr [rbp + 4*rdi - 4478]
	mov byte ptr [r15 + 4*r14 - 3], r8b
	mov byte ptr [r15 + 4*r14 - 2], r9b
	mov byte ptr [r15 + 4*r14 - 1], dil
	mov byte ptr [r15 + 4*r14], -1
	add r14, 2
	cmp r14d, ecx
	jge .L136640
.L13648d:
	cmp rsi, rax
	jae .L1364a9
	lea rdx, [rsi + 1]
	mov qword ptr [r12 + 192], rdx
	movzx edi, byte ptr [rsi]
	mov rsi, rdx
	jmp .L136535
.L1364a9:
	cmp dword ptr [r12 + 48], 0
	je .L1364f6
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, r10
	mov r13d, r11d
	mov rbx, r10
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L1364fa
	movzx edi, byte ptr [rbx]
	mov rsi, qword ptr [rbp - 48]
	cdqe
	mov r10, rbx
	add rax, rbx
	jmp .L136515
.L1364f6:
	xor edi, edi
	jmp .L136535
.L1364fa:
	mov rsi, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor edi, edi
	mov r10, rbx
	mov rax, rsi
.L136515:
	mov qword ptr [r12 + 200], rax
	mov qword ptr [r12 + 192], rsi
	mov r11d, r13d
	mov r13d, dword ptr [rbp - 80]
	mov rdx, rsi
	xor ebx, ebx
	mov ecx, dword ptr [r12]
.L136535:
	movzx edi, dil
	mov r8d, edi
	shr r8d, 4
	cmp r13d, 4
	cmovne r8d, edi
	movzx r9d, byte ptr [rbp + 4*r8 - 4480]
	mov byte ptr [r15 + 4*r14 - 7], r9b
	movzx r9d, byte ptr [rbp + 4*r8 - 4479]
	movzx r8d, byte ptr [rbp + 4*r8 - 4478]
	mov byte ptr [r15 + 4*r14 - 6], r9b
	lea r9d, [r14 + 1]
	mov byte ptr [r15 + 4*r14 - 5], r8b
	mov byte ptr [r15 + 4*r14 - 4], -1
	cmp r9d, ecx
	je .L136633
	and edi, 15
	cmp r13d, 4
	cmovne edi, ebx
	cmp r13d, 8
	jne .L13644c
	cmp rdx, rax
	jb .L136433
	cmp dword ptr [r12 + 48], 0
	je .L1365ef
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, r10
	mov r13d, r11d
	mov rbx, r10
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L1365f6
	movzx esi, byte ptr [rbx]
	mov rdx, qword ptr [rbp - 48]
	cdqe
	mov r10, rbx
	add rax, rbx
	jmp .L136611
.L1365ef:
	xor esi, esi
	jmp .L136445
.L1365f6:
	mov rdx, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor esi, esi
	mov r10, rbx
	mov rax, rdx
.L136611:
	mov qword ptr [r12 + 200], rax
	mov qword ptr [r12 + 192], rdx
	mov r11d, r13d
	mov r13d, dword ptr [rbp - 80]
	xor ebx, ebx
	mov ecx, dword ptr [r12]
	jmp .L136445
.L136633:
	mov r14d, dword ptr [rbp - 112]
	sub r14d, r11d
	add r14d, 4
	jmp .L136647
.L136640:
	mov r14d, dword ptr [rbp - 112]
	sub r14d, r11d
.L136647:
	mov r15d, dword ptr [rbp - 104]
.L13664b:
	cmp dword ptr [rbp - 64], 0
	je .L1363e9
	cmp qword ptr [r12 + 16], 0
	je .L13667e
	mov rcx, qword ptr [r12 + 200]
	mov rax, qword ptr [r12 + 192]
	mov esi, dword ptr [rbp - 64]
	mov edx, ecx
	sub edx, eax
	sub esi, edx
	jg .L1363d3
	jmp .L136686
.L13667e:
	mov rax, qword ptr [r12 + 192]
.L136686:
	add rax, qword ptr [rbp - 88]
	mov qword ptr [r12 + 192], rax
	jmp .L1363e9
.L136697:
	mov edx, dword ptr [r12 + 4]
	test edx, edx
	jle .L136902
	mov eax, dword ptr [r12]
	mov rcx, qword ptr [rbp - 72]
	mov r10, qword ptr [rbp - 56]
	xor r13d, r13d
	xor r15d, r15d
	add eax, 7
	add rcx, 3
	shr eax, 3
	mov qword ptr [rbp - 112], rcx
	neg eax
	and eax, 3
	mov dword ptr [rbp - 80], eax
	mov eax, eax
	mov qword ptr [rbp - 104], rax
	jmp .L1366f2
.L1366d4:
	add rcx, qword ptr [rbp - 104]
	mov qword ptr [r12 + 192], rcx
.L1366e0:
	mov edx, dword ptr [r12 + 4]
	inc ebx
	mov r15d, ebx
	cmp ebx, edx
	jge .L136902
.L1366f2:
	mov rcx, qword ptr [r12 + 192]
	mov rax, qword ptr [r12 + 200]
	mov dword ptr [rbp - 64], r15d
	cmp rcx, rax
	jae .L13671f
	lea rdx, [rcx + 1]
	mov qword ptr [r12 + 192], rdx
	movzx esi, byte ptr [rcx]
	mov rcx, rdx
	jmp .L136798
.L13671f:
	cmp dword ptr [r12 + 48], 0
	je .L136769
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, r10
	mov rbx, r10
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L13676d
	movzx esi, byte ptr [rbx]
	mov rcx, qword ptr [rbp - 48]
	cdqe
	mov r10, rbx
	add rax, rbx
	jmp .L136788
.L136769:
	xor esi, esi
	jmp .L136798
.L13676d:
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor esi, esi
	mov r10, rbx
	mov rax, rcx
.L136788:
	mov qword ptr [r12 + 200], rax
	mov qword ptr [r12 + 192], rcx
.L136798:
	mov edx, dword ptr [r12]
	test edx, edx
	jle .L1368bf
	movsxd r15, r13d
	movzx esi, sil
	mov edi, 7
	xor r14d, r14d
	lea r8d, [r15 + 4]
	add r15, qword ptr [rbp - 112]
	jmp .L1367cf
.L1367bd:
	dec edi
.L1367bf:
	lea r8d, [r13 + 4]
	inc r14
	cmp r14d, edx
	jge .L1368bf
.L1367cf:
	mov r13d, r8d
	shrx r8d, esi, edi
	and r8d, 1
	movzx r9d, byte ptr [rbp + 4*r8 - 4480]
	mov byte ptr [r15 + 4*r14 - 3], r9b
	movzx r9d, byte ptr [rbp + 4*r8 - 4479]
	movzx r8d, byte ptr [rbp + 4*r8 - 4478]
	mov byte ptr [r15 + 4*r14 - 2], r9b
	lea r9d, [r14 + 1]
	mov byte ptr [r15 + 4*r14 - 1], r8b
	mov byte ptr [r15 + 4*r14], -1
	cmp r9d, edx
	je .L1368bf
	test edi, edi
	jg .L1367bd
	cmp rcx, rax
	jae .L136834
	lea rdi, [rcx + 1]
	mov qword ptr [r12 + 192], rdi
	movzx esi, byte ptr [rcx]
	mov rcx, rdi
	jmp .L1368b1
.L136834:
	cmp dword ptr [r12 + 48], 0
	je .L13687e
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, r10
	mov rbx, r10
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L136882
	movzx esi, byte ptr [rbx]
	mov rcx, qword ptr [rbp - 48]
	cdqe
	mov r10, rbx
	add rax, rbx
	jmp .L13689d
.L13687e:
	xor esi, esi
	jmp .L1368b1
.L136882:
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor esi, esi
	mov r10, rbx
	mov rax, rcx
.L13689d:
	mov qword ptr [r12 + 200], rax
	mov qword ptr [r12 + 192], rcx
	mov edx, dword ptr [r12]
.L1368b1:
	movzx esi, sil
	mov edi, 7
	jmp .L1367bf
.L1368bf:
	cmp dword ptr [rbp - 80], 0
	mov ebx, dword ptr [rbp - 64]
	je .L1366e0
	cmp qword ptr [r12 + 16], 0
	je .L1366d4
	mov esi, dword ptr [rbp - 80]
	mov edx, eax
	sub edx, ecx
	sub esi, edx
	jle .L1366d4
	mov qword ptr [r12 + 192], rax
	mov rdi, qword ptr [r12 + 40]
	call qword ptr [r12 + 24]
	mov r10, qword ptr [rbp - 56]
	jmp .L1366e0
.L136902:
	mov r15d, dword ptr [rbp - 156]
.L136909:
	mov esi, dword ptr [r12]
	mov rdi, qword ptr [rbp - 72]
	test r15d, r15d
	jne .L13693a
	mov eax, edx
	imul eax, esi
	shl eax, 2
	mov ecx, eax
	dec ecx
	js .L13693a
	add eax, -4
	add rax, 7
.L13692b:
	mov byte ptr [rdi + rax - 4], -1
	add rax, -4
	cmp rax, 3
	ja .L13692b
.L13693a:
	call stbi__vertical_flip
	mov eax, dword ptr [r12]
	mov rcx, qword ptr [rbp - 344]
	mov dword ptr [rcx], eax
	mov rcx, qword ptr [rbp - 352]
	mov eax, dword ptr [r12 + 4]
	mov dword ptr [rcx], eax
	mov rcx, qword ptr [rbp - 216]
	test rcx, rcx
	je .L13696d
	mov eax, dword ptr [r12 + 8]
	mov dword ptr [rcx], eax
.L13696d:
	mov r12, qword ptr [rbp - 72]
	jmp .L1346c7
.L136976:
	mov rdi, qword ptr [rbp - 72]
	call free
	movabs rax, GAME_FFF0A2EB
	jmp .L132c95
.L13698e:
	mov edi, dword ptr [rbp - 216]
	shl ecx, 2
	mov rsi, qword ptr [rbp - 56]
	shl r13d, 2
	shl edx, 2
	imul eax, ecx
	imul edi, ecx
	test r14d, r14d
	mov dword ptr [rsi + 84], ecx
	mov dword ptr [rsi + 60], r13d
	mov dword ptr [rsi + 64], edi
	mov dword ptr [rsi + 68], edx
	mov dword ptr [rsi + 72], eax
	cmovne eax, edi
	mov dword ptr [rsi + 76], r13d
	mov dword ptr [rsi + 80], eax
	mov rax, qword ptr [r12 + 192]
	cmp rax, qword ptr [r12 + 200]
	jae .L1369eb
	lea rdx, [rax + 1]
	mov qword ptr [r12 + 192], rdx
	movzx eax, byte ptr [rax]
	jmp .L136a81
.L1369eb:
	cmp dword ptr [r12 + 48], 0
	je .L136a2f
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, rbx
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L136a51
	movsxd rcx, eax
	mov rax, rbx
	movzx eax, byte ptr [rbx]
	add rcx, rbx
	jmp .L136a66
.L136a2f:
	mov rax, qword ptr [rbp - 56]
	lea rdx, [rax + 48]
	mov dword ptr [rax + 56], 0
	mov dword ptr [rax + 52], ecx
	mov dword ptr [rax + 48], 0
	mov qword ptr [rbp - 144], rdx
	jmp .L136abb
.L136a51:
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor eax, eax
.L136a66:
	mov rsi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 56]
	mov qword ptr [r12 + 200], rcx
	mov qword ptr [r12 + 192], rsi
	mov ecx, dword ptr [rdx + 84]
.L136a81:
	movzx edx, al
	mov r8, qword ptr [rbp - 56]
	lea edi, [8*rcx]
	mov esi, edx
	shl esi, 25
	sar esi, 31
	test dl, 64
	cmove edi, ecx
	lea rcx, [r8 + 48]
	and esi, 3
	mov dword ptr [r8 + 56], edx
	mov dword ptr [r8 + 52], edi
	mov qword ptr [rbp - 144], rcx
	mov dword ptr [r8 + 48], esi
	test dl, dl
	js .L136ae1
.L136abb:
	mov rax, qword ptr [rbp - 56]
	test byte ptr [rax + 16], -128
	jne .L136ad4
	movabs rax, GAME_FFF0A0A2
	jmp .L135143
.L136ad4:
	mov rax, qword ptr [rbp - 56]
	lea r14, [rax + 12384]
	jmp .L136b03
.L136ae1:
	mov rcx, qword ptr [rbp - 56]
	and al, 7
	mov edx, 2
	mov rdi, r12
	shlx edx, edx, eax
	lea r14, [rcx + 13152]
	mov rsi, r14
	call stbi__gif_parse_colortable
.L136b03:
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rax + 40], r14
	mov eax, dword ptr [rax + 20]
	test eax, eax
	js .L136b84
	mov rcx, qword ptr [rbp - 56]
	cmp dword ptr [rcx + 28], 0
	jns .L136b84
	mov rdx, qword ptr [rbp - 56]
	lea rax, [rax + 2*rax]
	mov dword ptr [rbp - 4480], 4278190080
	movzx ecx, byte ptr [rdx + rax + 12386]
	movzx eax, word ptr [rdx + rax + 12384]
	mov byte ptr [rbp - 4478], cl
	mov ecx, dword ptr [rdx + 84]
	imul ecx, dword ptr [rdx + 4]
	mov word ptr [rbp - 4480], ax
	test ecx, ecx
	jle .L136b84
	mov rsi, qword ptr [rbp - 56]
	xor eax, eax
.L136b5c:
	mov ecx, eax
	mov rdx, qword ptr [rsi + 8]
	and ecx, 3
	movzx ecx, byte ptr [rbp + rcx - 4480]
	mov byte ptr [rdx + rax], cl
	inc rax
	movsxd rcx, dword ptr [rsi + 4]
	movsxd rdx, dword ptr [rsi + 84]
	imul rdx, rcx
	cmp rax, rdx
	jl .L136b5c
.L136b84:
	mov rax, qword ptr [r12 + 192]
	movabs rcx, GAME_FFF0A2F3
	mov qword ptr [rbp - 128], rcx
	cmp rax, qword ptr [r12 + 200]
	jae .L136bb5
	lea rcx, [rax + 1]
	mov qword ptr [r12 + 192], rcx
	movzx eax, byte ptr [rax]
	jmp .L136c22
.L136bb5:
	cmp dword ptr [r12 + 48], 0
	je .L136c2a
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, rbx
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L136bf9
	movsxd rcx, eax
	mov rax, rbx
	movzx eax, byte ptr [rbx]
	add rcx, rbx
	jmp .L136c0e
.L136bf9:
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor eax, eax
.L136c0e:
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [r12 + 200], rcx
	mov qword ptr [r12 + 192], rdx
.L136c22:
	lea ecx, [rax - 9]
	cmp cl, -7
	jae .L136c53
.L136c2a:
	lea rax, [rip + pointer_1bd4d0]
	add qword ptr [rbp - 128], rax
.L136c35:
	mov rdx, qword ptr [rbp - 128]
	lea rax, [rip + pointer_1bd4d0]
	movabs rcx, GAME_FFF0AE08
	mov qword ptr [rax + rcx], rdx
	jmp .L13515b
.L136c53:
	mov ecx, 1
	movzx r8d, al
	shlx ecx, ecx, eax
	mov qword ptr [rbp - 72], rcx
	cmp al, 3
	jb .L136ca3
	mov rdx, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 72]
	lea rcx, [rdx + 4190]
	lea rdx, [rdx + rsi + 92]
	cmp rcx, rdx
	jae .L137119
	mov rdx, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 72]
	lea rcx, [rdx + 2*rcx + 4190]
	add rdx, 92
	cmp rdx, rcx
	jae .L137119
.L136ca3:
	xor edx, edx
.L136ca5:
	mov rcx, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 56]
	sub rcx, rdx
	lea rsi, [rdx + rdi + 92]
	lea rdx, [rdi + 2*rdx + 4190]
	xor edi, edi
.L136cbf:
	mov word ptr [rdx + 2*rdi], 0
	mov byte ptr [rsi + rdi], dil
	inc rdi
	cmp rcx, rdi
	jne .L136cbf
.L136cd1:
	mov ecx, 2
	mov edi, r8d
	lea r8, [rip + pointer_1bd4d0]
	mov r9b, 1
	mov r10d, 4294967295
	xor r14d, r14d
	mov dword ptr [rbp - 216], 0
	mov dword ptr [rbp - 104], 0
	shlx edx, ecx, eax
	mov rax, qword ptr [rbp - 72]
	movabs rcx, GAME_FFF0A564
	inc edi
	dec edx
	mov dword ptr [rbp - 168], edi
	mov dword ptr [rbp - 152], edx
	lea esi, [rax + 2]
	inc eax
	mov dword ptr [rbp - 120], eax
	lea rax, [r8 + rcx]
	mov ecx, esi
	mov dword ptr [rbp - 208], esi
	mov qword ptr [rbp - 128], rax
.L136d38:
	mov eax, r9d
	mov eax, ecx
	mov r13d, edi
	mov byte ptr [rbp - 88], r9b
	mov dword ptr [rbp - 80], r10d
	mov dword ptr [rbp - 112], edx
	mov qword ptr [rbp - 64], rax
	cmp r14d, edi
	jge .L136ec2
	mov rcx, qword ptr [r12 + 192]
	mov rax, qword ptr [r12 + 200]
	mov edi, dword ptr [rbp - 104]
	jmp .L136d9c
.L136d6d:
	lea rsi, [rcx + 1]
	mov qword ptr [r12 + 192], rsi
	movzx edx, byte ptr [rcx]
	mov rcx, rsi
.L136d7f:
	movzx edx, dl
	dec edi
	shlx edx, edx, r14d
	add r14d, 8
	or dword ptr [rbp - 216], edx
	cmp r14d, r13d
	jge .L136ec5
.L136d9c:
	test edi, edi
	jne .L136e3b
	cmp rcx, rax
	jae .L136dbd
	lea rsi, [rcx + 1]
	mov qword ptr [r12 + 192], rsi
	movzx edx, byte ptr [rcx]
	mov rcx, rsi
	jmp .L136e30
.L136dbd:
	cmp dword ptr [r12 + 48], 0
	je .L13734a
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, rbx
	vzeroupper
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L136e07
	movzx edx, byte ptr [rbx]
	cdqe
	mov rcx, rbx
	add rax, rbx
	jmp .L136e1c
.L136e07:
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor edx, edx
.L136e1c:
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [r12 + 200], rax
	mov qword ptr [r12 + 192], rcx
.L136e30:
	test dl, dl
	je .L13734a
	movzx edi, dl
.L136e3b:
	cmp rcx, rax
	jb .L136d6d
	cmp dword ptr [r12 + 48], 0
	mov r15d, edi
	je .L136e8d
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, rbx
	vzeroupper
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L136e91
	movzx edx, byte ptr [rbx]
	cdqe
	mov rcx, rbx
	add rax, rbx
	jmp .L136ea6
.L136e8d:
	xor edx, edx
	jmp .L136eba
.L136e91:
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor edx, edx
.L136ea6:
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [r12 + 200], rax
	mov qword ptr [r12 + 192], rcx
.L136eba:
	mov edi, r15d
	jmp .L136d7f
.L136ec2:
	mov edi, dword ptr [rbp - 104]
.L136ec5:
	mov eax, dword ptr [rbp - 216]
	mov dword ptr [rbp - 104], edi
	mov edx, dword ptr [rbp - 152]
	mov edi, dword ptr [rbp - 168]
	sub r14d, r13d
	xor r9d, r9d
	mov r10d, 4294967295
	sarx ecx, eax, r13d
	and eax, dword ptr [rbp - 112]
	mov dword ptr [rbp - 216], ecx
	mov ecx, dword ptr [rbp - 208]
	cmp eax, dword ptr [rbp - 72]
	je .L136d38
	cmp eax, dword ptr [rbp - 120]
	je .L1371d5
	cmp eax, dword ptr [rbp - 64]
	movzx edx, byte ptr [rbp - 88]
	setg cl
	or dl, cl
	test dl, 1
	jne .L13720e
	mov r8d, 4096
	mov ecx, eax
	cmp eax, dword ptr [rbp - 64]
	jne .L136f67
	cmp dword ptr [rbp - 80], 0
	js .L136c35
	mov edx, dword ptr [rbp - 80]
	mov ecx, edx
	cmp edx, dword ptr [rbp - 72]
	jb .L136f58
	mov ecx, dword ptr [rbp - 80]
.L136f45:
	mov rdx, qword ptr [rbp - 56]
	mov ecx, ecx
	movzx ecx, word ptr [rdx + 2*rcx + 4190]
	cmp dword ptr [rbp - 72], ecx
	jbe .L136f45
.L136f58:
	mov byte ptr [rbp - 385], cl
	mov ecx, dword ptr [rbp - 80]
	mov r8d, 4095
.L136f67:
	cmp ecx, dword ptr [rbp - 72]
	jl .L136f95
	mov rsi, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 72]
	mov r8d, r8d
.L136f77:
	mov ecx, ecx
	movzx edx, byte ptr [rsi + rcx + 92]
	movzx ecx, word ptr [rsi + 2*rcx + 4190]
	mov byte ptr [rbp + r8 - 4481], dl
	dec r8
	cmp edi, ecx
	jbe .L136f77
.L136f95:
	cmp dword ptr [rbp - 80], 0
	movsxd rsi, r8d
	lea rdx, [rbp - 4480]
	mov byte ptr [rsi + rdx - 1], cl
	js .L136ffc
	mov r9, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	mov r10d, dword ptr [rbp - 80]
	movsxd rdx, r9d
	mov word ptr [rdi + 2*rdx + 4190], r10w
	mov byte ptr [rdi + rdx + 92], cl
	cmp r9d, 4095
	jg .L136ffc
	mov rdx, qword ptr [rbp - 64]
	lea ecx, [rdx + 1]
	cmp edx, dword ptr [rbp - 112]
	jl .L137111
	cmp dword ptr [rbp - 64], 4095
	je .L137111
	inc r13d
	mov edx, 4294967295
	shlx edx, edx, r13d
	not edx
	jmp .L137003
.L136ffc:
	mov edx, dword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 64]
.L137003:
	mov edi, r13d
	xor r9d, r9d
	mov r10d, eax
	cmp r8d, 4096
	jg .L136d38
	dec rsi
	jmp .L13702d
.L13701e:
	inc rsi
	cmp esi, 4096
	je .L137106
.L13702d:
	mov r8, qword ptr [rbp - 56]
	mov r9d, dword ptr [r8 + 80]
	cmp r9d, dword ptr [r8 + 72]
	jge .L137106
	mov r11, qword ptr [rbp - 56]
	movzx r10d, byte ptr [rbp + rsi - 4480]
	mov r8d, dword ptr [r11 + 76]
	cmp dword ptr [r11 + 28], r10d
	je .L137096
	mov r15, qword ptr [rbp - 56]
	lea r10, [r10 + 2*r10]
	add r8d, r9d
	movsxd r8, r8d
	mov r13, qword ptr [r15 + 40]
	mov r11, qword ptr [r15 + 8]
	movzx r9d, byte ptr [r13 + r10]
	mov byte ptr [r11 + r8], r9b
	movzx r9d, byte ptr [r13 + r10 + 1]
	mov byte ptr [r11 + r8 + 1], r9b
	movzx r9d, byte ptr [r13 + r10 + 2]
	mov byte ptr [r11 + r8 + 2], r9b
	mov byte ptr [r11 + r8 + 3], -1
	mov r8d, dword ptr [r15 + 76]
.L137096:
	mov r11, qword ptr [rbp - 56]
	add r8d, 4
	mov dword ptr [r11 + 76], r8d
	cmp r8d, dword ptr [r11 + 68]
	jl .L13701e
	mov r9d, dword ptr [r11 + 60]
	mov r8d, dword ptr [r11 + 72]
	mov dword ptr [r11 + 76], r9d
	mov r9d, dword ptr [r11 + 80]
	add r9d, dword ptr [r11 + 52]
	mov dword ptr [r11 + 80], r9d
	cmp r9d, r8d
	jl .L13701e
	mov r9, qword ptr [rbp - 144]
	mov r9d, dword ptr [r9]
.L1370d7:
	test r9d, r9d
	jle .L13701e
	shlx r10d, dword ptr [r11 + 84], r9d
	dec r9d
	mov dword ptr [r11 + 52], r10d
	sar r10d
	add r10d, dword ptr [r11 + 64]
	mov dword ptr [r11 + 80], r10d
	mov dword ptr [r11 + 48], r9d
	cmp r10d, r8d
	jge .L1370d7
	jmp .L13701e
.L137106:
	xor r9d, r9d
	mov r10d, eax
	jmp .L136d38
.L137111:
	mov edx, dword ptr [rbp - 112]
	jmp .L137003
.L137119:
	cmp al, 5
	jae .L137121
	xor ecx, ecx
	jmp .L137187
.L137121:
	vmovdqa xmm0, xmmword ptr [rip + stb_image_block_16c4c0]
	vpbroadcastb xmm1, byte ptr [rip + stb_image_byte_1bce1f]
	vpbroadcastb xmm3, byte ptr [rip + stb_image_byte_1bce20]
	mov rsi, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 72]
	and ecx, 65504
	xor edx, edx
	vpxor xmm2, xmm2, xmm2
.L13714f:
	vpaddb xmm4, xmm0, xmm1
	vmovdqu ymmword ptr [rsi + 2*rdx + 4190], ymm2
	vmovdqu ymmword ptr [rsi + 2*rdx + 4222], ymm2
	vmovdqu xmmword ptr [rsi + rdx + 92], xmm0
	vpaddb xmm0, xmm0, xmm3
	vmovdqu xmmword ptr [rsi + rdx + 108], xmm4
	add rdx, 32
	cmp rcx, rdx
	jne .L13714f
	test rcx, rcx
	jne .L136cd1
.L137187:
	vpbroadcastq xmm0, qword ptr [rip + stb_image_long_16d218]
	vpbroadcastb xmm2, byte ptr [rip + stb_image_byte_1bce21]
	mov rsi, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 72]
	and edx, 65528
	vpxor xmm1, xmm1, xmm1
.L1371ab:
	vmovdqu xmmword ptr [rsi + 2*rcx + 4190], xmm1
	vmovq qword ptr [rsi + rcx + 92], xmm0
	add rcx, 8
	vpaddb xmm0, xmm0, xmm2
	cmp rdx, rcx
	jne .L1371ab
	test rdx, rdx
	jne .L136cd1
	jmp .L136ca5
.L1371d5:
	cmp dword ptr [rbp - 104], 0
	je .L137283
	js .L13723f
	cmp qword ptr [r12 + 16], 0
	je .L137251
	mov rcx, qword ptr [r12 + 200]
	mov rax, qword ptr [r12 + 192]
	mov esi, dword ptr [rbp - 104]
	mov edx, ecx
	sub edx, eax
	sub esi, edx
	jle .L137259
	mov qword ptr [r12 + 192], rcx
	jmp .L137269
.L13720e:
	movabs rcx, GAME_FFF09F1D
	lea rdx, [rip + pointer_1bd4d0]
	movabs rsi, GAME_FFF0A564
	add rcx, rdx
	add rsi, rdx
	cmp eax, dword ptr [rbp - 64]
	cmovle rsi, rcx
	mov qword ptr [rbp - 128], rsi
	jmp .L136c35
.L13723f:
	mov rax, qword ptr [r12 + 200]
	mov qword ptr [r12 + 192], rax
	jmp .L137283
.L137251:
	mov rax, qword ptr [r12 + 192]
.L137259:
	mov ecx, dword ptr [rbp - 104]
	add rcx, rax
	mov qword ptr [r12 + 192], rcx
	jmp .L137283
.L137269:
	mov rdi, qword ptr [r12 + 40]
	vzeroupper
	call qword ptr [r12 + 24]
	jmp .L137283
.L137278:
	add rcx, rdx
	mov qword ptr [r12 + 192], rcx
.L137283:
	mov rdx, qword ptr [r12 + 192]
	mov rax, qword ptr [r12 + 200]
	cmp rdx, rax
	jae .L1372a9
	lea rcx, [rdx + 1]
	mov qword ptr [r12 + 192], rcx
	movzx edx, byte ptr [rdx]
	jmp .L13731c
.L1372a9:
	cmp dword ptr [r12 + 48], 0
	je .L13734a
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	mov rsi, rbx
	vzeroupper
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L1372f3
	movzx edx, byte ptr [rbx]
	cdqe
	mov rcx, rbx
	add rax, rbx
	jmp .L137308
.L1372f3:
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [r12 + 48], 0
	mov byte ptr [r12 + 56], 0
	xor edx, edx
.L137308:
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [r12 + 200], rax
	mov qword ptr [r12 + 192], rcx
.L13731c:
	test dl, dl
	je .L13734a
	cmp qword ptr [r12 + 16], 0
	movzx edx, dl
	je .L137278
	mov edi, eax
	mov esi, edx
	sub edi, ecx
	sub esi, edi
	jle .L137278
	mov qword ptr [r12 + 192], rax
	jmp .L137269
.L13734a:
	mov rax, qword ptr [rbp - 56]
	mov rax, qword ptr [rax + 8]
	mov rdi, rax
	cmp rax, r12
	je .L137385
	test rdi, rdi
	je .L137385
	mov r13, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 344]
	mov r12, rdi
	mov eax, dword ptr [r13]
	mov dword ptr [rcx], eax
	mov rcx, qword ptr [rbp - 352]
	mov eax, dword ptr [r13 + 4]
	mov dword ptr [rcx], eax
	jmp .L134a2a
.L137385:
	mov r13, qword ptr [rbp - 56]
	test rdi, rdi
	jne .L134a1f
	jmp .L134a27
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size stbi__load_main, . - stbi__load_main
.endif

// Swaps picture rows to flip it upside down.
.ifndef FROM_C_stbi__vertical_flip
	.section .text.stbi__vertical_flip,"ax",@progbits
	.globl stbi__vertical_flip
	.type stbi__vertical_flip,@function
stbi__vertical_flip:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2104
	mov eax, edx
	mov dword ptr [rbp - 44], esi
	mov qword ptr [rbp - 80], rdi
	mov dword ptr [rbp - 60], edx
	sar eax
	test eax, eax
	jle .L13748b
	movsxd rcx, dword ptr [rbp - 44]
	mov eax, eax
	lea r12, [rbp - 2144]
	mov qword ptr [rbp - 88], rax
	xor eax, eax
	mov qword ptr [rbp - 56], rax
	shl rcx, 2
	mov qword ptr [rbp - 72], rcx
	jmp .L137408
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1373f0:
	mov rcx, qword ptr [rbp - 56]
	inc rcx
	mov rax, rcx
	mov qword ptr [rbp - 56], rcx
	cmp rcx, qword ptr [rbp - 88]
	je .L13748b
.L137408:
	cmp dword ptr [rbp - 44], 0
	je .L1373f0
	mov rcx, qword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 72]
	mov eax, ecx
	mov rbx, r15
	not eax
	add eax, dword ptr [rbp - 60]
	imul rbx, rcx
	movsxd r13, eax
	mov rax, qword ptr [rbp - 80]
	imul r13, r15
	add rbx, rax
	add r13, rax
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L137440:
	cmp r15, 2048
	mov r14d, 2048
	mov rdi, r12
	mov rsi, rbx
	cmovb r14, r15
	mov rdx, r14
	call memcpy_import
	mov rdi, rbx
	mov rsi, r13
	mov rdx, r14
	call memcpy_import
	mov rdi, r13
	mov rsi, r12
	mov rdx, r14
	call memcpy_import
	add rbx, r14
	add r13, r14
	sub r15, r14
	jne .L137440
	jmp .L1373f0
.L13748b:
	add rsp, 2104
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
	.size stbi__vertical_flip, . - stbi__vertical_flip
.endif

// Returns the position of the highest set bit.
.ifndef FROM_C_stbi__high_bit
	.section .text.stbi__high_bit,"ax",@progbits
	.globl stbi__high_bit
	.type stbi__high_bit,@function
stbi__high_bit:
	test edi, edi
	je .L1374f6
	mov eax, edi
	xor ecx, ecx
	shr eax, 16
	cmp edi, 65536
	cmovb eax, edi
	setae cl
	mov esi, eax
	shl ecx, 4
	shr esi, 8
	cmp eax, 256
	lea edx, [rcx + 8]
	cmovb esi, eax
	cmovb edx, ecx
	mov edi, esi
	lea ecx, [rdx + 4]
	shr edi, 4
	cmp esi, 16
	cmovb edi, esi
	cmovb ecx, edx
	mov edx, edi
	lea eax, [rcx + 2]
	shr edx, 2
	cmp edi, 4
	cmovb edx, edi
	cmovb eax, ecx
	cmp edx, 2
	sbb eax, -1
	ret
.L1374f6:
	mov eax, 4294967295
	ret
	int3
	int3
	int3
	int3
	.size stbi__high_bit, . - stbi__high_bit
.endif

// Counts the set bits of a value.
.ifndef FROM_C_stbi__bitcount
	.section .text.stbi__bitcount,"ax",@progbits
	.globl stbi__bitcount
	.type stbi__bitcount,@function
stbi__bitcount:
	mov eax, edi
	shr edi
	and eax, 1431655765
	and edi, 1431655765
	add edi, eax
	mov eax, edi
	shr edi, 2
	and eax, 858993459
	and edi, 858993459
	add edi, eax
	mov eax, edi
	shr eax, 4
	add eax, edi
	and eax, 252645135
	mov ecx, eax
	shr ecx, 8
	add ecx, eax
	mov eax, ecx
	shr eax, 16
	add eax, ecx
	movzx eax, al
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
	.size stbi__bitcount, . - stbi__bitcount
.endif

// Performs the inverse cosine transform of a JPEG block with vector instructions.
.ifndef FROM_C_stbi__idct_simd
	.section .text.stbi__idct_simd,"ax",@progbits
	.globl stbi__idct_simd
	.type stbi__idct_simd,@function
stbi__idct_simd:
	sub rsp, 88
	vmovdqa xmm5, xmmword ptr [rdx + 32]
	vmovdqa xmm7, xmmword ptr [rdx + 96]
	vmovdqa xmm3, xmmword ptr [rdx]
	vmovdqa xmm6, xmmword ptr [rdx + 64]
	vmovdqa xmm1, xmmword ptr [rdx + 48]
	vmovdqa xmm4, xmmword ptr [rdx + 112]
	vmovdqa xmm0, xmmword ptr [rdx + 16]
	vmovdqa xmm2, xmmword ptr [rdx + 80]
	vpbroadcastd xmm9, dword ptr [rip + stb_image_int_16c67c]
	movsxd rax, esi
	vpunpcklwd xmm8, xmm5, xmm7
	vpunpckhwd xmm5, xmm5, xmm7
	vpbroadcastd xmm7, dword ptr [rip + stb_image_int_16c840]
	vpaddw xmm11, xmm6, xmm3
	vpsubw xmm3, xmm3, xmm6
	vpunpcklwd xmm6, xmm4, xmm1
	vmovdqa xmmword ptr [rsp + 64], xmm9
	vmovdqa xmmword ptr [rsp - 96], xmm8
	vmovdqa xmmword ptr [rsp - 80], xmm5
	vmovdqa xmmword ptr [rsp - 64], xmm3
	vpunpckhwd xmm3, xmm4, xmm1
	vpunpcklwd xmm8, xmm2, xmm0
	vpaddw xmm1, xmm2, xmm1
	vpmaddwd xmm10, xmm8, xmm9
	vpmaddwd xmm5, xmm6, xmm7
	vmovdqa xmm13, xmm7
	vmovdqa xmmword ptr [rsp + 48], xmm7
	vpunpckhwd xmm7, xmm2, xmm0
	vpbroadcastd xmm2, dword ptr [rip + stb_image_int_16c7a4]
	vpaddw xmm0, xmm4, xmm0
	vpunpcklwd xmm12, xmm0, xmm1
	vpunpckhwd xmm0, xmm0, xmm1
	vpmaddwd xmm1, xmm12, xmm2
	vmovdqa xmmword ptr [rsp - 48], xmm2
	vpmaddwd xmm2, xmm0, xmm2
	vpaddd xmm4, xmm10, xmm1
	vpaddd xmm10, xmm1, xmm5
	vpmaddwd xmm1, xmm9, xmm7
	vpbroadcastd xmm5, dword ptr [rip + stb_image_int_16c560]
	vmovdqa xmmword ptr [rsp - 128], xmm4
	vpaddd xmm14, xmm2, xmm1
	vpmaddwd xmm1, xmm13, xmm3
	vpbroadcastd xmm13, dword ptr [rip + stb_image_int_16c678]
	vpaddd xmm9, xmm2, xmm1
	vpbroadcastd xmm2, dword ptr [rip + stb_image_int_16c940]
	vmovdqa xmmword ptr [rsp + 16], xmm5
	vpmaddwd xmm1, xmm13, xmm6
	vpmaddwd xmm6, xmm8, xmm5
	vpmaddwd xmm3, xmm13, xmm3
	vmovdqa xmmword ptr [rsp], xmm13
	vpxor xmm13, xmm13, xmm13
	vpmaddwd xmm8, xmm12, xmm2
	vpmaddwd xmm0, xmm0, xmm2
	vmovdqa xmmword ptr [rsp + 32], xmm2
	vpaddd xmm1, xmm8, xmm1
	vpaddd xmm4, xmm8, xmm6
	vpmaddwd xmm6, xmm7, xmm5
	vpbroadcastd xmm8, dword ptr [rip + stb_image_int_16c7e4]
	vmovdqa xmm5, xmmword ptr [rsp - 96]
	vpaddd xmm15, xmm0, xmm3
	vmovdqa xmmword ptr [rsp - 112], xmm1
	vpaddd xmm3, xmm0, xmm6
	vpunpcklwd xmm0, xmm13, xmm11
	vpsrad xmm7, xmm0, 4
	vpmaddwd xmm1, xmm8, xmm5
	vpsubd xmm0, xmm7, xmm1
	vmovdqa xmmword ptr [rsp - 16], xmm0
	vpbroadcastd xmm0, dword ptr [rip + stb_image_int_16c5cc]
	vpaddd xmm7, xmm7, xmm0
	vpaddd xmm2, xmm1, xmm7
	vpunpckhwd xmm7, xmm13, xmm11
	vpsrad xmm11, xmm7, 4
	vmovdqa xmm7, xmmword ptr [rsp - 80]
	vpmaddwd xmm1, xmm8, xmm7
	vpsubd xmm6, xmm11, xmm1
	vpaddd xmm11, xmm11, xmm0
	vpaddd xmm1, xmm11, xmm1
	vpaddd xmm11, xmm4, xmm2
	vpsubd xmm2, xmm2, xmm4
	vmovdqa xmmword ptr [rsp - 32], xmm6
	vpaddd xmm4, xmm3, xmm1
	vpsubd xmm3, xmm1, xmm3
	vpsrad xmm1, xmm11, 10
	vpbroadcastd xmm11, dword ptr [rip + stb_image_int_16c720]
	vpsrad xmm2, xmm2, 10
	vpsrad xmm4, xmm4, 10
	vpsrad xmm3, xmm3, 10
	vpackssdw xmm6, xmm1, xmm4
	vmovdqa xmm1, xmmword ptr [rsp - 64]
	vpackssdw xmm12, xmm2, xmm3
	vpmaddwd xmm2, xmm11, xmm5
	vmovdqa xmm5, xmmword ptr [rsp - 128]
	vpunpcklwd xmm4, xmm13, xmm1
	vpsrad xmm4, xmm4, 4
	vpsubd xmm3, xmm4, xmm2
	vpaddd xmm4, xmm4, xmm0
	vpaddd xmm2, xmm2, xmm4
	vpmaddwd xmm4, xmm11, xmm7
	vpunpckhwd xmm7, xmm13, xmm1
	vpaddd xmm3, xmm3, xmm0
	vpsrad xmm7, xmm7, 4
	vpsubd xmm1, xmm7, xmm4
	vpaddd xmm7, xmm7, xmm0
	vpaddd xmm4, xmm4, xmm7
	vpaddd xmm7, xmm10, xmm2
	vpsubd xmm10, xmm2, xmm10
	vpaddd xmm1, xmm1, xmm0
	vpaddd xmm2, xmm9, xmm4
	vpsubd xmm4, xmm4, xmm9
	vpsrad xmm7, xmm7, 10
	vpaddd xmm9, xmm14, xmm1
	vpsubd xmm1, xmm1, xmm14
	vpsrad xmm2, xmm2, 10
	vpsrad xmm4, xmm4, 10
	vpsrad xmm1, xmm1, 10
	vpsrad xmm9, xmm9, 10
	vpackssdw xmm2, xmm7, xmm2
	vpsrad xmm7, xmm10, 10
	vpackssdw xmm4, xmm7, xmm4
	vpaddd xmm7, xmm5, xmm3
	vpsubd xmm3, xmm3, xmm5
	vmovdqa xmm5, xmmword ptr [rsp - 112]
	vpsrad xmm3, xmm3, 10
	vpsrad xmm7, xmm7, 10
	vpackssdw xmm1, xmm3, xmm1
	vpaddd xmm3, xmm0, xmmword ptr [rsp - 16]
	vpaddd xmm0, xmm0, xmmword ptr [rsp - 32]
	vpackssdw xmm7, xmm7, xmm9
	vpaddd xmm9, xmm5, xmm3
	vpsubd xmm3, xmm3, xmm5
	vpaddd xmm10, xmm15, xmm0
	vpsubd xmm0, xmm0, xmm15
	vpunpcklwd xmm5, xmm2, xmm1
	vpunpckhwd xmm1, xmm2, xmm1
	vpunpcklwd xmm2, xmm7, xmm4
	vpunpckhwd xmm4, xmm7, xmm4
	vpsrad xmm9, xmm9, 10
	vpsrad xmm10, xmm10, 10
	vpsrad xmm3, xmm3, 10
	vpsrad xmm0, xmm0, 10
	vpackssdw xmm0, xmm3, xmm0
	vpackssdw xmm9, xmm9, xmm10
	vpunpcklwd xmm3, xmm6, xmm0
	vpunpckhwd xmm0, xmm6, xmm0
	vpunpckhwd xmm6, xmm9, xmm12
	vpunpcklwd xmm7, xmm9, xmm12
	vpunpcklwd xmm9, xmm3, xmm2
	vpunpckhwd xmm2, xmm3, xmm2
	vpunpcklwd xmm3, xmm5, xmm7
	vpunpckhwd xmm5, xmm5, xmm7
	vpunpcklwd xmm7, xmm0, xmm4
	vpunpcklwd xmm10, xmm1, xmm6
	vpunpckhwd xmm4, xmm0, xmm4
	vpunpckhwd xmm6, xmm1, xmm6
	vpunpcklwd xmm0, xmm9, xmm3
	vpunpckhwd xmm3, xmm9, xmm3
	vpunpcklwd xmm9, xmm2, xmm5
	vpunpckhwd xmm1, xmm2, xmm5
	vpunpcklwd xmm2, xmm4, xmm6
	vpunpckhwd xmm15, xmm4, xmm6
	vpunpcklwd xmm5, xmm7, xmm10
	vpunpckhwd xmm14, xmm7, xmm10
	vpunpcklwd xmm4, xmm9, xmm2
	vpunpckhwd xmm6, xmm9, xmm2
	vpmaddwd xmm2, xmm11, xmm4
	vpmaddwd xmm9, xmm8, xmm6
	vmovdqa xmmword ptr [rsp - 80], xmm2
	vpmaddwd xmm2, xmm11, xmm6
	vpaddw xmm6, xmm0, xmm5
	vpsubw xmm0, xmm0, xmm5
	vpunpckhwd xmm5, xmm15, xmm1
	vpmaddwd xmm11, xmm8, xmm4
	vpunpckhwd xmm8, xmm14, xmm3
	vpunpckhwd xmm12, xmm13, xmm0
	vpsrad xmm12, xmm12, 4
	vmovdqa xmmword ptr [rsp - 64], xmm2
	vpunpcklwd xmm2, xmm13, xmm6
	vmovdqa xmmword ptr [rsp - 128], xmm2
	vpunpckhwd xmm2, xmm13, xmm6
	vmovdqa xmmword ptr [rsp - 112], xmm2
	vpunpcklwd xmm2, xmm13, xmm0
	vpunpcklwd xmm0, xmm15, xmm1
	vpaddw xmm1, xmm14, xmm1
	vmovdqa xmmword ptr [rsp - 96], xmm2
	vmovdqa xmm2, xmmword ptr [rsp]
	vpmaddwd xmm10, xmm0, xmm2
	vpmaddwd xmm13, xmm5, xmm2
	vmovdqa xmm2, xmmword ptr [rsp + 48]
	vpmaddwd xmm6, xmm0, xmm2
	vpmaddwd xmm7, xmm5, xmm2
	vmovdqa xmm2, xmmword ptr [rsp + 64]
	vmovdqa xmm0, xmmword ptr [rsp + 16]
	vpunpcklwd xmm5, xmm14, xmm3
	vpaddw xmm3, xmm15, xmm3
	vpmaddwd xmm4, xmm5, xmm2
	vpmaddwd xmm5, xmm5, xmm0
	vpmaddwd xmm2, xmm8, xmm2
	vpmaddwd xmm0, xmm8, xmm0
	vpunpcklwd xmm8, xmm3, xmm1
	vpunpckhwd xmm1, xmm3, xmm1
	vmovdqa xmm3, xmmword ptr [rsp + 32]
	vpmaddwd xmm14, xmm8, xmm3
	vpmaddwd xmm15, xmm1, xmm3
	vmovdqa xmm3, xmmword ptr [rsp - 48]
	vpmaddwd xmm8, xmm8, xmm3
	vpmaddwd xmm1, xmm1, xmm3
	vpaddd xmm3, xmm8, xmm4
	vpaddd xmm6, xmm8, xmm6
	vpaddd xmm8, xmm1, xmm2
	vpaddd xmm2, xmm1, xmm7
	vpaddd xmm7, xmm14, xmm5
	vpaddd xmm5, xmm15, xmm0
	vmovdqa xmm0, xmmword ptr [rsp - 128]
	vpaddd xmm1, xmm14, xmm10
	vpbroadcastd xmm10, dword ptr [rip + stb_image_int_16c564]
	vmovdqa xmmword ptr [rsp - 48], xmm1
	vpaddd xmm1, xmm15, xmm13
	vpsrad xmm13, xmm0, 4
	vmovdqa xmm0, xmmword ptr [rsp - 112]
	vpsubd xmm4, xmm13, xmm11
	vpaddd xmm13, xmm13, xmm10
	vpaddd xmm13, xmm11, xmm13
	vpaddd xmm4, xmm10, xmm4
	vpsrad xmm14, xmm0, 4
	vmovdqa xmm0, xmmword ptr [rsp - 96]
	vpsubd xmm11, xmm14, xmm9
	vpaddd xmm14, xmm14, xmm10
	vpaddd xmm9, xmm9, xmm14
	vpaddd xmm14, xmm13, xmm7
	vpsubd xmm7, xmm13, xmm7
	vpaddd xmm13, xmm9, xmm5
	vpsubd xmm5, xmm9, xmm5
	vpsrad xmm9, xmm14, 17
	vpsrad xmm7, xmm7, 17
	vpsrad xmm13, xmm13, 17
	vpsrad xmm5, xmm5, 17
	vpackssdw xmm9, xmm9, xmm13
	vpackssdw xmm5, xmm7, xmm5
	vpsrad xmm13, xmm0, 4
	vmovdqa xmm0, xmmword ptr [rsp - 80]
	vpsubd xmm7, xmm13, xmm0
	vpaddd xmm13, xmm13, xmm10
	vpaddd xmm13, xmm13, xmm0
	vmovdqa xmm0, xmmword ptr [rsp - 64]
	vpaddd xmm15, xmm13, xmm6
	vpsubd xmm6, xmm13, xmm6
	vpsrad xmm6, xmm6, 17
	vpsubd xmm14, xmm12, xmm0
	vpaddd xmm12, xmm12, xmm10
	vpaddd xmm12, xmm12, xmm0
	vmovdqa xmm0, xmmword ptr [rsp - 48]
	vpaddd xmm13, xmm12, xmm2
	vpsubd xmm12, xmm12, xmm2
	vpsrad xmm2, xmm15, 17
	vpsrad xmm13, xmm13, 17
	vpackssdw xmm2, xmm2, xmm13
	vpackuswb xmm2, xmm9, xmm2
	vpsrad xmm9, xmm12, 17
	vpackssdw xmm6, xmm6, xmm9
	vpackuswb xmm5, xmm6, xmm5
	vpaddd xmm6, xmm10, xmm7
	vpaddd xmm7, xmm14, xmm10
	vpaddd xmm9, xmm3, xmm6
	vpsubd xmm3, xmm6, xmm3
	vpaddd xmm6, xmm8, xmm7
	vpsubd xmm7, xmm7, xmm8
	vpsrad xmm3, xmm3, 17
	vpsrad xmm7, xmm7, 17
	vpsrad xmm8, xmm9, 17
	vpsrad xmm6, xmm6, 17
	vpackssdw xmm3, xmm3, xmm7
	vpaddd xmm7, xmm11, xmm10
	vpackssdw xmm6, xmm8, xmm6
	vpaddd xmm8, xmm0, xmm4
	vpsubd xmm0, xmm4, xmm0
	vpaddd xmm4, xmm1, xmm7
	vpsubd xmm1, xmm7, xmm1
	vpsrad xmm7, xmm8, 17
	vpsrad xmm0, xmm0, 17
	vpsrad xmm4, xmm4, 17
	vpsrad xmm1, xmm1, 17
	vpackssdw xmm4, xmm7, xmm4
	vpackssdw xmm0, xmm0, xmm1
	vpackuswb xmm0, xmm0, xmm3
	vpackuswb xmm4, xmm6, xmm4
	vpunpcklbw xmm1, xmm2, xmm0
	vpunpckhbw xmm0, xmm2, xmm0
	vpunpcklbw xmm2, xmm4, xmm5
	vpunpckhbw xmm3, xmm4, xmm5
	vpunpcklbw xmm4, xmm1, xmm2
	vpunpckhbw xmm1, xmm1, xmm2
	vpunpcklbw xmm2, xmm0, xmm3
	vpunpckhbw xmm0, xmm0, xmm3
	vpunpcklbw xmm3, xmm4, xmm2
	vpunpckhbw xmm2, xmm4, xmm2
	vmovq qword ptr [rdi], xmm3
	vpextrq qword ptr [rdi + rax], xmm3, 1
	add rdi, rax
	vpunpcklbw xmm3, xmm1, xmm0
	vpunpckhbw xmm0, xmm1, xmm0
	vmovq qword ptr [rax + rdi], xmm2
	add rdi, rax
	vpextrq qword ptr [rax + rdi], xmm2, 1
	add rdi, rax
	vmovq qword ptr [rax + rdi], xmm3
	add rdi, rax
	vpextrq qword ptr [rax + rdi], xmm3, 1
	add rdi, rax
	vmovq qword ptr [rax + rdi], xmm0
	add rdi, rax
	vpextrq qword ptr [rax + rdi], xmm0, 1
	add rsp, 88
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
	.size stbi__idct_simd, . - stbi__idct_simd
.endif

// Converts a row of YCbCr samples to RGBA.
.ifndef FROM_C_stbi__YCbCr_to_RGB_simd
	.section .text.stbi__YCbCr_to_RGB_simd,"ax",@progbits
	.globl stbi__YCbCr_to_RGB_simd
	.type stbi__YCbCr_to_RGB_simd,@function
stbi__YCbCr_to_RGB_simd:
	push rbp
	push r15
	push r14
	push r12
	push rbx
	xor r10d, r10d
	cmp r9d, 4
	jne .L137c1a
	cmp r8d, 8
	jl .L137c1a
	vpbroadcastb xmm0, byte ptr [rip + stb_image_byte_1bce22]
	vpbroadcastw xmm2, word ptr [rip + stb_image_short_1bce24]
	vpbroadcastw xmm3, word ptr [rip + stb_image_short_1bce26]
	vpbroadcastw xmm4, word ptr [rip + stb_image_short_1bce28]
	vpbroadcastw xmm5, word ptr [rip + stb_image_short_1bce2a]
	vpbroadcastw xmm6, word ptr [rip + stb_image_short_1bce2c]
	mov eax, r8d
	xor r10d, r10d
	vpxor xmm1, xmm1, xmm1
	nop
.L137b80:
	vmovq xmm9, qword ptr [rdx + r10]
	vmovq xmm8, qword ptr [rcx + r10]
	vmovq xmm7, qword ptr [rsi + r10]
	mov r11, r10
	add r10, 8
	add r11, 15
	vpxor xmm9, xmm9, xmm0
	vpxor xmm8, xmm8, xmm0
	vpunpcklbw xmm7, xmm0, xmm7
	vpunpcklbw xmm9, xmm1, xmm9
	vpunpcklbw xmm8, xmm1, xmm8
	vpsrlw xmm7, xmm7, 4
	vpmulhw xmm11, xmm9, xmm3
	vpmulhw xmm10, xmm8, xmm2
	vpmulhw xmm9, xmm9, xmm4
	vpmulhw xmm8, xmm8, xmm5
	vpaddw xmm11, xmm11, xmm7
	vpaddw xmm10, xmm10, xmm7
	vpaddw xmm7, xmm9, xmm7
	vpaddw xmm8, xmm11, xmm8
	vpsraw xmm9, xmm10, 4
	vpsraw xmm7, xmm7, 4
	vpsraw xmm8, xmm8, 4
	vpackuswb xmm7, xmm9, xmm7
	vpackuswb xmm8, xmm8, xmm6
	vpunpcklbw xmm9, xmm7, xmm8
	vpunpckhbw xmm7, xmm7, xmm8
	vpunpcklwd xmm8, xmm9, xmm7
	vpunpckhwd xmm7, xmm9, xmm7
	vmovdqu xmmword ptr [rdi], xmm8
	vmovdqu xmmword ptr [rdi + 16], xmm7
	add rdi, 32
	cmp r11, rax
	jb .L137b80
.L137c1a:
	cmp r10d, r8d
	jge .L137cff
	movsxd rax, r9d
	mov r9d, r10d
	mov r8d, r8d
	add rdi, 3
	mov r10d, 255
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L137c40:
	movzx ebx, byte ptr [rcx + r9]
	movzx ebp, byte ptr [rdx + r9]
	movzx r11d, byte ptr [rsi + r9]
	add ebx, -128
	add ebp, -128
	shl r11d, 20
	imul r14d, ebx, 1470208
	imul ebx, ebx, 4294218496
	imul r15d, ebp, 4294606336
	lea ebx, [rbx + r11 + 524288]
	and r15d, 4294901760
	lea r14d, [r14 + r11 + 524288]
	add r15d, ebx
	imul ebx, ebp, 1858048
	mov ebp, r15d
	sar ebp, 20
	lea r11d, [rbx + r11 + 524288]
	mov ebx, r14d
	sar r14d, 31
	sar ebx, 20
	mov r12d, r11d
	andn ebx, r14d, ebx
	sar r12d, 20
	cmp ebx, 255
	cmovge ebx, r10d
	sar r15d, 31
	andn ebp, r15d, ebp
	mov byte ptr [rdi - 3], bl
	cmp ebp, 255
	cmovge ebp, r10d
	sar r11d, 31
	andn r11d, r11d, r12d
	mov byte ptr [rdi - 2], bpl
	cmp r11d, 255
	cmovge r11d, r10d
	inc r9
	mov byte ptr [rdi - 1], r11b
	mov byte ptr [rdi], -1
	add rdi, rax
	cmp r8, r9
	jne .L137c40
.L137cff:
	pop rbx
	pop r12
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
	.globl inside_137d10
inside_137d10:
	mov rax, rdi
	movzx r8d, byte ptr [rsi]
	movzx edi, byte ptr [rdx]
	cmp ecx, 1
	jne .L137d36
	movzx ecx, r8w
	movzx edx, di
	lea ecx, [rcx + 2*rcx]
	lea ecx, [rdx + rcx + 2]
	shr ecx, 2
	mov byte ptr [rax + 1], cl
	mov byte ptr [rax], cl
	ret
.L137d36:
	movzx r8d, r8w
	movzx r10d, di
	lea edi, [rcx - 1]
	lea r8d, [r8 + 2*r8]
	add r10d, r8d
	and edi, -8
	jle .L137e1a
	vpbroadcastw xmm0, word ptr [rip + stb_image_short_1bce2e]
	mov edi, edi
	xor r11d, r11d
	mov r8d, r10d
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L137d70:
	vpmovzxbw xmm1, qword ptr [rdx + r11]
	vpmovzxbw xmm2, qword ptr [rsi + r11]
	movzx r9d, byte ptr [rdx + r11 + 8]
	vpsubw xmm1, xmm1, xmm2
	vpsllw xmm2, xmm2, 2
	vpaddw xmm1, xmm2, xmm1
	vpslldq xmm2, xmm1, 2
	vpsrldq xmm3, xmm1, 2
	vpsllw xmm4, xmm1, 2
	vpinsrw xmm2, xmm2, r8d, 0
	movzx r8d, byte ptr [rsi + r11 + 8]
	vpaddw xmm4, xmm4, xmm0
	vpsubw xmm2, xmm2, xmm1
	vpaddw xmm2, xmm2, xmm4
	lea r8d, [r8 + 2*r8]
	add r9d, r8d
	vpinsrw xmm3, xmm3, r9d, 7
	vpsubw xmm1, xmm3, xmm1
	vpaddw xmm1, xmm1, xmm4
	vpunpcklwd xmm3, xmm2, xmm1
	vpunpckhwd xmm1, xmm2, xmm1
	vpsrlw xmm2, xmm3, 4
	vpsrlw xmm1, xmm1, 4
	vpackuswb xmm1, xmm2, xmm1
	vmovdqu xmmword ptr [rax + 2*r11], xmm1
	movzx r9d, byte ptr [rsi + r11 + 7]
	movzx r8d, byte ptr [rdx + r11 + 7]
	add r11, 8
	lea r9d, [r9 + 2*r9]
	add r8d, r9d
	cmp r11, rdi
	jb .L137d70
	movzx edi, byte ptr [rsi + r11]
	movzx r9d, byte ptr [rdx + r11]
	lea r10d, [rdi + 2*rdi]
	add r10d, r9d
	jmp .L137e20
.L137e1a:
	xor r11d, r11d
	mov r8d, r10d
.L137e20:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	lea edi, [r10 + 2*r10]
	mov r14d, r11d
	lea edi, [r8 + rdi + 8]
	mov r8d, r11d
	shr edi, 4
	or r8d, 1
	mov byte ptr [rax + 2*r14], dil
	cmp r8d, ecx
	jge .L137ebb
	mov r9, r14
	mov r8d, ecx
	lea rdi, [r14 + 1]
	not r9
	add r9, r8
	cmp r9, 32
	jae .L137ed9
.L137e5f:
	lea r9, [rdi + rdi]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L137e70:
	movzx r11d, byte ptr [rsi + rdi]
	movzx ebx, byte ptr [rdx + rdi]
	mov r14d, r9d
	inc rdi
	add r9, 2
	and r14d, -2
	lea r11d, [r11 + 2*r11]
	add ebx, r11d
	lea r11d, [r10 + 2*r10]
	lea r11d, [r11 + rbx + 8]
	shr r11d, 4
	mov byte ptr [rax + r14 - 1], r11b
	lea r11d, [rbx + 2*rbx]
	lea r10d, [r10 + r11 + 8]
	shr r10d, 4
	mov byte ptr [rax + r14], r10b
	mov r10d, ebx
	cmp r8, rdi
	jne .L137e70
	jmp .L137ebe
.L137ebb:
	mov ebx, r10d
.L137ebe:
	add ebx, 2
	movsxd rcx, ecx
	shr ebx, 2
	mov byte ptr [rax + 2*rcx - 1], bl
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L137ed9:
	mov rbx, r8
	lea r15d, [r11 + r11 + 2]
	sub rbx, r14
	lea r12, [rax + r15]
	lea r13, [r12 + 2*rbx - 4]
	cmp r13, r12
	jb .L137e5f
	lea r15, [rax + r15 - 1]
	lea r12, [r12 + 2*rbx - 5]
	cmp r12, r15
	jb .L137e5f
	mov ebp, 2147483646
	add rbx, -2
	sub ebp, r11d
	mov r15d, ebx
	and r15d, 2147483647
	and ebp, 2147483647
	cmp ebp, r15d
	jb .L137e5f
	cmp rbx, 2147483647
	ja .L137e5f
	lea r12d, [r11 + 1]
	lea r11d, [r11 + r11 + 2]
	lea rbx, [rsi + rdi]
	lea r15, [rsi + r8]
	lea rbp, [rdx + r8]
	and r12d, 2147483647
	lea r13, [rax + r11 - 1]
	add r12, r8
	add r12, r12
	sub r12, r14
	sub r12, r14
	lea r11, [r12 + rax - 3]
	lea r12, [rdx + rdi]
	cmp rbx, r11
	setb bl
	cmp r13, r15
	setb r15b
	cmp r12, r11
	setb r11b
	cmp r13, rbp
	setb bpl
	test bl, r15b
	jne .L137e5f
	and r11b, bpl
	jne .L137e5f
	vmovd xmm0, r10d
	vpbroadcastd ymm1, dword ptr [rip + stb_image_int_16c8e8]
	vpbroadcastd ymm2, dword ptr [rip + stb_image_int_16c590]
	mov r11, r9
	lea r10, [rsi + r14 + 1]
	lea rbx, [rdx + r14 + 1]
	lea r14, [r14 + r14 + 2]
	xor r15d, r15d
	and r11, -32
	add rdi, r11
	vpbroadcastd ymm3, xmm0
	vpbroadcastd ymm0, dword ptr [rip + stb_image_int_16c73c]
	nop
.L137fe0:
	vpmovzxbd ymm6, qword ptr [r10 + r15]
	vpmovzxbd ymm7, qword ptr [r10 + r15 + 8]
	vpmovzxbd ymm4, qword ptr [r10 + r15 + 24]
	vpmovzxbd ymm8, qword ptr [rbx + r15]
	vpmovzxbd ymm9, qword ptr [rbx + r15 + 8]
	vpmovzxbd ymm5, qword ptr [r10 + r15 + 16]
	vpmovzxbd ymm11, qword ptr [rbx + r15 + 16]
	mov r12d, r14d
	add r14, 64
	and r12d, -2
	vpmaddwd ymm6, ymm6, ymm0
	vpmaddwd ymm7, ymm7, ymm0
	vpmaddwd ymm10, ymm4, ymm0
	vpmaddwd ymm5, ymm5, ymm0
	vpaddd ymm4, ymm8, ymm6
	vpaddd ymm6, ymm9, ymm7
	vpmovzxbd ymm7, qword ptr [rbx + r15 + 24]
	vpaddd ymm8, ymm11, ymm5
	add r15, 32
	vperm2i128 ymm5, ymm3, ymm4, 33
	vperm2i128 ymm9, ymm6, ymm8, 33
	vpaddd ymm3, ymm10, ymm7
	vperm2i128 ymm7, ymm4, ymm6, 33
	vperm2i128 ymm10, ymm8, ymm3, 33
	vpalignr ymm5, ymm4, ymm5, 12
	vpalignr ymm9, ymm8, ymm9, 12
	vpaddd ymm14, ymm5, ymm4
	vpaddd ymm13, ymm5, ymm5
	vpaddd ymm11, ymm9, ymm9
	vpmaddwd ymm4, ymm4, ymm0
	vpaddd ymm13, ymm14, ymm13
	vpaddd ymm13, ymm13, ymm1
	vpsrld ymm13, ymm13, 4
	vpaddd ymm4, ymm4, ymm1
	vpand ymm13, ymm13, ymm2
	vpaddd ymm4, ymm5, ymm4
	vpalignr ymm7, ymm6, ymm7, 12
	vpsrld ymm4, ymm4, 4
	vpaddd ymm14, ymm7, ymm6
	vpaddd ymm12, ymm7, ymm7
	vpalignr ymm10, ymm3, ymm10, 12
	vpmaddwd ymm6, ymm6, ymm0
	vpand ymm4, ymm4, ymm2
	vpaddd ymm12, ymm14, ymm12
	vpaddd ymm14, ymm9, ymm8
	vpaddd ymm15, ymm10, ymm10
	vpmaddwd ymm8, ymm8, ymm0
	vpaddd ymm11, ymm14, ymm11
	vpaddd ymm14, ymm10, ymm3
	vpaddd ymm12, ymm12, ymm1
	vpaddd ymm14, ymm14, ymm15
	vpmaddwd ymm15, ymm3, ymm0
	vpaddd ymm11, ymm11, ymm1
	vpsrld ymm12, ymm12, 4
	vpaddd ymm14, ymm14, ymm1
	vpsrld ymm11, ymm11, 4
	vpaddd ymm6, ymm6, ymm1
	vpand ymm12, ymm12, ymm2
	vpaddd ymm8, ymm8, ymm1
	vpsrld ymm14, ymm14, 4
	vpaddd ymm6, ymm7, ymm6
	vpand ymm11, ymm11, ymm2
	vpackusdw ymm5, ymm13, ymm12
	vpaddd ymm8, ymm9, ymm8
	vpand ymm9, ymm14, ymm2
	vpsrld ymm6, ymm6, 4
	vpermq ymm5, ymm5, 216
	vpaddd ymm15, ymm15, ymm1
	vpsrld ymm7, ymm8, 4
	vpackusdw ymm8, ymm11, ymm9
	vpand ymm6, ymm6, ymm2
	vpaddd ymm10, ymm10, ymm15
	vpand ymm7, ymm7, ymm2
	vpackusdw ymm4, ymm4, ymm6
	vpermq ymm8, ymm8, 216
	vpsrld ymm9, ymm10, 4
	vpermq ymm4, ymm4, 216
	vpand ymm9, ymm9, ymm2
	vpackuswb ymm5, ymm5, ymm8
	vpackusdw ymm7, ymm7, ymm9
	vpermq ymm7, ymm7, 216
	vpackuswb ymm4, ymm4, ymm7
	vpunpcklbw ymm6, ymm5, ymm4
	vpunpckhbw ymm4, ymm5, ymm4
	vmovdqu ymmword ptr [rax + r12 + 31], ymm4
	vmovdqu ymmword ptr [rax + r12 - 1], ymm6
	cmp r11, r15
	jne .L137fe0
	vextracti128 xmm0, ymm3, 1
	vpextrd r10d, xmm0, 3
	mov ebx, r10d
	cmp r9, r11
	jne .L137e5f
	jmp .L137ebe
	int3
	int3
	int3
	.size stbi__YCbCr_to_RGB_simd, . - stbi__YCbCr_to_RGB_simd
.endif

// Returns the input row unchanged for unscaled chroma.
.ifndef FROM_C_resample_row_1
	.section .text.resample_row_1,"ax",@progbits
	.globl resample_row_1
	.type resample_row_1,@function
resample_row_1:
	mov rax, rsi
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
	.globl inside_1381c0
inside_1381c0:
	mov rax, rdi
	test ecx, ecx
	jle .L138201
	mov edi, ecx
	cmp ecx, 16
	jae .L138205
	xor r8d, r8d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1381e0:
	movzx ecx, byte ptr [rsi + r8]
	movzx r9d, byte ptr [rdx + r8]
	lea ecx, [rcx + 2*rcx]
	lea ecx, [r9 + rcx + 2]
	shr ecx, 2
	mov byte ptr [rax + r8], cl
	inc r8
	cmp rdi, r8
	jne .L1381e0
.L138201:
	vzeroupper
	ret
.L138205:
	mov r9, rax
	xor r8d, r8d
	sub r9, rsi
	cmp r9, 32
	jb .L1381e0
	mov r9, rax
	sub r9, rdx
	cmp r9, 32
	jb .L1381e0
	cmp ecx, 32
	jae .L13829b
	xor r8d, r8d
.L138228:
	vpbroadcastw ymm0, word ptr [rip + stb_image_short_1bce32]
	vpbroadcastw ymm1, word ptr [rip + stb_image_short_1bce30]
	mov rcx, r8
	mov r8d, edi
	and r8d, 2147483632
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L138250:
	vpmovzxbw ymm2, xmmword ptr [rsi + rcx]
	vpmovzxbw ymm4, xmmword ptr [rdx + rcx]
	vpaddw ymm3, ymm2, ymm2
	vpaddw ymm2, ymm4, ymm2
	vpaddw ymm2, ymm2, ymm3
	vpaddw ymm2, ymm2, ymm0
	vpsrlw ymm2, ymm2, 2
	vpand ymm2, ymm2, ymm1
	vextracti128 xmm3, ymm2, 1
	vpackuswb xmm2, xmm2, xmm3
	vmovdqu xmmword ptr [rax + rcx], xmm2
	add rcx, 16
	cmp r8, rcx
	jne .L138250
	cmp r8, rdi
	jne .L1381e0
	jmp .L138201
.L13829b:
	vpbroadcastw ymm0, word ptr [rip + stb_image_short_1bce32]
	vpbroadcastw ymm1, word ptr [rip + stb_image_short_1bce30]
	mov r8d, edi
	xor ecx, ecx
	and r8d, 2147483616
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1382c0:
	vpmovzxbw ymm2, xmmword ptr [rsi + rcx]
	vpmovzxbw ymm3, xmmword ptr [rsi + rcx + 16]
	vpmovzxbw ymm5, xmmword ptr [rdx + rcx + 16]
	vpmovzxbw ymm6, xmmword ptr [rdx + rcx]
	vpaddw ymm4, ymm3, ymm3
	vpaddw ymm3, ymm5, ymm3
	vpaddw ymm7, ymm2, ymm2
	vpaddw ymm2, ymm6, ymm2
	vpaddw ymm2, ymm2, ymm7
	vpaddw ymm3, ymm3, ymm4
	vpaddw ymm3, ymm3, ymm0
	vpaddw ymm2, ymm2, ymm0
	vpsrlw ymm2, ymm2, 2
	vpsrlw ymm3, ymm3, 2
	vpand ymm3, ymm3, ymm1
	vpand ymm2, ymm2, ymm1
	vpackuswb ymm2, ymm2, ymm3
	vpermq ymm2, ymm2, 216
	vmovdqu ymmword ptr [rax + rcx], ymm2
	add rcx, 32
	cmp r8, rcx
	jne .L1382c0
	cmp r8, rdi
	je .L138201
	test dil, 16
	je .L1381e0
	jmp .L138228
	int3
	int3
	int3
	int3
	.globl inside_138340
inside_138340:
	movzx edx, byte ptr [rsi]
	mov rax, rdi
	cmp ecx, 1
	jne .L138351
	mov byte ptr [rax + 1], dl
	mov byte ptr [rax], dl
	ret
.L138351:
	movzx edx, dl
	mov byte ptr [rax], dl
	movzx edx, dx
	movzx edi, byte ptr [rsi + 1]
	lea edx, [rdx + 2*rdx]
	lea edx, [rdi + rdx + 2]
	mov edi, 2
	shr edx, 2
	mov byte ptr [rax + 1], dl
	lea edx, [rcx - 1]
	cmp ecx, 3
	jl .L13865f
	mov edi, edx
	mov r10d, 1
	lea r8, [rdi - 1]
	cmp r8, 16
	jb .L138620
	mov r11d, ecx
	lea r9, [rax + 2]
	add r11, rsi
	cmp r9, r11
	jae .L1383ad
	lea r9, [rax + 2*rdi]
	cmp r9, rsi
	ja .L138620
.L1383ad:
	cmp r8, 32
	jae .L1384a6
	xor r9d, r9d
.L1383ba:
	vpbroadcastd ymm0, dword ptr [rip + stb_image_int_16c73c]
	vpbroadcastd ymm1, dword ptr [rip + stb_image_int_16c740]
	vpbroadcastd ymm2, dword ptr [rip + stb_image_int_16c590]
	mov r11, r8
	and r11, -16
	lea r10, [r11 + 1]
.L1383e0:
	vpmovzxbd ymm3, qword ptr [rsi + r9 + 1]
	vpmovzxbd ymm4, qword ptr [rsi + r9 + 9]
	vpmovzxbd ymm5, qword ptr [rsi + r9]
	vpmovzxbd ymm6, qword ptr [rsi + r9 + 8]
	vpmovzxbd ymm8, qword ptr [rsi + r9 + 2]
	vpmovzxbd ymm7, qword ptr [rsi + r9 + 10]
	vpmaddwd ymm4, ymm4, ymm0
	vpmaddwd ymm3, ymm3, ymm0
	vpaddd ymm3, ymm3, ymm1
	vpaddd ymm4, ymm4, ymm1
	vpaddd ymm6, ymm4, ymm6
	vpaddd ymm5, ymm3, ymm5
	vpaddd ymm4, ymm4, ymm7
	vpaddd ymm3, ymm8, ymm3
	vpsrld ymm5, ymm5, 2
	vpsrld ymm6, ymm6, 2
	vpsrld ymm3, ymm3, 2
	vpsrld ymm4, ymm4, 2
	vpand ymm6, ymm6, ymm2
	vpand ymm5, ymm5, ymm2
	vpand ymm4, ymm4, ymm2
	vpand ymm3, ymm3, ymm2
	vpackusdw ymm5, ymm5, ymm6
	vpackusdw ymm3, ymm3, ymm4
	vextracti128 xmm6, ymm5, 1
	vextracti128 xmm4, ymm3, 1
	vpackuswb xmm5, xmm5, xmm6
	vpackuswb xmm3, xmm3, xmm4
	vpshufd xmm5, xmm5, 216
	vpshufd xmm3, xmm3, 216
	vpunpcklbw xmm4, xmm5, xmm3
	vpunpckhbw xmm3, xmm5, xmm3
	vmovdqu xmmword ptr [rax + 2*r9 + 18], xmm3
	vmovdqu xmmword ptr [rax + 2*r9 + 2], xmm4
	add r9, 16
	cmp r11, r9
	jne .L1383e0
	cmp r8, r11
	jne .L138620
	jmp .L13865c
.L1384a6:
	vpbroadcastd ymm0, dword ptr [rip + stb_image_int_16c73c]
	vpbroadcastd ymm1, dword ptr [rip + stb_image_int_16c740]
	vpbroadcastd ymm2, dword ptr [rip + stb_image_int_16c590]
	mov r9, r8
	xor r10d, r10d
	and r9, -32
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1384d0:
	vpmovzxbd ymm5, qword ptr [rsi + r10 + 17]
	vpmovzxbd ymm6, qword ptr [rsi + r10 + 25]
	vpmovzxbd ymm9, qword ptr [rsi + r10 + 16]
	vpmovzxbd ymm10, qword ptr [rsi + r10 + 24]
	vpmovzxbd ymm3, qword ptr [rsi + r10 + 1]
	vpmovzxbd ymm4, qword ptr [rsi + r10 + 9]
	vpmovzxbd ymm7, qword ptr [rsi + r10]
	vpmovzxbd ymm8, qword ptr [rsi + r10 + 8]
	vpmovzxbd ymm13, qword ptr [rsi + r10 + 2]
	vpmovzxbd ymm11, qword ptr [rsi + r10 + 18]
	vpmovzxbd ymm12, qword ptr [rsi + r10 + 26]
	vpmaddwd ymm6, ymm6, ymm0
	vpmaddwd ymm5, ymm5, ymm0
	vpmaddwd ymm4, ymm4, ymm0
	vpmaddwd ymm3, ymm3, ymm0
	vpaddd ymm5, ymm5, ymm1
	vpaddd ymm6, ymm6, ymm1
	vpaddd ymm3, ymm3, ymm1
	vpaddd ymm4, ymm4, ymm1
	vpaddd ymm10, ymm10, ymm6
	vpaddd ymm9, ymm9, ymm5
	vpaddd ymm7, ymm3, ymm7
	vpaddd ymm8, ymm8, ymm4
	vpaddd ymm6, ymm12, ymm6
	vpaddd ymm5, ymm11, ymm5
	vpaddd ymm3, ymm13, ymm3
	vpsrld ymm9, ymm9, 2
	vpsrld ymm10, ymm10, 2
	vpsrld ymm7, ymm7, 2
	vpsrld ymm8, ymm8, 2
	vpsrld ymm3, ymm3, 2
	vpsrld ymm5, ymm5, 2
	vpsrld ymm6, ymm6, 2
	vpand ymm10, ymm10, ymm2
	vpand ymm9, ymm9, ymm2
	vpand ymm8, ymm8, ymm2
	vpand ymm7, ymm7, ymm2
	vpand ymm6, ymm6, ymm2
	vpand ymm5, ymm5, ymm2
	vpand ymm3, ymm3, ymm2
	vpackusdw ymm9, ymm9, ymm10
	vpmovzxbd ymm10, qword ptr [rsi + r10 + 10]
	vpackusdw ymm7, ymm7, ymm8
	vpackusdw ymm5, ymm5, ymm6
	vpermq ymm9, ymm9, 216
	vpermq ymm7, ymm7, 216
	vpermq ymm5, ymm5, 216
	vpackuswb ymm7, ymm7, ymm9
	vpaddd ymm4, ymm10, ymm4
	vpsrld ymm4, ymm4, 2
	vpand ymm4, ymm4, ymm2
	vpackusdw ymm3, ymm3, ymm4
	vpermq ymm3, ymm3, 216
	vpackuswb ymm3, ymm3, ymm5
	vpunpcklbw ymm4, ymm7, ymm3
	vpunpckhbw ymm3, ymm7, ymm3
	vmovdqu ymmword ptr [rax + 2*r10 + 34], ymm3
	vmovdqu ymmword ptr [rax + 2*r10 + 2], ymm4
	add r10, 32
	cmp r9, r10
	jne .L1384d0
	cmp r8, r9
	je .L13865c
	test r8b, 16
	jne .L1383ba
	or r9, 1
	mov r10, r9
	.byte 0x0f,0x1f,0x40,0x00
.L138620:
	movzx r8d, byte ptr [rsi + r10]
	movzx r9d, byte ptr [rsi + r10 - 1]
	lea r8d, [r8 + 2*r8]
	lea r9d, [r9 + r8 + 2]
	shr r9d, 2
	mov byte ptr [rax + 2*r10], r9b
	movzx r9d, byte ptr [rsi + r10 + 1]
	lea r8d, [r9 + r8 + 2]
	lea r9, [r10 + 1]
	shr r8d, 2
	mov byte ptr [rax + 2*r10 + 1], r8b
	mov r10, r9
	cmp rdi, r9
	jne .L138620
.L13865c:
	lea edi, [rdx + rdx]
.L13865f:
	movsxd rcx, ecx
	movsxd rdx, edx
	mov edi, edi
	movzx ecx, byte ptr [rsi + rcx - 2]
	movzx r8d, byte ptr [rsi + rdx]
	lea ecx, [rcx + 2*rcx]
	lea ecx, [r8 + rcx + 2]
	shr ecx, 2
	mov byte ptr [rax + rdi], cl
	movzx ecx, byte ptr [rsi + rdx]
	mov byte ptr [rax + rdi + 1], cl
	vzeroupper
	ret
	int3
	int3
	int3
	int3
	int3
	.globl inside_138690
inside_138690:
	mov rax, rdi
	test ecx, ecx
	jle .L138799
	push rbp
	push r15
	push r14
	push r12
	push rbx
	mov edx, r8d
	mov ecx, ecx
	lea r10, [rax + 96]
	xor r11d, r11d
	xor ebx, ebx
	mov edi, edx
	mov r9d, edx
	and edi, 2147483520
	and r9d, 2147483632
	jmp .L1386df
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1386d0:
	inc rbx
	add r11d, r8d
	cmp rbx, rcx
	je .L138791
.L1386df:
	test r8d, r8d
	jle .L1386d0
	movzx ebp, byte ptr [rsi + rbx]
	mov r15d, r11d
	lea r14, [rax + r15]
	cmp r8d, 16
	jae .L138700
	xor r15d, r15d
	jmp .L138780
	nop dword ptr [rax]
.L138700:
	cmp r8d, 128
	jae .L13870e
	xor r12d, r12d
	jmp .L138754
.L13870e:
	vmovd xmm0, ebp
	add r15, r10
	xor r12d, r12d
	vpbroadcastb ymm0, xmm0
	nop dword ptr [rax]
.L138720:
	vmovdqu ymmword ptr [r15 + r12 - 96], ymm0
	vmovdqu ymmword ptr [r15 + r12 - 64], ymm0
	vmovdqu ymmword ptr [r15 + r12 - 32], ymm0
	vmovdqu ymmword ptr [r15 + r12], ymm0
	sub r12, -128
	cmp rdi, r12
	jne .L138720
	cmp rdi, rdx
	je .L1386d0
	mov r12, rdi
	mov r15, rdi
	test dl, 112
	je .L138780
.L138754:
	vmovd xmm0, ebp
	vpbroadcastb xmm0, xmm0
	nop dword ptr [rax]
.L138760:
	vmovdqu xmmword ptr [r14 + r12], xmm0
	add r12, 16
	cmp r9, r12
	jne .L138760
	mov r15, r9
	cmp r9, rdx
	je .L1386d0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L138780:
	mov byte ptr [r14 + r15], bpl
	inc r15
	cmp rdx, r15
	jne .L138780
	jmp .L1386d0
.L138791:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.L138799:
	vzeroupper
	ret
	int3
	int3
	int3
	.size resample_row_1, . - resample_row_1
.endif

// Decodes one baseline JPEG coefficient block.
.ifndef FROM_C_stbi__jpeg_decode_block
	.section .text.stbi__jpeg_decode_block,"ax",@progbits
	.globl stbi__jpeg_decode_block
	.type stbi__jpeg_decode_block,@function
stbi__jpeg_decode_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	cmp dword ptr [rdi + 18468], 15
	mov r13d, r9d
	mov r12, r8
	mov r15, rcx
	mov r14, rdx
	mov rbx, rdi
	mov qword ptr [rbp - 64], rsi
	jg .L1387e6
	mov rdi, rbx
	call stbi__grow_buffer_unsafe
	cmp dword ptr [rbx + 18468], 15
	jg .L1387e6
	mov rdi, rbx
	call stbi__grow_buffer_unsafe
.L1387e6:
	mov ecx, dword ptr [rbx + 18464]
	lea r9, [rip + pointer_1bd4d0]
	mov eax, ecx
	shr eax, 23
	movzx eax, byte ptr [r14 + rax]
	cmp rax, 255
	je .L13895b
	movzx esi, byte ptr [r14 + rax + 1280]
	mov edx, dword ptr [rbx + 18468]
	sub edx, esi
	jl .L138994
	shlx ecx, ecx, esi
	mov dword ptr [rbx + 18464], ecx
	mov dword ptr [rbx + 18468], edx
.L138831:
	movzx r14d, byte ptr [r14 + rax + 1024]
	movabs r10, GAME_FFF0A553
	add r10, r9
	cmp r14d, 15
	ja .L1389a1
	mov rax, qword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 56], r13d
	xor r13d, r13d
	mov qword ptr [rbp - 48], r10
	vmovups ymmword ptr [rax + 96], ymm0
	vmovups ymmword ptr [rax + 64], ymm0
	vmovups ymmword ptr [rax + 32], ymm0
	vmovups ymmword ptr [rax], ymm0
	test r14d, r14d
	je .L1388fa
	mov eax, dword ptr [rbx + 18468]
	cmp eax, r14d
	jge .L138898
	mov rdi, rbx
	vzeroupper
	call stbi__grow_buffer_unsafe
	mov eax, dword ptr [rbx + 18468]
.L138898:
	sub eax, r14d
	jl .L1388fa
	mov esi, dword ptr [rbx + 18464]
	mov ecx, r14d
	movabs rdi, GAME_FFF0ABA0
	lea r9, [rip + pointer_1bd4d0]
	xor r13d, r13d
	add rdi, r9
	mov edx, esi
	rol edx, cl
	mov ecx, r14d
	mov edi, dword ptr [rdi + 4*rcx]
	andn r8d, edi, edx
	and edx, edi
	mov dword ptr [rbx + 18464], r8d
	mov dword ptr [rbx + 18468], eax
	test esi, esi
	js .L1388f7
	movabs rax, GAME_FFF0ABF0
	lea rsi, [rip + pointer_1bd4d0]
	add rax, rsi
	mov r13d, dword ptr [rax + 4*rcx]
.L1388f7:
	add r13d, edx
.L1388fa:
	movsxd rax, dword ptr [rbp - 56]
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov ecx, dword ptr [rbx + rax + 18104]
	mov edx, ecx
	xor edx, r13d
	js .L138a22
	mov edx, 2147483648
	xor esi, esi
	sub edx, r13d
	cmp edx, ecx
	mov edx, r13d
	setg sil
	xor edx, 2147483647
	xor edi, edi
	cmp edx, ecx
	setl dil
	test ecx, r13d
	cmovs edi, esi
	test dil, dil
	je .L138a22
	movabs r10, GAME_FFF0A6DF
	lea r9, [rip + pointer_1bd4d0]
	jmp .L13899e
.L13895b:
	mov eax, ecx
	xor edx, edx
	shr eax, 16
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L138970:
	mov rsi, rdx
	inc rdx
	cmp eax, dword ptr [r14 + 4*rsi + 1580]
	jae .L138970
	mov eax, dword ptr [rbx + 18468]
	cmp edx, 8
	jne .L1389c3
.L13898b:
	add eax, -16
	mov dword ptr [rbx + 18468], eax
.L138994:
	movabs r10, GAME_FFF0A553
.L13899e:
	add r10, r9
.L1389a1:
	movabs rax, GAME_FFF0AE08
	mov qword ptr [r9 + rax], r10
	xor eax, eax
.L1389b1:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L1389c3:
	movabs r10, GAME_FFF0A553
	lea rsi, [rdx + 9]
	add r10, r9
	cmp eax, esi
	jl .L1389a1
	mov dil, 23
	movabs r8, GAME_FFF0ABA0
	sub dil, dl
	add r8, r9
	shrx edi, ecx, edi
	and edi, dword ptr [r8 + 4*rdx + 36]
	add edi, dword ptr [r14 + 4*rdx + 1648]
	cmp edi, 255
	ja .L1389a1
	sub eax, edx
	shlx ecx, ecx, esi
	add eax, -9
	mov dword ptr [rbx + 18468], eax
	mov eax, edi
	mov dword ptr [rbx + 18464], ecx
	jmp .L138831
.L138a22:
	lea rax, [rbx + rax + 18104]
	add ecx, r13d
	mov r14, qword ptr [rbp + 16]
	mov dword ptr [rax], ecx
	movzx esi, word ptr [r14]
	test si, si
	je .L138a78
	test ecx, ecx
	js .L138a66
	mov ax, 32767
	xor edx, edx
	div si
	movzx eax, ax
	cmp ecx, eax
	jbe .L138a78
.L138a50:
	movabs r10, GAME_FFF0A17D
	lea r9, [rip + pointer_1bd4d0]
	jmp .L13899e
.L138a66:
	mov ax, 32768
	xor edx, edx
	div si
	movzx eax, ax
	neg eax
	cmp ecx, eax
	jl .L138a50
.L138a78:
	mov rax, qword ptr [rbp - 64]
	imul esi, ecx
	movabs rdx, GAME_FFF0ABA0
	lea rcx, [rip + pointer_1bd4d0]
	mov r13d, 1
	mov qword ptr [rbp - 80], r12
	add rdx, rcx
	mov qword ptr [rbp - 72], rdx
	movabs rdx, GAME_FFF0A6F0
	add rdx, rcx
	mov word ptr [rax], si
	mov qword ptr [rbp - 56], rdx
	movabs rdx, GAME_FFF0ABF0
	mov eax, dword ptr [rbx + 18468]
	add rdx, rcx
	mov qword ptr [rbp - 88], rdx
	jmp .L138afa
.L138ace:
	and edx, eax
	mov eax, esi
	add edx, ecx
.L138ad4:
	mov r14, qword ptr [rbp + 16]
	lea r13d, [r12 + r13 + 1]
	mov r12, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 64]
	imul dx, word ptr [r14 + 2*r8]
	mov word ptr [rcx + 2*r8], dx
.L138af0:
	cmp r13d, 64
	jge .L138d0e
.L138afa:
	cmp eax, 15
	jg .L138b0a
	mov rdi, rbx
	vzeroupper
	call stbi__grow_buffer_unsafe
.L138b0a:
	mov ecx, dword ptr [rbx + 18464]
	mov eax, ecx
	shr eax, 23
	movzx esi, word ptr [r12 + 2*rax]
	test esi, esi
	je .L138b80
	mov eax, dword ptr [rbx + 18468]
	mov edx, esi
	and edx, 15
	sub eax, edx
	jl .L138cfe
	shlx ecx, ecx, edx
	mov r8d, 1028
	mov rdx, qword ptr [rbp - 56]
	movsx edi, si
	bextr esi, esi, r8d
	mov dword ptr [rbx + 18464], ecx
	mov dword ptr [rbx + 18468], eax
	shr edi, 8
	lea r8d, [rsi + r13]
	lea r13d, [rsi + r13 + 1]
	movsxd rcx, r8d
	movzx ecx, byte ptr [rcx + rdx]
	mov rdx, qword ptr [rbp - 64]
	imul di, word ptr [r14 + 2*rcx]
	mov word ptr [rdx + 2*rcx], di
	jmp .L138af0
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L138b80:
	cmp dword ptr [rbx + 18468], 15
	jg .L138b9f
	mov rdi, rbx
	vzeroupper
	call stbi__grow_buffer_unsafe
	mov ecx, dword ptr [rbx + 18464]
	mov eax, ecx
	shr eax, 23
.L138b9f:
	movzx edx, byte ptr [r15 + rax]
	cmp rdx, 255
	je .L138bd7
	movzx esi, byte ptr [r15 + rdx + 1280]
	mov eax, dword ptr [rbx + 18468]
	sub eax, esi
	jl .L138cfe
	shlx ecx, ecx, esi
	mov dword ptr [rbx + 18464], ecx
	mov dword ptr [rbx + 18468], eax
	jmp .L138c56
.L138bd7:
	mov eax, ecx
	xor edx, edx
	shr eax, 16
	.byte 0x66,0x90
.L138be0:
	mov rsi, rdx
	inc rdx
	cmp eax, dword ptr [r15 + 4*rsi + 1580]
	jae .L138be0
	mov eax, dword ptr [rbx + 18468]
	cmp edx, 8
	je .L138d18
	lea rsi, [rdx + 9]
	cmp eax, esi
	jl .L138cfe
	mov r8, qword ptr [rbp - 72]
	mov dil, 23
	sub dil, dl
	shrx edi, ecx, edi
	and edi, dword ptr [r8 + 4*rdx + 36]
	add edi, dword ptr [r15 + 4*rdx + 1648]
	cmp edi, 255
	ja .L138cfe
	mov r8d, eax
	sub eax, edx
	shlx ecx, ecx, esi
	sub r8d, edx
	add eax, -9
	mov edx, edi
	add r8d, -9
	mov dword ptr [rbx + 18468], r8d
	mov dword ptr [rbx + 18464], ecx
.L138c56:
	movzx r12d, byte ptr [r15 + rdx + 1024]
	mov r14d, r12d
	and r14d, 15
	je .L138ce4
	mov rdx, qword ptr [rbp - 56]
	shr r12d, 4
	lea ecx, [r12 + r13]
	movsxd rcx, ecx
	movzx r8d, byte ptr [rcx + rdx]
	cmp eax, r14d
	jge .L138c9a
	mov rdi, rbx
	mov qword ptr [rbp - 96], r8
	vzeroupper
	call stbi__grow_buffer_unsafe
	mov r8, qword ptr [rbp - 96]
	mov eax, dword ptr [rbx + 18468]
.L138c9a:
	mov esi, eax
	xor edx, edx
	sub esi, r14d
	jl .L138ad4
	mov rax, qword ptr [rbp - 72]
	mov edi, dword ptr [rbx + 18464]
	mov ecx, r14d
	mov eax, dword ptr [rax + 4*r14]
	mov edx, edi
	rol edx, cl
	andn ecx, eax, edx
	mov dword ptr [rbx + 18464], ecx
	xor ecx, ecx
	mov dword ptr [rbx + 18468], esi
	test edi, edi
	js .L138ace
	mov rcx, qword ptr [rbp - 88]
	mov ecx, dword ptr [rcx + 4*r14]
	jmp .L138ace
.L138ce4:
	cmp r12d, 240
	jne .L138d0e
	mov r12, qword ptr [rbp - 80]
	mov r14, qword ptr [rbp + 16]
	add r13d, 16
	jmp .L138af0
.L138cfe:
	mov r10, qword ptr [rbp - 48]
	lea r9, [rip + pointer_1bd4d0]
	jmp .L1389a1
.L138d0e:
	mov eax, 1
	jmp .L1389b1
.L138d18:
	lea r9, [rip + pointer_1bd4d0]
	jmp .L13898b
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
	.size stbi__jpeg_decode_block, . - stbi__jpeg_decode_block
.endif

// Refills the JPEG bit buffer, noting markers.
.ifndef FROM_C_stbi__grow_buffer_unsafe
	.section .text.stbi__grow_buffer_unsafe,"ax",@progbits
	.globl stbi__grow_buffer_unsafe
	.type stbi__grow_buffer_unsafe,@function
stbi__grow_buffer_unsafe:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	jmp .L138d6c
	nop
.L138d40:
	xor eax, eax
.L138d42:
	mov ecx, dword ptr [rbx + 18468]
	mov dl, 24
	movzx eax, al
	sub dl, cl
	shlx eax, eax, edx
	or dword ptr [rbx + 18464], eax
	lea eax, [rcx + 8]
	mov dword ptr [rbx + 18468], eax
	cmp ecx, 17
	jge .L138eed
.L138d6c:
	cmp dword ptr [rbx + 18476], 0
	jne .L138d40
	mov r15, qword ptr [rbx]
	mov rax, qword ptr [r15 + 192]
	cmp rax, qword ptr [r15 + 200]
	jae .L138d9c
	lea rcx, [rax + 1]
	mov qword ptr [r15 + 192], rcx
	movzx eax, byte ptr [rax]
	cmp al, -1
	jne .L138d42
	jmp .L138e08
.L138d9c:
	cmp dword ptr [r15 + 48], 0
	je .L138d40
	mov rdi, qword ptr [r15 + 40]
	mov edx, dword ptr [r15 + 52]
	lea r14, [r15 + 56]
	mov rsi, r14
	call qword ptr [r15 + 16]
	mov ecx, dword ptr [r15 + 192]
	sub ecx, dword ptr [r15 + 208]
	add dword ptr [r15 + 184], ecx
	test eax, eax
	je .L138ddb
	movsxd rcx, eax
	movzx eax, byte ptr [r14]
	add rcx, r14
	jmp .L138dee
.L138ddb:
	mov dword ptr [r15 + 48], 0
	lea rcx, [r15 + 57]
	mov byte ptr [r15 + 56], 0
	xor eax, eax
.L138dee:
	lea rdx, [r15 + 57]
	mov qword ptr [r15 + 200], rcx
	mov qword ptr [r15 + 192], rdx
	cmp al, -1
	jne .L138d42
.L138e08:
	mov r15, qword ptr [rbx]
	mov rax, qword ptr [r15 + 192]
	cmp rax, qword ptr [r15 + 200]
	jae .L138e30
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L138e20:
	lea rcx, [rax + 1]
	mov qword ptr [r15 + 192], rcx
	movzx eax, byte ptr [rax]
	jmp .L138ea5
.L138e30:
	cmp dword ptr [r15 + 48], 0
	jne .L138e40
	xor eax, eax
	jmp .L138ea5
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L138e40:
	mov rdi, qword ptr [r15 + 40]
	mov edx, dword ptr [r15 + 52]
	lea r14, [r15 + 56]
	mov rsi, r14
	call qword ptr [r15 + 16]
	mov ecx, dword ptr [r15 + 192]
	sub ecx, dword ptr [r15 + 208]
	add dword ptr [r15 + 184], ecx
	test eax, eax
	je .L138e80
	movsxd rcx, eax
	movzx eax, byte ptr [r14]
	add rcx, r14
	jmp .L138e93
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L138e80:
	mov dword ptr [r15 + 48], 0
	lea rcx, [r15 + 57]
	mov byte ptr [r15 + 56], 0
	xor eax, eax
.L138e93:
	lea rdx, [r15 + 57]
	mov qword ptr [r15 + 200], rcx
	mov qword ptr [r15 + 192], rdx
.L138ea5:
	cmp al, -1
	jne .L138ecf
	mov r15, qword ptr [rbx]
	mov rax, qword ptr [r15 + 192]
	cmp rax, qword ptr [r15 + 200]
	jb .L138e20
	xor eax, eax
	cmp dword ptr [r15 + 48], 0
	jne .L138e40
	jmp .L138ea5
.L138ecf:
	movzx ecx, al
	test ecx, ecx
	jne .L138edd
	mov al, -1
	jmp .L138d42
.L138edd:
	mov byte ptr [rbx + 18472], al
	mov dword ptr [rbx + 18476], 1
.L138eed:
	add rsp, 8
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
	.size stbi__grow_buffer_unsafe, . - stbi__grow_buffer_unsafe
.endif

// Unsure: decodes coefficients of a progressive JPEG block.
.ifndef FROM_C_stbi__jpeg_decode_block_prog_dc
	.section .text.stbi__jpeg_decode_block_prog_dc,"ax",@progbits
	.globl stbi__jpeg_decode_block_prog_dc
	.type stbi__jpeg_decode_block_prog_dc,@function
stbi__jpeg_decode_block_prog_dc:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp dword ptr [rdi + 18488], 0
	lea r15, [rip + pointer_1bd4d0]
	je .L138f4a
.L138f1e:
	movabs rax, GAME_FFF0A17D
.L138f28:
	add rax, r15
	movabs rcx, GAME_FFF0AE08
	mov qword ptr [r15 + rcx], rax
	xor eax, eax
.L138f3b:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L138f4a:
	cmp dword ptr [rdi + 18468], 15
	jg .L138f70
	mov rbx, rdi
	mov r14, rsi
	mov r13d, ecx
	mov r12, rdx
	call stbi__grow_buffer_unsafe
	mov rdx, r12
	mov ecx, r13d
	mov rdi, rbx
	mov rsi, r14
.L138f70:
	cmp dword ptr [rdi + 18492], 0
	mov eax, dword ptr [rdi + 18468]
	je .L138fda
	test eax, eax
	jg .L138fa2
	mov rbx, rdi
	mov r14, rsi
	call stbi__grow_buffer_unsafe
	mov eax, dword ptr [rbx + 18468]
	mov rdi, rbx
	mov rsi, r14
	test eax, eax
	jle .L13917a
.L138fa2:
	mov ecx, dword ptr [rdi + 18464]
	dec eax
	lea edx, [rcx + rcx]
	mov dword ptr [rdi + 18464], edx
	mov dword ptr [rdi + 18468], eax
	mov eax, 1
	test ecx, ecx
	jns .L138f3b
	movzx ecx, byte ptr [rdi + 18496]
	shlx ecx, eax, ecx
	add word ptr [rsi], cx
	jmp .L138f3b
.L138fda:
	cmp eax, 15
	jg .L138ffc
	mov rbx, rdi
	mov r14, rsi
	mov r13d, ecx
	mov r12, rdx
	call stbi__grow_buffer_unsafe
	mov rdx, r12
	mov ecx, r13d
	mov rdi, rbx
	mov rsi, r14
.L138ffc:
	mov r8d, dword ptr [rdi + 18464]
	mov eax, r8d
	shr eax, 23
	movzx r9d, byte ptr [rdx + rax]
	cmp r9, 255
	je .L13913d
	movzx r10d, byte ptr [rdx + r9 + 1280]
	mov eax, dword ptr [rdi + 18468]
	sub eax, r10d
	jl .L138f1e
	shlx r8d, r8d, r10d
	mov dword ptr [rdi + 18464], r8d
	mov dword ptr [rdi + 18468], eax
.L139045:
	movzx ebx, byte ptr [rdx + r9 + 1024]
	cmp ebx, 16
	jae .L138f1e
	xor r12d, r12d
	test ebx, ebx
	je .L1390dd
	cmp eax, ebx
	jge .L139082
	mov r14, rdi
	mov qword ptr [rbp - 48], rsi
	mov r13d, ecx
	call stbi__grow_buffer_unsafe
	mov rsi, qword ptr [rbp - 48]
	mov eax, dword ptr [r14 + 18468]
	mov ecx, r13d
	mov rdi, r14
.L139082:
	sub eax, ebx
	jl .L1390dd
	mov r9d, dword ptr [rdi + 18464]
	movabs r10, GAME_FFF0ABA0
	mov edx, ecx
	mov ecx, ebx
	xor r12d, r12d
	add r10, r15
	mov r8d, r9d
	rol r8d, cl
	mov ecx, ebx
	mov r10d, dword ptr [r10 + 4*rcx]
	andn r11d, r10d, r8d
	and r8d, r10d
	mov dword ptr [rdi + 18464], r11d
	mov dword ptr [rdi + 18468], eax
	test r9d, r9d
	js .L1390d8
	movabs rax, GAME_FFF0ABF0
	add rax, r15
	mov r12d, dword ptr [rax + 4*rcx]
.L1390d8:
	add r12d, r8d
	mov ecx, edx
.L1390dd:
	movsxd rax, ecx
	lea rcx, [rax + 2*rax]
	shl rcx, 5
	mov eax, dword ptr [rdi + rcx + 18104]
	mov edx, eax
	xor edx, r12d
	js .L1391e3
	mov edx, 2147483648
	xor r8d, r8d
	sub edx, r12d
	cmp edx, eax
	mov edx, r12d
	setg r8b
	xor edx, 2147483647
	xor r9d, r9d
	cmp edx, eax
	setl r9b
	test eax, r12d
	cmovs r9d, r8d
	cmp r9b, 1
	jne .L1391e3
	movabs rax, GAME_FFF0A6DF
	jmp .L138f28
.L13913d:
	mov eax, r8d
	xor r9d, r9d
	shr eax, 16
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L139150:
	mov r10, r9
	inc r9
	cmp eax, dword ptr [rdx + 4*r10 + 1580]
	jae .L139150
	mov eax, dword ptr [rdi + 18468]
	cmp r9d, 8
	jne .L139184
	add eax, -16
	mov dword ptr [rdi + 18468], eax
	jmp .L138f1e
.L13917a:
	mov eax, 1
	jmp .L138f3b
.L139184:
	lea r10, [r9 + 9]
	cmp eax, r10d
	jl .L138f1e
	mov r11b, 23
	movabs rbx, GAME_FFF0ABA0
	sub r11b, r9b
	add rbx, r15
	shrx r11d, r8d, r11d
	and r11d, dword ptr [rbx + 4*r9 + 36]
	add r11d, dword ptr [rdx + 4*r9 + 1648]
	cmp r11d, 255
	ja .L138f1e
	sub eax, r9d
	shlx r8d, r8d, r10d
	mov r9d, r11d
	add eax, -9
	mov dword ptr [rdi + 18468], eax
	mov dword ptr [rdi + 18464], r8d
	jmp .L139045
.L1391e3:
	lea rcx, [rdi + rcx + 18104]
	add eax, r12d
	mov edx, 1
	mov dword ptr [rcx], eax
	mov ecx, dword ptr [rdi + 18496]
	shlx edx, edx, ecx
	xor edx, eax
	js .L139218
	mov edx, 32767
	shrx edx, edx, ecx
	cmp edx, eax
	jl .L138f1e
	jmp .L13923b
.L139218:
	cmp ecx, 31
	jne .L139227
	test eax, eax
	jg .L138f1e
	jmp .L13923b
.L139227:
	mov edx, 32768
	shrx edx, edx, ecx
	neg edx
	cmp eax, edx
	jl .L138f1e
.L13923b:
	shlx eax, eax, ecx
	mov word ptr [rsi], ax
	mov eax, 1
	jmp .L138f3b
	int3
	int3
	int3
	.size stbi__jpeg_decode_block_prog_dc, . - stbi__jpeg_decode_block_prog_dc
.endif
