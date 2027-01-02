// The exact code of menu/memory.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Fills a block of memory with one byte value.
.ifndef FROM_C_memset
	.section .text.memset,"ax",@progbits
	.globl memset
	.type memset,@function
memset:
	vmovd xmm0, esi
	mov rax, rdi
	mov rcx, rdi
	vpbroadcastb ymm0, xmm0
.Lf:
	cmp rdx, 31
	jbe .L23
	vmovdqu ymmword ptr [rcx], ymm0
	add rdx, -32
	add rcx, 32
	jmp .Lf
.L23:
	xor edi, edi
.L25:
	cmp rdx, rdi
	je .L33
	mov byte ptr [rcx + rdi], sil
	inc rdi
	jmp .L25
.L33:
	vzeroupper
	ret
	.size memset, . - memset
.endif

// Copies a block of memory in 32-byte steps.
.ifndef FROM_C_memcpy
	.section .text.memcpy,"ax",@progbits
	.globl memcpy
	.type memcpy,@function
memcpy:
	mov rcx, rdi
	mov rax, rdi
	sub rcx, rsi
	cmp rcx, 32
	setb cl
	cmp rdx, 32
	setb dil
	or dil, cl
	jne .L73
	mov rcx, rax
.L57:
	vmovups ymm0, ymmword ptr [rsi]
	add rdx, -32
	add rsi, 32
	vmovups ymmword ptr [rcx], ymm0
	add rcx, 32
	cmp rdx, 31
	ja .L57
	jmp .L76
.L73:
	mov rcx, rax
.L76:
	xor edi, edi
.L78:
	cmp rdx, rdi
	je .L8a
	mov r8b, byte ptr [rsi + rdi]
	mov byte ptr [rcx + rdi], r8b
	inc rdi
	jmp .L78
.L8a:
	vzeroupper
	ret
	.size memcpy, . - memcpy
.endif

// Copies memory safely when source and target overlap.
.ifndef FROM_C_memmove
	.section .text.memmove,"ax",@progbits
	.globl memmove
	.type memmove,@function
memmove:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rdi
	mov rbx, rdi
	sub rax, rsi
	cmp rax, rdx
	jae .Lb8
	mov rax, rdx
.La5:
	sub rax, 1
	jb .Lc0
	mov cl, byte ptr [rsi + rdx - 1]
	mov byte ptr [rbx + rdx - 1], cl
	mov rdx, rax
	jmp .La5
.Lb8:
	mov rdi, rbx
	call memcpy
.Lc0:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size memmove, . - memmove
.endif

// Compares two memory blocks and returns the first byte difference.
.ifndef FROM_C_memcmp
	.section .text.memcmp,"ax",@progbits
	.globl memcmp
	.type memcmp,@function
memcmp:
.Lca:
	cmp rdx, 8
	jb .Le6
	mov rax, qword ptr [rdi]
	cmp rax, qword ptr [rsi]
	jne .Le6
	add rdx, -8
	add rdi, 8
	add rsi, 8
	jmp .Lca
.Le6:
	xor eax, eax
	xor ecx, ecx
.Lea:
	cmp rdx, rcx
	je .L109
	movzx r8d, byte ptr [rdi + rcx]
	movzx r9d, byte ptr [rsi + rcx]
	cmp r8b, r9b
	jne .L103
	inc rcx
	jmp .Lea
.L103:
	sub r8d, r9d
	mov eax, r8d
.L109:
	ret
	movabs rax, 627065228916
	cmp dword ptr [rax], 0
	je .L11a
	ret
.L11a:
	mov eax, GAME_CODE_707DF70
	jmp rax
	mov rcx, qword ptr [rdi]
	movabs rax, 627065228976
	mov rcx, qword ptr [rcx]
	cmp dword ptr [rax + 16], 0
	je .L16a
	xor edx, edx
	lea rsi, [rax + 24]
.L13d:
	cmp edx, 2
	je .L16a
	test edx, edx
	mov r8, rsi
	cmove r8, rax
	cmp rcx, qword ptr [r8]
	jne .L166
	cmp dword ptr [rcx], 0
	jne .L166
	xor r8d, r8d
	test edx, edx
	setne r8b
	mov r8d, dword ptr [rax + 4*r8 + 8]
	mov dword ptr [rcx], r8d
.L166:
	inc edx
	jmp .L13d
.L16a:
	mov eax, GAME_CODE_71604F0
	jmp rax
	push 2
	pop rdx
	mov esi, GAME_CODE_6FB3D40
	.byte 0xe9,0x00,0x00,0x00,0x00
	mov rcx, qword ptr [rdi]
	mov edx, edx
	cmp dword ptr [rcx + 8*rdx], 1035335258
	mov rax, qword ptr [rcx]
	sete cl
	test eax, eax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L1cd
	movabs rcx, 627065228848
	mov edx, dword ptr [rcx - 1344]
	cmp edx, eax
	je .L1ba
	mov edx, dword ptr [rcx - 1340]
	cmp edx, eax
	jne .L1cd
.L1ba:
	inc dword ptr [rcx]
	mov rax, qword ptr [rdi + 8]
	test rax, rax
	je .L1cc
	mov qword ptr [rax], 1
.L1cc:
	ret
.L1cd:
	jmp rsi
	push 1
	pop rdx
	mov esi, GAME_6FB3F20
	.byte 0xe9,0xa2,0xff,0xff,0xff
	mov esi, GAME_CODE_6ED3D60
	xor edx, edx
	.byte 0xe9,0x00,0x00,0x00,0x00
.L1e8:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rax, qword ptr [rdi]
	mov ebx, edx
	mov r14, rdi
	movabs r15, 627065225216
	mov r12, qword ptr [rax]
	call rsi
	mov rax, qword ptr [r14 + 8]
	xor edx, edx
	test ebx, ebx
	mov ecx, 3780
	mov edi, 3756
	cmove rdi, rcx
	setne dl
	lea edx, [4*rdx + 3824]
	mov edx, edx
	mov esi, dword ptr [rax]
	mov ecx, dword ptr [rdi + r15]
	test esi, esi
	je .L263
	mov edi, ebx
	lea r8, [rip + memory_data_2d0e00]
	mov dword ptr [r8 + 4*rdi], esi
	lea r8, [rip + memory_data_2d0e10]
	mov qword ptr [r8 + 8*rdi], r12
.L24e:
	test rcx, rcx
	je .L25a
	mov qword ptr [rax], rcx
	inc dword ptr [rdx + r15]
.L25a:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L263:
	cmp dword ptr [r15 + 3776], 0
	je .L24e
	mov esi, ebx
	lea rdi, [rip + memory_data_2d0e10]
	cmp qword ptr [rdi + 8*rsi], r12
	jne .L24e
	lea rdi, [rip + memory_data_2d0e00]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	mov qword ptr [rax], rsi
	inc dword ptr [rdx + r15]
	jmp .L24e
	push 1
	pop rdx
	mov esi, GAME_6ED67A0
	jmp .L1e8
	.size memcmp, . - memcmp
.endif

// Checks that a value looks like an aligned user-space pointer.
.ifndef FROM_C_is_valid_pointer
	.section .text.is_valid_pointer,"ax",@progbits
	.globl is_valid_pointer
	.type is_valid_pointer,@function
is_valid_pointer:
.if GAME_VERSION == 1002
	lea rax, [rdi - 65536]
	shr rax, 16
	cmp rax, 2147483647
	setb al
	test dil, 7
	sete cl
	and cl, al
	movzx eax, cl
	ret
	.globl inside_2829
inside_2829:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1512
	mov eax, dword ptr [GAME_EAB6FE8]
	mov r12d, dword ptr [GAME_EB99614]
	mov r15, qword ptr [rdi + 1880]
	inc dword ptr [rip + int_2cd620]
	mov rbx, rdi
	cmp dword ptr [rip + is_render_shutdown_started], 0
	je .L28b1
	mov eax, dword ptr [rip + is_render_shutdown_started]
	cmp eax, 1
	jne .L29e3
	mov dword ptr [rip + is_render_shutdown_started], 2
	mov dword ptr [rip + memory_int_2cd644], r12d
	mov dword ptr [rip + int_2cd648], 0
	mov dword ptr [rip + int_2c902c], 4294967295
	mov r14d, r12d
	and qword ptr [rip + long_2cd938], 0
	and qword ptr [rip + long_2cd7c0], 0
	jmp .L29ea
.L28b1:
	mov rcx, qword ptr [rip + long_2cd940]
	and eax, 1
	test rcx, rcx
	je .L28da
	cmp qword ptr [rbx + 1888], 0
	jne .L28da
	cmp dword ptr [rip + portal_override_mode], 0
	je .L28da
	mov qword ptr [rbx + 1888], rcx
.L28da:
	imul rax, rax, 376
	lea r13, [rip + data_2cd650]
	and qword ptr [rax + r13 + 368], 0
	mov ecx, dword ptr [rip + portal_override_mode]
	cmp ecx, 2
	setge cl
	test r15, r15
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L2edb
	add r13, rax
	mov dword ptr [rbp - 112], r12d
	push 4
	pop rdx
	lea r12, [rip + memory_data_2cd558]
	lea rax, [rip + data_2d0f3c]
.L2926:
	sub edx, 1
	jb .L2950
	mov r8d, dword ptr [rip + int_2d0f38]
	test r8b, 1
	jne .L2926
	mov ecx, 196
	mov rdi, r12
	mov rsi, rax
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov ecx, dword ptr [rip + int_2d0f38]
	cmp ecx, r8d
	jne .L2926
.L2950:
	lea r14, [r15 + 16]
	lea rsi, [rbp - 432]
	mov rdi, r14
	call copy_viewport_camera_matrix
	and qword ptr [rbp - 608], 0
	cmp byte ptr [rip + memory_byte_2cd610], 0
	push -1
	pop rax
	mov qword ptr [rbp - 176], r13
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rbp - 272], r14
	mov qword ptr [rbp - 80], r15
	je .L29d6
	cmp byte ptr [rip + memory_byte_2cd611], 0
	jne .L29d6
	cmp byte ptr [rip + memory_byte_2cd613], 0
	je .L2a09
	movzx r14d, byte ptr [rip + memory_byte_2cd614]
	cmp r14, 1
	ja .L2a09
	imul rax, r14, 92
	lea rdi, [rbp - 432]
	lea rdx, [rbp - 1552]
	add r12, rax
	mov rsi, r12
	call clip_portal_outline_to_screen
	cmp eax, 1
	sbb eax, eax
	or eax, r14d
	mov qword ptr [rbp - 48], rax
.L29d6:
	mov r12d, dword ptr [rbp - 112]
	lea r8, [rbx + 32]
	jmp .L2bf1
.L29e3:
	mov r14d, dword ptr [rip + memory_int_2cd644]
.L29ea:
	call reset_portal_view_globals
	sub r12d, r14d
	cmp r12d, 5
	jb .L39e6
	mov rdi, rbx
	call remove_portal_view_phase
	jmp .L2f00
.L2a09:
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	xor r15d, r15d
	lea r13, [rbp - 432]
	lea r14, [rbp - 1552]
	vmovaps xmmword ptr [rbp - 64], xmm0
.L2a28:
	cmp r15, 2
	je .L2ac0
	imul rsi, r15, 92
	mov rdi, r13
	mov rdx, r14
	add rsi, r12
	call clip_portal_outline_to_screen
	mov ecx, eax
	sar eax, 31
	vxorps xmm0, xmm0, xmm0
	andn eax, eax, ecx
	imul rdi, rax, 12
	push 1
	pop rsi
	xor r8d, r8d
.L2a5c:
	cmp rdi, r8
	je .L2a9d
	mov eax, esi
	vmovss xmm1, dword ptr [rbp + r8 - 1552]
	inc esi
	cdq
	idiv ecx
	imul rax, rdx, 12
	vmovss xmm2, dword ptr [rbp + rax - 1552]
	vmulss xmm2, xmm2, dword ptr [rbp + r8 - 1548]
	add r8, 12
	vfmsub231ss xmm2, xmm1, dword ptr [rbp + rax - 1548]
	vaddss xmm0, xmm0, xmm2
	jmp .L2a5c
.L2a9d:
	vxorps xmm1, xmm0, xmmword ptr [rbp - 64]
	vmaxss xmm0, xmm1, xmm0
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	vmovss dword ptr [rbp + 4*r15 - 608], xmm0
	inc r15
	jmp .L2a28
.L2ac0:
	vmovss xmm2, dword ptr [rbp - 608]
	vmovss xmm3, dword ptr [rbp - 604]
	cmp dword ptr [rip + int_2c902c], 0
	je .L2af5
	mov eax, dword ptr [rip + int_2c902c]
	xor ecx, ecx
	cmp eax, 1
	lea rax, [rip + memory_data_242f98]
	sete cl
	vmovss xmm0, dword ptr [rax + 4*rcx]
	jmp .L2afd
.L2af5:
	vmovss xmm0, dword ptr [rip + int_240840]
.L2afd:
	vmulss xmm4, xmm2, xmm0
	xor r14d, r14d
	mov r13, qword ptr [rbp - 176]
	vxorps xmm0, xmm0, xmm0
	mov r12d, dword ptr [rbp - 112]
	lea r8, [rbx + 32]
	vucomiss xmm3, xmm4
	seta r15b
	vucomiss xmm0, xmm2
	jb .L2b2f
	vucomiss xmm0, xmm3
	jae .L2bf1
.L2b2f:
	cmp dword ptr [rip + int_2c902c], 0
	js .L2ba3
	movsxd rax, dword ptr [rip + int_2c902c]
	vxorps xmm1, xmm1, xmm1
	vmovss xmm0, dword ptr [rbp + 4*rax - 608]
	vucomiss xmm0, xmm1
	jbe .L2ba3
	lea rdi, [rip + memory_data_2cd558]
	lea rsi, [rip + memory_data_2cd5b4]
	mov qword ptr [rbp - 168], r8
	vmovaps xmmword ptr [rbp - 64], xmm2
	vmovaps xmmword ptr [rbp - 160], xmm3
	vmovss dword ptr [rbp - 48], xmm4
	call are_portals_on_same_plane
	vmovss xmm4, dword ptr [rbp - 48]
	vmovaps xmm3, xmmword ptr [rbp - 160]
	vmovaps xmm2, xmmword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 168]
	test eax, eax
	je .L2ba3
	mov eax, dword ptr [rip + int_2c902c]
	jmp .L2bed
.L2ba3:
	cmp dword ptr [rip + int_2c902c], 0
	mov r14b, r15b
	js .L2bea
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm2, xmm0
	jbe .L2bea
	vucomiss xmm3, xmm0
	jbe .L2bea
	vmovss xmm1, dword ptr [rip + int_24091c]
	vcmpltss xmm0, xmm4, xmm3
	mov eax, r14d
	vblendvps xmm0, xmm2, xmm3, xmm0
	mov qword ptr [rbp - 48], rax
	vucomiss xmm1, xmm0
	jbe .L2bf1
	mov eax, dword ptr [rip + int_2c902c]
	xor eax, 1
	jmp .L2bed
.L2bea:
	mov eax, r14d
.L2bed:
	mov qword ptr [rbp - 48], rax
.L2bf1:
	mov eax, r12d
	sub eax, dword ptr [rip + memory_int_2cd94c]
	cmp eax, 1
	ja .L2c19
	vmovups ymm0, ymmword ptr [rip + data_2cd968]
	vmovups ymmword ptr [rbp - 648], ymm0
	vmovups ymm0, ymmword ptr [rip + block_2cd950]
	jmp .L2c31
.L2c19:
	vmovups ymm0, ymmword ptr [rbp - 432]
	vmovups ymm1, ymmword ptr [rbp - 408]
	vmovups ymmword ptr [rbp - 648], ymm1
.L2c31:
	vmovups ymmword ptr [rbp - 672], ymm0
	vmovups ymm1, ymmword ptr [rbp - 408]
	vmovups ymm0, ymmword ptr [rbp - 432]
	lea rax, [rip + memory_data_2cd558]
	mov dword ptr [rip + memory_int_2cd94c], r12d
	mov ecx, 196
	mov rdi, r13
	mov rdx, qword ptr [rbp - 48]
	mov r15, qword ptr [rbp - 80]
	mov rsi, rax
	vmovups ymmword ptr [rip + data_2cd968], ymm1
	vmovups ymmword ptr [rip + block_2cd950], ymm0
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	vmovups ymm1, ymmword ptr [rbp - 408]
	vmovups ymm0, ymmword ptr [rbp - 432]
	vmovups ymmword ptr [r13 + 336], ymm1
	vmovups ymmword ptr [r13 + 312], ymm0
	mov dword ptr [r13 + 368], 1
	test edx, edx
	js .L2edb
	mov ecx, edx
	mov qword ptr [rbp - 168], r8
	imul rsi, rcx, 92
	mov ecx, edx
	xor ecx, 1
	imul r13, rcx, 92
	add rsi, rax
	mov qword ptr [rbp - 120], rsi
	add r13, rax
	cmp dword ptr [rip + int_2cd648], 0
	je .L2ce0
	mov eax, dword ptr [rip + int_2c902c]
.L2ce0:
	mov r12, qword ptr [rbp - 120]
	mov rsi, r13
	mov rdi, r12
	vzeroupper
	call are_portals_on_same_plane
	mov rdx, qword ptr [204522088]
	mov r14d, eax
	lea rdi, [rbp - 432]
	lea rsi, [rbp - 672]
	mov rax, qword ptr [rdx + 8]
	mov rdx, r12
	movzx ecx, word ptr [rax + 56]
	mov dword ptr [rbp - 112], ecx
	mov ecx, r14d
	movzx eax, word ptr [rax + 58]
	vmovss xmm0, dword ptr [r15 + 1816]
	xor ecx, 1
	mov dword ptr [rbp - 320], eax
	vmovss dword ptr [rbp - 84], xmm0
	vmovss xmm0, dword ptr [r15 + 1820]
	vmovss dword ptr [rbp - 88], xmm0
	call compute_portal_screen_bounds
	vmovaps xmm2, xmm0
	mov dword ptr [rbp - 92], r14d
	test r14d, r14d
	je .L2d95
	lea rdi, [rbp - 432]
	lea rsi, [rbp - 672]
	mov rdx, r13
	xor ecx, ecx
	vmovaps xmmword ptr [rbp - 80], xmm2
	vmovaps xmmword ptr [rbp - 64], xmm1
	call compute_portal_screen_bounds
	vmovaps xmm2, xmmword ptr [rbp - 80]
	vminps xmm2, xmm0, xmm2
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmaxps xmm0, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovaps xmm1, xmmword ptr [rbp - 64]
.L2d95:
	mov r10d, dword ptr [rbp - 112]
	mov rsi, qword ptr [rbp - 272]
	vmovlps qword ptr [rbp - 528], xmm1
	vmovss xmm1, dword ptr [rip + int_2409f4]
	vmovss xmm5, dword ptr [rip + int_240138]
	lea r8, [rbp - 480]
	xor eax, eax
	vmovlps qword ptr [rbp - 728], xmm2
	vcvtsi2ss xmm0, xmm15, r10d
	mov dword ptr [rbp - 1552], r10d
	vmovss dword ptr [rbp - 204], xmm0
	mov r11d, dword ptr [rbp - 320]
	vcvtsi2ss xmm0, xmm15, r11d
	mov dword ptr [rbp - 1548], r11d
	vmovss dword ptr [rbp - 208], xmm0
	vmovss xmm0, dword ptr [rip + memory_int_240230]
	push 64
	pop rcx
.L2e03:
	cmp rax, 8
	je .L2f1e
	mov edx, dword ptr [rbp + rax - 1552]
	vmovss xmm3, dword ptr [rbp + rax - 528]
	mov r9d, 128
	vinsertps xmm3, xmm3, dword ptr [rbp + rax - 728], 16
	vcvtsi2ss xmm2, xmm15, edx
	vbroadcastss xmm4, xmm2
	vmulps xmm3, xmm3, xmm4
	vcvttps2dq xmm3, xmm3
	vpaddd xmm3, xmm3, xmm0
	vpsrad xmm4, xmm3, 31
	vpsrld xmm4, xmm4, 28
	vpaddd xmm3, xmm3, xmm4
	vpsrad xmm3, xmm3, 4
	vphsubd xmm4, xmm3, xmm3
	vmovd edi, xmm4
	vmovaps xmm4, xmm1
	cmp edi, 8
	jl .L2e7e
	shl edi, 4
	mov r9d, ecx
	cmp edi, edx
	cmovge edi, edx
	vcvtsi2ss xmm4, xmm15, edi
	cmp edi, 65
	cmovge r9d, edi
.L2e7e:
	vpextrd edx, xmm3, 1
	vdivss xmm3, xmm4, xmm2
	mov dword ptr [rbp + rax - 608], r9d
	shl edx, 4
	vmovss dword ptr [rbp + rax - 192], xmm3
	vcvtsi2ss xmm3, xmm15, edx
	vfmadd231ss xmm3, xmm4, xmm5
	vdivss xmm2, xmm3, xmm2
	vcvtsi2ss xmm3, xmm15, r9d
	vdivss xmm3, xmm3, xmm4
	vmovss dword ptr [rbp + rax - 304], xmm2
	vmovss dword ptr [rbp + rax - 448], xmm3
	vfnmadd213ss xmm3, xmm2, xmm5
	vmovss dword ptr [rbp + rax - 440], xmm3
	add rax, 4
	jmp .L2e03
.L2edb:
	cmp dword ptr [rip + int_2cd648], 0
	je .L2eec
	vzeroupper
	call reset_portal_view_globals
.L2eec:
	mov dword ptr [rip + int_2cd648], 0
	mov dword ptr [rip + int_2c902c], 4294967295
.L2f00:
	mov eax, 64401456
	mov rdi, rbx
	add rsp, 1512
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	jmp rax
.L2f1e:
	vmovsd xmm2, qword ptr [rbp - 304]
	vmovsd xmm3, qword ptr [rip + memory_long_241690]
	lea r14, [rbp - 432]
	vmovsd xmm0, qword ptr [rbp - 192]
	lea rax, [rbp - 608]
	.byte 0xc4,0xe2,0x69,0xa8,0x1d,0xf3,0xdc,0x23,0x00
	vmovsd xmm1, qword ptr [r14 + 48]
	mov rax, qword ptr [rax]
	mov ecx, eax
	vdivps xmm1, xmm0, xmm1
	vdivps xmm0, xmm3, xmm0
	vmovaps xmmword ptr [rbp - 160], xmm1
	vmovaps xmmword ptr [rbp - 544], xmm0
	vmovlhps xmm0, xmm1, xmm0
	vmovd xmm1, r10d
	vmovaps xmmword ptr [r8], xmm0
	vmovq xmm0, rax
	shr rax, 32
	vpinsrd xmm1, xmm1, r11d, 1
	vpsubd xmm1, xmm1, xmm0
	vpsrld xmm2, xmm1, 31
	vpaddd xmm1, xmm1, xmm2
	vpsrad xmm1, xmm1, 1
	vpunpcklqdq xmm0, xmm1, xmm0
	vmovdqa xmmword ptr [rbp - 320], xmm1
	vpxor xmm1, xmm1, xmm1
	vmovdqa xmmword ptr [rbp - 464], xmm0
	vmovss xmm0, dword ptr [rbp - 84]
	vmovss dword ptr [rip + memory_int_2cd998], xmm0
	vmovss xmm0, dword ptr [rbp - 88]
	vmovss dword ptr [rip + memory_int_2cd99c], xmm0
	vcvtsi2ss xmm0, xmm15, ecx
	mov ecx, 1840
	vmovss dword ptr [rbp - 200], xmm0
	vmovss dword ptr [rip + memory_int_2cd9a8], xmm0
	vcvtsi2ss xmm0, xmm15, eax
	mov eax, 30818128
	vmovss dword ptr [rbp - 196], xmm0
	vmovss dword ptr [rip + memory_int_2cd9ac], xmm0
	vxorps xmm0, xmm0, xmm0
	mov rdx, qword ptr [rbp - 168]
	mov rdi, rdx
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov rdi, rdx
	mov byte ptr [rbx + 1874], 1
	mov word ptr [rbx + 16], 18431
	vmovss dword ptr [rbp - 64], xmm0
	call rax
	mov r15, qword ptr [rbp - 120]
	lea r12, [rbp - 376]
	mov rsi, r13
	mov rdx, r14
	mov rcx, r12
	mov rdi, r15
	call transform_matrix_through_portal
	lea r14, [rbp - 728]
	lea rdx, [rbp - 672]
	mov rdi, r15
	mov rsi, r13
	mov rcx, r14
	call transform_matrix_through_portal
	lea r15, [rbp - 1552]
	mov rdi, r12
	lea r12, [rbx + 32]
	mov rsi, r15
	call expand_matrix_to_4x4
	mov rdi, r14
	lea r14, [rbp - 608]
	mov rsi, r14
	call expand_matrix_to_4x4
	mov eax, 143910416
	mov rdi, r12
	mov rsi, r15
	mov rdx, r14
	call rax
	vmovshdup xmm0, xmmword ptr [rbp - 160]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovss dword ptr [rbp - 112], xmm0
	call atan2_approx
	vmovddup xmm1, qword ptr [rbp - 544]
	vmovaps xmm2, xmmword ptr [rbp - 80]
	vaddss xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx + 1816], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 160]
	vdivss xmm1, xmm1, xmm2
	.byte 0xc4,0xe2,0x69,0xa9,0x15,0x29,0xcc,0x23,0x00
	vmovss dword ptr [rbp - 160], xmm1
	vmovaps xmmword ptr [rbp - 80], xmm2
	push 2
	pop r14
	mov r15d, 30851088
.L30fe:
	sub r14d, 1
	jb .L3150
	vmulss xmm1, xmm0, dword ptr [rip + int_240344]
	vmovss xmm0, dword ptr [rbp - 64]
	vmovss xmm2, dword ptr [rbx + 1776]
	vmovss xmm3, dword ptr [rbx + 1780]
	mov rdi, r12
	vaddss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 64], xmm0
	vmovss xmm1, dword ptr [rbp - 160]
	call r15
	vmovss xmm0, dword ptr [rbp - 112]
	vsubss xmm0, xmm0, dword ptr [rbx + 1812]
	vaddss xmm0, xmm0, xmm0
	vdivss xmm0, xmm0, dword ptr [rbp - 80]
	jmp .L30fe
.L3150:
	vcvtdq2ps xmm0, xmmword ptr [rbp - 320]
	vmovss xmm1, dword ptr [rbp - 200]
	lea r14, [rbp - 304]
	vmovss xmm2, dword ptr [rbp - 196]
	mov eax, 61723264
	mov rdi, r12
	mov rsi, r14
	vmovlps qword ptr [r14], xmm0
	vmovss dword ptr [r14 + 8], xmm1
	vmovsd xmm1, qword ptr [rip + block_242250]
	vmovss dword ptr [r14 + 12], xmm2
	vmovsd qword ptr [r14 + 16], xmm1
	call rax
	vmovss xmm0, dword ptr [r14]
	vmovss xmm1, dword ptr [r14 + 4]
	vmovss xmm2, dword ptr [r14 + 8]
	vmovss xmm3, dword ptr [r14 + 12]
	mov eax, 109751888
	call rax
	vmovss xmm0, dword ptr [rbp - 340]
	mov eax, 2147483648
	lea rdi, [r13 + 36]
	mov rsi, r13
	vmovss dword ptr [rbx + 1904], xmm0
	vmovss xmm0, dword ptr [rbp - 336]
	vmovss dword ptr [rbx + 1908], xmm0
	vmovss xmm0, dword ptr [rbp - 332]
	vmovss dword ptr [rbx + 1912], xmm0
	mov dword ptr [rbx + 1916], 1065353216
	mov ecx, dword ptr [rbp - 352]
	mov edx, dword ptr [rbp - 348]
	xor ecx, eax
	xor edx, eax
	xor eax, dword ptr [rbp - 344]
	mov dword ptr [rbx + 1920], ecx
	mov dword ptr [rbx + 1924], edx
	mov dword ptr [rbx + 1928], eax
	mov dword ptr [rbx + 1932], 0
	vmovss xmm0, dword ptr [rbx + 1780]
	vmovss dword ptr [rbx + 1936], xmm0
	vmovss xmm0, dword ptr [rip + int_2cd9b0]
	vmovss dword ptr [rbp - 64], xmm0
	call dot_product_3d
	vmovss xmm2, dword ptr [rbp - 64]
	vmovaps xmm4, xmm0
	vxorps xmm1, xmm1, xmm1
	vbroadcastss xmm3, dword ptr [rip + int_2402b4]
	vminss xmm0, xmm2, dword ptr [rip + int_23ff64]
	vcmpltss xmm1, xmm1, xmm2
	vmovss xmm2, dword ptr [r13 + 32]
	vandps xmm5, xmm1, xmm0
	vmovss xmm0, dword ptr [r13 + 24]
	vmovss xmm1, dword ptr [r13 + 28]
	vxorps xmm0, xmm0, xmm3
	vmovaps xmmword ptr [rbp - 80], xmm0
	vxorps xmm0, xmm1, xmm3
	vmovsd xmm1, qword ptr [r13 + 48]
	vmovaps xmmword ptr [rbp - 112], xmm0
	vxorps xmm0, xmm2, xmm3
	vmovaps xmmword ptr [rbp - 160], xmm0
	cmp dword ptr [rbp - 92], 0
	vxorps xmm0, xmm1, xmm3
	vmovsd qword ptr [rbp - 128], xmm1
	vmovlps qword ptr [rbp - 136], xmm0
	je .L33ae
	mov r12, qword ptr [rbp - 120]
	lea r14, [r13 + 24]
	xor eax, eax
.L32d5:
	cmp rax, 3
	je .L32f6
	vmovss xmm0, dword ptr [r12 + 4*rax]
	vsubss xmm0, xmm0, dword ptr [r13 + 4*rax]
	vmovss dword ptr [rbp + 4*rax - 248], xmm0
	inc rax
	jmp .L32d5
.L32f6:
	lea r15, [rbp - 248]
	lea rsi, [r13 + 12]
	vmovss dword ptr [rbp - 64], xmm4
	vmovaps xmmword ptr [rbp - 272], xmm5
	mov rdi, r15
	call dot_product_3d
	mov rdi, r15
	mov rsi, r14
	vmovss dword ptr [rbp - 528], xmm0
	call dot_product_3d
	vmovsd xmm1, qword ptr [r12 + 48]
	vmovaps xmm5, xmmword ptr [rbp - 272]
	vmovss xmm4, dword ptr [rbp - 64]
	xor eax, eax
	vmovss dword ptr [rbp - 524], xmm0
	vmovsd qword ptr [rbp - 192], xmm1
.L334f:
	cmp rax, 2
	je .L3392
	vmovss xmm0, dword ptr [rbp + 4*rax - 528]
	vmovss xmm1, dword ptr [rbp + 4*rax - 192]
	vsubss xmm2, xmm0, xmm1
	vminss xmm2, xmm2, dword ptr [rbp + 4*rax - 136]
	vaddss xmm0, xmm0, xmm1
	vmaxss xmm0, xmm0, dword ptr [rbp + 4*rax - 128]
	vmovss dword ptr [rbp + 4*rax - 136], xmm2
	vmovss dword ptr [rbp + 4*rax - 128], xmm0
	inc rax
	jmp .L334f
.L3392:
	vmovss xmm0, dword ptr [rbp - 136]
	vmovss xmm3, dword ptr [rbp - 132]
	vmovss xmm1, dword ptr [rbp - 128]
	vmovss xmm2, dword ptr [rbp - 124]
	jmp .L33b7
.L33ae:
	vmovshdup xmm2, xmm1
	vshufps xmm3, xmm0, xmm0, 245
.L33b7:
	vsubss xmm4, xmm5, xmm4
	lea r15, [r13 + 12]
	lea rax, [rbp - 528]
	xor ecx, ecx
	vmovss dword ptr [rbp - 64], xmm4
.L33cd:
	cmp rcx, 4
	je .L342c
	vmovaps xmm4, xmm0
	cmp rcx, 2
	jb .L33e1
	vmovaps xmm4, xmm1
.L33e1:
	vmovaps xmm6, xmm3
	cmp rcx, 3
	je .L33ef
	vmovaps xmm6, xmm2
.L33ef:
	vmovaps xmm5, xmm3
	test rcx, rcx
	je .L33fc
	vmovaps xmm5, xmm6
.L33fc:
	xor edx, edx
.L33fe:
	cmp rdx, 3
	je .L3423
	vmovss xmm6, dword ptr [r13 + 4*rdx + 12]
	vfmadd213ss xmm6, xmm4, dword ptr [r13 + 4*rdx]
	vfmadd231ss xmm6, xmm5, dword ptr [r13 + 4*rdx + 24]
	vmovss dword ptr [rax + 4*rdx], xmm6
	inc rdx
	jmp .L33fe
.L3423:
	inc rcx
	add rax, 12
	jmp .L33cd
.L342c:
	mov rax, qword ptr [GAME_EAB75D0]
	mov r14d, 204521920
	lea r12, [rbp - 528]
	mov qword ptr [GAME_C30C120], rax
	mov qword ptr [204521768], 0
.L3455:
	cmp r14, 204521984
	je .L348a
	lea rdi, [r14 - 144]
	vxorps xmm0, xmm0, xmm0
	mov rsi, r12
	call store_vector_with_w
	vxorps xmm0, xmm0, xmm0
	mov rdi, r14
	mov rsi, r12
	call store_vector_with_w
	add r14, 16
	add r12, 12
	jmp .L3455
.L348a:
	mov edi, 204521856
	vxorps xmm0, xmm0, xmm0
	mov rsi, r15
	call store_vector_with_w
	vmovaps xmm0, xmmword ptr [rbp - 80]
	lea r14, [r13 + 36]
	mov edi, 204521888
	mov rsi, r14
	vmovss dword ptr [204521872], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovss dword ptr [204521876], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vmovss dword ptr [204521880], xmm0
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [204521884], 0
	call store_vector_with_w
	vmovss xmm0, dword ptr [rbp - 64]
	mov edi, 204521984
	mov rsi, r14
	call store_vector_with_w
	mov eax, 1065353216
	vbroadcastss xmm2, dword ptr [rip + int_2409f8]
	mov dword ptr [204521840], eax
	mov dword ptr [204521904], 768
	mov rcx, qword ptr [rbp - 48]
	add ecx, 1347572736
	mov qword ptr [GAME_C30C178], rcx
	mov dword ptr [GAME_C30C210], 1
	mov dword ptr [GAME_AD1C120], 3
	mov dword ptr [GAME_AD21BF0], eax
	mov eax, dword ptr [GAME_EAB6FE8]
	mov ecx, dword ptr [230844840]
	mov dword ptr [rbp - 216], ecx
	mov rcx, qword ptr [GAME_DC269A0]
	mov qword ptr [rbp - 224], rcx
	xor ecx, ecx
	vmovd xmm0, dword ptr [230844844]
	vmovsd xmm1, qword ptr [rbp - 224]
	vpinsrw xmm0, xmm0, word ptr [230844846], 1
	vpmovsxwd xmm0, xmm0
	vcvtdq2ps xmm0, xmm0
	vfmadd213ps xmm2, xmm0, xmm1
	vmovlps qword ptr [rbp - 224], xmm2
.L359f:
	cmp rcx, 12
	je .L35eb
	vmovss xmm0, dword ptr [r13 + rcx]
	vmovss xmm1, dword ptr [rbp + rcx - 224]
	vmovss xmm3, dword ptr [rbp + rcx - 340]
	vsubss xmm2, xmm0, xmm1
	vsubss xmm1, xmm3, xmm1
	vsubss xmm0, xmm0, xmm3
	vmovss dword ptr [rbp + rcx - 248], xmm2
	vmovss dword ptr [rbp + rcx - 236], xmm1
	vmovss dword ptr [rbp + rcx - 192], xmm0
	add rcx, 4
	jmp .L359f
.L35eb:
	lea rdi, [r13 + 36]
	mov rsi, r13
	imul r15, rax, 384
	call dot_product_3d
	vmovss dword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [rbp - 236]
	mov eax, 1065353216
	xor r14d, r14d
	lea r12, [r15 + 204522336]
	vmovss dword ptr [r15 + 204522208], xmm0
	vmovss xmm0, dword ptr [rbp - 232]
	vmovss dword ptr [r15 + 204522212], xmm0
	vmovss xmm0, dword ptr [rbp - 228]
	vmovss dword ptr [r15 + 204522216], xmm0
	mov dword ptr [r15 + 204522220], eax
	mov dword ptr [r15 + 204522224], r14d
	mov dword ptr [r15 + 204522228], r14d
	mov dword ptr [r15 + 204522232], eax
	mov dword ptr [r15 + 204522236], eax
	mov dword ptr [r15 + 204522240], eax
	mov dword ptr [r15 + 204522244], eax
	mov dword ptr [r15 + 204522248], r14d
	mov dword ptr [r15 + 204522252], r14d
.L3684:
	cmp r14, 64
	je .L36a6
	lea rsi, [rbp + r14 - 1552]
	lea rdi, [r12 + r14]
	vmovss xmm0, dword ptr [rsi + 12]
	call store_vector_with_w
	add r14, 16
	jmp .L3684
.L36a6:
	vmovss xmm0, dword ptr [rbp - 64]
	vmovups ymm2, ymmword ptr [rbx + 96]
	vmovups ymm3, ymmword ptr [rbx + 128]
	lea r12, [r13 + 36]
	lea rdi, [r15 + 204522544]
	vaddss xmm1, xmm0, dword ptr [rbp - 80]
	mov rsi, r12
	vmovups ymmword ptr [r15 + 204522432], ymm3
	vmovups ymmword ptr [r15 + 204522400], ymm2
	vmovss dword ptr [rbp - 80], xmm1
	vzeroupper
	call store_vector_with_w
	lea rsi, [rbp - 248]
	mov rdi, r12
	lea r14, [r15 + 204522560]
	call dot_product_3d
	vmovss xmm1, dword ptr [rbp - 80]
	mov rdi, r14
	mov rsi, r12
	vsubss xmm0, xmm1, xmm0
	call store_vector_with_w
	lea rsi, [rbp - 192]
	mov rdi, r12
	lea r14, [r15 + 204522576]
	call dot_product_3d
	vmovss xmm1, dword ptr [rbp - 80]
	mov rdi, r14
	mov rsi, r12
	vsubss xmm0, xmm1, xmm0
	call store_vector_with_w
	vmovss xmm8, dword ptr [rbp - 204]
	vmovss xmm2, dword ptr [rbp - 296]
	vmovss xmm7, dword ptr [rbp - 208]
	vmovss xmm3, dword ptr [rbp - 292]
	vmovss xmm0, dword ptr [rbp - 304]
	vmovss xmm9, dword ptr [rip + int_23fd10]
	vmovss xmm6, dword ptr [rip + int_240138]
	vmovss xmm1, dword ptr [rbp - 300]
	lea r14, [rbx + 32]
	mov eax, 30818128
	vsubss xmm10, xmm9, dword ptr [rbx + 1816]
	mov rdi, r14
	vdivss xmm2, xmm2, xmm8
	vdivss xmm3, xmm3, xmm7
	vdivss xmm0, xmm0, xmm8
	vdivss xmm1, xmm1, xmm7
	vmulss xmm4, xmm2, dword ptr [rip + int_24022c]
	vdivss xmm4, xmm4, dword ptr [rbx + 1808]
	vmulss xmm2, xmm2, xmm6
	vmulss xmm3, xmm3, xmm6
	vdivss xmm5, xmm3, dword ptr [rbx + 1812]
	vfmadd213ss xmm10, xmm2, xmm0
	vaddss xmm0, xmm9, dword ptr [rbx + 1820]
	vfmadd213ss xmm0, xmm3, xmm1
	vmovss dword ptr [r15 + 204522320], xmm4
	vmovss dword ptr [r15 + 204522324], xmm5
	vmovss dword ptr [r15 + 204522328], xmm10
	vmovss dword ptr [r15 + 204522332], xmm0
	vmulss xmm0, xmm8, dword ptr [rbp - 448]
	vmulss xmm1, xmm7, dword ptr [rbp - 444]
	vmulss xmm0, xmm0, dword ptr [rbp - 84]
	vmulss xmm1, xmm1, dword ptr [rbp - 88]
	call rax
	vmovss xmm2, dword ptr [rbx + 1776]
	vbroadcastss xmm6, dword ptr [rip + int_2402b4]
	vmovss xmm3, dword ptr [rbx + 1780]
	vmovss xmm4, dword ptr [rbx + 1808]
	vmovss xmm5, dword ptr [rbx + 1812]
	vmovss xmm0, dword ptr [rbx + 1816]
	vmovss xmm1, dword ptr [rbx + 1820]
	xor eax, eax
	lea rdx, [rbp - 376]
	vaddss xmm0, xmm0, dword ptr [rbx + 1832]
	vaddss xmm1, xmm1, dword ptr [rbx + 1836]
	vxorps xmm7, xmm2, xmm6
	vsubss xmm2, xmm3, xmm2
	vmovss dword ptr [r15 + 204522464], xmm4
	vmovss dword ptr [r15 + 204522468], xmm5
	vmulss xmm7, xmm3, xmm7
	vxorps xmm3, xmm3, xmm6
	vdivss xmm7, xmm7, xmm2
	vdivss xmm2, xmm3, xmm2
	vmovss dword ptr [r15 + 204522472], xmm7
	vmovss dword ptr [r15 + 204522476], xmm2
	vmovss xmm2, dword ptr [rbx + 1808]
	vmovss xmm3, dword ptr [rbx + 1812]
	vmovss dword ptr [r15 + 204522480], xmm0
	vmovss dword ptr [r15 + 204522484], xmm1
	vmovss dword ptr [r15 + 204522488], xmm2
	vmovss dword ptr [r15 + 204522492], xmm3
	add r15, 204522272
	mov rcx, qword ptr [rbp - 120]
.L38e3:
	cmp rax, 3
	je .L393d
	vmovss xmm3, dword ptr [rbp + 4*rax - 364]
	vmovss xmm2, dword ptr [rbp + 4*rax - 376]
	vmulss xmm3, xmm3, dword ptr [rbx + 1812]
	vmulss xmm2, xmm2, dword ptr [rbx + 1808]
	vmulss xmm4, xmm1, xmm3
	vfmadd231ss xmm4, xmm2, xmm0
	vsubss xmm4, xmm4, dword ptr [rbp + 4*rax - 352]
	vmovss dword ptr [r15], xmm2
	vmovss dword ptr [r15 + 4], xmm3
	inc rax
	vmovss dword ptr [r15 + 8], xmm4
	vmovss dword ptr [r15 + 12], xmm2
	add r15, 16
	jmp .L38e3
.L393d:
	xor eax, eax
	mov dword ptr [rbx + 37392], eax
	mov dword ptr [rbx + 37396], eax
	mov byte ptr [204922258], al
	mov byte ptr [204283009], al
	mov qword ptr [GAME_C2D1C70], r14
	imul eax, dword ptr [r13 + 88], 65537
	vmovups ymm0, ymmword ptr [rdx]
	vmovups ymm1, ymmword ptr [rdx + 24]
	mov rsi, qword ptr [rbp - 48]
	mov edi, dword ptr [rbp - 92]
	vmovups ymm2, ymmword ptr [rbp - 480]
	add eax, dword ptr [rcx + 88]
	mov rcx, qword ptr [rbp - 176]
	mov dword ptr [rcx + 196], esi
	mov dword ptr [rcx + 200], edi
	mov dword ptr [rcx + 204], eax
	vmovups ymmword ptr [rcx + 208], ymm0
	vmovups ymmword ptr [rcx + 232], ymm1
	vmovups ymm1, ymmword ptr [rbp - 464]
	vmovups ymmword ptr [rcx + 264], ymm2
	vmovups ymmword ptr [rcx + 280], ymm1
	push 1
	pop rax
	mov dword ptr [rcx + 372], eax
	mov dword ptr [rip + int_2c902c], esi
	mov dword ptr [rip + int_2cd648], eax
	inc dword ptr [rip + int_2cd624]
	mov dword ptr [rip + memory_int_2cd630], esi
.L39e6:
	add rsp, 1512
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.else
	lea rax, [rdi - 65536]
	shr rax, 16
	cmp rax, 2147483647
	setb al
	test dil, 7
	sete cl
	and cl, al
	movzx eax, cl
	ret
	.globl inside_2829_v3
inside_2829_v3:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1496
	mov eax, dword ptr [GAME_EAB6FE8]
	mov r14d, dword ptr [GAME_EB99614]
	mov r9, qword ptr [rdi + 1880]
	inc dword ptr [rip + data_2cd620_v3]
	mov r12, rdi
	cmp dword ptr [rip + is_render_shutdown_started], 0
	je .Lv3_28b1
	mov eax, dword ptr [rip + is_render_shutdown_started]
	cmp eax, 1
	jne .Lv3_29e1
	mov dword ptr [rip + is_render_shutdown_started], 2
	mov dword ptr [rip + data_2cd644_v3], r14d
	mov dword ptr [rip + int_2cd648], 0
	mov dword ptr [rip + int_2c902c], 4294967295
	mov ebx, r14d
	and qword ptr [rip + long_2cd938], 0
	and qword ptr [rip + long_2cd7c0], 0
	jmp .Lv3_29e7
.Lv3_28b1:
	mov rcx, qword ptr [rip + data_2cd940_v3]
	and eax, 1
	test rcx, rcx
	je .Lv3_28dc
	cmp qword ptr [r12 + 1888], 0
	jne .Lv3_28dc
	cmp dword ptr [rip + portal_override_mode], 0
	je .Lv3_28dc
	mov qword ptr [r12 + 1888], rcx
.Lv3_28dc:
	imul rax, rax, 376
	lea r13, [rip + data_2cd650]
	and qword ptr [rax + r13 + 368], 0
	mov ecx, dword ptr [rip + portal_override_mode]
	cmp ecx, 2
	setge cl
	test r9, r9
	setne dl
	and dl, cl
	cmp dl, 1
	jne .Lv3_33c9
	lea rbx, [r12 + 32]
	add r13, rax
	mov qword ptr [rbp - 72], r12
	push 4
	pop rdx
	lea r12, [rip + data_2cd558_v3]
	lea rax, [rip + data_2d0f3c]
.Lv3_292d:
	sub edx, 1
	jb .Lv3_2957
	mov r8d, dword ptr [rip + int_2d0f38]
	test r8b, 1
	jne .Lv3_292d
	mov ecx, 196
	mov rdi, r12
	mov rsi, rax
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov ecx, dword ptr [rip + int_2d0f38]
	cmp ecx, r8d
	jne .Lv3_292d
.Lv3_2957:
	lea rdi, [r9 + 16]
	lea rsi, [rbp - 416]
	mov qword ptr [rbp - 176], r9
	mov qword ptr [rbp - 96], rdi
	call copy_viewport_camera_matrix
	and qword ptr [rbp - 592], 0
	cmp byte ptr [rip + data_2cd610_v3], 0
	push -1
	pop rax
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rbp - 232], rbx
	je .Lv3_29d8
	cmp byte ptr [rip + data_2cd611_v3], 0
	jne .Lv3_29d8
	cmp byte ptr [rip + data_2cd613_v3], 0
	je .Lv3_2a06
	movzx ebx, byte ptr [rip + data_2cd614_v3]
	cmp rbx, 1
	ja .Lv3_2a06
	imul rax, rbx, 92
	lea rdi, [rbp - 416]
	lea rdx, [rbp - 1536]
	add r12, rax
	mov rsi, r12
	call clip_portal_outline_to_screen
	cmp eax, 1
	sbb eax, eax
	or eax, ebx
	mov qword ptr [rbp - 48], rax
.Lv3_29d8:
	mov r12, qword ptr [rbp - 72]
	jmp .Lv3_2bd8
.Lv3_29e1:
	mov ebx, dword ptr [rip + data_2cd644_v3]
.Lv3_29e7:
	call reset_portal_view_globals
	sub r14d, ebx
	cmp r14d, 5
	jb .Lv3_3a6d
	mov rdi, r12
	call remove_portal_view_phase
	jmp .Lv3_33ee
.Lv3_2a06:
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	mov qword ptr [rbp - 128], r13
	xor ebx, ebx
	lea r13, [rbp - 416]
	lea r15, [rbp - 1536]
	vmovaps xmmword ptr [rbp - 64], xmm0
.Lv3_2a28:
	cmp rbx, 2
	je .Lv3_2abf
	imul rsi, rbx, 92
	mov rdi, r13
	mov rdx, r15
	add rsi, r12
	call clip_portal_outline_to_screen
	mov ecx, eax
	sar eax, 31
	vxorps xmm0, xmm0, xmm0
	andn eax, eax, ecx
	imul rdi, rax, 12
	push 1
	pop rsi
	xor r8d, r8d
.Lv3_2a5c:
	cmp rdi, r8
	je .Lv3_2a9d
	mov eax, esi
	vmovss xmm1, dword ptr [rbp + r8 - 1536]
	inc esi
	cdq
	idiv ecx
	imul rax, rdx, 12
	vmovss xmm2, dword ptr [rbp + rax - 1536]
	vmulss xmm2, xmm2, dword ptr [rbp + r8 - 1532]
	add r8, 12
	vfmsub231ss xmm2, xmm1, dword ptr [rbp + rax - 1532]
	vaddss xmm0, xmm0, xmm2
	jmp .Lv3_2a5c
.Lv3_2a9d:
	vxorps xmm1, xmm0, xmmword ptr [rbp - 64]
	vmaxss xmm0, xmm1, xmm0
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	vmovss dword ptr [rbp + 4*rbx - 592], xmm0
	inc rbx
	jmp .Lv3_2a28
.Lv3_2abf:
	vmovss xmm2, dword ptr [rbp - 592]
	vmovss xmm3, dword ptr [rbp - 588]
	cmp dword ptr [rip + int_2c902c], 0
	je .Lv3_2af4
	mov eax, dword ptr [rip + int_2c902c]
	xor ecx, ecx
	cmp eax, 1
	lea rax, [rip + data_2433f8_v3]
	sete cl
	vmovss xmm0, dword ptr [rax + 4*rcx]
	jmp .Lv3_2afc
.Lv3_2af4:
	vmovss xmm0, dword ptr [rip + int_240840]
.Lv3_2afc:
	vmulss xmm4, xmm2, xmm0
	xor ebx, ebx
	mov r12, qword ptr [rbp - 72]
	mov r13, qword ptr [rbp - 128]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm3, xmm4
	seta r15b
	vucomiss xmm0, xmm2
	jb .Lv3_2b26
	vucomiss xmm0, xmm3
	jae .Lv3_2bd8
.Lv3_2b26:
	cmp dword ptr [rip + int_2c902c], 0
	js .Lv3_2b8c
	movsxd rax, dword ptr [rip + int_2c902c]
	vxorps xmm1, xmm1, xmm1
	vmovss xmm0, dword ptr [rbp + 4*rax - 592]
	vucomiss xmm0, xmm1
	jbe .Lv3_2b8c
	lea rdi, [rip + data_2cd558_v3]
	lea rsi, [rip + data_2cd5b4_v3]
	vmovaps xmmword ptr [rbp - 64], xmm2
	vmovaps xmmword ptr [rbp - 160], xmm3
	vmovss dword ptr [rbp - 48], xmm4
	call are_portals_on_same_plane
	vmovss xmm4, dword ptr [rbp - 48]
	vmovaps xmm3, xmmword ptr [rbp - 160]
	vmovaps xmm2, xmmword ptr [rbp - 64]
	test eax, eax
	je .Lv3_2b8c
	mov eax, dword ptr [rip + int_2c902c]
	jmp .Lv3_2bd4
.Lv3_2b8c:
	cmp dword ptr [rip + int_2c902c], 0
	mov bl, r15b
	js .Lv3_2bd2
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm2, xmm0
	jbe .Lv3_2bd2
	vucomiss xmm3, xmm0
	jbe .Lv3_2bd2
	vmovss xmm1, dword ptr [rip + int_24091c]
	vcmpltss xmm0, xmm4, xmm3
	mov eax, ebx
	vblendvps xmm0, xmm2, xmm3, xmm0
	mov qword ptr [rbp - 48], rax
	vucomiss xmm1, xmm0
	jbe .Lv3_2bd8
	mov eax, dword ptr [rip + int_2c902c]
	xor eax, 1
	jmp .Lv3_2bd4
.Lv3_2bd2:
	mov eax, ebx
.Lv3_2bd4:
	mov qword ptr [rbp - 48], rax
.Lv3_2bd8:
	mov eax, r14d
	sub eax, dword ptr [rip + data_2cd94c_v3]
	cmp eax, 1
	ja .Lv3_2c00
	vmovups ymm0, ymmword ptr [rip + data_2cd968]
	vmovups ymmword ptr [rbp - 632], ymm0
	vmovups ymm0, ymmword ptr [rip + block_2cd950]
	jmp .Lv3_2c18
.Lv3_2c00:
	vmovups ymm0, ymmword ptr [rbp - 416]
	vmovups ymm1, ymmword ptr [rbp - 392]
	vmovups ymmword ptr [rbp - 632], ymm1
.Lv3_2c18:
	vmovups ymmword ptr [rbp - 656], ymm0
	vmovups ymm1, ymmword ptr [rbp - 392]
	vmovups ymm0, ymmword ptr [rbp - 416]
	lea r15, [rip + data_2cd558_v3]
	mov dword ptr [rip + data_2cd94c_v3], r14d
	mov ecx, 196
	mov rdi, r13
	mov rsi, r15
	vmovups ymmword ptr [rip + data_2cd968], ymm1
	vmovups ymmword ptr [rip + block_2cd950], ymm0
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	vmovups ymm1, ymmword ptr [rbp - 392]
	vmovups ymm0, ymmword ptr [rbp - 416]
	cmp dword ptr [rbp - 48], 0
	vmovups ymmword ptr [r13 + 336], ymm1
	vmovups ymmword ptr [r13 + 312], ymm0
	mov dword ptr [r13 + 368], 1
	js .Lv3_33c9
	lea rsi, [rip + data_2c9030_v3]
	mov edi, 203854056
	vzeroupper
	call function_3b94_v3
	test eax, eax
	je .Lv3_32f5
	lea rsi, [rip + data_2c9038_v3]
	mov edi, GAME_DAFABE0
	call function_3b94_v3
	test eax, eax
	je .Lv3_33c1
	mov qword ptr [rbp - 128], r13
	mov byte ptr [rip + data_2cd988_v3], 0
	mov rcx, qword ptr [rbp - 48]
	mov eax, ecx
	imul rbx, rax, 92
	mov eax, ecx
	xor eax, 1
	imul r13, rax, 92
	add rbx, r15
	add r13, r15
	cmp dword ptr [rip + int_2cd648], 0
	je .Lv3_2cfa
	mov eax, dword ptr [rip + int_2c902c]
.Lv3_2cfa:
	mov rdi, rbx
	mov rsi, r13
	call are_portals_on_same_plane
	mov rdx, qword ptr [203854056]
	mov r14d, eax
	lea rdi, [rbp - 416]
	lea rsi, [rbp - 656]
	mov ecx, r14d
	xor ecx, 1
	mov rax, qword ptr [rdx + 8]
	mov rdx, rbx
	movzx r15d, word ptr [rax + 56]
	movzx eax, word ptr [rax + 58]
	mov dword ptr [rbp - 120], eax
	mov rax, qword ptr [rbp - 176]
	vmovss xmm0, dword ptr [rax + 1816]
	vmovss dword ptr [rbp - 100], xmm0
	vmovss xmm0, dword ptr [rax + 1820]
	vmovss dword ptr [rbp - 104], xmm0
	call compute_portal_screen_bounds
	vmovaps xmm2, xmm0
	mov dword ptr [rbp - 108], r14d
	test r14d, r14d
	je .Lv3_2dae
	lea rdi, [rbp - 416]
	lea rsi, [rbp - 656]
	mov rdx, r13
	xor ecx, ecx
	vmovaps xmmword ptr [rbp - 176], xmm2
	vmovaps xmmword ptr [rbp - 64], xmm1
	call compute_portal_screen_bounds
	vmovaps xmm2, xmmword ptr [rbp - 176]
	vminps xmm2, xmm0, xmm2
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmaxps xmm0, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovaps xmm1, xmmword ptr [rbp - 64]
.Lv3_2dae:
	vcvtsi2ss xmm0, xmm15, r15d
	vmovlps qword ptr [rbp - 512], xmm1
	vmovss xmm1, dword ptr [rip + int_2409f4]
	vmovss xmm5, dword ptr [rip + int_240138]
	mov r8d, r15d
	xor eax, eax
	mov dword ptr [rbp - 1536], r15d
	vmovlps qword ptr [rbp - 712], xmm2
	vmovss dword ptr [rbp - 204], xmm0
	mov r9d, dword ptr [rbp - 120]
	vcvtsi2ss xmm0, xmm15, r9d
	mov dword ptr [rbp - 1532], r9d
	vmovss dword ptr [rbp - 208], xmm0
	vmovss xmm0, dword ptr [rip + data_2406ac_v3]
	push 64
	pop rcx
.Lv3_2e0a:
	cmp rax, 8
	je .Lv3_2edd
	mov edx, dword ptr [rbp + rax - 1536]
	vmovss xmm3, dword ptr [rbp + rax - 512]
	mov esi, 128
	vinsertps xmm3, xmm3, dword ptr [rbp + rax - 712], 16
	vcvtsi2ss xmm2, xmm15, edx
	vbroadcastss xmm4, xmm2
	vmulps xmm3, xmm3, xmm4
	vcvttps2dq xmm3, xmm3
	vpaddd xmm3, xmm3, xmm0
	vpsrad xmm4, xmm3, 31
	vpsrld xmm4, xmm4, 28
	vpaddd xmm3, xmm3, xmm4
	vpsrad xmm3, xmm3, 4
	vphsubd xmm4, xmm3, xmm3
	vmovd edi, xmm4
	vmovaps xmm4, xmm1
	cmp edi, 8
	jl .Lv3_2e82
	shl edi, 4
	mov esi, ecx
	cmp edi, edx
	cmovge edi, edx
	vcvtsi2ss xmm4, xmm15, edi
	cmp edi, 65
	cmovge esi, edi
.Lv3_2e82:
	vpextrd edx, xmm3, 1
	vdivss xmm3, xmm4, xmm2
	mov dword ptr [rbp + rax - 592], esi
	shl edx, 4
	vmovss dword ptr [rbp + rax - 192], xmm3
	vcvtsi2ss xmm3, xmm15, edx
	vfmadd231ss xmm3, xmm4, xmm5
	vdivss xmm2, xmm3, xmm2
	vcvtsi2ss xmm3, xmm15, esi
	vdivss xmm3, xmm3, xmm4
	vmovss dword ptr [rbp + rax - 288], xmm2
	vmovss dword ptr [rbp + rax - 432], xmm3
	vfnmadd213ss xmm3, xmm2, xmm5
	vmovss dword ptr [rbp + rax - 424], xmm3
	add rax, 4
	jmp .Lv3_2e0a
.Lv3_2edd:
	vmovsd xmm2, qword ptr [rbp - 288]
	vmovsd xmm3, qword ptr [rip + data_241af0_v3]
	lea r15, [rbp - 416]
	vmovsd xmm0, qword ptr [rbp - 192]
	lea rax, [rbp - 464]
	mov r14, rbx
	.byte 0xc4,0xe2,0x69,0xa8,0x1d,0xa1,0xe1,0x23,0x00
	vmovsd xmm1, qword ptr [r15 + 48]
	vdivps xmm1, xmm0, xmm1
	vdivps xmm0, xmm3, xmm0
	vmovaps xmmword ptr [rbp - 160], xmm1
	vmovaps xmmword ptr [rbp - 528], xmm0
	vmovlhps xmm0, xmm1, xmm0
	vmovd xmm1, r8d
	vmovaps xmmword ptr [rax], xmm0
	lea rax, [rbp - 592]
	mov rax, qword ptr [rax]
	vpinsrd xmm1, xmm1, r9d, 1
	vmovq xmm0, rax
	mov ecx, eax
	shr rax, 32
	vpsubd xmm1, xmm1, xmm0
	vpsrld xmm2, xmm1, 31
	vpaddd xmm1, xmm1, xmm2
	vpsrad xmm1, xmm1, 1
	vpunpcklqdq xmm0, xmm1, xmm0
	vmovdqa xmmword ptr [rbp - 304], xmm1
	vpxor xmm1, xmm1, xmm1
	vmovdqa xmmword ptr [rbp - 448], xmm0
	vmovss xmm0, dword ptr [rbp - 100]
	vmovss dword ptr [rip + data_2cd998_v3], xmm0
	vmovss xmm0, dword ptr [rbp - 104]
	vmovss dword ptr [rip + data_2cd99c_v3], xmm0
	vcvtsi2ss xmm0, xmm15, ecx
	mov ecx, 1840
	vmovss dword ptr [rbp - 200], xmm0
	vmovss dword ptr [rip + data_2cd9a8_v3], xmm0
	vcvtsi2ss xmm0, xmm15, eax
	mov eax, 28591344
	vmovss dword ptr [rbp - 196], xmm0
	vmovss dword ptr [rip + data_2cd9ac_v3], xmm0
	vxorps xmm0, xmm0, xmm0
	mov rbx, qword ptr [rbp - 232]
	mov rsi, qword ptr [rbp - 96]
	mov rdi, rbx
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov rdi, rbx
	mov byte ptr [r12 + 1874], 1
	mov word ptr [r12 + 16], 18431
	vmovss dword ptr [rbp - 64], xmm0
	call rax
	lea rcx, [rbp - 360]
	mov rdi, r14
	mov rsi, r13
	mov rdx, r15
	call transform_matrix_through_portal
	lea r15, [rbp - 712]
	lea rdx, [rbp - 656]
	mov rdi, r14
	mov rsi, r13
	mov qword ptr [rbp - 120], r14
	mov rcx, r15
	call transform_matrix_through_portal
	lea r12, [rbp - 1536]
	lea rdi, [rbp - 360]
	mov rsi, r12
	call expand_matrix_to_4x4
	mov rdi, r15
	mov r15, rbx
	lea rbx, [rbp - 592]
	mov rsi, rbx
	call expand_matrix_to_4x4
	mov rsi, r12
	mov r12, qword ptr [rbp - 72]
	mov eax, 143337296
	mov rdi, r15
	mov rdx, rbx
	call rax
	vmovshdup xmm0, xmmword ptr [rbp - 160]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovss dword ptr [rbp - 176], xmm0
	call atan2_approx
	vmovddup xmm1, qword ptr [rbp - 528]
	vmovaps xmm2, xmmword ptr [rbp - 96]
	vaddss xmm0, xmm0, xmm0
	vmovups xmmword ptr [r12 + 1816], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 160]
	vdivss xmm1, xmm1, xmm2
	.byte 0xc4,0xe2,0x69,0xa9,0x15,0xd0,0xd0,0x23,0x00
	vmovss dword ptr [rbp - 160], xmm1
	vmovaps xmmword ptr [rbp - 96], xmm2
	push 2
	pop rbx
	mov r14d, 28549936
.Lv3_30d6:
	sub ebx, 1
	jb .Lv3_3130
	vmulss xmm1, xmm0, dword ptr [rip + int_240344]
	vmovss xmm0, dword ptr [rbp - 64]
	vmovss xmm2, dword ptr [r12 + 1776]
	vmovss xmm3, dword ptr [r12 + 1780]
	mov rdi, r15
	vaddss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 64], xmm0
	vmovss xmm1, dword ptr [rbp - 160]
	call r14
	vmovss xmm0, dword ptr [rbp - 176]
	vsubss xmm0, xmm0, dword ptr [r12 + 1812]
	vaddss xmm0, xmm0, xmm0
	vdivss xmm0, xmm0, dword ptr [rbp - 96]
	jmp .Lv3_30d6
.Lv3_3130:
	vcvtdq2ps xmm0, xmmword ptr [rbp - 304]
	vmovss xmm1, dword ptr [rbp - 200]
	mov rdi, r15
	lea r15, [rbp - 288]
	vmovss xmm2, dword ptr [rbp - 196]
	mov eax, 60915600
	mov rsi, r15
	vmovlps qword ptr [r15], xmm0
	vmovss dword ptr [r15 + 8], xmm1
	vmovsd xmm1, qword ptr [rip + block_242250]
	vmovss dword ptr [r15 + 12], xmm2
	vmovsd qword ptr [r15 + 16], xmm1
	call rax
	vmovss xmm0, dword ptr [r15]
	vmovss xmm1, dword ptr [r15 + 4]
	vmovss xmm2, dword ptr [r15 + 8]
	vmovss xmm3, dword ptr [r15 + 12]
	mov eax, 108793968
	call rax
	vmovss xmm0, dword ptr [rbp - 324]
	mov eax, 2147483648
	lea rbx, [r13 + 36]
	mov rsi, r13
	mov rdi, rbx
	vmovss dword ptr [r12 + 1904], xmm0
	vmovss xmm0, dword ptr [rbp - 320]
	vmovss dword ptr [r12 + 1908], xmm0
	vmovss xmm0, dword ptr [rbp - 316]
	vmovss dword ptr [r12 + 1912], xmm0
	mov dword ptr [r12 + 1916], 1065353216
	mov ecx, dword ptr [rbp - 336]
	mov edx, dword ptr [rbp - 332]
	xor ecx, eax
	xor edx, eax
	xor eax, dword ptr [rbp - 328]
	mov dword ptr [r12 + 1920], ecx
	mov dword ptr [r12 + 1924], edx
	mov dword ptr [r12 + 1928], eax
	mov dword ptr [r12 + 1932], 0
	vmovss xmm0, dword ptr [r12 + 1780]
	vmovss dword ptr [r12 + 1936], xmm0
	vmovss xmm0, dword ptr [rip + int_2cd9b0]
	vmovss dword ptr [rbp - 64], xmm0
	call dot_product_3d
	vmovss xmm2, dword ptr [rbp - 64]
	vmovaps xmm4, xmm0
	vxorps xmm1, xmm1, xmm1
	vbroadcastss xmm3, dword ptr [rip + int_2402b4]
	vminss xmm0, xmm2, dword ptr [rip + int_23ff64]
	vcmpltss xmm1, xmm1, xmm2
	vmovss xmm2, dword ptr [r13 + 32]
	vandps xmm5, xmm1, xmm0
	vmovss xmm0, dword ptr [r13 + 24]
	vmovss xmm1, dword ptr [r13 + 28]
	vxorps xmm0, xmm0, xmm3
	vmovaps xmmword ptr [rbp - 96], xmm0
	vxorps xmm0, xmm1, xmm3
	vmovsd xmm1, qword ptr [r13 + 48]
	vmovaps xmmword ptr [rbp - 176], xmm0
	vxorps xmm0, xmm2, xmm3
	vmovaps xmmword ptr [rbp - 160], xmm0
	cmp dword ptr [rbp - 108], 0
	vxorps xmm0, xmm1, xmm3
	vmovsd qword ptr [rbp - 136], xmm1
	vmovlps qword ptr [rbp - 144], xmm0
	je .Lv3_340c
	mov r14, rbx
	mov rbx, qword ptr [rbp - 120]
	lea r15, [r13 + 24]
	xor eax, eax
.Lv3_32d5:
	cmp rax, 3
	je .Lv3_32fc
	vmovss xmm0, dword ptr [rbx + 4*rax]
	vsubss xmm0, xmm0, dword ptr [r13 + 4*rax]
	vmovss dword ptr [rbp + 4*rax - 256], xmm0
	inc rax
	jmp .Lv3_32d5
.Lv3_32f5:
	mov al, 1
	jmp .Lv3_33c3
.Lv3_32fc:
	lea r12, [rbp - 256]
	lea rsi, [r13 + 12]
	vmovss dword ptr [rbp - 64], xmm4
	vmovaps xmmword ptr [rbp - 304], xmm5
	mov rdi, r12
	call dot_product_3d
	mov rdi, r12
	mov rsi, r15
	vmovss dword ptr [rbp - 512], xmm0
	call dot_product_3d
	vmovsd xmm1, qword ptr [rbx + 48]
	vmovaps xmm5, xmmword ptr [rbp - 304]
	vmovss xmm4, dword ptr [rbp - 64]
	xor eax, eax
	mov rbx, r14
	vmovss dword ptr [rbp - 508], xmm0
	vmovsd qword ptr [rbp - 192], xmm1
.Lv3_3356:
	cmp rax, 2
	je .Lv3_339f
	vmovss xmm0, dword ptr [rbp + 4*rax - 512]
	vmovss xmm1, dword ptr [rbp + 4*rax - 192]
	vsubss xmm2, xmm0, xmm1
	vminss xmm2, xmm2, dword ptr [rbp + 4*rax - 144]
	vaddss xmm0, xmm0, xmm1
	vmaxss xmm0, xmm0, dword ptr [rbp + 4*rax - 136]
	vmovss dword ptr [rbp + 4*rax - 144], xmm2
	vmovss dword ptr [rbp + 4*rax - 136], xmm0
	inc rax
	jmp .Lv3_3356
.Lv3_339f:
	vmovss xmm0, dword ptr [rbp - 144]
	vmovss xmm3, dword ptr [rbp - 140]
	vmovss xmm1, dword ptr [rbp - 136]
	vmovss xmm2, dword ptr [rbp - 132]
	jmp .Lv3_3415
.Lv3_33c1:
	mov al, 2
.Lv3_33c3:
	mov byte ptr [rip + data_2cd988_v3], al
.Lv3_33c9:
	cmp dword ptr [rip + int_2cd648], 0
	je .Lv3_33da
	vzeroupper
	call reset_portal_view_globals
.Lv3_33da:
	mov dword ptr [rip + int_2cd648], 0
	mov dword ptr [rip + int_2c902c], 4294967295
.Lv3_33ee:
	mov eax, 30231712
	mov rdi, r12
	add rsp, 1496
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	jmp rax
.Lv3_340c:
	vmovshdup xmm2, xmm1
	vshufps xmm3, xmm0, xmm0, 245
.Lv3_3415:
	vsubss xmm4, xmm5, xmm4
	lea r14, [r13 + 12]
	lea rax, [rbp - 512]
	xor ecx, ecx
	vmovss dword ptr [rbp - 64], xmm4
.Lv3_342b:
	cmp rcx, 4
	je .Lv3_348a
	vmovaps xmm4, xmm0
	cmp rcx, 2
	jb .Lv3_343f
	vmovaps xmm4, xmm1
.Lv3_343f:
	vmovaps xmm6, xmm3
	cmp rcx, 3
	je .Lv3_344d
	vmovaps xmm6, xmm2
.Lv3_344d:
	vmovaps xmm5, xmm3
	test rcx, rcx
	je .Lv3_345a
	vmovaps xmm5, xmm6
.Lv3_345a:
	xor edx, edx
.Lv3_345c:
	cmp rdx, 3
	je .Lv3_3481
	vmovss xmm6, dword ptr [r13 + 4*rdx + 12]
	vfmadd213ss xmm6, xmm4, dword ptr [r13 + 4*rdx]
	vfmadd231ss xmm6, xmm5, dword ptr [r13 + 4*rdx + 24]
	vmovss dword ptr [rax + 4*rdx], xmm6
	inc rdx
	jmp .Lv3_345c
.Lv3_3481:
	inc rcx
	add rax, 12
	jmp .Lv3_342b
.Lv3_348a:
	mov rax, qword ptr [GAME_EAB75D0]
	mov r15d, 203853888
	lea r12, [rbp - 512]
	mov qword ptr [GAME_C30C120], rax
	mov qword ptr [203853736], 0
.Lv3_34b3:
	cmp r15, 203853952
	je .Lv3_34e8
	lea rdi, [r15 - 144]
	vxorps xmm0, xmm0, xmm0
	mov rsi, r12
	call store_vector_with_w
	vxorps xmm0, xmm0, xmm0
	mov rdi, r15
	mov rsi, r12
	call store_vector_with_w
	add r15, 16
	add r12, 12
	jmp .Lv3_34b3
.Lv3_34e8:
	mov edi, 203853824
	vxorps xmm0, xmm0, xmm0
	mov rsi, r14
	call store_vector_with_w
	vmovaps xmm0, xmmword ptr [rbp - 96]
	mov edi, 203853856
	mov rsi, rbx
	vmovss dword ptr [203853840], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 176]
	vmovss dword ptr [203853844], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vmovss dword ptr [203853848], xmm0
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [203853852], 0
	call store_vector_with_w
	vmovss xmm0, dword ptr [rbp - 64]
	mov edi, 203853952
	mov rsi, rbx
	call store_vector_with_w
	mov eax, 1065353216
	vbroadcastss xmm2, dword ptr [rip + int_2409f8]
	mov dword ptr [203853808], eax
	mov dword ptr [203853872], 768
	mov rcx, qword ptr [rbp - 48]
	add ecx, 1347572736
	mov qword ptr [GAME_C30C178], rcx
	mov dword ptr [GAME_C30C210], 1
	mov dword ptr [GAME_AD1C120], 3
	mov dword ptr [GAME_AD21BF0], eax
	mov eax, dword ptr [GAME_EAB6FE8]
	mov ecx, dword ptr [229910504]
	mov r12, qword ptr [rbp - 72]
	mov dword ptr [rbp - 216], ecx
	mov rcx, qword ptr [GAME_DC269A0]
	mov qword ptr [rbp - 224], rcx
	xor ecx, ecx
	vmovd xmm0, dword ptr [229910508]
	vmovsd xmm1, qword ptr [rbp - 224]
	vpinsrw xmm0, xmm0, word ptr [229910510], 1
	vpmovsxwd xmm0, xmm0
	vcvtdq2ps xmm0, xmm0
	vfmadd213ps xmm2, xmm0, xmm1
	vmovlps qword ptr [rbp - 224], xmm2
.Lv3_3600:
	cmp rcx, 12
	je .Lv3_364c
	vmovss xmm0, dword ptr [r13 + rcx]
	vmovss xmm1, dword ptr [rbp + rcx - 224]
	vmovss xmm3, dword ptr [rbp + rcx - 324]
	vsubss xmm2, xmm0, xmm1
	vsubss xmm1, xmm3, xmm1
	vsubss xmm0, xmm0, xmm3
	vmovss dword ptr [rbp + rcx - 256], xmm2
	vmovss dword ptr [rbp + rcx - 244], xmm1
	vmovss dword ptr [rbp + rcx - 192], xmm0
	add rcx, 4
	jmp .Lv3_3600
.Lv3_364c:
	mov rdi, rbx
	mov rsi, r13
	imul r14, rax, 384
	call dot_product_3d
	vmovss dword ptr [rbp - 96], xmm0
	vmovss xmm0, dword ptr [rbp - 244]
	mov eax, 1065353216
	xor ebx, ebx
	lea r15, [r14 + 203854304]
	vmovss dword ptr [r14 + 203854176], xmm0
	vmovss xmm0, dword ptr [rbp - 240]
	vmovss dword ptr [r14 + 203854180], xmm0
	vmovss xmm0, dword ptr [rbp - 236]
	vmovss dword ptr [r14 + 203854184], xmm0
	mov dword ptr [r14 + 203854188], eax
	mov dword ptr [r14 + 203854192], ebx
	mov dword ptr [r14 + 203854196], ebx
	mov dword ptr [r14 + 203854200], eax
	mov dword ptr [r14 + 203854204], eax
	mov dword ptr [r14 + 203854208], eax
	mov dword ptr [r14 + 203854212], eax
	mov dword ptr [r14 + 203854216], ebx
	mov dword ptr [r14 + 203854220], ebx
.Lv3_36e3:
	cmp rbx, 64
	je .Lv3_3705
	lea rsi, [rbp + rbx - 1536]
	lea rdi, [r15 + rbx]
	vmovss xmm0, dword ptr [rsi + 12]
	call store_vector_with_w
	add rbx, 16
	jmp .Lv3_36e3
.Lv3_3705:
	vmovss xmm0, dword ptr [rbp - 64]
	vmovups ymm2, ymmword ptr [r12 + 96]
	vmovups ymm3, ymmword ptr [r12 + 128]
	lea rbx, [r13 + 36]
	lea rdi, [r14 + 203854512]
	vaddss xmm1, xmm0, dword ptr [rbp - 96]
	mov rsi, rbx
	vmovups ymmword ptr [r14 + 203854400], ymm3
	vmovups ymmword ptr [r14 + 203854368], ymm2
	vmovss dword ptr [rbp - 96], xmm1
	vzeroupper
	call store_vector_with_w
	lea rsi, [rbp - 256]
	mov rdi, rbx
	lea r15, [r14 + 203854528]
	call dot_product_3d
	vmovss xmm1, dword ptr [rbp - 96]
	mov rdi, r15
	mov rsi, rbx
	vsubss xmm0, xmm1, xmm0
	call store_vector_with_w
	lea rsi, [rbp - 192]
	mov rdi, rbx
	lea r15, [r14 + 203854544]
	call dot_product_3d
	vmovss xmm1, dword ptr [rbp - 96]
	mov rdi, r15
	mov rsi, rbx
	vsubss xmm0, xmm1, xmm0
	call store_vector_with_w
	vmovss xmm8, dword ptr [rbp - 204]
	vmovss xmm2, dword ptr [rbp - 280]
	vmovss xmm7, dword ptr [rbp - 208]
	vmovss xmm3, dword ptr [rbp - 276]
	vmovss xmm0, dword ptr [rbp - 288]
	vmovss xmm9, dword ptr [rip + int_23fd10]
	vmovss xmm6, dword ptr [rip + int_240138]
	vmovss xmm1, dword ptr [rbp - 284]
	mov eax, 28591344
	vsubss xmm10, xmm9, dword ptr [r12 + 1816]
	vdivss xmm2, xmm2, xmm8
	vdivss xmm3, xmm3, xmm7
	vdivss xmm0, xmm0, xmm8
	vdivss xmm1, xmm1, xmm7
	vmulss xmm4, xmm2, dword ptr [rip + int_24022c]
	vdivss xmm4, xmm4, dword ptr [r12 + 1808]
	vmulss xmm2, xmm2, xmm6
	vmulss xmm3, xmm3, xmm6
	vdivss xmm5, xmm3, dword ptr [r12 + 1812]
	vfmadd213ss xmm10, xmm2, xmm0
	vaddss xmm0, xmm9, dword ptr [r12 + 1820]
	vfmadd213ss xmm0, xmm3, xmm1
	vmovss dword ptr [r14 + 203854288], xmm4
	vmovss dword ptr [r14 + 203854292], xmm5
	vmovss dword ptr [r14 + 203854296], xmm10
	vmovss dword ptr [r14 + 203854300], xmm0
	vmulss xmm0, xmm8, dword ptr [rbp - 432]
	vmulss xmm1, xmm7, dword ptr [rbp - 428]
	mov rbx, qword ptr [rbp - 232]
	vmulss xmm0, xmm0, dword ptr [rbp - 100]
	vmulss xmm1, xmm1, dword ptr [rbp - 104]
	mov rdi, rbx
	call rax
	vmovss xmm2, dword ptr [r12 + 1776]
	vbroadcastss xmm6, dword ptr [rip + int_2402b4]
	vmovss xmm3, dword ptr [r12 + 1780]
	vmovss xmm4, dword ptr [r12 + 1808]
	vmovss xmm5, dword ptr [r12 + 1812]
	vmovss xmm0, dword ptr [r12 + 1816]
	vmovss xmm1, dword ptr [r12 + 1820]
	xor eax, eax
	vaddss xmm0, xmm0, dword ptr [r12 + 1832]
	vaddss xmm1, xmm1, dword ptr [r12 + 1836]
	vxorps xmm7, xmm2, xmm6
	vsubss xmm2, xmm3, xmm2
	vmovss dword ptr [r14 + 203854432], xmm4
	vmovss dword ptr [r14 + 203854436], xmm5
	vmulss xmm7, xmm3, xmm7
	vxorps xmm3, xmm3, xmm6
	vdivss xmm7, xmm7, xmm2
	vdivss xmm2, xmm3, xmm2
	vmovss dword ptr [r14 + 203854440], xmm7
	vmovss dword ptr [r14 + 203854444], xmm2
	vmovss xmm2, dword ptr [r12 + 1808]
	vmovss xmm3, dword ptr [r12 + 1812]
	vmovss dword ptr [r14 + 203854448], xmm0
	vmovss dword ptr [r14 + 203854452], xmm1
	vmovss dword ptr [r14 + 203854456], xmm2
	vmovss dword ptr [r14 + 203854460], xmm3
	add r14, 203854240
.Lv3_395a:
	cmp rax, 3
	je .Lv3_39b8
	vmovss xmm3, dword ptr [rbp + 4*rax - 348]
	vmovss xmm2, dword ptr [rbp + 4*rax - 360]
	vmulss xmm3, xmm3, dword ptr [r12 + 1812]
	vmulss xmm2, xmm2, dword ptr [r12 + 1808]
	vmulss xmm4, xmm1, xmm3
	vfmadd231ss xmm4, xmm2, xmm0
	vsubss xmm4, xmm4, dword ptr [rbp + 4*rax - 336]
	vmovss dword ptr [r14], xmm2
	vmovss dword ptr [r14 + 4], xmm3
	inc rax
	vmovss dword ptr [r14 + 8], xmm4
	vmovss dword ptr [r14 + 12], xmm2
	add r14, 16
	jmp .Lv3_395a
.Lv3_39b8:
	xor eax, eax
	mov dword ptr [r12 + 37392], eax
	mov dword ptr [r12 + 37396], eax
	mov byte ptr [204254226], al
	mov byte ptr [203614753], al
	mov qword ptr [GAME_C2D1C70], rbx
	mov rcx, qword ptr [rbp - 120]
	imul eax, dword ptr [r13 + 88], 65537
	mov rdx, qword ptr [rbp - 48]
	mov esi, dword ptr [rbp - 108]
	vmovups ymm2, ymmword ptr [rbp - 464]
	add eax, dword ptr [rcx + 88]
	mov rcx, qword ptr [rbp - 128]
	mov dword ptr [rcx + 196], edx
	mov dword ptr [rcx + 200], esi
	lea rsi, [rbp - 360]
	vmovups ymm0, ymmword ptr [rsi]
	vmovups ymm1, ymmword ptr [rsi + 24]
	mov dword ptr [rcx + 204], eax
	vmovups ymmword ptr [rcx + 208], ymm0
	vmovups ymmword ptr [rcx + 232], ymm1
	vmovups ymm1, ymmword ptr [rbp - 448]
	vmovups ymmword ptr [rcx + 264], ymm2
	vmovups ymmword ptr [rcx + 280], ymm1
	push 1
	pop rax
	mov dword ptr [rcx + 372], eax
	mov dword ptr [rip + int_2c902c], edx
	mov dword ptr [rip + int_2cd648], eax
	inc dword ptr [rip + data_2cd624_v3]
	mov dword ptr [rip + data_2cd630_v3], edx
.Lv3_3a6d:
	add rsp, 1496
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.endif
	.size is_valid_pointer, . - is_valid_pointer
.endif

// Tries to take a spin lock and counts a failure after 65536 tries.
.ifndef FROM_C_try_lock_spinlock
	.section .text.try_lock_spinlock,"ax",@progbits
	.globl try_lock_spinlock
	.type try_lock_spinlock,@function
try_lock_spinlock:
	mov ecx, 65536
	push 1
	pop rax
.L5f73:
	sub ecx, 1
	jb .L5f84
	mov edx, eax
	xchg dword ptr [rdi], edx
	test edx, edx
	je .L5f8d
	pause
	jmp .L5f73
.L5f84:
	lock
	inc dword ptr [rip + int_2ce8b0]
	xor eax, eax
.L5f8d:
	ret
	.size try_lock_spinlock, . - try_lock_spinlock
.endif

// Returns the stored pointer only if it looks valid.
.ifndef FROM_C_read_pointer_checked
	.section .text.read_pointer_checked,"ax",@progbits
	.globl read_pointer_checked
	.type read_pointer_checked,@function
read_pointer_checked:
	mov rcx, qword ptr [rdi]
	xor eax, eax
	lea rdx, [rcx - 65536]
	shr rdx, 16
	cmp rdx, 2147483647
	cmovb rax, rcx
	ret
	.size read_pointer_checked, . - read_pointer_checked
.endif

// Follows a pointer at an offset if both are valid.
.ifndef FROM_C_read_pointer_at_offset
	.section .text.read_pointer_at_offset,"ax",@progbits
	.globl read_pointer_at_offset
	.type read_pointer_at_offset,@function
read_pointer_at_offset:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, esi
	mov rbx, rdi
	call is_valid_pointer
	test eax, eax
	je .Lf93fe
	mov eax, r14d
	mov rbx, qword ptr [rbx + rax]
	mov rdi, rbx
	call is_valid_pointer
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	cmovne rax, rbx
	jmp .Lf9400
.Lf93fe:
	xor eax, eax
.Lf9400:
	pop rbx
	pop r14
	pop rbp
	ret
	.size read_pointer_at_offset, . - read_pointer_at_offset
.endif

// Sets or clears one bit in a byte array.
.ifndef FROM_C_set_bit_in_bitmap
	.section .text.set_bit_in_bitmap,"ax",@progbits
	.globl set_bit_in_bitmap
	.type set_bit_in_bitmap,@function
set_bit_in_bitmap:
	mov eax, esi
	and al, 7
	push 1
	pop rcx
	sar esi, 3
	shlx eax, ecx, eax
	movsxd rcx, esi
	mov r8d, eax
	mov sil, byte ptr [rdi + rcx]
	not r8b
	and r8b, sil
	or sil, al
	test edx, edx
	movzx eax, sil
	movzx edx, r8b
	cmovne edx, eax
	mov byte ptr [rdi + rcx], dl
	ret
	.size set_bit_in_bitmap, . - set_bit_in_bitmap
.endif

// Returns one bit of a byte array.
.ifndef FROM_C_test_bit_in_bitmap
	.section .text.test_bit_in_bitmap,"ax",@progbits
	.globl test_bit_in_bitmap
	.type test_bit_in_bitmap,@function
test_bit_in_bitmap:
	mov eax, esi
	and sil, 7
	sar eax, 3
	cdqe
	movzx eax, byte ptr [rdi + rax]
	shrx eax, eax, esi
	and eax, 1
	ret
	.size test_bit_in_bitmap, . - test_bit_in_bitmap
.endif

// Stub that returns zero.
.ifndef FROM_C_return_zero_stub_one
	.section .text.return_zero_stub_one,"ax",@progbits
	.globl return_zero_stub_one
	.type return_zero_stub_one,@function
return_zero_stub_one:
	xor eax, eax
	ret
	.size return_zero_stub_one, . - return_zero_stub_one
.endif

// Stub that returns zero.
.ifndef FROM_C_return_zero_stub_two
	.section .text.return_zero_stub_two,"ax",@progbits
	.globl return_zero_stub_two
	.type return_zero_stub_two,@function
return_zero_stub_two:
	xor eax, eax
	ret
	.size return_zero_stub_two, . - return_zero_stub_two
.endif

// Returns one bit of a 64 bit word array.
.ifndef FROM_C_test_bit_in_words
	.section .text.test_bit_in_words,"ax",@progbits
	.globl test_bit_in_words
	.type test_bit_in_words,@function
test_bit_in_words:
	mov eax, esi
	shr esi, 6
	shrx rax, qword ptr [rdi + 8*rsi], rax
	and eax, 1
	ret
	.size test_bit_in_words, . - test_bit_in_words
.endif

// Returns the pointer stored at an address when it looks valid.
.ifndef FROM_C_read_pointer_safely
	.section .text.read_pointer_safely,"ax",@progbits
	.globl read_pointer_safely
	.type read_pointer_safely,@function
read_pointer_safely:
	mov rcx, qword ptr [rdi]
	xor eax, eax
	lea rdx, [rcx - 65536]
	shr rdx, 16
	cmp rdx, 2147483647
	cmovb rax, rcx
	ret
	.size read_pointer_safely, . - read_pointer_safely
.endif

// Reads a 32-bit value through a validated pointer.
.ifndef FROM_C_read_uint_safely
	.section .text.read_uint_safely,"ax",@progbits
	.globl read_uint_safely
	.type read_uint_safely,@function
read_uint_safely:
	push rbp
	mov rbp, rsp
	call read_pointer_safely
	test rax, rax
	je .L138f59
	mov eax, dword ptr [rax]
	jmp .L138f5b
.L138f59:
	xor eax, eax
.L138f5b:
	pop rbp
	ret
	.size read_uint_safely, . - read_uint_safely
.endif

// Checks that a pointer is aligned and in the user address range.
.ifndef FROM_C_is_valid_heap_pointer
	.section .text.is_valid_heap_pointer,"ax",@progbits
	.globl is_valid_heap_pointer
	.type is_valid_heap_pointer,@function
is_valid_heap_pointer:
	cmp rdi, GAME_936C000
	mov rcx, rdi
	setae al
	shr rcx, 47
	and edi, 3
	or rdi, rcx
	sete cl
	and cl, al
	movzx eax, cl
	ret
	.size is_valid_heap_pointer, . - is_valid_heap_pointer
.endif

// Unsure: returns a value that is always zero in this code.
.ifndef FROM_C_get_zero_value
	.section .text.get_zero_value,"ax",@progbits
	.globl get_zero_value
	.type get_zero_value,@function
get_zero_value:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rbx, [rbp - 12]
	mov eax, GAME_CODE_561A70
	and dword ptr [rbx], 0
	mov rdi, rbx
	call rax
	mov eax, dword ptr [rbx]
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_zero_value, . - get_zero_value
.endif

// Returns the free size of a game memory area in megabytes.
.ifndef FROM_C_get_free_game_memory_mb
	.section .text.get_free_game_memory_mb,"ax",@progbits
	.globl get_free_game_memory_mb
	.type get_free_game_memory_mb,@function
get_free_game_memory_mb:
	mov rcx, qword ptr [GAME_E4F0E48]
	mov rdx, qword ptr [GAME_E4F0E50]
	xor edi, edi
	mov rax, rdx
	mov rsi, rdx
	sub rax, rcx
	shr rsi, 33
	shr rax, 20
	test rsi, rsi
	cmovne eax, edi
	cmp rdx, rcx
	cmovbe eax, edi
	ret
	.size get_free_game_memory_mb, . - get_free_game_memory_mb
.endif

// Returns a shared memory block when its magic value is present.
.ifndef FROM_C_find_shared_marker_block
	.section .text.find_shared_marker_block,"ax",@progbits
	.globl find_shared_marker_block
	.type find_shared_marker_block,@function
find_shared_marker_block:
	movabs rax, 627065227264
	mov rcx, qword ptr [rax]
	xor eax, eax
	test rcx, rcx
	je .L14e916
	add rcx, 64800
	je .L14e916
	mov edx, dword ptr [rcx]
	xor eax, eax
	cmp edx, 827084367
	cmove rax, rcx
.L14e916:
	ret
	.size find_shared_marker_block, . - find_shared_marker_block
.endif

// Unsure: zeroes a game global when it is out of range.
.ifndef FROM_C_clear_invalid_global
	.section .text.clear_invalid_global,"ax",@progbits
	.globl clear_invalid_global
	.type clear_invalid_global,@function
clear_invalid_global:
	mov eax, dword ptr [GAME_D064B00]
	cmp eax, 2147483649
	jb .L15488b
	mov dword ptr [GAME_D064B00], 0
.L15488b:
	ret
	.size clear_invalid_global, . - clear_invalid_global
.endif

// Returns the next cleared 384-byte buffer of sixteen.
.ifndef FROM_C_get_scratch_record
	.section .text.get_scratch_record,"ax",@progbits
	.globl get_scratch_record
	.type get_scratch_record,@function
get_scratch_record:
	mov eax, dword ptr [rip + memory_int_2ed8b0]
	mov edx, 384
	xor esi, esi
	lea ecx, [rax + 1]
	and eax, 15
	imul rdi, rax, 384
	add rdi, qword ptr [rip + long_2ed8a8]
	mov dword ptr [rip + memory_int_2ed8b0], ecx
	jmp memset
	.size get_scratch_record, . - get_scratch_record
.endif

// Returns zero.
.ifndef FROM_C_return_zero
	.section .text.return_zero,"ax",@progbits
	.globl return_zero
	.type return_zero,@function
return_zero:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rbx, [rbp - 12]
	mov eax, GAME_CODE_561A70
	and dword ptr [rbx], 0
	mov rdi, rbx
	call rax
	mov eax, dword ptr [rbx]
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size return_zero, . - return_zero
.endif

// Puts back pointers and fields the menu had redirected.
.ifndef FROM_C_restore_patched_pointers
	.section .text.restore_patched_pointers,"ax",@progbits
	.globl restore_patched_pointers
	.type restore_patched_pointers,@function
restore_patched_pointers:
	movsxd rax, dword ptr [rip + patched_pointer_index]
	lea rdx, [rip + data_2ef290]
	lea rsi, [rip + data_2cb1a0]
	lea ecx, [rax - 1]
.L165f7b:
	sub rax, 1
	jb .L165f9a
	mov rdi, qword ptr [rdx + 8*rax]
	cmp qword ptr [rdi + 104], rsi
	jne .L165f90
	and qword ptr [rdi + 104], 0
.L165f90:
	mov dword ptr [rip + patched_pointer_index], ecx
	dec ecx
	jmp .L165f7b
.L165f9a:
	movsxd rcx, dword ptr [rip + patched_pointer_remaining]
	lea rdx, [rip + data_2ef6a0]
	imul rax, rcx, 24
	dec ecx
	lea rax, [rax + rdx - 4]
	lea rdx, [rip + aKnn]
.L165fba:
	cmp ecx, -1
	je .L165fec
	mov rsi, qword ptr [rax - 20]
	cmp qword ptr [rsi + 32], rdx
	jne .L165fde
	mov dil, byte ptr [rax]
	mov byte ptr [rsi + 12], dil
	mov edi, dword ptr [rax - 4]
	mov dword ptr [rsi + 28], edi
	mov rdi, qword ptr [rax - 12]
	mov qword ptr [rsi + 32], rdi
.L165fde:
	mov dword ptr [rip + patched_pointer_remaining], ecx
	add rax, -24
	dec ecx
	jmp .L165fba
.L165fec:
	ret
	.size restore_patched_pointers, . - restore_patched_pointers
.endif

// Returns the pointer to the loader's shared memory block if valid.
.ifndef FROM_C_get_helper_shared_block
	.section .text.get_helper_shared_block,"ax",@progbits
	.globl get_helper_shared_block
	.type get_helper_shared_block,@function
get_helper_shared_block:
	movabs rax, 627065227264
	mov rcx, qword ptr [rax]
	xor eax, eax
	lea rdx, [rcx + 19968]
	test cl, 7
	cmove rax, rdx
	test rcx, rcx
	cmove rax, rcx
	ret
	.size get_helper_shared_block, . - get_helper_shared_block
.endif

// Stores two request values and bumps the sequence number.
.ifndef FROM_C_post_block_request
	.section .text.post_block_request,"ax",@progbits
	.globl post_block_request
	.type post_block_request,@function
post_block_request:
	mov dword ptr [rdi + 20], esi
	mov dword ptr [rdi + 28], edx
	inc dword ptr [rdi + 24]
	ret
	.size post_block_request, . - post_block_request
.endif

// Sets or clears one bit in a byte array.
.ifndef FROM_C_set_bit_in_array
	.section .text.set_bit_in_array,"ax",@progbits
	.globl set_bit_in_array
	.type set_bit_in_array,@function
set_bit_in_array:
	mov eax, esi
	and sil, 7
	shr eax, 3
	shlx edx, edx, esi
	movzx ecx, byte ptr [rdi + rax]
	btr ecx, esi
	or edx, ecx
	mov byte ptr [rdi + rax], dl
	ret
	.size set_bit_in_array, . - set_bit_in_array
.endif

// Returns one bit of a byte array.
.ifndef FROM_C_get_bit_in_array
	.section .text.get_bit_in_array,"ax",@progbits
	.globl get_bit_in_array
	.type get_bit_in_array,@function
get_bit_in_array:
	mov eax, esi
	and sil, 7
	shr eax, 3
	movzx eax, byte ptr [rdi + rax]
	shrx eax, eax, esi
	and eax, 1
	ret
	.size get_bit_in_array, . - get_bit_in_array
.endif

// Fills empty slots from saved values or defaults and counts defaults.
.ifndef FROM_C_restore_saved_settings
	.section .text.restore_saved_settings,"ax",@progbits
	.globl restore_saved_settings
	.type restore_saved_settings,@function
restore_saved_settings:
	xor eax, eax
	lea rcx, [rip + saved_settings_values]
	xor edx, edx
.L1850b4:
	cmp rdx, 16
	je .L1850f0
	cmp dword ptr [rdi + rdx], 0
	jne .L1850e6
	mov esi, dword ptr [rdx + rcx]
	xor r8d, r8d
	cmp rdx, 12
	sete r8b
	xor r9d, r9d
	or r8d, 2
	test esi, esi
	sete r9b
	cmovne r8d, esi
	add eax, r9d
	mov dword ptr [rdi + rdx], r8d
.L1850e6:
	and dword ptr [rdx + rcx], 0
	add rdx, 4
	jmp .L1850b4
.L1850f0:
	ret
	.size restore_saved_settings, . - restore_saved_settings
.endif

// Returns a pointer only if it lies in the allowed heap range and is 8 byte aligned.
.ifndef FROM_C_read_valid_heap_pointer
	.section .text.read_valid_heap_pointer,"ax",@progbits
	.globl read_valid_heap_pointer
	.type read_valid_heap_pointer,@function
read_valid_heap_pointer:
	mov rax, qword ptr [rdi]
	mov rdx, -256
	add rdx, qword ptr [rip + heap_range_size]
	xor esi, esi
	mov rcx, rax
	sub rcx, qword ptr [rip + heap_range_start]
	cmp rcx, rdx
	mov ecx, eax
	cmovae rax, rsi
	test cl, 7
	cmovne rax, rsi
	ret
	.size read_valid_heap_pointer, . - read_valid_heap_pointer
.endif

// Checks that an address is readable and in the game's heap range.
.ifndef FROM_C_is_valid_game_pointer
	.section .text.is_valid_game_pointer,"ax",@progbits
	.globl is_valid_game_pointer
	.type is_valid_game_pointer,@function
is_valid_game_pointer:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call is_valid_pointer
	shr rbx, 36
	cmp ebx, 1
	sete cl
	and cl, al
	movzx eax, cl
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_valid_game_pointer, . - is_valid_game_pointer
.endif

// Unsure: shows no visible work in the listing.
.ifndef FROM_C_do_nothing_stub
	.section .text.do_nothing_stub,"ax",@progbits
	.globl do_nothing_stub
	.type do_nothing_stub,@function
do_nothing_stub:
	vmovshdup xmm3, xmm0
	vaddss xmm3, xmm3, dword ptr [rip + int_24080c]
	vucomiss xmm0, xmm1
	jbe .L20a893
	vmovshdup xmm0, xmm1
	vmovss xmm1, dword ptr [rip + memory_int_2402a8]
	vdivss xmm0, xmm0, xmm3
	vmovss xmm3, dword ptr [rip + memory_int_23fd68]
	vmulss xmm2, xmm0, xmm1
	vsubss xmm0, xmm3, xmm2
	vaddss xmm4, xmm2, xmm1
	vaddss xmm3, xmm2, xmm3
	vsubss xmm1, xmm1, xmm2
	vinsertps xmm0, xmm0, xmm4, 16
	vinsertps xmm1, xmm3, xmm1, 16
	ret
.L20a893:
	vaddss xmm4, xmm0, dword ptr [rip + int_24080c]
	vmovss xmm5, dword ptr [rip + int_2404dc]
	vmovss xmm7, dword ptr [rip + int_2400bc]
	vdivss xmm0, xmm2, xmm4
	vmulss xmm6, xmm0, xmm5
	vmovshdup xmm0, xmm2
	vdivss xmm2, xmm0, xmm3
	vcmpless xmm0, xmm3, xmm0
	vmulss xmm2, xmm2, xmm7
	vblendvps xmm2, xmm2, xmm7, xmm0
	vmovshdup xmm0, xmm1
	vdivss xmm1, xmm1, xmm4
	vdivss xmm0, xmm0, xmm3
	vfmadd213ss xmm1, xmm5, xmm6
	vfmadd213ss xmm0, xmm7, xmm2
	vinsertps xmm1, xmm1, xmm2, 16
	vinsertps xmm0, xmm6, xmm0, 16
	ret
	.size do_nothing_stub, . - do_nothing_stub
.endif
