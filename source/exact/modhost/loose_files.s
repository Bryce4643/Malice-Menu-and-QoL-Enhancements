// The exact code of modhost/loose_files.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Lowercases a path, turns backslashes into slashes and drops a trailing slash.
.ifndef FROM_C_normalize_file_path
	.section .text.normalize_file_path,"ax",@progbits
	.globl normalize_file_path
	.type normalize_file_path,@function
normalize_file_path:
	push rbp
	mov rbp, rsp
	mov cl, byte ptr [rdi]
	test cl, cl
	je .L37c5f
	inc rdi
	xor eax, eax
.L37c07:
	cmp cl, 92
	jne .L37c1c
.L37c0c:
	test rax, rax
	je .L37c40
	mov cl, 47
	cmp byte ptr [rsi + rax - 1], 47
	jne .L37c2e
	jmp .L37c42
.L37c1c:
	lea edx, [rcx - 65]
	cmp dl, 25
	ja .L37c29
	or cl, 32
	jmp .L37c2e
.L37c29:
	cmp cl, 47
	je .L37c0c
.L37c2e:
	lea rdx, [rax + 1]
	cmp rdx, 95
	ja .L37c69
	mov byte ptr [rsi + rax], cl
	mov rax, rdx
	jmp .L37c42
.L37c40:
	xor eax, eax
.L37c42:
	mov cl, byte ptr [rdi]
	inc rdi
	test cl, cl
	jne .L37c07
	test rax, rax
	je .L37c5f
	xor ecx, ecx
	cmp byte ptr [rsi + rax - 1], 47
	sete cl
	sub rax, rcx
	jmp .L37c61
.L37c5f:
	xor eax, eax
.L37c61:
	mov byte ptr [rsi + rax], 0
	mov al, 1
	jmp .L37c6b
.L37c69:
	xor eax, eax
.L37c6b:
	pop rbp
	ret
	.size normalize_file_path, . - normalize_file_path
.endif

// Returns the path and record of a mod file by index, from built-in or host file lists.
.ifndef FROM_C_get_mod_file_entry
	.section .text.get_mod_file_entry,"ax",@progbits
	.globl get_mod_file_entry
	.type get_mod_file_entry,@function
get_mod_file_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r14, rcx
	mov r15, rdx
	mov r12, rsi
	mov qword ptr [rbp - 80], rdi
	call strlen
	mov qword ptr [rbp - 56], rax
	call get_file_slot_table
	mov qword ptr [rbp - 48], rax
	mov ebx, dword ptr [r12]
	cmp ebx, 255
	jg .L37dfe
	mov qword ptr [rbp - 64], r15
	mov qword ptr [rbp - 88], r14
	mov r14, qword ptr [rbp - 48]
	mov r15, qword ptr [rbp - 56]
	mov qword ptr [rbp - 96], r12
.L37cc1:
	movsxd rax, ebx
	mov rcx, rax
	shl rcx, 7
	lea r13, [rcx + 8*rax]
	cmp byte ptr [r14 + r13], 0
	je .L37de9
	cmp dword ptr [r14 + r13 + 116], 0
	jne .L37de9
	add r13, r14
	mov rdi, r13
	mov rsi, qword ptr [rbp - 80]
	mov rdx, r15
	call strncmp
	test eax, eax
	jne .L37de9
	test r15, r15
	je .L37d17
	cmp byte ptr [r13 + r15], 47
	jne .L37de9
	add r13, r15
	inc r13
.L37d17:
	mov rdi, r13
	mov esi, 47
	call strchr
	test rax, rax
	je .L37e31
	sub rax, r13
	movsxd rbx, dword ptr [r12]
	test rbx, rbx
	mov r15, qword ptr [rbp - 56]
	jle .L37e0f
	mov qword ptr [rbp - 72], r13
	mov qword ptr [rbp - 104], rax
	inc rax
	mov qword ptr [rbp - 112], rax
	mov r13d, 1
	mov r12, r14
	xor r14d, r14d
.L37d5c:
	xor eax, eax
	cmp byte ptr [r12], 0
	je .L37dbf
	cmp dword ptr [r12 + 116], 0
	jne .L37dbf
	mov rdi, r12
	mov rsi, qword ptr [rbp - 80]
	mov rdx, r15
	call strncmp
	test eax, eax
	je .L37d84
.L37d80:
	xor eax, eax
	jmp .L37dbf
.L37d84:
	mov rdi, r12
	test r15, r15
	je .L37da9
	cmp byte ptr [r12 + r15], 47
	jne .L37d80
	mov rax, r14
	shl rax, 7
	lea rax, [rax + 8*r14]
	add rax, qword ptr [rbp - 48]
	lea rdi, [rax + r15]
	inc rdi
.L37da9:
	mov rsi, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 112]
	call strncmp
	mov r15, qword ptr [rbp - 56]
	test eax, eax
	sete al
.L37dbf:
	cmp r13, rbx
	jge .L37dd5
	inc r14
	inc r13
	add r12, 136
	test al, al
	je .L37d5c
.L37dd5:
	test al, al
	mov r12, qword ptr [rbp - 96]
	mov r14, qword ptr [rbp - 48]
	mov r13, qword ptr [rbp - 72]
	mov rax, qword ptr [rbp - 104]
	je .L37e0f
.L37de9:
	lea eax, [rbx + 1]
	mov dword ptr [r12], eax
	cmp ebx, 255
	mov ebx, eax
	jl .L37cc1
.L37dfe:
	xor eax, eax
.L37e00:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L37e0f:
	mov rbx, qword ptr [rbp - 64]
	mov rdi, rbx
	mov rsi, r13
	mov rdx, rax
	mov r14, rax
	call memcpy_import
	mov byte ptr [rbx + r14], 0
	mov eax, dword ptr [r12]
	xor edx, edx
	jmp .L37e69
.L37e31:
	mov rdi, r13
	call strlen
	mov r14, rax
	mov rbx, qword ptr [rbp - 64]
	mov rdi, rbx
	mov rsi, r13
	mov rdx, rax
	call memcpy_import
	mov byte ptr [rbx + r14], 0
	mov rdx, qword ptr [rbp - 48]
	movsxd rax, dword ptr [r12]
	mov rcx, rax
	shl rcx, 7
	lea rcx, [rcx + 8*rax]
	add rdx, rcx
.L37e69:
	mov rcx, qword ptr [rbp - 88]
	mov qword ptr [rcx], rdx
	inc eax
	mov dword ptr [r12], eax
	mov al, 1
	jmp .L37e00
	.size get_mod_file_entry, . - get_mod_file_entry
.endif

// Copies the fields of one loose file record by index.
.ifndef FROM_C_get_loose_file_info
	.section .text.get_loose_file_info,"ax",@progbits
	.globl get_loose_file_info
	.type get_loose_file_info,@function
get_loose_file_info:
	xor eax, eax
	test edi, edi
	js .L3b086
	cmp dword ptr [rip + loose_files_data_234590], edi
	jle .L3b086
	mov rcx, qword ptr [rip + loose_files_block_234580]
	test rcx, rcx
	je .L3b086
	movsxd rax, dword ptr [rip + loose_files_data_23458c]
	movsxd rdx, edi
	add rdx, rax
	imul rax, rdx, 112
	mov rdx, qword ptr [rcx + rax]
	mov edi, dword ptr [rcx + rax + 88]
	mov r8d, dword ptr [rcx + rax + 44]
	mov r9b, byte ptr [rcx + rax + 92]
	mov al, byte ptr [rcx + rax + 85]
	mov qword ptr [rsi], rdx
	mov dword ptr [rsi + 8], edi
	mov dword ptr [rsi + 12], r8d
	mov byte ptr [rsi + 16], r9b
	mov byte ptr [rsi + 17], al
	mov al, 1
.L3b086:
	ret
	.size get_loose_file_info, . - get_loose_file_info
.endif

// Searches the loose file records for a key and returns the paired value.
.ifndef FROM_C_find_loose_value_by_key
	.section .text.find_loose_value_by_key,"ax",@progbits
	.globl find_loose_value_by_key
	.type find_loose_value_by_key,@function
find_loose_value_by_key:
	movsxd rcx, dword ptr [rip + loose_files_data_234590]
	xor eax, eax
	test rcx, rcx
	jle .L3b0c0
	movsxd rdx, dword ptr [rip + loose_files_data_23458c]
	mov rsi, qword ptr [rip + loose_files_block_234580]
	imul r8, rdx, 112
	add rcx, rdx
	lea rsi, [r8 + rsi + 48]
.L3b0af:
	cmp dword ptr [rsi - 4], edi
	je .L3b0c1
	inc rdx
	add rsi, 112
	cmp rdx, rcx
	jl .L3b0af
.L3b0c0:
	ret
.L3b0c1:
	mov eax, dword ptr [rsi]
	ret
	.size find_loose_value_by_key, . - find_loose_value_by_key
.endif

// Takes a lock and runs the loose file update if nobody else holds it.
.ifndef FROM_C_run_loose_update_if_free
	.section .text.run_loose_update_if_free,"ax",@progbits
	.globl run_loose_update_if_free
	.type run_loose_update_if_free,@function
run_loose_update_if_free:
	mov ecx, 1
	xor eax, eax
	lock
	cmpxchg dword ptr [rip + loose_files_int_2345b8], ecx
	jne inside_3b2a7
	.size run_loose_update_if_free, . - run_loose_update_if_free
.endif

// Per tick work that keeps the replaced files in place in the game's table.
.ifndef FROM_C_update_loose_file_slots
	.section .text.update_loose_file_slots,"ax",@progbits
	.globl update_loose_file_slots
	.type update_loose_file_slots,@function
update_loose_file_slots:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	call ensure_loose_list_loaded
	test al, al
	je .L3b28f
	call apply_loose_files_if_any
	rdtsc
	mov r12d, dword ptr [rip + loose_files_data_23458c]
	test r12d, r12d
	jle .L3b28f
	mov r13b, byte ptr [rip + loose_files_byte_2345b5]
	mov rbx, rax
	shl rdx, 32
	inc r12d
	or rbx, rdx
.L3b122:
	test r13b, r13b
	je .L3b140
	rdtsc
	shl rdx, 32
	or rdx, rax
	sub rdx, rbx
	cmp rdx, 12582911
	ja .L3b28f
.L3b140:
	mov eax, dword ptr [rip + loose_files_data_234598]
	cmp eax, dword ptr [rip + loose_files_data_23458c]
	jl .L3b15a
	xor eax, eax
	mov dword ptr [rip + loose_files_data_234598], 0
.L3b15a:
	cdqe
	mov rcx, qword ptr [rip + loose_files_block_234580]
	xor edx, edx
	imul rax, rax, 112
	lea r15, [rcx + rax + 40]
	lea rdi, [rcx + rax]
	mov rsi, r15
	vzeroupper
	call read_game_record_checked
	mov dword ptr [r15 + 60], eax
	cmp eax, 2
	je .L3b28f
	cmp byte ptr [rip + loose_files_byte_2345b5], 0
	mov r14d, eax
	jne .L3b1a8
	mov byte ptr [rip + loose_files_byte_2345b5], 1
	call get_game_tick_time
	mov dword ptr [rip + loose_files_int_2345ac], eax
.L3b1a8:
	movsxd rax, dword ptr [rip + loose_files_data_234598]
	test r14d, r14d
	je .L3b1c1
	inc eax
	mov dword ptr [rip + loose_files_data_234598], eax
	jmp .L3b282
.L3b1c1:
	movsxd rcx, dword ptr [rip + loose_files_data_23458c]
	imul rax, rax, 112
	dec rcx
	mov dword ptr [rip + loose_files_data_23458c], ecx
	imul rcx, rcx, 112
	mov rdx, qword ptr [rip + loose_files_block_234580]
	vmovups ymm0, ymmword ptr [rdx + rax]
	vmovups ymm1, ymmword ptr [rdx + rax + 32]
	vmovups ymm2, ymmword ptr [rdx + rax + 64]
	vmovups ymm3, ymmword ptr [rdx + rax + 80]
	vmovups ymmword ptr [rbp - 80], ymm3
	vmovups ymmword ptr [rbp - 96], ymm2
	vmovups ymmword ptr [rbp - 128], ymm1
	vmovups ymmword ptr [rbp - 160], ymm0
	vmovups ymm0, ymmword ptr [rdx + rcx]
	vmovups ymm1, ymmword ptr [rdx + rcx + 32]
	vmovups ymm2, ymmword ptr [rdx + rcx + 64]
	vmovups ymm3, ymmword ptr [rdx + rcx + 80]
	vmovups ymmword ptr [rdx + rax + 80], ymm3
	vmovups ymmword ptr [rdx + rax + 64], ymm2
	vmovups ymmword ptr [rdx + rax + 32], ymm1
	vmovups ymmword ptr [rdx + rax], ymm0
	vmovups ymm0, ymmword ptr [rbp - 160]
	vmovups ymm1, ymmword ptr [rbp - 128]
	vmovups ymm2, ymmword ptr [rbp - 96]
	vmovups ymm3, ymmword ptr [rbp - 80]
	vmovups ymmword ptr [rdx + rcx + 64], ymm2
	vmovups ymmword ptr [rdx + rcx + 80], ymm3
	vmovups ymmword ptr [rdx + rcx + 32], ymm1
	vmovups ymmword ptr [rdx + rcx], ymm0
	vmovq xmm0, qword ptr [rip + loose_files_data_234590]
	vpsubd xmm0, xmm0, xmmword ptr [rip + block_16b0f0]
	vmovq qword ptr [rip + loose_files_data_234590], xmm0
.L3b282:
	dec r12d
	cmp r12d, 1
	jg .L3b122
.L3b28f:
	mov dword ptr [rip + loose_files_int_2345b8], 0
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_3b2a7
inside_3b2a7:
	vzeroupper
	ret
	.size update_loose_file_slots, . - update_loose_file_slots
.endif

// Loads the loose file list once and tells whether there are records.
.ifndef FROM_C_ensure_loose_list_loaded
	.section .text.ensure_loose_list_loaded,"ax",@progbits
	.globl ensure_loose_list_loaded
	.type ensure_loose_list_loaded,@function
ensure_loose_list_loaded:
	cmp byte ptr [rip + loose_files_byte_2345b4], 0
	.byte 0x74,0x0c
	cmp qword ptr [rip + loose_files_block_234580], 0
	setne al
	ret
	.size ensure_loose_list_loaded, . - ensure_loose_list_loaded
.endif

// Reads the loose file list, parses each line into a record and counts them.
.ifndef FROM_C_load_loose_file_list
	.section .text.load_loose_file_list,"ax",@progbits
	.globl load_loose_file_list
	.type load_loose_file_list,@function
load_loose_file_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov byte ptr [rip + loose_files_byte_2345b4], 1
	call get_game_tick_time
	mov dword ptr [rip + loose_files_int_2345ac], eax
	call read_loose_list_text
	mov r15, rax
	test rax, rax
	je .L3b465
	mov edi, 4096
	mov esi, 112
	call calloc
	mov qword ptr [rip + loose_files_block_234580], rax
	test rax, rax
	je .L3b470
	mov rdi, r15
	mov rbx, rax
	call strlen
	mov r12, rax
	inc r12
	mov rdi, r12
	call malloc
	mov r14, rax
	test rax, rax
	je .L3b342
	mov rdi, r14
	mov rsi, r15
	mov rdx, r12
	call memcpy_import
.L3b342:
	cmp byte ptr [r15], 0
	je .L3b47c
	xor r13d, r13d
.L3b34f:
	mov rdi, r15
	lea rsi, [rip + data_1632a9]
	vzeroupper
	call count_leading_delimiter_chars
	cmp byte ptr [r15 + rax], 0
	lea r12, [r15 + rax]
	je .L3b374
	mov byte ptr [r12], 0
	inc r12
.L3b374:
	xor eax, eax
.L3b376:
	mov cl, byte ptr [r15]
	lea edx, [rcx - 48]
	cmp dl, 10
	jb .L3b38d
	lea edx, [rcx - 97]
	cmp dl, 5
	jbe .L3b38d
	xor edx, edx
	jmp .L3b3c4
.L3b38d:
	xor edx, edx
.L3b38f:
	mov rsi, rdx
	movzx ecx, cl
	shl rsi, 4
	lea rdx, [rcx - 87]
	lea rdi, [rcx - 48]
	cmp cl, 58
	mov cl, byte ptr [r15 + 1]
	cmovb rdx, rdi
	inc r15
	or rdx, rsi
	lea esi, [rcx - 48]
	cmp sil, 10
	jb .L3b38f
	lea esi, [rcx - 97]
	cmp sil, 6
	jb .L3b38f
.L3b3c4:
	mov rsi, r15
	xor r15d, r15d
	cmp cl, 32
	mov qword ptr [rbp + rax - 80], rdx
	sete r15b
	add rax, 8
	add r15, rsi
	cmp rax, 40
	jne .L3b376
	cmp byte ptr [r15], 47
	jne .L3b44c
	test r14, r14
	je .L3b3fd
	mov rdi, r14
	mov rsi, r15
	call is_loose_list_name_matching
	test al, al
	jne .L3b44c
.L3b3fd:
	mov rcx, qword ptr [rbp - 64]
	vmovups xmm0, xmmword ptr [rbp - 56]
	movsxd rdx, r13d
	mov eax, dword ptr [rbp - 80]
	inc r13d
	imul rdx, rdx, 112
	shl rcx, 32
	or rcx, qword ptr [rbp - 72]
	mov qword ptr [rbx + rdx], r15
	mov dword ptr [rbx + rdx + 8], eax
	mov qword ptr [rbx + rdx + 16], rcx
	vmovups xmmword ptr [rbx + rdx + 24], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + rdx + 40], ymm0
	vmovups ymmword ptr [rbx + rdx + 64], ymm0
	mov qword ptr [rbx + rdx + 96], -1
	mov byte ptr [rbx + rdx + 104], 0
.L3b44c:
	cmp byte ptr [r12], 0
	je .L3b47f
	mov r15, r12
	cmp r13d, 4096
	jl .L3b34f
	jmp .L3b47f
.L3b465:
	mov qword ptr [rip + loose_files_block_234580], 0
.L3b470:
	mov rdi, r15
	call free
	xor eax, eax
	jmp .L3b49a
.L3b47c:
	xor r13d, r13d
.L3b47f:
	mov rdi, r14
	vzeroupper
	call free
	mov al, 1
	mov dword ptr [rip + loose_files_data_23458c], r13d
	mov dword ptr [rip + loose_files_data_234588], r13d
.L3b49a:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size load_loose_file_list, . - load_loose_file_list
.endif

// Runs the placing step only when there are records.
.ifndef FROM_C_apply_loose_files_if_any
	.section .text.apply_loose_files_if_any,"ax",@progbits
	.globl apply_loose_files_if_any
	.type apply_loose_files_if_any,@function
apply_loose_files_if_any:
	cmp dword ptr [rip + loose_files_data_234590], 0
	jle inside_3b5e0
	.size apply_loose_files_if_any, . - apply_loose_files_if_any
.endif

// Puts each loose file into the game's entry, retrying or swapping records that are not ready.
.ifndef FROM_C_place_loose_files
	.section .text.place_loose_files,"ax",@progbits
	.globl place_loose_files
	.type place_loose_files,@function
place_loose_files:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 112
	mov ebx, dword ptr [rip + loose_files_data_23458c]
.L3b4c7:
	movsxd rcx, ebx
	mov rax, qword ptr [rip + loose_files_block_234580]
	imul r14, rcx, 112
	lea rdi, [rax + r14 + 40]
	vzeroupper
	call is_asset_header_matching
	test al, al
	je .L3b4f9
	mov eax, dword ptr [rip + loose_files_data_23458c]
	mov ecx, dword ptr [rip + loose_files_data_234590]
	inc ebx
	jmp .L3b5ce
.L3b4f9:
	mov rcx, qword ptr [rip + loose_files_block_234580]
	movsxd rax, dword ptr [rip + loose_files_data_23458c]
	vmovups ymm0, ymmword ptr [rcx + r14]
	vmovups ymm1, ymmword ptr [rcx + r14 + 32]
	vmovups ymm2, ymmword ptr [rcx + r14 + 64]
	vmovups ymm3, ymmword ptr [rcx + r14 + 80]
	imul rdx, rax, 112
	inc eax
	vmovups ymmword ptr [rbp - 48], ymm3
	vmovups ymmword ptr [rbp - 64], ymm2
	vmovups ymmword ptr [rbp - 96], ymm1
	vmovups ymmword ptr [rbp - 128], ymm0
	vmovups ymm0, ymmword ptr [rcx + rdx]
	vmovups ymm1, ymmword ptr [rcx + rdx + 32]
	vmovups ymm2, ymmword ptr [rcx + rdx + 64]
	vmovups ymm3, ymmword ptr [rcx + rdx + 80]
	vmovups ymmword ptr [rcx + r14 + 80], ymm3
	vmovups ymmword ptr [rcx + r14 + 64], ymm2
	vmovups ymmword ptr [rcx + r14 + 32], ymm1
	vmovups ymmword ptr [rcx + r14], ymm0
	vmovups ymm0, ymmword ptr [rbp - 128]
	vmovups ymm1, ymmword ptr [rbp - 96]
	vmovups ymm2, ymmword ptr [rbp - 64]
	vmovups ymm3, ymmword ptr [rbp - 48]
	vmovups ymmword ptr [rcx + rdx + 80], ymm3
	vmovups ymmword ptr [rcx + rdx], ymm0
	vmovups ymmword ptr [rcx + rdx + 64], ymm2
	vmovups ymmword ptr [rcx + rdx + 32], ymm1
	mov dword ptr [rcx + rdx + 96], 4294967295
	mov dword ptr [rip + loose_files_data_23458c], eax
	vmovq xmm0, qword ptr [rip + loose_files_data_234590]
	vpaddd xmm0, xmm0, xmmword ptr [rip + block_16b0f0]
	vmovq qword ptr [rip + loose_files_data_234590], xmm0
	inc dword ptr [rip + loose_files_int_2345a0]
	cmp ebx, eax
	vmovd ecx, xmm0
	cmovle ebx, eax
.L3b5ce:
	add ecx, eax
	cmp ebx, ecx
	jl .L3b4c7
	add rsp, 112
	pop rbx
	pop r14
	pop rbp
	.globl inside_3b5e0
inside_3b5e0:
	vzeroupper
	ret
	.size place_loose_files, . - place_loose_files
.endif

// Reads something of the game safely and once notes a related flag.
.ifndef FROM_C_read_game_record_checked
	.section .text.read_game_record_checked,"ax",@progbits
	.globl read_game_record_checked
	.type read_game_record_checked,@function
read_game_record_checked:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rdi
	call request_streamed_asset
	mov ebx, eax
	cmp eax, 2
	je .L3b611
	cmp byte ptr [rip + loose_files_byte_2345bc], 0
	jne .L3b611
	mov rdi, qword ptr [r14]
	call install_present_vtable_hook
	mov byte ptr [rip + loose_files_byte_2345bc], al
.L3b611:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size read_game_record_checked, . - read_game_record_checked
.endif

// Thread that replaces game files before scripts run, watches them and logs progress.
.ifndef FROM_C_run_loose_files_thread
	.section .text.run_loose_files_thread,"ax",@progbits
	.globl run_loose_files_thread
	.type run_loose_files_thread,@function
run_loose_files_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 440
	mov ebx, 2
.L3b631:
	xor eax, eax
	lock
	cmpxchg dword ptr [rip + loose_files_int_2345b8], ebx
	je .L3b652
	cmp eax, 2
	je .L3b652
	xor edi, edi
	call sleep_or_keep_waiting
	test al, al
	jne .L3b631
	jmp .L3bbc0
.L3b652:
	cmp byte ptr [rip + loose_files_byte_2345b6], 0
	je .L3b67b
	mov rdi, qword ptr [rip + loose_files_block_234580]
	call free
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rip + loose_files_data_234598], ymm0
	vmovdqu ymmword ptr [rip + loose_files_block_234580], ymm0
.L3b67b:
	mov bl, byte ptr [rip + loose_files_byte_2345b4]
	vzeroupper
	call ensure_loose_list_loaded
	test al, al
	je .L3b6cd
	test bl, bl
	je .L3b748
	call apply_loose_files_if_any
	mov ecx, dword ptr [rip + loose_files_data_23458c]
	test ecx, ecx
	jle .L3b6e6
	mov rax, qword ptr [rip + loose_files_block_234580]
	imul rcx, rcx, 112
	xor edx, edx
	xor r14d, r14d
.L3b6b4:
	xor esi, esi
	cmp dword ptr [rax + rdx + 100], 1
	sete sil
	add rdx, 112
	add r14d, esi
	cmp rcx, rdx
	jne .L3b6b4
	jmp .L3b6e9
.L3b6cd:
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rip + loose_files_data_234598], ymm0
	vmovdqu ymmword ptr [rip + loose_files_block_234580], ymm0
	jmp .L3bbc0
.L3b6e6:
	xor r14d, r14d
.L3b6e9:
	call get_game_tick_time
	mov r10d, dword ptr [rip + loose_files_data_23458c]
	sub eax, dword ptr [rip + loose_files_int_2345ac]
	mov r8d, dword ptr [rip + loose_files_data_234594]
	mov r9d, dword ptr [rip + loose_files_data_234588]
	mov r11d, dword ptr [rip + loose_files_int_2345a0]
	sub r10d, r14d
	sub rsp, 8
	lea rbx, [rbp - 480]
	mov ecx, eax
	lea rdx, [rip + aLooseFilesBefo]
	mov esi, 160
	xor eax, eax
	mov rdi, rbx
	push r11
	push r10
	push r14
	call measure_text_length_import
	add rsp, 32
	mov rdi, rbx
	call write_log_line_39870
.L3b748:
	cmp dword ptr [rip + loose_files_data_23458c], 0
	je .L3bbb4
	mov dword ptr [rbp - 48], 4294967295
.L3b75c:
	xor r14d, r14d
.L3b75f:
	mov eax, dword ptr [rip + loose_files_data_23458c]
	cmp r14d, eax
	jge .L3bb0a
	movsxd rax, r14d
	mov dword ptr [rbp - 44], r14d
	mov rbx, qword ptr [rip + loose_files_block_234580]
	mov edx, 1
	imul r14, rax, 112
	lea r13, [rbx + r14]
	lea r12, [rbx + r14 + 40]
	mov rdi, r13
	mov rsi, r12
	call read_game_record_checked
	mov r15d, eax
	mov eax, dword ptr [r12 + 56]
	cmp r15d, eax
	je .L3b878
	not eax
	or eax, r15d
	je .L3b878
	cmp dword ptr [rip + loose_files_data_23459c], 199
	jg .L3b878
	mov r13, qword ptr [r13]
	mov esi, 47
	mov rdi, r13
	call strrchr
	lea rcx, [rax + 1]
	test rax, rax
	mov edi, r15d
	cmove rcx, r13
	mov qword ptr [rbp - 56], rcx
	call get_asset_status_text
	mov ecx, dword ptr [r12]
	cmp byte ptr [rbx + r14 + 84], 0
	mov r9d, dword ptr [rbx + r14 + 44]
	mov r12d, dword ptr [rbx + r14 + 52]
	mov r13d, dword ptr [rbx + r14 + 56]
	mov r10d, dword ptr [rbx + r14 + 80]
	lea r11, [rip + aReleasedBefore]
	mov qword ptr [rbp - 72], rcx
	mov ecx, dword ptr [rbx + r14 + 48]
	mov qword ptr [rbp - 64], rcx
	lea rcx, [rip + data_15b0c2]
	cmove r11, rcx
	sub rsp, 8
	mov rcx, qword ptr [rbp - 56]
	mov r8, rax
	mov esi, 400
	lea rdi, [rbp - 480]
	lea rdx, [rip + aLooseFilesSSNX]
	xor eax, eax
	push r11
	push r10
	push qword ptr [rbx + r14 + 72]
	push r13
	push r12
	push qword ptr [rbp - 64]
	push qword ptr [rbp - 72]
	call measure_text_length_import
	add rsp, 64
	lea rdi, [rbp - 480]
	call write_log_line_39870
	inc dword ptr [rip + loose_files_data_23459c]
.L3b878:
	lea rax, [rbx + r14 + 96]
	mov dword ptr [rax], r15d
	test r15d, r15d
	je .L3b89b
	cmp r15d, 1
	jne .L3b983
	mov r14d, dword ptr [rbp - 44]
	inc r14d
	jmp .L3baf3
.L3b89b:
	movzx eax, byte ptr [rbx + r14 + 85]
	add dword ptr [rip + loose_files_int_2345a4], eax
	movsxd rax, dword ptr [rip + loose_files_data_23458c]
	dec rax
	mov dword ptr [rip + loose_files_data_23458c], eax
	imul rax, rax, 112
	mov rcx, qword ptr [rip + loose_files_block_234580]
	vmovups ymm0, ymmword ptr [rcx + r14]
	vmovups ymm1, ymmword ptr [rcx + r14 + 32]
	vmovups ymm2, ymmword ptr [rcx + r14 + 64]
	vmovups ymm3, ymmword ptr [rcx + r14 + 80]
	vmovups ymmword ptr [rbp - 400], ymm3
	vmovups ymmword ptr [rbp - 416], ymm2
	vmovups ymmword ptr [rbp - 448], ymm1
	vmovups ymmword ptr [rbp - 480], ymm0
	vmovups ymm0, ymmword ptr [rcx + rax]
	vmovups ymm1, ymmword ptr [rcx + rax + 32]
	vmovups ymm2, ymmword ptr [rcx + rax + 64]
	vmovups ymm3, ymmword ptr [rcx + rax + 80]
	vmovups ymmword ptr [rcx + r14 + 80], ymm3
	vmovups ymmword ptr [rcx + r14 + 64], ymm2
	vmovups ymmword ptr [rcx + r14 + 32], ymm1
	vmovups ymmword ptr [rcx + r14], ymm0
	vmovups ymm0, ymmword ptr [rbp - 480]
	vmovups ymm1, ymmword ptr [rbp - 448]
	vmovups ymm2, ymmword ptr [rbp - 416]
	vmovups ymm3, ymmword ptr [rbp - 400]
	vmovups ymmword ptr [rcx + rax + 64], ymm2
	vmovups ymmword ptr [rcx + rax + 80], ymm3
	vmovups ymmword ptr [rcx + rax + 32], ymm1
	vmovups ymmword ptr [rcx + rax], ymm0
	vmovq xmm0, qword ptr [rip + loose_files_data_234590]
	vpsubd xmm0, xmm0, xmmword ptr [rip + block_16b0f0]
	vmovq qword ptr [rip + loose_files_data_234590], xmm0
	jmp .L3baef
.L3b983:
	movsxd rdx, dword ptr [rip + loose_files_data_23458c]
	dec rdx
	mov dword ptr [rip + loose_files_data_23458c], edx
	imul rcx, rdx, 112
	movsxd rdx, edx
	mov rax, qword ptr [rip + loose_files_block_234580]
	vmovups ymm0, ymmword ptr [rax + r14]
	vmovups ymm1, ymmword ptr [rax + r14 + 32]
	vmovups ymm2, ymmword ptr [rax + r14 + 64]
	vmovups ymm3, ymmword ptr [rax + r14 + 80]
	vmovups ymmword ptr [rbp - 400], ymm3
	vmovups ymmword ptr [rbp - 416], ymm2
	vmovups ymmword ptr [rbp - 448], ymm1
	vmovups ymmword ptr [rbp - 480], ymm0
	vmovups ymm0, ymmword ptr [rax + rcx]
	vmovups ymm1, ymmword ptr [rax + rcx + 32]
	vmovups ymm2, ymmword ptr [rax + rcx + 64]
	vmovups ymm3, ymmword ptr [rax + rcx + 80]
	vmovups ymmword ptr [rax + r14 + 80], ymm3
	vmovups ymmword ptr [rax + r14 + 64], ymm2
	vmovups ymmword ptr [rax + r14 + 32], ymm1
	vmovups ymmword ptr [rax + r14], ymm0
	vmovups ymm0, ymmword ptr [rbp - 480]
	vmovups ymm1, ymmword ptr [rbp - 448]
	vmovups ymm2, ymmword ptr [rbp - 416]
	vmovups ymm3, ymmword ptr [rbp - 400]
	vmovups ymmword ptr [rax + rcx + 32], ymm1
	vmovups ymmword ptr [rax + rcx], ymm0
	vmovups ymmword ptr [rax + rcx + 64], ymm2
	vmovups ymmword ptr [rax + rcx + 80], ymm3
	movsxd rsi, dword ptr [rip + loose_files_data_234590]
	vmovups ymm0, ymmword ptr [rax + rcx]
	vmovups ymm1, ymmword ptr [rax + rcx + 32]
	vmovups ymm2, ymmword ptr [rax + rcx + 64]
	vmovups ymm3, ymmword ptr [rax + rcx + 80]
	add rdx, rsi
	imul rdx, rdx, 112
	vmovups ymmword ptr [rbp - 400], ymm3
	vmovups ymmword ptr [rbp - 416], ymm2
	vmovups ymmword ptr [rbp - 448], ymm1
	vmovups ymmword ptr [rbp - 480], ymm0
	vmovups ymm0, ymmword ptr [rax + rdx]
	vmovups ymm1, ymmword ptr [rax + rdx + 32]
	vmovups ymm2, ymmword ptr [rax + rdx + 64]
	vmovups ymm3, ymmword ptr [rax + rdx + 80]
	vmovups ymmword ptr [rax + rcx + 80], ymm3
	vmovups ymmword ptr [rax + rcx + 64], ymm2
	vmovups ymmword ptr [rax + rcx + 32], ymm1
	vmovups ymmword ptr [rax + rcx], ymm0
	vmovdqu ymm0, ymmword ptr [rbp - 480]
	vmovups ymm1, ymmword ptr [rbp - 448]
	vmovups ymm2, ymmword ptr [rbp - 416]
	vmovups ymm3, ymmword ptr [rbp - 400]
	vmovups ymmword ptr [rax + rdx + 64], ymm2
	vmovups ymmword ptr [rax + rdx + 80], ymm3
	vmovups ymmword ptr [rax + rdx + 32], ymm1
	vmovdqu ymmword ptr [rax + rdx], ymm0
.L3baef:
	mov r14d, dword ptr [rbp - 44]
.L3baf3:
	xor edi, edi
	vzeroupper
	call sleep_or_keep_waiting
	test al, al
	jne .L3b75f
	jmp .L3bbc0
.L3bb0a:
	cmp dword ptr [rip + loose_files_data_234590], 0
	jle .L3bb77
	movsxd rbx, eax
	imul r14, rbx, 112
	add r14, 104
.L3bb1e:
	mov r15, qword ptr [rip + loose_files_block_234580]
	cmp byte ptr [r15 + r14], 0
	jne .L3bb5a
	lea rdi, [r15 + r14 - 64]
	call is_asset_request_complete
	test al, al
	je .L3bb5a
	mov rdi, qword ptr [r15 + r14 - 104]
	call flush_pending_asset_loads
	mov byte ptr [r15 + r14], 1
	inc dword ptr [rip + loose_files_int_2345a8]
	call get_game_tick_time
	mov dword ptr [rip + loose_files_int_2345b0], eax
.L3bb5a:
	movsxd rax, dword ptr [rip + loose_files_data_23458c]
	movsxd rcx, dword ptr [rip + loose_files_data_234590]
	inc rbx
	add r14, 112
	add rcx, rax
	cmp rbx, rcx
	jl .L3bb1e
.L3bb77:
	test eax, eax
	je .L3bb90
	cmp eax, dword ptr [rbp - 48]
	je .L3bb90
	call log_loose_progress
	mov eax, dword ptr [rip + loose_files_data_23458c]
	mov ecx, eax
	mov dword ptr [rbp - 48], eax
.L3bb90:
	test eax, eax
	je .L3bba2
	mov edi, 500
	call sleep_or_keep_waiting
	test al, al
	je .L3bbc0
.L3bba2:
	call apply_loose_files_if_any
	cmp dword ptr [rip + loose_files_data_23458c], 0
	jne .L3b75c
.L3bbb4:
	call log_loose_progress
	mov byte ptr [rip + loose_files_byte_2345b6], 1
.L3bbc0:
	add rsp, 440
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size run_loose_files_thread, . - run_loose_files_thread
.endif

// Logs how many loose files are in place, new or still missing.
.ifndef FROM_C_log_loose_progress
	.section .text.log_loose_progress,"ax",@progbits
	.globl log_loose_progress
	.type log_loose_progress,@function
log_loose_progress:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 128
	mov ecx, dword ptr [rip + loose_files_data_234594]
	mov r8d, dword ptr [rip + loose_files_data_234588]
	lea rdx, [rip + aLooseFilesDOfD]
	lea rdi, [rbp - 144]
	mov esi, 120
	xor eax, eax
	mov r14d, 120
	call measure_text_length_import
	mov ecx, dword ptr [rip + loose_files_int_2345a4]
	mov ebx, eax
	test ecx, ecx
	je .L3bc3d
	movsxd rax, ebx
	lea rdx, [rip + aDNewToTheGame]
	sub r14, rax
	lea rdi, [rbp + rax - 144]
	xor eax, eax
	mov rsi, r14
	call measure_text_length_import
	add ebx, eax
.L3bc3d:
	mov ecx, dword ptr [rip + loose_files_data_23458c]
	test ecx, ecx
	je .L3bc68
	movsxd rax, ebx
	mov esi, 120
	lea rdx, [rip + aDStillMissing]
	lea rdi, [rbp + rax - 144]
	sub rsi, rax
	xor eax, eax
	call measure_text_length_import
.L3bc68:
	lea rdi, [rbp - 144]
	call write_log_line_39870
	add rsp, 128
	pop rbx
	pop r14
	pop rbp
	ret
	.size log_loose_progress, . - log_loose_progress
.endif

// Reads the loose list text, hands it to the original-file dump and frees it.
.ifndef FROM_C_load_and_dump_originals
	.section .text.load_and_dump_originals,"ax",@progbits
	.globl load_and_dump_originals
	.type load_and_dump_originals,@function
load_and_dump_originals:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	call read_loose_list_text
	test rax, rax
	je .L3bca9
	mov rdi, rax
	mov rbx, rax
	call dump_originals_if_text
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp free
.L3bca9:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size load_and_dump_originals, . - load_and_dump_originals
.endif

// Reads layer/loose.txt into a new zero-ended buffer.
.ifndef FROM_C_read_loose_list_text
	.section .text.read_loose_list_text,"ax",@progbits
	.globl read_loose_list_text
	.type read_loose_list_text,@function
read_loose_list_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	lea rsi, [rbp - 32]
	lea rdi, [rip + aLayerLooseTxt]
	mov qword ptr [rsi], 0
	call load_whole_file
	mov rbx, rax
	test rax, rax
	je .L3bd03
	mov r15, qword ptr [rbp - 32]
	lea rdi, [r15 + 1]
	call malloc
	test rax, rax
	je .L3bd03
	mov rdi, rax
	mov rsi, rbx
	mov rdx, r15
	mov r14, rax
	call memcpy_import
	mov byte ptr [r14 + r15], 0
	jmp .L3bd06
.L3bd03:
	xor r14d, r14d
.L3bd06:
	mov rdi, rbx
	call free
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size read_loose_list_text, . - read_loose_list_text
.endif

// Thread that periodically logs archetype loads, disk reads and repairs.
.ifndef FROM_C_run_loose_report_thread
	.section .text.run_loose_report_thread,"ax",@progbits
	.globl run_loose_report_thread
	.type run_loose_report_thread,@function
run_loose_report_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 392
	vpxor xmm0, xmm0, xmm0
	lea r15, [rbp - 432]
	mov dword ptr [rbp - 56], 0
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 44], 0
	mov dword ptr [rbp - 52], 0
	vmovdqa xmmword ptr [rbp - 128], xmm0
.L3bd5c:
	mov edi, 200
	call sleep_or_keep_waiting
	test al, al
	je .L3c082
	mov r8d, dword ptr [rip + loose_files_int_2345a8]
	test r8d, r8d
	je .L3beb4
	cmp dword ptr [rip + loose_files_data_234590], 0
	jle .L3be7d
	movsxd rbx, dword ptr [rip + loose_files_data_23458c]
	mov r13, qword ptr [rip + loose_files_block_234580]
	xor r12d, r12d
	xor r14d, r14d
	imul r15, rbx, 112
	add r15, 104
.L3bda7:
	cmp byte ptr [r13 + r15], 0
	je .L3bdc9
	lea rdi, [r13 + r15 - 64]
	call is_asset_resident
	mov rcx, qword ptr [rip + loose_files_block_234580]
	test al, al
	je .L3bdce
	inc r12d
	jmp .L3bddb
.L3bdc9:
	mov rcx, r13
	jmp .L3bddb
.L3bdce:
	cmp byte ptr [r13 + r15], 0
	je .L3bddb
	mov r14, qword ptr [r13 + r15 - 104]
.L3bddb:
	movsxd rax, dword ptr [rip + loose_files_data_23458c]
	movsxd rdx, dword ptr [rip + loose_files_data_234590]
	inc rbx
	add r15, 112
	mov r13, rcx
	add rdx, rax
	cmp rbx, rdx
	jl .L3bda7
	lea r15, [rbp - 432]
	test r14, r14
	je .L3be82
	call get_game_tick_time
	sub eax, dword ptr [rip + loose_files_int_2345b0]
	cmp eax, 30000
	jb .L3beb4
	mov r8d, dword ptr [rip + loose_files_int_2345a8]
	mov esi, 300
	mov rdi, r15
	lea rdx, [rip + aLooseFilesArch]
	mov ecx, r12d
	xor eax, eax
	call measure_text_length_import
	cdqe
	mov ebx, 300
	mov rdi, r14
	mov esi, 47
	lea r12, [rbp + rax - 432]
	sub rbx, rax
	call strrchr
	lea rcx, [rax + 1]
	test rax, rax
	mov rdi, r12
	mov rsi, rbx
	lea rdx, [rip + aNotLoadedS]
	cmove rcx, r14
	xor eax, eax
	call measure_text_length_import
	jmp .L3bea2
.L3be7d:
	xor r12d, r12d
	jmp .L3be89
.L3be82:
	mov r8d, dword ptr [rip + loose_files_int_2345a8]
.L3be89:
	mov esi, 300
	mov rdi, r15
	lea rdx, [rip + aLooseFilesArch]
	mov ecx, r12d
	xor eax, eax
	call measure_text_length_import
.L3bea2:
	mov rdi, r15
	call write_log_line_39870
	mov dword ptr [rip + loose_files_int_2345a8], 0
.L3beb4:
	cmp byte ptr [rip + loose_files_byte_2345bc], 0
	je .L3bd5c
	cmp dword ptr [rbp - 44], 399
	jg .L3bf37
.L3beca:
	lea rdi, [rbp - 112]
	call pop_present_hook_record
	test al, al
	je .L3bf37
	mov ecx, dword ptr [rbp - 112]
	mov r8, qword ptr [rbp - 96]
	mov r9, qword ptr [rbp - 88]
	mov r10d, dword ptr [rbp - 104]
	lea r11, [rip + aIncomplete]
	lea rax, [rip + data_15b0c2]
	mov esi, 140
	mov rdi, r15
	lea rdx, [rip + aLooseFilesRead]
	cmp dword ptr [rbp - 108], ecx
	cmove r11, rax
	xor eax, eax
	push r11
	push r10
	call measure_text_length_import
	add rsp, 16
	mov rdi, r15
	call write_log_line_39870
	mov eax, dword ptr [rbp - 44]
	inc eax
	mov dword ptr [rbp - 44], eax
	cmp eax, 400
	jne .L3beca
	mov dword ptr [rbp - 44], 400
.L3bf37:
	lea rdi, [rbp - 112]
	call get_present_hook_counters
	vmovdqu xmm0, xmmword ptr [rbp - 104]
	mov r8d, dword ptr [rbp - 108]
	vpcmpeqd xmm1, xmm0, xmmword ptr [rbp - 128]
	vpslld xmm1, xmm1, 31
	vtestps xmm1, xmmword ptr [rip + block_16b0f0]
	jb .L3c05c
.L3bf62:
	mov ecx, dword ptr [rbp - 112]
	vmovd r9d, xmm0
	sub rsp, 16
	mov esi, 240
	mov rdi, r15
	lea rdx, [rip + aLooseFilesDisk]
	xor eax, eax
	vpextrd dword ptr [rsp], xmm0, 1
	call measure_text_length_import
	add rsp, 16
	mov ecx, dword ptr [rbp - 88]
	mov r14d, eax
	test ecx, ecx
	je .L3bfbd
	movsxd rax, r14d
	mov esi, 240
	lea rdx, [rip + aWithoutTheirMe]
	lea rdi, [rbp + rax - 432]
	sub rsi, rax
	xor eax, eax
	call measure_text_length_import
	add r14d, eax
.L3bfbd:
	mov ecx, dword ptr [rbp - 96]
	test ecx, ecx
	je .L3bfec
	mov r8d, dword ptr [rbp - 92]
	movsxd r14, r14d
	mov esi, 240
	lea rdx, [rip + aWithRubbishUCu]
	xor eax, eax
	lea rdi, [rbp + r14 - 432]
	sub rsi, r14
	call measure_text_length_import
	add r14d, eax
.L3bfec:
	cmp dword ptr [rbp - 104], 0
	je .L3c02b
	mov r8, qword ptr [rbp - 72]
	mov r9d, dword ptr [rbp - 76]
	mov ecx, dword ptr [rbp - 84]
	mov r10d, dword ptr [rbp - 80]
	movsxd rax, r14d
	mov esi, 240
	lea rdx, [rip + aTheLastOneCode]
	lea rdi, [rbp + rax - 432]
	sub rsi, rax
	xor eax, eax
	push qword ptr [rbp - 64]
	push r10
	call measure_text_length_import
	add rsp, 16
.L3c02b:
	mov rdi, r15
	call write_log_line_39870
	mov ecx, dword ptr [rbp - 108]
	vmovdqu xmm0, xmmword ptr [rbp - 104]
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rbp - 56], ecx
	mov ecx, dword ptr [rbp - 88]
	inc eax
	vmovdqa xmmword ptr [rbp - 128], xmm0
	mov dword ptr [rbp - 52], ecx
.L3c04e:
	mov dword ptr [rbp - 48], eax
	cmp eax, 60
	jl .L3bd5c
	jmp .L3c082
.L3c05c:
	test r8d, r8d
	setne al
	cmp dword ptr [rbp - 56], 0
	sete cl
	test al, cl
	jne .L3bf62
	mov eax, dword ptr [rbp - 52]
	cmp dword ptr [rbp - 88], eax
	jne .L3bf62
	mov eax, dword ptr [rbp - 48]
	jmp .L3c04e
.L3c082:
	add rsp, 392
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
	.size run_loose_report_thread, . - run_loose_report_thread
.endif

// Starts the dump of original files when a list text exists.
.ifndef FROM_C_dump_originals_if_text
	.section .text.dump_originals_if_text,"ax",@progbits
	.globl dump_originals_if_text
	.type dump_originals_if_text,@function
dump_originals_if_text:
	test rdi, rdi
	je inside_3e09c
	.size dump_originals_if_text, . - dump_originals_if_text
.endif

// Parses list lines and copies the game's original files and class places into logs/originals.
.ifndef FROM_C_dump_original_files
	.section .text.dump_original_files,"ax",@progbits
	.globl dump_original_files
	.type dump_original_files,@function
dump_original_files:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 1088
	mov rbx, rdi
	xor r15d, r15d
	mov rax, rdi
.L3da43:
	xor ecx, ecx
	cmp byte ptr [rax], 10
	sete cl
	cmp byte ptr [rax + rcx], 61
	lea r14, [rax + rcx]
	jne .L3da81
	cmp byte ptr [r14 + 1], 42
	je .L3da81
	mov rdi, r14
	mov esi, 1
	call dump_original_line
	test al, al
	jne .L3da81
	cmp r15d, 63
	ja .L3da81
	mov eax, r15d
	inc r15d
	mov qword ptr [rsp + 8*rax + 544], r14
.L3da81:
	mov rdi, r14
	mov esi, 10
	call strchr
	test rax, rax
	jne .L3da43
	test rbx, rbx
	je .L3e089
	vpbroadcastq ymm0, qword ptr [rip + long_16d1d0]
	lea r14, [rsp + 80]
	vmovdqa ymmword ptr [rsp + 160], ymm0
.L3dab3:
	xor eax, eax
	cmp byte ptr [rbx], 10
	sete al
	cmp byte ptr [rbx + rax], 61
	lea rdi, [rbx + rax]
	jne .L3e02c
	cmp byte ptr [rdi + 1], 42
	jne .L3e02c
	cmp byte ptr [rdi + 2], 32
	jne .L3e02c
	mov cl, byte ptr [rdi + 3]
	lea rax, [rdi + 3]
	mov qword ptr [rsp + 144], rdi
	lea edx, [rcx - 48]
	cmp dl, 10
	jb .L3daff
	lea edx, [rcx - 97]
	xor r13d, r13d
	cmp dl, 5
	ja .L3db32
.L3daff:
	xor r13d, r13d
.L3db02:
	mov edx, r13d
	movzx ecx, cl
	shl edx, 4
	lea esi, [rcx - 87]
	lea r13d, [rcx - 48]
	cmp cl, 58
	mov cl, byte ptr [rax + 1]
	cmovae r13d, esi
	inc rax
	or r13d, edx
	lea edx, [rcx - 48]
	cmp dl, 10
	jb .L3db02
	lea edx, [rcx - 97]
	cmp dl, 6
	jb .L3db02
.L3db32:
	xor ebx, ebx
	cmp cl, 32
	mov edi, r13d
	sete bl
	add rbx, rax
	vzeroupper
	call get_game_table_count
	xor r8d, r8d
	mov dword ptr [rsp + 20], eax
.L3db4f:
	cmp r8, 16
	je .L3dbd4
	movzx eax, byte ptr [rbx]
	test eax, eax
	je .L3dbcd
	cmp eax, 10
	je .L3dbcd
	lea ecx, [rax - 48]
	cmp cl, 10
	jb .L3db78
	lea edx, [rax - 97]
	xor ecx, ecx
	cmp dl, 5
	jbe .L3db78
	mov rdx, rbx
	jmp .L3dbaa
.L3db78:
	xor ecx, ecx
	mov rdx, rbx
.L3db7d:
	mov esi, ecx
	movzx eax, al
	shl esi, 4
	lea edi, [rax - 87]
	lea ecx, [rax - 48]
	cmp al, 58
	mov al, byte ptr [rdx + 1]
	cmovae ecx, edi
	inc rdx
	or ecx, esi
	lea esi, [rax - 48]
	cmp sil, 10
	jb .L3db7d
	lea esi, [rax - 97]
	cmp sil, 6
	jb .L3db7d
.L3dbaa:
	xor esi, esi
	cmp al, 32
	mov dword ptr [rsp + 4*r8 + 384], ecx
	sete sil
	inc r8
	add rsi, rdx
	cmp rsi, rbx
	mov rbx, rsi
	jne .L3db4f
	jmp .L3e024
.L3dbcd:
	mov qword ptr [rsp + 40], r8
	jmp .L3dbde
.L3dbd4:
	mov eax, 16
	mov qword ptr [rsp + 40], rax
.L3dbde:
	mov edi, 4128768
	call malloc
	mov edi, 65536
	mov rbx, rax
	call malloc
	mov qword ptr [rsp + 56], rbx
	mov qword ptr [rsp + 64], rax
	test rbx, rbx
	je .L3df65
	cmp dword ptr [rsp + 20], 0
	je .L3df65
	test rax, rax
	je .L3df65
	mov esi, dword ptr [rsp + 40]
	xor r12d, r12d
	mov dword ptr [rsp + 16], 0
	lea rax, [rsi - 1]
	lea rbx, [rsi + 7]
	mov qword ptr [rsp + 136], rsi
	vmovq xmm0, rax
	xor eax, eax
	and rbx, -8
	mov qword ptr [rsp + 72], rax
	xor eax, eax
	mov qword ptr [rsp + 32], rax
	vpbroadcastq ymm0, xmm0
	vpxor ymm0, ymm0, ymmword ptr [rsp + 160]
	vmovdqa ymmword ptr [rsp + 192], ymm0
.L3dc69:
	mov eax, r12d
	mov qword ptr [rsp + 120], 0
	mov dword ptr [rsp + 128], 0
	not eax
	test al, 63
	jne .L3dc98
	xor edi, edi
	vzeroupper
	call sleep_or_keep_waiting
	test al, al
	je .L3df95
.L3dc98:
	mov edi, r13d
	mov esi, r12d
	mov rdx, r14
	vzeroupper
	call read_game_table_offset_entry
	test al, al
	je .L3deaa
	cmp dword ptr [rsp + 84], 17
	jb .L3deaa
	mov rdi, r14
	call read_game_record_field
	mov r9, rdx
	mov rdx, qword ptr [rsp + 72]
	mov qword ptr [rsp + 152], r9
	lea ecx, [rdx + 64]
	cmp ecx, 4128767
	ja .L3dd1c
	mov edi, edx
	add rdi, qword ptr [rsp + 56]
	mov ecx, dword ptr [rsp + 80]
	mov r10d, dword ptr [rsp + 84]
	mov r14, rdx
	lea rdx, [rip + aXXLlxXLlx]
	mov r8d, eax
	mov esi, 64
	xor eax, eax
	push qword ptr [rsp + 88]
	push r10
	call measure_text_length_import
	add rsp, 16
	add eax, r14d
	lea r14, [rsp + 80]
	mov edx, eax
.L3dd1c:
	mov ecx, dword ptr [rsp + 16]
	mov rax, qword ptr [rsp + 40]
	mov qword ptr [rsp + 72], rdx
	inc ecx
	mov dword ptr [rsp + 16], ecx
	test eax, eax
	je .L3deaa
	mov r14d, dword ptr [rsp + 84]
	cmp r14d, 16384
	jb .L3dea5
	cmp r14d, 1048576
	ja .L3dea5
	add r14d, -16
	mov eax, 65536
	mov rdx, qword ptr [rsp + 64]
	mov esi, 16
	lea rdi, [rsp + 80]
	cmp r14d, eax
	cmovae r14d, eax
	mov ecx, r14d
	call call_game_record_method
	cmp rax, r14
	jne .L3dea5
	vmovdqa ymm4, ymmword ptr [rip + loose_files_block_186860]
	vmovdqa ymm5, ymmword ptr [rip + loose_files_block_1868e0]
	vmovdqa ymm6, ymmword ptr [rsp + 160]
	vmovdqa ymm8, ymmword ptr [rsp + 192]
	mov rdx, qword ptr [rsp + 64]
	mov rdi, qword ptr [rsp + 136]
	vpxor xmm0, xmm0, xmm0
	shr r14d, 2
	xor eax, eax
	vpcmpeqd ymm7, ymm7, ymm7
	vmovdqu ymmword ptr [rsp + 256], ymm0
	vmovdqu ymmword ptr [rsp + 224], ymm0
.L3ddd6:
	vpbroadcastd ymm0, dword ptr [rdx + 4*rax]
	xor ecx, ecx
.L3ddde:
	vmovq xmm1, rcx
	vpbroadcastq ymm1, xmm1
	vpor ymm2, ymm1, ymm4
	vpor ymm1, ymm1, ymm5
	vpxor ymm1, ymm1, ymm6
	vpxor ymm2, ymm2, ymm6
	vpcmpgtq ymm1, ymm1, ymm8
	vpcmpgtq ymm2, ymm2, ymm8
	vpackssdw ymm1, ymm2, ymm1
	vpxor ymm1, ymm1, ymm7
	vextracti128 xmm2, ymm1, 1
	vpackssdw xmm1, xmm1, xmm2
	vpshufd xmm1, xmm1, 216
	vpmovzxwd ymm1, xmm1
	vpslld ymm1, ymm1, 31
	vpmaskmovd ymm2, ymm1, ymmword ptr [rsp + 4*rcx + 384]
	vpmaskmovd ymm3, ymm1, ymmword ptr [rsp + 4*rcx + 224]
	vpcmpeqd ymm2, ymm0, ymm2
	vpsubd ymm2, ymm3, ymm2
	vpmaskmovd ymmword ptr [rsp + 4*rcx + 224], ymm1, ymm2
	add rcx, 8
	cmp rbx, rcx
	jne .L3ddde
	inc rax
	cmp rax, r14
	jne .L3ddd6
	xor eax, eax
	xor ecx, ecx
.L3de62:
	mov esi, ecx
	mov r14d, eax
	mov edx, dword ptr [rsp + 4*rax + 224]
	cmp edx, dword ptr [rsp + 4*rsi + 224]
	ja .L3de7a
	mov r14d, ecx
.L3de7a:
	inc rax
	mov ecx, r14d
	cmp rdi, rax
	jne .L3de62
	xor edi, edi
	vzeroupper
	call sleep_or_keep_waiting
	test al, al
	je .L3df90
	mov r14d, r14d
	cmp dword ptr [rsp + 4*r14 + 224], 3
	jae .L3debd
.L3dea5:
	lea r14, [rsp + 80]
.L3deaa:
	inc r12d
	cmp r12d, dword ptr [rsp + 20]
	jne .L3dc69
	jmp .L3df95
.L3debd:
	mov edi, dword ptr [rsp + 84]
	add edi, -16
	mov qword ptr [rsp + 48], rdi
	call malloc
	mov r8d, dword ptr [rsp + 4*r14 + 384]
	mov r9, qword ptr [rsp + 152]
	mov qword ptr [rsp + 24], rax
	mov esi, 96
	lea rdi, [rsp + 448]
	lea rdx, [rip + aLogsOriginalsX]
	mov ecx, r13d
	xor eax, eax
	call measure_text_length_import
	mov rdx, qword ptr [rsp + 24]
	xor eax, eax
	lea r14, [rsp + 80]
	test rdx, rdx
	je .L3df49
	mov rsi, rdx
	mov rdi, r14
	mov rdx, qword ptr [rsp + 48]
	call write_file_in_chunks
	cmp rax, qword ptr [rsp + 48]
	jne .L3df42
	mov rsi, qword ptr [rsp + 24]
	mov rdx, qword ptr [rsp + 48]
	lea rdi, [rsp + 448]
	call write_virtual_file
	jmp .L3df44
.L3df42:
	xor eax, eax
.L3df44:
	mov rdx, qword ptr [rsp + 24]
.L3df49:
	mov rcx, qword ptr [rsp + 32]
	movzx eax, al
	mov rdi, rdx
	add ecx, eax
	mov qword ptr [rsp + 32], rcx
	call free
	jmp .L3deaa
.L3df65:
	mov esi, 96
	lea rdi, [rsp + 448]
	lea rdx, [rip + aLogsOriginalsC]
	mov ecx, r13d
	xor eax, eax
	mov dword ptr [rsp + 16], 0
	call measure_text_length_import
	xor r12d, r12d
	jmp .L3dfd3
.L3df90:
	lea r14, [rsp + 80]
.L3df95:
	lea r12, [rsp + 448]
	mov esi, 96
	lea rdx, [rip + aLogsOriginalsC]
	mov ecx, r13d
	xor eax, eax
	mov rdi, r12
	call measure_text_length_import
	mov rax, qword ptr [rsp + 72]
	test eax, eax
	je .L3dfce
	mov rsi, qword ptr [rsp + 56]
	mov edx, eax
	mov rdi, r12
	call write_virtual_file
.L3dfce:
	mov r12, qword ptr [rsp + 32]
.L3dfd3:
	mov rdi, qword ptr [rsp + 56]
	call free
	mov rdi, qword ptr [rsp + 64]
	call free
	sub rsp, 8
	mov r8d, dword ptr [rsp + 24]
	mov r9d, dword ptr [rsp + 28]
	lea rbx, [rsp + 232]
	mov esi, 160
	lea rdx, [rip + aLooseFilesClas]
	mov ecx, r13d
	xor eax, eax
	mov rdi, rbx
	push r12
	call measure_text_length_import
	add rsp, 16
	mov rdi, rbx
	call write_log_line_39870
.L3e024:
	mov rdi, qword ptr [rsp + 144]
.L3e02c:
	mov esi, 10
	vzeroupper
	call strchr
	mov rbx, rax
	test rax, rax
	jne .L3dab3
	jmp .L3e089
.L3e047:
	mov edi, 1000
	call sleep_or_keep_waiting
	test al, al
	je .L3e08e
	xor ebx, ebx
.L3e057:
	mov r14d, ebx
	xor esi, esi
	mov rdi, qword ptr [rsp + 8*r14 + 544]
	call dump_original_line
	test al, al
	je .L3e082
	dec r15d
	mov rax, qword ptr [rsp + 8*r15 + 544]
	mov qword ptr [rsp + 8*r14 + 544], rax
	jmp .L3e084
.L3e082:
	inc ebx
.L3e084:
	cmp ebx, r15d
	jb .L3e057
.L3e089:
	test r15d, r15d
	jne .L3e047
.L3e08e:
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_3e09c
inside_3e09c:
	ret
	.size dump_original_files, . - dump_original_files
.endif

// Handles one list line that is not followed by a space.
.ifndef FROM_C_dump_original_line
	.section .text.dump_original_line,"ax",@progbits
	.globl dump_original_line
	.type dump_original_line,@function
dump_original_line:
	cmp byte ptr [rdi + 1], 32
	mov al, 1
	jne inside_3e3b5
	.size dump_original_line, . - dump_original_line
.endif

// Parses a hex file id and copies that original file of the game into logs/originals.
.ifndef FROM_C_copy_original_file
	.section .text.copy_original_file,"ax",@progbits
	.globl copy_original_file
	.type copy_original_file,@function
copy_original_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 536
	mov al, byte ptr [rdi + 2]
	add rdi, 2
	lea ecx, [rax - 48]
	cmp cl, 10
	jb .L3e0d7
	lea ecx, [rax - 97]
	xor r14d, r14d
	cmp cl, 5
	ja .L3e109
.L3e0d7:
	xor r14d, r14d
.L3e0da:
	mov ecx, r14d
	movzx eax, al
	shl ecx, 4
	lea edx, [rax - 87]
	lea r14d, [rax - 48]
	cmp al, 58
	mov al, byte ptr [rdi + 1]
	cmovae r14d, edx
	inc rdi
	or r14d, ecx
	lea ecx, [rax - 48]
	cmp cl, 10
	jb .L3e0da
	lea ecx, [rax - 97]
	cmp cl, 6
	jb .L3e0da
.L3e109:
	xor edx, edx
	cmp al, 32
	sete dl
	mov al, byte ptr [rdi + rdx]
	lea rcx, [rdi + rdx]
	lea edx, [rax - 48]
	cmp dl, 10
	jb .L3e12a
	lea edx, [rax - 97]
	xor r15d, r15d
	cmp dl, 5
	ja .L3e15c
.L3e12a:
	xor r15d, r15d
.L3e12d:
	mov edx, r15d
	movzx eax, al
	shl edx, 4
	lea edi, [rax - 87]
	lea r15d, [rax - 48]
	cmp al, 58
	mov al, byte ptr [rcx + 1]
	cmovae r15d, edi
	inc rcx
	or r15d, edx
	lea edx, [rax - 48]
	cmp dl, 10
	jb .L3e12d
	lea edx, [rax - 97]
	cmp dl, 6
	jb .L3e12d
.L3e15c:
	xor edx, edx
	cmp al, 32
	mov dword ptr [rbp - 44], esi
	sete dl
	lea rax, [rcx + rdx]
	mov cl, byte ptr [rcx + rdx]
	lea edx, [rcx - 48]
	cmp dl, 10
	jb .L3e182
	lea edx, [rcx - 97]
	cmp dl, 5
	jbe .L3e182
	xor r13d, r13d
	jmp .L3e1b7
.L3e182:
	xor r13d, r13d
.L3e185:
	mov rdx, r13
	movzx ecx, cl
	shl rdx, 4
	lea r13, [rcx - 87]
	lea rsi, [rcx - 48]
	cmp cl, 58
	mov cl, byte ptr [rax + 1]
	cmovb r13, rsi
	inc rax
	or r13, rdx
	lea edx, [rcx - 48]
	cmp dl, 10
	jb .L3e185
	lea edx, [rcx - 97]
	cmp dl, 6
	jb .L3e185
.L3e1b7:
	xor ebx, ebx
	cmp cl, 32
	lea rsi, [rip + data_1632a9]
	sete bl
	add rbx, rax
	mov rdi, rbx
	call count_leading_delimiter_chars
	mov r12, rax
	lea rcx, [rax - 64]
	mov al, 1
	cmp rcx, -63
	jb .L3e3a4
	lea rdi, [rbp - 176]
	mov rsi, rbx
	mov rdx, r12
	call memcpy_import
	lea rbx, [rbp - 112]
	mov edi, r14d
	mov esi, r15d
	mov rdx, r13
	mov byte ptr [rbp + r12 - 176], 0
	mov rcx, rbx
	mov qword ptr [rbx + 40], 0
	mov dword ptr [rbx + 48], 0
	call read_game_table_entry
	mov r13d, dword ptr [rbx + 4]
	mov ebx, dword ptr [rbp - 44]
	cmp r13d, 17
	setae r12b
	and r12b, al
	jne .L3e23f
	test bl, bl
	je .L3e331
.L3e23f:
	add r13d, -16
	mov eax, 4194288
	cmp r13d, eax
	cmovae r13d, eax
	test r12b, r12b
	je .L3e2f2
	lea r14d, [r13 + 16]
	mov rdi, r14
	call malloc
	test rax, rax
	je .L3e2f2
	mov rsi, rax
	lea rbx, [rbp - 112]
	mov edx, r13d
	mov r15, rax
	mov qword ptr [rbp - 56], r14
	add rsi, 16
	mov rdi, rbx
	call write_file_in_chunks
	mov r14, rax
	mov rax, qword ptr [rbx + 8]
	movabs rcx, 34506711192402
	lea rdx, [rip + aLogsOriginalsS]
	lea rdi, [rbp - 272]
	mov esi, 96
	mov qword ptr [r15], rcx
	lea rcx, [rbp - 176]
	mov dword ptr [r15 + 8], eax
	shr rax, 32
	mov dword ptr [r15 + 12], eax
	xor eax, eax
	call measure_text_length_import
	mov eax, r13d
	cmp r14, rax
	jne .L3e3b6
	mov rdx, qword ptr [rbp - 56]
	lea rdi, [rbp - 272]
	mov rsi, r15
	call write_virtual_file
	mov ebx, dword ptr [rbp - 44]
	mov r13d, eax
	jmp .L3e320
.L3e2f2:
	lea rdx, [rip + aLogsOriginalsS]
	lea rdi, [rbp - 272]
	lea rcx, [rbp - 176]
	mov esi, 96
	xor eax, eax
	xor r15d, r15d
	call measure_text_length_import
	mov r14, -1
.L3e31d:
	xor r13d, r13d
.L3e320:
	mov rdi, r15
	call free
	test r13b, r13b
	jne .L3e335
	test bl, bl
	jne .L3e335
.L3e331:
	xor eax, eax
	jmp .L3e3a4
.L3e335:
	mov r9d, dword ptr [rbp - 112]
	mov r10d, dword ptr [rbp - 108]
	lea rax, [rip + aCopied]
	lea rcx, [rip + aCouldNotBeRead]
	test r13b, r13b
	lea r8, [rip + aTheGameDoesNot]
	cmovne rcx, rax
	test r12b, r12b
	cmovne r8, rcx
	sub rsp, 8
	lea rbx, [rbp - 576]
	xor eax, eax
	lea rdx, [rip + aLooseFilesOrig]
	lea rcx, [rbp - 176]
	mov esi, 300
	mov rdi, rbx
	push r14
	push qword ptr [rbp - 104]
	push qword ptr [rbp - 88]
	push qword ptr [rbp - 80]
	push r10
	call measure_text_length_import
	add rsp, 48
	mov rdi, rbx
	call write_log_line_39870
	mov eax, r13d
.L3e3a4:
	add rsp, 536
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_3e3b5
inside_3e3b5:
	ret
.L3e3b6:
	mov ebx, dword ptr [rbp - 44]
	jmp .L3e31d
	.size copy_original_file, . - copy_original_file
.endif

// Unsure: compares the file name part of a path against names in a list.
.ifndef FROM_C_is_loose_list_name_matching
	.section .text.is_loose_list_name_matching,"ax",@progbits
	.globl is_loose_list_name_matching
	.type is_loose_list_name_matching,@function
is_loose_list_name_matching:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13, rdi
	mov r14, rsi
	mov rdi, rsi
	mov esi, 47
	call strrchr
	lea rbx, [rax + 1]
	test rax, rax
	lea rsi, [rip + text_15b13b]
	cmove rbx, r14
	mov rdi, rbx
	call count_leading_delimiter_chars
	test r13, r13
	je .L3e4af
	mov r14, rax
	lea r15, [rip + data_1632a9]
.L3e40c:
	xor eax, eax
	cmp byte ptr [r13], 10
	sete al
	cmp byte ptr [r13 + rax], 61
	lea r12, [r13 + rax]
	jne .L3e496
	cmp byte ptr [r12 + 1], 32
	jne .L3e496
	lea r13, [r12 + 2]
	xor eax, eax
.L3e432:
	mov cl, byte ptr [r13]
	lea edx, [rcx - 48]
	cmp dl, 10
	jb .L3e446
	lea edx, [rcx - 97]
	cmp dl, 5
	ja .L3e45d
.L3e446:
	mov cl, byte ptr [r13 + 1]
	inc r13
	lea edx, [rcx - 48]
	cmp dl, 10
	jb .L3e446
	lea edx, [rcx - 97]
	cmp dl, 6
	jb .L3e446
.L3e45d:
	mov rdx, r13
	xor r13d, r13d
	cmp cl, 32
	sete r13b
	inc eax
	add r13, rdx
	cmp eax, 3
	jne .L3e432
	mov rdi, r13
	mov rsi, r15
	call count_leading_delimiter_chars
	cmp rax, r14
	jne .L3e496
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r14
	call strcasecmp
	test eax, eax
	je .L3e4c0
.L3e496:
	mov rdi, r12
	mov esi, 10
	call strchr
	mov r13, rax
	test rax, rax
	jne .L3e40c
.L3e4af:
	xor eax, eax
.L3e4b1:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L3e4c0:
	mov al, 1
	jmp .L3e4b1
	.size is_loose_list_name_matching, . - is_loose_list_name_matching
.endif

// Writes a buffer to a file in 64 KB chunks while the host keeps running.
.ifndef FROM_C_write_file_in_chunks
	.section .text.write_file_in_chunks,"ax",@progbits
	.globl write_file_in_chunks
	.type write_file_in_chunks,@function
write_file_in_chunks:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, edx
	mov r15, rdi
	xor r14d, r14d
	mov qword ptr [rbp - 48], rsi
.L3e4de:
	mov r12d, ebx
	sub r12d, r14d
	jbe .L3e52a
	mov rdx, qword ptr [rbp - 48]
	mov eax, 65536
	mov r13d, r14d
	lea esi, [r14 + 16]
	mov rdi, r15
	cmp r12d, eax
	cmovae r12d, eax
	mov ecx, r12d
	add rdx, r13
	call call_game_record_method
	cmp rax, r12
	jne .L3e52f
	xor edi, edi
	add r12d, r14d
	call sleep_or_keep_waiting
	mov r14d, r12d
	test al, al
	jne .L3e4de
	mov r13, -1
	jmp .L3e53b
.L3e52a:
	mov r13d, ebx
	jmp .L3e53b
.L3e52f:
	xor ecx, ecx
	test rax, rax
	cmovs r13, rcx
	add r13, rax
.L3e53b:
	mov rax, r13
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size write_file_in_chunks, . - write_file_in_chunks
.endif

// Thread that finds in which game data sheets a mod's parts are and saves the results.
.ifndef FROM_C_run_sheet_search_thread
	.section .text.run_sheet_search_thread,"ax",@progbits
	.globl run_sheet_search_thread
	.type run_sheet_search_thread,@function
run_sheet_search_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1064
	mov edi, 500
	mov dword ptr [rbp - 120], 0
	mov qword ptr [rbp - 128], 0
	call sleep_or_keep_waiting
	test al, al
	je .L3f660
	xor eax, eax
	xor r15d, r15d
	lea r14, [rbp - 416]
	xor r13d, r13d
	mov dword ptr [rbp - 48], 0
	mov qword ptr [rbp - 144], rax
.L3ebae:
	lea rdi, [rbp - 928]
	mov esi, 16
	call take_missing_part_ids
	test eax, eax
	je .L3f64b
	mov r8, qword ptr [rbp - 928]
	lea rbx, [rbp - 1104]
	mov esi, 120
	lea rdx, [rip + aSheetsTheGameD]
	mov dword ptr [rbp - 88], eax
	mov ecx, eax
	xor eax, eax
	mov rdi, rbx
	call measure_text_length_import
	mov rdi, rbx
	call write_log_line_39870
	rdtsc
	shl rdx, 32
	or rdx, rax
	cmp qword ptr [rip + loose_files_long_29a790], 0
	mov qword ptr [rip + loose_files_long_29a788], rdx
	jne .L3ec2c
	mov edi, 65536
	call malloc
	mov qword ptr [rip + loose_files_long_29a790], rax
	test rax, rax
	je .L3f660
.L3ec2c:
	cmp byte ptr [rbp - 144], 0
	jne .L3ef7b
	mov rdi, r14
	mov esi, 12
	call list_sheet_index_parts
	mov edi, dword ptr [rbp - 408]
	mov esi, 4290772992
	and edi, esi
	test eax, eax
	cmove edi, eax
	xor r9d, r9d
	mov r8d, edi
	mov qword ptr [rbp - 112], rdi
	shr r8d, 22
	cmp eax, 2
	jl .L3ee8f
	mov r15d, eax
	mov dl, 1
	mov ecx, 16
	shl r15, 4
.L3ec7d:
	test dl, 1
	je .L3ec92
	mov edx, dword ptr [rbp + rcx - 408]
	and edx, esi
	cmp edx, edi
	sete dl
	jmp .L3ec94
.L3ec92:
	xor edx, edx
.L3ec94:
	add rcx, 16
	cmp r15, rcx
	jne .L3ec7d
	cmp eax, 2
	mov ecx, edx
	mov dword ptr [rbp - 104], edx
	sete al
	xor cl, 1
	xor r12d, r12d
	or cl, al
	jne .L3ee97
	xor eax, eax
	mov ecx, r8d
	xor edx, edx
	mov dword ptr [rbp - 80], 0
	mov dword ptr [rbp - 52], r8d
	mov qword ptr [rbp - 72], rax
.L3eccc:
	mov dword ptr [rbp - 64], ecx
	cmp edx, 3
	jl .L3ecea
	mov rcx, qword ptr [rbp - 72]
	lea eax, [4*rdx]
	lea ecx, [rcx + 2*rcx]
	cmp eax, ecx
	jge .L3ee9f
.L3ecea:
	mov edi, dword ptr [rbp - 80]
	add edi, -1
	cmovae edi, r8d
	setb al
	cmp edi, r8d
	sete cl
	cmp edi, 254
	ja .L3edee
	and al, cl
	jne .L3edee
	mov qword ptr [rbp - 96], rdx
	mov dword ptr [rbp - 56], edi
	call get_game_table_count
	mov edx, eax
	xor r13d, r13d
	xor r9d, r9d
	xor r12d, r12d
	mov dword ptr [rbp - 48], eax
.L3ed2b:
	test r9d, r9d
	jne .L3ed3a
	cmp r12d, 2
	jg .L3edfb
.L3ed3a:
	mov rax, qword ptr [rbp + r13 - 416]
	mov esi, dword ptr [rbp + r13 - 408]
	xor ecx, ecx
	mov qword ptr [rbp - 760], rcx
	mov dword ptr [rbp - 752], ecx
	mov qword ptr [rbp - 208], rax
	mov qword ptr [rbp - 200], rcx
	mov dword ptr [rbp - 192], ecx
	mov ecx, 4194303
	mov byte ptr [rbp - 188], 0
	and esi, ecx
	cmp esi, edx
	jae .L3eddf
	mov edi, dword ptr [rbp - 56]
	mov rbx, r15
	mov r15, r12
	lea r12, [rbp - 800]
	mov r14, r9
	mov rdx, r12
	call read_game_table_offset_entry
	test al, al
	je .L3edd3
	mov rdi, r12
	lea rsi, [rbp - 208]
	mov edx, 1
	mov ecx, 2097152
	call find_value_in_file
	test al, al
	je .L3edd3
	movzx eax, byte ptr [rbp - 188]
	mov r12, r15
	mov r9, r14
	mov r15, rbx
	inc r12d
	add r9d, eax
	jmp .L3eddc
.L3edd3:
	mov r12, r15
	mov r15, rbx
	mov r9, r14
.L3eddc:
	mov edx, dword ptr [rbp - 48]
.L3eddf:
	add r13, 16
	cmp r15, r13
	jne .L3ed2b
	jmp .L3edfe
.L3edee:
	mov r13d, dword ptr [rbp - 64]
	mov r12, qword ptr [rbp - 72]
	mov r9d, edx
	jmp .L3ee6d
.L3edfb:
	xor r9d, r9d
.L3edfe:
	cmp dword ptr [rbp - 80], 0
	mov rdx, qword ptr [rbp - 96]
	mov r13d, dword ptr [rbp - 56]
	setne al
	cmp edx, r9d
	setge cl
	test al, cl
	cmovne r12d, dword ptr [rbp - 72]
	cmovne r9d, edx
	cmovne r13d, dword ptr [rbp - 64]
	rdtsc
	shl rdx, 32
	or rdx, rax
	sub rdx, qword ptr [rip + loose_files_long_29a788]
	cmp rdx, 3000000
	jae .L3ee42
	mov r8d, dword ptr [rbp - 52]
	jmp .L3ee6d
.L3ee42:
	xor edi, edi
	mov rbx, r9
	call sleep_or_keep_waiting
	mov ecx, eax
	rdtsc
	mov r8d, dword ptr [rbp - 52]
	mov r9, rbx
	shl rdx, 32
	or rdx, rax
	mov qword ptr [rip + loose_files_long_29a788], rdx
	test cl, cl
	je .L3f660
.L3ee6d:
	mov eax, dword ptr [rbp - 80]
	mov esi, r12d
	mov ecx, r13d
	mov edx, r9d
	mov qword ptr [rbp - 72], rsi
	inc eax
	mov dword ptr [rbp - 80], eax
	cmp eax, 256
	jne .L3eccc
	jmp .L3eeaa
.L3ee8f:
	xor r12d, r12d
	mov r13d, r8d
	jmp .L3eeb3
.L3ee97:
	xor r9d, r9d
	mov r13d, r8d
	jmp .L3eeaa
.L3ee9f:
	mov r13d, dword ptr [rbp - 64]
	mov r12, qword ptr [rbp - 72]
	mov r9d, edx
.L3eeaa:
	cmp byte ptr [rbp - 104], 0
	je .L3eef6
	xor r15d, r15d
.L3eeb3:
	cmp r9d, 3
	lea ecx, [4*r9]
	lea edx, [r12 + 2*r12]
	mov qword ptr [rbp - 48], r12
	mov rbx, r9
	setge al
	cmp ecx, edx
	setge r14b
	and r14b, al
	and r14b, 1
	call count_sheet_index_parts
	test r14b, r14b
	lea r10, [rip + aNotSureNothing]
	lea r11, [rip + data_15b0c2]
	cmovne r10, r11
	jmp .L3ef16
.L3eef6:
	xor r14d, r14d
	mov rbx, r9
	call count_sheet_index_parts
	lea r11, [rip + aNotAlways]
	lea r10, [rip + aNotSureNothing]
	xor r15d, r15d
	mov qword ptr [rbp - 48], r12
.L3ef16:
	lea r12, [rbp - 800]
	mov ecx, eax
	mov esi, 200
	lea rdx, [rip + aSheetsUPartsNo]
	mov r8d, r13d
	mov r9d, ebx
	xor eax, eax
	mov rdi, r12
	push r10
	push r11
	mov rbx, qword ptr [rbp - 112]
	push rbx
	push qword ptr [rbp - 48]
	call measure_text_length_import
	add rsp, 32
	mov rdi, r12
	call write_log_line_39870
	shl rbx, 32
	mov eax, r13d
	mov dword ptr [rbp - 48], r13d
	or rax, rbx
	mov qword ptr [rbp - 128], rax
	mov al, 1
	mov byte ptr [rbp - 120], r14b
	mov qword ptr [rbp - 144], rax
	test r14b, r14b
	je .L3f660
.L3ef7b:
	mov eax, 20
	mov dword ptr [rbp - 56], r13d
.L3ef84:
	mov qword ptr [rbp + rax - 812], 0
	mov dword ptr [rbp + rax - 804], 0
	mov byte ptr [rbp + rax - 800], 0
	add rax, 24
	cmp rax, 404
	jne .L3ef84
	call read_sheets_list_text
	mov rdi, rax
	mov eax, dword ptr [rbp - 88]
	mov ecx, 0
	test eax, eax
	jle .L3f252
	mov r14d, dword ptr [rbp - 48]
	mov eax, eax
	xor ebx, ebx
	xor ecx, ecx
	mov qword ptr [rbp - 64], rdi
	mov qword ptr [rbp - 72], rax
.L3efd9:
	mov r13, qword ptr [rbp + 8*rbx - 928]
	test rdi, rdi
	je .L3f1ef
	mov rax, rdi
	mov qword ptr [rbp - 80], rcx
.L3eff1:
	xor ecx, ecx
	cmp byte ptr [rax], 10
	sete cl
	lea r12, [rax + rcx]
	mov al, byte ptr [rax + rcx]
	lea ecx, [rax - 48]
	cmp cl, 10
	jb .L3f017
	lea ecx, [rax - 97]
	cmp cl, 5
	jbe .L3f017
	xor ecx, ecx
	mov rdx, r12
	jmp .L3f04f
.L3f017:
	mov rdx, r12
	xor ecx, ecx
.L3f01c:
	mov rsi, rcx
	movzx eax, al
	shl rsi, 4
	lea rcx, [rax - 87]
	lea rdi, [rax - 48]
	cmp al, 58
	mov al, byte ptr [rdx + 1]
	cmovb rcx, rdi
	inc rdx
	or rcx, rsi
	lea esi, [rax - 48]
	cmp sil, 10
	jb .L3f01c
	lea esi, [rax - 97]
	cmp sil, 6
	jb .L3f01c
.L3f04f:
	cmp rcx, r13
	jne .L3f1c9
	xor esi, esi
	cmp al, 32
	sete sil
	mov al, byte ptr [rdx + rsi]
	lea rcx, [rdx + rsi]
	lea edx, [rax - 48]
	cmp dl, 10
	jb .L3f07b
	lea edx, [rax - 97]
	cmp dl, 5
	jbe .L3f07b
	xor edx, edx
	jmp .L3f0b0
.L3f07b:
	xor edx, edx
.L3f07d:
	mov rsi, rdx
	movzx eax, al
	shl rsi, 4
	lea rdx, [rax - 87]
	lea rdi, [rax - 48]
	cmp al, 58
	mov al, byte ptr [rcx + 1]
	cmovb rdx, rdi
	inc rcx
	or rdx, rsi
	lea esi, [rax - 48]
	cmp sil, 10
	jb .L3f07d
	lea esi, [rax - 97]
	cmp sil, 6
	jb .L3f07d
.L3f0b0:
	cmp rdx, r14
	jne .L3f1c9
	xor edx, edx
	cmp al, 32
	sete dl
	lea rax, [rcx + rdx]
	mov cl, byte ptr [rcx + rdx]
	lea edx, [rcx - 48]
	cmp dl, 10
	jb .L3f0d9
	lea edx, [rcx - 97]
	xor esi, esi
	cmp dl, 5
	ja .L3f107
.L3f0d9:
	xor esi, esi
.L3f0db:
	mov edx, esi
	movzx ecx, cl
	shl edx, 4
	lea edi, [rcx - 87]
	lea esi, [rcx - 48]
	cmp cl, 58
	mov cl, byte ptr [rax + 1]
	cmovae esi, edi
	inc rax
	or esi, edx
	lea edx, [rcx - 48]
	cmp dl, 10
	jb .L3f0db
	lea edx, [rcx - 97]
	cmp dl, 6
	jb .L3f0db
.L3f107:
	xor edx, edx
	cmp cl, 32
	sete dl
	mov cl, byte ptr [rax + rdx]
	lea edi, [rcx - 48]
	cmp dil, 10
	jb .L3f128
	lea edi, [rcx - 97]
	cmp dil, 5
	jbe .L3f128
	xor edx, edx
	jmp .L3f162
.L3f128:
	lea rax, [rax + rdx + 1]
	xor edx, edx
.L3f12f:
	mov rdi, rdx
	movzx ecx, cl
	shl rdi, 4
	lea rdx, [rcx - 87]
	lea r8, [rcx - 48]
	cmp cl, 58
	mov cl, byte ptr [rax]
	cmovb rdx, r8
	inc rax
	or rdx, rdi
	lea edi, [rcx - 48]
	cmp dil, 10
	jb .L3f12f
	lea edi, [rcx - 97]
	cmp dil, 6
	jb .L3f12f
.L3f162:
	mov edi, dword ptr [rbp - 48]
	lea rcx, [rbp - 416]
	mov qword ptr [rbp - 376], r15
	mov qword ptr [rbp - 208], r13
	mov qword ptr [rbp - 200], r15
	mov dword ptr [rbp - 192], r15d
	mov dword ptr [rbp - 368], r15d
	mov byte ptr [rbp - 188], 0
	call read_game_table_entry
	test al, al
	je .L3f1c9
	lea rdi, [rbp - 416]
	lea rsi, [rbp - 208]
	mov edx, 1
	mov ecx, 8388608
	call find_value_in_file
	test al, al
	je .L3f1c9
	cmp byte ptr [rbp - 188], 0
	jne .L3f22e
.L3f1c9:
	mov rdi, r12
	mov esi, 10
	call strchr
	test rax, rax
	jne .L3eff1
	mov r13, qword ptr [rbp + 8*rbx - 928]
	mov rcx, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 64]
.L3f1ef:
	movsxd rax, ecx
	inc ecx
	lea rax, [rax + 2*rax]
	mov qword ptr [rbp + 8*rax - 800], r13
	mov qword ptr [rbp + 8*rax - 792], 0
	mov dword ptr [rbp + 8*rax - 784], 0
	mov byte ptr [rbp + 8*rax - 780], 0
.L3f21f:
	inc rbx
	cmp rbx, qword ptr [rbp - 72]
	jne .L3efd9
	jmp .L3f252
.L3f22e:
	mov rdi, r13
	lea rsi, [rbp - 128]
	lea rdx, [rbp - 416]
	lea rcx, [rip + aKnownBefore]
	call note_sheet_part
	mov rcx, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 64]
	jmp .L3f21f
.L3f252:
	mov r14, rcx
	call free
	mov edi, dword ptr [rbp - 56]
	call get_game_table_count
	mov ebx, eax
	call get_game_tick_time
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 64], ebx
	mov dword ptr [rbp - 72], eax
	vmovups ymmword ptr [rbp - 176], ymm0
	vmovups ymmword ptr [rbp - 208], ymm0
	test ebx, ebx
	je .L3f59c
	mov rdx, r14
	lea rbx, [rbp - 416]
	lea r14, [rbp - 800]
	test edx, edx
	je .L3f590
	xor r15d, r15d
	xor r13d, r13d
	mov dword ptr [rbp - 52], 0
.L3f2b1:
	mov qword ptr [rbp - 376], 0
	mov r12, rdx
	mov dword ptr [rbp - 368], 0
	rdtsc
	shl rdx, 32
	or rdx, rax
	sub rdx, qword ptr [rip + loose_files_long_29a788]
	cmp rdx, 3000000
	jb .L3f306
	xor edi, edi
	vzeroupper
	call sleep_or_keep_waiting
	mov ecx, eax
	rdtsc
	shl rdx, 32
	or rdx, rax
	mov qword ptr [rip + loose_files_long_29a788], rdx
	test cl, cl
	je .L3f5b2
.L3f306:
	mov edi, dword ptr [rbp - 56]
	mov esi, r13d
	mov rdx, rbx
	vzeroupper
	call read_game_table_offset_entry
	test al, al
	je .L3f56f
	cmp dword ptr [rbp - 412], 17
	mov rdx, r12
	mov esi, r15d
	jb .L3f57a
	mov r15d, edx
	test edx, edx
	jle .L3f36f
	lea rax, [8*r15]
	xor ecx, ecx
	lea rax, [rax + 2*rax]
.L3f347:
	mov qword ptr [rbp + rcx - 792], 0
	mov dword ptr [rbp + rcx - 784], 0
	mov byte ptr [rbp + rcx - 780], 0
	add rcx, 24
	cmp rax, rcx
	jne .L3f347
.L3f36f:
	inc esi
	mov rdi, rbx
	mov edx, r12d
	mov ecx, 8388608
	mov dword ptr [rbp - 48], esi
	mov rsi, r14
	call find_value_in_file
	xor al, 1
	mov rdx, r12
	movzx eax, al
	add dword ptr [rbp - 52], eax
	test edx, edx
	jle .L3f577
	mov esi, dword ptr [rbp - 48]
	xor r12d, r12d
.L3f3a0:
	movsxd rax, r12d
	shl r12, 32
	mov rdx, r15
	lea rcx, [rax + 2*rax]
	mov r14, r12
	mov r12, rax
	movabs rax, 4294967296
	lea rbx, [rbp + 8*rcx - 800]
.L3f3c6:
	cmp byte ptr [rbx + 20], 0
	jne .L3f3ed
	cmp dword ptr [rbx + 16], 1
	sbb dword ptr [rbp + 4*r12 - 208], -1
	inc r12
	add r14, rax
	add rbx, 24
	cmp r12, rdx
	jl .L3f3c6
	jmp .L3f55f
.L3f3ed:
	mov qword ptr [rbp - 80], rdx
	call get_game_tick_time
	sub eax, dword ptr [rbp - 72]
	mov ecx, dword ptr [rbp - 48]
	lea r15, [rbp - 976]
	mov esi, 48
	lea rdx, [rip + aAfterUInUMs]
	mov rdi, r15
	mov r8d, eax
	xor eax, eax
	call measure_text_length_import
	mov rdi, qword ptr [rbx]
	lea rsi, [rbp - 128]
	lea rdx, [rbp - 416]
	mov rcx, r15
	call note_sheet_part
	mov r15, qword ptr [rbx]
	call read_sheets_list_text
	mov qword ptr [rbp - 96], rax
	mov qword ptr [rbp - 112], r15
	test rax, rax
	je .L3f451
	mov rdi, rax
	call strlen
	jmp .L3f453
.L3f451:
	xor eax, eax
.L3f453:
	lea rdi, [rax + 80]
	mov qword ptr [rbp - 88], rax
	call malloc
	lea rdi, [rbp - 416]
	mov r15, rax
	call read_game_record_field
	mov rdi, r15
	test r15, r15
	je .L3f50a
	mov r10, rdx
	mov rdx, qword ptr [rbp - 88]
	mov r9d, eax
	mov r15, rdi
	test rdx, rdx
	je .L3f4b3
	mov rsi, qword ptr [rbp - 96]
	mov rdi, r15
	mov qword ptr [rbp - 104], r10
	mov dword ptr [rbp - 132], r9d
	call memcpy_import
	mov r9d, dword ptr [rbp - 132]
	mov r10, qword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 88]
.L3f4b3:
	mov rdi, r15
	add rdi, rdx
	sub rsp, 8
	mov rcx, qword ptr [rbp - 112]
	mov r8d, dword ptr [rbp - 56]
	mov esi, 80
	lea rdx, [rip + aLlxXXLlx]
	xor eax, eax
	push r10
	call measure_text_length_import
	add rsp, 16
	movsxd rdx, eax
	add rdx, qword ptr [rbp - 88]
	lea rdi, [rip + aLayerSheetsTxt]
	mov rsi, r15
	call write_virtual_file
	mov rdi, r15
	test al, al
	jne .L3f50a
	lea rdi, [rip + aSheetsCouldNot]
	call write_log_line_39870
	mov rdi, r15
.L3f50a:
	call free
	mov rdi, qword ptr [rbp - 96]
	call free
	mov rdx, qword ptr [rbp - 80]
	mov esi, dword ptr [rbp - 48]
	sar r14, 32
	lea r15, [rdx - 1]
	lea rax, [r15 + 2*r15]
	mov rcx, qword ptr [rbp + 8*rax - 787]
	mov qword ptr [rbx + 13], rcx
	vmovups xmm0, xmmword ptr [rbp + 8*rax - 800]
	mov eax, dword ptr [rbp + 4*rdx - 212]
	mov dword ptr [rbp + 4*r12 - 208], eax
	vmovups xmmword ptr [rbx], xmm0
	cmp r14, r15
	jl .L3f3a0
	mov edx, r15d
.L3f55f:
	lea rbx, [rbp - 416]
	lea r14, [rbp - 800]
	jmp .L3f57a
.L3f56f:
	mov rdx, r12
	mov esi, r15d
	jmp .L3f57a
.L3f577:
	mov esi, dword ptr [rbp - 48]
.L3f57a:
	inc r13d
	cmp r13d, dword ptr [rbp - 64]
	jae .L3f5ba
	mov r15d, esi
	test edx, edx
	jne .L3f2b1
	jmp .L3f5bd
.L3f590:
	mov dword ptr [rbp - 52], 0
	xor r15d, r15d
	jmp .L3f5bd
.L3f59c:
	xor r15d, r15d
	lea rbx, [rbp - 416]
	mov rdx, r14
	mov dword ptr [rbp - 52], 0
	jmp .L3f5bd
.L3f5b2:
	mov r14, rbx
	jmp .L3f640
.L3f5ba:
	mov r15d, esi
.L3f5bd:
	mov r14, rbx
	mov ebx, dword ptr [rbp - 52]
	test edx, edx
	jle .L3f640
	mov r13d, r15d
	mov eax, edx
	lea r15, [rbp - 800]
	xor r12d, r12d
	mov qword ptr [rbp - 64], rax
	mov dword ptr [rbp - 48], r13d
.L3f5de:
	mov eax, dword ptr [rbp + 4*r12 - 208]
	mov r13d, ebx
	mov rbx, qword ptr [r15]
	mov qword ptr [rbp - 80], rax
	vzeroupper
	call get_game_tick_time
	mov r10d, eax
	sub r10d, dword ptr [rbp - 72]
	mov r8d, dword ptr [rbp - 48]
	mov rcx, rbx
	mov ebx, r13d
	mov esi, 200
	mov rdi, r14
	lea rdx, [rip + aSheetsPartLlxI]
	mov r9d, r13d
	xor eax, eax
	push r10
	push qword ptr [rbp - 80]
	call measure_text_length_import
	add rsp, 16
	mov rdi, r14
	call write_log_line_39870
	inc r12
	add r15, 24
	cmp qword ptr [rbp - 64], r12
	jne .L3f5de
.L3f640:
	mov r13d, dword ptr [rbp - 56]
	xor r15d, r15d
	mov dword ptr [rbp - 48], r13d
.L3f64b:
	mov edi, 500
	vzeroupper
	call sleep_or_keep_waiting
	test al, al
	jne .L3ebae
.L3f660:
	add rsp, 1064
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size run_sheet_search_thread, . - run_sheet_search_thread
.endif

// Unsure: reads a file in 64 KB pieces and searches it for a 32-bit value.
.ifndef FROM_C_find_value_in_file
	.section .text.find_value_in_file,"ax",@progbits
	.globl find_value_in_file
	.type find_value_in_file,@function
find_value_in_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov ebx, dword ptr [rdi + 4]
	xor r15d, r15d
	mov dword ptr [rbp - 48], edx
	mov qword ptr [rbp - 64], rsi
	mov qword ptr [rbp - 72], rdi
	sub ebx, 16
	cmovb ebx, r15d
	cmp ebx, ecx
	cmovae ebx, ecx
	test ebx, ebx
	je .L3f76e
	mov eax, dword ptr [rbp - 48]
	xor r15d, r15d
	mov dword ptr [rbp - 44], ebx
	mov qword ptr [rbp - 56], rax
.L3f6b5:
	mov r12d, ebx
	mov eax, 65536
	mov rdx, qword ptr [rip + loose_files_long_29a790]
	mov rdi, qword ptr [rbp - 72]
	mov esi, r15d
	sub r12d, r15d
	cmp r12d, eax
	cmovae r12d, eax
	or esi, 16
	mov ecx, r12d
	call call_game_record_method
	cmp rax, r12
	jne .L3f76e
	cmp dword ptr [rbp - 48], 0
	jle .L3f720
	mov rbx, qword ptr [rbp - 56]
	mov r14, qword ptr [rbp - 64]
	mov r13d, r15d
	shr r12d, 3
	shr r13d, 3
.L3f702:
	mov rsi, qword ptr [rip + loose_files_long_29a790]
	mov rdi, r14
	mov edx, r12d
	mov rcx, r13
	call mark_matching_part_seen
	add r14, 24
	dec rbx
	jne .L3f702
.L3f720:
	rdtsc
	shl rdx, 32
	or rdx, rax
	sub rdx, qword ptr [rip + loose_files_long_29a788]
	cmp rdx, 3000000
	jb .L3f756
	xor edi, edi
	call sleep_or_keep_waiting
	mov ecx, eax
	rdtsc
	shl rdx, 32
	or rdx, rax
	mov qword ptr [rip + loose_files_long_29a788], rdx
	test cl, cl
	je .L3f76b
.L3f756:
	mov ebx, dword ptr [rbp - 44]
	add r15d, 65536
	cmp r15d, ebx
	jb .L3f6b5
	jmp .L3f76e
.L3f76b:
	mov ebx, dword ptr [rbp - 44]
.L3f76e:
	dec ebx
	cmp ebx, r15d
	setb al
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_value_in_file, . - find_value_in_file
.endif

// Reads layer/sheets.txt into a new zero-ended buffer.
.ifndef FROM_C_read_sheets_list_text
	.section .text.read_sheets_list_text,"ax",@progbits
	.globl read_sheets_list_text
	.type read_sheets_list_text,@function
read_sheets_list_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	lea rsi, [rbp - 32]
	lea rdi, [rip + aLayerSheetsTxt]
	mov qword ptr [rsi], 0
	call load_whole_file
	mov rbx, rax
	test rax, rax
	je .L3f7d8
	mov r15, qword ptr [rbp - 32]
	lea rdi, [r15 + 1]
	call malloc
	test rax, rax
	je .L3f7d8
	mov rdi, rax
	mov rsi, rbx
	mov rdx, r15
	mov r14, rax
	call memcpy_import
	mov byte ptr [r14 + r15], 0
	jmp .L3f7db
.L3f7d8:
	xor r14d, r14d
.L3f7db:
	mov rdi, rbx
	call free
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size read_sheets_list_text, . - read_sheets_list_text
.endif

// Records in which sheet a part was found and logs it unless the game knows it.
.ifndef FROM_C_note_sheet_part
	.section .text.note_sheet_part,"ax",@progbits
	.globl note_sheet_part
	.type note_sheet_part,@function
note_sheet_part:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	mov r15, rdi
	mov rdi, rdx
	mov qword ptr [rbp - 64], rcx
	mov r13, rdx
	mov rbx, rsi
	call read_game_record_field
	mov rdi, r15
	mov dword ptr [rbp - 44], eax
	mov qword ptr [rbp - 56], rdx
	call get_sheet_index_size
	mov edi, eax
	call malloc
	mov rdi, r15
	mov r14, rax
	call is_part_in_sheet_index
	test al, al
	je .L3f848
	lea r12, [rip + aTheGameKnowsIt]
	jmp .L3f878
.L3f848:
	lea rdi, [rbp - 288]
	mov rsi, r14
	mov qword ptr [rdi], r15
	mov eax, dword ptr [r13 + 48]
	or eax, dword ptr [rbx + 4]
	mov dword ptr [rdi + 8], eax
	call add_part_to_sheet_index
	test al, al
	je .L3f871
	lea r12, [rip + aNoted]
	jmp .L3f880
.L3f871:
	lea r12, [rip + aCouldNotBeNote]
.L3f878:
	mov rdi, r14
	call free
.L3f880:
	mov r10d, dword ptr [r13 + 4]
	mov r8d, dword ptr [r13 + 48]
	mov r9d, dword ptr [rbp - 44]
	lea rbx, [rbp - 288]
	lea rdx, [rip + aSheetsPartLlxI_0]
	mov esi, 220
	mov rcx, r15
	xor eax, eax
	mov rdi, rbx
	push r12
	push qword ptr [rbp - 64]
	push r10
	push qword ptr [rbp - 56]
	call measure_text_length_import
	add rsp, 32
	mov rdi, rbx
	call write_log_line_39870
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size note_sheet_part, . - note_sheet_part
.endif

// Calls the package parser when the block has at least eight bytes.
.ifndef FROM_C_read_mod_package_if_sized
	.section .text.read_mod_package_if_sized,"ax",@progbits
	.globl read_mod_package_if_sized
	.type read_mod_package_if_sized,@function
read_mod_package_if_sized:
	cmp rsi, 8
	jb inside_3fa1a
	.size read_mod_package_if_sized, . - read_mod_package_if_sized
.endif

// Walks the records of a packed block and registers each file in memory.
.ifndef FROM_C_unpack_mod_files
	.section .text.unpack_mod_files,"ax",@progbits
	.globl unpack_mod_files
	.type unpack_mod_files,@function
unpack_mod_files:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	mov rbx, rsi
	mov r14, rdi
	add rbx, rdi
	lea r12, [rbp - 160]
	lea r13, [rbp - 256]
.L3f909:
	mov edx, 4
	lea rdi, [rbp - 44]
	mov rsi, r14
	call memcpy_import
	lea rsi, [r14 + 4]
	mov edx, 4
	lea rdi, [rbp - 48]
	call memcpy_import
	lea r15, [r14 + 8]
	mov qword ptr [rbp - 56], 0
	mov eax, dword ptr [rbp - 44]
	test eax, eax
	jns .L3f974
	mov rax, rbx
	sub rax, r15
	cmp rax, 8
	jb .L3fa09
	mov edx, 8
	lea rdi, [rbp - 56]
	mov rsi, r15
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	mov ecx, 2147483647
	and eax, ecx
	mov dword ptr [rbp - 44], eax
	add r14, 16
	mov r15, r14
.L3f974:
	lea ecx, [rax - 96]
	cmp ecx, -95
	jb .L3fa09
	mov edx, eax
	mov rax, rbx
	sub rax, r15
	mov ecx, dword ptr [rbp - 48]
	add rcx, rdx
	cmp rax, rcx
	jb .L3fa09
	mov rdi, r12
	mov rsi, r15
	call memcpy_import
	mov r14d, dword ptr [rbp - 44]
	mov byte ptr [rbp + r14 - 160], 0
	mov rdi, r12
	mov rsi, r13
	call normalize_mod_path
	test al, al
	je .L3f9ed
	mov rdi, r13
	call get_or_take_file_slot
	mov r14d, dword ptr [rbp - 44]
	mov ecx, dword ptr [rbp - 48]
	test rax, rax
	je .L3f9f0
	lea rdx, [r15 + r14]
	mov qword ptr [rax + 96], rdx
	mov dword ptr [rax + 104], ecx
	mov dword ptr [rax + 108], 0
	mov rdx, qword ptr [rbp - 56]
	mov qword ptr [rax + 128], rdx
	jmp .L3f9f0
.L3f9ed:
	mov ecx, dword ptr [rbp - 48]
.L3f9f0:
	add ecx, r14d
	add r15, rcx
	mov rax, rbx
	sub rax, r15
	mov r14, r15
	cmp rax, 7
	ja .L3f909
.L3fa09:
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_3fa1a
inside_3fa1a:
	ret
	.size unpack_mod_files, . - unpack_mod_files
.endif

// Lowercases and cleans a path into a 96-byte buffer and rejects empty or long ones.
.ifndef FROM_C_normalize_mod_path
	.section .text.normalize_mod_path,"ax",@progbits
	.globl normalize_mod_path
	.type normalize_mod_path,@function
normalize_mod_path:
	push rbp
	mov rbp, rsp
	mov r8b, byte ptr [rdi]
	test r8b, r8b
	je .L3fa8d
	inc rdi
	xor edx, edx
	mov eax, 47
.L3fa31:
	lea rcx, [rdx + 1]
	cmp rcx, 95
	ja .L3fa9b
	cmp r8b, 92
	movzx r9d, r8b
	cmove r9d, eax
	lea r8d, [r9 - 65]
	mov r10d, r9d
	or r10b, 32
	cmp r8b, 26
	movzx r8d, r10b
	cmovae r8d, r9d
	cmp r8b, 47
	jne .L3fa75
	test rdx, rdx
	je .L3fa7b
	cmp byte ptr [rsi + rdx - 1], 47
	jne .L3fa75
	mov rcx, rdx
	jmp .L3fa7d
.L3fa75:
	mov byte ptr [rsi + rdx], r8b
	jmp .L3fa7d
.L3fa7b:
	xor ecx, ecx
.L3fa7d:
	mov r8b, byte ptr [rdi]
	inc rdi
	mov rdx, rcx
	test r8b, r8b
	jne .L3fa31
	jmp .L3fa8f
.L3fa8d:
	xor ecx, ecx
.L3fa8f:
	mov byte ptr [rsi + rcx], 0
	test rcx, rcx
	setne al
	jmp .L3fa9d
.L3fa9b:
	xor eax, eax
.L3fa9d:
	pop rbp
	ret
	.size normalize_mod_path, . - normalize_mod_path
.endif

// Finds the written-file slot of a name or takes a free one of 256.
.ifndef FROM_C_get_or_take_file_slot
	.section .text.get_or_take_file_slot,"ax",@progbits
	.globl get_or_take_file_slot
	.type get_or_take_file_slot,@function
get_or_take_file_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, rdi
	xor r12d, r12d
	lea rbx, [rip + loose_files_data_29a7a0]
.L3fab7:
	lea r15, [rbx + r12]
	mov rdi, r15
	mov rsi, r14
	call strcmp
	test eax, eax
	je .L3fb18
	add r12, 136
	cmp r12, 34816
	jne .L3fab7
	xor r15d, r15d
	xor eax, eax
.L3fadf:
	cmp byte ptr [rax + rbx], 0
	je .L3faf5
	add rax, 136
	cmp rax, 34816
	jne .L3fadf
	jmp .L3fb18
.L3faf5:
	add rbx, rax
	mov edx, 95
	mov rdi, rbx
	mov rsi, r14
	call strncpy
	mov rdi, r14
	mov esi, 1
	call set_packaged_file_hidden
	mov r15, rbx
.L3fb18:
	mov rax, r15
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_or_take_file_slot, . - get_or_take_file_slot
.endif

// Returns the address of the written-file table.
.ifndef FROM_C_get_file_slot_table
	.section .text.get_file_slot_table,"ax",@progbits
	.globl get_file_slot_table
	.type get_file_slot_table,@function
get_file_slot_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + loose_files_data_29a7a0]
	pop rbp
	ret
	.size get_file_slot_table, . - get_file_slot_table
.endif

// Returns the slot of a written file by name if it is not deleted.
.ifndef FROM_C_find_written_file
	.section .text.find_written_file,"ax",@progbits
	.globl find_written_file
	.type find_written_file,@function
find_written_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	lea rsi, [rbp - 144]
	call normalize_mod_path
	xor ebx, ebx
	test al, al
	je .L3fb96
	lea r12, [rip + loose_files_data_29a7a0]
	lea r14, [rbp - 144]
	xor r13d, r13d
.L3fb65:
	lea r15, [r12 + r13]
	mov rdi, r15
	mov rsi, r14
	call strcmp
	test eax, eax
	je .L3fb8a
	add r13, 136
	cmp r13, 34816
	jne .L3fb65
	jmp .L3fb96
.L3fb8a:
	xor ebx, ebx
	cmp dword ptr [r13 + r12 + 116], 0
	cmove rbx, r15
.L3fb96:
	mov rax, rbx
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_written_file, . - find_written_file
.endif

// Replaces the in-memory contents of a file with new data.
.ifndef FROM_C_write_virtual_file
	.section .text.write_virtual_file,"ax",@progbits
	.globl write_virtual_file
	.type write_virtual_file,@function
write_virtual_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 96
	mov rbx, rdx
	mov r14, rsi
	lea rsi, [rbp - 128]
	call normalize_mod_path
	test al, al
	je .L3fc7e
	lea rdi, [rbp - 128]
	call is_program_write_refused
	test al, al
	jne .L3fc7e
	lea rdi, [rbp - 128]
	call get_or_take_file_slot
	test rax, rax
	je .L3fc7e
	mov r15, rax
	mov r12d, dword ptr [rax + 104]
	mov eax, 1
	xchg dword ptr [r15 + 124], eax
	mov eax, dword ptr [r15 + 108]
	test rax, rax
	je .L3fc0f
	cmp rax, rbx
	jae .L3fc17
.L3fc0f:
	mov dword ptr [r15 + 104], 0
.L3fc17:
	mov rax, rbx
	shr rax
	lea rdx, [rbx + rax]
	add rdx, 64
	mov rdi, r15
	mov rsi, rbx
	call grow_file_slot_buffer
	test rax, rax
	je .L3fc5c
	mov rdi, qword ptr [r15 + 96]
	mov rsi, r14
	mov rdx, rbx
	call memcpy_import
	mov dword ptr [r15 + 104], ebx
	mov dword ptr [r15 + 116], 0
	mov rdi, r15
	call stamp_file_changed
	mov al, 1
	jmp .L3fc80
.L3fc5c:
	mov dword ptr [r15 + 104], r12d
	xor eax, eax
	xchg dword ptr [r15 + 124], eax
	xor eax, eax
	cmp qword ptr [r15 + 96], 0
	jne .L3fc80
	cmp dword ptr [r15 + 116], 0
	jne .L3fc7e
	mov rdi, r15
	call release_file_slot_data
.L3fc7e:
	xor eax, eax
.L3fc80:
	add rsp, 96
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size write_virtual_file, . - write_virtual_file
.endif

// Refuses writing .asi and .dll files and logs the first few attempts.
.ifndef FROM_C_is_program_write_refused
	.section .text.is_program_write_refused,"ax",@progbits
	.globl is_program_write_refused
	.type is_program_write_refused,@function
is_program_write_refused:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 144
	mov rbx, rdi
	call strlen
	cmp rax, 4
	jb .L3fcd7
	lea r14, [rbx + rax]
	add r14, -4
	lea rsi, [rip + aAsi]
	mov rdi, r14
	call strcmp
	test eax, eax
	je .L3fcdb
	lea rsi, [rip + aDll]
	mov rdi, r14
	call strcmp
	test eax, eax
	je .L3fcdb
.L3fcd7:
	xor eax, eax
	jmp .L3fd19
.L3fcdb:
	mov eax, dword ptr [rip + loose_files_int_2a3000]
	lea ecx, [rax + 1]
	mov dword ptr [rip + loose_files_int_2a3000], ecx
	cmp eax, 7
	jg .L3fd17
	lea rdx, [rip + aRefusedWriting]
	lea r14, [rbp - 160]
	mov esi, 136
	mov rdi, r14
	mov rcx, rbx
	xor eax, eax
	call measure_text_length_import
	mov rdi, r14
	call write_log_line_39870
.L3fd17:
	mov al, 1
.L3fd19:
	add rsp, 144
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_program_write_refused, . - is_program_write_refused
.endif

// Gets size and time of a file from written files or the mod package.
.ifndef FROM_C_find_file_info
	.section .text.find_file_info,"ax",@progbits
	.globl find_file_info
	.type find_file_info,@function
find_file_info:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 96
	mov rbx, rsi
	lea rsi, [rbp - 128]
	call normalize_mod_path
	test al, al
	je .L3fda7
	xor r15d, r15d
	lea r12, [rip + loose_files_data_29a7a0]
	lea r14, [rbp - 128]
.L3fd52:
	lea rdi, [r12 + r15]
	mov rsi, r14
	call strcmp
	test eax, eax
	je .L3fdab
	add r15, 136
	cmp r15, 34816
	jne .L3fd52
	lea rdi, [rbp - 128]
	call find_package_file_index
	test eax, eax
	js .L3fda7
	mov r14d, eax
	mov edi, eax
	call get_package_record
	mov r15, qword ptr [rax]
	mov edi, r14d
	call get_package_record
	mov rax, qword ptr [rax + 8]
	mov qword ptr [rbx], r15
	mov qword ptr [rbx + 8], rax
	mov dword ptr [rbx + 16], r14d
	mov al, 1
	jmp .L3fdcf
.L3fda7:
	xor eax, eax
	jmp .L3fdcf
.L3fdab:
	mov eax, dword ptr [r15 + r12 + 104]
	mov rcx, qword ptr [r15 + r12 + 128]
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], rcx
	mov dword ptr [rbx + 16], 4294967295
	cmp dword ptr [r15 + r12 + 116], 0
	sete al
.L3fdcf:
	add rsp, 96
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size find_file_info, . - find_file_info
.endif

// Reads a whole file into newly allocated memory and returns its size.
.ifndef FROM_C_load_whole_file
	.section .text.load_whole_file,"ax",@progbits
	.globl load_whole_file
	.type load_whole_file,@function
load_whole_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov rbx, rsi
	mov r12, rdi
	lea rsi, [rbp - 56]
	call find_file_info
	test al, al
	je .L3fe34
	mov r15, qword ptr [rbp - 56]
	lea rdi, [r15 + 1]
	call malloc
	test rax, rax
	je .L3fe34
	mov r14, rax
	mov edi, dword ptr [rbp - 40]
	test edi, edi
	js .L3fe39
	xor esi, esi
	mov rdx, r14
	mov rcx, r15
	call read_mod_package_file
	cmp rax, r15
	je .L3fe50
	mov rdi, r14
	call free
.L3fe34:
	xor r14d, r14d
	jmp .L3fe53
.L3fe39:
	mov rdi, r12
	call find_written_file
	mov rsi, qword ptr [rax + 96]
	mov rdi, r14
	mov rdx, r15
	call memcpy_import
.L3fe50:
	mov qword ptr [rbx], r15
.L3fe53:
	mov rax, r14
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size load_whole_file, . - load_whole_file
.endif

// Returns a writable slot for a file, first copying a packaged one of up to 8 MB.
.ifndef FROM_C_open_file_for_writing
	.section .text.open_file_for_writing,"ax",@progbits
	.globl open_file_for_writing
	.type open_file_for_writing,@function
open_file_for_writing:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov r14, rdi
	lea rsi, [rbp - 72]
	call find_file_info
	test al, al
	je .L3ff3c
	cmp dword ptr [rbp - 56], 0
	js .L3ff3c
	mov qword ptr [rbp - 48], 0
	cmp qword ptr [rbp - 72], 8388608
	ja .L3ff73
	lea rsi, [rbp - 48]
	mov rdi, r14
	call load_whole_file
	test rax, rax
	je .L3ff73
	mov rbx, rax
	lea r15, [rbp - 176]
	mov rdi, r14
	mov rsi, r15
	call normalize_mod_path
	xor r12d, r12d
	lea r13, [rip + loose_files_data_29a7a0]
.L3fedf:
	lea r14, [r12 + r13]
	mov rdi, r14
	mov rsi, r15
	call strcmp
	test eax, eax
	je .L3ff55
	add r12, 136
	cmp r12, 34816
	jne .L3fedf
	lea rdi, [rbp - 176]
	call get_or_take_file_slot
	test rax, rax
	je .L3ff6b
	mov ecx, 1
	xchg dword ptr [rax + 124], ecx
	mov qword ptr [rax + 96], rbx
	mov ecx, dword ptr [rbp - 48]
	mov dword ptr [rax + 104], ecx
	inc ecx
	mov dword ptr [rax + 108], ecx
	mov rcx, qword ptr [rbp - 64]
	mov qword ptr [rax + 128], rcx
	xor ecx, ecx
	xchg dword ptr [rax + 124], ecx
	jmp .L3ff75
.L3ff3c:
	mov rdi, r14
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp find_written_file
.L3ff55:
	mov rdi, rbx
	call free
	xor eax, eax
	cmp dword ptr [r12 + r13 + 116], 0
	cmove rax, r14
	jmp .L3ff75
.L3ff6b:
	mov rdi, rbx
	call free
.L3ff73:
	xor eax, eax
.L3ff75:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size open_file_for_writing, . - open_file_for_writing
.endif

// Writes bytes at an offset of a file and extends its size.
.ifndef FROM_C_write_virtual_file_range
	.section .text.write_virtual_file_range,"ax",@progbits
	.globl write_virtual_file_range
	.type write_virtual_file_range,@function
write_virtual_file_range:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rcx
	mov r12, rdx
	mov r13, rsi
	lea r14, [rcx + rsi]
	mov rsi, r14
	call reserve_virtual_file
	mov rbx, rax
	test rax, rax
	je .L3ffee
	mov edi, dword ptr [rbx + 104]
	mov rdx, r13
	sub rdx, rdi
	jbe .L3ffc8
	add rdi, qword ptr [rbx + 96]
	xor esi, esi
	call memset
.L3ffc8:
	add r13, qword ptr [rbx + 96]
	mov rdi, r13
	mov rsi, r12
	mov rdx, r15
	call memcpy_import
	mov eax, dword ptr [rbx + 104]
	cmp r14, rax
	jbe .L3ffe6
	mov dword ptr [rbx + 104], r14d
.L3ffe6:
	mov rdi, rbx
	call stamp_file_changed
.L3ffee:
	test rbx, rbx
	setne al
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size write_virtual_file_range, . - write_virtual_file_range
.endif

// Gets a writable file slot with room for the wanted size.
.ifndef FROM_C_reserve_virtual_file
	.section .text.reserve_virtual_file,"ax",@progbits
	.globl reserve_virtual_file
	.type reserve_virtual_file,@function
reserve_virtual_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 120
	mov r14, rsi
	mov r15, rdi
	lea rsi, [rbp - 144]
	call normalize_mod_path
	test al, al
	je .L40036
	lea rdi, [rbp - 144]
	call is_program_write_refused
	test al, al
	je .L40046
.L40036:
	xor ebx, ebx
.L40038:
	mov rax, rbx
	add rsp, 120
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L40046:
	mov rdi, r15
	call open_file_for_writing
	mov rbx, rax
	test rax, rax
	je .L40066
.L40056:
	cmp dword ptr [rbx + 116], 0
	je .L4008c
	xor eax, eax
	mov dword ptr [rbx + 104], eax
	mov dword ptr [rbx + 116], eax
	jmp .L4008f
.L40066:
	lea rsi, [rbp - 48]
	mov rdi, r15
	call find_file_info
	test al, al
	jne .L40036
	lea rdi, [rbp - 144]
	call get_or_take_file_slot
	mov rbx, rax
	test rax, rax
	jne .L40056
	jmp .L40036
.L4008c:
	mov eax, dword ptr [rbx + 104]
.L4008f:
	cmp rax, r14
	cmovbe rax, r14
	lea rdx, [rax + 2*rax]
	shr rdx
	add rdx, 64
	mov rdi, rbx
	mov rsi, r14
	call grow_file_slot_buffer
	test rax, rax
	jne .L40038
	cmp qword ptr [rbx + 96], 0
	jne .L40036
	cmp dword ptr [rbx + 116], 0
	jne .L40036
	mov rdi, rbx
	call release_file_slot_data
	jmp .L40036
	.size reserve_virtual_file, . - reserve_virtual_file
.endif

// Sets a file slot's write time and change number.
.ifndef FROM_C_stamp_file_changed
	.section .text.stamp_file_changed,"ax",@progbits
	.globl stamp_file_changed
	.type stamp_file_changed,@function
stamp_file_changed:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	xorps xmm0, xmm0
	lea r14, [rbp - 32]
	movaps xmmword ptr [r14], xmm0
	mov rdi, r14
	xor esi, esi
	call snprintf_import
	imul rax, qword ptr [r14], 1000000
	mov ecx, dword ptr [r14 + 8]
	add rax, rcx
	lea rax, [rax + 4*rax]
	movabs rcx, 116444736000000000
	lea rax, [rcx + 2*rax]
	mov qword ptr [rbx + 128], rax
	cmp byte ptr [rip + loose_files_byte_2a2fa0], 0
	je .L40147
	lea r14, [rip + loose_files_byte_2a2fa0]
	mov rdi, r14
	call strlen
	mov rdi, rbx
	mov rsi, r14
	mov rdx, rax
	call strncmp
	test eax, eax
	je .L40158
.L40147:
	mov eax, dword ptr [rip + loose_files_int_2a3004]
	inc eax
	mov dword ptr [rip + loose_files_int_2a3004], eax
	mov dword ptr [rbx + 112], eax
.L40158:
	xor eax, eax
	xchg dword ptr [rbx + 124], eax
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size stamp_file_changed, . - stamp_file_changed
.endif

// Makes a file at least or exactly the given size.
.ifndef FROM_C_resize_virtual_file
	.section .text.resize_virtual_file,"ax",@progbits
	.globl resize_virtual_file
	.type resize_virtual_file,@function
resize_virtual_file:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	call reserve_virtual_file
	mov r14, rax
	test rax, rax
	je .L401a0
	mov edi, dword ptr [r14 + 104]
	mov rdx, rbx
	sub rdx, rdi
	jbe .L40194
	add rdi, qword ptr [r14 + 96]
	xor esi, esi
	call memset
.L40194:
	mov dword ptr [r14 + 104], ebx
	mov rdi, r14
	call stamp_file_changed
.L401a0:
	test r14, r14
	setne al
	pop rbx
	pop r14
	pop rbp
	ret
	.size resize_virtual_file, . - resize_virtual_file
.endif

// Marks a file as deleted and sets its size to zero.
.ifndef FROM_C_delete_virtual_file
	.section .text.delete_virtual_file,"ax",@progbits
	.globl delete_virtual_file
	.type delete_virtual_file,@function
delete_virtual_file:
	push rbp
	mov rbp, rsp
	sub rsp, 128
	lea rsi, [rbp - 96]
	call normalize_mod_path
	test al, al
	je .L4020e
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 120]
	call find_file_info
	test al, al
	je .L4020e
	lea rdi, [rbp - 96]
	call get_or_take_file_slot
	test rax, rax
	je .L4020e
	mov ecx, 1
	xchg dword ptr [rax + 124], ecx
	mov qword ptr [rax + 116], 1
	mov dword ptr [rax + 104], 0
	mov rdi, rax
	call stamp_file_changed
	lea rdi, [rbp - 96]
	call create_parent_folder
	mov al, 1
	jmp .L40210
.L4020e:
	xor eax, eax
.L40210:
	add rsp, 128
	pop rbp
	ret
	.size delete_virtual_file, . - delete_virtual_file
.endif

// Cuts a path at its last slash and creates that folder if missing.
.ifndef FROM_C_create_parent_folder
	.section .text.create_parent_folder,"ax",@progbits
	.globl create_parent_folder
	.type create_parent_folder,@function
create_parent_folder:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 104
	mov rsi, rdi
	lea rbx, [rbp - 112]
	mov rdi, rbx
	call copy_string_bounded_import
	mov rdi, rbx
	mov esi, 47
	call strrchr
	test rax, rax
	je .L4025c
	mov byte ptr [rax], 0
	lea rdi, [rbp - 112]
	call does_folder_exist
	test al, al
	jne .L4025c
	lea rdi, [rbp - 112]
	call create_virtual_folder
.L4025c:
	add rsp, 104
	pop rbx
	pop rbp
	ret
	.size create_parent_folder, . - create_parent_folder
.endif

// Copies a file to a new name and deletes the old one.
.ifndef FROM_C_rename_virtual_file
	.section .text.rename_virtual_file,"ax",@progbits
	.globl rename_virtual_file
	.type rename_virtual_file,@function
rename_virtual_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	mov rbx, rsi
	lea rsi, [rbp - 144]
	call normalize_mod_path
	test al, al
	je .L4031e
	lea rsi, [rbp - 240]
	mov rdi, rbx
	call normalize_mod_path
	test al, al
	je .L4031e
	lea rdi, [rbp - 144]
	call open_file_for_writing
	test rax, rax
	je .L4031e
	mov r14, rax
	lea rdi, [rbp - 144]
	lea rsi, [rbp - 240]
	call strcmp
	mov bl, 1
	test eax, eax
	je .L40320
	mov rsi, qword ptr [r14 + 96]
	mov edx, dword ptr [r14 + 104]
	lea rdi, [rbp - 240]
	call write_virtual_file
	test al, al
	je .L4031e
	lea rdi, [rbp - 240]
	call find_written_file
	test rax, rax
	je .L402fe
	mov dword ptr [rax + 120], 0
.L402fe:
	lea rdi, [rbp - 144]
	call find_package_file_index
	test eax, eax
	js .L40334
.L4030e:
	lea rdi, [rbp - 144]
	call delete_virtual_file
	mov ebx, eax
	jmp .L40320
.L4031e:
	xor ebx, ebx
.L40320:
	mov eax, ebx
	add rsp, 200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L40334:
	lea r14, [rip + loose_files_data_29a7a0]
	lea rsi, [rbp - 144]
	mov rdi, r14
	call strcmp
	test eax, eax
	je .L40372
	lea r14, [rip + loose_files_data_29a7a0]
	lea r15, [rbp - 144]
.L4035c:
	add r14, 136
	mov rdi, r14
	mov rsi, r15
	call strcmp
	test eax, eax
	jne .L4035c
.L40372:
	cmp dword ptr [r14 + 108], 0
	je .L4030e
	lea r12, [rip + loose_files_data_29a7a0]
	lea r14, [rbp - 144]
	xor r13d, r13d
.L4038a:
	lea r15, [r12 + r13]
	mov rdi, r15
	mov rsi, r14
	call strcmp
	test eax, eax
	je .L403b0
	add r13, 136
	cmp r13, 34816
	jne .L4038a
	xor r15d, r15d
.L403b0:
	mov rdi, r15
	call release_file_slot_data
	lea rdi, [rbp - 144]
	call create_parent_folder
	jmp .L40320
	.size rename_virtual_file, . - rename_virtual_file
.endif

// Stores a number in the slot of a written file.
.ifndef FROM_C_set_file_attribute_value
	.section .text.set_file_attribute_value,"ax",@progbits
	.globl set_file_attribute_value
	.type set_file_attribute_value,@function
set_file_attribute_value:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	call find_written_file
	test rax, rax
	je .L403de
	mov dword ptr [rax + 120], ebx
.L403de:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size set_file_attribute_value, . - set_file_attribute_value
.endif

// Clears the packaged-file hidden flag and resets the slot's data.
.ifndef FROM_C_release_file_slot_data
	.section .text.release_file_slot_data,"ax",@progbits
	.globl release_file_slot_data
	.type release_file_slot_data,@function
release_file_slot_data:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	xor esi, esi
	call set_packaged_file_hidden
	cmp dword ptr [rbx + 108], 0
	je .L40404
	mov rdi, qword ptr [rbx + 96]
	call free
.L40404:
	mov edx, 136
	mov rdi, rbx
	xor esi, esi
	add rsp, 8
	pop rbx
	pop rbp
	jmp memset
	.size release_file_slot_data, . - release_file_slot_data
.endif

// Drops a written file's slot data and marks it gone.
.ifndef FROM_C_forget_written_file
	.section .text.forget_written_file,"ax",@progbits
	.globl forget_written_file
	.type forget_written_file,@function
forget_written_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 104
	lea rsi, [rbp - 128]
	call normalize_mod_path
	test al, al
	je .L404a9
	xor r14d, r14d
	lea r15, [rip + loose_files_data_29a7a0]
	lea rbx, [rbp - 128]
.L40441:
	lea rdi, [r15 + r14]
	mov rsi, rbx
	call strcmp
	test eax, eax
	je .L40463
	add r14, 136
	cmp r14, 34816
	jne .L40441
	jmp .L404a9
.L40463:
	cmp dword ptr [r14 + r15 + 116], 0
	jne .L404a9
	mov eax, 1
	xchg dword ptr [r14 + r15 + 124], eax
	mov dword ptr [r14 + r15 + 112], 0
	cmp dword ptr [r14 + r15 + 108], 0
	je .L40490
	mov rdi, qword ptr [r14 + r15 + 96]
	call free
.L40490:
	xorps xmm0, xmm0
	movups xmmword ptr [r14 + r15 + 96], xmm0
	mov dword ptr [r14 + r15 + 116], 1
	xor eax, eax
	xchg dword ptr [r14 + r15 + 124], eax
.L404a9:
	add rsp, 104
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size forget_written_file, . - forget_written_file
.endif

// Stores a time value on a writable file slot.
.ifndef FROM_C_set_virtual_file_time
	.section .text.set_virtual_file_time,"ax",@progbits
	.globl set_virtual_file_time
	.type set_virtual_file_time,@function
set_virtual_file_time:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call open_file_for_writing
	test rax, rax
	je .L404ce
	mov qword ptr [rax + 128], rbx
.L404ce:
	test rax, rax
	setne al
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size set_virtual_file_time, . - set_virtual_file_time
.endif

// Returns the file time of the year 1970.
.ifndef FROM_C_get_default_file_time
	.section .text.get_default_file_time,"ax",@progbits
	.globl get_default_file_time
	.type get_default_file_time,@function
get_default_file_time:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	xorps xmm0, xmm0
	lea rbx, [rbp - 32]
	movaps xmmword ptr [rbx], xmm0
	mov rdi, rbx
	xor esi, esi
	call snprintf_import
	mov eax, dword ptr [rbx + 8]
	imul rcx, qword ptr [rbx], 1000000
	add rcx, rax
	lea rax, [rcx + 4*rcx]
	movabs rcx, 116444736000000000
	lea rax, [rcx + 2*rax]
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size get_default_file_time, . - get_default_file_time
.endif

// Sets or clears a flag on a packaged file's entry.
.ifndef FROM_C_set_packaged_file_hidden
	.section .text.set_packaged_file_hidden,"ax",@progbits
	.globl set_packaged_file_hidden
	.type set_packaged_file_hidden,@function
set_packaged_file_hidden:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	call find_package_file_index
	mov edi, eax
	call get_package_record
	test rax, rax
	je .L40546
	mov ecx, dword ptr [rax + 32]
	and ecx, -3
	movzx edx, bl
	lea ecx, [rcx + 2*rdx]
	mov dword ptr [rax + 32], ecx
.L40546:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size set_packaged_file_hidden, . - set_packaged_file_hidden
.endif

// Makes sure a file slot's buffer is large enough, copying old contents.
.ifndef FROM_C_grow_file_slot_buffer
	.section .text.grow_file_slot_buffer,"ax",@progbits
	.globl grow_file_slot_buffer
	.type grow_file_slot_buffer,@function
grow_file_slot_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdx
	mov rbx, rdi
	mov eax, dword ptr [rdi + 108]
	test rax, rax
	je .L40574
	cmp rax, rsi
	jb .L40574
	mov eax, 1
	xchg dword ptr [rbx + 124], eax
	jmp .L405cf
.L40574:
	xor eax, eax
	cmp r14, rsi
	jbe .L405d2
	mov rcx, r14
	shr rcx, 32
	jne .L405d2
	mov rdi, r14
	call malloc
	test rax, rax
	je .L405b4
	mov r15, rax
	mov edx, dword ptr [rbx + 104]
	test rdx, rdx
	je .L405a8
	mov rsi, qword ptr [rbx + 96]
	mov rdi, r15
	call memcpy_import
.L405a8:
	cmp dword ptr [rbx + 108], 0
	je .L405b8
	mov rdi, qword ptr [rbx + 96]
	jmp .L405ba
.L405b4:
	xor eax, eax
	jmp .L405d2
.L405b8:
	xor edi, edi
.L405ba:
	mov eax, 1
	xchg dword ptr [rbx + 124], eax
	mov qword ptr [rbx + 96], r15
	mov dword ptr [rbx + 108], r14d
	call free
.L405cf:
	mov rax, rbx
.L405d2:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size grow_file_slot_buffer, . - grow_file_slot_buffer
.endif

// Looks through the files under mods for one whose name matches.
.ifndef FROM_C_find_mod_file_by_name
	.section .text.find_mod_file_by_name,"ax",@progbits
	.globl find_mod_file_by_name
	.type find_mod_file_by_name,@function
find_mod_file_by_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, rsi
	mov rbx, rdi
	lea rsi, [rip + aMods]
	xor edx, edx
	call list_mod_files_in_folder
	mov r13, qword ptr [rbx]
	test r13, r13
	je .L52f1e
	lea r15, [rip + aMods]
	lea r12, [rbp - 64]
.L52eea:
	mov rdi, r13
	mov rsi, r14
	call is_same_dll_name
	test al, al
	jne .L52f1e
	mov rdi, r12
	mov rsi, r15
	mov rdx, r13
	call list_mod_files_in_folder
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbx + 16], rax
	movups xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [rbx], xmm0
	mov r13, qword ptr [rbx]
	test r13, r13
	jne .L52eea
.L52f1e:
	mov rax, rbx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_mod_file_by_name, . - find_mod_file_by_name
.endif

// Collects the next file name after a given one inside a mod folder.
.ifndef FROM_C_list_mod_files_in_folder
	.section .text.list_mod_files_in_folder,"ax",@progbits
	.globl list_mod_files_in_folder
	.type list_mod_files_in_folder,@function
list_mod_files_in_folder:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 64
	mov rbx, rdi
	lea rax, [rbp - 72]
	mov qword ptr [rax], rsi
	lea rcx, [rbp - 64]
	mov qword ptr [rcx], rdx
	xorps xmm0, xmm0
	movups xmmword ptr [rdi], xmm0
	mov qword ptr [rdi + 16], 0
	lea r14, [rbp - 96]
	mov qword ptr [r14], rax
	mov qword ptr [r14 + 8], rcx
	mov qword ptr [r14 + 16], rdi
	xor r12d, r12d
	lea r15, [rbp - 56]
.L535cb:
	call get_file_slot_table
	cmp dword ptr [rax + r12 + 116], 0
	jne .L535f6
	add rax, r12
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rbp - 40], 0
	mov rdi, r14
	mov rsi, r15
	call consider_folder_entry
.L535f6:
	add r12, 136
	cmp r12, 34816
	jne .L535cb
	call get_package_file_count
	test eax, eax
	jle .L53660
	xor r14d, r14d
	lea r15, [rbp - 96]
	lea r12, [rbp - 56]
.L5361a:
	mov edi, r14d
	call get_package_record
	test byte ptr [rax + 32], 1
	je .L53653
	mov edi, r14d
	call get_package_file_name
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 48], 0
	mov edi, r14d
	call get_package_record
	mov qword ptr [rbp - 40], rax
	mov rdi, r15
	mov rsi, r12
	call consider_folder_entry
.L53653:
	inc r14d
	call get_package_file_count
	cmp r14d, eax
	jl .L5361a
.L53660:
	mov rax, rbx
	add rsp, 64
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size list_mod_files_in_folder, . - list_mod_files_in_folder
.endif

// Keeps the smallest .dll or .asi name after the previous one while listing.
.ifndef FROM_C_consider_folder_entry
	.section .text.consider_folder_entry,"ax",@progbits
	.globl consider_folder_entry
	.type consider_folder_entry,@function
consider_folder_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	mov r15, rdi
	mov r14, qword ptr [rsi]
	mov rax, qword ptr [rdi]
	mov r13, qword ptr [rax]
	mov rdi, r13
	call strlen
	mov r12, rax
	mov rdi, r14
	mov rsi, r13
	mov rdx, rax
	call strcasecmp
	test eax, eax
	jne .L53f27
	add r12, r14
	mov rdi, r12
	mov esi, 47
	call strchr
	test rax, rax
	je .L53f36
.L53f27:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L53f36:
	lea rsi, [rip + aDll]
	mov rdi, r14
	call has_file_extension
	test al, al
	jne .L53f5c
	lea rsi, [rip + aAsi]
	mov rdi, r14
	call has_file_extension
	test al, al
	je .L53f27
.L53f5c:
	mov rax, qword ptr [r15 + 8]
	mov rcx, qword ptr [rax]
	test rcx, rcx
	je .L5400a
	mov dil, byte ptr [r14]
	xor eax, eax
	test dil, dil
	je .L53fde
	lea rdx, [r14 + 1]
	mov esi, 47
.L53f7f:
	lea r8d, [rdi - 65]
	mov r9d, edi
	or r9b, 32
	cmp dil, 92
	movzx r10d, dil
	cmove r10d, esi
	cmp r8b, 26
	movzx edi, r9b
	cmovae edi, r10d
	movzx r8d, byte ptr [rcx]
	lea r9d, [r8 - 65]
	mov r10d, r8d
	or r10b, 32
	cmp r8b, 92
	cmove r8d, esi
	cmp r9b, 26
	movzx r9d, r10b
	cmovae r9d, r8d
	cmp dil, r9b
	jne .L53fda
	inc rcx
	mov dil, byte ptr [rdx]
	inc rdx
	test dil, dil
	jne .L53f7f
	jmp .L53fde
.L53fda:
	movzx eax, dil
.L53fde:
	movzx ecx, byte ptr [rcx]
	lea edx, [rcx - 65]
	mov esi, ecx
	or sil, 32
	cmp cl, 92
	mov edi, 47
	cmovne edi, ecx
	cmp dl, 26
	movzx ecx, sil
	cmovae ecx, edi
	movzx ecx, cl
	cmp eax, ecx
	jbe .L53f27
.L5400a:
	mov rax, qword ptr [r15 + 16]
	mov rdx, qword ptr [rax]
	test rdx, rdx
	je .L540bb
	mov dil, byte ptr [r14]
	xor ecx, ecx
	test dil, dil
	je .L5408b
	inc r14
	mov esi, 47
.L5402c:
	lea r8d, [rdi - 65]
	mov r9d, edi
	or r9b, 32
	cmp dil, 92
	movzx r10d, dil
	cmove r10d, esi
	cmp r8b, 26
	movzx edi, r9b
	cmovae edi, r10d
	movzx r8d, byte ptr [rdx]
	lea r9d, [r8 - 65]
	mov r10d, r8d
	or r10b, 32
	cmp r8b, 92
	cmove r8d, esi
	cmp r9b, 26
	movzx r9d, r10b
	cmovae r9d, r8d
	cmp dil, r9b
	jne .L54087
	inc rdx
	mov dil, byte ptr [r14]
	inc r14
	test dil, dil
	jne .L5402c
	jmp .L5408b
.L54087:
	movzx ecx, dil
.L5408b:
	movzx edx, byte ptr [rdx]
	lea esi, [rdx - 65]
	mov edi, edx
	or dil, 32
	cmp dl, 92
	mov r8d, 47
	cmovne r8d, edx
	cmp sil, 26
	movzx edx, dil
	cmovae edx, r8d
	movzx edx, dl
	cmp ecx, edx
	jae .L53f27
.L540bb:
	mov rcx, qword ptr [rbx + 16]
	mov qword ptr [rax + 16], rcx
	movups xmm0, xmmword ptr [rbx]
	movups xmmword ptr [rax], xmm0
	jmp .L53f27
	.size consider_folder_entry, . - consider_folder_entry
.endif

// Builds the path of a file named after the calling module.
.ifndef FROM_C_build_module_file_path
	.section .text.build_module_file_path,"ax",@progbits
	.globl build_module_file_path
	.type build_module_file_path,@function
build_module_file_path:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 264
	mov rbx, rdx
	mov r14, rsi
	call find_module_by_address
	test rax, rax
	je .L6fd88
	cmp byte ptr [rax + 48], 0
	je .L6fd9c
.L6fd88:
	xor r15d, r15d
.L6fd8b:
	mov eax, r15d
	add rsp, 264
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L6fd9c:
	mov r8, qword ptr [rax + 8]
	lea rdx, [rip + aSS_1]
	lea rcx, [rip + aCGoodloader]
	xor r15d, r15d
	lea rdi, [rbp - 288]
	mov esi, 260
	xor eax, eax
	call measure_text_length_import
	dec eax
	cmp eax, 258
	ja .L6fd8b
	lea rdi, [rbp - 288]
	mov esi, 46
	call strrchr
	test rax, rax
	je .L6fd88
	mov r15, rax
	mov rdi, r14
	call strlen
	add rax, r15
	lea rcx, [rbp - 28]
	cmp rax, rcx
	jae .L6fd88
	mov rdi, r15
	mov rsi, r14
	call copy_string_bounded_import
	lea rdi, [rbp - 288]
	mov rsi, rbx
	call map_path_to_console_path
	mov r15d, eax
	jmp .L6fd8b
	.size build_module_file_path, . - build_module_file_path
.endif

// Converts a Windows path to the console's path.
.ifndef FROM_C_map_path_to_console_path
	.section .text.map_path_to_console_path,"ax",@progbits
	.globl map_path_to_console_path
	.type map_path_to_console_path,@function
map_path_to_console_path:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 528
	test rdi, rdi
	je .L700e2
	mov rbx, rsi
	mov rdx, rdi
	xor r14d, r14d
	lea r8, [rbp - 544]
	mov edi, 65001
	xor esi, esi
	mov ecx, 4294967295
	mov r9d, 260
	call convert_utf8_to_utf16
	test eax, eax
	jle .L700e5
	lea rdi, [rbp - 544]
	mov edx, 96
	mov rsi, rbx
	call translate_windows_path
	test al, al
	je .L700e2
	cmp byte ptr [rbx], 0
	setne r14b
	jmp .L700e5
.L700e2:
	xor r14d, r14d
.L700e5:
	mov eax, r14d
	add rsp, 528
	pop rbx
	pop r14
	pop rbp
	ret
	.size map_path_to_console_path, . - map_path_to_console_path
.endif

// Builds a path for a name with an extension and checks it.
.ifndef FROM_C_build_named_file_path
	.section .text.build_named_file_path,"ax",@progbits
	.globl build_named_file_path
	.type build_named_file_path,@function
build_named_file_path:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdx
	mov r14, rsi
	mov rsi, rdx
	call map_path_to_console_path
	test al, al
	je .L707b8
	mov rdi, rbx
	call strlen
	mov r15, rax
	mov rdi, r14
	call strlen
	cmp r15, rax
	jbe .L707b8
	add r15, rbx
	sub r15, rax
	mov rdi, r15
	mov rsi, r14
	call strstr
	test eax, eax
	je .L707c3
.L707b8:
	xor eax, eax
.L707ba:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L707c3:
	mov rdi, rbx
	mov esi, 47
	call strrchr
	lea r14, [rax + 1]
	test rax, rax
	cmove r14, rbx
	xor r15d, r15d
	lea r12, [rip + loose_files_pointer_1eb110]
.L707e5:
	mov rbx, qword ptr [r15 + r12]
	mov rdi, rbx
	call strlen
	mov rdi, r14
	mov rsi, rbx
	mov rdx, rax
	call strcasecmp
	test eax, eax
	setne al
	je .L707ba
	lea rcx, [r15 + 8]
	cmp r15, 16
	mov r15, rcx
	jne .L707e5
	jmp .L707ba
	.size build_named_file_path, . - build_named_file_path
.endif

// Unsure: creates a listed file object for every registry entry that has flag 4.
.ifndef FROM_C_open_handles_for_flagged_entries
	.section .text.open_handles_for_flagged_entries,"ax",@progbits
	.globl open_handles_for_flagged_entries
	.type open_handles_for_flagged_entries,@function
open_handles_for_flagged_entries:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	call get_package_file_count
	test eax, eax
	jle .Lbdbb5
	xor ebx, ebx
	lea r15, [rip + destroy_file_object]
.Lbdb5c:
	mov edi, ebx
	call get_package_record
	test byte ptr [rax + 32], 4
	je .Lbdbaa
	call allocate_file_object
	test rax, rax
	je .Lbdbb5
	mov r14, rax
	mov qword ptr [rax + 8], r15
	mov rax, qword ptr [rip + long_3d82b8]
	mov qword ptr [r14 + 184], rax
	mov qword ptr [rip + long_3d82b8], r14
	add r14, 24
	mov edi, ebx
	call get_package_file_name
	mov edx, 95
	mov rdi, r14
	mov rsi, rax
	call strncpy
.Lbdbaa:
	inc ebx
	call get_package_file_count
	cmp ebx, eax
	jl .Lbdb5c
.Lbdbb5:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size open_handles_for_flagged_entries, . - open_handles_for_flagged_entries
.endif

// Returns a size from the package source if it has the entry, else from the normal one.
.ifndef FROM_C_get_package_entry_size
	.section .text.get_package_entry_size,"ax",@progbits
	.globl get_package_entry_size
	.type get_package_entry_size,@function
get_package_entry_size:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rcx
	mov r14, rdx
	mov r15, rsi
	mov r12d, edi
	call is_packed_store_handle
	mov edi, r12d
	mov rsi, r15
	mov rdx, r14
	mov rcx, rbx
	test al, al
	je .Lbe4bb
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp read_store_if_current
.Lbe4bb:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp read_mod_package_file
	.size get_package_entry_size, . - get_package_entry_size
.endif
