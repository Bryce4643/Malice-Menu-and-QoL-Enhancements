// The exact code of menu/integrity.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Hashes the protected image a piece per call and reports when done.
.ifndef FROM_C_hash_image_in_steps
	.section .text.hash_image_in_steps,"ax",@progbits
	.globl hash_image_in_steps
	.type hash_image_in_steps,@function
hash_image_in_steps:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	lea rax, [rip + sealed_image_range]
	mov r14d, esi
	lea r15, [rip + memset]
	lea rsi, [rip + integrity_data_222455]
	mov rbx, rdi
	lea rdi, [rip + integrity_data_31d79c]
	mov ecx, dword ptr [rax]
	mov r13d, dword ptr [rax + 4]
	test r13, r13
	mov ecx, ecx
	sete dl
	sub rsi, r15
	cmp rcx, rsi
	setb sil
	sub rdi, r15
	or sil, dl
	lea rdx, [r13 + rcx]
	cmp rdx, rdi
	seta dl
	or dl, sil
	cmp dl, 1
	jne .Le0010
	mov esi, dword ptr [rax]
	push 8
	pop rdi
	call flag_integrity_failure
	xor eax, eax
	jmp .Le0078
.Le0010:
	add r15, rcx
	cmp dword ptr [rbx + 116], 0
	je .Le001e
	mov eax, dword ptr [rbx + 112]
	jmp .Le0036
.Le001e:
	mov rdi, rbx
	call sha256_init
	movabs rax, 4294967296
	mov qword ptr [rbx + 112], rax
	xor eax, eax
.Le0036:
	mov r12d, r13d
	mov rdi, rbx
	sub r12d, eax
	mov eax, eax
	cmp r12d, r14d
	cmovae r12d, r14d
	add r15, rax
	mov rsi, r15
	mov rdx, r12
	call sha256_update
	add r12d, dword ptr [rbx + 112]
	xor eax, eax
	mov dword ptr [rbx + 112], r12d
	cmp r12d, r13d
	jb .Le0078
	lea rsi, [rbx + 120]
	mov rdi, rbx
	call sha256_final
	and dword ptr [rbx + 116], 0
	push 1
	pop rax
.Le0078:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size hash_image_in_steps, . - hash_image_in_steps
.endif

// Checks the seal record against the loader's values and flags a mismatch.
.ifndef FROM_C_verify_seal_header
	.section .text.verify_seal_header,"ax",@progbits
	.globl verify_seal_header
	.type verify_seal_header,@function
verify_seal_header:
	xor ecx, ecx
	lea rdx, [rip + integrity_seal_magic]
	xor eax, eax
.Le0092:
	cmp rcx, 16
	je .Le00a1
	or al, byte ptr [rcx + rdx + 40]
	inc rcx
	jmp .Le0092
.Le00a1:
	mov ecx, dword ptr [rip + integrity_seal_magic]
	cmp ecx, 1279346003
	jne .Le00f0
	mov ecx, dword ptr [rip + integrity_seal_version]
	cmp ecx, 1
	jne .Le00f0
	cmp dword ptr [rip + integrity_check_count], 0
	je .Le00f0
	mov ecx, dword ptr [rip + integrity_check_count]
	cmp ecx, 8
	ja .Le00f0
	test al, al
	je .Le00f0
	movabs rax, 627065225600
	mov ecx, dword ptr [rax]
	cmp ecx, 1414743380
	jne .Le00f1
	mov ecx, dword ptr [rax + 4]
	not ecx
	test cl, 3
	jne .Le00f1
.Le00f0:
	ret
.Le00f1:
	mov ecx, dword ptr [rax]
	mov esi, dword ptr [rax + 4]
	shl rcx, 32
	or rsi, rcx
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size verify_seal_header, . - verify_seal_header
.endif

// Logs a seal check state once and marks the menu as failed.
.ifndef FROM_C_flag_integrity_failure
	.section .text.flag_integrity_failure,"ax",@progbits
	.globl flag_integrity_failure
	.type flag_integrity_failure,@function
flag_integrity_failure:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov eax, dword ptr [rip + integrity_int_2d3b88]
	mov ebx, edi
	bt eax, edi
	jb .Le0138
	mov rdx, rsi
	push 1
	pop rcx
	shlx ecx, ecx, ebx
	lea rdi, [rip + aStUX]
	mov esi, ebx
	or eax, ecx
	mov dword ptr [rip + integrity_int_2d3b88], eax
	xor eax, eax
	call write_log_line
.Le0138:
	mov eax, dword ptr [rip + integrity_seal_magic]
	cmp eax, 1279346003
	jne .Le019a
	mov eax, dword ptr [rip + integrity_seal_version]
	cmp eax, 1
	jne .Le019a
	cmp dword ptr [rip + integrity_check_count], 0
	je .Le019a
	mov eax, dword ptr [rip + integrity_check_count]
	cmp eax, 8
	ja .Le019a
	cmp dword ptr [rip + integrity_failure_code], 0
	jne .Le019a
	mov dword ptr [rip + integrity_failure_code], ebx
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .Le0194
	mov dword ptr [rip + has_integrity_block_override], 1
	mov eax, dword ptr [rip + menu_frame_counter]
	inc eax
	mov dword ptr [rip + integrity_block_frame], eax
.Le0194:
	inc dword ptr [rip + game_native_call_count]
.Le019a:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size flag_integrity_failure, . - flag_integrity_failure
.endif

// Sets up a new SHA-256 state.
.ifndef FROM_C_sha256_init
	.section .text.sha256_init,"ax",@progbits
	.globl sha256_init
	.type sha256_init,@function
sha256_init:
	vmovaps ymm0, ymmword ptr [rip + integrity_block_244da0]
	and qword ptr [rdi], 0
	and dword ptr [rdi + 104], 0
	vmovups ymmword ptr [rdi + 8], ymm0
	vzeroupper
	ret
	.size sha256_init, . - sha256_init
.endif

// Adds bytes to a SHA-256 hash, block by block.
.ifndef FROM_C_sha256_update
	.section .text.sha256_update,"ax",@progbits
	.globl sha256_update
	.type sha256_update,@function
sha256_update:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 264
	add qword ptr [rdi], rdx
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	lea r13, [rip + integrity_data_266440]
.Le01e1:
	test rbx, rbx
	je .Le0380
	mov edi, dword ptr [r15 + 104]
	push 64
	pop rax
	mov r12d, eax
	lea rax, [r15 + 40]
	mov rsi, r14
	sub r12d, edi
	cmp rbx, r12
	cmovb r12, rbx
	add rdi, rax
	mov rdx, r12
	vzeroupper
	call memcpy
	mov eax, dword ptr [r15 + 104]
	add r14, r12
	sub rbx, r12
	add eax, r12d
	mov dword ptr [r15 + 104], eax
	cmp eax, 64
	jne .Le01e1
	xor eax, eax
.Le022b:
	cmp rax, 16
	je .Le0244
	mov ecx, dword ptr [r15 + 4*rax + 40]
	movbe dword ptr [rbp + 4*rax - 304], ecx
	inc rax
	jmp .Le022b
.Le0244:
	push 16
	pop rax
.Le0247:
	cmp rax, 64
	je .Le029d
	mov ecx, dword ptr [rbp + 4*rax - 364]
	mov edx, dword ptr [rbp + 4*rax - 312]
	rorx esi, ecx, 7
	rorx edi, ecx, 18
	shr ecx, 3
	xor edi, esi
	rorx esi, edx, 17
	xor ecx, edi
	add ecx, dword ptr [rbp + 4*rax - 368]
	rorx edi, edx, 19
	shr edx, 10
	add ecx, dword ptr [rbp + 4*rax - 332]
	xor edi, esi
	xor edx, edi
	add ecx, edx
	mov dword ptr [rbp + 4*rax - 304], ecx
	inc rax
	jmp .Le0247
.Le029d:
	vmovdqu ymm0, ymmword ptr [r15 + 8]
	xor eax, eax
	vmovdqa ymm1, ymm0
.Le02a9:
	cmp rax, 256
	je .Le036c
	vextracti128 xmm2, ymm1, 1
	vpextrd r10d, xmm1, 1
	vmovd r12d, xmm1
	vpshufd xmm4, xmm1, 255
	vmovd ecx, xmm2
	vpextrd edi, xmm2, 2
	mov r9d, r10d
	rorx r11d, r12d, 22
	rorx edx, ecx, 6
	rorx esi, ecx, 11
	rorx r8d, ecx, 25
	andn edi, ecx, edi
	xor esi, edx
	xor r8d, esi
	vpextrd esi, xmm2, 1
	and esi, ecx
	vpextrd ecx, xmm2, 3
	or edi, esi
	rorx esi, r12d, 2
	add ecx, edi
	rorx edi, r12d, 13
	add ecx, r8d
	vpextrd r8d, xmm1, 2
	add ecx, dword ptr [rax + r13]
	xor edi, esi
	vpshufd ymm1, ymm1, 144
	add ecx, dword ptr [rbp + rax - 304]
	xor r11d, edi
	add rax, 4
	xor r9d, r8d
	and r10d, r8d
	and r9d, r12d
	xor r10d, r9d
	add r10d, r11d
	vmovd xmm2, ecx
	vmovd xmm3, r10d
	vpbroadcastd ymm2, xmm2
	vinserti128 ymm3, ymm3, xmm4, 1
	vpaddd ymm2, ymm2, ymm3
	vpblendd ymm1, ymm1, ymm2, 17
	jmp .Le02a9
.Le036c:
	vpaddd ymm0, ymm1, ymm0
	vmovdqu ymmword ptr [r15 + 8], ymm0
	and dword ptr [r15 + 104], 0
	jmp .Le01e1
.Le0380:
	add rsp, 264
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size sha256_update, . - sha256_update
.endif

// Pads the SHA-256 hash and writes the digest.
.ifndef FROM_C_sha256_final
	.section .text.sha256_final,"ax",@progbits
	.globl sha256_final
	.type sha256_final,@function
sha256_final:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13, qword ptr [rdi]
	lea r15, [rbp - 41]
	mov rbx, rsi
	mov r14, rdi
	mov byte ptr [r15], -128
	push 1
	pop r12
	mov rsi, r15
	mov rdx, r12
	call sha256_update
	mov byte ptr [r15], 0
.Le03ca:
	cmp dword ptr [r14 + 104], 56
	je .Le03e1
	mov rdi, r14
	mov rsi, r15
	mov rdx, r12
	call sha256_update
	jmp .Le03ca
.Le03e1:
	shl r13, 3
	push 56
	pop rax
	lea rcx, [rbp - 49]
.Le03ec:
	cmp rax, -8
	je .Le0402
	shrx rdx, r13, rax
	add rax, -8
	mov byte ptr [rcx], dl
	inc rcx
	jmp .Le03ec
.Le0402:
	lea rsi, [rbp - 49]
	push 8
	pop rdx
	mov rdi, r14
	call sha256_update
	xor eax, eax
.Le0413:
	cmp rax, 8
	je .Le0441
	mov cl, byte ptr [r14 + 4*rax + 11]
	mov byte ptr [rbx + 4*rax], cl
	mov cl, byte ptr [r14 + 4*rax + 10]
	mov byte ptr [rbx + 4*rax + 1], cl
	mov cl, byte ptr [r14 + 4*rax + 9]
	mov byte ptr [rbx + 4*rax + 2], cl
	mov cl, byte ptr [r14 + 4*rax + 8]
	mov byte ptr [rbx + 4*rax + 3], cl
	inc rax
	jmp .Le0413
.Le0441:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size sha256_final, . - sha256_final
.endif

// Returns a part of the decrypted text block, or empty when it is wrong.
.ifndef FROM_C_get_protected_string
	.section .text.get_protected_string,"ax",@progbits
	.globl get_protected_string
	.type get_protected_string,@function
get_protected_string:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov eax, dword ptr [rip + protected_block_state]
	cmp eax, 1
	jne .L150268
	lea rbx, [rip + protected_string_block]
	mov r14d, edi
	mov rdi, rbx
	call hash_protected_block
	cmp eax, 2270600565
	jne .L150271
	mov eax, r14d
	add rbx, rax
	jmp .L150290
.L150268:
	lea rbx, [rip + data_265828]
	jmp .L150290
.L150271:
	call decrypt_protected_block
	mov eax, dword ptr [rip + protected_block_state]
	mov ecx, r14d
	add rbx, rcx
	lea rcx, [rip + data_265828]
	cmp eax, 1
	cmovne rbx, rcx
.L150290:
	mov rax, rbx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_protected_string, . - get_protected_string
.endif

// Computes the FNV hash of the 112-byte text block.
.ifndef FROM_C_hash_protected_block
	.section .text.hash_protected_block,"ax",@progbits
	.globl hash_protected_block
	.type hash_protected_block,@function
hash_protected_block:
	mov eax, 2166136261
	xor ecx, ecx
.L1502b4:
	cmp rcx, 112
	je .L1502cb
	movzx edx, byte ptr [rdi + rcx]
	inc rcx
	xor eax, edx
	imul eax, eax, 16777619
	jmp .L1502b4
.L1502cb:
	ret
	.size hash_protected_block, . - hash_protected_block
.endif

// Decrypts the built-in text block and verifies its hash.
.ifndef FROM_C_decrypt_protected_block
	.section .text.decrypt_protected_block,"ax",@progbits
	.globl decrypt_protected_block
	.type decrypt_protected_block,@function
decrypt_protected_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	lea rcx, [rip + sealed_image_range]
	xor eax, eax
.L1502e9:
	cmp rax, 112
	je .L1502ff
	mov dl, byte ptr [rcx + rax + 8]
	mov byte ptr [rbp + rax - 192], dl
	inc rax
	jmp .L1502e9
.L1502ff:
	xor r13d, r13d
	push 40
	pop r14
	lea r15, [rbp - 224]
	mov r12d, 1280985905
	lea rbx, [rip + protected_block_key]
.L15031a:
	cmp r13, 112
	je .L15038f
	test r13b, 31
	jne .L150375
	xor eax, eax
.L150328:
	cmp rax, 32
	je .L15033a
	mov cl, byte ptr [rax + rbx]
	mov byte ptr [rbp + rax - 80], cl
	inc rax
	jmp .L150328
.L15033a:
	mov eax, r13d
	lea rcx, [rbp - 44]
	xor edx, edx
	shr eax, 5
.L150346:
	cmp rdx, 32
	je .L150366
	shrx esi, eax, edx
	mov byte ptr [rcx - 4], sil
	shrx esi, r12d, edx
	add rdx, 8
	mov byte ptr [rcx], sil
	inc rcx
	jmp .L150346
.L150366:
	lea rdi, [rbp - 80]
	mov rsi, r14
	mov rdx, r15
	call compute_keyed_digest
.L150375:
	mov eax, r13d
	and eax, 31
	mov al, byte ptr [rbp + rax - 224]
	xor byte ptr [rbp + r13 - 192], al
	inc r13
	jmp .L15031a
.L15038f:
	lea rdi, [rbp - 192]
	call hash_protected_block
	mov ebx, eax
	cmp eax, 2270600565
	je .L1503fd
	xor ecx, ecx
	mov dl, 94
.L1503a8:
	cmp rcx, 112
	je .L1503d3
	cmp rcx, 41
	jae .L1503b8
	xor eax, eax
	jmp .L1503c7
.L1503b8:
	movzx eax, byte ptr [rbp + rcx - 192]
	div dl
	movzx eax, ah
	add al, 33
.L1503c7:
	mov byte ptr [rbp + rcx - 192], al
	inc rcx
	jmp .L1503a8
.L1503d3:
	xor eax, eax
	lea rcx, [rip + a3gpzI]
.L1503dc:
	cmp rax, 6
	je .L1503f3
	movzx edx, byte ptr [rax + rcx]
	inc rax
	mov byte ptr [rbp + rdx - 192], 0
	jmp .L1503dc
.L1503f3:
	push 5
	pop rdi
	xor esi, esi
	call flag_integrity_failure
.L1503fd:
	xor eax, eax
	lea rcx, [rip + protected_string_block]
.L150406:
	cmp rax, 112
	je .L15041b
	mov dl, byte ptr [rbp + rax - 192]
	mov byte ptr [rax + rcx], dl
	inc rax
	jmp .L150406
.L15041b:
	xor eax, eax
	cmp ebx, 2270600565
	setne al
	inc eax
	mov dword ptr [rip + protected_block_state], eax
	inc dword ptr [rip + game_native_call_count]
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size decrypt_protected_block, . - decrypt_protected_block
.endif

// Computes a digest of a short input with a fixed initial state.
.ifndef FROM_C_compute_keyed_digest
	.section .text.compute_keyed_digest,"ax",@progbits
	.globl compute_keyed_digest
	.type compute_keyed_digest,@function
compute_keyed_digest:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 112
	vmovaps ymm0, ymmword ptr [rip + integrity_block_244da0]
	lea r14, [rbp - 128]
	mov rbx, rdx
	mov rdx, rsi
	mov rsi, rdi
	and qword ptr [r14], 0
	and dword ptr [r14 + 104], 0
	mov rdi, r14
	vmovups ymmword ptr [r14 + 8], ymm0
	vzeroupper
	call sha256_update
	mov rdi, r14
	mov rsi, rbx
	call sha256_final
	add rsp, 112
	pop rbx
	pop r14
	pop rbp
	ret
	.size compute_keyed_digest, . - compute_keyed_digest
.endif

// Decodes a float from two rotated and XORed words.
.ifndef FROM_C_decode_obfuscated_float
	.section .text.decode_obfuscated_float,"ax",@progbits
	.globl decode_obfuscated_float
	.type decode_obfuscated_float,@function
decode_obfuscated_float:
	mov eax, edx
	mov eax, dword ptr [rdi + rax]
	ror eax, cl
	mov ecx, esi
	mov edx, dword ptr [rdi + rcx]
	xor edx, eax
	and eax, 15
	add eax, r8d
	mov ecx, eax
	rol edx, cl
	rorx eax, edx, 16
	not eax
	vmovd xmm0, eax
	ret
	.size decode_obfuscated_float, . - decode_obfuscated_float
.endif

// Unsure: checks a game object's state field equals 4.
.ifndef FROM_C_is_game_state_four
	.section .text.is_game_state_four,"ax",@progbits
	.globl is_game_state_four
	.type is_game_state_four,@function
is_game_state_four:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	xor ebx, ebx
	cmp byte ptr [GAME_B3A9500], 0
	je .L16438f
	mov edi, GAME_B3AB5C0
	call read_game_global_pointer
	test rax, rax
	je .L16438f
	mov eax, dword ptr [rax + 16]
	xor ebx, ebx
	cmp eax, 4
	sete bl
.L16438f:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_game_state_four, . - is_game_state_four
.endif

// Checks a field holds the menu's own address.
.ifndef FROM_C_is_object_hooked_by_menu
	.section .text.is_object_hooked_by_menu,"ax",@progbits
	.globl is_object_hooked_by_menu
	.type is_object_hooked_by_menu,@function
is_object_hooked_by_menu:
	movabs rcx, 627065228768
	xor eax, eax
	cmp qword ptr [rdi + 13200], rcx
	sete al
	ret
	.size is_object_hooked_by_menu, . - is_object_hooked_by_menu
.endif

// Unsure: returns true when flags show the game is paused or unavailable.
.ifndef FROM_C_is_game_busy_or_paused
	.section .text.is_game_busy_or_paused,"ax",@progbits
	.globl is_game_busy_or_paused
	.type is_game_busy_or_paused,@function
is_game_busy_or_paused:
	push 1
	pop rax
	cmp qword ptr [rdi], 0
	je .L1a0429
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L1a042a
.L1a0429:
	ret
.L1a042a:
	cmp dword ptr [rip + game_blocking_state_flags], 0
	jne .L1a0429
	mov rcx, qword ptr [rip + game_world_state]
	cmp byte ptr [rcx + 10402], 0
	jne .L1a0429
	cmp dword ptr [rip + int_2f1784], 0
	jne .L1a0429
	xor eax, eax
	cmp dword ptr [rip + int_2f1788], 0
	setne al
	ret
	.size is_game_busy_or_paused, . - is_game_busy_or_paused
.endif

// Checks two game pointers point to the menu's functions.
.ifndef FROM_C_are_display_hooks_installed
	.section .text.are_display_hooks_installed,"ax",@progbits
	.globl are_display_hooks_installed
	.type are_display_hooks_installed,@function
are_display_hooks_installed:
	mov rcx, qword ptr [GAME_A7D8398]
	xor eax, eax
	lea rdx, [rip + hook_forced_values_reset]
	cmp rcx, rdx
	jne .L1b79b1
	mov rcx, qword ptr [GAME_A7D8428]
	lea rdx, [rip + hook_forced_values_update]
	xor eax, eax
	cmp rcx, rdx
	sete al
.L1b79b1:
	ret
	.size are_display_hooks_installed, . - are_display_hooks_installed
.endif

// Unsure: checks two stored settings against the wanted value.
.ifndef FROM_C_is_display_setting_stale
	.section .text.is_display_setting_stale,"ax",@progbits
	.globl is_display_setting_stale
	.type is_display_setting_stale,@function
is_display_setting_stale:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdi
	add rdi, 2056
	mov rbx, rsi
	call read_byte_or_int_field
	mov r15d, eax
	xor eax, eax
	cmp r15d, dword ptr [rbx + 4]
	jne .L1b9c73
	add r14, 7144
	mov rsi, rbx
	mov rdi, r14
	call read_byte_or_int_field
	mov ecx, eax
	xor eax, eax
	cmp ecx, r15d
	setne al
.L1b9c73:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size is_display_setting_stale, . - is_display_setting_stale
.endif

// Returns a loader capability bit when the option is on and offline.
.ifndef FROM_C_is_display_feature_allowed
	.section .text.is_display_feature_allowed,"ax",@progbits
	.globl is_display_feature_allowed
	.type is_display_feature_allowed,@function
is_display_feature_allowed:
	xor eax, eax
	test edi, edi
	je .L1b9cf7
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L1b9cf8
.L1b9cf7:
	ret
.L1b9cf8:
	mov eax, 263
	movabs rcx, 627065227316
	bextr eax, dword ptr [rcx], eax
	ret
	.size is_display_feature_allowed, . - is_display_feature_allowed
.endif

// Checks code, data and the option table lie in expected segments.
.ifndef FROM_C_verify_menu_integrity
	.section .text.verify_menu_integrity,"ax",@progbits
	.globl verify_menu_integrity
	.type verify_menu_integrity,@function
verify_menu_integrity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rcx, qword ptr [rip + integrity_long_2cd488]
	lea rax, [rip + integrity_data_31d79c]
	lea r12, [rip + memset]
	mov rdx, rax
	sub rdx, r12
	cmp rcx, rdx
	jae .L1c5c12
	push 1
	pop r14
	jmp .L1c5c2d
.L1c5c12:
	mov rcx, r12
	xor r14d, r14d
	sub rcx, rax
	add rcx, qword ptr [rip + integrity_long_2cd488]
	cmp rcx, 16384
	setae r14b
.L1c5c2d:
	lea rdi, [rip + memset]
	lea rsi, [rip + integrity_data_222455]
	sub rsi, rdi
	push 1
	pop rbx
	mov edx, ebx
	xor ecx, ecx
	call is_range_in_segment
	xor ecx, ecx
	test eax, eax
	lea rdi, [rip + verify_menu_integrity]
	sete cl
	lea r15d, [r14 + 2*rcx]
	push 1
	pop r14
	mov rsi, r14
	mov edx, ebx
	xor ecx, ecx
	call is_range_in_segment
	xor ecx, ecx
	test eax, eax
	sete cl
	xor edx, edx
	lea r13d, [r15 + 4*rcx]
	lea r15, [rip + sealed_image_range]
	mov ecx, ebx
	mov edi, dword ptr [r15]
	mov esi, dword ptr [r15 + 4]
	add rdi, r12
	call is_range_in_segment
	xor ecx, ecx
	test eax, eax
	sete cl
	lea r12d, [r13 + 8*rcx]
	push 2
	pop rdx
	mov rdi, r15
	mov esi, 128
	mov ecx, ebx
	mov r15d, edx
	call is_range_in_segment
	xor r13d, r13d
	test eax, eax
	lea rdi, [rip + integrity_seal_magic]
	mov esi, 488
	mov edx, r15d
	mov ecx, ebx
	sete r13b
	shl r13d, 4
	or r13d, r12d
	call is_range_in_segment
	xor r12d, r12d
	test eax, eax
	lea rdi, [rip + pointer_2381d0]
	mov esi, 6144
	mov ecx, ebx
	sete r12b
	xor edx, edx
	shl r12d, 5
	call is_range_in_segment
	xor r15d, r15d
	test eax, eax
	sete r15b
	xor eax, eax
	shl r15d, 6
	or r15d, r12d
	or r15d, r13d
.L1c5d0f:
	cmp rax, 256
	je .L1c5e20
	mov qword ptr [rbp - 48], rax
	imul rax, rax, 24
	lea rcx, [rip + pointer_2381d0]
	mov r12, qword ptr [rax + rcx]
	mov r13d, dword ptr [rax + rcx + 8]
	mov rdi, qword ptr [rax + rcx + 16]
	test rdi, rdi
	je .L1c5d58
	mov rsi, r14
	xor edx, edx
	mov ecx, ebx
	call is_range_in_segment
	mov ecx, r15d
	or ecx, 128
	test eax, eax
	cmove r15d, ecx
.L1c5d58:
	test r12, r12
	je .L1c5e14
	imul rsi, r13, 48
	mov rdi, r12
	xor edx, edx
	mov ecx, ebx
	call is_range_in_segment
	test eax, eax
	je .L1c5e0d
	mov eax, r13d
	sar eax, 31
	andn eax, eax, r13d
	xor r13d, r13d
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 56], r12
.L1c5d8f:
	cmp r13, qword ptr [rbp - 64]
	je .L1c5e14
	imul rcx, r13, 48
	mov rdx, qword ptr [r12 + rcx + 8]
	lea rax, [r12 + rcx]
	mov qword ptr [rbp - 96], rdx
	mov cl, byte ptr [r12 + rcx]
	cmp cl, 4
	jne .L1c5db9
	mov rax, qword ptr [rax + 40]
	mov qword ptr [rbp - 88], rax
	jmp .L1c5dc3
.L1c5db9:
	and qword ptr [rbp - 88], 0
	cmp cl, 3
	jne .L1c5dc7
.L1c5dc3:
	xor eax, eax
	jmp .L1c5dcb
.L1c5dc7:
	mov rax, qword ptr [rax + 40]
.L1c5dcb:
	xor r12d, r12d
	mov qword ptr [rbp - 80], rax
.L1c5dd2:
	cmp r12, 3
	je .L1c5e04
	mov rdi, qword ptr [rbp + 8*r12 - 96]
	test rdi, rdi
	je .L1c5dff
	mov rsi, r14
	xor edx, edx
	mov ecx, ebx
	call is_range_in_segment
	test eax, eax
	jne .L1c5dff
	mov eax, 512
	shlx eax, eax, r12d
	or r15d, eax
.L1c5dff:
	inc r12
	jmp .L1c5dd2
.L1c5e04:
	mov r12, qword ptr [rbp - 56]
	inc r13
	jmp .L1c5d8f
.L1c5e0d:
	or r15d, 256
.L1c5e14:
	mov rax, qword ptr [rbp - 48]
	inc rax
	jmp .L1c5d0f
.L1c5e20:
	test r15d, r15d
	je .L1c5e3e
	mov esi, r15d
	push 2
	pop rdi
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp flag_integrity_failure
.L1c5e3e:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size verify_menu_integrity, . - verify_menu_integrity
.endif

// Checks an address range lies in a segment with the right protection.
.ifndef FROM_C_is_range_in_segment
	.section .text.is_range_in_segment,"ax",@progbits
	.globl is_range_in_segment
	.type is_range_in_segment,@function
is_range_in_segment:
	xor eax, eax
	add rsi, rdi
	jb .L1c5ec8
	push rbp
	push r14
	push rbx
	lea r8, [rip + integrity_data_2cd308]
	xor eax, eax
	lea r10, [rip + memset]
	mov r9d, 1
	xor r11d, r11d
.L1c5e71:
	mov ebx, dword ptr [rip + integrity_check_count]
	cmp r11, rbx
	jae .L1c5ec4
	cmp r11, 7
	ja .L1c5ec4
	mov rbx, qword ptr [r8 + 16]
	mov r14, qword ptr [r8 + 32]
	mov ebp, dword ptr [r8]
	add rbx, r10
	add r14, rbx
	cmp ebp, 1
	jne .L1c5eb8
	mov ebp, dword ptr [r8 + 4]
	andn ebp, ebp, edx
	jne .L1c5eb8
	test dword ptr [r8 + 4], ecx
	jne .L1c5eb8
	cmp rdi, rbx
	jb .L1c5eb8
	cmp rsi, r14
	ja .L1c5eb8
	cmp r14, rbx
	jae .L1c5ec1
.L1c5eb8:
	inc r11
	add r8, 48
	jmp .L1c5e71
.L1c5ec1:
	mov eax, r9d
.L1c5ec4:
	pop rbx
	pop r14
	pop rbp
.L1c5ec8:
	ret
	.size is_range_in_segment, . - is_range_in_segment
.endif
