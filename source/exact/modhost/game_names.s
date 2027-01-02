// The exact code of modhost/game_names.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Stores the functions used to look up texts.
.ifndef FROM_C_set_model_name_source
	.section .text.set_model_name_source,"ax",@progbits
	.globl set_model_name_source
	.type set_model_name_source,@function
set_model_name_source:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi + 16]
	mov qword ptr [rip + long_20fbc0], rax
	movups xmm0, xmmword ptr [rdi]
	movups xmmword ptr [rip + block_20fbb0], xmm0
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size set_model_name_source, . - set_model_name_source
.endif

// Stores the 32-byte table of functions for reading game data.
.ifndef FROM_C_set_game_type_reader_functions
	.section .text.set_game_type_reader_functions,"ax",@progbits
	.globl set_game_type_reader_functions
	.type set_game_type_reader_functions,@function
set_game_type_reader_functions:
	push rbp
	mov rbp, rsp
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmmword ptr [rip + game_names_block_226ce0], xmm1
	movups xmmword ptr [rip + game_names_block_226cd0], xmm0
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size set_game_type_reader_functions, . - set_game_type_reader_functions
.endif

// Unsure: finds an entry of a table by small index and number and decodes it.
.ifndef FROM_C_read_game_table_entry
	.section .text.read_game_table_entry,"ax",@progbits
	.globl read_game_table_entry
	.type read_game_table_entry,@function
read_game_table_entry:
	xorps xmm0, xmm0
	movups xmmword ptr [rcx + 32], xmm0
	movups xmmword ptr [rcx + 16], xmm0
	movups xmmword ptr [rcx], xmm0
	mov dword ptr [rcx + 48], 0
	xor eax, eax
	cmp edi, 254
	ja .L26f71
	mov r8, qword ptr [rip + game_names_data_226cd8]
	test r8, r8
	je .L26f71
	mov eax, edi
	shl rax, 3
	add r8, rax
	je .L26f6f
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov r12d, esi
	mov r15, rdx
	mov r14, rcx
	lea rdi, [rbp - 56]
	mov edx, 8
	mov rsi, r8
	call memcpy_import
	mov rbx, qword ptr [rbp - 56]
	lea rax, [rbx - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L26f6b
	lea rdi, [rbp - 56]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov rsi, qword ptr [rbp - 56]
	add rsi, -21
	lea rdi, [rbp - 56]
	mov edx, 1
	call memcpy_import
	movzx eax, byte ptr [rbp - 56]
	and eax, 1
	lea ecx, [rax + 3]
	mov dword ptr [rbp - 56], ecx
	mov dword ptr [rbp - 52], 0
	test eax, eax
	mov eax, r12d
	cmove r15, rax
	mov qword ptr [rbp - 48], r15
	lea rdi, [rbp - 40]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov rsi, qword ptr [rbp - 40]
	add rsi, 24
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	lea rsi, [rbp - 56]
	mov rdi, rbx
	call qword ptr [rbp - 40]
	and eax, 4194303
	cmp eax, 4194303
	jne .L26f72
.L26f6b:
	xor eax, eax
	jmp .L26fa0
.L26f6f:
	xor eax, eax
.L26f71:
	ret
.L26f72:
	mov dword ptr [r14 + 48], eax
	add rbx, 8
	lea rdi, [rbp - 40]
	mov edx, 4
	mov rsi, rbx
	mov ebx, eax
	call memcpy_import
	add ebx, dword ptr [rbp - 40]
	and ebx, 268435455
	mov edi, ebx
	mov rsi, r14
	call decode_game_data_reference
.L26fa0:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	nop dword ptr [rax]
	.size read_game_table_entry, . - read_game_table_entry
.endif

// Reads a reference from game memory and fills a record with its target.
.ifndef FROM_C_decode_game_data_reference
	.section .text.decode_game_data_reference,"ax",@progbits
	.globl decode_game_data_reference
	.type decode_game_data_reference,@function
decode_game_data_reference:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov rbx, rsi
	mov rsi, qword ptr [rip + game_names_block_226ce0]
	test rsi, rsi
	je .L26ffd
	mov r14d, edi
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 40]
	movabs rcx, -140737488355328
	lea rdx, [rax + rcx]
	or rcx, 65536
	cmp rdx, rcx
	jae .L2700e
.L26ffd:
	xor ecx, ecx
.L26fff:
	mov eax, ecx
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L2700e:
	mov ecx, r14d
	lea rsi, [rax + 4*rcx]
	lea rdi, [rbp - 40]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 40]
	mov dword ptr [rbx], eax
	cmp eax, 65535
	ja .L27042
	mov rcx, qword ptr [rip + game_names_data_226ce8]
	test rcx, rcx
	je .L27042
	mov edi, r14d
	call rcx
	mov dword ptr [rbx], eax
.L27042:
	xor ecx, ecx
	cmp eax, 65536
	jb .L26fff
	movzx edx, ax
	cmp edx, 65535
	je .L26fff
	shr eax, 16
	mov edi, eax
	call resolve_game_table_pointer
	mov qword ptr [rbx + 16], rax
	test rax, rax
	je .L26ffd
	lea rdi, [rbp - 40]
	mov edx, 8
	mov rsi, rax
	call memcpy_import
	mov rax, qword ptr [rbp - 40]
	mov qword ptr [rbx + 40], rax
	mov r14, qword ptr [rbx + 16]
	mov r15d, dword ptr [rbx]
	lea rdi, [rbp - 40]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov esi, 728
	add rsi, qword ptr [rbp - 40]
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov rdi, r14
	mov esi, r15d
	call qword ptr [rbp - 40]
	mov dword ptr [rbx + 4], eax
	mov r14, qword ptr [rbx + 16]
	mov r15d, dword ptr [rbx]
	lea rdi, [rbp - 40]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov esi, 784
	add rsi, qword ptr [rbp - 40]
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov rdi, r14
	mov esi, r15d
	call qword ptr [rbp - 40]
	mov qword ptr [rbx + 8], rax
	mov r14, qword ptr [rbx + 16]
	mov r15d, dword ptr [rbx]
	lea r12, [rbx + 32]
	lea rdi, [rbp - 40]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov esi, 800
	add rsi, qword ptr [rbp - 40]
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov rdi, r14
	mov esi, r15d
	mov rdx, r12
	call qword ptr [rbp - 40]
	mov qword ptr [rbx + 24], rax
	mov cl, 1
	jmp .L26fff
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size decode_game_data_reference, . - decode_game_data_reference
.endif

// Unsure: returns a count for a table index after checking the pointers.
.ifndef FROM_C_get_game_table_count
	.section .text.get_game_table_count,"ax",@progbits
	.globl get_game_table_count
	.type get_game_table_count,@function
get_game_table_count:
	xor eax, eax
	cmp edi, 254
	ja .L2727c
	mov rsi, qword ptr [rip + game_names_data_226cd8]
	test rsi, rsi
	je .L2727c
	mov ecx, edi
	shl rcx, 3
	add rsi, rcx
	je .L2727c
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	xor eax, eax
	mov rsi, qword ptr [rbp - 48]
	lea rcx, [rsi - 65536]
	shr rcx, 16
	cmp rcx, 2147483646
	ja .L2726e
	movabs r14, 140737488289792
	add rsi, 8
	lea rbx, [rbp - 48]
	mov edx, 4
	mov rdi, rbx
	call memcpy_import
	mov r15d, dword ptr [rbp - 48]
	mov ecx, 268435455
	xor r12d, r12d
	jmp .L2720d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L271f0:
	cmp eax, r13d
	mov ecx, r13d
	cmovb ecx, eax
	cmp eax, r15d
	cmovbe ecx, r13d
	add r12, 8
	cmp r12, 2040
	je .L2725e
.L2720d:
	mov r13d, ecx
	mov rsi, qword ptr [rip + game_names_data_226cd8]
	mov eax, 0
	test rsi, rsi
	je .L271f0
	add rsi, r12
	je .L271f0
	mov edx, 8
	mov rdi, rbx
	call memcpy_import
	mov rsi, qword ptr [rbp - 48]
	lea rcx, [rsi - 65536]
	mov eax, 0
	cmp rcx, r14
	jae .L271f0
	add rsi, 8
	mov edx, 4
	mov rdi, rbx
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	jmp .L271f0
.L2725e:
	mov edx, ecx
	sub edx, r15d
	xor eax, eax
	cmp ecx, 268435455
	cmovne eax, edx
.L2726e:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L2727c:
	ret
	nop dword ptr [rax]
	.size get_game_table_count, . - get_game_table_count
.endif

// Reads the entry at an offset inside a table with a given index.
.ifndef FROM_C_read_game_table_offset_entry
	.section .text.read_game_table_offset_entry,"ax",@progbits
	.globl read_game_table_offset_entry
	.type read_game_table_offset_entry,@function
read_game_table_offset_entry:
	xorps xmm0, xmm0
	movups xmmword ptr [rdx + 32], xmm0
	movups xmmword ptr [rdx + 16], xmm0
	movups xmmword ptr [rdx], xmm0
	mov dword ptr [rdx + 48], esi
	xor eax, eax
	cmp edi, 254
	ja .L2730f
	mov rcx, qword ptr [rip + game_names_data_226cd8]
	test rcx, rcx
	je .L2730f
	mov eax, edi
	shl rax, 3
	add rcx, rax
	je .L2730d
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov r14d, esi
	mov rbx, rdx
	lea rdi, [rbp - 32]
	mov edx, 8
	mov rsi, rcx
	call memcpy_import
	mov rsi, qword ptr [rbp - 32]
	lea rax, [rsi - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L27310
	add rsi, 8
	lea rdi, [rbp - 20]
	mov edx, 4
	call memcpy_import
	mov edi, r14d
	add edi, dword ptr [rbp - 20]
	mov rsi, rbx
	call decode_game_data_reference
	jmp .L27312
.L2730d:
	xor eax, eax
.L2730f:
	ret
.L27310:
	xor eax, eax
.L27312:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size read_game_table_offset_entry, . - read_game_table_offset_entry
.endif

// Unsure: calls a stored reader twice on a record and returns the first value.
.ifndef FROM_C_read_game_record_field
	.section .text.read_game_record_field,"ax",@progbits
	.globl read_game_record_field
	.type read_game_record_field,@function
read_game_record_field:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, qword ptr [rdi + 16]
	test rbx, rbx
	je .L273ac
	mov r14d, dword ptr [rdi]
	lea rax, [rbp - 32]
	mov edx, 8
	mov r15, rdi
	mov rdi, rax
	mov rsi, rbx
	call memcpy_import
	mov esi, 680
	add rsi, qword ptr [rbp - 32]
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov rdi, rbx
	mov esi, r14d
	call qword ptr [rbp - 32]
	mov ebx, eax
	mov r14, qword ptr [r15 + 16]
	mov r15d, dword ptr [r15]
	lea rdi, [rbp - 32]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov esi, 688
	add rsi, qword ptr [rbp - 32]
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov rdi, r14
	mov esi, r15d
	call qword ptr [rbp - 32]
	mov rdx, rax
	jmp .L273b0
.L273ac:
	xor ebx, ebx
	xor edx, edx
.L273b0:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	nop dword ptr [rax]
	.size read_game_record_field, . - read_game_record_field
.endif

// Checks the record's table and method and calls it with an offset.
.ifndef FROM_C_call_game_record_method
	.section .text.call_game_record_method,"ax",@progbits
	.globl call_game_record_method
	.type call_game_record_method,@function
call_game_record_method:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r15, -1
	cmp ecx, 65536
	ja .L27478
	mov r12, rdi
	cmp qword ptr [rdi + 16], 0
	je .L27478
	mov r13, rsi
	mov r14, rdx
	mov ebx, ecx
	movzx edi, word ptr [r12 + 2]
	call resolve_game_table_pointer
	cmp rax, qword ptr [r12 + 16]
	jne .L27478
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, rax
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	cmp rax, qword ptr [r12 + 40]
	jne .L27478
	mov r15, qword ptr [r12 + 16]
	mov rax, qword ptr [r12 + 24]
	mov qword ptr [rbp - 56], rax
	add r13, qword ptr [r12 + 32]
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r15
	call memcpy_import
	mov rsi, qword ptr [rbp - 48]
	add rsi, 104
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rdi, r15
	mov rsi, qword ptr [rbp - 56]
	mov rdx, r13
	mov rcx, r14
	mov r8d, ebx
	call qword ptr [rbp - 48]
	mov r15, rax
.L27478:
	mov rax, r15
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size call_game_record_method, . - call_game_record_method
.endif

// Returns a checked pointer for a table entry below the count.
.ifndef FROM_C_resolve_game_table_pointer
	.section .text.resolve_game_table_pointer,"ax",@progbits
	.globl resolve_game_table_pointer
	.type resolve_game_table_pointer,@function
resolve_game_table_pointer:
	mov rsi, qword ptr [rip + game_names_block_226cd0]
	test rsi, rsi
	je .L275a8
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov ebx, edi
	movabs r12, -140737488355328
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 40]
	lea rax, [r14 + r12]
	lea rcx, [r12 + 65536]
	cmp rax, rcx
	jb .L275a4
	lea rdi, [rbp - 40]
	mov edx, 2
	mov rsi, r14
	call memcpy_import
	movzx eax, word ptr [rbp - 40]
	cmp eax, ebx
	jbe .L275a4
	movabs r15, 140737488289792
	xor eax, eax
	cmp ebx, 1000
	setae al
	shl eax, 4
	lea rsi, [rax + r14]
	add rsi, 16
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 40]
	lea rcx, [rax + r12]
	add r12, 65536
	cmp rcx, r12
	jb .L275ab
	lea ecx, [rbx - 1000]
	cmp ebx, 1000
	cmovb ecx, ebx
	lea rsi, [rax + 8*rcx]
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov rbx, qword ptr [rbp - 40]
	lea rax, [rbx - 65536]
	cmp rax, r15
	jae .L275ab
	lea rdi, [rbp - 40]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov rsi, qword ptr [rbp - 40]
	add rsi, 120
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov rdi, rbx
	call qword ptr [rbp - 40]
	mov rcx, rax
	jmp .L275ad
.L275a4:
	xor eax, eax
	jmp .L275bd
.L275a8:
	xor eax, eax
	ret
.L275ab:
	xor ecx, ecx
.L275ad:
	lea rdx, [rcx - 65536]
	xor eax, eax
	cmp rdx, r15
	cmovb rax, rcx
.L275bd:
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
	.size resolve_game_table_pointer, . - resolve_game_table_pointer
.endif

// Stores the 40-byte table of functions for names.
.ifndef FROM_C_set_string_store_functions
	.section .text.set_string_store_functions,"ax",@progbits
	.globl set_string_store_functions
	.type set_string_store_functions,@function
set_string_store_functions:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi + 32]
	mov qword ptr [rip + game_names_long_22ed40], rax
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmmword ptr [rip + game_names_block_22ed30], xmm1
	movups xmmword ptr [rip + game_names_block_22ed20], xmm0
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_string_store_functions, . - set_string_store_functions
.endif

// Calls the stored reader and writes one byte of its result.
.ifndef FROM_C_read_game_name_flag
	.section .text.read_game_name_flag,"ax",@progbits
	.globl read_game_name_flag
	.type read_game_name_flag,@function
read_game_name_flag:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, qword ptr [rip + game_names_block_22ed20]
	test rbx, rbx
	je .L36ac2
	mov r14, rdi
	lea rdi, [rbp - 17]
	mov edx, 1
	mov rsi, rbx
	call memcpy_import
	movzx eax, byte ptr [rbp - 17]
	mov byte ptr [r14], al
.L36ac2:
	test rbx, rbx
	setne al
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size read_game_name_flag, . - read_game_name_flag
.endif

// Reads a pointer and two counts of a game array and checks them.
.ifndef FROM_C_read_game_array_header
	.section .text.read_game_array_header,"ax",@progbits
	.globl read_game_array_header
	.type read_game_array_header,@function
read_game_array_header:
	mov rsi, qword ptr [rip + game_names_data_22ed28]
	test rsi, rsi
	je .L36b83
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rbx, rdi
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 40]
	mov rsi, qword ptr [rip + game_names_data_22ed28]
	add rsi, 8
	lea rdi, [rbp - 26]
	mov edx, 2
	call memcpy_import
	movzx r15d, word ptr [rbp - 26]
	mov rsi, qword ptr [rip + game_names_data_22ed28]
	add rsi, 10
	lea rdi, [rbp - 28]
	mov edx, 2
	call memcpy_import
	lea rax, [r14 - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L36b86
	movzx ecx, word ptr [rbp - 28]
	xor eax, eax
	cmp r15w, cx
	ja .L36b88
	movzx edx, cx
	cmp edx, 4096
	ja .L36b88
	mov qword ptr [rbx], r14
	mov word ptr [rbx + 8], r15w
	mov word ptr [rbx + 10], cx
	mov al, 1
	jmp .L36b88
.L36b83:
	xor eax, eax
	ret
.L36b86:
	xor eax, eax
.L36b88:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size read_game_array_header, . - read_game_array_header
.endif

// Reads and checks the header fields of a game list.
.ifndef FROM_C_read_game_pool_header
	.section .text.read_game_pool_header,"ax",@progbits
	.globl read_game_pool_header
	.type read_game_pool_header,@function
read_game_pool_header:
	mov rsi, qword ptr [rip + game_names_block_22ed30]
	test rsi, rsi
	je .L36cba
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, rdi
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rbx - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L36ca9
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
	lea rsi, [rbx + 8]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov r13d, dword ptr [rbp - 48]
	lea rsi, [rbx + 12]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rbp - 52], eax
	lea rsi, [rbx + 32]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r15, qword ptr [rbp - 48]
	add rbx, 40
	lea rdi, [rbp - 48]
	mov edx, 4
	mov rsi, rbx
	call memcpy_import
	movabs rdx, 140737488289792
	lea rax, [r12 - 65536]
	cmp rax, rdx
	jae .L36ca9
	lea ecx, [r13 - 1]
	xor eax, eax
	cmp ecx, 65535
	ja .L36cab
	lea rcx, [r15 - 65536]
	cmp rcx, rdx
	jae .L36cab
	mov eax, dword ptr [rbp - 48]
	mov qword ptr [r14], r12
	mov dword ptr [r14 + 8], r13d
	mov ecx, dword ptr [rbp - 52]
	mov dword ptr [r14 + 12], ecx
	mov qword ptr [r14 + 16], r15
	mov dword ptr [r14 + 24], eax
	mov al, 1
	jmp .L36cab
.L36ca9:
	xor eax, eax
.L36cab:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L36cba:
	xor eax, eax
	ret
	nop dword ptr [rax]
	.size read_game_pool_header, . - read_game_pool_header
.endif

// Returns a stored count when the source is set.
.ifndef FROM_C_get_game_name_count
	.section .text.get_game_name_count,"ax",@progbits
	.globl get_game_name_count
	.type get_game_name_count,@function
get_game_name_count:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + game_names_data_22ed38]
	xor ecx, ecx
	mov edx, 0
	test rax, rax
	je .L36cdd
	mov edx, dword ptr [rip + game_names_long_22ed40]
.L36cdd:
	mov dword ptr [rdi], edx
	test edx, edx
	cmove rax, rcx
	pop rbp
	ret
	int3
	.size get_game_name_count, . - get_game_name_count
.endif

// Returns zero.
.ifndef FROM_C_return_zero_third
	.section .text.return_zero_third,"ax",@progbits
	.globl return_zero_third
	.type return_zero_third,@function
return_zero_third:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_third, . - return_zero_third
.endif

// Frees the strings of a static table.
.ifndef FROM_C_destroy_static_name_strings
	.section .text.destroy_static_name_strings,"ax",@progbits
	.globl destroy_static_name_strings
	.type destroy_static_name_strings,@function
destroy_static_name_strings:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, 256
	lea r14, [rip + data_366580]
.L6dd1f:
	test byte ptr [rbx + r14 - 32], 1
	je .L6dd31
	mov rdi, qword ptr [rbx + r14 - 16]
	call operator_delete
.L6dd31:
	add rbx, -32
	jne .L6dd1f
	pop rbx
	pop r14
	pop rbp
	ret
	lea rax, [rip + list_addon_catalog_entries]
	jmp inside_434d7
	lea rax, [rip + inside_6f067]
	jmp inside_434d7
	.size destroy_static_name_strings, . - destroy_static_name_strings
.endif

// Gathers addon vehicles and persons into a list text.
.ifndef FROM_C_list_addon_catalog_entries
	.section .text.list_addon_catalog_entries,"ax",@progbits
	.globl list_addon_catalog_entries
	.type list_addon_catalog_entries,@function
list_addon_catalog_entries:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	mov ebx, 4294967295
	test rdi, rdi
	je .L6ddfa
	mov r12d, edx
	mov r15, rsi
	mov r14, rdi
	lea rsi, [rip + aAddonVehicle]
	call strcmp
	test eax, eax
	mov qword ptr [rbp - 96], r15
	mov dword ptr [rbp - 84], r12d
	je .L6ddb9
	lea rsi, [rip + aAddonPed]
	mov rdi, r14
	call strcmp
	xor ecx, ecx
	test eax, eax
	sete r15b
	mov eax, 6
	cmovne rax, rcx
	jmp .L6ddc1
.L6ddb9:
	mov r15b, 1
	mov eax, 6
.L6ddc1:
	add r14, rax
	lea r13, [rip + pointer_1eafc0]
	xor r12d, r12d
.L6ddce:
	mov rsi, qword ptr [r13]
	mov rdi, r14
	call strcmp
	test eax, eax
	je .L6ddf2
	lea rdx, [r12 + 1]
	add r13, 8
	cmp r12, 7
	mov r12, rdx
	jb .L6ddce
	jmp .L6ddf5
.L6ddf2:
	mov rdx, r12
.L6ddf5:
	cmp edx, 8
	jne .L6de0e
.L6ddfa:
	mov eax, ebx
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L6de0e:
	mov eax, edx
	shl rax, 5
	lea rcx, [rip + data_366580]
	lea rsi, [rcx + rax]
	test r15b, r15b
	je .L6de4c
	lea eax, [rdx - 3]
	cmp eax, -2
	mov rdi, qword ptr [rbp - 96]
	jb .L6de5f
	mov qword ptr [rbp - 104], rdx
	lea rsi, [rip + text_15d2fa]
	lea rdi, [rbp - 160]
	call string_assign_from_cstring
	jmp .L6deda
.L6de4c:
	cmp byte ptr [rax + rcx + 25], 0
	mov rdi, qword ptr [rbp - 96]
	je .L6de84
	lea eax, [rdx - 3]
	cmp eax, -3
	ja .L6de9e
.L6de5f:
	movzx eax, byte ptr [rsi]
	test al, 1
	je .L6de6c
	mov rbx, qword ptr [rsi + 8]
	jmp .L6de70
.L6de6c:
	mov ebx, eax
	shr ebx
.L6de70:
	test rdi, rdi
	je .L6ddfa
	cmp ebx, dword ptr [rbp - 84]
	jge .L6ddfa
	test al, 1
	je .L6deb0
	mov rsi, qword ptr [rsi + 16]
	jmp .L6deb3
.L6de84:
	cmp byte ptr [rax + rcx + 26], 0
	je .L6e2c8
	add rax, rcx
	add rax, 26
	mov byte ptr [rax], 0
	jmp .L6ddfa
.L6de9e:
	movzx ecx, byte ptr [rsi]
	test cl, 1
	mov qword ptr [rbp - 104], rdx
	je .L6dec3
	mov rcx, qword ptr [rsi + 8]
	jmp .L6dec5
.L6deb0:
	inc rsi
.L6deb3:
	movsxd rdx, ebx
	inc rdx
	call memcpy_import
	jmp .L6ddfa
.L6dec3:
	shr ecx
.L6dec5:
	dec rcx
	lea rdi, [rbp - 160]
	lea r8, [rbp - 80]
	xor edx, edx
	call basic_string_init_substring
.L6deda:
	cmp dword ptr [rbp - 104], 1
	movabs rax, -3307853288217469544
	movabs rcx, 2967452300916777494
	cmove rcx, rax
	mov qword ptr [rbp - 168], rcx
	lea rax, [rbp - 128]
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	mov qword ptr [rax - 8], rax
	xor r12d, r12d
	lea rsi, [rbp - 216]
	xor edi, edi
.L6df17:
	call get_loose_file_info
	test al, al
	je .L6e121
	mov rbx, qword ptr [rbp - 216]
	mov rdi, rbx
	mov esi, 47
	call strrchr
	lea r14, [rax + 1]
	test rax, rax
	cmove r14, rbx
	mov rdi, r14
	lea rsi, [rip + text_15b13b]
	call count_leading_delimiter_chars
	lea rdi, [rbp - 80]
	mov rsi, r14
	mov rdx, rax
	call string_init_with_length
	cmp byte ptr [rbp - 199], 0
	je .L6e100
	test byte ptr [rbp - 80], 1
	lea rdi, [rbp - 79]
	je .L6df7c
	mov rdi, qword ptr [rbp - 64]
.L6df7c:
	call hash_picture_name
	mov qword ptr [rbp - 192], rax
	mov qword ptr [rbp - 184], 0
	mov rdi, qword ptr [rbp - 168]
	lea rsi, [rbp - 192]
	mov edx, 1
	call call_game_native
	cmp byte ptr [rax], 0
	je .L6e100
	cmp dword ptr [rbp - 104], 1
	jne .L6dfc1
	call get_first_picture_name_table
	jmp .L6dfc6
.L6dfc1:
	call get_second_picture_name_table
.L6dfc6:
	mov r13, rax
	cmp byte ptr [rax], 0
	movzx eax, byte ptr [rbp - 80]
	mov qword ptr [rbp - 112], rax
	je .L6e02c
	mov r14, qword ptr [rbp - 112]
	test r14b, 1
	je .L6dfea
	mov r14, qword ptr [rbp - 72]
	mov rbx, qword ptr [rbp - 64]
	jmp .L6dff1
.L6dfea:
	shr r14d
	lea rbx, [rbp - 79]
.L6dff1:
	mov rdi, r13
	mov esi, 10
	call strchr
	mov r15, rax
	sub rax, r13
	cmp rax, r14
	jne .L6e01f
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r14
	call strcasecmp
	test eax, eax
	je .L6e100
.L6e01f:
	mov r13, r15
	inc r13
	cmp byte ptr [r15 + 1], 0
	jne .L6dff1
.L6e02c:
	mov rax, qword ptr [rbp - 128]
	lea r14, [rbp - 128]
	mov r15, r14
	test rax, rax
	je .L6e095
	lea r13, [rbp - 79]
	test byte ptr [rbp - 112], 1
	je .L6e04a
	mov r13, qword ptr [rbp - 64]
.L6e04a:
	mov r14, rax
	test byte ptr [rax + 32], 1
	je .L6e059
	mov rbx, qword ptr [r14 + 48]
	jmp .L6e05d
.L6e059:
	lea rbx, [r14 + 33]
.L6e05d:
	mov rdi, r13
	mov rsi, rbx
	call strstr
	test eax, eax
	jns .L6e079
	mov rax, qword ptr [r14]
	mov r15, r14
	test rax, rax
	jne .L6e04a
	jmp .L6e095
.L6e079:
	mov rdi, rbx
	mov rsi, r13
	call strstr
	test eax, eax
	jns .L6e100
	mov rax, qword ptr [r14 + 8]
	test rax, rax
	jne .L6e04a
	lea r15, [r14 + 8]
.L6e095:
	mov edi, 56
	call operator_new
	mov rbx, rax
	lea rdi, [rax + 32]
	test byte ptr [rbp - 112], 1
	jne .L6e0bd
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rdi + 16], rax
	movups xmm0, xmmword ptr [rbp - 80]
	movups xmmword ptr [rdi], xmm0
	jmp .L6e0ca
.L6e0bd:
	mov rdx, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 64]
	call basic_string_init
.L6e0ca:
	xorps xmm0, xmm0
	movups xmmword ptr [rbx], xmm0
	mov qword ptr [rbx + 16], r14
	mov qword ptr [r15], rbx
	mov rax, qword ptr [rbp - 136]
	mov rax, qword ptr [rax]
	test rax, rax
	je .L6e0f0
	mov qword ptr [rbp - 136], rax
	mov rbx, qword ptr [r15]
.L6e0f0:
	mov rdi, qword ptr [rbp - 128]
	mov rsi, rbx
	call tree_rebalance_after_insert_checked
	inc qword ptr [rbp - 120]
.L6e100:
	test byte ptr [rbp - 80], 1
	je .L6e10f
	mov rdi, qword ptr [rbp - 64]
	call operator_delete
.L6e10f:
	inc r12d
	mov edi, r12d
	lea rsi, [rbp - 216]
	jmp .L6df17
.L6e121:
	mov rbx, qword ptr [rbp - 136]
	lea rax, [rbp - 128]
	cmp rbx, rax
	je .L6e1e4
	lea r12, [rip + a016llx]
	lea r14, [rbp - 192]
	lea r13, [rbp - 80]
.L6e147:
	lea r15, [rbx + 33]
	test byte ptr [rbx + 32], 1
	mov rdi, r15
	je .L6e158
	mov rdi, qword ptr [rbx + 48]
.L6e158:
	call hash_picture_name
	mov esi, 20
	mov rdi, r14
	mov rdx, r12
	mov rcx, rax
	xor eax, eax
	call measure_text_length_import
	mov rax, qword ptr [rbp - 104]
	mov dword ptr [rbp - 80], eax
	mov qword ptr [rbp - 72], r14
	test byte ptr [rbx + 32], 1
	je .L6e187
	mov r15, qword ptr [rbx + 48]
.L6e187:
	mov qword ptr [rbp - 64], r15
	mov dword ptr [rbp - 56], 0
	mov byte ptr [rbp - 52], 0
	mov qword ptr [rbp - 48], 0
	lea rdi, [rbp - 160]
	mov rsi, r13
	mov edx, 1
	call append_catalog_item_json
	mov rcx, qword ptr [rbx + 8]
	test rcx, rcx
	je .L6e1c8
.L6e1bb:
	mov rax, rcx
	mov rcx, qword ptr [rcx]
	test rcx, rcx
	jne .L6e1bb
	jmp .L6e1d4
.L6e1c8:
	mov rax, qword ptr [rbx + 16]
	cmp qword ptr [rax], rbx
	mov rbx, rax
	jne .L6e1c8
.L6e1d4:
	mov rbx, rax
	lea rcx, [rbp - 128]
	cmp rax, rcx
	jne .L6e147
.L6e1e4:
	mov rdi, qword ptr [rbp - 128]
	call destroy_name_tree
	movzx ebx, byte ptr [rbp - 160]
	test bl, 1
	je .L6e202
	mov rbx, qword ptr [rbp - 152]
	jmp .L6e204
.L6e202:
	shr ebx
.L6e204:
	mov r12, qword ptr [rbp - 96]
	lea r14, [rbp - 79]
	lea rsi, [rbx + 1]
	lea r15, [rbp - 80]
	lea rdx, [rbp - 136]
	mov rdi, r15
	call string_resize_or_reserve
	test byte ptr [r15], 1
	mov r15, r14
	je .L6e230
	mov r15, qword ptr [rbp - 64]
.L6e230:
	test rbx, rbx
	je .L6e259
	test byte ptr [rbp - 160], 1
	je .L6e247
	mov rsi, qword ptr [rbp - 144]
	jmp .L6e24e
.L6e247:
	lea rsi, [rbp - 159]
.L6e24e:
	mov rdi, r15
	mov rdx, rbx
	call memmove
.L6e259:
	mov word ptr [r15 + rbx], 93
	movzx r15d, byte ptr [rbp - 80]
	test r15b, 1
	je .L6e271
	mov rbx, qword ptr [rbp - 72]
	jmp .L6e276
.L6e271:
	mov ebx, r15d
	shr ebx
.L6e276:
	test r12, r12
	je .L6e29b
	cmp ebx, dword ptr [rbp - 84]
	jge .L6e29b
	test r15b, 1
	je .L6e28a
	mov r14, qword ptr [rbp - 64]
.L6e28a:
	movsxd rdx, ebx
	inc rdx
	mov rdi, r12
	mov rsi, r14
	call memcpy_import
.L6e29b:
	test r15b, 1
	je .L6e2aa
	mov rdi, qword ptr [rbp - 64]
	call operator_delete
.L6e2aa:
	test byte ptr [rbp - 160], 1
	je .L6ddfa
	mov rdi, qword ptr [rbp - 144]
	call operator_delete
	jmp .L6ddfa
.L6e2c8:
	mov byte ptr [rax + rcx + 24], 1
	xor ebx, ebx
	cmp byte ptr [rip + game_names_byte_366698], 0
	jne .L6ddfa
	test byte ptr [rip + block_366680], 1
	jne .L6e2f0
	mov word ptr [rip + block_366680], 0
	jmp .L6e305
.L6e2f0:
	mov rax, qword ptr [rip + long_366690]
	mov byte ptr [rax], 0
	mov qword ptr [rip + data_366688], 0
.L6e305:
	lea rdi, [rip + build_game_catalog_list]
	xor ebx, ebx
	xor esi, esi
	call forward_two_argument_call
	mov byte ptr [rip + game_names_byte_366698], al
	jmp .L6ddfa
	.size list_addon_catalog_entries, . - list_addon_catalog_entries
.endif

// Builds the list of clothing, cosmetics or weapons for catalogGet.
.ifndef FROM_C_build_game_catalog_list
	.section .text.build_game_catalog_list,"ax",@progbits
	.globl build_game_catalog_list
	.type build_game_catalog_list,@function
build_game_catalog_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	call get_game_tick_time
	mov dword ptr [rbp - 188], eax
	lea r12, [rbp - 71]
	lea r14, [rip + data_366580]
	lea r15, [rip + game_names_data_1a0230]
	xor ecx, ecx
	xor r13d, r13d
.L6e356:
	mov rax, rcx
	shl rax, 5
	cmp byte ptr [rax + r14 + 24], 0
	je .L6e713
	cmp byte ptr [rax + r14 + 25], 0
	jne .L6e713
	mov qword ptr [rbp - 184], rax
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 80], 0
	mov qword ptr [rbp - 48], rcx
	call get_game_tick_time
	mov ebx, eax
	lea rdi, [rbp - 96]
	lea rsi, [rip + text_15d2fa]
	call string_assign_cstring
	mov rcx, qword ptr [rbp - 48]
	lea eax, [rcx - 1]
	cmp eax, 1
	mov dword ptr [rbp - 192], ebx
	ja .L6e3cc
	cmp rcx, 1
	jne .L6e563
	call get_first_picture_name_table
	jmp .L6e568
.L6e3cc:
	lea eax, [rcx - 5]
	cmp eax, 1
	ja .L6e749
	mov qword ptr [rbp - 200], r13
	xor edi, edi
	xor esi, esi
	call list_part_catalogue_records
	mov esi, eax
	lea r12, [rbp - 72]
	mov rdi, r12
	call create_string_vector
	mov rdi, qword ptr [rbp - 72]
	mov r14, qword ptr [rbp - 64]
	sub r14, rdi
	sar r14, 3
	movabs rax, -6148914691236517205
	imul r14, rax
	mov esi, r14d
	call list_part_catalogue_records
	mov eax, eax
	cmp r14, rax
	cmovae r14, rax
	mov rdi, r12
	mov rsi, r14
	call resize_string_vector
	mov r13, qword ptr [rbp - 72]
	mov r8, qword ptr [rbp - 64]
	cmp r13, r8
	je .L6e519
	mov rdi, qword ptr [rbp - 48]
.L6e444:
	mov eax, dword ptr [r13 + 4]
	xor ecx, ecx
.L6e44a:
	mov edx, dword ptr [rcx + r15]
	cmp edx, eax
	je .L6e45f
	lea rsi, [rcx + 4]
	cmp rcx, 16
	mov rcx, rsi
	jne .L6e44a
.L6e45f:
	cmp edx, eax
	sete al
	cmp rdi, 6
	setne cl
	cmp cl, al
	je .L6e508
	mov ecx, dword ptr [r13]
	mov esi, 12
	lea rdi, [rbp - 176]
	lea r14, [rip + a08x]
	mov rdx, r14
	xor eax, eax
	mov r12, r8
	call measure_text_length_import
	mov ecx, dword ptr [r13 + 4]
	mov esi, 12
	lea rbx, [rbp - 212]
	mov rdi, rbx
	mov rdx, r14
	xor eax, eax
	call measure_text_length_import
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rbp - 144], eax
	lea rax, [rbp - 176]
	mov qword ptr [rbp - 136], rax
	lea rax, [rip + data_15b0c2]
	mov qword ptr [rbp - 128], rax
	mov rdi, r13
	call read_valid_pointer_field
	mov dword ptr [rbp - 120], eax
	mov byte ptr [rbp - 116], 1
	mov qword ptr [rbp - 112], rbx
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 144]
	xor edx, edx
	call append_catalog_item_json
	call pause_loader_periodically
	mov r8, r12
	mov rdi, qword ptr [rbp - 48]
.L6e508:
	add r13, 24
	cmp r13, r8
	jne .L6e444
	mov r13, qword ptr [rbp - 72]
.L6e519:
	movzx r12d, byte ptr [rbp - 96]
	mov r14, qword ptr [rbp - 88]
	test r13, r13
	je .L6e533
	mov qword ptr [rbp - 64], r13
	mov rdi, r13
	call operator_delete
.L6e533:
	mov eax, r12d
	shr eax
	test r12b, 1
	cmove r14, rax
	lea rdi, [rbp - 96]
	lea rsi, [rip + text_162ac5]
	call string_append_cstring
	cmp r14, 1
	lea r12, [rbp - 71]
	ja .L6e65f
	jmp .L6e902
.L6e563:
	call get_second_picture_name_table
.L6e568:
	mov r14, rax
	mov rbx, r12
	cmp byte ptr [rax], 0
	lea r12, [rip + a016llx]
	je .L6e64f
.L6e57e:
	mov rdi, r14
	mov esi, 10
	call strchr
	mov r13, rax
	mov rcx, rax
	sub rcx, r14
	lea rdi, [rbp - 72]
	mov rsi, r14
	mov rdx, rax
	call construct_string_from_range
	test byte ptr [rbp - 72], 1
	mov rdi, rbx
	je .L6e5b0
	mov rdi, qword ptr [rbp - 56]
.L6e5b0:
	call hash_picture_name
	xor r14d, r14d
	mov esi, 20
	lea rdi, [rbp - 176]
	mov rdx, r12
	mov rcx, rax
	xor eax, eax
	call measure_text_length_import
	test byte ptr [rbp - 72], 1
	mov rdi, rbx
	je .L6e5de
	mov rdi, qword ptr [rbp - 56]
.L6e5de:
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [rbp - 144], ecx
	lea rax, [rbp - 176]
	mov qword ptr [rbp - 136], rax
	mov qword ptr [rbp - 128], rdi
	cmp rcx, 1
	jne .L6e608
	call hash_name_if_present
	mov r14d, eax
.L6e608:
	mov dword ptr [rbp - 120], r14d
	mov byte ptr [rbp - 116], 0
	mov qword ptr [rbp - 112], 0
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 144]
	xor edx, edx
	call append_catalog_item_json
	call pause_loader_periodically
	test byte ptr [rbp - 72], 1
	je .L6e63e
	mov rdi, qword ptr [rbp - 56]
	call operator_delete
.L6e63e:
	mov r14, r13
	inc r14
	cmp byte ptr [r13 + 1], 0
	jne .L6e57e
.L6e64f:
	lea rdi, [rbp - 96]
	lea rsi, [rip + text_162ac5]
	call string_append_cstring
.L6e65f:
	lea r14, [rip + data_366580]
	mov rax, qword ptr [rbp - 184]
	lea r13, [r14 + rax]
	test byte ptr [r13], 1
	je .L6e688
	mov rdi, qword ptr [r13 + 16]
	call operator_delete
	mov rax, qword ptr [rbp - 184]
.L6e688:
	add rax, r14
	add rax, 25
	mov rcx, qword ptr [rbp - 80]
	mov qword ptr [r13 + 16], rcx
	movaps xmm0, xmmword ptr [rbp - 96]
	movups xmmword ptr [r13], xmm0
	mov word ptr [rbp - 96], 0
	mov byte ptr [rax], 1
	lea rax, [rip + pointer_1eafc0]
	mov rcx, qword ptr [rbp - 48]
	mov r14, qword ptr [rax + 8*rcx]
	mov r12, qword ptr [r13 + 8]
	shr r12, 10
	test byte ptr [r13], 1
	mov eax, 0
	cmove r12d, eax
	call get_game_tick_time
	sub eax, dword ptr [rbp - 192]
	lea rdi, [rip + aPicturesCatalo]
	mov rsi, r14
	mov edx, r12d
	mov ecx, eax
	xor eax, eax
	call write_log_line_cc1cc
	mov r14b, 1
.L6e6f2:
	lea r12, [rbp - 71]
.L6e6f6:
	test byte ptr [rbp - 96], 1
	je .L6e705
	mov rdi, qword ptr [rbp - 80]
	call operator_delete
.L6e705:
	mov r13d, r14d
	lea r14, [rip + data_366580]
	mov rcx, qword ptr [rbp - 48]
.L6e713:
	inc rcx
	cmp rcx, 8
	jne .L6e356
	test r13b, 1
	je .L6ea5b
	mov edi, 500
	call sleep_or_keep_waiting
	xor ecx, ecx
	mov r13d, 0
	test al, al
	jne .L6e356
	jmp .L6ea5b
.L6e749:
	cmp rcx, 7
	jne .L6e7ed
	lea rdi, [rbp - 176]
	call get_picture_list_with_count
	cmp dword ptr [rbp - 176], 0
	lea rbx, [rbp - 72]
	lea r13, [rip + a08x]
	jle .L6e64f
	mov r14, rax
	xor r12d, r12d
.L6e77d:
	mov ecx, dword ptr [r14 + 4*r12]
	mov esi, 12
	mov rdi, rbx
	mov rdx, r13
	xor eax, eax
	call measure_text_length_import
	mov dword ptr [rbp - 144], 7
	mov qword ptr [rbp - 136], rbx
	lea rax, [rip + data_15b0c2]
	mov qword ptr [rbp - 128], rax
	mov eax, dword ptr [r14 + 4*r12]
	mov dword ptr [rbp - 120], eax
	mov byte ptr [rbp - 116], 1
	mov qword ptr [rbp - 112], 0
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 144]
	xor edx, edx
	call append_catalog_item_json
	call pause_loader_periodically
	inc r12
	movsxd rax, dword ptr [rbp - 176]
	cmp r12, rax
	jl .L6e77d
	jmp .L6e64f
.L6e7ed:
	mov qword ptr [rbp - 200], r13
	call get_player_count_value
	test eax, eax
	je .L6e8d4
	xor r13d, r13d
.L6e804:
	mov edi, r13d
	call get_indexed_game_entry
	mov r14, rax
	mov rbx, qword ptr [rbp - 48]
	test rbx, rbx
	je .L6e841
	lea rdi, [rip + aClothing]
	call hash_name_if_present
	mov r12d, eax
	lea rdi, [rip + aCosmetic]
	call hash_name_if_present
	cmp rbx, 3
	cmove eax, r12d
	lea rbx, [rbp - 71]
	jmp .L6e850
.L6e841:
	lea rdi, [rip + aWeapon]
	call hash_name_if_present
	mov rbx, r12
.L6e850:
	mov rcx, r14
	shr rcx, 32
	cmp eax, ecx
	jne .L6e8c0
	test r14d, r14d
	je .L6e8c0
	mov esi, 12
	lea r12, [rbp - 72]
	mov rdi, r12
	lea rdx, [rip + a08x]
	mov ecx, r14d
	xor eax, eax
	call measure_text_length_import
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rbp - 144], eax
	mov qword ptr [rbp - 136], r12
	lea rax, [rip + data_15b0c2]
	mov qword ptr [rbp - 128], rax
	mov dword ptr [rbp - 120], r14d
	mov byte ptr [rbp - 116], 1
	mov qword ptr [rbp - 112], 0
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 144]
	xor edx, edx
	call append_catalog_item_json
	call pause_loader_periodically
.L6e8c0:
	mov r12, rbx
	inc r13d
	call get_player_count_value
	cmp r13d, eax
	jb .L6e804
.L6e8d4:
	movzx r14d, byte ptr [rbp - 96]
	test r14b, 1
	je .L6e8e5
	mov r14, qword ptr [rbp - 88]
	jmp .L6e8e8
.L6e8e5:
	shr r14d
.L6e8e8:
	lea rdi, [rbp - 96]
	lea rsi, [rip + text_162ac5]
	call string_append_cstring
	cmp r14, 2
	jae .L6e65f
.L6e902:
	call get_game_tick_time
	sub eax, dword ptr [rbp - 188]
	mov r14b, 1
	cmp eax, 60001
	lea r13, [rbp - 144]
	jb .L6e6f6
	lea rax, [rip + data_366580]
	mov rcx, qword ptr [rbp - 184]
	add rax, rcx
	add rax, 24
	mov byte ptr [rax], 0
	mov byte ptr [rax + 2], 1
	lea r14, [rbp - 72]
	mov rdi, r14
	lea rsi, [rip + aTheGameHasNoLi]
	call string_assign_from_cstring
	lea rax, [rip + pointer_1eafc0]
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rax + 8*rcx]
	mov rdi, r14
	call string_append_cstring
	movups xmm0, xmmword ptr [rax]
	movaps xmmword ptr [rbp - 144], xmm0
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbp - 128], rcx
	xor ebx, ebx
	mov qword ptr [rax + 16], rbx
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	mov rdi, r13
	lea rsi, [rip + aSNow]
	call string_append_cstring
	mov r14b, byte ptr [rax]
	mov r12b, byte ptr [rax + 1]
	mov rcx, qword ptr [rax + 8]
	mov qword ptr [rbp - 170], rcx
	mov rcx, qword ptr [rax + 2]
	mov qword ptr [rbp - 176], rcx
	mov r13, qword ptr [rax + 16]
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], rbx
	test byte ptr [rip + block_366680], 1
	je .L6e9d5
	mov rdi, qword ptr [rip + long_366690]
	call operator_delete
.L6e9d5:
	mov byte ptr [rip + block_366680], r14b
	mov byte ptr [rip + data_366681], r12b
	mov rax, qword ptr [rbp - 176]
	mov rcx, qword ptr [rbp - 170]
	mov qword ptr [rip + game_names_data_366682], rax
	mov qword ptr [rip + data_366688], rcx
	mov qword ptr [rip + long_366690], r13
	test byte ptr [rbp - 144], 1
	je .L6ea18
	mov rdi, qword ptr [rbp - 128]
	call operator_delete
.L6ea18:
	test byte ptr [rbp - 72], 1
	je .L6ea27
	mov rdi, qword ptr [rbp - 56]
	call operator_delete
.L6ea27:
	test byte ptr [rip + block_366680], 1
	lea rsi, [rip + data_366681]
	mov rbx, qword ptr [rbp - 200]
	je .L6ea45
	mov rsi, qword ptr [rip + long_366690]
.L6ea45:
	lea rdi, [rip + aPicturesCatalo_0]
	xor eax, eax
	call write_log_line_cc1cc
	mov r14d, ebx
	jmp .L6e6f2
.L6ea5b:
	mov byte ptr [rip + game_names_byte_366698], 0
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size build_game_catalog_list, . - build_game_catalog_list
.endif

// Copies the game's text for a label hash.
.ifndef FROM_C_get_game_label_text
	.section .text.get_game_label_text,"ax",@progbits
	.globl get_game_label_text
	.type get_game_label_text,@function
get_game_label_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edx
	mov r14, rsi
	mov r15d, edi
	call is_on_script_thread
	test al, al
	je .L79e09
	mov edi, r15d
	call get_label_for_hash
	jmp .L79e0b
.L79e09:
	xor eax, eax
.L79e0b:
	test rax, rax
	lea rdi, [rip + data_15b0c2]
	cmovne rdi, rax
	mov rsi, r14
	mov edx, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp copy_text_to_buffer
	.size get_game_label_text, . - get_game_label_text
.endif
