// The exact code of goodloader/model_converter.c, function by function. Assembled, it is byte for byte what the original has.
	.include "goodloader/names.inc"
	.intel_syntax noprefix

.ifndef FROM_C_convert__cost_of
	.section .text.convert__cost_of,"ax",@progbits
	.globl convert__cost_of
	.type convert__cost_of,@function
convert__cost_of:
	mov rax, qword ptr [rdi + 40]
	lea rax, [rax + rax + 8388608]
	ret
	int3
	int3
	int3
	.size convert__cost_of, . - convert__cost_of
.endif

.ifndef FROM_C_convert__models_of
	.section .text.convert__models_of,"ax",@progbits
	.globl convert__models_of
	.type convert__models_of,@function
convert__models_of:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rdi + 16], 0
	mov rbx, rdi
	vmovups xmmword ptr [rdi], xmm0
	mov r12, qword ptr [rsi]
	mov r13, qword ptr [rsi + 8]
	cmp r12, r13
	je .Lfb
	mov r14, rsi
	lea r15, [rbp - 72]
	jmp .L91
	nop dword ptr [rax]
.L50:
	vmovups xmm0, xmmword ptr [rbp - 88]
	vmovups xmmword ptr [rax], xmm0
	mov rcx, qword ptr [r15 + 16]
	mov qword ptr [rax + 32], rcx
	vmovups xmm0, xmmword ptr [r15]
	vmovups xmmword ptr [rax + 16], xmm0
	vmovups xmmword ptr [r15], xmm1
	mov qword ptr [r15 + 16], 0
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [rax + 40], rcx
	add rax, 48
	mov qword ptr [rbx + 8], rax
.L88:
	add r12, 88
	cmp r12, r13
	je .Lfb
.L91:
	cmp dword ptr [r12 + 40], 3
	jne .L88
	vxorps xmm1, xmm1, xmm1
	mov qword ptr [rbp - 88], r14
	mov qword ptr [rbp - 80], r12
	mov qword ptr [r15 + 16], 0
	mov edx, 2147483632
	vmovups xmmword ptr [r15], xmm1
	mov ecx, dword ptr [r12 + 36]
	mov eax, dword ptr [r12 + 32]
	and eax, edx
	and ecx, edx
	add ecx, eax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rbp - 48], rcx
	cmp rax, qword ptr [rbx + 16]
	jb .L50
	mov rdi, rbx
	lea rsi, [rbp - 88]
	call _ZNSt3__16vectorIN7convert4ItemENS_9allocatorIS2_EEE21__push_back_slow_pathIS2_E
	test byte ptr [rbp - 72], 1
	mov qword ptr [rbx + 8], rax
	je .L88
	mov rdi, qword ptr [rbp - 56]
	.byte 0x67,0xe8,0x87,0x1d,0x00,0x00
	jmp .L88
.Lfb:
	mov rax, rbx
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	test byte ptr [rbp - 72], 1
	mov r14, rax
	je .L120
	mov rdi, qword ptr [rbp - 56]
	.byte 0x67,0xe8,0x60,0x1d,0x00,0x00
.L120:
	mov rdi, rbx
	call _ZNSt3__16vectorIN7convert4ItemENS_9allocatorIS2_EEED2B8ne180100Ev
	mov rdi, r14
	call _Unwind_Resume
	ud2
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
	.size convert__models_of, . - convert__models_of
.endif

.ifndef FROM_C_convert
	.section .text.convert,"ax",@progbits
	.globl convert
	.type convert,@function
convert:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test byte ptr [rdi + 56], 1
	mov rbx, rdi
	je .L1469
	mov rdi, qword ptr [rbx + 72]
	.byte 0x67,0xe8,0x17,0x0a,0x00,0x00
.L1469:
	mov rdi, qword ptr [rbx + 32]
	test rdi, rdi
	je .L147c
	mov qword ptr [rbx + 40], rdi
	.byte 0x67,0xe8,0x04,0x0a,0x00,0x00
.L147c:
	mov rdi, qword ptr [rbx + 8]
	test rdi, rdi
	je .L1495
	mov qword ptr [rbx + 16], rdi
	add rsp, 8
	pop rbx
	pop rbp
	jmp _ZdlPv
	nop
.L1495:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size convert, . - convert
.endif

.ifndef FROM_C_convert__Body__follow
	.section .text.convert__Body__follow,"ax",@progbits
	.globl convert__Body__follow
	.type convert__Body__follow,@function
convert__Body__follow:
	mov ecx, dword ptr [rdi + 8]
	lea rax, [rsi + 8]
	cmp rax, rcx
	jbe .L5ea30
	xor esi, esi
	jmp .L5ea3a
.L5ea30:
	mov rax, qword ptr [rdi]
	mov rax, qword ptr [rax]
	mov rsi, qword ptr [rax + rsi]
.L5ea3a:
	mov r8, rsi
	mov r9d, edx
	mov eax, 4294967295
	shr r8, 28
	cmp r8, r9
	jne .L5ea61
	and esi, 268435455
	cmp edx, 5
	je .L5ea5c
	mov ecx, dword ptr [rdi + 12]
.L5ea5c:
	cmp esi, ecx
	cmovb eax, esi
.L5ea61:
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
	.size convert__Body__follow, . - convert__Body__follow
.endif

.ifndef FROM_C_convert__Body__buffer
	.section .text.convert__Body__buffer,"ax",@progbits
	.globl convert__Body__buffer
	.type convert__Body__buffer,@function
convert__Body__buffer:
	mov ecx, esi
	mov esi, dword ptr [rdi + 8]
	mov eax, 4294967295
	lea r8, [rcx + 32]
	cmp r8, rsi
	ja .L5eab0
	mov r8, qword ptr [rdi]
	mov r8, qword ptr [r8]
	mov r8, qword ptr [r8 + rcx + 24]
	mov r9, r8
	and r9, -268435456
	cmp r9, 1610612736
	jne .L5eab0
	and r8d, 268435455
	cmp r8d, dword ptr [rdi + 12]
	cmovb eax, r8d
.L5eab0:
	lea r8, [rcx + 12]
	cmp r8, rsi
	jbe .L5eabe
	xor r8d, r8d
	jmp .L5eac9
.L5eabe:
	mov r8, qword ptr [rdi]
	mov r8, qword ptr [r8]
	mov r8d, dword ptr [r8 + rcx + 8]
.L5eac9:
	lea r9, [rcx + 14]
	cmp r9, rsi
	jbe .L5eadb
	xor ecx, ecx
	cmp eax, -1
	jne .L5eaeb
	jmp .L5eafc
.L5eadb:
	mov rsi, qword ptr [rdi]
	mov rsi, qword ptr [rsi]
	movzx ecx, word ptr [rsi + rcx + 12]
	cmp eax, -1
	je .L5eafc
.L5eaeb:
	imul rcx, r8
	mov edi, dword ptr [rdi + 12]
	mov esi, eax
	add rsi, rcx
	cmp rsi, rdi
	jbe .L5eaff
.L5eafc:
	xor eax, eax
	ret
.L5eaff:
	mov dword ptr [rdx], eax
	mov al, 1
	mov dword ptr [rdx + 4], ecx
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
	.size convert__Body__buffer, . - convert__Body__buffer
.endif

.ifndef FROM_C_convert__objects
	.section .text.convert__objects,"ax",@progbits
	.globl convert__objects
	.type convert__objects,@function
convert__objects:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rdi + 16], 0
	mov r15, rdi
	vmovups xmmword ptr [rdi], xmm0
	mov ecx, dword ptr [rsi + 8]
	cmp rcx, 80
	jae .L5f40f
.L5f3fd:
	mov rax, r15
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L5f40f:
	xor r14d, r14d
	mov r11d, 256
	mov ebx, 16
	mov eax, ecx
	xor edi, edi
	xor r12d, r12d
	jmp .L5f443
.L5f426:
	cmp qword ptr [rdx + rdi], 0
	je .L5f45e
	nop dword ptr [rax]
.L5f430:
	add r12d, 8
	mov ecx, eax
	lea rdx, [r12 + 80]
	mov rdi, r12
	cmp rdx, rcx
	ja .L5f3fd
.L5f443:
	mov rdx, qword ptr [rsi]
	mov rdx, qword ptr [rdx]
	cmp qword ptr [rdx + rdi], 0
	jne .L5f430
	lea edi, [r12 + 32]
	lea r8, [rdi + 8]
	cmp r8, rcx
	jbe .L5f426
.L5f45e:
	lea edi, [r12 + 24]
	lea r8, [rdi + 8]
	cmp r8, rcx
	ja .L5f430
	mov r13, qword ptr [rdx + rdi]
	mov rdi, r13
	and rdi, -268435456
	cmp rdi, 1610612736
	jne .L5f430
	and r13d, 268435455
	cmp r13d, dword ptr [rsi + 12]
	jae .L5f430
	lea r9d, [r12 + 14]
	xor r8d, r8d
	mov edi, 0
	lea r10, [r9 + 2]
	cmp r10, rcx
	ja .L5f4ab
	movzx edi, word ptr [rdx + r9]
.L5f4ab:
	lea r9d, [r12 + 16]
	mov r10, r9
	or r10, 4
	cmp r10, rcx
	ja .L5f4c0
	mov r8d, dword ptr [rdx + r9]
.L5f4c0:
	cmp di, 4
	je .L5f50d
	movzx edi, di
	cmp edi, 8
	je .L5f4e9
	cmp edi, 9
	jne .L5f430
	mov dil, -1
	cmp r8d, 5633
	jne .L5f430
	jmp .L5f528
.L5f4e9:
	cmp r8d, 2432
	je .L5f51f
	cmp r8d, 2434
	je .L5f51f
	mov dil, -1
	cmp r8d, 4992
	jne .L5f430
	jmp .L5f528
.L5f50d:
	mov dil, -1
	cmp r8d, 5632
	jne .L5f430
	jmp .L5f528
.L5f51f:
	lea eax, [r12 + 64]
	movzx edi, byte ptr [rdx + rax]
.L5f528:
	lea eax, [r12 + 8]
	xor r9d, r9d
	mov r8, rax
	or r8, 4
	cmp r8, rcx
	ja .L5f540
	mov r9d, dword ptr [rdx + rax]
.L5f540:
	lea eax, [r12 + 12]
	mov r8, rax
	or r8, 2
	cmp r8, rcx
	jbe .L5f555
	xor eax, eax
	jmp .L5f559
.L5f555:
	movzx eax, word ptr [rdx + rax]
.L5f559:
	and eax, 4095
	mov r8d, 4096
	imul r9d, eax
	mov rax, qword ptr [r15 + 16]
	test dil, dil
	cmove r8d, r11d
	cmp dil, -1
	cmove r8d, ebx
	cmp r14, rax
	jae .L5f59b
	mov dword ptr [r14], r12d
	mov dword ptr [r14 + 4], r13d
	mov dword ptr [r14 + 8], r9d
	mov dword ptr [r14 + 12], r8d
	add r14, 16
	mov rbx, r14
	jmp .L5f6a6
.L5f59b:
	mov qword ptr [rbp - 48], r15
	mov r15, qword ptr [r15]
	mov rbx, r14
	sub rbx, r15
	sar rbx, 4
	lea rcx, [rbx + 1]
	mov rdx, rcx
	shr rdx, 60
	jne .L5f6ba
	sub rax, r15
	movabs rdx, 9223372036854775792
	mov rdi, rax
	sar rdi, 3
	cmp rdi, rcx
	cmovbe rdi, rcx
	cmp rax, rdx
	movabs rax, 1152921504606846975
	cmovae rdi, rax
	test rdi, rdi
	je .L5f629
	mov dword ptr [rbp - 52], r8d
	mov dword ptr [rbp - 56], r9d
	mov qword ptr [rbp - 72], rsi
	cmp rdi, rax
	ja .L5f6c5
	mov qword ptr [rbp - 64], rdi
	shl rdi, 4
	.byte 0x67,0xe8,0xff,0x29,0x04,0x00
	mov rsi, qword ptr [rbp - 72]
	mov r9d, dword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 64]
	mov r8d, dword ptr [rbp - 52]
	mov r11d, 256
	jmp .L5f62b
.L5f629:
	xor eax, eax
.L5f62b:
	shl rbx, 4
	lea rcx, [rax + rbx]
	mov dword ptr [rax + rbx], r12d
	mov dword ptr [rax + rbx + 4], r13d
	mov dword ptr [rax + rbx + 8], r9d
	mov dword ptr [rax + rbx + 12], r8d
	cmp r14, r15
	je .L5f671
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L5f650:
	vmovups xmm0, xmmword ptr [r14 - 16]
	add r14, -16
	vmovups xmmword ptr [rcx - 16], xmm0
	add rcx, -16
	cmp r14, r15
	jne .L5f650
	mov r15, qword ptr [rbp - 48]
	mov r14, qword ptr [r15]
	jmp .L5f675
.L5f671:
	mov r15, qword ptr [rbp - 48]
.L5f675:
	shl rdi, 4
	lea rbx, [rax + rbx + 16]
	mov qword ptr [r15], rcx
	add rdi, rax
	mov qword ptr [r15 + 8], rbx
	mov qword ptr [r15 + 16], rdi
	test r14, r14
	je .L5f6a6
	mov rdi, r14
	mov r14, rsi
	.byte 0x67,0xe8,0xe3,0x27,0xfa,0xff
	mov r11d, 256
	mov rsi, r14
.L5f6a6:
	mov qword ptr [r15 + 8], rbx
	mov r14, rbx
	mov ebx, 16
	mov eax, dword ptr [rsi + 8]
	jmp .L5f430
.L5f6ba:
	mov rdi, qword ptr [rbp - 48]
	call _ZNKSt3__16vectorIN7convert6ObjectENS_9allocatorIS2_EEE20__throw_length_errorB8n
	jmp .L5f6ca
.L5f6c5:
	call _ZSt28__throw_bad_array_new_lengthB8ne180100v
.L5f6ca:
	ud2
	mov r14, rax
	jmp .L5f6db
	mov rcx, qword ptr [rbp - 48]
	mov r14, rax
	mov r15, qword ptr [rcx]
.L5f6db:
	test r15, r15
	je .L5f6f1
	mov rax, qword ptr [rbp - 48]
	mov rdi, r15
	mov qword ptr [rax + 8], r15
	.byte 0x67,0xe8,0x8f,0x27,0xfa,0xff
.L5f6f1:
	mov rdi, r14
	call _Unwind_Resume
	ud2
	int3
	int3
	int3
	int3
	int3
	.size convert__objects, . - convert__objects
.endif

.ifndef FROM_C_convert_66aa0
	.section .text.convert_66aa0,"ax",@progbits
	.globl convert_66aa0
	.type convert_66aa0,@function
convert_66aa0:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 56]
	test rdi, rdi
	je .L66abc
	mov qword ptr [rbx + 64], rdi
	.byte 0x67,0xe8,0xc4,0xb3,0xf9,0xff
.L66abc:
	mov rdi, qword ptr [rbx + 32]
	test rdi, rdi
	je .L66acf
	mov qword ptr [rbx + 40], rdi
	.byte 0x67,0xe8,0xb1,0xb3,0xf9,0xff
.L66acf:
	mov rdi, qword ptr [rbx + 8]
	test rdi, rdi
	je .L66ae8
	mov qword ptr [rbx + 16], rdi
	add rsp, 8
	pop rbx
	pop rbp
	jmp _ZdlPv
	nop
.L66ae8:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	.size convert_66aa0, . - convert_66aa0
.endif

.ifndef FROM_C_convert_66b70
	.section .text.convert_66b70,"ax",@progbits
	.globl convert_66b70
	.type convert_66b70,@function
convert_66b70:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 72]
	test rdi, rdi
	je .L66b91
	mov qword ptr [rbx + 80], rdi
	.byte 0x67,0xe8,0xef,0xb2,0xf9,0xff
.L66b91:
	mov r14, qword ptr [rbx + 48]
	test r14, r14
	je .L66be9
	mov r15, qword ptr [rbx + 56]
	mov rdi, r14
	cmp r15, r14
	je .L66bdf
	lea r12, [rip + _ZdlPv]
	jmp .L66bb9
	nop
.L66bb0:
	add r15, -48
	cmp r15, r14
	je .L66bdb
.L66bb9:
	mov rdi, qword ptr [r15 - 24]
	test rdi, rdi
	je .L66bc9
	mov qword ptr [r15 - 16], rdi
	call r12
.L66bc9:
	mov rdi, qword ptr [r15 - 48]
	test rdi, rdi
	je .L66bb0
	mov qword ptr [r15 - 40], rdi
	call r12
	jmp .L66bb0
.L66bdb:
	mov rdi, qword ptr [rbx + 48]
.L66bdf:
	mov qword ptr [rbx + 56], r14
	.byte 0x67,0xe8,0x97,0xb2,0xf9,0xff
.L66be9:
	mov rdi, qword ptr [rbx + 24]
	test rdi, rdi
	je .L66bfc
	mov qword ptr [rbx + 32], rdi
	.byte 0x67,0xe8,0x84,0xb2,0xf9,0xff
.L66bfc:
	mov rdi, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp _ZNSt3__16vectorINS_10unique_ptrIN7convert12_GLOBAL__N_14CageENS_14default_delet
	int3
	int3
	int3
	int3
	.size convert_66b70, . - convert_66b70
.endif

.ifndef FROM_C_convert__Least__add
	.section .text.convert__Least__add,"ax",@progbits
	.globl convert__Least__add
	.type convert__Least__add,@function
convert__Least__add:
	vmovups ymm0, ymmword ptr [rsi]
	vmovups ymm1, ymmword ptr [rsi + 32]
	vmovdqa ymm4, ymmword ptr [rip + block_dc100]
	mov eax, 11
	lea rcx, [rsp - 72]
	vxorpd xmm2, xmm2, xmm2
	vpcmpeqd ymm5, ymm5, ymm5
	mov rsi, rdi
	vmovups ymmword ptr [rsp - 40], ymm1
	vmovups ymmword ptr [rsp - 72], ymm0
	vmovupd xmm0, xmmword ptr [rdx]
	vmovsd xmm1, qword ptr [rdx + 16]
	inc dword ptr [rdi + 704]
	xor edx, edx
	.byte 0xe9,0x7e,0x00,0x00,0x00
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L67290:
	lea r8, [rdx + 2*rdx]
	vmovddup xmm3, xmm8
	vmovddup xmm11, xmm6
	vmulsd xmm8, xmm8, xmm1
	vmovddup xmm10, xmm7
	vmovupd xmm9, xmmword ptr [rdi + 8*r8 + 512]
	vmulpd xmm3, xmm3, xmm0
	vfmadd231pd xmm3, xmm11, xmm9
	vmulpd xmm10, xmm9, xmm10
	vfmadd213pd xmm0, xmm11, xmm10
	vmovupd xmmword ptr [rdi + 8*r8 + 512], xmm3
	vmovsd xmm3, qword ptr [rdi + 8*r8 + 528]
	vfmadd231sd xmm8, xmm6, xmm3
	vmulsd xmm3, xmm3, xmm7
	vfmadd213sd xmm1, xmm6, xmm3
	vmovsd qword ptr [rdi + 8*r8 + 528], xmm8
.L672ee:
	inc rdx
	dec rax
	add rsi, 72
	add rcx, 8
	cmp rdx, 8
	je .L673d4
	vmovsd xmm7, qword ptr [rsp + 8*rdx - 72]
	vucomisd xmm7, xmm2
	jne .L67314
	jnp .L672ee
.L67314:
	mov r9, rdx
	vmulsd xmm8, xmm7, xmm7
	mov r8, rax
	shl r9, 6
	and r8, -4
	add r9, rdi
	vmovsd xmm6, qword ptr [r9 + 8*rdx]
	mov r9d, 7
	sub r9, rdx
	vmovq xmm10, r9
	xor r9d, r9d
	vpbroadcastq ymm10, xmm10
	vfmadd231sd xmm8, xmm6, xmm6
	vsqrtsd xmm8, xmm8, xmm8
	vdivsd xmm6, xmm6, xmm8
	vdivsd xmm8, xmm7, xmm8
	vbroadcastsd ymm9, xmm8
	vxorpd xmm7, xmm9, xmmword ptr [rip + block_cfef0]
	vbroadcastsd ymm11, xmm6
	vbroadcastsd ymm12, xmm7
.L67370:
	vpbroadcastq ymm14, qword ptr [rip + long_cfaa0]
	vmovq xmm13, r9
	vpbroadcastq ymm13, xmm13
	vpor ymm13, ymm13, ymm4
	vpxor ymm15, ymm10, ymm14
	vpxor ymm13, ymm13, ymm14
	vpcmpgtq ymm13, ymm13, ymm15
	vpxor ymm13, ymm13, ymm5
	vmaskmovpd ymm15, ymm13, ymmword ptr [rcx + 8*r9]
	vmaskmovpd ymm14, ymm13, ymmword ptr [rsi + 8*r9]
	vmulpd ymm3, ymm9, ymm15
	vfmadd231pd ymm3, ymm11, ymm14
	vmulpd ymm14, ymm14, ymm12
	vfmadd231pd ymm14, ymm11, ymm15
	vmaskmovpd ymmword ptr [rsi + 8*r9], ymm13, ymm3
	vmaskmovpd ymmword ptr [rcx + 8*r9], ymm13, ymm14
	add r9, 4
	cmp r8, r9
	jne .L67370
	jmp .L67290
.L673d4:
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
	.size convert__Least__add, . - convert__Least__add
.endif

.ifndef FROM_C_convert__Least__solve
	.section .text.convert__Least__solve,"ax",@progbits
	.globl convert__Least__solve
	.type convert__Least__solve,@function
convert__Least__solve:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1000
	vxorpd xmm0, xmm0, xmm0
	xor eax, eax
	vmovupd ymmword ptr [rsp + 896], ymm0
	vmovupd ymmword ptr [rsp + 864], ymm0
	vmovupd ymmword ptr [rsp + 832], ymm0
	vmovupd ymmword ptr [rsp + 800], ymm0
	vmovupd ymmword ptr [rsp + 768], ymm0
	vmovupd ymmword ptr [rsp + 736], ymm0
	vmovupd ymmword ptr [rsp + 704], ymm0
	vmovupd ymmword ptr [rsp + 672], ymm0
	vmovupd ymmword ptr [rsp + 640], ymm0
	vmovupd ymmword ptr [rsp + 608], ymm0
	vmovupd ymmword ptr [rsp + 576], ymm0
	vmovupd ymmword ptr [rsp + 544], ymm0
	vmovupd ymmword ptr [rsp + 512], ymm0
	vmovupd ymmword ptr [rsp + 480], ymm0
	vmovupd ymmword ptr [rsp + 448], ymm0
	vmovupd ymmword ptr [rsp + 416], ymm0
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L67490:
	vmovsd xmm0, qword ptr [rdi + 8*rax]
	vmovsd xmm1, qword ptr [rdi + 8*rax + 128]
	vmovhps xmm0, xmm0, qword ptr [rdi + 8*rax + 64]
	vmovhps xmm1, xmm1, qword ptr [rdi + 8*rax + 192]
	vmovaps xmmword ptr [rsp + rax - 80], xmm1
	vmovaps xmmword ptr [rsp + rax - 96], xmm0
	vmovsd xmm0, qword ptr [rdi + 8*rax + 8]
	vmovsd xmm1, qword ptr [rdi + 8*rax + 136]
	vmovhps xmm0, xmm0, qword ptr [rdi + 8*rax + 72]
	vmovhps xmm1, xmm1, qword ptr [rdi + 8*rax + 200]
	vmovaps xmmword ptr [rsp + rax - 16], xmm1
	vmovaps xmmword ptr [rsp + rax - 32], xmm0
	vmovsd xmm0, qword ptr [rdi + 8*rax + 16]
	vmovsd xmm1, qword ptr [rdi + 8*rax + 144]
	vmovhps xmm0, xmm0, qword ptr [rdi + 8*rax + 80]
	vmovhps xmm1, xmm1, qword ptr [rdi + 8*rax + 208]
	vmovaps xmmword ptr [rsp + rax + 48], xmm1
	vmovaps xmmword ptr [rsp + rax + 32], xmm0
	vmovsd xmm0, qword ptr [rdi + 8*rax + 24]
	vmovsd xmm1, qword ptr [rdi + 8*rax + 152]
	vmovhps xmm0, xmm0, qword ptr [rdi + 8*rax + 88]
	vmovhps xmm1, xmm1, qword ptr [rdi + 8*rax + 216]
	vmovaps xmmword ptr [rsp + rax + 112], xmm1
	vmovaps xmmword ptr [rsp + rax + 96], xmm0
	vmovsd xmm0, qword ptr [rdi + 8*rax + 32]
	vmovsd xmm1, qword ptr [rdi + 8*rax + 160]
	vmovhps xmm0, xmm0, qword ptr [rdi + 8*rax + 96]
	vmovhps xmm1, xmm1, qword ptr [rdi + 8*rax + 224]
	vmovaps xmmword ptr [rsp + rax + 176], xmm1
	vmovaps xmmword ptr [rsp + rax + 160], xmm0
	vmovsd xmm0, qword ptr [rdi + 8*rax + 40]
	vmovsd xmm1, qword ptr [rdi + 8*rax + 168]
	vmovhps xmm0, xmm0, qword ptr [rdi + 8*rax + 104]
	vmovhps xmm1, xmm1, qword ptr [rdi + 8*rax + 232]
	vmovaps xmmword ptr [rsp + rax + 240], xmm1
	vmovaps xmmword ptr [rsp + rax + 224], xmm0
	vmovsd xmm0, qword ptr [rdi + 8*rax + 48]
	vmovsd xmm1, qword ptr [rdi + 8*rax + 176]
	vmovhps xmm0, xmm0, qword ptr [rdi + 8*rax + 112]
	vmovhps xmm1, xmm1, qword ptr [rdi + 8*rax + 240]
	vmovaps xmmword ptr [rsp + rax + 304], xmm1
	vmovaps xmmword ptr [rsp + rax + 288], xmm0
	vmovsd xmm0, qword ptr [rdi + 8*rax + 56]
	vmovsd xmm1, qword ptr [rdi + 8*rax + 184]
	vmovhpd xmm0, xmm0, qword ptr [rdi + 8*rax + 120]
	vmovhps xmm1, xmm1, qword ptr [rdi + 8*rax + 248]
	vmovaps xmmword ptr [rsp + rax + 368], xmm1
	vmovapd xmmword ptr [rsp + rax + 352], xmm0
	add rax, 32
	cmp rax, 64
	jne .L67490
	.byte 0xc5,0xfb,0x12,0x0d,0x53,0x84,0x06,0x00
	vmovsd xmm2, qword ptr [rip + long_cfa48]
	.byte 0xc5,0xfb,0x12,0x1d,0x33,0x84,0x06,0x00
	.byte 0xc5,0xfb,0x12,0x25,0xdb,0x83,0x06,0x00
	vmovsd xmm5, qword ptr [rip + long_cfa50]
	.byte 0xc5,0xfb,0x12,0x35,0x6b,0x84,0x06,0x00
	movabs rax, 4607182418800017408
	xor edx, edx
	vxorpd xmm0, xmm0, xmm0
	mov qword ptr [rsp + 416], rax
	mov qword ptr [rsp + 488], rax
	mov qword ptr [rsp + 560], rax
	mov qword ptr [rsp + 632], rax
	mov qword ptr [rsp + 704], rax
	mov qword ptr [rsp + 776], rax
	mov qword ptr [rsp + 848], rax
	mov qword ptr [rsp + 920], rax
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L67690:
	mov r9d, 1
	lea rax, [rsp + 480]
	lea rbx, [rsp + 416]
	lea rcx, [rsp - 32]
	lea r15, [rsp - 96]
	xor r12d, r12d
	xor ebp, ebp
	jmp .L676e0
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L676c0:
	inc r12
	inc r9
	add r15, 64
	add rcx, 64
	add rbx, 64
	add rax, 64
	cmp r12, 8
	je .L678e0
.L676e0:
	cmp r12, 6
	ja .L676c0
	mov r8, r12
	mov r11, rax
	mov r14, rcx
	shl r8, 6
	lea r13, [rsp + r8 - 96]
	mov r8, r9
	jmp .L67711
	nop dword ptr [rax]
.L67700:
	inc r8
	add r14, 64
	add r11, 64
	cmp r8, 8
	je .L676c0
.L67711:
	mov r10, r8
	vmovsd xmm7, qword ptr [r13]
	vmovsd xmm11, qword ptr [r13 + 8]
	shl r10, 6
	vmovsd xmm8, qword ptr [rsp + r10 - 96]
	vmovsd xmm10, qword ptr [rsp + r10 - 88]
	vmovapd xmm9, xmm8
	vfmadd213sd xmm9, xmm8, xmm0
	vfmadd213sd xmm8, xmm7, xmm0
	vfmadd213sd xmm7, xmm7, xmm0
	vfmadd231sd xmm7, xmm11, xmm11
	vfmadd231sd xmm8, xmm11, xmm10
	vfmadd231sd xmm9, xmm10, xmm10
	vmovsd xmm10, qword ptr [r13 + 16]
	vmovsd xmm11, qword ptr [rsp + r10 - 80]
	vfmadd231sd xmm7, xmm10, xmm10
	vfmadd231sd xmm8, xmm10, xmm11
	vfmadd231sd xmm9, xmm11, xmm11
	vmovsd xmm10, qword ptr [r13 + 24]
	vmovsd xmm11, qword ptr [rsp + r10 - 72]
	vfmadd231sd xmm7, xmm10, xmm10
	vfmadd231sd xmm8, xmm10, xmm11
	vfmadd231sd xmm9, xmm11, xmm11
	vmovsd xmm10, qword ptr [r13 + 32]
	vmovsd xmm11, qword ptr [rsp + r10 - 64]
	vfmadd231sd xmm7, xmm10, xmm10
	vfmadd231sd xmm8, xmm10, xmm11
	vfmadd231sd xmm9, xmm11, xmm11
	vmovsd xmm10, qword ptr [r13 + 40]
	vmovsd xmm11, qword ptr [rsp + r10 - 56]
	vfmadd231sd xmm7, xmm10, xmm10
	vfmadd231sd xmm8, xmm10, xmm11
	vfmadd231sd xmm9, xmm11, xmm11
	vmovsd xmm10, qword ptr [r13 + 48]
	vmovsd xmm11, qword ptr [rsp + r10 - 48]
	vfmadd231sd xmm7, xmm10, xmm10
	vfmadd231sd xmm8, xmm10, xmm11
	vfmadd231sd xmm9, xmm11, xmm11
	vmovsd xmm10, qword ptr [r13 + 56]
	vmovsd xmm11, qword ptr [rsp + r10 - 40]
	vfmadd231sd xmm7, xmm10, xmm10
	vfmadd231sd xmm9, xmm11, xmm11
	vfmadd231sd xmm8, xmm10, xmm11
	vmulsd xmm11, xmm9, xmm7
	vandpd xmm10, xmm8, xmm1
	vsqrtsd xmm11, xmm11, xmm11
	vmulsd xmm11, xmm11, xmm2
	vucomisd xmm11, xmm10
	jae .L67700
	vucomisd xmm8, xmm0
	jne .L67825
	jnp .L67700
.L67825:
	vsubsd xmm7, xmm9, xmm7
	vaddsd xmm8, xmm8, xmm8
	xor r10d, r10d
	vdivsd xmm7, xmm7, xmm8
	vcmpltsd xmm8, xmm7, xmm0
	vandpd xmm9, xmm7, xmm1
	vfmadd213sd xmm7, xmm7, xmm5
	vblendvpd xmm8, xmm3, xmm4, xmm8
	vsqrtsd xmm7, xmm7, xmm7
	vaddsd xmm7, xmm9, xmm7
	vdivsd xmm8, xmm8, xmm7
	vmovapd xmm7, xmm8
	vfmadd213sd xmm7, xmm8, xmm5
	vsqrtsd xmm7, xmm7, xmm7
	vdivsd xmm7, xmm5, xmm7
	vmulsd xmm8, xmm8, xmm7
	vxorpd xmm9, xmm8, xmm6
	nop
.L67870:
	vmovsd xmm11, qword ptr [r14 + r10]
	vmovsd xmm10, qword ptr [r15 + r10]
	vmovsd xmm13, qword ptr [r11 + r10]
	vmovsd xmm12, qword ptr [rbx + r10]
	vmulsd xmm14, xmm11, xmm9
	vmulsd xmm11, xmm11, xmm7
	vfmadd231sd xmm14, xmm7, xmm10
	vfmadd231sd xmm11, xmm8, xmm10
	vmovsd qword ptr [r15 + r10], xmm14
	vmulsd xmm14, xmm13, xmm9
	vmovsd qword ptr [r14 + r10], xmm11
	vmulsd xmm11, xmm13, xmm7
	vfmadd231sd xmm14, xmm7, xmm12
	vfmadd231sd xmm11, xmm8, xmm12
	vmovsd qword ptr [rbx + r10], xmm14
	vmovsd qword ptr [r11 + r10], xmm11
	add r10, 8
	cmp r10, 64
	jne .L67870
	mov ebp, 1
	jmp .L67700
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L678e0:
	cmp edx, 38
	ja .L678ef
	inc edx
	test ebp, ebp
	jne .L67690
.L678ef:
	vxorpd xmm1, xmm1, xmm1
	xor eax, eax
	vxorpd xmm0, xmm0, xmm0
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L67900:
	vmovsd xmm2, qword ptr [rsp + 8*rax - 96]
	vmovsd xmm3, qword ptr [rsp + 8*rax - 88]
	vfmadd213sd xmm2, xmm2, xmm1
	vfmadd231sd xmm2, xmm3, xmm3
	vmovsd xmm3, qword ptr [rsp + 8*rax - 80]
	vfmadd213sd xmm3, xmm3, xmm2
	vmovsd xmm2, qword ptr [rsp + 8*rax - 72]
	vfmadd213sd xmm2, xmm2, xmm3
	vmovsd xmm3, qword ptr [rsp + 8*rax - 64]
	vfmadd213sd xmm3, xmm3, xmm2
	vmovsd xmm2, qword ptr [rsp + 8*rax - 56]
	vfmadd213sd xmm2, xmm2, xmm3
	vmovsd xmm3, qword ptr [rsp + 8*rax - 48]
	vfmadd213sd xmm3, xmm3, xmm2
	vmovsd xmm2, qword ptr [rsp + 8*rax - 40]
	vfmadd213sd xmm2, xmm2, xmm3
	vsqrtsd xmm2, xmm2, xmm2
	vmaxsd xmm3, xmm2, xmm0
	vcmpunordsd xmm0, xmm0, xmm0
	vmovsd qword ptr [rsp + rax + 928], xmm2
	add rax, 8
	vblendvpd xmm0, xmm3, xmm2, xmm0
	cmp rax, 64
	jne .L67900
	vxorpd xmm1, xmm1, xmm1
	mov al, 1
	xor ecx, ecx
	vxorpd xmm5, xmm5, xmm5
	vmovupd ymmword ptr [rsi + 160], ymm1
	vmovupd ymmword ptr [rsi + 128], ymm1
	vmovupd ymmword ptr [rsi + 96], ymm1
	vmovupd ymmword ptr [rsi + 64], ymm1
	vmovupd ymmword ptr [rsi + 32], ymm1
	vmovupd ymmword ptr [rsi], ymm1
	vmulsd xmm1, xmm0, qword ptr [rip + long_cfa58]
	vmovsd qword ptr [rsp - 128], xmm1
	jmp .L679cf
	nop dword ptr [rax]
.L679c0:
	xor eax, eax
.L679c2:
	inc rcx
	cmp rcx, 8
	je .L67bc0
.L679cf:
	vmovsd xmm0, qword ptr [rsp + 8*rcx + 928]
	vucomisd xmm0, xmm1
	jbe .L679c0
	mov r8, rcx
	vmulsd xmm2, xmm0, xmm0
	mov rdx, -3
	shl r8, 6
	vmovsd xmm0, qword ptr [rsp + r8 - 80]
	vmovsd xmm6, qword ptr [rsp + r8 - 56]
	vmovsd xmm7, qword ptr [rsp + r8 - 48]
	vmovsd xmm8, qword ptr [rsp + r8 - 40]
	vmovsd xmm9, qword ptr [rsp + r8 + 416]
	vmovsd xmm10, qword ptr [rsp + r8 + 424]
	vmovsd xmm11, qword ptr [rsp + r8 + 432]
	vmovsd xmm12, qword ptr [rsp + r8 + 440]
	vmovsd xmm13, qword ptr [rsp + r8 + 448]
	vmovsd xmm14, qword ptr [rsp + r8 + 456]
	vmovsd xmm15, qword ptr [rsp + r8 + 464]
	vmovsd xmm1, qword ptr [rsp + r8 - 96]
	vmovsd xmm3, qword ptr [rsp + r8 - 88]
	vmovsd qword ptr [rsp - 104], xmm0
	vmovsd xmm0, qword ptr [rsp + r8 - 72]
	vmovsd qword ptr [rsp - 112], xmm0
	vmovsd xmm0, qword ptr [rsp + r8 - 64]
	vmovsd qword ptr [rsp - 120], xmm0
	vmovsd xmm0, qword ptr [rsp + r8 + 472]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L67a90:
	vmovsd xmm4, qword ptr [rdi + 8*rdx + 536]
	vfmadd213sd xmm4, xmm1, xmm5
	vfmadd231sd xmm4, xmm3, qword ptr [rdi + 8*rdx + 560]
	vmovsd xmm5, qword ptr [rsp - 104]
	vfmadd231sd xmm4, xmm5, qword ptr [rdi + 8*rdx + 584]
	vmovsd xmm5, qword ptr [rsp - 112]
	vfmadd231sd xmm4, xmm5, qword ptr [rdi + 8*rdx + 608]
	vmovsd xmm5, qword ptr [rsp - 120]
	vfmadd231sd xmm4, xmm5, qword ptr [rdi + 8*rdx + 632]
	vfmadd231sd xmm4, xmm6, qword ptr [rdi + 8*rdx + 656]
	vfmadd231sd xmm4, xmm7, qword ptr [rdi + 8*rdx + 680]
	vfmadd231sd xmm4, xmm8, qword ptr [rdi + 8*rdx + 704]
	vmulsd xmm5, xmm9, xmm4
	vdivsd xmm5, xmm5, xmm2
	vaddsd xmm5, xmm5, qword ptr [rsi + 8*rdx + 24]
	vmovsd qword ptr [rsi + 8*rdx + 24], xmm5
	vmulsd xmm5, xmm10, xmm4
	vdivsd xmm5, xmm5, xmm2
	vaddsd xmm5, xmm5, qword ptr [rsi + 8*rdx + 48]
	vmovsd qword ptr [rsi + 8*rdx + 48], xmm5
	vmulsd xmm5, xmm11, xmm4
	vdivsd xmm5, xmm5, xmm2
	vaddsd xmm5, xmm5, qword ptr [rsi + 8*rdx + 72]
	vmovsd qword ptr [rsi + 8*rdx + 72], xmm5
	vmulsd xmm5, xmm12, xmm4
	vdivsd xmm5, xmm5, xmm2
	vaddsd xmm5, xmm5, qword ptr [rsi + 8*rdx + 96]
	vmovsd qword ptr [rsi + 8*rdx + 96], xmm5
	vmulsd xmm5, xmm13, xmm4
	vdivsd xmm5, xmm5, xmm2
	vaddsd xmm5, xmm5, qword ptr [rsi + 8*rdx + 120]
	vmovsd qword ptr [rsi + 8*rdx + 120], xmm5
	vmulsd xmm5, xmm14, xmm4
	vdivsd xmm5, xmm5, xmm2
	vaddsd xmm5, xmm5, qword ptr [rsi + 8*rdx + 144]
	vmovsd qword ptr [rsi + 8*rdx + 144], xmm5
	vmulsd xmm5, xmm15, xmm4
	vmulsd xmm4, xmm4, xmm0
	vdivsd xmm5, xmm5, xmm2
	vdivsd xmm4, xmm4, xmm2
	vaddsd xmm5, xmm5, qword ptr [rsi + 8*rdx + 168]
	vmovsd qword ptr [rsi + 8*rdx + 168], xmm5
	vxorpd xmm5, xmm5, xmm5
	vaddsd xmm4, xmm4, qword ptr [rsi + 8*rdx + 192]
	vmovsd qword ptr [rsi + 8*rdx + 192], xmm4
	inc rdx
	jne .L67a90
	vmovsd xmm1, qword ptr [rsp - 128]
	jmp .L679c2
.L67bc0:
	and al, 1
	add rsp, 1000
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
	int3
	int3
	.size convert__Least__solve, . - convert__Least__solve
.endif

.ifndef FROM_C_convert_68290
	.section .text.convert_68290,"ax",@progbits
	.globl convert_68290
	.type convert_68290,@function
convert_68290:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 24]
	test rdi, rdi
	je .L682ac
	mov qword ptr [rbx + 32], rdi
	.byte 0x67,0xe8,0xd4,0x9b,0xf9,0xff
.L682ac:
	mov rdi, qword ptr [rbx]
	test rdi, rdi
	je .L682c4
	mov qword ptr [rbx + 8], rdi
	add rsp, 8
	pop rbx
	pop rbp
	jmp _ZdlPv
	nop
.L682c4:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size convert_68290, . - convert_68290
.endif

.ifndef FROM_C_convert__Source___Source
	.section .text.convert__Source___Source,"ax",@progbits
	.globl convert__Source___Source
	.type convert__Source___Source,@function
convert__Source___Source:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	test byte ptr [rdi + 144], 1
	mov r13, rdi
	je .L79eaa
	mov rdi, qword ptr [r13 + 160]
	.byte 0x67,0xe8,0xd6,0x7f,0xf8,0xff
.L79eaa:
	test byte ptr [r13 + 120], 1
	je .L79ebe
	mov rdi, qword ptr [r13 + 136]
	.byte 0x67,0xe8,0xc2,0x7f,0xf8,0xff
.L79ebe:
	mov r14, qword ptr [r13 + 96]
	test r14, r14
	je .L79f13
	mov r15, qword ptr [r13 + 104]
	mov rdi, r14
	cmp r15, r14
	je .L79f09
	lea rbx, [rip + _ZdlPv]
	jmp .L79ee9
	.byte 0x0f,0x1f,0x40,0x00
.L79ee0:
	add r15, -64
	cmp r15, r14
	je .L79f05
.L79ee9:
	test byte ptr [r15 - 40], 1
	je .L79ef6
	mov rdi, qword ptr [r15 - 24]
	call rbx
.L79ef6:
	test byte ptr [r15 - 64], 1
	je .L79ee0
	mov rdi, qword ptr [r15 - 48]
	call rbx
	jmp .L79ee0
.L79f05:
	mov rdi, qword ptr [r13 + 96]
.L79f09:
	mov qword ptr [r13 + 104], r14
	.byte 0x67,0xe8,0x6d,0x7f,0xf8,0xff
.L79f13:
	mov r14, qword ptr [r13 + 72]
	test r14, r14
	je .L79f73
	mov r15, qword ptr [r13 + 80]
	mov rdi, r14
	cmp r15, r14
	je .L79f69
	lea rbx, [rip + _ZdlPv]
	jmp .L79f49
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L79f40:
	add r15, -64
	cmp r15, r14
	je .L79f65
.L79f49:
	test byte ptr [r15 - 40], 1
	je .L79f56
	mov rdi, qword ptr [r15 - 24]
	call rbx
.L79f56:
	test byte ptr [r15 - 64], 1
	je .L79f40
	mov rdi, qword ptr [r15 - 48]
	call rbx
	jmp .L79f40
.L79f65:
	mov rdi, qword ptr [r13 + 72]
.L79f69:
	mov qword ptr [r13 + 80], r14
	.byte 0x67,0xe8,0x0d,0x7f,0xf8,0xff
.L79f73:
	mov rax, qword ptr [r13 + 48]
	test rax, rax
	je .L7a00b
	mov r12, qword ptr [r13 + 56]
	mov rdi, rax
	cmp r12, rax
	je .L7a001
	lea r15, [rip + _ZdlPv]
	mov qword ptr [rbp - 48], r13
	mov qword ptr [rbp - 56], rax
	jmp .L79fb8
	nop dword ptr [rax]
.L79fa0:
	mov rdi, qword ptr [r13]
.L79fa4:
	mov qword ptr [r12 - 16], rbx
	call r15
	mov rax, qword ptr [rbp - 56]
.L79fb0:
	mov r12, r13
	cmp r13, rax
	je .L79ff9
.L79fb8:
	mov rbx, qword ptr [r12 - 24]
	lea r13, [r12 - 24]
	test rbx, rbx
	je .L79fb0
	mov r14, qword ptr [r12 - 16]
	mov rdi, rbx
	cmp r14, rbx
	jne .L79fe9
	jmp .L79fa4
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L79fe0:
	add r14, -24
	cmp r14, rbx
	je .L79fa0
.L79fe9:
	test byte ptr [r14 - 24], 1
	je .L79fe0
	mov rdi, qword ptr [r14 - 8]
	call r15
	jmp .L79fe0
.L79ff9:
	mov r13, qword ptr [rbp - 48]
	mov rdi, qword ptr [r13 + 48]
.L7a001:
	mov qword ptr [r13 + 56], rax
	.byte 0x67,0xe8,0x75,0x7e,0xf8,0xff
.L7a00b:
	test byte ptr [r13 + 24], 1
	je .L7a01c
	mov rdi, qword ptr [r13 + 40]
	.byte 0x67,0xe8,0x64,0x7e,0xf8,0xff
.L7a01c:
	test byte ptr [r13], 1
	jne .L7a032
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L7a032:
	mov rdi, qword ptr [r13 + 16]
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp _ZdlPv
	nop
	int3
	int3
	int3
	int3
	int3
	int3
	.size convert__Source___Source, . - convert__Source___Source
.endif

.ifndef FROM_C_convert__sign_of
	.section .text.convert__sign_of,"ax",@progbits
	.globl convert__sign_of
	.type convert__sign_of,@function
convert__sign_of:
	movzx esi, byte ptr [rdi]
	test sil, 1
	je .L7a0cf
	mov rax, qword ptr [rdi + 8]
	jmp .L7a0d3
.L7a0cf:
	mov eax, esi
	shr eax
.L7a0d3:
	push rbp
	push rbx
	movabs rdx, -8517097267634966620
	movabs rcx, 1099511628211
	inc rax
	jne .L7a0f3
	mov rsi, rdx
	jmp .L7a127
.L7a0f3:
	test sil, 1
	je .L7a0ff
	mov r8, qword ptr [rdi + 16]
	jmp .L7a103
.L7a0ff:
	lea r8, [rdi + 1]
.L7a103:
	xor r9d, r9d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7a110:
	movzx esi, byte ptr [r8 + r9]
	inc r9
	xor rsi, rdx
	imul rsi, rcx
	mov rdx, rsi
	cmp rax, r9
	jne .L7a110
.L7a127:
	mov rbx, qword ptr [rdi + 48]
	mov edx, 2080
	movzx eax, bl
	mov r11d, ebx
	bextr r10, rbx, rdx
	mov r9, rbx
	xor rax, rsi
	movzx esi, bh
	shr r11d, 24
	shr r9, 56
	imul rax, rcx
	xor rsi, rax
	mov eax, 2064
	imul rsi, rcx
	bextr r8d, ebx, eax
	xor r8, rsi
	mov esi, 2088
	imul r8, rcx
	xor r8, r11
	bextr r11, rbx, rsi
	imul r8, rcx
	xor r10, r8
	mov r8d, 2096
	imul r10, rcx
	xor r11, r10
	bextr r10, rbx, r8
	mov rbx, qword ptr [rdi + 56]
	imul r11, rcx
	movzx ebp, bh
	bextr eax, ebx, eax
	bextr rdx, rbx, rdx
	bextr rsi, rbx, rsi
	mov rdi, rbx
	xor r10, r11
	shr rdi, 56
	imul r10, rcx
	xor r10, r9
	movzx r9d, bl
	imul r10, rcx
	xor r9, r10
	imul r9, rcx
	xor rbp, r9
	mov r9d, ebx
	imul rbp, rcx
	shr r9d, 24
	xor rax, rbp
	imul rax, rcx
	xor rax, r9
	imul rax, rcx
	xor rdx, rax
	bextr rax, rbx, r8
	imul rdx, rcx
	xor rsi, rdx
	imul rsi, rcx
	xor rax, rsi
	imul rax, rcx
	xor rax, rdi
	imul rax, rcx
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
	.size convert__sign_of, . - convert__sign_of
.endif

.ifndef FROM_C_convert__print_of
	.section .text.convert__print_of,"ax",@progbits
	.globl convert__print_of
	.type convert__print_of,@function
convert__print_of:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov eax, esi
	movabs rdx, -3750763034362895579
	movabs r12, 1099511628211
	movzx ecx, al
	movzx ebx, ah
	movzx eax, byte ptr [rdi + 144]
	xor rdx, rcx
	mov ecx, 2064
	imul rdx, r12
	bextr ecx, esi, ecx
	shr esi, 24
	xor rbx, rdx
	lea rdx, [rdi + 144]
	imul rbx, r12
	xor rcx, rbx
	imul rcx, r12
	test al, 1
	je .L7a27a
	mov rax, qword ptr [rdi + 152]
	jmp .L7a27c
.L7a27a:
	shr eax
.L7a27c:
	xor rcx, rsi
	lea rsi, [rdi + 24]
	test rax, rax
	movabs r9, 913917546033277539
	cmove rdx, rsi
	movzx r8d, byte ptr [rdx]
	test r8b, 1
	je .L7a2a4
	mov rsi, qword ptr [rdx + 8]
	jmp .L7a2a9
.L7a2a4:
	mov esi, r8d
	shr esi
.L7a2a9:
	imul rcx, r9
	inc rsi
	jne .L7a2b7
	mov rbx, rcx
	jmp .L7a2e7
.L7a2b7:
	test r8b, 1
	je .L7a2c3
	mov rdx, qword ptr [rdx + 16]
	jmp .L7a2c6
.L7a2c3:
	inc rdx
.L7a2c6:
	xor r8d, r8d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L7a2d0:
	movzx ebx, byte ptr [rdx + r8]
	inc r8
	xor rbx, rcx
	imul rbx, r12
	mov rcx, rbx
	cmp rsi, r8
	jne .L7a2d0
.L7a2e7:
	test rax, rax
	je .L7a2f9
	cmp rbx, 1
	adc rbx, 0
	jmp .L7a696
.L7a2f9:
	mov rax, qword ptr [rdi + 96]
	mov rcx, qword ptr [rdi + 104]
	mov qword ptr [rbp - 48], rdi
	cmp rax, rcx
	je .L7a46c
	mov r13d, 2064
	mov r14d, 2080
	mov edi, 2088
	mov r8d, 2096
	jmp .L7a405
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L7a330:
	mov r10, rbx
.L7a333:
	mov rbx, qword ptr [rax + 48]
	movzx r11d, bl
	movzx edx, bh
	mov r15d, ebx
	mov r9, rbx
	xor r11, r10
	bextr r10d, ebx, r13d
	shr r15d, 24
	shr r9, 56
	imul r11, r12
	xor rdx, r11
	bextr r11, rbx, r14
	imul rdx, r12
	xor r10, rdx
	bextr rdx, rbx, rdi
	imul r10, r12
	xor r10, r15
	imul r10, r12
	xor r11, r10
	bextr r10, rbx, r8
	mov rbx, qword ptr [rax + 56]
	add rax, 64
	imul r11, r12
	movzx esi, bh
	xor rdx, r11
	mov r11d, ebx
	imul rdx, r12
	shr r11d, 24
	xor r10, rdx
	movzx edx, bl
	imul r10, r12
	xor r10, r9
	mov r9, rbx
	imul r10, r12
	shr r9, 56
	xor rdx, r10
	bextr r10, rbx, rdi
	imul rdx, r12
	xor rsi, rdx
	bextr edx, ebx, r13d
	imul rsi, r12
	xor rdx, rsi
	bextr rsi, rbx, r14
	bextr rbx, rbx, r8
	imul rdx, r12
	xor rdx, r11
	imul rdx, r12
	xor rsi, rdx
	imul rsi, r12
	xor r10, rsi
	imul r10, r12
	xor rbx, r10
	imul rbx, r12
	xor rbx, r9
	imul rbx, r12
	cmp rax, rcx
	je .L7a46c
.L7a405:
	movzx r10d, byte ptr [rax]
	test r10b, 1
	je .L7a420
	mov r9, qword ptr [rax + 8]
	inc r9
	je .L7a330
	jmp .L7a42f
	.byte 0x66,0x90
.L7a420:
	mov r9d, r10d
	shr r9d
	inc r9
	je .L7a330
.L7a42f:
	test r10b, 1
	je .L7a440
	mov r11, qword ptr [rax + 16]
	jmp .L7a444
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L7a440:
	lea r11, [rax + 1]
.L7a444:
	xor r15d, r15d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7a450:
	movzx r10d, byte ptr [r11 + r15]
	inc r15
	xor r10, rbx
	imul r10, r12
	mov rbx, r10
	cmp r9, r15
	jne .L7a450
	jmp .L7a333
.L7a46c:
	mov edi, 4096
	.byte 0x67,0xe8,0x99,0x7b,0x02,0x00
	mov edx, 4096
	mov rdi, rax
	xor esi, esi
	mov r15, rax
	call qword ptr [rip + memset_ptr]
	mov rax, qword ptr [rbp - 48]
	mov r13, qword ptr [rax + 72]
	mov rax, qword ptr [rax + 80]
	mov qword ptr [rbp - 64], rax
	cmp r13, rax
	je .L7a681
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7a4b0:
	test byte ptr [r13], 1
	je .L7a4c0
	mov rdi, qword ptr [r13 + 16]
	jmp .L7a4c4
	nop dword ptr [rax]
.L7a4c0:
	lea rdi, [r13 + 1]
.L7a4c4:
	xor esi, esi
	xor eax, eax
	call qword ptr [rip + open_ptr]
	mov dword ptr [rbp - 48], eax
	lea rdi, [rbp - 88]
	mov rsi, r13
	call _ZN7convert9base_nameERKNSt3__112basic_stringIcNS0_11char_traitsIcEENS0_9allocat
	movzx eax, byte ptr [rbp - 88]
	test al, 1
	je .L7a520
	mov rcx, qword ptr [rbp - 80]
	inc rcx
	je .L7a529
.L7a4ee:
	lea rdx, [rbp - 87]
	test al, 1
	je .L7a4fa
	mov rdx, qword ptr [rbp - 72]
.L7a4fa:
	xor esi, esi
	.byte 0x0f,0x1f,0x40,0x00
.L7a500:
	movzx r14d, byte ptr [rdx + rsi]
	inc rsi
	xor r14, rbx
	imul r14, r12
	mov rbx, r14
	cmp rcx, rsi
	jne .L7a500
	jmp .L7a52c
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L7a520:
	mov ecx, eax
	shr ecx
	inc rcx
	jne .L7a4ee
.L7a529:
	mov r14, rbx
.L7a52c:
	mov rbx, qword ptr [r13 + 48]
	test al, 1
	je .L7a53e
	mov rdi, qword ptr [rbp - 72]
	.byte 0x67,0xe8,0x42,0x79,0xf8,0xff
.L7a53e:
	cmp dword ptr [rbp - 48], 0
	js .L7a68b
	movzx edx, bl
	movzx esi, bh
	mov ecx, ebx
	mov rax, rbx
	mov qword ptr [rbp - 56], r13
	xor r13d, r13d
	xor rdx, r14
	shr ecx, 24
	shr rax, 56
	imul rdx, r12
	xor rsi, rdx
	mov edx, 2064
	imul rsi, r12
	bextr edx, ebx, edx
	xor rdx, rsi
	imul rdx, r12
	xor rdx, rcx
	mov ecx, 2080
	imul rdx, r12
	bextr rcx, rbx, rcx
	xor rcx, rdx
	mov edx, 2088
	imul rcx, r12
	bextr rdx, rbx, rdx
	xor rdx, rcx
	mov ecx, 2096
	imul rdx, r12
	bextr rbx, rbx, rcx
	xor rbx, rdx
	imul rbx, r12
	xor rbx, rax
	imul rbx, r12
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7a5d0:
	mov rax, qword ptr [rbp - 56]
	mov ecx, 0
	mov rax, qword ptr [rax + 48]
	sub rax, 4096
	cmovae rcx, rax
	movabs rax, 292805461487453201
	mov rdx, rcx
	mulx rax, rax, rax
	sub rcx, rax
	shr rcx
	add rcx, rax
	shr rcx, 5
	imul rcx, r13
	mov edi, dword ptr [rbp - 48]
	mov edx, 4096
	mov rsi, r15
	call qword ptr [rip + pread_ptr]
	mov r14, rax
	test rax, rax
	jle .L7a647
	xor eax, eax
	mov rcx, rbx
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7a630:
	movzx ebx, byte ptr [r15 + rax]
	inc rax
	xor rbx, rcx
	imul rbx, r12
	mov rcx, rbx
	cmp r14, rax
	jne .L7a630
.L7a647:
	test r14, r14
	js .L7a65d
	lea rax, [r13 + 1]
	cmp r13, 63
	mov r13, rax
	jb .L7a5d0
.L7a65d:
	mov edi, dword ptr [rbp - 48]
	test edi, edi
	js .L7a66a
	call qword ptr [rip + close_ptr]
.L7a66a:
	mov r13, qword ptr [rbp - 56]
	test r14, r14
	js .L7a68b
	add r13, 64
	cmp r13, qword ptr [rbp - 64]
	jne .L7a4b0
.L7a681:
	cmp rbx, 1
	adc rbx, 0
	jmp .L7a68d
.L7a68b:
	xor ebx, ebx
.L7a68d:
	mov rdi, r15
	.byte 0x67,0xe8,0xea,0x77,0xf8,0xff
.L7a696:
	mov rax, rbx
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	jmp .L7a6ae
	jmp .L7a6ae
	jmp .L7a6ae
.L7a6ae:
	mov rdi, r15
	mov rbx, rax
	.byte 0x67,0xe8,0xc6,0x77,0xf8,0xff
	mov rdi, rbx
	call _Unwind_Resume
	ud2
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
	.size convert__print_of, . - convert__print_of
.endif

.ifndef FROM_C_convert__File___File
	.section .text.convert__File___File,"ax",@progbits
	.globl convert__File___File
	.type convert__File___File,@function
convert__File___File:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test byte ptr [rdi + 24], 1
	mov rbx, rdi
	je .L7a6e9
	mov rdi, qword ptr [rbx + 40]
	.byte 0x67,0xe8,0x97,0x77,0xf8,0xff
.L7a6e9:
	test byte ptr [rbx], 1
	jne .L7a6f5
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L7a6f5:
	mov rdi, qword ptr [rbx + 16]
	add rsp, 8
	pop rbx
	pop rbp
	jmp _ZdlPv
	nop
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
	.size convert__File___File, . - convert__File___File
.endif

.ifndef FROM_C_convert__inflate
	.section .text.convert__inflate,"ax",@progbits
	.globl convert__inflate
	.type convert__inflate,@function
convert__inflate:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 4104
	movsxd rax, esi
	mov rbx, rcx
	mov rsi, rdx
	mov qword ptr [rbp - 4112], rdi
	mov ecx, 1
	add rax, rdi
	lea rdi, [rbp - 4112]
	mov edx, ebx
	mov qword ptr [rbp - 4104], rax
	call _ZL13stbi__do_zlibP10stbi__zbufPciii
	mov ecx, dword ptr [rbp - 4080]
	sub ecx, dword ptr [rbp - 4072]
	cmp eax, 1
	sbb eax, eax
	or eax, ecx
	cmp eax, ebx
	sete al
	add rsp, 4104
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size convert__inflate, . - convert__inflate
.endif

.ifndef FROM_C_convert__inflate_raw
	.section .text.convert__inflate_raw,"ax",@progbits
	.globl convert__inflate_raw
	.type convert__inflate_raw,@function
convert__inflate_raw:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 4104
	movsxd rax, esi
	mov rbx, rcx
	mov rsi, rdx
	mov qword ptr [rbp - 4112], rdi
	xor ecx, ecx
	add rax, rdi
	lea rdi, [rbp - 4112]
	mov edx, ebx
	mov qword ptr [rbp - 4104], rax
	call _ZL13stbi__do_zlibP10stbi__zbufPciii
	mov ecx, dword ptr [rbp - 4080]
	sub ecx, dword ptr [rbp - 4072]
	cmp eax, 1
	sbb eax, eax
	or eax, ecx
	cmp eax, ebx
	sete al
	add rsp, 4104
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
	.size convert__inflate_raw, . - convert__inflate_raw
.endif

.ifndef FROM_C_convert__Tail__read
	.section .text.convert__Tail__read,"ax",@progbits
	.globl convert__Tail__read
	.type convert__Tail__read,@function
convert__Tail__read:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, qword ptr [rdi]
	mov rax, qword ptr [rdi + 8]
	mov rbx, rcx
	cmp r12, rax
	je .L86ef4
	mov r13, qword ptr [rip + pread_ptr]
	mov r14, rdx
	mov r15, rsi
	mov qword ptr [rbp - 48], rax
	jmp .L86eab
.L86ea0:
	xor ebx, ebx
.L86ea2:
	add r12, 24
	cmp r12, rax
	je .L86ef4
.L86eab:
	test rbx, rbx
	je .L86ea0
.L86eb0:
	mov rdx, qword ptr [r12 + 8]
	mov rcx, r15
	sub rcx, rdx
	jb .L86eea
	add rdx, qword ptr [r12 + 16]
	sub rdx, r15
	jbe .L86eea
	mov edi, dword ptr [r12]
	cmp rdx, rbx
	mov rsi, r14
	cmovae rdx, rbx
	call r13
	test rax, rax
	jle .L86ef0
	add r14, rax
	add r15, rax
	sub rbx, rax
	jne .L86eb0
	xor ebx, ebx
.L86eea:
	mov rax, qword ptr [rbp - 48]
	jmp .L86ea2
.L86ef0:
	xor eax, eax
	jmp .L86efa
.L86ef4:
	test rbx, rbx
	sete al
.L86efa:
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
	.size convert__Tail__read, . - convert__Tail__read
.endif

.ifndef FROM_C_convert__Tail__close
	.section .text.convert__Tail__close,"ax",@progbits
	.globl convert__Tail__close
	.type convert__Tail__close,@function
convert__Tail__close:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, qword ptr [rdi]
	mov r15, qword ptr [rdi + 8]
	mov rbx, rdi
	cmp r14, r15
	je .L86f52
	mov r12, qword ptr [rip + close_ptr]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L86f40:
	mov edi, dword ptr [r14]
	call r12
	add r14, 24
	cmp r14, r15
	jne .L86f40
	mov r14, qword ptr [rbx]
.L86f52:
	mov qword ptr [rbx + 8], r14
	mov qword ptr [rbx + 24], 0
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
	int3
	.size convert__Tail__close, . - convert__Tail__close
.endif

.ifndef FROM_C_convert__Entry___Entry
	.section .text.convert__Entry___Entry,"ax",@progbits
	.globl convert__Entry___Entry
	.type convert__Entry___Entry,@function
convert__Entry___Entry:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 48]
	test rdi, rdi
	je .L894ac
	mov qword ptr [rbx + 56], rdi
	.byte 0x67,0xe8,0xd4,0x89,0xf7,0xff
.L894ac:
	test byte ptr [rbx], 1
	jne .L894b8
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L894b8:
	mov rdi, qword ptr [rbx + 16]
	add rsp, 8
	pop rbx
	pop rbp
	jmp _ZdlPv
	nop
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size convert__Entry___Entry, . - convert__Entry___Entry
.endif

.ifndef FROM_C_convert__Note___Note
	.section .text.convert__Note___Note,"ax",@progbits
	.globl convert__Note___Note
	.type convert__Note___Note,@function
convert__Note___Note:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	lea rax, [rdi + 48]
	mov rbx, rdi
	lea rdi, [rbp - 40]
	mov qword ptr [rbp - 40], rax
	call _ZNSt3__16vectorIN7convert4MadeENS_9allocatorIS2_EEE16__destroy_vectorclB8ne1801
	mov r14, qword ptr [rbx + 24]
	test r14, r14
	je .L8e2f5
	mov r15, qword ptr [rbx + 32]
	mov rdi, r14
	cmp r15, r14
	je .L8e2eb
	lea r12, [rip + _ZdlPv]
	jmp .L8e2c9
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8e2c0:
	add r15, -48
	cmp r15, r14
	je .L8e2e7
.L8e2c9:
	test byte ptr [r15 - 24], 1
	je .L8e2d7
	mov rdi, qword ptr [r15 - 8]
	call r12
.L8e2d7:
	test byte ptr [r15 - 48], 1
	je .L8e2c0
	mov rdi, qword ptr [r15 - 32]
	call r12
	jmp .L8e2c0
.L8e2e7:
	mov rdi, qword ptr [rbx + 24]
.L8e2eb:
	mov qword ptr [rbx + 32], r14
	.byte 0x67,0xe8,0x8b,0x3b,0xf7,0xff
.L8e2f5:
	mov r14, qword ptr [rbx]
	test r14, r14
	je .L8e346
	mov r15, qword ptr [rbx + 8]
	mov rdi, r14
	cmp r15, r14
	je .L8e33c
	lea r12, [rip + _ZdlPv]
	jmp .L8e329
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8e320:
	add r15, -32
	cmp r15, r14
	je .L8e339
.L8e329:
	test byte ptr [r15 - 32], 1
	je .L8e320
	mov rdi, qword ptr [r15 - 16]
	call r12
	jmp .L8e320
.L8e339:
	mov rdi, qword ptr [rbx]
.L8e33c:
	mov qword ptr [rbx + 8], r14
	.byte 0x67,0xe8,0x3a,0x3b,0xf7,0xff
.L8e346:
	add rsp, 16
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
	int3
	int3
	int3
	int3
	int3
	.size convert__Note___Note, . - convert__Note___Note
.endif

.ifndef FROM_C_convert__Refused___Refused
	.section .text.convert__Refused___Refused,"ax",@progbits
	.globl convert__Refused___Refused
	.type convert__Refused___Refused,@function
convert__Refused___Refused:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test byte ptr [rdi + 24], 1
	mov rbx, rdi
	je .L8e759
	mov rdi, qword ptr [rbx + 40]
	.byte 0x67,0xe8,0x27,0x37,0xf7,0xff
.L8e759:
	test byte ptr [rbx], 1
	jne .L8e765
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L8e765:
	mov rdi, qword ptr [rbx + 16]
	add rsp, 8
	pop rbx
	pop rbp
	jmp _ZdlPv
	nop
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
	.size convert__Refused___Refused, . - convert__Refused___Refused
.endif

.ifndef FROM_C_convert__Made___Made
	.section .text.convert__Made___Made,"ax",@progbits
	.globl convert__Made___Made
	.type convert__Made___Made,@function
convert__Made___Made:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test byte ptr [rdi + 48], 1
	mov rbx, rdi
	jne .L8e841
	test byte ptr [rbx + 24], 1
	jne .L8e851
.L8e835:
	test byte ptr [rbx], 1
	jne .L8e860
.L8e83a:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L8e841:
	mov rdi, qword ptr [rbx + 64]
	.byte 0x67,0xe8,0x35,0x36,0xf7,0xff
	test byte ptr [rbx + 24], 1
	je .L8e835
.L8e851:
	mov rdi, qword ptr [rbx + 40]
	.byte 0x67,0xe8,0x25,0x36,0xf7,0xff
	test byte ptr [rbx], 1
	je .L8e83a
.L8e860:
	mov rdi, qword ptr [rbx + 16]
	add rsp, 8
	pop rbx
	pop rbp
	jmp _ZdlPv
	nop
	.size convert__Made___Made, . - convert__Made___Made
.endif

.ifndef FROM_C_convert__Job___Job
	.section .text.convert__Job___Job,"ax",@progbits
	.globl convert__Job___Job
	.type convert__Job___Job,@function
convert__Job___Job:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test byte ptr [rdi + 24], 1
	mov rbx, rdi
	je .L90169
	mov rdi, qword ptr [rbx + 40]
	.byte 0x67,0xe8,0x17,0x1d,0xf7,0xff
.L90169:
	test byte ptr [rbx], 1
	jne .L90175
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L90175:
	mov rdi, qword ptr [rbx + 16]
	add rsp, 8
	pop rbx
	pop rbp
	jmp _ZdlPv
	nop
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
	.size convert__Job___Job, . - convert__Job___Job
.endif

.ifndef FROM_C_convert_91980
	.section .text.convert_91980,"ax",@progbits
	.globl convert_91980
	.type convert_91980,@function
convert_91980:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 384
	mov dword ptr [rsi], 0
	mov rbx, rsi
	mov r14, rdi
	mov eax, dword ptr [rdi + 16]
	mov dword ptr [rsi + 4], eax
	movsxd rax, dword ptr [rdi + 12]
	test rax, rax
	jle .L91a80
	mov ecx, eax
	cmp eax, 8
	jae .L919bb
	xor edx, edx
	jmp .L91a70
.L919bb:
	cmp ecx, 32
	jae .L919c4
	xor edx, edx
	jmp .L91a1d
.L919c4:
	vmovdqa ymm0, ymmword ptr [rip + block_dc0c0]
	vpbroadcastw ymm1, word ptr [rip + short_6644ba]
	vpbroadcastw ymm2, word ptr [rip + short_6644bc]
	mov esi, ecx
	mov edx, ecx
	xor edi, edi
	shr esi, 5
	and edx, 2147483616
	shl esi, 6
.L919f0:
	vpaddw ymm3, ymm0, ymm1
	vmovdqu ymmword ptr [rbp + rdi - 400], ymm0
	vpaddw ymm0, ymm0, ymm2
	vmovdqu ymmword ptr [rbp + rdi - 368], ymm3
	add rdi, 64
	cmp rsi, rdi
	jne .L919f0
	cmp rdx, rcx
	je .L91a80
	test cl, 24
	je .L91a70
.L91a1d:
	mov rsi, rdx
	vpbroadcastw xmm1, word ptr [rip + short_6644be]
	mov edx, ecx
	vmovd xmm0, esi
	and edx, 2147483640
	vpbroadcastw xmm0, xmm0
	vpor xmm0, xmm0, xmmword ptr [rip + block_cfd00]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L91a50:
	vmovdqa xmmword ptr [rbp + 2*rsi - 400], xmm0
	add rsi, 8
	vpaddw xmm0, xmm0, xmm1
	cmp rdx, rsi
	jne .L91a50
	cmp rdx, rcx
	je .L91a80
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L91a70:
	mov word ptr [rbp + 2*rdx - 400], dx
	inc rdx
	cmp rcx, rdx
	jne .L91a70
.L91a80:
	lzcnt rdx, rax
	xor ecx, ecx
	lea rsi, [rbp + 2*rax - 400]
	lea rdi, [rbp - 400]
	mov r8d, 1
	mov qword ptr [rbp - 144], r14
	add edx, edx
	xor rdx, 126
	test eax, eax
	cmovne rcx, rdx
	lea rdx, [rbp - 144]
	vzeroupper
	call _ZNSt3__111__introsortINS_17_ClassicAlgPolicyERZN7convert12_GLOBAL__N_14nameERKN
	mov eax, dword ptr [r14 + 12]
	test eax, eax
	jle .L91b0e
	mov edx, dword ptr [rbx]
	xor ecx, ecx
	jmp .L91aef
	.byte 0x0f,0x1f,0x40,0x00
.L91ad0:
	lea edx, [r8 + 1]
	mov dword ptr [rbx], edx
	mov word ptr [rbx + 2*r8 + 8], di
.L91adc:
	lea edi, [rdx - 1]
	inc rcx
	mov byte ptr [rbp + rsi - 144], dil
	cmp rax, rcx
	je .L91b0e
.L91aef:
	movzx esi, word ptr [rbp + 2*rcx - 400]
	movsxd r8, edx
	movzx edi, word ptr [r14 + 2*rsi + 20]
	test edx, edx
	je .L91ad0
	cmp word ptr [rbx + 2*r8 + 6], di
	jne .L91ad0
	jmp .L91adc
.L91b0e:
	cmp dword ptr [r14 + 16], 0
	jle .L91b78
	xor eax, eax
	xor ecx, ecx
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L91b20:
	movzx edx, byte ptr [r14 + rax + 276]
	inc rcx
	movzx edx, byte ptr [rbp + rdx - 144]
	mov byte ptr [rbx + rax + 264], dl
	movzx edx, byte ptr [r14 + rax + 277]
	movzx edx, byte ptr [rbp + rdx - 144]
	mov byte ptr [rbx + rax + 265], dl
	movzx edx, byte ptr [r14 + rax + 278]
	movzx edx, byte ptr [rbp + rdx - 144]
	mov byte ptr [rbx + rax + 266], dl
	add rax, 3
	movsxd rdx, dword ptr [r14 + 16]
	cmp rcx, rdx
	jl .L91b20
.L91b78:
	add rsp, 384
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
	.size convert_91980, . - convert_91980
.endif

.ifndef FROM_C_convert_93fb0
	.section .text.convert_93fb0,"ax",@progbits
	.globl convert_93fb0
	.type convert_93fb0,@function
convert_93fb0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r13d, edx
	movzx edx, byte ptr [rdi]
	mov r12, rcx
	mov r15, rsi
	mov qword ptr [rbp - 72], r8
	mov byte ptr [rbp - 43], dl
	movzx eax, byte ptr [rdi + 1]
	cmp dl, al
	jne .L93fea
	mov dword ptr [rbp - 56], 1
	mov edx, 1
	jmp .L93ff9
.L93fea:
	mov edx, 2
	mov byte ptr [rbp - 42], al
	mov dword ptr [rbp - 56], 2
.L93ff9:
	movzx r14d, byte ptr [rdi + 2]
	mov qword ptr [rbp - 64], rdi
	lea rdi, [rbp - 43]
	lea rbx, [rbp + rdx - 43]
	movsx esi, r14b
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	je .L94024
	cmp rax, rbx
	je .L94024
	mov eax, dword ptr [rbp - 56]
	jmp .L9402c
.L94024:
	mov eax, dword ptr [rbp - 56]
	mov byte ptr [rbx], r14b
	inc eax
.L9402c:
	mov r14d, eax
	xor eax, eax
	xor ebx, ebx
	mov byte ptr [rbp - 44], 0
	mov word ptr [rbp - 46], 0
	nop dword ptr [rax]
.L94040:
	movzx ecx, byte ptr [rbp + rax - 43]
	movzx ecx, word ptr [r15 + 2*rcx]
	shr ecx, 15
	mov byte ptr [rbp + rax - 46], cl
	add ebx, ecx
	inc rax
	cmp r14, rax
	jne .L94040
	jmp .L94069
	nop dword ptr [rax]
.L94060:
	mov eax, eax
	inc ebx
	mov byte ptr [rbp + rax - 46], 1
.L94069:
	lea ecx, [rbx + r13]
	mov eax, 4294967295
	xor edx, edx
	jmp .L94088
.L94076:
	mov eax, edx
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L94080:
	inc rdx
	cmp r14, rdx
	je .L940c0
.L94088:
	cmp byte ptr [rbp + rdx - 46], 0
	jne .L94080
	movzx esi, byte ptr [rbp + rdx - 43]
	movsx esi, word ptr [r15 + 2*rsi]
	mov edi, esi
	sub edi, ecx
	cmp edi, -30
	jg .L94080
	test eax, eax
	js .L94076
	mov edi, eax
	movzx edi, byte ptr [rbp + rdi - 43]
	cmp si, word ptr [r15 + 2*rdi]
	jl .L94076
	jmp .L94080
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L940c0:
	test eax, eax
	jns .L94060
	xor eax, eax
	xor ecx, ecx
	jmp .L940ee
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L940d0:
	movzx esi, byte ptr [rbp + rax - 43]
	movsxd rdi, ecx
	lea edx, [rcx + r13]
	inc ecx
	mov byte ptr [r12 + rdi], sil
.L940e2:
	mov byte ptr [rbp + rax - 49], dl
	inc rax
	cmp r14, rax
	je .L94101
.L940ee:
	cmp byte ptr [rbp + rax - 46], 0
	jne .L940d0
	movzx edx, byte ptr [rbp + rax - 43]
	movzx edx, byte ptr [r15 + 2*rdx]
	jmp .L940e2
.L94101:
	mov r13, qword ptr [rbp - 72]
	test r13, r13
	je .L94187
	mov r12, qword ptr [rbp - 64]
	lea rdi, [rbp - 43]
	mov rdx, r14
	lea r15, [rbp + r14 - 43]
	movsx esi, byte ptr [r12]
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	lea rdi, [rbp - 43]
	mov rdx, r14
	cmove rax, r15
	sub rax, rdi
	movzx eax, byte ptr [rbp + rax - 49]
	mov byte ptr [r13], al
	movsx esi, byte ptr [r12 + 1]
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	lea rdi, [rbp - 43]
	mov rdx, r14
	cmove rax, r15
	sub rax, rdi
	movzx eax, byte ptr [rbp + rax - 49]
	mov byte ptr [r13 + 1], al
	movsx esi, byte ptr [r12 + 2]
	mov r12, rdi
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	cmove rax, r15
	sub rax, r12
	movzx eax, byte ptr [rbp + rax - 49]
	mov byte ptr [r13 + 2], al
.L94187:
	mov eax, ebx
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
	.size convert_93fb0, . - convert_93fb0
.endif

.ifndef FROM_C_convert__Made__Made
	.section .text.convert__Made__Made,"ax",@progbits
	.globl convert__Made__Made
	.type convert__Made__Made,@function
convert__Made__Made:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test byte ptr [rsi], 1
	mov r14, rsi
	mov rbx, rdi
	jne .L979a8
	mov rax, qword ptr [r14 + 16]
	mov qword ptr [rbx + 16], rax
	vmovups xmm0, xmmword ptr [r14]
	vmovups xmmword ptr [rbx], xmm0
	jmp .L979b8
.L979a8:
	mov rdx, qword ptr [r14 + 8]
	mov rsi, qword ptr [r14 + 16]
	mov rdi, rbx
	call _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_cto
.L979b8:
	test byte ptr [r14 + 24], 1
	lea r15, [rbx + 24]
	jne .L979da
	lea rax, [r14 + 24]
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [r15 + 16], rcx
	vmovups xmm0, xmmword ptr [rax]
	vmovups xmmword ptr [r15], xmm0
	jmp .L979ea
.L979da:
	mov rdx, qword ptr [r14 + 32]
	mov rsi, qword ptr [r14 + 40]
	mov rdi, r15
	call _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_cto
.L979ea:
	test byte ptr [r14 + 48], 1
	lea rdi, [rbx + 48]
	jne .L97a0b
	lea rax, [r14 + 48]
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rdi + 16], rcx
	vmovups xmm0, xmmword ptr [rax]
	vmovups xmmword ptr [rdi], xmm0
	jmp .L97a18
.L97a0b:
	mov rdx, qword ptr [r14 + 56]
	mov rsi, qword ptr [r14 + 64]
	call _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_cto
.L97a18:
	vmovups xmm0, xmmword ptr [r14 + 72]
	vmovups xmmword ptr [rbx + 72], xmm0
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	test byte ptr [r15], 1
	mov r14, rax
	je .L97a46
	mov rdi, qword ptr [rbx + 40]
	.byte 0x67,0xe8,0x3f,0xa4,0xf6,0xff
	jmp .L97a46
	mov r14, rax
.L97a46:
	test byte ptr [rbx], 1
	je .L97a55
	mov rdi, qword ptr [rbx + 16]
	.byte 0x67,0xe8,0x2b,0xa4,0xf6,0xff
.L97a55:
	mov rdi, r14
	call _Unwind_Resume
	ud2
	int3
	.size convert__Made__Made, . - convert__Made__Made
.endif

.ifndef FROM_C_convert_98760
	.section .text.convert_98760,"ax",@progbits
	.globl convert_98760
	.type convert_98760,@function
convert_98760:
	push rbp
	mov rbp, rsp
	mov edi, dword ptr [rdi]
	test edi, edi
	js .L98770
	call qword ptr [rip + close_ptr]
.L98770:
	pop rbp
	ret
	mov rdi, rax
	call __clang_call_terminate
	ud2
	int3
	int3
	int3
	int3
	.size convert_98760, . - convert_98760
.endif
