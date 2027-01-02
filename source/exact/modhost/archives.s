// The exact code of modhost/archives.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Computes a 64-bit FNV hash of a path, turning backslashes into slashes and merging repeats.
.ifndef FROM_C_hash_file_path
	.section .text.hash_file_path,"ax",@progbits
	.globl hash_file_path
	.type hash_file_path,@function
hash_file_path:
	push rbp
	mov rbp, rsp
	mov dl, 47
	movabs rax, -3750763034362895579
	movabs rcx, 1099511628211
	jmp .Lf92
	.byte 0x0f,0x1f,0x40,0x00
.Lf50:
	lea r8d, [rsi - 65]
	movzx r9d, sil
	or sil, 32
	cmp r8b, 26
	movzx esi, sil
	cmovae esi, r9d
	movzx r8d, dl
	xor dl, 47
	movzx r9d, sil
	mov r10d, esi
	xor r10b, 47
	xor r9, rax
	imul r9, rcx
	or r10b, dl
	cmovne rax, r9
	cmovne r8d, esi
	inc rdi
	mov edx, r8d
.Lf92:
	movzx r8d, byte ptr [rdi]
	mov sil, 47
	cmp r8d, 92
	je .Lf50
	test r8d, r8d
	je .Lfa9
	mov esi, r8d
	jmp .Lf50
.Lfa9:
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size hash_file_path, . - hash_file_path
.endif

// Checks the VHST header of a data block and keeps its table of 24-byte entries.
.ifndef FROM_C_open_packed_file_index
	.section .text.open_packed_file_index,"ax",@progbits
	.globl open_packed_file_index
	.type open_packed_file_index,@function
open_packed_file_index:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + archives_long_1fbca0], 0
	mov dword ptr [rip + archives_int_1fbca8], 0
	xor eax, eax
	test rdi, rdi
	je .L1006
	cmp rsi, 16
	jb .L1006
	cmp dword ptr [rdi], 1262571606
	jne .L1004
	cmp dword ptr [rdi + 4], 1
	jne .L1004
	add rsi, -16
	movabs rcx, -6148914691236517205
	mov rax, rsi
	mul rcx
	mov eax, dword ptr [rdi + 8]
	shr rdx, 4
	cmp rdx, rax
	jae .L1008
.L1004:
	xor eax, eax
.L1006:
	pop rbp
	ret
.L1008:
	add rdi, 16
	mov qword ptr [rip + archives_long_1fbca0], rdi
	mov dword ptr [rip + archives_int_1fbca8], eax
	mov al, 1
	pop rbp
	ret
	nop dword ptr [rax]
	.size open_packed_file_index, . - open_packed_file_index
.endif

// Hashes a path and searches the packed table for it, returning the index or -1.
.ifndef FROM_C_find_packed_file_index
	.section .text.find_packed_file_index,"ax",@progbits
	.globl find_packed_file_index
	.type find_packed_file_index,@function
find_packed_file_index:
	push rbp
	mov rbp, rsp
	xor ecx, ecx
	test rdi, rdi
	je .L10aa
	mov sil, 47
	movabs rdx, -3750763034362895579
	movabs rax, 1099511628211
	jmp .L1093
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1050:
	lea r9d, [r8 - 65]
	movzx r10d, r8b
	or r8b, 32
	cmp r9b, 26
	movzx r8d, r8b
	cmovae r8d, r10d
	movzx r9d, sil
	xor sil, 47
	movzx r10d, r8b
	mov r11d, r8d
	xor r11b, 47
	xor r10, rdx
	imul r10, rax
	or r11b, sil
	cmovne rdx, r10
	cmovne r9d, r8d
	inc rdi
	mov esi, r9d
.L1093:
	movzx r9d, byte ptr [rdi]
	mov r8b, 47
	cmp r9d, 92
	je .L1050
	test r9d, r9d
	je .L10ac
	mov r8d, r9d
	jmp .L1050
.L10aa:
	xor edx, edx
.L10ac:
	mov esi, dword ptr [rip + archives_int_1fbca8]
	test esi, esi
	jle .L10ff
	xor ecx, ecx
	mov rax, qword ptr [rip + archives_long_1fbca0]
	mov edi, esi
	jmp .L10d7
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10d0:
	mov edi, r8d
	cmp ecx, edi
	jge .L10ff
.L10d7:
	lea r9d, [rcx + rdi]
	mov r8d, r9d
	shr r8d, 31
	add r8d, r9d
	sar r8d
	movsxd r9, r8d
	lea r9, [r9 + 2*r9]
	cmp qword ptr [rax + 8*r9], rdx
	jae .L10d0
	inc r8d
	mov ecx, r8d
	cmp ecx, edi
	jl .L10d7
.L10ff:
	mov eax, 4294967295
	cmp ecx, esi
	jge .L1122
	mov rax, qword ptr [rip + archives_long_1fbca0]
	movsxd rsi, ecx
	lea rsi, [rsi + 2*rsi]
	cmp qword ptr [rax + 8*rsi], rdx
	mov eax, 4294967295
	cmove eax, ecx
.L1122:
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size find_packed_file_index, . - find_packed_file_index
.endif

// Returns the 24-byte table entry at an index, or null when out of range.
.ifndef FROM_C_get_packed_file_entry
	.section .text.get_packed_file_entry,"ax",@progbits
	.globl get_packed_file_entry
	.type get_packed_file_entry,@function
get_packed_file_entry:
	push rbp
	mov rbp, rsp
	mov eax, edi
	lea rax, [rax + 2*rax]
	shl rax, 3
	add rax, qword ptr [rip + archives_long_1fbca0]
	xor ecx, ecx
	cmp dword ptr [rip + archives_int_1fbca8], edi
	cmovle rax, rcx
	test edi, edi
	cmovs rax, rcx
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size get_packed_file_entry, . - get_packed_file_entry
.endif

// Returns the address of the table of unpacked file slots.
.ifndef FROM_C_get_unpack_cache_slots
	.section .text.get_unpack_cache_slots,"ax",@progbits
	.globl get_unpack_cache_slots
	.type get_unpack_cache_slots,@function
get_unpack_cache_slots:
	push rbp
	mov rbp, rsp
	lea rax, [rip + archives_block_1fbcb0]
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_unpack_cache_slots, . - get_unpack_cache_slots
.endif

// Unpacks a packed file entry into a free cache slot and returns the slot number.
.ifndef FROM_C_unpack_packed_file
	.section .text.unpack_packed_file,"ax",@progbits
	.globl unpack_packed_file
	.type unpack_packed_file,@function
unpack_packed_file:
	mov eax, 4294967295
	test edi, edi
	js .L12be
	cmp dword ptr [rip + archives_int_1fbca8], edi
	jle .L12be
	cmp qword ptr [rip + archives_long_1fbca0], 0
	je .L12be
	mov ecx, dword ptr [rip + archives_block_1fbcb0]
	test ecx, ecx
	je .L11f9
	mov ecx, dword ptr [rip + archives_block_1fbcc0]
	test ecx, ecx
	je .L1204
	mov ecx, dword ptr [rip + archives_block_1fbcd0]
	test ecx, ecx
	je .L1212
	mov ecx, dword ptr [rip + archives_block_1fbce0]
	test ecx, ecx
	je .L1220
	mov ecx, dword ptr [rip + archives_block_1fbcf0]
	test ecx, ecx
	je .L122e
	mov ecx, dword ptr [rip + archives_block_1fbd00]
	test ecx, ecx
	je .L123c
	mov ecx, dword ptr [rip + archives_block_1fbd10]
	test ecx, ecx
	je .L124a
	mov ecx, dword ptr [rip + archives_block_1fbd20]
	test ecx, ecx
	jne .L12be
	lea rcx, [rip + archives_block_1fbd20]
	mov eax, 7
	jmp .L1256
.L11f9:
	lea rcx, [rip + archives_block_1fbcb0]
	xor eax, eax
	jmp .L1256
.L1204:
	lea rcx, [rip + archives_block_1fbcc0]
	mov eax, 1
	jmp .L1256
.L1212:
	lea rcx, [rip + archives_block_1fbcd0]
	mov eax, 2
	jmp .L1256
.L1220:
	lea rcx, [rip + archives_block_1fbce0]
	mov eax, 3
	jmp .L1256
.L122e:
	lea rcx, [rip + archives_block_1fbcf0]
	mov eax, 4
	jmp .L1256
.L123c:
	lea rcx, [rip + archives_block_1fbd00]
	mov eax, 5
	jmp .L1256
.L124a:
	lea rcx, [rip + archives_block_1fbd10]
	mov eax, 6
.L1256:
	test rsi, rsi
	je .L129d
	mov edx, edi
	mov r8, qword ptr [rip + archives_long_1fbca0]
	lea rdx, [rdx + 2*rdx]
	mov edx, dword ptr [r8 + 8*rdx + 12]
	test edx, edx
	je .L129d
	lea r8d, [rdx - 1]
	xor r9d, r9d
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1280:
	mov byte ptr [rsi + r8], 0
	movzx r10d, byte ptr [rsi + r8]
	mov r11d, r9d
	mov byte ptr [rsi + r11], r10b
	add r9d, 4096
	cmp r9d, edx
	jb .L1280
.L129d:
	push rbp
	mov rbp, rsp
	mov edx, eax
	shl edx, 4
	lea r8, [rip + archives_block_1fbcb0]
	mov dword ptr [rdx + r8 + 4], edi
	mov qword ptr [rdx + r8 + 8], rsi
	mov dword ptr [rcx], 1
	pop rbp
.L12be:
	ret
	nop
	.size unpack_packed_file, . - unpack_packed_file
.endif

// Frees an unpack slot when its state is finished or failed and returns the old state.
.ifndef FROM_C_release_unpack_slot
	.section .text.release_unpack_slot,"ax",@progbits
	.globl release_unpack_slot
	.type release_unpack_slot,@function
release_unpack_slot:
	push rbp
	mov rbp, rsp
	movsxd rcx, edi
	shl rcx, 4
	lea rdx, [rip + archives_block_1fbcb0]
	mov eax, dword ptr [rcx + rdx]
	mov esi, eax
	and esi, -2
	cmp esi, 2
	jne .L12e8
	add rdx, rcx
	mov dword ptr [rdx], 0
.L12e8:
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size release_unpack_slot, . - release_unpack_slot
.endif

// Clears the packed file table and all unpack slots.
.ifndef FROM_C_reset_packed_file_index
	.section .text.reset_packed_file_index,"ax",@progbits
	.globl reset_packed_file_index
	.type reset_packed_file_index,@function
reset_packed_file_index:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + archives_long_1fbca0], 0
	mov dword ptr [rip + archives_int_1fbca8], 0
	xorps xmm0, xmm0
	movaps xmmword ptr [rip + archives_block_1fbcb0], xmm0
	movaps xmmword ptr [rip + archives_block_1fbcc0], xmm0
	movaps xmmword ptr [rip + archives_block_1fbcd0], xmm0
	movaps xmmword ptr [rip + archives_block_1fbce0], xmm0
	movaps xmmword ptr [rip + archives_block_1fbcf0], xmm0
	movaps xmmword ptr [rip + archives_block_1fbd00], xmm0
	movaps xmmword ptr [rip + archives_block_1fbd10], xmm0
	movaps xmmword ptr [rip + archives_block_1fbd20], xmm0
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
	.size reset_packed_file_index, . - reset_packed_file_index
.endif

// Checks the header of the mod package and takes its file records and names.
.ifndef FROM_C_load_mod_package_index
	.section .text.load_mod_package_index,"ax",@progbits
	.globl load_mod_package_index
	.type load_mod_package_index,@function
load_mod_package_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	xor ebx, ebx
	mov qword ptr [rip + archives_long_2a3008], rbx
	mov qword ptr [rip + archives_long_2a3010], rbx
	mov dword ptr [rip + archives_int_2a3018], 0
	test rdi, rdi
	je .L4065b
	cmp rsi, 16
	jb .L4065b
	cmp dword ptr [rdi], 1263748182
	jne .L40659
	cmp dword ptr [rdi + 4], 1
	jne .L40659
	add rsi, -16
	movabs rcx, -3689348814741910323
	mov rax, rsi
	mul rcx
	mov r15d, dword ptr [rdi + 8]
	shr rdx, 5
	cmp rdx, r15
	jb .L40659
	mov edx, dword ptr [rdi + 12]
	lea rax, [8*r15]
	lea rax, [rax + 4*rax]
	sub rsi, rax
	cmp rsi, rdx
	jae .L4066c
.L40659:
	xor ebx, ebx
.L4065b:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L4066c:
	lea r12, [rdi + 16]
	lea rax, [r15 + 4*r15]
	lea r10, [rdi + 8*rax]
	add r10, 16
	test r15d, r15d
	je .L40783
	test edx, edx
	je .L40659
	lea ecx, [rdx - 1]
	xor ebx, ebx
	cmp byte ptr [r10 + rcx], 0
	jne .L4065b
	lea rax, [rdi + 8*rax]
	add rax, 17
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rbp - 56], rdx
.L406a5:
	mov eax, ebx
	lea rax, [rax + 4*rax]
	mov r14d, dword ptr [r12 + 8*rax + 28]
	cmp r14d, edx
	jae .L40659
	mov r13, r10
	add r14, r10
	mov rdi, r14
	call strlen
	cmp rax, 95
	ja .L40659
	test ebx, ebx
	mov r10, r13
	mov r11d, 47
	je .L40774
	lea eax, [rbx - 1]
	lea rax, [rax + 4*rax]
	mov ecx, dword ptr [r12 + 8*rax + 28]
	mov dl, byte ptr [r10 + rcx]
	xor eax, eax
	test dl, dl
	je .L4074b
	add rcx, qword ptr [rbp - 48]
.L406f4:
	lea esi, [rdx - 65]
	mov edi, edx
	or dil, 32
	cmp dl, 92
	movzx r8d, dl
	cmove r8d, r11d
	cmp sil, 26
	movzx edx, dil
	cmovae edx, r8d
	movzx esi, byte ptr [r14]
	lea edi, [rsi - 65]
	mov r8d, esi
	or r8b, 32
	cmp sil, 92
	cmove esi, r11d
	cmp dil, 26
	movzx edi, r8b
	cmovae edi, esi
	cmp dl, dil
	jne .L40748
	inc r14
	mov dl, byte ptr [rcx]
	inc rcx
	test dl, dl
	jne .L406f4
	jmp .L4074b
.L40748:
	movzx eax, dl
.L4074b:
	movzx ecx, byte ptr [r14]
	lea edx, [rcx - 65]
	mov esi, ecx
	or sil, 32
	cmp cl, 92
	cmove ecx, r11d
	cmp dl, 26
	movzx edx, sil
	cmovae edx, ecx
	movzx ecx, dl
	cmp eax, ecx
	jae .L40659
.L40774:
	inc ebx
	cmp ebx, r15d
	mov rdx, qword ptr [rbp - 56]
	jne .L406a5
.L40783:
	mov qword ptr [rip + archives_long_2a3008], r12
	mov qword ptr [rip + archives_long_2a3010], r10
	mov dword ptr [rip + archives_int_2a3018], r15d
	mov bl, 1
	jmp .L4065b
	.size load_mod_package_index, . - load_mod_package_index
.endif

// Binary searches the package records by name and returns the index or -1.
.ifndef FROM_C_find_package_file_index
	.section .text.find_package_file_index,"ax",@progbits
	.globl find_package_file_index
	.type find_package_file_index,@function
find_package_file_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov ecx, dword ptr [rip + archives_int_2a3018]
	mov rdx, qword ptr [rip + archives_long_2a3010]
	mov rsi, qword ptr [rip + archives_long_2a3008]
	lea rax, [rdx + 1]
	mov qword ptr [rbp - 48], rax
	xor r9d, r9d
	mov r10d, 47
.L407d1:
	cmp r9d, ecx
	jge .L408a7
	lea r11d, [r9 + rcx]
	mov eax, r11d
	shr eax, 31
	add eax, r11d
	sar eax
	movsxd r11, eax
	lea r11, [r11 + 4*r11]
	mov r14d, dword ptr [rsi + 8*r11 + 28]
	mov r15b, byte ptr [rdx + r14]
	xor r11d, r11d
	test r15b, r15b
	je .L40863
	add r14, qword ptr [rbp - 48]
	mov rbx, rdi
.L40808:
	lea r12d, [r15 - 65]
	mov r13d, r15d
	or r13b, 32
	cmp r15b, 92
	movzx r8d, r15b
	cmove r8d, r10d
	cmp r12b, 26
	movzx r15d, r13b
	cmovae r15d, r8d
	movzx r8d, byte ptr [rbx]
	lea r12d, [r8 - 65]
	mov r13d, r8d
	or r13b, 32
	cmp r8b, 92
	cmove r8d, r10d
	cmp r12b, 26
	movzx r12d, r13b
	cmovae r12d, r8d
	cmp r15b, r12b
	jne .L40868
	inc rbx
	mov r15b, byte ptr [r14]
	inc r14
	test r15b, r15b
	jne .L40808
	jmp .L4086c
.L40863:
	mov rbx, rdi
	jmp .L4086c
.L40868:
	movzx r11d, r15b
.L4086c:
	movzx r8d, byte ptr [rbx]
	lea ebx, [r8 - 65]
	mov r14d, r8d
	or r14b, 32
	cmp r8b, 92
	cmove r8d, r10d
	cmp bl, 26
	movzx ebx, r14b
	cmovae ebx, r8d
	movzx r8d, bl
	lea ebx, [rax + 1]
	cmp r11d, r8d
	cmovae ecx, eax
	cmovb r9d, ebx
	jne .L407d1
	jmp .L408ac
.L408a7:
	mov eax, 4294967295
.L408ac:
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_package_file_index, . - find_package_file_index
.endif

// Returns the package record at an index or null if out of range.
.ifndef FROM_C_get_package_record
	.section .text.get_package_record,"ax",@progbits
	.globl get_package_record
	.type get_package_record,@function
get_package_record:
	push rbp
	mov rbp, rsp
	mov eax, edi
	lea rax, [rax + 4*rax]
	shl rax, 3
	add rax, qword ptr [rip + archives_long_2a3008]
	xor ecx, ecx
	cmp dword ptr [rip + archives_int_2a3018], edi
	cmovle rax, rcx
	test edi, edi
	cmovs rax, rcx
	pop rbp
	ret
	.size get_package_record, . - get_package_record
.endif

// Returns the name text of a package record.
.ifndef FROM_C_get_package_file_name
	.section .text.get_package_file_name,"ax",@progbits
	.globl get_package_file_name
	.type get_package_file_name,@function
get_package_file_name:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + archives_long_2a3008]
	movsxd rcx, edi
	lea rcx, [rcx + 4*rcx]
	mov eax, dword ptr [rax + 8*rcx + 28]
	add rax, qword ptr [rip + archives_long_2a3010]
	pop rbp
	ret
	.size get_package_file_name, . - get_package_file_name
.endif

// Returns how many files the package has.
.ifndef FROM_C_get_package_file_count
	.section .text.get_package_file_count,"ax",@progbits
	.globl get_package_file_count
	.type get_package_file_count,@function
get_package_file_count:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + archives_int_2a3018]
	pop rbp
	ret
	.size get_package_file_count, . - get_package_file_count
.endif

// Binary searches the package records for the first and last file under a folder.
.ifndef FROM_C_find_package_folder_range
	.section .text.find_package_folder_range,"ax",@progbits
	.globl find_package_folder_range
	.type find_package_folder_range,@function
find_package_folder_range:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 64], rdx
	mov rbx, rsi
	mov r14, rdi
	call strlen
	mov ecx, dword ptr [rip + archives_int_2a3018]
	test ecx, ecx
	jle .L40ac9
	mov qword ptr [rbp - 56], rbx
	mov r13, qword ptr [rip + archives_long_2a3010]
	xor edi, edi
	mov rsi, qword ptr [rip + archives_long_2a3008]
	mov r8d, 47
	mov r9d, ecx
	mov qword ptr [rbp - 48], rsi
.L4095a:
	lea r11d, [r9 + rdi]
	mov r10d, r11d
	shr r10d, 31
	add r10d, r11d
	sar r10d
	mov r11d, 0
	test rax, rax
	je .L409fc
	movsxd r11, r10d
	lea r11, [r11 + 4*r11]
	mov r11d, dword ptr [rsi + 8*r11 + 28]
	mov rsi, r13
	add r11, r13
	xor r12d, r12d
.L4098f:
	movzx ebx, byte ptr [r11 + r12]
	lea r13d, [rbx - 65]
	mov r15d, ebx
	or r15b, 32
	cmp bl, 92
	cmove ebx, r8d
	cmp r13b, 26
	movzx r13d, r15b
	cmovae r13d, ebx
	movzx r15d, byte ptr [r14 + r12]
	lea ebx, [r15 - 65]
	mov edx, r15d
	or dl, 32
	cmp r15b, 92
	cmove r15d, r8d
	cmp bl, 26
	movzx ebx, dl
	cmovae ebx, r15d
	cmp r13b, bl
	jne .L409eb
	inc r12
	cmp rax, r12
	jne .L4098f
	movzx r11d, byte ptr [r11 + rax]
	add r11d, -47
	jmp .L409f5
.L409eb:
	movzx r11d, r13b
	movzx edx, bl
	sub r11d, edx
.L409f5:
	mov r13, rsi
	mov rsi, qword ptr [rbp - 48]
.L409fc:
	test r11d, r11d
	cmovns r9d, r10d
	lea edx, [r10 + 1]
	cmovs edi, edx
	cmp edi, r9d
	jl .L4095a
	mov rdx, qword ptr [rbp - 56]
	mov dword ptr [rdx], edi
	xor edi, edi
	mov r8d, 47
.L40a21:
	lea edx, [rcx + rdi]
	mov r9d, edx
	shr r9d, 31
	add r9d, edx
	sar r9d
	mov r10d, 0
	test rax, rax
	je .L40ab1
	movsxd rdx, r9d
	lea rdx, [rdx + 4*rdx]
	mov r10d, dword ptr [rsi + 8*rdx + 28]
	add r10, r13
	xor r11d, r11d
.L40a4e:
	movzx edx, byte ptr [r10 + r11]
	lea ebx, [rdx - 65]
	mov r15d, edx
	or r15b, 32
	cmp dl, 92
	cmove edx, r8d
	cmp bl, 26
	movzx r15d, r15b
	cmovae r15d, edx
	movzx edx, byte ptr [r14 + r11]
	lea ebx, [rdx - 65]
	mov r12d, edx
	or r12b, 32
	cmp dl, 92
	cmove edx, r8d
	cmp bl, 26
	movzx ebx, r12b
	cmovae ebx, edx
	cmp r15b, bl
	jne .L40aa7
	inc r11
	cmp rax, r11
	jne .L40a4e
	movzx r10d, byte ptr [r10 + rax]
	add r10d, -47
	jmp .L40ab1
.L40aa7:
	movzx r10d, r15b
	movzx edx, bl
	sub r10d, edx
.L40ab1:
	test r10d, r10d
	cmovg ecx, r9d
	lea edx, [r9 + 1]
	cmovle edi, edx
	cmp edi, ecx
	jl .L40a21
	jmp .L40ad1
.L40ac9:
	mov dword ptr [rbx], 0
	xor edi, edi
.L40ad1:
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax], edi
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_package_folder_range, . - find_package_folder_range
.endif

// Returns the address of a static buffer used by the package.
.ifndef FROM_C_get_package_load_buffer
	.section .text.get_package_load_buffer,"ax",@progbits
	.globl get_package_load_buffer
	.type get_package_load_buffer,@function
get_package_load_buffer:
	push rbp
	mov rbp, rsp
	lea rax, [rip + archives_data_2a3020]
	pop rbp
	ret
	.size get_package_load_buffer, . - get_package_load_buffer
.endif

// Stores the function used to read package data.
.ifndef FROM_C_set_package_read_callback
	.section .text.set_package_read_callback,"ax",@progbits
	.globl set_package_read_callback
	.type set_package_read_callback,@function
set_package_read_callback:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + archives_pointer_1e98b0], rdi
	pop rbp
	ret
	.size set_package_read_callback, . - set_package_read_callback
.endif

// Reads a range of a packaged mod file from disk, checking it and logging disk failures.
.ifndef FROM_C_read_mod_package_file
	.section .text.read_mod_package_file,"ax",@progbits
	.globl read_mod_package_file
	.type read_mod_package_file,@function
read_mod_package_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov qword ptr [rbp - 136], rdx
	mov qword ptr [rbp - 80], rsi
	mov qword ptr [rbp - 56], -1
	test edi, edi
	js .L40f07
	cmp dword ptr [rip + archives_int_2a3018], edi
	jle .L40f07
	mov rax, qword ptr [rip + archives_long_2a3008]
	test rax, rax
	je .L40f07
	mov dword ptr [rbp - 68], edi
	mov edx, edi
	lea rdx, [rdx + 4*rdx]
	mov rax, qword ptr [rax + 8*rdx]
	sub rax, qword ptr [rbp - 80]
	jbe .L40efb
	cmp rax, rcx
	cmovb rcx, rax
	mov qword ptr [rbp - 64], rcx
	xor r15d, r15d
	lea r14, [rip + archives_data_2a3020]
.L40b77:
	cmp r15, qword ptr [rbp - 64]
	jae .L40eff
	xor ebx, ebx
	mov qword ptr [rbp - 88], r15
.L40b87:
	test rbx, rbx
	je .L40bc8
	mov cl, 1
	mov rax, r14
	xor edx, edx
.L40b93:
	lea rsi, [rip + archives_data_2a30a0]
	cmp byte ptr [rdx + rsi], 0
	jne .L40ba7
	mov esi, dword ptr [rax]
	cmp esi, 1
	jne .L40bbf
.L40ba7:
	cmp rdx, 3
	lea rsi, [rdx + 1]
	setb cl
	add rax, 32
	mov rdx, rsi
	cmp rsi, 4
	jne .L40b93
.L40bbf:
	test cl, 1
	je .L40d43
.L40bc8:
	mov dword ptr [rbp - 120], 0
	rdtsc
	shl rdx, 32
	or rdx, rax
	mov qword ptr [rbp - 112], rdx
	mov byte ptr [rbp - 104], 0
.L40be0:
	cmp byte ptr [rip + archives_byte_2a30d0], 1
	jne .L40c20
	mov rax, r14
	xor ecx, ecx
.L40bee:
	mov dl, 1
	lea rsi, [rip + archives_data_2a30a0]
	cmp byte ptr [rcx + rsi], 0
	jne .L40c0e
	mov edx, dword ptr [rax]
	cmp edx, 1
	je .L40d43
	mov dl, byte ptr [rip + archives_byte_2a30d0]
.L40c0e:
	cmp rcx, 2
	ja .L40c20
	inc rcx
	add rax, 32
	test dl, 1
	jne .L40bee
.L40c20:
	xor r12d, r12d
	xor r13d, r13d
.L40c26:
	lea rax, [rip + archives_data_2a30a0]
	cmp byte ptr [r13 + rax], 0
	jne .L40c3e
	mov eax, dword ptr [r14 + 4*r12]
	cmp eax, 1
	jne .L40c5d
.L40c3e:
	inc r13
	add r12, 8
	cmp r13, 4
	jne .L40c26
	lea rdi, [rbp - 120]
	call wait_for_loader_answer
	test al, al
	jne .L40be0
	jmp .L40d43
.L40c5d:
	mov qword ptr [rbp - 48], rbx
	lea rbx, [rip + archives_data_2a30b0]
	cmp qword ptr [r12 + rbx], 0
	jne .L40ca8
	mov edi, 147456
	call malloc
	test rax, rax
	je .L40ed6
	add rax, 16383
	and rax, -16384
	lea rbx, [rip + archives_data_2a30b0]
	mov qword ptr [r12 + rbx], rax
	mov edx, 131072
	mov rdi, rax
	xor esi, esi
	call memset
.L40ca8:
	lea rax, [rip + archives_data_2a30a0]
	mov byte ptr [r13 + rax], 1
	mov rdx, qword ptr [rbp - 64]
	mov rax, rdx
	sub rax, r15
	mov ecx, 131072
	cmp rax, rcx
	cmovae rax, rcx
	mov rcx, qword ptr [rbp - 80]
	lea rcx, [r15 + rcx]
	mov esi, dword ptr [rbp - 68]
	mov dword ptr [r14 + 4*r12 + 4], esi
	mov qword ptr [r14 + 4*r12 + 8], rcx
	mov dword ptr [r14 + 4*r12 + 24], eax
	mov dword ptr [r14 + 4*r12 + 28], 0
	mov rcx, qword ptr [r12 + rbx]
	mov qword ptr [r14 + 4*r12 + 16], rcx
	mov dword ptr [r14 + 4*r12], 1
	mov rsi, qword ptr [rbp - 48]
	lea rdi, [rsi + 1]
	mov rcx, rsi
	shl rcx, 4
	mov dword ptr [rbp + rcx - 208], r13d
	mov dword ptr [rbp + rcx - 204], eax
	mov qword ptr [rbp + rcx - 200], r15
	add r15, rax
	cmp r15, rdx
	jae .L40ece
	cmp rsi, 3
	mov rbx, rdi
	mov rax, rdi
	jb .L40b87
	jmp .L40d46
.L40d43:
	mov rax, rbx
.L40d46:
	test eax, eax
	je .L40f07
	setne cl
	mov qword ptr [rbp - 128], rax
	mov edx, eax
	mov sil, 1
	xor r13d, r13d
	mov qword ptr [rbp - 96], rdx
.L40d61:
	mov r15, r13
	shl r15, 4
	movsxd rbx, dword ptr [rbp + r15 - 208]
	test sil, 1
	jne .L40d86
	lea rax, [rip + archives_data_2a30a0]
	mov byte ptr [rbx + rax], 0
	jmp .L40ea1
.L40d86:
	mov dword ptr [rbp - 48], esi
	mov dword ptr [rbp - 72], ecx
	mov rcx, r14
	lea r14, [r15 + rbp]
	add r14, -208
	mov dword ptr [rbp - 120], 0
	rdtsc
	shl rdx, 32
	or rdx, rax
	mov qword ptr [rbp - 112], rdx
	mov byte ptr [rbp - 104], 0
	mov r12, rbx
	shl r12, 5
	add r12, rcx
.L40dbc:
	mov eax, dword ptr [r12]
	cmp eax, 1
	jne .L40e10
	lea rdi, [rbp - 120]
	call wait_for_loader_answer
	test al, al
	jne .L40dbc
	mov byte ptr [rip + archives_byte_2a30d0], 1
	lea rax, [rip + archives_data_2a30a0]
	mov byte ptr [rbx + rax], 0
	cmp byte ptr [rip + archives_byte_2a30d2], 0
	jne .L40df9
	lea rdi, [rip + aDiskTheLoaderD]
	call write_log_line_39870
.L40df9:
	mov byte ptr [rip + archives_byte_2a30d2], 1
	xor ecx, ecx
	xor esi, esi
	lea r14, [rip + archives_data_2a3020]
	jmp .L40e9d
.L40e10:
	mov byte ptr [rip + archives_byte_2a30d0], 0
	movsxd r12, dword ptr [r14]
	shl r12, 5
	lea rcx, [rip + archives_data_2a3020]
	mov eax, dword ptr [r12 + rcx]
	cmp eax, 2
	jne .L40e6d
	mov ebx, dword ptr [r12 + rcx + 28]
	mov r14d, dword ptr [r14]
	cmp ebx, dword ptr [rbp + r15 - 204]
	jne .L40e70
	movsxd rax, r14d
	mov rdi, qword ptr [rbp + r15 - 200]
	add rdi, qword ptr [rbp - 136]
	lea rcx, [rip + archives_data_2a30b0]
	mov rsi, qword ptr [rcx + 8*rax]
	mov rdx, rbx
	call memcpy_import
	add qword ptr [rbp - 88], rbx
	mov al, 1
	jmp .L40e72
.L40e6d:
	mov r14d, dword ptr [r14]
.L40e70:
	xor eax, eax
.L40e72:
	mov esi, dword ptr [rbp - 48]
	lea rdx, [rip + archives_data_2a3020]
	add r12, rdx
	mov dword ptr [r12], 0
	movsxd rcx, r14d
	mov r14, rdx
	lea rdx, [rip + archives_data_2a30a0]
	mov byte ptr [rcx + rdx], 0
	mov ecx, dword ptr [rbp - 72]
	and cl, al
.L40e9d:
	mov rdx, qword ptr [rbp - 96]
.L40ea1:
	inc r13
	cmp r13, rdx
	jne .L40d61
	cmp dword ptr [rbp - 128], 0
	je .L40ebf
	and sil, 1
	je .L40ebf
	mov eax, ecx
	and al, 1
	je .L40f1d
.L40ebf:
	test cl, 1
	mov r15, qword ptr [rbp - 88]
	jne .L40b77
	jmp .L40f07
.L40ece:
	mov rax, rdi
	jmp .L40d46
.L40ed6:
	cmp byte ptr [rip + archives_byte_2a30d1], 0
	jne .L40eeb
	lea rdi, [rip + aDiskNoMemoryTo]
	call write_log_line_39870
.L40eeb:
	mov byte ptr [rip + archives_byte_2a30d1], 1
	mov rax, qword ptr [rbp - 48]
	jmp .L40d46
.L40efb:
	xor eax, eax
	jmp .L40f03
.L40eff:
	mov rax, qword ptr [rbp - 64]
.L40f03:
	mov qword ptr [rbp - 56], rax
.L40f07:
	mov rax, qword ptr [rbp - 56]
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L40f1d:
	cmp byte ptr [rip + archives_byte_2a30d3], 0
	jne .L40f32
	lea rdi, [rip + aDiskAFileOfThe]
	call write_log_line_39870
.L40f32:
	mov byte ptr [rip + archives_byte_2a30d3], 1
	jmp .L40f07
	.size read_mod_package_file, . - read_mod_package_file
.endif

// Waits for a disk read answer and tells whether to keep waiting within a time limit.
.ifndef FROM_C_wait_for_loader_answer
	.section .text.wait_for_loader_answer,"ax",@progbits
	.globl wait_for_loader_answer
	.type wait_for_loader_answer,@function
wait_for_loader_answer:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	cmp byte ptr [rdi + 16], 0
	jne .L40f78
	call qword ptr [rip + archives_pointer_1e98b0]
	test al, al
	jne .L40f72
	mov byte ptr [rbx + 16], 1
	rdtsc
	shl rdx, 32
	or rdx, rax
	mov qword ptr [rbx + 8], rdx
.L40f72:
	cmp byte ptr [rbx + 16], 0
	je .L40fa5
.L40f78:
	mov eax, 1000
.L40f7d:
	pause
	dec eax
	jne .L40f7d
	rdtsc
	shl rdx, 32
	or rdx, rax
	sub rdx, qword ptr [rbx + 8]
	shr rdx, 9
	cmp rdx, 9765625
	setb al
.L40f9e:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L40fa5:
	mov eax, dword ptr [rbx]
	lea ecx, [rax + 1]
	mov dword ptr [rbx], ecx
	cmp eax, 299
	setl al
	jmp .L40f9e
	.size wait_for_loader_answer, . - wait_for_loader_answer
.endif

// Returns a new running handle number.
.ifndef FROM_C_open_refused_rpf_handle
	.section .text.open_refused_rpf_handle,"ax",@progbits
	.globl open_refused_rpf_handle
	.type open_refused_rpf_handle,@function
open_refused_rpf_handle:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + archives_int_366474]
	inc eax
	mov dword ptr [rip + archives_int_366474], eax
	pop rbp
	ret
	.size open_refused_rpf_handle, . - open_refused_rpf_handle
.endif

// Returns a fixed failure code depending on the handle.
.ifndef FROM_C_get_rpf_handle_state
	.section .text.get_rpf_handle_state,"ax",@progbits
	.globl get_rpf_handle_state
	.type get_rpf_handle_state,@function
get_rpf_handle_state:
	push rbp
	mov rbp, rsp
	mov eax, 4294967294
	test edi, edi
	jle .L6bbd5
	mov ecx, dword ptr [rip + archives_int_366474]
	cmp ecx, edi
	jl .L6bbd5
	add ecx, 4294967040
	xor eax, eax
	cmp ecx, edi
	setl al
	or eax, -2
.L6bbd5:
	pop rbp
	ret
	.size get_rpf_handle_state, . - get_rpf_handle_state
.endif

// Copies the reason why archive mods cannot be installed.
.ifndef FROM_C_get_rpf_handle_error
	.section .text.get_rpf_handle_error,"ax",@progbits
	.globl get_rpf_handle_error
	.type get_rpf_handle_error,@function
get_rpf_handle_error:
	push rbp
	mov rbp, rsp
	test edi, edi
	jle .L6bbff
	mov eax, dword ptr [rip + archives_int_366474]
	cmp eax, edi
	jl .L6bbff
	add eax, 4294967040
	cmp eax, edi
	jge .L6bbff
	lea rdi, [rip + aRpfModsCanTBeI]
	pop rbp
	jmp copy_text_to_buffer
.L6bbff:
	mov eax, 4294967295
	pop rbp
	ret
	.size get_rpf_handle_error, . - get_rpf_handle_error
.endif

// Copies the refusal text for archive mods.
.ifndef FROM_C_get_rpf_refusal_text
	.section .text.get_rpf_refusal_text,"ax",@progbits
	.globl get_rpf_refusal_text
	.type get_rpf_refusal_text,@function
get_rpf_refusal_text:
	push rbp
	mov rbp, rsp
	mov edx, esi
	mov rsi, rdi
	lea rdi, [rip + aRpfModsCanTBeI]
	pop rbp
	jmp copy_text_to_buffer
	.size get_rpf_refusal_text, . - get_rpf_refusal_text
.endif

// Builds the path of a UI archive and opens it.
.ifndef FROM_C_open_ui_archive_file
	.section .text.open_ui_archive_file,"ax",@progbits
	.globl open_ui_archive_file
	.type open_ui_archive_file,@function
open_ui_archive_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov qword ptr [rbp - 136], rcx
	mov r12, rdx
	mov r14, rsi
	mov rbx, rdi
	lea rsi, [rip + aPlatformDataUi]
	lea r13, [rbp - 104]
	mov rdi, r13
	call string_assign_from_cstring
	mov rdi, r13
	mov rsi, r14
	call string_append_cstring
	movups xmm0, xmmword ptr [rax]
	lea r14, [rbp - 128]
	movaps xmmword ptr [r14], xmm0
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [r14 + 16], rcx
	xor r15d, r15d
	mov qword ptr [rax + 16], r15
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	lea rsi, [rip + aRpf]
	mov rdi, r14
	call string_append_cstring
	movups xmm0, xmmword ptr [rax]
	movaps xmmword ptr [rbp - 80], xmm0
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rax + 16], r15
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	test byte ptr [r14], 1
	je .L6c661
	mov rdi, qword ptr [rbp - 112]
	call operator_delete
.L6c661:
	test byte ptr [rbp - 104], 1
	je .L6c670
	mov rdi, qword ptr [rbp - 88]
	call operator_delete
.L6c670:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 128], xmm0
	mov qword ptr [rbp - 112], 0
	lea r14, [rbp - 79]
	test byte ptr [r14 - 1], 1
	mov rdi, r14
	je .L6c691
	mov rdi, qword ptr [rbp - 64]
.L6c691:
	lea rsi, [rbp - 128]
	lea rdx, [rbp - 144]
	call create_game_object_instance
	test al, al
	je .L6c713
	mov rcx, qword ptr [rbp - 144]
	lea rax, [rip + pause_loader_periodically]
	mov qword ptr [rsp], rax
	lea rsi, [rip + read_from_opened_archive]
	lea r15, [rbp - 128]
	mov rdi, r13
	mov rdx, r15
	mov r8, r12
	mov r9, qword ptr [rbp - 136]
	call read_game_movie
	mov rdi, r15
	call destroy_object_instance
	movzx eax, byte ptr [r13]
	mov ecx, eax
	shr ecx
	test al, 1
	mov rdx, qword ptr [r13 + 8]
	cmovne rcx, rdx
	test rcx, rcx
	je .L6c77c
	movzx r15d, byte ptr [rbp - 80]
	test r15b, 1
	je .L6c798
	mov r15, qword ptr [rbp - 72]
	jmp .L6c79b
.L6c713:
	movzx r15d, byte ptr [rbp - 80]
	test r15b, 1
	je .L6c724
	mov r15, qword ptr [rbp - 72]
	jmp .L6c727
.L6c724:
	shr r15d
.L6c727:
	lea rsi, [r15 + 17]
	lea rdx, [rbp - 104]
	mov rdi, rbx
	call string_resize_or_reserve
	test byte ptr [rbx], 1
	je .L6c742
	mov r12, qword ptr [rbx + 16]
	jmp .L6c746
.L6c742:
	lea r12, [rbx + 1]
.L6c746:
	test r15, r15
	je .L6c763
	test byte ptr [rbp - 80], 1
	je .L6c755
	mov r14, qword ptr [rbp - 64]
.L6c755:
	mov rdi, r12
	mov rsi, r14
	mov rdx, r15
	call memmove
.L6c763:
	movups xmm0, xmmword ptr [rip + archives_block_162174]
	movups xmmword ptr [r12 + r15], xmm0
	mov word ptr [r12 + r15 + 16], 100
	jmp .L6c869
.L6c77c:
	test al, 1
	jne .L6c84e
	mov rax, qword ptr [rbp - 88]
	mov qword ptr [rbx + 16], rax
	movups xmm0, xmmword ptr [rbp - 104]
	movups xmmword ptr [rbx], xmm0
	jmp .L6c85a
.L6c798:
	shr r15d
.L6c79b:
	lea rsi, [r15 + 2]
	lea r12, [rbp - 168]
	lea rdx, [rbp - 41]
	mov rdi, r12
	call string_resize_or_reserve
	test byte ptr [r12], 1
	je .L6c7c2
	mov r12, qword ptr [rbp - 152]
	jmp .L6c7c9
.L6c7c2:
	lea r12, [rbp - 167]
.L6c7c9:
	test r15, r15
	je .L6c7e6
	test byte ptr [rbp - 80], 1
	je .L6c7d8
	mov r14, qword ptr [rbp - 64]
.L6c7d8:
	mov rdi, r12
	mov rsi, r14
	mov rdx, r15
	call memmove
.L6c7e6:
	mov word ptr [r12 + r15], 8250
	mov byte ptr [r12 + r15 + 2], 0
	lea rax, [rbp - 103]
	movzx ecx, byte ptr [rax - 1]
	mov edx, ecx
	shr edx
	test cl, 1
	mov rsi, qword ptr [rax + 15]
	cmove rsi, rax
	cmovne rdx, qword ptr [rax + 7]
	lea r14, [rbp - 168]
	mov rdi, r14
	call inside_370bc
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbx + 16], rcx
	movups xmm0, xmmword ptr [rax]
	movups xmmword ptr [rbx], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
	test byte ptr [r14], 1
	je .L6c85a
	mov rdi, qword ptr [rbp - 152]
	call operator_delete
	jmp .L6c85a
.L6c84e:
	mov rsi, qword ptr [rbp - 88]
	mov rdi, rbx
	call basic_string_init
.L6c85a:
	test byte ptr [rbp - 104], 1
	je .L6c869
	mov rdi, qword ptr [rbp - 88]
	call operator_delete
.L6c869:
	test byte ptr [rbp - 80], 1
	je .L6c878
	mov rdi, qword ptr [rbp - 64]
	call operator_delete
.L6c878:
	mov rax, rbx
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size open_ui_archive_file, . - open_ui_archive_file
.endif

// Forwards a read request to the file reader.
.ifndef FROM_C_read_from_opened_archive
	.section .text.read_from_opened_archive,"ax",@progbits
	.globl read_from_opened_archive
	.type read_from_opened_archive,@function
read_from_opened_archive:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp call_object_method_entry
	.size read_from_opened_archive, . - read_from_opened_archive
.endif
