// The exact code of modhost/windows_crypto.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Returns the table of exported cryptography functions.
.ifndef FROM_C_get_bcrypt_export_table
	.section .text.get_bcrypt_export_table,"ax",@progbits
	.globl get_bcrypt_export_table
	.type get_bcrypt_export_table,@function
get_bcrypt_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_crypto_pointer_1f31d0]
	pop rbp
	ret
	lea rax, [rip + open_algorithm_provider]
	jmp inside_434d7
	lea rax, [rip + close_algorithm_provider]
	jmp inside_434d7
	.size get_bcrypt_export_table, . - get_bcrypt_export_table
.endif

// Table entry that forwards BCryptCreateHash to the common trampoline.
.ifndef FROM_C_BCryptCreateHash
	.section .text.BCryptCreateHash,"ax",@progbits
	.globl BCryptCreateHash
	.type BCryptCreateHash,@function
BCryptCreateHash:
	lea rax, [rip + create_hash_object]
	jmp call_function_with_windows_args
	lea rax, [rip + hash_data]
	jmp inside_434d7
	lea rax, [rip + finish_hash]
	jmp inside_434d7
	lea rax, [rip + destroy_hash_object]
	jmp inside_434d7
	.size BCryptCreateHash, . - BCryptCreateHash
.endif

// Table entry that forwards BCryptHash to the common trampoline.
.ifndef FROM_C_BCryptHash
	.section .text.BCryptHash,"ax",@progbits
	.globl BCryptHash
	.type BCryptHash,@function
BCryptHash:
	lea rax, [rip + compute_hash_one_shot]
	jmp call_function_with_windows_args
	lea rax, [rip + get_algorithm_property]
	jmp inside_434d7
	lea rax, [rip + generate_random_bytes]
	jmp inside_434d7
	.size BCryptHash, . - BCryptHash
.endif

// Fills a buffer with random bytes through ProcessPrng.
.ifndef FROM_C_SystemFunction036
	.section .text.SystemFunction036,"ax",@progbits
	.globl SystemFunction036
	.type SystemFunction036,@function
SystemFunction036:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 192
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov r14d, edx
	mov rbx, rcx
	cmp byte ptr [rip + windows_crypto_byte_3d82d8], 1
	jne .Lca783
	mov rax, qword ptr [rip + windows_crypto_long_3d82d0]
.Lca72c:
	mov edx, r14d
	mov rcx, rbx
	call rax
	test eax, eax
	setne al
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 192
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
.Lca783:
	lea rdi, [rip + aProcessprng]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_crypto_long_3d82d0], rax
	mov byte ptr [rip + windows_crypto_byte_3d82d8], 1
	jmp .Lca72c
	.size SystemFunction036, . - SystemFunction036
.endif

// Returns a fixed handle for SHA256 or RNG algorithm names.
.ifndef FROM_C_open_algorithm_provider
	.section .text.open_algorithm_provider,"ax",@progbits
	.globl open_algorithm_provider
	.type open_algorithm_provider,@function
open_algorithm_provider:
	push rbp
	mov rbp, rsp
	mov eax, 3221225485
	test rdi, rdi
	je .Lca834
	test rsi, rsi
	je .Lca834
	mov qword ptr [rdi], 0
	mov r8b, 83
	xor eax, eax
	lea rdx, [rip + aSha256]
.Lca7c9:
	movsx r8d, r8b
	cmp word ptr [rsi + 2*rax], r8w
	jne .Lca7f7
	mov r8b, byte ptr [rax + rdx + 1]
	inc rax
	cmp rax, 6
	jne .Lca7c9
	test cl, 8
	jne .Lca7f7
	cmp word ptr [rsi + 12], 0
	jne .Lca7f7
	lea rax, [rip + windows_crypto_data_3d82cc]
	jmp .Lca82f
.Lca7f7:
	mov r8b, 82
	xor ecx, ecx
	lea rdx, [rip + aRng]
	mov eax, 3221226021
.Lca808:
	movsx r8d, r8b
	cmp word ptr [rsi + 2*rcx], r8w
	jne .Lca834
	mov r8b, byte ptr [rcx + rdx + 1]
	inc rcx
	cmp rcx, 3
	jne .Lca808
	cmp word ptr [rsi + 6], 0
	jne .Lca834
	lea rax, [rip + windows_crypto_data_3d82cd]
.Lca82f:
	mov qword ptr [rdi], rax
	xor eax, eax
.Lca834:
	pop rbp
	ret
	.size open_algorithm_provider, . - open_algorithm_provider
.endif

// Does nothing and returns success.
.ifndef FROM_C_close_algorithm_provider
	.section .text.close_algorithm_provider,"ax",@progbits
	.globl close_algorithm_provider
	.type close_algorithm_provider,@function
close_algorithm_provider:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size close_algorithm_provider, . - close_algorithm_provider
.endif

// Checks the algorithm handle and starts a new hash.
.ifndef FROM_C_create_hash_object
	.section .text.create_hash_object,"ax",@progbits
	.globl create_hash_object
	.type create_hash_object,@function
create_hash_object:
	mov eax, 3221225485
	test rsi, rsi
	je inside_ca8d5
	lea rcx, [rip + windows_crypto_data_3d82cc]
	cmp rdi, rcx
	setne cl
	cmp rdi, 65
	setne dl
	test cl, dl
	.byte 0x75,0x71
	test r9d, r9d
	.byte 0x75,0x6c
	.size create_hash_object, . - create_hash_object
.endif

// Allocates a hash state with the SHA-256 start values.
.ifndef FROM_C_allocate_sha256_state
	.section .text.allocate_sha256_state,"ax",@progbits
	.globl allocate_sha256_state
	.type allocate_sha256_state,@function
allocate_sha256_state:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 104
	mov rbx, rsi
	mov edi, 104
	call malloc
	test rax, rax
	je .Lca8ca
	movups xmm0, xmmword ptr [rip + windows_crypto_block_1867d0]
	lea rsi, [rbp - 112]
	movaps xmmword ptr [rsi + 16], xmm0
	movups xmm0, xmmword ptr [rip + windows_crypto_block_1867c0]
	movaps xmmword ptr [rsi], xmm0
	xorps xmm0, xmm0
	movaps xmmword ptr [rsi + 32], xmm0
	movaps xmmword ptr [rsi + 48], xmm0
	movaps xmmword ptr [rsi + 64], xmm0
	movaps xmmword ptr [rsi + 80], xmm0
	mov ecx, 12
	mov rdi, rax
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	mov qword ptr [rax + 96], 0
	mov qword ptr [rbx], rax
	xor eax, eax
	jmp .Lca8cf
.Lca8ca:
	mov eax, 3221225495
.Lca8cf:
	add rsp, 104
	pop rbx
	pop rbp
	.globl inside_ca8d5
inside_ca8d5:
	ret
	.size allocate_sha256_state, . - allocate_sha256_state
.endif

// BCryptHashData: rejects a null hash handle, else feeds the data.
.ifndef FROM_C_hash_data
	.section .text.hash_data,"ax",@progbits
	.globl hash_data
	.type hash_data,@function
hash_data:
	test rdi, rdi
	.byte 0x74,0x0f
	.size hash_data, . - hash_data
.endif

// Feeds data into the hash and returns success.
.ifndef FROM_C_hash_data_checked
	.section .text.hash_data_checked,"ax",@progbits
	.globl hash_data_checked
	.type hash_data_checked,@function
hash_data_checked:
	push rbp
	mov rbp, rsp
	mov edx, edx
	call sha256_update
	xor eax, eax
	pop rbp
	ret
	.globl inside_ca8ea
inside_ca8ea:
	mov eax, 3221225480
	ret
	.size hash_data_checked, . - hash_data_checked
.endif

// Processes input bytes in 64-byte SHA-256 blocks.
.ifndef FROM_C_sha256_update
	.section .text.sha256_update,"ax",@progbits
	.globl sha256_update
	.type sha256_update,@function
sha256_update:
	test rdx, rdx
	je .Lcaafa
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 328
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	lea rax, [rdi + 32]
	mov qword ptr [rbp - 104], rax
	lea r13, [rbp - 76]
	mov rdi, qword ptr [rdi + 96]
.Lca926:
	and edi, 63
	mov r12d, 64
	sub r12, rdi
	cmp r12, rbx
	cmovae r12, rbx
	add rdi, qword ptr [rbp - 104]
	mov rsi, r14
	mov rdx, r12
	call memcpy_import
	movdqa xmm1, xmmword ptr [rip + windows_crypto_block_16bf00]
	mov rdi, qword ptr [r15 + 96]
	add rdi, r12
	mov qword ptr [r15 + 96], rdi
	test dil, 63
	jne .Lcaadd
	xor eax, eax
.Lca967:
	movdqu xmm0, xmmword ptr [r15 + 4*rax + 32]
	pshufb xmm0, xmm1
	movdqa xmmword ptr [rbp + 4*rax - 368], xmm0
	add rax, 4
	cmp rax, 16
	jne .Lca967
	mov qword ptr [rbp - 88], rbx
	mov qword ptr [rbp - 96], r14
	mov eax, 16
	mov edx, dword ptr [rbp - 368]
.Lca999:
	add edx, dword ptr [rbp + 4*rax - 396]
	mov ecx, dword ptr [rbp + 4*rax - 428]
	mov esi, ecx
	rol esi, 25
	mov r8d, ecx
	rol r8d, 14
	mov r9d, dword ptr [rbp + 4*rax - 376]
	xor r8d, esi
	mov esi, ecx
	shr esi, 3
	xor esi, r8d
	mov r8d, r9d
	rol r8d, 15
	add esi, edx
	mov edx, r9d
	rol edx, 13
	xor edx, r8d
	shr r9d, 10
	xor r9d, edx
	add r9d, esi
	mov dword ptr [rbp + 4*rax - 368], r9d
	inc rax
	mov edx, ecx
	cmp rax, 64
	jne .Lca999
	movups xmm0, xmmword ptr [r15]
	movdqu xmm1, xmmword ptr [r15 + 16]
	movaps xmmword ptr [rbp - 80], xmm0
	movdqa xmmword ptr [rbp - 64], xmm1
	mov edx, dword ptr [rbp - 80]
	mov esi, dword ptr [rbp - 64]
	xor eax, eax
	lea rbx, [rip + windows_crypto_data_1bc060]
.Lcaa17:
	mov ecx, esi
	rol ecx, 26
	mov r8d, esi
	rol r8d, 21
	xor r8d, ecx
	mov ecx, esi
	rol ecx, 7
	xor ecx, r8d
	mov r9d, dword ptr [rbp - 60]
	and r9d, esi
	not esi
	mov r8d, dword ptr [rbp - 56]
	and esi, r8d
	add esi, r9d
	add ecx, dword ptr [rbp - 52]
	add ecx, esi
	add ecx, dword ptr [rax + rbx]
	add ecx, dword ptr [rbp + rax - 368]
	mov esi, edx
	mov r10d, edx
	mov r11d, dword ptr [rbp - 76]
	mov r9d, dword ptr [rbp - 72]
	mov r14d, r9d
	xor r14d, r11d
	and r14d, edx
	rol edx, 30
	rol esi, 19
	xor esi, edx
	rol r10d, 10
	xor r10d, esi
	and r9d, r11d
	xor r9d, r14d
	add r9d, r10d
	movdqa xmm0, xmmword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 64]
	mov dword ptr [r13 + 24], r8d
	mov qword ptr [r13 + 16], rdx
	movdqu xmmword ptr [r13], xmm0
	mov esi, dword ptr [rbp - 64]
	add esi, ecx
	mov dword ptr [rbp - 64], esi
	add r9d, ecx
	mov dword ptr [rbp - 80], r9d
	add rax, 4
	mov edx, r9d
	cmp rax, 256
	jne .Lcaa17
	xor eax, eax
.Lcaab9:
	movdqu xmm0, xmmword ptr [r15 + 4*rax]
	paddd xmm0, xmmword ptr [rbp + 4*rax - 80]
	movdqu xmmword ptr [r15 + 4*rax], xmm0
	add rax, 4
	cmp rax, 8
	jne .Lcaab9
	mov r14, qword ptr [rbp - 96]
	mov rbx, qword ptr [rbp - 88]
.Lcaadd:
	add r14, r12
	sub rbx, r12
	jne .Lca926
	add rsp, 328
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.Lcaafa:
	ret
	.size sha256_update, . - sha256_update
.endif

// BCryptFinishHash: checks the handle and the 32-byte output size.
.ifndef FROM_C_finish_hash
	.section .text.finish_hash,"ax",@progbits
	.globl finish_hash
	.type finish_hash,@function
finish_hash:
	test rdi, rdi
	.byte 0x74,0x17
	mov eax, 3221225485
	cmp edx, 32
	.byte 0x75,0x0c
	.size finish_hash, . - finish_hash
.endif

// Writes the digest and returns success.
.ifndef FROM_C_finish_hash_checked
	.section .text.finish_hash_checked,"ax",@progbits
	.globl finish_hash_checked
	.type finish_hash_checked,@function
finish_hash_checked:
	push rbp
	mov rbp, rsp
	call sha256_final
	xor eax, eax
	pop rbp
	.globl inside_cab16
inside_cab16:
	ret
	.globl inside_cab17
inside_cab17:
	mov eax, 3221225480
	ret
	int3
	.size finish_hash_checked, . - finish_hash_checked
.endif

// Pads the message and writes the SHA-256 digest.
.ifndef FROM_C_sha256_final
	.section .text.sha256_final,"ax",@progbits
	.globl sha256_final
	.type sha256_final,@function
sha256_final:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rbx, rsi
	mov r14, rdi
	mov rax, qword ptr [rdi + 96]
	shl rax, 3
	bswap rax
	mov qword ptr [rbp - 40], rax
	lea rsi, [rbp - 26]
	mov byte ptr [rsi], -128
	mov byte ptr [rbp - 25], 0
	mov edx, 1
	call sha256_update
	mov eax, dword ptr [r14 + 96]
	and eax, 63
	cmp eax, 56
	je .Lcab81
	lea r15, [rbp - 25]
.Lcab65:
	mov edx, 1
	mov rdi, r14
	mov rsi, r15
	call sha256_update
	mov eax, dword ptr [r14 + 96]
	and eax, 63
	cmp eax, 56
	jne .Lcab65
.Lcab81:
	lea rsi, [rbp - 40]
	mov edx, 8
	mov rdi, r14
	call sha256_update
	xor eax, eax
.Lcab94:
	mov ecx, dword ptr [r14 + 4*rax]
	bswap ecx
	mov dword ptr [rbx + 4*rax], ecx
	inc rax
	cmp rax, 8
	jne .Lcab94
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size sha256_final, . - sha256_final
.endif

// Returns success for destroying a hash.
.ifndef FROM_C_destroy_hash_object
	.section .text.destroy_hash_object,"ax",@progbits
	.globl destroy_hash_object
	.type destroy_hash_object,@function
destroy_hash_object:
	push rbp
	mov rbp, rsp
	call free
	xor eax, eax
	pop rbp
	ret
	.size destroy_hash_object, . - destroy_hash_object
.endif

// BCryptHash: checks the algorithm and forwards to the one-step hash.
.ifndef FROM_C_compute_hash_one_shot
	.section .text.compute_hash_one_shot,"ax",@progbits
	.globl compute_hash_one_shot
	.type compute_hash_one_shot,@function
compute_hash_one_shot:
	lea rax, [rip + windows_crypto_data_3d82cc]
	cmp rdi, rax
	setne sil
	cmp rdi, 65
	setne dil
	mov eax, 3221225485
	test sil, dil
	.byte 0x75,0x5e
	test edx, edx
	.byte 0x75,0x5a
	.size compute_hash_one_shot, . - compute_hash_one_shot
.endif

// Hashes a whole buffer with SHA-256 in one step.
.ifndef FROM_C_sha256_hash_buffer
	.section .text.sha256_hash_buffer,"ax",@progbits
	.globl sha256_hash_buffer
	.type sha256_hash_buffer,@function
sha256_hash_buffer:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 112
	cmp dword ptr [rbp + 16], 32
	jne .Lcac34
	mov rbx, r9
	movups xmm0, xmmword ptr [rip + windows_crypto_block_1867d0]
	lea r14, [rbp - 128]
	movaps xmmword ptr [r14 + 16], xmm0
	movups xmm0, xmmword ptr [rip + windows_crypto_block_1867c0]
	movaps xmmword ptr [r14], xmm0
	mov qword ptr [r14 + 96], 0
	mov edx, r8d
	mov rdi, r14
	mov rsi, rcx
	call sha256_update
	mov rdi, r14
	mov rsi, rbx
	call sha256_final
	xor eax, eax
.Lcac34:
	add rsp, 112
	pop rbx
	pop r14
	pop rbp
	.globl inside_cac3c
inside_cac3c:
	ret
	.size sha256_hash_buffer, . - sha256_hash_buffer
.endif

// Returns digest length, object length or block length.
.ifndef FROM_C_get_algorithm_property
	.section .text.get_algorithm_property,"ax",@progbits
	.globl get_algorithm_property
	.type get_algorithm_property,@function
get_algorithm_property:
	push rbp
	mov rbp, rsp
	mov r10b, 72
	xor eax, eax
	lea r9, [rip + aHashdigestleng]
.Lcac4d:
	movsx r10d, r10b
	cmp word ptr [rsi + 2*rax], r10w
	jne .Lcac6d
	mov r10b, byte ptr [rax + r9 + 1]
	inc rax
	cmp rax, 16
	jne .Lcac4d
	cmp word ptr [rsi + 32], 0
	je .Lcacd2
.Lcac6d:
	mov r10b, 79
	xor eax, eax
	lea r9, [rip + aObjectlength]
.Lcac79:
	movsx r10d, r10b
	cmp word ptr [rsi + 2*rax], r10w
	jne .Lcac99
	mov r10b, byte ptr [rax + r9 + 1]
	inc rax
	cmp rax, 12
	jne .Lcac79
	cmp word ptr [rsi + 24], 0
	je .Lcacd9
.Lcac99:
	mov r11b, 72
	xor r9d, r9d
	lea r10, [rip + aHashblocklengt]
	mov eax, 3221225659
.Lcacab:
	movsx r11d, r11b
	cmp word ptr [rsi + 2*r9], r11w
	jne .Lcad0b
	mov r11b, byte ptr [r9 + r10 + 1]
	inc r9
	cmp r9, 15
	jne .Lcacab
	cmp word ptr [rsi + 30], 0
	jne .Lcad0b
	mov esi, 64
	jmp .Lcacde
.Lcacd2:
	mov esi, 32
	jmp .Lcacde
.Lcacd9:
	mov esi, 104
.Lcacde:
	test rdi, rdi
	je .Lcad06
	test r8, r8
	je .Lcacef
	mov dword ptr [r8], 4
.Lcacef:
	xor eax, eax
	test rdx, rdx
	je .Lcad0b
	mov eax, 3221225507
	cmp ecx, 4
	jb .Lcad0b
	mov dword ptr [rdx], esi
	xor eax, eax
	jmp .Lcad0b
.Lcad06:
	mov eax, 3221225659
.Lcad0b:
	pop rbp
	ret
	.size get_algorithm_property, . - get_algorithm_property
.endif

// BCryptGenRandom through ProcessPrng.
.ifndef FROM_C_generate_random_bytes
	.section .text.generate_random_bytes,"ax",@progbits
	.globl generate_random_bytes
	.type generate_random_bytes,@function
generate_random_bytes:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov r14d, edx
	mov rbx, rsi
	cmp byte ptr [rip + windows_crypto_byte_3d82d8], 1
	jne .Lcad4b
	mov rax, qword ptr [rip + windows_crypto_long_3d82d0]
.Lcad2e:
	mov edx, r14d
	mov rcx, rbx
	call rax
	xor ecx, ecx
	test eax, eax
	mov eax, 3221225659
	cmovne eax, ecx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
.Lcad4b:
	lea rdi, [rip + aProcessprng]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_crypto_long_3d82d0], rax
	mov byte ptr [rip + windows_crypto_byte_3d82d8], 1
	jmp .Lcad2e
	.size generate_random_bytes, . - generate_random_bytes
.endif

// Unsure: returns the table of exported functions that includes the random generator.
.ifndef FROM_C_get_random_export_table
	.section .text.get_random_export_table,"ax",@progbits
	.globl get_random_export_table
	.type get_random_export_table,@function
get_random_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_crypto_pointer_1f3f20]
	pop rbp
	ret
	int3
	lea rax, [rip + fill_pseudo_random_bytes]
	jmp inside_434d7
	lea rax, [rip + return_minus_one_stub_cfb87]
	jmp inside_434d7
	.size get_random_export_table, . - get_random_export_table
.endif

// Fills a buffer from a splitmix generator seeded by time counter and address.
.ifndef FROM_C_fill_pseudo_random_bytes
	.section .text.fill_pseudo_random_bytes,"ax",@progbits
	.globl fill_pseudo_random_bytes
	.type fill_pseudo_random_bytes,@function
fill_pseudo_random_bytes:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	mov rcx, qword ptr [rip + windows_crypto_long_3d9d30]
	test rcx, rcx
	jne .Lcfb22
	call get_game_tick_time
	mov ecx, eax
	shl rcx, 32
	rdtsc
	shl rdx, 32
	or rdx, rax
	xor rcx, r14
	xor rcx, rdx
	mov qword ptr [rip + windows_crypto_long_3d9d30], rcx
.Lcfb22:
	test rbx, rbx
	je .Lcfb7d
	xor eax, eax
	movabs rdx, -7046029254386353131
	movabs rsi, -4658895280553007687
	movabs rdi, -7723592293110705685
.Lcfb47:
	add rcx, rdx
	mov r8, rcx
	shr r8, 30
	xor r8, rcx
	imul r8, rsi
	mov r9, r8
	shr r9, 27
	xor r9, r8
	imul r9, rdi
	shr r9, 56
	mov byte ptr [r14 + rax], r9b
	inc rax
	cmp rbx, rax
	jne .Lcfb47
	mov qword ptr [rip + windows_crypto_long_3d9d30], rcx
.Lcfb7d:
	mov eax, 1
	pop rbx
	pop r14
	pop rbp
	ret
	.size fill_pseudo_random_bytes, . - fill_pseudo_random_bytes
.endif

// Unsure: stub that returns -1.
.ifndef FROM_C_return_minus_one_stub_cfb87
	.section .text.return_minus_one_stub_cfb87,"ax",@progbits
	.globl return_minus_one_stub_cfb87
	.type return_minus_one_stub_cfb87,@function
return_minus_one_stub_cfb87:
	push rbp
	mov rbp, rsp
	mov rax, -1
	pop rbp
	ret
	.size return_minus_one_stub_cfb87, . - return_minus_one_stub_cfb87
.endif
