// The exact code of modhost/game_objects.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Stores the 32-byte description of the object pool.
.ifndef FROM_C_set_entity_pool_layout
	.section .text.set_entity_pool_layout,"ax",@progbits
	.globl set_entity_pool_layout
	.type set_entity_pool_layout,@function
set_entity_pool_layout:
	push rbp
	mov rbp, rsp
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmmword ptr [rip + game_objects_block_2056e8], xmm1
	movups xmmword ptr [rip + game_objects_block_2056d8], xmm0
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size set_entity_pool_layout, . - set_entity_pool_layout
.endif

// Checks that the stored pool description has all fields in range.
.ifndef FROM_C_is_entity_pool_layout_valid
	.section .text.is_entity_pool_layout_valid,"ax",@progbits
	.globl is_entity_pool_layout_valid
	.type is_entity_pool_layout_valid,@function
is_entity_pool_layout_valid:
	push rbp
	mov rbp, rsp
	cmp qword ptr [rip + game_objects_block_2056d8], 0
	setne al
	cmp qword ptr [rip + game_objects_block_2056e8], 0
	setne cl
	and cl, al
	mov eax, dword ptr [rip + game_objects_data_2056f0]
	test eax, eax
	setne dl
	cmp eax, 256
	setb al
	and al, dl
	and al, cl
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_entity_pool_layout_valid, . - is_entity_pool_layout_valid
.endif

// Reads the object pool through a safe read callback and walks its entries.
.ifndef FROM_C_walk_entity_pool_entries
	.section .text.walk_entity_pool_entries,"ax",@progbits
	.globl walk_entity_pool_entries
	.type walk_entity_pool_entries,@function
walk_entity_pool_entries:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov rbx, rdi
	mov rdi, qword ptr [rip + game_objects_block_2056d8]
	xor eax, eax
	test rdi, rdi
	je .L6501
	cmp qword ptr [rip + game_objects_block_2056e8], 0
	je .L6501
	mov ecx, dword ptr [rip + game_objects_data_2056f0]
	test ecx, ecx
	je .L6501
	cmp ecx, 255
	ja .L6501
	mov esi, 16
	call rbx
	test al, al
	je .L64ff
	mov rsi, qword ptr [rip + game_objects_block_2056d8]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov r14d, dword ptr [rbp - 48]
	mov rsi, qword ptr [rip + game_objects_block_2056d8]
	add rsi, 8
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	xor eax, eax
	test r14d, r14d
	je .L6501
	cmp r14d, 65536
	ja .L6501
	mov ecx, r14d
	shr ecx
	and ecx, 1431655765
	mov edx, r14d
	sub edx, ecx
	mov ecx, edx
	and ecx, 858993459
	shr edx, 2
	and edx, 858993459
	add edx, ecx
	mov ecx, edx
	shr ecx, 4
	add ecx, edx
	and ecx, 252645135
	imul ecx, ecx, 16843009
	shr ecx, 24
	cmp ecx, 1
	ja .L6501
	mov r15, qword ptr [rbp - 48]
	lea rcx, [r15 - 65536]
	shr rcx, 16
	xor eax, eax
	cmp rcx, 2147483646
	ja .L6501
	mov ecx, r15d
	and ecx, 7
	jne .L6501
	dec r14d
	mov eax, dword ptr [rip + game_objects_data_2056e0]
	and eax, 127
	mov dword ptr [rbp - 60], eax
	cmp r14d, 63
	mov eax, 63
	cmovb eax, r14d
	mov dword ptr [rbp - 52], eax
	lea rax, [r15 + 16]
	mov qword ptr [rbp - 96], rax
	xor ecx, ecx
	mov qword ptr [rbp - 72], rbx
	mov dword ptr [rbp - 56], r14d
	mov qword ptr [rbp - 80], r15
.L63a8:
	mov eax, dword ptr [rip + game_objects_data_2056e0]
	shr eax, 7
	mov qword ptr [rbp - 104], rcx
	add eax, ecx
	and eax, r14d
	mov qword ptr [rbp - 88], rax
	imul r12, rax, 272
	lea r13, [r12 + r15]
	mov esi, 272
	mov rdi, r13
	call rbx
	test al, al
	je .L64ff
	add r12, qword ptr [rbp - 96]
	xor r15d, r15d
	xor r14d, r14d
	jmp .L6407
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L63f0:
	or r14b, cl
	inc r13
	add r15, -16
	add r12, 16
	cmp r15, -256
	je .L644d
.L6407:
	mov edx, 1
	lea rbx, [rbp - 48]
	mov rdi, rbx
	mov rsi, r13
	call memcpy_import
	movzx eax, byte ptr [rbp - 48]
	cmp eax, 128
	sete cl
	cmp dword ptr [rbp - 60], eax
	jne .L63f0
	mov edx, 4
	mov rdi, rbx
	mov rsi, r12
	mov ebx, ecx
	call memcpy_import
	mov ecx, ebx
	mov eax, dword ptr [rbp - 48]
	cmp eax, dword ptr [rip + game_objects_data_2056e0]
	jne .L63f0
	jmp .L647f
.L644d:
	test r14b, 1
	jne .L64ff
	mov rcx, qword ptr [rbp - 104]
	lea eax, [rcx + 1]
	cmp ecx, dword ptr [rbp - 52]
	mov ecx, eax
	mov eax, 0
	mov rbx, qword ptr [rbp - 72]
	mov r14d, dword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 80]
	jne .L63a8
	jmp .L6501
.L647f:
	mov eax, dword ptr [rbp - 88]
	imul rax, rax, 272
	mov rsi, qword ptr [rbp - 80]
	add rsi, rax
	sub rsi, r15
	add rsi, 24
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 48]
	lea rcx, [r14 - 65536]
	xor eax, eax
	movabs rdx, 140737488289792
	cmp rcx, rdx
	jae .L6501
	mov ecx, r14d
	and ecx, 7
	mov rcx, qword ptr [rbp - 72]
	jne .L6501
	mov esi, 256
	mov rdi, r14
	call rcx
	test al, al
	je .L64ff
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov rcx, qword ptr [rbp - 48]
	xor eax, eax
	cmp rcx, qword ptr [rip + game_objects_block_2056e8]
	cmove rax, r14
	jmp .L6501
.L64ff:
	xor eax, eax
.L6501:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size walk_entity_pool_entries, . - walk_entity_pool_entries
.endif

// Atomically changes the state field of a pool entry and marks its flag byte.
.ifndef FROM_C_update_pool_entry_state
	.section .text.update_pool_entry_state,"ax",@progbits
	.globl update_pool_entry_state
	.type update_pool_entry_state,@function
update_pool_entry_state:
	mov eax, edx
	cmp esi, 168
	je .L6522
	cmp esi, 164
	jne .L655f
.L6522:
	xor edx, edx
	lea r8d, [rcx + 1]
	cmp r8d, 3
	ja .L6561
	cmp r8d, 2
	je .L6561
	push rbp
	mov rbp, rsp
	mov edx, esi
	lock
	cmpxchg dword ptr [rdx + rdi], ecx
	jne .L6564
	cmp esi, 168
	jne .L6568
	cmp ecx, -1
	jne .L6568
	xor edx, edx
	mov eax, 2
	lock
	cmpxchg dword ptr [rdi + 156], edx
	jmp .L6577
.L655f:
	xor edx, edx
.L6561:
	mov eax, edx
	ret
.L6564:
	xor edx, edx
	jmp .L6582
.L6568:
	mov dl, 1
	cmp esi, 164
	jne .L6582
	cmp ecx, -1
	je .L6582
.L6577:
	mov eax, dword ptr [rip + game_objects_data_2056f0]
	xchg byte ptr [rax + rdi], dl
	mov dl, 1
.L6582:
	pop rbp
	mov eax, edx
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
	.size update_pool_entry_state, . - update_pool_entry_state
.endif

// Stores the 88-byte table of game functions used to access objects.
.ifndef FROM_C_set_game_object_accessors
	.section .text.set_game_object_accessors,"ax",@progbits
	.globl set_game_object_accessors
	.type set_game_object_accessors,@function
set_game_object_accessors:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi + 80]
	mov qword ptr [rip + game_objects_long_205750], rax
	movups xmm0, xmmword ptr [rdi + 64]
	movups xmmword ptr [rip + game_objects_block_205740], xmm0
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmm2, xmmword ptr [rdi + 32]
	movups xmm3, xmmword ptr [rdi + 48]
	movups xmmword ptr [rip + game_objects_block_205730], xmm3
	movups xmmword ptr [rip + game_objects_block_205720], xmm2
	movups xmmword ptr [rip + game_objects_block_205710], xmm1
	movups xmmword ptr [rip + game_objects_block_205700], xmm0
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_game_object_accessors, . - set_game_object_accessors
.endif

// Turns a script handle of a wanted type into a checked game object pointer.
.ifndef FROM_C_get_object_from_handle
	.section .text.get_object_from_handle,"ax",@progbits
	.globl get_object_from_handle
	.type get_object_from_handle,@function
get_object_from_handle:
	mov ecx, edi
	and ecx, 4063232
	xor eax, eax
	cmp ecx, 262144
	jne .L6728
	cmp qword ptr [rip + game_objects_block_205700], 0
	je .L6728
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov ebx, esi
	mov r14d, edi
	mov rsi, qword ptr [rip + game_objects_data_205708]
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov r12, qword ptr [rbp - 40]
	mov rsi, qword ptr [rip + game_objects_block_205710]
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	lea rcx, [r12 - 65536]
	shr rcx, 16
	xor eax, eax
	cmp rcx, 2147483646
	ja .L671c
	mov ecx, r12d
	and ecx, 3
	jne .L671c
	movabs rcx, 140737488289792
	mov r15, qword ptr [rbp - 40]
	lea rdx, [r15 - 65536]
	xor eax, eax
	cmp rdx, rcx
	jae .L671c
	mov ecx, r15d
	and ecx, 3
	jne .L671c
	and r14d, 131071
	mov rsi, qword ptr [rip + game_objects_block_205700]
	lea rdi, [rbp - 40]
	mov edx, 4
	call memcpy_import
	imul r14d, dword ptr [rbp - 40]
	add r14d, ebx
	lea rsi, [r12 + 2*r14]
	lea rdi, [rbp - 40]
	mov edx, 2
	call memcpy_import
	movzx eax, word ptr [rbp - 40]
	cmp rax, 65535
	je .L671a
	shl ebx, 4
	lea rsi, [r15 + rbx]
	lea rdi, [rbp - 40]
	mov edx, 8
	mov r14, rax
	call memcpy_import
	mov r12, qword ptr [rbp - 40]
	lea rsi, [r15 + rbx]
	add rsi, 8
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov rax, r14
	imul rax, qword ptr [rbp - 40]
	add rax, r12
	jmp .L671c
.L671a:
	xor eax, eax
.L671c:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.L6728:
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size get_object_from_handle, . - get_object_from_handle
.endif

// Looks up a component by a fixed hash on an object and returns it with a value.
.ifndef FROM_C_get_script_object_model
	.section .text.get_script_object_model,"ax",@progbits
	.globl get_script_object_model
	.type get_script_object_model,@function
get_script_object_model:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rsi
	mov esi, 4162890409
	call resolve_object_of_type
	test rax, rax
	je .L6770
	mov rsi, rax
	add rsi, 156
	lea rdi, [rbp - 20]
	mov edx, 4
	mov r14, rax
	call memcpy_import
	mov rax, r14
	mov ecx, dword ptr [rbp - 20]
	jmp .L6772
.L6770:
	xor ecx, ecx
.L6772:
	mov dword ptr [rbx], ecx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_script_object_model, . - get_script_object_model
.endif

// Resolves a handle of type 23 and returns a checked pointer from the object.
.ifndef FROM_C_read_object_component_pointer
	.section .text.read_object_component_pointer,"ax",@progbits
	.globl read_object_component_pointer
	.type read_object_component_pointer,@function
read_object_component_pointer:
	push rbp
	mov rbp, rsp
	mov edx, esi
	mov rsi, qword ptr [rip + game_objects_block_205720]
	pop rbp
	jmp .L6790
	.globl inside_6790
inside_6790:
.L6790:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14d, edx
	mov qword ptr [rbp - 80], rsi
	mov esi, 23
	call get_object_from_handle
	test rax, rax
	je .L681d
	mov rbx, rax
	lea rsi, [rax + 40]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r15, qword ptr [rbp - 48]
	lea rax, [r15 - 65536]
	shr rax, 16
	xor ecx, ecx
	mov qword ptr [rbp - 56], rcx
	cmp rax, 2147483646
	ja .L6823
	mov dword ptr [rbp - 60], r14d
	mov qword ptr [rbp - 72], rbx
	mov eax, r15d
	and eax, 3
	jne .L6823
	mov rax, qword ptr [rbp - 72]
	lea rsi, [rax + 36]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov r12d, dword ptr [rbp - 48]
	lea eax, [r12 - 65]
	cmp eax, -64
	jae .L6836
.L681d:
	xor eax, eax
	mov qword ptr [rbp - 56], rax
.L6823:
	mov rax, qword ptr [rbp - 56]
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L6836:
	mov r14d, 1
	lea r13, [rbp - 48]
	xor eax, eax
	mov qword ptr [rbp - 56], rax
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6850:
	mov edx, 8
	mov rdi, r13
	mov rsi, r15
	call memcpy_import
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rbx - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L689b
	mov eax, ebx
	and eax, 3
	jne .L689b
	mov edx, 8
	mov rdi, r13
	mov rsi, rbx
	call memcpy_import
	mov rax, qword ptr [rbp - 80]
	cmp qword ptr [rbp - 48], rax
	je .L68b6
.L689b:
	cmp r12d, 64
	ja .L6823
	add r15, 8
	lea rax, [r14 + 1]
	cmp r14, r12
	mov r14, rax
	jb .L6850
	jmp .L6823
.L68b6:
	cmp byte ptr [rbp - 60], 0
	je .L69bc
	mov rsi, qword ptr [rbp - 72]
	add rsi, 88
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r15, qword ptr [rbp - 48]
	lea rax, [r15 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L69bc
	mov eax, r15d
	and eax, 3
	jne .L69bc
	lea rsi, [r15 + 24]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 48]
	lea rax, [r14 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L69bc
	mov eax, r14d
	and eax, 3
	jne .L69bc
	add r15, 20
	lea rdi, [rbp - 48]
	mov edx, 4
	mov rsi, r15
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	test eax, eax
	je .L69bc
	cmp eax, 64
	mov r12d, 64
	cmovb r12d, eax
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	cmp qword ptr [rbp - 48], rbx
	je .L681d
	add r14, 8
	mov eax, 1
	lea r15, [rbp - 48]
.L698d:
	mov r13, rax
	cmp r12, rax
	je .L69b3
	mov edx, 8
	mov rdi, r15
	mov rsi, r14
	call memcpy_import
	lea rax, [r13 + 1]
	add r14, 8
	cmp qword ptr [rbp - 48], rbx
	jne .L698d
.L69b3:
	cmp r13, r12
	jb .L681d
.L69bc:
	mov qword ptr [rbp - 56], rbx
	jmp .L6823
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size read_object_component_pointer, . - read_object_component_pointer
.endif

// Resolves a handle of type 16 and returns the field at offset 24 after checking it.
.ifndef FROM_C_get_weapon_owner_part
	.section .text.get_weapon_owner_part,"ax",@progbits
	.globl get_weapon_owner_part
	.type get_weapon_owner_part,@function
get_weapon_owner_part:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov esi, 16
	call get_object_from_handle
	test rax, rax
	je .L6a5f
	mov rbx, rax
	add rbx, 24
	lea rdi, [rbp - 16]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov rsi, qword ptr [rbp - 16]
	lea rcx, [rsi - 65536]
	shr rcx, 16
	xor eax, eax
	cmp rcx, 2147483646
	ja .L6a61
	mov ecx, esi
	and ecx, 3
	jne .L6a61
	lea rdi, [rbp - 16]
	mov edx, 8
	call memcpy_import
	mov rcx, qword ptr [rbp - 16]
	xor eax, eax
	cmp rcx, qword ptr [rip + data_205728]
	cmove rax, rbx
	jmp .L6a61
.L6a5f:
	xor eax, eax
.L6a61:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_weapon_owner_part, . - get_weapon_owner_part
.endif

// Calls the game's handle-to-address function for a valid handle type.
.ifndef FROM_C_get_entity_address_by_handle
	.section .text.get_entity_address_by_handle,"ax",@progbits
	.globl get_entity_address_by_handle
	.type get_entity_address_by_handle,@function
get_entity_address_by_handle:
	push rbp
	mov rbp, rsp
	mov eax, edi
	and eax, 4063232
	cmp eax, 262144
	jne .L6a91
	mov rax, qword ptr [rip + game_objects_block_205730]
	test rax, rax
	je .L6a91
	pop rbp
	jmp rax
.L6a91:
	xor eax, eax
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_entity_address_by_handle, . - get_entity_address_by_handle
.endif

// Walks linked objects of a handle and writes the matching pointers into an array.
.ifndef FROM_C_collect_child_objects
	.section .text.collect_child_objects,"ax",@progbits
	.globl collect_child_objects
	.type collect_child_objects,@function
collect_child_objects:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rsi
	mov esi, 4162890409
	call resolve_object_of_type
	xor r14d, r14d
	test rax, rax
	mov qword ptr [rbp - 64], rax
	je .L6b50
	lea rsi, [rax + 156]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov edi, dword ptr [rbp - 48]
	mov esi, 50
	call get_object_from_handle
	xor r15d, r15d
	test rax, rax
	je .L6b5e
	mov r12, rax
	lea rsi, [rax + 152]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rcx, qword ptr [rbp - 48]
	lea rax, [rcx - 65536]
	shr rax, 16
	cmp rax, 2147483646
	mov qword ptr [rbp - 56], rcx
	ja .L6b67
	mov eax, ecx
	and eax, 3
	jne .L6b67
	mov rsi, r12
	add rsi, 148
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov r15d, dword ptr [rbp - 48]
	jmp .L6b67
.L6b50:
	xor eax, eax
	mov qword ptr [rbp - 56], rax
	xor r12d, r12d
	xor r15d, r15d
	jmp .L6b67
.L6b5e:
	xor eax, eax
	mov qword ptr [rbp - 56], rax
	xor r12d, r12d
.L6b67:
	add r12, 200
	mov qword ptr [rbp - 72], r12
	xor r13d, r13d
	jmp .L6b8d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6b80:
	inc r13
	cmp r13, 8
	je .L6ce5
.L6b8d:
	test r15d, r15d
	je .L6bb0
	mov rax, qword ptr [rbp - 72]
	lea rsi, [rax + r13]
	mov edx, 1
	lea rdi, [rbp - 48]
	call memcpy_import
	movzx eax, byte ptr [rbp - 48]
	jmp .L6bb2
	.byte 0x66,0x90
.L6bb0:
	mov al, -1
.L6bb2:
	movzx eax, al
	cmp r15d, eax
	jbe .L6be0
	mov rcx, qword ptr [rbp - 56]
	lea rsi, [rcx + 8*rax]
	mov edx, 8
	lea rdi, [rbp - 48]
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
	test r14d, r14d
	jg .L6be8
.L6bd9:
	xor esi, esi
	jmp .L6c30
	nop dword ptr [rax]
.L6be0:
	xor r12d, r12d
	test r14d, r14d
	jle .L6bd9
.L6be8:
	mov eax, r14d
	cmp r14d, 4
	jae .L6ca0
	xor edx, edx
	xor ecx, ecx
.L6bf9:
	mov esi, ecx
	and eax, 3
	je .L6c30
	lea rdx, [rbx + 8*rdx]
	xor edi, edi
	jmp .L6c1a
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6c10:
	inc rdi
	mov ecx, esi
	cmp rax, rdi
	je .L6c30
.L6c1a:
	mov sil, 1
	test cl, 1
	jne .L6c10
	cmp qword ptr [rdx + 8*rdi], r12
	sete sil
	jmp .L6c10
	.byte 0x0f,0x1f,0x40,0x00
.L6c30:
	movabs rcx, -140737488355328
	lea rax, [r12 + rcx]
	add rcx, 65536
	cmp rax, rcx
	jb .L6b80
	mov eax, r12d
	and eax, 3
	jne .L6b80
	test sil, 1
	jne .L6b80
	lea rsi, [r12 + 4448]
	mov edx, 8
	lea rdi, [rbp - 48]
	call memcpy_import
	mov rax, qword ptr [rbp - 64]
	cmp qword ptr [rbp - 48], rax
	jne .L6b80
	movsxd rax, r14d
	inc r14d
	mov qword ptr [rbx + 8*rax], r12
	jmp .L6b80
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6ca0:
	mov esi, eax
	and esi, 2147483644
	xor edx, edx
	xor ecx, ecx
	jmp .L6cbd
	.byte 0x66,0x90
.L6cb0:
	add rdx, 4
	cmp rsi, rdx
	je .L6bf9
.L6cbd:
	mov edi, ecx
	mov cl, 1
	test dil, 1
	jne .L6cb0
	cmp qword ptr [rbx + 8*rdx], r12
	je .L6cb0
	cmp qword ptr [rbx + 8*rdx + 8], r12
	je .L6cb0
	cmp qword ptr [rbx + 8*rdx + 16], r12
	je .L6cb0
	cmp qword ptr [rbx + 8*rdx + 24], r12
	sete cl
	jmp .L6cb0
.L6ce5:
	mov eax, r14d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size collect_child_objects, . - collect_child_objects
.endif

// Returns a pointer only when the object's field equals its own offset 464.
.ifndef FROM_C_check_object_self_pointer
	.section .text.check_object_self_pointer,"ax",@progbits
	.globl check_object_self_pointer
	.type check_object_self_pointer,@function
check_object_self_pointer:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .L6d69
	mov rsi, rdi
	add rsi, 56
	lea rdi, [rbp - 16]
	mov edx, 8
	call memcpy_import
	mov rbx, qword ptr [rbp - 16]
	lea rax, [rbx - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L6d69
	mov eax, ebx
	and eax, 3
	jne .L6d69
	lea rsi, [rbx + 8]
	lea rdi, [rbp - 16]
	mov edx, 8
	call memcpy_import
	mov rcx, qword ptr [rbp - 16]
	add rbx, 464
	xor eax, eax
	cmp rcx, rbx
	cmove rax, rcx
	test rcx, rcx
	jne .L6d6b
.L6d69:
	xor eax, eax
.L6d6b:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size check_object_self_pointer, . - check_object_self_pointer
.endif

// Unsure: validates an object pointer chain and applies a float value to it.
.ifndef FROM_C_set_object_float_value
	.section .text.set_object_float_value,"ax",@progbits
	.globl set_object_float_value
	.type set_object_float_value,@function
set_object_float_value:
	test rdi, rdi
	je .L6f65
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rsi, rdi
	movss dword ptr [rbp - 36], xmm0
	add rsi, 56
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov rbx, qword ptr [rbp - 32]
	lea rcx, [rbx - 65536]
	shr rcx, 16
	xor eax, eax
	cmp rcx, 2147483646
	ja .L6f6a
	mov ecx, ebx
	and ecx, 3
	jne .L6f6a
	lea rsi, [rbx + 8]
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov rcx, qword ptr [rbp - 32]
	add rbx, 464
	xor eax, eax
	cmp rcx, rbx
	mov ebx, 0
	cmove rbx, rcx
	test rcx, rcx
	je .L6f6a
	xor eax, eax
	test rbx, rbx
	je .L6f6a
	mov r14, rbx
	add r14, -464
	je .L6f6a
	lea rdi, [rbp - 32]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov rax, qword ptr [rbp - 32]
	cmp rax, qword ptr [rip + game_objects_data_205718]
	je .L6e68
	lea rdi, [rbp - 32]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	lea rax, [rip + game_objects_data_2059a0]
	cmp qword ptr [rbp - 32], rax
	jne .L6f68
.L6e68:
	lea rax, [rip + game_objects_data_205770]
	mov edx, 512
	xor r15d, r15d
	xor ecx, ecx
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L6e80:
	lea rsi, [rax - 16]
	mov rdi, qword ptr [rax - 16]
	cmp rdi, r14
	cmove r15, rsi
	cmove rsi, rcx
	mov r8, qword ptr [rax]
	or rdi, rcx
	cmovne rsi, rcx
	cmp r8, r14
	mov rcx, rax
	cmove rcx, rsi
	cmove r15, rax
	or r8, rsi
	cmovne rcx, rsi
	add rax, 32
	add rdx, -32
	jne .L6e80
	test r15, r15
	movss xmm0, dword ptr [rbp - 36]
	jne .L6ed2
	mov r15, rcx
	test rcx, rcx
	je .L6f68
.L6ed2:
	cmp qword ptr [rip + game_objects_long_205a28], 0
	jne .L6f0b
	mov rsi, qword ptr [rip + game_objects_data_205718]
	add rsi, -64
	lea rdi, [rip + game_objects_data_205960]
	mov edx, 1664
	call memcpy_import
	movss xmm0, dword ptr [rbp - 36]
	lea rax, [rip + call_object_virtual_with_override]
	mov qword ptr [rip + game_objects_long_205a28], rax
.L6f0b:
	movss dword ptr [r15 + 8], xmm0
	mov qword ptr [r15], r14
	lea rax, [rip + game_objects_data_2059a0]
	mov qword ptr [rbx - 464], rax
	movss dword ptr [rbp - 32], xmm0
	lea rdi, [rbx + 76]
	lea rsi, [rbp - 32]
	mov edx, 4
	call memcpy_import
	add rbx, 92
	movss xmm0, dword ptr [rip + int_16c594]
	divss xmm0, dword ptr [rbp - 32]
	movss dword ptr [rbp - 40], xmm0
	lea rsi, [rbp - 40]
	mov edx, 4
	mov rdi, rbx
	call memcpy_import
	mov rax, r14
	jmp .L6f6a
.L6f65:
	xor eax, eax
	ret
.L6f68:
	xor eax, eax
.L6f6a:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_object_float_value, . - set_object_float_value
.endif

// Calls a virtual method and applies a stored override value for that object.
.ifndef FROM_C_call_object_virtual_with_override
	.section .text.call_object_virtual_with_override,"ax",@progbits
	.globl call_object_virtual_with_override
	.type call_object_virtual_with_override,@function
call_object_virtual_with_override:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rdi
	mov esi, 136
	add rsi, qword ptr [rip + game_objects_data_205718]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rdi, rbx
	call qword ptr [rbp - 48]
	mov qword ptr [rbp - 64], rax
	lea r12, [rbx + 8]
	lea r13, [rbx + 464]
	lea rax, [rbx + 540]
	mov qword ptr [rbp - 80], rax
	lea rax, [rbx + 556]
	mov qword ptr [rbp - 72], rax
	xor r15d, r15d
	lea r14, [rip + game_objects_data_205760]
	jmp .L6ffd
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6ff0:
	add r15, 16
	cmp r15, 512
	je .L7061
.L6ffd:
	mov rax, qword ptr [r15 + r14]
	cmp rax, rbx
	jne .L6ff0
	mov edx, 8
	lea rdi, [rbp - 48]
	mov rsi, r12
	call memcpy_import
	cmp qword ptr [rbp - 48], r13
	jne .L6ff0
	movss xmm0, dword ptr [r15 + r14 + 8]
	movss dword ptr [rbp - 48], xmm0
	mov edx, 4
	mov rdi, qword ptr [rbp - 80]
	lea rsi, [rbp - 48]
	call memcpy_import
	movss xmm0, dword ptr [rip + int_16c594]
	divss xmm0, dword ptr [rbp - 48]
	movss dword ptr [rbp - 52], xmm0
	mov edx, 4
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rbp - 52]
	call memcpy_import
	jmp .L6ff0
.L7061:
	mov rax, qword ptr [rbp - 64]
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size call_object_virtual_with_override, . - call_object_virtual_with_override
.endif

// Removes an object from the override table and can restore its original pointer.
.ifndef FROM_C_clear_object_override_slot
	.section .text.clear_object_override_slot,"ax",@progbits
	.globl clear_object_override_slot
	.type clear_object_override_slot,@function
clear_object_override_slot:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	test rdi, rdi
	je .L70bb
	test sil, sil
	je .L70bb
	lea rdi, [rbp - 16]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	lea rax, [rip + game_objects_data_2059a0]
	cmp qword ptr [rbp - 16], rax
	jne .L70bb
	mov rax, qword ptr [rip + game_objects_data_205718]
	mov qword ptr [rbx], rax
.L70bb:
	xor eax, eax
	lea rcx, [rip + game_objects_data_205760]
	jmp .L70dc
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L70d0:
	add rax, 32
	cmp rax, 512
	je .L7106
.L70dc:
	test rbx, rbx
	je .L70ef
	cmp qword ptr [rax + rcx], rbx
	jne .L70ef
	mov qword ptr [rax + rcx], 0
.L70ef:
	test rbx, rbx
	je .L70d0
	cmp qword ptr [rax + rcx + 16], rbx
	jne .L70d0
	mov qword ptr [rax + rcx + 16], 0
	jmp .L70d0
.L7106:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	nop dword ptr [rax]
	.size clear_object_override_slot, . - clear_object_override_slot
.endif

// Resolves a type 12 handle and calls a game function with a float and two numbers.
.ifndef FROM_C_apply_object_value_by_handle
	.section .text.apply_object_value_by_handle,"ax",@progbits
	.globl apply_object_value_by_handle
	.type apply_object_value_by_handle,@function
apply_object_value_by_handle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	movss dword ptr [rbp - 36], xmm0
	cmp qword ptr [rip + game_objects_data_205738], 0
	je .L71b2
	mov ebx, esi
	mov r14d, edx
	mov esi, 12
	call get_object_from_handle
	test rax, rax
	je .L71b2
	mov r15, rax
	mov qword ptr [rbp - 56], 0
	lea r12, [rbp - 56]
	lea rsi, [rbp - 36]
	mov edx, 4
	mov rdi, r12
	call memcpy_import
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r12
	call memcpy_import
	mov rdi, qword ptr [rip + game_objects_block_205740]
	call qword ptr [rip + game_objects_data_205748]
	shl rbx, 32
	movsd xmm0, qword ptr [rbp - 48]
	mov rdi, r15
	mov rsi, rbx
	mov edx, r14d
	mov ecx, 1
	call qword ptr [rip + game_objects_data_205738]
	mov rdi, qword ptr [rip + game_objects_block_205740]
	call qword ptr [rip + game_objects_long_205750]
	mov al, 1
	jmp .L71b4
.L71b2:
	xor eax, eax
.L71b4:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size apply_object_value_by_handle, . - apply_object_value_by_handle
.endif

// Unsure: gets an entity address and fills a record with its sub items.
.ifndef FROM_C_list_entity_bones_info
	.section .text.list_entity_bones_info,"ax",@progbits
	.globl list_entity_bones_info
	.type list_entity_bones_info,@function
list_entity_bones_info:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov rbx, rsi
	mov eax, edi
	and eax, 4063232
	cmp eax, 262144
	jne .L7332
	mov rax, qword ptr [rip + game_objects_block_205730]
	test rax, rax
	je .L7332
	mov r14d, edi
	call rax
	mov qword ptr [rbx], rax
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 8], xmm0
	mov qword ptr [rbx + 24], 0
	test rax, rax
	je .L7348
	mov edi, r14d
	mov esi, 22
	call get_object_from_handle
	mov r14b, 1
	test rax, rax
	je .L734b
	add rax, 8
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, rax
	call memcpy_import
	mov rsi, qword ptr [rbp - 48]
	lea rax, [rsi - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L734b
	movabs r15, 140737488289792
	lea rax, [r15 + 65520]
	and rsi, rax
	add rsi, 40
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
	lea rax, [r12 - 65536]
	cmp rax, r15
	jae .L734b
	mov eax, r12d
	and eax, 3
	jne .L734b
	lea rsi, [r12 + 2120]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r15, qword ptr [rbp - 48]
	lea rax, [r15 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L734b
	mov eax, r15d
	and eax, 3
	jne .L734b
	lea rsi, [r12 + 2116]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	test eax, eax
	je .L734b
	mov qword ptr [rbp - 64], r12
	mov qword ptr [rbp - 72], rbx
	lea rcx, [rbx + 8]
	mov qword ptr [rbp - 120], rcx
	cmp eax, 64
	mov ecx, 64
	cmovae eax, ecx
	xor ecx, ecx
	mov qword ptr [rbp - 104], r15
	mov qword ptr [rbp - 96], rax
	jmp .L7378
.L7332:
	mov qword ptr [rbx], 0
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 8], xmm0
	mov qword ptr [rbx + 24], 0
.L7348:
	xor r14d, r14d
.L734b:
	mov eax, r14d
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	nop dword ptr [rax]
.L7360:
	mov rcx, qword ptr [rbp - 112]
	inc rcx
	mov rax, qword ptr [rbp - 96]
	cmp rcx, rax
	mov r15, qword ptr [rbp - 104]
	je .L75c9
.L7378:
	mov qword ptr [rbp - 112], rcx
	lea rsi, [r15 + 8*rcx]
	mov edx, 8
	lea rdi, [rbp - 48]
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
	lea rax, [r12 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L7360
	mov eax, r12d
	and eax, 3
	jne .L7360
	lea rsi, [r12 + 155]
	mov edx, 1
	lea rdi, [rbp - 48]
	call memcpy_import
	test byte ptr [rbp - 48], 2
	je .L7360
	lea rsi, [r12 + 20]
	mov edx, 4
	lea rdi, [rbp - 48]
	call memcpy_import
	mov r15d, dword ptr [rbp - 48]
	test r15d, r15d
	je .L7360
	cmp r15d, 64
	mov eax, 64
	cmovae r15d, eax
	add r12, 24
	jmp .L740d
.L7400:
	add r12, 8
	dec r15
	je .L7360
.L740d:
	mov edx, 8
	lea rdi, [rbp - 48]
	mov rsi, r12
	call memcpy_import
	mov r13, qword ptr [rbp - 48]
	lea rax, [r13 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L7400
	mov eax, r13d
	and eax, 3
	jne .L7400
	mov edx, 8
	lea rbx, [rbp - 48]
	mov rdi, rbx
	mov rsi, r13
	call memcpy_import
	mov r14, qword ptr [rbp - 48]
	lea rsi, [r13 + 464]
	mov edx, 8
	mov rdi, rbx
	call memcpy_import
	mov rax, qword ptr [rbp - 120]
	cmp qword ptr [rax], 0
	jne .L7400
	lea rax, [r14 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L7400
	mov eax, r14d
	and eax, 3
	jne .L7400
	mov rbx, qword ptr [rbp - 48]
	add r14, -20
	mov edx, 4
	lea rdi, [rbp - 48]
	mov rsi, r14
	call memcpy_import
	cmp dword ptr [rbp - 48], 9
	jne .L7400
	lea rax, [rbx - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L7400
	mov eax, ebx
	and eax, 3
	jne .L7400
	add rbx, 16
	mov edx, 8
	lea rdi, [rbp - 48]
	mov rsi, rbx
	call memcpy_import
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rbx - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L7400
	mov eax, ebx
	and eax, 3
	jne .L7400
	lea rsi, [rbx + 24]
	mov edx, 2
	lea rdi, [rbp - 48]
	call memcpy_import
	cmp word ptr [rbp - 48], 0
	je .L7400
	mov r14, qword ptr [rbp - 72]
	mov rax, qword ptr [r14]
	mov qword ptr [rbp - 88], rax
	lea rsi, [rbx + 84]
	mov edx, 1
	mov qword ptr [rbp - 80], rbx
	lea rdi, [rbp - 48]
	call memcpy_import
	movzx eax, byte ptr [rbp - 48]
	mov byte ptr [rbp - 50], al
	mov rbx, qword ptr [rbp - 80]
	lea rsi, [rbx + 85]
	mov edx, 1
	lea rdi, [rbp - 48]
	call memcpy_import
	movzx eax, byte ptr [rbp - 48]
	mov byte ptr [rbp - 49], al
	add rbx, 87
	mov edx, 1
	lea rdi, [rbp - 48]
	mov rsi, rbx
	call memcpy_import
	movzx eax, byte ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 88]
	mov qword ptr [r14], rcx
	mov qword ptr [r14 + 8], r13
	mov rcx, qword ptr [rbp - 64]
	mov qword ptr [r14 + 16], rcx
	movzx ecx, byte ptr [rbp - 50]
	mov byte ptr [r14 + 24], cl
	movzx ecx, byte ptr [rbp - 49]
	mov byte ptr [r14 + 25], cl
	mov byte ptr [r14 + 26], al
	jmp .L7400
.L75c9:
	mov r14b, 1
	jmp .L734b
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size list_entity_bones_info, . - list_entity_bones_info
.endif

// Unsure: frees or finishes a record after a stack check.
.ifndef FROM_C_release_entity_info_record
	.section .text.release_entity_info_record,"ax",@progbits
	.globl release_entity_info_record
	.type release_entity_info_record,@function
release_entity_info_record:
	push rbp
	mov rbp, rsp
	mov eax, 1288
	add rax, qword ptr [rdi]
	mov rdi, rsi
	mov edx, 8
	mov rsi, rax
	pop rbp
	jmp memcpy_import
	nop dword ptr [rax]
	.size release_entity_info_record, . - release_entity_info_record
.endif

// Unsure: copies values from an entity's sub items into the given record.
.ifndef FROM_C_copy_entity_info_values
	.section .text.copy_entity_info_values,"ax",@progbits
	.globl copy_entity_info_values
	.type copy_entity_info_values,@function
copy_entity_info_values:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rbx, rdi
	mov qword ptr [rbp - 72], rdx
	mov edi, 1288
	add rdi, qword ptr [rbx]
	mov edx, 8
	call memcpy_import
	mov r14d, 1296
	add r14, qword ptr [rbx]
	lea rdi, [rbp - 48]
	mov edx, 1
	mov rsi, r14
	call memcpy_import
	movzx eax, byte ptr [rbp - 48]
	or al, 1
	mov byte ptr [rbp - 48], al
	lea rsi, [rbp - 48]
	mov edx, 1
	mov rdi, r14
	call memcpy_import
	mov rsi, qword ptr [rbx + 8]
	test rsi, rsi
	je .L7835
	add rsi, 496
	lea rdi, [rbp - 52]
	mov edx, 4
	call memcpy_import
	mov edi, 488
	add rdi, qword ptr [rbx + 8]
	lea rsi, [rbp - 72]
	mov edx, 8
	call memcpy_import
	mov qword ptr [rbp - 88], rbx
	mov r14, qword ptr [rbx + 16]
	lea rsi, [r14 + 2120]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 64], rax
	add rax, -65536
	shr rax, 16
	cmp rax, 2147483646
	ja .L7835
	mov rax, qword ptr [rbp - 64]
	and eax, 3
	jne .L7835
	add r14, 2116
	lea rdi, [rbp - 48]
	mov edx, 4
	mov rsi, r14
	call memcpy_import
	mov ecx, dword ptr [rbp - 48]
	test ecx, ecx
	je .L7835
	mov rax, rcx
	movabs rcx, -140737488355328
	cmp eax, 64
	mov edx, 64
	cmovae eax, edx
	mov qword ptr [rbp - 80], rax
	xor r12d, r12d
	lea rbx, [rcx + 65536]
	jmp .L773d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L7730:
	inc r12
	cmp r12, qword ptr [rbp - 80]
	je .L7835
.L773d:
	mov rax, qword ptr [rbp - 64]
	lea rsi, [rax + 8*r12]
	mov edx, 8
	lea rdi, [rbp - 48]
	call memcpy_import
	mov r13, qword ptr [rbp - 48]
	lea rax, [r13 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L7730
	mov eax, r13d
	and eax, 3
	jne .L7730
	lea rsi, [r13 + 155]
	mov edx, 1
	lea rdi, [rbp - 48]
	call memcpy_import
	test byte ptr [rbp - 48], 2
	je .L7730
	lea rsi, [r13 + 20]
	mov edx, 4
	lea rdi, [rbp - 48]
	call memcpy_import
	mov r14d, dword ptr [rbp - 48]
	test r14d, r14d
	je .L7730
	cmp r14d, 64
	mov eax, 64
	cmovae r14d, eax
	add r13, 24
	jmp .L77cd
	.byte 0x66,0x90
.L77c0:
	add r13, 8
	dec r14
	je .L7730
.L77cd:
	mov edx, 8
	lea rdi, [rbp - 48]
	mov rsi, r13
	call memcpy_import
	mov r15, qword ptr [rbp - 48]
	movabs rax, -140737488355328
	add rax, r15
	cmp rax, rbx
	jb .L77c0
	mov eax, r15d
	and eax, 3
	jne .L77c0
	mov rax, qword ptr [rbp - 88]
	cmp qword ptr [rax + 8], r15
	je .L77c0
	lea rdi, [r15 + 488]
	mov edx, 8
	lea rsi, [rbp - 72]
	call memcpy_import
	add r15, 496
	mov edx, 4
	mov rdi, r15
	lea rsi, [rbp - 52]
	call memcpy_import
	jmp .L77c0
.L7835:
	add rsp, 56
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
	.size copy_entity_info_values, . - copy_entity_info_values
.endif

// Stores the 80-byte table of game global addresses.
.ifndef FROM_C_set_game_global_pointers
	.section .text.set_game_global_pointers,"ax",@progbits
	.globl set_game_global_pointers
	.type set_game_global_pointers,@function
set_game_global_pointers:
	push rbp
	mov rbp, rsp
	movups xmm0, xmmword ptr [rdi + 64]
	movups xmmword ptr [rip + game_objects_block_20fba0], xmm0
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmm2, xmmword ptr [rdi + 32]
	movups xmm3, xmmword ptr [rdi + 48]
	movups xmmword ptr [rip + game_objects_block_20fb90], xmm3
	movups xmmword ptr [rip + game_objects_block_20fb80], xmm2
	movups xmmword ptr [rip + game_objects_block_20fb70], xmm1
	movups xmmword ptr [rip + game_objects_block_20fb60], xmm0
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size set_game_global_pointers, . - set_game_global_pointers
.endif

// Returns the address of the stored game global table.
.ifndef FROM_C_get_game_global_pointers
	.section .text.get_game_global_pointers,"ax",@progbits
	.globl get_game_global_pointers
	.type get_game_global_pointers,@function
get_game_global_pointers:
	push rbp
	mov rbp, rsp
	lea rax, [rip + game_objects_block_20fb60]
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_game_global_pointers, . - get_game_global_pointers
.endif

// Reads a checked chain of game pointers and returns a count.
.ifndef FROM_C_get_player_count_value
	.section .text.get_player_count_value,"ax",@progbits
	.globl get_player_count_value
	.type get_player_count_value,@function
get_player_count_value:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rsi, qword ptr [rip + game_objects_block_20fb60]
	xor ebx, ebx
	test rsi, rsi
	je .Lefa8
	lea rdi, [rbp - 24]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 24]
	movabs rax, -140737488355328
	lea rcx, [r14 + rax]
	or rax, 65536
	cmp rcx, rax
	jb .Lefa8
	mov eax, r14d
	and eax, 3
	jne .Lefa8
	lea rsi, [r14 + 88]
	lea rdi, [rbp - 24]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 24]
	lea rcx, [rax - 65536]
	shr rcx, 16
	cmp rcx, 2147483646
	ja .Lefa8
	and eax, 3
	jne .Lefa8
	add r14, 96
	lea rdi, [rbp - 24]
	mov edx, 2
	mov rsi, r14
	call memcpy_import
	movzx eax, word ptr [rbp - 24]
	movzx eax, ax
	xor ecx, ecx
	cmp eax, 1000
	cmovb eax, ecx
	movzx ebx, ax
.Lefa8:
	mov eax, ebx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_player_count_value, . - get_player_count_value
.endif

// Returns an entry for an index below the count, packed into 64 bits.
.ifndef FROM_C_get_indexed_game_entry
	.section .text.get_indexed_game_entry,"ax",@progbits
	.globl get_indexed_game_entry
	.type get_indexed_game_entry,@function
get_indexed_game_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edi
	call get_player_count_value
	cmp eax, ebx
	jbe .Leff5
	mov rsi, qword ptr [rip + game_objects_block_20fb60]
	test rsi, rsi
	je .Leff9
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 32]
	jmp .Leffb
.Leff5:
	xor eax, eax
	jmp .Lf075
.Leff9:
	xor eax, eax
.Leffb:
	lea rcx, [rax - 65536]
	shr rcx, 16
	mov rsi, rax
	add rsi, 88
	test al, 3
	mov eax, 88
	cmovne rsi, rax
	cmp rcx, 2147483647
	cmovae rsi, rax
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 32]
	mov eax, ebx
	imul rbx, rax, 104
	lea rsi, [r14 + rbx]
	add rsi, 16
	lea rdi, [rbp - 32]
	mov edx, 4
	call memcpy_import
	mov r15d, dword ptr [rbp - 32]
	lea rsi, [r14 + rbx]
	add rsi, 24
	lea rdi, [rbp - 32]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 32]
	shl rax, 32
	or rax, r15
.Lf075:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_indexed_game_entry, . - get_indexed_game_entry
.endif

// Calls a game lookup and returns true when it yields a valid pointer.
.ifndef FROM_C_is_game_object_known
	.section .text.is_game_object_known,"ax",@progbits
	.globl is_game_object_known
	.type is_game_object_known,@function
is_game_object_known:
	xor eax, eax
	test rdi, rdi
	je .Lf0b6
	mov rcx, qword ptr [rip + game_objects_data_20fb68]
	test rcx, rcx
	je .Lf0b6
	push rbp
	mov rbp, rsp
	call rcx
	lea rcx, [rax - 65536]
	shr rcx, 16
	cmp rcx, 2147483647
	setb cl
	test al, 3
	sete al
	and al, cl
	pop rbp
.Lf0b6:
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_game_object_known, . - is_game_object_known
.endif

// Unsure: looks up an object and passes a record with constants to a game create function.
.ifndef FROM_C_create_blip_for_object
	.section .text.create_blip_for_object,"ax",@progbits
	.globl create_blip_for_object
	.type create_blip_for_object,@function
create_blip_for_object:
	xor eax, eax
	cmp qword ptr [rip + game_objects_data_20fb78], 0
	je .Lf15a
	test rdi, rdi
	je .Lf15a
	mov rcx, qword ptr [rip + game_objects_data_20fb68]
	test rcx, rcx
	je .Lf15a
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	mov rbx, rdi
	call rcx
	lea rcx, [rax - 65536]
	shr rcx, 16
	cmp rcx, 2147483646
	ja .Lf152
	and eax, 3
	mov eax, 0
	jne .Lf154
	mov rdi, rbx
	call qword ptr [rip + game_objects_block_20fb80]
	mov ecx, eax
	mov eax, 2147483648
	cmp ecx, -1
	jne .Lf154
	mov qword ptr [rbp - 56], 0
	movaps xmm0, xmmword ptr [rip + game_objects_block_16c030]
	movups xmmword ptr [rbp - 48], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 32], xmm0
	mov qword ptr [rbp - 16], rbx
	lea rdi, [rbp - 56]
	call qword ptr [rip + game_objects_data_20fb78]
	inc eax
	jmp .Lf154
.Lf152:
	xor eax, eax
.Lf154:
	add rsp, 56
	pop rbx
	pop rbp
.Lf15a:
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size create_blip_for_object, . - create_blip_for_object
.endif

// Calls the game's remove function for a non-zero handle.
.ifndef FROM_C_remove_created_game_item
	.section .text.remove_created_game_item,"ax",@progbits
	.globl remove_created_game_item
	.type remove_created_game_item,@function
remove_created_game_item:
	push rbp
	mov rbp, rsp
	test edi, 2147483647
	je .Lf175
	dec edi
	pop rbp
	jmp qword ptr [rip + game_objects_data_20fb88]
.Lf175:
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size remove_created_game_item, . - remove_created_game_item
.endif

// Validates pointers and returns the object behind a created item.
.ifndef FROM_C_get_created_item_object
	.section .text.get_created_item_object,"ax",@progbits
	.globl get_created_item_object
	.type get_created_item_object,@function
get_created_item_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov r14, rdi
	mov rsi, qword ptr [rip + game_objects_block_20fb70]
	test rsi, rsi
	je .Lf1b2
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov r12, qword ptr [rbp - 40]
	jmp .Lf1b5
.Lf1b2:
	xor r12d, r12d
.Lf1b5:
	lea rax, [r12 - 65536]
	shr rax, 16
	xor ebx, ebx
	test r12b, 3
	cmovne r12, rbx
	cmp rax, 2147483647
	cmovae r12, rbx
	test r14, r14
	je .Lf298
	test r12, r12
	je .Lf298
	movabs r15, 140737488289792
	mov rdi, r14
	call qword ptr [rip + game_objects_data_20fb68]
	lea rcx, [rax - 65536]
	xor ebx, ebx
	cmp rcx, r15
	jae .Lf298
	mov ecx, eax
	and ecx, 3
	jne .Lf298
	add rax, 6
	lea rdi, [rbp - 40]
	mov edx, 2
	mov rsi, rax
	call memcpy_import
	movzx ebx, word ptr [rbp - 40]
	shl ebx, 4
	lea rsi, [rbx + r12]
	add rsi, 12
	lea rdi, [rbp - 40]
	mov edx, 1
	call memcpy_import
	cmp byte ptr [rbp - 40], 0
	je .Lf296
	add rbx, r12
	lea rsi, [rbx + 14]
	lea rdi, [rbp - 40]
	mov edx, 1
	call memcpy_import
	cmp byte ptr [rbp - 40], 0
	je .Lf296
	lea rdi, [rbp - 40]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov rax, qword ptr [rbp - 40]
	xor ecx, ecx
	test al, 3
	cmovne rbx, rcx
	add rax, -65536
	cmp rax, r15
	cmovae rbx, rcx
	jmp .Lf298
.Lf296:
	xor ebx, ebx
.Lf298:
	mov rax, rbx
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
	.size get_created_item_object, . - get_created_item_object
.endif

// Unsure: walks a list in an object of the game and sums values below 100000.
.ifndef FROM_C_get_game_statistic_value
	.section .text.get_game_statistic_value,"ax",@progbits
	.globl get_game_statistic_value
	.type get_game_statistic_value,@function
get_game_statistic_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov dword ptr [rbp - 52], 4294967295
	test edi, edi
	je .Lff65
	mov rax, qword ptr [rip + block_20fbb0]
	test rax, rax
	je .Lff65
	mov qword ptr [rbp - 112], rsi
	call rax
	test rax, rax
	je .Lff65
	mov r14, rax
	add r14, 144
	mov dword ptr [rbp - 52], 0
	mov rbx, -1
	lea r12, [rbp - 48]
	jmp .Lfbb1
.Lfb8d:
	lea r12, [rbp - 48]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfba0:
	inc rbx
	add r14, 40
	cmp rbx, 5
	jae .Lff65
.Lfbb1:
	mov edx, 8
	mov rdi, r12
	mov rsi, r14
	call memcpy_import
	mov rsi, qword ptr [rbp - 48]
	lea rax, [rsi - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .Lfba0
	mov eax, esi
	and eax, 3
	jne .Lfba0
	add rsi, 24
	mov edx, 4
	mov rdi, r12
	call memcpy_import
	mov r15d, dword ptr [rbp - 48]
	mov rsi, qword ptr [rip + long_20fbc0]
	mov edx, 8
	mov rdi, r12
	call memcpy_import
	mov r13d, r15d
	and r13d, 131071
	cmp r13, 131071
	je .Lfba0
	mov qword ptr [rbp - 72], r15
	mov r15, qword ptr [rbp - 48]
	lea rax, [r15 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .Lfb8d
	mov eax, r15d
	and eax, 3
	jne .Lfb8d
	lea rsi, [r15 + 12]
	mov edx, 4
	lea r12, [rbp - 48]
	mov rdi, r12
	call memcpy_import
	cmp r13d, dword ptr [rbp - 48]
	jae .Lfba0
	lea rsi, [r15 + 32]
	mov edx, 8
	mov rdi, r12
	call memcpy_import
	lea esi, [4*r13]
	add rsi, qword ptr [rbp - 48]
	mov edx, 4
	mov rdi, r12
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rbp - 64], eax
	lea rsi, [r15 + 40]
	mov edx, 4
	mov rdi, r12
	call memcpy_import
	mov ecx, dword ptr [rbp - 64]
	mov eax, ecx
	not eax
	test dword ptr [rbp - 48], eax
	jne .Lfba0
	and ecx, 134086656
	mov rax, qword ptr [rbp - 72]
	and eax, 4294836224
	cmp ecx, eax
	jne .Lfba0
	mov edx, 8
	mov rdi, r12
	mov rsi, r15
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 72], rax
	add r15, 8
	mov edx, 4
	mov rdi, r12
	mov rsi, r15
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	imul rax, r13
	mov rcx, qword ptr [rbp - 72]
	lea rsi, [rcx + rax]
	add rsi, 156
	mov edx, 4
	mov rdi, r12
	call memcpy_import
	mov edi, dword ptr [rbp - 48]
	test edi, edi
	je .Lfba0
	call qword ptr [rip + game_objects_data_20fbb8]
	test rax, rax
	je .Lfba0
	add rax, 7944
	mov edx, 8
	mov rdi, r12
	mov rsi, rax
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
	lea rax, [r12 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .Lfb8d
	mov eax, r12d
	and eax, 3
	jne .Lfb8d
	lea rsi, [r12 + 40]
	mov edx, 8
	lea r15, [rbp - 48]
	mov rdi, r15
	call memcpy_import
	mov r13, qword ptr [rbp - 48]
	lea rsi, [r12 + 808]
	mov edx, 8
	mov rdi, r15
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 72], rax
	lea rsi, [r12 + 824]
	mov edx, 4
	mov rdi, r15
	call memcpy_import
	lea rax, [r13 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .Lfb8d
	mov rdx, r13
	mov eax, edx
	and eax, 3
	jne .Lfb8d
	mov r13, qword ptr [rbp - 72]
	lea rax, [r13 - 65536]
	cmp rax, rcx
	jae .Lfb8d
	mov eax, r13d
	and eax, 3
	jne .Lfb8d
	mov qword ptr [rbp - 80], rdx
	mov eax, dword ptr [rbp - 48]
	mov qword ptr [rbp - 64], rax
	lea rsi, [r12 + 4539]
	mov edx, 1
	mov rdi, r15
	call memcpy_import
	test byte ptr [rbp - 48], 2
	je .Lff5d
	lea rsi, [r12 + 816]
	mov edx, 2
	mov rdi, r15
	call memcpy_import
	movzx eax, word ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 64]
	cmp edx, eax
	jae .Lff5d
	movsxd rax, dword ptr [rbp - 52]
	lea rcx, [rax + 2*rax]
	mov rax, qword ptr [rbp - 112]
	lea rax, [rax + 8*rcx]
	mov qword ptr [rbp - 104], rax
	lea rax, [rdx + 4*rdx]
	mov qword ptr [rbp - 96], rax
	lea rax, [4*rax]
	add rax, r13
	mov qword ptr [rbp - 64], rax
	mov rsi, qword ptr [rbp - 80]
	add rsi, 28
	mov edx, 4
	mov rdi, r15
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rbp - 80], eax
	add r12, 4496
	mov edx, 4
	mov rdi, r15
	mov rsi, r12
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rbp - 88], eax
	mov r12, qword ptr [rbp - 96]
	lea rsi, [4*r12 + 12]
	add rsi, r13
	mov edx, 4
	mov rdi, r15
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rbp - 84], eax
	lea rsi, [4*r12 + 16]
	add rsi, r13
	mov edx, 4
	mov rdi, r15
	call memcpy_import
	mov r8d, dword ptr [rbp - 84]
	mov edi, dword ptr [rbp - 88]
	mov eax, dword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 104]
	mov esi, dword ptr [rbp - 80]
	mov dword ptr [rcx], esi
	mov dword ptr [rcx + 4], edi
	mov dword ptr [rcx + 8], r8d
	mov dword ptr [rcx + 12], eax
	mov rdx, qword ptr [rbp - 64]
	mov qword ptr [rcx + 16], rdx
	test esi, esi
	je .Lfb8d
	cmp edi, 100000
	ja .Lfb8d
	test r8d, r8d
	js .Lfb8d
	cmp eax, r8d
	setge cl
	cmp eax, 100001
	setl al
	and al, cl
	movzx eax, al
	and eax, 1
	add dword ptr [rbp - 52], eax
	jmp .Lfb8d
.Lff5d:
	mov r12, r15
	jmp .Lfba0
.Lff65:
	mov eax, dword ptr [rbp - 52]
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_game_statistic_value, . - get_game_statistic_value
.endif

// Stores a callback used to report changes of items.
.ifndef FROM_C_set_item_log_callback
	.section .text.set_item_log_callback,"ax",@progbits
	.globl set_item_log_callback
	.type set_item_log_callback,@function
set_item_log_callback:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	mov rsi, rdi
	lea rdi, [rip + game_objects_long_21a5f0]
	mov edx, 184
	call memcpy_import
	mov qword ptr [rip + game_objects_long_21a6a8], rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size set_item_log_callback, . - set_item_log_callback
.endif

// Returns the table of game functions used for items.
.ifndef FROM_C_get_item_game_functions
	.section .text.get_item_game_functions,"ax",@progbits
	.globl get_item_game_functions
	.type get_item_game_functions,@function
get_item_game_functions:
	push rbp
	mov rbp, rsp
	lea rax, [rip + game_objects_long_21a5f0]
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_item_game_functions, . - get_item_game_functions
.endif

// Returns the stored item report callback.
.ifndef FROM_C_get_item_log_callback
	.section .text.get_item_log_callback,"ax",@progbits
	.globl get_item_log_callback
	.type get_item_log_callback,@function
get_item_log_callback:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + game_objects_long_21a6a8]
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_item_log_callback, . - get_item_log_callback
.endif

// Returns the object only when a game check accepts it.
.ifndef FROM_C_get_valid_inventory_owner
	.section .text.get_valid_inventory_owner,"ax",@progbits
	.globl get_valid_inventory_owner
	.type get_valid_inventory_owner,@function
get_valid_inventory_owner:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rsi, qword ptr [rip + game_objects_long_21a5f0]
	lea rdi, [rbp - 16]
	mov edx, 8
	call memcpy_import
	mov rsi, qword ptr [rbp - 16]
	test rsi, rsi
	je .L12527
	add rsi, 156
	lea rdi, [rbp - 16]
	mov edx, 4
	call memcpy_import
	mov edi, dword ptr [rbp - 16]
	xor eax, eax
	test edi, edi
	je .L12529
	mov rcx, qword ptr [rip + game_objects_long_21a5f8]
	test rcx, rcx
	je .L12529
	call rcx
	test rax, rax
	je .L12527
	add rax, 24
	lea rdi, [rbp - 16]
	mov edx, 8
	mov rsi, rax
	call memcpy_import
	mov rax, qword ptr [rbp - 16]
	test rax, rax
	je .L12527
	mov rbx, rax
	lea rsi, [rax + 16]
	lea rdi, [rbp - 16]
	mov edx, 8
	call memcpy_import
	mov rsi, qword ptr [rbp - 16]
	test rsi, rsi
	je .L12527
	add rsi, 112
	lea rdi, [rbp - 16]
	mov edx, 8
	call memcpy_import
	mov rcx, qword ptr [rbp - 16]
	test rcx, rcx
	mov rax, rbx
	cmove rax, rcx
	jmp .L12529
.L12527:
	xor eax, eax
.L12529:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_valid_inventory_owner, . - get_valid_inventory_owner
.endif

// Queries an item of the player and tells whether its state differs from before.
.ifndef FROM_C_check_item_owned_state
	.section .text.check_item_owned_state,"ax",@progbits
	.globl check_item_owned_state
	.type check_item_owned_state,@function
check_item_owned_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	xor ebx, ebx
	test esi, esi
	je .L126c1
	cmp qword ptr [rip + game_objects_long_21a698], 0
	je .L126c1
	xor ebx, ebx
	test edi, edi
	je .L126c1
	mov rax, qword ptr [rip + game_objects_long_21a5f8]
	test rax, rax
	je .L126c1
	mov r13d, esi
	mov r12d, ecx
	mov ebx, edx
	call rax
	test rax, rax
	je .L126bf
	add rax, 24
	lea rdi, [rbp - 56]
	mov edx, 8
	mov rsi, rax
	call memcpy_import
	mov r14, qword ptr [rbp - 56]
	test r14, r14
	je .L126bf
	xorps xmm0, xmm0
	movaps xmmword ptr [rip + game_objects_block_21a6c0], xmm0
	movaps xmmword ptr [rip + game_objects_block_21a6b0], xmm0
	mov qword ptr [rip + game_objects_long_21a6d0], 0
	lea r15, [rip + game_objects_block_21a6b0]
	movabs rax, 4294967297
	mov qword ptr [rip + game_objects_long_21a6d8], rax
	movaps xmmword ptr [rip + game_objects_block_21a6e0], xmm0
	movaps xmmword ptr [rip + game_objects_block_21a6f0], xmm0
	movaps xmmword ptr [rip + game_objects_block_21a700], xmm0
	mov dword ptr [rip + game_objects_int_21a710], 0
	mov dword ptr [rip + game_objects_int_21a714], r13d
	mov qword ptr [rip + game_objects_long_21a718], 0
	mov dword ptr [rip + game_objects_int_21a720], r12d
	mov dword ptr [rip + game_objects_int_21a724], ebx
	mov dword ptr [rip + game_objects_int_21a728], 2703302912
	mov qword ptr [rip + game_objects_long_21a72c], 0
	mov dword ptr [rip + game_objects_int_21a734], 0
	lea r12, [rip + game_objects_data_21a740]
	xor ebx, ebx
	mov edx, 112
	mov rdi, r12
	xor esi, esi
	call memset
	mov dword ptr [rip + game_objects_int_21a7b0], 0
	lea r13, [rip + game_objects_int_21a7b0]
	mov rdi, qword ptr [rip + game_objects_long_21a680]
	call qword ptr [rip + game_objects_long_21a688]
	add r14, 400
	mov rdi, r13
	mov rsi, r14
	mov rdx, r15
	mov rcx, r12
	call qword ptr [rip + game_objects_long_21a698]
	mov rdi, qword ptr [rip + game_objects_long_21a680]
	call qword ptr [rip + game_objects_long_21a690]
	mov r14d, dword ptr [rip + game_objects_int_21a7b0]
	test r14d, r14d
	je .L126c1
	mov rsi, qword ptr [rip + game_objects_long_21a678]
	lea rdi, [rbp - 44]
	mov edx, 4
	call memcpy_import
	cmp r14d, dword ptr [rbp - 44]
	setne bl
	jmp .L126c1
.L126bf:
	xor ebx, ebx
.L126c1:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size check_item_owned_state, . - check_item_owned_state
.endif

// Looks up an item through game functions and copies its values out.
.ifndef FROM_C_read_item_record_values
	.section .text.read_item_record_values,"ax",@progbits
	.globl read_item_record_values
	.type read_item_record_values,@function
read_item_record_values:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	xor r15d, r15d
	mov dword ptr [rbp - 64], esi
	test esi, esi
	je .L128ef
	mov qword ptr [rbp - 80], rdx
	cmp qword ptr [rip + game_objects_long_21a6a0], 0
	je .L128ef
	xor r15d, r15d
	test edi, edi
	je .L128ef
	mov rax, qword ptr [rip + game_objects_long_21a5f8]
	test rax, rax
	je .L128ef
	call rax
	test rax, rax
	je .L128ec
	add rax, 24
	lea rdi, [rbp - 56]
	mov edx, 8
	mov rsi, rax
	call memcpy_import
	mov rbx, qword ptr [rbp - 56]
	test rbx, rbx
	je .L128ec
	lea rsi, [rbx + 952]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov r13, qword ptr [rbp - 56]
	test r13, r13
	je .L128ec
	lea rsi, [rbx + 948]
	lea rdi, [rbp - 56]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 56]
	test eax, eax
	je .L128ec
	cmp eax, 1024
	mov ecx, 1024
	cmovb ecx, eax
	add rbx, 8
	mov qword ptr [rbp - 72], rbx
	mov qword ptr [rbp - 96], rcx
	neg rcx
	mov qword ptr [rbp - 88], rcx
	mov r15b, 1
	mov r12d, 1
	lea r14, [rbp - 56]
	jmp .L127f3
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L127d0:
	cmp r12, qword ptr [rbp - 96]
	setb r15b
	add r13, 8
	mov rax, qword ptr [rbp - 88]
	add rax, r12
	inc rax
	inc r12
	cmp rax, 1
	je .L128ef
.L127f3:
	mov edx, 8
	mov rdi, r14
	mov rsi, r13
	call memcpy_import
	mov rbx, qword ptr [rbp - 56]
	test rbx, rbx
	je .L127d0
	lea rsi, [rbx + 56]
	mov edx, 8
	mov rdi, r14
	call memcpy_import
	mov rsi, qword ptr [rbp - 56]
	test rsi, rsi
	je .L127d0
	add rsi, 8
	mov edx, 4
	mov rdi, r14
	call memcpy_import
	mov eax, dword ptr [rbp - 64]
	cmp dword ptr [rbp - 56], eax
	jne .L127d0
	lea rsi, [rbx + 72]
	mov edx, 8
	mov rdi, r14
	call memcpy_import
	mov rax, qword ptr [rbp - 56]
	cmp rax, qword ptr [rip + game_objects_long_21a6a0]
	jne .L127d0
	lea rsi, [rbx + 88]
	mov edx, 4
	mov rdi, r14
	call memcpy_import
	mov eax, dword ptr [rbp - 56]
	mov dword ptr [rbp - 60], eax
	mov edx, 4
	mov rdi, r14
	mov rsi, qword ptr [rbp - 72]
	call memcpy_import
	mov eax, dword ptr [rbp - 60]
	cmp eax, dword ptr [rbp - 56]
	jne .L127d0
	lea rsi, [rbx + 92]
	mov edx, 4
	mov rdi, r14
	call memcpy_import
	cmp dword ptr [rbp - 56], 0
	jne .L127d0
	add rbx, 32
	lea rdi, [rbp - 56]
	mov edx, 16
	mov rsi, rbx
	call memcpy_import
	mov rax, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 48]
	mov rdx, rax
	shr rdx, 32
	mov rsi, qword ptr [rbp - 80]
	mov dword ptr [rsi], edx
	mov dword ptr [rsi + 4], eax
	mov rax, rcx
	shr rax, 32
	mov dword ptr [rsi + 8], eax
	mov dword ptr [rsi + 12], ecx
	jmp .L128ef
.L128ec:
	xor r15d, r15d
.L128ef:
	and r15b, 1
	mov eax, r15d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size read_item_record_values, . - read_item_record_values
.endif

// Initializes a request record for an item and fills it through a callback.
.ifndef FROM_C_build_item_request_header
	.section .text.build_item_request_header,"ax",@progbits
	.globl build_item_request_header
	.type build_item_request_header,@function
build_item_request_header:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rax, rsi
	mov rbx, rdi
	mov qword ptr [rdi], 4
	lea rsi, [rdi + 16]
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 16], xmm0
	movups xmmword ptr [rdi + 32], xmm0
	movups xmmword ptr [rdi + 48], xmm0
	movups xmmword ptr [rdi + 64], xmm0
	movups xmmword ptr [rdi + 80], xmm0
	movups xmmword ptr [rdi + 96], xmm0
	movups xmmword ptr [rdi + 112], xmm0
	movups xmmword ptr [rdi + 128], xmm0
	movups xmmword ptr [rdi + 144], xmm0
	movups xmmword ptr [rdi + 160], xmm0
	movups xmmword ptr [rdi + 176], xmm0
	movups xmmword ptr [rdi + 192], xmm0
	movups xmmword ptr [rdi + 208], xmm0
	movups xmmword ptr [rdi + 224], xmm0
	mov qword ptr [rdi + 8], rsi
	xor r14d, r14d
	mov rdi, rdx
	mov esi, ecx
	mov rdx, r8
	mov rcx, rbx
	mov r8, r9
	xor r9d, r9d
	call rax
	test al, al
	je .L129b0
	cmp qword ptr [rbx + 8], 0
	je .L129b0
	mov eax, dword ptr [rbx + 4]
	test eax, eax
	je .L129ad
	cmp eax, 65
	setb r14b
	jmp .L129b0
.L129ad:
	xor r14d, r14d
.L129b0:
	mov byte ptr [rbx + 240], r14b
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size build_item_request_header, . - build_item_request_header
.endif

// Frees the record's buffer when it is not the built-in one.
.ifndef FROM_C_free_item_request_buffer
	.section .text.free_item_request_buffer,"ax",@progbits
	.globl free_item_request_buffer
	.type free_item_request_buffer,@function
free_item_request_buffer:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	mov rdi, qword ptr [rdi + 8]
	test rdi, rdi
	je .L129e0
	add rax, 16
	cmp rdi, rax
	je .L129e0
	pop rbp
	jmp qword ptr [rip + game_objects_long_21a670]
.L129e0:
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size free_item_request_buffer, . - free_item_request_buffer
.endif

// Forwards a lookup of an item number to the game.
.ifndef FROM_C_call_game_item_lookup
	.section .text.call_game_item_lookup,"ax",@progbits
	.globl call_game_item_lookup
	.type call_game_item_lookup,@function
call_game_item_lookup:
	push rbp
	mov rbp, rsp
	mov edx, esi
	mov rax, qword ptr [rip + game_objects_long_21a620]
	xor esi, esi
	xor ecx, ecx
	pop rbp
	jmp rax
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size call_game_item_lookup, . - call_game_item_lookup
.endif

// Builds an event record for an item, sends it and destroys it.
.ifndef FROM_C_submit_item_event
	.section .text.submit_item_event,"ax",@progbits
	.globl submit_item_event
	.type submit_item_event,@function
submit_item_event:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r14d, r8d
	mov r15, rcx
	mov qword ptr [rbp - 56], rdx
	mov dword ptr [rbp - 44], esi
	mov qword ptr [rbp - 64], rdi
	lea rbx, [rip + game_objects_data_21a7c0]
	mov edx, 512
	mov rdi, rbx
	xor esi, esi
	call memset
	mov r13, qword ptr [rip + game_objects_long_21a650]
	mov r12d, dword ptr [r15 + 48]
	mov rsi, qword ptr [rip + game_objects_long_21a668]
	lea rdi, [rbp - 96]
	mov edx, 16
	call memcpy_import
	movaps xmm0, xmmword ptr [rbp - 96]
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmm0, xmmword ptr [rbp - 80]
	movups xmmword ptr [rsp + 8], xmm0
	mov dword ptr [rsp], r14d
	mov dword ptr [rsp + 32], 1
	mov qword ptr [rsp + 24], 0
	mov rdi, rbx
	mov esi, dword ptr [rbp - 44]
	mov rdx, qword ptr [rbp - 56]
	mov rcx, r15
	mov r8d, r12d
	xor r9d, r9d
	call r13
	mov rdi, qword ptr [rbp - 64]
	mov rsi, rbx
	xor edx, edx
	call qword ptr [rip + game_objects_long_21a658]
	mov rdi, rbx
	call qword ptr [rip + game_objects_long_21a660]
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size submit_item_event, . - submit_item_event
.endif

// Fills a request record and passes it to the game, returning success.
.ifndef FROM_C_send_item_change_request
	.section .text.send_item_change_request,"ax",@progbits
	.globl send_item_change_request
	.type send_item_change_request,@function
send_item_change_request:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rax, qword ptr [rip + game_objects_long_21a648]
	movups xmm0, xmmword ptr [rdx]
	mov qword ptr [rip + game_objects_long_21a9c0], rax
	lea rax, [rip + game_objects_long_21a9c0]
	mov qword ptr [rip + game_objects_long_21a9c8], 0
	mov dword ptr [rip + game_objects_int_21a9d0], r8d
	mov dword ptr [rip + game_objects_int_21a9d4], 0
	movups xmmword ptr [rip + game_objects_block_21a9d8], xmm0
	mov qword ptr [rip + game_objects_long_21a9e8], rcx
	mov dword ptr [rip + game_objects_int_21a9f0], esi
	mov dword ptr [rip + game_objects_int_21a9f4], 0
	mov qword ptr [rip + game_objects_long_21a9f8], 0
	mov rsi, rax
	xor edx, edx
	call qword ptr [rip + game_objects_long_21a640]
	test al, al
	setne al
	add rsp, 16
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size send_item_change_request, . - send_item_change_request
.endif

// Tries the game's add function for an item and falls back to a second one.
.ifndef FROM_C_apply_item_to_target
	.section .text.apply_item_to_target,"ax",@progbits
	.globl apply_item_to_target
	.type apply_item_to_target,@function
apply_item_to_target:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15d, edx
	mov rbx, rsi
	mov r14, rdi
	add rsi, 364
	lea rdi, [rbp - 28]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 28]
	test eax, eax
	je .L12b9a
	test r15b, r15b
	je .L12b9a
	mov rdi, r14
	mov rsi, rbx
	call qword ptr [rip + game_objects_long_21a628]
	mov ecx, eax
	mov al, 1
	test cl, cl
	jne .L12bb2
	jmp .L12b9e
.L12b9a:
	test eax, eax
	je .L12ba7
.L12b9e:
	mov rdi, rbx
	call qword ptr [rip + game_objects_long_21a630]
.L12ba7:
	mov rdi, rbx
	call qword ptr [rip + game_objects_long_21a638]
	xor eax, eax
.L12bb2:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	.size apply_item_to_target, . - apply_item_to_target
.endif

// Checks an item and fills a status record saying whether it can be given.
.ifndef FROM_C_describe_inventory_item
	.section .text.describe_inventory_item,"ax",@progbits
	.globl describe_inventory_item
	.type describe_inventory_item,@function
describe_inventory_item:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdx
	mov r14, rsi
	mov r15d, edi
	call get_item_game_functions
	mov rdi, qword ptr [rax + 40]
	mov esi, r15d
	mov rdx, r14
	mov rcx, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp .L12c00
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.globl inside_12c00
inside_12c00:
.L12c00:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 256
	mov rbx, rcx
	mov r14, rdx
	mov r15d, esi
	mov r12, rdi
	xorps xmm0, xmm0
	movups xmmword ptr [rcx + 208], xmm0
	movups xmmword ptr [rcx + 192], xmm0
	movups xmmword ptr [rcx + 176], xmm0
	movups xmmword ptr [rcx + 160], xmm0
	movups xmmword ptr [rcx + 144], xmm0
	movups xmmword ptr [rcx + 128], xmm0
	movups xmmword ptr [rcx + 112], xmm0
	movups xmmword ptr [rcx + 96], xmm0
	movups xmmword ptr [rcx + 80], xmm0
	movups xmmword ptr [rcx + 64], xmm0
	movups xmmword ptr [rcx + 48], xmm0
	movups xmmword ptr [rcx + 32], xmm0
	movups xmmword ptr [rcx + 16], xmm0
	movups xmmword ptr [rcx], xmm0
	mov qword ptr [rcx + 224], 0
	call get_item_game_functions
	mov rcx, rax
	lea rdx, [r14 - 1]
	mov eax, 1
	cmp rdx, 2147483646
	ja .L12d87
	cmp r15d, 2084597891
	je .L12d87
	test r15d, r15d
	je .L12d87
	cmp qword ptr [rcx], 0
	je .L12d87
	call get_valid_inventory_owner
	test rax, rax
	je .L12d82
	lea rdi, [rbp - 280]
	mov rsi, r12
	mov rdx, rax
	mov ecx, r15d
	mov r8, r14
	xor r9d, r9d
	call build_item_request_header
	cmp byte ptr [rbp - 40], 0
	.byte 0x0f,0x84,0x7d,0x00,0x00,0x00
	mov eax, dword ptr [rbp - 276]
	test eax, eax
	je .L12d63
	mov rcx, qword ptr [rbp - 272]
	xor edx, edx
	jmp .L12d0c
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L12d00:
	inc rdx
	add rcx, 56
	cmp rdx, rax
	jae .L12d63
.L12d0c:
	mov esi, dword ptr [rbx + 224]
	cmp rsi, 4
	jae .L12d63
	cmp dword ptr [rcx + 48], 0
	je .L12d00
	cmp qword ptr [rcx], 0
	je .L12d00
	cmp qword ptr [rcx + 8], 0
	je .L12d00
	cmp qword ptr [rcx + 32], 0
	js .L12d00
	lea edi, [rsi + 1]
	mov dword ptr [rbx + 224], edi
	imul rsi, rsi, 56
	mov rdi, qword ptr [rcx + 48]
	mov qword ptr [rbx + rsi + 48], rdi
	movups xmm0, xmmword ptr [rcx]
	movups xmm1, xmmword ptr [rcx + 16]
	movups xmm2, xmmword ptr [rcx + 32]
	movups xmmword ptr [rbx + rsi + 32], xmm2
	movups xmmword ptr [rbx + rsi + 16], xmm1
	movups xmmword ptr [rbx + rsi], xmm0
	jmp .L12d00
.L12d63:
	xor eax, eax
	cmp dword ptr [rbx + 224], 0
	sete al
	lea ebx, [rax + 2*rax]
	lea rdi, [rbp - 280]
	call free_item_request_buffer
	mov eax, ebx
	jmp .L12d87
.L12d82:
	mov eax, 2
.L12d87:
	add rsp, 256
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size describe_inventory_item, . - describe_inventory_item
.endif

// Passes an item description request on.
.ifndef FROM_C_forward_item_description
	.section .text.forward_item_description,"ax",@progbits
	.globl forward_item_description
	.type forward_item_description,@function
forward_item_description:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdx
	mov r14, rsi
	mov r15d, edi
	call get_item_game_functions
	mov rdi, qword ptr [rax + 32]
	mov esi, r15d
	mov rdx, r14
	mov rcx, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp inside_12c00
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size forward_item_description, . - forward_item_description
.endif

// Gives an item and reports the outcome through the log callback.
.ifndef FROM_C_give_item_and_report
	.section .text.give_item_and_report,"ax",@progbits
	.globl give_item_and_report
	.type give_item_and_report,@function
give_item_and_report:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 104
	mov r14d, edi
	xor ecx, ecx
	call change_inventory_item
	mov ebx, eax
	call get_item_log_callback
	test rax, rax
	je .L12e3f
	movsxd rax, ebx
	lea rcx, [rip + game_objects_pointer_1bde70]
	mov r9, qword ptr [rcx + 8*rax]
	lea rdx, [rip + aItem08xSS]
	lea r8, [rip + aAdd]
	lea r15, [rbp - 128]
	mov esi, 96
	mov rdi, r15
	mov ecx, r14d
	xor eax, eax
	call measure_text_length_import
	call get_item_log_callback
	mov rdi, r15
	call rax
.L12e3f:
	mov eax, ebx
	add rsp, 104
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size give_item_and_report, . - give_item_and_report
.endif

// Gives or removes an item of an inventory and returns a result code.
.ifndef FROM_C_change_inventory_item
	.section .text.change_inventory_item,"ax",@progbits
	.globl change_inventory_item
	.type change_inventory_item,@function
change_inventory_item:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 488
	mov ebx, ecx
	mov eax, dword ptr [rdx + 224]
	lea ecx, [rax - 5]
	mov r13d, 1
	cmp ecx, -4
	jb .L130e3
	mov r14, rdx
	mov r15, qword ptr [rdx + 32]
	cmp r15, 2147483647
	ja .L130e3
	mov r12d, edi
	cmp eax, 1
	jne .L12edf
.L12e9a:
	mov dword ptr [rbp - 48], esi
.L12e9d:
	call get_item_game_functions
	mov ecx, ebx
	xor cl, 1
	movzx ecx, cl
	mov rdi, qword ptr [rax + 8*rcx + 32]
	cmp r15, 1
	adc r15, 0
	lea rcx, [rbp - 528]
	mov esi, r12d
	mov rdx, r15
	call inside_12c00
	test eax, eax
	je .L12f32
	cmp eax, 3
	mov r13d, 4
	cmovne r13d, eax
	jmp .L130e3
.L12edf:
	mov rcx, qword ptr [r14 + 88]
	cmp rcx, 2147483647
	ja .L130e3
	add r15, rcx
	cmp eax, 2
	je .L12e9a
	mov rcx, qword ptr [r14 + 144]
	cmp rcx, 2147483647
	ja .L130e3
	add r15, rcx
	cmp eax, 3
	je .L12e9a
	mov rax, qword ptr [r14 + 200]
	cmp rax, 2147483647
	ja .L130e3
	mov dword ptr [rbp - 48], esi
	add r15, rax
	jmp .L12e9d
.L12f32:
	lea rdi, [rbp - 296]
	lea rsi, [rbp - 528]
	mov edx, 232
	call memcpy_import
	mov eax, dword ptr [r14 + 224]
	test rax, rax
	je .L13026
	mov ecx, dword ptr [rbp - 72]
	imul rdx, rcx, 56
	xor esi, esi
	xor edi, edi
.L12f65:
	test ecx, ecx
	je .L130f8
	imul r9, rsi, 56
	lea r8, [r14 + r9]
	add r9, r14
	add r9, 48
	xor r10d, r10d
	jmp .L12f99
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12f90:
	add r10, 56
	cmp rdx, r10
	je .L13016
.L12f99:
	test bl, bl
	je .L12fc0
	mov r11, qword ptr [rbp + r10 - 280]
	cmp r11, qword ptr [r9 - 32]
	jne .L12f90
	mov r15, qword ptr [rbp + r10 - 272]
	cmp r15, qword ptr [r9 - 24]
	jne .L12f90
	or r15, r11
	jne .L12fe8
	jmp .L12f90
.L12fc0:
	mov r11, qword ptr [rbp + r10 - 296]
	cmp r11, qword ptr [r8]
	jne .L12f90
	mov r11, qword ptr [r8 + 8]
	cmp qword ptr [rbp + r10 - 288], r11
	jne .L12f90
	mov r11d, dword ptr [rbp + r10 - 248]
	cmp r11d, dword ptr [r9]
	jne .L12f90
.L12fe8:
	mov r11, qword ptr [r9 - 16]
	test r11, r11
	jle .L12f90
	mov r15, qword ptr [rbp + r10 - 264]
	sub r15, r11
	jl .L12f90
	mov qword ptr [rbp + r10 - 264], r15
	inc rsi
	cmp rsi, rax
	setae dil
	jne .L12f65
.L13016:
	mov r13d, 4
	test dil, 1
	je .L130e3
.L13026:
	call get_valid_inventory_owner
	mov r13d, 5
	test rax, rax
	je .L130e3
	mov r15, rax
	mov rdi, rax
	mov esi, dword ptr [rbp - 48]
	call call_game_item_lookup
	mov qword ptr [rbp - 56], rax
	test rax, rax
	je .L130e3
	cmp dword ptr [r14 + 224], 0
	je .L130c9
	mov qword ptr [rbp - 64], r15
	lea r15, [r14 + 16]
	mov byte ptr [rbp - 41], 1
	xor r13d, r13d
	jmp .L1309d
.L13070:
	lea rax, [r15 - 16]
	mov rdi, qword ptr [rbp - 56]
	mov esi, r12d
	mov rdx, rcx
	mov rcx, rax
	mov r8d, dword ptr [rbp - 48]
	call submit_item_event
.L1308a:
	inc r13
	mov eax, dword ptr [r14 + 224]
	add r15, 56
	cmp r13, rax
	jae .L130bd
.L1309d:
	mov rcx, qword ptr [r15 + 16]
	test bl, bl
	je .L13070
	mov rdi, qword ptr [rbp - 56]
	mov esi, r12d
	mov rdx, r15
	mov r8d, dword ptr [rbp - 48]
	call send_item_change_request
	and byte ptr [rbp - 41], al
	jmp .L1308a
.L130bd:
	movzx eax, byte ptr [rbp - 41]
	and al, 1
	mov r15, qword ptr [rbp - 64]
	jmp .L130cb
.L130c9:
	mov al, 1
.L130cb:
	movzx edx, al
	mov rdi, r15
	mov rsi, qword ptr [rbp - 56]
	call apply_item_to_target
	xor al, 1
	movzx eax, al
	lea r13d, [rax + 4*rax]
.L130e3:
	mov eax, r13d
	add rsp, 488
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L130f8:
	mov r13d, 4
	jmp .L130e3
	.size change_inventory_item, . - change_inventory_item
.endif

// Removes an item and reports the outcome through the log callback.
.ifndef FROM_C_remove_item_and_report
	.section .text.remove_item_and_report,"ax",@progbits
	.globl remove_item_and_report
	.type remove_item_and_report,@function
remove_item_and_report:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 104
	mov r14d, edi
	mov ecx, 1
	call change_inventory_item
	mov ebx, eax
	call get_item_log_callback
	test rax, rax
	je .L13162
	movsxd rax, ebx
	lea rcx, [rip + game_objects_pointer_1bde70]
	mov r9, qword ptr [rcx + 8*rax]
	lea rdx, [rip + aItem08xSS]
	lea r8, [rip + aRemove]
	lea r15, [rbp - 128]
	mov esi, 96
	mov rdi, r15
	mov ecx, r14d
	xor eax, eax
	call measure_text_length_import
	call get_item_log_callback
	mov rdi, r15
	call rax
.L13162:
	mov eax, ebx
	add rsp, 104
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size remove_item_and_report, . - remove_item_and_report
.endif

// Unsure: stores a block of game functions after a stack check.
.ifndef FROM_C_set_game_resource_functions
	.section .text.set_game_resource_functions,"ax",@progbits
	.globl set_game_resource_functions
	.type set_game_resource_functions,@function
set_game_resource_functions:
	push rbp
	mov rbp, rsp
	mov rsi, rdi
	lea rdi, [rip + game_objects_long_21d2f0]
	mov edx, 136
	pop rbp
	jmp memcpy_import
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size set_game_resource_functions, . - set_game_resource_functions
.endif

// Checks an asset request by name and starts loading it, reporting a status code.
.ifndef FROM_C_request_streamed_asset
	.section .text.request_streamed_asset,"ax",@progbits
	.globl request_streamed_asset
	.type request_streamed_asset,@function
request_streamed_asset:
	xorps xmm0, xmm0
	movups xmmword ptr [rsi + 32], xmm0
	movups xmmword ptr [rsi + 16], xmm0
	movups xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 48], 0
	mov rax, qword ptr [rdi + 16]
	movups xmm0, xmmword ptr [rdi + 16]
	movups xmmword ptr [rsi + 24], xmm0
	mov ecx, eax
	shl ecx, 4
	movzx ecx, cl
	shr rax, 32
	and eax, 15
	or eax, ecx
	mov dword ptr [rsi + 12], eax
	mov ecx, dword ptr [rdi + 8]
	mov eax, 4
	test cl, cl
	je .L18633
	and ecx, 7936
	cmp ecx, 7936
	jne .L18633
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rbx, rdi
	mov rax, qword ptr [rdi]
	movzx ecx, byte ptr [rax]
	test cl, cl
	mov qword ptr [rbp - 56], rsi
	je .L182c4
	xor r14d, r14d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L181d0:
	cmp cl, 46
	cmove r14, rax
	movzx ecx, byte ptr [rax + 1]
	inc rax
	test cl, cl
	jne .L181d0
	test r14, r14
	je .L182c4
	cmp byte ptr [r14 + 1], 122
	jne .L182c4
	cmp byte ptr [r14 + 2], 0
	je .L182c4
	mov r15d, edx
	add r14, 2
	lea rsi, [rip + aDr]
	mov rdi, r14
	call strcmp
	mov r12b, 1
	test eax, eax
	je .L182a9
	lea rsi, [rip + aDd]
	mov rdi, r14
	call strcmp
	test eax, eax
	je .L182a9
	lea rsi, [rip + aFt]
	mov rdi, r14
	call strcmp
	test eax, eax
	je .L182a9
	lea rsi, [rip + aTd]
	mov rdi, r14
	call strcmp
	test eax, eax
	je .L182a9
	lea rsi, [rip + aPt]
	mov rdi, r14
	call strcmp
	test eax, eax
	je .L182a9
	lea rsi, [rip + aBdr]
	mov rdi, r14
	call strcmp
	test eax, eax
	je .L182a9
	lea rsi, [rip + aBdd]
	mov rdi, r14
	call strcmp
	test eax, eax
	je .L182a9
	lea rsi, [rip + aBft]
	mov rdi, r14
	call strcmp
	test eax, eax
	sete r12b
.L182a9:
	test r12b, r12b
	mov edx, r15d
	je .L182c4
	mov rcx, qword ptr [rbx + 16]
	mov eax, 8
	shr rcx, 36
	jne .L18625
.L182c4:
	mov dword ptr [rbp - 60], edx
	mov rsi, qword ptr [rip + game_objects_long_21d2f0]
	test rsi, rsi
	je .L182e7
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r15, qword ptr [rbp - 48]
	jmp .L182ea
.L182e7:
	xor r15d, r15d
.L182ea:
	movabs r13, 140737488289792
	lea rax, [r15 - 65536]
	shr rax, 16
	xor r14d, r14d
	cmp rax, 2147483647
	cmovae r15, r14
	mov rsi, qword ptr [rip + game_objects_long_21d308]
	test rsi, rsi
	je .L1832a
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 48]
.L1832a:
	lea rax, [r14 - 65536]
	xor r12d, r12d
	cmp rax, r13
	cmovae r14, r12
	mov rsi, qword ptr [rip + game_objects_long_21d310]
	test rsi, rsi
	je .L18359
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
.L18359:
	lea rcx, [r12 - 65536]
	xor eax, eax
	cmp rcx, r13
	cmovae r12, rax
	mov rsi, qword ptr [rip + game_objects_long_21d318]
	test rsi, rsi
	je .L18388
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
.L18388:
	lea rcx, [rax - 65536]
	xor edx, edx
	cmp rcx, r13
	cmovb rdx, rax
	mov eax, 2
	test r15, r15
	je .L18625
	test r14, r14
	je .L18625
	test r12, r12
	je .L18625
	test rdx, rdx
	je .L18625
	cmp qword ptr [rip + game_objects_long_21d2f8], 0
	je .L18625
	cmp qword ptr [rip + game_objects_long_21d300], 0
	je .L18625
	mov qword ptr [rbp - 80], rdx
	mov qword ptr [rbp - 72], r14
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r15
	call memcpy_import
	mov r13, qword ptr [rbp - 48]
	lea rax, [rip + return_two_stub]
	mov qword ptr [rbp - 88], rax
	lea r14, [rip + game_objects_data_21d3a0]
	cmp r13, r14
	jne .L185a2
.L18415:
	mov rsi, qword ptr [rbx]
	mov rdi, r15
	mov edx, 1
	mov ecx, 255
	call qword ptr [rip + game_objects_long_21d2f8]
	mov r13d, eax
	movzx r14d, r13w
	mov eax, 3
	cmp r14d, 65535
	je .L18625
	lea rsi, [r15 + 10152]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	cmp r14d, dword ptr [rbp - 48]
	jae .L18620
	mov eax, r13d
	shr eax, 7
	and eax, 504
	lea rsi, [r15 + rax]
	add rsi, 9640
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rcx, qword ptr [rbp - 48]
	lea rax, [rcx - 65536]
	movabs rdx, 140737488289792
	cmp rax, rdx
	mov rdx, qword ptr [rbp - 56]
	mov eax, 3
	jae .L18625
	and r13d, 1023
	shl r13d, 4
	lea eax, [r13 + 2*r13]
	lea r13, [rcx + rax]
	mov dword ptr [rdx], r14d
	lea rsi, [rcx + rax]
	add rsi, 32
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	cmp rax, qword ptr [rbx]
	je .L184ef
	mov rdi, r13
	mov rsi, rbx
	call read_asset_store_pointer
.L184ef:
	mov rdi, r15
	mov esi, r14d
	mov rdx, r13
	mov rcx, rbx
	call resolve_asset_type_index
	mov r13d, eax
	mov eax, 5
	cmp r13d, 254
	ja .L18625
	lea edi, [8*r13]
	add rdi, qword ptr [rip + game_objects_long_21d300]
	call validate_asset_pointer
	test rax, rax
	je .L18634
	mov rbx, rax
	lea rsi, [rax + 44]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	mov dword ptr [rcx + 16], eax
	mov dword ptr [rcx + 48], r13d
	cmp qword ptr [rip + game_objects_long_21d348], 0
	je .L1863b
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov esi, 232
	add rsi, qword ptr [rbp - 48]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rcx, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 48]
	cmp rax, qword ptr [rip + game_objects_long_21d348]
	sete al
	jmp .L1863d
.L185a2:
	lea rax, [r13 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L18619
	cmp qword ptr [rip + game_objects_long_21d320], 0
	je .L18619
	lea rsi, [r13 + 392]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	cmp rax, qword ptr [rip + game_objects_long_21d320]
	jne .L18619
	add r13, -32
	lea rdi, [rip + game_objects_data_21d380]
	mov edx, 1080
	mov rsi, r13
	call memcpy_import
	lea rdi, [rip + game_objects_data_21d528]
	lea rsi, [rbp - 88]
	mov edx, 8
	call memcpy_import
	xchg qword ptr [r15], r14
	jmp .L18415
.L18619:
	mov eax, 2
	jmp .L18625
.L18620:
	mov eax, 3
.L18625:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L18633:
	ret
.L18634:
	mov eax, 5
	jmp .L18625
.L1863b:
	xor eax, eax
.L1863d:
	mov byte ptr [rcx + 52], al
	cmp qword ptr [rip + game_objects_long_21d360], 0
	je .L18686
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov esi, 232
	add rsi, qword ptr [rbp - 48]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rcx, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 48]
	cmp rax, qword ptr [rip + game_objects_long_21d360]
	sete dl
	jmp .L18688
.L18686:
	xor edx, edx
.L18688:
	mov eax, 5
	mov byte ptr [rcx + 53], dl
	mov edx, dword ptr [rcx + 16]
	test edx, edx
	je .L1869c
	cmp edx, dword ptr [rcx + 12]
	jne .L18625
.L1869c:
	mov rdi, r15
	mov rsi, rbx
	mov edx, r14d
	call lookup_asset_slot_id
	mov r13d, eax
	cmp eax, 4194303
	jne .L186ef
	cmp byte ptr [rbp - 60], 0
	je .L186ef
	mov rdi, rbx
	mov esi, r14d
	mov r13, qword ptr [rbp - 56]
	mov rdx, r13
	call register_asset_file
	test eax, eax
	jne .L18625
	mov rdi, r15
	mov rsi, rbx
	mov edx, r14d
	call lookup_asset_slot_id
	cmp eax, 4194303
	setne byte ptr [r13 + 45]
	mov r13, rax
.L186ef:
	mov eax, 6
	cmp r13d, 4194303
	je .L18625
	add rbx, 8
	lea rdi, [rbp - 48]
	mov edx, 4
	mov rsi, rbx
	call memcpy_import
	add r13d, dword ptr [rbp - 48]
	and r13d, 268435455
	mov r15d, r14d
	mov r14, qword ptr [rbp - 56]
	mov dword ptr [r14 + 4], r13d
	lea rbx, [r12 + 4*r13]
	lea rdi, [rbp - 48]
	mov edx, 4
	mov rsi, rbx
	call memcpy_import
	mov rcx, r14
	mov r14d, r15d
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rcx + 8], eax
	cmp eax, r15d
	jne .L18765
	xor eax, eax
	cmp byte ptr [rcx + 45], 0
	cmovne r14d, eax
	mov dword ptr [rcx + 8], r14d
	jmp .L18625
.L18765:
	cmp ax, -1
	jne .L18775
	mov eax, 6
	jmp .L18625
.L18775:
	mov rdi, qword ptr [rbp - 80]
	mov esi, r13d
	call test_asset_type_bit
	mov rdx, qword ptr [rbp - 56]
	test al, al
	mov ecx, dword ptr [rbp - 60]
	mov eax, 6
	je .L18625
	movzx ecx, cl
	mov rdi, qword ptr [rbp - 72]
	mov esi, r13d
	call advance_asset_loading
	mov ecx, eax
	mov eax, 1
	test cl, cl
	je .L18625
	xchg dword ptr [rbx], r14d
	xor eax, eax
	jmp .L18625
	nop dword ptr [rax]
	.size request_streamed_asset, . - request_streamed_asset
.endif

// Returns a pointer only when it lies in a sane address range.
.ifndef FROM_C_validate_asset_pointer
	.section .text.validate_asset_pointer,"ax",@progbits
	.globl validate_asset_pointer
	.type validate_asset_pointer,@function
validate_asset_pointer:
	test rdi, rdi
	je .L187e9
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rsi, rdi
	lea rdi, [rbp - 8]
	mov edx, 8
	call memcpy_import
	mov rcx, qword ptr [rbp - 8]
	add rsp, 16
	pop rbp
	jmp .L187eb
.L187e9:
	xor ecx, ecx
.L187eb:
	lea rdx, [rcx - 65536]
	shr rdx, 16
	xor eax, eax
	cmp rdx, 2147483647
	cmovb rax, rcx
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size validate_asset_pointer, . - validate_asset_pointer
.endif

// Unsure: reads a value through a stack-checked helper.
.ifndef FROM_C_read_asset_store_pointer
	.section .text.read_asset_store_pointer,"ax",@progbits
	.globl read_asset_store_pointer
	.type read_asset_store_pointer,@function
read_asset_store_pointer:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	mov dword ptr [rbp - 40], 943936338
	mov eax, dword ptr [rsi + 8]
	mov dword ptr [rbp - 36], eax
	movups xmm0, xmmword ptr [rsi + 16]
	movups xmmword ptr [rbp - 32], xmm0
	mov rax, qword ptr [rsi + 32]
	mov qword ptr [rbp - 16], rax
	mov rax, qword ptr [rsi]
	mov qword ptr [rbp - 8], rax
	lea rsi, [rbp - 40]
	mov edx, 40
	call memcpy_import
	add rsp, 48
	pop rbp
	ret
	.size read_asset_store_pointer, . - read_asset_store_pointer
.endif

// Takes the extension of a name and finds the matching asset store index.
.ifndef FROM_C_resolve_asset_type_index
	.section .text.resolve_asset_type_index,"ax",@progbits
	.globl resolve_asset_type_index
	.type resolve_asset_type_index,@function
resolve_asset_type_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov ebx, esi
	mov r14, rdi
	mov rax, qword ptr [rcx]
	movzx esi, byte ptr [rax]
	test sil, sil
	je .L188e8
	xor r12d, r12d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L18880:
	cmp sil, 46
	cmove r12, rax
	movzx esi, byte ptr [rax + 1]
	inc rax
	test sil, sil
	jne .L18880
	test r12, r12
	je .L188e8
	cmp byte ptr [r12 + 1], 122
	jne .L188e8
	cmp byte ptr [r12 + 2], 0
	je .L188e8
	mov qword ptr [rbp - 56], rcx
	movaps xmm0, xmmword ptr [rip + game_objects_block_16c330]
	movaps xmmword ptr [rbp - 80], xmm0
	mov r13, rdx
	lea r15, [rdx + 40]
	lea rdi, [rbp - 48]
	mov edx, 1
	mov rsi, r15
	call memcpy_import
	cmp byte ptr [rbp - 48], -1
	jne .L188e8
	add r12, 2
	mov rdi, r12
	call strlen
	cmp rax, 13
	jb .L18927
.L188e8:
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov esi, 696
	add rsi, qword ptr [rbp - 48]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rdi, r14
	mov esi, ebx
	call qword ptr [rbp - 48]
.L18918:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L18927:
	mov rdi, r12
	call strlen
	lea rdx, [rax + 1]
	lea rdi, [rbp - 77]
	mov rsi, r12
	call memcpy_import
	lea rax, [rbp - 80]
	mov qword ptr [r13 + 32], rax
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov esi, 696
	add rsi, qword ptr [rbp - 48]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rdi, r14
	mov esi, ebx
	call qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	mov rcx, qword ptr [rcx]
	mov qword ptr [r13 + 32], rcx
	cmp eax, 254
	ja .L18918
	mov byte ptr [r15], al
	jmp .L18918
	.byte 0x66,0x90
	.size resolve_asset_type_index, . - resolve_asset_type_index
.endif

// Asks a store for the slot number of a hashed name.
.ifndef FROM_C_lookup_asset_slot_id
	.section .text.lookup_asset_slot_id,"ax",@progbits
	.globl lookup_asset_slot_id
	.type lookup_asset_slot_id,@function
lookup_asset_slot_id:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov r15d, edx
	mov rbx, rsi
	mov r12, rdi
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r12
	call memcpy_import
	mov esi, 680
	add rsi, qword ptr [rbp - 48]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rdi, r12
	mov esi, r15d
	call qword ptr [rbp - 48]
	mov r14d, eax
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r12
	call memcpy_import
	mov esi, 688
	add rsi, qword ptr [rbp - 48]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rdi, r12
	mov esi, r15d
	call qword ptr [rbp - 48]
	mov r15, rax
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov rsi, qword ptr [rbp - 48]
	add rsi, -21
	lea rdi, [rbp - 48]
	mov edx, 1
	call memcpy_import
	movzx eax, byte ptr [rbp - 48]
	and eax, 1
	lea ecx, [rax + 3]
	mov dword ptr [rbp - 48], ecx
	mov dword ptr [rbp - 44], 0
	test eax, eax
	mov eax, r14d
	cmovne rax, r15
	mov qword ptr [rbp - 40], rax
	lea rdi, [rbp - 56]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov rsi, qword ptr [rbp - 56]
	add rsi, 24
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	lea rsi, [rbp - 48]
	mov rdi, rbx
	call qword ptr [rbp - 56]
	and eax, 4194303
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size lookup_asset_slot_id, . - lookup_asset_slot_id
.endif

// Unsure: copies a file's header into a new game resource after checking its type.
.ifndef FROM_C_register_asset_file
	.section .text.register_asset_file,"ax",@progbits
	.globl register_asset_file
	.type register_asset_file,@function
register_asset_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r15, rdx
	mov r14d, esi
	mov rbx, rdi
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov esi, 232
	add rsi, qword ptr [rbp - 48]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rcx, qword ptr [rbp - 48]
	mov rdx, qword ptr [rip + game_objects_long_21d360]
	xor esi, esi
	cmp rcx, rdx
	je .L18b1a
	cmp rcx, qword ptr [rip + game_objects_long_21d340]
	je .L18b1a
	cmp rcx, qword ptr [rip + game_objects_long_21d348]
	je .L18b1a
	cmp rcx, qword ptr [rip + game_objects_long_21d358]
	je .L18b1a
	cmp rcx, qword ptr [rip + game_objects_long_21d368]
	setne sil
.L18b1a:
	mov eax, 6
	test rcx, rcx
	je .L18c57
	cmp qword ptr [rip + game_objects_long_21d350], 0
	je .L18c57
	test sil, sil
	jne .L18c57
	cmp rcx, rdx
	je .L18b4f
	cmp dword ptr [r15 + 16], 0
	je .L18c57
.L18b4f:
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov rsi, qword ptr [rbp - 48]
	add rsi, -21
	lea rdi, [rbp - 48]
	mov edx, 1
	call memcpy_import
	movzx r15d, byte ptr [rbp - 48]
	lea rsi, [rbx + 16]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	cmp dword ptr [rbp - 48], 1000
	mov eax, 4
	mov r12d, 16
	cmovb r12d, eax
	lea rsi, [rbx + 56]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r13, qword ptr [rbp - 48]
	lea rsi, [rbx + 64]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov rax, rbx
	mov ebx, dword ptr [rbp - 48]
	mov qword ptr [rbp - 64], rax
	lea rsi, [rax + 80]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	lea rcx, [r13 - 65536]
	shr rcx, 16
	mov eax, 7
	cmp rcx, 2147483646
	ja .L18c57
	mov ecx, dword ptr [rbp - 48]
	cmp ecx, -3
	ja .L18c57
	mov byte ptr [rbp - 49], r15b
	mov dword ptr [rbp - 56], r14d
	xor r14d, r14d
	lea r15, [rbp - 48]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L18c20:
	mov esi, ecx
	imul rsi, rbx
	add rsi, r13
	mov edx, 4
	mov rdi, r15
	call memcpy_import
	lea eax, [r12 + r14]
	dec r14d
	cmp eax, 1
	je .L18c4a
	mov ecx, dword ptr [rbp - 48]
	cmp ecx, -2
	jb .L18c20
.L18c4a:
	neg r14d
	cmp r14d, r12d
	jae .L18c66
.L18c52:
	mov eax, 7
.L18c57:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L18c66:
	mov rbx, qword ptr [rbp - 64]
	lea rsi, [rbx + 120]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 48]
	add rbx, 148
	lea rdi, [rbp - 48]
	mov edx, 4
	mov rsi, rbx
	call memcpy_import
	lea rax, [r14 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L18c52
	mov eax, dword ptr [rbp - 48]
	cmp eax, -3
	ja .L18c52
	movzx ecx, byte ptr [rbp - 49]
	and ecx, 1
	lea rbx, [4*rcx + 12]
	lea r15, [r14 + 4*rcx]
	add r15, 8
	lea r13d, [r12 - 1]
	xor ecx, ecx
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L18ce0:
	mov r14d, ecx
	mov esi, eax
	imul rsi, rbx
	add rsi, r15
	mov edx, 4
	lea rdi, [rbp - 48]
	call memcpy_import
	lea ecx, [r14 + 1]
	cmp r13d, r14d
	je .L18d0b
	mov eax, dword ptr [rbp - 48]
	cmp eax, -2
	jb .L18ce0
.L18d0b:
	cmp ecx, r12d
	mov eax, 7
	mov edi, dword ptr [rbp - 56]
	jb .L18c57
	call qword ptr [rip + game_objects_long_21d350]
	xor eax, eax
	jmp .L18c57
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size register_asset_file, . - register_asset_file
.endif

// Tests one bit of a mask.
.ifndef FROM_C_test_asset_type_bit
	.section .text.test_asset_type_bit,"ax",@progbits
	.globl test_asset_type_bit
	.type test_asset_type_bit,@function
test_asset_type_bit:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	mov eax, esi
	shr eax, 5
	lea rsi, [rdi + 4*rax]
	lea rdi, [rbp - 12]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 12]
	bt eax, ebx
	setb al
	add rsp, 8
	pop rbx
	pop rbp
	ret
	nop
	.size test_asset_type_bit, . - test_asset_type_bit
.endif

// Requests loading of an asset and records its resident state.
.ifndef FROM_C_advance_asset_loading
	.section .text.advance_asset_loading,"ax",@progbits
	.globl advance_asset_loading
	.type advance_asset_loading,@function
advance_asset_loading:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r12d, ecx
	mov r15, rdx
	mov ebx, esi
	mov r14, rdi
	call get_asset_load_state
	test eax, eax
	je .L18de9
	mov ecx, eax
	xor eax, eax
	cmp ecx, 2
	jne .L18def
	test r12b, r12b
	je .L18def
	cmp qword ptr [rip + game_objects_long_21d328], 0
	je .L18def
	cmp qword ptr [rip + game_objects_long_21d330], 0
	je .L18def
	mov rcx, qword ptr [rip + game_objects_long_21d338]
	test rcx, rcx
	je .L18def
	mov rdi, r14
	mov esi, ebx
	call rcx
	mov dword ptr [r15 + 40], eax
	mov edi, ebx
	call qword ptr [rip + game_objects_long_21d328]
	test al, al
	je .L18ded
	mov rdi, r14
	mov esi, ebx
	xor edx, edx
	call qword ptr [rip + game_objects_long_21d330]
	test al, al
	setne byte ptr [r15 + 44]
	mov rdi, r14
	mov esi, ebx
	call get_asset_load_state
	test eax, eax
	sete al
	jmp .L18def
.L18de9:
	mov al, 1
	jmp .L18def
.L18ded:
	xor eax, eax
.L18def:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size advance_asset_loading, . - advance_asset_loading
.endif

// Compares the first value of a game pointer with the expected one.
.ifndef FROM_C_is_asset_header_matching
	.section .text.is_asset_header_matching,"ax",@progbits
	.globl is_asset_header_matching
	.type is_asset_header_matching,@function
is_asset_header_matching:
	mov rsi, qword ptr [rip + game_objects_long_21d310]
	test rsi, rsi
	je .L18e48
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rbx, rdi
	lea rdi, [rbp - 24]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 24]
	movabs rcx, -140737488355328
	lea rdx, [rax + rcx]
	or rcx, 65536
	cmp rdx, rcx
	jae .L18e4b
	xor eax, eax
	jmp .L18e68
.L18e48:
	xor eax, eax
	ret
.L18e4b:
	mov ecx, dword ptr [rbx + 4]
	lea rsi, [rax + 4*rcx]
	lea rdi, [rbp - 12]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 12]
	cmp eax, dword ptr [rbx]
	sete al
.L18e68:
	add rsp, 24
	pop rbx
	pop rbp
	ret
	nop
	.size is_asset_header_matching, . - is_asset_header_matching
.endif

// Checks that two flags of a request record are set.
.ifndef FROM_C_is_asset_request_complete
	.section .text.is_asset_request_complete,"ax",@progbits
	.globl is_asset_request_complete
	.type is_asset_request_complete,@function
is_asset_request_complete:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rdi + 45], 0
	setne cl
	cmp byte ptr [rdi + 53], 0
	setne al
	and al, cl
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_asset_request_complete, . - is_asset_request_complete
.endif

// Calls the stored game function when present.
.ifndef FROM_C_flush_pending_asset_loads
	.section .text.flush_pending_asset_loads,"ax",@progbits
	.globl flush_pending_asset_loads
	.type flush_pending_asset_loads,@function
flush_pending_asset_loads:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + game_objects_long_21d370]
	test rax, rax
	je .L18ea3
	pop rbp
	jmp rax
.L18ea3:
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size flush_pending_asset_loads, . - flush_pending_asset_loads
.endif

// Returns true when the asset of a record is reported loaded.
.ifndef FROM_C_is_asset_resident
	.section .text.is_asset_resident,"ax",@progbits
	.globl is_asset_resident
	.type is_asset_resident,@function
is_asset_resident:
	mov rsi, qword ptr [rip + game_objects_long_21d308]
	test rsi, rsi
	je .L18ef4
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	lea rdi, [rbp - 16]
	mov edx, 8
	call memcpy_import
	mov rdi, qword ptr [rbp - 16]
	movabs rax, -140737488355328
	lea rcx, [rdi + rax]
	or rax, 65536
	cmp rcx, rax
	jae .L18ef7
	xor eax, eax
	jmp .L18f05
.L18ef4:
	xor eax, eax
	ret
.L18ef7:
	mov esi, dword ptr [rbx + 4]
	call get_asset_load_state
	cmp eax, 2
	sete al
.L18f05:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size is_asset_resident, . - is_asset_resident
.endif

// Reads two bit sets for an index and returns its loading state.
.ifndef FROM_C_get_asset_load_state
	.section .text.get_asset_load_state,"ax",@progbits
	.globl get_asset_load_state
	.type get_asset_load_state,@function
get_asset_load_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov ebx, esi
	mov r14, rdi
	mov eax, esi
	mov r15d, 2185907809
	imul r15, rax
	shr r15, 40
	imul eax, r15d, 503
	mov ecx, esi
	sub ecx, eax
	shl ecx, 5
	lea eax, [rcx + 4*rcx]
	lea rsi, [rdi + rax]
	add rsi, 104
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov r12, qword ptr [rbp - 40]
	add r14, 92240
	lea rdi, [rbp - 40]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	lea rcx, [r12 - 65536]
	shr rcx, 16
	mov eax, 1
	cmp rcx, 2147483646
	ja .L18ff3
	mov rcx, qword ptr [rbp - 40]
	lea rdx, [rcx - 65536]
	movabs rsi, 140737488289792
	cmp rdx, rsi
	jae .L18ff3
	mov eax, ebx
	shr eax, 5
	lea rsi, [rcx + 4*rax]
	lea rdi, [rbp - 40]
	mov edx, 4
	call memcpy_import
	mov ecx, dword ptr [rbp - 40]
	mov eax, 2
	bt ecx, ebx
	jb .L18ff3
	mov eax, r15d
	shr eax, 5
	lea rsi, [r12 + 4*rax]
	lea rdi, [rbp - 40]
	mov edx, 4
	call memcpy_import
	mov ecx, dword ptr [rbp - 40]
	xor eax, eax
	bt ecx, r15d
	setb al
.L18ff3:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_asset_load_state, . - get_asset_load_state
.endif

// Returns the text for a status code from 0 to 8.
.ifndef FROM_C_get_asset_status_text
	.section .text.get_asset_status_text,"ax",@progbits
	.globl get_asset_status_text
	.type get_asset_status_text,@function
get_asset_status_text:
	push rbp
	mov rbp, rsp
	cmp edi, 8
	ja .L1901b
	mov eax, edi
	lea rcx, [rip + game_objects_data_184900]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	pop rbp
	ret
.L1901b:
	lea rax, [rip + data_15b0c2]
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_asset_status_text, . - get_asset_status_text
.endif

// Passes the report callback to the item code.
.ifndef FROM_C_export_set_item_log
	.section .text.export_set_item_log,"ax",@progbits
	.globl export_set_item_log
	.type export_set_item_log,@function
export_set_item_log:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp set_item_log_callback
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size export_set_item_log, . - export_set_item_log
.endif

// Reads an amount of one of the money kinds from the player's inventory.
.ifndef FROM_C_get_player_money_value
	.section .text.get_player_money_value,"ax",@progbits
	.globl get_player_money_value
	.type get_player_money_value,@function
get_player_money_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r14d, edi
	mov qword ptr [rsi], 0
	call get_item_game_functions
	cmp qword ptr [rax], 0
	je .L1edb7
	call get_valid_inventory_owner
	test rax, rax
	je .L1edbe
	mov r15, rax
	call get_item_game_functions
	movsxd rcx, r14d
	shl rcx, 4
	lea rdx, [rip + game_objects_data_1be100]
	mov edx, dword ptr [rcx + rdx]
	mov rdi, r15
	mov esi, 2084597891
	call qword ptr [rax + 16]
	mov qword ptr [rbx], rax
	xor eax, eax
	jmp .L1edc3
.L1edb7:
	mov eax, 1
	jmp .L1edc3
.L1edbe:
	mov eax, 2
.L1edc3:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x90
	.size get_player_money_value, . - get_player_money_value
.endif

// Checks the player inventory and reads the amounts for a money kind.
.ifndef FROM_C_list_money_item_amounts
	.section .text.list_money_item_amounts,"ax",@progbits
	.globl list_money_item_amounts
	.type list_money_item_amounts,@function
list_money_item_amounts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	mov rbx, rdx
	mov r14, rsi
	mov r13d, edi
	mov qword ptr [rdx], 0
	call get_item_game_functions
	mov r15d, 1
	test r14, r14
	jle .L1eec5
	cmp qword ptr [rax], 0
	je .L1eec5
	call get_valid_inventory_owner
	mov r15d, 2
	test rax, rax
	je .L1eec5
	mov r12, rax
	mov edi, r13d
	call find_money_entry_by_kind
	test rax, rax
	je .L1eec5
	mov r13, rax
	call get_item_game_functions
	mov rsi, qword ptr [rax + 40]
	lea rdi, [rbp - 288]
	mov rdx, r12
	mov ecx, 2084597891
	mov r8, r14
	mov r9, r13
	call build_item_request_header
	cmp byte ptr [rbp - 48], 0
	je .L1eeb3
	mov ecx, dword ptr [rbp - 284]
	test rcx, rcx
	je .L1eeae
	mov rax, qword ptr [rbp - 280]
	imul rcx, rcx, 56
	xor edx, edx
	jmp .L1ee89
.L1ee80:
	add rdx, 56
	cmp rcx, rdx
	je .L1eeae
.L1ee89:
	cmp dword ptr [rax + rdx + 48], 0
	je .L1ee80
	cmp qword ptr [rax + rdx], 0
	je .L1ee80
	cmp qword ptr [rax + rdx + 8], 0
	je .L1ee80
	mov rsi, qword ptr [rax + rdx + 32]
	test rsi, rsi
	jle .L1ee80
	add qword ptr [rbx], rsi
	jmp .L1ee80
.L1eeae:
	xor r15d, r15d
	jmp .L1eeb9
.L1eeb3:
	mov r15d, 5
.L1eeb9:
	lea rdi, [rbp - 288]
	call free_item_request_buffer
.L1eec5:
	mov eax, r15d
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size list_money_item_amounts, . - list_money_item_amounts
.endif

// Searches 32-byte entries for the item hash of a money kind.
.ifndef FROM_C_find_money_entry_by_kind
	.section .text.find_money_entry_by_kind,"ax",@progbits
	.globl find_money_entry_by_kind
	.type find_money_entry_by_kind,@function
find_money_entry_by_kind:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edi
	call get_item_game_functions
	mov rsi, qword ptr [rax + 24]
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 32]
	test r14, r14
	je .L1ef81
	lea rsi, [r14 + 176]
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov r15, qword ptr [rbp - 32]
	add r14, 184
	lea rdi, [rbp - 32]
	mov edx, 2
	mov rsi, r14
	call memcpy_import
	xor eax, eax
	test r15, r15
	je .L1ef83
	movzx ecx, word ptr [rbp - 32]
	test cx, cx
	je .L1ef83
	movzx ecx, cx
	movsxd rax, ebx
	shl rax, 4
	lea rdx, [rip + game_objects_data_1be100]
	mov edx, dword ptr [rax + rdx]
	add r15, 8
	mov rax, r15
	xor esi, esi
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L1ef70:
	cmp dword ptr [rax - 8], edx
	je .L1ef83
	inc rsi
	add rax, 32
	cmp rsi, rcx
	jb .L1ef70
.L1ef81:
	xor eax, eax
.L1ef83:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x90
	.size find_money_entry_by_kind, . - find_money_entry_by_kind
.endif

// Removes an amount of money from the player and logs the result.
.ifndef FROM_C_take_player_money
	.section .text.take_player_money,"ax",@progbits
	.globl take_player_money
	.type take_player_money,@function
take_player_money:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	mov r15, rsi
	mov ebx, edi
	call get_item_game_functions
	mov r12d, 1
	test r15, r15
	jle .L1f1b8
	cmp qword ptr [rax], 0
	je .L1f1b8
	call get_valid_inventory_owner
	mov r12d, 2
	test rax, rax
	je .L1f1b8
	mov r14, rax
	mov edi, ebx
	call find_money_entry_by_kind
	test rax, rax
	je .L1f1b8
	mov r13, rax
	call get_item_game_functions
	mov rsi, qword ptr [rax + 32]
	lea rdi, [rbp - 320]
	mov rdx, r14
	mov ecx, 2084597891
	mov r8, r15
	mov r9, r13
	call build_item_request_header
	xor eax, eax
	cmp byte ptr [rbp - 80], 0
	.byte 0x0f,0x84,0x7d,0x00,0x00,0x00
	mov esi, dword ptr [rbp - 316]
	test esi, esi
	je .L1f09d
	mov rcx, qword ptr [rbp - 312]
	mov edx, esi
	and edx, 3
	cmp esi, 4
	jae .L1f041
	xor edi, edi
	xor eax, eax
	jmp .L1f072
.L1f041:
	and esi, -4
	lea r8, [rcx + 32]
	xor edi, edi
	xor eax, eax
	.byte 0x0f,0x1f,0x40,0x00
.L1f050:
	add rax, qword ptr [r8]
	add rax, qword ptr [r8 + 56]
	add rax, qword ptr [r8 + 112]
	add rax, qword ptr [r8 + 168]
	add rdi, 4
	add r8, 224
	cmp rsi, rdi
	jne .L1f050
.L1f072:
	test rdx, rdx
	je .L1f09d
	imul rsi, rdi, 56
	add rcx, rsi
	add rcx, 32
	imul rdx, rdx, 56
	xor esi, esi
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1f090:
	add rax, qword ptr [rcx + rsi]
	add rsi, 56
	cmp rdx, rsi
	jne .L1f090
.L1f09d:
	mov r12d, 3
	cmp rax, r15
	jl .L1f1ac
	mov rdi, r14
	mov esi, 999229322
	call call_game_item_lookup
	test rax, rax
	je .L1f1a6
	mov rsi, rax
	mov qword ptr [rbp - 56], r14
	mov dword ptr [rbp - 44], ebx
	mov eax, dword ptr [rbp - 316]
	mov rbx, r15
	test eax, eax
	je .L1f187
	mov r12d, 1
	xor r14d, r14d
	mov rbx, r15
	mov qword ptr [rbp - 64], rsi
	nop dword ptr [rax]
.L1f0f0:
	mov rcx, qword ptr [rbp - 312]
	mov r13, qword ptr [rcx + r14 + 32]
	cmp r13, rbx
	jl .L1f104
	mov r13, rbx
.L1f104:
	cmp dword ptr [rcx + r14 + 48], 0
	je .L1f170
	cmp qword ptr [rcx + r14], 0
	je .L1f170
	cmp qword ptr [rcx + r14 + 8], 0
	je .L1f170
	cmp qword ptr [rcx + r14 + 16], 0
	je .L1f170
	cmp qword ptr [rcx + r14 + 24], 0
	je .L1f170
	test r13, r13
	jle .L1f170
	lea rdx, [rcx + r14]
	add rdx, 16
	mov rdi, rsi
	mov esi, 2084597891
	mov rcx, r13
	mov r8d, 999229322
	call send_item_change_request
	test al, al
	jne .L1f155
	xor r13d, r13d
.L1f155:
	sub rbx, r13
	mov eax, dword ptr [rbp - 316]
	mov rsi, qword ptr [rbp - 64]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1f170:
	mov ecx, eax
	cmp r12, rcx
	jae .L1f187
	inc r12
	add r14, 56
	test rbx, rbx
	jg .L1f0f0
.L1f187:
	xor edx, edx
	test rbx, rbx
	sete dl
	mov rdi, qword ptr [rbp - 56]
	call apply_item_to_target
	xor al, 1
	movzx eax, al
	lea r12d, [rax + 4*rax]
	mov ebx, dword ptr [rbp - 44]
	jmp .L1f1ac
.L1f1a6:
	mov r12d, 5
.L1f1ac:
	lea rdi, [rbp - 320]
	call free_item_request_buffer
.L1f1b8:
	call get_item_log_callback
	test rax, rax
	je .L1f218
	movsxd rax, ebx
	shl rax, 4
	lea rcx, [rip + game_objects_data_1be100]
	mov r9, qword ptr [rax + rcx + 8]
	mov eax, r12d
	lea rcx, [rip + game_objects_pointer_1be140]
	mov rax, qword ptr [rcx + 8*rax]
	mov qword ptr [rsp], rax
	lea rdx, [rip + aMoneySLldOfSS]
	lea rcx, [rip + aTake]
	lea r14, [rbp - 320]
	mov esi, 160
	mov rdi, r14
	mov r8, r15
	xor eax, eax
	call measure_text_length_import
	call get_item_log_callback
	mov rdi, r14
	call rax
.L1f218:
	mov eax, r12d
	add rsp, 296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	nop dword ptr [rax]
	.size take_player_money, . - take_player_money
.endif

// Adds an amount of money to the player and logs the result.
.ifndef FROM_C_give_player_money
	.section .text.give_player_money,"ax",@progbits
	.globl give_player_money
	.type give_player_money,@function
give_player_money:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	mov r15, rdx
	mov rbx, rsi
	mov r12d, edi
	mov qword ptr [rdx], 0
	call get_item_game_functions
	mov r13d, 1
	test rbx, rbx
	jle .L1f3bc
	cmp qword ptr [rax], 0
	je .L1f3bc
	call get_valid_inventory_owner
	mov r13d, 2
	test rax, rax
	je .L1f3bc
	mov qword ptr [rbp - 64], rax
	mov edi, r12d
	call find_money_entry_by_kind
	test rax, rax
	je .L1f3bc
	mov r14, rax
	mov qword ptr [rbp - 72], r15
	call get_item_game_functions
	mov rsi, qword ptr [rax + 40]
	lea rdi, [rbp - 320]
	mov r15, qword ptr [rbp - 64]
	mov rdx, r15
	mov ecx, 2084597891
	mov r8, rbx
	mov r9, r14
	call build_item_request_header
	mov r13d, 5
	cmp byte ptr [rbp - 80], 0
	je .L1f3b0
	mov rdi, r15
	mov esi, 3163816904
	call call_game_item_lookup
	test rax, rax
	je .L1f3b0
	mov r15, rax
	mov dword ptr [rbp - 52], r12d
	mov eax, dword ptr [rbp - 316]
	test eax, eax
	je .L1f372
	xor r13d, r13d
	xor r12d, r12d
	xor ecx, ecx
	mov qword ptr [rbp - 48], rcx
	jmp .L1f31e
	.byte 0x66,0x90
.L1f310:
	inc r12
	mov ecx, eax
	add r13, 56
	cmp r12, rcx
	jae .L1f378
.L1f31e:
	mov r14, qword ptr [rbp - 312]
	cmp dword ptr [r14 + r13 + 48], 0
	je .L1f310
	cmp qword ptr [r14 + r13], 0
	je .L1f310
	cmp qword ptr [r14 + r13 + 8], 0
	je .L1f310
	mov rdx, qword ptr [r14 + r13 + 32]
	test rdx, rdx
	jle .L1f310
	lea rcx, [r14 + r13]
	mov rdi, r15
	mov esi, 2084597891
	mov r8d, 3163816904
	call submit_item_event
	mov rax, qword ptr [rbp - 48]
	add rax, qword ptr [r14 + r13 + 32]
	mov qword ptr [rbp - 48], rax
	mov eax, dword ptr [rbp - 316]
	jmp .L1f310
.L1f372:
	xor eax, eax
	mov qword ptr [rbp - 48], rax
.L1f378:
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r15
	mov edx, 1
	call apply_item_to_target
	test al, al
	mov r12d, dword ptr [rbp - 52]
	je .L1f3a1
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 72]
	mov qword ptr [rcx], rax
	xor r13d, r13d
	jmp .L1f3b0
.L1f3a1:
	cmp qword ptr [rbp - 48], 1
	mov r13d, 5
	sbb r13d, 0
.L1f3b0:
	lea rdi, [rbp - 320]
	call free_item_request_buffer
.L1f3bc:
	call get_item_log_callback
	test rax, rax
	je .L1f41c
	movsxd rax, r12d
	shl rax, 4
	lea rcx, [rip + game_objects_data_1be100]
	mov r9, qword ptr [rax + rcx + 8]
	mov eax, r13d
	lea rcx, [rip + game_objects_pointer_1be140]
	mov rax, qword ptr [rcx + 8*rax]
	mov qword ptr [rsp], rax
	lea rdx, [rip + aMoneySLldOfSS]
	lea rcx, [rip + aGive]
	lea r14, [rbp - 320]
	mov esi, 160
	mov rdi, r14
	mov r8, rbx
	xor eax, eax
	call measure_text_length_import
	call get_item_log_callback
	mov rdi, r14
	call rax
.L1f41c:
	mov eax, r13d
	add rsp, 296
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
	int3
	.size give_player_money, . - give_player_money
.endif

// Stores the 56-byte table of functions used for the phone.
.ifndef FROM_C_set_phone_game_functions
	.section .text.set_phone_game_functions,"ax",@progbits
	.globl set_phone_game_functions
	.type set_phone_game_functions,@function
set_phone_game_functions:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi + 48]
	mov qword ptr [rip + game_objects_long_22b380], rax
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmm2, xmmword ptr [rdi + 32]
	movups xmmword ptr [rip + game_objects_block_22b370], xmm2
	movups xmmword ptr [rip + game_objects_block_22b360], xmm1
	movups xmmword ptr [rip + game_objects_block_22b350], xmm0
	mov qword ptr [rip + game_objects_long_22b388], rsi
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_phone_game_functions, . - set_phone_game_functions
.endif

// Installs the phone hooks if needed and adds an app with an id to the list.
.ifndef FROM_C_add_phone_app
	.section .text.add_phone_app,"ax",@progbits
	.globl add_phone_app
	.type add_phone_app,@function
add_phone_app:
	xor eax, eax
	test edi, edi
	je .L2e696
	cmp qword ptr [rip + game_objects_data_22b358], 0
	je .L2e696
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp byte ptr [rip + game_objects_byte_22bae3], 0
	je .L2e5ff
.L2e588:
	xor eax, eax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L2e590:
	mov cl, 1
	xchg byte ptr [rip + game_objects_byte_22bae4], cl
	cmp eax, 65534
	ja .L2e5aa
	mov edx, ecx
	and dl, 1
	inc eax
	test dl, dl
	jne .L2e590
.L2e5aa:
	test cl, 1
	jne .L2e647
	movsxd rax, dword ptr [rip + game_objects_int_22b390]
	lea rcx, [rip + game_objects_int_22b3a0]
	test rax, rax
	jle .L2e64b
	mov edx, eax
	mov r8, rdx
	shl r8, 5
	xor r9d, r9d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e5e0:
	cmp dword ptr [r9 + rcx], edi
	je .L2e684
	add r9, 32
	cmp r8, r9
	jne .L2e5e0
	cmp edx, 14
	jne .L2e64b
	xor eax, eax
	jmp .L2e68b
.L2e5ff:
	mov ebx, edi
	mov r14, rsi
	lea rsi, [rip + inside_2f2b0]
	movabs rdi, 7159489475276889885
	call add_hook_listener
	test al, al
	je .L2e679
	lea rsi, [rip + inside_30680]
	movabs rdi, 972925714940333820
	call add_hook_listener
	mov byte ptr [rip + game_objects_byte_22bae3], al
	test al, al
	mov rsi, r14
	mov edi, ebx
	jne .L2e588
.L2e647:
	xor eax, eax
	jmp .L2e692
.L2e64b:
	lea edx, [rax + 1]
	mov dword ptr [rip + game_objects_int_22b390], edx
	shl rax, 5
	mov dword ptr [rax + rcx], edi
	mov qword ptr [rax + rcx + 8], rsi
	mov dword ptr [rax + rcx + 16], 0
	mov word ptr [rax + rcx + 20], 0
	mov dword ptr [rax + rcx + 24], 0
	jmp .L2e689
.L2e679:
	mov byte ptr [rip + game_objects_byte_22bae3], 0
	xor eax, eax
	jmp .L2e692
.L2e684:
	mov qword ptr [r9 + rcx + 8], rsi
.L2e689:
	mov al, 1
.L2e68b:
	mov byte ptr [rip + game_objects_byte_22bae4], 0
.L2e692:
	pop rbx
	pop r14
	pop rbp
.L2e696:
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size add_phone_app, . - add_phone_app
.endif

// Sets a value for the app with the given id under a lock.
.ifndef FROM_C_set_phone_app_value
	.section .text.set_phone_app_value,"ax",@progbits
	.globl set_phone_app_value
	.type set_phone_app_value,@function
set_phone_app_value:
	push rbp
	mov rbp, rsp
	xor eax, eax
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e6b0:
	mov cl, 1
	xchg byte ptr [rip + game_objects_byte_22bae4], cl
	not cl
	and cl, 1
	cmp eax, 65534
	ja .L2e6ca
	inc eax
	test cl, cl
	je .L2e6b0
.L2e6ca:
	test cl, cl
	je .L2e700
	mov eax, dword ptr [rip + game_objects_int_22b390]
	test eax, eax
	jle .L2e700
	lea rdx, [rip + game_objects_int_22b3a0]
	xor r8d, r8d
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e6f0:
	cmp dword ptr [rdx], edi
	je .L2e708
	inc r8
	add rdx, 32
	cmp r8, rax
	jb .L2e6f0
.L2e700:
	xor eax, eax
	test cl, cl
	jne .L2e70d
	pop rbp
	ret
.L2e708:
	mov dword ptr [rdx + 24], esi
	mov al, 1
.L2e70d:
	mov byte ptr [rip + game_objects_byte_22bae4], 0
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_phone_app_value, . - set_phone_app_value
.endif

// Sets a flag for the app with the given id under a lock.
.ifndef FROM_C_set_phone_app_flag
	.section .text.set_phone_app_flag,"ax",@progbits
	.globl set_phone_app_flag
	.type set_phone_app_flag,@function
set_phone_app_flag:
	push rbp
	mov rbp, rsp
	xor eax, eax
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e730:
	mov cl, 1
	xchg byte ptr [rip + game_objects_byte_22bae4], cl
	not cl
	and cl, 1
	cmp eax, 65534
	ja .L2e74a
	inc eax
	test cl, cl
	je .L2e730
.L2e74a:
	test cl, cl
	je .L2e781
	mov eax, dword ptr [rip + game_objects_int_22b390]
	test eax, eax
	jle .L2e781
	lea rdx, [rip + game_objects_byte_22b3b5]
	xor r8d, r8d
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e770:
	cmp dword ptr [rdx - 21], edi
	je .L2e789
	inc r8
	add rdx, 32
	cmp r8, rax
	jb .L2e770
.L2e781:
	xor eax, eax
	test cl, cl
	jne .L2e7a2
	pop rbp
	ret
.L2e789:
	mov al, 1
	cmp byte ptr [rdx - 1], sil
	je .L2e7a2
	mov byte ptr [rdx - 1], sil
	mov byte ptr [rdx], 1
	mov dword ptr [rip + game_objects_int_22b560], 3600
.L2e7a2:
	mov byte ptr [rip + game_objects_byte_22bae4], 0
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size set_phone_app_flag, . - set_phone_app_flag
.endif

// Checks the number before copying phone entries.
.ifndef FROM_C_export_set_phone_texts
	.section .text.export_set_phone_texts,"ax",@progbits
	.globl export_set_phone_texts
	.type export_set_phone_texts,@function
export_set_phone_texts:
	mov eax, 4294967295
	test esi, esi
	js inside_2e8e6
	cmp qword ptr [rip + game_objects_data_22b358], 0
	je inside_2e8e6
	.size export_set_phone_texts, . - export_set_phone_texts
.endif

// Stores 16-byte values of an app entry under a lock after installing hooks.
.ifndef FROM_C_copy_phone_text_entry
	.section .text.copy_phone_text_entry,"ax",@progbits
	.globl copy_phone_text_entry
	.type copy_phone_text_entry,@function
copy_phone_text_entry:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp byte ptr [rip + game_objects_byte_22bae3], 0
	je .L2e828
.L2e7db:
	xor ecx, ecx
	nop dword ptr [rax]
.L2e7e0:
	mov dl, 1
	xchg byte ptr [rip + game_objects_byte_22bae4], dl
	cmp ecx, 65534
	ja .L2e7fe
	mov r8d, edx
	and r8b, 1
	inc ecx
	test r8b, r8b
	jne .L2e7e0
.L2e7fe:
	test dl, 1
	jne .L2e8e2
	mov eax, dword ptr [rip + game_objects_int_22b564]
	cmp esi, eax
	cmovge esi, eax
	test esi, esi
	jle .L2e8db
	mov ecx, esi
	cmp esi, 1
	jne .L2e885
	xor edx, edx
	jmp .L2e8c3
.L2e828:
	mov ebx, esi
	mov r14, rdi
	lea rsi, [rip + inside_2f2b0]
	movabs rdi, 7159489475276889885
	call add_hook_listener
	test al, al
	je .L2e877
	lea rsi, [rip + inside_30680]
	movabs rdi, 972925714940333820
	call add_hook_listener
	mov byte ptr [rip + game_objects_byte_22bae3], al
	test al, al
	mov eax, 4294967295
	mov rdi, r14
	mov esi, ebx
	jne .L2e7db
	jmp .L2e8e2
.L2e877:
	mov byte ptr [rip + game_objects_byte_22bae3], 0
	mov eax, 4294967295
	jmp .L2e8e2
.L2e885:
	mov esi, ecx
	and esi, 2147483646
	mov r8d, 16
	xor edx, edx
	lea r9, [rip + game_objects_data_22b570]
	.byte 0x0f,0x1f,0x40,0x00
.L2e8a0:
	movups xmm0, xmmword ptr [r8 + r9 - 16]
	movups xmmword ptr [rdi + r8 - 16], xmm0
	movups xmm0, xmmword ptr [r8 + r9]
	movups xmmword ptr [rdi + r8], xmm0
	add rdx, 2
	add r8, 32
	cmp rsi, rdx
	jne .L2e8a0
.L2e8c3:
	test cl, 1
	je .L2e8db
	shl rdx, 4
	lea rcx, [rip + game_objects_data_22b570]
	movups xmm0, xmmword ptr [rdx + rcx]
	movups xmmword ptr [rdi + rdx], xmm0
.L2e8db:
	mov byte ptr [rip + game_objects_byte_22bae4], 0
.L2e8e2:
	pop rbx
	pop r14
	pop rbp
	.globl inside_2e8e6
inside_2e8e6:
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size copy_phone_text_entry, . - copy_phone_text_entry
.endif

// Removes the app with an id from the list and closes the gap.
.ifndef FROM_C_remove_phone_app
	.section .text.remove_phone_app,"ax",@progbits
	.globl remove_phone_app
	.type remove_phone_app,@function
remove_phone_app:
	push rbp
	mov rbp, rsp
	xor eax, eax
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e900:
	mov cl, 1
	xchg byte ptr [rip + game_objects_byte_22bae4], cl
	cmp eax, 65534
	ja .L2e91a
	mov edx, ecx
	and dl, 1
	inc eax
	test dl, dl
	jne .L2e900
.L2e91a:
	test cl, 1
	je .L2e923
	xor eax, eax
	pop rbp
	ret
.L2e923:
	mov edx, dword ptr [rip + game_objects_int_22b390]
	test edx, edx
	jle .L2e960
	mov r8, rdx
	shl r8, 5
	mov esi, 1
	xor eax, eax
	lea rcx, [rip + game_objects_int_22b3a0]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e950:
	cmp dword ptr [rax + rcx], edi
	je .L2e964
	add rax, 32
	inc esi
	cmp r8, rax
	jne .L2e950
.L2e960:
	xor eax, eax
	jmp .L2e9a4
.L2e964:
	lea edi, [rdx - 1]
	cmp esi, edx
	jge .L2e99c
	mov edx, edi
	shl rdx, 5
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e980:
	movaps xmm0, xmmword ptr [rax + rcx + 32]
	movaps xmm1, xmmword ptr [rax + rcx + 48]
	movaps xmmword ptr [rax + rcx + 16], xmm1
	movaps xmmword ptr [rax + rcx], xmm0
	add rax, 32
	cmp rdx, rax
	jne .L2e980
.L2e99c:
	mov dword ptr [rip + game_objects_int_22b390], edi
	mov al, 1
.L2e9a4:
	mov byte ptr [rip + game_objects_byte_22bae4], 0
	pop rbp
	ret
	nop dword ptr [rax]
	.size remove_phone_app, . - remove_phone_app
.endif

// Returns the stored value of the app with an id, or -1.
.ifndef FROM_C_get_phone_app_value
	.section .text.get_phone_app_value,"ax",@progbits
	.globl get_phone_app_value
	.type get_phone_app_value,@function
get_phone_app_value:
	push rbp
	mov rbp, rsp
	xor eax, eax
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2e9c0:
	mov cl, 1
	xchg byte ptr [rip + game_objects_byte_22bae4], cl
	cmp eax, 65534
	ja .L2e9da
	mov edx, ecx
	and dl, 1
	inc eax
	test dl, dl
	jne .L2e9c0
.L2e9da:
	mov eax, 4294967295
	test cl, 1
	jne .L2ea1b
	mov ecx, dword ptr [rip + game_objects_int_22b390]
	test ecx, ecx
	jle .L2ea14
	shl rcx, 5
	xor edx, edx
	lea rsi, [rip + game_objects_int_22b3a0]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L2ea00:
	cmp dword ptr [rdx + rsi], edi
	je .L2ea10
	add rdx, 32
	cmp rcx, rdx
	jne .L2ea00
	jmp .L2ea14
.L2ea10:
	mov eax, dword ptr [rdx + rsi + 16]
.L2ea14:
	mov byte ptr [rip + game_objects_byte_22bae4], 0
.L2ea1b:
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_phone_app_value, . - get_phone_app_value
.endif

// Checks the count before listing phone apps.
.ifndef FROM_C_export_list_phone_apps
	.section .text.export_list_phone_apps,"ax",@progbits
	.globl export_list_phone_apps
	.type export_list_phone_apps,@function
export_list_phone_apps:
	mov eax, 4294967295
	test edx, edx
	js inside_2eb35
	cmp qword ptr [rip + game_objects_data_22b358], 0
	je inside_2eb35
	.size export_list_phone_apps, . - export_list_phone_apps
.endif

// Copies app ids and values of up to the given count.
.ifndef FROM_C_copy_phone_app_list
	.section .text.copy_phone_app_list,"ax",@progbits
	.globl copy_phone_app_list
	.type copy_phone_app_list,@function
copy_phone_app_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	cmp byte ptr [rip + game_objects_byte_22bae3], 0
	je .L2eaca
.L2ea4e:
	xor ecx, ecx
.L2ea50:
	mov r8b, 1
	xchg byte ptr [rip + game_objects_byte_22bae4], r8b
	cmp ecx, 65534
	ja .L2ea70
	mov r9d, r8d
	and r9b, 1
	inc ecx
	test r9b, r9b
	jne .L2ea50
.L2ea70:
	test r8b, 1
	jne .L2eb2b
	mov eax, dword ptr [rip + game_objects_int_22b770]
	cmp edx, eax
	cmovge edx, eax
	test edx, edx
	jle .L2eac1
	mov r8d, edx
	cmp edx, 1
	jne .L2eb36
	xor ecx, ecx
.L2ea97:
	test r8b, 1
	je .L2eac1
	test rdi, rdi
	je .L2eaaf
	lea rdx, [rip + game_objects_data_22b780]
	mov edx, dword ptr [rdx + 4*rcx]
	mov dword ptr [rdi + 4*rcx], edx
.L2eaaf:
	test rsi, rsi
	je .L2eac1
	lea rdx, [rip + game_objects_data_22b880]
	mov edx, dword ptr [rdx + 4*rcx]
	mov dword ptr [rsi + 4*rcx], edx
.L2eac1:
	mov byte ptr [rip + game_objects_byte_22bae4], 0
	jmp .L2eb2b
.L2eaca:
	mov ebx, edx
	mov r14, rdi
	mov r15, rsi
	lea rsi, [rip + inside_2f2b0]
	movabs rdi, 7159489475276889885
	call add_hook_listener
	test al, al
	je .L2eb1f
	lea rsi, [rip + inside_30680]
	movabs rdi, 972925714940333820
	call add_hook_listener
	mov byte ptr [rip + game_objects_byte_22bae3], al
	test al, al
	mov eax, 4294967295
	mov rsi, r15
	mov rdi, r14
	mov edx, ebx
	jne .L2ea4e
	jmp .L2eb2b
.L2eb1f:
	mov byte ptr [rip + game_objects_byte_22bae3], 0
	mov eax, 4294967295
.L2eb2b:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	.globl inside_2eb35
inside_2eb35:
	ret
.L2eb36:
	mov edx, r8d
	and edx, 2147483646
	xor ecx, ecx
	lea r9, [rip + game_objects_data_22b880]
	lea r10, [rip + game_objects_data_22b780]
	jmp .L2eb6d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2eb60:
	add rcx, 2
	cmp rdx, rcx
	je .L2ea97
.L2eb6d:
	test rdi, rdi
	je .L2eb7a
	mov r11d, dword ptr [r10 + 4*rcx]
	mov dword ptr [rdi + 4*rcx], r11d
.L2eb7a:
	test rsi, rsi
	je .L2eb87
	mov r11d, dword ptr [r9 + 4*rcx]
	mov dword ptr [rsi + 4*rcx], r11d
.L2eb87:
	test rdi, rdi
	je .L2eb96
	mov r11d, dword ptr [r10 + 4*rcx + 4]
	mov dword ptr [rdi + 4*rcx + 4], r11d
.L2eb96:
	test rsi, rsi
	je .L2eb60
	mov r11d, dword ptr [r9 + 4*rcx + 4]
	mov dword ptr [rsi + 4*rcx + 4], r11d
	jmp .L2eb60
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size copy_phone_app_list, . - copy_phone_app_list
.endif

// Returns early when the phone functions are missing.
.ifndef FROM_C_export_get_focused_app
	.section .text.export_get_focused_app,"ax",@progbits
	.globl export_get_focused_app
	.type export_get_focused_app,@function
export_get_focused_app:
	mov eax, 4294967295
	cmp qword ptr [rip + game_objects_data_22b358], 0
	.byte 0x74,0x63
	.size export_get_focused_app, . - export_get_focused_app
.endif

// Installs the hooks if needed and returns the focused app value.
.ifndef FROM_C_get_phone_focused_app
	.section .text.get_phone_focused_app,"ax",@progbits
	.globl get_phone_focused_app
	.type get_phone_focused_app,@function
get_phone_focused_app:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rip + game_objects_byte_22bae3], 0
	je .L2ebd4
.L2ebcc:
	mov eax, dword ptr [rip + game_objects_int_22b980]
	jmp .L2ec21
.L2ebd4:
	lea rsi, [rip + inside_2f2b0]
	movabs rdi, 7159489475276889885
	call add_hook_listener
	test al, al
	je .L2ec15
	lea rsi, [rip + inside_30680]
	movabs rdi, 972925714940333820
	call add_hook_listener
	mov byte ptr [rip + game_objects_byte_22bae3], al
	test al, al
	mov eax, 4294967295
	jne .L2ebcc
	jmp .L2ec21
.L2ec15:
	mov byte ptr [rip + game_objects_byte_22bae3], 0
	mov eax, 4294967295
.L2ec21:
	pop rbp
	.globl inside_2ec22
inside_2ec22:
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_phone_focused_app, . - get_phone_focused_app
.endif

// Returns early when the phone functions are missing.
.ifndef FROM_C_export_get_phone_item
	.section .text.export_get_phone_item,"ax",@progbits
	.globl export_get_phone_item
	.type export_get_phone_item,@function
export_get_phone_item:
	xor eax, eax
	cmp qword ptr [rip + game_objects_data_22b358], 0
	.byte 0x74,0x60
	.size export_get_phone_item, . - export_get_phone_item
.endif

// Installs the hooks if needed and returns a second phone value.
.ifndef FROM_C_get_phone_item_index
	.section .text.get_phone_item_index,"ax",@progbits
	.globl get_phone_item_index
	.type get_phone_item_index,@function
get_phone_item_index:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rip + game_objects_byte_22bae3], 0
	je .L2ec51
.L2ec49:
	mov eax, dword ptr [rip + game_objects_int_22b984]
	jmp .L2ec9b
.L2ec51:
	lea rsi, [rip + inside_2f2b0]
	movabs rdi, 7159489475276889885
	call add_hook_listener
	test al, al
	je .L2ec92
	lea rsi, [rip + inside_30680]
	movabs rdi, 972925714940333820
	call add_hook_listener
	mov byte ptr [rip + game_objects_byte_22bae3], al
	test al, al
	mov eax, 0
	jne .L2ec49
	jmp .L2ec9b
.L2ec92:
	mov byte ptr [rip + game_objects_byte_22bae3], 0
	xor eax, eax
.L2ec9b:
	pop rbp
	.globl inside_2ec9c
inside_2ec9c:
	ret
	nop dword ptr [rax]
	.size get_phone_item_index, . - get_phone_item_index
.endif

// Returns early when the phone functions are missing.
.ifndef FROM_C_export_get_phone_home_state
	.section .text.export_get_phone_home_state,"ax",@progbits
	.globl export_get_phone_home_state
	.type export_get_phone_home_state,@function
export_get_phone_home_state:
	xor eax, eax
	cmp qword ptr [rip + game_objects_data_22b358], 0
	.byte 0x74,0x60
	.size export_get_phone_home_state, . - export_get_phone_home_state
.endif

// Installs the hooks if needed and returns the third phone value.
.ifndef FROM_C_get_phone_home_state
	.section .text.get_phone_home_state,"ax",@progbits
	.globl get_phone_home_state
	.type get_phone_home_state,@function
get_phone_home_state:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rip + game_objects_byte_22bae3], 0
	je .L2ecc1
.L2ecb9:
	mov eax, dword ptr [rip + game_objects_int_22b988]
	jmp .L2ed0b
.L2ecc1:
	lea rsi, [rip + inside_2f2b0]
	movabs rdi, 7159489475276889885
	call add_hook_listener
	test al, al
	je .L2ed02
	lea rsi, [rip + inside_30680]
	movabs rdi, 972925714940333820
	call add_hook_listener
	mov byte ptr [rip + game_objects_byte_22bae3], al
	test al, al
	mov eax, 0
	jne .L2ecb9
	jmp .L2ed0b
.L2ed02:
	mov byte ptr [rip + game_objects_byte_22bae3], 0
	xor eax, eax
.L2ed0b:
	pop rbp
	.globl inside_2ed0c
inside_2ed0c:
	ret
	nop dword ptr [rax]
	.size get_phone_home_state, . - get_phone_home_state
.endif

// Returns early when the phone functions are missing.
.ifndef FROM_C_export_get_phone_open_state
	.section .text.export_get_phone_open_state,"ax",@progbits
	.globl export_get_phone_open_state
	.type export_get_phone_open_state,@function
export_get_phone_open_state:
	xor eax, eax
	cmp qword ptr [rip + game_objects_data_22b358], 0
	.byte 0x74,0x60
	.size export_get_phone_open_state, . - export_get_phone_open_state
.endif

// Installs the hooks if needed and returns the fourth phone value.
.ifndef FROM_C_get_phone_open_state
	.section .text.get_phone_open_state,"ax",@progbits
	.globl get_phone_open_state
	.type get_phone_open_state,@function
get_phone_open_state:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rip + game_objects_byte_22bae3], 0
	je .L2ed31
.L2ed29:
	mov eax, dword ptr [rip + game_objects_int_22b98c]
	jmp .L2ed7b
.L2ed31:
	lea rsi, [rip + inside_2f2b0]
	movabs rdi, 7159489475276889885
	call add_hook_listener
	test al, al
	je .L2ed72
	lea rsi, [rip + inside_30680]
	movabs rdi, 972925714940333820
	call add_hook_listener
	mov byte ptr [rip + game_objects_byte_22bae3], al
	test al, al
	mov eax, 0
	jne .L2ed29
	jmp .L2ed7b
.L2ed72:
	mov byte ptr [rip + game_objects_byte_22bae3], 0
	xor eax, eax
.L2ed7b:
	pop rbp
	.globl inside_2ed7c
inside_2ed7c:
	ret
	nop dword ptr [rax]
	.size get_phone_open_state, . - get_phone_open_state
.endif

// Copies an app's name into a buffer without cutting a UTF-8 character.
.ifndef FROM_C_copy_phone_app_name
	.section .text.copy_phone_app_name,"ax",@progbits
	.globl copy_phone_app_name
	.type copy_phone_app_name,@function
copy_phone_app_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	xor r14d, r14d
	test edi, edi
	je .L2eee3
	test rsi, rsi
	je .L2eee3
	mov ebx, edx
	cmp edx, 2
	jl .L2eee3
	cmp qword ptr [rip + game_objects_long_22b380], 0
	je .L2eee3
	xor eax, eax
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L2edc0:
	mov cl, 1
	xchg byte ptr [rip + game_objects_byte_22bae4], cl
	not cl
	and cl, 1
	cmp eax, 65534
	ja .L2edda
	inc eax
	test cl, cl
	je .L2edc0
.L2edda:
	xor eax, eax
	test cl, cl
	je .L2ee11
	mov edx, dword ptr [rip + game_objects_int_22b770]
	test edx, edx
	jle .L2ee11
	cmp edx, 1
	jne .L2ee6c
	xor r8d, r8d
	xor eax, eax
.L2edf4:
	test dl, 1
	je .L2ee11
	lea rdx, [rip + game_objects_data_22b780]
	cmp dword ptr [rdx + 4*r8], edi
	jne .L2ee11
	lea rax, [rip + game_objects_data_22b990]
	mov eax, dword ptr [rax + 4*r8]
.L2ee11:
	test cl, cl
	je .L2ee1c
	mov byte ptr [rip + game_objects_byte_22bae4], 0
.L2ee1c:
	test eax, eax
	je .L2ee67
	mov r15, rsi
	xor r14d, r14d
	mov edi, eax
	xor esi, esi
	call qword ptr [rip + game_objects_long_22b380]
	test rax, rax
	je .L2eee3
	cmp byte ptr [rax], 0
	je .L2ee67
	dec ebx
	xor edx, edx
	mov rcx, r15
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2ee50:
	movzx esi, byte ptr [rax + rdx]
	test sil, sil
	je .L2eeb5
	mov byte ptr [rcx + rdx], sil
	inc rdx
	cmp rbx, rdx
	jne .L2ee50
	jmp .L2eeb7
.L2ee67:
	xor r14d, r14d
	jmp .L2eee3
.L2ee6c:
	mov r9d, edx
	and r9d, 2147483646
	xor r8d, r8d
	lea r10, [rip + game_objects_data_22b780]
	lea r11, [rip + game_objects_data_22b990]
	xor eax, eax
	jmp .L2ee9d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L2ee90:
	add r8, 2
	cmp r9, r8
	je .L2edf4
.L2ee9d:
	cmp dword ptr [r10 + 4*r8], edi
	jne .L2eea7
	mov eax, dword ptr [r11 + 4*r8]
.L2eea7:
	cmp dword ptr [r10 + 4*r8 + 4], edi
	jne .L2ee90
	mov eax, dword ptr [r11 + 4*r8 + 4]
	jmp .L2ee90
.L2eeb5:
	mov ebx, edx
.L2eeb7:
	movsxd rsi, ebx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L2eec0:
	lea rdx, [rsi - 1]
	test rsi, rsi
	setg r14b
	jle .L2eede
	movzx edi, byte ptr [rax + rsi]
	and dil, -64
	mov rsi, rdx
	cmp dil, -128
	je .L2eec0
.L2eede:
	mov byte ptr [rcx + rdx + 1], 0
.L2eee3:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size copy_phone_app_name, . - copy_phone_app_name
.endif

// Tells whether the phone was seen open recently.
.ifndef FROM_C_is_phone_open
	.section .text.is_phone_open,"ax",@progbits
	.globl is_phone_open
	.type is_phone_open,@function
is_phone_open:
	cmp qword ptr [rip + game_objects_data_22b358], 0
	je .L2ef30
	push rbp
	mov rbp, rsp
	cmp byte ptr [rip + game_objects_byte_22bae3], 0
	je .L2ef33
.L2ef17:
	movzx eax, byte ptr [rip + game_objects_byte_22ba90]
	test al, 1
	je .L2ef76
	mov eax, dword ptr [rip + game_objects_int_1be990]
	cmp eax, 20
	setb al
	pop rbp
	ret
.L2ef30:
	xor eax, eax
	ret
.L2ef33:
	lea rsi, [rip + inside_2f2b0]
	movabs rdi, 7159489475276889885
	call add_hook_listener
	test al, al
	je .L2ef6f
	lea rsi, [rip + inside_30680]
	movabs rdi, 972925714940333820
	call add_hook_listener
	mov byte ptr [rip + game_objects_byte_22bae3], al
	test al, al
	jne .L2ef17
	jmp .L2ef76
.L2ef6f:
	mov byte ptr [rip + game_objects_byte_22bae3], 0
.L2ef76:
	xor eax, eax
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size is_phone_open, . - is_phone_open
.endif

// Detects phone open, close and selection and queues events for the mods.
.ifndef FROM_C_update_phone_events
	.section .text.update_phone_events,"ax",@progbits
	.globl update_phone_events
	.type update_phone_events,@function
update_phone_events:
	mov eax, dword ptr [rip + game_objects_int_22b560]
	test eax, eax
	je .L2f028
	dec eax
	mov dword ptr [rip + game_objects_int_22b560], eax
	jne .L2f028
	xor ecx, ecx
	.byte 0x66,0x90
.L2efa0:
	mov al, 1
	xchg byte ptr [rip + game_objects_byte_22bae4], al
	cmp ecx, 65534
	ja .L2efbb
	mov edx, eax
	and dl, 1
	inc ecx
	test dl, dl
	jne .L2efa0
.L2efbb:
	mov byte ptr [rip + game_objects_byte_22b3b5], 0
	mov byte ptr [rip + game_objects_byte_22b3d5], 0
	mov byte ptr [rip + game_objects_byte_22b3f5], 0
	mov byte ptr [rip + game_objects_byte_22b415], 0
	mov byte ptr [rip + game_objects_byte_22b435], 0
	mov byte ptr [rip + game_objects_byte_22b455], 0
	mov byte ptr [rip + game_objects_byte_22b475], 0
	mov byte ptr [rip + game_objects_byte_22b495], 0
	mov byte ptr [rip + game_objects_byte_22b4b5], 0
	mov byte ptr [rip + game_objects_byte_22b4d5], 0
	mov byte ptr [rip + game_objects_byte_22b4f5], 0
	mov byte ptr [rip + game_objects_byte_22b515], 0
	mov byte ptr [rip + game_objects_byte_22b535], 0
	mov byte ptr [rip + game_objects_byte_22b555], 0
	test al, 1
	jne .L2f028
	mov byte ptr [rip + game_objects_byte_22bae4], 0
.L2f028:
	mov eax, dword ptr [rip + game_objects_int_1be990]
	cmp eax, 19
	ja .L2f04f
	mov eax, 1
	lock
	xadd dword ptr [rip + game_objects_int_1be990], eax
	add eax, -19
	cmp eax, -21
	ja .L2f04f
	mov byte ptr [rip + game_objects_byte_22ba90], 0
.L2f04f:
	movzx eax, byte ptr [rip + game_objects_byte_22ba91]
	test al, 1
	je .L2f07d
	mov eax, 1
	lock
	xadd dword ptr [rip + game_objects_int_22ba94], eax
	add eax, -9
	cmp eax, -11
	ja .L2f07d
	mov byte ptr [rip + game_objects_byte_22ba91], 0
	mov byte ptr [rip + game_objects_byte_22ba90], 0
.L2f07d:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 104
	movzx eax, byte ptr [rip + game_objects_byte_22ba90]
	test al, 1
	jne .L2f095
	xor ebx, ebx
	jmp .L2f0a1
.L2f095:
	mov eax, dword ptr [rip + game_objects_int_1be990]
	cmp eax, 20
	setb bl
.L2f0a1:
	movzx eax, byte ptr [rip + game_objects_byte_22ba98]
	cmp al, bl
	je .L2f0d5
	mov rcx, qword ptr [rip + game_objects_long_22b388]
	test rcx, rcx
	je .L2f0d5
	lea rax, [rip + aPhoneOpen]
	lea rdi, [rip + aPhoneClosed]
	test bl, bl
	cmovne rdi, rax
	call rcx
	movzx eax, byte ptr [rip + game_objects_byte_22ba98]
.L2f0d5:
	test bl, bl
	jne .L2f0e7
	test al, al
	je .L2f0e7
	mov dword ptr [rip + game_objects_int_22b98c], 0
.L2f0e7:
	mov byte ptr [rip + game_objects_byte_22ba98], bl
	xor eax, eax
	xchg byte ptr [rip + game_objects_byte_22ba99], al
	test al, 1
	je .L2f14a
	mov ecx, dword ptr [rip + game_objects_int_22ba9c]
	mov r8d, dword ptr [rip + game_objects_int_22baa0]
	movzx eax, byte ptr [rip + game_objects_byte_22baa4]
	test al, 1
	lea rax, [rip + aFalse]
	lea r9, [rip + aTrue]
	cmove r9, rax
	lea rdx, [rip + aFocusedUItemUH]
	lea rbx, [rbp - 112]
	mov esi, 96
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	lea rdi, [rip + aPhoneSelect]
	mov rsi, rbx
	call queue_named_event
.L2f14a:
	add rsp, 104
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size update_phone_events, . - update_phone_events
.endif

// Copies the phone counters into the caller's record.
.ifndef FROM_C_get_phone_statistics
	.section .text.get_phone_statistics,"ax",@progbits
	.globl get_phone_statistics
	.type get_phone_statistics,@function
get_phone_statistics:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	mov rcx, qword ptr [rip + game_objects_long_22bac8]
	mov qword ptr [rdi + 32], rcx
	movups xmm0, xmmword ptr [rip + game_objects_block_22bab8]
	movups xmmword ptr [rdi + 16], xmm0
	movups xmm0, xmmword ptr [rip + game_objects_block_22baa8]
	movups xmmword ptr [rdi], xmm0
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size get_phone_statistics, . - get_phone_statistics
.endif

// Clears the phone functions, app list and state.
.ifndef FROM_C_reset_phone_apps
	.section .text.reset_phone_apps,"ax",@progbits
	.globl reset_phone_apps
	.type reset_phone_apps,@function
reset_phone_apps:
	push rbp
	mov rbp, rsp
	xorps xmm0, xmm0
	movups xmmword ptr [rip + game_objects_block_22b370], xmm0
	movups xmmword ptr [rip + game_objects_block_22b360], xmm0
	movups xmmword ptr [rip + game_objects_block_22b350], xmm0
	mov qword ptr [rip + game_objects_long_22b380], 0
	mov qword ptr [rip + game_objects_long_22b388], 0
	movups xmmword ptr [rip + game_objects_block_22baa8], xmm0
	movups xmmword ptr [rip + game_objects_block_22bab8], xmm0
	mov qword ptr [rip + game_objects_long_22bac8], 0
	mov dword ptr [rip + game_objects_int_22b564], 0
	mov dword ptr [rip + game_objects_int_22b770], 0
	mov dword ptr [rip + game_objects_int_22b390], 0
	mov dword ptr [rip + game_objects_int_22b560], 0
	mov qword ptr [rip + game_objects_long_22bad0], 0
	mov qword ptr [rip + game_objects_long_22bad8], 0
	mov byte ptr [rip + game_objects_byte_22ba98], 0
	mov byte ptr [rip + game_objects_byte_22baa4], 0
	mov byte ptr [rip + game_objects_byte_22ba99], 0
	mov byte ptr [rip + game_objects_byte_22ba91], 0
	mov byte ptr [rip + game_objects_byte_22ba90], 0
	mov byte ptr [rip + game_objects_byte_22bae0], 0
	mov byte ptr [rip + game_objects_byte_22bae1], 0
	mov byte ptr [rip + game_objects_byte_22bae2], 0
	mov dword ptr [rip + game_objects_int_22baa0], 0
	mov dword ptr [rip + game_objects_int_22ba9c], 0
	mov dword ptr [rip + game_objects_int_22ba94], 0
	mov dword ptr [rip + game_objects_int_22b98c], 0
	mov dword ptr [rip + game_objects_int_22b988], 0
	mov dword ptr [rip + game_objects_int_22b984], 0
	mov dword ptr [rip + game_objects_int_22b980], 0
	mov dword ptr [rip + game_objects_int_1be990], 20
	mov byte ptr [rip + game_objects_byte_22bae3], 0
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.globl inside_2f2b0
inside_2f2b0:
	cmp dword ptr [rdi + 16], 0
	je inside_2f4be
	cmp qword ptr [rip + game_objects_data_22b358], 0
	je inside_2f4be
	.size reset_phone_apps, . - reset_phone_apps
.endif

// Hooked routine that adds the mods' apps to the phone's sheet and logs problems.
.ifndef FROM_C_enlarge_phone_app_list
	.section .text.enlarge_phone_app_list,"ax",@progbits
	.globl enlarge_phone_app_list
	.type enlarge_phone_app_list,@function
enlarge_phone_app_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2424
	mov r15, rsi
	mov rbx, rdi
	mov rax, qword ptr [rdi]
	mov rdi, qword ptr [rax]
	mov esi, 8
	call is_address_in_script_heap
	test al, al
	je .L2f4ad
	mov rax, qword ptr [rbx]
	mov r12, qword ptr [rax]
	xor eax, eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2f310:
	mov cl, 1
	xchg byte ptr [rip + game_objects_byte_22bae4], cl
	cmp eax, 65534
	ja .L2f32a
	mov edx, ecx
	and dl, 1
	inc eax
	test dl, dl
	jne .L2f310
.L2f32a:
	test cl, 1
	jne .L2f4ad
	mov qword ptr [rbp - 160], rbx
	inc qword ptr [rip + game_objects_block_22baa8]
	mov esi, 8
	mov rdi, r12
	call is_address_in_script_heap
	test al, al
	je .L2f4a6
	mov r14, r12
	and r14, -16384
	lea rdi, [r12 - 256]
	test r12d, 16128
	cmove rdi, r14
	add r12, 256
	cmp rdi, r12
	ja .L2f4a6
	add r14, 16384
	cmp rdi, r14
	jae .L2f4a6
	lea r13, [rbp - 1072]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L2f3a0:
	mov esi, 8
	mov qword ptr [rbp - 88], rdi
	call is_address_in_script_heap
	test al, al
	je .L2f490
	mov edx, 8
	mov rdi, r13
	mov rsi, qword ptr [rbp - 88]
	call memcpy_import
	mov rbx, qword ptr [rbp - 1072]
	mov rsi, qword ptr [rip + game_objects_data_22b358]
	mov edx, 8
	mov rdi, r13
	call memcpy_import
	mov rax, qword ptr [rbp - 1072]
	lea rcx, [rax - 1]
	cmp rcx, rbx
	jae .L2f418
	mov rcx, rbx
	sub rcx, rax
	cmp rcx, 2097151
	ja .L2f418
	mov rdi, rbx
	lea rsi, [rbp - 2352]
	call read_phone_app_array
	test al, al
	jne .L2f4bf
.L2f418:
	cmp dword ptr [rip + game_objects_int_22b560], 0
	je .L2f490
	cmp qword ptr [rip + game_objects_long_22bad0], 0
	je .L2f490
	mov esi, 8
	mov rdi, rbx
	call is_address_in_script_heap
	test al, al
	je .L2f490
	mov edx, 8
	mov rdi, r13
	mov rsi, rbx
	call memcpy_import
	mov rax, qword ptr [rbp - 1072]
	movabs rcx, 72057594037927935
	and rax, rcx
	cmp rax, qword ptr [rip + game_objects_long_22bad0]
	jne .L2f490
	mov rdi, rbx
	lea rsi, [rbp - 2352]
	call read_phone_app_array
	test al, al
	je .L2f490
	cmp byte ptr [rbp - 2296], 0
	jne .L2f4bf
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2f490:
	mov rdi, qword ptr [rbp - 88]
	add rdi, 8
	cmp rdi, r12
	ja .L2f4a6
	cmp rdi, r14
	jb .L2f3a0
.L2f4a6:
	mov byte ptr [rip + game_objects_byte_22bae4], 0
.L2f4ad:
	add rsp, 2424
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_2f4be
inside_2f4be:
	ret
.L2f4bf:
	mov rbx, qword ptr [rbp - 88]
	test rbx, rbx
	je .L2f4a6
	inc qword ptr [rip + game_objects_data_22bab0]
	cmp byte ptr [rip + game_objects_byte_22bae1], 0
	jne .L2f4ed
	mov rax, qword ptr [rip + game_objects_long_22b388]
	test rax, rax
	je .L2f4ed
	lea rdi, [rip + aPhoneFoundTheL]
	call rax
.L2f4ed:
	mov byte ptr [rip + game_objects_byte_22bae1], 1
	cmp byte ptr [rbp - 2296], 0
	mov rsi, qword ptr [rbp - 2352]
	mov qword ptr [rbp - 104], r15
	jne .L2f518
	cmp dword ptr [rbp - 2300], 2768156407
	jne .L2f615
.L2f518:
	mov dword ptr [rip + game_objects_int_22b770], 0
	mov eax, dword ptr [rbp - 2312]
	mov qword ptr [rbp - 48], rsi
	mov r14, rsi
	test rax, rax
	je .L2f5eb
	mov ecx, dword ptr [rip + game_objects_int_22b390]
	mov edx, dword ptr [rip + game_objects_int_22b3a0]
	lea rdi, [rcx - 1]
	xor r8d, r8d
	lea rsi, [rip + game_objects_data_22b780]
	lea r11, [rip + game_objects_data_22b990]
	lea rbx, [rip + game_objects_data_22b880]
	mov r14, qword ptr [rbp - 48]
	xor r12d, r12d
	jmp .L2f5af
.L2f569:
	movsxd r9, r12d
	mov dword ptr [rsi + 4*r9], r15d
	mov r10, r14
	shl r10, 5
	sub r10, r14
	mov r14d, dword ptr [rbp + 4*r8 - 2036]
	mov r12d, dword ptr [rbp + 4*r8 - 1780]
	mov dword ptr [r11 + 4*r9], r12d
	lea r12d, [r9 + 1]
	mov dword ptr [rip + game_objects_int_22b770], r12d
	mov dword ptr [rbx + 4*r9], r14d
	add r10, r15
	shl r14, 32
	add r14, r10
.L2f5a7:
	inc r8
	cmp r8, rax
	je .L2f5eb
.L2f5af:
	mov r15d, dword ptr [rbp + 4*r8 - 2292]
	test ecx, ecx
	jle .L2f569
	cmp edx, r15d
	je .L2f5a7
	lea r9, [rip + game_objects_int_22b3c0]
	xor r13d, r13d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L2f5d0:
	cmp rdi, r13
	je .L2f569
	lea r10, [r9 + 32]
	inc r13
	cmp dword ptr [r9], r15d
	mov r9, r10
	jne .L2f5d0
	cmp r13, rcx
	jae .L2f569
	jmp .L2f5a7
.L2f5eb:
	cmp r14, qword ptr [rip + game_objects_long_22bad8]
	mov r15, qword ptr [rbp - 104]
	mov rbx, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 48]
	je .L2f615
	mov qword ptr [rip + game_objects_long_22bad8], r14
	lock
	inc dword ptr [rip + game_objects_int_22b980]
	mov rsi, qword ptr [rbp - 2352]
.L2f615:
	mov byte ptr [rip + game_objects_byte_22ba90], 1
	mov byte ptr [rip + game_objects_byte_22ba91], 0
	lea rdi, [rbp - 1072]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 1072]
	movabs rcx, 72057594037927935
	and rax, rcx
	mov qword ptr [rip + game_objects_long_22bad0], rax
	add rbx, 8
	mov esi, 8
	mov rdi, rbx
	call is_address_in_script_heap
	test al, al
	je .L2f9be
	lea rdi, [rbp - 1072]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov rbx, qword ptr [rbp - 1072]
	mov esi, 24
	mov rdi, rbx
	call is_address_in_script_heap
	test al, al
	je .L2f9be
	lea rdi, [rbp - 1072]
	mov edx, 24
	mov rsi, rbx
	call memcpy_import
	mov rbx, qword ptr [rbp - 1072]
	mov r13, qword ptr [rbp - 1064]
	mov r12d, dword ptr [rbp - 1056]
	mov esi, 40
	mov rdi, r13
	call is_address_in_script_heap
	test al, al
	je .L2f9be
	lea rdi, [rbp - 1072]
	mov edx, 40
	mov rsi, r13
	call memcpy_import
	mov rax, qword ptr [rbp - 1072]
	movabs rcx, 72057594037927935
	and rax, rcx
	cmp rax, qword ptr [rip + game_objects_block_22b370]
	jne .L2f9be
	cmp dword ptr [rbp - 1056], 8
	jne .L2f9be
	test bl, 7
	jne .L2f9be
	movabs rcx, 140737488289792
	movabs rax, 72057594037927935
	and rbx, rax
	lea rax, [rbx - 65536]
	cmp rax, rcx
	jae .L2f9be
	mov r14d, dword ptr [rbp - 1064]
	add rbx, 16
	lea rdi, [rbp - 1072]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	movabs rax, 6187698205991346295
	cmp qword ptr [rbp - 1072], rax
	jne .L2f9be
	cmp r12d, 32
	ja .L2f9be
	cmp r12d, r14d
	ja .L2f9be
	mov rax, r12
	mov qword ptr [rbp - 64], r12
	test r12d, r12d
	je .L2f99b
	mov rax, qword ptr [rbp - 64]
	lea rax, [8*rax]
	mov qword ptr [rbp - 72], rax
	add r13, 40
	xor r12d, r12d
	jmp .L2f7f0
.L2f7ba:
	mov eax, 1
.L2f7bf:
	mov ecx, dword ptr [rbp - 48]
	mov dword ptr [rbp + 2*r12 - 1072], ecx
	mov dword ptr [rbp + 2*r12 - 1068], r14d
	mov dword ptr [rbp + 2*r12 - 1064], r15d
	mov dword ptr [rbp + 2*r12 - 1060], eax
	add r12, 8
	cmp qword ptr [rbp - 72], r12
	je .L3063b
.L2f7f0:
	lea rbx, [r12 + r13]
	mov esi, 8
	mov rdi, rbx
	call is_address_in_script_heap
	test al, al
	je .L2f9ba
	mov edx, 8
	lea rdi, [rbp - 1520]
	mov rsi, rbx
	call memcpy_import
	mov rbx, qword ptr [rbp - 1520]
	mov esi, 16
	mov rdi, rbx
	call is_address_in_script_heap
	test al, al
	je .L2f9ba
	mov edx, 16
	lea rdi, [rbp - 1520]
	mov rsi, rbx
	call memcpy_import
	mov rsi, qword ptr [rbp - 1520]
	test sil, 7
	jne .L2f9ba
	movabs rax, 72057594037927935
	and rsi, rax
	lea rax, [rsi - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L2f9ba
	mov rbx, qword ptr [rbp - 1512]
	add rsi, 16
	mov edx, 8
	lea rdi, [rbp - 1520]
	call memcpy_import
	movabs rax, -1145121955048388486
	cmp qword ptr [rbp - 1520], rax
	jne .L2f9ba
	mov esi, 56
	mov rdi, rbx
	call is_address_in_script_heap
	test al, al
	je .L2f9ba
	mov edx, 56
	lea rdi, [rbp - 1520]
	mov rsi, rbx
	call memcpy_import
	mov rsi, qword ptr [rbp - 1520]
	test sil, 7
	jne .L2f9ba
	movabs rax, 72057594037927935
	and rsi, rax
	lea rax, [rsi - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L2f9ba
	mov eax, dword ptr [rbp - 1512]
	mov dword ptr [rbp - 48], eax
	mov r14d, dword ptr [rbp - 1504]
	mov r15d, dword ptr [rbp - 1488]
	mov rbx, qword ptr [rbp - 1472]
	add rsi, 16
	mov edx, 8
	lea rdi, [rbp - 1520]
	call memcpy_import
	movabs rax, -4701691112665933404
	cmp qword ptr [rbp - 1520], rax
	jne .L2f9ba
	movabs rax, 3915544980991600390
	cmp rbx, rax
	je .L2f7ba
	movabs rax, 9194137977805140371
	cmp rbx, rax
	jne .L2f98b
	mov eax, 2
	jmp .L2f7bf
.L2f98b:
	xor eax, eax
	test rbx, rbx
	sete al
	lea eax, [rax + 2*rax]
	jmp .L2f7bf
.L2f99b:
	xor edx, edx
.L2f99d:
	lea rdi, [rip + game_objects_data_22b570]
	lea rsi, [rbp - 1072]
	call memcpy_import
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rip + game_objects_int_22b564], eax
.L2f9ba:
	mov r15, qword ptr [rbp - 104]
.L2f9be:
	mov ecx, dword ptr [rip + game_objects_int_22b560]
	mov dword ptr [rbp - 56], 0
	movzx edi, byte ptr [rbp - 2296]
	mov eax, dword ptr [rip + game_objects_int_22b390]
	test ecx, ecx
	je .L2fb5c
	test dil, dil
	je .L2fb5c
	test eax, eax
	jle .L2fb5c
	mov esi, dword ptr [rbp - 2312]
	mov rdx, qword ptr [rbp - 2344]
	mov qword ptr [rbp - 64], rsi
	lea rdx, [rdx + 8*rsi]
	add rdx, 32
	mov qword ptr [rbp - 80], rdx
	xor r8d, r8d
	mov dl, 1
	lea r9, [rip + game_objects_int_22b3a0]
	mov dword ptr [rbp - 56], 0
	mov byte ptr [rbp - 72], dil
.L2fa25:
	mov rsi, r8
	shl rsi, 5
	cmp byte ptr [rsi + r9 + 21], 0
	je .L2fb45
	mov qword ptr [rbp - 48], r8
	lea r15, [r9 + rsi]
	lea r14, [rsi + r9]
	add r14, 21
	mov rbx, qword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 64]
	jmp .L2fa6e
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2fa60:
	add rbx, -8
	cmp byte ptr [r14], 0
	je .L2fb24
.L2fa6e:
	sub r13, 1
	jb .L2fb24
	mov eax, dword ptr [rbp + 4*r13 - 2292]
	cmp eax, dword ptr [r15]
	jne .L2fa60
	mov esi, 8
	mov rdi, rbx
	call is_address_in_script_heap
	test al, al
	je .L2fa60
	mov edx, 8
	lea rdi, [rbp - 1072]
	mov rsi, rbx
	call memcpy_import
	mov r12, qword ptr [rbp - 1072]
	add r12, 8
	mov esi, 8
	mov rdi, r12
	call is_address_in_script_heap
	test al, al
	je .L2fa60
	mov edx, 8
	lea r15, [rbp - 1072]
	mov rdi, r15
	mov rsi, r12
	call memcpy_import
	mov rbx, qword ptr [rbp - 1072]
	add rbx, 24
	movzx eax, byte ptr [rbp + 4*r13 - 2036]
	and al, -2
	or al, byte ptr [r14 - 1]
	mov byte ptr [rbp - 1072], al
	mov edx, 1
	mov rdi, rbx
	mov rsi, r15
	call memcpy_import
	mov ecx, dword ptr [rbp - 56]
	movsxd rax, ecx
	inc ecx
	mov dword ptr [rbp - 56], ecx
	mov qword ptr [rbp + 8*rax - 2464], rbx
	mov byte ptr [r14], 0
.L2fb24:
	mov ecx, dword ptr [rip + game_objects_int_22b560]
	mov eax, dword ptr [rip + game_objects_int_22b390]
	movzx edi, byte ptr [rbp - 72]
	mov edx, edi
	mov r15, qword ptr [rbp - 104]
	mov r8, qword ptr [rbp - 48]
	lea r9, [rip + game_objects_int_22b3a0]
.L2fb45:
	test ecx, ecx
	je .L2fb5c
	test dl, dl
	je .L2fb5c
	inc r8
	movsxd rsi, eax
	cmp r8, rsi
	jl .L2fa25
.L2fb5c:
	mov ecx, dword ptr [rbp - 2300]
	cmp ecx, 2768156407
	je .L2fb71
	mov byte ptr [rip + game_objects_byte_22bae2], 1
.L2fb71:
	mov dword ptr [rbp - 48], 0
	test eax, eax
	je .L2fbba
	cmp byte ptr [rip + game_objects_byte_22bae2], 1
	jne .L2fbba
	test dil, dil
	jne .L2fbba
	cmp ecx, 2768156407
	jne .L2fbba
	mov byte ptr [rip + game_objects_byte_22bae2], 0
	lea rsi, [rip + game_objects_int_22b3a0]
	lea rdi, [rbp - 1520]
	mov edx, 448
	call memcpy_import
	mov eax, dword ptr [rip + game_objects_int_22b390]
	mov dword ptr [rbp - 48], eax
.L2fbba:
	mov byte ptr [rip + game_objects_byte_22bae4], 0
	test r15, r15
	mov r13, qword ptr [rbp - 160]
	lea rbx, [rbp - 1072]
	mov eax, dword ptr [rbp - 56]
	je .L2fc3e
	test eax, eax
	jle .L2fc3e
	mov r12, r15
	mov r14d, eax
	xor r15d, r15d
.L2fbe4:
	mov rax, qword ptr [rbp + 8*r15 - 2464]
	mov qword ptr [rbp - 208], rax
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 1056], xmm0
	movaps xmmword ptr [rbp - 1072], xmm0
	lea rax, [rbp - 208]
	mov qword ptr [rbp - 144], rax
	mov qword ptr [rbp - 136], rbx
	mov dword ptr [rbp - 128], 1
	mov eax, dword ptr [r13 + 20]
	mov dword ptr [rbp - 124], eax
	mov rdi, r12
	lea rsi, [rbp - 144]
	call call_routine_with_context
	inc r15
	cmp r15, r14
	jb .L2fbe4
.L2fc3e:
	cmp dword ptr [rbp - 48], 0
	je .L2f4ad
	mov rax, qword ptr [rbp - 2328]
	mov qword ptr [rbp - 72], rax
	lea rbx, [rax + 112]
	lea rdi, [rbp - 1072]
	mov edx, 2
	mov rsi, rbx
	call memcpy_import
	movzx r14d, word ptr [rbp - 1072]
	lea eax, [r14 - 8]
	cmp ax, 24
	ja .L30019
	mov eax, r14d
	and eax, 7
	jne .L30019
	lea rdi, [rbp - 1072]
	mov edx, 2
	mov rsi, rbx
	call memcpy_import
	cmp word ptr [rbp - 1072], r14w
	jne .L30019
	mov rax, qword ptr [rbp - 72]
	lea rsi, [rax + 109]
	lea rdi, [rbp - 1072]
	mov edx, 1
	call memcpy_import
	test byte ptr [rbp - 1072], 64
	jne .L30019
	mov eax, dword ptr [rbp - 2312]
	mov qword ptr [rbp - 80], rax
	test rax, rax
	je .L2fd9f
	mov rax, qword ptr [rbp - 2344]
	mov qword ptr [rbp - 64], rax
	xor ecx, ecx
	jmp .L2fd07
.L2fcf7:
	mov rcx, r12
	inc rcx
	cmp rcx, qword ptr [rbp - 80]
	je .L2fd9f
.L2fd07:
	mov rax, qword ptr [rbp - 64]
	mov r12, rcx
	lea r13, [rax + 8*rcx]
	add r13, 40
	mov esi, 8
	mov rdi, r13
	call is_address_in_script_heap
	test al, al
	je .L30019
	mov edx, 8
	lea rdi, [rbp - 1072]
	mov rsi, r13
	call memcpy_import
	cmp r14w, 9
	jb .L2fcf7
	mov r15, qword ptr [rbp - 1072]
	mov ebx, 8
.L2fd52:
	lea r13, [r15 + rbx]
	add r13, 8
	mov esi, 8
	mov rdi, r13
	call is_address_in_script_heap
	test al, al
	je .L30019
	mov edx, 8
	lea rdi, [rbp - 1072]
	mov rsi, r13
	call memcpy_import
	cmp qword ptr [rbp - 1072], 0
	jne .L30019
	add rbx, 8
	cmp rbx, r14
	jb .L2fd52
	jmp .L2fcf7
.L2fd9f:
	mov r14, qword ptr [rbp - 2320]
	lea rsi, [r14 + 112]
	lea rdi, [rbp - 1072]
	mov edx, 2
	call memcpy_import
	cmp word ptr [rbp - 1072], 24
	jne .L30019
	lea rsi, [r14 + 109]
	lea rdi, [rbp - 1072]
	mov edx, 1
	call memcpy_import
	test byte ptr [rbp - 1072], 64
	jne .L30019
	mov r15, qword ptr [rbp - 80]
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 224], xmm0
	mov rdi, qword ptr [rbp - 2352]
	lea rsi, [rbp - 224]
	call hold_script_object_reference
	test al, al
	je .L3006c
	xor esi, esi
	mov eax, 24
	mov rcx, r15
	sub eax, ecx
	mov edx, 0
	mov qword ptr [rbp - 64], rdx
	cmovb eax, esi
	mov edx, dword ptr [rbp - 48]
	cmp eax, edx
	cmovae eax, edx
	mov qword ptr [rbp - 152], rax
	lea ebx, [rax + r15]
	cmp ebx, dword ptr [rbp - 2308]
	jbe .L300c3
	mov rax, qword ptr [rip + game_objects_data_22b378]
	test rax, rax
	je .L30096
	mov rdi, qword ptr [rbp - 72]
	mov esi, ebx
	call rax
	mov r13, rax
	lea rax, [rip + aPhoneCouldNotE]
	mov qword ptr [rbp - 48], rax
	test r13, r13
	je .L300a1
	mov eax, ebx
	mov qword ptr [rbp - 56], rax
	lea rsi, [8*rax + 40]
	mov rdi, r13
	call is_address_in_script_heap
	test al, al
	je .L300a1
	lea rdi, [rbp - 224]
	call get_referenced_script_object
	lea rsi, [rbp - 1072]
	mov rdi, rax
	call read_phone_app_array
	test al, al
	je .L300a1
	cmp dword ptr [rbp - 1032], r15d
	jne .L300a1
	mov rax, qword ptr [rbp - 72]
	cmp qword ptr [rbp - 1048], rax
	jne .L300a1
	cmp qword ptr [rbp - 1040], r14
	jne .L300a1
	mov r14, qword ptr [rbp - 1064]
	lea rdi, [rbp - 144]
	mov edx, 40
	mov rsi, r14
	call memcpy_import
	lea rdi, [rbp - 208]
	mov edx, 40
	mov rsi, r13
	call memcpy_import
	mov rax, qword ptr [rbp - 144]
	xor rax, qword ptr [rbp - 208]
	lea rcx, [rip + aPhoneCouldNotE]
	mov qword ptr [rbp - 48], rcx
	movabs rcx, 72057594037927935
	test rax, rcx
	jne .L300a1
	cmp dword ptr [rbp - 200], ebx
	jne .L300a1
	mov eax, dword ptr [rbp - 192]
	cmp eax, dword ptr [rbp - 128]
	jne .L300a1
	movzx eax, byte ptr [rbp - 124]
	xor al, byte ptr [rbp - 188]
	jne .L300a1
	mov rax, qword ptr [rbp - 184]
	cmp rax, qword ptr [rbp - 120]
	jne .L300a1
	mov rax, qword ptr [rbp - 176]
	cmp rax, qword ptr [rbp - 112]
	jne .L300a1
	mov r12, r13
	add r12, 40
	shl qword ptr [rbp - 56], 3
	mov rbx, r12
.L2ff9d:
	mov edx, 8
	lea rdi, [rbp - 96]
	mov rsi, rbx
	call memcpy_import
	cmp qword ptr [rbp - 96], 0
	jne .L300a1
	add rbx, 8
	add qword ptr [rbp - 56], -8
	jne .L2ff9d
	test r15, r15
	je .L2fffa
	add r14, 40
	mov rbx, r15
.L2ffd0:
	mov edx, 8
	lea rdi, [rbp - 96]
	mov rsi, r14
	call memcpy_import
	mov rsi, qword ptr [rbp - 96]
	mov rdi, r12
	call mark_script_heap_card
	add r14, 8
	add r12, 8
	dec rbx
	jne .L2ffd0
.L2fffa:
	mov rdi, qword ptr [rbp - 1072]
	add rdi, 8
	mov rsi, r13
	call mark_script_heap_card
	lea rax, [rip + aPhoneListEnlar]
	jmp .L3009d
.L30019:
	lea r14, [rip + aTheGameSSheetD]
	cmp qword ptr [rip + game_objects_long_22bac8], r14
	je .L30060
	cmp qword ptr [rip + game_objects_long_22b388], 0
	je .L30060
	lea rdx, [rip + aPhoneS]
	lea rcx, [rip + aTheGameSSheetD]
.L30041:
	lea rbx, [rbp - 1072]
	mov esi, 160
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	mov rdi, rbx
	call qword ptr [rip + game_objects_long_22b388]
.L30060:
	mov qword ptr [rip + game_objects_long_22bac8], r14
	jmp .L2f4ad
.L3006c:
	lea r14, [rip + aCouldNotHoldTh]
	cmp qword ptr [rip + game_objects_long_22bac8], r14
	je .L30060
	cmp qword ptr [rip + game_objects_long_22b388], 0
	je .L30060
	lea rdx, [rip + aPhoneS]
	lea rcx, [rip + aCouldNotHoldTh]
	jmp .L30041
.L30096:
	lea rax, [rip + aPhoneCouldNotE]
.L3009d:
	mov qword ptr [rbp - 48], rax
.L300a1:
	cmp byte ptr [rip + game_objects_byte_22bae0], 0
	jne .L300bc
	mov rax, qword ptr [rip + game_objects_long_22b388]
	test rax, rax
	je .L300bc
	mov rdi, qword ptr [rbp - 48]
	call rax
.L300bc:
	mov byte ptr [rip + game_objects_byte_22bae0], 1
.L300c3:
	cmp r15d, 23
	jbe .L30200
.L300cd:
	xor eax, eax
.L300cf:
	mov qword ptr [rbp - 56], rax
.L300d3:
	lea r12, [rbp - 224]
	mov rdi, r12
	call get_referenced_script_object
	mov rbx, rax
	mov rdi, r12
	call release_script_object_reference
	cmp qword ptr [rbp - 56], 0
	je .L30135
	mov rax, qword ptr [rbp - 56]
	cmp qword ptr [rip + game_objects_long_22bac8], rax
	je .L30135
	cmp qword ptr [rip + game_objects_long_22b388], 0
	je .L30135
	lea rdx, [rip + aPhoneS]
	lea r12, [rbp - 1072]
	mov esi, 160
	mov rdi, r12
	mov rcx, qword ptr [rbp - 56]
	xor eax, eax
	call measure_text_length_import
	mov rdi, r12
	call qword ptr [rip + game_objects_long_22b388]
.L30135:
	mov rcx, qword ptr [rbp - 64]
	mov eax, ecx
	add qword ptr [rip + game_objects_block_22bab8], rax
	xor eax, eax
	test ecx, ecx
	cmove rbx, rax
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rip + game_objects_long_22bac8], rax
	mov r14, qword ptr [rbp - 104]
	test r14, r14
	mov r15, qword ptr [rbp - 160]
	je .L2f4ad
	test rbx, rbx
	je .L2f4ad
	mov esi, 8
	mov rdi, qword ptr [rbp - 88]
	call is_address_in_script_heap
	test al, al
	je .L2f4ad
	lea r12, [rbp - 1072]
	mov edx, 8
	mov rdi, r12
	mov rsi, qword ptr [rbp - 88]
	call memcpy_import
	cmp qword ptr [rbp - 1072], rbx
	jne .L2f4ad
	mov rax, qword ptr [rbp - 88]
	mov qword ptr [rbp - 208], rax
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 1056], xmm0
	movaps xmmword ptr [rbp - 1072], xmm0
	lea rax, [rbp - 208]
	mov qword ptr [rbp - 144], rax
	mov qword ptr [rbp - 136], r12
	mov dword ptr [rbp - 128], 1
	mov eax, dword ptr [r15 + 20]
	mov dword ptr [rbp - 124], eax
	lea rsi, [rbp - 144]
	mov rdi, r14
	call call_routine_with_context
	jmp .L2f4ad
.L30200:
	mov eax, dword ptr [rbp - 152]
	mov qword ptr [rbp - 232], rax
	lea rax, [rbp - 1520]
	mov qword ptr [rbp - 48], rax
	lea rax, [rip + aCouldNotCreate]
	mov qword ptr [rbp - 56], rax
	xor eax, eax
	mov qword ptr [rbp - 64], rax
	jmp .L3024b
.L3022b:
	mov rcx, qword ptr [rbp - 64]
	inc rcx
	add qword ptr [rbp - 48], 32
	mov rax, rcx
	mov qword ptr [rbp - 64], rcx
	cmp qword ptr [rbp - 232], rcx
	je .L3066c
.L3024b:
	mov r12, qword ptr [rbp - 2328]
	mov rbx, qword ptr [rbp - 2320]
	mov eax, dword ptr [rbp - 2312]
	mov qword ptr [rbp - 80], rax
	mov rdi, rbx
	xor esi, esi
	call qword ptr [rip + game_objects_block_22b350]
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 208], xmm0
	test rax, rax
	je .L30648
	mov rdi, rax
	lea rsi, [rbp - 208]
	call hold_script_object_reference
	test al, al
	je .L30648
	mov rdi, r12
	xor esi, esi
	call qword ptr [rip + game_objects_block_22b350]
	mov r15, rax
	lea r14, [rbp - 208]
	mov rdi, r14
	call get_referenced_script_object
	mov r13, rax
	mov rdi, r14
	call release_script_object_reference
	mov qword ptr [rbp - 72], r15
	test r15, r15
	je .L300d3
	mov esi, 16
	mov rdi, qword ptr [rbp - 72]
	call is_address_in_script_heap
	test al, al
	je .L300d3
	mov esi, 32
	mov rdi, r13
	call is_address_in_script_heap
	test al, al
	je .L300d3
	lea rdi, [rbp - 224]
	call get_referenced_script_object
	mov rdi, rax
	lea rsi, [rbp - 1072]
	call read_phone_app_array
	test al, al
	je .L30654
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 80]
	lea r14, [rax + rcx]
	cmp r14d, dword ptr [rbp - 1032]
	jne .L30654
	cmp qword ptr [rbp - 1048], r12
	jne .L30654
	cmp qword ptr [rbp - 1040], rbx
	jne .L30654
	cmp dword ptr [rbp - 1028], r14d
	jbe .L30660
	mov rsi, qword ptr [rbp - 1056]
	mov edx, 32
	lea rdi, [rbp - 144]
	call memcpy_import
	lea rdi, [r13 + 8]
	mov edx, 4
	mov rbx, qword ptr [rbp - 48]
	mov rsi, rbx
	call memcpy_import
	lea rdi, [r13 + 12]
	lea rsi, [rbx + 24]
	mov edx, 4
	call memcpy_import
	lea rdi, [r13 + 16]
	lea rsi, [rbx + 8]
	mov edx, 8
	call memcpy_import
	mov rdi, r13
	add rdi, 24
	mov rax, qword ptr [rbp - 120]
	and rax, -2
	movzx ecx, byte ptr [rbx + 20]
	or rcx, rax
	mov qword ptr [rbp - 96], rcx
	mov edx, 8
	lea r12, [rbp - 96]
	mov rsi, r12
	call memcpy_import
	mov r15, qword ptr [rbp - 72]
	mov rdi, r15
	add rdi, 8
	mov rsi, r13
	call mark_script_heap_card
	mov rax, qword ptr [rbp - 1064]
	mov ecx, r14d
	lea rdi, [rax + 8*rcx]
	add rdi, 40
	mov rsi, r15
	call mark_script_heap_card
	mov rdi, qword ptr [rbp - 1072]
	add rdi, 16
	mov eax, dword ptr [rbp - 1024]
	inc eax
	shl rax, 32
	mov rcx, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 80]
	add ecx, edx
	inc ecx
	or rcx, rax
	mov qword ptr [rbp - 96], rcx
	mov edx, 8
	mov rsi, r12
	call memcpy_import
	mov eax, dword ptr [rbx]
	cmp dword ptr [rip + game_objects_int_22b3a0], eax
	jne .L30545
	lock
	inc dword ptr [rip + game_objects_int_22b3b0]
	mov rax, qword ptr [rbp - 48]
	mov eax, dword ptr [rax]
	cmp dword ptr [rip + game_objects_int_22b3c0], eax
	je .L30551
.L30462:
	cmp dword ptr [rip + game_objects_int_22b3e0], eax
	jne .L3056a
.L3046e:
	lock
	inc dword ptr [rip + game_objects_int_22b3f0]
	mov rax, qword ptr [rbp - 48]
	mov eax, dword ptr [rax]
	cmp dword ptr [rip + game_objects_int_22b400], eax
	je .L30576
.L30487:
	cmp dword ptr [rip + game_objects_int_22b420], eax
	jne .L3058f
.L30493:
	lock
	inc dword ptr [rip + game_objects_int_22b430]
	mov rax, qword ptr [rbp - 48]
	mov eax, dword ptr [rax]
	cmp dword ptr [rip + game_objects_int_22b440], eax
	je .L3059b
.L304ac:
	cmp dword ptr [rip + game_objects_int_22b460], eax
	jne .L305b4
.L304b8:
	lock
	inc dword ptr [rip + game_objects_int_22b470]
	mov rax, qword ptr [rbp - 48]
	mov eax, dword ptr [rax]
	cmp dword ptr [rip + game_objects_int_22b480], eax
	je .L305c0
.L304d1:
	cmp dword ptr [rip + game_objects_int_22b4a0], eax
	jne .L305d9
.L304dd:
	lock
	inc dword ptr [rip + game_objects_int_22b4b0]
	mov rax, qword ptr [rbp - 48]
	mov eax, dword ptr [rax]
	cmp dword ptr [rip + game_objects_int_22b4c0], eax
	je .L305e5
.L304f6:
	cmp dword ptr [rip + game_objects_int_22b4e0], eax
	jne .L305fe
.L30502:
	lock
	inc dword ptr [rip + game_objects_int_22b4f0]
	mov rax, qword ptr [rbp - 48]
	mov eax, dword ptr [rax]
	cmp dword ptr [rip + game_objects_int_22b500], eax
	je .L3060a
.L3051b:
	cmp dword ptr [rip + game_objects_int_22b520], eax
	jne .L30623
.L30527:
	lock
	inc dword ptr [rip + game_objects_int_22b530]
	mov rax, qword ptr [rbp - 48]
	mov eax, dword ptr [rax]
	cmp dword ptr [rip + game_objects_int_22b540], eax
	jne .L3022b
	jmp .L3062f
.L30545:
	cmp dword ptr [rip + game_objects_int_22b3c0], eax
	jne .L30462
.L30551:
	lock
	inc dword ptr [rip + game_objects_int_22b3d0]
	mov rax, qword ptr [rbp - 48]
	mov eax, dword ptr [rax]
	cmp dword ptr [rip + game_objects_int_22b3e0], eax
	je .L3046e
.L3056a:
	cmp dword ptr [rip + game_objects_int_22b400], eax
	jne .L30487
.L30576:
	lock
	inc dword ptr [rip + game_objects_int_22b410]
	mov rax, qword ptr [rbp - 48]
	mov eax, dword ptr [rax]
	cmp dword ptr [rip + game_objects_int_22b420], eax
	je .L30493
.L3058f:
	cmp dword ptr [rip + game_objects_int_22b440], eax
	jne .L304ac
.L3059b:
	lock
	inc dword ptr [rip + game_objects_int_22b450]
	mov rax, qword ptr [rbp - 48]
	mov eax, dword ptr [rax]
	cmp dword ptr [rip + game_objects_int_22b460], eax
	je .L304b8
.L305b4:
	cmp dword ptr [rip + game_objects_int_22b480], eax
	jne .L304d1
.L305c0:
	lock
	inc dword ptr [rip + game_objects_int_22b490]
	mov rax, qword ptr [rbp - 48]
	mov eax, dword ptr [rax]
	cmp dword ptr [rip + game_objects_int_22b4a0], eax
	je .L304dd
.L305d9:
	cmp dword ptr [rip + game_objects_int_22b4c0], eax
	jne .L304f6
.L305e5:
	lock
	inc dword ptr [rip + game_objects_int_22b4d0]
	mov rax, qword ptr [rbp - 48]
	mov eax, dword ptr [rax]
	cmp dword ptr [rip + game_objects_int_22b4e0], eax
	je .L30502
.L305fe:
	cmp dword ptr [rip + game_objects_int_22b500], eax
	jne .L3051b
.L3060a:
	lock
	inc dword ptr [rip + game_objects_int_22b510]
	mov rax, qword ptr [rbp - 48]
	mov eax, dword ptr [rax]
	cmp dword ptr [rip + game_objects_int_22b520], eax
	je .L30527
.L30623:
	cmp dword ptr [rip + game_objects_int_22b540], eax
	jne .L3022b
.L3062f:
	lock
	inc dword ptr [rip + game_objects_int_22b550]
	jmp .L3022b
.L3063b:
	mov rdx, qword ptr [rbp - 64]
	shl rdx, 4
	jmp .L2f99d
.L30648:
	lea rax, [rip + aCouldNotCreate_0]
	jmp .L300cf
.L30654:
	lea rax, [rip + aTheListChanged]
	jmp .L300cf
.L30660:
	lea rax, [rip + aNoRoomForMoreA]
	jmp .L300cf
.L3066c:
	mov r15, qword ptr [rbp - 152]
	mov qword ptr [rbp - 64], r15
	jmp .L300cd
	.byte 0x0f,0x1f,0x40,0x00
	.globl inside_30680
inside_30680:
	cmp dword ptr [rdi + 16], 2
	jb inside_30926
	.size enlarge_phone_app_list, . - enlarge_phone_app_list
.endif

// Watches messages of the phone screen and records focus, item and home.
.ifndef FROM_C_track_phone_screen_message
	.section .text.track_phone_screen_message,"ax",@progbits
	.globl track_phone_screen_message
	.type track_phone_screen_message,@function
track_phone_screen_message:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rax, qword ptr [rdi]
	cmp dword ptr [rax], 3293188311
	jne .L3091e
	mov dword ptr [rip + game_objects_int_1be990], 0
	mov rcx, qword ptr [rdi + 8]
	cmp byte ptr [rcx], 0
	je .L3091e
	mov rsi, qword ptr [rax + 8]
	test rsi, rsi
	je .L3091e
	lea rax, [rbp - 20]
	mov edx, 4
	mov r14, rdi
	mov rdi, rax
	call memcpy_import
	mov ebx, dword ptr [rbp - 20]
	mov rax, qword ptr [r14]
	mov rsi, qword ptr [rax + 8]
	add rsi, 8
	lea rdi, [rbp - 24]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 24]
	cmp ebx, 3091306636
	je .L3070f
	cmp ebx, 2554810599
	jne .L3091e
.L3070f:
	lock
	inc qword ptr [rip + game_objects_data_22bac0]
	cmp ebx, 2554810599
	jne .L307c0
	xor edx, edx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L30730:
	mov cl, 1
	xchg byte ptr [rip + game_objects_byte_22bae4], cl
	not cl
	and cl, 1
	cmp edx, 65534
	ja .L3074b
	inc edx
	test cl, cl
	je .L30730
.L3074b:
	xor edx, edx
	test cl, cl
	je .L30817
	mov r9d, dword ptr [rip + game_objects_int_22b770]
	test r9d, r9d
	jle .L30817
	mov esi, r9d
	and esi, 3
	cmp r9d, 4
	jae .L30850
	xor edi, edi
	xor r8d, r8d
.L3077a:
	mov edx, r8d
	test rsi, rsi
	je .L30817
	shl rdi, 2
	xor r9d, r9d
	lea r10, [rip + game_objects_data_22b780]
	jmp .L307ab
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L307a0:
	inc r9
	mov r8d, edx
	cmp rsi, r9
	je .L30817
.L307ab:
	mov dl, 1
	test r8b, 1
	jne .L307a0
	lea rdx, [rdi + 4*r9]
	cmp dword ptr [r10 + rdx], eax
	sete dl
	jmp .L307a0
.L307c0:
	cmp eax, 3729596875
	jne .L307d8
	mov dword ptr [rip + game_objects_int_22ba94], 0
	mov byte ptr [rip + game_objects_byte_22ba91], 1
.L307d8:
	mov dword ptr [rip + game_objects_int_22b98c], 0
	mov ecx, dword ptr [rip + game_objects_int_22b984]
	mov dword ptr [rip + game_objects_int_22ba9c], ecx
	mov dword ptr [rip + game_objects_int_22baa0], eax
	mov eax, dword ptr [rip + game_objects_int_22b988]
	mov ecx, dword ptr [rip + game_objects_int_22b984]
	cmp eax, ecx
	sete al
	mov byte ptr [rip + game_objects_byte_22baa4], al
	lea rax, [rip + game_objects_byte_22ba99]
	jmp .L3091b
.L30817:
	mov esi, edx
	test dl, 1
	jne .L308df
	mov esi, edx
	test cl, cl
	je .L308df
	mov esi, dword ptr [rip + game_objects_int_22b390]
	test esi, esi
	jle .L308a4
	cmp dword ptr [rip + game_objects_int_22b3a0], eax
	jne .L308b4
	mov byte ptr [rip + game_objects_byte_22bae4], 0
	mov dword ptr [rip + game_objects_int_22b988], eax
	jmp .L308f6
.L30850:
	and r9d, 2147483644
	xor edi, edi
	lea rdx, [rip + game_objects_data_22b780]
	xor r8d, r8d
	jmp .L3087d
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L30870:
	add rdi, 4
	cmp r9, rdi
	je .L3077a
.L3087d:
	mov r10d, r8d
	mov r8b, 1
	test r10b, 1
	jne .L30870
	cmp dword ptr [rdx + 4*rdi], eax
	je .L30870
	cmp dword ptr [rdx + 4*rdi + 4], eax
	je .L30870
	cmp dword ptr [rdx + 4*rdi + 8], eax
	je .L30870
	cmp dword ptr [rdx + 4*rdi + 12], eax
	sete r8b
	jmp .L30870
.L308a4:
	mov byte ptr [rip + game_objects_byte_22bae4], 0
	lea rcx, [rip + game_objects_int_22b988]
	jmp .L308fd
.L308b4:
	mov r9d, 1
	lea rdi, [rip + game_objects_int_22b3c0]
.L308c1:
	mov r8, r9
	cmp rsi, r9
	je .L308d8
	lea r9, [r8 + 1]
	lea r10, [rdi + 32]
	cmp dword ptr [rdi], eax
	mov rdi, r10
	jne .L308c1
.L308d8:
	cmp r8, rsi
	setb sil
.L308df:
	test cl, cl
	je .L308ea
	mov byte ptr [rip + game_objects_byte_22bae4], 0
.L308ea:
	mov dword ptr [rip + game_objects_int_22b988], eax
	test sil, 1
	je .L308ff
.L308f6:
	lea rcx, [rip + game_objects_int_22b984]
.L308fd:
	mov dword ptr [rcx], eax
.L308ff:
	xor ecx, ecx
	test dl, 1
	cmovne ecx, eax
	mov dword ptr [rip + game_objects_int_22b98c], ecx
	mov byte ptr [rip + game_objects_byte_22ba91], 0
	lea rax, [rip + game_objects_byte_22ba90]
.L3091b:
	mov byte ptr [rax], 1
.L3091e:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	.globl inside_30926
inside_30926:
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size track_phone_screen_message, . - track_phone_screen_message
.endif

// Checks that a memory range lies within a few megabytes of the heap base.
.ifndef FROM_C_is_address_in_script_heap
	.section .text.is_address_in_script_heap,"ax",@progbits
	.globl is_address_in_script_heap
	.type is_address_in_script_heap,@function
is_address_in_script_heap:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdi
	test r14b, 7
	je .L30950
	xor eax, eax
.L30945:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L30950:
	mov rbx, rsi
	mov rsi, qword ptr [rip + game_objects_data_22b358]
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 32]
	lea rcx, [rax - 1]
	cmp rcx, r14
	jae .L309bb
	mov rcx, r14
	sub rcx, rax
	cmp rcx, 2097151
	ja .L309bb
	lea r15, [r14 + rbx]
	dec r15
	mov rsi, qword ptr [rip + game_objects_data_22b358]
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 32]
	lea rcx, [rax - 1]
	cmp rcx, r15
	jae .L309bb
	sub r15, rax
	mov al, 1
	cmp r15, 2097152
	jb .L30945
.L309bb:
	mov rsi, qword ptr [rip + game_objects_block_22b360]
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov rcx, qword ptr [rbp - 32]
	lea rdx, [rcx - 1]
	xor eax, eax
	cmp rdx, r14
	jae .L30945
	mov rdx, r14
	sub rdx, rcx
	cmp rdx, 16777215
	ja .L30945
	add rbx, r14
	dec rbx
	mov rsi, qword ptr [rip + game_objects_block_22b360]
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 32]
	lea rcx, [rax - 1]
	cmp rcx, rbx
	setb cl
	sub rbx, rax
	cmp rbx, 16777216
	setb al
	and al, cl
	jmp .L30945
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_address_in_script_heap, . - is_address_in_script_heap
.endif

// Validates a game array object and reads its entries into records.
.ifndef FROM_C_read_phone_app_array
	.section .text.read_phone_app_array,"ax",@progbits
	.globl read_phone_app_array
	.type read_phone_app_array,@function
read_phone_app_array:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rbx, rsi
	mov r15, rdi
	mov esi, 24
	call is_address_in_script_heap
	test al, al
	je .L30ca3
	lea rdi, [rbp - 96]
	mov edx, 24
	mov rsi, r15
	call memcpy_import
	mov r14, qword ptr [rbp - 88]
	mov eax, dword ptr [rbp - 80]
	mov qword ptr [rbp - 48], rax
	mov r13d, dword ptr [rbp - 76]
	mov esi, 40
	mov rdi, r14
	call is_address_in_script_heap
	test al, al
	je .L30ca3
	movabs r12, 72057594037927935
	lea rdi, [rbp - 96]
	mov edx, 40
	mov rsi, r14
	call memcpy_import
	mov rcx, qword ptr [rbp - 96]
	and rcx, r12
	xor eax, eax
	cmp rcx, qword ptr [rip + game_objects_block_22b370]
	jne .L30ca5
	cmp dword ptr [rbp - 80], 8
	jne .L30ca5
	xor eax, eax
	cmp dword ptr [rbp - 48], 0
	je .L30ca5
	mov r12d, dword ptr [rbp - 88]
	cmp r12d, 64
	ja .L30ca5
	cmp dword ptr [rbp - 48], r12d
	ja .L30ca5
	lea rdi, [rbx + 16]
	mov dword ptr [rbp - 56], r13d
	xor r13d, r13d
	mov edx, 816
	xor esi, esi
	call memset
	mov qword ptr [rbx], r15
	mov qword ptr [rbx + 8], r14
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rbx + 40], eax
	mov dword ptr [rbx + 44], r12d
	mov eax, dword ptr [rbp - 56]
	mov dword ptr [rbx + 48], eax
	add r14, 40
	lea r15, [rbp - 96]
	mov qword ptr [rbp - 56], r14
	jmp .L30b51
.L30b3a:
	xor esi, esi
	.byte 0x0f,0x1f,0x40,0x00
.L30b40:
	mov byte ptr [rbx + 56], sil
	inc r13
	cmp r13, qword ptr [rbp - 48]
	je .L30ca5
.L30b51:
	lea r12d, [8*r13]
	add r12, r14
	mov esi, 8
	mov rdi, r12
	call is_address_in_script_heap
	test al, al
	je .L30ca3
	mov edx, 8
	mov rdi, r15
	mov rsi, r12
	call memcpy_import
	mov r12, qword ptr [rbp - 96]
	mov esi, 16
	mov rdi, r12
	call is_address_in_script_heap
	test al, al
	je .L30ca3
	mov edx, 16
	mov rdi, r15
	mov rsi, r12
	call memcpy_import
	mov r14, qword ptr [rbp - 96]
	mov r12, qword ptr [rbp - 88]
	mov esi, 32
	mov rdi, r12
	call is_address_in_script_heap
	test al, al
	je .L30ca3
	mov edx, 32
	mov rdi, r15
	mov rsi, r12
	call memcpy_import
	mov ecx, dword ptr [rbp - 88]
	mov eax, dword ptr [rbp - 84]
	mov rdx, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 96]
	movabs rdi, 72057594037927935
	and rsi, rdi
	and r14, rdi
	test r13, r13
	je .L30c0e
	cmp r14, qword ptr [rbx + 24]
	jne .L30ca3
	cmp rsi, qword ptr [rbx + 32]
	jne .L30ca3
.L30c0e:
	mov qword ptr [rbx + 24], r14
	mov qword ptr [rbx + 32], rsi
	mov qword ptr [rbx + 16], r12
	mov dword ptr [rbx + 52], ecx
	mov dword ptr [rbx + 4*r13 + 60], ecx
	mov dword ptr [rbx + 4*r13 + 316], edx
	mov dword ptr [rbx + 4*r13 + 572], eax
	mov al, 1
	cmp byte ptr [rbx + 56], 0
	mov sil, 1
	lea r15, [rbp - 96]
	mov r14, qword ptr [rbp - 56]
	jne .L30b40
	mov edx, dword ptr [rip + game_objects_int_22b390]
	test edx, edx
	jle .L30b3a
	mov sil, 1
	cmp dword ptr [rip + game_objects_int_22b3a0], ecx
	je .L30b40
	mov r8d, 1
	lea rsi, [rip + game_objects_int_22b3c0]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L30c80:
	mov rdi, r8
	cmp rdx, r8
	je .L30c97
	lea r8, [rdi + 1]
	lea r9, [rsi + 32]
	cmp dword ptr [rsi], ecx
	mov rsi, r9
	jne .L30c80
.L30c97:
	cmp rdi, rdx
	setb sil
	jmp .L30b40
.L30ca3:
	xor eax, eax
.L30ca5:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size read_phone_app_array, . - read_phone_app_array
.endif

// Marks the heap card of a changed reference for the game's collector.
.ifndef FROM_C_mark_script_heap_card
	.section .text.mark_script_heap_card,"ax",@progbits
	.globl mark_script_heap_card
	.type mark_script_heap_card,@function
mark_script_heap_card:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	mov qword ptr [rbp - 32], rsi
	lea rsi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 32]
	mov rsi, qword ptr [rip + game_objects_data_22b358]
	lea rdi, [rbp - 24]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 24]
	lea rcx, [rax - 1]
	cmp rcx, r14
	jae .L30d7e
	sub r14, rax
	cmp r14, 2097151
	ja .L30d7e
	mov rsi, qword ptr [rip + game_objects_block_22b360]
	lea rdi, [rbp - 24]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 24]
	lea rcx, [rax - 1]
	cmp rcx, rbx
	jae .L30d7e
	mov rcx, rbx
	sub rcx, rax
	cmp rcx, 16777215
	ja .L30d7e
	mov rsi, qword ptr [rip + game_objects_data_22b368]
	lea rdi, [rbp - 24]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 24]
	mov rsi, qword ptr [rip + game_objects_block_22b360]
	lea rdi, [rbp - 24]
	mov edx, 8
	call memcpy_import
	sub rbx, qword ptr [rbp - 24]
	shr rbx, 9
	mov byte ptr [rbx + r14], 1
.L30d7e:
	add rsp, 16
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
	.size mark_script_heap_card, . - mark_script_heap_card
.endif

// Exported wrapper that adds a phone app.
.ifndef FROM_C_export_add_phone_app
	.section .text.export_add_phone_app,"ax",@progbits
	.globl export_add_phone_app
	.type export_add_phone_app,@function
export_add_phone_app:
	push rbp
	mov rbp, rsp
	call add_phone_app
	movzx eax, al
	pop rbp
	ret
	.byte 0x66,0x90
	.size export_add_phone_app, . - export_add_phone_app
.endif

// Exported wrapper that removes a phone app.
.ifndef FROM_C_export_remove_phone_app
	.section .text.export_remove_phone_app,"ax",@progbits
	.globl export_remove_phone_app
	.type export_remove_phone_app,@function
export_remove_phone_app:
	push rbp
	mov rbp, rsp
	call remove_phone_app
	movzx eax, al
	pop rbp
	ret
	.byte 0x66,0x90
	.size export_remove_phone_app, . - export_remove_phone_app
.endif

// Exported wrapper that returns an app's value.
.ifndef FROM_C_export_get_app_value
	.section .text.export_get_app_value,"ax",@progbits
	.globl export_get_app_value
	.type export_get_app_value,@function
export_get_app_value:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp get_phone_app_value
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size export_get_app_value, . - export_get_app_value
.endif

// Checks arguments and lists app ids.
.ifndef FROM_C_export_get_app_ids
	.section .text.export_get_app_ids,"ax",@progbits
	.globl export_get_app_ids
	.type export_get_app_ids,@function
export_get_app_ids:
	push rbp
	mov rbp, rsp
	mov edx, esi
	test rdi, rdi
	jne .L30dd6
	test edx, edx
	je .L30dd6
	mov eax, 4294967295
	pop rbp
	ret
.L30dd6:
	xor esi, esi
	pop rbp
	jmp export_list_phone_apps
	.byte 0x66,0x90
	.size export_get_app_ids, . - export_get_app_ids
.endif

// Checks arguments and lists app ids with values.
.ifndef FROM_C_export_app_ids_values
	.section .text.export_app_ids_values,"ax",@progbits
	.globl export_app_ids_values
	.type export_app_ids_values,@function
export_app_ids_values:
	push rbp
	mov rbp, rsp
	test edx, edx
	je .L30df2
	test rdi, rdi
	je .L30df8
	test rsi, rsi
	je .L30df8
.L30df2:
	pop rbp
	jmp export_list_phone_apps
.L30df8:
	mov eax, 4294967295
	pop rbp
	ret
	nop
	.size export_app_ids_values, . - export_app_ids_values
.endif

// Exported wrapper for the focused app.
.ifndef FROM_C_export_focused_app
	.section .text.export_focused_app,"ax",@progbits
	.globl export_focused_app
	.type export_focused_app,@function
export_focused_app:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp export_get_focused_app
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size export_focused_app, . - export_focused_app
.endif

// Exported wrapper for the phone item value.
.ifndef FROM_C_export_item_index
	.section .text.export_item_index,"ax",@progbits
	.globl export_item_index
	.type export_item_index,@function
export_item_index:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp export_get_phone_item
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size export_item_index, . - export_item_index
.endif

// Exported wrapper for the phone home value.
.ifndef FROM_C_export_home_state
	.section .text.export_home_state,"ax",@progbits
	.globl export_home_state
	.type export_home_state,@function
export_home_state:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp export_get_phone_home_state
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size export_home_state, . - export_home_state
.endif

// Exported wrapper for the phone open value.
.ifndef FROM_C_export_open_state
	.section .text.export_open_state,"ax",@progbits
	.globl export_open_state
	.type export_open_state,@function
export_open_state:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp export_get_phone_open_state
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size export_open_state, . - export_open_state
.endif

// Exported wrapper that copies an app's name.
.ifndef FROM_C_export_app_name
	.section .text.export_app_name,"ax",@progbits
	.globl export_app_name
	.type export_app_name,@function
export_app_name:
	push rbp
	mov rbp, rsp
	call copy_phone_app_name
	movzx eax, al
	pop rbp
	ret
	.byte 0x66,0x90
	.size export_app_name, . - export_app_name
.endif

// Exported wrapper around a phone check.
.ifndef FROM_C_export_is_phone_open
	.section .text.export_is_phone_open,"ax",@progbits
	.globl export_is_phone_open
	.type export_is_phone_open,@function
export_is_phone_open:
	push rbp
	mov rbp, rsp
	call set_phone_draw_list
	movzx eax, al
	pop rbp
	ret
	.byte 0x66,0x90
	.size export_is_phone_open, . - export_is_phone_open
.endif

// Second exported wrapper around the phone open check.
.ifndef FROM_C_export_is_phone_open_again
	.section .text.export_is_phone_open_again,"ax",@progbits
	.globl export_is_phone_open_again
	.type export_is_phone_open_again,@function
export_is_phone_open_again:
	push rbp
	mov rbp, rsp
	call install_sprite_hooks
	call is_phone_open
	movzx eax, al
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size export_is_phone_open_again, . - export_is_phone_open_again
.endif

// Stores the 80-byte table of functions used to draw on the phone.
.ifndef FROM_C_set_phone_screen_functions
	.section .text.set_phone_screen_functions,"ax",@progbits
	.globl set_phone_screen_functions
	.type set_phone_screen_functions,@function
set_phone_screen_functions:
	push rbp
	mov rbp, rsp
	movups xmm0, xmmword ptr [rdi + 64]
	movups xmmword ptr [rip + block_22bb28], xmm0
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmm2, xmmword ptr [rdi + 32]
	movups xmm3, xmmword ptr [rdi + 48]
	movups xmmword ptr [rip + block_22bb18], xmm3
	movups xmmword ptr [rip + block_22bb08], xmm2
	movups xmmword ptr [rip + block_22baf8], xmm1
	movups xmmword ptr [rip + block_22bae8], xmm0
	mov qword ptr [rip + long_22bb38], rsi
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_phone_screen_functions, . - set_phone_screen_functions
.endif

// Walks the game's textures to find the phone's and returns its value.
.ifndef FROM_C_get_phone_texture_info
	.section .text.get_phone_texture_info,"ax",@progbits
	.globl get_phone_texture_info
	.type get_phone_texture_info,@function
get_phone_texture_info:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov dword ptr [rbp - 8], 0
	mov qword ptr [rbp - 16], 0
	lea rdi, [rip + match_phone_screen_texture]
	lea rsi, [rbp - 16]
	call enumerate_game_textures
	mov rax, qword ptr [rbp - 16]
	movzx edx, byte ptr [rbp - 8]
	add rsp, 16
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_phone_texture_info, . - get_phone_texture_info
.endif

// Returns the text of the last failure of the story message functions.
.ifndef FROM_C_get_story_error_text
	.section .text.get_story_error_text,"ax",@progbits
	.globl get_story_error_text
	.type get_story_error_text,@function
get_story_error_text:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + game_objects_pointer_1be9a8]
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_story_error_text, . - get_story_error_text
.endif

// Reads the message threads from the story scripts' memory, with error texts.
.ifndef FROM_C_list_phone_message_threads
	.section .text.list_phone_message_threads,"ax",@progbits
	.globl list_phone_message_threads
	.type list_phone_message_threads,@function
list_phone_message_threads:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	mov qword ptr [rbp - 88], rdi
	mov dword ptr [rbp - 76], esi
	lea rax, [rbp - 76]
	mov qword ptr [rbp - 72], rax
	lea rax, [rbp - 88]
	mov qword ptr [rbp - 64], rax
	lea rdi, [rbp - 56]
	call get_script_heap_range
	test al, al
	je .L31ef4
	call read_game_frame_count
	sub eax, dword ptr [rip + game_objects_int_22bc8c]
	mov dword ptr [rbp - 28], 4294967295
	lea r14, [rip + data_15b0c2]
	mov qword ptr [rip + game_objects_pointer_1be9b0], r14
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	test cl, cl
	je .L31d6b
	cmp eax, 29999
	ja .L31d6b
	mov r15d, eax
	lea rdi, [rbp - 72]
	lea rsi, [rbp - 56]
	lea rdx, [rbp - 28]
	call read_thread_order_list
	mov bl, 1
	test al, al
	jne .L31d98
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	mov eax, r15d
.L31d6b:
	test cl, cl
	je .L31d7a
	cmp eax, 10000
	jae .L31d7a
	xor ebx, ebx
	jmp .L31d98
.L31d7a:
	lea rbx, [rbp - 56]
	mov rdi, rbx
	call locate_story_script_objects
	lea rdi, [rbp - 72]
	lea rdx, [rbp - 28]
	mov rsi, rbx
	call read_thread_order_list
	mov ebx, eax
.L31d98:
	lea rdi, [rbp - 56]
	call is_script_heap_unchanged
	test al, al
	je .L31ddd
.L31da5:
	cmp byte ptr [rip + game_objects_byte_22bc90], 0
	lea rax, [rip + aTheStorySScrip]
	lea rcx, [rip + aTheMessageThre]
	cmove rcx, rax
	test bl, bl
	cmovne rcx, qword ptr [rip + game_objects_pointer_1be9b0]
	mov qword ptr [rip + game_objects_pointer_1be9a8], rcx
	mov eax, 4294967295
	cmovne eax, dword ptr [rbp - 28]
	jmp .L31f07
.L31ddd:
	mov byte ptr [rip + game_objects_byte_22bc90], 0
	lea rdi, [rbp - 56]
	call get_script_heap_range
	test al, al
	je .L31ef4
	call read_game_frame_count
	sub eax, dword ptr [rip + game_objects_int_22bc8c]
	mov dword ptr [rbp - 28], 4294967295
	mov qword ptr [rip + game_objects_pointer_1be9b0], r14
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	test cl, cl
	je .L31e44
	cmp eax, 29999
	ja .L31e44
	mov r15d, eax
	lea rdi, [rbp - 72]
	lea rsi, [rbp - 56]
	lea rdx, [rbp - 28]
	call read_thread_order_list
	mov bl, 1
	test al, al
	jne .L31e71
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	mov eax, r15d
.L31e44:
	test cl, cl
	je .L31e53
	cmp eax, 10000
	jae .L31e53
	xor ebx, ebx
	jmp .L31e71
.L31e53:
	lea rbx, [rbp - 56]
	mov rdi, rbx
	call locate_story_script_objects
	lea rdi, [rbp - 72]
	lea rdx, [rbp - 28]
	mov rsi, rbx
	call read_thread_order_list
	mov ebx, eax
.L31e71:
	lea rdi, [rbp - 56]
	call is_script_heap_unchanged
	test al, al
	jne .L31da5
	mov byte ptr [rip + game_objects_byte_22bc90], 0
	lea rdi, [rbp - 56]
	call get_script_heap_range
	test al, al
	je .L31ef4
	call read_game_frame_count
	sub eax, dword ptr [rip + game_objects_int_22bc8c]
	mov dword ptr [rbp - 28], 4294967295
	mov qword ptr [rip + game_objects_pointer_1be9b0], r14
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	test cl, cl
	je .L31ee5
	cmp eax, 29999
	ja .L31ee5
	mov r14d, eax
	lea rdi, [rbp - 72]
	lea rsi, [rbp - 56]
	lea rdx, [rbp - 28]
	call read_thread_order_list
	mov bl, 1
	test al, al
	jne .L31f30
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	mov eax, r14d
.L31ee5:
	test cl, cl
	je .L31f12
	cmp eax, 10000
	jae .L31f12
	xor ebx, ebx
	jmp .L31f30
.L31ef4:
	lea rax, [rip + aTheScriptsMemo]
.L31efb:
	mov qword ptr [rip + game_objects_pointer_1be9a8], rax
	mov eax, 4294967295
.L31f07:
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L31f12:
	lea rbx, [rbp - 56]
	mov rdi, rbx
	call locate_story_script_objects
	lea rdi, [rbp - 72]
	lea rdx, [rbp - 28]
	mov rsi, rbx
	call read_thread_order_list
	mov ebx, eax
.L31f30:
	lea rdi, [rbp - 56]
	call is_script_heap_unchanged
	test al, al
	jne .L31da5
	mov byte ptr [rip + game_objects_byte_22bc90], 0
	lea rax, [rip + aTheGameKeepsTi]
	jmp .L31efb
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size list_phone_message_threads, . - list_phone_message_threads
.endif

// Unsure: acts on one message thread in the scripts' memory given by number.
.ifndef FROM_C_mark_message_thread_read
	.section .text.mark_message_thread_read,"ax",@progbits
	.globl mark_message_thread_read
	.type mark_message_thread_read,@function
mark_message_thread_read:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	mov dword ptr [rbp - 64], edi
	mov qword ptr [rbp - 96], rsi
	mov dword ptr [rbp - 60], edx
	lea rax, [rbp - 64]
	mov qword ptr [rbp - 88], rax
	lea rax, [rbp - 60]
	mov qword ptr [rbp - 80], rax
	lea rax, [rbp - 96]
	mov qword ptr [rbp - 72], rax
	lea rdi, [rbp - 56]
	call get_script_heap_range
	test al, al
	je .L3217f
	call read_game_frame_count
	sub eax, dword ptr [rip + game_objects_int_22bc8c]
	mov dword ptr [rbp - 28], 4294967295
	lea r14, [rip + data_15b0c2]
	mov qword ptr [rip + game_objects_pointer_1be9b0], r14
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	test cl, cl
	je .L31ff6
	cmp eax, 29999
	ja .L31ff6
	mov r15d, eax
	lea rdi, [rbp - 88]
	lea rsi, [rbp - 56]
	lea rdx, [rbp - 28]
	call clear_thread_unread_marks
	mov bl, 1
	test al, al
	jne .L32023
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	mov eax, r15d
.L31ff6:
	test cl, cl
	je .L32005
	cmp eax, 10000
	jae .L32005
	xor ebx, ebx
	jmp .L32023
.L32005:
	lea rbx, [rbp - 56]
	mov rdi, rbx
	call locate_story_script_objects
	lea rdi, [rbp - 88]
	lea rdx, [rbp - 28]
	mov rsi, rbx
	call clear_thread_unread_marks
	mov ebx, eax
.L32023:
	lea rdi, [rbp - 56]
	call is_script_heap_unchanged
	test al, al
	je .L32068
.L32030:
	cmp byte ptr [rip + game_objects_byte_22bc90], 0
	lea rax, [rip + aTheStorySScrip]
	lea rcx, [rip + aTheMessageThre]
	cmove rcx, rax
	test bl, bl
	cmovne rcx, qword ptr [rip + game_objects_pointer_1be9b0]
	mov qword ptr [rip + game_objects_pointer_1be9a8], rcx
	mov eax, 4294967295
	cmovne eax, dword ptr [rbp - 28]
	jmp .L32192
.L32068:
	mov byte ptr [rip + game_objects_byte_22bc90], 0
	lea rdi, [rbp - 56]
	call get_script_heap_range
	test al, al
	je .L3217f
	call read_game_frame_count
	sub eax, dword ptr [rip + game_objects_int_22bc8c]
	mov dword ptr [rbp - 28], 4294967295
	mov qword ptr [rip + game_objects_pointer_1be9b0], r14
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	test cl, cl
	je .L320cf
	cmp eax, 29999
	ja .L320cf
	mov r15d, eax
	lea rdi, [rbp - 88]
	lea rsi, [rbp - 56]
	lea rdx, [rbp - 28]
	call clear_thread_unread_marks
	mov bl, 1
	test al, al
	jne .L320fc
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	mov eax, r15d
.L320cf:
	test cl, cl
	je .L320de
	cmp eax, 10000
	jae .L320de
	xor ebx, ebx
	jmp .L320fc
.L320de:
	lea rbx, [rbp - 56]
	mov rdi, rbx
	call locate_story_script_objects
	lea rdi, [rbp - 88]
	lea rdx, [rbp - 28]
	mov rsi, rbx
	call clear_thread_unread_marks
	mov ebx, eax
.L320fc:
	lea rdi, [rbp - 56]
	call is_script_heap_unchanged
	test al, al
	jne .L32030
	mov byte ptr [rip + game_objects_byte_22bc90], 0
	lea rdi, [rbp - 56]
	call get_script_heap_range
	test al, al
	je .L3217f
	call read_game_frame_count
	sub eax, dword ptr [rip + game_objects_int_22bc8c]
	mov dword ptr [rbp - 28], 4294967295
	mov qword ptr [rip + game_objects_pointer_1be9b0], r14
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	test cl, cl
	je .L32170
	cmp eax, 29999
	ja .L32170
	mov r14d, eax
	lea rdi, [rbp - 88]
	lea rsi, [rbp - 56]
	lea rdx, [rbp - 28]
	call clear_thread_unread_marks
	mov bl, 1
	test al, al
	jne .L321bb
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	mov eax, r14d
.L32170:
	test cl, cl
	je .L3219d
	cmp eax, 10000
	jae .L3219d
	xor ebx, ebx
	jmp .L321bb
.L3217f:
	lea rax, [rip + aTheScriptsMemo]
.L32186:
	mov qword ptr [rip + game_objects_pointer_1be9a8], rax
	mov eax, 4294967295
.L32192:
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L3219d:
	lea rbx, [rbp - 56]
	mov rdi, rbx
	call locate_story_script_objects
	lea rdi, [rbp - 88]
	lea rdx, [rbp - 28]
	mov rsi, rbx
	call clear_thread_unread_marks
	mov ebx, eax
.L321bb:
	lea rdi, [rbp - 56]
	call is_script_heap_unchanged
	test al, al
	jne .L32030
	mov byte ptr [rip + game_objects_byte_22bc90], 0
	lea rax, [rip + aTheGameKeepsTi]
	jmp .L32186
	.byte 0x0f,0x1f,0x40,0x00
	.size mark_message_thread_read, . - mark_message_thread_read
.endif

// Reads the read state of a message from the scripts' memory.
.ifndef FROM_C_get_message_read_state
	.section .text.get_message_read_state,"ax",@progbits
	.globl get_message_read_state
	.type get_message_read_state,@function
get_message_read_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov ebx, edi
	xor r13d, r13d
	lea r15, [rbp - 96]
	lea r14, [rip + data_15b0c2]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L32210:
	mov rdi, r15
	call get_script_heap_range
	test al, al
	je .L323e6
	call read_game_frame_count
	sub eax, dword ptr [rip + game_objects_int_22bc8c]
	mov qword ptr [rip + game_objects_pointer_1be9b0], r14
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	test cl, cl
	je .L322d7
	cmp eax, 29999
	ja .L322d7
	mov rsi, qword ptr [rip + game_objects_data_22bbd8]
	test rsi, rsi
	je .L322d5
	mov r14d, eax
	mov rdx, qword ptr [rip + game_objects_data_22bb68]
	mov rdi, r15
	mov ecx, 8
	lea r8, [rbp - 64]
	call read_script_array_header
	test al, al
	je .L322f1
	mov dword ptr [rbp - 44], 4294967295
	test ebx, ebx
	je .L323a1
	cmp dword ptr [rbp - 56], 0
	je .L323a1
	xor r12d, r12d
	xor r14d, r14d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L322a0:
	mov rsi, qword ptr [rbp - 64]
	add rsi, r12
	mov edx, 8
	lea rdi, [rbp - 72]
	call memcpy_import
	mov rax, qword ptr [rbp - 72]
	cmp eax, ebx
	je .L32395
	inc r14
	mov eax, dword ptr [rbp - 56]
	add r12, 8
	cmp r14, rax
	jb .L322a0
	jmp .L323a1
.L322d5:
	mov cl, 1
.L322d7:
	test cl, cl
	je .L32310
.L322db:
	cmp eax, 10000
	jae .L32310
	xor r12d, r12d
	mov dword ptr [rbp - 44], 4294967295
	jmp .L323bd
.L322f1:
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	mov eax, r14d
	lea r14, [rip + data_15b0c2]
	test cl, cl
	jne .L322db
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L32310:
	mov rdi, r15
	call locate_story_script_objects
	mov rsi, qword ptr [rip + game_objects_data_22bbd8]
	mov dword ptr [rbp - 44], 4294967295
	test rsi, rsi
	je .L32390
	mov rdx, qword ptr [rip + game_objects_data_22bb68]
	mov rdi, r15
	mov ecx, 8
	lea r8, [rbp - 64]
	call read_script_array_header
	test al, al
	je .L32390
	mov r12b, 1
	test ebx, ebx
	je .L323bd
	cmp dword ptr [rbp - 56], 0
	je .L323bd
	xor r14d, r14d
	xor r15d, r15d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L32360:
	mov rsi, qword ptr [rbp - 64]
	add rsi, r14
	mov edx, 8
	lea rdi, [rbp - 72]
	call memcpy_import
	mov rax, qword ptr [rbp - 72]
	cmp eax, ebx
	je .L323a6
	inc r15
	mov eax, dword ptr [rbp - 56]
	add r14, 8
	cmp r15, rax
	jb .L32360
	jmp .L323b2
	.byte 0x66,0x90
.L32390:
	xor r12d, r12d
	jmp .L323bd
.L32395:
	shr rax, 32
	and eax, 2147483647
	mov dword ptr [rbp - 44], eax
.L323a1:
	mov r12b, 1
	jmp .L323b6
.L323a6:
	shr rax, 32
	and eax, 2147483647
	mov dword ptr [rbp - 44], eax
.L323b2:
	lea r15, [rbp - 96]
.L323b6:
	lea r14, [rip + data_15b0c2]
.L323bd:
	mov rdi, r15
	call is_script_heap_unchanged
	test al, al
	jne .L323fb
	mov byte ptr [rip + game_objects_byte_22bc90], 0
	inc r13d
	cmp r13d, 3
	jne .L32210
	lea rax, [rip + aTheGameKeepsTi]
	jmp .L323ed
.L323e6:
	lea rax, [rip + aTheScriptsMemo]
.L323ed:
	mov qword ptr [rip + game_objects_pointer_1be9a8], rax
	mov eax, 4294967295
	jmp .L3242f
.L323fb:
	cmp byte ptr [rip + game_objects_byte_22bc90], 0
	lea rax, [rip + aTheStorySScrip]
	lea rcx, [rip + aTheMessagesRea]
	cmove rcx, rax
	test r12b, r12b
	cmovne rcx, qword ptr [rip + game_objects_pointer_1be9b0]
	mov qword ptr [rip + game_objects_pointer_1be9a8], rcx
	mov eax, 4294967295
	cmovne eax, dword ptr [rbp - 44]
.L3242f:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x90
	.size get_message_read_state, . - get_message_read_state
.endif

// Reads the contacts from the story scripts' memory.
.ifndef FROM_C_list_phone_contacts
	.section .text.list_phone_contacts,"ax",@progbits
	.globl list_phone_contacts
	.type list_phone_contacts,@function
list_phone_contacts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov dword ptr [rbp - 48], esi
	mov r14, rdi
	xor r15d, r15d
	lea rbx, [rbp - 136]
	lea r13, [rip + data_15b0c2]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L32470:
	mov rdi, rbx
	call get_script_heap_range
	test al, al
	je .L3270d
	call read_game_frame_count
	mov r12d, eax
	sub r12d, dword ptr [rip + game_objects_int_22bc8c]
	mov qword ptr [rip + game_objects_pointer_1be9b0], r13
	movzx eax, byte ptr [rip + game_objects_byte_22bc90]
	test al, al
	je .L32599
	cmp r12d, 29999
	ja .L32599
	mov rsi, qword ptr [rip + game_objects_block_22bbe0]
	test rsi, rsi
	je .L32597
	mov rdx, qword ptr [rip + game_objects_block_22bb70]
	mov rdi, rbx
	mov ecx, 44
	lea r8, [rbp - 64]
	call read_script_array_header
	test al, al
	je .L325b8
	cmp dword ptr [rbp - 56], 0
	je .L326d0
	xor ebx, ebx
	xor r12d, r12d
	xor r13d, r13d
	jmp .L32516
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L32500:
	inc r12d
.L32503:
	inc r13
	mov eax, dword ptr [rbp - 56]
	add rbx, 44
	cmp r13, rax
	jae .L326d3
.L32516:
	mov rsi, qword ptr [rbp - 64]
	add rsi, rbx
	mov edx, 44
	lea rdi, [rbp - 108]
	call memcpy_import
	mov edx, dword ptr [rbp - 108]
	test edx, edx
	je .L32503
	mov eax, dword ptr [rbp - 72]
	cmp eax, 8
	ja .L32503
	cmp r12d, dword ptr [rbp - 48]
	jge .L32500
	movsxd rcx, r12d
	lea rcx, [rcx + 2*rcx]
	mov dword ptr [r14 + 8*rcx], edx
	mov dword ptr [r14 + 8*rcx + 4], eax
	xorps xmm0, xmm0
	movups xmmword ptr [r14 + 8*rcx + 8], xmm0
	test eax, eax
	je .L32500
	mov edx, dword ptr [rbp - 104]
	mov dword ptr [r14 + 8*rcx + 8], edx
	dec rax
	je .L32500
	mov edx, dword ptr [rbp - 100]
	mov dword ptr [r14 + 8*rcx + 12], edx
	cmp rax, 1
	je .L32500
	mov edx, dword ptr [rbp - 96]
	mov dword ptr [r14 + 8*rcx + 16], edx
	cmp rax, 2
	je .L32500
	mov eax, dword ptr [rbp - 92]
	mov dword ptr [r14 + 8*rcx + 20], eax
	jmp .L32500
.L32597:
	mov al, 1
.L32599:
	test al, al
	je .L325d0
.L3259d:
	cmp r12d, 10000
	jae .L325d0
	mov dword ptr [rbp - 44], 0
	mov r12d, 4294967295
	jmp .L326e6
.L325b8:
	movzx eax, byte ptr [rip + game_objects_byte_22bc90]
	test al, al
	jne .L3259d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L325d0:
	mov rdi, rbx
	call locate_story_script_objects
	mov rsi, qword ptr [rip + game_objects_block_22bbe0]
	mov r12d, 4294967295
	test rsi, rsi
	je .L326c7
	mov rdx, qword ptr [rip + game_objects_block_22bb70]
	mov rdi, rbx
	mov ecx, 44
	lea r8, [rbp - 64]
	call read_script_array_header
	mov dword ptr [rbp - 44], 0
	test al, al
	je .L326e6
	mov al, 1
	mov dword ptr [rbp - 44], eax
	cmp dword ptr [rbp - 56], 0
	je .L32708
	xor ebx, ebx
	xor r12d, r12d
	xor r13d, r13d
	jmp .L32646
	.byte 0x66,0x90
.L32630:
	inc r12d
.L32633:
	inc r13
	mov eax, dword ptr [rbp - 56]
	add rbx, 44
	cmp r13, rax
	jae .L326d8
.L32646:
	mov rsi, qword ptr [rbp - 64]
	add rsi, rbx
	mov edx, 44
	lea rdi, [rbp - 108]
	call memcpy_import
	mov edx, dword ptr [rbp - 108]
	test edx, edx
	je .L32633
	mov eax, dword ptr [rbp - 72]
	cmp eax, 8
	ja .L32633
	cmp r12d, dword ptr [rbp - 48]
	jge .L32630
	movsxd rcx, r12d
	lea rcx, [rcx + 2*rcx]
	mov dword ptr [r14 + 8*rcx], edx
	mov dword ptr [r14 + 8*rcx + 4], eax
	xorps xmm0, xmm0
	movups xmmword ptr [r14 + 8*rcx + 8], xmm0
	test eax, eax
	je .L32630
	mov edx, dword ptr [rbp - 104]
	mov dword ptr [r14 + 8*rcx + 8], edx
	dec rax
	je .L32630
	mov edx, dword ptr [rbp - 100]
	mov dword ptr [r14 + 8*rcx + 12], edx
	cmp rax, 1
	je .L32630
	mov edx, dword ptr [rbp - 96]
	mov dword ptr [r14 + 8*rcx + 16], edx
	cmp rax, 2
	je .L32630
	mov eax, dword ptr [rbp - 92]
	mov dword ptr [r14 + 8*rcx + 20], eax
	jmp .L32630
.L326c7:
	mov dword ptr [rbp - 44], 0
	jmp .L326e6
.L326d0:
	xor r12d, r12d
.L326d3:
	mov al, 1
	mov dword ptr [rbp - 44], eax
.L326d8:
	lea rbx, [rbp - 136]
	lea r13, [rip + data_15b0c2]
.L326e6:
	mov rdi, rbx
	call is_script_heap_unchanged
	test al, al
	jne .L32716
	mov byte ptr [rip + game_objects_byte_22bc90], 0
	inc r15d
	cmp r15d, 3
	jne .L32470
	jmp .L3274d
.L32708:
	xor r12d, r12d
	jmp .L326e6
.L3270d:
	lea rax, [rip + aTheScriptsMemo]
	jmp .L32754
.L32716:
	cmp byte ptr [rip + game_objects_byte_22bc90], 0
	lea rax, [rip + aTheStorySScrip]
	lea rcx, [rip + aTheContactsAre]
	cmove rcx, rax
	cmp byte ptr [rbp - 44], 0
	cmovne rcx, qword ptr [rip + game_objects_pointer_1be9b0]
	mov qword ptr [rip + game_objects_pointer_1be9a8], rcx
	mov eax, 4294967295
	cmovne eax, r12d
	jmp .L32760
.L3274d:
	lea rax, [rip + aTheGameKeepsTi]
.L32754:
	mov qword ptr [rip + game_objects_pointer_1be9a8], rax
	mov eax, 4294967295
.L32760:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	nop
	.size list_phone_contacts, . - list_phone_contacts
.endif

// Reads the SIM entries from the story scripts' memory.
.ifndef FROM_C_list_phone_sims
	.section .text.list_phone_sims,"ax",@progbits
	.globl list_phone_sims
	.type list_phone_sims,@function
list_phone_sims:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	mov qword ptr [rbp - 88], rdi
	mov dword ptr [rbp - 76], esi
	lea rax, [rbp - 76]
	mov qword ptr [rbp - 72], rax
	lea rax, [rbp - 88]
	mov qword ptr [rbp - 64], rax
	lea rdi, [rbp - 56]
	call get_script_heap_range
	test al, al
	je .L32984
	call read_game_frame_count
	sub eax, dword ptr [rip + game_objects_int_22bc8c]
	mov dword ptr [rbp - 28], 4294967295
	lea r14, [rip + data_15b0c2]
	mov qword ptr [rip + game_objects_pointer_1be9b0], r14
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	test cl, cl
	je .L327fb
	cmp eax, 29999
	ja .L327fb
	mov r15d, eax
	lea rdi, [rbp - 72]
	lea rsi, [rbp - 56]
	lea rdx, [rbp - 28]
	call read_sim_owner_entries
	mov bl, 1
	test al, al
	jne .L32828
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	mov eax, r15d
.L327fb:
	test cl, cl
	je .L3280a
	cmp eax, 10000
	jae .L3280a
	xor ebx, ebx
	jmp .L32828
.L3280a:
	lea rbx, [rbp - 56]
	mov rdi, rbx
	call locate_story_script_objects
	lea rdi, [rbp - 72]
	lea rdx, [rbp - 28]
	mov rsi, rbx
	call read_sim_owner_entries
	mov ebx, eax
.L32828:
	lea rdi, [rbp - 56]
	call is_script_heap_unchanged
	test al, al
	je .L3286d
.L32835:
	cmp byte ptr [rip + game_objects_byte_22bc90], 0
	lea rax, [rip + aTheStorySScrip]
	lea rcx, [rip + aTheSimsArenTIn]
	cmove rcx, rax
	test bl, bl
	cmovne rcx, qword ptr [rip + game_objects_pointer_1be9b0]
	mov qword ptr [rip + game_objects_pointer_1be9a8], rcx
	mov eax, 4294967295
	cmovne eax, dword ptr [rbp - 28]
	jmp .L32997
.L3286d:
	mov byte ptr [rip + game_objects_byte_22bc90], 0
	lea rdi, [rbp - 56]
	call get_script_heap_range
	test al, al
	je .L32984
	call read_game_frame_count
	sub eax, dword ptr [rip + game_objects_int_22bc8c]
	mov dword ptr [rbp - 28], 4294967295
	mov qword ptr [rip + game_objects_pointer_1be9b0], r14
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	test cl, cl
	je .L328d4
	cmp eax, 29999
	ja .L328d4
	mov r15d, eax
	lea rdi, [rbp - 72]
	lea rsi, [rbp - 56]
	lea rdx, [rbp - 28]
	call read_sim_owner_entries
	mov bl, 1
	test al, al
	jne .L32901
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	mov eax, r15d
.L328d4:
	test cl, cl
	je .L328e3
	cmp eax, 10000
	jae .L328e3
	xor ebx, ebx
	jmp .L32901
.L328e3:
	lea rbx, [rbp - 56]
	mov rdi, rbx
	call locate_story_script_objects
	lea rdi, [rbp - 72]
	lea rdx, [rbp - 28]
	mov rsi, rbx
	call read_sim_owner_entries
	mov ebx, eax
.L32901:
	lea rdi, [rbp - 56]
	call is_script_heap_unchanged
	test al, al
	jne .L32835
	mov byte ptr [rip + game_objects_byte_22bc90], 0
	lea rdi, [rbp - 56]
	call get_script_heap_range
	test al, al
	je .L32984
	call read_game_frame_count
	sub eax, dword ptr [rip + game_objects_int_22bc8c]
	mov dword ptr [rbp - 28], 4294967295
	mov qword ptr [rip + game_objects_pointer_1be9b0], r14
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	test cl, cl
	je .L32975
	cmp eax, 29999
	ja .L32975
	mov r14d, eax
	lea rdi, [rbp - 72]
	lea rsi, [rbp - 56]
	lea rdx, [rbp - 28]
	call read_sim_owner_entries
	mov bl, 1
	test al, al
	jne .L329c0
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	mov eax, r14d
.L32975:
	test cl, cl
	je .L329a2
	cmp eax, 10000
	jae .L329a2
	xor ebx, ebx
	jmp .L329c0
.L32984:
	lea rax, [rip + aTheScriptsMemo]
.L3298b:
	mov qword ptr [rip + game_objects_pointer_1be9a8], rax
	mov eax, 4294967295
.L32997:
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L329a2:
	lea rbx, [rbp - 56]
	mov rdi, rbx
	call locate_story_script_objects
	lea rdi, [rbp - 72]
	lea rdx, [rbp - 28]
	mov rsi, rbx
	call read_sim_owner_entries
	mov ebx, eax
.L329c0:
	lea rdi, [rbp - 56]
	call is_script_heap_unchanged
	test al, al
	jne .L32835
	mov byte ptr [rip + game_objects_byte_22bc90], 0
	lea rax, [rip + aTheGameKeepsTi]
	jmp .L3298b
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size list_phone_sims, . - list_phone_sims
.endif

// Reads the threads of one SIM from the scripts' memory.
.ifndef FROM_C_list_sim_message_threads
	.section .text.list_sim_message_threads,"ax",@progbits
	.globl list_sim_message_threads
	.type list_sim_message_threads,@function
list_sim_message_threads:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	mov dword ptr [rbp - 64], edi
	mov qword ptr [rbp - 96], rsi
	mov dword ptr [rbp - 60], edx
	lea rax, [rbp - 64]
	mov qword ptr [rbp - 88], rax
	lea rax, [rbp - 60]
	mov qword ptr [rbp - 80], rax
	lea rax, [rbp - 96]
	mov qword ptr [rbp - 72], rax
	lea rdi, [rbp - 56]
	call get_script_heap_range
	test al, al
	je .L32c0f
	call read_game_frame_count
	sub eax, dword ptr [rip + game_objects_int_22bc8c]
	mov dword ptr [rbp - 28], 4294967295
	lea r14, [rip + data_15b0c2]
	mov qword ptr [rip + game_objects_pointer_1be9b0], r14
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	test cl, cl
	je .L32a86
	cmp eax, 29999
	ja .L32a86
	mov r15d, eax
	lea rdi, [rbp - 88]
	lea rsi, [rbp - 56]
	lea rdx, [rbp - 28]
	call read_sim_thread_entries
	mov bl, 1
	test al, al
	jne .L32ab3
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	mov eax, r15d
.L32a86:
	test cl, cl
	je .L32a95
	cmp eax, 10000
	jae .L32a95
	xor ebx, ebx
	jmp .L32ab3
.L32a95:
	lea rbx, [rbp - 56]
	mov rdi, rbx
	call locate_story_script_objects
	lea rdi, [rbp - 88]
	lea rdx, [rbp - 28]
	mov rsi, rbx
	call read_sim_thread_entries
	mov ebx, eax
.L32ab3:
	lea rdi, [rbp - 56]
	call is_script_heap_unchanged
	test al, al
	je .L32af8
.L32ac0:
	cmp byte ptr [rip + game_objects_byte_22bc90], 0
	lea rax, [rip + aTheStorySScrip]
	lea rcx, [rip + aTheSimsThreads]
	cmove rcx, rax
	test bl, bl
	cmovne rcx, qword ptr [rip + game_objects_pointer_1be9b0]
	mov qword ptr [rip + game_objects_pointer_1be9a8], rcx
	mov eax, 4294967295
	cmovne eax, dword ptr [rbp - 28]
	jmp .L32c22
.L32af8:
	mov byte ptr [rip + game_objects_byte_22bc90], 0
	lea rdi, [rbp - 56]
	call get_script_heap_range
	test al, al
	je .L32c0f
	call read_game_frame_count
	sub eax, dword ptr [rip + game_objects_int_22bc8c]
	mov dword ptr [rbp - 28], 4294967295
	mov qword ptr [rip + game_objects_pointer_1be9b0], r14
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	test cl, cl
	je .L32b5f
	cmp eax, 29999
	ja .L32b5f
	mov r15d, eax
	lea rdi, [rbp - 88]
	lea rsi, [rbp - 56]
	lea rdx, [rbp - 28]
	call read_sim_thread_entries
	mov bl, 1
	test al, al
	jne .L32b8c
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	mov eax, r15d
.L32b5f:
	test cl, cl
	je .L32b6e
	cmp eax, 10000
	jae .L32b6e
	xor ebx, ebx
	jmp .L32b8c
.L32b6e:
	lea rbx, [rbp - 56]
	mov rdi, rbx
	call locate_story_script_objects
	lea rdi, [rbp - 88]
	lea rdx, [rbp - 28]
	mov rsi, rbx
	call read_sim_thread_entries
	mov ebx, eax
.L32b8c:
	lea rdi, [rbp - 56]
	call is_script_heap_unchanged
	test al, al
	jne .L32ac0
	mov byte ptr [rip + game_objects_byte_22bc90], 0
	lea rdi, [rbp - 56]
	call get_script_heap_range
	test al, al
	je .L32c0f
	call read_game_frame_count
	sub eax, dword ptr [rip + game_objects_int_22bc8c]
	mov dword ptr [rbp - 28], 4294967295
	mov qword ptr [rip + game_objects_pointer_1be9b0], r14
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	test cl, cl
	je .L32c00
	cmp eax, 29999
	ja .L32c00
	mov r14d, eax
	lea rdi, [rbp - 88]
	lea rsi, [rbp - 56]
	lea rdx, [rbp - 28]
	call read_sim_thread_entries
	mov bl, 1
	test al, al
	jne .L32c4b
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	mov eax, r14d
.L32c00:
	test cl, cl
	je .L32c2d
	cmp eax, 10000
	jae .L32c2d
	xor ebx, ebx
	jmp .L32c4b
.L32c0f:
	lea rax, [rip + aTheScriptsMemo]
.L32c16:
	mov qword ptr [rip + game_objects_pointer_1be9a8], rax
	mov eax, 4294967295
.L32c22:
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L32c2d:
	lea rbx, [rbp - 56]
	mov rdi, rbx
	call locate_story_script_objects
	lea rdi, [rbp - 88]
	lea rdx, [rbp - 28]
	mov rsi, rbx
	call read_sim_thread_entries
	mov ebx, eax
.L32c4b:
	lea rdi, [rbp - 56]
	call is_script_heap_unchanged
	test al, al
	jne .L32ac0
	mov byte ptr [rip + game_objects_byte_22bc90], 0
	lea rax, [rip + aTheGameKeepsTi]
	jmp .L32c16
	.byte 0x0f,0x1f,0x40,0x00
	.size list_sim_message_threads, . - list_sim_message_threads
.endif

// Finds the call manager in the scripts' memory and copies its state.
.ifndef FROM_C_read_phone_call_manager
	.section .text.read_phone_call_manager,"ax",@progbits
	.globl read_phone_call_manager
	.type read_phone_call_manager,@function
read_phone_call_manager:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov qword ptr [rbp - 184], rdi
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	mov qword ptr [rbp - 48], 0
	mov ebx, 3
	lea r14, [rbp - 208]
	lea r13, [rip + data_15b0c2]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L32cc0:
	mov rdi, r14
	call get_script_heap_range
	test al, al
	je .L32f47
	call read_game_frame_count
	sub eax, dword ptr [rip + game_objects_int_22bc8c]
	mov qword ptr [rip + game_objects_pointer_1be9b0], r13
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	test cl, cl
	je .L32e05
	cmp eax, 29999
	ja .L32e05
	cmp byte ptr [rip + game_objects_byte_22bc88], 1
	jne .L32d70
	mov r12d, eax
	mov eax, dword ptr [rip + game_objects_block_22bc70]
	mov dword ptr [rbp - 128], eax
	movups xmm0, xmmword ptr [rip + game_objects_block_22bc60]
	movaps xmmword ptr [rbp - 144], xmm0
	movups xmm0, xmmword ptr [rip + game_objects_block_22bc50]
	movaps xmmword ptr [rbp - 160], xmm0
	movups xmm0, xmmword ptr [rip + game_objects_block_22bc40]
	movaps xmmword ptr [rbp - 176], xmm0
	movzx esi, byte ptr [rip + game_objects_data_22bc74]
	movzx eax, byte ptr [rip + game_objects_data_22bc75]
	movzx edx, word ptr [rip + game_objects_data_22bc76]
	movsd xmm0, qword ptr [rip + game_objects_data_22bc78]
	mov rcx, qword ptr [rip + game_objects_long_22bc80]
	jmp .L32dad
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L32d70:
	mov r12d, eax
	movups xmm0, xmmword ptr [rip + game_objects_block_186c20]
	movaps xmmword ptr [rbp - 144], xmm0
	movups xmm0, xmmword ptr [rip + game_objects_block_186c10]
	movaps xmmword ptr [rbp - 160], xmm0
	movups xmm0, xmmword ptr [rip + game_objects_block_186c00]
	movaps xmmword ptr [rbp - 176], xmm0
	mov dword ptr [rbp - 128], 0
	xorps xmm0, xmm0
	mov al, 1
	xor ecx, ecx
	xor esi, esi
.L32dad:
	mov edi, dword ptr [rbp - 128]
	mov dword ptr [rbp - 64], edi
	movaps xmm1, xmmword ptr [rbp - 176]
	movaps xmm2, xmmword ptr [rbp - 160]
	movaps xmm3, xmmword ptr [rbp - 144]
	movaps xmmword ptr [rbp - 80], xmm3
	movaps xmmword ptr [rbp - 96], xmm2
	movaps xmmword ptr [rbp - 112], xmm1
	mov byte ptr [rbp - 60], sil
	mov byte ptr [rbp - 59], al
	mov word ptr [rbp - 58], dx
	movlps qword ptr [rbp - 56], xmm0
	mov qword ptr [rbp - 48], rcx
	mov rdi, r14
	lea rsi, [rbp - 112]
	call read_call_manager_state
	test al, al
	jne .L32f08
	movzx ecx, byte ptr [rip + game_objects_byte_22bc90]
	mov eax, r12d
.L32e05:
	mov r12d, 4294967295
	test cl, cl
	je .L32e1a
	cmp eax, 10000
	jb .L32f20
.L32e1a:
	mov rdi, r14
	call locate_story_script_objects
	cmp byte ptr [rip + game_objects_byte_22bc88], 1
	jne .L32e84
	mov eax, dword ptr [rip + game_objects_block_22bc70]
	mov dword ptr [rbp - 128], eax
	movups xmm0, xmmword ptr [rip + game_objects_block_22bc60]
	movaps xmmword ptr [rbp - 144], xmm0
	movups xmm0, xmmword ptr [rip + game_objects_block_22bc50]
	movaps xmmword ptr [rbp - 160], xmm0
	movups xmm0, xmmword ptr [rip + game_objects_block_22bc40]
	movaps xmmword ptr [rbp - 176], xmm0
	movzx esi, byte ptr [rip + game_objects_data_22bc74]
	movzx eax, byte ptr [rip + game_objects_data_22bc75]
	movzx edx, word ptr [rip + game_objects_data_22bc76]
	movsd xmm0, qword ptr [rip + game_objects_data_22bc78]
	mov rcx, qword ptr [rip + game_objects_long_22bc80]
	jmp .L32ebe
.L32e84:
	movups xmm0, xmmword ptr [rip + game_objects_block_186c20]
	movaps xmmword ptr [rbp - 144], xmm0
	movups xmm0, xmmword ptr [rip + game_objects_block_186c10]
	movaps xmmword ptr [rbp - 160], xmm0
	movups xmm0, xmmword ptr [rip + game_objects_block_186c00]
	movaps xmmword ptr [rbp - 176], xmm0
	mov dword ptr [rbp - 128], 0
	xorps xmm0, xmm0
	mov al, 1
	xor ecx, ecx
	xor esi, esi
.L32ebe:
	mov edi, dword ptr [rbp - 128]
	mov dword ptr [rbp - 64], edi
	movaps xmm1, xmmword ptr [rbp - 176]
	movaps xmm2, xmmword ptr [rbp - 160]
	movaps xmm3, xmmword ptr [rbp - 144]
	movaps xmmword ptr [rbp - 80], xmm3
	movaps xmmword ptr [rbp - 96], xmm2
	movaps xmmword ptr [rbp - 112], xmm1
	mov byte ptr [rbp - 60], sil
	mov byte ptr [rbp - 59], al
	mov word ptr [rbp - 58], dx
	movlps qword ptr [rbp - 56], xmm0
	mov qword ptr [rbp - 48], rcx
	mov rdi, r14
	lea rsi, [rbp - 112]
	call read_call_manager_state
	test al, al
	je .L32f20
.L32f08:
	mov eax, dword ptr [rbp - 112]
	dec eax
	xor r12d, r12d
	cmp eax, 3
	setb r12b
	mov r15b, 1
	jmp .L32f23
	.byte 0x0f,0x1f,0x40,0x00
.L32f20:
	xor r15d, r15d
.L32f23:
	mov rdi, r14
	call is_script_heap_unchanged
	test al, al
	jne .L32f87
	mov byte ptr [rip + game_objects_byte_22bc90], 0
	dec ebx
	jne .L32cc0
	lea rax, [rip + aTheGameKeepsTi]
	jmp .L32f4e
.L32f47:
	lea rax, [rip + aTheScriptsMemo]
.L32f4e:
	mov qword ptr [rip + game_objects_pointer_1be9a8], rax
.L32f55:
	mov r12d, 4294967295
	cmp dword ptr [rip + game_objects_data_22bc38], 2
	jl .L32f72
	lea rax, [rip + aMoreThanOneCal]
	mov qword ptr [rip + game_objects_pointer_1be9a8], rax
.L32f72:
	mov eax, r12d
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L32f87:
	cmp byte ptr [rip + game_objects_byte_22bc90], 0
	lea rcx, [rip + aTheStorySScrip]
	lea rax, [rip + aTheCallManager]
	cmove rax, rcx
	test r15b, r15b
	je .L32fac
	mov rax, qword ptr [rip + game_objects_pointer_1be9b0]
.L32fac:
	mov qword ptr [rip + game_objects_pointer_1be9a8], rax
	je .L32f55
	test r12d, r12d
	js .L32f55
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rip + game_objects_long_22bc80], rax
	movaps xmm0, xmmword ptr [rbp - 112]
	movaps xmm1, xmmword ptr [rbp - 96]
	movaps xmm2, xmmword ptr [rbp - 80]
	movaps xmm3, xmmword ptr [rbp - 64]
	movups xmmword ptr [rip + game_objects_block_22bc70], xmm3
	movups xmmword ptr [rip + game_objects_block_22bc60], xmm2
	movups xmmword ptr [rip + game_objects_block_22bc50], xmm1
	movups xmmword ptr [rip + game_objects_block_22bc40], xmm0
	mov byte ptr [rip + game_objects_byte_22bc88], 1
	mov rax, qword ptr [rbp - 184]
	test rax, rax
	je .L32f72
	mov rcx, rax
	mov eax, dword ptr [rbp - 64]
	mov dword ptr [rcx + 48], eax
	movaps xmm0, xmmword ptr [rbp - 112]
	movaps xmm1, xmmword ptr [rbp - 96]
	movaps xmm2, xmmword ptr [rbp - 80]
	movups xmmword ptr [rcx + 32], xmm2
	movups xmmword ptr [rcx + 16], xmm1
	movups xmmword ptr [rcx], xmm0
	jmp .L32f72
	nop dword ptr [rax]
	cmp byte ptr [rip + game_objects_byte_22bc88], 1
	jne inside_330e7
	.size read_phone_call_manager, . - read_phone_call_manager
.endif

// Rereads the call manager and keeps the copy when the read succeeds.
.ifndef FROM_C_refresh_call_manager_snapshot
	.section .text.refresh_call_manager_snapshot,"ax",@progbits
	.globl refresh_call_manager_snapshot
	.type refresh_call_manager_snapshot,@function
refresh_call_manager_snapshot:
	push rbp
	mov rbp, rsp
	sub rsp, 112
	lea rdi, [rbp - 104]
	call get_script_heap_range
	test al, al
	je .L330e2
	mov rax, qword ptr [rip + game_objects_long_22bc80]
	mov qword ptr [rbp - 16], rax
	movups xmm0, xmmword ptr [rip + game_objects_block_22bc70]
	movaps xmmword ptr [rbp - 32], xmm0
	movups xmm0, xmmword ptr [rip + game_objects_block_22bc60]
	movaps xmmword ptr [rbp - 48], xmm0
	movups xmm0, xmmword ptr [rip + game_objects_block_22bc50]
	movaps xmmword ptr [rbp - 64], xmm0
	movups xmm0, xmmword ptr [rip + game_objects_block_22bc40]
	movaps xmmword ptr [rbp - 80], xmm0
	lea rdi, [rbp - 104]
	lea rsi, [rbp - 80]
	call read_call_manager_state
	test al, al
	je .L330e2
	lea rdi, [rbp - 104]
	call is_script_heap_unchanged
	test al, al
	je .L330e2
	mov rax, qword ptr [rbp - 16]
	mov qword ptr [rip + game_objects_long_22bc80], rax
	movaps xmm0, xmmword ptr [rbp - 80]
	movaps xmm1, xmmword ptr [rbp - 64]
	movaps xmm2, xmmword ptr [rbp - 48]
	movaps xmm3, xmmword ptr [rbp - 32]
	movups xmmword ptr [rip + game_objects_block_22bc70], xmm3
	movups xmmword ptr [rip + game_objects_block_22bc60], xmm2
	movups xmmword ptr [rip + game_objects_block_22bc50], xmm1
	movups xmmword ptr [rip + game_objects_block_22bc40], xmm0
.L330e2:
	add rsp, 112
	pop rbp
	.globl inside_330e7
inside_330e7:
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size refresh_call_manager_snapshot, . - refresh_call_manager_snapshot
.endif

// Reads and validates the call manager's fields into a record.
.ifndef FROM_C_read_call_manager_state
	.section .text.read_call_manager_state,"ax",@progbits
	.globl read_call_manager_state
	.type read_call_manager_state,@function
read_call_manager_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	pxor xmm0, xmm0
	movdqa xmmword ptr [rbp - 48], xmm0
	movdqa xmmword ptr [rbp - 64], xmm0
	cmp dword ptr [rip + game_objects_data_22bc38], 1
	jne .L3324a
	mov r14, rdi
	mov r15, rsi
	mov rsi, qword ptr [rip + game_objects_block_22bc30]
	mov rdx, qword ptr [rip + game_objects_block_22bbc0]
	mov ecx, 48
	call is_script_object_valid
	test al, al
	je .L3324a
	mov rsi, qword ptr [rip + game_objects_block_22bc30]
	add rsi, 8
	lea rdi, [rbp - 72]
	mov edx, 8
	call memcpy_import
	mov rdx, qword ptr [rbp - 72]
	cmp rdx, qword ptr [rip + game_objects_long_22bc28]
	jne .L3324a
	lea rsi, [rip + game_objects_block_22bb60]
	lea rcx, [rbp - 72]
	lea r8, [rbp - 28]
	mov rdi, r14
	call read_current_call_entry
	test al, al
	je .L3324a
	mov rcx, r15
	mov rdx, qword ptr [r15 + 64]
	mov rbx, qword ptr [rbp - 72]
	test rdx, rdx
	je .L331d9
	cmp rbx, rdx
	je .L331d9
	cmp byte ptr [rcx + 53], 0
	jne .L331d9
	lea rsi, [rip + game_objects_block_22bb60]
	lea rcx, [rbp - 64]
	mov rdi, r14
	call read_call_entry_fields
	mov rcx, r15
	test al, al
	je .L331d9
	mov eax, dword ptr [rbp - 64]
	cmp eax, dword ptr [rcx + 24]
	jne .L331d9
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rcx + 32], eax
	mov eax, dword ptr [rbp - 36]
	add eax, -4
	cmp eax, 3
	setb al
	or byte ptr [rcx + 52], al
.L331d9:
	test rbx, rbx
	je .L33257
	lea rsi, [rip + game_objects_block_22bb60]
	lea rcx, [rbp - 64]
	mov rdi, r14
	mov rdx, rbx
	call read_call_entry_fields
	test al, al
	je .L3324a
	mov rcx, r15
	mov esi, dword ptr [r15]
	mov r9d, dword ptr [r15 + 24]
	cmp byte ptr [r15 + 53], 0
	sete dil
	mov eax, dword ptr [rbp - 64]
	cmp r9d, eax
	sete dl
	and dl, dil
	lea edi, [rsi - 1]
	xor r8d, r8d
	cmp edi, 2
	ja .L332f3
	test r9d, r9d
	jne .L332f3
	mov r8d, dword ptr [rcx + 4]
	cmp r8d, dword ptr [rbp - 52]
	jne .L332f0
	cmp dword ptr [rbp - 44], 0
	setne r8b
	jmp .L332f3
.L3324a:
	xor eax, eax
.L3324c:
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L33257:
	mov edx, dword ptr [rcx]
	dec edx
	cmp edx, 3
	setb dil
	cmp dword ptr [rcx + 24], 0
	mov eax, dword ptr [rbp - 28]
	sete sil
	and sil, dil
	test eax, eax
	jne .L3327b
	mov dword ptr [rcx + 56], 0
.L3327b:
	cmp dword ptr [rcx + 4], eax
	sete dil
	test sil, dil
	jne .L33462
	mov byte ptr [rcx + 53], 1
	cmp edx, 2
	jbe .L33329
	test eax, eax
	je .L33462
	cmp dword ptr [rcx + 56], eax
	je .L33462
	movups xmm0, xmmword ptr [rip + game_objects_block_186c00]
	movups xmmword ptr [rcx], xmm0
	movups xmm0, xmmword ptr [rip + game_objects_block_186c20]
	movups xmmword ptr [rcx + 32], xmm0
	movdqu xmm0, xmmword ptr [rip + game_objects_block_186c10]
	movdqu xmmword ptr [rcx + 16], xmm0
	mov dword ptr [rcx + 48], 0
	mov word ptr [rcx + 52], 0
	mov dword ptr [rcx], 2
	mov dword ptr [rcx + 56], eax
	mov dword ptr [rcx + 4], eax
	mov dword ptr [rcx + 8], 2
	jmp .L33462
.L332f0:
	xor r8d, r8d
.L332f3:
	mov r9d, dword ptr [rbp - 28]
	or dl, r8b
	je .L33320
	mov edx, dword ptr [rbp - 36]
	test edx, edx
	js .L33462
	mov dword ptr [rcx + 56], r9d
	mov byte ptr [rcx + 53], 0
	mov dil, 1
	cmp esi, 4
	jne .L333aa
	jmp .L333c1
.L33320:
	cmp edi, 2
	ja .L3336c
	mov byte ptr [rcx + 53], 1
.L33329:
	mov edx, dword ptr [rcx + 32]
	mov dword ptr [rcx], 4
	mov eax, 1
	test edx, 256
	jne .L33364
	mov esi, edx
	and esi, 140
	cmp esi, 128
	je .L33364
	cmp byte ptr [rcx + 52], 0
	setne al
	test dl, 66
	setne dl
	or dl, al
	movzx eax, dl
	or eax, 2
.L33364:
	mov dword ptr [rcx + 12], eax
	jmp .L33462
.L3336c:
	mov edx, dword ptr [rbp - 36]
	test edx, edx
	js .L33462
	mov dword ptr [rcx + 56], r9d
	movups xmm0, xmmword ptr [rip + game_objects_block_186c00]
	movups xmmword ptr [rcx], xmm0
	movups xmm0, xmmword ptr [rip + game_objects_block_186c10]
	movups xmmword ptr [rcx + 16], xmm0
	movdqu xmm0, xmmword ptr [rip + game_objects_block_186c20]
	movdqu xmmword ptr [rcx + 32], xmm0
	mov dword ptr [rcx + 48], 0
	mov word ptr [rcx + 52], 0
.L333aa:
	cmp edx, 7
	jne .L333b9
	mov dil, 1
	mov edx, 7
	jmp .L333c1
.L333b9:
	cmp dword ptr [rbp - 40], 2
	sete dil
.L333c1:
	lea esi, [rdx - 4]
	cmp esi, 3
	setb sil
	or sil, byte ptr [rcx + 52]
	mov byte ptr [rcx + 52], sil
	mov r8d, dword ptr [rbp - 52]
	mov dword ptr [rcx + 4], r8d
	cmp dword ptr [rbp - 44], 1
	mov r8d, 2
	mov r9d, 2
	sbb r9d, 0
	mov dword ptr [rcx + 8], r9d
	movq xmm0, qword ptr [rbp - 60]
	pshufd xmm0, xmm0, 225
	movq qword ptr [rcx + 16], xmm0
	mov dword ptr [rcx + 24], eax
	mov dword ptr [rcx + 28], edx
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rcx + 32], eax
	test dil, dil
	je .L3344d
	mov dword ptr [rcx], 4
	mov edx, 1
	test eax, 256
	jne .L33448
	mov edi, eax
	and edi, 140
	cmp edi, 128
	je .L33448
	test sil, sil
	setne dl
	test al, 66
	setne al
	or al, dl
	movzx edx, al
	or edx, 2
.L33448:
	mov dword ptr [rcx + 12], edx
	jmp .L33462
.L3344d:
	xor eax, eax
	cmp edx, 4
	setae al
	cmp edx, 2
	lea eax, [rax + rax + 1]
	cmovb eax, r8d
	mov dword ptr [rcx], eax
.L33462:
	mov qword ptr [rcx + 64], rbx
	mov al, 1
	jmp .L3324c
	nop dword ptr [rax]
	.size read_call_manager_state, . - read_call_manager_state
.endif

// Follows two pointers to the current call and reads it.
.ifndef FROM_C_read_current_call_entry
	.section .text.read_current_call_entry,"ax",@progbits
	.globl read_current_call_entry
	.type read_current_call_entry,@function
read_current_call_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r12, r8
	mov qword ptr [rbp - 48], rcx
	mov r13, rdx
	mov rbx, rsi
	mov r14, rdi
	mov rdx, qword ptr [rsi + 72]
	mov rsi, r13
	mov ecx, 96
	call is_script_object_valid
	test al, al
	je .L334be
	lea rsi, [r13 + 8]
	lea rdi, [rbp - 80]
	mov edx, 8
	call memcpy_import
	mov r15, qword ptr [rbp - 80]
	jmp .L334c1
.L334be:
	xor r15d, r15d
.L334c1:
	mov rdx, qword ptr [rbx + 80]
	mov rdi, r14
	mov rsi, r15
	mov ecx, 80
	call is_script_object_valid
	test al, al
	je .L3352b
	add r13, 44
	lea rdi, [rbp - 80]
	mov edx, 4
	mov rsi, r13
	call memcpy_import
	mov eax, dword ptr [rbp - 80]
	mov dword ptr [r12], eax
	add r15, 24
	lea rdi, [rbp - 80]
	mov edx, 8
	mov rsi, r15
	call memcpy_import
	mov rdx, qword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rax], rdx
	test rdx, rdx
	je .L3352f
	lea rcx, [rbp - 80]
	mov rdi, r14
	mov rsi, rbx
	call read_call_entry_fields
	jmp .L33531
.L3352b:
	xor eax, eax
	jmp .L33531
.L3352f:
	mov al, 1
.L33531:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size read_current_call_entry, . - read_current_call_entry
.endif

// Copies the fields of a call entry and checks their ranges.
.ifndef FROM_C_read_call_entry_fields
	.section .text.read_call_entry_fields,"ax",@progbits
	.globl read_call_entry_fields
	.type read_call_entry_fields,@function
read_call_entry_fields:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rcx
	mov r14, rdx
	mov rdx, qword ptr [rsi + 88]
	mov rsi, r14
	mov ecx, 96
	call is_script_object_valid
	test al, al
	je .L3366c
	lea rsi, [r14 + 8]
	lea rdi, [rbp - 44]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rbp - 60], eax
	lea rsi, [r14 + 20]
	lea rdi, [rbp - 44]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rbp - 56], eax
	lea rsi, [r14 + 24]
	lea rdi, [rbp - 44]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rbp - 52], eax
	lea rsi, [r14 + 40]
	lea rdi, [rbp - 44]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rbp - 48], eax
	lea rsi, [r14 + 64]
	lea rdi, [rbp - 44]
	mov edx, 2
	call memcpy_import
	movzx r12d, word ptr [rbp - 44]
	lea rsi, [r14 + 48]
	lea rdi, [rbp - 44]
	mov edx, 1
	call memcpy_import
	movzx r13d, byte ptr [rbp - 44]
	lea rsi, [r14 + 96]
	lea rdi, [rbp - 44]
	mov edx, 1
	call memcpy_import
	movsx r15d, byte ptr [rbp - 44]
	add r14, 97
	lea rdi, [rbp - 44]
	mov edx, 1
	mov rsi, r14
	call memcpy_import
	movsx eax, byte ptr [rbp - 44]
	mov ecx, dword ptr [rbp - 60]
	mov dword ptr [rbx], ecx
	mov ecx, dword ptr [rbp - 56]
	mov dword ptr [rbx + 4], ecx
	mov ecx, dword ptr [rbp - 52]
	mov dword ptr [rbx + 8], ecx
	mov ecx, dword ptr [rbp - 48]
	mov dword ptr [rbx + 12], ecx
	mov dword ptr [rbx + 16], r12d
	mov dword ptr [rbx + 20], r13d
	mov dword ptr [rbx + 24], r15d
	mov dword ptr [rbx + 28], eax
	cmp r13d, 2
	ja .L3366c
	cmp r15b, 3
	setb cl
	inc al
	cmp al, 9
	setb al
	and al, cl
	jmp .L3366e
.L3366c:
	xor eax, eax
.L3366e:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	nop dword ptr [rax]
	.size read_call_entry_fields, . - read_call_entry_fields
.endif

// Reads the order of the message threads and their read state.
.ifndef FROM_C_read_thread_order_list
	.section .text.read_thread_order_list,"ax",@progbits
	.globl read_thread_order_list
	.type read_thread_order_list,@function
read_thread_order_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	mov r15, rsi
	mov rsi, qword ptr [rip + game_objects_block_22bbd0]
	test rsi, rsi
	je .L33708
	mov r14, rdx
	mov rbx, rdi
	mov rdx, qword ptr [rip + game_objects_block_22bb60]
	lea r8, [rbp - 192]
	mov rdi, r15
	mov ecx, 24
	call read_script_array_header
	test al, al
	je .L33708
	mov rax, qword ptr [rbx]
	mov byte ptr [rbp - 56], 1
	cmp dword ptr [rax], 0
	je .L3370f
	mov rsi, qword ptr [rip + game_objects_data_22bbd8]
	test rsi, rsi
	je .L33714
	mov rdx, qword ptr [rip + game_objects_data_22bb68]
	lea r8, [rbp - 176]
	mov rdi, r15
	mov ecx, 8
	call read_script_array_header
	mov r12d, eax
	mov rax, qword ptr [rbx]
	cmp dword ptr [rax], 0
	jne .L33717
	jmp .L33743
.L33708:
	xor eax, eax
	jmp .L33be4
.L3370f:
	xor r12d, r12d
	jmp .L33743
.L33714:
	xor r12d, r12d
.L33717:
	mov rsi, qword ptr [rip + game_objects_block_22bbf0]
	test rsi, rsi
	je .L33743
	mov rdx, qword ptr [rip + game_objects_block_22bb80]
	lea r8, [rbp - 160]
	mov rdi, r15
	mov ecx, 4
	call read_script_array_header
	xor al, 1
	mov byte ptr [rbp - 56], al
.L33743:
	cmp dword ptr [rbp - 184], 0
	je .L33a8f
	mov qword ptr [rbp - 64], r15
	mov qword ptr [rbp - 144], r14
	mov qword ptr [rbp - 136], r12
	lea eax, [r12 - 1]
	movsx eax, al
	mov dword ptr [rbp - 112], eax
	xor r13d, r13d
	lea r15, [rip + game_objects_data_22bca0]
	xor edx, edx
	mov qword ptr [rbp - 104], rbx
	jmp .L33795
	nop
.L33780:
	mov edx, r12d
.L33783:
	inc r13
	mov eax, dword ptr [rbp - 184]
	cmp r13, rax
	jae .L3391e
.L33795:
	mov r12d, edx
	lea rsi, [2*r13]
	add rsi, r13
	shl rsi, 3
	add rsi, qword ptr [rbp - 192]
	mov edx, 24
	lea rdi, [rbp - 216]
	call memcpy_import
	cmp dword ptr [rbp - 216], 0
	js .L33780
	mov r14, qword ptr [rbp - 200]
	test r14, r14
	je .L33780
	mov rdx, qword ptr [rip + game_objects_data_22bb98]
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r14
	mov ecx, 16
	call is_script_object_valid
	test al, al
	je .L33780
	mov edx, 24
	lea rdi, [rbp - 96]
	mov rsi, r14
	call memcpy_import
	mov rsi, qword ptr [rbp - 88]
	test rsi, rsi
	jne .L338ae
	cmp dword ptr [rbp - 80], 0
	jne .L338ae
	mov qword ptr [rbp - 128], 0
	xor eax, eax
.L33822:
	mov dword ptr [rbp - 120], eax
	lea edx, [r12 + 1]
	cmp r12d, 255
	jg .L33783
	mov r15d, dword ptr [rbp - 208]
	xor esi, esi
	cmp byte ptr [rbp - 56], 0
	jne .L338ef
	mov esi, 4294967295
	cmp dword ptr [rbp - 152], 0
	je .L338ef
	mov dword ptr [rbp - 44], edx
	xor r14d, r14d
	xor ebx, ebx
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L33870:
	mov rsi, qword ptr [rbp - 160]
	add rsi, r14
	mov edx, 4
	lea rdi, [rbp - 96]
	call memcpy_import
	cmp dword ptr [rbp - 96], r15d
	je .L338e6
	inc rbx
	mov eax, dword ptr [rbp - 152]
	add r14, 4
	cmp rbx, rax
	jb .L33870
	mov rbx, qword ptr [rbp - 104]
	mov edx, dword ptr [rbp - 44]
	mov esi, 4294967295
	jmp .L338ef
.L338ae:
	mov rdi, qword ptr [rbp - 64]
	xor edx, edx
	mov ecx, 4
	lea r8, [rbp - 128]
	call read_script_array_header
	test al, al
	je .L33780
	mov eax, dword ptr [rbp - 80]
	cmp eax, 4096
	ja .L33780
	cmp eax, dword ptr [rbp - 120]
	jbe .L33822
	jmp .L33780
.L338e6:
	mov esi, ebx
	mov rbx, qword ptr [rbp - 104]
	mov edx, dword ptr [rbp - 44]
.L338ef:
	movsxd rax, r12d
	shl rax, 5
	lea rcx, [rip + game_objects_data_22bca0]
	mov dword ptr [rax + rcx], r15d
	mov r15, rcx
	mov dword ptr [rax + rcx + 4], esi
	movups xmm0, xmmword ptr [rbp - 128]
	movups xmmword ptr [rax + rcx + 8], xmm0
	mov ecx, dword ptr [rbp - 112]
	mov dword ptr [rax + r15 + 24], ecx
	jmp .L33783
.L3391e:
	mov rax, qword ptr [rbp - 144]
	mov dword ptr [rax], edx
	mov al, 1
	test edx, edx
	je .L33be4
	mov rcx, qword ptr [rbx]
	cmp dword ptr [rcx], 0
	je .L33be4
	lea rax, [rip + aTheOrderOfTheT]
	lea rcx, [rip + data_15b0c2]
	cmp byte ptr [rbp - 56], 0
	cmovne rcx, rax
	cmp edx, 256
	mov eax, 256
	mov dword ptr [rbp - 44], edx
	cmovl eax, edx
	lea rdx, [rip + aTheMessagesRea]
	mov eax, eax
	mov qword ptr [rbp - 56], rax
	cmp byte ptr [rbp - 136], 0
	cmovne rdx, rcx
	mov qword ptr [rip + game_objects_pointer_1be9b0], rdx
	je .L33a9b
	cmp dword ptr [rbp - 168], 0
	je .L33a9b
	xor ecx, ecx
	jmp .L339c6
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L339a0:
	lea r15, [rip + game_objects_data_22bca0]
	mov rax, qword ptr [rbp - 64]
	inc dword ptr [rax + r15 + 24]
.L339b0:
	mov rcx, qword ptr [rbp - 112]
	inc rcx
	mov eax, dword ptr [rbp - 168]
	cmp rcx, rax
	jae .L33a9b
.L339c6:
	mov qword ptr [rbp - 112], rcx
	lea rsi, [8*rcx]
	add rsi, qword ptr [rbp - 176]
	mov edx, 8
	lea rdi, [rbp - 96]
	call memcpy_import
	mov r13, qword ptr [rbp - 96]
	test r13d, r13d
	je .L339b0
	mov rax, r13
	movabs rcx, 4486007441326080
	and rax, rcx
	movabs rcx, 17592186044416
	cmp rax, rcx
	jne .L339b0
	cmp dword ptr [rbp - 44], 0
	jle .L339b0
	xor r14d, r14d
	jmp .L33a30
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L33a20:
	inc r14
	cmp r14, qword ptr [rbp - 56]
	lea r15, [rip + game_objects_data_22bca0]
	je .L339b0
.L33a30:
	mov rax, r14
	shl rax, 5
	mov qword ptr [rbp - 64], rax
	cmp dword ptr [rax + r15 + 16], 0
	je .L33a20
	lea rax, [rip + game_objects_data_22bca0]
	mov rcx, qword ptr [rbp - 64]
	lea rbx, [rcx + rax]
	add rbx, 8
	xor r15d, r15d
	xor r12d, r12d
	.byte 0x0f,0x1f,0x40,0x00
.L33a60:
	mov rsi, qword ptr [rbx]
	add rsi, r15
	mov edx, 4
	lea rdi, [rbp - 96]
	call memcpy_import
	cmp dword ptr [rbp - 96], r13d
	je .L339a0
	inc r12
	mov eax, dword ptr [rbx + 8]
	add r15, 4
	cmp r12, rax
	jb .L33a60
	jmp .L33a20
.L33a8f:
	mov dword ptr [r14], 0
	jmp .L33be2
.L33a9b:
	mov ebx, dword ptr [rbp - 44]
	cmp ebx, 2
	mov r11, qword ptr [rbp - 104]
	jl .L33b59
	mov eax, 1
	lea rcx, [rip + game_objects_data_22bcc0]
	jmp .L33af3
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L33ac0:
	xor r9d, r9d
.L33ac3:
	movsxd rdi, r9d
	shl rdi, 5
	mov dword ptr [rdi + r15], edx
	mov dword ptr [rdi + r15 + 4], esi
	movaps xmm0, xmmword ptr [rbp - 96]
	movups xmmword ptr [rdi + r15 + 8], xmm0
	mov rdx, qword ptr [rbp - 80]
	mov qword ptr [rdi + r15 + 24], rdx
	inc rax
	add rcx, 32
	cmp rax, qword ptr [rbp - 56]
	je .L33b59
.L33af3:
	mov rdi, rax
	shl rdi, 5
	mov edx, dword ptr [rdi + r15]
	mov esi, dword ptr [rdi + r15 + 4]
	movups xmm0, xmmword ptr [rdi + r15 + 8]
	movaps xmmword ptr [rbp - 96], xmm0
	mov rdi, qword ptr [rdi + r15 + 24]
	mov qword ptr [rbp - 80], rdi
	mov rdi, rcx
	mov r8, rax
	.byte 0x0f,0x1f,0x40,0x00
.L33b20:
	mov r9, r8
	dec r8
	mov r10d, r8d
	shl r10, 5
	cmp dword ptr [r10 + r15 + 4], esi
	jbe .L33ac3
	movaps xmm0, xmmword ptr [r10 + r15]
	movaps xmm1, xmmword ptr [r10 + r15 + 16]
	movaps xmmword ptr [rdi + 16], xmm1
	movaps xmmword ptr [rdi], xmm0
	lea r9, [r8 + 1]
	add rdi, -32
	cmp r9, 1
	jg .L33b20
	jmp .L33ac0
.L33b59:
	test ebx, ebx
	jle .L33be2
	mov r14d, 12
	xor r12d, r12d
	jmp .L33bbd
	.byte 0x0f,0x1f,0x40,0x00
.L33b70:
	lea esi, [r13 - 1]
	shl rsi, 2
	add rsi, qword ptr [r15 + 2*r14 - 16]
	mov edx, 4
	lea rdi, [rbp - 96]
	call memcpy_import
	mov eax, dword ptr [rbp - 96]
.L33b8e:
	mov ecx, dword ptr [r15 + 2*r14]
	mov r11, qword ptr [rbp - 104]
	mov rdx, qword ptr [r11 + 8]
	mov rdx, qword ptr [rdx]
	mov dword ptr [rdx + r14 - 12], ebx
	mov dword ptr [rdx + r14 - 8], r13d
	mov dword ptr [rdx + r14 - 4], eax
	mov dword ptr [rdx + r14], ecx
	inc r12
	add r14, 16
	cmp qword ptr [rbp - 56], r12
	je .L33be2
.L33bbd:
	mov rax, qword ptr [r11]
	movsxd rax, dword ptr [rax]
	cmp r12, rax
	jge .L33be2
	lea r15, [rip + game_objects_data_22bca0]
	mov ebx, dword ptr [r15 + 2*r14 - 24]
	mov r13d, dword ptr [r15 + 2*r14 - 8]
	test r13d, r13d
	jne .L33b70
	xor eax, eax
	jmp .L33b8e
.L33be2:
	mov al, 1
.L33be4:
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size read_thread_order_list, . - read_thread_order_list
.endif

// Searches the story scripts' memory for the seven objects the phone needs.
.ifndef FROM_C_locate_story_script_objects
	.section .text.locate_story_script_objects,"ax",@progbits
	.globl locate_story_script_objects
	.type locate_story_script_objects,@function
locate_story_script_objects:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 424
	mov r15, rdi
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 184], xmm0
	movups xmmword ptr [rbp - 200], xmm0
	movups xmmword ptr [rbp - 216], xmm0
	movups xmmword ptr [rbp - 232], xmm0
	movups xmmword ptr [rbp - 248], xmm0
	movups xmmword ptr [rbp - 264], xmm0
	movups xmmword ptr [rbp - 280], xmm0
	lea rdi, [rip + game_objects_data_22dca0]
	mov dword ptr [rbp - 64], 0
	mov edx, 1880
	xor esi, esi
	call memset
	lea rdi, [rip + game_objects_data_1be9c0]
	call find_script_program_record
	mov rbx, rax
	mov qword ptr [rbp - 392], rax
	lea rdi, [rip + game_objects_data_1be9e0]
	call find_script_program_record
	mov qword ptr [rbp - 384], rax
	lea rdi, [rip + game_objects_data_1bea00]
	call find_script_program_record
	mov qword ptr [rbp - 376], rax
	lea rdi, [rip + game_objects_data_1bea20]
	call find_script_program_record
	mov qword ptr [rbp - 368], rax
	lea rdi, [rip + game_objects_data_1bea40]
	call find_script_program_record
	mov qword ptr [rbp - 360], rax
	lea rdi, [rip + game_objects_data_1bea60]
	call find_script_program_record
	mov qword ptr [rbp - 352], rax
	lea rdi, [rip + game_objects_data_1bea80]
	call find_script_program_record
	mov qword ptr [rbp - 344], rax
	lea rdi, [rip + game_objects_data_186b70]
	call find_script_program_record
	mov r14, rax
	mov qword ptr [rbp - 336], rax
	lea rdi, [rip + game_objects_data_186b88]
	call find_script_program_record
	mov qword ptr [rbp - 328], rax
	lea rdi, [rip + game_objects_data_186ba0]
	call find_script_program_record
	mov qword ptr [rbp - 320], rax
	lea rdi, [rip + game_objects_data_186bb8]
	call find_script_program_record
	mov qword ptr [rbp - 312], rax
	lea rdi, [rip + game_objects_data_186bd0]
	call find_script_program_record
	mov qword ptr [rbp - 304], rax
	lea rdi, [rip + game_objects_data_186be8]
	call find_script_program_record
	mov qword ptr [rbp - 296], rax
	lea rdi, [rip + game_objects_data_186c38]
	call find_script_program_record
	mov qword ptr [rbp - 288], rax
	test rbx, rbx
	setne al
	test r14, r14
	setne cl
	and cl, al
	mov byte ptr [rip + game_objects_byte_22bc90], cl
	call read_game_frame_count
	mov dword ptr [rip + game_objects_int_22bc8c], eax
	cmp byte ptr [rip + game_objects_byte_22bc90], 0
	je .L34068
	mov r14, qword ptr [r15]
	mov rdx, qword ptr [r15 + 8]
	mov rax, rdx
	sub rax, r14
	add r14, 2097152
	cmp rax, 2097153
	cmovb r14, rdx
	lea rcx, [rbp - 392]
	mov rdi, r15
	mov rsi, r14
	call scan_script_memory_blocks
	cmp dword ptr [rip + game_objects_int_22e3e0], 0
	mov qword ptr [rbp - 56], r15
	jle .L33ec9
	mov qword ptr [rbp - 144], r14
	mov r14, qword ptr [rbp - 296]
	mov rax, qword ptr [rbp - 192]
	mov qword ptr [rbp - 80], rax
	mov rax, qword ptr [rbp - 184]
	mov qword ptr [rbp - 88], rax
	xor ebx, ebx
	lea r15, [rbp - 136]
	mov dword ptr [rbp - 64], 0
	jmp .L33e2f
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L33e20:
	inc rbx
	movsxd rax, dword ptr [rip + game_objects_int_22e3e0]
	cmp rbx, rax
	jge .L33ea8
.L33e2f:
	cmp dword ptr [rip + game_objects_int_22e3e4], 0
	jle .L33e20
	xor r13d, r13d
	jmp .L33e4f
	nop dword ptr [rax]
.L33e40:
	inc r13
	movsxd rax, dword ptr [rip + game_objects_int_22e3e4]
	cmp r13, rax
	jge .L33e20
.L33e4f:
	lea r12, [rip + game_objects_data_22dca0]
	mov rsi, qword ptr [r12 + 8*r13 + 64]
	mov rdi, qword ptr [rbp - 56]
	mov rdx, r14
	mov ecx, 48
	call is_script_object_valid
	test al, al
	je .L33e40
	mov rsi, qword ptr [r12 + 8*r13 + 64]
	add rsi, 8
	mov edx, 8
	mov rdi, r15
	call memcpy_import
	mov rax, qword ptr [rbp - 136]
	cmp rax, qword ptr [r12 + 8*rbx]
	jne .L33e40
	mov rcx, qword ptr [r12 + 8*r13 + 64]
	mov qword ptr [rbp - 88], rcx
	inc dword ptr [rbp - 64]
	mov qword ptr [rbp - 80], rax
	jmp .L33e20
.L33ea8:
	mov rax, qword ptr [rbp - 80]
	mov qword ptr [rbp - 192], rax
	mov rax, qword ptr [rbp - 88]
	mov qword ptr [rbp - 184], rax
	mov r15, qword ptr [rbp - 56]
	mov r14, qword ptr [rbp - 144]
.L33ec9:
	mov eax, dword ptr [rbp - 64]
	mov dword ptr [rbp - 176], eax
	cmp qword ptr [rbp - 280], 0
	je .L33ee6
	mov dword ptr [rbp - 224], 4294967295
.L33ee6:
	cmp qword ptr [rbp - 272], 0
	lea rbx, [rip + game_objects_data_22dca0]
	je .L33f01
	mov dword ptr [rbp - 220], 4294967295
.L33f01:
	cmp qword ptr [rbp - 264], 0
	je .L33f15
	mov dword ptr [rbp - 216], 4294967295
.L33f15:
	cmp qword ptr [rbp - 256], 0
	je .L33f29
	mov dword ptr [rbp - 212], 4294967295
.L33f29:
	cmp qword ptr [rbp - 248], 0
	je .L33f3d
	mov dword ptr [rbp - 208], 4294967295
.L33f3d:
	cmp qword ptr [rbp - 240], 0
	je .L33f51
	mov dword ptr [rbp - 204], 4294967295
.L33f51:
	cmp qword ptr [rbp - 232], 0
	je .L33f65
	mov dword ptr [rbp - 200], 4294967295
.L33f65:
	mov rsi, qword ptr [r15]
	lea rcx, [rbp - 392]
	mov rdi, r15
	mov rdx, r14
	call scan_script_memory_blocks
	cmp dword ptr [rbp - 176], 0
	jne .L34100
	cmp dword ptr [rip + game_objects_int_22e3e0], 0
	jle .L340f4
	mov rbx, qword ptr [rbp - 296]
	mov rax, qword ptr [rbp - 192]
	mov qword ptr [rbp - 80], rax
	mov rax, qword ptr [rbp - 184]
	mov qword ptr [rbp - 64], rax
	xor r13d, r13d
	lea r14, [rbp - 136]
	mov dword ptr [rbp - 88], 0
	jmp .L33fe3
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L33fd0:
	inc r13
	movsxd rax, dword ptr [rip + game_objects_int_22e3e0]
	cmp r13, rax
	jge .L340d2
.L33fe3:
	cmp dword ptr [rip + game_objects_int_22e3e4], 0
	jle .L33fd0
	xor r15d, r15d
	jmp .L3400f
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L34000:
	inc r15
	movsxd rax, dword ptr [rip + game_objects_int_22e3e4]
	cmp r15, rax
	jge .L33fd0
.L3400f:
	lea r12, [rip + game_objects_data_22dca0]
	mov rsi, qword ptr [r12 + 8*r15 + 64]
	mov rdi, qword ptr [rbp - 56]
	mov rdx, rbx
	mov ecx, 48
	call is_script_object_valid
	test al, al
	je .L34000
	mov rsi, qword ptr [r12 + 8*r15 + 64]
	add rsi, 8
	mov edx, 8
	mov rdi, r14
	call memcpy_import
	mov rax, qword ptr [rbp - 136]
	cmp rax, qword ptr [r12 + 8*r13]
	jne .L34000
	mov rcx, qword ptr [r12 + 8*r15 + 64]
	mov qword ptr [rbp - 64], rcx
	inc dword ptr [rbp - 88]
	mov qword ptr [rbp - 80], rax
	jmp .L33fd0
.L34068:
	xorps xmm0, xmm0
	movups xmmword ptr [rip + game_objects_block_22bc30], xmm0
	movups xmmword ptr [rip + game_objects_data_22bc20], xmm0
	movups xmmword ptr [rip + game_objects_block_22bc10], xmm0
	movups xmmword ptr [rip + game_objects_block_22bc00], xmm0
	movups xmmword ptr [rip + game_objects_block_22bbf0], xmm0
	movups xmmword ptr [rip + game_objects_block_22bbe0], xmm0
	movups xmmword ptr [rip + game_objects_block_22bbd0], xmm0
	movups xmmword ptr [rip + game_objects_block_22bbc0], xmm0
	movups xmmword ptr [rip + game_objects_block_22bbb0], xmm0
	movups xmmword ptr [rip + game_objects_block_22bba0], xmm0
	movups xmmword ptr [rip + game_objects_block_22bb90], xmm0
	movups xmmword ptr [rip + game_objects_block_22bb80], xmm0
	movups xmmword ptr [rip + game_objects_block_22bb70], xmm0
	movups xmmword ptr [rip + game_objects_block_22bb60], xmm0
	jmp .L3458b
.L340d2:
	mov rax, qword ptr [rbp - 80]
	mov qword ptr [rbp - 192], rax
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rbp - 184], rax
	lea rbx, [rip + game_objects_data_22dca0]
	mov eax, dword ptr [rbp - 88]
	jmp .L340f6
.L340f4:
	xor eax, eax
.L340f6:
	mov dword ptr [rbp - 176], eax
	mov r15, qword ptr [rbp - 56]
.L34100:
	mov rax, qword ptr [rbp - 328]
	mov qword ptr [rbp - 408], rax
	mov rax, qword ptr [rbp - 288]
	mov qword ptr [rbp - 400], rax
	mov r12d, 4
	jmp .L3413d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L34130:
	inc r12
	cmp r12, 7
	je .L34573
.L3413d:
	cmp dword ptr [rbx + 4*r12 + 1848], 0
	jle .L34130
	lea rdx, [r12 - 4]
	mov rax, r12
	shl rax, 5
	lea rcx, [rip + game_objects_data_1be9c0]
	mov eax, dword ptr [rax + rcx + 16]
	mov dword ptr [rbp - 88], eax
	xor eax, eax
	cmp r12, 4
	setne al
	lea rax, [rax + 2*rax]
	mov rsi, rax
	mov qword ptr [rbp - 152], rax
	shl eax, 5
	add rax, rcx
	add rax, 16
	mov qword ptr [rbp - 416], rax
	mov rax, qword ptr [rbp + 8*r12 - 392]
	mov qword ptr [rbp - 80], rax
	shl rdx, 9
	add rdx, rbx
	mov qword ptr [rbp - 64], rdx
	xor r14d, r14d
	mov qword ptr [rbp - 72], r12
	jmp .L341d3
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L341b0:
	mov r15, qword ptr [rbp - 56]
	lea rbx, [rip + game_objects_data_22dca0]
	mov r12, qword ptr [rbp - 72]
.L341bf:
	inc r14
	movsxd rax, dword ptr [rbx + 4*r12 + 1848]
	cmp r14, rax
	jge .L34130
.L341d3:
	mov rax, qword ptr [rbp - 64]
	mov rsi, qword ptr [rax + 8*r14 + 320]
	mov rdi, r15
	mov qword ptr [rbp - 144], rsi
	mov rdx, qword ptr [rbp - 80]
	mov ecx, dword ptr [rbp - 88]
	lea r8, [rbp - 168]
	call read_script_array_header
	test al, al
	je .L341bf
	mov rax, qword ptr [rbp - 152]
	mov rsi, qword ptr [rbp + 8*rax - 280]
	test rsi, rsi
	je .L341b0
	mov rax, qword ptr [rbp - 152]
	mov rdx, qword ptr [rbp + 8*rax - 392]
	mov rax, qword ptr [rbp - 416]
	mov ecx, dword ptr [rax]
	mov rdi, qword ptr [rbp - 56]
	lea r8, [rbp - 104]
	call read_script_array_header
	test al, al
	je .L341b0
	cmp dword ptr [rbp - 160], 0
	je .L341b0
	xor ebx, ebx
	xor r13d, r13d
	mov r12, qword ptr [rbp - 72]
	jmp .L34285
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L34260:
	xor ecx, ecx
	test r12d, r12d
	setne cl
.L34268:
	mov r12, qword ptr [rbp - 72]
	mov r13d, dword ptr [rbp - 44]
.L34270:
	add r13d, ecx
	inc rbx
	mov eax, dword ptr [rbp - 160]
	cmp rbx, rax
	jae .L3453e
.L34285:
	cmp r12, 4
	jne .L34340
	mov dword ptr [rbp - 44], r13d
	lea rsi, [4*rbx]
	add rsi, qword ptr [rbp - 168]
	mov edx, 4
	lea rdi, [rbp - 136]
	call memcpy_import
	mov r12d, dword ptr [rbp - 136]
	test r12d, r12d
	je .L34260
	cmp dword ptr [rbp - 96], 0
	je .L341b0
	xor r13d, r13d
	xor r15d, r15d
	jmp .L342f3
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L342e0:
	inc r15
	mov eax, dword ptr [rbp - 96]
	add r13, 24
	cmp r15, rax
	jae .L341b0
.L342f3:
	mov rsi, qword ptr [rbp - 104]
	add rsi, r13
	mov edx, 24
	lea rdi, [rbp - 136]
	call memcpy_import
	cmp dword ptr [rbp - 136], 0
	js .L342e0
	mov rsi, qword ptr [rbp - 104]
	add rsi, r13
	mov edx, 24
	lea rdi, [rbp - 456]
	call memcpy_import
	cmp dword ptr [rbp - 448], r12d
	jne .L342e0
	jmp .L34260
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L34340:
	cmp r12, 5
	jne .L343e0
	mov rsi, rbx
	shl rsi, 4
	add rsi, qword ptr [rbp - 168]
	mov edx, 16
	lea rdi, [rbp - 136]
	call memcpy_import
	xor ecx, ecx
	cmp dword ptr [rbp - 136], 0
	js .L34270
	mov r15, qword ptr [rbp - 128]
	shr r15, 32
	je .L34270
	cmp dword ptr [rbp - 96], 0
	je .L34270
	mov dword ptr [rbp - 44], r13d
	xor r12d, r12d
	xor r13d, r13d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L343a0:
	mov rsi, qword ptr [rbp - 104]
	add rsi, r12
	mov edx, 28
	lea rdi, [rbp - 136]
	call memcpy_import
	cmp dword ptr [rbp - 136], r15d
	je .L344f3
	inc r13
	mov eax, dword ptr [rbp - 96]
	add r12, 28
	cmp r13, rax
	jb .L343a0
	jmp .L34470
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L343e0:
	lea rsi, [rbx + 2*rbx]
	shl rsi, 3
	add rsi, qword ptr [rbp - 168]
	mov edx, 24
	lea rdi, [rbp - 456]
	call memcpy_import
	xor ecx, ecx
	cmp dword ptr [rbp - 456], 0
	js .L34270
	mov r15d, dword ptr [rbp - 448]
	test r15d, r15d
	je .L34270
	cmp dword ptr [rbp - 96], 0
	je .L34270
	mov dword ptr [rbp - 44], r13d
	xor r12d, r12d
	xor r13d, r13d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L34440:
	mov rsi, qword ptr [rbp - 104]
	add rsi, r12
	mov edx, 28
	lea rdi, [rbp - 136]
	call memcpy_import
	cmp dword ptr [rbp - 136], r15d
	je .L3447f
	mov eax, dword ptr [rbp - 96]
	inc r13
	add r12, 28
	cmp r13, rax
	jb .L34440
.L34470:
	mov r12, qword ptr [rbp - 72]
	mov r13d, dword ptr [rbp - 44]
	xor ecx, ecx
	jmp .L34270
.L3447f:
	mov r15, qword ptr [rbp - 440]
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r15
	mov rdx, qword ptr [rbp - 408]
	mov ecx, 16
	call is_script_object_valid
	test al, al
	mov r12, qword ptr [rbp - 72]
	mov r13d, dword ptr [rbp - 44]
	mov ecx, 0
	je .L34270
	mov edx, 24
	lea rdi, [rbp - 136]
	mov rsi, r15
	call memcpy_import
	mov rsi, qword ptr [rbp - 128]
	test rsi, rsi
	jne .L344fd
	cmp dword ptr [rbp - 120], 0
	jne .L344fd
	mov qword ptr [rbp - 432], 0
	xor eax, eax
.L344e3:
	mov dword ptr [rbp - 424], eax
	mov ecx, 1
	jmp .L34270
.L344f3:
	mov ecx, 1
	jmp .L34268
.L344fd:
	mov rdi, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 400]
	mov ecx, 4
	lea r8, [rbp - 432]
	call read_script_array_header
	xor ecx, ecx
	test al, al
	je .L34270
	mov eax, dword ptr [rbp - 120]
	cmp eax, 4096
	ja .L34270
	cmp eax, dword ptr [rbp - 424]
	jbe .L344e3
	jmp .L34270
.L3453e:
	cmp r13d, dword ptr [rbp + 4*r12 - 224]
	mov r15, qword ptr [rbp - 56]
	lea rbx, [rip + game_objects_data_22dca0]
	jbe .L341bf
	mov dword ptr [rbp + 4*r12 - 224], r13d
	mov rax, qword ptr [rbp - 144]
	mov qword ptr [rbp + 8*r12 - 280], rax
	jmp .L341bf
.L34573:
	lea rdi, [rip + game_objects_block_22bb60]
	lea rsi, [rbp - 392]
	mov edx, 224
	call memcpy_import
.L3458b:
	add rsp, 424
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	nop dword ptr [rax]
	.size locate_story_script_objects, . - locate_story_script_objects
.endif

// Walks a memory range and recognizes the wanted script objects.
.ifndef FROM_C_scan_script_memory_blocks
	.section .text.scan_script_memory_blocks,"ax",@progbits
	.globl scan_script_memory_blocks
	.type scan_script_memory_blocks,@function
scan_script_memory_blocks:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	mov rbx, rcx
	mov r14, rdx
	mov r15, rsi
	mov qword ptr [rbp - 64], rdi
	call get_script_type_base
	mov qword ptr [rbp - 152], rax
	cmp r15, r14
	jae .L349b6
	lea r12, [rip + game_objects_data_1be9c0]
	lea r13, [rbp - 80]
	mov qword ptr [rbp - 88], rbx
	mov qword ptr [rbp - 160], r14
	jmp .L345fd
	.byte 0x66,0x90
.L345f0:
	add r15, 8
	cmp r15, r14
	jae .L349b6
.L345fd:
	mov edx, 8
	lea rdi, [rbp - 144]
	mov rsi, r15
	call memcpy_import
	mov rax, qword ptr [rbp - 144]
	movabs rcx, 72057594037927935
	and rax, rcx
	mov rcx, r14
	sub rcx, r15
	cmp rcx, 41
	jb .L34920
	cmp rax, qword ptr [rbp - 152]
	jne .L34920
	lea rsi, [r15 + 32]
	mov edx, 8
	lea rdi, [rbp - 144]
	call memcpy_import
	mov rax, qword ptr [rbp - 144]
	mov qword ptr [rbp - 96], rax
	xor edi, edi
	mov qword ptr [rbp - 168], r15
	jmp .L3467d
	nop dword ptr [rax]
.L34670:
	inc rdi
	cmp rdi, 7
	je .L345f0
.L3467d:
	mov rax, qword ptr [rbp - 96]
	cmp rax, qword ptr [rbx + 8*rdi]
	jne .L34670
	mov rax, rdi
	shl rax, 5
	mov ecx, dword ptr [rax + r12 + 16]
	mov qword ptr [rbp - 48], rdi
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r15
	mov rdx, qword ptr [rbp - 96]
	mov r8, r13
	call read_script_array_header
	mov rdi, qword ptr [rbp - 48]
	test al, al
	je .L34670
	cmp rdi, 4
	jb .L346f6
	lea rax, [rip + game_objects_data_22dca0]
	movsxd rax, dword ptr [rax + 4*rdi + 1848]
	cmp rax, 63
	jg .L34670
	lea rcx, [rdi - 4]
	lea edx, [rax + 1]
	lea rsi, [rip + game_objects_data_22dca0]
	mov dword ptr [rsi + 4*rdi + 1848], edx
	shl rcx, 9
	add rcx, rsi
	mov qword ptr [rcx + 8*rax + 320], r15
	jmp .L34670
.L346f6:
	cmp dword ptr [rbp - 72], 0
	je .L34670
	xor ecx, ecx
	xor r14d, r14d
	xor r12d, r12d
	xor r13d, r13d
	xor ebx, ebx
	xor r15d, r15d
	jmp .L3476f
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L34720:
	mov rsi, qword ptr [rbp - 80]
	add rsi, r14
	mov edx, 8
.L3472c:
	lea rdi, [rbp - 144]
	call memcpy_import
	mov rcx, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 48]
	cmp dword ptr [rbp - 144], 0
	setne dl
.L3474a:
	movzx eax, dl
	add r15d, eax
	inc rbx
	mov eax, dword ptr [rbp - 72]
	add r13, 28
	add r12, 24
	add r14, 8
	add rcx, 44
	cmp rbx, rax
	jae .L348dd
.L3476f:
	cmp edi, 2
	mov qword ptr [rbp - 56], rcx
	je .L34840
	cmp edi, 1
	je .L34720
	test edi, edi
	jne .L34860
	mov rsi, qword ptr [rbp - 80]
	add rsi, r12
	mov edx, 24
	lea rdi, [rbp - 216]
	call memcpy_import
	xor edx, edx
	cmp dword ptr [rbp - 216], 0
	js .L34882
	mov rsi, qword ptr [rbp - 200]
	test rsi, rsi
	mov rdi, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	je .L3474a
	mov rax, qword ptr [rbp - 88]
	mov rdx, qword ptr [rax + 56]
	mov rdi, qword ptr [rbp - 64]
	mov qword ptr [rbp - 176], rsi
	mov ecx, 16
	call is_script_object_valid
	test al, al
	je .L3488f
	mov edx, 24
	lea rdi, [rbp - 144]
	mov rsi, qword ptr [rbp - 176]
	call memcpy_import
	mov rsi, qword ptr [rbp - 136]
	test rsi, rsi
	jne .L34893
	cmp dword ptr [rbp - 128], 0
	.byte 0x0f,0x85,0x78,0x00,0x00,0x00
	mov qword ptr [rbp - 192], 0
	xor eax, eax
	mov rdi, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
.L34830:
	mov dword ptr [rbp - 184], eax
	mov dl, 1
	jmp .L3474a
	nop dword ptr [rax]
.L34840:
	mov rsi, qword ptr [rbp - 80]
	add rsi, rcx
	mov edx, 44
	jmp .L3472c
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L34860:
	mov rsi, qword ptr [rbp - 80]
	add rsi, r13
	mov edx, 28
	lea rdi, [rbp - 144]
	call memcpy_import
	cmp dword ptr [rbp - 144], 0
	setne dl
.L34882:
	mov rdi, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	jmp .L3474a
.L3488f:
	xor edx, edx
	jmp .L34882
.L34893:
	mov rdi, qword ptr [rbp - 64]
	xor edx, edx
	mov ecx, 4
	lea r8, [rbp - 192]
	call read_script_array_header
	xor edx, edx
	test al, al
	mov rdi, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	je .L3474a
	mov eax, dword ptr [rbp - 128]
	xor edx, edx
	cmp eax, 4096
	ja .L3474a
	cmp eax, dword ptr [rbp - 184]
	jbe .L34830
	jmp .L3474a
.L348dd:
	mov rbx, qword ptr [rbp - 88]
	mov eax, r15d
	cmp r15d, dword ptr [rbx + 4*rdi + 168]
	mov r14, qword ptr [rbp - 160]
	mov r15, qword ptr [rbp - 168]
	lea r12, [rip + game_objects_data_1be9c0]
	lea r13, [rbp - 80]
	jbe .L34670
	mov dword ptr [rbx + 4*rdi + 168], eax
	mov qword ptr [rbx + 8*rdi + 112], r15
	jmp .L34670
	.byte 0x0f,0x1f,0x40,0x00
.L34920:
	test rax, rax
	je .L345f0
	cmp rax, qword ptr [rbx + 72]
	jne .L34981
	cmp dword ptr [rip + game_objects_int_22e3e0], 7
	jg .L345f0
	mov rdi, qword ptr [rbp - 64]
	mov rsi, rbx
	mov rdx, r15
	lea rcx, [rbp - 144]
	lea r8, [rbp - 216]
	call read_current_call_entry
	test al, al
	je .L345f0
	movsxd rax, dword ptr [rip + game_objects_int_22e3e0]
	lea ecx, [rax + 1]
	mov dword ptr [rip + game_objects_int_22e3e0], ecx
	lea rcx, [rip + game_objects_data_22dca0]
	mov qword ptr [rcx + 8*rax], r15
	jmp .L345f0
.L34981:
	cmp rax, qword ptr [rbx + 96]
	jne .L345f0
	movsxd rax, dword ptr [rip + game_objects_int_22e3e4]
	cmp rax, 31
	jg .L345f0
	lea ecx, [rax + 1]
	mov dword ptr [rip + game_objects_int_22e3e4], ecx
	lea rcx, [rip + game_objects_data_22dca0]
	mov qword ptr [rcx + 8*rax + 64], r15
	jmp .L345f0
.L349b6:
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size scan_script_memory_blocks, . - scan_script_memory_blocks
.endif

// Walks a list in script memory and zeroes the value of a matching entry.
.ifndef FROM_C_clear_thread_unread_marks
	.section .text.clear_thread_unread_marks,"ax",@progbits
	.globl clear_thread_unread_marks
	.type clear_thread_unread_marks,@function
clear_thread_unread_marks:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov qword ptr [rbp - 48], rdx
	mov r14, rsi
	mov rsi, qword ptr [rip + game_objects_block_22bbd0]
	test rsi, rsi
	je .L34b9a
	mov r12, rdi
	mov rdx, qword ptr [rip + game_objects_block_22bb60]
	lea r8, [rbp - 104]
	mov rdi, r14
	mov ecx, 24
	call read_script_array_header
	test al, al
	je .L34b9a
	mov al, 1
	cmp dword ptr [rbp - 96], 0
	je .L34ba0
	mov rax, qword ptr [r12]
	mov qword ptr [rbp - 56], rax
	mov rax, qword ptr [r12 + 8]
	mov qword ptr [rbp - 88], rax
	mov rax, qword ptr [r12 + 16]
	mov qword ptr [rbp - 80], rax
	xor r15d, r15d
	lea r12, [rbp - 152]
	jmp .L34a5f
	nop dword ptr [rax]
.L34a50:
	inc r15
	mov eax, dword ptr [rbp - 96]
	cmp r15, rax
	jae .L34b9e
.L34a5f:
	lea rsi, [r15 + 2*r15]
	shl rsi, 3
	add rsi, qword ptr [rbp - 104]
	mov edx, 24
	mov rdi, r12
	call memcpy_import
	cmp dword ptr [rbp - 152], 0
	js .L34a50
	mov r13, qword ptr [rbp - 136]
	test r13, r13
	je .L34a50
	mov rdx, qword ptr [rip + game_objects_data_22bb98]
	mov rdi, r14
	mov rsi, r13
	mov ecx, 16
	call is_script_object_valid
	test al, al
	je .L34a50
	mov edx, 24
	lea rdi, [rbp - 128]
	mov rsi, r13
	call memcpy_import
	mov rsi, qword ptr [rbp - 120]
	test rsi, rsi
	jne .L34af1
	cmp dword ptr [rbp - 112], 0
	jne .L34af1
	mov qword ptr [rbp - 72], 0
	mov rax, qword ptr [rbp - 56]
	mov eax, dword ptr [rax]
	cmp eax, dword ptr [rbp - 144]
	jne .L34a50
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax], 0
	jmp .L34a50
.L34af1:
	mov rdi, r14
	xor edx, edx
	mov ecx, 4
	lea r8, [rbp - 72]
	call read_script_array_header
	test al, al
	je .L34a50
	mov eax, dword ptr [rbp - 112]
	cmp eax, 4096
	ja .L34a50
	cmp eax, dword ptr [rbp - 64]
	ja .L34a50
	mov dword ptr [rbp - 64], eax
	mov rcx, qword ptr [rbp - 56]
	mov ecx, dword ptr [rcx]
	cmp ecx, dword ptr [rbp - 144]
	jne .L34a50
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [rcx], eax
	test eax, eax
	je .L34a50
	xor r13d, r13d
	xor ebx, ebx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L34b50:
	mov rax, qword ptr [rbp - 88]
	movsxd rax, dword ptr [rax]
	cmp rbx, rax
	jge .L34a50
	mov rsi, qword ptr [rbp - 72]
	add rsi, r13
	mov edx, 4
	lea rdi, [rbp - 128]
	call memcpy_import
	mov eax, dword ptr [rbp - 128]
	mov rcx, qword ptr [rbp - 80]
	mov rcx, qword ptr [rcx]
	mov dword ptr [rcx + 4*rbx], eax
	inc rbx
	mov rax, qword ptr [rbp - 48]
	movsxd rax, dword ptr [rax]
	add r13, 4
	cmp rbx, rax
	jl .L34b50
	jmp .L34a50
.L34b9a:
	xor eax, eax
	jmp .L34ba0
.L34b9e:
	mov al, 1
.L34ba0:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	nop
	.size clear_thread_unread_marks, . - clear_thread_unread_marks
.endif

// Reads the SIMs' owners from the scripts' memory into the result list.
.ifndef FROM_C_read_sim_owner_entries
	.section .text.read_sim_owner_entries,"ax",@progbits
	.globl read_sim_owner_entries
	.type read_sim_owner_entries,@function
read_sim_owner_entries:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r15, rsi
	mov rsi, qword ptr [rip + game_objects_data_22bbe8]
	test rsi, rsi
	je .L34c2f
	mov rbx, rdx
	mov r14, rdi
	mov rdx, qword ptr [rip + game_objects_data_22bb78]
	lea r8, [rbp - 96]
	mov rdi, r15
	mov ecx, 28
	call read_script_array_header
	test al, al
	je .L34c2f
	mov rsi, qword ptr [rip + game_objects_data_22bbf8]
	test rsi, rsi
	je .L34c36
	mov rdx, qword ptr [rip + game_objects_data_22bb88]
	lea r8, [rbp - 80]
	mov rdi, r15
	mov ecx, 16
	call read_script_array_header
	lea rcx, [rip + data_15b0c2]
	lea rdx, [rip + aTheSimsOwnersA]
	mov dword ptr [rbp - 44], eax
	test al, al
	cmovne rdx, rcx
	jmp .L34c44
.L34c2f:
	xor eax, eax
	jmp .L34d7f
.L34c36:
	lea rdx, [rip + aTheSimsOwnersA]
	mov dword ptr [rbp - 44], 0
.L34c44:
	mov qword ptr [rip + game_objects_pointer_1be9b0], rdx
	mov dword ptr [rbx], 0
	mov al, 1
	cmp dword ptr [rbp - 88], 0
	je .L34d7f
	mov qword ptr [rbp - 56], r14
	xor r13d, r13d
	lea r12, [rbp - 112]
	mov qword ptr [rbp - 64], rbx
	jmp .L34c89
	.byte 0x66,0x90
.L34c70:
	xor esi, esi
.L34c72:
	cmp esi, 1
	sbb edx, -1
	mov dword ptr [rbx], edx
	inc r13
	mov eax, dword ptr [rbp - 88]
	cmp r13, rax
	jae .L34d7d
.L34c89:
	lea rax, [8*r13]
	add rax, r13
	lea rsi, [rax + 2*rax]
	add rsi, r13
	add rsi, qword ptr [rbp - 96]
	mov edx, 28
	lea rdi, [rbp - 140]
	call memcpy_import
	mov eax, dword ptr [rbp - 140]
	test eax, eax
	setne cl
	and cl, byte ptr [rbp - 44]
	cmp cl, 1
	jne .L34d30
	cmp dword ptr [rbp - 72], 0
	mov ecx, 0
	je .L34d32
	xor r14d, r14d
	mov r15d, 1
	xor ecx, ecx
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L34ce0:
	mov ebx, ecx
	mov rsi, qword ptr [rbp - 80]
	add rsi, r14
	mov edx, 16
	mov rdi, r12
	call memcpy_import
	mov rcx, qword ptr [rbp - 104]
	mov rdx, rcx
	shr rdx, 32
	mov eax, dword ptr [rbp - 140]
	cmp eax, edx
	cmovne ecx, ebx
	cmp dword ptr [rbp - 112], 0
	cmovs ecx, ebx
	test eax, eax
	je .L34d32
	add r14, 16
	lea rdx, [r15 + 1]
	mov esi, dword ptr [rbp - 72]
	cmp r15, rsi
	mov r15, rdx
	jb .L34ce0
	jmp .L34d32
	.byte 0x0f,0x1f,0x40,0x00
.L34d30:
	xor ecx, ecx
.L34d32:
	mov rbx, qword ptr [rbp - 64]
	mov edx, dword ptr [rbx]
	test eax, eax
	je .L34c70
	mov r8, qword ptr [rbp - 56]
	mov rdi, qword ptr [r8]
	mov esi, 1
	cmp edx, dword ptr [rdi]
	jge .L34c72
	movsxd rdx, edx
	mov esi, dword ptr [rbp - 116]
	mov rdi, qword ptr [r8 + 8]
	mov rdi, qword ptr [rdi]
	lea rdx, [rdx + 2*rdx]
	mov dword ptr [rdi + 4*rdx], eax
	mov dword ptr [rdi + 4*rdx + 4], ecx
	mov dword ptr [rdi + 4*rdx + 8], esi
	mov esi, dword ptr [rbp - 140]
	mov edx, dword ptr [rbx]
	jmp .L34c72
.L34d7d:
	mov al, 1
.L34d7f:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x90
	.size read_sim_owner_entries, . - read_sim_owner_entries
.endif

// Copies the threads of a SIM from script memory into the output arrays.
.ifndef FROM_C_read_sim_thread_entries
	.section .text.read_sim_thread_entries,"ax",@progbits
	.globl read_sim_thread_entries
	.type read_sim_thread_entries,@function
read_sim_thread_entries:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r14, rsi
	mov rsi, qword ptr [rip + game_objects_block_22bc00]
	test rsi, rsi
	je .L34ed1
	mov rbx, rdx
	mov r15, rdi
	mov rdx, qword ptr [rip + game_objects_block_22bb90]
	lea r8, [rbp - 88]
	mov rdi, r14
	mov ecx, 24
	call read_script_array_header
	test al, al
	je .L34ed1
	mov rax, qword ptr [r15]
	cmp dword ptr [rax], 0
	mov al, 1
	je .L34ed3
	cmp dword ptr [rbp - 80], 0
	je .L34ed3
	mov qword ptr [rbp - 56], r14
	mov qword ptr [rbp - 48], rbx
	mov r13d, 1
	xor r12d, r12d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L34e10:
	mov rsi, qword ptr [rbp - 88]
	add rsi, r12
	mov edx, 24
	lea rdi, [rbp - 136]
	call memcpy_import
	cmp dword ptr [rbp - 136], 0
	js .L34eb0
	mov eax, dword ptr [rbp - 128]
	mov rcx, qword ptr [r15]
	cmp eax, dword ptr [rcx]
	jne .L34eb0
	mov rbx, qword ptr [rbp - 120]
	mov rdx, qword ptr [rip + game_objects_block_22bba0]
	mov r14, qword ptr [rip + game_objects_data_22bbc8]
	mov rdi, qword ptr [rbp - 56]
	mov rsi, rbx
	mov ecx, 16
	call is_script_object_valid
	test al, al
	je .L34eb0
	mov edx, 24
	lea rdi, [rbp - 112]
	mov rsi, rbx
	call memcpy_import
	mov rsi, qword ptr [rbp - 104]
	test rsi, rsi
	jne .L34e82
	cmp dword ptr [rbp - 96], 0
	je .L34ee2
.L34e82:
	mov rdi, qword ptr [rbp - 56]
	mov rdx, r14
	mov ecx, 4
	lea r8, [rbp - 72]
	call read_script_array_header
	test al, al
	je .L34eb0
	mov eax, dword ptr [rbp - 96]
	cmp eax, 4096
	ja .L34eb0
	cmp eax, dword ptr [rbp - 64]
	jbe .L34ef0
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L34eb0:
	mov rax, qword ptr [r15]
	cmp dword ptr [rax], 0
	je .L34eec
	add r12, 24
	lea rax, [r13 + 1]
	mov ecx, dword ptr [rbp - 80]
	cmp r13, rcx
	mov r13, rax
	jb .L34e10
	jmp .L34eec
.L34ed1:
	xor eax, eax
.L34ed3:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L34ee2:
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax], 0
.L34eec:
	mov al, 1
	jmp .L34ed3
.L34ef0:
	mov dword ptr [rbp - 64], eax
	mov r12, qword ptr [rbp - 48]
	mov dword ptr [r12], eax
	test eax, eax
	je .L34eec
	xor ebx, ebx
	lea r14, [rbp - 112]
.L34f05:
	mov rax, qword ptr [r15 + 8]
	movsxd rax, dword ptr [rax]
	cmp rbx, rax
	jge .L34eec
	lea rsi, [4*rbx]
	add rsi, qword ptr [rbp - 72]
	mov edx, 4
	mov rdi, r14
	call memcpy_import
	mov eax, dword ptr [rbp - 112]
	mov rcx, qword ptr [r15 + 16]
	mov rcx, qword ptr [rcx]
	mov dword ptr [rcx + 4*rbx], eax
	inc rbx
	movsxd rax, dword ptr [r12]
	cmp rbx, rax
	jl .L34f05
	jmp .L34eec
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size read_sim_thread_entries, . - read_sim_thread_entries
.endif

// Unsure: clears a byte of a game object when the given record meets several conditions.
.ifndef FROM_C_clear_flag_on_game_object
	.section .text.clear_flag_on_game_object,"ax",@progbits
	.globl clear_flag_on_game_object
	.type clear_flag_on_game_object,@function
clear_flag_on_game_object:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call get_weather_watch_target
	test rax, rax
	je .L5bb27
	cmp byte ptr [rip + byte_2d96b1], 0
	je .L5bb27
	cmp dword ptr [rbx + 16], 5
	jb .L5bb27
	mov rcx, qword ptr [rbx]
	cmp dword ptr [rcx + 16], 0
	je .L5bb2e
.L5bb27:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L5bb2e:
	cmp dword ptr [rcx + 24], 0
	je .L5bb27
	cmp dword ptr [rcx + 32], 0
	je .L5bb27
	cmp dword ptr [rax + 112], -1
	je .L5bb27
	mov byte ptr [rax + 133], 0
	jmp .L5bb27
	.size clear_flag_on_game_object, . - clear_flag_on_game_object
.endif

// Returns the object for a handle if it is valid or is the player's handle.
.ifndef FROM_C_get_person_object_of_handle
	.section .text.get_person_object_of_handle,"ax",@progbits
	.globl get_person_object_of_handle
	.type get_person_object_of_handle,@function
get_person_object_of_handle:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	movups xmm0, xmmword ptr [rdi]
	lea rdi, [rbp - 32]
	movaps xmmword ptr [rdi], xmm0
	call is_entity_vehicle_component
	test al, al
	jne .L5bbfb
	call get_player_handle
	xor ebx, ebx
	cmp qword ptr [rbp - 32], rax
	jne .L5bc0f
	cmp qword ptr [rbp - 24], rdx
	jne .L5bc0f
.L5bbfb:
	lea rdi, [rbp - 32]
	call resolve_object_pointer
	mov rbx, rax
	mov rdi, rax
	call note_person_object_fetched
.L5bc0f:
	mov rax, rbx
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size get_person_object_of_handle, . - get_person_object_of_handle
.endif

// Returns the handle of the player, or zero.
.ifndef FROM_C_get_player_handle
	.section .text.get_player_handle,"ax",@progbits
	.globl get_player_handle
	.type get_player_handle,@function
get_player_handle:
	push rbp
	mov rbp, rsp
	movabs rdi, 7237831195744897655
	call begin_native_call
	call finish_native_call
	test rax, rax
	je .L5bc42
	mov rcx, rax
	mov rax, qword ptr [rax]
	mov rdx, qword ptr [rcx + 8]
	jmp .L5bc46
.L5bc42:
	xor eax, eax
	xor edx, edx
.L5bc46:
	pop rbp
	ret
	.size get_player_handle, . - get_player_handle
.endif

// Marks the current thread when the game's own object of a person is handed out.
.ifndef FROM_C_note_person_object_fetched
	.section .text.note_person_object_fetched,"ax",@progbits
	.globl note_person_object_fetched
	.type note_person_object_fetched,@function
note_person_object_fetched:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	cmp dword ptr [rip + long_203d40], 0
	je .L5bc7b
	mov r14, qword ptr [rip + long_203d68]
	call get_thread_block_pointer
	mov edx, dword ptr [rip + long_203d40]
	and edx, 63
	xor ecx, ecx
	cmp r14, rax
	cmove rcx, rdx
	jmp .L5bc7d
.L5bc7b:
	xor ecx, ecx
.L5bc7d:
	mov eax, 1
	shl rax, cl
	test rbx, rbx
	je .L5bcb4
	mov rcx, qword ptr [rip + game_objects_long_2d9af0]
	test rcx, rax
	jne .L5bcb4
	cmp byte ptr [rbx + 48], 3
	jne .L5bcb4
	or rcx, rax
	mov qword ptr [rip + game_objects_long_2d9af0], rcx
	lea rdi, [rip + aGetsTheGameSOw]
	xor eax, eax
	call write_log_line_cc1cc
.L5bcb4:
	mov rax, rbx
	pop rbx
	pop r14
	pop rbp
	ret
	.size note_person_object_fetched, . - note_person_object_fetched
.endif

// Reads the full handle belonging to a small script handle.
.ifndef FROM_C_read_handle_by_index
	.section .text.read_handle_by_index,"ax",@progbits
	.globl read_handle_by_index
	.type read_handle_by_index,@function
read_handle_by_index:
	push rbp
	mov rbp, rsp
	mov rdx, rsi
	xor esi, esi
	pop rbp
	jmp find_catalogue_of_record
	.size read_handle_by_index, . - read_handle_by_index
.endif

// Writes the player's script handle and returns the player's object.
.ifndef FROM_C_get_player_index_and_object
	.section .text.get_player_index_and_object,"ax",@progbits
	.globl get_player_index_and_object
	.type get_player_index_and_object,@function
get_player_index_and_object:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	call get_player_handle
	lea r14, [rbp - 32]
	mov qword ptr [r14], rax
	mov qword ptr [r14 + 8], rdx
	mov rdi, r14
	call resolve_handle_pair
	mov dword ptr [rbx], eax
	mov rdi, r14
	call resolve_object_pointer
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_player_index_and_object, . - get_player_index_and_object
.endif

// Reads a named field of the game.
.ifndef FROM_C_gameFieldGet
	.section .text.gameFieldGet,"ax",@progbits
	.globl gameFieldGet
	.type gameFieldGet,@function
gameFieldGet:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 168
	movaps xmmword ptr [rbp - 80], xmm15
	movaps xmmword ptr [rbp - 96], xmm14
	movaps xmmword ptr [rbp - 112], xmm13
	movaps xmmword ptr [rbp - 128], xmm12
	movaps xmmword ptr [rbp - 144], xmm11
	movaps xmmword ptr [rbp - 160], xmm10
	movaps xmmword ptr [rbp - 176], xmm9
	movaps xmmword ptr [rbp - 192], xmm8
	movaps xmmword ptr [rbp - 208], xmm7
	movaps xmmword ptr [rbp - 224], xmm6
	mov rbx, r8
	mov r14, rdx
	xor r15d, r15d
	lea r12, [rip + game_objects_pointer_1eb4c0]
	xor r13d, r13d
.L71eab:
	test r14, r14
	je .L71ec1
	mov rsi, qword ptr [r13 + r12]
	mov rdi, r14
	call strcmp
	test eax, eax
	je .L71ed0
.L71ec1:
	add r13, 24
	cmp r13, 432
	jne .L71eab
	jmp .L71ed6
.L71ed0:
	add r12, r13
	mov r15, r12
.L71ed6:
	xor r14d, r14d
	test rbx, rbx
	je .L71f30
	mov rdi, r15
	call resolve_game_field_start
	test rax, rax
	je .L71f30
	mov ecx, dword ptr [r15 + 16]
	test ecx, ecx
	je .L71f08
	cmp ecx, 2
	je .L71f03
	cmp ecx, 1
	jne .L71f0c
	cvtss2sd xmm0, dword ptr [rax]
	jmp .L71f13
.L71f03:
	movzx eax, byte ptr [rax]
	jmp .L71f0f
.L71f08:
	mov eax, dword ptr [rax]
	jmp .L71f0f
.L71f0c:
	movzx eax, word ptr [rax]
.L71f0f:
	cvtsi2sd xmm0, eax
.L71f13:
	movaps xmm1, xmm0
	subsd xmm1, xmm0
	xorpd xmm2, xmm2
	ucomisd xmm1, xmm2
	jne .L71f30
	jp .L71f30
	movsd qword ptr [rbx], xmm0
	mov r14d, 1
.L71f30:
	mov eax, r14d
	movaps xmm6, xmmword ptr [rbp - 224]
	movaps xmm7, xmmword ptr [rbp - 208]
	movaps xmm8, xmmword ptr [rbp - 192]
	movaps xmm9, xmmword ptr [rbp - 176]
	movaps xmm10, xmmword ptr [rbp - 160]
	movaps xmm11, xmmword ptr [rbp - 144]
	movaps xmm12, xmmword ptr [rbp - 128]
	movaps xmm13, xmmword ptr [rbp - 112]
	movaps xmm14, xmmword ptr [rbp - 96]
	movaps xmm15, xmmword ptr [rbp - 80]
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size gameFieldGet, . - gameFieldGet
.endif

// Writes a named field of the game.
.ifndef FROM_C_gameFieldSet
	.section .text.gameFieldSet,"ax",@progbits
	.globl gameFieldSet
	.type gameFieldSet,@function
gameFieldSet:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 176
	movaps xmmword ptr [rbp - 64], xmm15
	movaps xmmword ptr [rbp - 80], xmm14
	movaps xmmword ptr [rbp - 96], xmm13
	movaps xmmword ptr [rbp - 112], xmm12
	movaps xmmword ptr [rbp - 128], xmm11
	movaps xmmword ptr [rbp - 144], xmm10
	movaps xmmword ptr [rbp - 160], xmm9
	movaps xmmword ptr [rbp - 176], xmm8
	movaps xmmword ptr [rbp - 192], xmm7
	movaps xmmword ptr [rbp - 208], xmm6
	mov rbx, rdx
	xor r15d, r15d
	lea r14, [rip + game_objects_pointer_1eb4c0]
	xor r12d, r12d
	movapd xmmword ptr [rbp - 224], xmm2
.L71ff5:
	test rbx, rbx
	je .L72012
	mov rsi, qword ptr [r12 + r14]
	mov rdi, rbx
	call strcmp
	movapd xmm2, xmmword ptr [rbp - 224]
	test eax, eax
	je .L72021
.L72012:
	add r12, 24
	cmp r12, 432
	jne .L71ff5
	jmp .L72027
.L72021:
	add r14, r12
	mov r15, r14
.L72027:
	movapd xmm0, xmm2
	subsd xmm0, xmm2
	xor ebx, ebx
	xorpd xmm1, xmm1
	ucomisd xmm0, xmm1
	jne .L7215d
	jp .L7215d
	mov rdi, r15
	call resolve_game_field_start
	test rax, rax
	je .L7215d
	mov r14, rax
	mov eax, dword ptr [r15 + 16]
	cmp eax, 1
	jne .L720ae
	movapd xmm0, xmmword ptr [rip + block_16b0e0]
	andpd xmm0, xmmword ptr [rbp - 224]
	movsd xmm1, qword ptr [rip + game_objects_long_16d378]
	ucomisd xmm1, xmm0
	jb .L7215d
	mov esi, 4
	mov rdi, r14
	call is_memory_writable
	test al, al
	je .L7215d
	xorps xmm0, xmm0
	cvtsd2ss xmm0, qword ptr [rbp - 224]
	movss dword ptr [r14], xmm0
	jmp .L72158
.L720ae:
	xor ecx, ecx
	cmp eax, 2
	sete dl
	test eax, eax
	movapd xmm2, xmmword ptr [rbp - 224]
	je .L720d2
	xorpd xmm0, xmm0
	jne .L720dc
.L720c8:
	movsd xmm1, qword ptr [rip + long_16d228]
	jmp .L720ea
.L720d2:
	movsd xmm0, qword ptr [rip + game_objects_long_16d320]
	je .L720c8
.L720dc:
	mov cl, dl
	lea rdx, [rip + game_objects_data_16bfa0]
	movsd xmm1, qword ptr [rdx + 8*rcx]
.L720ea:
	ucomisd xmm0, xmm2
	ja .L7215d
	ucomisd xmm2, xmm1
	ja .L7215d
	cmp eax, 2
	je .L7211d
	test eax, eax
	jne .L7213b
	mov esi, 4
	mov rdi, r14
	call is_memory_writable
	test al, al
	je .L7215d
	cvttsd2si eax, qword ptr [rbp - 224]
	mov dword ptr [r14], eax
	jmp .L72158
.L7211d:
	mov esi, 1
	mov rdi, r14
	call is_memory_writable
	test al, al
	je .L7215d
	cvttsd2si eax, qword ptr [rbp - 224]
	mov byte ptr [r14], al
	jmp .L72158
.L7213b:
	mov esi, 2
	mov rdi, r14
	call is_memory_writable
	test al, al
	je .L7215d
	cvttsd2si eax, qword ptr [rbp - 224]
	mov word ptr [r14], ax
.L72158:
	mov ebx, 1
.L7215d:
	mov eax, ebx
	movaps xmm6, xmmword ptr [rbp - 208]
	movaps xmm7, xmmword ptr [rbp - 192]
	movaps xmm8, xmmword ptr [rbp - 176]
	movaps xmm9, xmmword ptr [rbp - 160]
	movaps xmm10, xmmword ptr [rbp - 144]
	movaps xmm11, xmmword ptr [rbp - 128]
	movaps xmm12, xmmword ptr [rbp - 112]
	movaps xmm13, xmmword ptr [rbp - 96]
	movaps xmm14, xmmword ptr [rbp - 80]
	movaps xmm15, xmmword ptr [rbp - 64]
	add rsp, 176
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	lea rax, [rip + refuse_game_function_once]
	jmp inside_434d7
	.size gameFieldSet, . - gameFieldSet
.endif

// Copies where a named game field is, or why it is unavailable.
.ifndef FROM_C_describe_game_field
	.section .text.describe_game_field,"ax",@progbits
	.globl describe_game_field
	.type describe_game_field,@function
describe_game_field:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov ebx, edx
	mov r14, rsi
	mov r15, rdi
	mov r12d, 16
	lea r13, [rip + game_objects_pointer_1eb4c0]
.L721e2:
	test r15, r15
	je .L721f8
	mov rsi, qword ptr [r12 + r13 - 16]
	mov rdi, r15
	call strcmp
	test eax, eax
	je .L72250
.L721f8:
	add r12, 24
	cmp r12, 448
	jne .L721e2
	xor r12d, r12d
	lea r13, [rip + game_objects_pointer_1eb3e0]
.L7220f:
	test r15, r15
	je .L72228
	mov rsi, qword ptr [r12 + r13]
	mov rdi, r15
	call strcmp
	test eax, eax
	je .L722c7
.L72228:
	add r12, 8
	cmp r12, 224
	jne .L7220f
	lea rdi, [rip + aNoGameFieldOfT]
	mov rsi, r14
	mov edx, ebx
	call copy_text_to_buffer
	mov eax, 4294967295
	jmp .L722da
.L72250:
	xorps xmm0, xmm0
	lea r15, [rbp - 64]
	movaps xmmword ptr [r15], xmm0
	mov qword ptr [r15 + 16], 0
	movsxd rax, dword ptr [r12 + r13]
	lea rcx, [rip + game_objects_data_1a0254]
	movsxd rsi, dword ptr [rcx + 4*rax]
	add rsi, rcx
	mov rdi, r15
	call append_text_to_builder
	cmp dword ptr [r12 + r13 - 8], 1
	lea rcx, [rip + aOfTheGameSWeat]
	lea rsi, [rip + aOfTheGameSRela]
	cmove rsi, rcx
	mov rdi, rax
	call append_text_to_builder
	mov rax, qword ptr [r15]
	test rax, rax
	lea rdi, [rip + data_15b0c2]
	cmovne rdi, rax
	mov rsi, r14
	mov edx, ebx
	call copy_text_to_buffer
	mov rdi, qword ptr [r15]
	call free
	mov eax, 1
	jmp .L722da
.L722c7:
	lea rdi, [rip + aUnavailableNot]
	mov rsi, r14
	mov edx, ebx
	call copy_text_to_buffer
	xor eax, eax
.L722da:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size describe_game_field, . - describe_game_field
.endif

// Returns on a null field, else resolves its address.
.ifndef FROM_C_resolve_game_field_start
	.section .text.resolve_game_field_start,"ax",@progbits
	.globl resolve_game_field_start
	.type resolve_game_field_start,@function
resolve_game_field_start:
	test rdi, rdi
	.byte 0x74,0x1f
	.size resolve_game_field_start, . - resolve_game_field_start
.endif

// Returns the address of a field in its game object.
.ifndef FROM_C_resolve_game_field_address
	.section .text.resolve_game_field_address,"ax",@progbits
	.globl resolve_game_field_address
	.type resolve_game_field_address,@function
resolve_game_field_address:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call is_on_script_thread
	test al, al
	je .L72322
	cmp dword ptr [rbx + 8], 1
	jne .L72310
	call get_weather_watch_target
	jmp .L72315
	.globl inside_7230d
inside_7230d:
	xor eax, eax
	ret
.L72310:
	call find_weather_state_pointer
.L72315:
	test rax, rax
	je .L72322
	mov ecx, dword ptr [rbx + 12]
	add rax, rcx
	jmp .L72324
.L72322:
	xor eax, eax
.L72324:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size resolve_game_field_address, . - resolve_game_field_address
.endif

// Returns the money of a chosen kind.
.ifndef FROM_C_get_money_amount
	.section .text.get_money_amount,"ax",@progbits
	.globl get_money_amount
	.type get_money_amount,@function
get_money_amount:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov qword ptr [rbp - 24], 0
	mov rbx, -1
	cmp edi, 3
	ja .L7c474
	mov r14d, edi
	call is_on_script_thread
	test al, al
	je .L7c474
	mov eax, r14d
	lea rcx, [rip + game_objects_data_16bb20]
	mov edi, dword ptr [rcx + 4*rax]
	lea r14, [rbp - 24]
	mov rsi, r14
	call get_player_money_value
	xor ebx, ebx
	neg eax
	sbb rbx, rbx
	or rbx, qword ptr [r14]
.L7c474:
	mov rax, rbx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_money_amount, . - get_money_amount
.endif

// Adds or takes money and verifies the result.
.ifndef FROM_C_moneyAdd
	.section .text.moneyAdd,"ax",@progbits
	.globl moneyAdd
	.type moneyAdd,@function
moneyAdd:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov rbx, rsi
	mov r15d, edi
	call is_on_script_thread
	lea rcx, [rbx - 1000000000]
	xor r14d, r14d
	cmp rcx, -1999999999
	jb .L7c4d7
	test rbx, rbx
	je .L7c4d7
	test al, al
	je .L7c4d7
	cmp r15d, 2
	ja .L7c4c6
	test r15d, r15d
	je .L7c4e7
	test rbx, rbx
	jns .L7c4e7
.L7c4c6:
	lea rdi, [rip + aMoneyaddOnlyTh]
	xor r14d, r14d
	xor eax, eax
	call write_log_line_cc1cc
.L7c4d7:
	mov eax, r14d
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L7c4e7:
	cmp r15d, 2
	jne .L7c4f6
	cmp rbx, 16777216
	jg .L7c4d7
.L7c4f6:
	xor r12d, r12d
	cmp r15d, 1
	sete r12b
	inc r12d
	test r15d, r15d
	cmove r12d, r15d
	test rbx, rbx
	js .L7c55b
	xor r14d, r14d
	lea rdx, [rbp - 48]
	mov qword ptr [rdx], r14
	mov qword ptr [rbp - 40], r14
	mov edi, r12d
	mov rsi, rbx
	call list_money_item_amounts
	test eax, eax
	jne .L7c4d7
	cmp qword ptr [rbp - 48], rbx
	jl .L7c4d7
	lea r14, [rbp - 40]
	mov edi, r12d
	mov rsi, rbx
	mov rdx, r14
	call give_player_money
	test eax, eax
	sete al
	cmp qword ptr [r14], rbx
	sete cl
	and cl, al
	movzx r14d, cl
	jmp .L7c4d7
.L7c55b:
	neg rbx
	mov edi, r12d
	mov rsi, rbx
	call take_player_money
	xor r14d, r14d
	test eax, eax
	sete r14b
	jmp .L7c4d7
	.size moneyAdd, . - moneyAdd
.endif

// Adds 250000 to the first money account.
.ifndef FROM_C_add_fixed_money_amount
	.section .text.add_fixed_money_amount,"ax",@progbits
	.globl add_fixed_money_amount
	.type add_fixed_money_amount,@function
add_fixed_money_amount:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov qword ptr [rbp - 16], 0
	xor ebx, ebx
	call is_on_script_thread
	test al, al
	je .L7c5a7
	lea rdx, [rbp - 16]
	mov esi, 250000
	xor edi, edi
	call give_player_money
	xor ebx, ebx
	test eax, eax
	sete bl
.L7c5a7:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size add_fixed_money_amount, . - add_fixed_money_amount
.endif

// Script function that binds an entity to an animation scene.
.ifndef FROM_C_animSceneBind
	.section .text.animSceneBind,"ax",@progbits
	.globl animSceneBind
	.type animSceneBind,@function
animSceneBind:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 208
	movaps xmmword ptr [rbp - 64], xmm15
	movaps xmmword ptr [rbp - 80], xmm14
	movaps xmmword ptr [rbp - 96], xmm13
	movaps xmmword ptr [rbp - 112], xmm12
	movaps xmmword ptr [rbp - 128], xmm11
	movaps xmmword ptr [rbp - 144], xmm10
	movaps xmmword ptr [rbp - 160], xmm9
	movaps xmmword ptr [rbp - 176], xmm8
	movaps xmmword ptr [rbp - 192], xmm7
	movaps xmmword ptr [rbp - 208], xmm6
	mov r14d, ecx
	mov eax, edx
	mov qword ptr [rbp - 240], rax
	movups xmm0, xmmword ptr [r8]
	movups xmmword ptr [rbp - 232], xmm0
	mov qword ptr [rbp - 216], 0
	xor ebx, ebx
	lea r15, [rip + game_objects_data_385fd0]
	xor r12d, r12d
.L85c37:
	test r14d, r14d
	je .L85c4b
	cmp dword ptr [r12 + r15], r14d
	jne .L85c4b
	call is_on_script_thread
	test al, al
	jne .L85c5a
.L85c4b:
	add r12, 96
	cmp r12, 1536
	jne .L85c37
	jmp .L85c60
.L85c5a:
	add r15, r12
	mov rbx, r15
.L85c60:
	lea rdx, [rbp - 240]
	lea r14, [rbp - 256]
	mov rdi, rbx
	mov esi, 5
	mov ecx, 4
	mov r8, r14
	call call_anim_scene_method
	cmp byte ptr [r14], 0
	sete cl
	and cl, al
	movzx eax, cl
	movaps xmm6, xmmword ptr [rbp - 208]
	movaps xmm7, xmmword ptr [rbp - 192]
	movaps xmm8, xmmword ptr [rbp - 176]
	movaps xmm9, xmmword ptr [rbp - 160]
	movaps xmm10, xmmword ptr [rbp - 144]
	movaps xmm11, xmmword ptr [rbp - 128]
	movaps xmm12, xmmword ptr [rbp - 112]
	movaps xmm13, xmmword ptr [rbp - 96]
	movaps xmm14, xmmword ptr [rbp - 80]
	movaps xmm15, xmmword ptr [rbp - 64]
	add rsp, 208
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	lea rax, [rip + start_anim_scene]
	jmp inside_434d7
	.size animSceneBind, . - animSceneBind
.endif

// Script function that makes an entity enter an animation scene.
.ifndef FROM_C_animSceneEnter
	.section .text.animSceneEnter,"ax",@progbits
	.globl animSceneEnter
	.type animSceneEnter,@function
animSceneEnter:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 280
	movaps xmmword ptr [rbp - 80], xmm15
	movaps xmmword ptr [rbp - 96], xmm14
	movaps xmmword ptr [rbp - 112], xmm13
	movaps xmmword ptr [rbp - 128], xmm12
	movaps xmmword ptr [rbp - 144], xmm11
	movaps xmmword ptr [rbp - 160], xmm10
	movaps xmmword ptr [rbp - 176], xmm9
	movaps xmmword ptr [rbp - 192], xmm8
	movaps xmmword ptr [rbp - 208], xmm7
	movaps xmmword ptr [rbp - 224], xmm6
	mov r12d, r8d
	mov r13d, ecx
	mov rax, qword ptr [rdx]
	mov qword ptr [rbp - 240], rax
	mov rax, qword ptr [rdx + 8]
	mov qword ptr [rbp - 232], rax
	xor ebx, ebx
	lea r15, [rip + game_objects_data_385fd0]
	xor r14d, r14d
.L85d6b:
	test r13d, r13d
	je .L85d7f
	cmp dword ptr [r14 + r15], r13d
	jne .L85d7f
	call is_on_script_thread
	test al, al
	jne .L85d8e
.L85d7f:
	add r14, 96
	cmp r14, 1536
	jne .L85d6b
	jmp .L85d94
.L85d8e:
	add r15, r14
	mov rbx, r15
.L85d94:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 304], xmm0
	mov qword ptr [rbp - 288], 0
	mov dword ptr [rbp - 280], r12d
	mov eax, 3212836864
	mov dword ptr [rbp - 276], eax
	mov qword ptr [rbp - 272], 9
	mov dword ptr [rbp - 264], 20000
	movsd xmm0, qword ptr [rip + block_16b2f0]
	movsd qword ptr [rbp - 260], xmm0
	mov dword ptr [rbp - 252], eax
	mov r14, qword ptr [rbp - 240]
	mov rdi, r14
	mov r15, qword ptr [rbp - 232]
	mov rsi, r15
	call check_entity_exists
	xor r12d, r12d
	test al, al
	je .L85e92
	lea r8, [rbp - 296]
	xor r12d, r12d
	mov rdi, rbx
	mov esi, 15
	xor edx, edx
	xor ecx, ecx
	call call_anim_scene_method
	test al, al
	je .L85e92
	lea rax, [rbx + 32]
	mov rcx, qword ptr [rbp - 256]
	mov qword ptr [rbx + 80], rcx
	movaps xmm0, xmmword ptr [rbp - 304]
	movaps xmm1, xmmword ptr [rbp - 288]
	movaps xmm2, xmmword ptr [rbp - 272]
	movups xmmword ptr [rbx + 64], xmm2
	movups xmmword ptr [rbx + 48], xmm1
	movups xmmword ptr [rbx + 32], xmm0
	lea rsi, [rbp - 336]
	mov qword ptr [rsi], r14
	mov qword ptr [rsi + 8], r15
	mov qword ptr [rsi + 16], rax
	mov qword ptr [rsi + 24], 0
	movabs rdi, -451035358192376579
	mov edx, 3
	call call_game_native
	xor r12d, r12d
	cmp qword ptr [rax], 0
	setne r12b
.L85e92:
	mov eax, r12d
	movaps xmm6, xmmword ptr [rbp - 224]
	movaps xmm7, xmmword ptr [rbp - 208]
	movaps xmm8, xmmword ptr [rbp - 192]
	movaps xmm9, xmmword ptr [rbp - 176]
	movaps xmm10, xmmword ptr [rbp - 160]
	movaps xmm11, xmmword ptr [rbp - 144]
	movaps xmm12, xmmword ptr [rbp - 128]
	movaps xmm13, xmmword ptr [rbp - 112]
	movaps xmm14, xmmword ptr [rbp - 96]
	movaps xmm15, xmmword ptr [rbp - 80]
	add rsp, 280
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	lea rax, [rip + get_anim_scene_state]
	jmp inside_434d7
	.size animSceneEnter, . - animSceneEnter
.endif

// Script function that sets a value of an animation scene.
.ifndef FROM_C_animSceneSet
	.section .text.animSceneSet,"ax",@progbits
	.globl animSceneSet
	.type animSceneSet,@function
animSceneSet:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 192
	movaps xmmword ptr [rbp - 64], xmm15
	movaps xmmword ptr [rbp - 80], xmm14
	movaps xmmword ptr [rbp - 96], xmm13
	movaps xmmword ptr [rbp - 112], xmm12
	movaps xmmword ptr [rbp - 128], xmm11
	movaps xmmword ptr [rbp - 144], xmm10
	movaps xmmword ptr [rbp - 160], xmm9
	movaps xmmword ptr [rbp - 176], xmm8
	movaps xmmword ptr [rbp - 192], xmm7
	movaps xmmword ptr [rbp - 208], xmm6
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 240], xmm0
	movaps xmmword ptr [rbp - 224], xmm0
	mov eax, edx
	mov qword ptr [rbp - 240], rax
	movapd xmm0, xmm3
	subsd xmm0, xmm3
	xorpd xmm1, xmm1
	ucomisd xmm0, xmm1
	jne .L86047
	jp .L86047
	dec r8d
	cmp r8d, 3
	ja .L86047
	mov ebx, ecx
	lea rax, [rip + jpt_85F9E]
	movsxd rcx, dword ptr [rax + 4*r8]
	add rcx, rax
	jmp rcx
	xorpd xmm0, xmm0
	cmpneqsd xmm3, xmm0
	movq rax, xmm3
	and eax, 1
	mov qword ptr [rbp - 232], rax
	xor r14d, r14d
	lea r15, [rip + game_objects_data_385fd0]
	xor r12d, r12d
.L85fc5:
	test ebx, ebx
	je .L85fdc
	cmp dword ptr [r12 + r15], ebx
	jne .L85fdc
	call is_on_script_thread
	test al, al
	jne .L860dc
.L85fdc:
	add r12, 96
	cmp r12, 1536
	jne .L85fc5
	jmp .L860e2
	xorps xmm0, xmm0
	cvtsd2ss xmm0, xmm3
	movaps xmm1, xmm0
	subss xmm1, xmm0
	xorps xmm2, xmm2
	ucomiss xmm1, xmm2
	jne .L86047
	jp .L86047
	movd eax, xmm0
	mov qword ptr [rbp - 232], rax
	xor r14d, r14d
	lea r15, [rip + game_objects_data_385fd0]
	xor r12d, r12d
.L8601e:
	test ebx, ebx
	je .L86035
	cmp dword ptr [r12 + r15], ebx
	jne .L86035
	call is_on_script_thread
	test al, al
	jne .L86169
.L86035:
	add r12, 96
	cmp r12, 1536
	jne .L8601e
	jmp .L8616f
.L86047:
	xor eax, eax
	jmp .L86115
	cvttsd2si rax, xmm3
	mov eax, eax
	mov qword ptr [rbp - 232], rax
	xor r14d, r14d
	lea r15, [rip + game_objects_data_385fd0]
	xor r12d, r12d
.L86069:
	test ebx, ebx
	je .L8607c
	cmp dword ptr [r12 + r15], ebx
	jne .L8607c
	call is_on_script_thread
	test al, al
	jne .L860c5
.L8607c:
	add r12, 96
	cmp r12, 1536
	jne .L86069
	jmp .L860cb
	cvttsd2si eax, xmm3
	mov qword ptr [rbp - 232], rax
	xor r14d, r14d
	lea r15, [rip + game_objects_data_385fd0]
	xor r12d, r12d
.L860a3:
	test ebx, ebx
	je .L860b6
	cmp dword ptr [r12 + r15], ebx
	jne .L860b6
	call is_on_script_thread
	test al, al
	jne .L860f3
.L860b6:
	add r12, 96
	cmp r12, 1536
	jne .L860a3
	jmp .L860f9
.L860c5:
	add r15, r12
	mov r14, r15
.L860cb:
	lea rdx, [rbp - 240]
	mov rdi, r14
	mov esi, 12
	jmp .L86108
.L860dc:
	add r15, r12
	mov r14, r15
.L860e2:
	lea rdx, [rbp - 240]
	mov rdi, r14
	mov esi, 6
	jmp .L86108
.L860f3:
	add r15, r12
	mov r14, r15
.L860f9:
	lea rdx, [rbp - 240]
	mov rdi, r14
	mov esi, 10
.L86108:
	mov ecx, 3
.L8610d:
	xor r8d, r8d
	call call_anim_scene_method
.L86115:
	movzx eax, al
	movaps xmm6, xmmword ptr [rbp - 208]
	movaps xmm7, xmmword ptr [rbp - 192]
	movaps xmm8, xmmword ptr [rbp - 176]
	movaps xmm9, xmmword ptr [rbp - 160]
	movaps xmm10, xmmword ptr [rbp - 144]
	movaps xmm11, xmmword ptr [rbp - 128]
	movaps xmm12, xmmword ptr [rbp - 112]
	movaps xmm13, xmmword ptr [rbp - 96]
	movaps xmm14, xmmword ptr [rbp - 80]
	movaps xmm15, xmmword ptr [rbp - 64]
	add rsp, 192
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L86169:
	add r15, r12
	mov r14, r15
.L8616f:
	lea rdx, [rbp - 240]
	mov rdi, r14
	mov esi, 8
	mov ecx, 4
	jmp .L8610d
	int3
	lea rax, [rip + get_anim_scene_value]
	jmp inside_434d7
	lea rax, [rip + list_anim_scenes]
	jmp inside_434d7
	.size animSceneSet, . - animSceneSet
.endif

// Creates an animation scene at a position and keeps it in one of 16 slots.
.ifndef FROM_C_make_anim_scene
	.section .text.make_anim_scene,"ax",@progbits
	.globl make_anim_scene
	.type make_anim_scene,@function
make_anim_scene:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rbx, rsi
	mov r12d, edi
	xor r15d, r15d
	call is_on_script_thread
	test al, al
	je .L8632e
	test rbx, rbx
	je .L861f6
	mov rax, -1
	xorps xmm0, xmm0
.L861d4:
	movss xmm1, dword ptr [rbx + 4*rax + 4]
	subss xmm1, xmm1
	ucomiss xmm1, xmm0
	jne .L8632e
	jp .L8632e
	inc rax
	cmp rax, 2
	jbe .L861d4
.L861f6:
	xor r14d, r14d
	lea rax, [rip + game_objects_data_385fd0]
	xor ecx, ecx
.L86202:
	test r14, r14
	jne .L86214
	lea r14, [rax + rcx]
	cmp dword ptr [r14], 0
	je .L86214
	xor r14d, r14d
.L86214:
	add rcx, 96
	cmp rcx, 1536
	jne .L86202
	test r14, r14
	je .L8630c
	mov eax, r12d
	lea rsi, [rbp - 96]
	mov qword ptr [rsi], rax
	xorps xmm0, xmm0
	movups xmmword ptr [rsi + 8], xmm0
	xor r15d, r15d
	mov qword ptr [rsi + 24], r15
	mov qword ptr [rsi + 32], 1
	mov qword ptr [rsi + 40], r15
	movabs rdi, 7953569489954105208
	mov edx, 5
	call call_game_native
	mov r13, qword ptr [rax]
	lea rsi, [r14 + 8]
	mov rdi, r13
	mov qword ptr [rbp - 48], rsi
	call hold_script_object_reference
	test al, al
	je .L8631d
	mov eax, dword ptr [rip + game_objects_int_3865d0]
	inc eax
	mov dword ptr [rip + game_objects_int_3865d0], eax
	mov dword ptr [r14], eax
	mov rax, qword ptr [r13]
	mov qword ptr [r14 + 24], rax
	xor r15d, r15d
	mov rdi, r14
	mov esi, 15
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	call call_anim_scene_method
	test al, al
	je .L86340
	test rbx, rbx
	je .L86307
	movss xmm0, dword ptr [rbx + 8]
	movss xmm1, dword ptr [rbx + 12]
	lea rdx, [rbp - 96]
	mov qword ptr [rdx + 32], 2
	movsd xmm2, qword ptr [rbx]
	movsd qword ptr [rdx], xmm2
	movss dword ptr [rdx + 8], xmm0
	mov qword ptr [rdx + 12], 0
	xor eax, eax
	mov dword ptr [rdx + 20], eax
	movss dword ptr [rdx + 24], xmm1
	mov dword ptr [rdx + 28], eax
	mov rdi, r14
	mov esi, 4
	mov ecx, 5
	xor r8d, r8d
	call call_anim_scene_method
.L86307:
	mov r15d, dword ptr [r14]
	jmp .L8632e
.L8630c:
	lea rdi, [rip + aAnimscenemakeD]
	xor r15d, r15d
	mov esi, 16
	jmp .L86327
.L8631d:
	lea rdi, [rip + aAnimscenemakeT]
	mov esi, r12d
.L86327:
	xor eax, eax
	call write_log_line_cc1cc
.L8632e:
	mov eax, r15d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L86340:
	mov rdi, qword ptr [rbp - 48]
	call release_script_object_reference
	xorps xmm0, xmm0
	movups xmmword ptr [r14 + 80], xmm0
	movups xmmword ptr [r14 + 64], xmm0
	movups xmmword ptr [r14 + 48], xmm0
	movups xmmword ptr [r14 + 32], xmm0
	movups xmmword ptr [r14 + 16], xmm0
	movups xmmword ptr [r14], xmm0
	lea rdi, [rip + aAnimscenemakeW]
	xor eax, eax
	call write_log_line_cc1cc
	jmp .L8632e
	.size make_anim_scene, . - make_anim_scene
.endif

// Checks a held scene is still the same object and calls its method.
.ifndef FROM_C_call_anim_scene_method
	.section .text.call_anim_scene_method,"ax",@progbits
	.globl call_anim_scene_method
	.type call_anim_scene_method,@function
call_anim_scene_method:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rdi, rdi
	je .L863d4
	mov rbx, r8
	mov r14d, ecx
	mov r15, rdx
	mov r12d, esi
	mov r13, rdi
	add rdi, 8
	call get_referenced_script_object
	test rax, rax
	je .L863d4
	mov rcx, qword ptr [rax]
	cmp rcx, qword ptr [r13 + 24]
	jne .L863d4
	mov rdi, rax
	mov esi, r12d
	mov rdx, r15
	mov ecx, r14d
	mov r8, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp call_anim_scene_method_105a60
.L863d4:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size call_anim_scene_method, . - call_anim_scene_method
.endif

// Releases a held animation scene and clears its slot.
.ifndef FROM_C_release_anim_scene
	.section .text.release_anim_scene,"ax",@progbits
	.globl release_anim_scene
	.type release_anim_scene,@function
release_anim_scene:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edi
	xor r14d, r14d
	lea r15, [rip + game_objects_data_385fd0]
.L863fb:
	test ebx, ebx
	je .L8640e
	cmp dword ptr [r14 + r15], ebx
	jne .L8640e
	call is_on_script_thread
	test al, al
	jne .L8641f
.L8640e:
	add r14, 96
	cmp r14, 1536
	jne .L863fb
	xor eax, eax
	jmp .L8644f
.L8641f:
	lea rbx, [r14 + r15]
	add rbx, 8
	mov rdi, rbx
	call release_script_object_reference
	xorps xmm0, xmm0
	movaps xmmword ptr [rbx + 72], xmm0
	movaps xmmword ptr [rbx + 56], xmm0
	movaps xmmword ptr [rbx + 40], xmm0
	movaps xmmword ptr [rbx + 24], xmm0
	movaps xmmword ptr [rbx + 8], xmm0
	movaps xmmword ptr [rbx - 8], xmm0
	mov eax, 1
.L8644f:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size release_anim_scene, . - release_anim_scene
.endif

// Unsure: calls method 0 on a held animation scene.
.ifndef FROM_C_start_anim_scene
	.section .text.start_anim_scene,"ax",@progbits
	.globl start_anim_scene
	.type start_anim_scene,@function
start_anim_scene:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14d, edi
	xor ebx, ebx
	lea r15, [rip + game_objects_data_385fd0]
	xor r12d, r12d
.L86474:
	test r14d, r14d
	je .L86488
	cmp dword ptr [r12 + r15], r14d
	jne .L86488
	call is_on_script_thread
	test al, al
	jne .L86497
.L86488:
	add r12, 96
	cmp r12, 1536
	jne .L86474
	jmp .L8649d
.L86497:
	add r15, r12
	mov rbx, r15
.L8649d:
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	call call_anim_scene_method
	movzx eax, al
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size start_anim_scene, . - start_anim_scene
.endif

// Returns state flags and a value of a held animation scene.
.ifndef FROM_C_get_anim_scene_state
	.section .text.get_anim_scene_state,"ax",@progbits
	.globl get_anim_scene_state
	.type get_anim_scene_state,@function
get_anim_scene_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, rsi
	mov r15d, edi
	xor ebx, ebx
	lea r12, [rip + game_objects_data_385fd0]
	xor r13d, r13d
.L864dd:
	test r15d, r15d
	je .L864f2
	cmp dword ptr [r13 + r12], r15d
	jne .L864f2
	call is_on_script_thread
	test al, al
	jne .L86501
.L864f2:
	add r13, 96
	cmp r13, 1536
	jne .L864dd
	jmp .L86507
.L86501:
	add r12, r13
	mov rbx, r12
.L86507:
	test r14, r14
	je .L8653f
	mov dword ptr [r14], 0
	lea r8, [rbp - 64]
	mov rdi, rbx
	mov esi, 14
	xor edx, edx
	xor ecx, ecx
	call call_anim_scene_method
	mov ecx, eax
	mov eax, 4294967295
	test cl, cl
	je .L8660f
	mov eax, dword ptr [rbp - 64]
	mov dword ptr [r14], eax
	jmp .L86563
.L8653f:
	lea r8, [rbp - 64]
	mov rdi, rbx
	mov esi, 14
	xor edx, edx
	xor ecx, ecx
	call call_anim_scene_method
	mov ecx, eax
	mov eax, 4294967295
	test cl, cl
	je .L8660f
.L86563:
	xor eax, eax
	lea r14, [rbp - 48]
	mov qword ptr [r14], rax
	mov r13d, 2
	lea r15, [rbp - 80]
	mov rdi, rbx
	mov esi, 2
	mov rdx, r14
	mov ecx, 1
	mov r8, r15
	call call_anim_scene_method
	mov r12d, eax
	movzx r15d, byte ptr [r15]
	xor eax, eax
	mov qword ptr [r14], rax
	lea rdx, [rbp - 48]
	lea r14, [rbp - 80]
	mov rdi, rbx
	mov esi, 3
	mov ecx, 1
	mov r8, r14
	call call_anim_scene_method
	cmp byte ptr [r14], 0
	setne cl
	and cl, al
	movzx r14d, cl
	test r12b, r12b
	je .L865d3
	mov eax, 4
	test r15, r15
	jne .L86609
.L865d3:
	lea rdx, [rbp - 48]
	mov qword ptr [rdx], 0
	lea r15, [rbp - 80]
	mov rdi, rbx
	mov esi, 1
	mov ecx, 1
	mov r8, r15
	call call_anim_scene_method
	cmp byte ptr [r15], 0
	setne cl
	and cl, al
	movzx r13d, cl
	add r13d, r13d
	xor eax, eax
.L86609:
	or eax, r13d
	or eax, r14d
.L8660f:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_anim_scene_state, . - get_anim_scene_state
.endif

// Reads one typed value of an animation scene as a double.
.ifndef FROM_C_get_anim_scene_value
	.section .text.get_anim_scene_value,"ax",@progbits
	.globl get_anim_scene_value
	.type get_anim_scene_value,@function
get_anim_scene_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov eax, esi
	mov qword ptr [rbp - 72], rax
	xor eax, eax
	test rcx, rcx
	je .L8671f
	mov rbx, rcx
	mov r14d, edx
	mov qword ptr [rcx], 0
	lea ecx, [r14 - 5]
	cmp ecx, -4
	jb .L8671f
	mov r15d, edi
	mov eax, 7
	cmp r14d, 1
	je .L86683
	mov eax, 11
	cmp r14d, 2
	je .L86683
	xor eax, eax
	cmp r14d, 4
	sete al
	lea eax, [4*rax + 9]
.L86683:
	mov dword ptr [rbp - 44], eax
	lea r13, [rip + game_objects_data_385fd0]
	xor r12d, r12d
.L86690:
	test r15d, r15d
	je .L866a4
	cmp dword ptr [r12 + r13], r15d
	jne .L866a4
	call is_on_script_thread
	test al, al
	jne .L866b5
.L866a4:
	add r12, 96
	cmp r12, 1536
	jne .L86690
	xor edi, edi
	jmp .L866bb
.L866b5:
	add r13, r12
	mov rdi, r13
.L866bb:
	lea rdx, [rbp - 72]
	lea r8, [rbp - 64]
	mov esi, dword ptr [rbp - 44]
	mov ecx, 1
	call call_anim_scene_method
	mov ecx, eax
	xor eax, eax
	test cl, cl
	je .L8671f
	cmp r14d, 1
	jne .L866ea
	cmp byte ptr [rbp - 64], 0
	jne .L866f7
	xorpd xmm0, xmm0
	jmp .L86716
.L866ea:
	cmp r14d, 2
	jne .L86701
	cvtsi2sd xmm0, dword ptr [rbp - 64]
	jmp .L86716
.L866f7:
	movsd xmm0, qword ptr [rip + long_16d138]
	jmp .L86716
.L86701:
	cmp r14d, 4
	je .L8670e
	cvtss2sd xmm0, dword ptr [rbp - 64]
	jmp .L86716
.L8670e:
	mov eax, dword ptr [rbp - 64]
	cvtsi2sd xmm0, rax
.L86716:
	movsd qword ptr [rbx], xmm0
	mov eax, 1
.L8671f:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_anim_scene_value, . - get_anim_scene_value
.endif

// Copies the handles of held animation scenes and returns their count.
.ifndef FROM_C_list_anim_scenes
	.section .text.list_anim_scenes,"ax",@progbits
	.globl list_anim_scenes
	.type list_anim_scenes,@function
list_anim_scenes:
	push rbp
	mov rbp, rsp
	mov eax, 4294967295
	test esi, esi
	js .L86772
	test rdi, rdi
	jne .L86744
	test esi, esi
	jne .L86772
.L86744:
	xor eax, eax
	lea rcx, [rip + game_objects_data_385fd0]
	xor edx, edx
.L8674f:
	mov r8d, dword ptr [rdx + rcx]
	test r8d, r8d
	je .L86765
	cmp eax, esi
	jge .L86763
	movsxd r9, eax
	mov dword ptr [rdi + 4*r9], r8d
.L86763:
	inc eax
.L86765:
	add rdx, 96
	cmp rdx, 1536
	jne .L8674f
.L86772:
	pop rbp
	ret
	.size list_anim_scenes, . - list_anim_scenes
.endif

// Removes dead entity owners at most once a second.
.ifndef FROM_C_prune_entity_owners_periodically
	.section .text.prune_entity_owners_periodically,"ax",@progbits
	.globl prune_entity_owners_periodically
	.type prune_entity_owners_periodically,@function
prune_entity_owners_periodically:
	push rbp
	mov rbp, rsp
	call get_game_tick_time
	sub eax, dword ptr [rip + game_objects_int_38eebc]
	cmp eax, 1000
	jb .L8d087
	call prune_entity_owners
.L8d087:
	pop rbp
	jmp apply_timecycle_overrides
	int3
	lea rax, [rip + list_pool_objects]
	jmp inside_434d7
	lea rax, [rip + get_pool_usage]
	jmp inside_434d7
	lea rax, [rip + get_pool_statistics]
	jmp inside_434d7
	lea rax, [rip + list_world_entities]
	jmp inside_434d7
	.size prune_entity_owners_periodically, . - prune_entity_owners_periodically
.endif

// Script function that records which mod owns an entity.
.ifndef FROM_C_entityOwnerSet
	.section .text.entityOwnerSet,"ax",@progbits
	.globl entityOwnerSet
	.type entityOwnerSet,@function
entityOwnerSet:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 168
	movaps xmmword ptr [rbp - 80], xmm15
	movaps xmmword ptr [rbp - 96], xmm14
	movaps xmmword ptr [rbp - 112], xmm13
	movaps xmmword ptr [rbp - 128], xmm12
	movaps xmmword ptr [rbp - 144], xmm11
	movaps xmmword ptr [rbp - 160], xmm10
	movaps xmmword ptr [rbp - 176], xmm9
	movaps xmmword ptr [rbp - 192], xmm8
	movaps xmmword ptr [rbp - 208], xmm7
	movaps xmmword ptr [rbp - 224], xmm6
	mov rbx, rdx
	mov r15, qword ptr [rcx]
	mov r12, qword ptr [rcx + 8]
	xor r14d, r14d
	call is_on_script_thread
	test al, al
	je .L8d26f
	mov esi, 64
	mov rdi, rbx
	call measure_text_length_limited
	cmp rax, 64
	ja .L8d26f
	mov eax, dword ptr [rip + int_38eeb8]
	mov r13d, 4294967295
	test eax, eax
	jle .L8d180
	mov rcx, qword ptr [rip + game_objects_long_38eeb0]
	add rcx, 8
	xor edx, edx
.L8d164:
	cmp qword ptr [rcx - 8], r15
	jne .L8d16f
	cmp qword ptr [rcx], r12
	je .L8d17d
.L8d16f:
	inc rdx
	add rcx, 88
	cmp rax, rdx
	jne .L8d164
	jmp .L8d180
.L8d17d:
	mov r13d, edx
.L8d180:
	test rbx, rbx
	je .L8d23a
	cmp byte ptr [rbx], 0
	je .L8d23a
	mov rdi, r15
	mov rsi, r12
	call check_entity_exists
	test al, al
	je .L8d26f
	cmp qword ptr [rip + game_objects_long_38eeb0], 0
	jne .L8d1c9
	mov edi, 360448
	call malloc
	mov qword ptr [rip + game_objects_long_38eeb0], rax
	test rax, rax
	je .L8d26f
.L8d1c9:
	mov eax, dword ptr [rip + int_38eeb8]
	test r13d, r13d
	jns .L8d1e6
	cmp eax, 4096
	jne .L8d1e6
	call prune_entity_owners
	mov eax, dword ptr [rip + int_38eeb8]
.L8d1e6:
	test r13d, r13d
	jns .L8d1f2
	cmp eax, 4096
	je .L8d26f
.L8d1f2:
	mov rcx, qword ptr [rip + game_objects_long_38eeb0]
	test r13d, r13d
	jns .L8d20a
	lea edx, [rax + 1]
	mov dword ptr [rip + int_38eeb8], edx
	mov r13d, eax
.L8d20a:
	movsxd rax, r13d
	imul rax, rax, 88
	lea r14, [rcx + rax]
	add r14, 16
	mov qword ptr [r14 - 16], r15
	mov qword ptr [r14 - 8], r12
	mov rdi, rbx
	call strlen
	lea rdx, [rax + 1]
	mov rdi, r14
	mov rsi, rbx
	call memcpy_import
	jmp .L8d269
.L8d23a:
	test r13d, r13d
	js .L8d26f
	mov rcx, qword ptr [rip + game_objects_long_38eeb0]
	dec eax
	mov dword ptr [rip + int_38eeb8], eax
	cdqe
	imul rsi, rax, 88
	add rsi, rcx
	mov eax, r13d
	imul rdi, rax, 88
	add rdi, rcx
	mov ecx, 11
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
.L8d269:
	mov r14d, 1
.L8d26f:
	mov eax, r14d
	movaps xmm6, xmmword ptr [rbp - 224]
	movaps xmm7, xmmword ptr [rbp - 208]
	movaps xmm8, xmmword ptr [rbp - 192]
	movaps xmm9, xmmword ptr [rbp - 176]
	movaps xmm10, xmmword ptr [rbp - 160]
	movaps xmm11, xmmword ptr [rbp - 144]
	movaps xmm12, xmmword ptr [rbp - 128]
	movaps xmm13, xmmword ptr [rbp - 112]
	movaps xmm14, xmmword ptr [rbp - 96]
	movaps xmm15, xmmword ptr [rbp - 80]
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size entityOwnerSet, . - entityOwnerSet
.endif

// Script function that returns an entity's owner name.
.ifndef FROM_C_entityOwnerGet
	.section .text.entityOwnerGet,"ax",@progbits
	.globl entityOwnerGet
	.type entityOwnerGet,@function
entityOwnerGet:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 168
	movaps xmmword ptr [rbp - 80], xmm15
	movaps xmmword ptr [rbp - 96], xmm14
	movaps xmmword ptr [rbp - 112], xmm13
	movaps xmmword ptr [rbp - 128], xmm12
	movaps xmmword ptr [rbp - 144], xmm11
	movaps xmmword ptr [rbp - 160], xmm10
	movaps xmmword ptr [rbp - 176], xmm9
	movaps xmmword ptr [rbp - 192], xmm8
	movaps xmmword ptr [rbp - 208], xmm7
	movaps xmmword ptr [rbp - 224], xmm6
	mov ebx, r8d
	mov r14, rdx
	mov r15, qword ptr [rcx]
	mov r12, qword ptr [rcx + 8]
	lea rdi, [rip + data_15b0c2]
	mov rsi, rdx
	mov edx, r8d
	call copy_text_to_buffer
	call is_on_script_thread
	test al, al
	je .L8d3d0
	mov eax, dword ptr [rip + int_38eeb8]
	test eax, eax
	jle .L8d3d0
	mov r13d, 16
	mov rdx, qword ptr [rip + game_objects_long_38eeb0]
	xor ecx, ecx
.L8d365:
	cmp qword ptr [rdx + r13 - 16], r15
	jne .L8d373
	cmp qword ptr [rdx + r13 - 8], r12
	je .L8d381
.L8d373:
	inc rcx
	add r13, 88
	cmp rax, rcx
	jne .L8d365
	jmp .L8d3d0
.L8d381:
	test ecx, ecx
	js .L8d3d0
	mov rdi, r15
	mov rsi, r12
	call check_entity_exists
	mov rdi, qword ptr [rip + game_objects_long_38eeb0]
	test al, al
	je .L8d3aa
	add rdi, r13
	mov rsi, r14
	mov edx, ebx
	call copy_text_to_buffer
	jmp .L8d3d2
.L8d3aa:
	movsxd rax, dword ptr [rip + int_38eeb8]
	dec rax
	mov dword ptr [rip + int_38eeb8], eax
	imul rsi, rax, 88
	add rsi, rdi
	add rdi, r13
	add rdi, -16
	mov ecx, 11
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
.L8d3d0:
	xor eax, eax
.L8d3d2:
	movaps xmm6, xmmword ptr [rbp - 224]
	movaps xmm7, xmmword ptr [rbp - 208]
	movaps xmm8, xmmword ptr [rbp - 192]
	movaps xmm9, xmmword ptr [rbp - 176]
	movaps xmm10, xmmword ptr [rbp - 160]
	movaps xmm11, xmmword ptr [rbp - 144]
	movaps xmm12, xmmword ptr [rbp - 128]
	movaps xmm13, xmmword ptr [rbp - 112]
	movaps xmm14, xmmword ptr [rbp - 96]
	movaps xmm15, xmmword ptr [rbp - 80]
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	lea rax, [rip + list_owned_entities]
	jmp inside_434d7
	.size entityOwnerGet, . - entityOwnerGet
.endif

// Unsure: copies entries of one of three entity pools.
.ifndef FROM_C_list_pool_objects
	.section .text.list_pool_objects,"ax",@progbits
	.globl list_pool_objects
	.type list_pool_objects,@function
list_pool_objects:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	cmp edi, 2
	ja .L8d706
	mov ebx, edx
	test edx, edx
	js .L8d706
	mov r14, rsi
	mov r15d, edi
	test rsi, rsi
	jne .L8d6e6
	test ebx, ebx
	jne .L8d706
.L8d6e6:
	call is_on_script_thread
	test al, al
	je .L8d706
	mov edi, r15d
	mov rsi, r14
	mov edx, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp list_catalogue_keys
.L8d706:
	mov eax, 4294967295
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size list_pool_objects, . - list_pool_objects
.endif

// Returns two counts of one of three entity pools.
.ifndef FROM_C_get_pool_usage
	.section .text.get_pool_usage,"ax",@progbits
	.globl get_pool_usage
	.type get_pool_usage,@function
get_pool_usage:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	xor r14d, r14d
	cmp edi, 2
	ja .L8d75a
	mov rbx, rdx
	mov r15, rsi
	lea rsi, [rbp - 32]
	lea rdx, [rbp - 28]
	call get_catalogue_data_and_count
	test al, al
	je .L8d75a
	test r15, r15
	je .L8d74a
	mov eax, dword ptr [rbp - 32]
	mov dword ptr [r15], eax
.L8d74a:
	mov r14d, 1
	test rbx, rbx
	je .L8d75a
	mov eax, dword ptr [rbp - 28]
	mov dword ptr [rbx], eax
.L8d75a:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_pool_usage, . - get_pool_usage
.endif

// Returns how many pool entries exist and the pool size.
.ifndef FROM_C_get_pool_statistics
	.section .text.get_pool_statistics,"ax",@progbits
	.globl get_pool_statistics
	.type get_pool_statistics,@function
get_pool_statistics:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1288
	xor r12d, r12d
	cmp edi, 2
	ja .L8d84b
	mov rbx, rdx
	mov r15, rsi
	mov r14d, edi
	call is_on_script_thread
	test al, al
	je .L8d84b
	lea rsi, [rbp - 1328]
	mov qword ptr [rsi], 0
	movabs rdi, -7777550943961373749
	xor r13d, r13d
	xor edx, edx
	call call_game_native
	mov r12d, dword ptr [rax]
	lea rsi, [rbp - 1328]
	mov edi, r14d
	call collect_pool_entities
	test eax, eax
	jle .L8d829
	mov eax, eax
	xor ecx, ecx
	lea rdx, [rbp - 1312]
	xor r13d, r13d
.L8d7e4:
	cmp dword ptr [rdx - 16], r12d
	jne .L8d81d
	test r14d, r14d
	je .L8d806
	cmp r14d, 1
	jne .L8d817
	lea rsi, [rcx + 4*rcx]
	lea rsi, [4*rsi - 1320]
	add rsi, rbp
	jmp .L8d81a
.L8d806:
	lea rsi, [rcx + 4*rcx]
	lea rsi, [4*rsi - 1316]
	add rsi, rbp
	jmp .L8d81a
.L8d817:
	mov rsi, rdx
.L8d81a:
	mov r13d, dword ptr [rsi]
.L8d81d:
	inc rcx
	add rdx, 20
	dec rax
	jne .L8d7e4
.L8d829:
	test r15, r15
	je .L8d831
	mov dword ptr [r15], r13d
.L8d831:
	test rbx, rbx
	je .L8d845
	mov eax, r14d
	lea rcx, [rip + game_objects_data_1a0860]
	mov eax, dword ptr [rcx + 4*rax]
	mov dword ptr [rbx], eax
.L8d845:
	mov r12d, 1
.L8d84b:
	mov eax, r12d
	add rsp, 1288
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_pool_statistics, . - get_pool_statistics
.endif

// Walks the three entity pools and copies their handles.
.ifndef FROM_C_collect_pool_entities
	.section .text.collect_pool_entities,"ax",@progbits
	.globl collect_pool_entities
	.type collect_pool_entities,@function
collect_pool_entities:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov qword ptr [rbp - 72], rsi
	mov r15d, edi
	call get_player_person_handle
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 120], rdx
	xor r12d, r12d
	xor ebx, ebx
	mov dword ptr [rbp - 84], r15d
.L8d88e:
	test r15d, r15d
	js .L8d89c
	cmp ebx, r15d
	jne .L8daa6
.L8d89c:
	call is_on_script_thread
	test al, al
	je .L8daa6
	mov edi, ebx
	xor esi, esi
	xor edx, edx
	call list_catalogue_keys
	test eax, eax
	jle .L8daa6
	mov r14d, eax
	mov edi, eax
	shl rdi, 4
	call malloc
	test rax, rax
	je .L8daa6
	mov r13, rax
	mov dword ptr [rbp - 44], r12d
	mov edi, ebx
	mov rsi, rax
	mov edx, r14d
	call list_pool_objects
	test eax, eax
	mov rdi, r13
	jle .L8da99
	cmp eax, r14d
	cmovl r14d, eax
	xor r13d, r13d
	mov rdx, qword ptr [rbp - 64]
	mov qword ptr [rbp - 80], r14
	mov qword ptr [rbp - 56], rdi
.L8d908:
	mov r15, r13
	shl r15, 4
	mov rax, qword ptr [rdi + r15]
	mov rcx, qword ptr [rdi + r15 + 8]
	cmp rax, rdx
	jne .L8d927
	cmp rcx, qword ptr [rbp - 120]
	je .L8da8d
.L8d927:
	mov r14, rdx
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], rcx
	mov qword ptr [rbp - 96], 0
	movabs rdi, -5599306743378186487
	lea r12, [rbp - 112]
	mov rsi, r12
	mov edx, 2
	call call_game_native
	cmp byte ptr [rax], 0
	je .L8d9b2
	add r15, qword ptr [rbp - 56]
	movups xmm0, xmmword ptr [r15]
	movaps xmmword ptr [rbp - 112], xmm0
	mov qword ptr [rbp - 96], 0
	movabs rdi, 6578995121078180766
	mov rsi, r12
	mov edx, 2
	call call_game_native
	mov r15, qword ptr [rax]
	mov eax, dword ptr [rbp - 44]
	test eax, eax
	jle .L8d9c2
	mov eax, eax
	mov rcx, qword ptr [rbp - 72]
	xor r12d, r12d
	mov r14, qword ptr [rbp - 80]
.L8d99c:
	cmp dword ptr [rcx], r15d
	je .L8d9c9
	inc r12
	add rcx, 20
	cmp rax, r12
	jne .L8d99c
	mov r12d, eax
	jmp .L8d9c9
.L8d9b2:
	mov rdi, qword ptr [rbp - 56]
	mov rdx, r14
	mov r14, qword ptr [rbp - 80]
	jmp .L8da8d
.L8d9c2:
	xor r12d, r12d
	mov r14, qword ptr [rbp - 80]
.L8d9c9:
	test r15d, r15d
	je .L8da5f
	cmp r12d, 64
	je .L8da5f
	mov r14d, dword ptr [rbp - 44]
	cmp r12d, r14d
	jne .L8da35
	mov eax, r15d
	mov qword ptr [rbp - 112], rax
	xor eax, eax
	mov qword ptr [rbp - 104], rax
	movabs rdi, -3869299961158744222
	lea rsi, [rbp - 112]
	mov edx, 1
	call call_game_native
	mov eax, dword ptr [rax]
	movsxd rcx, r14d
	inc r14d
	mov dword ptr [rbp - 44], r14d
	lea rcx, [rcx + 4*rcx]
	mov rdx, qword ptr [rbp - 72]
	mov dword ptr [rdx + 4*rcx], r15d
	mov dword ptr [rdx + 4*rcx + 4], eax
	xor eax, eax
	mov qword ptr [rdx + 4*rcx + 8], rax
	mov dword ptr [rdx + 4*rcx + 16], 0
.L8da35:
	mov eax, r12d
	test ebx, ebx
	mov r14, qword ptr [rbp - 80]
	lea rax, [rax + 4*rax]
	je .L8da69
	cmp ebx, 1
	mov rdx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	jne .L8da7f
	mov rcx, qword ptr [rbp - 72]
	lea rax, [rcx + 4*rax]
	add rax, 8
	jmp .L8da8b
.L8da5f:
	mov rdx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	jmp .L8da8d
.L8da69:
	mov rcx, qword ptr [rbp - 72]
	lea rax, [rcx + 4*rax]
	add rax, 12
	mov rdx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	jmp .L8da8b
.L8da7f:
	mov rcx, qword ptr [rbp - 72]
	lea rax, [rcx + 4*rax]
	add rax, 16
.L8da8b:
	inc dword ptr [rax]
.L8da8d:
	inc r13
	cmp r13, r14
	jne .L8d908
.L8da99:
	call free
	mov r15d, dword ptr [rbp - 84]
	mov r12d, dword ptr [rbp - 44]
.L8daa6:
	inc ebx
	cmp ebx, 3
	jne .L8d88e
	mov eax, r12d
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size collect_pool_entities, . - collect_pool_entities
.endif

// Copies handles of all pooled entities up to a limit.
.ifndef FROM_C_list_world_entities
	.section .text.list_world_entities,"ax",@progbits
	.globl list_world_entities
	.type list_world_entities,@function
list_world_entities:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1288
	mov r15d, esi
	mov r14, rdi
	mov ebx, 4294967295
	call is_on_script_thread
	test al, al
	je .L8db2a
	test r14, r14
	jne .L8daf1
	test r15d, r15d
	jg .L8db2a
.L8daf1:
	lea rsi, [rbp - 1312]
	mov edi, 4294967295
	call collect_pool_entities
	mov ebx, eax
	cmp eax, r15d
	cmovl r15d, eax
	test r15d, r15d
	jle .L8db2a
	mov eax, r15d
	shl rax, 2
	lea rdx, [rax + 4*rax]
	lea rsi, [rbp - 1312]
	mov rdi, r14
	call memcpy_import
.L8db2a:
	mov eax, ebx
	add rsp, 1288
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size list_world_entities, . - list_world_entities
.endif

// Drops owner records of entities that no longer exist.
.ifndef FROM_C_prune_entity_owners
	.section .text.prune_entity_owners,"ax",@progbits
	.globl prune_entity_owners
	.type prune_entity_owners,@function
prune_entity_owners:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, dword ptr [rip + int_38eeb8]
	test ebx, ebx
	jle .L8dba7
	imul r14, rbx, 88
	inc rbx
.L8db52:
	mov rax, qword ptr [rip + game_objects_long_38eeb0]
	mov rdi, qword ptr [rax + r14 - 88]
	mov rsi, qword ptr [rax + r14 - 80]
	call check_entity_exists
	test al, al
	jne .L8db9a
	mov rax, qword ptr [rip + game_objects_long_38eeb0]
	movsxd rcx, dword ptr [rip + int_38eeb8]
	dec rcx
	mov dword ptr [rip + int_38eeb8], ecx
	imul rsi, rcx, 88
	add rsi, rax
	lea rdi, [rax + r14]
	add rdi, -88
	mov ecx, 11
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
.L8db9a:
	dec rbx
	add r14, -88
	cmp rbx, 1
	ja .L8db52
.L8dba7:
	call get_game_tick_time
	mov dword ptr [rip + game_objects_int_38eebc], eax
	pop rbx
	pop r14
	pop rbp
	ret
	.size prune_entity_owners, . - prune_entity_owners
.endif

// Copies the entities owned by a named mod.
.ifndef FROM_C_list_owned_entities
	.section .text.list_owned_entities,"ax",@progbits
	.globl list_owned_entities
	.type list_owned_entities,@function
list_owned_entities:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov dword ptr [rbp - 44], edx
	mov r14, rsi
	mov r15, rdi
	xor r12d, r12d
	call is_on_script_thread
	test al, al
	je .L8dc39
	call prune_entity_owners
	mov ebx, dword ptr [rip + int_38eeb8]
	test ebx, ebx
	jle .L8dc39
	mov r13, qword ptr [rip + game_objects_long_38eeb0]
	add r13, 16
	xor r12d, r12d
.L8dbf7:
	test r15, r15
	je .L8dc11
	cmp byte ptr [r15], 0
	je .L8dc11
	mov rdi, r13
	mov rsi, r15
	call strcmp
	test eax, eax
	jne .L8dc30
.L8dc11:
	test r14, r14
	je .L8dc2d
	cmp r12d, dword ptr [rbp - 44]
	jge .L8dc2d
	movsxd rax, r12d
	shl rax, 4
	movups xmm0, xmmword ptr [r13 - 16]
	movups xmmword ptr [r14 + rax], xmm0
.L8dc2d:
	inc r12d
.L8dc30:
	add r13, 88
	dec rbx
	jne .L8dbf7
.L8dc39:
	mov eax, r12d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size list_owned_entities, . - list_owned_entities
.endif

// Returns a pointer to a positive float at offset 628 of an entity.
.ifndef FROM_C_get_entity_float_field
	.section .text.get_entity_float_field,"ax",@progbits
	.globl get_entity_float_field
	.type get_entity_float_field,@function
get_entity_float_field:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	call is_handle_of_type
	test eax, eax
	je .L8ff35
	mov edi, eax
	mov esi, 1
	call get_object_from_handle
	test rax, rax
	je .L8ff35
	mov rbx, rax
	add rbx, 628
	mov esi, 4
	mov rdi, rbx
	call is_memory_readable
	test al, al
	je .L8ff35
	movss xmm0, dword ptr [rbx]
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jbe .L8ff35
	subss xmm0, xmm0
	xor eax, eax
	ucomiss xmm0, xmm1
	cmovne rbx, rax
	cmovp rbx, rax
	jmp .L8ff37
.L8ff35:
	xor ebx, ebx
.L8ff37:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_entity_float_field, . - get_entity_float_field
.endif

// Stores the address of the game's part index and clears noted ids.
.ifndef FROM_C_set_part_sheet_index
	.section .text.set_part_sheet_index,"ax",@progbits
	.globl set_part_sheet_index
	.type set_part_sheet_index,@function
set_part_sheet_index:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + game_objects_long_3f42a0], rdi
	mov dword ptr [rip + game_objects_int_3f42a8], 0
	mov dword ptr [rip + game_objects_int_3f42ac], 0
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_part_sheet_index, . - set_part_sheet_index
.endif

// Tells whether a 64-bit part id is already in the game's index.
.ifndef FROM_C_is_part_in_sheet_index
	.section .text.is_part_in_sheet_index,"ax",@progbits
	.globl is_part_in_sheet_index
	.type is_part_in_sheet_index,@function
is_part_in_sheet_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rsi, qword ptr [rip + game_objects_long_3f42a0]
	mov r14b, 1
	test rsi, rsi
	je .L109331
	mov rbx, rdi
	add rsi, 4
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	lea ecx, [rax - 1048577]
	cmp ecx, 4293918720
	jb .L109331
	movabs r15, 140737488289792
	mov rcx, qword ptr [rip + game_objects_long_3f42a0]
	add rcx, 8
	mov esi, eax
	mov rax, rbx
	shr rax, 32
	je .L1091f8
	mov rax, rbx
	xor edx, edx
	div rsi
	jmp .L1091fe
.L1091f8:
	mov eax, ebx
	xor edx, edx
	div esi
.L1091fe:
	imul rax, rdx, 88
	lea rdx, [rcx + rax]
	mov qword ptr [rbp - 56], rdx
	lea rsi, [rcx + rax]
	add rsi, 8
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
	lea rax, [r12 - 65536]
	cmp rax, r15
	jae .L109283
	mov rax, qword ptr [rbp - 56]
	lea rsi, [rax + 4]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov r15d, dword ptr [rbp - 48]
	test r15, r15
	je .L109283
	lea r13, [rbp - 48]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L109260:
	mov edx, 8
	mov rdi, r13
	mov rsi, r12
	call memcpy_import
	cmp qword ptr [rbp - 48], rbx
	je .L109331
	add r12, 8
	dec r15
	jne .L109260
.L109283:
	mov r14, qword ptr [rbp - 56]
	lea rsi, [r14 + 72]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
	lea rax, [r12 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L10932e
	add r14, 80
	lea rdi, [rbp - 48]
	mov edx, 2
	mov rsi, r14
	call memcpy_import
	movzx eax, word ptr [rbp - 48]
	xor r14d, r14d
	test eax, eax
	je .L109331
	mov ecx, eax
	jmp .L1092e7
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1092e0:
	mov ecx, esi
	cmp r14d, ecx
	jae .L10930a
.L1092e7:
	mov edx, ecx
	sub edx, r14d
	shr edx
	lea esi, [rdx + r14]
	mov rdi, rsi
	shl rdi, 4
	cmp qword ptr [r12 + rdi], rbx
	jae .L1092e0
	add r14d, edx
	inc r14d
	cmp r14d, ecx
	jb .L1092e7
.L10930a:
	cmp r14d, eax
	jae .L10932e
	mov eax, r14d
	shl rax, 4
	cmp qword ptr [r12 + rax], rbx
	jne .L10932e
	mov eax, dword ptr [r12 + rax + 8]
	not eax
	test eax, 4194303
	setne r14b
	jmp .L109331
.L10932e:
	xor r14d, r14d
.L109331:
	mov eax, r14d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_part_in_sheet_index, . - is_part_in_sheet_index
.endif

// Sums the part counts over the index's groups.
.ifndef FROM_C_count_sheet_index_parts
	.section .text.count_sheet_index_parts,"ax",@progbits
	.globl count_sheet_index_parts
	.type count_sheet_index_parts,@function
count_sheet_index_parts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rsi, qword ptr [rip + game_objects_long_3f42a0]
	xor ebx, ebx
	test rsi, rsi
	je .L109392
	add rsi, 4
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	lea ecx, [rax - 1048577]
	cmp ecx, 4293918720
	jae .L1093a3
.L109392:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1093a3:
	mov eax, eax
	imul r12, rax, 88
	xor r13d, r13d
	mov r15, -65536
	xor ebx, ebx
	jmp .L1093cb
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1093c0:
	add ebx, eax
	add r13, 88
	cmp r12, r13
	je .L109392
.L1093cb:
	mov r14, qword ptr [rip + game_objects_long_3f42a0]
	lea rsi, [r14 + r13]
	add rsi, 80
	mov edx, 8
	lea rdi, [rbp - 56]
	call memcpy_import
	mov rcx, qword ptr [rbp - 56]
	add rcx, r15
	shr rcx, 16
	mov eax, 0
	cmp rcx, 2147483646
	ja .L1093c0
	lea rsi, [r14 + r13]
	add rsi, 88
	mov edx, 2
	lea rdi, [rbp - 42]
	call memcpy_import
	movzx eax, word ptr [rbp - 42]
	jmp .L1093c0
	nop dword ptr [rax]
	.size count_sheet_index_parts, . - count_sheet_index_parts
.endif

// Collects part entries of the index into a buffer.
.ifndef FROM_C_list_sheet_index_parts
	.section .text.list_sheet_index_parts,"ax",@progbits
	.globl list_sheet_index_parts
	.type list_sheet_index_parts,@function
list_sheet_index_parts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r15d, esi
	mov qword ptr [rbp - 96], rdi
	mov rsi, qword ptr [rip + game_objects_long_3f42a0]
	test rsi, rsi
	je .L1095e7
	add rsi, 4
	lea rdi, [rbp - 52]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 52]
	xor ecx, ecx
	cmp eax, 1048577
	mov dword ptr [rbp - 44], 0
	cmovae eax, ecx
	test eax, eax
	je .L1095ee
	test r15d, r15d
	jle .L1095ee
	mov edi, eax
	mov r8d, r15d
	xor r9d, r9d
	xor r10d, r10d
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 72], rdi
	mov qword ptr [rbp - 64], r8
	jmp .L1094bc
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1094a0:
	mov rdi, qword ptr [rbp - 72]
	mov r8, qword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 88]
	mov r10, qword ptr [rbp - 80]
.L1094b0:
	add r10, rdi
	cmp r9, r8
	jae .L1095ee
.L1094bc:
	mov rax, r9
	imul rax, rdi
	mov rcx, rax
	shr rcx, 32
	je .L1094e0
	xor edx, edx
	div r8
	mov rsi, rax
	jmp .L1094e7
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1094e0:
	xor edx, edx
	div r8d
	mov esi, eax
.L1094e7:
	inc r9
	mov rax, r9
	imul rax, rdi
	mov rcx, rax
	shr rcx, 32
	je .L109510
	xor edx, edx
	div r8
	mov rcx, rax
	cmp esi, ecx
	jae .L1094b0
	jmp .L10951b
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L109510:
	xor edx, edx
	div r8d
	mov ecx, eax
	cmp esi, ecx
	jae .L1094b0
.L10951b:
	mov rax, r10
	shr rax, 32
	mov qword ptr [rbp - 88], r9
	mov qword ptr [rbp - 80], r10
	je .L109536
	mov rax, r10
	xor edx, edx
	div r8
	jmp .L10953e
.L109536:
	mov eax, r10d
	xor edx, edx
	div r8d
.L10953e:
	mov r12d, eax
	mov r14d, ecx
	jmp .L10955c
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L109550:
	inc r12
	cmp r12, r14
	jae .L1094a0
.L10955c:
	mov r15, qword ptr [rip + game_objects_long_3f42a0]
	imul r13, r12, 88
	lea rsi, [r15 + r13]
	add rsi, 80
	mov edx, 8
	lea rdi, [rbp - 104]
	call memcpy_import
	mov rbx, qword ptr [rbp - 104]
	lea rax, [rbx - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L109550
	lea rsi, [r15 + r13]
	add rsi, 8
	add rsi, 80
	mov edx, 2
	lea rdi, [rbp - 46]
	call memcpy_import
	cmp word ptr [rbp - 46], 0
	je .L109550
	mov eax, dword ptr [rbx + 8]
	mov ecx, eax
	not ecx
	test ecx, 4194303
	je .L109550
	mov rcx, qword ptr [rbx]
	mov esi, dword ptr [rbp - 44]
	movsxd rdx, esi
	inc esi
	mov dword ptr [rbp - 44], esi
	shl rdx, 4
	mov rsi, qword ptr [rbp - 96]
	mov qword ptr [rsi + rdx], rcx
	mov dword ptr [rsi + rdx + 8], eax
	jmp .L1094a0
.L1095e7:
	mov dword ptr [rbp - 44], 0
.L1095ee:
	mov eax, dword ptr [rbp - 44]
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size list_sheet_index_parts, . - list_sheet_index_parts
.endif

// Computes how many bytes the part index occupies.
.ifndef FROM_C_get_sheet_index_size
	.section .text.get_sheet_index_size,"ax",@progbits
	.globl get_sheet_index_size
	.type get_sheet_index_size,@function
get_sheet_index_size:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rsi, qword ptr [rip + game_objects_long_3f42a0]
	xor r15d, r15d
	test rsi, rsi
	je .L1096d0
	mov r14, rdi
	add rsi, 4
	lea rdi, [rbp - 32]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 32]
	lea ecx, [rax - 1048577]
	cmp ecx, 4293918720
	jb .L1096d0
	mov rbx, qword ptr [rip + game_objects_long_3f42a0]
	add rbx, 8
	mov ecx, eax
	mov rax, r14
	shr rax, 32
	je .L10966a
	mov rax, r14
	xor edx, edx
	div rcx
	jmp .L109671
.L10966a:
	mov eax, r14d
	xor edx, edx
	div ecx
.L109671:
	imul r14, rdx, 88
	lea rsi, [rbx + r14]
	add rsi, 72
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov rax, -65536
	add rax, qword ptr [rbp - 40]
	shr rax, 16
	mov r15d, 512
	cmp rax, 2147483646
	ja .L1096d0
	add rbx, r14
	add rbx, 80
	lea rdi, [rbp - 26]
	mov edx, 2
	mov rsi, rbx
	call memcpy_import
	movzx r15d, word ptr [rbp - 26]
	shl r15d, 4
	add r15d, 512
.L1096d0:
	mov eax, r15d
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x90
	.size get_sheet_index_size, . - get_sheet_index_size
.endif

// Inserts a part id and its value into a free slot of the game's index.
.ifndef FROM_C_add_part_to_sheet_index
	.section .text.add_part_to_sheet_index,"ax",@progbits
	.globl add_part_to_sheet_index
	.type add_part_to_sheet_index,@function
add_part_to_sheet_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rbx, rsi
	mov rsi, qword ptr [rip + game_objects_long_3f42a0]
	xor r12d, r12d
	test rsi, rsi
	je .L109752
	mov r14, rdi
	add rsi, 4
	lea rdi, [rbp - 76]
	mov edx, 4
	call memcpy_import
	mov r15d, dword ptr [rbp - 76]
	cmp r15d, 1048577
	cmovae r15d, r12d
	test rbx, rbx
	je .L109752
	test r15d, r15d
	je .L109752
	mov rdi, qword ptr [r14]
	test rdi, rdi
	je .L109752
	mov eax, dword ptr [r14 + 8]
	not eax
	test eax, 4194303
	je .L10974f
	call is_part_in_sheet_index
	test al, al
	je .L109764
.L10974f:
	xor r12d, r12d
.L109752:
	mov eax, r12d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L109764:
	mov rax, qword ptr [r14]
	mov rcx, qword ptr [rip + game_objects_long_3f42a0]
	add rcx, 8
	mov esi, r15d
	mov rdx, rax
	shr rdx, 32
	je .L109785
	xor edx, edx
	div rsi
	jmp .L109789
.L109785:
	xor edx, edx
	div esi
.L109789:
	imul rax, rdx, 88
	lea r13, [rcx + rax]
	lea rsi, [rcx + rax]
	add rsi, 72
	lea rdi, [rbp - 96]
	mov edx, 8
	call memcpy_import
	mov r15, qword ptr [rbp - 96]
	lea rax, [r15 - 65536]
	shr rax, 16
	mov edx, 32
	cmp rax, 2147483646
	ja .L10984d
	lea rsi, [r13 + 80]
	lea rdi, [rbp - 42]
	mov edx, 2
	call memcpy_import
	movzx r8d, word ptr [rbp - 42]
	xor r12d, r12d
	cmp r8d, 65503
	ja .L109752
	test r8d, r8d
	mov qword ptr [rbp - 88], r13
	je .L109916
	mov rax, qword ptr [r14]
	xor r12d, r12d
	mov ecx, r8d
	jmp .L10980d
.L109806:
	mov ecx, esi
	cmp r12d, ecx
	jae .L109830
.L10980d:
	mov edx, ecx
	sub edx, r12d
	shr edx
	lea esi, [rdx + r12]
	mov rdi, rsi
	shl rdi, 4
	cmp qword ptr [r15 + rdi], rax
	jae .L109806
	add r12d, edx
	inc r12d
	cmp r12d, ecx
	jb .L10980d
.L109830:
	lea edx, [r8 + 32]
	cmp r12d, r8d
	mov qword ptr [rbp - 64], r8
	jae .L10985d
	mov ecx, r12d
	shl rcx, 4
	cmp qword ptr [r15 + rcx], rax
	sete al
	jmp .L10985f
.L10984d:
	mov qword ptr [rbp - 88], r13
	xor r12d, r12d
	xor eax, eax
	mov qword ptr [rbp - 64], rax
	xor r15d, r15d
.L10985d:
	xor eax, eax
.L10985f:
	mov qword ptr [rbp - 56], rax
.L109863:
	mov dword ptr [rbp - 72], edx
	shl edx, 4
	xor r13d, r13d
	mov rdi, rbx
	xor esi, esi
	call memset
	movzx esi, byte ptr [rbp - 56]
	lea edi, [r12 + rsi]
	test r12d, r12d
	je .L1098a4
	mov r13d, r12d
	mov rdx, r13
	shl rdx, 4
	mov dword ptr [rbp - 68], edi
	mov rdi, rbx
	mov r12, rsi
	mov rsi, r15
	call memcpy_import
	mov edi, dword ptr [rbp - 68]
	mov rsi, r12
.L1098a4:
	mov rax, qword ptr [r14]
	mov ecx, dword ptr [r14 + 8]
	shl r13, 4
	mov qword ptr [rbx + r13], rax
	mov dword ptr [rbx + r13 + 8], ecx
	mov dword ptr [rbx + r13 + 12], 0
	mov rdx, qword ptr [rbp - 64]
	cmp edx, edi
	mov r14, qword ptr [rbp - 56]
	je .L1098f1
	mov eax, edx
	sub eax, edi
	lea rdi, [rbx + r13]
	add rdi, 16
	add r15, r13
	shl esi, 4
	add rsi, r15
	mov edx, eax
	shl rdx, 4
	call memcpy_import
	mov rdx, qword ptr [rbp - 64]
.L1098f1:
	mov rcx, qword ptr [rbp - 88]
	xchg qword ptr [rcx + 72], rbx
	mov esi, dword ptr [rbp - 72]
	shl esi, 16
	xor r14b, 1
	movzx eax, r14b
	add edx, eax
	or edx, esi
	xchg dword ptr [rcx + 80], edx
	mov r12b, 1
	jmp .L109752
.L109916:
	xor eax, eax
	mov qword ptr [rbp - 64], rax
	xor eax, eax
	mov qword ptr [rbp - 56], rax
	mov edx, 32
	jmp .L109863
	.byte 0x0f,0x1f,0x40,0x00
	.size add_part_to_sheet_index, . - add_part_to_sheet_index
.endif

// Remembers up to 16 part ids the game asked for but does not know.
.ifndef FROM_C_note_missing_part_id
	.section .text.note_missing_part_id,"ax",@progbits
	.globl note_missing_part_id
	.type note_missing_part_id,@function
note_missing_part_id:
	mov rax, rdi
	shr rax, 32
	je .L1099d9
	cmp dword ptr [rip + game_objects_int_3f42ac], 16
	je .L1099d9
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call is_part_in_sheet_index
	test al, al
	jne .L1099d3
	mov eax, dword ptr [rip + game_objects_int_3f42a8]
	test eax, eax
	jle .L10998f
	cmp eax, 256
	mov ecx, 256
	cmovl ecx, eax
	shl rcx, 3
	xor edx, edx
	lea rsi, [rip + game_objects_data_3f42b0]
.L109980:
	cmp qword ptr [rdx + rsi], rbx
	je .L1099d3
	add rdx, 8
	cmp rcx, rdx
	jne .L109980
.L10998f:
	lea ecx, [rax + 1]
	mov dword ptr [rip + game_objects_int_3f42a8], ecx
	lea ecx, [rax + 255]
	test eax, eax
	cmovns ecx, eax
	and ecx, 4294967040
	sub eax, ecx
	cdqe
	lea rcx, [rip + game_objects_data_3f42b0]
	mov qword ptr [rcx + 8*rax], rbx
	movsxd rax, dword ptr [rip + game_objects_int_3f42ac]
	lea ecx, [rax + 1]
	mov dword ptr [rip + game_objects_int_3f42ac], ecx
	lea rcx, [rip + game_objects_data_3f4ab0]
	mov qword ptr [rcx + 8*rax], rbx
.L1099d3:
	add rsp, 8
	pop rbx
	pop rbp
.L1099d9:
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size note_missing_part_id, . - note_missing_part_id
.endif

// Hands out and removes noted unknown part ids.
.ifndef FROM_C_take_missing_part_ids
	.section .text.take_missing_part_ids,"ax",@progbits
	.globl take_missing_part_ids
	.type take_missing_part_ids,@function
take_missing_part_ids:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov eax, dword ptr [rip + game_objects_int_3f42ac]
	cmp eax, esi
	cmovl esi, eax
	movsxd rbx, esi
	lea rdx, [8*rbx]
	lea r14, [rip + game_objects_data_3f4ab0]
	mov rsi, r14
	call memcpy_import
	lea rsi, [r14 + 8*rbx]
	movsxd rdx, dword ptr [rip + game_objects_int_3f42ac]
	sub rdx, rbx
	shl rdx, 3
	mov rdi, r14
	call memmove
	sub dword ptr [rip + game_objects_int_3f42ac], ebx
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size take_missing_part_ids, . - take_missing_part_ids
.endif

// Notes on a wanted entry that its id appeared, with tick and count.
.ifndef FROM_C_mark_matching_part_seen
	.section .text.mark_matching_part_seen,"ax",@progbits
	.globl mark_matching_part_seen
	.type mark_matching_part_seen,@function
mark_matching_part_seen:
	push rbp
	mov rbp, rsp
	test edx, edx
	je .L109a9f
	mov rax, qword ptr [rdi]
	inc rcx
	mov edx, edx
	shl rdx, 3
	xor r8d, r8d
	jmp .L109a77
.L109a59:
	xor r9d, r9d
	.byte 0x0f,0x1f,0x40,0x00
.L109a60:
	mov byte ptr [rdi + 20], r9b
	mov qword ptr [rdi + 8], rcx
	inc dword ptr [rdi + 16]
.L109a6b:
	add r8, 8
	inc rcx
	cmp rdx, r8
	je .L109a9f
.L109a77:
	cmp qword ptr [rsi + r8], rax
	jne .L109a6b
	mov r9b, 1
	cmp byte ptr [rdi + 20], 0
	jne .L109a60
	mov r9, qword ptr [rdi + 8]
	test r9, r9
	je .L109a59
	mov r10, rcx
	sub r10, r9
	cmp r10, 9
	setb r9b
	jmp .L109a60
.L109a9f:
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
	int3
	.size mark_matching_part_seen, . - mark_matching_part_seen
.endif

// Unsure: asks a game function for the record with an id and validates it.
.ifndef FROM_C_find_record_by_id
	.section .text.find_record_by_id,"ax",@progbits
	.globl find_record_by_id
	.type find_record_by_id,@function
find_record_by_id:
	xor eax, eax
	test edi, edi
	je .L11aab4
	mov rcx, qword ptr [rip + game_objects_data_484638]
	test rcx, rcx
	je .L11aab4
	push rbp
	mov rbp, rsp
	sub rsp, 16
	call rcx
	xor ecx, ecx
	cmp rax, 65536
	jb .L11aa96
	mov edx, eax
	and edx, 7
	jne .L11aa96
	add rax, 40
	lea rdi, [rbp - 8]
	mov edx, 8
	mov rsi, rax
	call memcpy_import
	mov rcx, qword ptr [rbp - 8]
.L11aa96:
	xor edx, edx
	test cl, 7
	mov eax, 0
	cmove rax, rcx
	cmp rcx, 65536
	cmovb rax, rdx
	add rsp, 16
	pop rbp
.L11aab4:
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size find_record_by_id, . - find_record_by_id
.endif

// Unsure: writes the ids of a game list to a buffer and returns the count.
.ifndef FROM_C_list_record_ids
	.section .text.list_record_ids,"ax",@progbits
	.globl list_record_ids
	.type list_record_ids,@function
list_record_ids:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov ebx, esi
	mov rsi, qword ptr [rip + block_484650]
	test rsi, rsi
	je .L11ab9f
	mov r14, rdi
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov r12, qword ptr [rbp - 56]
	cmp r12, 65536
	jb .L11ab9f
	mov eax, r12d
	and eax, 7
	jne .L11ab9f
	mov rsi, qword ptr [rip + game_objects_data_484658]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 64], rax
	test rax, rax
	je .L11ab9f
	mov dword ptr [rbp - 44], 0
	lea rsi, [r12 + 20]
	lea rdi, [rbp - 56]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 56]
	mov qword ptr [rbp - 104], rax
	dec eax
	cmp eax, 4095
	ja .L11aba6
	mov qword ptr [rbp - 80], r14
	mov dword ptr [rbp - 68], ebx
	add r12, 24
	lea rdi, [rbp - 56]
	mov edx, 8
	mov rsi, r12
	call memcpy_import
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 96], rax
	cmp rax, 65536
	mov r12, qword ptr [rbp - 64]
	jb .L11aba6
	xor r14d, r14d
	lea r13, [rbp - 56]
	xor ebx, ebx
	mov dword ptr [rbp - 44], 0
	jmp .L11abd0
.L11ab9f:
	mov dword ptr [rbp - 44], 0
.L11aba6:
	mov eax, dword ptr [rbp - 44]
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L11abb8:
	inc r12d
	mov dword ptr [rbp - 44], r12d
.L11abbf:
	mov r12, qword ptr [rbp - 64]
.L11abc3:
	inc rbx
	add r14, 4
	cmp rbx, qword ptr [rbp - 104]
	jae .L11aba6
.L11abd0:
	mov esi, r14d
	and esi, -4
	add rsi, qword ptr [rbp - 96]
	mov edx, 4
	mov rdi, r13
	call memcpy_import
	mov r15d, dword ptr [rbp - 56]
	test r15, r15
	je .L11abc3
	lea rsi, [r12 + r15]
	add rsi, 25
	mov edx, 1
	mov rdi, r13
	call memcpy_import
	cmp byte ptr [rbp - 56], 0
	je .L11abc3
	mov rax, r12
	mov r12d, dword ptr [rbp - 44]
	add r15, rax
	lea rsi, [r15 + 28]
	mov edx, 4
	mov rdi, r13
	mov qword ptr [rbp - 88], rsi
	call memcpy_import
	cmp dword ptr [rbp - 56], 0
	je .L11abbf
	add r15, 40
	mov edx, 8
	mov rdi, r13
	mov rsi, r15
	call memcpy_import
	mov rax, qword ptr [rbp - 56]
	cmp rax, 65536
	jb .L11ac86
	and eax, 7
	jne .L11ac86
	cmp r12d, dword ptr [rbp - 68]
	lea r13, [rbp - 56]
	jge .L11abb8
	mov edx, 4
	mov rdi, r13
	mov rsi, qword ptr [rbp - 88]
	call memcpy_import
	mov eax, dword ptr [rbp - 56]
	movsxd rcx, r12d
	mov rdx, qword ptr [rbp - 80]
	mov dword ptr [rdx + 4*rcx], eax
	jmp .L11abb8
.L11ac86:
	mov r12, qword ptr [rbp - 64]
	lea r13, [rbp - 56]
	jmp .L11abc3
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size list_record_ids, . - list_record_ids
.endif

// Unsure: returns a record for an id after checking a float value is in range.
.ifndef FROM_C_get_validated_float_record
	.section .text.get_validated_float_record,"ax",@progbits
	.globl get_validated_float_record
	.type get_validated_float_record,@function
get_validated_float_record:
	xor eax, eax
	test edi, edi
	je .L11ae45
	mov rcx, qword ptr [rip + game_objects_data_484638]
	test rcx, rcx
	je .L11ae45
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	call rcx
	mov rsi, rax
	xor eax, eax
	cmp rsi, 65536
	jb .L11ae39
	mov ecx, esi
	and ecx, 7
	jne .L11ae39
	add rsi, 40
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov rsi, qword ptr [rbp - 40]
	xor eax, eax
	cmp rsi, 65536
	jb .L11ae39
	mov ecx, esi
	and ecx, 7
	jne .L11ae39
	movzx eax, byte ptr [rip + block_484640]
	add rsi, rax
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov r12, qword ptr [rbp - 40]
	xor eax, eax
	cmp r12, 65536
	jb .L11ae39
	mov ecx, r12d
	and ecx, 7
	jne .L11ae39
	movzx esi, byte ptr [rip + game_objects_data_484641]
	movzx r15d, byte ptr [rip + game_objects_data_484642]
	movzx r14d, byte ptr [rip + game_objects_data_484643]
	movzx ebx, byte ptr [rip + game_objects_data_484644]
	add rsi, r12
	lea rdi, [rbp - 40]
	mov edx, 4
	call memcpy_import
	movss xmm0, dword ptr [rbp - 40]
	xor eax, eax
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jb .L11ae39
	movss xmm1, dword ptr [rip + int_16c9f4]
	ucomiss xmm1, xmm0
	jb .L11ae39
	add r15, r12
	lea rdi, [rbp - 40]
	mov edx, 4
	mov rsi, r15
	call memcpy_import
	movss xmm0, dword ptr [rbp - 40]
	xor eax, eax
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jb .L11ae39
	movss xmm1, dword ptr [rip + int_16c9f4]
	ucomiss xmm1, xmm0
	jb .L11ae39
	add r14, r12
	lea rdi, [rbp - 40]
	mov edx, 4
	mov rsi, r14
	call memcpy_import
	movss xmm0, dword ptr [rbp - 40]
	xor eax, eax
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jb .L11ae39
	movss xmm1, dword ptr [rip + int_16c9f4]
	ucomiss xmm1, xmm0
	jb .L11ae39
	add rbx, r12
	lea rdi, [rbp - 40]
	mov edx, 4
	mov rsi, rbx
	call memcpy_import
	movss xmm0, dword ptr [rbp - 40]
	xor eax, eax
	movss xmm1, dword ptr [rip + int_16c9f4]
	ucomiss xmm1, xmm0
	cmovb r12, rax
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	cmovb r12, rax
	mov rax, r12
.L11ae39:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.L11ae45:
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
	.size get_validated_float_record, . - get_validated_float_record
.endif

// Turns a 16-byte handle into a validated object value.
.ifndef FROM_C_resolve_handle_pair
	.section .text.resolve_handle_pair,"ax",@progbits
	.globl resolve_handle_pair
	.type resolve_handle_pair,@function
resolve_handle_pair:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rax, qword ptr [rip + long_4891f0]
	xor ebx, ebx
	test rax, rax
	je .L11eee8
	cmp qword ptr [rdi], 0
	je .L11eee8
	movups xmm0, xmmword ptr [rdi]
	movaps xmmword ptr [rbp - 32], xmm0
	lea rdi, [rbp - 32]
	call rax
	lea rcx, [rax - 65536]
	shr rcx, 16
	cmp rcx, 2147483646
	ja .L11eee8
	add rax, 156
	lea rdi, [rbp - 32]
	mov edx, 4
	mov rsi, rax
	call memcpy_import
	mov ebx, dword ptr [rbp - 32]
.L11eee8:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size resolve_handle_pair, . - resolve_handle_pair
.endif

// Returns the object pointer behind a 16-byte handle.
.ifndef FROM_C_resolve_object_pointer
	.section .text.resolve_object_pointer,"ax",@progbits
	.globl resolve_object_pointer
	.type resolve_object_pointer,@function
resolve_object_pointer:
	mov rcx, qword ptr [rip + long_4891f0]
	xor eax, eax
	test rcx, rcx
	je .L11ef49
	cmp qword ptr [rdi], 0
	je .L11ef49
	push rbp
	mov rbp, rsp
	sub rsp, 16
	movups xmm0, xmmword ptr [rdi]
	movaps xmmword ptr [rbp - 16], xmm0
	lea rdi, [rbp - 16]
	call rcx
	mov rcx, rax
	lea rdx, [rax - 65536]
	shr rdx, 16
	xor eax, eax
	cmp rdx, 2147483647
	cmovb rax, rcx
	add rsp, 16
	pop rbp
.L11ef49:
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size resolve_object_pointer, . - resolve_object_pointer
.endif

// Returns the object behind a handle if it is of the asked type.
.ifndef FROM_C_resolve_object_of_type
	.section .text.resolve_object_of_type,"ax",@progbits
	.globl resolve_object_of_type
	.type resolve_object_of_type,@function
resolve_object_of_type:
	mov rcx, qword ptr [rip + long_4891f0]
	xor eax, eax
	test rcx, rcx
	je .L11efda
	cmp qword ptr [rdi], 0
	je .L11efda
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov ebx, esi
	movups xmm0, xmmword ptr [rdi]
	movaps xmmword ptr [rbp - 32], xmm0
	lea rdi, [rbp - 32]
	call rcx
	lea rcx, [rax - 65536]
	shr rcx, 16
	cmp rcx, 2147483646
	ja .L11efd0
	lea rdi, [rbp - 32]
	mov edx, 8
	mov rsi, rax
	mov r14, rax
	call memcpy_import
	mov rsi, qword ptr [rbp - 32]
	add rsi, 16
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov rdi, r14
	mov esi, ebx
	call qword ptr [rbp - 32]
	mov ecx, eax
	xor eax, eax
	test cl, cl
	cmovne rax, r14
	jmp .L11efd2
.L11efd0:
	xor eax, eax
.L11efd2:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
.L11efda:
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size resolve_object_of_type, . - resolve_object_of_type
.endif

// Checks through the object's test function whether a handle has the stored type.
.ifndef FROM_C_is_handle_of_type
	.section .text.is_handle_of_type,"ax",@progbits
	.globl is_handle_of_type
	.type is_handle_of_type,@function
is_handle_of_type:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rax, qword ptr [rip + long_4891f0]
	xor ebx, ebx
	test rax, rax
	je .L11f079
	cmp qword ptr [rdi], 0
	je .L11f079
	mov r15d, dword ptr [rip + game_objects_int_4891f8]
	movups xmm0, xmmword ptr [rdi]
	movaps xmmword ptr [rbp - 48], xmm0
	lea rdi, [rbp - 48]
	call rax
	mov r14, rax
	add rax, -65536
	shr rax, 16
	cmp rax, 2147483646
	ja .L11f079
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov rsi, qword ptr [rbp - 48]
	add rsi, 16
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rdi, r14
	mov esi, r15d
	call qword ptr [rbp - 48]
	test al, al
	je .L11f079
	add r14, 156
	lea rdi, [rbp - 48]
	mov edx, 4
	mov rsi, r14
	call memcpy_import
	mov ebx, dword ptr [rbp - 48]
.L11f079:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_handle_of_type, . - is_handle_of_type
.endif

// Returns the pointer at offset 8 if it is in a valid range.
.ifndef FROM_C_read_valid_pointer_field
	.section .text.read_valid_pointer_field,"ax",@progbits
	.globl read_valid_pointer_field
	.type read_valid_pointer_field,@function
read_valid_pointer_field:
	mov rsi, qword ptr [rdi + 8]
	lea rcx, [rsi - 65536]
	shr rcx, 16
	xor eax, eax
	cmp rcx, 2147483646
	ja .L11f0cc
	push rbp
	mov rbp, rsp
	sub rsp, 16
	add rsi, 16
	lea rdi, [rbp - 4]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 4]
	add rsp, 16
	pop rbp
.L11f0cc:
	ret
	nop dword ptr [rax]
	.size read_valid_pointer_field, . - read_valid_pointer_field
.endif
