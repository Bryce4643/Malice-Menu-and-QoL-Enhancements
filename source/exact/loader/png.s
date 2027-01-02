// The exact code of loader/png.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Compares bytes with the PNG signature.
.ifndef FROM_C_png_sig_cmp
	.section .text.png_sig_cmp,"ax",@progbits
	.globl png_sig_cmp
	.type png_sig_cmp,@function
png_sig_cmp:
	mov eax, 8
	cmp rdx, 8
	ja .L13cb53
	mov rax, rdx
	test rdx, rdx
	je .L13cb59
.L13cb53:
	cmp rsi, 7
	jbe .L13cb5f
.L13cb59:
	mov eax, 4294967295
	ret
.L13cb5f:
	mov edx, 8
	lea rcx, [rax + rsi]
	sub rdx, rsi
	cmp rcx, 9
	lea rcx, [rip + png_data_3498ae4]
	cmovb rdx, rax
	add rcx, rsi
	add rdi, rsi
	mov rsi, rcx
	jmp qword ptr [rip + memcmp_ptr]
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_sig_cmp, . - png_sig_cmp
.endif

// Memory allocator given to zlib.
.ifndef FROM_C_png_zalloc
	.section .text.png_zalloc,"ax",@progbits
	.globl png_zalloc
	.type png_zalloc,@function
png_zalloc:
	test rdi, rdi
	je .L13cba3
	mov eax, edx
	mov esi, esi
	imul rsi, rax
	jmp png_malloc_warn
	nop
.L13cba3:
	xor eax, eax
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
	.size png_zalloc, . - png_zalloc
.endif

// Memory release function given to zlib.
.ifndef FROM_C_png_zfree
	.section .text.png_zfree,"ax",@progbits
	.globl png_zfree
	.type png_zfree,@function
png_zfree:
	jmp png_free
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
	.size png_zfree, . - png_zfree
.endif

// Restarts the chunk checksum.
.ifndef FROM_C_png_reset_crc
	.section .text.png_reset_crc,"ax",@progbits
	.globl png_reset_crc
	.type png_reset_crc,@function
png_reset_crc:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	xor edi, edi
	xor esi, esi
	xor edx, edx
	.byte 0x67,0xe8,0x8b,0x6e,0x01,0x00
	mov dword ptr [rbx + 484], eax
	add rsp, 8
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
	int3
	int3
	.size png_reset_crc, . - png_reset_crc
.endif

// Adds data to the chunk checksum.
.ifndef FROM_C_png_calculate_crc
	.section .text.png_calculate_crc,"ax",@progbits
	.globl png_calculate_crc
	.type png_calculate_crc,@function
png_calculate_crc:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ecx, dword ptr [rdi + 200]
	mov r14, rdx
	xor eax, eax
	mov edx, ecx
	not edx
	test edx, 768
	setne al
	xor edx, edx
	test ecx, 2048
	sete dl
	test byte ptr [rdi + 435], 32
	cmove eax, edx
	test r14, r14
	je .L13cc74
	test al, al
	je .L13cc74
	mov eax, dword ptr [rdi + 484]
	lea r13, [rip + crc32]
	mov r15, rsi
	mov rbx, rdi
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13cc50:
	cmp r14d, 1
	mov rdi, rax
	mov rsi, r15
	sbb r12d, r12d
	or r12d, r14d
	mov edx, r12d
	call r13
	add r15, r12
	sub r14, r12
	jne .L13cc50
	mov dword ptr [rbx + 484], eax
.L13cc74:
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
	.size png_calculate_crc, . - png_calculate_crc
.endif

// Checks the application's libpng version against the library.
.ifndef FROM_C_png_user_version_check
	.section .text.png_user_version_check,"ax",@progbits
	.globl png_user_version_check
	.type png_user_version_check,@function
png_user_version_check:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov r14, rsi
	mov rbx, rdi
	test rsi, rsi
	je .L13cd02
	xor eax, eax
	lea rcx, [rip + a1643]
	xor edx, edx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L13ccc0:
	movzx esi, byte ptr [r14 + rax]
	cmp sil, byte ptr [rax + rcx]
	je .L13ccd2
	or byte ptr [rbx + 202], 2
.L13ccd2:
	xor edi, edi
	cmp sil, 46
	sete dil
	add edx, edi
	cmp edx, 1
	ja .L13ccf1
	cmp rax, 6
	je .L13ccf1
	inc rax
	test sil, sil
	jne .L13ccc0
.L13ccf1:
	test byte ptr [rbx + 202], 2
	mov r15d, 1
	jne .L13cd09
	jmp .L13cd75
.L13cd02:
	or byte ptr [rbx + 202], 2
.L13cd09:
	lea r13, [rip + png_safecat]
	lea r12, [rbp - 176]
	lea rcx, [rip + aApplicationBui]
	mov esi, 128
	xor edx, edx
	xor r15d, r15d
	mov rdi, r12
	call r13
	mov esi, 128
	mov rdi, r12
	mov rdx, rax
	mov rcx, r14
	call r13
	lea rcx, [rip + aButRunningWith]
	mov esi, 128
	mov rdi, r12
	mov rdx, rax
	call r13
	lea rcx, [rip + a1643]
	mov esi, 128
	mov rdi, r12
	mov rdx, rax
	call r13
	mov rdi, rbx
	mov rsi, r12
	.byte 0x67,0xe8,0x5b,0x3d,0x00,0x00
.L13cd75:
	mov eax, r15d
	add rsp, 136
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
	.size png_user_version_check, . - png_user_version_check
.endif

// Creates the main PNG structure.
.ifndef FROM_C_png_create_png_struct
	.section .text.png_create_png_struct,"ax",@progbits
	.globl png_create_png_struct
	.type png_create_png_struct,@function
png_create_png_struct:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1272
	lea r14, [rbp - 1216]
	mov r13, rdx
	mov rbx, rsi
	mov qword ptr [rbp - 56], rdi
	mov edx, 1160
	xor esi, esi
	mov r15, r9
	mov r12, r8
	mov qword ptr [rbp - 48], rcx
	mov rdi, r14
	call qword ptr [rip + memset_ptr]
	mov rcx, qword ptr [rbp + 16]
	movabs rax, 4294967297000000
	mov rdi, r14
	mov rsi, r12
	mov rdx, r15
	mov qword ptr [rbp - 260], rax
	mov dword ptr [rbp - 252], 1000
	mov qword ptr [rbp - 248], 8000000
	.byte 0x67,0xe8,0x28,0x48,0x00,0x00
	mov rcx, qword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r13
	.byte 0x67,0xe8,0xe5,0x42,0x00,0x00
	lea r14, [rbp - 1312]
	mov rdi, r14
	call qword ptr [rip + setjmp_ptr]
	test eax, eax
	je .L13ce43
.L13ce2f:
	xor eax, eax
.L13ce31:
	add rsp, 1272
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L13ce43:
	mov rax, qword ptr [rip + longjmp_ptr]
	mov rsi, qword ptr [rbp - 56]
	lea rdi, [rbp - 1216]
	mov qword ptr [rbp - 1112], r14
	mov qword ptr [rbp - 1104], 0
	mov qword ptr [rbp - 1120], rax
	call png_user_version_check
	test eax, eax
	je .L13ce2f
	lea rdi, [rbp - 1216]
	mov esi, 1160
	.byte 0x67,0xe8,0x57,0x47,0x00,0x00
	test rax, rax
	je .L13ce2f
	lea rsi, [rip + png_zalloc]
	lea rdx, [rip + png_zfree]
	mov rbx, rax
	lea rcx, [rbp - 1120]
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	mov qword ptr [rbp - 936], rsi
	mov qword ptr [rbp - 928], rdx
	lea rsi, [rbp - 1216]
	mov edx, 1160
	mov qword ptr [rbp - 920], rbx
	vmovups xmmword ptr [rcx], xmm0
	mov qword ptr [rcx + 16], 0
	call qword ptr [rip + memcpy_ptr]
	mov rax, rbx
	jmp .L13ce31
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_create_png_struct, . - png_create_png_struct
.endif

// Allocates a cleared info structure.
.ifndef FROM_C_png_create_info_struct
	.section .text.png_create_info_struct,"ax",@progbits
	.globl png_create_info_struct
	.type png_create_info_struct,@function
png_create_info_struct:
	test rdi, rdi
	je .L13cf68
	push rbp
	mov rbp, rsp
	mov esi, 360
	.byte 0x67,0xe8,0x5c,0x45,0x00,0x00
	test rax, rax
	je .L13cf6b
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rax + 352], 0
	vmovups ymmword ptr [rax + 320], ymm0
	vmovups ymmword ptr [rax + 288], ymm0
	vmovups ymmword ptr [rax + 256], ymm0
	vmovups ymmword ptr [rax + 224], ymm0
	vmovups ymmword ptr [rax + 192], ymm0
	vmovups ymmword ptr [rax + 160], ymm0
	vmovups ymmword ptr [rax + 128], ymm0
	vmovups ymmword ptr [rax + 96], ymm0
	vmovups ymmword ptr [rax + 64], ymm0
	vmovups ymmword ptr [rax + 32], ymm0
	vmovups ymmword ptr [rax], ymm0
	pop rbp
	vzeroupper
	ret
.L13cf68:
	xor eax, eax
	ret
.L13cf6b:
	xor eax, eax
	pop rbp
	ret
	int3
	.size png_create_info_struct, . - png_create_info_struct
.endif

// Frees an info structure.
.ifndef FROM_C_png_destroy_info_struct
	.section .text.png_destroy_info_struct,"ax",@progbits
	.globl png_destroy_info_struct
	.type png_destroy_info_struct,@function
png_destroy_info_struct:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	test rdi, rdi
	je .L13d01f
	test rsi, rsi
	je .L13d01f
	mov rbx, qword ptr [rsi]
	test rbx, rbx
	je .L13d01f
	mov qword ptr [rsi], 0
	mov rsi, rbx
	mov edx, 65535
	mov ecx, 4294967295
	mov r14, rdi
	.byte 0x67,0xe8,0x7e,0x00,0x00,0x00
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbx + 352], 0
	mov rdi, r14
	mov rsi, rbx
	vmovups ymmword ptr [rbx + 320], ymm0
	vmovups ymmword ptr [rbx + 288], ymm0
	vmovups ymmword ptr [rbx + 256], ymm0
	vmovups ymmword ptr [rbx + 224], ymm0
	vmovups ymmword ptr [rbx + 192], ymm0
	vmovups ymmword ptr [rbx + 160], ymm0
	vmovups ymmword ptr [rbx + 128], ymm0
	vmovups ymmword ptr [rbx + 96], ymm0
	vmovups ymmword ptr [rbx + 64], ymm0
	vmovups ymmword ptr [rbx + 32], ymm0
	vmovups ymmword ptr [rbx], ymm0
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	jmp png_free
	nop
.L13d01f:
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
	.size png_destroy_info_struct, . - png_destroy_info_struct
.endif

// Frees selected data held by an info structure.
.ifndef FROM_C_png_free_data
	.section .text.png_free_data,"ax",@progbits
	.globl png_free_data
	.type png_free_data,@function
png_free_data:
	test rdi, rdi
	je .L13d5b2
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	test rsi, rsi
	je .L13d5a4
	mov rsi, qword ptr [rbx + 160]
	mov r13d, ecx
	mov r15d, edx
	mov r12, rdi
	mov dword ptr [rbp - 44], ecx
	test rsi, rsi
	je .L13d122
	mov eax, dword ptr [rbx + 300]
	and eax, r15d
	test eax, 16384
	je .L13d122
	cmp r13d, -1
	je .L13d0b0
	movsxd rax, r13d
	mov rdi, r12
	imul r14, rax, 56
	mov rsi, qword ptr [rsi + r14 + 8]
	.byte 0x67,0xe8,0xb2,0x42,0x00,0x00
	mov rax, qword ptr [rbx + 160]
	mov qword ptr [rax + r14 + 8], 0
	jmp .L13d122
.L13d0b0:
	cmp dword ptr [rbx + 148], 0
	jle .L13d103
	lea r13, [rip + png_free]
	mov dword ptr [rbp - 48], r15d
	mov r14d, 8
	xor r15d, r15d
	nop dword ptr [rax]
.L13d0d0:
	mov rax, qword ptr [rbx + 160]
	mov rdi, r12
	mov rsi, qword ptr [rax + r14]
	call r13
	movsxd rax, dword ptr [rbx + 148]
	inc r15
	add r14, 56
	cmp r15, rax
	jl .L13d0d0
	mov rsi, qword ptr [rbx + 160]
	mov r15d, dword ptr [rbp - 48]
	mov r13d, dword ptr [rbp - 44]
.L13d103:
	mov rdi, r12
	.byte 0x67,0xe8,0x44,0x42,0x00,0x00
	mov qword ptr [rbx + 160], 0
	mov qword ptr [rbx + 148], 0
.L13d122:
	mov eax, dword ptr [rbx + 300]
	mov ecx, r15d
	and ecx, eax
	test ecx, 8192
	je .L13d160
	and byte ptr [rbx + 8], -17
	mov rdi, r12
	mov rsi, qword ptr [rbx + 184]
	.byte 0x67,0xe8,0x07,0x42,0x00,0x00
	mov qword ptr [rbx + 184], 0
	mov word ptr [rbx + 34], 0
	mov eax, dword ptr [rbx + 300]
.L13d160:
	mov ecx, r15d
	and ecx, eax
	test ecx, 256
	je .L13d1a4
	mov rsi, qword ptr [rbx + 336]
	lea r14, [rip + png_free]
	mov rdi, r12
	call r14
	mov rsi, qword ptr [rbx + 344]
	mov rdi, r12
	call r14
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx + 336], xmm0
	and byte ptr [rbx + 9], -65
	mov eax, dword ptr [rbx + 300]
.L13d1a4:
	test r15b, al
	jns .L13d249
	mov rsi, qword ptr [rbx + 264]
	lea r13, [rip + png_free]
	mov rdi, r12
	call r13
	mov rsi, qword ptr [rbx + 280]
	mov rdi, r12
	call r13
	mov qword ptr [rbx + 264], 0
	mov qword ptr [rbx + 280], 0
	mov rsi, qword ptr [rbx + 288]
	test rsi, rsi
	je .L13d23b
	cmp byte ptr [rbx + 297], 0
	je .L13d227
	xor r14d, r14d
	.byte 0x0f,0x1f,0x40,0x00
.L13d200:
	mov rax, qword ptr [rbx + 288]
	mov rdi, r12
	mov rsi, qword ptr [rax + 8*r14]
	call r13
	movzx eax, byte ptr [rbx + 297]
	inc r14
	cmp r14, rax
	jb .L13d200
	mov rsi, qword ptr [rbx + 288]
.L13d227:
	mov rdi, r12
	.byte 0x67,0xe8,0x20,0x41,0x00,0x00
	mov qword ptr [rbx + 288], 0
.L13d23b:
	and byte ptr [rbx + 9], -5
	mov r13d, dword ptr [rbp - 44]
	mov eax, dword ptr [rbx + 300]
.L13d249:
	and eax, r15d
	test al, 16
	je .L13d281
	mov rsi, qword ptr [rbx + 128]
	lea r14, [rip + png_free]
	mov rdi, r12
	call r14
	mov rsi, qword ptr [rbx + 136]
	mov rdi, r12
	call r14
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx + 128], xmm0
	and byte ptr [rbx + 9], -17
.L13d281:
	mov rsi, qword ptr [rbx + 320]
	test rsi, rsi
	je .L13d387
	mov eax, dword ptr [rbx + 300]
	and eax, r15d
	test al, 32
	je .L13d387
	cmp r13d, -1
	je .L13d2f9
	movsxd r14, r13d
	mov r13d, r15d
	lea r15, [rip + png_free]
	mov rdi, r12
	shl r14, 5
	mov rsi, qword ptr [rsi + r14]
	call r15
	mov rax, qword ptr [rbx + 320]
	mov rdi, r12
	mov rsi, qword ptr [rax + r14 + 16]
	call r15
	mov rax, qword ptr [rbx + 320]
	mov r15d, r13d
	mov r13d, dword ptr [rbp - 44]
	mov qword ptr [rax + r14], 0
	mov qword ptr [rax + r14 + 16], 0
	jmp .L13d387
.L13d2f9:
	cmp dword ptr [rbx + 328], 0
	jle .L13d365
	mov dword ptr [rbp - 48], r15d
	lea r15, [rip + png_free]
	xor r13d, r13d
	xor r14d, r14d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13d320:
	mov rax, qword ptr [rbx + 320]
	mov rdi, r12
	mov rsi, qword ptr [rax + r13]
	call r15
	mov rax, qword ptr [rbx + 320]
	mov rdi, r12
	mov rsi, qword ptr [rax + r13 + 16]
	call r15
	movsxd rax, dword ptr [rbx + 328]
	inc r14
	add r13, 32
	cmp r14, rax
	jl .L13d320
	mov rsi, qword ptr [rbx + 320]
	mov r15d, dword ptr [rbp - 48]
	mov r13d, dword ptr [rbp - 44]
.L13d365:
	mov rdi, r12
	.byte 0x67,0xe8,0xe2,0x3f,0x00,0x00
	mov qword ptr [rbx + 320], 0
	mov dword ptr [rbx + 328], 0
	and byte ptr [rbx + 9], -33
.L13d387:
	mov rsi, qword ptr [rbx + 304]
	test rsi, rsi
	je .L13d451
	mov eax, dword ptr [rbx + 300]
	and eax, r15d
	test eax, 512
	je .L13d451
	cmp r13d, -1
	je .L13d3d8
	movsxd r14, r13d
	mov rdi, r12
	shl r14, 5
	mov rsi, qword ptr [rsi + r14 + 8]
	.byte 0x67,0xe8,0x8a,0x3f,0x00,0x00
	mov rax, qword ptr [rbx + 304]
	mov qword ptr [rax + r14 + 8], 0
	jmp .L13d451
.L13d3d8:
	cmp dword ptr [rbx + 312], 0
	jle .L13d433
	lea r13, [rip + png_free]
	mov dword ptr [rbp - 48], r15d
	mov r14d, 8
	xor r15d, r15d
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13d400:
	mov rax, qword ptr [rbx + 304]
	mov rdi, r12
	mov rsi, qword ptr [rax + r14]
	call r13
	movsxd rax, dword ptr [rbx + 312]
	inc r15
	add r14, 32
	cmp r15, rax
	jl .L13d400
	mov rsi, qword ptr [rbx + 304]
	mov r15d, dword ptr [rbp - 48]
	mov r13d, dword ptr [rbp - 44]
.L13d433:
	mov rdi, r12
	.byte 0x67,0xe8,0x14,0x3f,0x00,0x00
	mov qword ptr [rbx + 304], 0
	mov dword ptr [rbx + 312], 0
.L13d451:
	mov eax, dword ptr [rbx + 300]
	test r15w, ax
	jns .L13d4a7
	mov rsi, qword ptr [rbx + 248]
	test rsi, rsi
	je .L13d47d
	mov rdi, r12
	.byte 0x67,0xe8,0xde,0x3e,0x00,0x00
	mov qword ptr [rbx + 248], 0
.L13d47d:
	mov rsi, qword ptr [rbx + 240]
	test rsi, rsi
	je .L13d49d
	mov rdi, r12
	.byte 0x67,0xe8,0xbe,0x3e,0x00,0x00
	mov qword ptr [rbx + 240], 0
.L13d49d:
	and byte ptr [rbx + 10], -2
	mov eax, dword ptr [rbx + 300]
.L13d4a7:
	mov ecx, r15d
	and ecx, eax
	test cl, 8
	je .L13d4d6
	mov rsi, qword ptr [rbx + 256]
	mov rdi, r12
	.byte 0x67,0xe8,0x8f,0x3e,0x00,0x00
	mov qword ptr [rbx + 256], 0
	and byte ptr [rbx + 8], -65
	mov eax, dword ptr [rbx + 300]
.L13d4d6:
	mov ecx, r15d
	and ecx, eax
	test ecx, 4096
	je .L13d508
	mov rsi, qword ptr [rbx + 24]
	mov rdi, r12
	.byte 0x67,0xe8,0x60,0x3e,0x00,0x00
	mov qword ptr [rbx + 24], 0
	and byte ptr [rbx + 8], -9
	mov word ptr [rbx + 32], 0
	mov eax, dword ptr [rbx + 300]
.L13d508:
	mov ecx, r15d
	and ecx, eax
	test cl, 64
	je .L13d588
	mov rsi, qword ptr [rbx + 352]
	test rsi, rsi
	je .L13d584
	cmp dword ptr [rbx + 4], 0
	je .L13d56a
	mov r13d, r15d
	lea r15, [rip + png_free]
	xor r14d, r14d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13d540:
	mov rax, qword ptr [rbx + 352]
	mov rdi, r12
	mov rsi, qword ptr [rax + 8*r14]
	call r15
	mov eax, dword ptr [rbx + 4]
	inc r14
	cmp r14, rax
	jb .L13d540
	mov r15d, r13d
	mov rsi, qword ptr [rbx + 352]
	mov r13d, dword ptr [rbp - 44]
.L13d56a:
	mov rdi, r12
	.byte 0x67,0xe8,0xdd,0x3d,0x00,0x00
	mov qword ptr [rbx + 352], 0
	mov eax, dword ptr [rbx + 300]
.L13d584:
	and byte ptr [rbx + 9], 127
.L13d588:
	mov ecx, r15d
	and ecx, 4294950367
	cmp r13d, -1
	cmove ecx, r15d
	andn eax, ecx, eax
	mov dword ptr [rbx + 300], eax
.L13d5a4:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L13d5b2:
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
	.size png_free_data, . - png_free_data
.endif

// Looks up how a chunk name is to be kept.
.ifndef FROM_C_png_chunk_unknown_handling
	.section .text.png_chunk_unknown_handling,"ax",@progbits
	.globl png_chunk_unknown_handling
	.type png_chunk_unknown_handling,@function
png_chunk_unknown_handling:
	xor eax, eax
	movbe dword ptr [rsp - 5], esi
	test rdi, rdi
	je .L13d5fe
	mov edx, dword ptr [rdi + 860]
	test edx, edx
	je .L13d5fe
	mov rcx, qword ptr [rdi + 864]
	mov esi, dword ptr [rsp - 5]
	lea edx, [rdx + 4*rdx]
	add rdx, rcx
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13d5f0:
	cmp esi, dword ptr [rdx - 5]
	je .L13d5ff
	add rdx, -5
	cmp rdx, rcx
	ja .L13d5f0
.L13d5fe:
	ret
.L13d5ff:
	movzx eax, byte ptr [rdx - 1]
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
	.size png_chunk_unknown_handling, . - png_chunk_unknown_handling
.endif

// Sets the error text for a zlib return code.
.ifndef FROM_C_png_zstream_error
	.section .text.png_zstream_error,"ax",@progbits
	.globl png_zstream_error
	.type png_zstream_error,@function
png_zstream_error:
	cmp qword ptr [rdi + 264], 0
	je .L13d61b
	ret
.L13d61b:
	add esi, 7
	cmp esi, 9
	ja .L13d63b
	mov eax, esi
	lea rcx, [rip + png_data_3499410]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	mov qword ptr [rdi + 264], rax
	ret
.L13d63b:
	lea rax, [rip + aUnexpectedZlib]
	mov qword ptr [rdi + 264], rax
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_zstream_error, . - png_zstream_error
.endif

// Validates and stores the gamma value.
.ifndef FROM_C_png_colorspace_set_gamma
	.section .text.png_colorspace_set_gamma,"ax",@progbits
	.globl png_colorspace_set_gamma
	.type png_colorspace_set_gamma,@function
png_colorspace_set_gamma:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edx
	lea eax, [rbx - 625000001]
	cmp eax, 3669967310
	ja .L13d677
	movzx r14d, word ptr [rsi + 74]
	lea rax, [rip + aGammaValueOutO]
	jmp .L13d694
.L13d677:
	test byte ptr [rdi + 197], -128
	movzx r14d, word ptr [rsi + 74]
	je .L13d6b8
	mov eax, r14d
	and eax, 8
	je .L13d6b8
	lea rax, [rip + aDuplicate]
.L13d694:
	or r14d, 32768
	mov edx, 1
	mov word ptr [rsi + 74], r14w
	mov rsi, rax
.L13d6a8:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_report
	nop
.L13d6b8:
	test r14w, r14w
	js .L13d73d
	test r14b, 1
	je .L13d732
	mov eax, dword ptr [rsi]
	test eax, eax
	je .L13d714
	vcvtsi2sd xmm0, xmm0, eax
	vmulsd xmm0, xmm0, qword ptr [rip + long_aeea40]
	vcvtsi2sd xmm1, xmm1, ebx
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L13d714
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L13d714
	vcvttsd2si eax, xmm0
	add eax, 4294872296
	cmp eax, 10001
	jb .L13d732
.L13d714:
	test r14b, 32
	jne .L13d748
	lea rax, [rip + aGammaValueDoes]
	mov r15, rsi
	xor edx, edx
	mov rsi, rax
	.byte 0x67,0xe8,0x81,0x38,0x00,0x00
	mov rsi, r15
.L13d732:
	or r14d, 9
	mov dword ptr [rsi], ebx
	mov word ptr [rsi + 74], r14w
.L13d73d:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L13d748:
	lea rsi, [rip + aGammaValueDoes_0]
	mov edx, 2
	jmp .L13d6a8
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_colorspace_set_gamma, . - png_colorspace_set_gamma
.endif

// Copies the colour space data into the info structure.
.ifndef FROM_C_png_colorspace_sync_info
	.section .text.png_colorspace_sync_info,"ax",@progbits
	.globl png_colorspace_sync_info
	.type png_colorspace_sync_info,@function
png_colorspace_sync_info:
	test rsi, rsi
	je .L13d84b
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	vmovups ymm0, ymmword ptr [rdi + 1080]
	vmovups ymm2, ymmword ptr [rdi + 1124]
	vmovups ymm1, ymmword ptr [rdi + 1112]
	vmovups ymmword ptr [rsi + 96], ymm2
	vmovups ymmword ptr [rsi + 84], ymm1
	vmovups ymmword ptr [rsi + 52], ymm0
	movzx eax, word ptr [rsi + 126]
	mov r14d, dword ptr [rsi + 8]
	test ax, ax
	js .L13d7d1
	mov ecx, eax
	mov edx, eax
	and r14d, 4294965243
	shl ecx, 4
	and edx, 2
	and ecx, 2048
	lea ecx, [rcx + 2*rdx]
	or ecx, r14d
	test al, 1
	jne .L13d837
	and ecx, -2
	jmp .L13d83a
.L13d7d1:
	and r14d, 4294961146
	mov dword ptr [rsi + 8], r14d
	mov r15d, dword ptr [rsi + 300]
	test r15b, 16
	je .L13d82a
	mov rax, qword ptr [rsi + 128]
	lea r13, [rip + png_free]
	mov r12, rsi
	mov rbx, rdi
	mov rsi, rax
	vzeroupper
	call r13
	mov rsi, qword ptr [r12 + 136]
	mov rdi, rbx
	call r13
	mov rsi, r12
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [r12 + 128], xmm0
	mov dword ptr [r12 + 8], r14d
.L13d82a:
	and r15d, -17
	mov dword ptr [rsi + 300], r15d
	jmp .L13d83d
.L13d837:
	or ecx, 1
.L13d83a:
	mov dword ptr [rsi + 8], ecx
.L13d83d:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L13d84b:
	vzeroupper
	ret
	int3
	.size png_colorspace_sync_info, . - png_colorspace_sync_info
.endif

// Validates and stores chromaticity values.
.ifndef FROM_C_png_colorspace_set_chromaticities
	.section .text.png_colorspace_set_chromaticities,"ax",@progbits
	.globl png_colorspace_set_chromaticities
	.type png_colorspace_set_chromaticities,@function
png_colorspace_set_chromaticities:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rsi
	mov r14, rdi
	lea rdi, [rbp - 76]
	mov rsi, rdx
	mov r12d, ecx
	mov r15, rdx
	call png_colorspace_check_xy
	cmp eax, 1
	je .L13d91e
	test eax, eax
	jne .L13d95f
	movzx r13d, word ptr [rbx + 74]
	xor eax, eax
	test r13w, r13w
	js .L13d934
	cmp r12d, 1
	jg .L13d8cb
	mov eax, r13d
	and eax, 2
	je .L13d8cb
	lea rsi, [rbx + 4]
	mov rdi, r15
	mov edx, 100
	call png_colorspace_endpoints_match
	test eax, eax
	je .L13d943
	test r12d, r12d
	je .L13d958
.L13d8cb:
	vmovups ymm0, ymmword ptr [r15]
	vmovups ymm1, ymmword ptr [rbp - 76]
	mov eax, dword ptr [rbp - 44]
	lea rsi, [rip + png_block_3498b10]
	mov rdi, r15
	mov edx, 1000
	vmovups ymmword ptr [rbx + 4], ymm0
	vmovups ymmword ptr [rbx + 36], ymm1
	mov dword ptr [rbx + 68], eax
	vzeroupper
	call png_colorspace_endpoints_match
	mov ecx, r13d
	or r13d, 66
	and ecx, 32701
	or ecx, 2
	test eax, eax
	mov eax, 2
	cmove r13d, ecx
	mov word ptr [rbx + 74], r13w
	jmp .L13d934
.L13d91e:
	or byte ptr [rbx + 75], -128
	lea rsi, [rip + aInvalidChromat]
.L13d929:
	mov rdi, r14
	.byte 0x67,0xe8,0xae,0x32,0x00,0x00
	xor eax, eax
.L13d934:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L13d943:
	or r13d, 32768
	lea rsi, [rip + aInconsistentCh]
	mov word ptr [rbx + 74], r13w
	jmp .L13d929
.L13d958:
	mov eax, 1
	jmp .L13d934
.L13d95f:
	or byte ptr [rbx + 75], -128
	lea rsi, [rip + aInternalErrorC]
	mov rdi, r14
	.byte 0x67,0xe8,0x2d,0x2f,0x00,0x00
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
	.size png_colorspace_set_chromaticities, . - png_colorspace_set_chromaticities
.endif

// Converts chromaticities to XYZ and back to check them.
.ifndef FROM_C_png_colorspace_check_xy
	.section .text.png_colorspace_check_xy,"ax",@progbits
	.globl png_colorspace_check_xy
	.type png_colorspace_check_xy,@function
png_colorspace_check_xy:
	mov ecx, dword ptr [rsi]
	cmp ecx, 100000
	jbe .L13d990
.L13d98a:
	mov eax, 1
	ret
.L13d990:
	mov r10d, dword ptr [rsi + 4]
	test r10d, r10d
	js .L13d98a
	mov eax, 100000
	sub eax, ecx
	cmp r10d, eax
	jg .L13d98a
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r14d, dword ptr [rsi + 8]
	cmp r14d, 100000
	jbe .L13d9d7
.L13d9c3:
	mov eax, 1
.L13d9c8:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L13d9d7:
	mov r13d, dword ptr [rsi + 12]
	test r13d, r13d
	js .L13d9c3
	mov eax, 100000
	sub eax, r14d
	cmp r13d, eax
	jg .L13d9c3
	mov r8d, dword ptr [rsi + 16]
	cmp r8d, 100000
	ja .L13d9c3
	mov r9d, dword ptr [rsi + 20]
	test r9d, r9d
	js .L13d9c3
	mov eax, 100000
	sub eax, r8d
	cmp r9d, eax
	jg .L13d9c3
	mov ebx, dword ptr [rsi + 24]
	cmp ebx, 100000
	ja .L13d9c3
	mov edx, dword ptr [rsi + 28]
	cmp edx, 5
	jl .L13d9c3
	mov eax, 100000
	sub eax, ebx
	cmp edx, eax
	jg .L13d9c3
	mov r15d, r10d
	mov r11d, r14d
	mov eax, 0
	mov dword ptr [rbp - 44], 0
	sub r15d, r9d
	sub r11d, r8d
	je .L13da9a
	cmp r10d, r9d
	je .L13da9a
	vcvtsi2sd xmm0, xmm0, r11d
	mov eax, 2
	vcvtsi2sd xmm1, xmm1, r15d
	vmulsd xmm0, xmm0, xmm1
	vdivsd xmm0, xmm0, qword ptr [rip + png_long_aeead8]
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L13d9c8
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L13d9c8
	vcvttsd2si eax, xmm0
.L13da9a:
	mov r12d, r13d
	mov dword ptr [rbp - 60], r15d
	mov r15d, ecx
	mov dword ptr [rbp - 48], eax
	sub r12d, r9d
	sub r15d, r8d
	je .L13db04
	cmp r13d, r9d
	je .L13db04
	vcvtsi2sd xmm0, xmm2, r12d
	mov eax, 2
	vcvtsi2sd xmm1, xmm2, r15d
	vmulsd xmm0, xmm1, xmm0
	vdivsd xmm0, xmm0, qword ptr [rip + png_long_aeead8]
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L13d9c8
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L13d9c8
	vcvttsd2si eax, xmm0
	mov dword ptr [rbp - 44], eax
.L13db04:
	mov eax, edx
	mov dword ptr [rbp - 56], r15d
	mov r15d, 0
	mov dword ptr [rbp - 52], 0
	sub eax, r9d
	cmp r14d, r8d
	je .L13db76
	cmp edx, r9d
	je .L13db76
	vcvtsi2sd xmm0, xmm2, r11d
	mov r11d, eax
	vcvtsi2sd xmm1, xmm2, eax
	mov eax, 2
	vmulsd xmm0, xmm0, xmm1
	vdivsd xmm0, xmm0, qword ptr [rip + png_long_aeead8]
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L13d9c8
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L13d9c8
	vcvttsd2si r15d, xmm0
	mov eax, r11d
.L13db76:
	mov r11d, ebx
	sub r11d, r8d
	cmp r13d, r9d
	je .L13dbdc
	cmp ebx, r8d
	je .L13dbdc
	vcvtsi2sd xmm0, xmm2, r12d
	mov r14d, eax
	mov eax, 2
	vcvtsi2sd xmm1, xmm2, r11d
	vmulsd xmm0, xmm0, xmm1
	vdivsd xmm0, xmm0, qword ptr [rip + png_long_aeead8]
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L13d9c8
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L13d9c8
	vcvttsd2si eax, xmm0
	mov dword ptr [rbp - 52], eax
	mov eax, r14d
.L13dbdc:
	sub r15d, dword ptr [rbp - 52]
	je .L13d9c3
	xor r13d, r13d
	mov r14d, dword ptr [rbp - 48]
	sub r14d, dword ptr [rbp - 44]
	je .L13dc3b
	vcvtsi2sd xmm0, xmm2, edx
	vcvtsi2sd xmm1, xmm2, r14d
	vmulsd xmm0, xmm0, xmm1
	vcvtsi2sd xmm1, xmm2, r15d
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L13d9c3
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L13d9c3
	vcvttsd2si r13d, xmm0
.L13dc3b:
	cmp r13d, edx
	jle .L13d9c3
	xor r12d, r12d
	mov r15d, 0
	cmp r10d, r9d
	je .L13dcaa
	cmp ebx, r8d
	je .L13dcaa
	vcvtsi2sd xmm0, xmm2, dword ptr [rbp - 60]
	mov r10d, eax
	mov eax, 2
	vcvtsi2sd xmm1, xmm2, r11d
	vmulsd xmm0, xmm0, xmm1
	vdivsd xmm0, xmm0, qword ptr [rip + png_long_aeead8]
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L13d9c8
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L13d9c8
	vcvttsd2si r15d, xmm0
	mov eax, r10d
.L13dcaa:
	cmp ecx, r8d
	je .L13dd00
	cmp edx, r9d
	je .L13dd00
	vcvtsi2sd xmm0, xmm2, dword ptr [rbp - 56]
	vcvtsi2sd xmm1, xmm2, eax
	mov eax, 2
	vmulsd xmm0, xmm0, xmm1
	vdivsd xmm0, xmm0, qword ptr [rip + png_long_aeead8]
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L13d9c8
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L13d9c8
	vcvttsd2si r12d, xmm0
.L13dd00:
	sub r15d, r12d
	je .L13d9c3
	mov rbx, rsi
	xor esi, esi
	mov eax, dword ptr [rbp - 48]
	cmp eax, dword ptr [rbp - 44]
	je .L13dd5e
	vcvtsi2sd xmm0, xmm2, edx
	vcvtsi2sd xmm1, xmm2, r14d
	vmulsd xmm0, xmm0, xmm1
	vcvtsi2sd xmm1, xmm2, r15d
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L13d9c3
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L13d9c3
	vcvttsd2si esi, xmm0
.L13dd5e:
	cmp esi, edx
	jle .L13d9c3
	vmovsd xmm1, qword ptr [rip + png_long_aee9e8]
	vcvtsi2sd xmm0, xmm2, edx
	xor edx, edx
	.byte 0xc5,0xfb,0x12,0x15,0x6c,0x0c,0x9b,0x00
	.byte 0xc5,0xfb,0x12,0x25,0x2c,0x11,0x9b,0x00
	vdivsd xmm0, xmm1, xmm0
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm1, xmm0, xmm0, 9
	vucomisd xmm1, qword ptr [rip + long_aeeeb0]
	vmovsd xmm0, qword ptr [rip + long_aeeac0]
	vcvttsd2si eax, xmm1
	cmovb eax, edx
	vucomisd xmm0, xmm1
	vmovd xmm1, r13d
	vpinsrd xmm1, xmm1, esi, 1
	cmovb eax, edx
	vcvtdq2pd xmm1, xmm1
	vdivpd xmm2, xmm2, xmm1
	vaddpd xmm2, xmm2, xmmword ptr [rip + block_ab6740]
	vroundpd xmm2, xmm2, 9
	vcmplepd xmm3, xmm2, xmmword ptr [rip + png_block_ab67c0]
	vcmplepd xmm4, xmm4, xmm2
	vcvttpd2dq xmm2, xmm2
	vandpd xmm3, xmm3, xmm4
	vshufps xmm3, xmm3, xmm3, 232
	vandpd xmm2, xmm3, xmm2
	vshufps xmm3, xmm2, xmm2, 85
	vpaddd xmm2, xmm2, xmm3
	vmovd esi, xmm2
	sub eax, esi
	test eax, eax
	jle .L13d9c3
	test ecx, ecx
	je .L13de49
	vcvtsi2sd xmm2, xmm5, ecx
	vmulsd xmm2, xmm2, qword ptr [rip + long_aeea40]
	vdivsd xmm2, xmm2, xmm1
	vaddsd xmm2, xmm2, qword ptr [rip + long_aee9c0]
	vroundsd xmm2, xmm2, xmm2, 9
	vucomisd xmm0, xmm2
	jb .L13d9c3
	vucomisd xmm2, qword ptr [rip + long_aeeeb0]
	jb .L13d9c3
	vcvttsd2si edx, xmm2
.L13de49:
	mov dword ptr [rdi], edx
	xor ecx, ecx
	mov esi, 0
	mov edx, dword ptr [rbx + 4]
	test edx, edx
	je .L13de93
	vcvtsi2sd xmm2, xmm5, edx
	vmulsd xmm2, xmm2, qword ptr [rip + long_aeea40]
	vdivsd xmm2, xmm2, xmm1
	vaddsd xmm2, xmm2, qword ptr [rip + long_aee9c0]
	vroundsd xmm2, xmm2, xmm2, 9
	vucomisd xmm0, xmm2
	jb .L13d9c3
	vucomisd xmm2, qword ptr [rip + long_aeeeb0]
	jb .L13d9c3
	vcvttsd2si esi, xmm2
.L13de93:
	mov dword ptr [rdi + 4], esi
	mov rsi, rbx
	mov edx, dword ptr [rbx + 4]
	add edx, dword ptr [rbx]
	cmp edx, 100000
	je .L13dee7
	mov ecx, 100000
	sub ecx, edx
	vcvtsi2sd xmm2, xmm5, ecx
	vmulsd xmm2, xmm2, qword ptr [rip + long_aeea40]
	vdivsd xmm2, xmm2, xmm1
	vaddsd xmm2, xmm2, qword ptr [rip + long_aee9c0]
	vroundsd xmm2, xmm2, xmm2, 9
	vucomisd xmm0, xmm2
	jb .L13d9c3
	vucomisd xmm2, qword ptr [rip + long_aeeeb0]
	jb .L13d9c3
	vcvttsd2si ecx, xmm2
.L13dee7:
	mov dword ptr [rdi + 8], ecx
	xor ecx, ecx
	vshufpd xmm1, xmm1, xmm1, 1
	mov esi, 0
	mov edx, dword ptr [rbx + 8]
	test edx, edx
	je .L13df37
	vcvtsi2sd xmm2, xmm5, edx
	vmulsd xmm2, xmm2, qword ptr [rip + long_aeea40]
	vdivsd xmm2, xmm2, xmm1
	vaddsd xmm2, xmm2, qword ptr [rip + long_aee9c0]
	vroundsd xmm2, xmm2, xmm2, 9
	vucomisd xmm0, xmm2
	jb .L13d9c3
	vucomisd xmm2, qword ptr [rip + long_aeeeb0]
	jb .L13d9c3
	vcvttsd2si esi, xmm2
.L13df37:
	mov dword ptr [rdi + 12], esi
	mov edx, dword ptr [rbx + 12]
	test edx, edx
	je .L13df7b
	vcvtsi2sd xmm2, xmm5, edx
	vmulsd xmm2, xmm2, qword ptr [rip + long_aeea40]
	vdivsd xmm2, xmm2, xmm1
	vaddsd xmm2, xmm2, qword ptr [rip + long_aee9c0]
	vroundsd xmm2, xmm2, xmm2, 9
	vucomisd xmm0, xmm2
	jb .L13d9c3
	vucomisd xmm2, qword ptr [rip + long_aeeeb0]
	jb .L13d9c3
	vcvttsd2si ecx, xmm2
.L13df7b:
	mov dword ptr [rdi + 16], ecx
	mov rcx, rbx
	mov esi, 0
	mov edx, dword ptr [rbx + 12]
	add edx, dword ptr [rbx + 8]
	xor ecx, ecx
	cmp edx, 100000
	je .L13dfd7
	mov esi, 100000
	sub esi, edx
	vcvtsi2sd xmm2, xmm5, esi
	vmulsd xmm2, xmm2, qword ptr [rip + long_aeea40]
	vdivsd xmm1, xmm2, xmm1
	vaddsd xmm1, xmm1, qword ptr [rip + long_aee9c0]
	vroundsd xmm1, xmm1, xmm1, 9
	vucomisd xmm0, xmm1
	jb .L13d9c3
	vucomisd xmm1, qword ptr [rip + long_aeeeb0]
	jb .L13d9c3
	vcvttsd2si esi, xmm1
.L13dfd7:
	mov dword ptr [rdi + 20], esi
	mov edx, dword ptr [rbx + 16]
	test edx, edx
	je .L13e01f
	vcvtsi2sd xmm1, xmm5, edx
	vcvtsi2sd xmm2, xmm5, eax
	vmulsd xmm1, xmm2, xmm1
	vdivsd xmm1, xmm1, qword ptr [rip + long_aeea40]
	vaddsd xmm1, xmm1, qword ptr [rip + long_aee9c0]
	vroundsd xmm1, xmm1, xmm1, 9
	vucomisd xmm0, xmm1
	jb .L13d9c3
	vucomisd xmm1, qword ptr [rip + long_aeeeb0]
	jb .L13d9c3
	vcvttsd2si ecx, xmm1
.L13e01f:
	mov dword ptr [rdi + 24], ecx
	xor ecx, ecx
	mov esi, 0
	mov edx, dword ptr [rbx + 20]
	test edx, edx
	je .L13e06e
	vcvtsi2sd xmm1, xmm5, edx
	vcvtsi2sd xmm2, xmm5, eax
	vmulsd xmm1, xmm2, xmm1
	vdivsd xmm1, xmm1, qword ptr [rip + long_aeea40]
	vaddsd xmm1, xmm1, qword ptr [rip + long_aee9c0]
	vroundsd xmm1, xmm1, xmm1, 9
	vucomisd xmm0, xmm1
	jb .L13d9c3
	vucomisd xmm1, qword ptr [rip + long_aeeeb0]
	jb .L13d9c3
	vcvttsd2si esi, xmm1
.L13e06e:
	mov dword ptr [rdi + 28], esi
	mov rsi, rbx
	mov edx, dword ptr [rbx + 20]
	add edx, dword ptr [rbx + 16]
	cmp edx, 100000
	je .L13e0c7
	mov ecx, 100000
	vcvtsi2sd xmm2, xmm5, eax
	sub ecx, edx
	vcvtsi2sd xmm1, xmm5, ecx
	vmulsd xmm1, xmm2, xmm1
	vdivsd xmm1, xmm1, qword ptr [rip + long_aeea40]
	vaddsd xmm1, xmm1, qword ptr [rip + long_aee9c0]
	vroundsd xmm1, xmm1, xmm1, 9
	vucomisd xmm0, xmm1
	jb .L13d9c3
	vucomisd xmm1, qword ptr [rip + long_aeeeb0]
	jb .L13d9c3
	vcvttsd2si ecx, xmm1
.L13e0c7:
	mov rsi, rdi
	mov dword ptr [rdi + 32], ecx
	lea rdi, [rbp - 92]
	call png_xy_from_XYZ
	mov ecx, eax
	mov eax, 1
	test ecx, ecx
	jne .L13d9c8
	mov rdi, rbx
	lea rsi, [rbp - 92]
	mov edx, 5
	call png_colorspace_endpoints_match
	xor eax, 1
	jmp .L13d9c8
	int3
	int3
	.size png_colorspace_check_xy, . - png_colorspace_check_xy
.endif

// Applies the sRGB rendering intent.
.ifndef FROM_C_png_colorspace_set_sRGB
	.section .text.png_colorspace_set_sRGB,"ax",@progbits
	.globl png_colorspace_set_sRGB
	.type png_colorspace_set_sRGB,@function
png_colorspace_set_sRGB:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	movzx r14d, word ptr [rsi + 74]
	xor ebx, ebx
	test r14w, r14w
	js .L13e292
	cmp edx, 4
	jb .L13e13c
	movsxd rcx, edx
	lea rdx, [rip + aSrgb]
	lea r8, [rip + aInvalidSrgbRen]
	call png_icc_profile_error
	jmp .L13e292
.L13e13c:
	test r14b, 4
	je .L13e14a
	movzx eax, word ptr [rsi + 72]
	cmp eax, edx
	jne .L13e16d
.L13e14a:
	movzx eax, r14w
	test al, 32
	jne .L13e15b
	test al, 2
	jne .L13e187
	mov r15, rsi
	jmp .L13e1d2
.L13e15b:
	lea rsi, [rip + aDuplicateSrgbI]
	.byte 0x67,0xe8,0x78,0x2a,0x00,0x00
	jmp .L13e292
.L13e16d:
	mov ecx, edx
	lea rdx, [rip + aSrgb]
	lea r8, [rip + aInconsistentRe]
	call png_icc_profile_error
	jmp .L13e292
.L13e187:
	lea rax, [rip + png_block_3498b10]
	mov r15, rsi
	mov rbx, rdi
	mov r12d, edx
	add rsi, 4
	mov edx, 100
	mov rdi, rax
	call png_colorspace_endpoints_match
	mov rdi, rbx
	mov edx, r12d
	test eax, eax
	jne .L13e1d2
	lea rsi, [rip + aChrmChunkDoesN]
	mov rdi, rbx
	mov edx, 2
	.byte 0x67,0xe8,0xe9,0x2d,0x00,0x00
	movzx r14d, word ptr [r15 + 74]
	mov rdi, rbx
	mov edx, r12d
.L13e1d2:
	test r14b, 1
	jne .L13e1dd
	mov rax, r15
	jmp .L13e256
.L13e1dd:
	mov ecx, dword ptr [r15]
	mov rax, r15
	test ecx, ecx
	je .L13e233
	vcvtsi2sd xmm0, xmm0, ecx
	vmulsd xmm0, xmm0, qword ptr [rip + long_aeea40]
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vdivsd xmm0, xmm0, qword ptr [rip + png_long_aee3f0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L13e233
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L13e233
	vcvttsd2si ecx, xmm0
	add ecx, 4294872296
	cmp ecx, 10001
	jb .L13e256
.L13e233:
	mov r14d, edx
	lea rsi, [rip + aGammaValueDoes_0]
	mov edx, 2
	mov rbx, rax
	.byte 0x67,0xe8,0x65,0x2d,0x00,0x00
	mov edx, r14d
	movzx r14d, word ptr [rbx + 74]
	mov rax, rbx
.L13e256:
	vmovups ymm0, ymmword ptr [rip + png_block_3498b10]
	vmovups ymm1, ymmword ptr [rip + png_block_3498aec]
	mov ebx, 1
	or r14d, 231
	mov word ptr [rax + 72], dx
	vmovups ymmword ptr [rax + 4], ymm0
	vmovups ymmword ptr [rax + 36], ymm1
	mov dword ptr [rax + 68], 95053
	mov dword ptr [rax], 45455
	mov word ptr [rax + 74], r14w
.L13e292:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size png_colorspace_set_sRGB, . - png_colorspace_set_sRGB
.endif

// Reports a problem in an ICC profile.
.ifndef FROM_C_png_icc_profile_error
	.section .text.png_icc_profile_error,"ax",@progbits
	.globl png_icc_profile_error
	.type png_icc_profile_error,@function
png_icc_profile_error:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	mov r12, rcx
	mov r13, rdx
	mov r14, rsi
	mov qword ptr [rbp - 48], r8
	mov qword ptr [rbp - 56], rdi
	test rsi, rsi
	je .L13e2cf
	or byte ptr [r14 + 75], -128
.L13e2cf:
	lea r15, [rip + png_safecat]
	lea rbx, [rbp - 288]
	lea rcx, [rip + aProfile]
	mov esi, 196
	xor edx, edx
	mov rdi, rbx
	call r15
	lea rsi, [rax + 79]
	mov rdi, rbx
	mov rdx, rax
	mov rcx, r13
	call r15
	lea rcx, [rip + png_text_aadd38]
	mov esi, 196
	mov rdi, rbx
	mov rdx, rax
	call r15
	mov r13, rax
	mov rax, r12
	shr rax, 24
	cmp rax, 32
	je .L13e342
	lea rcx, [rax - 48]
	cmp rcx, 10
	jb .L13e342
	and rax, -33
	add rax, -65
	cmp rax, 25
	ja .L13e3c5
.L13e342:
	mov rax, r12
	shr rax, 16
	mov ecx, eax
	and ecx, 223
	add rcx, -65
	cmp rcx, 26
	jb .L13e36d
	movzx eax, al
	cmp eax, 32
	je .L13e36d
	add rax, -48
	cmp rax, 9
	ja .L13e3c5
.L13e36d:
	mov rax, r12
	shr rax, 8
	mov ecx, eax
	and ecx, 223
	add rcx, -65
	cmp rcx, 26
	jb .L13e398
	movzx eax, al
	cmp eax, 32
	je .L13e398
	add rax, -48
	cmp rax, 9
	ja .L13e3c5
.L13e398:
	mov eax, r12d
	and eax, 223
	add rax, -65
	cmp rax, 26
	jb .L13e441
	movzx eax, r12b
	cmp eax, 32
	je .L13e441
	add rax, -48
	cmp rax, 9
	jbe .L13e441
.L13e3c5:
	lea rsi, [rbp - 56]
	lea rdi, [rbp - 80]
	mov edx, 3
	mov rcx, r12
	.byte 0x67,0xe8,0x95,0x25,0x00,0x00
	mov esi, 196
	mov rdi, rbx
	mov rdx, r13
	mov rcx, rax
	call r15
	lea rcx, [rip + png_text_a7fdde]
	mov esi, 196
	mov rdi, rbx
	mov rdx, rax
	call r15
	mov rdx, rax
.L13e404:
	mov rcx, qword ptr [rbp - 48]
	mov esi, 196
	mov rdi, rbx
	.byte 0x67,0xe8,0x0a,0x25,0x00,0x00
	mov rdi, qword ptr [rbp - 56]
	cmp r14, 1
	mov edx, 2
	mov rsi, rbx
	sbb edx, 0
	.byte 0x67,0xe8,0x81,0x2b,0x00,0x00
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L13e441:
	mov ecx, r12d
	mov byte ptr [rbp + r13 - 288], 39
	shr ecx, 24
	lea eax, [rcx - 32]
	cmp eax, 95
	mov eax, 63
	cmovae ecx, eax
	mov byte ptr [rbp + r13 - 287], cl
	mov ecx, r12d
	shr ecx, 16
	movzx edx, cl
	add edx, -32
	cmp edx, 95
	cmovae ecx, eax
	mov byte ptr [rbp + r13 - 286], cl
	mov ecx, r12d
	shr ecx, 8
	movzx edx, cl
	add edx, -32
	cmp edx, 95
	movzx edx, r12b
	cmovae ecx, eax
	add edx, -32
	cmp edx, 95
	mov rdx, r13
	mov byte ptr [rbp + r13 - 285], cl
	cmovb eax, r12d
	add rdx, 8
	mov byte ptr [rbp + r13 - 284], al
	mov word ptr [rbp + r13 - 283], 14887
	mov byte ptr [rbp + r13 - 281], 32
	jmp .L13e404
	.size png_icc_profile_error, . - png_icc_profile_error
.endif

// Compares two sets of chromaticities within a tolerance.
.ifndef FROM_C_png_colorspace_endpoints_match
	.section .text.png_colorspace_endpoints_match,"ax",@progbits
	.globl png_colorspace_endpoints_match
	.type png_colorspace_endpoints_match,@function
png_colorspace_endpoints_match:
	mov r8d, dword ptr [rsi + 24]
	mov ecx, dword ptr [rdi + 24]
	xor eax, eax
	mov r9d, r8d
	sub r9d, edx
	cmp ecx, r9d
	jl .L13e5bb
	add r8d, edx
	cmp ecx, r8d
	jg .L13e5bb
	mov r8d, dword ptr [rsi + 28]
	mov ecx, dword ptr [rdi + 28]
	mov r9d, r8d
	sub r9d, edx
	cmp ecx, r9d
	jl .L13e5bb
	add r8d, edx
	cmp ecx, r8d
	jg .L13e5bb
	mov r8d, dword ptr [rsi]
	mov ecx, dword ptr [rdi]
	mov r9d, r8d
	sub r9d, edx
	cmp ecx, r9d
	jl .L13e5bb
	add r8d, edx
	cmp ecx, r8d
	jg .L13e5bb
	mov r8d, dword ptr [rsi + 4]
	mov ecx, dword ptr [rdi + 4]
	mov r9d, r8d
	sub r9d, edx
	cmp ecx, r9d
	jl .L13e5bb
	add r8d, edx
	cmp ecx, r8d
	jg .L13e5bb
	mov r8d, dword ptr [rsi + 8]
	mov ecx, dword ptr [rdi + 8]
	mov r9d, r8d
	sub r9d, edx
	cmp ecx, r9d
	jl .L13e5bb
	add r8d, edx
	cmp ecx, r8d
	jg .L13e5bb
	mov r8d, dword ptr [rsi + 12]
	mov ecx, dword ptr [rdi + 12]
	mov r9d, r8d
	sub r9d, edx
	cmp ecx, r9d
	jl .L13e5bb
	add r8d, edx
	cmp ecx, r8d
	jg .L13e5bb
	mov r8d, dword ptr [rsi + 16]
	mov ecx, dword ptr [rdi + 16]
	mov r9d, r8d
	sub r9d, edx
	cmp ecx, r9d
	jl .L13e5bb
	add r8d, edx
	cmp ecx, r8d
	jg .L13e5bb
	mov ecx, dword ptr [rsi + 20]
	mov eax, dword ptr [rdi + 20]
	mov esi, ecx
	sub esi, edx
	cmp eax, esi
	setge sil
	add ecx, edx
	cmp eax, ecx
	setle al
	and al, sil
	movzx eax, al
.L13e5bb:
	ret
	int3
	int3
	int3
	int3
	.size png_colorspace_endpoints_match, . - png_colorspace_endpoints_match
.endif

// Checks an ICC profile's length.
.ifndef FROM_C_png_icc_check_length
	.section .text.png_icc_check_length,"ax",@progbits
	.globl png_icc_check_length
	.type png_icc_check_length,@function
png_icc_check_length:
	push rbp
	mov rbp, rsp
	cmp ecx, 131
	ja .L13e5d7
	mov ecx, ecx
	lea r8, [rip + aTooShort]
	jmp .L13e5f6
.L13e5d7:
	mov r8, qword ptr [rdi + 968]
	mov eax, 1
	test r8, r8
	je .L13e5fd
	mov ecx, ecx
	cmp r8, rcx
	jae .L13e5fd
	lea r8, [rip + aExceedsApplica]
.L13e5f6:
	call png_icc_profile_error
	xor eax, eax
.L13e5fd:
	pop rbp
	ret
	int3
	.size png_icc_check_length, . - png_icc_check_length
.endif

// Checks an ICC profile's header.
.ifndef FROM_C_png_icc_check_header
	.section .text.png_icc_check_header,"ax",@progbits
	.globl png_icc_check_header
	.type png_icc_check_header,@function
png_icc_check_header:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movbe eax, dword ptr [r8]
	cmp eax, ecx
	jne .L13e62e
	test cl, 3
	je .L13e639
	cmp byte ptr [r8 + 8], 4
	jb .L13e639
	mov ecx, ecx
	lea r8, [rip + aInvalidLength]
	jmp .L13e663
.L13e62e:
	mov ecx, eax
	lea r8, [rip + aLengthDoesNotM]
	jmp .L13e663
.L13e639:
	movbe eax, dword ptr [r8 + 128]
	cmp eax, 357913930
	ja .L13e65a
	lea r10d, [rax + 2*rax]
	lea r10d, [4*r10 + 132]
	cmp r10d, ecx
	jbe .L13e679
.L13e65a:
	mov ecx, eax
	lea r8, [rip + aTagCountTooLar]
.L13e663:
	call png_icc_profile_error
	xor eax, eax
.L13e66a:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L13e679:
	movbe eax, dword ptr [r8 + 64]
	cmp eax, 65535
	jb .L13e691
	mov ecx, eax
	lea r8, [rip + aInvalidRenderi]
	jmp .L13e663
.L13e691:
	cmp eax, 4
	jb .L13e6c7
	lea r10, [rip + aIntentOutsideD]
	mov r15, rsi
	mov r12, r8
	mov ecx, eax
	xor esi, esi
	mov rbx, rdi
	mov r14, rdx
	mov r13d, r9d
	mov r8, r10
	call png_icc_profile_error
	mov r9d, r13d
	mov r8, r12
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r14
.L13e6c7:
	movbe eax, dword ptr [r8 + 36]
	cmp eax, 1633907568
	jne .L13e74e
	movabs rax, 1103118073856
	mov ecx, dword ptr [r8 + 76]
	xor rax, qword ptr [r8 + 68]
	xor rcx, 768802816
	or rcx, rax
	je .L13e723
	lea rax, [rip + aPcsIlluminantI]
	mov r15, rsi
	mov r12, r8
	xor esi, esi
	xor ecx, ecx
	mov rbx, rdi
	mov r14, rdx
	mov r13d, r9d
	mov r8, rax
	call png_icc_profile_error
	mov r9d, r13d
	mov r8, r12
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r14
.L13e723:
	movbe eax, dword ptr [r8 + 16]
	cmp eax, 1196573017
	je .L13e75c
	cmp eax, 1380401696
	jne .L13e78a
	test r9b, 2
	jne .L13e762
	lea r8, [rip + aRgbColorSpaceN]
	mov ecx, 1380401696
	jmp .L13e663
.L13e74e:
	mov ecx, eax
	lea r8, [rip + aInvalidSignatu]
	jmp .L13e663
.L13e75c:
	test r9b, 2
	jne .L13e798
.L13e762:
	movbe eax, dword ptr [r8 + 12]
	cmp eax, 1852662635
	jle .L13e7a9
	cmp eax, 1935896177
	jg .L13e7c4
	cmp eax, 1852662636
	je .L13e7ee
	cmp eax, 1886549106
	je .L13e81c
	jmp .L13e7d2
.L13e78a:
	mov ecx, eax
	lea r8, [rip + aInvalidIccProf]
	jmp .L13e663
.L13e798:
	lea r8, [rip + aGrayColorSpace]
	mov ecx, 1196573017
	jmp .L13e663
.L13e7a9:
	cmp eax, 1633842036
	je .L13e7dd
	cmp eax, 1818848875
	je .L13e84d
	cmp eax, 1835955314
	je .L13e81c
	jmp .L13e7d2
.L13e7c4:
	cmp eax, 1935896178
	je .L13e81c
	cmp eax, 1936744803
	je .L13e81c
.L13e7d2:
	mov ecx, eax
	lea rax, [rip + aUnrecognizedIc]
	jmp .L13e7fa
.L13e7dd:
	lea r8, [rip + aInvalidEmbedde]
	mov ecx, 1633842036
	jmp .L13e663
.L13e7ee:
	lea rax, [rip + aUnexpectedName]
	mov ecx, 1852662636
.L13e7fa:
	mov r15, rsi
	mov r12, r8
	xor esi, esi
	mov r8, rax
	mov rbx, rdi
	mov r14, rdx
	call png_icc_profile_error
	mov r8, r12
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r14
.L13e81c:
	movbe ecx, dword ptr [r8 + 20]
	mov eax, 1
	cmp ecx, 1281450528
	je .L13e66a
	cmp ecx, 1482250784
	je .L13e66a
	mov ecx, ecx
	lea r8, [rip + aUnexpectedIccP]
	jmp .L13e663
.L13e84d:
	lea r8, [rip + aUnexpectedDevi]
	mov ecx, 1818848875
	jmp .L13e663
	int3
	int3
	.size png_icc_check_header, . - png_icc_check_header
.endif

// Checks an ICC profile's tag table.
.ifndef FROM_C_png_icc_check_tag_table
	.section .text.png_icc_check_tag_table,"ax",@progbits
	.globl png_icc_check_tag_table
	.type png_icc_check_tag_table,@function
png_icc_check_tag_table:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movbe r14d, dword ptr [r8 + 128]
	mov eax, 1
	test r14d, r14d
	je .L13e921
	mov r13, r8
	mov r15d, ecx
	mov rbx, rdx
	mov r12, rdi
	mov qword ptr [rbp - 48], rsi
	add r13, 132
	jmp .L13e8a9
	.byte 0x66,0x90
.L13e8a0:
	add r13, 12
	dec r14d
	je .L13e91c
.L13e8a9:
	movzx ecx, byte ptr [r13 + 4]
	movzx edx, byte ptr [r13 + 5]
	movzx esi, byte ptr [r13 + 6]
	movbe eax, dword ptr [r13]
	shl ecx, 24
	shl edx, 16
	shl esi, 8
	or edx, ecx
	movzx ecx, byte ptr [r13 + 7]
	or esi, edx
	mov edx, r15d
	or esi, ecx
	sub edx, esi
	jb .L13e900
	movbe esi, dword ptr [r13 + 8]
	cmp esi, edx
	ja .L13e900
	test cl, 3
	je .L13e8a0
	mov ecx, eax
	mov rdi, r12
	xor esi, esi
	mov rdx, rbx
	lea r8, [rip + aIccProfileTagS]
	call png_icc_profile_error
	jmp .L13e8a0
.L13e900:
	mov rsi, qword ptr [rbp - 48]
	mov ecx, eax
	lea r8, [rip + aIccProfileTagO]
	mov rdi, r12
	mov rdx, rbx
	call png_icc_profile_error
	xor eax, eax
	jmp .L13e921
.L13e91c:
	mov eax, 1
.L13e921:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size png_icc_check_tag_table, . - png_icc_check_tag_table
.endif

// Recognises known sRGB profiles.
.ifndef FROM_C_png_icc_set_sRGB
	.section .text.png_icc_set_sRGB,"ax",@progbits
	.globl png_icc_set_sRGB
	.type png_icc_set_sRGB,@function
png_icc_set_sRGB:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, dword ptr [rdi + 800]
	not eax
	test al, 48
	jne .L13e95c
.L13e94d:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L13e95c:
	movbe eax, dword ptr [rdx + 84]
	xor r12d, r12d
	mov r8d, 65536
	lea r13, [rip + png_data_3499330]
	xor ebx, ebx
	jmp .L13e98d
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13e980:
	inc r12
	add r13, 32
	cmp r12, 7
	je .L13e94d
.L13e98d:
	cmp eax, dword ptr [r13 + 12]
	jne .L13e980
	movbe r9d, dword ptr [rdx + 88]
	cmp r9d, dword ptr [r13 + 16]
	jne .L13e980
	movbe r9d, dword ptr [rdx + 92]
	cmp r9d, dword ptr [r13 + 20]
	jne .L13e980
	movbe r9d, dword ptr [rdx + 96]
	cmp r9d, dword ptr [r13 + 24]
	jne .L13e980
	test ebx, ebx
	je .L13e9c3
	cmp ebx, dword ptr [r13 + 8]
	jne .L13e980
	jmp .L13e9d3
.L13e9c3:
	movbe ebx, dword ptr [rdx]
	movbe r8d, dword ptr [rdx + 64]
	cmp ebx, dword ptr [r13 + 8]
	jne .L13e980
.L13e9d3:
	movzx r9d, word ptr [r13 + 30]
	cmp r8d, r9d
	jne .L13e980
	mov qword ptr [rbp - 56], rdx
	test rcx, rcx
	jne .L13ea10
	mov r15, rdi
	mov r14, rsi
	xor edi, edi
	xor esi, esi
	xor edx, edx
	.byte 0x67,0xe8,0x48,0x49,0x01,0x00
	mov rsi, qword ptr [rbp - 56]
	mov rdi, rax
	mov edx, ebx
	.byte 0x67,0xe8,0x39,0x49,0x01,0x00
	mov rsi, r14
	mov rdi, r15
	mov rcx, rax
.L13ea10:
	mov eax, dword ptr [r13]
	cmp rcx, rax
	jne .L13ea6a
	lea r14, [rip + crc32]
	mov r15, rdi
	mov qword ptr [rbp - 48], rsi
	xor edi, edi
	xor esi, esi
	xor edx, edx
	call r14
	mov rsi, qword ptr [rbp - 56]
	mov rdi, rax
	mov edx, ebx
	call r14
	mov rsi, qword ptr [rbp - 48]
	mov ecx, dword ptr [r13 + 4]
	mov rdi, r15
	cmp rax, rcx
	jne .L13ea6a
	cmp r12d, 5
	jae .L13ea87
	add r12, -4
	cmp r12, 2
	ja .L13eaa3
	lea rsi, [rip + aOutOfDateSrgbP]
	mov rdi, r15
	xor edx, edx
	jmp .L13ea96
.L13ea6a:
	lea rsi, [rip + aNotRecognizing]
	xor edx, edx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_report
	nop
.L13ea87:
	lea rsi, [rip + aKnownIncorrect]
	mov rdi, r15
	mov edx, 2
.L13ea96:
	.byte 0x67,0xe8,0x14,0x25,0x00,0x00
	mov rsi, qword ptr [rbp - 48]
	mov rdi, r15
.L13eaa3:
	mov rax, qword ptr [rbp - 56]
	movbe edx, dword ptr [rax + 64]
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_colorspace_set_sRGB
	int3
	.size png_icc_set_sRGB, . - png_icc_set_sRGB
.endif

// Derives the gray conversion weights from the colour space.
.ifndef FROM_C_png_colorspace_set_rgb_coefficients
	.section .text.png_colorspace_set_rgb_coefficients,"ax",@progbits
	.globl png_colorspace_set_rgb_coefficients
	.type png_colorspace_set_rgb_coefficients,@function
png_colorspace_set_rgb_coefficients:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rdi + 873], 0
	je .L13eacf
.L13eacd:
	pop rbp
	ret
.L13eacf:
	test byte ptr [rdi + 1154], 2
	je .L13eacd
	mov ecx, dword ptr [rdi + 1120]
	test ecx, ecx
	js .L13ecc2
	mov r8d, dword ptr [rdi + 1132]
	mov edx, dword ptr [rdi + 1144]
	lea esi, [r8 + rcx]
	add esi, edx
	test esi, esi
	jle .L13ecc2
	test ecx, ecx
	je .L13eb5f
	vcvtsi2sd xmm0, xmm0, ecx
	vmulsd xmm0, xmm0, qword ptr [rip + long_aee858]
	vmovsd xmm2, qword ptr [rip + long_aeeac0]
	vcvtsi2sd xmm1, xmm1, esi
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + long_aeeeb0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vcmplepd xmm1, xmm1, xmm0
	vcmplepd xmm2, xmm0, xmm2
	vcvttsd2si eax, xmm0
	vandpd xmm1, xmm2, xmm1
	vmovd r9d, xmm1
	test r9b, 1
	cmove eax, ecx
	test r8d, r8d
	jns .L13eb6d
	jmp .L13ecc2
.L13eb5f:
	mov r9b, 1
	xor eax, eax
	test r8d, r8d
	js .L13ecc2
.L13eb6d:
	test r9b, 1
	je .L13ecc2
	test eax, eax
	js .L13ecc2
	cmp eax, 32768
	jg .L13ecc2
	test r8d, r8d
	je .L13ebea
	vcvtsi2sd xmm0, xmm3, r8d
	vmulsd xmm0, xmm0, qword ptr [rip + long_aee858]
	vmovsd xmm2, qword ptr [rip + long_aeeac0]
	vcvtsi2sd xmm1, xmm3, esi
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + long_aeeeb0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vcmplepd xmm1, xmm1, xmm0
	vcmplepd xmm2, xmm0, xmm2
	vcvttsd2si ecx, xmm0
	vandpd xmm1, xmm2, xmm1
	vmovd r9d, xmm1
	test r9b, 1
	cmove ecx, r8d
	test edx, edx
	jns .L13ebf7
	jmp .L13ecc2
.L13ebea:
	mov r9b, 1
	xor ecx, ecx
	test edx, edx
	js .L13ecc2
.L13ebf7:
	test r9b, 1
	je .L13ecc2
	test ecx, ecx
	js .L13ecc2
	cmp ecx, 32768
	jg .L13ecc2
	test edx, edx
	je .L13ec61
	vcvtsi2sd xmm0, xmm3, edx
	vmulsd xmm0, xmm0, qword ptr [rip + long_aee858]
	vcvtsi2sd xmm1, xmm3, esi
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L13ecc2
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L13ecc2
	vcvttsd2si edx, xmm0
	cmp edx, 32768
	jbe .L13ec63
	jmp .L13ecc2
.L13ec61:
	xor edx, edx
.L13ec63:
	lea r8d, [rcx + rax]
	add r8d, edx
	cmp r8d, 32769
	ja .L13ecc2
	mov esi, 4294967295
	je .L13ec88
	mov esi, 1
	cmp r8d, 32767
	ja .L13eca6
.L13ec88:
	cmp ecx, eax
	jb .L13ec96
	cmp ecx, edx
	jb .L13ec96
	add esi, ecx
	mov ecx, esi
	jmp .L13eca6
.L13ec96:
	cmp eax, ecx
	jb .L13eca4
	cmp eax, edx
	jb .L13eca4
	add esi, eax
	mov eax, esi
	jmp .L13eca6
.L13eca4:
	add edx, esi
.L13eca6:
	add edx, eax
	add edx, ecx
	cmp edx, 32768
	jne .L13ecd1
	mov word ptr [rdi + 874], ax
	mov word ptr [rdi + 876], cx
	pop rbp
	ret
.L13ecc2:
	lea rsi, [rip + aInternalErrorH]
	.byte 0x67,0xe8,0xd1,0x1b,0x00,0x00
	ud2
.L13ecd1:
	lea rsi, [rip + aInternalErrorH_0]
	.byte 0x67,0xe8,0xc2,0x1b,0x00,0x00
	ud2
	.size png_colorspace_set_rgb_coefficients, . - png_colorspace_set_rgb_coefficients
.endif

// Multiplies and divides fixed point numbers with overflow check.
.ifndef FROM_C_png_muldiv
	.section .text.png_muldiv,"ax",@progbits
	.globl png_muldiv
	.type png_muldiv,@function
png_muldiv:
	xor eax, eax
	test ecx, ecx
	je .L13ed35
	test esi, esi
	je .L13ed2e
	test edx, edx
	je .L13ed2e
	vcvtsi2sd xmm0, xmm0, esi
	xor eax, eax
	vcvtsi2sd xmm1, xmm1, edx
	vmulsd xmm0, xmm0, xmm1
	vcvtsi2sd xmm1, xmm2, ecx
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L13ed35
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L13ed35
	vcvttsd2si eax, xmm0
.L13ed2e:
	mov dword ptr [rdi], eax
	mov eax, 1
.L13ed35:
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
	.size png_muldiv, . - png_muldiv
.endif

// Validates the image header fields.
.ifndef FROM_C_png_check_IHDR
	.section .text.png_check_IHDR,"ax",@progbits
	.globl png_check_IHDR
	.type png_check_IHDR,@function
png_check_IHDR:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15d, ecx
	mov r13d, edx
	mov r14d, esi
	mov rbx, rdi
	mov dword ptr [rbp - 48], r9d
	mov dword ptr [rbp - 44], r8d
	test esi, esi
	je .L13ed87
	xor r12d, r12d
	test r14d, r14d
	js .L13ed90
	cmp dword ptr [rbx + 956], r14d
	jb .L13edaf
.L13ed77:
	test r13d, r13d
	je .L13edca
.L13ed7c:
	jns .L13ede0
	lea rsi, [rip + aInvalidImageHe]
	jmp .L13edd1
.L13ed87:
	lea rsi, [rip + aImageWidthIsZe]
	jmp .L13ed97
.L13ed90:
	lea rsi, [rip + aInvalidImageWi]
.L13ed97:
	mov rdi, rbx
	.byte 0x67,0xe8,0x30,0x1d,0x00,0x00
	mov r12d, 1
	cmp dword ptr [rbx + 956], r14d
	jae .L13ed77
.L13edaf:
	lea rsi, [rip + aImageWidthExce]
	mov rdi, rbx
	.byte 0x67,0xe8,0x11,0x1d,0x00,0x00
	mov r12d, 1
	test r13d, r13d
	jne .L13ed7c
.L13edca:
	lea rsi, [rip + aImageHeightIsZ]
.L13edd1:
	mov rdi, rbx
	.byte 0x67,0xe8,0xf6,0x1c,0x00,0x00
	mov r12d, 1
.L13ede0:
	cmp dword ptr [rbx + 960], r13d
	jae .L13edff
	lea rsi, [rip + aImageHeightExc]
	mov rdi, rbx
	.byte 0x67,0xe8,0xd7,0x1c,0x00,0x00
	mov r12d, 1
.L13edff:
	mov r13d, dword ptr [rbp - 44]
	cmp r15d, 16
	ja .L13ef1d
	mov eax, 65814
	bt eax, r15d
	jae .L13ef1d
.L13ee1c:
	mov r14d, r13d
	and r14d, -5
	cmp r13d, 6
	ja .L13ee2f
	cmp r14d, 1
	jne .L13ee45
.L13ee2f:
	lea rsi, [rip + aInvalidColorTy]
	mov rdi, rbx
	.byte 0x67,0xe8,0x91,0x1c,0x00,0x00
	mov r12d, 1
.L13ee45:
	cmp r15d, 9
	jl .L13ee51
	cmp r13d, 3
	je .L13ee69
.L13ee51:
	cmp r13d, 4
	sete al
	cmp r14d, 2
	sete cl
	cmp r15d, 7
	jg .L13ee7f
	or al, cl
	je .L13ee7f
.L13ee69:
	lea rsi, [rip + aInvalidColorTy_0]
	mov rdi, rbx
	.byte 0x67,0xe8,0x57,0x1c,0x00,0x00
	mov r12d, 1
.L13ee7f:
	cmp dword ptr [rbp - 48], 2
	mov r15d, dword ptr [rbp + 16]
	jl .L13ee9f
	lea rsi, [rip + aUnknownInterla]
	mov rdi, rbx
	.byte 0x67,0xe8,0x37,0x1c,0x00,0x00
	mov r12d, 1
.L13ee9f:
	test r15d, r15d
	je .L13eeba
	lea rsi, [rip + aUnknownCompres]
	mov rdi, rbx
	.byte 0x67,0xe8,0x1c,0x1c,0x00,0x00
	mov r12d, 1
.L13eeba:
	test byte ptr [rbx + 197], 16
	mov r15d, dword ptr [rbp + 24]
	je .L13eee0
	cmp dword ptr [rbx + 888], 0
	je .L13eee0
	lea rsi, [rip + aMngFeaturesAre]
	mov rdi, rbx
	.byte 0x67,0xe8,0xf0,0x1b,0x00,0x00
.L13eee0:
	test r15d, r15d
	je .L13ef09
	cmp r15d, 64
	jne .L13ef38
	mov eax, dword ptr [rbx + 888]
	and eax, 4
	je .L13ef38
	cmp r14d, 2
	jne .L13ef38
	mov eax, 4096
	and eax, dword ptr [rbx + 196]
	jne .L13ef38
.L13ef09:
	test r12d, r12d
	jne .L13ef61
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L13ef1d:
	lea rsi, [rip + aInvalidBitDept]
	mov rdi, rbx
	.byte 0x67,0xe8,0xa3,0x1b,0x00,0x00
	mov r12d, 1
	jmp .L13ee1c
.L13ef38:
	lea rsi, [rip + aUnknownFilterM]
	mov rdi, rbx
	.byte 0x67,0xe8,0x88,0x1b,0x00,0x00
	test byte ptr [rbx + 197], 16
	je .L13ef61
	lea rsi, [rip + aInvalidFilterM]
	mov rdi, rbx
	.byte 0x67,0xe8,0x6f,0x1b,0x00,0x00
.L13ef61:
	lea rsi, [rip + aInvalidIhdrDat]
	mov rdi, rbx
	.byte 0x67,0xe8,0x2f,0x19,0x00,0x00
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
	.size png_check_IHDR, . - png_check_IHDR
.endif

// Parses a floating point number in a text.
.ifndef FROM_C_png_check_fp_number
	.section .text.png_check_fp_number,"ax",@progbits
	.globl png_check_fp_number
	.type png_check_fp_number,@function
png_check_fp_number:
	mov eax, dword ptr [rdx]
	mov r8, qword ptr [rcx]
	cmp r8, rsi
	jae .L13f0a1
	push r14
	push rbx
	lea r9, [rip + jpt_13EFE6]
	lea r10, [rip + jpt_13F010]
	jmp .L13efcc
	mov ebx, eax
	and ebx, 384
	or ebx, 17
	test al, 16
	cmove ebx, eax
	or ebx, r11d
	or ebx, 64
	mov eax, ebx
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L13efc0:
	inc r8
	cmp rsi, r8
	je .L13f09b
.L13efcc:
	movzx r11d, byte ptr [rdi + r8]
	add r11d, -43
	cmp r11d, 58
	ja .L13f09e
	movsxd r11, dword ptr [r9 + 4*r11]
	add r11, r9
	jmp r11
	mov r11d, 264
.L13efef:
	mov ebx, eax
	mov r14d, r11d
	and ebx, 3
	and r14d, 60
	lea ebx, [r14 + rbx - 4]
	cmp ebx, 29
	ja .L13f09e
	movsxd rbx, dword ptr [r10 + 4*rbx]
	add rbx, r10
	jmp rbx
	test al, 8
	je .L13f09e
	and eax, 448
	or eax, 2
	jmp .L13efc0
	mov r11d, 32
	jmp .L13efef
	test al, 16
	jne .L13f09e
	test al, 8
	jne .L13f054
	and eax, 448
	or eax, r11d
	or eax, 1
	jmp .L13efc0
	test al, 60
	jne .L13f09e
	or eax, 4
	jmp .L13efc0
	test al, 60
	jne .L13f09e
.L13f054:
	or eax, r11d
	jmp .L13efc0
	or eax, r11d
	or eax, 64
	jmp .L13efc0
	or eax, 72
	jmp .L13efc0
	mov r11d, 8
	jmp .L13efef
	mov r11d, 4
	jmp .L13efef
	mov r11d, 16
	jmp .L13efef
	mov r11d, 132
	jmp .L13efef
.L13f09b:
	mov r8, rsi
.L13f09e:
	pop rbx
	pop r14
.L13f0a1:
	mov dword ptr [rdx], eax
	mov edx, 259
	mov qword ptr [rcx], r8
	bextr eax, eax, edx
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
	.size png_check_fp_number, . - png_check_fp_number
.endif

// Checks that a whole string is a number.
.ifndef FROM_C_png_check_fp_string
	.section .text.png_check_fp_string,"ax",@progbits
	.globl png_check_fp_string
	.type png_check_fp_string,@function
png_check_fp_string:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	lea rdx, [rbp - 20]
	lea rcx, [rbp - 32]
	mov r14, rsi
	mov rbx, rdi
	mov dword ptr [rbp - 20], 0
	mov qword ptr [rbp - 32], 0
	call png_check_fp_number
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L13f107
	mov rcx, qword ptr [rbp - 32]
	cmp rcx, r14
	je .L13f104
	cmp byte ptr [rbx + rcx], 0
	jne .L13f107
.L13f104:
	mov eax, dword ptr [rbp - 20]
.L13f107:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size png_check_fp_string, . - png_check_fp_string
.endif

// Returns the fixed point reciprocal.
.ifndef FROM_C_png_reciprocal
	.section .text.png_reciprocal,"ax",@progbits
	.globl png_reciprocal
	.type png_reciprocal,@function
png_reciprocal:
	vmovsd xmm1, qword ptr [rip + png_long_aee9e8]
	vcvtsi2sd xmm0, xmm0, edi
	xor ecx, ecx
	vdivsd xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	vcvttsd2si eax, xmm0
	cmovb eax, ecx
	vucomisd xmm1, xmm0
	cmovb eax, ecx
	ret
	int3
	.size png_reciprocal, . - png_reciprocal
.endif

// Tells whether a gamma value differs enough from one.
.ifndef FROM_C_png_gamma_significant
	.section .text.png_gamma_significant,"ax",@progbits
	.globl png_gamma_significant
	.type png_gamma_significant,@function
png_gamma_significant:
	add edi, 4294862295
	xor eax, eax
	cmp edi, 4294957295
	setb al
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
	.size png_gamma_significant, . - png_gamma_significant
.endif

// Returns the reciprocal of a product of two gammas.
.ifndef FROM_C_png_reciprocal2
	.section .text.png_reciprocal2,"ax",@progbits
	.globl png_reciprocal2
	.type png_reciprocal2,@function
png_reciprocal2:
	test edi, edi
	je .L13f1bb
	test esi, esi
	je .L13f1bb
	vmovsd xmm1, qword ptr [rip + png_long_aee758]
	vcvtsi2sd xmm0, xmm0, edi
	vdivsd xmm0, xmm1, xmm0
	vcvtsi2sd xmm1, xmm2, esi
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L13f1bb
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L13f1bb
	vcvttsd2si eax, xmm0
	ret
.L13f1bb:
	xor eax, eax
	ret
	int3
	int3
	.size png_reciprocal2, . - png_reciprocal2
.endif

// Applies gamma to an 8 bit value.
.ifndef FROM_C_png_gamma_8bit_correct
	.section .text.png_gamma_8bit_correct,"ax",@progbits
	.globl png_gamma_8bit_correct
	.type png_gamma_8bit_correct,@function
png_gamma_8bit_correct:
	mov eax, edi
	lea ecx, [rax - 1]
	cmp ecx, 253
	ja .L13f20b
	push rbp
	mov rbp, rsp
	vcvtsi2sd xmm0, xmm0, eax
	vdivsd xmm0, xmm0, qword ptr [rip + long_aeef68]
	vcvtsi2sd xmm1, xmm1, esi
	vmulsd xmm1, xmm1, qword ptr [rip + png_long_aeec98]
	call qword ptr [rip + pow_ptr]
	vmovsd xmm1, qword ptr [rip + long_aeef68]
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0xc0,0xf7,0x9a,0x00
	vroundsd xmm0, xmm0, xmm0, 9
	vcvttsd2si eax, xmm0
	pop rbp
.L13f20b:
	ret
	int3
	int3
	int3
	int3
	.size png_gamma_8bit_correct, . - png_gamma_8bit_correct
.endif

// Applies gamma to a 16 bit value.
.ifndef FROM_C_png_gamma_16bit_correct
	.section .text.png_gamma_16bit_correct,"ax",@progbits
	.globl png_gamma_16bit_correct
	.type png_gamma_16bit_correct,@function
png_gamma_16bit_correct:
	mov eax, edi
	lea ecx, [rax - 1]
	cmp ecx, 65533
	ja .L13f25b
	push rbp
	mov rbp, rsp
	vcvtsi2sd xmm0, xmm0, eax
	vdivsd xmm0, xmm0, qword ptr [rip + png_long_aeeec8]
	vcvtsi2sd xmm1, xmm1, esi
	vmulsd xmm1, xmm1, qword ptr [rip + png_long_aeec98]
	call qword ptr [rip + pow_ptr]
	vmovsd xmm1, qword ptr [rip + png_long_aeeec8]
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x70,0xf7,0x9a,0x00
	vroundsd xmm0, xmm0, xmm0, 9
	vcvttsd2si eax, xmm0
	pop rbp
.L13f25b:
	ret
	int3
	int3
	int3
	int3
	.size png_gamma_16bit_correct, . - png_gamma_16bit_correct
.endif

// Applies gamma at the image's bit depth.
.ifndef FROM_C_png_gamma_correct
	.section .text.png_gamma_correct,"ax",@progbits
	.globl png_gamma_correct
	.type png_gamma_correct,@function
png_gamma_correct:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rdi + 512], 8
	mov eax, esi
	lea ecx, [rax - 1]
	jne .L13f2b8
	cmp ecx, 253
	ja .L13f2b3
	vcvtsi2sd xmm0, xmm0, eax
	vdivsd xmm0, xmm0, qword ptr [rip + long_aeef68]
	vcvtsi2sd xmm1, xmm1, edx
	vmulsd xmm1, xmm1, qword ptr [rip + png_long_aeec98]
	call qword ptr [rip + pow_ptr]
	vmovsd xmm1, qword ptr [rip + long_aeef68]
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x17,0xf7,0x9a,0x00
	vroundsd xmm0, xmm0, xmm0, 9
	vcvttsd2si eax, xmm0
.L13f2b3:
	movzx eax, al
.L13f2b6:
	pop rbp
	ret
.L13f2b8:
	cmp ecx, 65533
	ja .L13f2b6
	vcvtsi2sd xmm0, xmm0, eax
	vdivsd xmm0, xmm0, qword ptr [rip + png_long_aeeec8]
	vcvtsi2sd xmm1, xmm1, edx
	vmulsd xmm1, xmm1, qword ptr [rip + png_long_aeec98]
	call qword ptr [rip + pow_ptr]
	vmovsd xmm1, qword ptr [rip + png_long_aeeec8]
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0xd1,0xf6,0x9a,0x00
	vroundsd xmm0, xmm0, xmm0, 9
	vcvttsd2si eax, xmm0
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size png_gamma_correct, . - png_gamma_correct
.endif

// Frees the gamma tables.
.ifndef FROM_C_png_destroy_gamma_table
	.section .text.png_destroy_gamma_table,"ax",@progbits
	.globl png_destroy_gamma_table
	.type png_destroy_gamma_table,@function
png_destroy_gamma_table:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rsi, qword ptr [rdi + 576]
	mov rbx, rdi
	.byte 0x67,0xe8,0x35,0x20,0x00,0x00
	mov qword ptr [rbx + 576], 0
	mov rsi, qword ptr [rbx + 584]
	test rsi, rsi
	je .L13f394
	mov eax, dword ptr [rbx + 568]
	cmp eax, -23
	je .L13f380
	mov cl, 8
	mov r14d, 1
	lea r12, [rip + png_free]
	sub cl, al
	shlx eax, r14d, ecx
	cmp eax, 2
	cmovge r14d, eax
	xor r15d, r15d
	nop dword ptr [rax]
.L13f360:
	mov rax, qword ptr [rbx + 584]
	mov rdi, rbx
	mov rsi, qword ptr [rax + 8*r15]
	call r12
	inc r15
	cmp r14, r15
	jne .L13f360
	mov rsi, qword ptr [rbx + 584]
.L13f380:
	mov rdi, rbx
	.byte 0x67,0xe8,0xc7,0x1f,0x00,0x00
	mov qword ptr [rbx + 584], 0
.L13f394:
	mov rsi, qword ptr [rbx + 592]
	lea r14, [rip + png_free]
	mov rdi, rbx
	call r14
	mov qword ptr [rbx + 592], 0
	mov rdi, rbx
	mov rsi, qword ptr [rbx + 600]
	call r14
	mov qword ptr [rbx + 600], 0
	mov rsi, qword ptr [rbx + 608]
	test rsi, rsi
	je .L13f434
	mov eax, dword ptr [rbx + 568]
	cmp eax, -23
	je .L13f420
	mov cl, 8
	mov r15d, 1
	sub cl, al
	shlx eax, r15d, ecx
	cmp eax, 2
	cmovge r15d, eax
	xor r12d, r12d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L13f400:
	mov rax, qword ptr [rbx + 608]
	mov rdi, rbx
	mov rsi, qword ptr [rax + 8*r12]
	call r14
	inc r12
	cmp r15, r12
	jne .L13f400
	mov rsi, qword ptr [rbx + 608]
.L13f420:
	mov rdi, rbx
	.byte 0x67,0xe8,0x27,0x1f,0x00,0x00
	mov qword ptr [rbx + 608], 0
.L13f434:
	mov rsi, qword ptr [rbx + 616]
	test rsi, rsi
	je .L13f4a4
	mov eax, dword ptr [rbx + 568]
	cmp eax, -23
	je .L13f490
	mov cl, 8
	mov r15d, 1
	sub cl, al
	shlx eax, r15d, ecx
	cmp eax, 2
	cmovge r15d, eax
	xor r12d, r12d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13f470:
	mov rax, qword ptr [rbx + 616]
	mov rdi, rbx
	mov rsi, qword ptr [rax + 8*r12]
	call r14
	inc r12
	cmp r15, r12
	jne .L13f470
	mov rsi, qword ptr [rbx + 616]
.L13f490:
	mov rdi, rbx
	.byte 0x67,0xe8,0xb7,0x1e,0x00,0x00
	mov qword ptr [rbx + 616], 0
.L13f4a4:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	.size png_destroy_gamma_table, . - png_destroy_gamma_table
.endif

// Builds the gamma tables.
.ifndef FROM_C_png_build_gamma_table
	.section .text.png_build_gamma_table,"ax",@progbits
	.globl png_build_gamma_table
	.type png_build_gamma_table,@function
png_build_gamma_table:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	cmp qword ptr [rdi + 576], 0
	mov r14d, esi
	mov r13, rdi
	jne .L13f4db
	cmp qword ptr [r13 + 584], 0
	je .L13f4f3
.L13f4db:
	lea rsi, [rip + aGammaTableBein]
	mov rdi, r13
	.byte 0x67,0xe8,0xe5,0x15,0x00,0x00
	mov rdi, r13
	call png_destroy_gamma_table
.L13f4f3:
	cmp r14d, 8
	jg .L13f566
	mov eax, dword ptr [r13 + 572]
	test eax, eax
	jle .L13f65a
	mov ecx, dword ptr [r13 + 1080]
	test ecx, ecx
	je .L13f656
	vmovsd xmm1, qword ptr [rip + png_long_aee758]
	vcvtsi2sd xmm0, xmm0, ecx
	vdivsd xmm0, xmm1, xmm0
	vcvtsi2sd xmm1, xmm2, eax
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L13f656
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L13f656
	vcvttsd2si ebx, xmm0
	jmp .L13f65f
.L13f566:
	test byte ptr [r13 + 511], 2
	jne .L13f57a
	movzx eax, byte ptr [r13 + 627]
	jmp .L13f59b
.L13f57a:
	mov eax, dword ptr [r13 + 624]
	movzx ecx, byte ptr [r13 + 625]
	cmp cl, al
	cmova eax, ecx
	movzx ecx, byte ptr [r13 + 626]
	cmp cl, al
	cmova eax, ecx
.L13f59b:
	mov cl, 16
	mov esi, dword ptr [r13 + 204]
	xor edx, edx
	sub cl, al
	dec al
	cmp al, 15
	movzx eax, cl
	cmovae eax, edx
	mov edx, 5
	cmp al, 6
	cmovae edx, eax
	test esi, 67109888
	cmove edx, eax
	mov eax, 8
	cmp dl, 8
	cmovb eax, edx
	movzx edx, al
	mov dword ptr [r13 + 568], edx
	mov dword ptr [rbp - 52], edx
	mov qword ptr [rbp - 64], r13
	mov eax, dword ptr [r13 + 572]
	test esi, 67109888
	je .L13f8c5
	test eax, eax
	jle .L13f9a5
	vcvtsi2sd xmm0, xmm0, dword ptr [r13 + 1080]
	vmovsd xmm1, qword ptr [rip + png_long_aeec98]
	vmulsd xmm0, xmm0, xmm1
	vcvtsi2sd xmm2, xmm2, eax
	vmulsd xmm0, xmm0, xmm2
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vcvttpd2dq xmm2, xmm0
	vcvtdq2pd xmm2, xmm2
	vmulsd xmm1, xmm2, xmm1
	vmovsd xmm2, qword ptr [rip + long_aeeeb0]
	vcmplesd xmm2, xmm2, xmm0
	vcmplesd xmm0, xmm0, qword ptr [rip + long_aeeac0]
	vandpd xmm1, xmm2, xmm1
	vandpd xmm0, xmm0, xmm1
	jmp .L13f9ad
.L13f656:
	xor ebx, ebx
	jmp .L13f65f
.L13f65a:
	mov ebx, 100000
.L13f65f:
	mov esi, 256
	mov rdi, r13
	.byte 0x67,0xe8,0x93,0x1d,0x00,0x00
	mov r14, rax
	lea ecx, [rbx - 95000]
	mov qword ptr [r13 + 576], rax
	cmp ecx, 10000
	ja .L13f852
	vmovapd ymm0, ymmword ptr [rip + block_aed120]
	vmovaps ymm1, ymmword ptr [rip + png_block_ae8500]
	vmovaps ymm2, ymmword ptr [rip + png_block_aeb160]
	vmovupd ymmword ptr [r14], ymm0
	vmovups ymmword ptr [r14 + 32], ymm1
	vmovaps ymm1, ymmword ptr [rip + png_block_aeb8a0]
	vmovups ymmword ptr [r14 + 64], ymm2
	vmovaps ymm2, ymmword ptr [rip + block_aecb40]
	vmovups ymmword ptr [r14 + 96], ymm1
	vmovaps ymm1, ymmword ptr [rip + png_block_aea920]
	vmovups ymmword ptr [r14 + 128], ymm2
	vmovapd ymm2, ymmword ptr [rip + png_block_aec360]
	vmovups ymmword ptr [r14 + 160], ymm1
	vmovapd ymm1, ymmword ptr [rip + png_block_aec8e0]
	vmovupd ymmword ptr [r14 + 192], ymm2
	vmovupd ymmword ptr [r14 + 224], ymm1
.L13f704:
	test dword ptr [r13 + 204], 6291584
	je .L13fd14
	vcvtsi2sd xmm0, xmm3, dword ptr [r13 + 1080]
	vmovsd xmm1, qword ptr [rip + png_long_aee9e8]
	xor eax, eax
	mov esi, 256
	mov rdi, r13
	vdivsd xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	vcvttsd2si ebx, xmm0
	cmovb ebx, eax
	vucomisd xmm1, xmm0
	cmovb ebx, eax
	vzeroupper
	.byte 0x67,0xe8,0x97,0x1c,0x00,0x00
	mov r14, rax
	lea ecx, [rbx - 95000]
	mov qword ptr [r13 + 600], rax
	cmp ecx, 10000
	ja .L13f932
	vmovapd ymm0, ymmword ptr [rip + block_aed120]
	vmovaps ymm1, ymmword ptr [rip + png_block_ae8500]
	vmovaps ymm2, ymmword ptr [rip + png_block_aeb160]
	vmovupd ymmword ptr [r14], ymm0
	vmovups ymmword ptr [r14 + 32], ymm1
	vmovaps ymm1, ymmword ptr [rip + png_block_aeb8a0]
	vmovups ymmword ptr [r14 + 64], ymm2
	vmovaps ymm2, ymmword ptr [rip + block_aecb40]
	vmovups ymmword ptr [r14 + 96], ymm1
	vmovaps ymm1, ymmword ptr [rip + png_block_aea920]
	vmovups ymmword ptr [r14 + 128], ymm2
	vmovapd ymm2, ymmword ptr [rip + png_block_aec360]
	vmovups ymmword ptr [r14 + 160], ymm1
	vmovapd ymm1, ymmword ptr [rip + png_block_aec8e0]
	vmovupd ymmword ptr [r14 + 192], ymm2
	vmovupd ymmword ptr [r14 + 224], ymm1
.L13f800:
	mov eax, dword ptr [r13 + 572]
	test eax, eax
	jle .L13fb12
	vmovsd xmm1, qword ptr [rip + png_long_aee9e8]
	vcvtsi2sd xmm0, xmm3, eax
	xor eax, eax
	vdivsd xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	vcvttsd2si ebx, xmm0
	cmovb ebx, eax
	vucomisd xmm1, xmm0
	cmovb ebx, eax
	jmp .L13fb19
.L13f852:
	vcvtsi2sd xmm0, xmm2, ebx
	vmulsd xmm0, xmm0, qword ptr [rip + png_long_aeec98]
	mov r15, qword ptr [rip + pow_ptr]
	xor ebx, ebx
	vmovsd qword ptr [rbp - 48], xmm0
	jmp .L13f886
	.byte 0x66,0x90
.L13f870:
	mov eax, ebx
.L13f872:
	mov byte ptr [r14 + rbx], al
	inc rbx
	cmp rbx, 256
	je .L13f704
.L13f886:
	lea eax, [rbx - 1]
	cmp eax, 253
	ja .L13f870
	vmovsd xmm1, qword ptr [rip + long_aeef68]
	vcvtsi2sd xmm0, xmm2, ebx
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rbp - 48]
	call r15
	vmovsd xmm1, qword ptr [rip + long_aeef68]
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x07,0xf1,0x9a,0x00
	vroundsd xmm0, xmm0, xmm0, 9
	vcvttsd2si eax, xmm0
	jmp .L13f872
.L13f8c5:
	lea rsi, [r13 + 584]
	test eax, eax
	jle .L13fc49
	mov ecx, dword ptr [r13 + 1080]
	test ecx, ecx
	je .L13fc45
	vmovsd xmm1, qword ptr [rip + png_long_aee758]
	vcvtsi2sd xmm0, xmm0, ecx
	vdivsd xmm0, xmm1, xmm0
	vcvtsi2sd xmm1, xmm2, eax
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L13fc45
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L13fc45
	vcvttsd2si ecx, xmm0
	jmp .L13fc4e
.L13f932:
	vcvtsi2sd xmm0, xmm3, ebx
	vmulsd xmm0, xmm0, qword ptr [rip + png_long_aeec98]
	mov r15, qword ptr [rip + pow_ptr]
	xor ebx, ebx
	vmovsd qword ptr [rbp - 48], xmm0
	jmp .L13f966
	.byte 0x66,0x90
.L13f950:
	mov eax, ebx
.L13f952:
	mov byte ptr [r14 + rbx], al
	inc rbx
	cmp rbx, 256
	je .L13f800
.L13f966:
	lea eax, [rbx - 1]
	cmp eax, 253
	ja .L13f950
	vmovsd xmm1, qword ptr [rip + long_aeef68]
	vcvtsi2sd xmm0, xmm3, ebx
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rbp - 48]
	call r15
	vmovsd xmm1, qword ptr [rip + long_aeef68]
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x27,0xf0,0x9a,0x00
	vroundsd xmm0, xmm0, xmm0, 9
	vcvttsd2si eax, xmm0
	jmp .L13f952
.L13f9a5:
	vmovsd xmm0, qword ptr [rip + long_aee840]
.L13f9ad:
	mov r12d, 8
	mov eax, 1
	mov rdi, r13
	vmovapd xmmword ptr [rbp - 80], xmm0
	sub r12d, edx
	shlx ebx, eax, r12d
	lea rsi, [8*rbx]
	.byte 0x67,0xe8,0xaa,0x19,0x00,0x00
	mov r15, rax
	xor r14d, r14d
	mov qword ptr [r13 + 584], rax
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13f9f0:
	mov esi, 512
	mov rdi, r13
	.byte 0x67,0xe8,0x02,0x1a,0x00,0x00
	mov qword ptr [r15 + 8*r14], rax
	inc r14
	cmp rbx, r14
	jne .L13f9f0
	mov ecx, dword ptr [rbp - 52]
	mov eax, 16
	xor r14d, r14d
	sub eax, ecx
	mov dword ptr [rbp - 56], eax
	mov eax, 255
	shrx r13d, eax, ecx
	xor eax, eax
	jmp .L13fa40
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13fa30:
	mov eax, dword ptr [rbp - 48]
	inc eax
	cmp eax, 255
	je .L13fad3
.L13fa40:
	mov ebx, eax
	vmovsd xmm1, qword ptr [rip + png_long_aeeec8]
	mov dword ptr [rbp - 48], eax
	shl ebx, 8
	add ebx, eax
	movzx eax, bx
	sub eax, -128
	vcvtsi2sd xmm0, xmm3, eax
	vdivsd xmm0, xmm0, xmm1
	vmovaps xmm1, xmmword ptr [rbp - 80]
	call qword ptr [rip + pow_ptr]
	vmovsd xmm1, qword ptr [rip + png_long_aeeec8]
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x44,0xef,0x9a,0x00
	vroundsd xmm0, xmm0, xmm0, 9
	vcvttsd2si eax, xmm0
	movzx ecx, ax
	mov eax, dword ptr [rbp - 56]
	shlx eax, ecx, eax
	sub eax, ecx
	mov ecx, 2147516417
	add eax, 32768
	imul rax, rcx
	shr rax, 47
	cmp r14d, eax
	ja .L13fa30
	inc eax
	.byte 0x0f,0x1f,0x40,0x00
.L13fab0:
	mov ecx, r14d
	shrx edx, r14d, r12d
	inc r14d
	and ecx, r13d
	mov rcx, qword ptr [r15 + 8*rcx]
	mov word ptr [rcx + 2*rdx], bx
	cmp eax, r14d
	jne .L13fab0
	mov r14d, eax
	jmp .L13fa30
.L13fad3:
	mov eax, 256
	shlx eax, eax, r12d
	cmp r14d, eax
	jae .L13fc56
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13faf0:
	mov ecx, r14d
	shrx edx, r14d, r12d
	inc r14d
	and ecx, r13d
	mov rcx, qword ptr [r15 + 8*rcx]
	mov word ptr [rcx + 2*rdx], 65535
	cmp eax, r14d
	jne .L13faf0
	jmp .L13fc56
.L13fb12:
	mov ebx, dword ptr [r13 + 1080]
.L13fb19:
	mov esi, 256
	mov rdi, r13
	vzeroupper
	.byte 0x67,0xe8,0xd6,0x18,0x00,0x00
	mov r14, rax
	lea ecx, [rbx - 95000]
	mov qword ptr [r13 + 592], rax
	cmp ecx, 10000
	ja .L13fbc6
	vmovapd ymm0, ymmword ptr [rip + block_aed120]
	vmovaps ymm1, ymmword ptr [rip + png_block_ae8500]
	vmovaps ymm2, ymmword ptr [rip + png_block_aeb160]
	vmovupd ymmword ptr [r14], ymm0
	vmovups ymmword ptr [r14 + 32], ymm1
	vmovaps ymm1, ymmword ptr [rip + png_block_aeb8a0]
	vmovups ymmword ptr [r14 + 64], ymm2
	vmovaps ymm2, ymmword ptr [rip + block_aecb40]
	vmovups ymmword ptr [r14 + 96], ymm1
	vmovaps ymm1, ymmword ptr [rip + png_block_aea920]
	vmovups ymmword ptr [r14 + 128], ymm2
	vmovapd ymm2, ymmword ptr [rip + png_block_aec360]
	vmovups ymmword ptr [r14 + 160], ymm1
	vmovapd ymm1, ymmword ptr [rip + png_block_aec8e0]
	vmovupd ymmword ptr [r14 + 192], ymm2
	vmovupd ymmword ptr [r14 + 224], ymm1
	jmp .L13fd14
.L13fbc6:
	vcvtsi2sd xmm0, xmm3, ebx
	vmulsd xmm0, xmm0, qword ptr [rip + png_long_aeec98]
	mov r15, qword ptr [rip + pow_ptr]
	xor ebx, ebx
	vmovsd qword ptr [rbp - 48], xmm0
	jmp .L13fc06
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13fbf0:
	mov eax, ebx
.L13fbf2:
	mov byte ptr [r14 + rbx], al
	inc rbx
	cmp rbx, 256
	je .L13fd14
.L13fc06:
	lea eax, [rbx - 1]
	cmp eax, 253
	ja .L13fbf0
	vmovsd xmm1, qword ptr [rip + long_aeef68]
	vcvtsi2sd xmm0, xmm3, ebx
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rbp - 48]
	call r15
	vmovsd xmm1, qword ptr [rip + long_aeef68]
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x87,0xed,0x9a,0x00
	vroundsd xmm0, xmm0, xmm0, 9
	vcvttsd2si eax, xmm0
	jmp .L13fbf2
.L13fc45:
	xor ecx, ecx
	jmp .L13fc4e
.L13fc49:
	mov ecx, 100000
.L13fc4e:
	mov rdi, r13
	call png_build_16bit_table
.L13fc56:
	mov r14, qword ptr [rbp - 64]
	test dword ptr [r14 + 204], 6291584
	je .L13fd14
	vcvtsi2sd xmm0, xmm3, dword ptr [r14 + 1080]
	vmovsd xmm1, qword ptr [rip + png_long_aee9e8]
	xor ebx, ebx
	mov r15d, dword ptr [rbp - 52]
	lea rsi, [r14 + 616]
	mov rdi, r14
	mov edx, r15d
	vdivsd xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	vcvttsd2si ecx, xmm0
	cmovb ecx, ebx
	vucomisd xmm1, xmm0
	cmovb ecx, ebx
	call png_build_16bit_table
	mov eax, dword ptr [r14 + 572]
	lea rsi, [r14 + 608]
	test eax, eax
	jle .L13fd26
	vmovsd xmm1, qword ptr [rip + png_long_aee9e8]
	vcvtsi2sd xmm0, xmm3, eax
	vdivsd xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	vcvttsd2si ecx, xmm0
	cmovb ecx, ebx
	vucomisd xmm1, xmm0
	cmovb ecx, ebx
	jmp .L13fd2d
.L13fd14:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L13fd26:
	mov ecx, dword ptr [r14 + 1080]
.L13fd2d:
	mov rdi, r14
	mov edx, r15d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.byte 0xe9,0x0a,0x00,0x00,0x00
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
	.size png_build_gamma_table, . - png_build_gamma_table
.endif

// Builds one 16 bit gamma table.
.ifndef FROM_C_png_build_16bit_table
	.section .text.png_build_16bit_table,"ax",@progbits
	.globl png_build_16bit_table
	.type png_build_16bit_table,@function
png_build_16bit_table:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 416
	vmovsd xmm1, qword ptr [rip + long_aee840]
	mov ebx, 8
	mov r13d, ecx
	mov r12d, edx
	mov cl, 16
	mov eax, 1
	mov qword ptr [rsp + 80], rsi
	mov qword ptr [rsp + 112], rdi
	sub ebx, edx
	sub cl, r12b
	mov edx, 4294967295
	shlx r14d, edx, ecx
	mov cl, 15
	shlx esi, eax, ebx
	not r14d
	sub cl, r12b
	mov qword ptr [rsp + 104], rsi
	lea rsi, [8*rsi]
	vcvtsi2sd xmm0, xmm0, r14d
	shlx r15d, eax, ecx
	vdivsd xmm0, xmm1, xmm0
	vmovapd xmmword ptr [rsp + 128], xmm0
	.byte 0x67,0xe8,0xae,0x15,0x00,0x00
	vcvtsi2sd xmm0, xmm2, r13d
	vmulsd xmm0, xmm0, qword ptr [rip + png_long_aeec98]
	mov rcx, qword ptr [rsp + 80]
	add r13d, 4294872296
	test r12d, r12d
	mov qword ptr [rsp + 96], rax
	mov dword ptr [rsp + 16], r13d
	mov qword ptr [rcx], rax
	sete al
	xor r13d, r13d
	vmovsd qword ptr [rsp + 8], xmm0
	vmovd xmm0, ebx
	vpbroadcastd ymm9, xmm0
	vbroadcastsd ymm0, qword ptr [rsp + 128]
	vmovdqa ymmword ptr [rsp + 160], ymm9
	vmovaps ymmword ptr [rsp + 352], ymm0
	vmovd xmm0, eax
	vpbroadcastb xmm1, xmm0
	vmovd xmm0, r15d
	mov r15, qword ptr [rip + pow_ptr]
	vmovdqa xmmword ptr [rsp + 208], xmm1
	vpbroadcastd ymm0, xmm0
	vmovdqa ymmword ptr [rsp + 288], ymm0
	vpcmpeqd xmm0, xmm0, xmm0
	vpxor xmm0, xmm1, xmm0
	vpsllw xmm0, xmm0, 7
	vpmovmskb ecx, xmm0
	vpunpckhbw xmm0, xmm1, xmm1
	mov eax, ecx
	vpmovzxwd ymm0, xmm0
	mov edx, ecx
	mov ebx, ecx
	mov dword ptr [rsp + 76], ecx
	and eax, 2
	shr edx, 15
	shr bl, 7
	shr eax
	mov dword ptr [rsp + 20], edx
	mov dword ptr [rsp + 72], eax
	mov eax, ecx
	and eax, 4
	vpslld ymm0, ymm0, 31
	shr eax, 2
	vmovdqa ymmword ptr [rsp + 320], ymm0
	mov dword ptr [rsp + 68], eax
	mov eax, ecx
	and eax, 8
	shr eax, 3
	mov dword ptr [rsp + 64], eax
	mov eax, ecx
	and eax, 16
	shr eax, 4
	mov dword ptr [rsp + 60], eax
	mov eax, ecx
	and eax, 32
	shr eax, 5
	mov dword ptr [rsp + 56], eax
	mov eax, ecx
	and eax, 64
	shr eax, 6
	mov dword ptr [rsp + 52], eax
	mov eax, 264
	bextr eax, ecx, eax
	mov dword ptr [rsp + 48], eax
	mov eax, 265
	bextr eax, ecx, eax
	mov dword ptr [rsp + 44], eax
	mov eax, 266
	bextr eax, ecx, eax
	mov dword ptr [rsp + 40], eax
	mov eax, 267
	bextr eax, ecx, eax
	mov dword ptr [rsp + 36], eax
	mov eax, 268
	bextr eax, ecx, eax
	mov dword ptr [rsp + 32], eax
	mov eax, 269
	bextr eax, ecx, eax
	mov dword ptr [rsp + 28], eax
	mov eax, 270
	bextr eax, ecx, eax
	mov dword ptr [rsp + 24], eax
	jmp .L13ff53
	nop dword ptr [rax]
.L13ff40:
	mov r13, qword ptr [rsp + 120]
	inc r13
	cmp r13, qword ptr [rsp + 104]
	je .L140474
.L13ff53:
	mov rdi, qword ptr [rsp + 112]
	mov esi, 512
	vzeroupper
	.byte 0x67,0xe8,0x9a,0x14,0x00,0x00
	cmp dword ptr [rsp + 16], 10001
	mov rcx, qword ptr [rsp + 96]
	vmovd xmm0, r13d
	mov r12, rax
	mov qword ptr [rsp + 120], r13
	mov qword ptr [rcx + 8*r13], r12
	jae .L140300
	vmovdqa ymm1, ymmword ptr [rip + block_ae9080]
	vmovdqa ymm2, ymmword ptr [rip + block_ae7e60]
	vmovdqa ymm9, ymmword ptr [rsp + 160]
	vpbroadcastd ymm0, xmm0
	xor ecx, ecx
	jmp .L140017
	.byte 0x0f,0x1f,0x40,0x00
.L13ffb0:
	vpmovzxbd ymm7, qword ptr [rsp + 208]
	vpslld ymm7, ymm7, 31
	vblendvps ymm3, ymm4, ymm3, ymm7
	vmovaps ymm4, ymmword ptr [rsp + 320]
	vblendvps ymm4, ymm6, ymm5, ymm4
	vpxor xmm5, xmm5, xmm5
	vpblendw ymm3, ymm3, ymm5, 170
	vpblendw ymm4, ymm4, ymm5, 170
	vpackusdw ymm3, ymm3, ymm4
	vpbroadcastd ymm4, dword ptr [rip + int_aedddc]
	vpermq ymm3, ymm3, 216
	vmovdqu ymmword ptr [r12 + 2*rcx], ymm3
	add rcx, 16
	vpaddd ymm1, ymm1, ymm4
	vpaddd ymm2, ymm2, ymm4
	cmp rcx, 256
	je .L13ff40
.L140017:
	vpsllvd ymm3, ymm1, ymm9
	test byte ptr [rsp + 76], 1
	vpaddd ymm3, ymm3, ymm0
	vpslld ymm4, ymm3, 16
	vpsubd ymm4, ymm4, ymm3
	vpaddd ymm5, ymm4, ymmword ptr [rsp + 288]
	jne .L140100
	cmp byte ptr [rsp + 72], 0
	jne .L140118
.L140048:
	cmp byte ptr [rsp + 68], 0
	jne .L14013a
.L140053:
	cmp byte ptr [rsp + 64], 0
	je .L140071
.L14005a:
	vpextrd eax, xmm5, 3
	xor edx, edx
	div r14d
	vpinsrd xmm6, xmm4, eax, 3
	vpblendd ymm4, ymm4, ymm6, 15
.L140071:
	cmp byte ptr [rsp + 60], 0
	vextracti128 xmm5, ymm5, 1
	jne .L140170
	cmp byte ptr [rsp + 56], 0
	jne .L140193
.L14008d:
	cmp byte ptr [rsp + 52], 0
	jne .L1401b8
.L140098:
	test bl, bl
	je .L1400b6
.L14009c:
	vpextrd eax, xmm5, 3
	xor edx, edx
	div r14d
	vmovd xmm5, eax
	vpbroadcastd ymm5, xmm5
	vpblendd ymm4, ymm4, ymm5, 128
.L1400b6:
	vpsllvd ymm5, ymm2, ymm9
	cmp byte ptr [rsp + 48], 0
	vpaddd ymm5, ymm5, ymm0
	vpslld ymm6, ymm5, 16
	vpsubd ymm6, ymm6, ymm5
	vpaddd ymm7, ymm6, ymmword ptr [rsp + 288]
	je .L1401e0
	vmovd eax, xmm7
	xor edx, edx
	div r14d
	vmovd xmm6, eax
	vpblendd ymm6, ymm0, ymm6, 1
	cmp byte ptr [rsp + 44], 0
	jne .L1401e7
	jmp .L1401fe
	nop
.L140100:
	vmovd eax, xmm5
	xor edx, edx
	div r14d
	vmovd xmm4, eax
	cmp byte ptr [rsp + 72], 0
	je .L140048
.L140118:
	vpextrd eax, xmm5, 1
	xor edx, edx
	div r14d
	vpinsrd xmm6, xmm4, eax, 1
	vpblendd ymm4, ymm4, ymm6, 15
	cmp byte ptr [rsp + 68], 0
	je .L140053
.L14013a:
	vpextrd eax, xmm5, 2
	xor edx, edx
	div r14d
	vpinsrd xmm6, xmm4, eax, 2
	vpblendd ymm4, ymm4, ymm6, 15
	cmp byte ptr [rsp + 64], 0
	jne .L14005a
	jmp .L140071
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L140170:
	vmovd eax, xmm5
	xor edx, edx
	div r14d
	vmovd xmm6, eax
	vpbroadcastd ymm6, xmm6
	vpblendd ymm4, ymm4, ymm6, 16
	cmp byte ptr [rsp + 56], 0
	je .L14008d
.L140193:
	vpextrd eax, xmm5, 1
	xor edx, edx
	div r14d
	vmovd xmm6, eax
	vpbroadcastd ymm6, xmm6
	vpblendd ymm4, ymm4, ymm6, 32
	cmp byte ptr [rsp + 52], 0
	je .L140098
.L1401b8:
	vpextrd eax, xmm5, 2
	xor edx, edx
	div r14d
	vmovd xmm6, eax
	vpbroadcastd ymm6, xmm6
	vpblendd ymm4, ymm4, ymm6, 64
	test bl, bl
	jne .L14009c
	jmp .L1400b6
	nop
.L1401e0:
	cmp byte ptr [rsp + 44], 0
	je .L1401fe
.L1401e7:
	vpextrd eax, xmm7, 1
	xor edx, edx
	div r14d
	vpinsrd xmm8, xmm6, eax, 1
	vpblendd ymm6, ymm6, ymm8, 15
.L1401fe:
	cmp byte ptr [rsp + 40], 0
	jne .L140250
	cmp byte ptr [rsp + 36], 0
	je .L140223
.L14020c:
	vpextrd eax, xmm7, 3
	xor edx, edx
	div r14d
	vpinsrd xmm8, xmm6, eax, 3
	vpblendd ymm6, ymm6, ymm8, 15
.L140223:
	cmp byte ptr [rsp + 32], 0
	vextracti128 xmm7, ymm7, 1
	jne .L140270
	cmp byte ptr [rsp + 28], 0
	jne .L14028f
.L140237:
	cmp byte ptr [rsp + 24], 0
	jne .L1402b0
.L14023e:
	cmp byte ptr [rsp + 20], 0
	je .L13ffb0
	jmp .L1402d5
	.byte 0x66,0x90
.L140250:
	vpextrd eax, xmm7, 2
	xor edx, edx
	div r14d
	vpinsrd xmm8, xmm6, eax, 2
	vpblendd ymm6, ymm6, ymm8, 15
	cmp byte ptr [rsp + 36], 0
	jne .L14020c
	jmp .L140223
.L140270:
	vmovd eax, xmm7
	xor edx, edx
	div r14d
	vmovd xmm8, eax
	vpbroadcastd ymm8, xmm8
	vpblendd ymm6, ymm6, ymm8, 16
	cmp byte ptr [rsp + 28], 0
	je .L140237
.L14028f:
	vpextrd eax, xmm7, 1
	xor edx, edx
	div r14d
	vmovd xmm8, eax
	vpbroadcastd ymm8, xmm8
	vpblendd ymm6, ymm6, ymm8, 32
	cmp byte ptr [rsp + 24], 0
	je .L14023e
.L1402b0:
	vpextrd eax, xmm7, 2
	xor edx, edx
	div r14d
	vmovd xmm8, eax
	vpbroadcastd ymm8, xmm8
	vpblendd ymm6, ymm6, ymm8, 64
	cmp byte ptr [rsp + 20], 0
	je .L13ffb0
.L1402d5:
	vpextrd eax, xmm7, 3
	xor edx, edx
	div r14d
	vmovd xmm7, eax
	vpbroadcastd ymm7, xmm7
	vpblendd ymm6, ymm6, ymm7, 128
	jmp .L13ffb0
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L140300:
	vpbroadcastd xmm0, xmm0
	vmovdqa ymm9, ymmword ptr [rsp + 160]
	xor r13d, r13d
	vmovdqa xmmword ptr [rsp + 224], xmm0
	vmovaps xmm0, xmmword ptr [rip + block_ab6780]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L140330:
	vmovaps xmmword ptr [rsp + 80], xmm0
	vpbroadcastq ymm1, qword ptr [rip + png_long_aee618]
	vmovdqa xmm0, xmmword ptr [rsp + 80]
	vpsllvd xmm0, xmm0, xmm9
	vpaddd xmm0, xmm0, xmmword ptr [rsp + 224]
	vpmovzxdq ymm0, xmm0
	vpor ymm0, ymm0, ymm1
	vsubpd ymm0, ymm0, ymm1
	vmulpd ymm0, ymm0, ymmword ptr [rsp + 352]
	vmovsd xmm1, qword ptr [rsp + 8]
	vmovapd ymmword ptr [rsp + 128], ymm0
	vzeroupper
	call r15
	vmovaps xmmword ptr [rsp + 272], xmm0
	vpermilpd xmm0, xmmword ptr [rsp + 128], 1
	vmovsd xmm1, qword ptr [rsp + 8]
	call r15
	vmovapd xmmword ptr [rsp + 256], xmm0
	vmovaps ymm0, ymmword ptr [rsp + 128]
	vmovsd xmm1, qword ptr [rsp + 8]
	vextractf128 xmm0, ymm0, 1
	vmovaps xmmword ptr [rsp + 240], xmm0
	vzeroupper
	call r15
	vmovaps xmmword ptr [rsp + 128], xmm0
	vpermilpd xmm0, xmmword ptr [rsp + 240], 1
	vmovsd xmm1, qword ptr [rsp + 8]
	call r15
	vmovapd xmm1, xmmword ptr [rsp + 128]
	vbroadcastsd ymm2, qword ptr [rip + png_long_aeeec8]
	vmovdqa ymm9, ymmword ptr [rsp + 160]
	vunpcklpd xmm0, xmm1, xmm0
	vmovapd xmm1, xmmword ptr [rsp + 272]
	vunpcklpd xmm1, xmm1, xmmword ptr [rsp + 256]
	vinsertf128 ymm0, ymm1, xmm0, 1
	vbroadcastsd ymm1, qword ptr [rip + long_aee9c0]
	vfmadd213pd ymm2, ymm0, ymm1
	vmovdqa xmm1, xmmword ptr [rsp + 80]
	vroundpd ymm0, ymm2, 9
	vcvttpd2dq xmm0, ymm0
	vpackusdw xmm0, xmm0, xmm0
	vmovq qword ptr [r12 + 2*r13], xmm0
	vpbroadcastd xmm0, dword ptr [rip + int_aedb00]
	add r13, 4
	vpaddd xmm1, xmm1, xmm0
	vmovdqa xmmword ptr [rsp + 80], xmm1
	vmovdqa xmm0, xmmword ptr [rsp + 80]
	cmp r13, 256
	jne .L140330
	jmp .L13ff40
.L140474:
	lea rsp, [rbp - 40]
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
	int3
	.size png_build_16bit_table, . - png_build_16bit_table
.endif

// Releases a simplified API image.
.ifndef FROM_C_png_image_free
	.section .text.png_image_free,"ax",@progbits
	.globl png_image_free
	.type png_image_free,@function
png_image_free:
	test rdi, rdi
	je .L1404a4
	mov rsi, qword ptr [rdi]
	test rsi, rsi
	je .L1404a4
	cmp qword ptr [rsi + 16], 0
	je .L1404a5
.L1404a4:
	ret
.L1404a5:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	mov rcx, qword ptr [rsi]
	test rcx, rcx
	je .L140542
	movzx edx, byte ptr [rsi + 40]
	test dl, 2
	je .L1404f7
	mov rax, qword ptr [rcx + 160]
	and dl, -3
	mov byte ptr [rsi + 40], dl
	test rax, rax
	je .L1404f7
	mov rbx, rdi
	mov rdi, rax
	mov qword ptr [rcx + 160], 0
	mov r14, rsi
	call qword ptr [rip + fclose_ptr]
	mov rsi, r14
	mov rdi, rbx
.L1404f7:
	vmovups ymm0, ymmword ptr [rsi]
	vmovups ymm1, ymmword ptr [rsi + 16]
	lea rax, [rbp - 64]
	mov rbx, rdi
	vmovups ymmword ptr [rbp - 48], ymm1
	vmovups ymmword ptr [rbp - 64], ymm0
	mov qword ptr [rdi], rax
	mov rdi, qword ptr [rbp - 64]
	vzeroupper
	.byte 0x67,0xe8,0x2f,0x0e,0x00,0x00
	test byte ptr [rbp - 24], 1
	lea rsi, [rbp - 56]
	lea rdi, [rbp - 64]
	jne .L140539
	xor edx, edx
	.byte 0x67,0xe8,0xb9,0x19,0x00,0x00
	jmp .L14053f
.L140539:
	.byte 0x67,0xe8,0x41,0x26,0x01,0x00
.L14053f:
	mov rdi, rbx
.L140542:
	mov qword ptr [rdi], 0
	add rsp, 48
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
	.size png_image_free, . - png_image_free
.endif

// Stores an error message in the image structure.
.ifndef FROM_C_png_image_error
	.section .text.png_image_error,"ax",@progbits
	.globl png_image_error
	.type png_image_error,@function
png_image_error:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rcx, rsi
	mov rbx, rdi
	add rdi, 36
	mov esi, 64
	xor edx, edx
	.byte 0x67,0xe8,0xa3,0x03,0x00,0x00
	or byte ptr [rbx + 32], 2
	mov rdi, rbx
	call png_image_free
	xor eax, eax
	add rsp, 8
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
	int3
	int3
	.size png_image_error, . - png_image_error
.endif

// Converts XYZ endpoints to chromaticities.
.ifndef FROM_C_png_xy_from_XYZ
	.section .text.png_xy_from_XYZ,"ax",@progbits
	.globl png_xy_from_XYZ
	.type png_xy_from_XYZ,@function
png_xy_from_XYZ:
	mov r8d, dword ptr [rsi]
	mov ecx, dword ptr [rsi + 4]
	mov eax, 1
	add ecx, r8d
	add ecx, dword ptr [rsi + 8]
	je .L140896
	push rbp
	push rbx
	xor edx, edx
	mov r9d, 0
	test r8d, r8d
	je .L14060d
	vcvtsi2sd xmm0, xmm0, r8d
	vmulsd xmm0, xmm0, qword ptr [rip + long_aeea40]
	vcvtsi2sd xmm1, xmm1, ecx
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L140894
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L140894
	vcvttsd2si r9d, xmm0
.L14060d:
	mov dword ptr [rdi], r9d
	mov r8d, dword ptr [rsi + 4]
	test r8d, r8d
	je .L140660
	vcvtsi2sd xmm0, xmm2, r8d
	vmulsd xmm0, xmm0, qword ptr [rip + long_aeea40]
	vcvtsi2sd xmm1, xmm2, ecx
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L140894
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L140894
	vcvttsd2si edx, xmm0
.L140660:
	mov dword ptr [rdi + 4], edx
	mov r11d, dword ptr [rsi + 12]
	mov edx, dword ptr [rsi + 16]
	add edx, r11d
	add edx, dword ptr [rsi + 20]
	je .L140894
	mov r9d, dword ptr [rsi]
	mov r8d, dword ptr [rsi + 4]
	xor r10d, r10d
	mov ebx, 0
	test r11d, r11d
	je .L1406d1
	vcvtsi2sd xmm0, xmm2, r11d
	vmulsd xmm0, xmm0, qword ptr [rip + long_aeea40]
	vcvtsi2sd xmm1, xmm2, edx
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L140894
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L140894
	vcvttsd2si ebx, xmm0
.L1406d1:
	mov dword ptr [rdi + 8], ebx
	mov r11d, dword ptr [rsi + 16]
	test r11d, r11d
	je .L140724
	vcvtsi2sd xmm0, xmm2, r11d
	vmulsd xmm0, xmm0, qword ptr [rip + long_aeea40]
	vcvtsi2sd xmm1, xmm2, edx
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L140894
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L140894
	vcvttsd2si r10d, xmm0
.L140724:
	mov dword ptr [rdi + 12], r10d
	mov ebx, dword ptr [rsi + 24]
	mov r10d, dword ptr [rsi + 28]
	add r10d, ebx
	add r10d, dword ptr [rsi + 32]
	je .L140894
	add r9d, dword ptr [rsi + 12]
	add r8d, dword ptr [rsi + 16]
	xor r11d, r11d
	mov ebp, 0
	test ebx, ebx
	je .L140797
	vcvtsi2sd xmm0, xmm2, ebx
	vmulsd xmm0, xmm0, qword ptr [rip + long_aeea40]
	vcvtsi2sd xmm1, xmm2, r10d
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L140894
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L140894
	vcvttsd2si ebp, xmm0
.L140797:
	mov dword ptr [rdi + 16], ebp
	mov ebx, dword ptr [rsi + 28]
	test ebx, ebx
	je .L1407e8
	vcvtsi2sd xmm0, xmm2, ebx
	vmulsd xmm0, xmm0, qword ptr [rip + long_aeea40]
	vcvtsi2sd xmm1, xmm2, r10d
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L140894
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L140894
	vcvttsd2si r11d, xmm0
.L1407e8:
	add edx, ecx
	mov dword ptr [rdi + 20], r11d
	add edx, r10d
	je .L140894
	xor ecx, ecx
	add r9d, dword ptr [rsi + 24]
	mov esi, dword ptr [rsi + 28]
	mov r10d, 0
	je .L140847
	vcvtsi2sd xmm0, xmm2, r9d
	vmulsd xmm0, xmm0, qword ptr [rip + long_aeea40]
	vcvtsi2sd xmm1, xmm2, edx
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L140894
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L140894
	vcvttsd2si r10d, xmm0
.L140847:
	add r8d, esi
	mov dword ptr [rdi + 24], r10d
	je .L14088f
	vcvtsi2sd xmm0, xmm2, r8d
	vmulsd xmm0, xmm0, qword ptr [rip + long_aeea40]
	vcvtsi2sd xmm1, xmm2, edx
	vdivsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + long_aeeac0]
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	jb .L140894
	vucomisd xmm0, qword ptr [rip + long_aeeeb0]
	jb .L140894
	vcvttsd2si ecx, xmm0
.L14088f:
	xor eax, eax
	mov dword ptr [rdi + 28], ecx
.L140894:
	pop rbx
	pop rbp
.L140896:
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
	.size png_xy_from_XYZ, . - png_xy_from_XYZ
.endif

// Calls the error handler and does not return.
.ifndef FROM_C_png_error
	.section .text.png_error,"ax",@progbits
	.globl png_error
	.type png_error,@function
png_error:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	test rdi, rdi
	je .L1408c3
	mov rax, qword ptr [rdi + 120]
	test rax, rax
	je .L1408c3
	mov rbx, rdi
	mov r14, rsi
	call rax
	mov rdi, rbx
	mov rsi, r14
.L1408c3:
	call png_default_error
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_error, . - png_error
.endif

// Prints a libpng error and jumps out.
.ifndef FROM_C_png_default_error
	.section .text.png_default_error,"ax",@progbits
	.globl png_default_error
	.type png_default_error,@function
png_default_error:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, qword ptr [rip + __stderrp_ptr]
	mov rbx, rdi
	test rsi, rsi
	lea rdx, [rip + aUndefined]
	cmovne rdx, rsi
	lea rsi, [rip + aLibpngErrorS]
	xor eax, eax
	mov rdi, qword ptr [r14]
	call qword ptr [rip + fprintf_ptr]
	mov rsi, qword ptr [r14]
	mov edi, 10
	call qword ptr [rip + fputc_ptr]
	mov rdi, rbx
	mov esi, 1
	call png_longjmp
	ud2
	int3
	int3
	.size png_default_error, . - png_default_error
.endif

// Appends a string to a bounded buffer.
.ifndef FROM_C_png_safecat
	.section .text.png_safecat,"ax",@progbits
	.globl png_safecat
	.type png_safecat,@function
png_safecat:
	mov rax, rdx
	test rdi, rdi
	je .L140969
	cmp rax, rsi
	jae .L140969
	test rcx, rcx
	je .L140965
	movzx edx, byte ptr [rcx]
	test dl, dl
	je .L140965
	dec rsi
	cmp rsi, rax
	jbe .L140965
	inc rcx
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L140950:
	mov byte ptr [rdi + rax], dl
	inc rax
	movzx edx, byte ptr [rcx]
	test dl, dl
	je .L140965
	inc rcx
	cmp rax, rsi
	jb .L140950
.L140965:
	mov byte ptr [rdi + rax], 0
.L140969:
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_safecat, . - png_safecat
.endif

// Writes a number into a buffer from the end.
.ifndef FROM_C_png_format_number
	.section .text.png_format_number,"ax",@progbits
	.globl png_format_number
	.type png_format_number,@function
png_format_number:
	mov rax, rsi
	mov byte ptr [rsi - 1], 0
	dec rax
	cmp rax, rdi
	jbe .L140acf
	push rbp
	push r15
	push r14
	push rbx
	mov r8, rcx
	mov ecx, edx
	mov r14d, 1
	xor ebx, ebx
	lea r9, [rip + jpt_1409F9]
	lea r10, [rip + a0123456789abcd_1]
	movabs r11, -3689348814741910323
	xor ebp, ebp
	lea esi, [rcx - 1]
	jmp .L1409db
	mov r14d, 2
	mov edx, r8d
	shr r8, 4
	inc ebp
	and edx, 15
	movzx edx, byte ptr [rdx + r10]
	mov byte ptr [rax - 1], dl
	dec rax
.L1409d2:
	cmp rax, rdi
	jbe .L140ac9
.L1409db:
	test r8, r8
	jne .L1409e9
	cmp ebp, r14d
	jge .L140ac9
.L1409e9:
	cmp esi, 4
	ja .L140a73
	movsxd rdx, dword ptr [r9 + 4*rsi]
	add rdx, r9
	jmp rdx
	mov r14d, 2
	mov rdx, r8
	inc ebp
	mulx rdx, rdx, r11
	shr rdx, 3
	lea r15, [rdx + rdx]
	lea r15, [r15 + 4*r15]
	sub r8, r15
	movzx r8d, byte ptr [r10 + r8]
	mov byte ptr [rax - 1], r8b
	dec rax
	mov r8, rdx
	jmp .L1409d2
	mov rdx, r8
	mulx rdx, rdx, r11
	shr rdx, 3
	add rdx, rdx
	lea r14, [rdx + 4*rdx]
	mov rdx, r8
	sub rdx, r14
	test ebx, ebx
	jne .L140a4f
	xor ebx, ebx
	test rdx, rdx
	je .L140a5f
.L140a4f:
	movzx edx, byte ptr [rdx + r10]
	mov ebx, 1
	mov byte ptr [rax - 1], dl
	dec rax
.L140a5f:
	mov rdx, r8
	mov r14d, 5
	mulx r8, r8, r11
	shr r8, 3
	jmp .L140a76
.L140a73:
	xor r8d, r8d
.L140a76:
	inc ebp
	cmp ecx, 5
	jne .L1409d2
	cmp ebp, 5
	jne .L1409d2
	cmp rax, rdi
	jbe .L1409d2
	test ebx, ebx
	je .L140aa8
	mov byte ptr [rax - 1], 46
	dec rax
	mov ebp, 5
	jmp .L1409d2
.L140aa8:
	xor ebx, ebx
	mov ebp, 5
	test r8, r8
	jne .L1409d2
	mov byte ptr [rax - 1], 48
	dec rax
	xor ebx, ebx
	xor r8d, r8d
	jmp .L1409d2
.L140ac9:
	pop rbx
	pop r14
	pop r15
	pop rbp
.L140acf:
	ret
	.size png_format_number, . - png_format_number
.endif

// Reports a warning.
.ifndef FROM_C_png_warning
	.section .text.png_warning,"ax",@progbits
	.globl png_warning
	.type png_warning,@function
png_warning:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rdx, rsi
	xor eax, eax
	test rdi, rdi
	je .L140bac
	cmp byte ptr [rdx], 35
	jne .L140b90
	cmp byte ptr [rdx + 1], 32
	mov eax, 1
	je .L140b90
	cmp byte ptr [rdx + 2], 32
	mov eax, 2
	je .L140b90
	cmp byte ptr [rdx + 3], 32
	mov eax, 3
	je .L140b90
	cmp byte ptr [rdx + 4], 32
	mov eax, 4
	je .L140b90
	cmp byte ptr [rdx + 5], 32
	mov eax, 5
	je .L140b90
	cmp byte ptr [rdx + 6], 32
	mov eax, 6
	je .L140b90
	cmp byte ptr [rdx + 7], 32
	mov eax, 7
	je .L140b90
	cmp byte ptr [rdx + 8], 32
	mov eax, 8
	je .L140b90
	cmp byte ptr [rdx + 9], 32
	mov eax, 9
	je .L140b90
	cmp byte ptr [rdx + 10], 32
	mov eax, 10
	je .L140b90
	cmp byte ptr [rdx + 11], 32
	mov eax, 11
	je .L140b90
	cmp byte ptr [rdx + 12], 32
	mov eax, 12
	je .L140b90
	cmp byte ptr [rdx + 13], 32
	mov eax, 13
	je .L140b90
	xor eax, eax
	cmp byte ptr [rdx + 14], 32
	sete al
	xor eax, 15
.L140b90:
	mov rcx, qword ptr [rdi + 128]
	test rcx, rcx
	je .L140bac
	mov eax, eax
	add rdx, rax
	mov rsi, rdx
	add rsp, 8
	pop rbx
	pop rbp
	jmp rcx
.L140bac:
	mov rbx, qword ptr [rip + __stderrp_ptr]
	mov eax, eax
	lea rsi, [rip + aLibpngWarningS]
	add rdx, rax
	xor eax, eax
	mov rdi, qword ptr [rbx]
	call qword ptr [rip + fprintf_ptr]
	mov rsi, qword ptr [rbx]
	mov edi, 10
	add rsp, 8
	pop rbx
	pop rbp
	jmp qword ptr [rip + fputc_ptr]
	int3
	int3
	.size png_warning, . - png_warning
.endif

// Warns or fails depending on the error settings.
.ifndef FROM_C_png_benign_error
	.section .text.png_benign_error,"ax",@progbits
	.globl png_benign_error
	.type png_benign_error,@function
png_benign_error:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 224
	vmovq xmm0, qword ptr [rdi + 196]
	vpxor xmm1, xmm1, xmm1
	mov rdx, rsi
	vpand xmm0, xmm0, xmmword ptr [rip + png_block_ab6c20]
	vpcmpeqd xmm0, xmm0, xmm1
	vpextrb eax, xmm0, 4
	test al, 1
	jne .L140c60
	vmovd eax, xmm0
	test al, 1
	jne .L140c4d
	cmp dword ptr [rdi + 432], 0
	je .L140c4d
	lea rbx, [rbp - 240]
	mov r14, rdi
	mov rsi, rbx
	call png_format_buffer
	mov rdi, r14
	mov rsi, rbx
	call png_warning
	add rsp, 224
	pop rbx
	pop r14
	pop rbp
	ret
.L140c4d:
	mov rsi, rdx
	add rsp, 224
	pop rbx
	pop r14
	pop rbp
	jmp png_warning
.L140c60:
	vmovd eax, xmm0
	test al, 1
	jne .L140c71
	cmp dword ptr [rdi + 432], 0
	jne .L140c7b
.L140c71:
	mov rsi, rdx
	call png_error
	ud2
.L140c7b:
	mov rsi, rdx
	.byte 0x67,0xe8,0x8c,0x00,0x00,0x00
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
	.size png_benign_error, . - png_benign_error
.endif

// Warns with the chunk name in front.
.ifndef FROM_C_png_chunk_warning
	.section .text.png_chunk_warning,"ax",@progbits
	.globl png_chunk_warning
	.type png_chunk_warning,@function
png_chunk_warning:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 224
	mov rdx, rsi
	test rdi, rdi
	je .L140ccf
	lea rbx, [rbp - 240]
	mov r14, rdi
	mov rsi, rbx
	call png_format_buffer
	mov rdi, r14
	mov rsi, rbx
	call png_warning
	add rsp, 224
	pop rbx
	pop r14
	pop rbp
	ret
.L140ccf:
	mov rbx, qword ptr [rip + __stderrp_ptr]
	lea rsi, [rip + aLibpngWarningS]
	xor eax, eax
	mov rdi, qword ptr [rbx]
	call qword ptr [rip + fprintf_ptr]
	mov rsi, qword ptr [rbx]
	mov edi, 10
	add rsp, 224
	pop rbx
	pop r14
	pop rbp
	jmp qword ptr [rip + fputc_ptr]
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
	.size png_chunk_warning, . - png_chunk_warning
.endif

// Fails with the chunk name in front.
.ifndef FROM_C_png_chunk_error
	.section .text.png_chunk_error,"ax",@progbits
	.globl png_chunk_error
	.type png_chunk_error,@function
png_chunk_error:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 224
	mov rdx, rsi
	test rdi, rdi
	jne .L140d32
	xor edi, edi
	mov rsi, rdx
	call png_error
	ud2
.L140d32:
	lea rbx, [rbp - 240]
	mov r14, rdi
	mov rsi, rbx
	call png_format_buffer
	mov rdi, r14
	mov rsi, rbx
	call png_error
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
	int3
	.size png_chunk_error, . - png_chunk_error
.endif

// Reports an application warning.
.ifndef FROM_C_png_app_warning
	.section .text.png_app_warning,"ax",@progbits
	.globl png_app_warning
	.type png_app_warning,@function
png_app_warning:
	test byte ptr [rdi + 202], 32
	jne png_warning
	push rbp
	mov rbp, rsp
	call png_error
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_app_warning, . - png_app_warning
.endif

// Reports an application error.
.ifndef FROM_C_png_app_error
	.section .text.png_app_error,"ax",@progbits
	.globl png_app_error
	.type png_app_error,@function
png_app_error:
	test byte ptr [rdi + 202], 64
	jne png_warning
	push rbp
	mov rbp, rsp
	call png_error
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_app_error, . - png_app_error
.endif

// Puts the chunk name before a message.
.ifndef FROM_C_png_format_buffer
	.section .text.png_format_buffer,"ax",@progbits
	.globl png_format_buffer
	.type png_format_buffer,@function
png_format_buffer:
	mov ecx, dword ptr [rdi + 432]
	mov edi, ecx
	shr edi, 24
	lea eax, [rdi - 123]
	cmp eax, -58
	jb .L140dc2
	lea eax, [rdi - 91]
	cmp eax, 5
	jbe .L140dc2
	mov eax, 1
	jmp .L140ded
.L140dc2:
	mov eax, ecx
	lea r8, [rip + png_data_ab5f80]
	and edi, 15
	shr eax, 28
	movzx eax, byte ptr [rax + r8]
	mov byte ptr [rsi + 1], al
	movzx eax, byte ptr [rdi + r8]
	mov dil, 91
	mov byte ptr [rsi + 2], al
	mov byte ptr [rsi + 3], 93
	mov eax, 4
.L140ded:
	mov byte ptr [rsi], dil
	mov edi, ecx
	shr edi, 16
	movzx r8d, dil
	lea r9d, [r8 - 123]
	cmp r9d, -58
	jb .L140e18
	add r8d, -91
	cmp r8d, 6
	jb .L140e18
	mov r8d, eax
	inc eax
	mov byte ptr [rsi + r8], dil
	jmp .L140e52
.L140e18:
	mov r8d, eax
	mov r9d, 1044
	lea r10, [rip + png_data_ab5f80]
	and edi, 15
	add eax, 4
	mov byte ptr [rsi + r8], 91
	bextr r9d, ecx, r9d
	movzx r9d, byte ptr [r9 + r10]
	mov byte ptr [rsi + r8 + 1], r9b
	movzx edi, byte ptr [rdi + r10]
	mov byte ptr [rsi + r8 + 2], dil
	mov byte ptr [rsi + r8 + 3], 93
.L140e52:
	mov edi, ecx
	shr edi, 8
	movzx r8d, dil
	lea r9d, [r8 - 123]
	cmp r9d, -58
	jb .L140e7a
	add r8d, -91
	cmp r8d, 6
	jb .L140e7a
	mov r8d, eax
	inc eax
	mov byte ptr [rsi + r8], dil
	jmp .L140eb4
.L140e7a:
	mov r8d, eax
	mov r9d, 1036
	lea r10, [rip + png_data_ab5f80]
	and edi, 15
	add eax, 4
	mov byte ptr [rsi + r8], 91
	bextr r9d, ecx, r9d
	movzx r9d, byte ptr [r9 + r10]
	mov byte ptr [rsi + r8 + 1], r9b
	movzx edi, byte ptr [rdi + r10]
	mov byte ptr [rsi + r8 + 2], dil
	mov byte ptr [rsi + r8 + 3], 93
.L140eb4:
	movzx edi, cl
	lea r8d, [rdi - 123]
	cmp r8d, -58
	jb .L140ed2
	add edi, -91
	cmp edi, 6
	jb .L140ed2
	mov edi, eax
	inc eax
	mov byte ptr [rsi + rdi], cl
	jmp .L140f08
.L140ed2:
	mov edi, eax
	mov r8d, 1028
	lea r9, [rip + png_data_ab5f80]
	add eax, 4
	bextr r8d, ecx, r8d
	mov byte ptr [rsi + rdi], 91
	and ecx, 15
	movzx r8d, byte ptr [r8 + r9]
	mov byte ptr [rsi + rdi + 1], r8b
	movzx ecx, byte ptr [rcx + r9]
	mov byte ptr [rsi + rdi + 2], cl
	mov byte ptr [rsi + rdi + 3], 93
.L140f08:
	mov ecx, eax
	lea rdi, [rsi + rcx]
	test rdx, rdx
	je .L140f59
	mov word ptr [rdi], 8250
	add rcx, 2
	add eax, 197
	xor edi, edi
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L140f30:
	movzx r8d, byte ptr [rdx + rdi]
	test r8b, r8b
	je .L140f4f
	mov byte ptr [rsi + rcx], r8b
	inc rdi
	inc rcx
	cmp rdi, 195
	jne .L140f30
	jmp .L140f51
.L140f4f:
	mov eax, ecx
.L140f51:
	cdqe
	add rsi, rax
	mov rdi, rsi
.L140f59:
	mov byte ptr [rdi], 0
	ret
	int3
	int3
	int3
	.size png_format_buffer, . - png_format_buffer
.endif

// Reports a tolerable chunk error.
.ifndef FROM_C_png_chunk_benign_error
	.section .text.png_chunk_benign_error,"ax",@progbits
	.globl png_chunk_benign_error
	.type png_chunk_benign_error,@function
png_chunk_benign_error:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 224
	test byte ptr [rdi + 202], 16
	mov rdx, rsi
	je .L140fa3
	lea rbx, [rbp - 240]
	mov r14, rdi
	mov rsi, rbx
	call png_format_buffer
	mov rdi, r14
	mov rsi, rbx
	call png_warning
	add rsp, 224
	pop rbx
	pop r14
	pop rbp
	ret
.L140fa3:
	mov rsi, rdx
	.byte 0x67,0xe8,0x64,0xfd,0xff,0xff
	ud2
	int3
	int3
	.size png_chunk_benign_error, . - png_chunk_benign_error
.endif

// Reports a chunk problem by severity.
.ifndef FROM_C_png_chunk_report
	.section .text.png_chunk_report,"ax",@progbits
	.globl png_chunk_report
	.type png_chunk_report,@function
png_chunk_report:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 224
	test byte ptr [rdi + 197], -128
	jne .L140fe8
	mov eax, dword ptr [rdi + 200]
	test edx, edx
	jle .L141031
	test eax, 4194304
	je .L141038
.L140fd8:
	add rsp, 224
	pop rbx
	pop r14
	pop rbp
	jmp png_warning
.L140fe8:
	cmp edx, 1
	jg .L140ffc
	lea rbx, [rbp - 240]
	mov r14, rdi
	mov rdx, rsi
	jmp .L141012
.L140ffc:
	test byte ptr [rdi + 202], 16
	mov rdx, rsi
	je .L14103f
	lea rbx, [rbp - 240]
	mov r14, rdi
.L141012:
	mov rsi, rbx
	call png_format_buffer
	mov rdi, r14
	mov rsi, rbx
	call png_warning
	add rsp, 224
	pop rbx
	pop r14
	pop rbp
	ret
.L141031:
	test eax, 2097152
	jne .L140fd8
.L141038:
	call png_error
	ud2
.L14103f:
	mov rsi, rdx
	.byte 0x67,0xe8,0xc8,0xfc,0xff,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_chunk_report, . - png_chunk_report
.endif

// Frees the jump buffer of the structure.
.ifndef FROM_C_png_free_jmpbuf
	.section .text.png_free_jmpbuf,"ax",@progbits
	.globl png_free_jmpbuf
	.type png_free_jmpbuf,@function
png_free_jmpbuf:
	test rdi, rdi
	je .L1410cc
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 104
	mov rbx, qword ptr [rdi + 104]
	test rbx, rbx
	je .L1410b1
	cmp rbx, rdi
	je .L1410b1
	cmp qword ptr [rdi + 112], 0
	je .L1410b1
	lea r14, [rbp - 128]
	mov r15, rdi
	mov rdi, r14
	call qword ptr [rip + setjmp_ptr]
	test eax, eax
	jne .L1410ae
	mov rax, qword ptr [rip + longjmp_ptr]
	mov rdi, r15
	mov rsi, rbx
	mov qword ptr [r15 + 104], r14
	mov qword ptr [r15 + 112], 0
	mov qword ptr [r15 + 96], rax
	.byte 0x67,0xe8,0xa2,0x02,0x00,0x00
.L1410ae:
	mov rdi, r15
.L1410b1:
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rdi + 112], 0
	vmovups xmmword ptr [rdi + 96], xmm0
	add rsp, 104
	pop rbx
	pop r14
	pop r15
	pop rbp
.L1410cc:
	ret
	int3
	int3
	int3
	.size png_free_jmpbuf, . - png_free_jmpbuf
.endif

// Jumps back to the saved point.
.ifndef FROM_C_png_longjmp
	.section .text.png_longjmp,"ax",@progbits
	.globl png_longjmp
	.type png_longjmp,@function
png_longjmp:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L1410ed
	mov rax, qword ptr [rdi + 96]
	test rax, rax
	je .L1410ed
	mov rdi, qword ptr [rdi + 104]
	test rdi, rdi
	je .L1410ed
	call rax
.L1410ed:
	call qword ptr [rip + abort_ptr]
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
	.size png_longjmp, . - png_longjmp
.endif

// Sets the error and warning handlers.
.ifndef FROM_C_png_set_error_fn
	.section .text.png_set_error_fn,"ax",@progbits
	.globl png_set_error_fn
	.type png_set_error_fn,@function
png_set_error_fn:
	test rdi, rdi
	je .L141117
	mov qword ptr [rdi + 136], rsi
	mov qword ptr [rdi + 120], rdx
	mov qword ptr [rdi + 128], rcx
.L141117:
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_set_error_fn, . - png_set_error_fn
.endif

// Stores the error in the image structure and jumps out.
.ifndef FROM_C_png_safe_error
	.section .text.png_safe_error,"ax",@progbits
	.globl png_safe_error
	.type png_safe_error,@function
png_safe_error:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi + 136]
	test rax, rax
	je .L1411c7
	test rsi, rsi
	je .L141144
	movzx edx, byte ptr [rsi]
	test dl, dl
	jne .L1411cf
.L141144:
	xor ecx, ecx
.L141146:
	mov byte ptr [rax + rcx + 36], 0
	or byte ptr [rax + 32], 2
	mov rcx, qword ptr [rax]
	test rcx, rcx
	je .L141164
	mov rdi, qword ptr [rcx + 16]
	test rdi, rdi
	jne .L141203
.L141164:
	movabs rcx, 7453016943535350114
	mov qword ptr [rax + 36], rcx
	mov ecx, 13
	mov dword ptr [rax + 44], 980446570
	mov word ptr [rax + 48], 32
	test rsi, rsi
	je .L1411c2
	movzx edx, byte ptr [rsi]
	test dl, dl
	je .L1411c2
	xor edi, edi
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1411a0:
	lea r8, [rdi + 13]
	lea rcx, [rdi + 1]
	mov byte ptr [rax + rdi + 49], dl
	cmp r8, 61
	ja .L1411be
	movzx edx, byte ptr [rsi + rdi + 1]
	mov rdi, rcx
	test dl, dl
	jne .L1411a0
.L1411be:
	add rcx, 13
.L1411c2:
	mov byte ptr [rax + rcx + 36], 0
.L1411c7:
	call qword ptr [rip + abort_ptr]
	ud2
.L1411cf:
	xor edi, edi
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1411e0:
	lea rcx, [rdi + 1]
	mov byte ptr [rax + rdi + 36], dl
	cmp rdi, 61
	ja .L141146
	movzx edx, byte ptr [rsi + rdi + 1]
	mov rdi, rcx
	test dl, dl
	jne .L1411e0
	jmp .L141146
.L141203:
	mov esi, 1
	call qword ptr [rip + longjmp_ptr]
	ud2
	.size png_safe_error, . - png_safe_error
.endif

// Stores a warning in the image structure.
.ifndef FROM_C_png_safe_warning
	.section .text.png_safe_warning,"ax",@progbits
	.globl png_safe_warning
	.type png_safe_warning,@function
png_safe_warning:
	mov rax, qword ptr [rdi + 136]
	cmp dword ptr [rax + 32], 0
	je .L14121e
	ret
.L14121e:
	test rsi, rsi
	je .L14124c
	movzx edx, byte ptr [rsi]
	test dl, dl
	je .L14124c
	xor edi, edi
	.byte 0x0f,0x1f,0x40,0x00
.L141230:
	lea rcx, [rdi + 1]
	mov byte ptr [rax + rdi + 36], dl
	cmp rdi, 61
	ja .L14124e
	movzx edx, byte ptr [rsi + rdi + 1]
	mov rdi, rcx
	test dl, dl
	jne .L141230
	jmp .L14124e
.L14124c:
	xor ecx, ecx
.L14124e:
	mov byte ptr [rax + rcx + 36], 0
	or byte ptr [rax + 32], 1
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_safe_warning, . - png_safe_warning
.endif

// Runs a function protected by a jump buffer.
.ifndef FROM_C_png_safe_execute
	.section .text.png_safe_execute,"ax",@progbits
	.globl png_safe_execute
	.type png_safe_execute,@function
png_safe_execute:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov rax, qword ptr [rdi]
	lea r12, [rbp - 144]
	mov rbx, rdi
	mov r15, rdx
	mov r14, rsi
	mov rdi, r12
	mov r13, qword ptr [rax + 16]
	call qword ptr [rip + setjmp_ptr]
	mov rcx, qword ptr [rbx]
	test eax, eax
	je .L1412a9
	mov rdi, rbx
	mov qword ptr [rcx + 16], r13
	.byte 0x67,0xe8,0xeb,0xf1,0xff,0xff
	xor eax, eax
	jmp .L1412ba
.L1412a9:
	mov rdi, r15
	mov qword ptr [rcx + 16], r12
	call r14
	mov rcx, qword ptr [rbx]
	mov qword ptr [rcx + 16], r13
.L1412ba:
	add rsp, 104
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
	.size png_safe_execute, . - png_safe_execute
.endif

// Frees the main PNG structure.
.ifndef FROM_C_png_destroy_png_struct
	.section .text.png_destroy_png_struct,"ax",@progbits
	.globl png_destroy_png_struct
	.type png_destroy_png_struct,@function
png_destroy_png_struct:
	test rdi, rdi
	je .L141342
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 1160
	mov rbx, rdi
	lea rdi, [rbp - 1168]
	mov edx, 1160
	mov rsi, rbx
	call qword ptr [rip + memcpy_ptr]
	mov edx, 1160
	mov rdi, rbx
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov rax, qword ptr [rbp - 256]
	test rax, rax
	je .L141323
	lea rdi, [rbp - 1168]
	mov rsi, rbx
	call rax
	jmp .L14132c
.L141323:
	mov rdi, rbx
	call qword ptr [rip + free_ptr]
.L14132c:
	lea rdi, [rbp - 1168]
	.byte 0x67,0xe8,0x17,0xfd,0xff,0xff
	add rsp, 1160
	pop rbx
	pop rbp
.L141342:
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
	.size png_destroy_png_struct, . - png_destroy_png_struct
.endif

// Frees memory through the user's function or free.
.ifndef FROM_C_png_free
	.section .text.png_free,"ax",@progbits
	.globl png_free
	.type png_free,@function
png_free:
	test rdi, rdi
	je .L141368
	test rsi, rsi
	je .L141368
	mov rax, qword ptr [rdi + 912]
	test rax, rax
	je .L141369
	jmp rax
.L141368:
	ret
.L141369:
	mov rdi, rsi
	jmp qword ptr [rip + free_ptr]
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
	.size png_free, . - png_free
.endif

// Allocates cleared memory or fails.
.ifndef FROM_C_png_calloc
	.section .text.png_calloc,"ax",@progbits
	.globl png_calloc
	.type png_calloc,@function
png_calloc:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	je .L1413b0
	mov rbx, rsi
	mov r14, rdi
	test rsi, rsi
	je .L1413e2
	mov rax, qword ptr [r14 + 904]
	test rax, rax
	je .L1413b5
	mov rdi, r14
	mov rsi, rbx
	call rax
	jmp .L1413be
.L1413b0:
	xor r15d, r15d
	jmp .L1413d4
.L1413b5:
	mov rdi, rbx
	call qword ptr [rip + malloc_ptr]
.L1413be:
	mov r15, rax
	test rax, rax
	je .L1413e2
	mov rdi, r15
	xor esi, esi
	mov rdx, rbx
	call qword ptr [rip + memset_ptr]
.L1413d4:
	mov rax, r15
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L1413e2:
	lea rsi, [rip + aOutOfMemory]
	mov rdi, r14
	.byte 0x67,0xe8,0xae,0xf4,0xff,0xff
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
	.size png_calloc, . - png_calloc
.endif

// Allocates memory or fails.
.ifndef FROM_C_png_malloc
	.section .text.png_malloc,"ax",@progbits
	.globl png_malloc
	.type png_malloc,@function
png_malloc:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .L14142b
	mov rbx, rdi
	test rsi, rsi
	je .L141444
	mov rax, qword ptr [rbx + 904]
	test rax, rax
	je .L14142f
	mov rdi, rbx
	call rax
	test rax, rax
	jne .L14143d
	jmp .L141444
.L14142b:
	xor eax, eax
	jmp .L14143d
.L14142f:
	mov rdi, rsi
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L141444
.L14143d:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L141444:
	lea rsi, [rip + aOutOfMemory]
	mov rdi, rbx
	.byte 0x67,0xe8,0x4c,0xf4,0xff,0xff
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
	.size png_malloc, . - png_malloc
.endif

// Allocates through the user's function or malloc.
.ifndef FROM_C_png_malloc_base
	.section .text.png_malloc_base,"ax",@progbits
	.globl png_malloc_base
	.type png_malloc_base,@function
png_malloc_base:
	test rsi, rsi
	je .L141481
	test rdi, rdi
	je .L141478
	mov rax, qword ptr [rdi + 904]
	test rax, rax
	je .L141478
	jmp rax
.L141478:
	mov rdi, rsi
	jmp qword ptr [rip + malloc_ptr]
.L141481:
	xor eax, eax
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
	.size png_malloc_base, . - png_malloc_base
.endif

// Allocates an array with overflow check.
.ifndef FROM_C_png_malloc_array
	.section .text.png_malloc_array,"ax",@progbits
	.globl png_malloc_array
	.type png_malloc_array,@function
png_malloc_array:
	test esi, esi
	jle .L1414ce
	mov rcx, rdx
	test rdx, rdx
	je .L1414ce
	mov esi, esi
	mov rax, rcx
	mul rsi
	jo .L1414c2
	imul rsi, rcx
	test rsi, rsi
	je .L1414c2
	test rdi, rdi
	je .L1414c5
	mov rax, qword ptr [rdi + 904]
	test rax, rax
	je .L1414c5
	jmp rax
.L1414c2:
	xor eax, eax
	ret
.L1414c5:
	mov rdi, rsi
	jmp qword ptr [rip + malloc_ptr]
.L1414ce:
	push rbp
	mov rbp, rsp
	lea rsi, [rip + aInternalErrorA]
	.byte 0x67,0xe8,0xc1,0xf3,0xff,0xff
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
	int3
	.size png_malloc_array, . - png_malloc_array
.endif

// Grows an array into a new block.
.ifndef FROM_C_png_realloc_array
	.section .text.png_realloc_array,"ax",@progbits
	.globl png_realloc_array
	.type png_realloc_array,@function
png_realloc_array:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	test edx, edx
	js .L1415c7
	mov ebx, ecx
	test ecx, ecx
	jle .L1415c7
	test r8, r8
	je .L1415c7
	mov r14d, edx
	test rsi, rsi
	jne .L141527
	test r14d, r14d
	jne .L1415c7
.L141527:
	mov eax, r14d
	xor eax, 2147483647
	cmp eax, ebx
	jb .L141569
	lea ecx, [rbx + r14]
	mov rax, r8
	mul rcx
	jo .L141569
	imul rcx, r8
	test rcx, rcx
	je .L141569
	mov r12, rsi
	mov r15, r8
	test rdi, rdi
	je .L141574
	mov rax, qword ptr [rdi + 904]
	test rax, rax
	je .L141574
	mov rsi, rcx
	call rax
	test rax, rax
	jne .L141582
.L141569:
	xor eax, eax
.L14156b:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L141574:
	mov rdi, rcx
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L141569
.L141582:
	mov rsi, r12
	mov rcx, r15
	mov r12, rax
	test r14d, r14d
	je .L1415ab
	mov r14d, r14d
	mov rdi, rax
	imul r14, rcx
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	mov rax, r12
	mov rcx, r15
	jmp .L1415ae
.L1415ab:
	xor r14d, r14d
.L1415ae:
	mov edx, ebx
	add r14, rax
	xor esi, esi
	imul rdx, rcx
	mov rdi, r14
	call qword ptr [rip + memset_ptr]
	mov rax, r12
	jmp .L14156b
.L1415c7:
	lea rsi, [rip + aInternalErrorA_0]
	.byte 0x67,0xe8,0xcc,0xf2,0xff,0xff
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
	.size png_realloc_array, . - png_realloc_array
.endif

// Allocates memory and only warns on failure.
.ifndef FROM_C_png_malloc_warn
	.section .text.png_malloc_warn,"ax",@progbits
	.globl png_malloc_warn
	.type png_malloc_warn,@function
png_malloc_warn:
	test rdi, rdi
	je .L141603
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rsi, rsi
	je .L14161a
	mov rax, qword ptr [rdi + 904]
	test rax, rax
	je .L141606
	mov rbx, rdi
	call rax
	jmp .L141612
.L141603:
	xor eax, eax
	ret
.L141606:
	mov rbx, rdi
	mov rdi, rsi
	call qword ptr [rip + malloc_ptr]
.L141612:
	mov rdi, rbx
	test rax, rax
	jne .L141629
.L14161a:
	lea rsi, [rip + aOutOfMemory]
	.byte 0x67,0xe8,0xa9,0xf4,0xff,0xff
	xor eax, eax
.L141629:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size png_malloc_warn, . - png_malloc_warn
.endif

// Sets the memory functions.
.ifndef FROM_C_png_set_mem_fn
	.section .text.png_set_mem_fn,"ax",@progbits
	.globl png_set_mem_fn
	.type png_set_mem_fn,@function
png_set_mem_fn:
	test rdi, rdi
	je .L14164a
	mov qword ptr [rdi + 896], rsi
	mov qword ptr [rdi + 904], rdx
	mov qword ptr [rdi + 912], rcx
.L14164a:
	ret
	int3
	int3
	int3
	int3
	int3
	.size png_set_mem_fn, . - png_set_mem_fn
.endif

// Reads all chunks before the image data.
.ifndef FROM_C_png_read_info
	.section .text.png_read_info,"ax",@progbits
	.globl png_read_info
	.type png_read_info,@function
png_read_info:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rdi, rdi
	je .L141711
	mov r14, rsi
	test rsi, rsi
	je .L141711
	mov rsi, r14
	mov rbx, rdi
	.byte 0x67,0xe8,0xe1,0x98,0x00,0x00
	mov rdi, rbx
	.byte 0x67,0xe8,0x88,0x99,0x00,0x00
	mov r15d, dword ptr [rbx + 432]
	cmp r15d, 1229209940
	jne .L141720
.L14169c:
	mov ecx, dword ptr [rbx + 196]
	test cl, 1
	je .L141ab9
	test cl, 2
	jne .L1416bd
	cmp byte ptr [rbx + 511], 3
	je .L141ac2
.L1416bd:
	mov r15d, eax
	test cl, 8
	je .L1416db
	lea rsi, [rip + aTooManyIdatsFo]
	mov rdi, rbx
	.byte 0x67,0xe8,0x8b,0xf8,0xff,0xff
	mov ecx, dword ptr [rbx + 196]
.L1416db:
	or ecx, 4
	mov rdi, rbx
	mov esi, 1229209940
	mov dword ptr [rbx + 196], ecx
	.byte 0x67,0xe8,0xce,0xbe,0xff,0xff
	test eax, eax
	je .L14170a
	mov rdi, rbx
	mov rsi, r14
	mov edx, r15d
	mov ecx, eax
	.byte 0x67,0xe8,0x29,0xcd,0x00,0x00
	xor r15d, r15d
.L14170a:
	mov dword ptr [rbx + 480], r15d
.L141711:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L141720:
	lea r13, [rip + png_read_chunk_header]
	jmp .L141758
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L141730:
	mov rdi, rbx
	mov rsi, r14
	mov edx, eax
	.byte 0x67,0xe8,0xb2,0x9f,0x00,0x00
.L14173e:
	mov rdi, rbx
	call r13
	mov r15d, dword ptr [rbx + 432]
	cmp r15d, 1229209940
	je .L14169c
.L141758:
	mov ecx, dword ptr [rbx + 196]
	test cl, 4
	je .L14176f
	or ecx, 8200
	mov dword ptr [rbx + 196], ecx
.L14176f:
	cmp r15d, 1229278788
	je .L141730
	cmp r15d, 1229472850
	jne .L1417a0
	mov rdi, rbx
	mov rsi, r14
	mov edx, eax
	.byte 0x67,0xe8,0x91,0x9b,0x00,0x00
	jmp .L14173e
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1417a0:
	mov rdi, rbx
	mov esi, r15d
	mov r12d, eax
	.byte 0x67,0xe8,0x11,0xbe,0xff,0xff
	test eax, eax
	je .L1417dd
	mov rdi, rbx
	mov rsi, r14
	mov edx, r12d
	mov ecx, eax
	.byte 0x67,0xe8,0x6c,0xcc,0x00,0x00
	cmp r15d, 1347179589
	jne .L14173e
	or byte ptr [rbx + 196], 2
	jmp .L14173e
.L1417dd:
	cmp r15d, 1883455819
	jle .L14183b
	cmp r15d, 1934772033
	jg .L141890
	cmp r15d, 1933723987
	jle .L14196b
	cmp r15d, 1933723988
	je .L141a53
	cmp r15d, 1933787468
	je .L141a17
	cmp r15d, 1934642260
	jne .L141aa3
	mov rdi, rbx
	mov rsi, r14
	mov edx, r12d
	.byte 0x67,0xe8,0xaa,0xad,0x00,0x00
	jmp .L14173e
.L14183b:
	cmp r15d, 1732332864
	jle .L1418d8
	cmp r15d, 1766015823
	jle .L14193d
	cmp r15d, 1766015824
	je .L141a03
	cmp r15d, 1767135348
	je .L1419ef
	cmp r15d, 1866876531
	jne .L141aa3
	mov rdi, rbx
	mov rsi, r14
	mov edx, r12d
	.byte 0x67,0xe8,0x95,0xb9,0x00,0x00
	jmp .L14173e
.L141890:
	cmp r15d, 1950960964
	jle .L141999
	cmp r15d, 1950960965
	je .L141a67
	cmp r15d, 1951551059
	je .L141a2b
	cmp r15d, 2052348020
	jne .L141aa3
	mov rdi, rbx
	mov rsi, r14
	mov edx, r12d
	.byte 0x67,0xe8,0x9d,0xc3,0x00,0x00
	jmp .L14173e
.L1418d8:
	cmp r15d, 1665684044
	jg .L14190f
	cmp r15d, 1347179589
	je .L1419c7
	cmp r15d, 1649100612
	jne .L141aa3
	mov rdi, rbx
	mov rsi, r14
	mov edx, r12d
	.byte 0x67,0xe8,0x16,0xb2,0x00,0x00
	jmp .L14173e
.L14190f:
	cmp r15d, 1665684045
	je .L1419db
	cmp r15d, 1700284774
	jne .L141aa3
	mov rdi, rbx
	mov rsi, r14
	mov edx, r12d
	.byte 0x67,0xe8,0x68,0xb4,0x00,0x00
	jmp .L14173e
.L14193d:
	cmp r15d, 1732332865
	je .L141a3f
	cmp r15d, 1749635924
	jne .L141aa3
	mov rdi, rbx
	mov rsi, r14
	mov edx, r12d
	.byte 0x67,0xe8,0x6a,0xb6,0x00,0x00
	jmp .L14173e
.L14196b:
	cmp r15d, 1883455820
	je .L141a7b
	cmp r15d, 1883789683
	jne .L141aa3
	mov rdi, rbx
	mov rsi, r14
	mov edx, r12d
	.byte 0x67,0xe8,0x9c,0xb7,0x00,0x00
	jmp .L14173e
.L141999:
	cmp r15d, 1934772034
	je .L141a8f
	cmp r15d, 1950701684
	jne .L141aa3
	mov rdi, rbx
	mov rsi, r14
	mov edx, r12d
	.byte 0x67,0xe8,0xbe,0xc0,0x00,0x00
	jmp .L14173e
.L1419c7:
	mov rdi, rbx
	mov rsi, r14
	mov edx, r12d
	.byte 0x67,0xe8,0xba,0x9a,0x00,0x00
	jmp .L14173e
.L1419db:
	mov rdi, rbx
	mov rsi, r14
	mov edx, r12d
	.byte 0x67,0xe8,0x16,0xa0,0x00,0x00
	jmp .L14173e
.L1419ef:
	mov rdi, rbx
	mov rsi, r14
	mov edx, r12d
	.byte 0x67,0xe8,0x02,0xc7,0x00,0x00
	jmp .L14173e
.L141a03:
	mov rdi, rbx
	mov rsi, r14
	mov edx, r12d
	.byte 0x67,0xe8,0x3e,0xa3,0x00,0x00
	jmp .L14173e
.L141a17:
	mov rdi, rbx
	mov rsi, r14
	mov edx, r12d
	.byte 0x67,0xe8,0xea,0xbc,0x00,0x00
	jmp .L14173e
.L141a2b:
	mov rdi, rbx
	mov rsi, r14
	mov edx, r12d
	.byte 0x67,0xe8,0x86,0xae,0x00,0x00
	jmp .L14173e
.L141a3f:
	mov rdi, rbx
	mov rsi, r14
	mov edx, r12d
	.byte 0x67,0xe8,0x02,0x9d,0x00,0x00
	jmp .L14173e
.L141a53:
	mov rdi, rbx
	mov rsi, r14
	mov edx, r12d
	.byte 0x67,0xe8,0xce,0x9d,0x00,0x00
	jmp .L14173e
.L141a67:
	mov rdi, rbx
	mov rsi, r14
	mov edx, r12d
	.byte 0x67,0xe8,0x0a,0xbf,0x00,0x00
	jmp .L14173e
.L141a7b:
	mov rdi, rbx
	mov rsi, r14
	mov edx, r12d
	.byte 0x67,0xe8,0x26,0xb9,0x00,0x00
	jmp .L14173e
.L141a8f:
	mov rdi, rbx
	mov rsi, r14
	mov edx, r12d
	.byte 0x67,0xe8,0xa2,0xa1,0x00,0x00
	jmp .L14173e
.L141aa3:
	mov rdi, rbx
	mov rsi, r14
	mov edx, r12d
	xor ecx, ecx
	.byte 0x67,0xe8,0x7c,0xc9,0x00,0x00
	jmp .L14173e
.L141ab9:
	lea rsi, [rip + aMissingIhdrBef]
	jmp .L141ac9
.L141ac2:
	lea rsi, [rip + aMissingPlteBef]
.L141ac9:
	mov rdi, rbx
	.byte 0x67,0xe8,0x3e,0xf2,0xff,0xff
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
	.size png_read_info, . - png_read_info
.endif

// Reads and transforms one image row.
.ifndef FROM_C_png_read_row
	.section .text.png_read_row,"ax",@progbits
	.globl png_read_row
	.type png_read_row,@function
png_read_row:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	test rdi, rdi
	je .L141eb0
	test byte ptr [rdi + 200], 64
	mov r14, rdx
	mov r15, rsi
	mov rbx, rdi
	jne .L141b13
	mov rdi, rbx
	.byte 0x67,0xe8,0x1d,0xdd,0x00,0x00
.L141b13:
	mov ecx, dword ptr [rbx + 424]
	movzx eax, byte ptr [rbx + 511]
	movzx esi, byte ptr [rbx + 512]
	movzx edx, byte ptr [rbx + 515]
	mov dword ptr [rbp - 56], ecx
	mov byte ptr [rbp - 40], al
	movzx eax, byte ptr [rbx + 514]
	mov byte ptr [rbp - 39], sil
	mov byte ptr [rbp - 38], dl
	mov byte ptr [rbp - 37], al
	cmp rax, 8
	jb .L141b54
	shr eax, 3
	imul rax, rcx
	jmp .L141b60
.L141b54:
	imul rax, rcx
	add rax, 7
	shr rax, 3
.L141b60:
	cmp byte ptr [rbx + 508], 0
	mov qword ptr [rbp - 48], rax
	je .L141b7a
	test byte ptr [rbx + 204], 2
	jne .L141c63
.L141b7a:
	test byte ptr [rbx + 196], 4
	je .L141ebd
	mov rax, qword ptr [rbx + 448]
	mov rdi, rbx
	mov byte ptr [rax], -1
	mov r12, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbx + 448]
	inc r12
	mov rdx, r12
	.byte 0x67,0xe8,0x35,0xd8,0x00,0x00
	mov rdx, qword ptr [rbx + 448]
	movzx r8d, byte ptr [rdx]
	test r8d, r8d
	je .L141bed
	cmp r8b, 4
	ja .L141ec6
	mov rcx, qword ptr [rbx + 440]
	inc rdx
	lea rsi, [rbp - 56]
	mov rdi, rbx
	inc rcx
	.byte 0x67,0xe8,0x81,0xd7,0x00,0x00
	mov r12, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbx + 448]
	inc r12
.L141bed:
	mov rdi, qword ptr [rbx + 440]
	mov rsi, rdx
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	test byte ptr [rbx + 888], 4
	je .L141db4
	cmp byte ptr [rbx + 892], 64
	jne .L141db4
	movzx edx, byte ptr [rbp - 40]
	test dl, 2
	je .L141db4
	mov rax, qword ptr [rbx + 448]
	mov edi, dword ptr [rbp - 56]
	movzx ecx, byte ptr [rbp - 39]
	cmp ecx, 16
	je .L141d33
	cmp ecx, 8
	jne .L141db4
	cmp edx, 2
	je .L141d44
	cmp edx, 6
	jne .L141db4
	mov edx, 4
	jmp .L141d49
.L141c63:
	mov eax, dword ptr [rbx + 428]
	movzx ecx, byte ptr [rbx + 509]
	cmp rcx, 5
	ja .L141d29
	lea rdx, [rip + jpt_141C88]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	test al, 7
	jne .L141cfe
	jmp .L141b7a
	mov ecx, eax
	and ecx, 3
	cmp ecx, 2
	je .L141b7a
	test r14, r14
	je .L141d14
	and eax, 2
	jne .L141d03
	jmp .L141d14
	mov ecx, eax
	and ecx, 7
	cmp ecx, 4
	je .L141b7a
	test r14, r14
	je .L141d14
	and eax, 4
	jne .L141d03
	jmp .L141d14
	test al, 3
	jne .L141cfe
	cmp dword ptr [rbx + 400], 2
	ja .L141b7a
	jmp .L141cfe
	test al, 7
	jne .L141cfe
	cmp dword ptr [rbx + 400], 4
	ja .L141b7a
	jmp .L141cfe
	test al, 1
	jne .L141cfe
	cmp dword ptr [rbx + 400], 1
	ja .L141b7a
.L141cfe:
	test r14, r14
	je .L141d14
.L141d03:
	mov rdi, rbx
	mov rsi, r14
	mov edx, 1
	.byte 0x67,0xe8,0xdc,0xc9,0x00,0x00
.L141d14:
	mov rdi, rbx
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp png_read_finish_row
	nop
.L141d29:
	test al, 1
	jne .L141b7a
	jmp .L141d14
.L141d33:
	cmp edx, 2
	je .L141d72
	cmp edx, 6
	jne .L141db4
	mov esi, 8
	jmp .L141d77
.L141d44:
	mov edx, 3
.L141d49:
	test edi, edi
	je .L141db4
	add rax, 3
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L141d60:
	movzx ecx, byte ptr [rax - 1]
	add byte ptr [rax - 2], cl
	add byte ptr [rax], cl
	add rax, rdx
	dec edi
	jne .L141d60
	jmp .L141db4
.L141d72:
	mov esi, 6
.L141d77:
	test edi, edi
	je .L141db4
	add rax, 6
	nop
.L141d80:
	movbe cx, word ptr [rax - 5]
	movzx edx, cx
	movbe cx, word ptr [rax - 3]
	movzx r8d, cx
	movbe cx, word ptr [rax - 1]
	add edx, r8d
	mov byte ptr [rax - 5], dh
	mov byte ptr [rax - 4], dl
	movzx ecx, cx
	add ecx, r8d
	mov byte ptr [rax - 1], ch
	mov byte ptr [rax], cl
	add rax, rsi
	dec edi
	jne .L141d80
.L141db4:
	cmp dword ptr [rbx + 204], 0
	jne .L141dc6
	cmp dword ptr [rbx + 500], 0
	js .L141dd3
.L141dc6:
	lea rsi, [rbp - 56]
	mov rdi, rbx
	.byte 0x67,0xe8,0x8d,0x59,0x00,0x00
.L141dd3:
	movzx ecx, byte ptr [rbx + 519]
	movzx eax, byte ptr [rbp - 37]
	test cl, cl
	je .L141df2
	cmp cl, al
	je .L141e04
	lea rsi, [rip + aInternalSequen]
	jmp .L141ed6
.L141df2:
	mov byte ptr [rbx + 519], al
	cmp al, byte ptr [rbx + 518]
	ja .L141ecf
.L141e04:
	cmp byte ptr [rbx + 508], 0
	je .L141e18
	mov ecx, dword ptr [rbx + 204]
	test cl, 2
	jne .L141e40
.L141e18:
	test r15, r15
	je .L141e2e
	mov rdi, rbx
	mov rsi, r15
	mov edx, 4294967295
	.byte 0x67,0xe8,0xc2,0xc8,0x00,0x00
.L141e2e:
	test r14, r14
	je .L141e89
	mov rdi, rbx
	mov rsi, r14
	mov edx, 4294967295
	jmp .L141e83
.L141e40:
	movzx edx, byte ptr [rbx + 509]
	cmp edx, 5
	ja .L141e60
	mov rsi, qword ptr [rbx + 448]
	lea rdi, [rbp - 56]
	inc rsi
	.byte 0x67,0xe8,0xc0,0xd0,0x00,0x00
.L141e60:
	test r14, r14
	je .L141e76
	mov rdi, rbx
	mov rsi, r14
	mov edx, 1
	.byte 0x67,0xe8,0x7a,0xc8,0x00,0x00
.L141e76:
	test r15, r15
	je .L141e89
	mov rdi, rbx
	mov rsi, r15
	xor edx, edx
.L141e83:
	.byte 0x67,0xe8,0x67,0xc8,0x00,0x00
.L141e89:
	mov rdi, rbx
	.byte 0x67,0xe8,0x0e,0xd8,0x00,0x00
	mov rax, qword ptr [rbx + 664]
	test rax, rax
	je .L141eb0
	mov esi, dword ptr [rbx + 428]
	movzx edx, byte ptr [rbx + 509]
	mov rdi, rbx
	call rax
.L141eb0:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L141ebd:
	lea rsi, [rip + aInvalidAttempt]
	jmp .L141ed6
.L141ec6:
	lea rsi, [rip + aBadAdaptiveFil]
	jmp .L141ed6
.L141ecf:
	lea rsi, [rip + aSequentialRowO]
.L141ed6:
	mov rdi, rbx
	.byte 0x67,0xe8,0xc1,0xe9,0xff,0xff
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
	int3
	.size png_read_row, . - png_read_row
.endif

// Frees the read structures.
.ifndef FROM_C_png_destroy_read_struct
	.section .text.png_destroy_read_struct,"ax",@progbits
	.globl png_destroy_read_struct
	.type png_destroy_read_struct,@function
png_destroy_read_struct:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	test rdi, rdi
	je .L1420ac
	mov rbx, qword ptr [rdi]
	mov r14, rdi
	test rbx, rbx
	je .L1420ac
	lea r12, [rip + png_destroy_info_struct]
	mov r15, rsi
	mov rdi, rbx
	mov rsi, rdx
	call r12
	mov rdi, rbx
	mov rsi, r15
	call r12
	mov rdi, rbx
	mov qword ptr [r14], 0
	.byte 0x67,0xe8,0xc1,0xd3,0xff,0xff
	mov rsi, qword ptr [rbx + 920]
	lea r14, [rip + png_free]
	mov rdi, rbx
	call r14
	mov qword ptr [rbx + 920], 0
	mov rdi, rbx
	mov rsi, qword ptr [rbx + 1040]
	call r14
	mov qword ptr [rbx + 1040], 0
	mov rdi, rbx
	mov rsi, qword ptr [rbx + 1016]
	call r14
	mov qword ptr [rbx + 1016], 0
	mov rdi, rbx
	mov rsi, qword ptr [rbx + 784]
	call r14
	mov qword ptr [rbx + 784], 0
	mov rdi, rbx
	mov rsi, qword ptr [rbx + 792]
	call r14
	mov qword ptr [rbx + 792], 0
	mov ecx, dword ptr [rbx + 836]
	test ecx, 4096
	je .L141fed
	mov rsi, qword ptr [rbx + 488]
	mov rdi, rbx
	.byte 0x67,0xe8,0xd4,0xab,0xff,0xff
	mov qword ptr [rbx + 488], 0
	mov ecx, dword ptr [rbx + 836]
.L141fed:
	mov eax, ecx
	and eax, 4294963199
	mov dword ptr [rbx + 836], eax
	test ecx, 8192
	je .L142023
	mov rsi, qword ptr [rbx + 640]
	mov rdi, rbx
	.byte 0x67,0xe8,0x3e,0xf3,0xff,0xff
	mov qword ptr [rbx + 640], 0
	mov eax, dword ptr [rbx + 836]
.L142023:
	and eax, 4294959103
	lea rdi, [rbx + 216]
	mov dword ptr [rbx + 836], eax
	.byte 0x67,0xe8,0x65,0x3f,0x01,0x00
	mov rsi, qword ptr [rbx + 712]
	mov rdi, rbx
	call r14
	mov qword ptr [rbx + 712], 0
	mov rdi, rbx
	mov rsi, qword ptr [rbx + 984]
	call r14
	mov qword ptr [rbx + 984], 0
	mov rdi, rbx
	mov rsi, qword ptr [rbx + 864]
	call r14
	mov qword ptr [rbx + 864], 0
	mov rdi, rbx
	mov rsi, qword ptr [rbx + 880]
	call r14
	mov qword ptr [rbx + 880], 0
	mov rdi, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp png_destroy_png_struct
	nop
.L1420ac:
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
	.size png_destroy_read_struct, . - png_destroy_read_struct
.endif

// Creates the structures for a simplified API read.
.ifndef FROM_C_png_image_read_init
	.section .text.png_image_read_init,"ax",@progbits
	.globl png_image_read_init
	.type png_image_read_init,@function
png_image_read_init:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	cmp qword ptr [rdi], 0
	mov rbx, rdi
	je .L1420f0
	lea rsi, [rip + aPngImageReadOp]
	mov rdi, rbx
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp png_image_error
	nop
.L1420f0:
	lea rdx, [rip + png_safe_error]
	lea rcx, [rip + png_safe_warning]
	lea rdi, [rip + a1643]
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	mov qword ptr [rsp], 0
	.byte 0x67,0xe8,0x74,0xac,0xff,0xff
	test rax, rax
	je .L1421ba
	mov dword ptr [rax + 196], 32768
	mov dword ptr [rax + 1032], 8192
	or byte ptr [rax + 202], 48
	mov rdi, rax
	xor esi, esi
	xor edx, edx
	mov r14, rax
	.byte 0x67,0xe8,0x30,0x38,0x00,0x00
	mov rdi, r14
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 32], r14
	mov qword ptr [rbx + 96], 0
	vmovups ymmword ptr [rbx], ymm0
	vmovups ymmword ptr [rbx + 64], ymm0
	vmovups ymmword ptr [rbx + 32], ymm0
	mov dword ptr [rbx + 8], 1
	vzeroupper
	.byte 0x67,0xe8,0x6f,0xad,0xff,0xff
	mov qword ptr [rbp - 40], rax
	test rax, rax
	je .L1421f2
	mov esi, 48
	mov rdi, r14
	mov r15, rax
	.byte 0x67,0xe8,0x45,0xf4,0xff,0xff
	test rax, rax
	je .L1421e5
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rax + 16], ymm0
	mov qword ptr [rax], r14
	mov qword ptr [rax + 8], r15
	mov qword ptr [rbx], rax
	mov eax, 1
	jmp .L142212
.L1421ba:
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 32], 0
	mov qword ptr [rbx + 96], 0
	vmovups ymmword ptr [rbx], ymm0
	vmovups ymmword ptr [rbx + 64], ymm0
	vmovups ymmword ptr [rbx + 32], ymm0
	mov dword ptr [rbx + 8], 1
	jmp .L1421ff
.L1421e5:
	lea rsi, [rbp - 40]
	mov rdi, r14
	.byte 0x67,0xe8,0x7e,0xad,0xff,0xff
.L1421f2:
	lea rdi, [rbp - 32]
	xor esi, esi
	xor edx, edx
	call png_destroy_read_struct
.L1421ff:
	lea rsi, [rip + aPngImageReadOu]
	mov rdi, rbx
	vzeroupper
	.byte 0x67,0xe8,0x4e,0xe3,0xff,0xff
.L142212:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size png_image_read_init, . - png_image_read_init
.endif

// Reads the header and fills the image structure.
.ifndef FROM_C_png_image_read_header
	.section .text.png_image_read_header,"ax",@progbits
	.globl png_image_read_header
	.type png_image_read_header,@function
png_image_read_header:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rax, qword ptr [rdi]
	mov rbx, rdi
	mov esi, 1
	mov r14, qword ptr [rax]
	mov r15, qword ptr [rax + 8]
	mov rdi, r14
	.byte 0x67,0xe8,0x1b,0xf8,0x00,0x00
	mov rdi, r14
	mov rsi, r15
	call png_read_info
	mov rax, qword ptr [r14 + 400]
	mov qword ptr [rbx + 12], rax
	movzx eax, byte ptr [r14 + 511]
	mov edx, eax
	and edx, 2
	test al, 4
	jne .L142280
	xor ecx, ecx
	cmp word ptr [r14 + 504], 0
	setne cl
	or ecx, edx
	mov edx, ecx
	jmp .L142283
.L142280:
	or edx, 1
.L142283:
	movzx ecx, byte ptr [r14 + 512]
	lea esi, [rdx + 4]
	cmp ecx, 16
	cmovne esi, edx
	mov edx, eax
	and edx, 1
	lea edx, [rsi + 8*rdx]
	mov dword ptr [rbx + 20], edx
	test sil, 2
	je .L1422bd
	movzx edx, word ptr [r14 + 1154]
	and edx, 32834
	cmp dx, 2
	jne .L1422bd
	or byte ptr [rbx + 24], 1
.L1422bd:
	cmp eax, 3
	je .L1422d7
	mov edx, 256
	test eax, eax
	jne .L1422df
	mov eax, 1
	shlx edx, eax, ecx
	jmp .L1422df
.L1422d7:
	movzx edx, word ptr [r14 + 496]
.L1422df:
	cmp edx, 256
	mov eax, 256
	cmovb eax, edx
	mov dword ptr [rbx + 28], eax
	mov eax, 1
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size png_image_read_header, . - png_image_read_header
.endif

// Starts reading a PNG held in memory.
.ifndef FROM_C_png_image_begin_read_from_memory
	.section .text.png_image_begin_read_from_memory,"ax",@progbits
	.globl png_image_begin_read_from_memory
	.type png_image_begin_read_from_memory,@function
png_image_begin_read_from_memory:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	je .L142371
	cmp dword ptr [rdi + 8], 1
	jne .L14237e
	test rsi, rsi
	je .L142387
	test rdx, rdx
	je .L142387
	mov rbx, rdi
	mov r14, rdx
	mov r15, rsi
	call png_image_read_init
	test eax, eax
	je .L142371
	mov rax, qword ptr [rbx]
	lea rcx, [rip + png_image_memory_read]
	lea rsi, [rip + png_image_read_header]
	mov rdi, rbx
	mov rdx, rbx
	mov qword ptr [rax + 24], r15
	mov qword ptr [rax + 32], r14
	mov rax, qword ptr [rax]
	mov qword ptr [rax + 160], rbx
	mov qword ptr [rax + 152], rcx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp png_safe_execute
	nop
.L142371:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L14237e:
	lea rsi, [rip + aPngImageBeginR]
	jmp .L14238e
.L142387:
	lea rsi, [rip + aPngImageBeginR_0]
.L14238e:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp png_image_error
	nop
	int3
	int3
	.size png_image_begin_read_from_memory, . - png_image_begin_read_from_memory
.endif

// Read callback over the memory buffer.
.ifndef FROM_C_png_image_memory_read
	.section .text.png_image_memory_read,"ax",@progbits
	.globl png_image_memory_read
	.type png_image_memory_read,@function
png_image_memory_read:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	test rdi, rdi
	je .L1423f0
	mov rax, qword ptr [rdi + 160]
	test rax, rax
	je .L1423f9
	mov r15, qword ptr [rax]
	test r15, r15
	je .L1423f9
	mov rbx, qword ptr [r15 + 24]
	test rbx, rbx
	je .L142408
	mov r12, qword ptr [r15 + 32]
	sub r12, rdx
	jb .L142408
	mov rdi, rsi
	mov rsi, rbx
	mov r14, rdx
	call qword ptr [rip + memcpy_ptr]
	add rbx, r14
	mov qword ptr [r15 + 24], rbx
	mov qword ptr [r15 + 32], r12
.L1423f0:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L1423f9:
	lea rsi, [rip + aInvalidMemoryR]
	.byte 0x67,0xe8,0x9a,0xe4,0xff,0xff
	ud2
.L142408:
	lea rsi, [rip + aReadBeyondEndO]
	.byte 0x67,0xe8,0x8b,0xe4,0xff,0xff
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
	.size png_image_memory_read, . - png_image_memory_read
.endif

// Reads the pixels in the requested format.
.ifndef FROM_C_png_image_finish_read
	.section .text.png_image_finish_read,"ax",@progbits
	.globl png_image_finish_read
	.type png_image_finish_read,@function
png_image_finish_read:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 80
	test rdi, rdi
	je .L14246c
	cmp dword ptr [rdi + 8], 1
	jne .L142477
	mov r9d, dword ptr [rdi + 20]
	mov ebx, 1
	mov r10, rdx
	mov r11d, dword ptr [rdi + 12]
	mov eax, r9d
	and eax, 3
	inc eax
	test r9b, 8
	cmove ebx, eax
	mov eax, 2147483647
	xor edx, edx
	div ebx
	cmp r11d, eax
	jbe .L14248c
	lea rsi, [rip + aPngImageFinish]
	jmp .L14247e
.L14246c:
	xor eax, eax
.L14246e:
	add rsp, 80
	pop rbx
	pop r14
	pop rbp
	ret
.L142477:
	lea rsi, [rip + aPngImageFinish_0]
.L14247e:
	add rsp, 80
	pop rbx
	pop r14
	pop rbp
	jmp png_image_error
	nop
.L14248c:
	imul ebx, r11d
	test ecx, ecx
	mov rax, r10
	cmove ecx, ebx
	mov r11d, ecx
	neg r11d
	cmovs r11d, ecx
	test r10, r10
	je .L1424e9
	cmp qword ptr [rdi], 0
	je .L1424e9
	cmp r11d, ebx
	jb .L1424e9
	xor eax, eax
	bt r9d, 2
	mov r14d, 1
	mov ebx, dword ptr [rdi + 16]
	adc eax, 1
	test r9b, 8
	cmove r14d, eax
	mov eax, 4294967295
	xor edx, edx
	div r14d
	xor edx, edx
	div r11d
	cmp ebx, eax
	jbe .L1424f2
	lea rsi, [rip + aPngImageFinish_1]
	jmp .L14247e
.L1424e9:
	lea rsi, [rip + aPngImageFinish_2]
	jmp .L14247e
.L1424f2:
	test r9b, 8
	je .L142507
	test r8, r8
	je .L142584
	cmp dword ptr [rdi + 28], 0
	je .L142584
.L142507:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 80], ymm0
	vmovups ymmword ptr [rbp - 48], ymm0
	mov qword ptr [rbp - 96], rdi
	mov qword ptr [rbp - 88], r10
	mov dword ptr [rbp - 80], ecx
	mov qword ptr [rbp - 72], r8
	mov qword ptr [rbp - 64], rsi
	test r9b, 8
	jne .L14254a
	lea rsi, [rip + png_image_read_direct]
	lea rdx, [rbp - 96]
	mov rbx, rdi
	vzeroupper
	.byte 0x67,0xe8,0x1b,0xed,0xff,0xff
	mov r14d, eax
	jmp .L142593
.L14254a:
	lea rsi, [rip + png_image_read_colormap]
	lea rdx, [rbp - 96]
	mov rbx, rdi
	vzeroupper
	.byte 0x67,0xe8,0xff,0xec,0xff,0xff
	test eax, eax
	je .L142590
	lea rsi, [rip + png_image_read_colormapped]
	lea rdx, [rbp - 96]
	mov rdi, rbx
	.byte 0x67,0xe8,0xe7,0xec,0xff,0xff
	xor r14d, r14d
	test eax, eax
	setne r14b
	jmp .L142593
.L142584:
	lea rsi, [rip + aPngImageFinish_3]
	jmp .L14247e
.L142590:
	xor r14d, r14d
.L142593:
	mov rdi, rbx
	.byte 0x67,0xe8,0xf4,0xde,0xff,0xff
	mov eax, r14d
	jmp .L14246e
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
	.size png_image_finish_read, . - png_image_finish_read
.endif

// Builds the colour map for a colour mapped read.
.ifndef FROM_C_png_image_read_colormap
	.section .text.png_image_read_colormap,"ax",@progbits
	.globl png_image_read_colormap
	.type png_image_read_colormap,@function
png_image_read_colormap:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov rdx, qword ptr [rdi]
	mov ebx, 2
	mov r13, rdi
	mov rax, qword ptr [rdx]
	mov r14d, dword ptr [rdx + 20]
	mov r12, qword ptr [rax]
	mov eax, r14d
	and eax, 4
	cmp rax, 1
	mov qword ptr [rbp - 64], rax
	sbb ebx, 0
	movzx eax, byte ptr [r12 + 511]
	test al, 4
	jne .L142648
	cmp word ptr [r12 + 504], 0
	je .L14264e
	mov ecx, r14d
	and ecx, 1
	jne .L14264e
.L142608:
	cmp dword ptr [rbp - 64], 0
	mov r15d, 0
	mov dword ptr [rbp - 44], 0
	mov dword ptr [rbp - 52], 0
	jne .L142668
	mov rcx, qword ptr [r13 + 32]
	test rcx, rcx
	je .L14392c
	movzx r15d, byte ptr [rcx + 1]
	test r14b, 2
	jne .L142de6
	mov dword ptr [rbp - 44], r15d
	mov dword ptr [rbp - 52], r15d
	jmp .L142668
.L142648:
	test r14b, 1
	je .L142608
.L14264e:
	cmp dword ptr [rbp - 64], 0
	mov ecx, 255
	mov esi, 65535
	cmove esi, ecx
	mov r15d, esi
	mov dword ptr [rbp - 44], esi
	mov dword ptr [rbp - 52], esi
.L142668:
	movzx ecx, word ptr [r12 + 1154]
	mov qword ptr [rbp - 128], rdx
	test cl, 1
	jne .L1426ad
	cmp byte ptr [r12 + 512], 16
	jne .L142694
	mov rsi, qword ptr [rbp - 128]
	mov edx, 100000
	test byte ptr [rsi + 24], 4
	je .L142699
.L142694:
	mov edx, 45455
.L142699:
	or ecx, 1
	mov dword ptr [r12 + 1080], edx
	mov word ptr [r12 + 1154], cx
.L1426ad:
	cmp eax, 6
	ja .L14391a
	mov ecx, eax
	lea rdx, [rip + jpt_1426CD]
	mov qword ptr [rbp - 72], r13
	mov dword ptr [rbp - 48], ebx
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	test r14b, 2
	jne .L1428ca
	mov rdi, r12
	mov esi, 1
	mov edx, 4294967295
	mov ecx, 4294967295
	.byte 0x67,0xe8,0x9f,0x36,0x00,0x00
	cmp byte ptr [r12 + 511], 6
	jne .L142d88
	mov rcx, qword ptr [rbp - 128]
	test r14b, 1
	jne .L142da8
	cmp dword ptr [rcx + 28], 256
	jae .L1432d9
	jmp .L143959
	mov rax, qword ptr [rbp - 128]
	test r14b, 1
	jne .L142c4d
	test r14b, 2
	je .L142748
	cmp dword ptr [rbp - 52], r15d
	jne .L1435ba
	cmp r15d, dword ptr [rbp - 44]
	jne .L1435ba
.L142748:
	cmp dword ptr [rax + 28], 256
	jb .L14397e
	xor ebx, ebx
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L142760:
	mov rdi, r13
	mov esi, ebx
	mov edx, ebx
	mov ecx, ebx
	mov r8d, ebx
	mov r9d, 255
	mov dword ptr [rsp], 1
	call png_create_colormap_entry
	inc ebx
	cmp ebx, 256
	jne .L142760
	cmp dword ptr [rbp - 64], 0
	je .L1427e5
	mov eax, r15d
	lea rdx, [rip + png_data_3498d30]
	lea rsi, [rip + png_data_3499130]
	mov rdi, r13
	mov r8d, r15d
	mov r9d, 65535
	mov dword ptr [rsp], 2
	shl eax, 8
	sub eax, r15d
	mov ecx, eax
	and eax, 32767
	shr ecx, 15
	movzx edx, word ptr [rdx + 2*rcx]
	movzx ecx, byte ptr [rsi + rcx]
	imul ecx, eax
	shr ecx, 12
	add ecx, edx
	mov edx, r15d
	movzx ebx, ch
	mov ecx, r15d
	mov esi, ebx
	call png_create_colormap_entry
	mov r15d, ebx
.L1427e5:
	vmovd xmm0, r15d
	lea rsi, [rbp - 102]
	mov rdi, r12
	mov edx, 1
	xor ecx, ecx
	xor r8d, r8d
	mov byte ptr [rbp - 102], 0
	xor ebx, ebx
	vpbroadcastw xmm0, xmm0
	vmovq qword ptr [rbp - 100], xmm0
	.byte 0x67,0xe8,0xcf,0x31,0x00,0x00
	mov r14d, 256
	mov r15d, 256
	jmp .L143846
	movzx eax, byte ptr [r12 + 512]
	mov rdx, qword ptr [rbp - 128]
	cmp eax, 8
	ja .L142c75
	mov ecx, 1
	mov dword ptr [rbp - 56], r15d
	mov qword ptr [rbp - 88], r12
	shlx r15d, ecx, eax
	cmp r15d, dword ptr [rdx + 28]
	ja .L143935
	mov al, -1
	lea ecx, [r15 - 1]
	xor r12d, r12d
	movzx eax, al
	div cl
	mov rcx, qword ptr [rbp - 88]
	cmp word ptr [rcx + 504], 0
	je .L1434bf
	cmp dword ptr [rbp - 64], 0
	movzx esi, word ptr [rcx + 656]
	mov ecx, 255
	mov edx, 65535
	cmove edx, ecx
	xor ecx, ecx
	test r14b, 1
	cmove ecx, edx
	mov dword ptr [rbp - 72], ecx
	jmp .L1434cb
	movzx eax, word ptr [r12 + 504]
	mov rdx, qword ptr [rbp - 128]
	mov rcx, r12
	mov dword ptr [rbp - 56], r15d
	mov qword ptr [rbp - 112], rax
	test rax, rax
	je .L142fb2
	mov rdi, qword ptr [rcx + 640]
	jmp .L142fb4
.L1428ca:
	cmp eax, 6
	mov rax, qword ptr [rbp - 128]
	je .L1428e3
	cmp word ptr [r12 + 504], 0
	je .L143497
.L1428e3:
	test r14b, 1
	jne .L142df8
	cmp dword ptr [rax + 28], 243
	mov dword ptr [rbp - 56], r15d
	jbe .L143962
	mov rax, qword ptr [rbp - 64]
	shr eax, 2
	mov rdi, r13
	lea rax, [rax + 2*rax + 3]
	mov qword ptr [rbp - 112], rax
	call make_rgb_colormap
	mov r15d, dword ptr [rbp - 52]
	mov r14d, dword ptr [rbp - 56]
	mov r8d, dword ptr [rbp - 44]
	mov rdi, r13
	mov esi, eax
	xor r9d, r9d
	mov dword ptr [rsp], ebx
	mov dword ptr [rbp - 92], eax
	mov edx, r15d
	mov ecx, r14d
	call png_create_colormap_entry
	cmp dword ptr [rbp - 64], 0
	mov eax, r15d
	mov ecx, r14d
	mov esi, r14d
	je .L1429e3
	mov eax, r15d
	lea r9, [rip + png_data_3498d30]
	lea rsi, [rip + png_data_3499130]
	mov r10d, r14d
	shl eax, 8
	shl r10d, 8
	sub eax, r15d
	sub r10d, r14d
	mov ecx, eax
	and eax, 32767
	shr ecx, 15
	movzx edi, word ptr [r9 + 2*rcx]
	movzx ecx, byte ptr [rsi + rcx]
	imul ecx, eax
	shr ecx, 12
	add ecx, edi
	mov edi, r10d
	and r10d, 32767
	shr edi, 15
	movzx eax, ch
	movzx edx, byte ptr [rsi + rdi]
	movzx r8d, word ptr [r9 + 2*rdi]
	mov edi, dword ptr [rbp - 44]
	imul edx, r10d
	mov r10d, edi
	shl r10d, 8
	sub r10d, edi
	mov edi, r10d
	shr edx, 12
	and r10d, 32767
	shr edi, 15
	add edx, r8d
	movzx ebx, byte ptr [rsi + rdi]
	movzx r8d, word ptr [r9 + 2*rdi]
	movzx ecx, dh
	imul ebx, r10d
	shr ebx, 12
	add ebx, r8d
	movzx esi, bh
	mov ebx, dword ptr [rbp - 48]
.L1429e3:
	lea eax, [rax + 4*rax + 130]
	lea ecx, [rcx + 4*rcx + 130]
	mov r14d, dword ptr [rbp - 92]
	mov rdx, qword ptr [rbp - 112]
	mov r8, qword ptr [r13 + 24]
	shr eax, 8
	shr ecx, 8
	lea eax, [rax + 2*rax]
	lea eax, [rcx + 2*rax]
	lea ecx, [rsi + 4*rsi + 130]
	lea eax, [rax + 2*rax]
	shr ecx, 8
	mov edi, r14d
	lea eax, [rcx + 2*rax]
	imul edi, edx
	movzx esi, al
	imul esi, edx
	add rdi, r8
	add rsi, r8
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L143570
	mov r15d, r14d
	xor eax, eax
	mov qword ptr [rbp - 88], r12
	inc r15d
	jmp .L142a63
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L142a50:
	mov eax, dword ptr [rbp - 120]
	add eax, eax
	or eax, 127
	cmp eax, 256
	jae .L1432b1
.L142a63:
	lea rcx, [rip + png_data_3498b30]
	mov dword ptr [rbp - 120], eax
	mov eax, eax
	movzx eax, word ptr [rcx + 2*rax]
	shl eax, 7
	mov dword ptr [rbp - 136], eax
	xor eax, eax
	jmp .L142a90
.L142a80:
	mov rax, qword ptr [rbp - 112]
	add eax, eax
	or eax, 127
	cmp eax, 256
	jae .L142a50
.L142a90:
	mov eax, eax
	xor r14d, r14d
	mov qword ptr [rbp - 112], rax
	jmp .L142b08
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L142aa0:
	lea rdx, [rip + png_data_3498d30]
	lea rsi, [rip + png_data_3499130]
	mov eax, ecx
	and ecx, 32767
	shr eax, 15
	movzx edx, word ptr [rdx + 2*rax]
	movzx eax, byte ptr [rsi + rax]
	imul eax, ecx
	shr eax, 12
	add eax, edx
	movzx eax, ah
.L142acc:
	mov r8d, dword ptr [rbp - 48]
	mov r13, qword ptr [rbp - 72]
	mov ecx, ebx
	mov esi, r15d
	mov edx, r12d
	xor r9d, r9d
	mov dword ptr [rsp], r8d
	mov ebx, r8d
	mov rdi, r13
	mov r8d, eax
	call png_create_colormap_entry
	add r14d, r14d
	inc r15d
	or r14d, 127
	cmp r14d, 256
	jae .L142a80
.L142b08:
	mov esi, dword ptr [rbp - 52]
	mov rdi, r13
	mov edx, ebx
	call decode_gamma
	mov ecx, eax
	shl ecx, 7
	sub ecx, eax
	add ecx, dword ptr [rbp - 136]
	cmp dword ptr [rbp - 64], 0
	je .L142b50
	mov eax, ecx
	shl eax, 8
	add eax, ecx
	mov ecx, eax
	shr ecx, 16
	lea r12d, [rcx + rax + 32768]
	shr r12d, 16
	jmp .L142b7f
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L142b50:
	lea rdx, [rip + png_data_3498d30]
	lea rsi, [rip + png_data_3499130]
	mov eax, ecx
	and ecx, 32767
	shr eax, 15
	movzx edx, word ptr [rdx + 2*rax]
	movzx eax, byte ptr [rsi + rax]
	imul eax, ecx
	shr eax, 12
	add eax, edx
	movzx eax, ah
	mov r12d, eax
.L142b7f:
	lea rax, [rip + png_data_3498b30]
	mov rcx, qword ptr [rbp - 112]
	mov esi, dword ptr [rbp - 56]
	mov edx, dword ptr [rbp - 48]
	mov rdi, r13
	movzx ebx, word ptr [rax + 2*rcx]
	call decode_gamma
	mov ecx, eax
	shl ebx, 7
	shl ecx, 7
	sub ecx, eax
	add ecx, ebx
	cmp dword ptr [rbp - 64], 0
	je .L142bd0
	mov eax, ecx
	shl eax, 8
	add eax, ecx
	mov ecx, eax
	shr ecx, 16
	lea ebx, [rcx + rax + 32768]
	shr ebx, 16
	jmp .L142bfc
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L142bd0:
	lea rdx, [rip + png_data_3498d30]
	lea rsi, [rip + png_data_3499130]
	mov eax, ecx
	and ecx, 32767
	shr eax, 15
	movzx edx, word ptr [rdx + 2*rax]
	movzx eax, byte ptr [rsi + rax]
	imul eax, ecx
	shr eax, 12
	add eax, edx
	movzx ebx, ah
.L142bfc:
	lea rcx, [rip + png_data_3498b30]
	mov eax, r14d
	mov rdi, qword ptr [rbp - 72]
	mov esi, dword ptr [rbp - 44]
	mov edx, dword ptr [rbp - 48]
	movzx r13d, word ptr [rcx + 2*rax]
	call decode_gamma
	mov ecx, eax
	shl r13d, 7
	shl ecx, 7
	sub ecx, eax
	add ecx, r13d
	cmp dword ptr [rbp - 64], 0
	je .L142aa0
	mov eax, ecx
	shl eax, 8
	add eax, ecx
	mov ecx, eax
	shr ecx, 16
	lea eax, [rcx + rax + 32768]
	shr eax, 16
	jmp .L142acc
.L142c4d:
	cmp dword ptr [rax + 28], 255
	jbe .L14393e
	mov rdi, r13
	call make_ga_colormap
	mov r15d, eax
.L142c65:
	mov ebx, 1
	mov r14d, 231
	jmp .L143846
.L142c75:
	cmp dword ptr [rdx + 28], 256
	jb .L143947
	xor ebx, ebx
	mov qword ptr [rbp - 112], r14
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L142c90:
	mov rdi, r13
	mov esi, ebx
	mov edx, ebx
	mov ecx, ebx
	mov r8d, ebx
	mov r9d, 255
	mov dword ptr [rsp], 1
	call png_create_colormap_entry
	inc ebx
	cmp ebx, 256
	jne .L142c90
	cmp word ptr [r12 + 504], 0
	mov r14d, 256
	je .L143563
	xor r9d, r9d
	test byte ptr [rbp - 112], 1
	mov ecx, dword ptr [rbp - 48]
	mov r8d, dword ptr [rbp - 44]
	mov edx, dword ptr [rbp - 52]
	jne .L1437e4
	cmp edx, r15d
	jne .L1437d1
	cmp r15d, r8d
	jne .L1437d1
	cmp dword ptr [rbp - 64], 0
	je .L142d51
	mov eax, r8d
	lea rdx, [rip + png_data_3498d30]
	lea rsi, [rip + png_data_3499130]
	mov rdi, r13
	mov r9d, 65535
	mov dword ptr [rsp], 2
	shl eax, 8
	sub eax, r8d
	mov ecx, eax
	and eax, 32767
	shr ecx, 15
	movzx edx, word ptr [rdx + 2*rcx]
	movzx ecx, byte ptr [rsi + rcx]
	imul ecx, eax
	shr ecx, 12
	add ecx, edx
	mov edx, r8d
	movzx ebx, ch
	mov ecx, r8d
	mov esi, ebx
	call png_create_colormap_entry
	mov r8d, ebx
.L142d51:
	vmovd xmm0, r8d
	lea rsi, [rbp - 102]
	mov rdi, r12
	mov edx, 1
	xor ecx, ecx
	xor r8d, r8d
	mov byte ptr [rbp - 102], 0
	xor ebx, ebx
	vpbroadcastw xmm0, xmm0
	vmovq qword ptr [rbp - 100], xmm0
	.byte 0x67,0xe8,0x63,0x2c,0x00,0x00
	mov r15d, 256
	jmp .L143846
.L142d88:
	movzx eax, word ptr [r12 + 504]
	mov rcx, qword ptr [rbp - 128]
	test ax, ax
	je .L1432c3
	and r14d, 1
	je .L1432c3
.L142da8:
	cmp dword ptr [rcx + 28], 255
	jbe .L143950
	mov rdi, r13
	call make_ga_colormap
	mov r15d, eax
	mov r13d, 1
	mov r14d, 231
	mov ebx, 1
	cmp word ptr [r12 + 504], 0
	jne .L14381a
	jmp .L14382e
.L142de6:
	movzx esi, byte ptr [rcx]
	movzx ecx, byte ptr [rcx + 2]
	mov dword ptr [rbp - 52], esi
	mov dword ptr [rbp - 44], ecx
	jmp .L142668
.L142df8:
	cmp dword ptr [rax + 28], 243
	mov qword ptr [rbp - 88], r12
	jbe .L14396b
	mov rdi, r13
	call make_rgb_colormap
	mov rdi, r13
	mov esi, eax
	mov edx, 255
	mov ecx, 255
	mov r8d, 255
	xor r9d, r9d
	mov r15d, eax
	mov dword ptr [rsp], 1
	xor ebx, ebx
	call png_create_colormap_entry
	mov r14d, r15d
	inc r15d
.L142e40:
	mov r12d, r15d
	mov rdi, r13
	mov edx, ebx
	xor ecx, ecx
	xor r8d, r8d
	mov r9d, 128
	mov dword ptr [rsp], 1
	mov esi, r12d
	lea r15d, [r12 + 1]
	call png_create_colormap_entry
	mov rdi, r13
	mov esi, r15d
	mov edx, ebx
	xor ecx, ecx
	mov r8d, 127
	mov r9d, 128
	mov dword ptr [rsp], 1
	call png_create_colormap_entry
	lea esi, [r12 + 2]
	mov rdi, r13
	mov edx, ebx
	xor ecx, ecx
	mov r8d, 255
	mov r9d, 128
	mov dword ptr [rsp], 1
	call png_create_colormap_entry
	lea esi, [r12 + 3]
	mov rdi, r13
	mov edx, ebx
	mov ecx, 127
	xor r8d, r8d
	mov r9d, 128
	mov dword ptr [rsp], 1
	call png_create_colormap_entry
	lea esi, [r12 + 4]
	mov rdi, r13
	mov edx, ebx
	mov ecx, 127
	mov r8d, 127
	mov r9d, 128
	mov dword ptr [rsp], 1
	call png_create_colormap_entry
	lea esi, [r12 + 5]
	mov rdi, r13
	mov edx, ebx
	mov ecx, 127
	mov r8d, 255
	mov r9d, 128
	mov dword ptr [rsp], 1
	call png_create_colormap_entry
	lea esi, [r12 + 6]
	mov rdi, r13
	mov edx, ebx
	mov ecx, 255
	xor r8d, r8d
	mov r9d, 128
	mov dword ptr [rsp], 1
	call png_create_colormap_entry
	lea esi, [r12 + 7]
	mov rdi, r13
	mov edx, ebx
	mov ecx, 255
	mov r8d, 127
	mov r9d, 128
	mov dword ptr [rsp], 1
	call png_create_colormap_entry
	lea r15d, [r12 + 9]
	add r12d, 8
	mov rdi, r13
	mov edx, ebx
	mov ecx, 255
	mov r8d, 255
	mov r9d, 128
	mov dword ptr [rsp], 1
	mov esi, r12d
	call png_create_colormap_entry
	add ebx, ebx
	or ebx, 127
	cmp ebx, 256
	jb .L142e40
	mov r12, qword ptr [rbp - 88]
	jmp .L1432b9
.L142fb2:
	xor edi, edi
.L142fb4:
	mov qword ptr [rbp - 88], rcx
	movzx ecx, word ptr [rcx + 496]
	test rdi, rdi
	mov r15d, 256
	setne r12b
	test r14b, 1
	sete al
	cmp ecx, 256
	cmovb r15d, ecx
	cmp dword ptr [rdx + 28], r15d
	jb .L143911
	test cx, cx
	je .L14352b
	mov rcx, qword ptr [rbp - 88]
	and r12b, al
	mov eax, r15d
	xor esi, esi
	mov qword ptr [rbp - 72], rdi
	mov qword ptr [rbp - 136], rax
	mov byte ptr [rbp - 73], r12b
	mov rbx, qword ptr [rcx + 488]
	add rbx, 2
	jmp .L143059
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L143020:
	movzx edx, byte ptr [rbx - 2]
	movzx ecx, byte ptr [rbx - 1]
	movzx r8d, byte ptr [rbx]
	mov rdi, r13
	mov dword ptr [rsp], 3
.L143036:
	mov r14, rsi
	call png_create_colormap_entry
.L14303e:
	mov rdi, qword ptr [rbp - 72]
	inc r14
	add rbx, 3
	mov rsi, r14
	cmp qword ptr [rbp - 136], r14
	je .L14352b
.L143059:
	test rdi, rdi
	mov edx, r12d
	setne al
	cmp rsi, qword ptr [rbp - 112]
	setb cl
	and dl, cl
	cmp dl, 1
	jne .L1430a0
	movzx r14d, byte ptr [rdi + rsi]
	cmp r14d, 255
	je .L1430a0
	test r14d, r14d
	jne .L1430b8
	mov eax, dword ptr [rbp - 48]
	mov edx, dword ptr [rbp - 52]
	mov ecx, dword ptr [rbp - 56]
	mov r8d, dword ptr [rbp - 44]
	mov rdi, r13
	xor r9d, r9d
	mov dword ptr [rsp], eax
	jmp .L143036
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1430a0:
	and al, cl
	mov r9d, 255
	je .L143020
	movzx r9d, byte ptr [rdi + rsi]
	jmp .L143020
.L1430b8:
	mov qword ptr [rbp - 120], rsi
	movzx esi, byte ptr [rbx - 2]
	mov rdi, r13
	mov edx, 3
	call decode_gamma
	mov esi, dword ptr [rbp - 52]
	mov edx, dword ptr [rbp - 48]
	mov rdi, r13
	mov r12d, eax
	call decode_gamma
	imul r12d, r14d
	xor r14d, 255
	imul r14d, eax
	add r14d, r12d
	cmp dword ptr [rbp - 64], 0
	je .L143110
	mov eax, r14d
	shl eax, 8
	add eax, r14d
	mov ecx, eax
	shr ecx, 16
	lea eax, [rcx + rax + 32768]
	shr eax, 16
	jmp .L14313f
.L143110:
	lea rcx, [rip + png_data_3498d30]
	lea rdx, [rip + png_data_3499130]
	mov eax, r14d
	and r14d, 32767
	shr eax, 15
	movzx ecx, word ptr [rcx + 2*rax]
	movzx eax, byte ptr [rdx + rax]
	imul eax, r14d
	shr eax, 12
	add eax, ecx
	movzx eax, ah
.L14313f:
	mov dword ptr [rbp - 92], eax
	mov rax, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 120]
	movzx esi, byte ptr [rbx - 1]
	mov rdi, r13
	mov edx, 3
	movzx r14d, byte ptr [rax + rcx]
	call decode_gamma
	mov esi, dword ptr [rbp - 56]
	mov edx, dword ptr [rbp - 48]
	mov rdi, r13
	mov r12d, eax
	call decode_gamma
	imul r12d, r14d
	xor r14d, 255
	imul r14d, eax
	add r14d, r12d
	cmp dword ptr [rbp - 64], 0
	je .L1431a3
	mov eax, r14d
	shl eax, 8
	add eax, r14d
	mov ecx, eax
	shr ecx, 16
	lea eax, [rcx + rax + 32768]
	shr eax, 16
	jmp .L1431d2
.L1431a3:
	lea rcx, [rip + png_data_3498d30]
	lea rdx, [rip + png_data_3499130]
	mov eax, r14d
	and r14d, 32767
	shr eax, 15
	movzx ecx, word ptr [rcx + 2*rax]
	movzx eax, byte ptr [rdx + rax]
	imul eax, r14d
	shr eax, 12
	add eax, ecx
	movzx eax, ah
.L1431d2:
	mov dword ptr [rbp - 140], eax
	mov rax, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 120]
	movzx esi, byte ptr [rbx]
	mov rdi, r13
	mov edx, 3
	movzx r14d, byte ptr [rax + rcx]
	call decode_gamma
	mov esi, dword ptr [rbp - 44]
	mov edx, dword ptr [rbp - 48]
	mov rdi, r13
	mov r12d, eax
	call decode_gamma
	imul r12d, r14d
	xor r14d, 255
	imul r14d, eax
	add r14d, r12d
	cmp dword ptr [rbp - 64], 0
	je .L14324e
	mov eax, r14d
	mov rsi, qword ptr [rbp - 120]
	shl eax, 8
	add eax, r14d
	mov ecx, eax
	shr ecx, 16
	lea eax, [rcx + rax + 32768]
	mov rcx, qword ptr [rbp - 72]
	shr eax, 16
	movzx ecx, byte ptr [rcx + rsi]
	mov r9d, ecx
	shl r9d, 8
	or r9d, ecx
	jmp .L14328a
.L14324e:
	lea rcx, [rip + png_data_3498d30]
	lea rdx, [rip + png_data_3499130]
	mov eax, r14d
	mov rsi, qword ptr [rbp - 120]
	and r14d, 32767
	shr eax, 15
	movzx ecx, word ptr [rcx + 2*rax]
	movzx eax, byte ptr [rdx + rax]
	mov rdx, qword ptr [rbp - 72]
	imul eax, r14d
	movzx r9d, byte ptr [rdx + rsi]
	shr eax, 12
	add eax, ecx
	movzx eax, ah
.L14328a:
	mov ecx, dword ptr [rbp - 48]
	mov edx, dword ptr [rbp - 92]
	mov rdi, r13
	mov r8d, eax
	mov r14, rsi
	mov dword ptr [rsp], ecx
	mov ecx, dword ptr [rbp - 140]
	call png_create_colormap_entry
	movzx r12d, byte ptr [rbp - 73]
	jmp .L14303e
.L1432b1:
	mov r12, qword ptr [rbp - 88]
	mov r14d, dword ptr [rbp - 92]
.L1432b9:
	mov ebx, 4
	jmp .L143808
.L1432c3:
	cmp dword ptr [rcx + 28], 255
	jbe .L143959
	test ax, ax
	je .L14335d
.L1432d9:
	mov eax, dword ptr [r12 + 1080]
	cmp eax, 99999
	jg .L143313
	test eax, eax
	je .L14335d
	lea ecx, [rax + 4*rax]
	lea eax, [rax + 2*rcx + 2]
	cdqe
	imul rdi, rax, 1717986919
	mov rax, rdi
	sar rdi, 33
	shr rax, 63
	add edi, eax
	.byte 0x67,0xe8,0x41,0xbe,0xff,0xff
	test eax, eax
	je .L14335d
.L143313:
	xor ebx, ebx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L143320:
	mov rdi, r13
	mov esi, ebx
	mov edx, ebx
	mov ecx, ebx
	mov r8d, ebx
	mov r9d, 255
	mov dword ptr [rsp], 3
	call png_create_colormap_entry
	inc ebx
	cmp ebx, 256
	jne .L143320
	mov r13d, 3
	mov al, 1
	cmp byte ptr [r12 + 511], 6
	jne .L14339b
	jmp .L1433ab
.L14335d:
	xor ebx, ebx
	nop
.L143360:
	mov rdi, r13
	mov esi, ebx
	mov edx, ebx
	mov ecx, ebx
	mov r8d, ebx
	mov r9d, 255
	mov dword ptr [rsp], 1
	call png_create_colormap_entry
	inc ebx
	cmp ebx, 256
	jne .L143360
	mov r13d, 1
	xor eax, eax
	cmp byte ptr [r12 + 511], 6
	je .L1433ab
.L14339b:
	cmp word ptr [r12 + 504], 0
	je .L1437c1
.L1433ab:
	test al, al
	je .L1433ef
	cmp dword ptr [rbp - 64], 0
	mov edi, r15d
	jne .L1433c6
	lea rcx, [rip + png_data_3498b30]
	mov eax, r15d
	movzx edi, word ptr [rcx + 2*rax]
.L1433c6:
	mov esi, dword ptr [r12 + 1080]
	.byte 0x67,0xe8,0x3c,0xbe,0xff,0xff
	movzx eax, ax
	mov ecx, dword ptr [rbp - 48]
	mov ebx, eax
	shl ebx, 8
	sub ebx, eax
	add ebx, 32895
	mov dword ptr [rsp], ecx
	shr ebx, 16
	jmp .L143430
.L1433ef:
	cmp dword ptr [rbp - 64], 0
	je .L14344a
	mov eax, r15d
	lea rdx, [rip + png_data_3498d30]
	lea rsi, [rip + png_data_3499130]
	mov dword ptr [rsp], 2
	shl eax, 8
	sub eax, r15d
	mov ecx, eax
	and eax, 32767
	shr ecx, 15
	movzx edx, word ptr [rdx + 2*rcx]
	movzx ecx, byte ptr [rsi + rcx]
	imul ecx, eax
	shr ecx, 12
	add ecx, edx
	movzx ebx, ch
.L143430:
	mov rdi, qword ptr [rbp - 72]
	mov esi, ebx
	mov edx, r15d
	mov ecx, r15d
	mov r8d, r15d
	xor r9d, r9d
	call png_create_colormap_entry
	mov r15d, ebx
.L14344a:
	vmovd xmm0, r15d
	lea rsi, [rbp - 102]
	mov rdi, r12
	mov edx, 1
	xor ecx, ecx
	xor r8d, r8d
	mov byte ptr [rbp - 102], 0
	xor ebx, ebx
	vpbroadcastw xmm0, xmm0
	vmovq qword ptr [rbp - 100], xmm0
	.byte 0x67,0xe8,0x6a,0x25,0x00,0x00
	mov r14d, 256
	mov r15d, 256
	cmp word ptr [r12 + 504], 0
	jne .L14381a
	jmp .L14382e
.L143497:
	cmp dword ptr [rax + 28], 215
	jbe .L14398a
	mov rdi, r13
	call make_rgb_colormap
	mov r15d, eax
	mov ebx, 3
	mov r14d, 256
	jmp .L143846
.L1434bf:
	mov esi, 256
	mov dword ptr [rbp - 72], 0
.L1434cb:
	movzx eax, al
	xor ebx, ebx
	mov r14d, esi
	mov dword ptr [rbp - 64], eax
	jmp .L14350a
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1434e0:
	mov eax, dword ptr [rbp - 48]
	mov edx, dword ptr [rbp - 52]
	mov ecx, dword ptr [rbp - 56]
	mov r8d, dword ptr [rbp - 44]
	mov r9d, dword ptr [rbp - 72]
	mov rdi, r13
	mov dword ptr [rsp], eax
.L1434f7:
	call png_create_colormap_entry
	add ebx, dword ptr [rbp - 64]
	inc r12d
	mov esi, r14d
	cmp r15d, r12d
	je .L14352b
.L14350a:
	cmp esi, r12d
	je .L1434e0
	mov dword ptr [rsp], 3
	mov rdi, r13
	mov esi, r12d
	mov edx, ebx
	mov ecx, ebx
	mov r8d, ebx
	mov r9d, 255
	jmp .L1434f7
.L14352b:
	mov r12, qword ptr [rbp - 88]
	xor ebx, ebx
	mov r14d, 256
	cmp byte ptr [r12 + 512], 7
	ja .L143856
	mov rdi, r12
	.byte 0x67,0xe8,0x61,0xe5,0x00,0x00
	cmp byte ptr [r12 + 512], 9
	jae .L143861
	jmp .L14386a
.L143563:
	xor ebx, ebx
	mov r15d, 256
	jmp .L143846
.L143570:
	mov eax, dword ptr [rbp - 52]
	mov byte ptr [rbp - 102], 0
	lea rsi, [rbp - 102]
	mov rdi, r12
	mov edx, 1
	xor ecx, ecx
	xor r8d, r8d
	mov word ptr [rbp - 100], ax
	mov eax, dword ptr [rbp - 56]
	mov word ptr [rbp - 98], ax
	mov word ptr [rbp - 94], ax
	mov eax, dword ptr [rbp - 44]
	mov word ptr [rbp - 96], ax
	.byte 0x67,0xe8,0x3c,0x24,0x00,0x00
	mov eax, r14d
	mov ebx, 3
	mov r14d, 256
	mov r15d, eax
	jmp .L143846
.L1435ba:
	cmp dword ptr [rax + 28], 256
	jb .L143996
	xor esi, esi
	mov bx, 115
	mov dword ptr [rbp - 56], r15d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1435e0:
	movzx eax, bx
	mov ecx, ebx
	mov rdi, r13
	mov r9d, 255
	lea r14d, [rsi + 1]
	mov dword ptr [rsp], 1
	imul eax, eax, 7093
	shr eax, 16
	sub ecx, eax
	movzx ecx, cx
	shr ecx
	add ecx, eax
	shr ecx, 7
	mov edx, ecx
	mov r8d, ecx
	call png_create_colormap_entry
	add ebx, 256
	mov esi, r14d
	cmp r14d, 231
	jne .L1435e0
	mov r14, qword ptr [rbp - 64]
	mov ecx, dword ptr [rbp - 48]
	mov rdi, r13
	mov r15d, dword ptr [rbp - 52]
	mov ebx, dword ptr [rbp - 44]
	mov r13d, dword ptr [rbp - 56]
	mov eax, 255
	mov r9d, 65535
	mov esi, 231
	test r14d, r14d
	mov dword ptr [rsp], ecx
	mov edx, r15d
	mov ecx, r13d
	mov r8d, ebx
	cmove r9d, eax
	call png_create_colormap_entry
	mov qword ptr [rbp - 88], r12
	test r14d, r14d
	jne .L143691
	lea rcx, [rip + png_data_3498b30]
	mov eax, r15d
	movzx eax, word ptr [rcx + 2*rax]
	mov dword ptr [rbp - 52], eax
	mov eax, r13d
	movzx eax, word ptr [rcx + 2*rax]
	mov dword ptr [rbp - 56], eax
	mov eax, ebx
	movzx ebx, word ptr [rcx + 2*rax]
.L143691:
	lea r12, [rip + png_data_3498b30]
	lea r8, [rip + png_data_3498d30]
	lea r13, [rip + png_data_3499130]
	mov r15d, 232
	mov eax, 1
	mov dword ptr [rbp - 44], ebx
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1436c0:
	mov dword ptr [rbp - 120], eax
	imul eax, eax, 51
	mov ecx, 255
	xor r14d, r14d
	sub ecx, eax
	mov dword ptr [rbp - 48], eax
	mov eax, ecx
	imul eax, dword ptr [rbp - 52]
	mov qword ptr [rbp - 112], rax
	mov eax, ecx
	imul eax, dword ptr [rbp - 56]
	imul ecx, ebx
	mov dword ptr [rbp - 64], ecx
	mov qword ptr [rbp - 136], rax
.L1436f0:
	movzx edx, word ptr [r12 + r14]
	imul edx, dword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 112]
	mov r9d, 255
	mov dword ptr [rsp], 1
	add eax, edx
	mov ecx, eax
	and eax, 32767
	shr ecx, 15
	movzx esi, word ptr [r8 + 2*rcx]
	movzx ecx, byte ptr [r13 + rcx]
	imul ecx, eax
	mov rax, qword ptr [rbp - 136]
	shr ecx, 12
	add eax, edx
	add ecx, esi
	add edx, dword ptr [rbp - 64]
	mov esi, eax
	and eax, 32767
	shr esi, 15
	movzx ebx, byte ptr [r13 + rsi]
	movzx edi, word ptr [r8 + 2*rsi]
	mov esi, r15d
	lea r15d, [rsi + 1]
	imul ebx, eax
	shr ebx, 12
	add ebx, edi
	mov edi, edx
	and edx, 32767
	shr edi, 15
	movzx eax, byte ptr [r13 + rdi]
	movzx edi, word ptr [r8 + 2*rdi]
	imul eax, edx
	movzx edx, ch
	movzx ecx, bh
	mov rbx, r8
	shr eax, 12
	add eax, edi
	mov rdi, qword ptr [rbp - 72]
	movzx eax, ah
	mov r8d, eax
	call png_create_colormap_entry
	mov r8, rbx
	add r14, 102
	cmp r14, 612
	jne .L1436f0
	mov eax, dword ptr [rbp - 120]
	mov ebx, dword ptr [rbp - 44]
	inc eax
	cmp eax, 5
	jne .L1436c0
	mov r12, qword ptr [rbp - 88]
	mov r13, qword ptr [rbp - 72]
	jmp .L142c65
.L1437c1:
	xor ebx, ebx
	mov r15d, 256
	mov r14d, 256
	jmp .L14382e
.L1437d1:
	cmp dword ptr [rbp - 64], 0
	mov eax, 255
	mov r9d, 65535
	cmove r9d, eax
.L1437e4:
	mov dword ptr [rsp], ecx
	mov rdi, r13
	mov esi, 254
	mov ecx, r15d
	mov r14d, 254
	call png_create_colormap_entry
	mov r15d, 256
	mov ebx, 2
.L143808:
	mov r13d, 1
	cmp word ptr [r12 + 504], 0
	je .L14382e
.L14381a:
	test byte ptr [r12 + 511], 4
	jne .L14382e
	mov rdi, r12
	.byte 0x67,0xe8,0xb2,0x24,0x00,0x00
.L14382e:
	cmp r13d, 3
	je .L1438de
	cmp r13d, 1
	mov r13, qword ptr [rbp - 72]
	jne .L143923
.L143846:
	mov rdi, r12
	xor esi, esi
	mov edx, 220000
	.byte 0x67,0xe8,0x7a,0x22,0x00,0x00
.L143856:
	cmp byte ptr [r12 + 512], 9
	jb .L14386a
.L143861:
	mov rdi, r12
	.byte 0x67,0xe8,0x06,0x22,0x00,0x00
.L14386a:
	mov rax, qword ptr [rbp - 128]
	cmp r15d, 256
	ja .L1438f6
	cmp r15d, dword ptr [rax + 28]
	ja .L1438f6
	mov dword ptr [rax + 28], r15d
	mov eax, ebx
	lea rcx, [rip + jpt_143891]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	cmp r14d, 256
	je .L1438c6
	jmp .L1438ff
	cmp r14d, 216
	je .L1438c6
	jmp .L1438ff
	cmp r14d, 231
	je .L1438c6
	jmp .L1438ff
	cmp r14d, 254
	jne .L1438ff
	cmp r15d, 255
	jb .L1438ff
.L1438c6:
	mov dword ptr [r13 + 72], ebx
	mov eax, 1
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1438de:
	mov r13, qword ptr [rbp - 72]
	cmp byte ptr [r12 + 512], 9
	jae .L143861
	jmp .L14386a
.L1438f6:
	lea rsi, [rip + aColorMapOverfl]
	jmp .L143906
.L1438ff:
	lea rsi, [rip + aBadBackgroundI]
.L143906:
	mov rdi, r12
	.byte 0x67,0xe8,0x91,0xcf,0xff,0xff
	ud2
.L143911:
	lea rsi, [rip + aPaletteColorMa]
	jmp .L143972
.L14391a:
	lea rsi, [rip + aInvalidPngColo]
	jmp .L143906
.L143923:
	lea rsi, [rip + aBadDataOptionI]
	jmp .L143906
.L14392c:
	lea rsi, [rip + aBackgroundColo]
	jmp .L143906
.L143935:
	lea rsi, [rip + aGray8ColorMapT]
	jmp .L143972
.L14393e:
	lea rsi, [rip + aGrayAlphaColor]
	jmp .L143906
.L143947:
	lea rsi, [rip + aGray16ColorMap]
	jmp .L143906
.L143950:
	lea rsi, [rip + aRgbGaColorMapT]
	jmp .L143906
.L143959:
	lea rsi, [rip + aRgbGrayColorMa]
	jmp .L143906
.L143962:
	lea rsi, [rip + aRgbAlphaColorM]
	jmp .L143906
.L14396b:
	lea rsi, [rip + aRgbAlphaColorM_0]
.L143972:
	mov rdi, qword ptr [rbp - 88]
	.byte 0x67,0xe8,0x24,0xcf,0xff,0xff
	ud2
.L14397e:
	lea rsi, [rip + aGrayAlphaColor_0]
	jmp .L143906
.L14398a:
	lea rsi, [rip + aRgbColorMapToo]
	jmp .L143906
.L143996:
	lea rsi, [rip + aGaAlphaColorMa]
	jmp .L143906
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
	.size png_image_read_colormap, . - png_image_read_colormap
.endif

// Reads an image as colour map indexes.
.ifndef FROM_C_png_image_read_colormapped
	.section .text.png_image_read_colormapped,"ax",@progbits
	.globl png_image_read_colormapped
	.type png_image_read_colormapped,@function
png_image_read_colormapped:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rax, qword ptr [rdi]
	lea r14, [rip + png_set_keep_unknown_chunks]
	mov r15, rdi
	mov esi, 1
	xor edx, edx
	mov ecx, 4294967295
	xor r12d, r12d
	mov qword ptr [rbp - 48], rax
	mov rax, qword ptr [rax]
	mov rbx, qword ptr [rax]
	mov r13, qword ptr [rax + 8]
	mov rdi, rbx
	call r14
	lea rdx, [rip + aBkgd]
	mov rdi, rbx
	xor esi, esi
	mov ecx, 6
	call r14
	cmp dword ptr [r15 + 72], 0
	mov r14, r15
	jne .L143a1b
	mov rdi, rbx
	.byte 0x67,0xe8,0xb8,0xe0,0x00,0x00
	mov r12d, eax
.L143a1b:
	test rbx, rbx
	je .L143a50
	test byte ptr [rbx + 200], 64
	jne .L143a40
	mov rdi, rbx
	.byte 0x67,0xe8,0xfe,0xbd,0x00,0x00
	mov rdi, rbx
	mov rsi, r13
	.byte 0x67,0xe8,0x12,0x3b,0x00,0x00
	jmp .L143a50
.L143a40:
	lea rsi, [rip + aPngReadUpdateI]
	mov rdi, rbx
	.byte 0x67,0xe8,0x30,0xd3,0xff,0xff
.L143a50:
	mov eax, dword ptr [r14 + 72]
	cmp rax, 4
	ja .L143c23
	lea rcx, [rip + jpt_143A6C]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	cmp byte ptr [r13 + 37], 4
	jne .L143c23
	cmp byte ptr [r13 + 36], 8
	jne .L143c23
	cmp dword ptr [rbx + 572], 220000
	jne .L143c23
	mov rax, qword ptr [rbp - 48]
	cmp dword ptr [rax + 28], 256
	je .L143b37
	jmp .L143c23
	cmp byte ptr [r13 + 37], 6
	jne .L143c23
	cmp byte ptr [r13 + 36], 8
	jne .L143c23
	cmp dword ptr [rbx + 572], 220000
	jne .L143c23
	mov rax, qword ptr [rbp - 48]
	cmp dword ptr [rax + 28], 244
	je .L143b37
	jmp .L143c23
	movzx eax, byte ptr [r13 + 37]
	cmp eax, 3
	je .L143af4
	test eax, eax
	jne .L143c23
.L143af4:
	cmp byte ptr [r13 + 36], 8
	je .L143b37
	jmp .L143c23
	cmp byte ptr [r13 + 37], 2
	jne .L143c23
	cmp byte ptr [r13 + 36], 8
	jne .L143c23
	cmp dword ptr [rbx + 572], 220000
	jne .L143c23
	mov rax, qword ptr [rbp - 48]
	cmp dword ptr [rax + 28], 216
	jne .L143c23
.L143b37:
	mov rax, qword ptr [r14 + 8]
	movsxd r15, dword ptr [r14 + 16]
	test r15, r15
	jns .L143b54
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx + 16]
	dec ecx
	imul rcx, r15
	sub rax, rcx
.L143b54:
	mov qword ptr [r14 + 48], rax
	mov qword ptr [r14 + 56], r15
	test r12d, r12d
	je .L143bc7
	mov qword ptr [rbp - 56], r14
	jg .L143b8e
.L143b67:
	mov eax, 1
	jmp .L143c14
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L143b80:
	lea eax, [r12 - 1]
	cmp r12d, 2
	mov r12d, eax
	jl .L143b67
.L143b8e:
	mov rax, qword ptr [rbp - 48]
	mov r14d, dword ptr [rax + 16]
	test r14d, r14d
	je .L143b80
	mov rax, qword ptr [rbp - 56]
	mov r13, qword ptr [rax + 48]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L143bb0:
	mov rdi, rbx
	mov rsi, r13
	xor edx, edx
	call png_read_row
	add r13, r15
	dec r14d
	jne .L143bb0
	jmp .L143b80
.L143bc7:
	mov rdi, rbx
	mov rsi, r13
	.byte 0x67,0xe8,0xed,0x1c,0x00,0x00
	mov rdi, rbx
	mov rsi, rax
	.byte 0x67,0xe8,0x21,0xd8,0xff,0xff
	mov rdi, qword ptr [rbp - 48]
	lea rsi, [rip + png_image_read_and_map]
	mov rdx, r14
	mov r12, rax
	mov qword ptr [r14 + 40], rax
	.byte 0x67,0xe8,0x66,0xd6,0xff,0xff
	mov rdi, rbx
	mov rsi, r12
	mov r15d, eax
	mov qword ptr [r14 + 40], 0
	.byte 0x67,0xe8,0x3f,0xd7,0xff,0xff
	mov eax, r15d
.L143c14:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L143c23:
	lea rsi, [rip + aBadColorMapPro]
	mov rdi, rbx
	.byte 0x67,0xe8,0x6d,0xcc,0xff,0xff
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
	.size png_image_read_colormapped, . - png_image_read_colormapped
.endif

// Reads an image directly into the output format.
.ifndef FROM_C_png_image_read_direct
	.section .text.png_image_read_direct,"ax",@progbits
	.globl png_image_read_direct
	.type png_image_read_direct,@function
png_image_read_direct:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov rcx, qword ptr [rdi]
	mov r14, rdi
	mov rax, qword ptr [rcx]
	mov r13d, dword ptr [rcx + 20]
	mov qword ptr [rbp - 64], rcx
	mov rbx, qword ptr [rax]
	mov r15, qword ptr [rax + 8]
	mov eax, r13d
	and eax, 4
	mov qword ptr [rbp - 56], rax
	mov rdi, rbx
	.byte 0x67,0xe8,0x24,0x20,0x00,0x00
	movzx ecx, byte ptr [rbx + 511]
	mov qword ptr [rbp - 96], r14
	mov qword ptr [rbp - 112], r15
	mov eax, ecx
	and eax, 2
	test cl, 4
	jne .L143ca8
	xor ecx, ecx
	cmp word ptr [rbx + 504], 0
	setne cl
	or ecx, eax
	mov eax, ecx
	jmp .L143cab
.L143ca8:
	or eax, 1
.L143cab:
	cmp byte ptr [rbx + 512], 16
	lea r14d, [rax + 4]
	cmovne r14d, eax
	xor r12d, r12d
	mov r15d, r14d
	xor r15d, r13d
	test r15b, 2
	je .L143d00
	test r13b, 2
	jne .L143cf0
	mov r12d, r14d
	mov rdi, rbx
	mov esi, 1
	mov edx, 4294967295
	mov ecx, 4294967295
	and r12d, 1
	.byte 0x67,0xe8,0xa2,0x20,0x00,0x00
	jmp .L143cfc
.L143cf0:
	mov rdi, rbx
	.byte 0x67,0xe8,0x67,0x20,0x00,0x00
	xor r12d, r12d
.L143cfc:
	and r15d, -3
.L143d00:
	mov qword ptr [rbp - 88], r13
	test r14b, 4
	je .L143d19
	mov rax, qword ptr [rbp - 64]
	mov edx, 100000
	test byte ptr [rax + 24], 4
	je .L143d1e
.L143d19:
	mov edx, 4294967295
.L143d1e:
	mov rdi, rbx
	xor esi, esi
	.byte 0x67,0xe8,0xa7,0x1d,0x00,0x00
	mov rcx, qword ptr [rbp - 56]
	and r14d, 1
	xor r13d, r13d
	mov eax, r14d
	test ecx, ecx
	sete r13b
	cmove eax, ecx
	mov ecx, 2
	neg r13d
	or r13d, 100000
	test r15b, 64
	cmove ecx, eax
	mov dword ptr [rbp - 44], ecx
	test r12d, r12d
	je .L143db6
	mov edx, dword ptr [rbx + 1080]
	lea rdi, [rbp - 100]
	mov esi, r13d
	mov ecx, 100000
	.byte 0x67,0xe8,0x6a,0xaf,0xff,0xff
	test eax, eax
	je .L143d87
	mov edi, dword ptr [rbp - 100]
	.byte 0x67,0xe8,0xcd,0xb3,0xff,0xff
	test eax, eax
	je .L143db6
.L143d87:
	mov ecx, dword ptr [rbp - 44]
	xor eax, eax
	xor r12d, r12d
	cmp ecx, 1
	sete r12b
	cmove ecx, eax
	inc r12d
	mov dword ptr [rbp - 44], ecx
	test r15b, 4
	je .L143dbf
.L143da5:
	cmp dword ptr [rbp - 56], 0
	je .L143e27
	mov rdi, rbx
	.byte 0x67,0xe8,0x6c,0x1f,0x00,0x00
	jmp .L143e30
.L143db6:
	xor r12d, r12d
	test r15b, 4
	jne .L143da5
.L143dbf:
	and r15d, -65
	test r15b, 1
	je .L143e3a
.L143dc9:
	test r14d, r14d
	jne .L143e0a
	cmp dword ptr [rbp - 56], 0
	mov eax, 255
	mov esi, 65535
	mov ecx, r15d
	mov rdi, rbx
	cmove esi, eax
	mov rax, qword ptr [rbp - 88]
	and eax, 32
	and ecx, -97
	mov edx, eax
	shr edx, 5
	xor edx, 1
	test eax, eax
	cmovne r15d, ecx
	.byte 0x67,0xe8,0xed,0xdc,0x00,0x00
	xor eax, eax
	mov r14d, r12d
	jmp .L143e1b
.L143e0a:
	test r12d, r12d
	je .L14412d
	xor eax, eax
	mov r14d, 2
.L143e1b:
	mov esi, dword ptr [rbp - 44]
.L143e1e:
	and r15d, -2
	mov dword ptr [rbp - 48], eax
	jmp .L143e47
.L143e27:
	mov rdi, rbx
	.byte 0x67,0xe8,0x40,0x1c,0x00,0x00
.L143e30:
	and r15d, -69
	test r15b, 1
	jne .L143dc9
.L143e3a:
	mov esi, dword ptr [rbp - 44]
	mov dword ptr [rbp - 48], 0
	mov r14d, r12d
.L143e47:
	mov rdi, rbx
	mov edx, r13d
	.byte 0x67,0xe8,0x7d,0x1c,0x00,0x00
	test r15b, 16
	jne .L143e65
	mov r12, qword ptr [rbp - 88]
	test r15b, 32
	jne .L143e88
	jmp .L143ea7
.L143e65:
	mov r12, qword ptr [rbp - 88]
	test r12b, 2
	jne .L143e75
	and r12d, -19
	jmp .L143e7e
.L143e75:
	mov rdi, rbx
	.byte 0x67,0xe8,0x02,0xdc,0x00,0x00
.L143e7e:
	and r15d, -17
	test r15b, 32
	je .L143ea7
.L143e88:
	test r12b, 1
	jne .L143e94
	and r12d, -34
	jmp .L143ea3
.L143e94:
	cmp r14d, 2
	je .L143ea3
	mov rdi, rbx
	.byte 0x67,0xe8,0xfd,0xdc,0x00,0x00
.L143ea3:
	and r15d, -33
.L143ea7:
	cmp dword ptr [rbp - 56], 0
	je .L143eb6
	mov rdi, rbx
	.byte 0x67,0xe8,0xda,0xdb,0x00,0x00
.L143eb6:
	mov dword ptr [rbp - 44], r14d
	test r15d, r15d
	jne .L1441b4
	lea r14, [rip + png_set_keep_unknown_chunks]
	mov rdi, rbx
	mov esi, 1
	xor edx, edx
	mov ecx, 4294967295
	xor r13d, r13d
	call r14
	lea rdx, [rip + aBkgd]
	mov rdi, rbx
	xor esi, esi
	mov ecx, 6
	call r14
	mov r14d, dword ptr [rbp - 44]
	mov r15, qword ptr [rbp - 112]
	cmp r14d, 2
	je .L143f13
	cmp dword ptr [rbp - 48], 0
	jne .L143f13
	mov rdi, rbx
	.byte 0x67,0xe8,0xc0,0xdb,0x00,0x00
	mov r13d, eax
.L143f13:
	test byte ptr [rbx + 200], 64
	jne .L143f33
	mov rdi, rbx
	.byte 0x67,0xe8,0x0b,0xb9,0x00,0x00
	mov rdi, rbx
	mov rsi, r15
	.byte 0x67,0xe8,0x1f,0x36,0x00,0x00
	jmp .L143f43
.L143f33:
	lea rsi, [rip + aPngReadUpdateI]
	mov rdi, rbx
	.byte 0x67,0xe8,0x3d,0xce,0xff,0xff
.L143f43:
	movzx ecx, byte ptr [r15 + 37]
	mov r8d, dword ptr [rbp - 48]
	mov eax, ecx
	and eax, 2
	test cl, 4
	jne .L143f67
	test r8d, r8d
	je .L143f82
	lea rsi, [rip + aPngImageReadAl]
	jmp .L1441cd
.L143f67:
	test r8d, r8d
	jne .L143f82
	mov ecx, r14d
	mov edx, r12d
	xor esi, esi
	xor ecx, 2
	and edx, 1
	or edx, ecx
	setne sil
	or eax, esi
.L143f82:
	mov rdi, r12
	mov ecx, edi
	and ecx, 64
	cmp byte ptr [r15 + 36], 16
	lea edx, [rax + rcx]
	lea eax, [rax + rcx + 4]
	mov ecx, dword ptr [rbx + 204]
	cmovne eax, edx
	mov edx, ecx
	shl edx, 4
	and edx, 16
	test dil, 32
	lea esi, [rdx + rax]
	lea eax, [rdx + rax + 32]
	mov edx, eax
	cmove edx, esi
	cmp r14d, 2
	cmovne edx, esi
	test ecx, 131072
	jne .L143fde
	test ecx, 16777216
	jne .L143fd2
	mov eax, edx
	jmp .L143fe8
.L143fd2:
	test byte ptr [rbx + 200], -128
	cmovne eax, edx
	jne .L143fe8
.L143fde:
	cmp r14d, 2
	je .L1441c6
.L143fe8:
	cmp eax, r12d
	jne .L1441bd
	mov r12, qword ptr [rbp - 96]
	mov rdx, qword ptr [rbp - 56]
	movsxd rcx, dword ptr [r12 + 16]
	mov rax, qword ptr [r12 + 8]
	shr edx, 2
	shlx r14, rcx, rdx
	test rcx, rcx
	jns .L144020
	mov rcx, qword ptr [rbp - 64]
	mov ecx, dword ptr [rcx + 16]
	dec ecx
	imul rcx, r14
	sub rax, rcx
.L144020:
	mov qword ptr [r12 + 48], rax
	mov qword ptr [r12 + 56], r14
	test r8d, r8d
	je .L14405b
	mov rdi, rbx
	mov rsi, r15
	.byte 0x67,0xe8,0x85,0x18,0x00,0x00
	mov rdi, rbx
	mov rsi, rax
	.byte 0x67,0xe8,0xb9,0xd3,0xff,0xff
	mov r13, rax
	mov qword ptr [r12 + 40], rax
	lea rsi, [rip + png_image_read_composite]
	jmp .L1440ee
.L14405b:
	cmp dword ptr [rbp - 44], 2
	je .L1440c7
	mov r15d, 1
	test r13d, r13d
	jg .L144091
	jmp .L144113
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L144080:
	lea eax, [r13 - 1]
	cmp r13d, 2
	mov r13d, eax
	jl .L144125
.L144091:
	mov rax, qword ptr [rbp - 64]
	mov r12d, dword ptr [rax + 16]
	test r12d, r12d
	je .L144080
	mov rax, qword ptr [rbp - 96]
	mov r15, qword ptr [rax + 48]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1440b0:
	mov rdi, rbx
	mov rsi, r15
	xor edx, edx
	call png_read_row
	add r15, r14
	dec r12d
	jne .L1440b0
	jmp .L144080
.L1440c7:
	mov rdi, rbx
	mov rsi, r15
	.byte 0x67,0xe8,0xed,0x17,0x00,0x00
	mov rdi, rbx
	mov rsi, rax
	.byte 0x67,0xe8,0x21,0xd3,0xff,0xff
	mov r13, rax
	lea rsi, [rip + png_image_read_background]
	mov qword ptr [r12 + 40], rax
.L1440ee:
	mov rdi, qword ptr [rbp - 64]
	mov rdx, r12
	.byte 0x67,0xe8,0x65,0xd1,0xff,0xff
	mov rdi, rbx
	mov rsi, r13
	mov r15d, eax
	mov qword ptr [r12 + 40], 0
	.byte 0x67,0xe8,0x3d,0xd2,0xff,0xff
.L144113:
	mov eax, r15d
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L144125:
	mov r15d, 1
	jmp .L144113
.L14412d:
	cmp dword ptr [rbp - 56], 0
	mov edx, dword ptr [rbp - 44]
	je .L14414f
	mov rdi, rbx
	mov r14d, edx
	.byte 0x67,0xe8,0x5e,0x19,0x00,0x00
	mov esi, r14d
	xor r14d, r14d
	xor eax, eax
	jmp .L143e1e
.L14414f:
	mov rax, qword ptr [rbp - 96]
	mov rax, qword ptr [rax + 32]
	test rax, rax
	je .L1441a2
	mov byte ptr [rbp - 74], 0
	mov r12d, edx
	lea rsi, [rbp - 74]
	mov rdi, rbx
	mov edx, 1
	xor r8d, r8d
	xor r14d, r14d
	movzx ecx, byte ptr [rax]
	mov word ptr [rbp - 72], cx
	movzx ecx, byte ptr [rax + 1]
	mov word ptr [rbp - 70], cx
	movzx eax, byte ptr [rax + 2]
	mov word ptr [rbp - 68], ax
	mov word ptr [rbp - 66], cx
	xor ecx, ecx
	.byte 0x67,0xe8,0x48,0x18,0x00,0x00
	mov esi, r12d
	xor eax, eax
	jmp .L143e1e
.L1441a2:
	mov eax, 1
	xor r14d, r14d
	mov esi, 2
	jmp .L143e1e
.L1441b4:
	lea rsi, [rip + aPngReadImageUn]
	jmp .L1441cd
.L1441bd:
	lea rsi, [rip + aPngReadImageIn]
	jmp .L1441cd
.L1441c6:
	lea rsi, [rip + aUnexpectedAlph]
.L1441cd:
	mov rdi, rbx
	.byte 0x67,0xe8,0xca,0xc6,0xff,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_image_read_direct, . - png_image_read_direct
.endif

// Writes one colour map entry.
.ifndef FROM_C_png_create_colormap_entry
	.section .text.png_create_colormap_entry,"ax",@progbits
	.globl png_create_colormap_entry
	.type png_create_colormap_entry,@function
png_create_colormap_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r11, qword ptr [rdi]
	mov ebx, r8d
	mov r15, rdi
	mov qword ptr [rbp - 48], rcx
	mov r13d, dword ptr [r11 + 20]
	test r13b, 2
	jne .L144216
	mov eax, edx
	xor eax, ecx
	xor ecx, ebx
	or ecx, eax
	setne r8b
	jmp .L144219
.L144216:
	xor r8d, r8d
.L144219:
	cmp esi, 256
	jae .L144827
	mov r12d, r13d
	mov eax, dword ptr [rbp + 16]
	and r12d, 4
	shr r12d, 2
	inc r12d
	cmp eax, 3
	jne .L1442f1
	mov eax, dword ptr [r15 + 64]
	test eax, eax
	jne .L1442f1
	mov rax, qword ptr [r11]
	mov qword ptr [rbp - 80], r15
	mov dword ptr [rbp - 64], r8d
	mov qword ptr [rbp - 88], rdx
	mov dword ptr [rbp - 60], esi
	mov dword ptr [rbp - 56], r9d
	mov qword ptr [rbp - 72], r11
	mov rax, qword ptr [rax]
	mov r15d, dword ptr [rax + 1080]
	mov edi, r15d
	.byte 0x67,0xe8,0xd8,0xae,0xff,0xff
	test eax, eax
	je .L14456f
	cmp r15d, 99999
	jg .L1442bf
	test r15d, r15d
	je .L144803
	lea eax, [r15 + 4*r15]
	lea eax, [r15 + 2*rax + 2]
	cdqe
	imul rdi, rax, 1717986919
	mov rax, rdi
	sar rdi, 33
	shr rax, 63
	add edi, eax
	.byte 0x67,0xe8,0x99,0xae,0xff,0xff
	test eax, eax
	je .L144803
.L1442bf:
	mov rax, qword ptr [rbp - 80]
	mov edi, r15d
	mov dword ptr [rax + 64], 3
	mov r15, rax
	.byte 0x67,0xe8,0x3a,0xae,0xff,0xff
	mov dword ptr [r15 + 68], eax
	mov r9d, dword ptr [rbp - 56]
	mov esi, dword ptr [rbp - 60]
	mov rdx, qword ptr [rbp - 88]
	mov r11, qword ptr [rbp - 72]
	mov r8d, dword ptr [rbp - 64]
	mov eax, dword ptr [r15 + 64]
.L1442f1:
	lea ecx, [rax - 1]
	cmp ecx, 3
	ja .L14464b
	lea rax, [rip + jpt_14430B]
	movsxd rcx, dword ptr [rax + 4*rcx]
	add rcx, rax
	jmp rcx
.L14430d:
	mov rdi, rdx
	test r13b, 4
	mov edx, r8d
	mov eax, 1
	sete cl
	xor dl, 1
	test cl, dl
	jne .L1444b3
	lea rcx, [rip + png_data_3498b30]
	mov eax, edi
	movzx edx, word ptr [rcx + 2*rax]
	mov eax, dword ptr [rbp - 48]
	movzx r14d, word ptr [rcx + 2*rax]
	mov eax, ebx
	movzx ebx, word ptr [rcx + 2*rax]
	jmp .L1445a9
	mov r14, qword ptr [rbp - 48]
	test r8b, r8b
	jne .L1445bb
.L144357:
	mov eax, 2
	mov qword ptr [rbp - 48], r14
	test r13b, 4
	jne .L14464b
	mov rax, rdx
	shl edx, 8
	lea rcx, [rip + png_data_3499130]
	lea r10, [rip + png_data_3498d30]
	mov r14, qword ptr [rbp - 48]
	sub edx, eax
	mov edi, edx
	and edx, 32767
	shr edi, 15
	movzx eax, byte ptr [rcx + rdi]
	movzx r8d, word ptr [r10 + 2*rdi]
	imul eax, edx
	shr eax, 12
	add eax, r8d
	movzx eax, ah
	mov r8, rax
	mov eax, r14d
	shl eax, 8
	sub eax, r14d
	mov r14d, ebx
	mov edx, eax
	and eax, 32767
	shl r14d, 8
	shr edx, 15
	sub r14d, ebx
	movzx edi, word ptr [r10 + 2*rdx]
	movzx edx, byte ptr [rcx + rdx]
	imul edx, eax
	shr edx, 12
	add edx, edi
	movzx eax, dh
	mov edx, r14d
	and r14d, 32767
	shr edx, 15
	mov qword ptr [rbp - 48], rax
	mov eax, 1
	movzx ecx, byte ptr [rcx + rdx]
	movzx edi, word ptr [r10 + 2*rdx]
	mov rdx, r8
	imul ecx, r14d
	shr ecx, 12
	add ecx, edi
	mov edi, r9d
	shl edi, 8
	movzx ebx, ch
	sub edi, r9d
	add edi, 32895
	shr edi, 16
	mov r9d, edi
	jmp .L14464b
	mov qword ptr [rbp - 80], r15
	mov r15d, dword ptr [r15 + 68]
	lea r14, [rip + png_gamma_16bit_correct]
	test r13b, 4
	mov edi, edx
	mov dword ptr [rbp - 60], esi
	mov qword ptr [rbp - 72], r11
	mov dword ptr [rbp - 56], r9d
	mov dword ptr [rbp - 64], r8d
	sete byte ptr [rbp - 49]
	shl edi, 8
	add edi, edx
	mov esi, r15d
	call r14
	mov rcx, r14
	mov r14, qword ptr [rbp - 48]
	movzx eax, ax
	mov esi, r15d
	mov qword ptr [rbp - 88], rax
	mov edi, r14d
	shl edi, 8
	add edi, r14d
	mov r14, rcx
	call rcx
	mov edi, ebx
	movzx eax, ax
	mov esi, r15d
	shl edi, 8
	mov qword ptr [rbp - 48], rax
	add edi, ebx
	call r14
	mov r8d, dword ptr [rbp - 64]
	movzx ebx, ax
	mov eax, r8d
	xor al, 1
	test byte ptr [rbp - 49], al
	jne .L1444bb
	mov r9d, dword ptr [rbp - 56]
	mov esi, dword ptr [rbp - 60]
	mov r14, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 88]
	mov r15, qword ptr [rbp - 80]
	mov r11, qword ptr [rbp - 72]
	jmp .L1445a9
.L1444b3:
	mov rdx, rdi
	jmp .L14464b
.L1444bb:
	mov rax, qword ptr [rbp - 88]
	lea rcx, [rip + png_data_3499130]
	lea r8, [rip + png_data_3498d30]
	mov r9d, ebx
	mov r15, qword ptr [rbp - 80]
	mov r11, qword ptr [rbp - 72]
	shl r9d, 8
	sub r9d, ebx
	mov edx, eax
	shl edx, 8
	sub edx, eax
	mov esi, edx
	and edx, 32767
	shr esi, 15
	movzx eax, byte ptr [rcx + rsi]
	movzx edi, word ptr [r8 + 2*rsi]
	imul eax, edx
	mov rdx, qword ptr [rbp - 48]
	shr eax, 12
	mov r10d, edx
	add eax, edi
	shl r10d, 8
	movzx edi, ah
	sub r10d, edx
	mov edx, r10d
	and r10d, 32767
	shr edx, 15
	movzx esi, word ptr [r8 + 2*rdx]
	movzx edx, byte ptr [rcx + rdx]
	imul edx, r10d
	shr edx, 12
	add edx, esi
	movzx eax, dh
	mov edx, r9d
	and r9d, 32767
	shr edx, 15
	mov qword ptr [rbp - 48], rax
	mov eax, 1
	movzx ecx, byte ptr [rcx + rdx]
	movzx esi, word ptr [r8 + 2*rdx]
	mov rdx, rdi
	imul ecx, r9d
	mov r9d, dword ptr [rbp - 56]
	shr ecx, 12
	add ecx, esi
	mov esi, dword ptr [rbp - 60]
	movzx ebx, ch
	jmp .L14464b
.L14456f:
	mov r15, qword ptr [rbp - 80]
	mov r9d, dword ptr [rbp - 56]
	mov esi, dword ptr [rbp - 60]
	mov rdx, qword ptr [rbp - 88]
	mov r11, qword ptr [rbp - 72]
	mov r8d, dword ptr [rbp - 64]
	mov dword ptr [r15 + 64], 4
	mov r14, qword ptr [rbp - 48]
	mov eax, edx
	mov ecx, ebx
	shl eax, 8
	shl ecx, 8
	add edx, eax
	add ebx, ecx
	mov eax, r14d
	shl eax, 8
	add r14d, eax
.L1445a9:
	mov eax, r9d
	shl eax, 8
	add r9d, eax
	test r8b, r8b
	je .L144357
.L1445bb:
	imul eax, edx, 6968
	imul ecx, r14d, 23434
	imul ebx, ebx, 2366
	add ecx, eax
	add ebx, ecx
	test r13b, 4
	je .L1445e8
	add ebx, 16384
	mov eax, 2
	shr ebx, 15
	jmp .L144643
.L1445e8:
	sub ebx, -128
	lea rdx, [rip + png_data_3499130]
	lea rcx, [rip + png_data_3498d30]
	mov eax, ebx
	and ebx, 4294967040
	shr eax, 8
	sub ebx, eax
	mov eax, 3847
	add ebx, 64
	bextr eax, ebx, eax
	shr ebx, 22
	movzx edx, byte ptr [rdx + rbx]
	movzx ecx, word ptr [rcx + 2*rbx]
	imul edx, eax
	mov eax, 1
	shr edx, 12
	add edx, ecx
	movzx ebx, dh
	mov edx, r9d
	shl edx, 8
	sub edx, r9d
	add edx, 32895
	shr edx, 16
	mov r9d, edx
.L144643:
	mov ecx, ebx
	mov edx, ebx
	mov qword ptr [rbp - 48], rcx
.L14464b:
	cmp eax, r12d
	jne .L144833
	mov edi, dword ptr [r11 + 20]
	mov r10, rdx
	xor edx, edx
	mov eax, edi
	mov ecx, edi
	and eax, 33
	cmp eax, 33
	sete dl
	and edi, 3
	shr ecx, 3
	lea r8d, [rdi + 1]
	and ecx, 2
	imul r8d, esi
	mov rsi, qword ptr [r15 + 24]
	test r13b, 4
	je .L1446dd
	mov edi, edi
	lea r11, [rip + jpt_144699]
	lea rsi, [rsi + 2*r8]
	movsxd rdi, dword ptr [r11 + 4*rdi]
	add rdi, r11
	jmp rdi
	xor edx, 1
	mov word ptr [rsi + 2*rdx], r9w
	cmp r9d, 65534
	ja .L1447b5
	test r9d, r9d
	je .L1447e4
	mov r14, qword ptr [rbp - 48]
	mov ecx, 2147516417
	imul r14d, r9d
	add r14d, 32767
	imul rcx, r14
	shr rcx, 47
	mov r14d, ecx
	jmp .L1447e7
.L1446dd:
	mov edi, edi
	lea r11, [rip + jpt_1446F0]
	add rsi, r8
	movsxd rdi, dword ptr [r11 + 4*rdi]
	add rdi, r11
	jmp rdi
	mov ecx, edx
	xor rcx, 1
	mov byte ptr [rsi + rcx], r9b
	xor ecx, ecx
	cmp eax, 33
	mov rax, qword ptr [rbp - 48]
	sete cl
	mov byte ptr [rsi + rcx], al
	jmp .L1447f4
	xor edi, edi
	cmp eax, 33
	setne dil
	add edi, edi
	lea edi, [rdi + 2*rdi]
	mov word ptr [rsi + rdi], r9w
	cmp r9d, 65534
	ja .L144778
	test r9d, r9d
	je .L1447bb
	mov r14, qword ptr [rbp - 48]
	imul ebx, r9d
	imul r10d, r9d
	mov edi, 2147516417
	add ebx, 32767
	add r10d, 32767
	imul r14d, r9d
	imul rbx, rdi
	imul r10, rdi
	add r14d, 32767
	imul r14, rdi
	shr rbx, 47
	shr r10, 47
	shr r14, 47
	jmp .L1447c3
.L144778:
	mov r14, qword ptr [rbp - 48]
	jmp .L1447c3
	xor edi, edi
	cmp eax, 33
	setne dil
	lea rdi, [rdi + 2*rdi]
	mov byte ptr [rsi + rdi], r9b
	xor edi, edi
	cmp eax, 33
	mov eax, edx
	sete dil
	or rax, rcx
	mov rcx, rax
	xor rcx, 2
	mov byte ptr [rsi + rcx], bl
	mov rcx, qword ptr [rbp - 48]
	mov byte ptr [rdi + rsi + 1], cl
	mov byte ptr [rsi + rax], r10b
	jmp .L1447f4
.L1447b5:
	mov r14, qword ptr [rbp - 48]
	jmp .L1447e7
.L1447bb:
	xor ebx, ebx
	xor r14d, r14d
	xor r10d, r10d
.L1447c3:
	xor edi, edi
	cmp eax, 33
	sete dil
	or ecx, edx
	mov eax, ecx
	xor eax, 2
	mov word ptr [rsi + 2*rax], bx
	mov word ptr [rsi + 2*rdi + 2], r14w
	mov word ptr [rsi + 2*rcx], r10w
	jmp .L1447f4
.L1447e4:
	xor r14d, r14d
.L1447e7:
	xor ecx, ecx
	cmp eax, 33
	sete cl
	mov word ptr [rsi + 2*rcx], r14w
.L1447f4:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L144803:
	mov r15, qword ptr [rbp - 80]
	mov r9d, dword ptr [rbp - 56]
	mov esi, dword ptr [rbp - 60]
	mov rdx, qword ptr [rbp - 88]
	mov r11, qword ptr [rbp - 72]
	mov r8d, dword ptr [rbp - 64]
	mov dword ptr [r15 + 64], 1
	jmp .L14430d
.L144827:
	mov rax, qword ptr [r11]
	lea rsi, [rip + aColorMapIndexO]
	jmp .L14483d
.L144833:
	mov rax, qword ptr [r11]
	lea rsi, [rip + aBadEncodingInt]
.L14483d:
	mov rdi, qword ptr [rax]
	.byte 0x67,0xe8,0x5a,0xc0,0xff,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_create_colormap_entry, . - png_create_colormap_entry
.endif

// Fills a gray with alpha colour map.
.ifndef FROM_C_make_ga_colormap
	.section .text.make_ga_colormap,"ax",@progbits
	.globl make_ga_colormap
	.type make_ga_colormap,@function
make_ga_colormap:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	xor esi, esi
	mov r14w, 115
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L144870:
	movzx eax, r14w
	mov ecx, r14d
	mov rdi, rbx
	mov r9d, 255
	lea r15d, [rsi + 1]
	mov dword ptr [rsp], 1
	imul eax, eax, 7093
	shr eax, 16
	sub ecx, eax
	movzx ecx, cx
	shr ecx
	add ecx, eax
	shr ecx, 7
	mov edx, ecx
	mov r8d, ecx
	call png_create_colormap_entry
	add r14d, 256
	mov esi, r15d
	cmp r15d, 231
	jne .L144870
	mov rdi, rbx
	mov esi, 231
	mov edx, 255
	mov ecx, 255
	mov r8d, 255
	xor r9d, r9d
	mov dword ptr [rsp], 1
	call png_create_colormap_entry
	mov r15d, 232
	mov r14d, 51
.L1448f0:
	mov rdi, rbx
	mov esi, r15d
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	mov r9d, r14d
	mov dword ptr [rsp], 1
	call png_create_colormap_entry
	lea esi, [r15 + 1]
	mov rdi, rbx
	mov edx, 51
	mov ecx, 51
	mov r8d, 51
	mov r9d, r14d
	mov dword ptr [rsp], 1
	call png_create_colormap_entry
	lea esi, [r15 + 2]
	mov rdi, rbx
	mov edx, 102
	mov ecx, 102
	mov r8d, 102
	mov r9d, r14d
	mov dword ptr [rsp], 1
	call png_create_colormap_entry
	lea esi, [r15 + 3]
	mov rdi, rbx
	mov edx, 153
	mov ecx, 153
	mov r8d, 153
	mov r9d, r14d
	mov dword ptr [rsp], 1
	call png_create_colormap_entry
	lea esi, [r15 + 4]
	mov rdi, rbx
	mov edx, 204
	mov ecx, 204
	mov r8d, 204
	mov r9d, r14d
	mov dword ptr [rsp], 1
	call png_create_colormap_entry
	lea esi, [r15 + 5]
	mov rdi, rbx
	mov edx, 255
	mov ecx, 255
	mov r8d, 255
	mov r9d, r14d
	mov dword ptr [rsp], 1
	call png_create_colormap_entry
	lea eax, [r15 + 6]
	add r14d, 51
	cmp r15d, 250
	mov r15d, eax
	jne .L1448f0
	mov eax, 256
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
	int3
	int3
	int3
	int3
	int3
	int3
	.size make_ga_colormap, . - make_ga_colormap
.endif

// Fills the 216 colour cube.
.ifndef FROM_C_make_rgb_colormap
	.section .text.make_rgb_colormap,"ax",@progbits
	.globl make_rgb_colormap
	.type make_rgb_colormap,@function
make_rgb_colormap:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	xor eax, eax
	xor r13d, r13d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L144a20:
	imul r14d, eax, 51
	xor r15d, r15d
	mov dword ptr [rbp - 44], eax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L144a30:
	mov r12d, r13d
	mov rdi, rbx
	mov edx, r14d
	mov ecx, r15d
	xor r8d, r8d
	mov r9d, 255
	mov dword ptr [rsp], 1
	mov esi, r12d
	lea r13d, [r12 + 1]
	call png_create_colormap_entry
	mov rdi, rbx
	mov esi, r13d
	mov edx, r14d
	mov ecx, r15d
	mov r8d, 51
	mov r9d, 255
	mov dword ptr [rsp], 1
	call png_create_colormap_entry
	lea esi, [r12 + 2]
	mov rdi, rbx
	mov edx, r14d
	mov ecx, r15d
	mov r8d, 102
	mov r9d, 255
	mov dword ptr [rsp], 1
	call png_create_colormap_entry
	lea esi, [r12 + 3]
	mov rdi, rbx
	mov edx, r14d
	mov ecx, r15d
	mov r8d, 153
	mov r9d, 255
	mov dword ptr [rsp], 1
	call png_create_colormap_entry
	lea esi, [r12 + 4]
	mov rdi, rbx
	mov edx, r14d
	mov ecx, r15d
	mov r8d, 204
	mov r9d, 255
	mov dword ptr [rsp], 1
	call png_create_colormap_entry
	lea r13d, [r12 + 6]
	add r12d, 5
	mov rdi, rbx
	mov edx, r14d
	mov ecx, r15d
	mov r8d, 255
	mov r9d, 255
	mov dword ptr [rsp], 1
	mov esi, r12d
	call png_create_colormap_entry
	add r15d, 51
	cmp r15d, 306
	jne .L144a30
	mov eax, dword ptr [rbp - 44]
	inc eax
	cmp eax, 6
	jne .L144a20
	mov eax, r13d
	add rsp, 24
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
	.size make_rgb_colormap, . - make_rgb_colormap
.endif

// Converts a component to linear according to its encoding.
.ifndef FROM_C_decode_gamma
	.section .text.decode_gamma,"ax",@progbits
	.globl decode_gamma
	.type decode_gamma,@function
decode_gamma:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, esi
	mov r14, rdi
	cmp edx, 3
	jne .L144b68
	mov edx, dword ptr [r14 + 64]
.L144b68:
	test edx, edx
	jne .L144be1
	mov rax, qword ptr [r14]
	mov rax, qword ptr [rax]
	mov rax, qword ptr [rax]
	mov r15d, dword ptr [rax + 1080]
	mov edi, r15d
	.byte 0x67,0xe8,0xcb,0xa5,0xff,0xff
	test eax, eax
	je .L144c0e
	cmp r15d, 99999
	jg .L144bc8
	test r15d, r15d
	je .L144c1f
	lea eax, [r15 + 4*r15]
	lea eax, [r15 + 2*rax + 2]
	cdqe
	imul rdi, rax, 1717986919
	mov rax, rdi
	sar rdi, 33
	shr rax, 63
	add edi, eax
	.byte 0x67,0xe8,0x8c,0xa5,0xff,0xff
	test eax, eax
	je .L144c1f
.L144bc8:
	mov edi, r15d
	mov dword ptr [r14 + 64], 3
	.byte 0x67,0xe8,0x37,0xa5,0xff,0xff
	mov dword ptr [r14 + 68], eax
	mov edx, dword ptr [r14 + 64]
.L144be1:
	dec edx
	cmp edx, 3
	ja .L144c41
	lea rax, [rip + jpt_144BF6]
	movsxd rcx, dword ptr [rax + 4*rdx]
	add rcx, rax
	jmp rcx
	mov esi, dword ptr [r14 + 68]
	mov edi, ebx
	shl edi, 8
	add edi, ebx
	.byte 0x67,0xe8,0x07,0xa6,0xff,0xff
	movzx ebx, ax
	jmp .L144c34
.L144c0e:
	mov dword ptr [r14 + 64], 4
	mov eax, ebx
	shl eax, 8
	add ebx, eax
	jmp .L144c34
.L144c1f:
	mov dword ptr [r14 + 64], 1
	lea rcx, [rip + png_data_3498b30]
	mov eax, ebx
	movzx ebx, word ptr [rcx + 2*rax]
.L144c34:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L144c41:
	mov rax, qword ptr [r14]
	lea rsi, [rip + aUnexpectedEnco]
	mov rax, qword ptr [rax]
	mov rdi, qword ptr [rax]
	.byte 0x67,0xe8,0x49,0xbc,0xff,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size decode_gamma, . - decode_gamma
.endif

// Reads rows and maps pixels to colour map indexes.
.ifndef FROM_C_png_image_read_and_map
	.section .text.png_image_read_and_map,"ax",@progbits
	.globl png_image_read_and_map
	.type png_image_read_and_map,@function
png_image_read_and_map:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov rax, qword ptr [rdi]
	mov qword ptr [rbp - 88], rdi
	mov dword ptr [rbp - 48], 1
	mov rcx, qword ptr [rax]
	mov rcx, qword ptr [rcx]
	mov qword ptr [rbp - 64], rcx
	movzx ecx, byte ptr [rcx + 508]
	test ecx, ecx
	je .L144ca4
	cmp ecx, 1
	jne .L14501b
	mov dword ptr [rbp - 48], 7
.L144ca4:
	mov rdx, qword ptr [rbp - 88]
	mov ecx, dword ptr [rax + 12]
	mov eax, dword ptr [rax + 16]
	xor edi, edi
	mov r13d, 254
	mov r14d, dword ptr [rdx + 72]
	mov qword ptr [rbp - 80], rcx
	mov dword ptr [rbp - 52], eax
	mov rcx, qword ptr [rdx + 48]
	mov rax, qword ptr [rdx + 56]
	dec r14d
	mov qword ptr [rbp - 104], rcx
	mov qword ptr [rbp - 96], rax
	jmp .L144cef
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L144ce0:
	mov rdi, qword ptr [rbp - 72]
	inc edi
	cmp edi, dword ptr [rbp - 48]
	je .L145007
.L144cef:
	mov rax, qword ptr [rbp - 64]
	mov r12d, 0
	mov dword ptr [rbp - 56], 1
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 72], rdi
	cmp byte ptr [rax + 508], 1
	mov eax, 1
	jne .L144da5
	mov eax, 7
	mov edx, 3
	mov ecx, 4294967295
	mov r8b, 3
	sub eax, edi
	shr eax
	cmp edi, 2
	cmovae edx, eax
	shlx esi, ecx, edx
	mov ecx, edi
	inc edi
	not esi
	add esi, dword ptr [rbp - 80]
	shr edi
	and ecx, 1
	sub r8b, dil
	shlx edi, ecx, r8d
	and edi, 7
	mov dword ptr [rbp - 44], edi
	sub esi, edi
	shrx edx, esi, edx
	test edx, edx
	je .L144ce0
	mov rdi, qword ptr [rbp - 72]
	mov edx, 1
	mov sil, 3
	xor ecx, 1
	shlx eax, edx, eax
	mov edx, edi
	shr edx
	sub sil, dl
	mov edx, 8
	shlx r12d, ecx, esi
	lea ecx, [rdi - 1]
	shr ecx
	and r12d, 7
	cmp edi, 3
	shrx ecx, edx, ecx
	cmovb ecx, edx
	mov dword ptr [rbp - 56], ecx
.L144da5:
	cmp r12d, dword ptr [rbp - 52]
	jae .L144ce0
	mov ecx, dword ptr [rbp - 44]
	mov ebx, eax
	mov qword ptr [rbp - 112], rcx
	jmp .L144dce
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L144dc0:
	add r12d, dword ptr [rbp - 56]
	cmp r12d, dword ptr [rbp - 52]
	jae .L144ce0
.L144dce:
	mov rax, qword ptr [rbp - 88]
	mov rdi, qword ptr [rbp - 64]
	xor edx, edx
	mov r15, qword ptr [rax + 40]
	mov rsi, r15
	call png_read_row
	vpbroadcastw xmm2, word ptr [rip + png_short_34994e8]
	mov r8d, 255
	cmp r14d, 3
	ja .L144dc0
	mov eax, r12d
	imul rax, qword ptr [rbp - 96]
	mov rsi, qword ptr [rbp - 80]
	lea rdi, [rip + jpt_144E1F]
	movsxd rdx, dword ptr [rdi + 4*r14]
	add rax, qword ptr [rbp - 104]
	add rdx, rdi
	lea rcx, [rax + rsi]
	add rax, qword ptr [rbp - 112]
	jmp rdx
	cmp dword ptr [rbp - 44], esi
	jb .L144e4f
	jmp .L144dc0
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L144e30:
	imul esi, edx, 231
	sub esi, -128
	shr esi, 8
.L144e3c:
	mov byte ptr [rax], sil
	add rax, rbx
	add r15, 2
	cmp rax, rcx
	jae .L144dc0
.L144e4f:
	movzx edx, byte ptr [r15]
	movzx edi, byte ptr [r15 + 1]
	cmp edi, 230
	jae .L144e30
	mov esi, 231
	cmp dil, 26
	jb .L144e3c
	lea esi, [rdi + 4*rdi + 130]
	lea edx, [rdx + 4*rdx + 130]
	shr esi, 8
	shr edx, 8
	lea esi, [rsi + 2*rsi]
	lea esi, [rdx + 2*rsi + 226]
	jmp .L144e3c
	.byte 0x0f,0x1f,0x44,0x00,0x00
	cmp dword ptr [rbp - 44], esi
	jae .L144dc0
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L144ea0:
	movzx edx, word ptr [r15]
	vmovd xmm0, edx
	vpmovzxbw xmm0, xmm0
	vpsllw xmm1, xmm0, 2
	vpaddw xmm0, xmm0, xmm1
	vpaddw xmm0, xmm0, xmm2
	vpextrb edx, xmm0, 1
	vpextrb esi, xmm0, 3
	add edx, edx
	lea edx, [rdx + 2*rdx]
	add esi, edx
	add esi, esi
	lea edx, [rsi + 2*rsi]
	movzx esi, byte ptr [r15 + 2]
	add r15, 3
	lea esi, [rsi + 4*rsi + 130]
	shr esi, 8
	add esi, edx
	mov byte ptr [rax], sil
	add rax, rbx
	cmp rax, rcx
	jb .L144ea0
	jmp .L144dc0
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	cmp dword ptr [rbp - 44], esi
	jb .L144f65
	jmp .L144dc0
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L144f10:
	movzx edx, word ptr [r15]
	vmovd xmm0, edx
	vpmovzxbw xmm0, xmm0
	vpsllw xmm1, xmm0, 2
	vpaddw xmm0, xmm0, xmm1
	vpaddw xmm0, xmm0, xmm2
	vpextrb edx, xmm0, 1
	vpextrb esi, xmm0, 3
	add edx, edx
	lea edx, [rdx + 2*rdx]
	add esi, edx
	movzx edx, byte ptr [r15 + 2]
	add esi, esi
	lea esi, [rsi + 2*rsi]
	lea edx, [rdx + 4*rdx + 130]
	shr edx, 8
	add edx, esi
.L144f53:
	mov byte ptr [rax], dl
	add r15, 4
	add rax, rbx
	cmp rax, rcx
	jae .L144dc0
.L144f65:
	movzx esi, byte ptr [r15 + 3]
	cmp sil, -60
	jae .L144f10
	mov dl, -40
	cmp sil, 64
	jb .L144f53
	movzx esi, byte ptr [r15]
	xor edx, edx
	test sil, sil
	sets dl
	lea edi, [rdx + 8*rdx + 217]
	mov edx, esi
	lea r8d, [rdi + 9]
	and dl, 64
	test dl, dl
	movzx r8d, r8b
	cmove r8d, edi
	test sil, sil
	lea edi, [r8 + 3]
	movzx edi, dil
	cmovns edi, r8d
	test dl, dl
	lea r8d, [rdi + 3]
	movzx r8d, r8b
	cmove r8d, edi
	shr sil, 7
	shr dl, 6
	add dl, sil
	add dl, r8b
	jmp .L144f53
	cmp dword ptr [rbp - 44], esi
	jae .L144dc0
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L144fe0:
	movzx edx, byte ptr [r15]
	cmp dl, -2
	cmove edx, r8d
	cmp byte ptr [r15 + 1], 0
	cmove edx, r13d
	add r15, 2
	mov byte ptr [rax], dl
	add rax, rbx
	cmp rax, rcx
	jb .L144fe0
	jmp .L144dc0
.L145007:
	mov eax, 1
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14501b:
	mov rdi, qword ptr [rbp - 64]
	lea rsi, [rip + aUnknownInterla_0]
	.byte 0x67,0xe8,0x74,0xb8,0xff,0xff
	ud2
	int3
	int3
	.size png_image_read_and_map, . - png_image_read_and_map
.endif

// Reads rows and composes them onto the output.
.ifndef FROM_C_png_image_read_composite
	.section .text.png_image_read_composite,"ax",@progbits
	.globl png_image_read_composite
	.type png_image_read_composite,@function
png_image_read_composite:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov rax, qword ptr [rdi]
	mov qword ptr [rbp - 80], rdi
	mov dword ptr [rbp - 48], 1
	mov rcx, qword ptr [rax]
	mov rcx, qword ptr [rcx]
	mov qword ptr [rbp - 72], rcx
	movzx ecx, byte ptr [rcx + 508]
	test ecx, ecx
	je .L145074
	cmp ecx, 1
	jne .L14528f
	mov dword ptr [rbp - 48], 7
.L145074:
	mov r14d, dword ptr [rax + 20]
	mov ecx, dword ptr [rax + 16]
	mov rsi, qword ptr [rbp - 80]
	mov edx, dword ptr [rax + 12]
	lea r13, [rip + png_data_3498d30]
	lea r12, [rip + png_data_3499130]
	xor edi, edi
	and r14d, 2
	mov dword ptr [rbp - 52], ecx
	mov rcx, qword ptr [rsi + 56]
	mov dword ptr [rbp - 84], edx
	lea r11d, [r14 + 2]
	or r14, 1
	mov eax, r14d
	imul eax, edx
	mov qword ptr [rbp - 112], rcx
	mov qword ptr [rbp - 104], rax
	jmp .L1450cf
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1450c0:
	mov rdi, qword ptr [rbp - 96]
	inc edi
	cmp edi, dword ptr [rbp - 48]
	je .L14527b
.L1450cf:
	mov rax, qword ptr [rbp - 72]
	mov esi, 0
	mov dword ptr [rbp - 56], 1
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 96], rdi
	cmp byte ptr [rax + 508], 1
	mov eax, r14d
	jne .L145186
	mov eax, 7
	mov edx, 3
	mov ecx, 4294967295
	mov r8b, 3
	sub eax, edi
	shr eax
	cmp edi, 2
	cmovae edx, eax
	shlx esi, ecx, edx
	mov ecx, edi
	inc edi
	not esi
	add esi, dword ptr [rbp - 84]
	shr edi
	and ecx, 1
	sub r8b, dil
	shlx edi, ecx, r8d
	and edi, 7
	mov dword ptr [rbp - 44], edi
	sub esi, edi
	shrx edx, esi, edx
	test edx, edx
	je .L1450c0
	mov edx, dword ptr [rbp - 44]
	mov rdi, qword ptr [rbp - 96]
	mov sil, 3
	xor ecx, 1
	shlx eax, r14d, eax
	imul edx, r14d
	mov dword ptr [rbp - 44], edx
	mov edx, edi
	shr edx
	sub sil, dl
	mov edx, 8
	shlx esi, ecx, esi
	lea ecx, [rdi - 1]
	shr ecx
	and esi, 7
	cmp edi, 3
	shrx ecx, edx, ecx
	cmovb ecx, edx
	mov dword ptr [rbp - 56], ecx
.L145186:
	cmp esi, dword ptr [rbp - 52]
	jae .L1450c0
	mov ecx, dword ptr [rbp - 44]
	mov eax, eax
	mov qword ptr [rbp - 128], rax
	mov qword ptr [rbp - 120], rcx
	jmp .L1451af
	.byte 0x66,0x90
.L1451a0:
	mov esi, dword ptr [rbp - 60]
	add esi, dword ptr [rbp - 56]
	cmp esi, dword ptr [rbp - 52]
	jae .L1450c0
.L1451af:
	mov rax, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 72]
	mov dword ptr [rbp - 60], esi
	xor edx, edx
	mov rbx, r11
	mov r15, qword ptr [rax + 40]
	mov rsi, r15
	call png_read_row
	mov r11, rbx
	mov eax, dword ptr [rbp - 44]
	cmp eax, dword ptr [rbp - 104]
	jae .L1451a0
	mov eax, dword ptr [rbp - 60]
	imul rax, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 80]
	add rax, qword ptr [rcx + 48]
	mov rcx, qword ptr [rbp - 104]
	lea r8, [rax + rcx]
	add rax, qword ptr [rbp - 120]
	jmp .L14520c
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L145200:
	add rax, qword ptr [rbp - 128]
	add r15, r11
	cmp rax, r8
	jae .L1451a0
.L14520c:
	movzx edx, byte ptr [r15 + r14]
	test dl, dl
	je .L145200
	mov ecx, edx
	xor edi, edi
	not cl
	movzx esi, cl
	jmp .L14522b
.L145220:
	mov byte ptr [rax + rdi], cl
	inc rdi
	cmp r14, rdi
	je .L145200
.L14522b:
	movzx ecx, byte ptr [r15 + rdi]
	cmp dl, -1
	je .L145220
	mov r9d, ecx
	lea r10, [rip + png_data_3498b30]
	shl r9d, 16
	sub r9d, ecx
	movzx ecx, byte ptr [rax + rdi]
	movzx ecx, word ptr [r10 + 2*rcx]
	imul ecx, esi
	add ecx, r9d
	mov r9d, ecx
	and ecx, 32767
	shr r9d, 15
	movzx ebx, byte ptr [r12 + r9]
	movzx r10d, word ptr [r13 + 2*r9]
	imul ebx, ecx
	shr ebx, 12
	add ebx, r10d
	movzx ecx, bh
	jmp .L145220
.L14527b:
	mov eax, 1
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14528f:
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rip + aUnknownInterla_0]
	.byte 0x67,0xe8,0x00,0xb6,0xff,0xff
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
	.size png_image_read_composite, . - png_image_read_composite
.endif

// Reads rows and composes them onto a background.
.ifndef FROM_C_png_image_read_background
	.section .text.png_image_read_background,"ax",@progbits
	.globl png_image_read_background
	.type png_image_read_background,@function
png_image_read_background:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov rbx, qword ptr [rdi]
	mov qword ptr [rbp - 88], rdi
	mov rax, qword ptr [rbx]
	mov rcx, qword ptr [rax]
	mov qword ptr [rbp - 56], rcx
	mov ecx, dword ptr [rcx + 204]
	test ecx, 6291456
	je .L145877
	test cl, cl
	js .L145880
	mov r15, qword ptr [rax + 8]
	mov ecx, dword ptr [rbx + 16]
	mov eax, dword ptr [rbx + 12]
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r15
	mov dword ptr [rbp - 60], ecx
	mov qword ptr [rbp - 80], rax
	.byte 0x67,0xe8,0xd6,0x05,0x00,0x00
	cmp al, 2
	jne .L145889
	mov eax, dword ptr [rbx + 20]
	mov ecx, eax
	and ecx, 5
	cmp ecx, 1
	je .L145892
	mov rcx, qword ptr [rbp - 56]
	mov dword ptr [rbp - 92], 1
	movzx ecx, byte ptr [rcx + 508]
	test ecx, ecx
	je .L145349
	cmp ecx, 1
	jne .L14589b
	mov dword ptr [rbp - 92], 7
.L145349:
	movzx ecx, byte ptr [r15 + 36]
	cmp ecx, 16
	je .L14564a
	cmp ecx, 8
	jne .L1458a4
	mov rax, qword ptr [rbp - 88]
	xor edi, edi
	mov rcx, qword ptr [rax + 48]
	mov rax, qword ptr [rax + 56]
	mov qword ptr [rbp - 112], rcx
	mov qword ptr [rbp - 104], rax
	jmp .L14538f
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L145380:
	mov rdi, qword ptr [rbp - 128]
	inc edi
	cmp edi, dword ptr [rbp - 92]
	je .L145863
.L14538f:
	mov rax, qword ptr [rbp - 56]
	mov r11d, 0
	mov dword ptr [rbp - 44], 1
	mov dword ptr [rbp - 72], 0
	mov qword ptr [rbp - 128], rdi
	cmp byte ptr [rax + 508], 1
	mov eax, 1
	jne .L145445
	mov eax, 7
	mov edx, 3
	mov ecx, 4294967295
	mov r8b, 3
	sub eax, edi
	shr eax
	cmp edi, 2
	cmovae edx, eax
	shlx esi, ecx, edx
	mov ecx, edi
	inc edi
	not esi
	add esi, dword ptr [rbp - 80]
	shr edi
	and ecx, 1
	sub r8b, dil
	shlx edi, ecx, r8d
	and edi, 7
	mov dword ptr [rbp - 72], edi
	sub esi, edi
	shrx edx, esi, edx
	test edx, edx
	je .L145380
	mov rdi, qword ptr [rbp - 128]
	mov edx, 1
	mov sil, 3
	xor ecx, 1
	shlx eax, edx, eax
	mov edx, edi
	shr edx
	sub sil, dl
	mov edx, 8
	shlx r11d, ecx, esi
	lea ecx, [rdi - 1]
	shr ecx
	and r11d, 7
	cmp edi, 3
	shrx ecx, edx, ecx
	cmovb ecx, edx
	mov dword ptr [rbp - 44], ecx
.L145445:
	mov rcx, qword ptr [rbp - 88]
	mov rcx, qword ptr [rcx + 32]
	test rcx, rcx
	je .L145560
	cmp r11d, dword ptr [rbp - 60]
	jae .L145380
	movzx r14d, byte ptr [rcx + 1]
	lea rdx, [rip + png_data_3498b30]
	mov r13d, eax
	movzx ecx, r14b
	movzx r12d, word ptr [rdx + 2*rcx]
	mov ecx, dword ptr [rbp - 72]
	mov qword ptr [rbp - 136], rcx
	jmp .L14549e
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L145490:
	add r11d, dword ptr [rbp - 44]
	cmp r11d, dword ptr [rbp - 60]
	jae .L145380
.L14549e:
	mov rax, qword ptr [rbp - 88]
	mov rdi, qword ptr [rbp - 56]
	xor edx, edx
	mov ebx, r11d
	mov r15, qword ptr [rax + 40]
	mov rsi, r15
	call png_read_row
	lea r9, [rip + png_data_3499130]
	lea r8, [rip + png_data_3498d30]
	mov r11d, ebx
	mov eax, dword ptr [rbp - 72]
	cmp eax, dword ptr [rbp - 80]
	jae .L145490
	mov eax, r11d
	imul rax, qword ptr [rbp - 104]
	mov rcx, qword ptr [rbp - 80]
	inc r15
	add rax, qword ptr [rbp - 112]
	add rcx, rax
	add rax, qword ptr [rbp - 136]
	jmp .L1454ff
	nop
.L1454f0:
	mov byte ptr [rax], sil
	add rax, r13
	add r15, 2
	cmp rax, rcx
	jae .L145490
.L1454ff:
	movzx edx, byte ptr [r15]
	mov esi, r14d
	test edx, edx
	je .L1454f0
	movzx esi, byte ptr [r15 - 1]
	cmp edx, 255
	je .L1454f0
	lea rdi, [rip + png_data_3498b30]
	mov esi, esi
	movzx esi, word ptr [rdi + 2*rsi]
	imul esi, edx
	xor edx, 255
	imul edx, r12d
	add edx, esi
	mov esi, edx
	and edx, 32767
	shr esi, 15
	movzx ebx, byte ptr [r9 + rsi]
	movzx edi, word ptr [r8 + 2*rsi]
	imul ebx, edx
	shr ebx, 12
	add ebx, edi
	movzx esi, bh
	jmp .L1454f0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L145560:
	cmp r11d, dword ptr [rbp - 60]
	jae .L145380
	mov r13d, dword ptr [rbp - 72]
	mov r14d, eax
	jmp .L14558e
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L145580:
	add r11d, dword ptr [rbp - 44]
	cmp r11d, dword ptr [rbp - 60]
	jae .L145380
.L14558e:
	mov rax, qword ptr [rbp - 88]
	mov rdi, qword ptr [rbp - 56]
	xor edx, edx
	mov ebx, r11d
	mov r15, qword ptr [rax + 40]
	mov rsi, r15
	call png_read_row
	lea r10, [rip + png_data_3499130]
	lea r9, [rip + png_data_3498d30]
	mov r11d, ebx
	mov eax, dword ptr [rbp - 72]
	cmp eax, dword ptr [rbp - 80]
	jae .L145580
	mov eax, r11d
	imul rax, qword ptr [rbp - 104]
	mov rcx, qword ptr [rbp - 80]
	inc r15
	add rax, qword ptr [rbp - 112]
	add rcx, rax
	add rax, r13
	jmp .L1455ef
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1455e0:
	mov byte ptr [rax], sil
.L1455e3:
	add rax, r14
	add r15, 2
	cmp rax, rcx
	jae .L145580
.L1455ef:
	movzx edx, byte ptr [r15]
	test edx, edx
	je .L1455e3
	movzx esi, byte ptr [r15 - 1]
	cmp edx, 255
	je .L1455e0
	lea r8, [rip + png_data_3498b30]
	movzx edi, byte ptr [rax]
	mov esi, esi
	movzx esi, word ptr [r8 + 2*rsi]
	movzx edi, word ptr [r8 + 2*rdi]
	imul esi, edx
	xor edx, 255
	imul edx, edi
	add edx, esi
	mov esi, edx
	and edx, 32767
	shr esi, 15
	movzx ebx, byte ptr [r10 + rsi]
	movzx edi, word ptr [r9 + 2*rsi]
	imul ebx, edx
	shr ebx, 12
	add ebx, edi
	movzx esi, bh
	jmp .L1455e0
.L14564a:
	mov rcx, qword ptr [rbp - 88]
	mov ebx, eax
	and eax, 33
	xor r13d, r13d
	xor r12d, r12d
	and ebx, 1
	lea esi, [rbx + 1]
	mov dword ptr [rbp - 116], esi
	mov rdx, qword ptr [rcx + 48]
	mov rcx, qword ptr [rcx + 56]
	mov r8, rcx
	mov qword ptr [rbp - 104], rdx
	shr r8, 63
	add r8, rcx
	mov rcx, r8
	sar rcx
	cmp eax, 33
	mov eax, esi
	setne r13b
	sete r12b
	imul eax, dword ptr [rbp - 80]
	and r8, -2
	xor edi, edi
	mov qword ptr [rbp - 152], rcx
	mov qword ptr [rbp - 128], r8
	mov qword ptr [rbp - 72], rax
	jmp .L1456c2
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1456b0:
	mov rdi, qword ptr [rbp - 144]
	inc edi
	cmp edi, dword ptr [rbp - 92]
	je .L145863
.L1456c2:
	mov rax, qword ptr [rbp - 56]
	mov r15d, 0
	mov dword ptr [rbp - 112], 1
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 144], rdi
	cmp byte ptr [rax + 508], 1
	mov eax, dword ptr [rbp - 116]
	jne .L145783
	mov eax, 7
	mov edx, 3
	mov ecx, 4294967295
	mov r8b, 3
	sub eax, edi
	shr eax
	cmp edi, 2
	cmovae edx, eax
	shlx esi, ecx, edx
	mov ecx, edi
	inc edi
	not esi
	add esi, dword ptr [rbp - 80]
	shr edi
	and ecx, 1
	sub r8b, dil
	shlx edi, ecx, r8d
	and edi, 7
	mov dword ptr [rbp - 44], edi
	sub esi, edi
	shrx edx, esi, edx
	test edx, edx
	je .L1456b0
	mov edx, dword ptr [rbp - 116]
	mov esi, dword ptr [rbp - 44]
	mov rdi, qword ptr [rbp - 144]
	xor ecx, 1
	imul esi, edx
	shlx eax, edx, eax
	mov edx, edi
	shr edx
	mov dword ptr [rbp - 44], esi
	mov sil, 3
	sub sil, dl
	mov edx, 8
	shlx r15d, ecx, esi
	lea ecx, [rdi - 1]
	shr ecx
	and r15d, 7
	cmp edi, 3
	shrx ecx, edx, ecx
	cmovb ecx, edx
	mov dword ptr [rbp - 112], ecx
.L145783:
	cmp r15d, dword ptr [rbp - 60]
	jae .L1456b0
	mov rcx, qword ptr [rbp - 88]
	mov r14d, eax
	mov eax, dword ptr [rbp - 44]
	add r14, r14
	mov rsi, qword ptr [rcx + 40]
	mov rcx, qword ptr [rbp - 104]
	lea rax, [rcx + 2*rax]
	mov qword ptr [rbp - 136], rax
	jmp .L1457be
	nop
.L1457b0:
	add r15d, dword ptr [rbp - 112]
	cmp r15d, dword ptr [rbp - 60]
	jae .L1456b0
.L1457be:
	mov rdi, qword ptr [rbp - 56]
	xor edx, edx
	call png_read_row
	mov rax, qword ptr [rbp - 88]
	mov r9d, 2147516417
	mov ecx, dword ptr [rbp - 44]
	mov rsi, qword ptr [rax + 40]
	cmp ecx, dword ptr [rbp - 72]
	jae .L1457b0
	mov rax, qword ptr [rbp - 128]
	mov ecx, r15d
	mov rdx, qword ptr [rbp - 104]
	imul rax, rcx
	imul rcx, qword ptr [rbp - 152]
	add rax, qword ptr [rbp - 136]
	lea rcx, [rdx + 2*rcx]
	mov rdx, qword ptr [rbp - 72]
	lea rcx, [rcx + 2*rdx]
	mov rdx, rsi
	jmp .L14581c
	.byte 0x66,0x90
.L145810:
	add rax, r14
	add rdx, 4
	cmp rax, rcx
	jae .L1457b0
.L14581c:
	movzx edi, word ptr [rdx + 2]
	test edi, edi
	je .L145850
	movzx r8d, word ptr [rdx]
	cmp edi, 65535
	je .L145853
	imul r8d, edi
	add r8d, 32767
	imul r8, r9
	shr r8, 47
	jmp .L145853
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L145850:
	xor r8d, r8d
.L145853:
	mov word ptr [rax + 2*r12], r8w
	test ebx, ebx
	je .L145810
	mov word ptr [rax + 2*r13], di
	jmp .L145810
.L145863:
	mov eax, 1
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L145877:
	lea rsi, [rip + aLostRgbToGray]
	jmp .L1458ab
.L145880:
	lea rsi, [rip + aUnexpectedComp]
	jmp .L1458ab
.L145889:
	lea rsi, [rip + aLostGainedChan]
	jmp .L1458ab
.L145892:
	lea rsi, [rip + aUnexpected8Bit]
	jmp .L1458ab
.L14589b:
	lea rsi, [rip + aUnknownInterla_0]
	jmp .L1458ab
.L1458a4:
	lea rsi, [rip + aUnexpectedBitD]
.L1458ab:
	mov rdi, qword ptr [rbp - 56]
	.byte 0x67,0xe8,0xeb,0xaf,0xff,0xff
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
	.size png_image_read_background, . - png_image_read_background
.endif

// Returns the bytes per row.
.ifndef FROM_C_png_get_rowbytes
	.section .text.png_get_rowbytes,"ax",@progbits
	.globl png_get_rowbytes
	.type png_get_rowbytes,@function
png_get_rowbytes:
	xor eax, eax
	test rdi, rdi
	je .L1458d0
	test rsi, rsi
	je .L1458d0
	mov rax, qword ptr [rsi + 16]
.L1458d0:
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
	.size png_get_rowbytes, . - png_get_rowbytes
.endif

// Returns the number of channels.
.ifndef FROM_C_png_get_channels
	.section .text.png_get_channels,"ax",@progbits
	.globl png_get_channels
	.type png_get_channels,@function
png_get_channels:
	xor eax, eax
	test rdi, rdi
	je .L1458f0
	test rsi, rsi
	je .L1458f0
	movzx eax, byte ptr [rsi + 41]
.L1458f0:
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
	.size png_get_channels, . - png_get_channels
.endif

// Calls the read function.
.ifndef FROM_C_png_read_data
	.section .text.png_read_data,"ax",@progbits
	.globl png_read_data
	.type png_read_data,@function
png_read_data:
	mov rax, qword ptr [rdi + 152]
	test rax, rax
	je .L14590e
	jmp rax
.L14590e:
	push rbp
	mov rbp, rsp
	lea rsi, [rip + aCallToNullRead]
	.byte 0x67,0xe8,0x81,0xaf,0xff,0xff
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
	int3
	.size png_read_data, . - png_read_data
.endif

// Reads from a FILE.
.ifndef FROM_C_png_default_read_data
	.section .text.png_default_read_data,"ax",@progbits
	.globl png_default_read_data
	.type png_default_read_data,@function
png_default_read_data:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	test rdi, rdi
	je .L14595f
	mov rcx, qword ptr [rdi + 160]
	mov rax, rsi
	mov rbx, rdi
	mov esi, 1
	mov r14, rdx
	mov rdi, rax
	call qword ptr [rip + fread_ptr]
	cmp rax, r14
	jne .L145964
.L14595f:
	pop rbx
	pop r14
	pop rbp
	ret
.L145964:
	lea rsi, [rip + aReadError_0]
	mov rdi, rbx
	.byte 0x67,0xe8,0x2c,0xaf,0xff,0xff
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
	.size png_default_read_data, . - png_default_read_data
.endif

// Sets the read function.
.ifndef FROM_C_png_set_read_fn
	.section .text.png_set_read_fn,"ax",@progbits
	.globl png_set_read_fn
	.type png_set_read_fn,@function
png_set_read_fn:
	test rdi, rdi
	je .L1459de
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov qword ptr [rdi + 160], rsi
	test rdx, rdx
	jne .L1459a1
	lea rdx, [rip + png_default_read_data]
.L1459a1:
	mov qword ptr [rbx + 152], rdx
	cmp qword ptr [rbx + 144], 0
	je .L1459cd
	lea rsi, [rip + aCanTSetBothRea]
	mov rdi, rbx
	mov qword ptr [rbx + 144], 0
	.byte 0x67,0xe8,0x03,0xb1,0xff,0xff
.L1459cd:
	mov qword ptr [rbx + 552], 0
	add rsp, 8
	pop rbx
	pop rbp
.L1459de:
	ret
	int3
	.size png_set_read_fn, . - png_set_read_fn
.endif

// Sets the background to compose onto.
.ifndef FROM_C_png_set_background_fixed
	.section .text.png_set_background_fixed,"ax",@progbits
	.globl png_set_background_fixed
	.type png_set_background_fixed,@function
png_set_background_fixed:
	test rdi, rdi
	je .L145a6f
	mov eax, dword ptr [rdi + 200]
	test al, 64
	jne .L145a4a
	or eax, 16384
	mov dword ptr [rdi + 200], eax
	test rsi, rsi
	je .L145a6f
	test edx, edx
	je .L145a57
	and eax, 4294959039
	mov dword ptr [rdi + 200], eax
	mov rax, qword ptr [rsi]
	mov qword ptr [rdi + 532], rax
	movzx eax, word ptr [rsi + 8]
	mov word ptr [rdi + 540], ax
	mov dword ptr [rdi + 528], r8d
	mov byte ptr [rdi + 524], dl
	mov eax, 4286316159
	and eax, dword ptr [rdi + 204]
	test ecx, ecx
	je .L145a64
	or eax, 262528
	jmp .L145a69
.L145a4a:
	lea rsi, [rip + aInvalidAfterPn]
	jmp png_app_error
	nop
.L145a57:
	lea rsi, [rip + aApplicationMus]
	jmp png_warning
	nop
.L145a64:
	or eax, 262272
.L145a69:
	mov dword ptr [rdi + 204], eax
.L145a6f:
	ret
	.size png_set_background_fixed, . - png_set_background_fixed
.endif

// Requests scaling 16 bit to 8 bit.
.ifndef FROM_C_png_set_scale_16
	.section .text.png_set_scale_16,"ax",@progbits
	.globl png_set_scale_16
	.type png_set_scale_16,@function
png_set_scale_16:
	test rdi, rdi
	je .L145a91
	mov eax, dword ptr [rdi + 200]
	test al, 64
	jne .L145a92
	or eax, 16384
	mov dword ptr [rdi + 200], eax
	or byte ptr [rdi + 207], 4
.L145a91:
	ret
.L145a92:
	lea rsi, [rip + aInvalidAfterPn]
	jmp png_app_error
	nop
	int3
	.size png_set_scale_16, . - png_set_scale_16
.endif

// Requests cutting 16 bit to 8 bit.
.ifndef FROM_C_png_set_strip_16
	.section .text.png_set_strip_16,"ax",@progbits
	.globl png_set_strip_16
	.type png_set_strip_16,@function
png_set_strip_16:
	test rdi, rdi
	je .L145ac1
	mov eax, dword ptr [rdi + 200]
	test al, 64
	jne .L145ac2
	or eax, 16384
	mov dword ptr [rdi + 200], eax
	or byte ptr [rdi + 206], 4
.L145ac1:
	ret
.L145ac2:
	lea rsi, [rip + aInvalidAfterPn]
	jmp png_app_error
	nop
	int3
	.size png_set_strip_16, . - png_set_strip_16
.endif

// Sets alpha handling and gamma.
.ifndef FROM_C_png_set_alpha_mode_fixed
	.section .text.png_set_alpha_mode_fixed,"ax",@progbits
	.globl png_set_alpha_mode_fixed
	.type png_set_alpha_mode_fixed,@function
png_set_alpha_mode_fixed:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	je .L145c69
	mov eax, dword ptr [rdi + 200]
	test al, 64
	jne .L145b1a
	mov ecx, eax
	mov ebx, 151724
	mov r15d, esi
	or ecx, 16384
	mov dword ptr [rdi + 200], ecx
	cmp edx, -3
	jg .L145b31
	cmp edx, 4294867296
	je .L145b3b
	cmp edx, 4294917296
	je .L145b60
	jmp .L145b4d
.L145b1a:
	lea rsi, [rip + aInvalidAfterPn]
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp png_app_error
	nop
.L145b31:
	cmp edx, -2
	je .L145b60
	cmp edx, -1
	jne .L145b4d
.L145b3b:
	or eax, 20480
	mov ebx, 220000
	mov dword ptr [rdi + 200], eax
	jmp .L145b60
.L145b4d:
	lea eax, [rdx - 10000001]
	mov ebx, edx
	cmp eax, 4284968294
	jbe .L145c8f
.L145b60:
	mov r14, rdi
	mov edi, ebx
	.byte 0x67,0xe8,0xa5,0x95,0xff,0xff
	cmp r15d, 3
	ja .L145c7d
	mov ecx, r15d
	lea rdx, [rip + jpt_145B86]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	mov ecx, 4286578687
	and ecx, dword ptr [r14 + 204]
	mov esi, 4294959103
	mov dl, 1
	jmp .L145beb
	mov ecx, 4286578687
	and ecx, dword ptr [r14 + 204]
	mov esi, 8192
	xor edx, edx
	mov dword ptr [r14 + 204], ecx
	or esi, dword ptr [r14 + 200]
	jmp .L145bf9
	mov ecx, 8388608
	or ecx, dword ptr [r14 + 204]
	mov esi, 4294959103
	jmp .L145be9
	mov ecx, 4286578687
	and ecx, dword ptr [r14 + 204]
	mov esi, 4294959103
	mov ebx, 100000
.L145be9:
	xor edx, edx
.L145beb:
	mov dword ptr [r14 + 204], ecx
	and esi, dword ptr [r14 + 200]
.L145bf9:
	mov dword ptr [r14 + 200], esi
	mov esi, dword ptr [r14 + 1080]
	test esi, esi
	jne .L145c1c
	mov dword ptr [r14 + 1080], eax
	or byte ptr [r14 + 1154], 1
	mov esi, eax
.L145c1c:
	mov dword ptr [r14 + 572], ebx
	test dl, dl
	jne .L145c69
	mov eax, ecx
	mov word ptr [r14 + 540], 0
	mov qword ptr [r14 + 532], 0
	mov dword ptr [r14 + 528], esi
	mov byte ptr [r14 + 524], 2
	and eax, 4294967039
	mov dword ptr [r14 + 204], eax
	test cl, cl
	js .L145c74
	or eax, 128
	mov dword ptr [r14 + 204], eax
.L145c69:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L145c74:
	lea rsi, [rip + aConflictingCal]
	jmp .L145c84
.L145c7d:
	lea rsi, [rip + aInvalidAlphaMo]
.L145c84:
	mov rdi, r14
	.byte 0x67,0xe8,0x13,0xac,0xff,0xff
	ud2
.L145c8f:
	lea rsi, [rip + aOutputGammaOut]
	.byte 0x67,0xe8,0x04,0xac,0xff,0xff
	ud2
	int3
	int3
	.size png_set_alpha_mode_fixed, . - png_set_alpha_mode_fixed
.endif

// Requests expansion of palette, low depth and transparency.
.ifndef FROM_C_png_set_expand
	.section .text.png_set_expand,"ax",@progbits
	.globl png_set_expand
	.type png_set_expand,@function
png_set_expand:
	test rdi, rdi
	je .L145cc4
	mov eax, dword ptr [rdi + 200]
	test al, 64
	jne .L145cc5
	or eax, 16384
	mov dword ptr [rdi + 200], eax
	or dword ptr [rdi + 204], 33558528
.L145cc4:
	ret
.L145cc5:
	lea rsi, [rip + aInvalidAfterPn]
	jmp png_app_error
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
	int3
	int3
	int3
	.size png_set_expand, . - png_set_expand
.endif

// Requests transparency as an alpha channel.
.ifndef FROM_C_png_set_tRNS_to_alpha
	.section .text.png_set_tRNS_to_alpha,"ax",@progbits
	.globl png_set_tRNS_to_alpha
	.type png_set_tRNS_to_alpha,@function
png_set_tRNS_to_alpha:
	test rdi, rdi
	je .L145d04
	mov eax, dword ptr [rdi + 200]
	test al, 64
	jne .L145d05
	or eax, 16384
	mov dword ptr [rdi + 200], eax
	or dword ptr [rdi + 204], 33558528
.L145d04:
	ret
.L145d05:
	lea rsi, [rip + aInvalidAfterPn]
	jmp png_app_error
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
	int3
	int3
	int3
	.size png_set_tRNS_to_alpha, . - png_set_tRNS_to_alpha
.endif

// Requests expansion to 16 bit.
.ifndef FROM_C_png_set_expand_16
	.section .text.png_set_expand_16,"ax",@progbits
	.globl png_set_expand_16
	.type png_set_expand_16,@function
png_set_expand_16:
	test rdi, rdi
	je .L145d44
	mov eax, dword ptr [rdi + 200]
	test al, 64
	jne .L145d45
	or eax, 16384
	mov dword ptr [rdi + 200], eax
	or dword ptr [rdi + 204], 33559040
.L145d44:
	ret
.L145d45:
	lea rsi, [rip + aInvalidAfterPn]
	jmp png_app_error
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
	int3
	int3
	int3
	.size png_set_expand_16, . - png_set_expand_16
.endif

// Requests gray to colour conversion.
.ifndef FROM_C_png_set_gray_to_rgb
	.section .text.png_set_gray_to_rgb,"ax",@progbits
	.globl png_set_gray_to_rgb
	.type png_set_gray_to_rgb,@function
png_set_gray_to_rgb:
	test rdi, rdi
	je .L145d81
	mov eax, dword ptr [rdi + 200]
	test al, 64
	jne .L145d82
	or eax, 16384
	mov dword ptr [rdi + 200], eax
	or byte ptr [rdi + 205], 80
.L145d81:
	ret
.L145d82:
	lea rsi, [rip + aInvalidAfterPn]
	jmp png_app_error
	nop
	int3
	.size png_set_gray_to_rgb, . - png_set_gray_to_rgb
.endif

// Requests colour to gray conversion.
.ifndef FROM_C_png_set_rgb_to_gray_fixed
	.section .text.png_set_rgb_to_gray_fixed,"ax",@progbits
	.globl png_set_rgb_to_gray_fixed
	.type png_set_rgb_to_gray_fixed,@function
png_set_rgb_to_gray_fixed:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .L145e9e
	mov eax, dword ptr [rdi + 200]
	test al, 64
	jne .L145dbb
	test byte ptr [rdi + 196], 1
	jne .L145dce
	lea rsi, [rip + aInvalidBeforeT]
	jmp .L145dc2
.L145dbb:
	lea rsi, [rip + aInvalidAfterPn]
.L145dc2:
	add rsp, 8
	pop rbx
	pop rbp
	jmp png_app_error
	nop
.L145dce:
	or eax, 16384
	mov dword ptr [rdi + 200], eax
	cmp esi, 3
	je .L145dfa
	cmp esi, 2
	je .L145df3
	cmp esi, 1
	jne .L145ea5
	mov eax, 6291456
	jmp .L145dff
.L145df3:
	mov eax, 4194304
	jmp .L145dff
.L145dfa:
	mov eax, 2097152
.L145dff:
	or eax, dword ptr [rdi + 204]
	mov dword ptr [rdi + 204], eax
	cmp byte ptr [rdi + 511], 3
	jne .L145e1f
	or eax, 4096
	mov dword ptr [rdi + 204], eax
.L145e1f:
	mov eax, ecx
	or eax, edx
	js .L145e69
	lea esi, [rcx + rdx]
	cmp esi, 100000
	jg .L145e69
	shl edx, 15
	shl ecx, 15
	shr ecx, 5
	shr edx, 5
	imul rax, rdx, 175921861
	imul rcx, rcx, 175921861
	shr rax, 39
	shr rcx, 39
	mov word ptr [rdi + 874], ax
	mov word ptr [rdi + 876], cx
	mov byte ptr [rdi + 873], 1
	jmp .L145e9e
.L145e69:
	test eax, eax
	js .L145e80
	lea rsi, [rip + aIgnoringOutOfR]
	mov rbx, rdi
	.byte 0x67,0xe8,0xe3,0xae,0xff,0xff
	mov rdi, rbx
.L145e80:
	cmp word ptr [rdi + 874], 0
	jne .L145e9e
	cmp word ptr [rdi + 876], 0
	jne .L145e9e
	mov dword ptr [rdi + 874], 1535777592
.L145e9e:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L145ea5:
	lea rsi, [rip + aInvalidErrorAc]
	.byte 0x67,0xe8,0xee,0xa9,0xff,0xff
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
	.size png_set_rgb_to_gray_fixed, . - png_set_rgb_to_gray_fixed
.endif

// Prepares all read transformations.
.ifndef FROM_C_png_init_read_transformations
	.section .text.png_init_read_transformations,"ax",@progbits
	.globl png_init_read_transformations
	.type png_init_read_transformations,@function
png_init_read_transformations:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov edx, dword ptr [rdi + 572]
	mov esi, dword ptr [rdi + 1080]
	mov rbx, rdi
	test esi, esi
	je .L145f11
	test edx, edx
	je .L145f25
	lea rdi, [rbp - 56]
	mov ecx, 100000
	.byte 0x67,0xe8,0xe9,0x8d,0xff,0xff
	test eax, eax
	je .L145f35
	mov edi, dword ptr [rbp - 56]
	.byte 0x67,0xe8,0x4c,0x92,0xff,0xff
	or byte ptr [rbx + 1154], 1
	test eax, eax
	jne .L145f3c
	jmp .L145f64
.L145f11:
	test edx, edx
	je .L145f49
	mov edi, edx
	.byte 0x67,0xe8,0xf3,0x91,0xff,0xff
	mov dword ptr [rbx + 1080], eax
	jmp .L145f5d
.L145f25:
	mov edi, esi
	.byte 0x67,0xe8,0xe3,0x91,0xff,0xff
	mov dword ptr [rbx + 572], eax
	jmp .L145f5d
.L145f35:
	or byte ptr [rbx + 1154], 1
.L145f3c:
	mov eax, 8192
	or eax, dword ptr [rbx + 204]
	jmp .L145f6f
.L145f49:
	mov dword ptr [rbx + 1080], 100000
	mov dword ptr [rbx + 572], 100000
.L145f5d:
	or byte ptr [rbx + 1154], 1
.L145f64:
	mov eax, 4294959103
	and eax, dword ptr [rbx + 204]
.L145f6f:
	mov ecx, eax
	mov dword ptr [rbx + 204], eax
	and ecx, 262272
	cmp ecx, 262144
	jne .L145fa0
	and eax, 4253023871
	mov dword ptr [rbx + 204], eax
	and byte ptr [rbx + 201], -33
	mov word ptr [rbx + 504], 0
.L145fa0:
	mov edi, dword ptr [rbx + 572]
	.byte 0x67,0xe8,0xa4,0x91,0xff,0xff
	mov ecx, dword ptr [rbx + 204]
	test eax, eax
	jne .L145fc9
	and ecx, 4286578687
	mov dword ptr [rbx + 204], ecx
	and byte ptr [rbx + 201], -33
.L145fc9:
	test ecx, 6291456
	je .L145fe0
	mov rdi, rbx
	.byte 0x67,0xe8,0xe6,0x8a,0xff,0xff
	mov ecx, dword ptr [rbx + 204]
.L145fe0:
	test ecx, 256
	jne .L14601c
	mov eax, ecx
	not eax
	test eax, 16512
	jne .L14602c
	movzx eax, word ptr [rbx + 534]
	cmp ax, word ptr [rbx + 536]
	jne .L14602c
	cmp ax, word ptr [rbx + 538]
	jne .L14602c
	or byte ptr [rbx + 197], 8
	mov word ptr [rbx + 540], ax
	jmp .L14602c
.L14601c:
	test byte ptr [rbx + 511], 2
	jne .L14602c
	or byte ptr [rbx + 197], 8
.L14602c:
	movzx edx, byte ptr [rbx + 511]
	cmp dl, 3
	jne .L14608a
	movzx eax, word ptr [rbx + 504]
	test rax, rax
	je .L146134
	mov rdx, qword ptr [rbx + 640]
	xor esi, esi
	xor edi, edi
	jmp .L14606c
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L146060:
	inc rsi
	cmp rax, rsi
	je .L14611b
.L14606c:
	movzx r8d, byte ptr [rdx + rsi]
	cmp r8d, 255
	je .L146060
	test r8d, r8d
	jne .L14614d
	mov edi, 1
	jmp .L146060
.L14608a:
	test dl, 4
	jne .L1460b9
	mov eax, ecx
	and byte ptr [rbx + 201], -33
	and eax, 4286578687
	cmp word ptr [rbx + 504], 0
	mov dword ptr [rbx + 204], eax
	jne .L1460bb
	and ecx, 4286578303
	mov dword ptr [rbx + 204], ecx
.L1460b9:
	mov eax, ecx
.L1460bb:
	test dl, 2
	jne .L14620a
	mov ecx, eax
	and ecx, 4352
	cmp ecx, 4352
	jne .L14620a
	movzx edx, word ptr [rbx + 540]
	movzx ecx, word ptr [rbx + 656]
	movzx esi, byte ptr [rbx + 512]
	cmp esi, 4
	je .L1461c7
	cmp esi, 2
	je .L1461bf
	cmp esi, 1
	jne .L1461d9
	mov esi, edx
	mov edi, ecx
	shl esi, 8
	shl edi, 8
	sub esi, edx
	sub edi, ecx
	jmp .L1461d5
.L14611b:
	and byte ptr [rbx + 201], -33
	and ecx, 4286578687
	mov dword ptr [rbx + 204], ecx
	test edi, edi
	jne .L14614d
	jmp .L146141
.L146134:
	and byte ptr [rbx + 201], -33
	and ecx, 4286578687
.L146141:
	and ecx, 4286578303
	mov dword ptr [rbx + 204], ecx
.L14614d:
	mov edx, ecx
	not edx
	test edx, 4352
	jne .L14620c
	movzx esi, byte ptr [rbx + 532]
	mov rdx, qword ptr [rbx + 488]
	lea rsi, [rsi + 2*rsi]
	movzx edi, byte ptr [rdx + rsi]
	mov word ptr [rbx + 534], di
	movzx edi, byte ptr [rdx + rsi + 1]
	mov word ptr [rbx + 536], di
	movzx edx, byte ptr [rdx + rsi + 2]
	mov word ptr [rbx + 538], dx
	test rax, rax
	je .L14620c
	mov edx, ecx
	and edx, 34078720
	cmp edx, 524288
	jne .L14620c
	mov rcx, qword ptr [rbx + 640]
	cmp ax, 16
	jae .L14679f
	xor edx, edx
	jmp .L146b10
.L1461bf:
	imul edx, edx, 85
	imul ecx, ecx, 85
	jmp .L1461d9
.L1461c7:
	mov esi, edx
	mov edi, ecx
	shl esi, 4
	shl edi, 4
	add esi, edx
	add edi, ecx
.L1461d5:
	mov edx, esi
	mov ecx, edi
.L1461d9:
	mov word ptr [rbx + 538], dx
	mov word ptr [rbx + 536], dx
	mov word ptr [rbx + 534], dx
	test eax, 33554432
	jne .L14620a
	mov word ptr [rbx + 654], cx
	mov word ptr [rbx + 652], cx
	mov word ptr [rbx + 650], cx
.L14620a:
	mov ecx, eax
.L14620c:
	mov eax, ecx
	and eax, 896
	cmp eax, 640
	jne .L146253
	cmp byte ptr [rbx + 512], 16
	je .L146253
	vpmovzxwd xmm0, qword ptr [rbx + 534]
	vpbroadcastd xmm2, dword ptr [rip + png_int_aee1c8]
	vpslld xmm1, xmm0, 8
	vpsubd xmm0, xmm1, xmm0
	vpaddd xmm0, xmm0, xmm2
	vpshufb xmm0, xmm0, xmmword ptr [rip + block_ab8fc0]
	vmovq qword ptr [rbx + 534], xmm0
.L146253:
	test ecx, 67109888
	je .L14628b
	mov eax, ecx
	and eax, 384
	cmp eax, 128
	jne .L14628b
	cmp byte ptr [rbx + 512], 16
	jne .L14628b
	vmovq xmm0, qword ptr [rbx + 534]
	vpsllw xmm1, xmm0, 8
	vpaddw xmm0, xmm0, xmm1
	vmovq qword ptr [rbx + 534], xmm0
.L14628b:
	movzx eax, word ptr [rbx + 540]
	mov word ptr [rbx + 550], ax
	mov rax, qword ptr [rbx + 532]
	mov qword ptr [rbx + 542], rax
	test ecx, 8192
	jne .L146475
	test ecx, 6291456
	je .L1462ec
	mov edi, dword ptr [rbx + 1080]
	vzeroupper
	.byte 0x67,0xe8,0x86,0x8e,0xff,0xff
	test eax, eax
	jne .L146475
	mov edi, dword ptr [rbx + 572]
	.byte 0x67,0xe8,0x72,0x8e,0xff,0xff
	test eax, eax
	jne .L146475
	mov ecx, dword ptr [rbx + 204]
.L1462ec:
	test cl, cl
	js .L14644e
.L1462f4:
	mov edx, dword ptr [rbx + 204]
	test edx, 8388608
	je .L14631f
	mov edi, dword ptr [rbx + 572]
	vzeroupper
	.byte 0x67,0xe8,0x3f,0x8e,0xff,0xff
	test eax, eax
	jne .L146475
	mov edx, dword ptr [rbx + 204]
.L14631f:
	test dl, dl
	jns .L146a11
	cmp byte ptr [rbx + 511], 3
	jne .L146a11
	movzx eax, word ptr [rbx + 504]
	test rax, rax
	je .L147532
	movzx edx, word ptr [rbx + 534]
	movzx esi, word ptr [rbx + 536]
	movzx edi, word ptr [rbx + 538]
	mov rcx, qword ptr [rbx + 488]
	xor r8d, r8d
	movzx r9d, dl
	movzx r10d, sil
	movzx r11d, dil
	add rcx, 2
	mov dword ptr [rbp - 48], edx
	movzx r9d, r9w
	movzx r10d, r10w
	movzx r11d, r11w
	jmp .L1463a1
.L146384:
	mov edx, dword ptr [rbp - 48]
	mov byte ptr [rcx - 2], dl
	mov byte ptr [rcx - 1], sil
	mov byte ptr [rcx], dil
.L146391:
	inc r8
	add rcx, 3
	cmp rax, r8
	je .L14752c
.L1463a1:
	mov r14, qword ptr [rbx + 640]
	movzx r15d, byte ptr [r14 + r8]
	cmp r15d, 255
	je .L146391
	test r15d, r15d
	je .L146384
	movzx r13d, byte ptr [rcx - 2]
	movzx r12d, r15w
	not r15b
	movzx r15d, r15b
	imul r15d, r9d
	imul r13d, r12d
	lea r15d, [r15 + r13 + 128]
	movzx r15d, r15w
	mov edx, r15d
	shr edx, 8
	add edx, r15d
	mov byte ptr [rcx - 2], dh
	movzx edx, byte ptr [rcx - 1]
	movzx r15d, byte ptr [r14 + r8]
	imul edx, r15d
	xor r15d, 255
	imul r15d, r10d
	lea edx, [r15 + rdx + 128]
	movzx r15d, dx
	mov edx, r15d
	shr edx, 8
	add edx, r15d
	mov byte ptr [rcx - 1], dh
	movzx edx, byte ptr [rcx]
	movzx r14d, byte ptr [r14 + r8]
	imul edx, r14d
	xor r14d, 255
	imul r14d, r11d
	lea edx, [r14 + rdx + 128]
	movzx r14d, dx
	mov edx, r14d
	shr edx, 8
	add edx, r14d
	mov byte ptr [rcx], dh
	jmp .L146391
.L14644e:
	mov edi, dword ptr [rbx + 1080]
	vzeroupper
	.byte 0x67,0xe8,0xf3,0x8c,0xff,0xff
	test eax, eax
	jne .L146475
	mov edi, dword ptr [rbx + 572]
	.byte 0x67,0xe8,0xe3,0x8c,0xff,0xff
	test eax, eax
	je .L147506
.L146475:
	movzx esi, byte ptr [rbx + 512]
	mov rdi, rbx
	vzeroupper
	.byte 0x67,0xe8,0x28,0x90,0xff,0xff
	mov edx, dword ptr [rbx + 204]
	test dl, dl
	js .L146522
	cmp byte ptr [rbx + 511], 3
	jne .L146a11
	test edx, 4096
	je .L1464b8
	mov eax, edx
	and eax, 6291456
	jne .L146a11
.L1464b8:
	movzx esi, word ptr [rbx + 496]
	test rsi, rsi
	je .L146517
	mov rax, qword ptr [rbx + 488]
	mov rcx, qword ptr [rbx + 576]
	lea rsi, [rsi + 2*rsi]
	xor edi, edi
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1464e0:
	movzx r8d, byte ptr [rax + rdi]
	movzx r8d, byte ptr [rcx + r8]
	mov byte ptr [rax + rdi], r8b
	movzx r8d, byte ptr [rax + rdi + 1]
	movzx r8d, byte ptr [rcx + r8]
	mov byte ptr [rax + rdi + 1], r8b
	movzx r8d, byte ptr [rax + rdi + 2]
	movzx r8d, byte ptr [rcx + r8]
	mov byte ptr [rax + rdi + 2], r8b
	add rdi, 3
	cmp rsi, rdi
	jne .L1464e0
.L146517:
	and edx, 4294958975
	jmp .L146a0b
.L146522:
	test edx, 6291456
	je .L14653a
	lea rsi, [rip + aLibpngDoesNotS]
	mov rdi, rbx
	.byte 0x67,0xe8,0x96,0xa5,0xff,0xff
.L14653a:
	cmp byte ptr [rbx + 511], 3
	jne .L1465d9
	mov r14, qword ptr [rbx + 488]
	movzx r12d, word ptr [rbx + 496]
	movzx eax, byte ptr [rbx + 524]
	mov r15d, 100000
	cmp eax, 1
	je .L1467d7
	cmp eax, 3
	je .L1467b1
	mov dword ptr [rbp - 52], 100000
	cmp eax, 2
	jne .L1467e0
	movzx eax, word ptr [rbx + 534]
	mov rcx, qword ptr [rbx + 576]
	mov rdx, qword ptr [rbx + 600]
	movzx esi, byte ptr [rcx + rax]
	movzx r15d, byte ptr [rdx + rax]
	mov dword ptr [rbp - 48], esi
	movzx esi, word ptr [rbx + 536]
	movzx edi, byte ptr [rcx + rsi]
	mov byte ptr [rbp - 42], dil
	movzx edi, word ptr [rbx + 538]
	movzx ecx, byte ptr [rcx + rdi]
	movzx eax, byte ptr [rdx + rdi]
	mov byte ptr [rbp - 41], cl
	movzx ecx, byte ptr [rdx + rsi]
	test r12, r12
	jne .L1468ac
	jmp .L146a00
.L1465d9:
	movzx eax, byte ptr [rbx + 524]
	cmp eax, 3
	je .L14661c
	cmp eax, 2
	je .L146602
	cmp eax, 1
	jne .L14753d
	mov r15d, dword ptr [rbx + 572]
	mov r14d, 100000
	jmp .L146640
.L146602:
	mov edi, dword ptr [rbx + 1080]
	.byte 0x67,0xe8,0x02,0x8b,0xff,0xff
	mov esi, dword ptr [rbx + 572]
	mov edi, dword ptr [rbx + 1080]
	jmp .L146634
.L14661c:
	mov edi, dword ptr [rbx + 528]
	.byte 0x67,0xe8,0xe8,0x8a,0xff,0xff
	mov edi, dword ptr [rbx + 528]
	mov esi, dword ptr [rbx + 572]
.L146634:
	mov r15d, eax
	.byte 0x67,0xe8,0x33,0x8b,0xff,0xff
	mov r14d, eax
.L146640:
	lea r12, [rip + png_gamma_significant]
	mov edi, r15d
	call r12
	mov edi, r14d
	mov r13d, eax
	call r12
	mov r12d, eax
	test r13d, r13d
	je .L146678
	movzx esi, word ptr [rbx + 540]
	mov rdi, rbx
	mov edx, r15d
	.byte 0x67,0xe8,0xef,0x8b,0xff,0xff
	mov word ptr [rbx + 550], ax
.L146678:
	test r12d, r12d
	je .L146697
	movzx esi, word ptr [rbx + 540]
	mov rdi, rbx
	mov edx, r14d
	.byte 0x67,0xe8,0xd0,0x8b,0xff,0xff
	mov word ptr [rbx + 540], ax
.L146697:
	movzx eax, word ptr [rbx + 534]
	cmp ax, word ptr [rbx + 536]
	jne .L1466ef
	cmp ax, word ptr [rbx + 538]
	jne .L1466ef
	cmp ax, word ptr [rbx + 540]
	jne .L1466ef
	movzx ecx, word ptr [rbx + 550]
	mov word ptr [rbx + 548], cx
	mov word ptr [rbx + 546], cx
	mov word ptr [rbx + 544], cx
	mov word ptr [rbx + 538], ax
	mov word ptr [rbx + 536], ax
	mov word ptr [rbx + 534], ax
	jmp .L14678d
.L1466ef:
	test r13d, r13d
	je .L14673c
	lea r13, [rip + png_gamma_correct]
	movzx esi, ax
	mov rdi, rbx
	mov edx, r15d
	call r13
	mov word ptr [rbx + 544], ax
	mov rdi, rbx
	mov edx, r15d
	movzx esi, word ptr [rbx + 536]
	call r13
	mov word ptr [rbx + 546], ax
	mov rdi, rbx
	mov edx, r15d
	movzx esi, word ptr [rbx + 538]
	call r13
	mov word ptr [rbx + 548], ax
.L14673c:
	test r12d, r12d
	je .L14678d
	movzx esi, word ptr [rbx + 534]
	lea r15, [rip + png_gamma_correct]
	mov rdi, rbx
	mov edx, r14d
	call r15
	mov word ptr [rbx + 534], ax
	mov rdi, rbx
	mov edx, r14d
	movzx esi, word ptr [rbx + 536]
	call r15
	mov word ptr [rbx + 536], ax
	mov rdi, rbx
	mov edx, r14d
	movzx esi, word ptr [rbx + 538]
	call r15
	mov word ptr [rbx + 538], ax
.L14678d:
	mov byte ptr [rbx + 524], 1
	mov edx, dword ptr [rbx + 204]
	jmp .L146a11
.L14679f:
	cmp eax, 128
	jae .L146a95
	xor edx, edx
	jmp .L146ae0
.L1467b1:
	mov edi, dword ptr [rbx + 528]
	.byte 0x67,0xe8,0x53,0x89,0xff,0xff
	mov edi, dword ptr [rbx + 528]
	mov esi, dword ptr [rbx + 572]
	mov dword ptr [rbp - 52], eax
	.byte 0x67,0xe8,0x9e,0x89,0xff,0xff
	mov r15d, eax
	jmp .L1467e0
.L1467d7:
	mov eax, dword ptr [rbx + 572]
	mov dword ptr [rbp - 52], eax
.L1467e0:
	mov edi, r15d
	.byte 0x67,0xe8,0x67,0x89,0xff,0xff
	movzx edi, word ptr [rbx + 534]
	test eax, eax
	je .L146823
	lea r13, [rip + png_gamma_8bit_correct]
	mov esi, r15d
	call r13
	movzx edi, word ptr [rbx + 536]
	mov esi, r15d
	mov dword ptr [rbp - 48], eax
	call r13
	movzx edi, word ptr [rbx + 538]
	mov esi, r15d
	mov byte ptr [rbp - 42], al
	call r13
	jmp .L146837
.L146823:
	movzx eax, byte ptr [rbx + 536]
	mov dword ptr [rbp - 48], edi
	mov byte ptr [rbp - 42], al
	movzx eax, byte ptr [rbx + 538]
.L146837:
	mov edi, dword ptr [rbp - 52]
	mov byte ptr [rbp - 41], al
	.byte 0x67,0xe8,0x0d,0x89,0xff,0xff
	movzx r15d, word ptr [rbx + 534]
	test eax, eax
	je .L146895
	mov r13d, dword ptr [rbp - 52]
	mov edi, r15d
	mov esi, r13d
	.byte 0x67,0xe8,0x61,0x89,0xff,0xff
	movzx edi, word ptr [rbx + 536]
	mov esi, r13d
	mov r15d, eax
	.byte 0x67,0xe8,0x4e,0x89,0xff,0xff
	lea rcx, [rip + png_gamma_8bit_correct]
	movzx edi, word ptr [rbx + 538]
	mov esi, r13d
	mov r13d, eax
	call rcx
	mov ecx, r13d
	test r12, r12
	jne .L1468ac
	jmp .L146a00
.L146895:
	movzx ecx, byte ptr [rbx + 536]
	movzx eax, byte ptr [rbx + 538]
	test r12, r12
	je .L146a00
.L1468ac:
	movzx r13d, r15b
	movzx edx, cl
	movzx eax, al
	add r14, 2
	xor esi, esi
	jmp .L1468fc
	.byte 0x66,0x90
.L1468c0:
	mov rcx, qword ptr [rbx + 576]
	movzx edi, byte ptr [r14 - 2]
	movzx edi, byte ptr [rcx + rdi]
	mov byte ptr [r14 - 2], dil
	movzx edi, byte ptr [r14 - 1]
	movzx edi, byte ptr [rcx + rdi]
	mov byte ptr [r14 - 1], dil
	movzx edi, byte ptr [r14]
	movzx ecx, byte ptr [rcx + rdi]
.L1468e9:
	mov byte ptr [r14], cl
	inc rsi
	add r14, 3
	cmp r12, rsi
	je .L146a00
.L1468fc:
	movzx edi, word ptr [rbx + 504]
	cmp rsi, rdi
	jae .L1468c0
	mov r8, qword ptr [rbx + 640]
	movzx r10d, byte ptr [r8 + rsi]
	cmp r10d, 255
	je .L1468c0
	test r10d, r10d
	jne .L146937
	mov ecx, dword ptr [rbp - 48]
	mov byte ptr [r14 - 2], cl
	movzx ecx, byte ptr [rbp - 42]
	mov byte ptr [r14 - 1], cl
	movzx ecx, byte ptr [rbp - 41]
	jmp .L1468e9
.L146937:
	mov r9, qword ptr [rbx + 600]
	movzx r11d, byte ptr [r14 - 2]
	mov rdi, qword ptr [rbx + 592]
	movzx r11d, byte ptr [r9 + r11]
	imul r11d, r10d
	not r10b
	movzx r10d, r10b
	imul r10d, r13d
	lea ecx, [r10 + r11 + 128]
	lea r15d, [r10 + r11]
	movzx ecx, ch
	lea ecx, [rcx + r15 + 128]
	movzx ecx, ch
	movzx ecx, byte ptr [rdi + rcx]
	mov byte ptr [r14 - 2], cl
	movzx ecx, byte ptr [r14 - 1]
	movzx r10d, byte ptr [r8 + rsi]
	movzx ecx, byte ptr [r9 + rcx]
	imul ecx, r10d
	xor r10d, 255
	imul r10d, edx
	lea r11d, [r10 + rcx]
	lea ecx, [r10 + rcx + 128]
	movzx ecx, ch
	lea ecx, [rcx + r11 + 128]
	movzx ecx, ch
	movzx ecx, byte ptr [rdi + rcx]
	mov byte ptr [r14 - 1], cl
	movzx ecx, byte ptr [r14]
	movzx r8d, byte ptr [r8 + rsi]
	movzx ecx, byte ptr [r9 + rcx]
	imul ecx, r8d
	xor r8d, 255
	imul r8d, eax
	lea r9d, [r8 + rcx]
	lea ecx, [r8 + rcx + 128]
	movzx ecx, ch
	lea ecx, [rcx + r9 + 128]
	movzx ecx, ch
	movzx ecx, byte ptr [rdi + rcx]
	jmp .L1468e9
.L146a00:
	mov edx, 4294958975
	and edx, dword ptr [rbx + 204]
.L146a0b:
	mov dword ptr [rbx + 204], edx
.L146a11:
	mov eax, edx
	and eax, 4104
	cmp eax, 8
	jne .L1474f4
	cmp byte ptr [rbx + 511], 3
	jne .L1474f4
	movzx edi, word ptr [rbx + 496]
	movzx esi, byte ptr [rbx + 624]
	and edx, 4294963191
	mov ecx, 8
	mov dword ptr [rbx + 204], edx
	lea edx, [rsi - 1]
	movzx eax, di
	cmp dl, 6
	ja .L146e34
	test di, di
	je .L146e34
	mov edx, 8
	sub edx, esi
	mov rsi, qword ptr [rbx + 488]
	cmp ax, 17
	jae .L146a80
	xor edi, edi
	jmp .L146e0e
.L146a80:
	vmovd xmm0, edx
	cmp ax, 33
	jae .L146b26
	xor edi, edi
	jmp .L146cec
.L146a95:
	mov edx, eax
	xor esi, esi
	vpcmpeqd ymm0, ymm0, ymm0
	and edx, -128
.L146aa0:
	vpxor ymm1, ymm0, ymmword ptr [rcx + rsi]
	vpxor ymm2, ymm0, ymmword ptr [rcx + rsi + 32]
	vpxor ymm3, ymm0, ymmword ptr [rcx + rsi + 64]
	vpxor ymm4, ymm0, ymmword ptr [rcx + rsi + 96]
	vmovdqu ymmword ptr [rcx + rsi], ymm1
	vmovdqu ymmword ptr [rcx + rsi + 32], ymm2
	vmovdqu ymmword ptr [rcx + rsi + 64], ymm3
	vmovdqu ymmword ptr [rcx + rsi + 96], ymm4
	sub rsi, -128
	cmp rdx, rsi
	jne .L146aa0
	cmp rdx, rax
	je .L146b1b
	test al, 112
	je .L146b10
.L146ae0:
	mov rsi, rdx
	mov edx, eax
	vpcmpeqd xmm0, xmm0, xmm0
	and edx, -16
	.byte 0x0f,0x1f,0x40,0x00
.L146af0:
	vpxor xmm1, xmm0, xmmword ptr [rcx + rsi]
	vmovdqu xmmword ptr [rcx + rsi], xmm1
	add rsi, 16
	cmp rdx, rsi
	jne .L146af0
	cmp rdx, rax
	je .L146b1b
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L146b10:
	not byte ptr [rcx + rdx]
	inc rdx
	cmp rax, rdx
	jne .L146b10
.L146b1b:
	mov ecx, dword ptr [rbx + 204]
	jmp .L14620c
.L146b26:
	.byte 0xc4,0xe2,0x7d,0x5a,0x15,0x91,0xf8,0x96,0x00
	vmovdqa ymm3, ymmword ptr [rip + png_block_aec380]
	vmovdqa ymm4, ymmword ptr [rip + png_block_ae7f60]
	mov edi, eax
	mov r8d, 32
	vpbroadcastd ymm1, xmm0
	mov r9, rax
	mov r10, rsi
	and edi, 31
	cmovne r8, rdi
	mov rdi, rax
	sub rdi, r8
	nop
.L146b60:
	vmovdqu xmm5, xmmword ptr [r10]
	vmovdqu xmm7, xmmword ptr [r10 + 32]
	vmovdqu xmm6, xmmword ptr [r10 + 16]
	add r9, -32
	vinserti128 ymm5, ymm5, xmmword ptr [r10 + 48], 1
	vinserti128 ymm7, ymm7, xmmword ptr [r10 + 80], 1
	vinserti128 ymm6, ymm6, xmmword ptr [r10 + 64], 1
	vpblendvb ymm5, ymm7, ymm5, ymm2
	vpshufb ymm6, ymm6, ymm4
	vpshufb ymm5, ymm5, ymm3
	vpor ymm5, ymm5, ymm6
	vextracti128 xmm6, ymm5, 1
	vpshufd xmm8, xmm5, 238
	vpmovzxbd ymm5, xmm5
	vpshufd xmm7, xmm6, 238
	vpmovzxbd ymm6, xmm6
	vpmovzxbd ymm8, xmm8
	vpmovzxbd ymm7, xmm7
	vpsrlvd ymm5, ymm5, ymm1
	vpsrlvd ymm8, ymm8, ymm1
	vpsrlvd ymm6, ymm6, ymm1
	vpsrlvd ymm7, ymm7, ymm1
	vpackusdw ymm5, ymm5, ymm8
	vpackusdw ymm6, ymm6, ymm7
	vpermq ymm5, ymm5, 216
	vpermq ymm6, ymm6, 216
	vpackuswb ymm5, ymm5, ymm6
	vextracti128 xmm6, ymm5, 1
	vpextrb byte ptr [r10], xmm5, 0
	vpextrb byte ptr [r10 + 3], xmm5, 1
	vpextrb byte ptr [r10 + 6], xmm5, 2
	vpextrb byte ptr [r10 + 9], xmm5, 3
	vpextrb byte ptr [r10 + 12], xmm5, 4
	vpextrb byte ptr [r10 + 15], xmm5, 5
	vpextrb byte ptr [r10 + 18], xmm5, 6
	vpextrb byte ptr [r10 + 21], xmm5, 7
	vpextrb byte ptr [r10 + 24], xmm6, 0
	vpextrb byte ptr [r10 + 27], xmm6, 1
	vpextrb byte ptr [r10 + 30], xmm6, 2
	vpextrb byte ptr [r10 + 33], xmm6, 3
	vpextrb byte ptr [r10 + 36], xmm6, 4
	vpextrb byte ptr [r10 + 39], xmm6, 5
	vpextrb byte ptr [r10 + 42], xmm6, 6
	vpextrb byte ptr [r10 + 45], xmm6, 7
	vpextrb byte ptr [r10 + 48], xmm5, 8
	vpextrb byte ptr [r10 + 51], xmm5, 9
	vpextrb byte ptr [r10 + 54], xmm5, 10
	vpextrb byte ptr [r10 + 57], xmm5, 11
	vpextrb byte ptr [r10 + 60], xmm5, 12
	vpextrb byte ptr [r10 + 63], xmm5, 13
	vpextrb byte ptr [r10 + 66], xmm5, 14
	vpextrb byte ptr [r10 + 69], xmm5, 15
	vpextrb byte ptr [r10 + 72], xmm6, 8
	vpextrb byte ptr [r10 + 75], xmm6, 9
	vpextrb byte ptr [r10 + 78], xmm6, 10
	vpextrb byte ptr [r10 + 81], xmm6, 11
	vpextrb byte ptr [r10 + 84], xmm6, 12
	vpextrb byte ptr [r10 + 87], xmm6, 13
	vpextrb byte ptr [r10 + 90], xmm6, 14
	vpextrb byte ptr [r10 + 93], xmm6, 15
	add r10, 96
	cmp r8, r9
	jne .L146b60
	cmp r8d, 17
	jb .L146e0e
.L146cec:
	vmovdqa xmm1, xmmword ptr [rip + png_block_ab7510]
	vmovdqa xmm2, xmmword ptr [rip + png_block_ab6ee0]
	vmovdqa xmm3, xmmword ptr [rip + png_block_ab76d0]
	vmovdqa xmm4, xmmword ptr [rip + png_block_ab7ed0]
	mov r10, rdi
	mov edi, eax
	mov r8d, 16
	vpbroadcastd ymm0, xmm0
	and edi, 15
	lea r9, [r10 + 2*r10]
	cmovne r8, rdi
	mov rdi, rax
	add r9, rsi
	sub rdi, r8
	add r8, r10
	sub r8, rax
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L146d40:
	vmovdqu xmm5, xmmword ptr [r9]
	vmovdqu xmm7, xmmword ptr [r9 + 32]
	vmovdqu xmm6, xmmword ptr [r9 + 16]
	vpshufb xmm5, xmm5, xmm2
	vpshufb xmm7, xmm7, xmm1
	vpshufb xmm6, xmm6, xmm4
	vpor xmm5, xmm5, xmm7
	vpshufb xmm5, xmm5, xmm3
	vpor xmm5, xmm5, xmm6
	vpshufd xmm6, xmm5, 238
	vpmovzxbd ymm5, xmm5
	vpmovzxbd ymm6, xmm6
	vpsrlvd ymm5, ymm5, ymm0
	vpsrlvd ymm6, ymm6, ymm0
	vpackusdw ymm5, ymm5, ymm6
	vextracti128 xmm6, ymm5, 1
	vpextrb byte ptr [r9], xmm5, 0
	vpextrb byte ptr [r9 + 3], xmm5, 2
	vpextrb byte ptr [r9 + 6], xmm5, 4
	vpextrb byte ptr [r9 + 9], xmm5, 6
	vpextrb byte ptr [r9 + 12], xmm6, 0
	vpextrb byte ptr [r9 + 15], xmm6, 2
	vpextrb byte ptr [r9 + 18], xmm6, 4
	vpextrb byte ptr [r9 + 21], xmm6, 6
	vpextrb byte ptr [r9 + 24], xmm5, 8
	vpextrb byte ptr [r9 + 27], xmm5, 10
	vpextrb byte ptr [r9 + 30], xmm5, 12
	vpextrb byte ptr [r9 + 33], xmm5, 14
	vpextrb byte ptr [r9 + 36], xmm6, 8
	vpextrb byte ptr [r9 + 39], xmm6, 10
	vpextrb byte ptr [r9 + 42], xmm6, 12
	vpextrb byte ptr [r9 + 45], xmm6, 14
	add r9, 48
	add r8, 16
	jne .L146d40
.L146e0e:
	lea r8, [rdi + 2*rdi]
	add rsi, r8
	mov r8, rax
	sub r8, rdi
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L146e20:
	movzx edi, byte ptr [rsi]
	shrx edi, edi, edx
	mov byte ptr [rsi], dil
	add rsi, 3
	dec r8
	jne .L146e20
.L146e34:
	movzx edx, byte ptr [rbx + 625]
	lea esi, [rdx - 1]
	cmp sil, 6
	ja .L147194
	test ax, ax
	je .L147194
	sub ecx, edx
	mov rdx, qword ptr [rbx + 488]
	cmp ax, 17
	jae .L146e67
	xor esi, esi
	jmp .L14716e
.L146e67:
	vmovd xmm0, ecx
	cmp ax, 33
	jae .L146e78
	xor esi, esi
	jmp .L14704b
.L146e78:
	.byte 0xc4,0xe2,0x7d,0x5a,0x15,0x3f,0xf5,0x96,0x00
	vmovdqa ymm3, ymmword ptr [rip + png_block_aec380]
	vmovdqa ymm4, ymmword ptr [rip + png_block_ae7f60]
	mov esi, eax
	mov edi, 32
	vpbroadcastd ymm1, xmm0
	lea r8, [rdx + 1]
	mov r9, rax
	and esi, 31
	cmovne rdi, rsi
	mov rsi, rax
	sub rsi, rdi
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L146ec0:
	vmovdqu xmm5, xmmword ptr [r8]
	vmovdqu xmm7, xmmword ptr [r8 + 32]
	vmovdqu xmm6, xmmword ptr [r8 + 16]
	add r9, -32
	vinserti128 ymm5, ymm5, xmmword ptr [r8 + 48], 1
	vinserti128 ymm7, ymm7, xmmword ptr [r8 + 80], 1
	vinserti128 ymm6, ymm6, xmmword ptr [r8 + 64], 1
	vpblendvb ymm5, ymm7, ymm5, ymm2
	vpshufb ymm6, ymm6, ymm4
	vpshufb ymm5, ymm5, ymm3
	vpor ymm5, ymm5, ymm6
	vextracti128 xmm6, ymm5, 1
	vpshufd xmm8, xmm5, 238
	vpmovzxbd ymm5, xmm5
	vpshufd xmm7, xmm6, 238
	vpmovzxbd ymm6, xmm6
	vpmovzxbd ymm8, xmm8
	vpmovzxbd ymm7, xmm7
	vpsrlvd ymm5, ymm5, ymm1
	vpsrlvd ymm8, ymm8, ymm1
	vpsrlvd ymm6, ymm6, ymm1
	vpsrlvd ymm7, ymm7, ymm1
	vpackusdw ymm5, ymm5, ymm8
	vpackusdw ymm6, ymm6, ymm7
	vpermq ymm5, ymm5, 216
	vpermq ymm6, ymm6, 216
	vpackuswb ymm5, ymm5, ymm6
	vextracti128 xmm6, ymm5, 1
	vpextrb byte ptr [r8], xmm5, 0
	vpextrb byte ptr [r8 + 3], xmm5, 1
	vpextrb byte ptr [r8 + 6], xmm5, 2
	vpextrb byte ptr [r8 + 9], xmm5, 3
	vpextrb byte ptr [r8 + 12], xmm5, 4
	vpextrb byte ptr [r8 + 15], xmm5, 5
	vpextrb byte ptr [r8 + 18], xmm5, 6
	vpextrb byte ptr [r8 + 21], xmm5, 7
	vpextrb byte ptr [r8 + 24], xmm6, 0
	vpextrb byte ptr [r8 + 27], xmm6, 1
	vpextrb byte ptr [r8 + 30], xmm6, 2
	vpextrb byte ptr [r8 + 33], xmm6, 3
	vpextrb byte ptr [r8 + 36], xmm6, 4
	vpextrb byte ptr [r8 + 39], xmm6, 5
	vpextrb byte ptr [r8 + 42], xmm6, 6
	vpextrb byte ptr [r8 + 45], xmm6, 7
	vpextrb byte ptr [r8 + 48], xmm5, 8
	vpextrb byte ptr [r8 + 51], xmm5, 9
	vpextrb byte ptr [r8 + 54], xmm5, 10
	vpextrb byte ptr [r8 + 57], xmm5, 11
	vpextrb byte ptr [r8 + 60], xmm5, 12
	vpextrb byte ptr [r8 + 63], xmm5, 13
	vpextrb byte ptr [r8 + 66], xmm5, 14
	vpextrb byte ptr [r8 + 69], xmm5, 15
	vpextrb byte ptr [r8 + 72], xmm6, 8
	vpextrb byte ptr [r8 + 75], xmm6, 9
	vpextrb byte ptr [r8 + 78], xmm6, 10
	vpextrb byte ptr [r8 + 81], xmm6, 11
	vpextrb byte ptr [r8 + 84], xmm6, 12
	vpextrb byte ptr [r8 + 87], xmm6, 13
	vpextrb byte ptr [r8 + 90], xmm6, 14
	vpextrb byte ptr [r8 + 93], xmm6, 15
	add r8, 96
	cmp rdi, r9
	jne .L146ec0
	cmp edi, 17
	jb .L14716e
.L14704b:
	vmovdqa xmm1, xmmword ptr [rip + png_block_ab7510]
	vmovdqa xmm2, xmmword ptr [rip + png_block_ab6ee0]
	vmovdqa xmm3, xmmword ptr [rip + png_block_ab76d0]
	vmovdqa xmm4, xmmword ptr [rip + png_block_ab7ed0]
	mov r9, rsi
	mov esi, eax
	mov edi, 16
	vpbroadcastd ymm0, xmm0
	and esi, 15
	lea r8, [r9 + 2*r9]
	cmovne rdi, rsi
	mov rsi, rax
	lea r8, [rdx + r8 + 1]
	sub rsi, rdi
	add rdi, r9
	sub rdi, rax
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1470a0:
	vmovdqu xmm5, xmmword ptr [r8]
	vmovdqu xmm7, xmmword ptr [r8 + 32]
	vmovdqu xmm6, xmmword ptr [r8 + 16]
	vpshufb xmm5, xmm5, xmm2
	vpshufb xmm7, xmm7, xmm1
	vpshufb xmm6, xmm6, xmm4
	vpor xmm5, xmm5, xmm7
	vpshufb xmm5, xmm5, xmm3
	vpor xmm5, xmm5, xmm6
	vpshufd xmm6, xmm5, 238
	vpmovzxbd ymm5, xmm5
	vpmovzxbd ymm6, xmm6
	vpsrlvd ymm5, ymm5, ymm0
	vpsrlvd ymm6, ymm6, ymm0
	vpackusdw ymm5, ymm5, ymm6
	vextracti128 xmm6, ymm5, 1
	vpextrb byte ptr [r8], xmm5, 0
	vpextrb byte ptr [r8 + 3], xmm5, 2
	vpextrb byte ptr [r8 + 6], xmm5, 4
	vpextrb byte ptr [r8 + 9], xmm5, 6
	vpextrb byte ptr [r8 + 12], xmm6, 0
	vpextrb byte ptr [r8 + 15], xmm6, 2
	vpextrb byte ptr [r8 + 18], xmm6, 4
	vpextrb byte ptr [r8 + 21], xmm6, 6
	vpextrb byte ptr [r8 + 24], xmm5, 8
	vpextrb byte ptr [r8 + 27], xmm5, 10
	vpextrb byte ptr [r8 + 30], xmm5, 12
	vpextrb byte ptr [r8 + 33], xmm5, 14
	vpextrb byte ptr [r8 + 36], xmm6, 8
	vpextrb byte ptr [r8 + 39], xmm6, 10
	vpextrb byte ptr [r8 + 42], xmm6, 12
	vpextrb byte ptr [r8 + 45], xmm6, 14
	add r8, 48
	add rdi, 16
	jne .L1470a0
.L14716e:
	lea rdi, [rsi + 2*rsi]
	lea rdx, [rdx + rdi + 1]
	mov rdi, rax
	sub rdi, rsi
	nop dword ptr [rax]
.L147180:
	movzx esi, byte ptr [rdx]
	shrx esi, esi, ecx
	mov byte ptr [rdx], sil
	add rdx, 3
	dec rdi
	jne .L147180
.L147194:
	movzx edx, byte ptr [rbx + 626]
	lea ecx, [rdx - 1]
	cmp cl, 6
	ja .L1474f4
	test ax, ax
	je .L1474f4
	mov ecx, 8
	sub ecx, edx
	mov rdx, qword ptr [rbx + 488]
	cmp ax, 17
	jae .L1471cb
	xor esi, esi
	jmp .L1474ce
.L1471cb:
	vmovd xmm0, ecx
	cmp ax, 33
	jae .L1471dc
	xor esi, esi
	jmp .L1473ab
.L1471dc:
	.byte 0xc4,0xe2,0x7d,0x5a,0x15,0xdb,0xf1,0x96,0x00
	vmovdqa ymm3, ymmword ptr [rip + png_block_aec380]
	vmovdqa ymm4, ymmword ptr [rip + png_block_ae7f60]
	mov esi, eax
	mov edi, 32
	vpbroadcastd ymm1, xmm0
	lea r8, [rdx + 2]
	mov r9, rax
	and esi, 31
	cmovne rdi, rsi
	mov rsi, rax
	sub rsi, rdi
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L147220:
	vmovdqu xmm5, xmmword ptr [r8]
	vmovdqu xmm7, xmmword ptr [r8 + 32]
	vmovdqu xmm6, xmmword ptr [r8 + 16]
	add r9, -32
	vinserti128 ymm5, ymm5, xmmword ptr [r8 + 48], 1
	vinserti128 ymm7, ymm7, xmmword ptr [r8 + 80], 1
	vinserti128 ymm6, ymm6, xmmword ptr [r8 + 64], 1
	vpblendvb ymm5, ymm7, ymm5, ymm2
	vpshufb ymm6, ymm6, ymm4
	vpshufb ymm5, ymm5, ymm3
	vpor ymm5, ymm5, ymm6
	vextracti128 xmm6, ymm5, 1
	vpshufd xmm8, xmm5, 238
	vpmovzxbd ymm5, xmm5
	vpshufd xmm7, xmm6, 238
	vpmovzxbd ymm6, xmm6
	vpmovzxbd ymm8, xmm8
	vpmovzxbd ymm7, xmm7
	vpsrlvd ymm5, ymm5, ymm1
	vpsrlvd ymm8, ymm8, ymm1
	vpsrlvd ymm6, ymm6, ymm1
	vpsrlvd ymm7, ymm7, ymm1
	vpackusdw ymm5, ymm5, ymm8
	vpackusdw ymm6, ymm6, ymm7
	vpermq ymm5, ymm5, 216
	vpermq ymm6, ymm6, 216
	vpackuswb ymm5, ymm5, ymm6
	vextracti128 xmm6, ymm5, 1
	vpextrb byte ptr [r8], xmm5, 0
	vpextrb byte ptr [r8 + 3], xmm5, 1
	vpextrb byte ptr [r8 + 6], xmm5, 2
	vpextrb byte ptr [r8 + 9], xmm5, 3
	vpextrb byte ptr [r8 + 12], xmm5, 4
	vpextrb byte ptr [r8 + 15], xmm5, 5
	vpextrb byte ptr [r8 + 18], xmm5, 6
	vpextrb byte ptr [r8 + 21], xmm5, 7
	vpextrb byte ptr [r8 + 24], xmm6, 0
	vpextrb byte ptr [r8 + 27], xmm6, 1
	vpextrb byte ptr [r8 + 30], xmm6, 2
	vpextrb byte ptr [r8 + 33], xmm6, 3
	vpextrb byte ptr [r8 + 36], xmm6, 4
	vpextrb byte ptr [r8 + 39], xmm6, 5
	vpextrb byte ptr [r8 + 42], xmm6, 6
	vpextrb byte ptr [r8 + 45], xmm6, 7
	vpextrb byte ptr [r8 + 48], xmm5, 8
	vpextrb byte ptr [r8 + 51], xmm5, 9
	vpextrb byte ptr [r8 + 54], xmm5, 10
	vpextrb byte ptr [r8 + 57], xmm5, 11
	vpextrb byte ptr [r8 + 60], xmm5, 12
	vpextrb byte ptr [r8 + 63], xmm5, 13
	vpextrb byte ptr [r8 + 66], xmm5, 14
	vpextrb byte ptr [r8 + 69], xmm5, 15
	vpextrb byte ptr [r8 + 72], xmm6, 8
	vpextrb byte ptr [r8 + 75], xmm6, 9
	vpextrb byte ptr [r8 + 78], xmm6, 10
	vpextrb byte ptr [r8 + 81], xmm6, 11
	vpextrb byte ptr [r8 + 84], xmm6, 12
	vpextrb byte ptr [r8 + 87], xmm6, 13
	vpextrb byte ptr [r8 + 90], xmm6, 14
	vpextrb byte ptr [r8 + 93], xmm6, 15
	add r8, 96
	cmp rdi, r9
	jne .L147220
	cmp edi, 17
	jb .L1474ce
.L1473ab:
	vmovdqa xmm1, xmmword ptr [rip + png_block_ab7510]
	vmovdqa xmm2, xmmword ptr [rip + png_block_ab6ee0]
	vmovdqa xmm3, xmmword ptr [rip + png_block_ab76d0]
	vmovdqa xmm4, xmmword ptr [rip + png_block_ab7ed0]
	mov r9, rsi
	mov esi, eax
	mov edi, 16
	vpbroadcastd ymm0, xmm0
	and esi, 15
	lea r8, [r9 + 2*r9]
	cmovne rdi, rsi
	mov rsi, rax
	lea r8, [rdx + r8 + 2]
	sub rsi, rdi
	add rdi, r9
	sub rdi, rax
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L147400:
	vmovdqu xmm5, xmmword ptr [r8]
	vmovdqu xmm7, xmmword ptr [r8 + 32]
	vmovdqu xmm6, xmmword ptr [r8 + 16]
	vpshufb xmm5, xmm5, xmm2
	vpshufb xmm7, xmm7, xmm1
	vpshufb xmm6, xmm6, xmm4
	vpor xmm5, xmm5, xmm7
	vpshufb xmm5, xmm5, xmm3
	vpor xmm5, xmm5, xmm6
	vpshufd xmm6, xmm5, 238
	vpmovzxbd ymm5, xmm5
	vpmovzxbd ymm6, xmm6
	vpsrlvd ymm5, ymm5, ymm0
	vpsrlvd ymm6, ymm6, ymm0
	vpackusdw ymm5, ymm5, ymm6
	vextracti128 xmm6, ymm5, 1
	vpextrb byte ptr [r8], xmm5, 0
	vpextrb byte ptr [r8 + 3], xmm5, 2
	vpextrb byte ptr [r8 + 6], xmm5, 4
	vpextrb byte ptr [r8 + 9], xmm5, 6
	vpextrb byte ptr [r8 + 12], xmm6, 0
	vpextrb byte ptr [r8 + 15], xmm6, 2
	vpextrb byte ptr [r8 + 18], xmm6, 4
	vpextrb byte ptr [r8 + 21], xmm6, 6
	vpextrb byte ptr [r8 + 24], xmm5, 8
	vpextrb byte ptr [r8 + 27], xmm5, 10
	vpextrb byte ptr [r8 + 30], xmm5, 12
	vpextrb byte ptr [r8 + 33], xmm5, 14
	vpextrb byte ptr [r8 + 36], xmm6, 8
	vpextrb byte ptr [r8 + 39], xmm6, 10
	vpextrb byte ptr [r8 + 42], xmm6, 12
	vpextrb byte ptr [r8 + 45], xmm6, 14
	add r8, 48
	add rdi, 16
	jne .L147400
.L1474ce:
	lea rdi, [rsi + 2*rsi]
	sub rax, rsi
	lea rdx, [rdx + rdi + 2]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L1474e0:
	movzx esi, byte ptr [rdx]
	shrx esi, esi, ecx
	mov byte ptr [rdx], sil
	add rdx, 3
	dec rax
	jne .L1474e0
.L1474f4:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L147506:
	cmp byte ptr [rbx + 524], 3
	jne .L1462f4
	mov edi, dword ptr [rbx + 528]
	.byte 0x67,0xe8,0x31,0x7c,0xff,0xff
	test eax, eax
	jne .L146475
	jmp .L1462f4
.L14752c:
	mov edx, dword ptr [rbx + 204]
.L147532:
	and edx, 4294967167
	jmp .L146a0b
.L14753d:
	lea rsi, [rip + aInvalidBackgro]
	mov rdi, rbx
	.byte 0x67,0xe8,0x53,0x93,0xff,0xff
	ud2
	int3
	.size png_init_read_transformations, . - png_init_read_transformations
.endif

// Updates the image info for the transformations.
.ifndef FROM_C_png_read_transform_info
	.section .text.png_read_transform_info,"ax",@progbits
	.globl png_read_transform_info
	.type png_read_transform_info,@function
png_read_transform_info:
	mov ecx, dword ptr [rdi + 204]
	test ecx, 4096
	je .L147597
	movzx edx, word ptr [rdi + 504]
	movzx eax, byte ptr [rsi + 37]
	cmp al, 3
	jne .L147705
	test dx, dx
	setne al
	shl al, 2
	or al, 2
	cmp qword ptr [rdi + 488], 0
	mov byte ptr [rsi + 37], al
	mov byte ptr [rsi + 36], 8
	mov word ptr [rsi + 34], 0
	je .L14774b
.L147597:
	test cl, cl
	jns .L1475b7
.L14759b:
	movzx eax, word ptr [rdi + 540]
	mov rdx, qword ptr [rdi + 532]
	mov qword ptr [rsi + 202], rdx
	mov word ptr [rsi + 210], ax
.L1475b7:
	mov eax, dword ptr [rdi + 1080]
	mov dword ptr [rsi + 52], eax
	movzx eax, byte ptr [rsi + 36]
	test ecx, 67109888
	je .L1475d6
	cmp al, 16
	jne .L1475d6
	mov al, 8
	mov byte ptr [rsi + 36], 8
.L1475d6:
	test ecx, 16384
	je .L1475e2
	or byte ptr [rsi + 37], 2
.L1475e2:
	test ecx, 6291456
	je .L1475ee
	and byte ptr [rsi + 37], -3
.L1475ee:
	test cl, 64
	je .L14761d
	movzx edx, byte ptr [rsi + 37]
	or edx, 4
	cmp edx, 6
	jne .L14761d
	cmp qword ptr [rdi + 784], 0
	je .L14761d
	cmp al, 8
	jne .L14761d
	mov al, 8
	mov byte ptr [rsi + 37], 3
	test ecx, 512
	jne .L147629
	jmp .L147637
.L14761d:
	test ecx, 512
	je .L147637
	cmp al, 8
	jne .L147637
.L147629:
	cmp byte ptr [rsi + 37], 3
	mov al, 8
	je .L147637
	mov al, 16
	mov byte ptr [rsi + 36], 16
.L147637:
	test cl, 4
	je .L147646
	cmp al, 7
	ja .L147646
	mov al, 8
	mov byte ptr [rsi + 36], 8
.L147646:
	movzx r8d, byte ptr [rsi + 37]
	cmp r8b, 3
	je .L14765b
	test r8b, 2
	jne .L147734
.L14765b:
	mov dl, 1
	mov byte ptr [rsi + 41], 1
	test ecx, 262144
	je .L147677
.L147669:
	and r8b, -5
	mov byte ptr [rsi + 37], r8b
	mov word ptr [rsi + 34], 0
.L147677:
	test r8b, 4
	jne .L147684
	test cx, cx
	js .L14768e
	jmp .L1476a9
.L147684:
	inc dl
	mov byte ptr [rsi + 41], dl
	test cx, cx
	jns .L1476a9
.L14768e:
	test r8b, -3
	jne .L1476a9
	inc dl
	mov byte ptr [rsi + 41], dl
	test ecx, 16777216
	je .L1476a9
	or r8b, 4
	mov byte ptr [rsi + 37], r8b
.L1476a9:
	test ecx, 1048576
	je .L1476d1
	movzx ecx, byte ptr [rdi + 192]
	test cl, cl
	je .L1476c1
	mov eax, ecx
	mov byte ptr [rsi + 36], cl
.L1476c1:
	movzx ecx, byte ptr [rdi + 193]
	test cl, cl
	je .L1476d1
	mov byte ptr [rsi + 41], cl
	jmp .L1476d3
.L1476d1:
	mov ecx, edx
.L1476d3:
	mul cl
	mov byte ptr [rsi + 42], al
	mov ecx, dword ptr [rsi]
	cmp al, 8
	jb .L1476ea
	shr al, 3
	movzx eax, al
	imul rcx, rax
	jmp .L1476f9
.L1476ea:
	movzx eax, al
	imul rcx, rax
	add rcx, 7
	shr rcx, 3
.L1476f9:
	mov qword ptr [rsi + 16], rcx
	mov qword ptr [rdi + 472], rcx
	ret
.L147705:
	test ecx, 33554432
	je .L147717
	test dx, dx
	je .L147717
	or al, 4
	mov byte ptr [rsi + 37], al
.L147717:
	cmp byte ptr [rsi + 36], 7
	ja .L147721
	mov byte ptr [rsi + 36], 8
.L147721:
	mov word ptr [rsi + 34], 0
	test cl, cl
	js .L14759b
	jmp .L1475b7
.L147734:
	mov byte ptr [rsi + 41], 3
	mov dl, 3
	test ecx, 262144
	jne .L147669
	jmp .L147677
.L14774b:
	push rbp
	mov rbp, rsp
	lea rsi, [rip + aPaletteIsNullI]
	.byte 0x67,0xe8,0x44,0x91,0xff,0xff
	ud2
	int3
	int3
	.size png_read_transform_info, . - png_read_transform_info
.endif

// Applies the transformations to a row.
.ifndef FROM_C_png_do_read_transformations
	.section .text.png_do_read_transformations,"ax",@progbits
	.globl png_do_read_transformations
	.type png_do_read_transformations,@function
png_do_read_transformations:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r13, rsi
	mov rsi, qword ptr [rdi + 448]
	mov rbx, rdi
	test rsi, rsi
	je .L14a959
	mov eax, 16448
	and eax, dword ptr [rbx + 200]
	cmp eax, 16384
	je .L14a962
	mov eax, dword ptr [rbx + 204]
	mov qword ptr [rbp - 48], rbx
	test eax, 4096
	je .L147a8a
	cmp byte ptr [r13 + 16], 3
	jne .L147871
	movzx edx, word ptr [rbx + 504]
	mov rcx, qword ptr [rbx + 488]
	mov rdi, qword ptr [rbx + 640]
	mov eax, dword ptr [r13]
	movzx r10d, byte ptr [r13 + 17]
	lea r8, [rsi + 1]
	cmp r10d, 7
	ja .L1478a0
	cmp r10d, 4
	je .L1479a1
	cmp r10d, 2
	je .L14793a
	mov r9, rax
	cmp r10d, 1
	jne .L147a06
	xor r9d, r9d
	test eax, eax
	je .L147a06
	mov r12d, eax
	lea r10d, [rax - 1]
	lea r11, [rsi + rax]
	mov r15d, eax
	neg r12d
	shr r10d, 3
	and r12d, 7
	add r10, r8
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L147840:
	movzx ebx, byte ptr [r10]
	lea r14d, [r12 + 1]
	bt ebx, r12d
	setb byte ptr [r11]
	xor ebx, ebx
	cmp r12d, 7
	cmove r14d, r9d
	sete bl
	dec r11
	sub r10, rbx
	dec r15d
	mov r12d, r14d
	jne .L147840
	jmp .L1479ff
.L147871:
	inc rsi
	test eax, 33554432
	je .L147891
	cmp word ptr [rbx + 504], 0
	je .L147891
	lea rdx, [rbx + 648]
	mov rdi, r13
	jmp .L147896
.L147891:
	mov rdi, r13
	xor edx, edx
.L147896:
	call png_do_expand
	jmp .L147a8a
.L1478a0:
	cmp r10d, 8
	jne .L147a8a
	test dx, dx
	je .L147a1d
.L1478b3:
	test eax, eax
	je .L147920
	mov r8, rax
	jmp .L147907
	.byte 0x0f,0x1f,0x40,0x00
.L1478c0:
	mov byte ptr [rsi + 4*r8], r9b
	movzx r9d, byte ptr [rsi + r8]
	lea r9, [r9 + 2*r9]
	movzx r9d, byte ptr [rcx + r9 + 2]
	mov byte ptr [rsi + 4*r8 - 1], r9b
	movzx r9d, byte ptr [rsi + r8]
	lea r9, [r9 + 2*r9]
	movzx r9d, byte ptr [rcx + r9 + 1]
	mov byte ptr [rsi + 4*r8 - 2], r9b
	movzx r9d, byte ptr [rsi + r8]
	lea r9, [r9 + 2*r9]
	movzx r9d, byte ptr [rcx + r9]
	mov byte ptr [rsi + 4*r8 - 3], r9b
	dec r8
	test r8d, r8d
	je .L147920
.L147907:
	movzx r10d, byte ptr [rsi + r8]
	mov r9b, -1
	cmp dx, r10w
	jbe .L1478c0
	movzx r9d, r10w
	movzx r9d, byte ptr [rdi + r9]
	jmp .L1478c0
.L147920:
	shl eax, 2
	mov byte ptr [r13 + 17], 8
	mov byte ptr [r13 + 19], 32
	mov cl, 4
	mov sil, 6
	mov rdx, rax
	jmp .L147a7e
.L14793a:
	xor r9d, r9d
	test eax, eax
	je .L147a06
	lea r12d, [rax + rax + 6]
	lea r10d, [rax - 1]
	lea r11, [rsi + rax]
	mov r15d, eax
	not r12d
	shr r10d, 2
	and r12d, 6
	add r10, r8
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L147970:
	movzx ebx, byte ptr [r10]
	lea r14d, [r12 + 2]
	shrx ebx, ebx, r12d
	and bl, 3
	mov byte ptr [r11], bl
	xor ebx, ebx
	cmp r12d, 6
	cmove r14d, r9d
	sete bl
	dec r11
	sub r10, rbx
	dec r15d
	mov r12d, r14d
	jne .L147970
	jmp .L1479ff
.L1479a1:
	xor r9d, r9d
	test eax, eax
	je .L147a06
	lea r10d, [rax - 1]
	lea r12d, [4*rax]
	lea r11, [rsi + rax]
	mov r15d, eax
	shr r10d
	and r12d, 4
	add r10, r8
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1479d0:
	movzx ebx, byte ptr [r10]
	lea r14d, [r12 + 4]
	shrx ebx, ebx, r12d
	and bl, 15
	mov byte ptr [r11], bl
	xor ebx, ebx
	cmp r12d, 4
	cmove r14d, r9d
	sete bl
	dec r11
	sub r10, rbx
	dec r15d
	mov r12d, r14d
	jne .L1479d0
.L1479ff:
	mov rbx, qword ptr [rbp - 48]
	mov r9, rax
.L147a06:
	mov byte ptr [r13 + 17], 8
	mov byte ptr [r13 + 19], 8
	mov qword ptr [r13 + 8], r9
	test dx, dx
	jne .L1478b3
.L147a1d:
	lea edx, [rax + 2*rax]
	test eax, eax
	je .L147a6f
	lea rdi, [r8 + rdx - 1]
	add rsi, rax
	.byte 0x0f,0x1f,0x40,0x00
.L147a30:
	movzx r8d, byte ptr [rsi]
	lea r8, [r8 + 2*r8]
	movzx r8d, byte ptr [rcx + r8 + 2]
	mov byte ptr [rdi], r8b
	movzx r8d, byte ptr [rsi]
	lea r8, [r8 + 2*r8]
	movzx r8d, byte ptr [rcx + r8 + 1]
	mov byte ptr [rdi - 1], r8b
	movzx r8d, byte ptr [rsi]
	dec rsi
	lea r8, [r8 + 2*r8]
	movzx r8d, byte ptr [rcx + r8]
	mov byte ptr [rdi - 2], r8b
	add rdi, -3
	dec eax
	jne .L147a30
.L147a6f:
	mov cl, 3
	mov sil, 2
	mov byte ptr [r13 + 17], 8
	mov byte ptr [r13 + 19], 24
.L147a7e:
	mov qword ptr [r13 + 8], rdx
	mov byte ptr [r13 + 16], sil
	mov byte ptr [r13 + 18], cl
.L147a8a:
	mov ecx, dword ptr [rbx + 204]
	mov eax, ecx
	and eax, 262272
	cmp eax, 262144
	jne .L147ac6
	movzx eax, byte ptr [r13 + 16]
	or eax, 2
	cmp eax, 6
	jne .L147ac6
	mov rsi, qword ptr [rbx + 448]
	mov rdi, r13
	xor edx, edx
	inc rsi
	.byte 0x67,0xe8,0x80,0xa9,0x00,0x00
	mov ecx, dword ptr [rbx + 204]
.L147ac6:
	test ecx, 6291456
	je .L147f31
	movzx eax, byte ptr [r13 + 16]
	mov edx, eax
	and edx, 3
	cmp edx, 2
	jne .L147f31
	movzx ecx, word ptr [rbx + 874]
	movzx edi, word ptr [rbx + 876]
	mov rdx, qword ptr [rbx + 448]
	mov r8d, 32768
	mov qword ptr [rbp - 88], r13
	mov qword ptr [rbp - 56], rcx
	add ecx, edi
	inc rdx
	sub r8d, ecx
	cmp byte ptr [r13 + 17], 8
	mov ecx, dword ptr [r13]
	mov qword ptr [rbp - 96], rcx
	jne .L147c0e
	mov r14, qword ptr [rbx + 592]
	test r14, r14
	je .L147d7c
	mov r11, qword ptr [rbx + 600]
	test r11, r11
	je .L147d7c
	xor r9d, r9d
	test ecx, ecx
	je .L147ea0
	mov rsi, qword ptr [rbp - 48]
	mov r15d, ecx
	mov r12, rdx
	jmp .L147b7a
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L147b60:
	movzx ecx, byte ptr [rdx + 3]
	add rdx, 4
	mov byte ptr [r12 + 1], cl
	add r12, 2
	dec r15d
	je .L147ea0
.L147b7a:
	movzx ecx, byte ptr [rdx]
	movzx r10d, byte ptr [rdx + 2]
	movzx r13d, byte ptr [rdx + 1]
	movzx ebx, cl
	cmp bl, r13b
	jne .L147bb0
	cmp cl, r10b
	jne .L147bb0
	mov r13, qword ptr [rsi + 576]
	test r13, r13
	je .L147bed
	add r13, rbx
	jmp .L147be8
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L147bb0:
	movzx ecx, r10b
	movzx r10d, byte ptr [r11 + r13]
	movzx r9d, byte ptr [r11 + rbx]
	imul r9d, dword ptr [rbp - 56]
	movzx ecx, byte ptr [r11 + rcx]
	imul r10d, edi
	imul ecx, r8d
	add r10d, r9d
	mov r9d, 1
	lea r13d, [rcx + r10 + 16384]
	shr r13d, 15
	add r13, r14
.L147be8:
	movzx ecx, byte ptr [r13]
.L147bed:
	mov byte ptr [r12], cl
	test al, 4
	jne .L147b60
	add rdx, 3
	inc r12
	dec r15d
	jne .L147b7a
	jmp .L147ea0
.L147c0e:
	mov r10, qword ptr [rbx + 616]
	test r10, r10
	je .L147dfb
	mov rsi, qword ptr [rbx + 608]
	mov qword ptr [rbp - 104], rsi
	test rsi, rsi
	je .L147dfb
	xor r9d, r9d
	test ecx, ecx
	je .L147ea0
	mov r12d, ecx
	mov r13, rdx
	jmp .L147c71
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L147c50:
	movzx ecx, byte ptr [rdx + 6]
	mov byte ptr [r13 + 2], cl
	movzx ecx, byte ptr [rdx + 7]
	add rdx, 8
	mov byte ptr [r13 + 3], cl
	add r13, 4
	dec r12d
	je .L147ea0
.L147c71:
	movzx r15d, byte ptr [rdx + 2]
	movbe r11w, word ptr [rdx]
	movzx ecx, byte ptr [rdx + 3]
	movbe r14w, word ptr [rdx + 4]
	mov esi, r15d
	shl esi, 8
	movzx ebx, r11w
	or esi, ecx
	cmp esi, ebx
	jne .L147cd0
	cmp r11w, r14w
	jne .L147cd0
	mov rsi, qword ptr [rbp - 48]
	mov rbx, qword ptr [rsi + 584]
	test rbx, rbx
	je .L147d57
	movzx esi, byte ptr [rsi + 568]
	shrx esi, ecx, esi
	lea ecx, [r15 + r15]
	add rcx, qword ptr [rbx + 8*rsi]
	jmp .L147d53
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L147cd0:
	mov r9, qword ptr [rbp - 48]
	movzx r11d, bl
	movzx esi, r14w
	shr ebx, 8
	movzx r14d, sil
	shr esi, 8
	movzx r9d, byte ptr [r9 + 568]
	shrx r11d, r11d, r9d
	shrx ecx, ecx, r9d
	mov r11, qword ptr [r10 + 8*r11]
	mov rcx, qword ptr [r10 + 8*rcx]
	movzx r11d, word ptr [r11 + 2*rbx]
	shrx ebx, r14d, r9d
	movzx ecx, word ptr [rcx + 2*r15]
	imul r11d, dword ptr [rbp - 56]
	mov rbx, qword ptr [r10 + 8*rbx]
	imul ecx, edi
	movzx esi, word ptr [rbx + 2*rsi]
	add ecx, r11d
	imul esi, r8d
	lea ecx, [rsi + rcx + 16384]
	mov esi, 2063
	bextr esi, ecx, esi
	shr ecx, 22
	shrx esi, esi, r9d
	mov r9, qword ptr [rbp - 104]
	and ecx, 510
	add rcx, qword ptr [r9 + 8*rsi]
	mov r9d, 1
.L147d53:
	movzx r11d, word ptr [rcx]
.L147d57:
	movbe word ptr [r13], r11w
	test al, 4
	jne .L147c50
	add rdx, 6
	add r13, 2
	dec r12d
	jne .L147c71
	jmp .L147ea0
.L147d7c:
	xor r9d, r9d
	test ecx, ecx
	je .L147ea0
	mov r10d, ecx
	mov r11, rdx
	jmp .L147da9
	nop
.L147d90:
	movzx ecx, byte ptr [rdx + 3]
	add rdx, 4
	mov byte ptr [r11 + 1], cl
	add r11, 2
	dec r10d
	je .L147ea0
.L147da9:
	movzx r15d, byte ptr [rdx]
	movzx ebx, byte ptr [rdx + 2]
	movzx ecx, byte ptr [rdx + 1]
	cmp r15b, cl
	jne .L147dbf
	cmp r15b, bl
	je .L147de3
.L147dbf:
	movzx r9d, r15b
	imul r9d, dword ptr [rbp - 56]
	movzx r15d, bl
	imul ecx, edi
	imul r15d, r8d
	add ecx, r9d
	mov r9d, 1
	add r15d, ecx
	shr r15d, 15
.L147de3:
	mov byte ptr [r11], r15b
	test al, 4
	jne .L147d90
	add rdx, 3
	inc r11
	dec r10d
	jne .L147da9
	jmp .L147ea0
.L147dfb:
	xor r9d, r9d
	test ecx, ecx
	je .L147ea0
	mov r10d, 1
	mov r11d, ecx
	mov r15, rdx
	jmp .L147e3d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L147e20:
	movzx ecx, byte ptr [r15 + 6]
	mov byte ptr [rdx + 2], cl
	movzx ecx, byte ptr [r15 + 7]
	add r15, 8
	mov byte ptr [rdx + 3], cl
	add rdx, 4
	dec r11d
	je .L147ea0
.L147e3d:
	movbe cx, word ptr [r15]
	movbe si, word ptr [r15 + 2]
	movbe bx, word ptr [r15 + 4]
	movzx ecx, cx
	movzx esi, si
	movzx ebx, bx
	mov r14d, ecx
	mov r12d, ecx
	xor r14d, esi
	xor r12d, ebx
	or r12d, r14d
	cmovne r9d, r10d
	imul ecx, dword ptr [rbp - 56]
	imul esi, edi
	imul ebx, r8d
	add esi, ecx
	lea ecx, [rbx + rsi + 16384]
	mov esi, ecx
	shr ecx, 23
	shr esi, 15
	mov byte ptr [rdx], cl
	mov byte ptr [rdx + 1], sil
	test al, 4
	jne .L147e20
	add r15, 6
	add rdx, 2
	dec r11d
	jne .L147e3d
.L147ea0:
	mov r13, qword ptr [rbp - 88]
	movzx ecx, byte ptr [r13 + 18]
	movzx eax, byte ptr [r13 + 17]
	add cl, -2
	mov byte ptr [r13 + 18], cl
	and byte ptr [r13 + 16], -3
	mul cl
	mov byte ptr [r13 + 19], al
	cmp al, 8
	jb .L147ed1
	shr al, 3
	movzx eax, al
	imul rax, qword ptr [rbp - 96]
	jmp .L147ee1
.L147ed1:
	movzx eax, al
	imul rax, qword ptr [rbp - 96]
	add rax, 7
	shr rax, 3
.L147ee1:
	mov rbx, qword ptr [rbp - 48]
	mov qword ptr [r13 + 8], rax
	mov ecx, dword ptr [rbx + 204]
	test r9d, r9d
	je .L147f31
	mov eax, ecx
	mov byte ptr [rbx + 872], 1
	and eax, 6291456
	cmp eax, 4194304
	jne .L147f1f
	lea rsi, [rip + aPngDoRgbToGray]
	mov rdi, rbx
	.byte 0x67,0xe8,0xb7,0x8b,0xff,0xff
	mov ecx, dword ptr [rbx + 204]
.L147f1f:
	mov eax, ecx
	and eax, 6291456
	cmp eax, 2097152
	je .L14a974
.L147f31:
	test ecx, 16384
	je .L147f5a
	test byte ptr [rbx + 197], 8
	jne .L147f5a
	mov rsi, qword ptr [rbx + 448]
	mov rdi, r13
	inc rsi
	call png_do_gray_to_rgb
	mov ecx, dword ptr [rbx + 204]
.L147f5a:
	test cl, cl
	js .L14813a
.L147f62:
	mov eax, dword ptr [rbx + 204]
	mov ecx, eax
	and ecx, 6299648
	cmp ecx, 8192
	jne .L14824e
	test al, al
	js .L148235
	movzx eax, byte ptr [rbx + 511]
.L147f8b:
	cmp al, 3
	je .L14824e
	mov rcx, qword ptr [rbx + 448]
	mov rdx, qword ptr [rbx + 576]
	mov rsi, qword ptr [rbx + 584]
	mov r14d, dword ptr [rbx + 568]
	mov eax, dword ptr [r13]
	movzx r9d, byte ptr [r13 + 17]
	cmp r9b, 8
	ja .L147fc3
	test rdx, rdx
	jne .L147fd6
.L147fc3:
	cmp r9b, 16
	jne .L14824e
	test rsi, rsi
	je .L14824e
.L147fd6:
	movzx r10d, byte ptr [r13 + 16]
	cmp r10, 6
	ja .L14824e
	lea r11, [rip + jpt_147FF7]
	lea r8, [rcx + 1]
	movsxd r10, dword ptr [r11 + 4*r10]
	add r10, r11
	jmp r10
	cmp r9b, 2
	jne .L1480e2
	test eax, eax
	je .L1480e2
	xor r9d, r9d
	mov r10, r8
	mov dword ptr [rbp - 56], r14d
	mov qword ptr [rbp - 88], r13
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L148020:
	movzx r13d, byte ptr [r10]
	add r9d, 4
	mov ebx, r13d
	mov r12d, r13d
	mov r15d, r13d
	mov r11d, r13d
	shr r13d, 6
	and ebx, -64
	and r12d, 48
	and r15d, 12
	and r11d, 3
	mov edi, ebx
	mov r14d, ebx
	imul r11, r11, 85
	shr edi, 4
	shr r14d, 2
	or r13d, edi
	or r13d, r14d
	mov r14d, r12d
	or r13, rbx
	mov ebx, r12d
	shr r14d, 4
	movzx r11d, byte ptr [rdx + r11]
	shr ebx, 2
	movzx edi, byte ptr [rdx + r13]
	lea ebx, [rbx + 4*r12]
	or r14d, ebx
	or r14, r12
	shr r11b, 6
	movzx ebx, byte ptr [rdx + r14]
	and dil, -64
	mov r14d, r15d
	shr r14d, 2
	shr bl, 2
	and bl, 48
	or bl, dil
	lea edi, [4*r15]
	lea edi, [rdi + 4*rdi]
	or r14d, edi
	or r14, r15
	movzx edi, byte ptr [rdx + r14]
	shr dil, 4
	and dil, 12
	or dil, bl
	or r11b, dil
	mov byte ptr [r10], r11b
	inc r10
	cmp r9d, eax
	jb .L148020
	mov r13, qword ptr [rbp - 88]
	mov rbx, qword ptr [rbp - 48]
	mov r14d, dword ptr [rbp - 56]
	movzx r9d, byte ptr [r13 + 17]
.L1480e2:
	cmp r9b, 4
	je .L149ac3
	movzx r9d, r9b
	cmp r9d, 8
	je .L149aa0
	cmp r9d, 16
	jne .L14824e
	test eax, eax
	je .L14824e
	xor edx, edx
.L14810e:
	movzx edi, byte ptr [rcx + 2*rdx + 2]
	movzx r8d, byte ptr [rcx + 2*rdx + 1]
	shrx edi, edi, r14d
	mov rdi, qword ptr [rsi + 8*rdi]
	movzx edi, word ptr [rdi + 2*r8]
	movbe word ptr [rcx + 2*rdx + 1], di
	inc rdx
	cmp eax, edx
	jne .L14810e
	jmp .L14824e
.L14813a:
	movzx eax, byte ptr [r13 + 16]
	cmp rax, 6
	ja .L147f62
	mov rdx, qword ptr [rbx + 448]
	mov rsi, qword ptr [rbx + 576]
	mov r15, qword ptr [rbx + 592]
	mov r12, qword ptr [rbx + 600]
	mov rdi, qword ptr [rbx + 584]
	mov r10, qword ptr [rbx + 608]
	mov r11, qword ptr [rbx + 616]
	mov r8d, dword ptr [rbx + 568]
	mov r9d, dword ptr [rbx + 200]
	lea rbx, [rip + jpt_1481A2]
	movsxd r14, dword ptr [rbx + 4*rax]
	mov eax, dword ptr [r13]
	lea rcx, [rdx + 1]
	add r14, rbx
	mov rbx, qword ptr [rbp - 48]
	jmp r14
	movzx r9d, byte ptr [r13 + 17]
	dec r9d
	cmp r9d, 15
	ja .L147f62
	lea r10, [rip + jpt_1481C5]
	movsxd r9, dword ptr [r10 + 4*r9]
	add r9, r10
	jmp r9
	test eax, eax
	je .L147f62
	movzx edx, word ptr [rbx + 656]
	mov esi, 7
	mov edi, 32639
	mov r8d, 7
	jmp .L148204
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1481f0:
	sub r8d, 1
	cmovb r8d, esi
	adc rcx, 0
	dec eax
	je .L147f62
.L148204:
	movzx r9d, byte ptr [rcx]
	shrx r10d, r9d, r8d
	and r10d, 1
	cmp r10d, edx
	jne .L1481f0
	mov r10b, 7
	sub r10b, r8b
	shrx r10d, edi, r10d
	and r10d, r9d
	shlx r9d, dword ptr [rbx + 540], r8d
	or r9d, r10d
	mov byte ptr [rcx], r9b
	jmp .L1481f0
.L148235:
	cmp word ptr [rbx + 504], 0
	jne .L14824e
	movzx eax, byte ptr [rbx + 511]
	test al, 4
	je .L147f8b
.L14824e:
	mov eax, dword ptr [rbx + 204]
	mov ecx, eax
	not ecx
	test ecx, 262272
	jne .L148288
	movzx ecx, byte ptr [r13 + 16]
	or ecx, 2
	cmp ecx, 6
	jne .L148288
	mov rsi, qword ptr [rbx + 448]
	mov rdi, r13
	xor edx, edx
	inc rsi
	.byte 0x67,0xe8,0xbe,0xa1,0x00,0x00
	mov eax, dword ptr [rbx + 204]
.L148288:
	test eax, 8388608
	je .L148647
	movzx edx, byte ptr [r13 + 16]
	test dl, 4
	je .L148647
	mov rcx, qword ptr [rbx + 448]
	mov eax, dword ptr [r13]
	movzx esi, byte ptr [r13 + 17]
	cmp esi, 16
	je .L1485e7
	cmp esi, 8
	jne .L148637
	mov rsi, qword ptr [rbx + 592]
	test rsi, rsi
	je .L148637
	test eax, eax
	je .L148647
	and edx, 2
	inc rcx
	add rdx, 2
	lea rcx, [rcx + rdx - 1]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L1482f0:
	movzx edi, byte ptr [rcx]
	movzx edi, byte ptr [rsi + rdi]
	mov byte ptr [rcx], dil
	add rcx, rdx
	dec eax
	jne .L1482f0
	jmp .L148647
	cmp byte ptr [r13 + 17], 8
	jne .L148b88
	test r12, r12
	je .L149113
	test r15, r15
	je .L149113
	test rsi, rsi
	je .L149113
	test eax, eax
	je .L147f62
	xor edx, edx
	jmp .L14834e
.L148338:
	movzx edi, byte ptr [rbx + 540]
.L14833f:
	mov byte ptr [rcx + 2*rdx], dil
	inc rdx
	cmp eax, edx
	je .L147f62
.L14834e:
	movzx edi, byte ptr [rcx + 2*rdx + 1]
	test edi, edi
	je .L148338
	cmp edi, 255
	jne .L148369
	movzx edi, byte ptr [rcx + 2*rdx]
	movzx edi, byte ptr [rsi + rdi]
	jmp .L14833f
.L148369:
	movzx r10d, byte ptr [rcx + 2*rdx]
	movzx r8d, di
	not dil
	movzx edi, dil
	imul di, word ptr [rbx + 550]
	movzx r10d, byte ptr [r12 + r10]
	imul r10d, r8d
	lea edi, [rdi + r10 + 128]
	movzx r8d, di
	mov edi, r8d
	shr edi, 8
	add edi, r8d
	shr edi, 8
	test r9d, 8192
	jne .L14833f
	movzx edi, dil
	movzx edi, byte ptr [r15 + rdi]
	jmp .L14833f
	cmp byte ptr [r13 + 17], 8
	jne .L148c6e
	test rsi, rsi
	je .L149517
	test eax, eax
	je .L147f62
	movzx ecx, word ptr [rbx + 650]
	add rdx, 3
	jmp .L14840e
	nop
.L1483e0:
	movzx r8d, r8w
	movzx edi, di
	movzx r8d, byte ptr [rsi + r8]
	mov byte ptr [rdx - 2], r8b
	movzx edi, byte ptr [rsi + rdi]
	mov byte ptr [rdx - 1], dil
	movzx edi, byte ptr [rdx]
	movzx edi, byte ptr [rsi + rdi]
.L1483ff:
	mov byte ptr [rdx], dil
	add rdx, 3
	dec eax
	je .L147f62
.L14840e:
	movzx r8d, byte ptr [rdx - 2]
	movzx edi, byte ptr [rdx - 1]
	cmp cx, r8w
	jne .L1483e0
	cmp word ptr [rbx + 652], di
	jne .L1483e0
	movzx r9d, byte ptr [rdx]
	cmp word ptr [rbx + 654], r9w
	jne .L1483e0
	movzx edi, byte ptr [rbx + 534]
	mov byte ptr [rdx - 2], dil
	movzx edi, byte ptr [rbx + 536]
	mov byte ptr [rdx - 1], dil
	movzx edi, byte ptr [rbx + 538]
	jmp .L1483ff
	cmp byte ptr [r13 + 17], 8
	jne .L148d8f
	test r12, r12
	je .L149206
	test r15, r15
	je .L149206
	test rsi, rsi
	je .L149206
	test eax, eax
	je .L147f62
	xor edx, edx
	jmp .L1484b3
.L148485:
	movzx edi, byte ptr [rbx + 534]
	mov byte ptr [rcx + 4*rdx], dil
	movzx edi, byte ptr [rbx + 536]
	mov byte ptr [rcx + 4*rdx + 1], dil
	movzx edi, byte ptr [rbx + 538]
.L1484a3:
	mov byte ptr [rcx + 4*rdx + 2], dil
.L1484a8:
	inc rdx
	cmp eax, edx
	je .L147f62
.L1484b3:
	movzx edi, byte ptr [rcx + 4*rdx + 3]
	test edi, edi
	je .L148485
	cmp edi, 255
	jne .L1484e9
	movzx edi, byte ptr [rcx + 4*rdx]
	movzx edi, byte ptr [rsi + rdi]
	mov byte ptr [rcx + 4*rdx], dil
	movzx edi, byte ptr [rcx + 4*rdx + 1]
	movzx edi, byte ptr [rsi + rdi]
	mov byte ptr [rcx + 4*rdx + 1], dil
	movzx edi, byte ptr [rcx + 4*rdx + 2]
	movzx edi, byte ptr [rsi + rdi]
	jmp .L1484a3
.L1484e9:
	movzx r8d, byte ptr [rcx + 4*rdx]
	movzx r11d, word ptr [rbx + 544]
	movzx r10d, byte ptr [r12 + r8]
	mov r8d, edi
	not r8b
	movzx r8d, r8b
	imul r11d, r8d
	imul r10d, edi
	lea ebx, [r10 + r11 + 128]
	lea r14d, [r10 + r11]
	movzx ebx, bh
	lea r10d, [rbx + r14 + 128]
	shr r10d, 8
	test r9d, 8192
	jne .L14853a
	movzx r10d, r10b
	movzx r10d, byte ptr [r15 + r10]
.L14853a:
	mov byte ptr [rcx + 4*rdx], r10b
	mov r11, qword ptr [rbp - 48]
	movzx r10d, byte ptr [rcx + 4*rdx + 1]
	movzx r11d, word ptr [r11 + 546]
	movzx r10d, byte ptr [r12 + r10]
	imul r11d, r8d
	imul r10d, edi
	lea ebx, [r10 + r11 + 128]
	lea r14d, [r10 + r11]
	movzx ebx, bh
	lea r10d, [rbx + r14 + 128]
	shr r10d, 8
	test r9d, 8192
	jne .L14858a
	movzx r10d, r10b
	movzx r10d, byte ptr [r15 + r10]
.L14858a:
	mov byte ptr [rcx + 4*rdx + 1], r10b
	movzx r10d, byte ptr [rcx + 4*rdx + 2]
	movzx r10d, byte ptr [r12 + r10]
	imul r10d, edi
	mov rdi, qword ptr [rbp - 48]
	movzx edi, word ptr [rdi + 548]
	imul edi, r8d
	lea ebx, [r10 + rdi + 128]
	lea r8d, [r10 + rdi]
	movzx edi, bh
	lea edi, [rdi + r8 + 128]
	shr edi, 8
	test r9d, 8192
	jne .L1485d9
	movzx edi, dil
	movzx edi, byte ptr [r15 + rdi]
.L1485d9:
	mov rbx, qword ptr [rbp - 48]
	mov byte ptr [rcx + 4*rdx + 2], dil
	jmp .L1484a8
.L1485e7:
	mov rsi, qword ptr [rbx + 608]
	test rsi, rsi
	je .L148637
	test eax, eax
	je .L148647
	and edx, 2
	mov edi, dword ptr [rbx + 568]
	shr edx
	lea rdx, [4*rdx + 4]
	add rcx, rdx
	nop dword ptr [rax]
.L148610:
	movzx r8d, byte ptr [rcx]
	movzx r9d, byte ptr [rcx - 1]
	shrx r8d, r8d, edi
	mov r8, qword ptr [rsi + 8*r8]
	movzx r8d, word ptr [r8 + 2*r9]
	movbe word ptr [rcx - 1], r8w
	add rcx, rdx
	dec eax
	jne .L148610
	jmp .L148647
.L148637:
	lea rsi, [rip + aPngDoEncodeAlp]
	mov rdi, rbx
	.byte 0x67,0xe8,0x89,0x84,0xff,0xff
.L148647:
	mov eax, dword ptr [rbx + 204]
	test eax, 67108864
	je .L1486d8
	cmp byte ptr [r13 + 17], 16
	jne .L1486d8
	mov rcx, qword ptr [r13 + 8]
	test rcx, rcx
	jle .L1486ba
	mov rax, qword ptr [rbx + 448]
	xor edx, edx
	lea rcx, [rax + rcx + 1]
	inc rax
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L148680:
	movzx esi, byte ptr [rax + 2*rdx]
	movzx edi, byte ptr [rax + 2*rdx + 1]
	sub edi, esi
	mov r8d, edi
	shl r8d, 16
	sub r8d, edi
	add r8d, 8388480
	shr r8d, 24
	add r8b, sil
	lea rsi, [rax + 2*rdx + 2]
	mov byte ptr [rax + rdx], r8b
	inc rdx
	cmp rsi, rcx
	jb .L148680
	mov eax, dword ptr [rbx + 204]
.L1486ba:
	mov byte ptr [r13 + 17], 8
	movzx ecx, byte ptr [r13 + 18]
	lea edx, [8*rcx]
	mov byte ptr [r13 + 19], dl
	imul ecx, dword ptr [r13]
	mov qword ptr [r13 + 8], rcx
.L1486d8:
	test eax, 1024
	je .L148746
	cmp byte ptr [r13 + 17], 16
	jne .L148746
	mov rcx, qword ptr [r13 + 8]
	test rcx, rcx
	jle .L148728
	mov rax, qword ptr [rbx + 448]
	lea rcx, [rax + rcx + 1]
	inc rax
	mov rdx, rax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L148710:
	movzx esi, byte ptr [rax]
	add rax, 2
	mov byte ptr [rdx], sil
	inc rdx
	cmp rax, rcx
	jb .L148710
	mov eax, dword ptr [rbx + 204]
.L148728:
	mov byte ptr [r13 + 17], 8
	movzx ecx, byte ptr [r13 + 18]
	lea edx, [8*rcx]
	mov byte ptr [r13 + 19], dl
	imul ecx, dword ptr [r13]
	mov qword ptr [r13 + 8], rcx
.L148746:
	test al, 64
	je .L14888c
	cmp byte ptr [r13 + 17], 8
	jne .L14887b
	mov rcx, qword ptr [rbx + 448]
	mov rdx, qword ptr [rbx + 784]
	mov rsi, qword ptr [rbx + 792]
	mov eax, dword ptr [r13]
	movzx edi, byte ptr [r13 + 16]
	inc rcx
	test rdx, rdx
	je .L1487de
	cmp dil, 2
	jne .L1487de
	test rax, rax
	je .L14885f
	xor esi, esi
	mov rdi, rcx
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1487a0:
	movzx r8d, byte ptr [rdi]
	movzx r9d, byte ptr [rdi + 1]
	movzx r10d, byte ptr [rdi + 2]
	add rdi, 3
	shr r8d, 3
	shr r9d, 3
	shr r10d, 3
	shl r8d, 10
	shl r9d, 5
	or r9d, r8d
	or r10d, r9d
	movzx r8d, byte ptr [rdx + r10]
	mov byte ptr [rcx + rsi], r8b
	inc rsi
	cmp eax, esi
	jne .L1487a0
	jmp .L148838
.L1487de:
	test rdx, rdx
	je .L148b44
	cmp dil, 6
	jne .L148b44
	test rax, rax
	je .L14885f
	xor esi, esi
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L148800:
	movzx edi, byte ptr [rcx + 4*rsi]
	movzx r8d, byte ptr [rcx + 4*rsi + 1]
	movzx r9d, byte ptr [rcx + 4*rsi + 2]
	shr edi, 3
	shr r8d, 3
	shr r9d, 3
	shl edi, 10
	shl r8d, 5
	or r8d, edi
	or r9d, r8d
	movzx edi, byte ptr [rdx + r9]
	mov byte ptr [rcx + rsi], dil
	inc rsi
	cmp eax, esi
	jne .L148800
.L148838:
	movzx ecx, byte ptr [r13 + 17]
	mov byte ptr [r13 + 16], 3
	mov byte ptr [r13 + 18], 1
	mov byte ptr [r13 + 19], cl
	cmp rcx, 8
	jae .L14886d
	imul rcx, rax
	add rcx, 7
	shr rcx, 3
	jmp .L148877
.L14885f:
	mov byte ptr [r13 + 16], 3
	mov word ptr [r13 + 18], 2049
	mov cl, 8
.L14886d:
	shr cl, 3
	movzx ecx, cl
	imul rcx, rax
.L148877:
	mov qword ptr [r13 + 8], rcx
.L14887b:
	cmp qword ptr [r13 + 8], 0
	je .L14a96b
	mov eax, dword ptr [rbx + 204]
.L14888c:
	test eax, 512
	je .L1488fb
	cmp byte ptr [r13 + 17], 8
	jne .L1488fb
	cmp byte ptr [r13 + 16], 3
	je .L1488fb
	mov rcx, qword ptr [r13 + 8]
	test rcx, rcx
	jle .L1488e3
	mov rax, qword ptr [rbx + 448]
	lea rdx, [rax + 1]
	add rax, rcx
	add rdx, rcx
	add rdx, rcx
	.byte 0x66,0x90
.L1488c0:
	movzx ecx, byte ptr [rax]
	mov byte ptr [rdx - 1], cl
	mov byte ptr [rdx - 2], cl
	add rdx, -2
	lea rcx, [rax - 1]
	cmp rdx, rax
	mov rax, rcx
	ja .L1488c0
	mov rcx, qword ptr [r13 + 8]
	mov eax, dword ptr [rbx + 204]
.L1488e3:
	add rcx, rcx
	mov qword ptr [r13 + 8], rcx
	mov byte ptr [r13 + 17], 16
	movzx ecx, byte ptr [r13 + 18]
	shl cl, 4
	mov byte ptr [r13 + 19], cl
.L1488fb:
	test eax, 16384
	je .L148923
	test byte ptr [rbx + 197], 8
	je .L148923
	mov rsi, qword ptr [rbx + 448]
	mov rdi, r13
	inc rsi
	call png_do_gray_to_rgb
	mov eax, dword ptr [rbx + 204]
.L148923:
	test al, 32
	je .L148940
	mov rsi, qword ptr [rbx + 448]
	mov rdi, r13
	inc rsi
	.byte 0x67,0xe8,0x76,0x92,0x00,0x00
	mov eax, dword ptr [rbx + 204]
.L148940:
	test eax, 524288
	je .L1489ed
	mov rax, qword ptr [rbx + 448]
	mov ecx, dword ptr [r13]
	movzx edx, byte ptr [r13 + 16]
	cmp edx, 4
	je .L14898c
	cmp edx, 6
	jne .L1489ed
	cmp byte ptr [r13 + 17], 8
	jne .L1489ac
	test ecx, ecx
	je .L1489ed
	add rax, qword ptr [r13 + 8]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L148980:
	not byte ptr [rax]
	add rax, -4
	dec ecx
	jne .L148980
	jmp .L1489ed
.L14898c:
	cmp byte ptr [r13 + 17], 8
	jne .L1489cf
	test ecx, ecx
	je .L1489ed
	add rax, qword ptr [r13 + 8]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1489a0:
	not byte ptr [rax]
	add rax, -2
	dec ecx
	jne .L1489a0
	jmp .L1489ed
.L1489ac:
	test ecx, ecx
	je .L1489ed
	add rax, qword ptr [r13 + 8]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1489c0:
	not byte ptr [rax]
	not byte ptr [rax - 1]
	add rax, -8
	dec ecx
	jne .L1489c0
	jmp .L1489ed
.L1489cf:
	test ecx, ecx
	je .L1489ed
	add rax, qword ptr [r13 + 8]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1489e0:
	not byte ptr [rax]
	not byte ptr [rax - 1]
	add rax, -4
	dec ecx
	jne .L1489e0
.L1489ed:
	mov esi, dword ptr [rbx + 204]
	test sil, 8
	je .L149cca
	movzx eax, byte ptr [r13 + 16]
	cmp eax, 3
	je .L149cca
	movzx edi, byte ptr [r13 + 17]
	test al, 2
	jne .L148a23
	movzx r8d, byte ptr [rbx + 632]
	mov edx, 1
	jmp .L148a4e
.L148a23:
	movzx ecx, byte ptr [rbx + 630]
	movzx r9d, byte ptr [rbx + 631]
	mov edx, edi
	movzx r8d, byte ptr [rbx + 629]
	sub edx, ecx
	mov dword ptr [rbp - 76], edx
	mov edx, edi
	sub edx, r9d
	mov dword ptr [rbp - 72], edx
	mov edx, 3
.L148a4e:
	mov rcx, qword ptr [rbx + 448]
	movzx r8d, r8b
	mov r9d, edi
	sub r9d, r8d
	mov dword ptr [rbp - 80], r9d
	test al, 4
	je .L148a7d
	movzx eax, byte ptr [rbx + 633]
	mov r8d, edi
	sub r8d, eax
	mov eax, edx
	inc edx
	mov dword ptr [rbp + 4*rax - 80], r8d
.L148a7d:
	lea rax, [rcx + 1]
	mov edx, edx
	xor r8d, r8d
	mov r9d, 1
	xor r11d, r11d
	xor r10d, r10d
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L148aa0:
	mov ebx, dword ptr [rbp + 4*r11 - 80]
	test ebx, ebx
	setg r14b
	cmp ebx, edi
	setl r15b
	test r14b, r15b
	cmove ebx, r8d
	cmovne r10d, r9d
	mov dword ptr [rbp + 4*r11 - 80], ebx
	inc r11
	cmp rdx, r11
	jne .L148aa0
	test r10d, r10d
	je .L148b3b
	mov rbx, qword ptr [rbp - 48]
	add edi, -2
	rorx esi, edi, 1
	cmp esi, 7
	ja .L149cc4
	lea rdi, [rip + jpt_148AF2]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov rdx, qword ptr [r13 + 8]
	test rdx, rdx
	jle .L149cc4
	lea rsi, [rdx + rcx + 1]
	lea rdi, [rcx + 2]
	mov r8, rax
	cmp rsi, rdi
	cmova rdi, rsi
	mov rsi, rcx
	not rsi
	add rsi, rdi
	cmp rsi, 16
	jb .L149c9e
	cmp rsi, 128
	jae .L149b11
	xor edi, edi
	jmp .L149b9c
.L148b3b:
	mov rbx, qword ptr [rbp - 48]
	jmp .L149cca
.L148b44:
	test rsi, rsi
	je .L14887b
	cmp dil, 3
	jne .L14887b
	test eax, eax
	je .L14887b
	xor edx, edx
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L148b70:
	movzx edi, byte ptr [rcx + rdx]
	movzx edi, byte ptr [rsi + rdi]
	mov byte ptr [rcx + rdx], dil
	inc rdx
	cmp eax, edx
	jne .L148b70
	jmp .L14887b
.L148b88:
	test rdi, rdi
	je .L14917a
	test r10, r10
	je .L14917a
	test r11, r11
	je .L14917a
	test eax, eax
	je .L147f62
	xor edx, edx
	jmp .L148bcc
.L148baf:
	movzx ebx, word ptr [rbx + 540]
.L148bb6:
	mov byte ptr [rcx + 4*rdx], bh
	mov byte ptr [rcx + 4*rdx + 1], bl
.L148bbd:
	mov rbx, qword ptr [rbp - 48]
	inc rdx
	cmp eax, edx
	je .L147f62
.L148bcc:
	movbe si, word ptr [rcx + 4*rdx + 2]
	test si, si
	je .L148baf
	movzx esi, si
	cmp esi, 65535
	jne .L148bfb
	movzx esi, byte ptr [rcx + 4*rdx + 1]
	movzx ebx, byte ptr [rcx + 4*rdx]
	shrx esi, esi, r8d
	mov rsi, qword ptr [rdi + 8*rsi]
	movzx ebx, word ptr [rsi + 2*rbx]
	jmp .L148bb6
.L148bfb:
	movzx ebx, byte ptr [rcx + 4*rdx + 1]
	movzx r14d, byte ptr [rcx + 4*rdx]
	shrx ebx, ebx, r8d
	mov rbx, qword ptr [r11 + 8*rbx]
	movzx ebx, word ptr [rbx + 2*r14]
	mov r14, qword ptr [rbp - 48]
	movzx r14d, word ptr [r14 + 550]
	imul ebx, esi
	xor esi, 65535
	imul esi, r14d
	lea r14d, [rbx + rsi + 32768]
	add ebx, esi
	shr r14d, 16
	lea esi, [r14 + rbx + 32768]
	mov ebx, esi
	shr ebx, 16
	test r9d, 8192
	jne .L148c63
	movzx ebx, bl
	shr esi, 24
	shrx ebx, ebx, r8d
	mov rbx, qword ptr [r10 + 8*rbx]
	movzx ebx, word ptr [rbx + 2*rsi]
.L148c63:
	movbe word ptr [rcx + 4*rdx], bx
	jmp .L148bbd
.L148c6e:
	test rdi, rdi
	je .L149580
	test eax, eax
	je .L147f62
	movzx ecx, word ptr [rbx + 650]
	lea rsi, [rbx + 538]
	add rdx, 6
	mov qword ptr [rbp - 56], rsi
	jmp .L148cf7
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L148ca0:
	shrx ebx, r12d, r8d
	shrx r10d, r10d, r8d
	add r9d, r9d
	mov rbx, qword ptr [rdi + 8*rbx]
	movzx r11d, word ptr [rbx + 2*r11]
	mov ebx, r15d
	movbe word ptr [rdx - 5], r11w
	shrx r11d, r13d, r8d
	mov r11, qword ptr [rdi + 8*r11]
	movzx r11d, word ptr [r11 + 2*rbx]
	mov rbx, qword ptr [rbp - 48]
	movbe word ptr [rdx - 3], r11w
	add r9, qword ptr [rdi + 8*r10]
.L148cdd:
	movzx r9d, word ptr [r9]
	mov r13, rsi
	movbe word ptr [rdx - 1], r9w
	add rdx, 6
	dec eax
	je .L147f62
.L148cf7:
	movzx r11d, byte ptr [rdx - 5]
	movzx r12d, byte ptr [rdx - 4]
	mov rsi, r13
	movzx r9d, byte ptr [rdx - 1]
	movzx r10d, byte ptr [rdx]
	movzx r13d, byte ptr [rdx - 2]
	movzx r15d, byte ptr [rdx - 3]
	mov ebx, r11d
	shl ebx, 8
	or ebx, r12d
	cmp ebx, ecx
	jne .L148ca0
	mov r14, qword ptr [rbp - 48]
	mov ebx, r15d
	shl ebx, 8
	or ebx, r13d
	movzx r14d, word ptr [r14 + 652]
	cmp ebx, r14d
	jne .L148ca0
	mov r14, qword ptr [rbp - 48]
	mov ebx, r9d
	shl ebx, 8
	or ebx, r10d
	movzx r14d, word ptr [r14 + 654]
	cmp ebx, r14d
	jne .L148ca0
	mov rbx, qword ptr [rbp - 48]
	movzx r9d, word ptr [rbx + 534]
	movbe word ptr [rdx - 5], r9w
	movzx r9d, word ptr [rbx + 536]
	movbe word ptr [rdx - 3], r9w
	mov r9, qword ptr [rbp - 56]
	jmp .L148cdd
.L148d8f:
	test rdi, rdi
	je .L1492fe
	test r10, r10
	je .L1492fe
	test r11, r11
	je .L1492fe
	test eax, eax
	je .L147f62
	xor edx, edx
	jmp .L148df3
.L148db6:
	mov rsi, qword ptr [rbp - 48]
	movzx ebx, word ptr [rsi + 534]
	mov byte ptr [rcx + 8*rdx], bh
	mov byte ptr [rcx + 8*rdx + 1], bl
	mov rbx, qword ptr [rbp - 48]
	movzx esi, word ptr [rbx + 536]
	movbe word ptr [rcx + 8*rdx + 2], si
	movzx esi, word ptr [rbx + 538]
	movbe word ptr [rcx + 8*rdx + 4], si
.L148de8:
	inc rdx
	cmp eax, edx
	je .L147f62
.L148df3:
	movbe si, word ptr [rcx + 8*rdx + 6]
	test si, si
	je .L148db6
	movzx esi, si
	cmp esi, 65535
	jne .L148e68
	movzx esi, byte ptr [rcx + 8*rdx + 1]
	movzx ebx, byte ptr [rcx + 8*rdx]
	shrx esi, esi, r8d
	mov rsi, qword ptr [rdi + 8*rsi]
	movzx ebx, word ptr [rsi + 2*rbx]
	mov byte ptr [rcx + 8*rdx], bh
	mov byte ptr [rcx + 8*rdx + 1], bl
	movzx esi, byte ptr [rcx + 8*rdx + 3]
	movzx ebx, byte ptr [rcx + 8*rdx + 2]
	shrx esi, esi, r8d
	mov rsi, qword ptr [rdi + 8*rsi]
	movzx esi, word ptr [rsi + 2*rbx]
	movbe word ptr [rcx + 8*rdx + 2], si
	movzx esi, byte ptr [rcx + 8*rdx + 5]
	movzx ebx, byte ptr [rcx + 8*rdx + 4]
	shrx esi, esi, r8d
	mov rsi, qword ptr [rdi + 8*rsi]
	movzx esi, word ptr [rsi + 2*rbx]
	movbe word ptr [rcx + 8*rdx + 4], si
	jmp .L148fba
.L148e68:
	movzx ebx, byte ptr [rcx + 8*rdx + 1]
	movzx r14d, byte ptr [rcx + 8*rdx]
	mov r15d, esi
	xor r15d, 65535
	shrx ebx, ebx, r8d
	mov rbx, qword ptr [r11 + 8*rbx]
	movzx ebx, word ptr [rbx + 2*r14]
	mov r14, qword ptr [rbp - 48]
	movzx r14d, word ptr [r14 + 544]
	imul ebx, esi
	imul r14d, r15d
	lea r12d, [rbx + r14 + 32768]
	add ebx, r14d
	shr r12d, 16
	lea ebx, [r12 + rbx + 32768]
	mov r12d, ebx
	shr r12d, 16
	test r9d, 8192
	jne .L148ed9
	movzx r14d, r12b
	shr ebx, 24
	shrx r14d, r14d, r8d
	mov r14, qword ptr [r10 + 8*r14]
	movzx r12d, word ptr [r14 + 2*rbx]
.L148ed9:
	movbe word ptr [rcx + 8*rdx], r12w
	movzx ebx, byte ptr [rcx + 8*rdx + 3]
	movzx r14d, byte ptr [rcx + 8*rdx + 2]
	shrx ebx, ebx, r8d
	mov rbx, qword ptr [r11 + 8*rbx]
	movzx ebx, word ptr [rbx + 2*r14]
	mov r14, qword ptr [rbp - 48]
	movzx r14d, word ptr [r14 + 546]
	imul ebx, esi
	imul r14d, r15d
	lea r12d, [rbx + r14 + 32768]
	add ebx, r14d
	shr r12d, 16
	lea ebx, [r12 + rbx + 32768]
	mov r12d, ebx
	shr r12d, 16
	test r9d, 8192
	jne .L148f48
	movzx r14d, r12b
	shr ebx, 24
	shrx r14d, r14d, r8d
	mov r14, qword ptr [r10 + 8*r14]
	movzx r12d, word ptr [r14 + 2*rbx]
.L148f48:
	movbe word ptr [rcx + 8*rdx + 2], r12w
	movzx ebx, byte ptr [rcx + 8*rdx + 5]
	movzx r14d, byte ptr [rcx + 8*rdx + 4]
	shrx ebx, ebx, r8d
	mov rbx, qword ptr [r11 + 8*rbx]
	movzx ebx, word ptr [rbx + 2*r14]
	imul esi, ebx
	mov rbx, qword ptr [rbp - 48]
	movzx ebx, word ptr [rbx + 548]
	imul r15d, ebx
	mov ebx, esi
	lea esi, [rsi + r15 + 32768]
	add ebx, r15d
	shr esi, 16
	lea esi, [rsi + rbx + 32768]
	mov ebx, esi
	shr ebx, 16
	test r9d, 8192
	jne .L148fb3
	movzx ebx, bl
	shr esi, 24
	shrx ebx, ebx, r8d
	mov rbx, qword ptr [r10 + 8*rbx]
	movzx ebx, word ptr [rbx + 2*rsi]
.L148fb3:
	movbe word ptr [rcx + 8*rdx + 4], bx
.L148fba:
	mov rbx, qword ptr [rbp - 48]
	jmp .L148de8
	mov rcx, qword ptr [r13 + 8]
	test rcx, rcx
	jle .L149cc4
	add rcx, rax
	xor esi, esi
	xor edi, edi
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L148fe0:
	movsxd rdi, edi
	movzx r8d, byte ptr [rax]
	movzx r9d, byte ptr [rbp + 4*rdi - 80]
	inc edi
	cmp edi, edx
	cmovge edi, esi
	shrx r8d, r8d, r9d
	mov byte ptr [rax], r8b
	inc rax
	cmp rax, rcx
	jb .L148fe0
	jmp .L149cc4
	mov rdi, qword ptr [r13 + 8]
	test rdi, rdi
	jle .L149cc4
	mov edx, dword ptr [rbp - 80]
	mov esi, 15
	lea r10, [rdi + rcx + 1]
	lea r9, [rcx + 2]
	not rcx
	shrx r8d, esi, edx
	mov esi, r8d
	shl esi, 4
	or esi, r8d
	cmp r10, r9
	cmova r9, r10
	add rcx, r9
	mov r9, rax
	cmp rcx, 16
	jb .L149c70
	vmovd xmm0, edx
	vmovd xmm1, esi
	cmp rcx, 32
	jae .L149bda
	xor r8d, r8d
.L149064:
	mov r10, rcx
	vpbroadcastd ymm0, xmm0
	vpbroadcastd ymm1, xmm1
	and r10, -16
	lea r9, [rax + r10]
.L149079:
	vpmovzxbd ymm2, qword ptr [rax + r8 + 8]
	vpmovzxbd ymm3, qword ptr [rax + r8]
	vpsrlvd ymm3, ymm3, ymm0
	vpsrlvd ymm2, ymm2, ymm0
	vpand ymm2, ymm2, ymm1
	vpand ymm3, ymm3, ymm1
	vpackusdw ymm2, ymm3, ymm2
	vextracti128 xmm3, ymm2, 1
	vpackuswb xmm2, xmm2, xmm3
	vpshufd xmm2, xmm2, 216
	vmovdqu xmmword ptr [rax + r8], xmm2
	add r8, 16
	cmp r10, r8
	jne .L149079
	cmp rcx, r10
	jne .L149c70
	jmp .L149cc4
	mov rcx, qword ptr [r13 + 8]
	test rcx, rcx
	jle .L149cc4
	add rcx, rax
	xor esi, esi
	xor edi, edi
	nop dword ptr [rax]
.L1490e0:
	movbe r8w, word ptr [rax]
	movsxd rdi, edi
	movzx r9d, byte ptr [rbp + 4*rdi - 80]
	inc edi
	cmp edi, edx
	cmovge edi, esi
	movzx r8d, r8w
	shrx r8d, r8d, r9d
	movbe word ptr [rax], r8w
	add rax, 2
	cmp rax, rcx
	jb .L1490e0
	jmp .L149cc4
.L149113:
	test eax, eax
	je .L147f62
	xor ecx, ecx
	jmp .L149160
.L14911f:
	movzx edi, si
	not sil
	movzx r8d, byte ptr [rdx + 2*rcx + 1]
	movzx esi, sil
	imul si, word ptr [rbx + 540]
	imul r8d, edi
	lea esi, [rsi + r8 + 128]
	movzx edi, si
	mov esi, edi
	shr esi, 8
	add esi, edi
	shr esi, 8
.L149150:
	mov byte ptr [rdx + 2*rcx + 1], sil
.L149155:
	inc rcx
	cmp eax, ecx
	je .L147f62
.L149160:
	movzx esi, byte ptr [rdx + 2*rcx + 2]
	cmp esi, 255
	je .L149155
	test esi, esi
	jne .L14911f
	movzx esi, byte ptr [rbx + 540]
	jmp .L149150
.L14917a:
	test eax, eax
	je .L147f62
	xor edx, edx
	jmp .L1491da
.L149186:
	movzx edi, word ptr [rcx + 4*rdx]
	movzx r8d, word ptr [rbx + 540]
	rol di, 8
	movzx edi, di
	imul edi, esi
	xor esi, 65535
	imul esi, r8d
	mov r8d, esi
	lea esi, [rsi + rdi + 32768]
	add r8d, edi
	shr esi, 16
	lea esi, [rsi + r8 + 32768]
	mov edi, esi
	shr esi, 24
	shr edi, 16
	mov byte ptr [rcx + 4*rdx], sil
	mov byte ptr [rcx + 4*rdx + 1], dil
.L1491cf:
	inc rdx
	cmp eax, edx
	je .L147f62
.L1491da:
	movbe si, word ptr [rcx + 4*rdx + 2]
	cmp si, -1
	je .L1491cf
	movzx esi, si
	test esi, esi
	jne .L149186
	mov rsi, qword ptr [rbp - 48]
	movzx ebx, word ptr [rsi + 540]
	mov byte ptr [rcx + 4*rdx], bh
	mov byte ptr [rcx + 4*rdx + 1], bl
	mov rbx, qword ptr [rbp - 48]
	jmp .L1491cf
.L149206:
	test eax, eax
	je .L147f62
	xor ecx, ecx
	jmp .L1492c3
.L149215:
	movzx r8d, byte ptr [rdx + 4*rcx + 1]
	movzx r9d, word ptr [rbx + 534]
	mov edi, esi
	not dil
	movzx edi, dil
	imul r8d, esi
	imul r9d, edi
	lea ebx, [r8 + r9 + 128]
	add r8d, r9d
	mov r9, qword ptr [rbp - 48]
	movzx ebx, bh
	lea ebx, [rbx + r8 + 128]
	mov byte ptr [rdx + 4*rcx + 1], bh
	movzx r8d, byte ptr [rdx + 4*rcx + 2]
	movzx r9d, word ptr [r9 + 536]
	imul r8d, esi
	imul r9d, edi
	lea ebx, [r8 + r9 + 128]
	add r8d, r9d
	movzx ebx, bh
	lea ebx, [rbx + r8 + 128]
	mov byte ptr [rdx + 4*rcx + 2], bh
	movzx r8d, byte ptr [rdx + 4*rcx + 3]
	imul r8d, esi
	mov rsi, qword ptr [rbp - 48]
	movzx esi, word ptr [rsi + 538]
	imul esi, edi
	lea ebx, [r8 + rsi + 128]
	add r8d, esi
	movzx esi, bh
	lea ebx, [rsi + r8 + 128]
	mov byte ptr [rdx + 4*rcx + 3], bh
	mov rbx, qword ptr [rbp - 48]
.L1492b8:
	inc rcx
	cmp eax, ecx
	je .L147f62
.L1492c3:
	movzx esi, byte ptr [rdx + 4*rcx + 4]
	cmp esi, 255
	je .L1492b8
	test esi, esi
	jne .L149215
	movzx esi, byte ptr [rbx + 534]
	mov byte ptr [rdx + 4*rcx + 1], sil
	movzx esi, byte ptr [rbx + 536]
	mov byte ptr [rdx + 4*rcx + 2], sil
	movzx esi, byte ptr [rbx + 538]
	mov byte ptr [rdx + 4*rcx + 3], sil
	jmp .L1492b8
.L1492fe:
	test eax, eax
	je .L147f62
	xor edx, edx
	jmp .L1493f5
.L14930d:
	movzx edi, word ptr [rcx + 8*rdx]
	movzx r11d, word ptr [rbx + 534]
	mov r8d, esi
	xor r8d, 65535
	rol di, 8
	imul r11d, r8d
	movzx r10d, di
	movbe di, word ptr [rcx + 8*rdx + 2]
	imul r10d, esi
	lea ebx, [r10 + r11]
	lea r10d, [r10 + r11 + 32768]
	shr r10d, 16
	movzx r9d, di
	movbe di, word ptr [rcx + 8*rdx + 4]
	lea r10d, [r10 + rbx + 32768]
	mov rbx, qword ptr [rbp - 48]
	imul r9d, esi
	mov r11d, r10d
	shr r10d, 24
	shr r11d, 16
	mov byte ptr [rcx + 8*rdx], r10b
	mov byte ptr [rcx + 8*rdx + 1], r11b
	movzx r10d, word ptr [rbx + 536]
	movzx edi, di
	imul edi, esi
	imul r10d, r8d
	lea r11d, [r9 + r10 + 32768]
	add r9d, r10d
	shr r11d, 16
	lea r9d, [r11 + r9 + 32768]
	mov r10d, r9d
	shr r9d, 24
	shr r10d, 16
	mov byte ptr [rcx + 8*rdx + 2], r9b
	mov byte ptr [rcx + 8*rdx + 3], r10b
	movzx esi, word ptr [rbx + 538]
	imul esi, r8d
	lea r8d, [rdi + rsi + 32768]
	add edi, esi
	shr r8d, 16
	lea esi, [r8 + rdi + 32768]
	mov edi, esi
	shr esi, 24
	shr edi, 16
	mov byte ptr [rcx + 8*rdx + 4], sil
	mov byte ptr [rcx + 8*rdx + 5], dil
.L1493ea:
	inc rdx
	cmp eax, edx
	je .L147f62
.L1493f5:
	movbe si, word ptr [rcx + 8*rdx + 6]
	cmp si, -1
	je .L1493ea
	movzx esi, si
	test esi, esi
	jne .L14930d
	mov rsi, qword ptr [rbp - 48]
	movzx ebx, word ptr [rsi + 534]
	mov byte ptr [rcx + 8*rdx], bh
	mov byte ptr [rcx + 8*rdx + 1], bl
	mov rbx, qword ptr [rbp - 48]
	movzx esi, word ptr [rbx + 536]
	movbe word ptr [rcx + 8*rdx + 2], si
	movzx esi, word ptr [rbx + 538]
	movbe word ptr [rcx + 8*rdx + 4], si
	jmp .L1493ea
	cmp r9b, 8
	jne .L149819
	test eax, eax
	je .L14824e
	xor ecx, ecx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L149460:
	movzx esi, byte ptr [r8 + 2*rcx]
	movzx esi, byte ptr [rdx + rsi]
	mov byte ptr [r8 + 2*rcx], sil
	inc rcx
	cmp eax, ecx
	jne .L149460
	jmp .L14824e
	cmp r9b, 8
	jne .L14985e
	test eax, eax
	je .L14824e
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L149490:
	movzx ecx, byte ptr [r8]
	movzx ecx, byte ptr [rdx + rcx]
	mov byte ptr [r8], cl
	movzx ecx, byte ptr [r8 + 1]
	movzx ecx, byte ptr [rdx + rcx]
	mov byte ptr [r8 + 1], cl
	movzx ecx, byte ptr [r8 + 2]
	movzx ecx, byte ptr [rdx + rcx]
	mov byte ptr [r8 + 2], cl
	add r8, 3
	dec eax
	jne .L149490
	jmp .L14824e
	cmp r9b, 8
	jne .L1498d3
	test eax, eax
	je .L14824e
	xor ecx, ecx
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1494e0:
	movzx esi, byte ptr [r8 + 4*rcx]
	movzx esi, byte ptr [rdx + rsi]
	mov byte ptr [r8 + 4*rcx], sil
	movzx esi, byte ptr [r8 + 4*rcx + 1]
	movzx esi, byte ptr [rdx + rsi]
	mov byte ptr [r8 + 4*rcx + 1], sil
	movzx esi, byte ptr [r8 + 4*rcx + 2]
	movzx esi, byte ptr [rdx + rsi]
	mov byte ptr [r8 + 4*rcx + 2], sil
	inc rcx
	cmp eax, ecx
	jne .L1494e0
	jmp .L14824e
.L149517:
	test eax, eax
	je .L147f62
	movzx ecx, word ptr [rbx + 650]
	add rdx, 3
	jmp .L14953c
	.byte 0x0f,0x1f,0x40,0x00
.L149530:
	add rdx, 3
	dec eax
	je .L147f62
.L14953c:
	movzx esi, byte ptr [rdx - 2]
	cmp cx, si
	jne .L149530
	movzx esi, byte ptr [rdx - 1]
	cmp word ptr [rbx + 652], si
	jne .L149530
	movzx esi, byte ptr [rdx]
	cmp word ptr [rbx + 654], si
	jne .L149530
	movzx esi, byte ptr [rbx + 534]
	mov byte ptr [rdx - 2], sil
	movzx esi, byte ptr [rbx + 536]
	mov byte ptr [rdx - 1], sil
	movzx esi, byte ptr [rbx + 538]
	mov byte ptr [rdx], sil
	jmp .L149530
.L149580:
	test eax, eax
	je .L147f62
	movzx ecx, word ptr [rbx + 650]
	add rdx, 6
	jmp .L1495ac
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1495a0:
	add rdx, 6
	dec eax
	je .L147f62
.L1495ac:
	movbe si, word ptr [rdx - 5]
	movzx esi, si
	cmp esi, ecx
	jne .L1495a0
	movbe si, word ptr [rdx - 3]
	movzx edi, word ptr [rbx + 652]
	movzx esi, si
	cmp esi, edi
	jne .L1495a0
	movbe si, word ptr [rdx - 1]
	movzx edi, word ptr [rbx + 654]
	movzx esi, si
	cmp esi, edi
	jne .L1495a0
	movzx esi, word ptr [rbx + 534]
	movbe word ptr [rdx - 5], si
	movzx esi, word ptr [rbx + 536]
	movbe word ptr [rdx - 3], si
	movzx esi, word ptr [rbx + 538]
	movbe word ptr [rdx - 1], si
	jmp .L1495a0
	test rsi, rsi
	je .L149952
	test eax, eax
	je .L147f62
	movzx edx, word ptr [rbx + 656]
	mov edi, 4
	mov r8d, 3855
	mov r9d, 4
	jmp .L149680
.L149635:
	mov ebx, r11d
	shl ebx, 4
	or ebx, r11d
	movzx r11d, byte ptr [rsi + rbx]
	mov bl, 4
	sub bl, r9b
	shrx ebx, r8d, ebx
	and ebx, r10d
	shr r11d, 4
	shlx r10d, r11d, r9d
	or r10d, ebx
	mov rbx, qword ptr [rbp - 48]
.L149660:
	mov byte ptr [rcx], r10b
	xor r10d, r10d
	test r9d, r9d
	lea r9d, [r9 - 4]
	sete r10b
	cmove r9d, edi
	add rcx, r10
	dec eax
	je .L147f62
.L149680:
	movzx r10d, byte ptr [rcx]
	shrx r11d, r10d, r9d
	and r11d, 15
	cmp r11d, edx
	jne .L149635
	mov r11b, 4
	sub r11b, r9b
	shrx r11d, r8d, r11d
	and r11d, r10d
	shlx r10d, dword ptr [rbx + 540], r9d
	movzx r10d, r10b
	or r10d, r11d
	jmp .L149660
	test rsi, rsi
	je .L1499c1
	test eax, eax
	je .L147f62
	movzx edx, word ptr [rbx + 656]
	mov edi, 6
	mov r8d, 16191
	mov r9d, 6
	jmp .L149726
.L1496dd:
	mov r11d, r11d
	mov bl, 6
	imul r11, r11, 85
	sub bl, r9b
	shrx ebx, r8d, ebx
	and ebx, r10d
	movzx r11d, byte ptr [rsi + r11]
	shr r11d, 6
	shlx r10d, r11d, r9d
	or r10d, ebx
	mov rbx, qword ptr [rbp - 48]
.L149706:
	mov byte ptr [rcx], r10b
	xor r10d, r10d
	test r9d, r9d
	lea r9d, [r9 - 2]
	sete r10b
	cmove r9d, edi
	add rcx, r10
	dec eax
	je .L147f62
.L149726:
	movzx r10d, byte ptr [rcx]
	shrx r11d, r10d, r9d
	and r11d, 3
	cmp r11d, edx
	jne .L1496dd
	mov r11b, 6
	sub r11b, r9b
	shrx r11d, r8d, r11d
	and r11d, r10d
	shlx r10d, dword ptr [rbx + 540], r9d
	movzx r10d, r10b
	or r10d, r11d
	jmp .L149706
	test rsi, rsi
	je .L149a30
	test eax, eax
	je .L147f62
	movzx edx, word ptr [rbx + 656]
	xor edi, edi
	jmp .L14978c
.L149774:
	movzx r8d, r8w
	movzx r8d, byte ptr [rsi + r8]
.L14977d:
	mov byte ptr [rcx + rdi], r8b
	inc rdi
	cmp eax, edi
	je .L147f62
.L14978c:
	movzx r8d, byte ptr [rcx + rdi]
	cmp dx, r8w
	jne .L149774
	movzx r8d, byte ptr [rbx + 540]
	jmp .L14977d
	test rdi, rdi
	je .L149a64
	test eax, eax
	je .L147f62
	movzx edx, word ptr [rbx + 656]
	lea rsi, [rbx + 540]
	xor r9d, r9d
	jmp .L1497eb
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1497d0:
	movzx r10d, word ptr [rbx]
	mov rbx, qword ptr [rbp - 48]
	movbe word ptr [rcx + 2*r9], r10w
	inc r9
	cmp eax, r9d
	je .L147f62
.L1497eb:
	movzx r10d, byte ptr [rcx + 2*r9]
	movzx r11d, byte ptr [rcx + 2*r9 + 1]
	mov rbx, rsi
	mov r14d, r10d
	shl r14d, 8
	or r14d, r11d
	cmp r14d, edx
	je .L1497d0
	shrx r11d, r11d, r8d
	add r10d, r10d
	add r10, qword ptr [rdi + 8*r11]
	mov rbx, r10
	jmp .L1497d0
.L149819:
	test eax, eax
	je .L14824e
	xor edx, edx
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L149830:
	movzx r8d, byte ptr [rcx + 4*rdx + 2]
	movzx r9d, byte ptr [rcx + 4*rdx + 1]
	shrx r8d, r8d, r14d
	mov r8, qword ptr [rsi + 8*r8]
	movzx r8d, word ptr [r8 + 2*r9]
	movbe word ptr [rcx + 4*rdx + 1], r8w
	inc rdx
	cmp eax, edx
	jne .L149830
	jmp .L14824e
.L14985e:
	test eax, eax
	je .L14824e
	add rcx, 6
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L149870:
	movzx edx, byte ptr [rcx - 4]
	movzx r8d, byte ptr [rcx - 5]
	shrx edx, edx, r14d
	mov rdx, qword ptr [rsi + 8*rdx]
	movzx edx, word ptr [rdx + 2*r8]
	movbe word ptr [rcx - 5], dx
	movzx edx, byte ptr [rcx - 2]
	movzx r8d, byte ptr [rcx - 3]
	shrx edx, edx, r14d
	mov rdx, qword ptr [rsi + 8*rdx]
	movzx edx, word ptr [rdx + 2*r8]
	movbe word ptr [rcx - 3], dx
	movzx edx, byte ptr [rcx]
	movzx r8d, byte ptr [rcx - 1]
	shrx edx, edx, r14d
	mov rdx, qword ptr [rsi + 8*rdx]
	movzx edx, word ptr [rdx + 2*r8]
	movbe word ptr [rcx - 1], dx
	add rcx, 6
	dec eax
	jne .L149870
	jmp .L14824e
.L1498d3:
	test eax, eax
	je .L14824e
	xor edx, edx
	nop dword ptr [rax]
.L1498e0:
	movzx r8d, byte ptr [rcx + 8*rdx + 2]
	movzx r9d, byte ptr [rcx + 8*rdx + 1]
	shrx r8d, r8d, r14d
	mov r8, qword ptr [rsi + 8*r8]
	movzx r8d, word ptr [r8 + 2*r9]
	movbe word ptr [rcx + 8*rdx + 1], r8w
	movzx r8d, byte ptr [rcx + 8*rdx + 4]
	movzx r9d, byte ptr [rcx + 8*rdx + 3]
	shrx r8d, r8d, r14d
	mov r8, qword ptr [rsi + 8*r8]
	movzx r8d, word ptr [r8 + 2*r9]
	movbe word ptr [rcx + 8*rdx + 3], r8w
	movzx r8d, byte ptr [rcx + 8*rdx + 6]
	movzx r9d, byte ptr [rcx + 8*rdx + 5]
	shrx r8d, r8d, r14d
	mov r8, qword ptr [rsi + 8*r8]
	movzx r8d, word ptr [r8 + 2*r9]
	movbe word ptr [rcx + 8*rdx + 5], r8w
	inc rdx
	cmp eax, edx
	jne .L1498e0
	jmp .L14824e
.L149952:
	test eax, eax
	je .L147f62
	movzx edx, word ptr [rbx + 656]
	mov esi, 4
	mov edi, 3855
	mov r8d, 4
	jmp .L149990
.L149973:
	xor r9d, r9d
	test r8d, r8d
	lea r8d, [r8 - 4]
	sete r9b
	cmove r8d, esi
	add rcx, r9
	dec eax
	je .L147f62
.L149990:
	movzx r9d, byte ptr [rcx]
	shrx r10d, r9d, r8d
	and r10d, 15
	cmp r10d, edx
	jne .L149973
	mov r10b, 4
	sub r10b, r8b
	shrx r10d, edi, r10d
	and r10d, r9d
	shlx r9d, dword ptr [rbx + 540], r8d
	or r9d, r10d
	mov byte ptr [rcx], r9b
	jmp .L149973
.L1499c1:
	test eax, eax
	je .L147f62
	movzx edx, word ptr [rbx + 656]
	mov esi, 6
	mov edi, 16191
	mov r8d, 6
	jmp .L1499ff
.L1499e2:
	xor r9d, r9d
	test r8d, r8d
	lea r8d, [r8 - 2]
	sete r9b
	cmove r8d, esi
	add rcx, r9
	dec eax
	je .L147f62
.L1499ff:
	movzx r9d, byte ptr [rcx]
	shrx r10d, r9d, r8d
	and r10d, 3
	cmp r10d, edx
	jne .L1499e2
	mov r10b, 6
	sub r10b, r8b
	shrx r10d, edi, r10d
	and r10d, r9d
	shlx r9d, dword ptr [rbx + 540], r8d
	or r9d, r10d
	mov byte ptr [rcx], r9b
	jmp .L1499e2
.L149a30:
	test eax, eax
	je .L147f62
	movzx edx, word ptr [rbx + 656]
	xor esi, esi
	jmp .L149a4e
.L149a43:
	inc rsi
	cmp eax, esi
	je .L147f62
.L149a4e:
	movzx edi, byte ptr [rcx + rsi]
	cmp dx, di
	jne .L149a43
	movzx edi, byte ptr [rbx + 540]
	mov byte ptr [rcx + rsi], dil
	jmp .L149a43
.L149a64:
	test eax, eax
	je .L147f62
	movzx ecx, word ptr [rbx + 656]
	xor esi, esi
	jmp .L149a82
.L149a77:
	inc rsi
	cmp eax, esi
	je .L147f62
.L149a82:
	movbe di, word ptr [rdx + 2*rsi + 1]
	movzx edi, di
	cmp edi, ecx
	jne .L149a77
	movzx edi, word ptr [rbx + 540]
	movbe word ptr [rdx + 2*rsi + 1], di
	jmp .L149a77
.L149aa0:
	test eax, eax
	je .L14824e
	xor ecx, ecx
.L149aaa:
	movzx esi, byte ptr [r8 + rcx]
	movzx esi, byte ptr [rdx + rsi]
	mov byte ptr [r8 + rcx], sil
	inc rcx
	cmp eax, ecx
	jne .L149aaa
	jmp .L14824e
.L149ac3:
	test eax, eax
	je .L14824e
	xor ecx, ecx
.L149acd:
	movzx esi, byte ptr [r8]
	add ecx, 2
	mov edi, esi
	mov r9d, esi
	shr esi, 4
	and edi, -16
	and r9d, 15
	or rsi, rdi
	mov edi, r9d
	shl edi, 4
	movzx esi, byte ptr [rdx + rsi]
	or rdi, r9
	movzx edi, byte ptr [rdx + rdi]
	and sil, -16
	shr dil, 4
	or dil, sil
	mov byte ptr [r8], dil
	inc r8
	cmp ecx, eax
	jb .L149acd
	jmp .L14824e
.L149b11:
	vpbroadcastb ymm0, byte ptr [rip + png_byte_3499530]
	mov rdi, rsi
	xor r8d, r8d
	and rdi, -128
.L149b24:
	vmovdqu ymm1, ymmword ptr [rcx + r8 + 1]
	vmovdqu ymm2, ymmword ptr [rcx + r8 + 33]
	vmovdqu ymm3, ymmword ptr [rcx + r8 + 65]
	vmovdqu ymm4, ymmword ptr [rcx + r8 + 97]
	vpsrlw ymm1, ymm1, 1
	vpsrlw ymm2, ymm2, 1
	vpsrlw ymm3, ymm3, 1
	vpsrlw ymm4, ymm4, 1
	vpand ymm1, ymm1, ymm0
	vpand ymm2, ymm2, ymm0
	vpand ymm3, ymm3, ymm0
	vpand ymm4, ymm4, ymm0
	vmovdqu ymmword ptr [rcx + r8 + 1], ymm1
	vmovdqu ymmword ptr [rcx + r8 + 33], ymm2
	vmovdqu ymmword ptr [rcx + r8 + 65], ymm3
	vmovdqu ymmword ptr [rcx + r8 + 97], ymm4
	sub r8, -128
	cmp rdi, r8
	jne .L149b24
	cmp rsi, rdi
	je .L149cc4
	test sil, 112
	je .L149c98
.L149b9c:
	vpbroadcastb xmm0, byte ptr [rip + png_byte_3499530]
	mov rcx, rsi
	and rcx, -16
	lea r8, [rax + rcx]
.L149bb0:
	vmovdqu xmm1, xmmword ptr [rax + rdi]
	vpsrlw xmm1, xmm1, 1
	vpand xmm1, xmm1, xmm0
	vmovdqu xmmword ptr [rax + rdi], xmm1
	add rdi, 16
	cmp rcx, rdi
	jne .L149bb0
	cmp rsi, rcx
	jne .L149c9e
	jmp .L149cc4
.L149bda:
	mov r8, rcx
	vpbroadcastd ymm2, xmm0
	vpbroadcastd ymm3, xmm1
	xor r9d, r9d
	and r8, -32
.L149bee:
	vpmovzxbd ymm4, qword ptr [rax + r9 + 16]
	vpmovzxbd ymm5, qword ptr [rax + r9 + 24]
	vpmovzxbd ymm6, qword ptr [rax + r9 + 8]
	vpmovzxbd ymm7, qword ptr [rax + r9]
	vpsrlvd ymm5, ymm5, ymm2
	vpsrlvd ymm4, ymm4, ymm2
	vpsrlvd ymm7, ymm7, ymm2
	vpsrlvd ymm6, ymm6, ymm2
	vpand ymm4, ymm4, ymm3
	vpand ymm5, ymm5, ymm3
	vpand ymm7, ymm7, ymm3
	vpackusdw ymm4, ymm4, ymm5
	vpand ymm5, ymm6, ymm3
	vpackusdw ymm5, ymm7, ymm5
	vpermq ymm4, ymm4, 216
	vpermq ymm5, ymm5, 216
	vpackuswb ymm4, ymm5, ymm4
	vpermq ymm4, ymm4, 216
	vmovdqu ymmword ptr [rax + r9], ymm4
	add r9, 32
	cmp r8, r9
	jne .L149bee
	cmp rcx, r8
	je .L149cc4
	test cl, 16
	jne .L149064
	add r8, rax
	mov r9, r8
.L149c70:
	add rax, rdi
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L149c80:
	movzx ecx, byte ptr [r9]
	shrx ecx, ecx, edx
	and ecx, esi
	mov byte ptr [r9], cl
	inc r9
	cmp r9, rax
	jb .L149c80
	jmp .L149cc4
.L149c98:
	add rdi, rax
	mov r8, rdi
.L149c9e:
	add rax, rdx
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L149cb0:
	movzx ecx, byte ptr [r8]
	shr cl
	and cl, 85
	mov byte ptr [r8], cl
	inc r8
	cmp r8, rax
	jb .L149cb0
.L149cc4:
	mov esi, dword ptr [rbx + 204]
.L149cca:
	test sil, 4
	je .L149e2d
	movzx esi, byte ptr [r13 + 17]
	cmp esi, 7
	ja .L149e2d
	mov rcx, qword ptr [rbx + 448]
	mov eax, dword ptr [r13]
	lea rdx, [rcx + 1]
	cmp esi, 4
	je .L149dbf
	cmp esi, 2
	je .L149d5d
	cmp esi, 1
	jne .L149e11
	test eax, eax
	je .L149e11
	mov r8d, eax
	lea esi, [rax - 1]
	add rcx, rax
	mov edi, eax
	neg r8d
	shr esi, 3
	add rdx, rsi
	and r8d, 7
	xor esi, esi
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L149d30:
	movzx r9d, byte ptr [rdx]
	bt r9d, r8d
	setb byte ptr [rcx]
	xor r9d, r9d
	cmp r8d, 7
	lea r8d, [r8 + 1]
	sete r9b
	cmove r8d, esi
	dec rcx
	sub rdx, r9
	dec edi
	jne .L149d30
	jmp .L149e11
.L149d5d:
	test eax, eax
	je .L149e11
	lea r8d, [rax + rax + 6]
	lea esi, [rax - 1]
	add rcx, rax
	mov edi, eax
	not r8d
	shr esi, 2
	add rdx, rsi
	and r8d, 6
	xor esi, esi
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L149d90:
	movzx r9d, byte ptr [rdx]
	shrx r9d, r9d, r8d
	and r9b, 3
	mov byte ptr [rcx], r9b
	xor r9d, r9d
	cmp r8d, 6
	lea r8d, [r8 + 2]
	sete r9b
	cmove r8d, esi
	dec rcx
	sub rdx, r9
	dec edi
	jne .L149d90
	jmp .L149e11
.L149dbf:
	test eax, eax
	je .L149e11
	lea esi, [rax - 1]
	lea edi, [4*rax]
	add rcx, rax
	shr esi
	and edi, 4
	add rdx, rsi
	mov esi, eax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L149de0:
	movzx r8d, byte ptr [rdx]
	xor r9d, r9d
	xor r10d, r10d
	shrx r8d, r8d, edi
	and r8b, 15
	test edi, edi
	sete r9b
	setne r10b
	mov byte ptr [rcx], r8b
	dec rcx
	shl r9d, 2
	sub rdx, r10
	dec esi
	mov edi, r9d
	jne .L149de0
.L149e11:
	mov byte ptr [r13 + 17], 8
	movzx ecx, byte ptr [r13 + 18]
	imul eax, ecx
	lea edx, [8*rcx]
	mov byte ptr [r13 + 19], dl
	mov qword ptr [r13 + 8], rax
.L149e2d:
	cmp byte ptr [r13 + 16], 3
	jne .L149e4c
	cmp dword ptr [rbx + 500], 0
	js .L149e4c
	mov rdi, rbx
	mov rsi, r13
	vzeroupper
	.byte 0x67,0xe8,0x84,0x88,0x00,0x00
.L149e4c:
	mov r8d, dword ptr [rbx + 204]
	test r8b, 1
	jne .L149e6d
	test r8d, 65536
	jne .L149e93
.L149e62:
	test r8w, r8w
	js .L149eba
	jmp .L14a203
.L149e6d:
	mov rsi, qword ptr [rbx + 448]
	mov rdi, r13
	inc rsi
	vzeroupper
	.byte 0x67,0xe8,0x7d,0x87,0x00,0x00
	mov r8d, dword ptr [rbx + 204]
	test r8d, 65536
	je .L149e62
.L149e93:
	mov rsi, qword ptr [rbx + 448]
	mov rdi, r13
	inc rsi
	vzeroupper
	.byte 0x67,0xe8,0x27,0x85,0x00,0x00
	mov r8d, dword ptr [rbx + 204]
	test r8w, r8w
	jns .L14a203
.L149eba:
	movzx ecx, word ptr [rbx + 522]
	mov rdx, qword ptr [rbx + 448]
	mov r9d, dword ptr [rbx + 200]
	mov eax, dword ptr [r13]
	movzx r10d, byte ptr [r13 + 16]
	mov esi, ecx
	lea rdi, [rdx + 1]
	shr esi, 8
	cmp r10d, 2
	je .L149f49
	test r10d, r10d
	jne .L14a203
	movzx r10d, byte ptr [r13 + 17]
	cmp r10d, 16
	je .L149fbe
	cmp r10d, 8
	jne .L14a203
	test r9b, r9b
	js .L14a08c
	mov edi, 1
	mov r8b, 16
	mov r9b, 2
	test eax, eax
	je .L14a1eb
	mov rsi, rax
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L149f30:
	movzx r10d, byte ptr [rdx + rsi]
	mov byte ptr [rdx + 2*rsi], r10b
	mov byte ptr [rdx + 2*rsi - 1], cl
	dec rsi
	test esi, esi
	jne .L149f30
	jmp .L14a1eb
.L149f49:
	movzx r10d, byte ptr [r13 + 17]
	cmp r10d, 16
	je .L14a00b
	cmp r10d, 8
	jne .L14a203
	test r9b, r9b
	js .L14a0c9
	mov edi, 2
	mov r8b, 32
	mov r9b, 4
	test eax, eax
	je .L14a1eb
	lea rsi, [rax + 2*rax]
	lea r10, [rdx + 4*rax]
	add rsi, rdx
	mov edx, eax
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L149f90:
	movzx r11d, byte ptr [rsi]
	mov byte ptr [r10], r11b
	movzx r11d, byte ptr [rsi - 1]
	mov byte ptr [r10 - 1], r11b
	movzx r11d, byte ptr [rsi - 2]
	add rsi, -3
	mov byte ptr [r10 - 2], r11b
	mov byte ptr [r10 - 3], cl
	add r10, -4
	dec edx
	jne .L149f90
	jmp .L14a1eb
.L149fbe:
	test r9b, r9b
	js .L14a119
	mov edi, 2
	mov r8b, 32
	mov r9b, 2
	test eax, eax
	je .L14a1eb
	mov r10, rax
	nop dword ptr [rax]
.L149fe0:
	movzx r11d, byte ptr [rdx + 2*r10]
	mov byte ptr [rdx + 4*r10], r11b
	movzx r11d, byte ptr [rdx + 2*r10 - 1]
	mov byte ptr [rdx + 4*r10 - 1], r11b
	mov byte ptr [rdx + 4*r10 - 2], cl
	mov byte ptr [rdx + 4*r10 - 3], sil
	dec r10
	test r10d, r10d
	jne .L149fe0
	jmp .L14a1eb
.L14a00b:
	test r9b, r9b
	js .L14a16c
	mov edi, 3
	mov r8b, 64
	mov r9b, 4
	test eax, eax
	je .L14a1eb
	lea r11, [rax + 2*rax]
	lea r10, [rdx + 8*rax]
	lea rdx, [rdx + 2*r11]
	mov r11d, eax
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14a040:
	movzx ebx, byte ptr [rdx]
	mov byte ptr [r10], bl
	movzx ebx, byte ptr [rdx - 1]
	mov byte ptr [r10 - 1], bl
	movzx ebx, byte ptr [rdx - 2]
	mov byte ptr [r10 - 2], bl
	movzx ebx, byte ptr [rdx - 3]
	mov byte ptr [r10 - 3], bl
	movzx ebx, byte ptr [rdx - 4]
	mov byte ptr [r10 - 4], bl
	movzx ebx, byte ptr [rdx - 5]
	add rdx, -6
	mov byte ptr [r10 - 5], bl
	mov byte ptr [r10 - 6], cl
	mov byte ptr [r10 - 7], sil
	add r10, -8
	dec r11d
	jne .L14a040
	mov rbx, qword ptr [rbp - 48]
	jmp .L14a1eb
.L14a08c:
	add rdi, rax
	add rdi, rax
	cmp eax, 2
	jb .L14a0b6
	add rdx, rax
	lea esi, [rax - 1]
	nop dword ptr [rax]
.L14a0a0:
	mov byte ptr [rdi - 1], cl
	movzx r8d, byte ptr [rdx]
	dec rdx
	mov byte ptr [rdi - 2], r8b
	add rdi, -2
	dec esi
	jne .L14a0a0
.L14a0b6:
	mov byte ptr [rdi - 1], cl
	mov edi, 1
	mov r8b, 16
	mov r9b, 2
	jmp .L14a1eb
.L14a0c9:
	lea rsi, [rax + 2*rax]
	add rdi, rsi
	add rdi, rax
	cmp eax, 2
	jb .L14a109
	add rdx, rsi
	lea esi, [rax - 1]
	.byte 0x66,0x90
.L14a0e0:
	mov byte ptr [rdi - 1], cl
	movzx r8d, byte ptr [rdx]
	mov byte ptr [rdi - 2], r8b
	movzx r8d, byte ptr [rdx - 1]
	mov byte ptr [rdi - 3], r8b
	movzx r8d, byte ptr [rdx - 2]
	add rdx, -3
	mov byte ptr [rdi - 4], r8b
	add rdi, -4
	dec esi
	jne .L14a0e0
.L14a109:
	mov byte ptr [rdi - 1], cl
	mov edi, 2
	mov r8b, 32
	jmp .L14a1e8
.L14a119:
	lea rdi, [rdi + 2*rax]
	lea rdi, [rdi + 2*rax]
	cmp eax, 2
	jb .L14a155
	add rdx, rax
	add rdx, rax
	lea r8d, [rax - 1]
.L14a130:
	mov byte ptr [rdi - 1], cl
	mov byte ptr [rdi - 2], sil
	movzx r9d, byte ptr [rdx]
	mov byte ptr [rdi - 3], r9b
	movzx r9d, byte ptr [rdx - 1]
	add rdx, -2
	mov byte ptr [rdi - 4], r9b
	add rdi, -4
	dec r8d
	jne .L14a130
.L14a155:
	mov byte ptr [rdi - 1], cl
	mov byte ptr [rdi - 2], sil
	mov edi, 2
	mov r8b, 32
	mov r9b, 2
	.byte 0xe9,0x7f,0x00,0x00,0x00
.L14a16c:
	lea r8, [rax + rax]
	lea r8, [r8 + 2*r8]
	add rdi, r8
	lea rdi, [rdi + 2*rax]
	cmp eax, 2
	jb .L14a1d9
	add rdx, r8
	lea r8d, [rax - 1]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14a190:
	mov byte ptr [rdi - 1], cl
	mov byte ptr [rdi - 2], sil
	movzx r9d, byte ptr [rdx]
	mov byte ptr [rdi - 3], r9b
	movzx r9d, byte ptr [rdx - 1]
	mov byte ptr [rdi - 4], r9b
	movzx r9d, byte ptr [rdx - 2]
	mov byte ptr [rdi - 5], r9b
	movzx r9d, byte ptr [rdx - 3]
	mov byte ptr [rdi - 6], r9b
	movzx r9d, byte ptr [rdx - 4]
	mov byte ptr [rdi - 7], r9b
	movzx r9d, byte ptr [rdx - 5]
	add rdx, -6
	mov byte ptr [rdi - 8], r9b
	add rdi, -8
	dec r8d
	jne .L14a190
.L14a1d9:
	mov byte ptr [rdi - 1], cl
	mov byte ptr [rdi - 2], sil
	mov edi, 3
	mov r8b, 64
.L14a1e8:
	mov r9b, 4
.L14a1eb:
	shlx eax, eax, edi
	mov byte ptr [r13 + 18], r9b
	mov byte ptr [r13 + 19], r8b
	mov qword ptr [r13 + 8], rax
	mov r8d, dword ptr [rbx + 204]
.L14a203:
	test r8d, 131072
	je .L14a8a5
	mov rdx, qword ptr [rbx + 448]
	mov eax, dword ptr [r13]
	movzx esi, byte ptr [r13 + 16]
	lea rcx, [rdx + 1]
	cmp esi, 4
	je .L14a327
	cmp esi, 6
	jne .L14a8a5
	cmp byte ptr [r13 + 17], 8
	jne .L14a3df
	test eax, eax
	je .L14a8a5
	mov rdi, qword ptr [r13 + 8]
	xor r8d, r8d
	add rcx, rdi
	cmp eax, 8
	jb .L14a64e
	cmp eax, 16
	jae .L14a4f5
	xor esi, esi
.L14a267:
	vpbroadcastd xmm0, dword ptr [rip + png_int_aedf18]
	vpbroadcastd xmm1, dword ptr [rip + png_int_aedb04]
	vpbroadcastd xmm2, dword ptr [rip + png_int_aee26c]
	vpbroadcastd xmm3, dword ptr [rip + png_int_aeda90]
	mov r8d, eax
	lea rdx, [rdi + rdx - 31]
	neg rsi
	and r8d, -8
	mov rdi, r8
	lea r9, [4*r8]
	sub rcx, r9
	neg rdi
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L14a2b0:
	vmovdqu xmm4, xmmword ptr [rdx + 4*rsi]
	vmovdqu xmm5, xmmword ptr [rdx + 4*rsi + 16]
	vpshufb xmm6, xmm5, xmm0
	vpshufb xmm7, xmm4, xmm0
	vpshufb xmm8, xmm4, xmm1
	vpshufb xmm9, xmm4, xmm2
	vpshufb xmm4, xmm4, xmm3
	vpunpckldq xmm6, xmm7, xmm6
	vpshufb xmm7, xmm5, xmm1
	vpunpckldq xmm7, xmm8, xmm7
	vpshufb xmm8, xmm5, xmm2
	vpshufb xmm5, xmm5, xmm3
	vpunpckldq xmm4, xmm4, xmm5
	vpunpckldq xmm8, xmm9, xmm8
	vpunpcklbw xmm7, xmm7, xmm8
	vpunpcklbw xmm4, xmm4, xmm6
	vpunpcklwd xmm5, xmm4, xmm7
	vpunpckhwd xmm4, xmm4, xmm7
	vmovdqu xmmword ptr [rdx + 4*rsi], xmm5
	vmovdqu xmmword ptr [rdx + 4*rsi + 16], xmm4
	add rsi, -8
	cmp rdi, rsi
	jne .L14a2b0
	cmp r8, rax
	jne .L14a64e
	jmp .L14a8a5
.L14a327:
	cmp byte ptr [r13 + 17], 8
	jne .L14a40a
	test eax, eax
	je .L14a8a5
	mov rdi, qword ptr [r13 + 8]
	xor r8d, r8d
	add rcx, rdi
	cmp eax, 16
	jb .L14a700
	cmp eax, 32
	jae .L14a67a
	xor esi, esi
.L14a358:
	vpbroadcastw xmm0, word ptr [rip + png_short_3499532]
	vpbroadcastq xmm1, qword ptr [rip + png_long_aeec38]
	mov r8d, eax
	lea rdx, [rdi + rdx - 31]
	neg rsi
	and r8d, -16
	mov rdi, r8
	sub rcx, r8
	sub rcx, r8
	neg rdi
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14a390:
	vmovdqu xmm2, xmmword ptr [rdx + 2*rsi]
	vmovdqu xmm3, xmmword ptr [rdx + 2*rsi + 16]
	vpand xmm4, xmm3, xmm0
	vpand xmm5, xmm2, xmm0
	vpshufb xmm3, xmm3, xmm1
	vpshufb xmm2, xmm2, xmm1
	vpackuswb xmm4, xmm5, xmm4
	vpunpcklqdq xmm3, xmm2, xmm3
	vpunpckhbw xmm3, xmm3, xmm4
	vpunpcklbw xmm2, xmm2, xmm4
	vmovdqu xmmword ptr [rdx + 2*rsi], xmm2
	vmovdqu xmmword ptr [rdx + 2*rsi + 16], xmm3
	add rsi, -16
	cmp rdi, rsi
	jne .L14a390
	cmp r8, rax
	jne .L14a700
	jmp .L14a8a5
.L14a3df:
	test eax, eax
	je .L14a8a5
	mov rcx, qword ptr [r13 + 8]
	lea rcx, [rcx + rdx - 7]
.L14a3f0:
	vmovq xmm0, qword ptr [rcx]
	vpshuflw xmm0, xmm0, 147
	vmovq qword ptr [rcx], xmm0
	add rcx, -8
	dec eax
	jne .L14a3f0
	jmp .L14a8a5
.L14a40a:
	test eax, eax
	je .L14a8a5
	mov rdi, qword ptr [r13 + 8]
	xor r8d, r8d
	add rcx, rdi
	cmp eax, 8
	jb .L14a887
	cmp eax, 16
	jae .L14a727
	xor esi, esi
.L14a430:
	vpbroadcastd xmm0, dword ptr [rip + png_int_aedf18]
	vpbroadcastd xmm1, dword ptr [rip + png_int_aedb04]
	vpbroadcastd xmm2, dword ptr [rip + png_int_aee26c]
	vpbroadcastd xmm3, dword ptr [rip + png_int_aeda90]
	mov r8d, eax
	lea rdx, [rdi + rdx - 31]
	neg rsi
	and r8d, -8
	mov rdi, r8
	lea r9, [4*r8]
	sub rcx, r9
	neg rdi
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14a480:
	vmovdqu xmm4, xmmword ptr [rdx + 4*rsi]
	vmovdqu xmm5, xmmword ptr [rdx + 4*rsi + 16]
	vpshufb xmm6, xmm5, xmm0
	vpshufb xmm7, xmm4, xmm0
	vpshufb xmm8, xmm4, xmm1
	vpunpckldq xmm6, xmm7, xmm6
	vpshufb xmm7, xmm5, xmm1
	vpunpckldq xmm7, xmm8, xmm7
	vpshufb xmm8, xmm4, xmm2
	vpshufb xmm4, xmm4, xmm3
	vpunpcklbw xmm6, xmm6, xmm7
	vpshufb xmm7, xmm5, xmm2
	vpshufb xmm5, xmm5, xmm3
	vpunpckldq xmm7, xmm8, xmm7
	vpunpckldq xmm4, xmm4, xmm5
	vpunpcklbw xmm4, xmm7, xmm4
	vpunpcklwd xmm5, xmm4, xmm6
	vpunpckhwd xmm4, xmm4, xmm6
	vmovdqu xmmword ptr [rdx + 4*rsi], xmm5
	vmovdqu xmmword ptr [rdx + 4*rsi + 16], xmm4
	add rsi, -8
	cmp rdi, rsi
	jne .L14a480
	cmp r8, rax
	jne .L14a887
	jmp .L14a8a5
.L14a4f5:
	vpbroadcastd xmm2, dword ptr [rip + png_int_aedb04]
	vpbroadcastd xmm3, dword ptr [rip + png_int_aedb04]
	vpbroadcastd xmm4, dword ptr [rip + png_int_aee26c]
	vpbroadcastd xmm5, dword ptr [rip + png_int_aee26c]
	vpbroadcastd xmm6, dword ptr [rip + png_int_aeda90]
	vpbroadcastd xmm7, dword ptr [rip + png_int_aeda90]
	mov esi, eax
	lea r8, [rdi + rdx - 63]
	xor r10d, r10d
	and esi, -16
	mov r9, rsi
	neg r9
	.byte 0x66,0x90
.L14a540:
	vmovdqu xmm10, xmmword ptr [r8 + 4*r10 + 32]
	vpbroadcastd xmm0, dword ptr [rip + png_int_aedf18]
	vmovdqu xmm11, xmmword ptr [r8 + 4*r10 + 48]
	vmovdqu xmm8, xmmword ptr [r8 + 4*r10]
	vmovdqu xmm9, xmmword ptr [r8 + 4*r10 + 16]
	vpshufb xmm12, xmm11, xmm0
	vpshufb xmm13, xmm10, xmm0
	vpbroadcastd xmm0, dword ptr [rip + png_int_aedf18]
	vpshufb xmm15, xmm10, xmm2
	vpshufb xmm1, xmm10, xmm4
	vpshufb xmm10, xmm10, xmm6
	vpunpckldq xmm12, xmm13, xmm12
	vpshufb xmm13, xmm9, xmm0
	vpshufb xmm14, xmm8, xmm0
	vpshufb xmm0, xmm8, xmm3
	vpunpckldq xmm13, xmm14, xmm13
	vpshufb xmm14, xmm11, xmm2
	vpunpckldq xmm14, xmm15, xmm14
	vpshufb xmm15, xmm9, xmm3
	vpunpckldq xmm0, xmm0, xmm15
	vpshufb xmm15, xmm11, xmm4
	vpshufb xmm11, xmm11, xmm6
	vpunpckldq xmm1, xmm1, xmm15
	vpshufb xmm15, xmm8, xmm5
	vpshufb xmm8, xmm8, xmm7
	vpunpckldq xmm10, xmm10, xmm11
	vpunpckhbw xmm1, xmm14, xmm1
	vpshufb xmm14, xmm9, xmm5
	vpshufb xmm9, xmm9, xmm7
	vpunpckhbw xmm10, xmm10, xmm12
	vpunpckldq xmm8, xmm8, xmm9
	vpunpckldq xmm14, xmm15, xmm14
	vpunpcklbw xmm0, xmm0, xmm14
	vpunpcklbw xmm8, xmm8, xmm13
	vpunpcklwd xmm9, xmm8, xmm0
	vpunpckhwd xmm0, xmm8, xmm0
	vpunpcklwd xmm8, xmm10, xmm1
	vpunpckhwd xmm1, xmm10, xmm1
	vmovdqu xmmword ptr [r8 + 4*r10], xmm9
	vmovdqu xmmword ptr [r8 + 4*r10 + 16], xmm0
	vmovdqu xmmword ptr [r8 + 4*r10 + 32], xmm8
	vmovdqu xmmword ptr [r8 + 4*r10 + 48], xmm1
	add r10, -16
	cmp r9, r10
	jne .L14a540
	cmp rsi, rax
	je .L14a8a5
	test al, 8
	jne .L14a267
	mov rdx, rsi
	mov r8d, esi
	shl rdx, 2
	sub rcx, rdx
.L14a64e:
	vpbroadcastd xmm0, dword ptr [rip + png_int_aedc88]
	add rcx, -4
	sub eax, r8d
	.byte 0x66,0x90
.L14a660:
	vmovd xmm1, dword ptr [rcx]
	vpshufb xmm1, xmm1, xmm0
	vmovd dword ptr [rcx], xmm1
	add rcx, -4
	dec eax
	jne .L14a660
	jmp .L14a8a5
.L14a67a:
	vpbroadcastq ymm0, qword ptr [rip + png_long_aee3f8]
	vpbroadcastq ymm1, qword ptr [rip + png_long_aeec38]
	vmovdqa ymm2, ymmword ptr [rip + png_block_aea340]
	mov esi, eax
	lea r8, [rdi + rdx - 63]
	xor r10d, r10d
	and esi, -32
	mov r9, rsi
	neg r9
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14a6b0:
	vmovdqu ymm4, ymmword ptr [r8 + 2*r10 + 32]
	vmovdqu ymm3, ymmword ptr [r8 + 2*r10]
	vpshufb ymm5, ymm4, ymm0
	vpshufb ymm4, ymm4, ymm1
	vpshufb ymm3, ymm3, ymm2
	vpunpckhbw ymm4, ymm4, ymm5
	vmovdqu ymmword ptr [r8 + 2*r10], ymm3
	vmovdqu ymmword ptr [r8 + 2*r10 + 32], ymm4
	add r10, -32
	cmp r9, r10
	jne .L14a6b0
	cmp rsi, rax
	je .L14a8a5
	test al, 16
	jne .L14a358
	mov r8d, esi
	sub rcx, rsi
	sub rcx, rsi
.L14a700:
	sub eax, r8d
	dec rcx
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14a710:
	movzx edx, word ptr [rcx - 1]
	movbe word ptr [rcx - 1], dx
	add rcx, -2
	dec eax
	jne .L14a710
	jmp .L14a8a5
.L14a727:
	vpbroadcastd xmm1, dword ptr [rip + png_int_aedf18]
	vpbroadcastd xmm2, dword ptr [rip + png_int_aedb04]
	vpbroadcastd xmm3, dword ptr [rip + png_int_aedb04]
	vpbroadcastd xmm4, dword ptr [rip + png_int_aee26c]
	vpbroadcastd xmm5, dword ptr [rip + png_int_aee26c]
	vpbroadcastd xmm6, dword ptr [rip + png_int_aeda90]
	vpbroadcastd xmm7, dword ptr [rip + png_int_aeda90]
	mov esi, eax
	lea r8, [rdi + rdx - 63]
	xor r10d, r10d
	and esi, -16
	mov r9, rsi
	neg r9
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L14a780:
	vmovdqu xmm10, xmmword ptr [r8 + 4*r10 + 32]
	vpbroadcastd xmm0, dword ptr [rip + png_int_aedf18]
	vmovdqu xmm11, xmmword ptr [r8 + 4*r10 + 48]
	vmovdqu xmm8, xmmword ptr [r8 + 4*r10]
	vmovdqu xmm9, xmmword ptr [r8 + 4*r10 + 16]
	vpshufb xmm12, xmm11, xmm0
	vpshufb xmm13, xmm10, xmm0
	vpshufb xmm14, xmm8, xmm1
	vpshufb xmm15, xmm10, xmm2
	vpshufb xmm0, xmm8, xmm5
	vpunpckldq xmm12, xmm13, xmm12
	vpshufb xmm13, xmm9, xmm1
	vpunpckldq xmm13, xmm14, xmm13
	vpshufb xmm14, xmm11, xmm2
	vpunpckldq xmm14, xmm15, xmm14
	vpshufb xmm15, xmm8, xmm3
	vpshufb xmm8, xmm8, xmm7
	vpunpckhbw xmm12, xmm12, xmm14
	vpshufb xmm14, xmm9, xmm3
	vpunpckldq xmm14, xmm15, xmm14
	vpshufb xmm15, xmm10, xmm4
	vpshufb xmm10, xmm10, xmm6
	vpunpcklbw xmm13, xmm13, xmm14
	vpshufb xmm14, xmm11, xmm4
	vpshufb xmm11, xmm11, xmm6
	vpunpckldq xmm14, xmm15, xmm14
	vpshufb xmm15, xmm9, xmm5
	vpshufb xmm9, xmm9, xmm7
	vpunpckldq xmm10, xmm10, xmm11
	vpunpckldq xmm0, xmm0, xmm15
	vpunpckldq xmm8, xmm8, xmm9
	vpunpckhbw xmm10, xmm14, xmm10
	vpunpcklbw xmm0, xmm0, xmm8
	vpunpcklwd xmm9, xmm10, xmm12
	vpunpckhwd xmm10, xmm10, xmm12
	vpunpcklwd xmm8, xmm0, xmm13
	vpunpckhwd xmm0, xmm0, xmm13
	vmovdqu xmmword ptr [r8 + 4*r10 + 32], xmm9
	vmovdqu xmmword ptr [r8 + 4*r10 + 48], xmm10
	vmovdqu xmmword ptr [r8 + 4*r10], xmm8
	vmovdqu xmmword ptr [r8 + 4*r10 + 16], xmm0
	add r10, -16
	cmp r9, r10
	jne .L14a780
	cmp rsi, rax
	je .L14a8a5
	test al, 8
	jne .L14a430
	lea rdx, [4*rsi]
	mov r8d, esi
	sub rcx, rdx
.L14a887:
	sub eax, r8d
	add rcx, -4
	.byte 0x66,0x90
.L14a890:
	vmovd xmm0, dword ptr [rcx]
	vpshuflw xmm0, xmm0, 225
	vmovd dword ptr [rcx], xmm0
	add rcx, -4
	dec eax
	jne .L14a890
.L14a8a5:
	mov eax, dword ptr [rbx + 204]
	test al, 16
	je .L14a8cb
	mov rsi, qword ptr [rbx + 448]
	mov rdi, r13
	inc rsi
	vzeroupper
	.byte 0x67,0xe8,0xfb,0x79,0x00,0x00
	mov eax, dword ptr [rbx + 204]
.L14a8cb:
	test eax, 1048576
	je .L14a947
	mov rax, qword ptr [rbx + 168]
	test rax, rax
	je .L14a8f3
	mov rdx, qword ptr [rbx + 448]
	mov rdi, rbx
	mov rsi, r13
	inc rdx
	vzeroupper
	call rax
.L14a8f3:
	movzx eax, byte ptr [rbx + 192]
	test al, al
	je .L14a902
	mov byte ptr [r13 + 17], al
.L14a902:
	movzx eax, byte ptr [rbx + 193]
	test al, al
	je .L14a913
	mov byte ptr [r13 + 18], al
	jmp .L14a918
.L14a913:
	movzx eax, byte ptr [r13 + 18]
.L14a918:
	mul byte ptr [r13 + 17]
	mov byte ptr [r13 + 19], al
	mov ecx, dword ptr [r13]
	cmp al, 8
	jb .L14a934
	shr al, 3
	movzx eax, al
	imul rcx, rax
	jmp .L14a943
.L14a934:
	movzx eax, al
	imul rcx, rax
	add rcx, 7
	shr rcx, 3
.L14a943:
	mov qword ptr [r13 + 8], rcx
.L14a947:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L14a959:
	lea rsi, [rip + aNullRowBuffer]
	jmp .L14a97b
.L14a962:
	lea rsi, [rip + aUninitializedR]
	jmp .L14a97b
.L14a96b:
	lea rsi, [rip + aPngDoQuantizeR]
	jmp .L14a97b
.L14a974:
	lea rsi, [rip + aPngDoRgbToGray]
.L14a97b:
	mov rdi, rbx
	.byte 0x67,0xe8,0x1c,0x5f,0xff,0xff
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
	.size png_do_read_transformations, . - png_do_read_transformations
.endif

// Expands low depth and transparency in a row.
.ifndef FROM_C_png_do_expand
	.section .text.png_do_expand,"ax",@progbits
	.globl png_do_expand
	.type png_do_expand,@function
png_do_expand:
	push rbp
	push r14
	push rbx
	mov eax, dword ptr [rdi]
	movzx ecx, byte ptr [rdi + 16]
	test cl, cl
	je .L14aa46
	test rdx, rdx
	je .L14ad93
	cmp cl, 2
	jne .L14ad93
	movzx ecx, byte ptr [rdi + 17]
	cmp ecx, 16
	je .L14aafc
	cmp ecx, 8
	jne .L14abcf
	test eax, eax
	je .L14abcf
	mov r8, qword ptr [rdi + 8]
	lea rcx, [rsi + 4*rax - 1]
	movzx r9d, byte ptr [rdx + 2]
	mov r10d, eax
	lea rsi, [rsi + r8 - 1]
	movzx r8d, byte ptr [rdx + 6]
	movzx edx, byte ptr [rdx + 4]
	jmp .L14aa31
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14aa00:
	mov r11b, -1
.L14aa03:
	mov byte ptr [rcx], r11b
	movzx r11d, byte ptr [rsi]
	mov byte ptr [rcx - 1], r11b
	movzx r11d, byte ptr [rsi - 1]
	mov byte ptr [rcx - 2], r11b
	movzx r11d, byte ptr [rsi - 2]
	add rsi, -3
	mov byte ptr [rcx - 3], r11b
	add rcx, -4
	dec r10d
	je .L14abcf
.L14aa31:
	cmp byte ptr [rsi - 2], r9b
	jne .L14aa00
	cmp byte ptr [rsi - 1], dl
	jne .L14aa00
	cmp byte ptr [rsi], r8b
	jne .L14aa00
	xor r11d, r11d
	jmp .L14aa03
.L14aa46:
	test rdx, rdx
	je .L14aa51
	movzx ecx, word ptr [rdx + 8]
	jmp .L14aa53
.L14aa51:
	xor ecx, ecx
.L14aa53:
	movzx r8d, byte ptr [rdi + 17]
	cmp r8d, 7
	ja .L14acaa
	cmp r8d, 1
	je .L14ac45
	cmp r8d, 2
	je .L14abe3
	cmp r8d, 4
	jne .L14ac98
	mov r8d, ecx
	and r8d, 15
	mov ecx, r8d
	shl ecx, 4
	or ecx, r8d
	test eax, eax
	je .L14ad98
	lea r8d, [rax - 1]
	lea r11d, [4*rax]
	lea r9, [rax + rsi - 1]
	mov r10d, eax
	shr r8d
	and r11d, 4
	add r8, rsi
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14aac0:
	movzx ebx, byte ptr [r8]
	xor r14d, r14d
	shrx ebx, ebx, r11d
	mov ebp, ebx
	shl ebx, 4
	and ebp, 15
	or ebx, ebp
	xor ebp, ebp
	test r11d, r11d
	sete bpl
	setne r14b
	mov byte ptr [r9], bl
	dec r9
	shl ebp, 2
	sub r8, r14
	dec r10d
	mov r11d, ebp
	jne .L14aac0
	jmp .L14ac98
.L14aafc:
	test eax, eax
	je .L14abcf
	movzx ecx, word ptr [rdx + 2]
	movzx r9d, word ptr [rdx + 4]
	movzx edx, word ptr [rdx + 6]
	mov r14, qword ptr [rdi + 8]
	lea rbx, [rsi + 8*rax - 1]
	mov ebp, eax
	mov r8d, ecx
	mov r10d, r9d
	mov r11d, edx
	lea rsi, [rsi + r14 - 1]
	shr r8d, 8
	shr r10d, 8
	shr r11d, 8
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14ab40:
	movzx r14d, byte ptr [rsi - 5]
	cmp r8w, r14w
	jne .L14ab80
	cmp byte ptr [rsi - 4], cl
	jne .L14ab80
	movzx r14d, byte ptr [rsi - 3]
	cmp r10w, r14w
	jne .L14ab80
	cmp byte ptr [rsi - 2], r9b
	jne .L14ab80
	movzx r14d, byte ptr [rsi - 1]
	cmp r11w, r14w
	jne .L14ab80
	cmp byte ptr [rsi], dl
	jne .L14ab80
	xor r14d, r14d
	jmp .L14ab83
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14ab80:
	mov r14b, -1
.L14ab83:
	mov byte ptr [rbx], r14b
	mov byte ptr [rbx - 1], r14b
	movzx r14d, byte ptr [rsi]
	mov byte ptr [rbx - 2], r14b
	movzx r14d, byte ptr [rsi - 1]
	mov byte ptr [rbx - 3], r14b
	movzx r14d, byte ptr [rsi - 2]
	mov byte ptr [rbx - 4], r14b
	movzx r14d, byte ptr [rsi - 3]
	mov byte ptr [rbx - 5], r14b
	movzx r14d, byte ptr [rsi - 4]
	mov byte ptr [rbx - 6], r14b
	movzx r14d, byte ptr [rsi - 5]
	add rsi, -6
	mov byte ptr [rbx - 7], r14b
	add rbx, -8
	dec ebp
	jne .L14ab40
.L14abcf:
	mov byte ptr [rdi + 16], 6
	mov byte ptr [rdi + 18], 4
	movzx ecx, byte ptr [rdi + 17]
	shl cl, 2
	jmp .L14ad6c
.L14abe3:
	and ecx, 3
	xor r8d, r8d
	imul ecx, ecx, 85
	test eax, eax
	je .L14ac9b
	lea ebx, [rax + rax + 6]
	lea r9d, [rax - 1]
	lea r10, [rax + rsi - 1]
	mov r11d, eax
	not ebx
	shr r9d, 2
	and ebx, 6
	add r9, rsi
.L14ac10:
	movzx ebp, byte ptr [r9]
	xor r14d, r14d
	shrx ebp, ebp, ebx
	and bpl, 3
	movzx ebp, bpl
	imul ebp, ebp, 85
	cmp ebx, 6
	lea ebx, [rbx + 2]
	sete r14b
	cmove ebx, r8d
	sub r9, r14
	mov byte ptr [r10], bpl
	dec r10
	dec r11d
	jne .L14ac10
	jmp .L14ac98
.L14ac45:
	and ecx, 1
	xor r8d, r8d
	neg ecx
	movzx ecx, cl
	test eax, eax
	je .L14ac9b
	mov ebx, eax
	lea r9d, [rax - 1]
	lea r10, [rax + rsi - 1]
	mov r11d, eax
	neg ebx
	shr r9d, 3
	and ebx, 7
	add r9, rsi
	.byte 0x66,0x90
.L14ac70:
	movzx ebp, byte ptr [r9]
	bt ebp, ebx
	sbb ebp, ebp
	xor r14d, r14d
	cmp ebx, 7
	lea ebx, [rbx + 1]
	sete r14b
	cmove ebx, r8d
	mov byte ptr [r10], bpl
	dec r10
	sub r9, r14
	dec r11d
	jne .L14ac70
.L14ac98:
	mov r8, rax
.L14ac9b:
	mov byte ptr [rdi + 17], 8
	mov byte ptr [rdi + 19], 8
	mov qword ptr [rdi + 8], r8
	mov r8b, 8
.L14acaa:
	test rdx, rdx
	je .L14ad93
	cmp r8b, 16
	je .L14ad04
	movzx edx, r8b
	cmp edx, 8
	jne .L14ad5e
	test eax, eax
	je .L14ad5e
	mov rdx, rax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14ace0:
	cmp byte ptr [rsi + rdx - 1], cl
	setne r8b
	neg r8b
	mov byte ptr [rsi + 2*rdx - 1], r8b
	movzx r8d, byte ptr [rsi + rdx - 1]
	mov byte ptr [rsi + 2*rdx - 2], r8b
	dec rdx
	test edx, edx
	jne .L14ace0
	jmp .L14ad5e
.L14ad04:
	test eax, eax
	je .L14ad5e
	mov rdx, qword ptr [rdi + 8]
	mov r8d, ecx
	mov r9d, eax
	shr r8d, 8
	jmp .L14ad4c
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14ad20:
	mov r10b, -1
.L14ad23:
	mov byte ptr [rsi + 2*rdx - 1], r10b
	mov byte ptr [rsi + 2*rdx - 2], r10b
	movzx r10d, byte ptr [rsi + rdx - 1]
	mov byte ptr [rsi + 2*rdx - 3], r10b
	movzx r10d, byte ptr [rsi + rdx - 2]
	mov byte ptr [rsi + 2*rdx - 4], r10b
	add rdx, -2
	dec r9d
	je .L14ad5e
.L14ad4c:
	cmp byte ptr [rsi + rdx - 2], r8b
	jne .L14ad20
	cmp byte ptr [rsi + rdx - 1], cl
	jne .L14ad20
	xor r10d, r10d
	jmp .L14ad23
.L14ad5e:
	mov byte ptr [rdi + 16], 4
	mov byte ptr [rdi + 18], 2
	movzx ecx, byte ptr [rdi + 17]
	add cl, cl
.L14ad6c:
	mov byte ptr [rdi + 19], cl
	cmp cl, 8
	jb .L14ad80
	shr cl, 3
	movzx ecx, cl
	imul rcx, rax
	jmp .L14ad8f
.L14ad80:
	movzx ecx, cl
	imul rcx, rax
	add rcx, 7
	shr rcx, 3
.L14ad8f:
	mov qword ptr [rdi + 8], rcx
.L14ad93:
	pop rbx
	pop r14
	pop rbp
	ret
.L14ad98:
	xor r8d, r8d
	jmp .L14ac9b
	.size png_do_expand, . - png_do_expand
.endif

// Expands a gray row to colour.
.ifndef FROM_C_png_do_gray_to_rgb
	.section .text.png_do_gray_to_rgb,"ax",@progbits
	.globl png_do_gray_to_rgb
	.type png_do_gray_to_rgb,@function
png_do_gray_to_rgb:
	movzx eax, byte ptr [rdi + 17]
	cmp al, 8
	jb .L14af59
	movzx edx, byte ptr [rdi + 16]
	test dl, 2
	jne .L14af59
	mov ecx, dword ptr [rdi]
	cmp edx, 4
	je .L14ae13
	test edx, edx
	jne .L14af1f
	cmp al, 8
	jne .L14ae5b
	test ecx, ecx
	je .L14af1f
	lea rax, [rsi + rcx - 1]
	add rsi, rcx
	lea rdx, [rsi + 2*rcx - 1]
	mov esi, ecx
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14adf0:
	movzx r8d, byte ptr [rax]
	mov byte ptr [rdx], r8b
	mov byte ptr [rdx - 1], r8b
	movzx r8d, byte ptr [rax]
	dec rax
	mov byte ptr [rdx - 2], r8b
	add rdx, -3
	dec esi
	jne .L14adf0
	jmp .L14af1f
.L14ae13:
	cmp al, 8
	jne .L14aec0
	test ecx, ecx
	je .L14af1f
	mov rax, rcx
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14ae30:
	movzx edx, byte ptr [rsi + 2*rax - 1]
	mov byte ptr [rsi + 4*rax - 1], dl
	movzx edx, byte ptr [rsi + 2*rax - 2]
	mov byte ptr [rsi + 4*rax - 2], dl
	mov byte ptr [rsi + 4*rax - 3], dl
	movzx edx, byte ptr [rsi + 2*rax - 2]
	mov byte ptr [rsi + 4*rax - 4], dl
	dec rax
	test eax, eax
	jne .L14ae30
	jmp .L14af1f
.L14ae5b:
	test ecx, ecx
	je .L14af1f
	lea rdx, [rsi + 2*rcx]
	lea rax, [rsi + 2*rcx - 1]
	mov esi, ecx
	lea rdx, [rdx + 4*rcx - 1]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14ae80:
	movzx r8d, byte ptr [rax]
	mov byte ptr [rdx], r8b
	movzx r8d, byte ptr [rax - 1]
	mov byte ptr [rdx - 1], r8b
	movzx r8d, byte ptr [rax]
	mov byte ptr [rdx - 2], r8b
	movzx r8d, byte ptr [rax - 1]
	mov byte ptr [rdx - 3], r8b
	movzx r8d, byte ptr [rax]
	mov byte ptr [rdx - 4], r8b
	movzx r8d, byte ptr [rax - 1]
	add rax, -2
	mov byte ptr [rdx - 5], r8b
	add rdx, -6
	dec esi
	jne .L14ae80
	jmp .L14af1f
.L14aec0:
	test ecx, ecx
	je .L14af1f
	mov rax, rcx
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14aed0:
	movzx edx, byte ptr [rsi + 4*rax - 1]
	mov byte ptr [rsi + 8*rax - 1], dl
	movzx edx, byte ptr [rsi + 4*rax - 2]
	mov byte ptr [rsi + 8*rax - 2], dl
	movzx edx, byte ptr [rsi + 4*rax - 3]
	mov byte ptr [rsi + 8*rax - 3], dl
	movzx edx, byte ptr [rsi + 4*rax - 4]
	mov byte ptr [rsi + 8*rax - 4], dl
	movzx edx, byte ptr [rsi + 4*rax - 3]
	mov byte ptr [rsi + 8*rax - 5], dl
	movzx edx, byte ptr [rsi + 4*rax - 4]
	mov byte ptr [rsi + 8*rax - 6], dl
	movzx edx, byte ptr [rsi + 4*rax - 3]
	mov byte ptr [rsi + 8*rax - 7], dl
	movzx edx, byte ptr [rsi + 4*rax - 4]
	mov byte ptr [rsi + 8*rax - 8], dl
	dec rax
	test eax, eax
	jne .L14aed0
.L14af1f:
	movzx edx, byte ptr [rdi + 18]
	movzx eax, byte ptr [rdi + 17]
	add dl, 2
	mov byte ptr [rdi + 18], dl
	or byte ptr [rdi + 16], 2
	mul dl
	mov byte ptr [rdi + 19], al
	cmp al, 8
	jb .L14af46
	shr al, 3
	movzx eax, al
	imul rax, rcx
	jmp .L14af55
.L14af46:
	movzx eax, al
	imul rax, rcx
	add rax, 7
	shr rax, 3
.L14af55:
	mov qword ptr [rdi + 8], rax
.L14af59:
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_do_gray_to_rgb, . - png_do_gray_to_rgb
.endif

// Reads and checks the file signature.
.ifndef FROM_C_png_read_sig
	.section .text.png_read_sig,"ax",@progbits
	.globl png_read_sig
	.type png_read_sig,@function
png_read_sig:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	movzx r14d, byte ptr [rdi + 517]
	cmp r14, 7
	ja .L14afcb
	mov r12d, 8
	mov r15, rsi
	lea rsi, [rsi + r14 + 44]
	mov rbx, rdi
	mov dword ptr [rdi + 1036], 17
	sub r12, r14
	add r15, 44
	mov rdx, r12
	.byte 0x67,0xe8,0x5c,0xa9,0xff,0xff
	mov rdi, r15
	mov rsi, r14
	mov rdx, r12
	mov byte ptr [rbx + 517], 8
	.byte 0x67,0xe8,0x86,0x1b,0xff,0xff
	test eax, eax
	jne .L14afd4
	cmp r14b, 2
	ja .L14afcb
	or byte ptr [rbx + 197], 16
.L14afcb:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L14afd4:
	cmp r14b, 3
	ja .L14aff2
	mov edx, 4
	mov rdi, r15
	mov rsi, r14
	sub rdx, r14
	.byte 0x67,0xe8,0x52,0x1b,0xff,0xff
	test eax, eax
	jne .L14affb
.L14aff2:
	lea rsi, [rip + aPngFileCorrupt]
	jmp .L14b002
.L14affb:
	lea rsi, [rip + aNotAPngFile]
.L14b002:
	mov rdi, rbx
	.byte 0x67,0xe8,0x95,0x58,0xff,0xff
	ud2
	int3
	int3
	int3
	.size png_read_sig, . - png_read_sig
.endif

// Reads the next chunk's length and name.
.ifndef FROM_C_png_read_chunk_header
	.section .text.png_read_chunk_header,"ax",@progbits
	.globl png_read_chunk_header
	.type png_read_chunk_header,@function
png_read_chunk_header:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	lea rsi, [rbp - 32]
	mov edx, 8
	mov rbx, rdi
	mov dword ptr [rdi + 1036], 33
	.byte 0x67,0xe8,0xca,0xa8,0xff,0xff
	movbe r14d, dword ptr [rbp - 32]
	test r14d, r14d
	js .L14b1d5
	mov eax, dword ptr [rbp - 28]
	mov rdi, rbx
	lea r15, [rbp - 28]
	movbe dword ptr [rbx + 432], eax
	.byte 0x67,0xe8,0x63,0x1b,0xff,0xff
	mov edx, 4
	mov rdi, rbx
	mov rsi, r15
	.byte 0x67,0xe8,0x82,0x1b,0xff,0xff
	mov eax, dword ptr [rbx + 432]
	movzx ecx, al
	lea edx, [rcx - 123]
	cmp edx, -58
	jb .L14b1c3
	add ecx, -91
	cmp ecx, 5
	jbe .L14b1c3
	movzx ecx, ah
	lea edx, [rcx - 123]
	cmp edx, -58
	jb .L14b1c3
	add ecx, -91
	cmp ecx, 6
	jb .L14b1c3
	mov ecx, 2064
	bextr ecx, eax, ecx
	lea edx, [rcx - 123]
	cmp edx, -58
	jb .L14b1c3
	add ecx, -91
	cmp ecx, 6
	jb .L14b1c3
	mov ecx, eax
	shr ecx, 24
	lea edx, [rcx - 123]
	cmp edx, -58
	jb .L14b1c3
	add ecx, -91
	cmp ecx, 6
	jb .L14b1c3
	mov rsi, qword ptr [rbx + 968]
	mov edi, 2147483647
	lea rcx, [rsi - 1]
	cmp rcx, 2147483646
	cmovae rsi, rdi
	cmp eax, 1229209940
	jne .L14b193
	mov eax, dword ptr [rbx + 400]
	movzx ecx, byte ptr [rbx + 515]
	mov r8d, dword ptr [rbx + 404]
	imul rcx, rax
	cmp byte ptr [rbx + 512], 9
	setae al
	cmp byte ptr [rbx + 508], 0
	shlx rax, rcx, rax
	lea r9, [rax + 6]
	cmove r9, rax
	mov eax, 4294967295
	xor edx, edx
	inc r9
	div r9
	mov rcx, r9
	imul rcx, r8
	cmp rax, r8
	mov r8d, 32566
	cmovb rcx, rdi
	cmp r9, 32566
	cmovb r8, r9
	mov rax, rcx
	xor edx, edx
	div r8
	lea rax, [rax + 4*rax]
	lea rax, [rcx + rax + 11]
	cmp rax, 2147483647
	cmovb rdi, rax
	cmp rsi, rdi
	cmovbe rsi, rdi
.L14b193:
	mov eax, r14d
	cmp rsi, rax
	jae .L14b1ab
	lea rsi, [rip + aChunkDataIsToo]
	mov rdi, rbx
	.byte 0x67,0xe8,0x35,0x5a,0xff,0xff
.L14b1ab:
	mov dword ptr [rbx + 1036], 65
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L14b1c3:
	lea rsi, [rip + aInvalidChunkTy]
	mov rdi, rbx
	.byte 0x67,0xe8,0x3d,0x5b,0xff,0xff
	ud2
.L14b1d5:
	lea rsi, [rip + aPngUnsignedInt]
	mov rdi, rbx
	.byte 0x67,0xe8,0xbb,0x56,0xff,0xff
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
	.size png_read_chunk_header, . - png_read_chunk_header
.endif

// Skips the rest of a chunk and checks its CRC.
.ifndef FROM_C_png_crc_finish
	.section .text.png_crc_finish,"ax",@progbits
	.globl png_crc_finish
	.type png_crc_finish,@function
png_crc_finish:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1032
	mov rbx, rdi
	test esi, esi
	je .L14b25e
	mov r14d, esi
	lea r15, [rbp - 1072]
	jmp .L14b225
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14b220:
	sub r14d, r13d
	je .L14b25e
.L14b225:
	cmp r14d, 1024
	mov r13d, 1024
	cmovb r13d, r14d
	test rbx, rbx
	je .L14b220
	mov r12d, r13d
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r12
	.byte 0x67,0xe8,0xb3,0xa6,0xff,0xff
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r12
	.byte 0x67,0xe8,0x94,0x19,0xff,0xff
	jmp .L14b220
.L14b25e:
	mov r15d, dword ptr [rbx + 432]
	mov r14d, dword ptr [rbx + 200]
	lea rsi, [rbp - 1072]
	mov edx, 4
	mov rdi, rbx
	mov dword ptr [rbx + 1036], 129
	.byte 0x67,0xe8,0x75,0xa6,0xff,0xff
	test r15d, 536870912
	jne .L14b2a1
	test r14d, 2048
	je .L14b2ad
.L14b29d:
	xor eax, eax
	jmp .L14b2ea
.L14b2a1:
	not r14d
	test r14d, 768
	je .L14b29d
.L14b2ad:
	movbe ecx, dword ptr [rbp - 1072]
	xor eax, eax
	cmp ecx, dword ptr [rbx + 484]
	je .L14b2ea
	test byte ptr [rbx + 435], 32
	mov eax, dword ptr [rbx + 200]
	jne .L14b2fc
	test eax, 1024
	je .L14b303
.L14b2d5:
	lea rsi, [rip + aCrcError]
	mov rdi, rbx
	.byte 0x67,0xe8,0xab,0x59,0xff,0xff
	mov eax, 1
.L14b2ea:
	add rsp, 1032
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14b2fc:
	test eax, 512
	je .L14b2d5
.L14b303:
	lea rsi, [rip + aCrcError]
	mov rdi, rbx
	.byte 0x67,0xe8,0xfd,0x59,0xff,0xff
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
	.size png_crc_finish, . - png_crc_finish
.endif

// Reads the image header chunk.
.ifndef FROM_C_png_handle_IHDR
	.section .text.png_handle_IHDR,"ax",@progbits
	.globl png_handle_IHDR
	.type png_handle_IHDR,@function
png_handle_IHDR:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov eax, dword ptr [rdi + 196]
	mov rbx, rdi
	test al, 1
	jne .L14b472
	cmp edx, 13
	jne .L14b47b
	lea r15, [rbp - 37]
	mov r14, rsi
	or eax, 1
	mov edx, 13
	mov rdi, rbx
	mov rsi, r15
	mov dword ptr [rbx + 196], eax
	.byte 0x67,0xe8,0x98,0xa5,0xff,0xff
	mov edx, 13
	mov rdi, rbx
	mov rsi, r15
	.byte 0x67,0xe8,0x77,0x18,0xff,0xff
	mov rdi, rbx
	xor esi, esi
	call png_crc_finish
	movbe edx, dword ptr [rbp - 37]
	test edx, edx
	js .L14b460
	movbe ecx, dword ptr [rbp - 33]
	test ecx, ecx
	js .L14b460
	movzx r9d, byte ptr [rbp - 28]
	movzx r8d, byte ptr [rbp - 29]
	movzx r10d, byte ptr [rbp - 27]
	movzx r15d, byte ptr [rbp - 26]
	movzx r11d, byte ptr [rbp - 25]
	movabs rsi, 1127008025379073
	mov dword ptr [rbx + 400], edx
	mov dword ptr [rbx + 404], ecx
	lea eax, [8*r9]
	cmp r9d, 7
	mov byte ptr [rbx + 512], r8b
	mov byte ptr [rbx + 508], r11b
	mov byte ptr [rbx + 511], r9b
	mov byte ptr [rbx + 892], r15b
	mov byte ptr [rbx + 952], r10b
	shrx rsi, rsi, rax
	mov eax, 1
	cmovb eax, esi
	mov esi, edx
	mov byte ptr [rbx + 515], al
	mul r8b
	mov byte ptr [rbx + 514], al
	cmp al, 8
	jb .L14b429
	shr al, 3
	movzx eax, al
	imul rax, rsi
	jmp .L14b438
.L14b429:
	movzx eax, al
	imul rax, rsi
	add rax, 7
	shr rax, 3
.L14b438:
	mov qword ptr [rbx + 416], rax
	sub rsp, 8
	mov rdi, rbx
	mov rsi, r14
	push r15
	push r10
	push r11
	.byte 0x67,0xe8,0xcb,0x54,0x00,0x00
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L14b460:
	lea rsi, [rip + aPngUnsignedInt]
	mov rdi, rbx
	.byte 0x67,0xe8,0x30,0x54,0xff,0xff
	ud2
.L14b472:
	lea rsi, [rip + aOutOfPlace]
	jmp .L14b482
.L14b47b:
	lea rsi, [rip + aInvalid]
.L14b482:
	mov rdi, rbx
	.byte 0x67,0xe8,0x85,0x58,0xff,0xff
	ud2
	int3
	int3
	int3
	.size png_handle_IHDR, . - png_handle_IHDR
.endif

// Reads the palette chunk.
.ifndef FROM_C_png_handle_PLTE
	.section .text.png_handle_PLTE,"ax",@progbits
	.globl png_handle_PLTE
	.type png_handle_PLTE,@function
png_handle_PLTE:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 808
	mov eax, dword ptr [rdi + 196]
	mov rbx, rdi
	test al, 1
	je .L14b6cc
	test al, 2
	jne .L14b6d5
	test al, 4
	jne .L14b4e8
	or eax, 2
	mov dword ptr [rbx + 196], eax
	movzx eax, byte ptr [rbx + 511]
	test al, 2
	jne .L14b513
	mov rdi, rbx
	mov esi, edx
	call png_crc_finish
	lea rsi, [rip + aIgnoredInGrays]
	jmp .L14b4f9
.L14b4e8:
	mov rdi, rbx
	mov esi, edx
	call png_crc_finish
	lea rsi, [rip + aOutOfPlace]
.L14b4f9:
	mov rdi, rbx
	add rsp, 808
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_benign_error
	nop
.L14b513:
	cmp edx, 768
	ja .L14b624
	mov ecx, edx
	mov edi, 2863311531
	mov r8d, edx
	imul rdi, rcx
	shr rdi, 33
	lea ecx, [rdi + 2*rdi]
	sub r8d, ecx
	jne .L14b624
	movzx ecx, dx
	mov dword ptr [rbp - 60], edx
	imul edx, ecx, 43691
	mov ecx, 256
	shr edx, 17
	cmp al, 3
	jne .L14b566
	movzx eax, byte ptr [rbx + 512]
	mov ecx, 1
	shlx ecx, ecx, eax
.L14b566:
	cmp ecx, edx
	mov qword ptr [rbp - 56], rsi
	cmovl edx, ecx
	mov qword ptr [rbp - 72], rdx
	test edx, edx
	jle .L14b5d0
	mov rax, qword ptr [rbp - 72]
	lea r15, [rip + png_calculate_crc]
	lea r13, [rbp - 848]
	lea r12, [rbp - 43]
	mov r14d, eax
.L14b590:
	mov edx, 3
	mov rdi, rbx
	mov rsi, r12
	.byte 0x67,0xe8,0x5f,0xa3,0xff,0xff
	mov edx, 3
	mov rdi, rbx
	mov rsi, r12
	call r15
	movzx eax, byte ptr [rbp - 43]
	movzx edx, byte ptr [rbp - 42]
	movzx ecx, byte ptr [rbp - 41]
	mov byte ptr [r13], al
	mov byte ptr [r13 + 1], dl
	mov byte ptr [r13 + 2], cl
	add r13, 3
	dec r14d
	jne .L14b590
.L14b5d0:
	mov r14, qword ptr [rbp - 72]
	mov esi, dword ptr [rbp - 60]
	mov rdi, rbx
	lea eax, [r14 + 2*r14]
	sub esi, eax
	call png_crc_finish
	mov rsi, qword ptr [rbp - 56]
	lea rdx, [rbp - 848]
	mov rdi, rbx
	mov ecx, r14d
	.byte 0x67,0xe8,0xa4,0x58,0x00,0x00
	cmp word ptr [rbx + 504], 0
	je .L14b647
	mov rax, qword ptr [rbp - 56]
	mov word ptr [rbx + 504], 0
	test rax, rax
	jne .L14b66e
	lea rsi, [rip + aTrnsMustBeAfte]
	jmp .L14b6b1
.L14b624:
	mov rdi, rbx
	mov esi, edx
	call png_crc_finish
	cmp byte ptr [rbx + 511], 3
	je .L14b6e7
	lea rsi, [rip + aInvalid]
	jmp .L14b4f9
.L14b647:
	mov rax, qword ptr [rbp - 56]
	test rax, rax
	je .L14b6ba
	mov ecx, dword ptr [rax + 8]
	test cl, 16
	jne .L14b665
	test cl, 64
	jne .L14b690
.L14b65d:
	test byte ptr [rax + 8], 32
	jne .L14b6aa
	jmp .L14b6ba
.L14b665:
	mov word ptr [rbx + 504], 0
.L14b66e:
	lea rsi, [rip + aTrnsMustBeAfte]
	mov rdi, rbx
	mov word ptr [rax + 34], 0
	.byte 0x67,0xe8,0xdc,0x58,0xff,0xff
	mov rax, qword ptr [rbp - 56]
	mov ecx, dword ptr [rax + 8]
	test cl, 64
	je .L14b65d
.L14b690:
	lea rsi, [rip + aHistMustBeAfte]
	mov rdi, rbx
	.byte 0x67,0xe8,0xc0,0x58,0xff,0xff
	mov rax, qword ptr [rbp - 56]
	test byte ptr [rax + 8], 32
	je .L14b6ba
.L14b6aa:
	lea rsi, [rip + aBkgdMustBeAfte]
.L14b6b1:
	mov rdi, rbx
	.byte 0x67,0xe8,0xa6,0x58,0xff,0xff
.L14b6ba:
	add rsp, 808
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14b6cc:
	lea rsi, [rip + aMissingIhdr]
	jmp .L14b6dc
.L14b6d5:
	lea rsi, [rip + aDuplicate]
.L14b6dc:
	mov rdi, rbx
	.byte 0x67,0xe8,0x2b,0x56,0xff,0xff
	ud2
.L14b6e7:
	lea rsi, [rip + aInvalid]
	jmp .L14b6dc
	.size png_handle_PLTE, . - png_handle_PLTE
.endif

// Reads the end chunk.
.ifndef FROM_C_png_handle_IEND
	.section .text.png_handle_IEND,"ax",@progbits
	.globl png_handle_IEND
	.type png_handle_IEND,@function
png_handle_IEND:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov eax, dword ptr [rdi + 196]
	mov rbx, rdi
	mov ecx, eax
	not ecx
	test cl, 5
	jne .L14b73d
	or eax, 24
	mov rdi, rbx
	mov esi, edx
	mov r14d, edx
	mov dword ptr [rbx + 196], eax
	call png_crc_finish
	test r14d, r14d
	je .L14b738
	lea rsi, [rip + aInvalid]
	mov rdi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp png_chunk_benign_error
	nop
.L14b738:
	pop rbx
	pop r14
	pop rbp
	ret
.L14b73d:
	lea rsi, [rip + aOutOfPlace]
	mov rdi, rbx
	.byte 0x67,0xe8,0xc3,0x55,0xff,0xff
	ud2
	int3
	.size png_handle_IEND, . - png_handle_IEND
.endif

// Reads the gamma chunk.
.ifndef FROM_C_png_handle_gAMA
	.section .text.png_handle_gAMA,"ax",@progbits
	.globl png_handle_gAMA
	.type png_handle_gAMA,@function
png_handle_gAMA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov eax, dword ptr [rdi + 196]
	test al, 1
	je .L14b81b
	test al, 6
	je .L14b782
	mov esi, edx
	mov rbx, rdi
	call png_crc_finish
	lea rsi, [rip + aOutOfPlace]
	jmp .L14b808
.L14b782:
	cmp edx, 4
	jne .L14b7f7
	lea r14, [rbp - 28]
	mov rbx, rsi
	mov edx, 4
	mov r15, rdi
	mov rsi, r14
	.byte 0x67,0xe8,0x61,0xa1,0xff,0xff
	mov edx, 4
	mov rdi, r15
	mov rsi, r14
	.byte 0x67,0xe8,0x40,0x14,0xff,0xff
	mov rdi, r15
	xor esi, esi
	mov r14, r15
	call png_crc_finish
	test eax, eax
	jne .L14b7ec
	movbe eax, dword ptr [rbp - 28]
	mov edx, 4294967295
	lea rsi, [r14 + 1080]
	mov rdi, r14
	test eax, eax
	cmovns edx, eax
	.byte 0x67,0xe8,0x70,0x1e,0xff,0xff
	mov rdi, r14
	mov rsi, rbx
	.byte 0x67,0xe8,0x74,0x1f,0xff,0xff
.L14b7ec:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L14b7f7:
	mov esi, edx
	mov rbx, rdi
	call png_crc_finish
	lea rsi, [rip + aInvalid]
.L14b808:
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_benign_error
	nop
.L14b81b:
	lea rsi, [rip + aMissingIhdr]
	.byte 0x67,0xe8,0xe8,0x54,0xff,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_handle_gAMA, . - png_handle_gAMA
.endif

// Reads the significant bits chunk.
.ifndef FROM_C_png_handle_sBIT
	.section .text.png_handle_sBIT,"ax",@progbits
	.globl png_handle_sBIT
	.type png_handle_sBIT,@function
png_handle_sBIT:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, dword ptr [rdi + 196]
	test al, 1
	je .L14b9ef
	test al, 6
	je .L14b87b
	mov esi, edx
	mov rbx, rdi
	call png_crc_finish
	lea rsi, [rip + aOutOfPlace]
.L14b864:
	mov rdi, rbx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_benign_error
	nop
.L14b87b:
	test rsi, rsi
	je .L14b88a
	test byte ptr [rsi + 8], 2
	jne .L14b983
.L14b88a:
	cmp byte ptr [rdi + 511], 3
	jne .L14b8a5
	mov r12b, 8
	mov eax, 3
	cmp edx, 4
	jbe .L14b8bd
	jmp .L14b957
.L14b8a5:
	movzx eax, byte ptr [rdi + 515]
	movzx r12d, byte ptr [rdi + 512]
	cmp edx, 4
	ja .L14b957
.L14b8bd:
	cmp eax, edx
	jne .L14b957
	movzx eax, r12b
	mov ebx, edx
	lea r14, [rbp - 44]
	mov qword ptr [rbp - 56], rsi
	mov r13d, edx
	mov r15, rdi
	imul eax, eax, 16843009
	mov rsi, r14
	mov rdx, rbx
	mov dword ptr [rbp - 44], eax
	.byte 0x67,0xe8,0x12,0xa0,0xff,0xff
	mov rdi, r15
	mov rsi, r14
	mov rdx, rbx
	.byte 0x67,0xe8,0xf3,0x12,0xff,0xff
	mov rdi, r15
	xor esi, esi
	mov r14, r15
	call png_crc_finish
	test eax, eax
	jne .L14b9e0
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r14
	test r13d, r13d
	je .L14b938
	xor eax, eax
.L14b920:
	movzx ecx, byte ptr [rbp + rax - 44]
	dec cl
	cmp cl, r12b
	jae .L14b9d3
	inc rax
	cmp rbx, rax
	jne .L14b920
.L14b938:
	test byte ptr [rdi + 511], 2
	movzx eax, byte ptr [rbp - 44]
	jne .L14b999
	lea rcx, [rbp - 43]
	mov r8d, eax
	mov r9d, eax
	mov byte ptr [rdi + 627], al
	jmp .L14b9a7
.L14b957:
	lea rsi, [rip + aInvalid]
	mov rbx, rdi
	mov r14d, edx
	.byte 0x67,0xe8,0xf6,0x55,0xff,0xff
	mov rdi, rbx
	mov esi, r14d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_crc_finish
.L14b983:
	mov esi, edx
	mov rbx, rdi
	call png_crc_finish
	lea rsi, [rip + aDuplicate]
	jmp .L14b864
.L14b999:
	movzx r8d, byte ptr [rbp - 43]
	movzx r9d, byte ptr [rbp - 42]
	lea rcx, [rbp - 41]
.L14b9a7:
	movzx ecx, byte ptr [rcx]
	lea rdx, [rdi + 624]
	mov byte ptr [rdi + 624], al
	mov byte ptr [rdi + 625], r8b
	mov byte ptr [rdi + 626], r9b
	mov byte ptr [rdi + 628], cl
	.byte 0x67,0xe8,0xef,0x55,0x00,0x00
	jmp .L14b9e0
.L14b9d3:
	lea rsi, [rip + aInvalid]
	.byte 0x67,0xe8,0x80,0x55,0xff,0xff
.L14b9e0:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14b9ef:
	lea rsi, [rip + aMissingIhdr]
	.byte 0x67,0xe8,0x14,0x53,0xff,0xff
	ud2
	int3
	int3
	.size png_handle_sBIT, . - png_handle_sBIT
.endif

// Reads the chromaticity chunk.
.ifndef FROM_C_png_handle_cHRM
	.section .text.png_handle_cHRM,"ax",@progbits
	.globl png_handle_cHRM
	.type png_handle_cHRM,@function
png_handle_cHRM:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov eax, dword ptr [rdi + 196]
	test al, 1
	je .L14bc31
	test al, 6
	je .L14ba39
	mov esi, edx
	mov rbx, rdi
	call png_crc_finish
	lea rsi, [rip + aOutOfPlace]
	jmp .L14bbd0
.L14ba39:
	cmp edx, 32
	jne .L14bbbf
	lea r14, [rbp - 96]
	mov qword ptr [rbp - 64], rsi
	mov edx, 32
	mov r15, rdi
	mov rsi, r14
	.byte 0x67,0xe8,0xa5,0x9e,0xff,0xff
	mov edx, 32
	mov rdi, r15
	mov rsi, r14
	.byte 0x67,0xe8,0x84,0x11,0xff,0xff
	mov rdi, r15
	xor esi, esi
	mov qword ptr [rbp - 48], r15
	call png_crc_finish
	test eax, eax
	jne .L14bc22
	movbe eax, dword ptr [rbp - 92]
	movbe ecx, dword ptr [rbp - 88]
	movbe edx, dword ptr [rbp - 84]
	movbe esi, dword ptr [rbp - 80]
	movbe edi, dword ptr [rbp - 76]
	movbe r8d, dword ptr [rbp - 72]
	mov r10d, 4294967295
	mov r11d, 4294967295
	mov r15d, 4294967295
	mov r12d, 4294967295
	mov r13d, 4294967295
	mov ebx, 4294967295
	movbe r9d, dword ptr [rbp - 96]
	mov r14d, 4294967295
	test eax, eax
	mov dword ptr [rbp - 56], r8d
	cmovns r10d, eax
	test ecx, ecx
	cmovns r11d, ecx
	test edx, edx
	cmovns r15d, edx
	test esi, esi
	cmovns r12d, esi
	test edi, edi
	cmovns r13d, edi
	test r8d, r8d
	cmovns ebx, r8d
	movbe r8d, dword ptr [rbp - 68]
	test r8d, r8d
	mov dword ptr [rbp - 52], r8d
	cmovns r14d, r8d
	test r9d, r9d
	mov r8d, 4294967295
	cmovns r8d, r9d
	mov dword ptr [rbp - 104], r8d
	mov dword ptr [rbp - 100], r10d
	mov dword ptr [rbp - 128], r11d
	mov dword ptr [rbp - 124], r15d
	mov dword ptr [rbp - 120], r12d
	mov dword ptr [rbp - 116], r13d
	mov dword ptr [rbp - 112], ebx
	mov dword ptr [rbp - 108], r14d
	js .L14bbe7
	test eax, eax
	js .L14bbe7
	test ecx, ecx
	js .L14bbe7
	test edx, edx
	js .L14bbe7
	test esi, esi
	js .L14bbe7
	test edi, edi
	js .L14bbe7
	cmp dword ptr [rbp - 56], 0
	js .L14bbe7
	cmp dword ptr [rbp - 52], 0
	js .L14bbe7
	mov rax, qword ptr [rbp - 48]
	movzx eax, word ptr [rax + 1154]
	test ax, ax
	js .L14bc22
	test al, 16
	jne .L14bbf4
	mov r14, qword ptr [rbp - 48]
	or eax, 16
	lea rdx, [rbp - 128]
	mov ecx, 1
	lea rsi, [r14 + 1080]
	mov rdi, r14
	mov word ptr [r14 + 1154], ax
	.byte 0x67,0xe8,0xa0,0x1c,0xff,0xff
	mov rsi, qword ptr [rbp - 64]
	mov rdi, r14
	.byte 0x67,0xe8,0xa3,0x1b,0xff,0xff
	jmp .L14bc22
.L14bbbf:
	mov esi, edx
	mov rbx, rdi
	call png_crc_finish
	lea rsi, [rip + aInvalid]
.L14bbd0:
	mov rdi, rbx
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_benign_error
	nop
.L14bbe7:
	mov rdi, qword ptr [rbp - 48]
	lea rsi, [rip + aInvalidValues]
	jmp .L14bc1c
.L14bbf4:
	mov r14, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 64]
	or eax, 32768
	mov rdi, r14
	mov word ptr [r14 + 1154], ax
	.byte 0x67,0xe8,0x4e,0x1b,0xff,0xff
	lea rsi, [rip + aDuplicate]
	mov rdi, r14
.L14bc1c:
	.byte 0x67,0xe8,0x3e,0x53,0xff,0xff
.L14bc22:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14bc31:
	lea rsi, [rip + aMissingIhdr]
	.byte 0x67,0xe8,0xd2,0x50,0xff,0xff
	ud2
	.size png_handle_cHRM, . - png_handle_cHRM
.endif

// Reads the sRGB chunk.
.ifndef FROM_C_png_handle_sRGB
	.section .text.png_handle_sRGB,"ax",@progbits
	.globl png_handle_sRGB
	.type png_handle_sRGB,@function
png_handle_sRGB:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov eax, dword ptr [rdi + 196]
	mov rbx, rdi
	test al, 1
	je .L14bd3c
	test al, 6
	je .L14bc72
	mov rdi, rbx
	mov esi, edx
	call png_crc_finish
	lea rsi, [rip + aOutOfPlace]
	jmp .L14bcca
.L14bc72:
	cmp edx, 1
	jne .L14bcb9
	lea r15, [rbp - 25]
	mov r14, rsi
	mov edx, 1
	mov rdi, rbx
	mov rsi, r15
	.byte 0x67,0xe8,0x71,0x9c,0xff,0xff
	mov edx, 1
	mov rdi, rbx
	mov rsi, r15
	.byte 0x67,0xe8,0x50,0x0f,0xff,0xff
	mov rdi, rbx
	xor esi, esi
	call png_crc_finish
	test eax, eax
	je .L14bcdd
.L14bcae:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L14bcb9:
	mov rdi, rbx
	mov esi, edx
	call png_crc_finish
	lea rsi, [rip + aInvalid]
.L14bcca:
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_benign_error
	nop
.L14bcdd:
	movzx eax, word ptr [rbx + 1154]
	test ax, ax
	js .L14bcae
	test al, 4
	jne .L14bd0f
	movzx edx, byte ptr [rbp - 25]
	lea rsi, [rbx + 1080]
	mov rdi, rbx
	.byte 0x67,0xe8,0xff,0x23,0xff,0xff
	mov rdi, rbx
	mov rsi, r14
	.byte 0x67,0xe8,0x53,0x1a,0xff,0xff
	jmp .L14bcae
.L14bd0f:
	or eax, 32768
	mov rdi, rbx
	mov rsi, r14
	mov word ptr [rbx + 1154], ax
	.byte 0x67,0xe8,0x39,0x1a,0xff,0xff
	lea rsi, [rip + aTooManyProfile]
	mov rdi, rbx
	.byte 0x67,0xe8,0x29,0x52,0xff,0xff
	jmp .L14bcae
.L14bd3c:
	lea rsi, [rip + aMissingIhdr]
	mov rdi, rbx
	.byte 0x67,0xe8,0xc4,0x4f,0xff,0xff
	ud2
	int3
	int3
	.size png_handle_sRGB, . - png_handle_sRGB
.endif

// Reads the ICC profile chunk.
.ifndef FROM_C_png_handle_iCCP
	.section .text.png_handle_iCCP,"ax",@progbits
	.globl png_handle_iCCP
	.type png_handle_iCCP,@function
png_handle_iCCP:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1320
	mov eax, dword ptr [rdi + 196]
	mov dword ptr [rbp - 44], edx
	test al, 1
	je .L14c266
	test al, 6
	je .L14bd8c
	mov esi, edx
	mov rbx, rdi
	call png_crc_finish
	lea rsi, [rip + aOutOfPlace]
	jmp .L14bda2
.L14bd8c:
	cmp edx, 13
	ja .L14bdbc
	mov esi, edx
	mov rbx, rdi
	call png_crc_finish
	lea rsi, [rip + aTooShort]
.L14bda2:
	mov rdi, rbx
	add rsp, 1320
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_benign_error
	nop
.L14bdbc:
	movzx eax, word ptr [rdi + 1154]
	test ax, ax
	js .L14be2a
	mov rbx, rdi
	mov qword ptr [rbp - 64], rsi
	test al, 4
	jne .L14be42
	cmp edx, 81
	mov r13d, 81
	lea r15, [rbp - 336]
	mov r14d, edx
	mov r12, rdi
	cmovb r13d, edx
	mov rsi, r15
	mov rdx, r13
	.byte 0x67,0xe8,0x07,0x9b,0xff,0xff
	mov rdi, r12
	mov rsi, r15
	mov rdx, r13
	.byte 0x67,0xe8,0xe8,0x0d,0xff,0xff
	mov esi, r14d
	sub esi, r13d
	mov dword ptr [rbp - 44], esi
	cmp esi, 11
	jae .L14be88
	mov rdi, rbx
	call png_crc_finish
	lea rsi, [rip + aTooShort]
	mov rdi, rbx
	jmp .L14be70
.L14be2a:
	mov esi, edx
	add rsp, 1320
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_crc_finish
.L14be42:
	lea r12, [rip + aTooManyProfile]
.L14be49:
	mov esi, dword ptr [rbp - 44]
	call png_crc_finish
.L14be51:
	or byte ptr [rbx + 1155], -128
	mov rsi, qword ptr [rbp - 64]
	mov rdi, rbx
	.byte 0x67,0xe8,0xfb,0x18,0xff,0xff
	test r12, r12
	je .L14be76
	mov rdi, rbx
	mov rsi, r12
.L14be70:
	.byte 0x67,0xe8,0xea,0x50,0xff,0xff
.L14be76:
	add rsp, 1320
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14be88:
	mov eax, r14d
	cmp r14d, 80
	mov r14d, 80
	mov rdi, rbx
	lea rcx, [rbx + 1080]
	cmovb r14d, eax
	xor eax, eax
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14beb0:
	cmp byte ptr [rbp + rax - 336], 0
	je .L14bec4
	inc rax
	cmp r14, rax
	jne .L14beb0
	jmp .L14bec7
.L14bec4:
	mov r14d, eax
.L14bec7:
	lea eax, [r14 - 1]
	cmp eax, 78
	ja .L14bf1d
	mov edx, r14d
	lea r12, [rip + aBadCompression]
	lea rax, [rdx + 1]
	cmp eax, r13d
	jae .L14be49
	cmp byte ptr [rbp + rax - 336], 0
	jne .L14be49
	mov esi, 1766015824
	mov qword ptr [rbp - 88], rax
	mov r12, rdx
	mov qword ptr [rbp - 80], rcx
	call png_inflate_claim
	test eax, eax
	je .L14bf29
	mov r12, qword ptr [rbx + 264]
	mov rdi, rbx
	jmp .L14be49
.L14bf1d:
	lea r12, [rip + aBadKeyword]
	jmp .L14be49
.L14bf29:
	sub r13d, r14d
	vxorps xmm0, xmm0, xmm0
	lea rax, [r12 + r15 + 2]
	mov rdi, rbx
	lea rsi, [rbp - 1360]
	lea rdx, [rbp - 44]
	lea rcx, [rbp - 240]
	lea r8, [rbp - 56]
	xor r9d, r9d
	mov dword ptr [rbp - 112], 0
	mov qword ptr [rbp - 56], 132
	add r13d, -2
	mov qword ptr [rbx + 216], rax
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 176], ymm0
	vmovups ymmword ptr [rbp - 208], ymm0
	vmovups ymmword ptr [rbp - 240], ymm0
	mov dword ptr [rbx + 224], r13d
	vzeroupper
	call png_inflate_read
	cmp qword ptr [rbp - 56], 0
	je .L14bfad
.L14bfa1:
	mov r12, qword ptr [rbx + 264]
	jmp .L14c140
.L14bfad:
	movbe r15d, dword ptr [rbp - 240]
	mov r14, qword ptr [rbp - 80]
	lea rdx, [rbp - 336]
	mov rdi, rbx
	mov rsi, r14
	mov ecx, r15d
	.byte 0x67,0xe8,0xf0,0x25,0xff,0xff
	test eax, eax
	je .L14c13d
	movzx r9d, byte ptr [rbx + 511]
	mov rdi, rbx
	lea rdx, [rbp - 336]
	lea r8, [rbp - 240]
	mov rsi, r14
	mov ecx, r15d
	.byte 0x67,0xe8,0x03,0x26,0xff,0xff
	test eax, eax
	je .L14c13d
	mov eax, r15d
	movzx r12d, byte ptr [rbp - 112]
	movzx r15d, byte ptr [rbp - 111]
	movzx r13d, byte ptr [rbp - 110]
	movzx r14d, byte ptr [rbp - 109]
	mov rdi, rbx
	mov edx, 2
	mov esi, eax
	mov dword ptr [rbp - 68], eax
	mov qword ptr [rbp - 96], rsi
	call png_read_buffer
	test rax, rax
	je .L14c152
	mov ecx, dword ptr [rbp - 112]
	shl r12d, 24
	shl r15d, 16
	shl r13d, 8
	lea rsi, [rbp - 1360]
	lea rdx, [rbp - 44]
	lea r8, [rbp - 56]
	mov rdi, rbx
	xor r9d, r9d
	or r15d, r12d
	or r13d, r15d
	mov r15, rax
	or r14d, r13d
	add r15, 132
	mov r13, rax
	mov dword ptr [rax + 128], ecx
	shl r14d, 2
	mov rcx, r15
	vmovups ymm0, ymmword ptr [rbp - 240]
	vmovups ymm1, ymmword ptr [rbp - 208]
	vmovups ymm2, ymmword ptr [rbp - 176]
	vmovups ymm3, ymmword ptr [rbp - 144]
	lea r14d, [r14 + 2*r14]
	vmovups ymmword ptr [rax + 96], ymm3
	vmovups ymmword ptr [rax + 64], ymm2
	vmovups ymmword ptr [rax + 32], ymm1
	vmovups ymmword ptr [rax], ymm0
	mov qword ptr [rbp - 56], r14
	vzeroupper
	call png_inflate_read
	cmp qword ptr [rbp - 56], 0
	jne .L14bfa1
	mov rsi, qword ptr [rbp - 80]
	mov ecx, dword ptr [rbp - 68]
	lea rdx, [rbp - 336]
	mov rdi, rbx
	mov r8, r13
	.byte 0x67,0xe8,0x76,0x27,0xff,0xff
	test eax, eax
	je .L14c13d
	mov rax, qword ptr [rbp - 96]
	add r15, r14
	lea rsi, [rbp - 1360]
	lea rdx, [rbp - 44]
	lea r8, [rbp - 56]
	mov rdi, rbx
	mov r9d, 1
	mov rcx, r15
	sub rax, r14
	add rax, -132
	mov qword ptr [rbp - 56], rax
	call png_inflate_read
	mov r15d, dword ptr [rbp - 44]
	test r15d, r15d
	je .L14c15b
	test byte ptr [rbx + 202], 16
	jne .L14c168
	lea r12, [rip + aExtraCompresse]
	jmp .L14c140
.L14c13d:
	xor r12d, r12d
.L14c140:
	mov rdi, rbx
	mov dword ptr [rbx + 208], 0
	jmp .L14be49
.L14c152:
	lea r12, [rip + aOutOfMemory_0]
	jmp .L14c140
.L14c15b:
	cmp qword ptr [rbp - 56], 0
	jne .L14bfa1
	jmp .L14c183
.L14c168:
	cmp qword ptr [rbp - 56], 0
	jne .L14bfa1
	lea rsi, [rip + aExtraCompresse]
	mov rdi, rbx
	.byte 0x67,0xe8,0x0d,0x4b,0xff,0xff
.L14c183:
	mov rdi, rbx
	mov esi, r15d
	mov r14, rbx
	call png_crc_finish
	mov rcx, qword ptr [rbx + 312]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, rbx
	mov rdx, r13
	.byte 0x67,0xe8,0x88,0x27,0xff,0xff
	cmp qword ptr [rbp - 64], 0
	je .L14c22a
	mov r12, qword ptr [rbp - 64]
	mov rdi, rbx
	mov edx, 16
	xor ecx, ecx
	mov r15, rbx
	mov rsi, r12
	.byte 0x67,0xe8,0x67,0x0e,0xff,0xff
	mov rsi, qword ptr [rbp - 88]
	mov rdi, rbx
	.byte 0x67,0xe8,0x8a,0x52,0xff,0xff
	mov qword ptr [r12 + 128], rax
	test rax, rax
	je .L14c239
	mov rdx, qword ptr [rbp - 88]
	lea rsi, [rbp - 336]
	mov rdi, rax
	call qword ptr [rip + memcpy_ptr]
	mov rsi, qword ptr [rbp - 64]
	mov eax, dword ptr [rbp - 68]
	mov rdi, rbx
	mov qword ptr [rbx + 1016], 0
	mov dword ptr [rsi + 144], eax
	mov qword ptr [rsi + 136], r13
	or byte ptr [rsi + 300], 16
	or byte ptr [rsi + 9], 16
	.byte 0x67,0xe8,0x36,0x15,0xff,0xff
.L14c22a:
	mov dword ptr [rbx + 208], 0
	jmp .L14be76
.L14c239:
	or byte ptr [rbx + 1155], -128
	mov rsi, qword ptr [rbp - 64]
	mov rdi, rbx
	mov r15, rbx
	.byte 0x67,0xe8,0x10,0x15,0xff,0xff
	mov dword ptr [rbx + 208], 0
	lea r12, [rip + aOutOfMemory_0]
	jmp .L14be51
.L14c266:
	lea rsi, [rip + aMissingIhdr]
	.byte 0x67,0xe8,0x9d,0x4a,0xff,0xff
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
	.size png_handle_iCCP, . - png_handle_iCCP
.endif

// Claims the zlib stream for a chunk.
.ifndef FROM_C_png_inflate_claim
	.section .text.png_inflate_claim,"ax",@progbits
	.globl png_inflate_claim
	.type png_inflate_claim,@function
png_inflate_claim:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	mov eax, dword ptr [rdi + 208]
	mov r14d, esi
	mov rbx, rdi
	test eax, eax
	je .L14c2d6
	lea r15, [rbp - 96]
	lea rcx, [rip + aUsingZstream]
	mov esi, 64
	mov edx, 4
	movbe dword ptr [rbp - 96], eax
	mov rdi, r15
	.byte 0x67,0xe8,0x60,0x46,0xff,0xff
	mov rdi, rbx
	mov rsi, r15
	.byte 0x67,0xe8,0xc4,0x49,0xff,0xff
	mov dword ptr [rbx + 208], 0
.L14c2d6:
	mov eax, dword ptr [rbx + 800]
	xor ecx, ecx
	mov esi, 15
	lea rdi, [rbx + 216]
	not eax
	test al, 12
	setne byte ptr [rbx + 520]
	mov qword ptr [rbx + 216], 0
	mov dword ptr [rbx + 224], 0
	mov qword ptr [rbx + 240], 0
	mov dword ptr [rbx + 248], 0
	cmovne esi, ecx
	test byte ptr [rbx + 200], 2
	jne .L14c34a
	lea rdx, [rip + a132]
	mov ecx, 112
	.byte 0x67,0xe8,0xe3,0x7a,0x00,0x00
	test eax, eax
	jne .L14c354
	or byte ptr [rbx + 200], 2
	jmp .L14c365
.L14c34a:
	.byte 0x67,0xe8,0x10,0x79,0x00,0x00
	test eax, eax
	je .L14c365
.L14c354:
	mov rdi, rbx
	mov esi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0xaf,0x12,0xff,0xff
	mov eax, ebx
	jmp .L14c36e
.L14c365:
	mov dword ptr [rbx + 208], r14d
	xor eax, eax
.L14c36e:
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
	.size png_inflate_claim, . - png_inflate_claim
.endif

// Inflates chunk data as it is read.
.ifndef FROM_C_png_inflate_read
	.section .text.png_inflate_read,"ax",@progbits
	.globl png_inflate_read
	.type png_inflate_read,@function
png_inflate_read:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	mov eax, dword ptr [rdi + 208]
	cmp eax, dword ptr [rdi + 432]
	jne .L14c4c5
	lea rax, [rbx + 216]
	mov r12, r8
	mov r15, rdx
	mov r13, rsi
	mov r14d, 1024
	mov qword ptr [rbx + 240], rcx
	mov dword ptr [rbx + 248], 0
	mov qword ptr [rbp - 56], rax
	xor eax, eax
	test r9d, r9d
	setne al
	lea eax, [rax + rax + 2]
	mov dword ptr [rbp - 44], eax
	mov qword ptr [rbp - 64], r8
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14c3f0:
	mov eax, dword ptr [rbx + 224]
	test eax, eax
	jne .L14c445
	mov eax, dword ptr [r15]
	cmp r14d, eax
	cmovae r14d, eax
	sub eax, r14d
	mov dword ptr [r15], eax
	test r14d, r14d
	je .L14c434
	mov r12d, r14d
	mov rdi, rbx
	mov rsi, r13
	mov rdx, r12
	.byte 0x67,0xe8,0xdf,0x94,0xff,0xff
	mov rdx, r12
	mov r12, qword ptr [rbp - 64]
	mov rdi, rbx
	mov rsi, r13
	.byte 0x67,0xe8,0xbc,0x07,0xff,0xff
.L14c434:
	mov eax, r14d
	mov qword ptr [rbx + 216], r13
	mov dword ptr [rbx + 224], r14d
.L14c445:
	mov ecx, dword ptr [rbx + 248]
	test ecx, ecx
	jne .L14c46c
	mov rdx, qword ptr [r12]
	mov ecx, 4294967295
	cmp rdx, rcx
	cmovb rcx, rdx
	sub rdx, rcx
	mov qword ptr [r12], rdx
	mov dword ptr [rbx + 248], ecx
.L14c46c:
	cmp dword ptr [r15], 0
	mov esi, 0
	cmove esi, dword ptr [rbp - 44]
	cmp byte ptr [rbx + 520], 0
	je .L14c499
	test eax, eax
	je .L14c499
	mov rax, qword ptr [rbp - 56]
	mov rax, qword ptr [rax]
	cmp byte ptr [rax], 0
	js .L14c4ea
	mov byte ptr [rbx + 520], 0
.L14c499:
	mov rdi, qword ptr [rbp - 56]
	.byte 0x67,0xe8,0x8d,0x7a,0x00,0x00
	test eax, eax
	jne .L14c4e2
	cmp qword ptr [r12], 0
	jne .L14c3f0
	cmp dword ptr [rbx + 248], 0
	jne .L14c3f0
	xor ecx, ecx
	xor eax, eax
	jmp .L14c4fd
.L14c4c5:
	lea rax, [rip + aZstreamUnclaim]
	mov qword ptr [rbx + 264], rax
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14c4e2:
	mov ecx, dword ptr [rbx + 248]
	jmp .L14c4fd
.L14c4ea:
	lea rax, [rip + aInvalidWindowS]
	mov qword ptr [rbx + 264], rax
	mov eax, 4294967293
.L14c4fd:
	mov ecx, ecx
	mov rdi, rbx
	mov esi, eax
	add qword ptr [r12], rcx
	mov dword ptr [rbx + 248], 0
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_zstream_error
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
	.size png_inflate_read, . - png_inflate_read
.endif

// Returns a reusable chunk buffer of at least the size.
.ifndef FROM_C_png_read_buffer
	.section .text.png_read_buffer,"ax",@progbits
	.globl png_read_buffer
	.type png_read_buffer,@function
png_read_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rax, qword ptr [rdi + 1016]
	mov r15d, edx
	mov r14, rsi
	mov rbx, rdi
	test rax, rax
	je .L14c573
	cmp qword ptr [rbx + 1024], r14
	jae .L14c5c5
	lea rcx, [rbx + 1016]
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	mov rsi, rax
	vmovups xmmword ptr [rcx], xmm0
	.byte 0x67,0xe8,0xdd,0x4d,0xff,0xff
.L14c573:
	mov rdi, rbx
	mov rsi, r14
	.byte 0x67,0xe8,0xe1,0x4e,0xff,0xff
	test rax, rax
	je .L14c5a8
	mov rdi, rax
	xor esi, esi
	mov rdx, r14
	mov r15, rax
	call qword ptr [rip + memset_ptr]
	mov qword ptr [rbx + 1016], r15
	mov rax, r15
	mov qword ptr [rbx + 1024], r14
	jmp .L14c5c5
.L14c5a8:
	cmp r15d, 1
	jg .L14c5c3
	lea rsi, [rip + aInsufficientMe]
	mov rdi, rbx
	test r15d, r15d
	je .L14c5d0
	.byte 0x67,0xe8,0xcd,0x46,0xff,0xff
.L14c5c3:
	xor eax, eax
.L14c5c5:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L14c5d0:
	.byte 0x67,0xe8,0x3a,0x47,0xff,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_read_buffer, . - png_read_buffer
.endif

// Reads a suggested palette chunk.
.ifndef FROM_C_png_handle_sPLT
	.section .text.png_handle_sPLT,"ax",@progbits
	.globl png_handle_sPLT
	.type png_handle_sPLT,@function
png_handle_sPLT:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov eax, dword ptr [rdi + 964]
	mov r15d, edx
	mov rbx, rdi
	test eax, eax
	je .L14c63c
	cmp eax, 1
	je .L14c623
	dec eax
	mov dword ptr [rbx + 964], eax
	cmp eax, 1
	jne .L14c63c
	lea rsi, [rip + aNoSpaceInChunk]
	mov rdi, rbx
	.byte 0x67,0xe8,0xad,0x44,0xff,0xff
.L14c623:
	mov rdi, rbx
	mov esi, r15d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_crc_finish
.L14c63c:
	mov eax, dword ptr [rbx + 196]
	test al, 1
	je .L14c8a8
	test al, 4
	jne .L14c6fc
	mov r14, qword ptr [rbx + 1016]
	lea r12d, [r15 + 1]
	mov qword ptr [rbp - 56], rsi
	test r14, r14
	je .L14c68a
	cmp qword ptr [rbx + 1024], r12
	jae .L14c6be
	lea rax, [rbx + 1016]
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	mov rsi, r14
	vmovups xmmword ptr [rax], xmm0
	.byte 0x67,0xe8,0xc6,0x4c,0xff,0xff
.L14c68a:
	mov rdi, rbx
	mov rsi, r12
	.byte 0x67,0xe8,0xca,0x4d,0xff,0xff
	test rax, rax
	je .L14c76e
	mov rdi, rax
	xor esi, esi
	mov rdx, r12
	mov r14, rax
	call qword ptr [rip + memset_ptr]
	mov qword ptr [rbx + 1016], r14
	mov qword ptr [rbx + 1024], r12
.L14c6be:
	mov r12d, r15d
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r12
	.byte 0x67,0xe8,0x30,0x92,0xff,0xff
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r12
	.byte 0x67,0xe8,0x11,0x05,0xff,0xff
	mov rdi, rbx
	xor esi, esi
	call png_crc_finish
	test eax, eax
	je .L14c710
.L14c6ed:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14c6fc:
	mov rdi, rbx
	mov esi, r15d
	call png_crc_finish
	lea rsi, [rip + aOutOfPlace]
	jmp .L14c780
.L14c710:
	mov byte ptr [r14 + r12], 0
	mov eax, 1
	mov r12, r14
	nop dword ptr [rax]
.L14c720:
	inc eax
	cmp byte ptr [r12], 0
	lea r12, [r12 + 1]
	jne .L14c720
	mov ecx, r15d
	sub ecx, 2
	jb .L14c797
	add rcx, r14
	cmp r12, rcx
	ja .L14c797
	movzx r13d, byte ptr [r12]
	sub r15d, eax
	xor eax, eax
	cmp r13b, 8
	mov byte ptr [rbp - 80], r13b
	setne al
	xor edx, edx
	lea ecx, [4*rax + 6]
	mov eax, r15d
	div ecx
	test edx, edx
	je .L14c7b5
	lea rsi, [rip + aSpltChunkHasBa]
	jmp .L14c79e
.L14c76e:
	mov rdi, rbx
	mov esi, r15d
	call png_crc_finish
	lea rsi, [rip + aOutOfMemory_0]
.L14c780:
	mov rdi, rbx
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_benign_error
	nop
.L14c797:
	lea rsi, [rip + aMalformedSpltC]
.L14c79e:
	mov rdi, rbx
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_warning
	nop
.L14c7b5:
	mov dword ptr [rbp - 64], eax
	mov eax, eax
	mov rdi, rbx
	mov dword ptr [rbp - 44], ecx
	add rax, rax
	lea rsi, [rax + 4*rax]
	.byte 0x67,0xe8,0x13,0x4e,0xff,0xff
	mov qword ptr [rbp - 72], rax
	test rax, rax
	je .L14c80a
	mov edx, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 56]
	cmp edx, r15d
	jbe .L14c813
.L14c7e2:
	lea rdx, [rbp - 88]
	mov rdi, rbx
	mov ecx, 1
	mov qword ptr [rbp - 88], r14
	.byte 0x67,0xe8,0xd8,0x4c,0x00,0x00
	mov rsi, qword ptr [rbp - 72]
	mov rdi, rbx
	.byte 0x67,0xe8,0x4b,0x4b,0xff,0xff
	jmp .L14c6ed
.L14c80a:
	lea rsi, [rip + aSpltChunkRequi]
	jmp .L14c79e
.L14c813:
	mov ecx, r15d
	mov r8d, edx
	mov rdi, rax
	xor edx, edx
	inc r12
	mov rax, rcx
	mov rcx, rdi
	div r8
	jmp .L14c87a
.L14c82c:
	movzx edx, word ptr [r12]
	movbe word ptr [rcx], dx
	movzx edx, word ptr [r12 + 2]
	movbe word ptr [rcx + 2], dx
	movzx edx, word ptr [r12 + 4]
	movbe word ptr [rcx + 4], dx
	movbe dx, word ptr [r12 + 6]
	add r12, 8
.L14c85a:
	mov word ptr [rcx + 6], dx
	movzx edx, word ptr [r12]
	add r12, 2
	movbe word ptr [rcx + 8], dx
	add rcx, 10
	dec rax
	je .L14c7e2
.L14c87a:
	cmp r13b, 8
	jne .L14c82c
	movzx edx, byte ptr [r12]
	mov word ptr [rcx], dx
	movzx edx, byte ptr [r12 + 1]
	mov word ptr [rcx + 2], dx
	movzx edx, byte ptr [r12 + 2]
	mov word ptr [rcx + 4], dx
	movzx edx, byte ptr [r12 + 3]
	add r12, 4
	jmp .L14c85a
.L14c8a8:
	lea rsi, [rip + aMissingIhdr]
	mov rdi, rbx
	.byte 0x67,0xe8,0x58,0x44,0xff,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_handle_sPLT, . - png_handle_sPLT
.endif

// Reads the transparency chunk.
.ifndef FROM_C_png_handle_tRNS
	.section .text.png_handle_tRNS,"ax",@progbits
	.globl png_handle_tRNS
	.type png_handle_tRNS,@function
png_handle_tRNS:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 264
	mov eax, dword ptr [rdi + 196]
	test al, 1
	je .L14cb09
	mov ebx, edx
	test al, 4
	jne .L14ca15
	test rsi, rsi
	je .L14c8f7
	test byte ptr [rsi + 8], 16
	jne .L14c96a
.L14c8f7:
	movzx ecx, byte ptr [rdi + 511]
	cmp ecx, 3
	je .L14ca11
	cmp ecx, 2
	je .L14c980
	test ecx, ecx
	jne .L14ca40
	cmp ebx, 2
	jne .L14c9f2
	lea r15, [rbp - 304]
	mov r14, rsi
	mov edx, 2
	mov rbx, rdi
	mov rsi, r15
	.byte 0x67,0xe8,0xc8,0x8f,0xff,0xff
	mov edx, 2
	mov rdi, rbx
	mov rsi, r15
	.byte 0x67,0xe8,0xa7,0x02,0xff,0xff
	movzx eax, word ptr [rbp - 304]
	mov word ptr [rbx + 504], 1
	mov rdi, rbx
	movbe word ptr [rbx + 656], ax
	jmp .L14caa7
.L14c96a:
	mov esi, ebx
	mov r14, rdi
	call png_crc_finish
	lea rsi, [rip + aDuplicate]
	jmp .L14ca26
.L14c980:
	cmp ebx, 6
	jne .L14c9f2
	lea r15, [rbp - 304]
	mov r14, rsi
	mov edx, 6
	mov rbx, rdi
	mov rsi, r15
	.byte 0x67,0xe8,0x60,0x8f,0xff,0xff
	mov edx, 6
	mov rdi, rbx
	mov rsi, r15
	.byte 0x67,0xe8,0x3f,0x02,0xff,0xff
	movzx eax, word ptr [rbp - 304]
	movzx edx, word ptr [rbp - 302]
	movzx ecx, word ptr [rbp - 300]
	mov word ptr [rbx + 504], 1
	mov rdi, rbx
	movbe word ptr [rbx + 650], ax
	movbe word ptr [rbx + 652], dx
	movbe word ptr [rbx + 654], cx
	jmp .L14caa7
.L14c9f2:
	mov esi, ebx
	mov r14, rdi
	call png_crc_finish
	lea rsi, [rip + aInvalid]
	mov rdi, r14
	.byte 0x67,0xe8,0x54,0x45,0xff,0xff
	jmp .L14cae1
.L14ca11:
	test al, 2
	jne .L14ca53
.L14ca15:
	mov esi, ebx
	mov r14, rdi
	call png_crc_finish
	lea rsi, [rip + aOutOfPlace]
.L14ca26:
	mov rdi, r14
	add rsp, 264
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_benign_error
	nop
.L14ca40:
	mov esi, ebx
	mov r14, rdi
	call png_crc_finish
	lea rsi, [rip + aInvalidWithAlp]
	jmp .L14ca26
.L14ca53:
	cmp ebx, 256
	ja .L14caf3
	movzx eax, word ptr [rdi + 496]
	lea ecx, [rbx - 1]
	cmp ecx, eax
	jae .L14caf3
	mov r12d, ebx
	lea r13, [rbp - 304]
	mov r14, rsi
	mov r15, rdi
	mov rsi, r13
	mov rdx, r12
	.byte 0x67,0xe8,0x73,0x8e,0xff,0xff
	mov rdi, r15
	mov rsi, r13
	mov rdx, r12
	.byte 0x67,0xe8,0x54,0x01,0xff,0xff
	mov rdi, r15
	mov word ptr [r15 + 504], bx
.L14caa7:
	xor esi, esi
	mov rbx, rdi
	call png_crc_finish
	test eax, eax
	je .L14cac0
	mov word ptr [rbx + 504], 0
	jmp .L14cae1
.L14cac0:
	movzx ecx, word ptr [rbx + 504]
	mov rdi, rbx
	lea r8, [rbx + 648]
	lea rdx, [rbp - 304]
	mov rsi, r14
	.byte 0x67,0xe8,0xaf,0x48,0x00,0x00
.L14cae1:
	add rsp, 264
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14caf3:
	mov esi, ebx
	mov r14, rdi
	call png_crc_finish
	lea rsi, [rip + aInvalid]
	jmp .L14ca26
.L14cb09:
	lea rsi, [rip + aMissingIhdr]
	.byte 0x67,0xe8,0xfa,0x41,0xff,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_handle_tRNS, . - png_handle_tRNS
.endif

// Reads the background chunk.
.ifndef FROM_C_png_handle_bKGD
	.section .text.png_handle_bKGD,"ax",@progbits
	.globl png_handle_bKGD
	.type png_handle_bKGD,@function
png_handle_bKGD:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov ecx, dword ptr [rdi + 196]
	test cl, 1
	je .L14cd8d
	test cl, 4
	jne .L14cb53
	movzx eax, byte ptr [rdi + 511]
	test cl, 2
	jne .L14cb79
	cmp al, 3
	jne .L14cb79
.L14cb53:
	mov esi, edx
	mov rbx, rdi
	call png_crc_finish
	lea rsi, [rip + aOutOfPlace]
.L14cb64:
	mov rdi, rbx
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_benign_error
	nop
.L14cb79:
	test rsi, rsi
	je .L14cb88
	test byte ptr [rsi + 8], 32
	jne .L14cc65
.L14cb88:
	mov ecx, eax
	and cl, 2
	shr cl
	cmp al, 3
	movzx eax, cl
	mov ecx, 1
	lea eax, [4*rax + 2]
	cmovne ecx, eax
	cmp ecx, edx
	jne .L14cc4f
	mov ebx, edx
	lea r14, [rbp - 38]
	mov r12, rsi
	mov r15, rdi
	mov rsi, r14
	mov rdx, rbx
	.byte 0x67,0xe8,0x3d,0x8d,0xff,0xff
	mov rdi, r15
	mov rsi, r14
	mov rdx, rbx
	.byte 0x67,0xe8,0x1e,0x00,0xff,0xff
	mov rdi, r15
	xor esi, esi
	mov rbx, r15
	call png_crc_finish
	test eax, eax
	jne .L14cd62
	movzx eax, byte ptr [rbx + 511]
	mov rdi, rbx
	cmp al, 3
	jne .L14cc7b
	movzx eax, byte ptr [rbp - 38]
	mov rsi, r12
	mov byte ptr [rbp - 48], al
	test r12, r12
	je .L14ccb5
	movzx ecx, word ptr [rsi + 32]
	test cx, cx
	je .L14ccb5
	cmp cx, ax
	jbe .L14cd6f
	mov rcx, qword ptr [rdi + 488]
	movzx eax, ax
	lea rax, [rax + 2*rax]
	movzx edx, byte ptr [rcx + rax]
	mov word ptr [rbp - 46], dx
	movzx edx, byte ptr [rcx + rax + 1]
	mov word ptr [rbp - 44], dx
	movzx eax, byte ptr [rcx + rax + 2]
	mov word ptr [rbp - 42], ax
	jmp .L14cd52
.L14cc4f:
	mov esi, edx
	mov rbx, rdi
	call png_crc_finish
	lea rsi, [rip + aInvalid]
	jmp .L14cb64
.L14cc65:
	mov esi, edx
	mov rbx, rdi
	call png_crc_finish
	lea rsi, [rip + aDuplicate]
	jmp .L14cb64
.L14cc7b:
	movzx ecx, byte ptr [rdi + 512]
	mov rsi, r12
	test al, 2
	jne .L14ccc7
	movzx eax, byte ptr [rbp - 38]
	cmp cl, 9
	jae .L14ccf2
	test al, al
	jne .L14cca3
	movzx edx, byte ptr [rbp - 37]
	shrx ecx, edx, ecx
	test ecx, ecx
	je .L14ccf6
.L14cca3:
	lea rsi, [rip + aInvalidGrayLev]
	.byte 0x67,0xe8,0xb0,0x42,0xff,0xff
	jmp .L14cd62
.L14ccb5:
	mov word ptr [rbp - 42], 0
	mov dword ptr [rbp - 46], 0
	jmp .L14cd52
.L14ccc7:
	movzx eax, byte ptr [rbp - 38]
	cmp cl, 9
	jae .L14cd17
	test al, al
	jne .L14cd7e
	cmp byte ptr [rbp - 36], 0
	jne .L14cd7e
	cmp byte ptr [rbp - 34], 0
	jne .L14cd7e
	xor ecx, ecx
	xor edx, edx
	jmp .L14cd25
.L14ccf2:
	movzx edx, byte ptr [rbp - 37]
.L14ccf6:
	movzx eax, ax
	movzx ecx, dl
	mov byte ptr [rbp - 48], 0
	shl eax, 8
	or ecx, eax
	mov word ptr [rbp - 40], cx
	mov word ptr [rbp - 42], cx
	mov word ptr [rbp - 44], cx
	mov word ptr [rbp - 46], cx
	jmp .L14cd58
.L14cd17:
	movzx edx, byte ptr [rbp - 36]
	movzx ecx, byte ptr [rbp - 34]
	shl edx, 8
	shl ecx, 8
.L14cd25:
	movzx r8d, byte ptr [rbp - 37]
	movzx eax, ax
	mov byte ptr [rbp - 48], 0
	shl eax, 8
	or r8d, eax
	mov word ptr [rbp - 46], r8w
	movzx r8d, byte ptr [rbp - 35]
	or edx, r8d
	mov word ptr [rbp - 44], dx
	movzx edx, byte ptr [rbp - 33]
	or ecx, edx
	mov word ptr [rbp - 42], cx
.L14cd52:
	mov word ptr [rbp - 40], 0
.L14cd58:
	lea rdx, [rbp - 48]
	.byte 0x67,0xe8,0x2e,0x3a,0x00,0x00
.L14cd62:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L14cd6f:
	lea rsi, [rip + aInvalidIndex]
	.byte 0x67,0xe8,0xe4,0x41,0xff,0xff
	jmp .L14cd62
.L14cd7e:
	lea rsi, [rip + aInvalidColor]
	.byte 0x67,0xe8,0xd5,0x41,0xff,0xff
	jmp .L14cd62
.L14cd8d:
	lea rsi, [rip + aMissingIhdr]
	.byte 0x67,0xe8,0x76,0x3f,0xff,0xff
	ud2
	int3
	int3
	int3
	int3
	.size png_handle_bKGD, . - png_handle_bKGD
.endif

// Reads the Exif chunk.
.ifndef FROM_C_png_handle_eXIf
	.section .text.png_handle_eXIf,"ax",@progbits
	.globl png_handle_eXIf
	.type png_handle_eXIf,@function
png_handle_eXIf:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	test byte ptr [rdi + 196], 1
	mov rbx, rdi
	je .L14cfb3
	cmp edx, 1
	ja .L14cddc
	mov rdi, rbx
	mov esi, edx
	call png_crc_finish
	lea rsi, [rip + aTooShort]
	jmp .L14cf40
.L14cddc:
	mov r14, rsi
	test rsi, rsi
	je .L14cf2f
	test byte ptr [r14 + 10], 1
	jne .L14cf2f
	or byte ptr [r14 + 301], -128
	mov r12d, edx
	mov rdi, rbx
	mov dword ptr [rbp - 48], edx
	mov rsi, r12
	.byte 0x67,0xe8,0xd3,0x47,0xff,0xff
	mov qword ptr [r14 + 248], rax
	test rax, rax
	je .L14cf9f
	lea r13, [rbp - 41]
	mov edx, 1
	mov rdi, rbx
	mov rsi, r13
	.byte 0x67,0xe8,0xce,0x8a,0xff,0xff
	lea r15, [rip + png_calculate_crc]
	mov edx, 1
	mov rdi, rbx
	mov rsi, r13
	call r15
	movzx eax, byte ptr [rbp - 41]
	mov rcx, qword ptr [r14 + 248]
	mov edx, 1
	mov rdi, rbx
	mov rsi, r13
	mov byte ptr [rcx], al
	.byte 0x67,0xe8,0x9b,0x8a,0xff,0xff
	mov edx, 1
	mov rdi, rbx
	mov rsi, r13
	call r15
	movzx eax, byte ptr [rbp - 41]
	mov rcx, qword ptr [r14 + 248]
	mov edx, eax
	mov byte ptr [rcx + 1], al
	and dl, -5
	cmp dl, 73
	jne .L14cf57
	mov rcx, qword ptr [r14 + 248]
	cmp byte ptr [rcx], al
	jne .L14cf57
	cmp dword ptr [rbp - 48], 2
	lea rax, [rip + png_read_data]
	je .L14cf09
	mov r15d, 2
	mov qword ptr [rbp - 56], r12
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14cec0:
	mov r13, r14
	lea r14, [rbp - 41]
	mov edx, 1
	mov rdi, rbx
	mov r12, rax
	mov rsi, r14
	call rax
	mov rsi, r14
	mov edx, 1
	mov rdi, rbx
	mov r14, r13
	.byte 0x67,0xe8,0x05,0xfd,0xfe,0xff
	movzx eax, byte ptr [rbp - 41]
	mov rcx, qword ptr [r13 + 248]
	mov byte ptr [rcx + r15], al
	mov rcx, qword ptr [rbp - 56]
	mov rax, r12
	inc r15
	cmp rcx, r15
	jne .L14cec0
.L14cf09:
	mov rdi, rbx
	xor esi, esi
	call png_crc_finish
	test eax, eax
	jne .L14cf75
	mov rcx, qword ptr [r14 + 248]
	mov edx, dword ptr [rbp - 48]
	mov rdi, rbx
	mov rsi, r14
	.byte 0x67,0xe8,0x93,0x38,0x00,0x00
	jmp .L14cf75
.L14cf2f:
	mov rdi, rbx
	mov esi, edx
	call png_crc_finish
	lea rsi, [rip + aDuplicate]
.L14cf40:
	mov rdi, rbx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_benign_error
	nop
.L14cf57:
	mov esi, dword ptr [rbp - 48]
	mov rdi, rbx
	add esi, -2
	call png_crc_finish
	lea rsi, [rip + aIncorrectByteO]
	mov rdi, rbx
	.byte 0x67,0xe8,0xeb,0x3f,0xff,0xff
.L14cf75:
	mov rsi, qword ptr [r14 + 248]
	mov rdi, rbx
	.byte 0x67,0xe8,0xcb,0x43,0xff,0xff
	mov qword ptr [r14 + 248], 0
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14cf9f:
	mov esi, dword ptr [rbp - 48]
	mov rdi, rbx
	call png_crc_finish
	lea rsi, [rip + aOutOfMemory_0]
	jmp .L14cf40
.L14cfb3:
	lea rsi, [rip + aMissingIhdr]
	mov rdi, rbx
	.byte 0x67,0xe8,0x4d,0x3d,0xff,0xff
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
	.size png_handle_eXIf, . - png_handle_eXIf
.endif

// Reads the histogram chunk.
.ifndef FROM_C_png_handle_hIST
	.section .text.png_handle_hIST,"ax",@progbits
	.globl png_handle_hIST
	.type png_handle_hIST,@function
png_handle_hIST:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 536
	mov eax, dword ptr [rdi + 196]
	mov rbx, rdi
	test al, 1
	je .L14d11b
	and eax, 6
	cmp eax, 2
	jne .L14d0ca
	test rsi, rsi
	je .L14d010
	test byte ptr [rsi + 8], 64
	jne .L14d0f0
.L14d010:
	test dl, 1
	jne .L14d0dd
	cmp edx, 513
	ja .L14d0dd
	movzx ecx, word ptr [rbx + 496]
	mov eax, edx
	shr eax
	cmp eax, ecx
	jne .L14d0dd
	mov qword ptr [rbp - 56], rsi
	cmp edx, 2
	jb .L14d096
	lea r14, [rip + png_calculate_crc]
	mov r12d, eax
	xor r13d, r13d
	lea r15, [rbp - 42]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14d060:
	mov edx, 2
	mov rdi, rbx
	mov rsi, r15
	.byte 0x67,0xe8,0x8f,0x88,0xff,0xff
	mov edx, 2
	mov rdi, rbx
	mov rsi, r15
	call r14
	movzx eax, word ptr [rbp - 42]
	movbe word ptr [rbp + 2*r13 - 576], ax
	inc r13
	cmp r12, r13
	jne .L14d060
.L14d096:
	mov rdi, rbx
	xor esi, esi
	call png_crc_finish
	test eax, eax
	jne .L14d0b8
	mov rsi, qword ptr [rbp - 56]
	lea rdx, [rbp - 576]
	mov rdi, rbx
	.byte 0x67,0xe8,0xb8,0x37,0x00,0x00
.L14d0b8:
	add rsp, 536
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14d0ca:
	mov rdi, rbx
	mov esi, edx
	call png_crc_finish
	lea rsi, [rip + aOutOfPlace]
	jmp .L14d101
.L14d0dd:
	mov rdi, rbx
	mov esi, edx
	call png_crc_finish
	lea rsi, [rip + aInvalid]
	jmp .L14d101
.L14d0f0:
	mov rdi, rbx
	mov esi, edx
	call png_crc_finish
	lea rsi, [rip + aDuplicate]
.L14d101:
	mov rdi, rbx
	add rsp, 536
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_benign_error
	nop
.L14d11b:
	lea rsi, [rip + aMissingIhdr]
	mov rdi, rbx
	.byte 0x67,0xe8,0xe5,0x3b,0xff,0xff
	ud2
	int3
	int3
	int3
	.size png_handle_hIST, . - png_handle_hIST
.endif

// Reads the physical size chunk.
.ifndef FROM_C_png_handle_pHYs
	.section .text.png_handle_pHYs,"ax",@progbits
	.globl png_handle_pHYs
	.type png_handle_pHYs,@function
png_handle_pHYs:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov eax, dword ptr [rdi + 196]
	test al, 1
	je .L14d20d
	test al, 4
	jne .L14d1c3
	test rsi, rsi
	je .L14d15e
	test byte ptr [rsi + 8], -128
	jne .L14d1e9
.L14d15e:
	cmp edx, 9
	jne .L14d1d6
	lea r14, [rbp - 33]
	mov rbx, rsi
	mov edx, 9
	mov r15, rdi
	mov rsi, r14
	.byte 0x67,0xe8,0x85,0x87,0xff,0xff
	mov edx, 9
	mov rdi, r15
	mov rsi, r14
	.byte 0x67,0xe8,0x64,0xfa,0xfe,0xff
	mov rdi, r15
	xor esi, esi
	mov r14, r15
	call png_crc_finish
	test eax, eax
	jne .L14d1b8
	movbe edx, dword ptr [rbp - 33]
	movbe ecx, dword ptr [rbp - 29]
	movzx r8d, byte ptr [rbp - 25]
	mov rdi, r14
	mov rsi, rbx
	.byte 0x67,0xe8,0xb8,0x3c,0x00,0x00
.L14d1b8:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L14d1c3:
	mov esi, edx
	mov rbx, rdi
	call png_crc_finish
	lea rsi, [rip + aOutOfPlace]
	jmp .L14d1fa
.L14d1d6:
	mov esi, edx
	mov rbx, rdi
	call png_crc_finish
	lea rsi, [rip + aInvalid]
	jmp .L14d1fa
.L14d1e9:
	mov esi, edx
	mov rbx, rdi
	call png_crc_finish
	lea rsi, [rip + aDuplicate]
.L14d1fa:
	mov rdi, rbx
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_benign_error
	nop
.L14d20d:
	lea rsi, [rip + aMissingIhdr]
	.byte 0x67,0xe8,0xf6,0x3a,0xff,0xff
	ud2
	int3
	int3
	int3
	int3
	.size png_handle_pHYs, . - png_handle_pHYs
.endif

// Reads the image offset chunk.
.ifndef FROM_C_png_handle_oFFs
	.section .text.png_handle_oFFs,"ax",@progbits
	.globl png_handle_oFFs
	.type png_handle_oFFs,@function
png_handle_oFFs:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov eax, dword ptr [rdi + 196]
	test al, 1
	je .L14d397
	test al, 4
	jne .L14d2b6
	test rsi, rsi
	je .L14d24e
	test byte ptr [rsi + 9], 1
	jne .L14d2dc
.L14d24e:
	cmp edx, 9
	jne .L14d2c9
	lea rbx, [rbp - 33]
	mov r15, rsi
	mov edx, 9
	mov r14, rdi
	mov rsi, rbx
	.byte 0x67,0xe8,0x95,0x86,0xff,0xff
	mov edx, 9
	mov rdi, r14
	mov rsi, rbx
	.byte 0x67,0xe8,0x74,0xf9,0xfe,0xff
	mov rdi, r14
	xor esi, esi
	mov rbx, r14
	call png_crc_finish
	test eax, eax
	jne .L14d38c
	movzx eax, byte ptr [rbp - 33]
	test al, al
	js .L14d300
	movzx ecx, byte ptr [rbp - 32]
	movzx esi, byte ptr [rbp - 31]
	movzx edx, byte ptr [rbp - 30]
	shl eax, 24
	shl ecx, 16
	shl esi, 8
	or ecx, eax
	or esi, ecx
	or edx, esi
	jmp .L14d326
.L14d2b6:
	mov esi, edx
	mov rbx, rdi
	call png_crc_finish
	lea rsi, [rip + aOutOfPlace]
	jmp .L14d2ed
.L14d2c9:
	mov esi, edx
	mov rbx, rdi
	call png_crc_finish
	lea rsi, [rip + aInvalid]
	jmp .L14d2ed
.L14d2dc:
	mov esi, edx
	mov rbx, rdi
	call png_crc_finish
	lea rsi, [rip + aDuplicate]
.L14d2ed:
	mov rdi, rbx
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_benign_error
	nop
.L14d300:
	movzx edi, byte ptr [rbp - 31]
	movzx ecx, byte ptr [rbp - 32]
	movzx esi, byte ptr [rbp - 30]
	shl eax, 24
	shl edi, 8
	imul edx, ecx, 2147418112
	or edi, eax
	or esi, edi
	sub edx, esi
	and edx, 2147483647
	neg edx
.L14d326:
	movzx eax, byte ptr [rbp - 29]
	mov rdi, rbx
	mov rsi, r15
	test al, al
	js .L14d355
	movzx ecx, byte ptr [rbp - 28]
	movzx r8d, byte ptr [rbp - 27]
	shl eax, 24
	shl ecx, 16
	shl r8d, 8
	or ecx, eax
	or r8d, ecx
	movzx ecx, byte ptr [rbp - 26]
	or ecx, r8d
	jmp .L14d381
.L14d355:
	movzx ecx, byte ptr [rbp - 28]
	movzx r8d, byte ptr [rbp - 27]
	movzx r9d, byte ptr [rbp - 26]
	shl eax, 24
	shl r8d, 8
	imul ecx, ecx, 2147418112
	or r8d, eax
	or r9d, r8d
	sub ecx, r9d
	and ecx, 2147483647
	neg ecx
.L14d381:
	movzx r8d, byte ptr [rbp - 25]
	.byte 0x67,0xe8,0x64,0x36,0x00,0x00
.L14d38c:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L14d397:
	lea rsi, [rip + aMissingIhdr]
	.byte 0x67,0xe8,0x6c,0x39,0xff,0xff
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
	.size png_handle_oFFs, . - png_handle_oFFs
.endif

// Reads the calibration chunk.
.ifndef FROM_C_png_handle_pCAL
	.section .text.png_handle_pCAL,"ax",@progbits
	.globl png_handle_pCAL
	.type png_handle_pCAL,@function
png_handle_pCAL:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov eax, dword ptr [rdi + 196]
	mov rbx, rdi
	test al, 1
	je .L14d6f3
	mov r15d, edx
	test al, 4
	jne .L14d496
	test rsi, rsi
	je .L14d3ec
	test byte ptr [rsi + 9], 4
	jne .L14d4ad
.L14d3ec:
	mov r14, qword ptr [rbx + 1016]
	lea r12d, [r15 + 1]
	mov qword ptr [rbp - 80], rsi
	test r14, r14
	je .L14d424
	cmp qword ptr [rbx + 1024], r12
	jae .L14d458
	lea rax, [rbx + 1016]
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	mov rsi, r14
	vmovups xmmword ptr [rax], xmm0
	.byte 0x67,0xe8,0x2c,0x3f,0xff,0xff
.L14d424:
	mov rdi, rbx
	mov rsi, r12
	.byte 0x67,0xe8,0x30,0x40,0xff,0xff
	test rax, rax
	je .L14d500
	mov rdi, rax
	xor esi, esi
	mov rdx, r12
	mov r14, rax
	call qword ptr [rip + memset_ptr]
	mov qword ptr [rbx + 1016], r14
	mov qword ptr [rbx + 1024], r12
.L14d458:
	mov r15d, r15d
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r15
	.byte 0x67,0xe8,0x96,0x84,0xff,0xff
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r15
	.byte 0x67,0xe8,0x77,0xf7,0xfe,0xff
	mov rdi, rbx
	xor esi, esi
	call png_crc_finish
	test eax, eax
	je .L14d4c4
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14d496:
	mov rdi, rbx
	mov esi, r15d
	call png_crc_finish
	lea rsi, [rip + aOutOfPlace]
	jmp .L14d5f6
.L14d4ad:
	mov rdi, rbx
	mov esi, r15d
	call png_crc_finish
	lea rsi, [rip + aDuplicate]
	jmp .L14d5f6
.L14d4c4:
	lea rdx, [r14 + r15]
	mov byte ptr [r14 + r15], 0
	lea r13, [r14 + 9]
	inc r15
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14d4e0:
	dec r15
	cmp byte ptr [r13 - 9], 0
	lea r13, [r13 + 1]
	jne .L14d4e0
	cmp r15, 12
	jg .L14d517
	lea rsi, [rip + aInvalid]
	jmp .L14d5f6
.L14d500:
	mov rdi, rbx
	mov esi, r15d
	call png_crc_finish
.L14d50b:
	lea rsi, [rip + aOutOfMemory_0]
	jmp .L14d5f6
.L14d517:
	movzx eax, byte ptr [r13 - 9]
	test al, al
	js .L14d541
	movzx ecx, byte ptr [r13 - 8]
	movzx esi, byte ptr [r13 - 7]
	movzx r15d, byte ptr [r13 - 6]
	shl eax, 24
	shl ecx, 16
	shl esi, 8
	or ecx, eax
	or esi, ecx
	or r15d, esi
	jmp .L14d56e
.L14d541:
	movzx edi, byte ptr [r13 - 7]
	movzx ecx, byte ptr [r13 - 8]
	movzx esi, byte ptr [r13 - 6]
	shl eax, 24
	shl edi, 8
	imul r15d, ecx, 2147418112
	or edi, eax
	or esi, edi
	sub r15d, esi
	and r15d, 2147483647
	neg r15d
.L14d56e:
	movzx eax, byte ptr [r13 - 5]
	test al, al
	js .L14d598
	movzx ecx, byte ptr [r13 - 4]
	movzx esi, byte ptr [r13 - 3]
	movzx r12d, byte ptr [r13 - 2]
	shl eax, 24
	shl ecx, 16
	shl esi, 8
	or ecx, eax
	or esi, ecx
	or r12d, esi
	jmp .L14d5c5
.L14d598:
	movzx edi, byte ptr [r13 - 3]
	movzx ecx, byte ptr [r13 - 4]
	movzx esi, byte ptr [r13 - 2]
	shl eax, 24
	shl edi, 8
	imul r12d, ecx, 2147418112
	or edi, eax
	or esi, edi
	sub r12d, esi
	and r12d, 2147483647
	neg r12d
.L14d5c5:
	movzx esi, byte ptr [r13 - 1]
	movzx eax, byte ptr [r13]
	test esi, esi
	jne .L14d5d7
	cmp al, 2
	jne .L14d5ef
.L14d5d7:
	lea ecx, [rsi - 1]
	cmp cl, 1
	ja .L14d5e3
	cmp al, 3
	jne .L14d5ef
.L14d5e3:
	movzx eax, al
	cmp esi, 3
	jne .L14d60d
	cmp al, 4
	je .L14d60d
.L14d5ef:
	lea rsi, [rip + aInvalidParamet]
.L14d5f6:
	mov rdi, rbx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_benign_error
	nop
.L14d60d:
	mov qword ptr [rbp - 72], rdx
	mov qword ptr [rbp - 64], rsi
	mov qword ptr [rbp - 48], rax
	cmp sil, 4
	jb .L14d633
	lea rsi, [rip + aUnrecognizedEq]
	mov rdi, rbx
	.byte 0x67,0xe8,0x31,0x39,0xff,0xff
	mov rax, qword ptr [rbp - 48]
.L14d633:
	lea rcx, [r13 + 1]
	mov qword ptr [rbp - 56], rcx
.L14d63b:
	cmp byte ptr [r13 + 1], 0
	lea r13, [r13 + 1]
	jne .L14d63b
	lea esi, [8*rax]
	mov rdi, rbx
	.byte 0x67,0xe8,0x8a,0x3f,0xff,0xff
	test rax, rax
	je .L14d50b
	mov r10, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 72]
	test r10, r10
	je .L14d69a
	mov edi, r10d
	xor ecx, ecx
.L14d675:
	inc r13
	mov qword ptr [rax + 8*rcx], r13
	cmp r13, rdx
	ja .L14d6db
.L14d681:
	cmp byte ptr [r13], 0
	je .L14d692
	inc r13
	cmp r13, rdx
	jbe .L14d681
	jmp .L14d6db
.L14d692:
	inc rcx
	cmp rcx, rdi
	jne .L14d675
.L14d69a:
	sub rsp, 8
	mov r9, qword ptr [rbp - 64]
	mov rdi, rbx
	mov rdx, r14
	mov ecx, r15d
	mov r8d, r12d
	push rax
	push qword ptr [rbp - 56]
	push r10
	mov r14, rax
	.byte 0x67,0xe8,0x63,0x33,0x00,0x00
	add rsp, 32
	mov rdi, rbx
	mov rsi, r14
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_free
	nop
.L14d6db:
	mov rdi, rbx
	mov rsi, rax
	.byte 0x67,0xe8,0x69,0x3c,0xff,0xff
	lea rsi, [rip + aInvalidData]
	jmp .L14d5f6
.L14d6f3:
	lea rsi, [rip + aMissingIhdr]
	mov rdi, rbx
	.byte 0x67,0xe8,0x0d,0x36,0xff,0xff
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
	.size png_handle_pCAL, . - png_handle_pCAL
.endif

// Reads the scale chunk.
.ifndef FROM_C_png_handle_sCAL
	.section .text.png_handle_sCAL,"ax",@progbits
	.globl png_handle_sCAL
	.type png_handle_sCAL,@function
png_handle_sCAL:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, dword ptr [rdi + 196]
	mov rbx, rdi
	test al, 1
	je .L14d969
	mov r12d, edx
	test al, 4
	jne .L14d765
	test rsi, rsi
	je .L14d748
	test byte ptr [rsi + 9], 64
	jne .L14d888
.L14d748:
	cmp r12d, 3
	ja .L14d77c
	mov rdi, rbx
	mov esi, r12d
	call png_crc_finish
	lea rsi, [rip + aInvalid]
	jmp .L14d89a
.L14d765:
	mov rdi, rbx
	mov esi, r12d
	call png_crc_finish
	lea rsi, [rip + aOutOfPlace]
	jmp .L14d89a
.L14d77c:
	mov r15, qword ptr [rbx + 1016]
	mov r14, rsi
	lea r13d, [r12 + 1]
	test r15, r15
	je .L14d7b4
	cmp qword ptr [rbx + 1024], r13
	jae .L14d7e8
	lea rax, [rbx + 1016]
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	mov rsi, r15
	vmovups xmmword ptr [rax], xmm0
	.byte 0x67,0xe8,0x9c,0x3b,0xff,0xff
.L14d7b4:
	mov rdi, rbx
	mov rsi, r13
	.byte 0x67,0xe8,0xa0,0x3c,0xff,0xff
	test rax, rax
	je .L14d8b1
	mov rdi, rax
	xor esi, esi
	mov rdx, r13
	mov r15, rax
	call qword ptr [rip + memset_ptr]
	mov qword ptr [rbx + 1016], r15
	mov qword ptr [rbx + 1024], r13
.L14d7e8:
	mov r12d, r12d
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r12
	.byte 0x67,0xe8,0x06,0x81,0xff,0xff
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r12
	.byte 0x67,0xe8,0xe7,0xf3,0xfe,0xff
	mov rdi, rbx
	xor esi, esi
	mov byte ptr [r15 + r12], 0
	call png_crc_finish
	test eax, eax
	jne .L14d879
	movzx eax, byte ptr [r15]
	dec al
	cmp al, 2
	jae .L14d8da
	lea rdx, [rbp - 44]
	lea rcx, [rbp - 56]
	mov rdi, r15
	mov rsi, r12
	mov qword ptr [rbp - 56], 1
	mov dword ptr [rbp - 44], 0
	.byte 0x67,0xe8,0x33,0x17,0xff,0xff
	test eax, eax
	je .L14d869
	mov rax, qword ptr [rbp - 56]
	cmp rax, r12
	jae .L14d869
	lea r13, [rax + 1]
	mov qword ptr [rbp - 56], r13
	cmp byte ptr [r15 + rax], 0
	je .L14d8e3
.L14d869:
	lea rsi, [rip + aBadWidthFormat]
.L14d870:
	mov rdi, rbx
	.byte 0x67,0xe8,0xe7,0x36,0xff,0xff
.L14d879:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14d888:
	mov rdi, rbx
	mov esi, r12d
	call png_crc_finish
	lea rsi, [rip + aDuplicate]
.L14d89a:
	mov rdi, rbx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_benign_error
	nop
.L14d8b1:
	lea rsi, [rip + aOutOfMemory_0]
	mov rdi, rbx
	.byte 0x67,0xe8,0x9f,0x36,0xff,0xff
	mov rdi, rbx
	mov esi, r12d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_crc_finish
.L14d8da:
	lea rsi, [rip + aInvalidUnit]
	jmp .L14d89a
.L14d8e3:
	mov eax, 392
	and eax, dword ptr [rbp - 44]
	cmp eax, 264
	jne .L14d945
	lea rdx, [rbp - 44]
	lea rcx, [rbp - 56]
	mov rdi, r15
	mov rsi, r12
	mov dword ptr [rbp - 44], 0
	.byte 0x67,0xe8,0x73,0x16,0xff,0xff
	test eax, eax
	je .L14d951
	cmp qword ptr [rbp - 56], r12
	jne .L14d951
	mov eax, 392
	and eax, dword ptr [rbp - 44]
	cmp eax, 264
	jne .L14d95d
	movzx edx, byte ptr [r15]
	add r13, r15
	lea rcx, [r15 + 1]
	mov rdi, rbx
	mov rsi, r14
	mov r8, r13
	.byte 0x67,0xe8,0x90,0x33,0x00,0x00
	jmp .L14d879
.L14d945:
	lea rsi, [rip + aNonPositiveWid]
	jmp .L14d870
.L14d951:
	lea rsi, [rip + aBadHeightForma]
	jmp .L14d870
.L14d95d:
	lea rsi, [rip + aNonPositiveHei]
	jmp .L14d870
.L14d969:
	lea rsi, [rip + aMissingIhdr]
	mov rdi, rbx
	.byte 0x67,0xe8,0x97,0x33,0xff,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	.size png_handle_sCAL, . - png_handle_sCAL
.endif

// Reads the time chunk.
.ifndef FROM_C_png_handle_tIME
	.section .text.png_handle_tIME,"ax",@progbits
	.globl png_handle_tIME
	.type png_handle_tIME,@function
png_handle_tIME:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov eax, dword ptr [rdi + 196]
	mov rbx, rdi
	test al, 1
	je .L14da5f
	test rsi, rsi
	je .L14d9ad
	test byte ptr [rsi + 9], 2
	jne .L14da3b
.L14d9ad:
	test al, 4
	je .L14d9ba
	or eax, 8
	mov dword ptr [rbx + 196], eax
.L14d9ba:
	cmp edx, 7
	jne .L14da28
	lea r15, [rbp - 31]
	mov r14, rsi
	mov edx, 7
	mov rdi, rbx
	mov rsi, r15
	.byte 0x67,0xe8,0x29,0x7f,0xff,0xff
	mov edx, 7
	mov rdi, rbx
	mov rsi, r15
	.byte 0x67,0xe8,0x08,0xf2,0xfe,0xff
	mov rdi, rbx
	xor esi, esi
	call png_crc_finish
	test eax, eax
	jne .L14da1d
	movzx eax, byte ptr [rbp - 25]
	mov edx, dword ptr [rbp - 29]
	movzx ecx, word ptr [rbp - 31]
	mov rdi, rbx
	mov rsi, r14
	mov byte ptr [rbp - 34], al
	mov dword ptr [rbp - 38], edx
	lea rdx, [rbp - 40]
	movbe word ptr [rbp - 40], cx
	.byte 0x67,0xe8,0x13,0x39,0x00,0x00
.L14da1d:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L14da28:
	mov rdi, rbx
	mov esi, edx
	call png_crc_finish
	lea rsi, [rip + aInvalid]
	jmp .L14da4c
.L14da3b:
	mov rdi, rbx
	mov esi, edx
	call png_crc_finish
	lea rsi, [rip + aDuplicate]
.L14da4c:
	mov rdi, rbx
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_benign_error
	nop
.L14da5f:
	lea rsi, [rip + aMissingIhdr]
	mov rdi, rbx
	.byte 0x67,0xe8,0xa1,0x32,0xff,0xff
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
	int3
	.size png_handle_tIME, . - png_handle_tIME
.endif

// Reads a text chunk.
.ifndef FROM_C_png_handle_tEXt
	.section .text.png_handle_tEXt,"ax",@progbits
	.globl png_handle_tEXt
	.type png_handle_tEXt,@function
png_handle_tEXt:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov eax, dword ptr [rdi + 964]
	mov r15d, edx
	mov rbx, rdi
	test eax, eax
	je .L14dae3
	cmp eax, 1
	jne .L14dabf
	mov rdi, rbx
	mov esi, r15d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_crc_finish
.L14dabf:
	dec eax
	mov dword ptr [rbx + 964], eax
	cmp eax, 1
	jne .L14dae3
	mov rdi, rbx
	mov esi, r15d
	call png_crc_finish
	lea rsi, [rip + aNoSpaceInChunk_0]
	jmp .L14dc3e
.L14dae3:
	mov eax, dword ptr [rbx + 196]
	test al, 1
	je .L14dc55
	test al, 4
	je .L14dafe
	or eax, 8
	mov dword ptr [rbx + 196], eax
.L14dafe:
	mov r12, qword ptr [rbx + 1016]
	mov r14, rsi
	lea r13d, [r15 + 1]
	test r12, r12
	je .L14db35
	cmp qword ptr [rbx + 1024], r13
	jae .L14db69
	lea rax, [rbx + 1016]
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	mov rsi, r12
	vmovups xmmword ptr [rax], xmm0
	.byte 0x67,0xe8,0x1b,0x38,0xff,0xff
.L14db35:
	mov rdi, rbx
	mov rsi, r13
	.byte 0x67,0xe8,0x1f,0x39,0xff,0xff
	test rax, rax
	je .L14dc27
	mov rdi, rax
	xor esi, esi
	mov rdx, r13
	mov r12, rax
	call qword ptr [rip + memset_ptr]
	mov qword ptr [rbx + 1016], r12
	mov qword ptr [rbx + 1024], r13
.L14db69:
	mov r15d, r15d
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r15
	.byte 0x67,0xe8,0x85,0x7d,0xff,0xff
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r15
	.byte 0x67,0xe8,0x66,0xf0,0xfe,0xff
	mov rdi, rbx
	xor esi, esi
	call png_crc_finish
	test eax, eax
	.byte 0x0f,0x85,0x7c,0x00,0x00,0x00
	mov byte ptr [r12 + r15], 0
	lea rdi, [r12 - 1]
	inc r15
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L14dbb0:
	dec r15
	cmp byte ptr [rdi + 1], 0
	lea rdi, [rdi + 1]
	jne .L14dbb0
	cmp r15, 1
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 96], 4294967295
	mov qword ptr [rbp - 88], r12
	mov qword ptr [rbp - 48], 0
	sbb rdi, -1
	vmovups xmmword ptr [rbp - 64], xmm0
	mov qword ptr [rbp - 80], rdi
	call qword ptr [rip + strlen_ptr]
	lea rdx, [rbp - 96]
	mov rdi, rbx
	mov rsi, r14
	mov ecx, 1
	mov qword ptr [rbp - 72], rax
	.byte 0x67,0xe8,0xec,0x33,0x00,0x00
	test eax, eax
	je .L14dc18
	lea rsi, [rip + aInsufficientMe_0]
	mov rdi, rbx
	.byte 0x67,0xe8,0xb8,0x2e,0xff,0xff
.L14dc18:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14dc27:
	lea rsi, [rip + aInsufficientMe]
	mov rdi, rbx
	.byte 0x67,0xe8,0x59,0x30,0xff,0xff
	lea rsi, [rip + aOutOfMemory_0]
.L14dc3e:
	mov rdi, rbx
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_benign_error
	nop
.L14dc55:
	lea rsi, [rip + aMissingIhdr]
	mov rdi, rbx
	.byte 0x67,0xe8,0xab,0x30,0xff,0xff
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
	.size png_handle_tEXt, . - png_handle_tEXt
.endif

// Reads a compressed text chunk.
.ifndef FROM_C_png_handle_zTXt
	.section .text.png_handle_zTXt,"ax",@progbits
	.globl png_handle_zTXt
	.type png_handle_zTXt,@function
png_handle_zTXt:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov eax, dword ptr [rdi + 964]
	mov r14d, edx
	mov rbx, rdi
	test eax, eax
	je .L14dcd3
	cmp eax, 1
	jne .L14dcaf
	mov rdi, rbx
	mov esi, r14d
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_crc_finish
.L14dcaf:
	dec eax
	mov dword ptr [rbx + 964], eax
	cmp eax, 1
	jne .L14dcd3
	mov rdi, rbx
	mov esi, r14d
	call png_crc_finish
	lea rsi, [rip + aNoSpaceInChunk_0]
	jmp .L14dde5
.L14dcd3:
	mov eax, dword ptr [rbx + 196]
	test al, 1
	je .L14decc
	mov r12d, r14d
	test al, 4
	je .L14dcf1
	or eax, 8
	mov dword ptr [rbx + 196], eax
.L14dcf1:
	mov r13, qword ptr [rbx + 1016]
	lea r15, [rbx + 1016]
	mov qword ptr [rbp - 56], rsi
	test r13, r13
	je .L14dd26
	cmp qword ptr [rbx + 1024], r12
	jae .L14dd5a
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	mov rsi, r13
	vmovups xmmword ptr [r15], xmm0
	.byte 0x67,0xe8,0x2a,0x36,0xff,0xff
.L14dd26:
	mov rdi, rbx
	mov rsi, r12
	.byte 0x67,0xe8,0x2e,0x37,0xff,0xff
	test rax, rax
	je .L14ddd3
	mov rdi, rax
	xor esi, esi
	mov rdx, r12
	mov r13, rax
	call qword ptr [rip + memset_ptr]
	mov qword ptr [rbx + 1016], r13
	mov qword ptr [rbx + 1024], r12
.L14dd5a:
	mov rdi, rbx
	mov rsi, r13
	mov rdx, r12
	.byte 0x67,0xe8,0x97,0x7b,0xff,0xff
	mov rdi, rbx
	mov rsi, r13
	mov rdx, r12
	.byte 0x67,0xe8,0x78,0xee,0xfe,0xff
	mov rdi, rbx
	xor esi, esi
	call png_crc_finish
	test eax, eax
	jne .L14debd
	lea rsi, [rip + aBadKeyword]
	test r14d, r14d
	je .L14deb4
	xor eax, eax
	.byte 0x0f,0x1f,0x40,0x00
.L14dda0:
	cmp byte ptr [r13 + rax], 0
	je .L14ddb3
	inc rax
	cmp r12, rax
	jne .L14dda0
	mov eax, r12d
.L14ddb3:
	lea ecx, [rax - 80]
	cmp ecx, -79
	jb .L14deb4
	lea ecx, [rax + 3]
	cmp ecx, r14d
	jbe .L14ddfc
	lea rsi, [rip + aTruncated]
	jmp .L14deb4
.L14ddd3:
	mov rdi, rbx
	mov esi, r14d
	call png_crc_finish
	lea rsi, [rip + aOutOfMemory_0]
.L14dde5:
	mov rdi, rbx
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_benign_error
	nop
.L14ddfc:
	mov r12d, eax
	cmp byte ptr [r13 + r12 + 1], 0
	je .L14de13
	lea rsi, [rip + aUnknownCompres_0]
	jmp .L14deb4
.L14de13:
	mov r13, r12
	lea rcx, [rbp - 48]
	mov rdi, rbx
	mov esi, r14d
	mov qword ptr [rbp - 48], -1
	add r13, 2
	mov edx, r13d
	call png_decompress_chunk
	cmp eax, 1
	jne .L14de9f
	mov rax, qword ptr [r15]
	test rax, rax
	je .L14dea8
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	lea rdx, [rax + rcx]
	mov byte ptr [r13 + rdx], 0
	mov dword ptr [rbp - 112], 0
	mov qword ptr [rbp - 104], rax
	lea rax, [rax + r12 + 2]
	lea rdx, [rbp - 112]
	mov qword ptr [rbp - 96], rax
	mov qword ptr [rbp - 88], rcx
	mov ecx, 1
	vmovups xmmword ptr [rbp - 80], xmm0
	mov qword ptr [rbp - 64], 0
	.byte 0x67,0xe8,0x62,0x31,0x00,0x00
	xor esi, esi
	test eax, eax
	lea rcx, [rip + aInsufficientMe_1]
	cmovne rsi, rcx
	jmp .L14deaf
.L14de9f:
	mov rsi, qword ptr [rbx + 264]
	jmp .L14deaf
.L14dea8:
	lea rsi, [rip + aReadFailureInP]
.L14deaf:
	test rsi, rsi
	je .L14debd
.L14deb4:
	mov rdi, rbx
	.byte 0x67,0xe8,0xa3,0x30,0xff,0xff
.L14debd:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14decc:
	lea rsi, [rip + aMissingIhdr]
	mov rdi, rbx
	.byte 0x67,0xe8,0x34,0x2e,0xff,0xff
	ud2
	int3
	int3
	.size png_handle_zTXt, . - png_handle_zTXt
.endif

// Inflates a whole chunk into a new buffer.
.ifndef FROM_C_png_decompress_chunk
	.section .text.png_decompress_chunk,"ax",@progbits
	.globl png_decompress_chunk
	.type png_decompress_chunk,@function
png_decompress_chunk:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rax, qword ptr [rdi + 968]
	mov r12, rcx
	mov r15d, edx
	mov r14d, esi
	mov rbx, rdi
	lea rcx, [rax + 1]
	cmp rcx, 1
	ja .L14df4a
	lea ecx, [r15 + 1]
	mov rax, -1
.L14df19:
	sub rax, rcx
	cmp rax, qword ptr [r12]
	jae .L14df26
	mov qword ptr [r12], rax
.L14df26:
	mov esi, dword ptr [rbx + 432]
	mov rdi, rbx
	call png_inflate_claim
	test eax, eax
	je .L14df6c
	cmp eax, 1
	mov r13d, 4294967289
	cmovne r13d, eax
	jmp .L14e0ea
.L14df4a:
	lea ecx, [r15 + 1]
	cmp rax, rcx
	jae .L14df19
	mov rdi, rbx
	mov esi, 4294967292
	mov r13d, 4294967292
	.byte 0x67,0xe8,0xa9,0xf6,0xfe,0xff
	jmp .L14e0ea
.L14df6c:
	mov rdx, qword ptr [rbx + 1016]
	mov esi, dword ptr [rbx + 432]
	mov eax, r15d
	sub r14d, r15d
	lea rcx, [rbp - 44]
	mov rdi, rbx
	xor r8d, r8d
	mov r9, r12
	mov dword ptr [rbp - 44], r14d
	mov qword ptr [rbp - 64], rax
	add rdx, rax
	call png_inflate
	mov r13d, eax
	cmp eax, 1
	jne .L14e0e0
	lea rdi, [rbx + 216]
	.byte 0x67,0xe8,0xdb,0x5b,0x00,0x00
	test eax, eax
	je .L14dfd2
	mov rdi, rbx
	mov esi, 1
	.byte 0x67,0xe8,0x49,0xf6,0xfe,0xff
	mov r13d, 4294967289
	jmp .L14e0e0
.L14dfd2:
	mov rax, qword ptr [r12]
	mov rcx, qword ptr [rbp - 64]
	mov rdi, rbx
	lea r13, [rcx + rax + 1]
	mov qword ptr [rbp - 72], rax
	mov rsi, r13
	.byte 0x67,0xe8,0x71,0x34,0xff,0xff
	test rax, rax
	je .L14e0cc
	mov rdi, rax
	xor esi, esi
	mov rdx, r13
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 80], r13
	call qword ptr [rip + memset_ptr]
	mov rdx, qword ptr [rbx + 1016]
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 56]
	mov esi, dword ptr [rbx + 432]
	mov rdi, rbx
	mov r9, r12
	lea r8, [rcx + rax]
	add rdx, rax
	lea rcx, [rbp - 44]
	call png_inflate
	mov r13d, eax
	cmp eax, 1
	jne .L14e0bd
	mov r13d, 4294967289
	mov rax, qword ptr [rbp - 72]
	cmp rax, qword ptr [r12]
	jne .L14e0bd
	mov rcx, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 64]
	mov r12, qword ptr [rbx + 1016]
	mov rax, rcx
	add rax, qword ptr [rbp - 72]
	mov byte ptr [rdx + rax], 0
	test r15d, r15d
	je .L14e081
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r12
	call qword ptr [rip + memcpy_ptr]
	mov rcx, qword ptr [rbp - 56]
.L14e081:
	mov rax, qword ptr [rbp - 80]
	mov rdi, rbx
	mov rsi, r12
	mov qword ptr [rbx + 1016], rcx
	mov qword ptr [rbx + 1024], rax
	.byte 0x67,0xe8,0xb1,0x32,0xff,0xff
	mov r13d, 1
	cmp r14d, dword ptr [rbp - 44]
	je .L14e0e0
	lea rsi, [rip + aExtraCompresse]
	mov rdi, rbx
	.byte 0x67,0xe8,0xa5,0x2e,0xff,0xff
	jmp .L14e0e0
.L14e0bd:
	mov rsi, qword ptr [rbp - 56]
	mov rdi, rbx
	.byte 0x67,0xe8,0x86,0x32,0xff,0xff
	jmp .L14e0e0
.L14e0cc:
	mov rdi, rbx
	mov esi, 4294967292
	mov r13d, 4294967292
	.byte 0x67,0xe8,0x30,0xf5,0xfe,0xff
.L14e0e0:
	mov dword ptr [rbx + 208], 0
.L14e0ea:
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
	.size png_decompress_chunk, . - png_decompress_chunk
.endif

// Reads an international text chunk.
.ifndef FROM_C_png_handle_iTXt
	.section .text.png_handle_iTXt,"ax",@progbits
	.globl png_handle_iTXt
	.type png_handle_iTXt,@function
png_handle_iTXt:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov eax, dword ptr [rdi + 964]
	mov r14d, edx
	mov rbx, rdi
	test eax, eax
	je .L14e163
	cmp eax, 1
	jne .L14e13f
	mov rdi, rbx
	mov esi, r14d
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_crc_finish
.L14e13f:
	dec eax
	mov dword ptr [rbx + 964], eax
	cmp eax, 1
	jne .L14e163
	mov rdi, rbx
	mov esi, r14d
	call png_crc_finish
	lea rsi, [rip + aNoSpaceInChunk_0]
	jmp .L14e298
.L14e163:
	mov eax, dword ptr [rbx + 196]
	test al, 1
	je .L14e41e
	test al, 4
	je .L14e17e
	or eax, 8
	mov dword ptr [rbx + 196], eax
.L14e17e:
	mov r15, qword ptr [rbx + 1016]
	lea r12d, [r14 + 1]
	lea r13, [rbx + 1016]
	mov qword ptr [rbp - 64], rsi
	test r15, r15
	je .L14e1b8
	cmp qword ptr [rbx + 1024], r12
	jae .L14e1f2
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	mov rsi, r15
	vmovups xmmword ptr [r13], xmm0
	.byte 0x67,0xe8,0x98,0x31,0xff,0xff
.L14e1b8:
	mov rdi, rbx
	mov rsi, r12
	.byte 0x67,0xe8,0x9c,0x32,0xff,0xff
	test rax, rax
	je .L14e276
	mov rdi, rax
	xor esi, esi
	mov rdx, r12
	mov r15, rax
	mov qword ptr [rbp - 80], r13
	call qword ptr [rip + memset_ptr]
	mov qword ptr [rbx + 1016], r15
	mov qword ptr [rbx + 1024], r12
	jmp .L14e1f6
.L14e1f2:
	mov qword ptr [rbp - 80], r13
.L14e1f6:
	mov r13d, r14d
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r13
	.byte 0x67,0xe8,0xf8,0x76,0xff,0xff
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r13
	.byte 0x67,0xe8,0xd9,0xe9,0xfe,0xff
	mov rdi, rbx
	xor esi, esi
	call png_crc_finish
	test eax, eax
	jne .L14e40f
	lea rax, [rip + aBadKeyword]
	test r14d, r14d
	je .L14e403
	mov rsi, qword ptr [rbp - 64]
	xor r12d, r12d
.L14e240:
	cmp byte ptr [r15 + r12], 0
	je .L14e252
	inc r12
	cmp r13, r12
	jne .L14e240
	mov r12d, r14d
.L14e252:
	lea ecx, [r12 - 80]
	cmp ecx, -79
	jb .L14e403
	lea eax, [r12 + 5]
	cmp eax, r14d
	jbe .L14e2af
	lea rax, [rip + aTruncated]
	jmp .L14e403
.L14e276:
	lea rsi, [rip + aInsufficientMe]
	mov rdi, rbx
	.byte 0x67,0xe8,0x0a,0x2a,0xff,0xff
	mov rdi, rbx
	mov esi, r14d
	call png_crc_finish
	lea rsi, [rip + aOutOfMemory_0]
.L14e298:
	mov rdi, rbx
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_benign_error
	nop
.L14e2af:
	mov ecx, r12d
	movzx edx, byte ptr [r15 + rcx + 1]
	test edx, edx
	je .L14e2d8
	lea rax, [rip + aBadCompression_0]
	cmp edx, 1
	jne .L14e403
	cmp byte ptr [r15 + rcx + 2], 0
	jne .L14e403
.L14e2d8:
	add r12d, 3
	mov edi, r12d
	cmp r12d, r14d
	jae .L14e2fb
	lea rax, [r15 + rdi]
.L14e2e8:
	cmp byte ptr [rax], 0
	je .L14e2fb
	inc r12d
	inc rax
	cmp r14d, r12d
	jne .L14e2e8
	mov r12d, r13d
.L14e2fb:
	inc r12d
	mov r13d, r12d
	cmp r12d, r14d
	jae .L14e31d
	lea rax, [r15 + r13]
.L14e30a:
	cmp byte ptr [rax], 0
	je .L14e31d
	inc r12d
	inc rax
	cmp r14d, r12d
	jne .L14e30a
	mov r12d, r14d
.L14e31d:
	inc r12d
	test dl, dl
	jne .L14e39b
	mov eax, r14d
	sub eax, r12d
	jb .L14e39b
	mov qword ptr [rbp - 56], rax
.L14e330:
	mov rcx, qword ptr [rbp - 56]
	mov eax, r12d
	add rcx, rax
	cmp dl, 1
	lea rdx, [rbp - 136]
	mov byte ptr [r15 + rcx], 0
	mov ecx, 1
	sbb ecx, -1
	add rdi, r15
	add r13, r15
	mov dword ptr [rbp - 136], ecx
	mov qword ptr [rbp - 128], r15
	add r15, rax
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 96], rdi
	mov rdi, rbx
	mov ecx, 1
	mov qword ptr [rbp - 88], r13
	mov qword ptr [rbp - 120], r15
	mov qword ptr [rbp - 112], 0
	mov qword ptr [rbp - 104], rax
	.byte 0x67,0xe8,0x62,0x2c,0x00,0x00
	test eax, eax
	je .L14e40f
	lea rax, [rip + aInsufficientMe_1]
	jmp .L14e403
.L14e39b:
	lea rax, [rip + aTruncated]
	test dl, dl
	je .L14e403
	cmp r14d, r12d
	jbe .L14e403
	mov qword ptr [rbp - 72], rdi
	mov dword ptr [rbp - 44], edx
	lea rcx, [rbp - 56]
	mov rdi, rbx
	mov esi, r14d
	mov edx, r12d
	mov qword ptr [rbp - 56], -1
	call png_decompress_chunk
	cmp eax, 1
	jne .L14e3e8
	mov rax, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 64]
	mov edx, dword ptr [rbp - 44]
	mov rdi, qword ptr [rbp - 72]
	mov r15, qword ptr [rax]
	jmp .L14e330
.L14e3e8:
	mov rax, qword ptr [rbx + 264]
	mov rsi, qword ptr [rbp - 64]
	mov edx, dword ptr [rbp - 44]
	mov rdi, qword ptr [rbp - 72]
	test rax, rax
	je .L14e330
.L14e403:
	mov rdi, rbx
	mov rsi, rax
	.byte 0x67,0xe8,0x51,0x2b,0xff,0xff
.L14e40f:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14e41e:
	lea rsi, [rip + aMissingIhdr]
	mov rdi, rbx
	.byte 0x67,0xe8,0xe2,0x28,0xff,0xff
	ud2
	.size png_handle_iTXt, . - png_handle_iTXt
.endif

// Handles a chunk libpng does not know.
.ifndef FROM_C_png_handle_unknown
	.section .text.png_handle_unknown,"ax",@progbits
	.globl png_handle_unknown
	.type png_handle_unknown,@function
png_handle_unknown:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	cmp qword ptr [rdi + 848], 0
	mov r15d, ecx
	mov r14, rsi
	mov rbx, rdi
	je .L14e4af
	mov rdi, rbx
	mov esi, edx
	call png_cache_unknown_chunk
	test eax, eax
	je .L14e540
	lea rsi, [rbx + 976]
	mov rdi, rbx
	call qword ptr [rbx + 848]
	test eax, eax
	js .L14e5a8
	jne .L14e565
	cmp r15d, 1
	jg .L14e4f2
	cmp dword ptr [rbx + 856], 1
	jg .L14e501
	lea rsi, [rip + aSavingUnknownC]
	mov rdi, rbx
	.byte 0x67,0xe8,0xf3,0x27,0xff,0xff
	lea rsi, [rip + aForcingSaveOfA]
	mov rdi, rbx
	.byte 0x67,0xe8,0xb3,0x28,0xff,0xff
	jmp .L14e501
.L14e4af:
	test r15d, r15d
	je .L14e4bc
	cmp r15d, 3
	jne .L14e4c9
	jmp .L14e4e4
.L14e4bc:
	mov r15d, dword ptr [rbx + 856]
	cmp r15d, 3
	je .L14e4e4
.L14e4c9:
	cmp r15d, 2
	jne .L14e4d8
	test byte ptr [rbx + 435], 32
	jne .L14e4e4
.L14e4d8:
	mov rdi, rbx
	mov esi, edx
	call png_crc_finish
	jmp .L14e4f2
.L14e4e4:
	mov rdi, rbx
	mov esi, edx
	call png_cache_unknown_chunk
	test eax, eax
	je .L14e540
.L14e4f2:
	cmp r15d, 3
	je .L14e50d
	mov r12b, 1
	cmp r15d, 2
	jne .L14e568
.L14e501:
	test byte ptr [rbx + 435], 32
	mov r12b, 1
	je .L14e568
.L14e50d:
	mov eax, dword ptr [rbx + 964]
	test eax, eax
	je .L14e54d
	mov r12b, 1
	cmp eax, 1
	je .L14e568
	cmp eax, 2
	jne .L14e545
	lea rsi, [rip + aNoSpaceInChunk_0]
	mov rdi, rbx
	mov dword ptr [rbx + 964], 1
	.byte 0x67,0xe8,0x22,0x2a,0xff,0xff
	jmp .L14e568
.L14e540:
	mov r12b, 1
	jmp .L14e568
.L14e545:
	dec eax
	mov dword ptr [rbx + 964], eax
.L14e54d:
	lea rdx, [rbx + 976]
	mov rdi, rbx
	mov rsi, r14
	mov ecx, 1
	.byte 0x67,0xe8,0x3b,0x31,0x00,0x00
.L14e565:
	xor r12d, r12d
.L14e568:
	mov rsi, qword ptr [rbx + 984]
	test rsi, rsi
	je .L14e57d
	mov rdi, rbx
	.byte 0x67,0xe8,0xd3,0x2d,0xff,0xff
.L14e57d:
	mov qword ptr [rbx + 984], 0
	test r12b, r12b
	je .L14e596
	test byte ptr [rbx + 435], 32
	je .L14e59f
.L14e596:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L14e59f:
	lea rsi, [rip + aUnhandledCriti]
	jmp .L14e5af
.L14e5a8:
	lea rsi, [rip + aErrorInUserChu]
.L14e5af:
	mov rdi, rbx
	.byte 0x67,0xe8,0x58,0x27,0xff,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_handle_unknown, . - png_handle_unknown
.endif

// Reads an unknown chunk into memory.
.ifndef FROM_C_png_cache_unknown_chunk
	.section .text.png_cache_unknown_chunk,"ax",@progbits
	.globl png_cache_unknown_chunk
	.type png_cache_unknown_chunk,@function
png_cache_unknown_chunk:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, esi
	mov rsi, qword ptr [rdi + 984]
	mov rbx, rdi
	test rsi, rsi
	je .L14e5f0
	mov rdi, rbx
	.byte 0x67,0xe8,0x6b,0x2d,0xff,0xff
	mov qword ptr [rbx + 984], 0
.L14e5f0:
	mov rax, qword ptr [rbx + 968]
	mov r15d, r14d
	lea rcx, [rax + 1]
	cmp rcx, 1
	ja .L14e666
.L14e604:
	mov eax, dword ptr [rbx + 432]
	mov ecx, eax
	shr ecx, 24
	mov byte ptr [rbx + 976], cl
	mov ecx, eax
	shr ecx, 16
	mov byte ptr [rbx + 977], cl
	mov byte ptr [rbx + 978], ah
	mov byte ptr [rbx + 979], al
	mov byte ptr [rbx + 980], 0
	mov qword ptr [rbx + 992], r15
	movzx eax, byte ptr [rbx + 196]
	mov byte ptr [rbx + 1000], al
	test r14d, r14d
	je .L14e6be
	mov rdi, rbx
	mov rsi, r15
	.byte 0x67,0xe8,0x88,0x2f,0xff,0xff
	mov qword ptr [rbx + 984], rax
	test r14d, r14d
	jne .L14e672
	jmp .L14e696
.L14e666:
	cmp rax, r15
	jae .L14e604
	xor eax, eax
	test r14d, r14d
	je .L14e696
.L14e672:
	test rax, rax
	jne .L14e696
	mov rdi, rbx
	mov esi, r14d
	call png_crc_finish
	lea rsi, [rip + aUnknownChunkEx]
	mov rdi, rbx
	.byte 0x67,0xe8,0xce,0x28,0xff,0xff
	xor eax, eax
	jmp .L14e6d8
.L14e696:
	test r14d, r14d
	je .L14e6c9
	mov rdi, rbx
	mov rsi, rax
	mov rdx, r15
	mov r14, rax
	.byte 0x67,0xe8,0x53,0x72,0xff,0xff
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r15
	.byte 0x67,0xe8,0x34,0xe5,0xfe,0xff
	jmp .L14e6c9
.L14e6be:
	mov qword ptr [rbx + 984], 0
.L14e6c9:
	mov rdi, rbx
	xor esi, esi
	call png_crc_finish
	mov eax, 1
.L14e6d8:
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
	int3
	int3
	int3
	int3
	int3
	.size png_cache_unknown_chunk, . - png_cache_unknown_chunk
.endif

// Merges a decoded row into the output row.
.ifndef FROM_C_png_combine_row
	.section .text.png_combine_row,"ax",@progbits
	.globl png_combine_row
	.type png_combine_row,@function
png_combine_row:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov ecx, edx
	movzx edx, byte ptr [rdi + 519]
	test edx, edx
	je .L14eee0
	mov r8, qword ptr [rdi + 448]
	mov r13d, dword ptr [rdi + 400]
	movzx r9d, byte ptr [rdi + 509]
	mov rax, qword ptr [rdi + 472]
	test rax, rax
	je .L14e75e
	cmp dl, 8
	jb .L14e746
	mov r10d, edx
	shr r10d, 3
	imul r10, r13
	jmp .L14e755
.L14e746:
	mov r10, r13
	imul r10, rdx
	add r10, 7
	shr r10, 3
.L14e755:
	cmp rax, r10
	jne .L14eefe
.L14e75e:
	test r13, r13
	je .L14eeef
	mov rax, r13
	imul rax, rdx
	mov r10d, eax
	and r10d, 7
	je .L14e789
	cmp dl, 8
	jb .L14e794
	mov r11d, edx
	shr r11d, 3
	imul r11, r13
	jmp .L14e79c
.L14e789:
	xor r15d, r15d
	xor r12d, r12d
	xor r14d, r14d
	jmp .L14e7c8
.L14e794:
	lea r11, [rax + 7]
	shr r11, 3
.L14e79c:
	test byte ptr [rdi + 206], 1
	movzx r15d, byte ptr [rsi + r11 - 1]
	lea r14, [rsi + r11 - 1]
	jne .L14e7bd
	mov r11d, 255
	shrx r12d, r11d, r10d
	jmp .L14e7c8
.L14e7bd:
	mov r11d, 255
	shlx r12d, r11d, r10d
.L14e7c8:
	cmp byte ptr [rdi + 508], 0
	lea rbx, [r8 + 1]
	je .L14e806
	mov r10d, dword ptr [rdi + 204]
	test r10b, 2
	je .L14e806
	cmp r9b, 5
	ja .L14e806
	cmp ecx, 1
	je .L14e7fa
	test ecx, ecx
	jne .L14e806
	mov r11d, r9d
	and r11d, 1
	jmp .L14e857
.L14e7fa:
	mov r11d, 1
	test r9b, 1
	jne .L14e857
.L14e806:
	cmp dl, 8
	jb .L14e814
	shr edx, 3
	imul rdx, r13
	jmp .L14e81f
.L14e814:
	add rax, 7
	shr rax, 3
	mov rdx, rax
.L14e81f:
	mov rdi, rsi
	mov rsi, rbx
	call qword ptr [rip + memcpy_ptr]
.L14e82b:
	test r14, r14
	je .L14e845
	movzx ecx, byte ptr [r14]
	movzx eax, r15b
	and eax, r12d
	andn ecx, r12d, ecx
	or ecx, eax
	mov byte ptr [r14], cl
.L14e845:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L14e857:
	lea eax, [r9 + 1]
	mov qword ptr [rbp - 64], rbx
	mov bl, 3
	shr eax
	sub bl, al
	shlx ebx, r11d, ebx
	and ebx, 7
	cmp r13d, ebx
	jbe .L14e845
	cmp dl, 7
	ja .L14e8c9
	mov al, 8
	xor r8d, r8d
	movzx eax, al
	div dl
	cmp edx, 2
	setne r8b
	xor edi, edi
	inc r8
	cmp edx, 1
	cmovne rdi, r8
	test r10d, 65536
	jne .L14e99c
	mov r10, qword ptr [rbp - 64]
	test ecx, ecx
	je .L14ebb9
	lea rcx, [rdi + 2*rdi]
	lea rdx, [rip + png_data_3499660]
	shr r9d
	lea rcx, [rdx + 4*rcx]
	lea rcx, [rcx + 4*r9 + 36]
	jmp .L14ebe5
.L14e8c9:
	test dl, 7
	jne .L14ef0d
	shr edx, 3
	mov r10, r13
	imul r10, rdx
	imul ebx, edx
	mov r11d, edx
	mov rdi, r10
	sub rdi, rbx
	test ecx, ecx
	je .L14e905
	mov eax, 6
	mov r11d, edi
	sub eax, r9d
	shr eax
	shlx eax, edx, eax
	cmp rdi, rax
	cmovae r11d, eax
.L14e905:
	mov rax, qword ptr [rbp - 64]
	mov ecx, 7
	mov qword ptr [rbp - 48], rdi
	lea rdi, [rsi + rbx]
	sub ecx, r9d
	shr ecx
	shlx r14d, edx, ecx
	add rax, rbx
	cmp r11d, 1
	je .L14e9fe
	mov ecx, r14d
	mov qword ptr [rbp - 56], rcx
	cmp r11d, 2
	je .L14e9c3
	cmp r11d, 3
	jne .L14ea31
	movzx ecx, byte ptr [rax]
	mov rdx, qword ptr [rbp - 48]
	mov byte ptr [rdi], cl
	movzx ecx, byte ptr [rax + 1]
	mov byte ptr [rdi + 1], cl
	mov rcx, qword ptr [rbp - 56]
	movzx eax, byte ptr [rax + 2]
	mov byte ptr [rdi + 2], al
	cmp rdx, rcx
	jbe .L14e845
	add rbx, rcx
.L14e96f:
	movzx eax, byte ptr [r8 + rbx + 1]
	sub rdx, rcx
	mov byte ptr [rsi + rbx], al
	movzx eax, byte ptr [r8 + rbx + 2]
	mov byte ptr [rsi + rbx + 1], al
	movzx eax, byte ptr [r8 + rbx + 3]
	mov byte ptr [rsi + rbx + 2], al
	add rbx, rcx
	cmp rdx, rcx
	ja .L14e96f
	jmp .L14e845
.L14e99c:
	mov r10, qword ptr [rbp - 64]
	test ecx, ecx
	je .L14ebcf
	lea rcx, [rdi + 2*rdi]
	lea rdx, [rip + png_data_3499660]
	shr r9d
	lea rcx, [rdx + 4*rcx]
	lea rcx, [rcx + 4*r9]
	jmp .L14ebe5
.L14e9c3:
	mov rcx, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 48]
.L14e9cb:
	movzx eax, byte ptr [r8 + rbx + 1]
	sub rdx, rcx
	mov byte ptr [rsi + rbx], al
	movzx eax, byte ptr [r8 + rbx + 2]
	mov byte ptr [rsi + rbx + 1], al
	jbe .L14e845
	add rbx, rcx
	cmp rdx, 1
	ja .L14e9cb
	movzx eax, byte ptr [r8 + rbx + 1]
	mov byte ptr [rsi + rbx], al
	jmp .L14e845
.L14e9fe:
	movzx eax, byte ptr [rax]
	mov rdx, qword ptr [rbp - 64]
	mov ecx, r14d
	mov byte ptr [rdi], al
	mov rdi, qword ptr [rbp - 48]
	cmp rdi, rcx
	jbe .L14e845
	add rbx, rcx
.L14ea1a:
	movzx eax, byte ptr [rdx + rbx]
	sub rdi, rcx
	mov byte ptr [rsi + rbx], al
	add rbx, rcx
	cmp rdi, rcx
	ja .L14ea1a
	jmp .L14e845
.L14ea31:
	mov r15d, r11d
	cmp r11d, 15
	ja .L14eb1d
	test dil, 1
	jne .L14eb1d
	test al, 1
	jne .L14eb1d
	test r11b, 1
	jne .L14eb1d
	test r14b, 1
	jne .L14eb1d
	mov rsi, qword ptr [rbp - 56]
	mov ecx, eax
	mov edx, r15d
	sub r14d, r11d
	or edx, edi
	or ecx, esi
	or edx, ecx
	test dl, 2
	jne .L14ec41
	sub r10, rsi
	and r14d, -4
	sub r10, rbx
.L14ea89:
	mov r9, rax
	mov r11, rdi
	lea rcx, [rdi + r14]
	mov r8, r10
	mov rdi, r14
	lea rdx, [rax + r14]
	xor esi, esi
.L14ea9f:
	mov eax, dword ptr [r9 + rsi]
	mov dword ptr [r11 + rsi], eax
	add rsi, 4
	cmp r15, rsi
	jne .L14ea9f
	mov r10, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 48]
	sub rax, r10
	jbe .L14e845
	mov rbx, rax
	mov r14, rdi
	lea rax, [rdx + rsi]
	lea rdi, [rcx + rsi]
	mov r12, rbx
	mov rbx, r10
	mov r10, r8
	sub r10, rbx
	mov qword ptr [rbp - 48], r12
	cmp r12, r15
	jae .L14ea89
	cmp qword ptr [rbp - 48], 16
	lea rdi, [rcx + rsi]
	lea rax, [rdx + rsi]
	jb .L14ecd9
	sub r11, r9
	cmp r11, 128
	jb .L14ecd9
	cmp qword ptr [rbp - 48], 128
	jae .L14eceb
	xor r10d, r10d
	jmp .L14ed58
.L14eb1d:
	mov qword ptr [rbp - 80], rsi
	mov qword ptr [rbp - 72], r14
	mov r14, rdx
	mov rsi, rax
	mov rdx, r15
	mov r12, r11
	call qword ptr [rip + memcpy_ptr]
	mov r8, r12
	mov rax, qword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 48]
	mov r12, qword ptr [rbp - 64]
	cmp rdi, rdx
	jbe .L14e845
	mov rcx, r14
	mov r14, rbx
	imul r13d, ecx
	mov rcx, rdx
	add r14, rdx
	neg rcx
	mov qword ptr [rbp - 88], rcx
	sub r13d, ebx
	sub r13d, dword ptr [rbp - 72]
.L14eb71:
	mov rcx, qword ptr [rbp - 88]
	mov rbx, rdi
	lea rdi, [rax + r14]
	lea rsi, [r12 + r14]
	lea rax, [rcx + rbx]
	sub rbx, rdx
	cmp rax, r15
	cmovb r8d, r13d
	mov rdx, r8
	mov r15, r8
	call qword ptr [rip + memcpy_ptr]
	mov rdx, qword ptr [rbp - 56]
	sub r13d, dword ptr [rbp - 72]
	mov rax, qword ptr [rbp - 80]
	mov r8, r15
	mov rdi, rbx
	add r14, rdx
	cmp rbx, rdx
	ja .L14eb71
	jmp .L14e845
.L14ebb9:
	lea rcx, [rdi + 2*rdi]
	lea rdx, [rip + png_data_34995d0]
	lea rcx, [rdx + 8*rcx]
	lea rcx, [rcx + 4*r9 + 72]
	jmp .L14ebe5
.L14ebcf:
	lea rcx, [rdi + 2*rdi]
	lea rdx, [rip + png_data_34995d0]
	lea rcx, [rdx + 8*rcx]
	mov edx, r9d
	lea rcx, [rcx + 4*rdx]
.L14ebe5:
	mov ecx, dword ptr [rcx]
	movzx eax, al
	xor edx, edx
	test cl, cl
	jne .L14ec0d
	jmp .L14ec37
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14ec00:
	rorx ecx, ecx, 8
	inc rdx
	test cl, cl
	je .L14ec37
.L14ec0d:
	movzx edi, cl
	cmp edi, 255
	jne .L14ec20
	movzx edi, byte ptr [r10 + rdx]
	jmp .L14ec33
	nop
.L14ec20:
	movzx edi, byte ptr [rsi + rdx]
	andn r8d, ecx, edi
	movzx edi, byte ptr [r10 + rdx]
	and edi, ecx
	or edi, r8d
.L14ec33:
	mov byte ptr [rsi + rdx], dil
.L14ec37:
	sub r13, rax
	ja .L14ec00
	jmp .L14e82b
.L14ec41:
	sub r10, rsi
	and r14d, -2
	sub r10, rbx
.L14ec4b:
	mov r9, rax
	mov r11, rdi
	lea rcx, [rdi + r14]
	mov r8, r10
	mov rdi, r14
	lea rdx, [rax + r14]
	xor esi, esi
.L14ec61:
	movzx eax, word ptr [r9 + rsi]
	mov word ptr [r11 + rsi], ax
	add rsi, 2
	cmp r15, rsi
	jne .L14ec61
	mov r10, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 48]
	sub rax, r10
	jbe .L14e845
	mov rbx, rax
	mov r14, rdi
	lea rax, [rdx + rsi]
	lea rdi, [rcx + rsi]
	mov r12, rbx
	mov rbx, r10
	mov r10, r8
	sub r10, rbx
	mov qword ptr [rbp - 48], r12
	cmp r12, r15
	jae .L14ec4b
	cmp qword ptr [rbp - 48], 16
	lea rdi, [rcx + rsi]
	lea rax, [rdx + rsi]
	jb .L14ece2
	sub r11, r9
	cmp r11, 128
	jb .L14ece2
	cmp qword ptr [rbp - 48], 128
	jae .L14edb0
	xor r10d, r10d
	jmp .L14ee1d
.L14ecd9:
	mov r9, qword ptr [rbp - 48]
	jmp .L14ee93
.L14ece2:
	mov r9, qword ptr [rbp - 48]
	jmp .L14eeca
.L14eceb:
	mov r10, qword ptr [rbp - 48]
	mov rax, r8
	xor edi, edi
	and rax, -128
	and r10, -128
.L14ecfc:
	lea r9, [rdx + rdi]
	lea r11, [rcx + rdi]
	sub rdi, -128
	vmovups ymm0, ymmword ptr [rsi + r9]
	vmovups ymm1, ymmword ptr [rsi + r9 + 32]
	vmovups ymm2, ymmword ptr [rsi + r9 + 64]
	vmovups ymm3, ymmword ptr [rsi + r9 + 96]
	vmovups ymmword ptr [rsi + r11], ymm0
	vmovups ymmword ptr [rsi + r11 + 32], ymm1
	vmovups ymmword ptr [rsi + r11 + 64], ymm2
	vmovups ymmword ptr [rsi + r11 + 96], ymm3
	cmp rax, rdi
	jne .L14ecfc
	mov rax, qword ptr [rbp - 48]
	cmp rax, r10
	je .L14e845
	test al, 112
	je .L14ee72
.L14ed58:
	mov r9, qword ptr [rbp - 48]
	and r8, -16
	sub r8, r10
	mov r11, r9
	and r9d, 15
	and r11, -16
	lea rax, [rdx + r11]
	lea rdi, [rcx + r11]
	add rdx, r10
	add rcx, r10
	xor r10d, r10d
	add rax, rsi
	add rdi, rsi
.L14ed85:
	lea rbx, [rdx + r10]
	lea r14, [rcx + r10]
	add r10, 16
	vmovups xmm0, xmmword ptr [rsi + rbx]
	vmovups xmmword ptr [rsi + r14], xmm0
	cmp r8, r10
	jne .L14ed85
	cmp qword ptr [rbp - 48], r11
	je .L14e845
	jmp .L14ee93
.L14edb0:
	mov r10, qword ptr [rbp - 48]
	mov rax, r8
	xor edi, edi
	and rax, -128
	and r10, -128
.L14edc1:
	lea r9, [rdx + rdi]
	lea r11, [rcx + rdi]
	sub rdi, -128
	vmovups ymm0, ymmword ptr [rsi + r9]
	vmovups ymm1, ymmword ptr [rsi + r9 + 32]
	vmovups ymm2, ymmword ptr [rsi + r9 + 64]
	vmovups ymm3, ymmword ptr [rsi + r9 + 96]
	vmovups ymmword ptr [rsi + r11], ymm0
	vmovups ymmword ptr [rsi + r11 + 32], ymm1
	vmovups ymmword ptr [rsi + r11 + 64], ymm2
	vmovups ymmword ptr [rsi + r11 + 96], ymm3
	cmp rax, rdi
	jne .L14edc1
	mov rax, qword ptr [rbp - 48]
	cmp rax, r10
	je .L14e845
	test al, 112
	je .L14eea9
.L14ee1d:
	mov r9, qword ptr [rbp - 48]
	and r8, -16
	sub r8, r10
	mov r11, r9
	and r9d, 15
	and r11, -16
	lea rax, [rdx + r11]
	lea rdi, [rcx + r11]
	add rdx, r10
	add rcx, r10
	xor r10d, r10d
	add rax, rsi
	add rdi, rsi
.L14ee4a:
	lea rbx, [rdx + r10]
	lea r14, [rcx + r10]
	add r10, 16
	vmovups xmm0, xmmword ptr [rsi + rbx]
	vmovups xmmword ptr [rsi + r14], xmm0
	cmp r8, r10
	jne .L14ee4a
	cmp qword ptr [rbp - 48], r11
	je .L14e845
	jmp .L14eeca
.L14ee72:
	mov r9, qword ptr [rbp - 48]
	mov rax, r9
	and r9d, 127
	and rax, -128
	add rcx, rax
	add rdx, rax
	add rcx, rsi
	add rdx, rsi
	mov rax, rdx
	mov rdi, rcx
.L14ee93:
	xor ecx, ecx
.L14ee95:
	movzx edx, byte ptr [rax + rcx]
	mov byte ptr [rdi + rcx], dl
	inc rcx
	cmp r9, rcx
	jne .L14ee95
	jmp .L14e845
.L14eea9:
	mov r9, qword ptr [rbp - 48]
	mov rax, r9
	and r9d, 127
	and rax, -128
	add rcx, rax
	add rdx, rax
	add rcx, rsi
	add rdx, rsi
	mov rax, rdx
	mov rdi, rcx
.L14eeca:
	xor ecx, ecx
.L14eecc:
	movzx edx, byte ptr [rax + rcx]
	mov byte ptr [rdi + rcx], dl
	inc rcx
	cmp r9, rcx
	jne .L14eecc
	jmp .L14e845
.L14eee0:
	lea rsi, [rip + aInternalRowLog]
	.byte 0x67,0xe8,0xb3,0x19,0xff,0xff
	ud2
.L14eeef:
	lea rsi, [rip + aInternalRowWid]
	.byte 0x67,0xe8,0xa4,0x19,0xff,0xff
	ud2
.L14eefe:
	lea rsi, [rip + aInternalRowSiz]
	.byte 0x67,0xe8,0x95,0x19,0xff,0xff
	ud2
.L14ef0d:
	lea rsi, [rip + aInvalidUserTra]
	.byte 0x67,0xe8,0x86,0x19,0xff,0xff
	ud2
	int3
	int3
	int3
	int3
	.size png_combine_row, . - png_combine_row
.endif

// Spreads an interlace pass row to full width.
.ifndef FROM_C_png_do_read_interlace
	.section .text.png_do_read_interlace,"ax",@progbits
	.globl png_do_read_interlace
	.type png_do_read_interlace,@function
png_do_read_interlace:
	test rdi, rdi
	je .L14f355
	test rsi, rsi
	je .L14f355
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	movsxd rax, edx
	lea r8, [rip + png_data_34996b0]
	mov r14d, dword ptr [rdi]
	movzx r15d, byte ptr [rdi + 19]
	mov eax, dword ptr [r8 + 4*rax]
	mov r9d, eax
	imul r9d, r14d
	mov qword ptr [rbp - 56], r9
	cmp r15d, 4
	je .L14efef
	cmp r15d, 2
	je .L14efbd
	mov qword ptr [rbp - 72], rdi
	cmp r15d, 1
	jne .L14f022
	mov rbx, rsi
	lea esi, [r14 - 1]
	lea edx, [r9 - 1]
	mov r8d, esi
	and r8d, 7
	test ecx, 65536
	jne .L14f268
	mov ecx, r9d
	xor r8d, 7
	xor r9d, r9d
	mov r10d, 7
	mov r11d, 1
	neg ecx
	jmp .L14f279
.L14efbd:
	lea edx, [r14 + r14 + 6]
	and edx, 6
	test ecx, 65536
	jne .L14f0ca
	lea ecx, [r9 + r9 + 6]
	xor edx, 6
	mov r13d, 2
	mov r8d, 6
	xor r9d, r9d
	not ecx
	jmp .L14f0de
.L14efef:
	lea edx, [4*r14]
	and edx, 4
	test ecx, 65536
	jne .L14f198
	lea ecx, [4*r9]
	mov r13d, 4
	xor r8d, r8d
	mov r9d, 4
	jmp .L14f1b2
.L14f022:
	test r14d, r14d
	je .L14f319
	shr r15d, 3
	lea r12d, [r9 - 1]
	dec r14d
	mov rbx, qword ptr [rip + memcpy_ptr]
	mov ecx, 1
	imul r12, r15
	imul r14, r15
	mov r8, r15
	mov qword ptr [rbp - 48], r15
	neg r8
	add r12, rsi
	add r14, rsi
	cmp eax, 2
	cmovge ecx, eax
	xor eax, eax
	mov rsi, r14
	mov dword ptr [rbp - 60], ecx
	lea rcx, [rbp - 88]
	.byte 0x0f,0x1f,0x40,0x00
.L14f070:
	mov rdx, r15
	mov rdi, rcx
	mov dword ptr [rbp - 64], eax
	mov qword ptr [rbp - 80], rsi
	mov r15, r8
	mov r14, rcx
	call rbx
	mov r13d, dword ptr [rbp - 60]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L14f090:
	mov rdx, qword ptr [rbp - 48]
	mov rdi, r12
	mov rsi, r14
	call rbx
	add r12, r15
	dec r13d
	jne .L14f090
	mov rsi, qword ptr [rbp - 80]
	mov eax, dword ptr [rbp - 64]
	mov rdx, r15
	mov rdi, qword ptr [rbp - 72]
	mov rcx, r14
	mov r8, rdx
	add rsi, r15
	mov r15, qword ptr [rbp - 48]
	inc eax
	cmp eax, dword ptr [rdi]
	jb .L14f070
	jmp .L14f310
.L14f0ca:
	lea ecx, [r9 + r9 + 6]
	mov r13d, 4294967294
	xor r8d, r8d
	mov r9d, 6
.L14f0de:
	and ecx, 6
	test r14d, r14d
	je .L14f310
	mov r10, qword ptr [rbp - 56]
	dec r14d
	mov r11d, 1
	shr r14d, 2
	add r14, rsi
	dec r10d
	shr r10d, 2
	add r10, rsi
	cmp eax, 2
	cmovge r11d, eax
	xor eax, eax
	mov dword ptr [rbp - 48], r11d
	mov r11d, 16191
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L14f120:
	movzx ebx, byte ptr [r14]
	mov rsi, r14
	mov r14d, dword ptr [rbp - 48]
	shrx ebx, ebx, edx
	and ebx, 3
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14f140:
	movzx r15d, byte ptr [r10]
	mov r12b, 6
	sub r12b, cl
	shrx r12d, r11d, r12d
	and r12d, r15d
	shlx r15d, ebx, ecx
	or r15d, r12d
	mov byte ptr [r10], r15b
	xor r15d, r15d
	cmp ecx, r8d
	lea ecx, [rcx + r13]
	sete r15b
	cmove ecx, r9d
	sub r10, r15
	dec r14d
	jne .L14f140
	xor ebx, ebx
	cmp edx, r8d
	lea edx, [rdx + r13]
	mov r14, rsi
	sete bl
	cmove edx, r9d
	inc eax
	sub r14, rbx
	cmp eax, dword ptr [rdi]
	jb .L14f120
	jmp .L14f310
.L14f198:
	mov ecx, r9d
	xor edx, 4
	mov r9d, 4294967292
	xor r13d, r13d
	mov r8d, 4
	not ecx
	shl ecx, 2
.L14f1b2:
	and ecx, 4
	test r14d, r14d
	je .L14f310
	mov r10, qword ptr [rbp - 56]
	dec r14d
	mov r11d, 1
	shr r14d
	add r14, rsi
	dec r10d
	shr r10d
	add r10, rsi
	cmp eax, 2
	cmovge r11d, eax
	xor eax, eax
	mov dword ptr [rbp - 48], r11d
	mov r11d, 3855
	nop dword ptr [rax]
.L14f1f0:
	movzx ebx, byte ptr [r14]
	mov rsi, r14
	mov r14d, dword ptr [rbp - 48]
	shrx ebx, ebx, edx
	and ebx, 15
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14f210:
	movzx r15d, byte ptr [r10]
	mov r12b, 4
	sub r12b, cl
	shrx r12d, r11d, r12d
	and r12d, r15d
	shlx r15d, ebx, ecx
	or r15d, r12d
	mov byte ptr [r10], r15b
	xor r15d, r15d
	cmp ecx, r13d
	lea ecx, [rcx + r9]
	sete r15b
	cmove ecx, r8d
	sub r10, r15
	dec r14d
	jne .L14f210
	xor ebx, ebx
	cmp edx, r13d
	lea edx, [rdx + r9]
	mov r14, rsi
	sete bl
	cmove edx, r8d
	inc eax
	sub r14, rbx
	cmp eax, dword ptr [rdi]
	jb .L14f1f0
	jmp .L14f310
.L14f268:
	mov ecx, edx
	mov r9d, 7
	xor r10d, r10d
	mov r11d, 4294967295
.L14f279:
	and ecx, 7
	test r14d, r14d
	je .L14f310
	shr esi, 3
	shr edx, 3
	mov edi, 1
	mov r14d, 32639
	add rsi, rbx
	add rdx, rbx
	cmp eax, 2
	cmovge edi, eax
	xor eax, eax
	mov dword ptr [rbp - 48], edi
	mov rdi, qword ptr [rbp - 72]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L14f2b0:
	movzx ebx, byte ptr [rsi]
	mov r15d, dword ptr [rbp - 48]
	shrx ebx, ebx, r8d
	and ebx, 1
	nop
.L14f2c0:
	movzx r12d, byte ptr [rdx]
	mov r13b, 7
	sub r13b, cl
	shrx r13d, r14d, r13d
	and r13d, r12d
	shlx r12d, ebx, ecx
	or r12d, r13d
	mov byte ptr [rdx], r12b
	xor r12d, r12d
	cmp ecx, r10d
	lea ecx, [rcx + r11]
	sete r12b
	cmove ecx, r9d
	sub rdx, r12
	dec r15d
	jne .L14f2c0
	xor ebx, ebx
	cmp r8d, r10d
	lea r8d, [r8 + r11]
	sete bl
	cmove r8d, r9d
	inc eax
	sub rsi, rbx
	cmp eax, dword ptr [rdi]
	jb .L14f2b0
.L14f310:
	movzx r15d, byte ptr [rdi + 19]
	mov r9, qword ptr [rbp - 56]
.L14f319:
	mov ecx, r9d
	mov dword ptr [rdi], r9d
	cmp r15b, 8
	jb .L14f333
	shr r15b, 3
	movzx eax, r15b
	imul rax, rcx
	jmp .L14f343
.L14f333:
	movzx eax, r15b
	imul rax, rcx
	add rax, 7
	shr rax, 3
.L14f343:
	mov qword ptr [rdi + 8], rax
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L14f355:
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
	.size png_do_read_interlace, . - png_do_read_interlace
.endif

// Picks and runs the row filter reversal.
.ifndef FROM_C_png_read_filter_row
	.section .text.png_read_filter_row,"ax",@progbits
	.globl png_read_filter_row
	.type png_read_filter_row,@function
png_read_filter_row:
	dec r8d
	cmp r8d, 3
	ja .L14f3dc
	cmp qword ptr [rdi + 1048], 0
	jne .L14f3c6
	movzx eax, byte ptr [rdi + 514]
	lea r9, [rip + png_read_filter_row_sub]
	lea r10, [rip + png_read_filter_row_paeth_1byte_pixel]
	mov qword ptr [rdi + 1048], r9
	lea r9, [rip + png_read_filter_row_up]
	mov qword ptr [rdi + 1056], r9
	lea r9, [rip + png_read_filter_row_avg]
	mov qword ptr [rdi + 1064], r9
	lea r9, [rip + png_read_filter_row_paeth_multibyte_pixel]
	add eax, 7
	and eax, -8
	cmp eax, 8
	cmove r9, r10
	mov qword ptr [rdi + 1072], r9
.L14f3c6:
	mov eax, r8d
	mov rax, qword ptr [rdi + 8*rax + 1048]
	mov rdi, rsi
	mov rsi, rdx
	mov rdx, rcx
	jmp rax
.L14f3dc:
	ret
	int3
	int3
	int3
	.size png_read_filter_row, . - png_read_filter_row
.endif

// Inflates image data into the row buffer.
.ifndef FROM_C_png_read_IDAT_data
	.section .text.png_read_IDAT_data,"ax",@progbits
	.globl png_read_IDAT_data
	.type png_read_IDAT_data,@function
png_read_IDAT_data:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1048
	mov r15, rdx
	test rsi, rsi
	lea r12, [rdi + 216]
	lea rax, [rdi + 1016]
	mov r14, rsi
	mov rbx, rdi
	mov qword ptr [rdi + 240], rsi
	mov dword ptr [rdi + 248], 0
	cmove r15, rsi
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rbp - 56], r12
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L14f430:
	mov r13d, dword ptr [rbx + 224]
	test r13d, r13d
	je .L14f460
	test r14, r14
	je .L14f55e
.L14f445:
	mov eax, 4294967295
	cmp r15, rax
	cmovb rax, r15
	sub r15, rax
	jmp .L14f571
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L14f460:
	mov r13d, dword ptr [rbx + 480]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14f470:
	test r13d, r13d
	jne .L14f4b0
	mov rdi, rbx
	xor esi, esi
	call png_crc_finish
	mov rdi, rbx
	call png_read_chunk_header
	mov dword ptr [rbx + 480], eax
	mov r13d, eax
	cmp dword ptr [rbx + 432], 1229209940
	je .L14f470
	jmp .L14f674
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14f4b0:
	mov eax, dword ptr [rbx + 1032]
	mov r12, qword ptr [rbx + 1016]
	cmp eax, r13d
	cmovb r13d, eax
	test r12, r12
	je .L14f4ea
	cmp qword ptr [rbx + 1024], r13
	jae .L14f51e
	mov rax, qword ptr [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	mov rsi, r12
	vmovups xmmword ptr [rax], xmm0
	.byte 0x67,0xe8,0x66,0x1e,0xff,0xff
.L14f4ea:
	mov rdi, rbx
	mov rsi, r13
	.byte 0x67,0xe8,0x6a,0x1f,0xff,0xff
	test rax, rax
	je .L14f686
	mov rdi, rax
	xor esi, esi
	mov rdx, r13
	mov r12, rax
	call qword ptr [rip + memset_ptr]
	mov qword ptr [rbx + 1016], r12
	mov qword ptr [rbx + 1024], r13
.L14f51e:
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r13
	.byte 0x67,0xe8,0xd3,0x63,0xff,0xff
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r13
	.byte 0x67,0xe8,0xb4,0xd6,0xfe,0xff
	sub dword ptr [rbx + 480], r13d
	mov qword ptr [rbx + 216], r12
	mov r12, qword ptr [rbp - 56]
	mov dword ptr [rbx + 224], r13d
	test r14, r14
	jne .L14f445
.L14f55e:
	lea rax, [rbp - 1088]
	mov qword ptr [rbx + 240], rax
	mov eax, 1024
.L14f571:
	mov dword ptr [rbx + 248], eax
	cmp byte ptr [rbx + 520], 0
	je .L14f595
	test r13d, r13d
	je .L14f595
	mov rax, qword ptr [r12]
	cmp byte ptr [rax], 0
	js .L14f5d7
	mov byte ptr [rbx + 520], 0
.L14f595:
	mov rdi, r12
	xor esi, esi
	.byte 0x67,0xe8,0x90,0x49,0x00,0x00
.L14f5a0:
	mov ecx, dword ptr [rbx + 248]
	mov dword ptr [rbx + 248], 0
	lea rdx, [r15 + rcx]
	sub r15, rcx
	add r15, 1024
	test r14, r14
	cmovne r15, rdx
	test eax, eax
	jne .L14f5ec
	test r15, r15
	jne .L14f430
	jmp .L14f662
.L14f5d7:
	lea rax, [rip + aInvalidWindowS]
	mov qword ptr [rbx + 264], rax
	mov eax, 4294967293
	jmp .L14f5a0
.L14f5ec:
	cmp eax, 1
	jne .L14f642
	movabs rax, 34359738376
	mov qword ptr [rbx + 240], 0
	or qword ptr [rbx + 196], rax
	cmp dword ptr [rbx + 224], 0
	jne .L14f61f
	cmp dword ptr [rbx + 480], 0
	je .L14f62f
.L14f61f:
	lea rsi, [rip + aExtraCompresse_0]
	mov rdi, rbx
	.byte 0x67,0xe8,0x31,0x19,0xff,0xff
.L14f62f:
	test r15, r15
	je .L14f662
	test r14, r14
	jne .L14f674
	lea rsi, [rip + aTooMuchImageDa]
	jmp .L14f659
.L14f642:
	mov rdi, rbx
	mov esi, eax
	.byte 0x67,0xe8,0xc3,0xdf,0xfe,0xff
	mov rsi, qword ptr [rbx + 264]
	test r14, r14
	jne .L14f68d
.L14f659:
	mov rdi, rbx
	.byte 0x67,0xe8,0xfe,0x18,0xff,0xff
.L14f662:
	add rsp, 1048
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14f674:
	lea rsi, [rip + aNotEnoughImage]
	mov rdi, rbx
	.byte 0x67,0xe8,0x1c,0x12,0xff,0xff
	ud2
.L14f686:
	lea rsi, [rip + aInsufficientMe]
.L14f68d:
	mov rdi, rbx
	.byte 0x67,0xe8,0x7a,0x16,0xff,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_read_IDAT_data, . - png_read_IDAT_data
.endif

// Advances to the next row or pass.
.ifndef FROM_C_png_read_finish_row
	.section .text.png_read_finish_row,"ax",@progbits
	.globl png_read_finish_row
	.type png_read_finish_row,@function
png_read_finish_row:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov eax, dword ptr [rdi + 428]
	inc eax
	mov dword ptr [rdi + 428], eax
	cmp eax, dword ptr [rdi + 408]
	jb .L14f81a
	cmp byte ptr [rdi + 508], 0
	mov rbx, rdi
	je .L14f79d
	mov dword ptr [rbx + 428], 0
	xor esi, esi
	mov rdx, qword ptr [rbx + 416]
	mov rdi, qword ptr [rbx + 440]
	inc rdx
	call qword ptr [rip + memset_ptr]
	movzx eax, byte ptr [rbx + 509]
	lea rdi, [rip + png_data_34996e1]
	lea r8, [rip + png_data_34996da]
	lea r9, [rip + png_data_34996d3]
	lea r10, [rip + png_data_34996cc]
	inc al
	.byte 0x0f,0x1f,0x40,0x00
.L14f720:
	mov r11d, eax
	cmp al, 6
	ja .L14f796
	movzx esi, r11b
	mov eax, dword ptr [rbx + 400]
	xor edx, edx
	movzx ecx, byte ptr [rsi + r8]
	movzx r14d, byte ptr [rsi + rdi]
	add eax, r14d
	not ecx
	add ecx, eax
	mov eax, ecx
	div r14d
	mov dword ptr [rbx + 424], eax
	test byte ptr [rbx + 204], 2
	jne .L14f78a
	movzx r15d, byte ptr [rsi + r9]
	mov eax, dword ptr [rbx + 404]
	movzx esi, byte ptr [rsi + r10]
	xor edx, edx
	add eax, r15d
	not esi
	add esi, eax
	mov eax, esi
	div r15d
	mov dword ptr [rbx + 408], eax
	lea eax, [r11 + 1]
	cmp esi, r15d
	jb .L14f720
	cmp ecx, r14d
	jb .L14f720
.L14f78a:
	mov byte ptr [rbx + 509], r11b
	jmp .L14f81a
.L14f796:
	mov byte ptr [rbx + 509], r11b
.L14f79d:
	test byte ptr [rbx + 200], 8
	jne .L14f7d7
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	call png_read_IDAT_data
	mov qword ptr [rbx + 240], 0
	mov eax, dword ptr [rbx + 200]
	test al, 8
	jne .L14f7d7
	or byte ptr [rbx + 196], 8
	or eax, 8
	mov dword ptr [rbx + 200], eax
.L14f7d7:
	cmp dword ptr [rbx + 208], 1229209940
	jne .L14f81a
	mov qword ptr [rbx + 216], 0
	mov dword ptr [rbx + 224], 0
	mov dword ptr [rbx + 208], 0
	mov rdi, rbx
	mov esi, dword ptr [rbx + 480]
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp png_crc_finish
.L14f81a:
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
	int3
	int3
	int3
	.size png_read_finish_row, . - png_read_finish_row
.endif

// Allocates row buffers and prepares reading.
.ifndef FROM_C_png_read_start_row
	.section .text.png_read_start_row,"ax",@progbits
	.globl png_read_start_row
	.type png_read_start_row,@function
png_read_start_row:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	.byte 0x67,0xe8,0x7d,0x66,0xff,0xff
	cmp byte ptr [rbx + 508], 0
	je .L14f8a1
	mov eax, dword ptr [rbx + 404]
	mov esi, dword ptr [rbx + 204]
	mov ecx, dword ptr [rbx + 400]
	lea r8, [rip + png_data_34996da]
	lea edx, [rax + 7]
	shr edx, 3
	test sil, 2
	cmovne edx, eax
	mov dword ptr [rbx + 408], edx
	lea rdx, [rip + png_data_34996e1]
	movzx eax, byte ptr [rbx + 509]
	movzx edi, byte ptr [rax + rdx]
	movzx eax, byte ptr [rax + r8]
	not eax
	add eax, ecx
	add eax, edi
	xor edx, edx
	div edi
	mov dword ptr [rbx + 424], eax
	jmp .L14f8bf
.L14f8a1:
	mov eax, dword ptr [rbx + 404]
	mov dword ptr [rbx + 408], eax
	mov esi, dword ptr [rbx + 204]
	mov ecx, dword ptr [rbx + 400]
	mov dword ptr [rbx + 424], ecx
.L14f8bf:
	movzx eax, byte ptr [rbx + 514]
	test sil, 4
	je .L14f8de
	cmp byte ptr [rbx + 512], 8
	movzx edx, al
	mov eax, 8
	cmovae eax, edx
.L14f8de:
	movzx eax, al
	test esi, 4096
	jne .L14f903
	test esi, 512
	je .L14f975
	and esi, 4294962687
	mov dword ptr [rbx + 204], esi
	jmp .L14f975
.L14f903:
	movzx edx, byte ptr [rbx + 511]
	test edx, edx
	je .L14f943
	cmp edx, 2
	je .L14f92e
	cmp edx, 3
	jne .L14f95e
	xor eax, eax
	cmp word ptr [rbx + 504], 0
	setne al
	lea eax, [8*rax + 24]
	jmp .L14f95e
.L14f92e:
	cmp word ptr [rbx + 504], 0
	je .L14f95e
	imul eax, eax, 87384
	shr eax, 16
	jmp .L14f95e
.L14f943:
	cmp eax, 9
	mov edx, 8
	cmovae edx, eax
	cmp word ptr [rbx + 504], 0
	setne al
	shlx eax, edx, eax
.L14f95e:
	test esi, 512
	je .L14f975
	cmp byte ptr [rbx + 512], 16
	setb dl
	shlx eax, eax, edx
.L14f975:
	mov edx, dword ptr [rbx + 204]
	test dx, dx
	jns .L14f9b5
	movzx esi, byte ptr [rbx + 511]
	lea edi, [rsi - 2]
	cmp edi, 2
	jae .L14f9a0
	xor esi, esi
	cmp eax, 33
	setae sil
	shl esi, 5
	add esi, 32
	jmp .L14f9b3
.L14f9a0:
	test esi, esi
	jne .L14f9b5
	xor esi, esi
	cmp eax, 9
	setae sil
	shl esi, 4
	add esi, 16
.L14f9b3:
	mov eax, esi
.L14f9b5:
	test edx, 16384
	je .L14f9fa
	cmp word ptr [rbx + 504], 0
	setne sil
	test dx, dx
	js .L14f9e9
	mov edi, edx
	shr edi, 12
	and dil, sil
	jne .L14f9e9
	movzx esi, byte ptr [rbx + 511]
	cmp sil, 4
	jne .L14fb59
.L14f9e9:
	xor esi, esi
	cmp eax, 17
	setae sil
	shl esi, 5
	add esi, 32
	mov eax, esi
.L14f9fa:
	test edx, 1048576
	je .L14fa1a
	movzx edx, byte ptr [rbx + 192]
	movzx esi, byte ptr [rbx + 193]
	imul esi, edx
	cmp esi, eax
	cmovbe esi, eax
	mov eax, esi
.L14fa1a:
	add ecx, 7
	mov byte ptr [rbx + 518], al
	mov byte ptr [rbx + 519], 0
	and ecx, -8
	cmp eax, 8
	jb .L14fa3d
	mov edx, eax
	shr edx, 3
	imul rcx, rdx
	jmp .L14fa47
.L14fa3d:
	mov edx, eax
	imul rcx, rdx
	shr rcx, 3
.L14fa47:
	add eax, 7
	shr eax, 3
	lea r14, [rax + rcx + 49]
	cmp r14, qword ptr [rbx + 1008]
	jbe .L14faef
	mov rsi, qword ptr [rbx + 920]
	lea r15, [rip + png_free]
	mov rdi, rbx
	call r15
	mov rsi, qword ptr [rbx + 1040]
	mov rdi, rbx
	call r15
	cmp byte ptr [rbx + 508], 0
	je .L14fa97
	mov rdi, rbx
	mov rsi, r14
	.byte 0x67,0xe8,0xeb,0x18,0xff,0xff
	jmp .L14faa3
.L14fa97:
	mov rdi, rbx
	mov rsi, r14
	.byte 0x67,0xe8,0x5d,0x19,0xff,0xff
.L14faa3:
	mov rdi, rbx
	mov rsi, r14
	mov qword ptr [rbx + 920], rax
	.byte 0x67,0xe8,0x4a,0x19,0xff,0xff
	mov qword ptr [rbx + 1040], rax
	add rax, 32
	mov rcx, qword ptr [rbx + 920]
	and rax, -16
	dec rax
	add rcx, 32
	and rcx, -16
	dec rcx
	mov qword ptr [rbx + 448], rcx
	mov qword ptr [rbx + 440], rax
	mov qword ptr [rbx + 1008], r14
.L14faef:
	mov rdx, qword ptr [rbx + 416]
	cmp rdx, -1
	je .L14fb87
	mov rdi, qword ptr [rbx + 440]
	inc rdx
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov rsi, qword ptr [rbx + 1016]
	test rsi, rsi
	je .L14fb36
	mov rdi, rbx
	lea rax, [rbx + 1016]
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rax], xmm0
	.byte 0x67,0xe8,0x1a,0x18,0xff,0xff
.L14fb36:
	mov rdi, rbx
	mov esi, 1229209940
	call png_inflate_claim
	test eax, eax
	jne .L14fb90
	or byte ptr [rbx + 200], 64
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L14fb59:
	cmp eax, 8
	ja .L14fb73
	xor eax, eax
	cmp sil, 6
	sete al
	lea eax, [8*rax + 24]
	jmp .L14f9fa
.L14fb73:
	xor eax, eax
	cmp sil, 6
	sete al
	shl eax, 4
	add eax, 48
	jmp .L14f9fa
.L14fb87:
	lea rsi, [rip + aRowHasTooManyB]
	jmp .L14fb97
.L14fb90:
	mov rsi, qword ptr [rbx + 264]
.L14fb97:
	mov rdi, rbx
	.byte 0x67,0xe8,0x00,0x0d,0xff,0xff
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
	.size png_read_start_row, . - png_read_start_row
.endif

// Runs zlib over a buffer for a chunk.
.ifndef FROM_C_png_inflate
	.section .text.png_inflate,"ax",@progbits
	.globl png_inflate
	.type png_inflate,@function
png_inflate:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1048
	mov rbx, rdi
	cmp dword ptr [rdi + 208], esi
	jne .L14fbff
	mov r15, qword ptr [r9]
	mov eax, dword ptr [rcx]
	mov r12, r8
	mov qword ptr [rbp - 48], r9
	mov qword ptr [rbp - 56], rcx
	mov qword ptr [rbx + 216], rdx
	test r8, r8
	je .L14fc18
	mov qword ptr [rbx + 240], r12
	mov dword ptr [rbx + 224], eax
	mov ecx, 4294967295
	jmp .L14fc31
.L14fbff:
	lea rax, [rip + aZstreamUnclaim]
	mov r14d, 4294967294
	mov qword ptr [rbx + 264], rax
	jmp .L14fd28
.L14fc18:
	lea rcx, [rbp - 1088]
	mov dword ptr [rbx + 224], eax
	mov qword ptr [rbx + 240], rcx
	mov ecx, 1024
.L14fc31:
	mov esi, ecx
	mov edi, r15d
	cmp r15, rsi
	cmovae edi, ecx
	xor esi, esi
	sub r15, rdi
	mov dword ptr [rbx + 248], edi
	sete cl
	cmp byte ptr [rbx + 520], 0
	je .L14fc67
	test eax, eax
	je .L14fc67
	cmp byte ptr [rdx], 0
	js .L14fd3d
	mov byte ptr [rbx + 520], 0
.L14fc67:
	lea r13, [rbx + 216]
	.byte 0x66,0x90
.L14fc70:
	mov sil, cl
	mov rdi, r13
	shl esi, 2
	.byte 0x67,0xe8,0xb1,0x42,0x00,0x00
	test eax, eax
	jne .L14fce7
	mov ecx, 4294967295
	test r12, r12
	jne .L14fca0
	lea rax, [rbp - 1088]
	mov ecx, 1024
	mov qword ptr [rbx + 240], rax
.L14fca0:
	mov edx, dword ptr [rbx + 248]
	mov eax, dword ptr [rbx + 224]
	add r15, rdx
	mov edx, ecx
	cmp r15, rdx
	mov edx, r15d
	cmovae edx, ecx
	xor esi, esi
	sub r15, rdx
	mov dword ptr [rbx + 248], edx
	sete cl
	cmp byte ptr [rbx + 520], 0
	je .L14fc70
	test eax, eax
	je .L14fc70
	mov rax, qword ptr [r13]
	cmp byte ptr [rax], 0
	js .L14fd3d
	mov byte ptr [rbx + 520], 0
	jmp .L14fc70
.L14fce7:
	mov r14d, eax
	test r12, r12
	jne .L14fcfa
.L14fcef:
	mov qword ptr [rbx + 240], 0
.L14fcfa:
	mov ecx, dword ptr [rbx + 248]
	mov eax, dword ptr [rbx + 224]
	add r15, rcx
	je .L14fd12
	mov rcx, qword ptr [rbp - 48]
	sub qword ptr [rcx], r15
.L14fd12:
	test eax, eax
	je .L14fd1c
	mov rcx, qword ptr [rbp - 56]
	sub dword ptr [rcx], eax
.L14fd1c:
	mov rdi, rbx
	mov esi, r14d
	.byte 0x67,0xe8,0xe8,0xd8,0xfe,0xff
.L14fd28:
	mov eax, r14d
	add rsp, 1048
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14fd3d:
	lea rax, [rip + aInvalidWindowS]
	mov r14d, 4294967293
	mov qword ptr [rbx + 264], rax
	test r12, r12
	jne .L14fcfa
	jmp .L14fcef
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_inflate, . - png_inflate
.endif

// Reverses the Sub filter.
.ifndef FROM_C_png_read_filter_row_sub
	.section .text.png_read_filter_row_sub,"ax",@progbits
	.globl png_read_filter_row_sub
	.type png_read_filter_row_sub,@function
png_read_filter_row_sub:
	movzx ecx, byte ptr [rdi + 19]
	mov rax, qword ptr [rdi + 8]
	add ecx, 7
	mov rdi, rax
	shr ecx, 3
	sub rdi, rcx
	jbe .L14fdb0
	lea rdx, [rsi + rcx]
	cmp rdi, 16
	jb .L14fd92
	lea r8, [rsi + rdi]
	cmp rdx, r8
	jae .L14fdb4
	lea r8, [rsi + rax]
	cmp r8, rsi
	jbe .L14fdb4
.L14fd92:
	mov r9, rdx
	mov r10, rcx
.L14fd98:
	neg rcx
	sub rax, r10
	.byte 0x66,0x90
.L14fda0:
	movzx edx, byte ptr [r9 + rcx]
	add byte ptr [r9], dl
	inc r9
	dec rax
	jne .L14fda0
.L14fdb0:
	vzeroupper
	ret
.L14fdb4:
	cmp rdi, 128
	jae .L14fdc5
	xor r8d, r8d
	jmp .L14fe49
.L14fdc5:
	mov r8, rdi
	lea r9, [rcx + rsi + 96]
	xor r10d, r10d
	and r8, -128
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14fde0:
	vmovdqu ymm0, ymmword ptr [rsi + r10]
	vmovdqu ymm1, ymmword ptr [rsi + r10 + 32]
	vmovdqu ymm2, ymmword ptr [rsi + r10 + 64]
	vmovdqu ymm3, ymmword ptr [rsi + r10 + 96]
	vpaddb ymm0, ymm0, ymmword ptr [r9 + r10 - 96]
	vpaddb ymm1, ymm1, ymmword ptr [r9 + r10 - 64]
	vpaddb ymm2, ymm2, ymmword ptr [r9 + r10 - 32]
	vpaddb ymm3, ymm3, ymmword ptr [r9 + r10]
	vmovdqu ymmword ptr [r9 + r10 - 96], ymm0
	vmovdqu ymmword ptr [r9 + r10 - 64], ymm1
	vmovdqu ymmword ptr [r9 + r10 - 32], ymm2
	vmovdqu ymmword ptr [r9 + r10], ymm3
	sub r10, -128
	cmp r8, r10
	jne .L14fde0
	cmp rdi, r8
	je .L14fdb0
	test dil, 112
	je .L14fe89
.L14fe49:
	mov r11, rdi
	and r11, -16
	lea r9, [rdx + r11]
	lea r10, [rcx + r11]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14fe60:
	vmovdqu xmm0, xmmword ptr [rsi + r8]
	vpaddb xmm0, xmm0, xmmword ptr [rdx + r8]
	vmovdqu xmmword ptr [rdx + r8], xmm0
	add r8, 16
	cmp r11, r8
	jne .L14fe60
	cmp rdi, r11
	jne .L14fd98
	jmp .L14fdb0
.L14fe89:
	mov r10, rcx
	add rdx, r8
	or r10, r8
	mov r9, rdx
	jmp .L14fd98
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_read_filter_row_sub, . - png_read_filter_row_sub
.endif

// Reverses the Up filter.
.ifndef FROM_C_png_read_filter_row_up
	.section .text.png_read_filter_row_up,"ax",@progbits
	.globl png_read_filter_row_up
	.type png_read_filter_row_up,@function
png_read_filter_row_up:
	mov rax, qword ptr [rdi + 8]
	test rax, rax
	je .L14fee0
	cmp rax, 16
	jb .L14fec1
	lea rcx, [rdx + rax]
	cmp rcx, rsi
	jbe .L14fee4
	lea rcx, [rsi + rax]
	cmp rcx, rdx
	jbe .L14fee4
.L14fec1:
	xor ecx, ecx
.L14fec3:
	mov rdi, rdx
	mov r8, rsi
.L14fec9:
	sub rax, rcx
	xor ecx, ecx
	.byte 0x66,0x90
.L14fed0:
	movzx edx, byte ptr [rdi + rcx]
	add byte ptr [r8 + rcx], dl
	inc rcx
	cmp rax, rcx
	jne .L14fed0
.L14fee0:
	vzeroupper
	ret
.L14fee4:
	cmp rax, 128
	jae .L14fef0
	xor ecx, ecx
	jmp .L14ff57
.L14fef0:
	mov rcx, rax
	xor edi, edi
	and rcx, -128
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L14ff00:
	vmovdqu ymm0, ymmword ptr [rdx + rdi]
	vmovdqu ymm1, ymmword ptr [rdx + rdi + 32]
	vmovdqu ymm2, ymmword ptr [rdx + rdi + 64]
	vmovdqu ymm3, ymmword ptr [rdx + rdi + 96]
	vpaddb ymm0, ymm0, ymmword ptr [rsi + rdi]
	vpaddb ymm1, ymm1, ymmword ptr [rsi + rdi + 32]
	vpaddb ymm2, ymm2, ymmword ptr [rsi + rdi + 64]
	vpaddb ymm3, ymm3, ymmword ptr [rsi + rdi + 96]
	vmovdqu ymmword ptr [rsi + rdi], ymm0
	vmovdqu ymmword ptr [rsi + rdi + 32], ymm1
	vmovdqu ymmword ptr [rsi + rdi + 64], ymm2
	vmovdqu ymmword ptr [rsi + rdi + 96], ymm3
	sub rdi, -128
	cmp rcx, rdi
	jne .L14ff00
	cmp rax, rcx
	je .L14fee0
	test al, 112
	je .L14ff99
.L14ff57:
	mov r9, rcx
	mov rcx, rax
	and rcx, -16
	lea rdi, [rdx + rcx]
	lea r8, [rsi + rcx]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L14ff70:
	vmovdqu xmm0, xmmword ptr [rdx + r9]
	vpaddb xmm0, xmm0, xmmword ptr [rsi + r9]
	vmovdqu xmmword ptr [rsi + r9], xmm0
	add r9, 16
	cmp rcx, r9
	jne .L14ff70
	cmp rax, rcx
	jne .L14fec9
	jmp .L14fee0
.L14ff99:
	add rsi, rcx
	add rdx, rcx
	jmp .L14fec3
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
	.size png_read_filter_row_up, . - png_read_filter_row_up
.endif

// Reverses the Average filter.
.ifndef FROM_C_png_read_filter_row_avg
	.section .text.png_read_filter_row_avg,"ax",@progbits
	.globl png_read_filter_row_avg
	.type png_read_filter_row_avg,@function
png_read_filter_row_avg:
	push rbp
	push r15
	push r14
	push rbx
	movzx r8d, byte ptr [rdi + 19]
	mov rax, qword ptr [rdi + 8]
	lea ecx, [r8 + 7]
	shr ecx, 3
	test r8d, r8d
	je .L150014
	cmp r8b, -7
	jb .L14ffeb
	lea rdi, [rdx + rcx]
	cmp rdi, rsi
	jbe .L150112
	lea rdi, [rsi + rcx]
	cmp rdi, rdx
	jbe .L150112
.L14ffeb:
	xor edi, edi
.L14ffed:
	mov r8, rcx
	sub r8, rdi
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L150000:
	movzx edi, byte ptr [rdx]
	inc rdx
	shr dil
	add byte ptr [rsi], dil
	inc rsi
	dec r8
	jne .L150000
.L150014:
	cmp rax, rcx
	je .L150058
	mov r9, rax
	mov rdi, rcx
	sub r9, rcx
	neg rdi
	cmp r9, 16
	jae .L150062
	xor r8d, r8d
.L15002e:
	mov r11, rsi
	mov rbx, rdx
.L150034:
	sub rax, r8
	add rdi, r11
	sub rax, rcx
	xor ecx, ecx
	nop
.L150040:
	movzx edx, byte ptr [rbx + rcx]
	movzx esi, byte ptr [rdi + rcx]
	add esi, edx
	shr esi
	add byte ptr [r11 + rcx], sil
	inc rcx
	cmp rax, rcx
	jne .L150040
.L150058:
	pop rbx
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L150062:
	lea ebx, [rcx + rcx]
	mov r14, rax
	lea r11, [rdx + r9]
	lea r8, [rsi + r9]
	lea r10, [rsi + rdi]
	sub r14, rbx
	add r14, rsi
	cmp rsi, r11
	setb bpl
	cmp rdx, r8
	setb r15b
	cmp rsi, r14
	setb r11b
	cmp r10, r8
	setb bl
	xor r8d, r8d
	test bpl, r15b
	jne .L15002e
	and r11b, bl
	jne .L15002e
	cmp r9, 32
	jae .L150144
	xor r8d, r8d
.L1500af:
	mov r14, r8
	mov r8, r9
	and r8, -16
	lea r11, [rsi + r8]
	lea rbx, [rdx + r8]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1500d0:
	vpmovzxbw ymm0, xmmword ptr [rdx + r14]
	vpmovzxbw ymm1, xmmword ptr [r10 + r14]
	vpaddw ymm0, ymm1, ymm0
	vpsrlw ymm0, ymm0, 1
	vextracti128 xmm1, ymm0, 1
	vpackuswb xmm0, xmm0, xmm1
	vpaddb xmm0, xmm0, xmmword ptr [rsi + r14]
	vmovdqu xmmword ptr [rsi + r14], xmm0
	add r14, 16
	cmp r8, r14
	jne .L1500d0
	cmp r9, r8
	jne .L150034
	jmp .L150058
.L150112:
	vmovdqu ymm0, ymmword ptr [rdx]
	mov edi, ecx
	and edi, -32
	add rdx, rdi
	vpsrlw ymm0, ymm0, 1
	vpand ymm0, ymm0, ymmword ptr [rip + png_block_aec900]
	vpaddb ymm0, ymm0, ymmword ptr [rsi]
	vmovdqu ymmword ptr [rsi], ymm0
	add rsi, rdi
	cmp rcx, rdi
	je .L150014
	jmp .L14ffed
.L150144:
	mov r8, r9
	xor r11d, r11d
	and r8, -32
	.byte 0x66,0x90
.L150150:
	vpmovzxbw ymm0, xmmword ptr [rdx + r11 + 16]
	vpmovzxbw ymm2, xmmword ptr [r10 + r11 + 16]
	vpmovzxbw ymm1, xmmword ptr [rdx + r11]
	vpmovzxbw ymm3, xmmword ptr [r10 + r11]
	vpaddw ymm0, ymm2, ymm0
	vpaddw ymm1, ymm3, ymm1
	vpsrlw ymm0, ymm0, 1
	vpsrlw ymm1, ymm1, 1
	vpackuswb ymm0, ymm1, ymm0
	vpermq ymm0, ymm0, 216
	vpaddb ymm0, ymm0, ymmword ptr [rsi + r11]
	vmovdqu ymmword ptr [rsi + r11], ymm0
	add r11, 32
	cmp r8, r11
	jne .L150150
	cmp r9, r8
	je .L150058
	test r9b, 16
	jne .L1500af
	add rdx, r8
	add rsi, r8
	jmp .L15002e
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_read_filter_row_avg, . - png_read_filter_row_avg
.endif

// Reverses the Paeth filter for one byte pixels.
.ifndef FROM_C_png_read_filter_row_paeth_1byte_pixel
	.section .text.png_read_filter_row_paeth_1byte_pixel,"ax",@progbits
	.globl png_read_filter_row_paeth_1byte_pixel
	.type png_read_filter_row_paeth_1byte_pixel,@function
png_read_filter_row_paeth_1byte_pixel:
	mov rax, qword ptr [rdi + 8]
	movzx ecx, byte ptr [rdx]
	movzx edi, byte ptr [rsi]
	add edi, ecx
	mov byte ptr [rsi], dil
	cmp rax, 2
	jl .L15023b
	push rbx
	add rax, rsi
	inc rsi
	inc rdx
	nop
.L1501e0:
	movzx r8d, byte ptr [rdx]
	movzx r9d, dil
	mov r10d, r9d
	sub r10d, ecx
	mov ebx, r10d
	mov edi, r8d
	sub edi, ecx
	mov r11d, edi
	neg r11d
	cmovs r11d, edi
	neg ebx
	cmovs ebx, r10d
	add r10d, edi
	mov edi, r10d
	neg edi
	cmovs edi, r10d
	cmp ebx, r11d
	cmovae ebx, r11d
	cmovb r9d, r8d
	cmp edi, ebx
	movzx edi, byte ptr [rsi]
	cmovb r9d, ecx
	inc rdx
	mov ecx, r8d
	add edi, r9d
	mov byte ptr [rsi], dil
	inc rsi
	cmp rsi, rax
	jb .L1501e0
	pop rbx
.L15023b:
	ret
	int3
	int3
	int3
	int3
	.size png_read_filter_row_paeth_1byte_pixel, . - png_read_filter_row_paeth_1byte_pixel
.endif

// Reverses the Paeth filter for wider pixels.
.ifndef FROM_C_png_read_filter_row_paeth_multibyte_pixel
	.section .text.png_read_filter_row_paeth_multibyte_pixel,"ax",@progbits
	.globl png_read_filter_row_paeth_multibyte_pixel
	.type png_read_filter_row_paeth_multibyte_pixel,@function
png_read_filter_row_paeth_multibyte_pixel:
	push rbp
	push r14
	push rbx
	movzx eax, byte ptr [rdi + 19]
	lea r9d, [rax + 7]
	shr r9d, 3
	test eax, eax
	je .L1502b3
	lea rax, [rsi + 1]
	lea rcx, [rsi + r9]
	cmp rcx, rax
	mov r10, rax
	cmova r10, rcx
	sub r10, rsi
	cmp r10, 128
	jb .L150294
	cmp rcx, rax
	cmova rax, rcx
	mov r8, rax
	sub r8, rsi
	add r8, rdx
	cmp r8, rsi
	jbe .L1504f4
	cmp rax, rdx
	jbe .L1504f4
.L150294:
	mov r8, rsi
	mov rax, rdx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L1502a0:
	movzx edx, byte ptr [rax]
	inc rax
	add byte ptr [r8], dl
	inc r8
	cmp r8, rcx
	jb .L1502a0
	jmp .L1502b9
.L1502b3:
	mov rax, rdx
	mov r8, rsi
.L1502b9:
	add rsi, qword ptr [rdi + 8]
	cmp r8, rsi
	jae .L15033c
	mov rcx, r9
	mov rdx, rsi
	neg rcx
	sub rdx, r8
	cmp rdx, 16
	jae .L150344
.L1502d4:
	mov r9, r8
	mov r10, rax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L1502e0:
	movzx edi, byte ptr [r10]
	movzx edx, byte ptr [r10 + rcx]
	movzx eax, byte ptr [r9 + rcx]
	inc r10
	mov r8d, edi
	mov r11d, eax
	sub r8d, edx
	sub r11d, edx
	mov ebx, r8d
	mov ebp, r11d
	neg ebx
	cmovs ebx, r8d
	neg ebp
	cmovs ebp, r11d
	add r11d, r8d
	movzx ebx, bl
	mov r8d, r11d
	movzx ebp, bpl
	neg r8d
	cmovs r8d, r11d
	cmp ebp, ebx
	cmovb ebx, ebp
	cmovb eax, edi
	cmp r8d, ebx
	cmovb eax, edx
	add byte ptr [r9], al
	inc r9
	cmp r9, rsi
	jb .L1502e0
.L15033c:
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	ret
.L150344:
	mov r10, rdx
	mov rbx, rsi
	lea rdi, [rax + rcx]
	lea r11, [r8 + rcx]
	sub r10, r9
	sub rbx, r9
	lea r9, [rax + rdx]
	add r10, rax
	cmp r8, r10
	setb bpl
	cmp rdi, rsi
	setb r14b
	cmp r8, rbx
	setb dil
	cmp r11, rsi
	setb r10b
	cmp r8, r9
	setb r9b
	cmp rax, rsi
	setb r11b
	test bpl, r14b
	jne .L1502d4
	and dil, r10b
	jne .L1502d4
	and r9b, r11b
	jne .L1502d4
	cmp rdx, 32
	jae .L15056c
	xor edi, edi
.L1503b0:
	mov r11, rdx
	vpcmpeqd ymm0, ymm0, ymm0
	and r11, -16
	lea r9, [r8 + r11]
	lea r10, [rax + r11]
	add rax, rdi
	add r8, rdi
	sub rdi, r11
	.byte 0x0f,0x1f,0x40,0x00
.L1503d0:
	vpbroadcastq xmm2, qword ptr [rax + rcx + 8]
	vpbroadcastq xmm6, qword ptr [r8 + rcx + 8]
	vpbroadcastq xmm9, qword ptr [rax + 8]
	vmovdqu xmm1, xmmword ptr [rax + rcx]
	vmovdqu xmm7, xmmword ptr [rax]
	add rax, 16
	vpmovzxbd ymm4, xmm2
	vmovdqu xmm2, xmmword ptr [r8 + rcx]
	vpmovzxbd ymm9, xmm9
	vpmovzxbd ymm3, xmm1
	vpmovzxbd ymm8, xmm7
	vpmovzxbd ymm6, xmm6
	vpsubd ymm9, ymm9, ymm4
	vpsubd ymm4, ymm6, ymm4
	vpsubd ymm8, ymm8, ymm3
	vpmaxub xmm6, xmm7, xmm1
	vpaddd ymm4, ymm9, ymm4
	vpabsd ymm4, ymm4
	vpmovzxbd ymm5, xmm2
	vpmaxub xmm9, xmm2, xmm1
	vpsubd ymm3, ymm5, ymm3
	vpminub xmm5, xmm7, xmm1
	vpaddd ymm3, ymm8, ymm3
	vpminub xmm8, xmm2, xmm1
	vpsubb xmm5, xmm6, xmm5
	vpsubb xmm8, xmm9, xmm8
	vpshufd xmm6, xmm5, 238
	vpmovzxbd ymm5, xmm5
	vpabsd ymm3, ymm3
	vpshufd xmm9, xmm8, 238
	vpmovzxbd ymm8, xmm8
	vpmovzxbd ymm6, xmm6
	vpmovzxbd ymm9, xmm9
	vpcmpgtd ymm10, ymm5, ymm8
	vpminud ymm5, ymm8, ymm5
	vpcmpgtd ymm11, ymm6, ymm9
	vpminud ymm6, ymm9, ymm6
	vpmaxud ymm5, ymm3, ymm5
	vpmaxud ymm6, ymm4, ymm6
	vpcmpeqd ymm3, ymm3, ymm5
	vpackssdw ymm10, ymm10, ymm11
	vpcmpeqd ymm4, ymm4, ymm6
	vextracti128 xmm11, ymm10, 1
	vpackssdw ymm3, ymm3, ymm4
	vpacksswb xmm10, xmm10, xmm11
	vpxor ymm3, ymm3, ymm0
	vpshufd xmm10, xmm10, 216
	vextracti128 xmm4, ymm3, 1
	vpblendvb xmm2, xmm2, xmm7, xmm10
	vpacksswb xmm3, xmm3, xmm4
	vpshufd xmm3, xmm3, 216
	vpblendvb xmm1, xmm2, xmm1, xmm3
	vpaddb xmm1, xmm1, xmmword ptr [r8]
	vmovdqu xmmword ptr [r8], xmm1
	add r8, 16
	add rdi, 16
	jne .L1503d0
	cmp rdx, r11
	jne .L1502e0
	jmp .L15033c
.L1504f4:
	mov r11, r10
	xor ebx, ebx
	and r11, -128
	lea r8, [rsi + r11]
	lea rax, [rdx + r11]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L150510:
	vmovdqu ymm0, ymmword ptr [rdx + rbx]
	vmovdqu ymm1, ymmword ptr [rdx + rbx + 32]
	vmovdqu ymm2, ymmword ptr [rdx + rbx + 64]
	vmovdqu ymm3, ymmword ptr [rdx + rbx + 96]
	vpaddb ymm0, ymm0, ymmword ptr [rsi + rbx]
	vpaddb ymm1, ymm1, ymmword ptr [rsi + rbx + 32]
	vpaddb ymm2, ymm2, ymmword ptr [rsi + rbx + 64]
	vpaddb ymm3, ymm3, ymmword ptr [rsi + rbx + 96]
	vmovdqu ymmword ptr [rsi + rbx], ymm0
	vmovdqu ymmword ptr [rsi + rbx + 32], ymm1
	vmovdqu ymmword ptr [rsi + rbx + 64], ymm2
	vmovdqu ymmword ptr [rsi + rbx + 96], ymm3
	sub rbx, -128
	cmp r11, rbx
	jne .L150510
	cmp r10, r11
	jne .L1502a0
	jmp .L1502b9
.L15056c:
	mov rdi, rdx
	mov r10, r8
	mov r11, rax
	and rdi, -32
	mov r9, rdi
	.byte 0x0f,0x1f,0x40,0x00
.L150580:
	vmovdqu ymm2, ymmword ptr [r11 + rcx]
	vmovdqu ymm4, ymmword ptr [r10 + rcx]
	vmovdqu ymm5, ymmword ptr [r11]
	vpbroadcastq xmm1, qword ptr [r11 + rcx + 24]
	vpbroadcastq xmm3, qword ptr [r11 + rcx + 8]
	vpminub ymm6, ymm5, ymm2
	vpmaxub ymm7, ymm5, ymm2
	vpminub ymm10, ymm4, ymm2
	vpmaxub ymm11, ymm4, ymm2
	vpmovzxbd ymm0, xmm1
	vpmovzxbd ymm3, xmm3
	vpmovzxbd ymm1, qword ptr [r11 + rcx + 16]
	vpsubb ymm8, ymm7, ymm6
	vpsubb ymm12, ymm11, ymm10
	vextracti128 xmm9, ymm8, 1
	vextracti128 xmm13, ymm12, 1
	vpshufd xmm6, xmm8, 238
	vpshufd xmm10, xmm12, 238
	vpmovzxbd ymm7, xmm8
	vpmovzxbd ymm11, xmm12
	vpshufd xmm8, xmm9, 238
	vpshufd xmm12, xmm13, 238
	vpmovzxbd ymm9, xmm9
	vpmovzxbd ymm13, xmm13
	vpmovzxbd ymm6, xmm6
	vpmovzxbd ymm10, xmm10
	vpmovzxbd ymm8, xmm8
	vpmovzxbd ymm12, xmm12
	vmovdqu ymmword ptr [rsp - 32], ymm0
	vpcmpgtd ymm14, ymm9, ymm13
	vpcmpgtd ymm0, ymm6, ymm10
	vpminud ymm6, ymm10, ymm6
	vpminud ymm9, ymm13, ymm9
	vpcmpgtd ymm15, ymm8, ymm12
	vpminud ymm8, ymm12, ymm8
	vpackssdw ymm14, ymm14, ymm15
	vpcmpgtd ymm15, ymm7, ymm11
	vpminud ymm7, ymm11, ymm7
	vpackssdw ymm0, ymm15, ymm0
	vpermq ymm14, ymm14, 216
	vpbroadcastq xmm15, qword ptr [r10 + rcx + 8]
	vpermq ymm0, ymm0, 216
	vpacksswb ymm0, ymm0, ymm14
	vpmovzxbd ymm14, qword ptr [r11 + rcx]
	vpermq ymm0, ymm0, 216
	vpblendvb ymm4, ymm4, ymm5, ymm0
	vpbroadcastq xmm0, qword ptr [r11 + 8]
	vpmovzxbd ymm5, qword ptr [r10 + rcx]
	vpmovzxbd ymm15, xmm15
	vpmovzxbd ymm0, xmm0
	vpsubd ymm5, ymm5, ymm14
	vpsubd ymm0, ymm0, ymm3
	vpsubd ymm3, ymm15, ymm3
	vmovdqu ymm15, ymmword ptr [rsp - 32]
	vpaddd ymm3, ymm0, ymm3
	vpmovzxbd ymm0, qword ptr [r11]
	vpabsd ymm3, ymm3
	vpmaxud ymm6, ymm3, ymm6
	vpcmpeqd ymm3, ymm3, ymm6
	vpsubd ymm0, ymm0, ymm14
	vpbroadcastq xmm14, qword ptr [r10 + rcx + 24]
	vpaddd ymm0, ymm0, ymm5
	vpbroadcastq xmm5, qword ptr [r11 + 24]
	vpabsd ymm0, ymm0
	vpmaxud ymm7, ymm0, ymm7
	vpcmpeqd ymm0, ymm0, ymm7
	vpackssdw ymm0, ymm0, ymm3
	vpcmpeqd ymm3, ymm3, ymm3
	vpermq ymm0, ymm0, 216
	vpmovzxbd ymm14, xmm14
	vpxor ymm0, ymm0, ymm3
	vpmovzxbd ymm5, xmm5
	vpsubd ymm14, ymm14, ymm15
	vpsubd ymm5, ymm5, ymm15
	vpmovzxbd ymm15, qword ptr [r10 + rcx + 16]
	vpaddd ymm5, ymm14, ymm5
	vpmovzxbd ymm14, qword ptr [r11 + 16]
	add r11, 32
	vpabsd ymm5, ymm5
	vpmaxud ymm8, ymm5, ymm8
	vpcmpeqd ymm5, ymm8, ymm5
	vpsubd ymm14, ymm14, ymm1
	vpsubd ymm1, ymm15, ymm1
	vpaddd ymm1, ymm14, ymm1
	vpabsd ymm1, ymm1
	vpmaxud ymm9, ymm1, ymm9
	vpcmpeqd ymm1, ymm9, ymm1
	vpackssdw ymm1, ymm1, ymm5
	vpermq ymm1, ymm1, 216
	vpxor ymm1, ymm1, ymm3
	vpacksswb ymm0, ymm0, ymm1
	vpermq ymm0, ymm0, 216
	vpblendvb ymm0, ymm4, ymm2, ymm0
	vpaddb ymm0, ymm0, ymmword ptr [r10]
	vmovdqu ymmword ptr [r10], ymm0
	add r10, 32
	add r9, -32
	jne .L150580
	cmp rdx, rdi
	je .L15033c
	test dl, 16
	jne .L1503b0
	add rax, rdi
	add r8, rdi
	jmp .L1502d4
	.size png_read_filter_row_paeth_multibyte_pixel, . - png_read_filter_row_paeth_multibyte_pixel
.endif

// Stores the background colour.
.ifndef FROM_C_png_set_bKGD
	.section .text.png_set_bKGD,"ax",@progbits
	.globl png_set_bKGD
	.type png_set_bKGD,@function
png_set_bKGD:
	test rdi, rdi
	je .L1507b8
	test rsi, rsi
	je .L1507b8
	test rdx, rdx
	je .L1507b8
	movzx eax, word ptr [rdx + 8]
	mov word ptr [rsi + 210], ax
	mov rax, qword ptr [rdx]
	mov qword ptr [rsi + 202], rax
	or byte ptr [rsi + 8], 32
.L1507b8:
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_set_bKGD, . - png_set_bKGD
.endif

// Stores a copy of Exif data.
.ifndef FROM_C_png_set_eXIf_1
	.section .text.png_set_eXIf_1,"ax",@progbits
	.globl png_set_eXIf_1
	.type png_set_eXIf_1,@function
png_set_eXIf_1:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rdi, rdi
	je .L150841
	test rsi, rsi
	je .L150841
	test byte ptr [rdi + 197], 64
	jne .L150841
	mov r14d, edx
	mov r13, rsi
	mov r15, rcx
	mov r12d, edx
	mov rbx, rdi
	mov rsi, r14
	.byte 0x67,0xe8,0xe7,0x0d,0xff,0xff
	test rax, rax
	je .L150850
	mov rdx, r14
	mov rdi, rax
	mov rsi, r15
	mov r14, rax
	call qword ptr [rip + memcpy_ptr]
	mov rdi, rbx
	mov rsi, r13
	mov edx, 32768
	xor ecx, ecx
	mov rbx, r13
	.byte 0x67,0xe8,0x0a,0xc8,0xfe,0xff
	mov dword ptr [r13 + 236], r12d
	mov qword ptr [r13 + 240], r14
	or byte ptr [r13 + 301], -128
	or byte ptr [r13 + 10], 1
.L150841:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L150850:
	lea rsi, [rip + aInsufficientMe_2]
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_warning
	nop
	int3
	int3
	.size png_set_eXIf_1, . - png_set_eXIf_1
.endif

// Stores the histogram.
.ifndef FROM_C_png_set_hIST
	.section .text.png_set_hIST,"ax",@progbits
	.globl png_set_hIST
	.type png_set_hIST,@function
png_set_hIST:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	test rdi, rdi
	je .L1508fb
	test rsi, rsi
	je .L1508fb
	mov eax, 4294967039
	add eax, dword ptr [rsi + 32]
	movzx eax, ax
	cmp eax, 65279
	ja .L1508a0
	lea rsi, [rip + aInvalidPalette]
	jmp .L15090e
.L1508a0:
	mov r14, rdx
	mov edx, 8
	xor ecx, ecx
	mov r12, rdi
	mov rbx, rsi
	.byte 0x67,0xe8,0x7a,0xc7,0xfe,0xff
	mov esi, 512
	mov rdi, r12
	mov r15, r12
	.byte 0x67,0xe8,0x19,0x0d,0xff,0xff
	mov qword ptr [rbx + 256], rax
	test rax, rax
	je .L150904
	movzx edx, word ptr [rbx + 32]
	mov rcx, rbx
	test rdx, rdx
	je .L1508f0
	add edx, edx
	mov rdi, rax
	mov rsi, r14
	call qword ptr [rip + memcpy_ptr]
	mov rcx, rbx
.L1508f0:
	or byte ptr [rcx + 300], 8
	or byte ptr [rcx + 8], 64
.L1508fb:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L150904:
	lea rsi, [rip + aInsufficientMe_3]
	mov rdi, r15
.L15090e:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp png_warning
	nop
	int3
	int3
	int3
	int3
	.size png_set_hIST, . - png_set_hIST
.endif

// Stores the image header values.
.ifndef FROM_C_png_set_IHDR
	.section .text.png_set_IHDR,"ax",@progbits
	.globl png_set_IHDR
	.type png_set_IHDR,@function
png_set_IHDR:
	test rdi, rdi
	je .L1509e5
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	test rsi, rsi
	je .L1509e1
	mov r14d, edx
	mov edx, dword ptr [rbp + 32]
	mov esi, dword ptr [rbp + 24]
	mov r10d, dword ptr [rbp + 16]
	movzx eax, r8b
	mov dword ptr [rbx], r14d
	mov dword ptr [rbx + 4], ecx
	mov byte ptr [rbx + 36], r8b
	mov byte ptr [rbx + 37], r9b
	movzx r8d, r9b
	mov byte ptr [rbx + 38], sil
	mov byte ptr [rbx + 39], dl
	movzx r11d, dl
	mov edx, ecx
	mov byte ptr [rbx + 40], r10b
	movzx r9d, r10b
	movzx r10d, sil
	mov esi, r14d
	mov ecx, eax
	push r11
	push r10
	.byte 0x67,0xe8,0xb9,0xe3,0xfe,0xff
	add rsp, 16
	movzx edx, byte ptr [rbx + 37]
	cmp dl, 3
	jne .L15099c
	mov byte ptr [rbx + 41], 1
	mov cl, 1
	jmp .L1509b2
.L15099c:
	mov eax, edx
	and al, 2
	lea ecx, [rax + 1]
	mov byte ptr [rbx + 41], cl
	test dl, 4
	je .L1509b2
	add al, 2
	mov ecx, eax
	mov byte ptr [rbx + 41], al
.L1509b2:
	movzx eax, byte ptr [rbx + 36]
	mul cl
	mov ecx, r14d
	mov byte ptr [rbx + 42], al
	cmp al, 8
	jb .L1509ce
	shr al, 3
	movzx eax, al
	imul rax, rcx
	jmp .L1509dd
.L1509ce:
	movzx eax, al
	imul rax, rcx
	add rax, 7
	shr rax, 3
.L1509dd:
	mov qword ptr [rbx + 16], rax
.L1509e1:
	pop rbx
	pop r14
	pop rbp
.L1509e5:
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
	.size png_set_IHDR, . - png_set_IHDR
.endif

// Stores the image offset.
.ifndef FROM_C_png_set_oFFs
	.section .text.png_set_oFFs,"ax",@progbits
	.globl png_set_oFFs
	.type png_set_oFFs,@function
png_set_oFFs:
	test rdi, rdi
	je .L150a11
	test rsi, rsi
	je .L150a11
	mov dword ptr [rsi + 212], edx
	mov dword ptr [rsi + 216], ecx
	mov byte ptr [rsi + 220], r8b
	or byte ptr [rsi + 9], 1
.L150a11:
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
	.size png_set_oFFs, . - png_set_oFFs
.endif

// Stores the calibration data.
.ifndef FROM_C_png_set_pCAL
	.section .text.png_set_pCAL,"ax",@progbits
	.globl png_set_pCAL
	.type png_set_pCAL,@function
png_set_pCAL:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	test rdi, rdi
	je .L150a5e
	test rsi, rsi
	je .L150a5e
	test rdx, rdx
	je .L150a5e
	mov r14, qword ptr [rbp + 24]
	test r14, r14
	je .L150a5e
	mov r12, qword ptr [rbp + 32]
	mov r15d, dword ptr [rbp + 16]
	mov rbx, rdi
	test r15d, r15d
	jle .L150a6d
	test r12, r12
	jne .L150a6d
.L150a5e:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L150a6d:
	mov rdi, rdx
	mov dword ptr [rbp - 56], ecx
	mov dword ptr [rbp - 60], r8d
	mov qword ptr [rbp - 48], rsi
	mov qword ptr [rbp - 88], rdx
	mov r13d, r9d
	call qword ptr [rip + strlen_ptr]
	cmp r13d, 4
	jb .L150a9a
	lea rsi, [rip + aInvalidPcalEqu]
	jmp .L150c7f
.L150a9a:
	cmp r15d, 255
	jbe .L150aaf
	lea rsi, [rip + aInvalidPcalPar]
	jmp .L150c7f
.L150aaf:
	mov qword ptr [rbp - 80], rax
	mov dword ptr [rbp - 52], r13d
	mov ecx, r13d
	mov qword ptr [rbp - 72], r15
	test r15d, r15d
	je .L150b09
	mov eax, dword ptr [rbp - 72]
	xor r13d, r13d
	mov qword ptr [rbp - 96], rax
	nop dword ptr [rax]
.L150ad0:
	mov r15, r12
	mov r12, qword ptr [r12 + 8*r13]
	test r12, r12
	je .L150c6f
	mov rdi, r12
	call qword ptr [rip + strlen_ptr]
	mov rdi, r12
	mov rsi, rax
	.byte 0x67,0xe8,0xcb,0xe5,0xfe,0xff
	test eax, eax
	je .L150c6f
	inc r13
	mov r12, r15
	cmp qword ptr [rbp - 96], r13
	jne .L150ad0
.L150b09:
	mov r15, qword ptr [rbp - 80]
	mov rdi, rbx
	inc r15
	mov rsi, r15
	.byte 0x67,0xe8,0xc4,0x0a,0xff,0xff
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [rcx + 264], rax
	test rax, rax
	je .L150c78
	mov rsi, qword ptr [rbp - 88]
	mov rdi, rax
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 56]
	mov r13, qword ptr [rbp - 72]
	mov rdi, r14
	or byte ptr [rax + 300], -128
	mov dword ptr [rdx + 272], ecx
	mov rax, qword ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 60]
	mov dword ptr [rax + 276], ecx
	mov rax, qword ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 52]
	mov byte ptr [rax + 296], cl
	mov rcx, qword ptr [rbp - 48]
	mov byte ptr [rcx + 297], r13b
	call qword ptr [rip + strlen_ptr]
	mov r15, rax
	mov rdi, rbx
	inc r15
	mov rsi, r15
	.byte 0x67,0xe8,0x44,0x0a,0xff,0xff
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [rcx + 280], rax
	test rax, rax
	je .L150c9b
	mov rdi, rax
	mov rsi, r14
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	lea r14d, [8*r13 + 8]
	mov rdi, rbx
	mov rsi, r14
	.byte 0x67,0xe8,0x0d,0x0a,0xff,0xff
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [rcx + 288], rax
	test rax, rax
	je .L150ca4
	mov rdi, rax
	xor esi, esi
	mov rdx, r14
	call qword ptr [rip + memset_ptr]
	test r13d, r13d
	je .L150c62
	mov rax, r13
	mov r15d, 1
	mov r13, r12
	cmp eax, 2
	cmovge r15d, eax
	xor r12d, r12d
.L150c10:
	mov rdi, qword ptr [r13 + 8*r12]
	call qword ptr [rip + strlen_ptr]
	mov r14, rax
	mov rdi, rbx
	inc r14
	mov rsi, r14
	.byte 0x67,0xe8,0xb3,0x09,0xff,0xff
	mov rcx, qword ptr [rbp - 48]
	mov rdx, qword ptr [rcx + 288]
	mov qword ptr [rdx + 8*r12], rax
	mov rax, qword ptr [rcx + 288]
	mov rdi, qword ptr [rax + 8*r12]
	test rdi, rdi
	je .L150cad
	mov rsi, qword ptr [r13 + 8*r12]
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	inc r12
	cmp r15, r12
	jne .L150c10
.L150c62:
	mov rax, qword ptr [rbp - 48]
	or byte ptr [rax + 9], 4
	jmp .L150a5e
.L150c6f:
	lea rsi, [rip + aInvalidFormatF]
	jmp .L150c7f
.L150c78:
	lea rsi, [rip + aInsufficientMe_4]
.L150c7f:
	mov rdi, rbx
	mov edx, 1
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_report
	nop
.L150c9b:
	lea rsi, [rip + aInsufficientMe_5]
	jmp .L150cb4
.L150ca4:
	lea rsi, [rip + aInsufficientMe_6]
	jmp .L150cb4
.L150cad:
	lea rsi, [rip + aInsufficientMe_7]
.L150cb4:
	mov rdi, rbx
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_warning
	nop
	int3
	int3
	int3
	int3
	int3
	.size png_set_pCAL, . - png_set_pCAL
.endif

// Stores the physical scale strings.
.ifndef FROM_C_png_set_sCAL_s
	.section .text.png_set_sCAL_s,"ax",@progbits
	.globl png_set_sCAL_s
	.type png_set_sCAL_s,@function
png_set_sCAL_s:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	test rdi, rdi
	je .L150dfe
	mov r14, rsi
	test rsi, rsi
	je .L150dfe
	lea eax, [rdx - 3]
	mov qword ptr [rbp - 48], rdi
	cmp eax, -3
	jbe .L150e58
	mov r12, rcx
	mov qword ptr [rbp - 64], rdx
	test rcx, rcx
	je .L150e46
	mov rdi, r12
	mov r15, r8
	call qword ptr [rip + strlen_ptr]
	test rax, rax
	je .L150e46
	cmp byte ptr [r12], 45
	je .L150e46
	mov rdi, r12
	mov rsi, rax
	mov r13, rax
	.byte 0x67,0xe8,0x7b,0xe3,0xfe,0xff
	test eax, eax
	je .L150e46
	test r15, r15
	je .L150e4f
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	test rax, rax
	je .L150e4f
	cmp byte ptr [r15], 45
	je .L150e4f
	mov rdi, r15
	mov rsi, rax
	mov rbx, rax
	.byte 0x67,0xe8,0x3f,0xe3,0xfe,0xff
	test eax, eax
	je .L150e4f
	mov qword ptr [rbp - 56], r15
	inc r13
	mov r15, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 64]
	mov rsi, r13
	mov rdi, r15
	mov byte ptr [r14 + 332], al
	.byte 0x67,0xe8,0x35,0x08,0xff,0xff
	mov qword ptr [r14 + 336], rax
	test rax, rax
	je .L150e28
	mov rdi, rax
	mov rsi, r12
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	inc rbx
	mov rdi, r15
	mov rsi, rbx
	.byte 0x67,0xe8,0x0b,0x08,0xff,0xff
	mov qword ptr [r14 + 344], rax
	test rax, rax
	je .L150e0d
	mov rsi, qword ptr [rbp - 56]
	mov rdi, rax
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	or byte ptr [r14 + 301], 1
	or byte ptr [r14 + 9], 64
.L150dfe:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L150e0d:
	mov rsi, qword ptr [r14 + 336]
	mov rdi, r15
	.byte 0x67,0xe8,0x33,0x05,0xff,0xff
	mov qword ptr [r14 + 336], 0
.L150e28:
	lea rsi, [rip + aMemoryAllocati]
	mov rdi, r15
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_warning
	nop
.L150e46:
	lea rsi, [rip + aInvalidScalWid]
	jmp .L150e5f
.L150e4f:
	lea rsi, [rip + aInvalidScalHei]
	jmp .L150e5f
.L150e58:
	lea rsi, [rip + aInvalidScalUni]
.L150e5f:
	mov rdi, qword ptr [rbp - 48]
	.byte 0x67,0xe8,0x37,0xfa,0xfe,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	.size png_set_sCAL_s, . - png_set_sCAL_s
.endif

// Stores the pixel density.
.ifndef FROM_C_png_set_pHYs
	.section .text.png_set_pHYs,"ax",@progbits
	.globl png_set_pHYs
	.type png_set_pHYs,@function
png_set_pHYs:
	test rdi, rdi
	je .L150e91
	test rsi, rsi
	je .L150e91
	mov dword ptr [rsi + 224], edx
	mov dword ptr [rsi + 228], ecx
	mov byte ptr [rsi + 232], r8b
	or byte ptr [rsi + 8], -128
.L150e91:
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
	.size png_set_pHYs, . - png_set_pHYs
.endif

// Stores the palette.
.ifndef FROM_C_png_set_PLTE
	.section .text.png_set_PLTE,"ax",@progbits
	.globl png_set_PLTE
	.type png_set_PLTE,@function
png_set_PLTE:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rdi, rdi
	je .L150f93
	test rsi, rsi
	je .L150f93
	cmp byte ptr [rsi + 37], 3
	mov r14d, ecx
	mov rbx, rdi
	jne .L150ef0
	test r14d, r14d
	js .L150ee4
	movzx eax, byte ptr [rsi + 36]
	mov ecx, 1
	shlx eax, ecx, eax
	cmp eax, r14d
	jge .L150f17
.L150ee4:
	lea rsi, [rip + aInvalidPalette_0]
	jmp .L150fa9
.L150ef0:
	cmp r14d, 256
	jbe .L150f17
	lea rsi, [rip + aInvalidPalette_0]
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_warning
	nop
.L150f17:
	mov r15, rdx
	test rdx, rdx
	jne .L150f24
	test r14d, r14d
	jne .L150fa2
.L150f24:
	test r14d, r14d
	jne .L150f32
	test byte ptr [rbx + 888], 1
	je .L150fa2
.L150f32:
	mov rdi, rbx
	mov edx, 4096
	xor ecx, ecx
	mov r13, rsi
	.byte 0x67,0xe8,0xeb,0xc0,0xfe,0xff
	mov esi, 768
	mov rdi, rbx
	.byte 0x67,0xe8,0x2d,0x04,0xff,0xff
	mov r12, rax
	mov qword ptr [rbx + 488], rax
	test r14d, r14d
	je .L150f75
	mov eax, r14d
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rax + 2*rax]
	call qword ptr [rip + memcpy_ptr]
.L150f75:
	mov qword ptr [r13 + 24], r12
	mov word ptr [r13 + 32], r14w
	or byte ptr [r13 + 301], 16
	or byte ptr [r13 + 8], 8
	mov word ptr [rbx + 496], r14w
.L150f93:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L150fa2:
	lea rsi, [rip + aInvalidPalette_1]
.L150fa9:
	mov rdi, rbx
	.byte 0x67,0xe8,0xee,0xf8,0xfe,0xff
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
	.size png_set_PLTE, . - png_set_PLTE
.endif

// Stores the significant bits.
.ifndef FROM_C_png_set_sBIT
	.section .text.png_set_sBIT,"ax",@progbits
	.globl png_set_sBIT
	.type png_set_sBIT,@function
png_set_sBIT:
	test rdi, rdi
	je .L150fe5
	test rsi, rsi
	je .L150fe5
	test rdx, rdx
	je .L150fe5
	movzx eax, byte ptr [rdx + 4]
	mov byte ptr [rsi + 180], al
	mov eax, dword ptr [rdx]
	mov dword ptr [rsi + 176], eax
	or byte ptr [rsi + 8], 2
.L150fe5:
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
	.size png_set_sBIT, . - png_set_sBIT
.endif

// Appends text entries.
.ifndef FROM_C_png_set_text_2
	.section .text.png_set_text_2,"ax",@progbits
	.globl png_set_text_2
	.type png_set_text_2,@function
png_set_text_2:
	xor eax, eax
	test rdx, rdx
	je .L15132c
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r13, rdi
	test rdi, rdi
	je .L15131e
	mov r15, rsi
	test rsi, rsi
	je .L15131e
	mov ebx, ecx
	test ecx, ecx
	jle .L15131e
	mov r14, rdx
	mov edx, dword ptr [r15 + 148]
	mov eax, dword ptr [r15 + 152]
	mov qword ptr [rbp - 64], r15
	sub eax, edx
	cmp eax, ebx
	jge .L1510d0
	mov eax, edx
	xor eax, 2147483647
	cmp eax, ebx
	jb .L1512f7
	mov rsi, qword ptr [rbp - 64]
	lea eax, [rdx + rbx]
	mov r12d, 2147483647
	mov r8d, 56
	mov rdi, r13
	mov ecx, eax
	and ecx, -8
	add ecx, 8
	cmp eax, 2147483639
	mov rsi, qword ptr [rsi + 160]
	cmovl r12d, ecx
	mov ecx, r12d
	sub ecx, edx
	.byte 0x67,0xe8,0x5b,0x04,0xff,0xff
	test rax, rax
	je .L1512f7
	mov r15, qword ptr [rbp - 64]
	mov rdi, r13
	mov qword ptr [rbp - 48], rax
	mov rsi, qword ptr [r15 + 160]
	.byte 0x67,0xe8,0x9a,0x02,0xff,0xff
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [r15 + 160], rax
	or byte ptr [r15 + 301], 64
	mov dword ptr [r15 + 152], r12d
.L1510d0:
	mov ebx, ebx
	add r14, 48
	mov qword ptr [rbp - 72], r13
	jmp .L151102
	.byte 0x0f,0x1f,0x40,0x00
.L1510e0:
	mov rdi, r13
	lea rsi, [rip + aTextCompressio]
	mov edx, 1
	.byte 0x67,0xe8,0xbb,0xfe,0xfe,0xff
.L1510f5:
	add r14, 56
	dec rbx
	je .L1512f3
.L151102:
	mov rdi, qword ptr [r14 - 40]
	test rdi, rdi
	je .L1510f5
	mov r12d, dword ptr [r14 - 48]
	lea eax, [r12 - 3]
	cmp eax, -5
	jbe .L1510e0
	mov rax, qword ptr [r15 + 160]
	movsxd r13, dword ptr [r15 + 148]
	mov r15, qword ptr [rip + strlen_ptr]
	mov qword ptr [rbp - 48], rax
	call r15
	mov qword ptr [rbp - 112], rax
	test r12d, r12d
	jle .L15114c
	mov rdi, qword ptr [r14 - 8]
	test rdi, rdi
	je .L151156
	call r15
	jmp .L151158
.L15114c:
	xor eax, eax
	xor ecx, ecx
	mov qword ptr [rbp - 56], rax
	jmp .L15116e
.L151156:
	xor eax, eax
.L151158:
	mov rdi, qword ptr [r14]
	mov qword ptr [rbp - 56], rax
	test rdi, rdi
	je .L15116c
	call r15
	mov rcx, rax
	jmp .L15116e
.L15116c:
	xor ecx, ecx
.L15116e:
	mov rdi, qword ptr [r14 - 32]
	test rdi, rdi
	je .L151192
	cmp byte ptr [rdi], 0
	je .L151192
	mov rax, r15
	mov r15, r13
	mov r13, rcx
	call rax
	mov rcx, r13
	mov r13, r15
	mov rdx, rax
	jmp .L1511a1
.L151192:
	xor eax, eax
	test r12d, r12d
	setg al
	xor edx, edx
	lea r12d, [rax + rax - 1]
.L1511a1:
	imul r13, r13, 56
	mov r15, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 72]
	mov qword ptr [rbp - 96], rcx
	mov qword ptr [rbp - 88], rdx
	lea rax, [r15 + r13]
	mov dword ptr [rax], r12d
	mov qword ptr [rbp - 104], rax
	mov r12, qword ptr [rbp - 112]
	mov rax, qword ptr [rbp - 56]
	add rax, r12
	add rax, rcx
	lea rsi, [rdx + rax + 4]
	.byte 0x67,0xe8,0x87,0x02,0xff,0xff
	mov qword ptr [r15 + r13 + 8], rax
	test rax, rax
	je .L151303
	mov rdi, rax
	mov rsi, qword ptr [r14 - 40]
	mov rax, qword ptr [rip + memcpy_ptr]
	lea rcx, [r15 + r13 + 8]
	mov rdx, r12
	mov qword ptr [rbp - 80], rcx
	call rax
	mov rcx, qword ptr [rbp - 80]
	mov rax, qword ptr [rcx]
	mov byte ptr [rax + r12], 0
	cmp dword ptr [r14 - 48], 0
	jle .L151276
	mov rax, qword ptr [rcx]
	lea rdi, [rax + r12 + 1]
	mov r12, qword ptr [rbp - 56]
	mov qword ptr [r15 + r13 + 40], rdi
	mov rsi, qword ptr [r14 - 8]
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [r15 + r13 + 40]
	mov byte ptr [rax + r12], 0
	mov rax, qword ptr [r15 + r13 + 40]
	lea rdi, [rax + r12 + 1]
	mov r12, qword ptr [rbp - 96]
	lea rax, [r15 + r13 + 48]
	mov qword ptr [r15 + r13 + 48], rdi
	mov qword ptr [rbp - 80], rax
	mov rsi, qword ptr [r14]
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [r15 + r13 + 48]
	mov rcx, qword ptr [rbp - 80]
	mov byte ptr [rax + r12], 0
	jmp .L151281
.L151276:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [r15 + r13 + 40], xmm0
.L151281:
	mov rax, qword ptr [rcx]
	mov rdx, qword ptr [rbp - 88]
	lea rdi, [rax + r12 + 1]
	mov qword ptr [r15 + r13 + 16], rdi
	test rdx, rdx
	je .L1512ba
	mov rax, qword ptr [rbp - 48]
	mov rsi, qword ptr [r14 - 32]
	mov rdx, qword ptr [rbp - 88]
	lea r12, [rax + r13 + 16]
	call qword ptr [rip + memcpy_ptr]
	mov rdx, qword ptr [rbp - 88]
	mov rdi, qword ptr [r12]
	mov r15, qword ptr [rbp - 48]
.L1512ba:
	mov rax, qword ptr [rbp - 104]
	mov byte ptr [rdi + rdx], 0
	mov ecx, 0
	cmp dword ptr [rax], 0
	mov rax, rdx
	cmovg rax, rcx
	cmovle rdx, rcx
	mov qword ptr [r15 + r13 + 24], rax
	mov qword ptr [r15 + r13 + 32], rdx
	mov r15, qword ptr [rbp - 64]
	mov r13, qword ptr [rbp - 72]
	inc dword ptr [r15 + 148]
	jmp .L1510f5
.L1512f3:
	xor eax, eax
	jmp .L15131e
.L1512f7:
	lea rsi, [rip + aTooManyTextChu]
	mov rdi, r13
	jmp .L15130e
.L151303:
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rip + aTextChunkOutOf]
.L15130e:
	mov edx, 1
	.byte 0x67,0xe8,0x97,0xfc,0xfe,0xff
	mov eax, 1
.L15131e:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L15132c:
	ret
	int3
	int3
	int3
	.size png_set_text_2, . - png_set_text_2
.endif

// Stores the modification time.
.ifndef FROM_C_png_set_tIME
	.section .text.png_set_tIME,"ax",@progbits
	.globl png_set_tIME
	.type png_set_tIME,@function
png_set_tIME:
	test rdi, rdi
	je .L151389
	test rsi, rsi
	je .L151389
	test rdx, rdx
	je .L151389
	test byte ptr [rdi + 197], 2
	jne .L151389
	movzx eax, byte ptr [rdx + 2]
	add al, -13
	cmp al, -12
	jb .L15136e
	movzx eax, byte ptr [rdx + 3]
	add al, -32
	cmp al, -31
	jb .L15136e
	cmp byte ptr [rdx + 4], 23
	ja .L15136e
	cmp byte ptr [rdx + 5], 59
	ja .L15136e
	cmp byte ptr [rdx + 6], 61
	jb .L15137b
.L15136e:
	lea rsi, [rip + aIgnoringInvali]
	jmp png_warning
	nop
.L15137b:
	mov rax, qword ptr [rdx]
	mov qword ptr [rsi + 168], rax
	or byte ptr [rsi + 9], 2
.L151389:
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_set_tIME, . - png_set_tIME
.endif

// Stores the transparency data.
.ifndef FROM_C_png_set_tRNS
	.section .text.png_set_tRNS,"ax",@progbits
	.globl png_set_tRNS
	.type png_set_tRNS,@function
png_set_tRNS:
	test rdi, rdi
	je .L1514cc
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	test rsi, rsi
	je .L1514be
	mov r15, r8
	mov r14d, ecx
	mov r12, rdi
	test rdx, rdx
	je .L151427
	mov qword ptr [rbp - 48], rdx
	mov rdi, r12
	mov rsi, rbx
	mov edx, 8192
	xor ecx, ecx
	.byte 0x67,0xe8,0x58,0xbc,0xfe,0xff
	lea eax, [r14 - 1]
	cmp eax, 256
	jae .L151418
	mov esi, 256
	mov rdi, r12
	.byte 0x67,0xe8,0x0f,0x00,0xff,0xff
	mov rsi, qword ptr [rbp - 48]
	mov edx, r14d
	mov rdi, rax
	mov r13, rax
	mov qword ptr [rbx + 184], rax
	call qword ptr [rip + memcpy_ptr]
	or byte ptr [rbx + 301], 32
	or byte ptr [rbx + 8], 16
	jmp .L15141f
.L151418:
	mov r13, qword ptr [rbx + 184]
.L15141f:
	mov qword ptr [r12 + 640], r13
.L151427:
	test r15, r15
	je .L151459
	movzx eax, byte ptr [rbx + 36]
	cmp eax, 15
	ja .L151490
	mov ecx, 4294967295
	shlx eax, ecx, eax
	movzx ecx, byte ptr [rbx + 37]
	not eax
	cmp ecx, 2
	je .L151465
	test ecx, ecx
	jne .L151490
	movzx ecx, word ptr [r15 + 8]
	cmp ecx, eax
	ja .L151480
	jmp .L151490
.L151459:
	mov word ptr [rbx + 34], r14w
	test r14d, r14d
	jne .L1514b3
	jmp .L1514be
.L151465:
	movzx ecx, word ptr [r15 + 2]
	cmp ecx, eax
	ja .L151480
	movzx ecx, word ptr [r15 + 4]
	cmp ecx, eax
	ja .L151480
	movzx ecx, word ptr [r15 + 6]
	cmp ecx, eax
	jbe .L151490
.L151480:
	lea rsi, [rip + aTrnsChunkHasOu]
	mov rdi, r12
	.byte 0x67,0xe8,0x40,0xf6,0xfe,0xff
.L151490:
	movzx eax, word ptr [r15 + 8]
	cmp r14d, 1
	adc r14d, 0
	mov word ptr [rbx + 200], ax
	mov rax, qword ptr [r15]
	mov qword ptr [rbx + 192], rax
	mov word ptr [rbx + 34], r14w
.L1514b3:
	or byte ptr [rbx + 301], 32
	or byte ptr [rbx + 8], 16
.L1514be:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L1514cc:
	ret
	int3
	int3
	int3
	.size png_set_tRNS, . - png_set_tRNS
.endif

// Appends suggested palettes.
.ifndef FROM_C_png_set_sPLT
	.section .text.png_set_sPLT,"ax",@progbits
	.globl png_set_sPLT
	.type png_set_sPLT,@function
png_set_sPLT:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rdx, rdx
	je .L151683
	mov r15, rdi
	test rdi, rdi
	je .L151683
	test rsi, rsi
	je .L151683
	mov r14d, ecx
	test ecx, ecx
	jle .L151683
	mov r13, rsi
	mov rbx, rdx
	mov rsi, qword ptr [rsi + 320]
	mov r8d, 32
	mov rdi, r15
	mov ecx, r14d
	mov edx, dword ptr [r13 + 328]
	.byte 0x67,0xe8,0xc3,0xff,0xfe,0xff
	test rax, rax
	je .L151639
	mov rsi, qword ptr [r13 + 320]
	mov rdi, r15
	mov r12, rax
	.byte 0x67,0xe8,0x07,0xfe,0xfe,0xff
	mov qword ptr [r13 + 320], r12
	or byte ptr [r13 + 300], 32
	mov qword ptr [rbp - 48], r13
	movsxd rcx, dword ptr [r13 + 328]
	shl rcx, 5
	add rcx, r12
	mov r12, r15
	jmp .L15158c
	nop
.L151570:
	mov rdi, r12
	lea rsi, [rip + aPngSetSpltInva]
	.byte 0x67,0xe8,0x00,0xf8,0xfe,0xff
	mov rcx, r15
	dec r14d
	je .L151683
.L15158c:
	mov rdi, qword ptr [rbx]
	mov r15, rcx
	test rdi, rdi
	je .L151570
	cmp qword ptr [rbx + 16], 0
	je .L151570
	movzx eax, byte ptr [rbx + 8]
	mov byte ptr [rcx + 8], al
	call qword ptr [rip + strlen_ptr]
	mov r13, rax
	mov rdi, r12
	inc r13
	mov rsi, r13
	.byte 0x67,0xe8,0xa3,0xfe,0xfe,0xff
	mov rcx, r15
	mov qword ptr [r15], rax
	test rax, rax
	je .L15165b
	mov rdx, r13
	mov rsi, qword ptr [rbx]
	mov r13, qword ptr [rip + memcpy_ptr]
	mov rdi, rax
	call r13
	mov esi, dword ptr [rbx + 24]
	mov edx, 10
	mov rdi, r12
	.byte 0x67,0xe8,0xa0,0xfe,0xfe,0xff
	mov rdx, r15
	mov qword ptr [r15 + 16], rax
	test rax, rax
	je .L151645
	mov ecx, dword ptr [rbx + 24]
	mov rdi, rax
	mov dword ptr [rdx + 24], ecx
	add rcx, rcx
	mov rsi, qword ptr [rbx + 16]
	lea rdx, [rcx + 4*rcx]
	call r13
	mov r13, qword ptr [rbp - 48]
	mov rcx, r15
	add rbx, 32
	add rcx, 32
	or byte ptr [r13 + 9], 32
	inc dword ptr [r13 + 328]
	dec r14d
	jne .L15158c
	jmp .L151683
.L151639:
	lea rsi, [rip + aTooManySpltChu]
	mov rdi, r15
	jmp .L15166a
.L151645:
	mov rsi, qword ptr [rdx]
	mov rdi, r12
	mov rbx, rdx
	.byte 0x67,0xe8,0xfc,0xfc,0xfe,0xff
	mov qword ptr [rbx], 0
.L15165b:
	test r14d, r14d
	jle .L151683
	lea rsi, [rip + aSpltOutOfMemor]
	mov rdi, r12
.L15166a:
	mov edx, 1
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_report
	nop
.L151683:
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
	int3
	.size png_set_sPLT, . - png_set_sPLT
.endif

// Appends unknown chunks.
.ifndef FROM_C_png_set_unknown_chunks
	.section .text.png_set_unknown_chunks,"ax",@progbits
	.globl png_set_unknown_chunks
	.type png_set_unknown_chunks,@function
png_set_unknown_chunks:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rdx, rdx
	je .L15183a
	test rdi, rdi
	je .L15183a
	test rsi, rsi
	je .L15183a
	mov r12d, ecx
	test ecx, ecx
	jle .L15183a
	mov rbx, rsi
	mov r14, rdx
	mov rsi, qword ptr [rsi + 304]
	mov r8d, 32
	mov ecx, r12d
	mov r15, rdi
	mov edx, dword ptr [rbx + 312]
	.byte 0x67,0xe8,0xf7,0xfd,0xfe,0xff
	test rax, rax
	je .L151849
	mov rsi, qword ptr [rbx + 304]
	mov rdi, r15
	mov r13, rax
	.byte 0x67,0xe8,0x3b,0xfc,0xfe,0xff
	mov qword ptr [rbx + 304], r13
	or byte ptr [rbx + 301], 2
	mov rax, r15
	movsxd r15, dword ptr [rbx + 312]
	mov qword ptr [rbp - 48], rax
	shl r15, 5
	add r15, r13
	mov r13, rbx
	mov rbx, rax
	jmp .L15176b
.L151740:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [r15 + 8], xmm0
.L15174a:
	inc dword ptr [r13 + 312]
	add r15, 32
.L151755:
	lea eax, [r12 - 1]
	add r14, 32
	cmp r12d, 1
	mov r12d, eax
	jle .L15183a
.L15176b:
	movzx eax, byte ptr [r14 + 4]
	mov byte ptr [r15 + 4], al
	mov eax, dword ptr [r14]
	mov dword ptr [r15], eax
	mov byte ptr [r15 + 4], 0
	movzx eax, byte ptr [r14 + 24]
	and eax, 11
	jne .L1517c0
	test byte ptr [rbx + 197], -128
	jne .L15186c
	mov rdi, rbx
	lea rsi, [rip + aPngSetUnknownC]
	.byte 0x67,0xe8,0xba,0xf5,0xfe,0xff
	mov eax, dword ptr [rbx + 196]
	and eax, 11
	je .L15186c
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1517c0:
	blsi edx, eax
	mov ecx, eax
	mov eax, edx
	xor eax, ecx
	cmp ecx, edx
	jne .L1517c0
	mov byte ptr [r15 + 24], cl
	mov rsi, qword ptr [r14 + 16]
	test rsi, rsi
	je .L151740
	mov rdi, rbx
	.byte 0x67,0xe8,0x77,0xfc,0xfe,0xff
	mov qword ptr [r15 + 8], rax
	test rax, rax
	je .L151820
	mov rbx, r13
	mov r13, qword ptr [r14 + 16]
	mov rsi, qword ptr [r14 + 8]
	mov rdi, rax
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	mov qword ptr [r15 + 16], r13
	mov r13, rbx
	mov rbx, qword ptr [rbp - 48]
	jmp .L15174a
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L151820:
	mov rdi, rbx
	lea rsi, [rip + aUnknownChunkOu]
	mov edx, 1
	.byte 0x67,0xe8,0x7b,0xf7,0xfe,0xff
	jmp .L151755
.L15183a:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L151849:
	lea rsi, [rip + aTooManyUnknown]
	mov rdi, r15
	mov edx, 1
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_chunk_report
	nop
.L15186c:
	lea rsi, [rip + aInvalidLocatio]
	mov rdi, rbx
	.byte 0x67,0xe8,0x24,0xf0,0xfe,0xff
	ud2
	int3
	int3
	.size png_set_unknown_chunks, . - png_set_unknown_chunks
.endif

// Sets which unknown chunks to keep.
.ifndef FROM_C_png_set_keep_unknown_chunks
	.section .text.png_set_keep_unknown_chunks,"ax",@progbits
	.globl png_set_keep_unknown_chunks
	.type png_set_keep_unknown_chunks,@function
png_set_keep_unknown_chunks:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rdi, rdi
	je .L151a48
	cmp esi, 4
	jb .L1518a5
	lea rsi, [rip + aPngSetKeepUnkn]
	jmp .L1518fb
.L1518a5:
	mov r14d, ecx
	test ecx, ecx
	jle .L1518ba
	test rdx, rdx
	jne .L1518d3
	lea rsi, [rip + aPngSetKeepUnkn_0]
	jmp .L1518fb
.L1518ba:
	mov dword ptr [rdi + 856], esi
	je .L151a48
	mov r14d, 18
	lea rdx, [rip + aBkgd_0]
.L1518d3:
	mov rbx, qword ptr [rdi + 864]
	xor r15d, r15d
	test rbx, rbx
	je .L1518e9
	mov r15d, dword ptr [rdi + 860]
.L1518e9:
	lea eax, [r15 + r14]
	cmp eax, 858993460
	jb .L15190f
	lea rsi, [rip + aPngSetKeepUnkn_1]
.L1518fb:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp png_app_error
	nop
.L15190f:
	test esi, esi
	je .L15194f
	mov r13d, esi
	lea esi, [rax + 4*rax]
	mov qword ptr [rbp - 48], rdx
	mov r12, rdi
	.byte 0x67,0xe8,0xda,0xfa,0xfe,0xff
	mov rbx, rax
	test r15d, r15d
	je .L151943
	mov rsi, qword ptr [r12 + 864]
	lea edx, [r15 + 4*r15]
	mov rdi, rbx
	call qword ptr [rip + memcpy_ptr]
.L151943:
	mov rdx, qword ptr [rbp - 48]
	mov rdi, r12
	mov esi, r13d
	jmp .L151958
.L15194f:
	test r15d, r15d
	je .L151a14
.L151958:
	test rbx, rbx
	je .L151a14
	mov eax, r14d
	xor ecx, ecx
	jmp .L15198a
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L151970:
	test esi, esi
	je .L151982
	mov r9d, dword ptr [rdx + r9]
	inc r15d
	mov dword ptr [r8], r9d
.L15197e:
	mov byte ptr [r8 + 4], sil
.L151982:
	inc rcx
	cmp rcx, rax
	je .L1519b4
.L15198a:
	lea r9d, [rcx + 4*rcx]
	mov r8, rbx
	test r15d, r15d
	je .L151970
	mov r10d, r15d
	mov r8, rbx
	.byte 0x0f,0x1f,0x40,0x00
.L1519a0:
	mov r11d, dword ptr [r8]
	cmp r11d, dword ptr [rdx + r9]
	je .L15197e
	add r8, 5
	dec r10d
	jne .L1519a0
	jmp .L151970
.L1519b4:
	test r15d, r15d
	je .L1519fc
	xor eax, eax
	mov rcx, rbx
	mov rdx, rbx
	jmp .L1519df
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1519d0:
	add rcx, 5
	inc eax
.L1519d6:
	add rdx, 5
	dec r15d
	je .L1519f8
.L1519df:
	cmp byte ptr [rdx + 4], 0
	je .L1519d6
	cmp rdx, rcx
	je .L1519d0
	movzx esi, byte ptr [rdx + 4]
	mov byte ptr [rcx + 4], sil
	mov esi, dword ptr [rdx]
	mov dword ptr [rcx], esi
	jmp .L1519d0
.L1519f8:
	test eax, eax
	jne .L151a18
.L1519fc:
	cmp qword ptr [rdi + 864], rbx
	je .L151a57
	mov rsi, rbx
	mov r14, rdi
	.byte 0x67,0xe8,0x3f,0xf9,0xfe,0xff
	mov rdi, r14
.L151a14:
	xor ebx, ebx
	xor eax, eax
.L151a18:
	mov r15, rbx
	mov rbx, qword ptr [rdi + 864]
.L151a22:
	mov dword ptr [rdi + 860], eax
	cmp rbx, r15
	je .L151a48
	test rbx, rbx
	je .L151a41
	mov rsi, rbx
	mov r14, rdi
	.byte 0x67,0xe8,0x12,0xf9,0xfe,0xff
	mov rdi, r14
.L151a41:
	mov qword ptr [rdi + 864], r15
.L151a48:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L151a57:
	xor r15d, r15d
	xor eax, eax
	jmp .L151a22
	int3
	int3
	.size png_set_keep_unknown_chunks, . - png_set_keep_unknown_chunks
.endif

// Allows or forbids tolerable errors.
.ifndef FROM_C_png_set_benign_errors
	.section .text.png_set_benign_errors,"ax",@progbits
	.globl png_set_benign_errors
	.type png_set_benign_errors,@function
png_set_benign_errors:
	mov eax, 4287627263
	and eax, dword ptr [rdi + 200]
	test esi, esi
	mov ecx, 7340032
	cmove ecx, esi
	or ecx, eax
	mov dword ptr [rdi + 200], ecx
	ret
	int3
	int3
	.size png_set_benign_errors, . - png_set_benign_errors
.endif

// Requests blue first channel order.
.ifndef FROM_C_png_set_bgr
	.section .text.png_set_bgr,"ax",@progbits
	.globl png_set_bgr
	.type png_set_bgr,@function
png_set_bgr:
	test rdi, rdi
	je .L151a8c
	or byte ptr [rdi + 204], 1
.L151a8c:
	ret
	int3
	int3
	int3
	.size png_set_bgr, . - png_set_bgr
.endif

// Requests byte swapped 16 bit values.
.ifndef FROM_C_png_set_swap
	.section .text.png_set_swap,"ax",@progbits
	.globl png_set_swap
	.type png_set_swap,@function
png_set_swap:
	test rdi, rdi
	je .L151aa5
	cmp byte ptr [rdi + 512], 16
	jne .L151aa5
	or byte ptr [rdi + 204], 16
.L151aa5:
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
	.size png_set_swap, . - png_set_swap
.endif

// Requests one byte per low depth pixel.
.ifndef FROM_C_png_set_packing
	.section .text.png_set_packing,"ax",@progbits
	.globl png_set_packing
	.type png_set_packing,@function
png_set_packing:
	test rdi, rdi
	je .L151acc
	cmp byte ptr [rdi + 512], 7
	ja .L151acc
	or byte ptr [rdi + 204], 4
	mov byte ptr [rdi + 513], 8
.L151acc:
	ret
	int3
	int3
	int3
	.size png_set_packing, . - png_set_packing
.endif

// Turns on interlace handling and returns the pass count.
.ifndef FROM_C_png_set_interlace_handling
	.section .text.png_set_interlace_handling,"ax",@progbits
	.globl png_set_interlace_handling
	.type png_set_interlace_handling,@function
png_set_interlace_handling:
	mov eax, 1
	test rdi, rdi
	je .L151aef
	cmp byte ptr [rdi + 508], 0
	je .L151aef
	or byte ptr [rdi + 204], 2
	mov eax, 7
.L151aef:
	ret
	.size png_set_interlace_handling, . - png_set_interlace_handling
.endif

// Requests an added filler channel.
.ifndef FROM_C_png_set_filler
	.section .text.png_set_filler,"ax",@progbits
	.globl png_set_filler
	.type png_set_filler,@function
png_set_filler:
	test rdi, rdi
	je .L151b99
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test byte ptr [rdi + 197], -128
	jne .L151b21
	movzx eax, byte ptr [rdi + 511]
	test eax, eax
	je .L151b4e
	cmp eax, 2
	jne .L151b60
	mov byte ptr [rdi + 516], 4
	jmp .L151b28
.L151b21:
	mov word ptr [rdi + 522], si
.L151b28:
	or byte ptr [rdi + 205], -128
	mov eax, dword ptr [rdi + 200]
	cmp edx, 1
	jne .L151b41
	or eax, 128
	jmp .L151b46
.L151b41:
	and eax, 4294967167
.L151b46:
	mov dword ptr [rdi + 200], eax
	jmp .L151b7c
.L151b4e:
	cmp byte ptr [rdi + 512], 8
	jb .L151b69
	mov byte ptr [rdi + 516], 2
	jmp .L151b28
.L151b60:
	lea rsi, [rip + aPngSetFillerIn]
	jmp .L151b70
.L151b69:
	lea rsi, [rip + aPngSetFillerIs]
.L151b70:
	mov rbx, rdi
	.byte 0x67,0xe8,0x07,0xf2,0xfe,0xff
	mov rdi, rbx
.L151b7c:
	mov eax, dword ptr [rdi + 204]
	test ax, ax
	lea rsp, [rsp + 8]
	pop rbx
	pop rbp
	jns .L151b99
	or eax, 16777216
	mov dword ptr [rdi + 204], eax
.L151b99:
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_set_filler, . - png_set_filler
.endif

// Requests alpha before the colours.
.ifndef FROM_C_png_set_swap_alpha
	.section .text.png_set_swap_alpha,"ax",@progbits
	.globl png_set_swap_alpha
	.type png_set_swap_alpha,@function
png_set_swap_alpha:
	test rdi, rdi
	je .L151bac
	or byte ptr [rdi + 206], 2
.L151bac:
	ret
	int3
	int3
	int3
	.size png_set_swap_alpha, . - png_set_swap_alpha
.endif

// Inverts gray values in a row.
.ifndef FROM_C_png_do_invert
	.section .text.png_do_invert,"ax",@progbits
	.globl png_do_invert
	.type png_do_invert,@function
png_do_invert:
	movzx eax, byte ptr [rdi + 16]
	cmp eax, 4
	je .L151bde
	test eax, eax
	jne .L1522b2
	mov rax, qword ptr [rdi + 8]
	test rax, rax
	je .L1522b2
	cmp rax, 16
	jae .L151c2c
	xor ecx, ecx
.L151bd6:
	mov rdx, rsi
	jmp .L151ccc
.L151bde:
	movzx eax, byte ptr [rdi + 17]
	cmp eax, 16
	je .L151c0e
	cmp eax, 8
	jne .L1522b2
	mov rax, qword ptr [rdi + 8]
	test rax, rax
	je .L1522b2
	cmp rax, 33
	jae .L151cf0
	xor ecx, ecx
	jmp .L151fa0
.L151c0e:
	mov rax, qword ptr [rdi + 8]
	test rax, rax
	je .L1522b2
	cmp rax, 33
	jae .L151d08
	xor ecx, ecx
	jmp .L1522a0
.L151c2c:
	cmp rax, 128
	jae .L151c38
	xor ecx, ecx
	jmp .L151c98
.L151c38:
	mov rcx, rax
	xor edx, edx
	vpcmpeqd ymm0, ymm0, ymm0
	and rcx, -128
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L151c50:
	vpxor ymm1, ymm0, ymmword ptr [rsi + rdx]
	vpxor ymm2, ymm0, ymmword ptr [rsi + rdx + 32]
	vpxor ymm3, ymm0, ymmword ptr [rsi + rdx + 64]
	vpxor ymm4, ymm0, ymmword ptr [rsi + rdx + 96]
	vmovdqu ymmword ptr [rsi + rdx], ymm1
	vmovdqu ymmword ptr [rsi + rdx + 32], ymm2
	vmovdqu ymmword ptr [rsi + rdx + 64], ymm3
	vmovdqu ymmword ptr [rsi + rdx + 96], ymm4
	sub rdx, -128
	cmp rcx, rdx
	jne .L151c50
	cmp rax, rcx
	je .L1522b2
	test al, 112
	je .L1522b6
.L151c98:
	mov rdi, rcx
	mov rcx, rax
	vpcmpeqd xmm0, xmm0, xmm0
	and rcx, -16
	lea rdx, [rsi + rcx]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L151cb0:
	vpxor xmm1, xmm0, xmmword ptr [rsi + rdi]
	vmovdqu xmmword ptr [rsi + rdi], xmm1
	add rdi, 16
	cmp rcx, rdi
	jne .L151cb0
	cmp rax, rcx
	je .L1522b2
.L151ccc:
	sub rax, rcx
	xor ecx, ecx
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L151ce0:
	not byte ptr [rdx + rcx]
	inc rcx
	cmp rax, rcx
	jne .L151ce0
	jmp .L1522b2
.L151cf0:
	lea rdx, [rax - 1]
	shr rdx
	lea rcx, [rdx + 1]
	cmp rax, 65
	jae .L151d25
	xor edi, edi
	jmp .L151eb0
.L151d08:
	lea rdx, [rax - 1]
	shr rdx, 2
	lea rcx, [rdx + 1]
	cmp rax, 65
	jae .L151fb4
	xor edi, edi
	jmp .L15218e
.L151d25:
	vpbroadcastq ymm0, qword ptr [rip + png_long_aee3f8]
	vpbroadcastq ymm1, qword ptr [rip + png_long_aee3f8]
	mov edi, ecx
	mov r8d, 32
	mov r9, rdx
	mov r10, -1
	vpcmpeqd ymm2, ymm2, ymm2
	and edi, 31
	cmovne r8, rdi
	mov rdi, rcx
	sub rdi, r8
	sub r9, r8
	nop dword ptr [rax]
.L151d60:
	vmovdqu ymm3, ymmword ptr [rsi + 2*r10 + 2]
	vmovdqu ymm4, ymmword ptr [rsi + 2*r10 + 34]
	vpshufb ymm3, ymm3, ymm1
	vpshufb ymm4, ymm4, ymm0
	vpblendd ymm3, ymm3, ymm4, 204
	vpermq ymm3, ymm3, 216
	vpxor ymm3, ymm3, ymm2
	vpextrb byte ptr [rsi + 2*r10 + 2], xmm3, 0
	vpextrb byte ptr [rsi + 2*r10 + 4], xmm3, 1
	vpextrb byte ptr [rsi + 2*r10 + 6], xmm3, 2
	vpextrb byte ptr [rsi + 2*r10 + 8], xmm3, 3
	vpextrb byte ptr [rsi + 2*r10 + 10], xmm3, 4
	vpextrb byte ptr [rsi + 2*r10 + 12], xmm3, 5
	vpextrb byte ptr [rsi + 2*r10 + 14], xmm3, 6
	vpextrb byte ptr [rsi + 2*r10 + 16], xmm3, 7
	vpextrb byte ptr [rsi + 2*r10 + 18], xmm3, 8
	vpextrb byte ptr [rsi + 2*r10 + 20], xmm3, 9
	vpextrb byte ptr [rsi + 2*r10 + 22], xmm3, 10
	vpextrb byte ptr [rsi + 2*r10 + 24], xmm3, 11
	vpextrb byte ptr [rsi + 2*r10 + 26], xmm3, 12
	vpextrb byte ptr [rsi + 2*r10 + 28], xmm3, 13
	vpextrb byte ptr [rsi + 2*r10 + 30], xmm3, 14
	vpextrb byte ptr [rsi + 2*r10 + 32], xmm3, 15
	vextracti128 xmm3, ymm3, 1
	vpextrb byte ptr [rsi + 2*r10 + 34], xmm3, 0
	vpextrb byte ptr [rsi + 2*r10 + 36], xmm3, 1
	vpextrb byte ptr [rsi + 2*r10 + 38], xmm3, 2
	vpextrb byte ptr [rsi + 2*r10 + 40], xmm3, 3
	vpextrb byte ptr [rsi + 2*r10 + 42], xmm3, 4
	vpextrb byte ptr [rsi + 2*r10 + 44], xmm3, 5
	vpextrb byte ptr [rsi + 2*r10 + 46], xmm3, 6
	vpextrb byte ptr [rsi + 2*r10 + 48], xmm3, 7
	vpextrb byte ptr [rsi + 2*r10 + 50], xmm3, 8
	vpextrb byte ptr [rsi + 2*r10 + 52], xmm3, 9
	vpextrb byte ptr [rsi + 2*r10 + 54], xmm3, 10
	vpextrb byte ptr [rsi + 2*r10 + 56], xmm3, 11
	vpextrb byte ptr [rsi + 2*r10 + 58], xmm3, 12
	vpextrb byte ptr [rsi + 2*r10 + 60], xmm3, 13
	vpextrb byte ptr [rsi + 2*r10 + 62], xmm3, 14
	vpextrb byte ptr [rsi + 2*r10 + 64], xmm3, 15
	add r10, 32
	cmp r9, r10
	jne .L151d60
	cmp r8d, 17
	jae .L151eb0
	lea rsi, [rsi + 2*rdi]
	add rdi, rdi
	mov rcx, rdi
	jmp .L151fa0
.L151eb0:
	vpbroadcastw xmm0, word ptr [rip + png_short_349974a]
	mov r8d, ecx
	mov r9d, 16
	vpcmpeqd xmm1, xmm1, xmm1
	and r8d, 15
	cmovne r9, r8
	sub rdx, r9
	sub rcx, r9
	lea r8, [rsi + 2*rcx]
	add rcx, rcx
	lea rsi, [rsi + 2*rdi + 30]
	sub rdx, rdi
	mov rdi, -1
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L151ef0:
	vpand xmm2, xmm0, xmmword ptr [rsi + 2*rdi - 12]
	vpand xmm3, xmm0, xmmword ptr [rsi + 2*rdi - 28]
	vpackuswb xmm2, xmm3, xmm2
	vpxor xmm2, xmm2, xmm1
	vpextrb byte ptr [rsi + 2*rdi - 28], xmm2, 0
	vpextrb byte ptr [rsi + 2*rdi - 26], xmm2, 1
	vpextrb byte ptr [rsi + 2*rdi - 24], xmm2, 2
	vpextrb byte ptr [rsi + 2*rdi - 22], xmm2, 3
	vpextrb byte ptr [rsi + 2*rdi - 20], xmm2, 4
	vpextrb byte ptr [rsi + 2*rdi - 18], xmm2, 5
	vpextrb byte ptr [rsi + 2*rdi - 16], xmm2, 6
	vpextrb byte ptr [rsi + 2*rdi - 14], xmm2, 7
	vpextrb byte ptr [rsi + 2*rdi - 12], xmm2, 8
	vpextrb byte ptr [rsi + 2*rdi - 10], xmm2, 9
	vpextrb byte ptr [rsi + 2*rdi - 8], xmm2, 10
	vpextrb byte ptr [rsi + 2*rdi - 6], xmm2, 11
	vpextrb byte ptr [rsi + 2*rdi - 4], xmm2, 12
	vpextrb byte ptr [rsi + 2*rdi - 2], xmm2, 13
	vpextrb byte ptr [rsi + 2*rdi], xmm2, 14
	vpextrb byte ptr [rsi + 2*rdi + 2], xmm2, 15
	add rdi, 16
	cmp rdx, rdi
	jne .L151ef0
	mov rsi, r8
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L151fa0:
	not byte ptr [rsi]
	add rsi, 2
	add rcx, 2
	cmp rcx, rax
	jb .L151fa0
	jmp .L1522b2
.L151fb4:
	vpbroadcastd xmm0, dword ptr [rip + png_int_aedf18]
	vpbroadcastd xmm1, dword ptr [rip + png_int_aedf18]
	vpbroadcastd xmm2, dword ptr [rip + png_int_aedb04]
	vpbroadcastd xmm3, dword ptr [rip + png_int_aedb04]
	mov edi, ecx
	mov r8d, 16
	mov r9, rdx
	mov r10, -1
	vpcmpeqd xmm4, xmm4, xmm4
	and edi, 15
	cmovne r8, rdi
	mov rdi, rcx
	sub rdi, r8
	sub r9, r8
	.byte 0x66,0x90
.L152000:
	vmovdqu xmm7, xmmword ptr [rsi + 4*r10 + 36]
	vmovdqu xmm8, xmmword ptr [rsi + 4*r10 + 52]
	vmovdqu xmm5, xmmword ptr [rsi + 4*r10 + 4]
	vmovdqu xmm6, xmmword ptr [rsi + 4*r10 + 20]
	vpshufb xmm9, xmm8, xmm0
	vpshufb xmm10, xmm7, xmm0
	vpshufb xmm11, xmm5, xmm1
	vpshufb xmm8, xmm8, xmm2
	vpshufb xmm7, xmm7, xmm2
	vpshufb xmm5, xmm5, xmm3
	vpunpckldq xmm9, xmm10, xmm9
	vpshufb xmm10, xmm6, xmm1
	vpshufb xmm6, xmm6, xmm3
	vpunpckldq xmm7, xmm7, xmm8
	vpunpckldq xmm5, xmm5, xmm6
	vpunpckldq xmm10, xmm11, xmm10
	vpblendd xmm5, xmm5, xmm7, 12
	vpblendd xmm9, xmm10, xmm9, 12
	vpxor xmm6, xmm9, xmm4
	vpxor xmm5, xmm5, xmm4
	vpextrb byte ptr [rsi + 4*r10 + 4], xmm6, 0
	vpextrb byte ptr [rsi + 4*r10 + 8], xmm6, 1
	vpextrb byte ptr [rsi + 4*r10 + 12], xmm6, 2
	vpextrb byte ptr [rsi + 4*r10 + 16], xmm6, 3
	vpextrb byte ptr [rsi + 4*r10 + 20], xmm6, 4
	vpextrb byte ptr [rsi + 4*r10 + 24], xmm6, 5
	vpextrb byte ptr [rsi + 4*r10 + 28], xmm6, 6
	vpextrb byte ptr [rsi + 4*r10 + 32], xmm6, 7
	vpextrb byte ptr [rsi + 4*r10 + 36], xmm6, 8
	vpextrb byte ptr [rsi + 4*r10 + 40], xmm6, 9
	vpextrb byte ptr [rsi + 4*r10 + 44], xmm6, 10
	vpextrb byte ptr [rsi + 4*r10 + 48], xmm6, 11
	vpextrb byte ptr [rsi + 4*r10 + 52], xmm6, 12
	vpextrb byte ptr [rsi + 4*r10 + 56], xmm6, 13
	vpextrb byte ptr [rsi + 4*r10 + 60], xmm6, 14
	vpextrb byte ptr [rsi + 4*r10 + 64], xmm6, 15
	vpextrb byte ptr [rsi + 4*r10 + 5], xmm5, 0
	vpextrb byte ptr [rsi + 4*r10 + 9], xmm5, 1
	vpextrb byte ptr [rsi + 4*r10 + 13], xmm5, 2
	vpextrb byte ptr [rsi + 4*r10 + 17], xmm5, 3
	vpextrb byte ptr [rsi + 4*r10 + 21], xmm5, 4
	vpextrb byte ptr [rsi + 4*r10 + 25], xmm5, 5
	vpextrb byte ptr [rsi + 4*r10 + 29], xmm5, 6
	vpextrb byte ptr [rsi + 4*r10 + 33], xmm5, 7
	vpextrb byte ptr [rsi + 4*r10 + 37], xmm5, 8
	vpextrb byte ptr [rsi + 4*r10 + 41], xmm5, 9
	vpextrb byte ptr [rsi + 4*r10 + 45], xmm5, 10
	vpextrb byte ptr [rsi + 4*r10 + 49], xmm5, 11
	vpextrb byte ptr [rsi + 4*r10 + 53], xmm5, 12
	vpextrb byte ptr [rsi + 4*r10 + 57], xmm5, 13
	vpextrb byte ptr [rsi + 4*r10 + 61], xmm5, 14
	vpextrb byte ptr [rsi + 4*r10 + 65], xmm5, 15
	add r10, 16
	cmp r9, r10
	jne .L152000
	cmp r8d, 9
	jae .L15218e
	lea rsi, [rsi + 4*rdi]
	shl rdi, 2
	mov rcx, rdi
	jmp .L1522a0
.L15218e:
	vpbroadcastd xmm0, dword ptr [rip + png_int_aedf18]
	vpbroadcastd xmm1, dword ptr [rip + png_int_aedb04]
	mov r8d, ecx
	mov r9d, 8
	vpcmpeqd xmm2, xmm2, xmm2
	and r8d, 7
	cmovne r9, r8
	sub rdx, r9
	sub rcx, r9
	lea r8, [rsi + 4*rcx]
	shl rcx, 2
	lea rsi, [rsi + 4*rdi + 29]
	sub rdx, rdi
	mov rdi, -1
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1521e0:
	vmovdqu xmm3, xmmword ptr [rsi + 4*rdi - 25]
	vmovdqu xmm4, xmmword ptr [rsi + 4*rdi - 9]
	vpshufb xmm5, xmm4, xmm0
	vpshufb xmm6, xmm3, xmm0
	vpshufb xmm4, xmm4, xmm1
	vpshufb xmm3, xmm3, xmm1
	vpunpckldq xmm5, xmm6, xmm5
	vpunpckldq xmm3, xmm3, xmm4
	vpxor xmm5, xmm5, xmm2
	vpxor xmm3, xmm3, xmm2
	vpextrb byte ptr [rsi + 4*rdi - 25], xmm5, 0
	vpextrb byte ptr [rsi + 4*rdi - 21], xmm5, 1
	vpextrb byte ptr [rsi + 4*rdi - 17], xmm5, 2
	vpextrb byte ptr [rsi + 4*rdi - 13], xmm5, 3
	vpextrb byte ptr [rsi + 4*rdi - 9], xmm5, 4
	vpextrb byte ptr [rsi + 4*rdi - 5], xmm5, 5
	vpextrb byte ptr [rsi + 4*rdi - 1], xmm5, 6
	vpextrb byte ptr [rsi + 4*rdi + 3], xmm5, 7
	vpextrb byte ptr [rsi + 4*rdi - 24], xmm3, 0
	vpextrb byte ptr [rsi + 4*rdi - 20], xmm3, 1
	vpextrb byte ptr [rsi + 4*rdi - 16], xmm3, 2
	vpextrb byte ptr [rsi + 4*rdi - 12], xmm3, 3
	vpextrb byte ptr [rsi + 4*rdi - 8], xmm3, 4
	vpextrb byte ptr [rsi + 4*rdi - 4], xmm3, 5
	vpextrb byte ptr [rsi + 4*rdi], xmm3, 6
	vpextrb byte ptr [rsi + 4*rdi + 4], xmm3, 7
	add rdi, 8
	cmp rdx, rdi
	jne .L1521e0
	mov rsi, r8
	nop
.L1522a0:
	not byte ptr [rsi]
	not byte ptr [rsi + 1]
	add rsi, 4
	add rcx, 4
	cmp rcx, rax
	jb .L1522a0
.L1522b2:
	vzeroupper
	ret
.L1522b6:
	add rsi, rcx
	jmp .L151bd6
	int3
	int3
	.size png_do_invert, . - png_do_invert
.endif

// Swaps the bytes of 16 bit values.
.ifndef FROM_C_png_do_swap
	.section .text.png_do_swap,"ax",@progbits
	.globl png_do_swap
	.type png_do_swap,@function
png_do_swap:
	cmp byte ptr [rdi + 17], 16
	jne .L1523c1
	movzx eax, byte ptr [rdi + 18]
	imul eax, dword ptr [rdi]
	test eax, eax
	je .L1523c1
	xor r8d, r8d
	cmp eax, 16
	jae .L1522e9
	mov rdi, rsi
	jmp .L1523a6
.L1522e9:
	mov ecx, eax
	cmp eax, 64
	jae .L1522f4
	xor edx, edx
	jmp .L152365
.L1522f4:
	.byte 0xc4,0xe2,0x7d,0x5a,0x05,0x63,0x46,0x96,0x00
	mov edx, ecx
	xor edi, edi
	and edx, -64
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L152310:
	vmovdqu ymm1, ymmword ptr [rsi + 2*rdi]
	vmovdqu ymm2, ymmword ptr [rsi + 2*rdi + 32]
	vmovdqu ymm3, ymmword ptr [rsi + 2*rdi + 64]
	vmovdqu ymm4, ymmword ptr [rsi + 2*rdi + 96]
	vpshufb ymm1, ymm1, ymm0
	vpshufb ymm2, ymm2, ymm0
	vpshufb ymm3, ymm3, ymm0
	vmovdqu ymmword ptr [rsi + 2*rdi], ymm1
	vpshufb ymm1, ymm4, ymm0
	vmovdqu ymmword ptr [rsi + 2*rdi + 32], ymm2
	vmovdqu ymmword ptr [rsi + 2*rdi + 64], ymm3
	vmovdqu ymmword ptr [rsi + 2*rdi + 96], ymm1
	add rdi, 64
	cmp rdx, rdi
	jne .L152310
	cmp rdx, rcx
	je .L1523c1
	test cl, 48
	je .L15239f
.L152365:
	.byte 0xc4,0xe2,0x7d,0x5a,0x05,0xf2,0x45,0x96,0x00
	mov r8d, ecx
	and r8d, -16
	lea rdi, [rsi + 2*r8]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L152380:
	vmovdqu ymm1, ymmword ptr [rsi + 2*rdx]
	vpshufb ymm1, ymm1, ymm0
	vmovdqu ymmword ptr [rsi + 2*rdx], ymm1
	add rdx, 16
	cmp r8, rdx
	jne .L152380
	cmp r8, rcx
	jne .L1523a6
	jmp .L1523c1
.L15239f:
	lea rdi, [rsi + 2*rdx]
	mov r8d, edx
.L1523a6:
	sub eax, r8d
	xor ecx, ecx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1523b0:
	movzx edx, word ptr [rdi + 2*rcx]
	movbe word ptr [rdi + 2*rcx], dx
	inc rcx
	cmp eax, ecx
	jne .L1523b0
.L1523c1:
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
	.size png_do_swap, . - png_do_swap
.endif

// Reverses pixel order within bytes.
.ifndef FROM_C_png_do_packswap
	.section .text.png_do_packswap,"ax",@progbits
	.globl png_do_packswap
	.type png_do_packswap,@function
png_do_packswap:
	movzx ecx, byte ptr [rdi + 17]
	cmp ecx, 7
	ja .L152431
	mov rax, qword ptr [rdi + 8]
	cmp ecx, 1
	je .L152408
	cmp ecx, 4
	je .L1523fa
	cmp ecx, 2
	jne .L152431
	lea rcx, [rip + png_data_3499870]
	test rax, rax
	jg .L152414
	jmp .L152431
.L1523fa:
	lea rcx, [rip + png_data_3499970]
	test rax, rax
	jg .L152414
	jmp .L152431
.L152408:
	lea rcx, [rip + png_data_3499770]
	test rax, rax
	jle .L152431
.L152414:
	add rax, rsi
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L152420:
	movzx edx, byte ptr [rsi]
	movzx edx, byte ptr [rcx + rdx]
	mov byte ptr [rsi], dl
	inc rsi
	cmp rsi, rax
	jb .L152420
.L152431:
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
	.size png_do_packswap, . - png_do_packswap
.endif

// Removes a channel from a row.
.ifndef FROM_C_png_do_strip_channel
	.section .text.png_do_strip_channel,"ax",@progbits
	.globl png_do_strip_channel
	.type png_do_strip_channel,@function
png_do_strip_channel:
	mov r8, qword ptr [rdi + 8]
	movzx eax, byte ptr [rdi + 18]
	lea rcx, [rsi + r8]
	cmp eax, 4
	je .L1524bd
	cmp eax, 2
	jne .L1525f9
	movzx r8d, byte ptr [rdi + 17]
	cmp r8d, 16
	je .L15252b
	cmp r8d, 8
	jne .L1525f9
	lea r10, [rsi + 1]
	lea r9, [rsi + 2]
	test edx, edx
	mov rax, rsi
	cmove rax, r10
	cmovne r9, r10
	cmp r9, rcx
	jae .L1524a2
	nop dword ptr [rax]
.L152490:
	movzx edx, byte ptr [r9]
	add r9, 2
	mov byte ptr [rax], dl
	inc rax
	cmp r9, rcx
	jb .L152490
.L1524a2:
	mov byte ptr [rdi + 19], r8b
	mov byte ptr [rdi + 18], 1
	cmp byte ptr [rdi + 16], 4
	jne .L1525f2
	mov byte ptr [rdi + 16], 0
	jmp .L1525f2
.L1524bd:
	movzx eax, byte ptr [rdi + 17]
	cmp eax, 16
	je .L152570
	cmp eax, 8
	jne .L1525f9
	xor r9d, r9d
	test edx, edx
	mov dl, 24
	sete r9b
	lea rax, [r9 + 2*r9]
	lea r9, [r9 + 2*r9 + 1]
	add rax, rsi
	cmp r9, r8
	jge .L1525e1
	add r9, rsi
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L152500:
	movzx r8d, byte ptr [r9]
	mov byte ptr [rax], r8b
	movzx r8d, byte ptr [r9 + 1]
	mov byte ptr [rax + 1], r8b
	movzx r8d, byte ptr [r9 + 2]
	add r9, 4
	mov byte ptr [rax + 2], r8b
	add rax, 3
	cmp r9, rcx
	jb .L152500
	jmp .L1525e1
.L15252b:
	lea r10, [rsi + 2]
	lea r9, [rsi + 4]
	test edx, edx
	mov rax, rsi
	cmove rax, r10
	cmovne r9, r10
	cmp r9, rcx
	jae .L1524a2
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L152550:
	movzx edx, byte ptr [r9]
	mov byte ptr [rax], dl
	movzx edx, byte ptr [r9 + 1]
	add r9, 4
	mov byte ptr [rax + 1], dl
	add rax, 2
	cmp r9, rcx
	jb .L152550
	jmp .L1524a2
.L152570:
	test edx, edx
	lea rax, [rsi + 6]
	mov edx, 8
	mov r9d, 2
	cmove r9, rdx
	cmovne rax, rsi
	mov dl, 48
	cmp r9, r8
	jge .L1525e1
	add r9, rsi
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1525a0:
	movzx r8d, byte ptr [r9]
	mov byte ptr [rax], r8b
	movzx r8d, byte ptr [r9 + 1]
	mov byte ptr [rax + 1], r8b
	movzx r8d, byte ptr [r9 + 2]
	mov byte ptr [rax + 2], r8b
	movzx r8d, byte ptr [r9 + 3]
	mov byte ptr [rax + 3], r8b
	movzx r8d, byte ptr [r9 + 4]
	mov byte ptr [rax + 4], r8b
	movzx r8d, byte ptr [r9 + 5]
	add r9, 8
	mov byte ptr [rax + 5], r8b
	add rax, 6
	cmp r9, rcx
	jb .L1525a0
.L1525e1:
	mov byte ptr [rdi + 19], dl
	mov byte ptr [rdi + 18], 3
	cmp byte ptr [rdi + 16], 6
	jne .L1525f2
	mov byte ptr [rdi + 16], 2
.L1525f2:
	sub rax, rsi
	mov qword ptr [rdi + 8], rax
.L1525f9:
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size png_do_strip_channel, . - png_do_strip_channel
.endif

// Swaps red and blue in a row.
.ifndef FROM_C_png_do_bgr
	.section .text.png_do_bgr,"ax",@progbits
	.globl png_do_bgr
	.type png_do_bgr,@function
png_do_bgr:
	movzx ecx, byte ptr [rdi + 16]
	test cl, 2
	je .L1526c6
	mov eax, dword ptr [rdi]
	movzx edx, byte ptr [rdi + 17]
	cmp edx, 16
	je .L15265a
	cmp edx, 8
	jne .L1526c6
	cmp ecx, 2
	je .L15268b
	cmp ecx, 6
	jne .L1526c6
	test eax, eax
	je .L1526c6
	xor ecx, ecx
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L152640:
	movzx edx, byte ptr [rsi + 4*rcx]
	movzx edi, byte ptr [rsi + 4*rcx + 2]
	mov byte ptr [rsi + 4*rcx], dil
	mov byte ptr [rsi + 4*rcx + 2], dl
	inc rcx
	cmp eax, ecx
	jne .L152640
	jmp .L1526c6
.L15265a:
	cmp ecx, 2
	je .L1526a6
	cmp ecx, 6
	jne .L1526c6
	test eax, eax
	je .L1526c6
	xor ecx, ecx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L152670:
	movzx edx, word ptr [rsi + 8*rcx]
	movzx edi, word ptr [rsi + 8*rcx + 4]
	mov word ptr [rsi + 8*rcx], di
	mov word ptr [rsi + 8*rcx + 4], dx
	inc rcx
	cmp eax, ecx
	jne .L152670
	jmp .L1526c6
.L15268b:
	test eax, eax
	je .L1526c6
	nop
.L152690:
	movzx ecx, byte ptr [rsi]
	movzx edx, byte ptr [rsi + 2]
	mov byte ptr [rsi], dl
	mov byte ptr [rsi + 2], cl
	add rsi, 3
	dec eax
	jne .L152690
	jmp .L1526c6
.L1526a6:
	test eax, eax
	je .L1526c6
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L1526b0:
	movzx ecx, word ptr [rsi]
	movzx edx, word ptr [rsi + 4]
	mov word ptr [rsi], dx
	mov word ptr [rsi + 4], cx
	add rsi, 6
	dec eax
	jne .L1526b0
.L1526c6:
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
	.size png_do_bgr, . - png_do_bgr
.endif

// Finds the highest palette index used.
.ifndef FROM_C_png_do_check_palette_indexes
	.section .text.png_do_check_palette_indexes,"ax",@progbits
	.globl png_do_check_palette_indexes
	.type png_do_check_palette_indexes,@function
png_do_check_palette_indexes:
	push rbp
	push r15
	push r14
	push r12
	push rbx
	movzx eax, word ptr [rdi + 496]
	test eax, eax
	je .L152b76
	movzx r8d, byte ptr [rsi + 17]
	mov ecx, 1
	shlx ecx, ecx, r8d
	cmp ecx, eax
	jle .L152b76
	dec r8d
	cmp r8d, 7
	ja .L152b76
	movzx edx, byte ptr [rsi + 19]
	imul edx, dword ptr [rsi]
	mov r9, qword ptr [rsi + 8]
	lea rsi, [rip + jpt_152734]
	mov rax, qword ptr [rdi + 448]
	movsxd r8, dword ptr [rsi + 4*r8]
	lea rcx, [rax + r9]
	add r8, rsi
	neg edx
	and edx, 7
	jmp r8
	test r9, r9
	jle .L152b76
	movzx esi, byte ptr [rcx]
	shrx edx, esi, edx
	test edx, edx
	je .L152756
	mov dword ptr [rdi + 500], 1
.L152756:
	dec rcx
	cmp rcx, rax
	jbe .L152b76
	cmp r9, 33
	jb .L152b28
	vpbroadcastq xmm0, qword ptr [rip + png_long_aeec40]
	lea rdx, [r9 - 1]
	lea r9, [r9 + rax - 8]
	xor r10d, r10d
	vpxor xmm1, xmm1, xmm1
	mov rsi, rdx
	and rsi, -32
	mov r8, rsi
	sub rcx, rsi
	neg r8
	jmp .L1527b7
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1527a0:
	mov dword ptr [rdi + 500], 1
.L1527aa:
	add r10, -32
	cmp r8, r10
	je .L152b19
.L1527b7:
	vmovq xmm2, qword ptr [r9 + r10]
	vpshufb xmm2, xmm2, xmm0
	vpcmpeqb xmm2, xmm2, xmm1
	vpmovmskb r11d, xmm2
	not r11d
	test r11b, 1
	jne .L1527a0
	mov ebx, r11d
	and bl, 2
	shr bl
	jne .L1527a0
	mov ebx, r11d
	and bl, 4
	shr bl, 2
	jne .L1527a0
	mov ebx, r11d
	and bl, 8
	shr bl, 3
	jne .L1527a0
	mov ebx, r11d
	and bl, 16
	shr bl, 4
	jne .L1527a0
	mov ebx, r11d
	and bl, 32
	shr bl, 5
	jne .L1527a0
	mov ebx, r11d
	and bl, 64
	shr bl, 6
	jne .L1527a0
	shr r11b, 7
	jne .L1527a0
	vmovq xmm2, qword ptr [r9 + r10 - 8]
	vpshufb xmm2, xmm2, xmm0
	vpcmpeqb xmm2, xmm2, xmm1
	vpmovmskb r11d, xmm2
	not r11d
	test r11b, 1
	jne .L1527a0
	mov ebx, r11d
	and bl, 2
	shr bl
	jne .L1527a0
	mov ebx, r11d
	and bl, 4
	shr bl, 2
	jne .L1527a0
	mov ebx, r11d
	and bl, 8
	shr bl, 3
	jne .L1527a0
	mov ebx, r11d
	and bl, 16
	shr bl, 4
	jne .L1527a0
	mov ebx, r11d
	and bl, 32
	shr bl, 5
	jne .L1527a0
	mov ebx, r11d
	and bl, 64
	shr bl, 6
	jne .L1527a0
	shr r11b, 7
	jne .L1527a0
	vmovq xmm2, qword ptr [r9 + r10 - 16]
	vpshufb xmm2, xmm2, xmm0
	vpcmpeqb xmm2, xmm2, xmm1
	vpmovmskb r11d, xmm2
	not r11d
	test r11b, 1
	jne .L1527a0
	mov ebx, r11d
	and bl, 2
	shr bl
	jne .L1527a0
	mov ebx, r11d
	and bl, 4
	shr bl, 2
	jne .L1527a0
	mov ebx, r11d
	and bl, 8
	shr bl, 3
	jne .L1527a0
	mov ebx, r11d
	and bl, 16
	shr bl, 4
	jne .L1527a0
	mov ebx, r11d
	and bl, 32
	shr bl, 5
	jne .L1527a0
	mov ebx, r11d
	and bl, 64
	shr bl, 6
	jne .L1527a0
	shr r11b, 7
	jne .L1527a0
	vmovq xmm2, qword ptr [r9 + r10 - 24]
	vpshufb xmm2, xmm2, xmm0
	vpcmpeqb xmm2, xmm2, xmm1
	vpmovmskb r11d, xmm2
	not r11d
	test r11b, 1
	jne .L1527a0
	mov ebx, r11d
	and bl, 2
	shr bl
	jne .L1527a0
	mov ebx, r11d
	and bl, 4
	shr bl, 2
	jne .L1527a0
	mov ebx, r11d
	and bl, 8
	shr bl, 3
	jne .L1527a0
	mov ebx, r11d
	and bl, 16
	shr bl, 4
	jne .L1527a0
	mov ebx, r11d
	and bl, 32
	shr bl, 5
	jne .L1527a0
	mov ebx, r11d
	and bl, 64
	shr bl, 6
	jne .L1527a0
	shr r11b, 7
	je .L1527aa
	jmp .L1527a0
	test r9, r9
	jle .L152b76
	movzx esi, byte ptr [rcx]
	mov r9d, dword ptr [rdi + 500]
	shrx esi, esi, edx
	mov r8d, r9d
	mov r10d, esi
	and r10d, 15
	cmp r10d, r9d
	cmovg r8d, r10d
	shr esi, 4
	cmp esi, r8d
	mov edx, r8d
	cmova edx, esi
	cmp r10d, r9d
	jle .L152b39
	jmp .L152b3e
	test r9, r9
	jle .L152b76
	movzx esi, byte ptr [rcx]
	mov ebp, dword ptr [rdi + 500]
	shrx esi, esi, edx
	mov r8d, ebp
	mov edx, 514
	mov r14d, esi
	and r14d, 3
	cmp r14d, ebp
	cmovg r8d, r14d
	bextr r11d, esi, edx
	mov edx, 516
	cmp r11d, r8d
	mov r9d, r8d
	cmova r9d, r11d
	bextr ebx, esi, edx
	cmp ebx, r9d
	mov r10d, r9d
	cmova r10d, ebx
	shr esi, 6
	cmp esi, r10d
	mov edx, r10d
	cmova edx, esi
	cmp r14d, ebp
	jg .L152a5e
	cmp r11d, r8d
	ja .L152a5e
	cmp ebx, r9d
	ja .L152a5e
	cmp esi, r10d
	jbe .L152a64
.L152a5e:
	mov dword ptr [rdi + 500], edx
.L152a64:
	dec rcx
	cmp rcx, rax
	jbe .L152b76
	mov esi, 514
	mov r8d, 516
	jmp .L152a92
	nop dword ptr [rax]
.L152a80:
	mov dword ptr [rdi + 500], edx
.L152a86:
	dec rcx
	cmp rcx, rax
	jbe .L152b76
.L152a92:
	movzx r9d, byte ptr [rcx]
	mov r10d, edx
	mov r15d, edx
	mov r12d, r9d
	and r12d, 3
	cmp r12d, edx
	cmovg r10d, r12d
	bextr ebp, r9d, esi
	cmp ebp, r10d
	mov r11d, r10d
	cmova r11d, ebp
	bextr r14d, r9d, r8d
	cmp r14d, r11d
	mov ebx, r11d
	cmova ebx, r14d
	shr r9d, 6
	cmp r9d, ebx
	mov edx, ebx
	cmova edx, r9d
	cmp r12d, r15d
	ja .L152a80
	cmp ebp, r10d
	ja .L152a80
	cmp r14d, r11d
	ja .L152a80
	cmp r9d, ebx
	jbe .L152a86
	jmp .L152a80
	test r9, r9
	jle .L152b76
	mov edx, dword ptr [rdi + 500]
	jmp .L152b08
	.byte 0x0f,0x1f,0x40,0x00
.L152b00:
	dec rcx
	cmp rcx, rax
	jbe .L152b76
.L152b08:
	movzx esi, byte ptr [rcx]
	cmp edx, esi
	jge .L152b00
	mov edx, esi
	mov dword ptr [rdi + 500], esi
	jmp .L152b00
.L152b19:
	cmp rdx, rsi
	jne .L152b28
	jmp .L152b76
.L152b20:
	dec rcx
	cmp rcx, rax
	jbe .L152b76
.L152b28:
	cmp byte ptr [rcx], 0
	je .L152b20
	mov dword ptr [rdi + 500], 1
	jmp .L152b20
.L152b39:
	cmp esi, r8d
	jbe .L152b44
.L152b3e:
	mov dword ptr [rdi + 500], edx
.L152b44:
	dec rcx
	cmp rcx, rax
	jbe .L152b76
	movzx esi, byte ptr [rcx]
	mov r8d, edx
	mov r9d, edx
	mov r10d, esi
	and r10d, 15
	cmp r10d, edx
	cmovg r8d, r10d
	shr esi, 4
	cmp esi, r8d
	mov edx, r8d
	cmova edx, esi
	cmp r10d, r9d
	jbe .L152b39
	jmp .L152b3e
.L152b76:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size png_do_check_palette_indexes, . - png_do_check_palette_indexes
.endif

// Frees the write structure.
.ifndef FROM_C_png_destroy_write_struct
	.section .text.png_destroy_write_struct,"ax",@progbits
	.globl png_destroy_write_struct
	.type png_destroy_write_struct,@function
png_destroy_write_struct:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	test rdi, rdi
	je .L152c57
	mov rbx, qword ptr [rdi]
	mov r14, rdi
	test rbx, rbx
	je .L152c57
	mov rdi, rbx
	.byte 0x67,0xe8,0xc8,0xa3,0xfe,0xff
	mov qword ptr [r14], 0
	test byte ptr [rbx + 200], 2
	je .L152bc5
	lea rdi, [rbx + 216]
	.byte 0x67,0xe8,0xab,0x0e,0x00,0x00
.L152bc5:
	lea rsi, [rbx + 328]
	mov rdi, rbx
	.byte 0x67,0xe8,0xbb,0x03,0x00,0x00
	mov rsi, qword ptr [rbx + 448]
	lea r14, [rip + png_free]
	mov rdi, rbx
	call r14
	mov qword ptr [rbx + 448], 0
	mov rdi, rbx
	mov rsi, qword ptr [rbx + 440]
	call r14
	mov rsi, qword ptr [rbx + 456]
	mov rdi, rbx
	call r14
	mov rsi, qword ptr [rbx + 464]
	mov rdi, rbx
	call r14
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbx + 440], 0
	mov rdi, rbx
	vmovups xmmword ptr [rbx + 456], xmm0
	mov rsi, qword ptr [rbx + 864]
	call r14
	mov qword ptr [rbx + 864], 0
	mov rdi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp png_destroy_png_struct
	nop
.L152c57:
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size png_destroy_write_struct, . - png_destroy_write_struct
.endif

// Frees a linked list of compression buffers.
.ifndef FROM_C_png_free_buffer_list
	.section .text.png_free_buffer_list,"ax",@progbits
	.globl png_free_buffer_list
	.type png_free_buffer_list,@function
png_free_buffer_list:
	mov rax, rsi
	mov rsi, qword ptr [rsi]
	test rsi, rsi
	je .L152fdb
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	lea r14, [rip + png_free]
	mov rbx, rdi
	mov qword ptr [rax], 0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L152fc0:
	mov r15, qword ptr [rsi]
	mov rdi, rbx
	call r14
	mov rsi, r15
	test r15, r15
	jne .L152fc0
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
.L152fdb:
	ret
	int3
	int3
	int3
	int3
	.globl inside_152fe0
inside_152fe0:
	mov rax, rdi
	movzx edi, ax
	shr eax, 16
	cmp rdx, 1
	jne .L153031
	movzx ecx, byte ptr [rsi]
	movabs rsi, -4293984256
	lea rdx, [rdi + rcx]
	lea rcx, [rdi + rcx - 65521]
	cmp rdx, 65521
	cmovb rcx, rdx
	add rax, rcx
	mov rdx, rax
	shl rdx, 16
	add rsi, rdx
	cmp rax, 65521
	cmovb rsi, rdx
	or rsi, rcx
	mov rax, rsi
	ret
.L153031:
	test rsi, rsi
	je .L1530a1
	mov rcx, rdx
	cmp rdx, 16
	jae .L1530a7
	test rcx, rcx
	je .L153063
	xor edx, edx
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L153050:
	movzx r8d, byte ptr [rsi + rdx]
	inc rdx
	add rdi, r8
	add rax, rdi
	cmp rcx, rdx
	jne .L153050
.L153063:
	movabs rsi, 4223091239536077
	mov rdx, rax
	lea rcx, [rdi - 65521]
	cmp rdi, 65521
	mulx rdx, rdx, rsi
	mov esi, eax
	cmovb rcx, rdi
	sub esi, edx
	shr esi
	add esi, edx
	shr esi, 15
	imul edx, esi, 65521
	sub eax, edx
	shl eax, 16
	or rax, rcx
	ret
.L1530a1:
	mov eax, 1
	ret
.L1530a7:
	cmp rcx, 5552
	jb .L153210
	movabs r8, 4223091239536077
	.byte 0x66,0x90
.L1530c0:
	add rcx, -5552
	xor edx, edx
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1530d0:
	movzx r9d, byte ptr [rsi + rdx]
	add r9, rdi
	movzx edi, byte ptr [rsi + rdx + 1]
	add rax, r9
	add rdi, r9
	movzx r9d, byte ptr [rsi + rdx + 2]
	add rax, rdi
	add r9, rdi
	movzx edi, byte ptr [rsi + rdx + 3]
	add rax, r9
	add rdi, r9
	movzx r9d, byte ptr [rsi + rdx + 4]
	add rax, rdi
	add r9, rdi
	movzx edi, byte ptr [rsi + rdx + 5]
	add rax, r9
	add rdi, r9
	movzx r9d, byte ptr [rsi + rdx + 6]
	add rax, rdi
	add r9, rdi
	movzx edi, byte ptr [rsi + rdx + 7]
	add rax, r9
	add rdi, r9
	movzx r9d, byte ptr [rsi + rdx + 8]
	add rax, rdi
	add r9, rdi
	movzx edi, byte ptr [rsi + rdx + 9]
	add rax, r9
	add rdi, r9
	movzx r9d, byte ptr [rsi + rdx + 10]
	add rax, rdi
	add r9, rdi
	movzx edi, byte ptr [rsi + rdx + 11]
	add rax, r9
	add rdi, r9
	movzx r9d, byte ptr [rsi + rdx + 12]
	add rax, rdi
	add r9, rdi
	movzx edi, byte ptr [rsi + rdx + 13]
	add rax, r9
	add rdi, r9
	movzx r9d, byte ptr [rsi + rdx + 14]
	add rax, rdi
	add r9, rdi
	movzx edi, byte ptr [rsi + rdx + 15]
	add rdx, 16
	add rax, r9
	add rdi, r9
	add rax, rdi
	cmp edx, 5552
	jne .L1530d0
	mov rdx, rdi
	mov r9, rdi
	add rsi, 5552
	mulx rdx, rdx, r8
	sub r9, rdx
	shr r9
	add r9, rdx
	shr r9, 15
	imul rdx, r9, 65521
	mov r9, rax
	sub rdi, rdx
	mov rdx, rax
	mulx rdx, rdx, r8
	sub r9, rdx
	shr r9
	add r9, rdx
	shr r9, 15
	imul rdx, r9, 65521
	sub rax, rdx
	cmp rcx, 5551
	ja .L1530c0
	test rcx, rcx
	je .L15332e
	cmp rcx, 16
	jb .L1532c6
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L153210:
	movzx edx, byte ptr [rsi]
	add rcx, -16
	add rdx, rdi
	movzx edi, byte ptr [rsi + 1]
	add rax, rdx
	add rdi, rdx
	movzx edx, byte ptr [rsi + 2]
	add rax, rdi
	add rdx, rdi
	movzx edi, byte ptr [rsi + 3]
	add rax, rdx
	add rdi, rdx
	movzx edx, byte ptr [rsi + 4]
	add rax, rdi
	add rdx, rdi
	movzx edi, byte ptr [rsi + 5]
	add rax, rdx
	add rdi, rdx
	movzx edx, byte ptr [rsi + 6]
	add rax, rdi
	add rdx, rdi
	movzx edi, byte ptr [rsi + 7]
	add rax, rdx
	add rdi, rdx
	movzx edx, byte ptr [rsi + 8]
	add rax, rdi
	add rdx, rdi
	movzx edi, byte ptr [rsi + 9]
	add rax, rdx
	add rdi, rdx
	movzx edx, byte ptr [rsi + 10]
	add rax, rdi
	add rdx, rdi
	movzx edi, byte ptr [rsi + 11]
	add rax, rdx
	add rdi, rdx
	movzx edx, byte ptr [rsi + 12]
	add rax, rdi
	add rdx, rdi
	movzx edi, byte ptr [rsi + 13]
	add rax, rdx
	add rdi, rdx
	movzx edx, byte ptr [rsi + 14]
	add rax, rdi
	add rdx, rdi
	movzx edi, byte ptr [rsi + 15]
	add rsi, 16
	add rax, rdx
	add rdi, rdx
	add rax, rdi
	cmp rcx, 15
	ja .L153210
	test rcx, rcx
	je .L1532e3
.L1532c6:
	xor edx, edx
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1532d0:
	movzx r8d, byte ptr [rsi + rdx]
	inc rdx
	add rdi, r8
	add rax, rdi
	cmp rcx, rdx
	jne .L1532d0
.L1532e3:
	movabs rcx, 4223091239536077
	mov rdx, rdi
	mov rsi, rdi
	mulx rdx, rdx, rcx
	sub rsi, rdx
	shr rsi
	add rsi, rdx
	shr rsi, 15
	imul rdx, rsi, 65521
	sub rdi, rdx
	mov rdx, rax
	mulx rcx, rcx, rcx
	sub rdx, rcx
	shr rdx
	add rdx, rcx
	shr rdx, 15
	imul rcx, rdx, 65521
	sub rax, rcx
.L15332e:
	shl rax, 16
	or rax, rdi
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
	.size png_free_buffer_list, . - png_free_buffer_list
.endif
